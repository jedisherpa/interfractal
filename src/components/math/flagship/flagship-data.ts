export type ChapterDef = {
  index: number; // 1..7
  code: string; // "01".."07"
  title: string;
  shortTitle: string;
  start: number;
  end: number;
  accent: "cyan" | "emerald" | "amber" | "violet";
  toyTitle: string;
  toyPrompt: string;
};

export type ExplainerCard = {
  id: string;
  scene: number;
  start: number;
  end: number;
  headline: string;
  tag: string;
  physicalEffect: string;
  goDeeper: string;
  accent: "cyan" | "emerald" | "amber" | "violet";
  isModule47Draft?: boolean;
};

export const FLAGSHIP_TOTAL_DURATION = 697.84;

export const FLAGSHIP_CHAPTERS: readonly ChapterDef[] = [
  {
    index: 1,
    code: "01",
    title: "The Hidden Assumption & The Theory Stated",
    shortTitle: "The Theory Stated",
    start: 0.0,
    end: 90.25,
    accent: "cyan",
    toyTitle: "Stress-Test the Single Map",
    toyPrompt: "Push stress to 10¹²⁰ to see why a single master map shatters.",
  },
  {
    index: 2,
    code: "02",
    title: "The Hopf Tower & Four-Sphere Cover",
    shortTitle: "The Hopf Tower",
    start: 90.25,
    end: 178.03,
    accent: "cyan",
    toyTitle: "Try to Stand in All 4 Spheres",
    toyPrompt: "Drag the probe across U₀–U₃ — try to reach the center.",
  },
  {
    index: 3,
    code: "03",
    title: "Cosmology: Calming the Vacuum Locally",
    shortTitle: "Cosmology",
    start: 178.03,
    end: 300.78,
    accent: "emerald",
    toyTitle: "Vacuum Lock Seismograph",
    toyPrompt: "Fire early-universe phase transitions and watch U₀ stay calm.",
  },
  {
    index: 4,
    code: "04",
    title: "Fluids, Material Surfaces & Theorem 91",
    shortTitle: "Fluids & Thm 91",
    start: 300.78,
    end: 410.47,
    accent: "cyan",
    toyTitle: "Theorem 91 Shell Damper",
    toyPrompt: "Tap the outer shell to watch jagged ripples damp 4× / 16× inward.",
  },
  {
    index: 5,
    code: "05",
    title: "Module 47: Quantized Action & Lorentzian Time",
    shortTitle: "Gerbes & Time",
    start: 410.47,
    end: 516.03,
    accent: "amber",
    toyTitle: "Space vs. Spacetime Switch",
    toyPrompt: "Toggle Euclidean vs. Lorentzian (Thm 146) & snap quantum steps (Thm 145).",
  },
  {
    index: 6,
    code: "06",
    title: "Octonions, Nuclear Color & Three Generations",
    shortTitle: "Color & Triality",
    start: 516.03,
    end: 604.48,
    accent: "violet",
    toyTitle: "Triality Prism Spinner",
    toyPrompt: "Click seams U₁–U₃ to spin 3 generations & filter Leptons vs. Quarks.",
  },
  {
    index: 7,
    code: "07",
    title: "The Eight-Track Library & Open Horizons",
    shortTitle: "Complete Library",
    start: 604.48,
    end: 697.84,
    accent: "emerald",
    toyTitle: "Verified vs. Open Horizons",
    toyPrompt: "Tap any inner track or outer open horizon to inspect its status.",
  },
];

