import F02NavierStokes.PressureHessianVieillefosseAndSelfDecompression
import F02NavierStokes.RawConcentrationAndEnvelope
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# Module 28: Dynamical Aspect-Ratio Audit for Colliding Jets and Curved/Pinched Vortex Filaments

Machine-checked Lean 4.35.0 formalization of **Theorems 48–53**, certifying all six
rigorous dynamical geometric-aspect-ratio theorems closing the Track 2 static loopholes
for prolate colliding jets (`η(t) = R(t)/h(t)`) and slender curved/pinched vortex
filaments (`ε(t) = δ(t)/L(t)`, `κ(t)`):

1. **Theorem 48 (`colliding_jet_weight_pos_and_f_strictAnti`):**
   - Exact quadratic completion `jetWeight t = 9 - 45 t + 60 t² = 60 (t - 3/8)² + 9/16 ≥ 9/16 > 0`.
   - Exact integral `∫₀¹ jetWeight (μ²) dμ = 6` and exact isotropic value `jetRatioF 1 = -2/7`.
   - Strict monotonicity `StrictAntiOn jetRatioF (Set.Ioi 0)` and strict asymptotic range
     `-2 < jetRatioF η < 1` for all `η > 0` (implying uniqueness of sign-flip and arrest roots).
2. **Theorem 49 (`colliding_jet_two_signed_global_bound`):**
   - For any continuous `f` on `(0, ∞)` with `1 + f > 0` on `(0, η_star)` and `1 + f < 0` on
     `(η_star, ∞)`, the potential `jetPhi f η_star η = exp((1/3) ∫_{η_star}^η (1 + f s)/s ds)`
     attains its strict unique global maximum `1` at `η_star` with `0 < jetPhi ≤ 1`.
   - Every `C¹` solution `(a, η)` of `ȧ = a² (1 + f(η))`, `η̇ = 3 a η` (`η > 0`) satisfies
     `HasDerivAt (fun t => a t / jetPhi f η_star (η t)) 0 t`, exact two-signed conservation
     `a t / jetPhi f η_star (η t) = a 0 / jetPhi f η_star (η 0)` (simultaneously covering
     biaxial `a > 0`, uniaxial `a < 0`, and `a = 0`), and global uniform boundedness
     `|a t| ≤ |a 0| / jetPhi f η_star (η 0)`.
3. **Theorem 50 (`colliding_jet_euler_fourth_order_flattening`):**
   - Exact fourth-order pressure weight `jetWeight4 t = 135 - 720 t + 945 t²`, exact rational
     sum rules `∫₀¹ W₄(μ²) dμ = 84`, `∫₀¹ μ² W₄(μ²) dμ = 36`, `∫₀¹ (1 - μ²) W₄(μ²) dμ = 48`,
     and exact biharmonic sum rules for all `η > 0`.
   - Exact isotropic (`η = 1`) evaluations `R² P_xxxx = 108/7`, `h² P_zzzz = 204/7`,
     `h² P_xxzz = 24/7`, yielding `6 - (108/7)/6 - (204/7)/12 = +1`.
   - Exact incompressibility compatibility `2 c_rz' + 3 d_z' = 0` and `HasDerivAt`-certified
     cancellation of `a'/a` in `η_eff = R_eff / h_eff = √(d_z / (-2 c_r))`, proving
     `η_eff' / η_eff = 6 a - R² P_xxxx / (6 a) - h² P_zzzz / (12 a)` (`= +a` at `η = 1`).
4. **Theorem 51 (`thin_vortex_ring_curvature_hessian_pos`):**
   - Universal Chebyshev Core Positivity Lemma: for every continuous radially non-increasing
     vorticity profile `ω₀` on `[0, r]` (`r > 0`), `0 ≤ ∫₀ʳ s (r²/2 - s²) ω₀(s) ds`, with
     strict positivity whenever `ω₀(r/√2) < ω₀(0)` or `ω₀(r) < ω₀(r/√2)`.
   - Exact Rankine core curvature-Hessian integral `= 1/32`.
   - Exact Gaussian core curvature-Hessian integral `= (2 log 2 - 1)/16 > 0`.
5. **Theorem 52 (`differential_stretching_pinch_attractor_and_phase_boundary`):**
   - Biot–Savart core-scale strain (`L_σ = μ δ₀`): exact conservation
     `ω(t)³ (ε(t)² - 1/(3 μ²)) = const`, convex lower bound `min(ε₀², 1/(3 μ²)) ≤ ε(t)²`
     for `ω₀ ≤ ω(t)`, and unconditional global upper cap on `ω(t)` for all `c_S ≤ 1`
     (both `c_S < 1` algebraic cap and `c_S = 1` exponential cap).
   - Co-moving localized strain (`L_σ = λ L_ω`): exact power-law invariant
     `ε(t) ω(t)^(3/2 - 1/(2 λ²)) = const`, exact exponent phase boundary
     `1/λ² - 2 - 2 c_S ≥ -1 ↔ λ ≤ 1 / √(1 + 2 c_S)`, genuine improper integral divergence vs.
     convergence dichotomy on `[ω₀, ∞)`, and exact milestones `λ_crit(0) = 1`,
     `λ_crit(1/2) = 1 / √2`.
6. **Theorem 53 (`dhy_vs_self_decompression_zero_gap_squeeze`):**
   - Exact equivalence `selfDecompDominates m α β ↔ α - (m - 1) ≤ β` for all `m ≥ 1`.
   - Exact zero-gap partition of `β ∈ ℝ` between `dhyRegular m α β` and
     `selfDecompDominates m α β`, specializing to `β = 1/2` (Type I NS `m = 1, α = 1/2`),
     `β = 1/4` (`m = 5/4, α = 1/2`), and `β = 0` (`m = 3/2, α = 1/2`), together with the
     identical zero-gap partition for the curvature exponent `γ`.

Zero `sorry`, zero custom axioms, `-DautoImplicit=false`.
-/

namespace F02NavierStokes.DynamicalAspectRatioJetsAndFilaments

open scoped BigOperators
open MeasureTheory Filter Topology F02NavierStokes.RawConcentrationAndEnvelope

noncomputable section

