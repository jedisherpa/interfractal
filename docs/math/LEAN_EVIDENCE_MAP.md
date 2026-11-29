# Lean evidence for the narrated sphere

## Recovered source baseline

The current source site already publishes a newer Navier–Stokes bundle than the 30/316 snapshot used when the instrument was first built. On 2026-11-29, the inspected baseline is:

| Item                                                    | Inspected value                                              |
| ------------------------------------------------------- | ------------------------------------------------------------ |
| Source repository                                       | `jedisherpa/math-paulcooperai-com`                           |
| Pinned source revision                                  | `d6767b12d184c5e8b4ae7b089c563dcfbad736dc`                   |
| Module 31 publication commit                            | `dc14eaf9cc7db867795ae00a630ff5d16871a480`                   |
| Toolchain in receipt                                    | `leanprover/lean4:v4.35.0`                                   |
| Modules in receipt                                      | 32: 31 domain modules and the root bundle                    |
| Audit entries                                           | 329: 322 Navier–Stokes and 7 reused LinkedTower declarations |
| Receipt status                                          | `PASS`                                                       |
| Allowed axioms                                          | `Classical.choice`, `Quot.sound`, `propext`                  |
| Forbidden hits, disallowed axioms, missing declarations | Empty arrays                                                 |
| Local kernel rerun                                      | No                                                           |

The earlier researcher report of 31 modules / 322 audited declarations was a previous revision. The recovered current receipt is **32 / 329**; the number 322 now separately counts the Navier–Stokes entries within that 329-entry audit.

Public sources:

