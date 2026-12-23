import F02NavierStokes.OptionB_DyadicBlowupAndLerayObstruction

/-!
# Module 23: Mixed-Helicity Chaining Obstructions, Complete `ℂ³ × ℂ³` Zero-Backscatter Classification, and Conical Needle Collapse

Machine-checked Lean 4.35.0 formalization of all five adversarially audited structural theorems
(**Theorems 14–18**, continuing the numbering of Module 22 `OptionB_DyadicBlowupAndLerayObstruction`)
that resolve whether Module 22's Theorem 13 (`mixed_helicity_zero_backscatter_escape`, `η_fwd = 1`)
can sustain a multi-octave 3D Navier–Stokes dyadic blowup cascade:

1. **Theorem 14 (`equal_shell_forced_linear_output_and_sin2_ceiling`)**:
   For ANY equal-shell complex divergence-free pair `(a₁, a₂) ∈ ℂ³ × ℂ³` (`|k₁|² = |k₂|² = κ² > 0`,
   `k₁ + k₂ ≠ 0`), the Leray-projected forward output `w₊ = P_{k₊}(B₊)` is orthogonal to BOTH `k₁`
   and `k₂`, forcing exact 100% linear polarization (`50/50` helicity split, zero output helicity),
   and obeys the universal forward amplitude ceiling
   `‖P_{k₊}(B₊)‖² · κ² ≤ ‖a₁‖² · ‖a₂‖² · (κ⁴ - (k₁ · k₂)²)` (`sin² θ` vanishing as `θ → 0`,
   with ZERO amplitude advantage over the single-helicity heterochiral pair!).

2. **Theorem 15 (`unequal_shell_zero_backscatter_impossibility`) — Equal-Shell Lock**:
   For ANY non-collinear wavevectors with unequal shells (`|k₁|² ≠ |k₂|²`, `k₁ × k₂ ≠ 0`), exact
   zero backscatter `P_{k₋}(B₋) = 0` forces `P_{k₊}(B₊) = 0` identically (indeed `B₊ = 0`).
   Combined with Theorem 14, NO two-wave pair in `ℂ³ × ℂ³` can simultaneously achieve exact zero
   backscatter AND nonzero helicity at `k₊`. *(Caveat documented from adversarial review: unlike
   single-helicity's uniform `≤ 1/2` cap, unequal-shell pairs still allow asymptotic `sup η_fwd = 1`
   at the cost `|P_{k₊}|² = O(1 - η_fwd) → 0`, while still forcing `H(w₊) = 0`.)*

3. **Theorem 16 (`latitude_circle_toroidal_poloidal_zero_backscatter_and_cone_collapse`)**:
   For ANY fixed unit axis `Ω` (`|Ω|² = 1`) and ANY equal-shell, equal-latitude wavevectors `k₁, k₂`
   (`|k_j|² = κ²`, `Ω · k_j = c₀`, `R² = κ² - c₀² > 0`), both Toroidal (`Ω × k_j`) and Poloidal
   (`P_{k_j}(Ω)`) polarizations satisfy exact zero backscatter simultaneously across all pairs,
   map into purely Poloidal forward outputs around the same axis `Ω` (whose `N = 4` square Toroidal
   slice at `α = arctan(√2)` is the 1937 isotropic 3D Taylor–Green vortex), shrink the cone tangent
   squared by `r² = |r₁ + r₂|² / (4 R²)`, and obey the exact referee-corrected Conical Needle
   Collapse trade-off identity:
   `|P_{k₊}(B₊^tor)|² · |k₊|² = 64 c₀² R⁶ r² (1 - r²)²`.

4. **Theorem 17 (`zero_backscatter_reflection_characterization`)**:
   For any non-antipodal equal-shell real unit divergence-free pair `(k₁, v₁), (k₂, v₂)`
   (`k₁ + k₂ ≠ 0`, `k₁ - k₂ ≠ 0`), `P_{k₁ - k₂}(B₋) = 0` holds if and only if reflection across
   `(k₁ - k₂)⊥` maps `v₁ ↦ ±v₂` — the exact algebraic engine of Co-Circularity Rigidity for `N ≥ 4`
   same-hemisphere equal-shell wavevectors.

5. **Theorem 18 (`dual_circle_mirror_four_wave_stage2_half_lock`)**:
   On the exact valid angle domain `0 < c² - s² ∧ c² - s² < 2 c s` (`θ ∈ (45°, 90°)` with
   `c² + s² = 1`), the non-cocircular projective 4-wave dual-circle mirror family achieves exact
   zero lower-channel backscatter across all 6 pairs simultaneously, yet its Stage-1 outputs satisfy
   `K_A · K_B = 0` and an exact `50/50` Stage-2 energy lock
   `|P_{K_A + K_B}(B₊⁽²⁾)|² = |P_{K_A - K_B}(B₋⁽²⁾)|² > 0`.

Zero `sorry`, zero custom axioms, `-DautoImplicit=false`.
-/

namespace F02NavierStokes.MixedHelicityChainingAndConeCollapse

open F02NavierStokes.LinearAlgebra3D
open F02NavierStokes.OptionB_DyadicBlowupAndLerayObstruction

noncomputable section

-- ============================================================================
-- Section 0: Basis-Free 3D Real & Complex Algebraic Helpers
-- ============================================================================

private lemma v3_0 (a b c : ℝ) : (![a, b, c] : Vec3) 0 = a := rfl
private lemma v3_1 (a b c : ℝ) : (![a, b, c] : Vec3) 1 = b := rfl
private lemma v3_2 (a b c : ℝ) : (![a, b, c] : Vec3) 2 = c := rfl

private lemma vecDot_self_nonneg (x : Vec3) : 0 ≤ vecDot x x := by
  simp only [vecDot, Fin.sum_univ_three]
  nlinarith [sq_nonneg (x 0), sq_nonneg (x 1), sq_nonneg (x 2)]

private lemma dotC_comm (u v : Vec3C) : dotC u v = dotC v u := by
  simp only [dotC, Fin.sum_univ_three]; ring

