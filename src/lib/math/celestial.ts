import * as Astronomy from "astronomy-engine";

export type ZodiacFrame = "tropical" | "sidereal";

export type CelestialVantage = "geocentric" | "heliocentric" | "galactocentric";

export interface CelestialBodyState {
  readonly id: string;
  readonly name: string;
  readonly symbol: string;
  /** Ecliptic longitude in degrees [0, 360) in the selected frame (geocentric). */
  readonly longitudeDeg: number;
  /** Geocentric distance in AU. */
  readonly distanceAu: number;
  /** Heliocentric ecliptic longitude in degrees [0, 360) (0 for Sun). */
  readonly helioLongitudeDeg: number;
  /** Heliocentric distance from the Sun in AU (0 for Sun). */
  readonly helioDistanceAu: number;
  /** Zodiac sign label in the selected frame. */
  readonly sign: string;
  /** Degree within the 30° sign [0, 30). */
  readonly degreeInSign: number;
  /** Relative quadrupole tidal strength T_k ∝ GM_k / d_k³ normalized to the Moon = 1. */
  readonly tidalRelativeToMoon: number;
  /** Share of total solar-system quadrupole tidal strength at Earth's center (0..1). */
  readonly tidalShare: number;
}

export interface CelestialHarmonicEntry {
  readonly mode: number;
  readonly aspectName: string;
  readonly angleDeg: number;
  /** Frame-invariant azimuthal harmonic amplitude A_m = (1/N) |Σ e^{i m λ_k}| ∈ [0, 1]. */
  readonly amplitude: number;
  /** Phase in radians [0, 2π) in the selected frame. */
  readonly phaseRad: number;
}

export interface PlanetaryAspect {
  readonly bodyA: string;
  readonly bodyB: string;
  readonly aspectName: string;
  readonly targetDeg: number;
  readonly separationDeg: number;
  readonly orbDeg: number;
  readonly harmonicMode: number;
}

export interface CelestialSnapshot {
  readonly isoDate: string;
  readonly frame: ZodiacFrame;
  /** Obliquity of the ecliptic ε (Equatorial ↔ Ecliptic SO(3) tilt, degrees). */
  readonly obliquityDeg: number;
  /** Precession / Lahiri ayanamsa ψ (Tropical ↔ Sidereal SO(3) shift, degrees). */
  readonly ayanamsaDeg: number;
  /** Greenwich Mean Sidereal Time angle (Local Horizon ↔ Equatorial SO(3) spin, degrees). */
  readonly gmstDeg: number;
  /** Earth's heliocentric ecliptic longitude in degrees [0, 360). */
  readonly earthHelioLongitudeDeg: number;
  /** Earth's heliocentric distance from the Sun in AU. */
  readonly earthHelioDistanceAu: number;
  /** Sun's orbital azimuth around Sagittarius A* (degrees; 1 rev ≈ 225 Myr). */
  readonly galacticOrbitDeg: number;
  /** Sun's vertical height above the Milky Way midplane in parsecs (≈ +20.8 pc today, ±70 pc oscillation). */
  readonly galacticZpc: number;
  /** Sun's galactocentric orbital speed in km/s (≈ 230 km/s). */
  readonly galacticSpeedKmS: number;
  /** Distance from Sun to Sagittarius A* in kpc (GRAVITY 2019: 8.178 kpc). */
  readonly solarCircleKpc: number;
  readonly bodies: readonly CelestialBodyState[];
  readonly harmonics: readonly CelestialHarmonicEntry[];
  readonly dominantHarmonic: CelestialHarmonicEntry;
  readonly aspects: readonly PlanetaryAspect[];
  /** Suggested Serrin tidal gauge a ∈ [-2.2, 2.2] reflecting live Moon–Sun spring/neap tidal alignment. */
  readonly springTideGauge: number;
  /** Sun–Moon elongation in degrees [0, 180] (0°/180° = spring tide, 90° = neap tide). */
  readonly sunMoonElongationDeg: number;
}

export interface CelestialPreset {
  readonly id: string;
  readonly label: string;
  readonly isoDate: string;
  readonly note: string;
}

