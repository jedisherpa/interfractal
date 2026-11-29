# Interfractal mathematical source handoff

## Current implementation boundary

The mathematical workspace contains a five-dimensional free-space calibration, a finite weighted threshold-selector demonstration, scaling evaluators and a local diagnostic interchange. The narrated walkthrough now links these demonstrations to recovered Modules 30 and 31 and their published verification evidence. The full claim-to-declaration map is in [LEAN_EVIDENCE_MAP.md](LEAN_EVIDENCE_MAP.md).

The source recovery establishes theorem definitions and hypotheses. It does not create a numerical fluid-field adapter: the current capacity display still evaluates only independently supplied exponent observations and their arithmetic margin. It does not manufacture `p` or `c_R` from the sphere or certify a PDE trajectory.

### Inspected source baseline

| Record                        | Current inspected value                                                                                     |
| ----------------------------- | ----------------------------------------------------------------------------------------------------------- |
| Pinned research revision      | `d6767b12d184c5e8b4ae7b089c563dcfbad736dc`                                                                  |
| Lean toolchain in receipt     | `leanprover/lean4:v4.35.0`                                                                                  |
| Navier–Stokes modules         | 32, comprising 31 domain modules and the root bundle                                                        |
| Audited declarations          | 329, comprising 322 Navier–Stokes entries and 7 reused LinkedTower entries                                  |
| Receipt status                | `PASS`, with empty forbidden-hit, disallowed-axiom and missing-declaration lists                            |
| Listed allowed axioms         | `Classical.choice`, `Quot.sound`, `propext`                                                                 |
| Latest bundled domain modules | Module 30 `NearAxisRadialPecletAndTwoScaleVise`; Module 31 `AxisymmetricCapacitySheddingAndOutflowBarriers` |
| Inspection performed here     | Public source bytes, pinned Git blob hashes, theorem statements/hypotheses and receipt membership           |
| Local Lean kernel rerun       | Not performed                                                                                               |

The original implementation inspected revision `8172db7ad5299240920ae89214a11a05fe46136a`, which had 30 modules / 316 audit entries. Paul's subsequent report of 31 / 322 referred to a later baseline. The currently recovered Module 31 publication supersedes both with 32 / 329. These are different revisions, not inconsistent counts. Sitewide inventories are separate from this Navier–Stokes evidence map and are not used to certify the browser calculations.

## Public sources and retained copies

