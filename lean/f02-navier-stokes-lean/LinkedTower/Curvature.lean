import LinkedTower.Hopf

/-!
# Tower curvature: equality of the supplied analytic coefficient formulas

Source: `sources/tower/tower_math.py`, `curvature_direct` and
`curvature_closed`, and the corresponding formula in the proof note.
The vectors u,v are arbitrary real quaternions, not selected basis indices.
This file checks the equality of the explicit formulas. It does not assume
or assert that exterior derivatives, Stokes transport, or ODE solutions
have already been constructed in Lean.
-/

namespace LinkedTower.Curvature

noncomputable section

open scoped Quaternion

abbrev Q := Quaternion ℝ

def inner (x u : Q) : ℝ :=
  x.re * u.re + x.imI * u.imI + x.imJ * u.imJ + x.imK * u.imK

def imaginary (q : Q) : Q := ⟨0, q.imI, q.imJ, q.imK⟩

def denominator (x : Q) : ℝ := 1 + Quaternion.normSq x

def numerator (x u : Q) : Q := imaginary (star x * u)

def alternating (u v : Q) : Q := star u * v - star v * u

def commutator (a b : Q) : Q := a * b - b * a

def radialTerm (x u v : Q) : Q :=
  (2 * inner x u) • numerator x v - (2 * inner x v) • numerator x u

def curvatureDirect (x u v : Q) : Q :=
  (1 / denominator x : ℝ) • alternating u v -
  (1 / denominator x ^ 2 : ℝ) • radialTerm x u v +
  (1 / denominator x ^ 2 : ℝ) • commutator (numerator x u) (numerator x v)

def curvatureClosed (x u v : Q) : Q :=
  (1 / denominator x ^ 2 : ℝ) • alternating u v

theorem denominator_positive (x : Q) : 0 < denominator x := by
  unfold denominator
  have hn : 0 ≤ Quaternion.normSq x := Quaternion.normSq_nonneg
  linarith

theorem denominator_nonzero (x : Q) : denominator x ≠ 0 :=
  ne_of_gt (denominator_positive x)

/-- Exact polynomial cancellation, including the ordered nonabelian commutator. -/
theorem numerator_identity (x u v : Q) :
    denominator x • alternating u v - radialTerm x u v +
      commutator (numerator x u) (numerator x v) = alternating u v := by
  ext <;>
    simp [denominator, alternating, radialTerm, commutator, numerator, imaginary,
      inner, Quaternion.normSq_def'] <;> ring

/-- The analytic direct expression equals the closed curvature for every x,u,v. -/
theorem direct_eq_closed (x u v : Q) :
    curvatureDirect x u v = curvatureClosed x u v := by
  have hd := denominator_nonzero x
  calc
    curvatureDirect x u v =
        (1 / denominator x ^ 2 : ℝ) •
          (denominator x • alternating u v - radialTerm x u v +
            commutator (numerator x u) (numerator x v)) := by
      ext <;> simp only [curvatureDirect, Quaternion.re_add, Quaternion.re_sub,
        Quaternion.imI_add, Quaternion.imI_sub, Quaternion.imJ_add,
        Quaternion.imJ_sub, Quaternion.imK_add, Quaternion.imK_sub,
        Quaternion.re_smul, Quaternion.imI_smul, Quaternion.imJ_smul,
        Quaternion.imK_smul, smul_eq_mul] <;> field_simp
    _ = curvatureClosed x u v := by rw [numerator_identity]; rfl

end
end LinkedTower.Curvature
