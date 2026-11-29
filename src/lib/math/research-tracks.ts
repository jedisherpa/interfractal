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
  "Once you have a sharp, uncheated view of colliding smoke rings, the next question is simple: what actually stops a swirling system from tearing itself apart—and what famous mathematical shortcuts secretly fail when pushed to the limit?",
  "To find out, this research splits into two parallel tracks running side by side:",
  "The Rules on Paper (Analytical Theory, checked against real data): Prove with airtight logic what can and cannot hold—and test every conservation law directly against saved high-energy simulation checkpoints.",
  "Real 3D Space (Breaking Perfect Symmetry): Stop pretending the rings stay perfectly circular, let real three-dimensional wobbles and ripples enter from every direction, and test the full 3D reality head-to-head against the idealized symmetric version.",
  "Here is what each piece means in plain, relatable English—and why the geometry of fluids mirrors the exact same human story.",
]);

export const RESEARCH_STATUS_NOTE =
  "The researcher’s account is presented in full, with its human analogies and physical intuition. Related Module 30/31 Lean statements and their published PASS receipt are linked in the main instrument’s Sources panel. Exact proof or audit records for these five newest frontier claims remain to be connected. The 3D track describes a parallel testing program; its interactive mode shapes illustrate exact five-dimensional and toroidal geometry, while full 3D simulation data remains a separate input.";

