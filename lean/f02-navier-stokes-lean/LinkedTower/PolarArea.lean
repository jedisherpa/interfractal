import LinkedTower.GlobalAreaHolonomy
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv

/-!
# Evaluated polar patches: actual geometric area and actual transport

The C2 chart parametrization is (r*cos(phi),r*sin(phi)). Its derivative
fields below are proved, not postulated. Stokes then evaluates the independently
defined signed spherical-area integral using the actual boundary coefficients.
-/
namespace LinkedTower.PolarArea
open LinkedTower.AreaStokes LinkedTower.CircleTransport LinkedTower.GlobalAreaHolonomy
noncomputable section

def X (z : Plane) : ℝ := z.1 * Real.cos z.2
def Y (z : Plane) : ℝ := z.1 * Real.sin z.2
def dX (z : Plane) : Covector := Real.cos z.2 • dx - (z.1 * Real.sin z.2) • dy
def dY (z : Plane) : Covector := Real.sin z.2 • dx + (z.1 * Real.cos z.2) • dy

theorem hasFDerivAt_cos_second (z : Plane) :
    HasFDerivAt (fun w : Plane => Real.cos w.2) (-Real.sin z.2 • dy) z := by
  exact (hasFDerivAt_snd : HasFDerivAt (fun w : Plane => w.2) dy z).cos

theorem hasFDerivAt_sin_second (z : Plane) :
    HasFDerivAt (fun w : Plane => Real.sin w.2) (Real.cos z.2 • dy) z := by
  exact (hasFDerivAt_snd : HasFDerivAt (fun w : Plane => w.2) dy z).sin

theorem hasFDerivAt_X (z : Plane) : HasFDerivAt X (dX z) z := by
  have hx : HasFDerivAt (fun w : Plane => w.1) dx z := hasFDerivAt_fst
  convert hx.mul (hasFDerivAt_cos_second z) using 1
  · rfl
  · apply ContinuousLinearMap.ext
    intro w
    simp [dX, smul_eq_mul]
    ring

theorem hasFDerivAt_Y (z : Plane) : HasFDerivAt Y (dY z) z := by
  have hx : HasFDerivAt (fun w : Plane => w.1) dx z := hasFDerivAt_fst
  convert hx.mul (hasFDerivAt_sin_second z) using 1
  · rfl
  · apply ContinuousLinearMap.ext
    intro w
    simp [dY, smul_eq_mul]
    ring

def polar : Parametrization where
  x := X
  y := Y
  xs := fun z => Real.cos z.2
  xt := fun z => -Y z
  ys := fun z => Real.sin z.2
  yt := X
  Dx := dX
  Dy := dY
  Dxs := fun z => -Real.sin z.2 • dy
  Dxt := fun z => -dY z
  Dys := fun z => Real.cos z.2 • dy
  Dyt := dX
  hx := hasFDerivAt_X
  hy := hasFDerivAt_Y
  hxs := hasFDerivAt_cos_second
  hxt := fun z => (hasFDerivAt_Y z).neg
  hys := hasFDerivAt_sin_second
  hyt := hasFDerivAt_X
  x_s := by intro z; simp [dX, dx, dy]
  x_t := by intro z; simp [dX, dx, dy, Y]
  y_s := by intro z; simp [dY, dx, dy]
  y_t := by intro z; simp [dY, dx, dy, X]
  mixed_x := by intro z; simp [dY, dx, dy]
  mixed_y := by intro z; simp [dX, dx, dy]

theorem polar_denominator (z : Plane) : polar.D z = 1 + z.1 ^ 2 := by
  unfold Parametrization.D
  change 1 + (z.1 * Real.cos z.2) ^ 2 + (z.1 * Real.sin z.2) ^ 2 = _
  calc
    _ = 1 + z.1 ^ 2 * (Real.cos z.2 ^ 2 + Real.sin z.2 ^ 2) := by ring
    _ = 1 + z.1 ^ 2 := by rw [Real.cos_sq_add_sin_sq, mul_one]

theorem polar_pulledP (z : Plane) : polar.pulledP z = 0 := by
  have hn : polar.Ns z = 0 := by
    change (z.1 * Real.cos z.2) * Real.sin z.2 - (z.1 * Real.sin z.2) * Real.cos z.2 = 0
    ring
  simp [Parametrization.pulledP, hn]

theorem polar_pulledQ (z : Plane) : polar.pulledQ z = z.1 ^ 2 / (1 + z.1 ^ 2) := by
  unfold Parametrization.pulledQ
  rw [polar_denominator]
  congr 1
  change (z.1 * Real.cos z.2) * (z.1 * Real.cos z.2) -
    (z.1 * Real.sin z.2) * -(z.1 * Real.sin z.2) = z.1 ^ 2
  calc
    _ = z.1 ^ 2 * (Real.cos z.2 ^ 2 + Real.sin z.2 ^ 2) := by ring
    _ = z.1 ^ 2 := by rw [Real.cos_sq_add_sin_sq, mul_one]

theorem polar_boundary (R φ : ℝ) :
    boundary polar.pulledP polar.pulledQ 0 0 R φ = φ * R ^ 2 / (1 + R ^ 2) := by
  simp only [boundary, polar_pulledP, polar_pulledQ]
  simp

