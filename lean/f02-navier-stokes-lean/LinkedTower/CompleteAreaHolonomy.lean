import LinkedTower.GreatSphereLoop
import LinkedTower.RotatedChains
import LinkedTower.LoopBoundaryCharacter

/-! Complete great-sphere area–holonomy: original interval-C¹ loop admission,
actual Sp(2) transfer, and the area of every smooth integer spanning chain.
The cone-to-chain congruence is proved from their actual shared boundary.
No C¹ cone is assumed to be a C² triangle. -/
namespace LinkedTower.CompleteAreaHolonomy
open LinkedTower.Hopf LinkedTower.CircleTransport LinkedTower.SphereLoopData
open LinkedTower.GeometricChains
open LinkedTower.Sp2Transfer
open LinkedTower.GreatSphereFrame LinkedTower.GreatSphereLoop
open LinkedTower.DuffyTriangle LinkedTower.TriangleChains LinkedTower.ChainQuantization
open LinkedTower.CellularCancellation LinkedTower.TraceTransport LinkedTower.CircleScalars
open LinkedTower.RotatedChains LinkedTower.LoopBoundaryCharacter
open scoped BigOperators
noncomputable section

/-- The supplied chain is rotated into the loop's derived proper chart coordinates;
its boundary character is the actual loop character, with all links retained. -/
theorem chain_area_congr_cone {m : ℕ} {γ : SphereLoopData.Loop m}
    (C : FrameChoice γ) (c : FreeAbelianGroup Triangle)
    (hb : TriangleChains.boundary c=loopBoundary γ) :
    ∃k:ℤ,chainArea Triangle.area c-C.area=4*Real.pi*k := by
  let d := rotatedChain C.center C.tangent C.centerUnit C.tangentUnit C.orthogonal c
  obtain ⟨N,hN,hg⟩ := common_grid_for_chain d
  have hc := chain_character_on_support triangleBoundary (refinedCharacter N) Triangle.area d
    (fun T hT => triangle_character_additive T N hN (hg T hT))
  have hd : TriangleChains.boundary d=rotatedBoundary C := by
    rw [boundary_rotated_chain, hb]
    simp only [loopBoundary,rotatedBoundary,map_sum,FreeAbelianGroup.map_of_apply]
    apply Finset.sum_congr rfl
    intro i _
    rfl
  change edgeCharacter (refinedCharacter N) (TriangleChains.boundary d) =
    areaHom (chainArea Triangle.area d) at hc
  rw [hd,rotated_boundary_character C N hN] at hc
  have ha : chainArea Triangle.area d=chainArea Triangle.area c :=
    chain_area C.center C.tangent C.centerUnit C.tangentUnit C.orthogonal c
  rw [ha] at hc
  exact (areaCircle_eq_iff _ _).mp (congrArg Additive.toMul hc.symm)

/-- Formal boundary of the original ambient pieces. Their chronological order
remains in γ and its transport; this additive boundary is used for cancellation. -/
def ambientBoundary {F : OrientedFrame} {m : ℕ} (γ : AmbientLoop.Loop F m) :
    FreeAbelianGroup PhysicalTrace :=
  ∑ i : Fin (m+1), FreeAbelianGroup.of (fun t : Time => (γ.pieces i).point t)

theorem encoded_boundary {F : OrientedFrame} {m : ℕ} (γ : AmbientLoop.Loop F m) :
    FreeAbelianGroup.map (coordinateTrace F) (ambientBoundary γ)=
      loopBoundary (AmbientLoop.encodedLoop γ) := by
  simp only [ambientBoundary,loopBoundary,map_sum,FreeAbelianGroup.map_of_apply]
  apply Finset.sum_congr rfl
  intro i _
  rfl

theorem physical_chain_boundary {F : OrientedFrame} {m : ℕ}
    (γ : AmbientLoop.Loop F m) (c : FreeAbelianGroup Triangle)
    (hb : physicalBoundary F c=ambientBoundary γ) :
    TriangleChains.boundary c=loopBoundary (AmbientLoop.encodedLoop γ) := by
  have h := congrArg (FreeAbelianGroup.map (coordinateTrace F)) hb
  rw [physicalBoundary_recovers,encoded_boundary] at h
  exact h

/-- Actual original-frame area of any smooth span differs from the constructed
interval-C¹ cone area by the full signed 4π period. -/
theorem physical_chain_area_congr_cone {F : OrientedFrame} {m : ℕ}
    (γ : AmbientLoop.Loop F m) (C : FrameChoice (AmbientLoop.encodedLoop γ))
    (c : FreeAbelianGroup Triangle) (hb : physicalBoundary F c=ambientBoundary γ) :
    ∃k:ℤ,PhysicalChainArea.physicalChainArea F c-physicalArea F C=4*Real.pi*k := by
  rw [PhysicalChainArea.physicalChainArea_eq,physical_area_eq]
  exact chain_area_congr_cone C c (physical_chain_boundary γ c hb)

