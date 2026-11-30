import {
  DEFAULT_SELECTION,
  DEFAULT_SHELL,
  DEFAULT_VIEW,
  type MathScenario,
  type SelectionParameters,
  type ShellParameters,
  type ViewParameters,
} from "./types.ts";
import {
  DEFAULT_SPHERE_RESEARCH_STATE,
  type SphereResearchState,
} from "./sphere-research-state.ts";
import { DEFAULT_LOCAL_CHART, type LocalChartParameters } from "./local-chart.ts";
import type { CelestialScaleMode, CelestialVantage, ZodiacFrame } from "./celestial.ts";
import { VOICE_TRACKS } from "./voice-manifest.ts";

/** Narration is about the visible calculation, not an inferred fluid trajectory. */
export interface GuideChapter {
  readonly id: string;
  readonly title: string;
  readonly section: string;
  readonly spokenText: string;
  readonly caption: string;
  readonly analogy: string;
  readonly watchFor: string;
  readonly formula?: string;
  readonly keyChange: string;
  readonly evidenceIds: readonly string[];
  readonly focus:
    | "stage"
    | "geometry"
    | "hidden"
    | "time"
    | "selection"
    | "research"
    | "diagnostics"
    | "sources";
  /** Measured duration from recorded voice track when present, else estimated from words. */
  readonly seconds: number;
}

export interface GuidedCelestialOverride {
  vantage: CelestialVantage;
  scaleMode: CelestialScaleMode;
  frame: ZodiacFrame;
  galacticMyr: number;
  playing: boolean;
}

export interface GuideFrame {
  scenario: MathScenario;
  shell: ShellParameters;
  selection: SelectionParameters;
  view: ViewParameters;
  research: SphereResearchState;
  localChart: LocalChartParameters;
  reGamma: number;
  ringAspectRatio: number;
  nu: number;
  beta: number;
  radialVelocity: number;
  radius: number;
  /** Camera offset in radians from the existing reset view; never a physical rotation. */
  cameraAzimuth: number;
  /** Optional guided camera distance from origin (smooth zoom choreography). */
  cameraDistance?: number;
  /** Optional guided camera elevation in radians. */
  cameraElevation?: number;
  /** Optional celestial vantage/scale/epoch overrides for cosmic walkthrough chapters. */
  celestial?: GuidedCelestialOverride;
}

function chapter(input: Omit<GuideChapter, "seconds">): GuideChapter {
  const words = input.spokenText.trim().split(/\s+/u).length;
  const recorded = VOICE_TRACKS[input.id]?.duration;
  return Object.freeze({
    ...input,
    evidenceIds: Object.freeze([...input.evidenceIds]),
    seconds: recorded ? Math.ceil(recorded) : Math.max(16, Math.ceil((60 * words) / 145 + 3)),
  });
}

