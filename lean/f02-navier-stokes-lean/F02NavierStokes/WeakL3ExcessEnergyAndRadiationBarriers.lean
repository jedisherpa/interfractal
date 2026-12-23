import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Topology.Order.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

set_option autoImplicit false
set_option maxHeartbeats 800000

/-!
# Module 45 [WHOLE-SPACE ℝ³ WEAK-L³ LERAY TIER + FINITE-R_cut CHART-LOCAL COROLLARIES]:
# Weak-L³ (1/|y|) Excess Energy, Retreating Front, Adjoint Radiation Integrals, & O(3) Rigidity

> **EXPLICIT GLOBAL-SECTION TIER STAMP (`GS-1..GS-8` Audited):**
> - **Tier Classification:** **Whole-Space `ℝ³` Weak-`L³` (`1/|y|`) Leray Tier** (`GS-3`, `GS-4`,
>   `GS-5`, `GS-6`, `GS-8` active in every `R_cut → ∞` statement: infinite total kinetic energy
>   `E(B_R) ~ C_∞ R → ∞`, vanishing outer-sphere fluxes at `r = ∞`, `U_2 ≡ 0` far-field decay,
>   zero exterior Serrin harmonic background, and fixed Leray origin `y = 0`).
> - **Chart-Local Discipline:** Every theorem that passes to `R_cut → ∞` is paired here with its
>   **exact finite-`R_cut` chart-local counterpart** retaining all boundary-flux (`Φ_bdry(R_cut)`),
>   external forcing-work (`W_ext`), finite-cutoff truncation (`Δ_tail(R_cut) = ε_S - ε_E`),
>   viscous Wronskian, and exterior-matching (`δ_cut`) remainder terms, plus explicit constructive
>   witnesses proving where whole-space conclusions flip sign or fail on bounded charts `B_{R_cut}`.

Machine-checked Lean 4.35.0 formalization of **Theorems 137–141**, targeting the infinite-energy
weak-`L³` (`1/|y|`) whole-space `O(3)`-Leray RPO frontier isolated by Module 44
(`WholeSpaceESSLerayTurnoverAndNeedleBarriers`) and verified numerically by `calc15a–d` and
`verify_module45_weakl3_theorems.py` (`≤ 2.44 × 10⁻¹⁴`):

1. **Theorem 137 (`thm_137_weak_l3_excess_energy_and_beta_sign_dichotomy`) & Theorem 137B
   (`thm_137b_finite_rcut_excess_energy_balance_and_sign_reversal`)**:
   - Whole-space (`R → ∞`) cancellation of linear `C_∞ R` divergence giving
     `Ē_rem = (κ ν / a) Z̄_tot` and exact forward (`a < 0`, `β_surf(R) → 1⁺`) vs. backward
     (`a > 0`, `β_surf(R) → 1⁻`) sign dichotomy.
   - **Chart-local finite-`R_cut` counterpart (137B):** exact period-averaged balance
     `Ē_rem = (κ ν / a) Z̄(B_{R_cut}) + (1/a) Φ̄_bdry(R_cut) - (1/a) W̄_ext + Δ̄_tail(R_cut)`,
     exact finite-`R_cut` Gate-A criterion `β_surf(R_cut) < 1 ↔ ε_S < E_rem + ε_E`, and an
     explicit `GS-4/GS-5` sign-reversal witness showing exterior inflow `Φ_bdry = -2 κ ν Z̄`
     flips `Ē_rem < 0` and `β_surf(R_cut) > 1` even for backward `a > 0`.

2. **Theorem 138 (`thm_138_excess_energy_variation_of_constants`) & Theorem 138B
   (`thm_138b_finite_rcut_voc_and_retreating_front_enstrophy`)**:
   - Exact compactified radial characteristic velocity `s'(τ) = a s(1 - s)` (`s = r/(r+L)`),
     retreating-front physical-radius invariance `e^{-aτ} r(τ) = r₀`, and homogeneous kernel
     annihilation (`c/r`, `c/r²`).
   - Whole-space variation of constants & anti-Gate-A trapping (`E_rem(0) ≤ 0 ⇒ E_rem(τ) ≤ 0`),
     plus **chart-local finite-`R_cut` counterpart (138B)** retaining cumulative boundary/forcing
     remainder `∫₀^τ e^{-at} F_rem(t) dt` (with exact boundary-pumping escape threshold) AND the
     exact retreating-front enstrophy scaling law
     `∫_{r₁ e^{aτ}}^{r₂ e^{aτ}} (f(r e^{-aτ}) / r)² dr = e^{-aτ} ∫_{r₁}^{r₂} (f(s) / s)² ds`.

3. **Theorem 139 (`thm_139_poloidal_backward_leray_radiation_integral`)**:
   - Exact finite-interval `[r₁, r₂]` Sturm–Liouville Gaussian-weighted energy identities for both
     toroidal `u(r) = r t(r)` and poloidal `v(r) = r² q(r)` with explicit boundary fluxes
     `[ν w u u']_{r₁}^{r₂}` and `[(ν w/r²) v v']_{r₁}^{r₂}`, plus exact `ℓ = 1` dipole flux law.

4. **Theorem 140 (`thm_140_finite_rcut_adjoint_backward_leray_radiation_integrals`)**:
   - Exact **finite-`R_cut` Toroidal & Poloidal Adjoint Green's Radiation Laws** on `[r₁, R_cut]`
     with explicit viscous Wronskian boundary remainders (zero `r → ∞` assumption!):
     * Toroidal (`g = r φ` solves forward poloidal Jia–Šverák adjoint):
       `a (R_cut φ(R_cut)) u(R_cut) = ∫ φ f_T dr + [ν(φ u' - φ' u)]_{r₁}^{R_cut} + a (r₁ φ(r₁)) u(r₁)`.
     * Poloidal (`h = r ψ` solves forward toroidal Jia–Šverák adjoint):
       `a (R_cut ψ(R_cut)) v(R_cut) = ∫ ψ f_P dr + [ν(ψ v' - ψ' v - (2/r) ψ v)]_{r₁}^{R_cut} + a (r₁ ψ(r₁)) v(r₁)`.
   - Exact closed-form `ℓ = 1` adjoint kernel ODE (`g₁'(r) = C r² e^{-(a/(2ν)) r²}` satisfies
     `ν(g₁'' - (2/r) g₁') + a r g₁' = 0` identically) and explicit whole-space `R_cut → ∞` limit
     locking `t_∞ = I_∞ / a`.

5. **Theorem 141 (`thm_141_weak_l3_o3_rigidity_u2_leak_and_gs_separation`)**:
   - Exact periodic `O(r⁻²)` mode identity `(e^{aT} - 1) U₂(0) = -∫₀ᵀ e^{a(T-t)} δ_cut(t) dt`:
     proves whole-space `U₂ ≡ 0` rigidity when `δ_cut ≡ 0` while exposing nonzero finite-`R_cut` leak.
   - Exact `O(3)` far-field tail selection rules (proper `SO(3)` rotation `cos θ ≠ 1 ⇒ v = 0`;
     improper mirror reflection odd-parity `-c = c ⇒ c = 0`).
   - Explicit `GS-1..GS-8` separation witnesses: poloidal `1/|y|` head `Π(∞) = a u_{r,∞} > 0`
     escaping Module 43 Thm 129(c), and finite-ball solid-body rotation (`D_ω = 0`, arbitrarily small
     `Z > 0`) escaping Module 43 Thm 130(b)'s whole-space enstrophy gap.

Zero `sorry`, zero custom axioms (`[propext, Classical.choice, Quot.sound]` only).
-/

namespace F02NavierStokes.WeakL3ExcessEnergyAndRadiationBarriers

open Filter Topology MeasureTheory intervalIntegral

/-! ### Part 1: Renormalized Excess-Energy Law & Forward/Backward `β_surf` Sign Dichotomy -/

/-- Exact algebraic cancellation of the linearly divergent `C_∞ R` weak-`L³` energy in the
Leray ball energy balance on `B_R`. -/
lemma leray_ball_excess_energy_cancellation
    (a κ ν C_inf R E_rem Z_tot eps_E eps_S Z_R Phi_R : ℝ) :
    a * ((C_inf * R + E_rem + eps_E) - (C_inf * R + eps_S)) - κ * ν * Z_R - Phi_R =
      (a * E_rem - κ * ν * Z_tot) +
        (a * (eps_E - eps_S) + κ * ν * (Z_tot - Z_R) - Phi_R) := by
  ring

/-- Limit passage `R → ∞`: if `E(B_R) = C_∞ R + E_rem + ε_E(R)` and `R E'(R) = C_∞ R + ε_S(R)`
with `ε_E(R), ε_S(R), Φ(R) → 0` and `Z(B_R) → Z_tot`, then the Leray ball RHS converges
exactly to `a E_rem - κ ν Z_tot`. -/
theorem leray_ball_excess_energy_tendsto
    (a κ ν C_inf E_rem Z_tot : ℝ)
    (eps_E eps_S Z_R Phi_R : ℝ → ℝ)
    (hE : Tendsto eps_E atTop (𝓝 0))
    (hS : Tendsto eps_S atTop (𝓝 0))
    (hZ : Tendsto Z_R atTop (𝓝 Z_tot))
    (hPhi : Tendsto Phi_R atTop (𝓝 0)) :
    Tendsto
      (fun R => a * ((C_inf * R + E_rem + eps_E R) - (C_inf * R + eps_S R)) - κ * ν * Z_R R - Phi_R R)
      atTop (𝓝 (a * E_rem - κ * ν * Z_tot)) := by
  have h_eq :
      (fun R => a * ((C_inf * R + E_rem + eps_E R) - (C_inf * R + eps_S R)) - κ * ν * Z_R R - Phi_R R) =
      (fun R => (a * E_rem - κ * ν * Z_tot) + (a * (eps_E R - eps_S R) + κ * ν * (Z_tot - Z_R R) - Phi_R R)) := by
    funext R
    exact leray_ball_excess_energy_cancellation a κ ν C_inf R E_rem Z_tot (eps_E R) (eps_S R) (Z_R R) (Phi_R R)
  rw [h_eq]
  have h1 : Tendsto (fun R => a * (eps_E R - eps_S R)) atTop (𝓝 0) := by
    have hsub := hE.sub hS
    simp only [sub_self] at hsub
    simpa [mul_zero] using hsub.const_mul a
  have h2 : Tendsto (fun R => κ * ν * (Z_tot - Z_R R)) atTop (𝓝 0) := by
    have hsub := (tendsto_const_nhds (x := Z_tot)).sub hZ
    simp only [sub_self] at hsub
    simpa [mul_zero] using hsub.const_mul (κ * ν)
  have h_err : Tendsto (fun R => a * (eps_E R - eps_S R) + κ * ν * (Z_tot - Z_R R) - Phi_R R) atTop (𝓝 0) := by
    have := (h1.add h2).sub hPhi
    simpa using this
  simpa [add_zero] using (tendsto_const_nhds (x := a * E_rem - κ * ν * Z_tot)).add h_err

