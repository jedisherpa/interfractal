import LinkedTower.Links
import Mathlib.LinearAlgebra.Matrix.ConjTranspose
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Basic.Complex.Basic
import Mathlib.Algebra.Ring.CharZero
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
# Concrete native frame from the supplied signed complex spinor

Source: `sources/native/relational_geometry.py`, `_su2_spinor`, and
`sources/native/ALIGNMENT.md`. The entire supplied spinor, including its
phase and sign, is used; no spinor is inferred from a projected direction.
-/
namespace LinkedTower.Spinor

open scoped Matrix

section Algebra
variable {R : Type*} [CommRing R] [StarRing R]

def frame (u v : R) : Matrix (Fin 2) (Fin 2) R :=
  !![u, -star v; v, star u]

/-- The native construction retains the input spinor as its first column. -/
theorem frame_first_column (u v : R) : (fun i => frame u v i 0) = ![u, v] := by
  funext i
  fin_cases i <;> simp [frame]

theorem frame_coordinates_injective (u v u' v' : R)
    (h : frame u v = frame u' v') : u = u' ∧ v = v' := by
  constructor
  · simpa [frame] using congrArg (fun m : Matrix (Fin 2) (Fin 2) R => m 0 0) h
  · simpa [frame] using congrArg (fun m : Matrix (Fin 2) (Fin 2) R => m 1 0) h

theorem frame_left_unitary (u v : R) (h : star u * u + star v * v = 1) :
    (frame u v)ᴴ * frame u v = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [frame, Matrix.mul_apply, Fin.sum_univ_two, Matrix.conjTranspose_apply]
  all_goals ring_nf at h ⊢
  all_goals exact h

theorem frame_right_unitary (u v : R) (h : star u * u + star v * v = 1) :
    frame u v * (frame u v)ᴴ = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [frame, Matrix.mul_apply, Fin.sum_univ_two, Matrix.conjTranspose_apply]
  all_goals ring_nf at h ⊢
  all_goals exact h

theorem frame_determinant (u v : R) (h : star u * u + star v * v = 1) :
    Matrix.det (frame u v) = 1 := by
  rw [Matrix.det_fin_two]
  simp only [frame, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_fin_one, neg_mul, sub_neg_eq_add]
  convert h using 1; ring

/-- Opposite input lifts produce opposite matrices, never an implicit quotient. -/
theorem frame_sign (u v : R) : frame (-u) (-v) = -frame u v := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [frame]

/-- A supplied complex phase is carried as an actual right diagonal action. -/
theorem frame_phase (c u v : R) :
    frame (c * u) (c * v) = frame u v * !![c, 0; 0, star c] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [frame, Matrix.mul_apply, Fin.sum_univ_two, star_mul, mul_comm]

end Algebra

section Complex

/-- A unit complex spinor supplies the algebraic unitary hypothesis exactly. -/
theorem complex_unit_equation (u v : ℂ)
    (h : Complex.normSq u + Complex.normSq v = 1) :
    star u * u + star v * v = 1 := by
  rw [Complex.star_def, ← Complex.normSq_eq_conj_mul_self,
    ← Complex.normSq_eq_conj_mul_self, ← Complex.ofReal_add, h, Complex.ofReal_one]

/-- Both inverse identities and determinant one for the actual native complex frame. -/
theorem complex_frame_special_unitary (u v : ℂ)
    (h : Complex.normSq u + Complex.normSq v = 1) :
    (frame u v)ᴴ * frame u v = 1 ∧ frame u v * (frame u v)ᴴ = 1 ∧
      Matrix.det (frame u v) = 1 := by
  have hn := complex_unit_equation u v h
  exact ⟨frame_left_unitary u v hn, frame_right_unitary u v hn, frame_determinant u v hn⟩

/-- Concrete native frames supply the inverse needed by the arbitrary-effect link law. -/
theorem complex_effect_reexpression (ua va ub vb : ℂ)
    (E : Matrix (Fin 2) (Fin 2) ℂ)
    (hb : Complex.normSq ub + Complex.normSq vb = 1) :
    frame ub vb * (((frame ub vb)ᴴ * frame ua va) * E *
        ((frame ua va)ᴴ * frame ub vb)) * (frame ub vb)ᴴ =
      frame ua va * E * (frame ua va)ᴴ := by
  exact LinkedTower.Links.checkpoint_effect_arbitrary
    (frame ua va) (frame ua va)ᴴ (frame ub vb) (frame ub vb)ᴴ E
    (frame_right_unitary ub vb (complex_unit_equation ub vb hb))

theorem complex_frame_signed_distinct (u v : ℂ)
    (h : Complex.normSq u + Complex.normSq v = 1) :
    frame (-u) (-v) ≠ frame u v := by
  intro he
  obtain ⟨hu, hv⟩ := frame_coordinates_injective (-u) (-v) u v he
  have hu0 : u = 0 := CharZero.neg_eq_self_iff.mp hu
  have hv0 : v = 0 := CharZero.neg_eq_self_iff.mp hv
  simp [hu0, hv0] at h

end Complex
end LinkedTower.Spinor
