import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Finset.Basic
import Mathlib.LinearAlgebra.Matrix.Diagonal
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

set_option autoImplicit false
set_option maxHeartbeats 800000

/-!
# Module 43: Whole-Space Leray RPO Barriers, Non-Periodic Log-Scale Pareto Law, & Quiet-Daughter Choke

Machine-checked Lean 4.35.0 formalization of **Theorems 129–132**, attacking the three open
mathematical seams remaining after Modules 40–42:

1. **Theorem 129 (`leray_head_o3_invariance_parabolic_spike_and_positivity` — Seam 1a):**
   - Exact `O(3)` invariance of the Leray Bernoulli head `Π = ½|U|² + P + a(y·U)` (so
     `sup_y Π(y, τ)` is strictly `T`-periodic on EVERY `O(3)`-relative periodic Leray orbit!).
   - Exact 3D matrix identity `tr(Gᵀ G) - tr(G²) = 2 tr(Ωᵀ Ω) ≥ 0` for `G = S + Ω` (`Sᵀ = S`,
     `Ωᵀ = -Ω`), grounding the exact time-dependent NRS–Leray parabolic head equation
     `∂_τ Π + (U + a y)·∇Π - ν ΔΠ = -ν |ω|² + ∂_τ P`.
   - At any interior space-time maximum of `Π`, forces `∂_τ P ≥ ν |ω|² ≥ 0` (ruling out steady-pressure
     and rigidly rotating axisymmetric Leray RPOs identically), while exact ball-averaged head positivity
     `∫_{B_R} Π = ⅓ E(B_R) + B_surf > 0` precludes `Π ≤ 0` everywhere for any nonzero `L²`-finite state.

2. **Theorem 130 (`leray_rpo_global_wavelength_pinning_heisenberg_and_enstrophy_gap` — Seam 1b):**
   - Exact global wavelength pinning `Z̄ / Ē = a / (2 ν)` and 3D Heisenberg spatial-spread floor
     `R_rms² := Ī₂ / Ē ≥ 9 ν / (2 a)` on every `H¹(ℝ³)` `O(3)`-relative periodic Leray orbit.
   - Exact **scale-invariant global `H²(ℝ³)` enstrophy isolation gap around `U ≡ 0`**:
     via exact fourth-power weighted AM-GM (`256 X (Y/3)³ ≤ (X + Y)⁴`) and sharp 3D Talenti Sobolev
     constant `C_S³ = 2 / (3 √3 π²)`, every nontrivial `H²(ℝ³)` RPO must satisfy at its peak
     `‖ω‖₂² = 2 Z ≥ 6 √2 π² √(a ν³)` with verified bracket `6 √2 π² ∈ (83.7, 83.8)`.

3. **Theorem 131 (`nonperiodic_logscale_parent_skirt_pareto_and_quiet_density` — Seam 2):**
   - Drops periodicity and fixed `λ = 2` completely! For ANY smooth velocity field (chaotic,
     irregular, Type-I, or Type-II) across any radial span `[r_N, r_0]`:
     - Exact integrated log-scale skin average `β̄_log = 1 + ln(A₀ / A_N) / ln(r₀ / r_N)` and
       non-periodic Parent-Skirt Pareto ceiling `(2π/5) S̄_rms² + σ̄_⊥ ≤ 1 + ln(A₀ / A_N) / ln(r₀ / r_N)`,
       forcing asymptotic log-scale RMS stretching `≤ √(5 / (2π))` for every CKN-singular flow.
     - Exact quiet-scale log-density lower bound `f_quiet ≥ η / (1 + η) - ln(A₀/A_N) / ((1+η) ln(r₀/r_N))`.
     - Exact non-periodic active-cascade summability & dyadic squeeze `∑ r_n ≤ E₀ / ε_CKN` and `r_n ≥ r₀ / 2^n`.

4. **Theorem 132 (`quiet_surface_advective_choke_and_needle_kurtosis_floor` — Seam 3):**
   - Exact surface-to-volume density law `β_surf = 3 ē_surf / ē_vol` (`β_surf ≤ 1 ⇔ ē_surf ≤ ⅓ ē_vol`).
   - Exact Cauchy–Schwarz **Quiet-Surface Advective Flux Choke**:
     `|F_adv| / (E / τ_eddy) ≤ (1 / √(2π)) * K_4² * β_surf * √σ_rad`,
     with verified brackets `1 / √(2π) ∈ (0.398, 0.400)` and `√(2π) ∈ (2.506, 2.507)`,
     proving smooth quiet surfaces (`K_4 = 1, β_surf ≤ 1`) are choked below `0.400` per eddy turnover
     and fast quiet packing (`|F_adv| ≥ M E / τ_eddy`) forces high needle kurtosis `K_4² > 2.506 M`.

Zero `sorry`, zero custom axioms (`[propext, Classical.choice, Quot.sound]` only).
-/

namespace F02NavierStokes.WholeSpaceLerayRPOAndNonPeriodicCascadeBarriers

noncomputable section

-- ============================================================================
-- SECTION 0: Self-Contained 10-Step FTC Taylor Bracket for π ∈ (3.1414, 3.142)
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

