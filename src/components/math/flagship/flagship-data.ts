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

export const FLAGSHIP_TOTAL_DURATION = 796.98;

const V4_BOUNDS = [0.0, 109.79, 204.91, 347.2, 476.53, 596.59, 700.76, 797.29] as const;
const V5_BOUNDS = [0.0, 106.95, 240.12, 368.2, 483.19, 595.86, 690.47, 796.98] as const;

/** Maps live Calm Storyteller (v5) audio time into the choreographed v4 story timeline. */
export function mapAudioToStoryTime(t: number): number {
  if (t <= 0) return 0;
  for (let i = 0; i < 7; i++) {
    if (t <= V5_BOUNDS[i + 1] || i === 6) {
      const frac = Math.max(0, Math.min(1, (t - V5_BOUNDS[i]) / (V5_BOUNDS[i + 1] - V5_BOUNDS[i])));
      return V4_BOUNDS[i] + frac * (V4_BOUNDS[i + 1] - V4_BOUNDS[i]);
    }
  }
  return V4_BOUNDS[7];
}

export const FLAGSHIP_CHAPTERS: readonly ChapterDef[] = [
  {
    index: 1,
    code: "01",
    title: "The Hidden Assumption & The Orange Peel",
    shortTitle: "The Theory Stated",
    start: 0.0,
    end: 106.95,
    accent: "cyan",
    toyTitle: "Press the Orange Peel Flat",
    toyPrompt: "Press a curved peel flat until it tears — then see 4 neighborhoods balance.",
  },
  {
    index: 2,
    code: "02",
    title: "The Staircase & The Roman Stone Arch",
    shortTitle: "The Stone Arch",
    start: 106.95,
    end: 240.12,
    accent: "cyan",
    toyTitle: "Try to Stand in All 4 Spheres",
    toyPrompt: "Drag the dot across the 4 spheres — try to step into the empty center.",
  },
  {
    index: 3,
    code: "03",
    title: "Cosmology: Noise-Canceling Empty Space",
    shortTitle: "Cosmology",
    start: 240.12,
    end: 368.2,
    accent: "emerald",
    toyTitle: "Noise-Canceling Cosmos",
    toyPrompt: "Trigger early-universe surges and watch the local mirror keep U0 calm.",
  },
  {
    index: 4,
    code: "04",
    title: "Fluids: Harbor Breakwaters & Compass Memory",
    shortTitle: "Fluids & Thm 91",
    start: 368.2,
    end: 483.19,
    accent: "cyan",
    toyTitle: "Harbor Breakwater Damper",
    toyPrompt: "Tap the outer wall to watch rough swells turn glass-calm inside.",
  },
  {
    index: 5,
    code: "05",
    title: "Module 47: Guitar Strings & The River of Time",
    shortTitle: "Waves & Time",
    start: 483.19,
    end: 595.86,
    accent: "amber",
    toyTitle: "Space vs. Time & String Waves",
    toyPrompt: "Compare an all-space world to space + time, and pluck whole wave steps.",
  },
  {
    index: 6,
    code: "06",
    title: "Glass Prism, Nuclear Color & Piano Octaves",
    shortTitle: "Prism & Matter",
    start: 595.86,
    end: 690.47,
    accent: "violet",
    toyTitle: "Prism & Three Piano Octaves",
    toyPrompt: "Switch between the 3 generations and filter Leptons vs. 3-Color Quarks.",
  },
  {
    index: 7,
    code: "07",
    title: "The Charted Coastline & Open Ocean",
    shortTitle: "Open Horizons",
    start: 690.47,
    end: 796.98,
    accent: "emerald",
    toyTitle: "Charted Coast vs. Open Ocean",
    toyPrompt: "Tap any charted inner track or outer open horizon to inspect its status.",
  },
];

