import LinkedTower.PhysicalChainArea
import LinkedTower.TraceReversal
import LinkedTower.SquareChains

/-! Ordinary smooth triangle chains with actual restricted boundary traces.
The finite grid and local chart admission are derived for the chain's support;
the final area congruence is not a premise. -/
namespace LinkedTower.TriangleChains
open Set LinkedTower.AreaStokes LinkedTower.Sp2Transfer
open LinkedTower.DuffyTriangle LinkedTower.SurfaceData LinkedTower.SurfaceCellTransport
open LinkedTower.TraceTransport LinkedTower.TraceReversal LinkedTower.CircleScalars
open LinkedTower.CellularCancellation LinkedTower.ChainQuantization LinkedTower.SquareChains
open scoped BigOperators
noncomputable section

def trace01 (T : Triangle) : Trace := fun t=>T.surface.point (e01 t)
def trace12 (T : Triangle) : Trace := fun t=>T.surface.point (e12 t)
def trace02 (T : Triangle) : Trace := fun t=>T.surface.point (e02 t)

def triangleBoundary (T : Triangle) : FreeAbelianGroup Trace :=
  FreeAbelianGroup.of (trace12 T)-FreeAbelianGroup.of (trace02 T)+FreeAbelianGroup.of (trace01 T)

def boundary : FreeAbelianGroup Triangle →+ FreeAbelianGroup Trace := chainBoundary triangleBoundary

theorem square_bottom (T : Triangle) : hTrace T.toSquare.surface 0 1 0=trace01 T := by
  funext t
  simp [hTrace,hPath,Triangle.toSquare,pullback,duffy,trace01,e01]

theorem square_right (T : Triangle) :
    vTrace T.toSquare.surface 1 0 1=fun _=>T.surface.point (1,0) := by
  funext t
  simp [vTrace,vPath,Triangle.toSquare,pullback,duffy]

theorem square_top (T : Triangle) : hTrace T.toSquare.surface 0 1 1=reverseTrace (trace12 T) := by
  funext t
  simp [hTrace,hPath,Triangle.toSquare,pullback,duffy,reverseTrace,reverseTime,trace12,e12]

theorem square_left (T : Triangle) : vTrace T.toSquare.surface 0 0 1=trace02 T := by
  funext t
  simp [vTrace,vPath,Triangle.toSquare,pullback,duffy,trace02,e02]

theorem triangle_character (T : Triangle) (N : ℕ) (hN : 0<N)
    (hg : GridAdmitted T.toSquare N) :
    refinedCharacter N (trace12 T) / refinedCharacter N (trace02 T) *
      refinedCharacter N (trace01 T)=areaCircle T.area := by
  have h := square_character T.toSquare N hN hg
  have hv : ∑i,(T.surface.point (1,0) i)^2=1 :=
    T.surface.unit (1,0) (T.contains_triangle (by norm_num [triangle]))
  rw [square_bottom,square_right,square_top,square_left,
    refinedCharacter_constant N _ hv,refinedCharacter_reverse,T.area_eq_square] at h
  simpa only [div_eq_mul_inv,inv_inv,mul_one,one_mul,mul_comm,mul_left_comm,mul_assoc] using h

theorem triangle_character_additive (T : Triangle) (N : ℕ) (hN : 0<N)
    (hg : GridAdmitted T.toSquare N) :
    edgeCharacter (refinedCharacter N) (triangleBoundary T)=areaHom T.area := by
  change edgeCharacter (refinedCharacter N) (triangleBoundary T)=Additive.ofMul (areaCircle T.area)
  apply Additive.toMul.injective
  simpa [triangleBoundary,edgeCharacter] using triangle_character T N hN hg

/-- Compactness derives one chart-admitting grid for the entire actual finite support. -/
theorem common_grid_for_chain (c : FreeAbelianGroup Triangle) :
    ∃N:ℕ,0<N ∧ ∀T∈c.support,GridAdmitted T.toSquare N := by
  classical
  obtain ⟨N,hN,hg⟩ := GridAdmission.exists_common_grid
    (fun (T : ↥c.support) z=>T.val.toSquare.surface.point z 0)
    (fun T=>T.val.toSquare.height_continuousOn)
  exact ⟨N,hN,fun T hT=>hg ⟨T,hT⟩⟩