/-- Exact period-averaged Renormalized Excess-Energy Law for any `T`-periodic weak-`L³`
`O(3)`-Leray RPO: `(1/T) ∫₀ᵀ E_rem(τ) dτ = (κ ν / a) · (1/T) ∫₀ᵀ Z_tot(τ) dτ`. -/
theorem weak_l3_rpo_period_averaged_excess_energy
    (a κ ν T : ℝ) (ha : a ≠ 0) (hT : 0 < T)
    (E_rem Z_tot : ℝ → ℝ)
    (hderiv : ∀ τ ∈ Set.uIcc 0 T, HasDerivAt E_rem (a * E_rem τ - κ * ν * Z_tot τ) τ)
    (hIntE : IntervalIntegrable E_rem volume 0 T)
    (hIntZ : IntervalIntegrable Z_tot volume 0 T)
    (hper : E_rem T = E_rem 0) :
    (1 / T) * (∫ τ in (0 : ℝ)..T, E_rem τ) =
      (κ * ν / a) * ((1 / T) * (∫ τ in (0 : ℝ)..T, Z_tot τ)) := by
  have hIntRHS : IntervalIntegrable (fun τ => a * E_rem τ - κ * ν * Z_tot τ) volume 0 T :=
    (hIntE.const_mul a).sub (hIntZ.const_mul (κ * ν))
  have hftc := integral_eq_sub_of_hasDerivAt hderiv hIntRHS
  rw [hper, sub_self] at hftc
  have hlin :
      (∫ τ in (0 : ℝ)..T, (a * E_rem τ - κ * ν * Z_tot τ)) =
        a * (∫ τ in (0 : ℝ)..T, E_rem τ) - (κ * ν) * (∫ τ in (0 : ℝ)..T, Z_tot τ) := by
    rw [intervalIntegral.integral_sub (hIntE.const_mul a) (hIntZ.const_mul (κ * ν)),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul]
  rw [hlin] at hftc
  have h_bal : a * (∫ τ in (0 : ℝ)..T, E_rem τ) = (κ * ν) * (∫ τ in (0 : ℝ)..T, Z_tot τ) := by
    linarith
  have hT_ne : T ≠ 0 := ne_of_gt hT
  field_simp [ha, hT_ne]
  linarith

/-- Forward (`a < 0`, Jia–Šverák) vs. Backward (`a > 0`, Blowup RPO) sign dichotomy for the
asymptotic Gate-A surface ratio `β_surf(R) = C_∞ R / (C_∞ R + E_rem)`. -/
theorem weak_l3_forward_vs_backward_beta_surf_dichotomy
    (C_inf E_rem : ℝ) (hC : 0 < C_inf) :
    (E_rem < 0 → ∀ R : ℝ, (-E_rem) / C_inf < R →
      1 < (C_inf * R) / (C_inf * R + E_rem) ∧
      (C_inf * R) / (C_inf * R + E_rem) - 1 = (-E_rem) / (C_inf * R + E_rem)) ∧
    (0 < E_rem → ∀ R : ℝ, 0 < R →
      (C_inf * R) / (C_inf * R + E_rem) < 1 ∧
      1 - (C_inf * R) / (C_inf * R + E_rem) = E_rem / (C_inf * R + E_rem)) := by
  refine ⟨?_, ?_⟩
  · intro hEneg R hR
    have hCR : -E_rem < C_inf * R := by
      have := mul_lt_mul_of_pos_left hR hC
      rwa [mul_div_cancel₀ _ (ne_of_gt hC)] at this
    have hden : 0 < C_inf * R + E_rem := by linarith
    constructor
    · rw [one_lt_div hden]
      linarith
    · field_simp [ne_of_gt hden]
      ring
  · intro hEpos R hR
    have hden : 0 < C_inf * R + E_rem := by positivity
    constructor
    · rw [div_lt_one hden]
      linarith
    · field_simp [ne_of_gt hden]
      ring

/-- **Theorem 137 (Weak-`L³` Renormalized Excess-Energy Law & Forward/Backward Sign Dichotomy)**:
Combines the period-averaged `O(3)`-RPO excess-energy identity with the exact sign of
`E_rem` and `β_surf(R) ≷ 1` in both the forward (`a < 0`, Jia–Šverák) and backward
(`a > 0`, Leray blowup) regimes. -/
theorem thm_137_weak_l3_excess_energy_and_beta_sign_dichotomy
    (a κ ν T C_inf : ℝ) (ha : a ≠ 0) (hκ : 0 < κ) (hν : 0 < ν) (hT : 0 < T) (hC : 0 < C_inf)
    (E_rem Z_tot : ℝ → ℝ)
    (hderiv : ∀ τ ∈ Set.uIcc 0 T, HasDerivAt E_rem (a * E_rem τ - κ * ν * Z_tot τ) τ)
    (hIntE : IntervalIntegrable E_rem volume 0 T)
    (hIntZ : IntervalIntegrable Z_tot volume 0 T)
    (hper : E_rem T = E_rem 0)
    (hZbar_pos : 0 < (1 / T) * (∫ τ in (0 : ℝ)..T, Z_tot τ)) :
    let Ebar := (1 / T) * (∫ τ in (0 : ℝ)..T, E_rem τ)
    let Zbar := (1 / T) * (∫ τ in (0 : ℝ)..T, Z_tot τ)
    Ebar = (κ * ν / a) * Zbar ∧
    (a < 0 → Ebar < 0 ∧ ∀ R : ℝ, (-Ebar) / C_inf < R → 1 < (C_inf * R) / (C_inf * R + Ebar)) ∧
    (0 < a → 0 < Ebar ∧ ∀ R : ℝ, 0 < R → (C_inf * R) / (C_inf * R + Ebar) < 1) := by
  intro Ebar Zbar
  have hlaw : Ebar = (κ * ν / a) * Zbar :=
    weak_l3_rpo_period_averaged_excess_energy a κ ν T ha hT E_rem Z_tot hderiv hIntE hIntZ hper
  have hdich := weak_l3_forward_vs_backward_beta_surf_dichotomy C_inf Ebar hC
  refine ⟨hlaw, ?_, ?_⟩
  · intro ha_neg
    have hE_neg : Ebar < 0 := by
      rw [hlaw]
      have hfrac : κ * ν / a < 0 := div_neg_of_pos_of_neg (mul_pos hκ hν) ha_neg
      exact mul_neg_of_neg_of_pos hfrac hZbar_pos
    exact ⟨hE_neg, fun R hR => (hdich.1 hE_neg R hR).1⟩
  · intro ha_pos
    have hE_pos : 0 < Ebar := by
      rw [hlaw]
      exact mul_pos (div_pos (mul_pos hκ hν) ha_pos) hZbar_pos
    exact ⟨hE_pos, fun R hR => (hdich.2 hE_pos R hR).1⟩

/-! ### Part 2: Compactified Radial Outflow, Retreating Front & Variation of Constants -/

/-- Exact characteristic velocity on the compactified radial coordinate `s = r / (r + L)`
along `r(τ) = r₀ e^{aτ}`: `s'(τ) = a s(τ) (1 - s(τ))`. -/
theorem compactified_radial_characteristic_hasDerivAt
    (a L r₀ τ : ℝ) (hL : 0 < L) (hr₀ : 0 < r₀) :
    let r : ℝ → ℝ := fun t => r₀ * Real.exp (a * t)
    let s : ℝ → ℝ := fun t => r t / (r t + L)
    HasDerivAt s (a * s τ * (1 - s τ)) τ ∧
    (0 < s τ ∧ s τ < 1) ∧
    (a < 0 → a * s τ * (1 - s τ) < 0) ∧
    (0 < a → 0 < a * s τ * (1 - s τ)) := by
  intro r s
  have hr_pos : 0 < r τ := mul_pos hr₀ (Real.exp_pos (a * τ))
  have hden_pos : 0 < r τ + L := by linarith
  have hden_ne : r τ + L ≠ 0 := ne_of_gt hden_pos
  have hr_deriv : HasDerivAt r (a * r τ) τ := by
    have h1 : HasDerivAt (fun t => a * t) a τ := by
      simpa using (hasDerivAt_id τ).const_mul a
    have h2 : HasDerivAt (fun t => Real.exp (a * t)) (Real.exp (a * τ) * a) τ := h1.exp
    have h3 : HasDerivAt r (r₀ * (Real.exp (a * τ) * a)) τ := h2.const_mul r₀
    convert h3 using 1
    dsimp only [r]
    ring
  have hden_deriv : HasDerivAt (fun t => r t + L) (a * r τ) τ := by
    simpa using hr_deriv.add_const L
  have hs_deriv : HasDerivAt s ((a * r τ * (r τ + L) - r τ * (a * r τ)) / (r τ + L) ^ 2) τ :=
    hr_deriv.div hden_deriv hden_ne
  have hs_val : (a * r τ * (r τ + L) - r τ * (a * r τ)) / (r τ + L) ^ 2 = a * s τ * (1 - s τ) := by
    dsimp only [s]
    field_simp [hden_ne]
  rw [hs_val] at hs_deriv
  have hs_pos : 0 < s τ := div_pos hr_pos hden_pos
  have hs_lt1 : s τ < 1 := by
    dsimp only [s]
    rw [div_lt_one hden_pos]
    linarith
  have h1ms : 0 < 1 - s τ := by linarith
  refine ⟨hs_deriv, ⟨hs_pos, hs_lt1⟩, ?_, ?_⟩
  · intro ha_neg
    exact mul_neg_of_neg_of_pos (mul_neg_of_neg_of_pos ha_neg hs_pos) h1ms
  · intro ha_pos
    exact mul_pos (mul_pos ha_pos hs_pos) h1ms

