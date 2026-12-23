import Mathlib.Analysis.Real.Sqrt
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.Algebra.Module.Pi
import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

/-!
# Anchored fourteen-coordinate S¹³ reference encoding

Source: `sources/linked/s13/README.md`, sections 2–4.  The blocks below
contain exactly 4 + 5 + 3 + 1 + 1 = 14 real coordinates.  Signed spin,
all five stretch coordinates and the entire source vector are retained.
This file does not select a global frame, identify opposite spin lifts,
or claim that the fourteen coordinates include an arbitrary history.
-/
namespace LinkedTower.S13

open scoped BigOperators

noncomputable section

def sqNorm {n : ℕ} (x : Fin n → ℝ) : ℝ := ∑ i, (x i) ^ 2

theorem sqNorm_nonneg {n : ℕ} (x : Fin n → ℝ) : 0 ≤ sqNorm x := by
  exact Finset.sum_nonneg (fun i _ => sq_nonneg (x i))

@[simp] theorem sqNorm_zero {n : ℕ} : sqNorm (fun _ : Fin n => (0 : ℝ)) = 0 := by
  simp [sqNorm]

@[simp] theorem sqNorm_div {n : ℕ} (x : Fin n → ℝ) (r : ℝ) :
    sqNorm (fun i => x i / r) = sqNorm x / r ^ 2 := by
  simp only [sqNorm, div_pow]
  exact (Finset.sum_div _ _ _).symm

@[simp] theorem sqNorm_append {n m : ℕ} (x : Fin n → ℝ) (y : Fin m → ℝ) :
    sqNorm (Fin.append x y) = sqNorm x + sqNorm y := by
  simp [sqNorm, Fin.sum_univ_add]

@[simp] theorem sqNorm_neg {n : ℕ} (x : Fin n → ℝ) :
    sqNorm (fun i => -x i) = sqNorm x := by
  simp [sqNorm]

@[ext] structure Payload where
  q : Fin 4 → ℝ
  b : Fin 5 → ℝ
  v : Fin 3 → ℝ
  alpha : ℝ

@[ext] structure Point where
  q : Fin 4 → ℝ
  b : Fin 5 → ℝ
  v : Fin 3 → ℝ
  alpha : ℝ
  anchor : ℝ

/-- Literal fourteen-coordinate vector, in exactly the Python encoder order. -/
def coordinates (z : Point) : Fin 14 → ℝ :=
  Fin.append z.q (Fin.append z.b (Fin.append z.v ![z.alpha, z.anchor]))

theorem coordinates_sqNorm (z : Point) :
    sqNorm (coordinates z) =
      sqNorm z.q + sqNorm z.b + sqNorm z.v + z.alpha ^ 2 + z.anchor ^ 2 := by
  simp only [coordinates, sqNorm_append]
  simp [sqNorm, Fin.sum_univ_two]
  ring

def Admissible (p : Payload) : Prop := sqNorm p.q = 1 ∧ 0 ≤ p.alpha

def energy (p : Payload) : ℝ := 2 + sqNorm p.b + sqNorm p.v + p.alpha ^ 2

def rho (p : Payload) : ℝ := Real.sqrt (energy p)

def encode (p : Payload) : Point where
  q := fun i => p.q i / rho p
  b := fun i => p.b i / rho p
  v := fun i => p.v i / rho p
  alpha := p.alpha / rho p
  anchor := 1 / rho p

def decode (z : Point) : Payload where
  q := fun i => z.q i / z.anchor
  b := fun i => z.b i / z.anchor
  v := fun i => z.v i / z.anchor
  alpha := z.alpha / z.anchor

/-- The Euclidean sphere equation in the explicit fourteen block coordinates. -/
def OnSphere (z : Point) : Prop :=
  sqNorm z.q + sqNorm z.b + sqNorm z.v + z.alpha ^ 2 + z.anchor ^ 2 = 1

/-- Exactly the source's constrained image, including its alpha = 0 boundary. -/
def InImage (z : Point) : Prop :=
  OnSphere z ∧ 0 < z.anchor ∧ sqNorm z.q = z.anchor ^ 2 ∧ 0 ≤ z.alpha

theorem energy_ge_two (p : Payload) : 2 ≤ energy p := by
  have hb := sqNorm_nonneg p.b
  have hv := sqNorm_nonneg p.v
  have ha := sq_nonneg p.alpha
  dsimp [energy]
  linarith

theorem rho_pos (p : Payload) : 0 < rho p := by
  apply Real.sqrt_pos.2
  linarith [energy_ge_two p]

theorem rho_ne_zero (p : Payload) : rho p ≠ 0 := ne_of_gt (rho_pos p)

