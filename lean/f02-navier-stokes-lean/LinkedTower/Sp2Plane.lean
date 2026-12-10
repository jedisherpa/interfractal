import LinkedTower.Sp2Reduction
import LinkedTower.FrameConnection

/-! Reuse the actual normalized complex-plane frame in every oriented quaternionic plane. -/
namespace LinkedTower.Sp2Transfer
open LinkedTower.Hopf LinkedTower.PhaseFrameConnection LinkedTower.GeometricChains
open LinkedTower.AreaStokes
open scoped Matrix
noncomputable section

def planeMatrix (u : Q) : Mat := !![1,0;0,u]

def planeUnitary (u : Q) (hu : Quaternion.normSq u = 1) : Sp2 where
  matrix := planeMatrix u
  left_unitary := by
    apply Matrix.ext
    intro i j
    fin_cases i <;> fin_cases j <;>
      simp [planeMatrix, Matrix.mul_apply, Fin.sum_univ_two, unit_star_mul u hu]
  right_unitary := by
    apply Matrix.ext
    intro i j
    fin_cases i <;> fin_cases j <;>
      simp [planeMatrix, Matrix.mul_apply, Fin.sum_univ_two, unit_mul_star u hu]

theorem plane_axis_factor (u v : Q) (hu : Quaternion.normSq u = 1) :
    u * GreatSphere.axis u v = v := by
  rw [GreatSphere.axis, ← mul_assoc, unit_mul_star u hu, one_mul]

theorem plane_factorization (u v : Q) (hu : Quaternion.normSq u = 1) (s t : ℝ) :
    GreatSphere.planePoint u v s t = u * (s • (1:Q) + t • GreatSphere.axis u v) := by
  simp [GreatSphere.planePoint, mul_add, plane_axis_factor u v hu]

def affinePlaneFrame (u v : Q) (z : Plane) : Q × Q :=
  (FrameConnection.radius z • (1:Q),
    FrameConnection.radius z • GreatSphere.planePoint u v z.1 z.2)

/-- A genuine constant Sp(2) action identifies the actual affine plane frames. -/
theorem planeFrame_transfer (u v : Q) (hu : Quaternion.normSq u = 1) (z : Plane) :
    pairAction (planeUnitary u hu) (localFrame (GreatSphere.axis u v) false z) =
      affinePlaneFrame u v z := by
  apply Prod.ext
  · simp [pairAction, planeUnitary, planeMatrix, column, localFrame, affinePlaneFrame,
      FrameConnection.radius, denominator, Matrix.mul_apply, Fin.sum_univ_two]
  · simp [pairAction, planeUnitary, planeMatrix, column, localFrame, affinePlaneFrame,
      FrameConnection.radius, denominator, Matrix.mul_apply, Fin.sum_univ_two,
      plane_factorization u v hu]
    rw [← smul_add, mul_smul_comm]

/-- The normalized arbitrary-plane connection is inherited from the already
verified complex-plane frame, with the actual derivative and source axis. -/
theorem arbitrary_plane_connection (u v : Q) (hu : Quaternion.normSq u = 1)
    (hv : Quaternion.normSq v = 1) (huv : LinkedTower.Curvature.inner u v = 0)
    (z : ℝ → Plane) (dz : Plane) (t : ℝ) (hz : HasDerivAt z dz t) :
    pairing (affinePlaneFrame u v (z t)) (deriv (fun s => affinePlaneFrame u v (z s)) t) =
      EdgeParametrization.connection (z t) dz • GreatSphere.axis u v := by
  have haxisRe : (GreatSphere.axis u v).re = 0 := (GreatSphere.axis_real u v).trans huv
  have haxisNorm := GreatSphere.axis_unit u v hu hv
  have hlocal := FrameConnection.localFrame_hasDerivAt (GreatSphere.axis u v) false z dz t hz
  have h := actual_connection_preserved (planeUnitary u hu)
    (fun s => localFrame (GreatSphere.axis u v) false (z s))
    (FrameConnection.localFrameVelocity (GreatSphere.axis u v) false (z t) dz) t hlocal
  simp_rw [planeFrame_transfer u v hu] at h
  rw [h]
  exact FrameConnection.localFrame_pairing (GreatSphere.axis u v) haxisRe haxisNorm false (z t) dz

theorem affinePlaneFrame_hasDerivAt (u v : Q) (hu : Quaternion.normSq u = 1)
    (z : ℝ → Plane) (dz : Plane) (t : ℝ) (hz : HasDerivAt z dz t) :
    HasDerivAt (fun s => affinePlaneFrame u v (z s))
      (pairAction (planeUnitary u hu)
        (FrameConnection.localFrameVelocity (GreatSphere.axis u v) false (z t) dz)) t := by
  have h := pairAction_hasDerivAt (planeUnitary u hu)
    (fun s => localFrame (GreatSphere.axis u v) false (z s))
    (FrameConnection.localFrameVelocity (GreatSphere.axis u v) false (z t) dz) t
    (FrameConnection.localFrame_hasDerivAt (GreatSphere.axis u v) false z dz t hz)
  simpa only [planeFrame_transfer u v hu] using h

