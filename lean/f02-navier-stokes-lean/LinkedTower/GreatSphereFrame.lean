import LinkedTower.SphereBasis
import LinkedTower.Sp2Area

/-!
# Oriented Euclidean three-frames inside the actual five-dimensional Hopf base

Embedding and change of coordinates preserve the actual inner product. Proper
rotations preserve the signed triple density in the original retained frame.
-/
namespace LinkedTower.GreatSphereFrame
open LinkedTower.Sp2Transfer LinkedTower.SphereBasis
noncomputable section

structure OrientedFrame where
  frame : Fin 3 → Base
  orthonormal : ∀ i j, baseInner (frame i) (frame j) = if i=j then 1 else 0

def OrientedFrame.embed (F : OrientedFrame) (c : Vec3) : Base := frameMap F.frame c

theorem baseInner_comm (v w : Base) : baseInner v w = baseInner w v := by
  simp [baseInner, LinkedTower.Curvature.inner]
  ring

theorem baseInner_add_left (a b c : Base) :
    baseInner (a+b) c = baseInner a c + baseInner b c := by
  rw [baseInner_comm, baseInner_add_right, baseInner_comm c a, baseInner_comm c b]

theorem baseInner_smul_left (r : ℝ) (a b : Base) :
    baseInner (r • a) b = r * baseInner a b := by
  rw [baseInner_comm, baseInner_smul_right, baseInner_comm]

theorem baseInner_self (v : Base) : baseInner v v = baseNormSq v := by
  simp [baseInner, baseNormSq, LinkedTower.Curvature.inner, Quaternion.normSq_def']
  ring

theorem OrientedFrame.embed_coordinates (F : OrientedFrame) (c : Vec3) (j : Fin 3) :
    baseInner (F.frame j) (F.embed c) = c j :=
  frameMap_coordinates F.frame F.orthonormal c j

theorem OrientedFrame.embed_add (F : OrientedFrame) (a b : Vec3) :
    F.embed (a+b) = F.embed a + F.embed b := by
  simp only [OrientedFrame.embed, frameMap, Pi.add_apply, add_smul]
  ac_rfl

theorem OrientedFrame.embed_smul (F : OrientedFrame) (r : ℝ) (a : Vec3) :
    F.embed (r • a) = r • F.embed a := by
  simp [OrientedFrame.embed, frameMap, smul_add, smul_smul]

theorem OrientedFrame.embed_inner (F : OrientedFrame) (a b : Vec3) :
    baseInner (F.embed a) (F.embed b) = dot a b := by
  change baseInner (a 0 • F.frame 0 + a 1 • F.frame 1 + a 2 • F.frame 2) (F.embed b) = _
  rw [baseInner_add_left, baseInner_add_left, baseInner_smul_left,
    baseInner_smul_left, baseInner_smul_left]
  simp [F.embed_coordinates, dot, Fin.sum_univ_succ, add_assoc]

theorem OrientedFrame.embed_norm (F : OrientedFrame) (a : Vec3) :
    baseNormSq (F.embed a) = dot a a := by
  rw [← baseInner_self, F.embed_inner]

theorem triple_eq_dot (a b c : Vec3) : triple a b c = dot a (cross b c) := by
  simp [triple, dot, cross, Fin.sum_univ_succ]
  ring

theorem OrientedFrame.embed_signedDensity (F : OrientedFrame) (a b c : Vec3) :
    signedSphereDensity F.frame (F.embed a) (F.embed b) (F.embed c) = dot a (cross b c) := by
  rw [OrientedFrame.embed, OrientedFrame.embed, OrientedFrame.embed,
    frameMap_signedDensity F.frame F.orthonormal, triple_eq_dot]

def combine (b0 b1 b2 a : Vec3) : Vec3 := a 0 • b0 + a 1 • b1 + a 2 • b2

/-- The universal determinant-product identity, proved in actual coordinates. -/
theorem triple_combine (b0 b1 b2 a b c : Vec3) :
    dot (combine b0 b1 b2 a) (cross (combine b0 b1 b2 b) (combine b0 b1 b2 c)) =
      dot b0 (cross b1 b2) * dot a (cross b c) := by
  simp [dot, cross, combine, Fin.sum_univ_succ]
  ring

theorem recover_triple (p u a b c : Vec3) (hp : dot p p = 1)
    (hu : dot u u = 1) (hpu : dot p u = 0) :
    dot (recover p u a) (cross (recover p u b) (recover p u c)) = dot a (cross b c) := by
  change dot (combine p u (cross p u) a)
    (cross (combine p u (cross p u) b) (combine p u (cross p u) c)) = _
  rw [triple_combine, oriented_volume, hp, hu, hpu]
  norm_num

/-- The third vector's sign is fixed by the cross product, not an unsigned plane choice. -/
def rotated (F : OrientedFrame) (p u : Vec3) (hp : dot p p = 1)
    (hu : dot u u = 1) (hpu : dot p u = 0) : OrientedFrame where
  frame := ![F.embed p,F.embed u,F.embed (cross p u)]
  orthonormal := by
    have hup : dot u p = 0 := by rw [dot_comm, hpu]
    have hcp : dot (cross p u) p = 0 := by rw [dot_comm, cross_left]
    have hcu : dot (cross p u) u = 0 := by rw [dot_comm, cross_right]
    have hcc : dot (cross p u) (cross p u) = 1 := by
      rw [cross_norm, hp, hu, hpu]
      norm_num
    intro i j
    fin_cases i <;> fin_cases j <;>
      simp [F.embed_inner, hp, hu, hpu, hup, hcp, hcu, hcc, cross_left, cross_right]

theorem rotated_orientation (F : OrientedFrame) (p u : Vec3) (hp : dot p p = 1)
    (hu : dot u u = 1) (hpu : dot p u = 0) :
    signedSphereDensity F.frame (F.embed p) (F.embed u) (F.embed (cross p u)) = 1 := by
  rw [F.embed_signedDensity, oriented_volume, hp, hu, hpu]
  norm_num

theorem embed_recover (F : OrientedFrame) (p u c : Vec3) :
    F.embed (recover p u c) =
      c 0 • F.embed p + c 1 • F.embed u + c 2 • F.embed (cross p u) := by
  rw [recover, F.embed_add, F.embed_add, F.embed_smul, F.embed_smul, F.embed_smul]

theorem rotated_embed (F : OrientedFrame) (p u c : Vec3) (hp : dot p p = 1)
    (hu : dot u u = 1) (hpu : dot p u = 0) :
    (rotated F p u hp hu hpu).embed c = F.embed (recover p u c) := by
  rw [embed_recover]
  rfl

/-- The reconstructed trace is exactly the original five-dimensional physical trace. -/
theorem recover_original_trace (F : OrientedFrame) (p u w : Vec3) (hp : dot p p = 1)
    (hu : dot u u = 1) (hpu : dot p u = 0) :
    (rotated F p u hp hu hpu).embed (coordinates p u w) = F.embed w := by
  rw [rotated_embed, recover_coordinates p u w hp hu hpu]

/-- Every position and tangent triple retains its signed density in the original frame. -/
theorem recover_signedDensity (F : OrientedFrame) (p u a b c : Vec3) (hp : dot p p = 1)
    (hu : dot u u = 1) (hpu : dot p u = 0) :
    signedSphereDensity F.frame (F.embed (recover p u a))
      (F.embed (recover p u b)) (F.embed (recover p u c)) = dot a (cross b c) := by
  rw [F.embed_signedDensity, recover_triple p u a b c hp hu hpu]

end
end LinkedTower.GreatSphereFrame
