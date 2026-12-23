import Mathlib.Algebra.Quaternion
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The supplied right-action quaternionic Hopf coordinates

Source: `sources/linked/geometry/README.md`, sections 1–4.
Quaternion signs are retained. Charts are used only with positive real
normalizers; no global section or canonical spin lift is postulated.
-/

namespace LinkedTower.Hopf

noncomputable section

open scoped Quaternion

abbrev Q := Quaternion ℝ

def x (q₀ q₁ : Q) : Q := (2 : ℝ) • (q₀ * star q₁)
def z (q₀ q₁ : Q) : ℝ := Quaternion.normSq q₀ - Quaternion.normSq q₁

/-- The actual five real coordinates have unit squared Euclidean norm. -/
theorem projection_sphere (q₀ q₁ : Q)
    (h : Quaternion.normSq q₀ + Quaternion.normSq q₁ = 1) :
    Quaternion.normSq (x q₀ q₁) + z q₀ q₁ ^ 2 = 1 := by
  simp only [x, z, Quaternion.normSq_smul, map_mul, Quaternion.normSq_star]
  have hsq := congrArg (fun t : ℝ => t ^ 2) h
  nlinarith only [hsq]

theorem unit_mul_star (r : Q) (hr : Quaternion.normSq r = 1) :
    r * star r = 1 := by
  rw [Quaternion.self_mul_star, hr, Quaternion.coe_one]

theorem unit_star_mul (r : Q) (hr : Quaternion.normSq r = 1) :
    star r * r = 1 := by
  rw [Quaternion.star_mul_self, hr, Quaternion.coe_one]

theorem unit_inverse (r : Q) (hr : Quaternion.normSq r = 1) : r⁻¹ = star r := by
  rw [Quaternion.inv_def, hr, inv_one, one_smul]

/-- A common right unit-quaternion action preserves the S⁴ projection. -/
theorem right_action_x (q₀ q₁ r : Q) (hr : Quaternion.normSq r = 1) :
    x (q₀ * r) (q₁ * r) = x q₀ q₁ := by
  unfold x
  congr 1
  rw [star_mul]
  calc
    q₀ * r * (star r * star q₁) = q₀ * (r * star r) * star q₁ := by
      simp only [mul_assoc]
    _ = q₀ * star q₁ := by rw [unit_mul_star r hr, mul_one]

theorem right_action_z (q₀ q₁ r : Q) (hr : Quaternion.normSq r = 1) :
    z (q₀ * r) (q₁ * r) = z q₀ q₁ := by
  simp [z, map_mul, hr]

theorem two_sided_norm_preserved (gout q gin : Q)
    (ho : Quaternion.normSq gout = 1) (hi : Quaternion.normSq gin = 1) :
    Quaternion.normSq (star gout * q * gin) = Quaternion.normSq q := by
  simp [map_mul, ho, hi]

theorem simultaneous_sign_x (q₀ q₁ : Q) : x (-q₀) (-q₁) = x q₀ q₁ := by
  simp [x]

theorem simultaneous_sign_z (q₀ q₁ : Q) : z (-q₀) (-q₁) = z q₀ q₁ := by
  simp [z]

/-- The supplied imaginary unit specifies the derived S² convention. -/
def qi : Q := ⟨0, 1, 0, 0⟩
def qj : Q := ⟨0, 0, 1, 0⟩
def qk : Q := ⟨0, 0, 0, 1⟩
def direction (h : Q) : Q := h * qi * star h

