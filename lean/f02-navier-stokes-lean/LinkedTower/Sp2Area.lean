import LinkedTower.Sp2Plane

/-! Explicit signed stereographic area in the carried ordered great-sphere frame. -/
namespace LinkedTower.Sp2Transfer
open LinkedTower.AreaStokes
noncomputable section

theorem baseInner_add_right (p v w : Base) :
    baseInner p (v+w) = baseInner p v + baseInner p w := by
  simp [baseInner, LinkedTower.Curvature.inner]
  ring

theorem baseInner_smul_right (p v : Base) (r : ℝ) : baseInner p (r • v) = r * baseInner p v := by
  simp [baseInner, LinkedTower.Curvature.inner, smul_eq_mul]
  ring

def frameMap (frame : Fin 3 → Base) (c : Fin 3 → ℝ) : Base :=
  c 0 • frame 0 + c 1 • frame 1 + c 2 • frame 2

theorem frameMap_coordinates (frame : Fin 3 → Base)
    (hf : ∀ i j, baseInner (frame i) (frame j) = if i=j then 1 else 0)
    (c : Fin 3 → ℝ) (j : Fin 3) : baseInner (frame j) (frameMap frame c) = c j := by
  fin_cases j <;> simp [frameMap, baseInner_add_right, baseInner_smul_right, hf]

def triple (p v w : Fin 3 → ℝ) : ℝ :=
  p 0 * (v 1*w 2-v 2*w 1) - p 1 * (v 0*w 2-v 2*w 0) + p 2 * (v 0*w 1-v 1*w 0)

theorem frameMap_signedDensity (frame : Fin 3 → Base)
    (hf : ∀ i j, baseInner (frame i) (frame j) = if i=j then 1 else 0)
    (p v w : Fin 3 → ℝ) :
    signedSphereDensity frame (frameMap frame p) (frameMap frame v) (frameMap frame w) =
      triple p v w := by
  simp only [signedSphereDensity, frameMap_coordinates frame hf, triple]

theorem stereographic_signed_density (z v w : Plane) :
    triple ![sphere0 z,sphere1 z,sphere2 z]
      ![dSphere0 z v,dSphere1 z v,dSphere2 z v]
      ![dSphere0 z w,dSphere1 z w,dSphere2 z w] =
      areaDensity z * (v.1*w.2-v.2*w.1) := by
  unfold triple
  simp [sphere0, sphere1, sphere2, dSphere0, dSphere1, dSphere2,
    dQ, dP, dDenominator, AreaStokes.P, AreaStokes.Q, dx, dy, areaDensity, smul_eq_mul]
  field_simp [denominator_nonzero z]
  simp [denominator]
  ring

def sphereFrameMap (frame : Fin 3 → Base) (z : Plane) : Base :=
  frameMap frame ![sphere0 z,sphere1 z,sphere2 z]

def sphereFrameDerivative (frame : Fin 3 → Base) (z : Plane) : Plane →L[ℝ] Base :=
  (dSphere0 z).smulRight (frame 0) + (dSphere1 z).smulRight (frame 1) +
    (dSphere2 z).smulRight (frame 2)

theorem sphereFrame_hasFDerivAt (frame : Fin 3 → Base) (z : Plane) :
    HasFDerivAt (sphereFrameMap frame) (sphereFrameDerivative frame z) z := by
  exact ((hasFDerivAt_sphere0 z).smul_const (frame 0)).add
    ((hasFDerivAt_sphere1 z).smul_const (frame 1)) |>.add
      ((hasFDerivAt_sphere2 z).smul_const (frame 2))

theorem sphereFrame_signed_density (frame : Fin 3 → Base)
    (hf : ∀ i j, baseInner (frame i) (frame j) = if i=j then 1 else 0)
    (z v w : Plane) :
    signedSphereDensity frame (sphereFrameMap frame z)
      (sphereFrameDerivative frame z v) (sphereFrameDerivative frame z w) =
      areaDensity z * (v.1*w.2-v.2*w.1) := by
  change signedSphereDensity frame (frameMap frame ![sphere0 z,sphere1 z,sphere2 z])
    (frameMap frame ![dSphere0 z v,dSphere1 z v,dSphere2 z v])
    (frameMap frame ![dSphere0 z w,dSphere1 z w,dSphere2 z w]) = _
  rw [frameMap_signedDensity frame hf, stereographic_signed_density]

end
end LinkedTower.Sp2Transfer
