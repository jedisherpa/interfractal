import { SKILL_VERTICES } from "./cdiss-hopf-model.ts";
import { TETRA_CHARTS, type MeetLatticeRegime, type Vec3 } from "./meet-lattice.ts";
import { EVIDENCE_STAMP } from "./table.ts";

export type AtlasLensId =
  | "math"
  | "constitution"
  | "psyche"
  | "gita-sutras"
  | "unified";

export type SingleLensId = Exclude<AtlasLensId, "unified">;

export type EpistemicTier =
  | "exact-isomorphism"
  | "structural-correspondence"
  | "contemplative-analogy";

export interface LensAnnotation {
  readonly title: string;
  readonly shortLabel: string;
  readonly summary: string;
  readonly tier: EpistemicTier;
  readonly sourceRef: string;
  readonly boundaryNote: string;
}

export interface UnifiedVertexEntry {
  readonly index: number;
  readonly antipodeIndex: number;
  readonly pairId: "A" | "B" | "C" | "D" | "E" | "F";
  readonly plane: "YZ · Epistemic & Normative" | "XZ · Temporal & Meaning" | "XY · Enactive & Craft";
  readonly lenses: Readonly<Record<SingleLensId, LensAnnotation>>;
}

export interface UnifiedChartEntry {
  readonly index: number;
  readonly chartId: "U1" | "U2" | "U3" | "U4";
  /** Disjoint 3-vertex icosahedral face centered beneath this tetrahedral pole (4 × 3 = 12). */
  readonly faceVertices: readonly [number, number, number];
  readonly lenses: Readonly<Record<SingleLensId, LensAnnotation>>;
}

export interface UnifiedRegimeEntry {
  readonly regime: MeetLatticeRegime;
  readonly betaS: number;
  readonly tidalLabel: string;
  readonly lenses: Readonly<Record<SingleLensId, LensAnnotation>>;
}

export const EPISTEMIC_TIER_META: Readonly<
  Record<EpistemicTier, { label: string; short: string; color: string }>
> = Object.freeze({
  "exact-isomorphism": {
    label: "Exact Mathematical Isomorphism",
    short: "Exact",
    color: "#5eead4",
  },
  "structural-correspondence": {
    label: "Structural Correspondence",
    short: "Structural",
    color: "#f2c66d",
  },
  "contemplative-analogy": {
    label: "Contemplative / Psychological Analogy",
    short: "Analogy",
    color: "#c084fc",
  },
});

export const ATLAS_LENS_OPTIONS: readonly {
  id: AtlasLensId;
  label: string;
  shortLabel: string;
  defaultTier: EpistemicTier;
}[] = Object.freeze([
  { id: "unified", label: "Unified", shortLabel: "Unified", defaultTier: "structural-correspondence" },
  { id: "math", label: "Math", shortLabel: "Math", defaultTier: "exact-isomorphism" },
  { id: "constitution", label: "Constitution", shortLabel: "Const. V3", defaultTier: "structural-correspondence" },
  { id: "psyche", label: "Psyche", shortLabel: "Psyche", defaultTier: "contemplative-analogy" },
  { id: "gita-sutras", label: "Gita & Sutras", shortLabel: "Gita", defaultTier: "contemplative-analogy" },
]);

/**
 * Canonical O(3) frame bridge reconciling cdiss-hopf-model.ts (Y-up: [x, z, y])
 * and meet-lattice.ts (Z-up: [x, y, z]). Swapping y ↔ z is an exact involution (P² = I).
 */
export function yupToZup(v: Vec3): Vec3 {
  return [v[0], v[2], v[1]];
}

export function zupToYup(v: Vec3): Vec3 {
  return [v[0], v[2], v[1]];
}

export const HOLLOW_CENTER_LENSES: Readonly<Record<SingleLensId, LensAnnotation>> = Object.freeze({
  math: {
    title: "⊥ = ⋀⁴ Uᵢ = ∅ (Hollow Nerve ∂Δ³)",
    shortLabel: "⊥ = ∅",
    summary: "No point on S² belongs to all 4 open hemispheres simultaneously (∑ cᵢ = 0), preserving c₁ = 1 ≠ 0.",
    tier: "exact-isomorphism",
    sourceRef: "meet-lattice.ts · Leray cover",
    boundaryNote: "Exact topological invariant of the 4-hemisphere cover on S².",
  },
  constitution: {
    title: "Hollow Center of Heterarchy",
    shortLabel: "Heterarchy",
    summary: "Ratifiers cede positional authority; no single member holds a permanent global executive veto.",
    tier: "structural-correspondence",
    sourceRef: "Constitution V3 Preamble, §1.2.1, §7.1",
    boundaryNote: "Operational governance design; temporary contraction occurs during a Ratchet (§5.5).",
  },
  psyche: {
    title: "Un-Reifiable Self & Transcendent Function",
    shortLabel: "The Self",
    summary: "The dynamical center around which the 4 functions and 4Ps cohere without ego inflation.",
    tier: "contemplative-analogy",
    sourceRef: "Jung (Self) · Vervaeke (Transjectivity)",
    boundaryNote: "Psychological analogy; geometry illustrates non-reifiability without proving psyche structure.",
  },
  "gita-sutras": {
    title: "Puruṣa / Ātman / Turīya",
    shortLabel: "Puruṣa",
    summary: "The ungraspable Witness beyond any single yoga path; cannot be flattened into an object.",
    tier: "contemplative-analogy",
    sourceRef: "YS 1.3 · BG 13.22 · Yoga Nidra",
    boundaryNote: "Contemplative analogy; hollow topology resonates with apophatic witness traditions.",
  },
});

