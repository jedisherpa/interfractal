/**
 * Inspected source statements and published receipts, not a new kernel run.
 * Public source bytes are retained with hashes under /math/evidence/navier-stokes.
 * A declaration's hypotheses remain part of its meaning when shown in a tour.
 */
export type LeanEvidenceStatus =
  "source-and-receipt-inspected" | "related-source-inspected" | "source-not-located";

export interface LeanEvidenceRecord {
  readonly id: string;
  readonly title: string;
  readonly summary: string;
  readonly scope: string;
  readonly sourceUrl: string | null;
  readonly declarations: readonly string[];
  readonly receiptUrl?: string;
  readonly status: LeanEvidenceStatus;
  readonly assumptions: readonly string[];
  readonly localSourceUrl?: string;
  readonly pinnedSourceUrl?: string;
}

const REVISION = "d6767b12d184c5e8b4ae7b089c563dcfbad736dc";
const PUBLIC_BASE = "https://math.paulcooper.ai/lean/navier-stokes";
const LOCAL_BASE = "/math/evidence/navier-stokes";
const REPOSITORY = "jedisherpa/math-paulcooperai-com";
const PINNED_BASE = `https://github.com/${REPOSITORY}/blob/${REVISION}/public/lean/navier-stokes`;
const MODULE_30 = "NearAxisRadialPecletAndTwoScaleVise";
const MODULE_31 = "AxisymmetricCapacitySheddingAndOutflowBarriers";

export const LEAN_EVIDENCE_BUNDLE = Object.freeze({
  revision: REVISION,
  repository: REPOSITORY,
  publicationCommit: "dc14eaf9cc7db867795ae00a630ff5d16871a480",
  toolchain: "leanprover/lean4:v4.35.0",
  moduleCount: 32,
  domainModuleCount: 31,
  auditedDeclarations: 329,
  navierStokesDeclarations: 322,
  reusedLinkedTowerDeclarations: 7,
  status: "PASS" as const,
  buildRerun: false,
  receiptUrl: `${PUBLIC_BASE}/VERIFICATION.json`,
  localReceiptUrl: `${LOCAL_BASE}/VERIFICATION.json`,
  manifestUrl: `${LOCAL_BASE}/manifest.json`,
  auditUrl: `${LOCAL_BASE}/reports/AxiomAudit.lean`,
  checkScriptUrl: `${LOCAL_BASE}/scripts/check.sh`,
  allowedAxioms: Object.freeze(["Classical.choice", "Quot.sound", "propext"]),
  receiptSha256: "90f3993cb54f01a12ba6c154bac3ab16c18219a7f535ca1d8d054ce1a0ca1a47",
  description:
    "The published PASS receipt and its public evidence copy are byte-identical. The named source declarations and audit entries were inspected at this revision; the Lean build was not rerun here.",
});

export const LEAN_EVIDENCE_STATUS_LABELS: Readonly<Record<LeanEvidenceStatus, string>> =
  Object.freeze({
    "source-and-receipt-inspected": "Lean source and receipt inspected",
    "related-source-inspected": "Related Lean result inspected",
    "source-not-located": "Exact proof or data not located",
  });

function source(moduleName: string, names: readonly string[]) {
  const path = `F02NavierStokes/${moduleName}.lean`;
  return {
    sourceUrl: `${PUBLIC_BASE}/${path}`,
    localSourceUrl: `${LOCAL_BASE}/${path}`,
    pinnedSourceUrl: `${PINNED_BASE}/${path}`,
    declarations: Object.freeze(names.map((name) => `F02NavierStokes.${moduleName}.${name}`)),
    receiptUrl: LEAN_EVIDENCE_BUNDLE.receiptUrl,
  };
}

function record(value: LeanEvidenceRecord): LeanEvidenceRecord {
  return Object.freeze({
    ...value,
    declarations: Object.freeze([...value.declarations]),
    assumptions: Object.freeze([...value.assumptions]),
  });
}

