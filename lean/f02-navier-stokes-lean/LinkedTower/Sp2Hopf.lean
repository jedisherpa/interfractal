import LinkedTower.Sp2Transfer

/-! Actual quaternionic S7 action, Hopf equivariance, and differential connection transfer. -/
namespace LinkedTower.Sp2Transfer
open LinkedTower.Hopf LinkedTower.PhaseFrameConnection
open scoped BigOperators Matrix
noncomputable section

def column (p : Q × Q) : Matrix (Fin 2) (Fin 1) Q := fun i _ => ![p.1,p.2] i
def pairAction (U : Sp2) (p : Q × Q) : Q × Q :=
  ((U.matrix * column p) 0 0, (U.matrix * column p) 1 0)
def pairNormSq (p : Q × Q) : ℝ := Quaternion.normSq p.1 + Quaternion.normSq p.2
def projection (p : Q × Q) : Base := (Hopf.x p.1 p.2, Hopf.z p.1 p.2)

theorem column_pairAction (U : Sp2) (p : Q × Q) :
    column (pairAction U p) = U.matrix * column p := by
  apply Matrix.ext
  intro i j
  fin_cases i <;> fin_cases j <;> rfl

theorem pairAction_pairing (U : Sp2) (p v : Q × Q) :
    pairing (pairAction U p) (pairAction U v) = pairing p v := by
  have h := GreatSphere.constant_unitary_pairing U.matrix (column p) (column v) U.left_unitary
  rw [← column_pairAction, ← column_pairAction] at h
  have h00 := congrArg (fun A : Matrix (Fin 1) (Fin 1) Q => A 0 0) h
  simpa [pairing, column, Matrix.mul_apply, Fin.sum_univ_two] using h00

theorem pairAction_normSq (U : Sp2) (p : Q × Q) : pairNormSq (pairAction U p) = pairNormSq p := by
  have h := congrArg (fun q : Q => q.re) (pairAction_pairing U p p)
  simpa [pairing, pairNormSq, Quaternion.star_mul_self] using h

theorem pairAction_hasDerivAt (U : Sp2) (p : ℝ → Q × Q) (v : Q × Q) (t : ℝ)
    (hp : HasDerivAt p v t) :
    HasDerivAt (fun s => pairAction U (p s)) (pairAction U v) t := by
  have hf : HasFDerivAt (fun z : Q × Q => z.1) (ContinuousLinearMap.fst ℝ Q Q) (p t) :=
    hasFDerivAt_fst
  have hs : HasFDerivAt (fun z : Q × Q => z.2) (ContinuousLinearMap.snd ℝ Q Q) (p t) :=
    hasFDerivAt_snd
  have hp₁ : HasDerivAt (fun s => (p s).1) v.1 t := hf.comp_hasDerivAt t hp
  have hp₂ : HasDerivAt (fun s => (p s).2) v.2 t := hs.comp_hasDerivAt t hp
  simpa [pairAction, column, Matrix.mul_apply, Fin.sum_univ_two] using
    ((hp₁.const_mul (U.matrix 0 0)).add (hp₂.const_mul (U.matrix 0 1))).prodMk
      ((hp₁.const_mul (U.matrix 1 0)).add (hp₂.const_mul (U.matrix 1 1)))

theorem actual_connection_preserved (U : Sp2) (p : ℝ → Q × Q) (v : Q × Q) (t : ℝ)
    (hp : HasDerivAt p v t) :
    pairing (pairAction U (p t)) (deriv (fun s => pairAction U (p s)) t) = pairing (p t) v := by
  rw [(pairAction_hasDerivAt U p v t hp).deriv, pairAction_pairing]

theorem pairAction_hasDerivWithinAt (U : Sp2) (p : ℝ → Q × Q) (v : Q × Q)
    (S : Set ℝ) (t : ℝ) (hp : HasDerivWithinAt p v S t) :
    HasDerivWithinAt (fun s => pairAction U (p s)) (pairAction U v) S t := by
  have hf : HasFDerivAt (fun z : Q × Q => z.1) (ContinuousLinearMap.fst ℝ Q Q) (p t) :=
    hasFDerivAt_fst
  have hs : HasFDerivAt (fun z : Q × Q => z.2) (ContinuousLinearMap.snd ℝ Q Q) (p t) :=
    hasFDerivAt_snd
  have hp₁ : HasDerivWithinAt (fun s => (p s).1) v.1 S t := hf.comp_hasDerivWithinAt t hp
  have hp₂ : HasDerivWithinAt (fun s => (p s).2) v.2 S t := hs.comp_hasDerivWithinAt t hp
  simpa [pairAction, column, Matrix.mul_apply, Fin.sum_univ_two] using
    ((hp₁.const_mul (U.matrix 0 0)).add (hp₂.const_mul (U.matrix 0 1))).prodMk
      ((hp₁.const_mul (U.matrix 1 0)).add (hp₂.const_mul (U.matrix 1 1)))

theorem actual_connection_preservedWithin (U : Sp2) (p : ℝ → Q × Q) (v : Q × Q)
    (S : Set ℝ) (t : ℝ) (hp : HasDerivWithinAt p v S t) (hS : UniqueDiffWithinAt ℝ S t) :
    pairing (pairAction U (p t)) (derivWithin (fun s => pairAction U (p s)) S t) = pairing (p t) v := by
  rw [(pairAction_hasDerivWithinAt U p v S t hp).derivWithin hS, pairAction_pairing]

theorem pairAction_right (U : Sp2) (p : Q × Q) (g : Q) :
    pairAction U (GeometricChains.frameRight p g) =
      GeometricChains.frameRight (pairAction U p) g := by
  apply Prod.ext <;>
    simp [pairAction, column, GeometricChains.frameRight, Matrix.mul_apply, Fin.sum_univ_two,
      add_mul, mul_assoc]

theorem pairAction_neg (U : Sp2) (p : Q × Q) : pairAction U (-p) = -(pairAction U p) := by
  apply Prod.ext <;> simp [pairAction, column, Matrix.mul_apply, Fin.sum_univ_two, add_comm]

theorem projection_matrix (p : Q × Q) :
    hermitian (projection p) = (2 : ℝ) • (column p * (column p).conjTranspose) -
      pairNormSq p • (1 : Mat) := by
  apply Matrix.ext
  intro i j
  fin_cases i <;> fin_cases j <;>
    simp [hermitian, projection, Hopf.x, Hopf.z, column, pairNormSq, Matrix.mul_apply,
      Quaternion.self_mul_star]
  all_goals ext <;> simp
  all_goals ring

theorem hopf_equivariance (U : Sp2) (p : Q × Q) :
    projection (pairAction U p) = baseAction U (projection p) := by
  have hh : hermitian (projection (pairAction U p)) = hermitian (baseAction U (projection p)) := by
    rw [projection_matrix, hermitian_baseAction, projection_matrix, column_pairAction,
      Matrix.conjTranspose_mul, pairAction_normSq]
    simp only [Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_smul, Matrix.smul_mul,
      Matrix.mul_one, Matrix.mul_assoc, U.right_unitary]
  have hd := congrArg decode hh
  simpa only [decode_hermitian] using hd

end
end LinkedTower.Sp2Transfer
