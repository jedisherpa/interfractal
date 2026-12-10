# Interfractal Lean 4 · Zero-Global-Section Hollow Center Sequestering

[`HollowCenterSequestering.lean`](./HollowCenterSequestering.lean) formalizes seven exact **chart-local and overlap-cocycle** theorems on a 4-chart Hollow Center Leray atlas ($\bigcap_{i=0}^3 U_i = \emptyset$) — with **zero global sections, zero global constants, and zero global spacetime averages**.

## Theorems (0 `sorry`, 0 custom axioms)
1. `local_chart_sequestering_cancel` — Each individual chart $U_i$ cancels its own local $w = -1$ vacuum energy $\rho_i$ identically without referencing any global constant.
2. `chart_phase_transition_invariance` — Even chart-dependent EW/QCD phase-transition jumps $\Delta\rho_{\text{PT}}(i)$ leave $\Lambda_{\text{eff}, i}$ strictly invariant on every chart $U_i$.
3. `cech_cocycle_on_triple_overlaps` — Pairwise overlap transitions $\tau_{ij} = \Lambda_{\text{eff}, j} - \Lambda_{\text{eff}, i}$ obey the exact Čech 1-cocycle law $\tau_{ij} + \tau_{jk} + \tau_{ki} = 0$ on every triple overlap $U_i \cap U_j \cap U_k$.
4. `pairwise_seam_cancellation` — Cellular Stokes seam fluxes cancel locally in pairs ($J_{ij} + J_{ji} = 0$) on every shared overlap $U_i \cap U_j$.
5. `monopole_vs_multipole_screening` — Formalizes why quartic nested-ball screening decays by $1/16$ per shell while the $\ell = 0$ monopole stays unscreened (`1`).
6. `local_horizon_patch_ckn_scaling` — On any local causal horizon patch $U_i$ of scale $L_i > 0$, $B_i / V_i = (c M_{\text{Pl}}^2 L_i^2) / L_i^4 = c M_{\text{Pl}}^2 / L_i^2$ — strictly local, no global 4-volume needed.
7. `unimodular_vs_local_atlas_contrast` — Unimodular Gravity shifts $\Lambda_{\text{eff}}$ by $\Delta\rho_{\text{PT}}$; chart-local Hollow Center sequestering shifts $\Lambda_{\text{eff}, i}$ by `0` on every chart $U_i$.

## Local Compilation (Lean 4.35.0 + Mathlib)
```bash
lake env lean lean/HollowCenterSequestering.lean
```
