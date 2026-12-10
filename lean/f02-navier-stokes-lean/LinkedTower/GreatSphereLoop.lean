import LinkedTower.ArbitraryLoopAdmission
import LinkedTower.GreatSphereFrame
import LinkedTower.AmbientLoop

/-!
# Global area–holonomy for arbitrary finite piecewise-C¹ loops on great spheres

The oriented three-frame and actual curve pieces are inputs. The proper chart,
spanning cones, quaternionic unitary reduction and circle axis are constructed.
The physical frame projects onto the original trace and has the proved Hopf
connection. Its ordered horizontal transport is the signed area exponential.
-/
namespace LinkedTower.GreatSphereLoop
open LinkedTower.Hopf LinkedTower.CircleTransport LinkedTower.AreaStokes
open LinkedTower.GeometricChains LinkedTower.SphereBasis LinkedTower.SphereLoopData
open LinkedTower.Sp2Transfer LinkedTower.GreatSphereFrame
open scoped Interval
noncomputable section

def carriedFrame {m : ℕ} {γ : SphereLoopData.Loop m} (F : OrientedFrame)
    (C : FrameChoice γ) : OrientedFrame :=
  rotated F C.center C.tangent C.centerUnit C.tangentUnit C.orthogonal

structure Reduction {m : ℕ} {γ : SphereLoopData.Loop m} (F : OrientedFrame)
    (C : FrameChoice γ) where
  U : Sp2
  u : Q
  v : Q
  north : baseAction U ((carriedFrame F C).frame 0) = northPole
  first : baseAction U ((carriedFrame F C).frame 1) = (star u,0)
  second : baseAction U ((carriedFrame F C).frame 2) = (star v,0)
  uUnit : Quaternion.normSq u = 1
  vUnit : Quaternion.normSq v = 1
  orthogonal : LinkedTower.Curvature.inner u v = 0

theorem exists_reduction {m : ℕ} {γ : SphereLoopData.Loop m} (F : OrientedFrame)
    (C : FrameChoice γ) : Nonempty (Reduction F C) := by
  let B := carriedFrame F C
  have hnorm (j : Fin 3) : baseNormSq (B.frame j) = 1 := by
    rw [← baseInner_self, B.orthonormal]
    simp
  obtain ⟨U,u,v,h0,h1,h2,hu,hv,huv⟩ := greatSphere_reduction
    (B.frame 0) (B.frame 1) (B.frame 2) (hnorm 0) (hnorm 1) (hnorm 2)
    (by simpa using B.orthonormal 0 1) (by simpa using B.orthonormal 0 2)
    (by simpa using B.orthonormal 1 2)
  exact ⟨⟨U,u,v,h0,h1,h2,hu,hv,huv⟩⟩

def chooseReduction {m : ℕ} {γ : SphereLoopData.Loop m} (F : OrientedFrame)
    (C : FrameChoice γ) : Reduction F C := Classical.choice (exists_reduction F C)

def Reduction.axis {m : ℕ} {γ : SphereLoopData.Loop m} {F : OrientedFrame}
    {C : FrameChoice γ} (R : Reduction F C) : Q := GreatSphere.axis R.u R.v

theorem Reduction.axis_pure {m : ℕ} {γ : SphereLoopData.Loop m} {F : OrientedFrame}
    {C : FrameChoice γ} (R : Reduction F C) : R.axis.re = 0 :=
  (GreatSphere.axis_real R.u R.v).trans R.orthogonal

theorem Reduction.axis_unit {m : ℕ} {γ : SphereLoopData.Loop m} {F : OrientedFrame}
    {C : FrameChoice γ} (R : Reduction F C) : Quaternion.normSq R.axis = 1 :=
  GreatSphere.axis_unit R.u R.v R.uUnit R.vUnit

def Reduction.frame {m : ℕ} {γ : SphereLoopData.Loop m} {F : OrientedFrame}
    {C : FrameChoice γ} (R : Reduction F C) (i : Fin (m+1)) (t : ℝ) : Q × Q :=
  transferredFrame R.U R.u R.v ((C.planarPiece i).coordinates t)

theorem Reduction.frame_unit {m : ℕ} {γ : SphereLoopData.Loop m} {F : OrientedFrame}
    {C : FrameChoice γ} (R : Reduction F C) (i : Fin (m+1)) (t : ℝ) :
    pairNormSq (R.frame i t) = 1 :=
  transferredFrame_unit R.U R.u R.v R.uUnit R.vUnit R.orthogonal _

