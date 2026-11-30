import {
  DEFAULT_SELECTION,
  DEFAULT_SHELL,
  DEFAULT_VIEW,
} from "./types.ts";
import { DEFAULT_SPHERE_RESEARCH_STATE } from "./sphere-research-state.ts";
import { DEFAULT_LOCAL_CHART } from "./local-chart.ts";
import type { GuideChapter, GuideFrame } from "./guided-tour.ts";
import { VOICE_TRACKS } from "./voice-manifest.ts";

function makeChapter(input: Omit<GuideChapter, "seconds">): GuideChapter {
  const words = input.spokenText.trim().split(/\s+/u).length;
  const recorded = VOICE_TRACKS[input.id]?.duration;
  return Object.freeze({
    ...input,
    evidenceIds: Object.freeze([...input.evidenceIds]),
    seconds: recorded ? Math.ceil(recorded) : Math.max(20, Math.ceil((60 * words) / 140 + 2)),
  });
}

const lerp = (a: number, b: number, t: number) => a + (b - a) * t;
const smooth = (t: number) => {
  const x = Math.max(0, Math.min(1, t));
  return x * x * (3 - 2 * x);
};

export const COSMIC_TOUR_CHAPTERS: readonly GuideChapter[] = Object.freeze([
  makeChapter({
    id: "cosmic-01-earth-closeup",
    title: "A Living Sphere in the Dark",
    section: "Act I · From Earth to the Local Group",
    spokenText:
      "Begin here, in the quiet dark, just above a living world. Below us, blue oceans, pale cloud decks, and familiar continents turn steadily on an axis tilted twenty-three point four four degrees. Watch the line where daylight yields to night—the terminator—gliding across the water. Every breath of wind, every rolling tide on this small sphere obeys the same quiet geometry. To see what moves it, we need only pull back a little.",
    caption: "Ultra-close on Earth: Natural Earth coastlines, 23.44° axial obliquity, live GMST rotation, and the moving solar terminator.",
    analogy: "A living blue sphere turning beneath parallel sunlight.",
    watchFor: "Earth's continents gliding across the day/night terminator as the camera slowly draws back.",
    formula: "ε = 23.44° · GMST(t)",
    keyChange: "Tight close-up zoom on Earth (0.55 → 1.05 units)",
    evidenceIds: [],
    focus: "stage",
  }),
  makeChapter({
    id: "cosmic-02-tidal-shell",
    title: "The Invisible Tidal Shell",
    section: "Act I · From Earth to the Local Group",
    spokenText:
      "Draw away from the atmosphere, and Earth's invisible tidal shell comes into focus. The Moon circles on a path inclined five point one four five degrees, drawing the oceans into a two-lobed quadrupole bulge. The Moon supplies sixty-eight percent of that pull; the distant Sun adds thirty-one; all the outer planets together contribute less than one hundredth of a percent. Remarkably, the very same Poisson law that shapes these tides governs the pressure inside every moving fluid.",
    caption: "Geocentric 3D shell: Moon's 5.145°-inclined orbit, Sun+Moon ℓ=2 quadrupole bulge (>99.9% of Earth's tide), and Poisson's equation.",
    analogy: "Two luminous lobes of gravity obeying the exact same elliptic equation as pressure in water.",
    watchFor: "The camera pulling back from Earth to reveal the tilted lunar orbit, Sun, and outer planets.",
    formula: "ΔΦ = 4πGρ  ↔  Δp = 2Q",
    keyChange: "Pull back across Geocentric shell (1.05 → 5.4)",
    evidenceIds: [],
    focus: "stage",
  }),
  makeChapter({
    id: "cosmic-03-heliocentric",
    title: "The Sun's Tilted Family",
    section: "Act I · From Earth to the Local Group",
    spokenText:
      "Step further out, and the Sun takes its rightful place at the center. Around it, the planets trace their true three-dimensional VSOP eighty-seven orbits, each gently inclined to the ecliptic plane. In logarithmic distance with true relative sizes, giant Jupiter dwarfs our small Earth. Yet this whole family is never at rest. Look for the golden vector tilted fifty-nine point six degrees: our entire solar system is racing through the galaxy at two hundred and thirty kilometers every second.",
    caption: "Heliocentric Log-AU view: true 3D inclined VSOP87 orbits, true relative planet sizes, and the 230 km/s galactic velocity vector.",
    analogy: "A tilted planetary family riding a 230 km/s current through the galaxy.",
    watchFor: "True relative sizes (Jupiter dwarfing Earth) and the golden 59.6°-tilted galactic velocity arrow.",
    formula: "v☉ ≈ 230 km/s · (l=90°, b=0°)",
    keyChange: "Heliocentric · Log-AU True Planet Ratio (3.8 → 7.4)",
    evidenceIds: [],
    focus: "stage",
  }),
  makeChapter({
    id: "cosmic-04-milky-way",
    title: "The Great Spiral Current",
    section: "Act I · From Earth to the Local Group",
    spokenText:
      "Now widen the lens by tens of thousands of light-years. At the heart of the Milky Way lies Sagittarius A-star, anchored by a twenty-seven-degree galactic bar and four trailing logarithmic spiral arms turning clockwise. Out on the eight point one seven eight kiloparsec Solar Circle, our Sun completes one grand circuit every two hundred and eighteen point four million years. Because the ecliptic tilts sixty point two degrees to the disk, the planets corkscrew behind us in glowing helical wakes.",
    caption: "Galactocentric Milky Way: Sgr A*, 27° bar, 4 trailing logarithmic spiral arms, and the Sun's 218.4 Myr Solar Circle with 60.2° helical wakes.",
    analogy: "A glowing spiral current carrying our tilted solar system like a corkscrewing ribbon.",
    watchFor: "Clockwise trailing spiral arms and the Sun's attached cyan and lavender helical wakes.",
    formula: "R₀ = 8.178 kpc · T = 218.4 Myr",
    keyChange: "Galactic · Milky Way (Sgr A*) · Myr epoch",
    evidenceIds: [],
    focus: "stage",
  }),
  makeChapter({
    id: "cosmic-05-local-group",
    title: "Islands in the Cosmic River",
    section: "Act I · From Earth to the Local Group",
    spokenText:
      "One order of magnitude further still—one to two megaparsecs across—and our galaxy becomes one island among neighbors. Here is the Local Group: the Milky Way, great Andromeda M-thirty-one, Triangulum M-thirty-three, and the Magellanic Clouds, each spinning on its own tilted three-dimensional axis. Drawn together at one hundred and ten kilometers per second toward their shared barycenter, the whole gathering rides an even grander river—a six hundred and twenty-seven kilometer per second cosmic bulk flow toward the Great Attractor.",
    caption: "Local Group (1–2 Mpc): spinning tilted galaxies around the MW–M31 barycenter, 110 km/s mutual infall, and 627 km/s CMB bulk flow.",
    analogy: "Spinning island universes drifting together along a megaparsec current.",
    watchFor: "The cyan 3D spin axes of Milky Way, Andromeda, and Triangulum plus the lavender 627 km/s CMB arrow.",
    formula: "d(MW,M31) = 778 kpc · v_CMB = 627 km/s",
    keyChange: "Local Group · Galaxies (Mpc) (5.2 → 9.2)",
    evidenceIds: [],
    focus: "stage",
  }),
  makeChapter({
    id: "cosmic-06-local-chart",
    title: "Into the Local Chart",
    section: "Act II · The Mathematics & Lean 4 Proofs",
    spokenText:
      "Now dive all the way back inward—from megaparsec skies into a single local neighborhood of space. This is the five-dimensional geodesic sphere wrapped around a three-dimensional fluid ball, B sub R. No single global coordinate map can cover curved motion without a seam, so we work inside a local chart. Woven through it are closed, mutually linked Hopf fibers—while Serrin's harmonic-pressure gauge separates smooth exterior tides from the fluid's own interior swirl.",
    caption: "Blended 5D Geodesic Sphere & Zero-Global-Section local ball B_R: linked closed Hopf fiber bundles and Serrin's harmonic-pressure gauge.",
    analogy: "Working inside a clean local chart without tearing a global coordinate seam.",
    watchFor: "The mutually linked closed Hopf loops flexing smoothly as Serrin's harmonic-pressure gauge shifts.",
    formula: "p_harm = (a/2)(x² + y² − 2z²) · Δp_harm = 0",
    keyChange: "Dive inward into 5D + Local chart (7.6 → 4.6)",
    evidenceIds: ["module-33-verified", "global-section-audit"],
    focus: "stage",
  }),
  makeChapter({
    id: "cosmic-07-module-35",
    title: "The Law of Near Neighbors",
    section: "Act II · The Mathematics & Lean 4 Proofs",
    spokenText:
      "Zoom closer into Module Thirty-Five, and nested shells appear: B sub r inside B sub two r inside B sub four r. Why does this nesting matter? Because tidal influence falls off as the inverse cube of distance. In five pure-Cartesian fluid simulations, the immediate neighboring annulus alone supplies ninety-three to ninety-nine point seven percent of the tidal energy—while distant shells fade to a whisper. It is the exact same inverse-cube screening we saw between the Moon and the outer planets.",
    caption: "Module 35 Nested Screening Shells (B_r ⊂ B_{2r} ⊂ B_{4r}): immediate neighbor annulus A₀ supplies 93.3%–99.7% of exterior tidal energy.",
    analogy: "The exact same 1/r³ tidal screening in turbulent fluid as between Earth, the Moon, and Jupiter.",
    watchFor: "The concentric nested shells B_r ⊂ B_{2r} ⊂ B_{4r} framing the local ball.",
    formula: "A₀ = B_{2r}\\B_r → 93.3%–99.7% tidal energy",
    keyChange: "Zoom into Module 35 nested screening shells (4.6 → 3.2)",
    evidenceIds: ["module-33-verified"],
    focus: "geometry",
  }),
  makeChapter({
    id: "cosmic-08-diagnostics",
    title: "Four Windows on Moving Fluid",
    section: "Act II · The Mathematics & Lean 4 Proofs",
    spokenText:
      "From local geometry, step into the fluid diagnostic stages. Shell and cap measures how five-dimensional radial volume and equatorial angles balance an integral. Ring shedding tracks vortex rings as circulation and aspect ratio shift. Wall and turnover watches viscosity and boundary shear turn a plume back upon itself. And one-sided outflow tests radial velocity along an open edge. Move any slider, and you are not watching an animation—you are recalculating the live mathematics.",
    caption: "Interactive diagnostic windows: Ring shedding, Wall & turnover, and One-sided outflow — live equations recalculated on every slider move.",
    analogy: "Four instruments calibrated to measure circulation, boundary shear, and radial outflow.",
    watchFor: "The stage stepping through Ring shedding, Wall & turnover, and One-sided outflow diagnostics.",
    formula: "P_out = r max(u_r, 0) / ν < 2",
    keyChange: "Tour Ring → Wall → Outflow live diagnostic stages",
    evidenceIds: ["mod31-thm72", "mod31-thm74", "mod31-thm75"],
    focus: "diagnostics",
  }),
  makeChapter({
    id: "cosmic-09-lean-proofs",
    title: "What Is Proved, and What Is Measured",
    section: "Act II · The Mathematics & Lean 4 Proofs",
    spokenText:
      "Good natural history is honest about what is proved and what is measured. In our Lean Four Proof Atlas, every theorem is checked line by line by a machine with zero gaps—from Module Thirty-Five's sharp stretching bound to Module Thirty-Seven's two-to-one asymmetry, proving surrounding fluid can resist stretching twice as hard as it can help it. Alongside those proofs sit hardened three-dimensional Cartesian simulations—where Kelvin-image residuals tighten from twelve point one percent down to three point seven—and VSOP eighty-seven planetary ephemerides.",
    caption: "Machine-checked Lean 4.35.0 proofs (Modules 1–37, incl. Module 35 Thm 95(c) & Module 37 Thm 102(a)'s 2:1 resist-vs-help asymmetry) paired with hardened Cartesian DNS (Kelvin tensor residuals 12.1% → 3.7%) and VSOP87 ephemerides.",
    analogy: "Separating machine-checked theorems from numerical measurement with complete candor.",
    watchFor: "The Optimal selection 5D bathtub optimum — click Research layer or Sources anytime to inspect Result 09 and the Lean 4 Proof Atlas.",
    formula: "M ∈ [−12, +24] (2:1 resist vs. help) · Rem 12.1% → 3.7%",
    keyChange: "Optimal selection & Modules 35–37 Lean 4 receipt",
    evidenceIds: ["mod31-thm71", "module-33-verified", "global-section-audit"],
    focus: "sources",
  }),
  makeChapter({
    id: "cosmic-10-invitation",
    title: "The Instrument Is Yours",
    section: "Act II · The Mathematics & Lean 4 Proofs",
    spokenText:
      "Now the instrument is yours. Drag anywhere across the stage to turn the world in your hands. Scroll to travel from a single ocean cloud out to the galaxies. Open Fullscreen to let the sky breathe, press Live one-times to watch real time unfold, and switch freely between frames. Whether you are gazing at a distant spiral arm or a quiet ball of water, look closely—the same spare laws are at work everywhere.",
    caption: "Drag to orbit, scroll to zoom from Earth to the Local Group, toggle Fullscreen or Live 1× sky, and explore every frame freely.",
    analogy: "A quiet astronomical and mathematical instrument resting in your hands.",
    watchFor: "Gliding smoothly back toward Earth — touch or drag the canvas anytime to take full control.",
    formula: "Drag · Scroll · Fullscreen · Live 1×",
    keyChange: "Return gently toward Earth (5.4 → 2.0)",
    evidenceIds: [],
    focus: "stage",
  }),
]);