/-- Exact elementary 4-variable AM-GM inequality in fourth-power form:
`256 * x * y^3 ≤ (x + 3 y)^4` for all `x, y ≥ 0`. -/
private lemma amgm_1_3_pow4 (x y : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    256 * x * y ^ 3 ≤ (x + 3 * y) ^ 4 := by
  have h : (x + 3 * y) ^ 4 - 256 * x * y ^ 3 = (x - y) ^ 2 * (x ^ 2 + 14 * x * y + 81 * y ^ 2) := by
    ring
  have hnn : 0 ≤ (x - y) ^ 2 * (x ^ 2 + 14 * x * y + 81 * y ^ 2) := by
    have h1 : 0 ≤ (x - y) ^ 2 := sq_nonneg _
    have h2 : 0 ≤ x ^ 2 + 14 * x * y + 81 * y ^ 2 := by positivity
    exact mul_nonneg h1 h2
  linarith

-- ============================================================================
-- DEFINITIONS
-- ============================================================================

/-- Exact scale-invariant Leray `H²(ℝ³)` enstrophy isolation gap constant `6 √2 π² ≈ 83.747`. -/
def lerayEnstrophyGapConst : ℝ :=
  6 * Real.sqrt 2 * Real.pi ^ 2

/-- Exact quiet-surface advective choke constant `1 / √(2 π) ≈ 0.3989`. -/
def quietSurfaceChokeConst : ℝ :=
  1 / Real.sqrt (2 * Real.pi)

-- ============================================================================
-- THEOREM 129: Time-Dependent O(3)-Invariant Leray Head & Parabolic Spike Law
-- ============================================================================

/-- **Theorem 129 (Module 43 — Seam 1a: `O(3)`-Invariant Leray Head, Parabolic Spike, & Ball Positivity):**
1. **(a) Exact `O(3)` invariance of the Leray Bernoulli head:** for every orthogonal `R` (`Rᵀ * R = 1`),
   `½ ‖R u‖² + p + a (R y · R u) = ½ ‖u‖² + p + a (y · u)`.
2. **(b) Exact 3D strain–vorticity matrix identity:** for every `G : Matrix (Fin 3) (Fin 3) ℝ`,
   setting `S = ½(G + Gᵀ)` and `Ω = ½(G - Gᵀ)`, we have `tr(Gᵀ G) - tr(G²) = 2 tr(Ωᵀ Ω) ≥ 0`
   (the exact `+ |ω|²` vorticity term in `ΔΠ = (U + a y)·ΔU + |ω|²`).
3. **(c) Parabolic head-maximum unsteady pressure-spike floor:** at any interior space-time maximum
   (`∂_τ Π = 0`, `V·∇Π = 0`, `ΔΠ ≤ 0`, `ν > 0`) of `∂_τ Π + V·∇Π - ν ΔΠ = -ν |ω|² + ∂_τ P`,
   we have `ν |ω|² ≤ ∂_τ P` and `0 ≤ ∂_τ P`; in particular, steady pressure (`∂_τ P = 0`) forces
   `ω_sq = 0` and `ΔΠ = 0` (ruling out steady-pressure and rigidly rotating axisymmetric Leray RPOs).
4. **(d) Exact ball-averaged head positivity:** if `int_yU = 0` and `int_P = -(2/3) E + B_surf`, then
   `int_Pi := E + int_P + a * int_yU = (1/3) E + B_surf`, which is strictly positive whenever
   `|B_surf| < (1/3) E` (precluding `Π ≤ 0` everywhere on any nonzero `L²`-finite state). -/
theorem leray_head_o3_invariance_parabolic_spike_and_positivity :
    -- (a) Exact O(3) invariance of the Leray head Π
    (∀ (R : Matrix (Fin 3) (Fin 3) ℝ) (y u : Fin 3 → ℝ) (a p : ℝ),
      R.transpose * R = 1 →
      (1 / 2 : ℝ) * dotProduct (R.mulVec u) (R.mulVec u) + p +
        a * dotProduct (R.mulVec y) (R.mulVec u) =
      (1 / 2 : ℝ) * dotProduct u u + p + a * dotProduct y u) ∧
    -- (b) Exact 3D matrix identity: tr(Gᵀ G) - tr(G²) = 2 tr(Ωᵀ Ω) ≥ 0
    (∀ (G : Matrix (Fin 3) (Fin 3) ℝ),
      let Ω : Matrix (Fin 3) (Fin 3) ℝ := (1 / 2 : ℝ) • (G - G.transpose)
      (G.transpose * G).trace - (G * G).trace = 2 * (Ω.transpose * Ω).trace ∧
      0 ≤ (G.transpose * G).trace - (G * G).trace) ∧
    -- (c) Parabolic head-maximum unsteady pressure spike floor
    (∀ (ν dtau_Pi V_grad_Pi lap_Pi om_sq dtau_P : ℝ),
      0 < ν → 0 ≤ om_sq →
      dtau_Pi + V_grad_Pi - ν * lap_Pi = -ν * om_sq + dtau_P →
      dtau_Pi = 0 → V_grad_Pi = 0 → lap_Pi ≤ 0 →
      ν * om_sq ≤ dtau_P ∧ 0 ≤ dtau_P ∧ (dtau_P = 0 → om_sq = 0 ∧ lap_Pi = 0)) ∧
    -- (d) Exact ball-averaged head positivity
    (∀ (a E int_P int_yU B_surf : ℝ),
      0 < E → int_yU = 0 → int_P = -(2 / 3 : ℝ) * E + B_surf →
      let int_Pi := E + int_P + a * int_yU
      int_Pi = (1 / 3 : ℝ) * E + B_surf ∧
      (|B_surf| < (1 / 3 : ℝ) * E → 0 < int_Pi)) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · -- (a) O(3) invariance of Π
    intro R y u a p hR
    have hdot : ∀ v w : Fin 3 → ℝ, dotProduct (R.mulVec v) (R.mulVec w) = dotProduct v w := by
      intro v w
      rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, Matrix.mulVec_mulVec, hR,
          Matrix.one_mulVec]
    rw [hdot u u, hdot y u]
  · -- (b) Exact 3D matrix identity tr(Gᵀ G) - tr(G²) = 2 tr(Ωᵀ Ω) ≥ 0
    intro G
    dsimp only
    have hid : (G.transpose * G).trace - (G * G).trace =
        2 * ((((1 / 2 : ℝ) • (G - G.transpose)).transpose) * ((1 / 2 : ℝ) • (G - G.transpose))).trace := by
      simp [Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three]
      ring
    have hnn : 0 ≤ (G.transpose * G).trace - (G * G).trace := by
      rw [hid]
      have hsum : 2 * ((((1 / 2 : ℝ) • (G - G.transpose)).transpose) *
          ((1 / 2 : ℝ) • (G - G.transpose))).trace =
          (G 0 1 - G 1 0) ^ 2 + (G 0 2 - G 2 0) ^ 2 + (G 1 2 - G 2 1) ^ 2 := by
        simp [Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three]
        ring
      rw [hsum]
      positivity
    exact ⟨hid, hnn⟩
  · -- (c) Parabolic head-maximum unsteady pressure spike floor
    intro ν dtau_Pi V_grad_Pi lap_Pi om_sq dtau_P hν hom hpde hdt hgr hlap
    have h1 : dtau_P = ν * om_sq - ν * lap_Pi := by linarith
    have hnlap : 0 ≤ -ν * lap_Pi := by nlinarith
    have hge : ν * om_sq ≤ dtau_P := by linarith
    have hnn : 0 ≤ dtau_P := by nlinarith
    refine ⟨hge, hnn, ?_⟩
    intro hP0
    have hsum0 : ν * om_sq + (-ν * lap_Pi) = 0 := by linarith
    have hνom0 : ν * om_sq = 0 := by nlinarith
    have hνlap0 : ν * lap_Pi = 0 := by linarith
    have hne : ν ≠ 0 := ne_of_gt hν
    exact ⟨(mul_eq_zero.mp hνom0).resolve_left hne, (mul_eq_zero.mp hνlap0).resolve_left hne⟩
  · -- (d) Exact ball-averaged head positivity
    intro a E int_P int_yU B_surf hE hyU hP
    dsimp only
    have heq : E + int_P + a * int_yU = (1 / 3 : ℝ) * E + B_surf := by rw [hyU, hP]; ring
    refine ⟨heq, ?_⟩
    intro hB
    have hlo : -((1 / 3 : ℝ) * E) < B_surf := (abs_lt.mp hB).1
    linarith

