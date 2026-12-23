import LinkedTower.PhaseQuantization
import Mathlib.Analysis.Complex.Circle

/-! Faithful circle coordinates for the fixed great-sphere reduction.
The quaternion sign is retained by an injective embedding. -/
namespace LinkedTower.CircleScalars
open LinkedTower.Hopf LinkedTower.CircleTransport LinkedTower.PhaseQuantization
noncomputable section

def axis : Q := (Complex.I : Q)

theorem axis_pure : axis.re = 0 := rfl
theorem axis_unit : Quaternion.normSq axis = 1 := by simp [axis,Quaternion.normSq_def']

def embed (z : Circle) : Q := Quaternion.ofComplex (z : ℂ)

theorem embed_injective : Function.Injective embed := by
  intro z w h
  apply Circle.ext
  apply Complex.ext
  · exact congrArg (fun q : Q => q.re) h
  · exact congrArg (fun q : Q => q.imI) h

theorem embed_one : embed 1 = 1 := by simp [embed]
theorem embed_mul (z w : Circle) : embed (z*w) = embed z * embed w := by simp [embed]
theorem embed_inv (z : Circle) : embed z⁻¹ = star (embed z) := by
  rw [embed,Circle.coe_inv_eq_conj]
  ext <;> simp [embed]

theorem embed_unit (z : Circle) : Quaternion.normSq (embed z) = 1 := by
  have h := Circle.normSq_coe z
  simpa [embed,Quaternion.normSq_def',Complex.normSq_apply,pow_two] using h

theorem embed_commutes (z : Circle) : embed z * axis = axis * embed z := by
  change Quaternion.ofComplex (z:ℂ) * Quaternion.ofComplex Complex.I = _
  rw [← map_mul, mul_comm, map_mul]
  rfl

theorem commuting_coordinates (q : Q) (h : q*axis=axis*q) : q.imJ=0 ∧ q.imK=0 := by
  have hj := congrArg (fun q : Q => q.imJ) h
  have hk := congrArg (fun q : Q => q.imK) h
  simp [axis] at hj hk
  constructor <;> linarith

def recover (q : Q) (hu : Quaternion.normSq q=1) (hc : q*axis=axis*q) : Circle := by
  let z : ℂ := ⟨q.re,q.imI⟩
  have hz : Complex.normSq z = 1 := by
    obtain ⟨hj,hk⟩ := commuting_coordinates q hc
    simpa [Quaternion.normSq_def',Complex.normSq_apply,z,hj,hk,pow_two] using hu
  refine ⟨z,mem_sphere_zero_iff_norm.2 ?_⟩
  have hh := Complex.normSq_eq_norm_sq z
  nlinarith [norm_nonneg z]

theorem embed_recover (q : Q) (hu : Quaternion.normSq q=1) (hc : q*axis=axis*q) :
    embed (recover q hu hc) = q := by
  obtain ⟨hj,hk⟩ := commuting_coordinates q hc
  ext <;> simp [embed,recover,hj,hk]

def areaCircle (A : ℝ) : Circle := Circle.exp (-A/2)

theorem embed_exp (t : ℝ) : embed (Circle.exp t) = phase axis t := by
  ext <;> simp [embed,Circle.coe_exp,Complex.exp_mul_I,phase,axis,
    ← Complex.ofReal_cos,← Complex.ofReal_sin]

theorem embed_areaCircle (A : ℝ) : embed (areaCircle A) = areaPhase axis A :=
  embed_exp (-A/2)

theorem areaCircle_zero : areaCircle 0 = 1 := by simp [areaCircle]
theorem areaCircle_add (A B : ℝ) : areaCircle (A+B) = areaCircle A * areaCircle B := by
  exact congrArg Circle.exp (show -(A+B)/2 = -A/2 + -B/2 by ring) |>.trans
    (Circle.exp_add _ _)
theorem areaCircle_neg (A : ℝ) : areaCircle (-A) = (areaCircle A)⁻¹ := by
  exact congrArg Circle.exp (show -(-A)/2 = -(-A/2) by ring) |>.trans (Circle.exp_neg _)

theorem areaCircle_eq_iff (A B : ℝ) :
    areaCircle A=areaCircle B ↔ ∃ k:ℤ, A-B=4*Real.pi*k := by
  rw [← embed_injective.eq_iff,embed_areaCircle,embed_areaCircle]
  exact areaPhase_eq_iff axis axis_pure axis_unit A B

end
end LinkedTower.CircleScalars
