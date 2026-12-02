import { LEAN_EVIDENCE_BUNDLE } from "./lean-evidence.ts";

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

export const INSPECTED_RESEARCH_REVISION = LEAN_EVIDENCE_BUNDLE.revision;
const RESEARCH_BASE = "https://math.paulcooper.ai/lean/navier-stokes";
const MODULE_31_SOURCE = `${RESEARCH_BASE}/F02NavierStokes/AxisymmetricCapacitySheddingAndOutflowBarriers.lean`;

export const SOURCE_RECORDS: readonly SourceRecord[] = Object.freeze([
  Object.freeze({
    id: "ns-inspected-receipt",
    title: "v2 Cold-Verified Lean 4.35.0 Corpus · 151 modules / 10,655 kernel proofs / 6-kernel comparator",
    status: "source-inspected" as const,
    url: LEAN_EVIDENCE_BUNDLE.preprintsUrl,
    detail:
      "Cold rebuild from scratch with zero cached .olean files, working in-kernel Lean.collectAxioms, SHA-256 file fingerprints, and zero local paths: 151/151 modules, 153,804 lines, 3,042 named theorems, 10,655 kernel proofs, 0 sorry, 0 custom axioms. Three flagship theorems passed all 6 kernels of `lake comparator --paranoid` (41,620 declarations) against official Mathlib. Honestly scoped: no open Millennium Prize Problem solved; accompanied by an open 26-run pure-viscosity 192³ DNS dataset.",
  }),
  Object.freeze({
    id: "ns-inspected-manifest",
    title: "Inspected source and declaration map",
    status: "source-inspected" as const,
    url: LEAN_EVIDENCE_BUNDLE.manifestUrl,
    detail:
      "The bundled evidence retains complete Modules 30 and 31, their published receipt, axiom audit and original check script, with byte counts and hashes. The walkthrough maps each recovered result to a named declaration and its assumptions. This selected-source bundle is not a standalone Lean build environment.",
  }),
  Object.freeze({
    id: "module30-reported-build",
    title: "Earlier Module 30 report · superseded source baseline",
    status: "user-reported" as const,
    url: LEAN_EVIDENCE_BUNDLE.receiptUrl,
    detail:
      "Paul's earlier report gave 31 modules / 322 audited declarations and a sitewide 84 / 1,643 inventory. The subsequently recovered Module 31 publication now has an inspected 32-module / 329-entry Navier–Stokes receipt. These are different source revisions; the current receipt is the walkthrough's baseline.",
  }),
  Object.freeze({
    id: "h3-reported-frontier",
    title: "Recovered H3-NearAxis source · Modules 30 and 31",
    status: "source-inspected" as const,
    url: MODULE_31_SOURCE,
    detail:
      "Module 31 Theorems 70 and 71 supply the 5D bathtub, exponential shell estimates and the aspect-ratio-free exponent ceiling 2p + c_R ≤ 1. Their actual hypotheses are retained in the evidence cards: the capacity ceiling assumes growth, radius, logarithmic aspect-factor and uniform capacity-integral bounds. Here p and c_R are scaling exponents. The five newest narrative claims and DNS audits retain separate source statuses.",
  }),
  Object.freeze({
    id: "rings-radial-weight-barrier",
    title: "Reported optimal radial-weight threshold",
    status: "user-reported" as const,
    url: null,
    detail:
      "The supplied Testing the Rings from Every Angle narrative reports sup Peᵣ⁺ = 2 as the optimal threshold over the stated smooth radial-weight class. This is a limitation of that method, not a universal physical Péclet bound. The exact weight class, quantifiers and endpoint statement are source inputs.",
  }),
  Object.freeze({
    id: "rings-reciprocal-energy-concavity",
    title: "Reported reciprocal-concavity energy criterion",
    status: "user-reported" as const,
    url: null,
    detail:
      "The researcher reports a swirl-weighted energy criterion based on concavity of Γ ↦ 1/F(Γ). Its Γ-domain, positivity and regularity of F, energy identity, boundary terms and solution hypotheses must accompany the exact source statement.",
  }),
  Object.freeze({
    id: "rings-threshold-truncation-obstruction",
    title: "Reported finite-energy threshold-truncation obstruction",
    status: "user-reported" as const,
    url: null,
    detail:
      "The narrative reports an inward-flow finite-energy counterexample with c_R ∈ [2/5, 1/2) to the specified threshold-truncation closure. The cutoff is in field amplitude; the timeline language is the human analogy. The report does not invalidate De Giorgi–Nash–Moser methods as a whole.",
  }),
  Object.freeze({
    id: "rings-outflow-cone-constants",
    title: "Reported 5D outflow-cone and flat-sheet constants",
    status: "user-reported" as const,
    url: null,
    detail:
      "The supplied account gives 12√5/125 for an upper-bound quantity and 256/(343√7) for a flat-sheet quantity. These are retained with separate source definitions and normalizations. Numerically they are about 0.214663 and 0.282096, so they cannot be a common lower–upper interval in the stated order.",
  }),
  Object.freeze({
    id: "rings-pressure-head-checkpoints",
    title: "Reported axial pressure-head checkpoint audits",
    status: "user-reported" as const,
    url: null,
    detail:
      "The researcher reports audits of axial pressure-head identities on saved ReΓ = 21,651–86,602 checkpoints. The exact identities, checkpoint artifacts, residuals and convergence evidence have not been imported. This reported audit range is separate from the earlier planned 43,301 / 86,603 target configurations.",
  }),
  Object.freeze({
    id: "rings-three-dimensional-track",
    title: "Reported non-axisymmetric and full 3D comparison track",
    status: "user-reported" as const,
    url: null,
    detail:
      "The narrative describes m = 1 through 64+ azimuthal modes and full 3D comparison with the axisymmetric evolution. No stability spectrum, mode-growth measurements or 3D DNS fields accompanied the passage. The browser shows geometric mode shapes; viscous regularization would require evidence from the nonlinear evolution.",
  }),
  Object.freeze({
    id: "sphere-azimuthal-illustration",
    title: "Smooth azimuthal pattern on the existing five-dimensional sphere",
    status: "analytical-calibration" as const,
    url: null,
    detail:
      "The additive color layer evaluates the specified illustrative function H_m(x) = ε Re[e^(iφ)((x₁ + i x₂)/R)^m] at true five-dimensional coordinates. Its slice peak is ε(ρ/R)^m, with ρ² = R² − x₄² − x₅². It preserves the sphere, cap and integrals. Pattern intensity is not a physical radial displacement, velocity field, measured instability or claimed frontier theorem.",
  }),
  Object.freeze({
    id: "free-space-calibration",
    title: "Five-dimensional free-space calibration",
    status: "analytical-calibration" as const,
    url: "https://dml.cz/bitstream/handle/10338.dmlcz/702226/Equadiff_04-1979-1_35.pdf",
    detail:
      "The implemented benchmark uses Δ = Σ ∂²/∂x_j² on R⁵, Φ₅(x) = 1/(16π²|x|), and dx = r⁴ dr dσ₄. Its fixed-cap e^(−λt) integral and finite weighted threshold selection are calibration cases, distinct from the recovered source's active-shell estimate and capacity theorem.",
  }),
  Object.freeze({
    id: "kelvin-calibration",
    title: "Polyharmonic Kelvin identity reference",
    status: "analytical-calibration" as const,
    url: "https://users.mai.liu.se/vlama82/pdf/Polyharm30.pdf",
    detail:
      "For the free-space R⁵ convention, the biharmonic Kelvin transform has field weight |x|⁻¹ and operator weight |x|⁻⁹. This reference does not define the researcher's Kelvin–Lamb capacity or supply p and c_R.",
  }),
  Object.freeze({
    id: "capacity-source-handoff",
    title: "Capacity evaluator · field-to-exponent inputs pending",
    status: "awaiting-data" as const,
    url: MODULE_31_SOURCE,
    detail:
      "The source now identifies p through Pe_r(τ) ≥ c_P τ^(−p) and c_R through R(τ) ≤ c_r τ^(c_R), within the stated capacity hypotheses. No fluid-field-to-exponent evaluator is connected. Imported values remain observations with the arithmetic margin 1−(2p+c_R), not a proof or certified enclosure.",
  }),
  Object.freeze({
    id: "multi-ring-amr-targets",
    title: "Reported multi-ring / 2D AMR simulation targets",
    status: "user-reported" as const,
    url: null,
    detail:
      "The researcher reports an upgrade to a multi-focus strictly odd C∞ tensor map with nested 2D AMR, targeting ReΓ = 43,301 at ν = 5×10⁻⁶ and ReΓ = 86,603 at ν = 2.5×10⁻⁶. The stated dissipation is physical νΔ₅ in the source-defined reduced equations, with stopping targets of viscous merger or a grid-converged boundary. These are reported targets, not completed DNS results; map symmetry does not assign parity to every field.",
  }),
  Object.freeze({
    id: "ring-cluster-dns",
    title: "High-Reynolds-number ring-cluster DNS comparison",
    status: "awaiting-data" as const,
    url: null,
    detail:
      "The pending high-Re multi-ring DNS track is separate from the analytical and formal records. No field snapshots, mesh maps/Jacobians, refinement masks or convergence evidence have been imported. The bundled JSON remains an illustrative format fixture, not a simulation result. Preset parameter values do not constitute a completed run.",
  }),
]);