private lemma dotC_ofReal3_lerayProjC (k : Vec3) (w : Vec3C) (hk : vecDot k k ≠ 0) :
    dotC (ofReal3 k) (lerayProjC k w) = 0 := by
  have hkC : ((vecDot k k : ℝ) : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hk
  have hexp :
      dotC (ofReal3 k) (lerayProjC k w) =
        dotC (ofReal3 k) w - (dotC (ofReal3 k) w / ((vecDot k k : ℝ) : ℂ)) * ((vecDot k k : ℝ) : ℂ) := by
    simp only [dotC, ofReal3, lerayProjC, vecDot, Fin.sum_univ_three]
    push_cast
    ring
  rw [hexp, div_mul_cancel₀ _ hkC, sub_self]

private lemma dotC_ofReal3_perp_lerayProjC (u k : Vec3) (w : Vec3C) (huk : vecDot u k = 0) :
    dotC (ofReal3 u) (lerayProjC k w) = dotC (ofReal3 u) w := by
  have hukC : dotC (ofReal3 u) (ofReal3 k) = 0 := by
    have h1 : dotC (ofReal3 u) (ofReal3 k) = ((vecDot u k : ℝ) : ℂ) := by
      simp only [dotC, ofReal3, vecDot, Fin.sum_univ_three]; push_cast; ring
    rw [h1, huk, Complex.ofReal_zero]
  have hexp :
      dotC (ofReal3 u) (lerayProjC k w) =
        dotC (ofReal3 u) w -
          (dotC (ofReal3 k) w / ((vecDot k k : ℝ) : ℂ)) * dotC (ofReal3 u) (ofReal3 k) := by
    simp only [dotC, ofReal3, lerayProjC, Fin.sum_univ_three]; ring
  rw [hexp, hukC, mul_zero, sub_zero]

/-- If `w ∈ ℂ³` is orthogonal to two real vectors `k₁, k₂ ∈ ℝ³`, then
`|k₁ × k₂|² · w = ((k₁ × k₂) · w) · (k₁ × k₂)` componentwise. -/
private lemma complex_perp_two_real_proportional (k₁ k₂ : Vec3) (w : Vec3C)
    (h1 : dotC (ofReal3 k₁) w = 0) (h2 : dotC (ofReal3 k₂) w = 0) :
    ∀ i : Fin 3,
      ((vecSqNorm (crossR k₁ k₂) : ℝ) : ℂ) * w i =
        dotC (ofReal3 (crossR k₁ k₂)) w * ((crossR k₁ k₂ i : ℝ) : ℂ) := by
  let e : Vec3 := crossR k₁ k₂
  have hid : ∀ i : Fin 3,
      ((vecSqNorm e : ℝ) : ℂ) * w i - dotC (ofReal3 e) w * (e i : ℂ) =
        dotC (ofReal3 k₂) w * (crossR e k₁ i : ℂ) -
          dotC (ofReal3 k₁) w * (crossR e k₂ i : ℂ) := by
    intro i
    match i with
    | 0 => simp only [e, vecSqNorm, dotC, ofReal3, crossR, Fin.sum_univ_three]; push_cast; ring
    | 1 => simp only [e, vecSqNorm, dotC, ofReal3, crossR, Fin.sum_univ_three]; push_cast; ring
    | 2 => simp only [e, vecSqNorm, dotC, ofReal3, crossR, Fin.sum_univ_three]; push_cast; ring
  intro i
  have hi := hid i
  rw [h1, h2, zero_mul, zero_mul, sub_self] at hi
  exact sub_eq_zero.mp hi

/-- Real version of `complex_perp_two_real_proportional`: if `v ∈ ℝ³` satisfies `k₁ · v = 0` and
`k₂ · v = 0`, then `|k₁ × k₂|² · v = ((k₁ × k₂) · v) · (k₁ × k₂)`. -/
private lemma real_perp_two_proportional (k₁ k₂ v : Vec3)
    (h1 : vecDot k₁ v = 0) (h2 : vecDot k₂ v = 0) :
    ∀ i : Fin 3,
      vecSqNorm (crossR k₁ k₂) * v i = vecDot (crossR k₁ k₂) v * crossR k₁ k₂ i := by
  let e : Vec3 := crossR k₁ k₂
  have hid : ∀ i : Fin 3,
      vecSqNorm e * v i - vecDot e v * e i =
        vecDot k₂ v * crossR e k₁ i - vecDot k₁ v * crossR e k₂ i := by
    intro i
    match i with
    | 0 => simp only [e, vecSqNorm, vecDot, crossR, Fin.sum_univ_three]; ring
    | 1 => simp only [e, vecSqNorm, vecDot, crossR, Fin.sum_univ_three]; ring
    | 2 => simp only [e, vecSqNorm, vecDot, crossR, Fin.sum_univ_three]; ring
  intro i
  have hi := hid i
  rw [h1, h2, zero_mul, zero_mul, sub_self] at hi
  exact sub_eq_zero.mp hi

/-- Parseval identity for a helical eigenmode against any real vector `e ⊥ k`:
`|⟨h, e⟩|² = (1 / 2) |e|²`, independent of the helicity sign `s ∈ {±1}`! -/
private lemma helical_innerC_real_perp_normSq {k e : Vec3} {κ s : ℝ} {h : Vec3C}
    (hh : IsHelicalMode k κ s h) (hke : vecDot k e = 0) :
    Complex.normSq (innerC h (ofReal3 e)) = (1 / 2 : ℝ) * vecSqNorm e := by
  rcases hh with ⟨hκ, hkk, hs, hnorm, hdiv, heig⟩
  let u : Vec3 := fun i => (h i).re
  let v : Vec3 := fun i => (h i).im
  have hku : vecDot k u = 0 := by
    have := congrArg Complex.re hdiv
    simpa [dotC, ofReal3, vecDot, u, Fin.sum_univ_three] using this
  have hcross_u : ∀ i, crossR k u i = s * κ * v i := by
    intro i
    have hi := congrArg (fun f : Vec3C => (f i).im) heig
    match i with
    | 0 =>
      simp only [Pi.smul_apply, smul_eq_mul, crossC, ofReal3, crossR,
        Complex.mul_im, Complex.I_re, Complex.I_im, Complex.sub_re, Complex.sub_im,
        Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im] at hi ⊢
      dsimp only [u, v]; linarith
    | 1 =>
      simp only [Pi.smul_apply, smul_eq_mul, crossC, ofReal3, crossR,
        Complex.mul_im, Complex.I_re, Complex.I_im, Complex.sub_re, Complex.sub_im,
        Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im] at hi ⊢
      dsimp only [u, v]; linarith
    | 2 =>
      simp only [Pi.smul_apply, smul_eq_mul, crossC, ofReal3, crossR,
        Complex.mul_im, Complex.I_re, Complex.I_im, Complex.sub_re, Complex.sub_im,
        Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im] at hi ⊢
      dsimp only [u, v]; linarith
  have hs_ne : s ≠ 0 := by intro h0; rw [h0] at hs; norm_num at hs
  have hsκ_ne : s * κ ≠ 0 := mul_ne_zero hs_ne (ne_of_gt hκ)
  have huv_zero : vecDot u v = 0 := by
    have hperp : vecDot u (crossR k u) = 0 := by
      simp only [vecDot, crossR, Fin.sum_univ_three]; ring
    have hmul : vecDot u (crossR k u) = s * κ * vecDot u v := by
      simp only [vecDot, Fin.sum_univ_three, hcross_u]; ring
    exact (mul_eq_zero.mp (by linarith)).resolve_left hsκ_ne
  have hsum_uv : vecSqNorm u + vecSqNorm v = 1 := by
    rw [← hnorm]
    simp only [normSqC, vecSqNorm, Complex.normSq_apply, u, v, Fin.sum_univ_three, pow_two]
    ring
  have hlagr : vecSqNorm (crossR k u) = vecDot k k * vecSqNorm u - (vecDot k u) ^ 2 := by
    simp only [vecSqNorm, vecDot, crossR, Fin.sum_univ_three]; ring
  have hcu_sq : vecSqNorm (crossR k u) = (s * κ) ^ 2 * vecSqNorm v := by
    simp only [vecSqNorm, Fin.sum_univ_three, hcross_u]; ring
  have hu_eq_v : vecSqNorm u = vecSqNorm v := by
    have h1 : κ ^ 2 * vecSqNorm u = κ ^ 2 * vecSqNorm v := by
      rw [hkk, hku] at hlagr
      have hsk2 : (s * κ) ^ 2 = κ ^ 2 := by rw [mul_pow, hs, one_mul]
      rw [hsk2] at hcu_sq
      linarith
    exact mul_left_cancel₀ (ne_of_gt (sq_pos_of_pos hκ)) h1
  have hu_half : vecSqNorm u = 1 / 2 := by linarith
  have hv_half : vecSqNorm v = 1 / 2 := by linarith
  have huxv : ∀ i, crossR u v i = (s / (2 * κ)) * k i := by
    have hbac : ∀ i, crossR (crossR k u) u i = vecDot k u * u i - vecSqNorm u * k i := by
      intro i
      match i with
      | 0 => simp only [crossR, vecDot, vecSqNorm, Fin.sum_univ_three]; ring
      | 1 => simp only [crossR, vecDot, vecSqNorm, Fin.sum_univ_three]; ring
      | 2 => simp only [crossR, vecDot, vecSqNorm, Fin.sum_univ_three]; ring
    have hcu_fun : crossR k u = fun j => s * κ * v j := funext hcross_u
    intro i
    have h1 := hbac i
    rw [hku, hu_half] at h1
    have h2 : crossR (crossR k u) u i = -(s * κ) * crossR u v i := by
      rw [hcu_fun]
      match i with
      | 0 => simp only [crossR]; ring
      | 1 => simp only [crossR]; ring
      | 2 => simp only [crossR]; ring
    have h3 : -(s * κ) * crossR u v i = -(1 / 2 : ℝ) * k i := by linarith
    have h4 : crossR u v i = (1 / (2 * s * κ)) * k i := by
      apply mul_left_cancel₀ (neg_ne_zero.mpr hsκ_ne)
      rw [h3]
      field_simp [hs_ne, ne_of_gt hκ]
    rw [h4]
    have hs_inv : s / (2 * κ) = 1 / (2 * s * κ) := by
      have : s * s = 1 := by linarith [sq s]
      field_simp [hs_ne, ne_of_gt hκ]; nlinarith
    rw [hs_inv]
  have hnorm_lhs : vecSqNorm (crossR (crossR u v) e) = (1 / 4 : ℝ) * vecSqNorm e := by
    have hlagr2 :
        vecSqNorm (crossR (crossR u v) e) =
          vecSqNorm (crossR u v) * vecSqNorm e - (vecDot (crossR u v) e) ^ 2 := by
      simp only [vecSqNorm, vecDot, crossR, Fin.sum_univ_three]; ring
    have huxv_sq : vecSqNorm (crossR u v) = 1 / 4 := by
      have h1 : vecSqNorm (crossR u v) = (s / (2 * κ)) ^ 2 * vecDot k k := by
        simp only [vecSqNorm, vecDot, Fin.sum_univ_three, huxv]; ring
      rw [h1, hkk]
      have hκ_ne : κ ≠ 0 := ne_of_gt hκ
      field_simp [hκ_ne]
      nlinarith [hs]
    have huxv_dot : vecDot (crossR u v) e = 0 := by
      have h1 : vecDot (crossR u v) e = (s / (2 * κ)) * vecDot k e := by
        simp only [vecDot, Fin.sum_univ_three, huxv]; ring
      rw [h1, hke, mul_zero]
    rw [hlagr2, huxv_sq, huxv_dot]; ring
  have hnorm_rhs :
      vecSqNorm (crossR (crossR u v) e) =
        (1 / 2 : ℝ) * ((vecDot u e) ^ 2 + (vecDot v e) ^ 2) := by
    have hbac2 : ∀ i, crossR (crossR u v) e i = vecDot u e * v i - vecDot v e * u i := by
      intro i
      match i with
      | 0 => simp only [crossR, vecDot, Fin.sum_univ_three]; ring
      | 1 => simp only [crossR, vecDot, Fin.sum_univ_three]; ring
      | 2 => simp only [crossR, vecDot, Fin.sum_univ_three]; ring
    have hexp :
        vecSqNorm (crossR (crossR u v) e) =
          (vecDot u e) ^ 2 * vecSqNorm v + (vecDot v e) ^ 2 * vecSqNorm u -
            2 * vecDot u e * vecDot v e * vecDot u v := by
      simp only [vecSqNorm, vecDot, Fin.sum_univ_three, hbac2]; ring
    rw [hexp, hu_half, hv_half, huv_zero]; ring
  have hinner_sq :
      Complex.normSq (innerC h (ofReal3 e)) = (vecDot u e) ^ 2 + (vecDot v e) ^ 2 := by
    have hre : (innerC h (ofReal3 e)).re = vecDot u e := by
      simp only [innerC, ofReal3, vecDot, u, Fin.sum_univ_three, Complex.star_def,
        Complex.add_re, Complex.mul_re, Complex.conj_re, Complex.conj_im,
        Complex.ofReal_re, Complex.ofReal_im]
      ring
    have him : (innerC h (ofReal3 e)).im = -vecDot v e := by
      simp only [innerC, ofReal3, vecDot, v, Fin.sum_univ_three, Complex.star_def,
        Complex.add_im, Complex.mul_im, Complex.conj_re, Complex.conj_im,
        Complex.ofReal_re, Complex.ofReal_im]
      ring
    rw [Complex.normSq_apply, hre, him]; ring
  rw [hinner_sq]; linarith

/-- Real 3D Parseval identity in the plane `k₁⊥`:
if `k₁ · u = 0` and `|k₁|² = κ²`, then `κ² (k₂ · u)² + ((k₁ × k₂) · u)² = |k₁ × k₂|² |u|²`. -/
private lemma real_perp_parseval_k1 (k₁ k₂ u : Vec3) (κ : ℝ)
    (hk₁ : vecDot k₁ k₁ = κ ^ 2) (hku : vecDot k₁ u = 0) :
    κ ^ 2 * (vecDot k₂ u) ^ 2 + (vecDot (crossR k₁ k₂) u) ^ 2 =
      vecSqNorm (crossR k₁ k₂) * vecSqNorm u := by
  have hid :
      vecDot k₁ k₁ * (vecDot k₂ u) ^ 2 + (vecDot (crossR k₁ k₂) u) ^ 2 -
        vecSqNorm (crossR k₁ k₂) * vecSqNorm u =
      vecDot k₁ u *
        (2 * vecDot k₁ k₂ * vecDot k₂ u - vecDot k₂ k₂ * vecDot k₁ u) := by
    simp only [vecDot, vecSqNorm, crossR, Fin.sum_univ_three]; ring
  rw [hk₁, hku, zero_mul] at hid
  linarith only [hid]

/-- Complex 3D Parseval identity in `k₁⊥`:
if `k₁ · a = 0` and `|k₁|² = κ²`, then
`κ² |a · k₂|² + |(k₁ × k₂) · a|² = |k₁ × k₂|² ‖a‖²`. -/
private lemma complex_perp_parseval_k1 (k₁ k₂ : Vec3) (a : Vec3C) (κ : ℝ)
    (hk₁ : vecDot k₁ k₁ = κ ^ 2) (hda : dotC (ofReal3 k₁) a = 0) :
    κ ^ 2 * Complex.normSq (dotC a (ofReal3 k₂)) +
        Complex.normSq (dotC (ofReal3 (crossR k₁ k₂)) a) =
      vecSqNorm (crossR k₁ k₂) * normSqC a := by
  let u : Vec3 := fun i => (a i).re
  let v : Vec3 := fun i => (a i).im
  have hku : vecDot k₁ u = 0 := by
    have := congrArg Complex.re hda
    simpa [dotC, ofReal3, vecDot, u, Fin.sum_univ_three] using this
  have hkv : vecDot k₁ v = 0 := by
    have := congrArg Complex.im hda
    simpa [dotC, ofReal3, vecDot, v, Fin.sum_univ_three] using this
  have hpu := real_perp_parseval_k1 k₁ k₂ u κ hk₁ hku
  have hpv := real_perp_parseval_k1 k₁ k₂ v κ hk₁ hkv
  have hdk2 :
      Complex.normSq (dotC a (ofReal3 k₂)) = (vecDot k₂ u) ^ 2 + (vecDot k₂ v) ^ 2 := by
    have hre : (dotC a (ofReal3 k₂)).re = vecDot k₂ u := by
      simp only [dotC, ofReal3, vecDot, u, Fin.sum_univ_three, Complex.add_re,
        Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im]; ring
    have him : (dotC a (ofReal3 k₂)).im = vecDot k₂ v := by
      simp only [dotC, ofReal3, vecDot, v, Fin.sum_univ_three, Complex.add_im,
        Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im]; ring
    rw [Complex.normSq_apply, hre, him]; ring
  have hde :
      Complex.normSq (dotC (ofReal3 (crossR k₁ k₂)) a) =
        (vecDot (crossR k₁ k₂) u) ^ 2 + (vecDot (crossR k₁ k₂) v) ^ 2 := by
    have hre : (dotC (ofReal3 (crossR k₁ k₂)) a).re = vecDot (crossR k₁ k₂) u := by
      simp only [dotC, ofReal3, vecDot, u, Fin.sum_univ_three, Complex.add_re,
        Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im]; ring
    have him : (dotC (ofReal3 (crossR k₁ k₂)) a).im = vecDot (crossR k₁ k₂) v := by
      simp only [dotC, ofReal3, vecDot, v, Fin.sum_univ_three, Complex.add_im,
        Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im]; ring
    rw [Complex.normSq_apply, hre, him]; ring
  have hna : normSqC a = vecSqNorm u + vecSqNorm v := by
    simp only [normSqC, vecSqNorm, Complex.normSq_apply, u, v, Fin.sum_univ_three, pow_two]; ring
  rw [hdk2, hde, hna]; linarith only [hpu, hpv]

/-- Elementary 2-term complex Cauchy–Schwarz inequality:
`|x₁ y₂ + x₂ y₁|² ≤ (|x₁|² + |y₁|²)(|y₂|² + |x₂|²)`. -/
private lemma complex_cauchy_schwarz_two (x₁ y₁ x₂ y₂ : ℂ) :
    Complex.normSq (x₁ * y₂ + x₂ * y₁) ≤
      (Complex.normSq x₁ + Complex.normSq y₁) * (Complex.normSq y₂ + Complex.normSq x₂) := by
  have hid :
      (Complex.normSq x₁ + Complex.normSq y₁) * (Complex.normSq y₂ + Complex.normSq x₂) -
        Complex.normSq (x₁ * y₂ + x₂ * y₁) =
      Complex.normSq (x₁ * star x₂ - y₁ * star y₂) := by
    simp only [Complex.normSq_apply, Complex.star_def, Complex.add_re, Complex.add_im,
      Complex.sub_re, Complex.sub_im, Complex.mul_re, Complex.mul_im,
      Complex.conj_re, Complex.conj_im]
    ring
  have hnn : 0 ≤ Complex.normSq (x₁ * star x₂ - y₁ * star y₂) := Complex.normSq_nonneg _
  linarith only [hid, hnn]

/-- Real Leray projection annihilates any vector parallel to `k` (`k × w = 0`, `|k|² ≠ 0`). -/
private lemma lerayProjR_eq_zero_of_crossR_eq_zero (k w : Vec3)
    (hk : vecDot k k ≠ 0) (hcross : crossR k w = 0) :
    lerayProjR k w = 0 := by
  funext i
  dsimp only [lerayProjR]
  have hbac : crossR k (crossR k w) i = vecDot k w * k i - vecDot k k * w i := by
    match i with
    | 0 => simp only [crossR, vecDot, Fin.sum_univ_three]; ring
    | 1 => simp only [crossR, vecDot, Fin.sum_univ_three]; ring
    | 2 => simp only [crossR, vecDot, Fin.sum_univ_three]; ring
  have hzero : crossR k (crossR k w) i = 0 := by
    rw [hcross]
    match i with
    | 0 => simp [crossR]
    | 1 => simp [crossR]
    | 2 => simp [crossR]
  have heq : vecDot k k * w i = vecDot k w * k i := by linarith only [hbac, hzero]
  have hdiv : w i = (vecDot k w / vecDot k k) * k i := by
    apply mul_left_cancel₀ hk
    calc vecDot k k * w i = vecDot k w * k i := heq
      _ = vecDot k k * ((vecDot k w / vecDot k k) * k i) := by field_simp [hk]
  rw [hdiv, sub_self]; rfl

/-- Real Leray projection kills pure scalar multiples of `k`. -/
private lemma lerayProjR_smul_self (k : Vec3) (t : ℝ) (hk : vecDot k k ≠ 0) :
    lerayProjR k (fun i => t * k i) = 0 := by
  funext i
  dsimp only [lerayProjR]
  have hdot : vecDot k (fun j => t * k j) = t * vecDot k k := by
    simp only [vecDot, Fin.sum_univ_three]; ring
  rw [hdot, mul_div_cancel_right₀ _ hk, sub_self]; rfl

/-- Pythagoras for real Leray projection: `|P_k(w)|² · |k|² = |w|² · |k|² - (k · w)²`. -/
private lemma vecSqNorm_lerayProjR_mul (k w : Vec3) (hk : vecDot k k ≠ 0) :
    vecSqNorm (lerayProjR k w) * vecDot k k =
      vecSqNorm w * vecDot k k - (vecDot k w) ^ 2 := by
  have hexp :
      vecSqNorm (lerayProjR k w) =
        vecSqNorm w - 2 * (vecDot k w / vecDot k k) * vecDot k w +
          (vecDot k w / vecDot k k) ^ 2 * vecDot k k := by
    simp only [vecSqNorm, lerayProjR, vecDot, Fin.sum_univ_three]; ring
  rw [hexp]
  field_simp [hk]
  ring

-- ============================================================================
-- Theorem 14: Equal-Shell Forced Linear Output & Universal sin² θ Ceiling
-- ============================================================================

/-- **Theorem 14 (`equal_shell_forced_linear_output_and_sin2_ceiling`)**:
For ANY equal-shell wavevectors `k₁, k₂ : Vec3` (`|k₁|² = |k₂|² = κ² > 0`, `k₁ + k₂ ≠ 0`) and
ANY complex divergence-free amplitudes `a₁, a₂ : Vec3C` (`k₁ · a₁ = 0`, `k₂ · a₂ = 0`):
1. `P_{k₊}(B₊)` is orthogonal to BOTH `k₁` and `k₂` (hence lies in `ℂ • (k₁ × k₂)`).
2. Forced 100% linear polarization: exact `50/50` helicity split `|⟨h⁺, w₊⟩|² = |⟨h⁻, w₊⟩|²`
   (zero output helicity `H(w₊) = 0`) for any helical basis at `k₁ + k₂`.
3. Universal forward amplitude ceiling:
   `‖P_{k₊}(B₊)‖² · κ² ≤ ‖a₁‖² · ‖a₂‖² · (κ⁴ - (k₁ · k₂)²)`
   (vanishing as `sin² θ` as `θ → 0`, with NO amplitude advantage over heterochiral!). -/
theorem equal_shell_forced_linear_output_and_sin2_ceiling
    (k₁ k₂ : Vec3) (κ : ℝ) (_hκ : 0 < κ)
    (hk₁ : vecDot k₁ k₁ = κ ^ 2) (hk₂ : vecDot k₂ k₂ = κ ^ 2)
    (hp : vecDot (k₁ + k₂) (k₁ + k₂) ≠ 0)
    (a₁ a₂ : Vec3C) (hd₁ : dotC (ofReal3 k₁) a₁ = 0) (hd₂ : dotC (ofReal3 k₂) a₂ = 0) :
    let Bp : Vec3C := fun i => dotC a₁ (ofReal3 k₂) * a₂ i + dotC a₂ (ofReal3 k₁) * a₁ i
    let wp : Vec3C := lerayProjC (k₁ + k₂) Bp
    (dotC (ofReal3 k₁) wp = 0) ∧
    (dotC (ofReal3 k₂) wp = 0) ∧
    (∀ (κp : ℝ) (hp_m hm_m : Vec3C),
      IsHelicalMode (k₁ + k₂) κp 1 hp_m → IsHelicalMode (k₁ + k₂) κp (-1) hm_m →
      Complex.normSq (innerC hp_m wp) = Complex.normSq (innerC hm_m wp)) ∧
    (normSqC wp * κ ^ 2 ≤ normSqC a₁ * normSqC a₂ * (κ ^ 4 - (vecDot k₁ k₂) ^ 2)) := by
  dsimp only
  let Bp : Vec3C := fun i => dotC a₁ (ofReal3 k₂) * a₂ i + dotC a₂ (ofReal3 k₁) * a₁ i
  let wp : Vec3C := lerayProjC (k₁ + k₂) Bp
  let e : Vec3 := crossR k₁ k₂
  change (dotC (ofReal3 k₁) wp = 0) ∧
    (dotC (ofReal3 k₂) wp = 0) ∧
    (∀ (κp : ℝ) (hp_m hm_m : Vec3C),
      IsHelicalMode (k₁ + k₂) κp 1 hp_m → IsHelicalMode (k₁ + k₂) κp (-1) hm_m →
      Complex.normSq (innerC hp_m wp) = Complex.normSq (innerC hm_m wp)) ∧
    (normSqC wp * κ ^ 2 ≤ normSqC a₁ * normSqC a₂ * (κ ^ 4 - (vecDot k₁ k₂) ^ 2))
  -- Step 1: Orthogonality to k₁ + k₂ and k₁ - k₂ implies orthogonality to BOTH k₁ and k₂!
  have hwp_sum : dotC (ofReal3 (k₁ + k₂)) wp = 0 := dotC_ofReal3_lerayProjC (k₁ + k₂) Bp hp
  have hpm_orth : vecDot (k₁ - k₂) (k₁ + k₂) = 0 := by
    have h1 : vecDot (k₁ - k₂) (k₁ + k₂) = vecDot k₁ k₁ - vecDot k₂ k₂ := by
      simp only [vecDot, Pi.sub_apply, Pi.add_apply, Fin.sum_univ_three]; ring
    rw [h1, hk₁, hk₂, sub_self]
  have hwp_diff : dotC (ofReal3 (k₁ - k₂)) wp = 0 := by
    rw [dotC_ofReal3_perp_lerayProjC (k₁ - k₂) (k₁ + k₂) Bp hpm_orth]
    have hlin :
        dotC (ofReal3 (k₁ - k₂)) Bp =
          dotC a₁ (ofReal3 k₂) * (dotC (ofReal3 k₁) a₂ - dotC (ofReal3 k₂) a₂) +
            dotC a₂ (ofReal3 k₁) * (dotC (ofReal3 k₁) a₁ - dotC (ofReal3 k₂) a₁) := by
      simp only [Bp, dotC, ofReal3, Pi.sub_apply, Fin.sum_univ_three]
      push_cast; ring
    rw [hlin, hd₁, hd₂, dotC_comm (ofReal3 k₁) a₂, dotC_comm (ofReal3 k₂) a₁]
    ring
  have hwp_k1 : dotC (ofReal3 k₁) wp = 0 := by
    have h1 : dotC (ofReal3 (k₁ + k₂)) wp + dotC (ofReal3 (k₁ - k₂)) wp =
        (2 : ℂ) * dotC (ofReal3 k₁) wp := by
      simp only [dotC, ofReal3, Pi.add_apply, Pi.sub_apply, Fin.sum_univ_three]
      push_cast; ring
    rw [hwp_sum, hwp_diff, add_zero] at h1
    exact (mul_eq_zero.mp h1.symm).resolve_left (by norm_num)
  have hwp_k2 : dotC (ofReal3 k₂) wp = 0 := by
    have h1 : dotC (ofReal3 (k₁ + k₂)) wp - dotC (ofReal3 (k₁ - k₂)) wp =
        (2 : ℂ) * dotC (ofReal3 k₂) wp := by
      simp only [dotC, ofReal3, Pi.add_apply, Pi.sub_apply, Fin.sum_univ_three]
      push_cast; ring
    rw [hwp_sum, hwp_diff, sub_zero] at h1
    exact (mul_eq_zero.mp h1.symm).resolve_left (by norm_num)
  -- Step 2: Lagrange identity |e|² = κ⁴ - (k₁ · k₂)²
  have hlagr : vecSqNorm e = κ ^ 4 - (vecDot k₁ k₂) ^ 2 := by
    have h1 : vecSqNorm e = vecDot k₁ k₁ * vecDot k₂ k₂ - (vecDot k₁ k₂) ^ 2 := by
      simp only [e, vecSqNorm, vecDot, crossR, Fin.sum_univ_three]; ring
    rw [h1, hk₁, hk₂]; ring
  have he_nn : 0 ≤ vecSqNorm e := by
    simp only [vecSqNorm, Fin.sum_univ_three]; positivity
  by_cases hez : vecSqNorm e = 0
  · -- Collinear case: |k₁ - k₂|² |k₁ + k₂|² = 4 |e|² = 0 and |k₁ + k₂|² ≠ 0 ⇒ k₁ = k₂ ⇒ Bp = 0 ⇒ wp = 0!
    have hprod_zero : vecDot (k₁ - k₂) (k₁ - k₂) * vecDot (k₁ + k₂) (k₁ + k₂) = 0 := by
      have h1 : vecDot (k₁ - k₂) (k₁ - k₂) * vecDot (k₁ + k₂) (k₁ + k₂) = 4 * vecSqNorm e := by
        have hd1 : vecDot (k₁ - k₂) (k₁ - k₂) = 2 * κ ^ 2 - 2 * vecDot k₁ k₂ := by
          have : vecDot (k₁ - k₂) (k₁ - k₂) = vecDot k₁ k₁ + vecDot k₂ k₂ - 2 * vecDot k₁ k₂ := by
            simp only [vecDot, Pi.sub_apply, Fin.sum_univ_three]; ring
          linarith only [this, hk₁, hk₂]
        have hd2 : vecDot (k₁ + k₂) (k₁ + k₂) = 2 * κ ^ 2 + 2 * vecDot k₁ k₂ := by
          have : vecDot (k₁ + k₂) (k₁ + k₂) = vecDot k₁ k₁ + vecDot k₂ k₂ + 2 * vecDot k₁ k₂ := by
            simp only [vecDot, Pi.add_apply, Fin.sum_univ_three]; ring
          linarith only [this, hk₁, hk₂]
        rw [hd1, hd2, hlagr]; ring
      rw [h1, hez, mul_zero]
    have hdm0 : vecDot (k₁ - k₂) (k₁ - k₂) = 0 := (mul_eq_zero.mp hprod_zero).resolve_right hp
    have hk_eq : k₁ = k₂ := by
      have hsum : (k₁ 0 - k₂ 0) ^ 2 + (k₁ 1 - k₂ 1) ^ 2 + (k₁ 2 - k₂ 2) ^ 2 = 0 := by
        simpa [vecDot, Pi.sub_apply, Fin.sum_univ_three, pow_two] using hdm0
      funext i
      match i with
      | 0 => nlinarith [sq_nonneg (k₁ 0 - k₂ 0), sq_nonneg (k₁ 1 - k₂ 1), sq_nonneg (k₁ 2 - k₂ 2)]
      | 1 => nlinarith [sq_nonneg (k₁ 0 - k₂ 0), sq_nonneg (k₁ 1 - k₂ 1), sq_nonneg (k₁ 2 - k₂ 2)]
      | 2 => nlinarith [sq_nonneg (k₁ 0 - k₂ 0), sq_nonneg (k₁ 1 - k₂ 1), sq_nonneg (k₁ 2 - k₂ 2)]
    have hBp0 : Bp = 0 := by
      funext i; dsimp only [Bp]
      rw [← hk_eq, dotC_comm a₁ (ofReal3 k₁), hd₁, zero_mul, dotC_comm a₂ (ofReal3 k₁)]
      rw [hk_eq, hd₂, zero_mul, add_zero]; rfl
    have hwp0 : wp = 0 := by
      funext i; dsimp only [wp, lerayProjC]
      rw [hBp0]; simp [dotC]
    refine ⟨hwp_k1, hwp_k2, ?_, ?_⟩
    · intro _ _ _ _ _; rw [hwp0]; simp [innerC]
    · have hnw0 : normSqC wp = 0 := by rw [hwp0]; simp [normSqC]
      rw [hnw0, zero_mul, ← hlagr, hez, mul_zero]
  · have he_pos : 0 < vecSqNorm e := lt_of_le_of_ne he_nn (Ne.symm hez)
    have heC_ne : ((vecSqNorm e : ℝ) : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr (ne_of_gt he_pos)
    have hprop := complex_perp_two_real_proportional k₁ k₂ wp hwp_k1 hwp_k2
    let lamC : ℂ := dotC (ofReal3 e) wp / ((vecSqNorm e : ℝ) : ℂ)
    have hwp_lam : ∀ i : Fin 3, wp i = lamC * (e i : ℂ) := by
      intro i
      dsimp only [lamC]
      apply mul_left_cancel₀ heC_ne
      rw [hprop i]
      dsimp only [e]
      rw [← mul_assoc, mul_div_cancel₀ _ heC_ne]
    have hke : vecDot (k₁ + k₂) e = 0 := by
      simp only [e, vecDot, crossR, Pi.add_apply, Fin.sum_univ_three]; ring
    have hek : vecDot e (k₁ + k₂) = 0 := by
      simp only [e, vecDot, crossR, Pi.add_apply, Fin.sum_univ_three]; ring
    refine ⟨hwp_k1, hwp_k2, ?_, ?_⟩
    · -- Part 3: Exact 50/50 helicity split!
      intro κp hp_m hm_m hhp hhm
      have hinner_fac : ∀ h : Vec3C, innerC h wp = lamC * innerC h (ofReal3 e) := by
        intro h
        simp only [innerC, ofReal3, Fin.sum_univ_three, hwp_lam]; ring
      rw [hinner_fac hp_m, hinner_fac hm_m, Complex.normSq_mul, Complex.normSq_mul,
        helical_innerC_real_perp_normSq hhp hke, helical_innerC_real_perp_normSq hhm hke]
    · -- Part 4: Universal sin² θ ceiling via 2-term complex Cauchy–Schwarz + Parseval!
      have hde_eq : dotC (ofReal3 e) wp =
          dotC a₁ (ofReal3 k₂) * dotC (ofReal3 e) a₂ +
            dotC a₂ (ofReal3 k₁) * dotC (ofReal3 e) a₁ := by
        rw [dotC_ofReal3_perp_lerayProjC e (k₁ + k₂) Bp hek]
        simp only [Bp, dotC, ofReal3, Fin.sum_univ_three]; ring
      have hnorm_wp :
          vecSqNorm e * normSqC wp = Complex.normSq (dotC (ofReal3 e) wp) := by
        have h1 : (vecSqNorm e) ^ 2 * normSqC wp =
            Complex.normSq (dotC (ofReal3 e) wp) * vecSqNorm e := by
          have h2 : ∀ i, Complex.normSq (((vecSqNorm e : ℝ) : ℂ) * wp i) =
              Complex.normSq (dotC (ofReal3 e) wp) * (e i) ^ 2 := by
            intro i
            rw [hprop i, Complex.normSq_mul, Complex.normSq_ofReal]
            dsimp only [e]; ring
          calc (vecSqNorm e) ^ 2 * normSqC wp
              = ∑ i : Fin 3, Complex.normSq (((vecSqNorm e : ℝ) : ℂ) * wp i) := by
                  simp only [normSqC, Complex.normSq_mul, Complex.normSq_ofReal,
                    Fin.sum_univ_three]; ring
            _ = ∑ i : Fin 3, Complex.normSq (dotC (ofReal3 e) wp) * (e i) ^ 2 := by
                  refine Finset.sum_congr rfl fun i _ => h2 i
            _ = Complex.normSq (dotC (ofReal3 e) wp) * vecSqNorm e := by
                  simp only [vecSqNorm, Fin.sum_univ_three]; ring
        exact mul_right_cancel₀ (ne_of_gt he_pos) (by linarith only [h1])
      have hcs := complex_cauchy_schwarz_two
        (((κ : ℝ) : ℂ) * dotC a₁ (ofReal3 k₂)) (dotC (ofReal3 e) a₁)
        (((κ : ℝ) : ℂ) * dotC a₂ (ofReal3 k₁)) (dotC (ofReal3 e) a₂)
      have hcs_lhs :
          Complex.normSq
            ((((κ : ℝ) : ℂ) * dotC a₁ (ofReal3 k₂)) * dotC (ofReal3 e) a₂ +
              (((κ : ℝ) : ℂ) * dotC a₂ (ofReal3 k₁)) * dotC (ofReal3 e) a₁) =
            κ ^ 2 * (vecSqNorm e * normSqC wp) := by
        have hfac :
            (((κ : ℝ) : ℂ) * dotC a₁ (ofReal3 k₂)) * dotC (ofReal3 e) a₂ +
              (((κ : ℝ) : ℂ) * dotC a₂ (ofReal3 k₁)) * dotC (ofReal3 e) a₁ =
            ((κ : ℝ) : ℂ) * dotC (ofReal3 e) wp := by
          rw [hde_eq]; ring
        rw [hfac, Complex.normSq_mul, Complex.normSq_ofReal, hnorm_wp]; ring
      have hp1 := complex_perp_parseval_k1 k₁ k₂ a₁ κ hk₁ hd₁
      have hp2_raw := complex_perp_parseval_k1 k₂ k₁ a₂ κ hk₂ hd₂
      have he_swap : crossR k₂ k₁ = fun i => -e i := by
        funext i
        match i with
        | 0 => simp only [e, crossR]; ring
        | 1 => simp only [e, crossR]; ring
        | 2 => simp only [e, crossR]; ring
      have hp2 :
          κ ^ 2 * Complex.normSq (dotC a₂ (ofReal3 k₁)) +
              Complex.normSq (dotC (ofReal3 e) a₂) =
            vecSqNorm e * normSqC a₂ := by
        have hns : vecSqNorm (crossR k₂ k₁) = vecSqNorm e := by
          simp only [vecSqNorm, Fin.sum_univ_three, he_swap]; ring
        have hd_neg : Complex.normSq (dotC (ofReal3 (crossR k₂ k₁)) a₂) =
            Complex.normSq (dotC (ofReal3 e) a₂) := by
          have : dotC (ofReal3 (crossR k₂ k₁)) a₂ = -dotC (ofReal3 e) a₂ := by
            simp only [dotC, ofReal3, Fin.sum_univ_three, he_swap]; push_cast; ring
          rw [this, Complex.normSq_neg]
        rw [hns, hd_neg] at hp2_raw
        exact hp2_raw
      have hf1 :
          Complex.normSq (((κ : ℝ) : ℂ) * dotC a₁ (ofReal3 k₂)) +
              Complex.normSq (dotC (ofReal3 e) a₁) =
            vecSqNorm e * normSqC a₁ := by
        rw [Complex.normSq_mul, Complex.normSq_ofReal]; linarith only [hp1]
      have hf2 :
          Complex.normSq (dotC (ofReal3 e) a₂) +
              Complex.normSq (((κ : ℝ) : ℂ) * dotC a₂ (ofReal3 k₁)) =
            vecSqNorm e * normSqC a₂ := by
        rw [Complex.normSq_mul, Complex.normSq_ofReal]; linarith only [hp2]
      rw [hcs_lhs, hf1, hf2] at hcs
      have hfinal : vecSqNorm e * (normSqC wp * κ ^ 2) ≤
          vecSqNorm e * (normSqC a₁ * normSqC a₂ * vecSqNorm e) := by
        linarith only [hcs]
      rw [← hlagr]
      exact le_of_mul_le_mul_left hfinal he_pos

-- ============================================================================
-- Theorem 15: Unequal-Shell Zero-Backscatter Impossibility (Equal-Shell Lock)
-- ============================================================================

/-- **Theorem 15 (`unequal_shell_zero_backscatter_impossibility`) — Equal-Shell Lock**:
For ANY non-collinear wavevectors `k₁, k₂ : Vec3` with UNEQUAL norms (`|k₁|² ≠ |k₂|²`,
`|k₁ × k₂|² > 0`, `k₁ ± k₂ ≠ 0`) and ANY complex divergence-free `a₁, a₂ : Vec3C`, exact zero
backscatter `P_{k₁ - k₂}(B₋) = 0` forces `P_{k₁ + k₂}(B₊) = 0` identically (indeed `B₊ = 0`).
Combined with Theorem 14, NO two-wave pair in `ℂ³ × ℂ³` can simultaneously achieve exact zero
backscatter AND nonzero helicity at `k₁ + k₂`.
*(Note from adversarial review: unlike single-helicity's uniform `≤ 1/2` gap, unequal-shell
mixed-helicity pairs still permit asymptotic `sup η_fwd = 1` as `|P_{k₊}|² = O(1 - η_fwd) → 0`,
while still forcing `H(w₊) = 0`.)* -/
theorem unequal_shell_zero_backscatter_impossibility
    (k₁ k₂ : Vec3) (hneq : vecDot k₁ k₁ ≠ vecDot k₂ k₂)
    (he : 0 < vecSqNorm (crossR k₁ k₂))
    (_hp : vecDot (k₁ + k₂) (k₁ + k₂) ≠ 0) (_hm : vecDot (k₁ - k₂) (k₁ - k₂) ≠ 0)
    (a₁ a₂ : Vec3C) (hd₁ : dotC (ofReal3 k₁) a₁ = 0) (hd₂ : dotC (ofReal3 k₂) a₂ = 0)
    (hbm : lerayProjC (k₁ - k₂)
      (fun i => dotC a₁ (ofReal3 k₂) * star (a₂ i) - dotC (star a₂) (ofReal3 k₁) * a₁ i) = 0) :
    lerayProjC (k₁ + k₂)
      (fun i => dotC a₁ (ofReal3 k₂) * a₂ i + dotC a₂ (ofReal3 k₁) * a₁ i) = 0 := by
  let Bm : Vec3C := fun i => dotC a₁ (ofReal3 k₂) * star (a₂ i) - dotC (star a₂) (ofReal3 k₁) * a₁ i
  let Bp : Vec3C := fun i => dotC a₁ (ofReal3 k₂) * a₂ i + dotC a₂ (ofReal3 k₁) * a₁ i
  let e : Vec3 := crossR k₁ k₂
  let wm : Vec3 := crossR (k₁ - k₂) e
  have hke : vecDot e (k₁ - k₂) = 0 := by
    simp only [e, vecDot, crossR, Pi.sub_apply, Fin.sum_univ_three]; ring
  have hkwm : vecDot wm (k₁ - k₂) = 0 := by
    simp only [wm, vecDot, crossR, Pi.sub_apply, Fin.sum_univ_three]; ring
  have hd2s : dotC (ofReal3 k₂) (star a₂) = 0 := by
    have hstar : dotC (ofReal3 k₂) (star a₂) = star (dotC (ofReal3 k₂) a₂) := by
      simp only [dotC, ofReal3, Pi.star_apply, Fin.sum_univ_three, Complex.star_def,
        map_add, map_mul, Complex.conj_ofReal]
    rw [hstar, hd₂, star_zero]
  -- Eq 1: Dot lerayProjC (k₁ - k₂) Bm = 0 with e
  have heq1 : dotC a₁ (ofReal3 k₂) * dotC (ofReal3 e) (star a₂) -
      dotC (star a₂) (ofReal3 k₁) * dotC (ofReal3 e) a₁ = 0 := by
    have h0 : dotC (ofReal3 e) (lerayProjC (k₁ - k₂) Bm) = 0 := by
      rw [hbm]; simp [dotC]
    rw [dotC_ofReal3_perp_lerayProjC e (k₁ - k₂) Bm hke] at h0
    have hexp :
        dotC (ofReal3 e) Bm =
          dotC a₁ (ofReal3 k₂) * dotC (ofReal3 e) (star a₂) -
            dotC (star a₂) (ofReal3 k₁) * dotC (ofReal3 e) a₁ := by
      simp only [Bm, dotC, ofReal3, Pi.star_apply, Fin.sum_univ_three]; ring
    rw [hexp] at h0
    exact h0
  -- Eq 2: Dot lerayProjC (k₁ - k₂) Bm = 0 with wm = (k₁ - k₂) × e
  have hwm_bac : ∀ i : Fin 3,
      wm i = vecDot (k₁ - k₂) k₂ * k₁ i - vecDot (k₁ - k₂) k₁ * k₂ i := by
    intro i
    match i with
    | 0 => simp only [wm, e, crossR, vecDot, Pi.sub_apply, Fin.sum_univ_three]; ring
    | 1 => simp only [wm, e, crossR, vecDot, Pi.sub_apply, Fin.sum_univ_three]; ring
    | 2 => simp only [wm, e, crossR, vecDot, Pi.sub_apply, Fin.sum_univ_three]; ring
  have hwm_a1 :
      dotC (ofReal3 wm) a₁ = ((vecDot k₁ k₂ - vecDot k₁ k₁ : ℝ) : ℂ) * dotC a₁ (ofReal3 k₂) := by
    have h1 :
        dotC (ofReal3 wm) a₁ =
          ((vecDot (k₁ - k₂) k₂ : ℝ) : ℂ) * dotC (ofReal3 k₁) a₁ -
            ((vecDot (k₁ - k₂) k₁ : ℝ) : ℂ) * dotC (ofReal3 k₂) a₁ := by
      simp only [dotC, ofReal3, Fin.sum_univ_three, hwm_bac]; push_cast; ring
    have h2 : vecDot (k₁ - k₂) k₁ = vecDot k₁ k₁ - vecDot k₁ k₂ := by
      simp only [vecDot, Pi.sub_apply, Fin.sum_univ_three]; ring
    rw [h1, hd₁, mul_zero, zero_sub, h2, dotC_comm (ofReal3 k₂) a₁]; push_cast; ring
  have hwm_a2s :
      dotC (ofReal3 wm) (star a₂) =
        ((vecDot k₁ k₂ - vecDot k₂ k₂ : ℝ) : ℂ) * dotC (star a₂) (ofReal3 k₁) := by
    have h1 :
        dotC (ofReal3 wm) (star a₂) =
          ((vecDot (k₁ - k₂) k₂ : ℝ) : ℂ) * dotC (ofReal3 k₁) (star a₂) -
            ((vecDot (k₁ - k₂) k₁ : ℝ) : ℂ) * dotC (ofReal3 k₂) (star a₂) := by
      simp only [dotC, ofReal3, Fin.sum_univ_three, hwm_bac]; push_cast; ring
    have h2 : vecDot (k₁ - k₂) k₂ = vecDot k₁ k₂ - vecDot k₂ k₂ := by
      simp only [vecDot, Pi.sub_apply, Fin.sum_univ_three]; ring
    rw [h1, hd2s, mul_zero, sub_zero, h2, dotC_comm (ofReal3 k₁) (star a₂)]
  have hprod0 :
      ((vecDot k₁ k₁ - vecDot k₂ k₂ : ℝ) : ℂ) *
        (dotC a₁ (ofReal3 k₂) * dotC (star a₂) (ofReal3 k₁)) = 0 := by
    have h0 : dotC (ofReal3 wm) (lerayProjC (k₁ - k₂) Bm) = 0 := by
      rw [hbm]; simp [dotC]
    rw [dotC_ofReal3_perp_lerayProjC wm (k₁ - k₂) Bm hkwm] at h0
    have hexp :
        dotC (ofReal3 wm) Bm =
          dotC a₁ (ofReal3 k₂) * dotC (ofReal3 wm) (star a₂) -
            dotC (star a₂) (ofReal3 k₁) * dotC (ofReal3 wm) a₁ := by
      simp only [Bm, dotC, ofReal3, Pi.star_apply, Fin.sum_univ_three]; ring
    rw [hexp, hwm_a1, hwm_a2s] at h0
    have hfac :
        dotC a₁ (ofReal3 k₂) *
            (((vecDot k₁ k₂ - vecDot k₂ k₂ : ℝ) : ℂ) * dotC (star a₂) (ofReal3 k₁)) -
          dotC (star a₂) (ofReal3 k₁) *
            (((vecDot k₁ k₂ - vecDot k₁ k₁ : ℝ) : ℂ) * dotC a₁ (ofReal3 k₂)) =
        ((vecDot k₁ k₁ - vecDot k₂ k₂ : ℝ) : ℂ) *
          (dotC a₁ (ofReal3 k₂) * dotC (star a₂) (ofReal3 k₁)) := by
      push_cast; ring
    rw [← hfac]; exact h0
  have hdiff_ne : ((vecDot k₁ k₁ - vecDot k₂ k₂ : ℝ) : ℂ) ≠ 0 :=
    Complex.ofReal_ne_zero.mpr (sub_ne_zero.mpr hneq)
  have hor : dotC a₁ (ofReal3 k₂) = 0 ∨ dotC (star a₂) (ofReal3 k₁) = 0 :=
    mul_eq_zero.mp ((mul_eq_zero.mp hprod0).resolve_left hdiff_ne)
  have hstar_a2k1 : dotC (star a₂) (ofReal3 k₁) = star (dotC a₂ (ofReal3 k₁)) := by
    simp only [dotC, ofReal3, Pi.star_apply, Fin.sum_univ_three, Complex.star_def,
      map_add, map_mul, Complex.conj_ofReal]
  have hstar_ea2 : dotC (ofReal3 e) (star a₂) = star (dotC (ofReal3 e) a₂) := by
    simp only [dotC, ofReal3, Pi.star_apply, Fin.sum_univ_three, Complex.star_def,
      map_add, map_mul, Complex.conj_ofReal]
  have heC_ne : ((vecSqNorm e : ℝ) : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr (ne_of_gt he)
  have hBp0 : Bp = 0 := by
    rcases hor with h12 | h21
    · rw [h12, zero_mul, zero_sub, neg_eq_zero] at heq1
      rcases mul_eq_zero.mp heq1 with h21' | hea1
      · have ha2k1 : dotC a₂ (ofReal3 k₁) = 0 := by
          rw [hstar_a2k1] at h21'; exact star_eq_zero.mp h21'
        funext i; dsimp only [Bp]; rw [h12, ha2k1, zero_mul, zero_mul, add_zero]; rfl
      · have ha1_k2 : dotC (ofReal3 k₂) a₁ = 0 := by rw [dotC_comm]; exact h12
        have ha1_0 : ∀ i : Fin 3, a₁ i = 0 := by
          intro i
          have hp1 := complex_perp_two_real_proportional k₁ k₂ a₁ hd₁ ha1_k2 i
          rw [hea1, zero_mul] at hp1
          exact (mul_eq_zero.mp hp1).resolve_left heC_ne
        funext i; dsimp only [Bp]; rw [h12, ha1_0 i, zero_mul, mul_zero, add_zero]; rfl
    · have ha2k1 : dotC a₂ (ofReal3 k₁) = 0 := by
        rw [hstar_a2k1] at h21; exact star_eq_zero.mp h21
      rw [h21, zero_mul, sub_zero] at heq1
      rcases mul_eq_zero.mp heq1 with h12' | hea2s
      · funext i; dsimp only [Bp]; rw [h12', ha2k1, zero_mul, zero_mul, add_zero]; rfl
      · have hea2 : dotC (ofReal3 e) a₂ = 0 := by
          rw [hstar_ea2] at hea2s; exact star_eq_zero.mp hea2s
        have ha2_k1 : dotC (ofReal3 k₁) a₂ = 0 := by rw [dotC_comm]; exact ha2k1
        have ha2_0 : ∀ i : Fin 3, a₂ i = 0 := by
          intro i
          have hp2 := complex_perp_two_real_proportional k₁ k₂ a₂ ha2_k1 hd₂ i
          rw [hea2, zero_mul] at hp2
          exact (mul_eq_zero.mp hp2).resolve_left heC_ne
        funext i; dsimp only [Bp]; rw [ha2k1, ha2_0 i, mul_zero, zero_mul, add_zero]; rfl
  change lerayProjC (k₁ + k₂) Bp = 0
  rw [hBp0]
  funext i; simp [lerayProjC, dotC]

-- ============================================================================
-- Theorem 16: Latitude-Circle Toroidal/Poloidal Zero Backscatter & Cone Collapse
-- ============================================================================

/-- **Theorem 16 (`latitude_circle_toroidal_poloidal_zero_backscatter_and_cone_collapse`)**:
For ANY fixed unit axis `Ω : Vec3` (`|Ω|² = 1`) and ANY two equal-shell, equal-latitude wavevectors
`k₁, k₂ : Vec3` (`|k₁|² = |k₂|² = κ² > 0`, `Ω · k₁ = Ω · k₂ = c₀`, `R² := κ² - c₀² > 0`,
`k₁ ± k₂ ≠ 0`), defining Toroidal `vt_j := Ω × k_j`, Poloidal `vp_j := P_{k_j}(Ω)`, and horizontal
shrinkage factor `rsq := |(k₁ - c₀ Ω) + (k₂ - c₀ Ω)|² / (4 R²)`:
1. Exact zero backscatter for BOTH Toroidal and Poloidal polarizations simultaneously!
2. Exact Poloidal closure: BOTH `P_{k₊}(B₊^tor)` and `P_{k₊}(B₊^pol)` are parallel to `P_{k₊}(Ω)`.
3. Exact cone-narrowing geometry: `Ω · (k₁ + k₂) = 2 c₀` and `|(k₁ + k₂) - (2 c₀) Ω|² = 4 rsq R²`,
   so `tan² α_new = rsq · tan² α`.
4. Exact referee-corrected Conical Needle Collapse pumping trade-off identity:
   `|P_{k₊}(B₊^tor)|² · |k₁ + k₂|² = 64 c₀² R⁶ rsq (1 - rsq)²`. -/
theorem latitude_circle_toroidal_poloidal_zero_backscatter_and_cone_collapse
    (Ω k₁ k₂ : Vec3) (κ c₀ : ℝ) (_hκ : 0 < κ) (hΩ : vecDot Ω Ω = 1)
    (hk₁ : vecDot k₁ k₁ = κ ^ 2) (hk₂ : vecDot k₂ k₂ = κ ^ 2)
    (hlat₁ : vecDot Ω k₁ = c₀) (hlat₂ : vecDot Ω k₂ = c₀)
    (hR : 0 < κ ^ 2 - c₀ ^ 2)
    (hp : vecDot (k₁ + k₂) (k₁ + k₂) ≠ 0) (hm : vecDot (k₁ - k₂) (k₁ - k₂) ≠ 0) :
    let vt₁ := crossR Ω k₁
    let vt₂ := crossR Ω k₂
    let vp₁ := lerayProjR k₁ Ω
    let vp₂ := lerayProjR k₂ Ω
    let Rsq := κ ^ 2 - c₀ ^ 2
    let rsq := vecSqNorm ((k₁ - fun i => c₀ * Ω i) + (k₂ - fun i => c₀ * Ω i)) / (4 * Rsq)
    let Bp_t := lerayProjR (k₁ + k₂) (fun i => vecDot vt₁ k₂ * vt₂ i + vecDot vt₂ k₁ * vt₁ i)
    let Bp_p := lerayProjR (k₁ + k₂) (fun i => vecDot vp₁ k₂ * vp₂ i + vecDot vp₂ k₁ * vp₁ i)
    (lerayProjR (k₁ - k₂) (fun i => vecDot vt₁ k₂ * vt₂ i - vecDot vt₂ k₁ * vt₁ i) = 0) ∧
    (lerayProjR (k₁ - k₂) (fun i => vecDot vp₁ k₂ * vp₂ i - vecDot vp₂ k₁ * vp₁ i) = 0) ∧
    (crossR Bp_t (lerayProjR (k₁ + k₂) Ω) = 0) ∧
    (crossR Bp_p (lerayProjR (k₁ + k₂) Ω) = 0) ∧
    (vecDot Ω (k₁ + k₂) = 2 * c₀ ∧
      vecSqNorm (fun i => (k₁ + k₂) i - 2 * c₀ * Ω i) = 4 * rsq * Rsq) ∧
    (vecSqNorm Bp_t * vecDot (k₁ + k₂) (k₁ + k₂) =
      64 * c₀ ^ 2 * Rsq ^ 3 * rsq * (1 - rsq) ^ 2) := by
  dsimp only
  let vt₁ := crossR Ω k₁
  let vt₂ := crossR Ω k₂
  let vp₁ := lerayProjR k₁ Ω
  let vp₂ := lerayProjR k₂ Ω
  let Rsq := κ ^ 2 - c₀ ^ 2
  let r₁ : Vec3 := fun i => k₁ i - c₀ * Ω i
  let r₂ : Vec3 := fun i => k₂ i - c₀ * Ω i
  let rsq := vecSqNorm ((k₁ - fun i => c₀ * Ω i) + (k₂ - fun i => c₀ * Ω i)) / (4 * Rsq)
  let Bp_t_raw : Vec3 := fun i => vecDot vt₁ k₂ * vt₂ i + vecDot vt₂ k₁ * vt₁ i
  let Bp_t := lerayProjR (k₁ + k₂) Bp_t_raw
  let Bp_p_raw : Vec3 := fun i => vecDot vp₁ k₂ * vp₂ i + vecDot vp₂ k₁ * vp₁ i
  let Bp_p := lerayProjR (k₁ + k₂) Bp_p_raw
  let s : ℝ := vecDot vt₁ k₂
  have hR_ne : Rsq ≠ 0 := ne_of_gt hR
  have hvt2_k1 : vecDot vt₂ k₁ = -s := by
    simp only [s, vt₁, vt₂, vecDot, crossR, Fin.sum_univ_three]; ring
  -- Part 1: Toroidal zero backscatter
  have htor_bm : lerayProjR (k₁ - k₂) (fun i => vecDot vt₁ k₂ * vt₂ i - vecDot vt₂ k₁ * vt₁ i) = 0 := by
    apply lerayProjR_eq_zero_of_crossR_eq_zero _ _ hm
    funext i
    have hbac :
        crossR (k₁ - k₂) (fun j => s * vt₂ j - (-s) * vt₁ j) i =
          s * ((vecDot k₁ k₁ - vecDot k₂ k₂) * Ω i - (vecDot Ω k₁ - vecDot Ω k₂) * (k₁ + k₂) i) := by
      match i with
      | 0 => simp only [vt₁, vt₂, crossR, vecDot, Pi.sub_apply, Pi.add_apply, Fin.sum_univ_three]; ring
      | 1 => simp only [vt₁, vt₂, crossR, vecDot, Pi.sub_apply, Pi.add_apply, Fin.sum_univ_three]; ring
      | 2 => simp only [vt₁, vt₂, crossR, vecDot, Pi.sub_apply, Pi.add_apply, Fin.sum_univ_three]; ring
    have heq : (fun j => vecDot vt₁ k₂ * vt₂ j - vecDot vt₂ k₁ * vt₁ j) =
        (fun j => s * vt₂ j - (-s) * vt₁ j) := by
      funext j; rw [hvt2_k1]
    rw [heq, hbac, hk₁, hk₂, hlat₁, hlat₂]; simp
  -- Part 2: Poloidal zero backscatter
  have hvp_eq1 : ∀ i, vp₁ i = Ω i - (c₀ / κ ^ 2) * k₁ i := by
    intro i; dsimp only [vp₁, lerayProjR]
    have hdot : vecDot k₁ Ω = c₀ := by rw [← hlat₁]; simp only [vecDot, Fin.sum_univ_three]; ring
    rw [hdot, hk₁]
  have hvp_eq2 : ∀ i, vp₂ i = Ω i - (c₀ / κ ^ 2) * k₂ i := by
    intro i; dsimp only [vp₂, lerayProjR]
    have hdot : vecDot k₂ Ω = c₀ := by rw [← hlat₂]; simp only [vecDot, Fin.sum_univ_three]; ring
    rw [hdot, hk₂]
  have hvp1_k2 : vecDot vp₁ k₂ = c₀ - (c₀ / κ ^ 2) * vecDot k₁ k₂ := by
    simp only [vecDot, Fin.sum_univ_three, hvp_eq1]
    have : Ω 0 * k₂ 0 + Ω 1 * k₂ 1 + Ω 2 * k₂ 2 = c₀ := by simpa [vecDot, Fin.sum_univ_three] using hlat₂
    linarith only [this]
  have hvp2_k1 : vecDot vp₂ k₁ = c₀ - (c₀ / κ ^ 2) * vecDot k₁ k₂ := by
    simp only [vecDot, Fin.sum_univ_three, hvp_eq2]
    have : Ω 0 * k₁ 0 + Ω 1 * k₁ 1 + Ω 2 * k₁ 2 = c₀ := by simpa [vecDot, Fin.sum_univ_three] using hlat₁
    linarith only [this]
  have hpol_bm : lerayProjR (k₁ - k₂) (fun i => vecDot vp₁ k₂ * vp₂ i - vecDot vp₂ k₁ * vp₁ i) = 0 := by
    let αp : ℝ := c₀ - (c₀ / κ ^ 2) * vecDot k₁ k₂
    have heq : (fun i => vecDot vp₁ k₂ * vp₂ i - vecDot vp₂ k₁ * vp₁ i) =
        (fun i => (αp * (c₀ / κ ^ 2)) * (k₁ - k₂) i) := by
      funext i
      rw [hvp1_k2, hvp2_k1, hvp_eq1 i, hvp_eq2 i]
      dsimp only [αp]; simp only [Pi.sub_apply]; ring
    rw [heq]
    exact lerayProjR_smul_self (k₁ - k₂) (αp * (c₀ / κ ^ 2)) hm
  -- Part 3: Toroidal forward output is parallel to P_{k₊}(Ω)
  have hkp_km : vecDot (k₁ + k₂) (k₁ - k₂) = 0 := by
    have : vecDot (k₁ + k₂) (k₁ - k₂) = vecDot k₁ k₁ - vecDot k₂ k₂ := by
      simp only [vecDot, Pi.add_apply, Pi.sub_apply, Fin.sum_univ_three]; ring
    rw [this, hk₁, hk₂, sub_self]
  have htor_pol : crossR Bp_t (lerayProjR (k₁ + k₂) Ω) = 0 := by
    have h1a : vecDot (k₁ + k₂) Bp_t = 0 := by
      have : vecDot (k₁ + k₂) Bp_t =
          vecDot (k₁ + k₂) Bp_t_raw -
            (vecDot (k₁ + k₂) Bp_t_raw / vecDot (k₁ + k₂) (k₁ + k₂)) * vecDot (k₁ + k₂) (k₁ + k₂) := by
        simp only [Bp_t, lerayProjR, vecDot, Fin.sum_univ_three]; ring
      rw [this, div_mul_cancel₀ _ hp, sub_self]
    have h1b : vecDot (k₁ - k₂) Bp_t = 0 := by
      have hraw : vecDot (k₁ - k₂) Bp_t_raw = 0 := by
        have heq : ∀ i, Bp_t_raw i = s * (vt₂ i - vt₁ i) := by
          intro i; dsimp only [Bp_t_raw]; rw [hvt2_k1]; ring
        simp only [vecDot, Fin.sum_univ_three, heq, vt₁, vt₂, crossR, Pi.sub_apply]; ring
      have : vecDot (k₁ - k₂) Bp_t =
          vecDot (k₁ - k₂) Bp_t_raw -
            (vecDot (k₁ + k₂) Bp_t_raw / vecDot (k₁ + k₂) (k₁ + k₂)) * vecDot (k₁ + k₂) (k₁ - k₂) := by
        simp only [Bp_t, lerayProjR, vecDot, Fin.sum_univ_three]; ring
      rw [this, hraw, hkp_km, mul_zero, sub_zero]
    have h2a : vecDot (k₁ + k₂) (lerayProjR (k₁ + k₂) Ω) = 0 := by
      have : vecDot (k₁ + k₂) (lerayProjR (k₁ + k₂) Ω) =
          vecDot (k₁ + k₂) Ω -
            (vecDot (k₁ + k₂) Ω / vecDot (k₁ + k₂) (k₁ + k₂)) * vecDot (k₁ + k₂) (k₁ + k₂) := by
        simp only [lerayProjR, vecDot, Fin.sum_univ_three]; ring
      rw [this, div_mul_cancel₀ _ hp, sub_self]
    have h2b : vecDot (k₁ - k₂) (lerayProjR (k₁ + k₂) Ω) = 0 := by
      have hkm_Ω : vecDot (k₁ - k₂) Ω = 0 := by
        have : vecDot (k₁ - k₂) Ω = vecDot Ω k₁ - vecDot Ω k₂ := by
          simp only [vecDot, Pi.sub_apply, Fin.sum_univ_three]; ring
        rw [this, hlat₁, hlat₂, sub_self]
      have : vecDot (k₁ - k₂) (lerayProjR (k₁ + k₂) Ω) =
          vecDot (k₁ - k₂) Ω -
            (vecDot (k₁ + k₂) Ω / vecDot (k₁ + k₂) (k₁ + k₂)) * vecDot (k₁ + k₂) (k₁ - k₂) := by
        simp only [lerayProjR, vecDot, Fin.sum_univ_three]; ring
      rw [this, hkm_Ω, hkp_km, mul_zero, sub_zero]
    have hcross_kp_km_pos : 0 < vecSqNorm (crossR (k₁ + k₂) (k₁ - k₂)) := by
      have hlagr :
          vecSqNorm (crossR (k₁ + k₂) (k₁ - k₂)) =
            vecDot (k₁ + k₂) (k₁ + k₂) * vecDot (k₁ - k₂) (k₁ - k₂) - (vecDot (k₁ + k₂) (k₁ - k₂)) ^ 2 := by
        simp only [vecSqNorm, vecDot, crossR, Fin.sum_univ_three]; ring
      have hdp_pos : 0 < vecDot (k₁ + k₂) (k₁ + k₂) :=
        lt_of_le_of_ne (vecDot_self_nonneg (k₁ + k₂)) (Ne.symm hp)
      have hdm_pos : 0 < vecDot (k₁ - k₂) (k₁ - k₂) :=
        lt_of_le_of_ne (vecDot_self_nonneg (k₁ - k₂)) (Ne.symm hm)
      rw [hlagr, hkp_km]; nlinarith
    have hp1 := real_perp_two_proportional (k₁ + k₂) (k₁ - k₂) Bp_t h1a h1b
    have hp2 := real_perp_two_proportional (k₁ + k₂) (k₁ - k₂) (lerayProjR (k₁ + k₂) Ω) h2a h2b
    have hsq_ne : (vecSqNorm (crossR (k₁ + k₂) (k₁ - k₂))) ^ 2 ≠ 0 :=
      ne_of_gt (sq_pos_of_pos hcross_kp_km_pos)
    funext i
    simp only [Pi.zero_apply]
    apply mul_left_cancel₀ hsq_ne
    rw [mul_zero]
    have hexp :
        (vecSqNorm (crossR (k₁ + k₂) (k₁ - k₂))) ^ 2 * crossR Bp_t (lerayProjR (k₁ + k₂) Ω) i =
          crossR (fun j => vecSqNorm (crossR (k₁ + k₂) (k₁ - k₂)) * Bp_t j)
                 (fun j => vecSqNorm (crossR (k₁ + k₂) (k₁ - k₂)) * lerayProjR (k₁ + k₂) Ω j) i := by
      match i with
      | 0 => simp only [crossR]; ring
      | 1 => simp only [crossR]; ring
      | 2 => simp only [crossR]; ring
    rw [hexp]
    have hsub1 : (fun j => vecSqNorm (crossR (k₁ + k₂) (k₁ - k₂)) * Bp_t j) =
        (fun j => vecDot (crossR (k₁ + k₂) (k₁ - k₂)) Bp_t * crossR (k₁ + k₂) (k₁ - k₂) j) :=
      funext hp1
    have hsub2 : (fun j => vecSqNorm (crossR (k₁ + k₂) (k₁ - k₂)) * lerayProjR (k₁ + k₂) Ω j) =
        (fun j => vecDot (crossR (k₁ + k₂) (k₁ - k₂)) (lerayProjR (k₁ + k₂) Ω) *
          crossR (k₁ + k₂) (k₁ - k₂) j) :=
      funext hp2
    rw [hsub1, hsub2]
    match i with
    | 0 => simp only [crossR]; ring
    | 1 => simp only [crossR]; ring
    | 2 => simp only [crossR]; ring
  -- Part 4: Poloidal forward output is literally (2 αp) • P_{k₊}(Ω)!
  have hpol_pol : crossR Bp_p (lerayProjR (k₁ + k₂) Ω) = 0 := by
    let αp : ℝ := c₀ - (c₀ / κ ^ 2) * vecDot k₁ k₂
    have hraw : ∀ i, Bp_p_raw i = (2 * αp) * Ω i - (αp * (c₀ / κ ^ 2)) * (k₁ + k₂) i := by
      intro i; dsimp only [Bp_p_raw]
      rw [hvp1_k2, hvp2_k1, hvp_eq1 i, hvp_eq2 i]
      dsimp only [αp]; simp only [Pi.add_apply]; ring
    have hproj : ∀ i, Bp_p i = (2 * αp) * lerayProjR (k₁ + k₂) Ω i := by
      intro i; dsimp only [Bp_p, lerayProjR]
      have hdot : vecDot (k₁ + k₂) Bp_p_raw =
          (2 * αp) * vecDot (k₁ + k₂) Ω - (αp * (c₀ / κ ^ 2)) * vecDot (k₁ + k₂) (k₁ + k₂) := by
        simp only [vecDot, Fin.sum_univ_three, hraw]; ring
      rw [hraw i, hdot]
      field_simp [hp]; ring
    funext i
    simp only [Pi.zero_apply]
    rw [show Bp_p = fun j => (2 * αp) * lerayProjR (k₁ + k₂) Ω j from funext hproj]
    match i with
    | 0 => simp only [crossR]; ring
    | 1 => simp only [crossR]; ring
    | 2 => simp only [crossR]; ring
  -- Part 5 & Part 6: Cone-narrowing geometry and exact 64 c₀² R⁶ rsq (1 - rsq)² pumping identity!
  have hΩ_kp : vecDot Ω (k₁ + k₂) = 2 * c₀ := by
    have : vecDot Ω (k₁ + k₂) = vecDot Ω k₁ + vecDot Ω k₂ := by
      simp only [vecDot, Pi.add_apply, Fin.sum_univ_three]; ring
    rw [this, hlat₁, hlat₂]; ring
  have hhor_eq : (fun i => (k₁ + k₂) i - 2 * c₀ * Ω i) =
      ((k₁ - fun i => c₀ * Ω i) + (k₂ - fun i => c₀ * Ω i)) := by
    funext i; simp only [Pi.add_apply, Pi.sub_apply]; ring
  have hhor_norm : vecSqNorm (fun i => (k₁ + k₂) i - 2 * c₀ * Ω i) = 4 * rsq * Rsq := by
    rw [hhor_eq]; dsimp only [rsq]; field_simp [hR_ne]
  have hr1_sq : vecDot r₁ r₁ = Rsq := by
    have : vecDot r₁ r₁ = vecDot k₁ k₁ - 2 * c₀ * vecDot Ω k₁ + c₀ ^ 2 * vecDot Ω Ω := by
      simp only [r₁, vecDot, Fin.sum_univ_three]; ring
    rw [this, hk₁, hlat₁, hΩ]; dsimp only [Rsq]; ring
  have hr2_sq : vecDot r₂ r₂ = Rsq := by
    have : vecDot r₂ r₂ = vecDot k₂ k₂ - 2 * c₀ * vecDot Ω k₂ + c₀ ^ 2 * vecDot Ω Ω := by
      simp only [r₂, vecDot, Fin.sum_univ_three]; ring
    rw [this, hk₂, hlat₂, hΩ]; dsimp only [Rsq]; ring
  have hr1_Ω : vecDot Ω r₁ = 0 := by
    have : vecDot Ω r₁ = vecDot Ω k₁ - c₀ * vecDot Ω Ω := by
      simp only [r₁, vecDot, Fin.sum_univ_three]; ring
    rw [this, hlat₁, hΩ]; ring
  have hr2_Ω : vecDot Ω r₂ = 0 := by
    have : vecDot Ω r₂ = vecDot Ω k₂ - c₀ * vecDot Ω Ω := by
      simp only [r₂, vecDot, Fin.sum_univ_three]; ring
    rw [this, hlat₂, hΩ]; ring
  have hr12_dot : vecDot r₁ r₂ = (2 * rsq - 1) * Rsq := by
    have hsum_sq : vecSqNorm ((k₁ - fun i => c₀ * Ω i) + (k₂ - fun i => c₀ * Ω i)) =
        vecDot r₁ r₁ + vecDot r₂ r₂ + 2 * vecDot r₁ r₂ := by
      simp only [vecSqNorm, vecDot, r₁, r₂, Pi.add_apply, Pi.sub_apply, Fin.sum_univ_three]; ring
    have h4 : 4 * rsq * Rsq = vecDot r₁ r₁ + vecDot r₂ r₂ + 2 * vecDot r₁ r₂ := by
      rw [← hsum_sq]; dsimp only [rsq]; field_simp [hR_ne]
    rw [hr1_sq, hr2_sq] at h4
    linarith only [h4]
  have hkm_sq : vecDot (k₁ - k₂) (k₁ - k₂) = 4 * (1 - rsq) * Rsq := by
    have : vecDot (k₁ - k₂) (k₁ - k₂) = vecDot r₁ r₁ + vecDot r₂ r₂ - 2 * vecDot r₁ r₂ := by
      simp only [vecDot, r₁, r₂, Pi.sub_apply, Fin.sum_univ_three]; ring
    rw [this, hr1_sq, hr2_sq, hr12_dot]; ring
  have hkp_sq : vecDot (k₁ + k₂) (k₁ + k₂) = 4 * rsq * Rsq + 4 * c₀ ^ 2 := by
    have : vecDot (k₁ + k₂) (k₁ + k₂) =
        vecSqNorm (fun i => (k₁ + k₂) i - 2 * c₀ * Ω i) +
          4 * c₀ * (vecDot Ω r₁ + vecDot Ω r₂) + 4 * c₀ ^ 2 * vecDot Ω Ω := by
      simp only [vecDot, vecSqNorm, r₁, r₂, Pi.add_apply, Fin.sum_univ_three]; ring
    rw [this, hhor_norm, hr1_Ω, hr2_Ω, hΩ]; ring
  have hs_sq : s ^ 2 = 4 * rsq * (1 - rsq) * Rsq ^ 2 := by
    have hs_r : s = vecDot Ω (crossR r₁ r₂) := by
      simp only [s, vt₁, r₁, r₂, vecDot, crossR, Fin.sum_univ_three]; ring
    have hfun : crossR Ω (crossR r₁ r₂) = 0 := by
      funext j
      simp only [Pi.zero_apply]
      have hbac : crossR Ω (crossR r₁ r₂) j = vecDot Ω r₂ * r₁ j - vecDot Ω r₁ * r₂ j := by
        match j with
        | 0 => simp only [crossR, vecDot, Fin.sum_univ_three]; ring
        | 1 => simp only [crossR, vecDot, Fin.sum_univ_three]; ring
        | 2 => simp only [crossR, vecDot, Fin.sum_univ_three]; ring
      rw [hbac, hr1_Ω, hr2_Ω]; ring
    have hcross_par : ∀ i, crossR r₁ r₂ i = s * Ω i := by
      intro i
      have hbac2 : crossR Ω (crossR Ω (crossR r₁ r₂)) i =
          vecDot Ω (crossR r₁ r₂) * Ω i - vecDot Ω Ω * crossR r₁ r₂ i := by
        match i with
        | 0 => simp only [crossR, vecDot, Fin.sum_univ_three]; ring
        | 1 => simp only [crossR, vecDot, Fin.sum_univ_three]; ring
        | 2 => simp only [crossR, vecDot, Fin.sum_univ_three]; ring
      have hlhs0 : crossR Ω (crossR Ω (crossR r₁ r₂)) i = 0 := by
        rw [hfun]
        match i with
        | 0 => simp [crossR]
        | 1 => simp [crossR]
        | 2 => simp [crossR]
      rw [hΩ, one_mul, ← hs_r] at hbac2
      linarith only [hbac2, hlhs0]
    have hcr_sq : vecSqNorm (crossR r₁ r₂) = s ^ 2 := by
      have : vecSqNorm (crossR r₁ r₂) = s ^ 2 * vecDot Ω Ω := by
        simp only [vecSqNorm, vecDot, Fin.sum_univ_three, hcross_par]; ring
      rw [this, hΩ, mul_one]
    have hlagr : vecSqNorm (crossR r₁ r₂) = vecDot r₁ r₁ * vecDot r₂ r₂ - (vecDot r₁ r₂) ^ 2 := by
      simp only [vecSqNorm, vecDot, crossR, Fin.sum_univ_three]; ring
    rw [← hcr_sq, hlagr, hr1_sq, hr2_sq, hr12_dot]; ring
  have hraw_sq : vecSqNorm Bp_t_raw = s ^ 2 * vecDot (k₁ - k₂) (k₁ - k₂) := by
    have h1 : ∀ i, Bp_t_raw i = -s * crossR Ω (k₁ - k₂) i := by
      intro i; dsimp only [Bp_t_raw]; rw [hvt2_k1]
      match i with
      | 0 => simp only [vt₁, vt₂, crossR, Pi.sub_apply]; ring
      | 1 => simp only [vt₁, vt₂, crossR, Pi.sub_apply]; ring
      | 2 => simp only [vt₁, vt₂, crossR, Pi.sub_apply]; ring
    have h2 : vecSqNorm Bp_t_raw = s ^ 2 * vecSqNorm (crossR Ω (k₁ - k₂)) := by
      simp only [vecSqNorm, Fin.sum_univ_three, h1]; ring
    have h3 : vecSqNorm (crossR Ω (k₁ - k₂)) =
        vecDot Ω Ω * vecDot (k₁ - k₂) (k₁ - k₂) - (vecDot Ω (k₁ - k₂)) ^ 2 := by
      simp only [vecSqNorm, vecDot, crossR, Fin.sum_univ_three]; ring
    have h4 : vecDot Ω (k₁ - k₂) = 0 := by
      have : vecDot Ω (k₁ - k₂) = vecDot Ω k₁ - vecDot Ω k₂ := by
        simp only [vecDot, Pi.sub_apply, Fin.sum_univ_three]; ring
      rw [this, hlat₁, hlat₂, sub_self]
    rw [h2, h3, hΩ, h4]; ring
  have hraw_dot : vecDot (k₁ + k₂) Bp_t_raw = -2 * s ^ 2 := by
    have h1 : ∀ i, Bp_t_raw i = -s * crossR Ω (k₁ - k₂) i := by
      intro i; dsimp only [Bp_t_raw]; rw [hvt2_k1]
      match i with
      | 0 => simp only [vt₁, vt₂, crossR, Pi.sub_apply]; ring
      | 1 => simp only [vt₁, vt₂, crossR, Pi.sub_apply]; ring
      | 2 => simp only [vt₁, vt₂, crossR, Pi.sub_apply]; ring
    have h2 : vecDot (k₁ + k₂) Bp_t_raw = -s * vecDot (k₁ + k₂) (crossR Ω (k₁ - k₂)) := by
      simp only [vecDot, Fin.sum_univ_three, h1]; ring
    have h3 : vecDot (k₁ + k₂) (crossR Ω (k₁ - k₂)) = 2 * s := by
      simp only [s, vt₁, vecDot, crossR, Pi.add_apply, Pi.sub_apply, Fin.sum_univ_three]; ring
    rw [h2, h3]; ring
  have hpump : vecSqNorm Bp_t * vecDot (k₁ + k₂) (k₁ + k₂) =
      64 * c₀ ^ 2 * Rsq ^ 3 * rsq * (1 - rsq) ^ 2 := by
    rw [vecSqNorm_lerayProjR_mul (k₁ + k₂) Bp_t_raw hp, hraw_sq, hraw_dot,
      hkm_sq, hkp_sq, hs_sq]
    ring
  exact ⟨htor_bm, hpol_bm, htor_pol, hpol_pol, ⟨hΩ_kp, hhor_norm⟩, hpump⟩

-- ============================================================================
-- Theorem 17: Zero-Backscatter Reflection Characterization (Referee-Fixed)
-- ============================================================================

/-- **Theorem 17 (`zero_backscatter_reflection_characterization`)**:
For any equal-shell, non-antipodal real unit divergence-free pair `(k₁, v₁), (k₂, v₂)`
(`|k₁|² = |k₂|² = κ² > 0`, `|v₁|² = |v₂|² = 1`, `k₁ · v₁ = k₂ · v₂ = 0`, `k₁ + k₂ ≠ 0`,
`k₁ - k₂ ≠ 0`), exact zero backscatter `lerayProjR (k₁ - k₂) Bm = 0` holds **if and only if**
orthogonal reflection across `(k₁ - k₂)⊥` maps `v₁ ↦ ±v₂`.
*(Note: the non-antipodal hypothesis `hp : vecDot (k₁ + k₂) (k₁ + k₂) ≠ 0` is essential —
at `k₁ = -k₂`, `Bm = 0` holds for ALL divergence-free `v₁, v₂` even when `refl v₁ ≠ ±v₂`.)* -/
theorem zero_backscatter_reflection_characterization
    (k₁ k₂ v₁ v₂ : Vec3) (κ : ℝ) (_hκ : 0 < κ)
    (hk₁ : vecDot k₁ k₁ = κ ^ 2) (hk₂ : vecDot k₂ k₂ = κ ^ 2)
    (hv₁ : vecDot v₁ v₁ = 1) (hv₂ : vecDot v₂ v₂ = 1)
    (hd₁ : vecDot k₁ v₁ = 0) (hd₂ : vecDot k₂ v₂ = 0)
    (hp : vecDot (k₁ + k₂) (k₁ + k₂) ≠ 0)
    (hm : vecDot (k₁ - k₂) (k₁ - k₂) ≠ 0) :
    let refl : Vec3 :=
      fun i => v₁ i - (2 * vecDot v₁ (k₁ - k₂) / vecDot (k₁ - k₂) (k₁ - k₂)) * (k₁ - k₂) i
    lerayProjR (k₁ - k₂) (fun i => vecDot v₁ k₂ * v₂ i - vecDot v₂ k₁ * v₁ i) = 0 ↔
      (refl = v₂ ∨ refl = -v₂) := by
  dsimp only
  let km : Vec3 := k₁ - k₂
  let Dm : ℝ := vecDot km km
  let a : ℝ := vecDot v₁ k₂
  let b : ℝ := vecDot v₂ k₁
  let refl : Vec3 := fun i => v₁ i - (2 * vecDot v₁ km / Dm) * km i
  let Bm : Vec3 := fun i => a * v₂ i - b * v₁ i
  have hDm_ne : Dm ≠ 0 := hm
  change lerayProjR km Bm = 0 ↔ (refl = v₂ ∨ refl = -v₂)
  have hv1_km : vecDot v₁ km = -a := by
    have : vecDot v₁ km = vecDot k₁ v₁ - vecDot v₁ k₂ := by
      simp only [km, vecDot, Pi.sub_apply, Fin.sum_univ_three]; ring
    rw [this, hd₁]; dsimp only [a]; ring
  have hk1_km : vecDot k₁ km = Dm / 2 := by
    have : 2 * vecDot k₁ km = Dm + (vecDot k₁ k₁ - vecDot k₂ k₂) := by
      simp only [km, Dm, vecDot, Pi.sub_apply, Fin.sum_univ_three]; ring
    rw [hk₁, hk₂, sub_self, add_zero] at this; linarith only [this]
  have hrefl_eq : ∀ i, refl i = v₁ i + (2 * a / Dm) * km i := by
    intro i; dsimp only [refl]; rw [hv1_km]; ring
  have hrefl_norm : vecDot refl refl = 1 := by
    have hexp : vecDot refl refl =
        vecDot v₁ v₁ + 2 * (2 * a / Dm) * vecDot v₁ km + (2 * a / Dm) ^ 2 * Dm := by
      simp only [vecDot, Dm, Fin.sum_univ_three, hrefl_eq]; ring
    rw [hexp, hv₁, hv1_km]
    field_simp [hDm_ne]; ring
  have hrefl_k1 : vecDot refl k₁ = a := by
    have hexp : vecDot refl k₁ = vecDot k₁ v₁ + (2 * a / Dm) * vecDot k₁ km := by
      simp only [vecDot, Fin.sum_univ_three, hrefl_eq]; ring
    rw [hexp, hd₁, hk1_km]
    field_simp [hDm_ne]; ring
  constructor
  · -- Forward direction: lerayProjR km Bm = 0 → refl = v₂ ∨ refl = -v₂
    intro hzero
    have hBm_lam : ∀ i, Bm i = (vecDot km Bm / Dm) * km i := by
      intro i
      have hi := congrFun hzero i
      dsimp only [lerayProjR, km, Dm, Bm] at hi
      exact sub_eq_zero.mp hi
    have hlam_eq : vecDot km Bm / Dm = 2 * a * b / Dm := by
      have hdot1 : vecDot k₁ Bm = a * b := by
        have : vecDot k₁ Bm = a * vecDot v₂ k₁ - b * vecDot k₁ v₁ := by
          simp only [Bm, vecDot, Fin.sum_univ_three]; ring
        rw [this, hd₁]; dsimp only [b]; ring
      have hdot2 : vecDot k₁ Bm = (vecDot km Bm / Dm) * (Dm / 2) := by
        have hstep : vecDot k₁ Bm = (vecDot km Bm / Dm) * vecDot k₁ km := by
          calc vecDot k₁ Bm = k₁ 0 * Bm 0 + k₁ 1 * Bm 1 + k₁ 2 * Bm 2 := by
                simp only [vecDot, Fin.sum_univ_three]
            _ = k₁ 0 * ((vecDot km Bm / Dm) * km 0) +
                k₁ 1 * ((vecDot km Bm / Dm) * km 1) +
                k₁ 2 * ((vecDot km Bm / Dm) * km 2) := by
                rw [hBm_lam 0, hBm_lam 1, hBm_lam 2]
            _ = (vecDot km Bm / Dm) * vecDot k₁ km := by
                simp only [vecDot, Fin.sum_univ_three]; ring
        rw [hstep, hk1_km]
      have hmul : (vecDot km Bm / Dm) * Dm = 2 * a * b := by linarith only [hdot1, hdot2]
      apply mul_right_cancel₀ hDm_ne
      rw [hmul, div_mul_cancel₀ _ hDm_ne]
    have hlin : ∀ i, a * v₂ i = b * refl i := by
      intro i
      have h1 := hBm_lam i
      rw [hlam_eq] at h1
      have h2 := hrefl_eq i
      dsimp only [Bm] at h1
      calc a * v₂ i = b * v₁ i + (2 * a * b / Dm) * km i := by linarith only [h1]
        _ = b * (v₁ i + (2 * a / Dm) * km i) := by ring
        _ = b * refl i := by rw [← h2]
    by_cases ha : a = 0
    · by_cases hb : b = 0
      · have he_pos : 0 < vecSqNorm (crossR k₁ k₂) := by
          have h1 : 4 * vecSqNorm (crossR k₁ k₂) =
              vecDot (k₁ - k₂) (k₁ - k₂) * vecDot (k₁ + k₂) (k₁ + k₂) := by
            have hd1 : vecDot (k₁ - k₂) (k₁ - k₂) = 2 * κ ^ 2 - 2 * vecDot k₁ k₂ := by
              have : vecDot (k₁ - k₂) (k₁ - k₂) = vecDot k₁ k₁ + vecDot k₂ k₂ - 2 * vecDot k₁ k₂ := by
                simp only [vecDot, Pi.sub_apply, Fin.sum_univ_three]; ring
              linarith only [this, hk₁, hk₂]
            have hd2 : vecDot (k₁ + k₂) (k₁ + k₂) = 2 * κ ^ 2 + 2 * vecDot k₁ k₂ := by
              have : vecDot (k₁ + k₂) (k₁ + k₂) = vecDot k₁ k₁ + vecDot k₂ k₂ + 2 * vecDot k₁ k₂ := by
                simp only [vecDot, Pi.add_apply, Fin.sum_univ_three]; ring
              linarith only [this, hk₁, hk₂]
            have hlagr : vecSqNorm (crossR k₁ k₂) = vecDot k₁ k₁ * vecDot k₂ k₂ - (vecDot k₁ k₂) ^ 2 := by
              simp only [vecSqNorm, vecDot, crossR, Fin.sum_univ_three]; ring
            rw [hd1, hd2, hlagr, hk₁, hk₂]; ring
          have hdp_pos : 0 < vecDot (k₁ + k₂) (k₁ + k₂) :=
            lt_of_le_of_ne (vecDot_self_nonneg (k₁ + k₂)) (Ne.symm hp)
          have hdm_pos : 0 < vecDot (k₁ - k₂) (k₁ - k₂) :=
            lt_of_le_of_ne (vecDot_self_nonneg (k₁ - k₂)) (Ne.symm hm)
          nlinarith
        have hv1_k2 : vecDot k₂ v₁ = 0 := by
          have : vecDot k₂ v₁ = a := by simp only [a, vecDot, Fin.sum_univ_three]; ring
          rw [this, ha]
        have hv2_k1 : vecDot k₁ v₂ = 0 := by
          have : vecDot k₁ v₂ = b := by simp only [b, vecDot, Fin.sum_univ_three]; ring
          rw [this, hb]
        let e : Vec3 := crossR k₁ k₂
        let c1 : ℝ := vecDot e v₁
        let c2 : ℝ := vecDot e v₂
        have hp1 := real_perp_two_proportional k₁ k₂ v₁ hd₁ hv1_k2
        have hp2 := real_perp_two_proportional k₁ k₂ v₂ hv2_k1 hd₂
        have hc1_sq : c1 ^ 2 = vecSqNorm e := by
          have hsq : (vecSqNorm e) ^ 2 * vecDot v₁ v₁ = c1 ^ 2 * vecSqNorm e := by
            have hsum : (vecSqNorm e * v₁ 0) * (vecSqNorm e * v₁ 0) +
                (vecSqNorm e * v₁ 1) * (vecSqNorm e * v₁ 1) +
                (vecSqNorm e * v₁ 2) * (vecSqNorm e * v₁ 2) =
                (vecSqNorm e) ^ 2 * vecDot v₁ v₁ := by
              simp only [vecDot, Fin.sum_univ_three]; ring
            have hsub : (vecSqNorm e * v₁ 0) * (vecSqNorm e * v₁ 0) +
                (vecSqNorm e * v₁ 1) * (vecSqNorm e * v₁ 1) +
                (vecSqNorm e * v₁ 2) * (vecSqNorm e * v₁ 2) =
                c1 ^ 2 * vecSqNorm e := by
              rw [hp1 0, hp1 1, hp1 2]; simp only [vecSqNorm, c1, e, Fin.sum_univ_three]; ring
            linarith only [hsum, hsub]
          rw [hv₁, mul_one] at hsq
          exact mul_right_cancel₀ (ne_of_gt he_pos) (by linarith only [hsq])
        have hc2_sq : c2 ^ 2 = vecSqNorm e := by
          have hsq : (vecSqNorm e) ^ 2 * vecDot v₂ v₂ = c2 ^ 2 * vecSqNorm e := by
            have hsum : (vecSqNorm e * v₂ 0) * (vecSqNorm e * v₂ 0) +
                (vecSqNorm e * v₂ 1) * (vecSqNorm e * v₂ 1) +
                (vecSqNorm e * v₂ 2) * (vecSqNorm e * v₂ 2) =
                (vecSqNorm e) ^ 2 * vecDot v₂ v₂ := by
              simp only [vecDot, Fin.sum_univ_three]; ring
            have hsub : (vecSqNorm e * v₂ 0) * (vecSqNorm e * v₂ 0) +
                (vecSqNorm e * v₂ 1) * (vecSqNorm e * v₂ 1) +
                (vecSqNorm e * v₂ 2) * (vecSqNorm e * v₂ 2) =
                c2 ^ 2 * vecSqNorm e := by
              rw [hp2 0, hp2 1, hp2 2]; simp only [vecSqNorm, c2, e, Fin.sum_univ_three]; ring
            linarith only [hsum, hsub]
          rw [hv₂, mul_one] at hsq
          exact mul_right_cancel₀ (ne_of_gt he_pos) (by linarith only [hsq])
        have hrefl_v1 : refl = v₁ := by
          funext i; rw [hrefl_eq i, ha]; ring
        rw [hrefl_v1]
        have hpm : c1 = c2 ∨ c1 = -c2 := sq_eq_sq_iff_eq_or_eq_neg.mp (by linarith only [hc1_sq, hc2_sq])
        rcases hpm with hpos | hneg
        · left; funext i
          apply mul_left_cancel₀ (ne_of_gt he_pos)
          rw [hp1 i, hp2 i]; dsimp only [c1, c2, e] at hpos ⊢; rw [hpos]
        · right; funext i
          apply mul_left_cancel₀ (ne_of_gt he_pos)
          simp only [Pi.neg_apply, mul_neg]
          rw [hp1 i, hp2 i]; dsimp only [c1, c2, e] at hneg ⊢; rw [hneg]; ring
      · exfalso
        have h0 : b ^ 2 * vecDot refl refl = 0 := by
          have : b ^ 2 * vecDot refl refl =
              (b * refl 0) ^ 2 + (b * refl 1) ^ 2 + (b * refl 2) ^ 2 := by
            simp only [vecDot, Fin.sum_univ_three]; ring
          rw [this, ← hlin 0, ← hlin 1, ← hlin 2, ha]; ring
        rw [hrefl_norm, mul_one] at h0
        exact hb (eq_zero_of_pow_eq_zero h0)
    · have hab_sq : a ^ 2 = b ^ 2 := by
        have h1 : a ^ 2 * vecDot v₂ v₂ = b ^ 2 * vecDot refl refl := by
          have hl : a ^ 2 * vecDot v₂ v₂ = (a * v₂ 0) ^ 2 + (a * v₂ 1) ^ 2 + (a * v₂ 2) ^ 2 := by
            simp only [vecDot, Fin.sum_univ_three]; ring
          have hr : b ^ 2 * vecDot refl refl =
              (b * refl 0) ^ 2 + (b * refl 1) ^ 2 + (b * refl 2) ^ 2 := by
            simp only [vecDot, Fin.sum_univ_three]; ring
          rw [hl, hr, hlin 0, hlin 1, hlin 2]
        rw [hv₂, hrefl_norm, mul_one, mul_one] at h1
        exact h1
      rcases sq_eq_sq_iff_eq_or_eq_neg.mp hab_sq with hab | hab
      · left; funext i
        apply mul_left_cancel₀ ha
        rw [hlin i, hab]
      · right; funext i
        apply mul_left_cancel₀ ha
        simp only [Pi.neg_apply]
        calc a * refl i = -b * refl i := by rw [hab]
          _ = -(b * refl i) := by ring
          _ = -(a * v₂ i) := by rw [← hlin i]
          _ = a * -v₂ i := by ring
  · -- Reverse direction: refl = v₂ ∨ refl = -v₂ → lerayProjR km Bm = 0
    rintro (hpos | hneg)
    · have hb_eq : b = a := by
        dsimp only [b]; rw [← hpos]; exact hrefl_k1
      have hBm_eq : Bm = fun i => (2 * a ^ 2 / Dm) * km i := by
        funext i; dsimp only [Bm]
        rw [hb_eq, ← hpos, hrefl_eq i]; ring
      rw [hBm_eq]
      exact lerayProjR_smul_self km (2 * a ^ 2 / Dm) hDm_ne
    · have hv2_eq : ∀ i, v₂ i = -refl i := by
        intro i; have hi := congrFun hneg i; simp only [Pi.neg_apply] at hi; linarith only [hi]
      have hb_eq : b = -a := by
        have : b = -vecDot refl k₁ := by simp only [b, vecDot, Fin.sum_univ_three, hv2_eq]; ring
        rw [this, hrefl_k1]
      have hBm_eq : Bm = fun i => (-(2 * a ^ 2 / Dm)) * km i := by
        funext i; dsimp only [Bm]
        rw [hb_eq, hv2_eq i, hrefl_eq i]; ring
      rw [hBm_eq]
      exact lerayProjR_smul_self km (-(2 * a ^ 2 / Dm)) hDm_ne

-- ============================================================================
-- Theorem 18: Dual-Circle Mirror 4-Wave Stage-2 50/50 Lock (Referee-Fixed)
-- ============================================================================

/-- **Theorem 18 (`dual_circle_mirror_four_wave_stage2_half_lock`)**:
On the exact valid angle domain `0 < c² - s² ∧ c² - s² < 2 c s` (`θ ∈ (45°, 90°)` with
`c² + s² = 1, c > 0, s > 0`), the non-cocircular projective 4-wave dual-circle mirror family
`k₁ = (c, -s, 0)`, `k₂ = (c, s, 0)`, `k₃ = (c² - s²) k₁ - 2 c s e₃`, `k₄ = -(c² - s²) k₁ - 2 c s e₃`
with equal-norm (`2 s²`) divergence-free polarizations
`v₁ = Ω₊ × k₁`, `v₂ = Ω₊ × k₂`, `v₃ = P_{k₃}(Ω₋)`, `v₄ = Ω₊ × k₄`
(`Ω₊ = (1, 0, s)`, `Ω₋ = (1, 0, -s)`):
1. Is strictly equal-shell (`|k_j|² = 1`), strictly divergence-free (`k_j · v_j = 0`), equal-norm
   (`|v_j|² = 2 s²`), and strictly non-coplanar / non-cocircular!
2. Satisfies exact ordering of all 6 pairwise channels (`|k_i + k_j|² > |k_i - k_j|²` for
   `(1,2), (1,3), (2,3), (3,4)` and `|k_i - k_j|² > |k_i + k_j|²` for `(1,4), (2,4)`) AND
   **exact zero lower-channel backscatter across ALL 6 pairs simultaneously**!
3. Yet its Stage-1 forward outputs `K_A = k₁ + k₂`, `K_B = k₃ + k₄` satisfy `K_A · K_B = 0`,
   `|K_A + K_B|² = |K_A - K_B|²`, and an **exact 50/50 Stage-2 energy lock**:
   `|P_{K_A + K_B}(B₊⁽²⁾)|² = |P_{K_A - K_B}(B₋⁽²⁾)|² > 0`! -/
theorem dual_circle_mirror_four_wave_stage2_half_lock
    (c s : ℝ) (hcs : c ^ 2 + s ^ 2 = 1) (hc : 0 < c) (hs : 0 < s)
    (hpos : 0 < c ^ 2 - s ^ 2) (hlt : c ^ 2 - s ^ 2 < 2 * c * s) :
    let k₁ : Vec3 := ![c, -s, 0]
    let k₂ : Vec3 := ![c, s, 0]
    let k₃ : Vec3 := ![(c ^ 2 - s ^ 2) * c, -(c ^ 2 - s ^ 2) * s, -(2 * c * s)]
    let k₄ : Vec3 := ![-(c ^ 2 - s ^ 2) * c, (c ^ 2 - s ^ 2) * s, -(2 * c * s)]
    let Ωp : Vec3 := ![1, 0, s]
    let Ωm : Vec3 := ![1, 0, -s]
    let v₁ : Vec3 := crossR Ωp k₁
    let v₂ : Vec3 := crossR Ωp k₂
    let v₃ : Vec3 := lerayProjR k₃ Ωm
    let v₄ : Vec3 := crossR Ωp k₄
    let Bp (ka kb va vb : Vec3) : Vec3 := fun i => vecDot va kb * vb i + vecDot vb ka * va i
    let Bm (ka kb va vb : Vec3) : Vec3 := fun i => vecDot va kb * vb i - vecDot vb ka * va i
    let KA : Vec3 := k₁ + k₂
    let KB : Vec3 := k₃ + k₄
    let WA : Vec3 := lerayProjR KA (Bp k₁ k₂ v₁ v₂)
    let WB : Vec3 := lerayProjR KB (Bp k₃ k₄ v₃ v₄)
    ((vecDot k₁ k₁ = 1 ∧ vecDot k₂ k₂ = 1 ∧ vecDot k₃ k₃ = 1 ∧ vecDot k₄ k₄ = 1) ∧
     (vecDot k₁ v₁ = 0 ∧ vecDot k₂ v₂ = 0 ∧ vecDot k₃ v₃ = 0 ∧ vecDot k₄ v₄ = 0) ∧
     (vecDot v₁ v₁ = 2 * s ^ 2 ∧ vecDot v₂ v₂ = 2 * s ^ 2 ∧
      vecDot v₃ v₃ = 2 * s ^ 2 ∧ vecDot v₄ v₄ = 2 * s ^ 2) ∧
     (vecDot (crossR (k₁ - k₄) (k₂ - k₄)) (k₃ - k₄) ≠ 0)) ∧
    ((vecDot (k₁ - k₂) (k₁ - k₂) < vecDot (k₁ + k₂) (k₁ + k₂) ∧
      vecDot (k₁ - k₃) (k₁ - k₃) < vecDot (k₁ + k₃) (k₁ + k₃) ∧
      vecDot (k₂ - k₃) (k₂ - k₃) < vecDot (k₂ + k₃) (k₂ + k₃) ∧
      vecDot (k₃ - k₄) (k₃ - k₄) < vecDot (k₃ + k₄) (k₃ + k₄) ∧
      vecDot (k₁ + k₄) (k₁ + k₄) < vecDot (k₁ - k₄) (k₁ - k₄) ∧
      vecDot (k₂ + k₄) (k₂ + k₄) < vecDot (k₂ - k₄) (k₂ - k₄)) ∧
     (lerayProjR (k₁ - k₂) (Bm k₁ k₂ v₁ v₂) = 0 ∧
      lerayProjR (k₁ - k₃) (Bm k₁ k₃ v₁ v₃) = 0 ∧
      lerayProjR (k₂ - k₃) (Bm k₂ k₃ v₂ v₃) = 0 ∧
      lerayProjR (k₃ - k₄) (Bm k₃ k₄ v₃ v₄) = 0 ∧
      lerayProjR (k₁ + k₄) (Bp k₁ k₄ v₁ v₄) = 0 ∧
      lerayProjR (k₂ + k₄) (Bp k₂ k₄ v₂ v₄) = 0)) ∧
    (vecDot KA KB = 0 ∧
     vecDot (KA + KB) (KA + KB) = vecDot (KA - KB) (KA - KB) ∧
     vecSqNorm (lerayProjR (KA + KB) (Bp KA KB WA WB)) =
       vecSqNorm (lerayProjR (KA - KB) (Bm KA KB WA WB)) ∧
     0 < vecSqNorm (lerayProjR (KA + KB) (Bp KA KB WA WB))) := by
  dsimp only
  let k₁ : Vec3 := ![c, -s, 0]
  let k₂ : Vec3 := ![c, s, 0]
  let k₃ : Vec3 := ![(c ^ 2 - s ^ 2) * c, -(c ^ 2 - s ^ 2) * s, -(2 * c * s)]
  let k₄ : Vec3 := ![-(c ^ 2 - s ^ 2) * c, (c ^ 2 - s ^ 2) * s, -(2 * c * s)]
  let Ωp : Vec3 := ![1, 0, s]
  let Ωm : Vec3 := ![1, 0, -s]
  let v₁ : Vec3 := crossR Ωp k₁
  let v₂ : Vec3 := crossR Ωp k₂
  let v₃ : Vec3 := lerayProjR k₃ Ωm
  let v₄ : Vec3 := crossR Ωp k₄
  let Bp (ka kb va vb : Vec3) : Vec3 := fun i => vecDot va kb * vb i + vecDot vb ka * va i
  let Bm (ka kb va vb : Vec3) : Vec3 := fun i => vecDot va kb * vb i - vecDot vb ka * va i
  let KA : Vec3 := k₁ + k₂
  let KB : Vec3 := k₃ + k₄
  let WA : Vec3 := lerayProjR KA (Bp k₁ k₂ v₁ v₂)
  let WB : Vec3 := lerayProjR KB (Bp k₃ k₄ v₃ v₄)
  have hc2 : c ^ 2 = 1 - s ^ 2 := by linarith only [hcs]
  have hc3 : c ^ 3 = c * (1 - s ^ 2) := by
    calc c ^ 3 = c * c ^ 2 := by ring
      _ = c * (1 - s ^ 2) := by rw [hc2]
  have hk1_sq : vecDot k₁ k₁ = 1 := by
    simp only [k₁, vecDot, Fin.sum_univ_three, v3_0, v3_1, v3_2]; nlinarith only [hcs]
  have hk2_sq : vecDot k₂ k₂ = 1 := by
    simp only [k₂, vecDot, Fin.sum_univ_three, v3_0, v3_1, v3_2]; nlinarith only [hcs]
  have hk3_sq : vecDot k₃ k₃ = 1 := by
    have h1 : vecDot k₃ k₃ = (c ^ 2 - s ^ 2) ^ 2 * (c ^ 2 + s ^ 2) + 4 * c ^ 2 * s ^ 2 := by
      simp only [k₃, vecDot, Fin.sum_univ_three, v3_0, v3_1, v3_2]; ring
    rw [h1, hcs, mul_one]; nlinarith only [hcs]
  have hk4_sq : vecDot k₄ k₄ = 1 := by
    have h1 : vecDot k₄ k₄ = (c ^ 2 - s ^ 2) ^ 2 * (c ^ 2 + s ^ 2) + 4 * c ^ 2 * s ^ 2 := by
      simp only [k₄, vecDot, Fin.sum_univ_three, v3_0, v3_1, v3_2]; ring
    rw [h1, hcs, mul_one]; nlinarith only [hcs]
  -- Explicit polynomial formulas for v₁, v₂, v₃, v₄
  have hv1_eq : v₁ = ![s ^ 2, c * s, -s] := by
    funext i
    match i with
    | 0 => simp only [v₁, Ωp, k₁, crossR, v3_0, v3_1, v3_2]; ring
    | 1 => simp only [v₁, Ωp, k₁, crossR, v3_0, v3_1, v3_2]; ring
    | 2 => simp only [v₁, Ωp, k₁, crossR, v3_0, v3_1, v3_2]; ring
  have hv2_eq : v₂ = ![-s ^ 2, c * s, s] := by
    funext i
    match i with
    | 0 => simp only [v₂, Ωp, k₂, crossR, v3_0, v3_1, v3_2]; ring
    | 1 => simp only [v₂, Ωp, k₂, crossR, v3_0, v3_1, v3_2]; ring
    | 2 => simp only [v₂, Ωp, k₂, crossR, v3_0, v3_1, v3_2]; ring
  have hdot3 : vecDot k₃ Ωm = c := by
    have h1 : vecDot k₃ Ωm = c * (c ^ 2 + s ^ 2) := by
      simp only [k₃, Ωm, vecDot, Fin.sum_univ_three, v3_0, v3_1, v3_2]; ring
    rw [h1, hcs, mul_one]
  have hv3_eq : v₃ = ![1 - c ^ 2 * (c ^ 2 - s ^ 2), c * s * (c ^ 2 - s ^ 2), -s + 2 * c ^ 2 * s] := by
    funext i; dsimp only [v₃, lerayProjR]; rw [hdot3, hk3_sq, div_one]
    match i with
    | 0 => simp only [k₃, Ωm, v3_0]; ring
    | 1 => simp only [k₃, Ωm, v3_1]; ring
    | 2 => simp only [k₃, Ωm, v3_2]; ring
  have hv4_eq : v₄ = ![-(c ^ 2 - s ^ 2) * s ^ 2, c * s * (2 - (c ^ 2 - s ^ 2)), (c ^ 2 - s ^ 2) * s] := by
    funext i
    match i with
    | 0 => simp only [v₄, Ωp, k₄, crossR, v3_0, v3_1, v3_2]; ring
    | 1 => simp only [v₄, Ωp, k₄, crossR, v3_0, v3_1, v3_2]; ring
    | 2 => simp only [v₄, Ωp, k₄, crossR, v3_0, v3_1, v3_2]; ring
  -- Part 1: divergence-free, equal-norm 2s², and non-coplanar
  have hdiv1 : vecDot k₁ v₁ = 0 := by
    rw [hv1_eq]; simp only [k₁, vecDot, Fin.sum_univ_three, v3_0, v3_1, v3_2]; ring
  have hdiv2 : vecDot k₂ v₂ = 0 := by
    rw [hv2_eq]; simp only [k₂, vecDot, Fin.sum_univ_three, v3_0, v3_1, v3_2]; ring
  have hdiv3 : vecDot k₃ v₃ = 0 := by
    have h1 : vecDot k₃ v₃ = vecDot k₃ Ωm - (vecDot k₃ Ωm / vecDot k₃ k₃) * vecDot k₃ k₃ := by
      simp only [v₃, lerayProjR, vecDot, Fin.sum_univ_three]; ring
    rw [h1, hk3_sq, div_one, mul_one, sub_self]
  have hdiv4 : vecDot k₄ v₄ = 0 := by
    rw [hv4_eq]; simp only [k₄, vecDot, Fin.sum_univ_three, v3_0, v3_1, v3_2]; ring
  have hnv1 : vecDot v₁ v₁ = 2 * s ^ 2 := by
    rw [hv1_eq]; simp only [vecDot, Fin.sum_univ_three, v3_0, v3_1, v3_2]; nlinarith only [hcs]
  have hnv2 : vecDot v₂ v₂ = 2 * s ^ 2 := by
    rw [hv2_eq]; simp only [vecDot, Fin.sum_univ_three, v3_0, v3_1, v3_2]; nlinarith only [hcs]
  have hnv3 : vecDot v₃ v₃ = 2 * s ^ 2 := by
    have hpyth := vecSqNorm_lerayProjR_mul k₃ Ωm (by rw [hk3_sq]; norm_num)
    have hsq_eq : vecDot v₃ v₃ = vecSqNorm v₃ := by
      simp only [vecDot, vecSqNorm, Fin.sum_univ_three, pow_two]
    have hΩm_sq : vecSqNorm Ωm = 1 + s ^ 2 := by
      simp only [Ωm, vecSqNorm, Fin.sum_univ_three, v3_0, v3_1, v3_2]; ring
    rw [hk3_sq, mul_one, mul_one, hΩm_sq, hdot3] at hpyth
    rw [hsq_eq]; dsimp only [v₃]; linarith only [hpyth, hcs]
  have hnv4 : vecDot v₄ v₄ = 2 * s ^ 2 := by
    have hlagr : vecDot v₄ v₄ = vecDot Ωp Ωp * vecDot k₄ k₄ - (vecDot Ωp k₄) ^ 2 := by
      simp only [v₄, vecDot, crossR, Fin.sum_univ_three]; ring
    have hΩp_sq : vecDot Ωp Ωp = 1 + s ^ 2 := by
      simp only [Ωp, vecDot, Fin.sum_univ_three, v3_0, v3_1, v3_2]; ring
    have hdot4 : vecDot Ωp k₄ = -c := by
      have h1 : vecDot Ωp k₄ = -c * (c ^ 2 + s ^ 2) := by
        simp only [Ωp, k₄, vecDot, Fin.sum_univ_three, v3_0, v3_1, v3_2]; ring
      rw [h1, hcs, mul_one]
    rw [hlagr, hΩp_sq, hk4_sq, hdot4]; linarith only [hcs]
  have hnoncop : vecDot (crossR (k₁ - k₄) (k₂ - k₄)) (k₃ - k₄) ≠ 0 := by
    have hdet :
        vecDot (crossR (k₁ - k₄) (k₂ - k₄)) (k₃ - k₄) =
          -8 * c ^ 2 * s ^ 2 * (c ^ 2 - s ^ 2) := by
      simp only [k₁, k₂, k₃, k₄, vecDot, crossR, Pi.sub_apply, Fin.sum_univ_three,
        v3_0, v3_1, v3_2]; ring
    rw [hdet]
    have hneg : -8 * c ^ 2 * s ^ 2 * (c ^ 2 - s ^ 2) < 0 := by
      have h1 : 0 < 8 * c ^ 2 * s ^ 2 * (c ^ 2 - s ^ 2) := by positivity
      linarith only [h1]
    exact ne_of_lt hneg
  -- Part 2a: Strict channel ordering on all 6 pairs
  have hord12 : vecDot (k₁ - k₂) (k₁ - k₂) < vecDot (k₁ + k₂) (k₁ + k₂) := by
    have h1 : vecDot (k₁ + k₂) (k₁ + k₂) - vecDot (k₁ - k₂) (k₁ - k₂) = 4 * (c ^ 2 - s ^ 2) := by
      simp only [k₁, k₂, vecDot, Pi.add_apply, Pi.sub_apply, Fin.sum_univ_three,
        v3_0, v3_1, v3_2]; ring
    linarith only [h1, hpos]
  have hord13 : vecDot (k₁ - k₃) (k₁ - k₃) < vecDot (k₁ + k₃) (k₁ + k₃) := by
    have h1 : vecDot (k₁ + k₃) (k₁ + k₃) - vecDot (k₁ - k₃) (k₁ - k₃) =
        4 * (c ^ 2 - s ^ 2) * (c ^ 2 + s ^ 2) := by
      simp only [k₁, k₃, vecDot, Pi.add_apply, Pi.sub_apply, Fin.sum_univ_three,
        v3_0, v3_1, v3_2]; ring
    rw [hcs, mul_one] at h1; linarith only [h1, hpos]
  have hord23 : vecDot (k₂ - k₃) (k₂ - k₃) < vecDot (k₂ + k₃) (k₂ + k₃) := by
    have h1 : vecDot (k₂ + k₃) (k₂ + k₃) - vecDot (k₂ - k₃) (k₂ - k₃) = 4 * (c ^ 2 - s ^ 2) ^ 2 := by
      simp only [k₂, k₃, vecDot, Pi.add_apply, Pi.sub_apply, Fin.sum_univ_three,
        v3_0, v3_1, v3_2]; ring
    have : 0 < (c ^ 2 - s ^ 2) ^ 2 := sq_pos_of_pos hpos
    linarith only [h1, this]
  have hord34 : vecDot (k₃ - k₄) (k₃ - k₄) < vecDot (k₃ + k₄) (k₃ + k₄) := by
    have h1 : vecDot (k₃ + k₄) (k₃ + k₄) - vecDot (k₃ - k₄) (k₃ - k₄) =
        4 * ((2 * c * s) ^ 2 - (c ^ 2 - s ^ 2) ^ 2 * (c ^ 2 + s ^ 2)) := by
      simp only [k₃, k₄, vecDot, Pi.add_apply, Pi.sub_apply, Fin.sum_univ_three,
        v3_0, v3_1, v3_2]; ring
    rw [hcs, mul_one] at h1
    have h2 : 0 < (2 * c * s - (c ^ 2 - s ^ 2)) * (2 * c * s + (c ^ 2 - s ^ 2)) :=
      mul_pos (by linarith only [hlt]) (by linarith only [hpos, hlt])
    nlinarith only [h1, h2]
  have hord14 : vecDot (k₁ + k₄) (k₁ + k₄) < vecDot (k₁ - k₄) (k₁ - k₄) := by
    have h1 : vecDot (k₁ - k₄) (k₁ - k₄) - vecDot (k₁ + k₄) (k₁ + k₄) =
        4 * (c ^ 2 - s ^ 2) * (c ^ 2 + s ^ 2) := by
      simp only [k₁, k₄, vecDot, Pi.add_apply, Pi.sub_apply, Fin.sum_univ_three,
        v3_0, v3_1, v3_2]; ring
    rw [hcs, mul_one] at h1; linarith only [h1, hpos]
  have hord24 : vecDot (k₂ + k₄) (k₂ + k₄) < vecDot (k₂ - k₄) (k₂ - k₄) := by
    have h1 : vecDot (k₂ - k₄) (k₂ - k₄) - vecDot (k₂ + k₄) (k₂ + k₄) = 4 * (c ^ 2 - s ^ 2) ^ 2 := by
      simp only [k₂, k₄, vecDot, Pi.add_apply, Pi.sub_apply, Fin.sum_univ_three,
        v3_0, v3_1, v3_2]; ring
    have : 0 < (c ^ 2 - s ^ 2) ^ 2 := sq_pos_of_pos hpos
    linarith only [h1, this]
  -- Nonzero channel denominators for all 6 lower channels
  have hdm12 : vecDot (k₁ - k₂) (k₁ - k₂) ≠ 0 := by
    have : vecDot (k₁ - k₂) (k₁ - k₂) = 4 * s ^ 2 := by
      simp only [k₁, k₂, vecDot, Pi.sub_apply, Fin.sum_univ_three, v3_0, v3_1, v3_2]; ring
    rw [this]; positivity
  have hdm13 : vecDot (k₁ - k₃) (k₁ - k₃) ≠ 0 := by
    have : vecDot (k₁ - k₃) (k₁ - k₃) = 4 * s ^ 2 := by
      have h1 : vecDot (k₁ - k₃) (k₁ - k₃) = 2 - 2 * (c ^ 2 - s ^ 2) := by
        have h2 : vecDot (k₁ - k₃) (k₁ - k₃) = vecDot k₁ k₁ + vecDot k₃ k₃ - 2 * vecDot k₁ k₃ := by
          simp only [vecDot, Pi.sub_apply, Fin.sum_univ_three]; ring
        have h3 : vecDot k₁ k₃ = (c ^ 2 - s ^ 2) * (c ^ 2 + s ^ 2) := by
          simp only [k₁, k₃, vecDot, Fin.sum_univ_three, v3_0, v3_1, v3_2]; ring
        rw [h2, hk1_sq, hk3_sq, h3, hcs, mul_one]; ring
      linarith only [h1, hcs]
    rw [this]; positivity
  have hdm23 : vecDot (k₂ - k₃) (k₂ - k₃) ≠ 0 := by
    have h1 : vecDot (k₂ - k₃) (k₂ - k₃) = 8 * c ^ 2 * s ^ 2 := by
      have h2 : vecDot (k₂ - k₃) (k₂ - k₃) = vecDot k₂ k₂ + vecDot k₃ k₃ - 2 * vecDot k₂ k₃ := by
        simp only [vecDot, Pi.sub_apply, Fin.sum_univ_three]; ring
      have h3 : vecDot k₂ k₃ = (c ^ 2 - s ^ 2) ^ 2 := by
        simp only [k₂, k₃, vecDot, Fin.sum_univ_three, v3_0, v3_1, v3_2]; ring
      rw [h2, hk2_sq, hk3_sq, h3]; nlinarith only [hcs]
    rw [h1]; positivity
  have hdm34 : vecDot (k₃ - k₄) (k₃ - k₄) ≠ 0 := by
    have h1 : vecDot (k₃ - k₄) (k₃ - k₄) = 4 * (c ^ 2 - s ^ 2) ^ 2 := by
      have h2 : vecDot (k₃ - k₄) (k₃ - k₄) = 4 * (c ^ 2 - s ^ 2) ^ 2 * (c ^ 2 + s ^ 2) := by
        simp only [k₃, k₄, vecDot, Pi.sub_apply, Fin.sum_univ_three, v3_0, v3_1, v3_2]; ring
      rw [h2, hcs, mul_one]
    rw [h1]; positivity
  have hdp14 : vecDot (k₁ + k₄) (k₁ + k₄) ≠ 0 := by
    have h1 : vecDot (k₁ + k₄) (k₁ + k₄) = 4 * s ^ 2 := by
      have h2 : vecDot (k₁ + k₄) (k₁ + k₄) = vecDot k₁ k₁ + vecDot k₄ k₄ + 2 * vecDot k₁ k₄ := by
        simp only [vecDot, Pi.add_apply, Fin.sum_univ_three]; ring
      have h3 : vecDot k₁ k₄ = -(c ^ 2 - s ^ 2) * (c ^ 2 + s ^ 2) := by
        simp only [k₁, k₄, vecDot, Fin.sum_univ_three, v3_0, v3_1, v3_2]; ring
      rw [h2, hk1_sq, hk4_sq, h3, hcs, mul_one]; linarith only [hcs]
    rw [h1]; positivity
  have hdp24 : vecDot (k₂ + k₄) (k₂ + k₄) ≠ 0 := by
    have h1 : vecDot (k₂ + k₄) (k₂ + k₄) = 8 * c ^ 2 * s ^ 2 := by
      have h2 : vecDot (k₂ + k₄) (k₂ + k₄) = vecDot k₂ k₂ + vecDot k₄ k₄ + 2 * vecDot k₂ k₄ := by
        simp only [vecDot, Pi.add_apply, Fin.sum_univ_three]; ring
      have h3 : vecDot k₂ k₄ = -(c ^ 2 - s ^ 2) ^ 2 := by
        simp only [k₂, k₄, vecDot, Fin.sum_univ_three, v3_0, v3_1, v3_2]; ring
      rw [h2, hk2_sq, hk4_sq, h3]; nlinarith only [hcs]
    rw [h1]; positivity
  -- Part 2b: All 6 lower channels vanish identically via crossR = 0!
  have hzero12 : lerayProjR (k₁ - k₂) (Bm k₁ k₂ v₁ v₂) = 0 := by
    apply lerayProjR_eq_zero_of_crossR_eq_zero _ _ hdm12
    rw [hv1_eq, hv2_eq]; funext i; simp only [Pi.zero_apply]
    match i with
    | 0 => simp only [Bm, k₁, k₂, crossR, vecDot, Pi.sub_apply, Fin.sum_univ_three, v3_0, v3_1, v3_2]; ring
    | 1 => simp only [Bm, k₁, k₂, crossR, vecDot, Pi.sub_apply, Fin.sum_univ_three, v3_0, v3_1, v3_2]; ring
    | 2 => simp only [Bm, k₁, k₂, crossR, vecDot, Pi.sub_apply, Fin.sum_univ_three, v3_0, v3_1, v3_2]; ring
  have hzero13 : lerayProjR (k₁ - k₃) (Bm k₁ k₃ v₁ v₃) = 0 := by
    apply lerayProjR_eq_zero_of_crossR_eq_zero _ _ hdm13
    rw [hv1_eq, hv3_eq]; funext i; simp only [Pi.zero_apply]
    match i with
    | 0 => simp only [Bm, k₁, k₃, crossR, vecDot, Pi.sub_apply, Fin.sum_univ_three, v3_0, v3_1, v3_2]; rw [hc2]; ring_nf; rw [hc3]; ring
    | 1 => simp only [Bm, k₁, k₃, crossR, vecDot, Pi.sub_apply, Fin.sum_univ_three, v3_0, v3_1, v3_2]; rw [hc2]; ring
    | 2 => simp only [Bm, k₁, k₃, crossR, vecDot, Pi.sub_apply, Fin.sum_univ_three, v3_0, v3_1, v3_2]; rw [hc2]; ring_nf; rw [hc3]; ring
  have hzero23 : lerayProjR (k₂ - k₃) (Bm k₂ k₃ v₂ v₃) = 0 := by
    apply lerayProjR_eq_zero_of_crossR_eq_zero _ _ hdm23
    rw [hv2_eq, hv3_eq]; funext i; simp only [Pi.zero_apply]
    match i with
    | 0 => simp only [Bm, k₂, k₃, crossR, vecDot, Pi.sub_apply, Fin.sum_univ_three, v3_0, v3_1, v3_2]; rw [hc2]; ring_nf; rw [hc3]; ring
    | 1 => simp only [Bm, k₂, k₃, crossR, vecDot, Pi.sub_apply, Fin.sum_univ_three, v3_0, v3_1, v3_2]; rw [hc2]; ring
    | 2 => simp only [Bm, k₂, k₃, crossR, vecDot, Pi.sub_apply, Fin.sum_univ_three, v3_0, v3_1, v3_2]; rw [hc2]; ring_nf; rw [hc3]; ring
  have hzero34 : lerayProjR (k₃ - k₄) (Bm k₃ k₄ v₃ v₄) = 0 := by
    apply lerayProjR_eq_zero_of_crossR_eq_zero _ _ hdm34
    rw [hv3_eq, hv4_eq]; funext i; simp only [Pi.zero_apply]
    match i with
    | 0 => simp only [Bm, k₃, k₄, crossR, vecDot, Pi.sub_apply, Fin.sum_univ_three, v3_0, v3_1, v3_2]; rw [hc2]; ring
    | 1 => simp only [Bm, k₃, k₄, crossR, vecDot, Pi.sub_apply, Fin.sum_univ_three, v3_0, v3_1, v3_2]; rw [hc2]; ring
    | 2 => simp only [Bm, k₃, k₄, crossR, vecDot, Pi.sub_apply, Fin.sum_univ_three, v3_0, v3_1, v3_2]; rw [hc2]; ring_nf; rw [hc3]; ring
  have hzero14 : lerayProjR (k₁ + k₄) (Bp k₁ k₄ v₁ v₄) = 0 := by
    apply lerayProjR_eq_zero_of_crossR_eq_zero _ _ hdp14
    rw [hv1_eq, hv4_eq]; funext i; simp only [Pi.zero_apply]
    match i with
    | 0 => simp only [Bp, k₁, k₄, crossR, vecDot, Pi.add_apply, Fin.sum_univ_three, v3_0, v3_1, v3_2]; rw [hc2]; ring_nf; rw [hc3]; ring
    | 1 => simp only [Bp, k₁, k₄, crossR, vecDot, Pi.add_apply, Fin.sum_univ_three, v3_0, v3_1, v3_2]; rw [hc2]; ring
    | 2 => simp only [Bp, k₁, k₄, crossR, vecDot, Pi.add_apply, Fin.sum_univ_three, v3_0, v3_1, v3_2]; rw [hc2]; ring_nf; rw [hc3]; ring
  have hzero24 : lerayProjR (k₂ + k₄) (Bp k₂ k₄ v₂ v₄) = 0 := by
    apply lerayProjR_eq_zero_of_crossR_eq_zero _ _ hdp24
    rw [hv2_eq, hv4_eq]; funext i; simp only [Pi.zero_apply]
    match i with
    | 0 => simp only [Bp, k₂, k₄, crossR, vecDot, Pi.add_apply, Fin.sum_univ_three, v3_0, v3_1, v3_2]; rw [hc2]; ring_nf; rw [hc3]; ring
    | 1 => simp only [Bp, k₂, k₄, crossR, vecDot, Pi.add_apply, Fin.sum_univ_three, v3_0, v3_1, v3_2]; rw [hc2]; ring
    | 2 => simp only [Bp, k₂, k₄, crossR, vecDot, Pi.add_apply, Fin.sum_univ_three, v3_0, v3_1, v3_2]; rw [hc2]; ring_nf; rw [hc3]; ring
  -- Part 3: Stage 2 — KA ⊥ KB, exact reflection symmetry ⇒ 50/50 split, and strictly > 0!
  have hKA_eq : KA = ![2 * c, 0, 0] := by
    funext i
    match i with
    | 0 => simp only [KA, k₁, k₂, Pi.add_apply, v3_0]; ring
    | 1 => simp only [KA, k₁, k₂, Pi.add_apply, v3_1]; ring
    | 2 => simp only [KA, k₁, k₂, Pi.add_apply, v3_2]; ring
  have hKB_eq : KB = ![0, 0, -(4 * c * s)] := by
    funext i
    match i with
    | 0 => simp only [KB, k₃, k₄, Pi.add_apply, v3_0]; ring
    | 1 => simp only [KB, k₃, k₄, Pi.add_apply, v3_1]; ring
    | 2 => simp only [KB, k₃, k₄, Pi.add_apply, v3_2]; ring
  have hKAKB : vecDot KA KB = 0 := by
    rw [hKA_eq, hKB_eq]; simp only [vecDot, Fin.sum_univ_three, v3_0, v3_1, v3_2]; ring
  have hKpm_eq : vecDot (KA + KB) (KA + KB) = vecDot (KA - KB) (KA - KB) := by
    have h1 : vecDot (KA + KB) (KA + KB) - vecDot (KA - KB) (KA - KB) = 4 * vecDot KA KB := by
      simp only [vecDot, Pi.add_apply, Pi.sub_apply, Fin.sum_univ_three]; ring
    linarith only [h1, hKAKB]
  have hWA_eq : WA = ![0, 0, 4 * c * s ^ 3] := by
    have hKA_sq : vecDot KA KA = 4 * c ^ 2 := by
      rw [hKA_eq]; simp only [vecDot, Fin.sum_univ_three, v3_0, v3_1, v3_2]; ring
    have hBpA : Bp k₁ k₂ v₁ v₂ = ![-4 * c * s ^ 4, 0, 4 * c * s ^ 3] := by
      rw [hv1_eq, hv2_eq]; funext i
      match i with
      | 0 => simp only [Bp, k₁, k₂, vecDot, Fin.sum_univ_three, v3_0, v3_1, v3_2]; ring
      | 1 => simp only [Bp, k₁, k₂, vecDot, Fin.sum_univ_three, v3_0, v3_1, v3_2]; ring
      | 2 => simp only [Bp, k₁, k₂, vecDot, Fin.sum_univ_three, v3_0, v3_1, v3_2]; ring
    funext i; dsimp only [WA, lerayProjR]; rw [hBpA, hKA_sq, hKA_eq]
    have hdotA : vecDot ![2 * c, 0, 0] ![-4 * c * s ^ 4, 0, 4 * c * s ^ 3] = -8 * c ^ 2 * s ^ 4 := by
      simp only [vecDot, Fin.sum_univ_three, v3_0, v3_1, v3_2]; ring
    rw [hdotA]
    have hc_ne : c ≠ 0 := ne_of_gt hc
    match i with
    | 0 => simp only [v3_0]; field_simp [hc_ne]; ring
    | 1 => simp only [v3_1]; field_simp [hc_ne]; ring
    | 2 => simp only [v3_2]; field_simp [hc_ne]; ring
  have hWB_z : WB 2 = 0 := by
    dsimp only [WB, lerayProjR]
    rw [hKB_eq]
    have hKB_sq : vecDot ![0, 0, -(4 * c * s)] ![0, 0, -(4 * c * s)] = 16 * c ^ 2 * s ^ 2 := by
      simp only [vecDot, Fin.sum_univ_three, v3_0, v3_1, v3_2]; ring
    have hdotB :
        vecDot ![0, 0, -(4 * c * s)] (Bp k₃ k₄ v₃ v₄) = -(4 * c * s) * Bp k₃ k₄ v₃ v₄ 2 := by
      simp only [vecDot, Fin.sum_univ_three, v3_0, v3_1, v3_2]; ring
    rw [hKB_sq, hdotB, v3_2]
    have hcs_ne : c * s ≠ 0 := mul_ne_zero (ne_of_gt hc) (ne_of_gt hs)
    field_simp [hcs_ne]; ring
  have hWB_y : WB 1 = -(8 * c ^ 2 * s ^ 3 * (c ^ 2 - s ^ 2)) := by
    have hv3k4 : vecDot v₃ k₄ = -(4 * c * s ^ 2 * (c ^ 2 - s ^ 2)) := by
      have hΩmk4 : vecDot Ωm k₄ = c * (3 * s ^ 2 - c ^ 2) := by
        simp only [Ωm, k₄, vecDot, Fin.sum_univ_three, v3_0, v3_1, v3_2]; ring
      have hk3k4 : vecDot k₃ k₄ = 4 * c ^ 2 * s ^ 2 - (c ^ 2 - s ^ 2) ^ 2 * (c ^ 2 + s ^ 2) := by
        simp only [k₃, k₄, vecDot, Fin.sum_univ_three, v3_0, v3_1, v3_2]; ring
      have h1 : vecDot v₃ k₄ = vecDot Ωm k₄ - c * vecDot k₃ k₄ := by
        have hv3' : ∀ i, v₃ i = Ωm i - c * k₃ i := by
          intro i; dsimp only [v₃, lerayProjR]; rw [hdot3, hk3_sq, div_one]
        simp only [vecDot, Fin.sum_univ_three, hv3']; ring
      rw [h1, hΩmk4, hk3k4, hcs, mul_one, hc2]; ring
    have hv4k3 : vecDot v₄ k₃ = -(4 * c * s ^ 2 * (c ^ 2 - s ^ 2)) := by
      rw [hv4_eq]
      simp only [k₃, vecDot, Fin.sum_univ_three, v3_0, v3_1, v3_2]; ring
    have hv34_y : v₄ 1 + v₃ 1 = 2 * c * s := by
      rw [hv3_eq, hv4_eq]; simp only [v3_1]; ring
    have hBpB_y : Bp k₃ k₄ v₃ v₄ 1 = -(8 * c ^ 2 * s ^ 3 * (c ^ 2 - s ^ 2)) := by
      dsimp only [Bp]
      rw [hv3k4, hv4k3]
      calc -(4 * c * s ^ 2 * (c ^ 2 - s ^ 2)) * v₄ 1 + -(4 * c * s ^ 2 * (c ^ 2 - s ^ 2)) * v₃ 1
          = -(4 * c * s ^ 2 * (c ^ 2 - s ^ 2)) * (v₄ 1 + v₃ 1) := by ring
        _ = -(4 * c * s ^ 2 * (c ^ 2 - s ^ 2)) * (2 * c * s) := by rw [hv34_y]
        _ = -(8 * c ^ 2 * s ^ 3 * (c ^ 2 - s ^ 2)) := by ring
    dsimp only [WB, lerayProjR]; rw [hKB_eq, v3_1, mul_zero, sub_zero, hBpB_y]
  have hstage2_refl :
      let P2p := lerayProjR (KA + KB) (Bp KA KB WA WB)
      let P2m := lerayProjR (KA - KB) (Bm KA KB WA WB)
      P2m 0 = P2p 0 ∧ P2m 1 = P2p 1 ∧ P2m 2 = -P2p 2 := by
    dsimp only
    have hdot_eq : vecDot (KA - KB) (Bm KA KB WA WB) = vecDot (KA + KB) (Bp KA KB WA WB) := by
      simp only [Bp, Bm, vecDot, Pi.add_apply, Pi.sub_apply, Fin.sum_univ_three,
        hKA_eq, hKB_eq, hWA_eq, hWB_z, v3_0, v3_1, v3_2]; ring
    have hB0 : Bm KA KB WA WB 0 = Bp KA KB WA WB 0 := by
      simp only [Bp, Bm, vecDot, Fin.sum_univ_three, hKA_eq, hKB_eq, hWA_eq, hWB_z,
        v3_0, v3_1, v3_2]; ring
    have hB1 : Bm KA KB WA WB 1 = Bp KA KB WA WB 1 := by
      simp only [Bp, Bm, vecDot, Fin.sum_univ_three, hKA_eq, hKB_eq, hWA_eq, hWB_z,
        v3_0, v3_1, v3_2]; ring
    have hB2 : Bm KA KB WA WB 2 = -Bp KA KB WA WB 2 := by
      simp only [Bp, Bm, vecDot, Fin.sum_univ_three, hKA_eq, hKB_eq, hWA_eq, hWB_z,
        v3_0, v3_1, v3_2]; ring
    refine ⟨?_, ?_, ?_⟩
    · dsimp only [lerayProjR]; rw [hB0, hdot_eq, ← hKpm_eq]
      simp only [Pi.add_apply, Pi.sub_apply, hKA_eq, hKB_eq, v3_0]; ring
    · dsimp only [lerayProjR]; rw [hB1, hdot_eq, ← hKpm_eq]
      simp only [Pi.add_apply, Pi.sub_apply, hKA_eq, hKB_eq, v3_1]; ring
    · dsimp only [lerayProjR]; rw [hB2, hdot_eq, ← hKpm_eq]
      simp only [Pi.add_apply, Pi.sub_apply, hKA_eq, hKB_eq, v3_2]; ring
  have h50_50 :
      vecSqNorm (lerayProjR (KA + KB) (Bp KA KB WA WB)) =
        vecSqNorm (lerayProjR (KA - KB) (Bm KA KB WA WB)) := by
    simp only [vecSqNorm, Fin.sum_univ_three, hstage2_refl.1, hstage2_refl.2.1, hstage2_refl.2.2]
    ring
  have hP2p_y : lerayProjR (KA + KB) (Bp KA KB WA WB) 1 =
      128 * c ^ 4 * s ^ 7 * (c ^ 2 - s ^ 2) := by
    dsimp only [lerayProjR]
    have hky0 : (KA + KB) 1 = 0 := by
      simp only [Pi.add_apply, hKA_eq, hKB_eq, v3_1]; ring
    rw [hky0, mul_zero, sub_zero]
    have hBy : Bp KA KB WA WB 1 = -(16 * c ^ 2 * s ^ 4) * WB 1 := by
      simp only [Bp, vecDot, Fin.sum_univ_three, hKA_eq, hKB_eq, hWA_eq, v3_0, v3_1, v3_2]; ring
    rw [hBy, hWB_y]; ring
  have hP2p_pos : 0 < vecSqNorm (lerayProjR (KA + KB) (Bp KA KB WA WB)) := by
    have hy_pos : 0 < lerayProjR (KA + KB) (Bp KA KB WA WB) 1 := by
      rw [hP2p_y]; positivity
    have hy_sq : 0 < (lerayProjR (KA + KB) (Bp KA KB WA WB) 1) ^ 2 := sq_pos_of_pos hy_pos
    simp only [vecSqNorm, Fin.sum_univ_three]
    nlinarith [sq_nonneg (lerayProjR (KA + KB) (Bp KA KB WA WB) 0),
      sq_nonneg (lerayProjR (KA + KB) (Bp KA KB WA WB) 2), hy_sq]
  exact ⟨⟨⟨hk1_sq, hk2_sq, hk3_sq, hk4_sq⟩, ⟨hdiv1, hdiv2, hdiv3, hdiv4⟩,
    ⟨hnv1, hnv2, hnv3, hnv4⟩, hnoncop⟩,
    ⟨⟨hord12, hord13, hord23, hord34, hord14, hord24⟩,
     ⟨hzero12, hzero13, hzero23, hzero34, hzero14, hzero24⟩⟩,
    ⟨hKAKB, hKpm_eq, h50_50, hP2p_pos⟩⟩

end

end F02NavierStokes.MixedHelicityChainingAndConeCollapse