theorem rho_sq (p : Payload) : rho p ^ 2 = energy p := by
  apply Real.sq_sqrt
  linarith [energy_ge_two p]

theorem rho_ge_sqrt_two (p : Payload) : Real.sqrt 2 ≤ rho p := by
  exact Real.sqrt_le_sqrt (energy_ge_two p)

theorem encode_anchor_pos (p : Payload) : 0 < (encode p).anchor := by
  exact one_div_pos.mpr (rho_pos p)

theorem encode_onSphere (p : Payload) (hp : Admissible p) : OnSphere (encode p) := by
  have hr := rho_ne_zero p
  have hs := rho_sq p
  dsimp [OnSphere, encode]
  simp only [sqNorm_div, hp.1, div_pow, one_pow]
  field_simp
  dsimp [energy] at hs
  linarith

/-- The encoded value is an actual unit vector in fourteen real coordinates. -/
theorem encoded_coordinates_unit (p : Payload) (hp : Admissible p) :
    sqNorm (coordinates (encode p)) = 1 := by
  rw [coordinates_sqNorm]
  exact encode_onSphere p hp

theorem encode_inImage (p : Payload) (hp : Admissible p) : InImage (encode p) := by
  refine ⟨encode_onSphere p hp, encode_anchor_pos p, ?_, ?_⟩
  · simp [encode, hp.1]
  · exact div_nonneg hp.2 (le_of_lt (rho_pos p))

/-- No division by the stretch norm or source-vector norm occurs. -/
theorem decode_encode (p : Payload) : decode (encode p) = p := by
  have hr := rho_ne_zero p
  ext i <;> simp [decode, encode, hr]

theorem decode_admissible (z : Point) (hz : InImage z) : Admissible (decode z) := by
  rcases hz with ⟨_, ht, hq, ha⟩
  constructor
  · simp [decode, hq, ne_of_gt ht]
  · exact div_nonneg ha (le_of_lt ht)

theorem decoded_energy (z : Point) (hz : InImage z) : energy (decode z) = (1 / z.anchor) ^ 2 := by
  rcases hz with ⟨hs, ht, hq, _⟩
  have hn := ne_of_gt ht
  dsimp [OnSphere] at hs
  dsimp [energy, decode]
  simp only [sqNorm_div, div_pow, one_pow]
  field_simp
  nlinarith

theorem decoded_rho (z : Point) (hz : InImage z) : rho (decode z) = 1 / z.anchor := by
  have hr := rho_sq (decode z)
  rw [decoded_energy z hz] at hr
  have hpos := rho_pos (decode z)
  have ht : 0 < 1 / z.anchor := one_div_pos.mpr hz.2.1
  nlinarith

theorem encode_decode (z : Point) (hz : InImage z) : encode (decode z) = z := by
  have ht := ne_of_gt hz.2.1
  have hr := decoded_rho z hz
  dsimp [decode] at hr
  ext i <;> simp [encode, decode, hr, ht]

/-- Both exact inverse identities; the image is not the entire sphere. -/
theorem exact_image (z : Point) : InImage z ↔ ∃ p, Admissible p ∧ encode p = z := by
  constructor
  · intro hz
    exact ⟨decode z, decode_admissible z hz, encode_decode z hz⟩
  · rintro ⟨p, hp, rfl⟩
    exact encode_inImage p hp

theorem encode_injective : Function.Injective encode := by
  intro p r h
  have h' := congrArg decode h
  simpa only [decode_encode] using h'

/-- Changing only the signed spin produces a genuinely different retained point. -/
def flipSpin (p : Payload) : Payload := { p with q := fun i => -p.q i }

theorem flipSpin_admissible (p : Payload) (hp : Admissible p) : Admissible (flipSpin p) := by
  simpa [Admissible, flipSpin] using hp

theorem flipSpin_ne (p : Payload) (hp : Admissible p) : flipSpin p ≠ p := by
  intro h
  have hq := congrArg Payload.q h
  have zeroq : p.q = fun _ => 0 := by
    funext i
    have hi := congrFun hq i
    dsimp [flipSpin] at hi
    linarith
  have hunit := hp.1
  rw [zeroq, sqNorm_zero] at hunit
  norm_num at hunit

theorem encoded_spin_distinct (p : Payload) (hp : Admissible p) :
    encode (flipSpin p) ≠ encode p := by
  intro h
  exact flipSpin_ne p hp (encode_injective h)

