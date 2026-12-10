import LinkedTower.CompleteAreaHolonomy

/-!
# A concrete great-circle journey

The actual quaternion pair `(cos(t/2), sin(t/2))` is normalized, projects to
the great circle `(sin t, cos t)` in the real-quaternion/z plane, and satisfies
the actual Hopf horizontal derivative pairing. One circuit changes its sign;
two restore it. The parameterized base loop is also supplied to the public
area-holonomy theorem below. No numerical approximation is used.
-/
namespace LinkedTower.GreatCircleExample
open LinkedTower.Hopf LinkedTower.Sp2Transfer LinkedTower.GeometricChains
open LinkedTower.PhaseFrameConnection LinkedTower.GreatSphereFrame
open LinkedTower.CompleteAreaHolonomy
noncomputable section

/-- Real quaternions are written as real scalar multiples of the identity. -/
def lift (t : ℝ) : Q × Q :=
  (Real.cos (t / 2) • (1 : Q), Real.sin (t / 2) • (1 : Q))

def liftVelocity (t : ℝ) : Q × Q :=
  ((-Real.sin (t / 2) / 2) • (1 : Q), (Real.cos (t / 2) / 2) • (1 : Q))

def baseCircle (t : ℝ) : Base := (Real.sin t • (1 : Q), Real.cos t)

theorem lift_normalized (t : ℝ) : pairNormSq (lift t) = 1 := by
  simp only [pairNormSq, lift, Quaternion.normSq_smul, map_one, mul_one]
  nlinarith [Real.sin_sq_add_cos_sq (t / 2)]

theorem lift_hasDerivAt (t : ℝ) : HasDerivAt lift (liftVelocity t) t := by
  have h : HasDerivAt (fun s : ℝ => s / 2) (1 / 2) t := by
    simpa using (hasDerivAt_id t).div_const 2
  have hc := h.cos
  have hs := h.sin
  change HasDerivAt (fun s : ℝ =>
    (Real.cos (s / 2) • (1 : Q), Real.sin (s / 2) • (1 : Q))) _ t
  simpa [liftVelocity, div_eq_mul_inv] using
    (hc.smul_const (1 : Q)).prodMk (hs.smul_const (1 : Q))

theorem lift_deriv (t : ℝ) : deriv lift t = liftVelocity t :=
  (lift_hasDerivAt t).deriv

theorem lift_horizontal (t : ℝ) : pairing (lift t) (deriv lift t) = 0 := by
  rw [lift_deriv]
  simp [pairing, lift, liftVelocity, smul_smul, ← add_smul]
  ring

theorem lift_projection (t : ℝ) : projection (lift t) = baseCircle t := by
  have ht : 2 * (t / 2) = t := by ring
  have hs := Real.sin_two_mul (t / 2)
  have hc := Real.cos_two_mul' (t / 2)
  rw [ht] at hs hc
  apply Prod.ext
  · simp only [projection, lift, baseCircle, Hopf.x, Quaternion.star_smul,
      star_one, mul_smul_comm, mul_one, smul_smul]
    congr 1
    nlinarith [hs]
  · simp only [projection, lift, baseCircle, Hopf.z, Quaternion.normSq_smul,
      map_one, mul_one]
    nlinarith [hc]

theorem lift_start : lift 0 = (1, 0) := by simp [lift]

theorem lift_south : lift Real.pi = (0, 1) := by
  simp [lift, Real.cos_pi_div_two, Real.sin_pi_div_two]

theorem lift_one_circuit : lift (2 * Real.pi) = (-1, 0) := by
  simp [lift, Real.cos_pi, Real.sin_pi]

theorem lift_two_circuits : lift (4 * Real.pi) = (1, 0) := by
  have h : 4 * Real.pi / 2 = 2 * Real.pi := by ring
  simp [lift, h, Real.cos_two_pi, Real.sin_two_pi]

theorem one_circuit_multiplier : lift (2 * Real.pi) = frameRight (lift 0) (-1) := by
  rw [lift_one_circuit, lift_start]
  simp [frameRight]

theorem one_circuit_multiplier_iff (g : Q) :
    lift (2 * Real.pi) = frameRight (lift 0) g ↔ g = -1 := by
  rw [lift_one_circuit, lift_start]
  simp [frameRight, eq_comm]

theorem two_circuits_restore : lift (4 * Real.pi) = lift 0 := by
  rw [lift_two_circuits, lift_start]

theorem one_circuit_changes_pair : lift (2 * Real.pi) ≠ lift 0 := by
  rw [lift_one_circuit, lift_start]
  intro h
  have he := congrArg (fun p : Q × Q => p.1.re) h
  norm_num at he

theorem base_closed : baseCircle (2 * Real.pi) = baseCircle 0 := by
  simp [baseCircle, Real.sin_two_pi, Real.cos_two_pi]

/-- The ordered north, real-quaternion, and imaginary-i directions specify
the oriented great two-sphere containing the entire circle. -/
def sphere : OrientedFrame where
  frame := ![((0 : Q), (1 : ℝ)), ((1 : Q), (0 : ℝ)), (qi, (0 : ℝ))]
  orthonormal := by
    intro i j
    fin_cases i <;> fin_cases j <;>
      norm_num [baseInner, LinkedTower.Curvature.inner, qi]