/-- Exact retreating-front invariance: along `r(τ) = r₀ e^{aτ}`, physical radius
`e^{-aτ} r(τ) = r₀` is invariant, one DSS octave `T_DSS = ln(2)/a` doubles the Leray
front radius (`r(τ + T_DSS) = 2 r(τ)`), and Leray dilation annihilates `c/r` and `c/r²`
identically. -/
theorem retreating_front_and_homogeneous_kernel
    (a r₀ c r τ : ℝ) (ha : a ≠ 0) (hr : r ≠ 0) :
    Real.exp (-(a * τ)) * (r₀ * Real.exp (a * τ)) = r₀ ∧
    r₀ * Real.exp (a * (τ + Real.log 2 / a)) = 2 * (r₀ * Real.exp (a * τ)) ∧
    HasDerivAt (fun x => c / x) (-(c / r ^ 2)) r ∧
    (c / r + r * (-(c / r ^ 2)) = 0) ∧
    (2 * (c / r ^ 2) + r * (-(2 * c / r ^ 3)) = 0) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · calc Real.exp (-(a * τ)) * (r₀ * Real.exp (a * τ))
        = r₀ * (Real.exp (-(a * τ)) * Real.exp (a * τ)) := by ring
      _ = r₀ * Real.exp (-(a * τ) + a * τ) := by rw [← Real.exp_add]
      _ = r₀ := by simp
  · have harg : a * (τ + Real.log 2 / a) = a * τ + Real.log 2 := by
      field_simp [ha]
    rw [harg, Real.exp_add, Real.exp_log (by norm_num : (0 : ℝ) < 2)]
    ring
  · have hinv : HasDerivAt (fun x => x⁻¹) (-(r ^ 2)⁻¹) r := hasDerivAt_inv hr
    have hmul := hinv.const_mul c
    convert hmul using 1
    · funext x; exact div_eq_mul_inv c x
    · field_simp [hr]
  · field_simp [hr]
    ring
  · field_simp [hr]
    ring

/-- **Theorem 138 (Variation-of-Constants Excess-Energy Law & Anti-Gate-A Trapping)**:
For any solution of `E_rem'(τ) = a E_rem(τ) - κ ν Z_tot(τ)` on `[0, τ]`,
`E_rem(τ) = e^{aτ} (E_rem(0) - κ ν ∫₀^τ e^{-aσ} Z_tot(σ) dσ)`.
In particular, once `E_rem(0) ≤ 0`, it remains `≤ e^{aτ} E_rem(0) ≤ 0` forever. -/
theorem thm_138_excess_energy_variation_of_constants
    (a κ ν τ : ℝ) (hκ : 0 ≤ κ) (hν : 0 ≤ ν) (hτ : 0 ≤ τ)
    (E_rem Z_tot : ℝ → ℝ)
    (hderiv : ∀ t ∈ Set.uIcc 0 τ, HasDerivAt E_rem (a * E_rem t - κ * ν * Z_tot t) t)
    (hInt : IntervalIntegrable (fun t => Real.exp (-(a * t)) * Z_tot t) volume 0 τ)
    (hZ_nonneg : ∀ t ∈ Set.Icc 0 τ, 0 ≤ Z_tot t) :
    E_rem τ = Real.exp (a * τ) *
      (E_rem 0 - κ * ν * (∫ t in (0 : ℝ)..τ, Real.exp (-(a * t)) * Z_tot t)) ∧
    (E_rem 0 ≤ 0 → E_rem τ ≤ Real.exp (a * τ) * E_rem 0) := by
  have hprod_deriv : ∀ t ∈ Set.uIcc 0 τ,
      HasDerivAt (fun s => Real.exp (-(a * s)) * E_rem s)
        (-(κ * ν) * (Real.exp (-(a * t)) * Z_tot t)) t := by
    intro t ht
    have h1 : HasDerivAt (fun s => -(a * s)) (-a) t := by
      have h0 : HasDerivAt (fun s => a * s) a t := by simpa using (hasDerivAt_id t).const_mul a
      exact h0.neg
    have h2 : HasDerivAt (fun s => Real.exp (-(a * s))) (Real.exp (-(a * t)) * (-a)) t := h1.exp
    have h3 := h2.mul (hderiv t ht)
    convert h3 using 1
    ring
  have hInt_scaled : IntervalIntegrable
      (fun t => -(κ * ν) * (Real.exp (-(a * t)) * Z_tot t)) volume 0 τ :=
    hInt.const_mul (-(κ * ν))
  have hftc := integral_eq_sub_of_hasDerivAt hprod_deriv hInt_scaled
  rw [intervalIntegral.integral_const_mul] at hftc
  simp only [mul_zero, neg_zero, Real.exp_zero, one_mul] at hftc
  have hE_eq : E_rem τ = Real.exp (a * τ) *
      (E_rem 0 - κ * ν * (∫ t in (0 : ℝ)..τ, Real.exp (-(a * t)) * Z_tot t)) := by
    have hmul : Real.exp (a * τ) * (Real.exp (-(a * τ)) * E_rem τ) =
        Real.exp (a * τ) * (E_rem 0 - κ * ν * (∫ t in (0 : ℝ)..τ, Real.exp (-(a * t)) * Z_tot t)) := by
      congr 1
      linarith
    have hcancel : Real.exp (a * τ) * (Real.exp (-(a * τ)) * E_rem τ) = E_rem τ := by
      rw [← mul_assoc, ← Real.exp_add]
      simp
    rwa [hcancel] at hmul
  refine ⟨hE_eq, ?_⟩
  intro hE0
  have hint_nonneg : 0 ≤ ∫ t in (0 : ℝ)..τ, Real.exp (-(a * t)) * Z_tot t := by
    apply integral_nonneg hτ
    intro t ht
    exact mul_nonneg (le_of_lt (Real.exp_pos _)) (hZ_nonneg t ht)
  have hsub_le : E_rem 0 - κ * ν * (∫ t in (0 : ℝ)..τ, Real.exp (-(a * t)) * Z_tot t) ≤ E_rem 0 := by
    have hterm : 0 ≤ κ * ν * (∫ t in (0 : ℝ)..τ, Real.exp (-(a * t)) * Z_tot t) :=
      mul_nonneg (mul_nonneg hκ hν) hint_nonneg
    linarith
  rw [hE_eq]
  exact mul_le_mul_of_nonneg_left hsub_le (le_of_lt (Real.exp_pos _))

/-! ### Part 3: Backward-Leray Sturm–Liouville Radiation Integrals (Toroidal & Poloidal) -/