/-- Every constructed physical frame lies over the original input point. -/
theorem Reduction.frame_projects {m : ℕ} {γ : SphereLoopData.Loop m} {F : OrientedFrame}
    {C : FrameChoice γ} (R : Reduction F C) (i : Fin (m+1)) (t : ℝ)
    (ht : t ∈ IntervalConeAdmission.parameterInterval) :
    projection (R.frame i t) = F.embed ((γ.pieces i).point t) := by
  rw [Reduction.frame, transferredFrame_projection R.U
    ((carriedFrame F C).frame 0) ((carriedFrame F C).frame 1) ((carriedFrame F C).frame 2)
    R.u R.v R.north R.first R.second R.uUnit R.vUnit R.orthogonal]
  change (carriedFrame F C).embed (sphereChart false ((C.planarPiece i).coordinates t)) = _
  rw [carriedFrame, rotated_embed, C.original_point i t ht]

theorem Reduction.frames_close {m : ℕ} {γ : SphereLoopData.Loop m} {F : OrientedFrame}
    {C : FrameChoice γ} (R : Reduction F C) (i : Fin (m+1)) :
    R.frame i 1 = R.frame (i+1) 0 :=
  congrArg (transferredFrame R.U R.u R.v) (C.chart_closed i)

theorem Reduction.frame_differentiable {m : ℕ} {γ : SphereLoopData.Loop m} {F : OrientedFrame}
    {C : FrameChoice γ} (R : Reduction F C) (i : Fin (m+1)) (t : ℝ)
    (ht : t ∈ Set.Ioo (0:ℝ) 1) : DifferentiableAt ℝ (R.frame i) t := by
  have hd := ((C.planarPiece i).derivative t ⟨ht.1.le,ht.2.le⟩).hasDerivAt
    (Icc_mem_nhds ht.1 ht.2)
  exact (transferredFrame_hasDerivAt R.U R.u R.v R.uUnit _ _ t hd).differentiableAt

/-- The full actual quaternionic connection is the coefficient driving transport. -/
theorem Reduction.frame_connection {m : ℕ} {γ : SphereLoopData.Loop m} {F : OrientedFrame}
    {C : FrameChoice γ} (R : Reduction F C) (i : Fin (m+1)) (t : ℝ)
    (ht : t ∈ Set.Ioo (0:ℝ) 1) :
    PhaseFrameConnection.pairing (R.frame i t) (deriv (R.frame i) t) =
      (C.planarPiece i).coefficient t • R.axis := by
  have hd := ((C.planarPiece i).derivative t ⟨ht.1.le,ht.2.le⟩).hasDerivAt
    (Icc_mem_nhds ht.1 ht.2)
  exact transferredFrame_connection R.U R.u R.v R.uUnit R.vUnit R.orthogonal _ _ t hd

/-- The actual lifted frame times the segment solution is horizontal. -/
theorem Reduction.horizontal_piece {m : ℕ} {γ : SphereLoopData.Loop m} {F : OrientedFrame}
    {C : FrameChoice γ} (R : Reduction F C) (i : Fin (m+1)) (t : ℝ)
    (ht : t ∈ Set.Ioo (0:ℝ) 1) :
    PhaseFrameConnection.pairing
      (frameRight (R.frame i t) ((C.planarPiece i).transport R.axis t))
      (deriv (fun s => frameRight (R.frame i s) ((C.planarPiece i).transport R.axis s)) t) = 0 := by
  have hp := (R.frame_differentiable i t ht).hasDerivAt
  have hg := (C.planarPiece i).transport_hasDerivAt R.axis
    (unit_axis_square R.axis R.axis_pure R.axis_unit) t ⟨ht.1.le,ht.2.le⟩
  rw [(PhaseFrameConnection.frameRight_hasDerivAt _ _ _ _ t hp hg).deriv,
    PhaseFrameConnection.right_pairing _ _ _ _ (R.frame_unit i t), R.frame_connection i t ht]
  simp [neg_mul, mul_neg, mul_assoc]

def physicalCone {m : ℕ} {γ : SphereLoopData.Loop m} (F : OrientedFrame)
    (C : FrameChoice γ) (i : Fin (m+1)) (r t : ℝ) : Base :=
  sphereFrameMap (carriedFrame F C).frame ((C.planarPiece i).cone r t)

def physicalRadial {m : ℕ} {γ : SphereLoopData.Loop m} (F : OrientedFrame)
    (C : FrameChoice γ) (i : Fin (m+1)) (r t : ℝ) : Base :=
  sphereFrameDerivative (carriedFrame F C).frame ((C.planarPiece i).cone r t)
    ((C.planarPiece i).radialTangent t)

