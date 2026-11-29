/** Researcher-supplied prose; these records do not instantiate theorem evaluators. */
export interface AnalyticalResearchResult {
  readonly id: string;
  readonly number: number;
  readonly title: string;
  readonly technicalTitle: string;
  readonly formula: string;
  readonly explanation: string;
  readonly analogy: string;
  readonly scopeNote: string;
  readonly evidenceNeeded: readonly string[];
}

export const RESEARCH_INTRO: readonly string[] = Object.freeze([
  "Once you have a sharp, uncheated view of colliding smoke rings, the next question is simple: what actually stops a swirling system from tearing itself apart—and what shortcuts secretly fail?",
  "To find out, this research splits into two parallel tracks running side-by-side:",
  "The Rules on Paper (Analytical Theory, checked against real data): Prove with airtight logic what can and cannot hold—and test every proof directly against the saved high-energy simulation runs.",
  "Real 3D Space (Breaking Perfect Symmetry): Stop pretending the rings stay perfectly circular, let real 3D wobbles and ripples enter from every direction, and race the full 3D reality head-to-head against the idealized symmetric version.",
  "Here is what each piece means in plain English—and why it mirrors the exact same human story.",
]);

export const RESEARCH_STATUS_NOTE =
  "The researcher’s account is presented in full, with its human analogies. Related Module 30/31 Lean statements and their published receipt are now linked in the main instrument’s Sources panel. Exact proof or audit records for these five newest frontier claims remain to be connected. The 3D track describes a parallel testing program; its interactive mode shapes illustrate geometry, while full 3D data remains a separate input.";

export const ANALYTICAL_RESULTS: readonly AnalyticalResearchResult[] = Object.freeze([
  Object.freeze({
    id: "rings-radial-weight-barrier",
    number: 1,
    title: "Changing your magnifying lens can’t beat the geometry",
    technicalTitle: "The universal radial-weight barrier",
    formula: "sup Peᵣ⁺ = 2",
    explanation:
      "When mathematicians try to prove a swirling fluid stays safe, they often invent clever weighting lenses—paying extra attention near the center and less further out. Earlier, one family of lenses hit a hard ceiling of 2. This new proof shows that no matter what smooth weighting lens you invent across an infinite set of possibilities, you can never get past 2.",
    analogy:
      "You cannot fix a broken structure just by re-weighting how you look at it. Spinning the framing, changing the angle, or translating the same claim into thirteen languages never pushes past the hard limit of what the underlying record actually holds.",
    scopeNote:
      "The reported 2 is the optimal threshold attainable by the stated radial-weight method. It is not a universal upper bound on physical Péclet numbers; the admissible weight class and endpoint convention belong to the theorem statement.",
    evidenceNeeded: Object.freeze([
      "The exact definition of Peᵣ⁺, the admissible radial weights and the quantified optimization statement.",
      "The proof of optimality, strict/equality endpoint treatment and any matching formal declaration.",
    ]),
  }),
  Object.freeze({
    id: "rings-reciprocal-energy-concavity",
    number: 2,
    title: "The right container calms spin without banning motion",
    technicalTitle: "The 1/F-concavity criterion for swirl-weighted energy",
    formula: "Γ ↦ 1/F(Γ) is concave",
    explanation:
      "Swirl rides along with moving water like dye in a river. Instead of pretending spin doesn’t exist, this result finds the exact mathematical shape a weighting container F(Γ) must have (its reciprocal 1/F must bend like an arch, concave) so the chaotic pushing term cancels out cleanly and the spinning energy naturally settles down rather than amplifying itself.",
    analogy:
      "You don’t make a high-energy room safe by demanding everyone stop having intensity or charisma. You build a written container shaped specifically so that whenever energy spikes, the rules absorb the load and pull the room back to balance instead of letting one person’s momentum snowball.",
    scopeNote:
      "Reciprocal concavity is a condition on the stated Γ-domain with positive F. The energy conclusion also uses the source’s regularity, equation and boundary hypotheses.",
    evidenceNeeded: Object.freeze([
      "The Γ-domain, positive weight F, regularity assumptions and exact swirl-weighted energy functional.",
      "The transport/diffusion identity, boundary terms and hypotheses under which the reported cancellation or dissipation follows.",
    ]),
  }),
  Object.freeze({
    id: "rings-threshold-truncation-obstruction",
    number: 3,
    title: "Chopping off the timeline breaks the proof",
    technicalTitle: "A finite-energy counterexample to threshold truncation",
    formula: "c_R ∈ [2/5, 1/2)",
    explanation:
      "A famous mathematical method (De Giorgi–Nash–Moser truncation) tries to judge whether a system is safe by slicing off everything below a high cutoff and inspecting only the sharpest spikes above the line. This track built a concrete, real-energy counterexample where pure inward flow defeats that shortcut.",
    analogy:
      "Truncating the history breaks the truth. If you slice off years of context and stare only at the moments a conversation crossed a loud threshold—like pinning a whole story to one sharp text message—you miss the real flow that fed into it, and your shortcut proves the wrong thing.",
    scopeNote:
      "The mathematical cutoff is in field amplitude; the timeline is the human analogy. The reported obstruction concerns the specified threshold-truncation closure, not De Giorgi–Nash–Moser methods as a whole.",
    evidenceNeeded: Object.freeze([
      "The cutoff functional, proposed closure and source definition of c_R.",
      "The explicit inward-flow counterexample, its finite-energy/admissibility checks and the stated parameter range.",
    ]),
  }),
  Object.freeze({
    id: "rings-outflow-cone-constants",
    number: 4,
    title: "Measure the actual pushback, don’t guess",
    technicalTitle:
      "Exact 5D Biot–Savart outflow cones: exact upper bound and flat-sheet lower floor",
    formula: "12√5/125 ; 256/(343√7)",
    explanation:
      "In fluid physics, every spinning ribbon in the tank pulls and pushes on every other point (the Biot–Savart law). Instead of waving hands and hoping the fluid naturally pushes itself out of trouble, this proof calculates the exact geometry of that pushback—nailing down both a hard ceiling (12√5/125) and a guaranteed flat-sheet floor (256/(343√7)).",
    analogy:
      "Don’t rely on stage optimism—“with luck, we’ll get there from where we are.” Measure the exact mechanism of pushback built into the room: what is the ceiling on what goodwill alone can do, and what is the guaranteed floor when a written structure actually holds its shape?",
    scopeNote:
      "Keep the reported upper-bound quantity and flat-sheet quantity in their separate source normalizations. Their values are approximately 0.214663 and 0.282096 respectively, so they do not form a single lower–upper interval.",
    evidenceNeeded: Object.freeze([
      "The five-dimensional Biot–Savart operator, cone geometry, field/source class and measure.",
      "A separate quantity, normalization and inequality statement for each constant, together with the flat-sheet construction.",
    ]),
  }),
  Object.freeze({
    id: "rings-pressure-head-checkpoints",
    number: 5,
    title: "Audit the ledger at full heat",
    technicalTitle: "Axial pressure-head identities checked directly on saved checkpoints",
    formula: "ReΓ = 21,651–86,602",
    explanation:
      "An “identity” is an exact conservation ledger—adding up pressure and spin all the way down the center line so nothing can quietly vanish. Crucially, instead of leaving those formulas on a chalkboard, the work audited them directly against the raw saved simulation checkpoints as the energy climbed fourfold.",
    analogy:
      "Principles preached in a calm podcast studio mean nothing until you run the full accounting ledger against the real receipts under maximum pressure—and check whether the numbers still balance when the heat goes up.",
    scopeNote:
      "This is the reported checkpoint-audit range. It is separate from the earlier planned ReΓ = 43,301 and 86,603 runs; the checkpoint artifacts and identity residuals remain to be imported.",
    evidenceNeeded: Object.freeze([
      "The exact axial pressure-head identities, normalization and treatment of boundary/integration terms.",
      "Checkpoint/run hashes, fields and times, residual norms, numerical error estimates and convergence records across the reported range.",
    ]),
  }),
]);

