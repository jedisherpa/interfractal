# Interfractal mathematical instrument

The mathematical instrument is the default entry at `/` and remains available at `/math`. Root URLs such as `/?from=cloudburst&funnel=1` also open the instrument directly. The original environment is preserved at `/environment`; the footer opens `/environment?funnel=1`, and its **Explore the mathematics** link returns to `/math`.

## Implemented views

| View | What it evaluates | What the scene means |
| --- | --- | --- |
| Shell & cap | Free-space five-dimensional biharmonic kernel, full-dimensional cap fraction, exact fixed-cap exponential time integral, and independent numerical quadrature | A true affine 3D slice fixing coordinates four and five, or a projection of full-state volume samples |
| Optimal selection | A finite weighted Neyman–Pearson/bathtub optimum on 2,048 deterministic 5D samples, with fractional threshold ties | Intersection of the score superlevel set with the shell, using original 5D distances |
| Capacity bound | Imported independent observations and their arithmetic margins | A reference shell; the target capacity functional is not yet connected |
| Ring shedding | The researcher-reported `0.00774 ReGamma^4` reference and imported comparison rows | A schematic single ring, plus a separate meridional multi-focus AMR plan |
| Wall & turnover | Relative bleed and turnover scalings at declared common references | A clearly labeled logarithmic schematic; no simulated trajectory |
| One-sided outflow | `r max(u_r,0)/nu`, its margin to two, and strict boundary handling | A logarithmic diagnostic column with the boundary transformed by the same map |

These views do not assert that the reported frontier theorems have been recreated in JavaScript or that sampled values constitute a proof. The implementation uses floating-point arithmetic. The quadrature comparison is not an interval certificate.

## Theory, receipts, and real 3D

The `/research` page adds the researcher's two-track narrative, reached from the instrument header and from the ring/outflow views. Track 1 presents five reported analytical results with concept diagrams, the supplied human analogies, and the precise source or checkpoint evidence needed to connect each claim. The original narrative is preserved in `RINGS_RESEARCH_NARRATIVE.md` and downloadable at `/research/testing-the-rings-narrative.md`.

The radial-weight threshold of two is described as a reported limit of a proof method, not a universal physical velocity bound. The reciprocal-weight illustration uses a positive example on a declared circulation interval. Threshold truncation acts on field amplitude; the timeline comparison is explicitly an analogy. The two outflow constants remain separate reported quantities, pending their distinct definitions and normalizations. The reported checkpoint range 21,651–86,602 is retained separately from the earlier planned-run presets.

Track 2 compares an axisymmetric reference ring with a calculated azimuthal perturbation. Its mode control covers 1–128, with amplitude and phase controls and a coordinated circumference plot. This geometric construction illustrates symmetry breaking; it does not integrate Navier–Stokes, infer a mode growth rate, or establish whether an instability dissipates or intensifies a fluid concentration. Those outcomes require the full 3D run and convergence evidence described in `SOURCE_HANDOFF.md`.

## State and evaluation

### Research within the original sphere

The default remains the shell view, headed “A slice through five dimensions.” Research is an additive color layer and coordinated inspector: it does not replace the sphere, cap, five-coordinate controls, camera, or exact shell readouts. The angular illustration evaluates H_m(x) = ε Re[e^(iφ)((x₁ + i x₂)/R)^m] at the true five-dimensional coordinates. Its amplitude on a slice attenuates with the retained hidden coordinates. The layer has no effect on the shell integral, cap measure, selection objective, or physical flow diagnostics.

The five analytical topics are inspected alongside that same visual, using the source-scoped concept diagrams and full narrative already available on `/research`. Undefined source fields are not substituted with invented pressure, capacity, or velocity colors. The layer parameters and selected topic are included in saved experiments; legacy files restore with the new layer disabled.

All samples retain five coordinates. Camera changes and slice position are display state; they do not change the full-dimensional integral or discrete selection objective. Slice boundary classification delegates to the same canonical geometry used by the numerical layer, including decimal tangencies, point slices, and empty slices.

The evaluator runs in a module worker, with a synchronous fallback. Results are keyed to their parameter snapshot; stale worker responses cannot replace the current result. Three.js is loaded lazily. The scene renders on demand and has no automatic camera spin or audio. A renderer failure leaves the controls and numerical results available.

