import LinkedTower.PhaseFrameConnection
import Mathlib.Topology.Algebra.Module.FiniteDimension

/-!
# Constructed quaternionic unitary transfer on the round Hopf base

The base is the actual five-dimensional real vector space H × R. Its
traceless Hermitian matrix is conjugated by a constant quaternionic unitary
matrix. Orthogonality and connection invariance are derived, not supplied as
fields describing the desired action.
-/
namespace LinkedTower.Sp2Transfer
open LinkedTower.Hopf LinkedTower.PhaseFrameConnection
open scoped BigOperators Matrix
noncomputable section

abbrev Mat := Matrix (Fin 2) (Fin 2) Q
abbrev Base := Q × ℝ

structure Sp2 where
  matrix : Mat
  left_unitary : matrix.conjTranspose * matrix = 1
  right_unitary : matrix * matrix.conjTranspose = 1

def adjoint (U : Sp2) : Sp2 where
  matrix := U.matrix.conjTranspose
  left_unitary := by simpa using U.right_unitary
  right_unitary := by simpa using U.left_unitary

def hermitian (v : Base) : Mat := !![(v.2 : Q), v.1; star v.1, (-v.2 : Q)]
def decode (M : Mat) : Base := (M 0 1, (M 0 0).re)
def realTrace (M : Mat) : ℝ := (M 0 0).re + (M 1 1).re
def baseNormSq (v : Base) : ℝ := Quaternion.normSq v.1 + v.2 ^ 2
def baseInner (v w : Base) : ℝ := LinkedTower.Curvature.inner v.1 w.1 + v.2 * w.2

theorem re_mul_comm (a b : Q) : (a * b).re = (b * a).re := by
  simp only [Quaternion.re_mul]
  ring

theorem realTrace_mul_comm (A B : Mat) : realTrace (A * B) = realTrace (B * A) := by
  simp only [realTrace, Matrix.mul_apply, Fin.sum_univ_two, Quaternion.re_add]
  simp only [re_mul_comm (A 0 0) (B 0 0), re_mul_comm (A 0 1) (B 1 0),
    re_mul_comm (A 1 0) (B 0 1), re_mul_comm (A 1 1) (B 1 1)]
  ring

theorem hermitian_star (v : Base) : (hermitian v).conjTranspose = hermitian v := by
  apply Matrix.ext
  intro i j
  fin_cases i <;> fin_cases j <;> simp [hermitian]

theorem hermitian_trace (v : Base) : realTrace (hermitian v) = 0 := by
  simp [realTrace, hermitian]

theorem decode_hermitian (v : Base) : decode (hermitian v) = v := by
  simp [decode, hermitian]

theorem quaternion_real_of_star (q : Q) (h : star q = q) : q = (q.re : Q) := by
  have hi := congrArg (fun r : Q => r.imI) h
  have hj := congrArg (fun r : Q => r.imJ) h
  have hk := congrArg (fun r : Q => r.imK) h
  ext <;> simp at hi hj hk ⊢ <;> linarith

theorem hermitian_decode (M : Mat) (hH : M.conjTranspose = M) (hT : realTrace M = 0) :
    hermitian (decode M) = M := by
  have h00 : M 0 0 = ((M 0 0).re : Q) :=
    quaternion_real_of_star _ (congrArg (fun A : Mat => A 0 0) hH)
  have h11 : M 1 1 = ((M 1 1).re : Q) :=
    quaternion_real_of_star _ (congrArg (fun A : Mat => A 1 1) hH)
  have h10 : star (M 0 1) = M 1 0 := congrArg (fun A : Mat => A 1 0) hH
  have ht : -(M 0 0).re = (M 1 1).re := by unfold realTrace at hT; linarith
  apply Matrix.ext
  intro i j
  fin_cases i <;> fin_cases j
  · simpa [hermitian, decode] using h00.symm
  · simp [hermitian, decode]
  · simpa [hermitian, decode] using h10
  · change (-((M 0 0).re : Q)) = M 1 1
    calc
      _ = ((-(M 0 0).re : ℝ) : Q) := by simp
      _ = ((M 1 1).re : Q) := congrArg (fun r : ℝ => (r : Q)) ht
      _ = M 1 1 := h11.symm

theorem hermitian_square (v : Base) : hermitian v * hermitian v = baseNormSq v • (1 : Mat) := by
  apply Matrix.ext
  intro i j
  fin_cases i <;> fin_cases j <;>
    simp [hermitian, Matrix.mul_apply, Fin.sum_univ_two, baseNormSq,
      Quaternion.self_mul_star, Quaternion.star_mul_self, Quaternion.coe_mul_eq_smul,
      Quaternion.mul_coe_eq_smul]
  all_goals ext <;> simp
  all_goals ring

