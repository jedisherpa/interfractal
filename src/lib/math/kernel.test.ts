import assert from "node:assert/strict";
import { describe, it } from "node:test";
import {
  AREA_S4,
  biharmonicKernel,
  capFraction,
  evaluateShell,
  exponentialTimeFactor,
  shellVolume,
  sliceGeometry,
} from "./kernel.ts";
import { DEFAULT_SHELL } from "./types.ts";

function close(actual: number, expected: number, tolerance = 1e-12): void {
  assert.ok(
    Math.abs(actual - expected) <= tolerance * Math.max(1, Math.abs(expected)),
    `${actual} != ${expected}`,
  );
}

describe("five-dimensional shell mathematics", () => {
  it("uses S4 cap measure, including endpoints, complements, and tiny caps", () => {
    assert.equal(capFraction(0), 0);
    assert.equal(capFraction(Math.PI), 1);
    close(capFraction(Math.PI / 2), 1 / 2);
    close(capFraction(Math.PI / 3), 5 / 32);
    assert.notEqual(capFraction(Math.PI / 3), 1 / 4);
    for (const angle of [1e-4, 0.2, 0.9, 1.7, 2.8]) {
      close(capFraction(angle) + capFraction(Math.PI - angle), 1);
    }
    const tiny = 1e-5;
    close(capFraction(tiny) / tiny ** 4, 3 / 16, 1e-10);
  });

  it("normalizes the fundamental solution with a unit biharmonic source flux", () => {
    close(biharmonicKernel(2), 1 / (32 * Math.PI ** 2));
    for (const radius of [0.01, 0.7, 1, 100]) {
      // Δ5(C/r)=-2C/r³, hence ∂rΔ5(C/r)=6C/r⁴.
      const flux = ((6 * biharmonicKernel(1)) / radius ** 4) * AREA_S4 * radius ** 4;
      close(flux, 1);
    }
    assert.equal(biharmonicKernel(0), Number.POSITIVE_INFINITY);
    assert.ok(biharmonicKernel(1e308) > 0);
  });

  it("retains the full shell volume and the fifth-power dimensional scaling", () => {
    close(shellVolume(0, 1), (8 * Math.PI ** 2) / 15);
    close(shellVolume(2, 6), 2 ** 5 * shellVolume(1, 3));
    const width = 1e-10;
    const actualWidth = 1 + width - 1;
    close(shellVolume(1, 1 + width) / (AREA_S4 * actualWidth), 1, 1e-8);
  });

  it("takes the analytic zero-rate limit without cancellation", () => {
    assert.equal(exponentialTimeFactor(0, 3), 3);
    assert.equal(exponentialTimeFactor(0.7, 0), 0);
    close(exponentialTimeFactor(1e-14, 3), 3, 1e-12);
    close(exponentialTimeFactor(0.7, 3), (1 - Math.exp(-2.1)) / 0.7);
    close(exponentialTimeFactor(1e308, 1e308), 1e-308);
  });

  it("matches the independently recorded fixed-cap benchmark", () => {
    const result = evaluateShell({
      innerRadius: 1,
      outerRadius: 2,
      capAngle: Math.PI / 3,
      decayRate: 0.7,
      duration: 3,
    });
    close(result.capFraction, 5 / 32);
    close(result.weightedKernelIntegral, 25 / 256);
    close(result.spaceTimeIntegral, 0.12242516346917097);
    close(result.quadratureIntegral, result.spaceTimeIntegral);
    assert.ok(result.quadratureDifference < 1e-13);
  });

  it("independent quadrature resolves zero radius and short exponential layers", () => {
    for (const capAngle of [0, 0.05, Math.PI / 2, Math.PI]) {
      for (const decayRate of [0, 1e-10, 3, 1000]) {
        const result = evaluateShell({
          innerRadius: 0,
          outerRadius: 2,
          capAngle,
          decayRate,
          duration: 100,
        });
        close(result.quadratureIntegral, result.spaceTimeIntegral, 3e-13);
        assert.ok(Number.isFinite(result.spaceTimeIntegral));
      }
    }
    assert.equal(evaluateShell({ ...DEFAULT_SHELL, duration: 0 }).spaceTimeIntegral, 0);
  });

  it("is a deterministic scalar evaluator with no camera or slice dependence", () => {
    const before = evaluateShell(DEFAULT_SHELL);
    sliceGeometry(DEFAULT_SHELL, 0, 0);
    sliceGeometry(DEFAULT_SHELL, 10, -4);
    assert.deepEqual(evaluateShell({ ...DEFAULT_SHELL }), before);
  });

  it("rejects invalid model values rather than silently clamping", () => {
    for (const value of [NaN, Infinity, -Infinity, -0.1, Math.PI + 0.01]) {
      assert.throws(() => capFraction(value), RangeError);
    }
    assert.throws(() => biharmonicKernel(-1), RangeError);
    assert.throws(() => biharmonicKernel(Infinity), RangeError);
    assert.throws(() => shellVolume(1, 1), RangeError);
    assert.throws(() => shellVolume(-1, 2), RangeError);
    assert.throws(() => evaluateShell({ ...DEFAULT_SHELL, outerRadius: 1e100 }), RangeError);
    assert.throws(() => exponentialTimeFactor(-1, 1), RangeError);
    assert.throws(() => exponentialTimeFactor(1, -1), RangeError);
  });
});

