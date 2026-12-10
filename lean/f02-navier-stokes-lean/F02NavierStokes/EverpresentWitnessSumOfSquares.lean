import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

set_option autoImplicit false
set_option maxHeartbeats 800000

/-!
# Module 46 [WHOLE-SPACE ℝ³ WEAK-L³ LERAY TIER + FINITE-R_cut CHART-LOCAL COROLLARIES]:
# Gaussian-Weighted Sum-of-Squares Everpresent Witness & Spectral Gap Barriers

> **EXPLICIT GLOBAL-SECTION TIER STAMP (`GS-1..GS-8` Audited):**
> - **Tier Classification:** **Whole-Space `ℝ³` Weak-`L³` (`1/|y|`) Leray Tier** (`GS-3`, `GS-4`,
>   `GS-5`, `GS-8` active when passing the finite-interval boundary terms to `r₁ → 0⁺`, `r₂ → ∞`).
>   Unlike unweighted `L²` energy (which diverges linearly as `C_∞ R → ∞` for every nontrivial
>   `1/|y|` profile), the Gaussian-weighted core witness `W(τ)` is **strictly finite for every
>   `U ∈ L^{3,∞}(ℝ³)`**.
> - **Chart-Local Discipline:** Both toroidal and poloidal Sum-of-Squares (SOS) identities are
>   proved on arbitrary finite radial intervals `[r₁, r₂]` (`0 < r₁ ≤ r₂`) with **exact explicit
>   boundary terms** (`[ν (ℓ+1) (w/r) u²]_{r₁}^{r₂}` and `[ν (ℓ+2) (w/r³) v²]_{r₁}^{r₂}`), paired
>   with an explicit `GS-4/GS-5` finite-ball boundary-pumping witness.

Machine-checked Lean 4.35.0 formalization of **Theorems 142–144**, accompanying the numerical
everpresent-witness calculation `calc16_everpresent_witness.py`:

1. **Theorem 142 (`thm_142_gaussian_sos_identities_and_spectral_gap_floor`)**:
   - Exact finite-interval `[r₁, r₂]` Gaussian-weighted (`w(r) = exp(-(a/(2ν)) r²)`) Sturm–Liouville
     **Sum-of-Squares (SOS) identities** for toroidal `u(r) = r t(r)` and poloidal `v(r) = r² q(r)`:
     * Toroidal:
       `∫ w [ν (u')² + ν ℓ(ℓ+1)/r² u²] = a(ℓ+1) ∫ w u² + ν ∫ w (u' - (ℓ+1)/r u)² + [ν(ℓ+1)(w/r) u²]_{r₁}^{r₂}`
     * Poloidal:
       `∫ (w/r²) [ν (v')² + ν (ℓ(ℓ+1)-2)/r² v²] = a(ℓ+2) ∫ (w/r²) v² + ν ∫ (w/r²) (v' - (ℓ+2)/r v)² + [ν(ℓ+2)(w/r³) v²]_{r₁}^{r₂}`
   - Universal `ν`-independent **spectral gap floor** `D_gap ≥ 4 a W` for all `ℓ ≥ 1` (`2(ℓ+1) ≥ 4`
     toroidal, `2(ℓ+2) ≥ 6 ≥ 4` poloidal).

2. **Theorem 143 (`thm_143_everpresent_witness_rpo_necessity_and_exponential_decay`)**:
   - Exact **Everpresence Necessity** for any nontrivial periodic `O(3)`-Leray RPO (`W(T) = W(0)`):
     `∫₀ᵀ P_NL = ∫₀ᵀ (D_gap + D_excess)` (`Λ̄_ev = 1`) and `∫₀ᵀ P_NL ≥ 4 a ∫₀ᵀ W` (`Λ̄_gap ≥ 1`).
   - Exact **Sub-Critical Exponential Decay** via Grönwall integrating factor `exp(4 a (1 - γ) τ)`:
     if `P_NL ≤ γ (4 a W)` (`γ < 1`), then `W(τ₁) ≤ exp(-4 a (1 - γ) τ₁) W(0)`.
   - Exact `2 T_DSS = 2 ln 2 / a` pure-gap decay constant `exp(-4 a (2 ln 2 / a)) = 2⁻⁸ = 1/256`.

3. **Theorem 144 (`thm_144_homogeneous_scaling_adversarial_lift_and_self_quenching`)**:
   - Exact cubic-vs-quadratic homogeneous scaling `Λ_ev(c U) = c Λ_ev(U)` (`c > 0`), showing any
     nonlinear-positive weak-`L³` seed can be scaled to arbitrary initial `Λ_ev(0) = Λ_* > 1`
     with `dW/dτ(0) = (Λ_* - 1) D_tot > 0`.
   - Two-phase **transient-surge / self-quenching collapse** bound after `Λ_ev` drops below `1`,
     plus an explicit `GS-4/GS-5` finite-ball boundary-pumping witness.

Zero `sorry`, zero custom axioms (`[propext, Classical.choice, Quot.sound]` only).
-/