def baseAction (U : Sp2) (v : Base) : Base :=
  decode (U.matrix * hermitian v * U.matrix.conjTranspose)

theorem hermitian_baseAction (U : Sp2) (v : Base) :
    hermitian (baseAction U v) = U.matrix * hermitian v * U.matrix.conjTranspose := by
  apply hermitian_decode
  · simp only [Matrix.conjTranspose_mul, Matrix.conjTranspose_conjTranspose,
      hermitian_star, Matrix.mul_assoc]
  · rw [realTrace_mul_comm, ← Matrix.mul_assoc, U.left_unitary, Matrix.one_mul,
      hermitian_trace]

theorem baseAction_adjoint_left (U : Sp2) (v : Base) :
    baseAction (adjoint U) (baseAction U v) = v := by
  unfold baseAction
  rw [hermitian_decode _ (by
    simp only [Matrix.conjTranspose_mul, Matrix.conjTranspose_conjTranspose,
      hermitian_star, Matrix.mul_assoc]) (by
    rw [realTrace_mul_comm, ← Matrix.mul_assoc, U.left_unitary, Matrix.one_mul, hermitian_trace])]
  simp only [adjoint, Matrix.conjTranspose_conjTranspose]
  rw [← Matrix.mul_assoc, ← Matrix.mul_assoc, U.left_unitary, Matrix.one_mul,
    Matrix.mul_assoc, U.left_unitary, Matrix.mul_one, decode_hermitian]

theorem baseAction_normSq (U : Sp2) (v : Base) : baseNormSq (baseAction U v) = baseNormSq v := by
  have hs : hermitian (baseAction U v) * hermitian (baseAction U v) =
      baseNormSq v • (1 : Mat) := by
    rw [hermitian_baseAction]
    calc
      _ = U.matrix * (hermitian v * (U.matrix.conjTranspose * U.matrix) * hermitian v) *
          U.matrix.conjTranspose := by simp only [Matrix.mul_assoc]
      _ = U.matrix * (hermitian v * hermitian v) * U.matrix.conjTranspose := by
        rw [U.left_unitary, Matrix.mul_one]
      _ = baseNormSq v • (U.matrix * U.matrix.conjTranspose) := by
        rw [hermitian_square, Matrix.mul_smul, Matrix.mul_one, Matrix.smul_mul]
      _ = _ := by rw [U.right_unitary]
  rw [hermitian_square] at hs
  have h := congrArg (fun A : Mat => (A 0 0).re) hs
  simpa using h

theorem hermitian_add (v w : Base) : hermitian (v + w) = hermitian v + hermitian w := by
  apply Matrix.ext
  intro i j
  fin_cases i <;> fin_cases j <;> simp [hermitian, Quaternion.coe_add, add_comm]

theorem hermitian_smul (r : ℝ) (v : Base) : hermitian (r • v) = r • hermitian v := by
  apply Matrix.ext
  intro i j
  fin_cases i <;> fin_cases j <;> simp [hermitian, smul_neg, Quaternion.coe_mul_eq_smul]

theorem baseAction_add (U : Sp2) (v w : Base) : baseAction U (v + w) = baseAction U v + baseAction U w := by
  simp [baseAction, hermitian_add, Matrix.mul_add, Matrix.add_mul, decode]

theorem baseAction_smul (U : Sp2) (r : ℝ) (v : Base) : baseAction U (r • v) = r • baseAction U v := by
  simp [baseAction, hermitian_smul, decode]

def baseLinear (U : Sp2) : Base →ₗ[ℝ] Base where
  toFun := baseAction U
  map_add' := baseAction_add U
  map_smul' := baseAction_smul U

def baseContinuous (U : Sp2) : Base →L[ℝ] Base := (baseLinear U).toContinuousLinearMap

