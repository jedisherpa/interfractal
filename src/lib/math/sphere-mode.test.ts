import assert from "node:assert/strict";
import { describe, it } from "node:test";
import {
  SPHERE_MODE_LIMITS,
  evaluateSphereMode,
  sampleSphereModeEquator,
  sphereModeResolution,
  sphereModeSlicePeak,
  validateSphereModeParameters,
} from "./sphere-mode.ts";
import type { Vec5 } from "./types.ts";

function close(actual: number, expected: number, tolerance = 1e-11) {
  assert.ok(Math.abs(actual - expected) <= tolerance, `${actual} differs from ${expected}`);
}

describe("exact angular sphere pattern", () => {
  it("agrees with the degree-one and degree-two Cartesian polynomials", () => {
    const point: Vec5 = [0.72, -0.41, 0.8, 0.3, -0.2];
    const b = 2.4;
    const intensity = 0.37;
    const phase = 0.83;
    close(
      evaluateSphereMode(point, b, { mode: 1, amplitude: intensity, phase }),
      (intensity * (point[0] * Math.cos(phase) - point[1] * Math.sin(phase))) / b,
    );
    close(
      evaluateSphereMode(point, b, { mode: 2, amplitude: intensity, phase: 0 }),
      (intensity * (point[0] ** 2 - point[1] ** 2)) / b ** 2,
    );
    close(
      evaluateSphereMode(point, b, { mode: 2, amplitude: intensity, phase: Math.PI / 2 }),
      (-2 * intensity * point[0] * point[1]) / b ** 2,
    );
  });

  it("is regular on the axis and exactly vanishes at zero intensity", () => {
    for (const mode of [1, 4, 16, 64, 128]) {
      assert.equal(
        evaluateSphereMode([0, 0, 1, 0.2, 0.4], 2, { mode, amplitude: 0.8, phase: 1.2 }),
        0,
      );
      assert.equal(
        evaluateSphereMode([0.2, -0.7, 0.1, 0.9, -0.4], 2, { mode, amplitude: 0, phase: 0.3 }),
        0,
      );
      const tiny = evaluateSphereMode([1e-8, 0, 1, 0, 0], 1, { mode, amplitude: 0.8, phase: 0 });
      assert.ok(Number.isFinite(tiny));
      close(tiny, 0.8 * 1e-8 ** mode, 1e-20);
    }
  });

  it("uses integer-mode angular periodicity and the declared phase sign", () => {
    const b = 2;
    const mode = 16;
    const phase = 0.63;
    const pointAt = (theta: number): Vec5 => [b * Math.cos(theta), b * Math.sin(theta), 0, 0, 0];
    const parameters = { mode, amplitude: 0.6, phase };
    close(evaluateSphereMode(pointAt(-phase / mode), b, parameters), 0.6);
    close(
      evaluateSphereMode(pointAt(0.21), b, parameters),
      evaluateSphereMode(pointAt(0.21 + (2 * Math.PI) / mode), b, parameters),
    );
    close(
      evaluateSphereMode(pointAt(0.21), b, { ...parameters, phase: 0 }),
      evaluateSphereMode(pointAt(0.21), b, { ...parameters, phase: 2 * Math.PI }),
    );
  });

  it("stays bounded on the full five-dimensional sphere without projecting outside points", () => {
    const b = 2.4;
    for (const mode of [1, 4, 16, 64, 128]) {
      for (let sample = 1; sample <= 30; sample += 1) {
        const raw = Array.from({ length: 5 }, (_, coordinate) =>
          Math.sin(sample * (coordinate + 1.3)),
        );
        const scale = b / Math.hypot(...raw);
        const point = raw.map((value) => value * scale) as unknown as Vec5;
        const value = evaluateSphereMode(point, b, { mode, amplitude: 0.8, phase: sample / 10 });
        assert.ok(Math.abs(value) <= 0.8 + 1e-12);
      }
    }
    close(evaluateSphereMode([4, 0, 0, 0, 0], 2, { mode: 2, amplitude: 0.5, phase: 0 }), 2);
  });

  it("attenuates by the true outer radius as a hidden slice moves", () => {
    const b = 2.5;
    const h4 = 0.6 * b;
    const rho = 0.8 * b;
    for (const mode of [1, 4, 16, 64, 128]) {
      const parameters = { mode, amplitude: 0.8, phase: 0.4 };
      const theta = -parameters.phase / mode;
      const point: Vec5 = [rho * Math.cos(theta), rho * Math.sin(theta), 0, h4, 0];
      const expected = 0.8 * 0.8 ** mode;
      close(sphereModeSlicePeak(b, h4, 0, parameters), expected, 1e-12 * expected);
      close(evaluateSphereMode(point, b, parameters), expected, 1e-11 * expected);
      close(sphereModeSlicePeak(b, 0, 0, parameters), 0.8);
      assert.ok(sphereModeSlicePeak(b, h4, 0, parameters) > 0);
    }
  });

  it("matches the existing sphere radius at an almost tangent slice", () => {
    const b = 2.4;
    const hidden4 = 2.3999999999999995;
    const hiddenRadius = Math.hypot(hidden4, 0);
    const canonicalRadius = Math.sqrt((b - hiddenRadius) * (b + hiddenRadius));
    assert.ok(canonicalRadius > 0);
    close(canonicalRadius, 4.6169559314339364e-8, 1e-22);
    for (const mode of [1, 4, 16]) {
      const parameters = { mode, amplitude: 0.8, phase: 0 };
      const expected = parameters.amplitude * (canonicalRadius / b) ** mode;
      const peak = sphereModeSlicePeak(b, hidden4, 0, parameters);
      assert.equal(peak, expected);
      const point: Vec5 = [canonicalRadius, 0, 0, hidden4, 0];
      close(evaluateSphereMode(point, b, parameters), peak, 1e-12 * peak);
    }
  });

  it("handles point and empty slices without inventing a surface or peak", () => {
    const parameters = { mode: 4, amplitude: 0.5, phase: 0 };
    assert.equal(sphereModeSlicePeak(2, 2, 0, parameters), 0);
    assert.equal(sphereModeSlicePeak(2, 1.2, 1.6, parameters), 0);
    assert.equal(sphereModeSlicePeak(2, 2.1, 0, parameters), 0);
    assert.equal(sphereModeSlicePeak(2, 0, -3, parameters), 0);
    assert.ok(sampleSphereModeEquator(2, 3, 0, parameters).every((point) => point.value === 0));
  });

  it("uses adequate azimuthal resolution and preserves attenuation in both plot windows", () => {
    for (let mode = 1; mode <= 128; mode += 1) {
      const resolution = sphereModeResolution(mode);
      assert.ok(resolution.azimuthalSegments >= 32 * mode);
      assert.ok(resolution.polarSegments >= 96 && resolution.polarSegments % 2 === 0);
    }
    const parameters = { mode: 128, amplitude: 0.8, phase: 0 };
    const full = sampleSphereModeEquator(2.5, 1.5, 0, parameters);
    const period = sampleSphereModeEquator(2.5, 1.5, 0, parameters, "wavelength");
    assert.equal(full.length, 4097);
    assert.equal(period.length, 257);
    close(full.at(-1)!.theta, 2 * Math.PI);
    close(period.at(-1)!.theta, (2 * Math.PI) / 128);
    const peak = sphereModeSlicePeak(2.5, 1.5, 0, parameters);
    close(period[0].value, peak, 1e-12 * peak);
    close(period[128].value, -peak, 1e-12 * peak);
    assert.ok(full.every((point) => Math.abs(point.value) <= peak));
  });

  it("rejects malformed parameters, nonfinite points and invalid radius inputs", () => {
    const parameters = { mode: 4, amplitude: 0.35, phase: 0 };
    for (const mode of [0, 1.1, 129, NaN, Infinity])
      assert.throws(() => validateSphereModeParameters({ ...parameters, mode }), /Mode/);
    for (const amplitude of [-0.1, 0.81, NaN, Infinity])
      assert.throws(() => validateSphereModeParameters({ ...parameters, amplitude }), /intensity/);
    for (const phase of [-0.01, SPHERE_MODE_LIMITS.maximumPhase + 0.01, NaN, Infinity])
      assert.throws(() => validateSphereModeParameters({ ...parameters, phase }), /Phase/);
    for (const radius of [0, -1, NaN, Infinity])
      assert.throws(() => evaluateSphereMode([0, 0, 0, 0, 0], radius, parameters), /radius/);
    assert.throws(() => evaluateSphereMode([0, 0, NaN, 0, 0], 2, parameters), /five finite/);
    assert.throws(
      () => evaluateSphereMode([0, 0, 0] as unknown as Vec5, 2, parameters),
      /five finite/,
    );
    assert.throws(() => sphereModeSlicePeak(2, Infinity, 0, parameters), /x4/);
    assert.throws(() => sphereModeSlicePeak(2, 0, NaN, parameters), /x5/);
  });
});