export const CELESTIAL_PRESETS: readonly CelestialPreset[] = Object.freeze([
  {
    id: "live",
    label: "Live sky (now)",
    isoDate: "",
    note: "Current UTC ephemeris via VSOP87 / ELP2000.",
  },
  {
    id: "great-conjunction-2020",
    label: "Great Conjunction · Dec 2020",
    isoDate: "2020-12-21T18:22:00Z",
    note: "Jupiter–Saturn 0.1° conjunction (m = 1 alignment peak).",
  },
  {
    id: "eclipse-2024",
    label: "Total Solar Eclipse · Apr 2024",
    isoDate: "2024-04-08T18:18:00Z",
    note: "Sun–Moon exact syzygy: maximum spring-tide quadrupole alignment.",
  },
  {
    id: "j2000",
    label: "J2000.0 Reference Epoch",
    isoDate: "2000-01-01T12:00:00Z",
    note: "Standard IAU astronomical reference frame epoch.",
  },
]);

const AU_KM = 149_597_870.7;

const ZODIAC_SIGNS = [
  "Aries",
  "Taurus",
  "Gemini",
  "Cancer",
  "Leo",
  "Virgo",
  "Libra",
  "Scorpio",
  "Sagittarius",
  "Capricorn",
  "Aquarius",
  "Pisces",
] as const;

interface BodySpec {
  readonly id: string;
  readonly name: string;
  readonly symbol: string;
  readonly body: Astronomy.Body;
  /** Standard gravitational parameter GM in km³/s² (IAU / JPL DE440). */
  readonly gmKm3s2: number;
}

const BODIES: readonly BodySpec[] = [
  { id: "moon", name: "Moon", symbol: "☽", body: Astronomy.Body.Moon, gmKm3s2: 4_902.8001 },
  { id: "sun", name: "Sun", symbol: "☉", body: Astronomy.Body.Sun, gmKm3s2: 1.3271244e11 },
  { id: "mercury", name: "Mercury", symbol: "☿", body: Astronomy.Body.Mercury, gmKm3s2: 22_031.8686 },
  { id: "venus", name: "Venus", symbol: "♀", body: Astronomy.Body.Venus, gmKm3s2: 324_858.592 },
  { id: "mars", name: "Mars", symbol: "♂", body: Astronomy.Body.Mars, gmKm3s2: 42_828.3752 },
  { id: "jupiter", name: "Jupiter", symbol: "♃", body: Astronomy.Body.Jupiter, gmKm3s2: 126_686_534 },
  { id: "saturn", name: "Saturn", symbol: "♄", body: Astronomy.Body.Saturn, gmKm3s2: 37_931_207.7 },
  { id: "uranus", name: "Uranus", symbol: "♅", body: Astronomy.Body.Uranus, gmKm3s2: 5_793_951.3 },
  { id: "neptune", name: "Neptune", symbol: "♆", body: Astronomy.Body.Neptune, gmKm3s2: 6_835_099.5 },
];

const HARMONIC_SPECS: readonly { mode: number; aspectName: string; angleDeg: number }[] = [
  { mode: 1, aspectName: "Conjunction", angleDeg: 0 },
  { mode: 2, aspectName: "Opposition", angleDeg: 180 },
  { mode: 3, aspectName: "Trine", angleDeg: 120 },
  { mode: 4, aspectName: "Square", angleDeg: 90 },
  { mode: 6, aspectName: "Sextile", angleDeg: 60 },
  { mode: 12, aspectName: "Zodiacal 12-div", angleDeg: 30 },
];

const ASPECT_SPECS: readonly { name: string; targetDeg: number; maxOrb: number; mode: number }[] = [
  { name: "Conjunction", targetDeg: 0, maxOrb: 4.5, mode: 1 },
  { name: "Sextile", targetDeg: 60, maxOrb: 3.5, mode: 6 },
  { name: "Square", targetDeg: 90, maxOrb: 4.0, mode: 4 },
  { name: "Trine", targetDeg: 120, maxOrb: 4.0, mode: 3 },
  { name: "Opposition", targetDeg: 180, maxOrb: 4.5, mode: 2 },
];