- [Navier–Stokes verification receipt](https://math.paulcooper.ai/lean/navier-stokes/VERIFICATION.json) and [public evidence copy](https://math.paulcooper.ai/evidence/navier-stokes-lean-verification.json): byte-identical, SHA-256 `90f3993cb54f01a12ba6c154bac3ab16c18219a7f535ca1d8d054ce1a0ca1a47`.
- [Module 30 source](https://math.paulcooper.ai/lean/navier-stokes/F02NavierStokes/NearAxisRadialPecletAndTwoScaleVise.lean).
- [Module 31 source](https://math.paulcooper.ai/lean/navier-stokes/F02NavierStokes/AxisymmetricCapacitySheddingAndOutflowBarriers.lean).
- [Source/declaration README](https://math.paulcooper.ai/lean/navier-stokes/README.md).
- [Original check script](https://math.paulcooper.ai/lean/navier-stokes/scripts/check.sh): compiles supplied module arguments with `-DautoImplicit=false`; `reports.AxiomAudit` is a separate invocation.
- [Axiom audit declarations](https://math.paulcooper.ai/lean/navier-stokes/reports/AxiomAudit.lean).

Exact public copies of Modules 30/31, both receipts, the audit source and check script are retained in `public/math/evidence/navier-stokes/`. Its `manifest.json` records each original URL, pinned repository URL, byte count and hashes. The GitHub repository is private, while these artifacts are already publicly available on the math site. The pinned source and downloaded public blobs matched.

The original check script depends on Paul's existing LinkedTower/mathlib build and Lean 4.35.0 toolchain. This workspace does not have that compiler/dependency environment. The selected-source bundle is therefore an inspectable evidence package, not a newly reproduced standalone Lean build. Receipt membership supports the named declarations at that version; it does not by itself certify every sentence of a frontier narrative, browser rendering or numerical simulation.

## Recovered definitions and remaining numerical integration

| Object                            | Recovered definition or remaining boundary                                                                                                                                                                                                                         |
| --------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| Reduced five-dimensional operator | Module 30 Theorem 63 gives `Δ₅ = ∂rr + (3/r)∂r + ∂zz` for the stated reduced scalar and its derivative assumptions. The app's full spherical radius differs from this cylindrical r.                                                                               |
| Signed biharmonic kernel          | Module 31 Theorem 70 defines `K(A,s)=(2s²−A)/(A+s²)^(5/2)`, with `A>0`, and proves its cancellation and signed split.                                                                                                                                              |
| Bathtub / NP selector             | Theorem 70 gives a radial weighted objective, admissible `0≤g≤1`, an explicit dissipation budget, duality and threshold attainment. The browser's finite weighted selector is a calibration case, not a source-field implementation of that theorem.               |
| Time-integrated shell bound       | Theorem 70 controls `(exp(2N_eff)−1)/R` under the source cap and energy budget. The unsubtracted `exp(2N_eff)/R` branch additionally requires `N_eff>1/2` on the active interval. The app's fixed angular cap with `exp(−λt)` is a different declared calibration. |
| `p`                               | Growth exponent in `Pe_r(τ)≥c_P τ^(−p)` in Theorem 71; not probability, cap fraction or physical pressure.                                                                                                                                                         |
| `c_R`                             | Radius exponent in `0<R(τ)≤c_r τ^(c_R)` in Theorem 71. Distinct from positive prefactor `c_r` and older uppercase `C_R`.                                                                                                                                           |
| Kelvin–Lamb ceiling               | Theorem 71 proves `2p+c_R≤1` with the stated growth, radius, logarithmic aspect-factor and uniform capacity-integral hypotheses. It uses no isotropic-core assumption. The dissipation lower bound for its time-integrated estimate is explicitly assumed.         |
| Shedding normalization            | Theorem 72 uses `(3C_LO²/(16π²))(κ/ν)²`, coefficient `<1/125`; converting it to the separately reported `0.00774 ReΓ⁴` requires its own circulation-normalization bridge.                                                                                          |
| Wall scaling                      | Theorem 74 verifies the Gaussian wall and Stage II identities under its model assumptions, including `β*=2(c_γ−1)>0`.                                                                                                                                              |
| One-sided outflow                 | Theorem 75 proves weighted-coefficient positivity under `r max(u_r,0)/ν<2` and its domain/derivative hypotheses. A slider value is not a full space-time check.                                                                                                    |
| Numerical fixtures and DNS        | Source-field evaluators, error-controlled reference fixtures, actual checkpoints, solver/resolution metadata and convergence receipts still need integration. Animation does not provide them.                                                                     |

No dimensional coincidence identifies physical `R³`, an auxiliary `R⁵`, the five-dimensional trace-free symmetric tensor space, or an `S⁴` Hopf base. Any identification needs its own specified map. The recovered sources now make several such conventions explicit, and the app keeps its independent calibration labeled.

## Reported rings research narrative

The researcher supplied **Testing the Rings from Every Angle — Theory, Receipts, and Real 3D** for the live instrument. [RINGS_RESEARCH_NARRATIVE.md](RINGS_RESEARCH_NARRATIVE.md) preserves the complete original passage verbatim. The UI data in `research-tracks.ts` retains all five explanations, every human analogy, both Track 2 paragraphs and the conclusion, with Unicode mathematical notation. Its claims carry researcher-reported provenance; the narrative itself does not add a checked theorem declaration, checkpoint receipt or simulation dataset.

### Five analytical reports and their exact scope

| Report                                   | Displayed mathematical content    | Source material needed for the adapter                                                                                                                                                                                           |
| ---------------------------------------- | --------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Radial-weight barrier                    | `sup Peᵣ⁺ = 2`                    | Define the admissible smooth radial weights, the optimization and quantifiers, and strict/equality endpoint treatment. The reported optimal threshold belongs to that method; it is not a bound on every physical Péclet number. |
| Reciprocal-concavity energy criterion    | `Γ ↦ 1/F(Γ)` concave              | Supply the Γ-domain, positivity and regularity of F, the weighted energy functional, exact evolution identity, and boundary/solution hypotheses.                                                                                 |
| Threshold-truncation obstruction         | `c_R ∈ [2/5, 1/2)`                | Supply the field-amplitude cutoff, the specific closure being contradicted, the definition of c_R, the inward-flow counterexample and its finite-energy/admissibility checks.                                                    |
| 5D outflow-cone and flat-sheet constants | `12√5/125` and `256/(343√7)`      | Supply a separate quantity, normalization, inequality and admissible source/geometry class for each constant, including the five-dimensional Biot–Savart kernel and flat-sheet construction.                                     |
| Axial pressure-head audits               | `ReΓ = 21,651–86,602` checkpoints | Supply the identities and normalizations, source/checkpoint hashes, fields and times, integration/boundary conventions, identity residuals, error estimates and convergence records.                                             |

For positive twice-differentiable `F` on the declared Γ interval, direct differentiation gives

\[
\left(\frac1F\right)''=\frac{2(F')^2-F F''}{F^3}.
\]

Thus reciprocal concavity requires `F F″ ≥ 2(F′)²` there. This algebraic relation does not supply the energy identity or its equation and boundary hypotheses. No particular F is inferred from the narrative.

The threshold-truncation counterexample concerns the stated cutoff/closure in field amplitude. The timeline language and history-cutting comparison are the author's human analogy. Preserve that distinction in illustrations: the mathematical diagram may show a cutoff level and the retained amplitude, but must not depict deleting a time interval as the mathematical operation. This specific reported obstruction is not a rejection of De Giorgi–Nash–Moser theory in general.

The two reported outflow constants are numerically ordered as

\[
\frac{12\sqrt5}{125}\approx0.21466252584
\quad<\quad
\frac{256}{343\sqrt7}\approx0.28209593321.
\]

Accordingly, retain the upper-bound quantity and flat-sheet quantity separately. They do not define a single interval with the second expression as a lower endpoint and the first as an upper endpoint. Their source-defined quantities and normalizations must be identified before comparisons or combinations are implemented; neither constant is the radius-scaling exponent c_R in Theorem 71.

The pressure-head account reports audits on checkpoints spanning **21,651–86,602**. This range is preserved exactly and remains separate from the earlier planned **43,301 / 86,603** AMR presets. No rounding rule is assumed to reconcile those records. The checkpoint range represents an approximately fourfold Reynolds-number span; a physical-energy ratio requires its own energy diagnostic. The source identity must specify which terms balance, rather than infer a conservation law from the word “identity.”

### Reported non-axisymmetric and full 3D track

Track 2 describes azimuthal modes `m = 1` through `64+` and a full three-dimensional comparison against the axisymmetric evolution. A geometric perturbation around a ring illustrates the angular mode number. It does not supply an incompressible velocity perturbation, a linearized stability operator, an eigenvalue or a measured growth rate.

For a source-backed stability view, import the background fields and physical times, perturbation definitions and normalization, equations and boundary conditions, mode amplitudes or spectra, spatial/time resolution and convergence evidence. A full 3D comparison additionally needs matching physical initial data, viscosity, domain, diagnostic definitions and aligned checkpoints for both evolutions. No such stability measurements or 3D field package accompanied this passage.

The narrative's mechanism to test is that non-axisymmetric disturbances could disrupt an axisymmetric sheet and permit viscous resolution. Whether that occurs is a question for the nonlinear viscous evolution: a growing mode by itself does not establish regularization. The interactive geometry therefore has no physical-growth clock, stability verdict or automatic conversion of rippling into a theorem claim.

## Evaluated reported scaling relations

These relations were initially supplied by the researcher. The recovered Theorems 74 and 75 now support the corresponding model exponents and one-sided threshold, under their stated hypotheses. The reported fourth-power shedding curve still requires its circulation-normalization bridge to Theorem 72. The browser evaluates declared arithmetic; none of these curves is a fitted DNS result.

| Exported function in `src/lib/math/data.ts`           | Evaluated expression                         | Conditions and interpretation                                                                                                |
| ----------------------------------------------------- | -------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------- |
| `sheddingPrediction(reGamma)`                         | `0.00774 * reGamma^4`                        | Reported approximate coefficient; nonnegative Reynolds input; no claim of an exact universal threshold                       |
| `relativeBleedScale(reGamma, referenceRe)`            | `sqrt(reGamma/referenceRe)`                  | Positive reference, common normalization and fixed proportionality constant; relative normalized scale only                  |
| `relativeTurnoverRadius(nu, referenceNu, beta)`       | `(nu/referenceNu)^(2/beta)`                  | Positive viscosities, supplied fixed finite nonzero beta, same prefactor and normalization; no absolute radius or trajectory |
| `outflowDiagnostic(radius, signedRadialVelocity, nu)` | `radius * max(signedRadialVelocity, 0) / nu` | Nonnegative physical radius, positive viscosity; signed velocity is retained before taking the positive part                 |

The reported core comparison band is approximately 55–85. It is not a measurement or an exact switch. The reported outflow condition is strict, `P_out < 2`; equality is its boundary. A sampled value below two does not establish a condition over a whole domain or time interval. Floating-point arithmetic is not a certified enclosure.

## Reported multi-ring / 2D AMR targets

The latest researcher report specifies an upgrade to a multi-focus strictly odd `C∞` tensor map with nested two-dimensional adaptive mesh refinement for axisymmetric multi-ring Navier–Stokes runs. The stated model retains physical viscosity `νΔ₅`. The two immutable presets in `src/lib/math/simulation-plan.ts` are:

| Target ID     | Reported circulation Reynolds number | Reported viscosity |
| ------------- | -----------------------------------: | -----------------: |
| `amr-re43301` |                               43,301 |           0.000005 |
| `amr-re86603` |                               86,603 |          0.0000025 |

These are **reported targets**, not completed runs, measured thresholds or convergence results. Selecting a preset sets the two supplied parameters; it does not start or replay DNS. Keep the reported circulation convention and rounding with the source package rather than inferring a new normalization from the pair. The browser's reported single-ring scaling curve is not automatically a prediction for a multi-ring cluster outside the source's stated applicability.

Experiment restore accepts `1 ≤ ReGamma ≤ 100000` and `1e-7 ≤ nu ≤ 0.05`, so both targets are preserved exactly in exports and restores. These control ranges are application limits, not a mathematical existence regime. The two full-state calibration evaluators and all restored numerical diagnostics are recomputed from inputs; a preset does not create a comparison dataset.

### The reduced five-dimensional operator

Use the declared geometric convention `(y,z) ∈ R⁴ × R`, with `r = |y|` and a scalar lift invariant under rotations of `y`. For `r > 0`,

\[
\Delta_5 f=\partial_r^2 f+\frac{3}{r}\partial_r f+\partial_z^2 f.
\]

Which physical or normalized fields obey `νΔ₅` must be supplied by the reduced equations. This second-order diffusion convention is separate from the biharmonic Green-function calibration elsewhere in the instrument. The reported physical model contains no added artificial or higher-order viscosity; an actual discretization must still quantify truncation, time integration and AMR-transfer errors rather than claim to have no numerical dissipation.

The field identity matters: the swirl circulation `Γ = r uθ` has diffusion part `ν(Γ_rr − Γ_r/r + Γ_zz)`, whereas the reduced swirl `q = uθ/r` has diffusion part `ν(q_rr + 3q_r/r + q_zz) = νΔ₅q`. These are different dependent variables. Preserve all source-defined transport and stretching terms; neither displayed diffusion part is a complete Navier–Stokes equation. The standard reduced-variable convention is given in [Hou–Lei–Li, _Global Regularity of the 3D Axi-symmetric Navier–Stokes Equations with Anisotropic Data_, equations (13)–(18)](https://arxiv.org/pdf/0901.3486), using unit viscosity there. The circulation diffusion formula follows by substituting `Γ = r uθ` into the angular-velocity equation. This reference supplies a convention, not evidence for the researcher's new simulation targets or capacity claim.

For a smooth even radial scalar lift, the axis condition is `∂_r f(0,z)=0`, and the regular limit is `Δ₅f(0,z)=4∂_r²f(0,z)+∂_z²f(0,z)`. This statement applies to that scalar lift. It does not assign even or odd parity to every velocity component, vorticity component, streamfunction or source-normalized variable. The parity and axis condition of each stored field must be recorded independently. Oddness of the coordinate map is a property of the map extension, not a replacement for these field conditions.

Keep the integration measures distinct:

| Integral                                                 | Meridian measure before a computational-coordinate map |
| -------------------------------------------------------- | ------------------------------------------------------ |
| Unweighted two-dimensional meridian diagnostic           | `dr dz`                                                |
| Physical axisymmetric three-dimensional scalar integral  | `2π r dr dz`                                           |
| `R⁴`-radial scalar integral of the five-dimensional lift | `2π² r³ dr dz`                                         |

The full spherical `R⁵` calibration uses `ρ⁴ dρ dσ₄` with `ρ = sqrt(r²+z²)`, not the same radial coordinate as the cylindrical `r`. Import the source's measure for each diagnostic. A Jacobian-weighted display does not by itself establish a physical-to-lift identity.

### Field snapshot and mesh-map handoff

The interfaces in `simulation-plan.ts` define the required future manifest records. They are not a field-data loader. The existing diagnostic JSON importer accepts diagnostic rows only and must not be described as a working AMR snapshot importer.

Every imported snapshot must identify its run, physical time and units, solver/source revision, initial- and boundary-condition hashes, normalization and mesh revision. For each field, record its meaning, units, normalization, storage location (cell, node or staggered face), radial-extension parity, axial-reflection parity, axis condition and checksummed value artifact. Array files must declare shape, dtype, axis ordering, patch indexing and missing/ghost-cell conventions in their referenced layout manifest.

The map package must include the exact `C∞` map definition and all focus/shape parameters, the computational and physical coordinates, Jacobian and inverse Jacobian, positive-orientation/invertibility checks, quadrature weights and map time derivative if it moves. For the increasing separable tensor-map convention `r=R(ξ)`, `z=Z(η)`, require and report `R_ξ>0` and `Z_η>0` separately, including their minima on the computational domain. The meridian Jacobian is `J=R_ξ Z_η`; the lifted measure is `2π² R³ J dξ dη`. The vanishing factor `R³` at the physical axis is not itself a degenerate computational map. By contrast, `R(ξ)=ξ³` is odd and `C∞` but has `R_ξ(0)=0`; oddness and strict monotonicity alone do not make a regular mesh map.

In that separable static convention, the mapped scalar operator away from the axis is

\[
\Delta_5 f=
\frac{\widetilde f_{\xi\xi}}{R_\xi^2}
+\left(\frac{3}{R R_\xi}-\frac{R_{\xi\xi}}{R_\xi^3}\right)\widetilde f_\xi
+\frac{\widetilde f_{\eta\eta}}{Z_\eta^2}
-\frac{Z_{\eta\eta}}{Z_\eta^3}\widetilde f_\eta.
\]

The source must supply the regular axis treatment. For a continuously moving separable map, the transformed material derivative uses transport coefficients `(u_r−R_t)/R_ξ` and `(u_z−Z_t)/Z_η` at fixed computational coordinates. A remapping implementation instead needs its remap rule and measured transfer error. A nonseparable map needs its complete metric and mixed terms; the displayed separable formula is not a substitute. Smoothness or oddness alone does not establish invertibility, positivity of the Jacobian, stable transfer operators or convergence.

For every AMR level and patch, retain the parent relationship, refinement ratios, computational/physical extents, valid-cell mask, covered-coarse-cell mask and ghost-cell mask. Composite diagnostics must exclude coarse cells covered by finer levels and exclude ghosts as physical cells. Include the refinement/coarsening criterion, temporal subcycling, interpolation/restriction formulas, reflux or synchronization convention if applicable, and map/remesh history. Otherwise apparent changes in maxima or shell masses can be grid-transfer artifacts.

### Convergence and stopping status protocol

The reported stopping targets are **viscous merger** or a **grid-converged boundary**. Their numerical criteria are still source inputs. Record the outcome and convergence status separately:

| Stop reason                    | Required interpretation                                                                                             |
| ------------------------------ | ------------------------------------------------------------------------------------------------------------------- |
| `in-progress` / `not-reported` | No terminal result has been established or imported                                                                 |
| `viscous-merger`               | A stated physical merger criterion is met, with supporting fields/diagnostics and a separate convergence assessment |
| `grid-converged-boundary`      | A precisely defined boundary observable or event converges over the reported finite scope and tolerances            |
| `resolution-limit`             | The mesh, time step or error control cannot resolve further progress; this is not a converged boundary              |
| `interrupted`                  | The run ended for a reason that establishes neither physical stopping target                                        |

Convergence status is separately `not-evaluated`, `study-pending`, `not-converged`, or `converged-to-stated-tolerances`. No preset or UI animation sets the latter status. An imported status remains a source report until its evidence is checked.

For a convergence claim, supply a resolution ladder with at least three spatial resolutions on comparable physical time intervals, a separate time-step refinement study, unchanged physical viscosity/initial conditions/boundaries, and the map and AMR-policy revisions. Compare the same source-defined observables on a common physical representation; record interpolation error. State absolute or relative tolerances, resolution differences, the last resolved time, and any extrapolation assumptions. Include sensitivity to physical-domain truncation, refinement-focus placement and transfer/regridding policy where they affect the claimed event.

Define “merger” and the named “boundary” before using them as stopping evidence, and retain the supporting snapshots and diagnostic curves. A maximum that changes when the finest grid changes is not convergence evidence by itself. A resolution limit, a finite-time sample or a converged finite observable does not establish blowup, global regularity or the unconditional capacity theorem. The actual DNS report can be connected later without changing the analytical calibration or relabeling the illustrative fixture.

## Diagnostic JSON contract

Use `parseDnsDataset(input)` for a JSON string or plain object. It returns detached, deeply frozen records or throws `DnsDataError` with a field path. `validateDnsDataset(input)` returns `{ ok: true, dataset }` or `{ ok: false, error }` for form handlers. `serializeDnsDataset(input)` revalidates and exports the same origin classification. No parser function loads a URL or performs any network request.

The schema has these top-level fields:

```text
schemaVersion: 1
kind: "illustrative-fixture" | "imported-dns"
originLabel: derived label for kind (optional on input, preserved on export)
title: nonempty string
metadata:
  source: { label, citation, url? }
  run: { id, solver, resolution }
  normalization: nonempty string
  bleedReferenceReGamma?: positive reference required when bleedScale is present
  units: text by numeric field name
  diagnosticDefinitions: text by numeric field name
rows: diagnostic rows
boundObservations?: independently supplied p/cR observations
```

Every row requires `scenario`, `reGamma` and positive `nu`. Optional numeric fields are `time`, `peRadial`, `peCore`, `bleedScale`, `turnoverRadius` and `outflow`. A ring row requires `peRadial` or `peCore`; a wall row requires `bleedScale` or `turnoverRadius`; an outflow row requires `outflow`. This interchange uses nonnegative diagnostic magnitudes and nonnegative time. Its `outflow` is the positive-part diagnostic, not the signed raw velocity. Add a separately versioned signed-field schema if signed raw diagnostic data are needed.

`bleedScale` is specifically the **relative normalized onset**, `[R_BL/sqrt(nu*tau_BL)] / [R_BL/sqrt(nu*tau_BL)]_reference`. Whenever it is present, `metadata.bleedReferenceReGamma` must supply a positive reference. Use that same value in the plotted prediction `sqrt(ReGamma/referenceReGamma)`, under a common prefactor and normalization. Raw absolute radii or unreferenced normalized onset values cannot be placed in this field. The fixture declares reference `10`; another import may declare its own reference, which the comparison must retain.

Units and diagnostic definitions are required for **every numeric field actually present**, including `p` and `cR` in optional bound observations. Metadata must state the actual definitions and normalization; schema validation cannot establish their scientific correctness or compatibility with a source prediction. A resolution string must describe both spatial and temporal sampling and the error/convergence record for a real run. The fixture explicitly marks these as inapplicable because no simulation was performed.

Optional `boundObservations` require `label`, nonnegative independent `p` and `cR`, `source`, and the literal interpretation `observation-not-certification`; `time` is optional. No probability meaning or upper bound on `p` is assumed. Negative arithmetic margins are accepted and retained. `boundObservationSummary` reports only `value = 2*p+cR`, `margin = 1-value` and the observation label. It does not have a certification status.

Import limits are 1,000,000 UTF-8 bytes, 2,000 rows, 200 bound observations and numeric magnitude at most `1e100`. These are application resource limits, not mathematical bounds. Nonfinite values, number-like strings, negative magnitudes, zero viscosity, unknown fields, malformed objects and origin-label overrides are rejected. HTTP(S) source references are metadata only and may not contain credentials. The parser does not authenticate a file's asserted origin; its fixed label means either “illustrative” or “imported and not independently validated.”

The bundled `public/math/dns-example.json` contains arbitrary illustrative values, including a bound observation above one and an outflow value equal to two. Retaining these cases exercises the application's ability to show disagreement and boundary values. It must always be introduced as **Load example (illustrative)** and never presented as measured DNS.

## Source-to-display acceptance

For each new target result, add a record containing the source revision/equation/declaration, hypotheses, numerical evaluator, immutable parameter snapshot, reference fixture, numerical method and display object. Display-only camera changes must not alter its values. Source statements, researcher reports, numerical observations and certified enclosures remain distinct statuses.

The current data tests exercise malformed and oversized imports, required provenance, immutable origin labels, strict outflow equality, independent bound terms and the reported scaling exponents. They do not certify the PDE or replace source-specific numerical fixtures and the pending DNS field/convergence package. The recovered Module 30/31 statements and receipt are linked separately in LEAN_EVIDENCE_MAP.md.
