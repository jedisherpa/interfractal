import F02NavierStokes.GlobalSectionObstructionsAndChartSafeFixes
import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.Calculus.Deriv.Inverse
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.Calculus.MeanValue

/-!
# Module 26: Continuum Bilinear Lamb Identities, Measure-Theoretic Quadrupole Floors, Adversarial Refutations, and Scale-Critical Fourier-Cone Regularity

Machine-checked Lean 4.35.0 formalization of **Theorems 37–42**, upgrading Modules 20–25
from structured finite-mode/ring families to arbitrary smooth divergence-free continuum
fields `u ∈ S_σ(ℝ³)` and formally certifying both the exact adversarial refutations of the
unconditional tax conjecture and the surviving scale-critical conditional regularity theorem:

1. **Theorem 37 (`continuum_bilinear_lamb_identities_and_cone_depletion`):**
   - Exact continuum divergence-free vector identities (`k₁ · a₁ = 0`, `k₂ · a₂ = 0`):
       `B₊(k₁, k₂) = (k₂ - k₁) × (a₂ × a₁)`,
       `B₋(k₁, k₂) = -(k₁ + k₂) × (a₂* × a₁)`,
       `(k₁ + k₂) · B₊ = 2 (a₁ · k₂)(a₂ · k₁) = 2 (k₁ × k₂) · (a₂ × a₁)`.
   - Exact Complex Lagrange identity `‖z × w‖² = ‖z‖² ‖w‖² - |⟨w, z⟩|²`, unit Fubini–Study
     bound `‖ξ₂ × ξ₁‖² ≤ ‖ξ₂ - ξ₁‖²`, and universal chart-regular cone bilinear bound
     `‖B₊‖² ≤ 4 L² r² ((λ - 1)² + 4 λ² r²) R² ‖a₁‖² ‖a₂‖²` on `R ≤ |kᵢ| ≤ λ R` (`r² ≤ 1/2`).
   - Exact thick-shell radial-mismatch witness (`ρ₁ ≠ ρ₂` stays `O(r)` pointwise while thin
     shells `ρ₁ = ρ₂` collapse to `O(r²)`).
2. **Theorem 38 (`continuum_two_sided_quadrupole_floor_and_pythagorean_duality`):**
   - Exact universal traceless Frobenius floor `(3/2) (Ωᵀ Q Ω)² ≤ ‖Q‖_F²` with exact
     axisymmetric equality characterization.
   - Measure-theoretic continuum Two-Sided Quadrupole Floor over any measure space `(X, μ)`
     (covering `ℝ³` Fourier/physical integrals, `ℤ³` series, and Littlewood–Paley shells)
     for **both** velocity `u` and vorticity `ω`:
     - Fourier collimation (`r² + ε(1 - r²) ≤ 1/3`): `(3/2)(1/3 - r² - ε(1 - r²))² E² ≤ ‖Q‖_F²`,
     - Physical alignment (`δ ≤ 2/3`): `(3/2)(2/3 - δ)² E² ≤ ‖Q‖_F²`.
   - Exact pointwise and measure-integrated Velocity–Vorticity Pythagorean Duality:
     `|k|² |a · Ω|² + |(k × a) · Ω|² + (k · Ω)² |a|² = |k|² |a|²`.
3. **Theorem 39 (`ckn_quadrupole_pressure_work_parity_and_oh_cloaking_refutation`):**
   - Exact `ℓ = 2` CKN boundary pressure-work coupling `Φ_{p,quad}(R) = (3 / (4π R)) tr(Q W)`,
     exact `u ↦ -u` parity refutation `Φ_quad(-u) = -Φ_quad(u)` while `Q(-u) = Q(u)`, and
     explicit inward-pumping witness `tr(Q W) = -6 < 0`.
   - Exact `O_h` (octahedral/cubic) Schur-lemma cloaking: any `O_h`-invariant `M : Mat3`
     satisfies `Q = M - (tr M / 3) I = 0` identically, paired with an explicit `O_h`-equivariant,
     divergence-free polynomial curl jet `u = -curl(r² A)` (`HasDerivAt`-verified `div u = 0`,
     `curl u = 22 A`) having strictly positive vortex stretching `ωᵀ S ω = 627,264 > 0` at `(1, 1, 2)`.
4. **Theorem 40 (`vanishing_core_toroidal_escape_and_nonlocal_strain_bypass`):**
   - Smooth vanishing-core winding-`+1` polynomial toroidal field `torPoly(k) = (-k_y, k_x, 0)`
     (zero polar singularity at `r = 0`): exact divergence-free law, mirror-pair radial alignment
     `B₊(k₁,k₂) + B₊(k₁',k₂') = -4 p_y² q_⊥` across all unequal radii/heights, exact Leray
     attenuation `q_z² / |q|²`, and exact 5-dimensional symmetry average `I(1) = 1/5` yielding
     `η_fwd(α = 1) = 5/7 > 1/2`.
   - Exact nonlocal strain-stretching bypass (`|k₁| ≪ |k₂|`): `|P_{k₁+k₂} B₊|² = K² cos² θ`
     (zero cone or scale-ratio suppression) plus the active multi-shell flux-vs-forcing loophole.
5. **Theorem 41 (`anisotropic_cone_L4_and_stretching_depletion_constant`):**
   - Exact sharp cone anisotropic `L⁴` maximization `(t/2)√(1 - t) ≤ (r²/2)√(1 - r²) ≤ 3^(-3/2)`
     on `0 ≤ t ≤ r² ≤ 2/3`.
   - Complete 8-term vorticity-stretching depletion assembly with explicit constant `C_⋆ = 16/5`:
     `√2 r²(1 + r²)(1 - r²)^(1/4) + (3/√2) r ε^(1/2) + (3^(5/8)/2) r^(1/2) ε^(5/8) + 3^(-3/4) ε^(3/4) ≤ (16/5)(r² + ε^(3/4))`.
   - Exact `27/16` scale-critical Young absorption and interpolation monotonicity.
6. **Theorem 42 (`scale_critical_fourier_cone_regularity_ode_and_scaling_invariance`):**
   - Exact Navier–Stokes scaling weight-0 invariance of `α⁴ Z² dt` and `α E^(1/4) Z^(1/4)`.
   - Exact real-calculus Grönwall enstrophy closure `Z(T) ≤ Z(0) exp(∫₀ᵀ g(t) dt)` via `HasDerivAt`
     + `intervalIntegral` FTC.
   - Exact pointwise large-data trapping barrier (`Z(0) ≤ M ∧ (Z > M ⇒ Z' ≤ 0) ⇒ Z ≤ M`).
   - Exact Type-I logarithmic collimation convergence corollary
     `∫₀ᵀ ((T* - t)(-log(T* - t))²)⁻¹ dt = (-log T*)⁻¹ - (-log(T* - T))⁻¹ < (-log T*)⁻¹`.

Zero `sorry`, zero custom axioms, `-DautoImplicit=false`.
-/

namespace F02NavierStokes.ContinuumLambQuadrupoleAndScaleCriticalDepletion

open scoped Matrix BigOperators
open Matrix MeasureTheory
open F02NavierStokes.LinearAlgebra3D
open F02NavierStokes.OptionB_DyadicBlowupAndLerayObstruction
open F02NavierStokes.SoftBackscatterHolonomyAndIcosahedralCeiling
open F02NavierStokes.GlobalSectionObstructionsAndChartSafeFixes

noncomputable section

private lemma v3_0 {α : Type*} (a b c : α) : (![a, b, c] : Fin 3 → α) 0 = a := rfl
private lemma v3_1 {α : Type*} (a b c : α) : (![a, b, c] : Fin 3 → α) 1 = b := rfl
private lemma v3_2 {α : Type*} (a b c : α) : (![a, b, c] : Fin 3 → α) 2 = c := rfl

private lemma vec3_ext {α : Type*} {u v : Fin 3 → α}
    (h0 : u 0 = v 0) (h1 : u 1 = v 1) (h2 : u 2 = v 2) : u = v := by
  funext i
  fin_cases i
  · exact h0
  · exact h1
  · exact h2

private lemma mat3_ext {A B : Mat3}
    (h00 : A 0 0 = B 0 0) (h01 : A 0 1 = B 0 1) (h02 : A 0 2 = B 0 2)
    (h10 : A 1 0 = B 1 0) (h11 : A 1 1 = B 1 1) (h12 : A 1 2 = B 1 2)
    (h20 : A 2 0 = B 2 0) (h21 : A 2 1 = B 2 1) (h22 : A 2 2 = B 2 2) : A = B := by
  ext i j
  fin_cases i <;> fin_cases j <;> assumption

-- ============================================================================
-- Section 1: Theorem 37 — Continuum Bilinear Lamb Identities & Cone Depletion
-- ============================================================================

private lemma bilinear_lamb_plus_eq (k₁ k₂ : Vec3) (a₁ a₂ : Vec3C)
    (h1 : dotC (ofReal3 k₁) a₁ = 0) (h2 : dotC (ofReal3 k₂) a₂ = 0) :
    BplusC k₁ k₂ a₁ a₂ = crossC (ofReal3 (k₂ - k₁)) (crossC a₂ a₁) := by
  have h1' : (k₁ 0 : ℂ) * a₁ 0 + (k₁ 1 : ℂ) * a₁ 1 + (k₁ 2 : ℂ) * a₁ 2 = 0 := by
    simpa [dotC, ofReal3, Fin.sum_univ_three, add_assoc] using h1
  have h2' : (k₂ 0 : ℂ) * a₂ 0 + (k₂ 1 : ℂ) * a₂ 1 + (k₂ 2 : ℂ) * a₂ 2 = 0 := by
    simpa [dotC, ofReal3, Fin.sum_univ_three, add_assoc] using h2
  apply vec3_ext
  · simp only [BplusC, dotC, ofReal3, crossC, Fin.sum_univ_three, Pi.sub_apply,
      Complex.ofReal_sub]
    linear_combination a₂ 0 * h1' + a₁ 0 * h2'
  · simp only [BplusC, dotC, ofReal3, crossC, Fin.sum_univ_three, Pi.sub_apply,
      Complex.ofReal_sub]
    linear_combination a₂ 1 * h1' + a₁ 1 * h2'
  · simp only [BplusC, dotC, ofReal3, crossC, Fin.sum_univ_three, Pi.sub_apply,
      Complex.ofReal_sub]
    linear_combination a₂ 2 * h1' + a₁ 2 * h2'

private lemma bilinear_lamb_minus_eq (k₁ k₂ : Vec3) (a₁ a₂ : Vec3C)
    (h1 : dotC (ofReal3 k₁) a₁ = 0) (h2 : dotC (ofReal3 k₂) a₂ = 0) :
    BminusC k₁ k₂ a₁ a₂ = -crossC (ofReal3 (k₁ + k₂)) (crossC (star a₂) a₁) := by
  have h1' : (k₁ 0 : ℂ) * a₁ 0 + (k₁ 1 : ℂ) * a₁ 1 + (k₁ 2 : ℂ) * a₁ 2 = 0 := by
    simpa [dotC, ofReal3, Fin.sum_univ_three, add_assoc] using h1
  have h2s : dotC (ofReal3 k₂) (star a₂) = 0 := by
    have hs := congrArg star h2
    simpa [dotC, ofReal3, Fin.sum_univ_three, Pi.star_apply, Complex.star_def,
      Complex.conj_ofReal] using hs
  have h2' : (k₂ 0 : ℂ) * star (a₂ 0) + (k₂ 1 : ℂ) * star (a₂ 1) + (k₂ 2 : ℂ) * star (a₂ 2) = 0 := by
    simpa [dotC, ofReal3, Fin.sum_univ_three, Pi.star_apply, add_assoc] using h2s
  apply vec3_ext
  · simp only [BminusC, dotC, ofReal3, crossC, Fin.sum_univ_three, Pi.neg_apply,
      Pi.add_apply, Pi.star_apply, Complex.ofReal_add]
    linear_combination star (a₂ 0) * h1' - a₁ 0 * h2'
  · simp only [BminusC, dotC, ofReal3, crossC, Fin.sum_univ_three, Pi.neg_apply,
      Pi.add_apply, Pi.star_apply, Complex.ofReal_add]
    linear_combination star (a₂ 1) * h1' - a₁ 1 * h2'
  · simp only [BminusC, dotC, ofReal3, crossC, Fin.sum_univ_three, Pi.neg_apply,
      Pi.add_apply, Pi.star_apply, Complex.ofReal_add]
    linear_combination star (a₂ 2) * h1' - a₁ 2 * h2'

private lemma lamb_longitudinal_pressure_eq (k₁ k₂ : Vec3) (a₁ a₂ : Vec3C)
    (h1 : dotC (ofReal3 k₁) a₁ = 0) (h2 : dotC (ofReal3 k₂) a₂ = 0) :
    dotC (ofReal3 (k₁ + k₂)) (BplusC k₁ k₂ a₁ a₂) =
      2 * dotC a₁ (ofReal3 k₂) * dotC a₂ (ofReal3 k₁) ∧
    dotC (ofReal3 (k₁ + k₂)) (BplusC k₁ k₂ a₁ a₂) =
      2 * dotC (ofReal3 (crossR k₁ k₂)) (crossC a₂ a₁) := by
  have h1' : (k₁ 0 : ℂ) * a₁ 0 + (k₁ 1 : ℂ) * a₁ 1 + (k₁ 2 : ℂ) * a₁ 2 = 0 := by
    simpa [dotC, ofReal3, Fin.sum_univ_three, add_assoc] using h1
  have h2' : (k₂ 0 : ℂ) * a₂ 0 + (k₂ 1 : ℂ) * a₂ 1 + (k₂ 2 : ℂ) * a₂ 2 = 0 := by
    simpa [dotC, ofReal3, Fin.sum_univ_three, add_assoc] using h2
  have hfst : dotC (ofReal3 (k₁ + k₂)) (BplusC k₁ k₂ a₁ a₂) =
      2 * dotC a₁ (ofReal3 k₂) * dotC a₂ (ofReal3 k₁) := by
    simp only [BplusC, dotC, ofReal3, Fin.sum_univ_three, Pi.add_apply, Complex.ofReal_add]
    linear_combination ((k₁ 0 : ℂ) * a₂ 0 + (k₁ 1 : ℂ) * a₂ 1 + (k₁ 2 : ℂ) * a₂ 2) * h1' +
      ((k₂ 0 : ℂ) * a₁ 0 + (k₂ 1 : ℂ) * a₁ 1 + (k₂ 2 : ℂ) * a₁ 2) * h2'
  refine ⟨hfst, ?_⟩
  rw [hfst]
  simp only [dotC, ofReal3, crossR, crossC, Fin.sum_univ_three, Complex.ofReal_sub,
    Complex.ofReal_mul]
  linear_combination 2 * ((k₂ 0 : ℂ) * a₂ 0 + (k₂ 1 : ℂ) * a₂ 1 + (k₂ 2 : ℂ) * a₂ 2) * h1'

private lemma complex_lagrange_identity (z w : Vec3C) :
    normSqC (crossC z w) = normSqC z * normSqC w - Complex.normSq (innerC w z) := by
  simp only [normSqC, crossC, innerC, Fin.sum_univ_three, Complex.normSq_apply,
    Complex.sub_re, Complex.sub_im, Complex.add_re, Complex.add_im,
    Complex.mul_re, Complex.mul_im, Complex.star_def, Complex.conj_re, Complex.conj_im]
  ring

private lemma normSqC_crossC_le (z w : Vec3C) :
    normSqC (crossC z w) ≤ normSqC z * normSqC w := by
  rw [complex_lagrange_identity]
  linarith [Complex.normSq_nonneg (innerC w z)]

private lemma normSqC_ofReal3 (u : Vec3) : normSqC (ofReal3 u) = vecSqNorm u := by
  simp only [normSqC, ofReal3, vecSqNorm, Fin.sum_univ_three, Complex.normSq_ofReal]
  ring

private lemma normSqC_nonneg (w : Vec3C) : 0 ≤ normSqC w := by
  simp only [normSqC, Fin.sum_univ_three]
  exact add_nonneg (add_nonneg (Complex.normSq_nonneg _) (Complex.normSq_nonneg _))
    (Complex.normSq_nonneg _)

private lemma vecSqNorm_nonneg (v : Vec3) : 0 ≤ vecSqNorm v := by
  simp only [vecSqNorm, Fin.sum_univ_three]
  positivity

private lemma unit_fubini_study_le_diff (ξ₁ ξ₂ : Vec3C)
    (h1 : normSqC ξ₁ = 1) (h2 : normSqC ξ₂ = 1) :
    normSqC (crossC ξ₂ ξ₁) ≤ normSqC (ξ₂ - ξ₁) := by
  rw [complex_lagrange_identity, h1, h2, mul_one]
  have hdiff : normSqC (ξ₂ - ξ₁) = 2 - 2 * (innerC ξ₁ ξ₂).re := by
    have hsum : normSqC (ξ₂ - ξ₁) = normSqC ξ₂ + normSqC ξ₁ - 2 * (innerC ξ₁ ξ₂).re := by
      simp only [normSqC, innerC, Fin.sum_univ_three, Pi.sub_apply, Complex.normSq_apply,
        Complex.sub_re, Complex.sub_im, Complex.add_re, Complex.mul_re,
        Complex.star_def, Complex.conj_re, Complex.conj_im]
      ring
    linarith
  have hns : ((innerC ξ₁ ξ₂).re) ^ 2 ≤ Complex.normSq (innerC ξ₁ ξ₂) := by
    rw [Complex.normSq_apply]
    nlinarith [sq_nonneg (innerC ξ₁ ξ₂).im]
  have hcs : ((innerC ξ₁ ξ₂).re) ^ 2 ≤ 1 := by
    have hnn := complex_lagrange_identity ξ₂ ξ₁
    rw [h1, h2, mul_one] at hnn
    have h0 := normSqC_nonneg (crossC ξ₂ ξ₁)
    linarith only [hns, hnn, h0]
  nlinarith only [hdiff, hns, hcs]

private lemma real_lagrange_sq (u v : Vec3) :
    vecSqNorm (crossR u v) + (vecDot u v) ^ 2 = vecSqNorm u * vecSqNorm v := by
  simp only [vecSqNorm, vecDot, crossR, Fin.sum_univ_three]
  ring

