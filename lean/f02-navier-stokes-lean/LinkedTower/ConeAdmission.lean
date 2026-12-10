import LinkedTower.SingleCell
import LinkedTower.FrameConnection
import LinkedTower.IntervalConeAdmission

/-!
# Constructive chart admission by actual radial cones

The input is an arbitrary twice differentiable planar segment, with actual
coordinate derivatives. Its radial cone supplies the existing analytic chart
cell automatically. No area, Stokes, or transport equality is an input.
-/
namespace LinkedTower.ConeAdmission
open LinkedTower.Hopf LinkedTower.CircleTransport LinkedTower.GlobalAreaHolonomy
open LinkedTower.GeometricChains LinkedTower.AreaStokes
open scoped Interval BigOperators
noncomputable section

structure Segment where
  x : ℝ → ℝ
  y : ℝ → ℝ
  vx : ℝ → ℝ
  vy : ℝ → ℝ
  ax : ℝ → ℝ
  ay : ℝ → ℝ
  hx : ∀ t, HasDerivAt x (vx t) t
  hy : ∀ t, HasDerivAt y (vy t) t
  hvx : ∀ t, HasDerivAt vx (ax t) t
  hvy : ∀ t, HasDerivAt vy (ay t) t

def coneFunction (f : ℝ → ℝ) (z : Plane) : ℝ := z.1 * f z.2
def coneDerivative (f f' : ℝ → ℝ) (z : Plane) : Covector :=
  f z.2 • dx + (z.1 * f' z.2) • dy

theorem secondCoordinate_hasFDerivAt (f f' : ℝ → ℝ)
    (hf : ∀ t, HasDerivAt f (f' t) t) (z : Plane) :
    HasFDerivAt (fun w : Plane => f w.2) (f' z.2 • dy) z := by
  exact (hf z.2).comp_hasFDerivAt z hasFDerivAt_snd

theorem coneFunction_hasFDerivAt (f f' : ℝ → ℝ)
    (hf : ∀ t, HasDerivAt f (f' t) t) (z : Plane) :
    HasFDerivAt (coneFunction f) (coneDerivative f f' z) z := by
  have hx : HasFDerivAt (fun w : Plane => w.1) dx z := hasFDerivAt_fst
  have ht := secondCoordinate_hasFDerivAt f f' hf z
  convert! hx.mul ht using 1
  apply ContinuousLinearMap.ext
  intro w
  simp [coneDerivative, smul_eq_mul]
  ring

/-- Every coordinate and mixed derivative of the cone is proved from the input path. -/
def Segment.parametrization (γ : Segment) : Parametrization where
  x := coneFunction γ.x
  y := coneFunction γ.y
  xs := fun z => γ.x z.2
  xt := coneFunction γ.vx
  ys := fun z => γ.y z.2
  yt := coneFunction γ.vy
  Dx := coneDerivative γ.x γ.vx
  Dy := coneDerivative γ.y γ.vy
  Dxs := fun z => γ.vx z.2 • dy
  Dxt := coneDerivative γ.vx γ.ax
  Dys := fun z => γ.vy z.2 • dy
  Dyt := coneDerivative γ.vy γ.ay
  hx := coneFunction_hasFDerivAt γ.x γ.vx γ.hx
  hy := coneFunction_hasFDerivAt γ.y γ.vy γ.hy
  hxs := secondCoordinate_hasFDerivAt γ.x γ.vx γ.hx
  hxt := coneFunction_hasFDerivAt γ.vx γ.ax γ.hvx
  hys := secondCoordinate_hasFDerivAt γ.y γ.vy γ.hy
  hyt := coneFunction_hasFDerivAt γ.vy γ.ay γ.hvy
  x_s := by intros; simp [coneDerivative, dx, dy]
  x_t := by intros; simp [coneDerivative, coneFunction, dx, dy]
  y_s := by intros; simp [coneDerivative, dx, dy]
  y_t := by intros; simp [coneDerivative, coneFunction, dx, dy]
  mixed_x := by intros; simp [coneDerivative, dx, dy]
  mixed_y := by intros; simp [coneDerivative, dx, dy]

def Segment.cell (γ : Segment) : ChartCell where
  parametrization := γ.parametrization
  a := 0
  c := 0
  b := 1
  d := 1

def Segment.coordinates (γ : Segment) (t : ℝ) : Plane := (γ.x t, γ.y t)
def Segment.velocity (γ : Segment) (t : ℝ) : Plane := (γ.vx t, γ.vy t)
def Segment.coefficient (γ : Segment) (t : ℝ) : ℝ :=
  EdgeParametrization.connection (γ.coordinates t) (γ.velocity t)

theorem Segment.coordinates_hasDerivAt (γ : Segment) (t : ℝ) :
    HasDerivAt γ.coordinates (γ.velocity t) t :=
  (γ.hx t).prodMk (γ.hy t)

theorem Segment.velocity_continuous (γ : Segment) : Continuous γ.velocity := by
  exact (continuous_iff_continuousAt.mpr (fun t => (γ.hvx t).continuousAt)).prodMk
    (continuous_iff_continuousAt.mpr (fun t => (γ.hvy t).continuousAt))

def Segment.edge (γ : Segment) : GeometricEdge where
  chart := false
  coordinates := γ.coordinates
  velocity := γ.velocity
  derivative := γ.coordinates_hasDerivAt
  velocityContinuous := γ.velocity_continuous
  frameAngle := fun _ => 0
  angularVelocity := fun _ => 0
  angleDerivative := fun t => hasDerivAt_const t 0
  angularContinuous := continuous_const

theorem Segment.edge_coefficient (γ : Segment) (t : ℝ) :
    γ.edge.coefficient t = γ.coefficient t := by
  simp [Segment.edge, GeometricEdge.coefficient, Segment.coefficient]

theorem Segment.coefficient_continuous (γ : Segment) : Continuous γ.coefficient := by
  have h := GeometricChains.coefficient_continuous γ.edge
  have heq : γ.edge.coefficient = γ.coefficient := by
    funext t
    exact γ.edge_coefficient t
  rw [heq] at h
  exact h

/-- Both radial sides have identically zero source-connection coefficient. -/
theorem Segment.radial_coefficient_zero (γ : Segment) (z : Plane) :
    γ.parametrization.pulledP z = 0 := by
  simp [Segment.parametrization, Parametrization.pulledP, Parametrization.Ns,
    coneFunction, mul_assoc, mul_comm, mul_left_comm]

theorem Segment.outer_coefficient (γ : Segment) (t : ℝ) :
    γ.parametrization.pulledQ (1,t) = γ.coefficient t := by
  simp [Segment.parametrization, Parametrization.pulledQ, Parametrization.Nt,
    Parametrization.D, coneFunction, Segment.coefficient, Segment.coordinates,
    Segment.velocity, EdgeParametrization.connection]

theorem Segment.center_coefficient_zero (γ : Segment) (t : ℝ) :
    γ.parametrization.pulledQ (0,t) = 0 := by
  simp [Segment.parametrization, Parametrization.pulledQ, Parametrization.Nt, coneFunction]

/-- The cone's actual outer curve is the supplied segment, not a replacement path. -/
theorem Segment.cone_outer_curve (γ : Segment) (t : ℝ) :
    EdgeParametrization.curve γ.parametrization 0 0 1 1 1 t = γ.coordinates t := by
  simp [EdgeParametrization.curve, EdgeParametrization.edgePoint,
    Segment.parametrization, coneFunction, Segment.coordinates]

/-- The actual signed area density of the constructed radial spanning cell. -/
theorem Segment.cone_area_density (γ : Segment) (s t : ℝ) :
    γ.parametrization.signedAreaDensity (s,t) =
      4*s*(γ.x t*γ.vy t-γ.vx t*γ.y t) /
        (1+(s*γ.x t)^2+(s*γ.y t)^2)^2 := by
  simp only [Segment.parametrization, Parametrization.signedAreaDensity,
    Parametrization.jacobian, Parametrization.D, coneFunction]
  ring

/-- Existing Green/Stokes derives the segment integral from the actual cone area. -/
theorem Segment.integral_eq_half_area (γ : Segment) :
    (∫ t in (0:ℝ)..1, γ.coefficient t) = γ.cell.area / 2 := by
  have h := γ.parametrization.area_stokes 0 0 1 1
  simpa only [boundary, γ.radial_coefficient_zero, γ.outer_coefficient,
    γ.center_coefficient_zero, intervalIntegral.integral_zero, zero_add, sub_zero,
    Segment.cell, ChartCell.area] using h

/-- The global-jet special case enters the interval-only C¹ theorem without new assumptions. -/
def Segment.toInterval (γ : Segment) : IntervalConeAdmission.Segment where
  coordinates := γ.coordinates
  velocity := γ.velocity
  derivative := fun t _ => (γ.coordinates_hasDerivAt t).hasDerivWithinAt
  velocityContinuous := γ.velocity_continuous.continuousOn

theorem Segment.toInterval_coefficient (γ : Segment) :
    γ.toInterval.coefficient = γ.coefficient := rfl

/-- The two independently geometric integration orders agree, derived via FTC and Green. -/
theorem Segment.toInterval_area (γ : Segment) : γ.toInterval.area = γ.cell.area := by
  have hgreen := γ.integral_eq_half_area
  have hradial := γ.toInterval.integral_eq_half_area
  rw [γ.toInterval_coefficient] at hradial
  linarith

end
end LinkedTower.ConeAdmission
