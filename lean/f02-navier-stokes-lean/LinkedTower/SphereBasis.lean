import LinkedTower.AreaStokes
import Mathlib.Analysis.Calculus.Deriv.Prod

/-! Construct an oriented orthonormal three-frame with any prescribed first
unit vector. All choices are explicit coordinate formulas on their stated cases. -/
namespace LinkedTower.SphereBasis
open scoped BigOperators
noncomputable section
abbrev Vec3 := Fin 3 → ℝ

def dot (a b : Vec3) : ℝ := ∑ i, a i * b i
def cross (a b : Vec3) : Vec3 :=
  ![a 1*b 2-a 2*b 1, a 2*b 0-a 0*b 2, a 0*b 1-a 1*b 0]

theorem dot_comm (a b : Vec3) : dot a b = dot b a := by
  simp [dot, mul_comm]

theorem dot_nonneg (a : Vec3) : 0 ≤ dot a a := by
  exact Finset.sum_nonneg (fun i _ => mul_self_nonneg (a i))

theorem dot_add_right (a b c : Vec3) : dot a (b+c) = dot a b + dot a c := by
  simp [dot, mul_add, Finset.sum_add_distrib]

theorem dot_smul_right (a b : Vec3) (r : ℝ) : dot a (r • b) = r * dot a b := by
  simp [dot, Finset.mul_sum, mul_left_comm]

theorem dot_triple (a b c : ℝ) : dot ![a,b,c] ![a,b,c] = a*a + (b*b+c*c) := by
  simp [dot, Fin.sum_univ_succ]

theorem cross_left (a b : Vec3) : dot a (cross a b) = 0 := by
  simp [dot, cross, Fin.sum_univ_succ]
  ring

theorem cross_right (a b : Vec3) : dot b (cross a b) = 0 := by
  simp [dot, cross, Fin.sum_univ_succ]
  ring

theorem cross_norm (a b : Vec3) :
    dot (cross a b) (cross a b) = dot a a * dot b b - (dot a b)^2 := by
  simp [dot, cross, Fin.sum_univ_succ]
  ring

theorem oriented_volume (a b : Vec3) :
    dot a (cross b (cross a b)) = dot a a * dot b b - (dot a b)^2 := by
  simp [dot, cross, Fin.sum_univ_succ]
  ring

theorem exists_perpendicular_unit (p : Vec3) (_hp : dot p p = 1) :
    ∃ u : Vec3, dot p u = 0 ∧ dot u u = 1 := by
  by_cases hh : p 0 ^ 2 + p 1 ^ 2 = 0
  · have hp0 : p 0 = 0 := by nlinarith [sq_nonneg (p 0), sq_nonneg (p 1)]
    refine ⟨![1,0,0], ?_, ?_⟩
    · simp [dot, Fin.sum_univ_succ, hp0]
    · norm_num [dot, Fin.sum_univ_succ]
  · let r := Real.sqrt (p 0 ^ 2 + p 1 ^ 2)
    have hd : 0 < p 0 ^ 2 + p 1 ^ 2 := lt_of_le_of_ne (by positivity) (Ne.symm hh)
    have hr : r ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hd)
    have hr2 : r^2 = p 0 ^ 2 + p 1 ^ 2 := Real.sq_sqrt (le_of_lt hd)
    refine ⟨![-p 1/r,p 0/r,0], ?_, ?_⟩
    · simp [dot, Fin.sum_univ_succ]
      ring
    · simp [dot, Fin.sum_univ_succ]
      field_simp
      nlinarith

/-- The sign of the third vector is fixed by the cross product. -/
theorem exists_oriented_frame (p : Vec3) (hp : dot p p = 1) :
    ∃ u v : Vec3, dot p u = 0 ∧ dot p v = 0 ∧ dot u v = 0 ∧
      dot u u = 1 ∧ dot v v = 1 ∧ v = cross p u ∧ dot p (cross u v) = 1 := by
  obtain ⟨u, hpu, huu⟩ := exists_perpendicular_unit p hp
  refine ⟨u, cross p u, hpu, cross_left p u, cross_right p u, huu, ?_, rfl, ?_⟩
  · rw [cross_norm, hp, huu, hpu]; norm_num
  · rw [oriented_volume, hp, huu, hpu]; norm_num

/-- Algebraic reconstruction identity before normalization. -/
theorem reconstruction_identity (p u w : Vec3) :
    (dot p p * dot u u - (dot p u)^2) • w =
      (dot u u * dot w p - dot p u * dot w u) • p +
      (dot p p * dot w u - dot p u * dot w p) • u +
      dot w (cross p u) • cross p u := by
  funext i
  fin_cases i <;> simp [dot, cross, Fin.sum_univ_succ] <;> ring