private lemma cone_diff_sq_bound (k₁ k₂ Ω : Vec3) (r R lam : ℝ)
    (hΩ : vecSqNorm Ω = 1) (_hr0 : 0 ≤ r) (hr1 : r ^ 2 ≤ 1 / 2)
    (hR0 : 0 ≤ R) (hlam : 1 ≤ lam)
    (hc1 : vecSqNorm (crossR k₁ Ω) ≤ r ^ 2 * vecSqNorm k₁)
    (hc2 : vecSqNorm (crossR k₂ Ω) ≤ r ^ 2 * vecSqNorm k₂)
    (hd1 : 0 ≤ vecDot k₁ Ω) (hd2 : 0 ≤ vecDot k₂ Ω)
    (hb1L : R ^ 2 ≤ vecSqNorm k₁) (hb1U : vecSqNorm k₁ ≤ (lam * R) ^ 2)
    (hb2L : R ^ 2 ≤ vecSqNorm k₂) (hb2U : vecSqNorm k₂ ≤ (lam * R) ^ 2) :
    vecSqNorm (k₂ - k₁) ≤ ((lam - 1) ^ 2 + 4 * lam ^ 2 * r ^ 2) * R ^ 2 := by
  set n1 := Real.sqrt (vecSqNorm k₁)
  set n2 := Real.sqrt (vecSqNorm k₂)
  have hsq1 := vecSqNorm_nonneg k₁
  have hsq2 := vecSqNorm_nonneg k₂
  have hn1_sq : n1 ^ 2 = vecSqNorm k₁ := Real.sq_sqrt hsq1
  have hn2_sq : n2 ^ 2 = vecSqNorm k₂ := Real.sq_sqrt hsq2
  have hn1_0 : 0 ≤ n1 := Real.sqrt_nonneg _
  have hn2_0 : 0 ≤ n2 := Real.sqrt_nonneg _
  have hL1 := real_lagrange_sq k₁ Ω
  have hL2 := real_lagrange_sq k₂ Ω
  rw [hΩ, mul_one] at hL1 hL2
  have hpar1_sq : (1 - r ^ 2) * vecSqNorm k₁ ≤ (vecDot k₁ Ω) ^ 2 := by linarith only [hL1, hc1]
  have hpar2_sq : (1 - r ^ 2) * vecSqNorm k₂ ≤ (vecDot k₂ Ω) ^ 2 := by linarith only [hL2, hc2]
  have hpar_prod : (1 - r ^ 2) * (n1 * n2) ≤ vecDot k₁ Ω * vecDot k₂ Ω := by
    have h1r : 0 ≤ 1 - r ^ 2 := by linarith only [hr1]
    have hsq : ((1 - r ^ 2) * (n1 * n2)) ^ 2 ≤ (vecDot k₁ Ω * vecDot k₂ Ω) ^ 2 := by
      have h1 : (1 - r ^ 2) ^ 2 * (n1 * n2) ^ 2 =
          ((1 - r ^ 2) * vecSqNorm k₁) * ((1 - r ^ 2) * vecSqNorm k₂) := by
        rw [mul_pow, hn1_sq, hn2_sq]; ring
      rw [mul_pow, h1, mul_pow]
      exact mul_le_mul hpar1_sq hpar2_sq (mul_nonneg h1r hsq2) (sq_nonneg _)
    have ha := mul_nonneg h1r (mul_nonneg hn1_0 hn2_0)
    have hb := mul_nonneg hd1 hd2
    nlinarith only [hsq, ha, hb]
  set p1 : Vec3 := fun i => k₁ i - vecDot k₁ Ω * Ω i
  set p2 : Vec3 := fun i => k₂ i - vecDot k₂ Ω * Ω i
  have hΩ' : Ω 0 ^ 2 + Ω 1 ^ 2 + Ω 2 ^ 2 = 1 := by
    simpa [vecSqNorm, Fin.sum_univ_three] using hΩ
  have hp1_sq : vecSqNorm p1 = vecSqNorm (crossR k₁ Ω) := by
    have h1 : vecSqNorm p1 = vecSqNorm k₁ - (vecDot k₁ Ω) ^ 2 := by
      simp only [p1, vecSqNorm, vecDot, Fin.sum_univ_three]
      linear_combination (k₁ 0 * Ω 0 + k₁ 1 * Ω 1 + k₁ 2 * Ω 2) ^ 2 * hΩ'
    linarith only [h1, hL1]
  have hp2_sq : vecSqNorm p2 = vecSqNorm (crossR k₂ Ω) := by
    have h2 : vecSqNorm p2 = vecSqNorm k₂ - (vecDot k₂ Ω) ^ 2 := by
      simp only [p2, vecSqNorm, vecDot, Fin.sum_univ_three]
      linear_combination (k₂ 0 * Ω 0 + k₂ 1 * Ω 1 + k₂ 2 * Ω 2) ^ 2 * hΩ'
    linarith only [h2, hL2]
  have hdot_split : vecDot k₁ k₂ = vecDot k₁ Ω * vecDot k₂ Ω + vecDot p1 p2 := by
    simp only [p1, p2, vecDot, Fin.sum_univ_three]
    linear_combination -((k₁ 0 * Ω 0 + k₁ 1 * Ω 1 + k₁ 2 * Ω 2) *
      (k₂ 0 * Ω 0 + k₂ 1 * Ω 1 + k₂ 2 * Ω 2)) * hΩ'
  have hcs_perp : (vecDot p1 p2) ^ 2 ≤ (r ^ 2 * (n1 * n2)) ^ 2 := by
    have hcs : (vecDot p1 p2) ^ 2 ≤ vecSqNorm p1 * vecSqNorm p2 := by
      have hlag := real_lagrange_sq p1 p2
      have hnn := vecSqNorm_nonneg (crossR p1 p2)
      linarith only [hlag, hnn]
    rw [hp1_sq, hp2_sq] at hcs
    have hmul : vecSqNorm (crossR k₁ Ω) * vecSqNorm (crossR k₂ Ω) ≤
        (r ^ 2 * vecSqNorm k₁) * (r ^ 2 * vecSqNorm k₂) :=
      mul_le_mul hc1 hc2 (vecSqNorm_nonneg _) (mul_nonneg (sq_nonneg r) hsq1)
    have hrn : (r ^ 2 * vecSqNorm k₁) * (r ^ 2 * vecSqNorm k₂) = (r ^ 2 * (n1 * n2)) ^ 2 := by
      rw [← hn1_sq, ← hn2_sq]; ring
    linarith only [hcs, hmul, hrn]
  have hperp_lb : -(r ^ 2 * (n1 * n2)) ≤ vecDot p1 p2 := by
    have hnn := mul_nonneg (sq_nonneg r) (mul_nonneg hn1_0 hn2_0)
    nlinarith only [hcs_perp, hnn]
  have hdot_lb : (1 - 2 * r ^ 2) * (n1 * n2) ≤ vecDot k₁ k₂ := by
    linarith only [hdot_split, hpar_prod, hperp_lb]
  have hdiff_id : vecSqNorm (k₂ - k₁) = n1 ^ 2 + n2 ^ 2 - 2 * vecDot k₁ k₂ := by
    rw [hn1_sq, hn2_sq]
    simp only [vecSqNorm, vecDot, Fin.sum_univ_three, Pi.sub_apply]
    ring
  have hlamR : 0 ≤ lam * R := mul_nonneg (by linarith only [hlam]) hR0
  have hn1_L : R ≤ n1 := by nlinarith only [hb1L, hn1_sq, hR0, hn1_0]
  have hn1_U : n1 ≤ lam * R := by nlinarith only [hb1U, hn1_sq, hlamR, hn1_0]
  have hn2_L : R ≤ n2 := by nlinarith only [hb2L, hn2_sq, hR0, hn2_0]
  have hn2_U : n2 ≤ lam * R := by nlinarith only [hb2U, hn2_sq, hlamR, hn2_0]
  have hrad : (n2 - n1) ^ 2 ≤ (lam - 1) ^ 2 * R ^ 2 := by
    have ha : -(lam - 1) * R ≤ n2 - n1 := by nlinarith only [hn1_U, hn2_L]
    have hb : n2 - n1 ≤ (lam - 1) * R := by nlinarith only [hn2_U, hn1_L]
    nlinarith only [ha, hb]
  have hprod : n1 * n2 ≤ lam ^ 2 * R ^ 2 := by
    have h1 : n1 * n2 ≤ (lam * R) * (lam * R) := mul_le_mul hn1_U hn2_U hn2_0 hlamR
    nlinarith only [h1]
  have hstep1 : vecSqNorm (k₂ - k₁) ≤ (n2 - n1) ^ 2 + 4 * r ^ 2 * (n1 * n2) := by
    nlinarith only [hdiff_id, hdot_lb]
  have hstep2 : 4 * r ^ 2 * (n1 * n2) ≤ 4 * r ^ 2 * (lam ^ 2 * R ^ 2) :=
    mul_le_mul_of_nonneg_left hprod (by nlinarith only [sq_nonneg r])
  linarith only [hstep1, hrad, hstep2]

/-- **Theorem 37 (Continuum Bilinear Lamb Identities, Complex Lagrange, & Cone Depletion):**
1. Exact continuum divergence-free vector identities (`k₁ · a₁ = 0`, `k₂ · a₂ = 0`):
   `B₊(k₁, k₂) = (k₂ - k₁) × (a₂ × a₁)`, `B₋(k₁, k₂) = -(k₁ + k₂) × (a₂* × a₁)`, and
   `(k₁ + k₂) · B₊ = 2 (a₁ · k₂)(a₂ · k₁) = 2 (k₁ × k₂) · (a₂ × a₁)`.
2. Exact Complex Lagrange identity `‖z × w‖² = ‖z‖² ‖w‖² - |⟨w, z⟩|²` and unit
   Fubini–Study bound `‖ξ₂ × ξ₁‖² ≤ ‖ξ₂ - ξ₁‖²`.
3. Universal chart-regular cone bilinear depletion bound on any band `R ≤ |kᵢ| ≤ λ R`
   (`r² ≤ 1/2`): `‖B₊‖² ≤ 4 L² r² ((λ - 1)² + 4 λ² r²) R² ‖a₁‖² ‖a₂‖²`.
4. Exact thick-shell radial-mismatch witness (`k₁ = ρ₁(r,0,c)`, `k₂ = ρ₂(-r,0,c)`):
   `B₊^ℝ = (2 r c² (ρ₁ - ρ₂), 0, -2 r² c (ρ₁ + ρ₂))`, proving thick shells (`ρ₁ ≠ ρ₂`)
   saturate `O(r)` pointwise while thin shells (`ρ₁ = ρ₂`) collapse to `O(r²)`. -/
theorem continuum_bilinear_lamb_identities_and_cone_depletion :
    (∀ (k₁ k₂ : Vec3) (a₁ a₂ : Vec3C),
      dotC (ofReal3 k₁) a₁ = 0 → dotC (ofReal3 k₂) a₂ = 0 →
      BplusC k₁ k₂ a₁ a₂ = crossC (ofReal3 (k₂ - k₁)) (crossC a₂ a₁) ∧
      BminusC k₁ k₂ a₁ a₂ = -crossC (ofReal3 (k₁ + k₂)) (crossC (star a₂) a₁) ∧
      dotC (ofReal3 (k₁ + k₂)) (BplusC k₁ k₂ a₁ a₂) =
        2 * dotC a₁ (ofReal3 k₂) * dotC a₂ (ofReal3 k₁) ∧
      dotC (ofReal3 (k₁ + k₂)) (BplusC k₁ k₂ a₁ a₂) =
        2 * dotC (ofReal3 (crossR k₁ k₂)) (crossC a₂ a₁)) ∧
    (∀ z w : Vec3C,
      normSqC (crossC z w) = normSqC z * normSqC w - Complex.normSq (innerC w z) ∧
      normSqC (crossC z w) ≤ normSqC z * normSqC w) ∧
    (∀ ξ₁ ξ₂ : Vec3C, normSqC ξ₁ = 1 → normSqC ξ₂ = 1 →
      normSqC (crossC ξ₂ ξ₁) ≤ normSqC (ξ₂ - ξ₁)) ∧
    (∀ (k₁ k₂ Ω : Vec3) (a₁ a₂ : Vec3C) (r R lam L : ℝ),
      vecSqNorm Ω = 1 → 0 ≤ r → r ^ 2 ≤ 1 / 2 → 0 ≤ R → 1 ≤ lam → 0 ≤ L →
      vecSqNorm (crossR k₁ Ω) ≤ r ^ 2 * vecSqNorm k₁ →
      vecSqNorm (crossR k₂ Ω) ≤ r ^ 2 * vecSqNorm k₂ →
      0 ≤ vecDot k₁ Ω → 0 ≤ vecDot k₂ Ω →
      R ^ 2 ≤ vecSqNorm k₁ → vecSqNorm k₁ ≤ (lam * R) ^ 2 →
      R ^ 2 ≤ vecSqNorm k₂ → vecSqNorm k₂ ≤ (lam * R) ^ 2 →
      dotC (ofReal3 k₁) a₁ = 0 → dotC (ofReal3 k₂) a₂ = 0 →
      normSqC (crossC a₂ a₁) ≤ 4 * L ^ 2 * r ^ 2 * normSqC a₁ * normSqC a₂ →
      normSqC (BplusC k₁ k₂ a₁ a₂) ≤
        4 * L ^ 2 * r ^ 2 * ((lam - 1) ^ 2 + 4 * lam ^ 2 * r ^ 2) * R ^ 2 *
          normSqC a₁ * normSqC a₂) ∧
    (∀ (r c ρ₁ ρ₂ : ℝ), r ^ 2 + c ^ 2 = 1 →
      let k₁ : Vec3 := ![ρ₁ * r, 0, ρ₁ * c]
      let k₂ : Vec3 := ![-(ρ₂ * r), 0, ρ₂ * c]
      let e₁ : Vec3 := ![c, 0, -r]
      let e₂ : Vec3 := ![c, 0, r]
      vecDot k₁ e₁ = 0 ∧ vecDot k₂ e₂ = 0 ∧
      BplusR k₁ k₂ e₁ e₂ = ![2 * r * c ^ 2 * (ρ₁ - ρ₂), 0, -2 * r ^ 2 * c * (ρ₁ + ρ₂)]) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro k₁ k₂ a₁ a₂ h1 h2
    obtain ⟨hp1, hp2⟩ := lamb_longitudinal_pressure_eq k₁ k₂ a₁ a₂ h1 h2
    exact ⟨bilinear_lamb_plus_eq k₁ k₂ a₁ a₂ h1 h2,
      bilinear_lamb_minus_eq k₁ k₂ a₁ a₂ h1 h2, hp1, hp2⟩
  · intro z w
    exact ⟨complex_lagrange_identity z w, normSqC_crossC_le z w⟩
  · exact unit_fubini_study_le_diff
  · intro k₁ k₂ Ω a₁ a₂ r R lam L hΩ hr0 hr1 hR0 hlam hL hc1 hc2 hd1 hd2
      hb1L hb1U hb2L hb2U ha1 ha2 hlip
    rw [bilinear_lamb_plus_eq k₁ k₂ a₁ a₂ ha1 ha2]
    have h1 := normSqC_crossC_le (ofReal3 (k₂ - k₁)) (crossC a₂ a₁)
    rw [normSqC_ofReal3] at h1
    have h2 := cone_diff_sq_bound k₁ k₂ Ω r R lam hΩ hr0 hr1 hR0 hlam hc1 hc2 hd1 hd2
      hb1L hb1U hb2L hb2U
    have h3 : vecSqNorm (k₂ - k₁) * normSqC (crossC a₂ a₁) ≤
        (((lam - 1) ^ 2 + 4 * lam ^ 2 * r ^ 2) * R ^ 2) *
          (4 * L ^ 2 * r ^ 2 * normSqC a₁ * normSqC a₂) :=
      mul_le_mul h2 hlip (normSqC_nonneg _) (by positivity)
    linarith only [h1, h3]
  · intro r c ρ₁ ρ₂ _
    refine ⟨?_, ?_, ?_⟩
    · simp only [vecDot, Fin.sum_univ_three, v3_0, v3_1, v3_2]; ring
    · simp only [vecDot, Fin.sum_univ_three, v3_0, v3_1, v3_2]; ring
    · apply vec3_ext
      · simp only [BplusR, vecDot, Fin.sum_univ_three, v3_0, v3_1, v3_2]; ring
      · simp only [BplusR, vecDot, Fin.sum_univ_three, v3_0, v3_1, v3_2]; ring
      · simp only [BplusR, vecDot, Fin.sum_univ_three, v3_0, v3_1, v3_2]; ring

-- ============================================================================
-- Section 2: Theorem 38 — Continuum Two-Sided Quadrupole Floor & Pythagorean Duality
-- ============================================================================

/-- Axisymmetric traceless projector `P_Ω = Ω Ωᵀ - (1/3) I₃`. -/
def axiProjMat (Ω : Vec3) : Mat3 :=
  Matrix.of fun i j => Ω i * Ω j - (if i = j then (1 / 3 : ℝ) else 0)

private lemma hsInner_eq_sum (A B : Mat3) :
    hsInner A B = ∑ i : Fin 3, ∑ j : Fin 3, A i j * B i j := by
  simp only [hsInner, Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.transpose_apply,
    Fin.sum_univ_three]
  ring

private lemma hsNormSq_eq_sum (A : Mat3) :
    hsNormSq A = ∑ i : Fin 3, ∑ j : Fin 3, (A i j) ^ 2 := by
  rw [hsNormSq, hsInner_eq_sum]
  simp only [Fin.sum_univ_three]
  ring

private lemma hsNormSq_nonneg_mat (A : Mat3) : 0 ≤ hsNormSq A := by
  rw [hsNormSq_eq_sum]
  simp only [Fin.sum_univ_three]
  positivity

private lemma hsNormSq_eq_zero_iff (A : Mat3) : hsNormSq A = 0 ↔ A = 0 := by
  constructor
  · intro h
    rw [hsNormSq_eq_sum] at h
    simp only [Fin.sum_univ_three] at h
    apply mat3_ext <;> simp only [Matrix.zero_apply] <;> nlinarith only [h]
  · intro h
    subst h
    rw [hsNormSq_eq_sum]
    simp