def physicalTime {m : ℕ} {γ : SphereLoopData.Loop m} (F : OrientedFrame)
    (C : FrameChoice γ) (i : Fin (m+1)) (r t : ℝ) : Base :=
  sphereFrameDerivative (carriedFrame F C).frame ((C.planarPiece i).cone r t)
    ((C.planarPiece i).timeTangent r t)

theorem physical_cone_recover {m : ℕ} {γ : SphereLoopData.Loop m} (F : OrientedFrame)
    (C : FrameChoice γ) (i : Fin (m+1)) (r t : ℝ) :
    physicalCone F C i r t = F.embed (C.sphereCone i r t) := by
  change (carriedFrame F C).embed (sphereChart false ((C.planarPiece i).cone r t)) = _
  rw [carriedFrame, rotated_embed]
  rfl

theorem physical_cone_unit {m : ℕ} {γ : SphereLoopData.Loop m} (F : OrientedFrame)
    (C : FrameChoice γ) (i : Fin (m+1)) (r t : ℝ) :
    baseNormSq (physicalCone F C i r t) = 1 := by
  change baseNormSq ((carriedFrame F C).embed
    (sphereChart false ((C.planarPiece i).cone r t))) = 1
  rw [OrientedFrame.embed_norm]
  simpa [dot, pow_two] using sphereChart_unit false ((C.planarPiece i).cone r t)

theorem physical_radial_join {m : ℕ} {γ : SphereLoopData.Loop m} (F : OrientedFrame)
    (C : FrameChoice γ) (i : Fin (m+1)) (r : ℝ) :
    physicalCone F C i (1-r) 1 = physicalCone F C (i+1) (1-r) 0 := by
  rw [physical_cone_recover, physical_cone_recover, C.cone_radial_join]

theorem physical_radial_derivative {m : ℕ} {γ : SphereLoopData.Loop m} (F : OrientedFrame)
    (C : FrameChoice γ) (i : Fin (m+1)) (r t : ℝ) :
    HasDerivAt (fun s => physicalCone F C i s t) (physicalRadial F C i r t) r :=
  (sphereFrame_hasFDerivAt _ _).comp_hasDerivAt r ((C.planarPiece i).cone_radial_derivative r t)

theorem physical_time_derivative {m : ℕ} {γ : SphereLoopData.Loop m} (F : OrientedFrame)
    (C : FrameChoice γ) (i : Fin (m+1)) (r t : ℝ)
    (ht : t ∈ IntervalConeAdmission.parameterInterval) :
    HasDerivWithinAt (physicalCone F C i r) (physicalTime F C i r t)
      IntervalConeAdmission.parameterInterval t :=
  (sphereFrame_hasFDerivAt _ _).comp_hasDerivWithinAt t
    ((C.planarPiece i).cone_time_derivative r t ht)

theorem physical_cone_boundary {m : ℕ} {γ : SphereLoopData.Loop m} (F : OrientedFrame)
    (C : FrameChoice γ) (i : Fin (m+1)) (t : ℝ)
    (ht : t ∈ IntervalConeAdmission.parameterInterval) :
    physicalCone F C i 1 t = F.embed ((γ.pieces i).point t) := by
  change (carriedFrame F C).embed
    (sphereChart false ((C.planarPiece i).cone 1 t)) = _
  rw [carriedFrame, rotated_embed, IntervalConeAdmission.Segment.cone_outer,
    C.original_point i t ht]

/-- Signed area measured in the original retained orientation, with actual tangents. -/
def physicalDensity {m : ℕ} {γ : SphereLoopData.Loop m} (F : OrientedFrame)
    (C : FrameChoice γ) (i : Fin (m+1)) (r t : ℝ) : ℝ :=
  signedSphereDensity F.frame (physicalCone F C i r t)
    (physicalRadial F C i r t) (physicalTime F C i r t)

theorem physical_density_eq {m : ℕ} {γ : SphereLoopData.Loop m} (F : OrientedFrame)
    (C : FrameChoice γ) (i : Fin (m+1)) (r t : ℝ) :
    physicalDensity F C i r t = (C.planarPiece i).signedDensity r t := by
  let z := (C.planarPiece i).cone r t
  let v := (C.planarPiece i).radialTangent t
  let w := (C.planarPiece i).timeTangent r t
  change signedSphereDensity F.frame
    ((carriedFrame F C).embed ![sphere0 z,sphere1 z,sphere2 z])
    ((carriedFrame F C).embed ![dSphere0 z v,dSphere1 z v,dSphere2 z v])
    ((carriedFrame F C).embed ![dSphere0 z w,dSphere1 z w,dSphere2 z w]) = _
  simp_rw [carriedFrame, rotated_embed]
  rw [recover_signedDensity F C.center C.tangent _ _ _
    C.centerUnit C.tangentUnit C.orthogonal, ← triple_eq_dot, stereographic_signed_density]
  rfl

