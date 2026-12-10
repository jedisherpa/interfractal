import LinkedTower.AreaStokes
import Mathlib.Topology.MetricSpace.HausdorffDimension

/-!
# A point outside any finite family of differentiable sphere arcs

The omitted point is derived from a dimension bound, not supplied as admission
data. Only differentiability within the execution interval is required.
-/
namespace LinkedTower.OmittedPoint
open Set MeasureTheory
open scoped ENNReal
noncomputable section

abbrev Vec3 := Fin 3 → ℝ
abbrev Plane := ℝ × ℝ
def interval : Set ℝ := Icc 0 1
def projection (v : Vec3) : Plane := (v 1, v 2)
def unitSphere (v : Vec3) : Prop := ∑ i, (v i)^2 = 1

theorem projected_differentiableOn (γ : ℝ → Vec3)
    (hγ : DifferentiableOn ℝ γ interval) :
    DifferentiableOn ℝ (fun t => projection (γ t)) interval := by
  exact ((differentiableOn_pi.mp hγ) 1).prodMk ((differentiableOn_pi.mp hγ) 2)

theorem projected_dimension_le_one (γ : ℝ → Vec3)
    (hγ : DifferentiableOn ℝ γ interval) :
    dimH ((fun t => projection (γ t)) '' interval) ≤ 1 := by
  calc
    _ ≤ dimH interval := (projected_differentiableOn γ hγ).dimH_image_le
    _ ≤ dimH (univ : Set ℝ) := dimH_mono (subset_univ _)
    _ = 1 := Real.dimH_univ

theorem projected_union_dense_complement {ι : Type*} [Fintype ι]
    (γ : ι → ℝ → Vec3) (hγ : ∀ i, DifferentiableOn ℝ (γ i) interval) :
    Dense (⋃ i, (fun t => projection (γ i t)) '' interval)ᶜ := by
  apply dense_compl_of_dimH_lt_finrank
  have hdim : dimH (⋃ i, (fun t => projection (γ i t)) '' interval) ≤ 1 := by
    rw [dimH_iUnion]
    exact iSup_le (fun i => projected_dimension_le_one (γ i) (hγ i))
  exact lt_of_le_of_lt hdim (by norm_num [Module.finrank_prod])

def upperLift (z : Plane) : Vec3 := ![Real.sqrt (1-z.1^2-z.2^2), z.1, z.2]

theorem upperLift_projection (z : Plane) : projection (upperLift z) = z := by
  simp [projection, upperLift]

theorem small_ball_in_disk (z : Plane) (hz : z ∈ Metric.ball 0 (1/2:ℝ)) :
    z.1^2 + z.2^2 < 1 := by
  have hn : ‖z‖ < (1/2:ℝ) := by simpa [dist_zero_right] using hz
  have hxf : |z.1| ≤ ‖z‖ := by simpa only [Real.norm_eq_abs] using norm_fst_le z
  have hyf : |z.2| ≤ ‖z‖ := by simpa only [Real.norm_eq_abs] using norm_snd_le z
  have hx : |z.1| < (1/2:ℝ) := hxf.trans_lt hn
  have hy : |z.2| < (1/2:ℝ) := hyf.trans_lt hn
  have hx2 := mul_self_lt_mul_self (abs_nonneg z.1) hx
  have hy2 := mul_self_lt_mul_self (abs_nonneg z.2) hy
  nlinarith [sq_abs z.1, sq_abs z.2]

theorem upperLift_unit (z : Plane) (hz : z.1^2+z.2^2 < 1) :
    unitSphere (upperLift z) := by
  have hs := Real.sq_sqrt (show 0 ≤ 1-z.1^2-z.2^2 by linarith)
  simp only [unitSphere, upperLift, Fin.sum_univ_succ, Fin.isValue,
    Matrix.cons_val_zero, Matrix.cons_val_succ, Fin.sum_univ_zero,
    add_zero]
  linarith

/-- Every finite family of differentiable interval arcs omits an actual unit-sphere point. -/
theorem exists_omitted_point {ι : Type*} [Fintype ι]
    (γ : ι → ℝ → Vec3) (hγ : ∀ i, DifferentiableOn ℝ (γ i) interval) :
    ∃ p : Vec3, unitSphere p ∧ ∀ i t, t ∈ interval → γ i t ≠ p := by
  obtain ⟨z, hz, hb⟩ := (projected_union_dense_complement γ hγ).exists_mem_open
    Metric.isOpen_ball (Metric.nonempty_ball.mpr (by norm_num : (0:ℝ)<1/2))
  refine ⟨upperLift z, upperLift_unit z (small_ball_in_disk z hb), ?_⟩
  intro i t ht he
  apply hz
  apply mem_iUnion_of_mem i
  refine ⟨t, ht, ?_⟩
  change projection (γ i t) = z
  rw [he, upperLift_projection]

end
end LinkedTower.OmittedPoint
