# Interfractal Lean 4 · Zero-Global-Section Hollow Center Suite (36 Theorems)

A standalone Lean 4.35.0 + Mathlib Lake package (**36 theorems across 4 modules**, `0 sorry`, `0 admit`, `0 custom axioms`) with **zero global sections, zero global constants, and zero global spacetime 4-volumes**.

## 1. [`HollowCenterSequestering.lean`](./HollowCenterSequestering.lean) (11 Theorems)
1. `local_chart_sequestering_cancel` — Each individual chart $U_i$ cancels its own local $w = -1$ vacuum energy $\rho_i$ identically without referencing any global constant.
2. `chart_phase_transition_invariance` — Chart-dependent EW/QCD phase-transition jumps $\Delta\rho_{\text{PT}}(i)$ leave $\Lambda_{\text{eff}, i}$ strictly invariant on every chart $U_i$.
3. `cech_cocycle_on_triple_overlaps` — Pairwise overlap transitions $\tau_{ij} = \Lambda_{\text{eff}, j} - \Lambda_{\text{eff}, i}$ obey exact Čech 1-cocycle closure $\tau_{ij} + \tau_{jk} + \tau_{ki} = 0$.
4. `pairwise_seam_cancellation` — Cellular Stokes seam fluxes cancel locally in pairs ($J_{ij} + J_{ji} = 0$) on every overlap $U_i \cap U_j$.
5. `monopole_vs_multipole_screening` — Nested-ball screening (`θ = 1/2`): scalar monopole ($\ell = 0$, or Hessian $k = \ell - 2 = 0$) stays unscreened (`1`), while $\ell = 2$ scalar (or $\ell = 4$ Hessian, matching `F02NavierStokes` Theorem 91) decays by `1/16` per shell.
6. `local_horizon_patch_ckn_scaling` — Patch-local horizon scaling $B_i / V_i = c M_{\text{Pl}}^2 / L_i^2$.
7. `unimodular_vs_local_atlas_contrast` — Unimodular Gravity shifts $\Lambda_{\text{eff}}$ by $\Delta\rho_{\text{PT}}$; chart-local Hollow Center sequestering shifts by `0`.
8. `variational_local_sequestering_derivation` — Derives $\Lambda_i = \frac{1}{4} T_i - \Delta_i$ from integrated 3-form gerbe Euler–Lagrange equations.
9. `bianchi_seam_smoothness` — Opposite bare and vacuum jumps across $\Sigma_{ij}$ yield zero physical jump ($[\Lambda_{\text{eff}}] = 0$).
10. `dirac_bulk_zero_propagating_dof` — Bulk doubled 3-form sector has strictly `0` local propagating DoF.
11. `dirac_overlap_bf_zero_ghosts` — Overlap BF gluing has strictly `0` local propagating DoF (`0` ghosts, `0` fifth forces).

## 2. [`SingleSphereObservability.lean`](./SingleSphereObservability.lean) (9 Theorems)
Formalizes the **Single-Sphere Hollow Center Universe Proposition** ([`docs/Single-Sphere-Hollow-Center-Proposition.md`](../docs/Single-Sphere-Hollow-Center-Proposition.md)): our experienced physical universe is one causal sphere $U_0$ inside a minimal 4-sphere Hollow Center cover $\{U_0, U_1, U_2, U_3\}$ with $\bigcap_{i=0}^3 U_i = \emptyset$.

1. `hollow_center_no_global_anchor` — Empty quadruple intersection forbids any global anchor.
2. `single_sphere_vacuum_decoupling` — $\Lambda_{\text{eff}, 0}$ cancels $\rho_0$ and ignores $\rho_1, \rho_2, \rho_3$.
3. `other_spheres_heterogeneity_invariance` — $U_1, U_2, U_3$ may have arbitrary matter and vacuum histories without shifting $\Lambda_{\text{eff}, 0}$.
4. `three_neighbor_seam_balance` — $J_{00} = 0$ and $(J_{01} + J_{02} + J_{03}) + (J_{10} + J_{20} + J_{30}) = 0$.
5. `three_triple_overlap_cocycle_closure` — The 3 triple-overlap faces touching $U_0$ close and algebraically force far-face closure $\tau_{12} + \tau_{23} + \tau_{31} = 0$.
6. `zero_wall_seam_invisibility` — Zero domain-wall jump ($[\Lambda_{\text{eff}}]_{0j} = 0$) on all three seams bordering $U_0$.
7. `single_sphere_horizon_imprint` — $\Delta_0 = B_0 / V_0 = c M_{\text{Pl}}^2 / L_0^2$ strictly on $U_0$.
8. `tetrahedral_multipole_screening_hierarchy` — Strict screening `1/16 < 1/4 < 1` across `k = 2, 1, 0` (scalar $\ell = k$ or Hessian $k = \ell - 2$, matching `F02NavierStokes` Theorem 91).
9. `single_sphere_proposition_bundled` — Master bundled theorem certifying all five core claims simultaneously.

