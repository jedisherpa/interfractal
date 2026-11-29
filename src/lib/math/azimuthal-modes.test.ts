import assert from "node:assert/strict";
import { describe, it } from "node:test";
import {
  AZIMUTHAL_GEOMETRY,
  azimuthalCorrugation,
  azimuthalResolution,
  azimuthalTorusPoint,
  buildAzimuthalMesh,
  sampleAzimuthalProfile,
  validateAzimuthalParameters,
} from "./azimuthal-modes.ts";

const close = (actual: number, expected: number, tolerance = 1e-10) =>
  assert.ok(Math.abs(actual - expected) <= tolerance, `${actual} differs from ${expected}`);

describe("azimuthal geometric modes", () => {
  it("reduces every zero-amplitude mode to the undeformed reference", () => {
    for (const mode of [1, 4, 16, 64, 128]) {
      for (const theta of [0, 0.31, 2.8, 2 * Math.PI]) {
        for (const meridian of [0, 0.7, Math.PI, 4.2]) {
          const actual = azimuthalTorusPoint(theta, meridian, { mode, amplitude: 0, phase: 1.8 });
          const reference = azimuthalTorusPoint(theta, meridian, {
            mode: 0,
            amplitude: 0,
            phase: 0,
          });
          actual.forEach((value, index) => close(value, reference[index]));
        }
      }
    }
  });

  it("closes at 2π and has the declared integer-mode radial periodicity", () => {
    for (const mode of [1, 4, 16, 64, 128]) {
      const parameters = { mode, amplitude: 0.63, phase: 0.79 };
      const theta = 0.42;
      close(
        azimuthalCorrugation(theta, parameters),
        azimuthalCorrugation(theta + (2 * Math.PI) / mode, parameters),
      );
      const initial = azimuthalTorusPoint(theta, 0.87, parameters);
      const wrapped = azimuthalTorusPoint(theta + 2 * Math.PI, 0.87, parameters);
      wrapped.forEach((value, index) => close(value, initial[index]));
      close(
        azimuthalCorrugation(theta, parameters),
        azimuthalCorrugation(theta, { ...parameters, phase: parameters.phase + 2 * Math.PI }),
      );
    }
  });

  it("enforces the bounded parameter domain and the undeformed m=0 meaning", () => {
    for (const mode of [-1, 0.5, 129, NaN, Infinity]) {
      assert.throws(() => validateAzimuthalParameters({ mode, amplitude: 0, phase: 0 }), /Mode/);
    }
    for (const amplitude of [-0.1, 0.8001, NaN, Infinity]) {
      assert.throws(
        () => validateAzimuthalParameters({ mode: 1, amplitude, phase: 0 }),
        /Amplitude/,
      );
    }
    assert.throws(
      () => validateAzimuthalParameters({ mode: 0, amplitude: 0.1, phase: 0 }),
      /undeformed/,
    );
    assert.throws(
      () => validateAzimuthalParameters({ mode: 1, amplitude: 0.1, phase: NaN }),
      /Phase/,
    );
    assert.throws(
      () => azimuthalTorusPoint(Infinity, 0, { mode: 1, amplitude: 0, phase: 0 }),
      /Azimuth/,
    );
    assert.throws(
      () => azimuthalTorusPoint(0, NaN, { mode: 1, amplitude: 0, phase: 0 }),
      /Meridian/,
    );
  });

  it("retains a positive cylindrical radius at the largest allowed corrugation", () => {
    const { majorRadius: R, minorRadius: a, maximumAmplitude } = AZIMUTHAL_GEOMETRY;
    const parameters = { mode: 128, amplitude: maximumAmplitude, phase: Math.PI };
    const inner = azimuthalTorusPoint(0, Math.PI, parameters);
    close(Math.hypot(inner[0], inner[2]), R - a * (1 + maximumAmplitude));
    close(R - a * (1 + maximumAmplitude), 1.21);
    const outer = azimuthalTorusPoint(Math.PI / 128, 0, parameters);
    close(Math.hypot(outer[0], outer[2]), R + a * (1 + maximumAmplitude));
  });

  it("allocates at least 32 intervals per wave through mode 128", () => {
    for (let mode = 1; mode <= 128; mode += 1) {
      const resolution = azimuthalResolution(mode);
      assert.ok(resolution.azimuthalSegments >= 32 * mode);
      assert.ok(resolution.azimuthalSegments >= 256);
      assert.equal(resolution.meridianSegments, 32);
    }
    assert.equal(azimuthalResolution(128).azimuthalSegments, 4096);
    assert.throws(() => azimuthalResolution(129), /Mode/);
  });

  it("builds finite, seam-closed meshes with unit normals at both domain extremes", () => {
    for (const parameters of [
      { mode: 0, amplitude: 0, phase: 0 },
      { mode: 128, amplitude: 0.8, phase: 1.7 },
    ]) {
      const mesh = buildAzimuthalMesh(parameters);
      const stride = mesh.meridianSegments + 1;
      const vertices = (mesh.azimuthalSegments + 1) * stride;
      assert.equal(mesh.positions.length, vertices * 3);
      assert.equal(mesh.normals.length, vertices * 3);
      assert.equal(mesh.indices.length, mesh.azimuthalSegments * mesh.meridianSegments * 6);
      for (let index = 0; index < mesh.positions.length; index += 3) {
        assert.ok(
          Number.isFinite(mesh.positions[index]) &&
            Number.isFinite(mesh.positions[index + 1]) &&
            Number.isFinite(mesh.positions[index + 2]),
        );
        close(
          Math.hypot(mesh.normals[index], mesh.normals[index + 1], mesh.normals[index + 2]),
          1,
          1e-6,
        );
        assert.ok(Math.hypot(mesh.positions[index], mesh.positions[index + 2]) >= 1.21 - 1e-6);
      }
      for (const index of mesh.indices) assert.ok(index >= 0 && index < vertices);
      for (let j = 0; j < stride * 3; j += 1) {
        close(mesh.positions[j], mesh.positions[mesh.azimuthalSegments * stride * 3 + j], 1e-6);
        close(mesh.normals[j], mesh.normals[mesh.azimuthalSegments * stride * 3 + j], 1e-6);
      }
    }
  });

  it("samples the same normalized displacement for full and single-wavelength plots", () => {
    const parameters = { mode: 128, amplitude: 0.8, phase: 0 };
    const full = sampleAzimuthalProfile(parameters);
    const detail = sampleAzimuthalProfile(parameters, "wavelength");
    assert.equal(full.length, 4097);
    assert.equal(detail.length, 257);
    close(full.at(-1)!.theta, 2 * Math.PI);
    close(detail.at(-1)!.theta, (2 * Math.PI) / 128);
    close(detail[0].value, 0.8);
    close(detail[128].value, -0.8);
    for (const point of full) close(point.value, azimuthalCorrugation(point.theta, parameters));
  });
});
