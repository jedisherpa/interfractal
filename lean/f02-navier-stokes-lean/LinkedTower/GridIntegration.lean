import LinkedTower.GridAdmission
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-! Actual signed integral additivity for the automatically admitted grid. -/
namespace LinkedTower.GridIntegration
open Set LinkedTower.AreaStokes LinkedTower.GridAdmission LinkedTower.IntervalConeAdmission
open scoped BigOperators Interval
noncomputable section

def clampPlane (z : Plane) : Plane := (clamp z.1,clamp z.2)
def extension (f : Plane → ℝ) (z : Plane) : ℝ := f (clampPlane z)

theorem clampPlane_mem (z : Plane) : clampPlane z ∈ square :=
  ⟨clamp_mem z.1,clamp_mem z.2⟩

theorem clampPlane_eq (z : Plane) (hz : z ∈ square) : clampPlane z = z := by
  simp [clampPlane,clamp_eq z.1 hz.1,clamp_eq z.2 hz.2]

theorem extension_continuous (f : Plane → ℝ) (hf : ContinuousOn f square) :
    Continuous (extension f) :=
  hf.comp_continuous ((clamp_continuous.comp continuous_fst).prodMk
    (clamp_continuous.comp continuous_snd)) clampPlane_mem

theorem extension_eq (f : Plane → ℝ) (z : Plane) (hz : z ∈ square) :
    extension f z = f z := by rw [extension,clampPlane_eq z hz]

theorem sum_grid_integrals (f : ℝ → ℝ) (hf : Continuous f) (N : ℕ) (hN : 0 < N) :
    (∑ i : Fin N, ∫ s in knot N i..knot N (i+1), f s) = ∫ s in (0:ℝ)..1, f s := by
  have h := intervalIntegral.sum_integral_adjacent_intervals
    (μ := MeasureTheory.volume) (a := knot N) (n := N)
    (fun k _ => hf.intervalIntegrable (knot N k) (knot N (k+1)))
  rw [knot_zero,knot_self N hN] at h
  rw [← h]
  exact Fin.sum_univ_eq_sum_range
    (fun k : ℕ => ∫ s in knot N k..knot N (k+1), f s) N

theorem rows_continuous (f : Plane → ℝ) (hf : Continuous f) (a b : ℝ) :
    Continuous (fun s => ∫ t in a..b, f (s,t)) :=
  intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
    (f := fun s t => f (s,t)) hf a b

theorem continuous_grid_integral (f : Plane → ℝ) (hf : Continuous f) (N : ℕ) (hN : 0 < N) :
    (∑ i : Fin N, ∑ j : Fin N,
      ∫ s in knot N i..knot N (i+1), ∫ t in knot N j..knot N (j+1), f (s,t)) =
      ∫ s in (0:ℝ)..1, ∫ t in (0:ℝ)..1, f (s,t) := by
  have hy (s : ℝ) := sum_grid_integrals (fun t => f (s,t))
    (hf.comp (continuous_const.prodMk continuous_id)) N hN
  have hi (i : Fin N) :
      (∑ j : Fin N, ∫ s in knot N i..knot N (i+1),
        ∫ t in knot N j..knot N (j+1), f (s,t)) =
      ∫ s in knot N i..knot N (i+1), ∫ t in (0:ℝ)..1, f (s,t) := by
    rw [← intervalIntegral.integral_finsetSum (s := Finset.univ)
      (f := fun (j : Fin N) s => ∫ t in knot N j..knot N (j+1), f (s,t))
      (fun j _ =>
      (rows_continuous f hf (knot N j) (knot N (j+1))).intervalIntegrable _ _)]
    simp only [hy]
  simp_rw [hi]
  exact sum_grid_integrals _ (rows_continuous f hf 0 1) N hN

theorem rectangle_integral_congr (f g : Plane → ℝ) (a c b d : ℝ)
    (h : ∀ z ∈ uIcc a b ×ˢ uIcc c d, f z = g z) :
    (∫ s in a..b, ∫ t in c..d, f (s,t)) = ∫ s in a..b, ∫ t in c..d, g (s,t) := by
  apply intervalIntegral.integral_congr
  intro s hs
  apply intervalIntegral.integral_congr
  intro t ht
  exact h (s,t) ⟨hs,ht⟩

/-- The actual density needs continuity only on the physical square. The scalar
clamped extension is constructed and agrees on every integration domain. -/
theorem grid_integral (f : Plane → ℝ) (hf : ContinuousOn f square) (N : ℕ) (hN : 0 < N) :
    (∑ i : Fin N, ∑ j : Fin N,
      ∫ s in knot N i..knot N (i+1), ∫ t in knot N j..knot N (j+1), f (s,t)) =
      ∫ s in (0:ℝ)..1, ∫ t in (0:ℝ)..1, f (s,t) := by
  have he (i j : Fin N) :
      (∫ s in knot N i..knot N (i+1), ∫ t in knot N j..knot N (j+1), extension f (s,t)) =
      ∫ s in knot N i..knot N (i+1), ∫ t in knot N j..knot N (j+1), f (s,t) := by
    apply rectangle_integral_congr
    intro z hz
    apply extension_eq
    apply cell_subset_square N hN i j
    simpa only [cell,uIcc_of_le (knot_mono N (Nat.le_succ _)),Nat.succ_eq_add_one] using hz
  have hall : (∫ s in (0:ℝ)..1, ∫ t in (0:ℝ)..1, extension f (s,t)) =
      ∫ s in (0:ℝ)..1, ∫ t in (0:ℝ)..1, f (s,t) := by
    apply rectangle_integral_congr
    intro z hz
    exact extension_eq f z (by simpa only [square,uIcc_of_le zero_le_one] using hz)
  have h := continuous_grid_integral (extension f) (extension_continuous f hf) N hN
  simpa only [he,hall] using h

end
end LinkedTower.GridIntegration