theorem base_norm_polarization (v w : Base) :
    baseNormSq (v + w) = baseNormSq v + baseNormSq w + 2 * baseInner v w := by
  simp [baseNormSq, baseInner, Quaternion.normSq_def', LinkedTower.Curvature.inner]
  ring

theorem baseAction_inner (U : Sp2) (v w : Base) :
    baseInner (baseAction U v) (baseAction U w) = baseInner v w := by
  have h := base_norm_polarization (baseAction U v) (baseAction U w)
  rw [← baseAction_add, baseAction_normSq, baseAction_normSq, baseAction_normSq] at h
  have h' := base_norm_polarization v w
  linarith

theorem baseAction_hasFDerivAt (U : Sp2) (v : Base) :
    HasFDerivAt (baseAction U) (baseContinuous U) v :=
  (baseContinuous U).hasFDerivAt

theorem baseAction_path_derivative (U : Sp2) (c : ℝ → Base) (v : Base) (t : ℝ)
    (hc : HasDerivAt c v t) :
    HasDerivAt (fun s => baseAction U (c s)) (baseAction U v) t :=
  (baseAction_hasFDerivAt U (c t)).comp_hasDerivAt t hc

theorem baseAction_path_derivativeWithin (U : Sp2) (c : ℝ → Base) (v : Base)
    (S : Set ℝ) (t : ℝ) (hc : HasDerivWithinAt c v S t) :
    HasDerivWithinAt (fun s => baseAction U (c s)) (baseAction U v) S t :=
  (baseAction_hasFDerivAt U (c t)).comp_hasDerivWithinAt t hc

def roundAreaDensity (v w : Base) : ℝ :=
  Real.sqrt (baseInner v v * baseInner w w - baseInner v w ^ 2)

theorem roundAreaDensity_preserved (U : Sp2) (v w : Base) :
    roundAreaDensity (baseAction U v) (baseAction U w) = roundAreaDensity v w := by
  simp only [roundAreaDensity, baseAction_inner]

/-- Signed round area in the explicitly retained ordered three-frame. This is
the scalar triple product of position and the two ordered tangent derivatives. -/
def signedSphereDensity (frame : Fin 3 → Base) (p v w : Base) : ℝ :=
  baseInner (frame 0) p *
    (baseInner (frame 1) v * baseInner (frame 2) w - baseInner (frame 2) v * baseInner (frame 1) w) -
  baseInner (frame 1) p *
    (baseInner (frame 0) v * baseInner (frame 2) w - baseInner (frame 2) v * baseInner (frame 0) w) +
  baseInner (frame 2) p *
    (baseInner (frame 0) v * baseInner (frame 1) w - baseInner (frame 1) v * baseInner (frame 0) w)

theorem signedSphereDensity_preserved (U : Sp2) (frame : Fin 3 → Base) (p v w : Base) :
    signedSphereDensity (fun j => baseAction U (frame j))
      (baseAction U p) (baseAction U v) (baseAction U w) = signedSphereDensity frame p v w := by
  simp only [signedSphereDensity, baseAction_inner]

theorem surface_derivative (U : Sp2) (f : ℝ × ℝ → Base) (D : (ℝ × ℝ) →L[ℝ] Base)
    (z : ℝ × ℝ) (hf : HasFDerivAt f D z) :
    HasFDerivAt (fun w => baseAction U (f w)) ((baseContinuous U).comp D) z :=
  (baseAction_hasFDerivAt U (f z)).comp z hf

theorem surface_derivativeWithin (U : Sp2) (f : ℝ × ℝ → Base)
    (D : (ℝ × ℝ) →L[ℝ] Base) (S : Set (ℝ × ℝ)) (z : ℝ × ℝ)
    (hf : HasFDerivWithinAt f D S z) :
    HasFDerivWithinAt (fun w => baseAction U (f w)) ((baseContinuous U).comp D) S z :=
  (baseAction_hasFDerivAt U (f z)).comp_hasFDerivWithinAt z hf

def signedSurfaceArea (frame : Fin 3 → Base) (f : ℝ × ℝ → Base)
    (D : ℝ × ℝ → (ℝ × ℝ) →L[ℝ] Base) (a b c d : ℝ) : ℝ :=
  ∫ s in a..b, ∫ t in c..d,
    signedSphereDensity frame (f (s,t)) (D (s,t) (1,0)) (D (s,t) (0,1))

/-- The ordered orientation is transported together with the surface. -/
theorem signedSurfaceArea_preserved (U : Sp2) (frame : Fin 3 → Base)
    (f : ℝ × ℝ → Base) (D : ℝ × ℝ → (ℝ × ℝ) →L[ℝ] Base) (a b c d : ℝ) :
    signedSurfaceArea (fun j => baseAction U (frame j)) (fun z => baseAction U (f z))
      (fun z => (baseContinuous U).comp (D z)) a b c d =
      signedSurfaceArea frame f D a b c d := by
  unfold signedSurfaceArea
  congr 1
  funext s
  congr 1
  funext t
  exact signedSphereDensity_preserved U frame (f (s,t)) (D (s,t) (1,0)) (D (s,t) (0,1))

end
end LinkedTower.Sp2Transfer