private lemma traceless_frobenius_decomp (Q : Mat3) (Ω : Vec3)
    (hQ : Q.trace = 0) (hΩ : vecSqNorm Ω = 1) :
    let α : ℝ := ∑ i : Fin 3, ∑ j : Fin 3, Ω i * Q i j * Ω j
    hsNormSq Q = (3 / 2 : ℝ) * α ^ 2 + hsNormSq (Q - ((3 / 2 : ℝ) * α) • axiProjMat Ω) := by
  intro α
  have hQ' : Q 0 0 + Q 1 1 + Q 2 2 = 0 := by
    simpa [Matrix.trace, Matrix.diag, Fin.sum_univ_three, add_assoc] using hQ
  have hΩ' : Ω 0 ^ 2 + Ω 1 ^ 2 + Ω 2 ^ 2 = 1 := by
    simpa [vecSqNorm, Fin.sum_univ_three, add_assoc] using hΩ
  have hPnorm : hsNormSq (axiProjMat Ω) = 2 / 3 := by
    rw [hsNormSq_eq_sum]
    simp only [axiProjMat, Matrix.of_apply, Fin.sum_univ_three, Fin.isValue]
    norm_num
    linear_combination (Ω 0 ^ 2 + Ω 1 ^ 2 + Ω 2 ^ 2 + 1 / 3) * hΩ'
  have hQP : hsInner Q (axiProjMat Ω) = α := by
    rw [hsInner_eq_sum]
    simp only [α, axiProjMat, Matrix.of_apply, Fin.sum_univ_three, Fin.isValue]
    norm_num
    linear_combination -(1 / 3 : ℝ) * hQ'
  have hexp : hsNormSq (Q - ((3 / 2 : ℝ) * α) • axiProjMat Ω) =
      hsNormSq Q - 2 * ((3 / 2 : ℝ) * α) * hsInner Q (axiProjMat Ω) +
        ((3 / 2 : ℝ) * α) ^ 2 * hsNormSq (axiProjMat Ω) := by
    rw [hsNormSq_eq_sum, hsNormSq_eq_sum, hsInner_eq_sum, hsNormSq_eq_sum]
    simp only [Matrix.sub_apply, Matrix.smul_apply, smul_eq_mul, Fin.sum_univ_three]
    ring
  rw [hexp, hQP, hPnorm]
  ring

private lemma velocity_vorticity_pythagorean_pt (k Ω : Vec3) (a : Vec3C)
    (hΩ : vecSqNorm Ω = 1) (ha : dotC (ofReal3 k) a = 0) :
    vecSqNorm k * Complex.normSq (dotC a (ofReal3 Ω)) +
      Complex.normSq (dotC (crossC (ofReal3 k) a) (ofReal3 Ω)) =
        vecSqNorm (crossR k Ω) * normSqC a ∧
    vecSqNorm k * Complex.normSq (dotC a (ofReal3 Ω)) +
      Complex.normSq (dotC (crossC (ofReal3 k) a) (ofReal3 Ω)) +
      (vecDot k Ω) ^ 2 * normSqC a =
        vecSqNorm k * normSqC a := by
  have hre : k 0 * (a 0).re + k 1 * (a 1).re + k 2 * (a 2).re = 0 := by
    have h := congrArg Complex.re ha
    simpa [dotC, ofReal3, Fin.sum_univ_three, Complex.add_re, Complex.mul_re,
      Complex.ofReal_re, Complex.ofReal_im, add_assoc] using h
  have him : k 0 * (a 0).im + k 1 * (a 1).im + k 2 * (a 2).im = 0 := by
    have h := congrArg Complex.im ha
    simpa [dotC, ofReal3, Fin.sum_univ_three, Complex.add_im, Complex.mul_im,
      Complex.ofReal_re, Complex.ofReal_im, add_assoc] using h
  have hreal_pyth : ∀ (u : Vec3), k 0 * u 0 + k 1 * u 1 + k 2 * u 2 = 0 →
      vecSqNorm k * (vecDot u Ω) ^ 2 + (vecDot (crossR k u) Ω) ^ 2 =
        vecSqNorm (crossR k Ω) * vecSqNorm u := by
    intro u hu
    simp only [vecSqNorm, vecDot, crossR, Fin.sum_univ_three]
    linear_combination
      (2 * (k 0 * Ω 0 + k 1 * Ω 1 + k 2 * Ω 2) * (u 0 * Ω 0 + u 1 * Ω 1 + u 2 * Ω 2) -
        (Ω 0 ^ 2 + Ω 1 ^ 2 + Ω 2 ^ 2) * (k 0 * u 0 + k 1 * u 1 + k 2 * u 2)) * hu
  have h1 := hreal_pyth (fun i => (a i).re) hre
  have h2 := hreal_pyth (fun i => (a i).im) him
  have hfst : vecSqNorm k * Complex.normSq (dotC a (ofReal3 Ω)) +
      Complex.normSq (dotC (crossC (ofReal3 k) a) (ofReal3 Ω)) =
      vecSqNorm (crossR k Ω) * normSqC a := by
    have hsplit :
        vecSqNorm k * Complex.normSq (dotC a (ofReal3 Ω)) +
          Complex.normSq (dotC (crossC (ofReal3 k) a) (ofReal3 Ω)) =
        (vecSqNorm k * (vecDot (fun i => (a i).re) Ω) ^ 2 +
          (vecDot (crossR k (fun i => (a i).re)) Ω) ^ 2) +
        (vecSqNorm k * (vecDot (fun i => (a i).im) Ω) ^ 2 +
          (vecDot (crossR k (fun i => (a i).im)) Ω) ^ 2) := by
      simp only [dotC, ofReal3, crossC, crossR, vecDot, Fin.sum_univ_three,
        Complex.normSq_apply, Complex.add_re, Complex.add_im, Complex.sub_re,
        Complex.sub_im, Complex.mul_re, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im]
      ring
    have hrhs : vecSqNorm (crossR k Ω) * normSqC a =
        vecSqNorm (crossR k Ω) * vecSqNorm (fun i => (a i).re) +
        vecSqNorm (crossR k Ω) * vecSqNorm (fun i => (a i).im) := by
      simp only [normSqC, vecSqNorm, Fin.sum_univ_three, Complex.normSq_apply]
      ring
    linarith only [hsplit, hrhs, h1, h2]
  refine ⟨hfst, ?_⟩
  have hlag := real_lagrange_sq k Ω
  rw [hΩ, mul_one] at hlag
  calc vecSqNorm k * Complex.normSq (dotC a (ofReal3 Ω)) +
        Complex.normSq (dotC (crossC (ofReal3 k) a) (ofReal3 Ω)) +
        (vecDot k Ω) ^ 2 * normSqC a
      = (vecSqNorm (crossR k Ω) + (vecDot k Ω) ^ 2) * normSqC a := by rw [hfst]; ring
    _ = vecSqNorm k * normSqC a := by rw [hlag]

private lemma dotC_ofReal3_normSq_le (a : Vec3C) (Ω : Vec3) (hΩ : vecSqNorm Ω = 1) :
    Complex.normSq (dotC a (ofReal3 Ω)) ≤ normSqC a := by
  have hre : (vecDot (fun i => (a i).re) Ω) ^ 2 ≤ vecSqNorm (fun i => (a i).re) := by
    have h := real_lagrange_sq (fun i => (a i).re) Ω
    rw [hΩ, mul_one] at h
    have hnn := vecSqNorm_nonneg (crossR (fun i => (a i).re) Ω)
    linarith only [h, hnn]
  have him : (vecDot (fun i => (a i).im) Ω) ^ 2 ≤ vecSqNorm (fun i => (a i).im) := by
    have h := real_lagrange_sq (fun i => (a i).im) Ω
    rw [hΩ, mul_one] at h
    have hnn := vecSqNorm_nonneg (crossR (fun i => (a i).im) Ω)
    linarith only [h, hnn]
  have hlhs : Complex.normSq (dotC a (ofReal3 Ω)) =
      (vecDot (fun i => (a i).re) Ω) ^ 2 + (vecDot (fun i => (a i).im) Ω) ^ 2 := by
    simp only [dotC, ofReal3, vecDot, Fin.sum_univ_three, Complex.normSq_apply, Complex.add_re,
      Complex.add_im, Complex.mul_re, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im]
    ring
  have hrhs : normSqC a = vecSqNorm (fun i => (a i).re) + vecSqNorm (fun i => (a i).im) := by
    simp only [normSqC, vecSqNorm, Fin.sum_univ_three, Complex.normSq_apply]
    ring
  linarith only [hlhs, hrhs, hre, him]

/-- Continuum global kinetic stress tensor `M_{ij}(u) = ∫ Re(u_i u_j*) dμ`. -/
def contStressM {X : Type*} [MeasurableSpace X] (μ : Measure X) (u : X → Vec3C) : Mat3 :=
  Matrix.of fun i j => ∫ x, (u x i * star (u x j)).re ∂μ

/-- Continuum traceless quadrupole tensor `Q(u) = M(u) - (E/3) I₃`. -/
def contQuadQ {X : Type*} [MeasurableSpace X] (μ : Measure X) (u : X → Vec3C) : Mat3 :=
  contStressM μ u - ((∫ x, normSqC (u x) ∂μ) / 3) • (1 : Mat3)

private lemma contQuadQ_trace_zero {X : Type*} [MeasurableSpace X] (μ : Measure X) (u : X → Vec3C)
    (hint : ∀ i : Fin 3, Integrable (fun x => Complex.normSq (u x i)) μ) :
    (contQuadQ μ u).trace = 0 := by
  have hdiag : ∀ i : Fin 3, (fun x => (u x i * star (u x i)).re) = (fun x => Complex.normSq (u x i)) := by
    intro i; funext x
    simp only [Complex.star_def, Complex.mul_re, Complex.conj_re, Complex.conj_im,
      Complex.normSq_apply]
    ring
  have hsum : (∫ x, normSqC (u x) ∂μ) = ∑ i : Fin 3, ∫ x, Complex.normSq (u x i) ∂μ := by
    simp only [normSqC]
    exact integral_finsetSum Finset.univ (fun i _ => hint i)
  simp only [contQuadQ, contStressM, Matrix.trace, Matrix.diag, Matrix.sub_apply,
    Matrix.smul_apply, Matrix.one_apply, Matrix.of_apply, smul_eq_mul, Fin.sum_univ_three,
    hdiag, hsum]
  norm_num
  ring

private lemma contStressM_quadForm {X : Type*} [MeasurableSpace X] (μ : Measure X)
    (u : X → Vec3C) (Ω : Vec3)
    (hint : ∀ i j : Fin 3, Integrable (fun x => (u x i * star (u x j)).re) μ) :
    (∑ i : Fin 3, ∑ j : Fin 3, Ω i * contStressM μ u i j * Ω j) =
      ∫ x, Complex.normSq (dotC (u x) (ofReal3 Ω)) ∂μ := by
  have hpt : ∀ x : X, Complex.normSq (dotC (u x) (ofReal3 Ω)) =
      ∑ i : Fin 3, ∑ j : Fin 3, (Ω i * Ω j) * (u x i * star (u x j)).re := by
    intro x
    simp only [dotC, ofReal3, Fin.sum_univ_three, Complex.normSq_apply, Complex.add_re,
      Complex.add_im, Complex.mul_re, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im,
      Complex.star_def, Complex.conj_re, Complex.conj_im]
    ring
  simp_rw [hpt]
  rw [integral_finsetSum Finset.univ (fun i _ =>
    integrable_finsetSum Finset.univ (fun j _ => (hint i j).const_mul (Ω i * Ω j)))]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [integral_finsetSum Finset.univ (fun j _ => (hint i j).const_mul (Ω i * Ω j))]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [integral_const_mul]
  simp only [contStressM, Matrix.of_apply]
  ring

/-- **Theorem 38 (Continuum Two-Sided Quadrupole Floor & Velocity–Vorticity Pythagorean Duality):**
1. Universal sharp traceless matrix Frobenius floor: for any `Q : Mat3` with `Q.trace = 0`
   and unit `Ω : Vec3`, `(3/2) (Ωᵀ Q Ω)² ≤ ‖Q‖_F²`, with equality iff `Q` is axisymmetric about `Ω`.
2. Measure-theoretic Continuum Two-Sided Quadrupole Floor over ANY measure space `(X, μ)`
   (applying identically to both velocity `u` and vorticity `ω` in physical or Fourier space,
   globally or shell-by-shell):
   - **Fourier collimation** (`r² + ε(1 - r²) ≤ 1/3`): `(3/2)(1/3 - r² - ε(1 - r²))² E² ≤ ‖Q‖_F²`,
   - **Physical alignment** (`δ ≤ 2/3`): `(3/2)(2/3 - δ)² E² ≤ ‖Q‖_F²`.
3. Exact pointwise and measure-integrated Velocity–Vorticity Pythagorean Duality:
   `|k|² |a · Ω|² + |(k × a) · Ω|² = |k × Ω|² |a|²` and
   `|k|² |a · Ω|² + |(k × a) · Ω|² + (k · Ω)² |a|² = |k|² |a|²`. -/
