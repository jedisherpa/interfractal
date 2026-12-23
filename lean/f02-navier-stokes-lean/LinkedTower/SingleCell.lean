import LinkedTower.GeometricChains

/-!
# Constructive admission of every actual parametrized chart cell

The strongest geometric certificate is inhabited using the four actual boundary
curves of any supplied ChartCell. The zero gauge here is a local, single-chart
choice; it does not choose a section on the whole sphere.
-/
namespace LinkedTower.SingleCell
open LinkedTower.Hopf LinkedTower.CircleTransport LinkedTower.GlobalAreaHolonomy
open LinkedTower.GeometricChains LinkedTower.AreaStokes
open scoped BigOperators Interval
noncomputable section

theorem curveVelocity_continuous (f : Parametrization) (a c b d : ℝ) (k : Fin 4) :
    Continuous (EdgeParametrization.curveVelocity f a c b d k) := by
  have hxs : Continuous f.xs := continuous_iff_continuousAt.mpr
    (fun z => (f.hxs z).continuousAt)
  have hxt : Continuous f.xt := continuous_iff_continuousAt.mpr
    (fun z => (f.hxt z).continuousAt)
  have hys : Continuous f.ys := continuous_iff_continuousAt.mpr
    (fun z => (f.hys z).continuousAt)
  have hyt : Continuous f.yt := continuous_iff_continuousAt.mpr
    (fun z => (f.hyt z).continuousAt)
  have he : Continuous (EdgeParametrization.edgePoint a c b d k) :=
    continuous_iff_continuousAt.mpr
      (fun t => (EdgeParametrization.edgePoint_hasDerivAt a c b d k t).continuousAt)
  unfold EdgeParametrization.curveVelocity
  simp_rw [EdgeParametrization.derivative_components_x,
    EdgeParametrization.derivative_components_y]
  exact ((continuous_const.mul (hxs.comp he)).add
      (continuous_const.mul (hxt.comp he))).prodMk
      ((continuous_const.mul (hys.comp he)).add (continuous_const.mul (hyt.comp he)))

/-- Four actual coordinate paths, with chain-rule velocities and zero local gauge. -/
def edges (c : ChartCell) (k : Fin 4) : GeometricEdge where
  chart := false
  coordinates := EdgeParametrization.curve c.parametrization c.a c.c c.b c.d k
  velocity := EdgeParametrization.curveVelocity c.parametrization c.a c.c c.b c.d k
  derivative := EdgeParametrization.curve_hasDerivAt c.parametrization c.a c.c c.b c.d k
  velocityContinuous := curveVelocity_continuous c.parametrization c.a c.c c.b c.d k
  frameAngle := fun _ => 0
  angularVelocity := fun _ => 0
  angleDerivative := fun t => hasDerivAt_const t 0
  angularContinuous := continuous_const

def outer : List (Fin 4 × Bool) := [(0,false),(1,false),(2,false),(3,false)]

theorem consecutive_coordinates (c : ChartCell) (k : Fin 4) :
    (edges c k).coordinates 1 = (edges c (EdgeParametrization.next k)).coordinates 0 := by
  simp only [edges, EdgeParametrization.curve_finish, EdgeParametrization.curve_start]

theorem consecutive_points (c : ChartCell) (k : Fin 4) :
    (edges c k).point 1 = (edges c (EdgeParametrization.next k)).point 0 := by
  exact congrArg (sphereChart false) (consecutive_coordinates c k)

theorem consecutive_frames (n : Q) (c : ChartCell) (k : Fin 4) :
    (edges c k).frame n 1 = (edges c (EdgeParametrization.next k)).frame n 0 := by
  change frameRight (localFrame n false ((edges c k).coordinates 1)) (phase n 0) =
    frameRight (localFrame n false ((edges c (EdgeParametrization.next k)).coordinates 0))
      (phase n 0)
  rw [consecutive_coordinates]

theorem closed_points (c : ChartCell) : closedPath (edges c) outer := by
  have h0 := consecutive_points c 0
  have h1 := consecutive_points c 1
  have h2 := consecutive_points c 2
  have h3 := consecutive_points c 3
  simp only [EdgeParametrization.next, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Matrix.cons_val_three] at h0 h1 h2 h3
  simp only [closedPath, consecutive, outer, orientedStart, orientedFinish, parameter,
    Bool.false_eq_true, ↓reduceIte, List.head?_cons, List.getLast?_cons,
    Option.map_some, Option.some.injEq]
  exact ⟨⟨h0,h1,h2, trivial⟩, h3.symm⟩

theorem closed_frames (n : Q) (c : ChartCell) : closedFrames n (edges c) outer := by
  have h0 := consecutive_frames n c 0
  have h1 := consecutive_frames n c 1
  have h2 := consecutive_frames n c 2
  have h3 := consecutive_frames n c 3
  simp only [EdgeParametrization.next, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Matrix.cons_val_three] at h0 h1 h2 h3
  simp only [closedFrames, consecutiveFrames, outer, frameStart, frameFinish, parameter,
    Bool.false_eq_true, ↓reduceIte, List.head?_cons, List.getLast?_cons,
    Option.map_some, Option.some.injEq]
  exact ⟨⟨h0,h1,h2,trivial⟩, h3.symm⟩