export const GUIDE_CHAPTERS: readonly GuideChapter[] = Object.freeze([
  // ── Act I · Dawn in the Local Atlas ────────────────────────────────────────
  chapter({
    id: "meet-local-chart",
    title: "Dawn in the local atlas: linked circles over a quiet sphere",
    section: "Act I · Dawn in the Local Atlas",
    spokenText:
      "If we are quiet, and let our eyes adjust, a hidden habitat comes into view. Floating here is a five-dimensional geodesic sphere wrapped around three local neighborhoods—B sub R, U two, and U three—each turning gently in its own frame. Look inside them: closed circles woven through one another like metal key rings you cannot pull apart without cutting the metal. Every color is born from smooth, frame-free invariants. Not one global map swallowing everything, but a local leaf over each place.",
    caption:
      "An isotropic 5D geodesic sphere surrounds independently rotating local charts (B_R, U₂, U₃), each carrying mutually linked closed Hopf fibers and smooth frame-free invariants.",
    analogy:
      "Not one great map forced over a curved world, but overlapping local charts—each carrying its own canopy of linked rings that cannot be pulled apart without cutting the metal.",
    watchFor:
      "Linked closed Hopf fibers weave through B_R while neighbor charts U₂ and U₃ orbit and turn in their own local frames.",
    formula: "Atlas (B_R, U₂, U₃) · Hopf fibers S¹ ↪ S³ → S² · g_ij ∈ SO(3)",
    keyChange: "Observing the blended 5D sphere & linked Hopf fiber atlas",
    evidenceIds: ["global-section-audit-26-33", "lean-module-33-audit"],
    focus: "stage",
  }),

  // ── Act II · The Higher Room & Six-Dimensional Memory ──────────────────────
  chapter({
    id: "why-five-dimensions",
    title: "Why a three-dimensional ring speaks a five-dimensional language",
    section: "Act II · The Higher Room & Six-Dimensional Memory",
    spokenText:
      "Rivers and smoke rings live in three space dimensions and one of time. Yet when a ring spins symmetrically around an axis, something quiet and remarkable happens. In Lean Module Thirty, Theorem Sixty-Three, dividing its streamfunction by radius squared unfolds the curved cylindrical equation into the five-dimensional Laplacian, Delta five. Two extra mathematical directions absorb the ring’s curvature. Turn your vantage point around the sphere, and the totals below never stir—changing where you stand never alters the country.",
    caption:
      "Module 30 Theorem 63 transforms axisymmetric 3D swirl (ψ₁ = ψ/r²) into the 5D operator Δ₅—a mathematical lift, not physical 5D space. Cylindrical r differs from 5D |x|.",
    analogy:
      "Two extra mathematical directions quietly absorb the ring’s curvature, turning a difficult spiral into a clean sphere—while walking around the glass workbench never alters what sits inside.",
    watchFor:
      "The viewpoint orbits the 5D sphere calibration while the S⁴ cap fraction and space–time integral remain completely steady.",
    formula: "ωθ = −r Δ₅ψ₁,  ψ₁ = ψ/r²,  Δ₅ = ∂rr + (3/r)∂r + ∂zz",
    keyChange: "Orbiting the 5D Δ₅ coordinate calibration",
    evidenceIds: ["lean-geometry-calibration", "free-space-calibration"],
    focus: "stage",
  }),
  chapter({
    id: "hollow-shell",
    title: "Two horizons, and the quiet vastness of five-dimensional room",
    section: "Act II · The Higher Room & Six-Dimensional Memory",
    spokenText:
      "Every intense vortex keeps a hollow collar between an inner core and an outer horizon. As the inner boundary widens, the center thins out and the integral settles downward. Then the outer horizon opens—and five dimensions reveal their scale. In three dimensions, a sphere’s skin grows with the square of radius. In five, a shell’s measure grows with the fourth power. One modest step outward opens an astonishing expanse of room.",
    caption:
      "Widening r_inner hollows out the shell and lowers the integral; expanding R_outer taps 5D radial measure r⁴ dr, lifting the integral steeply.",
    analogy:
      "In five dimensions, stepping outward by a single pace adds far more territory than the entire core you left behind.",
    watchFor:
      "The inner core widens (0.45 → 1.45), then the outer horizon opens (1.75 → 2.65) and the 5D integral climbs steeply.",
    formula: "0 < r_inner < |x| < R_outer  ;  dx = r⁴ dr dσ₄",
    keyChange: "Inner radius (0.45 → 1.45), then Outer horizon (1.75 → 2.65)",
    evidenceIds: ["free-space-calibration"],
    focus: "geometry",
  }),
  chapter({
    id: "hidden-slice",
    title: "Stepping sideways through x₄ and x₅",
    section: "Act II · The Higher Room & Six-Dimensional Memory",
    spokenText:
      "Now move perpendicular to every direction you have ever pointed. Step along the fourth coordinate, x four, and the sphere in view grows smaller—yet look beneath it: the five-dimensional totals have not moved by a single digit. Glide diagonally across both x four and x five past the inner radius, and the hollow core disappears altogether. Our window has stepped past the center and now passes purely through the solid outer wall.",
    caption:
      "Stepping along (x₄, x₅) shrinks the visible 3D slice without altering the full 5D integral; once x₄² + x₅² > r_inner², the slice misses the hollow core.",
    analogy:
      "Like passing a thin blade through an avocado—dead-center reveals the ring around the pit, while stepping off-center misses the pit and leaves only a smaller, solid disk.",
    watchFor:
      "First x₄ shrinks the 3D slice at fixed 5D totals; then (x₄, x₅) glide diagonally until the inner cavity vanishes.",
    formula: "ρ² = R² − x₄² − x₅²  ;  ρ_inner² = max(0, r_inner² − x₄² − x₅²)",
    keyChange: "Hidden x₄ (0 → 1.9), then diagonal (x₄, x₅) past the core",
    evidenceIds: ["free-space-calibration"],
    focus: "hidden",
  }),
  chapter({
    id: "slice-and-projection",
    title: "One floor, or the whole house at once",
    section: "Act II · The Higher Room & Six-Dimensional Memory",
    spokenText:
      "A slice and a projection are two ways of looking into the same house. A slice shows a single floor—only the points resting at your exact fourth and fifth coordinates. A projection turns the whole house to glass, gathering deterministic samples from every hidden depth into one view. Points from different depths may cross paths in front of you, yet every point remembers all five of its coordinates.",
    caption:
      "A 3D slice reveals one cross-section at fixed (x₄, x₅); a 5D projection gathers deterministic full-state samples from the entire 5D shell into view.",
    analogy:
      "A slice is the floor plan of a single story; a projection is the whole building turned to glass, where every speck of light still knows its five-number address.",
    watchFor:
      "The smooth 3D cross-section opens into a translucent cloud of projected 5D volume samples.",
    formula: "(x₁, x₂, x₃, x₄, x₅) ↦ (x₁, x₂, x₃)",
    keyChange: "Switching view: 3D slice → 5D projection",
    evidenceIds: ["free-space-calibration"],
    focus: "hidden",
  }),
  chapter({
    id: "gold-cap",
    title: "Where the weight gathers: an equator-heavy four-sphere",
    section: "Act II · The Higher Room & Six-Dimensional Memory",
    spokenText:
      "Choose a reference direction x three inside this calibration and open a golden cone around it. Near the tip, widening the angle gathers almost nothing. Cross ninety degrees, and the golden measure surges—because on a four-sphere, surface area grows with the cube of the sine of the angle. Higher spheres are unexpectedly generous at the waist: half of all directions crowd near the equator, leaving the tips nearly empty.",
    caption:
      "On S⁴, surface measure scales as sin³θ dθ around the auxiliary x₃ axis: narrow polar cones hold tiny measure while the equatorial belt dominates (50% at 90°).",
    analogy:
      "On a four-dimensional globe, the polar tips are vanishingly small, while the warm middle belt holds nearly the entire world.",
    watchFor:
      "As the gold cap opens from 30° across 90° to 135°, the S⁴ cap fraction accelerates sharply across the equator.",
    formula: "dσ₄ ∝ sin³θ dθ  (auxiliary axisymmetric axis x₃)",
    keyChange: "Opening cap angle (30° → 135° across the 90° equator)",
    evidenceIds: ["free-space-calibration"],
    focus: "geometry",
  }),
  chapter({
    id: "fading-history",
    title: "The sixth coordinate: time, echoes, and a fading horizon",
    section: "Act II · The Higher Room & Six-Dimensional Memory",
    spokenText:
      "Now let the clock begin to tick. Five spatial coordinates plus time form a six-dimensional mathematical space–time calibration. At zero duration, the ledger is empty. As time unfolds under exponential decay, earlier moments soften into echoes, approaching a quiet ceiling. Lower the decay rate and the memory horizon lengthens—checked to the last decimal against independent numerical quadrature, with a difference of exact zero.",
    caption:
      "Adding time T to ℝ⁵ forms a 5+1 = 6D space–time calibration with exponential memory factor (1 − e^(−λT))/λ, verified against independent quadrature.",
    analogy:
      "Like a bell struck in a stone hall: each moment adds its note while older echoes fade exponentially, settling toward a steady horizon set by the room’s decay.",
    watchFor:
      "Duration T sweeps 0 → 6, then decay rate λ softens 2.2 → 0.25, lifting the 6D integral while quadrature difference stays 0.",
    formula: "ℝ⁵ × [0, T] (5+1 = 6D)  ;  ∫₀ᵀ e^(−λt) dt = (1 − e^(−λT))/λ",
    keyChange: "Duration T (0 → 6), then Decay rate λ (2.2 → 0.25)",
    evidenceIds: ["free-space-calibration", "lean-bathtub-shell"],
    focus: "time",
  }),

  // ── Act III · The Bathtub Principle & Three-Dimensional Ripples ────────────
  chapter({
    id: "optimal-budget",
    title: "How water fills a basin: the bathtub principle",
    section: "Act III · Optimal Selection & 3D Ripples",
    spokenText:
      "Suppose you are given a fixed budget of weight—never less than zero, never more than one—and asked to gather the largest possible total against a peaked kernel. Nature answers simply: fill the deepest basin first. Proved in Lean Module Thirty-One, Theorem Seventy, the Neyman–Pearson bathtub principle pours weight onto the strongest points until the budget is spent, gathering the golden region tightly around the peak.",
    caption:
      "Module 31 Theorem 70 (bathtub principle): maximizing ∫ g Φ₅ dx under 0 ≤ g ≤ 1 and fixed ∫ g dx fills the highest-kernel level set first.",
    analogy:
      "Pour a pitcher of water into a carved basin and it always fills the deepest hollow first—never lingering on the high rim.",
    watchFor:
      "As the selection budget grows from 8% to 40%, the golden region expands smoothly outward from the kernel peak.",
    formula: "max ∫ g(x) Φ₅(x − x₀) dx  s.t.  0 ≤ g ≤ 1,  ∫ g dx = M",
    keyChange: "Selection mass budget (8% → 40%)",
    evidenceIds: ["lean-bathtub-shell", "free-space-calibration"],
    focus: "selection",
  }),
  chapter({
    id: "moving-the-spotlight",
    title: "Following the source into five-dimensional glass",
    section: "Act III · Optimal Selection & 3D Ripples",
    spokenText:
      "Move the kernel source along the reference axis, and watch how effortlessly the golden basin follows. Because the five-dimensional biharmonic Green’s function peaks right at that source, the winning region reshapes itself to keep the strongest pull inside. Turn the shell to glass in projection view, and the full five-dimensional cloud behind Theorem Seventy stands open to inspection.",
    caption:
      "Shifting x₀ moves the peak of Φ₅(x − x₀) = 1/(16π²|x − x₀|); projection reveals the full 5D winning cloud behind Module 31 Theorem 70.",
    analogy:
      "Move a lantern beneath a frost-covered window and the brightest patch follows it quietly, reshaping itself to hug the warmth.",
    watchFor:
      "The source shifts (0.2 → 2.1) pulling the golden region with it, then opens into the 5D projection cloud.",
    formula: "Φ₅(x − x₀) = 1 / (16π² |x − x₀|)  ·  Module 31 Thm 70",
    keyChange: "Kernel source offset (0.2 → 2.1) → 5D projection cloud",
    evidenceIds: ["lean-bathtub-shell", "free-space-calibration"],
    focus: "selection",
  }),
  chapter({
    id: "angular-modes",
    title: "Ripples around the waist: breaking circular symmetry",
    section: "Act III · Optimal Selection & 3D Ripples",
    spokenText:
      "Perfect circular symmetry is a quiet echo chamber where every angle moves in unison. Let angular waves appear around the sphere: one crest, then four, then sixteen. Turn their phase and soften their contrast; the surface shimmers while the underlying five-dimensional shell never changes. Notice one subtle boundary: these scalar harmonics grow calm at the axis, whereas real three-dimensional mode-one velocity can sweep right across the center.",
    caption:
      "Scalar solid harmonics H_m paint m azimuthal waves around the equator (turning with phase φ, scaling with ε) while vanishing at the axis—unlike 3D vector m = ±1 velocity.",
    analogy:
      "Like ripples painted onto a glass lantern—turning the pattern or dimming the glow changes the light on the surface, never the glass itself.",
    watchFor:
      "Modes step m = 1 → 4 → 16, then phase turns 2π and intensity ε softens while the 5D shell integral stays fixed.",
    formula: "H_m(x) = ε Re[e^(iφ) ((x₁ + i x₂)/R)^m]",
    keyChange: "Azimuthal modes m = 1 → 4 → 16, phase turn & intensity fade",
    evidenceIds: ["sphere-azimuthal-illustration"],
    focus: "research",
  }),
  chapter({
    id: "hidden-attenuation",
    title: "Why fine ripples live on the outer rim",
    section: "Act III · Optimal Selection & 3D Ripples",
    spokenText:
      "Step into the fourth dimension while the wave pattern is glowing, and the ripples gently fade—even though their intensity has not been touched. On a deeper slice of radius rho, a mode-m harmonic softens by rho over R to the m-th power. Hold a deep slice and step from mode one to four to eight: fine high-frequency ripples belong to the outer rim and dissolve into stillness near the hub.",
    caption:
      "On a deep hidden slice of radius ρ < R, solid harmonic amplitude shrinks as (ρ/R)^m—softening high-m ripples exponentially faster than low-m modes.",
    analogy:
      "Carved flutes along the rim of a wheel feel crisp at the edge, yet smooth away completely as your fingers move inward toward the hub.",
    watchFor:
      "First x₄ slides 0 → 1.8 fading mode 4; then at x₄ = 1.32, stepping m = 1 → 4 → 8 makes higher ripples nearly vanish.",
    formula: "Peak on slice = ε (ρ / R)^m,  ρ = √(R² − x₄² − x₅²)",
    keyChange: "Hidden x₄ attenuation, then m = 1 → 4 → 8 at deep slice",
    evidenceIds: ["sphere-azimuthal-illustration"],
    focus: "research",
  }),

  // ── Act IV · The Glass Workbench: Module 31 Foundations ────────────────────
  chapter({
    id: "capacity-bound",
    title: "The speed-and-pinch ledger: Module 31 Theorem 71",
    section: "Act IV · The Glass Workbench: Module 31",
    spokenText:
      "Now we step to the glass workbench where Lean checks every line—a computer with no reputation to protect. In Module Thirty-One, Theorem Seventy-One, p measures how rapidly radial Péclet intensity climbs, while c sub R measures how tightly the ring’s radius pinches. Because intensity taxes logarithmic capacity twice as heavily as radius shrinkage, twice p plus c sub R cannot exceed one under the theorem’s named assumptions.",
    caption:
      "Module 31 Theorem 71: under its named growth, logarithmic aspect-factor, and uniform capacity-integral hypotheses, 2p + c_R ≤ 1.",
    analogy:
      "A strict ledger where speed costs two units, pinching the ring costs one, and the balance sheet is capped at one.",
    watchFor:
      "The Capacity Bound view displays 2p + c_R ≤ 1 linked directly to the inspected Module 31 Lean declaration.",
    formula: "2p + c_R ≤ 1  (Peᵣ(τ) ≥ c_P τ^(−p),  R(τ) ≤ c_r τ^(c_R))",
    keyChange: "Capacity Bound · Module 31 Theorem 71",
    evidenceIds: ["lean-capacity"],
    focus: "sources",
  }),
  chapter({
    id: "ring-scaling",
    title: "The fourth-power cliff and the slender filament",
    section: "Act IV · The Glass Workbench: Module 31",
    spokenText:
      "In ordinary life, doubling a cause doubles its effect. Along the reported fourth-power shedding curve, doubling the circulation Reynolds number from ten to twenty multiplies the predicted threshold sixteenfold. Then watch the torus core narrow into a slender thread—a quiet reminder of why high-Reynolds collisions up to eighty-six thousand require nested adaptive meshes just to see the thin filament inside a vast tank.",
    caption:
      "Doubling ReΓ multiplies Peᵣ* ∝ ReΓ⁴ sixteenfold (77.4 → 1,238.4); narrowing ρ/R illustrates the core-to-tank scale gap requiring nested AMR.",
    analogy:
      "Like trying to study a single spider thread stretched across a cathedral—you need a wide lens for the room and a microscope for the silk.",
    watchFor:
      "First ReΓ doubles (10 → 20) lifting Peᵣ* sixteenfold; then the torus core narrows from 0.36 to 0.10.",
    formula: "Peᵣ* ≈ 0.00774 ReΓ⁴  ·  Aspect ratio = ρ_core / R_ring",
    keyChange: "ReΓ (10 → 20), then Core/ring ratio (0.36 → 0.10)",
    evidenceIds: ["lean-ring-attractor", "h3-reported-frontier"],
    focus: "diagnostics",
  }),
  chapter({
    id: "wall-scales",
    title: "Two clocks at the wall: bleed and turnover",
    section: "Act IV · The Glass Workbench: Module 31",
    spokenText:
      "Module Thirty-One, Theorem Seventy-Four studies a Burgers wall where two scales move at different paces. Quadruple the circulation Reynolds number, and the square-root bleed scale calmly doubles. Lower viscosity fourfold, and the Stage Two turnover radius draws inward. Sweep the coupling exponent beta-star from one to three point five, and you see how sharply friction controls the wall layer.",
    caption:
      "Module 31 Theorem 74: relative bleed scales as √ReΓ (doubling when ReΓ quadruples), while turnover scales as (ν/0.01)^(2/β*), tuned by β*.",
    analogy:
      "Two hands on the same watch: one turns gently with the square root of speed, while β* sets how sensitively the second responds as friction falls.",
    watchFor:
      "ReΓ quadruples (10 → 40), viscosity ν drops fourfold (0.01 → 0.0025), and sweeping β* (1.0 → 3.5) lifts the turnover ratio.",
    formula: "Bleed ∝ √(ReΓ / ReΓ,ref)  ;  r_turn ∝ (ν / ν_ref)^(2 / β*)",
    keyChange: "ReΓ (10 → 40), Viscosity ν (0.01 → 0.0025), then β* (1.0 → 3.5)",
    evidenceIds: ["lean-wall-bleed", "h3-reported-frontier"],
    focus: "diagnostics",
  }),
  chapter({
    id: "one-sided-outflow",
    title: "The one-way valve: Module 31 Theorem 75 and the mark at two",
    section: "Act IV · The Glass Workbench: Module 31",
    spokenText:
      "In Module Thirty-One, Theorem Seventy-Five, direction makes all the difference. Inward motion toward the axis carries a calming sign, so the one-sided outflow measure rests quietly at zero. The moment flow turns outward, the column rises and crosses the gold ring at two. Hold that outward motion steady and step farther out in radius at fixed viscosity: distance gives outward push more leverage, carrying outer collars past two first.",
    caption:
      "Module 31 Theorem 75: inward velocity (uᵣ < 0) reads 0; outward velocity (uᵣ⁺ > 0) and larger radius r at fixed ν push r uᵣ⁺ / ν past the strict threshold 2.",
    analogy:
      "A one-way valve on a quiet vessel—inward draw leaves the gauge at rest, while outward push near the far edge swings the needle past two.",
    watchFor:
      "Signed uᵣ crosses from inward (−0.015) to outward (+0.030) past 2; then radius r sweeps (0.55 → 1.65) at fixed ν = 0.01.",
    formula: "P_out = r max(uᵣ, 0) / ν < 2  ·  Module 31 Thm 75",
    keyChange: "Signed uᵣ (−0.015 → +0.030), then Radius r (0.55 → 1.65)",
    evidenceIds: ["lean-one-sided-outflow"],
    focus: "diagnostics",
  }),

  // ── Act V · Where the Walls Stand: Module 32 & 3D Scaling ──────────────────
  chapter({
    id: "radial-limit",
    title: "Result 01 · Module 32 Theorem 76: the ceiling of two",
    section: "Act V · Where the Walls Stand: Module 32",
    spokenText:
      "That mark at two appeared for a single logarithmic weight. Could a cleverer smooth radial weight raise the ceiling? Module Thirty-Two, Theorem Seventy-Six proves it cannot: across every admissible C-one radial weight, the barrier never rises above two. That does not limit a real river’s speed—it marks the exact wall of the radial-weighting method itself.",
    caption:
      "Module 32 Theorem 76 (Lean 4.35.0): no admissible C¹ radial weight w(r) can raise the radial-weight outflow barrier above 2.",
    analogy:
      "A naturalist mapping the exact edge of a lens—proving not how far the forest stretches, but how far that particular glass can see.",
    watchFor:
      "Result 01 links directly to Module 32 Theorem 76’s verified Lean 4.35.0 declaration.",
    formula: "sup_{w ∈ C¹₊} Pe_r⁺(w) = 2  ·  Module 32 Thm 76",
    keyChange: "Result 01 · Universal C¹ radial-weight ceiling",
    evidenceIds: ["frontier-radial-weight", "lean-radial-thresholds"],
    focus: "research",
  }),
  chapter({
    id: "energy-weight",
    title: "Result 02 · Module 32 Theorem 77: the arch of reciprocal concavity",
    section: "Act V · Where the Walls Stand: Module 32",
    spokenText:
      "Suppose instead we weigh swirl energy by a function of circulation Gamma itself. Module Thirty-Two, Theorem Seventy-Seven proves the exact zero-advection criterion: weighted viscous dissipation remains non-negative precisely when the reciprocal—one over F of Gamma—is concave. It is a clean architectural rule, separating the arches that hold spin energy from those that give way.",
    caption:
      "Module 32 Theorem 77 (Lean 4.35.0): advection-free swirl-weighted dissipation is non-negative iff Γ ↦ 1/F(Γ) is concave (F·F″ ≥ 2(F′)²).",
    analogy:
      "Shaping a stone arch so the load presses the stones tighter together rather than prying them apart.",
    watchFor:
      "Result 02 highlights the reciprocal-concavity criterion F·F″ ≥ 2(F′)² in Module 32 Theorem 77.",
    formula: "Γ ↦ 1/F(Γ) concave  ⇔  F·F″ ≥ 2(F′)²  ·  Module 32 Thm 77",
    keyChange: "Result 02 · Reciprocal-concavity swirl criterion",
    evidenceIds: ["frontier-reciprocal-concavity", "lean-swirl-coercivity"],
    focus: "research",
  }),
  chapter({
    id: "amplitude-cutoff",
    title: "Result 03 · Module 32 Theorem 78: why staring only at peaks fails",
    section: "Act V · Where the Walls Stand: Module 32",
    spokenText:
      "A familiar shortcut trims away everything below a high threshold and studies only the tallest peaks. Module Thirty-Two, Theorem Seventy-Eight builds an explicit divergence-free pure-inflow counterexample where that cutoff flux turns destabilizing across the pinch band two-fifths to one-half. You cannot judge a mountain range by its summits alone while ignoring the currents gathering at its base.",
    caption:
      "Module 32 Theorem 78 (Lean 4.35.0): explicit divergence-free pure-inflow counterexample where DGNM amplitude-truncation flux turns destabilizing across c_R ∈ [2/5, 1/2).",
    analogy:
      "Trying to read an ocean storm by measuring only the whitecaps while ignoring the deep swell running underneath.",
    watchFor:
      "Result 03 highlights the pure-inflow DGNM counterexample band c_R ∈ [2/5, 1/2).",
    formula: "Destabilizing cutoff flux on c_R ∈ [2/5, 1/2)  ·  Module 32 Thm 78",
    keyChange: "Result 03 · Pure-inflow truncation obstruction",
    evidenceIds: ["frontier-truncation"],
    focus: "research",
  }),
  chapter({
    id: "outflow-cones",
    title: "Result 04 · Module 32 Theorem 79: two constants, two normalizations",
    section: "Act V · Where the Walls Stand: Module 32",
    spokenText:
      "Inside the five-dimensional Biot–Savart kernel, outward pushback obeys two sharp constants proved in Module Thirty-Two, Theorem Seventy-Nine: zero point two-one-five for universal inflow–outflow cones, and zero point two-eight-two for the flat-sheet floor. Each lives in its own normalization. Keeping them in separate columns prevents mistaking a sheet’s floor for a universal cone bound.",
    caption:
      "Module 32 Theorem 79 (Lean 4.35.0): exact 5D Biot–Savart universal cone constant 12√5/125 ≈ 0.215 and flat-sheet floor 256/(343√7) ≈ 0.282 in separate normalizations.",
    analogy:
      "Two clear landmarks measured with two different yardsticks—each exact on its own ground, never to be confused.",
    watchFor:
      "Result 04 displays both Module 32 Theorem 79 constants alongside their separate normalizations.",
    formula: "12√5/125 ≈ 0.2147 (cones)  ·  256/(343√7) ≈ 0.2821 (sheet)",
    keyChange: "Result 04 · 5D Biot–Savart cone & sheet constants",
    evidenceIds: ["frontier-outflow-cones"],
    focus: "research",
  }),
  chapter({
    id: "pressure-ledger",
    title: "Result 05 · Module 32 Theorem 80: keeping the receipts behind glass",
    section: "Act V · Where the Walls Stand: Module 32",
    spokenText:
      "Module Thirty-Two, Theorem Eighty proves the exact radial Péclet equation and axial pressure-head identity on paper. Yet an honest field guide keeps three things strictly apart: the Lean identity, the saved simulation checkpoints from Reynolds twenty-one thousand to eighty-six thousand, and their numerical residuals. Every step sits behind glass so nothing is quietly blended together.",
    caption:
      "Module 32 Theorem 80 proves the formal axial pressure-head identity; DNS checkpoint fields and numerical residuals across ReΓ = 21,651 → 86,603 remain separate audit records.",
    analogy:
      "Three separate columns in an open ledger—the theorem, the measurement, and the discrepancy—each left visible for anyone to check.",
    watchFor:
      "Result 05 separates the Lean Theorem 80 identity from checkpoint arrays and residual bounds.",
    formula: "Module 32 Thm 80 · Audit range ReΓ = 21,651 → 86,603",
    keyChange: "Result 05 · Axial pressure-head audit ledger",
    evidenceIds: ["frontier-pressure-ledger", "ring-cluster-dns"],
    focus: "research",
  }),
  chapter({
    id: "re86k-broadband-regime-split",
    title: "Result 06 · At eighty-six thousand: the split, and the hidden wall",
    section: "Act V · Where the Walls Stand: Module 32",
    spokenText:
      "Turn the sphere to mode six for the completed eighty-six-thousand-six-hundred-three pure-viscosity three-dimensional campaign. Under full heat, the flow parts ways: the symmetric core quenches nearly eighty-nine percent, isolated mode forty-eight quenches sixteen percent, while broadband mode six amplifies sixty-eight percent and sustains a hundred-fold dissipation plateau. Yet mark this honestly before we move on: that cylindrical solver still excluded mode one and enforced mirror symmetry.",
    caption:
      "At ReΓ = 86,603 (ν = 2.5×10⁻⁶), axisymmetric (−88.7%) and m₀ = 48 (−16.4%) quench while broadband m₀ = 6 amplifies +67.7% (100.8× plateau)—caveat: 0/22 runs allowed m = ±1 or sym_z = False.",
    analogy:
      "A sealed echo chamber fades and a lone high ripple damps out; only a broadband chorus organizes—yet its lowest note still met an artificial wall in the solver.",
    watchFor:
      "The sphere locks onto mode m = 6 while Result 06 compares all three regimes alongside the m = ±1 / sym_z caveat.",
    formula: "+67.7% Act I · m = 6 (32%) · 100.8× plateau · caveat: 0/22 m = ±1",
    keyChange: "Mode m = 6 · ReΓ = 86,603 broadband regime split",
    evidenceIds: ["dns-re86k-broadband-3d", "sphere-azimuthal-illustration"],
    focus: "research",
  }),

  // ── Act VI · Open the Wardrobe Door: Honest Accounting ─────────────────────
  chapter({
    id: "module-33-verified-ledger",
    title: "Open the wardrobe door: 34 modules, 339 checked statements",
    section: "Act VI · Open the Wardrobe Door",
    spokenText:
      "If someone tells you there is a country inside a wardrobe, open the door. Every claim here carries its own mark: machine-checked Lean proofs, live browser calibrations, or simulation summaries. Across Modules Thirty through Thirty-Three, thirty-four Navier–Stokes modules and three hundred thirty-nine declarations pass Lean 4.35.0 with zero warnings and only the three standard axioms. They are checked under their stated assumptions—which leads to the bravest step of all: inspecting the assumptions themselves.",
    caption:
      "Modules 30–33 bring the Navier–Stokes Lean 4.35.0 audit to 34 modules / 339 declarations (61,920 LOC; 1,660 sitewide) with zero warnings—checked under their stated assumptions.",
    analogy:
      "A computer checks every weld with no reputation to protect—and an honest field guide still walks outside to inspect the ground the building stands on.",
    watchFor:
      "Open Math & Evidence to inspect the synced Modules 30–33 Lean sources and byte-identical PASS receipt.",
    formula: "34 NS modules · 339 decls · 61,920 LOC · PASS (Lean 4.35.0)",
    keyChange: "Inspecting Modules 30–33 Lean 4.35.0 PASS ledger",
    evidenceIds: ["lean-module-33-audit", "lean-bathtub-shell", "lean-capacity"],
    focus: "sources",
  }),
  chapter({
    id: "global-section-audit-errata",
    title: "Result 07 · An honest spell shows its working",
    section: "Act VI · Open the Wardrobe Door",
    spokenText:
      "A good field guide is honest about what it has not yet seen. Auditing all forty-nine Lean theorems in Modules Twenty-Six through Thirty-Three against Module Twenty-Five’s Zero-Global-Section standard found six clean green, twenty-four amber, and nineteen red—valid proofs that still leaned on global frames, Serrin pressure gaps, or punctured coordinates. In 3D DNS, zero of twenty-two high-Reynolds runs allowed mode-one crossing, and reservoir scaling masked a five-million-fold gap. Let us watch those three lessons right here in the local atlas.",
    caption:
      "Forensic audit of Modules 26–33 & DNS: 6 GREEN, 24 AMBER, 19 RED; 0/22 high-ReΓ runs allowed m = ±1 or sym_z = False; E₀ normalization masked a 4.98×10⁶× scale gap.",
    analogy:
      "An honest spell shows its working—marking clearly where a coordinate frame quietly leaned on the horizon so the next step can stand free.",
    watchFor:
      "The sphere switches to mode m = 1 while Result 07 displays the exact Global Section Audit scorecard.",
    formula: "6 GREEN · 24 AMBER · 19 RED · 0/22 m = ±1 · 4.98×10⁶× E₀ gap",
    keyChange: "Excluded mode m = 1 · Global Section Audit scorecard",
    evidenceIds: ["global-section-audit-26-33", "dns-re86k-broadband-3d", "lean-module-33-audit"],
    focus: "research",
  }),
  chapter({
    id: "serrin-pharm-gauge",
    title: "Lesson one: the quiet tide that changes nothing locally and flips everything",
    section: "Act VI · Open the Wardrobe Door",
    spokenText:
      "Inside the local ball B sub R, watch a curved three-dimensional tidal quadrupole gently flex in its own tilted frame. Its Laplacian is identically zero—so the local pressure-Poisson balance stays completely undisturbed at exact zero. Yet for the biaxial test strain, the local Piola integral swings cleanly from negative to positive. Any local barrier that borrows global pressure inversion can be quietly turned around by a source-free tide.",
    caption:
      "Adding Serrin’s harmonic gauge p_harm = (a/2)(x'²+y'²−2z'²) leaves Δp = 2Q unchanged (residual 0) while flipping ∫_{B_R} tr(SΠ°_harm) = 8πaR³ (for biaxial S = diag(1,1,−2)).",
    analogy:
      "A distant, source-free tide gently squeezing a glass sphere leaves every local curvature gauge reading zero while quietly reversing which way the inner stresses lean.",
    watchFor:
      "The curved 3D Y₂₀ tidal shell flexes inside B_R and the local Piola integral flips sign while Δp − 2Q stays exactly 0.",
    formula: "p_harm = (a/2)(x'²+y'²−2z'²) ⇒ Δp_harm = 0, ∫ tr(SΠ°_harm) = 8πaR³",
    keyChange: "Serrin harmonic gauge a (−2.2 → +2.2) inside B_R",
    evidenceIds: ["global-section-audit-26-33"],
    focus: "diagnostics",
  }),
  chapter({
    id: "local-flux-vs-global-energy",
    title: "Lesson two: the quiet ocean and the boundary wall",
    section: "Act VI · Open the Wardrobe Door",
    spokenText:
      "Measure a tiny glowing sheet against a vast, silent tank, and a five-million-fold scale gap disappears from the ledger. Worse, a cooling tank says nothing against a local surge. Watch the arrows around B sub R turn from cool cyan outflow to warm gold inflow, lifting local energy to plus thirteen point three times local dissipation even while the wider room cools. Chart-safe accounting watches what crosses the boundary wall.",
    caption:
      "Net inward CKN boundary flux across ∂B_R drives local dE_{B_R}/dt = +13.3× |diss| > 0 even while global energy decays (dE/dt < 0).",
    analogy:
      "Averaging a candle’s heat across an entire winter ocean makes the thermometer read zero—you have to measure what crosses the lantern’s glass.",
    watchFor:
      "Boundary arrows turn from cyan outflow to gold inflow as local dE/dt rises to +13.3× local dissipation.",
    formula: "dE_{B_R}/dt = Flux_{∂B_R} − |E_diss| = +13.3 |E_diss| > 0",
    keyChange: "Boundary flux inflow (0.4× → 14.3× dissipation)",
    evidenceIds: ["global-section-audit-26-33", "dns-re86k-broadband-3d"],
    focus: "geometry",
  }),
  chapter({
    id: "axis-crossing-m1-mode",
    title: "Lesson three: linked circles and the seam you cannot comb away",
    section: "Act VI · Open the Wardrobe Door",
    spokenText:
      "Inside B sub R, mutually linked closed Hopf fibers weave freely across the center without mirror symmetry, echoed by tilted bundles inside the orbiting neighbor charts U two and U three. Now switch to the eigenframe view: try to comb one unbroken eigenvector direction across a sphere where two eigenvalues meet, and a projective Z-two seam tears open. Smooth polynomial invariants read the whole sphere without a single tear.",
    caption:
      "Mutually linked Hopf fibers weave freely across r = 0 (sym_z = False) and twist across U₂ · g₁₂ and U₃ · g₁₃; eigenframes tear a projective Z₂ seam at λ₁ = λ₂.",
    analogy:
      "Like trying to comb a curved sphere completely smooth where two directions tie—a seam must appear, whereas smooth invariants read the surface cleanly everywhere.",
    watchFor:
      "Linked closed Hopf fibers weave across r = 0 while U₂ and U₃ orbit, then the ball reveals the projective Z₂ eigenframe seam.",
    formula: "Linked Hopf fibers (g_ij twist, sym_z = False) · Z₂ seam at λ₁ = λ₂",
    keyChange: "Linked Hopf fibers & Z₂ eigenframe seam",
    evidenceIds: ["global-section-audit-26-33", "dns-re86k-broadband-3d"],
    focus: "geometry",
  }),
  chapter({
    id: "evidence-and-explore",
    title: "The empty chair: something to calculate, not a creed to recite",
    section: "Act VI · Open the Wardrobe Door",
    spokenText:
      "The light settles back over the blended five-dimensional sphere, its rotating local charts, and its linked Hopf fiber bundles. Every theorem, every calibration, and every open boundary sits here behind glass—something to calculate, rather than a creed to recite. Compare your own measurements, export a reproducible receipt, or reach out and turn any dial yourself. The door is open, and there is an empty chair with your name on it.",
    caption:
      "The picture, the proof, and an open door: overlay measurements with Compare Data, save a reproducible JSON receipt with Export, or turn any dial to explore.",
    analogy:
      "The picture, the proof, and an open door—every dial on both rails is live, waiting for your own hand.",
    watchFor:
      "The stage rests on the blended 5D sphere and local-chart atlas with all six live readouts ready for your exploration.",
    formula: "The picture · The proof · An open door",
    keyChange: "Blended 5D & local-chart atlas · Ready for exploration",
    evidenceIds: ["global-section-audit-26-33", "lean-module-33-audit", "free-space-calibration"],
    focus: "sources",
  }),
]);