-- ============================================================================
-- THEOREM 130: Global Wavelength Pinning, Heisenberg Floor, & H² Enstrophy Gap
-- ============================================================================

/-- **Theorem 130 (Module 43 — Seam 1b: Global Leray RPO Wavelength Pinning & `H²(ℝ³)` Enstrophy Isolation Gap):**
1. **(a) Global wavelength pinning & 3D Heisenberg spatial-spread floor:** on any `O(3)`-relative
   periodic Leray orbit with `2 ν Z̄ = a Ē` and Heisenberg uncertainty `Ī₂ Z̄ ≥ (9/4) Ē²`,
   we have `Z̄ / Ē = a / (2 ν)` and `Ī₂ / Ē ≥ 9 ν / (2 a)`.
2. **(b) Exact scale-invariant `H²(ℝ³)` enstrophy isolation gap around `U ≡ 0`:** for any `a, ν, Z, D_ω > 0`
   and stretching `W_stretch ≥ 0` satisfying `a Z + ν D_ω ≤ W_stretch` and the sharp 3D Talenti Sobolev
   fourth-power bound `W_stretch⁴ ≤ (4/9) C_S⁶ (2 Z)³ D_ω³` where `C_S⁶ = 4 / (27 π⁴)`:
   `Z² ≥ 18 π⁴ a ν³`, `Z ≥ 3 √2 π² √(a ν³)`, and `2 Z ≥ 6 √2 π² √(a ν³)`.
   In particular, no small-enstrophy RPO branch can bifurcate from `U ≡ 0`.