export const UNIFIED_VERTICES: readonly UnifiedVertexEntry[] = Object.freeze([
  {
    index: 0,
    antipodeIndex: 11,
    pairId: "A",
    plane: "YZ · Epistemic & Normative",
    lenses: {
      math: {
        title: "Rationalist · v0",
        shortLabel: "Rationalist",
        summary: "Logic, proof, and deductive consistency anchored at the north crown of S².",
        tier: "exact-isomorphism",
        sourceRef: "cdiss-hopf-model.ts · v0",
        boundaryNote: "Exact antipode of v11 (Critic); v0 + v11 = 0.",
      },
      constitution: {
        title: "White Perspective Lens",
        shortLabel: "White PL",
        summary: "Bird's-eye stewardship of the Sphere's Shared Vision once Legally Anchored.",
        tier: "structural-correspondence",
        sourceRef: "Constitution V3 §1.2.1",
        boundaryNote: "Stewards Vision without unilateral command; itself subject to Lens Firing (§2.6.2.1).",
      },
      psyche: {
        title: "Senex / Logos · Inferential Coherence",
        shortLabel: "Logos",
        summary: "Order, deductive closure, and structured model-building; over-identification represses anomaly.",
        tier: "contemplative-analogy",
        sourceRef: "Jung (Senex) · Vervaeke (Exploit)",
        boundaryNote: "Interpretive correspondence paired with Trickster / Critic shadow at v11.",
      },
      "gita-sutras": {
        title: "Viveka (विवेक)",
        shortLabel: "Viveka",
        summary: "Discriminative discernment separating what stands from false superimposition.",
        tier: "contemplative-analogy",
        sourceRef: "YS 2.26 (viveka-khyāti)",
        boundaryNote: "Paired with Vairāgya / Neti-Neti at v11 (YS 1.12 twin-wing axis).",
      },
    },
  },
  {
    index: 1,
    antipodeIndex: 10,
    pairId: "B",
    plane: "YZ · Epistemic & Normative",
    lenses: {
      math: {
        title: "Ethicist · v1",
        shortLabel: "Ethicist",
        summary: "Constitutional bounds and non-authorization invariants on the normative spine.",
        tier: "exact-isomorphism",
        sourceRef: "cdiss-hopf-model.ts · v1",
        boundaryNote: "Exact antipode of v10 (Economist); v1 + v10 = 0.",
      },
      constitution: {
        title: "Article VI & Governance Process",
        shortLabel: "Art. VI Bounds",
        summary: "Intelligence is capacity, not command; human-in-the-loop ratification and Interpretive Boundary.",
        tier: "structural-correspondence",
        sourceRef: "Constitution V3 Preamble, §4.1, §6.1–6.5",
        boundaryNote: "Enforces human sovereignty; balanced by material sustainability at v10.",
      },
      psyche: {
        title: "King / Moral Law · Normative Salience",
        shortLabel: "Moral Law",
        summary: "Sacred boundary and Agape care; divorced from finite scarcity it risks moralizing inflation.",
        tier: "contemplative-analogy",
        sourceRef: "Jung (King) · Vervaeke (Agape)",
        boundaryNote: "Balanced by Bio-Economic Stewardship at v10.",
      },
      "gita-sutras": {
        title: "Dharma / Yama (धर्म / यम)",
        shortLabel: "Dharma",
        summary: "Constitutional restraint and right order governing action without harm.",
        tier: "contemplative-analogy",
        sourceRef: "BG 3.35 · YS 2.30",
        boundaryNote: "Paired with Artha / Aparigraha (non-hoarding stewardship) at v10.",
      },
    },
  },
  {
    index: 2,
    antipodeIndex: 9,
    pairId: "C",
    plane: "XZ · Temporal & Meaning",
    lenses: {
      math: {
        title: "Synthesizer · v2",
        shortLabel: "Synthesizer",
        summary: "Coherence and cross-chart integration across overlapping local perspectives.",
        tier: "exact-isomorphism",
        sourceRef: "cdiss-hopf-model.ts · v2",
        boundaryNote: "Exact antipode of v9 (Storyteller); v2 + v9 = 0.",
      },
      constitution: {
        title: "Advice Process & Material Impact Seam",
        shortLabel: "Advice Seam",
        summary: "Mandatory pre-action consultation across affected PL territories (the operational e^{iφ} seam).",
        tier: "structural-correspondence",
        sourceRef: "Constitution V3 §2.3.1–2.3.2",
        boundaryNote: "Operational gluing leaves relational residue discharged in the Sweat Lodge at v9.",
      },
      psyche: {
        title: "Systematizer · Nomological Order",
        shortLabel: "Systematizer",
        summary: "Structural-conceptual integration; without living mythos it dries into bloodless abstraction.",
        tier: "contemplative-analogy",
        sourceRef: "Vervaeke (Nomological Order)",
        boundaryNote: "Paired with Mythos-Weaver / Narrative Framing at v9.",
      },
      "gita-sutras": {
        title: "Samatva / Yoga (समत्व / योग)",
        shortLabel: "Samatva",
        summary: "Equanimous unitive integration across polarities without collapsing difference.",
        tier: "contemplative-analogy",
        sourceRef: "BG 2.48 (samatvaṁ yoga ucyate)",
        boundaryNote: "Paired with Līlā / Saṁvāda (living play and dialogue) at v9.",
      },
    },
  },
  {
    index: 3,
    antipodeIndex: 8,
    pairId: "D",
    plane: "XZ · Temporal & Meaning",
    lenses: {
      math: {
        title: "Skeptic · v3",
        shortLabel: "Skeptic",
        summary: "Assumption audit and present-tense epistemic rigor on the equatorial ring.",
        tier: "exact-isomorphism",
        sourceRef: "cdiss-hopf-model.ts · v3",
        boundaryNote: "Exact antipode of v8 (Futurist); linked equatorial fibers Lk = 1.",
      },
      constitution: {
        title: "Accountability Member",
        shortLabel: "Accountability",
        summary: "Weekly verification of concrete commitments; sole Support role permitted for AI Contacts.",
        tier: "structural-correspondence",
        sourceRef: "Constitution V3 §5.1.1(b)(ii), §5.1.1.1",
        boundaryNote: "Grounds present execution; balanced by Instigator horizon stretch at v8.",
      },
      psyche: {
        title: "Epistemic Guard · Error Avoidance",
        shortLabel: "Epistemic Guard",
        summary: "Present-bound restraint testing claims against evidence; in excess, causes paralysis.",
        tier: "contemplative-analogy",
        sourceRef: "Vervaeke (Epistemic Conservatism)",
        boundaryNote: "Paired with Puer-Visionary / Deep-Horizon Exploration at v8.",
      },
      "gita-sutras": {
        title: "Pramāṇa-Parīkṣā (प्रमाण-परीक्षा)",
        shortLabel: "Pramāṇa",
        summary: "Testing valid cognition against error and misperception (viparyaya).",
        tier: "contemplative-analogy",
        sourceRef: "YS 1.7–8, 2.5",
        boundaryNote: "Paired with Anāgata-Duḥkha (foreseeing future suffering) at v8.",
      },
    },
  },
  {
    index: 4,
    antipodeIndex: 7,
    pairId: "E",
    plane: "XY · Enactive & Craft",
    lenses: {
      math: {
        title: "Strategist · v4",
        shortLabel: "Strategist",
        summary: "Pathways, tradeoffs, and Optimal Grip β concentration anchor.",
        tier: "exact-isomorphism",
        sourceRef: "cdiss-hopf-model.ts · v4",
        boundaryNote: "Exact antipode of v7 (Artist); v4 + v7 = 0.",
      },
      constitution: {
        title: "Ratchet Process & Individual Action",
        shortLabel: "Ratchet",
        summary: "High-grip acute crisis compression (auto-suspending AI Agents) and urgent Individual Action.",
        tier: "structural-correspondence",
        sourceRef: "Constitution V3 §5.5, §2.3.3",
        boundaryNote: "Requires post-dissolution Sweat Lodge repair and Emotional Support balance at v7.",
      },
      psyche: {
        title: "Hero / Directed Will · Goal Search",
        shortLabel: "Hero / Will",
        summary: "Instrumental agency exploiting pathways inside a frame; without artistry it becomes domination.",
        tier: "contemplative-analogy",
        sourceRef: "Jung (Hero) · Vervaeke (Problem Search)",
        boundaryNote: "Paired with Anima-Creator / Gestalt Restructuring at v7.",
      },
      "gita-sutras": {
        title: "Karma-Kauśala / Yukti (कर्म-कौशल)",
        shortLabel: "Yukti",
        summary: "Skillful means in action navigating real-world tradeoffs with clarity.",
        tier: "contemplative-analogy",
        sourceRef: "BG 2.50 (yogaḥ karmasu kauśalam)",
        boundaryNote: "Paired with Rasa / Pratibhā (luminous intuitive form) at v7.",
      },
    },
  },
  {
    index: 5,
    antipodeIndex: 6,
    pairId: "F",
    plane: "XY · Enactive & Craft",
    lenses: {
      math: {
        title: "Historian · v5",
        shortLabel: "Historian",
        summary: "Precedent, lineage memory, and path-dependent holonomy record.",
        tier: "exact-isomorphism",
        sourceRef: "cdiss-hopf-model.ts · v5",
        boundaryNote: "Exact antipode of v6 (Technologist); v5 + v6 = 0.",
      },
      constitution: {
        title: "Scribe & The Record",
        shortLabel: "The Record",
        summary: "Transparent institutional ledger of PLs, Votes, Amendments, and timestamped AI activity logs.",
        tier: "structural-correspondence",
        sourceRef: "Constitution V3 §2.7, §4.1, §6.5",
        boundaryNote: "Preserves internal lineage; balanced by external Prism & Contact instrumentation at v6.",
      },
      psyche: {
        title: "Ancestral Memory · Cultural Scaffolding",
        shortLabel: "Memory",
        summary: "Continuity and inherited failure modes; pure memory without craft petrifies into nostalgia.",
        tier: "contemplative-analogy",
        sourceRef: "Jung (Lineage) · Vervaeke (Scaffolding)",
        boundaryNote: "Paired with Hephaestus / Psychotechnological Craft at v6.",
      },
      "gita-sutras": {
        title: "Smṛti / Saṁskāra (स्मृति / संस्कार)",
        shortLabel: "Smṛti",
        summary: "Awakened remembrance and deep lineage impressions guiding present discernment.",
        tier: "contemplative-analogy",
        sourceRef: "YS 1.11 · BG 18.73 (smṛtir labdhā)",
        boundaryNote: "Paired with Kriyā / Yantra (disciplined practice and apparatus) at v6.",
      },
    },
  },
  {
    index: 6,
    antipodeIndex: 5,
    pairId: "F",
    plane: "XY · Enactive & Craft",
    lenses: {
      math: {
        title: "Technologist · v6",
        shortLabel: "Technologist",
        summary: "Systems, instrumentation, and concrete constructive craft.",
        tier: "exact-isomorphism",
        sourceRef: "cdiss-hopf-model.ts · v6",
        boundaryNote: "Exact antipode of v5 (Historian); v6 + v5 = 0.",
      },
      constitution: {
        title: "Prism Holder & Contact Lenses",
        shortLabel: "Prism / AI",
        summary: "External representation of the Sphere and oversight/unilateral revocation of AI Contact Lenses.",
        tier: "structural-correspondence",
        sourceRef: "Constitution V3 §3.1, §3.1.3.1, §6.2, App. A",
        boundaryNote: "Interfaces with external tools/AI while bounded by The Record at v5.",
      },
      psyche: {
        title: "Hephaestus · Psychotechnological Craft",
        shortLabel: "Craft",
        summary: "Enactive tool-making and novelty; divorced from precedent it becomes amnesic solutionism.",
        tier: "contemplative-analogy",
        sourceRef: "Jung (Demiurge) · Vervaeke (Psychotech)",
        boundaryNote: "Paired with Ancestral Memory / Cultural Scaffolding at v5.",
      },
      "gita-sutras": {
        title: "Kriyā / Yantra (क्रिया / यन्त्र)",
        shortLabel: "Kriyā",
        summary: "Disciplined embodied practice, craft, and living instrumentation.",
        tier: "contemplative-analogy",
        sourceRef: "YS 2.1 (kriyā-yoga) · BG 18.14",
        boundaryNote: "Paired with Smṛti / Saṁskāra (lineage memory) at v5.",
      },
    },
  },
  {
    index: 7,
    antipodeIndex: 4,
    pairId: "E",
    plane: "XY · Enactive & Craft",
    lenses: {
      math: {
        title: "Artist · v7",
        shortLabel: "Artist",
        summary: "Form, aesthetic clarity, and perceptual reframing.",
        tier: "exact-isomorphism",
        sourceRef: "cdiss-hopf-model.ts · v7",
        boundaryNote: "Exact antipode of v4 (Strategist); v7 + v4 = 0.",
      },
      constitution: {
        title: "Emotional Support & Presence Practice",
        shortLabel: "Emot. Support",
        summary: "Holds relational coherence, guides Appeal Meetings, and anchors opening/closing presence.",
        tier: "structural-correspondence",
        sourceRef: "Constitution V3 §5.1.1(b)(i), §4.2.2, §5.4.3",
        boundaryNote: "Balances strategic Ratchet compression at v4; human-only role (§5.1.1.1).",
      },
      psyche: {
        title: "Anima-Creator · Gestalt Restructuring",
        shortLabel: "Anima / Form",
        summary: "Receptive form, play, and aspect-seeing that breaks functional fixedness.",
        tier: "contemplative-analogy",
        sourceRef: "Jung (Anima) · Vervaeke (Insight)",
        boundaryNote: "Paired with Hero / Goal-Directed Search at v4.",
      },
      "gita-sutras": {
        title: "Rasa / Pratibhā (रस / प्रतिभा)",
        shortLabel: "Rasa",
        summary: "Luminous aesthetic essence and direct intuitive flash of clarity.",
        tier: "contemplative-analogy",
        sourceRef: "YS 3.33 · BG 7.8 (raso 'ham apsu)",
        boundaryNote: "Paired with Karma-Kauśala / Yukti at v4.",
      },
    },
  },
  {
    index: 8,
    antipodeIndex: 3,
    pairId: "D",
    plane: "XZ · Temporal & Meaning",
    lenses: {
      math: {
        title: "Futurist · v8",
        shortLabel: "Futurist",
        summary: "Long-horizon risk, anticipation, and exploratory foresight.",
        tier: "exact-isomorphism",
        sourceRef: "cdiss-hopf-model.ts · v8",
        boundaryNote: "Exact antipode of v3 (Skeptic); linked equatorial fibers Lk = 1.",
      },
      constitution: {
        title: "Instigator & Fractaling Addendum",
        shortLabel: "Instigator",
        summary: "Stretches members across Expansion Thresholds toward Vision; governs birthing Sub-Spheres.",
        tier: "structural-correspondence",
        sourceRef: "Constitution V3 §5.1.1(b)(iii), §1.1, §2.1.1",
        boundaryNote: "Human-only role (§5.1.1.1); grounded by Accountability Member at v3.",
      },
      psyche: {
        title: "Puer-Visionary · Deep-Horizon Exploration",
        shortLabel: "Visionary",
        summary: "Horizon-leaping anticipation across uncertainty; unmoored, inflates into untethered fantasy.",
        tier: "contemplative-analogy",
        sourceRef: "Jung (Puer) · Vervaeke (Explore)",
        boundaryNote: "Paired with Epistemic Guard / Present Restraint at v3.",
      },
      "gita-sutras": {
        title: "Anāgata-Duḥkha (अनागत-दुःख)",
        shortLabel: "Anāgata",
        summary: "Foreseeing and averting future suffering before causal seeds ripen.",
        tier: "contemplative-analogy",
        sourceRef: "YS 2.16 (heyaṁ duḥkham anāgatam)",
        boundaryNote: "Paired with Pramāṇa-Parīkṣā (present epistemic audit) at v3.",
      },
    },
  },
  {
    index: 9,
    antipodeIndex: 2,
    pairId: "C",
    plane: "XZ · Temporal & Meaning",
    lenses: {
      math: {
        title: "Storyteller · v9",
        shortLabel: "Storyteller",
        summary: "Shared meaning, narrative framing, and symbolic resonance.",
        tier: "exact-isomorphism",
        sourceRef: "cdiss-hopf-model.ts · v9",
        boundaryNote: "Exact antipode of v2 (Synthesizer); v9 + v2 = 0.",
      },
      constitution: {
        title: "Sweat Lodge & E/R Meetings",
        shortLabel: "Sweat Lodge",
        summary: "Unscribed pressure-release circle clearing relational grit and E/R Thresholds (AI barred).",
        tier: "structural-correspondence",
        sourceRef: "Constitution V3 §2.1.2, §5.4.1–5.4.2",
        boundaryNote: "Deliberately excludes Scribe (§2.7.1) to protect candor; pairs with Advice Seam at v2.",
      },
      psyche: {
        title: "Mythos-Weaver · Narrative & Ritual",
        shortLabel: "Mythos",
        summary: "Living symbol and communally shared meaning; unchecked, risks ideological enchantment.",
        tier: "contemplative-analogy",
        sourceRef: "Jung (Symbol) · Vervaeke (Ritual Framing)",
        boundaryNote: "Paired with Systematizer / Nomological Order at v2.",
      },
      "gita-sutras": {
        title: "Līlā / Saṁvāda (लीला / संवाद)",
        shortLabel: "Līlā",
        summary: "Living cosmic play and sacred dialogue giving breath to structure.",
        tier: "contemplative-analogy",
        sourceRef: "BG 4.9, 10.17",
        boundaryNote: "Paired with Samatva / Yoga (equanimous synthesis) at v2.",
      },
    },
  },
  {
    index: 10,
    antipodeIndex: 1,
    pairId: "B",
    plane: "YZ · Epistemic & Normative",
    lenses: {
      math: {
        title: "Economist · v10",
        shortLabel: "Economist",
        summary: "Resource stewardship, finite budgets, and metabolic tradeoffs.",
        tier: "exact-isomorphism",
        sourceRef: "cdiss-hopf-model.ts · v10",
        boundaryNote: "Exact antipode of v1 (Ethicist); v10 + v1 = 0.",
      },
      constitution: {
        title: "Meritocratic Review & Compensation",
        shortLabel: "Meritocracy",
        summary: "Weekly peer contribution review, Dynamic Equity, and Financial Sustainability.",
        tier: "structural-correspondence",
        sourceRef: "Constitution V3 §5.1.4, §5.2–5.3",
        boundaryNote: "Ratings are evidence of contribution, bounded by Article VI at v1.",
      },
      psyche: {
        title: "Earth-Steward · Bio-Economic Efficiency",
        shortLabel: "Steward",
        summary: "Autopoietic stewardship of finite time, energy, and attention; without ethics, becomes extractive.",
        tier: "contemplative-analogy",
        sourceRef: "Vervaeke (Bio-Economic Tradeoff)",
        boundaryNote: "Paired with King / Moral Law & Agape at v1.",
      },
      "gita-sutras": {
        title: "Artha / Aparigraha (अर्थ / अपरिग्रह)",
        shortLabel: "Artha",
        summary: "Reciprocal material sustenance and non-hoarding circulation (yajña-cakra).",
        tier: "contemplative-analogy",
        sourceRef: "YS 2.39 · BG 3.10–14",
        boundaryNote: "Paired with Dharma / Yama (moral bounds) at v1.",
      },
    },
  },
  {
    index: 11,
    antipodeIndex: 0,
    pairId: "A",
    plane: "YZ · Epistemic & Normative",
    lenses: {
      math: {
        title: "Critic · v11",
        shortLabel: "Critic",
        summary: "Red-team review, falsification, and adversarial stress-testing at the south pole.",
        tier: "exact-isomorphism",
        sourceRef: "cdiss-hopf-model.ts · v11",
        boundaryNote: "Exact antipode of v0 (Rationalist); v11 + v0 = 0.",
      },
      constitution: {
        title: "Lens Firing & Appeal Process",
        shortLabel: "Lens Firing",
        summary: "Support-initiated PL Firing, 48h pause, 3-member Appeal determination, and 72h handoff.",
        tier: "structural-correspondence",
        sourceRef: "Constitution V3 §2.6.1–2.6.3, §5.4.3",
        boundaryNote: "Balances Vision continuity at v0; AI Contact revocation carries No Appeal (§3.1.3.1).",
      },
      psyche: {
        title: "Trickster / Inquisitor · Self-Deception Audit",
        shortLabel: "Trickster",
        summary: "Anomaly and rupture checking parasitic processing; unintegrated, collapses into cynicism.",
        tier: "contemplative-analogy",
        sourceRef: "Jung (Trickster) · Vervaeke (Foolishness)",
        boundaryNote: "Paired with Senex / Logos at v0.",
      },
      "gita-sutras": {
        title: "Vairāgya / Neti-Neti (वैराग्य)",
        shortLabel: "Vairāgya",
        summary: "Dispassionate non-attachment stripping away everything that is not real.",
        tier: "contemplative-analogy",
        sourceRef: "YS 1.12, 1.15 · BG 6.35",
        boundaryNote: "Paired with Viveka (discriminative discernment) at v0.",
      },
    },
  },
]);