/** Eased control movement with time to see both endpoints. */
function movement(progress: number, from = 0.15, to = 0.85): number {
  const t = Math.min(1, Math.max(0, (progress - from) / (to - from)));
  return t * t * (3 - 2 * t);
}

function mix(from: number, to: number, progress: number): number {
  return from + (to - from) * progress;
}

function baseFrame(): GuideFrame {
  return {
    scenario: "local-chart",
    shell: { ...DEFAULT_SHELL },
    selection: { ...DEFAULT_SELECTION },
    view: { ...DEFAULT_VIEW },
    research: {
      ...DEFAULT_SPHERE_RESEARCH_STATE,
      enabled: false,
      parameters: { ...DEFAULT_SPHERE_RESEARCH_STATE.parameters },
    },
    localChart: {
      ...DEFAULT_LOCAL_CHART,
      serrinGauge: 0,
      boundaryFluxInflow: 1.0,
      axisCrossingShift: 0.42,
      showNeighbors: true,
    },
    reGamma: 12,
    ringAspectRatio: 0.2,
    nu: 0.01,
    beta: 2,
    radialVelocity: 0.015,
    radius: 1,
    cameraAzimuth: 0,
  };
}

/**
 * A seekable demonstration of actual application inputs. Each result is detached;
 * it does not mutate defaults, infer DNS fields, or attach a proof to a numerical value.
 */
