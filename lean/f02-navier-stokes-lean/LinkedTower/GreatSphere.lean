import LinkedTower.CircleTransport
import LinkedTower.Curvature
import Mathlib.LinearAlgebra.Matrix.ConjTranspose

/-!
# Concrete oriented-plane reduction and Tower affine overlap

The Tower affine coordinate is x=q₂q₁⁻¹, not the symmetric Hopf X coordinate.
Its circle transition is exp(-n φ). The phase sign and retained lift are explicit.
-/
namespace LinkedTower.GreatSphere
open LinkedTower.Hopf LinkedTower.CircleTransport
noncomputable section

def axis (u v : Q) : Q := star u * v

theorem axis_real (u v : Q) : (axis u v).re = LinkedTower.Curvature.inner u v := by
  simp [axis, LinkedTower.Curvature.inner]

theorem axis_unit (u v : Q) (hu : Quaternion.normSq u = 1)
    (hv : Quaternion.normSq v = 1) : Quaternion.normSq (axis u v) = 1 := by
  simp [axis, map_mul, hu, hv]

theorem oriented_axis_square (u v : Q) (hu : Quaternion.normSq u = 1)
    (hv : Quaternion.normSq v = 1) (horth : LinkedTower.Curvature.inner u v = 0) :
    axis u v * axis u v = -1 := by
  exact unit_axis_square _ ((axis_real u v).trans horth) (axis_unit u v hu hv)

def planePoint (u v : Q) (s t : ℝ) : Q := s • u + t • v

theorem plane_norm (u v : Q) (s t : ℝ)
    (hu : Quaternion.normSq u = 1) (hv : Quaternion.normSq v = 1)
    (horth : LinkedTower.Curvature.inner u v = 0) :
    Quaternion.normSq (planePoint u v s t) = s^2+t^2 := by
  have hidentity : Quaternion.normSq (planePoint u v s t) =
      s^2 * Quaternion.normSq u + t^2 * Quaternion.normSq v +
      2*s*t*LinkedTower.Curvature.inner u v := by
    simp [planePoint, Quaternion.normSq_def', LinkedTower.Curvature.inner]
    ring
  rw [hidentity, hu, hv, horth]
  ring

theorem plane_connection_numerator (u v : Q) (s t ds dt : ℝ)
    (horth : LinkedTower.Curvature.inner u v = 0) :
    LinkedTower.Curvature.imaginary
      (star (planePoint u v s t) * planePoint u v ds dt) =
      (s*dt-t*ds) • axis u v := by
  have ha := axis_real u v
  rw [horth] at ha
  ext
  · simp [LinkedTower.Curvature.imaginary, ha]
  all_goals (simp [LinkedTower.Curvature.imaginary, planePoint, axis]; ring)

def northCoefficient (r v : ℝ) : ℝ := r^2/(1+r^2)*v
def southCoefficient (r v : ℝ) : ℝ := -1/(1+r^2)*v

/-- The affine south gauge subtracts dφ, with the source convention. -/
theorem affine_gauge_coefficients (r v : ℝ) :
    southCoefficient r v = northCoefficient r v - v := by
  have hd : 1+r^2 ≠ 0 := ne_of_gt (by positivity : 0 < 1+r^2)
  unfold southCoefficient northCoefficient
  field_simp
  ring

def northCircle (r φ : ℝ) (n : Q) : Q × Q :=
  ((1 / Real.sqrt (1+r^2)) • (1 : Q),
   (r / Real.sqrt (1+r^2)) • phase n φ)

def southCircle (r φ : ℝ) (n : Q) : Q × Q :=
  ((1 / Real.sqrt (1+r^2)) • phase n (-φ),
   (r / Real.sqrt (1+r^2)) • (1 : Q))

/-- Actual Tower circle overlap, with its negative phase. -/
theorem affine_circle_overlap (n : Q) (hn : n*n = -1) (r φ : ℝ) :
    ((northCircle r φ n).1 * phase n (-φ),
     (northCircle r φ n).2 * phase n (-φ)) = southCircle r φ n := by
  simp [northCircle, southCircle, phase_mul_neg n hn]

theorem circle_sections_unit (n : Q) (hpure : n.re = 0)
    (hunit : Quaternion.normSq n = 1) (r φ : ℝ) :
    Quaternion.normSq (northCircle r φ n).1 +
      Quaternion.normSq (northCircle r φ n).2 = 1 := by
  have hd : 0 < 1+r^2 := by positivity
  have hs := Real.sq_sqrt (le_of_lt hd)
  have hnz : Real.sqrt (1+r^2) ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hd)
  simp [northCircle, Quaternion.normSq_smul, phase_normSq n hpure hunit]
  field_simp
  nlinarith

/-- Constant quaternionic unitary changes preserve the full connection pairing. -/
theorem constant_unitary_pairing (U : Matrix (Fin 2) (Fin 2) Q)
    (p v : Matrix (Fin 2) (Fin 1) Q) (hU : U.conjTranspose * U = 1) :
    (U*p).conjTranspose * (U*v) = p.conjTranspose*v := by
  rw [Matrix.conjTranspose_mul]
  calc
    p.conjTranspose * U.conjTranspose * (U*v) =
        p.conjTranspose * (U.conjTranspose * U) * v := by simp [Matrix.mul_assoc]
    _ = p.conjTranspose*v := by rw [hU, Matrix.mul_one]

end
end LinkedTower.GreatSphere
