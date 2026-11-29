/** Source status belongs to a claim, not to its rendered appearance. */
export type SourceStatus =
  | "source-inspected"
  | "user-reported"
  | "analytical-calibration"
  | "awaiting-source"
  | "awaiting-data";

export interface SourceRecord {
  readonly id: string;
  readonly title: string;
  readonly status: SourceStatus;
  readonly url: string | null;
  readonly detail: string;
}

export const SOURCE_STATUS_LABELS: Readonly<Record<SourceStatus, string>> = Object.freeze({
  "source-inspected": "Source inspected",
  "user-reported": "Reported by the researcher",
  "analytical-calibration": "Analytical calibration",
  "awaiting-source": "Exact source import pending",
  "awaiting-data": "Data import pending",
});

export const INSPECTED_RESEARCH_REVISION = "8172db7ad5299240920ae89214a11a05fe46136a";
const RESEARCH_BASE = `https://github.com/jedisherpa/math-paulcooperai-com/blob/${INSPECTED_RESEARCH_REVISION}`;

export const SOURCE_RECORDS: readonly SourceRecord[] = Object.freeze([
  Object.freeze({
    id: "ns-inspected-receipt",
    title: "Inspected Navier–Stokes receipt · 30 modules / 316 declarations",
    status: "source-inspected" as const,
    url: `${RESEARCH_BASE}/public/lean/navier-stokes/VERIFICATION.json`,
    detail: "This pinned receipt records PASS on Lean 4.35.0, with the three standard listed axioms and no forbidden hits. Its source was inspected; the build was not rerun here. It predates the reported Module 30 update.",
  }),
  Object.freeze({
    id: "ns-inspected-manifest",
    title: "Inspected source and declaration map",
    status: "source-inspected" as const,
    url: `${RESEARCH_BASE}/public/lean/navier-stokes/README.md`,
    detail: "The accessible snapshot contains 29 domain modules plus the root bundle. Its last domain module is ClayFourEscapeHatchesAndPiolaIdentity. A module count alone does not identify the hypotheses of a displayed result.",
  }),
  Object.freeze({
    id: "module30-reported-build",
    title: "Reported Module 30 build · 31 modules / 322 declarations",
    status: "user-reported" as const,
    url: null,
    detail: "Paul reports that the authoritative Lean 4.35.0 check passed 31 Navier–Stokes modules and 322 audited declarations, and that the staged site has 84 modules, 1,643 declarations and 80,913 lines. Those newer files and their receipt have not been inspected in this implementation.",
  }),
  Object.freeze({
    id: "h3-reported-frontier",
    title: "Module 30 / H3-NearAxis analytical frontier",
    status: "user-reported" as const,
    url: null,
    detail: "The researcher reports the exact 5D biharmonic Neyman–Pearson bathtub, exponential time-integrated shell cap and unconditional Kelvin–Lamb capacity inequality 2p + c_R ≤ 1. The exact definitions and claim-to-declaration mapping still need importing. This record does not claim that every frontier assertion is a Lean theorem.",
  }),
  Object.freeze({
    id: "rings-radial-weight-barrier",
    title: "Reported optimal radial-weight threshold",
    status: "user-reported" as const,
    url: null,
    detail: "The supplied Testing the Rings from Every Angle narrative reports sup Peᵣ⁺ = 2 as the optimal threshold over the stated smooth radial-weight class. This is a limitation of that method, not a universal physical Péclet bound. The exact weight class, quantifiers and endpoint statement are source inputs.",
  }),
  Object.freeze({
    id: "rings-reciprocal-energy-concavity",
    title: "Reported reciprocal-concavity energy criterion",
    status: "user-reported" as const,
    url: null,
    detail: "The researcher reports a swirl-weighted energy criterion based on concavity of Γ ↦ 1/F(Γ). Its Γ-domain, positivity and regularity of F, energy identity, boundary terms and solution hypotheses must accompany the exact source statement.",
  }),
  Object.freeze({
    id: "rings-threshold-truncation-obstruction",
    title: "Reported finite-energy threshold-truncation obstruction",
    status: "user-reported" as const,
    url: null,
    detail: "The narrative reports an inward-flow finite-energy counterexample with c_R ∈ [2/5, 1/2) to the specified threshold-truncation closure. The cutoff is in field amplitude; the timeline language is the human analogy. The report does not invalidate De Giorgi–Nash–Moser methods as a whole.",
  }),
  Object.freeze({
    id: "rings-outflow-cone-constants",
    title: "Reported 5D outflow-cone and flat-sheet constants",
    status: "user-reported" as const,
    url: null,
    detail: "The supplied account gives 12√5/125 for an upper-bound quantity and 256/(343√7) for a flat-sheet quantity. These are retained with separate source definitions and normalizations. Numerically they are about 0.214663 and 0.282096, so they cannot be a common lower–upper interval in the stated order.",
  }),
  Object.freeze({
    id: "rings-pressure-head-checkpoints",
    title: "Reported axial pressure-head checkpoint audits",
    status: "user-reported" as const,
    url: null,
    detail: "The researcher reports audits of axial pressure-head identities on saved ReΓ = 21,651–86,602 checkpoints. The exact identities, checkpoint artifacts, residuals and convergence evidence have not been imported. This reported audit range is separate from the earlier planned 43,301 / 86,603 target configurations.",
  }),
  Object.freeze({
    id: "rings-three-dimensional-track",
    title: "Reported non-axisymmetric and full 3D comparison track",
    status: "user-reported" as const,
    url: null,
    detail: "The narrative describes m = 1 through 64+ azimuthal modes and full 3D comparison with the axisymmetric evolution. No stability spectrum, mode-growth measurements or 3D DNS fields accompanied the passage. The browser shows geometric mode shapes; viscous regularization would require evidence from the nonlinear evolution.",
  }),
  Object.freeze({
    id: "sphere-azimuthal-illustration",
    title: "Smooth azimuthal pattern on the existing five-dimensional sphere",
    status: "analytical-calibration" as const,
    url: null,
    detail: "The additive color layer evaluates the specified illustrative function H_m(x) = ε Re[e^(iφ)((x₁ + i x₂)/R)^m] at true five-dimensional coordinates. Its slice peak is ε(ρ/R)^m, with ρ² = R² − x₄² − x₅². It preserves the sphere, cap and integrals. Pattern intensity is not a physical radial displacement, velocity field, measured instability or claimed frontier theorem.",
  }),
  Object.freeze({
    id: "free-space-calibration",
    title: "Five-dimensional free-space calibration",
    status: "analytical-calibration" as const,
    url: "https://dml.cz/bitstream/handle/10338.dmlcz/702226/Equadiff_04-1979-1_35.pdf",
    detail: "The implemented benchmark uses Δ = Σ ∂²/∂x_j² on R⁵, Φ₅(x) = 1/(16π²|x|), and dx = r⁴ dr dσ₄. Its shell-cap integral and finite weighted threshold selection are calibration cases. They do not instantiate the newly reported capacity theorem.",
  }),
  Object.freeze({
    id: "kelvin-calibration",
    title: "Polyharmonic Kelvin identity reference",
    status: "analytical-calibration" as const,
    url: "https://users.mai.liu.se/vlama82/pdf/Polyharm30.pdf",
    detail: "For the free-space R⁵ convention, the biharmonic Kelvin transform has field weight |x|⁻¹ and operator weight |x|⁻⁹. This reference does not define the researcher's Kelvin–Lamb capacity or supply p and c_R.",
  }),
  Object.freeze({
    id: "capacity-source-handoff",
    title: "Capacity evaluator · exact definitions pending",
    status: "awaiting-source" as const,
    url: null,
    detail: "No target capacity evaluator is connected. p and c_R are not inferred from the picture or chosen to enforce the bound. Imported values are observations with an arithmetic margin, never a proof or certified enclosure.",
  }),
  Object.freeze({
    id: "multi-ring-amr-targets",
    title: "Reported multi-ring / 2D AMR simulation targets",
    status: "user-reported" as const,
    url: null,
    detail: "The researcher reports an upgrade to a multi-focus strictly odd C∞ tensor map with nested 2D AMR, targeting ReΓ = 43,301 at ν = 5×10⁻⁶ and ReΓ = 86,603 at ν = 2.5×10⁻⁶. The stated dissipation is physical νΔ₅ in the source-defined reduced equations, with stopping targets of viscous merger or a grid-converged boundary. These are reported targets, not completed DNS results; map symmetry does not assign parity to every field.",
  }),
  Object.freeze({
    id: "ring-cluster-dns",
    title: "High-Reynolds-number ring-cluster DNS comparison",
    status: "awaiting-data" as const,
    url: null,
    detail: "The pending high-Re multi-ring DNS track is separate from the analytical and formal records. No field snapshots, mesh maps/Jacobians, refinement masks or convergence evidence have been imported. The bundled JSON remains an illustrative format fixture, not a simulation result. Preset parameter values do not constitute a completed run.",
  }),
]);

