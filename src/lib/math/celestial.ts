import * as Astronomy from "astronomy-engine";

export type ZodiacFrame = "tropical" | "sidereal";

export type CelestialVantage =
  | "geocentric"
  | "heliocentric"
  | "galactocentric"
  | "local-group";

export type CelestialScaleMode = "schematic" | "log-relative" | "true-au";

export interface CelestialBodyState {
  readonly id: string;
  readonly name: string;
  readonly symbol: string;
  /** Ecliptic longitude in degrees [0, 360) in the selected frame (geocentric). */
  readonly longitudeDeg: number;
  /** Ecliptic latitude in degrees [-90, 90] (geocentric). */
  readonly latitudeDeg: number;
  /** Geocentric distance in AU. */
  readonly distanceAu: number;
  /** Heliocentric ecliptic longitude in degrees [0, 360) (0 for Sun). */
  readonly helioLongitudeDeg: number;
  /** Heliocentric ecliptic latitude in degrees [-90, 90] (0 for Sun). */
  readonly helioLatitudeDeg: number;
  /** Heliocentric distance from the Sun in AU (0 for Sun). */
  readonly helioDistanceAu: number;
  /** True physical equatorial radius in Earth radii (R_Earth = 1). */
  readonly radiusEarthUnits: number;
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
  /** Frame-invariant SO(2) ecliptic-azimuthal harmonic amplitude A_m = (1/N) |Σ e^{i m λ_k}| ∈ [0, 1]. */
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
  /** Precession / Lahiri ayanamsa ψ (Tropical ↔ Sidereal SO(2) shift, degrees). */
  readonly ayanamsaDeg: number;
  /** Greenwich Mean Sidereal Time angle (Local Horizon ↔ Equatorial SO(3) spin, degrees). */
  readonly gmstDeg: number;
  /** Earth's heliocentric ecliptic longitude in degrees [0, 360). */
  readonly earthHelioLongitudeDeg: number;
  /** Earth's heliocentric ecliptic latitude in degrees [-90, 90]. */
  readonly earthHelioLatitudeDeg: number;
  /** Earth's heliocentric distance from the Sun in AU. */
  readonly earthHelioDistanceAu: number;
  /** Sun's orbital azimuth around Sagittarius A* (degrees). */
  readonly galacticOrbitDeg: number;
  /** Sun's vertical height above the Milky Way midplane in parsecs (≈ +20.8 pc today, ±70 pc oscillation). */
  readonly galacticZpc: number;
  /** Sun's galactocentric orbital speed in km/s (≈ 230 km/s). */
  readonly galacticSpeedKmS: number;
  /** Distance from Sun to Sagittarius A* in kpc (GRAVITY 2019: 8.178 kpc). */
  readonly solarCircleKpc: number;
  /** Algebraically self-consistent galactic orbital period T = 2π R_0 / v_0 in Myr (218.4 Myr). */
  readonly galacticPeriodMyr: number;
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

export interface LocalGroupGalaxySpec {
  readonly id: string;
  readonly name: string;
  readonly kind: "spiral" | "dwarf-spiral" | "elliptical";
  /** Galactic longitude l (deg) from Milky Way. */
  readonly lDeg: number;
  /** Galactic latitude b (deg) from Milky Way. */
  readonly bDeg: number;
  /** Distance from Milky Way center in kpc (McConnachie 2012 / van der Marel et al.). */
  readonly distKpc: number;
  /** Optical disk diameter in kpc. */
  readonly diameterKpc: number;
  /** Virial mass estimate in 10^12 solar masses. */
  readonly mass1e12Msun: number;
  /** Spin-axis pole in Galactic coordinates (l, b) degrees. */
  readonly spinPoleL: number;
  readonly spinPoleB: number;
  /** Characteristic outer-disk rotation period in Myr. */
  readonly rotationPeriodMyr: number;
  readonly armCount: number;
  readonly coreColor: string;
  readonly armColor: string;
}

/** Real 3D Local Group catalog (positions in Galactic coordinates, shifted to barycenter in 3D scene). */
export const LOCAL_GROUP_GALAXIES: readonly LocalGroupGalaxySpec[] = Object.freeze([
  {
    id: "milky-way",
    name: "Milky Way",
    kind: "spiral",
    lDeg: 0,
    bDeg: 0,
    distKpc: 0,
    diameterKpc: 32,
    mass1e12Msun: 1.15,
    spinPoleL: 0,
    spinPoleB: 90, // Defines Galactic Plane (clockwise viewed from +Y NGP)
    rotationPeriodMyr: 218.4,
    armCount: 4,
    coreColor: "#ffdca0",
    armColor: "#78c8ff",
  },
  {
    id: "andromeda",
    name: "Andromeda (M31)",
    kind: "spiral",
    lDeg: 121.2,
    bDeg: -21.6,
    distKpc: 778,
    diameterKpc: 46.5,
    mass1e12Msun: 1.5,
    spinPoleL: 240,
    spinPoleB: -25, // Sharply tilted disk relative to Milky Way plane
    rotationPeriodMyr: 260,
    armCount: 2,
    coreColor: "#ffe4b5",
    armColor: "#a8c6ff",
  },
  {
    id: "triangulum",
    name: "Triangulum (M33)",
    kind: "spiral",
    lDeg: 133.6,
    bDeg: -31.3,
    distKpc: 859,
    diameterKpc: 18.7,
    mass1e12Msun: 0.05,
    spinPoleL: 315,
    spinPoleB: 42,
    rotationPeriodMyr: 175,
    armCount: 2,
    coreColor: "#d9ecff",
    armColor: "#70e2f0",
  },
  {
    id: "lmc",
    name: "Large Magellanic Cloud",
    kind: "dwarf-spiral",
    lDeg: 280.5,
    bDeg: -32.9,
    distKpc: 49.6,
    diameterKpc: 9.8,
    mass1e12Msun: 0.14,
    spinPoleL: 185,
    spinPoleB: -45,
    rotationPeriodMyr: 140,
    armCount: 2,
    coreColor: "#d8e6ff",
    armColor: "#8ec5ff",
  },
  {
    id: "smc",
    name: "Small Magellanic Cloud",
    kind: "dwarf-spiral",
    lDeg: 302.8,
    bDeg: -44.3,
    distKpc: 62.4,
    diameterKpc: 5.8,
    mass1e12Msun: 0.01,
    spinPoleL: 210,
    spinPoleB: -20,
    rotationPeriodMyr: 160,
    armCount: 2,
    coreColor: "#cfe0ff",
    armColor: "#9eb8e8",
  },
  {
    id: "m110",
    name: "M110",
    kind: "elliptical",
    lDeg: 120.7,
    bDeg: -21.1,
    distKpc: 820,
    diameterKpc: 5.2,
    mass1e12Msun: 0.004,
    spinPoleL: 120,
    spinPoleB: 10,
    rotationPeriodMyr: 320,
    armCount: 0,
    coreColor: "#f3d8b0",
    armColor: "#d9b98c",
  },
  {
    id: "ngc6822",
    name: "NGC 6822 (Barnard's)",
    kind: "dwarf-spiral",
    lDeg: 25.3,
    bDeg: -18.4,
    distKpc: 490,
    diameterKpc: 2.8,
    mass1e12Msun: 0.003,
    spinPoleL: 70,
    spinPoleB: 30,
    rotationPeriodMyr: 190,
    armCount: 2,
    coreColor: "#c8e0f5",
    armColor: "#89b7e0",
  },
]);

/** Local Group bulk velocity relative to the Cosmic Microwave Background (Kogut et al. / Planck): 627 km/s toward Shapley / Great Attractor. */
export const LOCAL_GROUP_CMB_DIPOLE = Object.freeze({
  lDeg: 276,
  bDeg: 30,
  speedKmS: 627,
  mwM31ApproachKmS: 110, // van der Marel et al. (HST): ~110 km/s radial infall → ~4.5 Gyr first passage
});

/** Right-handed Galactic (l, b, r) → Three.js (+Y = NGP b=+90°, -X = l=0°, +Z = l=90° CW). */
export function galacticToThree(lDeg: number, bDeg: number, r: number): [number, number, number] {
  const l = (lDeg * Math.PI) / 180;
  const b = (bDeg * Math.PI) / 180;
  const cosB = Math.cos(b);
  return [-r * cosB * Math.cos(l), r * Math.sin(b), r * cosB * Math.sin(l)];
}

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
  /** True equatorial radius in Earth radii (R_Earth = 6,378.137 km). */
  readonly radiusEarthUnits: number;
  /** Sidereal orbital period in days (for 3D closed orbit sampling). */
  readonly orbitalPeriodDays: number;
}