export interface ReportedScaling {
  readonly id: string;
  readonly title: string;
  readonly formula: string;
  readonly status: "user-reported" | "source-inspected";
  readonly detail: string;
}

export const REPORTED_SCALINGS: readonly ReportedScaling[] = Object.freeze([
  Object.freeze({
    id: "ring-shedding",
    title: "Single-ring shedding prediction",
    formula: "Peᵣ* ≈ 0.00774 ReΓ⁴",
    status: "user-reported" as const,
    detail:
      "Approximate coefficient transcribed from the researcher. Recovered Theorem 72 instead states Pe* = (3 C_LO²/(16π²))(κ/ν)² in its specified single-ring model. The normalization converting that source expression to this reported ReΓ⁴ curve has not been connected; the curve is not fitted to imported rows.",
  }),
  Object.freeze({
    id: "wall-bleed",
    title: "Bleed-onset relative scale",
    formula: "R_BL / √(ν τ_BL) ∝ ReΓ¹ᐟ²",
    status: "source-inspected" as const,
    detail:
      "Module 31 Theorem 74 proves the square-root onset identity in its specified Stage II model. The app compares √(ReΓ/ReΓ,ref), retaining a common proportionality constant and normalization; it does not produce an absolute boundary-layer radius or a DNS trajectory.",
  }),
  Object.freeze({
    id: "wall-turnover",
    title: "Turnover-radius relative scale",
    formula: "r_turn ∼ ν^(2/β*)",
    status: "source-inspected" as const,
    detail:
      "Module 31 Theorem 74 derives the exponent 2/β* with β* = 2(c_γ−1) > 0 in its stated model. The app's arithmetic ratio (ν/ν_ref)^(2/β*) assumes a supplied fixed nonzero β*, common prefactor and normalization; applicability to that theorem additionally requires its positive β* and other hypotheses. No physical trajectory follows from the ratio alone.",
  }),
  Object.freeze({
    id: "core-peclet",
    title: "Predicted approximate core comparison band",
    formula: "Peᵣ,core ≈ 55–85",
    status: "user-reported" as const,
    detail:
      "This is the researcher's reported approximate comparison band, not measured data or an exact universal switch. It is distinct from both the shedding threshold Peᵣ* and one-sided outflow.",
  }),
  Object.freeze({
    id: "one-sided-outflow",
    title: "One-sided outflow condition",
    formula: "P_out = r max(uᵣ, 0) / ν < 2",
    status: "source-inspected" as const,
    detail:
      "Module 31 Theorem 75 proves positivity of the specified weighted coefficient under this strict one-sided threshold and its derivative/domain assumptions. The diagnostic retains the signed velocity before taking its positive part; ν must be positive. Equality is the boundary. A sampled value does not establish a full space-time condition.",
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
  readonly status: "source-inspected" | "awaiting-source" | "awaiting-data";
  readonly detail: string;
}

export const TARGET_DEFINITION_STATUS: readonly TargetDefinitionStatus[] = Object.freeze([
  Object.freeze({
    id: "five-dimensional-domain",
    title: "Reduced operator and calibration domain",
    status: "source-inspected" as const,
    detail:
      "Module 30 Theorem 63 supplies the cylindrical reduced operator Δ₅ = ∂rr + 3∂r/r + ∂zz. Module 31 supplies its signed biharmonic kernel. The sphere's full R⁵ calibration remains a separate declared calculation; no physical field adapter is implied.",
  }),
  Object.freeze({
    id: "target-selector",
    title: "Selector and time-integrated shell cap",
    status: "source-inspected" as const,
    detail:
      "Module 31 Theorem 70 supplies the radial objective, admissible 0≤g≤1 class, dissipation constraint, threshold and exponential active-shell conditions. Its source-specific numerical evaluator is not connected to the app's fixed-cap and discrete-selection calibrations.",
  }),
  Object.freeze({
    id: "target-p",
    title: "p · growth exponent",
    status: "source-inspected" as const,
    detail:
      "Theorem 71 uses Pe_r(τ) ≥ c_P τ^(−p). This p is a growth exponent; it is not a probability, cap fraction or physical pressure.",
  }),
  Object.freeze({
    id: "target-cr",
    title: "c_R · radius-scaling exponent",
    status: "source-inspected" as const,
    detail:
      "Theorem 71 uses 0 < R(τ) ≤ c_r τ^(c_R), together with logarithmic aspect-factor and capacity-integral bounds. The lowercase exponent c_R is distinct from the positive prefactor c_r and older uppercase C_R constants.",
  }),
  Object.freeze({
    id: "target-quantifiers",
    title: "Theorem scope and declaration mapping",
    status: "source-inspected" as const,
    detail:
      "The complete Modules 30 and 31 and current 32-module/329-entry receipt are linked per claim. Hypotheses are retained in the evidence cards; the Lean build was not rerun here. A sampled arithmetic margin is not a universal certificate.",
  }),
]);