export const ANALYTICAL_RESULTS: readonly AnalyticalResearchResult[] = Object.freeze([
  Object.freeze({
    id: "rings-radial-weight-barrier",
    number: 1,
    title: "Changing your magnifying lens can’t beat the geometry",
    technicalTitle: "The universal radial-weight barrier",
    formula: "sup Peᵣ⁺ = 2",
    explanation:
      "The outward radial Péclet number (Peᵣ⁺) compares how fast fluid pushes outward against how fast natural viscosity smooths that push away. When mathematicians try to prove a swirling fluid core stays safe, they often invent clever radial weighting lenses—paying extra attention near the center axis and less further out. Earlier, one specific family of power-law lenses (proven in Module 30 Theorem 64) hit a hard ceiling at 2. This reported frontier proof shows that no matter what smooth radial weighting lens you invent across an infinite set of possibilities, the method itself can never push its safety threshold past 2.",
    analogy:
      "You cannot fix a broken structure just by re-weighting how you look at it. Spinning the framing, changing the camera lens, or translating the same claim into thirteen languages never pushes past the hard limit of what the underlying record actually holds.",
    scopeNote:
      "The reported 2 is the optimal threshold attainable by the stated radial-weight proof method. It is not a universal upper bound on physical Péclet numbers in a fluid; the admissible weight class, quantifiers, and endpoint convention belong to the theorem statement.",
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
      "Swirl (circulation Γ) rides along with moving water like dye in a river. If you measure energy with the wrong weighting function, the fluid’s own motion creates runaway extra terms in your energy balance. Instead of pretending spin doesn’t exist, this reported criterion finds the exact geometric shape a positive weighting container F(Γ) must have: its reciprocal 1/F(Γ) must bend downward like a stone arch (concave, so every straight chord lies beneath the curve). When that arch condition holds, the chaotic pushing term cancels cleanly and the weighted spinning energy naturally settles rather than amplifying itself.",
    analogy:
      "You don’t make a high-energy room safe by demanding everyone stop having intensity or charisma. You build a written container shaped specifically so that whenever energy spikes, the arch of the rules absorbs the load and pulls the room back to balance instead of letting one person’s momentum snowball.",
    scopeNote:
      "Reciprocal concavity is a condition on the stated Γ-domain with positive F (for smooth F, equivalent to F·F″ ≥ 2(F′)²). The energy conclusion also uses the source’s regularity, governing equation, and boundary hypotheses.",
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
      "A classic mathematical method (De Giorgi–Nash–Moser amplitude truncation) tries to judge whether a spiky field is safe by slicing off everything below a high amplitude cutoff k—keeping only the tallest mountain peaks (q − k)₊ above the line. This track reports a concrete, finite-energy counterexample with radius-scaling exponent c_R between 2/5 and 1/2 where pure inward flow defeats that closure shortcut, because the discarded quieter values below the cutoff carry the inward transport that feeds the peak.",
    analogy:
      "Truncating the history breaks the truth. If you slice off years of context and stare only at the moments a conversation crossed a loud threshold—like pinning a whole story to one sharp text message—you miss the real inward current that fed into it, and your shortcut proves the wrong thing.",
    scopeNote:
      "The mathematical cutoff q ↦ (q − k)₊ is in spatial field amplitude; the timeline is the human analogy. The reported obstruction concerns the specified threshold-truncation closure, not De Giorgi–Nash–Moser methods as a whole.",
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
      "In fluid physics, every spinning vortex ribbon pulls and pushes on every other point across the tank (the Biot–Savart law, just like magnetic fields around electric currents). Instead of waving hands and hoping the fluid naturally pushes itself out of trouble, this analysis calculates the exact five-dimensional cone geometry of that pushback—nailing down two distinct exact constants: 12√5/125 (about 0.214663) for an upper-bound cone quantity, and 256/(343√7) (about 0.282096) for a flat-sheet floor quantity.",
    analogy:
      "Don’t rely on stage optimism—“with luck, we’ll get there from where we are.” Measure the exact mechanism of pushback built into the room: what is the hard ceiling on what goodwill alone can do, and what is the guaranteed floor when a flat, written structure actually holds its shape?",
    scopeNote:
      "Keep the reported upper-bound quantity and flat-sheet quantity in their separate source normalizations. Numerically they are approximately 0.214663 and 0.282096 respectively; because the second number is larger than the first, they measure two distinct quantities and do not form a single lower–upper interval.",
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
      "An axial pressure-head identity is an exact double-entry conservation ledger—adding up pressure head and swirl terms all the way down the centerline so nothing can quietly vanish. Crucially, instead of leaving those formulas on a chalkboard, the researcher reports auditing them directly against raw saved simulation checkpoints as the circulation Reynolds number (ReΓ, total ring spin divided by viscosity) climbed fourfold from 21,651 to 86,602.",
    analogy:
      "Principles preached in a calm podcast studio mean nothing until you run the full accounting ledger against the real receipts under maximum pressure—and check whether the numbers still balance when the heat goes up fourfold.",
    scopeNote:
      "This is the reported checkpoint-audit range. It is separate from the earlier planned ReΓ = 43,301 and 86,603 target runs; the checkpoint artifacts, exact identity expressions, and residual norms remain to be imported into the comparison panel.",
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
    "A 2D slice spun around a centerline assumes perfect circular symmetry—like a closed echo chamber where every angle around the circle agrees identically. Track 2 asks what happens when you open the door to real three-dimensional life: testing every kind of sideways ripple around the ring—from a broad 1-wave tilt (m = 1) and a 4-petal clover (m = 4) all the way to 64+ fine ripples—and running a full, uncheated 3D simulation head-to-head against the perfectly symmetric version.",
    "Often in real fluids, thin sheets that look threatening inside a perfectly symmetric bubble cannot survive 3D reality: real sideways waves ripple across the sheet, break up the concentrated pinch, and let natural viscosity resolve the energy.",
  ]),
  analogy:
    "A closed narrative only feels airtight inside a symmetric echo chamber where nobody breaks rank. The moment you let full 3D reality into the room—independent witnesses, outside control checks, open transcripts, and questions arriving from every angle—either a structure is strong enough to hold up in three dimensions, or the thin sheet ripples apart on contact.",
  scopeNote:
    "This track describes non-axisymmetric testing and full 3D comparison; no stability measurements or 3D DNS fields were supplied with the passage. The browser’s interactive mode shapes illustrate exact angular geometry, while the nonlinear stability and regularization outcome remains a question for measured fluid evolution.",
});

export const RESEARCH_CONCLUSION =
  "Put both tracks together and the method is identical in fluids and in human affairs: prove the hard limits on paper, audit the conservation ledger against raw receipts under real load, and test whether the shape actually survives once you let full 3D reality into the room.";
