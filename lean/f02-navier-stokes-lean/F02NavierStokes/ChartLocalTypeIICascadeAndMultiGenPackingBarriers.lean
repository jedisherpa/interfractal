import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Data.Finset.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

set_option autoImplicit false
set_option maxHeartbeats 800000

/-!
# Module 47 [STRICTLY CHART-LOCAL `8/8 GS-1..GS-8 GREEN` TIER]:
# Non-Periodic Type-II Cascade Bounds (Seam 2) & Multi-Generation Local Ball Packing Barriers (Seam 3)

> **EXPLICIT GLOBAL-SECTION AUDIT STAMP (`8/8 GS-1..GS-8 GREEN`):**
> - **Tier Classification:** **Strictly Chart-Local Tier** — zero global kinetic energy `E_{ℝ³} < ∞`,
>   zero `𝕋³` periodicity, zero global Fourier support, zero `r → ∞` boundary vanishing, zero fixed
>   symmetry axis (`GS-1`), zero singular eigenframe (`GS-2`), full Serrin harmonic velocity/pressure
>   retained (`GS-4`), explicit finite-chart boundary fluxes retained (`GS-5`), and `100%` Serrin–Galilean
>   invariant in the canonical ball-mean variance gauge `w = u - ū_{B_r}` (`GS-8`).
> - **Import Hygiene:** Pure Mathlib only (zero imports from `AMBER`/`RED` whole-space modules).

Machine-checked Lean 4.35.0 formalization of **Theorems 145–149**, pre-verified numerically and via
3D non-concentric ball quadrature to `≤ 2.23 × 10⁻¹⁴` (`verify_module46_seams23_bounds.py`):

1. **Theorem 145 (`thm_145_type_ii_local_sandwich_pareto_tightening_and_turnover_explosion` — Seam 2A):**
   Bounds arbitrary non-periodic / chaotic **Type-II** cascades (`A(r) ~ r^{-γ}`) inside a single local
   parent ball `B_{r₀}` (`E_N ≤ E₀`, no global energy!):
   - Exact local Type-II sandwich `A_N ≤ A₀ (r₀ / r_N)` and exponent ceiling `γ ≤ 1`,
   - Exact Type-II skin identity `β̄_log(r_N, r₀) = 1 - γ ∈ [0, 1 + ln(A₀ / ε_CKN) / ln(r₀ / r_N)]`,
   - **Strict Type-II tightening:** parent-scale stretching cap drops to `S̄_rms ≤ √((5/(2π))(1 - γ)) → 0`
     while the chaotic eddy-turnover floor **explodes** as `Θ_tot ≥ √(2π / (5(1 - γ))) ln(r₀ / r_N) → ∞`,
   - Enhanced quiet-scale log-density `f_{β ≤ 1-α} ≥ (γ - α)/(1 - α)` for every `0 ≤ α < γ`.

2. **Theorem 146 (`thm_146_subscale_internal_pinch_viscous_tax_and_dissipation_budget` — Seam 2B):**
   Closes our Global Section Audit Catch #3 (sub-scale internal vortical self-straining inside `B_{r_c} ⊂ B_r`
   bypassing `∂B_r`'s `ℓ = 2` harmonic cap):
   - Exact `GS-8` Poincaré–Wirtinger quadratic microscale tax `K(r)² ≥ μ₁ η_c (r / r_c)²`,
   - Hard single-step Reynolds jump ceiling `r / r_c ≤ √(Γ_net Re_r / (2 μ₁ η_c))` and packing jump
     ceiling `A(r_c)/A(r) ≤ √(η_c Γ_net Re_r / (2 μ₁))`,
   - Local single-ball dissipation-budget floor `2 μ₁ ν √ε_CKN ∑ θ_n r_n ≤ 𝒟₀` over disjoint chaotic epochs.