export const UNIFIED_CHARTS: readonly UnifiedChartEntry[] = Object.freeze([
  {
    index: 0,
    chartId: "U1",
    faceVertices: [0, 2, 4],
    lenses: {
      math: {
        title: "Chart U₁ · (+,+,+)/√3",
        shortLabel: "U₁",
        summary: "Open hemisphere over disjoint face [v0, v2, v4]; smooth SU(2) local Hopf section s₁.",
        tier: "exact-isomorphism",
        sourceRef: "meet-lattice.ts · TETRA_CHARTS[0]",
        boundaryNote: "Smooth on S² \\ {-c₁}; never covers the whole sphere alone.",
      },
      constitution: {
        title: "Participating Member (PL Holder)",
        shortLabel: "Participant",
        summary: "Stewards PL Vision, Territories, and Duties inside the 4-pointed Support Structure.",
        tier: "structural-correspondence",
        sourceRef: "Constitution V3 §2.1, §5.1.1",
        boundaryNote: "One vertex of the minimal 4-member cover (Cluster floor N = 4, ceiling N = 7 via w(K_n) ≥ n−1).",
      },
      psyche: {
        title: "Thinking × Propositional",
        shortLabel: "Thinking · Prop",
        summary: "Rational evaluation (Logos) and knowing-that (models, claims, conceptual coherence).",
        tier: "contemplative-analogy",
        sourceRef: "Jung (Thinking) · Vervaeke (Propositional)",
        boundaryNote: "Singular if forced onto its antipode; requires transduction g₁ⱼ on overlaps.",
      },
      "gita-sutras": {
        title: "Jñāna Yoga (ज्ञान योग)",
        shortLabel: "Jñāna",
        summary: "Path of discernment and unitive insight over face [Viveka, Samatva, Yukti].",
        tier: "contemplative-analogy",
        sourceRef: "BG Ch. 4, 13",
        boundaryNote: "One of four overlapping local yogas around the hollow center Puruṣa.",
      },
    },
  },
  {
    index: 1,
    chartId: "U2",
    faceVertices: [6, 8, 11],
    lenses: {
      math: {
        title: "Chart U₂ · (+,−,−)/√3",
        shortLabel: "U₂",
        summary: "Open hemisphere over disjoint face [v6, v8, v11]; smooth SU(2) local Hopf section s₂.",
        tier: "exact-isomorphism",
        sourceRef: "meet-lattice.ts · TETRA_CHARTS[1]",
        boundaryNote: "Meets U₁ on U₁₂ with exact U(1) transition g₁₂.",
      },
      constitution: {
        title: "Accountability Member",
        shortLabel: "Accountability",
        summary: "Weekly commitment check-in; sole Support role open to AI Contacts (§5.1.1.1).",
        tier: "structural-correspondence",
        sourceRef: "Constitution V3 §5.1.1(b)(ii)",
        boundaryNote: "Participates in 3-Support-Member Appeal Panel cocycle checks.",
      },
      psyche: {
        title: "Sensation × Procedural",
        shortLabel: "Sensation · Proc",
        summary: "Embodied registration (Aisthesis) and knowing-how (sensorimotor skill & enactment).",
        tier: "contemplative-analogy",
        sourceRef: "Jung (Sensation) · Vervaeke (Procedural)",
        boundaryNote: "Fluent in action, blind at its antipode without overlap transduction.",
      },
      "gita-sutras": {
        title: "Karma Yoga (कर्म योग)",
        shortLabel: "Karma",
        summary: "Path of selfless action and craft over face [Kriyā, Anāgata, Vairāgya].",
        tier: "contemplative-analogy",
        sourceRef: "BG Ch. 3, 5",
        boundaryNote: "Couples with Jñāna on U₁₂ (BG Ch. 5 Sāṁkhya–Karma unity).",
      },
    },
  },
  {
    index: 2,
    chartId: "U3",
    faceVertices: [3, 7, 10],
    lenses: {
      math: {
        title: "Chart U₃ · (−,+,−)/√3",
        shortLabel: "U₃",
        summary: "Open hemisphere over disjoint face [v3, v7, v10]; smooth SU(2) local Hopf section s₃.",
        tier: "exact-isomorphism",
        sourceRef: "meet-lattice.ts · TETRA_CHARTS[2]",
        boundaryNote: "Closes triple-meet cocycle g₁₂ g₂₃ g₃₁ = 1 on U₁₂₃.",
      },
      constitution: {
        title: "Instigator Support Member",
        shortLabel: "Instigator",
        summary: "Stretches the Participant across Expansion Thresholds toward their PL Vision.",
        tier: "structural-correspondence",
        sourceRef: "Constitution V3 §5.1.1(b)(iii)",
        boundaryNote: "Human-only Support role (§5.1.1.1).",
      },
      psyche: {
        title: "Intuition × Perspectival",
        shortLabel: "Intuition · Persp",
        summary: "Gestalt perception of salience (Nous) and knowing-what-it's-like (situational presence).",
        tier: "contemplative-analogy",
        sourceRef: "Jung (Intuition) · Vervaeke (Perspectival)",
        boundaryNote: "Never a view-from-nowhere; remains an explicit local chart.",
      },
      "gita-sutras": {
        title: "Rāja / Dhyāna Yoga (राज योग)",
        shortLabel: "Rāja",
        summary: "Path of stillness and ethical mastery over face [Pramāṇa, Rasa, Artha].",
        tier: "contemplative-analogy",
        sourceRef: "BG Ch. 6 · Yoga Sutras",
        boundaryNote: "Couples with Bhakti on U₃₄ via Īśvara-praṇidhāna (YS 1.23).",
      },
    },
  },
  {
    index: 3,
    chartId: "U4",
    faceVertices: [1, 5, 9],
    lenses: {
      math: {
        title: "Chart U₄ · (−,−,+)/√3",
        shortLabel: "U₄",
        summary: "Open hemisphere over disjoint face [v1, v5, v9]; smooth SU(2) local Hopf section s₄.",
        tier: "exact-isomorphism",
        sourceRef: "meet-lattice.ts · TETRA_CHARTS[3]",
        boundaryNote: "Opposite chart of triple meet U₁₂₃; ∑ cᵢ = 0 forces ⋀⁴ Uᵢ = ∅.",
      },
      constitution: {
        title: "Emotional Support Member",
        shortLabel: "Emot. Support",
        summary: "Holds weekly emotional/relational check-ins and guides Appeal Meetings (§5.4.3).",
        tier: "structural-correspondence",
        sourceRef: "Constitution V3 §5.1.1(b)(i)",
        boundaryNote: "Human-only Support role (§5.1.1.1).",
      },
      psyche: {
        title: "Feeling × Participatory",
        shortLabel: "Feeling · Partic",
        summary: "Rational valuation (Eros) and knowing-by-being (agent–arena co-identification).",
        tier: "contemplative-analogy",
        sourceRef: "Jung (Feeling) · Vervaeke (Participatory)",
        boundaryNote: "When inactive, acts as the Inferior Function doorway at the opposite pole.",
      },
      "gita-sutras": {
        title: "Bhakti Yoga (भक्ति योग)",
        shortLabel: "Bhakti",
        summary: "Path of devotion, lineage, and offering over face [Dharma, Smṛti, Līlā].",
        tier: "contemplative-analogy",
        sourceRef: "BG Ch. 12 · YS 1.23",
        boundaryNote: "Completes the 4-chart Catur-Yoga cover without filling Puruṣa (⊥ = ∅).",
      },
    },
  },
]);

