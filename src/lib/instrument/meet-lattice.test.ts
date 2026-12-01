import { describe, it } from "node:test";
import assert from "node:assert/strict";
import {
  TETRA_CHARTS,
  evaluateLocalSection,
  evaluateMeetLattice,
  evaluateTransitionGij,
  focusFromAngles,
  hopfProject,
} from "./meet-lattice.ts";

describe("4-section tetrahedral meet-lattice (L, ∧) on S² → S³", () => {
  it("forms an exact regular tetrahedron with ∑ c_i = 0 and c_i · c_j = -1/3", () => {
    const sum = [0, 0, 0];
    for (const ch of TETRA_CHARTS) {
      const len = Math.hypot(ch.pole[0], ch.pole[1], ch.pole[2]);
      assert.ok(Math.abs(len - 1) < 1e-12);
      sum[0] += ch.pole[0];
      sum[1] += ch.pole[1];
      sum[2] += ch.pole[2];
    }
    assert.ok(Math.hypot(sum[0], sum[1], sum[2]) < 1e-12);
    for (let i = 0; i < 4; i++) {
      for (let j = i + 1; j < 4; j++) {
        const a = TETRA_CHARTS[i]!.pole;
        const b = TETRA_CHARTS[j]!.pole;
        const d = a[0] * b[0] + a[1] * b[1] + a[2] * b[2];
        assert.ok(Math.abs(d + 1 / 3) < 1e-12);
      }
    }
  });

  it("guarantees 1 ≤ activeCharts ≤ 3 everywhere on S² and ⋀⁴ U_i = ∅", () => {
    for (let ti = 1; ti <= 11; ti++) {
      const theta = (ti / 12) * Math.PI;
      for (let pi = 0; pi < 16; pi++) {
        const phi = (pi / 16) * 2 * Math.PI;
        const res = evaluateMeetLattice(theta, phi, "genuine", 1.25);
        assert.ok(res.activeChartCount >= 1 && res.activeChartCount <= 3);
        assert.equal(res.quadrupleMeetEmpty, true);
        assert.equal(res.exactDescentHolds, true);
        assert.ok(res.maxCocycleDefectRad < 1e-9);
      }
    }
  });

  it("lifts every focus point via smooth local Hopf sections s_i(n) ∈ S³ with π(s_i(n)) = n", () => {
    // At -c_4, charts U1, U2, U3 are all strictly active (triple meet U123)
    const c4 = TETRA_CHARTS[3]!.pole;
    const focus = [-c4[0], -c4[1], -c4[2]] as const;
    for (const idx of [0, 1, 2]) {
      const s = evaluateLocalSection(idx, focus);
      const norm2 =
        s[0][0] * s[0][0] + s[0][1] * s[0][1] + s[1][0] * s[1][0] + s[1][1] * s[1][1];
      assert.ok(Math.abs(norm2 - 1) < 1e-12);
      const proj = hopfProject(s);
      assert.ok(Math.hypot(proj[0] - focus[0], proj[1] - focus[1], proj[2] - focus[2]) < 1e-11);
    }
    // Check Čech 1-cocycle g_01 g_12 g_20 = 1 on triple meet U123
    const g01 = evaluateTransitionGij(0, 1, focus);
    const g12 = evaluateTransitionGij(1, 2, focus);
    const g20 = evaluateTransitionGij(2, 0, focus);
    const prodRe =
      (g01[0] * g12[0] - g01[1] * g12[1]) * g20[0] -
      (g01[0] * g12[1] + g01[1] * g12[0]) * g20[1];
    const prodIm =
      (g01[0] * g12[0] - g01[1] * g12[1]) * g20[1] +
      (g01[0] * g12[1] + g01[1] * g12[0]) * g20[0];
    assert.ok(Math.abs(prodRe - 1) < 1e-11);
    assert.ok(Math.abs(prodIm) < 1e-11);
  });

  it("distinguishes too-loose cocycle tear and too-tight global flattening", () => {
    const c4 = TETRA_CHARTS[3]!.pole;
    const theta = Math.acos(-c4[2]);
    const phi = Math.atan2(-c4[1], -c4[0]);
    const f = focusFromAngles(theta, phi);
    assert.ok(Math.hypot(f[0] + c4[0], f[1] + c4[1], f[2] + c4[2]) < 1e-12);

    const genuine = evaluateMeetLattice(theta, phi, "genuine", 1.3);
    assert.equal(genuine.regime, "genuine");
    assert.equal(genuine.activeTripleCount, 1);
    assert.ok(genuine.maxCocycleDefectRad < 1e-9);
    assert.ok(genuine.survivingHolonomyRad > 0.5);

    const loose = evaluateMeetLattice(theta, phi, "too-loose", 0.55);
    assert.equal(loose.regime, "too-loose");
    assert.equal(loose.exactDescentHolds, false);
    assert.ok(loose.maxCocycleDefectRad > 0.1);

    const tight = evaluateMeetLattice(theta, phi, "too-tight", 1.5);
    assert.equal(tight.regime, "too-tight");
    assert.equal(tight.quadrupleMeetEmpty, false);
    assert.equal(tight.activeChartCount, 4);
    assert.equal(tight.survivingHolonomyRad, 0);
  });
});
