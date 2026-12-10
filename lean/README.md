# Interfractal Lean 4 · Hollow Center Sequestering Proofs

[`HollowCenterSequestering.lean`](./HollowCenterSequestering.lean) formalizes seven exact algebraic and cohomological theorems connecting **Cellular Stokes interior seam cancellation** and **4-chart Hollow Center ($\bigwedge^4 U_i = \emptyset$) atlases** to **Kaloper–Padilla-style bulk $w = -1$ vacuum sequestering** and **Cohen–Kaplan–Nelson horizon-holonomy scaling**.

## Theorems (0 `sorry`, 0 custom axioms)
1. `cellular_stokes_interior_cancel` — All 16 pairwise interior seam fluxes ($J_{ij} = -J_{ji}$) cancel identically to `0`.
2. `total_flux_equals_boundary_holonomy` — Total 4-form flux reduces identically to the exterior IR boundary holonomy $\sum_{i=0}^3 B_i$.
3. `hollow_center_sequestering_cancel` — Arbitrary constant bulk $w = -1$ vacuum energy $\rho_{\text{vac}}$ cancels identically out of $\Lambda_{\text{eff}} = \Lambda + \rho_{\text{vac}}$.
4. `phase_transition_invariance` — Electroweak / QCD symmetry-breaking jumps $\Delta\rho_{\text{PT}}$ leave $\Lambda_{\text{eff}}$ invariant.
5. `monopole_vs_multipole_screening` — Formalizes why quartic nested-ball screening gives $1/16$ per shell while the $\ell = 0$ monopole is unscreened (`1`).
6. `ckn_horizon_holonomy_scaling` — Proves $B_{\text{tot}} / V_{\text{tot}} = (c M_{\text{Pl}}^2 L^2) / L^4 = c M_{\text{Pl}}^2 / L^2$.
7. `unimodular_vs_sequestering_contrast` — Proves Unimodular Gravity shifts $\Lambda_{\text{eff}}$ by $\Delta\rho_{\text{PT}}$ while Hollow Center Sequestering shifts it by `0`.

## Local Compilation (Lean 4.35.0 + Mathlib)
Drop `HollowCenterSequestering.lean` into your `Lean 4.35.0` / Mathlib `lake` workspace and run:
```bash
lake env lean lean/HollowCenterSequestering.lean
```

> **`DEC-GATE-01` Scope:** These proofs certify the algebraic cancellation and scaling identities. They do **not** prove UV chart-overlap counterterms vanish or solve the cosmological coincidence problem.
