import assert from "node:assert/strict";
import { describe, it } from "node:test";
import { DEFAULT_DRAGON_PARAMETERS, buildDragonGeometry, dragonHarmonic } from "./dragon.ts";
import type { DragonGeometry, DragonPoint } from "./dragon.ts";

function close(actual: number, expected: number, tolerance = 1e-11): void {
  assert.ok(Math.abs(actual - expected) <= tolerance, `${actual} differs from ${expected}`);
}

/** Independently inspect the entire straight segment, including any interior minimum. */
function inspectSegments(geometry: DragonGeometry): void {
  const hiddenSquared = geometry.parameters.hidden4 ** 2 + geometry.parameters.hidden5 ** 2;
  let minimum = Infinity;
  let maximum = 0;
  let segments = 0;
  for (const curve of geometry.curves) {
    assert.ok(curve.points.length >= 2);
    for (let index = 1; index < curve.points.length; index += 1) {
      const a = curve.points[index - 1];
      const b = curve.points[index];
      const dx = b[0] - a[0];
      const dy = b[1] - a[1];
      const dz = b[2] - a[2];
      const denominator = dx * dx + dy * dy + dz * dz;
      const fraction =
        denominator === 0
          ? 0
          : Math.max(0, Math.min(1, -(a[0] * dx + a[1] * dy + a[2] * dz) / denominator));
      const nearestSquared =
        (a[0] + fraction * dx) ** 2 + (a[1] + fraction * dy) ** 2 + (a[2] + fraction * dz) ** 2;
      const lo = Math.sqrt(nearestSquared + hiddenSquared);
      const hi = Math.sqrt(
        Math.max(a[0] ** 2 + a[1] ** 2 + a[2] ** 2, b[0] ** 2 + b[1] ** 2 + b[2] ** 2) +
          hiddenSquared,
      );
      assert.ok(lo >= 0.8 - 1e-12, `${curve.name} enters the inner ball: ${lo}`);
      assert.ok(hi <= 2.4 + 1e-12, `${curve.name} leaves the outer ball: ${hi}`);
      minimum = Math.min(minimum, lo);
      maximum = Math.max(maximum, hi);
      segments += 1;
    }
  }
  close(geometry.minimum5DNorm, minimum);
  close(geometry.maximum5DNorm, maximum);
  assert.equal(geometry.segmentCount, segments);
  assert.equal(geometry.violationCount, 0);
}

describe("bounded parametric dragon scaffold", () => {
  it("retains all guide curves and its measured default segment bounds", () => {
    const geometry = buildDragonGeometry(DEFAULT_DRAGON_PARAMETERS);
    assert.equal(geometry.curves.length, 283);
    assert.equal(geometry.segmentCount, 21312);
    assert.equal(new Set(geometry.curves.map((curve) => curve.name)).size, 283);
    for (const prefix of [
      "body-longitudinal",
      "body-ring",
      "linked-hopf-fiber",
      "wing-0",
      "wing-1",
      "head-outline",
      "palm",
      "finger",
      "hind-claw",
    ]) {
      assert.ok(
        geometry.curves.some((curve) => curve.name.startsWith(prefix)),
        prefix,
      );
    }
    close(geometry.innerRadius, Math.sqrt(0.8 ** 2 - 0.3 ** 2 - 0.2 ** 2));
    close(geometry.outerRadius, Math.sqrt(2.4 ** 2 - 0.3 ** 2 - 0.2 ** 2));
    close(geometry.minimum5DNorm, 0.8223933734675429);
    close(geometry.maximum5DNorm, 2.3308181622563935);
    inspectSegments(geometry);
  });

  it("derives each changed annulus from its hidden coordinates and keeps all chords inside", () => {
    for (const hidden4 of [-0.5, 0, 0.5]) {
      for (const hidden5 of [-0.5, 0, 0.5]) {
        const geometry = buildDragonGeometry({ ...DEFAULT_DRAGON_PARAMETERS, hidden4, hidden5 });
        close(geometry.innerRadius, Math.sqrt(0.8 ** 2 - hidden4 ** 2 - hidden5 ** 2));
        close(geometry.outerRadius, Math.sqrt(2.4 ** 2 - hidden4 ** 2 - hidden5 ** 2));
        assert.ok(geometry.innerRadius > 0);
        inspectSegments(geometry);
      }
    }
  });

  it("keeps anatomy unchanged when only harmonic mode or phase changes", () => {
    const original = buildDragonGeometry(DEFAULT_DRAGON_PARAMETERS);
    const changed = buildDragonGeometry({
      ...DEFAULT_DRAGON_PARAMETERS,
      mode: 128,
      phase: Math.PI,
    });
    assert.deepEqual(changed.curves, original.curves);
    close(changed.minimum5DNorm, original.minimum5DNorm);
    close(changed.maximum5DNorm, original.maximum5DNorm);
    const point: DragonPoint = [1, 0.8, -0.3];
    assert.notEqual(
      dragonHarmonic(point, original.parameters),
      dragonHarmonic(point, changed.parameters),
    );
  });

  it("uses the source harmonic and the declared Three-to-source coordinate map", () => {
    const point: DragonPoint = [0.7, 1.1, -0.4];
    const x1 = 0.7;
    const x2 = 0.4;
    close(dragonHarmonic(point, { ...DEFAULT_DRAGON_PARAMETERS, mode: 1 }), (0.35 * x1) / 2.4);
    close(
      dragonHarmonic(point, { ...DEFAULT_DRAGON_PARAMETERS, mode: 1, phase: Math.PI / 2 }),
      (-0.35 * x2) / 2.4,
    );
    close(
      dragonHarmonic(point, DEFAULT_DRAGON_PARAMETERS),
      (0.35 * (x1 ** 4 - 6 * x1 ** 2 * x2 ** 2 + x2 ** 4)) / 2.4 ** 4,
    );
    close(dragonHarmonic([0, 1, 0], DEFAULT_DRAGON_PARAMETERS), 0);
  });

  it("rejects invalid controls and does not retain a mutable parameter object", () => {
    for (const hidden of [-0.50001, 0.50001, NaN, Infinity]) {
      assert.throws(
        () => buildDragonGeometry({ ...DEFAULT_DRAGON_PARAMETERS, hidden4: hidden }),
        /coordinate/,
      );
      assert.throws(
        () => buildDragonGeometry({ ...DEFAULT_DRAGON_PARAMETERS, hidden5: hidden }),
        /coordinate/,
      );
    }
    for (const mode of [0, 1.5, 129, NaN])
      assert.throws(() => buildDragonGeometry({ ...DEFAULT_DRAGON_PARAMETERS, mode }), /Mode/);
    for (const phase of [-0.1, 2 * Math.PI + 0.01, NaN, Infinity])
      assert.throws(() => buildDragonGeometry({ ...DEFAULT_DRAGON_PARAMETERS, phase }), /Phase/);
    assert.throws(() => dragonHarmonic([NaN, 0, 0], DEFAULT_DRAGON_PARAMETERS), /finite/);
    const parameters = { ...DEFAULT_DRAGON_PARAMETERS };
    const geometry = buildDragonGeometry(parameters);
    parameters.hidden4 = 0;
    assert.equal(geometry.parameters.hidden4, 0.3);
  });
});