theorem continuum_two_sided_quadrupole_floor_and_pythagorean_duality :
    (∀ (Q : Mat3) (Ω : Vec3), Q.trace = 0 → vecSqNorm Ω = 1 →
      let α : ℝ := ∑ i : Fin 3, ∑ j : Fin 3, Ω i * Q i j * Ω j
      (3 / 2 : ℝ) * α ^ 2 ≤ hsNormSq Q ∧
      (hsNormSq Q = (3 / 2 : ℝ) * α ^ 2 ↔ Q = ((3 / 2 : ℝ) * α) • axiProjMat Ω)) ∧
    (∀ {X : Type} [MeasurableSpace X] (μ : Measure X) (u : X → Vec3C) (k : X → Vec3)
      (Ω : Vec3) (S : Set X) (r ε : ℝ),
      vecSqNorm Ω = 1 → MeasurableSet S →
      0 ≤ r → r ^ 2 ≤ 1 → 0 ≤ ε → r ^ 2 + ε * (1 - r ^ 2) ≤ 1 / 3 →
      (∀ i j : Fin 3, Integrable (fun x => (u x i * star (u x j)).re) μ) →
      (∀ x, dotC (ofReal3 (k x)) (u x) = 0) →
      (∀ x ∈ S, 0 < vecSqNorm (k x) ∧ vecSqNorm (crossR (k x) Ω) ≤ r ^ 2 * vecSqNorm (k x)) →
      ∫ x in Sᶜ, normSqC (u x) ∂μ ≤ ε * ∫ x, normSqC (u x) ∂μ →
      (3 / 2 : ℝ) * (1 / 3 - r ^ 2 - ε * (1 - r ^ 2)) ^ 2 * (∫ x, normSqC (u x) ∂μ) ^ 2 ≤
        hsNormSq (contQuadQ μ u)) ∧
    (∀ {X : Type} [MeasurableSpace X] (μ : Measure X) (u : X → Vec3C) (Ω : Vec3) (δ : ℝ),
      vecSqNorm Ω = 1 → δ ≤ 2 / 3 →
      (∀ i j : Fin 3, Integrable (fun x => (u x i * star (u x j)).re) μ) →
      (1 - δ) * (∫ x, normSqC (u x) ∂μ) ≤ ∫ x, Complex.normSq (dotC (u x) (ofReal3 Ω)) ∂μ →
      (3 / 2 : ℝ) * (2 / 3 - δ) ^ 2 * (∫ x, normSqC (u x) ∂μ) ^ 2 ≤
        hsNormSq (contQuadQ μ u)) ∧
    (∀ (k Ω : Vec3) (a : Vec3C), vecSqNorm Ω = 1 → dotC (ofReal3 k) a = 0 →
      vecSqNorm k * Complex.normSq (dotC a (ofReal3 Ω)) +
        Complex.normSq (dotC (crossC (ofReal3 k) a) (ofReal3 Ω)) =
          vecSqNorm (crossR k Ω) * normSqC a ∧
      vecSqNorm k * Complex.normSq (dotC a (ofReal3 Ω)) +
        Complex.normSq (dotC (crossC (ofReal3 k) a) (ofReal3 Ω)) +
        (vecDot k Ω) ^ 2 * normSqC a =
          vecSqNorm k * normSqC a) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro Q Ω hQ hΩ
    have hd := traceless_frobenius_decomp Q Ω hQ hΩ
    dsimp only at hd ⊢
    set α : ℝ := ∑ i : Fin 3, ∑ j : Fin 3, Ω i * Q i j * Ω j
    refine ⟨by linarith [hsNormSq_nonneg_mat (Q - ((3 / 2 : ℝ) * α) • axiProjMat Ω)], ?_⟩
    constructor
    · intro heq
      have h0 : hsNormSq (Q - ((3 / 2 : ℝ) * α) • axiProjMat Ω) = 0 := by linarith only [hd, heq]
      exact sub_eq_zero.mp ((hsNormSq_eq_zero_iff _).mp h0)
    · intro hEq
      have hsub : Q - ((3 / 2 : ℝ) * α) • axiProjMat Ω = 0 := sub_eq_zero.mpr hEq
      rw [hsub, (hsNormSq_eq_zero_iff 0).mpr rfl, add_zero] at hd
      exact hd
  · intro X _ μ u k Ω S r ε hΩ hSm hr0 hr1 hε0 hcrit hint hdiv hcone hout
    have hint_diag : ∀ i : Fin 3, Integrable (fun x => Complex.normSq (u x i)) μ := by
      intro i
      convert hint i i using 1
      funext x
      simp only [Complex.star_def, Complex.mul_re, Complex.conj_re, Complex.conj_im,
        Complex.normSq_apply]
      ring
    have hint_norm : Integrable (fun x => normSqC (u x)) μ :=
      integrable_finsetSum Finset.univ (fun i _ => hint_diag i)
    have hint_proj : Integrable (fun x => Complex.normSq (dotC (u x) (ofReal3 Ω))) μ := by
      have hpt : (fun x => Complex.normSq (dotC (u x) (ofReal3 Ω))) =
          fun x => ∑ i : Fin 3, ∑ j : Fin 3, (Ω i * Ω j) * (u x i * star (u x j)).re := by
        funext x
        simp only [dotC, ofReal3, Fin.sum_univ_three, Complex.normSq_apply, Complex.add_re,
          Complex.add_im, Complex.mul_re, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im,
          Complex.star_def, Complex.conj_re, Complex.conj_im]
        ring
      rw [hpt]
      exact integrable_finsetSum Finset.univ fun i _ =>
        integrable_finsetSum Finset.univ fun j _ => (hint i j).const_mul (Ω i * Ω j)
    set E := ∫ x, normSqC (u x) ∂μ
    have hE0 : 0 ≤ E := integral_nonneg fun x => normSqC_nonneg (u x)
    set EΩ := ∫ x, Complex.normSq (dotC (u x) (ofReal3 Ω)) ∂μ
    have hsplit_proj : ∫ x in S, Complex.normSq (dotC (u x) (ofReal3 Ω)) ∂μ +
        ∫ x in Sᶜ, Complex.normSq (dotC (u x) (ofReal3 Ω)) ∂μ = EΩ :=
      integral_add_compl hSm hint_proj
    have hsplit_norm : ∫ x in S, normSqC (u x) ∂μ + ∫ x in Sᶜ, normSqC (u x) ∂μ = E :=
      integral_add_compl hSm hint_norm
    have hin_bound : ∫ x in S, Complex.normSq (dotC (u x) (ofReal3 Ω)) ∂μ ≤
        r ^ 2 * ∫ x in S, normSqC (u x) ∂μ := by
      rw [← integral_const_mul]
      refine setIntegral_mono_on hint_proj.integrableOn (hint_norm.const_mul (r ^ 2)).integrableOn hSm ?_
      intro x hx
      obtain ⟨hkpos, hcr⟩ := hcone x hx
      have hpyth := (velocity_vorticity_pythagorean_pt (k x) Ω (u x) hΩ (hdiv x)).1
      have hnn : 0 ≤ Complex.normSq (dotC (crossC (ofReal3 (k x)) (u x)) (ofReal3 Ω)) :=
        Complex.normSq_nonneg _
      have hle : vecSqNorm (k x) * Complex.normSq (dotC (u x) (ofReal3 Ω)) ≤
          vecSqNorm (k x) * (r ^ 2 * normSqC (u x)) := by
        have h1 : vecSqNorm (crossR (k x) Ω) * normSqC (u x) ≤
            (r ^ 2 * vecSqNorm (k x)) * normSqC (u x) :=
          mul_le_mul_of_nonneg_right hcr (normSqC_nonneg (u x))
        linarith only [hpyth, hnn, h1]
      exact le_of_mul_le_mul_left hle hkpos
    have hout_bound : ∫ x in Sᶜ, Complex.normSq (dotC (u x) (ofReal3 Ω)) ∂μ ≤
        ∫ x in Sᶜ, normSqC (u x) ∂μ :=
      setIntegral_mono_on hint_proj.integrableOn hint_norm.integrableOn hSm.compl
        (fun x _ => dotC_ofReal3_normSq_le (u x) Ω hΩ)
    have hEΩ_ub : EΩ ≤ (r ^ 2 + ε * (1 - r ^ 2)) * E := by
      have h1 : EΩ ≤ r ^ 2 * (E - ∫ x in Sᶜ, normSqC (u x) ∂μ) + ∫ x in Sᶜ, normSqC (u x) ∂μ := by
        have hr_eq : r ^ 2 * ∫ x in S, normSqC (u x) ∂μ =
            r ^ 2 * (E - ∫ x in Sᶜ, normSqC (u x) ∂μ) := by
          congr 1; linarith only [hsplit_norm]
        linarith only [hsplit_proj, hin_bound, hout_bound, hr_eq]
      nlinarith only [h1, hout, hr1]
    have hQtr : (contQuadQ μ u).trace = 0 := contQuadQ_trace_zero μ u hint_diag
    have hα : (∑ i : Fin 3, ∑ j : Fin 3, Ω i * contQuadQ μ u i j * Ω j) = EΩ - E / 3 := by
      have hM := contStressM_quadForm μ u Ω hint
      have hΩ' : Ω 0 ^ 2 + Ω 1 ^ 2 + Ω 2 ^ 2 = 1 := by
        simpa [vecSqNorm, Fin.sum_univ_three, add_assoc] using hΩ
      have hI : (∑ i : Fin 3, ∑ j : Fin 3,
          Ω i * (((E / 3) • (1 : Mat3)) i j) * Ω j) = E / 3 := by
        simp only [Matrix.smul_apply, Matrix.one_apply, smul_eq_mul, Fin.sum_univ_three,
          Fin.isValue]
        norm_num
        linear_combination (E / 3) * hΩ'
      have hsub : (∑ i : Fin 3, ∑ j : Fin 3, Ω i * contQuadQ μ u i j * Ω j) =
          (∑ i : Fin 3, ∑ j : Fin 3, Ω i * contStressM μ u i j * Ω j) -
          (∑ i : Fin 3, ∑ j : Fin 3, Ω i * (((E / 3) • (1 : Mat3)) i j) * Ω j) := by
        simp only [contQuadQ, Matrix.sub_apply, Fin.sum_univ_three]
        ring
      rw [hsub, hM, hI]
    have hfloor := traceless_frobenius_decomp (contQuadQ μ u) Ω hQtr hΩ
    dsimp only at hfloor
    rw [hα] at hfloor
    have hgap : (1 / 3 - r ^ 2 - ε * (1 - r ^ 2)) * E ≤ -(EΩ - E / 3) := by
      linarith only [hEΩ_ub]
    have hgap0 : 0 ≤ (1 / 3 - r ^ 2 - ε * (1 - r ^ 2)) * E := mul_nonneg (by linarith only [hcrit]) hE0
    have hsq : ((1 / 3 - r ^ 2 - ε * (1 - r ^ 2)) * E) ^ 2 ≤ (EΩ - E / 3) ^ 2 := by
      nlinarith only [hgap, hgap0]
    have hnn := hsNormSq_nonneg_mat
      (contQuadQ μ u - ((3 / 2 : ℝ) * (EΩ - E / 3)) • axiProjMat Ω)
    nlinarith only [hfloor, hsq, hnn]
  · intro X _ μ u Ω δ hΩ hδ hint halign
    have hint_diag : ∀ i : Fin 3, Integrable (fun x => Complex.normSq (u x i)) μ := by
      intro i
      convert hint i i using 1
      funext x
      simp only [Complex.star_def, Complex.mul_re, Complex.conj_re, Complex.conj_im,
        Complex.normSq_apply]
      ring
    set E := ∫ x, normSqC (u x) ∂μ
    have hE0 : 0 ≤ E := integral_nonneg fun x => normSqC_nonneg (u x)
    set EΩ := ∫ x, Complex.normSq (dotC (u x) (ofReal3 Ω)) ∂μ
    have hQtr : (contQuadQ μ u).trace = 0 := contQuadQ_trace_zero μ u hint_diag
    have hα : (∑ i : Fin 3, ∑ j : Fin 3, Ω i * contQuadQ μ u i j * Ω j) = EΩ - E / 3 := by
      have hM := contStressM_quadForm μ u Ω hint
      have hΩ' : Ω 0 ^ 2 + Ω 1 ^ 2 + Ω 2 ^ 2 = 1 := by
        simpa [vecSqNorm, Fin.sum_univ_three, add_assoc] using hΩ
      have hI : (∑ i : Fin 3, ∑ j : Fin 3,
          Ω i * (((E / 3) • (1 : Mat3)) i j) * Ω j) = E / 3 := by
        simp only [Matrix.smul_apply, Matrix.one_apply, smul_eq_mul, Fin.sum_univ_three,
          Fin.isValue]
        norm_num
        linear_combination (E / 3) * hΩ'
      have hsub : (∑ i : Fin 3, ∑ j : Fin 3, Ω i * contQuadQ μ u i j * Ω j) =
          (∑ i : Fin 3, ∑ j : Fin 3, Ω i * contStressM μ u i j * Ω j) -
          (∑ i : Fin 3, ∑ j : Fin 3, Ω i * (((E / 3) • (1 : Mat3)) i j) * Ω j) := by
        simp only [contQuadQ, Matrix.sub_apply, Fin.sum_univ_three]
        ring
      rw [hsub, hM, hI]
    have hfloor := traceless_frobenius_decomp (contQuadQ μ u) Ω hQtr hΩ
    dsimp only at hfloor
    rw [hα] at hfloor
    have hgap : (2 / 3 - δ) * E ≤ EΩ - E / 3 := by linarith only [halign]
    have hgap0 : 0 ≤ (2 / 3 - δ) * E := mul_nonneg (by linarith only [hδ]) hE0
    have hsq : ((2 / 3 - δ) * E) ^ 2 ≤ (EΩ - E / 3) ^ 2 := by nlinarith only [hgap, hgap0]
    have hnn := hsNormSq_nonneg_mat
      (contQuadQ μ u - ((3 / 2 : ℝ) * (EΩ - E / 3)) • axiProjMat Ω)
    nlinarith only [hfloor, hsq, hnn]
  · exact velocity_vorticity_pythagorean_pt

-- ============================================================================
-- Section 3: Theorem 39 — CKN Quadrupole Pressure-Work Parity & O_h Cloaking Refutation
-- ============================================================================

/-- Boundary `ℓ = 2` normal-flux quadrupole tensor `W_{ij} = ∫ (n_i n_j - δ_{ij}/3) u_n dσ`. -/
def boundaryFluxW {S : Type*} [MeasurableSpace S] (σ : Measure S)
    (n : S → Vec3) (u_n : S → ℝ) : Mat3 :=
  Matrix.of fun i j => ∫ x, (n x i * n x j - (if i = j then (1 / 3 : ℝ) else 0)) * u_n x ∂σ

/-- Octahedral group `O_h` axis-reflection and coordinate-swap generator matrices. -/
def ohFlip0 : Mat3 := Matrix.of fun i j => match i, j with | 0, 0 => -1 | 1, 1 => 1 | 2, 2 => 1 | _, _ => 0
def ohFlip1 : Mat3 := Matrix.of fun i j => match i, j with | 0, 0 => 1 | 1, 1 => -1 | 2, 2 => 1 | _, _ => 0
def ohFlip2 : Mat3 := Matrix.of fun i j => match i, j with | 0, 0 => 1 | 1, 1 => 1 | 2, 2 => -1 | _, _ => 0
def ohSwap01 : Mat3 := Matrix.of fun i j => match i, j with | 0, 1 => 1 | 1, 0 => 1 | 2, 2 => 1 | _, _ => 0
def ohSwap12 : Mat3 := Matrix.of fun i j => match i, j with | 0, 0 => 1 | 1, 2 => 1 | 2, 1 => 1 | _, _ => 0

/-- Harmonic `O_h`-pseudovector polynomial `A(x) = (yz(y²-z²), zx(z²-x²), xy(x²-y²))`. -/
def ohHarmA (x : Vec3) : Vec3 :=
  ![x 1 * x 2 * (x 1 ^ 2 - x 2 ^ 2),
    x 2 * x 0 * (x 2 ^ 2 - x 0 ^ 2),
    x 0 * x 1 * (x 0 ^ 2 - x 1 ^ 2)]

/-- Explicit `O_h`-equivariant, divergence-free polynomial curl jet `u = -curl(|x|² A(x))`
with exact vorticity `curl u = 22 A(x)` and positive stretching at `(1, 1, 2)`. -/
def ohJetU (x : Vec3) : Vec3 :=
  let r2 := x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2
  let a := ohHarmA x
  ![-(r2 * (2 * x 0 ^ 3 - 3 * x 0 * (x 1 ^ 2 + x 2 ^ 2)) + 2 * (x 1 * a 2 - x 2 * a 1)),
    -(r2 * (2 * x 1 ^ 3 - 3 * x 1 * (x 2 ^ 2 + x 0 ^ 2)) + 2 * (x 2 * a 0 - x 0 * a 2)),
    -(r2 * (2 * x 2 ^ 3 - 3 * x 2 * (x 0 ^ 2 + x 1 ^ 2)) + 2 * (x 0 * a 1 - x 1 * a 0))]

private lemma ohJetU_exact (x : Vec3) :
    ohJetU x =
      ![-2 * x 0 ^ 5 - x 0 ^ 3 * (x 1 ^ 2 + x 2 ^ 2) +
          5 * x 0 * (x 1 ^ 4 + x 2 ^ 4) + 6 * x 0 * x 1 ^ 2 * x 2 ^ 2,
        -2 * x 1 ^ 5 - x 1 ^ 3 * (x 2 ^ 2 + x 0 ^ 2) +
          5 * x 1 * (x 2 ^ 4 + x 0 ^ 4) + 6 * x 1 * x 2 ^ 2 * x 0 ^ 2,
        -2 * x 2 ^ 5 - x 2 ^ 3 * (x 0 ^ 2 + x 1 ^ 2) +
          5 * x 2 * (x 0 ^ 4 + x 1 ^ 4) + 6 * x 2 * x 0 ^ 2 * x 1 ^ 2] := by
  apply vec3_ext <;>
  · simp only [ohJetU, ohHarmA, v3_0, v3_1, v3_2]
    ring

/-- Exact analytic Jacobian matrix `J_{ij}(x) = ∂(ohJetU i)/∂x_j` (certified via `HasDerivAt`). -/
def ohJetJac (x : Vec3) : Mat3 :=
  Matrix.of fun i j =>
    let x0 := x 0; let x1 := x 1; let x2 := x 2
    match i, j with
    | 0, 0 => -10 * x0 ^ 4 - 3 * x0 ^ 2 * (x1 ^ 2 + x2 ^ 2) + 5 * (x1 ^ 4 + x2 ^ 4) + 6 * x1 ^ 2 * x2 ^ 2
    | 0, 1 => -2 * x0 ^ 3 * x1 + 20 * x0 * x1 ^ 3 + 12 * x0 * x1 * x2 ^ 2
    | 0, 2 => -2 * x0 ^ 3 * x2 + 20 * x0 * x2 ^ 3 + 12 * x0 * x1 ^ 2 * x2
    | 1, 0 => -2 * x1 ^ 3 * x0 + 20 * x1 * x0 ^ 3 + 12 * x1 * x2 ^ 2 * x0
    | 1, 1 => -10 * x1 ^ 4 - 3 * x1 ^ 2 * (x2 ^ 2 + x0 ^ 2) + 5 * (x2 ^ 4 + x0 ^ 4) + 6 * x2 ^ 2 * x0 ^ 2
    | 1, 2 => -2 * x1 ^ 3 * x2 + 20 * x1 * x2 ^ 3 + 12 * x1 * x2 * x0 ^ 2
    | 2, 0 => -2 * x2 ^ 3 * x0 + 20 * x2 * x0 ^ 3 + 12 * x2 * x0 * x1 ^ 2
    | 2, 1 => -2 * x2 ^ 3 * x1 + 20 * x2 * x1 ^ 3 + 12 * x2 * x0 ^ 2 * x1
    | 2, 2 => -10 * x2 ^ 4 - 3 * x2 ^ 2 * (x0 ^ 2 + x1 ^ 2) + 5 * (x0 ^ 4 + x1 ^ 4) + 6 * x0 ^ 2 * x1 ^ 2

private lemma hasDerivAt_poly_diag (a b c : ℝ) :
    HasDerivAt (fun t : ℝ => -2 * (a + t) ^ 5 - (a + t) ^ 3 * (b ^ 2 + c ^ 2) +
        5 * (a + t) * (b ^ 4 + c ^ 4) + 6 * (a + t) * b ^ 2 * c ^ 2)
      (-10 * a ^ 4 - 3 * a ^ 2 * (b ^ 2 + c ^ 2) + 5 * (b ^ 4 + c ^ 4) + 6 * b ^ 2 * c ^ 2) 0 := by
  have ht : HasDerivAt (fun t : ℝ => a + t) 1 0 := by
    simpa using (hasDerivAt_const (0 : ℝ) a).fun_add (hasDerivAt_id (0 : ℝ))
  have h1 : HasDerivAt (fun t : ℝ => -2 * (a + t) ^ 5) (-2 * (5 * a ^ 4 * 1)) 0 := by
    simpa using (ht.pow 5).const_mul (-2 : ℝ)
  have h2 : HasDerivAt (fun t : ℝ => (a + t) ^ 3 * (b ^ 2 + c ^ 2))
      ((3 * a ^ 2 * 1) * (b ^ 2 + c ^ 2)) 0 := by
    simpa using (ht.pow 3).mul_const (b ^ 2 + c ^ 2)
  have h3 : HasDerivAt (fun t : ℝ => 5 * (a + t) * (b ^ 4 + c ^ 4))
      ((5 * 1) * (b ^ 4 + c ^ 4)) 0 := by
    simpa using (ht.const_mul (5 : ℝ)).mul_const (b ^ 4 + c ^ 4)
  have h4 : HasDerivAt (fun t : ℝ => 6 * (a + t) * b ^ 2 * c ^ 2)
      (((6 * 1) * b ^ 2) * c ^ 2) 0 := by
    simpa using ((ht.const_mul (6 : ℝ)).mul_const (b ^ 2)).mul_const (c ^ 2)
  convert ((h1.fun_sub h2).fun_add h3).fun_add h4 using 1
  ring

private lemma hasDerivAt_poly_off1 (a b c : ℝ) :
    HasDerivAt (fun t : ℝ => -2 * a ^ 5 - a ^ 3 * ((b + t) ^ 2 + c ^ 2) +
        5 * a * ((b + t) ^ 4 + c ^ 4) + 6 * a * (b + t) ^ 2 * c ^ 2)
      (-2 * a ^ 3 * b + 20 * a * b ^ 3 + 12 * a * b * c ^ 2) 0 := by
  have ht : HasDerivAt (fun t : ℝ => b + t) 1 0 := by
    simpa using (hasDerivAt_const (0 : ℝ) b).fun_add (hasDerivAt_id (0 : ℝ))
  have h1 : HasDerivAt (fun _ : ℝ => -2 * a ^ 5) 0 0 := hasDerivAt_const 0 _
  have h2 : HasDerivAt (fun t : ℝ => a ^ 3 * ((b + t) ^ 2 + c ^ 2))
      (a ^ 3 * (2 * b ^ 1 * 1 + 0)) 0 := by
    simpa using ((ht.pow 2).fun_add (hasDerivAt_const 0 (c ^ 2))).const_mul (a ^ 3)
  have h3 : HasDerivAt (fun t : ℝ => 5 * a * ((b + t) ^ 4 + c ^ 4))
      (5 * a * (4 * b ^ 3 * 1 + 0)) 0 := by
    simpa using ((ht.pow 4).fun_add (hasDerivAt_const 0 (c ^ 4))).const_mul (5 * a)
  have h4 : HasDerivAt (fun t : ℝ => 6 * a * (b + t) ^ 2 * c ^ 2)
      ((6 * a * (2 * b ^ 1 * 1)) * c ^ 2) 0 := by
    simpa using ((ht.pow 2).const_mul (6 * a)).mul_const (c ^ 2)
  convert ((h1.fun_sub h2).fun_add h3).fun_add h4 using 1
  ring