theorem qi_norm : Quaternion.normSq qi = 1 := by
  norm_num [qi, Quaternion.normSq_def']

theorem direction_norm (h : Q) (hh : Quaternion.normSq h = 1) :
    Quaternion.normSq (direction h) = 1 := by
  simp [direction, map_mul, qi_norm, hh]

theorem direction_real_zero (h : Q) : (direction h).re = 0 := by
  simp [direction, qi]
  ring

theorem direction_sign (h : Q) : direction (-h) = direction h := by
  simp [direction]

/-- The local direction transforms by conjugation, not equality of triples. -/
theorem direction_overlap (g h : Q) :
    direction (star g * h) = star g * direction h * g := by
  simp [direction, star_mul, mul_assoc]

theorem signed_quaternion_distinct (h : Q) (hh : Quaternion.normSq h = 1) :
    h ≠ -h := by
  intro he
  have hn : h = 0 := by
    have htwo : (2 : ℝ) • h = 0 := by
      simpa only [two_smul, neg_add_cancel] using congrArg (fun q : Q => q + h) he
    exact (smul_eq_zero.mp htwo).resolve_left (by norm_num)
  simp [hn] at hh

theorem i_mul_j : qi * qj = qk := by
  ext <;> norm_num [qi, qj, qk]

theorem j_mul_i : qj * qi = -qk := by
  ext <;> norm_num [qi, qj, qk]

theorem order_matters : qi * qj ≠ qj * qi := by
  rw [i_mul_j, j_mul_i]
  intro h
  have hk := congrArg (fun q : Q => q.imK) h
  norm_num [qk] at hk

/-- Parameterized north chart. Its positive parameter is √((1+z)/2). -/
def north (a : ℝ) (X : Q) : Q × Q :=
  ((a : Q), (1 / (2 * a) : ℝ) • star X)

/-- Parameterized south chart. Its positive parameter is √((1-z)/2). -/
def south (b : ℝ) (X : Q) : Q × Q :=
  ((1 / (2 * b) : ℝ) • X, (b : Q))

theorem north_x (a : ℝ) (X : Q) (ha : a ≠ 0) :
    x (north a X).1 (north a X).2 = X := by
  simp only [x, north, Quaternion.star_smul, star_star,
    Quaternion.coe_mul_eq_smul, smul_smul]
  have hc : (2 : ℝ) * (a * (1 / (2 * a))) = 1 := by field_simp
  rw [hc, one_smul]

theorem south_x (b : ℝ) (X : Q) (hb : b ≠ 0) :
    x (south b X).1 (south b X).2 = X := by
  simp only [x, south, Quaternion.star_coe, smul_mul_assoc,
    Quaternion.mul_coe_eq_smul, smul_smul]
  have hc : (2 : ℝ) * (1 / (2 * b) * b) = 1 := by field_simp
  rw [hc, one_smul]

theorem north_normalizer_positive (z₀ : ℝ) (hz : -1 < z₀) :
    0 < Real.sqrt ((1 + z₀) / 2) := by
  apply Real.sqrt_pos.2
  linarith

theorem south_normalizer_positive (z₀ : ℝ) (hz : z₀ < 1) :
    0 < Real.sqrt ((1 - z₀) / 2) := by
  apply Real.sqrt_pos.2
  linarith

theorem charts_cover (z₀ : ℝ) : -1 < z₀ ∨ z₀ < 1 := by
  by_cases h : -1 < z₀
  · exact Or.inl h
  · exact Or.inr (by linarith)

theorem north_excluded_pole : Real.sqrt ((1 + (-1 : ℝ)) / 2) = 0 := by norm_num
theorem south_excluded_pole : Real.sqrt ((1 - (1 : ℝ)) / 2) = 0 := by norm_num

theorem north_squared_coordinate (a z₀ : ℝ) (X : Q)
    (ha : a ^ 2 = (1 + z₀) / 2)
    (hs : Quaternion.normSq X + z₀ ^ 2 = 1) :
    Quaternion.normSq X = 4 * a ^ 2 * (1 - a ^ 2) := by
  have hz : z₀ = 2 * a ^ 2 - 1 := by linarith
  rw [hz] at hs
  nlinarith

theorem north_second_norm (a z₀ : ℝ) (X : Q) (ha0 : a ≠ 0)
    (ha : a ^ 2 = (1 + z₀) / 2)
    (hs : Quaternion.normSq X + z₀ ^ 2 = 1) :
    Quaternion.normSq (north a X).2 = 1 - a ^ 2 := by
  simp only [north, Quaternion.normSq_smul, Quaternion.normSq_star]
  rw [north_squared_coordinate a z₀ X ha hs]
  field_simp
  ring

theorem north_section (a z₀ : ℝ) (X : Q) (ha0 : a ≠ 0)
    (ha : a ^ 2 = (1 + z₀) / 2)
    (hs : Quaternion.normSq X + z₀ ^ 2 = 1) :
    Quaternion.normSq (north a X).1 + Quaternion.normSq (north a X).2 = 1 ∧
    x (north a X).1 (north a X).2 = X ∧ z (north a X).1 (north a X).2 = z₀ := by
  have hn := north_second_norm a z₀ X ha0 ha hs
  have hf : Quaternion.normSq (north a X).1 = a ^ 2 := by simp [north, Quaternion.normSq_coe]
  refine ⟨?_, north_x a X ha0, ?_⟩
  · rw [hf, hn]; ring
  · unfold z; rw [hf, hn]; linarith

theorem south_first_norm (b z₀ : ℝ) (X : Q) (hb0 : b ≠ 0)
    (hb : b ^ 2 = (1 - z₀) / 2)
    (hs : Quaternion.normSq X + z₀ ^ 2 = 1) :
    Quaternion.normSq (south b X).1 = 1 - b ^ 2 := by
  have hX : Quaternion.normSq X = 4 * b ^ 2 * (1 - b ^ 2) := by
    have hz : z₀ = 1 - 2 * b ^ 2 := by linarith
    rw [hz] at hs
    nlinarith
  simp only [south, Quaternion.normSq_smul]
  rw [hX]
  field_simp
  ring

theorem south_section (b z₀ : ℝ) (X : Q) (hb0 : b ≠ 0)
    (hb : b ^ 2 = (1 - z₀) / 2)
    (hs : Quaternion.normSq X + z₀ ^ 2 = 1) :
    Quaternion.normSq (south b X).1 + Quaternion.normSq (south b X).2 = 1 ∧
    x (south b X).1 (south b X).2 = X ∧ z (south b X).1 (south b X).2 = z₀ := by
  have hn := south_first_norm b z₀ X hb0 hb hs
  have hf : Quaternion.normSq (south b X).2 = b ^ 2 := by simp [south, Quaternion.normSq_coe]
  refine ⟨?_, south_x b X hb0, ?_⟩
  · rw [hf, hn]; ring
  · unfold z; rw [hf, hn]; linarith

/-- The source chart, evaluated at its actual positive square-root normalizer. -/
theorem north_sqrt_section (z₀ : ℝ) (X : Q) (hz : -1 < z₀)
    (hs : Quaternion.normSq X + z₀ ^ 2 = 1) :
    let a := Real.sqrt ((1 + z₀) / 2)
    Quaternion.normSq (north a X).1 + Quaternion.normSq (north a X).2 = 1 ∧
    x (north a X).1 (north a X).2 = X ∧ z (north a X).1 (north a X).2 = z₀ := by
  apply north_section
  · exact ne_of_gt (north_normalizer_positive z₀ hz)
  · apply Real.sq_sqrt; linarith
  · exact hs

theorem south_sqrt_section (z₀ : ℝ) (X : Q) (hz : z₀ < 1)
    (hs : Quaternion.normSq X + z₀ ^ 2 = 1) :
    let b := Real.sqrt ((1 - z₀) / 2)
    Quaternion.normSq (south b X).1 + Quaternion.normSq (south b X).2 = 1 ∧
    x (south b X).1 (south b X).2 = X ∧ z (south b X).1 (south b X).2 = z₀ := by
  apply south_section
  · exact ne_of_gt (south_normalizer_positive z₀ hz)
  · apply Real.sq_sqrt; linarith
  · exact hs

def transition (a b : ℝ) (X : Q) : Q := (1 / (2 * a * b) : ℝ) • X

theorem overlap_squared_coordinate (a b z₀ : ℝ) (X : Q)
    (ha : a ^ 2 = (1 + z₀) / 2) (hb : b ^ 2 = (1 - z₀) / 2)
    (hs : Quaternion.normSq X + z₀ ^ 2 = 1) :
    Quaternion.normSq X = (2 * a * b) ^ 2 := by
  rw [north_squared_coordinate a z₀ X ha hs]
  have ht : 1 - a ^ 2 = b ^ 2 := by linarith
  rw [ht]
  ring

theorem transition_unit (a b : ℝ) (X : Q) (ha : a ≠ 0) (hb : b ≠ 0)
    (hX : Quaternion.normSq X = (2 * a * b) ^ 2) :
    Quaternion.normSq (transition a b X) = 1 := by
  simp only [transition, Quaternion.normSq_smul]
  rw [hX]
  field_simp

/-- This is exactly X/|X|, with the positive root and signed X retained. -/
theorem transition_normalized (a b : ℝ) (X : Q) (ha : 0 < a) (hb : 0 < b)
    (hX : Quaternion.normSq X = (2 * a * b) ^ 2) :
    transition a b X = (1 / Real.sqrt (Quaternion.normSq X) : ℝ) • X := by
  rw [hX, Real.sqrt_sq (by positivity : 0 ≤ 2 * a * b)]
  rfl

theorem overlap_nonzero (a b : ℝ) (X : Q) (ha : 0 < a) (hb : 0 < b)
    (hX : Quaternion.normSq X = (2 * a * b) ^ 2) : X ≠ 0 := by
  intro hx
  simp only [hx, map_zero] at hX
  have hp : 0 < (2 * a * b) ^ 2 := sq_pos_of_pos (by positivity)
  linarith

/-- Ordered right action of the signed transition on the first chart component. -/
theorem transition_first (a b : ℝ) (X : Q) (ha : a ≠ 0) (hb : b ≠ 0) :
    (north a X).1 * transition a b X = (south b X).1 := by
  simp only [north, south, transition, Quaternion.coe_mul_eq_smul, smul_smul]
  have hc : a * (1 / (2 * a * b)) = 1 / (2 * b) := by field_simp
  rw [hc]

theorem transition_second (a b : ℝ) (X : Q) (ha : a ≠ 0) (hb : b ≠ 0)
    (hX : Quaternion.normSq X = (2 * a * b) ^ 2) :
    (north a X).2 * transition a b X = (south b X).2 := by
  simp only [north, south, transition, smul_mul_assoc, mul_smul_comm, smul_smul]
  rw [Quaternion.star_mul_self, hX]
  rw [Quaternion.smul_coe]
  congr 1
  field_simp

def spin (a : ℝ) (q : Q) : Q := (1 / a : ℝ) • q

theorem spin_unit (a : ℝ) (q : Q) (ha : a ≠ 0)
    (hq : Quaternion.normSq q = a ^ 2) : Quaternion.normSq (spin a q) = 1 := by
  simp only [spin, Quaternion.normSq_smul]
  rw [hq]
  field_simp

theorem real_times_spin (a : ℝ) (q : Q) (ha : a ≠ 0) :
    (a : Q) * spin a q = q := by
  simp [spin, Quaternion.coe_mul_eq_smul, smul_smul, ha]

theorem north_state_second (a : ℝ) (q₀ q₁ : Q) (ha : a ≠ 0)
    (hq : Quaternion.normSq q₀ = a ^ 2) :
    (north a (x q₀ q₁)).2 * spin a q₀ = q₁ := by
  simp only [north, x, spin, Quaternion.star_smul, star_mul, star_star,
    smul_smul, smul_mul_assoc, mul_smul_comm, mul_assoc]
  rw [Quaternion.star_mul_self, hq, Quaternion.mul_coe_eq_smul, smul_smul]
  have hc : (1 / a * (1 / (2 * a) * 2)) * a ^ 2 = (1 : ℝ) := by field_simp
  rw [hc, one_smul]

theorem south_state_first (b : ℝ) (q₀ q₁ : Q) (hb : b ≠ 0)
    (hq : Quaternion.normSq q₁ = b ^ 2) :
    (south b (x q₀ q₁)).1 * spin b q₁ = q₀ := by
  simp only [south, x, spin, smul_smul, smul_mul_assoc, mul_smul_comm, mul_assoc]
  rw [Quaternion.star_mul_self, hq, Quaternion.mul_coe_eq_smul, smul_smul]
  have hc : (1 / b * (1 / (2 * b) * 2)) * b ^ 2 = (1 : ℝ) := by field_simp
  rw [hc, one_smul]

theorem north_state_reconstruction (a : ℝ) (q₀ q₁ : Q) (ha : a ≠ 0)
    (hq : Quaternion.normSq q₀ = a ^ 2) :
    ((north a (x q₀ q₁)).1 * spin a q₀,
      (north a (x q₀ q₁)).2 * spin a q₀) = (q₀, q₁) := by
  apply Prod.ext
  · exact real_times_spin a q₀ ha
  · exact north_state_second a q₀ q₁ ha hq

theorem south_state_reconstruction (b : ℝ) (q₀ q₁ : Q) (hb : b ≠ 0)
    (hq : Quaternion.normSq q₁ = b ^ 2) :
    ((south b (x q₀ q₁)).1 * spin b q₁,
      (south b (x q₀ q₁)).2 * spin b q₁) = (q₀, q₁) := by
  apply Prod.ext
  · exact south_state_first b q₀ q₁ hb hq
  · exact real_times_spin b q₁ hb

/-- The signed local spins are related by the inverse transition, in this order. -/
theorem spin_overlap (a b : ℝ) (q₀ q₁ : Q) (ha : a ≠ 0) (hb : b ≠ 0)
    (hq : Quaternion.normSq q₀ = a ^ 2) :
    spin b q₁ = star (transition a b (x q₀ q₁)) * spin a q₀ := by
  simp only [spin, transition, x, Quaternion.star_smul, star_mul, star_star,
    smul_smul, smul_mul_assoc, mul_smul_comm, mul_assoc]
  rw [Quaternion.star_mul_self, hq, Quaternion.mul_coe_eq_smul, smul_smul]
  have hc : (1 / a * (1 / (2 * (a * b)) * 2)) * a ^ 2 = 1 / b := by
    field_simp
  rw [hc]

/-- For a normalized source state these are the normalizers used in the calculator. -/
theorem state_normalizers (q₀ q₁ : Q)
    (hs : Quaternion.normSq q₀ + Quaternion.normSq q₁ = 1) :
    (1 + z q₀ q₁) / 2 = Quaternion.normSq q₀ ∧
    (1 - z q₀ q₁) / 2 = Quaternion.normSq q₁ := by
  unfold z
  constructor <;> linarith

end
end LinkedTower.Hopf