export interface ReportedScaling {
  readonly id: string;
  readonly title: string;
  readonly formula: string;
  readonly status: "user-reported";
  readonly detail: string;
}

export const REPORTED_SCALINGS: readonly ReportedScaling[] = Object.freeze([
  Object.freeze({
    id: "ring-shedding",
    title: "Single-ring shedding prediction",
    formula: "Peᵣ* ≈ 0.00774 ReΓ⁴",
    status: "user-reported" as const,
    detail: "Approximate coefficient transcribed from the researcher. The circulation convention, two-radius geometry and applicability regime require the analytical source. This curve is not fitted to imported rows.",
  }),
  Object.freeze({
    id: "wall-bleed",
    title: "Bleed-onset relative scale",
    formula: "R_BL / √(ν τ_BL) ∝ ReΓ¹ᐟ²",
    status: "user-reported" as const,
    detail: "The evaluator compares √(ReΓ/ReΓ,ref), assuming the same proportionality constant and normalization in both cases. It does not produce an absolute boundary-layer radius.",
  }),
  Object.freeze({
    id: "wall-turnover",
    title: "Turnover-radius relative scale",
    formula: "r_turn ∼ ν^(2/β*)",
    status: "user-reported" as const,
    detail: "The evaluator compares (ν/ν_ref)^(2/β*) for a supplied fixed nonzero β*, common prefactor and common normalization. No time trajectory or dimensional length follows from this ratio alone.",
  }),
  Object.freeze({
    id: "core-peclet",
    title: "Predicted approximate core comparison band",
    formula: "Peᵣ,core ≈ 55–85",
    status: "user-reported" as const,
    detail: "This is the researcher's reported approximate comparison band, not measured data or an exact universal switch. It is distinct from both the shedding threshold Peᵣ* and one-sided outflow.",
  }),
  Object.freeze({
    id: "one-sided-outflow",
    title: "One-sided outflow condition",
    formula: "P_out = r max(uᵣ, 0) / ν < 2",
    status: "user-reported" as const,
    detail: "The numerical diagnostic preserves the sign of the supplied radial velocity before taking its positive part; ν must be positive. Equality is the boundary. A pointwise numerical value does not establish the source's full space-time condition or log-weighted closure.",
  }),
]);

