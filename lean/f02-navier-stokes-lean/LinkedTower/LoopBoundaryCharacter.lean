import LinkedTower.TraceRefinement
import LinkedTower.ArbitraryLoopAdmission
import LinkedTower.ChainQuantization

/-! The actual arbitrary interval-C¹ loop boundary evaluates to its constructed cone area.
All original indexed loop pieces are retained. No C² regularity or area identity is input. -/
namespace LinkedTower.LoopBoundaryCharacter
open LinkedTower.Hopf LinkedTower.GeometricChains LinkedTower.CircleScalars
open LinkedTower.TraceTransport LinkedTower.TraceRefinement
open LinkedTower.SphereLoopData LinkedTower.CellularCancellation LinkedTower.ChainQuantization
open scoped BigOperators Interval
noncomputable section

def loopTrace {m : ℕ} (γ : SphereLoopData.Loop m) (i : Fin (m+1)) : Trace :=
  fun t=>(γ.pieces i).point t

def loopBoundary {m : ℕ} (γ : SphereLoopData.Loop m) : FreeAbelianGroup Trace :=
  ∑i:Fin (m+1),FreeAbelianGroup.of (loopTrace γ i)

def rotatedLoopTrace {m : ℕ} {γ : SphereLoopData.Loop m} (C : FrameChoice γ)
    (i : Fin (m+1)) : Trace := fun t=>C.rotatedPoint i t

def rotatedBoundary {m : ℕ} {γ : SphereLoopData.Loop m} (C : FrameChoice γ) :
    FreeAbelianGroup Trace := ∑i:Fin (m+1),FreeAbelianGroup.of (rotatedLoopTrace C i)

def rotatedWitness {m : ℕ} {γ : SphereLoopData.Loop m} (C : FrameChoice γ)
    (i : Fin (m+1)) : Witness (rotatedLoopTrace C i) where
  chart := false
  segment := C.planarPiece i
  represents := fun t=>C.chart_represents i t t.property

theorem linked_vertices {m : ℕ} {γ : SphereLoopData.Loop m} (C : FrameChoice γ)
    (i : Fin (m+1)) :
    (rotatedWitness C i).vertex endTime=(rotatedWitness C (i+1)).vertex startTime := by
  apply embed_injective
  rw [Witness.embed_vertex,Witness.embed_vertex]
  change ChartEdgeTransport.transition (vertexFrame (C.rotatedPoint i 1))
      (localFrame axis false ((C.planarPiece i).coordinates 1))=
    ChartEdgeTransport.transition (vertexFrame (C.rotatedPoint (i+1) 0))
      (localFrame axis false ((C.planarPiece (i+1)).coordinates 0))
  rw [C.rotated_closed i,C.chart_closed i]

theorem cyclic_vertex_product (m : ℕ) (v z : Fin (m+1) → Circle) :
    (∏i:Fin (m+1),v (i+1)*z i*(v i)⁻¹)=∏i:Fin (m+1),z i := by
  rw [Finset.prod_mul_distrib,Finset.prod_mul_distrib,Finset.prod_inv_distrib]
  have hp : (∏i:Fin (m+1),v (i+1))=∏i:Fin (m+1),v i :=
    Equiv.prod_comp (Equiv.addRight (1:Fin (m+1))) v
  rw [hp]
  simp [mul_assoc]

theorem cone_log_sum {m : ℕ} {γ : SphereLoopData.Loop m} (C : FrameChoice γ) :
    (∑i:Fin (m+1),∫t in (0:ℝ)..1,(C.planarPiece i).coefficient t)=C.area/2 := by
  have h := IntervalConeAdmission.fan_integral C.planarPieces
  simpa only [FrameChoice.area,FrameChoice.planarPieces,IntervalConeAdmission.segmentLogs,
    List.map_ofFn,Fin.sum_ofFn,Function.comp_apply] using h

theorem loop_character_product {m : ℕ} {γ : SphereLoopData.Loop m} (C : FrameChoice γ) :
    (∏i:Fin (m+1),character (rotatedLoopTrace C i))=areaCircle C.area := by
  have he (i : Fin (m+1)) : character (rotatedLoopTrace C i)=
      (rotatedWitness C (i+1)).vertex startTime *
        Circle.exp (-(∫t in (0:ℝ)..1,(C.planarPiece i).coefficient t)) *
        ((rotatedWitness C i).vertex startTime)⁻¹ := by
    rw [character_witness_formula (rotatedWitness C i),linked_vertices]
    rfl
  simp_rw [he]
  rw [cyclic_vertex_product m (fun i=>(rotatedWitness C i).vertex startTime),
    ← exp_sum,Finset.sum_neg_distrib,cone_log_sum]
  simp [areaCircle,neg_div]

theorem refined_loop_character_product {m : ℕ} {γ : SphereLoopData.Loop m}
    (C : FrameChoice γ) (N : ℕ) (hN : 0<N) :
    (∏i:Fin (m+1),refinedCharacter N (rotatedLoopTrace C i))=areaCircle C.area := by
  calc
    _ = ∏i:Fin (m+1),character (rotatedLoopTrace C i) := by
      apply Finset.prod_congr rfl
      intro i _
      exact refinedCharacter_eq (rotatedWitness C i) N hN
    _ = _ := loop_character_product C

/-- The arbitrary C¹ loop's actual signed formal boundary evaluates to its geometric cone area. -/
theorem rotated_boundary_character {m : ℕ} {γ : SphereLoopData.Loop m}
    (C : FrameChoice γ) (N : ℕ) (hN : 0<N) :
    edgeCharacter (refinedCharacter N) (rotatedBoundary C)=areaHom C.area := by
  change edgeCharacter (refinedCharacter N) (rotatedBoundary C)=Additive.ofMul (areaCircle C.area)
  apply Additive.toMul.injective
  simpa [edgeCharacter,rotatedBoundary] using refined_loop_character_product C N hN

end
end LinkedTower.LoopBoundaryCharacter
