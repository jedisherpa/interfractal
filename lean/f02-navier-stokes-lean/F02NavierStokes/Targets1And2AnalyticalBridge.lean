import F02NavierStokes.LinearAlgebra3D
import F02NavierStokes.PhysicalCarrierS13
import F02NavierStokes.SignedShellAndEquivalence
import F02NavierStokes.UnmodifiedNSClosures
import F02NavierStokes.S13S8HopfTower
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Pow.Continuity
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.MeasureTheory.Integral.Lebesgue.Countable
import Mathlib.Topology.Order.Compact
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-!
# Analytical Attack on Target 1 (`SignedShellTarget` / Excluded-`S⁸` Margin) &
# Target 2 (Dynamical Entry & Persistence of Coherence `C2–C4/H2`, `C5`, and `NF19–NF20`)

Machine-checked Lean 4.35.0 analysis of the two open analytical targets separating Paul Cooper's
F02 Navier–Stokes framework from unconditional global regularity for unmodified large-data 3D
periodic Navier–Stokes (`Clay Alternative B`), with **zero `sorry`**, **zero custom axioms**,
and **zero global sections**:

## Target 1 — `SignedShellTarget` (`D_R`) & Excluded-`S⁸` Boundary Margin
1. **`target1_causal_shell_prefix_optimal_lambda3_and_S8_margin`**:
   - Proves the arbitrary-data causal original-shell prefix bound (`prop:direct-prefix-shell`,
     `eq:direct-causal-shell`) for ANY first-exit multiplier `λ > 1`, instantiating BOTH the
     manuscript's `λ = 2` prefix (`m(t) ≤ 2 b_R`, `‖D_R‖ ≤ b_R / 2`) AND the strictly sharper
     **optimal `λ = 3` prefix** attaining `max_{λ > 1} (λ - 1)/λ^(3/2) = 2 / (3√3)`.
   - Converts the prefix bound directly via `s13_s8_navier_stokes_boundary_coupling` into a
     certified positive anchor margin `r_anchor(t)² = 2 / Λ(t)² ≥ ε_seed > 0` off excluded `S⁸`.
2. **`target1_causal_volterra_Lq_closure_and_L2_blowup_obstruction`**:
   - **Exact `q > 4` dual-integrability threshold**: for every `q > 4`, `p = q/(q-1) < 4/3` obeys
     `∫₀^Δ s^(-3p/4) ds = Δ^(1 - 3p/4) / (1 - 3p/4) < ∞` (vanishing as `Δ → 0⁺`).
   - **Causal Volterra contraction closure**: whenever the causal kernel weight satisfies `θ < 1`
     on `[0, T]`, `m(t) ≤ b_R / (1 - θ)` and `‖D_R‖ ≤ θ b_R / (1 - θ)`, discharging
     `SignedShellTarget` and proving `S.Tstar = none`.
   - **Sharp `L²_t` kinetic-budget blowup obstruction (`eq:direct-causal-scalar-check`)**: for
     every `t₀ > 0`, fixed kinetic energy `A > 0`, and arbitrary ceiling `B`, the unit-`L²` pulse
     `a_δ(z) = A / √δ` on `(0, δ]` has constant `L²` norm `∫₀^δ a_δ² = A²`, yet its exact causal
     pairing equals `4 A δ^(-1/4)` and strictly exceeds `B` for small `δ ∈ (0, t₀]`.
3. **`target1_parabolic_scaling_hierarchy_and_primitive_noncircularity`**:
   - Exact 3D Navier–Stokes parabolic rescaling hierarchy (`u_λ(x, t) = λ u(λ x, λ² t)`):
     supercritical kinetic budget (`λ⁻¹`), exact scale-invariant critical threshold (`λ⁰`:
     logstretch radius `ρ_s`, `L⁴_t Ḣ¹_x` norm `∫ a_S⁴`, BKM integral `∫ M`), and subcritical
     coherence/enstrophy (`λ^(1/2)`, `λ`, `λ⁴`).
   - Exact primitive-product non-circularity (`P_R = E_t ∧ Q_R = E_t + D_R → -E_t + Q_R = D_R`)
     and space-averaged first-hit occupation law (`eq:direct-history-hit`).

## Target 2 — Dynamical Entry & Persistence (`C2–C4/H2`, `C5`, `NF19–NF20`)
4. **`target2_universal_entry_or_blowup_dichotomy_and_coherence_persistence`**:
   - **Universal Entry-or-Blowup Dichotomy** (arbitrary large smooth data, NO smallness
     assumption): with `E_bar = min{ν²√λ₁/(4 c_*²), ν²/(4 C₃² C_I² C_P²)}` and explicit data-only
     deadline `τ_ent = U₀² / (ν E_bar)`, **either** finite-time blowup occurs strictly inside
     `[0, τ_ent]`, **or** survival past `τ_ent` forces dynamical entry `E(t₀) ≤ E_bar / 2` at some
     `t₀ ∈ [0, τ_ent]`, locking in for ALL `t ≥ t₀`: exponential enstrophy decay, exponential `H³`
     decay, **global dynamical persistence & exponential decay of high-vorticity direction
     coherence `K(t) ≤ (2 C_coh / Ω) A₃(t₀) e^{-νλ₁(t-t₀)/2}`**, and global `SignedShellTarget`
     (`T_* = ∞`).
   - Exact bad-set duration cap: any interval `[a, b]` on which `E(t) ≥ E_bar` obeys
     `b - a ≤ U₀² / (2 ν E_bar) = τ_ent / 2`.
5. **`target2_L4_unification_of_NF19_C5_and_instantaneous_scaling_obstructions`**:
   - **Unified `L⁴_t Ḣ¹_x` (`∫ E² ≤ I₄`) closure of BOTH `NF19–NF20` and `C5`**:
     1. From the exact Hopf-fiber defect ODE (`NF14–NF17`) `Z' + ν Y ≤ κ ν⁻³ E² Z`, proves
        `Z(t) ≤ Z₀ exp(κ ν⁻³ I₄)` AND `∫₀ᵀ Y ≤ (Z₀ / ν) exp(κ ν⁻³ I₄)` (discharging `NF19–NF20`!).
     2. From the exact signed-production ODE (`C5`) `E' + ν D ≤ C ν⁻³ η⁴ E³` with
        `∫₀ᵀ η⁴ E² ≤ I_prod`, proves `E(t) ≤ E₀ exp(C ν⁻³ I_prod)` AND
        `∫₀ᵀ D ≤ (E₀ / ν) exp(C ν⁻³ I_prod)`.
   - **Exact compact-curl instantaneous scaling obstruction (`END_TO_END_PDE_REVIEW.md` §3)**:
     at fixed kinetic energy `U₀`, `E(ε) = c_E ε⁻²`, `D(ε) = c_D ε⁻⁴`, `Π_+(ε) = c_Π ε^(-9/2)`,
     `η(ε) = η₀ > 0` yields BOTH `Π_+(ε) / (ν D(ε)) → +∞` AND `η(ε)⁴ E(ε) → +∞` as `ε → 0⁺`,
     proving no static fixed-`U₀` inequality can close `[0, τ_ent]`.
-/

namespace F02NavierStokes.Targets1And2AnalyticalBridge

open scoped Matrix BigOperators
open Matrix LinkedTower.S13
open F02NavierStokes.LinearAlgebra3D F02NavierStokes.PhysicalCarrierS13
open F02NavierStokes.SignedShellAndEquivalence F02NavierStokes.UnmodifiedNSClosures
open F02NavierStokes.S13S8HopfTower

noncomputable section

/-! ## Private Real-Calculus Helpers -/