theorem reconstruct (p u w : Vec3) (hp : dot p p = 1)
    (hu : dot u u = 1) (hpu : dot p u = 0) :
    dot w p • p + dot w u • u + dot w (cross p u) • cross p u = w := by
  simpa [hp, hu, hpu] using (reconstruction_identity p u w).symm

def coordinates (p u w : Vec3) : Vec3 := ![dot w p, dot w u, dot w (cross p u)]

theorem coordinates_norm (p u w : Vec3) (hp : dot p p = 1)
    (hu : dot u u = 1) (hpu : dot p u = 0) :
    dot (coordinates p u w) (coordinates p u w) = dot w w := by
  have hi := congrArg (fun z => dot w z) (reconstruct p u w hp hu hpu)
  simpa only [coordinates, dot_triple, dot_add_right, dot_smul_right, add_assoc] using hi

theorem dot_neg_self (p : Vec3) : dot (-p) (-p) = dot p p := by simp [dot]

theorem south_unique (p u w : Vec3) (hp : dot p p = 1)
    (hu : dot u u = 1) (hpu : dot p u = 0) (hw : dot w w = 1)
    (h : dot w p = -1) : w = -p := by
  have hc := coordinates_norm p u w hp hu hpu
  rw [coordinates, dot_triple] at hc
  rw [hw, h] at hc
  have hz1 : dot w u = 0 := by nlinarith [sq_nonneg (dot w (cross p u))]
  have hz2 : dot w (cross p u) = 0 := by nlinarith [sq_nonneg (dot w u)]
  have hr := reconstruct p u w hp hu hpu
  simpa [h, hz1, hz2] using hr.symm

theorem north_denominator_positive (p u w : Vec3) (hp : dot p p = 1)
    (hu : dot u u = 1) (hpu : dot p u = 0) (hw : dot w w = 1)
    (hne : w ≠ -p) : 0 < 1 + dot w p := by
  have hc := coordinates_norm p u w hp hu hpu
  rw [coordinates, dot_triple] at hc
  rw [hw] at hc
  have hlow : -1 ≤ dot w p := by
    nlinarith [sq_nonneg (dot w u), sq_nonneg (dot w (cross p u))]
  have hn : dot w p ≠ -1 := fun h => hne (south_unique p u w hp hu hpu hw h)
  have hlt : -1 < dot w p := lt_of_le_of_ne hlow (Ne.symm hn)
  linarith

def recover (p u c : Vec3) : Vec3 := c 0 • p + c 1 • u + c 2 • cross p u

theorem recover_coordinates (p u w : Vec3) (hp : dot p p = 1)
    (hu : dot u u = 1) (hpu : dot p u = 0) :
    recover p u (coordinates p u w) = w := by
  simpa [recover, coordinates] using reconstruct p u w hp hu hpu

theorem coordinates_injective (p u : Vec3) (hp : dot p p = 1)
    (hu : dot u u = 1) (hpu : dot p u = 0) : Function.Injective (coordinates p u) := by
  intro a b h
  have hh := congrArg (recover p u) h
  simpa only [recover_coordinates p u _ hp hu hpu] using hh

theorem dot_continuous (p : Vec3) : Continuous (fun w => dot w p) := by
  unfold dot
  exact continuous_finsetSum _ (fun i _ => (continuous_apply i).mul continuous_const)

theorem coordinates_continuous (p u : Vec3) : Continuous (coordinates p u) := by
  apply continuous_pi
  intro i
  fin_cases i <;> simpa [coordinates] using dot_continuous _

theorem dot_hasDerivWithinAt (p : Vec3) (γ : ℝ → Vec3) (v : Vec3) (s : Set ℝ) (t : ℝ)
    (h : HasDerivWithinAt γ v s t) :
    HasDerivWithinAt (fun r => dot (γ r) p) (dot v p) s t := by
  exact HasDerivWithinAt.fun_sum (fun i _ => ((hasDerivWithinAt_pi.mp h) i).mul_const (p i))

theorem coordinates_hasDerivWithinAt (p u : Vec3) (γ : ℝ → Vec3) (v : Vec3)
    (s : Set ℝ) (t : ℝ) (h : HasDerivWithinAt γ v s t) :
    HasDerivWithinAt (fun r => coordinates p u (γ r)) (coordinates p u v) s t := by
  apply hasDerivWithinAt_pi.mpr
  intro i
  fin_cases i <;> simpa [coordinates] using dot_hasDerivWithinAt _ γ v s t h

end
end LinkedTower.SphereBasis
