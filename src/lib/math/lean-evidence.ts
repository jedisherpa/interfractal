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
const MODULE_32 = "UniversalRadialWeightSwirlAndOutflowObstructions";
const MODULE_33 = "ThreeDReconnectionFocusingAndQuenchingBarriers";

export const LEAN_EVIDENCE_BUNDLE = Object.freeze({
  revision: REVISION,
  repository: REPOSITORY,
  publicationCommit: "dc14eaf9cc7db867795ae00a630ff5d16871a480",
  toolchain: "leanprover/lean4:v4.35.0",
  releaseVersion: "v2" as const,
  preprintsUrl: "https://math.paulcooper.ai/preprints.html",
  /** Full v2 sitewide corpus (published at math.paulcooper.ai/preprints.html). */
  moduleCount: 151,
  v2NavierStokesModuleCount: 40,
  v2NavierStokesLoc: 110_328,
  /** Retained local archived snapshot under /public/math/evidence/navier-stokes/VERIFICATION.json. */
  localArchivedModuleCount: 34,
  domainModuleCount: 33,
  auditedDeclarations: 339,
  navierStokesDeclarations: 332,
  reusedLinkedTowerDeclarations: 7,
  canonicalNavierStokesLoc: 61_920,
  inspectedLiveModules: 151,
  inspectedLiveDeclarations: 3_042,
  sitewideCanonicalModules: 151,
  sitewideNamedTheorems: 3_042,
  sitewideKernelProofs: 10_655,
  sitewideRepoAuditedDeclarations: 1_675,
  sitewideAuditedDeclarations: 10_655,
  sitewideCanonicalLoc: 153_804,
  sitewideTotalNonAuditLoc: 153_804,
  comparatorDeclarations: 41_620,
  comparatorKernels: Object.freeze([
    "lean-default",
    "leanchecker-paranoid",
    "lean4lean",
    "nanoda",
    "con-leche --verified",
    "con-ron --verified",
  ]),
  dnsRunCount: 26,
  dnsResolution: "192³ pure-viscosity",
  status: "PASS" as const,
  buildRerun: false,
  receiptUrl: `${PUBLIC_BASE}/VERIFICATION.json`,
  localReceiptUrl: `${LOCAL_BASE}/VERIFICATION.json`,
  manifestUrl: `${LOCAL_BASE}/manifest.json`,
  auditUrl: `${LOCAL_BASE}/reports/AxiomAudit.lean`,
  checkScriptUrl: `${LOCAL_BASE}/scripts/check.sh`,
  allowedAxioms: Object.freeze(["Classical.choice", "Quot.sound", "propext"]),
  receiptSha256: "b1b6a70a45114e3f65128982678abea25930d3a22aa8b67601e85df8fee2791c",
  description:
    "v2 cold-compiled Lean 4.35.0 corpus (published at math.paulcooper.ai/preprints.html; zero cached .olean files, SHA-256 file fingerprints, zero local paths): 151/151 modules (40 NS modules / 110,328 NS LOC), 153,804 total lines, 3,042 named theorems, 10,655 kernel proofs, 0 sorry, 0 custom axioms; flagship theorems certified by all 6 kernels of `lake comparator --paranoid` (41,620 declarations). The local archived receipt in this repo (VERIFICATION.json, SHA-256 b1b6a70a…) covers the earlier 34-module / 339-declaration / 61,920-LOC Navier–Stokes snapshot.",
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
    title: "Universal C¹ radial-weight barrier (Module 32 · Theorem 76)",
    status: "source-and-receipt-inspected",
    ...source(MODULE_32, ["universal_c1_radial_weight_liouville_duality_and_outflow_barrier"]),
    summary:
      "Module 32 Theorem 76 proves the universal C¹ radial-weight Liouville duality identity and confirms that the radial-weight outflow barrier cannot exceed 2 across the admissible weight class.",
    scope:
      "Inspected directly in UniversalRadialWeightSwirlAndOutflowObstructions.lean and verified in the live Lean 4.35.0 PASS receipt. Limits the radial-weight proof method, not every fluid’s physical Péclet number.",
    assumptions: [
      "Positive radius r, positive C¹ radial weight w(r), positive viscosity ν, and the stated derivative hypotheses.",
    ],
  }),
  record({
    id: "frontier-reciprocal-concavity",
    title: "Reciprocal-concavity swirl energy criterion (Module 32 · Theorem 77)",
    status: "source-and-receipt-inspected",
    ...source(MODULE_32, [
      "advection_free_swirl_weighted_hessian_concavity_and_cylindrical_obstruction",
    ]),
    summary:
      "Module 32 Theorem 77 proves the exact zero-advection divergence decomposition and cylindrical viscous Hessian concavity criterion for Γ ↦ 1/F(Γ).",
    scope:
      "Inspected directly in UniversalRadialWeightSwirlAndOutflowObstructions.lean and verified in the live Lean 4.35.0 PASS receipt.",
    assumptions: [
      "Positive smooth weight F(Γ) satisfying F·F″ ≥ 2(F′)² on the stated Γ-domain, together with the declared cylindrical regularity and boundary conditions.",
    ],
  }),
  record({
    id: "frontier-truncation",
    title: "Pure-inflow DGNM amplitude-truncation counterexample (Module 32 · Theorem 78)",
    status: "source-and-receipt-inspected",
    ...source(MODULE_32, ["div_free_pure_inflow_dgnm_counterexample_and_flux_balance"]),
    summary:
      "Module 32 Theorem 78 proves the localized DGNM Caccioppoli identity and constructs the divergence-free pure-inflow counterexample with destabilizing cutoff flux sign across c_R ∈ [2/5, 1/2).",
    scope:
      "Inspected directly in UniversalRadialWeightSwirlAndOutflowObstructions.lean and verified in the live Lean 4.35.0 PASS receipt. Cutoff is in spatial field amplitude; timeline phrasing is the human analogy.",
    assumptions: [
      "Divergence-free cylindrical velocity field, smooth cutoff localization η, and the declared amplitude-truncation closure hypotheses.",
    ],
  }),
  record({
    id: "frontier-outflow-cones",
    title: "5D Biot–Savart outflow-cone dominance & flat-sheet floor (Module 32 · Theorem 79)",
    status: "source-and-receipt-inspected",
    ...source(MODULE_32, ["five_d_biotsavart_outflow_cone_dominance_and_flat_sheet_floor"]),
    summary:
      "Module 32 Theorem 79 proves the exact kernelH5D derivative, algebraic positivity identity, universal inflow/outflow cones (12√5/125 ≈ 0.214663), and flat-sheet floor (256/(343√7) ≈ 0.282096).",
    scope:
      "Inspected directly in UniversalRadialWeightSwirlAndOutflowObstructions.lean and verified in the live Lean 4.35.0 PASS receipt. The two constants remain in their separate normalizations.",
    assumptions: [
      "Positive radial parameter a > 0 and the declared 5D Biot–Savart kernel normalization for each constant.",
    ],
  }),
  record({
    id: "frontier-pressure-ledger",
    title: "Axial pressure-head PDE & scaling gap (Module 32 · Theorem 80)",
    status: "source-and-receipt-inspected",
    ...source(MODULE_32, [
      "axisymmetric_radial_peclet_pde_axial_pressure_head_and_scaling_gap",
    ]),
    summary:
      "Module 32 Theorem 80 proves the exact HasDerivAt radial Péclet PDE for M_r = r u_r, the axial pressure-head identity, and the scaling gap.",
    scope:
      "The formal PDE and axial pressure-head identity are inspected in Module 32 with a Lean 4.35.0 PASS receipt. Raw checkpoint arrays and numerical residuals across ReΓ = 21,651–86,602 remain separate comparison data.",
    assumptions: [
      "Axisymmetric cylindrical derivatives for (u_r, u_θ, u_z, p_r) and positive viscosity ν as stated in the Lean declaration.",
    ],
  }),
  record({
    id: "lean-module-33-audit",
    title: "Module 33 · 3D Reconnection Focusing & Quenching Barriers (Theorems 81–85)",
    status: "source-and-receipt-inspected",
    ...source(MODULE_33, [
      "azimuthal_wavepacket_focusing_and_quartic_dissipation_tax",
      "topological_reconnection_flip_and_restricted_euler_spiral",
      "cylindrical_helical_diagonalization_bessel_floor_and_subharmonic_advantage",
      "cylindrical_azimuthal_triads_s_symmetry_and_viscous_cutoff",
      "stretched_tube_viscous_memory_quenching_and_multigen_dichotomy",
    ]),
    summary:
      "Module 33 (Theorems 81–85) formally proves in 3D cylindrical space (r, θ, z): the quartic azimuthal dissipation tax, the Restricted-Euler topological flip spiral, helical Bessel–Hardy floors and >4×/>16× subharmonic survival advantage, azimuthal triads and exact S-symmetry, and Burgers–Lundgren stretched-tube viscous-memory quenching. Retained in this repo’s archived 34-module / 339-declaration (61,920 LOC) Navier–Stokes snapshot, and carried forward into the full v2 corpus (151 modules / 40 NS modules / 153,804 total LOC).",
    scope:
      "Inspected directly in ThreeDReconnectionFocusingAndQuenchingBarriers.lean and verified in the local 34-module / 339-declaration Lean 4.35.0 PASS receipt (SHA-256 b1b6a70a…) with zero errors, zero warnings, and standard axioms only.",
    assumptions: [
      "3D cylindrical coordinates (r, θ, z) with positive viscosity ν and standard Lean 4.35.0 axioms only (Classical.choice, Quot.sound, propext).",
      "Individual theorem hypotheses—including the adversarial localized 3D scale-collapse witness and r → ∞ radial-escape caveat—remain attached inside each declaration.",
    ],
  }),
  record({
    id: "dns-re86k-broadband-3d",
    title: "Track 1 ReΓ = 86,603 (ν = 2.5×10⁻⁶) broadband 3D reconnection scaling DNS (with errata)",
    status: "related-source-inspected",
    sourceUrl: "https://math.paulcooper.ai",
    declarations: [],
    summary:
      "Completed pure-physical-viscosity 3D scaling campaign at ReΓ = 86,603 (ν = 2.5×10⁻⁶): broadband Act I amplifies +67.7% above Fine 2D (8.41× stretching, foc_θ = 3.14), axisymmetric core quenches −88.7%, single-sector m₀ = 48 quenches −16.4%, while broadband m₀ = 6 ignites a secondary low-m inverse cascade (m ≤ 24: 73.9%, m = 6 #1 at 32.0%) sustaining a 100.8× 3D dissipation plateau.",
    scope:
      "Global Section Audit errata: 0 / 22 high-ReΓ 3D runs allowed smooth axis-crossing m = ±1 or broke rigid S-symmetry (sym_z = True), so the m = 6 cascade hit the solver’s artificial (6−1)² = 25 centrifugal wall; and normalizing E_bal_err by the outer reservoir E₀ masked a 4.98×10⁶× scale gap (E_3D / E_tot = 2.01×10⁻⁷). Subsequent v2 work released an open 26-run pure-viscosity 192³ DNS dataset and solver.",
    assumptions: [
      "Pure physical viscosity ν = 2.5×10⁻⁶ (ReΓ = 86,603) inside the sym_z = True cylindrical sector solver (m = ±1 excluded).",
      "Local CKN ball energy-flux cocycle budgets E_{B_R}(t) are required to replace dead-reservoir E₀ normalization.",
    ],
  }),
  record({
    id: "global-section-audit-26-33",
    title: "Forensic Global Section Audit · Modules 26–33 & DNS Solvers",
    status: "related-source-inspected",
    sourceUrl: "https://math.paulcooper.ai",
    declarations: [],
    summary:
      "Line-by-line evaluation of all 49 theorems in Modules 26–33 (Theorems 37–85) against Module 25’s Zero-Global-Section standard: 6 GREEN (12.2% — Thms 37, 39, 40, 43, 58, 62), 24 AMBER (49.0%), and 19 RED (38.8%). Every Lean theorem is logically valid under its stated hypotheses, but hidden global frames, eigenframe degeneracies (Thm 82(b)), punctured polar frames (Thm 83), and Serrin local harmonic pressure regressions (22 theorems, including all of Module 28) were identified.",
    scope:
      "Established the 7-point Zero-Global-Section Gate that motivated Modules 34–39 (including ChartSafeLocalBarriersAndGlobalSectionAudit.lean) and the open 26-run pure-viscosity 192³ DNS dataset now published in v2.",
    assumptions: [
      "On any finite ball B_R, Serrin’s p_harm = (a/2)(x² + y² − 2z²) preserves Δp = 2Q to 8.4×10⁻¹⁵ while flipping local-ball Piola and tr(SΠ°) integrals freely.",
      "Global dE/dt < 0 does not prevent local blowup: Demo D shows local dE_{B_R}/dt = +13.3|diss| > 0 while global dE/dt < 0.",
    ],
  }),
  record({
    id: "lean-v2-comparator-challenge",
    title: "v2 Six-Kernel `lake comparator --paranoid` Certification Against Official Mathlib",
    status: "related-source-inspected",
    sourceUrl: "https://math.paulcooper.ai/preprints.html",
    declarations: [
      "Challenge.traceless_quartic_strain_and_tidal_bound",
      "Challenge.triaxial_tube_to_sheet_tidal_reversal",
      "Challenge.complete_graph_cut_width_zmod2",
    ],
    summary:
      "A standalone Challenge.lean importing only official Mathlib (zero local library imports) certified three flagship theorems directly from F02NavierStokes and F13PvsNP across all 6 independent Lean 4.35.0 verification kernels (lean-default, leanchecker-paranoid, lean4lean, nanoda, con-leche --verified, con-ron --verified; 41,620 declarations): (1) 2I₂ ≤ (4/3)S₂W₂, tr(S⁴) = (1/2)tr(S²)², and sharp √(2/3) envelope with attainment witness; (2) exact 1/(1+β_S) tube-to-sheet tidal reversal (2:1 at β_S = −1/2 → 1:1 at β_S = 0 → 1:2 at β_S = +1); and (3) order-independent complete-graph cut-width bound w(K_n) ≥ n − 1 over Mathlib’s ZMod 2.",
    scope:
      "Published externally in the v2 bundle at math.paulcooper.ai/preprints.html (not bundled inside this repo’s local 34-module VERIFICATION.json snapshot). During comparator testing, a local Field (ZMod 2) instance in F13PvsNP that shadowed Mathlib’s ZMod.commRing 2 was caught and suppressed, confirming bit-for-bit agreement with official Mathlib. The full v2 corpus rebuilds cold from scratch with zero cached .olean files, SHA-256 file fingerprints, and zero local paths (151/151 modules, 153,804 lines, 3,042 named theorems, 10,655 kernel proofs, 0 sorry, 0 custom axioms).",
    assumptions: [
      "Standard Lean 4 axioms only: Classical.choice, Quot.sound, propext.",
      "v2 receipts live at math.paulcooper.ai/preprints.html and supersede the earlier v1 tarball JSON (which had a broken CollectAxioms.collect counter and leaked local paths).",
    ],
  }),
  record({
    id: "lean-v2-2026-literature-and-scope",
    title: "2026 Literature Context & Honest v2 Scope Boundary",
    status: "related-source-inspected",
    sourceUrl: "https://math.paulcooper.ai/preprints.html",
    declarations: [],
    summary:
      "Incorporates both 2026 breakthroughs: (1) Sept 8, 2026 — OpenAI’s Lean-verified blowup proof for forced 3D Navier–Stokes (Clay C & D) and unforced smooth 3D Euler (ν = 0), while unforced 3D Navier–Stokes (Clay A & B) remains open; (2) Nov 20–21, 2026 — Levent Alpöge’s Lean proof of the Riemann Hypothesis certified by Lean FRO / Mathlib via comparator. OpenAI’s unforced Euler singularity uses an iterated, multi-generation high-frequency oscillatory cascade (Córdoba–Martínez-Zoroa) sitting inside Theorem 5’s non-stationary open window, consistent with Theorems 1–4 braking single-generation / quasi-steady implosions and uniaxial tubes (β_S = −1/2).",
    scope:
      "Honest scope: no open Millennium Prize Problem is claimed solved. Tracks F03, F04, F05, F08, and F09 prove real Lean theorems about self-contained models and typed hypotheses rather than Mathlib’s official Clay statements (e.g. F04Riemann does not import Mathlib’s riemannZeta, and Curve 113’s Sha[4] ≃ (ℤ/4)² matches LMFDB). The earlier 0.270 fluid plateau from 3 moderate-resolution (128³–192³) runs is an empirical observation, now accompanied by an open 26-run pure-viscosity 192³ DNS dataset and solver in v2.",
    assumptions: [
      "Unforced 3D Navier–Stokes (Clay A & B) remains open; viscosity ν > 0 damps high-frequency Euler cascade layers without external forcing.",
      "Two v2 preprints live at math.paulcooper.ai/preprints.html: 151-module Lean corpus (Journal of Automated Reasoning) and post-Sept-2026 fluid mechanics + 26-run 192³ DNS dataset (Experimental Mathematics).",
    ],
  }),
  record({
    id: "lean-module-44-w4-quiet-packing",
    title: "Module 44 · Theorem 135 & W4 First-Generation Quiet-Packing Witness (Sub-Seam iii)",
    status: "related-source-inspected",
    sourceUrl: "https://math.paulcooper.ai/preprints.html",
    declarations: [
      "F02NavierStokes.WholeSpaceESSLerayTurnoverAndNeedleBarriers.theorem_135_transit_window_equivalence",
    ],
    summary:
      "Module 44 (WholeSpaceESSLerayTurnoverAndNeedleBarriers.lean) compiled cleanly with 4 user theorems and 0 disallowed axioms; Theorem 135 proves the transit-window equivalence for positive scales and energy under the linear-density relation S_surf = 2ΔE/L. Separately, the W4 unforced periodic DNS campaign updates Sub-Seam (iii): unlike H1 (whose daughter surface was already loud), W4 starts unpacked and quiet and crosses P = 1 with the half-radius daughter surface itself quiet (β_surf ≤ 1) at every completed RK4 step through peak packing across 64³ NS (peak P = 1.06761, max β = 0.72817), 96³ NS (1.06429, 0.90309), 128³ NS (1.05980, 0.90614; high-k enstrophy drops 2.743% → 0.999%; inner variance +12.94% vs outer −0.71% by t = 0.144), and 96³ Euler (1.06813, 0.90287).",
    scope:
      "Researcher-supplied Module 44 & W4 convergence update (not bundled inside this repo’s archived 34-module VERIFICATION.json snapshot). By t = 0.360 on 128³ NS, packing fell to P = 0.95581 and skin ratio rose to 1.41079; no run reached second-generation packing (max P₂₁ ≤ 0.5365). Supports a first-generation quiet packing event observed across three NS grids; a PDE-certified witness still requires rigorous spatial and time-evolution error bounds keeping P > 1 and β_surf ≤ 1 continuously, including between RK4 endpoints.",
    assumptions: [
      "Theorem 135 assumes positive scales, positive energy, and the linear-density relation S_surf = 2ΔE/L.",
      "W4 is numerical evidence in an unforced periodic flow with a deliberately seeded core — not a computer-assisted PDE proof or a second-generation cascade witness.",
    ],
  }),
  record({
    id: "lean-144seed-noslip-witness-return",
    title: "144-Seed No-Slip Annular Witness Return & Chart-Safe Tower Holonomy (+9.409°)",
    status: "related-source-inspected",
    sourceUrl: "https://math.paulcooper.ai/preprints.html",
    declarations: [],
    summary:
      "In the simultaneous 144-seed no-slip Navier–Stokes simulation (ν = 1/8, a = 1/2, smooth cutoff between r = 1/2 and 3/4), the total annular witness peaked at 5.048× its starting value and crossed back through 1 at t ≈ 0.166050. At return, the witness composition had inverted from 100% toroidal (velocity) / 0% poloidal to 3.55% toroidal / 96.45% poloidal (vorticity), kinetic energy stood at 3.64%, marked center-tangent length at 92.83%, and the center tangent had turned +0.164214 rad (+9.409°; particle initially at r = 1/4 turned 8.119°). Chart-safe pairwise parallel transport along recorded adjacent directions (zero global section assumed) yielded spin half-angle +0.0821072 rad, conjugate quaternion covariance under observer rotation, and exact loop-reversal cancellation. A second admissible cutoff returned at t ≈ 0.166856 with turn +0.165124 rad.",
    scope:
      "Distinguishes the 144-seed no-slip Navier–Stokes holonomy (+0.164214 rad / +9.409°) from the earlier 9/16-radian affine comparison flow. Lean establishes the chart-safe local transport rule; reported digits are numerical estimates checked across resolutions and two cutoffs, and a certified continuum error bound for this fluid run remains open.",
    assumptions: [
      "144-seed sum with ν = 1/8, Gaussian weight a = 1/2, no-slip ball boundary, and specified smooth cutoff between radii 1/2 and 3/4.",
      "Numerical trajectory estimates checked across resolutions; not yet a continuum PDE error-bound certificate.",
    ],
  }),
]);

export function getLeanEvidence(id: string): LeanEvidenceRecord | undefined {
  return LEAN_EVIDENCE.find((entry) => entry.id === id);
}