private lemma hasDerivAt_le_of_nonpos {f f' : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b)
    (hderiv : ∀ t ∈ Set.Icc a b, HasDerivAt f (f' t) t)
    (hnonpos : ∀ t ∈ Set.Icc a b, f' t ≤ 0) :
    f b ≤ f a := by
  have hcont : ContinuousOn f (Set.Icc a b) :=
    fun t ht => (hderiv t ht).continuousAt.continuousWithinAt
  exact image_le_of_deriv_right_le_deriv_boundary hcont (f' := f')
    (fun t ht => (hderiv t ⟨ht.1, le_of_lt ht.2⟩).hasDerivWithinAt)
    (B := fun _ => f a) (B' := fun _ => 0) le_rfl continuousOn_const
    (fun t _ => hasDerivWithinAt_const t (Set.Ici t) (f a))
    (fun t ht => hnonpos t ⟨ht.1, le_of_lt ht.2⟩)
    ⟨hab, le_rfl⟩

private lemma hasDerivAt_le_of_nonneg {f f' : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b)
    (hderiv : ∀ t ∈ Set.Icc a b, HasDerivAt f (f' t) t)
    (hnonneg : ∀ t ∈ Set.Icc a b, 0 ≤ f' t) :
    f a ≤ f b := by
  have h := hasDerivAt_le_of_nonpos (f := fun t => -f t) (f' := fun t => -f' t) hab
    (fun t ht => (hderiv t ht).neg) (fun t ht => neg_nonpos.mpr (hnonneg t ht))
  linarith

-- ============================================================================
-- Section 1: Theorem 48 — Colliding-Jet Weight Positivity & Strict Monotonicity
-- ============================================================================

/-- Exact radial-integrated angular weight `W(t) = 9 - 45 t + 60 t²` for the axisymmetric
Gaussian colliding jet (`t = μ²`). -/
def jetWeight (t : ℝ) : ℝ := 9 - 45 * t + 60 * t ^ 2

/-- Normalized strain–pressure-Hessian ratio
`f(η) = 1 - (1/2) ∫₀¹ [η² μ² / (1 - μ² + η² μ²)] W(μ²) dμ`. -/
def jetRatioF (η : ℝ) : ℝ :=
  1 - (1 / 2 : ℝ) *
    ∫ μ in (0 : ℝ)..1, (η ^ 2 * μ ^ 2 / (1 - μ ^ 2 + η ^ 2 * μ ^ 2)) * jetWeight (μ ^ 2)

private lemma jet_denom_pos {η μ : ℝ} (hη : 0 < η) (hμ0 : 0 ≤ μ) (hμ1 : μ ≤ 1) :
    0 < 1 - μ ^ 2 + η ^ 2 * μ ^ 2 := by
  have h1 : 0 ≤ 1 - μ ^ 2 := by nlinarith
  have h2 : 0 ≤ η ^ 2 * μ ^ 2 := by positivity
  rcases eq_or_lt_of_le hμ1 with rfl | hlt
  · have : 1 - (1 : ℝ) ^ 2 + η ^ 2 * (1 : ℝ) ^ 2 = η ^ 2 := by ring
    rw [this]
    positivity
  · have hpos : 0 < 1 - μ ^ 2 := by nlinarith
    linarith

private lemma jetWeight_sq_completion (t : ℝ) :
    jetWeight t = 60 * (t - 3 / 8) ^ 2 + 9 / 16 := by
  unfold jetWeight
  ring

private lemma jetWeight_ge (t : ℝ) : (9 / 16 : ℝ) ≤ jetWeight t := by
  rw [jetWeight_sq_completion]
  have hsq : 0 ≤ (t - 3 / 8) ^ 2 := sq_nonneg _
  linarith

private lemma jetWeight_pos (t : ℝ) : 0 < jetWeight t := by
  linarith [jetWeight_ge t]

private lemma integral_jetWeight_sq :
    ∫ μ in (0 : ℝ)..1, jetWeight (μ ^ 2) = 6 := by
  have hderiv : ∀ μ ∈ Set.uIcc (0 : ℝ) 1,
      HasDerivAt (fun x : ℝ => 9 * x - 15 * x ^ 3 + 12 * x ^ 5) (jetWeight (μ ^ 2)) μ := by
    intro μ _
    have h1 : HasDerivAt (fun x : ℝ => 9 * x) 9 μ := by
      simpa only [mul_one] using (hasDerivAt_id' μ).const_mul (9 : ℝ)
    have h2 : HasDerivAt (fun x : ℝ => 15 * x ^ 3) (15 * (3 * μ ^ 2)) μ := by
      simpa using ((hasDerivAt_pow 3 μ).const_mul (15 : ℝ))
    have h3 : HasDerivAt (fun x : ℝ => 12 * x ^ 5) (12 * (5 * μ ^ 4)) μ := by
      simpa using ((hasDerivAt_pow 5 μ).const_mul (12 : ℝ))
    convert (h1.sub h2).add h3 using 1
    unfold jetWeight
    ring
  have hint : IntervalIntegrable (fun μ : ℝ => jetWeight (μ ^ 2)) volume 0 1 := by
    apply Continuous.intervalIntegrable
    unfold jetWeight
    fun_prop
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hderiv hint]
  norm_num

private lemma jetRatioF_one : jetRatioF 1 = -(2 / 7 : ℝ) := by
  unfold jetRatioF
  have hsimp : (fun μ : ℝ => ((1 : ℝ) ^ 2 * μ ^ 2 / (1 - μ ^ 2 + 1 ^ 2 * μ ^ 2)) * jetWeight (μ ^ 2)) =
      (fun μ : ℝ => 9 * μ ^ 2 - 45 * μ ^ 4 + 60 * μ ^ 6) := by
    funext μ
    unfold jetWeight
    have hden : (1 : ℝ) - μ ^ 2 + 1 ^ 2 * μ ^ 2 = 1 := by ring
    rw [hden]
    ring
  rw [hsimp]
  have hderiv : ∀ μ ∈ Set.uIcc (0 : ℝ) 1,
      HasDerivAt (fun x : ℝ => 3 * x ^ 3 - 9 * x ^ 5 + (60 / 7 : ℝ) * x ^ 7)
        (9 * μ ^ 2 - 45 * μ ^ 4 + 60 * μ ^ 6) μ := by
    intro μ _
    have h1 : HasDerivAt (fun x : ℝ => 3 * x ^ 3) (3 * (3 * μ ^ 2)) μ := by
      simpa using ((hasDerivAt_pow 3 μ).const_mul (3 : ℝ))
    have h2 : HasDerivAt (fun x : ℝ => 9 * x ^ 5) (9 * (5 * μ ^ 4)) μ := by
      simpa using ((hasDerivAt_pow 5 μ).const_mul (9 : ℝ))
    have h3 : HasDerivAt (fun x : ℝ => (60 / 7 : ℝ) * x ^ 7) ((60 / 7 : ℝ) * (7 * μ ^ 6)) μ := by
      simpa using ((hasDerivAt_pow 7 μ).const_mul (60 / 7 : ℝ))
    convert (h1.sub h2).add h3 using 1
    ring
  have hint : IntervalIntegrable (fun μ : ℝ => 9 * μ ^ 2 - 45 * μ ^ 4 + 60 * μ ^ 6) volume 0 1 := by
    apply Continuous.intervalIntegrable
    fun_prop
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hderiv hint]
  norm_num

private lemma jetKernel_continuousOn {η : ℝ} (hη : 0 < η) :
    ContinuousOn
      (fun μ : ℝ => (η ^ 2 * μ ^ 2 / (1 - μ ^ 2 + η ^ 2 * μ ^ 2)) * jetWeight (μ ^ 2))
      (Set.Icc 0 1) := by
  have hden : ∀ μ ∈ Set.Icc (0 : ℝ) 1, 1 - μ ^ 2 + η ^ 2 * μ ^ 2 ≠ 0 :=
    fun μ hμ => ne_of_gt (jet_denom_pos hη hμ.1 hμ.2)
  have h1 : ContinuousOn (fun μ : ℝ => η ^ 2 * μ ^ 2) (Set.Icc 0 1) := by fun_prop
  have h2 : ContinuousOn (fun μ : ℝ => 1 - μ ^ 2 + η ^ 2 * μ ^ 2) (Set.Icc 0 1) := by fun_prop
  have h3 : ContinuousOn (fun μ : ℝ => jetWeight (μ ^ 2)) (Set.Icc 0 1) := by
    unfold jetWeight; fun_prop
  exact (h1.div h2 hden).mul h3

/-- **Theorem 48 (`colliding_jet_weight_pos_and_f_strictAnti`):**
Exact quadratic completion and strict positivity of the Gaussian colliding-jet angular weight
`W(t) = 9 - 45 t + 60 t²`, exact normalization `∫₀¹ W(μ²) dμ = 6`, exact isotropic value
`f(1) = -2/7`, strict monotonicity `StrictAntiOn f (0, ∞)`, and strict global range `-2 < f(η) < 1`. -/
theorem colliding_jet_weight_pos_and_f_strictAnti :
    (∀ t : ℝ, jetWeight t = 60 * (t - 3 / 8) ^ 2 + 9 / 16 ∧
      (9 / 16 : ℝ) ≤ jetWeight t ∧ 0 < jetWeight t) ∧
    (∫ μ in (0 : ℝ)..1, jetWeight (μ ^ 2) = 6) ∧
    jetRatioF 1 = -(2 / 7 : ℝ) ∧
    StrictAntiOn jetRatioF (Set.Ioi 0) ∧
    (∀ η : ℝ, 0 < η → -(2 : ℝ) < jetRatioF η ∧ jetRatioF η < 1) := by
  refine ⟨fun t => ⟨jetWeight_sq_completion t, jetWeight_ge t, jetWeight_pos t⟩,
    integral_jetWeight_sq, jetRatioF_one, ?_, ?_⟩
  · intro η₁ hη₁ η₂ hη₂ hlt
    have hη₁' : 0 < η₁ := hη₁
    have hη₂' : 0 < η₂ := hη₂
    unfold jetRatioF
    have hint_lt :
        ∫ μ in (0 : ℝ)..1,
          (η₁ ^ 2 * μ ^ 2 / (1 - μ ^ 2 + η₁ ^ 2 * μ ^ 2)) * jetWeight (μ ^ 2) <
        ∫ μ in (0 : ℝ)..1,
          (η₂ ^ 2 * μ ^ 2 / (1 - μ ^ 2 + η₂ ^ 2 * μ ^ 2)) * jetWeight (μ ^ 2) := by
      apply intervalIntegral.integral_lt_integral_of_continuousOn_of_le_of_exists_lt
      · norm_num
      · exact jetKernel_continuousOn hη₁'
      · exact jetKernel_continuousOn hη₂'
      · intro μ hμ
        have hd1 : 0 < 1 - μ ^ 2 + η₁ ^ 2 * μ ^ 2 := jet_denom_pos hη₁' (le_of_lt hμ.1) hμ.2
        have hd2 : 0 < 1 - μ ^ 2 + η₂ ^ 2 * μ ^ 2 := jet_denom_pos hη₂' (le_of_lt hμ.1) hμ.2
        have hW : 0 < jetWeight (μ ^ 2) := jetWeight_pos _
        refine mul_le_mul_of_nonneg_right ?_ (le_of_lt hW)
        rw [div_le_div_iff₀ hd1 hd2]
        have h1m : 0 ≤ 1 - μ ^ 2 := by nlinarith [hμ.1, hμ.2]
        have hsq : η₁ ^ 2 < η₂ ^ 2 := by nlinarith
        have hdiff : η₂ ^ 2 * μ ^ 2 * (1 - μ ^ 2 + η₁ ^ 2 * μ ^ 2) -
            η₁ ^ 2 * μ ^ 2 * (1 - μ ^ 2 + η₂ ^ 2 * μ ^ 2) =
            (η₂ ^ 2 - η₁ ^ 2) * μ ^ 2 * (1 - μ ^ 2) := by ring
        have hnn : 0 ≤ (η₂ ^ 2 - η₁ ^ 2) * μ ^ 2 * (1 - μ ^ 2) :=
          mul_nonneg (mul_nonneg (by linarith) (sq_nonneg μ)) h1m
        linarith
      · refine ⟨(1 / 2 : ℝ), ⟨by norm_num, by norm_num⟩, ?_⟩
        have hd1 : 0 < 1 - (1 / 2 : ℝ) ^ 2 + η₁ ^ 2 * (1 / 2 : ℝ) ^ 2 :=
          jet_denom_pos hη₁' (by norm_num) (by norm_num)
        have hd2 : 0 < 1 - (1 / 2 : ℝ) ^ 2 + η₂ ^ 2 * (1 / 2 : ℝ) ^ 2 :=
          jet_denom_pos hη₂' (by norm_num) (by norm_num)
        have hW : 0 < jetWeight ((1 / 2 : ℝ) ^ 2) := jetWeight_pos _
        refine mul_lt_mul_of_pos_right ?_ hW
        rw [div_lt_div_iff₀ hd1 hd2]
        have hsq : η₁ ^ 2 < η₂ ^ 2 := by nlinarith
        nlinarith
    linarith
  · intro η hη
    unfold jetRatioF
    have hcont : ContinuousOn
        (fun μ : ℝ => (η ^ 2 * μ ^ 2 / (1 - μ ^ 2 + η ^ 2 * μ ^ 2)) * jetWeight (μ ^ 2))
        (Set.Icc 0 1) := jetKernel_continuousOn hη
    have hpos_int :
        0 < ∫ μ in (0 : ℝ)..1,
          (η ^ 2 * μ ^ 2 / (1 - μ ^ 2 + η ^ 2 * μ ^ 2)) * jetWeight (μ ^ 2) := by
      calc (0 : ℝ) = ∫ _ in (0 : ℝ)..1, (0 : ℝ) := by simp
        _ < ∫ μ in (0 : ℝ)..1,
              (η ^ 2 * μ ^ 2 / (1 - μ ^ 2 + η ^ 2 * μ ^ 2)) * jetWeight (μ ^ 2) := by
            apply intervalIntegral.integral_lt_integral_of_continuousOn_of_le_of_exists_lt
            · norm_num
            · exact continuousOn_const
            · exact hcont
            · intro μ hμ
              have hd : 0 < 1 - μ ^ 2 + η ^ 2 * μ ^ 2 := jet_denom_pos hη (le_of_lt hμ.1) hμ.2
              have hW : 0 < jetWeight (μ ^ 2) := jetWeight_pos _
              positivity
            · refine ⟨(1 / 2 : ℝ), ⟨by norm_num, by norm_num⟩, ?_⟩
              have hd : 0 < 1 - (1 / 2 : ℝ) ^ 2 + η ^ 2 * (1 / 2 : ℝ) ^ 2 :=
                jet_denom_pos hη (by norm_num) (by norm_num)
              have hW : 0 < jetWeight ((1 / 2 : ℝ) ^ 2) := jetWeight_pos _
              positivity
    have hlt6 :
        ∫ μ in (0 : ℝ)..1,
          (η ^ 2 * μ ^ 2 / (1 - μ ^ 2 + η ^ 2 * μ ^ 2)) * jetWeight (μ ^ 2) < 6 := by
      rw [← integral_jetWeight_sq]
      apply intervalIntegral.integral_lt_integral_of_continuousOn_of_le_of_exists_lt
      · norm_num
      · exact hcont
      · unfold jetWeight; fun_prop
      · intro μ hμ
        have hd : 0 < 1 - μ ^ 2 + η ^ 2 * μ ^ 2 := jet_denom_pos hη (le_of_lt hμ.1) hμ.2
        have hW : 0 < jetWeight (μ ^ 2) := jetWeight_pos _
        have hk : η ^ 2 * μ ^ 2 / (1 - μ ^ 2 + η ^ 2 * μ ^ 2) ≤ 1 := by
          rw [div_le_one hd]
          nlinarith [hμ.1, hμ.2]
        nlinarith
      · refine ⟨(1 / 2 : ℝ), ⟨by norm_num, by norm_num⟩, ?_⟩
        have hd : 0 < 1 - (1 / 2 : ℝ) ^ 2 + η ^ 2 * (1 / 2 : ℝ) ^ 2 :=
          jet_denom_pos hη (by norm_num) (by norm_num)
        have hW : 0 < jetWeight ((1 / 2 : ℝ) ^ 2) := jetWeight_pos _
        have hk : η ^ 2 * (1 / 2 : ℝ) ^ 2 / (1 - (1 / 2 : ℝ) ^ 2 + η ^ 2 * (1 / 2 : ℝ) ^ 2) < 1 := by
          rw [div_lt_one hd]
          norm_num
        nlinarith
    constructor <;> linarith

-- ============================================================================
-- Section 2: Theorem 49 — Two-Signed Elementary First Integral & Global Bound
-- ============================================================================

/-- Logarithmic potential `(1/3) ∫_{η_star}^η ((1 + f s) / s) ds` for the coupled `(a, η)` ODE. -/
def jetPotential (f : ℝ → ℝ) (η_star η : ℝ) : ℝ :=
  (1 / 3 : ℝ) * ∫ s in η_star..η, (1 + f s) / s

/-- Normalized envelope `Φ(η) = exp((1/3) ∫_{η_star}^η ((1 + f s) / s) ds)`. -/
def jetPhi (f : ℝ → ℝ) (η_star η : ℝ) : ℝ :=
  Real.exp (jetPotential f η_star η)

private lemma jet_root_at_star {f : ℝ → ℝ} {η_star : ℝ}
    (hη_star : 0 < η_star)
    (hf_cont : ContinuousOn f (Set.Ioi 0))
    (hf_pos : ∀ s, 0 < s → s < η_star → 0 < 1 + f s)
    (hf_neg : ∀ s, η_star < s → 1 + f s < 0) :
    1 + f η_star = 0 := by
  have hcont_at : ContinuousAt (fun s => 1 + f s) η_star :=
    (continuousAt_const.add (hf_cont.continuousAt (isOpen_Ioi.mem_nhds hη_star)))
  have hle : 1 + f η_star ≤ 0 := by
    have htend : Tendsto (fun n : ℕ => 1 + f (η_star + 1 / ((n : ℝ) + 1))) atTop
        (nhds (1 + f η_star)) := by
      have harg : Tendsto (fun n : ℕ => η_star + 1 / ((n : ℝ) + 1)) atTop (nhds η_star) := by
        have h1 : Tendsto (fun n : ℕ => (1 : ℝ) / ((n : ℝ) + 1)) atTop (nhds 0) :=
          tendsto_one_div_add_atTop_nhds_zero_nat
        simpa using tendsto_const_nhds.add h1
      exact hcont_at.tendsto.comp harg
    refine le_of_tendsto htend (Eventually.of_forall fun n => le_of_lt ?_)
    apply hf_neg
    have : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
    linarith
  have hge : 0 ≤ 1 + f η_star := by
    have htend : Tendsto (fun n : ℕ => 1 + f (η_star - η_star / (2 * ((n : ℝ) + 1)))) atTop
        (nhds (1 + f η_star)) := by
      have hzero : Tendsto (fun n : ℕ => η_star / (2 * ((n : ℝ) + 1))) atTop (nhds 0) := by
        have h1 : Tendsto (fun n : ℕ => (η_star / 2) * (1 / ((n : ℝ) + 1))) atTop
            (nhds ((η_star / 2) * 0)) :=
          tendsto_const_nhds.mul tendsto_one_div_add_atTop_nhds_zero_nat
        simpa [div_eq_mul_inv, mul_assoc, mul_comm, mul_left_comm] using h1
      have harg : Tendsto (fun n : ℕ => η_star - η_star / (2 * ((n : ℝ) + 1))) atTop
          (nhds η_star) := by
        simpa using tendsto_const_nhds.sub hzero
      exact hcont_at.tendsto.comp harg
    refine ge_of_tendsto htend (Eventually.of_forall fun n => le_of_lt ?_)
    have hn : (1 : ℝ) ≤ (n : ℝ) + 1 := by linarith [Nat.cast_nonneg (α := ℝ) n]
    have hfrac_pos : 0 < η_star / (2 * ((n : ℝ) + 1)) := by positivity
    have hfrac_lt : η_star / (2 * ((n : ℝ) + 1)) < η_star := by
      rw [div_lt_iff₀ (by positivity)]
      nlinarith
    exact hf_pos _ (by linarith) (by linarith)
  linarith

private lemma jet_integrand_contOn {f : ℝ → ℝ} (hf_cont : ContinuousOn f (Set.Ioi 0)) :
    ContinuousOn (fun s => (1 + f s) / s) (Set.Ioi 0) := by
  refine (continuousOn_const.add hf_cont).div continuousOn_id ?_
  intro s hs
  exact ne_of_gt hs

/-- **Theorem 49 (`colliding_jet_two_signed_global_bound`):**
For any continuous `f` on `(0, ∞)` switching sign from `1 + f > 0` on `(0, η_star)` to
`1 + f < 0` on `(η_star, ∞)`:
1. `jetPhi f η_star` is strictly positive on `(0, ∞)` and attains its strict unique global
   maximum `1` at `η_star`;
2. Every `C¹` solution `(a, η)` of `ȧ = a² (1 + f(η))`, `η̇ = 3 a η` (`η > 0`) conserves
   `a t / jetPhi f η_star (η t)` identically for BOTH `a > 0` and `a < 0` (and `a = 0`),
   yielding the uniform global bound `|a t| ≤ |a 0| / jetPhi f η_star (η 0)`. -/
theorem colliding_jet_two_signed_global_bound
    (f : ℝ → ℝ) (η_star : ℝ) (hη_star : 0 < η_star)
    (hf_cont : ContinuousOn f (Set.Ioi 0))
    (hf_pos : ∀ s, 0 < s → s < η_star → 0 < 1 + f s)
    (hf_neg : ∀ s, η_star < s → 1 + f s < 0) :
    (jetPhi f η_star η_star = 1 ∧
      (∀ η : ℝ, 0 < η → 0 < jetPhi f η_star η ∧ jetPhi f η_star η ≤ 1) ∧
      (∀ η : ℝ, 0 < η → η ≠ η_star → jetPhi f η_star η < 1)) ∧
    (∀ (a η : ℝ → ℝ),
      (∀ t, 0 < η t) →
      (∀ t, HasDerivAt a ((a t) ^ 2 * (1 + f (η t))) t) →
      (∀ t, HasDerivAt η (3 * a t * η t) t) →
      (∀ t, HasDerivAt (fun s => a s / jetPhi f η_star (η s)) 0 t) ∧
      (∀ t, a t / jetPhi f η_star (η t) = a 0 / jetPhi f η_star (η 0)) ∧
      (∀ t, |a t| ≤ |a 0| / jetPhi f η_star (η 0))) := by
  have hg_cont : ContinuousOn (fun s => (1 + f s) / s) (Set.Ioi 0) :=
    jet_integrand_contOn hf_cont
  have hf_zero : 1 + f η_star = 0 := jet_root_at_star hη_star hf_cont hf_pos hf_neg
  have hphi_eq1 : jetPhi f η_star η_star = 1 := by
    simp only [jetPhi, jetPotential, intervalIntegral.integral_same, mul_zero, Real.exp_zero]
  have hphi_lt1 : ∀ η : ℝ, 0 < η → η ≠ η_star → jetPhi f η_star η < 1 := by
    intro η hη hne
    unfold jetPhi jetPotential
    rw [Real.exp_lt_one_iff]
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have hsub : Set.Icc η η_star ⊆ Set.Ioi 0 := fun s hs => lt_of_lt_of_le hη hs.1
      have hpos_int : 0 < ∫ s in η..η_star, (1 + f s) / s := by
        calc (0 : ℝ) = ∫ _ in η..η_star, (0 : ℝ) := by simp
          _ < ∫ s in η..η_star, (1 + f s) / s := by
              apply intervalIntegral.integral_lt_integral_of_continuousOn_of_le_of_exists_lt hlt
              · exact continuousOn_const
              · exact hg_cont.mono hsub
              · intro s hs
                have hs_pos : 0 < s := lt_trans hη hs.1
                rcases eq_or_lt_of_le hs.2 with rfl | hslt
                · simp [hf_zero]
                · exact le_of_lt (div_pos (hf_pos s hs_pos hslt) hs_pos)
              · refine ⟨(η + η_star) / 2, ⟨by linarith, by linarith⟩, ?_⟩
                have hm_pos : 0 < (η + η_star) / 2 := by linarith
                have hm_lt : (η + η_star) / 2 < η_star := by linarith
                exact div_pos (hf_pos _ hm_pos hm_lt) hm_pos
      rw [intervalIntegral.integral_symm]
      linarith
    · have hsub : Set.Icc η_star η ⊆ Set.Ioi 0 := fun s hs => lt_of_lt_of_le hη_star hs.1
      have hneg_int : ∫ s in η_star..η, (1 + f s) / s < 0 := by
        calc ∫ s in η_star..η, (1 + f s) / s
            < ∫ _ in η_star..η, (0 : ℝ) := by
              apply intervalIntegral.integral_lt_integral_of_continuousOn_of_le_of_exists_lt hgt
              · exact hg_cont.mono hsub
              · exact continuousOn_const
              · intro s hs
                have hs_pos : 0 < s := lt_trans hη_star hs.1
                exact le_of_lt (div_neg_of_neg_of_pos (hf_neg s hs.1) hs_pos)
              · refine ⟨(η_star + η) / 2, ⟨by linarith, by linarith⟩, ?_⟩
                have hm_pos : 0 < (η_star + η) / 2 := by linarith
                have hm_gt : η_star < (η_star + η) / 2 := by linarith
                exact div_neg_of_neg_of_pos (hf_neg _ hm_gt) hm_pos
          _ = 0 := by simp
      linarith
  have hphi_bounds : ∀ η : ℝ, 0 < η → 0 < jetPhi f η_star η ∧ jetPhi f η_star η ≤ 1 := by
    intro η hη
    refine ⟨Real.exp_pos _, ?_⟩
    by_cases h : η = η_star
    · rw [h, hphi_eq1]
    · exact le_of_lt (hphi_lt1 η hη h)
  refine ⟨⟨hphi_eq1, hphi_bounds, hphi_lt1⟩, ?_⟩
  intro a η hη_pos ha hη
  have hphi_deriv : ∀ x : ℝ, 0 < x →
      HasDerivAt (jetPhi f η_star) (jetPhi f η_star x * ((1 / 3 : ℝ) * ((1 + f x) / x))) x := by
    intro x hx
    set c : ℝ := min η_star x / 2
    have hc_pos : 0 < c := by dsimp only [c]; positivity
    have hc_lt_star : c < η_star := by
      dsimp only [c]
      have h1 : min η_star x ≤ η_star := min_le_left _ _
      linarith [lt_min hη_star hx]
    have hc_lt_x : c < x := by
      dsimp only [c]
      have h1 : min η_star x ≤ x := min_le_right _ _
      linarith [lt_min hη_star hx]
    let gext : ℝ → ℝ := fun s => (1 + f (max c s)) / max c s
    have hgext_cont : Continuous gext := by
      have hmax : Continuous (fun s : ℝ => max c s) := continuous_const.max continuous_id
      have hmem : ∀ s : ℝ, max c s ∈ Set.Ioi 0 := fun s => lt_of_lt_of_le hc_pos (le_max_left c s)
      exact hg_cont.comp_continuous hmax hmem
    have hI_ext : HasDerivAt (fun y => ∫ s in η_star..y, gext s) (gext x) x :=
      intervalIntegral.integral_hasDerivAt_right
        (hgext_cont.intervalIntegrable η_star x)
        hgext_cont.aestronglyMeasurable.stronglyMeasurableAtFilter
        hgext_cont.continuousAt
    have hgext_x : gext x = (1 + f x) / x := by
      dsimp only [gext]; rw [max_eq_right (le_of_lt hc_lt_x)]
    rw [hgext_x] at hI_ext
    have hev : (fun y => ∫ s in η_star..y, (1 + f s) / s) =ᶠ[nhds x]
        fun y => ∫ s in η_star..y, gext s := by
      filter_upwards [Ioi_mem_nhds hc_lt_x] with y hy
      apply intervalIntegral.integral_congr
      intro s hs
      have hs_ge : c ≤ s := le_trans (le_of_lt (lt_min hc_lt_star hy)) hs.1
      dsimp only [gext]
      rw [max_eq_right hs_ge]
    have hI : HasDerivAt (fun y => ∫ s in η_star..y, (1 + f s) / s) ((1 + f x) / x) x :=
      hI_ext.congr_of_eventuallyEq hev
    have hpot : HasDerivAt (jetPotential f η_star) ((1 / 3 : ℝ) * ((1 + f x) / x)) x :=
      hI.const_mul (1 / 3 : ℝ)
    exact hpot.exp
  have hquot_deriv : ∀ t : ℝ, HasDerivAt (fun s => a s / jetPhi f η_star (η s)) 0 t := by
    intro t
    have hΦ_comp : HasDerivAt (fun s => jetPhi f η_star (η s))
        (jetPhi f η_star (η t) * ((1 / 3 : ℝ) * ((1 + f (η t)) / η t)) * (3 * a t * η t)) t :=
      (hphi_deriv (η t) (hη_pos t)).comp t (hη t)
    have hΦ_ne : jetPhi f η_star (η t) ≠ 0 := ne_of_gt (Real.exp_pos _)
    have hq := (ha t).div hΦ_comp hΦ_ne
    convert hq using 1
    have hη_ne : η t ≠ 0 := ne_of_gt (hη_pos t)
    field_simp [hη_ne, hΦ_ne]
    ring
  have hcons : ∀ t : ℝ, a t / jetPhi f η_star (η t) = a 0 / jetPhi f η_star (η 0) := by
    intro t
    have hzero : ∀ s : ℝ, deriv (fun u => a u / jetPhi f η_star (η u)) s = 0 :=
      fun s => (hquot_deriv s).deriv
    exact is_const_of_deriv_eq_zero (fun s => (hquot_deriv s).differentiableAt) hzero t 0
  refine ⟨hquot_deriv, hcons, ?_⟩
  intro t
  have hΦt := hphi_bounds (η t) (hη_pos t)
  have hΦ0 := hphi_bounds (η 0) (hη_pos 0)
  have habs_eq : |a t| / jetPhi f η_star (η t) = |a 0| / jetPhi f η_star (η 0) := by
    have h1 := congrArg abs (hcons t)
    simpa [abs_div, abs_of_pos hΦt.1, abs_of_pos hΦ0.1] using h1
  have hmul : |a t| = (|a 0| / jetPhi f η_star (η 0)) * jetPhi f η_star (η t) := by
    rw [← habs_eq]
    field_simp [ne_of_gt hΦt.1]
  rw [hmul]
  have hnonneg : 0 ≤ |a 0| / jetPhi f η_star (η 0) := div_nonneg (abs_nonneg _) (le_of_lt hΦ0.1)
  nlinarith [hΦt.2]

-- ============================================================================
-- Section 3: Theorem 50 — Exact 3D Euler Fourth-Order Pressure-Hessian Flattening
-- ============================================================================

/-- Exact radial-integrated fourth-order angular weight `W₄(t) = 135 - 720 t + 945 t²`. -/
def jetWeight4 (t : ℝ) : ℝ := 135 - 720 * t + 945 * t ^ 2

/-- Dimensionless fourth-order radial pressure derivative `R² P_xxxx(η) / a²`. -/
def jetPxxxxDimless (η : ℝ) : ℝ :=
  (3 / 8 : ℝ) *
    ∫ μ in (0 : ℝ)..1, ((1 - μ ^ 2) ^ 2 / (1 - μ ^ 2 + η ^ 2 * μ ^ 2)) * jetWeight4 (μ ^ 2)

/-- Dimensionless fourth-order axial pressure derivative `h² P_zzzz(η) / a²`. -/
def jetPzzzzDimless (η : ℝ) : ℝ :=
  ∫ μ in (0 : ℝ)..1, (η ^ 2 * μ ^ 4 / (1 - μ ^ 2 + η ^ 2 * μ ^ 2)) * jetWeight4 (μ ^ 2)

/-- Dimensionless fourth-order mixed pressure derivative `h² P_xxzz(η) / a²`. -/
def jetPxxzzDimless (η : ℝ) : ℝ :=
  (1 / 2 : ℝ) *
    ∫ μ in (0 : ℝ)..1, ((1 - μ ^ 2) * μ ^ 2 / (1 - μ ^ 2 + η ^ 2 * μ ^ 2)) * jetWeight4 (μ ^ 2)

private lemma integral_jetWeight4_sum_rules :
    (∫ μ in (0 : ℝ)..1, jetWeight4 (μ ^ 2) = 84) ∧
    (∫ μ in (0 : ℝ)..1, μ ^ 2 * jetWeight4 (μ ^ 2) = 36) ∧
    (∫ μ in (0 : ℝ)..1, (1 - μ ^ 2) * jetWeight4 (μ ^ 2) = 48) := by
  have h84 : ∫ μ in (0 : ℝ)..1, jetWeight4 (μ ^ 2) = 84 := by
    have hderiv : ∀ μ ∈ Set.uIcc (0 : ℝ) 1,
        HasDerivAt (fun x : ℝ => 135 * x - 240 * x ^ 3 + 189 * x ^ 5) (jetWeight4 (μ ^ 2)) μ := by
      intro μ _
      have h1 : HasDerivAt (fun x : ℝ => 135 * x) 135 μ := by
        simpa only [mul_one] using (hasDerivAt_id' μ).const_mul (135 : ℝ)
      have h2 : HasDerivAt (fun x : ℝ => 240 * x ^ 3) (240 * (3 * μ ^ 2)) μ := by
        simpa using ((hasDerivAt_pow 3 μ).const_mul (240 : ℝ))
      have h3 : HasDerivAt (fun x : ℝ => 189 * x ^ 5) (189 * (5 * μ ^ 4)) μ := by
        simpa using ((hasDerivAt_pow 5 μ).const_mul (189 : ℝ))
      convert (h1.sub h2).add h3 using 1
      unfold jetWeight4; ring
    have hint : IntervalIntegrable (fun μ : ℝ => jetWeight4 (μ ^ 2)) volume 0 1 := by
      apply Continuous.intervalIntegrable; unfold jetWeight4; fun_prop
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hderiv hint]
    norm_num
  have h36 : ∫ μ in (0 : ℝ)..1, μ ^ 2 * jetWeight4 (μ ^ 2) = 36 := by
    have hderiv : ∀ μ ∈ Set.uIcc (0 : ℝ) 1,
        HasDerivAt (fun x : ℝ => 45 * x ^ 3 - 144 * x ^ 5 + 135 * x ^ 7)
          (μ ^ 2 * jetWeight4 (μ ^ 2)) μ := by
      intro μ _
      have h1 : HasDerivAt (fun x : ℝ => 45 * x ^ 3) (45 * (3 * μ ^ 2)) μ := by
        simpa using ((hasDerivAt_pow 3 μ).const_mul (45 : ℝ))
      have h2 : HasDerivAt (fun x : ℝ => 144 * x ^ 5) (144 * (5 * μ ^ 4)) μ := by
        simpa using ((hasDerivAt_pow 5 μ).const_mul (144 : ℝ))
      have h3 : HasDerivAt (fun x : ℝ => 135 * x ^ 7) (135 * (7 * μ ^ 6)) μ := by
        simpa using ((hasDerivAt_pow 7 μ).const_mul (135 : ℝ))
      convert (h1.sub h2).add h3 using 1
      unfold jetWeight4; ring
    have hint : IntervalIntegrable (fun μ : ℝ => μ ^ 2 * jetWeight4 (μ ^ 2)) volume 0 1 := by
      apply Continuous.intervalIntegrable; unfold jetWeight4; fun_prop
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hderiv hint]
    norm_num
  have h48 : ∫ μ in (0 : ℝ)..1, (1 - μ ^ 2) * jetWeight4 (μ ^ 2) = 48 := by
    have hrew : (fun μ : ℝ => (1 - μ ^ 2) * jetWeight4 (μ ^ 2)) =
        (fun μ : ℝ => jetWeight4 (μ ^ 2) - μ ^ 2 * jetWeight4 (μ ^ 2)) := by
      funext μ; ring
    rw [hrew, intervalIntegral.integral_sub]
    · linarith
    · apply Continuous.intervalIntegrable; unfold jetWeight4; fun_prop
    · apply Continuous.intervalIntegrable; unfold jetWeight4; fun_prop
  exact ⟨h84, h36, h48⟩

private lemma jet_fourth_order_iso_values :
    jetPxxxxDimless 1 = 108 / 7 ∧
    jetPzzzzDimless 1 = 204 / 7 ∧
    jetPxxzzDimless 1 = 24 / 7 := by
  have hxxxx : jetPxxxxDimless 1 = 108 / 7 := by
    unfold jetPxxxxDimless
    have hsimp : (fun μ : ℝ => ((1 - μ ^ 2) ^ 2 / (1 - μ ^ 2 + (1 : ℝ) ^ 2 * μ ^ 2)) * jetWeight4 (μ ^ 2)) =
        (fun μ : ℝ => 135 - 990 * μ ^ 2 + 2520 * μ ^ 4 - 2610 * μ ^ 6 + 945 * μ ^ 8) := by
      funext μ
      unfold jetWeight4
      have hden : (1 : ℝ) - μ ^ 2 + (1 : ℝ) ^ 2 * μ ^ 2 = 1 := by ring
      rw [hden]; ring
    rw [hsimp]
    have hderiv : ∀ μ ∈ Set.uIcc (0 : ℝ) 1,
        HasDerivAt (fun x : ℝ => 135 * x - 330 * x ^ 3 + 504 * x ^ 5 - (2610 / 7 : ℝ) * x ^ 7 + 105 * x ^ 9)
          (135 - 990 * μ ^ 2 + 2520 * μ ^ 4 - 2610 * μ ^ 6 + 945 * μ ^ 8) μ := by
      intro μ _
      have h1 : HasDerivAt (fun x : ℝ => 135 * x) 135 μ := by
        simpa only [mul_one] using (hasDerivAt_id' μ).const_mul (135 : ℝ)
      have h2 : HasDerivAt (fun x : ℝ => 330 * x ^ 3) (330 * (3 * μ ^ 2)) μ := by
        simpa using ((hasDerivAt_pow 3 μ).const_mul (330 : ℝ))
      have h3 : HasDerivAt (fun x : ℝ => 504 * x ^ 5) (504 * (5 * μ ^ 4)) μ := by
        simpa using ((hasDerivAt_pow 5 μ).const_mul (504 : ℝ))
      have h4 : HasDerivAt (fun x : ℝ => (2610 / 7 : ℝ) * x ^ 7) ((2610 / 7 : ℝ) * (7 * μ ^ 6)) μ := by
        simpa using ((hasDerivAt_pow 7 μ).const_mul (2610 / 7 : ℝ))
      have h5 : HasDerivAt (fun x : ℝ => 105 * x ^ 9) (105 * (9 * μ ^ 8)) μ := by
        simpa using ((hasDerivAt_pow 9 μ).const_mul (105 : ℝ))
      convert (((h1.sub h2).add h3).sub h4).add h5 using 1
      ring
    have hint : IntervalIntegrable
        (fun μ : ℝ => 135 - 990 * μ ^ 2 + 2520 * μ ^ 4 - 2610 * μ ^ 6 + 945 * μ ^ 8) volume 0 1 := by
      apply Continuous.intervalIntegrable; fun_prop
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hderiv hint]
    norm_num
  have hzzzz : jetPzzzzDimless 1 = 204 / 7 := by
    unfold jetPzzzzDimless
    have hsimp : (fun μ : ℝ => ((1 : ℝ) ^ 2 * μ ^ 4 / (1 - μ ^ 2 + (1 : ℝ) ^ 2 * μ ^ 2)) * jetWeight4 (μ ^ 2)) =
        (fun μ : ℝ => 135 * μ ^ 4 - 720 * μ ^ 6 + 945 * μ ^ 8) := by
      funext μ
      unfold jetWeight4
      have hden : (1 : ℝ) - μ ^ 2 + (1 : ℝ) ^ 2 * μ ^ 2 = 1 := by ring
      rw [hden]; ring
    rw [hsimp]
    have hderiv : ∀ μ ∈ Set.uIcc (0 : ℝ) 1,
        HasDerivAt (fun x : ℝ => 27 * x ^ 5 - (720 / 7 : ℝ) * x ^ 7 + 105 * x ^ 9)
          (135 * μ ^ 4 - 720 * μ ^ 6 + 945 * μ ^ 8) μ := by
      intro μ _
      have h1 : HasDerivAt (fun x : ℝ => 27 * x ^ 5) (27 * (5 * μ ^ 4)) μ := by
        simpa using ((hasDerivAt_pow 5 μ).const_mul (27 : ℝ))
      have h2 : HasDerivAt (fun x : ℝ => (720 / 7 : ℝ) * x ^ 7) ((720 / 7 : ℝ) * (7 * μ ^ 6)) μ := by
        simpa using ((hasDerivAt_pow 7 μ).const_mul (720 / 7 : ℝ))
      have h3 : HasDerivAt (fun x : ℝ => 105 * x ^ 9) (105 * (9 * μ ^ 8)) μ := by
        simpa using ((hasDerivAt_pow 9 μ).const_mul (105 : ℝ))
      convert (h1.sub h2).add h3 using 1
      ring
    have hint : IntervalIntegrable
        (fun μ : ℝ => 135 * μ ^ 4 - 720 * μ ^ 6 + 945 * μ ^ 8) volume 0 1 := by
      apply Continuous.intervalIntegrable; fun_prop
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hderiv hint]
    norm_num
  have hxxzz : jetPxxzzDimless 1 = 24 / 7 := by
    unfold jetPxxzzDimless
    have hsimp : (fun μ : ℝ => ((1 - μ ^ 2) * μ ^ 2 / (1 - μ ^ 2 + (1 : ℝ) ^ 2 * μ ^ 2)) * jetWeight4 (μ ^ 2)) =
        (fun μ : ℝ => μ ^ 2 * jetWeight4 (μ ^ 2) - (135 * μ ^ 4 - 720 * μ ^ 6 + 945 * μ ^ 8)) := by
      funext μ
      unfold jetWeight4
      have hden : (1 : ℝ) - μ ^ 2 + (1 : ℝ) ^ 2 * μ ^ 2 = 1 := by ring
      rw [hden]; ring
    rw [hsimp, intervalIntegral.integral_sub]
    · have h1 := integral_jetWeight4_sum_rules.2.1
      have h2 : ∫ μ in (0 : ℝ)..1, (135 * μ ^ 4 - 720 * μ ^ 6 + 945 * μ ^ 8) = 204 / 7 := by
        rw [← hzzzz]
        unfold jetPzzzzDimless
        congr 1; funext μ; unfold jetWeight4
        have hden : (1 : ℝ) - μ ^ 2 + (1 : ℝ) ^ 2 * μ ^ 2 = 1 := by ring
        rw [hden]; ring
      rw [h1, h2]; norm_num
    · apply Continuous.intervalIntegrable; unfold jetWeight4; fun_prop
    · apply Continuous.intervalIntegrable; fun_prop
  exact ⟨hxxxx, hzzzz, hxxzz⟩

/-- **Theorem 50 (`colliding_jet_euler_fourth_order_flattening`):**
Exact fourth-order pressure-Hessian sum rules and 3D Euler flattening at the origin:
1. Exact rational sum rules `∫₀¹ W₄(μ²) dμ = 84`, `∫₀¹ μ² W₄(μ²) dμ = 36`,
   `∫₀¹ (1 - μ²) W₄(μ²) dμ = 48`, and exact biharmonic sum rules for every `η > 0`;
2. Exact isotropic (`η = 1`) values `R² P_xxxx = 108/7`, `h² P_zzzz = 204/7`, `h² P_xxzz = 24/7`,
   giving `6 - (108/7)/6 - (204/7)/12 = 1`;
3. Exact incompressibility compatibility `2 c_rz' + 3 d_z' = 0` under the 3D Euler origin ODEs
   and `HasDerivAt`-certified cancellation of `a'/a` in `η_eff = R_eff / h_eff = √(d_z / (-2 c_r))`,
   proving `η_eff' / η_eff = 6 a - R² P_xxxx / (6 a) - h² P_zzzz / (12 a)` (`= +a` at `η = 1`). -/
theorem colliding_jet_euler_fourth_order_flattening :
    ((∫ μ in (0 : ℝ)..1, jetWeight4 (μ ^ 2) = 84) ∧
      (∫ μ in (0 : ℝ)..1, μ ^ 2 * jetWeight4 (μ ^ 2) = 36) ∧
      (∫ μ in (0 : ℝ)..1, (1 - μ ^ 2) * jetWeight4 (μ ^ 2) = 48) ∧
      (∀ η : ℝ, 0 < η →
        2 * jetPxxzzDimless η + jetPzzzzDimless η = 36 ∧
        (8 / 3 : ℝ) * jetPxxxxDimless η + 2 * η ^ 2 * jetPxxzzDimless η = 48)) ∧
    (jetPxxxxDimless 1 = 108 / 7 ∧
      jetPzzzzDimless 1 = 204 / 7 ∧
      jetPxxzzDimless 1 = 24 / 7 ∧
      (6 : ℝ) - jetPxxxxDimless 1 / 6 - jetPzzzzDimless 1 / 12 = 1) ∧
    (∀ (a c_rz d_z P_xxzz P_zzzz : ℝ),
      2 * c_rz + 3 * d_z = 0 →
      2 * P_xxzz + P_zzzz = 36 * a * d_z →
      2 * (2 * a * c_rz - (1 / 2 : ℝ) * P_xxzz) +
        3 * (8 * a * d_z - (1 / 6 : ℝ) * P_zzzz) = 0) ∧
    (∀ (a c_r d_z : ℝ → ℝ) (t a' P_xxxx P_zzzz : ℝ),
      0 < a t → c_r t < 0 → 0 < d_z t →
      HasDerivAt a a' t →
      HasDerivAt c_r (-4 * a t * c_r t - (1 / 6 : ℝ) * P_xxxx) t →
      HasDerivAt d_z (8 * a t * d_z t - (1 / 6 : ℝ) * P_zzzz) t →
      let R_eff : ℝ → ℝ := fun s => Real.sqrt (a s / (-2 * c_r s))
      let h_eff : ℝ → ℝ := fun s => Real.sqrt (a s / d_z s)
      let η_eff : ℝ → ℝ := fun s => Real.sqrt (d_z s / (-2 * c_r s))
      let R2 : ℝ := a t / (-2 * c_r t)
      let h2 : ℝ := a t / d_z t
      R_eff t / h_eff t = η_eff t ∧
      HasDerivAt R_eff (R_eff t * ((1 / 2 : ℝ) * (a' / a t + 4 * a t - R2 * P_xxxx / (3 * a t)))) t ∧
      HasDerivAt h_eff (h_eff t * ((1 / 2 : ℝ) * (a' / a t - 8 * a t + h2 * P_zzzz / (6 * a t)))) t ∧
      HasDerivAt η_eff (η_eff t * (6 * a t - R2 * P_xxxx / (6 * a t) - h2 * P_zzzz / (12 * a t))) t ∧
      (R2 * P_xxxx = jetPxxxxDimless 1 * (a t) ^ 2 →
        h2 * P_zzzz = jetPzzzzDimless 1 * (a t) ^ 2 →
        HasDerivAt η_eff (η_eff t * a t) t)) := by
  have hsum := integral_jetWeight4_sum_rules
  have hiso := jet_fourth_order_iso_values
  refine ⟨⟨hsum.1, hsum.2.1, hsum.2.2, ?_⟩,
    ⟨hiso.1, hiso.2.1, hiso.2.2, by rw [hiso.1, hiso.2.1]; norm_num⟩, ?_, ?_⟩
  · intro η hη
    have hden_ne : ∀ μ ∈ Set.Icc (0 : ℝ) 1, 1 - μ ^ 2 + η ^ 2 * μ ^ 2 ≠ 0 :=
      fun μ hμ => ne_of_gt (jet_denom_pos hη hμ.1 hμ.2)
    have hint_xxzz : IntervalIntegrable
        (fun μ : ℝ => ((1 - μ ^ 2) * μ ^ 2 / (1 - μ ^ 2 + η ^ 2 * μ ^ 2)) * jetWeight4 (μ ^ 2))
        volume 0 1 := by
      refine ContinuousOn.intervalIntegrable ?_
      rw [Set.uIcc_of_le (by norm_num : (0 : ℝ) ≤ 1)]
      have h1 : ContinuousOn (fun μ : ℝ => (1 - μ ^ 2) * μ ^ 2) (Set.Icc 0 1) := by fun_prop
      have h2 : ContinuousOn (fun μ : ℝ => 1 - μ ^ 2 + η ^ 2 * μ ^ 2) (Set.Icc 0 1) := by fun_prop
      have h3 : ContinuousOn (fun μ : ℝ => jetWeight4 (μ ^ 2)) (Set.Icc 0 1) := by
        unfold jetWeight4; fun_prop
      exact (h1.div h2 hden_ne).mul h3
    have hint_zzzz : IntervalIntegrable
        (fun μ : ℝ => (η ^ 2 * μ ^ 4 / (1 - μ ^ 2 + η ^ 2 * μ ^ 2)) * jetWeight4 (μ ^ 2))
        volume 0 1 := by
      refine ContinuousOn.intervalIntegrable ?_
      rw [Set.uIcc_of_le (by norm_num : (0 : ℝ) ≤ 1)]
      have h1 : ContinuousOn (fun μ : ℝ => η ^ 2 * μ ^ 4) (Set.Icc 0 1) := by fun_prop
      have h2 : ContinuousOn (fun μ : ℝ => 1 - μ ^ 2 + η ^ 2 * μ ^ 2) (Set.Icc 0 1) := by fun_prop
      have h3 : ContinuousOn (fun μ : ℝ => jetWeight4 (μ ^ 2)) (Set.Icc 0 1) := by
        unfold jetWeight4; fun_prop
      exact (h1.div h2 hden_ne).mul h3
    have hint_xxxx : IntervalIntegrable
        (fun μ : ℝ => ((1 - μ ^ 2) ^ 2 / (1 - μ ^ 2 + η ^ 2 * μ ^ 2)) * jetWeight4 (μ ^ 2))
        volume 0 1 := by
      refine ContinuousOn.intervalIntegrable ?_
      rw [Set.uIcc_of_le (by norm_num : (0 : ℝ) ≤ 1)]
      have h1 : ContinuousOn (fun μ : ℝ => (1 - μ ^ 2) ^ 2) (Set.Icc 0 1) := by fun_prop
      have h2 : ContinuousOn (fun μ : ℝ => 1 - μ ^ 2 + η ^ 2 * μ ^ 2) (Set.Icc 0 1) := by fun_prop
      have h3 : ContinuousOn (fun μ : ℝ => jetWeight4 (μ ^ 2)) (Set.Icc 0 1) := by
        unfold jetWeight4; fun_prop
      exact (h1.div h2 hden_ne).mul h3
    constructor
    · unfold jetPxxzzDimless jetPzzzzDimless
      have h1 : 2 * ((1 / 2 : ℝ) *
          ∫ μ in (0 : ℝ)..1, ((1 - μ ^ 2) * μ ^ 2 / (1 - μ ^ 2 + η ^ 2 * μ ^ 2)) * jetWeight4 (μ ^ 2)) =
          ∫ μ in (0 : ℝ)..1, ((1 - μ ^ 2) * μ ^ 2 / (1 - μ ^ 2 + η ^ 2 * μ ^ 2)) * jetWeight4 (μ ^ 2) := by
        ring
      rw [h1, ← intervalIntegral.integral_add hint_xxzz hint_zzzz]
      rw [← hsum.2.1]
      apply intervalIntegral.integral_congr
      intro μ hμ
      rw [Set.uIcc_of_le (by norm_num : (0 : ℝ) ≤ 1)] at hμ
      have hne := hden_ne μ hμ
      calc ((1 - μ ^ 2) * μ ^ 2 / (1 - μ ^ 2 + η ^ 2 * μ ^ 2)) * jetWeight4 (μ ^ 2) +
            (η ^ 2 * μ ^ 4 / (1 - μ ^ 2 + η ^ 2 * μ ^ 2)) * jetWeight4 (μ ^ 2)
          = ((1 - μ ^ 2 + η ^ 2 * μ ^ 2) / (1 - μ ^ 2 + η ^ 2 * μ ^ 2)) *
              (μ ^ 2 * jetWeight4 (μ ^ 2)) := by ring
        _ = 1 * (μ ^ 2 * jetWeight4 (μ ^ 2)) := by rw [div_self hne]
        _ = μ ^ 2 * jetWeight4 (μ ^ 2) := one_mul _
    · unfold jetPxxxxDimless jetPxxzzDimless
      have h1 : (8 / 3 : ℝ) * ((3 / 8 : ℝ) *
          ∫ μ in (0 : ℝ)..1, ((1 - μ ^ 2) ^ 2 / (1 - μ ^ 2 + η ^ 2 * μ ^ 2)) * jetWeight4 (μ ^ 2)) =
          ∫ μ in (0 : ℝ)..1, ((1 - μ ^ 2) ^ 2 / (1 - μ ^ 2 + η ^ 2 * μ ^ 2)) * jetWeight4 (μ ^ 2) := by
        ring
      have h2 : 2 * η ^ 2 * ((1 / 2 : ℝ) *
          ∫ μ in (0 : ℝ)..1, ((1 - μ ^ 2) * μ ^ 2 / (1 - μ ^ 2 + η ^ 2 * μ ^ 2)) * jetWeight4 (μ ^ 2)) =
          ∫ μ in (0 : ℝ)..1, η ^ 2 * (((1 - μ ^ 2) * μ ^ 2 / (1 - μ ^ 2 + η ^ 2 * μ ^ 2)) * jetWeight4 (μ ^ 2)) := by
        rw [intervalIntegral.integral_const_mul]
        ring
      rw [h1, h2, ← intervalIntegral.integral_add hint_xxxx (hint_xxzz.const_mul (η ^ 2))]
      rw [← hsum.2.2]
      apply intervalIntegral.integral_congr
      intro μ hμ
      rw [Set.uIcc_of_le (by norm_num : (0 : ℝ) ≤ 1)] at hμ
      have hne := hden_ne μ hμ
      calc ((1 - μ ^ 2) ^ 2 / (1 - μ ^ 2 + η ^ 2 * μ ^ 2)) * jetWeight4 (μ ^ 2) +
            η ^ 2 * (((1 - μ ^ 2) * μ ^ 2 / (1 - μ ^ 2 + η ^ 2 * μ ^ 2)) * jetWeight4 (μ ^ 2))
          = ((1 - μ ^ 2 + η ^ 2 * μ ^ 2) / (1 - μ ^ 2 + η ^ 2 * μ ^ 2)) *
              ((1 - μ ^ 2) * jetWeight4 (μ ^ 2)) := by ring
        _ = 1 * ((1 - μ ^ 2) * jetWeight4 (μ ^ 2)) := by rw [div_self hne]
        _ = (1 - μ ^ 2) * jetWeight4 (μ ^ 2) := one_mul _
  · intro a c_rz d_z P_xxzz P_zzzz hdiv hbih
    linear_combination 2 * a * hdiv - (1 / 2 : ℝ) * hbih
  · intro a c_r d_z t a' P_xxxx P_zzzz ha_pos hcr_neg hdz_pos ha_d hcr_d hdz_d
    dsimp only
    have hneg2cr_pos : 0 < -2 * c_r t := by linarith
    have ha_ne : a t ≠ 0 := ne_of_gt ha_pos
    have hcr_ne : c_r t ≠ 0 := ne_of_lt hcr_neg
    have hneg2cr_ne : -2 * c_r t ≠ 0 := ne_of_gt hneg2cr_pos
    have hdz_ne : d_z t ≠ 0 := ne_of_gt hdz_pos
    have hR2_pos : 0 < a t / (-2 * c_r t) := div_pos ha_pos hneg2cr_pos
    have hh2_pos : 0 < a t / d_z t := div_pos ha_pos hdz_pos
    have hη2_pos : 0 < d_z t / (-2 * c_r t) := div_pos hdz_pos hneg2cr_pos
    have hR_pos : 0 < Real.sqrt (a t / (-2 * c_r t)) := Real.sqrt_pos.mpr hR2_pos
    have hh_pos : 0 < Real.sqrt (a t / d_z t) := Real.sqrt_pos.mpr hh2_pos
    have hη_pos : 0 < Real.sqrt (d_z t / (-2 * c_r t)) := Real.sqrt_pos.mpr hη2_pos
    have hratio : Real.sqrt (a t / (-2 * c_r t)) / Real.sqrt (a t / d_z t) =
        Real.sqrt (d_z t / (-2 * c_r t)) := by
      rw [← Real.sqrt_div (le_of_lt hR2_pos)]
      congr 1
      field_simp [ha_ne, hneg2cr_ne, hdz_ne]
    have hR_deriv : HasDerivAt (fun s => Real.sqrt (a s / (-2 * c_r s)))
        (Real.sqrt (a t / (-2 * c_r t)) *
          ((1 / 2 : ℝ) * (a' / a t + 4 * a t - a t / (-2 * c_r t) * P_xxxx / (3 * a t)))) t := by
      have hden_d : HasDerivAt (fun s => -2 * c_r s)
          (-2 * (-4 * a t * c_r t - (1 / 6 : ℝ) * P_xxxx)) t := hcr_d.const_mul (-2 : ℝ)
      have hq := ha_d.div hden_d hneg2cr_ne
      have hs := hq.sqrt (ne_of_gt hR2_pos)
      convert hs using 1
      have hsq : Real.sqrt (a t / (-2 * c_r t)) * Real.sqrt (a t / (-2 * c_r t)) =
          a t / (-2 * c_r t) := Real.mul_self_sqrt (le_of_lt hR2_pos)
      have hR_ne : Real.sqrt (a t / (-2 * c_r t)) ≠ 0 := ne_of_gt hR_pos
      apply mul_right_cancel₀ hR_ne
      calc
        Real.sqrt (a t / (-2 * c_r t)) *
            ((1 / 2 : ℝ) * (a' / a t + 4 * a t - a t / (-2 * c_r t) * P_xxxx / (3 * a t))) *
            Real.sqrt (a t / (-2 * c_r t))
          = (Real.sqrt (a t / (-2 * c_r t)) * Real.sqrt (a t / (-2 * c_r t))) *
            ((1 / 2 : ℝ) * (a' / a t + 4 * a t - a t / (-2 * c_r t) * P_xxxx / (3 * a t))) := by ring
        _ = (a t / (-2 * c_r t)) *
            ((1 / 2 : ℝ) * (a' / a t + 4 * a t - a t / (-2 * c_r t) * P_xxxx / (3 * a t))) := by rw [hsq]
        _ = ((a' * (-2 * c_r t) - a t * (-2 * (-4 * a t * c_r t - (1 / 6 : ℝ) * P_xxxx))) /
              (-2 * c_r t) ^ 2) / 2 := by
            field_simp [ha_ne, hcr_ne]
            ring
        _ = ((a' * (-2 * c_r t) - a t * (-2 * (-4 * a t * c_r t - (1 / 6 : ℝ) * P_xxxx))) /
              (-2 * c_r t) ^ 2) / (2 * Real.sqrt (a t / (-2 * c_r t))) *
              Real.sqrt (a t / (-2 * c_r t)) := by
            rw [div_mul_eq_div_div, div_mul_cancel₀ _ hR_ne]
    have hh_deriv : HasDerivAt (fun s => Real.sqrt (a s / d_z s))
        (Real.sqrt (a t / d_z t) *
          ((1 / 2 : ℝ) * (a' / a t - 8 * a t + a t / d_z t * P_zzzz / (6 * a t)))) t := by
      have hq := ha_d.div hdz_d hdz_ne
      have hs := hq.sqrt (ne_of_gt hh2_pos)
      convert hs using 1
      have hsq : Real.sqrt (a t / d_z t) * Real.sqrt (a t / d_z t) = a t / d_z t :=
        Real.mul_self_sqrt (le_of_lt hh2_pos)
      have hh_ne : Real.sqrt (a t / d_z t) ≠ 0 := ne_of_gt hh_pos
      apply mul_right_cancel₀ hh_ne
      calc
        Real.sqrt (a t / d_z t) *
            ((1 / 2 : ℝ) * (a' / a t - 8 * a t + a t / d_z t * P_zzzz / (6 * a t))) *
            Real.sqrt (a t / d_z t)
          = (Real.sqrt (a t / d_z t) * Real.sqrt (a t / d_z t)) *
            ((1 / 2 : ℝ) * (a' / a t - 8 * a t + a t / d_z t * P_zzzz / (6 * a t))) := by ring
        _ = (a t / d_z t) *
            ((1 / 2 : ℝ) * (a' / a t - 8 * a t + a t / d_z t * P_zzzz / (6 * a t))) := by rw [hsq]
        _ = ((a' * d_z t - a t * (8 * a t * d_z t - (1 / 6 : ℝ) * P_zzzz)) / d_z t ^ 2) /
              (2 * Real.sqrt (a t / d_z t)) * Real.sqrt (a t / d_z t) := by
            field_simp [ha_ne, hdz_ne, hh_ne]
            ring
    have hη_deriv : HasDerivAt (fun s => Real.sqrt (d_z s / (-2 * c_r s)))
        (Real.sqrt (d_z t / (-2 * c_r t)) *
          (6 * a t - a t / (-2 * c_r t) * P_xxxx / (6 * a t) -
            a t / d_z t * P_zzzz / (12 * a t))) t := by
      have hden_d : HasDerivAt (fun s => -2 * c_r s)
          (-2 * (-4 * a t * c_r t - (1 / 6 : ℝ) * P_xxxx)) t := hcr_d.const_mul (-2 : ℝ)
      have hq := hdz_d.div hden_d hneg2cr_ne
      have hs := hq.sqrt (ne_of_gt hη2_pos)
      convert hs using 1
      have hsq : Real.sqrt (d_z t / (-2 * c_r t)) * Real.sqrt (d_z t / (-2 * c_r t)) =
          d_z t / (-2 * c_r t) := Real.mul_self_sqrt (le_of_lt hη2_pos)
      have hη_ne : Real.sqrt (d_z t / (-2 * c_r t)) ≠ 0 := ne_of_gt hη_pos
      apply mul_right_cancel₀ hη_ne
      calc
        Real.sqrt (d_z t / (-2 * c_r t)) *
            (6 * a t - a t / (-2 * c_r t) * P_xxxx / (6 * a t) -
              a t / d_z t * P_zzzz / (12 * a t)) *
            Real.sqrt (d_z t / (-2 * c_r t))
          = (Real.sqrt (d_z t / (-2 * c_r t)) * Real.sqrt (d_z t / (-2 * c_r t))) *
            (6 * a t - a t / (-2 * c_r t) * P_xxxx / (6 * a t) -
              a t / d_z t * P_zzzz / (12 * a t)) := by ring
        _ = (d_z t / (-2 * c_r t)) *
            (6 * a t - a t / (-2 * c_r t) * P_xxxx / (6 * a t) -
              a t / d_z t * P_zzzz / (12 * a t)) := by rw [hsq]
        _ = (((8 * a t * d_z t - (1 / 6 : ℝ) * P_zzzz) * (-2 * c_r t) -
              d_z t * (-2 * (-4 * a t * c_r t - (1 / 6 : ℝ) * P_xxxx))) / (-2 * c_r t) ^ 2) / 2 := by
            field_simp [ha_ne, hcr_ne, hdz_ne]
            ring
        _ = (((8 * a t * d_z t - (1 / 6 : ℝ) * P_zzzz) * (-2 * c_r t) -
              d_z t * (-2 * (-4 * a t * c_r t - (1 / 6 : ℝ) * P_xxxx))) / (-2 * c_r t) ^ 2) /
              (2 * Real.sqrt (d_z t / (-2 * c_r t))) * Real.sqrt (d_z t / (-2 * c_r t)) := by
            rw [div_mul_eq_div_div, div_mul_cancel₀ _ hη_ne]
    refine ⟨hratio, hR_deriv, hh_deriv, hη_deriv, ?_⟩
    intro hPx hPz
    convert hη_deriv using 1
    rw [hPx, hPz, hiso.1, hiso.2.1]
    field_simp [ha_ne]
    ring

-- ============================================================================
-- Section 4: Theorem 51 — Thin Vortex-Ring Curvature-Hessian Positivity
-- ============================================================================

/-- Rankine vortex core vorticity profile `ω₀(s) = 1` on `[0, 1]`, `0` on `(1, ∞)`. -/
def rankineCore (s : ℝ) : ℝ := if s ≤ 1 then 1 else 0

/-- Rankine vortex 2D swirl velocity `v₀(r) = (1/r) ∫₀ʳ s ω₀(s) ds`. -/
def rankineSwirl (r : ℝ) : ℝ := if r ≤ 1 then r / 2 else 1 / (2 * r)

/-- Outer radial integrand of the thin-ring curvature Hessian functional for the Rankine core. -/
def rankineRingIntegrand (r : ℝ) : ℝ :=
  (rankineSwirl r / r ^ 4) * ∫ s in (0 : ℝ)..r, s * (r ^ 2 / 2 - s ^ 2) * rankineCore s

/-- Gaussian (Lamb–Oseen) vortex core vorticity profile `ω₀(s) = exp(-s²)`. -/
def gaussianCore (s : ℝ) : ℝ := Real.exp (-s ^ 2)

/-- Gaussian vortex 2D swirl velocity `v₀(r) = (1 - exp(-r²)) / (2 r)`. -/
def gaussianSwirl (r : ℝ) : ℝ := (1 - Real.exp (-r ^ 2)) / (2 * r)

/-- Outer radial integrand of the thin-ring curvature Hessian functional for the Gaussian core. -/
def gaussianRingIntegrand (r : ℝ) : ℝ :=
  (gaussianSwirl r / r ^ 4) * ∫ s in (0 : ℝ)..r, s * (r ^ 2 / 2 - s ^ 2) * gaussianCore s

private lemma integral_chebyshev_kernel_zero (r : ℝ) :
    ∫ s in (0 : ℝ)..r, s * (r ^ 2 / 2 - s ^ 2) = 0 := by
  have hderiv : ∀ s ∈ Set.uIcc (0 : ℝ) r,
      HasDerivAt (fun x : ℝ => (r ^ 2 / 4) * x ^ 2 - (1 / 4 : ℝ) * x ^ 4)
        (s * (r ^ 2 / 2 - s ^ 2)) s := by
    intro s _
    have h1 : HasDerivAt (fun x : ℝ => (r ^ 2 / 4) * x ^ 2) ((r ^ 2 / 4) * (2 * s)) s := by
      simpa using ((hasDerivAt_pow 2 s).const_mul (r ^ 2 / 4))
    have h2 : HasDerivAt (fun x : ℝ => (1 / 4 : ℝ) * x ^ 4) ((1 / 4 : ℝ) * (4 * s ^ 3)) s := by
      simpa using ((hasDerivAt_pow 4 s).const_mul (1 / 4 : ℝ))
    convert h1.sub h2 using 1
    ring
  have hint : IntervalIntegrable (fun s : ℝ => s * (r ^ 2 / 2 - s ^ 2)) volume 0 r := by
    apply Continuous.intervalIntegrable; fun_prop
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hderiv hint]
  ring

private lemma chebyshev_core_positivity (ω0 : ℝ → ℝ) (r : ℝ) (hr : 0 < r)
    (hcont : ContinuousOn ω0 (Set.Icc 0 r))
    (hanti : AntitoneOn ω0 (Set.Icc 0 r)) :
    0 ≤ ∫ s in (0 : ℝ)..r, s * (r ^ 2 / 2 - s ^ 2) * ω0 s ∧
    ((ω0 (r / Real.sqrt 2) < ω0 0 ∨ ω0 r < ω0 (r / Real.sqrt 2)) →
      0 < ∫ s in (0 : ℝ)..r, s * (r ^ 2 / 2 - s ^ 2) * ω0 s) := by
  set m : ℝ := r / Real.sqrt 2
  have hsq2_pos : 0 < Real.sqrt 2 := Real.sqrt_pos.mpr (by norm_num)
  have hsq2_gt1 : 1 < Real.sqrt 2 := by
    rw [Real.lt_sqrt (by norm_num)]; norm_num
  have hm_pos : 0 < m := div_pos hr hsq2_pos
  have hm_lt : m < r := div_lt_self hr hsq2_gt1
  have hm_mem : m ∈ Set.Icc 0 r := ⟨le_of_lt hm_pos, le_of_lt hm_lt⟩
  have hm_sq : m ^ 2 = r ^ 2 / 2 := by
    dsimp only [m]
    rw [div_pow, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)]
  have hshift : ∫ s in (0 : ℝ)..r, s * (r ^ 2 / 2 - s ^ 2) * ω0 s =
      ∫ s in (0 : ℝ)..r, s * (r ^ 2 / 2 - s ^ 2) * (ω0 s - ω0 m) := by
    have hrew : (fun s : ℝ => s * (r ^ 2 / 2 - s ^ 2) * (ω0 s - ω0 m)) =
        (fun s : ℝ => s * (r ^ 2 / 2 - s ^ 2) * ω0 s - ω0 m * (s * (r ^ 2 / 2 - s ^ 2))) := by
      funext s; ring
    rw [hrew, intervalIntegral.integral_sub]
    · rw [intervalIntegral.integral_const_mul, integral_chebyshev_kernel_zero, mul_zero, sub_zero]
    · refine ContinuousOn.intervalIntegrable ?_
      rw [Set.uIcc_of_le (le_of_lt hr)]
      exact ((continuousOn_id.mul (continuousOn_const.sub (continuousOn_id.pow 2)))).mul hcont
    · apply Continuous.intervalIntegrable; fun_prop
  have hnonneg : ∀ s ∈ Set.Icc (0 : ℝ) r, 0 ≤ s * (r ^ 2 / 2 - s ^ 2) * (ω0 s - ω0 m) := by
    intro s hs
    rcases le_total s m with hle | hge
    · have hk : 0 ≤ r ^ 2 / 2 - s ^ 2 := by
        rw [← hm_sq]; nlinarith [hs.1]
      have hω : 0 ≤ ω0 s - ω0 m := sub_nonneg.mpr (hanti hs hm_mem hle)
      exact mul_nonneg (mul_nonneg hs.1 hk) hω
    · have hk : r ^ 2 / 2 - s ^ 2 ≤ 0 := by
        rw [← hm_sq]; nlinarith [hm_pos]
      have hω : ω0 s - ω0 m ≤ 0 := sub_nonpos.mpr (hanti hm_mem hs hge)
      have hprod : 0 ≤ (r ^ 2 / 2 - s ^ 2) * (ω0 s - ω0 m) :=
        mul_nonneg_of_nonpos_of_nonpos hk hω
      have : s * (r ^ 2 / 2 - s ^ 2) * (ω0 s - ω0 m) =
          s * ((r ^ 2 / 2 - s ^ 2) * (ω0 s - ω0 m)) := by ring
      rw [this]
      exact mul_nonneg hs.1 hprod
  have hcont_shift : ContinuousOn
      (fun s : ℝ => s * (r ^ 2 / 2 - s ^ 2) * (ω0 s - ω0 m)) (Set.Icc 0 r) :=
    (continuousOn_id.mul (continuousOn_const.sub (continuousOn_id.pow 2))).mul
      (hcont.sub continuousOn_const)
  rw [hshift]
  constructor
  · exact intervalIntegral.integral_nonneg (le_of_lt hr) hnonneg
  · intro hstrict
    calc (0 : ℝ) = ∫ _ in (0 : ℝ)..r, (0 : ℝ) := by simp
      _ < ∫ s in (0 : ℝ)..r, s * (r ^ 2 / 2 - s ^ 2) * (ω0 s - ω0 m) := by
          apply intervalIntegral.integral_lt_integral_of_continuousOn_of_le_of_exists_lt hr
          · exact continuousOn_const
          · exact hcont_shift
          · intro s hs; exact hnonneg s ⟨le_of_lt hs.1, hs.2⟩
          · rcases hstrict with hleft | hright
            · have hcont0 : ContinuousWithinAt ω0 (Set.Icc 0 r) 0 :=
                hcont 0 ⟨le_rfl, le_of_lt hr⟩
              have hopen : Set.Ioi (ω0 m) ∈ nhds (ω0 0) := isOpen_Ioi.mem_nhds hleft
              have hpre := hcont0 hopen
              rw [Filter.mem_map, Metric.mem_nhdsWithin_iff] at hpre
              obtain ⟨δ, hδ_pos, hδ_sub⟩ := hpre
              set s0 : ℝ := min (m / 2) (δ / 2)
              have hs0_pos : 0 < s0 := lt_min (by linarith) (by linarith)
              have hs0_lt_m : s0 < m := lt_of_le_of_lt (min_le_left _ _) (by linarith)
              have hs0_lt_δ : s0 < δ := lt_of_le_of_lt (min_le_right _ _) (by linarith)
              have hs0_mem : s0 ∈ Set.Icc (0 : ℝ) r := ⟨le_of_lt hs0_pos, le_of_lt (lt_trans hs0_lt_m hm_lt)⟩
              have hs0_ball : s0 ∈ Metric.ball (0 : ℝ) δ ∩ Set.Icc 0 r := by
                refine ⟨?_, hs0_mem⟩
                rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_pos hs0_pos]
                exact hs0_lt_δ
              have hω_gt : ω0 m < ω0 s0 := hδ_sub hs0_ball
              refine ⟨s0, hs0_mem, ?_⟩
              have hk_pos : 0 < r ^ 2 / 2 - s0 ^ 2 := by
                rw [← hm_sq]; nlinarith
              exact mul_pos (mul_pos hs0_pos hk_pos) (sub_pos.mpr hω_gt)
            · refine ⟨r, ⟨le_of_lt hr, le_rfl⟩, ?_⟩
              have hk_neg : r ^ 2 / 2 - r ^ 2 < 0 := by nlinarith
              have hω_neg : ω0 r - ω0 m < 0 := sub_neg.mpr hright
              have hprod : 0 < (r ^ 2 / 2 - r ^ 2) * (ω0 r - ω0 m) :=
                mul_pos_of_neg_of_neg hk_neg hω_neg
              have : r * (r ^ 2 / 2 - r ^ 2) * (ω0 r - ω0 m) =
                  r * ((r ^ 2 / 2 - r ^ 2) * (ω0 r - ω0 m)) := by ring
              rw [this]
              exact mul_pos hr hprod

private lemma rankine_swirl_eq (r : ℝ) (hr : 0 < r) :
    rankineSwirl r = (1 / r) * ∫ s in (0 : ℝ)..r, s * rankineCore s := by
  by_cases hle : r ≤ 1
  · unfold rankineSwirl
    simp only [hle, ↓reduceIte]
    have hcongr : ∫ s in (0 : ℝ)..r, s * rankineCore s = ∫ s in (0 : ℝ)..r, s := by
      apply intervalIntegral.integral_congr
      intro s hs
      rw [Set.uIcc_of_le (le_of_lt hr)] at hs
      dsimp only [rankineCore]
      simp only [le_trans hs.2 hle, ↓reduceIte, mul_one]
    rw [hcongr]
    have hderiv : ∀ s ∈ Set.uIcc (0 : ℝ) r,
        HasDerivAt (fun x : ℝ => x ^ 2 / 2) s s := by
      intro s _
      convert (hasDerivAt_pow 2 s).div_const (2 : ℝ) using 1
      ring
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hderiv (continuous_id.intervalIntegrable 0 r)]
    field_simp [ne_of_gt hr]
    ring
  · push Not at hle
    unfold rankineSwirl
    simp only [not_le.mpr hle, ↓reduceIte]
    have hsplit : ∫ s in (0 : ℝ)..r, s * rankineCore s =
        (∫ s in (0 : ℝ)..1, s * rankineCore s) + ∫ s in (1 : ℝ)..r, s * rankineCore s := by
      refine (intervalIntegral.integral_add_adjacent_intervals ?_ ?_).symm
      · have heq : Set.EqOn (fun s => s * rankineCore s) id (Set.uIcc 0 1) := by
          intro s hs
          rw [Set.uIcc_of_le (by norm_num : (0 : ℝ) ≤ 1)] at hs
          simp [rankineCore, hs.2]
        exact (continuous_id.intervalIntegrable 0 1).congr (by
          intro s hs; exact (heq (Set.Ioc_subset_Icc_self (by simpa [Set.uIoc_of_le (by norm_num : (0 : ℝ) ≤ 1)] using hs))).symm)
      · have heq : ∀ s ∈ Set.uIoc (1 : ℝ) r, s * rankineCore s = 0 := by
          intro s hs
          rw [Set.uIoc_of_le (le_of_lt hle)] at hs
          simp [rankineCore, not_le.mpr hs.1]
        exact (intervalIntegrable_const (c := (0 : ℝ))).congr (fun s hs => (heq s hs).symm)
    rw [hsplit]
    have h1 : ∫ s in (0 : ℝ)..1, s * rankineCore s = 1 / 2 := by
      have hcongr : ∫ s in (0 : ℝ)..1, s * rankineCore s = ∫ s in (0 : ℝ)..1, s := by
        apply intervalIntegral.integral_congr
        intro s hs
        rw [Set.uIcc_of_le (by norm_num : (0 : ℝ) ≤ 1)] at hs
        simp [rankineCore, hs.2]
      rw [hcongr]
      have hderiv : ∀ s ∈ Set.uIcc (0 : ℝ) 1, HasDerivAt (fun x : ℝ => x ^ 2 / 2) s s := by
        intro s _
        convert (hasDerivAt_pow 2 s).div_const (2 : ℝ) using 1
        ring
      rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hderiv (continuous_id.intervalIntegrable 0 1)]
      norm_num
    have h2 : ∫ s in (1 : ℝ)..r, s * rankineCore s = 0 := by
      rw [intervalIntegral.integral_of_le (le_of_lt hle)]
      refine MeasureTheory.setIntegral_eq_zero_of_forall_eq_zero ?_
      intro s hs
      simp [rankineCore, not_le.mpr hs.1]
    rw [h1, h2, add_zero]
    field_simp [ne_of_gt hr]

private lemma rankine_integrand_eq :
    (∀ r ∈ Set.Ioc (0 : ℝ) 1, rankineRingIntegrand r = 0) ∧
    (∀ r ∈ Set.Ioi (1 : ℝ), rankineRingIntegrand r = (r ^ 2 - 1) / (8 * r ^ 5)) := by
  constructor
  · intro r hr
    unfold rankineRingIntegrand
    have hcongr : ∫ s in (0 : ℝ)..r, s * (r ^ 2 / 2 - s ^ 2) * rankineCore s =
        ∫ s in (0 : ℝ)..r, s * (r ^ 2 / 2 - s ^ 2) := by
      apply intervalIntegral.integral_congr
      intro s hs
      rw [Set.uIcc_of_le (le_of_lt hr.1)] at hs
      dsimp only [rankineCore]
      simp only [le_trans hs.2 hr.2, ↓reduceIte, mul_one]
    rw [hcongr, integral_chebyshev_kernel_zero, mul_zero]
  · intro r hr
    have hr1 : (1 : ℝ) < r := hr
    have hr0 : 0 < r := by linarith
    unfold rankineRingIntegrand rankineSwirl
    simp only [not_le.mpr hr1, ↓reduceIte]
    have hsplit : ∫ s in (0 : ℝ)..r, s * (r ^ 2 / 2 - s ^ 2) * rankineCore s =
        (∫ s in (0 : ℝ)..1, s * (r ^ 2 / 2 - s ^ 2) * rankineCore s) +
        ∫ s in (1 : ℝ)..r, s * (r ^ 2 / 2 - s ^ 2) * rankineCore s := by
      refine (intervalIntegral.integral_add_adjacent_intervals ?_ ?_).symm
      · have hint0 : IntervalIntegrable (fun s : ℝ => s * (r ^ 2 / 2 - s ^ 2)) volume 0 1 := by
          apply Continuous.intervalIntegrable; fun_prop
        refine hint0.congr ?_
        intro s hs
        rw [Set.uIoc_of_le (by norm_num : (0 : ℝ) ≤ 1)] at hs
        simp [rankineCore, hs.2]
      · refine (intervalIntegrable_const (c := (0 : ℝ))).congr ?_
        intro s hs
        rw [Set.uIoc_of_le (le_of_lt hr1)] at hs
        simp [rankineCore, not_le.mpr hs.1]
    rw [hsplit]
    have h1 : ∫ s in (0 : ℝ)..1, s * (r ^ 2 / 2 - s ^ 2) * rankineCore s = (r ^ 2 - 1) / 4 := by
      have hcongr : ∫ s in (0 : ℝ)..1, s * (r ^ 2 / 2 - s ^ 2) * rankineCore s =
          ∫ s in (0 : ℝ)..1, s * (r ^ 2 / 2 - s ^ 2) := by
        apply intervalIntegral.integral_congr
        intro s hs
        rw [Set.uIcc_of_le (by norm_num : (0 : ℝ) ≤ 1)] at hs
        simp [rankineCore, hs.2]
      rw [hcongr]
      have hderiv : ∀ s ∈ Set.uIcc (0 : ℝ) 1,
          HasDerivAt (fun x : ℝ => (r ^ 2 / 4) * x ^ 2 - (1 / 4 : ℝ) * x ^ 4)
            (s * (r ^ 2 / 2 - s ^ 2)) s := by
        intro s _
        have ha : HasDerivAt (fun x : ℝ => (r ^ 2 / 4) * x ^ 2) ((r ^ 2 / 4) * (2 * s)) s := by
          simpa using ((hasDerivAt_pow 2 s).const_mul (r ^ 2 / 4))
        have hb : HasDerivAt (fun x : ℝ => (1 / 4 : ℝ) * x ^ 4) ((1 / 4 : ℝ) * (4 * s ^ 3)) s := by
          simpa using ((hasDerivAt_pow 4 s).const_mul (1 / 4 : ℝ))
        convert ha.sub hb using 1; ring
      have hint0 : IntervalIntegrable (fun s : ℝ => s * (r ^ 2 / 2 - s ^ 2)) volume 0 1 := by
        apply Continuous.intervalIntegrable; fun_prop
      rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hderiv hint0]
      ring
    have h2 : ∫ s in (1 : ℝ)..r, s * (r ^ 2 / 2 - s ^ 2) * rankineCore s = 0 := by
      rw [intervalIntegral.integral_of_le (le_of_lt hr1)]
      refine MeasureTheory.setIntegral_eq_zero_of_forall_eq_zero ?_
      intro s hs
      simp [rankineCore, not_le.mpr hs.1]
    rw [h1, h2, add_zero]
    field_simp [ne_of_gt hr0]
    ring

/-- Self-contained monotone-convergence helper evaluating `∫ x in Set.Ioi a, f x` for a
nonnegative continuous function on `[a, ∞)` whose partial integrals `∫ x in a..b, f x → L`. -/
private lemma integrableOn_and_integral_Ioi_of_nonneg_tendsto
    {f : ℝ → ℝ} {a L : ℝ}
    (hcont : ContinuousOn f (Set.Ici a))
    (hnn : ∀ x ∈ Set.Ioi a, 0 ≤ f x)
    (htend : Tendsto (fun b : ℝ => ∫ x in a..b, f x) atTop (nhds L)) :
    IntegrableOn f (Set.Ioi a) volume ∧ ∫ x in Set.Ioi a, f x = L := by
  have hmeas : AEStronglyMeasurable f (volume.restrict (Set.Ioi a)) :=
    (hcont.mono Set.Ioi_subset_Ici_self).aestronglyMeasurable measurableSet_Ioi
  let b : ℕ → ℝ := fun n => a + (n : ℝ) + 1
  have hb_ge : ∀ n : ℕ, a ≤ b n := fun n => by
    dsimp [b]; linarith [Nat.cast_nonneg (α := ℝ) n]
  have hb_mono : Monotone b := fun m n hmn => by
    dsimp [b]
    have : (m : ℝ) ≤ (n : ℝ) := Nat.cast_le.mpr hmn
    linarith
  have hb_top : Tendsto b atTop atTop := by
    have h1 : Tendsto (fun n : ℕ => (n : ℝ)) atTop atTop := tendsto_natCast_atTop_atTop
    have h2 : Tendsto (fun n : ℕ => a + (n : ℝ)) atTop atTop :=
      tendsto_const_nhds.add_atTop h1
    exact h2.atTop_add tendsto_const_nhds
  let seq : ℕ → ℝ := fun n => ∫ x in a..(b n), f x
  have hseq_nn : ∀ n : ℕ, 0 ≤ seq n := fun n =>
    intervalIntegral.integral_nonneg (hb_ge n) (fun x hx => by
      rcases eq_or_lt_of_le hx.1 with rfl | hlt
      · exact ge_of_tendsto
          ((hcont a Set.self_mem_Ici).tendsto.mono_left (nhdsWithin_mono a Set.Ioi_subset_Ici_self))
          (eventually_nhdsWithin_of_forall fun y hy => hnn y hy)
      · exact hnn x hlt)
  have hseq_mono : Monotone seq := by
    intro m n hmn
    dsimp [seq]
    have hsub1 : Set.Icc a (b m) ⊆ Set.Ici a := fun x hx => hx.1
    have hsub2 : Set.Icc (b m) (b n) ⊆ Set.Ici a := fun x hx => le_trans (hb_ge m) hx.1
    have hi1 : IntervalIntegrable f volume a (b m) :=
      (hcont.mono hsub1).intervalIntegrable_of_Icc (hb_ge m)
    have hi2 : IntervalIntegrable f volume (b m) (b n) :=
      (hcont.mono hsub2).intervalIntegrable_of_Icc (hb_mono hmn)
    rw [← intervalIntegral.integral_add_adjacent_intervals hi1 hi2]
    have hnn2 : 0 ≤ ∫ x in (b m)..(b n), f x :=
      intervalIntegral.integral_nonneg (hb_mono hmn) (fun x hx =>
        hnn x (lt_of_lt_of_le (by dsimp [b]; linarith [Nat.cast_nonneg (α := ℝ) m]) hx.1))
    linarith
  have hseq_tend : Tendsto seq atTop (nhds L) := htend.comp hb_top
  have hL_nn : 0 ≤ L := ge_of_tendsto hseq_tend (Eventually.of_forall hseq_nn)
  have hseq_le : ∀ n : ℕ, seq n ≤ L := fun n =>
    ge_of_tendsto hseq_tend (eventually_atTop.mpr ⟨n, fun k hk => hseq_mono hk⟩)
  let g : ℕ → ℝ → ENNReal := fun n =>
    Set.indicator (Set.Ioc a (b n)) (fun x => ENNReal.ofReal (f x))
  have hg_aemeas : ∀ n : ℕ, AEMeasurable (g n) (volume.restrict (Set.Ioi a)) := fun n => by
    have hf_aem : AEMeasurable (fun x => ENNReal.ofReal (f x)) (volume.restrict (Set.Ioi a)) :=
      ENNReal.measurable_ofReal.comp_aemeasurable hmeas.aemeasurable
    exact hf_aem.indicator measurableSet_Ioc
  have hg_mono : ∀ᵐ x ∂(volume.restrict (Set.Ioi a)), Monotone (fun n => g n x) := by
    refine Eventually.of_forall fun x m n hmn => ?_
    dsimp [g]
    by_cases hx : x ∈ Set.Ioc a (b m)
    · have hx' : x ∈ Set.Ioc a (b n) := ⟨hx.1, le_trans hx.2 (hb_mono hmn)⟩
      simp [hx, hx']
    · simp [hx]
  have hsup_eq : ∀ᵐ x ∂(volume.restrict (Set.Ioi a)),
      ENNReal.ofReal (f x) = ⨆ n : ℕ, g n x := by
    filter_upwards [MeasureTheory.ae_restrict_mem measurableSet_Ioi] with x hx
    apply le_antisymm
    · obtain ⟨n, hn⟩ := exists_nat_gt (x - a)
      have hmem : x ∈ Set.Ioc a (b n) := ⟨hx, by dsimp [b]; linarith⟩
      calc ENNReal.ofReal (f x) = g n x := by simp [g, hmem]
        _ ≤ ⨆ k : ℕ, g k x := le_iSup (fun k => g k x) n
    · refine iSup_le fun n => ?_
      dsimp [g]
      by_cases hmem : x ∈ Set.Ioc a (b n) <;> simp [hmem]
  have hlint_n : ∀ n : ℕ, ∫⁻ x in Set.Ioi a, g n x = ENNReal.ofReal (seq n) := by
    intro n
    have hsub : Set.Ioc a (b n) ⊆ Set.Ioi a := fun _ hx => hx.1
    dsimp [g, seq]
    rw [MeasureTheory.lintegral_indicator measurableSet_Ioc,
      MeasureTheory.Measure.restrict_restrict measurableSet_Ioc,
      Set.inter_eq_self_of_subset_left hsub]
    have hi : IntegrableOn f (Set.Ioc a (b n)) volume :=
      (intervalIntegrable_iff_integrableOn_Ioc_of_le (hb_ge n)).mp
        ((hcont.mono (fun x hx => hx.1)).intervalIntegrable_of_Icc (hb_ge n))
    have hnn_n : ∀ᵐ x ∂(volume.restrict (Set.Ioc a (b n))), 0 ≤ f x := by
      filter_upwards [MeasureTheory.ae_restrict_mem measurableSet_Ioc] with x hx
      exact hnn x hx.1
    rw [← MeasureTheory.ofReal_integral_eq_lintegral_ofReal hi hnn_n,
      ← intervalIntegral.integral_of_le (hb_ge n)]
  have hsup_val : (⨆ n : ℕ, ENNReal.ofReal (seq n)) = ENNReal.ofReal L := by
    apply le_antisymm
    · exact iSup_le fun n => ENNReal.ofReal_le_ofReal (hseq_le n)
    · have htend_enn : Tendsto (fun n : ℕ => ENNReal.ofReal (seq n)) atTop (nhds (ENNReal.ofReal L)) :=
        ENNReal.continuous_ofReal.continuousAt.tendsto.comp hseq_tend
      exact le_of_tendsto htend_enn (Eventually.of_forall fun n => le_iSup (fun k => ENNReal.ofReal (seq k)) n)
  have hlint_eq : (∫⁻ x in Set.Ioi a, ENNReal.ofReal (f x)) = ENNReal.ofReal L := by
    rw [MeasureTheory.lintegral_congr_ae hsup_eq, MeasureTheory.lintegral_iSup' hg_aemeas hg_mono]
    simp_rw [hlint_n]
    exact hsup_val
  have hfin : (∫⁻ x in Set.Ioi a, ‖f x‖ₑ) < ⊤ := by
    have hcongr : (∫⁻ x in Set.Ioi a, ‖f x‖ₑ) = ∫⁻ x in Set.Ioi a, ENNReal.ofReal (f x) := by
      refine MeasureTheory.setLIntegral_congr_fun measurableSet_Ioi fun x hx => ?_
      exact Real.enorm_eq_ofReal (hnn x hx)
    rw [hcongr, hlint_eq]
    exact ENNReal.ofReal_lt_top
  have hint : IntegrableOn f (Set.Ioi a) volume := ⟨hmeas, hfin⟩
  refine ⟨hint, ?_⟩
  have hnn_ae : ∀ᵐ x ∂(volume.restrict (Set.Ioi a)), 0 ≤ f x := by
    filter_upwards [MeasureTheory.ae_restrict_mem measurableSet_Ioi] with x hx
    exact hnn x hx
  rw [MeasureTheory.integral_eq_lintegral_of_nonneg_ae hnn_ae hmeas, hlint_eq,
    ENNReal.toReal_ofReal hL_nn]

/-- Self-contained monotone-convergence helper evaluating `∫ x in Set.Ioc 0 1, f x` for a
nonnegative continuous function on `(0, 1]` whose partial integrals `∫ x in a..1, f x → L` as `a → 0+`. -/
private lemma integrableOn_and_integral_Ioc_zero_one_of_nonneg_tendsto
    {f : ℝ → ℝ} {L : ℝ}
    (hcont : ContinuousOn f (Set.Ioc 0 1))
    (hnn : ∀ x ∈ Set.Ioc 0 1, 0 ≤ f x)
    (htend : Tendsto (fun a : ℝ => ∫ x in a..(1 : ℝ), f x) (nhdsWithin 0 (Set.Ioi 0)) (nhds L)) :
    IntegrableOn f (Set.Ioc (0 : ℝ) 1) volume ∧ ∫ x in Set.Ioc (0 : ℝ) 1, f x = L := by
  have hmeas : AEStronglyMeasurable f (volume.restrict (Set.Ioc 0 1)) :=
    hcont.aestronglyMeasurable measurableSet_Ioc
  let a : ℕ → ℝ := fun n => 1 / ((n : ℝ) + 2)
  have ha_pos : ∀ n : ℕ, 0 < a n := fun n => by dsimp [a]; positivity
  have ha_lt1 : ∀ n : ℕ, a n < 1 := fun n => by
    dsimp [a]
    rw [div_lt_one (by positivity)]
    linarith [Nat.cast_nonneg (α := ℝ) n]
  have ha_anti : Antitone a := fun m n hmn => by
    dsimp [a]
    exact one_div_le_one_div_of_le (by positivity)
      (by exact_mod_cast Nat.add_le_add_right hmn 2)
  have ha_tend : Tendsto a atTop (nhdsWithin 0 (Set.Ioi 0)) := by
    refine tendsto_nhdsWithin_iff.mpr ⟨?_, Eventually.of_forall ha_pos⟩
    have h1 : Tendsto (fun n : ℕ => 1 / (((n + 1 : ℕ) : ℝ) + 1)) atTop (nhds 0) :=
      tendsto_one_div_add_atTop_nhds_zero_nat.comp (tendsto_add_atTop_nat 1)
    refine h1.congr fun n => ?_
    dsimp [a]; push_cast; ring_nf
  let seq : ℕ → ℝ := fun n => ∫ x in (a n)..(1 : ℝ), f x
  have hseq_nn : ∀ n : ℕ, 0 ≤ seq n := fun n =>
    intervalIntegral.integral_nonneg (le_of_lt (ha_lt1 n)) (fun x hx =>
      hnn x ⟨lt_of_lt_of_le (ha_pos n) hx.1, hx.2⟩)
  have hseq_mono : Monotone seq := by
    intro m n hmn
    dsimp [seq]
    have hsub1 : Set.Icc (a n) (a m) ⊆ Set.Ioc 0 1 := fun x hx =>
      ⟨lt_of_lt_of_le (ha_pos n) hx.1, le_trans hx.2 (le_of_lt (ha_lt1 m))⟩
    have hsub2 : Set.Icc (a m) 1 ⊆ Set.Ioc 0 1 := fun x hx =>
      ⟨lt_of_lt_of_le (ha_pos m) hx.1, hx.2⟩
    have hi1 : IntervalIntegrable f volume (a n) (a m) :=
      (hcont.mono hsub1).intervalIntegrable_of_Icc (ha_anti hmn)
    have hi2 : IntervalIntegrable f volume (a m) 1 :=
      (hcont.mono hsub2).intervalIntegrable_of_Icc (le_of_lt (ha_lt1 m))
    rw [← intervalIntegral.integral_add_adjacent_intervals hi1 hi2]
    have hnn1 : 0 ≤ ∫ x in (a n)..(a m), f x :=
      intervalIntegral.integral_nonneg (ha_anti hmn) (fun x hx =>
        hnn x ⟨lt_of_lt_of_le (ha_pos n) hx.1, le_trans hx.2 (le_of_lt (ha_lt1 m))⟩)
    linarith
  have hseq_tend : Tendsto seq atTop (nhds L) := htend.comp ha_tend
  have hL_nn : 0 ≤ L := ge_of_tendsto hseq_tend (Eventually.of_forall hseq_nn)
  have hseq_le : ∀ n : ℕ, seq n ≤ L := fun n =>
    ge_of_tendsto hseq_tend (eventually_atTop.mpr ⟨n, fun k hk => hseq_mono hk⟩)
  let g : ℕ → ℝ → ENNReal := fun n =>
    Set.indicator (Set.Ioc (a n) 1) (fun x => ENNReal.ofReal (f x))
  have hg_aemeas : ∀ n : ℕ, AEMeasurable (g n) (volume.restrict (Set.Ioc 0 1)) := fun n => by
    have hf_aem : AEMeasurable (fun x => ENNReal.ofReal (f x)) (volume.restrict (Set.Ioc 0 1)) :=
      ENNReal.measurable_ofReal.comp_aemeasurable hmeas.aemeasurable
    exact hf_aem.indicator measurableSet_Ioc
  have hg_mono : ∀ᵐ x ∂(volume.restrict (Set.Ioc 0 1)), Monotone (fun n => g n x) := by
    refine Eventually.of_forall fun x m n hmn => ?_
    dsimp [g]
    by_cases hx : x ∈ Set.Ioc (a m) 1
    · have hx' : x ∈ Set.Ioc (a n) 1 := ⟨lt_of_le_of_lt (ha_anti hmn) hx.1, hx.2⟩
      simp [hx, hx']
    · simp [hx]
  have hsup_eq : ∀ᵐ x ∂(volume.restrict (Set.Ioc 0 1)),
      ENNReal.ofReal (f x) = ⨆ n : ℕ, g n x := by
    filter_upwards [MeasureTheory.ae_restrict_mem measurableSet_Ioc] with x hx
    apply le_antisymm
    · obtain ⟨n, hn⟩ := exists_nat_gt (1 / x)
      have hlt : a n < x := by
        dsimp [a]
        rw [div_lt_iff₀ (by positivity)]
        have h1 : 1 < (n : ℝ) * x := (div_lt_iff₀ hx.1).mp hn
        nlinarith [hx.1]
      have hmem : x ∈ Set.Ioc (a n) 1 := ⟨hlt, hx.2⟩
      calc ENNReal.ofReal (f x) = g n x := by simp [g, hmem]
        _ ≤ ⨆ k : ℕ, g k x := le_iSup (fun k => g k x) n
    · refine iSup_le fun n => ?_
      dsimp [g]
      by_cases hmem : x ∈ Set.Ioc (a n) 1 <;> simp [hmem]
  have hlint_n : ∀ n : ℕ, ∫⁻ x in Set.Ioc 0 1, g n x = ENNReal.ofReal (seq n) := by
    intro n
    have hsub : Set.Ioc (a n) 1 ⊆ Set.Ioc 0 1 := Set.Ioc_subset_Ioc_left (le_of_lt (ha_pos n))
    dsimp [g, seq]
    rw [MeasureTheory.lintegral_indicator measurableSet_Ioc,
      MeasureTheory.Measure.restrict_restrict measurableSet_Ioc,
      Set.inter_eq_self_of_subset_left hsub]
    have hi : IntegrableOn f (Set.Ioc (a n) 1) volume :=
      (intervalIntegrable_iff_integrableOn_Ioc_of_le (le_of_lt (ha_lt1 n))).mp
        ((hcont.mono (fun x hx => ⟨lt_of_lt_of_le (ha_pos n) hx.1, hx.2⟩)).intervalIntegrable_of_Icc
          (le_of_lt (ha_lt1 n)))
    have hnn_n : ∀ᵐ x ∂(volume.restrict (Set.Ioc (a n) 1)), 0 ≤ f x := by
      filter_upwards [MeasureTheory.ae_restrict_mem measurableSet_Ioc] with x hx
      exact hnn x (hsub hx)
    rw [← MeasureTheory.ofReal_integral_eq_lintegral_ofReal hi hnn_n,
      ← intervalIntegral.integral_of_le (le_of_lt (ha_lt1 n))]
  have hsup_val : (⨆ n : ℕ, ENNReal.ofReal (seq n)) = ENNReal.ofReal L := by
    apply le_antisymm
    · exact iSup_le fun n => ENNReal.ofReal_le_ofReal (hseq_le n)
    · have htend_enn : Tendsto (fun n : ℕ => ENNReal.ofReal (seq n)) atTop (nhds (ENNReal.ofReal L)) :=
        ENNReal.continuous_ofReal.continuousAt.tendsto.comp hseq_tend
      exact le_of_tendsto htend_enn (Eventually.of_forall fun n => le_iSup (fun k => ENNReal.ofReal (seq k)) n)
  have hlint_eq : (∫⁻ x in Set.Ioc 0 1, ENNReal.ofReal (f x)) = ENNReal.ofReal L := by
    rw [MeasureTheory.lintegral_congr_ae hsup_eq, MeasureTheory.lintegral_iSup' hg_aemeas hg_mono]
    simp_rw [hlint_n]
    exact hsup_val
  have hfin : (∫⁻ x in Set.Ioc 0 1, ‖f x‖ₑ) < ⊤ := by
    have hcongr : (∫⁻ x in Set.Ioc 0 1, ‖f x‖ₑ) = ∫⁻ x in Set.Ioc 0 1, ENNReal.ofReal (f x) := by
      refine MeasureTheory.setLIntegral_congr_fun measurableSet_Ioc fun x hx => ?_
      exact Real.enorm_eq_ofReal (hnn x hx)
    rw [hcongr, hlint_eq]
    exact ENNReal.ofReal_lt_top
  have hint : IntegrableOn f (Set.Ioc (0 : ℝ) 1) volume := ⟨hmeas, hfin⟩
  refine ⟨hint, ?_⟩
  have hnn_ae : ∀ᵐ x ∂(volume.restrict (Set.Ioc 0 1)), 0 ≤ f x := by
    filter_upwards [MeasureTheory.ae_restrict_mem measurableSet_Ioc] with x hx
    exact hnn x hx
  rw [MeasureTheory.integral_eq_lintegral_of_nonneg_ae hnn_ae hmeas, hlint_eq,
    ENNReal.toReal_ofReal hL_nn]

private lemma rankine_integral_eq :
    ∫ r in Set.Ioi (0 : ℝ), rankineRingIntegrand r = 1 / 32 := by
  have hunion : Set.Ioi (0 : ℝ) = Set.Ioc 0 1 ∪ Set.Ioi 1 :=
    (Set.Ioc_union_Ioi_eq_Ioi (by norm_num : (0 : ℝ) ≤ 1)).symm
  have hdisj : Disjoint (Set.Ioc (0 : ℝ) 1) (Set.Ioi 1) :=
    Set.disjoint_left.mpr fun _ h1 h2 => not_lt_of_ge h1.2 h2
  have hIoc_zero : ∫ r in Set.Ioc (0 : ℝ) 1, rankineRingIntegrand r = 0 :=
    MeasureTheory.setIntegral_eq_zero_of_forall_eq_zero rankine_integrand_eq.1
  have hIoc_int : IntegrableOn rankineRingIntegrand (Set.Ioc (0 : ℝ) 1) volume :=
    (integrableOn_zero (μ := volume) (s := Set.Ioc (0 : ℝ) 1)).congr_fun
      (fun r hr => (rankine_integrand_eq.1 r hr).symm) measurableSet_Ioc
  -- Evaluate the Ioi 1 part using the exact antiderivative F(r) = -1/(16 r²) + 1/(32 r⁴)
  set F : ℝ → ℝ := fun r => -(1 / (16 * r ^ 2)) + 1 / (32 * r ^ 4)
  have hF_deriv : ∀ r ∈ Set.Ici (1 : ℝ), HasDerivAt F ((r ^ 2 - 1) / (8 * r ^ 5)) r := by
    intro r hr
    have hr_pos : 0 < r := lt_of_lt_of_le (by norm_num) hr
    have hr_ne : r ≠ 0 := ne_of_gt hr_pos
    have h1 : HasDerivAt (fun x : ℝ => (16 * x ^ 2)⁻¹)
        (-(16 * (2 * r)) / (16 * r ^ 2) ^ 2) r := by
      have hd : HasDerivAt (fun x : ℝ => 16 * x ^ 2) (16 * (2 * r)) r := by
        simpa using ((hasDerivAt_pow 2 r).const_mul (16 : ℝ))
      exact hd.inv (by positivity : (16 : ℝ) * r ^ 2 ≠ 0)
    have h2 : HasDerivAt (fun x : ℝ => (32 * x ^ 4)⁻¹)
        (-(32 * (4 * r ^ 3)) / (32 * r ^ 4) ^ 2) r := by
      have hd : HasDerivAt (fun x : ℝ => 32 * x ^ 4) (32 * (4 * r ^ 3)) r := by
        simpa using ((hasDerivAt_pow 4 r).const_mul (32 : ℝ))
      exact hd.inv (by positivity : (32 : ℝ) * r ^ 4 ≠ 0)
    have hF_eq : F = fun x => -((16 * x ^ 2)⁻¹) + (32 * x ^ 4)⁻¹ := by
      funext x; dsimp only [F]; simp only [one_div]
    rw [hF_eq]
    convert h1.neg.add h2 using 1
    field_simp [hr_ne]
    ring
  have hF_tendsto : Tendsto F atTop (nhds 0) := by
    have h1 : Tendsto (fun r : ℝ => -((16 * r ^ 2)⁻¹)) atTop (nhds 0) := by
      have hsq : Tendsto (fun r : ℝ => 16 * r ^ 2) atTop atTop :=
        (tendsto_pow_atTop (by norm_num : 2 ≠ 0)).const_mul_atTop (by norm_num)
      simpa only [Function.comp_def, neg_zero] using (tendsto_inv_atTop_zero.comp hsq).neg
    have h2 : Tendsto (fun r : ℝ => (32 * r ^ 4)⁻¹) atTop (nhds 0) := by
      have h4 : Tendsto (fun r : ℝ => 32 * r ^ 4) atTop atTop :=
        (tendsto_pow_atTop (by norm_num : 4 ≠ 0)).const_mul_atTop (by norm_num)
      simpa only [Function.comp_def] using tendsto_inv_atTop_zero.comp h4
    have hF_eq : F = fun x => -((16 * x ^ 2)⁻¹) + (32 * x ^ 4)⁻¹ := by
      funext x; dsimp only [F]; simp only [one_div]
    rw [hF_eq]
    simpa only [add_zero] using h1.add h2
  have hnonneg_tail : ∀ r ∈ Set.Ioi (1 : ℝ), 0 ≤ (r ^ 2 - 1) / (8 * r ^ 5) := by
    intro r hr
    have hr1 : (1 : ℝ) < r := hr
    have hnum : 0 ≤ r ^ 2 - 1 := by nlinarith
    have hden : 0 < 8 * r ^ 5 := by positivity
    exact div_nonneg hnum (le_of_lt hden)
  have hcont_tail : ContinuousOn (fun r : ℝ => (r ^ 2 - 1) / (8 * r ^ 5)) (Set.Ici 1) := by
    refine ((continuousOn_id.pow 2).sub continuousOn_const).div
      (continuousOn_const.mul (continuousOn_id.pow 5)) ?_
    intro r hr
    have : 0 < r := lt_of_lt_of_le (by norm_num) hr
    positivity
  have htail_tend : Tendsto (fun b : ℝ => ∫ r in (1 : ℝ)..b, (r ^ 2 - 1) / (8 * r ^ 5))
      atTop (nhds (1 / 32 : ℝ)) := by
    have hform : ∀ᶠ b : ℝ in atTop, ∫ r in (1 : ℝ)..b, (r ^ 2 - 1) / (8 * r ^ 5) = F b - F 1 := by
      filter_upwards [eventually_ge_atTop (1 : ℝ)] with b hb
      have hint_b : IntervalIntegrable (fun r : ℝ => (r ^ 2 - 1) / (8 * r ^ 5)) volume 1 b :=
        (hcont_tail.mono (fun r hr => hr.1)).intervalIntegrable_of_Icc hb
      refine intervalIntegral.integral_eq_sub_of_hasDerivAt ?_ hint_b
      intro r hr
      rw [Set.uIcc_of_le hb] at hr
      exact hF_deriv r hr.1
    have hlim : Tendsto (fun b : ℝ => F b - F 1) atTop (nhds (1 / 32 : ℝ)) := by
      have h1 : Tendsto (fun b : ℝ => F b - F 1) atTop (nhds (0 - F 1)) :=
        hF_tendsto.sub tendsto_const_nhds
      have hval : (0 : ℝ) - F 1 = 1 / 32 := by dsimp only [F]; norm_num
      rwa [hval] at h1
    exact hlim.congr' (hform.mono fun _ h => h.symm)
  obtain ⟨htail_int, htail_val⟩ :=
    integrableOn_and_integral_Ioi_of_nonneg_tendsto hcont_tail hnonneg_tail htail_tend
  have hIoi_int : IntegrableOn rankineRingIntegrand (Set.Ioi 1) volume :=
    htail_int.congr_fun (fun r hr => (rankine_integrand_eq.2 r hr).symm) measurableSet_Ioi
  have hIoi_val : ∫ r in Set.Ioi (1 : ℝ), rankineRingIntegrand r = 1 / 32 := by
    rw [MeasureTheory.setIntegral_congr_fun measurableSet_Ioi rankine_integrand_eq.2, htail_val]
  rw [hunion, MeasureTheory.setIntegral_union hdisj measurableSet_Ioi hIoc_int hIoi_int,
    hIoc_zero, hIoi_val, zero_add]

private lemma gaussian_swirl_and_inner (r : ℝ) (hr : 0 < r) :
    gaussianSwirl r = (1 / r) * ∫ s in (0 : ℝ)..r, s * gaussianCore s ∧
    ∫ s in (0 : ℝ)..r, s * (r ^ 2 / 2 - s ^ 2) * gaussianCore s =
      (r ^ 2 - 2 + (2 + r ^ 2) * Real.exp (-r ^ 2)) / 4 := by
  have hint1 : ∫ s in (0 : ℝ)..r, s * Real.exp (-s ^ 2) = (1 - Real.exp (-r ^ 2)) / 2 := by
    have hderiv : ∀ s ∈ Set.uIcc (0 : ℝ) r,
        HasDerivAt (fun x : ℝ => -(1 / 2 : ℝ) * Real.exp (-x ^ 2)) (s * Real.exp (-s ^ 2)) s := by
      intro s _
      have hu : HasDerivAt (fun x : ℝ => -x ^ 2) (-(2 * s)) s := by
        convert (hasDerivAt_pow 2 s).neg using 1
        ring
      convert hu.exp.const_mul (-(1 / 2 : ℝ)) using 1
      ring
    have hi : IntervalIntegrable (fun s : ℝ => s * Real.exp (-s ^ 2)) volume 0 r := by
      apply Continuous.intervalIntegrable; fun_prop
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hderiv hi]
    norm_num
    ring
  have hint3 : ∫ s in (0 : ℝ)..r, s ^ 3 * Real.exp (-s ^ 2) =
      (1 - (1 + r ^ 2) * Real.exp (-r ^ 2)) / 2 := by
    have hderiv : ∀ s ∈ Set.uIcc (0 : ℝ) r,
        HasDerivAt (fun x : ℝ => -(1 / 2 : ℝ) * (1 + x ^ 2) * Real.exp (-x ^ 2))
          (s ^ 3 * Real.exp (-s ^ 2)) s := by
      intro s _
      have hp : HasDerivAt (fun x : ℝ => -(1 / 2 : ℝ) * (1 + x ^ 2)) (-(1 / 2 : ℝ) * (2 * s)) s := by
        have h1 : HasDerivAt (fun x : ℝ => (1 : ℝ) + x ^ 2) (2 * s) s := by
          convert (hasDerivAt_pow 2 s).const_add (1 : ℝ) using 1
          ring
        exact h1.const_mul (-(1 / 2 : ℝ))
      have he : HasDerivAt (fun x : ℝ => Real.exp (-x ^ 2)) (Real.exp (-s ^ 2) * (-(2 * s))) s := by
        have hu : HasDerivAt (fun x : ℝ => -x ^ 2) (-(2 * s)) s := by
          convert (hasDerivAt_pow 2 s).neg using 1
          ring
        exact hu.exp
      convert hp.mul he using 1
      ring
    have hi : IntervalIntegrable (fun s : ℝ => s ^ 3 * Real.exp (-s ^ 2)) volume 0 r := by
      apply Continuous.intervalIntegrable; fun_prop
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hderiv hi]
    norm_num
    ring
  constructor
  · unfold gaussianSwirl gaussianCore
    rw [hint1]
    field_simp [ne_of_gt hr]
  · unfold gaussianCore
    have hrew : (fun s : ℝ => s * (r ^ 2 / 2 - s ^ 2) * Real.exp (-s ^ 2)) =
        (fun s : ℝ => (r ^ 2 / 2) * (s * Real.exp (-s ^ 2)) - s ^ 3 * Real.exp (-s ^ 2)) := by
      funext s; ring
    rw [hrew, intervalIntegral.integral_sub]
    · rw [intervalIntegral.integral_const_mul, hint1, hint3]
      ring
    · apply Continuous.intervalIntegrable; fun_prop
    · apply Continuous.intervalIntegrable; fun_prop

private lemma exp_neg_taylor_bounds {x : ℝ} (hx : 0 ≤ x) :
    1 - x + x ^ 2 / 2 - x ^ 3 / 6 ≤ Real.exp (-x) ∧ Real.exp (-x) ≤ 1 - x + x ^ 2 / 2 := by
  have h0 : ∀ y : ℝ, 0 ≤ y → 1 - y ≤ Real.exp (-y) := by
    intro y _
    linarith [Real.add_one_le_exp (-y)]
  have h1 : ∀ y : ℝ, 0 ≤ y → Real.exp (-y) ≤ 1 - y + y ^ 2 / 2 := by
    intro y hy
    have hle := hasDerivAt_le_of_nonneg (f := fun t : ℝ => 1 - t + t ^ 2 / 2 - Real.exp (-t))
      (f' := fun t : ℝ => -1 + t + Real.exp (-t)) hy
      (fun t _ => by
        have h1' : HasDerivAt (fun z : ℝ => (1 : ℝ) - z) (-1) t :=
          (hasDerivAt_id' t).neg.const_add (1 : ℝ) |> fun h => by
            convert h using 1
        have h2' : HasDerivAt (fun z : ℝ => z ^ 2 / 2) t t := by
          convert (hasDerivAt_pow 2 t).div_const (2 : ℝ) using 1; ring
        have h3' : HasDerivAt (fun z : ℝ => Real.exp (-z)) (Real.exp (-t) * (-1)) t :=
          (hasDerivAt_id' t).neg.exp
        convert (h1'.add h2').sub h3' using 1; ring)
      (fun t ht => by linarith [h0 t ht.1])
    norm_num at hle
    linarith
  have h2 : 1 - x + x ^ 2 / 2 - x ^ 3 / 6 ≤ Real.exp (-x) := by
    have hle := hasDerivAt_le_of_nonneg
      (f := fun t : ℝ => Real.exp (-t) - (1 - t + t ^ 2 / 2 - t ^ 3 / 6))
      (f' := fun t : ℝ => 1 - t + t ^ 2 / 2 - Real.exp (-t)) hx
      (fun t _ => by
        have he : HasDerivAt (fun z : ℝ => Real.exp (-z)) (Real.exp (-t) * (-1)) t :=
          (hasDerivAt_id' t).neg.exp
        have h1' : HasDerivAt (fun z : ℝ => (1 : ℝ) - z) (-1) t := by
          convert (hasDerivAt_id' t).neg.const_add (1 : ℝ) using 1
        have h2' : HasDerivAt (fun z : ℝ => z ^ 2 / 2) t t := by
          convert (hasDerivAt_pow 2 t).div_const (2 : ℝ) using 1; ring
        have h3' : HasDerivAt (fun z : ℝ => z ^ 3 / 6) (t ^ 2 / 2) t := by
          convert (hasDerivAt_pow 3 t).div_const (6 : ℝ) using 1; ring
        convert he.sub ((h1'.add h2').sub h3') using 1; ring)
      (fun t ht => by linarith [h1 t ht.1])
    norm_num at hle
    linarith
  exact ⟨h2, h1 x hx⟩

/-- Exact algebraic primitive helper `H(u)` satisfying
`H'(u) + 2(e^{-u} - e^{-2u})/u = (1 - e^{-u})(u - 2 + (2 + u)e^{-u})/u³`. -/
private def gaussPrimH (u : ℝ) : ℝ :=
  (-u + 1 + 2 * (u - 1) * Real.exp (-u) + (1 - u) * Real.exp (-2 * u)) / u ^ 2

private lemma gaussPrimH_deriv_at_sq {r : ℝ} (hr : 0 < r) :
    HasDerivAt (fun x : ℝ => gaussPrimH (x ^ 2) / 16)
      (gaussianRingIntegrand r - (1 / 4 : ℝ) * ((Real.exp (-r ^ 2) - Real.exp (-2 * r ^ 2)) / r)) r := by
  set N : ℝ → ℝ := fun u =>
    -u + 1 + 2 * (u - 1) * Real.exp (-u) + (1 - u) * Real.exp (-2 * u)
  have hN_deriv : ∀ u : ℝ, HasDerivAt N
      (-1 + (4 - 2 * u) * Real.exp (-u) + (2 * u - 3) * Real.exp (-2 * u)) u := by
    intro u
    have h1 : HasDerivAt (fun z : ℝ => -z + 1) (-1) u := by
      simpa using (hasDerivAt_id' u).neg.add_const (1 : ℝ)
    have h2 : HasDerivAt (fun z : ℝ => 2 * (z - 1) * Real.exp (-z))
        (2 * Real.exp (-u) + 2 * (u - 1) * (Real.exp (-u) * (-1))) u := by
      have ha : HasDerivAt (fun z : ℝ => 2 * (z - 1)) 2 u := by
        simpa using ((hasDerivAt_id' u).sub_const (1 : ℝ)).const_mul (2 : ℝ)
      have hb : HasDerivAt (fun z : ℝ => Real.exp (-z)) (Real.exp (-u) * (-1)) u :=
        (hasDerivAt_id' u).neg.exp
      exact ha.mul hb
    have h3 : HasDerivAt (fun z : ℝ => (1 - z) * Real.exp (-2 * z))
        ((-1) * Real.exp (-2 * u) + (1 - u) * (Real.exp (-2 * u) * (-2))) u := by
      have ha : HasDerivAt (fun z : ℝ => (1 : ℝ) - z) (-1) u := by
        convert (hasDerivAt_id' u).neg.const_add (1 : ℝ) using 1
      have hb : HasDerivAt (fun z : ℝ => Real.exp (-2 * z)) (Real.exp (-2 * u) * (-2)) u := by
        have hlin : HasDerivAt (fun z : ℝ => (-2 : ℝ) * z) (-2) u := by
          simpa using (hasDerivAt_id' u).const_mul (-2 : ℝ)
        exact hlin.exp
      exact ha.mul hb
    convert (h1.add h2).add h3 using 1
    ring
  have hH_deriv : ∀ u : ℝ, 0 < u →
      HasDerivAt gaussPrimH
        (((1 - Real.exp (-u)) * (u - 2 + (2 + u) * Real.exp (-u))) / u ^ 3 -
          2 * ((Real.exp (-u) - Real.exp (-2 * u)) / u)) u := by
    intro u hu
    have hu_ne : u ≠ 0 := ne_of_gt hu
    have hq := (hN_deriv u).div (hasDerivAt_pow 2 u) (pow_ne_zero 2 hu_ne)
    have hH_eq : gaussPrimH = fun z => N z / z ^ 2 := by
      funext z; rfl
    rw [hH_eq]
    convert hq using 1
    dsimp only [N]
    have hexp2 : Real.exp (-2 * u) = Real.exp (-u) ^ 2 := by
      rw [sq, ← Real.exp_add]; congr 1; ring
    rw [hexp2]
    field_simp [hu_ne]
    ring
  have hcomp : HasDerivAt (fun x : ℝ => gaussPrimH (x ^ 2))
      ((((1 - Real.exp (-r ^ 2)) * (r ^ 2 - 2 + (2 + r ^ 2) * Real.exp (-r ^ 2))) / (r ^ 2) ^ 3 -
          2 * ((Real.exp (-r ^ 2) - Real.exp (-2 * r ^ 2)) / r ^ 2)) * ((2 : ℕ) * r ^ (2 - 1))) r :=
    HasDerivAt.comp (h₂ := gaussPrimH) (h := fun x : ℝ => x ^ 2) r
      (hH_deriv (r ^ 2) (sq_pos_of_pos hr)) (hasDerivAt_pow 2 r)
  have hdiv16 := hcomp.div_const (16 : ℝ)
  convert hdiv16 using 1
  unfold gaussianRingIntegrand gaussianSwirl
  rw [(gaussian_swirl_and_inner r hr).2]
  have hr_ne : r ≠ 0 := ne_of_gt hr
  field_simp [hr_ne]
  ring

private lemma gaussPrimH_bounds_small {u : ℝ} (hu0 : 0 < u) (hu1 : u ≤ 1) :
    1 - 3 * u ≤ gaussPrimH u ∧ gaussPrimH u ≤ 1 := by
  have hb1 := exp_neg_taylor_bounds (le_of_lt hu0)
  have hb2 := exp_neg_taylor_bounds (show 0 ≤ 2 * u by linarith)
  have h2u_eq : -2 * u = -(2 * u) := by ring
  unfold gaussPrimH
  rw [h2u_eq]
  have hu2_pos : 0 < u ^ 2 := sq_pos_of_pos hu0
  constructor
  · rw [le_div_iff₀ hu2_pos]
    have h1 : 2 * (u - 1) * (1 - u + u ^ 2 / 2) ≤ 2 * (u - 1) * Real.exp (-u) :=
      mul_le_mul_of_nonpos_left hb1.2 (by linarith)
    have h2 : (1 - u) * (1 - 2 * u + (2 * u) ^ 2 / 2 - (2 * u) ^ 3 / 6) ≤
        (1 - u) * Real.exp (-(2 * u)) :=
      mul_le_mul_of_nonneg_left hb2.1 (by linarith)
    have hpoly : (1 - 3 * u) * u ^ 2 ≤
        -u + 1 + 2 * (u - 1) * (1 - u + u ^ 2 / 2) +
          (1 - u) * (1 - 2 * u + (2 * u) ^ 2 / 2 - (2 * u) ^ 3 / 6) := by
      have hu3 : 0 ≤ u ^ 3 := by positivity
      have hu4 : 0 ≤ u ^ 4 := by positivity
      nlinarith
    linarith
  · rw [div_le_iff₀ hu2_pos]
    have h1 : 2 * (u - 1) * Real.exp (-u) ≤ 2 * (u - 1) * (1 - u + u ^ 2 / 2 - u ^ 3 / 6) :=
      mul_le_mul_of_nonpos_left hb1.1 (by linarith)
    have h2 : (1 - u) * Real.exp (-(2 * u)) ≤ (1 - u) * (1 - 2 * u + (2 * u) ^ 2 / 2) :=
      mul_le_mul_of_nonneg_left hb2.2 (by linarith)
    have hpoly : -u + 1 + 2 * (u - 1) * (1 - u + u ^ 2 / 2 - u ^ 3 / 6) +
        (1 - u) * (1 - 2 * u + (2 * u) ^ 2 / 2) ≤ 1 * u ^ 2 := by
      have hu3 : 0 ≤ u ^ 3 := by positivity
      have hu4 : 0 ≤ u ^ 4 := by positivity
      nlinarith
    linarith

private lemma gaussPrimH_tendsto_zero_atTop :
    Tendsto (fun r : ℝ => gaussPrimH (r ^ 2) / 16) atTop (nhds 0) := by
  have hbound : ∀ r : ℝ, 1 ≤ r → |gaussPrimH (r ^ 2) / 16| ≤ (4 * r ^ 2 + 4) / (16 * r ^ 4) := by
    intro r hr
    have hu : 1 ≤ r ^ 2 := by nlinarith
    have hu_pos : 0 < r ^ 2 := by linarith
    have he1_le : Real.exp (-r ^ 2) ≤ 1 := Real.exp_le_one_iff.mpr (by linarith)
    have he2_le : Real.exp (-2 * r ^ 2) ≤ 1 := Real.exp_le_one_iff.mpr (by linarith)
    have he1_pos : 0 ≤ Real.exp (-r ^ 2) := le_of_lt (Real.exp_pos _)
    have he2_pos : 0 ≤ Real.exp (-2 * r ^ 2) := le_of_lt (Real.exp_pos _)
    unfold gaussPrimH
    rw [abs_div, abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 16), abs_of_pos (sq_pos_of_pos hu_pos)]
    rw [div_div]
    have hnum : |-r ^ 2 + 1 + 2 * (r ^ 2 - 1) * Real.exp (-r ^ 2) +
        (1 - r ^ 2) * Real.exp (-2 * r ^ 2)| ≤ 4 * r ^ 2 + 4 := by
      rw [abs_le]
      constructor <;> nlinarith
    have hden_eq : (r ^ 2) ^ 2 * 16 = 16 * r ^ 4 := by ring
    rw [hden_eq]
    exact div_le_div_of_nonneg_right hnum (by positivity)
  have htop : Tendsto (fun r : ℝ => (4 * r ^ 2 + 4) / (16 * r ^ 4)) atTop (nhds 0) := by
    have heq : ∀ r : ℝ, 1 ≤ r → (4 * r ^ 2 + 4) / (16 * r ^ 4) =
        (1 / 4 : ℝ) * (r ^ 2)⁻¹ + (1 / 4 : ℝ) * (r ^ 4)⁻¹ := by
      intro r hr
      have hr_ne : r ≠ 0 := by linarith
      field_simp [hr_ne]; ring
    have h1 : Tendsto (fun r : ℝ => (1 / 4 : ℝ) * (r ^ 2)⁻¹) atTop (nhds 0) := by
      simpa using (tendsto_inv_atTop_zero.comp (tendsto_pow_atTop (by norm_num : 2 ≠ 0))).const_mul (1 / 4 : ℝ)
    have h2 : Tendsto (fun r : ℝ => (1 / 4 : ℝ) * (r ^ 4)⁻¹) atTop (nhds 0) := by
      simpa using (tendsto_inv_atTop_zero.comp (tendsto_pow_atTop (by norm_num : 4 ≠ 0))).const_mul (1 / 4 : ℝ)
    have hsum : Tendsto (fun r : ℝ => (1 / 4 : ℝ) * (r ^ 2)⁻¹ + (1 / 4 : ℝ) * (r ^ 4)⁻¹) atTop (nhds 0) := by
      simpa using h1.add h2
    refine hsum.congr' (eventually_atTop.mpr ⟨1, fun r hr => (heq r hr).symm⟩)
  refine squeeze_zero_norm' ?_ htop
  exact eventually_atTop.mpr ⟨1, fun r hr => by simpa only [Real.norm_eq_abs] using hbound r hr⟩

private lemma gaussPrimH_tendsto_right_zero :
    Tendsto (fun a : ℝ => gaussPrimH (a ^ 2) / 16) (nhdsWithin 0 (Set.Ioi 0)) (nhds (1 / 16 : ℝ)) := by
  have hlo : Tendsto (fun a : ℝ => (1 - 3 * a ^ 2) / 16) (nhdsWithin 0 (Set.Ioi 0))
      (nhds (1 / 16 : ℝ)) := by
    have hc : Continuous (fun a : ℝ => (1 - 3 * a ^ 2) / 16) := by fun_prop
    have := (hc.continuousAt (x := (0 : ℝ))).tendsto.mono_left (nhdsWithin_le_nhds (s := Set.Ioi 0))
    simpa using this
  have hhi : Tendsto (fun _ : ℝ => (1 / 16 : ℝ)) (nhdsWithin 0 (Set.Ioi 0)) (nhds (1 / 16 : ℝ)) :=
    tendsto_const_nhds
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hlo hhi ?_ ?_
  · filter_upwards [Ioo_mem_nhdsGT (by norm_num : (0 : ℝ) < 1)] with a ha
    have ha2_pos : 0 < a ^ 2 := sq_pos_of_pos ha.1
    have ha2_le : a ^ 2 ≤ 1 := by nlinarith [ha.1, ha.2]
    have hb := (gaussPrimH_bounds_small ha2_pos ha2_le).1
    linarith
  · filter_upwards [Ioo_mem_nhdsGT (by norm_num : (0 : ℝ) < 1)] with a ha
    have ha2_pos : 0 < a ^ 2 := sq_pos_of_pos ha.1
    have ha2_le : a ^ 2 ≤ 1 := by nlinarith [ha.1, ha.2]
    have hb := (gaussPrimH_bounds_small ha2_pos ha2_le).2
    linarith

private lemma frullani_gauss_interval {a b : ℝ} (ha : 0 < a) (hab : a ≤ b) :
    ∫ r in a..b, (Real.exp (-r ^ 2) - Real.exp (-2 * r ^ 2)) / r =
      (∫ r in a..(Real.sqrt 2 * a), Real.exp (-r ^ 2) / r) -
      (∫ r in b..(Real.sqrt 2 * b), Real.exp (-r ^ 2) / r) := by
  have hsq2_pos : 0 < Real.sqrt 2 := Real.sqrt_pos.mpr (by norm_num)
  have hsq2_ne : Real.sqrt 2 ≠ 0 := ne_of_gt hsq2_pos
  have hsq2_sq : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have hcont_g : ContinuousOn (fun s : ℝ => Real.exp (-s ^ 2) / s) (Set.Ioi 0) :=
    (Continuous.continuousOn (by fun_prop)).div continuousOn_id (fun s hs => ne_of_gt hs)
  have hint_ab : IntervalIntegrable (fun s : ℝ => Real.exp (-s ^ 2) / s) volume a b :=
    (hcont_g.mono (fun s hs => lt_of_lt_of_le (lt_min ha (lt_of_lt_of_le ha hab)) hs.1)).intervalIntegrable
  have hint_2 : IntervalIntegrable (fun s : ℝ => Real.exp (-2 * s ^ 2) / s) volume a b := by
    have hc : ContinuousOn (fun s : ℝ => Real.exp (-2 * s ^ 2) / s) (Set.Ioi 0) :=
      (Continuous.continuousOn (by fun_prop)).div continuousOn_id (fun s hs => ne_of_gt hs)
    exact (hc.mono (fun s hs => lt_of_lt_of_le (lt_min ha (lt_of_lt_of_le ha hab)) hs.1)).intervalIntegrable
  have hsub : ∫ r in a..b, (Real.exp (-r ^ 2) - Real.exp (-2 * r ^ 2)) / r =
      (∫ r in a..b, Real.exp (-r ^ 2) / r) - ∫ r in a..b, Real.exp (-2 * r ^ 2) / r := by
    have hrew : (fun r : ℝ => (Real.exp (-r ^ 2) - Real.exp (-2 * r ^ 2)) / r) =
        (fun r : ℝ => Real.exp (-r ^ 2) / r - Real.exp (-2 * r ^ 2) / r) := by
      funext r; ring
    rw [hrew, intervalIntegral.integral_sub hint_ab hint_2]
  have hscale : ∫ r in a..b, Real.exp (-2 * r ^ 2) / r =
      ∫ s in (Real.sqrt 2 * a)..(Real.sqrt 2 * b), Real.exp (-s ^ 2) / s := by
    have hrew : (fun r : ℝ => Real.exp (-2 * r ^ 2) / r) =
        (fun r : ℝ => Real.sqrt 2 * (Real.exp (-(Real.sqrt 2 * r) ^ 2) / (Real.sqrt 2 * r))) := by
      funext r
      have harg : -(Real.sqrt 2 * r) ^ 2 = -2 * r ^ 2 := by
        calc -(Real.sqrt 2 * r) ^ 2 = -(Real.sqrt 2 ^ 2 * r ^ 2) := by ring
          _ = -(2 * r ^ 2) := by rw [hsq2_sq]
          _ = -2 * r ^ 2 := by ring
      rw [harg]
      field_simp [hsq2_ne]
    rw [hrew, intervalIntegral.integral_const_mul]
    rw [intervalIntegral.integral_comp_mul_left (f := fun s : ℝ => Real.exp (-s ^ 2) / s) hsq2_ne]
    simp [smul_eq_mul, hsq2_ne]
  rw [hsub, hscale]
  have hint_a_2a : IntervalIntegrable (fun s : ℝ => Real.exp (-s ^ 2) / s) volume a (Real.sqrt 2 * a) :=
    (hcont_g.mono (fun s hs => lt_of_lt_of_le (lt_min ha (mul_pos hsq2_pos ha)) hs.1)).intervalIntegrable
  have hint_2a_b : IntervalIntegrable (fun s : ℝ => Real.exp (-s ^ 2) / s) volume (Real.sqrt 2 * a) b :=
    (hcont_g.mono (fun s hs => lt_of_lt_of_le (lt_min (mul_pos hsq2_pos ha) (lt_of_lt_of_le ha hab)) hs.1)).intervalIntegrable
  have hint_b_2b : IntervalIntegrable (fun s : ℝ => Real.exp (-s ^ 2) / s) volume b (Real.sqrt 2 * b) :=
    (hcont_g.mono (fun s hs =>
      lt_of_lt_of_le (lt_min (lt_of_lt_of_le ha hab) (mul_pos hsq2_pos (lt_of_lt_of_le ha hab))) hs.1)).intervalIntegrable
  have h1 := intervalIntegral.integral_add_adjacent_intervals hint_a_2a hint_2a_b
  have h2 := intervalIntegral.integral_add_adjacent_intervals hint_2a_b hint_b_2b
  linarith

private lemma frullani_tail_tendsto_zero :
    Tendsto (fun b : ℝ => ∫ r in b..(Real.sqrt 2 * b), Real.exp (-r ^ 2) / r) atTop (nhds 0) := by
  have hsq2_gt1 : 1 < Real.sqrt 2 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have hcont_g : ContinuousOn (fun s : ℝ => Real.exp (-s ^ 2) / s) (Set.Ioi 0) :=
    (Continuous.continuousOn (by fun_prop)).div continuousOn_id (fun s hs => ne_of_gt hs)
  have hnonneg : ∀ b : ℝ, 1 ≤ b → 0 ≤ ∫ r in b..(Real.sqrt 2 * b), Real.exp (-r ^ 2) / r := by
    intro b hb
    have hle : b ≤ Real.sqrt 2 * b := by nlinarith
    apply intervalIntegral.integral_nonneg hle
    intro r hr
    have hr_pos : 0 < r := by linarith [hr.1]
    exact div_nonneg (le_of_lt (Real.exp_pos _)) (le_of_lt hr_pos)
  have hupper : ∀ b : ℝ, 1 ≤ b →
      ∫ r in b..(Real.sqrt 2 * b), Real.exp (-r ^ 2) / r ≤ (Real.sqrt 2 - 1) * Real.exp (-b ^ 2) := by
    intro b hb
    have hb_pos : 0 < b := by linarith
    have hle : b ≤ Real.sqrt 2 * b := by nlinarith
    have hint_g : IntervalIntegrable (fun s : ℝ => Real.exp (-s ^ 2) / s) volume b (Real.sqrt 2 * b) :=
      (hcont_g.mono (fun s hs => lt_of_lt_of_le (lt_min hb_pos (by nlinarith)) hs.1)).intervalIntegrable
    have hmono := intervalIntegral.integral_mono_on hle hint_g intervalIntegrable_const
      (fun r hr => show Real.exp (-r ^ 2) / r ≤ Real.exp (-b ^ 2) / b by
        have hr_pos : 0 < r := lt_of_lt_of_le hb_pos hr.1
        have hexp : Real.exp (-r ^ 2) ≤ Real.exp (-b ^ 2) :=
          Real.exp_le_exp.mpr (by nlinarith [hr.1])
        calc Real.exp (-r ^ 2) / r ≤ Real.exp (-b ^ 2) / r :=
              div_le_div_of_nonneg_right hexp (le_of_lt hr_pos)
          _ ≤ Real.exp (-b ^ 2) / b :=
              div_le_div_of_nonneg_left (le_of_lt (Real.exp_pos _)) hb_pos hr.1)
    rw [intervalIntegral.integral_const, smul_eq_mul] at hmono
    have hsimp : (Real.sqrt 2 * b - b) * (Real.exp (-b ^ 2) / b) =
        (Real.sqrt 2 - 1) * Real.exp (-b ^ 2) := by
      field_simp [ne_of_gt hb_pos]
    linarith
  have htop : Tendsto (fun b : ℝ => (Real.sqrt 2 - 1) * Real.exp (-b ^ 2)) atTop (nhds 0) := by
    have hsq : Tendsto (fun b : ℝ => -b ^ 2) atTop atBot :=
      tendsto_neg_atTop_atBot.comp (tendsto_pow_atTop (by norm_num : 2 ≠ 0))
    simpa using (Real.tendsto_exp_atBot.comp hsq).const_mul (Real.sqrt 2 - 1)
  refine squeeze_zero' (eventually_atTop.mpr ⟨1, hnonneg⟩) (eventually_atTop.mpr ⟨1, hupper⟩) htop

private lemma frullani_origin_tendsto_log :
    Tendsto (fun a : ℝ => ∫ r in a..(Real.sqrt 2 * a), Real.exp (-r ^ 2) / r)
      (nhdsWithin 0 (Set.Ioi 0)) (nhds ((1 / 2 : ℝ) * Real.log 2)) := by
  have hsq2_pos : 0 < Real.sqrt 2 := Real.sqrt_pos.mpr (by norm_num)
  have hsq2_gt1 : 1 < Real.sqrt 2 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have hsq2_sq : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have hcont_g : ContinuousOn (fun s : ℝ => Real.exp (-s ^ 2) / s) (Set.Ioi 0) :=
    (Continuous.continuousOn (by fun_prop)).div continuousOn_id (fun s hs => ne_of_gt hs)
  have hint_inv : ∀ a : ℝ, 0 < a →
      ∫ r in a..(Real.sqrt 2 * a), (1 : ℝ) / r = (1 / 2 : ℝ) * Real.log 2 := by
    intro a ha
    have hderiv : ∀ r ∈ Set.uIcc a (Real.sqrt 2 * a), HasDerivAt Real.log (1 / r) r := by
      intro r hr
      have hr_pos : 0 < r := lt_of_lt_of_le (lt_min ha (mul_pos hsq2_pos ha)) hr.1
      simpa [one_div] using hasDerivAt_log_pos hr_pos
    have hint1 : IntervalIntegrable (fun r : ℝ => (1 : ℝ) / r) volume a (Real.sqrt 2 * a) := by
      have hc : ContinuousOn (fun r : ℝ => (1 : ℝ) / r) (Set.Ioi 0) :=
        continuousOn_const.div continuousOn_id (fun s hs => ne_of_gt hs)
      exact (hc.mono (fun s hs => lt_of_lt_of_le (lt_min ha (mul_pos hsq2_pos ha)) hs.1)).intervalIntegrable
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hderiv hint1]
    rw [Real.log_mul (ne_of_gt hsq2_pos) (ne_of_gt ha), Real.log_sqrt (by norm_num)]
    ring
  have hlo_tend : Tendsto (fun a : ℝ => Real.exp (-2 * a ^ 2) * ((1 / 2 : ℝ) * Real.log 2))
      (nhdsWithin 0 (Set.Ioi 0)) (nhds ((1 / 2 : ℝ) * Real.log 2)) := by
    have hc : Continuous (fun a : ℝ => Real.exp (-2 * a ^ 2) * ((1 / 2 : ℝ) * Real.log 2)) := by
      fun_prop
    have := (hc.continuousAt (x := (0 : ℝ))).tendsto.mono_left (nhdsWithin_le_nhds (s := Set.Ioi 0))
    simpa using this
  have hhi_tend : Tendsto (fun _ : ℝ => (1 / 2 : ℝ) * Real.log 2)
      (nhdsWithin 0 (Set.Ioi 0)) (nhds ((1 / 2 : ℝ) * Real.log 2)) := tendsto_const_nhds
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hlo_tend hhi_tend ?_ ?_
  · filter_upwards [self_mem_nhdsWithin] with a ha
    have ha_pos : 0 < a := ha
    have hle : a ≤ Real.sqrt 2 * a := by nlinarith
    have hint_g : IntervalIntegrable (fun s : ℝ => Real.exp (-s ^ 2) / s) volume a (Real.sqrt 2 * a) :=
      (hcont_g.mono (fun s hs => lt_of_lt_of_le (lt_min ha_pos (mul_pos hsq2_pos ha_pos)) hs.1)).intervalIntegrable
    have hint_lo : IntervalIntegrable (fun r : ℝ => Real.exp (-2 * a ^ 2) * ((1 : ℝ) / r))
        volume a (Real.sqrt 2 * a) := by
      have hc : ContinuousOn (fun r : ℝ => Real.exp (-2 * a ^ 2) * ((1 : ℝ) / r)) (Set.Ioi 0) :=
        continuousOn_const.mul (continuousOn_const.div continuousOn_id (fun s hs => ne_of_gt hs))
      exact (hc.mono (fun s hs => lt_of_lt_of_le (lt_min ha_pos (mul_pos hsq2_pos ha_pos)) hs.1)).intervalIntegrable
    have hmono := intervalIntegral.integral_mono_on hle hint_lo hint_g
      (fun r hr => show Real.exp (-2 * a ^ 2) * (1 / r) ≤ Real.exp (-r ^ 2) / r by
        have hr_pos : 0 < r := lt_of_lt_of_le ha_pos hr.1
        have hr2_le : r ^ 2 ≤ 2 * a ^ 2 := by
          have : r ^ 2 ≤ (Real.sqrt 2 * a) ^ 2 := by nlinarith [hr.1, hr.2]
          calc r ^ 2 ≤ (Real.sqrt 2 * a) ^ 2 := this
            _ = Real.sqrt 2 ^ 2 * a ^ 2 := by ring
            _ = 2 * a ^ 2 := by rw [hsq2_sq]
        have hexp : Real.exp (-2 * a ^ 2) ≤ Real.exp (-r ^ 2) :=
          Real.exp_le_exp.mpr (by linarith)
        rw [mul_one_div]
        exact div_le_div_of_nonneg_right hexp (le_of_lt hr_pos))
    rw [intervalIntegral.integral_const_mul, hint_inv a ha_pos] at hmono
    exact hmono
  · filter_upwards [self_mem_nhdsWithin] with a ha
    have ha_pos : 0 < a := ha
    have hle : a ≤ Real.sqrt 2 * a := by nlinarith
    have hint_g : IntervalIntegrable (fun s : ℝ => Real.exp (-s ^ 2) / s) volume a (Real.sqrt 2 * a) :=
      (hcont_g.mono (fun s hs => lt_of_lt_of_le (lt_min ha_pos (mul_pos hsq2_pos ha_pos)) hs.1)).intervalIntegrable
    have hint1 : IntervalIntegrable (fun r : ℝ => (1 : ℝ) / r) volume a (Real.sqrt 2 * a) := by
      have hc : ContinuousOn (fun r : ℝ => (1 : ℝ) / r) (Set.Ioi 0) :=
        continuousOn_const.div continuousOn_id (fun s hs => ne_of_gt hs)
      exact (hc.mono (fun s hs => lt_of_lt_of_le (lt_min ha_pos (mul_pos hsq2_pos ha_pos)) hs.1)).intervalIntegrable
    have hmono := intervalIntegral.integral_mono_on hle hint_g hint1
      (fun r hr => show Real.exp (-r ^ 2) / r ≤ 1 / r by
        have hr_pos : 0 < r := lt_of_lt_of_le ha_pos hr.1
        have hexp : Real.exp (-r ^ 2) ≤ 1 := Real.exp_le_one_iff.mpr (by nlinarith)
        exact div_le_div_of_nonneg_right hexp (le_of_lt hr_pos))
    rw [hint_inv a ha_pos] at hmono
    exact hmono

private lemma gaussian_ring_integrand_pos {r : ℝ} (hr : 0 < r) :
    0 < gaussianRingIntegrand r := by
  unfold gaussianRingIntegrand
  have hv0_pos : 0 < gaussianSwirl r := by
    unfold gaussianSwirl
    have hexp : Real.exp (-r ^ 2) < 1 := Real.exp_lt_one_iff.mpr (by nlinarith)
    exact div_pos (by linarith) (by linarith)
  have hinner_pos : 0 < ∫ s in (0 : ℝ)..r, s * (r ^ 2 / 2 - s ^ 2) * gaussianCore s := by
    have hch := (chebyshev_core_positivity gaussianCore r hr
      (Continuous.continuousOn (by unfold gaussianCore; fun_prop))
      (by
        intro s₁ hs₁ s₂ hs₂ hle
        unfold gaussianCore
        exact Real.exp_le_exp.mpr (by nlinarith [hs₁.1, hs₂.1]))).2
    apply hch
    left
    unfold gaussianCore
    apply Real.exp_lt_exp.mpr
    have hsq2_pos : 0 < Real.sqrt 2 := Real.sqrt_pos.mpr (by norm_num)
    have hm_pos : 0 < r / Real.sqrt 2 := div_pos hr hsq2_pos
    nlinarith
  exact mul_pos (div_pos hv0_pos (pow_pos hr 4)) hinner_pos

private lemma gaussian_ring_interval_formula {a b : ℝ} (ha : 0 < a) (hab : a ≤ b) :
    ∫ r in a..b, gaussianRingIntegrand r =
      gaussPrimH (b ^ 2) / 16 - gaussPrimH (a ^ 2) / 16 +
      (1 / 4 : ℝ) * (∫ r in a..(Real.sqrt 2 * a), Real.exp (-r ^ 2) / r) -
      (1 / 4 : ℝ) * (∫ r in b..(Real.sqrt 2 * b), Real.exp (-r ^ 2) / r) := by
  have hcont_g : ContinuousOn gaussianRingIntegrand (Set.Ioi 0) := by
    have heq : Set.EqOn gaussianRingIntegrand
        (fun r : ℝ => ((1 - Real.exp (-r ^ 2)) / (2 * r) / r ^ 4) *
          ((r ^ 2 - 2 + (2 + r ^ 2) * Real.exp (-r ^ 2)) / 4)) (Set.Ioi 0) := by
      intro r hr
      unfold gaussianRingIntegrand gaussianSwirl
      rw [(gaussian_swirl_and_inner r hr).2]
    have hc : ContinuousOn
        (fun r : ℝ => ((1 - Real.exp (-r ^ 2)) / (2 * r) / r ^ 4) *
          ((r ^ 2 - 2 + (2 + r ^ 2) * Real.exp (-r ^ 2)) / 4)) (Set.Ioi 0) := by
      refine (((Continuous.continuousOn (by fun_prop)).div
        (Continuous.continuousOn (by fun_prop)) (fun r hr => by linarith [Set.mem_Ioi.mp hr])).div
        (Continuous.continuousOn (by fun_prop)) (fun r hr => pow_ne_zero 4 (ne_of_gt hr))).mul
        (Continuous.continuousOn (by fun_prop))
    exact hc.congr heq
  have hcont_f : ContinuousOn (fun r : ℝ => (1 / 4 : ℝ) * ((Real.exp (-r ^ 2) - Real.exp (-2 * r ^ 2)) / r))
      (Set.Ioi 0) := by
    refine continuousOn_const.mul ((Continuous.continuousOn (by fun_prop)).div continuousOn_id
      (fun r hr => ne_of_gt hr))
  have hsub_uIcc : Set.uIcc a b ⊆ Set.Ioi 0 := fun r hr =>
    lt_of_lt_of_le (lt_min ha (lt_of_lt_of_le ha hab)) hr.1
  have hint_g : IntervalIntegrable gaussianRingIntegrand volume a b :=
    (hcont_g.mono hsub_uIcc).intervalIntegrable
  have hint_f : IntervalIntegrable
      (fun r : ℝ => (1 / 4 : ℝ) * ((Real.exp (-r ^ 2) - Real.exp (-2 * r ^ 2)) / r)) volume a b :=
    (hcont_f.mono hsub_uIcc).intervalIntegrable
  have hftc : ∫ r in a..b, (gaussianRingIntegrand r -
      (1 / 4 : ℝ) * ((Real.exp (-r ^ 2) - Real.exp (-2 * r ^ 2)) / r)) =
      gaussPrimH (b ^ 2) / 16 - gaussPrimH (a ^ 2) / 16 := by
    refine intervalIntegral.integral_eq_sub_of_hasDerivAt (f := fun x : ℝ => gaussPrimH (x ^ 2) / 16)
      ?_ (hint_g.sub hint_f)
    intro r hr
    exact gaussPrimH_deriv_at_sq (hsub_uIcc hr)
  rw [intervalIntegral.integral_sub hint_g hint_f, intervalIntegral.integral_const_mul,
    frullani_gauss_interval ha hab] at hftc
  linarith

private lemma gaussian_integral_eq :
    ∫ r in Set.Ioi (0 : ℝ), gaussianRingIntegrand r = (2 * Real.log 2 - 1) / 16 := by
  have hunion : Set.Ioi (0 : ℝ) = Set.Ioc 0 1 ∪ Set.Ioi 1 :=
    (Set.Ioc_union_Ioi_eq_Ioi (by norm_num : (0 : ℝ) ≤ 1)).symm
  have hdisj : Disjoint (Set.Ioc (0 : ℝ) 1) (Set.Ioi 1) :=
    Set.disjoint_left.mpr fun _ h1 h2 => not_lt_of_ge h1.2 h2
  have hcont_g : ContinuousOn gaussianRingIntegrand (Set.Ioi 0) := by
    have heq : Set.EqOn gaussianRingIntegrand
        (fun r : ℝ => ((1 - Real.exp (-r ^ 2)) / (2 * r) / r ^ 4) *
          ((r ^ 2 - 2 + (2 + r ^ 2) * Real.exp (-r ^ 2)) / 4)) (Set.Ioi 0) := by
      intro r hr
      unfold gaussianRingIntegrand gaussianSwirl
      rw [(gaussian_swirl_and_inner r hr).2]
    have hc : ContinuousOn
        (fun r : ℝ => ((1 - Real.exp (-r ^ 2)) / (2 * r) / r ^ 4) *
          ((r ^ 2 - 2 + (2 + r ^ 2) * Real.exp (-r ^ 2)) / 4)) (Set.Ioi 0) := by
      refine (((Continuous.continuousOn (by fun_prop)).div
        (Continuous.continuousOn (by fun_prop)) (fun r hr => by linarith [Set.mem_Ioi.mp hr])).div
        (Continuous.continuousOn (by fun_prop)) (fun r hr => pow_ne_zero 4 (ne_of_gt hr))).mul
        (Continuous.continuousOn (by fun_prop))
    exact hc.congr heq
  set I1 : ℝ := ∫ r in (1 : ℝ)..(Real.sqrt 2 * 1), Real.exp (-r ^ 2) / r
  set L1 : ℝ := gaussPrimH (1 ^ 2) / 16 - 1 / 16 +
    (1 / 4 : ℝ) * ((1 / 2 : ℝ) * Real.log 2) - (1 / 4 : ℝ) * I1
  set L2 : ℝ := 0 - gaussPrimH (1 ^ 2) / 16 + (1 / 4 : ℝ) * I1 - 0
  -- Right tail: Set.Ioi 1
  have htend_right : Tendsto (fun b : ℝ => ∫ r in (1 : ℝ)..b, gaussianRingIntegrand r)
      atTop (nhds L2) := by
    have hform : ∀ᶠ b : ℝ in atTop, ∫ r in (1 : ℝ)..b, gaussianRingIntegrand r =
        gaussPrimH (b ^ 2) / 16 - gaussPrimH (1 ^ 2) / 16 +
        (1 / 4 : ℝ) * I1 - (1 / 4 : ℝ) * (∫ r in b..(Real.sqrt 2 * b), Real.exp (-r ^ 2) / r) := by
      filter_upwards [eventually_ge_atTop (1 : ℝ)] with b hb
      exact gaussian_ring_interval_formula (by norm_num) hb
    have hlim : Tendsto
        (fun b : ℝ => gaussPrimH (b ^ 2) / 16 - gaussPrimH (1 ^ 2) / 16 +
          (1 / 4 : ℝ) * I1 - (1 / 4 : ℝ) * (∫ r in b..(Real.sqrt 2 * b), Real.exp (-r ^ 2) / r))
        atTop (nhds L2) := by
      dsimp only [L2]
      have h1 : Tendsto (fun b : ℝ => gaussPrimH (b ^ 2) / 16 - gaussPrimH (1 ^ 2) / 16 + (1 / 4 : ℝ) * I1)
          atTop (nhds (0 - gaussPrimH (1 ^ 2) / 16 + (1 / 4 : ℝ) * I1)) :=
        (gaussPrimH_tendsto_zero_atTop.sub tendsto_const_nhds).add tendsto_const_nhds
      have h2 : Tendsto (fun b : ℝ => (1 / 4 : ℝ) * ∫ r in b..(Real.sqrt 2 * b), Real.exp (-r ^ 2) / r)
          atTop (nhds ((1 / 4 : ℝ) * 0)) :=
        frullani_tail_tendsto_zero.const_mul (1 / 4 : ℝ)
      simpa only [mul_zero] using h1.sub h2
    exact hlim.congr' (hform.mono fun _ h => h.symm)
  obtain ⟨hIoi1_int, hIoi1_val⟩ :=
    integrableOn_and_integral_Ioi_of_nonneg_tendsto
      (hcont_g.mono (fun r hr => lt_of_lt_of_le (by norm_num : (0 : ℝ) < 1) hr))
      (fun r hr => le_of_lt (gaussian_ring_integrand_pos (lt_trans (by norm_num) hr)))
      htend_right
  -- Left segment: Set.Ioc 0 1
  have htend_left : Tendsto (fun a : ℝ => ∫ r in a..(1 : ℝ), gaussianRingIntegrand r)
      (nhdsWithin 0 (Set.Ioi 0)) (nhds L1) := by
    have hform : ∀ᶠ a : ℝ in nhdsWithin 0 (Set.Ioi 0),
        ∫ r in a..(1 : ℝ), gaussianRingIntegrand r =
        gaussPrimH (1 ^ 2) / 16 - gaussPrimH (a ^ 2) / 16 +
        (1 / 4 : ℝ) * (∫ r in a..(Real.sqrt 2 * a), Real.exp (-r ^ 2) / r) - (1 / 4 : ℝ) * I1 := by
      filter_upwards [Ioo_mem_nhdsGT (by norm_num : (0 : ℝ) < 1)] with a ha
      exact gaussian_ring_interval_formula ha.1 (le_of_lt ha.2)
    have hlim : Tendsto
        (fun a : ℝ => gaussPrimH (1 ^ 2) / 16 - gaussPrimH (a ^ 2) / 16 +
          (1 / 4 : ℝ) * (∫ r in a..(Real.sqrt 2 * a), Real.exp (-r ^ 2) / r) - (1 / 4 : ℝ) * I1)
        (nhdsWithin 0 (Set.Ioi 0)) (nhds L1) := by
      dsimp only [L1]
      have h1 : Tendsto (fun a : ℝ => gaussPrimH (1 ^ 2) / 16 - gaussPrimH (a ^ 2) / 16 +
          (1 / 4 : ℝ) * ∫ r in a..(Real.sqrt 2 * a), Real.exp (-r ^ 2) / r)
          (nhdsWithin 0 (Set.Ioi 0))
          (nhds (gaussPrimH (1 ^ 2) / 16 - 1 / 16 + (1 / 4 : ℝ) * ((1 / 2 : ℝ) * Real.log 2))) :=
        (tendsto_const_nhds.sub gaussPrimH_tendsto_right_zero).add
          (frullani_origin_tendsto_log.const_mul (1 / 4 : ℝ))
      exact h1.sub tendsto_const_nhds
    exact hlim.congr' (hform.mono fun _ h => h.symm)
  obtain ⟨hIoc_int, hIoc_val⟩ :=
    integrableOn_and_integral_Ioc_zero_one_of_nonneg_tendsto
      (hcont_g.mono (fun _ hr => hr.1))
      (fun r hr => le_of_lt (gaussian_ring_integrand_pos hr.1))
      htend_left
  rw [hunion, MeasureTheory.setIntegral_union hdisj measurableSet_Ioi hIoc_int hIoi1_int,
    hIoc_val, hIoi1_val]
  dsimp only [L1, L2]
  ring

private lemma gaussian_ring_const_pos : 0 < (2 * Real.log 2 - 1) / 16 := by
  have hq : (3 / 4 : ℝ) ≤ Real.exp (-(1 / 4 : ℝ)) := by
    linarith [Real.add_one_le_exp (-(1 / 4 : ℝ))]
  have hprod : Real.exp (1 / 4 : ℝ) * Real.exp (-(1 / 4 : ℝ)) = 1 := by
    rw [← Real.exp_add, add_neg_cancel, Real.exp_zero]
  have h14 : Real.exp (1 / 4 : ℝ) ≤ 4 / 3 := by
    nlinarith [Real.exp_pos (1 / 4 : ℝ)]
  have h12 : Real.exp (1 / 2 : ℝ) < 2 := by
    have hmul : Real.exp (1 / 2 : ℝ) = Real.exp (1 / 4 : ℝ) * Real.exp (1 / 4 : ℝ) := by
      rw [← Real.exp_add]; norm_num
    rw [hmul]
    nlinarith [Real.exp_pos (1 / 4 : ℝ)]
  have hlog : (1 / 2 : ℝ) < Real.log 2 := by
    have := Real.log_lt_log (Real.exp_pos (1 / 2 : ℝ)) h12
    simpa [Real.log_exp] using this
  linarith

/-- **Theorem 51 (`thin_vortex_ring_curvature_hessian_pos`):**
Universal Thin Vortex-Ring Curvature-Hessian Positivity Theorem:
1. Universal Chebyshev Core Positivity Lemma: for any continuous radially non-increasing core
   `ω₀` on `[0, r]` (`r > 0`), `0 ≤ ∫₀ʳ s (r²/2 - s²) ω₀(s) ds`, with strict positivity whenever
   `ω₀(r/√2) < ω₀(0)` or `ω₀(r) < ω₀(r/√2)`;
2. Exact Rankine core swirl verification and curvature-Hessian integral `= 1 / 32`;
3. Exact Gaussian core swirl verification, pointwise integrand positivity, and exact
   curvature-Hessian integral `= (2 log 2 - 1) / 16 > 0`. -/
theorem thin_vortex_ring_curvature_hessian_pos :
    (∀ (ω0 : ℝ → ℝ) (r : ℝ), 0 < r →
      ContinuousOn ω0 (Set.Icc 0 r) →
      AntitoneOn ω0 (Set.Icc 0 r) →
      0 ≤ ∫ s in (0 : ℝ)..r, s * (r ^ 2 / 2 - s ^ 2) * ω0 s ∧
      ((ω0 (r / Real.sqrt 2) < ω0 0 ∨ ω0 r < ω0 (r / Real.sqrt 2)) →
        0 < ∫ s in (0 : ℝ)..r, s * (r ^ 2 / 2 - s ^ 2) * ω0 s)) ∧
    ((∀ r : ℝ, 0 < r → rankineSwirl r = (1 / r) * ∫ s in (0 : ℝ)..r, s * rankineCore s) ∧
      (∀ r ∈ Set.Ioc (0 : ℝ) 1, rankineRingIntegrand r = 0) ∧
      (∀ r ∈ Set.Ioi (1 : ℝ), rankineRingIntegrand r = (r ^ 2 - 1) / (8 * r ^ 5)) ∧
      ∫ r in Set.Ioi (0 : ℝ), rankineRingIntegrand r = 1 / 32) ∧
    ((∀ r : ℝ, 0 < r → gaussianSwirl r = (1 / r) * ∫ s in (0 : ℝ)..r, s * gaussianCore s) ∧
      (∀ r : ℝ, 0 < r → 0 < gaussianRingIntegrand r) ∧
      ∫ r in Set.Ioi (0 : ℝ), gaussianRingIntegrand r = (2 * Real.log 2 - 1) / 16 ∧
      0 < (2 * Real.log 2 - 1) / 16) := by
  refine ⟨fun ω0 r hr hc ha => chebyshev_core_positivity ω0 r hr hc ha,
    ⟨rankine_swirl_eq, rankine_integrand_eq.1, rankine_integrand_eq.2, rankine_integral_eq⟩,
    ⟨fun r hr => (gaussian_swirl_and_inner r hr).1,
      fun r hr => gaussian_ring_integrand_pos hr,
      gaussian_integral_eq, gaussian_ring_const_pos⟩⟩

-- ============================================================================
-- Section 5: Theorem 52 — Differential-Stretching Pinch Attractor & Phase Boundary
-- ============================================================================

private lemma nonpos_trapping_of_neg_at_zero {σ σ' : ℝ → ℝ} {t0 : ℝ}
    (hσ : ∀ t, HasDerivAt σ (σ' t) t)
    (hneg : ∀ t, σ t = 0 → σ' t < 0)
    (ht0 : σ t0 ≤ 0) :
    ∀ t : ℝ, t0 ≤ t → σ t ≤ 0 := by
  intro t ht
  by_contra hpos
  push Not at hpos
  set S : Set ℝ := {s ∈ Set.Icc t0 t | σ s ≤ 0}
  have hS_ne : S.Nonempty := ⟨t0, ⟨le_rfl, ht⟩, ht0⟩
  have hS_bdd : BddAbove S := ⟨t, fun _ hs => hs.1.2⟩
  set s_star : ℝ := sSup S
  have hs_ge : t0 ≤ s_star := le_csSup hS_bdd ⟨⟨le_rfl, ht⟩, ht0⟩
  have hs_le : s_star ≤ t := csSup_le hS_ne (fun _ hs => hs.1.2)
  have hσ_cont : Continuous σ := continuous_iff_continuousAt.mpr fun x => (hσ x).continuousAt
  have hS_closed : IsClosed S :=
    isClosed_Icc.inter (isClosed_le hσ_cont continuous_const)
  have hs_mem : s_star ∈ S := hS_closed.csSup_mem hS_ne hS_bdd
  have hs_lt : s_star < t := by
    rcases eq_or_lt_of_le hs_le with heq | hlt
    · exfalso; rw [heq] at hs_mem; linarith [hs_mem.2]
    · exact hlt
  have hgt_after : ∀ s, s_star < s → s ≤ t → 0 < σ s := by
    intro s hs1 hs2
    by_contra hle
    push Not at hle
    have : s ∈ S := ⟨⟨le_trans hs_ge (le_of_lt hs1), hs2⟩, hle⟩
    linarith [le_csSup hS_bdd this]
  have hs_zero : σ s_star = 0 := by
    have hge0 : 0 ≤ σ s_star := by
      have hseq : Tendsto (fun n : ℕ => σ (s_star + (t - s_star) / ((n : ℝ) + 1))) atTop
          (nhds (σ s_star)) := by
        have harg : Tendsto (fun n : ℕ => s_star + (t - s_star) / ((n : ℝ) + 1)) atTop
            (nhds s_star) := by
          have hz : Tendsto (fun n : ℕ => (t - s_star) * (1 / ((n : ℝ) + 1))) atTop
              (nhds ((t - s_star) * 0)) :=
            tendsto_const_nhds.mul tendsto_one_div_add_atTop_nhds_zero_nat
          simpa [div_eq_mul_inv] using tendsto_const_nhds.add hz
        exact (hσ s_star).continuousAt.tendsto.comp harg
      refine ge_of_tendsto hseq (Eventually.of_forall fun n => le_of_lt ?_)
      have hn : (1 : ℝ) ≤ (n : ℝ) + 1 := by linarith [Nat.cast_nonneg (α := ℝ) n]
      have hstep_pos : 0 < (t - s_star) / ((n : ℝ) + 1) := by positivity
      have hstep_le : (t - s_star) / ((n : ℝ) + 1) ≤ t - s_star :=
        div_le_self (by linarith) hn
      exact hgt_after _ (by linarith) (by linarith)
    linarith [hs_mem.2]
  have hderiv_nonneg : 0 ≤ σ' s_star := by
    have hslope : Tendsto (fun s : ℝ => (σ s - σ s_star) / (s - s_star))
        (nhdsWithin s_star (Set.Ioi s_star)) (nhds (σ' s_star)) := by
      have := (hσ s_star).tendsto_slope_zero_right
      have hcomp : Tendsto (fun s : ℝ => s - s_star)
          (nhdsWithin s_star (Set.Ioi s_star)) (nhdsWithin 0 (Set.Ioi 0)) := by
        refine tendsto_nhdsWithin_iff.mpr ⟨?_, ?_⟩
        · have hc : Continuous (fun s : ℝ => s - s_star) := by fun_prop
          have := (hc.continuousAt (x := s_star)).tendsto.mono_left
            (nhdsWithin_le_nhds (s := Set.Ioi s_star))
          simpa using this
        · filter_upwards [self_mem_nhdsWithin] with s hs
          exact sub_pos.mpr (Set.mem_Ioi.mp hs)
      have h2 := this.comp hcomp
      refine h2.congr' ?_
      filter_upwards [self_mem_nhdsWithin] with s hs
      simp [Function.comp, smul_eq_mul, div_eq_inv_mul]
    refine ge_of_tendsto hslope ?_
    filter_upwards [Ioo_mem_nhdsGT hs_lt] with s hs
    have hnum : 0 < σ s - σ s_star := by
      rw [hs_zero, sub_zero]
      exact hgt_after s hs.1 (le_of_lt hs.2)
    have hden : 0 < s - s_star := sub_pos.mpr hs.1
    exact le_of_lt (div_pos hnum hden)
  linarith [hneg s_star hs_zero]

private lemma biot_savart_lyapunov_cap
    {c_S g_min : ℝ} (hc : c_S ≤ 1) (hg : 0 < g_min)
    {ω σ σ' : ℝ → ℝ}
    (hω_pos : ∀ t, 0 < ω t)
    (hω_d : ∀ t, HasDerivAt ω (σ t * ω t) t)
    (hσ_d : ∀ t, HasDerivAt σ (σ' t) t)
    (hσ_neg_zero : ∀ t, σ t = 0 → σ' t < 0)
    (hσ_bound : ∀ t, 0 ≤ t → ω 0 ≤ ω t → σ' t ≤ c_S * (σ t) ^ 2 - (1 / 2 : ℝ) * g_min * (ω t) ^ 2) :
    ∀ t : ℝ, 0 ≤ t →
      (c_S < 1 →
        (ω t) ^ (2 - 2 * c_S) ≤
          (ω 0) ^ (2 - 2 * c_S) + ((2 - 2 * c_S) / g_min) * (ω 0) ^ (-2 * c_S) * (σ 0) ^ 2) ∧
      (c_S = 1 →
        ω t ≤ ω 0 * Real.exp ((σ 0) ^ 2 / (g_min * (ω 0) ^ 2))) := by
  -- Helper: on any [0, T] where σ ≥ 0, ω is nondecreasing and the Lyapunov function is nonincreasing
  have hcap_nonneg_interval : ∀ T : ℝ, 0 ≤ T → (∀ s ∈ Set.Icc 0 T, 0 ≤ σ s) →
      (c_S < 1 →
        (ω T) ^ (2 - 2 * c_S) ≤
          (ω 0) ^ (2 - 2 * c_S) + ((2 - 2 * c_S) / g_min) * (ω 0) ^ (-2 * c_S) * (σ 0) ^ 2) ∧
      (c_S = 1 →
        ω T ≤ ω 0 * Real.exp ((σ 0) ^ 2 / (g_min * (ω 0) ^ 2))) := by
    intro T hT hσ_nn
    have hω_ge0 : ∀ s ∈ Set.Icc 0 T, ω 0 ≤ ω s := fun s hs =>
      hasDerivAt_le_of_nonneg (f := ω) (f' := fun u => σ u * ω u) hs.1
        (fun u _ => hω_d u)
        (fun u hu => mul_nonneg (hσ_nn u ⟨hu.1, le_trans hu.2 hs.2⟩) (le_of_lt (hω_pos u)))
    have hE_deriv : ∀ s : ℝ,
        HasDerivAt (fun u => (ω u) ^ (-2 * c_S) * (σ u) ^ 2)
          (2 * (ω s) ^ (-2 * c_S) * σ s * (σ' s - c_S * (σ s) ^ 2)) s := by
      intro s
      have hω_ne : ω s ≠ 0 := ne_of_gt (hω_pos s)
      have hp : HasDerivAt (fun u => (ω u) ^ (-2 * c_S))
          ((-2 * c_S) * (ω s) ^ (-2 * c_S - 1) * (σ s * ω s)) s :=
        (hasDerivAt_rpow_const_pos (p := -2 * c_S) (hω_pos s)).comp s (hω_d s)
      have hpow_simp : (ω s) ^ (-2 * c_S - 1) * ω s = (ω s) ^ (-2 * c_S) := by
        rw [← Real.rpow_add_one hω_ne]; ring_nf
      have hp' : HasDerivAt (fun u => (ω u) ^ (-2 * c_S))
          ((-2 * c_S) * (ω s) ^ (-2 * c_S) * σ s) s := by
        convert hp using 1
        calc (-2 * c_S) * (ω s) ^ (-2 * c_S) * σ s
            = (-2 * c_S) * ((ω s) ^ (-2 * c_S - 1) * ω s) * σ s := by rw [hpow_simp]
          _ = (-2 * c_S) * (ω s) ^ (-2 * c_S - 1) * (σ s * ω s) := by ring
      have hσ2 : HasDerivAt (fun u => (σ u) ^ 2) (2 * σ s * σ' s) s := by
        convert (hσ_d s).pow 2 using 1; ring
      convert hp'.mul hσ2 using 1
      ring
    constructor
    · intro hlt
      set α : ℝ := 2 - 2 * c_S
      have hα_pos : 0 < α := by linarith
      set L1 : ℝ → ℝ := fun u => (ω u) ^ (-2 * c_S) * (σ u) ^ 2 + (g_min / α) * (ω u) ^ α
      have hL1_d : ∀ s : ℝ, HasDerivAt L1
          (2 * (ω s) ^ (-2 * c_S) * σ s *
            (σ' s - c_S * (σ s) ^ 2 + (1 / 2 : ℝ) * g_min * (ω s) ^ 2)) s := by
        intro s
        have hω_ne : ω s ≠ 0 := ne_of_gt (hω_pos s)
        have h2 : HasDerivAt (fun u => (g_min / α) * (ω u) ^ α)
            ((g_min / α) * (α * (ω s) ^ (α - 1) * (σ s * ω s))) s :=
          ((hasDerivAt_rpow_const_pos (p := α) (hω_pos s)).comp s (hω_d s)).const_mul (g_min / α)
        have hpow1 : (ω s) ^ (α - 1) * ω s = (ω s) ^ α := by
          rw [← Real.rpow_add_one hω_ne]; ring_nf
        have hpow2 : (ω s) ^ (-2 * c_S) * (ω s) ^ 2 = (ω s) ^ α := by
          rw [← Real.rpow_natCast (ω s) 2, ← Real.rpow_add (hω_pos s)]
          congr 1; dsimp only [α]; ring
        convert (hE_deriv s).add h2 using 1
        have hα_ne : α ≠ 0 := ne_of_gt hα_pos
        calc 2 * (ω s) ^ (-2 * c_S) * σ s *
              (σ' s - c_S * (σ s) ^ 2 + (1 / 2 : ℝ) * g_min * (ω s) ^ 2)
            = 2 * (ω s) ^ (-2 * c_S) * σ s * (σ' s - c_S * (σ s) ^ 2) +
              g_min * ((ω s) ^ (-2 * c_S) * (ω s) ^ 2) * σ s := by ring
          _ = 2 * (ω s) ^ (-2 * c_S) * σ s * (σ' s - c_S * (σ s) ^ 2) +
              g_min * (ω s) ^ α * σ s := by rw [hpow2]
          _ = 2 * (ω s) ^ (-2 * c_S) * σ s * (σ' s - c_S * (σ s) ^ 2) +
              g_min * ((ω s) ^ (α - 1) * ω s) * σ s := by rw [hpow1]
          _ = 2 * (ω s) ^ (-2 * c_S) * σ s * (σ' s - c_S * (σ s) ^ 2) +
              g_min / α * (α * (ω s) ^ (α - 1) * (σ s * ω s)) := by
            field_simp [hα_ne]
      have hle : L1 T ≤ L1 0 :=
        hasDerivAt_le_of_nonpos hT (fun s _ => hL1_d s) (fun s hs => by
          have hfac : 0 ≤ 2 * (ω s) ^ (-2 * c_S) * σ s := by
            have h1 : 0 < (ω s) ^ (-2 * c_S) := Real.rpow_pos_of_pos (hω_pos s) _
            have h2 : 0 ≤ σ s := hσ_nn s hs
            positivity
          have hbr : σ' s - c_S * (σ s) ^ 2 + (1 / 2 : ℝ) * g_min * (ω s) ^ 2 ≤ 0 := by
            linarith [hσ_bound s hs.1 (hω_ge0 s hs)]
          exact mul_nonpos_of_nonneg_of_nonpos hfac hbr)
      have hE_nn : 0 ≤ (ω T) ^ (-2 * c_S) * (σ T) ^ 2 :=
        mul_nonneg (le_of_lt (Real.rpow_pos_of_pos (hω_pos T) _)) (sq_nonneg _)
      have hbound : (g_min / α) * (ω T) ^ α ≤
          (ω 0) ^ (-2 * c_S) * (σ 0) ^ 2 + (g_min / α) * (ω 0) ^ α := by
        dsimp only [L1] at hle
        linarith
      have hmul := mul_le_mul_of_nonneg_left hbound (le_of_lt (div_pos hα_pos hg))
      have h1 : (α / g_min) * ((g_min / α) * (ω T) ^ α) = (ω T) ^ α := by
        field_simp [ne_of_gt hg, ne_of_gt hα_pos]
      have h2 : (α / g_min) * ((ω 0) ^ (-2 * c_S) * (σ 0) ^ 2 + (g_min / α) * (ω 0) ^ α) =
          (ω 0) ^ α + (α / g_min) * (ω 0) ^ (-2 * c_S) * (σ 0) ^ 2 := by
        field_simp [ne_of_gt hg, ne_of_gt hα_pos]; ring
      rw [h1, h2] at hmul
      exact hmul
    · intro hEq
      subst hEq
      set L2 : ℝ → ℝ := fun u => (ω u) ^ (-2 * (1 : ℝ)) * (σ u) ^ 2 + g_min * Real.log (ω u)
      have hL2_d : ∀ s : ℝ, HasDerivAt L2
          (2 * (ω s) ^ (-2 * (1 : ℝ)) * σ s *
            (σ' s - 1 * (σ s) ^ 2 + (1 / 2 : ℝ) * g_min * (ω s) ^ 2)) s := by
        intro s
        have hω_ne : ω s ≠ 0 := ne_of_gt (hω_pos s)
        have hlog : HasDerivAt (fun u => g_min * Real.log (ω u))
            (g_min * ((σ s * ω s) / ω s)) s := by
          have hl : HasDerivAt (fun u => Real.log (ω u)) ((ω s)⁻¹ * (σ s * ω s)) s :=
            (hasDerivAt_log_pos (hω_pos s)).comp s (hω_d s)
          simpa [div_eq_inv_mul] using hl.const_mul g_min
        have hpow : (ω s) ^ (-2 * (1 : ℝ)) * (ω s) ^ 2 = 1 := by
          rw [← Real.rpow_natCast (ω s) 2, ← Real.rpow_add (hω_pos s)]
          norm_num
        convert (hE_deriv s).add hlog using 1
        calc 2 * (ω s) ^ (-2 * (1 : ℝ)) * σ s *
              (σ' s - 1 * (σ s) ^ 2 + (1 / 2 : ℝ) * g_min * (ω s) ^ 2)
            = 2 * (ω s) ^ (-2 * (1 : ℝ)) * σ s * (σ' s - 1 * (σ s) ^ 2) +
              g_min * ((ω s) ^ (-2 * (1 : ℝ)) * (ω s) ^ 2) * σ s := by ring
          _ = 2 * (ω s) ^ (-2 * (1 : ℝ)) * σ s * (σ' s - 1 * (σ s) ^ 2) + g_min * 1 * σ s := by
            rw [hpow]
          _ = 2 * (ω s) ^ (-2 * (1 : ℝ)) * σ s * (σ' s - 1 * (σ s) ^ 2) +
              g_min * (σ s * ω s / ω s) := by
            field_simp [hω_ne]
      have hle : L2 T ≤ L2 0 :=
        hasDerivAt_le_of_nonpos hT (fun s _ => hL2_d s) (fun s hs => by
          have hfac : 0 ≤ 2 * (ω s) ^ (-2 * (1 : ℝ)) * σ s := by
            have h1 : 0 < (ω s) ^ (-2 * (1 : ℝ)) := Real.rpow_pos_of_pos (hω_pos s) _
            have h2 : 0 ≤ σ s := hσ_nn s hs
            positivity
          have hbr : σ' s - 1 * (σ s) ^ 2 + (1 / 2 : ℝ) * g_min * (ω s) ^ 2 ≤ 0 := by
            linarith [hσ_bound s hs.1 (hω_ge0 s hs)]
          exact mul_nonpos_of_nonneg_of_nonpos hfac hbr)
      have hE_nn : 0 ≤ (ω T) ^ (-2 * (1 : ℝ)) * (σ T) ^ 2 :=
        mul_nonneg (le_of_lt (Real.rpow_pos_of_pos (hω_pos T) _)) (sq_nonneg _)
      have hlog_le : g_min * Real.log (ω T) ≤
          (ω 0) ^ (-2 * (1 : ℝ)) * (σ 0) ^ 2 + g_min * Real.log (ω 0) := by
        dsimp only [L2] at hle
        linarith
      have hpow0 : (ω 0) ^ (-2 * (1 : ℝ)) = ((ω 0) ^ 2)⁻¹ := by
        have : -2 * (1 : ℝ) = -((2 : ℕ) : ℝ) := by norm_num
        rw [this, Real.rpow_neg (le_of_lt (hω_pos 0)), Real.rpow_natCast]
      rw [hpow0] at hlog_le
      have hdiv : Real.log (ω T) ≤ Real.log (ω 0) + (σ 0) ^ 2 / (g_min * (ω 0) ^ 2) := by
        have h1 : g_min * Real.log (ω T) ≤
            g_min * (Real.log (ω 0) + (σ 0) ^ 2 / (g_min * (ω 0) ^ 2)) := by
          have hrewrite : g_min * (Real.log (ω 0) + (σ 0) ^ 2 / (g_min * (ω 0) ^ 2)) =
              ((ω 0) ^ 2)⁻¹ * (σ 0) ^ 2 + g_min * Real.log (ω 0) := by
            field_simp [ne_of_gt hg, ne_of_gt (hω_pos 0)]
            ring
          linarith
        exact le_of_mul_le_mul_left h1 hg
      have hexp := Real.exp_le_exp.mpr hdiv
      rw [Real.exp_log (hω_pos T), Real.exp_add, Real.exp_log (hω_pos 0)] at hexp
      exact hexp
  -- Helper: if ω t ≤ ω T, the cap transfers from T to t
  have htransfer : ∀ t T : ℝ, ω t ≤ ω T →
      ((c_S < 1 →
        (ω T) ^ (2 - 2 * c_S) ≤
          (ω 0) ^ (2 - 2 * c_S) + ((2 - 2 * c_S) / g_min) * (ω 0) ^ (-2 * c_S) * (σ 0) ^ 2) ∧
       (c_S = 1 → ω T ≤ ω 0 * Real.exp ((σ 0) ^ 2 / (g_min * (ω 0) ^ 2)))) →
      ((c_S < 1 →
        (ω t) ^ (2 - 2 * c_S) ≤
          (ω 0) ^ (2 - 2 * c_S) + ((2 - 2 * c_S) / g_min) * (ω 0) ^ (-2 * c_S) * (σ 0) ^ 2) ∧
       (c_S = 1 → ω t ≤ ω 0 * Real.exp ((σ 0) ^ 2 / (g_min * (ω 0) ^ 2)))) := by
    intro t T hle hcap
    refine ⟨fun hlt => le_trans (Real.rpow_le_rpow (le_of_lt (hω_pos t)) hle (by linarith)) (hcap.1 hlt),
      fun heq => le_trans hle (hcap.2 heq)⟩
  intro t ht
  by_cases hσ0 : σ 0 ≤ 0
  · have hσ_all : ∀ s : ℝ, 0 ≤ s → σ s ≤ 0 := nonpos_trapping_of_neg_at_zero hσ_d hσ_neg_zero hσ0
    have hle0 : ω t ≤ ω 0 :=
      hasDerivAt_le_of_nonpos ht (fun s _ => hω_d s)
        (fun s hs => mul_nonpos_of_nonpos_of_nonneg (hσ_all s hs.1) (le_of_lt (hω_pos s)))
    have hcap0 :
        (c_S < 1 →
          (ω 0) ^ (2 - 2 * c_S) ≤
            (ω 0) ^ (2 - 2 * c_S) + ((2 - 2 * c_S) / g_min) * (ω 0) ^ (-2 * c_S) * (σ 0) ^ 2) ∧
        (c_S = 1 → ω 0 ≤ ω 0 * Real.exp ((σ 0) ^ 2 / (g_min * (ω 0) ^ 2))) := by
      constructor
      · intro hlt
        have : 0 ≤ ((2 - 2 * c_S) / g_min) * (ω 0) ^ (-2 * c_S) * (σ 0) ^ 2 := by
          have h1 : 0 < 2 - 2 * c_S := by linarith
          have h2 : 0 < (ω 0) ^ (-2 * c_S) := Real.rpow_pos_of_pos (hω_pos 0) _
          positivity
        linarith
      · intro _
        have h1 : 1 ≤ Real.exp ((σ 0) ^ 2 / (g_min * (ω 0) ^ 2)) :=
          Real.one_le_exp (div_nonneg (sq_nonneg _) (by positivity))
        nlinarith [hω_pos 0]
    exact htransfer t 0 hle0 hcap0
  · push Not at hσ0
    by_cases hall : ∀ s ∈ Set.Icc 0 t, 0 ≤ σ s
    · exact hcap_nonneg_interval t ht hall
    · push Not at hall
      obtain ⟨s1, hs1_mem, hs1_neg⟩ := hall
      set Z : Set ℝ := {s ∈ Set.Icc 0 t | σ s ≤ 0}
      have hZ_ne : Z.Nonempty := ⟨s1, hs1_mem, le_of_lt hs1_neg⟩
      have hZ_bdd : BddBelow Z := ⟨0, fun _ hs => hs.1.1⟩
      set t_star : ℝ := sInf Z
      have ht_star_ge : 0 ≤ t_star := le_csInf hZ_ne (fun _ hs => hs.1.1)
      have ht_star_le : t_star ≤ t := le_trans (csInf_le hZ_bdd ⟨hs1_mem, le_of_lt hs1_neg⟩) hs1_mem.2
      have hσ_cont : Continuous σ := continuous_iff_continuousAt.mpr fun x => (hσ_d x).continuousAt
      have hZ_closed : IsClosed Z :=
        isClosed_Icc.inter (isClosed_le hσ_cont continuous_const)
      have ht_star_mem : t_star ∈ Z := hZ_closed.csInf_mem hZ_ne hZ_bdd
      have hnn_before : ∀ s ∈ Set.Icc 0 t_star, 0 ≤ σ s := by
        intro s hs
        by_contra hlt
        push Not at hlt
        have hmem : s ∈ Z := ⟨⟨hs.1, le_trans hs.2 ht_star_le⟩, le_of_lt hlt⟩
        have hge : t_star ≤ s := csInf_le hZ_bdd hmem
        have hEq : s = t_star := le_antisymm hs.2 hge
        subst hEq
        -- Since σ 0 > 0 and σ t_star < 0, IVT contradicts minimality of t_star!
        have h0_lt : 0 < t_star := by
          rcases eq_or_lt_of_le ht_star_ge with h0 | hpos
          · rw [← h0] at hlt; linarith
          · exact hpos
        have hivt := intermediate_value_Icc' (le_of_lt h0_lt) hσ_cont.continuousOn
        have h0_mem : (0 : ℝ) ∈ Set.Icc (σ t_star) (σ 0) := ⟨le_of_lt hlt, le_of_lt hσ0⟩
        obtain ⟨u, hu_mem, hu_zero⟩ := hivt h0_mem
        have hu_lt : u < t_star := by
          rcases eq_or_lt_of_le hu_mem.2 with rfl | hlt'
          · linarith
          · exact hlt'
        have hu_Z : u ∈ Z := ⟨⟨hu_mem.1, le_trans hu_mem.2 ht_star_le⟩, le_of_eq hu_zero⟩
        linarith [csInf_le hZ_bdd hu_Z]
      have hσ_after : ∀ s : ℝ, t_star ≤ s → σ s ≤ 0 :=
        nonpos_trapping_of_neg_at_zero hσ_d hσ_neg_zero ht_star_mem.2
      have hle_star : ω t ≤ ω t_star :=
        hasDerivAt_le_of_nonpos ht_star_le (fun s _ => hω_d s)
          (fun s hs => mul_nonpos_of_nonpos_of_nonneg (hσ_after s hs.1) (le_of_lt (hω_pos s)))
      exact htransfer t t_star hle_star (hcap_nonneg_interval t_star ht_star_ge hnn_before)

/-- **Theorem 52 (`differential_stretching_pinch_attractor_and_phase_boundary`):**
Centerline differential-stretching pinch attractor and sharp co-moving phase boundary:
1. **Biot–Savart core-scale strain (`L_σ = μ δ₀`):**
   - Exact algebraic invariant `HasDerivAt (fun t => (ω t)³ ((ε t)² - 1/(3 μ²))) 0 t`, hence
     `(ε t)² = 1/(3 μ²) + ((ε 0)² - 1/(3 μ²)) (ω 0 / ω t)³` and the convex lower bound
     `min ((ε 0)²) (1/(3 μ²)) ≤ (ε t)²` whenever `ω 0 ≤ ω t`;
   - Unconditional finite global vorticity cap for ALL `c_S ≤ 1` (algebraic cap for `c_S < 1`,
     exponential cap for `c_S = 1`) whenever `σ' t ≤ c_S (σ t)² - (1/2) G(ε t) (ω t)²` with
     `G > 0` and `G(e) ≥ g_min > 0` for `e² ≥ min((ε 0)², 1/(3 μ²))`.
2. **Co-moving localized strain (`L_σ = λ L_ω`):**
   - Exact power-law conservation `HasDerivAt (fun t => ε t * (ω t)^(3/2 - 1/(2 λ²))) 0 t`,
     giving `ε t = ε 0 * (ω t / ω 0)^(1/(2 λ²) - 3/2)`;
   - Exact sharp phase-boundary equivalence for `λ > 0`, `c_S > -1/2`:
     `1/λ² - 2 - 2 c_S ≥ -1 ↔ 1/λ² ≥ 1 + 2 c_S ↔ λ ≤ 1 / √(1 + 2 c_S)`,
     with genuine improper integral divergence `∫_{ω₀}^W w^(1/λ² - 2 - 2 c_S) dw → +∞` for
     `λ ≤ 1/√(1 + 2 c_S)` vs. finite limit `ω₀^(1/λ² - 1 - 2 c_S) / (1 + 2 c_S - 1/λ²)` for
     `λ > 1/√(1 + 2 c_S)`, and exact milestones `λ_crit(0) = 1`, `λ_crit(1/2) = 1 / √2`. -/
theorem differential_stretching_pinch_attractor_and_phase_boundary :
    (∀ (μ : ℝ) (ω σ ε : ℝ → ℝ),
      0 < μ → (∀ t, 0 < ω t) → (∀ t, 0 < ε t) →
      (∀ t, HasDerivAt ω (σ t * ω t) t) →
      (∀ t, HasDerivAt ε (ε t * σ t * (1 / (2 * μ ^ 2 * (ε t) ^ 2) - 3 / 2)) t) →
      (∀ t, HasDerivAt (fun s => (ω s) ^ 3 * ((ε s) ^ 2 - 1 / (3 * μ ^ 2))) 0 t) ∧
      (∀ t, (ε t) ^ 2 = 1 / (3 * μ ^ 2) + ((ε 0) ^ 2 - 1 / (3 * μ ^ 2)) * (ω 0 / ω t) ^ 3) ∧
      (∀ t, ω 0 ≤ ω t → min ((ε 0) ^ 2) (1 / (3 * μ ^ 2)) ≤ (ε t) ^ 2) ∧
      (∀ (c_S g_min : ℝ) (G σ' : ℝ → ℝ),
        c_S ≤ 1 → 0 < g_min →
        (∀ e, 0 < e → 0 < G e) →
        (∀ e, 0 < e → min ((ε 0) ^ 2) (1 / (3 * μ ^ 2)) ≤ e ^ 2 → g_min ≤ G e) →
        (∀ t, HasDerivAt σ (σ' t) t) →
        (∀ t, σ' t ≤ c_S * (σ t) ^ 2 - (1 / 2 : ℝ) * G (ε t) * (ω t) ^ 2) →
        ∀ t, 0 ≤ t →
          (c_S < 1 →
            (ω t) ^ (2 - 2 * c_S) ≤
              (ω 0) ^ (2 - 2 * c_S) + ((2 - 2 * c_S) / g_min) * (ω 0) ^ (-2 * c_S) * (σ 0) ^ 2) ∧
          (c_S = 1 →
            ω t ≤ ω 0 * Real.exp ((σ 0) ^ 2 / (g_min * (ω 0) ^ 2))))) ∧
    (∀ (lam : ℝ) (ω σ ε : ℝ → ℝ),
      0 < lam → (∀ t, 0 < ω t) → (∀ t, 0 < ε t) →
      (∀ t, HasDerivAt ω (σ t * ω t) t) →
      (∀ t, HasDerivAt ε (ε t * σ t * (1 / (2 * lam ^ 2) - 3 / 2)) t) →
      (∀ t, HasDerivAt (fun s => ε s * (ω s) ^ (3 / 2 - 1 / (2 * lam ^ 2))) 0 t) ∧
      (∀ t, ε t = ε 0 * (ω t / ω 0) ^ (1 / (2 * lam ^ 2) - 3 / 2))) ∧
    (∀ (lam c_S ω0 : ℝ), 0 < lam → -(1 / 2 : ℝ) < c_S → 0 < ω0 →
      let r : ℝ := 1 / lam ^ 2 - 2 - 2 * c_S
      let lam_crit : ℝ := 1 / Real.sqrt (1 + 2 * c_S)
      ((-1 : ℝ) ≤ r ↔ 1 + 2 * c_S ≤ 1 / lam ^ 2) ∧
      (1 + 2 * c_S ≤ 1 / lam ^ 2 ↔ lam ≤ lam_crit) ∧
      (lam ≤ lam_crit → Tendsto (fun W : ℝ => ∫ w in ω0..W, w ^ r) atTop atTop) ∧
      (lam_crit < lam →
        Tendsto (fun W : ℝ => ∫ w in ω0..W, w ^ r) atTop
          (nhds (ω0 ^ (r + 1) / (-(r + 1)))))) ∧
    (1 / Real.sqrt (1 + 2 * (0 : ℝ)) = 1 ∧
      1 / Real.sqrt (1 + 2 * (1 / 2 : ℝ)) = 1 / Real.sqrt 2) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro μ ω σ ε hμ hω_pos hε_pos hω_d hε_d
    have hinv_d : ∀ t : ℝ, HasDerivAt (fun s => (ω s) ^ 3 * ((ε s) ^ 2 - 1 / (3 * μ ^ 2))) 0 t := by
      intro t
      have h1 : HasDerivAt (fun s => (ω s) ^ 3) (3 * (ω t) ^ 2 * (σ t * ω t)) t := by
        convert (hω_d t).pow 3 using 1
      have h2 : HasDerivAt (fun s => (ε s) ^ 2 - 1 / (3 * μ ^ 2))
          (2 * ε t * (ε t * σ t * (1 / (2 * μ ^ 2 * (ε t) ^ 2) - 3 / 2))) t := by
        convert ((hε_d t).pow 2).sub_const (1 / (3 * μ ^ 2)) using 1
        ring
      convert h1.mul h2 using 1
      have hμ_ne : μ ≠ 0 := ne_of_gt hμ
      have hε_ne : ε t ≠ 0 := ne_of_gt (hε_pos t)
      field_simp [hμ_ne, hε_ne]
      ring
    have hinv_const : ∀ t : ℝ,
        (ω t) ^ 3 * ((ε t) ^ 2 - 1 / (3 * μ ^ 2)) = (ω 0) ^ 3 * ((ε 0) ^ 2 - 1 / (3 * μ ^ 2)) := by
      intro t
      have hzero : ∀ s : ℝ, deriv (fun u => (ω u) ^ 3 * ((ε u) ^ 2 - 1 / (3 * μ ^ 2))) s = 0 :=
        fun s => (hinv_d s).deriv
      exact is_const_of_deriv_eq_zero (fun s => (hinv_d s).differentiableAt) hzero t 0
    have hε_sq : ∀ t : ℝ,
        (ε t) ^ 2 = 1 / (3 * μ ^ 2) + ((ε 0) ^ 2 - 1 / (3 * μ ^ 2)) * (ω 0 / ω t) ^ 3 := by
      intro t
      have h := hinv_const t
      have hω3_ne : (ω t) ^ 3 ≠ 0 := pow_ne_zero 3 (ne_of_gt (hω_pos t))
      have hdiv : (ε t) ^ 2 - 1 / (3 * μ ^ 2) =
          ((ε 0) ^ 2 - 1 / (3 * μ ^ 2)) * (ω 0 / ω t) ^ 3 := by
        rw [div_pow, ← mul_div_assoc, eq_div_iff hω3_ne]
        linarith
      linarith
    have hε_min : ∀ t : ℝ, ω 0 ≤ ω t → min ((ε 0) ^ 2) (1 / (3 * μ ^ 2)) ≤ (ε t) ^ 2 := by
      intro t hle
      rw [hε_sq t]
      have hratio_pos : 0 < ω 0 / ω t := div_pos (hω_pos 0) (hω_pos t)
      have hratio_le : ω 0 / ω t ≤ 1 := (div_le_one (hω_pos t)).mpr hle
      have hθ0 : 0 ≤ (ω 0 / ω t) ^ 3 := by positivity
      have hθ1 : (ω 0 / ω t) ^ 3 ≤ 1 := by
        calc (ω 0 / ω t) ^ 3 ≤ 1 ^ 3 := pow_le_pow_left₀ (le_of_lt hratio_pos) hratio_le 3
          _ = 1 := by norm_num
      have hrew : 1 / (3 * μ ^ 2) + ((ε 0) ^ 2 - 1 / (3 * μ ^ 2)) * (ω 0 / ω t) ^ 3 =
          (1 - (ω 0 / ω t) ^ 3) * (1 / (3 * μ ^ 2)) + (ω 0 / ω t) ^ 3 * (ε 0) ^ 2 := by ring
      rw [hrew]
      have hm1 : min ((ε 0) ^ 2) (1 / (3 * μ ^ 2)) ≤ 1 / (3 * μ ^ 2) := min_le_right _ _
      have hm2 : min ((ε 0) ^ 2) (1 / (3 * μ ^ 2)) ≤ (ε 0) ^ 2 := min_le_left _ _
      nlinarith
    refine ⟨hinv_d, hε_sq, hε_min, ?_⟩
    intro c_S g_min G σ' hc hg hG_pos hG_lb hσ_d hσ_ineq
    refine biot_savart_lyapunov_cap hc hg hω_pos hω_d hσ_d ?_ ?_
    · intro t ht0
      have h1 := hσ_ineq t
      rw [ht0] at h1
      have h2 : 0 < (1 / 2 : ℝ) * G (ε t) * (ω t) ^ 2 :=
        mul_pos (mul_pos (by norm_num) (hG_pos (ε t) (hε_pos t))) (sq_pos_of_pos (hω_pos t))
      linarith
    · intro t _ hω_ge
      have hG_ge : g_min ≤ G (ε t) := hG_lb (ε t) (hε_pos t) (hε_min t hω_ge)
      have h1 := hσ_ineq t
      have h2 : (1 / 2 : ℝ) * g_min * (ω t) ^ 2 ≤ (1 / 2 : ℝ) * G (ε t) * (ω t) ^ 2 := by
        nlinarith [sq_nonneg (ω t)]
      linarith
  · intro lam ω σ ε hlam hω_pos hε_pos hω_d hε_d
    set p : ℝ := 3 / 2 - 1 / (2 * lam ^ 2)
    have hJ_d : ∀ t : ℝ, HasDerivAt (fun s => ε s * (ω s) ^ p) 0 t := by
      intro t
      have hω_ne : ω t ≠ 0 := ne_of_gt (hω_pos t)
      have hp_d : HasDerivAt (fun s => (ω s) ^ p) (p * (ω t) ^ (p - 1) * (σ t * ω t)) t :=
        (hasDerivAt_rpow_const_pos (p := p) (hω_pos t)).comp t (hω_d t)
      have hpow_simp : (ω t) ^ (p - 1) * ω t = (ω t) ^ p := by
        rw [← Real.rpow_add_one hω_ne]; ring_nf
      convert (hε_d t).mul hp_d using 1
      calc (0 : ℝ) = ε t * σ t * (1 / (2 * lam ^ 2) - 3 / 2) * (ω t) ^ p +
            ε t * (p * (ω t) ^ p * σ t) := by dsimp only [p]; ring
        _ = ε t * σ t * (1 / (2 * lam ^ 2) - 3 / 2) * (ω t) ^ p +
            ε t * (p * ((ω t) ^ (p - 1) * ω t) * σ t) := by rw [hpow_simp]
        _ = ε t * σ t * (1 / (2 * lam ^ 2) - 3 / 2) * (ω t) ^ p +
            ε t * (p * (ω t) ^ (p - 1) * (σ t * ω t)) := by ring
    have hJ_const : ∀ t : ℝ, ε t * (ω t) ^ p = ε 0 * (ω 0) ^ p := by
      intro t
      have hzero : ∀ s : ℝ, deriv (fun u => ε u * (ω u) ^ p) s = 0 :=
        fun s => (hJ_d s).deriv
      exact is_const_of_deriv_eq_zero (fun s => (hJ_d s).differentiableAt) hzero t 0
    refine ⟨hJ_d, ?_⟩
    intro t
    have h := hJ_const t
    have hωp_pos : 0 < (ω t) ^ p := Real.rpow_pos_of_pos (hω_pos t) p
    have hexp_neg : 1 / (2 * lam ^ 2) - 3 / 2 = -p := by dsimp only [p]; ring
    rw [hexp_neg, Real.div_rpow (le_of_lt (hω_pos t)) (le_of_lt (hω_pos 0)),
      Real.rpow_neg (le_of_lt (hω_pos t)), Real.rpow_neg (le_of_lt (hω_pos 0))]
    rw [div_eq_mul_inv, inv_inv]
    have h1 : ε t = ε 0 * (ω 0) ^ p * ((ω t) ^ p)⁻¹ := by
      rw [← h]
      field_simp [ne_of_gt hωp_pos]
    rw [h1]; ring
  · intro lam c_S ω0 hlam hc hω0
    dsimp only
    set r : ℝ := 1 / lam ^ 2 - 2 - 2 * c_S
    set lam_crit : ℝ := 1 / Real.sqrt (1 + 2 * c_S)
    have h12_pos : 0 < 1 + 2 * c_S := by linarith
    have hsq_pos : 0 < Real.sqrt (1 + 2 * c_S) := Real.sqrt_pos.mpr h12_pos
    have hsq_sq : Real.sqrt (1 + 2 * c_S) ^ 2 = 1 + 2 * c_S := Real.sq_sqrt (le_of_lt h12_pos)
    have heq1 : (-1 : ℝ) ≤ r ↔ 1 + 2 * c_S ≤ 1 / lam ^ 2 := by
      dsimp only [r]; constructor <;> intro h <;> linarith
    have heq2 : 1 + 2 * c_S ≤ 1 / lam ^ 2 ↔ lam ≤ lam_crit := by
      dsimp only [lam_crit]
      rw [le_div_iff₀ (sq_pos_of_pos hlam), le_div_iff₀ hsq_pos]
      constructor
      · intro h
        have hsq : (lam * Real.sqrt (1 + 2 * c_S)) ^ 2 ≤ 1 ^ 2 := by
          calc (lam * Real.sqrt (1 + 2 * c_S)) ^ 2
              = lam ^ 2 * Real.sqrt (1 + 2 * c_S) ^ 2 := by ring
            _ = (1 + 2 * c_S) * lam ^ 2 := by rw [hsq_sq]; ring
            _ ≤ 1 := h
            _ = 1 ^ 2 := by norm_num
        nlinarith [mul_pos hlam hsq_pos]
      · intro h
        have hsq : (lam * Real.sqrt (1 + 2 * c_S)) ^ 2 ≤ 1 ^ 2 := by
          nlinarith [mul_pos hlam hsq_pos]
        calc (1 + 2 * c_S) * lam ^ 2 = lam ^ 2 * Real.sqrt (1 + 2 * c_S) ^ 2 := by rw [hsq_sq]; ring
          _ = (lam * Real.sqrt (1 + 2 * c_S)) ^ 2 := by ring
          _ ≤ 1 := by linarith
    have hint_ne : ∀ W : ℝ, ω0 ≤ W → r ≠ -1 →
        ∫ w in ω0..W, w ^ r = (W ^ (r + 1) - ω0 ^ (r + 1)) / (r + 1) := by
      intro W hW hr_ne
      have hr1_ne : r + 1 ≠ 0 := by intro h; exact hr_ne (by linarith)
      have hderiv : ∀ w ∈ Set.uIcc ω0 W,
          HasDerivAt (fun x : ℝ => x ^ (r + 1) / (r + 1)) (w ^ r) w := by
        intro w hw
        have hw_pos : 0 < w := lt_of_lt_of_le (lt_min hω0 (lt_of_lt_of_le hω0 hW)) hw.1
        have hd := hasDerivAt_rpow_const_pos (p := r + 1) hw_pos
        convert hd.div_const (r + 1) using 1
        have hsub : r + 1 - 1 = r := by ring
        rw [hsub]
        field_simp [hr1_ne]
      have hint : IntervalIntegrable (fun w : ℝ => w ^ r) volume ω0 W := by
        refine ContinuousOn.intervalIntegrable ?_
        have hc : ContinuousOn (fun w : ℝ => w ^ r) (Set.Ioi 0) :=
          continuousOn_id.rpow_const (fun w hw => Or.inl (ne_of_gt hw))
        exact hc.mono (fun w hw => lt_of_lt_of_le (lt_min hω0 (lt_of_lt_of_le hω0 hW)) hw.1)
      rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hderiv hint]
      ring
    refine ⟨heq1, heq2, ?_, ?_⟩
    · intro hle
      have hr_ge : (-1 : ℝ) ≤ r := heq1.mpr (heq2.mpr hle)
      rcases eq_or_lt_of_le hr_ge with hr_eq | hr_gt
      · have hform : ∀ᶠ W : ℝ in atTop, ∫ w in ω0..W, w ^ r = Real.log W - Real.log ω0 := by
          filter_upwards [eventually_ge_atTop ω0] with W hW
          rw [← hr_eq]
          have hderiv : ∀ w ∈ Set.uIcc ω0 W, HasDerivAt Real.log (w ^ (-1 : ℝ)) w := by
            intro w hw
            have hw_pos : 0 < w := lt_of_lt_of_le (lt_min hω0 (lt_of_lt_of_le hω0 hW)) hw.1
            simpa [Real.rpow_neg_one] using hasDerivAt_log_pos hw_pos
          have hint : IntervalIntegrable (fun w : ℝ => w ^ (-1 : ℝ)) volume ω0 W := by
            refine ContinuousOn.intervalIntegrable ?_
            have hc : ContinuousOn (fun w : ℝ => w ^ (-1 : ℝ)) (Set.Ioi 0) :=
              continuousOn_id.rpow_const (fun w hw => Or.inl (ne_of_gt hw))
            exact hc.mono (fun w hw => lt_of_lt_of_le (lt_min hω0 (lt_of_lt_of_le hω0 hW)) hw.1)
          exact intervalIntegral.integral_eq_sub_of_hasDerivAt hderiv hint
        have hlim : Tendsto (fun W : ℝ => Real.log W - Real.log ω0) atTop atTop :=
          Real.tendsto_log_atTop.atTop_add tendsto_const_nhds
        exact hlim.congr' (hform.mono fun _ h => h.symm)
      · have hr1_pos : 0 < r + 1 := by linarith
        have hform : ∀ᶠ W : ℝ in atTop,
            ∫ w in ω0..W, w ^ r = (W ^ (r + 1) - ω0 ^ (r + 1)) / (r + 1) := by
          filter_upwards [eventually_ge_atTop ω0] with W hW
          exact hint_ne W hW (ne_of_gt hr_gt)
        have hlim : Tendsto (fun W : ℝ => (W ^ (r + 1) - ω0 ^ (r + 1)) / (r + 1)) atTop atTop := by
          have h1 : Tendsto (fun W : ℝ => W ^ (r + 1) - ω0 ^ (r + 1)) atTop atTop :=
            (tendsto_rpow_atTop hr1_pos).atTop_add tendsto_const_nhds
          simpa [div_eq_mul_inv] using h1.atTop_mul_const (inv_pos.mpr hr1_pos)
        exact hlim.congr' (hform.mono fun _ h => h.symm)
    · intro hgt
      have hr_lt : r < -1 := by
        by_contra hge
        push Not at hge
        exact not_lt_of_ge (heq2.mp (heq1.mp hge)) hgt
      have hr1_neg : r + 1 < 0 := by linarith
      have hform : ∀ᶠ W : ℝ in atTop,
          ∫ w in ω0..W, w ^ r = (W ^ (r + 1) - ω0 ^ (r + 1)) / (r + 1) := by
        filter_upwards [eventually_ge_atTop ω0] with W hW
        exact hint_ne W hW (ne_of_lt hr_lt)
      have hpow0 : Tendsto (fun W : ℝ => W ^ (r + 1)) atTop (nhds 0) := by
        have hpos : 0 < -(r + 1) := by linarith
        have h1 : Tendsto (fun W : ℝ => W ^ (-( -(r + 1)))) atTop (nhds 0) := by
          have := tendsto_rpow_neg_atTop hpos
          simpa using this
        simpa only [neg_neg] using h1
      have hlim : Tendsto (fun W : ℝ => (W ^ (r + 1) - ω0 ^ (r + 1)) / (r + 1))
          atTop (nhds (ω0 ^ (r + 1) / (-(r + 1)))) := by
        have h1 : Tendsto (fun W : ℝ => (W ^ (r + 1) - ω0 ^ (r + 1)) / (r + 1))
            atTop (nhds ((0 - ω0 ^ (r + 1)) / (r + 1))) :=
          (hpow0.sub tendsto_const_nhds).div_const (r + 1)
        have hval : (0 - ω0 ^ (r + 1)) / (r + 1) = ω0 ^ (r + 1) / (-(r + 1)) := by
          rw [zero_sub, neg_div, ← div_neg]
        rwa [hval] at h1
      exact hlim.congr' (hform.mono fun _ h => h.symm)
  · constructor <;> norm_num

-- ============================================================================
-- Section 6: Theorem 53 — DHY vs. Self-Decompression Zero-Gap Exponent Squeeze
-- ============================================================================

/-- Deng–Hou–Yu (2005) regularity exponent region `β < α - (m - 1)`. -/
def dhyRegular (m α β : ℝ) : Prop := β < α - (m - 1)

/-- Axial self-decompression domination region (`Π_swirl,zz ≳ σ₀² ~ τ⁻²`):
`-2 m + 2 α - 2 β ≤ -2` when `β ≤ α` (slender pinch), and `-2 m ≤ -2` when `β > α` (saturated). -/
def selfDecompDominates (m α β : ℝ) : Prop :=
  if β ≤ α then -2 * m + 2 * α - 2 * β ≤ -2 else -2 * m ≤ -2

/-- Curvature self-decompression domination region (`Π_curv,ss ~ (U_swirl κ)² ≳ τ⁻²`):
`-2 m + 2 α - 2 γ ≤ -2`. -/
def curvSelfDecompDominates (m α γ : ℝ) : Prop :=
  -2 * m + 2 * α - 2 * γ ≤ -2

/-- **Theorem 53 (`dhy_vs_self_decompression_zero_gap_squeeze`):**
Exact zero-gap exponent partition between Deng–Hou–Yu (2005) regularity and axial / curvature
self-decompression domination for all `m ≥ 1`:
1. Exact equivalence `selfDecompDominates m α β ↔ α - (m - 1) ≤ β`;
2. Exact zero-gap partition of `β ∈ ℝ` between `dhyRegular m α β` and `selfDecompDominates m α β`;
3. Exact boundary specializations: `β = 1/2` (Type I NS `m = 1, α = 1/2`),
   `β = 1/4` (Type II viscous `m = 5/4, α = 1/2`), and `β = 0` (`m = 3/2, α = 1/2`);
4. Exact same zero-gap partition for curvature exponent `γ`: `γ < α - (m - 1)` vs.
   `curvSelfDecompDominates m α γ` (equivalently `α - (m - 1) ≤ γ`). -/
theorem dhy_vs_self_decompression_zero_gap_squeeze :
    (∀ m α β : ℝ, 1 ≤ m → (selfDecompDominates m α β ↔ α - (m - 1) ≤ β)) ∧
    (∀ m α β : ℝ, 1 ≤ m →
      (dhyRegular m α β ∨ selfDecompDominates m α β) ∧
      ¬(dhyRegular m α β ∧ selfDecompDominates m α β)) ∧
    ((1 / 2 : ℝ) - ((1 : ℝ) - 1) = 1 / 2 ∧
      (1 / 2 : ℝ) - ((5 / 4 : ℝ) - 1) = 1 / 4 ∧
      (1 / 2 : ℝ) - ((3 / 2 : ℝ) - 1) = 0) ∧
    (∀ m α γ : ℝ, 1 ≤ m →
      (curvSelfDecompDominates m α γ ↔ α - (m - 1) ≤ γ) ∧
      (dhyRegular m α γ ∨ curvSelfDecompDominates m α γ) ∧
      ¬(dhyRegular m α γ ∧ curvSelfDecompDominates m α γ)) := by
  have heq : ∀ m α β : ℝ, 1 ≤ m → (selfDecompDominates m α β ↔ α - (m - 1) ≤ β) := by
    intro m α β hm
    unfold selfDecompDominates
    split_ifs with hβα
    · constructor <;> intro h <;> linarith
    · push Not at hβα
      constructor <;> intro _ <;> linarith
  refine ⟨heq, ?_, by norm_num, ?_⟩
  · intro m α β hm
    rw [heq m α β hm]
    unfold dhyRegular
    constructor
    · exact lt_or_ge β (α - (m - 1))
    · rintro ⟨h1, h2⟩
      exact not_lt_of_ge h2 h1
  · intro m α γ _
    have hcurv : curvSelfDecompDominates m α γ ↔ α - (m - 1) ≤ γ := by
      unfold curvSelfDecompDominates
      constructor <;> intro h <;> linarith
    refine ⟨hcurv, ?_, ?_⟩
    · rw [hcurv]
      unfold dhyRegular
      exact lt_or_ge γ (α - (m - 1))
    · rw [hcurv]
      unfold dhyRegular
      rintro ⟨h1, h2⟩
      exact not_lt_of_ge h2 h1

end

end F02NavierStokes.DynamicalAspectRatioJetsAndFilaments