export function sampleCosmicTourFrame(index: number, rawProgress: number): GuideFrame {
  if (index < 0 || index >= COSMIC_TOUR_CHAPTERS.length) {
    throw new RangeError(`Unknown cosmic tour chapter index: ${index}`);
  }
  const t = smooth(rawProgress);
  const base: GuideFrame = {
    scenario: "celestial",
    shell: { ...DEFAULT_SHELL },
    selection: { ...DEFAULT_SELECTION },
    view: { ...DEFAULT_VIEW },
    research: {
      ...DEFAULT_SPHERE_RESEARCH_STATE,
      parameters: { ...DEFAULT_SPHERE_RESEARCH_STATE.parameters },
    },
    localChart: { ...DEFAULT_LOCAL_CHART },
    reGamma: 12,
    ringAspectRatio: 0.2,
    nu: 0.01,
    beta: 2,
    radialVelocity: 0.015,
    radius: 1,
    cameraAzimuth: lerp(-0.18, 0.22, t),
    cameraDistance: 5.5,
  };

  switch (index) {
    case 0: // Earth close-up
      return {
        ...base,
        scenario: "celestial",
        cameraAzimuth: lerp(-0.35, 0.35, t),
        cameraDistance: lerp(0.55, 1.05, t),
        cameraElevation: lerp(0.18, 0.28, t),
        celestial: {
          vantage: "geocentric",
          scaleMode: "schematic",
          frame: "tropical",
          galacticMyr: 0,
          playing: true,
        },
      };
    case 1: // Earth tidal shell
      return {
        ...base,
        scenario: "celestial",
        cameraAzimuth: lerp(0.35, 0.95, t),
        cameraDistance: lerp(1.05, 5.4, t),
        cameraElevation: lerp(0.28, 0.42, t),
        celestial: {
          vantage: "geocentric",
          scaleMode: "schematic",
          frame: "tropical",
          galacticMyr: 0,
          playing: true,
        },
      };
    case 2: // Heliocentric Solar System (Log-AU True Planet Ratio)
      return {
        ...base,
        scenario: "celestial",
        cameraAzimuth: lerp(-0.25, 0.45, t),
        cameraDistance: lerp(3.6, 7.2, t),
        cameraElevation: lerp(0.32, 0.48, t),
        celestial: {
          vantage: "heliocentric",
          scaleMode: "log-relative",
          frame: "tropical",
          galacticMyr: 0,
          playing: true,
        },
      };
    case 3: // Milky Way Galaxy
      return {
        ...base,
        scenario: "celestial",
        cameraAzimuth: lerp(-0.3, 0.55, t),
        cameraDistance: lerp(4.0, 8.2, t),
        cameraElevation: lerp(0.38, 0.52, t),
        celestial: {
          vantage: "galactocentric",
          scaleMode: "schematic",
          frame: "tropical",
          galacticMyr: lerp(0, 72, t),
          playing: true,
        },
      };
    case 4: // Local Group (1–2 Mpc)
      return {
        ...base,
        scenario: "celestial",
        cameraAzimuth: lerp(-0.4, 0.45, t),
        cameraDistance: lerp(5.4, 9.2, t),
        cameraElevation: lerp(0.34, 0.46, t),
        celestial: {
          vantage: "local-group",
          scaleMode: "schematic",
          frame: "tropical",
          galacticMyr: lerp(0, 850, t),
          playing: true,
        },
      };
    case 5: // 5D + Local chart & linked Hopf fibers
      return {
        ...base,
        scenario: "local-chart",
        localChart: {
          ...DEFAULT_LOCAL_CHART,
          serrinGauge: lerp(-1.2, 1.4, t),
          showNeighbors: true,
          colorMode: "serrin-gauge",
        },
        cameraAzimuth: lerp(-0.4, 0.5, t),
        cameraDistance: lerp(7.4, 4.8, t),
      };
    case 6: // Module 35 nested screening shells
      return {
        ...base,
        scenario: "local-chart",
        localChart: {
          ...DEFAULT_LOCAL_CHART,
          serrinGauge: 0.9,
          boundaryFluxInflow: lerp(0.5, 1.3, t),
          showNeighbors: true,
          colorMode: "invariants",
        },
        cameraAzimuth: lerp(0.5, 1.15, t),
        cameraDistance: lerp(4.8, 3.3, t),
      };
    case 7: {
      // Step across Ring → Wall → Outflow diagnostic views
      const subScenario = t < 0.34 ? "ring" : t < 0.67 ? "wall" : "outflow";
      return {
        ...base,
        scenario: subScenario,
        reGamma: lerp(10, 420, t),
        ringAspectRatio: lerp(0.14, 0.32, t),
        radialVelocity: lerp(0.008, 0.032, t),
        cameraAzimuth: lerp(-0.3, 0.35, t),
        cameraDistance: undefined,
      };
    }
    case 8: // Lean 4 Proof Atlas & 5D Bathtub Selection
      return {
        ...base,
        scenario: "selection",
        selection: {
          massFraction: lerp(0.18, 0.36, t),
          sourceOffset: lerp(0.9, 1.4, t),
        },
        cameraAzimuth: lerp(-0.25, 0.4, t),
        cameraDistance: undefined,
      };
    case 9: // Closing naturalist invitation back to Earth
    default:
      return {
        ...base,
        scenario: "celestial",
        cameraAzimuth: lerp(0.4, -0.1, t),
        cameraDistance: lerp(5.4, 1.85, t),
        cameraElevation: lerp(0.42, 0.25, t),
        celestial: {
          vantage: "geocentric",
          scaleMode: "schematic",
          frame: "tropical",
          galacticMyr: 0,
          playing: true,
        },
      };
  }
}
