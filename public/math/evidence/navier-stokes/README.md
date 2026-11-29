# Selected Navier–Stokes source and receipt bundle

These files are exact copies of already-public artifacts from https://math.paulcooper.ai/lean/navier-stokes/ and its public evidence receipt.

The source files and receipts match Git blobs at repository revision `d6767b12d184c5e8b4ae7b089c563dcfbad736dc` of `jedisherpa/math-paulcooperai-com`. See `manifest.json` for original URLs, pinned URLs, byte lengths and hashes.

Included:

- Complete Module 30, `NearAxisRadialPecletAndTwoScaleVise.lean`.
- Complete Module 31, `AxisymmetricCapacitySheddingAndOutflowBarriers.lean`.
- Original `VERIFICATION.json` and its byte-identical public evidence copy.
- `reports/AxiomAudit.lean` and the original `scripts/check.sh`.

The receipt reports PASS for Lean 4.35.0, 32 modules and 329 audited declarations. It has only `Classical.choice`, `Quot.sound` and `propext` in the allowed axiom list and no forbidden hits, disallowed axioms or missing declarations.

Source statements, receipt membership and byte integrity were inspected for the Interfractal walkthrough. The Lean kernel build was not rerun in that workspace. The original check script expects the complete project and the existing shared LinkedTower/mathlib build; this selected-source bundle is not a standalone build environment.

Each theorem's hypotheses are part of its statement. In particular, the aspect-ratio-free exponent ceiling retains its algebraic growth, logarithmic aspect-factor and uniform capacity-integral assumptions. The app's fixed-cap exponential calibration and angular color mode are separate mathematical illustrations.