theorem arbitrary_span_area_holonomy {F : OrientedFrame} {m : ℕ}
    (γ : AmbientLoop.Loop F m) {C : FrameChoice (AmbientLoop.encodedLoop γ)}
    (R : Reduction F C) (c : FreeAbelianGroup Triangle)
    (hb : physicalBoundary F c=ambientBoundary γ) :
    C.transport R.axis (unit_axis_square R.axis R.axis_pure R.axis_unit)=
      NormedSpace.exp ((-PhysicalChainArea.physicalChainArea F c/2) • R.axis) := by
  rw [R.area_holonomy]
  exact ((PhaseQuantization.area_exponential_eq_iff R.axis R.axis_pure R.axis_unit _ _).mpr
    (physical_chain_area_congr_cone γ C c hb)).symm

/-- An arbitrary unit fibre reference conjugates the whole signed result,
including its axis; the sign is never quotiented away. -/
theorem arbitrary_span_reference_holonomy {F : OrientedFrame} {m : ℕ}
    (γ : AmbientLoop.Loop F m) {C : FrameChoice (AmbientLoop.encodedLoop γ)}
    (R : Reduction F C) (c : FreeAbelianGroup Triangle)
    (hb : physicalBoundary F c=ambientBoundary γ) (q : Q)
    (hq : Quaternion.normSq q=1) :
    star q*C.transport R.axis (unit_axis_square R.axis R.axis_pure R.axis_unit)*q=
      phase (star q*R.axis*q) (-PhysicalChainArea.physicalChainArea F c/2) := by
  rw [arbitrary_span_area_holonomy γ R c hb,exp_axis R.axis R.axis_pure R.axis_unit,
    phase_reference_conjugacy q R.axis hq]

/-- A single ambient-input theorem: all local admission and Sp(2) data are
constructed; the actual signed holonomy equals the area phase of every supplied
smooth integer span of the same physical boundary. -/
theorem complete_area_holonomy {m : ℕ} (F : OrientedFrame) (γ : AmbientLoop.Loop F m) :
    ∃ (C : FrameChoice (AmbientLoop.encodedLoop γ)) (R : Reduction F C),
      R.axis.re=0 ∧ Quaternion.normSq R.axis=1 ∧
      (∀ i t, pairNormSq (R.frame i t)=1) ∧
      (∀ i t, t∈IntervalConeAdmission.parameterInterval →
        projection (R.frame i t)=(γ.pieces i).point t) ∧
      (∀ i, R.frame i 1=R.frame (i+1) 0) ∧
      (∀ i t, t∈Set.Ioo (0:ℝ) 1 →
        PhaseFrameConnection.pairing (R.frame i t) (deriv (R.frame i) t)=
          (C.planarPiece i).coefficient t • R.axis) ∧
      (∀ i t, t∈Set.Ioo (0:ℝ) 1 →
        PhaseFrameConnection.pairing
          (frameRight (R.frame i t) ((C.planarPiece i).transport R.axis t))
          (deriv (fun s => frameRight (R.frame i s) ((C.planarPiece i).transport R.axis s)) t)=0) ∧
      (∀ i t, t∈IntervalConeAdmission.parameterInterval →
        physicalCone F C i 1 t=(γ.pieces i).point t) ∧
      (∀ i r, physicalCone F C i (1-r) 1=physicalCone F C (i+1) (1-r) 0) ∧
      C.transport R.axis (unit_axis_square R.axis R.axis_pure R.axis_unit)=
        NormedSpace.exp ((-physicalArea F C/2) • R.axis) ∧
      (∀ c : FreeAbelianGroup Triangle, physicalBoundary F c=ambientBoundary γ →
        (∃k:ℤ,PhysicalChainArea.physicalChainArea F c-physicalArea F C=4*Real.pi*k) ∧
        C.transport R.axis (unit_axis_square R.axis R.axis_pure R.axis_unit)=
          NormedSpace.exp ((-PhysicalChainArea.physicalChainArea F c/2) • R.axis)) ∧
      (∀ c d : FreeAbelianGroup Triangle,
        physicalBoundary F c=ambientBoundary γ → physicalBoundary F d=ambientBoundary γ →
        ∃k:ℤ,PhysicalChainArea.physicalChainArea F c-
          PhysicalChainArea.physicalChainArea F d=4*Real.pi*k) := by
  let C := chooseFrame (AmbientLoop.encodedLoop γ)
  let R := chooseReduction F C
  refine ⟨C,R,R.axis_pure,R.axis_unit,R.frame_unit,?_,R.frames_close,
    R.frame_connection,R.horizontal_piece,?_,physical_radial_join F C,R.area_holonomy,?_,?_⟩
  · intro i t ht
    rw [R.frame_projects i t ht,AmbientLoop.encodedLoop_reconstruction γ i t ht]
  · intro i t ht
    rw [physical_cone_boundary F C i t ht,AmbientLoop.encodedLoop_reconstruction γ i t ht]
  · intro c hb
    exact ⟨physical_chain_area_congr_cone γ C c hb,arbitrary_span_area_holonomy γ R c hb⟩
  · intro c d hc hd
    exact physical_spanning_chain_independence F c d (hc.trans hd.symm)

end
end LinkedTower.CompleteAreaHolonomy