/-- A certificate built from the true normalized boundary of an arbitrary cell. -/
def certificate (n : Q) (c : ChartCell) :
    GeometricCertificate n (fun _ : Unit => c) (edges c) outer where
  edge := fun _ k => k
  reverse := fun _ _ => false
  chart := fun _ => false
  vertexAngle := fun _ _ => 0
  gaugeAngle := fun _ _ _ => 0
  gaugeDerivative := fun _ _ _ => 0
  startBranch := fun _ _ => 0
  endBranch := fun _ _ => 0
  gauge_hasDerivAt := fun _ _ t => hasDerivAt_const t 0
  gauge_continuous := fun _ _ => continuous_const
  differential_overlap := by
    intro f k t
    simpa only [orientedCoefficient, Bool.false_eq_true, ↓reduceIte,
      GeometricEdge.coefficient, edges, add_zero] using
      EdgeParametrization.localCoefficient_actual_connection c.parametrization c.a c.c c.b c.d k t
  start_angle := by intros; simp
  end_angle := by intros; simp
  path_matching := by intros; rfl
  frame_matching := by
    intros
    simp [edges, GeometricEdge.frame, parameter, phase_zero, frameRight]
  outer_closed := closed_points c
  outer_frames_closed := closed_frames n c
  incidence := by
    intro e
    fin_cases e <;> simp [boundaryCoefficient, orientedList, outer, directionSign]

theorem every_cell_admitted (n : Q) (c : ChartCell) :
    Nonempty (GeometricCertificate n (fun _ : Unit => c) (edges c) outer) :=
  ⟨certificate n c⟩

/-- The general global theorem specializes to the actual closed boundary of any cell. -/
theorem area_holonomy (n : Q) (hpure : n.re = 0) (hunit : Quaternion.normSq n = 1)
    (c : ChartCell) :
    geometricTransport n (unit_axis_square n hpure hunit) (edges c) outer =
      NormedSpace.exp ((-c.area / 2) • n) := by
  simpa [totalArea] using geometric_area_holonomy n hpure hunit
    (fun _ : Unit => c) (edges c) outer (certificate n c)

/-- Identity coordinates supply a concrete, fully instantiated derivative certificate. -/
def identityParametrization : Parametrization where
  x := Prod.fst
  y := Prod.snd
  xs := fun _ => 1
  xt := fun _ => 0
  ys := fun _ => 0
  yt := fun _ => 1
  Dx := fun _ => dx
  Dy := fun _ => dy
  Dxs := fun _ => 0
  Dxt := fun _ => 0
  Dys := fun _ => 0
  Dyt := fun _ => 0
  hx := fun _ => hasFDerivAt_fst
  hy := fun _ => hasFDerivAt_snd
  hxs := fun z => hasFDerivAt_const 1 z
  hxt := fun z => hasFDerivAt_const 0 z
  hys := fun z => hasFDerivAt_const 0 z
  hyt := fun z => hasFDerivAt_const 1 z
  x_s := by intros; rfl
  x_t := by intros; rfl
  y_s := by intros; rfl
  y_t := by intros; rfl
  mixed_x := by intros; rfl
  mixed_y := by intros; rfl

def unitSquare : ChartCell where
  parametrization := identityParametrization
  a := 0
  c := 0
  b := 1
  d := 1

theorem identity_area_density (z : Plane) :
    identityParametrization.signedAreaDensity z = areaDensity z := by
  simp [Parametrization.signedAreaDensity, Parametrization.jacobian,
    Parametrization.D, identityParametrization, areaDensity, denominator]

theorem unitSquare_area : unitSquare.area = sphericalArea 0 0 1 1 := by
  simp only [ChartCell.area, unitSquare, Parametrization.signedArea,
    identity_area_density, sphericalArea]

/-- This concrete admitted chain bounds a strictly positive patch of the unit sphere. -/
theorem unitSquare_area_positive : 0 < unitSquare.area := by
  have hden : ∀ t : ℝ, 2+t^2 ≠ 0 := fun t => ne_of_gt (by positivity)
  have hc : Continuous (fun t : ℝ => (1:ℝ)/(2+t^2)) :=
    continuous_const.div (continuous_const.add (continuous_id.pow 2)) hden
  have hi : 0 < ∫ t in (0:ℝ)..1, (1:ℝ)/(2+t^2) := by
    apply intervalIntegral.integral_pos (by norm_num) hc.continuousOn
    · intro t _
      positivity
    · exact ⟨0, by norm_num, by norm_num⟩
  have hright : (fun t : ℝ => AreaStokes.Q (1,t)) =
      (fun t : ℝ => (1:ℝ)/(2+t^2)) := by
    funext t
    norm_num [AreaStokes.Q, denominator]
  have htop : (fun t : ℝ => P (t,1)) =
      (fun t : ℝ => -((1:ℝ)/(2+t^2))) := by
    funext t
    dsimp [P, denominator]
    ring
  have hb : boundary P AreaStokes.Q 0 0 1 1 =
      2 * ∫ t in (0:ℝ)..1, (1:ℝ)/(2+t^2) := by
    unfold boundary
    rw [hright, htop, intervalIntegral.integral_neg]
    simp [P, AreaStokes.Q, denominator]
    ring
  have hs := rectangle_area_stokes 0 0 1 1
  rw [hb] at hs
  rw [unitSquare_area]
  linarith

theorem positive_area_certificate (n : Q) :
    0 < unitSquare.area ∧
      Nonempty (GeometricCertificate n (fun _ : Unit => unitSquare) (edges unitSquare) outer) :=
  ⟨unitSquare_area_positive, every_cell_admitted n unitSquare⟩

end
end LinkedTower.SingleCell
