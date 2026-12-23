import LinkedTower.S13
import Mathlib.Data.Matrix.Mul

/-!
# Native proper-domain S¹³ and nine leaf directions

Source: sources/native/s13_local_fixture.py `domain_point`, `base_from_x`,
`dB_matrix`, `leaf_matrix`; ALIGNMENT.md. This is the later 5+9 construction,
distinct from the anchored reference encoder in S13.lean.
The displayed differential is checked as a linear formula, not asserted here
to be a formally derived Frechet derivative.
-/
namespace LinkedTower.NativeS13
open scoped BigOperators
open LinkedTower.S13
noncomputable section

def dot {n : ℕ} (x y : Fin n → ℝ) : ℝ := ∑ i, x i * y i

theorem dot_self {n : ℕ} (x : Fin n → ℝ) : dot x x = sqNorm x := by
  simp [dot, sqNorm, pow_two]

theorem dot_scale_right {n : ℕ} (x y : Fin n → ℝ) (c : ℝ) :
    dot x (fun i => c * y i) = c * dot x y := by
  simp only [dot, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  ring

theorem dot_scale_left {n : ℕ} (x y : Fin n → ℝ) (c : ℝ) :
    dot (fun i => c * x i) y = c * dot x y := by
  simp only [dot, Finset.mul_sum, mul_assoc]

theorem sqNorm_scale {n : ℕ} (x : Fin n → ℝ) (c : ℝ) :
    sqNorm (fun i => c * x i) = c ^ 2 * sqNorm x := by
  simp [sqNorm, mul_pow, Finset.mul_sum]

def radius (z : Fin 9 → ℝ) : ℝ := Real.sqrt (1 - sqNorm z)
def nativePoint (b : Fin 5 → ℝ) (z : Fin 9 → ℝ) :
    (Fin 5 → ℝ) × (Fin 9 → ℝ) := (fun i => radius z * b i, z)

theorem radius_positive (z : Fin 9 → ℝ) (hz : sqNorm z < 1) :
    0 < radius z := Real.sqrt_pos.2 (sub_pos.mpr hz)

theorem radius_squared (z : Fin 9 → ℝ) (hz : sqNorm z < 1) :
    radius z ^ 2 = 1 - sqNorm z := Real.sq_sqrt (le_of_lt (sub_pos.mpr hz))

theorem native_on_sphere (b : Fin 5 → ℝ) (z : Fin 9 → ℝ)
    (hb : sqNorm b = 1) (hz : sqNorm z < 1) :
    sqNorm (nativePoint b z).1 + sqNorm (nativePoint b z).2 = 1 := by
  simp only [nativePoint, sqNorm_scale, hb, mul_one, radius_squared z hz]
  ring

/-- Actual normalized first-five-coordinate readout recovers the supplied base. -/
theorem native_base_recovered (b : Fin 5 → ℝ) (z : Fin 9 → ℝ)
    (hb : sqNorm b = 1) (hz : sqNorm z < 1) :
    (fun i => (nativePoint b z).1 i / Real.sqrt (sqNorm (nativePoint b z).1)) = b := by
  have hr := radius_positive z hz
  simp only [nativePoint, sqNorm_scale, hb, mul_one, Real.sqrt_sq (le_of_lt hr)]
  funext i
  field_simp

/-- Every sphere point with nonzero first block lies in this proper-domain chart. -/
theorem proper_domain_inverse (y : Fin 5 → ℝ) (z : Fin 9 → ℝ)
    (hy : 0 < sqNorm y) (hsphere : sqNorm y + sqNorm z = 1) :
    sqNorm z < 1 ∧
    sqNorm (fun i => y i / Real.sqrt (sqNorm y)) = 1 ∧
    nativePoint (fun i => y i / Real.sqrt (sqNorm y)) z = (y, z) := by
  have hz : sqNorm z < 1 := by linarith
  have hroot : Real.sqrt (sqNorm y) ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hy)
  refine ⟨hz, ?_, ?_⟩
  · rw [sqNorm_div, Real.sq_sqrt (le_of_lt hy)]
    exact div_self (ne_of_gt hy)
  · have hrad : radius z = Real.sqrt (sqNorm y) := by
      unfold radius
      congr 1
      linarith
    apply Prod.ext
    · funext i
      simp only [nativePoint, hrad]
      field_simp
    · rfl