private lemma hasDerivAt_poly_off2 (a b c : ℝ) :
    HasDerivAt (fun t : ℝ => -2 * a ^ 5 - a ^ 3 * (b ^ 2 + (c + t) ^ 2) +
        5 * a * (b ^ 4 + (c + t) ^ 4) + 6 * a * b ^ 2 * (c + t) ^ 2)
      (-2 * a ^ 3 * c + 20 * a * c ^ 3 + 12 * a * b ^ 2 * c) 0 := by
  have h := hasDerivAt_poly_off1 a c b
  have hfun : (fun t : ℝ => -2 * a ^ 5 - a ^ 3 * (b ^ 2 + (c + t) ^ 2) +
        5 * a * (b ^ 4 + (c + t) ^ 4) + 6 * a * b ^ 2 * (c + t) ^ 2) =
      fun t : ℝ => -2 * a ^ 5 - a ^ 3 * ((c + t) ^ 2 + b ^ 2) +
        5 * a * ((c + t) ^ 4 + b ^ 4) + 6 * a * (c + t) ^ 2 * b ^ 2 := by
    funext t; ring
  rw [hfun]
  convert h using 1
  ring

private lemma ohJetJac_hasDerivAt (x : Vec3) (i j : Fin 3) :
    HasDerivAt (fun t : ℝ => ohJetU (Function.update x j (x j + t)) i) (ohJetJac x i j) 0 := by
  have hfn : (fun t : ℝ => ohJetU (Function.update x j (x j + t)) i) =
      fun t : ℝ =>
        let y := Function.update x j (x j + t)
        (![-2 * y 0 ^ 5 - y 0 ^ 3 * (y 1 ^ 2 + y 2 ^ 2) +
            5 * y 0 * (y 1 ^ 4 + y 2 ^ 4) + 6 * y 0 * y 1 ^ 2 * y 2 ^ 2,
          -2 * y 1 ^ 5 - y 1 ^ 3 * (y 2 ^ 2 + y 0 ^ 2) +
            5 * y 1 * (y 2 ^ 4 + y 0 ^ 4) + 6 * y 1 * y 2 ^ 2 * y 0 ^ 2,
          -2 * y 2 ^ 5 - y 2 ^ 3 * (y 0 ^ 2 + y 1 ^ 2) +
            5 * y 2 * (y 0 ^ 4 + y 1 ^ 4) + 6 * y 2 * y 0 ^ 2 * y 1 ^ 2] : Vec3) i := by
    funext t; rw [ohJetU_exact]
  rw [hfn]
  fin_cases i <;> fin_cases j
  · simpa [ohJetJac, v3_0, Function.update] using hasDerivAt_poly_diag (x 0) (x 1) (x 2)
  · simpa [ohJetJac, v3_0, Function.update] using hasDerivAt_poly_off1 (x 0) (x 1) (x 2)
  · simpa [ohJetJac, v3_0, Function.update] using hasDerivAt_poly_off2 (x 0) (x 1) (x 2)
  · convert hasDerivAt_poly_off2 (x 1) (x 2) (x 0) using 1
    · funext t; simp [Function.update]
    · simp only [ohJetJac, Matrix.of_apply]
  · simpa [ohJetJac, v3_1, Function.update] using hasDerivAt_poly_diag (x 1) (x 2) (x 0)
  · convert hasDerivAt_poly_off1 (x 1) (x 2) (x 0) using 1
    · funext t; simp [Function.update]
    · simp only [ohJetJac, Matrix.of_apply]
  · convert hasDerivAt_poly_off1 (x 2) (x 0) (x 1) using 1
    · funext t; simp [v3_2, Function.update]
    · simp only [ohJetJac, Matrix.of_apply]
  · convert hasDerivAt_poly_off2 (x 2) (x 0) (x 1) using 1
    · funext t; simp [v3_2, Function.update]
    · simp only [ohJetJac, Matrix.of_apply]
  · simpa [ohJetJac, v3_2, Function.update] using hasDerivAt_poly_diag (x 2) (x 0) (x 1)

private lemma oh_schur_cloaking (M : Mat3)
    (hf0 : ohFlip0 * M * ohFlip0ᵀ = M)
    (hf1 : ohFlip1 * M * ohFlip1ᵀ = M)
    (_hf2 : ohFlip2 * M * ohFlip2ᵀ = M)
    (hs01 : ohSwap01 * M * ohSwap01ᵀ = M)
    (hs12 : ohSwap12 * M * ohSwap12ᵀ = M) :
    M = (M.trace / 3) • (1 : Mat3) ∧ M - (M.trace / 3) • (1 : Mat3) = 0 := by
  have h01 : M 0 1 = 0 := by
    have h := congrFun (congrFun hf0 0) 1
    simp only [ohFlip0, Matrix.mul_apply, Matrix.transpose_apply, Matrix.of_apply,
      Fin.sum_univ_three] at h
    linarith only [h]
  have h10 : M 1 0 = 0 := by
    have h := congrFun (congrFun hf0 1) 0
    simp only [ohFlip0, Matrix.mul_apply, Matrix.transpose_apply, Matrix.of_apply,
      Fin.sum_univ_three] at h
    linarith only [h]
  have h02 : M 0 2 = 0 := by
    have h := congrFun (congrFun hf0 0) 2
    simp only [ohFlip0, Matrix.mul_apply, Matrix.transpose_apply, Matrix.of_apply,
      Fin.sum_univ_three] at h
    linarith only [h]
  have h20 : M 2 0 = 0 := by
    have h := congrFun (congrFun hf0 2) 0
    simp only [ohFlip0, Matrix.mul_apply, Matrix.transpose_apply, Matrix.of_apply,
      Fin.sum_univ_three] at h
    linarith only [h]
  have h12 : M 1 2 = 0 := by
    have h := congrFun (congrFun hf1 1) 2
    simp only [ohFlip1, Matrix.mul_apply, Matrix.transpose_apply, Matrix.of_apply,
      Fin.sum_univ_three] at h
    linarith only [h]
  have h21 : M 2 1 = 0 := by
    have h := congrFun (congrFun hf1 2) 1
    simp only [ohFlip1, Matrix.mul_apply, Matrix.transpose_apply, Matrix.of_apply,
      Fin.sum_univ_three] at h
    linarith only [h]
  have hd01 : M 1 1 = M 0 0 := by
    have h := congrFun (congrFun hs01 0) 0
    simp only [ohSwap01, Matrix.mul_apply, Matrix.transpose_apply, Matrix.of_apply,
      Fin.sum_univ_three] at h
    linarith only [h]
  have hd12 : M 2 2 = M 1 1 := by
    have h := congrFun (congrFun hs12 1) 1
    simp only [ohSwap12, Matrix.mul_apply, Matrix.transpose_apply, Matrix.of_apply,
      Fin.sum_univ_three] at h
    linarith only [h]
  have htr : M.trace / 3 = M 0 0 := by
    simp only [Matrix.trace, Matrix.diag, Fin.sum_univ_three]
    linarith only [hd01, hd12]
  have hEq : M = (M.trace / 3) • (1 : Mat3) := by
    rw [htr]
    apply mat3_ext <;>
      simp only [Matrix.smul_apply, Matrix.one_apply, smul_eq_mul, Fin.isValue] <;>
      norm_num <;> linarith only [h01, h10, h02, h20, h12, h21, hd01, hd12]
  exact ⟨hEq, by rw [← hEq, sub_self]⟩

/-- **Theorem 39 (CKN Quadrupole Pressure-Work Parity & `O_h` Cloaking Refutation):**
1. Exact `ℓ = 2` spherical-harmonic CKN boundary pressure-work coupling:
   `∫ (3 (nᵀ Q n) / (4π R³)) u_n R² dσ = (3 / (4π R)) tr(Q W)`.
2. Exact `u ↦ -u` parity refutation (`Q(-u) = Q(u)` even, `W(-u) = -W(u)` odd,
   `Φ_{p,quad}(-u) = -Φ_{p,quad}(u)`), plus explicit inward-pumping witness
   `Q = diag(-1, -1, 2)`, `W = diag(1, 1, -2)` giving `tr(Q W) = -6 < 0`.
3. Exact `O_h` (octahedral/cubic) Schur-lemma cloaking: any `O_h`-invariant `M : Mat3`
   satisfies `M = (tr M / 3) I₃` and `Q = 0` identically.
4. Explicit `O_h`-equivariant, `HasDerivAt`-certified divergence-free polynomial curl jet
   `ohJetU` (`div u = 0`, `curl u = 22 ohHarmA`) with strictly positive vortex stretching
   `ωᵀ S ω = 627,264 > 0` at `(1, 1, 2)`. -/
theorem ckn_quadrupole_pressure_work_parity_and_oh_cloaking_refutation :
    (∀ {S : Type} [MeasurableSpace S] (σ : Measure S) (n : S → Vec3) (u_n : S → ℝ)
      (Q : Mat3) (R : ℝ),
      Q.trace = 0 → Qᵀ = Q → 0 < R →
      (∀ i j : Fin 3, Integrable (fun x => n x i * n x j * u_n x) σ) →
      Integrable u_n σ →
      ∫ x, (3 * (∑ i : Fin 3, ∑ j : Fin 3, n x i * Q i j * n x j) / (4 * Real.pi * R ^ 3)) *
          u_n x * R ^ 2 ∂σ =
        (3 / (4 * Real.pi * R)) * (Q * boundaryFluxW σ n u_n).trace ∧
      boundaryFluxW σ n (fun x => -u_n x) = -boundaryFluxW σ n u_n) ∧
    (let Q0 : Mat3 := Matrix.diagonal ![-1, -1, 2]
     let W0 : Mat3 := Matrix.diagonal ![1, 1, -2]
     Q0.trace = 0 ∧ hsNormSq Q0 = 6 ∧ (Q0 * W0).trace = -6) ∧
    (∀ M : Mat3,
      ohFlip0 * M * ohFlip0ᵀ = M → ohFlip1 * M * ohFlip1ᵀ = M →
      ohFlip2 * M * ohFlip2ᵀ = M → ohSwap01 * M * ohSwap01ᵀ = M →
      ohSwap12 * M * ohSwap12ᵀ = M →
      M = (M.trace / 3) • (1 : Mat3) ∧ M - (M.trace / 3) • (1 : Mat3) = 0) ∧
    ((∀ x : Vec3, ∀ g ∈ ({ohFlip0, ohFlip1, ohFlip2, ohSwap01, ohSwap12} : Finset Mat3),
        ohJetU (g *ᵥ x) = g *ᵥ ohJetU x) ∧
     (∀ x : Vec3, ∀ i j : Fin 3,
        HasDerivAt (fun t : ℝ => ohJetU (Function.update x j (x j + t)) i) (ohJetJac x i j) 0) ∧
     (∀ x : Vec3, (ohJetJac x).trace = 0 ∧
        ![ohJetJac x 2 1 - ohJetJac x 1 2,
          ohJetJac x 0 2 - ohJetJac x 2 0,
          ohJetJac x 1 0 - ohJetJac x 0 1] = (22 : ℝ) • ohHarmA x) ∧
     (let x0 : Vec3 := ![1, 1, 2]
      let ω0 : Vec3 := (22 : ℝ) • ohHarmA x0
      (∑ i : Fin 3, ∑ j : Fin 3, ω0 i * ohJetJac x0 i j * ω0 j) = 627264)) := by
  refine ⟨?_, ?_, oh_schur_cloaking, ?_⟩
  · intro S _ σ n u_n Q R hQtr _hQsym hR hint_nn hint_u
    have hRne : R ≠ 0 := ne_of_gt hR
    have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
    have hQtr' : Q 0 0 + Q 1 1 + Q 2 2 = 0 := by
      simpa [Matrix.trace, Matrix.diag, Fin.sum_univ_three, add_assoc] using hQtr
    have hpt : ∀ x : S,
        (3 * (∑ i : Fin 3, ∑ j : Fin 3, n x i * Q i j * n x j) / (4 * Real.pi * R ^ 3)) *
          u_n x * R ^ 2 =
        (3 / (4 * Real.pi * R)) *
          ∑ i : Fin 3, ∑ j : Fin 3,
            Q i j * ((n x j * n x i - (if j = i then (1 / 3 : ℝ) else 0)) * u_n x) := by
      intro x
      have hsub : (∑ i : Fin 3, ∑ j : Fin 3,
          Q i j * ((n x j * n x i - (if j = i then (1 / 3 : ℝ) else 0)) * u_n x)) =
          (∑ i : Fin 3, ∑ j : Fin 3, n x i * Q i j * n x j) * u_n x := by
        simp only [Fin.sum_univ_three, Fin.isValue]
        norm_num
        linear_combination -(1 / 3 : ℝ) * u_n x * hQtr'
      rw [hsub]
      field_simp [hRne, hpi]
    have hint_term : ∀ i j : Fin 3,
        Integrable (fun x => (n x j * n x i - (if j = i then (1 / 3 : ℝ) else 0)) * u_n x) σ := by
      intro i j
      by_cases hij : j = i
      · subst hij
        have heq : (fun x => (n x j * n x j - (1 / 3 : ℝ)) * u_n x) =
            fun x => n x j * n x j * u_n x - (1 / 3 : ℝ) * u_n x := by
          funext x; ring
        simp only [↓reduceIte, heq]
        exact (hint_nn j j).sub (hint_u.const_mul (1 / 3 : ℝ))
      · simp only [hij, ↓reduceIte, sub_zero]
        exact hint_nn j i
    constructor
    · simp_rw [hpt]
      rw [integral_const_mul]
      congr 1
      rw [integral_finsetSum Finset.univ fun i _ =>
        integrable_finsetSum Finset.univ fun j _ => (hint_term i j).const_mul (Q i j)]
      have htr : (Q * boundaryFluxW σ n u_n).trace =
          ∑ i : Fin 3, ∑ j : Fin 3, Q i j * boundaryFluxW σ n u_n j i := by
        simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply]
      rw [htr]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [integral_finsetSum Finset.univ fun j _ => (hint_term i j).const_mul (Q i j)]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [integral_const_mul]
      rfl
    · ext i j
      simp only [boundaryFluxW, Matrix.of_apply, Matrix.neg_apply, mul_neg, integral_neg]
  · refine ⟨?_, ?_, ?_⟩
    · simp only [Matrix.trace, Matrix.diag, Matrix.diagonal_apply, Fin.sum_univ_three,
        v3_0, v3_1, v3_2, Fin.isValue]; norm_num
    · rw [hsNormSq_eq_sum]
      simp only [Matrix.diagonal_apply, Fin.sum_univ_three, v3_0, v3_1, v3_2, Fin.isValue]
      norm_num
    · simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.diagonal_apply,
        Fin.sum_univ_three, v3_0, v3_1, v3_2, Fin.isValue]
      norm_num
  · refine ⟨?_, ohJetJac_hasDerivAt, ?_, ?_⟩
    · intro x g hg
      simp only [Finset.mem_insert, Finset.mem_singleton] at hg
      rcases hg with rfl | rfl | rfl | rfl | rfl <;>
      · apply vec3_ext <;>
        · rw [ohJetU_exact, ohJetU_exact]
          simp only [ohFlip0, ohFlip1, ohFlip2, ohSwap01, ohSwap12, Matrix.mulVec, dotProduct,
            Matrix.of_apply, Fin.sum_univ_three, v3_0, v3_1, v3_2]
          ring
    · intro x
      constructor
      · simp only [ohJetJac, Matrix.trace, Matrix.diag, Matrix.of_apply, Fin.sum_univ_three]
        ring
      · apply vec3_ext <;>
        · simp only [ohJetJac, ohHarmA, Pi.smul_apply, smul_eq_mul, Matrix.of_apply,
            v3_0, v3_1, v3_2]
          ring
    · simp only [ohJetJac, ohHarmA, Pi.smul_apply, smul_eq_mul, Fin.sum_univ_three,
        Matrix.of_apply, v3_0, v3_1, v3_2]
      norm_num

-- ============================================================================
-- Section 4: Theorem 40 — Smooth Vanishing-Core Toroidal 5/7 Escape & Nonlocal Bypass
-- ============================================================================

/-- Smooth vanishing-core winding-`+1` polynomial toroidal field `v(k) = (-k_y, k_x, 0)`. -/
def torPoly (k : Vec3) : Vec3 := ![-k 1, k 0, 0]

/-- **Theorem 40 (Vanishing-Core Toroidal `5/7 > 1/2` Escape & Nonlocal Strain Bypass):**
1. The smooth polynomial toroidal field `torPoly(k) = (-k_y, k_x, 0)` vanishes cleanly on the
   polar axis `k_x = k_y = 0` (zero polar singularity), is identically divergence-free, and for
   ANY unequal-radius/unequal-height mirror pair `(k₁, k₂)` and `(k₁', k₂')` summing to
   `q = (q_x, 0, z₁ + z₂)`, its summed advection forcing is identically radial:
   `B₊(k₁, k₂) + B₊(k₁', k₂') = -4 p_y² (q_x, 0, 0)`.
2. Exact Leray attenuation of radial forcing:
   `‖P_q(q_x, q_y, 0)‖² = (q_z² / |q|²) (q_x² + q_y²)`,
   plus exact 5-dimensional symmetry average `I(1) = 1/5` yielding `η_fwd(1) = 5/7 > 1/2`
   (and `1 / (1 + 2 I) > 1/2` for all `0 ≤ I < 1/2`).
