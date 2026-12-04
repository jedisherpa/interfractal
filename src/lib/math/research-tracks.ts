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
  "v2 cold-compiled Lean 4.35.0 corpus: 151/151 modules, 153,804 lines, 3,042 named theorems, 10,655 kernel proofs, 0 sorry, 0 custom axioms — with flagship fluid (2I₂ ≤ (4/3)S₂W₂, tr(S⁴) = (1/2)tr(S²)², 1/(1+β_S) tube-to-sheet reversal) and graph (w(K_n) ≥ n − 1 over Mathlib ZMod 2) theorems certified by all 6 independent kernels of `lake comparator --paranoid` (41,620 declarations). Honestly scoped post-Sept-2026: no open Millennium Prize Problem is claimed solved; unforced 3D Navier–Stokes (Clay A/B) remains open while OpenAI’s Sept 8, 2026 unforced 3D Euler blowup fits inside Theorem 5’s multi-generation open window, accompanied by an open 26-run pure-viscosity 192³ DNS dataset at math.paulcooper.ai/preprints.html.";

export const ANALYTICAL_RESULTS: readonly AnalyticalResearchResult[] = Object.freeze([
  Object.freeze({
    id: "rings-radial-weight-barrier",
    number: 1,
    title: "Changing your magnifying lens can’t beat the geometry",
    technicalTitle: "The universal radial-weight barrier (Module 32 · Theorem 76)",
    formula: "sup Peᵣ⁺ = 2",
    explanation:
      "The outward radial Péclet number (Peᵣ⁺) compares how fast fluid pushes outward against how fast natural viscosity smooths that push away. When mathematicians try to prove a swirling fluid core stays safe, they often invent clever radial weighting lenses—paying extra attention near the center axis and less further out. Earlier, one specific family of power-law lenses (Module 30 Theorem 64) hit a hard ceiling at 2. Module 32 Theorem 76 formally proves in Lean 4.35.0 that across every admissible C¹ radial weighting lens, the method itself can never push its threshold past 2.",
    analogy:
      "You cannot fix a broken structure just by re-weighting how you look at it. Spinning the framing, changing the camera lens, or translating the same claim into thirteen languages never pushes past the hard limit of what the underlying record actually holds.",
    scopeNote:
      "Formally verified in Module 32 (universal_c1_radial_weight_liouville_duality_and_outflow_barrier). The 2 is the optimal threshold attainable by the stated C¹ radial-weight proof method, not a universal upper bound on physical Péclet numbers.",
    evidenceNeeded: Object.freeze([
      "Inspected in Module 32 Theorem 76 (UniversalRadialWeightSwirlAndOutflowObstructions.lean) with Lean 4.35.0 PASS receipt.",
      "Admissible C¹ radial weights, Liouville duality identity, and endpoint convention are preserved in the linked Lean declaration.",
    ]),
  }),
  Object.freeze({
    id: "rings-reciprocal-energy-concavity",
    number: 2,
    title: "The right container calms spin without banning motion",
    technicalTitle: "The 1/F-concavity criterion for swirl-weighted energy (Module 32 · Theorem 77)",
    formula: "Γ ↦ 1/F(Γ) is concave",
    explanation:
      "Swirl (circulation Γ) rides along with moving water like dye in a river. If you measure energy with the wrong weighting function, the fluid’s own motion creates runaway extra terms in your energy balance. Module 32 Theorem 77 formally proves the exact geometric shape a positive weighting container F(Γ) must have: its reciprocal 1/F(Γ) must bend downward like a stone arch (concave, so every straight chord lies beneath the curve). When that arch condition holds, the advection-free Hessian sign locks in and the weighted energy settles rather than amplifying itself.",
    analogy:
      "You don’t make a high-energy room safe by demanding everyone stop having intensity or charisma. You build a written container shaped specifically so that whenever energy spikes, the arch of the rules absorbs the load and pulls the room back to balance instead of letting one person’s momentum snowball.",
    scopeNote:
      "Formally verified in Module 32 (advection_free_swirl_weighted_hessian_concavity_and_cylindrical_obstruction). Reciprocal concavity is equivalent to F·F″ ≥ 2(F′)² for smooth positive F under the theorem’s cylindrical viscous hypotheses.",
    evidenceNeeded: Object.freeze([
      "Inspected in Module 32 Theorem 77 (UniversalRadialWeightSwirlAndOutflowObstructions.lean) with Lean 4.35.0 PASS receipt.",
      "Zero-advection divergence decomposition and cylindrical viscous obstruction hypotheses are retained in Sources.",
    ]),
  }),
  Object.freeze({
    id: "rings-threshold-truncation-obstruction",
    number: 3,
    title: "Chopping off the timeline breaks the proof",
    technicalTitle: "A finite-energy counterexample to threshold truncation (Module 32 · Theorem 78)",
    formula: "c_R ∈ [2/5, 1/2)",
    explanation:
      "A classic mathematical method (De Giorgi–Nash–Moser amplitude truncation) tries to judge whether a spiky field is safe by slicing off everything below a high amplitude cutoff k—keeping only the tallest mountain peaks (q − k)₊ above the line. Module 32 Theorem 78 formally verifies a concrete, divergence-free pure-inflow counterexample where pure inward flow carries a destabilizing cutoff flux sign across c_R ∈ [2/5, 1/2), defeating that closure shortcut because the discarded quieter values feed the peak.",
    analogy:
      "Truncating the history breaks the truth. If you slice off years of context and stare only at the moments a conversation crossed a loud threshold—like pinning a whole story to one sharp text message—you miss the real inward current that fed into it, and your shortcut proves the wrong thing.",
    scopeNote:
      "Formally verified in Module 32 (div_free_pure_inflow_dgnm_counterexample_and_flux_balance). The mathematical cutoff q ↦ (q − k)₊ is in spatial field amplitude; the timeline is the human analogy.",
    evidenceNeeded: Object.freeze([
      "Inspected in Module 32 Theorem 78 (UniversalRadialWeightSwirlAndOutflowObstructions.lean) with Lean 4.35.0 PASS receipt.",
      "Localized DGNM Caccioppoli identity and pure-inflow flux balance are linked directly in Sources.",
    ]),
  }),
  Object.freeze({
    id: "rings-outflow-cone-constants",
    number: 4,
    title: "Measure the actual pushback, don’t guess",
    technicalTitle:
      "Exact 5D Biot–Savart outflow cones: upper bound & flat-sheet floor (Module 32 · Theorem 79)",
    formula: "12√5/125 ; 256/(343√7)",
    explanation:
      "In fluid physics, every spinning vortex ribbon pulls and pushes on every other point across the tank (the Biot–Savart law, like magnetic fields around electric currents). Module 32 Theorem 79 formally proves the exact five-dimensional cone geometry of that pushback—nailing down two distinct exact constants: 12√5/125 (about 0.214663) for an upper-bound cone quantity, and 256/(343√7) (about 0.282096) for a flat-sheet floor quantity.",
    analogy:
      "Don’t rely on stage optimism—“with luck, we’ll get there from where we are.” Measure the exact mechanism of pushback built into the room: what is the hard ceiling on what goodwill alone can do, and what is the guaranteed floor when a flat, written structure actually holds its shape?",
    scopeNote:
      "Formally verified in Module 32 (five_d_biotsavart_outflow_cone_dominance_and_flat_sheet_floor). Keep the two constants in their separate source normalizations (≈ 0.214663 and ≈ 0.282096); they measure distinct quantities rather than a single lower–upper interval.",
    evidenceNeeded: Object.freeze([
      "Inspected in Module 32 Theorem 79 (UniversalRadialWeightSwirlAndOutflowObstructions.lean) with Lean 4.35.0 PASS receipt.",
      "Exact kernelH5D derivative, inflow/outflow cone dominance, and flat-sheet floor proof are linked in Sources.",
    ]),
  }),
  Object.freeze({
    id: "rings-pressure-head-checkpoints",
    number: 5,
    title: "Audit the ledger at full heat",
    technicalTitle: "Axial pressure-head identities & scaling gap (Module 32 · Theorem 80)",
    formula: "ReΓ = 21,651–86,602",
    explanation:
      "An axial pressure-head identity is an exact double-entry conservation ledger—adding up pressure head and swirl terms all the way down the centerline so nothing can quietly vanish. Module 32 Theorem 80 formally proves the exact radial Péclet PDE for M_r = r u_r, the axial pressure-head identity, and the scaling gap—while the researcher reports auditing those ledger terms directly against saved simulation checkpoints as ReΓ climbed fourfold from 21,651 to 86,602.",
    analogy:
      "Principles preached in a calm podcast studio mean nothing until you run the full accounting ledger against the real receipts under maximum pressure—and check whether the numbers still balance when the heat goes up fourfold.",
    scopeNote:
      "Formal PDE and axial pressure-head identity are verified in Module 32 (axisymmetric_radial_peclet_pde_axial_pressure_head_and_scaling_gap). Raw checkpoint arrays and residual tables across ReΓ = 21,651–86,602 remain separate numerical comparison inputs.",
    evidenceNeeded: Object.freeze([
      "Formal PDE & axial pressure-head identity inspected in Module 32 Theorem 80 with Lean 4.35.0 PASS receipt.",
      "Checkpoint hashes, raw fields, and numerical residual norms across ReΓ = 21,651–86,602 can be imported in Compare Data.",
    ]),
  }),
  Object.freeze({
    id: "rings-re86k-broadband-3d-regime-split",
    number: 6,
    title: "At full Reynolds heat, broadband 3D splits the regime",
    technicalTitle:
      "ReΓ = 86,603 (ν = 2.5×10⁻⁶) broadband 3D reconnection scaling & low-m inverse cascade",
    formula: "+67.7% Act I · m = 6 (32.0%) · 100.8× plateau",
    explanation:
      "Track 1’s completed pure-physical-viscosity 3D reconnection scaling campaign at ReΓ = 86,603 (ν = 2.5×10⁻⁶) reveals a dramatic high-Reynolds regime split. While the axisymmetric core quenches even deeper (−88.7%) and an isolated high-mode single-sector ripple at m₀ = 48 still quenches viscously (−16.4%), broadband m₀ = 6 perturbation amplifies Act I by +67.7% above Fine 2D (8.41× vortex stretching, azimuthal focusing foc_θ = 3.14) and ignites a secondary low-m inverse cascade—packing 73.9% of 3D energy into m ≤ 24, with m = 6 ranked #1 at 32.0%, sustaining a 100.8× 3D dissipation plateau.",
    analogy:
      "A single isolated high-frequency criticism (m₀ = 48) gets damped out by friction, and a perfectly symmetric echo chamber (m = 0) collapses inward (−88.7%). Only a broad, multi-angle chorus (broadband m₀ = 6) reorganizes into large-scale low-mode waves that sustain continuous 100.8× energy release instead of stalling.",
    scopeNote:
      "Global Section Audit errata apply: 0 / 22 high-ReΓ 3D nonlinear DNS runs allowed the smooth axis-crossing mode m = ±1 or broke rigid S-symmetry (sym_z = True), so the broadband m = 6 (32.0%) inverse cascade ran into the solver’s artificial (6 − 1)² = 25 centrifugal wall, while E_bal_err normalized by the outer reservoir E₀ masked a 4.98×10⁶× scale gap (E_3D / E_tot = 2.01×10⁻⁷). An unconstrained m₀ = 1, sym_z = False run is required next.",
    evidenceNeeded: Object.freeze([
      "Unconstrained 3D DNS run allowing smooth axis-crossing m = ±1 with sym_z = False and m = 1..5 linear stability scans at ReΓ = 86,603.",
      "Local CKN ball energy-flux cocycle budgets E_{B_R}(t) rather than dead-reservoir E₀ normalization.",
    ]),
  }),
  Object.freeze({
    id: "rings-global-section-audit",
    number: 7,
    title: "Audit your own coordinates before declaring victory",
    technicalTitle:
      "Forensic Global Section Audit of Modules 26–33 (49 theorems) & 2D/3D DNS solvers",
    formula: "6 GREEN · 24 AMBER · 19 RED · 0/22 m=±1",
    explanation:
      "A forensic audit checked every theorem in Modules 26–33 (Theorems 37–85) and every 2D/3D DNS solver against Module 25’s Zero-Global-Section standard. Every Lean theorem remains logically valid under its stated hypotheses, but 24 AMBER and 19 RED theorems smuggled in global-section assumptions—including a Serrin local harmonic pressure regression (p_harm flips local-ball Piola and tr(SΠ°) integrals freely while keeping Δp = 2Q to 8.4×10⁻¹⁵), punctured polar frames in Theorem 83, and eigenframe degeneracy in Theorem 82(b). On the solver side, 0 / 22 high-ReΓ 3D runs allowed m = ±1 or broke rigid sym_z = True, and normalizing energy balance by the dead outer reservoir E₀ created a 4.98×10⁶× cosmetic illusion.",
    analogy:
      "Checking whether a compass needle points north does not prove the ship is safe if you nailed the compass housing to the deck—and averaging a tiny cockpit fire over the temperature of the entire ocean makes the thermometer read zero.",
    scopeNote:
      "What survives cleanly: the 6 GREEN theorems (Theorems 37, 39, 40, 43, 58, 62), pointwise SO(3)-invariant sub-parts, and obstruction sub-parts (Theorems 75(c), 76(d2,e2), 77(d), 80(c), 81(d), 82(d), 85(c)). Next remediation: Module 34 (chart-safe local barriers) and an unconstrained m₀ = 1, sym_z = False 3D run.",
    evidenceNeeded: Object.freeze([
      "Module 34 (ChartSafeLocalBarriersAndGlobalSectionAudit.lean) replacing (c₁², c₃², ξ) with smooth SO(3) invariants (S₂, S₃, W₂, I₁, I₂) and local-ball cutoff flux cocycles.",
      "Unconstrained m₀ = 1, sym_z = False 3D DNS with basis-free Lagrangian (Q, R, ωᵀSω, |Sω|²) tracking.",
    ]),
  }),
  Object.freeze({
    id: "rings-cartesian-tidal-screening",
    number: 8,
    title: "The immediate neighbor shell supplies 93%–99.7% of the tide",
    technicalTitle:
      "Module 35 Nested-Ball Screening (Theorems 91–95) & 5-Run Pure-Cartesian Tidal-Source DNS",
    formula: "A₀: 93.3–99.7% · −2ωᵀΠ°_harmω > 0 (100%) · 2.3–5.1% net brake",
    explanation:
      "A 5-run multi-scale pure-3D Cartesian DNS campaign (64³/96³/128³, ReΓ = 1,200 → 4,000 antiparallel tubes plus 96³ oblique asymmetric colliding rings — zero cylindrical poles, zero symmetry locks, all 12 audit checks passing) verified Module 35 Theorem 91’s θ^(2(ℓ−2)) solid-harmonic screening to 7.8×10⁻¹⁵ and the constant-70 identity to 1.5×10⁻¹⁶. The immediate neighbor annulus A₀ = B_{2r} \\ B_r supplies 93.3%–99.7% of all exterior tidal energy. Crucially, the basis-free harmonic tidal stretching term −2ωᵀΠ°_harmω is 100% universally positive (+53%–+67% of the sharp √(2/3) ceiling, not shrinking with ReΓ), cancelling 94.9%–97.7% of isotropic pressure braking while leaving a razor-thin 2.3%–5.1% residual pressure brake at higher ReΓ.",
    analogy:
      "Wrap the spinning core in nested Russian-doll shells: far-away water fades out fast, while the water right next door supplies almost all of the tidal pull—and systematically aligns to help stretch the core, cancelling 95%–98% of the local pressure brake.",
    scopeNote:
      "Module 35 (NestedBallTidalCouplingAndCKNBarriers.lean, Theorems 91–95, including Theorem 95(c)’s sharp 2 I₂ ≤ (4/3) S₂ W₂ bound) is formally proved in Lean 4.35.0 (620/620 numerical checks, max residual 2.84×10⁻¹⁴, 5/5 GREEN on the Zero-Global-Section Gate).",
    evidenceNeeded: Object.freeze([
      "Synced local receipt for Modules 35–37 alongside the 34-module bundle in public/math/evidence/navier-stokes/VERIFICATION.json.",
      "Downloadable multi-scale Cartesian checkpoint spectra (multiscale_tidal_dns_results.md).",
    ]),
  }),
  Object.freeze({
    id: "rings-module37-kelvin-asymmetry",
    number: 9,
    title: "Surrounding fluid resists stretching twice as hard as it helps",
    technicalTitle:
      "Module 37 (Theorem 102(a) 2:1 Resist-vs-Help Asymmetry) & Hardened Kelvin-Image Tensor Residuals",
    formula: "M ∈ [−12, +24] (2:1 resist vs. help) · Rem 12.1% → 3.7%",
    explanation:
      "Module 37 Theorem 102(a) establishes a sharp 2:1 directional asymmetry in −2ωᵀTω: the multiplier M ∈ [−12, +24] shows that surrounding exterior fluid can resist (compress) vortex stretching twice as hard (+24) as it can help (extend) it (−12). (Separately, the companion bound 2 I₂ ≤ (4/3) S₂ W₂ was already proved two modules earlier in Module 35 Theorem 95(c).) Across the hardened 128³ DNS snapshots (H1_alternation_128.json and H4), the true Frobenius tensor residual ‖Π_rem° − Π_Kelvin°‖_F / ‖Π_rem°‖_F between the exterior remainder and the Kelvin image is 12.1% (5.94 / 49.13) at H1 t = 0.064, drops to 3.7% (2.00 / 54.22) at H1 t = 0.080, and measures 9.6% at H4 t = 0.080.",
    analogy:
      "Push against a vortex core from the outside and the surrounding water can brake stretching with twice the leverage (+24) it can ever muster to assist stretching (−12); meanwhile, the Kelvin-image reflection captures all but 12.1% (dropping to 3.7%) of the exterior tidal tensor.",
    scopeNote:
      "Fact-checked directly against NestedBallTidalCouplingAndCKNBarriers.lean (Module 35 Theorem 95(c)), Module 37 Theorem 102(a), and H1_alternation_128.json (using true Frobenius tensor residuals rather than scalar norm ratios).",
    evidenceNeeded: Object.freeze([
      "Synced Lean 4.35.0 PASS receipt bundle covering Modules 35–37 (live at math.paulcooper.ai).",
      "H1_alternation_128.json & H4 hardened DNS snapshot arrays.",
    ]),
  }),
  Object.freeze({
    id: "rings-module44-w4-quiet-packing",
    number: 10,
    title: "A first-generation core can pack while its own skin stays quiet",
    technicalTitle:
      "Module 44 (Theorem 135 Transit-Window Equivalence) & W4 Quiet-Packing Witness Across 64³–128³ NS and 96³ Euler",
    formula: "S_surf = 2ΔE/L · 128³ NS: Peak P = 1.05980, max β_surf = 0.90614 · P₂₁ ≤ 0.5365",
    explanation:
      "Updates the verdict on Sub-Seam (iii). Earlier H1 packed while its daughter surface was already loud; W4 starts unpacked and quiet (P₀ ≈ 0.885–0.891) and crosses P = 1 with the half-radius daughter surface itself quiet (β_surf ≤ 1) at every completed RK4 step through peak packing across three Navier–Stokes grids and an Euler control: 64³ NS (peak P = 1.06761, max β = 0.72817), 96³ NS (1.06429, 0.90309), 128³ NS (1.05980, 0.90614), and 96³ Euler (1.06813, 0.90287). On the 128³ grid, high-wavenumber enstrophy at first crossing falls from 2.743% (96³) to 0.999%, and by t = 0.144 inner variance energy rose +12.94% while outer variance fell only −0.71% (packing driven by interior gain). By t = 0.360, P fell to 0.95581 and skin ratio rose to 1.41079; no run reached second-generation packing (max P₂₁ ≤ 0.5365).",
    analogy:
      "A single generation can quietly gather energy inside its own boundary without setting off surface alarms—packing past 1 while its skin stays below 1—yet that quiet gain still relaxes back down before a second nested generation can form.",
    scopeNote:
      "Module 44 (WholeSpaceESSLerayTurnoverAndNeedleBarriers.lean) passed Lean 4.35.0 build and kernel audit with 4 user theorems and 0 disallowed axioms; Theorem 135 proves the transit-window equivalence under S_surf = 2ΔE/L. W4 supplies separate numerical evidence of a first-generation quiet packing event in an unforced periodic flow with a deliberately seeded core; a PDE-certified witness still requires rigorous spatial and time-evolution error bounds keeping P > 1 and β_surf ≤ 1 continuously, including between RK4 endpoints.",
    evidenceNeeded: Object.freeze([
      "Rigorous spatial and time-evolution error bounds certifying P > 1 at a target time and β_surf ≤ 1 continuously between RK4 steps.",
      "Synced public Lean receipt bundle incorporating Module 44 (WholeSpaceESSLerayTurnoverAndNeedleBarriers.lean) and W4 trajectory data.",
    ]),
  }),
  Object.freeze({
    id: "rings-144seed-noslip-witness-return",
    number: 11,
    title: "The witness returns to 1 — transformed from toroidal to poloidal with a +9.409° turn",
    technicalTitle:
      "144-Seed No-Slip Annular Witness Return (t ≈ 0.166050) & Chart-Safe Pairwise Tower Holonomy",
    formula: "Peak 5.048× → 1 · Tor 100%→3.55% · Pol 0%→96.45% · Turn +9.409° (½-angle +0.0821072 rad)",
    explanation:
      "In the simultaneous 144-seed no-slip simulation (ν = 1/8, a = 1/2, smooth cutoff between radii 1/2 and 3/4), the total annular witness peaked at 5.048× its starting value and crossed back through 1 at t ≈ 0.166050 (second admissible cutoff: t ≈ 0.166856, turn +0.165124 rad). Return is unmistakably not a reset: the toroidal share fell from 100% to 3.55% while the poloidal share (measured through vorticity) rose from 0% to 96.45%, kinetic energy dropped to 3.64%, marked center-tangent length stood at 92.83%, and the center tangent turned +0.164214 rad (+9.409°, while the particle initially at r = 1/4 turned 8.119°). Computing parallel transport strictly pairwise from recorded adjacent directions (no global section assumed) yielded spin half-angle +0.0821072 rad, exact conjugate quaternion covariance under observer rotation, and exact cancellation upon loop reversal.",
    analogy:
      "Returning to the same numerical value (witness = 1) is never returning to the same state: the entire internal composition flipped from horizontal spin into vertical turnover, and the line came back bent and turned by +9.409°—a kept receipt of the loop.",
    scopeNote:
      "Distinguishes the 144-seed no-slip Navier–Stokes holonomy (+0.164214 rad / +9.409°) from the earlier 9/16-radian affine comparison flow. Lean establishes the chart-safe local transport rule; the reported digits are numerical estimates checked across resolutions and cutoffs, and a certified continuum error bound for this fluid run remains open.",
    evidenceNeeded: Object.freeze([
      "Certified continuum error bound for the 144-seed no-slip Navier–Stokes trajectory.",
      "Public archive of final.csv, final.json, transport.json, and verify_transport.py alongside the Lean transport receipts.",
    ]),
  }),
]);