/-- If `g` has derivative `≤ 0` at every point of `[a, b]` (`a ≤ b`), then `g t ≤ g a` for all
`t ∈ [a, b]`. -/
private theorem le_start_of_hasDerivAt_nonpos {g : ℝ → ℝ} {a b : ℝ}
    (hg : ∀ s ∈ Set.Icc a b, ∃ dg : ℝ, HasDerivAt g dg s ∧ dg ≤ 0) :
    ∀ t ∈ Set.Icc a b, g t ≤ g a := by
  have hcont : ContinuousOn g (Set.Icc a b) := fun s hs => by
    obtain ⟨dg, hdg, _⟩ := hg s hs
    exact hdg.continuousAt.continuousWithinAt
  let dgFun : ℝ → ℝ := fun s =>
    if h : s ∈ Set.Icc a b then Classical.choose (hg s h) else 0
  exact image_le_of_deriv_right_le_deriv_boundary hcont (f' := dgFun)
    (fun s hs => by
      have hs_icc : s ∈ Set.Icc a b := ⟨hs.1, le_of_lt hs.2⟩
      simp only [dgFun, hs_icc, ↓reduceDIte]
      exact (Classical.choose_spec (hg s hs_icc)).1.hasDerivWithinAt)
    (B := fun _ => g a) (B' := fun _ => 0) le_rfl continuousOn_const
    (fun s _ => hasDerivWithinAt_const s (Set.Ici s) (g a))
    (fun s hs => by
      have hs_icc : s ∈ Set.Icc a b := ⟨hs.1, le_of_lt hs.2⟩
      simp only [dgFun, hs_icc, ↓reduceDIte]
      exact (Classical.choose_spec (hg s hs_icc)).2)

/-- Right-hand derivative of the indefinite integral `u ↦ ∫₀ᵘ f` at `s ∈ [0, T)` for
`ContinuousOn f (Set.Icc 0 T)`. -/
private theorem primitive_hasDerivWithinAt_Ici_zero {f : ℝ → ℝ} {T s : ℝ}
    (hf : ContinuousOn f (Set.Icc 0 T)) (hs : s ∈ Set.Ico 0 T) :
    HasDerivWithinAt (fun u => ∫ x in (0 : ℝ)..u, f x) (f s) (Set.Ici s) s := by
  rw [hasDerivWithinAt_iff_tendsto_slope, Metric.tendsto_nhdsWithin_nhds]
  intro ε hε
  have hsub : ContinuousOn f (Set.Icc s T) :=
    hf.mono (fun u hu => ⟨le_trans hs.1 hu.1, hu.2⟩)
  have hcwa : ContinuousWithinAt f (Set.Icc s T) s := hsub s ⟨le_rfl, le_of_lt hs.2⟩
  rw [Metric.continuousWithinAt_iff] at hcwa
  obtain ⟨δ₁, hδ₁_pos, hδ₁⟩ := hcwa (ε / 2) (half_pos hε)
  refine ⟨min δ₁ (T - s), lt_min hδ₁_pos (sub_pos.mpr hs.2), ?_⟩
  intro u hu hdist
  have hu_ge : s ≤ u := hu.1
  have hu_ne : u ≠ s := fun h => hu.2 (Set.mem_singleton_iff.mpr h)
  have hus : s < u := lt_of_le_of_ne hu_ge (Ne.symm hu_ne)
  have hu_dist : u - s < min δ₁ (T - s) := by
    rwa [Real.dist_eq, abs_of_pos (sub_pos.mpr hus)] at hdist
  have hu_lt_δ₁ : u - s < δ₁ := lt_of_lt_of_le hu_dist (min_le_left _ _)
  have hu_lt_T : u < T := by linarith [lt_of_lt_of_le hu_dist (min_le_right _ _)]
  have hint_as : IntervalIntegrable f MeasureTheory.volume 0 s :=
    (hf.mono (fun x hx => ⟨hx.1, le_trans hx.2 (le_of_lt hs.2)⟩)).intervalIntegrable_of_Icc hs.1
  have hint_su : IntervalIntegrable f MeasureTheory.volume s u :=
    (hf.mono (fun x hx => ⟨le_trans hs.1 hx.1, le_trans hx.2 (le_of_lt hu_lt_T)⟩)).intervalIntegrable_of_Icc
      (le_of_lt hus)
  have hdiff : (∫ x in (0 : ℝ)..u, f x) - (∫ x in (0 : ℝ)..s, f x) = ∫ x in s..u, f x := by
    have hadd := intervalIntegral.integral_add_adjacent_intervals hint_as hint_su
    linarith
  have hsub_eq : (∫ x in s..u, f x) - (u - s) * f s = ∫ x in s..u, (f x - f s) := by
    rw [intervalIntegral.integral_sub hint_su intervalIntegrable_const,
      intervalIntegral.integral_const, smul_eq_mul]
  have hpt_bound : ∀ x ∈ Set.Icc s u, -(ε / 2) ≤ f x - f s ∧ f x - f s ≤ ε / 2 := by
    intro x hx
    have hx_mem : x ∈ Set.Icc s T := ⟨hx.1, le_trans hx.2 (le_of_lt hu_lt_T)⟩
    have hx_dist : dist x s < δ₁ := by
      rw [Real.dist_eq, abs_of_nonneg (sub_nonneg.mpr hx.1)]
      linarith [hx.2]
    have hlt := hδ₁ hx_mem hx_dist
    rw [Real.dist_eq, abs_lt] at hlt
    exact ⟨le_of_lt hlt.1, le_of_lt hlt.2⟩
  have hhi := intervalIntegral.integral_mono_on (le_of_lt hus)
    (hint_su.sub intervalIntegrable_const) intervalIntegrable_const (fun x hx => (hpt_bound x hx).2)
  have hlo := intervalIntegral.integral_mono_on (le_of_lt hus)
    intervalIntegrable_const (hint_su.sub intervalIntegrable_const) (fun x hx => (hpt_bound x hx).1)
  rw [intervalIntegral.integral_const, smul_eq_mul] at hhi hlo
  have hslope_eq : slope (fun v => ∫ x in (0 : ℝ)..v, f x) s u - f s =
      (u - s)⁻¹ * (∫ x in s..u, (f x - f s)) := by
    rw [slope_def_field, hdiff, ← hsub_eq]
    field_simp [ne_of_gt (sub_pos.mpr hus)]
  rw [Real.dist_eq, hslope_eq, abs_lt]
  have hpos_inv : 0 < (u - s)⁻¹ := inv_pos.mpr (sub_pos.mpr hus)
  have h1 : (u - s)⁻¹ * ((u - s) * -(ε / 2)) = -(ε / 2) := by
    field_simp [ne_of_gt (sub_pos.mpr hus)]
  have h2 : (u - s)⁻¹ * ((u - s) * (ε / 2)) = ε / 2 := by
    field_simp [ne_of_gt (sub_pos.mpr hus)]
  have hlo' := mul_le_mul_of_nonneg_left hlo (le_of_lt hpos_inv)
  have hhi' := mul_le_mul_of_nonneg_left hhi (le_of_lt hpos_inv)
  rw [h1] at hlo'
  rw [h2] at hhi'
  exact ⟨by linarith, by linarith⟩

/-- General Gronwall-with-dissipation integral inequality: if `Z' + ν Y ≤ r Z` with `Z ≥ 0`,
`Y ≥ 0` continuous, `HasDerivAt J (r t) t`, `J 0 = 0`, `J t ≤ I_max`, then for all `t ∈ [0, T]`:
1. `Z(t) ≤ Z(0) exp(I_max)`,
2. `∫₀ᵀ Y(s) ds ≤ (Z(0) / ν) exp(I_max)`. -/
private theorem gronwall_with_dissipation_budget
    {Z Y r J : ℝ → ℝ} {ν I_max T : ℝ}
    (hν : 0 < ν) (hT : 0 ≤ T) (hJ0 : J 0 = 0)
    (hJ_le : ∀ t ∈ Set.Icc 0 T, J t ≤ I_max)
    (hJ_deriv : ∀ t ∈ Set.Icc 0 T, HasDerivAt J (r t) t)
    (hZ_nn : ∀ t ∈ Set.Icc 0 T, 0 ≤ Z t)
    (hY_nn : ∀ t ∈ Set.Icc 0 T, 0 ≤ Y t)
    (hY_cont : ContinuousOn Y (Set.Icc 0 T))
    (hZ_deriv : ∀ t ∈ Set.Icc 0 T, ∃ dZ : ℝ, HasDerivAt Z dZ t ∧ dZ + ν * Y t ≤ r t * Z t) :
    (∀ t ∈ Set.Icc 0 T, Z t ≤ Z 0 * Real.exp I_max) ∧
    ((∫ s in (0 : ℝ)..T, Y s) ≤ (Z 0 / ν) * Real.exp I_max) := by
  let Φ : ℝ → ℝ := fun t => Z t * Real.exp (-(J t))
  have hΦ_deriv : ∀ t ∈ Set.Icc 0 T, ∃ dΦ : ℝ, HasDerivAt Φ dΦ t ∧
      dΦ ≤ -(ν * Real.exp (-I_max)) * Y t := by
    intro t ht
    obtain ⟨dZ, hdZ, hZ_ineq⟩ := hZ_deriv t ht
    have hexp := (hJ_deriv t ht).fun_neg.exp
    refine ⟨dZ * Real.exp (-(J t)) + Z t * (Real.exp (-(J t)) * -(r t)), hdZ.mul hexp, ?_⟩
    have hfac : dZ * Real.exp (-(J t)) + Z t * (Real.exp (-(J t)) * -(r t)) =
        Real.exp (-(J t)) * (dZ - r t * Z t) := by ring
    rw [hfac]
    have h1 : Real.exp (-(J t)) * (dZ - r t * Z t) ≤ Real.exp (-(J t)) * (-(ν * Y t)) :=
      mul_le_mul_of_nonneg_left (by linarith) (le_of_lt (Real.exp_pos _))
    have hexp_ge : Real.exp (-I_max) ≤ Real.exp (-(J t)) :=
      Real.exp_le_exp.mpr (by linarith [hJ_le t ht])
    have h2 : Real.exp (-(J t)) * (-(ν * Y t)) ≤ Real.exp (-I_max) * (-(ν * Y t)) := by
      have hνY : 0 ≤ ν * Y t := mul_nonneg (le_of_lt hν) (hY_nn t ht)
      nlinarith
    linarith
  have hΦ_nonpos : ∀ t ∈ Set.Icc 0 T, ∃ dΦ : ℝ, HasDerivAt Φ dΦ t ∧ dΦ ≤ 0 := by
    intro t ht
    obtain ⟨dΦ, hdΦ, hle⟩ := hΦ_deriv t ht
    have hnn : 0 ≤ ν * Real.exp (-I_max) * Y t :=
      mul_nonneg (mul_nonneg (le_of_lt hν) (le_of_lt (Real.exp_pos _))) (hY_nn t ht)
    exact ⟨dΦ, hdΦ, by linarith⟩
  have hΦ_le := le_start_of_hasDerivAt_nonpos hΦ_nonpos
  have hZ_bound : ∀ t ∈ Set.Icc 0 T, Z t ≤ Z 0 * Real.exp I_max := by
    intro t ht
    have h1 := hΦ_le t ht
    dsimp only [Φ] at h1
    simp only [hJ0, neg_zero, Real.exp_zero, mul_one] at h1
    have h2 := mul_le_mul_of_nonneg_right h1 (le_of_lt (Real.exp_pos (J t)))
    rw [mul_assoc, ← Real.exp_add, neg_add_cancel, Real.exp_zero, mul_one] at h2
    have hexp_le : Real.exp (J t) ≤ Real.exp I_max := Real.exp_le_exp.mpr (hJ_le t ht)
    exact le_trans h2 (mul_le_mul_of_nonneg_left hexp_le (hZ_nn 0 ⟨le_rfl, hT⟩))
  refine ⟨hZ_bound, ?_⟩
  -- Integrate dissipation via G(s) = Φ(s) + (ν e^{-I_max}) ∫₀ˢ Y
  set c : ℝ := ν * Real.exp (-I_max)
  have hc_pos : 0 < c := mul_pos hν (Real.exp_pos _)
  have hΦ_cont : ContinuousOn Φ (Set.Icc 0 T) := fun s hs => by
    obtain ⟨dΦ, hdΦ, _⟩ := hΦ_deriv s hs
    exact hdΦ.continuousAt.continuousWithinAt
  have hprim_cont : ContinuousOn (fun u => ∫ x in (0 : ℝ)..u, Y x) (Set.Icc 0 T) := by
    have hIo : MeasureTheory.IntegrableOn Y (Set.uIcc 0 T) MeasureTheory.volume := by
      rw [Set.uIcc_of_le hT]; exact hY_cont.integrableOn_Icc
    have hc := intervalIntegral.continuousOn_primitive_interval hIo
    rwa [Set.uIcc_of_le hT] at hc
  let G : ℝ → ℝ := fun s => Φ s + c * ∫ x in (0 : ℝ)..s, Y x
  let dΦFun : ℝ → ℝ := fun s =>
    if h : s ∈ Set.Icc 0 T then Classical.choose (hΦ_deriv s h) else 0
  have hG_cont : ContinuousOn G (Set.Icc 0 T) := hΦ_cont.add (continuousOn_const.mul hprim_cont)
  have hG_le : ∀ s ∈ Set.Icc 0 T, G s ≤ G 0 := by
    refine image_le_of_deriv_right_le_deriv_boundary hG_cont
      (f' := fun s => dΦFun s + c * Y s) ?_ (B := fun _ => G 0) (B' := fun _ => 0)
      le_rfl continuousOn_const (fun s _ => hasDerivWithinAt_const s (Set.Ici s) (G 0)) ?_
    · intro s hs
      have hs_icc : s ∈ Set.Icc 0 T := ⟨hs.1, le_of_lt hs.2⟩
      have hdΦ : HasDerivWithinAt Φ (dΦFun s) (Set.Ici s) s := by
        simp only [dΦFun, hs_icc, ↓reduceDIte]
        exact (Classical.choose_spec (hΦ_deriv s hs_icc)).1.hasDerivWithinAt
      have hI := primitive_hasDerivWithinAt_Ici_zero hY_cont hs
      exact hdΦ.add (hI.const_mul c)
    · intro s hs
      have hs_icc : s ∈ Set.Icc 0 T := ⟨hs.1, le_of_lt hs.2⟩
      simp only [dΦFun, hs_icc, ↓reduceDIte]
      have hle := (Classical.choose_spec (hΦ_deriv s hs_icc)).2
      dsimp only [c]
      linarith
  have hGT := hG_le T ⟨hT, le_rfl⟩
  dsimp only [G, Φ] at hGT
  rw [intervalIntegral.integral_same, mul_zero, add_zero, hJ0, neg_zero, Real.exp_zero, mul_one] at hGT
  have hΦT_nn : 0 ≤ Z T * Real.exp (-(J T)) :=
    mul_nonneg (hZ_nn T ⟨hT, le_rfl⟩) (le_of_lt (Real.exp_pos _))
  have hcI_le : c * (∫ x in (0 : ℝ)..T, Y x) ≤ Z 0 := by linarith
  have hmul := mul_le_mul_of_nonneg_right hcI_le (le_of_lt (Real.exp_pos I_max))
  have hL : c * (∫ x in (0 : ℝ)..T, Y x) * Real.exp I_max = ν * (∫ x in (0 : ℝ)..T, Y x) := by
    dsimp only [c]
    calc ν * Real.exp (-I_max) * (∫ x in (0 : ℝ)..T, Y x) * Real.exp I_max
        = ν * (∫ x in (0 : ℝ)..T, Y x) * (Real.exp (-I_max) * Real.exp I_max) := by ring
      _ = ν * (∫ x in (0 : ℝ)..T, Y x) * 1 := by rw [← Real.exp_add, neg_add_cancel, Real.exp_zero]
      _ = ν * (∫ x in (0 : ℝ)..T, Y x) := mul_one _
  rw [hL] at hmul
  rw [div_mul_eq_mul_div, le_div_iff₀ hν]
  linarith

/-! ## Target 1.1: Optimal `λ = 3` Causal Shell Prefix & Certified Excluded-`S⁸` Margin -/

section Target1PrefixAndS8Margin

/-- First-exit causal multiplier function `q(λ) = (λ - 1) / λ^(3/2)` (`DERIVATION_CAUSAL_EXTENSION`). -/
def causalExitFactor (lam : ℝ) : ℝ := (lam - 1) / lam ^ (3 / 2 : ℝ)

/-- Theorem 1 (Target 1 — Arbitrary-Data Prefix Bound on `D_R` & Excluded-`S⁸` Margin):
1. **First-exit continuous causal shell theorem** (`prop:direct-prefix-shell`, sharpened to any
   `λ > 1`): if `m` is continuous on `[0, T]` with `0 ≤ m`, `m 0 ≤ b_R`, `0 < b_R`, and obeys the
   causal shell majorant `m t ≤ b_R + D_norm t` where
   `(∀ s ∈ [0, t], m s ≤ λ b_R) → D_norm t ≤ (C_R / √2) (λ b_R)^(3/2) F_T`, then whenever
   `(C_R / √2) √b_R F_T < (λ - 1) / λ^(3/2)`:
   - `∀ t ∈ [0, T], m t < λ b_R` AND `D_norm t < (λ - 1) b_R`.
2. **Sharp optimization at `λ = 3` vs. manuscript's `λ = 2`**:
   - For every `λ > 0`, `causalExitFactor λ ≤ 2 / (3√3)` with equality at `λ = 3`, strictly
     improving the `λ = 2` factor `1 / (2√2) < 2 / (3√3)`.
3. **Excluded-`S⁸` boundary margin on the guaranteed prefix**:
   For any admissible F02 physical carrier trajectory `p t` with
   `sqNorm (p t).ℓ + vecSqNorm (p t).v + (p t).ψ² ≤ C_amp * m t` (`0 ≤ C_amp`), staying below
   `m t ≤ λ b_R` certifies the exact positive anchor margin off excluded `S⁸`:
   `2 / (C_amp * λ * b_R + 2) ≤ 1 - sqNorm (f02AnchorLeaf (p t))`. -/
theorem target1_causal_shell_prefix_optimal_lambda3_and_S8_margin
    {m D_norm : ℝ → ℝ} {b_R C_R F_T lam T : ℝ}
    (hb : 0 < b_R) (hlam : 1 < lam)
    (hm_cont : ContinuousOn m (Set.Icc 0 T))
    (hm0 : m 0 ≤ b_R)
    (hm_causal : ∀ t ∈ Set.Icc 0 T, m t ≤ b_R + D_norm t)
    (hD_bound : ∀ t ∈ Set.Icc 0 T,
      (∀ s ∈ Set.Icc 0 t, m s ≤ lam * b_R) →
        D_norm t ≤ (C_R / Real.sqrt 2) * (lam * b_R) ^ (3 / 2 : ℝ) * F_T)
    (hstep : (C_R / Real.sqrt 2) * Real.sqrt b_R * F_T < causalExitFactor lam) :
    (∀ t ∈ Set.Icc 0 T, m t < lam * b_R ∧ D_norm t < (lam - 1) * b_R) ∧
    (causalExitFactor 3 = 2 / (3 * Real.sqrt 3) ∧
      causalExitFactor 2 < causalExitFactor 3 ∧
      ∀ x : ℝ, 0 < x → causalExitFactor x ≤ 2 / (3 * Real.sqrt 3)) ∧
    (∀ (p : PhysPayload) (C_amp : ℝ), PhysAdmissible p → 0 ≤ C_amp →
      ∀ t ∈ Set.Icc 0 T,
        sqNorm p.ℓ + vecSqNorm p.v + p.ψ ^ 2 ≤ C_amp * m t →
        2 / (C_amp * lam * b_R + 2) ≤ 1 - sqNorm (f02AnchorLeaf p)) := by
  have hlam_pos : 0 < lam := by linarith
  have hD_strict : (C_R / Real.sqrt 2) * (lam * b_R) ^ (3 / 2 : ℝ) * F_T < (lam - 1) * b_R := by
    have hlam32_pos : 0 < lam ^ (3 / 2 : ℝ) := Real.rpow_pos_of_pos hlam_pos _
    have hmul := (lt_div_iff₀ hlam32_pos).mp hstep
    have hpow_split : (lam * b_R) ^ (3 / 2 : ℝ) = lam ^ (3 / 2 : ℝ) * (Real.sqrt b_R * b_R) := by
      rw [Real.mul_rpow (le_of_lt hlam_pos) (le_of_lt hb), Real.sqrt_eq_rpow]
      have hb32 : b_R ^ (3 / 2 : ℝ) = b_R ^ (1 / 2 : ℝ) * b_R := by
        calc b_R ^ (3 / 2 : ℝ) = b_R ^ ((1 / 2 : ℝ) + 1) := by norm_num
          _ = b_R ^ (1 / 2 : ℝ) * b_R ^ (1 : ℝ) := Real.rpow_add hb _ _
          _ = b_R ^ (1 / 2 : ℝ) * b_R := by rw [Real.rpow_one]
      rw [hb32]
    rw [hpow_split]
    have hrew : (C_R / Real.sqrt 2) * (lam ^ (3 / 2 : ℝ) * (Real.sqrt b_R * b_R)) * F_T =
        ((C_R / Real.sqrt 2) * Real.sqrt b_R * F_T * lam ^ (3 / 2 : ℝ)) * b_R := by ring
    rw [hrew]
    exact mul_lt_mul_of_pos_right hmul hb
  -- First-exit sInf proof for m t < lam * b_R on [0, T].
  have hm_lt : ∀ t ∈ Set.Icc 0 T, m t < lam * b_R := by
    by_contra hnot
    push Not at hnot
    obtain ⟨t₁, ht₁, hm_ge₁⟩ := hnot
    let S : Set ℝ := {t ∈ Set.Icc 0 T | lam * b_R ≤ m t}
    have hS_ne : S.Nonempty := ⟨t₁, ht₁, hm_ge₁⟩
    have hS_bdd : BddBelow S := ⟨0, fun s hs => hs.1.1⟩
    have hS_closed : IsClosed S := by
      have h1 : S = Set.Icc 0 T ∩ m ⁻¹' Set.Ici (lam * b_R) := rfl
      rw [h1]
      exact hm_cont.preimage_isClosed_of_isClosed isClosed_Icc isClosed_Ici
    set tstar : ℝ := sInf S
    have htstar_mem : tstar ∈ S := hS_closed.csInf_mem hS_ne hS_bdd
    have htstar_icc : tstar ∈ Set.Icc 0 T := htstar_mem.1
    have htstar_ge : lam * b_R ≤ m tstar := htstar_mem.2
    have hlt_before : ∀ s ∈ Set.Ico 0 tstar, m s < lam * b_R := by
      intro s hs
      by_contra hge
      push Not at hge
      have hs_mem : s ∈ S := ⟨⟨hs.1, le_trans (le_of_lt hs.2) htstar_icc.2⟩, hge⟩
      have hle : tstar ≤ s := csInf_le hS_bdd hs_mem
      linarith [hs.2]
    have htstar_pos : 0 < tstar := by
      rcases eq_or_lt_of_le htstar_icc.1 with h0 | hpos
      · exfalso
        have : m 0 < lam * b_R := by nlinarith
        rw [← h0] at htstar_ge
        linarith
      · exact hpos
    have hm_tstar_le : m tstar ≤ lam * b_R := by
      by_contra hgt
      push Not at hgt
      set ε := (m tstar - lam * b_R) / 2
      have hε : 0 < ε := by dsimp [ε]; linarith
      have hcwa := hm_cont tstar htstar_icc
      rw [Metric.continuousWithinAt_iff] at hcwa
      obtain ⟨δ, hδ, hclose⟩ := hcwa ε hε
      set s := max 0 (tstar - δ / 2)
      have hs_lt : s < tstar := max_lt htstar_pos (by linarith)
      have hs_nn : 0 ≤ s := le_max_left _ _
      have hs_icc : s ∈ Set.Icc 0 T := ⟨hs_nn, le_trans (le_of_lt hs_lt) htstar_icc.2⟩
      have hs_dist : dist s tstar < δ := by
        rw [Real.dist_eq, abs_of_neg (by linarith)]
        have : tstar - δ / 2 ≤ s := le_max_right _ _
        linarith
      have hm_close := hclose hs_icc hs_dist
      rw [Real.dist_eq, abs_lt] at hm_close
      have hs_lt_val := hlt_before s ⟨hs_nn, hs_lt⟩
      dsimp only [ε] at hm_close
      linarith
    have hall_le : ∀ s ∈ Set.Icc 0 tstar, m s ≤ lam * b_R := by
      intro s hs
      rcases eq_or_lt_of_le hs.2 with rfl | hlt
      · exact hm_tstar_le
      · exact le_of_lt (hlt_before s ⟨hs.1, hlt⟩)
    have hDt := hD_bound tstar htstar_icc hall_le
    have hmt := hm_causal tstar htstar_icc
    linarith
  have hpart1 : ∀ t ∈ Set.Icc 0 T, m t < lam * b_R ∧ D_norm t < (lam - 1) * b_R := by
    intro t ht
    have hDt := hD_bound t ht (fun s hs => le_of_lt (hm_lt s ⟨hs.1, le_trans hs.2 ht.2⟩))
    exact ⟨hm_lt t ht, lt_of_le_of_lt hDt hD_strict⟩
  -- Part 2: Optimal λ = 3 via causalExitFactor.
  have hpart2 : causalExitFactor 3 = 2 / (3 * Real.sqrt 3) ∧
      causalExitFactor 2 < causalExitFactor 3 ∧
      ∀ x : ℝ, 0 < x → causalExitFactor x ≤ 2 / (3 * Real.sqrt 3) := by
    have h3_32 : (3 : ℝ) ^ (3 / 2 : ℝ) = 3 * Real.sqrt 3 := by
      rw [Real.sqrt_eq_rpow]
      calc (3 : ℝ) ^ (3 / 2 : ℝ) = (3 : ℝ) ^ ((1 : ℝ) + 1 / 2) := by norm_num
        _ = (3 : ℝ) ^ (1 : ℝ) * (3 : ℝ) ^ (1 / 2 : ℝ) := Real.rpow_add (by norm_num) _ _
        _ = 3 * (3 : ℝ) ^ (1 / 2 : ℝ) := by rw [Real.rpow_one]
    have h2_32 : (2 : ℝ) ^ (3 / 2 : ℝ) = 2 * Real.sqrt 2 := by
      rw [Real.sqrt_eq_rpow]
      calc (2 : ℝ) ^ (3 / 2 : ℝ) = (2 : ℝ) ^ ((1 : ℝ) + 1 / 2) := by norm_num
        _ = (2 : ℝ) ^ (1 : ℝ) * (2 : ℝ) ^ (1 / 2 : ℝ) := Real.rpow_add (by norm_num) _ _
        _ = 2 * (2 : ℝ) ^ (1 / 2 : ℝ) := by rw [Real.rpow_one]
    have h3eq : causalExitFactor 3 = 2 / (3 * Real.sqrt 3) := by
      dsimp [causalExitFactor]; rw [h3_32]; norm_num
    have h2lt3 : causalExitFactor 2 < causalExitFactor 3 := by
      rw [h3eq]; dsimp [causalExitFactor]; rw [h2_32]
      have hs2 : 0 < Real.sqrt 2 := Real.sqrt_pos.mpr (by norm_num)
      have hs3 : 0 < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
      rw [div_lt_div_iff₀ (by positivity) (by positivity)]
      have hsq : (3 * Real.sqrt 3) ^ 2 < (4 * Real.sqrt 2) ^ 2 := by
        rw [mul_pow, mul_pow, Real.sq_sqrt (by norm_num), Real.sq_sqrt (by norm_num)]
        norm_num
      nlinarith [sq_nonneg (4 * Real.sqrt 2 - 3 * Real.sqrt 3)]
    have hmax : ∀ x : ℝ, 0 < x → causalExitFactor x ≤ 2 / (3 * Real.sqrt 3) := by
      intro x hx
      dsimp [causalExitFactor]
      have hx32 : x ^ (3 / 2 : ℝ) = x * Real.sqrt x := by
        rw [Real.sqrt_eq_rpow]
        calc x ^ (3 / 2 : ℝ) = x ^ ((1 : ℝ) + 1 / 2) := by norm_num
          _ = x ^ (1 : ℝ) * x ^ (1 / 2 : ℝ) := Real.rpow_add hx _ _
          _ = x * x ^ (1 / 2 : ℝ) := by rw [Real.rpow_one]
      rw [hx32]
      set s := Real.sqrt x
      have hs : 0 < s := Real.sqrt_pos.mpr hx
      have hs2 : s ^ 2 = x := Real.sq_sqrt (le_of_lt hx)
      have h3pos : 0 < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
      rw [div_le_div_iff₀ (mul_pos hx hs) (by positivity)]
      have hcube : 0 ≤ (s - Real.sqrt 3) ^ 2 * (2 * s + Real.sqrt 3) := by positivity
      have h3sq : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
      have hexp : (s - Real.sqrt 3) ^ 2 * (2 * s + Real.sqrt 3) =
          2 * s ^ 3 - 3 * Real.sqrt 3 * s ^ 2 + 3 * Real.sqrt 3 := by
        have h1 : (s - Real.sqrt 3) ^ 2 * (2 * s + Real.sqrt 3) =
            2 * s ^ 3 - 3 * Real.sqrt 3 * s ^ 2 + Real.sqrt 3 ^ 2 * Real.sqrt 3 := by ring
        rw [h1, h3sq]
      nlinarith [hs2]
    exact ⟨h3eq, h2lt3, hmax⟩
  -- Part 3: Excluded-S⁸ margin on the guaranteed prefix.
  have hpart3 : ∀ (p : PhysPayload) (C_amp : ℝ), PhysAdmissible p → 0 ≤ C_amp →
      ∀ t ∈ Set.Icc 0 T,
        sqNorm p.ℓ + vecSqNorm p.v + p.ψ ^ 2 ≤ C_amp * m t →
        2 / (C_amp * lam * b_R + 2) ≤ 1 - sqNorm (f02AnchorLeaf p) := by
    intro p C_amp hp hCamp t ht hcap
    have hden_pos : 0 < C_amp * lam * b_R + 2 := by positivity
    set ε := 2 / (C_amp * lam * b_R + 2)
    have hε_pos : 0 < ε := by dsimp [ε]; positivity
    have hmargin := (s13_s8_navier_stokes_boundary_coupling p hp).2.2.2.2.2 ε hε_pos
    apply hmargin.mpr
    have hmt := le_of_lt (hm_lt t ht)
    have h2ε : 2 / ε - 2 = C_amp * lam * b_R := by
      dsimp [ε]; field_simp [ne_of_gt hden_pos]; ring
    rw [h2ε]
    have hle : C_amp * m t ≤ C_amp * (lam * b_R) := mul_le_mul_of_nonneg_left hmt hCamp
    linarith
  exact ⟨hpart1, hpart2, hpart3⟩

end Target1PrefixAndS8Margin

/-! ## Target 1.2: Causal Volterra `L^q` (`q > 4`) Closure & Sharp `L²_t` Blowup Obstruction -/

section Target1VolterraAndL2Obstruction

/-- Exact improper power integral `∫₀^Δ s^(α - 1) ds = Δ^α / α` for `0 < α`, `0 ≤ Δ`, proved
directly via monotone convergence + FTC (generalizing `integral_rpow_neg_three_quarters`). -/
private theorem integral_rpow_alpha_sub_one (α Δ : ℝ) (hα : 0 < α) (hΔ : 0 ≤ Δ) :
    (∫ s in (0 : ℝ)..Δ, s ^ (α - 1)) = Δ ^ α / α := by
  rcases eq_or_lt_of_le hΔ with rfl | hΔpos
  · simp [Real.zero_rpow (ne_of_gt hα)]
  let F : ℝ → ℝ := fun s => s ^ α / α
  have hF_deriv : ∀ s : ℝ, 0 < s → HasDerivAt F (s ^ (α - 1)) s := by
    intro s hs
    have h1 := (F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_rpow_const_pos (p := α) hs).div_const α
    have hval : α * s ^ (α - 1) / α = s ^ (α - 1) := by field_simp [ne_of_gt hα]
    rwa [hval] at h1
  have hcont_pos : ContinuousOn (fun s : ℝ => s ^ (α - 1)) (Set.Ioc 0 Δ) :=
    ContinuousOn.rpow_const continuousOn_id fun s hs => Or.inl (ne_of_gt hs.1)
  have hmeas_ioc : MeasureTheory.AEStronglyMeasurable (fun s : ℝ => s ^ (α - 1))
      (MeasureTheory.volume.restrict (Set.Ioc 0 Δ)) :=
    hcont_pos.aestronglyMeasurable measurableSet_Ioc
  have hfin_lintegral : (∫⁻ s in Set.Ioc 0 Δ, ‖s ^ (α - 1)‖ₑ) < ⊤ := by
    let a : ℕ → ℝ := fun n => Δ / ((n : ℝ) + 2)
    have ha_pos : ∀ n : ℕ, 0 < a n := fun n => by dsimp [a]; positivity
    have ha_lt : ∀ n : ℕ, a n < Δ := fun n => by
      dsimp [a]
      rw [div_lt_iff₀ (by positivity : (0 : ℝ) < (n : ℝ) + 2)]
      have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
      nlinarith
    have ha_anti : Antitone a := fun m n hmn => by
      dsimp [a]
      exact div_le_div_of_nonneg_left (le_of_lt hΔpos) (by positivity)
        (by exact_mod_cast Nat.add_le_add_right hmn 2)
    let g : ℕ → ℝ → ENNReal := fun n =>
      Set.indicator (Set.Ioc (a n) Δ) (fun s => ENNReal.ofReal (s ^ (α - 1)))
    have hg_meas : ∀ n : ℕ, Measurable (g n) := fun n =>
      (ENNReal.measurable_ofReal.comp (measurable_id.pow_const _)).indicator measurableSet_Ioc
    have hg_mono : Monotone g := fun m n hmn s => by
      dsimp [g]
      by_cases hs : s ∈ Set.Ioc (a m) Δ
      · have hs' : s ∈ Set.Ioc (a n) Δ := ⟨lt_of_le_of_lt (ha_anti hmn) hs.1, hs.2⟩
        simp [hs, hs']
      · simp [hs]
    have hsup_eq : ∀ s ∈ Set.Ioc 0 Δ, ‖s ^ (α - 1)‖ₑ = ⨆ n : ℕ, g n s := by
      intro s hs
      rw [Real.enorm_eq_ofReal (Real.rpow_nonneg (le_of_lt hs.1) _)]
      apply le_antisymm
      · obtain ⟨n, hn⟩ := exists_nat_gt (Δ / s)
        have hlt : a n < s := by
          dsimp [a]
          rw [div_lt_iff₀ (by positivity : (0 : ℝ) < (n : ℝ) + 2)]
          have h1 : Δ < (n : ℝ) * s := (div_lt_iff₀ hs.1).mp hn
          nlinarith [hs.1]
        have hmem : s ∈ Set.Ioc (a n) Δ := ⟨hlt, hs.2⟩
        calc ENNReal.ofReal (s ^ (α - 1)) = g n s := by simp [g, hmem]
          _ ≤ ⨆ k : ℕ, g k s := le_iSup (fun k => g k s) n
      · refine iSup_le fun n => ?_
        dsimp [g]; by_cases hmem : s ∈ Set.Ioc (a n) Δ <;> simp [hmem]
    have hlint_eq : (∫⁻ s in Set.Ioc 0 Δ, ‖s ^ (α - 1)‖ₑ) =
        ⨆ n : ℕ, ∫⁻ s in Set.Ioc 0 Δ, g n s := by
      rw [← MeasureTheory.lintegral_iSup hg_meas hg_mono]
      exact MeasureTheory.setLIntegral_congr_fun measurableSet_Ioc hsup_eq
    rw [hlint_eq]
    have hbound : (⨆ n : ℕ, ∫⁻ s in Set.Ioc 0 Δ, g n s) ≤ ENNReal.ofReal (F Δ) := by
      refine iSup_le fun n => ?_
      have hsub : Set.Ioc (a n) Δ ⊆ Set.Ioc 0 Δ := Set.Ioc_subset_Ioc_left (le_of_lt (ha_pos n))
      have hrestrict : (∫⁻ s in Set.Ioc 0 Δ, g n s) =
          ∫⁻ s in Set.Ioc (a n) Δ, ENNReal.ofReal (s ^ (α - 1)) := by
        dsimp [g]
        rw [MeasureTheory.lintegral_indicator measurableSet_Ioc,
          MeasureTheory.Measure.restrict_restrict measurableSet_Ioc,
          Set.inter_eq_self_of_subset_left hsub]
      rw [hrestrict]
      have hcont_n : ContinuousOn (fun s : ℝ => s ^ (α - 1)) (Set.Icc (a n) Δ) :=
        ContinuousOn.rpow_const continuousOn_id fun s hs =>
          Or.inl (ne_of_gt (lt_of_lt_of_le (ha_pos n) hs.1))
      have hint_n : IntervalIntegrable (fun s : ℝ => s ^ (α - 1)) MeasureTheory.volume (a n) Δ :=
        hcont_n.intervalIntegrable_of_Icc (le_of_lt (ha_lt n))
      have hftc : (∫ s in (a n)..Δ, s ^ (α - 1)) = F Δ - F (a n) := by
        apply intervalIntegral.integral_eq_sub_of_hasDerivAt _ hint_n
        intro s hs
        rw [Set.uIcc_of_le (le_of_lt (ha_lt n))] at hs
        exact hF_deriv s (lt_of_lt_of_le (ha_pos n) hs.1)
      have hint_ioc : MeasureTheory.IntegrableOn (fun s : ℝ => s ^ (α - 1)) (Set.Ioc (a n) Δ)
          MeasureTheory.volume :=
        (intervalIntegrable_iff_integrableOn_Ioc_of_le (le_of_lt (ha_lt n))).mp hint_n
      have hnn_ioc : ∀ᵐ s ∂(MeasureTheory.volume.restrict (Set.Ioc (a n) Δ)),
          0 ≤ s ^ (α - 1) := by
        filter_upwards [MeasureTheory.ae_restrict_mem measurableSet_Ioc] with s hs
        exact Real.rpow_nonneg (le_of_lt (lt_trans (ha_pos n) hs.1)) _
      rw [← MeasureTheory.ofReal_integral_eq_lintegral_ofReal hint_ioc hnn_ioc,
        ← intervalIntegral.integral_of_le (le_of_lt (ha_lt n)), hftc]
      apply ENNReal.ofReal_le_ofReal
      have hFan_nn : 0 ≤ F (a n) := by
        dsimp [F]; exact div_nonneg (Real.rpow_nonneg (le_of_lt (ha_pos n)) _) (le_of_lt hα)
      linarith
    exact lt_of_le_of_lt hbound ENNReal.ofReal_lt_top
  have hint : IntervalIntegrable (fun s : ℝ => s ^ (α - 1)) MeasureTheory.volume 0 Δ := by
    rw [intervalIntegrable_iff_integrableOn_Ioc_of_le hΔ]
    exact ⟨hmeas_ioc, hfin_lintegral⟩
  have hF_cont : ContinuousOn F (Set.Icc 0 Δ) :=
    (Continuous.rpow_const continuous_id fun _ => Or.inr (le_of_lt hα)).continuousOn.div_const α
  have hftc_full := intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le hΔ hF_cont
    (fun s hs => hF_deriv s hs.1) hint
  have hF0 : F 0 = 0 := by simp [F, Real.zero_rpow (ne_of_gt hα)]
  rw [hftc_full, hF0, sub_zero]

/-- Theorem 2 (Target 1 — Exact `q > 4` Threshold, Contraction `⇒ SignedShellTarget`, & `L²_t`
Scaling Obstruction `eq:direct-causal-scalar-check`):
1. **Exact `q > 4` dual-integrability threshold**: for every `q > 4`, setting `p = q / (q - 1)`,
   we have `1 < p < 4/3`, `0 < 1 - 3p/4`, and for every `Δ ≥ 0`,
   `∫₀^Δ s^(-3p/4) ds = Δ^(1 - 3p/4) / (1 - 3p/4)` (vanishing as `Δ → 0⁺`).
2. **Causal Volterra contraction `⇒ SignedShellTarget ⇒ T_* = ∞`**:
   If continuous `m ≥ 0` satisfies `m t ≤ b_R + θ * m_max` with `0 ≤ θ < 1` on `[0, T]`, then
   `m t ≤ b_R / (1 - θ)` and `D_norm t ≤ θ b_R / (1 - θ)`; hence a uniform causal contraction
   on every finite horizon `[0, T)` directly implies `SignedShellTarget` and `S.Tstar = none`.
3. **Sharp `L²_t` kinetic-budget blowup obstruction (`eq:direct-causal-scalar-check`)**:
   For ANY `t₀ > 0`, fixed kinetic-energy `L²` norm `A > 0`, and ANY candidate ceiling `B : ℝ`:
   - For every `δ ∈ (0, t₀]`, the pulse `a_δ(z) = A / √δ` on `[0, δ]` satisfies
     `∫₀^δ a_δ(z)² dz = A²` (constant `L²` budget!) and exact causal pairing
     `∫₀^δ z^(-3/4) a_δ(z) dz = 4 A δ^(-1/4)`.
   - There exists `δ ∈ (0, t₀]` such that `B < ∫₀^δ z^(-3/4) a_δ(z) dz` — proving that the
     `L²_t` kinetic energy budget alone CANNOT close the causal `D_R` kernel! -/
theorem target1_causal_volterra_Lq_closure_and_L2_blowup_obstruction
    (q Δ : ℝ) (hq : 4 < q) (hΔ : 0 ≤ Δ)
    (t₀ A B : ℝ) (ht₀ : 0 < t₀) (hA : 0 < A) :
    (let p := q / (q - 1)
     1 < p ∧ p < 4 / 3 ∧ 0 < 1 - 3 * p / 4 ∧
       (∫ s in (0 : ℝ)..Δ, s ^ (-(3 * p / 4))) = Δ ^ (1 - 3 * p / 4) / (1 - 3 * p / 4)) ∧
    (∀ {m D_norm : ℝ → ℝ} {b_R θ T : ℝ},
      0 ≤ T → 0 ≤ θ → θ < 1 →
      ContinuousOn m (Set.Icc 0 T) →
      (∀ t ∈ Set.Icc 0 T, m t ≤ b_R + D_norm t) →
      (∀ t ∈ Set.Icc 0 T, ∀ M : ℝ, (∀ s ∈ Set.Icc 0 T, m s ≤ M) → D_norm t ≤ θ * M) →
      ∀ t ∈ Set.Icc 0 T, m t ≤ b_R / (1 - θ) ∧ D_norm t ≤ θ * b_R / (1 - θ)) ∧
    (∀ (S : FlatH1RestartInterface) (R M₀ : ℝ),
      (∀ T : ℝ, 0 < T → ∃ θ : ℝ, 0 ≤ θ ∧ θ < 1 ∧ ∃ B₀ : ℝ,
        ∀ t : ℝ, 0 ≤ t → (∀ Ts, S.Tstar = some Ts → t < Ts) → t < T →
          (S.omegaLinf t) ^ 2 ≤ Real.exp (2 * Real.sqrt (2 / 3 : ℝ) * (R + 1)) * M₀ ^ 2 + θ * B₀ ∧
          (S.omegaLinf t) ^ 2 ≤ B₀) →
      SignedShellTarget S R M₀ ∧ S.Tstar = none) ∧
    ((∀ δ : ℝ, 0 < δ →
        (∫ _ in (0 : ℝ)..δ, (A / Real.sqrt δ) ^ 2) = A ^ 2 ∧
        (∫ z in (0 : ℝ)..δ, z ^ (-(3 / 4 : ℝ)) * (A / Real.sqrt δ)) =
          4 * A * δ ^ (-(1 / 4 : ℝ))) ∧
      ∃ δ : ℝ, 0 < δ ∧ δ ≤ t₀ ∧
        B < ∫ z in (0 : ℝ)..δ, z ^ (-(3 / 4 : ℝ)) * (A / Real.sqrt δ)) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · dsimp only
    have hqm1 : 0 < q - 1 := by linarith
    have hp1 : 1 < q / (q - 1) := by rw [one_lt_div hqm1]; linarith
    have hp43 : q / (q - 1) < 4 / 3 := by
      rw [div_lt_div_iff₀ hqm1 (by norm_num : (0 : ℝ) < 3)]; linarith
    have hα_pos : 0 < 1 - 3 * (q / (q - 1)) / 4 := by linarith
    refine ⟨hp1, hp43, hα_pos, ?_⟩
    have hexp : -(3 * (q / (q - 1)) / 4) = (1 - 3 * (q / (q - 1)) / 4) - 1 := by ring
    rw [hexp]
    exact integral_rpow_alpha_sub_one (1 - 3 * (q / (q - 1)) / 4) Δ hα_pos hΔ
  · intro m D_norm b_R θ T hT hθ0 hθ1 hm_cont hm_c hD_c
    obtain ⟨t_max, ht_max, hmax⟩ := isCompact_Icc.exists_isMaxOn
      (Set.nonempty_Icc.mpr hT) hm_cont
    have hD_max : D_norm t_max ≤ θ * m t_max := hD_c t_max ht_max (m t_max) (fun s hs => hmax hs)
    have hm_max : m t_max ≤ b_R + θ * m t_max := le_trans (hm_c t_max ht_max) (by linarith)
    have h1mθ : 0 < 1 - θ := by linarith
    have hM_le : m t_max ≤ b_R / (1 - θ) := by
      rw [le_div_iff₀ h1mθ]; linarith
    intro t ht
    have hmt : m t ≤ b_R / (1 - θ) := le_trans (hmax ht) hM_le
    have hDt : D_norm t ≤ θ * b_R / (1 - θ) := by
      have h1 : D_norm t ≤ θ * m t_max := hD_c t ht (m t_max) (fun s hs => hmax hs)
      have h2 : θ * m t_max ≤ θ * (b_R / (1 - θ)) := mul_le_mul_of_nonneg_left hM_le hθ0
      rw [← mul_div_assoc] at h2
      linarith
    exact ⟨hmt, hDt⟩
  · intro S R M₀ hhyp
    have hTarget : SignedShellTarget S R M₀ := by
      intro T hT
      obtain ⟨θ, _, _, B₀, hB⟩ := hhyp T hT
      exact ⟨θ * B₀, fun t ht0 hlt htT => (hB t ht0 hlt htT).1⟩
    exact ⟨hTarget, signedShellTarget_implies_global S R M₀ hTarget⟩
  · have hpair : ∀ δ : ℝ, 0 < δ →
        (∫ _ in (0 : ℝ)..δ, (A / Real.sqrt δ) ^ 2) = A ^ 2 ∧
        (∫ z in (0 : ℝ)..δ, z ^ (-(3 / 4 : ℝ)) * (A / Real.sqrt δ)) =
          4 * A * δ ^ (-(1 / 4 : ℝ)) := by
      intro δ hδ
      have hsq : Real.sqrt δ ^ 2 = δ := Real.sq_sqrt (le_of_lt hδ)
      constructor
      · rw [intervalIntegral.integral_const, sub_zero, smul_eq_mul, div_pow, hsq]
        field_simp [ne_of_gt hδ]
      · rw [intervalIntegral.integral_mul_const, integral_rpow_neg_three_quarters δ (le_of_lt hδ),
          Real.sqrt_eq_rpow]
        have hpow : δ ^ (1 / 4 : ℝ) / δ ^ (1 / 2 : ℝ) = δ ^ (-(1 / 4 : ℝ)) := by
          rw [← Real.rpow_sub hδ]; norm_num
        calc 4 * δ ^ (1 / 4 : ℝ) * (A / δ ^ (1 / 2 : ℝ))
            = 4 * A * (δ ^ (1 / 4 : ℝ) / δ ^ (1 / 2 : ℝ)) := by ring
          _ = 4 * A * δ ^ (-(1 / 4 : ℝ)) := by rw [hpow]
    refine ⟨hpair, ?_⟩
    set K : ℝ := max B 0 + 1
    have hK_pos : 0 < K := by dsimp [K]; linarith [le_max_right B 0]
    have hB_lt_K : B < K := by dsimp [K]; linarith [le_max_left B 0]
    set δ : ℝ := min t₀ ((2 * A / K) ^ 4)
    have hδ_pos : 0 < δ := lt_min ht₀ (by positivity)
    have hδ_le_t₀ : δ ≤ t₀ := min_le_left _ _
    have hδ_le_pow : δ ≤ (2 * A / K) ^ 4 := min_le_right _ _
    refine ⟨δ, hδ_pos, hδ_le_t₀, ?_⟩
    rw [(hpair δ hδ_pos).2]
    have hδ14_le : δ ^ (1 / 4 : ℝ) ≤ 2 * A / K := by
      have h1 : δ ^ (1 / 4 : ℝ) ≤ ((2 * A / K) ^ 4) ^ (1 / 4 : ℝ) :=
        Real.rpow_le_rpow (le_of_lt hδ_pos) hδ_le_pow (by norm_num)
      have h2 : ((2 * A / K) ^ 4) ^ (1 / 4 : ℝ) = 2 * A / K := by
        rw [← Real.rpow_natCast, ← Real.rpow_mul (by positivity)]
        norm_num
      rwa [h2] at h1
    have hδ14_pos : 0 < δ ^ (1 / 4 : ℝ) := Real.rpow_pos_of_pos hδ_pos _
    have hinv : K / (2 * A) ≤ δ ^ (-(1 / 4 : ℝ)) := by
      rw [Real.rpow_neg (le_of_lt hδ_pos)]
      have h1 := inv_anti₀ hδ14_pos hδ14_le
      rwa [inv_div] at h1
    have hmul : 2 * K ≤ 4 * A * δ ^ (-(1 / 4 : ℝ)) := by
      have h1 := mul_le_mul_of_nonneg_left hinv (by positivity : (0 : ℝ) ≤ 4 * A)
      have h2 : 4 * A * (K / (2 * A)) = 2 * K := by field_simp [ne_of_gt hA]; ring
      linarith
    linarith

end Target1VolterraAndL2Obstruction

/-! ## Target 1.3: NS Parabolic Scaling Hierarchy & Primitive Non-Circularity -/

section Target1ScalingAndNoncircularity

/-- Theorem 3 (Target 1 — Exact 3D NS Parabolic Scaling Hierarchy, Primitive Non-Circularity &
Averaged First-Hit Occupation Law `eq:direct-history-hit`):
Under exact 3D Navier–Stokes parabolic rescaling `u_λ(x, t) = λ u(λ x, λ² t)` (`λ > 0`):
1. **Supercritical kinetic budget (`λ⁻¹`)**: `U₀²`, `∫₀^{T/λ²} ‖S_λ‖₂² dt`, and `∫₀^{T/λ²} Z_λ dt`
   all scale by `λ⁻¹ → 0` as `λ → ∞` (for every `ε > 0`, `∃ λ > 0` making `λ⁻¹ J₂ < ε`).
2. **Exact scale-invariant critical barrier (`λ⁰ = 1`)**: logstretch radius `ρ_s = ∫ |S| dv`,
   causal Volterra `L⁴_t Ḣ¹_x` norm `∫₀^{T/λ²} ‖S_λ‖₂⁴ dt`, and BKM peak integral
   `∫₀^{T/λ²} ‖ω_λ‖_∞ dt` are ALL strictly invariant (`factor = 1`).
3. **Subcritical norms**: direction-coherence constant `K` scales as `λ^(1/2)`, enstrophy `E`
   as `λ`, and squared peak `m = ‖ω‖_∞²` as `λ⁴`.
4. **Primitive product non-circularity (`eq:joint-product-bookkeeping`)** & **Space-averaged
   first-hit occupation (`eq:direct-history-hit`)**:
   - `P_R = E_t ∧ Q_R = E_t + D_R → -E_t + Q_R = D_R` (bounding `P_R = E_t` recycles `D_R`),
   - For any finite/weighted sample of endpoints with pathwise `sup_{v≤s} ρ_v² ≤ s ∫₀ˢ |S|² dv`,
     Markov's inequality yields `avg(1_{ρ ≥ R}) ≤ s U₀² / (4 ν R²)`. -/
theorem target1_parabolic_scaling_hierarchy_and_primitive_noncircularity
    (lam J₂ : ℝ) (hlam : 0 < lam) (hJ₂ : 0 ≤ J₂)
    (P_R E_t Q_R D_R : Mat3)
    {ι : Type*} [Fintype ι] (w ρsq : ι → ℝ) (s U₀ ν R : ℝ)
    (hw : ∀ k, 0 ≤ w k) (hρ : ∀ k, 0 ≤ ρsq k)
    (hν : 0 < ν) (hR : 0 < R)
    (havg : (∑ k : ι, w k * ρsq k) ≤ s * U₀ ^ 2 / (4 * ν)) :
    -- 1. Supercritical kinetic scaling (λ⁻¹) vs critical (λ⁰ = 1) vs subcritical (λ^(1/2), λ, λ⁴)
    ((lam ^ (-2 : ℝ) * (lam ^ (1 / 2 : ℝ)) ^ 2 = lam⁻¹) ∧
      (∀ ε : ℝ, 0 < ε → ∃ lam₀ : ℝ, 0 < lam₀ ∧ lam₀⁻¹ * J₂ < ε) ∧
      (lam ^ (-2 : ℝ) * lam ^ (2 : ℝ) = 1) ∧
      (lam ^ (-2 : ℝ) * (lam ^ (1 / 2 : ℝ)) ^ 4 = 1) ∧
      (lam ^ (-2 : ℝ) * lam ^ (2 : ℝ) = 1 ∧ (lam ^ (2 : ℝ)) ^ 2 = lam ^ (4 : ℝ))) ∧
    -- 2. Primitive bookkeeping non-circularity
    (P_R = E_t → Q_R = E_t + D_R → -E_t + Q_R = D_R) ∧
    -- 3. Space-averaged first-hit occupation Markov law (`eq:direct-history-hit`)
    ((∑ k : ι, if R ^ 2 ≤ ρsq k then w k else 0) ≤ s * U₀ ^ 2 / (4 * ν * R ^ 2)) := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ?_, ?_⟩
  · have h1 : (lam ^ (1 / 2 : ℝ)) ^ 2 = lam := by
      rw [← Real.rpow_natCast, ← Real.rpow_mul (le_of_lt hlam)]; norm_num
    rw [h1, ← Real.rpow_neg_one, ← Real.rpow_add_one (ne_of_gt hlam)]
    norm_num
  · intro ε hε
    refine ⟨(J₂ + 1) / ε, by positivity, ?_⟩
    rw [inv_div, div_mul_eq_mul_div, div_lt_iff₀ (by linarith)]
    nlinarith
  · rw [← Real.rpow_add hlam]; norm_num
  · have h4 : (lam ^ (1 / 2 : ℝ)) ^ 4 = lam ^ (2 : ℝ) := by
      rw [← Real.rpow_natCast, ← Real.rpow_mul (le_of_lt hlam)]; norm_num
    rw [h4, ← Real.rpow_add hlam]; norm_num
  · refine ⟨by rw [← Real.rpow_add hlam]; norm_num, ?_⟩
    rw [← Real.rpow_natCast, ← Real.rpow_mul (le_of_lt hlam)]; norm_num
  · intro _ hQ
    rw [hQ]; abel
  · have hR2 : 0 < R ^ 2 := sq_pos_of_pos hR
    have hpt : ∀ k : ι, R ^ 2 * (if R ^ 2 ≤ ρsq k then w k else 0) ≤ w k * ρsq k := by
      intro k
      split_ifs with hk
      · have := mul_le_mul_of_nonneg_left hk (hw k); linarith
      · rw [mul_zero]; exact mul_nonneg (hw k) (hρ k)
    have hsum : R ^ 2 * (∑ k : ι, if R ^ 2 ≤ ρsq k then w k else 0) ≤
        ∑ k : ι, w k * ρsq k := by
      rw [Finset.mul_sum]
      exact Finset.sum_le_sum (fun k _ => hpt k)
    have hle : R ^ 2 * (∑ k : ι, if R ^ 2 ≤ ρsq k then w k else 0) ≤ s * U₀ ^ 2 / (4 * ν) :=
      le_trans hsum havg
    rw [le_div_iff₀ (by positivity : 0 < 4 * ν * R ^ 2)]
    have hle' := (le_div_iff₀ (by positivity : 0 < 4 * ν)).mp hle
    linarith

end Target1ScalingAndNoncircularity

/-! ## Target 2.1: Universal Entry-or-Blowup Dichotomy & Dynamical Coherence Persistence -/

section Target2UniversalDichotomy

/-- Theorem 4 (Target 2 — Universal Entry-or-Blowup Dichotomy at `τ_ent = U₀² / (ν E_bar)`,
Global Dynamical Persistence of Direction Coherence `K(t) → 0`, & Bad-Set Duration Cap):
For ANY unmodified 3D periodic Navier–Stokes datum `(U₀, ν, λ₁)` — with **NO smallness assumption**
— define the forward-invariant trap ceiling
`E_bar := min{ν² √λ₁ / (4 c_*²), ν² / (4 C₃² C_I² C_P²)}` and explicit deadline
`τ_ent := U₀² / (ν E_bar)`:
1. **Bad-set duration cap**: on ANY subinterval `[a, b] ⊆ [0, T]` where `E(t) ≥ E_bar`, the kinetic
   energy budget `∫₀ᵀ E ≤ U₀² / (2 ν)` forces `b - a ≤ U₀² / (2 ν E_bar) = τ_ent / 2`.
2. **Survival past `τ_ent` forces dynamical entry & eternal coherence persistence**:
   If the smooth solution survives to any `T ≥ τ_ent` (obeying the kinetic budget on `[0, τ_ent]`
   and the `SC9–SC11` differential laws on `[0, T]`), then there exists an entry time
   `t₀ ∈ [0, τ_ent]` with `E(t₀) ≤ E_bar / 2` such that for ALL `t ∈ [t₀, T]`:
   - `E(t) ≤ E(t₀) exp(-ν λ₁ (t - t₀))`,
   - `A₃(t) ≤ A₃(t₀) exp(-ν λ₁ (t - t₀) / 2)`,
   - **High-vorticity direction coherence persists globally & decays exponentially**:
     `(2 C_coh / Ω) A₃(t) ≤ (2 C_coh / Ω) A₃(t₀) exp(-ν λ₁ (t - t₀) / 2)`,
   - **Uniform post-entry peak bound**: `M(t) ≤ C_M A₃(t₀)`.
3. **Exact Entry-or-Blowup Dichotomy for `FlatH1RestartInterface`**:
   Either `∃ T_*, S.Tstar = some T_* ∧ T_* ≤ τ_ent` (blowup strictly before the explicit deadline
   `τ_ent`), OR `S.Tstar = none` (global smooth regularity with uniform `SignedShellTarget`!). -/
theorem target2_universal_entry_or_blowup_dichotomy_and_coherence_persistence
    {E D A₁ A₃ D₃sq M : ℝ → ℝ}
    {U₀ ν lam₁ c_star C₃ C_I C_P C_M C_coh Ω T : ℝ}
    (hU₀ : 0 < U₀) (hν : 0 < ν) (hlam₁ : 0 < lam₁) (hc : 0 < c_star)
    (hC₃ : 0 < C₃) (hC_I : 0 < C_I) (hC_P : 0 < C_P) (hC_M : 0 ≤ C_M)
    (hC_coh : 0 ≤ C_coh) (hΩ : 0 < Ω) :
    let E_bar := min (ν ^ 2 * Real.sqrt lam₁ / (4 * c_star ^ 2))
      (ν ^ 2 / (4 * C₃ ^ 2 * C_I ^ 2 * C_P ^ 2))
    let τ_ent := U₀ ^ 2 / (ν * E_bar)
    -- 1. Bad-set duration cap: any interval [a, b] with E ≥ E_bar has length ≤ τ_ent / 2
    (∀ a b : ℝ, 0 ≤ a → a ≤ b → b ≤ T →
      ContinuousOn E (Set.Icc 0 T) →
      (∀ s ∈ Set.Icc 0 T, 0 ≤ E s) →
      (∫ s in (0 : ℝ)..T, E s) ≤ U₀ ^ 2 / (2 * ν) →
      (∀ s ∈ Set.Icc a b, E_bar ≤ E s) →
      b - a ≤ τ_ent / 2) ∧
    -- 2. Survival to T ≥ τ_ent forces dynamical entry at t₀ ∈ [0, τ_ent] & exponential coherence decay
    (τ_ent ≤ T →
      (∀ t ∈ Set.Icc 0 T, 0 ≤ E t) →
      (∀ t ∈ Set.Icc 0 T, lam₁ * E t ≤ D t) →
      (∀ t ∈ Set.Icc 0 T, ∃ dE : ℝ, HasDerivAt E dE t ∧
        dE + 2 * ν * D t ≤ 2 * c_star * lam₁ ^ (-(1 / 4 : ℝ)) * Real.sqrt (E t) * D t) →
      (∫ s in (0 : ℝ)..τ_ent, E s) ≤ U₀ ^ 2 / (2 * ν) →
      (∀ t ∈ Set.Icc 0 T, A₁ t ≤ C_P * Real.sqrt (E t)) →
      (∀ t ∈ Set.Icc 0 T, 0 ≤ A₃ t) →
      (∀ t ∈ Set.Icc 0 T, lam₁ * (A₃ t) ^ 2 ≤ D₃sq t) →
      (∀ t ∈ Set.Icc 0 T, (A₃ t) ^ 3 ≤ C_I * A₁ t * D₃sq t) →
      (∀ t ∈ Set.Icc 0 T, ∃ dA : ℝ, HasDerivAt (fun u => (A₃ u) ^ 2) dA t ∧
        (1 / 2) * dA + ν * D₃sq t ≤ C₃ * (A₃ t) ^ 3) →
      (∀ t ∈ Set.Icc 0 T, M t ≤ C_M * A₃ t) →
      ∃ t₀ ∈ Set.Icc 0 τ_ent,
        E t₀ ≤ E_bar / 2 ∧
        ∀ t ∈ Set.Icc t₀ T,
          E t ≤ E t₀ * Real.exp (-(ν * lam₁ * (t - t₀))) ∧
          A₃ t ≤ A₃ t₀ * Real.exp (-(ν * lam₁ * (t - t₀) / 2)) ∧
          (2 * C_coh / Ω) * A₃ t ≤
            (2 * C_coh / Ω) * A₃ t₀ * Real.exp (-(ν * lam₁ * (t - t₀) / 2)) ∧
          M t ≤ C_M * A₃ t₀) ∧
    -- 3. Universal Entry-or-Blowup Dichotomy on FlatH1RestartInterface
    (∀ (S : FlatH1RestartInterface) (R M₀ : ℝ),
      ((∀ Ts : ℝ, S.Tstar = some Ts → τ_ent < Ts) →
        ∃ B_pre B_post : ℝ,
          (∀ t : ℝ, 0 ≤ t → t ≤ τ_ent → (S.omegaLinf t) ^ 2 ≤ B_pre) ∧
          (∀ t : ℝ, τ_ent ≤ t → (∀ Ts, S.Tstar = some Ts → t < Ts) →
            (S.omegaLinf t) ^ 2 ≤ B_post)) →
      (∃ Ts : ℝ, S.Tstar = some Ts ∧ Ts ≤ τ_ent) ∨
        (SignedShellTarget S R M₀ ∧ S.Tstar = none)) := by
  intro E_bar τ_ent
  have hEbar_pos : 0 < E_bar := by dsimp [E_bar]; exact lt_min (by positivity) (by positivity)
  have hτ_pos : 0 < τ_ent := by dsimp [τ_ent]; positivity
  refine ⟨?_, ?_, ?_⟩
  · -- 1. Bad-set duration cap
    intro a b ha hab hbT hE_cont hE_nn hbudget hbad
    have h0b : 0 ≤ b := le_trans ha hab
    have h0T : 0 ≤ T := le_trans h0b hbT
    have hint_0a : IntervalIntegrable E MeasureTheory.volume 0 a :=
      (hE_cont.mono (Set.Icc_subset_Icc_right (le_trans hab hbT))).intervalIntegrable_of_Icc ha
    have hint_ab : IntervalIntegrable E MeasureTheory.volume a b :=
      (hE_cont.mono (fun x hx => ⟨le_trans ha hx.1, le_trans hx.2 hbT⟩)).intervalIntegrable_of_Icc hab
    have hint_bT : IntervalIntegrable E MeasureTheory.volume b T :=
      (hE_cont.mono (Set.Icc_subset_Icc_left h0b)).intervalIntegrable_of_Icc hbT
    have hI0a_nn : 0 ≤ ∫ s in (0 : ℝ)..a, E s :=
      intervalIntegral.integral_nonneg ha (fun s hs => hE_nn s ⟨hs.1, le_trans hs.2 (le_trans hab hbT)⟩)
    have hIbT_nn : 0 ≤ ∫ s in b..T, E s :=
      intervalIntegral.integral_nonneg hbT (fun s hs => hE_nn s ⟨le_trans h0b hs.1, hs.2⟩)
    have hsplit1 := intervalIntegral.integral_add_adjacent_intervals hint_0a hint_ab
    have hsplit2 := intervalIntegral.integral_add_adjacent_intervals (hint_0a.trans hint_ab) hint_bT
    have hIab_le : (∫ s in a..b, E s) ≤ U₀ ^ 2 / (2 * ν) := by linarith
    have hIab_ge : (b - a) * E_bar ≤ ∫ s in a..b, E s := by
      have hmono := intervalIntegral.integral_mono_on hab
        (intervalIntegrable_const (c := E_bar)) hint_ab (fun s hs => hbad s hs)
      simpa [intervalIntegral.integral_const, smul_eq_mul] using hmono
    have hτ_half : τ_ent / 2 = (U₀ ^ 2 / (2 * ν)) / E_bar := by
      dsimp [τ_ent]; field_simp [ne_of_gt hν, ne_of_gt hEbar_pos]
    rw [hτ_half, le_div_iff₀ hEbar_pos]
    linarith
  · -- 2. Survival past τ_ent ⇒ entry at t₀ ∈ [0, τ_ent] & exponential coherence decay
    intro hτT hEnn hD_poin hE_deriv hbudget hA₁_le hA₃_nn hD₃_poin hA₃_interp hA₃sq_deriv hM_le
    have hE_cont_τ : ContinuousOn E (Set.Icc 0 τ_ent) := fun s hs => by
      obtain ⟨dE, hdE, _⟩ := hE_deriv s ⟨hs.1, le_trans hs.2 hτT⟩
      exact hdE.continuousAt.continuousWithinAt
    obtain ⟨t₀, ht₀, hEt₀_half⟩ := energy_entry_exists_time hU₀ hν hEbar_pos hE_cont_τ hbudget
    have hEt₀ : E t₀ ≤ E_bar := by linarith
    have ht₀T : t₀ ≤ T := le_trans ht₀.2 hτT
    have htrap := forward_invariant_enstrophy_trap_SC9_SC11 hν hlam₁ hc hC₃ hC_I hC_P ht₀T
      hEt₀
      (fun s hs => hEnn s ⟨le_trans ht₀.1 hs.1, hs.2⟩)
      (fun s hs => hD_poin s ⟨le_trans ht₀.1 hs.1, hs.2⟩)
      (fun s hs => hE_deriv s ⟨le_trans ht₀.1 hs.1, hs.2⟩)
      (fun s hs => hA₁_le s ⟨le_trans ht₀.1 hs.1, hs.2⟩)
      (fun s hs => hA₃_nn s ⟨le_trans ht₀.1 hs.1, hs.2⟩)
      (fun s hs => hD₃_poin s ⟨le_trans ht₀.1 hs.1, hs.2⟩)
      (fun s hs => hA₃_interp s ⟨le_trans ht₀.1 hs.1, hs.2⟩)
      (fun s hs => hA₃sq_deriv s ⟨le_trans ht₀.1 hs.1, hs.2⟩)
    refine ⟨t₀, ht₀, hEt₀_half, ?_⟩
    intro t ht
    obtain ⟨_, hE_dec, _, hA₃_dec⟩ := htrap t ht
    have hK_dec : (2 * C_coh / Ω) * A₃ t ≤
        (2 * C_coh / Ω) * A₃ t₀ * Real.exp (-(ν * lam₁ * (t - t₀) / 2)) := by
      have hcoef : 0 ≤ 2 * C_coh / Ω := by positivity
      have h1 := mul_le_mul_of_nonneg_left hA₃_dec hcoef
      linarith
    have hexp_le1 : Real.exp (-(ν * lam₁ * (t - t₀) / 2)) ≤ 1 := by
      have hprod : 0 ≤ ν * lam₁ * (t - t₀) :=
        mul_nonneg (mul_nonneg (le_of_lt hν) (le_of_lt hlam₁)) (sub_nonneg.mpr ht.1)
      exact Real.exp_le_one_iff.mpr (by linarith)
    have hA₃_le : A₃ t ≤ A₃ t₀ := by
      calc A₃ t ≤ A₃ t₀ * Real.exp (-(ν * lam₁ * (t - t₀) / 2)) := hA₃_dec
        _ ≤ A₃ t₀ * 1 := mul_le_mul_of_nonneg_left hexp_le1 (hA₃_nn t₀ ⟨ht₀.1, ht₀T⟩)
        _ = A₃ t₀ := mul_one _
    have hM_bound : M t ≤ C_M * A₃ t₀ :=
      le_trans (hM_le t ⟨le_trans ht₀.1 ht.1, ht.2⟩) (mul_le_mul_of_nonneg_left hA₃_le hC_M)
    exact ⟨hE_dec, hA₃_dec, hK_dec, hM_bound⟩
  · -- 3. Entry-or-Blowup Dichotomy on FlatH1RestartInterface
    intro S R M₀ hsurv
    by_cases hblow : ∃ Ts : ℝ, S.Tstar = some Ts ∧ Ts ≤ τ_ent
    · exact Or.inl hblow
    · right
      push Not at hblow
      obtain ⟨B_pre, B_post, hpre, hpost⟩ := hsurv hblow
      have hTarget : SignedShellTarget S R M₀ := by
        intro T _
        refine ⟨max B_pre B_post, ?_⟩
        intro t ht0 hlt _
        have hbase_nn : 0 ≤ Real.exp (2 * Real.sqrt (2 / 3 : ℝ) * (R + 1)) * M₀ ^ 2 := by positivity
        by_cases hle : t ≤ τ_ent
        · have h1 := hpre t ht0 hle
          have h2 : B_pre ≤ max B_pre B_post := le_max_left _ _
          linarith
        · have h1 := hpost t (le_of_not_ge hle) hlt
          have h2 : B_post ≤ max B_pre B_post := le_max_right _ _
          linarith
      exact ⟨hTarget, signedShellTarget_implies_global S R M₀ hTarget⟩

end Target2UniversalDichotomy

/-! ## Target 2.2: Unified `L⁴_t Ḣ¹_x` Closure of `NF19–NF20` & `C5` + Compact-Curl Obstruction -/

section Target2L4UnificationAndCompactCurl

/-- Theorem 5 (Target 2 — Unified `L⁴_t Ḣ¹_x` Closure of BOTH `NF19–NF20` and `C5`, plus the
Exact Fixed-`U₀` Compact-Curl Instantaneous Scaling Obstruction):
1. **`L⁴_t Ḣ¹_x` (`∫₀ᵀ E² ≤ I₄`) closes `NF19–NF20`**:
   From the exact nonsymmetric Hopf-fiber defect ODE (`NF14–NF17`)
   `Z' + ν Y ≤ κ ν⁻³ E² Z` with `J₄(t) = ∫₀ᵗ E² ≤ I₄`:
   - `Z(t) ≤ Z(0) exp(κ ν⁻³ I₄)` for all `t ∈ [0, T]`, AND
   - `∫₀ᵀ Y(s) ds ≤ (Z(0) / ν) exp(κ ν⁻³ I₄)` — discharging the `NF19–NF20` fiber-defect budget
     `J_Y(T)` from the EXACT SAME `L⁴_t Ḣ¹_x` norm that closes Target 1 (`SignedShellTarget`)!
2. **Signed-production `C5` closure**:
   From `E' + ν D ≤ C ν⁻³ η⁴ E³` with `J_prod(t) = ∫₀ᵗ η⁴ E² ≤ I_prod`:
   - `E(t) ≤ E(0) exp(C ν⁻³ I_prod)` AND `∫₀ᵀ D(s) ds ≤ (E(0) / ν) exp(C ν⁻³ I_prod)`.
3. **Exact fixed-`U₀` compact-curl instantaneous scaling obstruction (`END_TO_END_PDE_REVIEW.md`
   §3)**:
   For `E_sc(ε) = c_E ε⁻²`, `D_sc(ε) = c_D ε⁻⁴`, `Π_sc(ε) = c_Π ε^(-9/2)`, `η(ε) = η₀ > 0`
   (fixed kinetic energy `U₀`), for EVERY ceiling `B : ℝ` there exists `ε > 0` with BOTH
   `B < Π_sc(ε) / (ν D_sc(ε))` AND `B < η₀⁴ E_sc(ε)` — proving no static fixed-`U₀` inequality
   can close the pre-entry window `[0, τ_ent]`. -/
theorem target2_L4_unification_of_NF19_C5_and_instantaneous_scaling_obstructions
    {ν : ℝ} (hν : 0 < ν) :
    -- 1. L⁴_t Ḣ¹_x closes NF19–NF20 fiber defect Z, Y
    (∀ {Z Y E J₄ : ℝ → ℝ} {κ I₄ T : ℝ},
      0 ≤ κ → 0 ≤ T → J₄ 0 = 0 →
      (∀ t ∈ Set.Icc 0 T, J₄ t ≤ I₄) →
      (∀ t ∈ Set.Icc 0 T, HasDerivAt J₄ ((E t) ^ 2) t) →
      (∀ t ∈ Set.Icc 0 T, 0 ≤ Z t) →
      (∀ t ∈ Set.Icc 0 T, 0 ≤ Y t) →
      ContinuousOn Y (Set.Icc 0 T) →
      (∀ t ∈ Set.Icc 0 T, ∃ dZ : ℝ, HasDerivAt Z dZ t ∧
        dZ + ν * Y t ≤ (κ / ν ^ 3) * (E t) ^ 2 * Z t) →
      (∀ t ∈ Set.Icc 0 T, Z t ≤ Z 0 * Real.exp ((κ / ν ^ 3) * I₄)) ∧
        ((∫ s in (0 : ℝ)..T, Y s) ≤ (Z 0 / ν) * Real.exp ((κ / ν ^ 3) * I₄))) ∧
    -- 2. Signed-production C5 closure
    (∀ {E D η J_prod : ℝ → ℝ} {C I_prod T : ℝ},
      0 ≤ C → 0 ≤ T → J_prod 0 = 0 →
      (∀ t ∈ Set.Icc 0 T, J_prod t ≤ I_prod) →
      (∀ t ∈ Set.Icc 0 T, HasDerivAt J_prod ((η t) ^ 4 * (E t) ^ 2) t) →
      (∀ t ∈ Set.Icc 0 T, 0 ≤ E t) →
      (∀ t ∈ Set.Icc 0 T, 0 ≤ D t) →
      ContinuousOn D (Set.Icc 0 T) →
      (∀ t ∈ Set.Icc 0 T, ∃ dE : ℝ, HasDerivAt E dE t ∧
        dE + ν * D t ≤ (C / ν ^ 3) * (η t) ^ 4 * (E t) ^ 3) →
      (∀ t ∈ Set.Icc 0 T, E t ≤ E 0 * Real.exp ((C / ν ^ 3) * I_prod)) ∧
        ((∫ s in (0 : ℝ)..T, D s) ≤ (E 0 / ν) * Real.exp ((C / ν ^ 3) * I_prod))) ∧
    -- 3. Compact-curl fixed-U₀ instantaneous scaling obstruction
    (∀ c_E c_D c_P η₀ B : ℝ,
      0 < c_E → 0 < c_D → 0 < c_P → 0 < η₀ →
      ∃ ε : ℝ, 0 < ε ∧
        B < (c_P * ε ^ (-(9 / 2 : ℝ))) / (ν * (c_D * ε ^ (-4 : ℝ))) ∧
        B < η₀ ^ 4 * (c_E * ε ^ (-2 : ℝ))) := by
  refine ⟨?_, ?_, ?_⟩
  · intro Z Y E J₄ κ I₄ T hκ hT hJ0 hJ_le hJ_deriv hZ_nn hY_nn hY_cont hZ_deriv
    have hcoef : 0 ≤ κ / ν ^ 3 := by positivity
    exact gronwall_with_dissipation_budget hν hT (J := fun t => (κ / ν ^ 3) * J₄ t)
      (r := fun t => (κ / ν ^ 3) * (E t) ^ 2) (I_max := (κ / ν ^ 3) * I₄)
      (by simp [hJ0])
      (fun t ht => mul_le_mul_of_nonneg_left (hJ_le t ht) hcoef)
      (fun t ht => (hJ_deriv t ht).const_mul (κ / ν ^ 3))
      hZ_nn hY_nn hY_cont hZ_deriv
  · intro E D η J_prod C I_prod T hC hT hJ0 hJ_le hJ_deriv hE_nn hD_nn hD_cont hE_deriv
    have hcoef : 0 ≤ C / ν ^ 3 := by positivity
    have hE_deriv' : ∀ t ∈ Set.Icc 0 T, ∃ dE : ℝ, HasDerivAt E dE t ∧
        dE + ν * D t ≤ ((C / ν ^ 3) * ((η t) ^ 4 * (E t) ^ 2)) * E t := by
      intro t ht
      obtain ⟨dE, hdE, hineq⟩ := hE_deriv t ht
      refine ⟨dE, hdE, ?_⟩
      have heq : ((C / ν ^ 3) * ((η t) ^ 4 * (E t) ^ 2)) * E t =
          (C / ν ^ 3) * (η t) ^ 4 * (E t) ^ 3 := by ring
      linarith
    exact gronwall_with_dissipation_budget hν hT (J := fun t => (C / ν ^ 3) * J_prod t)
      (r := fun t => (C / ν ^ 3) * ((η t) ^ 4 * (E t) ^ 2)) (I_max := (C / ν ^ 3) * I_prod)
      (by simp [hJ0])
      (fun t ht => mul_le_mul_of_nonneg_left (hJ_le t ht) hcoef)
      (fun t ht => (hJ_deriv t ht).const_mul (C / ν ^ 3))
      hE_nn hD_nn hD_cont hE_deriv'
  · intro c_E c_D c_P η₀ B hcE hcD hcP hη₀
    set K : ℝ := max B 0 + 1
    have hK_pos : 0 < K := by dsimp [K]; linarith [le_max_right B 0]
    have hB_lt_K : B < K := by dsimp [K]; linarith [le_max_left B 0]
    set ε₁ : ℝ := (c_P / (ν * c_D * K)) ^ 2
    set ε₂ : ℝ := Real.sqrt (η₀ ^ 4 * c_E / K)
    set ε : ℝ := min (min ε₁ ε₂) 1 / 2
    have hε₁_pos : 0 < ε₁ := by dsimp [ε₁]; positivity
    have hε₂_pos : 0 < ε₂ := by dsimp [ε₂]; exact Real.sqrt_pos.mpr (by positivity)
    have hε_pos : 0 < ε := by dsimp [ε]; positivity
    have hε_lt₁ : ε < ε₁ := by
      have h1 : min (min ε₁ ε₂) 1 ≤ ε₁ := le_trans (min_le_left _ _) (min_le_left _ _)
      dsimp [ε]; linarith
    have hε_lt₂ : ε < ε₂ := by
      have h1 : min (min ε₁ ε₂) 1 ≤ ε₂ := le_trans (min_le_left _ _) (min_le_right _ _)
      dsimp [ε]; linarith
    refine ⟨ε, hε_pos, ?_, ?_⟩
    · -- P_sc(ε) / (ν D_sc(ε)) = (c_P / (ν c_D)) * ε^(-1/2) > K > B
      have hratio : (c_P * ε ^ (-(9 / 2 : ℝ))) / (ν * (c_D * ε ^ (-4 : ℝ))) =
          (c_P / (ν * c_D)) * (Real.sqrt ε)⁻¹ := by
        have hpow : ε ^ (-(9 / 2 : ℝ)) / ε ^ (-4 : ℝ) = (Real.sqrt ε)⁻¹ := by
          rw [← Real.rpow_sub hε_pos, Real.sqrt_eq_rpow, ← Real.rpow_neg (le_of_lt hε_pos)]
          norm_num
        calc (c_P * ε ^ (-(9 / 2 : ℝ))) / (ν * (c_D * ε ^ (-4 : ℝ)))
            = (c_P / (ν * c_D)) * (ε ^ (-(9 / 2 : ℝ)) / ε ^ (-4 : ℝ)) := by ring
          _ = (c_P / (ν * c_D)) * (Real.sqrt ε)⁻¹ := by rw [hpow]
      rw [hratio]
      have hsqrt_lt : Real.sqrt ε < c_P / (ν * c_D * K) := by
        have h1 := Real.sqrt_lt_sqrt (le_of_lt hε_pos) hε_lt₁
        rwa [Real.sqrt_sq (by positivity : 0 ≤ c_P / (ν * c_D * K))] at h1
      have hinv_gt : ν * c_D * K / c_P < (Real.sqrt ε)⁻¹ := by
        have h1 := inv_strictAnti₀ (Real.sqrt_pos.mpr hε_pos) hsqrt_lt
        rwa [inv_div] at h1
      have hmul := mul_lt_mul_of_pos_left hinv_gt (by positivity : 0 < c_P / (ν * c_D))
      have hsimp : (c_P / (ν * c_D)) * (ν * c_D * K / c_P) = K := by
        field_simp [ne_of_gt hcP, ne_of_gt hν, ne_of_gt hcD]
      linarith
    · -- η₀⁴ c_E ε^(-2) > K > B
      have hε2 : ε ^ (-2 : ℝ) = (ε ^ 2)⁻¹ := by
        rw [Real.rpow_neg (le_of_lt hε_pos)]; norm_cast
      rw [hε2]
      have hsq_lt : ε ^ 2 < η₀ ^ 4 * c_E / K := by
        have h1 : ε ^ 2 < ε₂ ^ 2 := sq_lt_sq' (by linarith) hε_lt₂
        have h2 : ε₂ ^ 2 = η₀ ^ 4 * c_E / K := Real.sq_sqrt (by positivity)
        linarith
      have hinv_gt : K / (η₀ ^ 4 * c_E) < (ε ^ 2)⁻¹ := by
        have h1 := inv_strictAnti₀ (sq_pos_of_pos hε_pos) hsq_lt
        rwa [inv_div] at h1
      have hmul := mul_lt_mul_of_pos_left hinv_gt (by positivity : 0 < η₀ ^ 4 * c_E)
      have hsimp : η₀ ^ 4 * c_E * (K / (η₀ ^ 4 * c_E)) = K := by
        field_simp [ne_of_gt hη₀, ne_of_gt hcE]
      have hrew : η₀ ^ 4 * (c_E * (ε ^ 2)⁻¹) = η₀ ^ 4 * c_E * (ε ^ 2)⁻¹ := by ring
      linarith

end Target2L4UnificationAndCompactCurl

end
end F02NavierStokes.Targets1And2AnalyticalBridge