## 3. [`HigherGerbeStringBridge.lean`](./HigherGerbeStringBridge.lean) (8 Theorems)
Formalizes the **Higher-Gerbe / String-Theory Bridge** ([`docs/Higher-Gerbe-String-Bridge.md`](../docs/Higher-Gerbe-String-Bridge.md)): connecting the 4-sphere Hollow Center 2-gerbe to the Swampland de Sitter frontier, $C_3/B_2$ higher-form gluing, non-geometric $T$-folds, Bousso–Polchinski fluxes, and dimensional economy.

1. `swampland_no_global_ds_anchor` — Empty quadruple meet rules out any globally anchored positive de Sitter minimum.
2. `higher_gerbe_transition_cocycle` — $A_{3,j} - A_{3,i} = dB_{2,ij}$ implies pairwise antisymmetry and exact triple-overlap Čech 1-cocycle closure.
3. `t_fold_non_geometric_seam_invariance` — Opposite duality shifts $(\Lambda - \delta, \rho + \delta)$ keep $\Lambda_{\text{eff}}$ invariant with zero wall.
4. `bousso_polchinski_vs_gerbe_sequestering` — Global flux-grid vacuum shifts by $\Delta\rho_{\text{PT}}$; 4-sphere gerbe shifts by `0`.
5. `heterogeneous_string_vacua_decoupling` — Arbitrary AdS, Minkowski, or dS vacua in $U_1, U_2, U_3$ leave $\Lambda_{\text{eff}, 0}$ invariant.
6. `dimensional_economy_zero_moduli_dof` — Compactification with $N_{\text{mod}} > 0$ scalar moduli gives $> 2$ modes vs. 4D Hollow Center gerbe giving strictly `2` graviton modes.
7. `uv_modes_inside_ir_gerbe_separation` — Arbitrary UV string/QFT vacuum $\rho_{\text{UV}}$ cancels identically inside $U_0$, leaving $c M_{\text{Pl}}^2 / L_0^2$.
8. `higher_gerbe_string_bridge_bundled` — Master bundled String-Bridge theorem.

## 4. [`GeometricHollowCoverAndCechDeRham.lean`](./GeometricHollowCoverAndCechDeRham.lean) (8 Theorems)
Proves the geometric foundations that Modules 1–3 previously carried as structure hypotheses, directly bridging to the core `LinkedTower` / `F08Hodge` / `F02NavierStokes` corpus:

1. `tetrahedral_vertices_sum_zero` — The 4 regular tetrahedral vertex functionals on $\mathbb{R}^3$ sum identically to `0`.
2. `tetrahedral_hemispheres_hollow_center` — Geometric proof of `hollow_center`: no $x \in \mathbb{R}^3$ lies in all four open tetrahedral hemispheres $\bigcap_{i=0}^3 U_i = \emptyset$.
3. `tetrahedral_triple_overlaps_nonempty` — Every triple intersection $U_i \cap U_j \cap U_k$ is explicitly inhabited by the antipodal witness $-v_\ell$.
4. `tetrahedral_cover_covers_nonzero_space` — The 4 open tetrahedral hemispheres cover all of $\mathbb{R}^3 \setminus \{0\}$.
5. `cech_derham_coboundary_squared_zero` — Exact Čech complex identities $\delta_1 \circ \delta_0 = 0$ and $\delta_2 \circ \delta_1 = 0$ over any additive abelian group of forms.
6. `gerbe_field_strength_gluing_invariance` — $A_{3,j} - A_{3,i} = d(B_{2,ij})$ with $d^2 = 0$ implies exact field-strength gluing $d(A_{3,j}) = d(A_{3,i})$ without any global potential $A_3$.
7. `gerbe_triple_overlap_2_cocycle_closure` — Triple-overlap 2-cocycle $\Omega_{ijk} := (\delta_1 B_2)_{ijk}$ is both $d$-closed ($d\Omega_{ijk} = 0$) and Čech 2-closed ($\delta_2 \Omega = 0$).
8. `oriented_seam_incidence_cancellation` — Pairwise seam cancellation $J_{ij} + J_{ji} = 0$ derived from opposite cell-boundary orientations ($\text{ori}_{ij} = -\text{ori}_{ji}$).

## Lake Build & Axiom Audit (Lean 4.35.0 + Mathlib)
```bash
lake build
lake env lean reports/AxiomAudit.lean
```
