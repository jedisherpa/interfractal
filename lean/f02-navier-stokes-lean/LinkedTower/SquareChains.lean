import LinkedTower.SurfaceCellTransport
import LinkedTower.ChainQuantization

/-! Derived common-grid admission and the actual boundary character of raw
smooth spherical squares. No chart certificate is needed in the chain theorem. -/
namespace LinkedTower.SquareChains
open Set LinkedTower.SurfaceData LinkedTower.SurfaceCellTransport
open LinkedTower.GridAdmission LinkedTower.TraceTransport LinkedTower.CircleScalars
open LinkedTower.CellularCancellation LinkedTower.ChainQuantization
open scoped BigOperators
noncomputable section

def GridAdmitted (S : Square) (N : ℕ) : Prop :=
  ∀ (i j : Fin N) z, z ∈ cell N i j →
    1/2 < chartDenominator (southChoice (S.surface.point (anchor N i j) 0))
      (S.surface.point z 0)

theorem hTrace_subdivision (S : Surface) (N : ℕ) (k : Fin N) (y : ℝ) :
    hTrace S (knot N k) (knot N (k+1)) y =
      subTrace N (hTrace S 0 1 y) k := by
  funext t
  apply congrArg S.point
  apply Prod.ext
  · simp only [hPath, subTime, knot, Nat.cast_add, Nat.cast_one]
    ring
  · rfl

theorem vTrace_subdivision (S : Surface) (N : ℕ) (k : Fin N) (x : ℝ) :
    vTrace S x (knot N k) (knot N (k+1)) =
      subTrace N (vTrace S x 0 1) k := by
  funext t
  apply congrArg S.point
  apply Prod.ext
  · rfl
  · simp only [vPath, subTime, knot, Nat.cast_add, Nat.cast_one]
    ring

theorem square_character (S : Square) (N : ℕ) (hN : 0<N) (hg : GridAdmitted S N) :
    refinedCharacter N (hTrace S.surface 0 1 0) *
      refinedCharacter N (vTrace S.surface 1 0 1) /
      refinedCharacter N (hTrace S.surface 0 1 1) /
      refinedCharacter N (vTrace S.surface 0 0 1) = areaCircle S.area := by
  let h : Fin N → Fin (N+1) → Circle := fun i j =>
    character (hTrace S.surface (knot N i) (knot N (i+1)) (knot N j))
  let v : Fin (N+1) → Fin N → Circle := fun i j =>
    character (vTrace S.surface (knot N i) (knot N j) (knot N (j+1)))
  have hface (i j : Fin N) : face h v i j =
      areaCircle (S.surface.area (knot N i) (knot N j) (knot N (i+1)) (knot N (j+1))) := by
    change character (hTrace S.surface (knot N i) (knot N (i+1)) (knot N j)) *
      character (vTrace S.surface (knot N (i+1)) (knot N j) (knot N (j+1))) /
      character (hTrace S.surface (knot N i) (knot N (i+1)) (knot N (j+1))) /
      character (vTrace S.surface (knot N i) (knot N j) (knot N (j+1))) = _
    refine rectangle_character _ _ _ _ _ ?_ (southChoice (S.surface.point (anchor N i j) 0)) ?_
    · intro z hz
      apply S.contains_square (cell_subset_square N hN i j ?_)
      simpa only [cell, uIcc_of_le (knot_mono N (Nat.le_succ _))] using hz
    · intro z hz
      have hm := hg i j z (by
        simpa only [cell, uIcc_of_le (knot_mono N (Nat.le_succ _))] using hz)
      have hd : 0 < chartDenominator (southChoice (S.surface.point (anchor N i j) 0))
          (S.surface.point z 0) := lt_trans (by norm_num) hm
      cases hc : southChoice (S.surface.point (anchor N i j) 0) <;>
        simpa [hc, chartDenominator, LocalSurfaceStokes.chartFlip, sub_eq_add_neg] using hd
  have hp : (∏ i : Fin N, ∏ j : Fin N, face h v i j) = areaCircle S.area := by
    simp_rw [hface]
    simp_rw [← areaCircle_sum]
    rw [S.grid_area N hN]
  rw [grid_boundary] at hp
  simpa only [h,v,Fin.val_zero,Fin.val_last,knot_zero,knot_self N hN,
    hTrace_subdivision,vTrace_subdivision,refinedCharacter] using hp

def squareBoundary (S : Square) : FreeAbelianGroup Trace :=
  FreeAbelianGroup.of (hTrace S.surface 0 1 0) +
  FreeAbelianGroup.of (vTrace S.surface 1 0 1) -
  FreeAbelianGroup.of (hTrace S.surface 0 1 1) -
  FreeAbelianGroup.of (vTrace S.surface 0 0 1)

theorem square_character_additive (S : Square) (N : ℕ) (hN : 0<N)
    (hg : GridAdmitted S N) :
    edgeCharacter (refinedCharacter N) (squareBoundary S) = areaHom S.area := by
  change edgeCharacter (refinedCharacter N) (squareBoundary S) = Additive.ofMul (areaCircle S.area)
  apply Additive.toMul.injective
  simpa [squareBoundary, edgeCharacter] using square_character S N hN hg

theorem arbitrary_square_cycle (c : FreeAbelianGroup Square)
    (hc : chainBoundary squareBoundary c=0) :
    ∃ k:ℤ, chainArea Square.area c=4*Real.pi*k := by
  classical
  obtain ⟨N,hN,hg⟩ := exists_common_grid
    (fun (s : ↥c.support) z => s.val.surface.point z 0)
    (fun s => s.val.height_continuousOn)
  apply cycle_quantization squareBoundary (refinedCharacter N) Square.area c _ hc
  intro s hs
  exact square_character_additive s N hN (hg ⟨s,hs⟩)

theorem arbitrary_square_spanning_chain_independence (c₁ c₂ : FreeAbelianGroup Square)
    (hboundary : chainBoundary squareBoundary c₁=chainBoundary squareBoundary c₂) :
    ∃ k:ℤ, chainArea Square.area c₁-chainArea Square.area c₂=4*Real.pi*k := by
  have hc : chainBoundary squareBoundary (c₁-c₂)=0 := by simp [hboundary]
  simpa using arbitrary_square_cycle (c₁-c₂) hc

end
end LinkedTower.SquareChains