function wrapDeg(deg: number): number {
  const m = deg % 360;
  return m < 0 ? m + 360 : m;
}

function angularSeparationDeg(a: number, b: number): number {
  const diff = Math.abs(wrapDeg(a - b));
  return diff > 180 ? 360 - diff : diff;
}

/** Standard Lahiri ayanamsa (precession offset between Tropical and Sidereal frames, degrees). */
export function lahiriAyanamsaDeg(date: Date): number {
  const year = 2000 + (date.getTime() - Date.UTC(2000, 0, 1, 12, 0, 0)) / (365.25 * 86400_000);
  return 23.853055 + 0.013969 * (year - 2000);
}

/** Mean obliquity of the ecliptic ε in degrees (IAU 2006 / Laskar polynomial). */
export function meanObliquityDeg(date: Date): number {
  const centuries = (date.getTime() - Date.UTC(2000, 0, 1, 12, 0, 0)) / (36525 * 86400_000);
  return 23.4392911 - 0.0130042 * centuries;
}

export function evaluateCelestialSnapshot(
  date: Date = new Date(),
  frame: ZodiacFrame = "tropical",
): CelestialSnapshot {
  const time = Astronomy.MakeTime(date);
  const ayanamsaDeg = lahiriAyanamsaDeg(date);
  const obliquityDeg = meanObliquityDeg(date);
  const gmstDeg = wrapDeg(Astronomy.SiderealTime(time) * 15);
  const frameShift = frame === "sidereal" ? ayanamsaDeg : 0;

  const earthHelioVec = Astronomy.HelioVector(Astronomy.Body.Earth, time);
  const earthHelioEcl = Astronomy.Ecliptic(earthHelioVec);
  const earthHelioLongitudeDeg = wrapDeg(earthHelioEcl.elon - frameShift);
  const earthHelioDistanceAu = Math.hypot(earthHelioVec.x, earthHelioVec.y, earthHelioVec.z);

  const rawBodies = BODIES.map((spec) => {
    const vec = Astronomy.GeoVector(spec.body, time, true);
    const ecl = Astronomy.Ecliptic(vec);
    const distAu = Math.hypot(vec.x, vec.y, vec.z);
    const distKm = distAu * AU_KM;
    // Quadrupole tidal acceleration gradient 2 GM / d³ (in s⁻²)
    const tidalRaw = (2 * spec.gmKm3s2) / (distKm * distKm * distKm);
    const lon = wrapDeg(ecl.elon - frameShift);
    const signIndex = Math.floor(lon / 30) % 12;

    let helioLongitudeDeg = 0;
    let helioDistanceAu = 0;
    if (spec.body === Astronomy.Body.Sun) {
      helioLongitudeDeg = 0;
      helioDistanceAu = 0;
    } else if (spec.body === Astronomy.Body.Moon) {
      helioLongitudeDeg = earthHelioLongitudeDeg;
      helioDistanceAu = earthHelioDistanceAu;
    } else {
      const hVec = Astronomy.HelioVector(spec.body, time);
      const hEcl = Astronomy.Ecliptic(hVec);
      helioLongitudeDeg = wrapDeg(hEcl.elon - frameShift);
      helioDistanceAu = Math.hypot(hVec.x, hVec.y, hVec.z);
    }

    return {
      spec,
      lon,
      distAu,
      helioLongitudeDeg,
      helioDistanceAu,
      tidalRaw,
      sign: ZODIAC_SIGNS[signIndex] ?? "Aries",
      degreeInSign: lon - signIndex * 30,
    };
  });

  const moonTidal = rawBodies[0]?.tidalRaw || 1;
  const totalTidal = rawBodies.reduce((acc, b) => acc + b.tidalRaw, 0) || 1;

  const bodies: CelestialBodyState[] = rawBodies.map((b) => ({
    id: b.spec.id,
    name: b.spec.name,
    symbol: b.spec.symbol,
    longitudeDeg: b.lon,
    distanceAu: b.distAu,
    helioLongitudeDeg: b.helioLongitudeDeg,
    helioDistanceAu: b.helioDistanceAu,
    sign: b.sign,
    degreeInSign: b.degreeInSign,
    tidalRelativeToMoon: b.tidalRaw / moonTidal,
    tidalShare: b.tidalRaw / totalTidal,
  }));

  // Azimuthal harmonic spectrum A_m = (1/N) |Σ e^{i m λ_k}| (strictly SO(3) / frame-shift invariant)
  const harmonics: CelestialHarmonicEntry[] = HARMONIC_SPECS.map((h) => {
    let re = 0;
    let im = 0;
    for (const b of bodies) {
      const angle = (b.longitudeDeg * Math.PI * h.mode) / 180;
      re += Math.cos(angle);
      im += Math.sin(angle);
    }
    const amplitude = Math.hypot(re, im) / bodies.length;
    const rawPhase = Math.atan2(im, re);
    const phaseRad = rawPhase < 0 ? rawPhase + Math.PI * 2 : rawPhase;
    return {
      mode: h.mode,
      aspectName: h.aspectName,
      angleDeg: h.angleDeg,
      amplitude,
      phaseRad,
    };
  });

  const dominantHarmonic = harmonics.reduce(
    (best, curr) => (curr.amplitude > best.amplitude ? curr : best),
    harmonics[0]!,
  );

  // Pairwise major aspects within tight orbs (strictly invariant under Tropical ↔ Sidereal)
  const aspects: PlanetaryAspect[] = [];
  for (let i = 0; i < bodies.length; i += 1) {
    for (let j = i + 1; j < bodies.length; j += 1) {
      const sep = angularSeparationDeg(bodies[i]!.longitudeDeg, bodies[j]!.longitudeDeg);
      for (const spec of ASPECT_SPECS) {
        const orb = Math.abs(sep - spec.targetDeg);
        if (orb <= spec.maxOrb) {
          aspects.push({
            bodyA: bodies[i]!.name,
            bodyB: bodies[j]!.name,
            aspectName: spec.name,
            targetDeg: spec.targetDeg,
            separationDeg: sep,
            orbDeg: orb,
            harmonicMode: spec.mode,
          });
          break;
        }
      }
    }
  }
  aspects.sort((a, b) => a.orbDeg - b.orbDeg);

  // Live Moon–Sun spring/neap tidal quadrupole alignment → maps cleanly to Serrin gauge a ∈ [-1.8, +1.8]
  const moonLon = bodies[0]!.longitudeDeg;
  const sunLon = bodies[1]!.longitudeDeg;
  const sunMoonElongationDeg = angularSeparationDeg(sunLon, moonLon);
  // cos(2 Δλ) = +1 at New/Full Moon (spring tide alignment), -1 at Quarter Moon (neap quadrature)
  const springTideGauge = Number((1.65 * Math.cos((2 * sunMoonElongationDeg * Math.PI) / 180)).toFixed(2));

  // Sun's galactocentric orbit around Sagittarius A* (GRAVITY 2019: R_0 = 8.178 kpc, v_0 ≈ 230 km/s,
  // galactic year ≈ 225 Myr, vertical oscillation ±70 pc with ~64 Myr period, currently +20.8 pc north).
  const yearsSinceJ2000 = (date.getTime() - Date.UTC(2000, 0, 1, 12, 0, 0)) / (365.25 * 86400_000);
  const galacticOrbitDeg = wrapDeg(270 + (yearsSinceJ2000 / 225_000_000) * 360);
  const galacticZpc = 70 * Math.sin(0.302 + (2 * Math.PI * yearsSinceJ2000) / 64_000_000);

  return {
    isoDate: date.toISOString(),
    frame,
    obliquityDeg,
    ayanamsaDeg,
    gmstDeg,
    earthHelioLongitudeDeg,
    earthHelioDistanceAu,
    galacticOrbitDeg,
    galacticZpc,
    galacticSpeedKmS: 230,
    solarCircleKpc: 8.178,
    bodies,
    harmonics,
    dominantHarmonic,
    aspects: aspects.slice(0, 8),
    springTideGauge,
    sunMoonElongationDeg,
  };
}