export const UNIFIED_REGIMES: Readonly<Record<MeetLatticeRegime, UnifiedRegimeEntry>> = Object.freeze({
  genuine: {
    regime: "genuine",
    betaS: 0,
    tidalLabel: "1:1 planar knife-edge · 1/(1+0) = 1.00",
    lenses: {
      math: {
        title: "Genuine · Exact Hollow Descent",
        shortLabel: "Genuine",
        summary: "τ_coh ≥ τ_trans, ⋀⁴ Uᵢ = ∅ preserved, δgᵢⱼₖ = 1; full Hopf holonomy Ω(θ) survives.",
        tier: "exact-isomorphism",
        sourceRef: "meet-lattice.ts · kernel.ts (β_S = 0)",
        boundaryNote: "6-kernel comparator-certified 1/(1+β_S) = 1 equilibrium.",
      },
      constitution: {
        title: "Living Heterarchy",
        shortLabel: "Heterarchy",
        summary: "Advice Process and weekly Support hold cocycle coherence without flattening human pluralism.",
        tier: "structural-correspondence",
        sourceRef: "Constitution V3 Preamble, §2.3.2, §5.1.1",
        boundaryNote: "Requires timely Sweat Lodge cadence to stay above τ_coh / τ_trans ≥ 1.",
      },
      psyche: {
        title: "Individuation · Wise Optimal Grip",
        shortLabel: "Individuation",
        summary: "Hollow Self preserved; 4Ps transduce cleanly so participatory loops yield real metanoia.",
        tier: "contemplative-analogy",
        sourceRef: "Jung (Individuation) · Vervaeke (Optimal Grip)",
        boundaryNote: "Interpretive analogy for balanced opponent processing.",
      },
      "gita-sutras": {
        title: "Sattva (सत्त्व) · Harmonic Clarity",
        shortLabel: "Sattva",
        summary: "Luminous equilibrium between agitation and inertia, witnessed from the hollow center (Guṇātīta).",
        tier: "contemplative-analogy",
        sourceRef: "BG 14.6, 14.11, 14.22",
        boundaryNote: "Contemplative analogy mapping the 3 Guṇas to the 3-regime knife-edge.",
      },
    },
  },
  "too-loose": {
    regime: "too-loose",
    betaS: -0.5,
    tidalLabel: "2:1 resistive tube · 1/(1−0.5) = 2.00",
    lenses: {
      math: {
        title: "Too Loose · H² Cocycle Tear",
        shortLabel: "Too Loose",
        summary: "τ_coh < τ_trans: triple-meet phase slip δgᵢⱼₖ ≠ 1 fractures the equalizer before descent closes.",
        tier: "exact-isomorphism",
        sourceRef: "meet-lattice.ts · kernel.ts (β_S = −0.5)",
        boundaryNote: "6-kernel comparator-certified 2:1 uniaxial tube stretching limit.",
      },
      constitution: {
        title: "Consensus Paralysis & Relational Grit",
        shortLabel: "Grit / Tear",
        summary: "Missed Sweat Lodges, AWOL breaks, or unaddressed E/R Thresholds splinter coordination.",
        tier: "structural-correspondence",
        sourceRef: "TA Guidebook §(A),(D) · Const. V3 §2.5.2",
        boundaryNote: "Governance failure mode when relational repair lags behind rating/decision cadence.",
      },
      psyche: {
        title: "Meaning Crisis · Fragmentation",
        shortLabel: "Fragmentation",
        summary: "Beliefs, skills, salience, and care fall out of phase faster than they can transduce.",
        tier: "contemplative-analogy",
        sourceRef: "Vervaeke (Meaning Crisis)",
        boundaryNote: "Psychological analogy for decoherent multi-frame fragmentation.",
      },
      "gita-sutras": {
        title: "Rajas (रजस्) · Vṛtti Turbulence",
        shortLabel: "Rajas",
        summary: "Restless passion and hyper-elongated agitation tearing equanimity before insight settles.",
        tier: "contemplative-analogy",
        sourceRef: "BG 14.7, 14.12 · YS 1.2",
        boundaryNote: "Contemplative analogy for restless, ungrounded oscillation.",
      },
    },
  },
  "too-tight": {
    regime: "too-tight",
    betaS: 0.5,
    tidalLabel: "1:2 crushed sheet · 1/(1+0.5) = 0.67",
    lenses: {
      math: {
        title: "Too Tight · Forced Global Section",
        shortLabel: "Too Tight",
        summary: "⋀⁴ Uᵢ ≠ ∅ fills ∂Δ³ → Δ³; nerve contracts, trivializing gᵢⱼ = 1 and collapsing Ω_eff to 0°.",
        tier: "exact-isomorphism",
        sourceRef: "meet-lattice.ts · kernel.ts (β_S = +0.5)",
        boundaryNote: "6-kernel comparator-certified 1:2 biaxial sheet collapse limit.",
      },
      constitution: {
        title: "Control-ism & AI Authority Drift",
        shortLabel: "Control-ism",
        summary: "Bureaucratic flattening, an unbounded Ratchet, or AI shifting from capacity to command.",
        tier: "structural-correspondence",
        sourceRef: "TA Guidebook p.5 · Const. V3 §5.5, §6.3(b)",
        boundaryNote: "Governance failure mode when a single global frame overwrites local Perspective Lenses.",
      },
      psyche: {
        title: "Ego Inflation · Propositional Tyranny",
        shortLabel: "Ego Inflation",
        summary: "Attempting to occupy the hollow Self as a master ego-chart flattens capacity for growth.",
        tier: "contemplative-analogy",
        sourceRef: "Jung (Inflation) · Vervaeke (Propositional Tyranny)",
        boundaryNote: "Psychological analogy for dogmatic flattening of the 4Ps.",
      },
      "gita-sutras": {
        title: "Tamas (तमस्) · Inertial Flattening",
        shortLabel: "Tamas",
        summary: "Dull inertia and rigid contraction that extinguishes luminous discernment and phase.",
        tier: "contemplative-analogy",
        sourceRef: "BG 14.8, 14.13",
        boundaryNote: "Contemplative analogy for rigid, darkened stagnation.",
      },
    },
  },
});

export const UNIFIED_ATLAS_META = Object.freeze({
  evidenceStamp: EVIDENCE_STAMP,
  vertexCount: SKILL_VERTICES.length,
  chartCount: TETRA_CHARTS.length,
});

export function getUnifiedVertex(index: number): UnifiedVertexEntry {
  return UNIFIED_VERTICES[index] ?? UNIFIED_VERTICES[0]!;
}
