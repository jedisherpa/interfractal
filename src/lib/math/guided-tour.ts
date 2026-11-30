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
  chapter({
    id: "meet-local-chart",
    title: "No pinned poles: stepping inside a local chart ball",
    section: "Act 0 · Edition 03 · Zero-Global-Section Local Chart",
    spokenText:
      "Welcome to Edition Three of Interfractal—the Zero-Global-Section Local Chart. Notice immediately what is missing on stage: there is no permanent North–South spindle, no global latitude–longitude cage, and no fixed symmetry axis nailed to the room. Instead, you are looking at an isotropic local ball B sub R overlapped by neighboring local charts U two and U three. Its colors come purely from smooth, rotation-invariant polynomials—so spinning the camera or changing local coordinates never creates a jump or a cowlick. You can switch back to Canonical Edition Two—the five-dimensional sphere—or Edition One at any time using the edition bar above.",
    caption:
      "Edition 03 removes the pinned global axis: an isotropic local ball B_R overlapped by neighbor charts, colored purely by smooth SO(3) invariants.",
    analogy:
      "Instead of nailing one giant compass housing to the deck of a ship, you carry overlapping local maps glued cleanly across their borders—with no artificial North Pole distorting the territory.",
    watchFor:
      "The camera orbits the local ball B_R and its overlapping neighbor charts U₂ and U₃ with zero polar pinch.",
    formula: "Smooth SO(3) ring: (S₂, S₃, W₂, Q, R) on B_R",
    keyChange: "Edition 03 · Orbiting zero-global-section local chart B_R",
    evidenceIds: ["global-section-audit-26-33", "lean-module-33-audit"],
    focus: "stage",
  }),
  chapter({
    id: "serrin-pharm-gauge",
    title: "The Serrin tidal gauge: flipping local pressure without changing Δp = 2Q",
    section: "Act 0 · Edition 03 · Zero-Global-Section Local Chart",
    spokenText:
      "Why can’t you borrow global pressure shortcuts inside a finite local ball? Watch the Serrin harmonic gauge slider sweep from negative two point two to positive two point two. Inside B sub R, we are adding a smooth tidal saddle—p harm equals a over two times x squared plus y squared minus two z squared. Its Laplacian is identically zero, so the pressure-Poisson readout Delta p minus two Q stays rock-steady at exact zero! Yet watch the local Piola integral readout right next to it: it flips completely from a large negative number to a large positive number. Any local barrier that ignores this harmonic gauge freedom can be fooled.",
    caption:
      "Adding Serrin’s harmonic saddle p_harm = (a/2)(x² + y² − 2z²) leaves Δp = 2Q identically unchanged (residual 0) while flipping ∫_{B_R} tr(SΠ°) freely from negative to positive.",
    analogy:
      "Tilting the entire floor of a room smoothly doesn’t change how bumpy the carpet is locally, yet it completely flips which way a marble rolls across the floor.",
    watchFor:
      "The lavender-and-gold saddle flexes inside B_R and the local Piola integral flips sign while Δp − 2Q stays exactly 0.",
    formula: "p_harm = (a/2)(x²+y²−2z²)  ⇒  Δp_harm = 0,  ∫ tr(SΠ°_harm) = 8πaR³",
    keyChange: "Driving: Serrin harmonic gauge a (−2.2 → +2.2)",
    evidenceIds: ["global-section-audit-26-33"],
    focus: "diagnostics",
  }),
  chapter({
    id: "local-flux-vs-global-energy",
    title: "Boundary flux vs. the ocean illusion: local energy can surge while the tank cools",
    section: "Act 0 · Edition 03 · Zero-Global-Section Local Chart",
    spokenText:
      "Our forensic audit caught a second blindspot: normalizing energy error by a giant, quiet outer reservoir masked a five-million-fold scale gap. Worse, global energy decay says nothing against local blowup. Watch the boundary flux arrows around B sub R flip from cool cyan outflow to glowing gold inflow, climbing to plus thirteen point three times local dissipation! Even when the whole surrounding tank is losing energy overall, a focused stream pouring across the boundary of a tiny local ball can make local energy surge rapidly upward. That is why chart-safe analysis tracks local boundary-flux cocycles on B sub R.",
    caption:
      "Local energy dE_{B_R}/dt can surge to +13.3× local dissipation via boundary inflow across ∂B_R even while total global energy decays (dE/dt < 0).",
    analogy:
      "Averaging a tiny cockpit fire over the temperature of the entire ocean makes the thermometer read zero—you have to measure heat crossing the cockpit walls.",
    watchFor:
      "The boundary arrows flip from cyan outflow to bright gold inflow across ∂B_R as the local energy rate climbs to +13.3×.",
    formula: "dE_{B_R}/dt = Flux_{∂B_R} − |E_diss| = +13.3 |E_diss| > 0",
    keyChange: "Driving: Boundary flux inflow (0.4× → 14.3× dissipation)",
    evidenceIds: ["global-section-audit-26-33", "dns-re86k-broadband-3d"],
    focus: "geometry",
  }),
  chapter({
    id: "axis-crossing-m1-mode",
    title: "Removing the steel rod: smooth m = ±1 crossing and eigenframe cowlicks",
    section: "Act 0 · Edition 03 · Zero-Global-Section Local Chart",
    spokenText:
      "Finally, watch what happens when we remove the artificial cylindrical center rod and let the smooth m equals one axis-crossing ribbon sweep straight through the middle of the ball, breaking top-to-bottom mirror symmetry. And notice the sharp seam that appears when we switch to the eigenframe-defect view: trying to comb a single eigenvector direction smoothly across a sphere where two eigenvalues tie forces a topological cowlick—a Z two monodromy flip. With this chart-safe foundation clear, let’s now step canonically into Edition Two—the five-dimensional sphere—to explore the complete journey from the beginning.",
    caption:
      "Without a pinned cylindrical axis, smooth m = ±1 motion crosses r = 0 freely (sym_z = False); trying to comb a global eigenframe creates a Z₂ cowlick seam.",
    analogy:
      "You cannot comb a hairy ball completely flat without a cowlick—and you cannot test real 3D stability if your coordinate rod blocks motion straight through the center.",
    watchFor:
      "The golden m = ±1 ribbon sweeps across the center, then the surface briefly exposes the Z₂ eigenframe seam before transitioning to Edition 02.",
    formula: "m = ±1 crosses r = 0 (sym_z = False) · Z₂ eigenframe seam at λ₁ = λ₂",
    keyChange: "Driving: Axis-crossing m = ±1 ribbon & Z₂ eigenframe defect",
    evidenceIds: ["global-section-audit-26-33", "dns-re86k-broadband-3d"],
    focus: "geometry",
  }),
  chapter({
    id: "meet-the-sphere",
    title: "Five coordinates, one window",
    section: "Act I · Edition 02 · The Five-Dimensional Window",
    spokenText:
      "Welcome to Interfractal. What you see on stage is a three-dimensional window looking into a five-dimensional mathematical room. Three coordinates—x one, x two, and x three—draw the glowing sphere in front of you. Two additional hidden coordinates—x four and x five—choose which slice of that five-dimensional world appears on screen. Watch as the camera orbits around the stage: the picture turns, yet the mathematical readouts below do not budge by a single digit. Changing how you look at a calculation never alters the full five-dimensional reality underneath.",
    caption:
      "You are looking through a 3D window into a 5D mathematical room. Turning the camera changes your viewpoint, never the 5D totals.",
    analogy:
      "Think of walking around a glass sculpture with a camera: the angle in your viewfinder shifts every second, yet the weight and volume of the sculpture inside the room never change.",
    watchFor:
      "The gold cap and coordinate mesh rotate smoothly together while the S⁴ cap percentage and space–time integral below stay rock-steady.",
    formula: "|x|² = x₁² + x₂² + x₃² + x₄² + x₅²",
    keyChange: "Orbiting 3D camera viewpoint",
    evidenceIds: ["free-space-calibration", "lean-geometry-calibration"],
    focus: "stage",
  }),
  chapter({
    id: "why-five-dimensions",
    title: "Why a 3D smoke ring speaks a 5D language",
    section: "Act I · The Five-Dimensional Window",
    spokenText:
      "Why use five dimensions to study three-dimensional colliding smoke rings? When a fluid ring spins symmetrically around a central axis, its swirling vorticity stretches in proportion to its distance from that axis. In Module 30, Theorem 63 of the inspected Lean proof bundle, dividing out that radial distance transforms the curved three-dimensional cylindrical equation into what mathematicians call the five-dimensional Laplacian, Delta five. In plain English, two extra mathematical dimensions absorb the curvature of the ring. Stepping into five dimensions lets us test exact geometric bounds on a clean sphere—while keeping this coordinate calibration distinct from a live fluid movie.",
    caption:
      "Dividing axisymmetric swirl by distance from the axis turns curved 3D ring equations into a flat 5-dimensional operator.",
    analogy:
      "Just as unfolding a curved globe onto a navigator’s chart turns tricky curved paths into straight lines, stepping from 3D cylindrical ring coordinates into 5D Euclidean space turns a curved fluid operator into a clean, symmetric sphere.",
    watchFor:
      "The camera pans across the vertical symmetry axis while the full five-dimensional shell benchmark holds fixed.",
    formula: "ωθ = −r Δ₅ψ₁,  Δ₅ = ∂rr + (3/r)∂r + ∂zz",
    keyChange: "Inspecting the 5D symmetry axis",
    evidenceIds: ["lean-geometry-calibration", "free-space-calibration"],
    focus: "stage",
  }),
  chapter({
    id: "hollow-shell",
    title: "Carving out the core: a shell has two boundaries",
    section: "Act I · The Five-Dimensional Window",
    spokenText:
      "Why study a hollow shell rather than a solid ball? When mathematicians analyze intense swirling flows, they isolate an active collar between an inner core boundary and an outer horizon. Watch what happens as we expand the inner radius in model coordinates: the hollow cavity in the middle grows larger, carving out the center of the shell. Because less five-dimensional material remains between the inner and outer walls, the space–time integral readout below falls smoothly. Every number in that readout measures the entire five-dimensional shell, including the directions hidden from view.",
    caption:
      "A shell is the active region between an inner core boundary and an outer boundary. Expanding the inner radius hollows out the center.",
    analogy:
      "Imagine hollowing out the core of an apple or widening the inner opening of a thick stone ring: the outer size stays fixed, but carving away the center leaves less material inside the shell.",
    watchFor:
      "The inner sphere expands outward from 0.45 to 1.45, hollowing the shell, while the 5D space–time integral steadily falls.",
    formula: "0 < r_inner < |x| < R_outer",
    keyChange: "Driving: Inner radius (0.45 → 1.45)",
    evidenceIds: ["free-space-calibration"],
    focus: "geometry",
  }),
  chapter({
    id: "outer-horizon",
    title: "Expanding the outer horizon in five dimensions",
    section: "Act I · The Five-Dimensional Window",
    spokenText:
      "Now watch the outer radius expand while the inner core stays tucked inside. In ordinary three-dimensional space, the surface area of a sphere grows with the square of its radius. In five-dimensional space, a spherical shell’s volume element grows with the fourth power of radius—r to the fourth times d r—meaning the total five-dimensional volume scales with the fifth power of the radius. A modest expansion of the outer boundary adds an enormous amount of five-dimensional room, and you can watch the space–time integral climb steeply in response.",
    caption:
      "In 5D, radial shell measure grows as r⁴ dr, so expanding the outer boundary adds vastly more volume than in 3D.",
    analogy:
      "Adding one extra outer ring to a stadium adds far more seats than the tiny front row near the stage—and in five dimensions, that outer-ring multiplier is raised to the fourth power.",
    watchFor:
      "The outer sphere expands from 1.75 to 2.65 and the space–time integral climbs steeply.",
    formula: "dx = r⁴ dr dσ₄",
    keyChange: "Driving: Outer radius (1.75 → 2.65)",
    evidenceIds: ["free-space-calibration"],
    focus: "geometry",
  }),
  chapter({
    id: "hidden-slice",
    title: "Sliding through the fourth dimension (x₄)",
    section: "Act I · The Five-Dimensional Window",
    spokenText:
      "Now let’s slide along the fourth coordinate, x four—moving into a direction perpendicular to all three axes of ordinary space. Watch the visible sphere on stage shrink, just like cutting circular slices closer and closer to the narrow end of an orange, or sliding an MRI scan plane from the center of a patient’s head toward the ear. Here is the key insight: we have only moved our viewing slice. We have not shrunk the five-dimensional shell itself. Look at the readouts underneath the stage: the four-sphere cap percentage and the five-dimensional space–time integral remain completely unchanged.",
    caption:
      "Moving along the fourth coordinate shrinks the visible 3D cross-section without shrinking the full 5D object or its integral.",
    analogy:
      "When an MRI scanner slides from the middle of a head toward the ear, the circular cross-section on the monitor gets smaller and smaller, even though the patient’s head has not changed size by a single millimeter.",
    watchFor:
      "The visible 3D sphere shrinks as x₄ slides from 0 to 1.9, yet the S⁴ cap fraction and space–time integral stay completely fixed.",
    formula: "x₁² + x₂² + x₃² = R² − x₄² − x₅²",
    keyChange: "Driving: 4th coordinate x₄ (0 → 1.9)",
    evidenceIds: ["free-space-calibration"],
    focus: "hidden",
  }),
  chapter({
    id: "two-hidden-axes",
    title: "Exploring the fifth coordinate (x₅) and the inner cavity",
    section: "Act I · The Five-Dimensional Window",
    spokenText:
      "Our mathematical room has not just one hidden direction, but two: x four and x five. Watch what happens as we glide diagonally through both hidden coordinates at once. First, as the combined hidden distance passes the inner radius, the hollow cavity in the center vanishes completely! Why? Because our slice plane has moved past the hollow core and is now cutting purely through the solid outer wall of the five-dimensional shell—just like slicing an avocado far enough off-center that your knife misses the pit entirely.",
    caption:
      "When the hidden coordinates move past the inner radius (x₄² + x₅² > r_inner²), the slice misses the hollow core and cuts through solid shell.",
    analogy:
      "Slicing dead-center through an avocado shows a hollow ring around the pit; slicing closer to the side misses the pit completely and shows a smaller, solid disk of green fruit.",
    watchFor:
      "As x₄ and x₅ move together, the inner sphere shrinks and vanishes first while the outer sphere remains visible.",
    formula: "ρ_inner² = max(0, r_inner² − x₄² − x₅²)",
    keyChange: "Driving: Hidden x₄ & x₅ past the inner core",
    evidenceIds: ["free-space-calibration"],
    focus: "hidden",
  }),
  chapter({
    id: "slice-and-projection",
    title: "Cross-section vs. X-ray: slice and projection",
    section: "Act II · Slices, Shadows & High-Dimensional Geometry",
    spokenText:
      "A slice and a projection answer two very different questions. A slice is like an architect’s floor plan for a single floor: it keeps only the points whose fourth and fifth coordinates match your sliders. A projection, by contrast, is like an X-ray shadowgram of the entire five-dimensional building at once: it takes deterministic sample points from every hidden coordinate and projects their first three coordinates into our display. Switch between them now. Because points from different hidden depths can land on the same three-dimensional spot, the interior fills with sample dots—and clicking any dot reveals all five of its original coordinates.",
    caption:
      "A 3D slice shows one cross-section at fixed (x₄, x₅). A 5D projection maps full-state samples from the entire 5D shell into view.",
    analogy:
      "A slice is a floor plan of the third floor alone. A projection is a translucent X-ray of the entire skyscraper stacked onto one sheet—points from different floors overlap in view, yet each dot remembers its full 5-number address.",
    watchFor:
      "The smooth 3D cross-section switches to a rich 3D point cloud of projected 5D volume samples.",
    formula: "(x₁, x₂, x₃, x₄, x₅) ↦ (x₁, x₂, x₃)",
    keyChange: "Switching view: 3D slice → 5D projection",
    evidenceIds: ["free-space-calibration"],
    focus: "hidden",
  }),
  chapter({
    id: "gold-cap",
    title: "The flashlight cone: what the gold cap measures",
    section: "Act II · Slices, Shadows & High-Dimensional Geometry",
    spokenText:
      "Notice the glowing gold region crowning the top of the sphere. That gold cap marks every direction within a chosen angle of the vertical x three axis—like shining a cone-shaped flashlight downward from the North Pole. As we widen the cap angle from thirty degrees to one hundred degrees, more and more directions fall inside the beam, and the cap fraction readout climbs. Importantly, that percentage measures the true surface area captured on the four-dimensional unit sphere, S four—not the percentage of gold pixels painted on your monitor.",
    caption:
      "The cap angle selects directions around the x₃ axis; the percentage measures true surface area on the 4-sphere S⁴.",
    analogy:
      "Imagine shining a cone of light down from the North Pole of a globe. Widening the cone covers more latitudes—and in five dimensions, surface area is packed so densely near the equator that polar cones start out surprisingly small.",
    watchFor:
      "The gold polar cap opens down the sphere from 30° to 100° and its full S⁴ percentage increases.",
    formula: "dσ₄ ∝ sin³(θ) dθ",
    keyChange: "Driving: Cap angle (30° → 100°)",
    evidenceIds: ["free-space-calibration"],
    focus: "geometry",
  }),
  chapter({
    id: "equator-heavy-sphere",
    title: "Why high-dimensional spheres crowd near the equator",
    section: "Act II · Slices, Shadows & High-Dimensional Geometry",
    spokenText:
      "Look closely at how the S four cap percentage behaves as we sweep the cap angle across the equator at ninety degrees. On an ordinary globe, latitude bands near the pole are pinched by sine theta. On a four-dimensional sphere in five-dimensional space, there are three perpendicular angular directions around the axis, so the surface area density is pinched by sine cubed theta! That cube power means the poles are remarkably thin and the vast majority of a five-dimensional sphere’s surface lives in a thick belt right around the equator.",
    caption:
      "Because 5D spherical surface area scales as sin³(θ), polar caps hold very little area while the equatorial belt holds most of the sphere.",
    analogy:
      "If an ordinary 3D orange has slightly smaller segments near the stem, a 5D orange packs almost all of its juiciest volume into a wide belt around its middle.",
    watchFor:
      "Passing through 90° crosses exactly 50% of S⁴, with the steepest percentage gains happening right across the equatorial belt.",
    formula: "Cap fraction(90°) = 50% of S⁴",
    keyChange: "Sweeping cap angle across the 90° equator",
    evidenceIds: ["free-space-calibration"],
    focus: "geometry",
  }),
  chapter({
    id: "fading-history",
    title: "Echoes in a stone hall: adding up a fading history",
    section: "Act II · Slices, Shadows & High-Dimensional Geometry",
    spokenText:
      "So far we have measured space; now let’s turn on time. At integration time zero, no history has been collected and the space–time integral is zero. As the integration time slider advances from zero to six, the instrument accumulates contributions across a growing window. Why doesn’t the total shoot off to infinity? Because each moment is weighted by exponential decay, e to the minus lambda t—like echoes in a stone cathedral that gradually fade after they are heard. Early moments add steep gains, while later moments add gentler increments until the total approaches a calm ceiling.",
    caption:
      "Longer integration time T adds more history; exponential decay e^(−λt) makes later contributions progressively smaller.",
    analogy:
      "Think of clapping steadily in a resonant stone cathedral: each fresh clap adds sound while earlier echoes fade exponentially, so the total sound in the hall rises from silence and levels off at a steady ceiling.",
    watchFor:
      "Integration time T and the space–time integral rise smoothly from zero while the 3D shell geometry stays fixed.",
    formula: "∫₀ᵀ e^(−λt) dt = (1 − e^(−λT)) / λ",
    keyChange: "Driving: Integration time T (0 → 6)",
    evidenceIds: ["free-space-calibration", "lean-bathtub-shell"],
    focus: "time",
  }),
  chapter({
    id: "decay-memory",
    title: "Fast echoes vs. long memory: tuning the decay rate λ",
    section: "Act II · Slices, Shadows & High-Dimensional Geometry",
    spokenText:
      "What controls how high that time ceiling climbs? The decay rate, lambda. Watch what happens when we hold the time window at five units and sweep lambda from high damping down to gentle damping. When lambda is large, memory is short—old contributions vanish almost immediately, keeping the accumulated space–time total small. As lambda drops toward zero, the system remembers much further back in time and the integral climbs dramatically. Notice too that the quadrature difference readout stays essentially zero, confirming that our analytic formula and independent numerical integration agree to machine precision.",
    caption:
      "A high decay rate λ damps history quickly to a low ceiling; a small λ lets contributions accumulate to a much larger total.",
    analogy:
      "A carpeted studio with acoustic foam (high λ) absorbs echoes instantly, whereas a vaulted marble hall (low λ) lets seconds of sound layer on top of one another.",
    watchFor:
      "As decay rate λ drops from 2.2 to 0.25 at fixed T = 5, the space–time integral surges upward while quadrature difference stays near 0.",
    formula: "lim_{T→∞} ∫₀ᵀ e^(−λt) dt = 1 / λ",
    keyChange: "Driving: Decay rate λ (2.2 → 0.25)",
    evidenceIds: ["free-space-calibration", "lean-bathtub-shell"],
    focus: "time",
  }),
  chapter({
    id: "optimal-budget",
    title: "The bathtub principle: spending a fixed selection budget",
    section: "Act III · The Bathtub Principle: Optimal Selection",
    spokenText:
      "Now let’s switch to Optimal Selection and ask a classic optimization question—what mathematicians call the bathtub principle, or Neyman–Pearson threshold selection. Suppose an off-center source creates a biharmonic score at every point in our five-dimensional shell, and you have a strict mass budget to spend—expanding here from eight percent of the shell up to forty percent. Where should that budget go to capture the largest possible total score? The instrument ranks all two thousand forty-eight weighted five-dimensional samples from highest score to lowest and fills the top ranks first, expanding the gold region down to an exact threshold.",
    caption:
      "To maximize the total score under a fixed mass budget, fill the highest-scoring 5D regions first down to a sharp threshold level.",
    analogy:
      "Imagine pouring a measured pitcher of gold water into an inverted basin shaped like the score landscape: the liquid naturally fills the deepest, highest-scoring pocket first down to a flat water line until the pitcher is empty.",
    watchFor:
      "The gold selected region grows smoothly from 8% to 40% of the 5D shell mass as the budget increases.",
    formula: "max ∫ g(x) Φ₅(x − x₀) dx  subject to  ∫ g(x) dx = M",
    keyChange: "Driving: Mass budget (8% → 40%)",
    evidenceIds: ["free-space-calibration", "lean-bathtub-shell"],
    focus: "selection",
  }),
  chapter({
    id: "moving-the-spotlight",
    title: "Shifting the off-center source along the vertical axis",
    section: "Act III · The Bathtub Principle: Optimal Selection",
    spokenText:
      "Why did the gold selection pool near the top pole of the sphere? Because the score is generated by a kernel source positioned along the vertical x three axis, marked on stage by the small wireframe diamond. Watch what happens as we hold the mass budget fixed at twenty-four percent and move that source from near the center out toward the upper boundary. When the source sits near the origin, every direction scores almost equally. As the spotlight shifts upward along x three, the points closest to the diamond score highest, pulling the gold selected zone into a concentrated cap around the source.",
    caption:
      "Moving the source offset along x₃ shifts where the biharmonic kernel peaks, pulling the fixed-budget gold selection toward the source.",
    analogy:
      "If a campfire sits in the middle of a circular tent, everyone warms equally; move the fire toward the north wall and the warmest seats cluster tightly around that side.",
    watchFor:
      "The wireframe source diamond moves upward along x₃ (0.2 → 2.1) and the gold threshold boundary shifts with it.",
    formula: "Φ₅(x − x₀) = 1 / (16π² |x − x₀|)",
    keyChange: "Driving: Source offset along x₃ (0.2 → 2.1)",
    evidenceIds: ["free-space-calibration", "lean-bathtub-shell"],
    focus: "selection",
  }),
  chapter({
    id: "bathtub-to-lean",
    title: "Seeing the 5D selection cloud and its Lean theorem connection",
    section: "Act III · The Bathtub Principle: Optimal Selection",
    spokenText:
      "Switch to the five-dimensional projection view inside Optimal Selection. Now you can see all two thousand forty-eight deterministic five-dimensional volume samples at once: gold dots are the high-scoring winners inside our budget, and cyan dots lie below the threshold water line. This discrete optimizer is an interactive cousin of Module 31, Theorem 70 in the inspected Lean bundle, which proves the five-dimensional biharmonic kernel cancellation and the continuous Neyman–Pearson bathtub bound under a formal dissipation budget.",
    caption:
      "In 5D projection view, gold dots show the winning samples across all five coordinates, illustrating the logic of Module 31 Theorem 70.",
    analogy:
      "Looking at the 3D slice shows who won on a single floor; switching to the 5D projection lights up every winning room across the entire five-dimensional building.",
    watchFor:
      "The view switches to the 5D projected sample cloud where gold selected dots cluster around the upper source.",
    formula: "g*(x) = 1 if score(x) > τ,  0 if score(x) < τ",
    keyChange: "Viewing full 5D optimal sample cloud",
    evidenceIds: ["lean-bathtub-shell", "free-space-calibration"],
    focus: "selection",
  }),
  chapter({
    id: "angular-modes",
    title: "Leaving the echo chamber: counting waves around the equator",
    section: "Act IV · Breaking Perfect Symmetry: 3D Ripples",
    spokenText:
      "Let’s return to the five-dimensional sphere and switch on the research layer. Up to now, our sphere had perfect circular symmetry around its vertical axis—like an echo chamber where every angle around the circle agrees identically. Now we paint a smooth angular harmonic, H sub m, around the x one–x two equator. The mode number m counts how many complete wave cycles wrap around the equator: cyan marks positive wave crests and lavender marks negative troughs. Watch as we step from mode one—a single lopsided wave—to mode four, and then to mode sixteen’s fine ripples. These colors illustrate mode geometry rather than measured fluid velocity.",
    caption:
      "Mode m counts how many wave oscillations wrap around the equator (1 → 4 → 16). Cyan and lavender mark opposite signs.",
    analogy:
      "Like ringing higher musical harmonics around the rim of a bronze bell: mode 1 is a single side-to-side lean, mode 4 is a four-leaf clover, and mode 16 is a finely fluted crown of alternating crests and troughs.",
    watchFor:
      "On the sphere surface, one broad wave divides into four petals (m = 4), and then into sixteen fine vertical bands (m = 16).",
    formula: "Hₘ(x) = ε Re[e^(iφ) ((x₁ + i x₂) / R)ᵐ]",
    keyChange: "Driving: Angular mode m (1 → 4 → 16)",
    evidenceIds: ["sphere-azimuthal-illustration"],
    focus: "research",
  }),
  chapter({
    id: "mode-harmonics-deep",
    title: "Calm along the axis, wildest at the equator",
    section: "Act IV · Breaking Perfect Symmetry: 3D Ripples",
    spokenText:
      "Tilt your gaze toward the top and bottom poles of the sphere as we step through intermediate wave modes. Notice that no matter how many waves wrap around the equator, the cyan and lavender bands always fade smoothly to neutral right at the vertical x three axis! Why? Because on the axis, x one and x two are zero, so a smooth harmonic polynomial cannot have a jagged corner there. In three-dimensional vortex physics, this mirrors a fundamental geometric law: higher azimuthal modes vanish more and more steeply at the symmetry axis and concentrate their action out on the ring’s perimeter.",
    caption:
      "Because Hₘ scales with ((x₁ + i x₂)/R)ᵐ, every angular mode vanishes smoothly at the vertical x₃ axis and peaks along the equator.",
    analogy:
      "On a spinning carousel, the center pole barely moves while the outer horses travel fastest—and the higher the mode number m, the more tightly the wave pattern hugs the outer equator.",
    watchFor:
      "As the camera orbits across modes m = 2, 6, and 12, the poles remain calm and neutral while the equatorial bands sharpen.",
    formula: "|Hₘ(x)| ≤ ε (√(x₁² + x₂²) / R)ᵐ",
    keyChange: "Comparing equatorial vs. polar wave geometry (m = 2 → 6 → 12)",
    evidenceIds: ["sphere-azimuthal-illustration"],
    focus: "research",
  }),
  chapter({
    id: "phase-and-intensity",
    title: "Turning the wave pattern, then softening its contrast",
    section: "Act IV · Breaking Perfect Symmetry: 3D Ripples",
    spokenText:
      "Two independent controls let you manipulate any angular wave without disturbing the underlying sphere. First, watch the phase angle phi sweep through a full three-hundred-sixty-degree turn: the four cyan and lavender bands glide around the equator like a rotating lighthouse beam. Next, watch the pattern intensity epsilon step down from zero point eight to zero point one-eight: the color contrast softens while the sphere’s surface, the gold cap, and the five-dimensional shell integral remain completely untouched. Separating color intensity from surface displacement keeps our coordinate benchmark exact.",
    caption:
      "Phase φ rotates the wave pattern around the axis; intensity ε changes its color contrast without moving the sphere’s surface.",
    analogy:
      "Turning a painted glass lampshade rotates the colored beams around the room (phase), and dimming the bulb softens their contrast (intensity), while the glass sphere itself never changes size.",
    watchFor:
      "The four wave bands rotate a full 360° turn first, then fade gently in contrast on a completely fixed sphere.",
    formula: "H₄(θ) = ε cos(4θ + φ) on the slice equator",
    keyChange: "Driving: Phase φ (0° → 360°), then Intensity ε (0.80 → 0.18)",
    evidenceIds: ["sphere-azimuthal-illustration"],
    focus: "research",
  }),
  chapter({
    id: "hidden-attenuation",
    title: "Why moving into the hidden dimension fades the waves",
    section: "Act IV · Breaking Perfect Symmetry: 3D Ripples",
    spokenText:
      "What happens to our angular wave pattern when we slide into the fourth dimension, x four? Because the wave formula divides by the full five-dimensional radius R, its peak strength on any slice is proportional to rho over R raised to the m-th power—where rho is the visible slice’s outer radius. As x four moves outward from zero to one point eight, the visible equator shrinks and the four-wave pattern weakens rapidly. The equator graph uses a fixed vertical scale of plus-or-minus zero point eight so that geometric weakening stays clearly visible. It shows five-dimensional geometry, not a fluid losing energy over time.",
    caption:
      "As a hidden slice shrinks to radius ρ = √(R² − x₄² − x₅²), the angular wave amplitude attenuates by the factor (ρ/R)ᵐ.",
    analogy:
      "Waves on a spinning wheel are tallest out at the wide rim; as you inspect cross-sections closer to the hub, the circle is narrower and the wave height tapers off as a power of the radius.",
    watchFor:
      "As x₄ moves from 0 to 1.8, the visible sphere shrinks and the cyan-lavender color contrast fades in lockstep.",
    formula: "Slice peak = ε (ρ / R)ᵐ,  ρ = √(R² − x₄² − x₅²)",
    keyChange: "Driving: 4th coordinate x₄ (0 → 1.8) with m = 4 active",
    evidenceIds: ["sphere-azimuthal-illustration"],
    focus: "hidden",
  }),
  chapter({
    id: "high-mode-attenuation",
    title: "The rim vs. the hub: why high harmonics vanish fastest in deep slices",
    section: "Act IV · Breaking Perfect Symmetry: 3D Ripples",
    spokenText:
      "Let’s hold our slice deep inside the fourth dimension, where the visible radius rho is about three-quarters of the full five-dimensional radius R, and compare a broad single wave with a fine eight-wave ripple. At mode one, three-quarters to the first power is still seventy-five percent of full strength—clearly visible on the sphere. Now watch as we step up to mode eight: three-quarters multiplied by itself eight times drops to just ten percent! Fine angular ripples live almost entirely near the full five-dimensional equator and fade out immediately in deeper hidden slices.",
    caption:
      "In a deep hidden slice (ρ < R), raising (ρ/R) to a higher power m makes fine ripples fade dramatically faster than broad waves.",
    analogy:
      "Multiplying 0.75 by itself once leaves 75¢ on the dollar, but compounding a 25% discount eight times in a row reduces the price to just 10¢.",
    watchFor:
      "At fixed hidden depth x₄ = 1.32, stepping mode m from 1 to 4 to 8 causes the wave colors on the slice to fade toward neutral.",
    formula: "(ρ / R)⁸ ≪ (ρ / R)¹  whenever  0 < ρ < R",
    keyChange: "Comparing mode m = 1 → 4 → 8 at deep slice x₄ = 1.32",
    evidenceIds: ["sphere-azimuthal-illustration"],
    focus: "research",
  }),
  chapter({
    id: "track-one-overview",
    title: "Two tracks, one standard: paper proofs and real receipts",
    section: "Act V · The Five Analytical Frontier Questions",
    spokenText:
      "Now we arrive at the researcher’s five analytical frontier results, where diagrams appear right alongside the sphere. The guiding question behind all five is simple: when intense vortex rings collide, what genuinely keeps the flow controlled—and which clever mathematical shortcuts secretly fail? To answer honestly, every result separates three things: what the mathematical rule says on paper, why it mirrors a clear human analogy, and what exact proof source or simulation receipt is required to audit it.",
    caption:
      "The five frontier results pair fluid-dynamics theory with everyday human analogies and explicit evidence checklists.",
    analogy:
      "A trustworthy investigation requires both a logical blueprint on paper and an unedited box of receipts that anyone can audit line by line.",
    watchFor:
      "The research concept diagram appears beside the sphere, connecting the geometric view to Track 1’s analytical frontier.",
    formula: "Prove on paper · Audit on checkpoints · Test in 3D",
    keyChange: "Opening Track 1 analytical frontier diagrams",
    evidenceIds: ["lean-radial-thresholds", "frontier-radial-weight"],
    focus: "research",
  }),
  chapter({
    id: "radial-limit",
    title: "Result 01 · A ceiling for a radial-weighting proof method",
    section: "Act V · The Five Analytical Frontier Questions",
    spokenText:
      "Our first frontier question examines radial weighting lenses. A radial weight gives distances near the axis more emphasis than distances further out. Earlier, Module 30 Theorem 64 proved in Lean that explicit power-law radial profiles hit an exact threshold at two. The researcher’s universal radial-limit claim goes further: across the entire infinite class of admissible smooth radial weights, this weighting method cannot push its threshold beyond two. In human terms, you cannot fix a structural limit just by changing your magnifying lens or spinning the framing. And scientifically, that ceiling of two limits the proof method, not every fluid’s physical speed.",
    caption:
      "No matter which smooth radial weighting lens you choose in the stated class, the method’s threshold hits a hard ceiling at 2.",
    analogy:
      "Spinning the camera angle or looking through a different magnifying lens cannot change what the underlying structure can support.",
    watchFor:
      "The radial-limit diagram plots three different weighting lenses wₐ(r) beside the fixed method threshold of 2.",
    formula: "sup Peᵣ⁺ = 2",
    keyChange: "Inspecting Result 01 · Universal radial-weight barrier",
    evidenceIds: ["lean-radial-thresholds", "frontier-radial-weight"],
    focus: "research",
  }),
  chapter({
    id: "energy-weight",
    title: "Result 02 · Choose an arch-shaped weight that absorbs spin energy",
    section: "Act V · The Five Analytical Frontier Questions",
    spokenText:
      "Our second frontier question asks how to track a fluid’s energy when strong swirl is riding along with the flow like dye in a river. If you weight swirl carelessly, the fluid’s own motion creates a bad amplification term in your energy balance. The reported criterion shows that the reciprocal of the swirl weight—one over F of Gamma—should be concave, bending downward like a stone arch. Under the governing equation and boundary assumptions, that arch shape lets the chaotic pushing term cancel cleanly. In human terms, you don’t calm a high-energy room by banning charisma; you build an arch-shaped container whose rules absorb sudden spikes.",
    caption:
      "When the reciprocal weight 1/F(Γ) bends like a concave arch, the dangerous swirl-stretching term cancels under the theorem’s hypotheses.",
    analogy:
      "You don’t make a high-energy room safe by demanding everyone stop having intensity; you shape the written container like an arch that absorbs spikes and guides momentum back to balance.",
    watchFor:
      "The gold arch g(Γ) = 1/F(Γ) = 1 − 0.6Γ² curves above its dashed endpoint chord across the swirl domain.",
    formula: "Γ ↦ 1 / F(Γ) is concave  (F·F″ ≥ 2(F′)²)",
    keyChange: "Inspecting Result 02 · Reciprocal-concavity energy criterion",
    evidenceIds: ["lean-swirl-coercivity", "frontier-reciprocal-concavity"],
    focus: "research",
  }),
  chapter({
    id: "amplitude-cutoff",
    title: "Result 03 · Why inspecting only the tallest peaks can fail",
    section: "Act V · The Five Analytical Frontier Questions",
    spokenText:
      "The third frontier question tests a famous shortcut called amplitude truncation: slice off a spatial field below a high threshold k and inspect only the mountain peaks above the line. The researcher reports a concrete finite-energy counterexample—with radius exponent c sub R between two-fifths and one-half—where pure inward flow defeats that specific closure argument, because the quieter values below the cutoff carry the inward transport feeding the peak. Here, truncation cuts spatial field amplitude, while our human analogy compares it to chopping off years of history and staring only at one loud text message above a threshold.",
    caption:
      "Slicing off field values below an amplitude cutoff k can discard the inward flow that feeds the peaks. (Cutoff is in amplitude, not time.)",
    analogy:
      "If you slice off years of context and stare only at the one moment a conversation crossed a loud threshold, you miss the real inward current that fed into it.",
    watchFor:
      "The side-by-side spatial profiles compare the complete field q(s) with its truncated peaks (q − k)₊ above the dashed cutoff line.",
    formula: "q ↦ (q − k)₊ ,  obstruction in c_R ∈ [2/5, 1/2)",
    keyChange: "Inspecting Result 03 · Amplitude-truncation counterexample",
    evidenceIds: ["frontier-truncation"],
    focus: "research",
  }),
  chapter({
    id: "outflow-cones",
    title: "Result 04 · Measure the actual pushback: two constants, two meanings",
    section: "Act V · The Five Analytical Frontier Questions",
    spokenText:
      "Fourth is measuring the actual geometric pushback across space. Because every spinning part of a fluid pushes and pulls on motion elsewhere by the Biot–Savart law, the outflow-cone analysis asks which five-dimensional arrangements push outward and by how much. The narrative reports two explicit constants: twelve root five over one-twenty-five, about zero point two-one-five, and two-fifty-six over three-forty-three root seven, about zero point two-eight-two. Notice that the flat-sheet number is larger than the upper-bound number! They belong to two differently normalized geometric quantities, which is why our display keeps their cards and definitions separate.",
    caption:
      "Two exact 5D Biot–Savart constants belong to two differently normalized quantities (≈ 0.214663 and ≈ 0.282096) and must travel with their definitions.",
    analogy:
      "Don’t rely on stage optimism that a room will naturally push itself out of trouble—measure both the ceiling on informal goodwill and the guaranteed floor of a flat, written structure, keeping each metric in its own units.",
    watchFor:
      "The gold upper-bound card (12√5/125) and cyan flat-sheet card (256/(343√7)) are displayed as distinct, separately normalized quantities.",
    formula: "12√5 / 125 ≈ 0.214663  ;  256 / (343√7) ≈ 0.282096",
    keyChange: "Inspecting Result 04 · 5D Biot–Savart outflow-cone constants",
    evidenceIds: ["frontier-outflow-cones"],
    focus: "research",
  }),
  chapter({
    id: "pressure-ledger",
    title: "Result 05 · Audit the conservation ledger against the receipts",
    section: "Act V · The Five Analytical Frontier Questions",
    spokenText:
      "Fifth is the axial pressure ledger: an exact accounting check along the centerline that compares the terms of a conservation identity against saved high-energy simulation values across Reynolds numbers from twenty-one thousand six hundred fifty-one to eighty-six thousand six hundred two. In rigorous computational science, a paper identity, a saved simulation checkpoint, and a small numerical residual are three separate pieces of evidence. Our ledger table and the Compare Data panel are built so imported measurements can be audited directly alongside their provenance.",
    caption:
      "A mathematical identity on paper, a saved simulation checkpoint, and its measured residual error are three distinct evidence records.",
    analogy:
      "Principles recited in a calm studio mean little until you run the full double-entry accounting ledger against raw receipts under fourfold heat and verify that the columns still balance.",
    watchFor:
      "The pressure-head audit ledger lists the three required artifacts: exact identity, checkpoint fields, and residual error bounds.",
    formula: "Audit range: ReΓ = 21,651 → 86,602",
    keyChange: "Inspecting Result 05 · Axial pressure-head audit ledger",
    evidenceIds: ["frontier-pressure-ledger", "ring-cluster-dns"],
    focus: "research",
  }),
  chapter({
    id: "track-two-3d-bridge",
    title: "Track 02 · What happens when full 3D reality enters the room",
    section: "Act V · The Five Analytical Frontier Questions",
    spokenText:
      "Now put the five paper results side by side with Track Two: letting real three-dimensional ripples enter the room. An idealized axisymmetric calculation forces every angle around the ring to move in lockstep, like a closed echo chamber. When we allow non-axisymmetric modes from m equals one up to sixty-four and beyond, thin sheets that look ominous inside a symmetric bubble are tested against sideways waves from every angle. In our browser instrument, the sphere colors show the pure geometry of these angular harmonics, while full three-dimensional fluid evolution remains a separate observational input.",
    caption:
      "Track 2 breaks circular symmetry, testing whether thin axisymmetric sheets survive sideways 3D ripples or break up under real 3D geometry.",
    analogy:
      "A closed story only feels invincible inside an echo chamber where no one breaks rank; open the doors to questions from every angle in 3D and you discover whether the structure truly holds.",
    watchFor:
      "The sphere returns to live 3D mode waves, stepping across m = 3, 6, and 12 as the camera orbits.",
    formula: "Azimuthal harmonics m = 1 → 64+ vs. axisymmetric m = 0",
    keyChange: "Stepping azimuthal ripples m = 3 → 6 → 12",
    evidenceIds: ["sphere-azimuthal-illustration"],
    focus: "research",
  }),
  chapter({
    id: "re86k-broadband-regime-split",
    title: "Result 06 · The ReΓ = 86,603 broadband 3D regime split & inverse cascade",
    section: "Act V · The Five Analytical Frontier Questions",
    spokenText:
      "Now watch the sphere lock onto mode m equals six as we unveil Track One’s completed pure-physical-viscosity three-dimensional reconnection scaling campaign at circulation Reynolds number eighty-six thousand six hundred three, with viscosity two point five times ten to the minus six. At this full Reynolds heat, the flow splits sharply into competing regimes. The perfectly axisymmetric core quenches even deeper, dropping eighty-eight point seven percent, and an isolated single-sector high-mode ripple at m zero equals forty-eight still quenches viscously by sixteen point four percent. By contrast, a broadband m zero equals six perturbation amplifies Act One by sixty-seven point seven percent above fine two-D—reaching eight point four-one times stretching with azimuthal focusing three point one-four—and ignites a secondary low-mode inverse cascade that packs seventy-three point nine percent of three-D energy into modes twenty-four and below, led by mode six at thirty-two percent, sustaining a one-hundred-point-eight-times three-D dissipation plateau.",
    caption:
      "At ReΓ = 86,603 (ν = 2.5×10⁻⁶), axisymmetric (−88.7%) and single-sector m₀ = 48 (−16.4%) quench, while broadband m₀ = 6 amplifies +67.7% and sustains a 100.8× 3D dissipation plateau.",
    analogy:
      "A single isolated high-frequency critique (m₀ = 48) is damped by friction, and a sealed symmetric echo chamber (m = 0) collapses inward (−88.7%). Only a broadband chorus of angles (m₀ = 6) organizes into large-scale waves that continuously vent energy instead of stalling.",
    watchFor:
      "The sphere locks onto the dominant m = 6 harmonic while the Result 06 regime-split chart compares all three regimes and the 100.8× dissipation plateau.",
    formula: "+67.7% Act I · 8.41× stretch · m = 6 (32.0%) · 100.8× plateau",
    keyChange: "Locking sphere to dominant mode m = 6 · ReΓ = 86,603 split",
    evidenceIds: ["dns-re86k-broadband-3d", "sphere-azimuthal-illustration"],
    focus: "research",
  }),
  chapter({
    id: "capacity-bound",
    title: "The speed-and-pinch budget: reading 2p + c_R ≤ 1 with its assumptions",
    section: "Act VI · The Wider Formal & Diagnostic Models",
    spokenText:
      "Now let’s step into the wider formal models, starting with the Capacity Bound from Module 31, Theorem 71—whose Lean 4 source and verification receipt are directly attached. What do p and c sub R mean in plain English? Both are power-law scaling exponents, not probabilities. The exponent p measures how fast radial Péclet intensity grows as time approaches a target, while lowercase c sub R measures how fast the ring’s radius pinches down. Because intensity growth taxes logarithmic annulus capacity twice as heavily as radius shrinkage, Theorem 71 proves that under its explicit growth, logarithmic aspect-factor, and uniform capacity-integral assumptions, twice p plus c sub R cannot exceed one.",
    caption:
      "In Theorem 71, p is a radial intensity growth exponent and c_R is a radius-shrinking exponent. Under the theorem’s capacity hypotheses, 2p + c_R ≤ 1.",
    analogy:
      "Think of a strict household budget where speed (p) costs $2 per unit and pinching the ring tighter (c_R) costs $1 per unit—and your total spending (2p + c_R) is capped at $1.00.",
    watchFor:
      "The Capacity Bound view displays the target relation 2p + c_R ≤ 1 and links directly to the inspected Module 31 Lean declaration.",
    formula: "2p + c_R ≤ 1  (Peᵣ(τ) ≥ c_P τ^(−p),  R(τ) ≤ c_r τ^(c_R))",
    keyChange: "Switching to Capacity Bound · Module 31 Theorem 71",
    evidenceIds: ["lean-capacity"],
    focus: "sources",
  }),
  chapter({
    id: "ring-scaling",
    title: "The fourth-power cliff: doubling the input multiplies shedding by sixteen",
    section: "Act VI · The Wider Formal & Diagnostic Models",
    spokenText:
      "Next, visit the Ring Shedding scenario to experience what a fourth-power scaling law feels like. Watch the circulation Reynolds number slider double from ten to twenty. In everyday linear relationships, doubling an input doubles the output. Under the researcher’s reported fourth-power shedding prediction, doubling the circulation Reynolds number multiplies the predicted radial Péclet threshold by two to the fourth power—a factor of sixteen! The glowing torus on stage is a geometric schematic, and linking this reported Re Gamma to the fourth curve with Module 31 Theorem 72’s proven single-ring attractor requires checking their circulation normalization separately.",
    caption:
      "Under a fourth-power law (Peᵣ* ∝ ReΓ⁴), doubling the circulation Reynolds number from 10 to 20 multiplies the prediction sixteenfold.",
    analogy:
      "If walking twice as fast doubled your effort, a fourth-power law is like aerodynamic storm force where doubling the wind speed multiplies the load on a tower by sixteen.",
    watchFor:
      "As Circulation Reynolds number doubles from 10 to 20, the predicted Peᵣ* readout leaps sixteenfold from 77.4 to 1,238.4.",
    formula: "Peᵣ* ≈ 0.00774 ReΓ⁴",
    keyChange: "Driving: Circulation Reynolds no. ReΓ (10 → 20)",
    evidenceIds: ["lean-ring-attractor", "h3-reported-frontier"],
    focus: "diagnostics",
  }),
  chapter({
    id: "ring-core-geometry",
    title: "Slender filaments vs. thick rings: core aspect ratio and AMR grids",
    section: "Act VI · The Wider Formal & Diagnostic Models",
    spokenText:
      "Stay in the Ring Shedding view and watch the core-to-ring aspect ratio slider slim the torus down from a thick doughnut into a slender vortex filament. When two rings collide at high circulation Reynolds numbers—such as the researcher’s planned forty-three thousand and eighty-six thousand multi-ring targets—the spinning core stretches and thins dramatically relative to the ring’s outer radius. Resolving a razor-thin core inside a large tank is why high-Reynolds simulations require nested adaptive mesh refinement, or AMR. On stage, this slider changes the illustrative ring geometry to show that scale gap.",
    caption:
      "Slimming the core-to-ring ratio ρ/R illustrates why high-Re vortex rings need nested adaptive mesh refinement (AMR) zooms.",
    analogy:
      "Photographing a bicycle tire from across a stadium requires both a wide-angle lens for the whole field and a microscope zoom focused right on the thin rubber tube.",
    watchFor:
      "The 3D torus cross-section slims from a thick ring (0.36) to a slender filament (0.10) while the camera orbits the gold core cut.",
    formula: "Aspect ratio = ρ_core / R_ring",
    keyChange: "Driving: Core / ring radius ratio (0.36 → 0.10)",
    evidenceIds: ["lean-ring-attractor", "multi-ring-amr-targets"],
    focus: "diagnostics",
  }),
  chapter({
    id: "wall-scales",
    title: "Gears that scale at different speeds: wall bleed and turnover",
    section: "Act VI · The Wider Formal & Diagnostic Models",
    spokenText:
      "Now switch to Wall and Turnover, which illustrates the relative scaling laws proven in Module 31, Theorem 74’s Burgers-wall model. Think of this view as comparing two mechanical gears that respond at very different speeds. First, watch the circulation Reynolds number quadruple from ten to forty: because bleed onset follows a square-root law, quadrupling the Reynolds number smoothly doubles the relative bleed scale to two times the reference case. Second, watch the viscosity nu drop fourfold from zero point zero-one to zero point zero-zero-two-five while beta-star stays fixed at two: the relative turnover radius tightens in response. These readouts compare scale ratios across regimes, rather than replaying a time movie of a boundary layer.",
    caption:
      "Quadrupling ReΓ doubles the relative bleed-onset scale (√ReΓ), while lowering viscosity ν shrinks the relative turnover radius.",
    analogy:
      "Like two gears on the same dashboard: one dial moves gently with the square root of speed, while the second dial tightens directly as fluid friction (viscosity) drops.",
    watchFor:
      "First, ReΓ quadruples (10 → 40) and relative bleed scale doubles to 2×; then viscosity ν drops fourfold and the turnover ratio shrinks.",
    formula: "Bleed ∝ √(ReΓ / ReΓ,ref)  ;  r_turn ∝ (ν / ν_ref)^(2 / β*)",
    keyChange: "Driving: ReΓ (10 → 40), then Viscosity ν (0.01 → 0.0025)",
    evidenceIds: ["lean-wall-bleed", "h3-reported-frontier"],
    focus: "diagnostics",
  }),
  chapter({
    id: "wall-beta-exponent",
    title: "How the coupling exponent β* shapes viscosity sensitivity",
    section: "Act VI · The Wider Formal & Diagnostic Models",
    spokenText:
      "In the same Wall and Turnover view, why is there a fixed exponent slider called beta-star? In Module 31 Theorem 74’s Stage II turnover model, beta-star is determined by how strongly radial compression couples to the wall layer, and the turnover radius scales as viscosity raised to the power two over beta-star. Watch what happens at low viscosity as we sweep beta-star from one up to three point five. When beta-star is small, the exponent two over beta-star is large, so dropping viscosity pinches the turnover scale down aggressively; when beta-star is larger, the turnover scale changes much more gently.",
    caption:
      "Because turnover radius scales as (ν / 0.01)^(2 / β*), a smaller exponent β* makes the turnover scale much more sensitive to viscosity drops.",
    analogy:
      "Think of β* as the gear ratio on a microscope focus knob: a low β* makes a small change in viscosity zoom into a tiny scale, while a higher β* makes the adjustment gentler.",
    watchFor:
      "At fixed low viscosity ν = 0.0025, sweeping β* from 1.0 to 3.5 raises the relative turnover radius readout from 0.0625× to 0.453×.",
    formula: "Turnover ratio = (ν / 0.01)^(2 / β*),  β* = 2(c_γ − 1)",
    keyChange: "Driving: Fixed exponent β* (1.0 → 3.5) at low viscosity",
    evidenceIds: ["lean-wall-bleed"],
    focus: "diagnostics",
  }),
  chapter({
    id: "one-sided-outflow",
    title: "The one-way check valve: keep the sign of radial motion",
    section: "Act VI · The Wider Formal & Diagnostic Models",
    spokenText:
      "Our final diagnostic view, One-Sided Outflow, brings Module 31, Theorem 75 to life. In this log-weighted radial closure estimate, the direction of motion makes all the difference. Inward radial velocity—where fluid moves toward the center axis and u sub r is negative—has a stabilizing sign in the theorem’s identity, so it contributes flat zero to the outflow diagnostic. Watch as the signed radial velocity crosses zero and turns positive, pushing outward: now the cylinder rises and crosses the gold boundary ring at two. Notice that equality at two does not satisfy a strictly-below-two condition, and a full fluid theorem requires this bound across its stated domain, not just at one sampled point.",
    caption:
      "Only outward radial velocity uᵣ⁺ = max(uᵣ, 0) strains this diagnostic; inward motion reads 0, and 2 is the strict upper boundary.",
    analogy:
      "Think of a one-way pressure relief valve on a boiler: inward suction leaves the gauge resting peacefully at zero, and only outward pressure pushes the needle toward the red line at 2.",
    watchFor:
      "The diagnostic cylinder stays at 0 while uᵣ is negative (inward), then rises past the gold q = 2 ring and turns coral as outward velocity grows.",
    formula: "P_out = r max(uᵣ, 0) / ν < 2",
    keyChange: "Driving: Signed radial velocity uᵣ (−0.015 → +0.030)",
    evidenceIds: ["lean-one-sided-outflow"],
    focus: "diagnostics",
  }),
  chapter({
    id: "outflow-viscosity-leverage",
    title: "Distance vs. viscosity: the three-way tug-of-war in r uᵣ⁺ / ν",
    section: "Act VI · The Wider Formal & Diagnostic Models",
    spokenText:
      "Look at the three ingredients inside the one-sided outflow formula: radius r times positive outward velocity u sub r plus, all divided by viscosity nu. It is a three-way physical tug-of-war. Even if the outward velocity stays completely constant, moving further out in radius r gives that outward push more leverage, while lowering viscosity nu removes the fluid’s natural frictional cushion. Watch as we hold outward velocity steady and sweep radius and viscosity so the cylinder climbs right up to the gold boundary ring at q equals two—showing why high-Reynolds outer collars are the hardest regions to close.",
    caption:
      "At fixed outward velocity, larger radius r increases outward leverage and smaller viscosity ν reduces frictional damping, driving r uᵣ⁺ / ν upward.",
    analogy:
      "Pushing on a door near the outer handle (large r) with oiled hinges (low viscosity ν) swings it open far more easily than pushing near the hinge on a stiff door.",
    watchFor:
      "With outward velocity fixed, increasing radius r lowers the margin to 2 until the cylinder crosses the gold threshold plane.",
    formula: "Margin to threshold = 2 − (r uᵣ⁺ / ν)",
    keyChange: "Driving: Radius r (0.55 → 1.65) against viscosity ν",
    evidenceIds: ["lean-one-sided-outflow"],
    focus: "diagnostics",
  }),
  chapter({
    id: "reading-the-sources",
    title: "How to read the three levels of evidence in this instrument",
    section: "Act VII · The Evidence Ledger & Your Turn",
    spokenText:
      "As we return to the main five-dimensional sphere, notice how every chapter has a Math and Evidence button. Opening it shows you which distinct level of evidence backs each visual: first, machine-checked Lean 4.35.0 source declarations and their published PASS receipt—now spanning Modules thirty, thirty-one, thirty-two, and thirty-three across thirty-four Navier–Stokes modules and three hundred thirty-nine audited declarations; second, live analytical calibrations computed directly in your browser, like our five-dimensional integrals and smooth harmonic modes; and third, Track One’s completed eighty-six-thousand-six-hundred-three broadband three-D scaling summary alongside pending downloadable checkpoint files.",
    caption:
      "Every claim carries an explicit badge: machine-checked Lean 4.35.0 source & receipt (Modules 30–33), live browser calibration, or observational DNS summary.",
    analogy:
      "Like a well-curated museum exhibit that clearly labels which artifacts are carbon-dated originals under glass, which are working scale models you can turn by hand, and which are field measurements from the lab.",
    watchFor:
      "The stage returns to the five-dimensional sphere with the research harmonic layer glowing smoothly.",
    formula: "34 Lean modules · 339 audited declarations · PASS on Lean 4.35.0",
    keyChange: "Reviewing proof receipts & provenance categories",
    evidenceIds: ["lean-module-33-audit", "lean-bathtub-shell", "lean-capacity"],
    focus: "sources",
  }),
  chapter({
    id: "module-33-verified-ledger",
    title: "Module 32 & Module 33: 34 modules, 339 declarations, zero warnings",
    section: "Act VII · The Evidence Ledger & Your Turn",
    spokenText:
      "Let’s pause for one milestone on the formal verification ledger. All five analytical barriers from Act Five—the universal radial-weight ceiling, reciprocal concavity, the pure-inflow truncation counterexample, the five-dimensional Biot–Savart outflow cones, and the axial pressure-head scaling gap—are now formally proved in Module thirty-two as Theorems seventy-six through eighty. And Module thirty-three extends the authoritative Lean 4.35.0 Navier–Stokes audit to thirty-four modules, three hundred thirty-nine audited declarations, and sixty-one thousand nine hundred twenty canonical lines of code—part of eighty-seven canonical modules and one thousand six hundred sixty audited declarations sitewide—with zero errors, zero warnings, and standard axioms only.",
    caption:
      "Module 32 (Theorems 76–80) & Module 33 bring the Navier–Stokes Lean 4.35.0 audit to 34 modules / 339 declarations (61,920 canonical LOC; 1,660 declarations sitewide).",
    analogy:
      "Every steel beam in the bridge—from the five-dimensional foundation to the newest broadband reconnection barriers—has passed an automated mathematical inspector with zero unverified welds.",
    watchFor:
      "Open Math & Evidence to inspect the linked Module 30–32 Lean declarations and the Module 33 verification summary.",
    formula: "34 NS modules · 339 decls · 61,920 LOC · 1,660 sitewide decls",
    keyChange: "Inspecting Module 32 & Module 33 Lean 4.35.0 ledger",
    evidenceIds: ["lean-module-33-audit", "frontier-radial-weight", "dns-re86k-broadband-3d"],
    focus: "sources",
  }),
  chapter({
    id: "global-section-audit-errata",
    title: "Result 07 · The Forensic Global Section Audit: catching hidden frames",
    section: "Act VII · The Evidence Ledger & Your Turn",
    spokenText:
      "Honest science does not stop when a proof passes or a simulation finishes—it audits its own coordinates. A forensic Global Section Evaluation checked all forty-nine Lean theorems in Modules twenty-six through thirty-three against Module twenty-five’s Zero-Global-Section standard. Every theorem is logically valid under its formal hypotheses, yet only six earned a clean green rating, while twenty-four amber and nineteen red theorems smuggled in hidden global frames, Serrin local harmonic pressure gaps, or punctured polar coordinates. Even more strikingly, zero out of twenty-two high-Reynolds three-D runs allowed the smooth axis-crossing mode m equals one—shown here on the sphere—or broke rigid z-symmetry, meaning the m equals six cascade hit an artificial centrifugal wall while dead-reservoir energy normalization masked a five-million-fold scale gap. That audit defines our next step: chart-safe Module thirty-four and an unconstrained m equals one three-D run.",
    caption:
      "Forensic audit of Modules 26–33 & DNS: 6 GREEN, 24 AMBER, 19 RED; 0 / 22 high-ReΓ runs allowed m = ±1 or sym_z = False; E₀ normalization masked a 4.98×10⁶× scale gap.",
    analogy:
      "Checking a compass needle does not prove a ship is safe if you nailed the compass housing to the deck—and averaging a tiny cockpit fire over the temperature of the whole ocean makes the thermometer read zero.",
    watchFor:
      "The sphere switches to the excluded axis-crossing mode m = 1 while the Result 07 Global Section Audit scorecard lists the exact findings and remediation plan.",
    formula: "6 GREEN · 24 AMBER · 19 RED · 0/22 m = ±1 · 4.98×10⁶× E₀ gap",
    keyChange: "Switching sphere to excluded mode m = 1 · Global Section Audit",
    evidenceIds: ["global-section-audit-26-33", "dns-re86k-broadband-3d", "lean-module-33-audit"],
    focus: "research",
  }),
  chapter({
    id: "data-and-reproducibility",
    title: "Comparing observations and exporting a reproducible experiment",
    section: "Act VII · The Evidence Ledger & Your Turn",
    spokenText:
      "Two final tools in the top bar complete the scientific workflow. Clicking Compare Data lets you load the illustrative JSON format fixture or paste your own observational runs to plot measured points directly against the theoretical scaling curves—without ever overwriting the underlying mathematical evaluator. And clicking Export packages your exact slider settings, five-dimensional samples, research layer state, and provenance records into a single JSON file that anyone can reload to reproduce your calculation down to the last decimal.",
    caption:
      "Compare Data overlays observational tables without replacing the evaluator; Export saves a complete, reproducible JSON experiment receipt.",
    analogy:
      "Like saving both the musical score and the exact synthesizer knob settings so another studio can replay and verify the exact same sound.",
    watchFor:
      "The sphere cap and hidden slice sweep gently back to their balanced starting coordinates.",
    formula: "Reproducible JSON schema v1 · Full 5D sample & parameter state",
    keyChange: "Restoring balanced 5D calibration state",
    evidenceIds: ["free-space-calibration", "ring-cluster-dns"],
    focus: "sources",
  }),
  chapter({
    id: "evidence-and-explore",
    title: "Follow a claim, then try it yourself",
    section: "Act VII · The Evidence Ledger & Your Turn",
    spokenText:
      "You have now traveled through the entire Interfractal instrument: from the five-dimensional window and hidden slices, through the four-sphere gold cap, exponential time memory, and bathtub optimal selection, to three-dimensional azimuthal waves, the five frontier questions, and the wider formal scaling bounds. Pause or close the tour at any time—or simply touch any slider on the left or right rails to take immediate control of the current frame. Move a hidden coordinate, change a wave harmonic, open the Lean sources, and watch what actually changes.",
    caption:
      "Touch any slider or drag the 3D sphere at any moment to take over the controls, or close the tour to restore your original settings.",
    analogy:
      "The guided flight is complete and the cockpit controls are yours—every dial on the left and right rails is live and wired directly to the five-dimensional engine.",
    watchFor:
      "The tour rests on the original five-dimensional sphere, ready for your own exploration.",
    formula: "Prove on paper · Audit the receipts · Explore in 5D & 3D",
    keyChange: "Ready for interactive exploration",
    evidenceIds: ["lean-bathtub-shell", "lean-capacity", "sphere-azimuthal-illustration"],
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
    scenario: "shell",
    shell: { ...DEFAULT_SHELL },
    selection: { ...DEFAULT_SELECTION },
    view: { ...DEFAULT_VIEW },
    research: {
      ...DEFAULT_SPHERE_RESEARCH_STATE,
      enabled: false,
      parameters: { ...DEFAULT_SPHERE_RESEARCH_STATE.parameters },
    },
    localChart: { ...DEFAULT_LOCAL_CHART },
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
      frame.localChart = {
        ...DEFAULT_LOCAL_CHART,
        colorMode: "invariants",
        serrinGauge: 0,
        axisCrossingShift: 0.45,
        boundaryFluxInflow: 6.5,
        showNeighbors: true,
      };
      frame.cameraAzimuth = mix(0, 0.75, t);
      break;
    case "serrin-pharm-gauge":
      frame.scenario = "local-chart";
      frame.localChart = {
        ...DEFAULT_LOCAL_CHART,
        colorMode: "serrin-gauge",
        serrinGauge: mix(-2.2, 2.2, t),
        axisCrossingShift: 0.25,
        boundaryFluxInflow: 1.0,
        showNeighbors: false,
      };
      frame.cameraAzimuth = mix(0.1, 0.35, t);
      break;
    case "local-flux-vs-global-energy":
      frame.scenario = "local-chart";
      frame.localChart = {
        ...DEFAULT_LOCAL_CHART,
        colorMode: "invariants",
        serrinGauge: 0.3,
        axisCrossingShift: 0.4,
        boundaryFluxInflow: mix(0.4, 14.3, t),
        showNeighbors: true,
      };
      frame.cameraAzimuth = mix(-0.15, 0.3, t);
      break;
    case "axis-crossing-m1-mode":
      frame.scenario = "local-chart";
      frame.localChart = {
        ...DEFAULT_LOCAL_CHART,
        colorMode: p < 0.58 ? "invariants" : "eigenframe-defect",
        serrinGauge: 0,
        axisCrossingShift: mix(0.05, 0.95, movement(p, 0.1, 0.55)),
        boundaryFluxInflow: 1.0,
        showNeighbors: p < 0.58,
      };
      frame.cameraAzimuth = mix(0, 0.6, t);
      break;
    case "meet-the-sphere":
      frame.cameraAzimuth = mix(0, 0.7, t);
      break;
    case "why-five-dimensions":
      frame.cameraAzimuth = mix(0.7, -0.35, t);
      frame.view.showWireframe = true;
      break;
    case "hollow-shell":
      frame.shell.innerRadius = mix(0.45, 1.45, t);
      break;
    case "outer-horizon":
      frame.shell.innerRadius = 0.65;
      frame.shell.outerRadius = mix(1.75, 2.65, t);
      frame.cameraAzimuth = mix(-0.2, 0.25, t);
      break;
    case "hidden-slice":
      frame.view.hidden4 = mix(0, 1.9, t);
      frame.view.hidden5 = 0;
      break;
    case "two-hidden-axes":
      frame.view.hidden4 = mix(0.2, 1.05, t);
      frame.view.hidden5 = mix(0, 1.05, t);
      frame.cameraAzimuth = mix(0, 0.35, t);
      break;
    case "slice-and-projection":
      frame.view.mode = p < 0.45 ? "slice" : "projection";
      frame.cameraAzimuth = 0.35;
      break;
    case "gold-cap":
      frame.shell.capAngle = mix(Math.PI / 6, (5 * Math.PI) / 9, t);
      break;
    case "equator-heavy-sphere":
      frame.shell.capAngle = mix(Math.PI / 4, (3 * Math.PI) / 4, t);
      frame.cameraAzimuth = mix(0.1, 0.45, t);
      break;
    case "fading-history":
      frame.shell.duration = mix(0, 6, t);
      break;
    case "decay-memory":
      frame.shell.duration = 5;
      frame.shell.decayRate = mix(2.2, 0.25, t);
      break;
    case "optimal-budget":
      frame.scenario = "selection";
      frame.selection.massFraction = mix(0.08, 0.4, t);
      break;
    case "moving-the-spotlight":
      frame.scenario = "selection";
      frame.selection.massFraction = 0.24;
      frame.selection.sourceOffset = mix(0.2, 2.1, t);
      frame.cameraAzimuth = mix(0, 0.3, t);
      break;
    case "bathtub-to-lean":
      frame.scenario = "selection";
      frame.selection.massFraction = 0.28;
      frame.selection.sourceOffset = 1.45;
      frame.view.mode = p < 0.35 ? "slice" : "projection";
      frame.cameraAzimuth = mix(0.15, 0.55, t);
      break;
    case "angular-modes":
      frame.view.hidden4 = 0;
      frame.view.hidden5 = 0;
      frame.research = {
        enabled: true,
        focus: "modes",
        parameters: { mode: p < 0.32 ? 1 : p < 0.68 ? 4 : 16, amplitude: 0.8, phase: 0 },
      };
      break;
    case "mode-harmonics-deep":
      frame.view.hidden4 = 0;
      frame.view.hidden5 = 0;
      frame.research = {
        enabled: true,
        focus: "modes",
        parameters: { mode: p < 0.33 ? 2 : p < 0.67 ? 6 : 12, amplitude: 0.78, phase: 0 },
      };
      frame.cameraAzimuth = mix(-0.15, 0.45, t);
      break;
    case "phase-and-intensity":
      frame.view.hidden4 = 0;
      frame.view.hidden5 = 0;
      frame.research = {
        enabled: true,
        focus: "modes",
        parameters: {
          mode: 4,
          amplitude: mix(0.8, 0.18, movement(p, 0.58, 0.85)),
          phase: 2 * Math.PI * movement(p, 0.15, 0.55),
        },
      };
      break;
    case "hidden-attenuation":
      frame.view.hidden4 = mix(0, 1.8, t);
      frame.view.hidden5 = 0;
      frame.research = {
        enabled: true,
        focus: "modes",
        parameters: { mode: 4, amplitude: 0.8, phase: 0 },
      };
      break;
    case "high-mode-attenuation":
      frame.view.hidden4 = 1.32;
      frame.view.hidden5 = 0;
      frame.research = {
        enabled: true,
        focus: "modes",
        parameters: { mode: p < 0.34 ? 1 : p < 0.68 ? 4 : 8, amplitude: 0.8, phase: 0 },
      };
      frame.cameraAzimuth = mix(0, 0.25, t);
      break;
    case "track-one-overview":
      frame.research = {
        enabled: true,
        focus: "rings-radial-weight-barrier",
        parameters: { mode: 4, amplitude: 0.45, phase: mix(0, Math.PI, t) },
      };
      frame.cameraAzimuth = mix(-0.15, 0.2, t);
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
    case "track-two-3d-bridge":
      frame.research = {
        enabled: true,
        focus: "modes",
        parameters: {
          mode: p < 0.34 ? 3 : p < 0.67 ? 6 : 12,
          amplitude: 0.72,
          phase: mix(0, Math.PI / 2, t),
        },
      };
      frame.cameraAzimuth = mix(-0.2, 0.35, t);
      break;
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
    case "capacity-bound":
      frame.scenario = "capacity";
      frame.cameraAzimuth = mix(0, 0.18, t);
      break;
    case "ring-scaling":
      frame.scenario = "ring";
      frame.reGamma = mix(10, 20, t);
      break;
    case "ring-core-geometry":
      frame.scenario = "ring";
      frame.reGamma = 24;
      frame.ringAspectRatio = mix(0.36, 0.1, t);
      frame.cameraAzimuth = mix(0, 0.55, t);
      break;
    case "wall-scales":
      frame.scenario = "wall";
      frame.reGamma = mix(10, 40, movement(p, 0.15, 0.5));
      frame.nu = mix(0.01, 0.0025, movement(p, 0.55, 0.85));
      break;
    case "wall-beta-exponent":
      frame.scenario = "wall";
      frame.reGamma = 40;
      frame.nu = 0.0025;
      frame.beta = mix(1.0, 3.5, t);
      frame.cameraAzimuth = mix(0, 0.3, t);
      break;
    case "one-sided-outflow":
      frame.scenario = "outflow";
      frame.radialVelocity = mix(-0.015, 0.03, t);
      break;
    case "outflow-viscosity-leverage":
      frame.scenario = "outflow";
      frame.radialVelocity = 0.014;
      frame.radius = mix(0.55, 1.65, t);
      frame.nu = 0.01;
      frame.cameraAzimuth = mix(-0.15, 0.25, t);
      break;
    case "reading-the-sources":
      frame.research = {
        enabled: true,
        focus: "modes",
        parameters: { mode: 4, amplitude: 0.45, phase: mix(0, Math.PI / 2, t) },
      };
      frame.cameraAzimuth = mix(0.25, 0, t);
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
    case "data-and-reproducibility":
      frame.shell.capAngle = mix(Math.PI / 3, DEFAULT_SHELL.capAngle, t);
      frame.view.hidden4 = mix(0.85, 0, t);
      frame.cameraAzimuth = mix(-0.2, 0, t);
      break;
    case "evidence-and-explore":
      frame.research = {
        ...DEFAULT_SPHERE_RESEARCH_STATE,
        parameters: { ...DEFAULT_SPHERE_RESEARCH_STATE.parameters },
      };
      break;
  }
  return frame;
}
