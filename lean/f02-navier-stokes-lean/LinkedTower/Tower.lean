import LinkedTower.Hopf
import Mathlib.Tactic.NoncommRing

/-!
# Tower left/right actions and carried local sections

Source: Perceivers_Tower_Proof_Note.tex, Theorem A(i), Lemma C,
Theorem B and composition section; tower_math.py `ad`, `listing`, `carried`.
The local section numerator and its normalized projection are checked here.
The global Stokes/holonomy-area argument is not replaced by an algebraic assertion.
-/
namespace LinkedTower.Tower
open LinkedTower.Hopf

def adjoint (a d : Q) : Q := a * d * star a

theorem left_hopf_action (a q : Q) :
    direction (a * q) = adjoint a (direction q) := by
  simp [direction, adjoint, star_mul, mul_assoc]

theorem fibre_connection_left_invariant (a q v : Q)
    (ha : Quaternion.normSq a = 1) :
    star (a * q) * (a * v) = star q * v := by
  rw [star_mul]
  calc
    star q * star a * (a * v) = star q * (star a * a) * v := by noncomm_ring
    _ = star q * v := by rw [unit_star_mul a ha, mul_one]

theorem nested_actions (a q b : Q) : a * (q * b) = (a * q) * b :=
  (mul_assoc a q b).symm

/-- The right factor acts first inside conjugation; it is not discarded. -/
theorem nested_hopf (a q b : Q) :
    direction (a * q * b) = adjoint a (adjoint q (adjoint b qi)) := by
  simp [direction, adjoint, star_mul, mul_assoc]

def numerator (d primary : Q) : Q := 1 - d * primary

theorem numerator_intertwines (d primary : Q)
    (hd : d * d = -1) (hp : primary * primary = -1) :
    numerator d primary * primary = d * numerator d primary := by
  unfold numerator
  calc
    (1 - d * primary) * primary = primary - d * (primary * primary) := by noncomm_ring
    _ = primary + d := by rw [hp]; noncomm_ring
    _ = d - (d * d) * primary := by rw [hd]; noncomm_ring
    _ = d * (1 - d * primary) := by noncomm_ring

/-- Explicit domain certificate: the numerator vanishes exactly at the antipode. -/
theorem numerator_zero_iff (d primary : Q) (hp : primary * primary = -1) :
    numerator d primary = 0 ↔ d = -primary := by
  constructor
  · intro hn
    have hdp : d * primary = 1 := by
      exact (sub_eq_zero.mp hn).symm
    have h := congrArg (fun x : Q => x * primary) hdp
    rw [mul_assoc, hp, mul_neg_one, one_mul] at h
    exact neg_eq_iff_eq_neg.mp h
  · intro hd
    simp [numerator, hd, hp]

theorem carried_numerator (a d primary : Q) (ha : Quaternion.normSq a = 1) :
    a * numerator (star a * d * a) primary =
      numerator d (adjoint a primary) * a := by
  unfold numerator adjoint
  have hl := unit_mul_star a ha
  have hr := unit_star_mul a ha
  simp only [mul_sub, sub_mul, mul_one, one_mul, mul_assoc]
  simp only [← mul_assoc a (star a) (d * (a * primary)), hl, one_mul,
    hr, mul_one]

/-- A normalized intertwining numerator yields the original Hopf section equation. -/
theorem normalized_section_projection (d primary q : Q) (r : ℝ)
    (hd : d * d = -1) (hp : primary * primary = -1)
    (hq : q = r • numerator d primary) (hunit : Quaternion.normSq q = 1) :
    q * primary * star q = d := by
  have hinter : q * primary = d * q := by
    rw [hq, smul_mul_assoc, mul_smul_comm, numerator_intertwines d primary hd hp]
  rw [hinter, mul_assoc, unit_mul_star q hunit, mul_one]

noncomputable def listing (d primary : Q) : Q :=
  spin (Real.sqrt (Quaternion.normSq (numerator d primary))) (numerator d primary)

theorem listing_unit (d primary : Q) (hp : primary * primary = -1)
    (hdomain : d ≠ -primary) : Quaternion.normSq (listing d primary) = 1 := by
  have hn : numerator d primary ≠ 0 := by
    intro h
    exact hdomain ((numerator_zero_iff d primary hp).mp h)
  have hnpos : 0 < Quaternion.normSq (numerator d primary) :=
    lt_of_le_of_ne (Quaternion.normSq_nonneg) (Ne.symm (Quaternion.normSq_ne_zero.mpr hn))
  exact spin_unit _ _ (ne_of_gt (Real.sqrt_pos.mpr hnpos))
    (Real.sq_sqrt (le_of_lt hnpos)).symm

/-- Evaluable normalized section, with the actual excluded-antipode domain. -/
theorem listing_projection (d primary : Q)
    (hd : d * d = -1) (hp : primary * primary = -1) (hdomain : d ≠ -primary) :
    listing d primary * primary * star (listing d primary) = d := by
  exact normalized_section_projection d primary (listing d primary)
    (1 / Real.sqrt (Quaternion.normSq (numerator d primary))) hd hp rfl
    (listing_unit d primary hp hdomain)

theorem carried_numerator_norm (a d primary : Q) (ha : Quaternion.normSq a = 1) :
    Quaternion.normSq (numerator (star a * d * a) primary) =
      Quaternion.normSq (numerator d (adjoint a primary)) := by
  have h := congrArg Quaternion.normSq (carried_numerator a d primary ha)
  simpa only [map_mul, ha, one_mul, mul_one] using h

/-- Theorem B(iii), including its actual square-root normalization. -/
theorem carried_listing (a d primary : Q) (ha : Quaternion.normSq a = 1) :
    a * listing (star a * d * a) primary = listing d (adjoint a primary) * a := by
  unfold listing spin
  rw [carried_numerator_norm a d primary ha, mul_smul_comm, smul_mul_assoc,
    carried_numerator a d primary ha]

/-- A commuting phase preserves the primary, not every point of the sky. -/
theorem commuting_primary_fixed (a primary : Q) (ha : Quaternion.normSq a = 1)
    (hcomm : a * primary = primary * a) : adjoint a primary = primary := by
  unfold adjoint
  rw [hcomm, mul_assoc, unit_mul_star a ha, mul_one]

theorem carried_listing_commuting (a d primary : Q) (ha : Quaternion.normSq a = 1)
    (hcomm : a * primary = primary * a) :
    a * listing (star a * d * a) primary = listing d primary * a := by
  rw [carried_listing a d primary ha, commuting_primary_fixed a primary ha hcomm]

/-- Carried section projects back to the same direction in the original reference. -/
theorem carried_projection (a d q : Q) (ha : Quaternion.normSq a = 1)
    (hq : direction q = star a * d * a) : direction (a * q) = d := by
  rw [left_hopf_action, hq]
  unfold adjoint
  calc
    a * (star a * d * a) * star a = (a * star a) * d * (a * star a) := by noncomm_ring
    _ = d := by rw [unit_mul_star a ha, one_mul, mul_one]

/-- The joint scalar term retains all three mixed vector contributions. -/
theorem joint_scalar (a b : Q) :
    (a * b).re = a.re * b.re -
      (a.imI * b.imI + a.imJ * b.imJ + a.imK * b.imK) := by
  simp
  ring

end LinkedTower.Tower