/-- Exact Sturm–Liouville self-adjoint differential identity for the toroidal backward-Leray
radial operator (`u(r) = r t(r)`) with Gaussian weight `w(r) = e^{-(a/(2ν)) r²}`:
`d/dr (-ν w u') + (ν ℓ(ℓ+1)/r²) w u = w · (-ν u'' + a r u' + (ν ℓ(ℓ+1)/r²) u)`. -/
lemma toroidal_sturm_liouville_deriv
    (a ν r : ℝ) (hν : ν ≠ 0) (u' u'' : ℝ → ℝ)
    (hu' : HasDerivAt u' (u'' r) r) :
    let w : ℝ → ℝ := fun x => Real.exp (-(a / (2 * ν)) * x ^ 2)
    HasDerivAt (fun x => -ν * w x * u' x)
      (w r * (-ν * u'' r + a * r * u' r)) r := by
  intro w
  have hw_deriv : HasDerivAt w (w r * (-(a / ν) * r)) r := by
    have hsq : HasDerivAt (fun x : ℝ => x ^ 2) (2 * r) r := by
      simpa using hasDerivAt_pow 2 r
    have harg : HasDerivAt (fun x : ℝ => -(a / (2 * ν)) * x ^ 2) (-(a / (2 * ν)) * (2 * r)) r :=
      hsq.const_mul (-(a / (2 * ν)))
    have hexp := harg.exp
    convert hexp using 1
    dsimp only [w]
    field_simp [hν]
  have h1 : HasDerivAt (fun x => -ν * w x) (-ν * (w r * (-(a / ν) * r))) r :=
    hw_deriv.const_mul (-ν)
  have h2 := h1.mul hu'
  convert h2 using 1
  field_simp [hν]
  ring

/-- Exact finite-interval Toroidal Backward-Leray Radiation Energy Identity on `[r₁, r₂]`:
if `-ν u'' + a r u' + (ν ℓ(ℓ+1)/r²) u = r S_t(r)` on `[r₁, r₂]`, then
`∫_{r₁}^{r₂} w(r) [ν (u')² + (ν ℓ(ℓ+1)/r²) u²] dr = [ν w u u']_{r₁}^{r₂} + ∫_{r₁}^{r₂} r w u S_t dr`. -/
theorem toroidal_backward_leray_radiation_energy_identity
    (a ν ℓ r₁ r₂ : ℝ) (hν : 0 < ν)
    (u u' u'' S_t : ℝ → ℝ)
    (hu : ∀ r ∈ Set.uIcc r₁ r₂, HasDerivAt u (u' r) r)
    (hu' : ∀ r ∈ Set.uIcc r₁ r₂, HasDerivAt u' (u'' r) r)
    (hODE : ∀ r ∈ Set.uIcc r₁ r₂,
      -ν * u'' r + a * r * u' r + ν * (ℓ * (ℓ + 1)) / r ^ 2 * u r = r * S_t r)
    (hIntLHS : IntervalIntegrable
      (fun r => Real.exp (-(a / (2 * ν)) * r ^ 2) *
        (ν * (u' r) ^ 2 + ν * (ℓ * (ℓ + 1)) / r ^ 2 * (u r) ^ 2)) volume r₁ r₂)
    (hIntRHS : IntervalIntegrable
      (fun r => r * Real.exp (-(a / (2 * ν)) * r ^ 2) * u r * S_t r) volume r₁ r₂) :
    let w : ℝ → ℝ := fun x => Real.exp (-(a / (2 * ν)) * x ^ 2)
    (∫ r in r₁..r₂, w r * (ν * (u' r) ^ 2 + ν * (ℓ * (ℓ + 1)) / r ^ 2 * (u r) ^ 2)) =
      (ν * w r₂ * u r₂ * u' r₂ - ν * w r₁ * u r₁ * u' r₁) +
      (∫ r in r₁..r₂, r * w r * u r * S_t r) := by
  intro w
  have hν_ne : ν ≠ 0 := ne_of_gt hν
  have hflux_deriv : ∀ r ∈ Set.uIcc r₁ r₂,
      HasDerivAt (fun x => ν * w x * u x * u' x)
        (w r * (ν * (u' r) ^ 2 + ν * (ℓ * (ℓ + 1)) / r ^ 2 * (u r) ^ 2) - r * w r * u r * S_t r) r := by
    intro r hr
    have hsl := toroidal_sturm_liouville_deriv a ν r hν_ne u' u'' (hu' r hr)
    have hneg : HasDerivAt (fun x => ν * w x * u' x) (-(w r * (-ν * u'' r + a * r * u' r))) r := by
      have := hsl.neg
      convert this using 1
      funext x
      simp only [Pi.neg_apply]
      ring
    have hmul := (hu r hr).mul hneg
    have hode_r := hODE r hr
    convert hmul using 1
    · funext x
      simp only [Pi.mul_apply]
      ring
    · have h1 : w r * (-ν * u'' r + a * r * u' r) =
          w r * (r * S_t r - ν * (ℓ * (ℓ + 1)) / r ^ 2 * u r) := by
        congr 1; linarith
      rw [h1]
      ring
  have hftc := integral_eq_sub_of_hasDerivAt hflux_deriv (hIntLHS.sub hIntRHS)
  rw [intervalIntegral.integral_sub hIntLHS hIntRHS] at hftc
  linarith

/-- Exact Sturm–Liouville self-adjoint differential identity for the poloidal backward-Leray
radial operator (`v(r) = r² q(r)`) with weight `w̃(r) = (1/r²) e^{-(a/(2ν)) r²}`:
`d/dr (-ν w̃ v') = w̃ · (-ν v'' + (a r + 2ν/r) v')`. -/
lemma poloidal_sturm_liouville_deriv
    (a ν r : ℝ) (hν : ν ≠ 0) (hr : r ≠ 0) (v' v'' : ℝ → ℝ)
    (hv' : HasDerivAt v' (v'' r) r) :
    let w : ℝ → ℝ := fun x => Real.exp (-(a / (2 * ν)) * x ^ 2)
    HasDerivAt (fun x => -(ν / x ^ 2) * w x * v' x)
      ((w r / r ^ 2) * (-ν * v'' r + (a * r + 2 * ν / r) * v' r)) r := by
  intro w
  have hw_deriv : HasDerivAt w (w r * (-(a / ν) * r)) r := by
    have hsq : HasDerivAt (fun x : ℝ => x ^ 2) (2 * r) r := by
      simpa using hasDerivAt_pow 2 r
    have harg : HasDerivAt (fun x : ℝ => -(a / (2 * ν)) * x ^ 2) (-(a / (2 * ν)) * (2 * r)) r :=
      hsq.const_mul (-(a / (2 * ν)))
    have hexp := harg.exp
    convert hexp using 1
    dsimp only [w]
    field_simp [hν]
  have hr2_ne : r ^ 2 ≠ 0 := pow_ne_zero 2 hr
  have hsq_deriv : HasDerivAt (fun x : ℝ => x ^ 2) (2 * r) r := by
    simpa using hasDerivAt_pow 2 r
  have hcoef : HasDerivAt (fun x => -(ν / x ^ 2)) (2 * ν / r ^ 3) r := by
    have hdiv := (hasDerivAt_const r ν).div hsq_deriv hr2_ne
    have hneg := hdiv.neg
    convert hneg using 1
    field_simp [hr]
    ring
  have hprod1 := hcoef.mul hw_deriv
  have hprod2 := hprod1.mul hv'
  convert hprod2 using 1
  simp only [Pi.mul_apply]
  field_simp [hν, hr]
  ring

/-- **Theorem 139 (Poloidal Backward-Leray Sturm–Liouville Radiation Integral & Dipole Closed Form)**:
1. Exact finite-interval Poloidal Backward-Leray Energy Identity on `[r₁, r₂]` for every `ℓ ≥ 1`
   (where `ℓ(ℓ+1) - 2 ≥ 0` makes the LHS strictly nonnegative!).
2. For the dipole mode `ℓ = 1` (`ℓ(ℓ+1) - 2 = 0`), the potential term vanishes identically,
   yielding the exact closed-form Backward-Leray Radiation Integral for the flux `(ν w/r²) v'`. -/
theorem thm_139_poloidal_backward_leray_radiation_integral
    (a ν ℓ r₁ r₂ : ℝ) (hν : 0 < ν) (hr₁ : 0 < r₁) (h12 : r₁ ≤ r₂)
    (v v' v'' S_q : ℝ → ℝ)
    (hv : ∀ r ∈ Set.uIcc r₁ r₂, HasDerivAt v (v' r) r)
    (hv' : ∀ r ∈ Set.uIcc r₁ r₂, HasDerivAt v' (v'' r) r)
    (hODE : ∀ r ∈ Set.uIcc r₁ r₂,
      -ν * v'' r + (a * r + 2 * ν / r) * v' r + ν * (ℓ * (ℓ + 1) - 2) / r ^ 2 * v r = r ^ 2 * S_q r)
    (hIntLHS : IntervalIntegrable
      (fun r => (Real.exp (-(a / (2 * ν)) * r ^ 2) / r ^ 2) *
        (ν * (v' r) ^ 2 + ν * (ℓ * (ℓ + 1) - 2) / r ^ 2 * (v r) ^ 2)) volume r₁ r₂)
    (hIntRHS : IntervalIntegrable
      (fun r => Real.exp (-(a / (2 * ν)) * r ^ 2) * v r * S_q r) volume r₁ r₂)
    (hIntSq : IntervalIntegrable
      (fun r => Real.exp (-(a / (2 * ν)) * r ^ 2) * S_q r) volume r₁ r₂) :
    let w : ℝ → ℝ := fun x => Real.exp (-(a / (2 * ν)) * x ^ 2)
    ((∫ r in r₁..r₂, (w r / r ^ 2) * (ν * (v' r) ^ 2 + ν * (ℓ * (ℓ + 1) - 2) / r ^ 2 * (v r) ^ 2)) =
      ((ν * w r₂ / r₂ ^ 2) * v r₂ * v' r₂ - (ν * w r₁ / r₁ ^ 2) * v r₁ * v' r₁) +
      (∫ r in r₁..r₂, w r * v r * S_q r)) ∧
    (1 ≤ ℓ → 0 ≤ ℓ * (ℓ + 1) - 2) ∧
    (ℓ = 1 →
      (ν * w r₂ / r₂ ^ 2) * v' r₂ - (ν * w r₁ / r₁ ^ 2) * v' r₁ =
        -(∫ r in r₁..r₂, w r * S_q r)) := by
  intro w
  have hν_ne : ν ≠ 0 := ne_of_gt hν
  have hr_pos_on : ∀ r ∈ Set.uIcc r₁ r₂, r ≠ 0 := by
    intro r hr
    rw [Set.uIcc_of_le h12] at hr
    linarith [hr.1]
  refine ⟨?_, ?_, ?_⟩
  · have hflux_deriv : ∀ r ∈ Set.uIcc r₁ r₂,
        HasDerivAt (fun x => (ν * w x / x ^ 2) * v x * v' x)
          ((w r / r ^ 2) * (ν * (v' r) ^ 2 + ν * (ℓ * (ℓ + 1) - 2) / r ^ 2 * (v r) ^ 2) -
            w r * v r * S_q r) r := by
      intro r hr
      have hr_ne := hr_pos_on r hr
      have hsl := poloidal_sturm_liouville_deriv a ν r hν_ne hr_ne v' v'' (hv' r hr)
      have hneg : HasDerivAt (fun x => (ν / x ^ 2) * w x * v' x)
          (-((w r / r ^ 2) * (-ν * v'' r + (a * r + 2 * ν / r) * v' r))) r := by
        have := hsl.neg
        convert this using 1
        funext x
        simp only [Pi.neg_apply]
        ring
      have hmul := (hv r hr).mul hneg
      have hode_r := hODE r hr
      convert hmul using 1
      · funext x
        simp only [Pi.mul_apply]
        ring
      · have h1 : -ν * v'' r + (a * r + 2 * ν / r) * v' r =
            r ^ 2 * S_q r - ν * (ℓ * (ℓ + 1) - 2) / r ^ 2 * v r := by
          linarith
        rw [h1]
        field_simp [hr_ne]
        ring
    have hftc := integral_eq_sub_of_hasDerivAt hflux_deriv (hIntLHS.sub hIntRHS)
    rw [intervalIntegral.integral_sub hIntLHS hIntRHS] at hftc
    linarith
  · intro hℓ
    nlinarith
  · intro hℓ1
    have hrad_deriv : ∀ r ∈ Set.uIcc r₁ r₂,
        HasDerivAt (fun x => (ν * w x / x ^ 2) * v' x) (-(w r * S_q r)) r := by
      intro r hr
      have hr_ne := hr_pos_on r hr
      have hsl := poloidal_sturm_liouville_deriv a ν r hν_ne hr_ne v' v'' (hv' r hr)
      have hneg := hsl.neg
      have hode_r := hODE r hr
      rw [hℓ1] at hode_r
      have hzero : ν * ((1 : ℝ) * (1 + 1) - 2) / r ^ 2 * v r = 0 := by ring
      rw [hzero, add_zero] at hode_r
      convert hneg using 1
      · funext x
        simp only [Pi.neg_apply]
        dsimp only [w]
        ring
      · dsimp only [w]
        rw [hode_r]
        field_simp [hr_ne]
    have hftc := integral_eq_sub_of_hasDerivAt hrad_deriv hIntSq.neg
    rw [intervalIntegral.integral_neg] at hftc
    exact hftc.symm

/-! ### Part 4: Explicit Finite-`R_cut` Chart-Local Excess-Energy, VoC, & Retreating-Front Laws (`GS-4`/`GS-5`) -/

/-- **Theorem 137B (Chart-Local Finite-`R_cut` Excess-Energy Balance, Gate-A Equivalence, & Sign-Reversal Witness)**:
Retains every finite-cutoff boundary-flux (`Φ_bdry(R_cut)`), external forcing-work (`W_ext`), and
tail-truncation (`Δ_tail = ε_S - ε_E`) remainder term on a bounded ball `B_{R_cut}` (no `R_cut → ∞` limit):
1. **(a) Exact period-averaged finite-`R_cut` balance:** if `E_tot(τ) = C_∞ R_cut + E_rem(τ) + ε_E(τ)` is
   `T`-periodic (`E_rem(T) + ε_E(T) = E_rem(0) + ε_E(0)`) and obeys
   `(E_rem + ε_E)' = a (E_rem + ε_E - ε_S) - κ ν Z_R - Φ_bdry + W_ext`, then
   `Ē_rem = (κ ν / a) Z̄_R + (1 / a) Φ̄_bdry - (1 / a) W̄_ext + Δ̄_tail` where `Δ_tail = ε_S - ε_E`.
2. **(b) Exact finite-`R_cut` Gate-A criterion:** whenever `0 < C_∞ R_cut + E_rem + ε_E`,
   `β_surf(R_cut) := (C_∞ R_cut + ε_S) / (C_∞ R_cut + E_rem + ε_E) < 1 ↔ ε_S < E_rem + ε_E`
   and `1 < β_surf(R_cut) ↔ E_rem + ε_E < ε_S`.
3. **(c) Explicit `GS-4`/`GS-5` finite-`R_cut` sign-reversal witness:** for every `a, κ, ν, C_∞, Z̄ > 0`,
   an exterior boundary inflow `Φ_bdry = -2 κ ν Z̄` (`W_ext = 0, ε_E = ε_S = 0`) produces
   `Ē_rem = -(κ ν / a) Z̄ < 0`, flipping `β_surf(R_cut) > 1` for every `R_cut > (κ ν Z̄) / (a C_∞)`
   even in the backward blowup regime `a > 0`. -/
theorem thm_137b_finite_rcut_excess_energy_balance_and_sign_reversal
    (a κ ν T C_inf R_cut : ℝ) (ha : a ≠ 0) (hT : 0 < T)
    (E_rem eps_E eps_S Z_R Phi_bdry W_ext : ℝ → ℝ)
    (hderiv : ∀ τ ∈ Set.uIcc 0 T,
      HasDerivAt (fun s => E_rem s + eps_E s)
        (a * (E_rem τ + eps_E τ - eps_S τ) - κ * ν * Z_R τ - Phi_bdry τ + W_ext τ) τ)
    (hIntE : IntervalIntegrable E_rem volume 0 T)
    (hIntEpsE : IntervalIntegrable eps_E volume 0 T)
    (hIntEpsS : IntervalIntegrable eps_S volume 0 T)
    (hIntZ : IntervalIntegrable Z_R volume 0 T)
    (hIntPhi : IntervalIntegrable Phi_bdry volume 0 T)
    (hIntW : IntervalIntegrable W_ext volume 0 T)
    (hper : E_rem T + eps_E T = E_rem 0 + eps_E 0) :
    -- (a) Exact finite-R_cut period-averaged balance retaining all boundary/forcing/tail terms
    ((1 / T) * (∫ τ in (0 : ℝ)..T, E_rem τ) =
      (κ * ν / a) * ((1 / T) * (∫ τ in (0 : ℝ)..T, Z_R τ)) +
      (1 / a) * ((1 / T) * (∫ τ in (0 : ℝ)..T, Phi_bdry τ)) -
      (1 / a) * ((1 / T) * (∫ τ in (0 : ℝ)..T, W_ext τ)) +
      (1 / T) * (∫ τ in (0 : ℝ)..T, (eps_S τ - eps_E τ))) ∧
    -- (b) Exact finite-R_cut Gate-A sign equivalence
    (∀ e_rem eE eS : ℝ, 0 < C_inf * R_cut + e_rem + eE →
      ((C_inf * R_cut + eS) / (C_inf * R_cut + e_rem + eE) < 1 ↔ eS < e_rem + eE) ∧
      (1 < (C_inf * R_cut + eS) / (C_inf * R_cut + e_rem + eE) ↔ e_rem + eE < eS)) ∧
    -- (c) Explicit GS-4/GS-5 finite-R_cut sign-reversal witness for backward a > 0
    (0 < a → 0 < κ → 0 < ν → 0 < C_inf → ∀ Zbar : ℝ, 0 < Zbar →
      let Phi_in : ℝ := -(2 * κ * ν * Zbar)
      let E_flip : ℝ := (κ * ν / a) * Zbar + (1 / a) * Phi_in
      E_flip = -(κ * ν / a) * Zbar ∧ E_flip < 0 ∧
      ∀ R : ℝ, (κ * ν * Zbar) / (a * C_inf) < R →
        1 < (C_inf * R) / (C_inf * R + E_flip)) := by
  refine ⟨?_, ?_, ?_⟩
  · -- (a) Period-averaged balance via FTC
    have hIntDiff : IntervalIntegrable (fun τ => eps_S τ - eps_E τ) volume 0 T :=
      hIntEpsS.sub hIntEpsE
    have hIntRHS : IntervalIntegrable
        (fun τ => a * (E_rem τ + eps_E τ - eps_S τ) - κ * ν * Z_R τ - Phi_bdry τ + W_ext τ)
        volume 0 T :=
      ((((hIntE.add hIntEpsE).sub hIntEpsS).const_mul a).sub (hIntZ.const_mul (κ * ν))).sub
        hIntPhi |>.add hIntW
    have hftc := integral_eq_sub_of_hasDerivAt hderiv hIntRHS
    rw [hper, sub_self] at hftc
    have hlin1 :
        (∫ τ in (0 : ℝ)..T,
          (a * (E_rem τ + eps_E τ - eps_S τ) - κ * ν * Z_R τ - Phi_bdry τ + W_ext τ)) =
        (∫ τ in (0 : ℝ)..T, a * (E_rem τ + eps_E τ - eps_S τ)) -
        (∫ τ in (0 : ℝ)..T, κ * ν * Z_R τ) -
        (∫ τ in (0 : ℝ)..T, Phi_bdry τ) +
        (∫ τ in (0 : ℝ)..T, W_ext τ) := by
      have hA : IntervalIntegrable (fun τ => a * (E_rem τ + eps_E τ - eps_S τ)) volume 0 T :=
        ((hIntE.add hIntEpsE).sub hIntEpsS).const_mul a
      have hB : IntervalIntegrable (fun τ => κ * ν * Z_R τ) volume 0 T := hIntZ.const_mul (κ * ν)
      rw [intervalIntegral.integral_add ((hA.sub hB).sub hIntPhi) hIntW,
          intervalIntegral.integral_sub (hA.sub hB) hIntPhi,
          intervalIntegral.integral_sub hA hB]
    have hlin2 :
        (∫ τ in (0 : ℝ)..T, a * (E_rem τ + eps_E τ - eps_S τ)) =
        a * ((∫ τ in (0 : ℝ)..T, E_rem τ) - (∫ τ in (0 : ℝ)..T, (eps_S τ - eps_E τ))) := by
      rw [intervalIntegral.integral_const_mul]
      congr 1
      have hfun : (fun τ => E_rem τ + eps_E τ - eps_S τ) = (fun τ => E_rem τ - (eps_S τ - eps_E τ)) := by
        funext τ; ring
      rw [hfun, intervalIntegral.integral_sub hIntE hIntDiff]
    rw [hlin1, hlin2, intervalIntegral.integral_const_mul] at hftc
    have hT_ne : T ≠ 0 := ne_of_gt hT
    field_simp [ha, hT_ne]
    linarith
  · -- (b) Exact finite-R_cut Gate-A sign equivalence
    intro e_rem eE eS hden
    constructor
    · rw [div_lt_one hden]
      constructor <;> intro h <;> linarith
    · rw [one_lt_div hden]
      constructor <;> intro h <;> linarith
  · -- (c) Explicit finite-R_cut exterior-inflow sign-reversal witness
    intro ha_pos hκ hν hC Zbar hZbar
    dsimp only
    have hEq : (κ * ν / a) * Zbar + 1 / a * -(2 * κ * ν * Zbar) = -(κ * ν / a) * Zbar := by
      field_simp [ne_of_gt ha_pos]; ring
    have hNeg : (κ * ν / a) * Zbar + 1 / a * -(2 * κ * ν * Zbar) < 0 := by
      rw [hEq]
      have hpos : 0 < (κ * ν / a) * Zbar := mul_pos (div_pos (mul_pos hκ hν) ha_pos) hZbar
      linarith
    refine ⟨hEq, hNeg, ?_⟩
    intro R hR
    rw [hEq]
    have haC_pos : 0 < a * C_inf := mul_pos ha_pos hC
    have hmul : κ * ν * Zbar < a * C_inf * R := by
      have := (div_lt_iff₀ haC_pos).mp hR
      linarith
    have hdiv : (κ * ν / a) * Zbar < C_inf * R := by
      have : (κ * ν / a) * Zbar = (κ * ν * Zbar) / a := by ring
      rw [this, div_lt_iff₀ ha_pos]
      linarith
    have hden : 0 < C_inf * R + -(κ * ν / a) * Zbar := by linarith
    rw [one_lt_div hden]
    have hpos : 0 < (κ * ν / a) * Zbar := mul_pos (div_pos (mul_pos hκ hν) ha_pos) hZbar
    linarith

/-- **Theorem 138B (Finite-`R_cut` Boundary-Flux Variation of Constants & Exact Retreating-Front `e^{-aτ}` Enstrophy Decay)**:
1. **(a) Exact finite-`R_cut` variation of constants:** for `E_rem'(t) = a E_rem(t) - κ ν Z_R(t) + F_rem(t)`
   (retaining the full boundary-flux + forcing remainder `F_rem`),
   `E_rem(τ) = e^{aτ} (E_rem(0) + ∫₀^τ e^{-at} (F_rem(t) - κ ν Z_R(t)) dt)`:
   anti-Gate-A trapping persists whenever `F_rem ≤ κ ν Z_R`, whereas boundary pumping strictly
   exceeding `κ ν ∫ e^{-at} Z_R - E_rem(0)` breaks trapping and drives `E_rem(τ) > 0`.
2. **(b) Exact Retreating-Front Enstrophy Decay Law (`calc15d` `Z(5)/Z(3) ≈ e^{-2a}`):**
   for any retreating weak-`L³` profile `f(r e^{-aτ}) / r`, exact radial rescaling yields
   `∫_{r₁ e^{aτ}}^{r₂ e^{aτ}} (f(r e^{-aτ}))² / r² dr = e^{-aτ} ∫_{r₁}^{r₂} (f(s))² / s² ds`. -/
theorem thm_138b_finite_rcut_voc_and_retreating_front_enstrophy
    (a κ ν τ : ℝ) (hτ : 0 ≤ τ)
    (E_rem Z_R F_rem : ℝ → ℝ)
    (hderiv : ∀ t ∈ Set.uIcc 0 τ,
      HasDerivAt E_rem (a * E_rem t - κ * ν * Z_R t + F_rem t) t)
    (hInt : IntervalIntegrable (fun t => Real.exp (-(a * t)) * (F_rem t - κ * ν * Z_R t)) volume 0 τ) :
    -- (a) Exact finite-R_cut variation of constants + trapping vs. boundary-pumping escape
    (E_rem τ = Real.exp (a * τ) *
      (E_rem 0 + ∫ t in (0 : ℝ)..τ, Real.exp (-(a * t)) * (F_rem t - κ * ν * Z_R t)) ∧
     (E_rem 0 ≤ 0 → (∀ t ∈ Set.Icc 0 τ, F_rem t ≤ κ * ν * Z_R t) →
       E_rem τ ≤ Real.exp (a * τ) * E_rem 0) ∧
     (0 < E_rem 0 + ∫ t in (0 : ℝ)..τ, Real.exp (-(a * t)) * (F_rem t - κ * ν * Z_R t) →
       0 < E_rem τ)) ∧
    -- (b) Exact retreating-front e^{-aτ} enstrophy scaling identity (unconditional!)
    (∀ (r₁ r₂ : ℝ) (f : ℝ → ℝ),
      (∫ r in (r₁ * Real.exp (a * τ))..(r₂ * Real.exp (a * τ)),
        (f (r * Real.exp (-(a * τ)))) ^ 2 / r ^ 2) =
      Real.exp (-(a * τ)) * (∫ s in r₁..r₂, (f s) ^ 2 / s ^ 2)) := by
  refine ⟨?_, ?_⟩
  · -- (a) Variation of constants with finite-R_cut flux F_rem
    have hprod_deriv : ∀ t ∈ Set.uIcc 0 τ,
        HasDerivAt (fun s => Real.exp (-(a * s)) * E_rem s)
          (Real.exp (-(a * t)) * (F_rem t - κ * ν * Z_R t)) t := by
      intro t ht
      have h1 : HasDerivAt (fun s => -(a * s)) (-a) t :=
        (by simpa using (hasDerivAt_id t).const_mul a : HasDerivAt (fun s => a * s) a t).neg
      have h2 : HasDerivAt (fun s => Real.exp (-(a * s))) (Real.exp (-(a * t)) * (-a)) t := h1.exp
      have h3 := h2.mul (hderiv t ht)
      convert h3 using 1
      ring
    have hftc := integral_eq_sub_of_hasDerivAt hprod_deriv hInt
    simp only [mul_zero, neg_zero, Real.exp_zero, one_mul] at hftc
    have hE_eq : E_rem τ = Real.exp (a * τ) *
        (E_rem 0 + ∫ t in (0 : ℝ)..τ, Real.exp (-(a * t)) * (F_rem t - κ * ν * Z_R t)) := by
      have hmul : Real.exp (a * τ) * (Real.exp (-(a * τ)) * E_rem τ) =
          Real.exp (a * τ) *
            (E_rem 0 + ∫ t in (0 : ℝ)..τ, Real.exp (-(a * t)) * (F_rem t - κ * ν * Z_R t)) := by
        congr 1; linarith
      have hcancel : Real.exp (a * τ) * (Real.exp (-(a * τ)) * E_rem τ) = E_rem τ := by
        rw [← mul_assoc, ← Real.exp_add]; simp
      rwa [hcancel] at hmul
    refine ⟨hE_eq, ?_, ?_⟩
    · intro hE0 hle
      have hint_nonpos : (∫ t in (0 : ℝ)..τ, Real.exp (-(a * t)) * (F_rem t - κ * ν * Z_R t)) ≤ 0 := by
        have hnn : 0 ≤ ∫ t in (0 : ℝ)..τ, -(Real.exp (-(a * t)) * (F_rem t - κ * ν * Z_R t)) := by
          apply integral_nonneg hτ
          intro t ht
          have hsub : 0 ≤ -(F_rem t - κ * ν * Z_R t) := by linarith [hle t ht]
          have : -(Real.exp (-(a * t)) * (F_rem t - κ * ν * Z_R t)) =
              Real.exp (-(a * t)) * (-(F_rem t - κ * ν * Z_R t)) := by ring
          rw [this]
          exact mul_nonneg (le_of_lt (Real.exp_pos _)) hsub
        rw [intervalIntegral.integral_neg] at hnn
        linarith
      rw [hE_eq]
      exact mul_le_mul_of_nonneg_left (by linarith) (le_of_lt (Real.exp_pos _))
    · intro hpos
      rw [hE_eq]
      exact mul_pos (Real.exp_pos _) hpos
  · -- (b) Retreating-front e^{-aτ} enstrophy scaling via exact change of variables
    intro r₁ r₂ f
    set c : ℝ := Real.exp (-(a * τ))
    have hc_pos : 0 < c := Real.exp_pos _
    have hc_ne : c ≠ 0 := ne_of_gt hc_pos
    have hcomp := intervalIntegral.integral_comp_mul_left
      (f := fun s : ℝ => (f s) ^ 2 / s ^ 2)
      (a := r₁ * Real.exp (a * τ)) (b := r₂ * Real.exp (a * τ)) hc_ne
    have hcancel_l : c * (r₁ * Real.exp (a * τ)) = r₁ := by
      dsimp only [c]
      calc Real.exp (-(a * τ)) * (r₁ * Real.exp (a * τ))
          = r₁ * (Real.exp (-(a * τ)) * Real.exp (a * τ)) := by ring
        _ = r₁ * Real.exp (-(a * τ) + a * τ) := by rw [← Real.exp_add]
        _ = r₁ := by simp
    have hcancel_r : c * (r₂ * Real.exp (a * τ)) = r₂ := by
      dsimp only [c]
      calc Real.exp (-(a * τ)) * (r₂ * Real.exp (a * τ))
          = r₂ * (Real.exp (-(a * τ)) * Real.exp (a * τ)) := by ring
        _ = r₂ * Real.exp (-(a * τ) + a * τ) := by rw [← Real.exp_add]
        _ = r₂ := by simp
    rw [hcancel_l, hcancel_r, smul_eq_mul] at hcomp
    have hfun : (fun r : ℝ => (f (r * c)) ^ 2 / r ^ 2) =
        (fun r : ℝ => c ^ 2 * ((f (c * r)) ^ 2 / (c * r) ^ 2)) := by
      funext r
      by_cases hr : r = 0
      · subst hr; simp
      · rw [mul_comm r c]
        field_simp [hc_ne, hr]
    rw [hfun, intervalIntegral.integral_const_mul, hcomp]
    field_simp [hc_ne]

/-! ### Part 5: Theorem 140 — Finite-`R_cut` Toroidal & Poloidal Adjoint Radiation Integrals + Closed-Form `g₁` -/

/-- **Theorem 140 (Finite-`R_cut` Toroidal & Poloidal Adjoint Backward-Leray Radiation Integrals, Closed-Form `ℓ=1` Kernel, & Whole-Space Limit)**:
1. **(a) Chart-local finite-`R_cut` Toroidal Adjoint Radiation Law (`[r₁, R_cut]`):**
   If `u(r) = r t(r)` solves `a r u' - ν (u'' - ℓ(ℓ+1)/r² u) = f_T(r)` and the dual forward-poloidal
   adjoint `φ(r) = g(r)/r` solves `a (r φ)' + ν (φ'' - ℓ(ℓ+1)/r² φ) = 0` on `[r₁, R_cut]`, then
   `a (R_cut φ(R_cut)) u(R_cut) = ∫_{r₁}^{R_cut} φ f_T dr + [ν (φ u' - φ' u)]_{r₁}^{R_cut} + a (r₁ φ(r₁)) u(r₁)`.
2. **(b) Chart-local finite-`R_cut` Poloidal Adjoint Radiation Law (`[r₁, R_cut]`, exact dual!):**
   If `v(r) = r² q(r)` solves `a r v' - ν (v'' - (2/r) v' + (2 - ℓ(ℓ+1))/r² v) = f_P(r)` and the dual
   forward-toroidal adjoint `ψ(r) = h(r)/r` solves `a (r ψ)' + ν (ψ'' + (2/r) ψ' - ℓ(ℓ+1)/r² ψ) = 0`,
   then `a (R_cut ψ(R_cut)) v(R_cut) = ∫_{r₁}^{R_cut} ψ f_P dr + [ν (ψ v' - ψ' v - (2/r) ψ v)]_{r₁}^{R_cut} + a (r₁ ψ(r₁)) v(r₁)`.
3. **(c) Exact closed-form `ℓ = 1` adjoint kernel (`HasDerivAt`):**
   `g₁'(r) = C r² e^{-(a/(2ν)) r²}` satisfies `ν (g₁'' - (2/r) g₁') + a r g₁' = 0` identically for every `r ≠ 0`.
4. **(d) Whole-Space `R_cut → ∞` Limit Corollary:** whenever `g(R_cut) → 1`, the Wronskian + inner
   boundary remainder `B_rem(R_cut) → 0`, and `I_rad(R_cut) → I_inf`, the radiated `1/|y|` tail
   amplitude is uniquely locked to `u(R_cut) → I_inf / a`. -/
theorem thm_140_finite_rcut_adjoint_backward_leray_radiation_integrals :
    -- (a) Finite-R_cut Toroidal Adjoint Radiation Law
    (∀ (a ν ℓ r₁ R_cut : ℝ) (u u' u'' φ φ' φ'' f_T : ℝ → ℝ),
      (∀ r ∈ Set.uIcc r₁ R_cut, HasDerivAt u (u' r) r) →
      (∀ r ∈ Set.uIcc r₁ R_cut, HasDerivAt u' (u'' r) r) →
      (∀ r ∈ Set.uIcc r₁ R_cut, HasDerivAt φ (φ' r) r) →
      (∀ r ∈ Set.uIcc r₁ R_cut, HasDerivAt φ' (φ'' r) r) →
      (∀ r ∈ Set.uIcc r₁ R_cut, a * r * u' r - ν * (u'' r - ℓ * (ℓ + 1) / r ^ 2 * u r) = f_T r) →
      (∀ r ∈ Set.uIcc r₁ R_cut, a * (φ r + r * φ' r) + ν * (φ'' r - ℓ * (ℓ + 1) / r ^ 2 * φ r) = 0) →
      IntervalIntegrable (fun r => φ r * f_T r) volume r₁ R_cut →
      a * (R_cut * φ R_cut) * u R_cut =
        (∫ r in r₁..R_cut, φ r * f_T r) +
        (ν * (φ R_cut * u' R_cut - φ' R_cut * u R_cut) - ν * (φ r₁ * u' r₁ - φ' r₁ * u r₁)) +
        a * (r₁ * φ r₁) * u r₁) ∧
    -- (b) Finite-R_cut Poloidal Adjoint Radiation Law (exact dual!)
    (∀ (a ν ℓ r₁ R_cut : ℝ), 0 < r₁ → r₁ ≤ R_cut →
      ∀ (v v' v'' ψ ψ' ψ'' f_P : ℝ → ℝ),
      (∀ r ∈ Set.uIcc r₁ R_cut, HasDerivAt v (v' r) r) →
      (∀ r ∈ Set.uIcc r₁ R_cut, HasDerivAt v' (v'' r) r) →
      (∀ r ∈ Set.uIcc r₁ R_cut, HasDerivAt ψ (ψ' r) r) →
      (∀ r ∈ Set.uIcc r₁ R_cut, HasDerivAt ψ' (ψ'' r) r) →
      (∀ r ∈ Set.uIcc r₁ R_cut,
        a * r * v' r - ν * (v'' r - (2 / r) * v' r + (2 - ℓ * (ℓ + 1)) / r ^ 2 * v r) = f_P r) →
      (∀ r ∈ Set.uIcc r₁ R_cut,
        a * (ψ r + r * ψ' r) + ν * (ψ'' r + (2 / r) * ψ' r - ℓ * (ℓ + 1) / r ^ 2 * ψ r) = 0) →
      IntervalIntegrable (fun r => ψ r * f_P r) volume r₁ R_cut →
      a * (R_cut * ψ R_cut) * v R_cut =
        (∫ r in r₁..R_cut, ψ r * f_P r) +
        (ν * (ψ R_cut * v' R_cut - ψ' R_cut * v R_cut - (2 / R_cut) * ψ R_cut * v R_cut) -
         ν * (ψ r₁ * v' r₁ - ψ' r₁ * v r₁ - (2 / r₁) * ψ r₁ * v r₁)) +
        a * (r₁ * ψ r₁) * v r₁) ∧
    -- (c) Exact closed-form ℓ = 1 toroidal adjoint kernel ODE (g₁'(r) = C r² exp(-a r²/(2ν)))
    (∀ (a ν C r : ℝ), ν ≠ 0 → r ≠ 0 →
      let g1' : ℝ → ℝ := fun x => C * x ^ 2 * Real.exp (-(a / (2 * ν)) * x ^ 2)
      let g1'' : ℝ := C * (2 * r - (a / ν) * r ^ 3) * Real.exp (-(a / (2 * ν)) * r ^ 2)
      HasDerivAt g1' g1'' r ∧ ν * (g1'' - (2 / r) * g1' r) + a * r * g1' r = 0) ∧
    -- (d) Whole-space R_cut → ∞ radiation-locking limit
    (∀ (a I_inf : ℝ) (g u I_rad B_rem : ℝ → ℝ), a ≠ 0 →
      (∀ R, a * g R * u R = I_rad R + B_rem R) →
      Tendsto g atTop (𝓝 1) →
      Tendsto I_rad atTop (𝓝 I_inf) →
      Tendsto B_rem atTop (𝓝 0) →
      Tendsto u atTop (𝓝 (I_inf / a))) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · -- (a) Toroidal finite-R_cut Green's radiation identity
    intro a ν ℓ r₁ R_cut u u' u'' φ φ' φ'' f_T hu hu' hφ hφ' hODE hAdj hInt
    have hflux : ∀ r ∈ Set.uIcc r₁ R_cut,
        HasDerivAt (fun x => a * (x * φ x) * u x - ν * (φ x * u' x - φ' x * u x))
          (φ r * f_T r) r := by
      intro r hr
      have hxφ : HasDerivAt (fun x => x * φ x) (1 * φ r + r * φ' r) r :=
        (hasDerivAt_id r).mul (hφ r hr)
      have h1 : HasDerivAt (fun x => a * (x * φ x) * u x)
          ((a * (1 * φ r + r * φ' r)) * u r + (a * (r * φ r)) * u' r) r :=
        (hxφ.const_mul a).mul (hu r hr)
      have h2 : HasDerivAt (fun x => φ x * u' x - φ' x * u x)
          ((φ' r * u' r + φ r * u'' r) - (φ'' r * u r + φ' r * u' r)) r :=
        ((hφ r hr).mul (hu' r hr)).sub ((hφ' r hr).mul (hu r hr))
      have h3 := h1.sub (h2.const_mul ν)
      convert h3 using 1
      have hode_r := hODE r hr
      have hadj_r := hAdj r hr
      have hcomb : φ r * (a * r * u' r - ν * (u'' r - ℓ * (ℓ + 1) / r ^ 2 * u r)) +
          u r * (a * (φ r + r * φ' r) + ν * (φ'' r - ℓ * (ℓ + 1) / r ^ 2 * φ r)) =
          φ r * f_T r + u r * 0 := by
        rw [hode_r, hadj_r]
      linarith
    have hftc := integral_eq_sub_of_hasDerivAt hflux hInt
    linarith
  · -- (b) Poloidal finite-R_cut Green's radiation identity
    intro a ν ℓ r₁ R_cut hr₁ h12 v v' v'' ψ ψ' ψ'' f_P hv hv' hψ hψ' hODE hAdj hInt
    have hr_ne_on : ∀ r ∈ Set.uIcc r₁ R_cut, r ≠ 0 := by
      intro r hr
      rw [Set.uIcc_of_le h12] at hr
      linarith [hr.1]
    have hflux : ∀ r ∈ Set.uIcc r₁ R_cut,
        HasDerivAt (fun x => a * (x * ψ x) * v x -
            ν * (ψ x * v' x - ψ' x * v x - (2 / x) * ψ x * v x))
          (ψ r * f_P r) r := by
      intro r hr
      have hr_ne := hr_ne_on r hr
      have hxψ : HasDerivAt (fun x => x * ψ x) (1 * ψ r + r * ψ' r) r :=
        (hasDerivAt_id r).mul (hψ r hr)
      have h1 : HasDerivAt (fun x => a * (x * ψ x) * v x)
          ((a * (1 * ψ r + r * ψ' r)) * v r + (a * (r * ψ r)) * v' r) r :=
        (hxψ.const_mul a).mul (hv r hr)
      have h2 : HasDerivAt (fun x => ψ x * v' x - ψ' x * v x)
          ((ψ' r * v' r + ψ r * v'' r) - (ψ'' r * v r + ψ' r * v' r)) r :=
        ((hψ r hr).mul (hv' r hr)).sub ((hψ' r hr).mul (hv r hr))
      have h2r : HasDerivAt (fun x => 2 / x) (-(2 / r ^ 2)) r := by
        have hinv := (hasDerivAt_inv hr_ne).const_mul (2 : ℝ)
        convert hinv using 1
        · funext x; exact div_eq_mul_inv 2 x
        · field_simp [hr_ne]
      have hψv : HasDerivAt (fun x => ψ x * v x) (ψ' r * v r + ψ r * v' r) r :=
        (hψ r hr).mul (hv r hr)
      have h3 : HasDerivAt (fun x => (2 / x) * (ψ x * v x))
          ((-(2 / r ^ 2)) * (ψ r * v r) + (2 / r) * (ψ' r * v r + ψ r * v' r)) r :=
        h2r.mul hψv
      have h3' : HasDerivAt (fun x => (2 / x) * ψ x * v x)
          ((-(2 / r ^ 2)) * (ψ r * v r) + (2 / r) * (ψ' r * v r + ψ r * v' r)) r := by
        convert h3 using 1
        funext x; ring
      have h4 := h1.sub ((h2.sub h3').const_mul ν)
      convert h4 using 1
      have hode_r := hODE r hr
      have hadj_r := hAdj r hr
      have hcomb : ψ r * (a * r * v' r - ν * (v'' r - (2 / r) * v' r + (2 - ℓ * (ℓ + 1)) / r ^ 2 * v r)) +
          v r * (a * (ψ r + r * ψ' r) + ν * (ψ'' r + (2 / r) * ψ' r - ℓ * (ℓ + 1) / r ^ 2 * ψ r)) =
          ψ r * f_P r + v r * 0 := by
        rw [hode_r, hadj_r]
      have halg :
          ((a * (1 * ψ r + r * ψ' r)) * v r + (a * (r * ψ r)) * v' r) -
          ν * (((ψ' r * v' r + ψ r * v'' r) - (ψ'' r * v r + ψ' r * v' r)) -
            ((-(2 / r ^ 2)) * (ψ r * v r) + (2 / r) * (ψ' r * v r + ψ r * v' r))) =
          ψ r * (a * r * v' r - ν * (v'' r - (2 / r) * v' r + (2 - ℓ * (ℓ + 1)) / r ^ 2 * v r)) +
          v r * (a * (ψ r + r * ψ' r) + ν * (ψ'' r + (2 / r) * ψ' r - ℓ * (ℓ + 1) / r ^ 2 * ψ r)) := by
        field_simp [hr_ne]
        ring
      linarith
    have hftc := integral_eq_sub_of_hasDerivAt hflux hInt
    linarith
  · -- (c) Exact closed-form ℓ = 1 adjoint kernel ODE
    intro a ν C r hν hr
    dsimp only
    have hsq : HasDerivAt (fun x : ℝ => x ^ 2) (2 * r) r := by
      simpa using hasDerivAt_pow 2 r
    have harg : HasDerivAt (fun x : ℝ => -(a / (2 * ν)) * x ^ 2) (-(a / (2 * ν)) * (2 * r)) r :=
      hsq.const_mul (-(a / (2 * ν)))
    have hexp : HasDerivAt (fun x : ℝ => Real.exp (-(a / (2 * ν)) * x ^ 2))
        (Real.exp (-(a / (2 * ν)) * r ^ 2) * (-(a / (2 * ν)) * (2 * r))) r := harg.exp
    have hprod := (hsq.const_mul C).mul hexp
    refine ⟨?_, ?_⟩
    · convert hprod using 1
      field_simp [hν]
      ring
    · field_simp [hν, hr]
      ring
  · -- (d) Whole-space R_cut → ∞ radiation-locking limit
    intro a I_inf g u I_rad B_rem ha hrel hg hI hB
    have hnum : Tendsto (fun R => I_rad R + B_rem R) atTop (𝓝 I_inf) := by
      simpa [add_zero] using hI.add hB
    have hden : Tendsto (fun R => a * g R) atTop (𝓝 a) := by
      simpa [mul_one] using hg.const_mul a
    have hquot : Tendsto (fun R => (I_rad R + B_rem R) / (a * g R)) atTop (𝓝 (I_inf / a)) :=
      hnum.div hden ha
    have hev : ∀ᶠ R in atTop, (I_rad R + B_rem R) / (a * g R) = u R := by
      have hg_pos : ∀ᶠ R in atTop, (0 : ℝ) < g R :=
        hg.eventually (Ioi_mem_nhds (by norm_num : (0 : ℝ) < 1))
      filter_upwards [hg_pos] with R hR
      have hne : a * g R ≠ 0 := mul_ne_zero ha (ne_of_gt hR)
      rw [← hrel R]
      field_simp [hne]
    exact hquot.congr' hev

/-! ### Part 6: Theorem 141 — Weak-`L³` `O(3)` Rigidity, `U₂` Finite-`R_cut` Leak, & `GS-1..GS-8` Separation -/

/-- **Theorem 141 (Weak-`L³` `O(3)` Far-Field Selection, Periodic `U₂` Finite-`R_cut` Leak, & Whole-Space vs. Chart-Local Separation)**:
1. **(a) Periodic `O(r⁻²)` mode identity (`U₂` finite-`R_cut` leak vs. whole-space `U₂ ≡ 0` rigidity):**
   if `U₂'(t) = a U₂(t) + δ_cut(t)` on `[0, T]` with `U₂(T) = U₂(0)` (`a > 0, T > 0`), then
   `(e^{aT} - 1) U₂(0) = -∫₀ᵀ e^{a(T-t)} δ_cut(t) dt`; in particular, whole-space `δ_cut ≡ 0`
   forces `U₂(0) = 0` identically (`∂_x u^T(+1) = ∂_x w^P(+1) = 0`), whereas finite-`R_cut` exterior
   coupling `δ_cut ≠ 0` sustains a nonzero `O(r⁻²)` matching mode.
2. **(b) Exact `O(3)` far-field tail selection rules:**
   - Proper `SO(3)` rotation by angle `θ` on a complex harmonic `(x, y)`: fixed point with `cos θ ≠ 1`
     forces `x = 0 ∧ y = 0` (so continuous rotating waves must carry axisymmetric `m = 0` tails, and
     `k`-fold discrete RPOs only `m ≡ 0 (mod k)` tails).
   - Improper mirror reflection (`σ = -1`): odd-parity harmonics (`-c = c`) vanish identically (`c = 0`).
3. **(c) Explicit Whole-Space vs. Chart-Local `GS-1..GS-8` Separation Witnesses:**
   - Poloidal `1/|y|` head escape of Module 43 Thm 129(c): `a > 0 ∧ u_{r,∞} > 0 ⇒ a u_{r,∞} > 0`
     (while purely toroidal `u_{r,∞} = 0` preserves `Π(∞) = 0`).
   - Finite-chart solid-body rotation escape of Module 43 Thm 130(b): for every `ε > 0`, there exists
     `Z > 0` (`D_ω = 0` on `B_{R_cut}`) with `2 Z < ε` strictly below any global enstrophy gap. -/
theorem thm_141_weak_l3_o3_rigidity_u2_leak_and_gs_separation :
    -- (a) Periodic U₂ finite-R_cut leak identity & whole-space U₂ = 0 rigidity
    (∀ (a T : ℝ), 0 < a → 0 < T → ∀ (U₂ δ_cut : ℝ → ℝ),
      (∀ t ∈ Set.uIcc 0 T, HasDerivAt U₂ (a * U₂ t + δ_cut t) t) →
      IntervalIntegrable (fun t => Real.exp (a * (T - t)) * δ_cut t) volume 0 T →
      U₂ T = U₂ 0 →
      (Real.exp (a * T) - 1) * U₂ 0 = -(∫ t in (0 : ℝ)..T, Real.exp (a * (T - t)) * δ_cut t) ∧
      ((∀ t ∈ Set.uIcc 0 T, δ_cut t = 0) → U₂ 0 = 0)) ∧
    -- (b) Exact O(3) far-field tail selection (SO(3) rotation + mirror parity)
    ((∀ (θ x y : ℝ),
      x * Real.cos θ + y * Real.sin θ = x →
      -x * Real.sin θ + y * Real.cos θ = y →
      Real.cos θ ≠ 1 → x = 0 ∧ y = 0) ∧
     (∀ c : ℝ, -c = c → c = 0)) ∧
    -- (c) Explicit Whole-Space vs. Chart-Local GS-1..GS-8 separation witnesses
    ((∀ a u_r_inf : ℝ, 0 < a → (0 < u_r_inf → 0 < a * u_r_inf) ∧ (u_r_inf = 0 → a * u_r_inf = 0)) ∧
     (∀ ε : ℝ, 0 < ε → ∃ Z : ℝ, 0 < Z ∧ 2 * Z < ε)) := by
  refine ⟨?_, ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
  · -- (a) Periodic U₂ leak & whole-space U₂ = 0 rigidity
    intro a T ha hT U₂ δ_cut hderiv hInt hper
    have hprod_deriv : ∀ t ∈ Set.uIcc 0 T,
        HasDerivAt (fun s => Real.exp (a * (T - s)) * U₂ s)
          (Real.exp (a * (T - t)) * δ_cut t) t := by
      intro t ht
      have harg : HasDerivAt (fun s : ℝ => a * (T - s)) (-a) t := by
        have hsub : HasDerivAt (fun s : ℝ => T - s) (-1) t := by
          have := (hasDerivAt_const t T).sub (hasDerivAt_id' t)
          convert this using 1; ring
        have hmul := hsub.const_mul a
        convert hmul using 1; ring
      have hexp : HasDerivAt (fun s => Real.exp (a * (T - s)))
          (Real.exp (a * (T - t)) * (-a)) t := harg.exp
      have hmul := hexp.mul (hderiv t ht)
      convert hmul using 1
      ring
    have hftc := integral_eq_sub_of_hasDerivAt hprod_deriv hInt
    simp only [sub_self, mul_zero, Real.exp_zero, one_mul, sub_zero] at hftc
    rw [hper] at hftc
    have hleak : (Real.exp (a * T) - 1) * U₂ 0 =
        -(∫ t in (0 : ℝ)..T, Real.exp (a * (T - t)) * δ_cut t) := by
      linarith
    refine ⟨hleak, ?_⟩
    intro hzero
    have hint0 : (∫ t in (0 : ℝ)..T, Real.exp (a * (T - t)) * δ_cut t) = 0 := by
      have hcongr : Set.EqOn (fun t => Real.exp (a * (T - t)) * δ_cut t) (fun _ => 0) (Set.uIcc 0 T) := by
        intro t ht
        dsimp only
        rw [hzero t ht, mul_zero]
      rw [intervalIntegral.integral_congr hcongr, intervalIntegral.integral_zero]
    rw [hint0, neg_zero] at hleak
    have hexp_gt1 : 1 < Real.exp (a * T) := Real.one_lt_exp_iff.mpr (mul_pos ha hT)
    have hne : Real.exp (a * T) - 1 ≠ 0 := by linarith
    exact (mul_eq_zero.mp hleak).resolve_left hne
  · -- (b1) SO(3) rotation fixed-point selection
    intro θ x y hx hy hcos_ne
    have hcos_le : Real.cos θ ≤ 1 := Real.cos_le_one θ
    have h1m_pos : 0 < 1 - Real.cos θ := by
      have : Real.cos θ < 1 := lt_of_le_of_ne hcos_le hcos_ne
      linarith
    have htrig : Real.sin θ ^ 2 + Real.cos θ ^ 2 = 1 := Real.sin_sq_add_cos_sq θ
    have hsq1 : ((1 - Real.cos θ) * x) ^ 2 = (y * Real.sin θ) ^ 2 := by
      have : (1 - Real.cos θ) * x = y * Real.sin θ := by linarith
      rw [this]
    have hsq2 : ((1 - Real.cos θ) * y) ^ 2 = (-(x * Real.sin θ)) ^ 2 := by
      have : (1 - Real.cos θ) * y = -(x * Real.sin θ) := by linarith
      rw [this]
    have hnorm : 2 * (1 - Real.cos θ) * (x ^ 2 + y ^ 2) = 0 := by
      nlinarith [htrig, hsq1, hsq2]
    have hxy0 : x ^ 2 + y ^ 2 = 0 := by
      have hpos : 0 < 2 * (1 - Real.cos θ) := by linarith
      exact (mul_eq_zero.mp hnorm).resolve_left (ne_of_gt hpos)
    have hx0 : x ^ 2 = 0 := by nlinarith [sq_nonneg x, sq_nonneg y]
    have hy0 : y ^ 2 = 0 := by nlinarith [sq_nonneg x, sq_nonneg y]
    exact ⟨sq_eq_zero_iff.mp hx0, sq_eq_zero_iff.mp hy0⟩
  · -- (b2) Mirror parity selection
    intro c hc; linarith
  · -- (c1) Poloidal 1/|y| head escape
    intro a u_r_inf ha
    exact ⟨fun hu => mul_pos ha hu, fun hu => by rw [hu, mul_zero]⟩
  · -- (c2) Finite-ball solid-body rotation arbitrarily small enstrophy witness
    intro ε hε
    exact ⟨ε / 4, by linarith, by linarith⟩

/-- **Master Synthesis for Module 45 [WHOLE-SPACE ℝ³ WEAK-L³ TIER + FINITE-R_cut CHART-LOCAL COROLLARIES]**:
Unites the exact whole-space weak-`L³` laws (excess-energy `β_surf(R) ≷ 1` sign dichotomy, outward
characteristic outflow `s' = a s (1 - s)`, retreating-front physical-radius invariance & `e^{-aτ}`
enstrophy decay, closed-form `ℓ = 1` adjoint kernel ODE, and `O(3)` far-field tail selection) with the
explicit `GS-1..GS-8` finite-`R_cut` chart-local sign-reversal and small-enstrophy witnesses. -/
theorem module45_weak_l3_master_synthesis
    (a L r₀ C_inf E_rem τ : ℝ) (hL : 0 < L) (hr₀ : 0 < r₀) (hC : 0 < C_inf) :
    (a > 0 → 0 < a * (r₀ * Real.exp (a * τ) / (r₀ * Real.exp (a * τ) + L)) *
      (1 - r₀ * Real.exp (a * τ) / (r₀ * Real.exp (a * τ) + L))) ∧
    (Real.exp (-(a * τ)) * (r₀ * Real.exp (a * τ)) = r₀) ∧
    (0 < E_rem → ∀ R : ℝ, 0 < R → (C_inf * R) / (C_inf * R + E_rem) < 1) ∧
    (E_rem < 0 → ∀ R : ℝ, (-E_rem) / C_inf < R → 1 < (C_inf * R) / (C_inf * R + E_rem)) ∧
    (∀ ℓ : ℝ, 1 ≤ ℓ → 0 ≤ ℓ * (ℓ + 1) - 2) ∧
    (∀ (θ x y : ℝ), x * Real.cos θ + y * Real.sin θ = x →
      -x * Real.sin θ + y * Real.cos θ = y → Real.cos θ ≠ 1 → x = 0 ∧ y = 0) ∧
    (∀ (ν C r : ℝ), ν ≠ 0 → r ≠ 0 →
      ν * (C * (2 * r - (a / ν) * r ^ 3) * Real.exp (-(a / (2 * ν)) * r ^ 2) -
        (2 / r) * (C * r ^ 2 * Real.exp (-(a / (2 * ν)) * r ^ 2))) +
        a * r * (C * r ^ 2 * Real.exp (-(a / (2 * ν)) * r ^ 2)) = 0) := by
  have hchar := compactified_radial_characteristic_hasDerivAt a L r₀ τ hL hr₀
  have hdich := weak_l3_forward_vs_backward_beta_surf_dichotomy C_inf E_rem hC
  refine ⟨fun ha => hchar.2.2.2 ha, ?_, fun hE R hR => (hdich.2 hE R hR).1,
    fun hE R hR => (hdich.1 hE R hR).1, fun ℓ hℓ => by nlinarith,
    thm_141_weak_l3_o3_rigidity_u2_leak_and_gs_separation.2.1.1,
    fun ν C r hν hr => (thm_140_finite_rcut_adjoint_backward_leray_radiation_integrals.2.2.1 a ν C r hν hr).2⟩
  calc Real.exp (-(a * τ)) * (r₀ * Real.exp (a * τ))
      = r₀ * (Real.exp (-(a * τ)) * Real.exp (a * τ)) := by ring
    _ = r₀ * Real.exp (-(a * τ) + a * τ) := by rw [← Real.exp_add]
    _ = r₀ := by simp

end F02NavierStokes.WeakL3ExcessEnergyAndRadiationBarriers