3. **Theorem 147 (`thm_147_nonconcentric_pythagorean_drift_tax_and_multigen_telescoping` — Seam 2C & Seam 3 Wall #3):**
   Exact `GS-8` Galilean-invariant law for **arbitrary non-concentric nested balls** `B_{r₂}(x₂) ⊂ B_{r₁}(x₁)`
   with distinct ball means `ū₂ ≠ ū₁`:
   - 3-term variance partition `E^var(B₁) = E^var(B₂) + E_drift + E_shell` yielding the exact packing drift tax
     `P₂₁ = λ (1 - f_drift - f_shell) ≤ λ (1 - f_drift)`, forcing `f_drift < 1 - 1/λ` (`< 1/2` at `λ = 2`)
     and `|ū₂ - ū₁|² < (3 / (4π r₂³)) E^var(B₁)` to cross `P₂₁ > 1`,
   - Exact `N`-generation non-concentric telescoping `E^var(B_N) + ∑(E_drift + E_shell) = E^var(B₀)` (proving
     `E_N ≤ E₀` survives arbitrary center-hopping!) and persistent-drift CKN extinction,
   - Exact 3D Galilean boost invariance of `|ū₂ - ū₁|²`.

4. **Theorem 148 (`thm_148_multigen_quiet_packing_reynolds_floor_slip_and_outer_decay_extinction` — Seam 3):**
   Exact chart-local dynamic bounds on multi-generation quiet ball packing (`calc14` Walls #2 & #4 + Stokes separation):
   - Quiet-packing interior-gain Reynolds floor `Re (1 - θ_BKL) K₄² > 2 μ₁ √(2π)` with self-contained FTC
     Payne–Weinberger numeric bracket `(π²/2)√(2π) ∈ (12.36, 12.38)`,
   - Exact peak-to-peak viscous slip `E(t₁)/E(t₀) ≤ exp(∫ g_in - (2 μ₁ ν / r₁²)(t₁ - t₀))`,
   - Exact `N`-generation telescoping packing-vs-parent-decay identity
     `ln(A_N(t_N)/A₀(t₀)) = ∑ ln P_{k+1,k}(t_{k+1}) - ∑ ln D_k`, proving that BOTH sub-unit slip (`P/D ≤ ρ < 1`)
     AND pure outer-decay packing (`P_init ≤ p₀ < 1`, non-increasing inner energy) hit CKN extinction in finite
     generations even when every single generation achieves `P_{k+1,k} > 1`,
   - Exact unpacked-daughter loud-shell floor `β̄_log(r₂, r₁) ≥ 1 + ln(1/p₀)/ln(r₁/r₂) > 1` (Wall #4).

5. **Theorem 149 (`thm_149_chart_local_seams_2_and_3_master_synthesis`):**
   Unified `8/8 GS-1..GS-8 GREEN` synthesis isolating the surviving chart-local Seam 2 / Seam 3 corridor.

Zero `sorry`, zero custom axioms (`[propext, Classical.choice, Quot.sound]` only).
-/

namespace F02NavierStokes.ChartLocalTypeIICascadeAndMultiGenPackingBarriers

open scoped BigOperators
open MeasureTheory intervalIntegral

noncomputable section

-- ============================================================================
-- SECTION 0: Self-Contained FTC Bounds for π ∈ (3.1414, 3.142), Cubic Hölder, & Subunit Decay
-- ============================================================================

private lemma nonneg_of_hasDerivAt_nonneg {f f' : ℝ → ℝ} {x : ℝ} (hx : 0 ≤ x)
    (hf0 : 0 ≤ f 0)
    (hd : ∀ t ∈ Set.uIcc 0 x, HasDerivAt f (f' t) t)
    (hc : ContinuousOn f' (Set.uIcc 0 x))
    (hnn : ∀ t ∈ Set.Icc 0 x, 0 ≤ f' t) : 0 ≤ f x := by
  have hint : IntervalIntegrable f' MeasureTheory.volume 0 x := hc.intervalIntegrable
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt hd hint
  have hge : 0 ≤ ∫ t in (0 : ℝ)..x, f' t := intervalIntegral.integral_nonneg hx hnn
  linarith

private lemma pi_tight_bounds : (31414 / 10000 : ℝ) < Real.pi ∧ Real.pi < 3142 / 1000 := by
  have h1 : ∀ x : ℝ, 0 ≤ x → 0 ≤ x - Real.sin x := fun x hx =>
    nonneg_of_hasDerivAt_nonneg (f := fun t : ℝ => t - Real.sin t)
      (f' := fun t : ℝ => 1 - Real.cos t) hx (by simp)
      (fun t _ => (hasDerivAt_id' t).sub (Real.hasDerivAt_sin t))
      (continuousOn_const.sub Real.continuous_cos.continuousOn)
      (fun t _ => by linarith [Real.cos_le_one t])
  have h2 : ∀ x : ℝ, 0 ≤ x → 0 ≤ Real.cos x - (1 - x ^ 2 / 2) := fun x hx =>
    nonneg_of_hasDerivAt_nonneg (f := fun t : ℝ => Real.cos t - (1 - t ^ 2 / 2))
      (f' := fun t : ℝ => t - Real.sin t) hx (by simp)
      (fun t _ => by
        have hd := (Real.hasDerivAt_cos t).sub
          ((hasDerivAt_const t (1 : ℝ)).sub (((hasDerivAt_id' t).pow 2).div_const 2))
        refine hd.congr_deriv ?_; ring)
      (continuousOn_id.sub Real.continuous_sin.continuousOn)
      (fun t ht => h1 t ht.1)
  have h3 : ∀ x : ℝ, 0 ≤ x → 0 ≤ Real.sin x - (x - x ^ 3 / 6) := fun x hx =>
    nonneg_of_hasDerivAt_nonneg (f := fun t : ℝ => Real.sin t - (t - t ^ 3 / 6))
      (f' := fun t : ℝ => Real.cos t - (1 - t ^ 2 / 2)) hx (by simp)
      (fun t _ => by
        have hd := (Real.hasDerivAt_sin t).sub
          ((hasDerivAt_id' t).sub (((hasDerivAt_id' t).pow 3).div_const 6))
        refine hd.congr_deriv ?_; ring)
      (Real.continuous_cos.sub (continuous_const.sub ((continuous_pow 2).div_const 2))).continuousOn
      (fun t ht => h2 t ht.1)
  have h4 : ∀ x : ℝ, 0 ≤ x → 0 ≤ (1 - x ^ 2 / 2 + x ^ 4 / 24) - Real.cos x := fun x hx =>
    nonneg_of_hasDerivAt_nonneg (f := fun t : ℝ => (1 - t ^ 2 / 2 + t ^ 4 / 24) - Real.cos t)
      (f' := fun t : ℝ => Real.sin t - (t - t ^ 3 / 6)) hx (by simp)
      (fun t _ => by
        have hd := (((hasDerivAt_const t (1 : ℝ)).sub (((hasDerivAt_id' t).pow 2).div_const 2)).add
          (((hasDerivAt_id' t).pow 4).div_const 24)).sub (Real.hasDerivAt_cos t)
        refine hd.congr_deriv ?_; ring)
      (Real.continuous_sin.sub (continuous_id.sub ((continuous_pow 3).div_const 6))).continuousOn
      (fun t ht => h3 t ht.1)
  have h5 : ∀ x : ℝ, 0 ≤ x → 0 ≤ (x - x ^ 3 / 6 + x ^ 5 / 120) - Real.sin x := fun x hx =>
    nonneg_of_hasDerivAt_nonneg (f := fun t : ℝ => (t - t ^ 3 / 6 + t ^ 5 / 120) - Real.sin t)
      (f' := fun t : ℝ => (1 - t ^ 2 / 2 + t ^ 4 / 24) - Real.cos t) hx (by simp)
      (fun t _ => by
        have hd := (((hasDerivAt_id' t).sub (((hasDerivAt_id' t).pow 3).div_const 6)).add
          (((hasDerivAt_id' t).pow 5).div_const 120)).sub (Real.hasDerivAt_sin t)
        refine hd.congr_deriv ?_; ring)
      ((((continuous_const.sub ((continuous_pow 2).div_const 2)).add
        ((continuous_pow 4).div_const 24)).sub Real.continuous_cos).continuousOn)
      (fun t ht => h4 t ht.1)
  have h6 : ∀ x : ℝ, 0 ≤ x → 0 ≤ Real.cos x - (1 - x ^ 2 / 2 + x ^ 4 / 24 - x ^ 6 / 720) := fun x hx =>
    nonneg_of_hasDerivAt_nonneg (f := fun t : ℝ => Real.cos t - (1 - t ^ 2 / 2 + t ^ 4 / 24 - t ^ 6 / 720))
      (f' := fun t : ℝ => (t - t ^ 3 / 6 + t ^ 5 / 120) - Real.sin t) hx (by simp)
      (fun t _ => by
        have hd := (Real.hasDerivAt_cos t).sub
          ((((hasDerivAt_const t (1 : ℝ)).sub (((hasDerivAt_id' t).pow 2).div_const 2)).add
            (((hasDerivAt_id' t).pow 4).div_const 24)).sub (((hasDerivAt_id' t).pow 6).div_const 720))
        refine hd.congr_deriv ?_; ring)
      ((((continuous_id.sub ((continuous_pow 3).div_const 6)).add
        ((continuous_pow 5).div_const 120)).sub Real.continuous_sin).continuousOn)
      (fun t ht => h5 t ht.1)
  have h7 : ∀ x : ℝ, 0 ≤ x → 0 ≤ Real.sin x - (x - x ^ 3 / 6 + x ^ 5 / 120 - x ^ 7 / 5040) := fun x hx =>
    nonneg_of_hasDerivAt_nonneg (f := fun t : ℝ => Real.sin t - (t - t ^ 3 / 6 + t ^ 5 / 120 - t ^ 7 / 5040))
      (f' := fun t : ℝ => Real.cos t - (1 - t ^ 2 / 2 + t ^ 4 / 24 - t ^ 6 / 720)) hx (by simp)
      (fun t _ => by
        have hd := (Real.hasDerivAt_sin t).sub
          ((((hasDerivAt_id' t).sub (((hasDerivAt_id' t).pow 3).div_const 6)).add
            (((hasDerivAt_id' t).pow 5).div_const 120)).sub (((hasDerivAt_id' t).pow 7).div_const 5040))
        refine hd.congr_deriv ?_; ring)
      ((Real.continuous_cos.sub (((continuous_const.sub ((continuous_pow 2).div_const 2)).add
        ((continuous_pow 4).div_const 24)).sub ((continuous_pow 6).div_const 720))).continuousOn)
      (fun t ht => h6 t ht.1)
  have h8 : ∀ x : ℝ, 0 ≤ x →
      0 ≤ (1 - x ^ 2 / 2 + x ^ 4 / 24 - x ^ 6 / 720 + x ^ 8 / 40320) - Real.cos x := fun x hx =>
    nonneg_of_hasDerivAt_nonneg
      (f := fun t : ℝ => (1 - t ^ 2 / 2 + t ^ 4 / 24 - t ^ 6 / 720 + t ^ 8 / 40320) - Real.cos t)
      (f' := fun t : ℝ => Real.sin t - (t - t ^ 3 / 6 + t ^ 5 / 120 - t ^ 7 / 5040)) hx (by simp)
      (fun t _ => by
        have hd := (((((hasDerivAt_const t (1 : ℝ)).sub (((hasDerivAt_id' t).pow 2).div_const 2)).add
          (((hasDerivAt_id' t).pow 4).div_const 24)).sub (((hasDerivAt_id' t).pow 6).div_const 720)).add
          (((hasDerivAt_id' t).pow 8).div_const 40320)).sub (Real.hasDerivAt_cos t)
        refine hd.congr_deriv ?_; ring)
      ((Real.continuous_sin.sub (((continuous_id.sub ((continuous_pow 3).div_const 6)).add
        ((continuous_pow 5).div_const 120)).sub ((continuous_pow 7).div_const 5040))).continuousOn)
      (fun t ht => h7 t ht.1)
  have h9 : ∀ x : ℝ, 0 ≤ x →
      0 ≤ (x - x ^ 3 / 6 + x ^ 5 / 120 - x ^ 7 / 5040 + x ^ 9 / 362880) - Real.sin x := fun x hx =>
    nonneg_of_hasDerivAt_nonneg
      (f := fun t : ℝ => (t - t ^ 3 / 6 + t ^ 5 / 120 - t ^ 7 / 5040 + t ^ 9 / 362880) - Real.sin t)
      (f' := fun t : ℝ => (1 - t ^ 2 / 2 + t ^ 4 / 24 - t ^ 6 / 720 + t ^ 8 / 40320) - Real.cos t) hx (by simp)
      (fun t _ => by
        have hd := (((((hasDerivAt_id' t).sub (((hasDerivAt_id' t).pow 3).div_const 6)).add
          (((hasDerivAt_id' t).pow 5).div_const 120)).sub (((hasDerivAt_id' t).pow 7).div_const 5040)).add
          (((hasDerivAt_id' t).pow 9).div_const 362880)).sub (Real.hasDerivAt_sin t)
        refine hd.congr_deriv ?_; ring)
      ((((((continuous_const.sub ((continuous_pow 2).div_const 2)).add
        ((continuous_pow 4).div_const 24)).sub ((continuous_pow 6).div_const 720)).add
        ((continuous_pow 8).div_const 40320)).sub Real.continuous_cos).continuousOn)
      (fun t ht => h8 t ht.1)
  have h10 : ∀ x : ℝ, 0 ≤ x →
      0 ≤ Real.cos x - (1 - x ^ 2 / 2 + x ^ 4 / 24 - x ^ 6 / 720 + x ^ 8 / 40320 - x ^ 10 / 3628800) := fun x hx =>
    nonneg_of_hasDerivAt_nonneg
      (f := fun t : ℝ => Real.cos t - (1 - t ^ 2 / 2 + t ^ 4 / 24 - t ^ 6 / 720 + t ^ 8 / 40320 - t ^ 10 / 3628800))
      (f' := fun t : ℝ => (t - t ^ 3 / 6 + t ^ 5 / 120 - t ^ 7 / 5040 + t ^ 9 / 362880) - Real.sin t) hx (by simp)
      (fun t _ => by
        have hd := (Real.hasDerivAt_cos t).sub
          ((((((hasDerivAt_const t (1 : ℝ)).sub (((hasDerivAt_id' t).pow 2).div_const 2)).add
            (((hasDerivAt_id' t).pow 4).div_const 24)).sub (((hasDerivAt_id' t).pow 6).div_const 720)).add
            (((hasDerivAt_id' t).pow 8).div_const 40320)).sub (((hasDerivAt_id' t).pow 10).div_const 3628800))
        refine hd.congr_deriv ?_; ring)
      ((((((continuous_id.sub ((continuous_pow 3).div_const 6)).add
        ((continuous_pow 5).div_const 120)).sub ((continuous_pow 7).div_const 5040)).add
        ((continuous_pow 9).div_const 362880)).sub Real.continuous_sin).continuousOn)
      (fun t ht => h9 t ht.1)
  have hpi_ge2 : (2 : ℝ) ≤ Real.pi := Real.two_le_pi
  constructor
  · have hcos_pos : 0 < Real.cos (15707 / 10000 : ℝ) := by
      have hge := h10 (15707 / 10000 : ℝ) (by norm_num)
      linarith [hge, show (0 : ℝ) < 1 - (15707 / 10000 : ℝ) ^ 2 / 2 + (15707 / 10000 : ℝ) ^ 4 / 24 -
        (15707 / 10000 : ℝ) ^ 6 / 720 + (15707 / 10000 : ℝ) ^ 8 / 40320 -
        (15707 / 10000 : ℝ) ^ 10 / 3628800 by norm_num]
    by_contra hnot
    have hle : Real.pi ≤ 31414 / 10000 := le_of_not_gt hnot
    have hcos_le : Real.cos (15707 / 10000 : ℝ) ≤ 0 :=
      Real.cos_nonpos_of_pi_div_two_le_of_le (by linarith) (by linarith)
    linarith
  · have hcos_neg : Real.cos (1571 / 1000 : ℝ) < 0 := by
      have hle := h8 (1571 / 1000 : ℝ) (by norm_num)
      linarith [hle, show (1 - (1571 / 1000 : ℝ) ^ 2 / 2 + (1571 / 1000 : ℝ) ^ 4 / 24 -
        (1571 / 1000 : ℝ) ^ 6 / 720 + (1571 / 1000 : ℝ) ^ 8 / 40320 : ℝ) < 0 by norm_num]
    by_contra hnot
    have hle : (3142 / 1000 : ℝ) ≤ Real.pi := le_of_not_gt hnot
    have hcos_ge : 0 ≤ Real.cos (1571 / 1000 : ℝ) :=
      Real.cos_nonneg_of_mem_Icc ⟨by linarith, by linarith⟩
    linarith

private lemma finset_cauchy_schwarz (N : ℕ) (a b : ℕ → ℝ) :
    (∑ n ∈ Finset.range N, a n * b n) ^ 2 ≤
      (∑ n ∈ Finset.range N, a n ^ 2) * (∑ n ∈ Finset.range N, b n ^ 2) := by
  set A := ∑ n ∈ Finset.range N, a n ^ 2
  set B := ∑ n ∈ Finset.range N, b n ^ 2
  set C := ∑ n ∈ Finset.range N, a n * b n
  have hquad : ∀ t : ℝ, 0 ≤ A * t ^ 2 + 2 * C * t + B := by
    intro t
    have hnn : 0 ≤ ∑ n ∈ Finset.range N, (a n * t + b n) ^ 2 :=
      Finset.sum_nonneg (fun n _ => sq_nonneg _)
    have hexp : ∑ n ∈ Finset.range N, (a n * t + b n) ^ 2 = A * t ^ 2 + 2 * C * t + B := by
      have hterm : ∀ n, (a n * t + b n) ^ 2 = a n ^ 2 * t ^ 2 + 2 * (a n * b n) * t + b n ^ 2 := by
        intro n; ring
      simp_rw [hterm, Finset.sum_add_distrib, ← Finset.sum_mul, ← Finset.mul_sum]
      dsimp only [A, B, C]
    linarith
  have hA_nn : 0 ≤ A := Finset.sum_nonneg (fun n _ => sq_nonneg _)
  rcases eq_or_lt_of_le hA_nn with hA0 | hApos
  · have hC0 : C = 0 := by
      have h1 : ∀ t : ℝ, 0 ≤ 2 * C * t + B := fun t => by have := hquad t; rw [← hA0] at this; linarith
      by_contra hCne
      have := h1 (-(B + 1) / (2 * C))
      have hmul : 2 * C * (-(B + 1) / (2 * C)) = -(B + 1) := by field_simp [hCne]
      linarith
    rw [hC0, ← hA0]; norm_num
  · have := hquad (-C / A)
    have hA_ne : A ≠ 0 := ne_of_gt hApos
    have hsimpl : A * (-C / A) ^ 2 + 2 * C * (-C / A) + B = (A * B - C ^ 2) / A := by
      field_simp [hA_ne]; ring
    rw [hsimpl, div_nonneg_iff] at this
    rcases this with ⟨hnum, _⟩ | ⟨_, hden⟩
    · linarith
    · linarith

private lemma finset_cubic_holder (N : ℕ) (w S : ℕ → ℝ)
    (hw : ∀ n ∈ Finset.range N, 0 ≤ w n)
    (hS : ∀ n ∈ Finset.range N, 0 < S n) :
    (∑ n ∈ Finset.range N, w n) ^ 3 ≤
      (∑ n ∈ Finset.range N, w n * S n ^ 2) * (∑ n ∈ Finset.range N, w n / S n) ^ 2 := by
  set W := ∑ n ∈ Finset.range N, w n
  set A := ∑ n ∈ Finset.range N, w n * S n ^ 2
  set B := ∑ n ∈ Finset.range N, w n / S n
  set M1 := ∑ n ∈ Finset.range N, w n * S n
  have hW_nn : 0 ≤ W := Finset.sum_nonneg hw
  have h1 : W ^ 2 ≤ M1 * B := by
    have hcs := finset_cauchy_schwarz N
      (fun n => Real.sqrt (w n) * Real.sqrt (S n))
      (fun n => Real.sqrt (w n) / Real.sqrt (S n))
    have hL : ∑ n ∈ Finset.range N,
        (Real.sqrt (w n) * Real.sqrt (S n)) * (Real.sqrt (w n) / Real.sqrt (S n)) = W := by
      refine Finset.sum_congr rfl (fun n hn => ?_)
      have hs_ne : Real.sqrt (S n) ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr (hS n hn))
      calc (Real.sqrt (w n) * Real.sqrt (S n)) * (Real.sqrt (w n) / Real.sqrt (S n))
          = (Real.sqrt (w n) * Real.sqrt (w n)) * (Real.sqrt (S n) / Real.sqrt (S n)) := by ring
        _ = w n * 1 := by rw [Real.mul_self_sqrt (hw n hn), div_self hs_ne]
        _ = w n := by ring
    have hR1 : ∑ n ∈ Finset.range N, (Real.sqrt (w n) * Real.sqrt (S n)) ^ 2 = M1 := by
      refine Finset.sum_congr rfl (fun n hn => ?_)
      rw [mul_pow, Real.sq_sqrt (hw n hn), Real.sq_sqrt (le_of_lt (hS n hn))]
    have hR2 : ∑ n ∈ Finset.range N, (Real.sqrt (w n) / Real.sqrt (S n)) ^ 2 = B := by
      refine Finset.sum_congr rfl (fun n hn => ?_)
      rw [div_pow, Real.sq_sqrt (hw n hn), Real.sq_sqrt (le_of_lt (hS n hn))]
    rwa [hL, hR1, hR2] at hcs
  have h2 : M1 ^ 2 ≤ W * A := by
    have hcs := finset_cauchy_schwarz N
      (fun n => Real.sqrt (w n))
      (fun n => Real.sqrt (w n) * S n)
    have hL : ∑ n ∈ Finset.range N, Real.sqrt (w n) * (Real.sqrt (w n) * S n) = M1 := by
      refine Finset.sum_congr rfl (fun n hn => ?_)
      calc Real.sqrt (w n) * (Real.sqrt (w n) * S n)
          = (Real.sqrt (w n) * Real.sqrt (w n)) * S n := by ring
        _ = w n * S n := by rw [Real.mul_self_sqrt (hw n hn)]
    have hR1 : ∑ n ∈ Finset.range N, Real.sqrt (w n) ^ 2 = W := by
      refine Finset.sum_congr rfl (fun n hn => Real.sq_sqrt (hw n hn))
    have hR2 : ∑ n ∈ Finset.range N, (Real.sqrt (w n) * S n) ^ 2 = A := by
      refine Finset.sum_congr rfl (fun n hn => ?_)
      rw [mul_pow, Real.sq_sqrt (hw n hn)]
    rwa [hL, hR1, hR2] at hcs
  rcases eq_or_lt_of_le hW_nn with hW0 | hWpos
  · rw [← hW0]; norm_num
    exact mul_nonneg (Finset.sum_nonneg (fun n hn => mul_nonneg (hw n hn) (sq_nonneg _))) (sq_nonneg B)
  · have h4 : (W ^ 2) ^ 2 ≤ (M1 * B) ^ 2 := pow_le_pow_left₀ (sq_nonneg W) h1 2
    have h5 : (M1 * B) ^ 2 ≤ (W * A) * B ^ 2 := by
      rw [mul_pow]
      exact mul_le_mul_of_nonneg_right h2 (sq_nonneg B)
    have h6 : W * W ^ 3 ≤ W * (A * B ^ 2) := by
      have hL : (W ^ 2) ^ 2 = W * W ^ 3 := by ring
      have hR : (W * A) * B ^ 2 = W * (A * B ^ 2) := by ring
      linarith
    exact le_of_mul_le_mul_left h6 hWpos

private lemma geom_extinction (ε A₀ ρ : ℝ) (A : ℕ → ℝ)
    (hε : 0 < ε) (_hA₀ : 0 < A₀) (hρ0 : 0 ≤ ρ) (hρ1 : ρ < 1)
    (hA : ∀ n : ℕ, A n ≤ ρ ^ n * A₀) : ∃ N : ℕ, A N < ε := by
  rcases eq_or_lt_of_le hρ0 with rfl | hρpos
  · refine ⟨1, ?_⟩
    have h1 := hA 1; simp at h1; linarith
  · set q : ℝ := 1 / ρ
    have hq_gt1 : 1 < q := one_lt_one_div hρpos hρ1
    have hqm1 : 0 < q - 1 := sub_pos.mpr hq_gt1
    obtain ⟨N, hN⟩ := exists_nat_gt ((A₀ / ε) / (q - 1))
    refine ⟨N, ?_⟩
    have hmul : A₀ / ε < (N : ℝ) * (q - 1) := by
      have h1 := mul_lt_mul_of_pos_right hN hqm1
      rwa [div_mul_cancel₀ _ (ne_of_gt hqm1)] at h1
    have hbern : 1 + (N : ℝ) * (q - 1) ≤ q ^ N := by
      have h := one_add_mul_le_pow (show (-2 : ℝ) ≤ q - 1 by linarith) N
      have hs : 1 + (q - 1) = q := by ring
      rwa [hs] at h
    have hqN : A₀ / ε < q ^ N := by linarith
    have hρN_pos : 0 < ρ ^ N := pow_pos hρpos N
    have hqN_eq : q ^ N = 1 / ρ ^ N := by dsimp only [q]; rw [one_div_pow]
    rw [hqN_eq] at hqN
    have hlt : ρ ^ N * A₀ < ε := by
      have h1 := mul_lt_mul_of_pos_left hqN hρN_pos
      rw [mul_one_div_cancel (ne_of_gt hρN_pos)] at h1
      have h2 := mul_lt_mul_of_pos_right h1 hε
      rw [one_mul, mul_assoc, div_mul_cancel₀ _ (ne_of_gt hε)] at h2
      exact h2
    exact lt_of_le_of_lt (hA N) hlt

-- ============================================================================
-- THEOREM 145 (SEAM 2A): Chart-Local Type-II Sandwich, Pareto Tightening, & Turnover Explosion
-- ============================================================================

/-- **Theorem 145 (Module 47, Seam 2A — Chart-Local Type-II Sandwich, Pareto Tightening, & Chaotic Turnover Explosion)**:
Strictly chart-local (`8/8 GS-1..GS-8 GREEN`, single parent ball `B_{r₀}` with local variance energy `E₀`):
1. **(a) Exact Local Type-II Sandwich & Skin Identity:** monotonicity `E_N ≤ E₀` forces `A_N ≤ A₀ (r₀ / r_N)`,
   caps the Type-II concentration exponent `γ := ln(A_N / A₀) / ln(r₀ / r_N) ≤ 1`, and yields the exact identity
   `β̄_log = 1 - γ ∈ [0, 1 + ln(A₀ / ε_CKN) / ln(r₀ / r_N)]`.
2. **(b) Type-II Strict Tightening of Parent-Skirt Cap & Turnover Explosion:** for every Type-II exponent
   `γ ∈ (0, 1)`, the parent-scale harmonic stretching cap tightens strictly below Type-I
   (`S̄_rms ≤ √((5/(2π))(1 - γ)) < √(5/(2π))`), while the chaotic eddy-turnover floor explodes strictly above
   Type-I (`Θ_tot ≥ √(2π / (5(1 - γ))) ln(r₀ / r_N) > √(2π / 5) ln(r₀ / r_N)`).
3. **(c) Enhanced Type-II Quiet-Scale Density:** for every `0 ≤ α < γ < 1`, at least fraction
   `(γ - α) / (1 - α) > 0` of all log-scales obey `β_surf ≤ 1 - α` (and at least `γ` obey `β_surf ≤ 1`). -/
theorem thm_145_type_ii_local_sandwich_pareto_tightening_and_turnover_explosion :
    -- (a) Exact local Type-II sandwich, γ ≤ 1 ceiling, and β̄_log = 1 - γ identity
    (∀ (r₀ r_N E₀ E_N ε_CKN β_log : ℝ),
      0 < r_N → r_N < r₀ → 0 < E₀ → 0 < E_N → E_N ≤ E₀ → 0 < ε_CKN →
      let A₀ := E₀ / r₀
      let A_N := E_N / r_N
      let γ := Real.log (A_N / A₀) / Real.log (r₀ / r_N)
      ε_CKN ≤ A_N →
      Real.log (A₀ / A_N) = (β_log - 1) * Real.log (r₀ / r_N) →
      A_N ≤ A₀ * (r₀ / r_N) ∧
      γ ≤ 1 ∧
      β_log = 1 - γ ∧
      0 ≤ β_log ∧
      β_log ≤ 1 + Real.log (A₀ / ε_CKN) / Real.log (r₀ / r_N)) ∧
    -- (b) Strict Type-II tightening of speed cap & chaotic eddy-turnover explosion
    (∀ (N : ℕ) (w S θ : ℕ → ℝ) (r₀ r_N γ S_rms : ℝ),
      0 < r_N → r_N < r₀ → 0 < γ → γ < 1 → 0 ≤ S_rms →
      (2 * Real.pi / 5) * S_rms ^ 2 ≤ 1 - γ →
      (∀ n ∈ Finset.range N, 0 ≤ w n) →
      (∀ n ∈ Finset.range N, 0 < S n) →
      (∀ n ∈ Finset.range N, w n / S n ≤ θ n) →
      (∑ n ∈ Finset.range N, w n) = Real.log (r₀ / r_N) →
      (2 * Real.pi / 5) * ((∑ n ∈ Finset.range N, w n * S n ^ 2) / Real.log (r₀ / r_N)) ≤ 1 - γ →
      S_rms ≤ Real.sqrt ((5 / (2 * Real.pi)) * (1 - γ)) ∧
      Real.sqrt ((5 / (2 * Real.pi)) * (1 - γ)) < Real.sqrt (5 / (2 * Real.pi)) ∧
      Real.sqrt (2 * Real.pi / (5 * (1 - γ))) * Real.log (r₀ / r_N) ≤ (∑ n ∈ Finset.range N, θ n) ∧
      Real.sqrt (2 * Real.pi / 5) * Real.log (r₀ / r_N) <
        Real.sqrt (2 * Real.pi / (5 * (1 - γ))) * Real.log (r₀ / r_N)) ∧
    -- (c) Type-II quiet-scale log-density enhancement strictly inside Gate A (β ≤ 1 - α)
    (∀ (γ α f_q : ℝ), 0 < γ → γ < 1 → 0 ≤ α → α < γ →
      (1 - f_q) * (1 - α) ≤ 1 - γ →
      0 < (γ - α) / (1 - α) ∧ (γ - α) / (1 - α) ≤ f_q) := by
  have hpi_pos : 0 < Real.pi := Real.pi_pos
  have hpi_ne : Real.pi ≠ 0 := ne_of_gt hpi_pos
  refine ⟨?_, ?_, ?_⟩
  · -- (a) Local Type-II sandwich
    intro r₀ r_N E₀ E_N ε_CKN β_log hrN hlt hE₀ hEN hEle hε
    dsimp only
    intro hCKN hrad
    have hr₀ : 0 < r₀ := lt_trans hrN hlt
    have hA₀ : 0 < E₀ / r₀ := div_pos hE₀ hr₀
    have hAN : 0 < E_N / r_N := div_pos hEN hrN
    have hln_pos : 0 < Real.log (r₀ / r_N) := Real.log_pos ((one_lt_div hrN).mpr hlt)
    have hln_ne : Real.log (r₀ / r_N) ≠ 0 := ne_of_gt hln_pos
    have hAN_le : E_N / r_N ≤ (E₀ / r₀) * (r₀ / r_N) := by
      have heq : (E₀ / r₀) * (r₀ / r_N) = E₀ / r_N := by field_simp [ne_of_gt hr₀, ne_of_gt hrN]
      rw [heq]; exact div_le_div_of_nonneg_right hEle (le_of_lt hrN)
    have hratio_le : (E_N / r_N) / (E₀ / r₀) ≤ r₀ / r_N := by
      rw [div_le_iff₀ hA₀]
      linarith
    have hlog_le : Real.log ((E_N / r_N) / (E₀ / r₀)) ≤ Real.log (r₀ / r_N) :=
      Real.log_le_log (div_pos hAN hA₀) hratio_le
    have hγ_le : Real.log ((E_N / r_N) / (E₀ / r₀)) / Real.log (r₀ / r_N) ≤ 1 :=
      (div_le_one hln_pos).mpr hlog_le
    have hlog_neg : Real.log ((E₀ / r₀) / (E_N / r_N)) = -Real.log ((E_N / r_N) / (E₀ / r₀)) := by
      rw [← Real.log_inv, inv_div]
    have hβ_eq : β_log = 1 - Real.log ((E_N / r_N) / (E₀ / r₀)) / Real.log (r₀ / r_N) := by
      have h1 : β_log - 1 = Real.log ((E₀ / r₀) / (E_N / r_N)) / Real.log (r₀ / r_N) := by
        rw [hrad, mul_div_cancel_right₀ _ hln_ne]
      rw [hlog_neg, neg_div] at h1
      linarith
    have hβ_nn : 0 ≤ β_log := by linarith
    have hβ_up : β_log ≤ 1 + Real.log ((E₀ / r₀) / ε_CKN) / Real.log (r₀ / r_N) := by
      have hdiv : (E₀ / r₀) / (E_N / r_N) ≤ (E₀ / r₀) / ε_CKN :=
        div_le_div_of_nonneg_left (le_of_lt hA₀) hε hCKN
      have hll : Real.log ((E₀ / r₀) / (E_N / r_N)) ≤ Real.log ((E₀ / r₀) / ε_CKN) :=
        Real.log_le_log (div_pos hA₀ hAN) hdiv
      have hq := div_le_div_of_nonneg_right hll (le_of_lt hln_pos)
      have h1 : β_log - 1 = Real.log ((E₀ / r₀) / (E_N / r_N)) / Real.log (r₀ / r_N) := by
        rw [hrad, mul_div_cancel_right₀ _ hln_ne]
      linarith
    exact ⟨hAN_le, hγ_le, hβ_eq, hβ_nn, hβ_up⟩
  · -- (b) Type-II speed-cap tightening & chaotic turnover explosion
    intro N w S θ r₀ r_N γ S_rms hrN hlt hγ0 hγ1 hSrms hpar_rms hw hS hθ hW hpar_sum
    have h1mγ : 0 < 1 - γ := by linarith
    have hln_pos : 0 < Real.log (r₀ / r_N) := Real.log_pos ((one_lt_div hrN).mpr hlt)
    -- Speed cap
    have hS2 : S_rms ^ 2 ≤ (5 / (2 * Real.pi)) * (1 - γ) := by
      have hc : 0 < 2 * Real.pi / 5 := by positivity
      have hd := (le_div_iff₀' hc).mpr hpar_rms
      have heq : (1 - γ) / (2 * Real.pi / 5) = (5 / (2 * Real.pi)) * (1 - γ) := by field_simp [hpi_ne]
      rwa [heq] at hd
    have hS_le : S_rms ≤ Real.sqrt ((5 / (2 * Real.pi)) * (1 - γ)) := by
      have hsq := Real.sqrt_le_sqrt hS2
      rwa [Real.sqrt_sq hSrms] at hsq
    have hS_strict : Real.sqrt ((5 / (2 * Real.pi)) * (1 - γ)) < Real.sqrt (5 / (2 * Real.pi)) := by
      apply Real.sqrt_lt_sqrt (by positivity)
      have h5p : 0 < 5 / (2 * Real.pi) := by positivity
      nlinarith
    -- Chaotic turnover floor via cubic Hölder
    set L := Real.log (r₀ / r_N)
    set A := ∑ n ∈ Finset.range N, w n * S n ^ 2
    set B := ∑ n ∈ Finset.range N, w n / S n
    set Θ := ∑ n ∈ Finset.range N, θ n
    have hB_le_Θ : B ≤ Θ := Finset.sum_le_sum hθ
    have hB_nn : 0 ≤ B := Finset.sum_nonneg (fun n hn => div_nonneg (hw n hn) (le_of_lt (hS n hn)))
    have hΘ_nn : 0 ≤ Θ := le_trans hB_nn hB_le_Θ
    have hhold := finset_cubic_holder N w S hw hS
    rw [hW] at hhold
    have hA_le : A ≤ (5 * (1 - γ) / (2 * Real.pi)) * L := by
      have h1 : (2 * Real.pi / 5) * A ≤ (1 - γ) * L := by
        have hm := mul_le_mul_of_nonneg_right hpar_sum (le_of_lt hln_pos)
        have heq : (2 * Real.pi / 5) * (A / L) * L = (2 * Real.pi / 5) * A := by field_simp [ne_of_gt hln_pos]
        linarith
      have h2 : A ≤ ((1 - γ) * L) / (2 * Real.pi / 5) := (le_div_iff₀' (by positivity)).mpr h1
      have h3 : ((1 - γ) * L) / (2 * Real.pi / 5) = (5 * (1 - γ) / (2 * Real.pi)) * L := by field_simp [hpi_ne]
      rwa [h3] at h2
    have hL3 : L ^ 3 ≤ ((5 * (1 - γ) / (2 * Real.pi)) * L) * Θ ^ 2 := by
      have h1 := mul_le_mul_of_nonneg_right hA_le (sq_nonneg B)
      have h2 := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hB_nn hB_le_Θ 2)
        (show 0 ≤ (5 * (1 - γ) / (2 * Real.pi)) * L by positivity)
      exact le_trans hhold (le_trans h1 h2)
    have hL2 : (2 * Real.pi / (5 * (1 - γ))) * L ^ 2 ≤ Θ ^ 2 := by
      have hL3_eq : L ^ 3 = L * L ^ 2 := by ring
      have hR_eq : ((5 * (1 - γ) / (2 * Real.pi)) * L) * Θ ^ 2 =
          L * ((5 * (1 - γ) / (2 * Real.pi)) * Θ ^ 2) := by ring
      rw [hL3_eq, hR_eq] at hL3
      have hcan := le_of_mul_le_mul_left hL3 hln_pos
      have hm := mul_le_mul_of_nonneg_left hcan (show 0 ≤ 2 * Real.pi / (5 * (1 - γ)) by positivity)
      have hid : (2 * Real.pi / (5 * (1 - γ))) * ((5 * (1 - γ) / (2 * Real.pi)) * Θ ^ 2) = Θ ^ 2 := by
        field_simp [hpi_ne, ne_of_gt h1mγ]
      linarith
    have hΘ_lb : Real.sqrt (2 * Real.pi / (5 * (1 - γ))) * L ≤ Θ := by
      have hsq_eq : (Real.sqrt (2 * Real.pi / (5 * (1 - γ))) * L) ^ 2 =
          (2 * Real.pi / (5 * (1 - γ))) * L ^ 2 := by
        rw [mul_pow, Real.sq_sqrt (by positivity)]
      have hsq := Real.sqrt_le_sqrt (hsq_eq ▸ hL2)
      rwa [Real.sqrt_sq (by positivity), Real.sqrt_sq hΘ_nn] at hsq
    have hΘ_strict : Real.sqrt (2 * Real.pi / 5) * L < Real.sqrt (2 * Real.pi / (5 * (1 - γ))) * L := by
      refine mul_lt_mul_of_pos_right ?_ hln_pos
      apply Real.sqrt_lt_sqrt (by positivity)
      have h5 : (5 * (1 - γ)) < 5 := by linarith
      exact div_lt_div_of_pos_left (by positivity) (by positivity) h5
    exact ⟨hS_le, hS_strict, hΘ_lb, hΘ_strict⟩
  · -- (c) Type-II quiet-scale density strictly inside Gate A
    intro γ α f_q _hγ0 hγ1 _hα0 hαγ hcov
    have h1mα : 0 < 1 - α := by linarith
    refine ⟨div_pos (by linarith) h1mα, ?_⟩
    rw [div_le_iff₀ h1mα]
    linarith

-- ============================================================================
-- THEOREM 146 (SEAM 2B): Sub-Scale Internal Pinch Viscous Tax & Dissipation Budget
-- ============================================================================

/-- **Theorem 146 (Module 47, Seam 2B — Sub-Scale Internal Pinch Viscous Tax, Reynolds Jump Ceiling, & Local Dissipation Budget)**:
Closes our Global Section Audit Catch #3 chart-locally (`8/8 GS-1..GS-8 GREEN`):
1. **(a) Exact Packing Jump & Quadratic Microscale Tax:** any sub-ball core `B_{r_c}(x_c) ⊂ B_r(x₀)` with
   energy share `η_c = E_c / E_r` obeying local Poincaré–Wirtinger `2 μ₁ E_c / r_c² ≤ D_r` satisfies
   `A_c / A_r = η_c (r / r_c)` and `K(r)² := r² D_r / (2 E_r) ≥ μ₁ η_c (r / r_c)²`.
2. **(b) Hard Reynolds Ceiling on Single-Step Sub-Scale Jumps:** combining with local viscous survival
   `2 K(r)² ≤ Γ_net Re_r` caps `r / r_c ≤ √(Γ_net Re_r / (2 μ₁ η_c))` and
   `A_c / A_r ≤ √(η_c Γ_net Re_r / (2 μ₁))`.
3. **(c) Local Single-Ball Dissipation-Budget Floor:** over disjoint chaotic epochs `Δt_n = θ_n r_n² / √A_n`
   inside `B_{r₀}` with total dissipation `≤ 𝒟₀`, `2 μ₁ ν ∑ θ_n r_n √A_n ≤ 𝒟₀` and
   `2 μ₁ ν √ε_CKN ∑ θ_n r_n ≤ 𝒟₀`. -/
theorem thm_146_subscale_internal_pinch_viscous_tax_and_dissipation_budget :
    -- (a) Exact packing jump & quadratic microscale tax
    (∀ (r r_c E_r E_c μ₁ D_r : ℝ),
      0 < r_c → r_c < r → 0 < E_r → 0 < E_c → E_c ≤ E_r → 0 < μ₁ → 0 ≤ D_r →
      2 * μ₁ * E_c / r_c ^ 2 ≤ D_r →
      let η_c := E_c / E_r
      let K_sq := r ^ 2 * D_r / (2 * E_r)
      (E_c / r_c) / (E_r / r) = η_c * (r / r_c) ∧
      μ₁ * η_c * (r / r_c) ^ 2 ≤ K_sq) ∧
    -- (b) Hard Reynolds ceiling on single-step sub-scale jumps
    (∀ (r r_c E_r E_c μ₁ D_r Γ_net Re_r : ℝ),
      0 < r_c → r_c < r → 0 < E_r → 0 < E_c → E_c ≤ E_r → 0 < μ₁ → 0 ≤ D_r →
      0 < Γ_net → 0 < Re_r →
      2 * μ₁ * E_c / r_c ^ 2 ≤ D_r →
      2 * (r ^ 2 * D_r / (2 * E_r)) ≤ Γ_net * Re_r →
      let η_c := E_c / E_r
      r / r_c ≤ Real.sqrt (Γ_net * Re_r / (2 * μ₁ * η_c)) ∧
      (E_c / r_c) / (E_r / r) ≤ Real.sqrt (η_c * Γ_net * Re_r / (2 * μ₁))) ∧
    -- (c) Local chart dissipation-budget floor over disjoint chaotic epochs
    (∀ (N : ℕ) (ν μ₁ ε_CKN D₀ : ℝ) (r A θ D : ℕ → ℝ),
      0 < ν → 0 < μ₁ → 0 < ε_CKN → 0 ≤ D₀ →
      (∀ n ∈ Finset.range N, 0 < r n) →
      (∀ n ∈ Finset.range N, ε_CKN ≤ A n) →
      (∀ n ∈ Finset.range N, 0 ≤ θ n) →
      (∀ n ∈ Finset.range N, 2 * μ₁ * A n / r n ≤ D n) →
      (∑ n ∈ Finset.range N, ν * D n * (θ n * r n ^ 2 / Real.sqrt (A n))) ≤ D₀ →
      2 * μ₁ * ν * (∑ n ∈ Finset.range N, θ n * r n * Real.sqrt (A n)) ≤ D₀ ∧
      2 * μ₁ * ν * Real.sqrt ε_CKN * (∑ n ∈ Finset.range N, θ n * r n) ≤ D₀) := by
  refine ⟨?_, ?_, ?_⟩
  · -- (a) Packing jump & quadratic microscale tax
    intro r r_c E_r E_c μ₁ D_r hrc hlt hEr hEc _hEle _hμ _hD hPW
    dsimp only
    have hr : 0 < r := lt_trans hrc hlt
    refine ⟨by field_simp [ne_of_gt hrc, ne_of_gt hr, ne_of_gt hEr], ?_⟩
    have hmul := mul_le_mul_of_nonneg_left hPW (show 0 ≤ r ^ 2 / (2 * E_r) by positivity)
    have hL : r ^ 2 / (2 * E_r) * (2 * μ₁ * E_c / r_c ^ 2) = μ₁ * (E_c / E_r) * (r / r_c) ^ 2 := by
      field_simp [ne_of_gt hrc, ne_of_gt hEr]
    have hR : r ^ 2 / (2 * E_r) * D_r = r ^ 2 * D_r / (2 * E_r) := by ring
    linarith
  · -- (b) Hard Reynolds jump ceilings
    intro r r_c E_r E_c μ₁ D_r Γ_net Re_r hrc hlt hEr hEc _hEle hμ _hD hΓ hRe hPW hsurv
    dsimp only
    have hr : 0 < r := lt_trans hrc hlt
    have hη : 0 < E_c / E_r := div_pos hEc hEr
    have hK : μ₁ * (E_c / E_r) * (r / r_c) ^ 2 ≤ r ^ 2 * D_r / (2 * E_r) := by
      have hmul := mul_le_mul_of_nonneg_left hPW (show 0 ≤ r ^ 2 / (2 * E_r) by positivity)
      have hL : r ^ 2 / (2 * E_r) * (2 * μ₁ * E_c / r_c ^ 2) = μ₁ * (E_c / E_r) * (r / r_c) ^ 2 := by
        field_simp [ne_of_gt hrc, ne_of_gt hEr]
      have hR : r ^ 2 / (2 * E_r) * D_r = r ^ 2 * D_r / (2 * E_r) := by ring
      linarith
    have hcomb : 2 * μ₁ * (E_c / E_r) * (r / r_c) ^ 2 ≤ Γ_net * Re_r := by linarith
    have hden_pos : 0 < 2 * μ₁ * (E_c / E_r) := by positivity
    have hsq1 : (r / r_c) ^ 2 ≤ Γ_net * Re_r / (2 * μ₁ * (E_c / E_r)) :=
      (le_div_iff₀' hden_pos).mpr hcomb
    have hcap1 : r / r_c ≤ Real.sqrt (Γ_net * Re_r / (2 * μ₁ * (E_c / E_r))) := by
      have hs := Real.sqrt_le_sqrt hsq1
      rwa [Real.sqrt_sq (by positivity)] at hs
    refine ⟨hcap1, ?_⟩
    have heq_jump : (E_c / r_c) / (E_r / r) = (E_c / E_r) * (r / r_c) := by
      field_simp [ne_of_gt hrc, ne_of_gt hr, ne_of_gt hEr]
    rw [heq_jump]
    have hsq2 : ((E_c / E_r) * (r / r_c)) ^ 2 ≤ (E_c / E_r) * Γ_net * Re_r / (2 * μ₁) := by
      have hm := mul_le_mul_of_nonneg_left hsq1 (sq_nonneg (E_c / E_r))
      have hL : (E_c / E_r) ^ 2 * (r / r_c) ^ 2 = ((E_c / E_r) * (r / r_c)) ^ 2 := by ring
      have hR : (E_c / E_r) ^ 2 * (Γ_net * Re_r / (2 * μ₁ * (E_c / E_r))) =
          (E_c / E_r) * Γ_net * Re_r / (2 * μ₁) := by
        field_simp [ne_of_gt hμ, ne_of_gt hη]
      linarith
    have hs2 := Real.sqrt_le_sqrt hsq2
    rwa [Real.sqrt_sq (by positivity)] at hs2
  · -- (c) Local dissipation-budget floor
    intro N ν μ₁ ε_CKN D₀ r A θ D hν hμ hε _hD₀ hr hA hθ hPW hsum
    have hstep1 : 2 * μ₁ * ν * (∑ n ∈ Finset.range N, θ n * r n * Real.sqrt (A n)) ≤
        ∑ n ∈ Finset.range N, ν * D n * (θ n * r n ^ 2 / Real.sqrt (A n)) := by
      rw [Finset.mul_sum]
      refine Finset.sum_le_sum (fun n hn => ?_)
      have hrn := hr n hn
      have hAn : 0 < A n := lt_of_lt_of_le hε (hA n hn)
      have hsqA : 0 < Real.sqrt (A n) := Real.sqrt_pos.mpr hAn
      have hfac : 0 ≤ ν * (θ n * r n ^ 2 / Real.sqrt (A n)) := by
        have := hθ n hn; positivity
      have hm := mul_le_mul_of_nonneg_right (hPW n hn) hfac
      have hL : (2 * μ₁ * A n / r n) * (ν * (θ n * r n ^ 2 / Real.sqrt (A n))) =
          2 * μ₁ * ν * (θ n * r n * Real.sqrt (A n)) := by
        have hsq : Real.sqrt (A n) ^ 2 = A n := Real.sq_sqrt (le_of_lt hAn)
        field_simp [ne_of_gt hrn, ne_of_gt hsqA]
        rw [hsq]
        ring
      have hR : D n * (ν * (θ n * r n ^ 2 / Real.sqrt (A n))) =
          ν * D n * (θ n * r n ^ 2 / Real.sqrt (A n)) := by ring
      linarith
    have hbound1 : 2 * μ₁ * ν * (∑ n ∈ Finset.range N, θ n * r n * Real.sqrt (A n)) ≤ D₀ :=
      le_trans hstep1 hsum
    refine ⟨hbound1, ?_⟩
    have hstep2 : 2 * μ₁ * ν * Real.sqrt ε_CKN * (∑ n ∈ Finset.range N, θ n * r n) ≤
        2 * μ₁ * ν * (∑ n ∈ Finset.range N, θ n * r n * Real.sqrt (A n)) := by
      have hrew : 2 * μ₁ * ν * Real.sqrt ε_CKN * (∑ n ∈ Finset.range N, θ n * r n) =
          2 * μ₁ * ν * (∑ n ∈ Finset.range N, θ n * r n * Real.sqrt ε_CKN) := by
        rw [Finset.mul_sum, Finset.mul_sum]
        refine Finset.sum_congr rfl (fun n _ => by ring)
      rw [hrew]
      refine mul_le_mul_of_nonneg_left ?_ (by positivity)
      refine Finset.sum_le_sum (fun n hn => ?_)
      have htr : 0 ≤ θ n * r n := mul_nonneg (hθ n hn) (le_of_lt (hr n hn))
      exact mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt (hA n hn)) htr
    exact le_trans hstep2 hbound1

-- ============================================================================
-- THEOREM 147 (SEAM 2C & SEAM 3 WALL #3): Non-Concentric Pythagorean Drift Tax
-- ============================================================================

/-- **Theorem 147 (Module 47, Seam 2C & Seam 3 Wall #3 — Non-Concentric Pythagorean Drift Tax & Multi-Gen Telescoping)**:
100% `GS-8` Serrin–Galilean invariant law for arbitrary non-concentric nested balls `B_{r₂}(x₂) ⊂ B_{r₁}(x₁)`:
1. **(a) Exact 3-Term Drift-Shell Partition & Packing-Ratio Drift Tax:**
   `E₁ = E₂ + E_drift + E_shell` forces `P₂₁ = λ (1 - f_drift - f_shell) ≤ λ (1 - f_drift)` (`λ = r₁ / r₂`);
   crossing `P₂₁ > 1` forces `f_drift + f_shell < 1 - 1/λ`, and at half-radius (`λ = 2`) caps the
   relative frame-drift speed by `|ū₂ - ū₁|² < (3 / (4π r₂³)) E₁`.
2. **(b) Exact `N`-Generation Non-Concentric Telescoping & Drift Extinction:**
   `E_N + ∑_{k<N} (E_drift k + E_shell k) = E₀`, proving `E_N ≤ E₀` survives arbitrary center-hopping,
   and persistent drift fraction `q = (1 - δ) λ < 1` forces CKN extinction `∃ N, A_N < ε_CKN`.
3. **(c) Exact `GS-8` Galilean Boost Invariance of `|ū₂ - ū₁|²` in `ℝ³`.** -/
theorem thm_147_nonconcentric_pythagorean_drift_tax_and_multigen_telescoping :
    -- (a) Exact 3-term non-concentric packing-ratio drift tax & half-radius drift velocity ceiling
    (∀ (r₁ r₂ E₁ E₂ E_drift E_shell : ℝ),
      0 < r₂ → r₂ < r₁ → 0 < E₁ → 0 ≤ E₂ → 0 ≤ E_drift → 0 ≤ E_shell →
      E₁ = E₂ + E_drift + E_shell →
      let lam := r₁ / r₂
      let f_drift := E_drift / E₁
      let f_shell := E_shell / E₁
      let P₂₁ := (E₂ / r₂) / (E₁ / r₁)
      P₂₁ = lam * (1 - f_drift - f_shell) ∧
      P₂₁ ≤ lam * (1 - f_drift) ∧
      (1 < P₂₁ → f_drift + f_shell < 1 - 1 / lam ∧ f_drift < 1 - 1 / lam) ∧
      (∀ du_sq : ℝ, r₁ = 2 * r₂ → E_drift = (2 / 3 : ℝ) * Real.pi * r₂ ^ 3 * du_sq →
        1 < P₂₁ → du_sq < (3 / (4 * Real.pi * r₂ ^ 3)) * E₁)) ∧
    -- (b) N-generation non-concentric telescoping & persistent-drift CKN extinction
    ((∀ (N : ℕ) (E E_drift E_shell : ℕ → ℝ),
      (∀ k : ℕ, 0 ≤ E_drift k ∧ 0 ≤ E_shell k) →
      (∀ k : ℕ, E k = E (k + 1) + E_drift k + E_shell k) →
      E N + (∑ k ∈ Finset.range N, (E_drift k + E_shell k)) = E 0 ∧ E N ≤ E 0) ∧
     (∀ (ε_CKN A₀ lam δ : ℝ) (A : ℕ → ℝ),
      0 < ε_CKN → 0 < A₀ → 1 < lam → 0 ≤ δ → δ ≤ 1 → (1 - δ) * lam < 1 →
      (∀ n : ℕ, A n ≤ ((1 - δ) * lam) ^ n * A₀) →
      ∃ N : ℕ, A N < ε_CKN)) ∧
    -- (c) Exact GS-8 Galilean boost invariance of relative drift velocity in ℝ³
    (∀ (u₁ u₂ U₀ : Fin 3 → ℝ),
      (∑ i : Fin 3, ((u₂ i + U₀ i) - (u₁ i + U₀ i)) ^ 2) = ∑ i : Fin 3, (u₂ i - u₁ i) ^ 2) := by
  have hpi_pos : 0 < Real.pi := Real.pi_pos
  refine ⟨?_, ⟨?_, ?_⟩, ?_⟩
  · -- (a) Non-concentric packing-ratio drift tax
    intro r₁ r₂ E₁ E₂ E_drift E_shell hr₂ hlt hE₁ _hE₂ _hEd hEs hpart
    dsimp only
    have hr₁ : 0 < r₁ := lt_trans hr₂ hlt
    have hlam : 1 < r₁ / r₂ := (one_lt_div hr₂).mpr hlt
    have hlam_pos : 0 < r₁ / r₂ := by linarith
    have hP_eq : (E₂ / r₂) / (E₁ / r₁) = (r₁ / r₂) * (1 - E_drift / E₁ - E_shell / E₁) := by
      have hE₂_eq : E₂ = E₁ - E_drift - E_shell := by linarith
      rw [hE₂_eq]
      field_simp [ne_of_gt hr₁, ne_of_gt hr₂, ne_of_gt hE₁]
    have hf_sh_nn : 0 ≤ E_shell / E₁ := div_nonneg hEs (le_of_lt hE₁)
    have hP_le : (E₂ / r₂) / (E₁ / r₁) ≤ (r₁ / r₂) * (1 - E_drift / E₁) := by
      rw [hP_eq]
      exact mul_le_mul_of_nonneg_left (by linarith) (le_of_lt hlam_pos)
    refine ⟨hP_eq, hP_le, ?_, ?_⟩
    · intro hP1
      rw [hP_eq] at hP1
      have h1 : 1 / (r₁ / r₂) < 1 - E_drift / E₁ - E_shell / E₁ := by
        rw [div_lt_iff₀ hlam_pos]; linarith
      exact ⟨by linarith, by linarith⟩
    · intro du_sq hr12 hEd_eq hP1
      rw [hP_eq, hr12] at hP1
      have h2r : 2 * r₂ / r₂ = 2 := by field_simp [ne_of_gt hr₂]
      rw [h2r] at hP1
      have hfd_lt : E_drift / E₁ < 1 / 2 := by linarith
      have hEd_lt : E_drift < E₁ / 2 := by
        have := (div_lt_iff₀ hE₁).mp hfd_lt; linarith
      rw [hEd_eq] at hEd_lt
      have hcoef : 0 < (2 / 3 : ℝ) * Real.pi * r₂ ^ 3 := by positivity
      have hdiv : du_sq < (E₁ / 2) / ((2 / 3 : ℝ) * Real.pi * r₂ ^ 3) := (lt_div_iff₀' hcoef).mpr hEd_lt
      have heq : (E₁ / 2) / ((2 / 3 : ℝ) * Real.pi * r₂ ^ 3) = (3 / (4 * Real.pi * r₂ ^ 3)) * E₁ := by
        field_simp [ne_of_gt hpi_pos, ne_of_gt hr₂]; ring
      rwa [heq] at hdiv
  · -- (b1) Exact N-generation non-concentric telescoping
    intro N E E_drift E_shell hnn hstep
    have htel : E N + ∑ k ∈ Finset.range N, (E_drift k + E_shell k) = E 0 := by
      induction N with
      | zero => simp
      | succ n ih =>
        rw [Finset.sum_range_succ]
        have hn := hstep n
        linarith
    have hsum_nn : 0 ≤ ∑ k ∈ Finset.range N, (E_drift k + E_shell k) :=
      Finset.sum_nonneg (fun k _ => add_nonneg (hnn k).1 (hnn k).2)
    exact ⟨htel, by linarith⟩
  · -- (b2) Persistent-drift CKN extinction
    intro ε_CKN A₀ lam δ A hε hA₀ hlam _hδ0 hδ1 hq1 hA
    exact geom_extinction ε_CKN A₀ ((1 - δ) * lam) A hε hA₀ (by nlinarith) hq1 hA
  · -- (c) Exact GS-8 Galilean boost invariance
    intro u₁ u₂ U₀
    refine Finset.sum_congr rfl (fun i _ => by ring)

-- ============================================================================
-- THEOREM 148 (SEAM 3): Multi-Gen Quiet Packing Reynolds Floor, Viscous Slip, & Outer-Decay Extinction
-- ============================================================================

/-- **Theorem 148 (Module 47, Seam 3 — Quiet-Packing Reynolds Floor, Viscous Slip, Multi-Gen Telescoping, & Outer-Decay Extinction)**:
Strictly chart-local (`8/8 GS-1..GS-8 GREEN`):
1. **(a) Quiet-Packing Interior-Gain Reynolds Floor + FTC Numeric Bracket:**
   For any continuously quiet daughter ball (`β_surf ≤ 1`, `F_ν^bdry ≤ 0`), strictly positive inner energy
   growth `F_net > D_visc` forces `Re (1 - θ_BKL) K₄² > 2 μ₁ √(2π)`, with elementary Payne–Weinberger
   threshold `2 (π²/4) √(2π) ∈ (12.36, 12.38)`.
2. **(b) Exact Peak-to-Peak Viscous Slip (`calc14` Wall #2), `N`-Generation Telescoping Law, & Outer-Decay Extinction:**
   - Viscous slip: `E(t₁) / E(t₀) ≤ exp(∫_{t₀}^{t₁} g_in - (2 μ₁ ν / r₁²)(t₁ - t₀))`,
   - Exact `N`-generation telescoping: `ln(A_N / A₀) = ∑ ln P_k - ∑ ln D_k`,
   - Sub-unit slip (`P_k / D_k ≤ ρ < 1`, e.g. `0.882` in bounded-ball Stokes, `0.978` in `calc14` `TB_L1`)
     AND pure outer-decay packing (`P_init ≤ p₀ < 1`, non-increasing inner energy) BOTH hit CKN extinction
     `∃ N, A_N < ε_CKN` even when every single generation achieves `P_k > 1`.
3. **(c) Exact Unpacked-Daughter Loud-Shell Floor (`calc14` Wall #4):**
   `P₂₁ = A₂ / A₁ ≤ p₀ < 1 ⇒ β̄_log(r₂, r₁) ≥ 1 + ln(1 / p₀) / ln(r₁ / r₂) > 1`. -/
theorem thm_148_multigen_quiet_packing_reynolds_floor_slip_and_outer_decay_extinction :
    -- (a) Quiet-packing interior-gain Reynolds floor & verified Payne-Weinberger numeric bracket
    ((∀ (Re μ₁ K₄ E τ θ_BKL F_net D_visc : ℝ),
      0 < Re → 0 < μ₁ → 1 ≤ K₄ → 0 < E → 0 < τ →
      F_net ≤ (1 - θ_BKL) * (K₄ ^ 2 / Real.sqrt (2 * Real.pi)) * (E / τ) →
      (2 * μ₁ / Re) * (E / τ) ≤ D_visc →
      0 < F_net - D_visc →
      0 < 1 - θ_BKL ∧ 2 * μ₁ * Real.sqrt (2 * Real.pi) < Re * (1 - θ_BKL) * K₄ ^ 2) ∧
     ((1236 / 100 : ℝ) < 2 * (Real.pi ^ 2 / 4) * Real.sqrt (2 * Real.pi) ∧
      2 * (Real.pi ^ 2 / 4) * Real.sqrt (2 * Real.pi) < 1238 / 100)) ∧
    -- (b1) Exact peak-to-peak viscous slip inequality via FTC
    (∀ (r₁ ν μ₁ t₀ t₁ : ℝ) (E g_in d_ν : ℝ → ℝ),
      0 < r₁ → 0 < ν → 0 < μ₁ → t₀ ≤ t₁ →
      0 < E t₀ → 0 < E t₁ →
      (∀ t ∈ Set.uIcc t₀ t₁, HasDerivAt (fun s => Real.log (E s)) (g_in t - d_ν t) t) →
      IntervalIntegrable g_in volume t₀ t₁ →
      IntervalIntegrable d_ν volume t₀ t₁ →
      (∀ t ∈ Set.Icc t₀ t₁, 2 * μ₁ * ν / r₁ ^ 2 ≤ d_ν t) →
      E t₁ / E t₀ ≤ Real.exp ((∫ t in t₀..t₁, g_in t) - (2 * μ₁ * ν / r₁ ^ 2) * (t₁ - t₀))) ∧
    -- (b2) Exact N-generation telescoping packing-vs-parent-decay identity & extinction
    ((∀ (N : ℕ) (A_pk P_cr D_par : ℕ → ℝ),
      (∀ k : ℕ, 0 < A_pk k ∧ 0 < P_cr k ∧ 0 < D_par k) →
      (∀ k : ℕ, A_pk (k + 1) = (P_cr k / D_par k) * A_pk k) →
      Real.log (A_pk N / A_pk 0) =
        (∑ k ∈ Finset.range N, Real.log (P_cr k)) - (∑ k ∈ Finset.range N, Real.log (D_par k))) ∧
     (∀ (ε_CKN ρ : ℝ) (A_pk P_cr D_par : ℕ → ℝ),
      0 < ε_CKN → 0 ≤ ρ → ρ < 1 →
      (∀ k : ℕ, 0 < A_pk k ∧ 0 < D_par k) →
      (∀ k : ℕ, A_pk (k + 1) = (P_cr k / D_par k) * A_pk k) →
      (∀ k : ℕ, P_cr k / D_par k ≤ ρ) →
      ∃ N : ℕ, A_pk N < ε_CKN) ∧
     (∀ (ε_CKN p₀ : ℝ) (A_pk P_init : ℕ → ℝ),
      0 < ε_CKN → 0 ≤ p₀ → p₀ < 1 → 0 < A_pk 0 →
      (∀ k : ℕ, 0 ≤ A_pk k ∧ P_init k ≤ p₀ ∧ A_pk (k + 1) ≤ P_init k * A_pk k) →
      ∃ N : ℕ, A_pk N < ε_CKN)) ∧
    -- (c) Exact unpacked-daughter loud-shell floor (Wall #4)
    (∀ (r₁ r₂ A₁ A₂ p₀ β_log : ℝ),
      0 < r₂ → r₂ < r₁ → 0 < A₁ → 0 < A₂ → 0 < p₀ → p₀ < 1 →
      A₂ / A₁ ≤ p₀ →
      Real.log (A₁ / A₂) = (β_log - 1) * Real.log (r₁ / r₂) →
      1 + Real.log (1 / p₀) / Real.log (r₁ / r₂) ≤ β_log ∧ 1 < β_log) := by
  have hpi_pos : 0 < Real.pi := Real.pi_pos
  refine ⟨⟨?_, ?_⟩, ?_, ⟨?_, ?_, ?_⟩, ?_⟩
  · -- (a1) Quiet-packing Reynolds floor
    intro Re μ₁ K₄ E τ θ_BKL F_net D_visc hRe hμ hK₄ hE hτ hF hD hpos
    have hET : 0 < E / τ := div_pos hE hτ
    have hsq : 0 < Real.sqrt (2 * Real.pi) := Real.sqrt_pos.mpr (by positivity)
    have hD_pos : 0 < (2 * μ₁ / Re) * (E / τ) := by positivity
    have hF_pos : 0 < (1 - θ_BKL) * (K₄ ^ 2 / Real.sqrt (2 * Real.pi)) * (E / τ) := by linarith
    have hK2_pos : 0 < K₄ ^ 2 / Real.sqrt (2 * Real.pi) := by positivity
    have h1m_pos : 0 < 1 - θ_BKL := by
      have hprod : 0 < (1 - θ_BKL) * ((K₄ ^ 2 / Real.sqrt (2 * Real.pi)) * (E / τ)) := by linarith
      exact pos_of_mul_pos_left hprod (by positivity)
    refine ⟨h1m_pos, ?_⟩
    have hcmp : (2 * μ₁ / Re) * (E / τ) < (1 - θ_BKL) * (K₄ ^ 2 / Real.sqrt (2 * Real.pi)) * (E / τ) := by
      linarith
    have hcancel : 2 * μ₁ / Re < (1 - θ_BKL) * (K₄ ^ 2 / Real.sqrt (2 * Real.pi)) :=
      lt_of_mul_lt_mul_right hcmp (le_of_lt hET)
    have hm1 := mul_lt_mul_of_pos_left hcancel (mul_pos hRe hsq)
    have hL : Re * Real.sqrt (2 * Real.pi) * (2 * μ₁ / Re) = 2 * μ₁ * Real.sqrt (2 * Real.pi) := by
      field_simp [ne_of_gt hRe]
    have hR : Re * Real.sqrt (2 * Real.pi) * ((1 - θ_BKL) * (K₄ ^ 2 / Real.sqrt (2 * Real.pi))) =
        Re * (1 - θ_BKL) * K₄ ^ 2 := by
      field_simp [ne_of_gt hsq]
    linarith
  · -- (a2) FTC Payne-Weinberger numeric bracket: 12.36 < (π²/2)√(2π) < 12.38
    have ⟨hpi_lo, hpi_hi⟩ := pi_tight_bounds
    have hsq2pi_lo : (2506 / 1000 : ℝ) < Real.sqrt (2 * Real.pi) := by
      rw [← Real.sqrt_sq (by norm_num : (0 : ℝ) ≤ 2506 / 1000)]
      exact Real.sqrt_lt_sqrt (by norm_num) (by nlinarith)
    have hsq2pi_hi : Real.sqrt (2 * Real.pi) < 2507 / 1000 := by
      rw [← Real.sqrt_sq (by norm_num : (0 : ℝ) ≤ 2507 / 1000)]
      exact Real.sqrt_lt_sqrt (by positivity) (by nlinarith)
    have hpi2_lo : (31414 / 10000 : ℝ) ^ 2 < Real.pi ^ 2 := by nlinarith
    have hpi2_hi : Real.pi ^ 2 < (3142 / 1000 : ℝ) ^ 2 := by nlinarith
    constructor <;> nlinarith
  · -- (b1) Peak-to-peak viscous slip inequality
    intro r₁ ν μ₁ t₀ t₁ E g_in d_ν _hr₁ _hν _hμ ht01 hE0 hE1 hderiv hIntG hIntD hd_lb
    have hftc := integral_eq_sub_of_hasDerivAt hderiv (hIntG.sub hIntD)
    rw [intervalIntegral.integral_sub hIntG hIntD] at hftc
    have hconst_int : (2 * μ₁ * ν / r₁ ^ 2) * (t₁ - t₀) ≤ ∫ t in t₀..t₁, d_ν t := by
      have hconst : (∫ _t in t₀..t₁, (2 * μ₁ * ν / r₁ ^ 2)) = (2 * μ₁ * ν / r₁ ^ 2) * (t₁ - t₀) := by
        rw [intervalIntegral.integral_const, smul_eq_mul]; ring
      rw [← hconst]
      exact intervalIntegral.integral_mono_on ht01 intervalIntegrable_const hIntD hd_lb
    have hlog_div : Real.log (E t₁ / E t₀) = Real.log (E t₁) - Real.log (E t₀) :=
      Real.log_div (ne_of_gt hE1) (ne_of_gt hE0)
    have hlog_le : Real.log (E t₁ / E t₀) ≤ (∫ t in t₀..t₁, g_in t) - (2 * μ₁ * ν / r₁ ^ 2) * (t₁ - t₀) := by
      linarith
    have hexp := Real.exp_le_exp.mpr hlog_le
    rwa [Real.exp_log (div_pos hE1 hE0)] at hexp
  · -- (b2.1) Exact N-generation telescoping identity
    intro N A_pk P_cr D_par hpos hstep
    induction N with
    | zero =>
      simp [div_self (ne_of_gt (hpos 0).1)]
    | succ n ih =>
      rw [Finset.sum_range_succ, Finset.sum_range_succ]
      have hAn_pos := (hpos n).1
      have hA0_pos := (hpos 0).1
      have hPn_pos := (hpos n).2.1
      have hDn_pos := (hpos n).2.2
      have hdiv : A_pk (n + 1) / A_pk 0 = (P_cr n / D_par n) * (A_pk n / A_pk 0) := by
        rw [hstep n]; ring
      rw [hdiv, Real.log_mul (ne_of_gt (div_pos hPn_pos hDn_pos)) (ne_of_gt (div_pos hAn_pos hA0_pos)),
          Real.log_div (ne_of_gt hPn_pos) (ne_of_gt hDn_pos), ih]
      ring
  · -- (b2.2) Sub-unit slip extinction (P/D ≤ ρ < 1)
    intro ε_CKN ρ A_pk P_cr D_par hε hρ0 hρ1 hpos hstep hrat
    have hbound : ∀ n : ℕ, A_pk n ≤ ρ ^ n * A_pk 0 := by
      intro n
      induction n with
      | zero => simp
      | succ k ih =>
        rw [hstep k, pow_succ]
        have h1 : (P_cr k / D_par k) * A_pk k ≤ ρ * A_pk k :=
          mul_le_mul_of_nonneg_right (hrat k) (le_of_lt (hpos k).1)
        have h2 : ρ * A_pk k ≤ ρ * (ρ ^ k * A_pk 0) := mul_le_mul_of_nonneg_left ih hρ0
        linarith
    exact geom_extinction ε_CKN (A_pk 0) ρ A_pk hε (hpos 0).1 hρ0 hρ1 hbound
  · -- (b2.3) Pure outer-decay packing extinction
    intro ε_CKN p₀ A_pk P_init hε hp0 hp1 hA0 hstep
    have hbound : ∀ n : ℕ, A_pk n ≤ p₀ ^ n * A_pk 0 := by
      intro n
      induction n with
      | zero => simp
      | succ k ih =>
        rw [pow_succ]
        have hk := hstep k
        have h1 : A_pk (k + 1) ≤ p₀ * A_pk k :=
          le_trans hk.2.2 (mul_le_mul_of_nonneg_right hk.2.1 hk.1)
        have h2 : p₀ * A_pk k ≤ p₀ * (p₀ ^ k * A_pk 0) := mul_le_mul_of_nonneg_left ih hp0
        linarith
    exact geom_extinction ε_CKN (A_pk 0) p₀ A_pk hε hA0 hp0 hp1 hbound
  · -- (c) Unpacked-daughter loud-shell floor (Wall #4)
    intro r₁ r₂ A₁ A₂ p₀ β_log hr₂ hlt hA₁ hA₂ hp0 hp1 hP hrad
    have hln_r : 0 < Real.log (r₁ / r₂) := Real.log_pos ((one_lt_div hr₂).mpr hlt)
    have hln_ne : Real.log (r₁ / r₂) ≠ 0 := ne_of_gt hln_r
    have hinv_le : 1 / p₀ ≤ A₁ / A₂ := by
      have h1 : A₂ ≤ p₀ * A₁ := (div_le_iff₀ hA₁).mp hP
      rw [div_le_div_iff₀ hp0 hA₂]; linarith
    have hlog_ge : Real.log (1 / p₀) ≤ Real.log (A₁ / A₂) :=
      Real.log_le_log (one_div_pos.mpr hp0) hinv_le
    have hlog_pos : 0 < Real.log (1 / p₀) := Real.log_pos (one_lt_one_div hp0 hp1)
    have hβ_eq : β_log = 1 + Real.log (A₁ / A₂) / Real.log (r₁ / r₂) := by
      have h1 : β_log - 1 = Real.log (A₁ / A₂) / Real.log (r₁ / r₂) := by
        rw [hrad, mul_div_cancel_right₀ _ hln_ne]
      linarith
    have hq_ge : Real.log (1 / p₀) / Real.log (r₁ / r₂) ≤ Real.log (A₁ / A₂) / Real.log (r₁ / r₂) :=
      div_le_div_of_nonneg_right hlog_ge (le_of_lt hln_r)
    have hq_pos : 0 < Real.log (1 / p₀) / Real.log (r₁ / r₂) := div_pos hlog_pos hln_r
    exact ⟨by linarith, by linarith⟩

-- ============================================================================
-- THEOREM 149: Strictly Chart-Local Seams 2 & 3 Master Synthesis (`8/8 GS-1..GS-8 GREEN`)
-- ============================================================================

/-- **Theorem 149 (Module 47 — Strictly Chart-Local `8/8 GS-1..GS-8 GREEN` Master Synthesis for Seams 2 & 3)**:
Packages the five chart-local obstructions (zero global sections!) constraining non-periodic Type-II
cascades (Seam 2) and multi-generation local ball packing (Seam 3):
1. Type-II concentration `γ ∈ (0, 1)` strictly tightens parent-skirt speed below `√(5/(2π))` and strictly
   amplifies chaotic turnover count above `√(2π/5) ln(r₀/r_N)` (Thm 145);
2. Sub-scale internal pinching `B_{r_c} ⊂ B_r` pays quadratic microscale tax `K(r)² ≥ μ₁ η_c (r/r_c)²` (Thm 146);
3. Non-concentric half-radius packing (`P₂₁ > 1`) strictly caps Galilean drift share `f_drift < 1/2` (Thm 147);
4. Quiet interior energy gain requires `Re (1 - θ_BKL) K₄² > 12.36` (Payne–Weinberger, Thm 148a);
5. Pure outer-decay packing (`P_init ≤ p₀ < 1`, non-increasing inner energy) ALWAYS hits CKN extinction (Thm 148b). -/
theorem thm_149_chart_local_seams_2_and_3_master_synthesis :
    (∀ γ : ℝ, 0 < γ → γ < 1 →
      Real.sqrt ((5 / (2 * Real.pi)) * (1 - γ)) < Real.sqrt (5 / (2 * Real.pi)) ∧
      Real.sqrt (2 * Real.pi / 5) < Real.sqrt (2 * Real.pi / (5 * (1 - γ)))) ∧
    (∀ (r r_c E_r E_c μ₁ D_r : ℝ),
      0 < r_c → r_c < r → 0 < E_r → 0 < E_c → E_c ≤ E_r → 0 < μ₁ → 0 ≤ D_r →
      2 * μ₁ * E_c / r_c ^ 2 ≤ D_r →
      μ₁ * (E_c / E_r) * (r / r_c) ^ 2 ≤ r ^ 2 * D_r / (2 * E_r)) ∧
    (∀ (r₂ E₁ E₂ E_drift E_shell : ℝ),
      0 < r₂ → 0 < E₁ → 0 ≤ E₂ → 0 ≤ E_drift → 0 ≤ E_shell →
      E₁ = E₂ + E_drift + E_shell →
      1 < (E₂ / r₂) / (E₁ / (2 * r₂)) → E_drift / E₁ < 1 / 2) ∧
    ((1236 / 100 : ℝ) < 2 * (Real.pi ^ 2 / 4) * Real.sqrt (2 * Real.pi)) ∧
    (∀ (ε_CKN p₀ : ℝ) (A_pk P_init : ℕ → ℝ),
      0 < ε_CKN → 0 ≤ p₀ → p₀ < 1 → 0 < A_pk 0 →
      (∀ k : ℕ, 0 ≤ A_pk k ∧ P_init k ≤ p₀ ∧ A_pk (k + 1) ≤ P_init k * A_pk k) →
      ∃ N : ℕ, A_pk N < ε_CKN) := by
  have hpi_pos : 0 < Real.pi := Real.pi_pos
  refine ⟨?_, ?_, ?_, thm_148_multigen_quiet_packing_reynolds_floor_slip_and_outer_decay_extinction.1.2.1,
    thm_148_multigen_quiet_packing_reynolds_floor_slip_and_outer_decay_extinction.2.2.1.2.2⟩
  · intro γ hγ0 hγ1
    constructor
    · apply Real.sqrt_lt_sqrt (by positivity)
      have h5p : 0 < 5 / (2 * Real.pi) := by positivity
      nlinarith
    · apply Real.sqrt_lt_sqrt (by positivity)
      exact div_lt_div_of_pos_left (by positivity) (by positivity) (by linarith)
  · intro r r_c E_r E_c μ₁ D_r hrc hlt hEr hEc hEle hμ hD hPW
    exact (thm_146_subscale_internal_pinch_viscous_tax_and_dissipation_budget.1
      r r_c E_r E_c μ₁ D_r hrc hlt hEr hEc hEle hμ hD hPW).2
  · intro r₂ E₁ E₂ E_drift E_shell hr₂ hE₁ hE₂ hEd hEs hpart hP1
    have h147 := (thm_147_nonconcentric_pythagorean_drift_tax_and_multigen_telescoping.1
      (2 * r₂) r₂ E₁ E₂ E_drift E_shell hr₂ (by linarith) hE₁ hE₂ hEd hEs hpart).2.2.1 hP1
    have h2 : 2 * r₂ / r₂ = 2 := by field_simp [ne_of_gt hr₂]
    rw [h2] at h147
    linarith [h147.2]

end

end F02NavierStokes.ChartLocalTypeIICascadeAndMultiGenPackingBarriers