describe("true affine three-dimensional slices", () => {
  it("intersects both radii using the hidden coordinates", () => {
    const shell = { ...DEFAULT_SHELL, innerRadius: 0.8, outerRadius: 2.5 };
    const result = sliceGeometry(shell, 0.3, -0.4);
    assert.equal(result.kind, "shell");
    close(result.hiddenSquared, 0.25);
    close(result.outerRadius ** 2 + 0.3 ** 2 + 0.4 ** 2, 2.5 ** 2);
    close(result.innerRadius ** 2 + result.hiddenSquared, 0.8 ** 2);
    assert.equal(sliceGeometry(shell, 1, 0).innerRadius, 0);
  });

  it("distinguishes point, empty, and ordinary slice endpoints", () => {
    const shell = { ...DEFAULT_SHELL, outerRadius: 2.5 };
    assert.equal(sliceGeometry(shell, 2.5, 0).kind, "point");
    assert.equal(sliceGeometry(shell, 2.5, 0.1).kind, "empty");
    assert.equal(sliceGeometry(shell, 0, 0).kind, "shell");
    assert.throws(() => sliceGeometry(shell, NaN, 0), RangeError);
  });
});

import {
  TRACELESS_QUARTIC_ENVELOPE,
  evaluateCompleteGraphCutWidth,
  evaluateTracelessQuarticBound,
  evaluateTriaxialTidalReversal,
} from "./kernel.ts";

describe("v2 6-kernel comparator-certified theorem evaluators", () => {
  it("evaluates the 3D traceless quartic vorticity-strain bound 2*I2 <= (4/3)*S2*W2", () => {
    close(TRACELESS_QUARTIC_ENVELOPE, Math.sqrt(2 / 3));
    const sharp = evaluateTracelessQuarticBound(3, 6, 12);
    close(sharp.trS4, 4.5);
    close(sharp.lhsTwoI2, 24);
    close(sharp.rhsCeiling, 24);
    close(sharp.slack, 0);
    assert.equal(sharp.holdsWithinTolerance, true);

    const violated = evaluateTracelessQuarticBound(3, 6, 12.5);
    assert.equal(violated.holdsWithinTolerance, false);
    assert.throws(() => evaluateTracelessQuarticBound(-1, 2, 1), RangeError);
  });

  it("evaluates the exact 1/(1+betaS) tube-to-sheet triaxial tidal reversal on [-1/2, +1] (2:1 -> 1:1 -> 1:2)", () => {
    const tube = evaluateTriaxialTidalReversal(-0.5);
    close(tube.tidalFactor, 2.0);
    assert.equal(tube.regime, "resistive-tube");

    const neutral = evaluateTriaxialTidalReversal(0);
    close(neutral.tidalFactor, 1.0);
    assert.equal(neutral.regime, "neutral-saddle");

    const midSheet = evaluateTriaxialTidalReversal(0.5);
    close(midSheet.tidalFactor, 2 / 3);
    assert.equal(midSheet.regime, "helpful-sheet");

    const sheet = evaluateTriaxialTidalReversal(1.0);
    close(sheet.tidalFactor, 0.5);
    assert.equal(sheet.regime, "helpful-sheet");

    assert.throws(() => evaluateTriaxialTidalReversal(-0.6), RangeError);
    assert.throws(() => evaluateTriaxialTidalReversal(1.1), RangeError);
  });

  it("evaluates the ZMod 2 complete-graph cut-width bound w(K_n) >= n - 1 for n >= 3 (0 for n <= 2)", () => {
    assert.equal(evaluateCompleteGraphCutWidth(1).minCutWidth, 0);
    assert.equal(evaluateCompleteGraphCutWidth(2).minCutWidth, 0);
    const k4 = evaluateCompleteGraphCutWidth(4);
    assert.equal(k4.edges, 6);
    assert.equal(k4.minCutWidth, 3);

    const k8 = evaluateCompleteGraphCutWidth(8);
    assert.equal(k8.edges, 28);
    assert.equal(k8.minCutWidth, 7);

    assert.throws(() => evaluateCompleteGraphCutWidth(0), RangeError);
    assert.throws(() => evaluateCompleteGraphCutWidth(3.5), RangeError);
  });
});

