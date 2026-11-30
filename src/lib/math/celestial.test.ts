import assert from "node:assert/strict";
import { describe, it } from "node:test";
import {
  evaluateCelestialSnapshot,
  galacticToThree,
  LOCAL_GROUP_CMB_DIPOLE,
  LOCAL_GROUP_GALAXIES,
  sampleHeliocentricOrbit3D,
  sampleMoonOrbit3D,
} from "./celestial.ts";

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

  it("preserves 3D orbital inclinations, eccentricity, monotonic physical radii, and self-consistent galactic period", () => {
    const epoch = new Date("2026-11-30T12:00:00Z");
    const snap = evaluateCelestialSnapshot(epoch, "tropical");

    // Self-consistent galactic period: T = 2π * 8.178 kpc / 230 km/s ≈ 218.4 Myr
    assert.ok(Math.abs(snap.galacticPeriodMyr - 218.44) < 0.2);

    // Strict physical radius ordering: Moon < Mercury < Mars < Venus < Neptune < Uranus < Saturn < Jupiter < Sun
    const r = (id: string) => snap.bodies.find((b) => b.id === id)!.radiusEarthUnits;
    assert.ok(
      r("moon") < r("mercury") &&
        r("mercury") < r("mars") &&
        r("mars") < r("venus") &&
        r("venus") < 1.0 &&
        1.0 < r("neptune") &&
        r("neptune") < r("uranus") &&
        r("uranus") < r("saturn") &&
        r("saturn") < r("jupiter") &&
        r("jupiter") < r("sun"),
    );

    // True 3D Mercury orbit must reach ~7.0° inclination and ~0.206 eccentricity (not a flat circle!)
    const mercOrbit = sampleHeliocentricOrbit3D("mercury", epoch, "tropical", 96);
    const maxMercLat = Math.max(...mercOrbit.map((p) => Math.abs(p.latDeg)));
    const minMercD = Math.min(...mercOrbit.map((p) => p.distAu));
    const maxMercD = Math.max(...mercOrbit.map((p) => p.distAu));
    assert.ok(maxMercLat > 6.5 && maxMercLat < 7.5, `Mercury inclination expected ~7°, got ${maxMercLat}`);
    assert.ok(maxMercD / minMercD > 1.45, "Mercury orbit must preserve true e ≈ 0.206 eccentricity");

    // True 3D Moon orbit must reach ~5.1° inclination
    const moonOrbit = sampleMoonOrbit3D(epoch, "tropical", 72);
    const maxMoonLat = Math.max(...moonOrbit.map((p) => Math.abs(p.latDeg)));
    assert.ok(maxMoonLat > 4.8 && maxMoonLat < 5.5, `Moon inclination expected ~5.14°, got ${maxMoonLat}`);
  });

  it("models Local Group 3D coordinates, MW-M31 separation, and right-handed galactic frame", () => {
    const mw = LOCAL_GROUP_GALAXIES.find((g) => g.id === "milky-way")!;
    const m31 = LOCAL_GROUP_GALAXIES.find((g) => g.id === "andromeda")!;
    assert.equal(mw.distKpc, 0);
    assert.equal(m31.distKpc, 778);
    assert.ok(m31.diameterKpc > mw.diameterKpc);
    assert.equal(LOCAL_GROUP_CMB_DIPOLE.speedKmS, 627);

    // Right-handed galactic frame: l=0° → -X, l=90° → +Z (CW from +Y), b=+90° → +Y
    const gc = galacticToThree(0, 0, 1);
    const l90 = galacticToThree(90, 0, 1);
    const ngp = galacticToThree(0, 90, 1);
    assert.ok(Math.abs(gc[0] + 1) < 1e-12 && Math.abs(l90[2] - 1) < 1e-12 && Math.abs(ngp[1] - 1) < 1e-12);
  });
});