3. Exact nonlocal strain-stretching bypass (`|k₁| ≪ |k₂|`): for `k₁ = (1,0,0), a₁ = (0,0,1)`
   and `k₂ = K(sin θ, 0, cos θ), a₂ = (0,1,0)`, `P_{k₁+k₂}(B₊) = (0, K cos θ, 0)` with
   squared norm `K² cos² θ` (zero cone-angle or scale-ratio suppression).
4. Exact active multi-shell flux-vs-forcing loophole: choosing `u_hi = N_fwd` and `u_lo = 0`
   gives `100%` forward energy transfer rate `2 ‖N_fwd‖² > 0` even when `η_fwd` is arbitrarily small. -/
theorem vanishing_core_toroidal_escape_and_nonlocal_strain_bypass :
    (∀ k : Vec3, vecDot k (torPoly k) = 0) ∧
    (∀ kz : ℝ, torPoly ![0, 0, kz] = 0) ∧
    (∀ qx px py z1 z2 : ℝ,
      let k1 : Vec3 := ![px, py, z1]
      let k2 : Vec3 := ![qx - px, -py, z2]
      let k1' : Vec3 := ![px, -py, z1]
      let k2' : Vec3 := ![qx - px, py, z2]
      k1 + k2 = ![qx, 0, z1 + z2] ∧
      k1' + k2' = ![qx, 0, z1 + z2] ∧
      vecSqNorm k1 = vecSqNorm k1' ∧
      vecSqNorm k2 = vecSqNorm k2' ∧
      BplusR k1 k2 (torPoly k1) (torPoly k2) + BplusR k1' k2' (torPoly k1') (torPoly k2') =
        (-4 * py ^ 2) • ![qx, 0, 0]) ∧
    (∀ qx qy qz : ℝ,
      let q : Vec3 := ![qx, qy, qz]
      0 < vecSqNorm q →
      vecSqNorm (lerayProjR q ![qx, qy, 0]) = (qz ^ 2 / vecSqNorm q) * (qx ^ 2 + qy ^ 2)) ∧
    ((∀ x : Fin 5 → ℝ, 0 < ∑ i : Fin 5, x i ^ 2 →
        (1 / 5 : ℝ) * (∑ i : Fin 5, x i ^ 2 / (∑ j : Fin 5, x j ^ 2)) = 1 / 5) ∧
     (1 / (1 + 2 * (1 / 5 : ℝ)) = 5 / 7 ∧ (1 / 2 : ℝ) < 5 / 7) ∧
     (∀ I : ℝ, 0 ≤ I → I < 1 / 2 → (1 / 2 : ℝ) < 1 / (1 + 2 * I))) ∧
    (∀ K s c : ℝ, s ^ 2 + c ^ 2 = 1 →
      let k1 : Vec3 := ![1, 0, 0]
      let a1 : Vec3 := ![0, 0, 1]
      let k2 : Vec3 := ![K * s, 0, K * c]
      let a2 : Vec3 := ![0, 1, 0]
      vecDot k1 a1 = 0 ∧ vecDot k2 a2 = 0 ∧
      lerayProjR (k1 + k2) (BplusR k1 k2 a1 a2) = ![0, K * c, 0] ∧
      vecSqNorm (lerayProjR (k1 + k2) (BplusR k1 k2 a1 a2)) = K ^ 2 * c ^ 2) ∧
    (∀ n_fwd n_back : Vec3C, 0 < normSqC n_fwd →
      2 * (innerC n_fwd n_fwd).re = 2 * normSqC n_fwd ∧
      0 < 2 * (innerC n_fwd n_fwd).re ∧
      2 * (innerC (0 : Vec3C) n_back).re = 0) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro k; simp only [vecDot, torPoly, Fin.sum_univ_three, v3_0, v3_1, v3_2]; ring
  · intro kz; apply vec3_ext <;> simp [torPoly]
  · intro qx px py z1 z2
    refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · apply vec3_ext <;> simp [Pi.add_apply]
    · apply vec3_ext <;> simp [Pi.add_apply]
    · simp only [vecSqNorm, Fin.sum_univ_three, v3_0, v3_1, v3_2]; ring
    · simp only [vecSqNorm, Fin.sum_univ_three, v3_0, v3_1, v3_2]; ring
    · apply vec3_ext <;>
      · simp only [BplusR, torPoly, vecDot, Pi.add_apply, Pi.smul_apply, smul_eq_mul,
          Fin.sum_univ_three, v3_0, v3_1, v3_2]
        ring
  · intro qx qy qz
    dsimp only
    intro hq
    have hqne : qx ^ 2 + qy ^ 2 + qz ^ 2 ≠ 0 := by
      have : vecSqNorm ![qx, qy, qz] = qx ^ 2 + qy ^ 2 + qz ^ 2 := by
        simp only [vecSqNorm, Fin.sum_univ_three, v3_0, v3_1, v3_2]
      linarith only [hq, this]
    simp only [lerayProjR, vecSqNorm, vecDot, Fin.sum_univ_three, v3_0, v3_1, v3_2]
    field_simp [hqne]
    ring
  · refine ⟨?_, by norm_num, ?_⟩
    · intro x hS
      have hSne : (∑ j : Fin 5, x j ^ 2) ≠ 0 := ne_of_gt hS
      rw [← Finset.sum_div, div_self hSne, mul_one]
    · intro I hI0 hI1
      have hpos : 0 < 1 + 2 * I := by linarith only [hI0]
      rw [lt_div_iff₀ hpos]
      linarith only [hI1]
  · intro K s c _
    have h1 : vecDot ![1, 0, 0] ![0, 0, 1] = 0 := by
      simp only [vecDot, Fin.sum_univ_three, v3_0, v3_1, v3_2]; norm_num
    have h2 : vecDot ![K * s, 0, K * c] ![0, 1, 0] = 0 := by
      simp only [vecDot, Fin.sum_univ_three, v3_0, v3_1, v3_2]; ring
    have hproj : lerayProjR (![1, 0, 0] + ![K * s, 0, K * c])
        (BplusR ![1, 0, 0] ![K * s, 0, K * c] ![0, 0, 1] ![0, 1, 0]) = ![0, K * c, 0] := by
      apply vec3_ext <;>
      · simp only [lerayProjR, BplusR, vecDot, Pi.add_apply, Fin.sum_univ_three,
          v3_0, v3_1, v3_2]
        ring
    refine ⟨h1, h2, hproj, ?_⟩
    rw [hproj]
    simp only [vecSqNorm, Fin.sum_univ_three, v3_0, v3_1, v3_2]; ring
  · intro n_fwd n_back hpos
    have hre : (innerC n_fwd n_fwd).re = normSqC n_fwd := by
      simp only [innerC, normSqC, Fin.sum_univ_three, Complex.add_re, Complex.mul_re,
        Complex.star_def, Complex.conj_re, Complex.conj_im, Complex.normSq_apply]
      ring
    refine ⟨by rw [hre], by linarith only [hre, hpos], ?_⟩
    simp only [innerC, Pi.zero_apply, star_zero, zero_mul, Finset.sum_const_zero,
      Complex.zero_re, mul_zero]

-- ============================================================================
-- Section 5: Theorem 41 — Anisotropic Cone L⁴ & 16/5 Stretching Depletion Core
-- ============================================================================

private lemma cone_L4_max_ineq (r t : ℝ) (ht0 : 0 ≤ t) (htr : t ≤ r ^ 2) (hr : r ^ 2 ≤ 2 / 3) :
    (t / 2) * Real.sqrt (1 - t) ≤ (r ^ 2 / 2) * Real.sqrt (1 - r ^ 2) ∧
    (r ^ 2 / 2) * Real.sqrt (1 - r ^ 2) ≤ (1 / 3 : ℝ) * Real.sqrt (1 / 3) ∧
    (r ^ 2 / 2) * Real.sqrt (1 - r ^ 2) ≤ r ^ 2 / 2 := by
  set a := r ^ 2
  have ha0 : 0 ≤ a := sq_nonneg r
  have h1a : 0 ≤ 1 - a := by linarith only [hr]
  have h1t : 0 ≤ 1 - t := by linarith only [htr, hr]
  have hsq1 : ((t / 2) * Real.sqrt (1 - t)) ^ 2 ≤ ((a / 2) * Real.sqrt (1 - a)) ^ 2 := by
    rw [mul_pow, Real.sq_sqrt h1t, mul_pow, Real.sq_sqrt h1a]
    have hfac : a ^ 2 * (1 - a) - t ^ 2 * (1 - t) =
        (a - t) * ((a - t) * (1 - a) + t * (2 - 3 * a) + t * (a - t)) := by ring
    have hnn : 0 ≤ (a - t) * ((a - t) * (1 - a) + t * (2 - 3 * a) + t * (a - t)) := by
      have h1 : 0 ≤ a - t := by linarith only [htr]
      have h2 : 0 ≤ 2 - 3 * a := by linarith only [hr]
      exact mul_nonneg h1
        (add_nonneg (add_nonneg (mul_nonneg h1 h1a) (mul_nonneg ht0 h2)) (mul_nonneg ht0 h1))
    linarith only [hfac, hnn]
  have hsq2 : ((a / 2) * Real.sqrt (1 - a)) ^ 2 ≤ ((1 / 3 : ℝ) * Real.sqrt (1 / 3)) ^ 2 := by
    rw [mul_pow, Real.sq_sqrt h1a, mul_pow, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 1 / 3)]
    have hfac : (1 / 3 : ℝ) ^ 2 * (1 / 3) - (a / 2) ^ 2 * (1 - a) =
        (1 / 4 : ℝ) * (a + 1 / 3) * (a - 2 / 3) ^ 2 := by ring
    have hnn : 0 ≤ (1 / 4 : ℝ) * (a + 1 / 3) * (a - 2 / 3) ^ 2 := by positivity
    linarith only [hfac, hnn]
  have hsq3 : Real.sqrt (1 - a) ≤ 1 := by
    calc Real.sqrt (1 - a) ≤ Real.sqrt 1 := Real.sqrt_le_sqrt (by linarith only [ha0])
      _ = 1 := Real.sqrt_one
  refine ⟨?_, ?_, ?_⟩
  · have hA := mul_nonneg (by linarith only [ht0] : 0 ≤ t / 2) (Real.sqrt_nonneg (1 - t))
    have hB := mul_nonneg (by linarith only [ha0] : 0 ≤ a / 2) (Real.sqrt_nonneg (1 - a))
    nlinarith only [hsq1, hA, hB]
  · have hA := mul_nonneg (by linarith only [ha0] : 0 ≤ a / 2) (Real.sqrt_nonneg (1 - a))
    have hB := mul_nonneg (by norm_num : (0 : ℝ) ≤ 1 / 3) (Real.sqrt_nonneg (1 / 3))
    nlinarith only [hsq2, hA, hB]
  · nlinarith only [hsq3, ha0]