export function sampleGuideFrame(index: number, progress: number): GuideFrame {
  if (!Number.isInteger(index) || index < 0 || index >= GUIDE_CHAPTERS.length) {
    throw new RangeError("Choose an existing walkthrough chapter.");
  }
  if (!Number.isFinite(progress)) throw new RangeError("Walkthrough progress must be finite.");
  const p = Math.min(1, Math.max(0, progress));
  const t = movement(p);
  const frame = baseFrame();
  const id = GUIDE_CHAPTERS[index].id;
  switch (id) {
    case "meet-local-chart":
      frame.scenario = "local-chart";
      frame.research = {
        enabled: true,
        focus: "modes",
        parameters: { mode: 4, amplitude: 0.35, phase: 0 },
      };
      frame.localChart = {
        ...DEFAULT_LOCAL_CHART,
        colorMode: "invariants",
        serrinGauge: 0.55,
        axisCrossingShift: 0.55,
        boundaryFluxInflow: 6.5,
        showNeighbors: true,
      };
      frame.cameraAzimuth = mix(0, 0.72, t);
      break;
    case "why-five-dimensions":
      frame.cameraAzimuth = mix(0, 0.75, t);
      frame.view.showWireframe = true;
      break;
    case "hollow-shell":
      // Phase 1 (0 → 0.48): widen inner core; Phase 2 (0.52 → 1): expand outer 5D horizon
      if (p < 0.5) {
        frame.shell.innerRadius = mix(0.45, 1.45, movement(p, 0.08, 0.46));
        frame.shell.outerRadius = DEFAULT_SHELL.outerRadius;
      } else {
        frame.shell.innerRadius = 0.65;
        frame.shell.outerRadius = mix(1.75, 2.65, movement(p, 0.54, 0.92));
      }
      frame.cameraAzimuth = mix(-0.15, 0.25, t);
      break;
    case "hidden-slice":
      // Phase 1 (0 → 0.48): sweep x4 only; Phase 2 (0.52 → 1): sweep (x4, x5) past inner core
      if (p < 0.5) {
        frame.view.hidden4 = mix(0, 1.9, movement(p, 0.08, 0.46));
        frame.view.hidden5 = 0;
      } else {
        const t2 = movement(p, 0.54, 0.92);
        frame.view.hidden4 = mix(0.2, 1.05, t2);
        frame.view.hidden5 = mix(0, 1.05, t2);
      }
      frame.cameraAzimuth = mix(0, 0.35, t);
      break;
    case "slice-and-projection":
      frame.view.mode = p < 0.45 ? "slice" : "projection";
      frame.cameraAzimuth = 0.35;
      break;
    case "gold-cap":
      frame.shell.capAngle = mix(Math.PI / 6, (3 * Math.PI) / 4, t);
      frame.cameraAzimuth = mix(0.1, 0.45, t);
      break;
    case "fading-history":
      // Phase 1 (0 → 0.48): sweep duration T; Phase 2 (0.52 → 1): drop decay rate λ
      if (p < 0.5) {
        frame.shell.duration = mix(0, 6, movement(p, 0.08, 0.46));
      } else {
        frame.shell.duration = 5;
        frame.shell.decayRate = mix(2.2, 0.25, movement(p, 0.54, 0.92));
      }
      break;
    case "optimal-budget":
      frame.scenario = "selection";
      frame.selection.massFraction = mix(0.08, 0.4, t);
      break;
    case "moving-the-spotlight":
      frame.scenario = "selection";
      frame.selection.massFraction = 0.26;
      frame.selection.sourceOffset = mix(0.2, 2.1, movement(p, 0.1, 0.62));
      frame.view.mode = p < 0.68 ? "slice" : "projection";
      frame.cameraAzimuth = mix(0, 0.5, t);
      break;
    case "angular-modes":
      frame.view.hidden4 = 0;
      frame.view.hidden5 = 0;
      if (p < 0.58) {
        frame.research = {
          enabled: true,
          focus: "modes",
          parameters: { mode: p < 0.2 ? 1 : p < 0.4 ? 4 : 16, amplitude: 0.8, phase: 0 },
        };
      } else {
        frame.research = {
          enabled: true,
          focus: "modes",
          parameters: {
            mode: 4,
            amplitude: mix(0.8, 0.2, movement(p, 0.78, 0.96)),
            phase: 2 * Math.PI * movement(p, 0.58, 0.78),
          },
        };
      }
      frame.cameraAzimuth = mix(-0.15, 0.4, t);
      break;
    case "hidden-attenuation":
      // Phase 1 (0 → 0.52): sweep x4 at m=4; Phase 2 (0.52 → 1): hold x4=1.32 & step m=1→4→8
      if (p < 0.52) {
        frame.view.hidden4 = mix(0, 1.8, movement(p, 0.08, 0.48));
        frame.view.hidden5 = 0;
        frame.research = {
          enabled: true,
          focus: "modes",
          parameters: { mode: 4, amplitude: 0.8, phase: 0 },
        };
      } else {
        frame.view.hidden4 = 1.32;
        frame.view.hidden5 = 0;
        frame.research = {
          enabled: true,
          focus: "modes",
          parameters: { mode: p < 0.68 ? 1 : p < 0.84 ? 4 : 8, amplitude: 0.8, phase: 0 },
        };
      }
      frame.cameraAzimuth = mix(0, 0.25, t);
      break;
    case "capacity-bound":
      frame.scenario = "capacity";
      frame.cameraAzimuth = mix(0, 0.18, t);
      break;
    case "ring-scaling":
      frame.scenario = "ring";
      // Phase 1 (0 → 0.52): double Re_Gamma (10 → 20); Phase 2 (0.52 → 1): slim core aspect (0.36 → 0.10)
      if (p < 0.52) {
        frame.reGamma = mix(10, 20, movement(p, 0.08, 0.48));
        frame.ringAspectRatio = 0.24;
      } else {
        frame.reGamma = 20;
        frame.ringAspectRatio = mix(0.36, 0.1, movement(p, 0.54, 0.92));
      }
      frame.cameraAzimuth = mix(0, 0.45, t);
      break;
    case "wall-scales":
      frame.scenario = "wall";
      // 3-phase sweep: Re_Gamma (10 → 40), ν (0.01 → 0.0025 at β*=2), then β* (1.0 → 3.5)
      if (p < 0.65) {
        frame.reGamma = mix(10, 40, movement(p, 0.08, 0.34));
        frame.nu = mix(0.01, 0.0025, movement(p, 0.36, 0.62));
        frame.beta = 2;
      } else {
        frame.reGamma = 40;
        frame.nu = 0.0025;
        frame.beta = mix(1.0, 3.5, movement(p, 0.68, 0.94));
      }
      frame.cameraAzimuth = mix(0, 0.28, t);
      break;
    case "one-sided-outflow":
      frame.scenario = "outflow";
      // Phase 1 (0 → 0.52): signed u_r (-0.015 → +0.03); Phase 2 (0.52 → 1): outer radius r (0.55 → 1.65) at fixed ν=0.01
      if (p < 0.52) {
        frame.radialVelocity = mix(-0.015, 0.03, movement(p, 0.08, 0.48));
        frame.radius = 1;
        frame.nu = 0.01;
      } else {
        frame.radialVelocity = 0.014;
        frame.radius = mix(0.55, 1.65, movement(p, 0.54, 0.92));
        frame.nu = 0.01;
      }
      frame.cameraAzimuth = mix(-0.12, 0.25, t);
      break;
    case "radial-limit":
    case "energy-weight":
    case "amplitude-cutoff":
    case "outflow-cones":
    case "pressure-ledger": {
      const foci: Record<string, string> = {
        "radial-limit": "rings-radial-weight-barrier",
        "energy-weight": "rings-reciprocal-energy-concavity",
        "amplitude-cutoff": "rings-threshold-truncation-obstruction",
        "outflow-cones": "rings-outflow-cone-constants",
        "pressure-ledger": "rings-pressure-head-checkpoints",
      };
      frame.research = {
        enabled: true,
        focus: foci[id],
        parameters: { mode: 4, amplitude: 0.35, phase: 0 },
      };
      frame.cameraAzimuth = mix(0, 0.18, t);
      break;
    }
    case "re86k-broadband-regime-split":
      frame.research = {
        enabled: true,
        focus: "rings-re86k-broadband-3d-regime-split",
        parameters: {
          mode: 6,
          amplitude: 0.72,
          phase: mix(0, Math.PI, t),
        },
      };
      frame.cameraAzimuth = mix(-0.12, 0.25, t);
      break;
    case "module-33-verified-ledger":
      frame.research = {
        enabled: true,
        focus: "modes",
        parameters: { mode: 6, amplitude: 0.55, phase: mix(0, Math.PI / 2, t) },
      };
      frame.cameraAzimuth = mix(0, 0.3, t);
      break;
    case "global-section-audit-errata":
      frame.research = {
        enabled: true,
        focus: "rings-global-section-audit",
        parameters: { mode: 1, amplitude: 0.72, phase: mix(0, Math.PI, t) },
      };
      frame.cameraAzimuth = mix(-0.1, 0.25, t);
      break;
    case "serrin-pharm-gauge":
      frame.scenario = "local-chart";
      frame.research = {
        enabled: true,
        focus: "rings-global-section-audit",
        parameters: { mode: 4, amplitude: 0.3, phase: 0 },
      };
      frame.localChart = {
        ...DEFAULT_LOCAL_CHART,
        colorMode: "serrin-gauge",
        serrinGauge: mix(-2.2, 2.2, t),
        axisCrossingShift: 0.25,
        boundaryFluxInflow: 1.0,
        showNeighbors: true,
      };
      frame.cameraAzimuth = mix(0.1, 0.35, t);
      break;
    case "local-flux-vs-global-energy":
      frame.scenario = "local-chart";
      frame.research = {
        enabled: true,
        focus: "rings-global-section-audit",
        parameters: { mode: 4, amplitude: 0.3, phase: 0 },
      };
      frame.localChart = {
        ...DEFAULT_LOCAL_CHART,
        colorMode: "invariants",
        serrinGauge: 0.3,
        axisCrossingShift: 0.45,
        boundaryFluxInflow: mix(0.4, 14.3, t),
        showNeighbors: true,
      };
      frame.cameraAzimuth = mix(-0.15, 0.3, t);
      break;
    case "axis-crossing-m1-mode":
      frame.scenario = "local-chart";
      frame.research = {
        enabled: true,
        focus: "rings-global-section-audit",
        parameters: { mode: 1, amplitude: 0.35, phase: 0 },
      };
      frame.localChart = {
        ...DEFAULT_LOCAL_CHART,
        colorMode: p < 0.58 ? "invariants" : "eigenframe-defect",
        serrinGauge: 0.4,
        axisCrossingShift: mix(0.08, 0.95, movement(p, 0.1, 0.55)),
        boundaryFluxInflow: 1.0,
        showNeighbors: true,
      };
      frame.cameraAzimuth = mix(0, 0.6, t);
      break;
    case "evidence-and-explore":
      frame.scenario = "local-chart";
      frame.research = {
        ...DEFAULT_SPHERE_RESEARCH_STATE,
        enabled: true,
        parameters: { ...DEFAULT_SPHERE_RESEARCH_STATE.parameters },
      };
      frame.localChart = { ...DEFAULT_LOCAL_CHART };
      break;
  }
  return frame;
}