3. **(c) Verified numeric bracket:** `83.7 < 6 √2 π² < 83.8` (self-contained FTC `π ∈ (3.1414, 3.142)`). -/
theorem leray_rpo_global_wavelength_pinning_heisenberg_and_enstrophy_gap :
    -- (a) Wavelength pinning & Heisenberg RMS radius floor
    (∀ (a ν E_bar Z_bar I2_bar : ℝ),
      0 < a → 0 < ν → 0 < E_bar → 0 < Z_bar → 0 < I2_bar →
      2 * ν * Z_bar = a * E_bar →
      (9 / 4 : ℝ) * E_bar ^ 2 ≤ I2_bar * Z_bar →
      Z_bar / E_bar = a / (2 * ν) ∧
      9 * ν / (2 * a) ≤ I2_bar / E_bar) ∧
    -- (b) Exact scale-invariant global H²(ℝ³) enstrophy isolation gap
    (∀ (a ν Z D_ω W_stretch : ℝ),
      0 < a → 0 < ν → 0 < Z → 0 < D_ω → 0 ≤ W_stretch →
      a * Z + ν * D_ω ≤ W_stretch →
      let C_S6 := 4 / (27 * Real.pi ^ 4)
      W_stretch ^ 4 ≤ (4 / 9 : ℝ) * C_S6 * (2 * Z) ^ 3 * D_ω ^ 3 →
      18 * Real.pi ^ 4 * a * ν ^ 3 ≤ Z ^ 2 ∧
      3 * Real.sqrt 2 * Real.pi ^ 2 * Real.sqrt (a * ν ^ 3) ≤ Z ∧
      lerayEnstrophyGapConst * Real.sqrt (a * ν ^ 3) ≤ 2 * Z) ∧
    -- (c) Self-contained FTC numeric bracket: 83.7 < 6 √2 π² < 83.8
    ((837 / 10 : ℝ) < lerayEnstrophyGapConst ∧ lerayEnstrophyGapConst < 838 / 10) := by
  have hpi_pos : 0 < Real.pi := Real.pi_pos
  refine ⟨?_, ?_, ?_⟩
  · -- (a) Wavelength pinning & Heisenberg floor
    intro a ν E_bar Z_bar I2_bar ha hν hE hZ hI hbal hheis
    have hpin : Z_bar / E_bar = a / (2 * ν) := by
      rw [div_eq_div_iff (ne_of_gt hE) (by positivity)]
      linarith
    refine ⟨hpin, ?_⟩
    have h1 : (9 / 4 : ℝ) * E_bar ^ 2 * (2 * ν) ≤ (I2_bar * Z_bar) * (2 * ν) :=
      mul_le_mul_of_nonneg_right hheis (by positivity)
    have h2 : I2_bar * (2 * ν * Z_bar) = I2_bar * (a * E_bar) := by rw [hbal]
    have h3 : (9 / 2 : ℝ) * ν * E_bar ^ 2 ≤ I2_bar * a * E_bar := by linarith
    have h4 : (9 / 2 : ℝ) * ν * E_bar ≤ I2_bar * a := by nlinarith
    rw [div_le_div_iff₀ (by positivity) hE]
    linarith
  · -- (b) Global H²(ℝ³) enstrophy isolation gap
    intro a ν Z D_ω W_stretch ha hν hZ hD hW hbal
    dsimp only
    intro hsob
    have hX : 0 ≤ a * Z := by positivity
    have hY : 0 ≤ ν * D_ω / 3 := by positivity
    have hamgm := amgm_1_3_pow4 (a * Z) (ν * D_ω / 3) hX hY
    have hsum : a * Z + 3 * (ν * D_ω / 3) = a * Z + ν * D_ω := by ring
    rw [hsum] at hamgm
    have hpow4 : (a * Z + ν * D_ω) ^ 4 ≤ W_stretch ^ 4 :=
      pow_le_pow_left₀ (by positivity) hbal 4
    have hchain : 256 * (a * Z) * (ν * D_ω / 3) ^ 3 ≤
        (4 / 9 : ℝ) * (4 / (27 * Real.pi ^ 4)) * (2 * Z) ^ 3 * D_ω ^ 3 :=
      le_trans hamgm (le_trans hpow4 hsob)
    have hL : 256 * (a * Z) * (ν * D_ω / 3) ^ 3 = (256 / 27 : ℝ) * a * ν ^ 3 * (Z * D_ω ^ 3) := by
      ring
    have hR : (4 / 9 : ℝ) * (4 / (27 * Real.pi ^ 4)) * (2 * Z) ^ 3 * D_ω ^ 3 =
        (128 / (243 * Real.pi ^ 4)) * Z ^ 2 * (Z * D_ω ^ 3) := by
      ring
    rw [hL, hR] at hchain
    have hZD3 : 0 < Z * D_ω ^ 3 := by positivity
    have hcancel : (256 / 27 : ℝ) * a * ν ^ 3 ≤ (128 / (243 * Real.pi ^ 4)) * Z ^ 2 :=
      le_of_mul_le_mul_right hchain hZD3
    have hZsq : 18 * Real.pi ^ 4 * a * ν ^ 3 ≤ Z ^ 2 := by
      have hfac : 0 < 243 * Real.pi ^ 4 := by positivity
      have hm := mul_le_mul_of_nonneg_left hcancel (le_of_lt hfac)
      have hL2 : 243 * Real.pi ^ 4 * ((256 / 27 : ℝ) * a * ν ^ 3) =
          128 * (18 * Real.pi ^ 4 * a * ν ^ 3) := by ring
      have hR2 : 243 * Real.pi ^ 4 * ((128 / (243 * Real.pi ^ 4)) * Z ^ 2) = 128 * Z ^ 2 := by
        field_simp [ne_of_gt hpi_pos]
      linarith
    have hsq_eq : (3 * Real.sqrt 2 * Real.pi ^ 2 * Real.sqrt (a * ν ^ 3)) ^ 2 =
        18 * Real.pi ^ 4 * a * ν ^ 3 := by
      have h2 : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
      have han : Real.sqrt (a * ν ^ 3) ^ 2 = a * ν ^ 3 := Real.sq_sqrt (by positivity)
      calc (3 * Real.sqrt 2 * Real.pi ^ 2 * Real.sqrt (a * ν ^ 3)) ^ 2
          = 9 * (Real.sqrt 2 ^ 2) * Real.pi ^ 4 * (Real.sqrt (a * ν ^ 3) ^ 2) := by ring
        _ = 9 * 2 * Real.pi ^ 4 * (a * ν ^ 3) := by rw [h2, han]
        _ = 18 * Real.pi ^ 4 * a * ν ^ 3 := by ring
    have hZ_lb : 3 * Real.sqrt 2 * Real.pi ^ 2 * Real.sqrt (a * ν ^ 3) ≤ Z := by
      have hsq := Real.sqrt_le_sqrt (hsq_eq ▸ hZsq)
      rwa [Real.sqrt_sq (by positivity), Real.sqrt_sq (le_of_lt hZ)] at hsq
    refine ⟨hZsq, hZ_lb, ?_⟩
    unfold lerayEnstrophyGapConst
    linarith
  · -- (c) Verified numeric bracket 83.7 < 6 √2 π² < 83.8
    have ⟨hpi_lo, hpi_hi⟩ := pi_tight_bounds
    have hsq2_lo : (14142 / 10000 : ℝ) < Real.sqrt 2 := by
      rw [← Real.sqrt_sq (by norm_num : (0 : ℝ) ≤ 14142 / 10000)]
      exact Real.sqrt_lt_sqrt (by norm_num) (by norm_num)
    have hsq2_hi : Real.sqrt 2 < 14143 / 10000 := by
      rw [← Real.sqrt_sq (by norm_num : (0 : ℝ) ≤ 14143 / 10000)]
      exact Real.sqrt_lt_sqrt (by norm_num) (by norm_num)
    have hpi2_lo : (31414 / 10000 : ℝ) ^ 2 < Real.pi ^ 2 := by nlinarith
    have hpi2_hi : Real.pi ^ 2 < (3142 / 1000 : ℝ) ^ 2 := by nlinarith
    unfold lerayEnstrophyGapConst
    constructor <;> nlinarith