/-- A finite amplitude bound gives a strictly positive lower anchor bound. -/
theorem anchor_lower_bound (p : Payload) (M : ℝ)
    (hM : sqNorm p.b + sqNorm p.v + p.alpha ^ 2 ≤ M ^ 2) :
    1 / Real.sqrt (2 + M ^ 2) ≤ (encode p).anchor := by
  have hs : 0 < Real.sqrt (2 + M ^ 2) := by positivity
  have hρ : rho p ≤ Real.sqrt (2 + M ^ 2) := by
    apply Real.sqrt_le_sqrt
    dsimp [energy]
    linarith
  exact one_div_le_one_div_of_le (rho_pos p) hρ

/-- Exact round trip remains valid when both stretch and source vector vanish. -/
theorem zero_stretch_source_roundtrip (q : Fin 4 → ℝ) (a : ℝ) :
    decode (encode ⟨q, (fun _ => 0), (fun _ => 0), a⟩) =
      (⟨q, (fun _ => 0), (fun _ => 0), a⟩ : Payload) :=
  decode_encode _

/-- The normalizer retains the nonzero unit anchor even at all-zero attenuation. -/
theorem zero_stretch_source_rho (q : Fin 4 → ℝ) (a : ℝ) :
    rho ⟨q, (fun _ => 0), (fun _ => 0), a⟩ = Real.sqrt (2 + a ^ 2) := by
  simp [rho, energy]

/-! ## Supplied linked-frame transformations

These theorems prove equivariance under explicit norm-preserving linear block
maps. The hypotheses are independent algebraic requirements on the supplied
maps, not an assumed equivariance conclusion. Instantiating all three blocks
with the concrete quaternion / traceless-matrix realization is a separate
proof obligation; no global frame is chosen here.
-/

structure Frame where
  spin : (Fin 4 → ℝ) →ₗ[ℝ] (Fin 4 → ℝ)
  stretch : (Fin 5 → ℝ) →ₗ[ℝ] (Fin 5 → ℝ)
  source : (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ)
  spin_norm : ∀ q, sqNorm (spin q) = sqNorm q
  stretch_norm : ∀ b, sqNorm (stretch b) = sqNorm b
  source_norm : ∀ v, sqNorm (source v) = sqNorm v

def rechartPayload (f : Frame) (p : Payload) : Payload :=
  ⟨f.spin p.q, f.stretch p.b, f.source p.v, p.alpha⟩

def rechartPoint (f : Frame) (z : Point) : Point :=
  ⟨f.spin z.q, f.stretch z.b, f.source z.v, z.alpha, z.anchor⟩

theorem linearMap_div {n m : ℕ} (f : (Fin n → ℝ) →ₗ[ℝ] (Fin m → ℝ))
    (x : Fin n → ℝ) (r : ℝ) :
    f (fun i => x i / r) = fun i => f x i / r := by
  have h := f.map_smul (1 / r) x
  simpa only [one_div, Pi.smul_def, smul_eq_mul, div_eq_mul_inv, mul_comm, mul_one, one_mul] using h

theorem rechart_admissible (f : Frame) (p : Payload) (hp : Admissible p) :
    Admissible (rechartPayload f p) := by
  simpa [Admissible, rechartPayload, f.spin_norm] using hp

theorem rechart_energy (f : Frame) (p : Payload) :
    energy (rechartPayload f p) = energy p := by
  simp [energy, rechartPayload, f.stretch_norm, f.source_norm]

theorem rechart_rho (f : Frame) (p : Payload) :
    rho (rechartPayload f p) = rho p := by
  simp only [rho, rechart_energy]

/-- Encoder commutes with each supplied compatible frame change. -/
theorem encode_rechart (f : Frame) (p : Payload) :
    encode (rechartPayload f p) = rechartPoint f (encode p) := by
  have hr := rechart_rho f p
  dsimp [rechartPayload] at hr
  ext i <;> simp [encode, rechartPoint, rechartPayload, hr, linearMap_div]

/-- Decoder commutes with the same frame change without discarding coordinates. -/
theorem decode_rechart (f : Frame) (z : Point) :
    decode (rechartPoint f z) = rechartPayload f (decode z) := by
  ext i <;> simp [decode, rechartPoint, rechartPayload, linearMap_div]

theorem rechart_inImage (f : Frame) (z : Point) (hz : InImage z) :
    InImage (rechartPoint f z) := by
  rw [exact_image] at hz ⊢
  rcases hz with ⟨p, hp, rfl⟩
  exact ⟨rechartPayload f p, rechart_admissible f p hp, encode_rechart f p⟩

theorem rechart_anchor (f : Frame) (z : Point) :
    (rechartPoint f z).anchor = z.anchor := rfl

end
end LinkedTower.S13