- [Navier–Stokes receipt](https://math.paulcooper.ai/lean/navier-stokes/VERIFICATION.json).
- [Public evidence receipt](https://math.paulcooper.ai/evidence/navier-stokes-lean-verification.json).
- [Module 30](https://math.paulcooper.ai/lean/navier-stokes/F02NavierStokes/NearAxisRadialPecletAndTwoScaleVise.lean).
- [Module 31](https://math.paulcooper.ai/lean/navier-stokes/F02NavierStokes/AxisymmetricCapacitySheddingAndOutflowBarriers.lean).
- [Axiom audit source](https://math.paulcooper.ai/lean/navier-stokes/reports/AxiomAudit.lean).
- [Original check script](https://math.paulcooper.ai/lean/navier-stokes/scripts/check.sh).

The GitHub repository is private, while the above source artifacts are already publicly served. The bundled artifacts were downloaded from those public endpoints and their Git blob hashes matched the files retrieved at the pinned repository revision. No newly private source was made public for this walkthrough.

## What was checked here

Both public receipt files are byte-identical, SHA-256:

`90f3993cb54f01a12ba6c154bac3ab16c18219a7f535ca1d8d054ce1a0ca1a47`

The receipt contains 32 module names and exactly 329 axiom-map entries. Every listed dependency belongs to the three allowed axioms. The inspected declarations below are named in that receipt and in `reports/AxiomAudit.lean`. Their actual Lean statements and hypotheses were read, rather than inferring their meaning from module headings.

The original `scripts/check.sh` compiles the module arguments passed to it using `-DautoImplicit=false`; `reports.AxiomAudit` is a separate documented invocation. The script expects the complete source project plus Paul's shared LinkedTower/mathlib build. Neither Lean nor Lake is installed in this workspace, and that existing shared build is unavailable. Therefore **source and receipt inspection** is the current status. This work does not claim to have rerun the Lean kernel or independently reproduce all reported build counters.

Exact bytes of Modules 30 and 31, both receipts, the audit source and check script are retained under `public/math/evidence/navier-stokes/`. `manifest.json` records original and pinned URLs, byte counts, SHA-256, Git blob hashes and the inspection method. This is a selected-source evidence bundle, not a standalone Lean build environment.

## Claim-to-declaration map

All declaration names in this table are under the `F02NavierStokes` namespace. `src/lib/math/lean-evidence.ts` exposes full names, public and local source links, assumptions, visual scope and status for the walkthrough.

| Evidence ID                 | Module / declaration                                                           | Exact supported content and display relationship                                                                                                                                                                                                                                                                                               |
| --------------------------- | ------------------------------------------------------------------------------ | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `lean-geometry-calibration` | 30 · `two_scale_axisymmetric_kinematic_windows_and_omega1_max_cap`             | Derivative-certified cylindrical incompressibility and `ωθ = −r(ψ₁,rr + 3ψ₁,r/r + ψ₁,zz)`, at positive cylindrical radius with stated mixed derivatives. This explains the reduced 5D operator. The app's sphere slice, fixed cap and color polynomial are independent coordinate/calibration calculations, not this theorem's fluid solution. |
| `lean-bathtub-shell`        | 31 · `biharmonic_5d_full_z_cancellation_and_neyman_pearson_bathtub_cap`        | Theorem 70: signed kernel cancellation, sign split, radial Neyman–Pearson duality and threshold attainment, the dissipation-controlled logarithmic cap, and time-integrated exponential estimates. Its exact radial weights and constraints differ from the app's finite weighted selection example.                                           |
| `lean-capacity`             | 31 · `kelvin_lamb_capacity_bound_and_aspect_free_exponent_ceiling`             | Theorem 71: annular logarithmic Dirichlet-capacity square completion, its minimizer, time-integrated Kelvin–Lamb inequalities, and `2p+c_R≤1` under the stated exponent/capacity assumptions. No isotropic-core assumption is used.                                                                                                            |
| `lean-radial-thresholds`    | 30 · `radial_drift_diffusion_liouville_duality_and_burgers_core_mode`          | Theorem 64: exact power-law circulation profiles; axis threshold 2; dissipation threshold 1; smooth regularizations; Liouville potential duality `Pe↔4−Pe` and its minimum at 2. These statements concern these specified models.                                                                                                              |
| `lean-swirl-coercivity`     | 31 · `azimuthal_dissipation_hardy_and_weighted_gamma_coercivity`               | Theorem 69: exact azimuthal dissipation and boundary terms, sharp Hardy constant 1, weighted circulation coercivity. Real powers and signed even powers have separate hypotheses. This is not a general `1/F`-concavity theorem.                                                                                                               |
| `lean-ring-attractor`       | 31 · `lundgren_lamb_oseen_single_ring_shedding_global_attractor`               | Theorem 72: explicit stretched Lamb–Oseen PDE verification, transit broadening under a velocity bound, a two-radius bootstrap, and an expanding-ring ODE attractor approached from either side.                                                                                                                                                |
| `lean-wall-bleed`           | 31 · `burgers_wall_anomalous_self_bleed_and_universal_arrest_peclet`           | Theorem 74: explicit Gaussian wall equation; variance limit `ν/γ_r`; limiting bleed rate `−γ_r`; conditional crest/curvature and arrest identities; Stage II fixed point and turnover/onset scaling in the specified model.                                                                                                                    |
| `lean-one-sided-outflow`    | 31 · `one_sided_outflow_log_weighted_closure_and_theta_invariance_obstruction` | Theorem 75: derivative-certified log-weighted radial/advection identities, Hardy completion and strict positivity of the relevant coefficient when `r max(u_r,0)/ν<2`. It also contains distinct interpolation and DNM oscillation-sum obstructions.                                                                                           |

### Preserve these distinctions in narration

**The sphere cap and Theorem 70's shell cap.** The app integrates a fixed angular cap of its free-space kernel with prescribed `exp(−λt)` history. Theorem 70 instead controls a source-defined active-shell quantity involving `exp(2N_eff)`. Its unsubtracted integrand `exp(2N_eff)/R` requires `N_eff>1/2` on the active interval. The `exp(2N_eff)−1` version does not need that active-shell condition, but still assumes the given pointwise cap, integrability and energy budget. The numerical value beneath the sphere must not be labeled as the theorem's active-shell bound.

**Capacity's hypotheses.** The theorem concludes `2p+c_R≤1` when, on `(0,T]`, positive constants give `Pe_r(τ)≥c_P τ^(−p)` and `0<R(τ)≤c_r τ^(c_R)`, with `0<log(8R/ρ)−2≤C_L log(T₀/τ)`, and a uniform bound on the stated capacity integral for every interval `[ε,T]`. The dissipation lower bound used to obtain the time-integrated inequality is itself an explicit hypothesis. “Aspect-ratio-free” accurately identifies the absence of an isotropic-core assumption; “hypothesis-free global Navier–Stokes bound” would not describe the Lean statement. Here `p` and `c_R` are scaling exponents, not probabilities or a visible cap fraction.

**Circulation conventions.** Theorem 72 has

`Pe* = (3 C_LO² / (16π²)) (κ/ν)²`, with the exact coefficient `<1/125`.

The separate reported approximation `0.00774 ReΓ⁴` requires a source-defined conversion between `κ/ν` and `ReΓ`. The recovered declaration does not silently provide that conversion. Keep the existing reported curve labeled with its normalization status. The proof establishes the specified single-ring model, not completion or convergence of a multi-ring numerical run.

**The number 2 appears in different statements.** Theorem 64's power-law axis threshold, Theorem 75's one-sided weighted coefficient, and the later reported all-weight optimality are distinct statements with distinct quantifiers. The walkthrough may connect their motivation while keeping their evidence IDs separate. A pointwise slider value below 2 does not check a space-time condition on an actual fluid field.

**Wall and mode controls.** Theorem 74's turnover scalings assume the source ODEs and fixed normalizations. The displayed core comparison band of 55–85 is not established by this declaration as a universal measured interval. The angular color layer is the explicitly defined function `ε Re[e^(iφ)((x₁+ix₂)/R)^m]`; its phase motion is a controlled geometric demonstration, not a time integration of Navier–Stokes or an observed instability-growth rate.

## Newest five-topic narrative: exact sources not yet located

The complete 32-module public bundle and current audit list were searched for the latest statements, and targeted code searches covered the current math-site and linked-calculations repositories. The math-site currently exposes `main` and `thm13-visualizer`; the inspected publication is the current `main` revision above. No matching declarations or checkpoint audit package were located for the following newest claims. This is a retrieval status, not a claim that no source exists elsewhere.

| Evidence ID                     | Still required                                                                                                                                                                  |
| ------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `frontier-radial-weight`        | Universal smooth-weight theorem, precise admissible weight class, quantifiers and endpoint. Related Theorems 64 and 75 are already linked separately.                           |
| `frontier-reciprocal-concavity` | Exact `F(Γ)` energy identity, domain, positivity/regularity, boundary hypotheses and reciprocal-concavity statement. Theorem 69 is related energy evidence only.                |
| `frontier-truncation`           | The actual finite-energy inward-flow construction with `c_R∈[2/5,1/2)` and the exact closure it defeats. Theorem 75's DNM sum bound is a separate result.                       |
| `frontier-outflow-cones`        | Exact functionals and normalizations for `12√5/125` and `256/(343√7)`. The latter is numerically larger, so they cannot be a common lower/upper interval in the supplied order. |
| `frontier-pressure-ledger`      | Exact axial identities, saved checkpoint artifacts/hashes, numerical residuals and convergence evidence for the reported `ReΓ=21,651–86,602` audit.                             |

The existing narrative remains available and accurately attributed. The walkthrough's “Why this is true” evidence cards identify recovered Lean results and mark these remaining frontier sources independently. No counts, animation or attractive geometry promote an unlocated claim to a checked theorem.
