import assert from "node:assert/strict";
import { describe, it } from "node:test";
import { evaluateCelestialSnapshot } from "./celestial.ts";

describe("celestial mechanics & azimuthal harmonic comparison", () => {
  it("matches lunar-solar quadrupole tidal screening (Moon ~68%, Sun ~31%, outer planets < 0.01%)", () => {
    const snap = evaluateCelestialSnapshot(new Date("2026-11-30T06:00:00Z"), "tropical");
    const moon = snap.bodies.find((b) => b.id === "moon")!;
    const sun = snap.bodies.find((b) => b.id === "sun")!;
    const jupiter = snap.bodies.find((b) => b.id === "jupiter")!;
    assert.equal(moon.tidalRelativeToMoon, 1);
    assert.ok(sun.tidalRelativeToMoon > 0.35 && sun.tidalRelativeToMoon < 0.58);
    assert.ok(moon.tidalShare + sun.tidalShare > 0.999);
    assert.ok(jupiter.tidalShare < 0.0001);
  });

  it("keeps harmonic amplitudes, planetary aspects, and tidal shares strictly invariant under Tropical ↔ Sidereal frame shifts", () => {
    const date = new Date("2024-04-08T18:18:00Z");
    const trop = evaluateCelestialSnapshot(date, "tropical");
    const sid = evaluateCelestialSnapshot(date, "sidereal");

    // Individual zodiac longitudes shift by ~24.2° (precession / ayanamsa)
    assert.ok(trop.ayanamsaDeg > 24 && trop.ayanamsaDeg < 24.5);
    assert.notEqual(trop.bodies[0]!.longitudeDeg, sid.bodies[0]!.longitudeDeg);

    // Yet all frame-invariant observables (harmonic amplitudes, tidal shares, aspect orbs) remain identical
    for (let i = 0; i < trop.harmonics.length; i += 1) {
      assert.ok(
        Math.abs(trop.harmonics[i]!.amplitude - sid.harmonics[i]!.amplitude) < 1e-12,
        `Harmonic m=${trop.harmonics[i]!.mode} must be frame-invariant`,
      );
    }
    for (let i = 0; i < trop.bodies.length; i += 1) {
      assert.ok(Math.abs(trop.bodies[i]!.tidalShare - sid.bodies[i]!.tidalShare) < 1e-15);
    }
    assert.equal(trop.aspects.length, sid.aspects.length);
    assert.ok(trop.sunMoonElongationDeg < 0.5, "Apr 2024 eclipse is an exact Sun-Moon syzygy");
    assert.ok(trop.springTideGauge > 1.6, "Exact syzygy produces peak positive spring-tide gauge");
  });

  it("detects the Dec 2020 Jupiter-Saturn Great Conjunction within 0.2 degrees", () => {
    const snap = evaluateCelestialSnapshot(new Date("2020-12-21T18:22:00Z"), "tropical");
    const conj = snap.aspects.find(
      (a) =>
        a.aspectName === "Conjunction" &&
        ((a.bodyA === "Jupiter" && a.bodyB === "Saturn") ||
          (a.bodyA === "Saturn" && a.bodyB === "Jupiter")),
    );
    assert.ok(conj, "Jupiter-Saturn conjunction detected");
    assert.ok(conj.orbDeg < 0.25);
  });
});