const BODIES: readonly BodySpec[] = [
  { id: "moon", name: "Moon", symbol: "☽", body: Astronomy.Body.Moon, gmKm3s2: 4_902.8001, radiusEarthUnits: 0.2727, orbitalPeriodDays: 27.32166 },
  { id: "sun", name: "Sun", symbol: "☉", body: Astronomy.Body.Sun, gmKm3s2: 1.3271244e11, radiusEarthUnits: 109.1, orbitalPeriodDays: 0 },
  { id: "mercury", name: "Mercury", symbol: "☿", body: Astronomy.Body.Mercury, gmKm3s2: 22_031.8686, radiusEarthUnits: 0.3829, orbitalPeriodDays: 87.9691 },
  { id: "venus", name: "Venus", symbol: "♀", body: Astronomy.Body.Venus, gmKm3s2: 324_858.592, radiusEarthUnits: 0.9499, orbitalPeriodDays: 224.701 },
  { id: "mars", name: "Mars", symbol: "♂", body: Astronomy.Body.Mars, gmKm3s2: 42_828.3752, radiusEarthUnits: 0.532, orbitalPeriodDays: 686.98 },
  { id: "jupiter", name: "Jupiter", symbol: "♃", body: Astronomy.Body.Jupiter, gmKm3s2: 126_686_534, radiusEarthUnits: 11.209, orbitalPeriodDays: 4332.59 },
  { id: "saturn", name: "Saturn", symbol: "♄", body: Astronomy.Body.Saturn, gmKm3s2: 37_931_207.7, radiusEarthUnits: 9.449, orbitalPeriodDays: 10759.22 },
  { id: "uranus", name: "Uranus", symbol: "♅", body: Astronomy.Body.Uranus, gmKm3s2: 5_793_951.3, radiusEarthUnits: 4.007, orbitalPeriodDays: 30688.5 },
  { id: "neptune", name: "Neptune", symbol: "♆", body: Astronomy.Body.Neptune, gmKm3s2: 6_835_099.5, radiusEarthUnits: 3.883, orbitalPeriodDays: 60195 },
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

export interface OrbitSample3D {
  readonly lonDeg: number;
  readonly latDeg: number;
  readonly distAu: number;
}

/** Sample a body's true 3D inclined, eccentric heliocentric orbit directly from VSOP87. */
export function sampleHeliocentricOrbit3D(
  bodyId: string,
  epoch: Date,
  frame: ZodiacFrame = "tropical",
  steps = 96,
): readonly OrbitSample3D[] {
  const frameShift = frame === "sidereal" ? lahiriAyanamsaDeg(epoch) : 0;
  let body: Astronomy.Body;
  let periodDays: number;
  if (bodyId === "earth") {
    body = Astronomy.Body.Earth;
    periodDays = 365.25636;
  } else {
    const spec = BODIES.find((b) => b.id === bodyId);
    if (!spec || spec.orbitalPeriodDays <= 0 || spec.id === "moon") return [];
    body = spec.body;
    periodDays = spec.orbitalPeriodDays;
  }
  const baseMs = epoch.getTime();
  const pts: OrbitSample3D[] = [];
  for (let i = 0; i <= steps; i += 1) {
    const t = Astronomy.MakeTime(new Date(baseMs + (i / steps) * periodDays * 86400_000));
    const hVec = Astronomy.HelioVector(body, t);
    const hEcl = Astronomy.Ecliptic(hVec);
    pts.push({
      lonDeg: wrapDeg(hEcl.elon - frameShift),
      latDeg: hEcl.elat,
      distAu: Math.hypot(hVec.x, hVec.y, hVec.z),
    });
  }
  return pts;
}

/** Sample the Moon's true 3D 5.145°-inclined elliptical geocentric orbit from ELP2000. */
export function sampleMoonOrbit3D(
  epoch: Date,
  frame: ZodiacFrame = "tropical",
  steps = 72,
): readonly OrbitSample3D[] {
  const frameShift = frame === "sidereal" ? lahiriAyanamsaDeg(epoch) : 0;
  const periodDays = 27.32166;
  const baseMs = epoch.getTime();
  const pts: OrbitSample3D[] = [];
  for (let i = 0; i <= steps; i += 1) {
    const t = Astronomy.MakeTime(new Date(baseMs + (i / steps) * periodDays * 86400_000));
    const vec = Astronomy.GeoVector(Astronomy.Body.Moon, t, true);
    const ecl = Astronomy.Ecliptic(vec);
    pts.push({
      lonDeg: wrapDeg(ecl.elon - frameShift),
      latDeg: ecl.elat,
      distAu: Math.hypot(vec.x, vec.y, vec.z),
    });
  }
  return pts;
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
  const earthHelioLatitudeDeg = earthHelioEcl.elat;
  const earthHelioDistanceAu = Math.hypot(earthHelioVec.x, earthHelioVec.y, earthHelioVec.z);

  const rawBodies = BODIES.map((spec) => {
    const vec = Astronomy.GeoVector(spec.body, time, true);
    const ecl = Astronomy.Ecliptic(vec);
    const distAu = Math.hypot(vec.x, vec.y, vec.z);
    const distKm = distAu * AU_KM;
    // Quadrupole tidal acceleration gradient 2 GM / d³ (in s⁻²)
    const tidalRaw = (2 * spec.gmKm3s2) / (distKm * distKm * distKm);
    const lon = wrapDeg(ecl.elon - frameShift);
    const lat = ecl.elat;
    const signIndex = Math.floor(lon / 30) % 12;

    let helioLongitudeDeg = 0;
    let helioLatitudeDeg = 0;
    let helioDistanceAu = 0;
    if (spec.body === Astronomy.Body.Sun) {
      helioLongitudeDeg = 0;
      helioLatitudeDeg = 0;
      helioDistanceAu = 0;
    } else if (spec.body === Astronomy.Body.Moon) {
      helioLongitudeDeg = earthHelioLongitudeDeg;
      helioLatitudeDeg = earthHelioLatitudeDeg;
      helioDistanceAu = earthHelioDistanceAu;
    } else {
      const hVec = Astronomy.HelioVector(spec.body, time);
      const hEcl = Astronomy.Ecliptic(hVec);
      helioLongitudeDeg = wrapDeg(hEcl.elon - frameShift);
      helioLatitudeDeg = hEcl.elat;
      helioDistanceAu = Math.hypot(hVec.x, hVec.y, hVec.z);
    }

    return {
      spec,
      lon,
      lat,
      distAu,
      helioLongitudeDeg,
      helioLatitudeDeg,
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
    latitudeDeg: b.lat,
    distanceAu: b.distAu,
    helioLongitudeDeg: b.helioLongitudeDeg,
    helioLatitudeDeg: b.helioLatitudeDeg,
    helioDistanceAu: b.helioDistanceAu,
    radiusEarthUnits: b.spec.radiusEarthUnits,
    sign: b.sign,
    degreeInSign: b.degreeInSign,
    tidalRelativeToMoon: b.tidalRaw / moonTidal,
    tidalShare: b.tidalRaw / totalTidal,
  }));

  // Azimuthal harmonic spectrum A_m = (1/N) |Σ e^{i m λ_k}| (strictly SO(2) ecliptic-azimuthal invariant)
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

  // Pairwise major longitudinal aspects within tight orbs (strictly invariant under Tropical ↔ Sidereal SO(2) shift)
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

  // Sun's galactocentric orbit around Sagittarius A* (GRAVITY 2019: R_0 = 8.178 kpc, v_0 = 230 km/s →
  // algebraically consistent T = 2π R_0 / v_0 = 218.4 Myr; vertical oscillation ±70 pc with ~64 Myr period,
  // currently +20.8 pc north of midplane per Bennett & Bovy 2019).
  const solarCircleKpc = 8.178;
  const galacticSpeedKmS = 230;
  const galacticPeriodMyr =
    (2 * Math.PI * solarCircleKpc * 3.08567758e16) / (galacticSpeedKmS * 3.15576e13);
  const yearsSinceJ2000 = (date.getTime() - Date.UTC(2000, 0, 1, 12, 0, 0)) / (365.25 * 86400_000);
  // Clockwise viewed from North Galactic Pole → decreasing azimuth
  const galacticOrbitDeg = wrapDeg(270 - (yearsSinceJ2000 / (galacticPeriodMyr * 1e6)) * 360);
  const galacticZpc = 70 * Math.sin(0.302 + (2 * Math.PI * yearsSinceJ2000) / 64_000_000);

  return {
    isoDate: date.toISOString(),
    frame,
    obliquityDeg,
    ayanamsaDeg,
    gmstDeg,
    earthHelioLongitudeDeg,
    earthHelioLatitudeDeg,
    earthHelioDistanceAu,
    galacticOrbitDeg,
    galacticZpc,
    galacticSpeedKmS,
    solarCircleKpc,
    galacticPeriodMyr,
    bodies,
    harmonics,
    dominantHarmonic,
    aspects: aspects.slice(0, 8),
    springTideGauge,
    sunMoonElongationDeg,
  };
}