theorem nativePoint_injective (b c : Fin 5 → ℝ) (z w : Fin 9 → ℝ)
    (hb : sqNorm b = 1) (hc : sqNorm c = 1)
    (hz : sqNorm z < 1) (hw : sqNorm w < 1)
    (h : nativePoint b z = nativePoint c w) : b = c ∧ z = w := by
  constructor
  · have hbase := congrArg
      (fun p : (Fin 5 → ℝ) × (Fin 9 → ℝ) =>
        fun i => p.1 i / Real.sqrt (sqNorm p.1)) h
    simpa only [native_base_recovered b z hb hz, native_base_recovered c w hc hw] using hbase
  · exact congrArg Prod.snd h

def leafDirection (b : Fin 5 → ℝ) (z ξ : Fin 9 → ℝ) :
    (Fin 5 → ℝ) × (Fin 9 → ℝ) :=
  (fun i => -(dot z ξ / radius z) * b i, ξ)

def baseDifferential (b : Fin 5 → ℝ) (r : ℝ)
    (δ : (Fin 5 → ℝ) × (Fin 9 → ℝ)) : Fin 5 → ℝ :=
  fun i => (δ.1 i - b i * dot b δ.1) / r

theorem leaf_tangent (b : Fin 5 → ℝ) (z ξ : Fin 9 → ℝ)
    (hb : sqNorm b = 1) (hz : sqNorm z < 1) :
    dot (nativePoint b z).1 (leafDirection b z ξ).1 +
      dot (nativePoint b z).2 (leafDirection b z ξ).2 = 0 := by
  have hr := ne_of_gt (radius_positive z hz)
  simp only [nativePoint, leafDirection, dot_scale_left, dot_scale_right, dot_self, hb,
    mul_one]
  field_simp
  ring

theorem base_kills_leaf (b : Fin 5 → ℝ) (z ξ : Fin 9 → ℝ)
    (hb : sqNorm b = 1) :
    baseDifferential b (radius z) (leafDirection b z ξ) = 0 := by
  funext i
  simp only [baseDifferential, leafDirection, dot_scale_right, dot_self, hb, mul_one,
    Pi.zero_apply]
  ring

/-- No leaf direction is lost: all nine entries are recovered by projection. -/
theorem leaf_injective (b : Fin 5 → ℝ) (z : Fin 9 → ℝ) :
    Function.Injective (leafDirection b z) := by
  intro ξ η h
  exact congrArg Prod.snd h

/-- The formula maps every input to a tangent vector of the S⁴ base. -/
theorem base_differential_tangent (b : Fin 5 → ℝ) (r : ℝ)
    (δ : (Fin 5 → ℝ) × (Fin 9 → ℝ)) (hb : sqNorm b = 1) :
    dot b (baseDifferential b r δ) = 0 := by
  have hsum : (∑ i, b i * (b i * dot b δ.1)) = dot b δ.1 := by
    calc
      _ = sqNorm b * dot b δ.1 := by simp [sqNorm, Finset.sum_mul, pow_two, mul_assoc]
      _ = dot b δ.1 := by rw [hb, one_mul]
  change (∑ i, b i * ((δ.1 i - b i * dot b δ.1) / r)) = 0
  simp only [← mul_div_assoc, mul_sub, ← Finset.sum_div, Finset.sum_sub_distrib]
  rw [hsum]
  simp [dot]

end

section NativeFrames
variable {R : Type*} [CommRing R]

/-- The native frame really is rectangular (4×2), with a 2×2 transition. -/
theorem rectangular_frame_reconstruction (V : Matrix (Fin 4) (Fin 2) R)
    (g gi : Matrix (Fin 2) (Fin 2) R) (k : Fin 2 → R) (hg : g * gi = 1) :
    (V * g).mulVec (gi.mulVec k) = V.mulVec k := by
  rw [Matrix.mulVec_mulVec, Matrix.mul_assoc, hg, Matrix.mul_one]

end NativeFrames
end LinkedTower.NativeS13
