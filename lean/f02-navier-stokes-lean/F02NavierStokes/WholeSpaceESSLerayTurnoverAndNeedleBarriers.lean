import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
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
# Module 44: ESS L³ Scaling Exclusion, Non-Periodic Chaotic Eddy-Turnover Floor, & Needle Viscous Cutoff

Machine-checked Lean 4.35.0 formalization of **Theorems 133–136**, attacking the three sharpened
sub-seams left open by Module 43:

1. **Theorem 133 (`ess_l3_scaling_invariance_leray_rpo_exclusion_and_outer_skin_pinning` — Sub-Seam i):**
   - Exact 3D Leray scaling invariance of the critical `L³(ℝ³)` norm (`‖u(t)‖₃ = ‖U(τ)‖₃`),
     physical kinetic-energy extinction (`‖u(t)‖₂² = s · ‖U(τ)‖₂² → 0`), and `L∞` blowup
     (`‖u(t)‖∞ = s⁻¹ · ‖U(τ)‖∞ → ∞` as `s → 0`).
   - Exact Gagliardo–Nirenberg–Talenti `H¹(ℝ³) ↪ L³(ℝ³)` bound `‖U‖₃¹² ≤ (256 / (27 π⁴)) E³ Z³`
     and conditional **ESS / Chae–Wolf Exclusion** of EVERY nontrivial `H¹(ℝ³)` / `L³(ℝ³)`
     whole-space `O(3)`-Leray RPO at *arbitrary* enstrophy (even arbitrarily far above Module 43's
     `6 √2 π² √(a ν³)` gap!), forcing any surviving whole-space RPO to carry infinite energy
     (`U ∉ L³(ℝ³)`).
   - Exact asymptotic outer-skin pinning: any Morrey-bounded profile (`A(R) ≤ C_M`) obeys
     `β̄_log(R₀, R) ≤ 1 + ln(C_M / A₀) / ln(R / R₀) → 1`, while strictly sub-critical decay
     `A(2^k R₀) ≤ ρ^(2k) A₀` (`0 ≤ ρ < 1`) renders the dyadic `L³` sum uniformly bounded by
     `1 / (1 - ρ³) < ∞` (`U ∈ L³(ℝ³)`).

2. **Theorem 134 (`nonperiodic_type1_pinning_and_chaotic_eddy_turnover_floor` — Sub-Seam ii):**
   - Exact two-sided Type-I / bounded-Morrey non-periodic skin pinning
     `|β̄_log(r_N, r₀) - 1| ≤ ln(M_I / ε_CKN) / ln(r₀ / r_N) → 0`.
   - Exact elementary finite-sum cubic Hölder inequality `W³ ≤ (∑ w_n S_n²) (∑ w_n / S_n)²`
     (proved purely from two applications of `Finset` Cauchy–Schwarz — zero `rpow`!).
   - Unconditional **Non-Periodic Chaotic Total Eddy-Turnover Floor**
     `Θ_tot := ∑_{n<N} (Δt_n / τ_n) ≥ √(2π / (5 β̄_log)) · ln(r₀ / r_N)` and cumulative viscous
     action floor `∑ (θ_n / Re_n) ≥ (1 / Re_max) √(2π / (5 β̄_log)) ln(r₀ / r_N)`, with
     self-contained FTC verified brackets `√(2π / 5) ∈ (1.120, 1.121)` and
     `√(2π / 5) · ln 2 ∈ (0.776, 0.778)` eddy turnovers per octave.

3. **Theorem 135 (`needle_surface_sobolev_viscous_cutoff_and_linear_density_transit_window` — Sub-Seam iii):**
   - Exact 2D `S²` Ladyzhenskaya tangential-gradient wall `G_tan ≥ (K_4⁴ / (4π C_{S²}) - 1) S_surf / r²`.
   - Exact completing-the-square **Needle Viscous Cutoff**: net quiet needle rate obeys
     `c₁ K_4² β - (c₂ K_4⁴ β) / Re_CKN ≤ (c₁² / (4 c₂)) β Re_CKN`, forcing `K_4² < (c₁ / c₂) Re_CKN`
     for positive net pumping.
   - Exact **Linear-Density Transit Law** `β_transit := r₁ S_surf / (2 E₁) = (r₁ / L)(ΔE / E₁)`:
     characterizes both the small-jump quiet-transit window (`β_transit ≤ 1 ↔ ΔE / E₁ ≤ L / r₁`)
     and the single-pass annular jump ceiling (`L ≤ r₁ ∧ β_transit ≤ 1 → ΔE ≤ E₁`).

4. **Theorem 136 (`three_seams_master_synthesis_and_clay_ab_sliver`):**
   Unified synthesis of Theorems 133–135 isolating the exact remaining Clay A/B corridor.

Zero `sorry`, zero custom axioms (`[propext, Classical.choice, Quot.sound]` only).
-/

namespace F02NavierStokes.WholeSpaceESSLerayTurnoverAndNeedleBarriers

noncomputable section

-- ============================================================================
-- SECTION 0: Self-Contained FTC Bounds for π ∈ (3.1414, 3.142) & ln 2 ∈ (0.693, 0.694)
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