def physicalCellArea {m : ℕ} {γ : SphereLoopData.Loop m} (F : OrientedFrame)
    (C : FrameChoice γ) (i : Fin (m+1)) : ℝ :=
  ∫ t in (0:ℝ)..1, ∫ r in (0:ℝ)..1, physicalDensity F C i r t

theorem physical_cell_area_eq {m : ℕ} {γ : SphereLoopData.Loop m} (F : OrientedFrame)
    (C : FrameChoice γ) (i : Fin (m+1)) :
    physicalCellArea F C i = (C.planarPiece i).area := by
  simp only [physicalCellArea, physical_density_eq, IntervalConeAdmission.Segment.area]

def physicalArea {m : ℕ} {γ : SphereLoopData.Loop m} (F : OrientedFrame)
    (C : FrameChoice γ) : ℝ := (List.ofFn (physicalCellArea F C)).sum

theorem physical_area_eq {m : ℕ} {γ : SphereLoopData.Loop m} (F : OrientedFrame)
    (C : FrameChoice γ) : physicalArea F C = C.area := by
  simp [physicalArea, physical_cell_area_eq, FrameChoice.area, IntervalConeAdmission.fanArea,
    FrameChoice.planarPieces, List.map_ofFn, Function.comp_def]

theorem Reduction.area_holonomy {m : ℕ} {γ : SphereLoopData.Loop m} {F : OrientedFrame}
    {C : FrameChoice γ} (R : Reduction F C) :
    C.transport R.axis (unit_axis_square R.axis R.axis_pure R.axis_unit) =
      NormedSpace.exp ((-physicalArea F C/2) • R.axis) := by
  rw [physical_area_eq]
  exact C.area_holonomy R.axis R.axis_pure R.axis_unit

/-- No omitted point, chart admission, unitary lift, axis or area identity is an input. -/
theorem arbitrary_great_sphere_area_holonomy {m : ℕ} (F : OrientedFrame)
    (γ : SphereLoopData.Loop m) :
    ∃ (C : FrameChoice γ) (R : Reduction F C),
      (∀ i t, t ∈ IntervalConeAdmission.parameterInterval →
        projection (R.frame i t) = F.embed ((γ.pieces i).point t)) ∧
      (∀ i, R.frame i 1 = R.frame (i+1) 0) ∧
      (∀ i t, t ∈ Set.Ioo (0:ℝ) 1 →
        PhaseFrameConnection.pairing (R.frame i t) (deriv (R.frame i) t) =
          (C.planarPiece i).coefficient t • R.axis) ∧
      C.transport R.axis (unit_axis_square R.axis R.axis_pure R.axis_unit) =
        NormedSpace.exp ((-physicalArea F C/2) • R.axis) := by
  let C := chooseFrame γ
  let R := chooseReduction F C
  exact ⟨C,R,R.frame_projects,R.frames_close,R.frame_connection,R.area_holonomy⟩

/-- Ambient-input theorem: the given physical points, not a replacement curve,
are the projections of the constructed normalized local Hopf frames. -/
theorem ambient_great_sphere_area_holonomy {m : ℕ} (F : OrientedFrame)
    (γ : AmbientLoop.Loop F m) :
    ∃ (C : FrameChoice (AmbientLoop.encodedLoop γ)) (R : Reduction F C),
      (∀ i t, pairNormSq (R.frame i t) = 1) ∧
      (∀ i t, t ∈ IntervalConeAdmission.parameterInterval →
        projection (R.frame i t) = (γ.pieces i).point t) ∧
      (∀ i, R.frame i 1 = R.frame (i+1) 0) ∧
      (∀ i t, t ∈ Set.Ioo (0:ℝ) 1 →
        PhaseFrameConnection.pairing (R.frame i t) (deriv (R.frame i) t) =
          (C.planarPiece i).coefficient t • R.axis) ∧
      C.transport R.axis (unit_axis_square R.axis R.axis_pure R.axis_unit) =
        NormedSpace.exp ((-physicalArea F C/2) • R.axis) := by
  obtain ⟨C,R,hproj,hclose,hconn,harea⟩ :=
    arbitrary_great_sphere_area_holonomy F (AmbientLoop.encodedLoop γ)
  refine ⟨C,R,R.frame_unit,?_,hclose,hconn,harea⟩
  intro i t ht
  rw [hproj i t ht, AmbientLoop.encodedLoop_reconstruction γ i t ht]

end
end LinkedTower.GreatSphereLoop
