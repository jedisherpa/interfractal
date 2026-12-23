import LinkedTower.CircleScalars
import LinkedTower.CellularCancellation
import Mathlib.Algebra.FreeAbelianGroup.Finsupp

/-! Finite support and integer coefficients for actual singular chains.
The local geometric character equality is discharged by the surface modules. -/
namespace LinkedTower.ChainQuantization
open LinkedTower.CircleScalars LinkedTower.CellularCancellation
open scoped BigOperators
noncomputable section

def areaHom : ℝ →+ Additive Circle where
  toFun := fun A => Additive.ofMul (areaCircle A)
  map_zero' := areaCircle_zero
  map_add' := areaCircle_add

def chainArea {C : Type*} (area : C → ℝ) : FreeAbelianGroup C →+ ℝ :=
  FreeAbelianGroup.lift area

theorem areaCircle_sum {ι : Type*} (s : Finset ι) (a : ι → ℝ) :
    areaCircle (∑ i ∈ s,a i) = ∏ i ∈ s,areaCircle (a i) := by
  exact map_sum areaHom a s

theorem hom_eq_of_support {C M : Type*} [AddCommGroup M]
    (f g : FreeAbelianGroup C →+ M) (c : FreeAbelianGroup C)
    (h : ∀ x ∈ c.support, f (FreeAbelianGroup.of x)=g (FreeAbelianGroup.of x)) : f c=g c := by
  classical
  conv_lhs => rw [FreeAbelianGroup.eq_sum_support_coeff_smul_of c]
  conv_rhs => rw [FreeAbelianGroup.eq_sum_support_coeff_smul_of c]
  simp only [map_sum,map_zsmul]
  apply Finset.sum_congr rfl
  intro x hx
  rw [h x hx]

/-- Local values are needed only for the actual finite support of this chain. -/
theorem chain_character_on_support {C E : Type*} (boundary : C → FreeAbelianGroup E)
    (transport : E → Circle) (area : C → ℝ) (c : FreeAbelianGroup C)
    (hcell : ∀ x ∈ c.support,
      edgeCharacter transport (boundary x)=areaHom (area x)) :
    edgeCharacter transport (chainBoundary boundary c)=areaHom (chainArea area c) := by
  apply hom_eq_of_support ((edgeCharacter transport).comp (chainBoundary boundary))
    (areaHom.comp (chainArea area)) c
  intro x hx
  simpa [chainBoundary,chainArea] using hcell x hx

/-- Integer quantization follows after the actual closed boundary has cancelled. -/
theorem cycle_quantization {C E : Type*} (boundary : C → FreeAbelianGroup E)
    (transport : E → Circle) (area : C → ℝ) (c : FreeAbelianGroup C)
    (hcell : ∀ x ∈ c.support,
      edgeCharacter transport (boundary x)=areaHom (area x))
    (hclosed : chainBoundary boundary c=0) :
    ∃ k:ℤ,chainArea area c=4*Real.pi*k := by
  have h := chain_character_on_support boundary transport area c hcell
  rw [hclosed,map_zero] at h
  have he : areaCircle (chainArea area c)=areaCircle 0 := by
    rw [areaCircle_zero]
    exact congrArg Additive.toMul h.symm
  simpa using (areaCircle_eq_iff _ _).mp he

end
end LinkedTower.ChainQuantization