export const THREE_D_TRACK = Object.freeze({
  title: "What Happens When Real 3D Enters the Room",
  technicalTitle: "3D non-axisymmetric modes m = 1 → 64+ and head-to-head 3D simulation",
  explanation: Object.freeze([
    "A 2D slice spun around a center line assumes perfect circular symmetry—like a closed echo chamber where every angle around the circle agrees identically. Track 2 asks what happens when you open the door to real three-dimensional life: testing every kind of sideways ripple around the ring—from a broad 1-wave wobble (m = 1) all the way to 64+ fine ripples—and running a full, uncheated 3D simulation head-to-head against the perfectly symmetric version.",
    "Often in real fluids, thin sheets that look threatening inside a perfectly symmetric bubble cannot survive 3D reality: real sideways waves ripple across them, break up the concentrated pinch, and let natural viscosity resolve them.",
  ]),
  analogy:
    "A closed narrative only feels airtight inside a symmetric echo chamber where nobody breaks rank. The moment you let full 3D reality into the room—independent witnesses, outside control checks, open transcripts, and questions arriving from every angle—either a structure is strong enough to hold up in three dimensions, or the thin sheet ripples apart on contact.",
  scopeNote:
    "This track describes non-axisymmetric testing and full 3D comparison; no stability measurements or 3D DNS fields were supplied with the passage. The nonlinear stability and regularization outcome remains a question for measured evolution.",
});

export const RESEARCH_CONCLUSION =
  "Put both tracks together and the method is identical in fluids and in human affairs: prove the hard limits on paper, audit the ledger against the raw receipts under real load, and test whether the shape actually survives once you let full 3D reality into the room.";