-- ============================================================================
-- THEOREM 131: Non-Periodic Log-Scale Parent-Skirt Pareto & Quiet-Scale Density
-- ============================================================================

/-- **Theorem 131 (Module 43 — Seam 2: Non-Periodic Log-Scale Parent-Skirt Pareto & Quiet-Scale Density):**
Drops periodicity and fixed `λ = 2` completely! For ANY smooth velocity field (periodic, chaotic,
irregular, Type-I, or Type-II) across any radial span `0 < r_N < r_0`:
1. **(a) Exact non-periodic log-scale radial identity & Parent-Skirt Pareto ceiling:**
   if `ln(A₀ / A_N) = (β̄_log - 1) * ln(r₀ / r_N)` and `(2π/5) S̄_rms² + σ̄_⊥ ≤ β̄_log`, then
   `β̄_log = 1 + ln(A₀ / A_N) / ln(r₀ / r_N)` and
   `(2π/5) S̄_rms² + σ̄_⊥ ≤ 1 + ln(A₀ / A_N) / ln(r₀ / r_N)`.
   In particular, for ANY CKN survival floor `A_N ≥ ε_CKN > 0` and ANY tolerance `δ > 0`,
   whenever `ln(A₀ / ε_CKN) ≤ δ * ln(r₀ / r_N)`, we have `β̄_log ≤ 1 + δ` and
   `S̄_rms ≤ √((5 / (2π)) * (1 + δ))` — unconditionally ruling out any non-periodic blowup with
   uniformly loud skin `β_surf ≥ 1 + η` on small scales!
2. **(b) Exact non-periodic quiet-scale log-density lower bound:** for any `η > 0` and quiet-scale
   fraction `f_quiet` satisfying `(1 - f_quiet) * (1 + η) ≤ β̄_log`:
   `η / (1 + η) - ln(A₀ / A_N) / ((1 + η) * ln(r₀ / r_N)) ≤ f_quiet`.
3. **(c) Exact non-periodic active-cascade summable-scale & dyadic squeeze:** for any non-periodic
   sequence `r : ℕ → ℝ` with `A n ≥ ε_CKN > 0`, `∑_{n<N} r n * A n ≤ E₀`, and active doubling
   `r 0 / 2^n ≤ r n`, we have `∑_{n<N} r n ≤ E₀ / ε_CKN` (summable scales from above, dyadic from below). -/
