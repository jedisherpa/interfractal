import LinkedTower.Hopf
import Mathlib.Analysis.Quaternion
import Mathlib.Analysis.Normed.Algebra.QuaternionExponential
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic.NoncommRing

/-!
# Analytic signed circle transport

Source: Tower Proof Note Theorem A(ii), the horizontal equation g'=-A g,
and tower_math.py `exp_im` / `integrate_path`. The phase is an explicit
quaternion function. Transport is proved from its actual derivative and
the fundamental theorem of calculus, rather than defined as a function of area.
The relation between the integral and geometric area is a separate theorem.
-/
namespace LinkedTower.CircleTransport
open LinkedTower.Hopf
open scoped Interval
noncomputable section

def phase (n : Q) (t : ℝ) : Q := Real.cos t • (1 : Q) + Real.sin t • n

theorem phase_zero (n : Q) : phase n 0 = 1 := by simp [phase]

theorem phase_add (n : Q) (hn : n * n = -1) (s t : ℝ) :
    phase n (s + t) = phase n s * phase n t := by
  simp only [phase, Real.cos_add, Real.sin_add, add_mul, mul_add,
    smul_mul_assoc, mul_smul_comm, one_mul, mul_one, hn]
  ext <;> simp <;> ring

theorem phase_commutes_axis (n : Q) (t : ℝ) : phase n t * n = n * phase n t := by
  simp [phase, add_mul, mul_add]

theorem phase_neg_mul (n : Q) (hn : n * n = -1) (t : ℝ) :
    phase n (-t) * phase n t = 1 := by
  rw [← phase_add n hn, neg_add_cancel, phase_zero]

theorem phase_mul_neg (n : Q) (hn : n * n = -1) (t : ℝ) :
    phase n t * phase n (-t) = 1 := by
  rw [← phase_add n hn, add_neg_cancel, phase_zero]

theorem axis_star (n : Q) (hpure : n.re = 0) : star n = -n := by
  ext <;> simp [hpure]

theorem unit_axis_square (n : Q) (hpure : n.re = 0) (hunit : Quaternion.normSq n = 1) :
    n * n = -1 := by
  have h := unit_mul_star n hunit
  rw [axis_star n hpure, mul_neg] at h
  exact neg_eq_iff_eq_neg.mp h

theorem phase_star (n : Q) (hpure : n.re = 0) (t : ℝ) :
    star (phase n t) = phase n (-t) := by
  simp [phase, axis_star n hpure]

theorem phase_normSq (n : Q) (hpure : n.re = 0) (hunit : Quaternion.normSq n = 1)
    (t : ℝ) : Quaternion.normSq (phase n t) = 1 := by
  have h := phase_mul_neg n (unit_axis_square n hpure hunit) t
  rw [← phase_star n hpure, Quaternion.self_mul_star] at h
  exact Quaternion.coe_inj.mp (h.trans Quaternion.coe_one.symm)

/-- Changing the supplied fibre reference conjugates the entire signed phase. -/
theorem phase_reference_conjugacy (q n : Q) (hq : Quaternion.normSq q = 1) (t : ℝ) :
    star q * phase n t * q = phase (star q * n * q) t := by
  simp only [phase, mul_add, add_mul, mul_smul_comm, smul_mul_assoc, mul_one]
  rw [unit_star_mul q hq]

/-- The trigonometric phase is the actual quaternion exponential. -/
theorem exp_axis (n : Q) (hpure : n.re = 0) (hunit : Quaternion.normSq n = 1)
    (t : ℝ) : NormedSpace.exp (t • n) = phase n t := by
  have hnorm : ‖n‖ = 1 := by
    have h := Quaternion.normSq_eq_norm_mul_self n
    rw [hunit] at h
    nlinarith [norm_nonneg n]
  rw [Quaternion.exp_of_re_eq_zero (t • n) (by simp [hpure]), norm_smul,
    Real.norm_eq_abs, hnorm, mul_one]
  by_cases ht : t = 0
  · simp [ht, phase]
  · have hc : (Real.cos t : Q) = Real.cos t • (1 : Q) := by
      rw [← Quaternion.coe_mul_eq_smul, mul_one]
    rcases le_total 0 t with hpos | hneg
    · rw [abs_of_nonneg hpos, smul_smul]
      have hs : Real.sin t / t * t = Real.sin t := by field_simp
      rw [hs, hc]
      rfl
    · rw [abs_of_nonpos hneg, Real.cos_neg, Real.sin_neg, smul_smul]
      have hs : -Real.sin t / -t * t = Real.sin t := by field_simp
      rw [hs, hc]
      rfl