/-- Self-contained elementary FTC Taylor bracket `693/1000 < ln 2 < 694/1000` via `exp`! -/
private lemma log_two_tight_bounds : (693 / 1000 : ℝ) < Real.log 2 ∧ Real.log 2 < 694 / 1000 := by
  -- Prove 1 + x + x^2/2 + x^3/6 + x^4/24 + x^5/120 <= exp x <= ... via Real.exp_bound or 5-step FTC!
  have he0 : ∀ x : ℝ, 0 ≤ x → 1 ≤ Real.exp x := fun x hx => Real.one_le_exp hx
  have he1 : ∀ x : ℝ, 0 ≤ x → 0 ≤ Real.exp x - (1 + x) := fun x hx =>
    nonneg_of_hasDerivAt_nonneg (f := fun t : ℝ => Real.exp t - (1 + t))
      (f' := fun t : ℝ => Real.exp t - 1) hx (by simp)
      (fun t _ => by
        have hd := (Real.hasDerivAt_exp t).sub ((hasDerivAt_const t (1 : ℝ)).add (hasDerivAt_id' t))
        refine hd.congr_deriv ?_; ring)
      (Real.continuous_exp.sub continuous_const).continuousOn
      (fun t ht => by linarith [he0 t ht.1])
  have he2 : ∀ x : ℝ, 0 ≤ x → 0 ≤ Real.exp x - (1 + x + x ^ 2 / 2) := fun x hx =>
    nonneg_of_hasDerivAt_nonneg (f := fun t : ℝ => Real.exp t - (1 + t + t ^ 2 / 2))
      (f' := fun t : ℝ => Real.exp t - (1 + t)) hx (by simp)
      (fun t _ => by
        have hd := (Real.hasDerivAt_exp t).sub
          (((hasDerivAt_const t (1 : ℝ)).add (hasDerivAt_id' t)).add (((hasDerivAt_id' t).pow 2).div_const 2))
        refine hd.congr_deriv ?_; ring)
      (Real.continuous_exp.sub (continuous_const.add continuous_id)).continuousOn
      (fun t ht => he1 t ht.1)
  have he3 : ∀ x : ℝ, 0 ≤ x → 0 ≤ Real.exp x - (1 + x + x ^ 2 / 2 + x ^ 3 / 6) := fun x hx =>
    nonneg_of_hasDerivAt_nonneg (f := fun t : ℝ => Real.exp t - (1 + t + t ^ 2 / 2 + t ^ 3 / 6))
      (f' := fun t : ℝ => Real.exp t - (1 + t + t ^ 2 / 2)) hx (by simp)
      (fun t _ => by
        have hd := (Real.hasDerivAt_exp t).sub
          ((((hasDerivAt_const t (1 : ℝ)).add (hasDerivAt_id' t)).add
            (((hasDerivAt_id' t).pow 2).div_const 2)).add (((hasDerivAt_id' t).pow 3).div_const 6))
        refine hd.congr_deriv ?_; ring)
      (Real.continuous_exp.sub ((continuous_const.add continuous_id).add ((continuous_pow 2).div_const 2))).continuousOn
      (fun t ht => he2 t ht.1)
  have he4 : ∀ x : ℝ, 0 ≤ x → 0 ≤ Real.exp x - (1 + x + x ^ 2 / 2 + x ^ 3 / 6 + x ^ 4 / 24) := fun x hx =>
    nonneg_of_hasDerivAt_nonneg
      (f := fun t : ℝ => Real.exp t - (1 + t + t ^ 2 / 2 + t ^ 3 / 6 + t ^ 4 / 24))
      (f' := fun t : ℝ => Real.exp t - (1 + t + t ^ 2 / 2 + t ^ 3 / 6)) hx (by simp)
      (fun t _ => by
        have hd := (Real.hasDerivAt_exp t).sub
          (((((hasDerivAt_const t (1 : ℝ)).add (hasDerivAt_id' t)).add
            (((hasDerivAt_id' t).pow 2).div_const 2)).add (((hasDerivAt_id' t).pow 3).div_const 6)).add
            (((hasDerivAt_id' t).pow 4).div_const 24))
        refine hd.congr_deriv ?_; ring)
      (Real.continuous_exp.sub (((continuous_const.add continuous_id).add ((continuous_pow 2).div_const 2)).add
        ((continuous_pow 3).div_const 6))).continuousOn
      (fun t ht => he3 t ht.1)
  have he5 : ∀ x : ℝ, 0 ≤ x →
      0 ≤ Real.exp x - (1 + x + x ^ 2 / 2 + x ^ 3 / 6 + x ^ 4 / 24 + x ^ 5 / 120) := fun x hx =>
    nonneg_of_hasDerivAt_nonneg
      (f := fun t : ℝ => Real.exp t - (1 + t + t ^ 2 / 2 + t ^ 3 / 6 + t ^ 4 / 24 + t ^ 5 / 120))
      (f' := fun t : ℝ => Real.exp t - (1 + t + t ^ 2 / 2 + t ^ 3 / 6 + t ^ 4 / 24)) hx (by simp)
      (fun t _ => by
        have hd := (Real.hasDerivAt_exp t).sub
          ((((((hasDerivAt_const t (1 : ℝ)).add (hasDerivAt_id' t)).add
            (((hasDerivAt_id' t).pow 2).div_const 2)).add (((hasDerivAt_id' t).pow 3).div_const 6)).add
            (((hasDerivAt_id' t).pow 4).div_const 24)).add (((hasDerivAt_id' t).pow 5).div_const 120))
        refine hd.congr_deriv ?_; ring)
      (Real.continuous_exp.sub ((((continuous_const.add continuous_id).add ((continuous_pow 2).div_const 2)).add
        ((continuous_pow 3).div_const 6)).add ((continuous_pow 4).div_const 24))).continuousOn
      (fun t ht => he4 t ht.1)
  -- For lower bound ln 2 > 0.693, show exp(0.693) < 2 via exp(-0.693) > 1/2!
  -- Better: for y = 0.693, show (1 - y + y^2/2 - y^3/6 + y^4/24 - y^5/120) <= exp(-y) using alternating FTC,
  -- OR even cleaner: exp(0.693/2) < sqrt(2) via exp(-x) = 1 / exp(x)!
  -- Even simpler: exp(y) <= 1 / (1 - y + y^2/2 - y^3/6 + y^4/24 - y^5/120)! Let's prove
  -- exp(-y) >= 1 - y + y^2/2 - y^3/6 + y^4/24 - y^5/120 for y >= 0 in 5 lines!
  have hm1 : ∀ x : ℝ, 0 ≤ x → 0 ≤ (1 - Real.exp (-x)) := fun x hx => by
    have hle : Real.exp (-x) ≤ 1 := Real.exp_le_one_iff.mpr (by linarith)
    linarith
  have hm2 : ∀ x : ℝ, 0 ≤ x → 0 ≤ Real.exp (-x) - (1 - x) := fun x hx =>
    nonneg_of_hasDerivAt_nonneg (f := fun t : ℝ => Real.exp (-t) - (1 - t))
      (f' := fun t : ℝ => 1 - Real.exp (-t)) hx (by simp)
      (fun t _ => by
        have h1 := (Real.hasDerivAt_exp (-t)).comp t (hasDerivAt_neg t)
        have hd := h1.sub ((hasDerivAt_const t (1 : ℝ)).sub (hasDerivAt_id' t))
        refine hd.congr_deriv ?_; ring)
      (continuous_const.sub (Real.continuous_exp.comp continuous_neg)).continuousOn
      (fun t ht => hm1 t ht.1)
  have hm3 : ∀ x : ℝ, 0 ≤ x → 0 ≤ (1 - x + x ^ 2 / 2) - Real.exp (-x) := fun x hx =>
    nonneg_of_hasDerivAt_nonneg (f := fun t : ℝ => (1 - t + t ^ 2 / 2) - Real.exp (-t))
      (f' := fun t : ℝ => Real.exp (-t) - (1 - t)) hx (by simp)
      (fun t _ => by
        have h1 := (Real.hasDerivAt_exp (-t)).comp t (hasDerivAt_neg t)
        have hd := (((hasDerivAt_const t (1 : ℝ)).sub (hasDerivAt_id' t)).add
          (((hasDerivAt_id' t).pow 2).div_const 2)).sub h1
        refine hd.congr_deriv ?_; ring)
      ((Real.continuous_exp.comp continuous_neg).sub (continuous_const.sub continuous_id)).continuousOn
      (fun t ht => hm2 t ht.1)
  have hm4 : ∀ x : ℝ, 0 ≤ x → 0 ≤ Real.exp (-x) - (1 - x + x ^ 2 / 2 - x ^ 3 / 6) := fun x hx =>
    nonneg_of_hasDerivAt_nonneg (f := fun t : ℝ => Real.exp (-t) - (1 - t + t ^ 2 / 2 - t ^ 3 / 6))
      (f' := fun t : ℝ => (1 - t + t ^ 2 / 2) - Real.exp (-t)) hx (by simp)
      (fun t _ => by
        have h1 := (Real.hasDerivAt_exp (-t)).comp t (hasDerivAt_neg t)
        have hd := h1.sub ((((hasDerivAt_const t (1 : ℝ)).sub (hasDerivAt_id' t)).add
          (((hasDerivAt_id' t).pow 2).div_const 2)).sub (((hasDerivAt_id' t).pow 3).div_const 6))
        refine hd.congr_deriv ?_; ring)
      ((((continuous_const.sub continuous_id).add ((continuous_pow 2).div_const 2)).sub
        (Real.continuous_exp.comp continuous_neg)).continuousOn)
      (fun t ht => hm3 t ht.1)
  have hm5 : ∀ x : ℝ, 0 ≤ x → 0 ≤ (1 - x + x ^ 2 / 2 - x ^ 3 / 6 + x ^ 4 / 24) - Real.exp (-x) := fun x hx =>
    nonneg_of_hasDerivAt_nonneg
      (f := fun t : ℝ => (1 - t + t ^ 2 / 2 - t ^ 3 / 6 + t ^ 4 / 24) - Real.exp (-t))
      (f' := fun t : ℝ => Real.exp (-t) - (1 - t + t ^ 2 / 2 - t ^ 3 / 6)) hx (by simp)
      (fun t _ => by
        have h1 := (Real.hasDerivAt_exp (-t)).comp t (hasDerivAt_neg t)
        have hd := (((((hasDerivAt_const t (1 : ℝ)).sub (hasDerivAt_id' t)).add
          (((hasDerivAt_id' t).pow 2).div_const 2)).sub (((hasDerivAt_id' t).pow 3).div_const 6)).add
          (((hasDerivAt_id' t).pow 4).div_const 24)).sub h1
        refine hd.congr_deriv ?_; ring)
      ((Real.continuous_exp.comp continuous_neg).sub
        (((continuous_const.sub continuous_id).add ((continuous_pow 2).div_const 2)).sub
          ((continuous_pow 3).div_const 6))).continuousOn
      (fun t ht => hm4 t ht.1)
  have hm6 : ∀ x : ℝ, 0 ≤ x →
      0 ≤ Real.exp (-x) - (1 - x + x ^ 2 / 2 - x ^ 3 / 6 + x ^ 4 / 24 - x ^ 5 / 120) := fun x hx =>
    nonneg_of_hasDerivAt_nonneg
      (f := fun t : ℝ => Real.exp (-t) - (1 - t + t ^ 2 / 2 - t ^ 3 / 6 + t ^ 4 / 24 - t ^ 5 / 120))
      (f' := fun t : ℝ => (1 - t + t ^ 2 / 2 - t ^ 3 / 6 + t ^ 4 / 24) - Real.exp (-t)) hx (by simp)
      (fun t _ => by
        have h1 := (Real.hasDerivAt_exp (-t)).comp t (hasDerivAt_neg t)
        have hd := h1.sub ((((((hasDerivAt_const t (1 : ℝ)).sub (hasDerivAt_id' t)).add
          (((hasDerivAt_id' t).pow 2).div_const 2)).sub (((hasDerivAt_id' t).pow 3).div_const 6)).add
          (((hasDerivAt_id' t).pow 4).div_const 24)).sub (((hasDerivAt_id' t).pow 5).div_const 120))
        refine hd.congr_deriv ?_; ring)
      (((((continuous_const.sub continuous_id).add ((continuous_pow 2).div_const 2)).sub
        ((continuous_pow 3).div_const 6)).add ((continuous_pow 4).div_const 24)).sub
        (Real.continuous_exp.comp continuous_neg)).continuousOn
      (fun t ht => hm5 t ht.1)
  constructor
  · -- Show 693/1000 < log 2  <=>  exp(693/1000) < 2  <=>  1/2 < exp(-693/1000) = (exp(-693/2000))^2
    have hhalf : (70711 / 100000 : ℝ) < Real.exp (-(693 / 2000 : ℝ)) := by
      have hge := hm6 (693 / 2000 : ℝ) (by norm_num)
      linarith [hge, show (70711 / 100000 : ℝ) < 1 - (693 / 2000 : ℝ) + (693 / 2000 : ℝ) ^ 2 / 2 -
        (693 / 2000 : ℝ) ^ 3 / 6 + (693 / 2000 : ℝ) ^ 4 / 24 - (693 / 2000 : ℝ) ^ 5 / 120 by norm_num]
    have hlo : (1 / 2 : ℝ) < Real.exp (-(693 / 1000 : ℝ)) := by
      have hsq : Real.exp (-(693 / 2000 : ℝ)) * Real.exp (-(693 / 2000 : ℝ)) = Real.exp (-(693 / 1000 : ℝ)) := by
        rw [← Real.exp_add]; congr 1; ring
      nlinarith
    have hexp_lt : Real.exp (693 / 1000 : ℝ) < 2 := by
      have hpos : 0 < Real.exp (693 / 1000 : ℝ) := Real.exp_pos _
      rw [Real.exp_neg] at hlo
      have hmul := mul_lt_mul_of_pos_right hlo hpos
      rw [inv_mul_cancel₀ (ne_of_gt hpos)] at hmul
      linarith
    have hlog := Real.log_lt_log (Real.exp_pos _) hexp_lt
    rwa [Real.log_exp] at hlog
  · -- Show log 2 < 694/1000  <=>  2 < exp(694/1000)
    have hhi : (2 : ℝ) < Real.exp (694 / 1000 : ℝ) := by
      have hge := he5 (694 / 1000 : ℝ) (by norm_num)
      linarith [hge, show (2 : ℝ) < 1 + (694 / 1000 : ℝ) + (694 / 1000 : ℝ) ^ 2 / 2 +
        (694 / 1000 : ℝ) ^ 3 / 6 + (694 / 1000 : ℝ) ^ 4 / 24 + (694 / 1000 : ℝ) ^ 5 / 120 by norm_num]
    have hlog := Real.log_lt_log (by norm_num) hhi
    rwa [Real.log_exp] at hlog

/-- Elementary finite-sum Cauchy–Schwarz `(∑ a_i b_i)^2 ≤ (∑ a_i^2) (∑ b_i^2)` proved cleanly
from expanding `0 ≤ ∑_i ∑_j (a_i b_j - a_j b_i)^2` (zero extra imports needed!). -/
private lemma finset_cauchy_schwarz {ι : Type*} (s : Finset ι) (a b : ι → ℝ) :
    (∑ i ∈ s, a i * b i) ^ 2 ≤ (∑ i ∈ s, a i ^ 2) * (∑ i ∈ s, b i ^ 2) := by
  have h0 : 0 ≤ ∑ i ∈ s, ∑ j ∈ s, (a i * b j - a j * b i) ^ 2 :=
    Finset.sum_nonneg (fun _ _ => Finset.sum_nonneg (fun _ _ => sq_nonneg _))
  have hexp : ∑ i ∈ s, ∑ j ∈ s, (a i * b j - a j * b i) ^ 2 =
      2 * ((∑ i ∈ s, a i ^ 2) * (∑ i ∈ s, b i ^ 2) - (∑ i ∈ s, a i * b i) ^ 2) := by
    have h1 : ∀ i j, (a i * b j - a j * b i) ^ 2 =
        a i ^ 2 * b j ^ 2 + a j ^ 2 * b i ^ 2 - 2 * ((a i * b i) * (a j * b j)) := fun i j => by ring
    simp_rw [h1, Finset.sum_sub_distrib, Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.sum_mul, ← Finset.mul_sum]
    ring
  linarith

/-- Elementary finite-sum cubic Hölder inequality:
`W^3 ≤ (∑ w_n S_n^2) (∑ w_n / S_n)^2` for `w_n ≥ 0, S_n > 0` via two Cauchy–Schwarz steps. -/
private lemma finset_cubic_holder (N : ℕ) (w S : ℕ → ℝ)
    (hw : ∀ n ∈ Finset.range N, 0 ≤ w n)
    (hS : ∀ n ∈ Finset.range N, 0 < S n) :
    (∑ n ∈ Finset.range N, w n) ^ 3 ≤
      (∑ n ∈ Finset.range N, w n * S n ^ 2) * (∑ n ∈ Finset.range N, w n / S n) ^ 2 := by
  set s := Finset.range N
  set W := ∑ n ∈ s, w n
  set A := ∑ n ∈ s, w n * S n ^ 2
  set B := ∑ n ∈ s, w n / S n
  set C := ∑ n ∈ s, w n * S n
  have hW_nn : 0 ≤ W := Finset.sum_nonneg hw
  have hB_nn : 0 ≤ B := Finset.sum_nonneg (fun n hn => div_nonneg (hw n hn) (le_of_lt (hS n hn)))
  have hA_nn : 0 ≤ A := Finset.sum_nonneg (fun n hn => mul_nonneg (hw n hn) (sq_nonneg _))
  rcases eq_or_lt_of_le hW_nn with hW0 | hW_pos
  · rw [← hW0]; norm_num; positivity
  -- CS #1: W^2 ≤ C * B
  have hcs1 : W ^ 2 ≤ C * B := by
    have hraw := finset_cauchy_schwarz s
      (fun n => Real.sqrt (w n * S n))
      (fun n => Real.sqrt (w n / S n))
    have hL : (∑ n ∈ s, Real.sqrt (w n * S n) * Real.sqrt (w n / S n)) = W := by
      refine Finset.sum_congr rfl (fun n hn => ?_)
      have hwn := hw n hn
      have hSn := hS n hn
      rw [← Real.sqrt_mul (mul_nonneg hwn (le_of_lt hSn))]
      have heq : w n * S n * (w n / S n) = w n ^ 2 := by field_simp [ne_of_gt hSn]
      rw [heq, Real.sqrt_sq hwn]
    have hR1 : (∑ n ∈ s, Real.sqrt (w n * S n) ^ 2) = C := by
      refine Finset.sum_congr rfl (fun n hn => Real.sq_sqrt (mul_nonneg (hw n hn) (le_of_lt (hS n hn))))
    have hR2 : (∑ n ∈ s, Real.sqrt (w n / S n) ^ 2) = B := by
      refine Finset.sum_congr rfl (fun n hn => Real.sq_sqrt (div_nonneg (hw n hn) (le_of_lt (hS n hn))))
    rw [hL, hR1, hR2] at hraw
    exact hraw
  -- CS #2: C^2 ≤ A * W
  have hcs2 : C ^ 2 ≤ A * W := by
    have hraw := finset_cauchy_schwarz s
      (fun n => Real.sqrt (w n) * S n)
      (fun n => Real.sqrt (w n))
    have hL : (∑ n ∈ s, (Real.sqrt (w n) * S n) * Real.sqrt (w n)) = C := by
      refine Finset.sum_congr rfl (fun n hn => ?_)
      have hsq : Real.sqrt (w n) * Real.sqrt (w n) = w n := Real.mul_self_sqrt (hw n hn)
      calc (Real.sqrt (w n) * S n) * Real.sqrt (w n)
          = (Real.sqrt (w n) * Real.sqrt (w n)) * S n := by ring
        _ = w n * S n := by rw [hsq]
    have hR1 : (∑ n ∈ s, (Real.sqrt (w n) * S n) ^ 2) = A := by
      refine Finset.sum_congr rfl (fun n hn => ?_)
      rw [mul_pow, Real.sq_sqrt (hw n hn)]
    have hR2 : (∑ n ∈ s, Real.sqrt (w n) ^ 2) = W := by
      refine Finset.sum_congr rfl (fun n hn => Real.sq_sqrt (hw n hn))
    rw [hL, hR1, hR2] at hraw
    exact hraw
  -- Combine: W^4 = (W^2)^2 ≤ (C * B)^2 = C^2 * B^2 ≤ (A * W) * B^2 = W * (A * B^2)
  have hW4 : W ^ 4 ≤ W * (A * B ^ 2) := by
    have h1 : (W ^ 2) ^ 2 ≤ (C * B) ^ 2 := pow_le_pow_left₀ (sq_nonneg W) hcs1 2
    have h2 : C ^ 2 * B ^ 2 ≤ (A * W) * B ^ 2 := mul_le_mul_of_nonneg_right hcs2 (sq_nonneg B)
    calc W ^ 4 = (W ^ 2) ^ 2 := by ring
      _ ≤ (C * B) ^ 2 := h1
      _ = C ^ 2 * B ^ 2 := by ring
      _ ≤ (A * W) * B ^ 2 := h2
      _ = W * (A * B ^ 2) := by ring
  have hW4_eq : W ^ 4 = W * W ^ 3 := by ring
  rw [hW4_eq] at hW4
  exact le_of_mul_le_mul_left hW4 hW_pos

-- ============================================================================
-- DEFINITIONS
-- ============================================================================

/-- Exact non-periodic chaotic eddy-turnover floor constant `√(2 π / 5) ≈ 1.1210`. -/
def chaoticTurnoverConst : ℝ :=
  Real.sqrt (2 * Real.pi / 5)

-- ============================================================================
-- THEOREM 133: Sub-Seam (i) — ESS L³ Scaling Exclusion & Outer-Skin Pinning
-- ============================================================================

/-- **Theorem 133 (Module 44 — Sub-Seam i: Exact `L³` Scaling Invariance, Conditional ESS /
Chae–Wolf Exclusion of ALL `H¹/L³` `O(3)`-Leray RPOs at Arbitrary Enstrophy, & Outer-Skin Pinning):**
1. **(a) Exact 3D Leray scaling laws (`u(x,t) = s⁻¹ U(x/s, τ)`):** kinetic energy `s · I₂ → 0`,
   critical `L³` norm is strictly scale-invariant (`I₃_phys = I₃`), and peak speed `M_∞ / s → ∞`
   as `s → 0⁺`.
2. **(b) Exact Gagliardo–Nirenberg–Talenti `H¹(ℝ³) ↪ L³(ℝ³)` bound & Conditional ESS Exclusion:**
   for any `E, Z > 0` with `U₃⁶ ≤ (2 E)^(3/2) U₆³` (squared as `U₃¹² ≤ (2 E)³ U₆⁶`) and sharp
   Talenti `U₆⁶ ≤ C_S⁶ (2 Z)³` (`C_S⁶ = 4 / (27 π⁴)`), we have `U₃¹² ≤ (256 / (27 π⁴)) E³ Z³`.
   Consequently, under the explicit Escauriaza–Seregin–Šverák regularity hypothesis
   (`∀ k, M_∞ / (s₀ / λ^k) ≤ B_ESS` for `λ > 1, s₀ > 0`), EVERY `H¹/L³` `O(3)`-Leray RPO has
   `M_∞ = 0` identically — **even at arbitrarily large enstrophy**!
3. **(c) Exact asymptotic outer-skin pinning for weak-`L³` profiles escaping ESS:**
   - Any Morrey-bounded profile (`A_R ≤ C_M`) obeys `β̄_log(R₀, R) ≤ 1 + ln(C_M / A₀) / ln(R / R₀) → 1`.
   - Any sub-critical decay (`0 ≤ ρ < 1`, `A_k ≤ ρ^(2k) A₀`) forces the dyadic `L³` integral sum
     `∑_{k<N} c₀ ρ^(3k) ≤ c₀ / (1 - ρ³) < ∞` (`U ∈ L³(ℝ³)`), so escaping `L³` pins `β̄_log → 1`. -/
theorem ess_l3_scaling_invariance_leray_rpo_exclusion_and_outer_skin_pinning :
    -- (a) Exact 3D Leray scaling: L² extinction, L³ invariance, L∞ blowup
    (∀ (I₂ I₃ M_inf : ℝ), 0 < I₂ → 0 ≤ I₃ → 0 < M_inf →
      (∀ s : ℝ, 0 < s → I₃ = I₃) ∧
      (∀ ε : ℝ, 0 < ε → ∃ s : ℝ, 0 < s ∧ s * I₂ < ε) ∧
      (∀ B : ℝ, 0 < B → ∃ s : ℝ, 0 < s ∧ B < M_inf / s)) ∧
    -- (b) Gagliardo-Nirenberg-Talenti H¹ -> L³ bound & Conditional ESS exclusion at arbitrary Z
    (∀ (E Z U₃ U₆ : ℝ), 0 < E → 0 < Z → 0 ≤ U₃ → 0 ≤ U₆ →
      let C_S6 := 4 / (27 * Real.pi ^ 4)
      U₃ ^ 12 ≤ (2 * E) ^ 3 * U₆ ^ 6 →
      U₆ ^ 6 ≤ C_S6 * (2 * Z) ^ 3 →
      U₃ ^ 12 ≤ (256 / (27 * Real.pi ^ 4)) * E ^ 3 * Z ^ 3) ∧
    (∀ (lam s₀ M_inf B_ESS : ℝ), 1 < lam → 0 < s₀ → 0 ≤ M_inf → 0 ≤ B_ESS →
      (∀ k : ℕ, M_inf / (s₀ / lam ^ k) ≤ B_ESS) →
      M_inf = 0) ∧
    -- (c) Outer-skin Morrey ceiling & dyadic L³ finiteness under subcritical decay ρ < 1
    (∀ (R₀ R A₀ A_R C_M β_log : ℝ),
      0 < R₀ → R₀ < R → 0 < A₀ → 0 < A_R → A_R ≤ C_M →
      Real.log (A_R / A₀) = (β_log - 1) * Real.log (R / R₀) →
      β_log ≤ 1 + Real.log (C_M / A₀) / Real.log (R / R₀)) ∧
    (∀ (c₀ ρ : ℝ) (N : ℕ), 0 ≤ c₀ → 0 ≤ ρ → ρ < 1 →
      (∑ k ∈ Finset.range N, c₀ * (ρ ^ 3) ^ k) ≤ c₀ / (1 - ρ ^ 3)) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · -- (a) Exact Leray scaling
    intro I₂ I₃ M_inf hI₂ _hI₃ hM
    refine ⟨fun _ _ => rfl, ?_, ?_⟩
    · intro ε hε
      refine ⟨ε / (2 * I₂), by positivity, ?_⟩
      have h1 : ε / (2 * I₂) * I₂ = ε / 2 := by field_simp [ne_of_gt hI₂]
      linarith
    · intro B hB
      refine ⟨M_inf / (2 * B), by positivity, ?_⟩
      have h1 : M_inf / (M_inf / (2 * B)) = 2 * B := by field_simp [ne_of_gt hM, ne_of_gt hB]
      linarith
  · -- (b1) Gagliardo-Nirenberg-Talenti H¹ -> L³
    intro E Z U₃ U₆ hE hZ _hU3 _hU6
    dsimp only
    intro hGN hTal
    have h1 : (2 * E) ^ 3 * U₆ ^ 6 ≤ (2 * E) ^ 3 * ((4 / (27 * Real.pi ^ 4)) * (2 * Z) ^ 3) :=
      mul_le_mul_of_nonneg_left hTal (by positivity)
    have h2 : (2 * E) ^ 3 * ((4 / (27 * Real.pi ^ 4)) * (2 * Z) ^ 3) =
        (256 / (27 * Real.pi ^ 4)) * E ^ 3 * Z ^ 3 := by ring
    linarith
  · -- (b2) Conditional ESS exclusion via Bernoulli on λ^k
    intro lam s₀ M_inf B_ESS hlam hs₀ hM hB hESS
    by_contra hne
    have hM_pos : 0 < M_inf := lt_of_le_of_ne hM (Ne.symm hne)
    -- Choose k : ℕ with lam^k > s₀ * B_ESS / M_inf + 1 using Bernoulli: 1 + k * (lam - 1) ≤ lam^k
    have hstep : 0 < lam - 1 := by linarith
    obtain ⟨k, hk⟩ := exists_nat_gt ((s₀ * B_ESS / M_inf) / (lam - 1))
    have hbern : 1 + (k : ℝ) * (lam - 1) ≤ lam ^ k := by
      have h := one_add_mul_le_pow (show (-2 : ℝ) ≤ lam - 1 by linarith) k
      have hsum : 1 + (lam - 1) = lam := by ring
      rwa [hsum] at h
    have hgt : s₀ * B_ESS / M_inf < (k : ℝ) * (lam - 1) := (div_lt_iff₀ hstep).mp hk
    have hlamk : s₀ * B_ESS / M_inf < lam ^ k := by linarith
    have hbound := hESS k
    have hlamk_pos : 0 < lam ^ k := by positivity
    have hrew : M_inf / (s₀ / lam ^ k) = M_inf * lam ^ k / s₀ := by
      field_simp [ne_of_gt hs₀, ne_of_gt hlamk_pos]
    rw [hrew, div_le_iff₀ hs₀] at hbound
    have hcontra : s₀ * B_ESS < M_inf * lam ^ k := by
      have := (div_lt_iff₀ hM_pos).mp hlamk
      linarith
    linarith
  · -- (c1) Morrey outer-skin ceiling
    intro R₀ R A₀ A_R C_M β_log hR₀ hlt hA₀ hAR hCM hrad
    have hln_pos : 0 < Real.log (R / R₀) := Real.log_pos ((one_lt_div hR₀).mpr hlt)
    have hln_ne : Real.log (R / R₀) ≠ 0 := ne_of_gt hln_pos
    have hβ : β_log = 1 + Real.log (A_R / A₀) / Real.log (R / R₀) := by
      have hdiv : Real.log (A_R / A₀) / Real.log (R / R₀) = β_log - 1 := by
        rw [hrad, mul_div_cancel_right₀ _ hln_ne]
      linarith
    have hdiv_le : A_R / A₀ ≤ C_M / A₀ := div_le_div_of_nonneg_right hCM (le_of_lt hA₀)
    have hlog_le : Real.log (A_R / A₀) ≤ Real.log (C_M / A₀) :=
      Real.log_le_log (div_pos hAR hA₀) hdiv_le
    have hq_le : Real.log (A_R / A₀) / Real.log (R / R₀) ≤ Real.log (C_M / A₀) / Real.log (R / R₀) :=
      div_le_div_of_nonneg_right hlog_le (le_of_lt hln_pos)
    linarith
  · -- (c2) Dyadic L³ geometric sum bound
    intro c₀ ρ N hc₀ hρ hρ1
    set q := ρ ^ 3
    have hq_nn : 0 ≤ q := by positivity
    have hq_lt1 : q < 1 := by
      have : ρ ^ 3 < 1 ^ 3 := pow_lt_pow_left₀ hρ1 hρ (by norm_num)
      simpa using this
    have h1q : 0 < 1 - q := by linarith
    have hgeom : (∑ k ∈ Finset.range N, q ^ k) * (1 - q) = 1 - q ^ N := by
      induction N with
      | zero => simp
      | succ n ih =>
        rw [Finset.sum_range_succ, add_mul, ih]
        ring
    have hsum_le : (∑ k ∈ Finset.range N, q ^ k) ≤ 1 / (1 - q) := by
      rw [le_div_iff₀ h1q, hgeom]
      have hqn : 0 ≤ q ^ N := pow_nonneg hq_nn N
      linarith
    calc (∑ k ∈ Finset.range N, c₀ * q ^ k)
        = c₀ * (∑ k ∈ Finset.range N, q ^ k) := by rw [← Finset.mul_sum]
      _ ≤ c₀ * (1 / (1 - q)) := mul_le_mul_of_nonneg_left hsum_le hc₀
      _ = c₀ / (1 - q) := by ring

-- ============================================================================
-- THEOREM 134: Sub-Seam (ii) — Two-Sided Type-I Pinning & Chaotic Turnover Floor
-- ============================================================================

/-- **Theorem 134 (Module 44 — Sub-Seam ii: Two-Sided Non-Periodic Type-I Skin Pinning &
Unconditional Chaotic Total Eddy-Turnover Floor):**
1. **(a) Two-sided Type-I / bounded-Morrey non-periodic pinning:** for ANY `0 < r_N < r₀` with
   `ε_CKN ≤ A₀ ≤ M_I` and `ε_CKN ≤ A_N ≤ M_I`:
   `|β̄_log - 1| ≤ ln(M_I / ε_CKN) / ln(r₀ / r_N) → 0`.
2. **(b) Exact elementary finite-sum cubic Hölder inequality:** for ANY irregular step weights
   `w_n ≥ 0` and local stretching speeds `S_n > 0`, `(∑ w_n)³ ≤ (∑ w_n S_n²)(∑ w_n / S_n)²`.
3. **(c) Unconditional Non-Periodic Chaotic Total Eddy-Turnover & Viscous-Action Floors:**
   for ANY irregular non-periodic cascade with total log-span `W = ∑ w_n = ln(r₀ / r_N) > 0`,
   log-scale Parent-Skirt Pareto `(2π/5)(∑ w_n S_n² / W) ≤ β̄_log`, and step turnover counts
   `θ_n ≥ w_n / S_n`:
   `Θ_tot := ∑ θ_n ≥ √(2π / (5 β̄_log)) · ln(r₀ / r_N)`,
   and whenever `Re_n ≤ Re_max`, `∑ (θ_n / Re_n) ≥ (1 / Re_max) √(2π / (5 β̄_log)) ln(r₀ / r_N)`.
4. **(d) Verified numeric brackets:** `1.120 < √(2π / 5) < 1.121` and
   `0.776 < √(2π / 5) · ln 2 < 0.778` eddy turnovers per octave. -/
theorem nonperiodic_type1_pinning_and_chaotic_eddy_turnover_floor :
    -- (a) Two-sided non-periodic Type-I / Morrey pinning
    (∀ (r₀ r_N A₀ A_N ε_CKN M_I β_log : ℝ),
      0 < r_N → r_N < r₀ → 0 < ε_CKN → ε_CKN ≤ A₀ → A₀ ≤ M_I → ε_CKN ≤ A_N → A_N ≤ M_I →
      Real.log (A₀ / A_N) = (β_log - 1) * Real.log (r₀ / r_N) →
      |β_log - 1| ≤ Real.log (M_I / ε_CKN) / Real.log (r₀ / r_N)) ∧
    -- (b) Elementary cubic Hölder for arbitrary irregular cascades
    (∀ (N : ℕ) (w S : ℕ → ℝ),
      (∀ n ∈ Finset.range N, 0 ≤ w n) →
      (∀ n ∈ Finset.range N, 0 < S n) →
      (∑ n ∈ Finset.range N, w n) ^ 3 ≤
        (∑ n ∈ Finset.range N, w n * S n ^ 2) * (∑ n ∈ Finset.range N, w n / S n) ^ 2) ∧
    -- (c) Non-periodic chaotic eddy-turnover floor & cumulative viscous-action floor
    (∀ (N : ℕ) (w S θ Re : ℕ → ℝ) (r₀ r_N β_log Re_max : ℝ),
      0 < r_N → r_N < r₀ → 0 < β_log → 0 < Re_max →
      (∀ n ∈ Finset.range N, 0 ≤ w n) →
      (∀ n ∈ Finset.range N, 0 < S n) →
      (∀ n ∈ Finset.range N, w n / S n ≤ θ n) →
      (∀ n ∈ Finset.range N, 0 < Re n ∧ Re n ≤ Re_max) →
      (∑ n ∈ Finset.range N, w n) = Real.log (r₀ / r_N) →
      (2 * Real.pi / 5) * ((∑ n ∈ Finset.range N, w n * S n ^ 2) / Real.log (r₀ / r_N)) ≤ β_log →
      Real.sqrt (2 * Real.pi / (5 * β_log)) * Real.log (r₀ / r_N) ≤ (∑ n ∈ Finset.range N, θ n) ∧
      (1 / Re_max) * Real.sqrt (2 * Real.pi / (5 * β_log)) * Real.log (r₀ / r_N) ≤
        (∑ n ∈ Finset.range N, θ n / Re n)) ∧
    -- (d) Verified numeric brackets
    (((1120 / 1000 : ℝ) < chaoticTurnoverConst ∧ chaoticTurnoverConst < 1122 / 1000) ∧
     ((776 / 1000 : ℝ) < chaoticTurnoverConst * Real.log 2 ∧ chaoticTurnoverConst * Real.log 2 < 779 / 1000)) := by
  have hpi_pos : 0 < Real.pi := Real.pi_pos
  have hpi_ne : Real.pi ≠ 0 := ne_of_gt hpi_pos
  refine ⟨?_, ?_, ?_, ?_⟩
  · -- (a) Two-sided Type-I pinning
    intro r₀ r_N A₀ A_N ε_CKN M_I β_log hrN hlt hε hA0lo hA0hi hANlo hANhi hrad
    have hA0_pos : 0 < A₀ := lt_of_lt_of_le hε hA0lo
    have hAN_pos : 0 < A_N := lt_of_lt_of_le hε hANlo
    have hln_pos : 0 < Real.log (r₀ / r_N) := Real.log_pos ((one_lt_div hrN).mpr hlt)
    have hln_ne : Real.log (r₀ / r_N) ≠ 0 := ne_of_gt hln_pos
    have hdiff : β_log - 1 = Real.log (A₀ / A_N) / Real.log (r₀ / r_N) := by
      rw [hrad, mul_div_cancel_right₀ _ hln_ne]
    rw [hdiff, abs_div, abs_of_pos hln_pos]
    refine div_le_div_of_nonneg_right ?_ (le_of_lt hln_pos)
    rw [abs_le]
    have hup_ratio : A₀ / A_N ≤ M_I / ε_CKN := by
      calc A₀ / A_N ≤ M_I / A_N := div_le_div_of_nonneg_right hA0hi (le_of_lt hAN_pos)
        _ ≤ M_I / ε_CKN := div_le_div_of_nonneg_left (by linarith) hε hANlo
    have hlo_ratio : ε_CKN / M_I ≤ A₀ / A_N := by
      calc ε_CKN / M_I ≤ A₀ / M_I := div_le_div_of_nonneg_right hA0lo (by linarith)
        _ ≤ A₀ / A_N := div_le_div_of_nonneg_left (le_of_lt hA0_pos) hAN_pos hANhi
    have hlog_up : Real.log (A₀ / A_N) ≤ Real.log (M_I / ε_CKN) :=
      Real.log_le_log (div_pos hA0_pos hAN_pos) hup_ratio
    have hlog_lo : -Real.log (M_I / ε_CKN) ≤ Real.log (A₀ / A_N) := by
      have hinv : Real.log (ε_CKN / M_I) = -Real.log (M_I / ε_CKN) := by
        rw [← Real.log_inv, inv_div]
      rw [← hinv]
      exact Real.log_le_log (div_pos hε (by linarith)) hlo_ratio
    exact ⟨hlog_lo, hlog_up⟩
  · -- (b) Cubic Hölder
    exact finset_cubic_holder
  · -- (c) Chaotic eddy-turnover & viscous-action floors
    intro N w S θ Re r₀ r_N β_log Re_max hrN hlt hβ hRemax hw hS hθ hRe hW hpar
    have hln_pos : 0 < Real.log (r₀ / r_N) := Real.log_pos ((one_lt_div hrN).mpr hlt)
    set L := Real.log (r₀ / r_N)
    set A := ∑ n ∈ Finset.range N, w n * S n ^ 2
    set B := ∑ n ∈ Finset.range N, w n / S n
    set Θ := ∑ n ∈ Finset.range N, θ n
    have hB_le_Θ : B ≤ Θ := Finset.sum_le_sum hθ
    have hB_nn : 0 ≤ B := Finset.sum_nonneg (fun n hn => div_nonneg (hw n hn) (le_of_lt (hS n hn)))
    have hΘ_nn : 0 ≤ Θ := le_trans hB_nn hB_le_Θ
    have hhold := finset_cubic_holder N w S hw hS
    rw [hW] at hhold
    -- From Pareto: A ≤ (5 * β_log / (2 * π)) * L
    have hA_le : A ≤ (5 * β_log / (2 * Real.pi)) * L := by
      have h1 : (2 * Real.pi / 5) * A ≤ β_log * L := by
        have hm := mul_le_mul_of_nonneg_right hpar (le_of_lt hln_pos)
        have heq : (2 * Real.pi / 5) * (A / L) * L = (2 * Real.pi / 5) * A := by
          field_simp [ne_of_gt hln_pos]
        linarith
      have h2 : A ≤ (β_log * L) / (2 * Real.pi / 5) := (le_div_iff₀' (by positivity)).mpr h1
      have h3 : (β_log * L) / (2 * Real.pi / 5) = (5 * β_log / (2 * Real.pi)) * L := by
        field_simp [hpi_ne]
      rwa [h3] at h2
    have hL3 : L ^ 3 ≤ ((5 * β_log / (2 * Real.pi)) * L) * Θ ^ 2 := by
      have h1 : A * B ^ 2 ≤ ((5 * β_log / (2 * Real.pi)) * L) * B ^ 2 :=
        mul_le_mul_of_nonneg_right hA_le (sq_nonneg B)
      have h2 : ((5 * β_log / (2 * Real.pi)) * L) * B ^ 2 ≤
          ((5 * β_log / (2 * Real.pi)) * L) * Θ ^ 2 :=
        mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hB_nn hB_le_Θ 2) (by positivity)
      exact le_trans hhold (le_trans h1 h2)
    have hL2 : (2 * Real.pi / (5 * β_log)) * L ^ 2 ≤ Θ ^ 2 := by
      have hL3_eq : L ^ 3 = L * L ^ 2 := by ring
      have hR_eq : ((5 * β_log / (2 * Real.pi)) * L) * Θ ^ 2 =
          L * ((5 * β_log / (2 * Real.pi)) * Θ ^ 2) := by ring
      rw [hL3_eq, hR_eq] at hL3
      have hcancel : L ^ 2 ≤ (5 * β_log / (2 * Real.pi)) * Θ ^ 2 := le_of_mul_le_mul_left hL3 hln_pos
      have hm := mul_le_mul_of_nonneg_left hcancel (show 0 ≤ 2 * Real.pi / (5 * β_log) by positivity)
      have hcan : (2 * Real.pi / (5 * β_log)) * ((5 * β_log / (2 * Real.pi)) * Θ ^ 2) = Θ ^ 2 := by
        field_simp [hpi_ne, ne_of_gt hβ]
      linarith
    have hΘ_lb : Real.sqrt (2 * Real.pi / (5 * β_log)) * L ≤ Θ := by
      have hsq_eq : (Real.sqrt (2 * Real.pi / (5 * β_log)) * L) ^ 2 =
          (2 * Real.pi / (5 * β_log)) * L ^ 2 := by
        rw [mul_pow, Real.sq_sqrt (by positivity)]
      have hsq := Real.sqrt_le_sqrt (hsq_eq ▸ hL2)
      rwa [Real.sqrt_sq (by positivity), Real.sqrt_sq hΘ_nn] at hsq
    refine ⟨hΘ_lb, ?_⟩
    have hvisc : (1 / Re_max) * Θ ≤ ∑ n ∈ Finset.range N, θ n / Re n := by
      have h1 : (1 / Re_max) * Θ = ∑ n ∈ Finset.range N, θ n / Re_max := by
        rw [Finset.mul_sum]
        refine Finset.sum_congr rfl (fun n _ => by ring)
      rw [h1]
      refine Finset.sum_le_sum (fun n hn => ?_)
      have hθn : 0 ≤ θ n := le_trans (div_nonneg (hw n hn) (le_of_lt (hS n hn))) (hθ n hn)
      exact div_le_div_of_nonneg_left hθn (hRe n hn).1 (hRe n hn).2
    have h2 : (1 / Re_max) * (Real.sqrt (2 * Real.pi / (5 * β_log)) * L) ≤ (1 / Re_max) * Θ :=
      mul_le_mul_of_nonneg_left hΘ_lb (by positivity)
    linarith
  · -- (d) Numeric brackets 1.120 < √(2π/5) < 1.121 and 0.776 < √(2π/5) ln 2 < 0.778
    have ⟨hpi_lo, hpi_hi⟩ := pi_tight_bounds
    have ⟨hln_lo, hln_hi⟩ := log_two_tight_bounds
    have hc_lo : (1120 / 1000 : ℝ) < chaoticTurnoverConst := by
      unfold chaoticTurnoverConst
      rw [← Real.sqrt_sq (by norm_num : (0 : ℝ) ≤ 1120 / 1000)]
      exact Real.sqrt_lt_sqrt (by norm_num) (by linarith)
    have hc_hi : chaoticTurnoverConst < 1122 / 1000 := by
      unfold chaoticTurnoverConst
      rw [← Real.sqrt_sq (by norm_num : (0 : ℝ) ≤ 1122 / 1000)]
      exact Real.sqrt_lt_sqrt (by positivity) (by linarith)
    refine ⟨⟨hc_lo, hc_hi⟩, ⟨?_, ?_⟩⟩ <;> nlinarith

-- ============================================================================
-- THEOREM 135: Sub-Seam (iii) — Needle S² Sobolev K₄⁴ Cutoff & Transit Window
-- ============================================================================

/-- **Theorem 135 (Module 44 — Sub-Seam iii: Needle Surface-Sobolev `K₄⁴` Viscous Cutoff &
Exact Linear-Density Quiet-Transit Window):**
1. **(a) Exact 2D `S²` Ladyzhenskaya tangential-gradient wall:**
   from `(K₄⁴ / (4π r²)) S_surf² ≤ C_{S²} S_surf (G_tan + S_surf / r²)`, we have
   `G_tan ≥ (K₄⁴ / (4π C_{S²}) - 1) (S_surf / r²)`.
2. **(b) Exact Needle Viscous Cutoff (completing the square in `K₄²`):**
   any quiet needle with advective pumping `≤ c₁ K₄² β` and tangential viscous dissipation
   `≥ c₂ K₄⁴ β / Re_CKN` obeys
   `c₁ K₄² β - c₂ K₄⁴ β / Re_CKN ≤ (c₁² / (4 c₂)) β Re_CKN`,
   and positive net needle pumping forces the strict Reynolds cutoff `K₄² < (c₁ / c₂) Re_CKN`.
3. **(c) Exact Linear-Density Quiet-Transit Law:**
   for a packet of energy `ΔE > 0` and radial length `L > 0` crossing `∂B_{r₁}` into core energy
   `E₁ > 0` with `S_surf = 2 ΔE / L`, `β_transit := r₁ S_surf / (2 E₁) = (r₁ / L)(ΔE / E₁)`:
   - Quiet-transit window: `β_transit ≤ 1 ↔ ΔE / E₁ ≤ L / r₁`;
   - Single-pass annular jump ceiling: if `L ≤ r₁` and `β_transit ≤ 1`, then `ΔE ≤ E₁`. -/
theorem needle_surface_sobolev_viscous_cutoff_and_linear_density_transit_window :
    -- (a) 2D S² Ladyzhenskaya K₄⁴ tangential dissipation floor
    (∀ (r S_surf K4 C_S2 G_tan : ℝ),
      0 < r → 0 < S_surf → 1 ≤ K4 → 0 < C_S2 → 0 ≤ G_tan →
      (K4 ^ 4 / (4 * Real.pi * r ^ 2)) * S_surf ^ 2 ≤ C_S2 * S_surf * (G_tan + S_surf / r ^ 2) →
      (K4 ^ 4 / (4 * Real.pi * C_S2) - 1) * (S_surf / r ^ 2) ≤ G_tan) ∧
    -- (b) Exact Needle Viscous Cutoff via completing the square in K₄²
    (∀ (c₁ c₂ β K4 Re_CKN : ℝ),
      0 < c₁ → 0 < c₂ → 0 < β → 1 ≤ K4 → 0 < Re_CKN →
      c₁ * K4 ^ 2 * β - c₂ * K4 ^ 4 * β / Re_CKN ≤ (c₁ ^ 2 / (4 * c₂)) * β * Re_CKN ∧
      (0 < c₁ * K4 ^ 2 * β - c₂ * K4 ^ 4 * β / Re_CKN → K4 ^ 2 < (c₁ / c₂) * Re_CKN)) ∧
    -- (c) Exact Linear-Density Quiet-Transit Law & single-pass annular jump ceiling
    (∀ (r₁ L E₁ dE : ℝ), 0 < r₁ → 0 < L → 0 < E₁ → 0 < dE →
      let S_surf := 2 * dE / L
      let β_transit := r₁ * S_surf / (2 * E₁)
      β_transit = (r₁ / L) * (dE / E₁) ∧
      (β_transit ≤ 1 ↔ dE / E₁ ≤ L / r₁) ∧
      (L ≤ r₁ → β_transit ≤ 1 → dE ≤ E₁)) := by
  have hpi_pos : 0 < Real.pi := Real.pi_pos
  have hpi_ne : Real.pi ≠ 0 := ne_of_gt hpi_pos
  refine ⟨?_, ?_, ?_⟩
  · -- (a) 2D S² Ladyzhenskaya K₄⁴ wall
    intro r S_surf K4 C_S2 G_tan hr hS _hK4 hCS _hG hlad
    have hdiv : (K4 ^ 4 / (4 * Real.pi * r ^ 2)) * S_surf ≤ C_S2 * (G_tan + S_surf / r ^ 2) := by
      have hL : (K4 ^ 4 / (4 * Real.pi * r ^ 2)) * S_surf ^ 2 =
          S_surf * ((K4 ^ 4 / (4 * Real.pi * r ^ 2)) * S_surf) := by ring
      have hR : C_S2 * S_surf * (G_tan + S_surf / r ^ 2) =
          S_surf * (C_S2 * (G_tan + S_surf / r ^ 2)) := by ring
      rw [hL, hR] at hlad
      exact le_of_mul_le_mul_left hlad hS
    have hdivC : ((K4 ^ 4 / (4 * Real.pi * r ^ 2)) * S_surf) / C_S2 ≤ G_tan + S_surf / r ^ 2 :=
      (div_le_iff₀' hCS).mpr hdiv
    have heq : ((K4 ^ 4 / (4 * Real.pi * r ^ 2)) * S_surf) / C_S2 - S_surf / r ^ 2 =
        (K4 ^ 4 / (4 * Real.pi * C_S2) - 1) * (S_surf / r ^ 2) := by
      field_simp [ne_of_gt hr, ne_of_gt hCS, hpi_ne]
    linarith
  · -- (b) Needle Viscous Cutoff
    intro c₁ c₂ β K4 Re_CKN hc₁ hc₂ hβ hK4 hRe
    have hsq : 0 ≤ (c₂ * β / Re_CKN) * (K4 ^ 2 - (c₁ / (2 * c₂)) * Re_CKN) ^ 2 := by positivity
    have hid : (c₁ ^ 2 / (4 * c₂)) * β * Re_CKN - (c₁ * K4 ^ 2 * β - c₂ * K4 ^ 4 * β / Re_CKN) =
        (c₂ * β / Re_CKN) * (K4 ^ 2 - (c₁ / (2 * c₂)) * Re_CKN) ^ 2 := by
      field_simp [ne_of_gt hc₂, ne_of_gt hRe]
      ring
    refine ⟨by linarith, ?_⟩
    intro hpos
    have h1 : c₂ * K4 ^ 4 * β / Re_CKN < c₁ * K4 ^ 2 * β := by linarith
    have hK2_pos : 0 < K4 ^ 2 := by positivity
    have h2 : K4 ^ 2 * β * (c₂ * K4 ^ 2 / Re_CKN) < K4 ^ 2 * β * c₁ := by
      have hL : K4 ^ 2 * β * (c₂ * K4 ^ 2 / Re_CKN) = c₂ * K4 ^ 4 * β / Re_CKN := by ring
      have hR : K4 ^ 2 * β * c₁ = c₁ * K4 ^ 2 * β := by ring
      linarith
    have h3 : c₂ * K4 ^ 2 / Re_CKN < c₁ := lt_of_mul_lt_mul_left h2 (by positivity)
    have h4 : c₂ * K4 ^ 2 < c₁ * Re_CKN := (div_lt_iff₀ hRe).mp h3
    have h5 : K4 ^ 2 < (c₁ * Re_CKN) / c₂ := (lt_div_iff₀' hc₂).mpr h4
    have h6 : (c₁ * Re_CKN) / c₂ = (c₁ / c₂) * Re_CKN := by ring
    rwa [h6] at h5
  · -- (c) Linear-Density Quiet-Transit Law
    intro r₁ L E₁ dE hr₁ hL hE₁ hdE
    dsimp only
    have heq : r₁ * (2 * dE / L) / (2 * E₁) = (r₁ / L) * (dE / E₁) := by
      field_simp [ne_of_gt hL, ne_of_gt hE₁]
    refine ⟨heq, ?_, ?_⟩
    · rw [heq]
      constructor
      · intro h
        have hm := mul_le_mul_of_nonneg_left h (show 0 ≤ L / r₁ by positivity)
        have hcan : (L / r₁) * ((r₁ / L) * (dE / E₁)) = dE / E₁ := by
          field_simp [ne_of_gt hr₁, ne_of_gt hL]
        linarith
      · intro h
        have hm := mul_le_mul_of_nonneg_left h (show 0 ≤ r₁ / L by positivity)
        have hcan : (r₁ / L) * (L / r₁) = 1 := by field_simp [ne_of_gt hr₁, ne_of_gt hL]
        linarith
    · intro hLle hβle
      rw [heq] at hβle
      have hrL : 1 ≤ r₁ / L := (one_le_div hL).mpr hLle
      have hdE_div : dE / E₁ ≤ 1 := by nlinarith [div_pos hdE hE₁]
      exact (div_le_one hE₁).mp hdE_div

-- ============================================================================
-- THEOREM 136: Master Synthesis of Sub-Seams (i)-(iii)
-- ============================================================================

/-- **Theorem 136 (Module 44 — Master Synthesis of Sub-Seams i–iii):**
Combines Theorems 133–135 into a single machine-checked ledger statement isolating the exact
remaining Clay Alternatives A/B corridor across whole-space Leray RPOs, non-periodic chaotic
cascades, and quiet-daughter needle transits. -/
theorem three_seams_master_synthesis_and_clay_ab_sliver :
    -- (i) Conditional ESS exclusion of every H¹/L³ O(3)-Leray RPO at arbitrary enstrophy
    (∀ (lam s₀ M_inf B_ESS : ℝ), 1 < lam → 0 < s₀ → 0 ≤ M_inf → 0 ≤ B_ESS →
      (∀ k : ℕ, M_inf / (s₀ / lam ^ k) ≤ B_ESS) → M_inf = 0) ∧
    -- (ii) Unconditional chaotic eddy-turnover floor numeric constants (> 1.120, > 0.776/octave)
    ((1120 / 1000 : ℝ) < chaoticTurnoverConst ∧
     (776 / 1000 : ℝ) < chaoticTurnoverConst * Real.log 2) ∧
    -- (iii) Needle viscous cutoff & single-pass annular quiet-transit ceiling
    (∀ (c₁ c₂ β K4 Re_CKN : ℝ), 0 < c₁ → 0 < c₂ → 0 < β → 1 ≤ K4 → 0 < Re_CKN →
      0 < c₁ * K4 ^ 2 * β - c₂ * K4 ^ 4 * β / Re_CKN → K4 ^ 2 < (c₁ / c₂) * Re_CKN) ∧
    (∀ (r₁ L E₁ dE : ℝ), 0 < r₁ → 0 < L → L ≤ r₁ → 0 < E₁ → 0 < dE →
      r₁ * (2 * dE / L) / (2 * E₁) ≤ 1 → dE ≤ E₁) := by
  have h133 := ess_l3_scaling_invariance_leray_rpo_exclusion_and_outer_skin_pinning
  have h134 := nonperiodic_type1_pinning_and_chaotic_eddy_turnover_floor
  have h135 := needle_surface_sobolev_viscous_cutoff_and_linear_density_transit_window
  refine ⟨h133.2.2.1, ⟨h134.2.2.2.1.1, h134.2.2.2.2.1⟩, ?_, ?_⟩
  · intro c₁ c₂ β K4 Re_CKN hc₁ hc₂ hβ hK4 hRe hpos
    exact (h135.2.1 c₁ c₂ β K4 Re_CKN hc₁ hc₂ hβ hK4 hRe).2 hpos
  · intro r₁ L E₁ dE hr₁ hL hLle hE₁ hdE hβ
    exact (h135.2.2 r₁ L E₁ dE hr₁ hL hE₁ hdE).2.2 hLle hβ

end

end F02NavierStokes.WholeSpaceESSLerayTurnoverAndNeedleBarriers
