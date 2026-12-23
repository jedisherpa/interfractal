import LinkedTower.Sp2Hopf

/-!
# Explicit basepoint completion and great-sphere reduction

A north-chart Hopf vector has real first coordinate. Its second column is
explicitly (-star b,a), so no abstract transitivity or Spin(5) lifting theorem
is assumed. The exceptional south pole uses a=0,b=1. Source affine directions
are conjugates of the symmetric Hopf X directions, preserving the source sign.
-/
namespace LinkedTower.Sp2Transfer
open LinkedTower.Hopf LinkedTower.CircleTransport
open scoped BigOperators Matrix
noncomputable section

def completionMatrix (a : ℝ) (b : Q) : Mat := !![(a : Q), -star b; b, (a : Q)]

theorem completion_left (a : ℝ) (b : Q) (h : a ^ 2 + Quaternion.normSq b = 1) :
    (completionMatrix a b).conjTranspose * completionMatrix a b = 1 := by
  apply Matrix.ext
  intro i j
  fin_cases i <;> fin_cases j <;>
    simp [completionMatrix, Matrix.mul_apply, Fin.sum_univ_two,
      Quaternion.star_mul_self,
      Quaternion.coe_mul_eq_smul, Quaternion.mul_coe_eq_smul]
  all_goals ext <;> simp [Quaternion.normSq_coe, pow_two]
  all_goals nlinarith

theorem completion_right (a : ℝ) (b : Q) (h : a ^ 2 + Quaternion.normSq b = 1) :
    completionMatrix a b * (completionMatrix a b).conjTranspose = 1 := by
  apply Matrix.ext
  intro i j
  fin_cases i <;> fin_cases j <;>
    simp [completionMatrix, Matrix.mul_apply, Fin.sum_univ_two,
      Quaternion.self_mul_star,
      Quaternion.coe_mul_eq_smul, Quaternion.mul_coe_eq_smul]
  all_goals ext <;> simp [Quaternion.normSq_coe, pow_two]
  all_goals nlinarith

def completion (a : ℝ) (b : Q) (h : a ^ 2 + Quaternion.normSq b = 1) : Sp2 where
  matrix := completionMatrix a b
  left_unitary := completion_left a b h
  right_unitary := completion_right a b h

def northPole : Base := (0,1)

theorem completion_first_column (a : ℝ) (b : Q) (h : a ^ 2 + Quaternion.normSq b = 1) :
    pairAction (completion a b h) (1,0) = ((a : Q),b) := by
  simp [pairAction, completion, completionMatrix, column, Matrix.mul_apply, Fin.sum_univ_two]

theorem completion_north (a : ℝ) (b : Q) (h : a ^ 2 + Quaternion.normSq b = 1) :
    baseAction (completion a b h) northPole = projection ((a : Q),b) := by
  have he := hopf_equivariance (completion a b h) ((1 : Q),0)
  rw [completion_first_column] at he
  simpa [projection, Hopf.x, Hopf.z, northPole] using he.symm

/-- Concrete completion at every unit basepoint, including the excluded pole. -/
theorem exists_point_transfer (v : Base) (hv : baseNormSq v = 1) :
    ∃ U : Sp2, baseAction U northPole = v := by
  by_cases hpole : v.2 = -1
  · have hx : v.1 = 0 := by
      have hn : Quaternion.normSq v.1 = 0 := by
        simpa [baseNormSq, hpole] using hv
      exact Quaternion.normSq_eq_zero.mp hn
    refine ⟨completion 0 1 (by norm_num), ?_⟩
    rw [completion_north]
    apply Prod.ext <;> simp [projection, Hopf.x, Hopf.z, hx, hpole]
  · have hz : -1 < v.2 := by
      have hn := Quaternion.normSq_nonneg (a := v.1)
      unfold baseNormSq at hv
      have hz' : -1 ≤ v.2 := by nlinarith
      exact lt_of_le_of_ne hz' (Ne.symm hpole)
    let a := Real.sqrt ((1 + v.2) / 2)
    let b := (north a v.1).2
    have hs := north_sqrt_section v.2 v.1 hz hv
    change Quaternion.normSq (north a v.1).1 + Quaternion.normSq b = 1 ∧
      Hopf.x (north a v.1).1 b = v.1 ∧ Hopf.z (north a v.1).1 b = v.2 at hs
    have hnorm : a^2 + Quaternion.normSq b = 1 := by
      simpa [north, Quaternion.normSq_coe] using hs.1
    refine ⟨completion a b hnorm, ?_⟩
    rw [completion_north]
    exact Prod.ext hs.2.1 hs.2.2