export const LEAN_EVIDENCE: readonly LeanEvidenceRecord[] = Object.freeze([
  record({
    id: "lean-geometry-calibration",
    title: "What the five-dimensional view represents",
    status: "related-source-inspected",
    ...source(MODULE_30, ["two_scale_axisymmetric_kinematic_windows_and_omega1_max_cap"]),
    summary:
      "Module 30, Theorem 63 derives the reduced cylindrical identity ωθ = −rΔ₅ψ₁, including Δ₅ = ∂rr + (3/r)∂r + ∂zz.",
    scope:
      "The displayed sphere is a coordinate and integral calibration in R⁵. Its slice equation, gold-cap fraction and angular color pattern are separately calculated in the app. This related Lean theorem supplies the axisymmetric five-dimensional operator; it does not certify the rendering or identify the sphere with a smoke-ring solution.",
    assumptions: [
      "Positive cylindrical radius r, the stated first and second derivatives, and equality of mixed derivatives.",
      "The physical cylindrical radius r differs from the full spherical radius used by the calibration.",
    ],
  }),
  record({
    id: "lean-bathtub-shell",
    title: "5D bathtub and time-integrated shell bounds",
    status: "source-and-receipt-inspected",
    ...source(MODULE_31, ["biharmonic_5d_full_z_cancellation_and_neyman_pearson_bathtub_cap"]),
    summary:
      "Theorem 70 proves the signed 5D kernel's cancellation, a weighted threshold-selection bound, and exponential shell bounds under a dissipation budget.",
    scope:
      "The source uses K(A,s) = (2s²−A)/(A+s²)^(5/2) and its own radial weights. The sphere's fixed cap with e^(−λt), and its finite weighted selector, are explanatory calibration cases. They are not a numerical evaluation of the source's active-shell theorem.",
    assumptions: [
      "A > 0 for the kernel; the bathtub part uses 0 ≤ g ≤ 1, positive radii, viscosity and circulation, integrability and the stated dissipation constraint.",
      "The time bound assumes ∫Dθ ≤ E₀ and the stated pointwise cap. The unconditional integrand is (exp(2N_eff)−1)/R.",
      "The unsubtracted exp(2N_eff)/R bound additionally assumes N_eff > 1/2 throughout the active interval.",
    ],
  }),
  record({
    id: "lean-capacity",
    title: "Kelvin–Lamb exponent ceiling",
    status: "source-and-receipt-inspected",
    ...source(MODULE_31, ["kelvin_lamb_capacity_bound_and_aspect_free_exponent_ceiling"]),
    summary:
      "Theorem 71 proves logarithmic annulus capacity, time-integrated capacity estimates, and the exponent ceiling 2p + c_R ≤ 1 under explicit growth and capacity hypotheses.",
    scope:
      "The exponent conclusion does not require an isotropic core. Its stated growth, logarithmic aspect-factor and integral assumptions remain essential. Here p is a growth exponent and c_R is a radius-scaling exponent; neither is a probability or a cap fraction.",
    assumptions: [
      "Pe_r(τ) ≥ c_P τ^(−p), 0 < R(τ) ≤ c_r τ^(c_R), with positive constants and 0 < T < T₀.",
      "0 < log(8R/ρ)−2 ≤ C_L log(T₀/τ) on (0,T].",
      "A uniform bound on ∫εᵀ Pe_r²/[R(log(8R/ρ)−2)] for every 0 < ε < T, with the stated integrability.",
      "The time-integrated estimate separately assumes the Kelvin–Lamb dissipation lower bound and an energy budget; the Lean declaration does not derive those hypotheses from every Navier–Stokes solution.",
    ],
  }),
  record({
    id: "lean-radial-thresholds",
    title: "Exact radial model thresholds",
    status: "source-and-receipt-inspected",
    ...source(MODULE_30, ["radial_drift_diffusion_liouville_duality_and_burgers_core_mode"]),
    summary:
      "Theorem 64 proves threshold 2 for the axis limit of explicit power-law circulation profiles, threshold 1 for their radial dissipation, and the Pe ↔ 4−Pe potential identity.",
    scope:
      "This is a precise result for the displayed power-law and regularized radial models. It is related to, but does not itself establish, the later claim of optimality over every admissible smooth radial weight.",
    assumptions: [
      "The stated drift u_r = −Pe ν/r, or its r₀-regularized version, with positive ν and r (and r₀ when used).",
      "The divergent-profile statements require nonzero C. The equality cases Pe = 1 and Pe = 2 have their own logarithmic statements.",
    ],
  }),
  record({
    id: "lean-swirl-coercivity",
    title: "Swirl dissipation and Hardy coercivity",
    status: "source-and-receipt-inspected",
    ...source(MODULE_31, ["azimuthal_dissipation_hardy_and_weighted_gamma_coercivity"]),
    summary:
      "Theorem 69 proves the azimuthal dissipation identity, a sharp Hardy constant of 1, and weighted circulation coercivity.",
    scope:
      "The exact boundary terms and parameter ranges are retained in the declaration. This theorem is related energy-control evidence; it is not the later general reciprocal-concavity criterion for F(Γ).",
    assumptions: [
      "Positive radial interval and the stated differentiability/continuity; vanishing endpoint values where the boundary-free inequality is used.",
      "The real-power branch requires positive Γ and p > 1; a separate even-integer branch handles signed Γ. The coercivity interval is 0 < α < 2p.",
    ],
  }),
  record({
    id: "lean-ring-attractor",
    title: "Stretched single-ring core and shedding attractor",
    status: "source-and-receipt-inspected",
    ...source(MODULE_31, ["lundgren_lamb_oseen_single_ring_shedding_global_attractor"]),
    summary:
      "Theorem 72 verifies the stretched Lamb–Oseen core equation and an explicit expanding-ring model whose Pe approaches (3C_LO²/(16π²))(κ/ν)² from either side.",
    scope:
      "The exact prefactor is less than 1/125. The declaration uses κ/ν; identifying this with the separate reported ReΓ⁴ scaling requires the circulation-normalization bridge. A model attractor is not a completed multi-ring DNS run.",
    assumptions: [
      "Positive ν, κ, C_LO, initial ring radius and core radius, and the explicitly defined expanding-ring functions.",
      "The PDE identity assumes (R v)′ = 4νR; the transit estimate adds R′ ≤ M/R and the stated regularity.",
      "The bootstrap estimate retains the source-radius/core-radius hypotheses and the source-to-ring comparison condition.",
    ],
  }),
  record({
    id: "lean-wall-bleed",
    title: "Burgers-wall bleed and turnover scaling",
    status: "source-and-receipt-inspected",
    ...source(MODULE_31, ["burgers_wall_anomalous_self_bleed_and_universal_arrest_peclet"]),
    summary:
      "Theorem 74 verifies an explicit Gaussian wall solution, variance relaxation to ν/γ_r, the limiting bleed rate −γ_r, and the stated Stage II turnover identities.",
    scope:
      "The relative square-root onset and ν^(2/β*) turnover laws follow within the specified model. The arrest identity depends on the source's curvature and core-width terms; it does not certify a universal measured Pe band of 55–85.",
    assumptions: [
      "Positive wall compression, viscosity, initial width and amplitude for the closed-form wall model.",
      "The crest and arrest conclusions retain their derivative, maximum, transport and curvature-balance hypotheses.",
      "Stage II assumes c_γ > 1, β* = 2(c_γ−1), the stated coupled equations and fixed normalizations.",
    ],
  }),
  record({
    id: "lean-one-sided-outflow",
    title: "One-sided outflow and the strict threshold 2",
    status: "source-and-receipt-inspected",
    ...source(MODULE_31, [
      "one_sided_outflow_log_weighted_closure_and_theta_invariance_obstruction",
    ]),
    summary:
      "Theorem 75 proves the log-weighted radial identities and positivity of the combined coefficient when r max(u_r,0)/ν < 2. Inflow has the stabilizing sign in this term.",
    scope:
      "The strict threshold applies to this specified coefficient and weighted estimate. A single slider value below 2 does not verify the full space-time hypothesis of a fluid solution. Equality is the boundary, not strict positivity.",
    assumptions: [
      "0 < r < 1, positive α and ν, and the stated derivatives and cylindrical incompressibility for the advection identity.",
      "The integrated Hardy-completed inequality assumes 0 < α ≤ 1, sufficient derivatives and zero endpoint values on a radial interval inside (0,1).",
      "The general all-smooth-weight optimality claim is a distinct frontier statement, not a conclusion added to this theorem.",
    ],
  }),
  record({
    id: "frontier-radial-weight",
    title: "All-weight radial barrier: proof source still to connect",
    status: "source-not-located",
    sourceUrl: null,
    declarations: [],
    summary:
      "The supplied narrative reports that the best threshold over the admissible smooth radial-weight class is 2.",
    scope:
      "The inspected 32-module bundle supplies related radial-model and log-weighted results, but no declaration matching this full universal-weight statement was located.",
    assumptions: [
      "The exact admissible weight class, quantifiers and endpoint statement must come from its own source.",
    ],
  }),
  record({
    id: "frontier-reciprocal-concavity",
    title: "Reciprocal-concavity criterion: proof source still to connect",
    status: "source-not-located",
    sourceUrl: null,
    declarations: [],
    summary:
      "The supplied narrative describes cancellation for a swirl-weighted energy when Γ ↦ 1/F(Γ) is concave.",
    scope:
      "No matching general F(Γ) declaration was located in the inspected bundle. The existing Hardy and log-weighted theorems do not replace this source.",
    assumptions: [
      "The Γ-domain, positive F, regularity, complete energy identity, boundary terms and solution class remain source inputs.",
    ],
  }),
  record({
    id: "frontier-truncation",
    title: "Amplitude-truncation counterexample: proof source still to connect",
    status: "source-not-located",
    sourceUrl: null,
    declarations: [],
    summary:
      "The supplied narrative reports a finite-energy inward-flow obstruction with c_R in [2/5,1/2).",
    scope:
      "No matching construction and closure statement were located in the inspected bundle. Theorem 75's DNM oscillation-sum ceiling is a different statement. The cutoff here is field amplitude; the timeline discussion is an analogy.",
    assumptions: [
      "The exact counterexample, finite-energy verification and particular failed truncation estimate must accompany the claim.",
    ],
  }),
  record({
    id: "frontier-outflow-cones",
    title: "Outflow-cone constants: exact definitions still to connect",
    status: "source-not-located",
    sourceUrl: null,
    declarations: [],
    summary:
      "The supplied narrative gives 12√5/125 and 256/(343√7) for separate upper and flat-sheet quantities.",
    scope:
      "No declaration matching these two constants was located in the inspected bundle. The second number is larger than the first, so the UI keeps their source quantities separate rather than presenting a single lower-to-upper interval.",
    assumptions: [
      "Each constant needs its exact functional, geometry and normalization before the bounds can be compared.",
    ],
  }),
  record({
    id: "frontier-pressure-ledger",
    title: "Pressure-head checkpoint audit: data receipts still to connect",
    status: "source-not-located",
    sourceUrl: null,
    declarations: [],
    summary:
      "The supplied narrative reports axial pressure-head checks on ReΓ = 21,651–86,602 saved checkpoints.",
    scope:
      "The inspected proof bundle does not contain those checkpoint arrays, residuals or convergence receipts. A formal identity and a numerical checkpoint audit are separate evidence records.",
    assumptions: [
      "Import the exact identity, checkpoint hashes, diagnostic definitions, residuals and convergence scope to demonstrate the claimed audit.",
    ],
  }),
]);

export function getLeanEvidence(id: string): LeanEvidenceRecord | undefined {
  return LEAN_EVIDENCE.find((entry) => entry.id === id);
}