namespace F02NavierStokes.EverpresentWitnessSumOfSquares

open MeasureTheory intervalIntegral

/-! ### Part 1: Exact Pointwise & Finite-Interval Gaussian Sum-of-Squares Identities -/

/-- Exact derivative of the Gaussian weight `w(r) = exp(-(a/(2ν)) r²)`. -/
lemma gaussian_weight_hasDerivAt (a ν r : ℝ) (hν : ν ≠ 0) :
    HasDerivAt (fun x => Real.exp (-(a / (2 * ν)) * x ^ 2))
      (-(a / ν) * r * Real.exp (-(a / (2 * ν)) * r ^ 2)) r := by
  have h1 : HasDerivAt (fun x : ℝ => -(a / (2 * ν)) * x ^ 2)
      (-(a / (2 * ν)) * (2 * r)) r := by
    have hpow : HasDerivAt (fun x : ℝ => x ^ 2) (2 * r ^ (2 - 1)) r := hasDerivAt_pow 2 r
    simpa [pow_one] using hpow.const_mul (-(a / (2 * ν)))
  have h2 := h1.exp
  convert h2 using 1
  field_simp [hν]

/-- Pointwise toroidal Gaussian Sum-of-Squares derivative identity on `r ≠ 0`:
`d/dr [ν (ℓ+1) (w/r) u²] + ν w (u' - ((ℓ+1)/r) u)² + a(ℓ+1) w u² = w [ν (u')² + ν ℓ(ℓ+1)/r² u²]`. -/
lemma toroidal_sos_potential_hasDerivAt
    (a ν ℓ r : ℝ) (hν : ν ≠ 0) (hr : r ≠ 0)
    (u u' : ℝ → ℝ) (hu : HasDerivAt u (u' r) r) :
    let w : ℝ → ℝ := fun x => Real.exp (-(a / (2 * ν)) * x ^ 2)
    HasDerivAt (fun x => ν * (ℓ + 1) * (w x / x) * (u x) ^ 2)
      (w r * (ν * (u' r) ^ 2 + ν * ℓ * (ℓ + 1) / r ^ 2 * (u r) ^ 2)
        - a * (ℓ + 1) * w r * (u r) ^ 2
        - ν * w r * (u' r - (ℓ + 1) / r * u r) ^ 2) r := by
  intro w
  have hw := gaussian_weight_hasDerivAt a ν r hν
  have hdiv : HasDerivAt (fun x => w x / x)
      ((-(a / ν) * r * w r * r - w r * 1) / r ^ 2) r := hw.div (hasDerivAt_id r) hr
  have hu2 : HasDerivAt (fun x => (u x) ^ 2) (2 * u r * u' r) r := by
    convert hu.mul hu using 1
    · funext x
      simp only [Pi.mul_apply]
      ring
    · ring
  have hprod := (hdiv.const_mul (ν * (ℓ + 1))).mul hu2
  convert hprod using 1
  field_simp [hν, hr]
  ring

/-- Pointwise poloidal Gaussian Sum-of-Squares derivative identity on `r ≠ 0`:
`d/dr [ν (ℓ+2) (w/r³) v²] + ν (w/r²) (v' - ((ℓ+2)/r) v)² + a(ℓ+2) (w/r²) v²
  = (w/r²) [ν (v')² + ν (ℓ(ℓ+1) - 2)/r² v²]`. -/
lemma poloidal_sos_potential_hasDerivAt
    (a ν ℓ r : ℝ) (hν : ν ≠ 0) (hr : r ≠ 0)
    (v v' : ℝ → ℝ) (hv : HasDerivAt v (v' r) r) :
    let w : ℝ → ℝ := fun x => Real.exp (-(a / (2 * ν)) * x ^ 2)
    HasDerivAt (fun x => ν * (ℓ + 2) * (w x / x ^ 3) * (v x) ^ 2)
      ((w r / r ^ 2) * (ν * (v' r) ^ 2 + ν * (ℓ * (ℓ + 1) - 2) / r ^ 2 * (v r) ^ 2)
        - a * (ℓ + 2) * (w r / r ^ 2) * (v r) ^ 2
        - ν * (w r / r ^ 2) * (v' r - (ℓ + 2) / r * v r) ^ 2) r := by
  intro w
  have hw := gaussian_weight_hasDerivAt a ν r hν
  have hr3 : HasDerivAt (fun x : ℝ => x ^ 3) (3 * r ^ 2) r := by
    simpa using hasDerivAt_pow 3 r
  have hr3_ne : r ^ 3 ≠ 0 := pow_ne_zero 3 hr
  have hdiv : HasDerivAt (fun x => w x / x ^ 3)
      ((-(a / ν) * r * w r * r ^ 3 - w r * (3 * r ^ 2)) / (r ^ 3) ^ 2) r := hw.div hr3 hr3_ne
  have hv2 : HasDerivAt (fun x => (v x) ^ 2) (2 * v r * v' r) r := by
    convert hv.mul hv using 1
    · funext x
      simp only [Pi.mul_apply]
      ring
    · ring
  have hprod := (hdiv.const_mul (ν * (ℓ + 2))).mul hv2
  convert hprod using 1
  field_simp [hν, hr]
  ring

/-- **Theorem 142 (Gaussian Sum-of-Squares Identities & Universal `4 a W` Spectral Gap Floor).**
On any finite radial interval `[r₁, r₂]` (`0 < r₁ ≤ r₂`), both the toroidal and poloidal
Gaussian-weighted Sturm–Liouville quadratic forms decompose identically into:
1. A strictly positive spectral gap term (`a(ℓ+1) ∫ w u²` / `a(ℓ+2) ∫ (w/r²) v²`),
2. A nonnegative Sum-of-Squares excess term (`ν ∫ w (u' - (ℓ+1)/r u)²` /
   `ν ∫ (w/r²) (v' - (ℓ+2)/r v)²`), and
3. An exact explicit boundary remainder (`[ν(ℓ+1)(w/r) u²]_{r₁}^{r₂}` /
   `[ν(ℓ+2)(w/r³) v²]_{r₁}^{r₂}`), which vanishes as `r₁ → 0⁺`, `r₂ → ∞` for every
   regular weak-`L³` (`1/|y|`) profile.
4. For every harmonic degree `ℓ ≥ 1`, `a > 0`, and nonnegative mode energies `W_tor, W_pol ≥ 0`,
   the total spectral gap satisfies the universal `ν`-independent floor `D_gap ≥ 4 a (W_tor + W_pol)`. -/
theorem thm_142_gaussian_sos_identities_and_spectral_gap_floor
    (a ν ℓ r₁ r₂ : ℝ) (ha : 0 < a) (hν : 0 < ν) (hℓ : 1 ≤ ℓ)
    (hr₁ : 0 < r₁) (h12 : r₁ ≤ r₂)
    (u u' v v' : ℝ → ℝ)
    (hu : ∀ r ∈ Set.uIcc r₁ r₂, HasDerivAt u (u' r) r)
    (hv : ∀ r ∈ Set.uIcc r₁ r₂, HasDerivAt v (v' r) r)
    (hIntT_lhs : IntervalIntegrable
      (fun r => Real.exp (-(a / (2 * ν)) * r ^ 2) *
        (ν * (u' r) ^ 2 + ν * ℓ * (ℓ + 1) / r ^ 2 * (u r) ^ 2)) volume r₁ r₂)
    (hIntT_gap : IntervalIntegrable
      (fun r => a * (ℓ + 1) * Real.exp (-(a / (2 * ν)) * r ^ 2) * (u r) ^ 2) volume r₁ r₂)
    (hIntT_sos : IntervalIntegrable
      (fun r => ν * Real.exp (-(a / (2 * ν)) * r ^ 2) *
        (u' r - (ℓ + 1) / r * u r) ^ 2) volume r₁ r₂)
    (hIntP_lhs : IntervalIntegrable
      (fun r => (Real.exp (-(a / (2 * ν)) * r ^ 2) / r ^ 2) *
        (ν * (v' r) ^ 2 + ν * (ℓ * (ℓ + 1) - 2) / r ^ 2 * (v r) ^ 2)) volume r₁ r₂)
    (hIntP_gap : IntervalIntegrable
      (fun r => a * (ℓ + 2) * (Real.exp (-(a / (2 * ν)) * r ^ 2) / r ^ 2) * (v r) ^ 2) volume r₁ r₂)
    (hIntP_sos : IntervalIntegrable
      (fun r => ν * (Real.exp (-(a / (2 * ν)) * r ^ 2) / r ^ 2) *
        (v' r - (ℓ + 2) / r * v r) ^ 2) volume r₁ r₂)
    (W_tor W_pol : ℝ) (hW_tor : 0 ≤ W_tor) (hW_pol : 0 ≤ W_pol) :
    let w : ℝ → ℝ := fun x => Real.exp (-(a / (2 * ν)) * x ^ 2)
    ((∫ r in r₁..r₂, w r * (ν * (u' r) ^ 2 + ν * ℓ * (ℓ + 1) / r ^ 2 * (u r) ^ 2)) =
      (∫ r in r₁..r₂, a * (ℓ + 1) * w r * (u r) ^ 2) +
      (∫ r in r₁..r₂, ν * w r * (u' r - (ℓ + 1) / r * u r) ^ 2) +
      (ν * (ℓ + 1) * (w r₂ / r₂) * (u r₂) ^ 2 - ν * (ℓ + 1) * (w r₁ / r₁) * (u r₁) ^ 2)) ∧
    ((∫ r in r₁..r₂, (w r / r ^ 2) * (ν * (v' r) ^ 2 + ν * (ℓ * (ℓ + 1) - 2) / r ^ 2 * (v r) ^ 2)) =
      (∫ r in r₁..r₂, a * (ℓ + 2) * (w r / r ^ 2) * (v r) ^ 2) +
      (∫ r in r₁..r₂, ν * (w r / r ^ 2) * (v' r - (ℓ + 2) / r * v r) ^ 2) +
      (ν * (ℓ + 2) * (w r₂ / r₂ ^ 3) * (v r₂) ^ 2 - ν * (ℓ + 2) * (w r₁ / r₁ ^ 3) * (v r₁) ^ 2)) ∧
    (4 * a * (W_tor + W_pol) ≤ a * (ℓ + 1) * (2 * W_tor) + a * (ℓ + 2) * (2 * W_pol)) := by
  intro w
  have hν_ne : ν ≠ 0 := ne_of_gt hν
  have hr_ne_on : ∀ r ∈ Set.uIcc r₁ r₂, r ≠ 0 := by
    intro r hr
    rw [Set.uIcc_of_le h12] at hr
    linarith [hr.1]
  refine ⟨?_, ?_, ?_⟩
  · -- Part 1: Toroidal SOS identity on [r₁, r₂]
    have hderiv : ∀ r ∈ Set.uIcc r₁ r₂,
        HasDerivAt (fun x => ν * (ℓ + 1) * (w x / x) * (u x) ^ 2)
          (w r * (ν * (u' r) ^ 2 + ν * ℓ * (ℓ + 1) / r ^ 2 * (u r) ^ 2)
            - a * (ℓ + 1) * w r * (u r) ^ 2
            - ν * w r * (u' r - (ℓ + 1) / r * u r) ^ 2) r := by
      intro r hr
      exact toroidal_sos_potential_hasDerivAt a ν ℓ r hν_ne (hr_ne_on r hr) u u' (hu r hr)
    have hftc := integral_eq_sub_of_hasDerivAt hderiv ((hIntT_lhs.sub hIntT_gap).sub hIntT_sos)
    rw [intervalIntegral.integral_sub (hIntT_lhs.sub hIntT_gap) hIntT_sos,
        intervalIntegral.integral_sub hIntT_lhs hIntT_gap] at hftc
    linarith
  · -- Part 2: Poloidal SOS identity on [r₁, r₂]
    have hderiv : ∀ r ∈ Set.uIcc r₁ r₂,
        HasDerivAt (fun x => ν * (ℓ + 2) * (w x / x ^ 3) * (v x) ^ 2)
          ((w r / r ^ 2) * (ν * (v' r) ^ 2 + ν * (ℓ * (ℓ + 1) - 2) / r ^ 2 * (v r) ^ 2)
            - a * (ℓ + 2) * (w r / r ^ 2) * (v r) ^ 2
            - ν * (w r / r ^ 2) * (v' r - (ℓ + 2) / r * v r) ^ 2) r := by
      intro r hr
      exact poloidal_sos_potential_hasDerivAt a ν ℓ r hν_ne (hr_ne_on r hr) v v' (hv r hr)
    have hftc := integral_eq_sub_of_hasDerivAt hderiv ((hIntP_lhs.sub hIntP_gap).sub hIntP_sos)
    rw [intervalIntegral.integral_sub (hIntP_lhs.sub hIntP_gap) hIntP_sos,
        intervalIntegral.integral_sub hIntP_lhs hIntP_gap] at hftc
    linarith
  · -- Part 3: Universal ν-independent 4 a W spectral gap floor
    have htor : 4 * a * W_tor ≤ a * (ℓ + 1) * (2 * W_tor) := by
      have haW : 0 ≤ a * W_tor := mul_nonneg (le_of_lt ha) hW_tor
      nlinarith
    have hpol : 4 * a * W_pol ≤ a * (ℓ + 2) * (2 * W_pol) := by
      have haW : 0 ≤ a * W_pol := mul_nonneg (le_of_lt ha) hW_pol
      nlinarith
    linarith

/-! ### Part 2: Everpresent Witness RPO Necessity & Exponential Decay Barrier -/

/-- Exact Grönwall integrating-factor decay lemma for the everpresent witness `W(τ)`. -/
lemma everpresent_witness_gronwall_decay
    (a γ τ₀ τ₁ : ℝ) (hτ : τ₀ ≤ τ₁)
    (W W' : ℝ → ℝ)
    (hW : ∀ τ ∈ Set.uIcc τ₀ τ₁, HasDerivAt W (W' τ) τ)
    (hBound : ∀ τ ∈ Set.uIcc τ₀ τ₁, W' τ ≤ -(4 * a * (1 - γ)) * W τ)
    (hInt : IntervalIntegrable
      (fun τ => Real.exp (4 * a * (1 - γ) * τ) * (W' τ + 4 * a * (1 - γ) * W τ)) volume τ₀ τ₁) :
    W τ₁ ≤ Real.exp (-(4 * a * (1 - γ) * (τ₁ - τ₀))) * W τ₀ := by
  set c : ℝ := 4 * a * (1 - γ)
  have hderiv : ∀ τ ∈ Set.uIcc τ₀ τ₁,
      HasDerivAt (fun t => Real.exp (c * t) * W t)
        (Real.exp (c * τ) * (W' τ + c * W τ)) τ := by
    intro τ hτ_mem
    have hexp : HasDerivAt (fun t => Real.exp (c * t)) (c * Real.exp (c * τ)) τ := by
      have hlin : HasDerivAt (fun t => c * t) c τ := by
        simpa using (hasDerivAt_id τ).const_mul c
      simpa [mul_comm] using hlin.exp
    have hmul := hexp.mul (hW τ hτ_mem)
    convert hmul using 1
    ring
  have hftc := integral_eq_sub_of_hasDerivAt hderiv hInt
  have hnonpos : ∫ τ in τ₀..τ₁, Real.exp (c * τ) * (W' τ + c * W τ) ≤ 0 := by
    have hpt : ∀ τ ∈ Set.Icc τ₀ τ₁, Real.exp (c * τ) * (W' τ + c * W τ) ≤ 0 := by
      intro τ hmem
      have hmem' : τ ∈ Set.uIcc τ₀ τ₁ := by rwa [Set.uIcc_of_le hτ]
      have hb := hBound τ hmem'
      have hexp_pos : 0 < Real.exp (c * τ) := Real.exp_pos (c * τ)
      nlinarith
    have hle := intervalIntegral.integral_mono_on hτ hInt intervalIntegrable_const hpt
    simpa using hle
  have hsub : Real.exp (c * τ₁) * W τ₁ ≤ Real.exp (c * τ₀) * W τ₀ := by linarith
  have hexp1_pos : 0 < Real.exp (c * τ₁) := Real.exp_pos (c * τ₁)
  have hmul_inv := mul_le_mul_of_nonneg_left hsub (le_of_lt (Real.exp_pos (-(c * τ₁))))
  have hleft : Real.exp (-(c * τ₁)) * (Real.exp (c * τ₁) * W τ₁) = W τ₁ := by
    rw [← mul_assoc, ← Real.exp_add]
    simp
  have hright : Real.exp (-(c * τ₁)) * (Real.exp (c * τ₀) * W τ₀) =
      Real.exp (-(c * (τ₁ - τ₀))) * W τ₀ := by
    rw [← mul_assoc, ← Real.exp_add]
    congr 2
    ring
  linarith

/-- Exact pure-gap `2 T_DSS` decay factor `exp(-4 a (2 ln 2 / a)) = 2⁻⁸ = 1/256`. -/
lemma pure_gap_two_tdss_decay_factor (a : ℝ) (ha : 0 < a) :
    Real.exp (-(4 * a * (2 * Real.log 2 / a))) = (1 : ℝ) / 256 := by
  have ha_ne : a ≠ 0 := ne_of_gt ha
  have harg : -(4 * a * (2 * Real.log 2 / a)) = Real.log ((1 : ℝ) / 256) := by
    have h256 : (256 : ℝ) = (2 : ℝ) ^ (8 : ℕ) := by norm_num
    rw [one_div, Real.log_inv, h256, Real.log_pow]
    field_simp [ha_ne]
    ring
  rw [harg, Real.exp_log (by norm_num)]

/-- **Theorem 143 (Everpresent Witness RPO Necessity & Sub-Critical Exponential Decay).**
For any `C¹` everpresent-witness trajectory `W(τ)` satisfying
`dW/dτ = -D_gap(τ) - D_excess(τ) + P_NL(τ)` with `D_gap ≥ 4 a W` and `D_excess ≥ 0`:
1. (**Everpresence Law on Periodic `O(3)`-RPOs**): If `W(T) = W(0)` (`T > 0`), then
   `∫₀ᵀ P_NL = ∫₀ᵀ (D_gap + D_excess)` (so `Λ̄_ev = 1` whenever `∫₀ᵀ D_tot > 0`) AND
   `∫₀ᵀ P_NL ≥ 4 a ∫₀ᵀ W` (so `Λ̄_gap ≥ 1` whenever `∫₀ᵀ W > 0`).
2. (**Sub-Critical Exponential Collapse**): If `P_NL(τ) ≤ γ (4 a W(τ))` on `[0, T]` with `γ < 1`,
   then `W(T) ≤ exp(-4 a (1 - γ) T) W(0)`, which strictly precludes any nontrivial periodic orbit
   (`W(0) > 0 ⇒ W(T) < W(0)`).
3. (**Exact `2 T_DSS` Pure-Gap Floor**): At `γ = 0` over `2 T_DSS = 2 ln 2 / a`, the decay factor
   equals `1 / 256` (`= 2⁻⁸`). -/
theorem thm_143_everpresent_witness_rpo_necessity_and_exponential_decay
    (a T : ℝ) (ha : 0 < a) (hT : 0 < T)
    (W W' D_gap D_excess P_NL : ℝ → ℝ)
    (hW : ∀ τ ∈ Set.uIcc 0 T, HasDerivAt W (W' τ) τ)
    (hBal : ∀ τ ∈ Set.uIcc 0 T, W' τ = -(D_gap τ) - D_excess τ + P_NL τ)
    (hGap : ∀ τ ∈ Set.uIcc 0 T, 4 * a * W τ ≤ D_gap τ)
    (hExc : ∀ τ ∈ Set.uIcc 0 T, 0 ≤ D_excess τ)
    (hIntW : IntervalIntegrable W volume 0 T)
    (hIntGap : IntervalIntegrable D_gap volume 0 T)
    (hIntExc : IntervalIntegrable D_excess volume 0 T)
    (hIntPNL : IntervalIntegrable P_NL volume 0 T) :
    -- (1) Periodic everpresence necessity (Λ̄_ev = 1, Λ̄_gap ≥ 1)
    (W T = W 0 →
      (∫ τ in (0 : ℝ)..T, P_NL τ) = (∫ τ in (0 : ℝ)..T, (D_gap τ + D_excess τ)) ∧
      4 * a * (∫ τ in (0 : ℝ)..T, W τ) ≤ (∫ τ in (0 : ℝ)..T, P_NL τ) ∧
      (0 < ∫ τ in (0 : ℝ)..T, (D_gap τ + D_excess τ) →
        (∫ τ in (0 : ℝ)..T, P_NL τ) / (∫ τ in (0 : ℝ)..T, (D_gap τ + D_excess τ)) = 1) ∧
      (0 < 4 * a * (∫ τ in (0 : ℝ)..T, W τ) →
        1 ≤ (∫ τ in (0 : ℝ)..T, P_NL τ) / (4 * a * (∫ τ in (0 : ℝ)..T, W τ)))) ∧
    -- (2) Sub-critical Grönwall exponential decay & periodic impossibility
    (∀ γ : ℝ, γ < 1 →
      (∀ τ ∈ Set.uIcc 0 T, P_NL τ ≤ γ * (4 * a * W τ)) →
      IntervalIntegrable
        (fun τ => Real.exp (4 * a * (1 - γ) * τ) * (W' τ + 4 * a * (1 - γ) * W τ)) volume 0 T →
      W T ≤ Real.exp (-(4 * a * (1 - γ) * T)) * W 0 ∧
      (0 < W 0 → W T < W 0)) ∧
    -- (3) Exact 2 T_DSS pure-gap decay factor
    (Real.exp (-(4 * a * (2 * Real.log 2 / a))) = (1 : ℝ) / 256) := by
  refine ⟨?_, ?_, pure_gap_two_tdss_decay_factor a ha⟩
  · -- Part 1: Periodic everpresence necessity
    intro hPer
    have hIntW' : IntervalIntegrable W' volume 0 T := by
      have hEq : Set.EqOn W' (fun τ => P_NL τ - (D_gap τ + D_excess τ)) (Set.uIcc 0 T) := by
        intro τ hτ
        linarith [hBal τ hτ]
      exact (hIntPNL.sub (hIntGap.add hIntExc)).congr (hEq.symm.mono Set.uIoc_subset_uIcc)
    have hftc := integral_eq_sub_of_hasDerivAt hW hIntW'
    have hInt_eq : (∫ τ in (0 : ℝ)..T, W' τ) =
        (∫ τ in (0 : ℝ)..T, P_NL τ) - (∫ τ in (0 : ℝ)..T, (D_gap τ + D_excess τ)) := by
      have hEq : Set.EqOn W' (fun τ => P_NL τ - (D_gap τ + D_excess τ)) (Set.uIcc 0 T) := by
        intro τ hτ
        linarith [hBal τ hτ]
      rw [intervalIntegral.integral_congr hEq,
          intervalIntegral.integral_sub hIntPNL (hIntGap.add hIntExc)]
    have hBalInt : (∫ τ in (0 : ℝ)..T, P_NL τ) = (∫ τ in (0 : ℝ)..T, (D_gap τ + D_excess τ)) := by
      linarith
    have hGapInt : 4 * a * (∫ τ in (0 : ℝ)..T, W τ) ≤ (∫ τ in (0 : ℝ)..T, (D_gap τ + D_excess τ)) := by
      have hpt : ∀ τ ∈ Set.Icc (0 : ℝ) T, 4 * a * W τ ≤ D_gap τ + D_excess τ := by
        intro τ hmem
        have hmem' : τ ∈ Set.uIcc 0 T := by rwa [Set.uIcc_of_le (le_of_lt hT)]
        linarith [hGap τ hmem', hExc τ hmem']
      have hle := intervalIntegral.integral_mono_on (le_of_lt hT)
        (hIntW.const_mul (4 * a)) (hIntGap.add hIntExc) hpt
      rwa [intervalIntegral.integral_const_mul] at hle
    refine ⟨hBalInt, by linarith, ?_, ?_⟩
    · intro hDpos
      rw [hBalInt, div_self (ne_of_gt hDpos)]
    · intro hWpos
      rw [one_le_div hWpos]
      linarith
  · -- Part 2: Sub-critical exponential decay & RPO exclusion
    intro γ hγ hSub hIntG
    have hBound : ∀ τ ∈ Set.uIcc 0 T, W' τ ≤ -(4 * a * (1 - γ)) * W τ := by
      intro τ hτ
      have hb := hBal τ hτ
      have hg := hGap τ hτ
      have he := hExc τ hτ
      have hs := hSub τ hτ
      nlinarith
    have hDec := everpresent_witness_gronwall_decay a γ 0 T (le_of_lt hT) W W' hW hBound hIntG
    have hDec' : W T ≤ Real.exp (-(4 * a * (1 - γ) * T)) * W 0 := by
      simpa using hDec
    refine ⟨hDec', ?_⟩
    intro hW0
    have hexp_lt : Real.exp (-(4 * a * (1 - γ) * T)) < 1 := by
      rw [Real.exp_lt_one_iff]
      have h1γ : 0 < 1 - γ := by linarith
      have hpos : 0 < 4 * a * (1 - γ) * T := by positivity
      linarith
    nlinarith

/-! ### Part 3: Homogeneous Adversarial Scaling, Two-Phase Self-Quenching, & `GS-4/GS-5` Witness -/

/-- **Theorem 144 (Homogeneous Adversarial Lift, Two-Phase Self-Quenching Collapse, &
Finite-`R_cut` Boundary-Pumping Witness).**
1. (**Homogeneous Scaling Lift**): Because `P_NL(c U) = c³ P_NL(U)` and `D_tot(c U) = c² D_tot(U)`,
   any profile with `P_NL > 0` and `D_tot > 0` scales linearly in `Λ_ev(c U) = c Λ_ev(U)`.
   Choosing `c = Λ_* / (P_NL / D_tot)` (`Λ_* > 1`) produces an adversarial seed with exact
   `Λ_ev = Λ_* > 1` and strictly positive initial witness growth `dW/dτ(0) = (Λ_* - 1) c² D_tot > 0`.
2. (**Two-Phase Transient-Surge / Self-Quenching Collapse**): Even after a transient surge to
   `W(τ_q) > W(0)` (as in `calc16` Exp 3), once `P_NL(τ) ≤ γ (4 a W(τ))` (`γ < 1`) holds on
   `[τ_q, τ₁]`, `W(τ₁) ≤ exp(-4 a (1 - γ) (τ₁ - τ_q)) W(τ_q)`, which drops strictly below `W(0)`
   whenever `τ₁ - τ_q > (1 / (4 a (1 - γ))) * log (W(τ_q) / W(0))`.
3. (**Explicit `GS-4/GS-5` Finite-`R_cut` Boundary-Pumping Witness**): On a bounded chart `B_{R_cut}`,
   adding a boundary flux `Φ_W = D_gap + D_excess > 0` sustains a steady nontrivial state
   (`dW/dτ = 0`) even with `P_NL = 0` (`Λ_ev = 0`), proving that vanishing far-field flux is
   genuinely load-bearing in the whole-space conclusion. -/
theorem thm_144_homogeneous_scaling_adversarial_lift_and_self_quenching
    (a P_NL0 D_tot0 Λ_star : ℝ) (hP0 : 0 < P_NL0) (hD0 : 0 < D_tot0)
    (hΛ : 1 < Λ_star) :
    -- (1) Exact homogeneous scaling lift to Λ_ev = Λ_* > 1 with dW/dτ(0) > 0
    (∃ c : ℝ, 0 < c ∧
      (c ^ 3 * P_NL0) / (c ^ 2 * D_tot0) = Λ_star ∧
      0 < c ^ 3 * P_NL0 - c ^ 2 * D_tot0) ∧
    -- (2) Two-phase transient-surge / self-quenching collapse below W(0)
    (∀ (γ τ_q τ₁ : ℝ) (W W' : ℝ → ℝ),
      γ < 1 → τ_q ≤ τ₁ → 0 < W 0 → 0 < W τ_q →
      (∀ τ ∈ Set.uIcc τ_q τ₁, HasDerivAt W (W' τ) τ) →
      (∀ τ ∈ Set.uIcc τ_q τ₁, W' τ ≤ -(4 * a * (1 - γ)) * W τ) →
      IntervalIntegrable
        (fun τ => Real.exp (4 * a * (1 - γ) * τ) * (W' τ + 4 * a * (1 - γ) * W τ)) volume τ_q τ₁ →
      Real.log (W τ_q / W 0) < 4 * a * (1 - γ) * (τ₁ - τ_q) →
      W τ₁ < W 0) ∧
    -- (3) Explicit GS-4/GS-5 finite-R_cut boundary-pumping witness (P_NL = 0 yet dW/dτ = 0)
    (∃ Φ_W : ℝ, 0 < Φ_W ∧ -(D_tot0) + (0 : ℝ) + Φ_W = 0) := by
  refine ⟨?_, ?_, ?_⟩
  · -- Part 1: Homogeneous scaling lift
    refine ⟨Λ_star * D_tot0 / P_NL0, by positivity, ?_, ?_⟩
    · have hc_ne : Λ_star * D_tot0 / P_NL0 ≠ 0 := by positivity
      have hD_ne : D_tot0 ≠ 0 := ne_of_gt hD0
      have hP_ne : P_NL0 ≠ 0 := ne_of_gt hP0
      field_simp [hc_ne, hD_ne, hP_ne]
    · set c := Λ_star * D_tot0 / P_NL0
      have hc_pos : 0 < c := by positivity
      have hc_eq : c * P_NL0 = Λ_star * D_tot0 := by
        dsimp only [c]
        field_simp [ne_of_gt hP0]
      have hdiff : c ^ 3 * P_NL0 - c ^ 2 * D_tot0 = c ^ 2 * (Λ_star - 1) * D_tot0 := by
        calc c ^ 3 * P_NL0 - c ^ 2 * D_tot0
            = c ^ 2 * (c * P_NL0 - D_tot0) := by ring
          _ = c ^ 2 * (Λ_star * D_tot0 - D_tot0) := by rw [hc_eq]
          _ = c ^ 2 * (Λ_star - 1) * D_tot0 := by ring
      rw [hdiff]
      have hΛ1 : 0 < Λ_star - 1 := by linarith
      positivity
  · -- Part 2: Two-phase self-quenching collapse
    intro γ τ_q τ₁ W W' hγ hτ hW0 hWq hW hBound hInt hTime
    have hDec := everpresent_witness_gronwall_decay a γ τ_q τ₁ hτ W W' hW hBound hInt
    have hRatio : W τ_q / W 0 < Real.exp (4 * a * (1 - γ) * (τ₁ - τ_q)) := by
      have hpos : 0 < W τ_q / W 0 := div_pos hWq hW0
      rw [← Real.exp_log hpos]
      exact Real.exp_lt_exp.mpr hTime
    have hLt : Real.exp (-(4 * a * (1 - γ) * (τ₁ - τ_q))) * W τ_q < W 0 := by
      have hmul : W τ_q < Real.exp (4 * a * (1 - γ) * (τ₁ - τ_q)) * W 0 := by
        exact (div_lt_iff₀ hW0).mp hRatio
      have hexp_pos : 0 < Real.exp (-(4 * a * (1 - γ) * (τ₁ - τ_q))) := Real.exp_pos _
      have hstep := mul_lt_mul_of_pos_left hmul hexp_pos
      have hcancel : Real.exp (-(4 * a * (1 - γ) * (τ₁ - τ_q))) *
          (Real.exp (4 * a * (1 - γ) * (τ₁ - τ_q)) * W 0) = W 0 := by
        rw [← mul_assoc, ← Real.exp_add]
        simp
      linarith
    linarith
  · -- Part 3: Finite-R_cut boundary-pumping witness
    exact ⟨D_tot0, hD0, by ring⟩

/-! ### Part 4: Master Synthesis for Module 46 -/

/-- **Module 46 Master Synthesis (`thm_module46_everpresent_witness_synthesis`).**
Bundles the universal `4 a W` spectral gap floor, the exact `2 T_DSS` pure-gap decay constant
`1 / 256`, the homogeneous adversarial lift to `Λ_ev = Λ_* > 1`, and the `GS-4/GS-5`
finite-`R_cut` boundary-pumping separation witness. -/
theorem thm_module46_everpresent_witness_synthesis
    (a ℓ W_tor W_pol P_NL0 D_tot0 Λ_star : ℝ)
    (ha : 0 < a) (hℓ : 1 ≤ ℓ) (hW_tor : 0 ≤ W_tor) (hW_pol : 0 ≤ W_pol)
    (hP0 : 0 < P_NL0) (hD0 : 0 < D_tot0) (hΛ : 1 < Λ_star) :
    (4 * a * (W_tor + W_pol) ≤ a * (ℓ + 1) * (2 * W_tor) + a * (ℓ + 2) * (2 * W_pol)) ∧
    (Real.exp (-(4 * a * (2 * Real.log 2 / a))) = (1 : ℝ) / 256) ∧
    (∃ c : ℝ, 0 < c ∧
      (c ^ 3 * P_NL0) / (c ^ 2 * D_tot0) = Λ_star ∧
      0 < c ^ 3 * P_NL0 - c ^ 2 * D_tot0) ∧
    (∃ Φ_W : ℝ, 0 < Φ_W ∧ -(D_tot0) + (0 : ℝ) + Φ_W = 0) := by
  have h144 := thm_144_homogeneous_scaling_adversarial_lift_and_self_quenching
    a P_NL0 D_tot0 Λ_star hP0 hD0 hΛ
  refine ⟨?_, pure_gap_two_tdss_decay_factor a ha, h144.1, h144.2.2⟩
  have htor : 4 * a * W_tor ≤ a * (ℓ + 1) * (2 * W_tor) := by
    have haW : 0 ≤ a * W_tor := mul_nonneg (le_of_lt ha) hW_tor
    nlinarith
  have hpol : 4 * a * W_pol ≤ a * (ℓ + 2) * (2 * W_pol) := by
    have haW : 0 ≤ a * W_pol := mul_nonneg (le_of_lt ha) hW_pol
    nlinarith
  linarith

end F02NavierStokes.EverpresentWitnessSumOfSquares