export const THREE_D_TRACK = Object.freeze({
  title: "What Happens When Real 3D Enters the Room",
  technicalTitle:
    "3D non-axisymmetric modes m = 1 → 64+ & ReΓ = 86,603 broadband inverse cascade (m₀ = 6 vs. m₀ = 48)",
  explanation: Object.freeze([
    "A 2D slice spun around a centerline assumes perfect circular symmetry—like a closed echo chamber where every angle around the circle agrees identically. Track 1 & Track 2 test what happens when real three-dimensional ripples enter from every angle—comparing the axisymmetric core (m = 0), isolated high-mode single-sector ripples (m₀ = 48), and broadband multi-mode perturbations (m₀ = 6) all the way up to pure physical viscosity ReΓ = 86,603 (ν = 2.5×10⁻⁶).",
    "At ReΓ = 86,603, the regimes split sharply: the symmetric core quenches deeper (−88.7%) and single-sector m₀ = 48 still quenches viscously (−16.4%), while broadband m₀ = 6 amplifies Act I by +67.7% above Fine 2D (8.41× stretching, foc_θ = 3.14) and ignites a secondary low-m inverse cascade (73.9% of energy in m ≤ 24, m = 6 #1 at 32.0%), sustaining a 100.8× 3D dissipation plateau.",
  ]),
  analogy:
    "A closed narrative only feels airtight inside a symmetric echo chamber where nobody breaks rank. The moment you let full broadband 3D reality into the room—not just one isolated narrow critique (m₀ = 48) that friction quickly damps, but a full chorus of independent angles (m₀ = 6)—energy reorganizes into durable low-mode structure and dissipates steadily.",
  scopeNote:
    "This track combines the geometric angular mode visualizer (m = 1–128 on the 5D sphere and torus) with the reported ReΓ = 86,603 (ν = 2.5×10⁻⁶) broadband 3D scaling DNS summary. Full 3D field arrays and checkpoint spectra remain separate downloadable data inputs.",
});

export const RESEARCH_CONCLUSION =
  "Put both tracks together and the method is identical in fluids and in human affairs: prove the hard limits on paper (now machine-checked across 34 Navier–Stokes Lean modules and 339 audited declarations), audit the conservation ledger against raw receipts under real load, and test whether the shape survives—or splits into a broadband inverse cascade—once full 3D reality enters the room.";