export const EXPLAINER_CARDS: readonly ExplainerCard[] = [
  {
    id: "c1-single-map",
    scene: 1,
    start: 26.0,
    end: 52.0,
    headline: "Why One Master Map Fails",
    tag: "Core Insight · Ch 01",
    physicalEffect:
      "Forcing the entire universe onto one flat map breaks down at the extremes — predicting vacuum energy 120 orders of magnitude too large, blurring 3D turbulence, and creating single-point security failures.",
    goDeeper:
      "The 10¹²⁰ cosmological constant crisis happens when quantum vacuum energy is summed against a single global background. Dropping that hidden assumption lets physics operate locally across overlapping neighborhoods whose common center is provably empty.",
    accent: "cyan",
  },
  {
    id: "c2-machine-checked",
    scene: 1,
    start: 55.0,
    end: 87.0,
    headline: "No Global Anchor, Machine-Checked",
    tag: "Lean 4 Core · Ch 01",
    physicalEffect:
      "Instead of hanging nature from one central anchor, overlapping local regions hold each other in balance around an empty core — with every logical step verified by a computer proof assistant.",
    goDeeper:
      "The verified core spans four open repositories totaling 178 unique Lean 4 files, 165,938 lines of code, and 3,900 machine-checked theorems and lemmas with 0 sorry and zero custom axioms. Newly drafted Module 47 is tracked separately with its pending build status clearly disclosed.",
    accent: "emerald",
  },
  {
    id: "c3-forbidden-core",
    scene: 2,
    start: 116.0,
    end: 142.0,
    headline: "Carving Out the Forbidden Core",
    tag: "Hopf Tower · Ch 02",
    physicalEffect:
      "Removing the forbidden core of an eight-dimensional symmetry space splits nature cleanly into two parts: a 4D stage for space and time, and a compact inner room where forces and matter live.",
    goDeeper:
      "Inside the Linked Tower, symmetries climb a three-step Hopf ladder up to an 8D normed system where rotations combine without distorting scale. Puncturing the forbidden core forbids any universal master vantage point before any dynamical equations are even written.",
    accent: "cyan",
  },
  {
    id: "c4-four-spheres",
    scene: 2,
    start: 144.0,
    end: 176.0,
    headline: "Four Spheres, Zero Common Center",
    tag: "Minimal Cover · Ch 02",
    physicalEffect:
      "In ordinary 3D space, four overlapping spheres (U₀, U₁, U₂, U₃) form the simplest structure that stays connected while forbidding a single master center: every pair and trio overlaps, yet no point belongs to all four.",
    goDeeper:
      "This tetrahedral cover is the minimal 3D realization of a Hollow Center. Pairwise seams and triple overlaps pass local physical data smoothly, while the quadruple intersection is provably empty (U₀ ∩ U₁ ∩ U₂ ∩ U₃ = ∅).",
    accent: "cyan",
  },
  {
    id: "c5-vacuum-lock",
    scene: 3,
    start: 200.0,
    end: 243.0,
    headline: "Calming Vacuum Energy Locally",
    tag: "36 Theorems · Ch 03",
    physicalEffect:
      "Rather than letting quantum vacuum energy blow the cosmos apart, a local balancing mechanism inside our own neighborhood (U₀) absorbs every energy surge — even through violent early-universe phase transitions.",
    goDeeper:
      "Across 4 Lean 4 modules containing 36 machine-checked theorems in Hollow Center Cosmology, electroweak and quark-confinement vacuum jumps cancel strictly inside U₀ — without averaging over the universe and completely unaffected by histories in U₁, U₂, or U₃.",
    accent: "emerald",
  },
  {
    id: "c6-quiet-sky",
    scene: 3,
    start: 246.0,
    end: 298.0,
    headline: "No Cosmic Scars, No Fifth Force",
    tag: "Observables · Ch 03",
    physicalEffect:
      "Opposing boundary flows cancel automatically along the seams, leaving zero domain walls in the night sky and no stray fifth forces to disturb planetary orbits. Only a gentle dark-energy scale survives.",
    goDeeper:
      "Because seam cancellations add zero extra propagating bulk modes, Einstein's gravity and Keplerian orbits stay intact. The lone surviving residual is set by our own cosmic horizon — landing ~122 orders of magnitude below the Planck scale and reframing string theory's Swampland as a structural consequence.",
    accent: "emerald",
  },
  {
    id: "c7-thm91",
    scene: 4,
    start: 321.0,
    end: 356.0,
    headline: "Theorem 91: Natural Geometric Smoothing",
    tag: "Theorem 91 · Ch 04",
    physicalEffect:
      "As disturbances travel inward through nested shells, lopsided ripples shrink 4× per half-step while jagged ripples fade at least 16× faster — quieting both swirling fluid cores and our night sky.",
    goDeeper:
      "Proved inside the 119,000+-line Linked Calculations fluid-flow library, Theorem 91 gives exact inward-damping bounds across nested half-radius shells, linking 3D fluid stabilization directly to the observed uniformity of the cosmos.",
    accent: "cyan",
  },
  {
    id: "c8-fluid-memory",
    scene: 4,
    start: 358.0,
    end: 408.0,
    headline: "Fluids Remember Without a Grid",
    tag: "144-Seed Return · Ch 04",
    physicalEffect:
      "When tracked fluid parcels loop back to where they started, 96.45% of their forward spin converts into an inward roll, twisting by 9.409° — remembering their journey purely from local handoffs.",
    goDeeper:
      "Verified across 192 tracked meridian slices, three distinct fluid layers stay strictly separate with volume conserved to 2 parts in a billion. The 144-seed return measures this path-dependent geometric memory with zero global coordinate grid assumed.",
    accent: "cyan",
  },
  {
    id: "c9-thm145",
    scene: 5,
    start: 428.0,
    end: 464.0,
    headline: "Theorem 145: Why Action Is Quantized",
    tag: "Theorem 145 · Module 47",
    physicalEffect:
      "When a quantum wave crosses the seams between overlapping neighborhoods, observers can only agree on the same reality if action changes in whole, indivisible steps — never arbitrary fractions.",
    goDeeper:
      "Theorem 145 lives in newly drafted Module 47 (the Gerbe, Plebanski, and Octonion Bridge). Verification status: drafted cleanly at 0 sorry, with local Lean 4 compilation NOT_RUN (pending local build). It derives discrete quantization from overlap consistency while keeping empty space free of stray fields.",
    accent: "amber",
    isModule47Draft: true,
  },
  {
    id: "c10-thm146",
    scene: 5,
    start: 467.0,
    end: 514.0,
    headline: "Theorem 146: Why Time Exists",
    tag: "Theorem 146 · Module 47",
    physicalEffect:
      "Why can we walk back and forth in space, yet only travel forward through time? A purely spatial 4D world breaks down in every direction — reality holds together only when one dimension is genuinely timelike.",
    goDeeper:
      "Theorem 146 (Module 47, drafted at 0 sorry, local Lean compile NOT_RUN) tests Euclidean (all-space) versus Lorentzian (space + time) boundary signatures. Physical reality stays consistent if and only if one dimension carries causal time, light cones, and a universal speed limit.",
    accent: "amber",
    isModule47Draft: true,
  },
  {
    id: "c11-thm147",
    scene: 6,
    start: 540.0,
    end: 602.0,
    headline: "Theorem 147: Color & Three Generations",
    tag: "Theorem 147 · Module 47",
    physicalEffect:
      "One orientation in the 8D symmetry space splits matter into a quiet channel for electrons/neutrinos and a 3-color channel for quarks — while our sphere's 3 bordering seams (U₁, U₂, U₃) lock in 3 repeating generations (48 states).",
    goDeeper:
      "Theorem 147 (Module 47, drafted at 0 sorry, local Lean compile NOT_RUN) maps octonion symmetry breaking to the lepton/quark split (1 + 3 color channels) and pairs our sphere's 3 neighboring seams with a 3-fold generation cycle (3 × 16 = 48). Exact particle masses remain an open horizon.",
    accent: "violet",
    isModule47Draft: true,
  },
  {
    id: "c12-open-horizons",
    scene: 7,
    start: 648.0,
    end: 686.0,
    headline: "Proved Core vs. Open Horizons",
    tag: "Honest Boundary · Ch 07",
    physicalEffect:
      "Honest science separates what is proved from what remains unsolved. While overlapping-sphere geometry unifies topology, fluids, spacetime, and particle channels, deep mysteries like particle masses and the Born rule remain open.",
    goDeeper:
      "Proved & compiled: 178 Lean 4 files / 3,900 theorems (0 sorry, 0 custom axioms). Drafted / pending compile: Module 47 (Theorems 145–147, 0 sorry, local compile NOT_RUN). Open horizons: Born rule, measured value of ℏ, dynamical Yang–Mills mass gap, Yukawa particle masses, and Clay A/B frontiers.",
    accent: "emerald",
  },
];

export function getActiveChapter(t: number): ChapterDef {
  for (let i = FLAGSHIP_CHAPTERS.length - 1; i >= 0; i--) {
    if (t >= FLAGSHIP_CHAPTERS[i].start) return FLAGSHIP_CHAPTERS[i];
  }
  return FLAGSHIP_CHAPTERS[0];
}

export function getActiveCard(t: number): ExplainerCard | null {
  for (const c of EXPLAINER_CARDS) {
    if (t >= c.start && t <= c.end) return c;
  }
  return null;
}

export function formatTimecode(sec: number): string {
  const s = Math.max(0, Math.floor(sec));
  const m = Math.floor(s / 60);
  const r = s % 60;
  return `${m}:${String(r).padStart(2, "0")}`;
}