theorem base_in_sphere (t : ℝ) : baseCircle t ∈ Set.range sphere.embed := by
  refine ⟨![Real.cos t, Real.sin t, 0], ?_⟩
  simp [OrientedFrame.embed, frameMap, sphere, baseCircle]

theorem base_unit (t : ℝ) : baseNormSq (baseCircle t) = 1 := by
  simp [baseCircle, baseNormSq, Quaternion.normSq_smul]

def baseVelocity (t : ℝ) : Base := (Real.cos t • (1 : Q), -Real.sin t)

theorem base_hasDerivAt (t : ℝ) : HasDerivAt baseCircle (baseVelocity t) t := by
  exact ((Real.hasDerivAt_sin t).smul_const (1 : Q)).prodMk (Real.hasDerivAt_cos t)

/-- Reparameterize one full circle onto the public theorem's interval [0,1]. -/
def loopPoint (s : ℝ) : Base := baseCircle (2 * Real.pi * s)

def loopVelocity (s : ℝ) : Base := (2 * Real.pi) • baseVelocity (2 * Real.pi * s)

theorem loop_hasDerivAt (s : ℝ) : HasDerivAt loopPoint (loopVelocity s) s := by
  change HasDerivAt (fun t => baseCircle (2 * Real.pi * t)) _ s
  simpa [loopVelocity, Function.comp_def] using
    (base_hasDerivAt (2 * Real.pi * s)).scomp s
      ((hasDerivAt_id s).const_mul (2 * Real.pi))

theorem loop_velocity_continuous : Continuous loopVelocity := by
  unfold loopVelocity baseVelocity
  fun_prop

def segment : AmbientLoop.Segment sphere where
  point := loopPoint
  velocity := loopVelocity
  derivative := fun t _ => (loop_hasDerivAt t).hasDerivWithinAt
  velocityContinuous := loop_velocity_continuous.continuousOn
  unit := fun t _ => base_unit (2 * Real.pi * t)
  inPlane := fun t _ => base_in_sphere (2 * Real.pi * t)

/-- A concrete one-piece closed ambient loop accepted by `complete_area_holonomy`. -/
def loop : AmbientLoop.Loop sphere 0 where
  pieces := fun _ => segment
  closed := by
    intro i
    simpa [segment, loopPoint] using base_closed

theorem loop_lift_projection (s : ℝ) :
    projection (lift (2 * Real.pi * s)) = (loop.pieces 0).point s :=
  lift_projection (2 * Real.pi * s)

/-- The actual horizontal equation remains true after reparameterization
onto the public loop interval, including the derivative scaling factor. -/
theorem loop_lift_horizontal (s : ℝ) :
    pairing (lift (2 * Real.pi * s))
      (deriv (fun t => lift (2 * Real.pi * t)) s) = 0 := by
  have hd : HasDerivAt (fun t => lift (2 * Real.pi * t))
      ((2 * Real.pi) • liftVelocity (2 * Real.pi * s)) s := by
    simpa [Function.comp_def] using
      (lift_hasDerivAt (2 * Real.pi * s)).scomp s
        ((hasDerivAt_id s).const_mul (2 * Real.pi))
  rw [hd.deriv]
  have h := lift_horizontal (2 * Real.pi * s)
  rw [lift_deriv] at h
  change star (lift (2 * Real.pi * s)).1 *
      ((2 * Real.pi) • (liftVelocity (2 * Real.pi * s)).1) +
    star (lift (2 * Real.pi * s)).2 *
      ((2 * Real.pi) • (liftVelocity (2 * Real.pi * s)).2) = 0
  rw [mul_smul_comm, mul_smul_comm, ← smul_add]
  change (2 * Real.pi) • pairing (lift (2 * Real.pi * s))
    (liftVelocity (2 * Real.pi * s)) = 0
  rw [h, smul_zero]

/-- The public theorem instantiated with the actual great-circle input.
This statement supplies the fan's area formula and the comparison with each
admissible supplied C² chain. It does not evaluate the chosen fan's area. -/
theorem great_circle_area_holonomy :
    ∃ (C : SphereLoopData.FrameChoice (AmbientLoop.encodedLoop loop))
      (R : GreatSphereLoop.Reduction sphere C),
      C.transport R.axis (CircleTransport.unit_axis_square R.axis R.axis_pure R.axis_unit) =
        NormedSpace.exp ((-GreatSphereLoop.physicalArea sphere C / 2) • R.axis) ∧
      (∀ c : FreeAbelianGroup DuffyTriangle.Triangle,
        TriangleChains.physicalBoundary sphere c = ambientBoundary loop →
        (∃ k : ℤ, PhysicalChainArea.physicalChainArea sphere c -
          GreatSphereLoop.physicalArea sphere C = 4 * Real.pi * k) ∧
        C.transport R.axis (CircleTransport.unit_axis_square R.axis R.axis_pure R.axis_unit) =
          NormedSpace.exp ((-PhysicalChainArea.physicalChainArea sphere c / 2) • R.axis)) := by
  obtain ⟨C, R, _hpure, _hunit, _hframe, _hprojection, _hjoin, _hconnection,
    _hhorizontal, _hboundary, _hfanjoin, harea, hchains, _hindependence⟩ :=
    complete_area_holonomy sphere loop
  exact ⟨C, R, harea, hchains⟩

end
end LinkedTower.GreatCircleExample
