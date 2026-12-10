# Interfractal Lean 4 · Zero-Global-Section Hollow Center Formalizations

Two standalone Lean 4.35.0 + Mathlib files (`20` theorems total, `0 sorry`, `0 custom axioms`) with **zero global sections, zero global constants, and zero global spacetime 4-volumes**.

## 1. [`HollowCenterSequestering.lean`](./HollowCenterSequestering.lean) (11 Theorems)
1. `local_chart_sequestering_cancel` — Each individual chart $U_i$ cancels its own local $w = -1$ vacuum energy $\rho_i$ identically without referencing any global constant.
2. `chart_phase_transition_invariance` — Chart-dependent EW/QCD phase-transition jumps $\Delta\rho_{\text{PT}}(i)$ leave $\Lambda_{\text{eff}, i}$ strictly invariant on every chart $U_i$.
3. `cech_cocycle_on_triple_overlaps` — Pairwise overlap transitions $\tau_{ij} = \Lambda_{\text{eff}, j} - \Lambda_{\text{eff}, i}$ obey exact Čech 1-cocycle closure $\tau_{ij} + \tau_{jk} + \tau_{ki} = 0$.
4. `pairwise_seam_cancellation` — Cellular Stokes seam fluxes cancel locally in pairs ($J_{ij} + J_{ji} = 0$) on every overlap $U_i \cap U_j$.
5. `monopole_vs_multipole_screening` — Quartic nested-ball screening decays by $1/16$ per shell while the $\ell = 0$ monopole stays unscreened (`1`).
6. `local_horizon_patch_ckn_scaling` — Patch-local horizon scaling $B_i / V_i = c M_{\text{Pl}}^2 / L_i^2$.
7. `unimodular_vs_local_atlas_contrast` — Unimodular Gravity shifts $\Lambda_{\text{eff}}$ by $\Delta\rho_{\text{PT}}$; chart-local Hollow Center sequestering shifts by `0`.
8. `variational_local_sequestering_derivation` — Derives $\Lambda_i = \frac{1}{4} T_i - \Delta_i$ from integrated 3-form gerbe Euler–Lagrange equations.
9. `bianchi_seam_smoothness` — Opposite bare and vacuum jumps across $\Sigma_{ij}$ yield zero physical jump ($[\Lambda_{\text{eff}}] = 0$).
10. `dirac_bulk_zero_propagating_dof` — Bulk doubled 3-form sector has strictly `0` local propagating DoF.
11. `dirac_overlap_bf_zero_ghosts` — Overlap BF gluing has strictly `0` local propagating DoF (`0` ghosts, `0` fifth forces).

## 2. [`SingleSphereObservability.lean`](./SingleSphereObservability.lean) (9 Theorems)
Formalizes the **Single-Sphere Hollow Center Universe Proposition** (see [`docs/Single-Sphere-Hollow-Center-Proposition.md`](../docs/Single-Sphere-Hollow-Center-Proposition.md)): our experienced physical universe is one causal sphere $U_0$ inside a minimal 4-sphere Hollow Center cover $\{U_0, U_1, U_2, U_3\}$ with $\bigcap_{i=0}^3 U_i = \emptyset$.

1. `hollow_center_no_global_anchor` — Empty quadruple intersection forbids any global anchor.
2. `single_sphere_vacuum_decoupling` — $\Lambda_{\text{eff}, 0}$ cancels $\rho_0$ and ignores $\rho_1, \rho_2, \rho_3$.
3. `other_spheres_heterogeneity_invariance` — $U_1, U_2, U_3$ may have arbitrary matter and vacuum histories without shifting $\Lambda_{\text{eff}, 0}$.
4. `three_neighbor_seam_balance` — $J_{00} = 0$ and $(J_{01} + J_{02} + J_{03}) + (J_{10} + J_{20} + J_{30}) = 0$.
5. `three_triple_overlap_cocycle_closure` — The 3 triple-overlap faces touching $U_0$ close and algebraically force far-face closure $\tau_{12} + \tau_{23} + \tau_{31} = 0$.
6. `zero_wall_seam_invisibility` — Zero domain-wall jump ($[\Lambda_{\text{eff}}]_{0j} = 0$) on all three seams bordering $U_0$.
7. `single_sphere_horizon_imprint` — $\Delta_0 = B_0 / V_0 = c M_{\text{Pl}}^2 / L_0^2$ strictly on $U_0$.
8. `tetrahedral_multipole_screening_hierarchy` — Strict screening $1/16 < 1/4 < 1$ across $k = 2, 1, 0$.
9. `single_sphere_proposition_bundled` — Master bundled theorem certifying all five core claims simultaneously.

## Local Compilation (Lean 4.35.0 + Mathlib)
```bash
lake env lean lean/HollowCenterSequestering.lean
lake env lean lean/SingleSphereObservability.lean
```