theorem phase_add_integer_period (n : Q) (t : ℝ) (k : ℤ) :
    phase n (t + k * (2 * Real.pi)) = phase n t := by
  simp only [phase, Real.cos_add_int_mul_two_pi, Real.sin_add_int_mul_two_pi]

def areaPhase (n : Q) (area : ℝ) : Q := phase n (-area / 2)

theorem areaPhase_eq_exp (n : Q) (hpure : n.re = 0)
    (hunit : Quaternion.normSq n = 1) (A : ℝ) :
    areaPhase n A = NormedSpace.exp ((-A / 2) • n) :=
  (exp_axis n hpure hunit (-A / 2)).symm

theorem areaPhase_add (n : Q) (hn : n * n = -1) (A B : ℝ) :
    areaPhase n (A + B) = areaPhase n A * areaPhase n B := by
  unfold areaPhase
  rw [show -(A + B) / 2 = -A / 2 + -B / 2 by ring, phase_add n hn]

theorem areaPhase_mod_four_pi (n : Q) (A : ℝ) (k : ℤ) :
    areaPhase n (A + 4 * Real.pi * k) = areaPhase n A := by
  unfold areaPhase
  rw [show -(A + 4 * Real.pi * k) / 2 = -A / 2 + (-k : ℤ) * (2 * Real.pi) by
    push_cast; ring]
  exact phase_add_integer_period n (-A / 2) (-k)

theorem hemisphere_signed (n : Q) : areaPhase n (2 * Real.pi) = -1 := by
  simp [areaPhase, phase, show -(2 * Real.pi) / 2 = -Real.pi by ring]

theorem full_sphere_signed (n : Q) : areaPhase n (4 * Real.pi) = 1 := by
  rw [show 4 * Real.pi = 0 + 4 * Real.pi * (1 : ℤ) by norm_num,
    areaPhase_mod_four_pi]
  simp [areaPhase, phase]

theorem phase_derivative_value (n : Q) (hn : n * n = -1) (t : ℝ) :
    (-Real.sin t) • (1 : Q) + Real.cos t • n = n * phase n t := by
  simp [phase, mul_add, hn, add_comm]

theorem phase_hasDerivAt (n : Q) (hn : n * n = -1) (t : ℝ) :
    HasDerivAt (phase n) (n * phase n t) t := by
  have h := ((Real.hasDerivAt_cos t).smul_const (1 : Q)).add
    ((Real.hasDerivAt_sin t).smul_const n)
  rw [← phase_derivative_value n hn t]
  exact h

theorem phase_comp_hasDerivAt (n : Q) (hn : n * n = -1)
    (θ : ℝ → ℝ) (a t : ℝ) (hθ : HasDerivAt θ a t) :
    HasDerivAt (fun s => phase n (θ s)) (a • (n * phase n (θ t))) t :=
  (phase_hasDerivAt n hn (θ t)).scomp t hθ

def integralTransport (n : Q) (a : ℝ → ℝ) (start t : ℝ) : Q :=
  phase n (-(∫ s in start..t, a s))

theorem integralTransport_initial (n : Q) (a : ℝ → ℝ) (start : ℝ) :
    integralTransport n a start start = 1 := by simp [integralTransport, phase]

/-- Subdividing a segment retains chronological left-action order. -/
theorem integralTransport_concat (n : Q) (hn : n * n = -1)
    (a : ℝ → ℝ) (ha : Continuous a) (start middle finish : ℝ) :
    integralTransport n a start finish =
      integralTransport n a middle finish * integralTransport n a start middle := by
  unfold integralTransport
  rw [← phase_add n hn]
  congr 1
  have hi := intervalIntegral.integral_add_adjacent_intervals (μ := MeasureTheory.volume)
    (ha.intervalIntegrable start middle) (ha.intervalIntegrable middle finish)
  linarith

