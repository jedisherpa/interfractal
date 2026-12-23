import Mathlib.Algebra.BigOperators.Fin
import Mathlib.GroupTheory.FreeAbelianGroup

/-! Exact oriented finite-cell cancellation, independent of geometry or area. -/
namespace LinkedTower.CellularCancellation
open scoped BigOperators
noncomputable section

variable {G : Type*} [CommGroup G]

@[to_additive additive_telescoping]
theorem telescoping (N : ℕ) (f : Fin (N+1) → G) :
    (∏ i : Fin N, f i.castSucc / f i.succ) = f 0 / f (Fin.last N) := by
  rw [Finset.prod_div_distrib]
  have h : f 0 * (∏ i : Fin N, f i.succ) =
      (∏ i : Fin N, f i.castSucc) * f (Fin.last N) := by
    rw [← Fin.prod_univ_succ, ← Fin.prod_univ_castSucc]
  exact div_eq_div_iff_mul_eq_mul.mpr (by simpa [mul_comm] using h.symm)

@[to_additive additiveFace]
def face {N M : ℕ} (h : Fin N → Fin (M+1) → G)
    (v : Fin (N+1) → Fin M → G) (i : Fin N) (j : Fin M) : G :=
  h i j.castSucc * v i.succ j / h i j.succ / v i.castSucc j

/-- Interior horizontal and vertical edges cancel with their actual opposite signs. -/
@[to_additive grid_boundary_additive]
theorem grid_boundary (N M : ℕ) (h : Fin N → Fin (M+1) → G)
    (v : Fin (N+1) → Fin M → G) :
    (∏ i : Fin N, ∏ j : Fin M, face h v i j) =
      (∏ i : Fin N, h i 0) * (∏ j : Fin M, v (Fin.last N) j) /
        (∏ i : Fin N, h i (Fin.last M)) / (∏ j : Fin M, v 0 j) := by
  have hface (i : Fin N) (j : Fin M) :
      face h v i j = (h i j.castSucc / h i j.succ) *
        (v i.succ j / v i.castSucc j) := by
    simp [face, div_eq_mul_inv, mul_comm, mul_left_comm, mul_assoc]
  simp only [hface, Finset.prod_mul_distrib]
  rw [Finset.prod_comm (f := fun (i : Fin N) (j : Fin M) => v i.succ j / v i.castSucc j)]
  have hv (j : Fin M) : (∏ i : Fin N, v i.succ j / v i.castSucc j) =
      v (Fin.last N) j / v 0 j := by
    have hh := telescoping N (fun i => (v i j)⁻¹)
    simpa only [inv_div_inv] using hh
  have hh (i : Fin N) : (∏ j : Fin M, h i j.castSucc / h i j.succ) =
      h i 0 / h i (Fin.last M) := telescoping M (h i)
  simp only [hh, hv, Finset.prod_div_distrib]
  simp [div_eq_mul_inv, mul_comm, mul_left_comm, mul_assoc]


abbrev GridEdge (N M : ℕ) :=
  (Fin N × Fin (M+1)) ⊕ (Fin (N+1) × Fin M)

def gridFace {N M : ℕ} (i : Fin N) (j : Fin M) : FreeAbelianGroup (GridEdge N M) :=
  FreeAbelianGroup.of (Sum.inl (i,j.castSucc)) +
    FreeAbelianGroup.of (Sum.inr (i.succ,j)) -
    FreeAbelianGroup.of (Sum.inl (i,j.succ)) -
    FreeAbelianGroup.of (Sum.inr (i.castSucc,j))

/-- Cancellation holds as an equality of formal signed edges, before evaluation. -/
theorem grid_formal_boundary (N M : ℕ) :
    (∑ i : Fin N, ∑ j : Fin M, gridFace i j) =
      (∑ i : Fin N, FreeAbelianGroup.of (Sum.inl (i,0) : GridEdge N M)) +
      (∑ j : Fin M, FreeAbelianGroup.of (Sum.inr (Fin.last N,j) : GridEdge N M)) -
      (∑ i : Fin N, FreeAbelianGroup.of (Sum.inl (i,Fin.last M) : GridEdge N M)) -
      (∑ j : Fin M, FreeAbelianGroup.of (Sum.inr (0,j) : GridEdge N M)) :=
  grid_boundary_additive N M
    (fun i j => FreeAbelianGroup.of (Sum.inl (i,j) : GridEdge N M))
    (fun i j => FreeAbelianGroup.of (Sum.inr (i,j) : GridEdge N M))

variable {C E : Type*}

/-- The free additive extension retains arbitrary integer cell multiplicities. -/
def chainBoundary (cellBoundary : C → FreeAbelianGroup E) :
    FreeAbelianGroup C →+ FreeAbelianGroup E :=
  FreeAbelianGroup.lift cellBoundary

/-- An edge transport evaluates signed records without discarding multiplicity. -/
def edgeCharacter (edgeTransport : E → G) : FreeAbelianGroup E →+ Additive G :=
  FreeAbelianGroup.lift (fun e => Additive.ofMul (edgeTransport e))

theorem edgeCharacter_of (edgeTransport : E → G) (e : E) :
    (edgeCharacter edgeTransport (FreeAbelianGroup.of e)).toMul = edgeTransport e := by
  simp [edgeCharacter]

theorem edgeCharacter_zsmul (edgeTransport : E → G)
    (c : FreeAbelianGroup E) (k : ℤ) :
    (edgeCharacter edgeTransport (k • c)).toMul =
      (edgeCharacter edgeTransport c).toMul ^ k := by
  rw [map_zsmul]
  rfl

theorem chain_character (cellBoundary : C → FreeAbelianGroup E)
    (edgeTransport : E → G) (c : FreeAbelianGroup C) :
    edgeCharacter edgeTransport (chainBoundary cellBoundary c) =
      FreeAbelianGroup.lift
        (fun cell => edgeCharacter edgeTransport (cellBoundary cell)) c := by
  exact (FreeAbelianGroup.lift_comp_apply c cellBoundary (edgeCharacter edgeTransport)).symm

/-- Any proved local cell values extend to all finite integer chains. -/
theorem chain_character_from_cells (cellBoundary : C → FreeAbelianGroup E)
    (edgeTransport : E → G) (cellValue : C → Additive G)
    (hcell : ∀ cell, edgeCharacter edgeTransport (cellBoundary cell) = cellValue cell)
    (c : FreeAbelianGroup C) :
    edgeCharacter edgeTransport (chainBoundary cellBoundary c) =
      FreeAbelianGroup.lift cellValue c := by
  rw [chain_character]
  rw [show (fun cell => edgeCharacter edgeTransport (cellBoundary cell)) = cellValue
    from funext hcell]

/-- Equal actual formal boundaries have equal evaluated total cell values. -/
theorem equal_boundaries_equal_character (cellBoundary : C → FreeAbelianGroup E)
    (edgeTransport : E → G) (cellValue : C → Additive G)
    (hcell : ∀ cell, edgeCharacter edgeTransport (cellBoundary cell) = cellValue cell)
    (c₁ c₂ : FreeAbelianGroup C)
    (hboundary : chainBoundary cellBoundary c₁ = chainBoundary cellBoundary c₂) :
    FreeAbelianGroup.lift cellValue c₁ = FreeAbelianGroup.lift cellValue c₂ := by
  rw [← chain_character_from_cells cellBoundary edgeTransport cellValue hcell c₁,
    ← chain_character_from_cells cellBoundary edgeTransport cellValue hcell c₂, hboundary]

end
end LinkedTower.CellularCancellation