theorem exists_point_reduction (v : Base) (hv : baseNormSq v = 1) :
    ∃ U : Sp2, baseAction U v = northPole := by
  obtain ⟨U,hU⟩ := exists_point_transfer v hv
  refine ⟨adjoint U, ?_⟩
  rw [← hU, baseAction_adjoint_left]

theorem inner_star (u v : Q) :
    LinkedTower.Curvature.inner (star u) (star v) = LinkedTower.Curvature.inner u v := by
  simp [LinkedTower.Curvature.inner]

theorem inner_north (v : Base) : baseInner northPole v = v.2 := by
  simp [baseInner, northPole, LinkedTower.Curvature.inner]

/-- All lifts and tangent directions are constructed. The source affine
directions u,v are conjugates of the transformed symmetric Hopf X directions. -/
theorem greatSphere_reduction (b0 b1 b2 : Base)
    (h0 : baseNormSq b0 = 1) (h1 : baseNormSq b1 = 1) (h2 : baseNormSq b2 = 1)
    (h01 : baseInner b0 b1 = 0) (h02 : baseInner b0 b2 = 0) (h12 : baseInner b1 b2 = 0) :
    ∃ (U : Sp2) (u v : Q),
      baseAction U b0 = northPole ∧
      baseAction U b1 = (star u,0) ∧ baseAction U b2 = (star v,0) ∧
      Quaternion.normSq u = 1 ∧ Quaternion.normSq v = 1 ∧
      LinkedTower.Curvature.inner u v = 0 := by
  obtain ⟨U,hU⟩ := exists_point_reduction b0 h0
  have hz1 : (baseAction U b1).2 = 0 := by
    have hi := baseAction_inner U b0 b1
    rw [hU, inner_north, h01] at hi
    exact hi
  have hz2 : (baseAction U b2).2 = 0 := by
    have hi := baseAction_inner U b0 b2
    rw [hU, inner_north, h02] at hi
    exact hi
  refine ⟨U, star (baseAction U b1).1, star (baseAction U b2).1, hU, ?_, ?_, ?_, ?_, ?_⟩
  · rw [star_star]
    exact Prod.ext rfl hz1
  · rw [star_star]
    exact Prod.ext rfl hz2
  · have hn := baseAction_normSq U b1
    rw [h1] at hn
    simpa [baseNormSq, hz1] using hn
  · have hn := baseAction_normSq U b2
    rw [h2] at hn
    simpa [baseNormSq, hz2] using hn
  · have hi := baseAction_inner U b1 b2
    rw [h12] at hi
    simpa [baseInner, hz1, hz2, inner_star] using hi

theorem transferred_span (U : Sp2) (b0 b1 b2 : Base) (u v : Q)
    (h0 : baseAction U b0 = northPole)
    (h1 : baseAction U b1 = (star u,0)) (h2 : baseAction U b2 = (star v,0))
    (c0 c1 c2 : ℝ) :
    baseAction U (c0 • b0 + c1 • b1 + c2 • b2) =
      (star (c1 • u + c2 • v), c0) := by
  rw [baseAction_add, baseAction_add, baseAction_smul, baseAction_smul, baseAction_smul,
    h0, h1, h2]
  simp [northPole]

def sourceAffine (v : Base) : Q := (1 / (1 + v.2)) • star v.1

/-- Explicit symmetric-Hopf to source-affine conversion, including conjugation. -/
theorem north_sourceAffine (a z : ℝ) (X : Q) (ha : a ≠ 0)
    (ha2 : a^2 = (1+z)/2) :
    (north a X).2 * ((north a X).1)⁻¹ = sourceAffine (X,z) := by
  simp only [north, ← Quaternion.coe_inv, smul_mul_assoc, Quaternion.mul_coe_eq_smul,
    smul_smul, sourceAffine]
  congr 1
  have hz : 1+z = 2*a^2 := by linarith
  rw [hz]
  field_simp

theorem transferred_source_plane (U : Sp2) (b0 b1 b2 : Base) (u v : Q)
    (h0 : baseAction U b0 = northPole)
    (h1 : baseAction U b1 = (star u,0)) (h2 : baseAction U b2 = (star v,0))
    (c0 c1 c2 : ℝ) :
    sourceAffine (baseAction U (c0 • b0 + c1 • b1 + c2 • b2)) =
      (c1 / (1+c0)) • u + (c2 / (1+c0)) • v := by
  rw [transferred_span U b0 b1 b2 u v h0 h1 h2]
  simp [sourceAffine, smul_add, smul_smul, div_eq_mul_inv, mul_comm]

end
end LinkedTower.Sp2Transfer