export const REPORTED_CORE_PECLET_BAND = Object.freeze({
  lower: 55,
  upper: 85,
  status: "user-reported" as const,
  label: "Reported approximate prediction · not DNS measurements",
});

export interface TargetDefinitionStatus {
  readonly id: string;
  readonly title: string;
  readonly status: "awaiting-source";
  readonly detail: string;
}

export const TARGET_DEFINITION_STATUS: readonly TargetDefinitionStatus[] = Object.freeze([
  Object.freeze({ id: "five-dimensional-domain", title: "Target domain and operator", status: "awaiting-source" as const, detail: "Import the exact five-dimensional domain, physical-to-analytical map, operator, boundary conditions and kernel normalization. The R⁵ calibration is a declared independent case." }),
  Object.freeze({ id: "target-selector", title: "Selector and time-integrated shell cap", status: "awaiting-source" as const, detail: "Import the objective, measure, constraint, tie convention, exponential weight, interval and fixed/adaptive selector convention." }),
  Object.freeze({ id: "target-p", title: "Definition of p", status: "awaiting-source" as const, detail: "No identification with cap fraction, probability, physical pressure or a scaling exponent is assumed." }),
  Object.freeze({ id: "target-cr", title: "Definition of c_R and capacity", status: "awaiting-source" as const, detail: "Import the capacity functional, admissible class, normalization and relation to R. Older uppercase C_R constants are not substituted." }),
  Object.freeze({ id: "target-quantifiers", title: "Theorem scope and declaration mapping", status: "awaiting-source" as const, detail: "Import the statement, quantifiers, hypotheses, proof dependencies and matching Module 30 receipt. A sampled margin is not a universal certificate." }),
]);