/-- The genuine Hopf projection of the actual normalized affine plane frame. -/
theorem affinePlaneFrame_projection (u v : Q) (hu : Quaternion.normSq u = 1)
    (hv : Quaternion.normSq v = 1) (huv : LinkedTower.Curvature.inner u v = 0) (z : Plane) :
    projection (affinePlaneFrame u v z) =
      (sphere1 z • star u + sphere2 z • star v, sphere0 z) := by
  have hr := FrameConnection.radius_squared z
  have hnorm := GreatSphere.plane_norm u v z.1 z.2 hu hv huv
  have hx : Hopf.x (affinePlaneFrame u v z).1 (affinePlaneFrame u v z).2 =
      (2 * FrameConnection.radius z ^ 2) • star (GreatSphere.planePoint u v z.1 z.2) := by
    simp [Hopf.x, affinePlaneFrame, smul_smul]
    congr 1
    ring
  apply Prod.ext
  · change Hopf.x _ _ = _
    rw [hx, hr]
    ext <;> simp [GreatSphere.planePoint, sphere1, sphere2, AreaStokes.P, AreaStokes.Q,
      smul_eq_mul] <;> ring
  · change Hopf.z _ _ = _
    simp only [Hopf.z, affinePlaneFrame, Quaternion.normSq_smul, map_one, mul_one]
    rw [hnorm, hr]
    unfold sphere0
    field_simp [denominator_nonzero z]
    simp [denominator]
    ring

def transferredFrame (U : Sp2) (u v : Q) (z : Plane) : Q × Q :=
  pairAction (adjoint U) (affinePlaneFrame u v z)

theorem transferredFrame_projection (U : Sp2) (b0 b1 b2 : Base) (u v : Q)
    (h0 : baseAction U b0 = northPole)
    (h1 : baseAction U b1 = (star u,0)) (h2 : baseAction U b2 = (star v,0))
    (hu : Quaternion.normSq u = 1) (hv : Quaternion.normSq v = 1)
    (huv : LinkedTower.Curvature.inner u v = 0) (z : Plane) :
    projection (transferredFrame U u v z) =
      sphere0 z • b0 + sphere1 z • b1 + sphere2 z • b2 := by
  rw [transferredFrame, hopf_equivariance, affinePlaneFrame_projection u v hu hv huv]
  have hs := transferred_span U b0 b1 b2 u v h0 h1 h2 (sphere0 z) (sphere1 z) (sphere2 z)
  have ht : (sphere1 z • star u + sphere2 z • star v, sphere0 z) =
      (star (sphere1 z • u + sphere2 z • v), sphere0 z) := by simp
  rw [ht, ← hs, baseAction_adjoint_left]

theorem transferredFrame_hasDerivAt (U : Sp2) (u v : Q) (hu : Quaternion.normSq u = 1)
    (z : ℝ → Plane) (dz : Plane) (t : ℝ) (hz : HasDerivAt z dz t) :
    HasDerivAt (fun s => transferredFrame U u v (z s))
      (pairAction (adjoint U) (pairAction (planeUnitary u hu)
        (FrameConnection.localFrameVelocity (GreatSphere.axis u v) false (z t) dz))) t :=
  pairAction_hasDerivAt (adjoint U) _ _ t (affinePlaneFrame_hasDerivAt u v hu z dz t hz)

theorem transferredFrame_connection (U : Sp2) (u v : Q) (hu : Quaternion.normSq u = 1)
    (hv : Quaternion.normSq v = 1) (huv : LinkedTower.Curvature.inner u v = 0)
    (z : ℝ → Plane) (dz : Plane) (t : ℝ) (hz : HasDerivAt z dz t) :
    pairing (transferredFrame U u v (z t))
      (deriv (fun s => transferredFrame U u v (z s)) t) =
      EdgeParametrization.connection (z t) dz • GreatSphere.axis u v := by
  have hd := affinePlaneFrame_hasDerivAt u v hu z dz t hz
  have hc := arbitrary_plane_connection u v hu hv huv z dz t hz
  rw [hd.deriv] at hc
  exact (actual_connection_preserved (adjoint U) _ _ t hd).trans hc

theorem transferredFrame_unit (U : Sp2) (u v : Q) (hu : Quaternion.normSq u = 1)
    (hv : Quaternion.normSq v = 1) (huv : LinkedTower.Curvature.inner u v = 0) (z : Plane) :
    pairNormSq (transferredFrame U u v z) = 1 := by
  rw [transferredFrame, pairAction_normSq, ← planeFrame_transfer u v hu, pairAction_normSq]
  exact localFrame_unit (GreatSphere.axis u v) ((GreatSphere.axis_real u v).trans huv)
    (GreatSphere.axis_unit u v hu hv) false z

end
end LinkedTower.Sp2Transfer