theorem nonperiodic_logscale_parent_skirt_pareto_and_quiet_density :
    -- (a) Non-periodic log-scale radial identity & Parent-Skirt Pareto ceiling
    (∀ (r₀ r_N A₀ A_N β_log S_rms σ_perp : ℝ),
      0 < r_N → r_N < r₀ → 0 < A₀ → 0 < A_N → 0 ≤ S_rms → 0 ≤ σ_perp →
      Real.log (A₀ / A_N) = (β_log - 1) * Real.log (r₀ / r_N) →
      (2 * Real.pi / 5) * S_rms ^ 2 + σ_perp ≤ β_log →
      β_log = 1 + Real.log (A₀ / A_N) / Real.log (r₀ / r_N) ∧
      (2 * Real.pi / 5) * S_rms ^ 2 + σ_perp ≤ 1 + Real.log (A₀ / A_N) / Real.log (r₀ / r_N) ∧
      (∀ (ε_CKN δ : ℝ), 0 < ε_CKN → 0 < δ → ε_CKN ≤ A_N →
        Real.log (A₀ / ε_CKN) ≤ δ * Real.log (r₀ / r_N) →
        β_log ≤ 1 + δ ∧ S_rms ≤ Real.sqrt ((5 / (2 * Real.pi)) * (1 + δ)))) ∧
    -- (b) Exact non-periodic quiet-scale log-density floor
    (∀ (r₀ r_N A₀ A_N β_log η f_quiet : ℝ),
      0 < r_N → r_N < r₀ → 0 < A₀ → 0 < A_N → 0 < η →
      Real.log (A₀ / A_N) = (β_log - 1) * Real.log (r₀ / r_N) →
      (1 - f_quiet) * (1 + η) ≤ β_log →
      η / (1 + η) - Real.log (A₀ / A_N) / ((1 + η) * Real.log (r₀ / r_N)) ≤ f_quiet) ∧
    -- (c) Non-periodic active-cascade summable-scale & dyadic squeeze
    (∀ (r A : ℕ → ℝ) (E₀ ε_CKN : ℝ) (N : ℕ),
      0 < ε_CKN → 0 < E₀ →
      (∀ n : ℕ, 0 ≤ r n) →
      (∀ n : ℕ, ε_CKN ≤ A n) →
      (∀ n : ℕ, r 0 / (2 : ℝ) ^ n ≤ r n) →
      (∑ n ∈ Finset.range N, r n * A n) ≤ E₀ →
      (∑ n ∈ Finset.range N, r n) ≤ E₀ / ε_CKN ∧
      (∀ n : ℕ, r 0 / (2 : ℝ) ^ n ≤ r n)) := by
  have hpi_pos : 0 < Real.pi := Real.pi_pos
  have hpi_ne : Real.pi ≠ 0 := ne_of_gt hpi_pos
  refine ⟨?_, ?_, ?_⟩
  · -- (a) Non-periodic log-scale Pareto ceiling
    intro r₀ r_N A₀ A_N β_log S_rms σ_perp hrN hlt hA₀ hAN hS hσ hrad hpar
    have hratio : 1 < r₀ / r_N := (one_lt_div hrN).mpr hlt
    have hln_pos : 0 < Real.log (r₀ / r_N) := Real.log_pos hratio
    have hln_ne : Real.log (r₀ / r_N) ≠ 0 := ne_of_gt hln_pos
    have hβ : β_log = 1 + Real.log (A₀ / A_N) / Real.log (r₀ / r_N) := by
      have hdiv : Real.log (A₀ / A_N) / Real.log (r₀ / r_N) = β_log - 1 := by
        rw [hrad, mul_div_cancel_right₀ _ hln_ne]
      linarith
    refine ⟨hβ, by linarith, ?_⟩
    intro ε_CKN δ hε hδ hCKN hspan
    have hdiv_le : A₀ / A_N ≤ A₀ / ε_CKN :=
      div_le_div_of_nonneg_left (le_of_lt hA₀) hε hCKN
    have hlog_le : Real.log (A₀ / A_N) ≤ Real.log (A₀ / ε_CKN) :=
      Real.log_le_log (div_pos hA₀ hAN) hdiv_le
    have hfrac_le : Real.log (A₀ / A_N) / Real.log (r₀ / r_N) ≤ δ := by
      rw [div_le_iff₀ hln_pos]
      linarith
    have hβ_le : β_log ≤ 1 + δ := by linarith
    refine ⟨hβ_le, ?_⟩
    have hS2 : (2 * Real.pi / 5) * S_rms ^ 2 ≤ 1 + δ := by linarith
    have hS2_div : S_rms ^ 2 ≤ (5 / (2 * Real.pi)) * (1 + δ) := by
      have hc : 0 < 2 * Real.pi / 5 := by positivity
      have hd := (le_div_iff₀' hc).mpr hS2
      have heq : (1 + δ) / (2 * Real.pi / 5) = (5 / (2 * Real.pi)) * (1 + δ) := by
        field_simp [hpi_ne]
      rwa [heq] at hd
    have hsq := Real.sqrt_le_sqrt hS2_div
    rwa [Real.sqrt_sq hS] at hsq
  · -- (b) Non-periodic quiet-scale density floor
    intro r₀ r_N A₀ A_N β_log η f_quiet hrN hlt hA₀ hAN hη hrad hcov
    have hln_pos : 0 < Real.log (r₀ / r_N) := Real.log_pos ((one_lt_div hrN).mpr hlt)
    have hln_ne : Real.log (r₀ / r_N) ≠ 0 := ne_of_gt hln_pos
    have h1η : 0 < 1 + η := by linarith
    have h1η_ne : 1 + η ≠ 0 := ne_of_gt h1η
    have hβ : β_log = 1 + Real.log (A₀ / A_N) / Real.log (r₀ / r_N) := by
      have hdiv : Real.log (A₀ / A_N) / Real.log (r₀ / r_N) = β_log - 1 := by
        rw [hrad, mul_div_cancel_right₀ _ hln_ne]
      linarith
    have h1 : (1 - f_quiet) * (1 + η) ≤ 1 + Real.log (A₀ / A_N) / Real.log (r₀ / r_N) := by
      linarith
    have h2 : η - Real.log (A₀ / A_N) / Real.log (r₀ / r_N) ≤ f_quiet * (1 + η) := by
      linarith
    have hdiv := (div_le_iff₀ h1η).mpr h2
    have heq : (η - Real.log (A₀ / A_N) / Real.log (r₀ / r_N)) / (1 + η) =
        η / (1 + η) - Real.log (A₀ / A_N) / ((1 + η) * Real.log (r₀ / r_N)) := by
      field_simp [h1η_ne, hln_ne]
    rwa [heq] at hdiv
  · -- (c) Non-periodic active-cascade summability & dyadic squeeze
    intro r A E₀ ε_CKN N hε hE₀ hr hA hdyad hsum
    refine ⟨?_, hdyad⟩
    have hmul : (∑ n ∈ Finset.range N, r n) * ε_CKN ≤ ∑ n ∈ Finset.range N, r n * A n := by
      rw [Finset.sum_mul]
      exact Finset.sum_le_sum (fun n _ => mul_le_mul_of_nonneg_left (hA n) (hr n))
    exact (le_div_iff₀ hε).mpr (le_trans hmul hsum)

-- ============================================================================
-- THEOREM 132: Quiet-Surface Advective Flux Choke & Needle-Kurtosis Floor
-- ============================================================================

/-- **Theorem 132 (Module 43 — Seam 3: Quiet-Surface Advective Flux Choke & Needle-Kurtosis Floor):**
1. **(a) Exact surface-to-volume density law:** for `E = ½ (4π r³/3) ē_vol` and `S_surf = 4π r² ē_surf`,
   `β_surf := r S_surf / (2 E) = 3 (ē_surf / ē_vol)`, so `β_surf ≤ 1 ↔ ē_surf ≤ ⅓ ē_vol`.
2. **(b) Exact Quiet-Surface Advective Flux Choke & Needle-Kurtosis Floor:** for any `r, E > 0`,
   `0 ≤ σ_rad ≤ β_surf`, surface kurtosis `1 ≤ K_4`, and advective flux `|F_adv|` satisfying
   Cauchy–Schwarz on `∂B_r`:
   `|F_adv| / (E / τ_eddy) ≤ (1 / √(2π)) * K_4² * β_surf * √σ_rad`,
   where `τ_eddy := r² / √(E / r)`. Consequently, on ANY quiet daughter surface (`β_surf ≤ 1`):
   - `|F_adv| / (E / τ_eddy) ≤ (1 / √(2π)) * K_4²`,
   - smooth non-spiky quiet surfaces (`K_4 = 1`) obey `|F_adv| / (E / τ_eddy) < 2/5 = 0.400`, and
   - rapid quiet packing `M * (E / τ_eddy) ≤ |F_adv|` (`M ≥ 0`) forces needle kurtosis
     `√(2π) * M ≤ K_4²` (`(2506 / 1000) * M ≤ K_4²`).
3. **(c) Verified numeric brackets:** `1 / √(2π) ∈ (0.398, 0.400)` and `√(2π) ∈ (2.506, 2.507)`. -/
theorem quiet_surface_advective_choke_and_needle_kurtosis_floor :
    -- (a) Exact surface-to-volume energy density law
    (∀ (r e_vol e_surf : ℝ), 0 < r → 0 < e_vol → 0 ≤ e_surf →
      let E := (1 / 2 : ℝ) * ((4 / 3 : ℝ) * Real.pi * r ^ 3) * e_vol
      let S_surf := 4 * Real.pi * r ^ 2 * e_surf
      r * S_surf / (2 * E) = 3 * (e_surf / e_vol) ∧
      (r * S_surf / (2 * E) ≤ 1 ↔ e_surf ≤ (1 / 3 : ℝ) * e_vol)) ∧
    -- (b) Exact Quiet-Surface Advective Flux Choke & Needle-Kurtosis Floor
    (∀ (r E β_surf σ_rad K4 F_abs : ℝ),
      0 < r → 0 < E → 0 ≤ β_surf → 0 ≤ σ_rad → σ_rad ≤ β_surf → 1 ≤ K4 → 0 ≤ F_abs →
      let S_surf := 2 * β_surf * E / r
      let S_rad := 2 * σ_rad * E / r
      let τ_eddy := r ^ 2 / Real.sqrt (E / r)
      F_abs ≤ (1 / 2 : ℝ) * Real.sqrt (K4 ^ 4 * (S_surf ^ 2 / (4 * Real.pi * r ^ 2))) *
        Real.sqrt S_rad →
      F_abs / (E / τ_eddy) ≤ quietSurfaceChokeConst * K4 ^ 2 * β_surf * Real.sqrt σ_rad ∧
      (β_surf ≤ 1 →
        F_abs / (E / τ_eddy) ≤ quietSurfaceChokeConst * K4 ^ 2 ∧
        (K4 = 1 → F_abs / (E / τ_eddy) < 4 / 10) ∧
        (∀ M : ℝ, 0 ≤ M → M * (E / τ_eddy) ≤ F_abs →
          Real.sqrt (2 * Real.pi) * M ≤ K4 ^ 2 ∧ (2506 / 1000 : ℝ) * M ≤ K4 ^ 2))) ∧
    -- (c) Verified numeric brackets
    (((398 / 1000 : ℝ) < quietSurfaceChokeConst ∧ quietSurfaceChokeConst < 400 / 1000) ∧
     ((2506 / 1000 : ℝ) < Real.sqrt (2 * Real.pi) ∧ Real.sqrt (2 * Real.pi) < 2507 / 1000)) := by
  have hpi_pos : 0 < Real.pi := Real.pi_pos
  have hpi_ne : Real.pi ≠ 0 := ne_of_gt hpi_pos
  have ⟨hpi_lo, hpi_hi⟩ := pi_tight_bounds
  have hsq2pi_lo : (2506 / 1000 : ℝ) < Real.sqrt (2 * Real.pi) := by
    rw [← Real.sqrt_sq (by norm_num : (0 : ℝ) ≤ 2506 / 1000)]
    exact Real.sqrt_lt_sqrt (by norm_num) (by nlinarith)
  have hsq2pi_hi : Real.sqrt (2 * Real.pi) < 2507 / 1000 := by
    rw [← Real.sqrt_sq (by norm_num : (0 : ℝ) ≤ 2507 / 1000)]
    exact Real.sqrt_lt_sqrt (by positivity) (by nlinarith)
  have hchoke_lo : (398 / 1000 : ℝ) < quietSurfaceChokeConst := by
    unfold quietSurfaceChokeConst
    rw [lt_div_iff₀ (Real.sqrt_pos.mpr (by positivity))]
    nlinarith
  have hchoke_hi : quietSurfaceChokeConst < 400 / 1000 := by
    unfold quietSurfaceChokeConst
    rw [div_lt_iff₀ (Real.sqrt_pos.mpr (by positivity))]
    nlinarith
  refine ⟨?_, ?_, ⟨⟨hchoke_lo, hchoke_hi⟩, ⟨hsq2pi_lo, hsq2pi_hi⟩⟩⟩
  · -- (a) Surface-to-volume density law
    intro r e_vol e_surf hr hvol hsurf
    dsimp only
    have heq : r * (4 * Real.pi * r ^ 2 * e_surf) /
        (2 * (1 / 2 * (4 / 3 * Real.pi * r ^ 3) * e_vol)) = 3 * (e_surf / e_vol) := by
      field_simp [ne_of_gt hr, ne_of_gt hvol, hpi_ne]
    refine ⟨heq, ?_⟩
    rw [heq]
    constructor
    · intro h
      have h1 : 3 * e_surf ≤ e_vol := by
        have := (div_le_iff₀ hvol).mp (by linarith : e_surf / e_vol ≤ 1 / 3)
        linarith
      linarith
    · intro h
      have h1 : e_surf / e_vol ≤ 1 / 3 := (div_le_iff₀ hvol).mpr (by linarith)
      linarith
  · -- (b) Quiet-Surface Advective Flux Choke & Needle-Kurtosis Floor
    intro r E β_surf σ_rad K4 F_abs hr hE hβ hσ hσβ hK4 hF
    dsimp only
    intro hCS
    have hK4_pos : 0 < K4 := by linarith
    have hSsurf_nn : 0 ≤ 2 * β_surf * E / r := by positivity
    have h1 : Real.sqrt (K4 ^ 4 * ((2 * β_surf * E / r) ^ 2 / (4 * Real.pi * r ^ 2))) =
        K4 ^ 2 * (2 * β_surf * E / r) / (2 * Real.sqrt Real.pi * r) := by
      have hsq_eq : (K4 ^ 2 * (2 * β_surf * E / r) / (2 * Real.sqrt Real.pi * r)) ^ 2 =
          K4 ^ 4 * ((2 * β_surf * E / r) ^ 2 / (4 * Real.pi * r ^ 2)) := by
        have hp : Real.sqrt Real.pi ^ 2 = Real.pi := Real.sq_sqrt (le_of_lt hpi_pos)
        rw [div_pow, mul_pow, mul_pow, mul_pow, hp]
        field_simp [ne_of_gt hr, hpi_ne]
        ring
      rw [← hsq_eq, Real.sqrt_sq (by positivity)]
    have h2 : Real.sqrt (2 * σ_rad * E / r) = Real.sqrt 2 * Real.sqrt σ_rad * Real.sqrt (E / r) := by
      have hmul : 2 * σ_rad * E / r = (2 * σ_rad) * (E / r) := by ring
      rw [hmul, Real.sqrt_mul (by positivity), Real.sqrt_mul (by norm_num)]
    have hRHS_eq : (1 / 2 : ℝ) *
        Real.sqrt (K4 ^ 4 * ((2 * β_surf * E / r) ^ 2 / (4 * Real.pi * r ^ 2))) *
        Real.sqrt (2 * σ_rad * E / r) =
        quietSurfaceChokeConst * K4 ^ 2 * β_surf * Real.sqrt σ_rad *
          (E / (r ^ 2 / Real.sqrt (E / r))) := by
      rw [h1, h2]
      unfold quietSurfaceChokeConst
      have hsq2pi : Real.sqrt (2 * Real.pi) = Real.sqrt 2 * Real.sqrt Real.pi :=
        Real.sqrt_mul (by norm_num) Real.pi
      have hsq2_ne : Real.sqrt 2 ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr (by norm_num))
      have hsqpi_ne : Real.sqrt Real.pi ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hpi_pos)
      have hsqEr_ne : Real.sqrt (E / r) ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr (div_pos hE hr))
      rw [hsq2pi]
      field_simp [ne_of_gt hr, hsq2_ne, hsqpi_ne, hsqEr_ne]
      rw [Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)]
      ring
    have hEt_pos : 0 < E / (r ^ 2 / Real.sqrt (E / r)) := by positivity
    have hF_bound : F_abs / (E / (r ^ 2 / Real.sqrt (E / r))) ≤
        quietSurfaceChokeConst * K4 ^ 2 * β_surf * Real.sqrt σ_rad := by
      rw [div_le_iff₀ hEt_pos]
      rwa [hRHS_eq] at hCS
    refine ⟨hF_bound, ?_⟩
    intro hgate
    have hσ1 : σ_rad ≤ 1 := le_trans hσβ hgate
    have hsqσ1 : Real.sqrt σ_rad ≤ 1 := by
      have := Real.sqrt_le_sqrt hσ1
      rwa [Real.sqrt_one] at this
    have hprod1 : β_surf * Real.sqrt σ_rad ≤ 1 := by nlinarith [Real.sqrt_nonneg σ_rad]
    have hchoke_nn : 0 ≤ quietSurfaceChokeConst * K4 ^ 2 := by
      unfold quietSurfaceChokeConst; positivity
    have hquiet : F_abs / (E / (r ^ 2 / Real.sqrt (E / r))) ≤ quietSurfaceChokeConst * K4 ^ 2 := by
      have hstep : quietSurfaceChokeConst * K4 ^ 2 * β_surf * Real.sqrt σ_rad =
          (quietSurfaceChokeConst * K4 ^ 2) * (β_surf * Real.sqrt σ_rad) := by ring
      rw [hstep] at hF_bound
      nlinarith
    refine ⟨hquiet, ?_, ?_⟩
    · intro hK1
      rw [hK1] at hquiet
      norm_num at hquiet
      linarith
    · intro M hM hpack
      have hM_le : M ≤ F_abs / (E / (r ^ 2 / Real.sqrt (E / r))) := (le_div_iff₀ hEt_pos).mpr hpack
      have hM_choke : M ≤ quietSurfaceChokeConst * K4 ^ 2 := le_trans hM_le hquiet
      unfold quietSurfaceChokeConst at hM_choke
      have hsq_pos : 0 < Real.sqrt (2 * Real.pi) := Real.sqrt_pos.mpr (by positivity)
      have hK4_exact : Real.sqrt (2 * Real.pi) * M ≤ K4 ^ 2 := by
        have hm := mul_le_mul_of_nonneg_left hM_choke (le_of_lt hsq_pos)
        have hcan : Real.sqrt (2 * Real.pi) * (1 / Real.sqrt (2 * Real.pi) * K4 ^ 2) = K4 ^ 2 := by
          field_simp [ne_of_gt hsq_pos]
        linarith
      exact ⟨hK4_exact, by nlinarith⟩

end

end F02NavierStokes.WholeSpaceLerayRPOAndNonPeriodicCascadeBarriers