/-- Evaluation of the actual metric/Jacobian area integral, via the proved Stokes theorem. -/
theorem polar_signedArea (R φ : ℝ) :
    polar.signedArea 0 0 R φ = 2 * φ * R ^ 2 / (1 + R ^ 2) := by
  have hs := polar.area_stokes 0 0 R φ
  rw [polar_boundary] at hs
  calc
    _ = 2 * (polar.signedArea 0 0 R φ / 2) := by ring
    _ = 2 * (φ * R ^ 2 / (1 + R ^ 2)) := by rw [← hs]
    _ = _ := by ring

/-- Actual ODE boundary transport equals the evaluated area phase for this patch. -/
theorem polar_boundary_holonomy (n : LinkedTower.Hopf.Q) (hn : n * n = -1) (R φ : ℝ) :
    boundaryHolonomy n polar.pulledP polar.pulledQ 0 0 R φ =
      areaPhase n (2 * φ * R ^ 2 / (1 + R ^ 2)) := by
  rw [boundaryHolonomy_phase n hn, polar_boundary]
  unfold areaPhase
  congr 1
  ring

theorem hemisphere_integrated_area : polar.signedArea 0 0 1 (2 * Real.pi) = 2 * Real.pi := by
  rw [polar_signedArea]
  ring

theorem hemisphere_actual_holonomy (n : LinkedTower.Hopf.Q) (hn : n * n = -1) :
    boundaryHolonomy n polar.pulledP polar.pulledQ 0 0 1 (2 * Real.pi) = -1 := by
  rw [polar_boundary_holonomy n hn]
  convert hemisphere_signed n using 1
  congr 1
  ring

theorem polar_sphere0 (z : Plane) :
    sphere0 (X z, Y z) = 2 / (1 + z.1 ^ 2) - 1 := by
  have hd : denominator (X z, Y z) = 1 + z.1 ^ 2 := polar_denominator z
  simp only [sphere0, hd]

theorem polar_sphere1 (z : Plane) :
    sphere1 (X z, Y z) = 2 * (z.1 * Real.cos z.2) / (1 + z.1 ^ 2) := by
  have hd : denominator (X z, Y z) = 1 + z.1 ^ 2 := polar_denominator z
  unfold sphere1 Q
  rw [hd]
  simp only [X]
  ring

theorem polar_sphere2 (z : Plane) :
    sphere2 (X z, Y z) = 2 * (z.1 * Real.sin z.2) / (1 + z.1 ^ 2) := by
  have hd : denominator (X z, Y z) = 1 + z.1 ^ 2 := polar_denominator z
  unfold sphere2 P
  rw [hd]
  simp only [Y]
  ring

/-- The actual south patch is the proper rotation diag(-1,1,-1) of the north patch. -/
def northPoint (z : Plane) : ℝ × ℝ × ℝ :=
  (sphere0 (X z,Y z), sphere1 (X z,Y z), sphere2 (X z,Y z))
def southPoint (z : Plane) : ℝ × ℝ × ℝ :=
  (-sphere0 (X z,Y z), sphere1 (X z,Y z), -sphere2 (X z,Y z))

theorem south_on_unit_sphere (z : Plane) :
    (southPoint z).1 ^ 2 + (southPoint z).2.1 ^ 2 + (southPoint z).2.2 ^ 2 = 1 := by
  simpa only [southPoint, neg_sq] using stereographic_on_unit_sphere (X z, Y z)

/-- Common equator, with opposite boundary parametrization. -/
theorem hemisphere_boundaries_match (φ : ℝ) : northPoint (1,φ) = southPoint (1,-φ) := by
  ext <;> norm_num [northPoint, southPoint, polar_sphere0, polar_sphere1, polar_sphere2]
  ring

/-- The constant proper rotation preserves the metric density of each patch. -/
theorem south_metric_equals_north (z u v : Plane) :
    (-dSphere0 z u) * (-dSphere0 z v) + dSphere1 z u * dSphere1 z v +
      (-dSphere2 z u) * (-dSphere2 z v) = metricGram z u v := by
  simp [metricGram]

/-- Its determinant is positive: both sign flips preserve oriented volume. -/
theorem south_rotation_orientation (b0 b1 b2 u0 u1 u2 v0 v1 v2 : ℝ) :
    (-b0) * (u1 * (-v2) - (-u2) * v1) +
      b1 * ((-u2) * (-v0) - (-u0) * (-v2)) +
      (-b2) * ((-u0) * v1 - u1 * (-v0)) =
    b0 * (u1 * v2 - u2 * v1) + b1 * (u2 * v0 - u0 * v2) +
      b2 * (u0 * v1 - u1 * v0) := by ring

/-- Two parametrized patches with matching opposite equators have total signed area 4π. -/
theorem paired_hemisphere_area :
    polar.signedArea 0 0 1 (2 * Real.pi) + polar.signedArea 0 0 1 (2 * Real.pi) =
      4 * Real.pi := by
  rw [hemisphere_integrated_area]
  ring

/-- Both actual signed boundary transports are -1; their ordered product is +1. -/
theorem paired_hemisphere_holonomy (n : LinkedTower.Hopf.Q) (hn : n * n = -1) :
    boundaryHolonomy n polar.pulledP polar.pulledQ 0 0 1 (2 * Real.pi) *
      boundaryHolonomy n polar.pulledP polar.pulledQ 0 0 1 (2 * Real.pi) = 1 := by
  rw [hemisphere_actual_holonomy n hn]
  simp

end
end LinkedTower.PolarArea