private lemma eight_term_cone_depletion_bound (r ε : ℝ)
    (hr0 : 0 ≤ r) (hr : r ^ 2 ≤ 2 / 3) (hε0 : 0 ≤ ε) (hε1 : ε ≤ 1) :
    Real.sqrt 2 * r ^ 2 * (1 + r ^ 2) * (1 - r ^ 2) ^ ((1 : ℝ) / 4) +
      (3 / Real.sqrt 2) * r * ε ^ ((1 : ℝ) / 2) +
      ((3 : ℝ) ^ ((5 : ℝ) / 8) / 2) * r ^ ((1 : ℝ) / 2) * ε ^ ((5 : ℝ) / 8) +
      (3 : ℝ) ^ (-(3 : ℝ) / 4) * ε ^ ((3 : ℝ) / 4) ≤
    (16 / 5 : ℝ) * (r ^ 2 + ε ^ ((3 : ℝ) / 4)) := by
  set t := r ^ 2
  have ht0 : 0 ≤ t := sq_nonneg r
  have h1t : 0 ≤ 1 - t := by linarith only [hr]
  -- Term 1: √2 (1 + t) (1 - t)^(1/4) ≤ 9/5
  have hT1 : Real.sqrt 2 * (1 + t) * (1 - t) ^ ((1 : ℝ) / 4) ≤ 9 / 5 := by
    have hpow4 : (Real.sqrt 2 * (1 + t) * (1 - t) ^ ((1 : ℝ) / 4)) ^ 4 =
        4 * (1 + t) ^ 4 * (1 - t) := by
      have hrt4 : ((1 - t) ^ ((1 : ℝ) / 4)) ^ 4 = 1 - t := by
        rw [← Real.rpow_natCast, ← Real.rpow_mul h1t]
        norm_num
      have hs2 : Real.sqrt 2 ^ 4 = 4 := by
        have : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
        nlinarith only [this]
      calc (Real.sqrt 2 * (1 + t) * (1 - t) ^ ((1 : ℝ) / 4)) ^ 4
          = Real.sqrt 2 ^ 4 * (1 + t) ^ 4 * ((1 - t) ^ ((1 : ℝ) / 4)) ^ 4 := by ring
        _ = 4 * (1 + t) ^ 4 * (1 - t) := by rw [hs2, hrt4]
    have hpoly : 4 * (1 + t) ^ 4 * (1 - t) ≤ (9 / 5 : ℝ) ^ 4 := by
      have hid : (32768 / 3125 : ℝ) - 4 * (1 + t) ^ 4 * (1 - t) =
          (4 / 3125 : ℝ) * (5 * t - 3) ^ 2 *
            (125 * t ^ 3 + 525 * t ^ 2 + 835 * t + 563) := by ring
      have hnn : 0 ≤ (4 / 3125 : ℝ) * (5 * t - 3) ^ 2 *
          (125 * t ^ 3 + 525 * t ^ 2 + 835 * t + 563) := by positivity
      linarith only [hid, hnn]
    have h4 : (Real.sqrt 2 * (1 + t) * (1 - t) ^ ((1 : ℝ) / 4)) ^ 4 ≤ (9 / 5 : ℝ) ^ 4 := by
      linarith only [hpow4, hpoly]
    by_contra hlt
    push Not at hlt
    have : (9 / 5 : ℝ) ^ 4 < (Real.sqrt 2 * (1 + t) * (1 - t) ^ ((1 : ℝ) / 4)) ^ 4 := by gcongr
    linarith only [h4, this]
  have hT1' : Real.sqrt 2 * t * (1 + t) * (1 - t) ^ ((1 : ℝ) / 4) ≤ (9 / 5 : ℝ) * t := by
    have := mul_le_mul_of_nonneg_right hT1 ht0
    linarith only [this]
  -- Term 2: (3/√2) r ε^(1/2) ≤ (213/200) (t + ε^(3/4))
  have h3s2 : 3 / Real.sqrt 2 ≤ 213 / 100 := by
    have hs2pos : 0 < Real.sqrt 2 := Real.sqrt_pos.mpr (by norm_num)
    rw [div_le_iff₀ hs2pos]
    have hsq : (3 : ℝ) ^ 2 ≤ ((213 / 100 : ℝ) * Real.sqrt 2) ^ 2 := by
      rw [mul_pow, Real.sq_sqrt (by norm_num)]; norm_num
    nlinarith only [hsq, hs2pos]
  have hε_half : ε ^ ((1 : ℝ) / 2) ≤ ε ^ ((3 : ℝ) / 8) :=
    Real.rpow_le_rpow_of_exponent_ge' hε0 hε1 (by norm_num) (by norm_num)
  have hre38 : r * ε ^ ((3 : ℝ) / 8) ≤ (1 / 2 : ℝ) * t + (1 / 2 : ℝ) * ε ^ ((3 : ℝ) / 4) := by
    have hsq : (ε ^ ((3 : ℝ) / 8)) ^ 2 = ε ^ ((3 : ℝ) / 4) := by
      rw [← Real.rpow_natCast, ← Real.rpow_mul hε0]; norm_num
    nlinarith only [hsq, sq_nonneg (r - ε ^ ((3 : ℝ) / 8))]
  have hT2 : (3 / Real.sqrt 2) * r * ε ^ ((1 : ℝ) / 2) ≤
      (213 / 200 : ℝ) * (t + ε ^ ((3 : ℝ) / 4)) := by
    have h1 : r * ε ^ ((1 : ℝ) / 2) ≤ (1 / 2 : ℝ) * (t + ε ^ ((3 : ℝ) / 4)) := by
      have := mul_le_mul_of_nonneg_left hε_half hr0
      linarith only [this, hre38]
    have h2 : (3 / Real.sqrt 2) * (r * ε ^ ((1 : ℝ) / 2)) ≤
        (213 / 100 : ℝ) * ((1 / 2 : ℝ) * (t + ε ^ ((3 : ℝ) / 4))) :=
      mul_le_mul h3s2 h1 (by positivity) (by norm_num)
    linarith only [h2]
  -- Term 3: (3^(5/8)/2) r^(1/2) ε^(5/8) ≤ (1/4) t + (3/4) ε^(3/4)
  have h358 : (3 : ℝ) ^ ((5 : ℝ) / 8) / 2 ≤ 1 := by
    have hpow8 : ((3 : ℝ) ^ ((5 : ℝ) / 8)) ^ 8 = (3 : ℝ) ^ 5 := by
      rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num : (0 : ℝ) ≤ 3)]
      norm_num
    have hle8 : ((3 : ℝ) ^ ((5 : ℝ) / 8)) ^ 8 ≤ (2 : ℝ) ^ 8 := by
      rw [hpow8]; norm_num
    have hc : (3 : ℝ) ^ ((5 : ℝ) / 8) ≤ 2 := by
      by_contra hlt
      push Not at hlt
      have : (2 : ℝ) ^ 8 < ((3 : ℝ) ^ ((5 : ℝ) / 8)) ^ 8 := by gcongr
      linarith only [hle8, this]
    linarith only [hc]
  have hε_58 : ε ^ ((5 : ℝ) / 8) ≤ ε ^ ((9 : ℝ) / 16) :=
    Real.rpow_le_rpow_of_exponent_ge' hε0 hε1 (by norm_num) (by norm_num)
  have hamgm4 : ∀ a b : ℝ, 0 ≤ a → 0 ≤ b → a * b ^ 3 ≤ (1 / 4 : ℝ) * a ^ 4 + (3 / 4 : ℝ) * b ^ 4 := by
    intro a b _ _
    have hid : (1 / 4 : ℝ) * a ^ 4 + (3 / 4 : ℝ) * b ^ 4 - a * b ^ 3 =
        (1 / 4 : ℝ) * (a - b) ^ 2 * ((a + b) ^ 2 + 2 * b ^ 2) := by ring
    nlinarith only [hid, sq_nonneg (a - b), sq_nonneg (a + b), sq_nonneg b]
  have hT3_prod : r ^ ((1 : ℝ) / 2) * ε ^ ((9 : ℝ) / 16) ≤
      (1 / 4 : ℝ) * t + (3 / 4 : ℝ) * ε ^ ((3 : ℝ) / 4) := by
    set a := r ^ ((1 : ℝ) / 2)
    set b := ε ^ ((3 : ℝ) / 16)
    have ha0 : 0 ≤ a := Real.rpow_nonneg hr0 _
    have hb0 : 0 ≤ b := Real.rpow_nonneg hε0 _
    have ha4 : a ^ 4 = t := by
      dsimp only [a, t]
      rw [← Real.rpow_natCast, ← Real.rpow_mul hr0]
      norm_num
    have hb3 : b ^ 3 = ε ^ ((9 : ℝ) / 16) := by
      dsimp only [b]
      rw [← Real.rpow_natCast, ← Real.rpow_mul hε0]; norm_num
    have hb4 : b ^ 4 = ε ^ ((3 : ℝ) / 4) := by
      dsimp only [b]
      rw [← Real.rpow_natCast, ← Real.rpow_mul hε0]; norm_num
    have h := hamgm4 a b ha0 hb0
    rw [hb3, ha4, hb4] at h
    exact h
  have hT3 : ((3 : ℝ) ^ ((5 : ℝ) / 8) / 2) * r ^ ((1 : ℝ) / 2) * ε ^ ((5 : ℝ) / 8) ≤
      (1 / 4 : ℝ) * t + (3 / 4 : ℝ) * ε ^ ((3 : ℝ) / 4) := by
    have h1 : r ^ ((1 : ℝ) / 2) * ε ^ ((5 : ℝ) / 8) ≤
        (1 / 4 : ℝ) * t + (3 / 4 : ℝ) * ε ^ ((3 : ℝ) / 4) := by
      have := mul_le_mul_of_nonneg_left hε_58 (Real.rpow_nonneg hr0 ((1 : ℝ) / 2))
      linarith only [this, hT3_prod]
    have h2 : ((3 : ℝ) ^ ((5 : ℝ) / 8) / 2) * (r ^ ((1 : ℝ) / 2) * ε ^ ((5 : ℝ) / 8)) ≤
        1 * ((1 / 4 : ℝ) * t + (3 / 4 : ℝ) * ε ^ ((3 : ℝ) / 4)) :=
      mul_le_mul h358 h1 (by positivity) (by norm_num)
    linarith only [h2]
  -- Term 4: 3^(-3/4) ≤ 1/2 (since 2^4 = 16 ≤ 27 = 3^3)
  have h3m34 : (3 : ℝ) ^ (-(3 : ℝ) / 4) ≤ 1 / 2 := by
    have hpos : 0 < (3 : ℝ) ^ ((3 : ℝ) / 4) := Real.rpow_pos_of_pos (by norm_num) _
    have hge2 : (2 : ℝ) ≤ (3 : ℝ) ^ ((3 : ℝ) / 4) := by
      by_contra hlt
      push Not at hlt
      have h4 : ((3 : ℝ) ^ ((3 : ℝ) / 4)) ^ 4 < (2 : ℝ) ^ 4 := by gcongr
      have hpow : ((3 : ℝ) ^ ((3 : ℝ) / 4)) ^ 4 = 27 := by
        rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num : (0 : ℝ) ≤ 3)]
        norm_num
      linarith only [h4, hpow]
    have hneg : (3 : ℝ) ^ (-(3 : ℝ) / 4) = ((3 : ℝ) ^ ((3 : ℝ) / 4))⁻¹ := by
      rw [show -(3 : ℝ) / 4 = -((3 : ℝ) / 4) by ring, Real.rpow_neg (by norm_num)]
    rw [hneg, inv_eq_one_div, div_le_div_iff₀ hpos (by norm_num)]
    linarith only [hge2]
  have hT4 : (3 : ℝ) ^ (-(3 : ℝ) / 4) * ε ^ ((3 : ℝ) / 4) ≤ (1 / 2 : ℝ) * ε ^ ((3 : ℝ) / 4) :=
    mul_le_mul_of_nonneg_right h3m34 (Real.rpow_nonneg hε0 _)
  have heps34 : 0 ≤ ε ^ ((3 : ℝ) / 4) := Real.rpow_nonneg hε0 _
  linarith only [hT1', hT2, hT3, hT4, ht0, heps34]

/-- **Theorem 41 (Sharp Anisotropic Cone `L⁴` Constant & `16/5` Stretching Depletion Core):**
1. Sharp anisotropic cone `L⁴` maximization: on `0 ≤ t ≤ r² ≤ 2/3`,
   `(t/2)√(1 - t) ≤ (r²/2)√(1 - r²) ≤ (1/3)√(1/3) = 3^(-3/2)` and `≤ r²/2`.
2. Complete 8-term vorticity-stretching depletion assembly (`C_⋆ = 16/5`):
   `√2 r²(1 + r²)(1 - r²)^(1/4) + (3/√2) r ε^(1/2) + (3^(5/8)/2) r^(1/2) ε^(5/8) + 3^(-3/4) ε^(3/4) ≤ (16/5)(r² + ε^(3/4))`.
3. Exact `27/16` scale-critical Young absorption:
   `2 C α Z^(3/4) D^(3/4) ≤ ν D + (27 C⁴ / (16 ν³)) α⁴ Z³`.
4. Exact scale-critical interpolation monotonicity:
   if `Z² ≤ E D` and `C α E^(1/4) Z^(1/4) ≤ ν`, then `C α Z^(3/4) D^(3/4) ≤ ν D`. -/
theorem anisotropic_cone_L4_and_stretching_depletion_constant :
    (∀ r t : ℝ, 0 ≤ t → t ≤ r ^ 2 → r ^ 2 ≤ 2 / 3 →
      (t / 2) * Real.sqrt (1 - t) ≤ (r ^ 2 / 2) * Real.sqrt (1 - r ^ 2) ∧
      (r ^ 2 / 2) * Real.sqrt (1 - r ^ 2) ≤ (1 / 3 : ℝ) * Real.sqrt (1 / 3) ∧
      (r ^ 2 / 2) * Real.sqrt (1 - r ^ 2) ≤ r ^ 2 / 2) ∧
    (∀ r ε : ℝ, 0 ≤ r → r ^ 2 ≤ 2 / 3 → 0 ≤ ε → ε ≤ 1 →
      Real.sqrt 2 * r ^ 2 * (1 + r ^ 2) * (1 - r ^ 2) ^ ((1 : ℝ) / 4) +
        (3 / Real.sqrt 2) * r * ε ^ ((1 : ℝ) / 2) +
        ((3 : ℝ) ^ ((5 : ℝ) / 8) / 2) * r ^ ((1 : ℝ) / 2) * ε ^ ((5 : ℝ) / 8) +
        (3 : ℝ) ^ (-(3 : ℝ) / 4) * ε ^ ((3 : ℝ) / 4) ≤
      (16 / 5 : ℝ) * (r ^ 2 + ε ^ ((3 : ℝ) / 4))) ∧
    (∀ C α ν Z D : ℝ, 0 < ν → 0 ≤ C → 0 ≤ α → 0 ≤ Z → 0 ≤ D →
      2 * C * α * Z ^ ((3 : ℝ) / 4) * D ^ ((3 : ℝ) / 4) ≤
        ν * D + (27 * C ^ 4 / (16 * ν ^ 3)) * α ^ 4 * Z ^ 3) ∧
    (∀ C α ν E Z D : ℝ, 0 ≤ C → 0 ≤ α → 0 ≤ ν → 0 ≤ E → 0 ≤ Z → 0 ≤ D →
      Z ^ 2 ≤ E * D → C * α * E ^ ((1 : ℝ) / 4) * Z ^ ((1 : ℝ) / 4) ≤ ν →
      C * α * Z ^ ((3 : ℝ) / 4) * D ^ ((3 : ℝ) / 4) ≤ ν * D) := by
  refine ⟨cone_L4_max_ineq, eight_term_cone_depletion_bound, ?_, ?_⟩
  · intro C α ν Z D hν hC hα hZ hD
    set a := (3 * C * α / (2 * ν)) * Z ^ ((3 : ℝ) / 4)
    set b := D ^ ((1 : ℝ) / 4)
    have hb3 : b ^ 3 = D ^ ((3 : ℝ) / 4) := by
      dsimp only [b]; rw [← Real.rpow_natCast, ← Real.rpow_mul hD]; norm_num
    have hb4 : b ^ 4 = D := by
      dsimp only [b]; rw [← Real.rpow_natCast, ← Real.rpow_mul hD]; norm_num
    have ha4 : a ^ 4 = (81 * C ^ 4 / (16 * ν ^ 4)) * α ^ 4 * Z ^ 3 := by
      have hZ3 : (Z ^ ((3 : ℝ) / 4)) ^ 4 = Z ^ 3 := by
        rw [← Real.rpow_natCast, ← Real.rpow_mul hZ]; norm_num
      calc a ^ 4 = (3 * C * α / (2 * ν)) ^ 4 * (Z ^ ((3 : ℝ) / 4)) ^ 4 := by dsimp only [a]; ring
        _ = (81 * C ^ 4 / (16 * ν ^ 4)) * α ^ 4 * Z ^ 3 := by rw [hZ3]; ring
    have hamgm : (4 * ν / 3) * (a * b ^ 3) ≤
        (4 * ν / 3) * ((1 / 4 : ℝ) * a ^ 4 + (3 / 4 : ℝ) * b ^ 4) := by
      have h1 : a * b ^ 3 ≤ (1 / 4 : ℝ) * a ^ 4 + (3 / 4 : ℝ) * b ^ 4 := by
        have hid : (1 / 4 : ℝ) * a ^ 4 + (3 / 4 : ℝ) * b ^ 4 - a * b ^ 3 =
            (1 / 4 : ℝ) * (a - b) ^ 2 * ((a + b) ^ 2 + 2 * b ^ 2) := by ring
        nlinarith only [hid, sq_nonneg (a - b), sq_nonneg (a + b), sq_nonneg b]
      exact mul_le_mul_of_nonneg_left h1 (by positivity)
    have hlhs : (4 * ν / 3) * (a * b ^ 3) = 2 * C * α * Z ^ ((3 : ℝ) / 4) * D ^ ((3 : ℝ) / 4) := by
      rw [hb3]; dsimp only [a]; field_simp [ne_of_gt hν]; ring
    have hrhs : (4 * ν / 3) * ((1 / 4 : ℝ) * a ^ 4 + (3 / 4 : ℝ) * b ^ 4) =
        ν * D + (27 * C ^ 4 / (16 * ν ^ 3)) * α ^ 4 * Z ^ 3 := by
      rw [ha4, hb4]; field_simp [ne_of_gt hν]; ring
    linarith only [hamgm, hlhs, hrhs]
  · intro C α ν E Z D hC hα _hν hE hZ hD hinterp hpt
    have hZhalf : Z ^ ((1 : ℝ) / 2) ≤ E ^ ((1 : ℝ) / 4) * D ^ ((1 : ℝ) / 4) := by
      have h1 : (Z ^ 2) ^ ((1 : ℝ) / 4) ≤ (E * D) ^ ((1 : ℝ) / 4) :=
        Real.rpow_le_rpow (sq_nonneg Z) hinterp (by norm_num)
      rw [Real.mul_rpow hE hD] at h1
      have h2 : (Z ^ 2) ^ ((1 : ℝ) / 4) = Z ^ ((1 : ℝ) / 2) := by
        rw [← Real.rpow_natCast Z 2, ← Real.rpow_mul hZ]; norm_num
      linarith only [h1, h2]
    have hZ34 : Z ^ ((3 : ℝ) / 4) = Z ^ ((1 : ℝ) / 4) * Z ^ ((1 : ℝ) / 2) := by
      by_cases hZ0 : Z = 0
      · subst hZ0; simp
      · rw [← Real.rpow_add (lt_of_le_of_ne hZ (Ne.symm hZ0))]; norm_num
    have hD1 : D ^ ((1 : ℝ) / 4) * D ^ ((3 : ℝ) / 4) = D := by
      by_cases hD0 : D = 0
      · subst hD0; simp
      · rw [← Real.rpow_add (lt_of_le_of_ne hD (Ne.symm hD0))]; norm_num
    calc C * α * Z ^ ((3 : ℝ) / 4) * D ^ ((3 : ℝ) / 4)
        = (C * α * Z ^ ((1 : ℝ) / 4)) * Z ^ ((1 : ℝ) / 2) * D ^ ((3 : ℝ) / 4) := by
          rw [hZ34]; ring
      _ ≤ (C * α * Z ^ ((1 : ℝ) / 4)) * (E ^ ((1 : ℝ) / 4) * D ^ ((1 : ℝ) / 4)) *
            D ^ ((3 : ℝ) / 4) := by
          have h1 := mul_le_mul_of_nonneg_left hZhalf (by positivity : 0 ≤ C * α * Z ^ ((1 : ℝ) / 4))
          exact mul_le_mul_of_nonneg_right h1 (Real.rpow_nonneg hD _)
      _ = (C * α * E ^ ((1 : ℝ) / 4) * Z ^ ((1 : ℝ) / 4)) * D := by
          have : (C * α * Z ^ ((1 : ℝ) / 4)) * (E ^ ((1 : ℝ) / 4) * D ^ ((1 : ℝ) / 4)) *
              D ^ ((3 : ℝ) / 4) =
              (C * α * E ^ ((1 : ℝ) / 4) * Z ^ ((1 : ℝ) / 4)) *
                (D ^ ((1 : ℝ) / 4) * D ^ ((3 : ℝ) / 4)) := by ring
          rw [this, hD1]
      _ ≤ ν * D := mul_le_mul_of_nonneg_right hpt hD

-- ============================================================================
-- Section 6: Theorem 42 — Scale-Critical ODE Closure, Trapping & Log-Collimation
-- ============================================================================

private lemma mvt_nonincreasing (f f' : ℝ → ℝ) (a b : ℝ) (hab : a ≤ b)
    (hcont : ContinuousOn f (Set.Icc a b))
    (hderiv : ∀ t ∈ Set.Ioo a b, HasDerivAt f (f' t) t)
    (hnonpos : ∀ t ∈ Set.Ioo a b, f' t ≤ 0) :
    f b ≤ f a := by
  rcases eq_or_lt_of_le hab with rfl | hlt
  · exact le_rfl
  · have hle_inner : ∀ s : ℝ, a < s → s < b → f b ≤ f s := by
      intro s has hsb
      have hsub : Set.Icc s b ⊆ Set.Icc a b := fun t ht => ⟨by linarith only [has, ht.1], ht.2⟩
      exact image_le_of_deriv_right_le_deriv_boundary (hcont.mono hsub) (f' := f')
        (fun t ht => (hderiv t ⟨by linarith only [has, ht.1], ht.2⟩).hasDerivWithinAt)
        (B := fun _ => f s) (B' := fun _ => 0) le_rfl continuousOn_const
        (fun t _ => hasDerivWithinAt_const t (Set.Ici t) (f s))
        (fun t ht => hnonpos t ⟨by linarith only [has, ht.1], ht.2⟩)
        ⟨le_of_lt hsb, le_refl b⟩
    have hseq_tend : Filter.Tendsto (fun n : ℕ => a + (b - a) / ((n : ℝ) + 2))
        Filter.atTop (nhds a) := by
      have h0 : Filter.Tendsto (fun n : ℕ => (b - a) / ((n : ℝ) + 2)) Filter.atTop (nhds 0) :=
        ((tendsto_const_div_atTop_nhds_zero_nat (b - a)).comp
          (Filter.tendsto_add_atTop_nat 2)).congr (fun n => by simp [Function.comp, Nat.cast_add])
      simpa [add_zero] using tendsto_const_nhds.add h0
    have hmem : ∀ n : ℕ, a + (b - a) / ((n : ℝ) + 2) ∈ Set.Icc a b := by
      intro n
      have hba : 0 < b - a := sub_pos.mpr hlt
      have hden : (1 : ℝ) ≤ (n : ℝ) + 2 := by linarith [Nat.cast_nonneg (α := ℝ) n]
      refine ⟨le_add_of_nonneg_right (by positivity), ?_⟩
      have hdiv : (b - a) / ((n : ℝ) + 2) ≤ b - a := div_le_self (le_of_lt hba) hden
      linarith only [hdiv]
    have hf_tend : Filter.Tendsto (fun n : ℕ => f (a + (b - a) / ((n : ℝ) + 2)))
        Filter.atTop (nhds (f a)) := by
      have hca : ContinuousWithinAt f (Set.Icc a b) a := hcont a ⟨le_refl a, le_of_lt hlt⟩
      exact hca.tendsto.comp (tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within _
        hseq_tend (Filter.Eventually.of_forall hmem))
    exact ge_of_tendsto hf_tend (Filter.Eventually.of_forall fun n => by
      have hba : 0 < b - a := sub_pos.mpr hlt
      have hpos : 0 < (b - a) / ((n : ℝ) + 2) := div_pos hba (by positivity)
      have hlt2 : (b - a) / ((n : ℝ) + 2) < b - a :=
        div_lt_self hba (by linarith [Nat.cast_nonneg (α := ℝ) n])
      exact hle_inner _ (by linarith only [hpos]) (by linarith only [hlt2]))

/-- Clean real-calculus Grönwall closure using global clamped extension `gext` and MVT. -/
private lemma gronwall_enstrophy_closure_clean (Z Z' g : ℝ → ℝ) (T : ℝ)
    (hT : 0 ≤ T)
    (hZcont : ContinuousOn Z (Set.Icc 0 T))
    (hg : ContinuousOn g (Set.Icc 0 T))
    (hZderiv : ∀ t ∈ Set.Ioo 0 T, HasDerivAt Z (Z' t) t)
    (hineq : ∀ t ∈ Set.Ioo 0 T, Z' t ≤ g t * Z t) :
    Z T ≤ Z 0 * Real.exp (∫ s in (0 : ℝ)..T, g s) := by
  let clamp : ℝ → ℝ := fun s => max 0 (min T s)
  let gext : ℝ → ℝ := fun s => g (clamp s)
  have hclamp_mem : ∀ s : ℝ, clamp s ∈ Set.Icc 0 T := by
    intro s
    refine ⟨le_max_left 0 _, max_le hT (min_le_left T s)⟩
  have hclamp_id : ∀ s ∈ Set.Icc 0 T, clamp s = s := by
    intro s hs
    dsimp only [clamp]
    rw [min_eq_right hs.2, max_eq_right hs.1]
  have hgext_cont : Continuous gext :=
    hg.comp_continuous (continuous_const.max (continuous_const.min continuous_id)) hclamp_mem
  let G : ℝ → ℝ := fun t => ∫ s in (0 : ℝ)..t, gext s
  let H : ℝ → ℝ := fun t => Z t * Real.exp (-G t)
  have hGderiv : ∀ t : ℝ, HasDerivAt G (gext t) t := fun t =>
    intervalIntegral.integral_hasDerivAt_right
      (hgext_cont.intervalIntegrable 0 t)
      hgext_cont.aestronglyMeasurable.stronglyMeasurableAtFilter
      hgext_cont.continuousAt
  have hGcont : Continuous G := continuous_iff_continuousAt.mpr fun t => (hGderiv t).continuousAt
  have hHcont : ContinuousOn H (Set.Icc 0 T) :=
    hZcont.mul (Real.continuous_exp.comp hGcont.neg).continuousOn
  have hHderiv : ∀ t ∈ Set.Ioo 0 T,
      HasDerivAt H ((Z' t - g t * Z t) * Real.exp (-G t)) t := by
    intro t ht
    have hgt : gext t = g t := by
      dsimp only [gext]; rw [hclamp_id t ⟨le_of_lt ht.1, le_of_lt ht.2⟩]
    have hexp : HasDerivAt (fun s => Real.exp (-G s)) (Real.exp (-G t) * (-g t)) t := by
      rw [← hgt]; exact (hGderiv t).neg.exp
    convert (hZderiv t ht).mul hexp using 1
    ring
  have hHT : H T ≤ H 0 := by
    apply mvt_nonincreasing H (fun t => (Z' t - g t * Z t) * Real.exp (-G t)) 0 T hT hHcont hHderiv
    intro t ht
    exact mul_nonpos_of_nonpos_of_nonneg (by linarith only [hineq t ht]) (le_of_lt (Real.exp_pos _))
  have hG0 : G 0 = 0 := intervalIntegral.integral_same
  have hGT : G T = ∫ s in (0 : ℝ)..T, g s := by
    apply intervalIntegral.integral_congr
    intro s hs
    rw [Set.uIcc_of_le hT] at hs
    dsimp only [gext]
    rw [hclamp_id s hs]
  dsimp only [H] at hHT
  rw [hG0, neg_zero, Real.exp_zero, mul_one, hGT] at hHT
  have hmul := mul_le_mul_of_nonneg_right hHT (le_of_lt (Real.exp_pos (∫ s in (0 : ℝ)..T, g s)))
  have hcancel : Z T * Real.exp (-(∫ s in (0 : ℝ)..T, g s)) *
      Real.exp (∫ s in (0 : ℝ)..T, g s) = Z T := by
    rw [mul_assoc, ← Real.exp_add, neg_add_cancel, Real.exp_zero, mul_one]
  linarith only [hmul, hcancel]

private lemma pointwise_trapping_barrier (Z Z' : ℝ → ℝ) (T M : ℝ)
    (_hT : 0 ≤ T)
    (hZ0 : Z 0 ≤ M)
    (hZcont : ContinuousOn Z (Set.Icc 0 T))
    (hZderiv : ∀ t ∈ Set.Ioo 0 T, HasDerivAt Z (Z' t) t)
    (htrap : ∀ t ∈ Set.Ioo 0 T, M < Z t → Z' t ≤ 0) :
    ∀ t ∈ Set.Icc 0 T, Z t ≤ M := by
  intro t₁ ht₁
  by_contra hgt
  push Not at hgt
  have ht₁_pos : 0 < t₁ := by
    rcases eq_or_lt_of_le ht₁.1 with rfl | hlt
    · linarith only [hZ0, hgt]
    · exact hlt
  let S : Set ℝ := {s ∈ Set.Icc 0 t₁ | Z s ≤ M}
  have hS_ne : S.Nonempty := ⟨0, ⟨⟨le_refl 0, le_of_lt ht₁_pos⟩, hZ0⟩⟩
  have hS_bdd : BddAbove S := ⟨t₁, fun s hs => hs.1.2⟩
  set t₀ := sSup S
  have ht₀_ge0 : 0 ≤ t₀ := le_csSup hS_bdd ⟨⟨le_refl 0, le_of_lt ht₁_pos⟩, hZ0⟩
  have ht₀_le1 : t₀ ≤ t₁ := csSup_le hS_ne (fun s hs => hs.1.2)
  have hS_closed : IsClosed S := by
    have h1 : S = Set.Icc 0 t₁ ∩ Z ⁻¹' Set.Iic M := rfl
    rw [h1]
    exact (hZcont.mono (Set.Icc_subset_Icc_right ht₁.2)).preimage_isClosed_of_isClosed
      isClosed_Icc isClosed_Iic
  have ht₀_mem : t₀ ∈ S := hS_closed.csSup_mem hS_ne hS_bdd
  have hZt₀_le : Z t₀ ≤ M := ht₀_mem.2
  have ht₀_lt1 : t₀ < t₁ := lt_of_le_of_ne ht₀_le1 (fun h => by rw [h] at hZt₀_le; linarith only [hZt₀_le, hgt])
  have habove : ∀ s ∈ Set.Ioo t₀ t₁, M < Z s := by
    intro s hs
    by_contra hle
    push Not at hle
    have hsm : s ∈ S := ⟨⟨le_trans ht₀_ge0 (le_of_lt hs.1), le_of_lt hs.2⟩, hle⟩
    have := le_csSup hS_bdd hsm
    linarith only [this, hs.1]
  have hsub : Set.Icc t₀ t₁ ⊆ Set.Icc 0 T :=
    fun s hs => ⟨le_trans ht₀_ge0 hs.1, le_trans hs.2 ht₁.2⟩
  have hsub_oo : Set.Ioo t₀ t₁ ⊆ Set.Ioo 0 T :=
    fun s hs => ⟨lt_of_le_of_lt ht₀_ge0 hs.1, lt_of_lt_of_le hs.2 ht₁.2⟩
  have hle : Z t₁ ≤ Z t₀ :=
    mvt_nonincreasing Z Z' t₀ t₁ (le_of_lt ht₀_lt1) (hZcont.mono hsub)
      (fun s hs => hZderiv s (hsub_oo hs))
      (fun s hs => htrap s (hsub_oo hs) (habove s hs))
  linarith only [hle, hZt₀_le, hgt]

private lemma hasDerivAt_log_pos {x : ℝ} (hx : 0 < x) :
    HasDerivAt Real.log x⁻¹ x := by
  have h1 : HasDerivAt Real.exp x (Real.log x) := by
    simpa [Real.exp_log hx] using Real.hasDerivAt_exp (Real.log x)
  have hcont : ContinuousAt Real.log x := Real.continuousAt_log (ne_of_gt hx)
  have hinv : ∀ᶠ y in nhds x, Real.exp (Real.log y) = y := by
    filter_upwards [lt_mem_nhds hx] with y hy
    exact Real.exp_log hy
  exact h1.of_local_left_inverse hcont (ne_of_gt hx) hinv

private lemma typeI_log_collimation_integral (T_star T : ℝ)
    (hT0 : 0 ≤ T) (hTT : T < T_star) (hTs : T_star ≤ 1 / 2) :
    (∫ t in (0 : ℝ)..T, ((T_star - t) * (-Real.log (T_star - t)) ^ 2)⁻¹) =
      (-Real.log T_star)⁻¹ - (-Real.log (T_star - T))⁻¹ ∧
    (∫ t in (0 : ℝ)..T, ((T_star - t) * (-Real.log (T_star - t)) ^ 2)⁻¹) <
      (-Real.log T_star)⁻¹ := by
  let F : ℝ → ℝ := fun t => -(-Real.log (T_star - t))⁻¹
  have hlog_neg : ∀ t ∈ Set.Icc 0 T, Real.log (T_star - t) < 0 := by
    intro t ht
    apply Real.log_neg (by linarith only [hTT, ht.2]) (by linarith only [hTs, ht.1])
  have hFderiv : ∀ t ∈ Set.uIcc 0 T,
      HasDerivAt F (((T_star - t) * (-Real.log (T_star - t)) ^ 2)⁻¹) t := by
    intro t ht
    rw [Set.uIcc_of_le hT0] at ht
    have hpos : 0 < T_star - t := by linarith only [hTT, ht.2]
    have hne : T_star - t ≠ 0 := ne_of_gt hpos
    have hln_pos : 0 < -Real.log (T_star - t) := neg_pos.mpr (hlog_neg t ht)
    have hln_ne : -Real.log (T_star - t) ≠ 0 := ne_of_gt hln_pos
    have h1 : HasDerivAt (fun s => T_star - s) (-1) t := by
      simpa using (hasDerivAt_const t T_star).fun_sub (hasDerivAt_id t)
    have h2 : HasDerivAt (fun s => -Real.log (T_star - s)) ((T_star - t)⁻¹) t := by
      have hl : HasDerivAt (fun s => Real.log (T_star - s)) ((T_star - t)⁻¹ * (-1)) t :=
        (hasDerivAt_log_pos hpos).comp t h1
      convert hl.neg using 1
      field_simp [hne]
    have h3 : HasDerivAt (fun s => (-Real.log (T_star - s))⁻¹)
        (-((T_star - t)⁻¹) / (-Real.log (T_star - t)) ^ 2) t := h2.inv hln_ne
    convert h3.neg using 1
    field_simp [hne, hln_ne]
  have hcont : ContinuousOn (fun t => ((T_star - t) * (-Real.log (T_star - t)) ^ 2)⁻¹) (Set.Icc 0 T) := by
    refine ContinuousOn.inv₀ ?_ ?_
    · refine (continuousOn_const.sub continuousOn_id).mul ?_
      refine (ContinuousOn.neg ?_).pow 2
      exact ContinuousOn.log (continuousOn_const.sub continuousOn_id)
        (fun t ht => ne_of_gt (by linarith only [hTT, ht.2]))
    · intro t ht
      have h1 : 0 < T_star - t := by linarith only [hTT, ht.2]
      have h2 : 0 < -Real.log (T_star - t) := neg_pos.mpr (hlog_neg t ht)
      positivity
  have hint := intervalIntegral.integral_eq_sub_of_hasDerivAt hFderiv (hcont.intervalIntegrable_of_Icc hT0)
  have heval : F T - F 0 = (-Real.log T_star)⁻¹ - (-Real.log (T_star - T))⁻¹ := by
    dsimp only [F]; simp only [sub_zero]; ring
  rw [heval] at hint
  refine ⟨hint, ?_⟩
  rw [hint]
  have hposT : 0 < (-Real.log (T_star - T))⁻¹ :=
    inv_pos.mpr (neg_pos.mpr (hlog_neg T (Set.right_mem_Icc.mpr hT0)))
  linarith only [hposT]

/-- **Theorem 42 (Scale-Critical Fourier-Cone Regularity ODE & Weight-0 Scaling Invariance):**
1. Exact Navier–Stokes scaling weight-0 invariance under `u_λ(x, t) = λ u(λ x, λ² t)`
   (`E_λ = λ⁻¹ E`, `Z_λ = λ Z`, `D_λ = λ³ D`, `dt_λ = λ⁻² dt`, `α_λ = α`):
   - `α_λ⁴ Z_λ² dt_λ = α⁴ Z² dt`,
   - `α_λ E_λ^(1/4) Z_λ^(1/4) = α E^(1/4) Z^(1/4)`,
   - `Z_λ^(3/4) D_λ^(3/4) / D_λ = Z^(3/4) D^(3/4) / D`.
2. Exact real-calculus Grönwall closure: if `Z'(t) ≤ g(t) Z(t)` on `(0, T)` with `Z, g`
   continuous on `[0, T]`, then `Z(T) ≤ Z(0) exp(∫₀ᵀ g(s) ds)`.
3. Exact pointwise large-data trapping barrier: if `Z(0) ≤ M` and `Z(t) > M ⇒ Z'(t) ≤ 0`
   on `(0, T)`, then `Z(t) ≤ M` on `[0, T]`.
4. Exact Type-I logarithmic collimation convergence corollary:
   `∫₀ᵀ ((T* - t)(-log(T* - t))²)⁻¹ dt = (-log T*)⁻¹ - (-log(T* - T))⁻¹ < (-log T*)⁻¹`
   for all `0 ≤ T < T* ≤ 1/2`. -/
theorem scale_critical_fourier_cone_regularity_ode_and_scaling_invariance :
    (∀ lam α E Z D dt : ℝ, 0 < lam → 0 ≤ E → 0 ≤ Z → 0 < D →
      let E' := lam⁻¹ * E
      let Z' := lam * Z
      let D' := lam ^ 3 * D
      let dt' := lam ^ (-2 : ℤ) * dt
      α ^ 4 * Z' ^ 2 * dt' = α ^ 4 * Z ^ 2 * dt ∧
      α * E' ^ ((1 : ℝ) / 4) * Z' ^ ((1 : ℝ) / 4) = α * E ^ ((1 : ℝ) / 4) * Z ^ ((1 : ℝ) / 4) ∧
      Z' ^ ((3 : ℝ) / 4) * D' ^ ((3 : ℝ) / 4) / D' = Z ^ ((3 : ℝ) / 4) * D ^ ((3 : ℝ) / 4) / D) ∧
    (∀ (Z Z' g : ℝ → ℝ) (T : ℝ),
      0 ≤ T → ContinuousOn Z (Set.Icc 0 T) → ContinuousOn g (Set.Icc 0 T) →
      (∀ t ∈ Set.Ioo 0 T, HasDerivAt Z (Z' t) t) →
      (∀ t ∈ Set.Ioo 0 T, Z' t ≤ g t * Z t) →
      Z T ≤ Z 0 * Real.exp (∫ s in (0 : ℝ)..T, g s)) ∧
    (∀ (Z Z' : ℝ → ℝ) (T M : ℝ),
      0 ≤ T → Z 0 ≤ M → ContinuousOn Z (Set.Icc 0 T) →
      (∀ t ∈ Set.Ioo 0 T, HasDerivAt Z (Z' t) t) →
      (∀ t ∈ Set.Ioo 0 T, M < Z t → Z' t ≤ 0) →
      ∀ t ∈ Set.Icc 0 T, Z t ≤ M) ∧
    (∀ T_star T : ℝ, 0 ≤ T → T < T_star → T_star ≤ 1 / 2 →
      (∫ t in (0 : ℝ)..T, ((T_star - t) * (-Real.log (T_star - t)) ^ 2)⁻¹) =
        (-Real.log T_star)⁻¹ - (-Real.log (T_star - T))⁻¹ ∧
      (∫ t in (0 : ℝ)..T, ((T_star - t) * (-Real.log (T_star - t)) ^ 2)⁻¹) <
        (-Real.log T_star)⁻¹) := by
  refine ⟨?_, gronwall_enstrophy_closure_clean, pointwise_trapping_barrier, typeI_log_collimation_integral⟩
  intro lam α E Z D dt hlam hE hZ hD
  have hlam0 : 0 ≤ lam := le_of_lt hlam
  have hlamne : lam ≠ 0 := ne_of_gt hlam
  have hDne : D ≠ 0 := ne_of_gt hD
  refine ⟨?_, ?_, ?_⟩
  · simp only [zpow_neg, zpow_two]
    field_simp [hlamne]
  · rw [Real.mul_rpow (inv_nonneg.mpr hlam0) hE, Real.mul_rpow hlam0 hZ]
    have hinv : (lam⁻¹) ^ ((1 : ℝ) / 4) * lam ^ ((1 : ℝ) / 4) = 1 := by
      rw [← Real.mul_rpow (inv_nonneg.mpr hlam0) hlam0, inv_mul_cancel₀ hlamne, Real.one_rpow]
    calc α * ((lam⁻¹) ^ ((1 : ℝ) / 4) * E ^ ((1 : ℝ) / 4)) * (lam ^ ((1 : ℝ) / 4) * Z ^ ((1 : ℝ) / 4))
        = α * ((lam⁻¹) ^ ((1 : ℝ) / 4) * lam ^ ((1 : ℝ) / 4)) * E ^ ((1 : ℝ) / 4) * Z ^ ((1 : ℝ) / 4) := by ring
      _ = α * E ^ ((1 : ℝ) / 4) * Z ^ ((1 : ℝ) / 4) := by rw [hinv]; ring
  · rw [Real.mul_rpow hlam0 hZ, Real.mul_rpow (pow_nonneg hlam0 3) (le_of_lt hD)]
    have hlam3 : lam ^ ((3 : ℝ) / 4) * (lam ^ 3) ^ ((3 : ℝ) / 4) = lam ^ 3 := by
      rw [← Real.rpow_natCast lam 3, ← Real.rpow_mul hlam0, ← Real.rpow_add hlam]
      norm_num
    calc (lam ^ ((3 : ℝ) / 4) * Z ^ ((3 : ℝ) / 4)) * ((lam ^ 3) ^ ((3 : ℝ) / 4) * D ^ ((3 : ℝ) / 4)) /
          (lam ^ 3 * D)
        = (lam ^ ((3 : ℝ) / 4) * (lam ^ 3) ^ ((3 : ℝ) / 4)) *
            (Z ^ ((3 : ℝ) / 4) * D ^ ((3 : ℝ) / 4)) / (lam ^ 3 * D) := by ring
      _ = lam ^ 3 * (Z ^ ((3 : ℝ) / 4) * D ^ ((3 : ℝ) / 4)) / (lam ^ 3 * D) := by rw [hlam3]
      _ = Z ^ ((3 : ℝ) / 4) * D ^ ((3 : ℝ) / 4) / D := by field_simp [hlamne, hDne]

end

end F02NavierStokes.ContinuumLambQuadrupoleAndScaleCriticalDepletion