/-- Arbitrary closed integer smooth-triangle chains have quantized actual signed area. -/
theorem cycle_area_quantization (c : FreeAbelianGroup Triangle) (hc : boundary c=0) :
    ∃k:ℤ,chainArea Triangle.area c=4*Real.pi*k := by
  classical
  obtain ⟨N,hN,hg⟩ := common_grid_for_chain c
  apply cycle_quantization triangleBoundary (refinedCharacter N) Triangle.area c _ hc
  intro T hT
  exact triangle_character_additive T N hN (hg T hT)

/-- Equal original restricted boundaries imply area agreement modulo 4*pi.
Neither chart-admission data nor area/transport congruences are caller premises. -/
theorem arbitrary_spanning_chain_independence (c₁ c₂ : FreeAbelianGroup Triangle)
    (hboundary : boundary c₁=boundary c₂) :
    ∃k:ℤ,chainArea Triangle.area c₁-chainArea Triangle.area c₂=4*Real.pi*k := by
  have hc : boundary (c₁-c₂)=0 := by simp [hboundary]
  simpa using cycle_area_quantization (c₁-c₂) hc

abbrev PhysicalTrace := Time → Base

def physicalTrace (F : GreatSphereFrame.OrientedFrame) (τ : Trace) : PhysicalTrace :=
  fun t=>F.embed (τ t)

def coordinateTrace (F : GreatSphereFrame.OrientedFrame) (τ : PhysicalTrace) : Trace :=
  fun t j=>baseInner (F.frame j) (τ t)

theorem trace_recovery (F : GreatSphereFrame.OrientedFrame) (τ : Trace) :
    coordinateTrace F (physicalTrace F τ)=τ := by
  funext t j
  exact F.embed_coordinates (τ t) j

def physicalBoundary (F : GreatSphereFrame.OrientedFrame) :
    FreeAbelianGroup Triangle →+ FreeAbelianGroup PhysicalTrace :=
  (FreeAbelianGroup.map (physicalTrace F)).comp boundary

theorem physicalBoundary_recovers (F : GreatSphereFrame.OrientedFrame)
    (c : FreeAbelianGroup Triangle) :
    FreeAbelianGroup.map (coordinateTrace F) (physicalBoundary F c)=boundary c := by
  change FreeAbelianGroup.map (coordinateTrace F)
    (FreeAbelianGroup.map (physicalTrace F) (boundary c))=boundary c
  rw [← FreeAbelianGroup.map_comp_apply]
  have he : coordinateTrace F ∘ physicalTrace F=id := funext (trace_recovery F)
  rw [he,FreeAbelianGroup.map_id_apply]

/-- The same arbitrary-chain theorem stated entirely with original physical boundary traces
and the actual original-frame area integrals. -/
theorem physical_spanning_chain_independence (F : GreatSphereFrame.OrientedFrame)
    (c₁ c₂ : FreeAbelianGroup Triangle)
    (hboundary : physicalBoundary F c₁=physicalBoundary F c₂) :
    ∃k:ℤ,PhysicalChainArea.physicalChainArea F c₁-PhysicalChainArea.physicalChainArea F c₂=
      4*Real.pi*k := by
  have hb := congrArg (FreeAbelianGroup.map (coordinateTrace F)) hboundary
  rw [physicalBoundary_recovers,physicalBoundary_recovers] at hb
  rw [PhysicalChainArea.physicalChainArea_eq,PhysicalChainArea.physicalChainArea_eq]
  exact arbitrary_spanning_chain_independence c₁ c₂ hb

/-- Signed transport phase is independent of the chosen ordinary spanning chain. -/
theorem spanning_phase_independence (c₁ c₂ : FreeAbelianGroup Triangle)
    (hboundary : boundary c₁=boundary c₂) :
    areaCircle (chainArea Triangle.area c₁)=areaCircle (chainArea Triangle.area c₂) :=
  (areaCircle_eq_iff _ _).mpr (arbitrary_spanning_chain_independence c₁ c₂ hboundary)

/-- The signed phase statement expressed with actual original-frame area integrals. -/
theorem physical_spanning_phase_independence (F : GreatSphereFrame.OrientedFrame)
    (c₁ c₂ : FreeAbelianGroup Triangle)
    (hboundary : physicalBoundary F c₁=physicalBoundary F c₂) :
    areaCircle (PhysicalChainArea.physicalChainArea F c₁)=
      areaCircle (PhysicalChainArea.physicalChainArea F c₂) :=
  (areaCircle_eq_iff _ _).mpr (physical_spanning_chain_independence F c₁ c₂ hboundary)

end
end LinkedTower.TriangleChains