## Reported simulation targets

The instrument includes the two supplied target configurations:

| Circulation Reynolds number | Physical viscosity |
| ---: | ---: |
| 43,301 | 0.000005 |
| 86,603 | 0.0000025 |

Controls cover `1 <= ReGamma <= 100000` and `1e-7 <= nu <= 0.05`, with logarithmic sliders and exact numerical entry. Selecting a target updates both parameters. These are researcher-reported planned runs; no high-Re DNS result is bundled.

The AMR diagram uses illustrative core positions and refinement boxes. It does not generate an adaptive mesh or solve Navier–Stokes. Actual field snapshots, mapping coefficients, Jacobians, refinement masks, solver revisions, and convergence records are the next simulation integration. See [SOURCE_HANDOFF.md](SOURCE_HANDOFF.md) for the distinction between physical three-dimensional volume, the five-dimensional scalar lift, the spherical shell calibration, and per-field parity/operator conventions.

## Import, comparison, and reproduction

**Compare data** accepts a diagnostic JSON file or pasted JSON. Metadata records source, run, normalization, units, diagnostic definitions, and resolution. The table retains every accepted numeric diagnostic, including zero values, the strict outflow boundary, and capacity observations with negative margins. Positive representable observations are plotted on logarithmic axes; values that cannot appear there remain in the table.

The bundled **Load illustrative example** fixture was hand authored. Its labels and metadata explicitly identify it as illustrative rather than DNS.

**Export** saves parameters, the current evaluation and full samples, selected coordinates, source records, and comparison data. Nonfinite endpoints use tagged JSON objects rather than silently becoming null. Reimport validates the parameter domain and rebuilds the current evaluation deterministically. Archived evaluations and source/proof labels cannot replace the application evaluator or its source records.

Diagnostic files are limited to 1 MB, 2,000 rows, and 200 independent bound observations. Experiments are limited to 4 MB. Import operates in the browser session and performs no remote fetch of a dataset's metadata URL.

## Verification commands

```bash
npm ci --ignore-scripts --no-audit --no-fund
npm run test:math
npm run typecheck
npx eslint src/components/math src/lib/math src/workers/math-evaluator.worker.ts src/routes/math.tsx
npm run build:check
```

`build:check` compiles the existing Vercel/Nitro production output without invoking database migrations. The existing `build` command retains its migration behavior.

Vercel blocked the first preview because the repository's locked TanStack Start version was affected by [GHSA-qx66-fv34-fjm8](https://github.com/TanStack/router/security/advisories/GHSA-qx66-fv34-fjm8). This branch pins `@tanstack/react-start` to the patched `1.168.60` and resolves `@tanstack/start-server-core` to `1.169.39`. The production build, typecheck, and 55 mathematical tests pass after the update. No security bypass is enabled.

The aggregate `npm test` command includes template script tests. Its 16 failures were independently reproduced with identical failure names and normalized errors on the original base commit `1326cc64223fc167610c2157f2c24fa33a87c93b`: four missing OG skill fixtures, four app-environment fixture expectations, and eight OpenGraph fixture expectations. The existing application TypeScript suite passed separately: **141 tests, 27 suites**. These baseline failures were not suppressed or rewritten.

Browser checks covered shell rendering, slice/projection invariance, an empty slice, zero/full mass selection, illustrative data import and diagnostic table, high-Re target selection, experiment restoration, exact outflow equality, and negative radial velocity. Preview publication and final validation details are recorded in the pull request.

## Remaining source integrations

1. Import the exact Module 30 definitions of `p`, `c_R`, the target capacity, and the target exponential shell-cap conventions, together with source-matched receipts and audited declaration names.
2. Add source-produced numerical fixtures and clearly state any additional hypotheses for each target evaluator.
3. Import the multi-ring field and mesh package with a per-frame convergence record. Reconstruct physical geometry from those fields, keeping reported formulas and measured diagnostics distinct.

The source handoff is an access/version boundary: the implementation inspected the older pinned remote receipt, while the researcher reports the newer staged 31-module/322-declaration build. It does not dispute that newer report or promote the older snapshot into its replacement.