theorem integralTransport_reverse (n : Q) (hn : n * n = -1)
    (a : ℝ → ℝ) (start finish : ℝ) :
    integralTransport n a finish start * integralTransport n a start finish = 1 := by
  unfold integralTransport
  rw [← phase_add n hn, intervalIntegral.integral_symm]
  simp [phase_zero]

/-- An actual solution of the connection ODE for any continuous scalar coefficient. -/
theorem integralTransport_hasDerivAt (n : Q) (hn : n * n = -1)
    (a : ℝ → ℝ) (ha : Continuous a) (start t : ℝ) :
    HasDerivAt (integralTransport n a start)
      (-(a t • n) * integralTransport n a start t) t := by
  have hi : HasDerivAt (fun u => ∫ s in start..u, a s) (a t) t :=
    intervalIntegral.integral_hasDerivAt_right (ha.intervalIntegrable _ _)
      ha.aestronglyMeasurable.stronglyMeasurableAtFilter ha.continuousAt
  have h := phase_comp_hasDerivAt n hn _ _ t hi.neg
  convert h using 1 <;> first
  | rfl
  | simp [integralTransport, neg_smul, neg_mul]

/-- Multiplying a solution by the positive accumulated phase has zero derivative. -/
theorem integrating_factor_hasDerivAt_zero (n : Q) (hn : n * n = -1)
    (θ : ℝ → ℝ) (g : ℝ → Q) (a t : ℝ)
    (hθ : HasDerivAt θ a t) (hg : HasDerivAt g (-(a • n) * g t) t) :
    HasDerivAt (fun s => phase n (θ s) * g s) 0 t := by
  have h := (phase_comp_hasDerivAt n hn θ a t hθ).mul hg
  convert h using 1
  simp only [neg_mul, mul_neg, mul_smul_comm, smul_mul_assoc]
  rw [← mul_assoc, phase_commutes_axis]
  simp [mul_assoc]

/-- Uniqueness on a declared segment: no global existence theorem is assumed. -/
theorem solution_on_segment (n : Q) (hn : n * n = -1)
    (θ a : ℝ → ℝ) (g : ℝ → Q) (start finish : ℝ) (hle : start ≤ finish)
    (hθ : ∀ t ∈ Set.Icc start finish, HasDerivAt θ (a t) t)
    (hg : ∀ t ∈ Set.Icc start finish, HasDerivAt g (-(a t • n) * g t) t)
    (hzero : θ start = 0) : g finish = phase n (-θ finish) * g start := by
  have hprod : ∀ t ∈ Set.Icc start finish,
      HasDerivAt (fun s => phase n (θ s) * g s) 0 t :=
    fun t ht => integrating_factor_hasDerivAt_zero n hn θ g (a t) t (hθ t ht) (hg t ht)
  have hc : ContinuousOn (fun s => phase n (θ s) * g s) (Set.Icc start finish) :=
    fun t ht => (hprod t ht).continuousAt.continuousWithinAt
  have hconst := constant_of_has_deriv_right_zero hc
    (fun t ht => (hprod t ⟨ht.1, le_of_lt ht.2⟩).hasDerivWithinAt)
    finish ⟨hle, le_rfl⟩
  simp only [hzero, phase_zero, one_mul] at hconst
  have h := congrArg (fun q : Q => phase n (-θ finish) * q) hconst
  simpa only [← mul_assoc, phase_neg_mul n hn, one_mul] using h

/-- The endpoint of every admitted solution equals the integral transport action. -/
theorem integralTransport_unique_endpoint (n : Q) (hn : n * n = -1)
    (a : ℝ → ℝ) (ha : Continuous a) (g : ℝ → Q)
    (start finish : ℝ) (hle : start ≤ finish)
    (hg : ∀ t ∈ Set.Icc start finish, HasDerivAt g (-(a t • n) * g t) t) :
    g finish = integralTransport n a start finish * g start := by
  apply solution_on_segment n hn (fun t => ∫ s in start..t, a s) a g start finish hle
  · intro t _
    exact intervalIntegral.integral_hasDerivAt_right (ha.intervalIntegrable _ _)
      ha.aestronglyMeasurable.stronglyMeasurableAtFilter ha.continuousAt
  · exact hg
  · simp

end
end LinkedTower.CircleTransport