export const EXPLAINER_CARDS: readonly ExplainerCard[] = [
  {
    id: "c1-orange-peel",
    scene: 1,
    start: 25.0,
    end: 68.0,
    headline: "Why Flattening a Sphere Tears",
    tag: "Real-World Analogy · Ch 01",
    physicalEffect:
      "Pressing a curved orange peel flat onto a table rips its edges. Forcing the curved universe onto one flat master map causes the same breakdown across cosmology, fluids, and security.",
    goDeeper:
      "In cosmology, demanding one flat global ruler predicts empty-space energy 120 orders of magnitude larger than what astronomers observe. Dropping that single-map assumption lets overlapping local neighborhoods stay in balance without tearing.",
    accent: "cyan",
  },
  {
    id: "c2-machine-checked",
    scene: 1,
    start: 72.0,
    end: 108.0,
    headline: "No Global Anchor, Machine-Checked",
    tag: "Open Library · Ch 01",
    physicalEffect:
      "Overlapping local neighborhoods hold each other in balance around an empty core — backed by 3,900 computer-verified theorems with zero skipped steps.",
    goDeeper:
      "The verified core spans four open repositories totaling 178 unique Lean 4 files and 165,938 lines of code with zero gaps and zero custom assumptions. Newly drafted Module 47 is tracked separately while awaiting local compilation.",
    accent: "emerald",
  },
  {
    id: "c3-stage-and-room",
    scene: 2,
    start: 136.0,
    end: 159.0,
    headline: "A Stage and an Inner Room",
    tag: "Carving the Core · Ch 02",
    physicalEffect:
      "Carving away the forbidden center splits the geometry into a four-dimensional stage for space and time, paired with a compact inner room where forces and matter live.",
    goDeeper:
      "Removing that core makes it physically impossible to build a single watchtower vantage point that oversees the entire universe at once — enforcing local balance from the ground up.",
    accent: "cyan",
  },
  {
    id: "c4-stone-arch",
    scene: 2,
    start: 160.0,
    end: 202.0,
    headline: "The Roman Stone Arch Principle",
    tag: "Real-World Analogy · Ch 02",
    physicalEffect:
      "A Roman stone arch holds up immense weight with no pillar in the doorway — every stone leans on its neighbors. Four overlapping spheres work the exact same way around an empty center.",
    goDeeper:
      "In ordinary three-dimensional space, four overlapping spheres (U0, U1, U2, U3) are the simplest architecture where every pair shares a seam and every trio overlaps, yet no point belongs to all four at once.",
    accent: "cyan",
  },
  {
    id: "c5-headphones",
    scene: 3,
    start: 236.0,
    end: 284.0,
    headline: "Noise-Canceling Empty Space",
    tag: "36 Theorems · Ch 03",
    physicalEffect:
      "Just as noise-canceling headphones mirror airport roar locally at your ear without quieting the terminal, our cosmic neighborhood cancels vacuum energy surges right where they arise.",
    goDeeper:
      "Thirty-six verified theorems across four modules show that even violent early-universe phase transitions — forging the weak force and locking quarks into protons and neutrons — cancel out inside U0, untouched by storms in U1, U2, or U3.",
    accent: "emerald",
  },
  {
    id: "c6-einstein-orbits",
    scene: 3,
    start: 286.0,
    end: 344.0,
    headline: "Calm Sky & Steady Planetary Orbits",
    tag: "Observables · Ch 03",
    physicalEffect:
      "Opposing seam flows cancel automatically, leaving zero cosmic walls across the night sky and no stray fifth forces — so Einstein's gravity holds and planets keep their steady orbits.",
    goDeeper:
      "All that survives the local cancellation is a gentle dark-energy expansion set by the size of our own cosmic horizon — landing right at the tiny scale astronomers measure today.",
    accent: "emerald",
  },
  {
    id: "c7-breakwaters",
    scene: 4,
    start: 374.0,
    end: 422.0,
    headline: "Theorem 91: Harbor Breakwaters",
    tag: "Theorem 91 · Ch 04",
    physicalEffect:
      "Like ocean swells calming behind concentric harbor breakwaters, lopsided ripples shrink fourfold and jagged ripples fade sixteen times faster at every shell — quieting fluid cores and the night sky alike.",
    goDeeper:
      "Proved inside over 119,000 lines of verified fluid-flow proofs, Theorem 91 links the natural smoothing inside swirling three-dimensional fluids directly to the uniform night sky we observe.",
    accent: "cyan",
  },
  {
    id: "c8-compass-memory",
    scene: 4,
    start: 436.0,
    end: 474.0,
    headline: "A Compass Remembering Its Path",
    tag: "144-Seed Return · Ch 04",
    physicalEffect:
      "Carry a compass north, east, and south around the curved Earth and it returns rotated. Likewise, looping fluid parcels return twisted by 9.409° purely through local handoffs.",
    goDeeper:
      "Verified across 192 fluid slices where three layers weave without colliding (conserving volume to two parts in a billion), the 144-seed return converts 96.45% of forward spin into an inward roll with no global grid assumed.",
    accent: "cyan",
  },
  {
    id: "c9-guitar-string",
    scene: 5,
    start: 500.0,
    end: 544.0,
    headline: "Theorem 145: Plucked Guitar String",
    tag: "Theorem 145 · Module 47",
    physicalEffect:
      "A guitar string between two frets can only ring in whole standing waves, never broken half-fractions. Waves crossing between overlapping neighborhoods click into whole quantum steps the exact same way.",
    goDeeper:
      "Theorem 145 lives in newly drafted Module 47 (drafted cleanly with zero skipped steps; local compilation still pending). It shows how discrete quantum packets emerge from seamless overlap without adding stray particles.",
    accent: "amber",
    isModule47Draft: true,
  },
  {
    id: "c10-river-of-time",
    scene: 5,
    start: 546.0,
    end: 594.0,
    headline: "Theorem 146: The River of Time",
    tag: "Theorem 146 · Module 47",
    physicalEffect:
      "A hiker can stroll back and forth along a riverbank, while a boat drifts strictly downstream. An all-space world breaks down — reality holds together only when time creates light cones and cause-and-effect.",
    goDeeper:
      "Theorem 146 (Module 47, drafted cleanly with local compilation pending) shows that time is not an extra rule bolted onto space by hand — the geometry requires one true time direction for physical reality to hold together.",
    accent: "amber",
    isModule47Draft: true,
  },
  {
    id: "c11-prism-octaves",
    scene: 6,
    start: 604.0,
    end: 698.0,
    headline: "Theorem 147: Prism & Piano Octaves",
    tag: "Theorem 147 · Module 47",
    physicalEffect:
      "Like sunlight through a glass prism, the geometry separates quiet electrons and neutrinos from three-color quarks — while three bordering seams repeat the chord across three piano octaves (48 states).",
    goDeeper:
      "Theorem 147 (Module 47, drafted cleanly with local compilation pending) matches our sphere's three bordering neighbors (U1, U2, U3) to nature's three repeating matter generations (16 states each, 48 total). Exact particle weights remain an open horizon.",
    accent: "violet",
    isModule47Draft: true,
  },
  {
    id: "c12-charted-coast",
    scene: 7,
    start: 738.0,
    end: 782.0,
    headline: "Charted Coast vs. Open Ocean",
    tag: "Honest Frontier · Ch 07",
    physicalEffect:
      "Like a nautical chart meeting the open sea, every proved harbor inside the library is surveyed and verified — while unanswered mysteries like the Born rule and particle weights are marked honestly ahead.",
    goDeeper:
      "Proved & compiled: 178 files / 3,900 verified theorems. Drafted & pending compile: Module 47 (Theorems 145–147). Open ocean horizons: Born rule, Planck's constant, dynamical mass gap, exact particle weights, and remaining Millennium frontiers.",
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
  const st = mapAudioToStoryTime(t);
  for (const c of EXPLAINER_CARDS) {
    if (st >= c.start && st <= c.end) return c;
  }
  return null;
}

export function formatTimecode(sec: number): string {
  const s = Math.max(0, Math.floor(sec));
  const m = Math.floor(s / 60);
  const r = s % 60;
  return `${m}:${String(r).padStart(2, "0")}`;
}
