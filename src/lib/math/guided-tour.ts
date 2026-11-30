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
  // ── Act I · Prologue: The Local Atlas & Linked Hopf Fibers ─────────────────
  chapter({
    id: "meet-local-chart",
    title: "Overlapping local charts and linked Hopf fiber bundles",
    section: "Act I · Prologue: The Local Atlas",
    spokenText:
      "Welcome to Interfractal. Floating in front of you is a five-dimensional geodesic sphere wrapped around three independently rotating local charts—B sub R, U two, and U three. Look inside each chart: interlocking closed loops weave through one another as linked Hopf fiber bundles, each ring linked with every neighbor and twisted cleanly across overlapping frames. Every color tracks smooth, rotation-invariant local quantities—free of coordinate seams. Why do mathematicians pair a five-dimensional sphere with overlapping local charts? Let’s trace the geometry.",
    caption:
      "An isotropic 5D geodesic sphere surrounds independently rotating local charts (B_R, U₂, U₃), each carrying stereographically projected, mutually linked closed Hopf fiber bundles.",
    analogy:
      "Instead of forcing one global map over a curved world, overlapping local charts glue cleanly across their borders by smooth rotations—while interlocking rings weave through the interior without ever colliding.",
    watchFor:
      "Linked closed Hopf fibers weave through B_R while neighbor charts U₂ and U₃ orbit and precess with their own local fiber bundles.",
    formula: "Atlas (B_R, U₂, U₃) · Hopf fibers S¹ ↪ S³ → S² · g_ij ∈ SO(3)",
    keyChange: "Orbiting blended 5D geodesic sphere & linked Hopf fiber atlas",
    evidenceIds: ["global-section-audit-26-33", "lean-module-33-audit"],
    focus: "stage",
  }),

  // ── Act II · The 5D Lift & 6D Space–Time Calibration ───────────────────────
  chapter({
    id: "why-five-dimensions",
    title: "Why a 3D smoke ring speaks a 5D language",
    section: "Act II · The 5D Lift & 6D Space–Time Calibration",
    spokenText:
      "Now focus directly on the five-dimensional calibration sphere. Physical fluid lives in three space dimensions plus time—never five-dimensional physical space. Yet when a vortex ring spins symmetrically around an axis, dividing its streamfunction by r squared—proved in Lean Module Thirty, Theorem Sixty-Three—turns the curved cylindrical operator into the five-dimensional Laplacian, Delta five. Two extra mathematical dimensions absorb the ring’s curvature. Turning your viewpoint rotates the window, never the five-dimensional totals below.",
    caption:
      "Module 30 Theorem 63 transforms axisymmetric 3D swirl (ψ₁ = ψ/r²) into the 5D operator Δ₅—an exact mathematical lift, not physical 5D space. Cylindrical r differs from 5D |x|.",
    analogy:
      "Like adding two extra bookkeeping dimensions to untangle a curved spiral into clean geometry—a mathematical coordinate lift, not a claim that physical space has five walls.",
    watchFor:
      "The camera orbits the isotropic 5D sphere calibration while the S⁴ cap percentage and space–time integral stay rock-steady.",
    formula: "ωθ = −r Δ₅ψ₁,  ψ₁ = ψ/r²,  Δ₅ = ∂rr + (3/r)∂r + ∂zz",
    keyChange: "Inspecting the 5D Δ₅ coordinate calibration",
    evidenceIds: ["lean-geometry-calibration", "free-space-calibration"],
    focus: "stage",
  }),
  chapter({
    id: "hollow-shell",
    title: "Two horizons and the fourth-power explosion of 5D volume",
    section: "Act II · The 5D Lift & 6D Space–Time Calibration",
    spokenText:
      "Intense vortex analysis isolates a hollow collar between an inner core and an outer horizon. First, the inner boundary widens, carving out the center so the integral drops. Then the outer horizon expands—and five-dimensional geometry takes over. In three dimensions, sphere surface grows as radius squared; in five dimensions, radial shell measure scales as radius to the fourth power. A gentle outward nudge unlocks an enormous expanse of five-dimensional room.",
    caption:
      "Expanding r_inner hollows out the shell and lowers the integral; expanding R_outer taps 5D radial measure r⁴ dr, driving the integral steeply upward.",
    analogy:
      "Adding one outer ring to a stadium adds far more seats than the front row—and in five dimensions, that outer-ring multiplier is raised to the fourth power.",
    watchFor:
      "First the inner core widens (0.45 → 1.45), lowering the integral; then the outer horizon expands (1.75 → 2.65) and the integral climbs steeply.",
    formula: "0 < r_inner < |x| < R_outer  ;  dx = r⁴ dr dσ₄",
    keyChange: "Driving: Inner radius (0.45 → 1.45), then Outer radius (1.75 → 2.65)",
    evidenceIds: ["free-space-calibration"],
    focus: "geometry",
  }),
  chapter({
    id: "hidden-slice",
    title: "Tomography through x₄ and x₅: shrinking the window, never the object",
    section: "Act II · The 5D Lift & 6D Space–Time Calibration",
    spokenText:
      "What happens when you step perpendicular to all three directions of ordinary space? Slide along the fourth coordinate, x four, and the sphere in front of you shrinks—yet look below: the five-dimensional totals never move by a single digit. Then glide diagonally across both x four and x five past the inner radius, and the hollow cavity vanishes completely. Our slice plane has stepped past the core and now cuts purely through solid outer wall.",
    caption:
      "Sliding (x₄, x₅) shrinks the visible 3D slice without changing the full 5D integral; once x₄² + x₅² > r_inner², the slice misses the hollow core completely.",
    analogy:
      "Slicing dead-center through an avocado reveals a ring around the pit; sliding the knife off-center misses the pit entirely and leaves a smaller, solid disk.",
    watchFor:
      "First x₄ shrinks the 3D slice at fixed 5D totals; then (x₄, x₅) sweep diagonally until the inner cavity disappears.",
    formula: "ρ² = R² − x₄² − x₅²  ;  ρ_inner² = max(0, r_inner² − x₄² − x₅²)",
    keyChange: "Driving: Hidden x₄ (0 → 1.9), then diagonal (x₄, x₅) past core",
    evidenceIds: ["free-space-calibration"],
    focus: "hidden",
  }),
  chapter({
    id: "slice-and-projection",
    title: "Floor plan vs. X-ray: 3D slice and 5D projection",
    section: "Act II · The 5D Lift & 6D Space–Time Calibration",
    spokenText:
      "A slice and a projection ask two completely different questions. A slice is a single floor plan—keeping only points that match your exact x four and x five sliders. Flip to projection, and the instrument becomes an X-ray of the entire five-dimensional shell at once, mapping deterministic samples from every hidden depth into view. Points from different floors overlap on screen, yet clicking any dot reveals all five of its coordinates.",
    caption:
      "A 3D slice shows one cross-section at fixed (x₄, x₅). A 5D projection maps full-state samples from the entire 5D shell into view.",
    analogy:
      "A floor plan shows the third floor alone; an X-ray stacks the whole skyscraper onto one sheet while every dot remembers its five-number address.",
    watchFor:
      "The smooth 3D cross-section switches to a translucent 3D point cloud of projected 5D volume samples.",
    formula: "(x₁, x₂, x₃, x₄, x₅) ↦ (x₁, x₂, x₃)",
    keyChange: "Switching view: 3D slice → 5D projection",
    evidenceIds: ["free-space-calibration"],
    focus: "hidden",
  }),
  chapter({
    id: "gold-cap",
    title: "Measure concentration: why a 4-sphere crowds at its equator",
    section: "Act II · The 5D Lift & 6D Space–Time Calibration",
    spokenText:
      "Inside this axisymmetric calibration, pick an auxiliary symmetry axis x three and open a golden flashlight cone around it. Near the pole, widening the angle adds barely any surface. Cross ninety degrees, and the cap fraction surges—because on a four-sphere, surface measure grows as sine cubed of the angle. High-dimensional spheres are startlingly equator-heavy: half of all directions hug the middle belt, leaving the poles almost empty.",
    caption:
      "On S⁴, surface measure scales as sin³θ dθ around the auxiliary x₃ axis: narrow polar caps hold tiny measure, while the equatorial band dominates (50% at 90°).",
    analogy:
      "On a high-dimensional globe, the Arctic is a microscopic pinpoint and the tropics hold almost the entire world.",
    watchFor:
      "As the gold cap sweeps from 30° past 90° to 135°, the S⁴ cap percentage accelerates dramatically across the equator.",
    formula: "dσ₄ ∝ sin³θ dθ  (auxiliary axisymmetric axis x₃)",
    keyChange: "Driving: Cap angle (30° → 135° across the 90° equator)",
    evidenceIds: ["free-space-calibration"],
    focus: "geometry",
  }),
  chapter({
    id: "fading-history",
    title: "Adding the sixth dimension: 5+1 space–time and fading memory",
    section: "Act II · The 5D Lift & 6D Space–Time Calibration",
    spokenText:
      "Now add the sixth coordinate: time. Integrating our five-dimensional spatial shell across a ticking clock builds a six-dimensional mathematical space–time calibration—five spatial axes plus one time axis. At zero duration, nothing has accumulated. As duration grows under exponential decay, old contributions fade into echoes, approaching a finite memory ceiling. Lower the decay rate and the memory horizon stretches—verified to machine precision against independent numerical quadrature.",
    caption:
      "Adding time T to ℝ⁵ creates a 5+1 = 6D space–time calibration with exponential memory factor (1 − e^(−λT))/λ, verified against independent quadrature.",
    analogy:
      "Shout in a stone hall: each second adds sound, while older echoes fade exponentially until the room reaches a steady ceiling set by its decay rate.",
    watchFor:
      "First duration T sweeps 0 → 6; then decay rate λ drops 2.2 → 0.25, lifting the 6D space–time integral while quadrature difference stays 0.",
    formula: "ℝ⁵ × [0, T] (5+1 = 6D)  ;  ∫₀ᵀ e^(−λt) dt = (1 − e^(−λT))/λ",
    keyChange: "Driving: Duration T (0 → 6), then Decay rate λ (2.2 → 0.25)",
    evidenceIds: ["free-space-calibration", "lean-bathtub-shell"],
    focus: "time",
  }),

  // ── Act III · Optimal Selection & 3D Azimuthal Harmonics ───────────────────
  chapter({
    id: "optimal-budget",
    title: "The bathtub principle: spending a bounded selection budget",
    section: "Act III · Optimal Selection & 3D Harmonics",
    spokenText:
      "Suppose you hold a fixed mass budget and a weight bounded between zero and one, and you want the highest possible score against a peaked kernel. How do you spend it? Don’t spread it thin—fill the deepest part of the bathtub first. The Neyman–Pearson bathtub principle—proved in Lean Module Thirty-One, Theorem Seventy—packs weight onto the strongest points until the budget runs out, locking the winning region tightly around the peak.",
    caption:
      "Module 31 Theorem 70 (bathtub principle): maximizing ∫ g Φ₅ dx under 0 ≤ g ≤ 1 and fixed ∫ g dx fills the highest-kernel level set first.",
    analogy:
      "Pouring a fixed bucket of water into a curved bathtub always fills the deepest well first—you never leave water hovering on the rim.",
    watchFor:
      "As the mass budget grows from 8% to 40%, the golden winning region expands smoothly from the highest-kernel zone.",
    formula: "max ∫ g(x) Φ₅(x − x₀) dx  s.t.  0 ≤ g ≤ 1,  ∫ g dx = M",
    keyChange: "Driving: Selection mass budget (8% → 40%)",
    evidenceIds: ["lean-bathtub-shell", "free-space-calibration"],
    focus: "selection",
  }),
  chapter({
    id: "moving-the-spotlight",
    title: "Chasing the 5D kernel source into a projection cloud",
    section: "Act III · Optimal Selection & 3D Harmonics",
    spokenText:
      "What happens when the kernel source shifts along the auxiliary axis? Because the five-dimensional biharmonic Green’s function peaks right at that source, the golden bathtub region tracks it like a spotlight—changing both its shape and the optimal upper bound. Switch to the five-dimensional projection cloud, and you see the full winning set distributed across all five coordinates, anchored directly to Module Thirty-One, Theorem Seventy.",
    caption:
      "Moving x₀ shifts the peak of Φ₅(x − x₀) = 1/(16π²|x − x₀|); switching to projection reveals the full 5D winning cloud behind Theorem 70.",
    analogy:
      "Slide a magnet underneath a tray of iron filings: the cluster follows the magnet instantly, reshaping itself to hug the strongest pull.",
    watchFor:
      "The source shifts (0.2 → 2.1) pulling the gold selection region with it, then switches to the 5D projection cloud.",
    formula: "Φ₅(x − x₀) = 1 / (16π² |x − x₀|)  ·  Module 31 Thm 70",
    keyChange: "Driving: Kernel source offset (0.2 → 2.1) → 5D projection cloud",
    evidenceIds: ["lean-bathtub-shell", "free-space-calibration"],
    focus: "selection",
  }),
  chapter({
    id: "angular-modes",
    title: "Breaking the echo chamber: 3D azimuthal harmonics on the sphere",
    section: "Act III · Optimal Selection & 3D Harmonics",
    spokenText:
      "Axisymmetry is an echo chamber where every angle moves in lockstep. Now switch on the azimuthal research layer and count the crests around the equator: mode one, mode four, mode sixteen. Then turn the phase and soften the contrast—the pattern rotates and dims while the underlying five-dimensional shell never changes. One crucial distinction: these scalar solid harmonics vanish at the axis, whereas real three-dimensional vector m equals one flows can sweep right across the center.",
    caption:
      "Scalar solid harmonics H_m paint m azimuthal waves around the equator (rotating with phase φ, scaling with ε) while vanishing at the axis—unlike 3D vector m = ±1 velocity.",
    analogy:
      "Like painting standing ripples on a spinning glass globe: turning the pattern or dimming the paint changes the visual wave, never the glass shell underneath.",
    watchFor:
      "Modes step m = 1 → 4 → 16, then phase rotates 2π and intensity ε softens while the 5D shell integral stays fixed.",
    formula: "H_m(x) = ε Re[e^(iφ) ((x₁ + i x₂)/R)^m]",
    keyChange: "Stepping m = 1 → 4 → 16, rotating phase & fading intensity",
    evidenceIds: ["sphere-azimuthal-illustration"],
    focus: "research",
  }),
  chapter({
    id: "hidden-attenuation",
    title: "Rim vs. hub: why high harmonics dissolve in deep slices",
    section: "Act III · Optimal Selection & 3D Harmonics",
    spokenText:
      "Slide into the hidden fourth dimension while the wave layer is glowing, and watch the ripples fade—even though the intensity slider hasn’t moved. Why? On a deeper slice of radius rho, a mode-m solid harmonic attenuates by rho over R to the m-th power. Hold a deep slice and step from mode one to mode four to mode eight: fine high-frequency ripples hug the outer rim and vanish fastest near the hub.",
    caption:
      "On a deep hidden slice of radius ρ < R, solid harmonic amplitude shrinks as (ρ/R)^m—damping high-m ripples exponentially faster than low-m modes.",
    analogy:
      "Flutes etched around the outer rim of a wheel feel crisp at the edge, yet fade completely into smoothness as you step inward toward the hub.",
    watchFor:
      "First x₄ slides 0 → 1.8 fading mode 4; then at deep slice x₄ = 1.32, stepping m = 1 → 4 → 8 makes the higher modes nearly disappear.",
    formula: "Peak on slice = ε (ρ / R)^m,  ρ = √(R² − x₄² − x₅²)",
    keyChange: "Driving: Hidden x₄ attenuation, then m = 1 → 4 → 8 at deep slice",
    evidenceIds: ["sphere-azimuthal-illustration"],
    focus: "research",
  }),

  // ── Act IV · Module 31 Foundations: Formal Scaling Laws ────────────────────
  chapter({
    id: "capacity-bound",
    title: "The speed-and-pinch budget: Module 31 Theorem 71",
    section: "Act IV · Module 31 Foundations: Formal Scaling Laws",
    spokenText:
      "Now step into the formal scaling foundations proved in Lean Module Thirty-One, starting with Theorem Seventy-One’s capacity bound. Here p is not a probability—it measures how fast radial Péclet intensity surges—while c sub R measures how fast the ring’s radius pinches down. Because intensity growth taxes logarithmic annulus capacity twice as heavily as radius shrinkage, twice p plus c sub R cannot exceed one under the theorem’s explicit capacity hypotheses.",
    caption:
      "Module 31 Theorem 71: under its growth, logarithmic aspect-factor, and uniform capacity-integral hypotheses, 2p + c_R ≤ 1.",
    analogy:
      "A strict budget where intensity speed (p) costs two dollars per unit, radius pinch (c_R) costs one dollar, and total spending is capped at one.",
    watchFor:
      "The Capacity Bound view displays 2p + c_R ≤ 1 linked directly to the inspected Module 31 Lean declaration.",
    formula: "2p + c_R ≤ 1  (Peᵣ(τ) ≥ c_P τ^(−p),  R(τ) ≤ c_r τ^(c_R))",
    keyChange: "Switching to Capacity Bound · Module 31 Theorem 71",
    evidenceIds: ["lean-capacity"],
    focus: "sources",
  }),
  chapter({
    id: "ring-scaling",
    title: "The fourth-power cliff and slender-filament scale gap",
    section: "Act IV · Module 31 Foundations: Formal Scaling Laws",
    spokenText:
      "Double a linear input and you double the output. Under the reported fourth-power shedding curve, doubling the circulation Reynolds number from ten to twenty multiplies the predicted threshold by sixteen! Then slim the torus core from a thick doughnut to a razor-thin filament—illustrating why high-Reynolds multi-ring collisions up to eighty-six thousand demand nested adaptive mesh refinement to resolve the core inside a vast tank.",
    caption:
      "Doubling ReΓ multiplies Peᵣ* ∝ ReΓ⁴ sixteenfold (77.4 → 1,238.4); slimming ρ/R illustrates the core-to-tank scale gap that requires nested AMR.",
    analogy:
      "Photographing a thin bicycle tire from across a stadium demands both a wide-angle lens for the field and a microscope locked onto the rubber tube.",
    watchFor:
      "First ReΓ doubles (10 → 20) leaping Peᵣ* sixteenfold; then the torus core slims from 0.36 to 0.10.",
    formula: "Peᵣ* ≈ 0.00774 ReΓ⁴  ·  Aspect ratio = ρ_core / R_ring",
    keyChange: "Driving: ReΓ (10 → 20), then Core/ring ratio (0.36 → 0.10)",
    evidenceIds: ["lean-ring-attractor", "h3-reported-frontier"],
    focus: "diagnostics",
  }),
  chapter({
    id: "wall-scales",
    title: "Competing gears: Burgers-wall bleed and turnover sensitivity",
    section: "Act IV · Module 31 Foundations: Formal Scaling Laws",
    spokenText:
      "Module Thirty-One, Theorem Seventy-Four models a Burgers wall where two scaling gears turn at very different speeds. Quadruple the circulation Reynolds number and the square-root bleed scale smoothly doubles. Drop viscosity fourfold and the Stage Two turnover radius tightens. Finally, sweep the coupling exponent beta-star from one to three point five: a smaller beta-star makes viscosity drops pinch the turnover scale far more aggressively.",
    caption:
      "Module 31 Theorem 74: relative bleed scales as √ReΓ (doubling when ReΓ quadruples), while turnover scales as (ν/0.01)^(2/β*), tuned sharply by β*.",
    analogy:
      "Two dashboard gears: one moves gently with the square root of speed, while β* acts as the focus ratio controlling how sharply friction drops zoom the turnover scale.",
    watchFor:
      "ReΓ quadruples (10 → 40), viscosity ν drops fourfold (0.01 → 0.0025), and sweeping β* (1.0 → 3.5) lifts the turnover ratio.",
    formula: "Bleed ∝ √(ReΓ / ReΓ,ref)  ;  r_turn ∝ (ν / ν_ref)^(2 / β*)",
    keyChange: "Driving: ReΓ (10 → 40), Viscosity ν (0.01 → 0.0025), then β* (1.0 → 3.5)",
    evidenceIds: ["lean-wall-bleed", "h3-reported-frontier"],
    focus: "diagnostics",
  }),
  chapter({
    id: "one-sided-outflow",
    title: "The one-way check valve: Module 31 Theorem 75 and threshold 2",
    section: "Act IV · Module 31 Foundations: Formal Scaling Laws",
    spokenText:
      "In Module Thirty-One, Theorem Seventy-Five, radial direction is everything. Inward flow toward the axis carries a stabilizing sign, so the one-sided outflow diagnostic rests flat at zero. The moment radial velocity turns outward, the cylinder climbs and breaches the gold ring at two. Hold that outward push steady and move farther out in radius at fixed viscosity: larger radius multiplies outward leverage, pushing outer collars past two first.",
    caption:
      "Module 31 Theorem 75: inward velocity (uᵣ < 0) reads 0; outward velocity (uᵣ⁺ > 0) and larger radius r at fixed ν push r uᵣ⁺ / ν past the strict threshold 2.",
    analogy:
      "A one-way relief valve on a boiler—inward suction leaves the needle at zero, while pushing outward near the far handle of a door swings it past the red line at 2.",
    watchFor:
      "First signed uᵣ crosses from inward (−0.015) to outward (+0.030) past 2; then outer radius r sweeps (0.55 → 1.65) at fixed ν = 0.01.",
    formula: "P_out = r max(uᵣ, 0) / ν < 2  ·  Module 31 Thm 75",
    keyChange: "Driving: Signed uᵣ (−0.015 → +0.030), then Radius r (0.55 → 1.65)",
    evidenceIds: ["lean-one-sided-outflow"],
    focus: "diagnostics",
  }),

  // ── Act V · Module 32 Universal Barriers & 3D Reconnection ─────────────────
  chapter({
    id: "radial-limit",
    title: "Result 01 · Module 32 Theorem 76: the universal ceiling of 2",
    section: "Act V · Module 32 Universal Barriers & 3D Reconnection",
    spokenText:
      "You just saw threshold two appear for one logarithmic weight in Theorem Seventy-Five. Could a cleverer smooth radial weight push that ceiling higher? Module Thirty-Two, Theorem Seventy-Six proves the answer is no: across every admissible C-one radial weight, the outflow barrier can never exceed two. That doesn’t cap a real fluid’s velocity—it proves a hard limit on the radial-weighting proof method itself.",
    caption:
      "Module 32 Theorem 76 (Lean 4.35.0): no admissible C¹ radial weight w(r) can raise the radial-weight outflow barrier above 2.",
    analogy:
      "A carpenter trying every lens in the workshop and proving mathematically that no radial lens can see past a magnification of two.",
    watchFor:
      "The Result 01 card links directly to Module 32 Theorem 76’s verified Lean 4.35.0 declaration.",
    formula: "sup_{w ∈ C¹₊} Pe_r⁺(w) = 2  ·  Module 32 Thm 76",
    keyChange: "Inspecting Result 01 · Universal C¹ radial-weight ceiling",
    evidenceIds: ["frontier-radial-weight", "lean-radial-thresholds"],
    focus: "research",
  }),
  chapter({
    id: "energy-weight",
    title: "Result 02 · Module 32 Theorem 77: reciprocal concavity",
    section: "Act V · Module 32 Universal Barriers & 3D Reconnection",
    spokenText:
      "What if you weight the swirl energy by a function of circulation Gamma itself? Module Thirty-Two, Theorem Seventy-Seven proves the exact zero-advection viscous criterion: the weighted dissipation stays non-negative precisely when the reciprocal—one over F of Gamma—is concave. It is an exact geometric rule telling analysts which arch-shaped swirl weights absorb spin energy and which ones fail.",
    caption:
      "Module 32 Theorem 77 (Lean 4.35.0): advection-free swirl-weighted dissipation is non-negative iff Γ ↦ 1/F(Γ) is concave (F·F″ ≥ 2(F′)²).",
    analogy:
      "Choosing the exact arch shape for a stone bridge so that gravity compresses the masonry together instead of prying it apart.",
    watchFor:
      "The Result 02 panel highlights the reciprocal-concavity criterion F·F″ ≥ 2(F′)² in Module 32 Theorem 77.",
    formula: "Γ ↦ 1/F(Γ) concave  ⇔  F·F″ ≥ 2(F′)²  ·  Module 32 Thm 77",
    keyChange: "Inspecting Result 02 · Reciprocal-concavity swirl criterion",
    evidenceIds: ["frontier-reciprocal-concavity", "lean-swirl-coercivity"],
    focus: "research",
  }),
  chapter({
    id: "amplitude-cutoff",
    title: "Result 03 · Module 32 Theorem 78: why peak-only cutoffs fail",
    section: "Act V · Module 32 Universal Barriers & 3D Reconnection",
    spokenText:
      "A classic PDE trick trims away everything below a high amplitude threshold and analyzes only the tallest peaks. Module Thirty-Two, Theorem Seventy-Eight constructs an explicit divergence-free pure-inflow counterexample where that cutoff flux turns destabilizing across the pinch band two-fifths to one-half. You cannot prove stability by staring only at the highest mountain peaks while ignoring the currents feeding their base.",
    caption:
      "Module 32 Theorem 78 (Lean 4.35.0): explicit divergence-free pure-inflow counterexample where DGNM amplitude-truncation flux turns destabilizing across c_R ∈ [2/5, 1/2).",
    analogy:
      "Judging a storm by measuring only the tallest wave crests while ignoring the deep current pouring underneath them.",
    watchFor:
      "The Result 03 card highlights the pure-inflow DGNM counterexample band c_R ∈ [2/5, 1/2).",
    formula: "Destabilizing cutoff flux on c_R ∈ [2/5, 1/2)  ·  Module 32 Thm 78",
    keyChange: "Inspecting Result 03 · Pure-inflow truncation obstruction",
    evidenceIds: ["frontier-truncation"],
    focus: "research",
  }),
  chapter({
    id: "outflow-cones",
    title: "Result 04 · Module 32 Theorem 79: two 5D Biot–Savart constants",
    section: "Act V · Module 32 Universal Barriers & 3D Reconnection",
    spokenText:
      "Inside the five-dimensional Biot–Savart kernel, outward pushback obeys sharp geometric bounds proved in Module Thirty-Two, Theorem Seventy-Nine. Two exact constants emerge—zero point two-one-five for universal inflow–outflow cones, and zero point two-eight-two for the flat-sheet floor. They live in separate normalizations, so keeping them distinct prevents a classic mistake: mistaking a flat-sheet number for a universal cone bound.",
    caption:
      "Module 32 Theorem 79 (Lean 4.35.0): exact 5D Biot–Savart universal cone constant 12√5/125 ≈ 0.215 and flat-sheet floor 256/(343√7) ≈ 0.282 in separate normalizations.",
    analogy:
      "Two separate speed limits—one for a straight highway, one for a mountain switchback—each exact on its own road, never interchangeable.",
    watchFor:
      "The Result 04 panel displays both Module 32 Theorem 79 constants alongside their separate normalizations.",
    formula: "12√5/125 ≈ 0.2147 (cones)  ·  256/(343√7) ≈ 0.2821 (sheet)",
    keyChange: "Inspecting Result 04 · 5D Biot–Savart cone & sheet constants",
    evidenceIds: ["frontier-outflow-cones"],
    focus: "research",
  }),
  chapter({
    id: "pressure-ledger",
    title: "Result 05 · Module 32 Theorem 80: auditing the axial pressure ledger",
    section: "Act V · Module 32 Universal Barriers & 3D Reconnection",
    spokenText:
      "Module Thirty-Two, Theorem Eighty proves the exact radial Péclet PDE and axial pressure-head identity on paper. Yet rigorous science keeps three records strictly separate: the formal Lean identity, the saved simulation checkpoints spanning Reynolds twenty-one thousand to eighty-six thousand, and their numerical residuals. Our ledger and Compare Data tool keep every receipt side by side so nothing gets blurred together.",
    caption:
      "Module 32 Theorem 80 proves the formal axial pressure-head identity; DNS checkpoint fields and numerical residuals across ReΓ = 21,651 → 86,603 remain separate audit records.",
    analogy:
      "Double-entry accounting under fourfold heat: the formula in the ledger, the raw bank receipts, and the rounding discrepancy each keep their own column.",
    watchFor:
      "The Result 05 ledger separates the Lean Theorem 80 identity from checkpoint arrays and residual bounds.",
    formula: "Module 32 Thm 80 · Audit range ReΓ = 21,651 → 86,603",
    keyChange: "Inspecting Result 05 · Axial pressure-head audit ledger",
    evidenceIds: ["frontier-pressure-ledger", "ring-cluster-dns"],
    focus: "research",
  }),
  chapter({
    id: "re86k-broadband-regime-split",
    title: "Result 06 · The ReΓ = 86,603 broadband 3D split (and its hidden wall)",
    section: "Act V · Module 32 Universal Barriers & 3D Reconnection",
    spokenText:
      "Now lock the sphere onto mode six for the completed eighty-six-thousand-six-hundred-three pure-viscosity three-dimensional scaling campaign. Under full heat, the flow splits sharply: the axisymmetric core quenches nearly eighty-nine percent, single-sector mode forty-eight quenches sixteen percent, while broadband mode six amplifies sixty-eight percent and sustains a hundred-fold dissipation plateau. Yet notice one huge caveat we are about to audit: this cylindrical solver still banned mode one and enforced top-to-bottom symmetry.",
    caption:
      "At ReΓ = 86,603 (ν = 2.5×10⁻⁶), axisymmetric (−88.7%) and m₀ = 48 (−16.4%) quench while broadband m₀ = 6 amplifies +67.7% (100.8× plateau)—caveat: 0/22 runs allowed m = ±1 or sym_z = False.",
    analogy:
      "A sealed echo chamber collapses inward and a lone high-frequency ripple damps out; only a broadband chorus organizes—yet its lowest note still hit an artificial wall in the solver.",
    watchFor:
      "The sphere locks onto dominant mode m = 6 while Result 06 compares all three regimes alongside the m = ±1 / sym_z caveat.",
    formula: "+67.7% Act I · m = 6 (32%) · 100.8× plateau · caveat: 0/22 m = ±1",
    keyChange: "Locking sphere to mode m = 6 · ReΓ = 86,603 regime split",
    evidenceIds: ["dns-re86k-broadband-3d", "sphere-azimuthal-illustration"],
    focus: "research",
  }),

  // ── Act VI · Climax: The Coordinate Reckoning & Return to Edition 03 ───────
  chapter({
    id: "module-33-verified-ledger",
    title: "34 Lean modules, 339 declarations: airtight inside their frame",
    section: "Act VI · Climax: The Coordinate Reckoning",
    spokenText:
      "Before the twist, look at the formal ledger. Every claim in this instrument carries one of three badges: machine-checked Lean proofs, live browser calibrations, or DNS summaries. With Module Thirty-Two and Module Thirty-Three synced, thirty-four Navier–Stokes modules and three hundred thirty-nine declarations pass Lean 4.35.0 with zero warnings and standard axioms only. That certifies logical soundness under each theorem’s formal hypotheses—which brings us to the hardest question in mathematics: what did those hypotheses smuggle in?",
    caption:
      "Modules 30–33 bring the Navier–Stokes Lean 4.35.0 audit to 34 modules / 339 declarations (61,920 LOC; 1,660 sitewide) with zero warnings—certifying soundness under their stated hypotheses.",
    analogy:
      "Every weld in the blueprint passed the automated inspector—now we step back and ask whether the blueprint itself was nailed to an artificial pole.",
    watchFor:
      "Open Math & Evidence to inspect the synced Modules 30–33 Lean sources and byte-identical PASS receipt.",
    formula: "34 NS modules · 339 decls · 61,920 LOC · PASS (Lean 4.35.0)",
    keyChange: "Inspecting Modules 30–33 Lean 4.35.0 PASS ledger",
    evidenceIds: ["lean-module-33-audit", "lean-bathtub-shell", "lean-capacity"],
    focus: "sources",
  }),
  chapter({
    id: "global-section-audit-errata",
    title: "Result 07 · The Forensic Global Section Audit: catching hidden frames",
    section: "Act VI · Climax: The Coordinate Reckoning",
    spokenText:
      "Here is where science gets brave: it audits its own coordinates. Checking all forty-nine Lean theorems in Modules Twenty-Six through Thirty-Three against Module Twenty-Five’s Zero-Global-Section standard found six clean green, twenty-four amber, and nineteen red—valid proofs that still smuggled in global frames, Serrin pressure gaps, or polar punctures. In 3D DNS, zero of twenty-two high-Reynolds runs allowed smooth mode-one crossing, while reservoir scaling hid a five-million-fold gap. Now watch those three coordinate effects live inside the local chart atlas.",
    caption:
      "Forensic audit of Modules 26–33 & DNS: 6 GREEN, 24 AMBER, 19 RED; 0/22 high-ReΓ runs allowed m = ±1 or sym_z = False; E₀ normalization masked a 4.98×10⁶× scale gap.",
    analogy:
      "Checking a compass needle proves nothing if you assumed a single global frame everywhere—auditing the coordinates themselves is what unlocks the next breakthrough.",
    watchFor:
      "The sphere switches to the excluded mode m = 1 while Result 07 displays the exact Global Section Audit scorecard.",
    formula: "6 GREEN · 24 AMBER · 19 RED · 0/22 m = ±1 · 4.98×10⁶× E₀ gap",
    keyChange: "Switching to excluded mode m = 1 · Global Section Audit",
    evidenceIds: ["global-section-audit-26-33", "dns-re86k-broadband-3d", "lean-module-33-audit"],
    focus: "research",
  }),
  chapter({
    id: "serrin-pharm-gauge",
    title: "Reckoning 1 · The Serrin tidal gauge inside a local ball",
    section: "Act VI · Climax: The Coordinate Reckoning",
    spokenText:
      "Step back into the blended local atlas for Reckoning One. Sweep the Serrin harmonic gauge inside B sub R, and a curved three-dimensional tidal quadrupole flexes in U one’s tilted local frame. Its Laplacian is identically zero—so the pressure-Poisson readout stays locked at exact zero! Yet for the biaxial test strain, the local Piola integral flips completely from negative to positive. Any local barrier that borrows global pressure inversion can be fooled.",
    caption:
      "Adding Serrin’s harmonic gauge p_harm = (a/2)(x'²+y'²−2z'²) leaves Δp = 2Q unchanged (residual 0) while flipping ∫_{B_R} tr(SΠ°_harm) = 8πaR³ (for biaxial S = diag(1,1,−2)).",
    analogy:
      "A source-free tidal stretch squeezing a glass sphere from outside leaves every local pressure-curvature meter reading zero while flipping which way the interior stresses lean.",
    watchFor:
      "The curved 3D Y₂₀ tidal shell flexes inside B_R and the local Piola integral flips sign while Δp − 2Q stays exactly 0.",
    formula: "p_harm = (a/2)(x'²+y'²−2z'²) ⇒ Δp_harm = 0, ∫ tr(SΠ°_harm) = 8πaR³",
    keyChange: "Driving: Serrin harmonic gauge a (−2.2 → +2.2) in B_R",
    evidenceIds: ["global-section-audit-26-33"],
    focus: "diagnostics",
  }),
  chapter({
    id: "local-flux-vs-global-energy",
    title: "Reckoning 2 · Local boundary flux vs. the ocean illusion",
    section: "Act VI · Climax: The Coordinate Reckoning",
    spokenText:
      "Reckoning Two: the ocean illusion. Normalizing a tiny 3D reconnection sheet’s error by a massive quiet tank hid a five-million-fold scale gap—and global energy decay says nothing against local blowup. Watch the icosahedral arrows around B sub R flip from cool cyan outflow to glowing gold inflow, driving local energy up to plus thirteen point three times local dissipation even while the surrounding tank cools. Chart-safe physics tracks boundary flux across ∂B_R.",
    caption:
      "Net inward CKN boundary flux across ∂B_R drives local dE_{B_R}/dt = +13.3× |diss| > 0 even while global energy decays (dE/dt < 0).",
    analogy:
      "Averaging a tiny cockpit fire over the temperature of the entire ocean makes the thermometer read zero—you have to measure heat crossing the cockpit walls.",
    watchFor:
      "Icosahedral boundary arrows flip from cyan outflow to gold inflow as local dE/dt climbs to +13.3× local dissipation.",
    formula: "dE_{B_R}/dt = Flux_{∂B_R} − |E_diss| = +13.3 |E_diss| > 0",
    keyChange: "Driving: Boundary flux inflow (0.4× → 14.3× dissipation)",
    evidenceIds: ["global-section-audit-26-33", "dns-re86k-broadband-3d"],
    focus: "geometry",
  }),
  chapter({
    id: "axis-crossing-m1-mode",
    title: "Reckoning 3 · Linked Hopf fibers and Z₂ eigenframe seams",
    section: "Act VI · Climax: The Coordinate Reckoning",
    spokenText:
      "Reckoning Three: linked fiber topology and eigenframe seams. Inside B sub R, mutually linked closed Hopf fibers weave freely across the center with mirror symmetry broken, mirrored by tilted fiber bundles under transition rotations g one-two and g one-three inside the orbiting neighbor charts. Then toggle the eigenframe view: forcing one continuous eigenvector direction across a sphere where two eigenvalues tie tears a projective Z-two seam. Smooth polynomial invariants avoid that seam completely.",
    caption:
      "Mutually linked Hopf fibers weave freely across r = 0 (sym_z = False) and twist across U₂ · g₁₂ and U₃ · g₁₃; eigenframes tear a projective Z₂ seam at λ₁ = λ₂.",
    analogy:
      "You cannot force a single unbroken direction across a curved ball where two principal axes tie without tearing a seam—smooth invariants read the geometry cleanly everywhere.",
    watchFor:
      "Linked closed Hopf fibers weave across r = 0 while U₂ and U₃ orbit, then the ball exposes the projective Z₂ eigenframe seam.",
    formula: "Linked Hopf fibers (g_ij twist, sym_z = False) · Z₂ seam at λ₁ = λ₂",
    keyChange: "Driving: Linked Hopf fibers & Z₂ eigenframe defect",
    evidenceIds: ["global-section-audit-26-33", "dns-re86k-broadband-3d"],
    focus: "geometry",
  }),
  chapter({
    id: "evidence-and-explore",
    title: "Full circle: compare receipts, export, and take the controls",
    section: "Act VI · Climax: The Coordinate Reckoning",
    spokenText:
      "We come full circle—back to the blended five-dimensional geodesic sphere wrapped around its independently rotating local charts and linked Hopf fiber bundles. You’ve seen five dimensions lift a vortex ring, six-dimensional space–time accumulate memory, formal Lean proofs pass, and a forensic audit inspect its own coordinates. Use Compare Data to overlay measurements, or Export to save a reproducible JSON receipt. Now the cockpit is yours—move any slider, and watch what actually changes.",
    caption:
      "Tour complete: use Compare Data to overlay observations, Export for a reproducible JSON receipt, or touch any slider to explore the blended 5D sphere and local-chart atlas.",
    analogy:
      "The guided flight is complete and the cockpit is yours—every dial on both rails is live, wired to the blended 5D sphere and local-chart engine.",
    watchFor:
      "The tour rests on the blended 5D sphere and local-chart atlas with all six live readouts ready for your exploration.",
    formula: "Prove in Lean · Audit the frame · Explore in 5D & B_R",
    keyChange: "Returning to blended 5D & local-chart atlas · Ready for exploration",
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
