import F02NavierStokes.ClayFourEscapeHatchesAndPiolaIdentity
import F02NavierStokes.RawConcentrationAndEnvelope
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics

/-!
# Module 30: Near-Axis Radial Péclet Barrier, Burgers–Lundgren Trichotomy, and Two-Scale Aspect-Ratio Vise

Machine-checked Lean 4.35.0 formalization of **Theorems 63–68**, certifying the complete
three-way analytical vise on axisymmetric 3D Navier–Stokes near-axis swirl (`H3-NearAxis`):

1. **Theorem 63 (`two_scale_axisymmetric_kinematic_windows_and_omega1_max_cap`):**
   - `HasDerivAt`-certified axisymmetric desingularized incompressibility
     `∂_r(r u_r) + r ∂_z u_z = 0` (`(1/r) ∂_r(r u_r) + ∂_z u_z = 0`) and cylindrical
     5D-Laplacian vorticity identity `ω_θ = ∂_z u_r - ∂_r u_z = -r Δ₅ ψ₁`.
   - Exact advective pancake kinematic triangle (`δ_r = R`, `δ_z ≤ R`, `p = 1 - 2 c_R`):
     exact barycentric polygon characterization on `{(1/2, 1/2), (2/5, 2/5), (3/8, 1/2)}`,
     exact area `1/160`, unique Energy = LH = Viscous triple point `(3/8, 1/2, 1/4, 9/8)`,
     strict open-polygon ceilings `p < 1/4`, `m < 9/8`, and general non-advective LP bound `p ≤ 1/4`.
   - Exact advective thin-ring kinematic triangle (`δ_r = δ_z = δ ≤ R`): exact algebraic
     equivalence to Escape Hatch #1's area-`1/120` triangle `𝒯` (Theorem 54) with triple point
     `(1/3, 1/2, 1/3, 7/6)` and strict ceilings `p < 1/3`, `m < 7/6`.
   - Single-radius `ω₁`-maximum-principle dynamical obstruction: unconditional cap
     `r|u_r| ≤ Γ₀² / ν` (`Pe_r ≤ Re_Γ²`), advective-balance cap `r|u_r| ≤ Γ₀` (`Pe_r ≤ Re_Γ`),
     and exponent-level closure `p ≤ 0` (`p_max = 0`) from both viscous and `τ` branches.
2. **Theorem 64 (`radial_drift_diffusion_liouville_duality_and_burgers_core_mode`):**
   - `HasDerivAt`-certified power-law radial inflow `u_r = -Pe ν / r`: exact steady solution
     `Γ'(r) = C r^(1 - Pe)`, boundary condition `Γ(0⁺) = 0 ↔ Pe < 2` (`Pe_crit = 2`), exact
     radial dissipation integral certifying `Pe_crit,diss = 1`, and `HasDerivAt`-certified
     smooth regularized stationary solutions for `Pe ≠ 2` and `Pe = 2`.
   - `HasDerivAt`-certified Liouville–Schrödinger reduction of the smooth regularized inflow
     `u_r(r) = -Pe ν r / (r₀² + r²)` via `Γ(r) = w(r)^(-1/2) ψ(r)` to
     `-ν ψ'' + V_eff(r) ψ = λ ψ` with exact potential
     `V_eff(r) = ν [3/(4 r²) + (Pe (Pe - 4) / 4) r² / (r₀² + r²)²]`.
   - Exact `Pe ↔ 4 - Pe` duality `V_eff(r; 4 - Pe) = V_eff(r; Pe)` and unique global minimum
     at `Pe = 2`.
   - `HasDerivAt`-certified exact Burgers-core ground mode `Γ₀(r) = r² exp(-α r² / (2 ν))`
     (`λ₀ = 2 α`) and Schrödinger ground state `ψ₀(x) = x^(3/2) exp(-Pe x² / 4)` (`E₀ = 2 Pe`),
     exact FTC/improper Gaussian moments yielding the exact first-order perturbation
     `⟨ΔV_lead⟩ = -16` (`λ̂₁⁽¹⁾ = 2 Pe - 16`, `λ₁⁽¹⁾ = 2 α - 16 ν / r₀²`), and exact
     level-crossing scale `Pe_×(Λ) = 8 Λ²`.
3. **Theorem 65 (`burgers_lundgren_self_similar_swirl_trichotomy`):**
   - `HasDerivAt`-certified exact axisymmetric Navier–Stokes swirl PDE solution
     `Γ(r, t) = A(t) r² exp(-r² / R(t)²)` under self-similar inflow `u_r(r, t) = -(c_R / (T - t)) r`
     for all `c_R ∈ ℝ`, with exact global maximum attainment
     `sup_{r ≥ 0} Γ(r, t) = Γ(R(t), t) = Γ_max(0) · R₀² / (R₀² + 4 ν s(t))`.
   - Exact three-regime trichotomy as `τ = T - t → 0⁺`:
     - `c_R < 1/2`: uniform positive survival floor `Γ_max(t) > Γ_max(0) R₀² / (R₀² + 4 ν T / (1 - 2 c_R))`;
     - `c_R = 1/2`: exact logarithmic decay `q = 1 < 3/2` and exact core radius
       `R(t)² = (τ / T)(R₀² + 4 ν T ln(T / τ))`;
     - `c_R > 1/2`: exact algebraic axis annihilation at rate `τ^(2 c_R - 1)` (`γ_Γ = 2 c_R - 1 > 0`),
       global upper bound, sharp asymptotic upper bound, and exact limit as `t → T⁻`.
4. **Theorem 66 (`five_architecture_dynamic_rescaling_circulation_viscosity_obstruction`):**
   - `HasDerivAt`-certified dynamic-rescaling viscosity-drift identity
     `d(ln ν_eff)/dt = C_ω (2 c_L - c_ω)` and exact `u₁, ω₁` rescaling chain rules.
   - Exact circulation–viscosity laws across all five architectures (isotropic `k = 0`,
     pancake `k = 2`, prolate `k = 1`, shifted 2D Boussinesq `k = 3/2`, shifted traveling
     wave `k = 2`) with `ν_eff,max = (ν / Γ) (R / δ)^k`.
   - Universal inequality `‖Γ̃‖_∞ ≤ Re_Γ · ν_eff,r` and exact two-horn obstruction:
     vanishing viscosity (`ν_eff,r → 0` / `m > 2 α`) annihilates swirl (`Γ̃ → 0`), while
     sustained swirl (`Γ̃ ≥ c₀ > 0`) forces `ν_eff,r ≥ c₀ / Re_Γ` and drives
     `ν_eff,max ≥ (c₀ / Re_Γ) (R / δ)^k → +∞` for every `k > 0` as `R / δ → +∞`.
5. **Theorem 67 (`z0_symmetry_plane_eigen_geometry_and_aspect_ratio_vise`):**
   - Exact `3×3` axisymmetric velocity-gradient matrix `A` on `z = 0`: `tr(A) = 0`,
     `ω = (-g, 0, 0)`, `skewPart A = skewOfOmega ω`, `S ω = a ω`, `ωᵀ S ω = a |ω|²`.
   - Exact invariants `Q = -[(a + b/2)² + (3/4) b²] ≤ 0` (independent of `g`),
     `R = -det A = a b (a + b)` (independent of `g`), eigenvector identity `-R = a³ + Q a`,
     `‖S‖_F² = 2 (a² + a b + b²) + ½ g²`, and `|σ̂| ≤ √2 |a| / |g|`.
   - Double-edged aspect-ratio vise: exact closed-form identity
     `σ̂² ((Re_Γ / (2 ρ²)) ν_eff,z + 2(a² + a b + b²)/a²) = 1`, sharp two-sided product bounds,
     coupling to Module 29 Theorem 57's `σ̂_crit = √6 / 9` threshold (`(R/δ_z)² > 15 ρ²`,
     `ν_eff,z > 15 ρ² / Re_Γ` for `|b| ≤ |a|`), and asymptotic blowup `σ̂ → 0⁺ ⇒ ν_eff,z → +∞`.
6. **Theorem 68 (`nonlocal_5d_biharmonic_log_window_and_wei_cutoff`):**
   - Exact FTC evaluation via `HasDerivAt` antiderivatives of the radial logarithmic shell
     integral `I_q(r_min, R, R₀) = ∫_{r_min}^R |ln(ρ / R₀)|^(-2q) / ρ dρ` across all four
     regimes (`q = 0`, `0 < q < 1/2`, `q = 1/2`, `q > 1/2`), with exact divergence for
     `q ∈ [0, 1/2]` and uniform boundedness `< L_R^(1 - 2q) / (2q - 1)` for `q > 1/2`.
   - Exact three-regime partition `[0, 1/2] ⊔ (1/2, 3/2) ⊔ [3/2, ∞)` unifying Burgers–Lundgren
     `c_R = 1/2` (`q = 1 ∈ (1/2, 3/2)`, `I₁ = 1/L_R - 1/L_min < 1/L_R`) with Wei's 2016
     regularity cutoff `q ≥ 3/2`.

Zero `sorry`, zero custom axioms, `-DautoImplicit=false`.
-/

namespace F02NavierStokes.NearAxisRadialPecletAndTwoScaleVise

open scoped BigOperators
open Matrix
open MeasureTheory
open Filter
open F02NavierStokes.LinearAlgebra3D hiding symPart skewPart
open F02NavierStokes.PressureHessianVieillefosseAndSelfDecompression
open F02NavierStokes.ClayFourEscapeHatchesAndPiolaIdentity

noncomputable section

-- ============================================================================
-- Section 0: Core Definitions & Elementary Calculus Helpers
-- ============================================================================

/-- Signed area of the triangle with vertices `(x₁, y₁), (x₂, y₂), (x₃, y₃)` in `ℝ²`. -/
def triArea (x₁ y₁ x₂ y₂ x₃ y₃ : ℝ) : ℝ :=
  (1 / 2 : ℝ) * |(x₂ - x₁) * (y₃ - y₁) - (x₃ - x₁) * (y₂ - y₁)|

/-- Effective Liouville–Schrödinger potential for the smooth regularized radial inflow
`u_r(r) = -Pe ν r / (r₀² + r²)`. -/
def liouvilleVeff (ν r₀ Pe r : ℝ) : ℝ :=
  ν * (3 / (4 * r ^ 2) + (Pe * (Pe - 4) / 4) * (r ^ 2 / (r₀ ^ 2 + r ^ 2) ^ 2))

/-- Symmetrizing Liouville weight `w(r) = (r₀² + r²)^(Pe / 2) / r`. -/
def liouvilleWeight (r₀ Pe r : ℝ) : ℝ :=
  (r₀ ^ 2 + r ^ 2) ^ (Pe / 2) / r

/-- Exact Burgers-core linear-inflow ground eigenfunction `Γ₀(r) = r² exp(-α r² / (2 ν))`. -/
def burgersCoreMode (α ν r : ℝ) : ℝ :=
  r ^ 2 * Real.exp (-(α * r ^ 2 / (2 * ν)))

/-- Exact unperturbed Schrödinger ground state `ψ₀(x) = x^(3/2) exp(-Pe x² / 4)`. -/
def burgersSchrodingerGround (Pe x : ℝ) : ℝ :=
  x ^ (3 / 2 : ℝ) * Real.exp (-(Pe * x ^ 2 / 4))

/-- Exact Burgers–Lundgren rescaled time clock `s(t)` satisfying `s(0) = 0` and
`s'(t) = T^(2 c_R) (T - t)^(-2 c_R)` on `t ∈ [0, T)`. -/
def blClock (c_R T t : ℝ) : ℝ :=
  if c_R = 1 / 2 then
    T * Real.log (T / (T - t))
  else
    (T / (2 * c_R - 1)) * ((T / (T - t)) ^ (2 * c_R - 1) - 1)

/-- Self-similar radial contraction factor `E(t) = ((T - t) / T)^(2 c_R)`. -/
def blScaleFactor (c_R T t : ℝ) : ℝ :=
  ((T - t) / T) ^ (2 * c_R)

/-- Burgers–Lundgren diffusive denominator `D(t) = R₀² + 4 ν s(t)`. -/
def blDenom (c_R T ν R₀ t : ℝ) : ℝ :=
  R₀ ^ 2 + 4 * ν * blClock c_R T t

/-- Burgers–Lundgren squared core radius `R(t)² = E(t) D(t)`. -/
def blRadiusSq (c_R T ν R₀ t : ℝ) : ℝ :=
  blScaleFactor c_R T t * blDenom c_R T ν R₀ t

/-- Burgers–Lundgren amplitude prefactor `A(t) = A₀ R₀⁴ / (D(t)² E(t))`. -/
def blAmp (c_R T ν R₀ A₀ t : ℝ) : ℝ :=
  A₀ * R₀ ^ 4 / ((blDenom c_R T ν R₀ t) ^ 2 * blScaleFactor c_R T t)

/-- Exact Burgers–Lundgren axisymmetric swirl circulation solution
`Γ(r, t) = A(t) r² exp(-r² / R(t)²)`. -/
def blGamma (c_R T ν R₀ A₀ r t : ℝ) : ℝ :=
  blAmp c_R T ν R₀ A₀ t * r ^ 2 * Real.exp (-(r ^ 2 / blRadiusSq c_R T ν R₀ t))

/-- Exact radial maximum `sup_{r ≥ 0} Γ(r, t) = (A₀ R₀² e⁻¹) · R₀² / (R₀² + 4 ν s(t))`. -/
def blGammaMax (c_R T ν R₀ A₀ t : ℝ) : ℝ :=
  (A₀ * R₀ ^ 2 * Real.exp (-1)) * (R₀ ^ 2 / blDenom c_R T ν R₀ t)

/-- Exact axisymmetric velocity-gradient matrix `A` on the odd-in-`z` symmetry plane `z = 0`
in cylindrical coordinates `(r, θ, z)`: `A_rr = a`, `A_θθ = b`, `A_zz = -(a + b)`, `A_θz = g`. -/
def z0VelGradMat (a b g : ℝ) : Mat3 :=
  Matrix.of
    ![![a, 0, 0],
      ![0, b, g],
      ![0, 0, -(a + b)]]

/-- Radial logarithmic shell integral `I_q(r_min, R, R₀) = ∫_{r_min}^R |ln(ρ / R₀)|^(-2q) / ρ dρ`. -/
def biharmonicLogShellIntegral (q r_min R R₀ : ℝ) : ℝ :=
  ∫ ρ in r_min..R, |Real.log (ρ / R₀)| ^ (-2 * q) / ρ

private lemma vec3_ext'' {u v : Vec3} (h0 : u 0 = v 0) (h1 : u 1 = v 1) (h2 : u 2 = v 2) :
    u = v := by
  funext i
  fin_cases i
  · exact h0
  · exact h1
  · exact h2

private lemma mat3_ext'' {A B : Mat3}
    (h00 : A 0 0 = B 0 0) (h01 : A 0 1 = B 0 1) (h02 : A 0 2 = B 0 2)
    (h10 : A 1 0 = B 1 0) (h11 : A 1 1 = B 1 1) (h12 : A 1 2 = B 1 2)
    (h20 : A 2 0 = B 2 0) (h21 : A 2 1 = B 2 1) (h22 : A 2 2 = B 2 2) :
    A = B := by
  ext i j
  fin_cases i <;> fin_cases j
  · exact h00
  · exact h01
  · exact h02
  · exact h10
  · exact h11
  · exact h12
  · exact h20
  · exact h21
  · exact h22

private lemma hsNormSq_expand' (M : Mat3) :
    hsNormSq M =
      M 0 0 ^ 2 + M 0 1 ^ 2 + M 0 2 ^ 2 +
      M 1 0 ^ 2 + M 1 1 ^ 2 + M 1 2 ^ 2 +
      M 2 0 ^ 2 + M 2 1 ^ 2 + M 2 2 ^ 2 := by
  rw [hsNormSq_eq_sum]
  simp only [Fin.sum_univ_three, Fin.isValue]
  ring

private lemma hasDerivAt_comp_log {f : ℝ → ℝ} {f' x : ℝ}
    (hf : HasDerivAt f f' x) (hpos : 0 < f x) :
    HasDerivAt (fun s => Real.log (f s)) (f' / f x) x := by
  have h := (F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_log_pos hpos).comp x hf
  refine h.congr_deriv ?_
  rw [div_eq_inv_mul]

private lemma hasDerivAt_comp_rpow {f : ℝ → ℝ} {f' x p : ℝ}
    (hf : HasDerivAt f f' x) (hpos : 0 < f x) :
    HasDerivAt (fun s => (f s) ^ p) (p * (f x) ^ (p - 1) * f') x := by
  have h := (F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_rpow_const_pos (p := p) hpos).comp x hf
  simpa only [Function.comp_def] using h

private lemma tendsto_inv_nhdsGT_zero' :
    Tendsto (fun x : ℝ => x⁻¹) (nhdsWithin 0 (Set.Ioi 0)) atTop :=
  tendsto_inv_nhdsGT_zero

private lemma tendsto_const_div_nhdsGT_zero {c : ℝ} (hc : 0 < c) :
    Tendsto (fun x : ℝ => c / x) (nhdsWithin 0 (Set.Ioi 0)) atTop := by
  have hrew : (fun x : ℝ => c / x) = fun x => c * x⁻¹ := by
    funext x; rw [div_eq_mul_inv]
  rw [hrew]
  exact Filter.Tendsto.const_mul_atTop hc tendsto_inv_nhdsGT_zero'

private lemma tendsto_rpow_pos_nhdsGT_zero {p : ℝ} (hp : 0 < p) :
    Tendsto (fun x : ℝ => x ^ p) (nhdsWithin 0 (Set.Ioi 0)) (nhds 0) := by
  have hc : ContinuousAt (fun x : ℝ => x ^ p) 0 :=
    (Real.continuous_rpow_const (le_of_lt hp)).continuousAt
  have h1 : Tendsto (fun x : ℝ => x ^ p) (nhdsWithin 0 (Set.Ioi 0)) (nhds ((0 : ℝ) ^ p)) :=
    hc.tendsto.mono_left nhdsWithin_le_nhds
  rwa [Real.zero_rpow (ne_of_gt hp)] at h1

private lemma tendsto_rpow_neg_nhdsGT_zero {p : ℝ} (hp : p < 0) :
    Tendsto (fun x : ℝ => x ^ p) (nhdsWithin 0 (Set.Ioi 0)) atTop := by
  have hpos : 0 < -p := by linarith only [hp]
  have h1 : Tendsto (fun x : ℝ => (x⁻¹) ^ (-p)) (nhdsWithin 0 (Set.Ioi 0)) atTop :=
    (tendsto_rpow_atTop hpos).comp tendsto_inv_nhdsGT_zero'
  refine h1.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with x (hx : 0 < x)
  rw [Real.inv_rpow (le_of_lt hx), ← Real.rpow_neg (le_of_lt hx), neg_neg]

private lemma tendsto_pow_mul_exp_neg_sq_atTop {a : ℝ} (ha : 0 < a) (k : ℕ) :
    Tendsto (fun R : ℝ => R ^ (2 * k) * Real.exp (-(a * R ^ 2))) atTop (nhds 0) := by
  have hsq : Tendsto (fun R : ℝ => a * R ^ 2) atTop atTop :=
    Filter.Tendsto.const_mul_atTop ha (tendsto_pow_atTop (by norm_num : 2 ≠ 0))
  have hbase : Tendsto (fun R : ℝ => (a * R ^ 2) ^ k * Real.exp (-(a * R ^ 2))) atTop (nhds 0) :=
    (Real.tendsto_pow_mul_exp_neg_atTop_nhds_zero k).comp hsq
  have hscaled := hbase.const_mul (a ^ k)⁻¹
  rw [mul_zero] at hscaled
  refine hscaled.congr fun R => ?_
  have hane : a ^ k ≠ 0 := pow_ne_zero k (ne_of_gt ha)
  rw [mul_pow, ← pow_mul]
  field_simp [hane]

-- ============================================================================
-- Section 1: Theorem 63 — Two-Scale Kinematic Windows & ω₁-Max-Principle Cap
-- ============================================================================

/-- **Theorem 63 (Two-Scale Axisymmetric Kinematic Windows & Single-Radius `ω₁`-Max-Principle Cap):**
1. **Desingularized axisymmetric incompressibility & 5D Laplacian vorticity (`HasDerivAt`):**
   For `u_r = -r ψ₁_z`, `u_z = 2 ψ₁ + r ψ₁_r` with commuting mixed partials `ψ₁_rz = ψ₁_zr`
   on `r > 0`:
   - `HasDerivAt (fun r' => r' * (-r' * ψ₁_z r' z)) (-2 r ψ₁_z - r² ψ₁_rz) r`,
   - `HasDerivAt (fun z' => 2 ψ₁ r z' + r ψ₁_r r z') (2 ψ₁_z + r ψ₁_zr) z`,
   - `∂_r(r u_r) + r ∂_z u_z = 0` and `(1/r) ∂_r(r u_r) + ∂_z u_z = 0`,
   - `∂_z u_r - ∂_r u_z = -r (ψ₁_rr + (3/r) ψ₁_r + ψ₁_zz)` (`ω_θ = -r Δ₅ ψ₁`).
2. **Advective pancake kinematic triangle (`δ_r = R`, `δ_z ≤ R`, `p = 1 - 2 c_R`, `m = 1 + c_δ - c_R`):**
   - Exact barycentric equivalence with `conv{(1/2, 1/2), (2/5, 2/5), (3/8, 1/2)}`,
   - Exact triangle area `1/160`,
   - Unique Energy = LH = Viscous triple point `(c_R, c_δ, p, m) = (3/8, 1/2, 1/4, 9/8)`,
   - Strict open-polygon ceilings `p < 1/4` and `m < 9/8`, plus general non-advective LP bound
     `2 p ≤ c_δ ∧ 2 p + c_δ ≤ 1 ∧ c_δ ≤ 1/2 ⇒ p ≤ 1/4`.
3. **Advective thin-ring kinematic triangle (`δ_r = δ_z = δ ≤ R`):**
   - Exact algebraic equivalence with Escape Hatch #1's triangle `𝒯` (Theorem 54) via
     `(α, β, m) = (c_δ, c_R, 1 + c_δ - c_R)`,
   - Exact barycentric equivalence with `conv{(1/2, 1/2), (2/5, 2/5), (1/3, 1/2)}`,
   - Exact triangle area `1/120`, unique triple point `(1/3, 1/2, 1/3, 7/6)`, and strict ceilings
     `p < 1/3` and `m < 7/6`.
4. **Single-radius `ω₁`-maximum-principle obstruction:**
   - Unconditional parabolic cap `r|u_r| ≤ Γ₀² / ν` and `Pe_r = r|u_r| / ν ≤ (Γ₀ / ν)² = Re_Γ²`
     (independent of `τ`),
   - Advective-balance cap (`r|u_r| · τ ≤ R²`): `r|u_r| ≤ Γ₀` and `Pe_r ≤ Re_Γ`,
   - Exponent-level LP closure: BOTH the viscous branch (`c_R ≤ c_min, 0 ≤ γ_Γ, p ≤ 2 c_R - 2 c_min - 2 γ_Γ`)
     and the `τ`-branch (`c_R ≤ 1/2, 0 ≤ γ_Γ, p ≤ 2 c_R - 1 - 2 γ_Γ`) force `p ≤ 0` (`p_max = 0`). -/
theorem two_scale_axisymmetric_kinematic_windows_and_omega1_max_cap :
    (∀ (ψ₁ ψ₁_r ψ₁_z ψ₁_rr ψ₁_rz ψ₁_zr ψ₁_zz : ℝ → ℝ → ℝ) (r z : ℝ),
      0 < r →
      HasDerivAt (fun r' => ψ₁ r' z) (ψ₁_r r z) r →
      HasDerivAt (fun z' => ψ₁ r z') (ψ₁_z r z) z →
      HasDerivAt (fun r' => ψ₁_r r' z) (ψ₁_rr r z) r →
      HasDerivAt (fun r' => ψ₁_z r' z) (ψ₁_rz r z) r →
      HasDerivAt (fun z' => ψ₁_r r z') (ψ₁_zr r z) z →
      HasDerivAt (fun z' => ψ₁_z r z') (ψ₁_zz r z) z →
      ψ₁_rz r z = ψ₁_zr r z →
      let dr_rur := -2 * r * ψ₁_z r z - r ^ 2 * ψ₁_rz r z
      let dz_uz := 2 * ψ₁_z r z + r * ψ₁_zr r z
      let dz_ur := -r * ψ₁_zz r z
      let dr_uz := 3 * ψ₁_r r z + r * ψ₁_rr r z
      HasDerivAt (fun r' => r' * (-r' * ψ₁_z r' z)) dr_rur r ∧
      HasDerivAt (fun z' => 2 * ψ₁ r z' + r * ψ₁_r r z') dz_uz z ∧
      dr_rur + r * dz_uz = 0 ∧
      dr_rur / r + dz_uz = 0 ∧
      HasDerivAt (fun z' => -r * ψ₁_z r z') dz_ur z ∧
      HasDerivAt (fun r' => 2 * ψ₁ r' z + r' * ψ₁_r r' z) dr_uz r ∧
      dz_ur - dr_uz = -r * (ψ₁_rr r z + (3 / r) * ψ₁_r r z + ψ₁_zz r z)) ∧
    ((∀ c_R c_δ : ℝ,
        (c_R ≤ c_δ ∧ c_δ ≤ 1 / 2 ∧ 2 ≤ 4 * c_R + c_δ) ↔
          ∃ w₁ w₂ w₃ : ℝ, 0 ≤ w₁ ∧ 0 ≤ w₂ ∧ 0 ≤ w₃ ∧ w₁ + w₂ + w₃ = 1 ∧
            c_R = w₁ * (1 / 2) + w₂ * (2 / 5) + w₃ * (3 / 8) ∧
            c_δ = w₁ * (1 / 2) + w₂ * (2 / 5) + w₃ * (1 / 2)) ∧
      triArea (1 / 2) (1 / 2) (2 / 5) (2 / 5) (3 / 8) (1 / 2) = 1 / 160 ∧
      (∀ c_R c_δ : ℝ,
        let p := 1 - 2 * c_R
        let m := 1 + c_δ - c_R
        ((4 * c_R + c_δ = 2 ∧ 4 * c_R - c_δ = 1) ↔
          (c_R = 3 / 8 ∧ c_δ = 1 / 2 ∧ p = 1 / 4 ∧ m = 9 / 8)) ∧
        (c_R ≤ c_δ → c_δ ≤ 1 / 2 → 2 ≤ 4 * c_R + c_δ → 1 < 4 * c_R - c_δ → 0 < p →
          p < 1 / 4 ∧ m < 9 / 8 ∧ 3 / 8 < c_R ∧ c_R < 1 / 2)) ∧
      (∀ c_δ p : ℝ, c_δ ≤ 1 / 2 → 2 * p ≤ c_δ → 2 * p + c_δ ≤ 1 → p ≤ 1 / 4)) ∧
    ((∀ c_R c_δ : ℝ,
        let α := c_δ
        let β := c_R
        let m := 1 + c_δ - c_R
        β = α - (m - 1) ∧
        4 * α + β - 2 * m = 3 * c_R + 2 * c_δ - 2 ∧
        2 * α + β - 2 * m + 1 = 3 * c_R - 1 ∧
        ((c_R ≤ c_δ ∧ c_δ ≤ 1 / 2 ∧ 2 ≤ 3 * c_R + 2 * c_δ) ↔
          ∃ w₁ w₂ w₃ : ℝ, 0 ≤ w₁ ∧ 0 ≤ w₂ ∧ 0 ≤ w₃ ∧ w₁ + w₂ + w₃ = 1 ∧
            c_R = w₁ * (1 / 2) + w₂ * (2 / 5) + w₃ * (1 / 3) ∧
            c_δ = w₁ * (1 / 2) + w₂ * (2 / 5) + w₃ * (1 / 2))) ∧
      triArea (1 / 2) (1 / 2) (2 / 5) (2 / 5) (1 / 3) (1 / 2) = 1 / 120 ∧
      (∀ c_R c_δ : ℝ,
        let p := 1 - 2 * c_R
        let m := 1 + c_δ - c_R
        ((3 * c_R + 2 * c_δ = 2 ∧ 3 * c_R = 1) ↔
          (c_R = 1 / 3 ∧ c_δ = 1 / 2 ∧ p = 1 / 3 ∧ m = 7 / 6)) ∧
        (c_R ≤ c_δ → c_δ ≤ 1 / 2 → 2 ≤ 3 * c_R + 2 * c_δ → 1 < 3 * c_R → 0 < p →
          p < 1 / 3 ∧ m < 7 / 6 ∧ 1 / 3 < c_R ∧ c_R < 1 / 2))) ∧
    ((∀ ν τ R δ_min Z_f Γ Γ₀ ω₁_max rur : ℝ,
        0 < ν → 0 < τ → 0 < R → 0 < δ_min → δ_min ≤ R → 0 < Z_f →
        0 ≤ Γ → Γ ≤ Γ₀ → 0 ≤ rur →
        ω₁_max ≤ min τ (δ_min ^ 2 / ν) * (Γ ^ 2 / (R ^ 4 * Z_f)) →
        rur ≤ R ^ 2 * Z_f * ω₁_max →
        rur ≤ Γ₀ ^ 2 / ν ∧
        rur / ν ≤ (Γ₀ / ν) ^ 2 ∧
        (rur * τ ≤ R ^ 2 → rur ≤ Γ₀ ∧ rur / ν ≤ Γ₀ / ν)) ∧
      (∀ c_R c_min γ_Γ p : ℝ,
        0 ≤ γ_Γ →
        ((c_R ≤ c_min → p ≤ 2 * c_R - 2 * c_min - 2 * γ_Γ → p ≤ 0) ∧
         (c_R ≤ 1 / 2 → p ≤ 2 * c_R - 1 - 2 * γ_Γ → p ≤ 0)))) := by
  refine ⟨?_, ⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩
  · -- Part (a): Axisymmetric desingularized incompressibility & 5D Laplacian vorticity
    intro ψ₁ ψ₁_r ψ₁_z ψ₁_rr ψ₁_rz ψ₁_zr ψ₁_zz r z hr hψr hψz hψrr hψrz hψzr hψzz hmix
    dsimp only
    have hrne : r ≠ 0 := ne_of_gt hr
    have hdr_rur : HasDerivAt (fun r' => r' * (-r' * ψ₁_z r' z))
        (-2 * r * ψ₁_z r z - r ^ 2 * ψ₁_rz r z) r := by
      have hsq : HasDerivAt (fun r' : ℝ => -(r' ^ 2)) (-(2 * r)) r := by
        have h2 := (hasDerivAt_pow 2 r).neg
        refine h2.congr_deriv ?_
        ring
      have hprod := hsq.fun_mul hψrz
      have hrew : (fun r' : ℝ => -(r' ^ 2) * ψ₁_z r' z) = fun r' => r' * (-r' * ψ₁_z r' z) := by
        funext r'; ring
      rw [hrew] at hprod
      refine hprod.congr_deriv ?_
      ring
    have hdz_uz : HasDerivAt (fun z' => 2 * ψ₁ r z' + r * ψ₁_r r z')
        (2 * ψ₁_z r z + r * ψ₁_zr r z) z := by
      exact (hψz.const_mul 2).fun_add (hψzr.const_mul r)
    have hdiv1 : (-2 * r * ψ₁_z r z - r ^ 2 * ψ₁_rz r z) + r * (2 * ψ₁_z r z + r * ψ₁_zr r z) = 0 := by
      rw [hmix]; ring
    have hdiv2 : (-2 * r * ψ₁_z r z - r ^ 2 * ψ₁_rz r z) / r + (2 * ψ₁_z r z + r * ψ₁_zr r z) = 0 := by
      field_simp [hrne]
      rw [hmix]; ring
    have hdz_ur : HasDerivAt (fun z' => -r * ψ₁_z r z') (-r * ψ₁_zz r z) z :=
      hψzz.const_mul (-r)
    have hdr_uz : HasDerivAt (fun r' => 2 * ψ₁ r' z + r' * ψ₁_r r' z)
        (3 * ψ₁_r r z + r * ψ₁_rr r z) r := by
      have h1 := hψr.const_mul 2
      have h2 := (hasDerivAt_id' r).fun_mul hψrr
      refine (h1.fun_add h2).congr_deriv ?_
      ring
    have hwt : (-r * ψ₁_zz r z) - (3 * ψ₁_r r z + r * ψ₁_rr r z) =
        -r * (ψ₁_rr r z + 3 / r * ψ₁_r r z + ψ₁_zz r z) := by
      field_simp [hrne]
      ring
    exact ⟨hdr_rur, hdz_uz, hdiv1, hdiv2, hdz_ur, hdr_uz, hwt⟩
  · -- Part (b1): Advective pancake barycentric triangle characterization
    intro c_R c_δ
    constructor
    · rintro ⟨h1, h2, h3⟩
      refine ⟨2 * (4 * c_R + c_δ - 2), 10 * (1 / 2 - c_δ), 8 * (c_δ - c_R), ?_, ?_, ?_, ?_, ?_, ?_⟩
      · linarith only [h3]
      · linarith only [h2]
      · linarith only [h1]
      · ring
      · ring
      · ring
    · rintro ⟨w₁, w₂, w₃, h1, h2, h3, hsum, hcR, hcδ⟩
      refine ⟨?_, ?_, ?_⟩ <;> linarith only [h1, h2, h3, hsum, hcR, hcδ]
  · -- Part (b2): Pancake triangle area = 1/160
    unfold triArea
    norm_num
  · -- Part (b3): Pancake triple point & strict ceilings
    intro c_R c_δ
    dsimp only
    constructor
    · constructor
      · rintro ⟨hE, hLH⟩
        exact ⟨by linarith only [hE, hLH], by linarith only [hE, hLH],
          by linarith only [hE, hLH], by linarith only [hE, hLH]⟩
      · rintro ⟨rfl, rfl, _, _⟩
        norm_num
    · intro h1 h2 hE hLH hp
      exact ⟨by linarith only [hE, hLH], by linarith only [h2, hE, hLH],
        by linarith only [hE, hLH], by linarith only [hp]⟩
  · -- Part (b4): General non-advective pancake LP bound p ≤ 1/4
    intro c_δ p hcδ h1 h2
    linarith only [hcδ, h1, h2]
  · -- Part (c1): Advective thin-ring Hatch #1 equivalence & barycentric triangle
    intro c_R c_δ
    dsimp only
    refine ⟨by ring, by ring, by ring, ?_⟩
    constructor
    · rintro ⟨h1, h2, h3⟩
      refine ⟨2 * (3 * c_R + 2 * c_δ - 2), 10 * (1 / 2 - c_δ), 6 * (c_δ - c_R), ?_, ?_, ?_, ?_, ?_, ?_⟩
      · linarith only [h3]
      · linarith only [h2]
      · linarith only [h1]
      · ring
      · ring
      · ring
    · rintro ⟨w₁, w₂, w₃, h1, h2, h3, hsum, hcR, hcδ⟩
      refine ⟨?_, ?_, ?_⟩ <;> linarith only [h1, h2, h3, hsum, hcR, hcδ]
  · -- Part (c2): Thin-ring triangle area = 1/120
    unfold triArea
    norm_num
  · -- Part (c3): Thin-ring triple point & strict ceilings
    intro c_R c_δ
    dsimp only
    constructor
    · constructor
      · rintro ⟨hE, hLH⟩
        exact ⟨by linarith only [hLH], by linarith only [hE, hLH],
          by linarith only [hLH], by linarith only [hE, hLH]⟩
      · rintro ⟨rfl, rfl, _, _⟩
        norm_num
    · intro h1 h2 hE hLH hp
      exact ⟨by linarith only [hLH], by linarith only [h2, hLH],
        by linarith only [hLH], by linarith only [hp]⟩
  · -- Part (d1): Single-radius ω₁-max-principle dimensional caps
    intro ν τ R δ_min Z_f Γ Γ₀ ω₁_max rur hν hτ hR hδ hδR hZf hΓ hΓ₀ hrur hω hrur_le
    have hRne : R ≠ 0 := ne_of_gt hR
    have hZfne : Z_f ≠ 0 := ne_of_gt hZf
    have hνne : ν ≠ 0 := ne_of_gt hν
    have hΓ₀_nn : 0 ≤ Γ₀ := le_trans hΓ hΓ₀
    have hΓ2 : Γ ^ 2 ≤ Γ₀ ^ 2 := by nlinarith only [hΓ, hΓ₀]
    have hδ2 : δ_min ^ 2 ≤ R ^ 2 := by nlinarith only [hδ, hδR]
    have hfac_nn : 0 ≤ Γ ^ 2 / (R ^ 4 * Z_f) := by positivity
    have hω_visc : ω₁_max ≤ (δ_min ^ 2 / ν) * (Γ ^ 2 / (R ^ 4 * Z_f)) :=
      le_trans hω (mul_le_mul_of_nonneg_right (min_le_right _ _) hfac_nn)
    have hω_tau : ω₁_max ≤ τ * (Γ ^ 2 / (R ^ 4 * Z_f)) :=
      le_trans hω (mul_le_mul_of_nonneg_right (min_le_left _ _) hfac_nn)
    have hrur_visc : rur ≤ Γ₀ ^ 2 / ν := by
      have h1 : rur ≤ R ^ 2 * Z_f * ((δ_min ^ 2 / ν) * (Γ ^ 2 / (R ^ 4 * Z_f))) :=
        le_trans hrur_le (mul_le_mul_of_nonneg_left hω_visc (by positivity))
      have h2 : R ^ 2 * Z_f * ((δ_min ^ 2 / ν) * (Γ ^ 2 / (R ^ 4 * Z_f))) =
          (δ_min ^ 2 / R ^ 2) * (Γ ^ 2 / ν) := by
        field_simp [hRne, hZfne, hνne]
      have h3 : δ_min ^ 2 / R ^ 2 ≤ 1 := (div_le_one (by positivity)).mpr hδ2
      have h4 : (δ_min ^ 2 / R ^ 2) * (Γ ^ 2 / ν) ≤ 1 * (Γ ^ 2 / ν) :=
        mul_le_mul_of_nonneg_right h3 (by positivity)
      have h5 : Γ ^ 2 / ν ≤ Γ₀ ^ 2 / ν := div_le_div_of_nonneg_right hΓ2 (le_of_lt hν)
      linarith only [h1, h2, h4, h5]
    have hPe_visc : rur / ν ≤ (Γ₀ / ν) ^ 2 := by
      have h1 : rur / ν ≤ (Γ₀ ^ 2 / ν) / ν := div_le_div_of_nonneg_right hrur_visc (le_of_lt hν)
      have h2 : (Γ₀ ^ 2 / ν) / ν = (Γ₀ / ν) ^ 2 := by field_simp [hνne]
      linarith only [h1, h2]
    refine ⟨hrur_visc, hPe_visc, ?_⟩
    intro hadv
    have hrur_tau : rur ≤ τ * Γ ^ 2 / R ^ 2 := by
      have h1 : rur ≤ R ^ 2 * Z_f * (τ * (Γ ^ 2 / (R ^ 4 * Z_f))) :=
        le_trans hrur_le (mul_le_mul_of_nonneg_left hω_tau (by positivity))
      have h2 : R ^ 2 * Z_f * (τ * (Γ ^ 2 / (R ^ 4 * Z_f))) = τ * Γ ^ 2 / R ^ 2 := by
        field_simp [hRne, hZfne]
      linarith only [h1, h2]
    have hsq : rur ^ 2 ≤ Γ₀ ^ 2 := by
      have hmul : rur * rur ≤ rur * (τ * Γ ^ 2 / R ^ 2) :=
        mul_le_mul_of_nonneg_left hrur_tau hrur
      have hrew : rur * (τ * Γ ^ 2 / R ^ 2) = (rur * τ / R ^ 2) * Γ ^ 2 := by ring
      have hratio : rur * τ / R ^ 2 ≤ 1 := (div_le_one (by positivity)).mpr hadv
      have hle : (rur * τ / R ^ 2) * Γ ^ 2 ≤ 1 * Γ ^ 2 :=
        mul_le_mul_of_nonneg_right hratio (sq_nonneg Γ)
      nlinarith only [hmul, hrew, hle, hΓ2]
    have hrur_adv : rur ≤ Γ₀ := by nlinarith only [hsq, hrur, hΓ₀_nn]
    exact ⟨hrur_adv, div_le_div_of_nonneg_right hrur_adv (le_of_lt hν)⟩
  · -- Part (d2): Exponent-level LP closure p ≤ 0 from both branches
    intro c_R c_min γ_Γ p hγ
    exact ⟨fun hc hp => by linarith only [hγ, hc, hp],
      fun hc hp => by linarith only [hγ, hc, hp]⟩

-- ============================================================================
-- Section 2: Theorem 64 — Radial Drift-Diffusion, Liouville Duality & Burgers Core
-- ============================================================================

private lemma hasDerivAt_liouville_weight_inv_sqrt {r₀ Pe r : ℝ} (hr₀ : 0 < r₀) (hr : 0 < r) :
    let Q := r₀ ^ 2 + r ^ 2
    let g : ℝ → ℝ := fun s => s ^ (1 / 2 : ℝ) * (r₀ ^ 2 + s ^ 2) ^ (-(Pe / 4))
    let φ : ℝ → ℝ := fun s => 1 / (2 * s) - Pe * s / (2 * (r₀ ^ 2 + s ^ 2))
    let φ' : ℝ := -(1 / (2 * r ^ 2)) - Pe * (r₀ ^ 2 - r ^ 2) / (2 * Q ^ 2)
    g r = (liouvilleWeight r₀ Pe r) ^ (-(1 / 2 : ℝ)) ∧
    0 < g r ∧
    HasDerivAt g (φ r * g r) r ∧
    HasDerivAt φ φ' r ∧
    HasDerivAt (fun s => φ s * g s) ((φ' + (φ r) ^ 2) * g r) r := by
  dsimp only
  have hQ : 0 < r₀ ^ 2 + r ^ 2 := by positivity
  have hQne : r₀ ^ 2 + r ^ 2 ≠ 0 := ne_of_gt hQ
  have hrne : r ≠ 0 := ne_of_gt hr
  have hg_eq : r ^ (1 / 2 : ℝ) * (r₀ ^ 2 + r ^ 2) ^ (-(Pe / 4)) =
      (liouvilleWeight r₀ Pe r) ^ (-(1 / 2 : ℝ)) := by
    unfold liouvilleWeight
    rw [Real.div_rpow (by positivity) (le_of_lt hr),
      ← Real.rpow_mul (le_of_lt hQ),
      Real.rpow_neg (le_of_lt hr), div_inv_eq_mul, mul_comm]
    congr 2
    ring
  have hg_pos : 0 < r ^ (1 / 2 : ℝ) * (r₀ ^ 2 + r ^ 2) ^ (-(Pe / 4)) := by positivity
  have hd_pow1 : HasDerivAt (fun s : ℝ => s ^ (1 / 2 : ℝ))
      ((1 / 2 : ℝ) * r ^ (1 / 2 - 1 : ℝ)) r :=
    F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_rpow_const_pos hr
  have hd_Q : HasDerivAt (fun s : ℝ => r₀ ^ 2 + s ^ 2) (2 * r) r := by
    have h := (hasDerivAt_pow 2 r).const_add (r₀ ^ 2)
    refine h.congr_deriv ?_
    ring
  have hd_pow2 : HasDerivAt (fun s : ℝ => (r₀ ^ 2 + s ^ 2) ^ (-(Pe / 4)))
      ((-(Pe / 4)) * (r₀ ^ 2 + r ^ 2) ^ (-(Pe / 4) - 1) * (2 * r)) r :=
    hasDerivAt_comp_rpow hd_Q hQ
  have hd_g : HasDerivAt (fun s => s ^ (1 / 2 : ℝ) * (r₀ ^ 2 + s ^ 2) ^ (-(Pe / 4)))
      ((1 / (2 * r) - Pe * r / (2 * (r₀ ^ 2 + r ^ 2))) *
        (r ^ (1 / 2 : ℝ) * (r₀ ^ 2 + r ^ 2) ^ (-(Pe / 4)))) r := by
    refine (hd_pow1.fun_mul hd_pow2).congr_deriv ?_
    have hr_sub : r ^ (1 / 2 - 1 : ℝ) = r ^ (1 / 2 : ℝ) / r := by
      rw [Real.rpow_sub hr, Real.rpow_one]
    have hQ_sub : (r₀ ^ 2 + r ^ 2) ^ (-(Pe / 4) - 1) =
        (r₀ ^ 2 + r ^ 2) ^ (-(Pe / 4)) / (r₀ ^ 2 + r ^ 2) := by
      rw [Real.rpow_sub hQ, Real.rpow_one]
    rw [hr_sub, hQ_sub]
    field_simp [hrne, hQne]
    ring
  have hd_φ : HasDerivAt (fun s => 1 / (2 * s) - Pe * s / (2 * (r₀ ^ 2 + s ^ 2)))
      (-(1 / (2 * r ^ 2)) - Pe * (r₀ ^ 2 - r ^ 2) / (2 * (r₀ ^ 2 + r ^ 2) ^ 2)) r := by
    have h1 : HasDerivAt (fun s : ℝ => 1 / (2 * s)) (-(1 / (2 * r ^ 2))) r := by
      have hd_den : HasDerivAt (fun s : ℝ => 2 * s) 2 r := by
        simpa using (hasDerivAt_id' r).const_mul (2 : ℝ)
      have h := (hasDerivAt_const r (1 : ℝ)).fun_div hd_den (by positivity)
      refine h.congr_deriv ?_
      field_simp [hrne]
      ring
    have h2 : HasDerivAt (fun s : ℝ => Pe * s / (2 * (r₀ ^ 2 + s ^ 2)))
        (Pe * (r₀ ^ 2 - r ^ 2) / (2 * (r₀ ^ 2 + r ^ 2) ^ 2)) r := by
      have hd_num : HasDerivAt (fun s : ℝ => Pe * s) Pe r := by
        simpa using (hasDerivAt_id' r).const_mul Pe
      have hd_den : HasDerivAt (fun s : ℝ => 2 * (r₀ ^ 2 + s ^ 2)) (4 * r) r := by
        refine (hd_Q.const_mul 2).congr_deriv ?_
        ring
      have h := hd_num.fun_div hd_den (by positivity)
      refine h.congr_deriv ?_
      field_simp [hQne]
      ring
    exact h1.fun_sub h2
  have hd_g' : HasDerivAt
      (fun s => (1 / (2 * s) - Pe * s / (2 * (r₀ ^ 2 + s ^ 2))) *
        (s ^ (1 / 2 : ℝ) * (r₀ ^ 2 + s ^ 2) ^ (-(Pe / 4))))
      (((-(1 / (2 * r ^ 2)) - Pe * (r₀ ^ 2 - r ^ 2) / (2 * (r₀ ^ 2 + r ^ 2) ^ 2)) +
        (1 / (2 * r) - Pe * r / (2 * (r₀ ^ 2 + r ^ 2))) ^ 2) *
        (r ^ (1 / 2 : ℝ) * (r₀ ^ 2 + r ^ 2) ^ (-(Pe / 4)))) r := by
    refine (hd_φ.fun_mul hd_g).congr_deriv ?_
    ring
  exact ⟨hg_eq, hg_pos, hd_g, hd_φ, hd_g'⟩

private lemma gaussian_odd_moment_limits {Pe : ℝ} (hPe : 0 < Pe) :
    Tendsto (fun R : ℝ => ∫ x in (0 : ℝ)..R, x ^ 3 * Real.exp (-(Pe * x ^ 2 / 2)))
      atTop (nhds (2 / Pe ^ 2)) ∧
    Tendsto (fun R : ℝ => ∫ x in (0 : ℝ)..R, x ^ 5 * Real.exp (-(Pe * x ^ 2 / 2)))
      atTop (nhds (8 / Pe ^ 3)) ∧
    Tendsto (fun R : ℝ => ∫ x in (0 : ℝ)..R, x ^ 7 * Real.exp (-(Pe * x ^ 2 / 2)))
      atTop (nhds (48 / Pe ^ 4)) := by
  set a : ℝ := Pe / 2
  have ha : 0 < a := by positivity
  have hane : a ≠ 0 := ne_of_gt ha
  have hPene : Pe ≠ 0 := ne_of_gt hPe
  have hexp_rw : ∀ x : ℝ, -(Pe * x ^ 2 / 2) = -(a * x ^ 2) := fun x => by dsimp only [a]; ring
  have hcont : ∀ m : ℕ, Continuous (fun x : ℝ => x ^ m * Real.exp (-(a * x ^ 2))) := fun m =>
    (continuous_pow m).mul (Real.continuous_exp.comp ((continuous_const.mul (continuous_pow 2)).neg))
  have hd_e : ∀ x : ℝ, HasDerivAt (fun s : ℝ => Real.exp (-(a * s ^ 2)))
      ((-2 * a * x) * Real.exp (-(a * x ^ 2))) x := fun x => by
    have h1 : HasDerivAt (fun s : ℝ => -(a * s ^ 2)) (-(a * (2 * x))) x := by
      have h2 := ((hasDerivAt_pow 2 x).const_mul a).neg
      refine h2.congr_deriv ?_; ring
    refine h1.exp.congr_deriv ?_; ring
  refine ⟨?_, ?_, ?_⟩
  · -- k = 1: ∫₀^R x³ e^(-a x²) dx → 1/(2 a²) = 2 / Pe²
    have heval : ∀ R : ℝ,
        (∫ x in (0 : ℝ)..R, x ^ 3 * Real.exp (-(Pe * x ^ 2 / 2))) =
          1 / (2 * a ^ 2) - (a * R ^ 2 + 1) / (2 * a ^ 2) * Real.exp (-(a * R ^ 2)) := by
      intro R
      simp_rw [hexp_rw]
      let F : ℝ → ℝ := fun x => -((a * x ^ 2 + 1) / (2 * a ^ 2)) * Real.exp (-(a * x ^ 2))
      have hF : ∀ x ∈ Set.uIcc (0 : ℝ) R, HasDerivAt F (x ^ 3 * Real.exp (-(a * x ^ 2))) x := by
        intro x _
        have hp : HasDerivAt (fun s : ℝ => -((a * s ^ 2 + 1) / (2 * a ^ 2)))
            (-(x / a)) x := by
          have hq := (((hasDerivAt_pow 2 x).const_mul a).add_const 1).div_const (2 * a ^ 2)
          refine hq.neg.congr_deriv ?_
          field_simp [hane]; ring
        refine (hp.fun_mul (hd_e x)).congr_deriv ?_
        field_simp [hane]; ring
      have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt hF ((hcont 3).intervalIntegrable 0 R)
      rw [hftc]
      dsimp only [F]
      simp only [sq, mul_zero, zero_add, neg_zero, Real.exp_zero, mul_one]
      ring
    simp_rw [heval]
    have hlim1 := (tendsto_pow_mul_exp_neg_sq_atTop ha 1).const_mul (1 / (2 * a))
    have hlim0 := (tendsto_pow_mul_exp_neg_sq_atTop ha 0).const_mul (1 / (2 * a ^ 2))
    have hlim_sub := (tendsto_const_nhds (x := 1 / (2 * a ^ 2))).sub (hlim1.add hlim0)
    have hval : 1 / (2 * a ^ 2) - (1 / (2 * a) * 0 + 1 / (2 * a ^ 2) * 0) = 2 / Pe ^ 2 := by
      dsimp only [a]; field_simp [hPene]; ring
    rw [hval] at hlim_sub
    refine hlim_sub.congr fun R => ?_
    field_simp [hane]; ring
  · -- k = 2: ∫₀^R x⁵ e^(-a x²) dx → 1/a³ = 8 / Pe³
    have heval : ∀ R : ℝ,
        (∫ x in (0 : ℝ)..R, x ^ 5 * Real.exp (-(Pe * x ^ 2 / 2))) =
          1 / a ^ 3 - (a ^ 2 * R ^ 4 + 2 * a * R ^ 2 + 2) / (2 * a ^ 3) * Real.exp (-(a * R ^ 2)) := by
      intro R
      simp_rw [hexp_rw]
      let F : ℝ → ℝ := fun x =>
        -((a ^ 2 * x ^ 4 + 2 * a * x ^ 2 + 2) / (2 * a ^ 3)) * Real.exp (-(a * x ^ 2))
      have hF : ∀ x ∈ Set.uIcc (0 : ℝ) R, HasDerivAt F (x ^ 5 * Real.exp (-(a * x ^ 2))) x := by
        intro x _
        have hp : HasDerivAt (fun s : ℝ => -((a ^ 2 * s ^ 4 + 2 * a * s ^ 2 + 2) / (2 * a ^ 3)))
            (-((2 * a * x ^ 3 + 2 * x) / a ^ 2)) x := by
          have h1 := ((hasDerivAt_pow 4 x).const_mul (a ^ 2)).fun_add
            ((hasDerivAt_pow 2 x).const_mul (2 * a))
          have h2 := (h1.add_const 2).div_const (2 * a ^ 3)
          refine h2.neg.congr_deriv ?_
          field_simp [hane]; ring
        refine (hp.fun_mul (hd_e x)).congr_deriv ?_
        field_simp [hane]; ring
      have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt hF ((hcont 5).intervalIntegrable 0 R)
      rw [hftc]
      dsimp only [F]
      simp only [zero_pow (by norm_num : 4 ≠ 0), zero_pow (by norm_num : 2 ≠ 0),
        mul_zero, zero_add, neg_zero, Real.exp_zero, mul_one]
      field_simp [hane]; ring
    simp_rw [heval]
    have hlim2 := (tendsto_pow_mul_exp_neg_sq_atTop ha 2).const_mul (1 / (2 * a))
    have hlim1 := (tendsto_pow_mul_exp_neg_sq_atTop ha 1).const_mul (1 / a ^ 2)
    have hlim0 := (tendsto_pow_mul_exp_neg_sq_atTop ha 0).const_mul (1 / a ^ 3)
    have hlim_sub := (tendsto_const_nhds (x := 1 / a ^ 3)).sub ((hlim2.add hlim1).add hlim0)
    have hval : 1 / a ^ 3 - (1 / (2 * a) * 0 + 1 / a ^ 2 * 0 + 1 / a ^ 3 * 0) = 8 / Pe ^ 3 := by
      dsimp only [a]; field_simp [hPene]; ring
    rw [hval] at hlim_sub
    refine hlim_sub.congr fun R => ?_
    field_simp [hane]; ring
  · -- k = 3: ∫₀^R x⁷ e^(-a x²) dx → 3/a⁴ = 48 / Pe⁴
    have heval : ∀ R : ℝ,
        (∫ x in (0 : ℝ)..R, x ^ 7 * Real.exp (-(Pe * x ^ 2 / 2))) =
          3 / a ^ 4 - (a ^ 3 * R ^ 6 + 3 * a ^ 2 * R ^ 4 + 6 * a * R ^ 2 + 6) / (2 * a ^ 4) *
            Real.exp (-(a * R ^ 2)) := by
      intro R
      simp_rw [hexp_rw]
      let F : ℝ → ℝ := fun x =>
        -((a ^ 3 * x ^ 6 + 3 * a ^ 2 * x ^ 4 + 6 * a * x ^ 2 + 6) / (2 * a ^ 4)) *
          Real.exp (-(a * x ^ 2))
      have hF : ∀ x ∈ Set.uIcc (0 : ℝ) R, HasDerivAt F (x ^ 7 * Real.exp (-(a * x ^ 2))) x := by
        intro x _
        have hp : HasDerivAt
            (fun s : ℝ => -((a ^ 3 * s ^ 6 + 3 * a ^ 2 * s ^ 4 + 6 * a * s ^ 2 + 6) / (2 * a ^ 4)))
            (-((3 * a ^ 2 * x ^ 5 + 6 * a * x ^ 3 + 6 * x) / a ^ 3)) x := by
          have h1 := ((hasDerivAt_pow 6 x).const_mul (a ^ 3)).fun_add
            ((hasDerivAt_pow 4 x).const_mul (3 * a ^ 2))
          have h2 := (h1.fun_add ((hasDerivAt_pow 2 x).const_mul (6 * a))).add_const 6
          refine (h2.div_const (2 * a ^ 4)).neg.congr_deriv ?_
          field_simp [hane]; ring
        refine (hp.fun_mul (hd_e x)).congr_deriv ?_
        field_simp [hane]; ring
      have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt hF ((hcont 7).intervalIntegrable 0 R)
      rw [hftc]
      dsimp only [F]
      simp only [zero_pow (by norm_num : 6 ≠ 0), zero_pow (by norm_num : 4 ≠ 0),
        zero_pow (by norm_num : 2 ≠ 0), mul_zero, zero_add, neg_zero, Real.exp_zero, mul_one]
      field_simp [hane]; ring
    simp_rw [heval]
    have hlim3 := (tendsto_pow_mul_exp_neg_sq_atTop ha 3).const_mul (1 / (2 * a))
    have hlim2 := (tendsto_pow_mul_exp_neg_sq_atTop ha 2).const_mul (3 / (2 * a ^ 2))
    have hlim1 := (tendsto_pow_mul_exp_neg_sq_atTop ha 1).const_mul (3 / a ^ 3)
    have hlim0 := (tendsto_pow_mul_exp_neg_sq_atTop ha 0).const_mul (3 / a ^ 4)
    have hlim_sub := (tendsto_const_nhds (x := 3 / a ^ 4)).sub (((hlim3.add hlim2).add hlim1).add hlim0)
    have hval : 3 / a ^ 4 - (1 / (2 * a) * 0 + 3 / (2 * a ^ 2) * 0 + 3 / a ^ 3 * 0 + 3 / a ^ 4 * 0) =
        48 / Pe ^ 4 := by
      dsimp only [a]; field_simp [hPene]; ring
    rw [hval] at hlim_sub
    refine hlim_sub.congr fun R => ?_
    field_simp [hane]; ring

/-- **Theorem 64 (Radial Drift-Diffusion, Liouville–Schrödinger Duality & Burgers-Core Mode):**
1. **Power-law radial inflow `u_r(r) = -Pe ν / r` (`HasDerivAt`) and critical thresholds:**
   - `Γ'(r) = C r^(1 - Pe)` solves `ν (Γ'' - Γ'/r) - u_r Γ' = 0` identically on `r > 0`.
   - For `Pe ≠ 2`, `Γ(r) = (C / (2 - Pe)) r^(2 - Pe)` has derivative `Γ'(r)`, satisfies
     `Γ(r) → 0` as `r → 0⁺` for `Pe < 2`, and diverges `|Γ(r)| → +∞` as `r → 0⁺` for `Pe > 2`,
     `C ≠ 0`; at `Pe = 2`, `Γ₂(r) = C ln r` solves the ODE and diverges `|Γ₂(r)| → +∞` (`Pe_crit = 2`).
   - Exact radial dissipation integral `∫_ε^R (r^(1 - Pe))² / r dr` converges uniformly as
     `ε → 0⁺` iff `Pe < 1`, and diverges to `+∞` for `Pe ≥ 1` (`Pe_crit,diss = 1`).
   - Smooth regularized stationary profiles `1 - (1 + r²/r₀²)^(1 - Pe/2)` (`Pe ≠ 2`) and
     `ln(1 + r²/r₀²)` (`Pe = 2`) satisfy the exact ODE for `u_r = -Pe ν r / (r₀² + r²)`.
2. **Smooth regularized inflow Liouville–Schrödinger reduction (`HasDerivAt`):**
   For `u_r(r) = -Pe ν r / (r₀² + r²)`, `w(r) = (r₀² + r²)^(Pe/2) / r`, and
   `Γ(r) = w(r)^(-1/2) ψ(r)`, the radial drift-diffusion eigenvalue equation
   `-ν (Γ'' - Γ'/r) + u_r Γ' = λ Γ` is identically equivalent to
   `-ν ψ'' + V_eff(r) ψ = λ ψ` with `V_eff(r) = ν [3/(4 r²) + (Pe (Pe - 4) / 4) r² / (r₀² + r²)²]`.
3. **Exact `Pe ↔ 4 - Pe` duality & unique minimum at `Pe = 2`:**
   `V_eff(r; 4 - Pe) = V_eff(r; Pe)` identically, and for `ν > 0, r > 0`,
   `V_eff(r; 2) ≤ V_eff(r; Pe)` with equality iff `Pe = 2`.
4. **Exact Burgers-core mode, first-order `-16` shift & level-crossing scale (`HasDerivAt`):**
   - `Γ₀(r) = r² exp(-α r² / (2 ν))` satisfies `-ν (Γ₀'' - Γ₀'/r) - α r Γ₀' = 2 α Γ₀`.
   - `ψ₀(x) = x^(3/2) exp(-Pe x² / 4)` satisfies `-ψ₀'' + (3/(4 x²) + (Pe²/4) x²) ψ₀ = 2 Pe ψ₀`.
   - Exact FTC Gaussian moments yield the Rayleigh–Schrödinger first-order shift
     `⟨ΔV_lead⟩ = (-Pe ⟨x²⟩ - (Pe²/2) ⟨x⁴⟩) = -16`, giving `λ̂₁⁽¹⁾(Pe) = 2 Pe - 16` and
     `λ₁⁽¹⁾ = 2 α - 16 ν / r₀²` (`α = Pe ν / r₀²`), and exact level-crossing threshold
     `Pe_×(Λ) = 8 Λ²` where `Pe² / (4 Λ²) = 2 Pe`. -/
theorem radial_drift_diffusion_liouville_duality_and_burgers_core_mode :
    ((∀ C ν Pe r : ℝ, 0 < ν → 0 < r →
        let Γ' : ℝ → ℝ := fun s => C * s ^ (1 - Pe)
        let Γ'' : ℝ := C * (1 - Pe) * r ^ (-Pe)
        let u_r : ℝ := -Pe * ν / r
        HasDerivAt Γ' Γ'' r ∧
        ν * (Γ'' - Γ' r / r) - u_r * Γ' r = 0) ∧
      (∀ C Pe : ℝ, Pe ≠ 2 →
        let Γ : ℝ → ℝ := fun s => (C / (2 - Pe)) * s ^ (2 - Pe)
        (∀ r : ℝ, 0 < r → HasDerivAt Γ (C * r ^ (1 - Pe)) r) ∧
        (Pe < 2 → Tendsto Γ (nhdsWithin 0 (Set.Ioi 0)) (nhds 0)) ∧
        (2 < Pe → C ≠ 0 → Tendsto (fun r => |Γ r|) (nhdsWithin 0 (Set.Ioi 0)) atTop)) ∧
      (∀ C : ℝ,
        (∀ r : ℝ, 0 < r → HasDerivAt (fun s => C * Real.log s) (C * r ^ (1 - (2 : ℝ))) r) ∧
        (C ≠ 0 → Tendsto (fun r => |C * Real.log r|) (nhdsWithin 0 (Set.Ioi 0)) atTop)) ∧
      (∀ Pe R : ℝ, 0 < R →
        (Pe ≠ 1 →
          (∀ ε : ℝ, 0 < ε → ε < R →
            (∫ r in ε..R, (r ^ (1 - Pe)) ^ 2 / r) =
              (R ^ (2 - 2 * Pe) - ε ^ (2 - 2 * Pe)) / (2 * (1 - Pe))) ∧
          (Pe < 1 →
            (∀ ε : ℝ, 0 < ε → ε < R →
              (∫ r in ε..R, (r ^ (1 - Pe)) ^ 2 / r) < R ^ (2 - 2 * Pe) / (2 * (1 - Pe))) ∧
            Tendsto (fun ε => ∫ r in ε..R, (r ^ (1 - Pe)) ^ 2 / r)
              (nhdsWithin 0 (Set.Ioi 0)) (nhds (R ^ (2 - 2 * Pe) / (2 * (1 - Pe))))) ∧
          (1 < Pe →
            Tendsto (fun ε => ∫ r in ε..R, (r ^ (1 - Pe)) ^ 2 / r)
              (nhdsWithin 0 (Set.Ioi 0)) atTop)) ∧
        (Pe = 1 →
          (∀ ε : ℝ, 0 < ε → ε < R →
            (∫ r in ε..R, (r ^ (1 - Pe)) ^ 2 / r) = Real.log (R / ε)) ∧
          Tendsto (fun ε => ∫ r in ε..R, (r ^ (1 - Pe)) ^ 2 / r)
            (nhdsWithin 0 (Set.Ioi 0)) atTop)) ∧
      (∀ ν r₀ Pe r : ℝ, 0 < ν → 0 < r₀ → 0 < r →
        let u_r : ℝ := -Pe * ν * r / (r₀ ^ 2 + r ^ 2)
        (Pe ≠ 2 →
          let G : ℝ → ℝ := fun s => 1 - (1 + s ^ 2 / r₀ ^ 2) ^ (1 - Pe / 2)
          let G' : ℝ → ℝ := fun s => (Pe - 2) * (s / r₀ ^ 2) * (1 + s ^ 2 / r₀ ^ 2) ^ (-(Pe / 2))
          let G'' : ℝ :=
            (Pe - 2) * (1 / r₀ ^ 2) * (1 + r ^ 2 / r₀ ^ 2) ^ (-(Pe / 2)) *
              (1 - Pe * (r ^ 2 / r₀ ^ 2) / (1 + r ^ 2 / r₀ ^ 2))
          HasDerivAt G (G' r) r ∧ HasDerivAt G' G'' r ∧
          ν * (G'' - G' r / r) - u_r * G' r = 0) ∧
        (Pe = 2 →
          let G₂ : ℝ → ℝ := fun s => Real.log (1 + s ^ 2 / r₀ ^ 2)
          let G₂' : ℝ → ℝ := fun s => 2 * s / (r₀ ^ 2 + s ^ 2)
          let G₂'' : ℝ := 2 * (r₀ ^ 2 - r ^ 2) / (r₀ ^ 2 + r ^ 2) ^ 2
          HasDerivAt G₂ (G₂' r) r ∧ HasDerivAt G₂' G₂'' r ∧
          ν * (G₂'' - G₂' r / r) - u_r * G₂' r = 0))) ∧
    (∀ (ν r₀ Pe r lam : ℝ) (ψ ψ' : ℝ → ℝ) (ψ'' : ℝ),
      0 < ν → 0 < r₀ → 0 < r →
      (∀ s : ℝ, 0 < s → HasDerivAt ψ (ψ' s) s) →
      HasDerivAt ψ' ψ'' r →
      let g : ℝ → ℝ := fun s => (liouvilleWeight r₀ Pe s) ^ (-(1 / 2 : ℝ))
      let φ : ℝ → ℝ := fun s => 1 / (2 * s) - Pe * s / (2 * (r₀ ^ 2 + s ^ 2))
      let Γ : ℝ → ℝ := fun s => g s * ψ s
      let Γ' : ℝ → ℝ := fun s => φ s * g s * ψ s + g s * ψ' s
      let Γ'' : ℝ :=
        ((-(1 / (2 * r ^ 2)) - Pe * (r₀ ^ 2 - r ^ 2) / (2 * (r₀ ^ 2 + r ^ 2) ^ 2)) + (φ r) ^ 2) *
          g r * ψ r + 2 * (φ r * g r) * ψ' r + g r * ψ''
      let u_r : ℝ := -Pe * ν * r / (r₀ ^ 2 + r ^ 2)
      HasDerivAt Γ (Γ' r) r ∧
      HasDerivAt Γ' Γ'' r ∧
      (liouvilleWeight r₀ Pe r) ^ (1 / 2 : ℝ) * (-ν * (Γ'' - Γ' r / r) + u_r * Γ' r) =
        -ν * ψ'' + liouvilleVeff ν r₀ Pe r * ψ r ∧
      ((-ν * (Γ'' - Γ' r / r) + u_r * Γ' r = lam * Γ r) ↔
        (-ν * ψ'' + liouvilleVeff ν r₀ Pe r * ψ r = lam * ψ r))) ∧
    ((∀ ν r₀ Pe r : ℝ,
        liouvilleVeff ν r₀ (4 - Pe) r = liouvilleVeff ν r₀ Pe r ∧
        liouvilleVeff ν r₀ Pe r - liouvilleVeff ν r₀ 2 r =
          ν * ((Pe - 2) ^ 2 / 4) * (r ^ 2 / (r₀ ^ 2 + r ^ 2) ^ 2)) ∧
      (∀ ν r₀ Pe r : ℝ, 0 < ν → 0 < r →
        liouvilleVeff ν r₀ 2 r ≤ liouvilleVeff ν r₀ Pe r ∧
        (liouvilleVeff ν r₀ Pe r = liouvilleVeff ν r₀ 2 r ↔ Pe = 2))) ∧
    ((∀ α ν r : ℝ, 0 < ν → 0 < r →
        let Γ₀' : ℝ → ℝ := fun s => (2 * s - α * s ^ 3 / ν) * Real.exp (-(α * s ^ 2 / (2 * ν)))
        let Γ₀'' : ℝ :=
          (2 - 5 * α * r ^ 2 / ν + α ^ 2 * r ^ 4 / ν ^ 2) * Real.exp (-(α * r ^ 2 / (2 * ν)))
        HasDerivAt (burgersCoreMode α ν) (Γ₀' r) r ∧
        HasDerivAt Γ₀' Γ₀'' r ∧
        -ν * (Γ₀'' - Γ₀' r / r) - α * r * Γ₀' r = 2 * α * burgersCoreMode α ν r) ∧
      (∀ Pe x : ℝ, 0 < x →
        let ψ₀' : ℝ → ℝ := fun s =>
          ((3 / 2 : ℝ) * s ^ (1 / 2 : ℝ) - (Pe / 2) * s ^ (5 / 2 : ℝ)) *
            Real.exp (-(Pe * s ^ 2 / 4))
        let ψ₀'' : ℝ :=
          (3 / (4 * x ^ 2) - 2 * Pe + (Pe ^ 2 / 4) * x ^ 2) * burgersSchrodingerGround Pe x
        HasDerivAt (burgersSchrodingerGround Pe) (ψ₀' x) x ∧
        HasDerivAt ψ₀' ψ₀'' x ∧
        -ψ₀'' + (3 / (4 * x ^ 2) + (Pe ^ 2 / 4) * x ^ 2) * burgersSchrodingerGround Pe x =
          2 * Pe * burgersSchrodingerGround Pe x) ∧
      (∀ Pe ν r₀ : ℝ, 0 < Pe → 0 < ν → 0 < r₀ →
        let α := Pe * ν / r₀ ^ 2
        Tendsto (fun R : ℝ =>
            ∫ x in (0 : ℝ)..R, (burgersSchrodingerGround Pe x) ^ 2)
          atTop (nhds (2 / Pe ^ 2)) ∧
        Tendsto (fun R : ℝ =>
            ∫ x in (0 : ℝ)..R, (-Pe * x ^ 2 - (Pe ^ 2 / 2) * x ^ 4) *
              (burgersSchrodingerGround Pe x) ^ 2)
          atTop (nhds (-32 / Pe ^ 2)) ∧
        (-32 / Pe ^ 2) / (2 / Pe ^ 2) = -16 ∧
        (ν / r₀ ^ 2) * (2 * Pe - 16) = 2 * α - 16 * ν / r₀ ^ 2) ∧
      (∀ Pe Λ : ℝ, 0 < Pe → 0 < Λ →
        (Pe ^ 2 / (4 * Λ ^ 2) = 2 * Pe ↔ Pe = 8 * Λ ^ 2) ∧
        (Pe ^ 2 / (4 * Λ ^ 2) < 2 * Pe ↔ Pe < 8 * Λ ^ 2) ∧
        (2 * Pe < Pe ^ 2 / (4 * Λ ^ 2) ↔ 8 * Λ ^ 2 < Pe))) := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ?_, ⟨?_, ?_⟩, ⟨?_, ?_, ?_, ?_⟩⟩
  · -- Part (a1): Power-law radial inflow ODE via HasDerivAt
    intro C ν Pe r hν hr
    dsimp only
    have hrne : r ≠ 0 := ne_of_gt hr
    have hd : HasDerivAt (fun s : ℝ => C * s ^ (1 - Pe)) (C * (1 - Pe) * r ^ (-Pe)) r := by
      have h1 := (F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_rpow_const_pos (p := 1 - Pe) hr).const_mul C
      refine h1.congr_deriv ?_
      have hexp : 1 - Pe - 1 = -Pe := by ring
      rw [hexp]
      ring
    refine ⟨hd, ?_⟩
    have hdiv : r ^ (1 - Pe) / r = r ^ (-Pe) := by
      rw [← Real.rpow_sub_one hrne]
      congr 1; ring
    have hrew : ν * (C * (1 - Pe) * r ^ (-Pe) - C * r ^ (1 - Pe) / r) -
        (-Pe * ν / r) * (C * r ^ (1 - Pe)) =
        ν * C * ((1 - Pe) * r ^ (-Pe) - r ^ (1 - Pe) / r + Pe * (r ^ (1 - Pe) / r)) := by
      ring
    rw [hrew, hdiv]
    ring
  · -- Part (a2): Power-law boundary behavior Γ(0⁺) = 0 ↔ Pe < 2
    intro C Pe hPe2
    dsimp only
    have h2ne : 2 - Pe ≠ 0 := sub_ne_zero.mpr (Ne.symm hPe2)
    refine ⟨?_, ?_, ?_⟩
    · intro r hr
      have h1 := (F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_rpow_const_pos (p := 2 - Pe) hr).const_mul (C / (2 - Pe))
      refine h1.congr_deriv ?_
      have hexp : 2 - Pe - 1 = 1 - Pe := by ring
      rw [hexp]
      field_simp [h2ne]
    · intro hlt
      have hpos : 0 < 2 - Pe := by linarith only [hlt]
      have hmul := (tendsto_rpow_pos_nhdsGT_zero hpos).const_mul (C / (2 - Pe))
      simpa only [mul_zero] using hmul
    · intro hgt hCne
      have hneg : 2 - Pe < 0 := by linarith only [hgt]
      have hcpos : 0 < |C / (2 - Pe)| := abs_pos.mpr (div_ne_zero hCne h2ne)
      have h1 := Filter.Tendsto.const_mul_atTop hcpos (tendsto_rpow_neg_nhdsGT_zero hneg)
      refine h1.congr' ?_
      filter_upwards [self_mem_nhdsWithin] with r (hr : 0 < r)
      rw [abs_mul, abs_of_pos (Real.rpow_pos_of_pos hr _)]
  · -- Part (a3): Pe = 2 logarithmic boundary solution
    intro C
    refine ⟨?_, ?_⟩
    · intro r hr
      have h1 := (F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_log_pos hr).const_mul C
      refine h1.congr_deriv ?_
      have hexp : (1 - (2 : ℝ)) = -1 := by norm_num
      rw [hexp, Real.rpow_neg_one]
    · intro hCne
      have h1 : Tendsto (fun r : ℝ => Real.log (r⁻¹)) (nhdsWithin 0 (Set.Ioi 0)) atTop :=
        Real.tendsto_log_atTop.comp tendsto_inv_nhdsGT_zero'
      have h2 := Filter.Tendsto.const_mul_atTop (abs_pos.mpr hCne) h1
      refine h2.congr' ?_
      filter_upwards [Ioo_mem_nhdsGT (by norm_num : (0 : ℝ) < 1)] with r hr
      have hlog_neg : Real.log r < 0 := Real.log_neg hr.1 hr.2
      rw [Real.log_inv, abs_mul, abs_of_neg hlog_neg]
  · -- Part (a4): Radial dissipation integral threshold Pe_crit,diss = 1
    intro Pe R hR
    refine ⟨?_, ?_⟩
    · intro hPe1
      have h2ne : 2 * (1 - Pe) ≠ 0 := by intro h; apply hPe1; linarith only [h]
      have heval : ∀ ε : ℝ, 0 < ε → ε < R →
          (∫ r in ε..R, (r ^ (1 - Pe)) ^ 2 / r) =
            (R ^ (2 - 2 * Pe) - ε ^ (2 - 2 * Pe)) / (2 * (1 - Pe)) := by
        intro ε hε hεR
        have hrew : Set.EqOn (fun r : ℝ => (r ^ (1 - Pe)) ^ 2 / r)
            (fun r : ℝ => r ^ (1 - 2 * Pe)) (Set.uIcc ε R) := by
          intro r hr
          dsimp only
          rw [Set.uIcc_of_le (le_of_lt hεR)] at hr
          have hrpos : 0 < r := lt_of_lt_of_le hε hr.1
          rw [← Real.rpow_natCast (r ^ (1 - Pe)) 2, ← Real.rpow_mul (le_of_lt hrpos),
            ← Real.rpow_sub_one (ne_of_gt hrpos)]
          congr 1; ring
        rw [intervalIntegral.integral_congr hrew]
        let F : ℝ → ℝ := fun r => r ^ (2 - 2 * Pe) / (2 * (1 - Pe))
        have hF : ∀ r ∈ Set.uIcc ε R, HasDerivAt F (r ^ (1 - 2 * Pe)) r := by
          intro r hr
          rw [Set.uIcc_of_le (le_of_lt hεR)] at hr
          have hrpos : 0 < r := lt_of_lt_of_le hε hr.1
          have h1 := (F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_rpow_const_pos (p := 2 - 2 * Pe) hrpos).div_const (2 * (1 - Pe))
          refine h1.congr_deriv ?_
          have hexp : 2 - 2 * Pe - 1 = 1 - 2 * Pe := by ring
          rw [hexp]
          field_simp [h2ne]
        have hcont : ContinuousOn (fun r : ℝ => r ^ (1 - 2 * Pe)) (Set.Icc ε R) := by
          intro r hr
          have hrne : r ≠ 0 := ne_of_gt (lt_of_lt_of_le hε hr.1)
          exact (Real.continuousAt_rpow_const r (1 - 2 * Pe) (Or.inl hrne)).continuousWithinAt
        have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt hF
          (hcont.intervalIntegrable_of_Icc (le_of_lt hεR))
        rw [hftc]
        dsimp only [F]
        ring
      refine ⟨heval, ?_, ?_⟩
      · intro hlt
        have hpos : 0 < 2 - 2 * Pe := by linarith only [hlt]
        have hden_pos : 0 < 2 * (1 - Pe) := by linarith only [hlt]
        refine ⟨?_, ?_⟩
        · intro ε hε hεR
          rw [heval ε hε hεR]
          have hεp : 0 < ε ^ (2 - 2 * Pe) := Real.rpow_pos_of_pos hε _
          exact div_lt_div_of_pos_right (by linarith only [hεp]) hden_pos
        · have h0 : Tendsto (fun ε : ℝ => ε ^ (2 - 2 * Pe)) (nhdsWithin 0 (Set.Ioi 0)) (nhds 0) :=
            tendsto_rpow_pos_nhdsGT_zero hpos
          have hlim := ((tendsto_const_nhds (x := R ^ (2 - 2 * Pe))).sub h0).div_const (2 * (1 - Pe))
          rw [sub_zero] at hlim
          refine hlim.congr' ?_
          filter_upwards [Ioo_mem_nhdsGT hR] with ε hε
          exact (heval ε hε.1 hε.2).symm
      · intro hgt
        have hneg : 2 - 2 * Pe < 0 := by linarith only [hgt]
        have hden_pos : 0 < 2 * (Pe - 1) := by linarith only [hgt]
        have h1 := Filter.Tendsto.const_mul_atTop (inv_pos.mpr hden_pos)
          ((tendsto_rpow_neg_nhdsGT_zero hneg).atTop_add
            (tendsto_const_nhds (x := -(R ^ (2 - 2 * Pe)))))
        refine h1.congr' ?_
        filter_upwards [Ioo_mem_nhdsGT hR] with ε hε
        rw [heval ε hε.1 hε.2]
        have hne1 : 2 * (1 - Pe) ≠ 0 := by linarith only [hgt]
        have hne2 : 2 * (Pe - 1) ≠ 0 := by linarith only [hgt]
        have hsym : (2 * (Pe - 1))⁻¹ * (ε ^ (2 - 2 * Pe) + -(R ^ (2 - 2 * Pe))) =
            (R ^ (2 - 2 * Pe) - ε ^ (2 - 2 * Pe)) / (2 * (1 - Pe)) := by
          field_simp [hne1, hne2]; ring
        exact hsym
    · intro hPe1
      subst hPe1
      have heval : ∀ ε : ℝ, 0 < ε → ε < R →
          (∫ r in ε..R, (r ^ (1 - (1 : ℝ))) ^ 2 / r) = Real.log (R / ε) := by
        intro ε hε hεR
        have hrew : Set.EqOn (fun r : ℝ => (r ^ (1 - (1 : ℝ))) ^ 2 / r)
            (fun r : ℝ => r⁻¹) (Set.uIcc ε R) := by
          intro r _
          simp only [sub_self, Real.rpow_zero, one_pow, one_div]
        rw [intervalIntegral.integral_congr hrew]
        have hF : ∀ r ∈ Set.uIcc ε R, HasDerivAt Real.log r⁻¹ r := by
          intro r hr
          rw [Set.uIcc_of_le (le_of_lt hεR)] at hr
          exact F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_log_pos (lt_of_lt_of_le hε hr.1)
        have hcont : ContinuousOn (fun r : ℝ => r⁻¹) (Set.Icc ε R) := by
          intro r hr
          exact (continuousAt_inv₀ (ne_of_gt (lt_of_lt_of_le hε hr.1))).continuousWithinAt
        rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hF
          (hcont.intervalIntegrable_of_Icc (le_of_lt hεR)), Real.log_div (ne_of_gt hR) (ne_of_gt hε)]
      refine ⟨heval, ?_⟩
      have h1 : Tendsto (fun ε : ℝ => Real.log (R / ε)) (nhdsWithin 0 (Set.Ioi 0)) atTop :=
        Real.tendsto_log_atTop.comp (tendsto_const_div_nhdsGT_zero hR)
      refine h1.congr' ?_
      filter_upwards [Ioo_mem_nhdsGT hR] with ε hε
      exact (heval ε hε.1 hε.2).symm
  · -- Part (a5): Smooth regularized stationary profiles (Pe ≠ 2 and Pe = 2)
    intro ν r₀ Pe r hν hr₀ hr
    dsimp only
    have hr₀ne : r₀ ≠ 0 := ne_of_gt hr₀
    have hrne : r ≠ 0 := ne_of_gt hr
    have hu_pos : 0 < 1 + r ^ 2 / r₀ ^ 2 := by positivity
    have hune : 1 + r ^ 2 / r₀ ^ 2 ≠ 0 := ne_of_gt hu_pos
    have hQne : r₀ ^ 2 + r ^ 2 ≠ 0 := by positivity
    have hd_u : HasDerivAt (fun s : ℝ => 1 + s ^ 2 / r₀ ^ 2) (2 * r / r₀ ^ 2) r := by
      have h := ((hasDerivAt_pow 2 r).div_const (r₀ ^ 2)).const_add 1
      refine h.congr_deriv ?_; ring
    refine ⟨?_, ?_⟩
    · intro hPe2
      have hd1 : HasDerivAt (fun s : ℝ => 1 - (1 + s ^ 2 / r₀ ^ 2) ^ (1 - Pe / 2))
          ((Pe - 2) * (r / r₀ ^ 2) * (1 + r ^ 2 / r₀ ^ 2) ^ (-(Pe / 2))) r := by
        have h := (hasDerivAt_comp_rpow (p := 1 - Pe / 2) hd_u hu_pos).const_sub 1
        refine h.congr_deriv ?_
        have hexp : 1 - Pe / 2 - 1 = -(Pe / 2) := by ring
        rw [hexp]; ring
      have hd2 : HasDerivAt
          (fun s : ℝ => (Pe - 2) * (s / r₀ ^ 2) * (1 + s ^ 2 / r₀ ^ 2) ^ (-(Pe / 2)))
          ((Pe - 2) * (1 / r₀ ^ 2) * (1 + r ^ 2 / r₀ ^ 2) ^ (-(Pe / 2)) *
            (1 - Pe * (r ^ 2 / r₀ ^ 2) / (1 + r ^ 2 / r₀ ^ 2))) r := by
        have hA : HasDerivAt (fun s : ℝ => (Pe - 2) * (s / r₀ ^ 2)) ((Pe - 2) * (1 / r₀ ^ 2)) r := by
          have h := ((hasDerivAt_id' r).div_const (r₀ ^ 2)).const_mul (Pe - 2)
          refine h.congr_deriv ?_; ring
        have hB : HasDerivAt (fun s : ℝ => (1 + s ^ 2 / r₀ ^ 2) ^ (-(Pe / 2)))
            ((-(Pe / 2)) * (1 + r ^ 2 / r₀ ^ 2) ^ (-(Pe / 2) - 1) * (2 * r / r₀ ^ 2)) r :=
          hasDerivAt_comp_rpow hd_u hu_pos
        refine (hA.fun_mul hB).congr_deriv ?_
        have hsub : (1 + r ^ 2 / r₀ ^ 2) ^ (-(Pe / 2) - 1) =
            (1 + r ^ 2 / r₀ ^ 2) ^ (-(Pe / 2)) / (1 + r ^ 2 / r₀ ^ 2) := by
          rw [Real.rpow_sub hu_pos, Real.rpow_one]
        rw [hsub]
        field_simp [hune, hr₀ne]
        ring
      refine ⟨hd1, hd2, ?_⟩
      field_simp [hrne, hr₀ne, hune, hQne]
      ring
    · intro hPe2
      subst hPe2
      have hd1 : HasDerivAt (fun s : ℝ => Real.log (1 + s ^ 2 / r₀ ^ 2))
          (2 * r / (r₀ ^ 2 + r ^ 2)) r := by
        refine (hasDerivAt_comp_log hd_u hu_pos).congr_deriv ?_
        field_simp [hr₀ne, hQne]
      have hd2 : HasDerivAt (fun s : ℝ => 2 * s / (r₀ ^ 2 + s ^ 2))
          (2 * (r₀ ^ 2 - r ^ 2) / (r₀ ^ 2 + r ^ 2) ^ 2) r := by
        have hnum : HasDerivAt (fun s : ℝ => 2 * s) 2 r := by
          simpa using (hasDerivAt_id' r).const_mul (2 : ℝ)
        have hden : HasDerivAt (fun s : ℝ => r₀ ^ 2 + s ^ 2) (2 * r) r := by
          have h := (hasDerivAt_pow 2 r).const_add (r₀ ^ 2)
          refine h.congr_deriv ?_; ring
        refine (hnum.fun_div hden hQne).congr_deriv ?_
        ring
      refine ⟨hd1, hd2, ?_⟩
      field_simp [hrne, hQne]
      ring
  · -- Part (b): Smooth regularized inflow Liouville-Schrödinger reduction via HasDerivAt
    intro ν r₀ Pe r lam ψ ψ' ψ'' hν hr₀ hr hψ hψ'
    dsimp only
    have hrne : r ≠ 0 := ne_of_gt hr
    have hQ : 0 < r₀ ^ 2 + r ^ 2 := by positivity
    have hQne : r₀ ^ 2 + r ^ 2 ≠ 0 := ne_of_gt hQ
    have hw_pos : 0 < liouvilleWeight r₀ Pe r := by
      unfold liouvilleWeight; positivity
    obtain ⟨hg_eq, hg_pos, hd_g, _, hd_g'⟩ := hasDerivAt_liouville_weight_inv_sqrt (Pe := Pe) hr₀ hr
    have hg_eq_ev : (fun s : ℝ => (liouvilleWeight r₀ Pe s) ^ (-(1 / 2 : ℝ))) =ᶠ[nhds r]
        fun s => s ^ (1 / 2 : ℝ) * (r₀ ^ 2 + s ^ 2) ^ (-(Pe / 4)) := by
      filter_upwards [Ioi_mem_nhds hr] with s hs
      exact (hasDerivAt_liouville_weight_inv_sqrt (Pe := Pe) hr₀ hs).1.symm
    have hd_g_w : HasDerivAt (fun s => (liouvilleWeight r₀ Pe s) ^ (-(1 / 2 : ℝ)))
        ((1 / (2 * r) - Pe * r / (2 * (r₀ ^ 2 + r ^ 2))) *
          (liouvilleWeight r₀ Pe r) ^ (-(1 / 2 : ℝ))) r := by
      rw [← hg_eq]
      exact hd_g.congr_of_eventuallyEq hg_eq_ev
    have hd_g'_w : HasDerivAt
        (fun s => (1 / (2 * s) - Pe * s / (2 * (r₀ ^ 2 + s ^ 2))) *
          (liouvilleWeight r₀ Pe s) ^ (-(1 / 2 : ℝ)))
        (((-(1 / (2 * r ^ 2)) - Pe * (r₀ ^ 2 - r ^ 2) / (2 * (r₀ ^ 2 + r ^ 2) ^ 2)) +
          (1 / (2 * r) - Pe * r / (2 * (r₀ ^ 2 + r ^ 2))) ^ 2) *
          (liouvilleWeight r₀ Pe r) ^ (-(1 / 2 : ℝ))) r := by
      rw [← hg_eq]
      refine hd_g'.congr_of_eventuallyEq ?_
      filter_upwards [hg_eq_ev] with s hs
      rw [hs]
    have hd_Γ : HasDerivAt (fun s => (liouvilleWeight r₀ Pe s) ^ (-(1 / 2 : ℝ)) * ψ s)
        ((1 / (2 * r) - Pe * r / (2 * (r₀ ^ 2 + r ^ 2))) *
          (liouvilleWeight r₀ Pe r) ^ (-(1 / 2 : ℝ)) * ψ r +
          (liouvilleWeight r₀ Pe r) ^ (-(1 / 2 : ℝ)) * ψ' r) r :=
      hd_g_w.fun_mul (hψ r hr)
    have hd_Γ' : HasDerivAt
        (fun s => (1 / (2 * s) - Pe * s / (2 * (r₀ ^ 2 + s ^ 2))) *
            (liouvilleWeight r₀ Pe s) ^ (-(1 / 2 : ℝ)) * ψ s +
          (liouvilleWeight r₀ Pe s) ^ (-(1 / 2 : ℝ)) * ψ' s)
        (((-(1 / (2 * r ^ 2)) - Pe * (r₀ ^ 2 - r ^ 2) / (2 * (r₀ ^ 2 + r ^ 2) ^ 2)) +
          (1 / (2 * r) - Pe * r / (2 * (r₀ ^ 2 + r ^ 2))) ^ 2) *
          (liouvilleWeight r₀ Pe r) ^ (-(1 / 2 : ℝ)) * ψ r +
          2 * ((1 / (2 * r) - Pe * r / (2 * (r₀ ^ 2 + r ^ 2))) *
            (liouvilleWeight r₀ Pe r) ^ (-(1 / 2 : ℝ))) * ψ' r +
          (liouvilleWeight r₀ Pe r) ^ (-(1 / 2 : ℝ)) * ψ'' ) r := by
      have h1 := hd_g'_w.fun_mul (hψ r hr)
      have h2 := hd_g_w.fun_mul hψ'
      refine (h1.fun_add h2).congr_deriv ?_
      ring
    have hprod_w : (liouvilleWeight r₀ Pe r) ^ (1 / 2 : ℝ) *
        (liouvilleWeight r₀ Pe r) ^ (-(1 / 2 : ℝ)) = 1 := by
      rw [← Real.rpow_add hw_pos]
      norm_num
    set gr : ℝ := (liouvilleWeight r₀ Pe r) ^ (-(1 / 2 : ℝ))
    have h_op : -ν * (((-(1 / (2 * r ^ 2)) - Pe * (r₀ ^ 2 - r ^ 2) / (2 * (r₀ ^ 2 + r ^ 2) ^ 2)) +
          (1 / (2 * r) - Pe * r / (2 * (r₀ ^ 2 + r ^ 2))) ^ 2) * gr * ψ r +
          2 * ((1 / (2 * r) - Pe * r / (2 * (r₀ ^ 2 + r ^ 2))) * gr) * ψ' r + gr * ψ'' -
          ((1 / (2 * r) - Pe * r / (2 * (r₀ ^ 2 + r ^ 2))) * gr * ψ r + gr * ψ' r) / r) +
        (-Pe * ν * r / (r₀ ^ 2 + r ^ 2)) *
          ((1 / (2 * r) - Pe * r / (2 * (r₀ ^ 2 + r ^ 2))) * gr * ψ r + gr * ψ' r) =
        gr * (-ν * ψ'' + liouvilleVeff ν r₀ Pe r * ψ r) := by
      unfold liouvilleVeff
      field_simp [hrne, hQne]
      ring
    have h_id : (liouvilleWeight r₀ Pe r) ^ (1 / 2 : ℝ) *
        (-ν * (((-(1 / (2 * r ^ 2)) - Pe * (r₀ ^ 2 - r ^ 2) / (2 * (r₀ ^ 2 + r ^ 2) ^ 2)) +
            (1 / (2 * r) - Pe * r / (2 * (r₀ ^ 2 + r ^ 2))) ^ 2) * gr * ψ r +
            2 * ((1 / (2 * r) - Pe * r / (2 * (r₀ ^ 2 + r ^ 2))) * gr) * ψ' r + gr * ψ'' -
            ((1 / (2 * r) - Pe * r / (2 * (r₀ ^ 2 + r ^ 2))) * gr * ψ r + gr * ψ' r) / r) +
          (-Pe * ν * r / (r₀ ^ 2 + r ^ 2)) *
            ((1 / (2 * r) - Pe * r / (2 * (r₀ ^ 2 + r ^ 2))) * gr * ψ r + gr * ψ' r)) =
        -ν * ψ'' + liouvilleVeff ν r₀ Pe r * ψ r := by
      rw [h_op, ← mul_assoc, hprod_w, one_mul]
    have hgr_ne : gr ≠ 0 := by rw [← hg_eq]; exact ne_of_gt hg_pos
    refine ⟨hd_Γ, hd_Γ', h_id, ?_⟩
    rw [h_op]
    constructor
    · intro h
      exact mul_left_cancel₀ hgr_ne (by linarith only [h])
    · intro h
      rw [h]; ring
  · -- Part (c1): Exact Pe ↔ 4 - Pe duality & quadratic excess above Pe = 2
    intro ν r₀ Pe r
    unfold liouvilleVeff
    exact ⟨by ring, by ring⟩
  · -- Part (c2): Global minimum uniquely at Pe = 2
    intro ν r₀ Pe r hν hr
    have hdiff : liouvilleVeff ν r₀ Pe r - liouvilleVeff ν r₀ 2 r =
        ν * ((Pe - 2) ^ 2 / 4) * (r ^ 2 / (r₀ ^ 2 + r ^ 2) ^ 2) := by
      unfold liouvilleVeff; ring
    have hfac_pos : 0 < ν * (r ^ 2 / (r₀ ^ 2 + r ^ 2) ^ 2) := by positivity
    refine ⟨?_, ?_⟩
    · have hnn : 0 ≤ ν * ((Pe - 2) ^ 2 / 4) * (r ^ 2 / (r₀ ^ 2 + r ^ 2) ^ 2) := by positivity
      linarith only [hdiff, hnn]
    · constructor
      · intro heq
        have hzero : ((Pe - 2) ^ 2 / 4) * (ν * (r ^ 2 / (r₀ ^ 2 + r ^ 2) ^ 2)) = 0 := by
          linarith only [hdiff, heq]
        have hsq : (Pe - 2) ^ 2 = 0 := by
          rcases mul_eq_zero.mp hzero with h1 | h2
          · linarith only [h1]
          · exact absurd h2 (ne_of_gt hfac_pos)
        linarith only [sq_eq_zero_iff.mp hsq]
      · rintro rfl; rfl
  · -- Part (d1): Exact Burgers-core eigenfunction Γ₀(r) = r² exp(-α r² / (2 ν))
    intro α ν r hν hr
    dsimp only
    have hνne : ν ≠ 0 := ne_of_gt hν
    have hrne : r ≠ 0 := ne_of_gt hr
    have hd_e : HasDerivAt (fun s : ℝ => Real.exp (-(α * s ^ 2 / (2 * ν))))
        ((-(α * r / ν)) * Real.exp (-(α * r ^ 2 / (2 * ν)))) r := by
      have harg : HasDerivAt (fun s : ℝ => -(α * s ^ 2 / (2 * ν))) (-(α * r / ν)) r := by
        have h := (((hasDerivAt_pow 2 r).const_mul α).div_const (2 * ν)).neg
        refine h.congr_deriv ?_; field_simp [hνne]; ring
      refine harg.exp.congr_deriv ?_; ring
    have hd1 : HasDerivAt (burgersCoreMode α ν)
        ((2 * r - α * r ^ 3 / ν) * Real.exp (-(α * r ^ 2 / (2 * ν)))) r := by
      unfold burgersCoreMode
      refine ((hasDerivAt_pow 2 r).fun_mul hd_e).congr_deriv ?_
      field_simp [hνne]; ring
    have hd2 : HasDerivAt
        (fun s : ℝ => (2 * s - α * s ^ 3 / ν) * Real.exp (-(α * s ^ 2 / (2 * ν))))
        ((2 - 5 * α * r ^ 2 / ν + α ^ 2 * r ^ 4 / ν ^ 2) *
          Real.exp (-(α * r ^ 2 / (2 * ν)))) r := by
      have hpoly : HasDerivAt (fun s : ℝ => 2 * s - α * s ^ 3 / ν) (2 - 3 * α * r ^ 2 / ν) r := by
        have h1 : HasDerivAt (fun s : ℝ => 2 * s) 2 r := by
          simpa using (hasDerivAt_id' r).const_mul (2 : ℝ)
        have h2 : HasDerivAt (fun s : ℝ => α * s ^ 3 / ν) (3 * α * r ^ 2 / ν) r := by
          have h := ((hasDerivAt_pow 3 r).const_mul α).div_const ν
          refine h.congr_deriv ?_; ring
        exact h1.fun_sub h2
      refine (hpoly.fun_mul hd_e).congr_deriv ?_
      field_simp [hνne]; ring
    refine ⟨hd1, hd2, ?_⟩
    unfold burgersCoreMode
    field_simp [hνne, hrne]
    ring
  · -- Part (d2): Exact unperturbed Schrödinger ground state ψ₀(x) = x^(3/2) exp(-Pe x² / 4)
    intro Pe x hx
    dsimp only
    have hxne : x ≠ 0 := ne_of_gt hx
    have hd_e : HasDerivAt (fun s : ℝ => Real.exp (-(Pe * s ^ 2 / 4)))
        ((-(Pe * x / 2)) * Real.exp (-(Pe * x ^ 2 / 4))) x := by
      have harg : HasDerivAt (fun s : ℝ => -(Pe * s ^ 2 / 4)) (-(Pe * x / 2)) x := by
        have h := (((hasDerivAt_pow 2 x).const_mul Pe).div_const 4).neg
        refine h.congr_deriv ?_; ring
      refine harg.exp.congr_deriv ?_; ring
    have hx_52 : x ^ (5 / 2 : ℝ) = x ^ (3 / 2 : ℝ) * x := by
      rw [← Real.rpow_add_one hxne]; congr 1; norm_num
    have hx_12 : x ^ (1 / 2 : ℝ) = x ^ (3 / 2 : ℝ) / x := by
      rw [← Real.rpow_sub_one hxne]; congr 1; norm_num
    have hx_m12 : x ^ (-(1 / 2 : ℝ)) = x ^ (3 / 2 : ℝ) / x ^ 2 := by
      rw [← Real.rpow_natCast x 2, ← Real.rpow_sub hx]; congr 1; norm_num
    have hx_72 : x ^ (7 / 2 : ℝ) = x ^ (3 / 2 : ℝ) * x ^ 2 := by
      rw [← Real.rpow_natCast x 2, ← Real.rpow_add hx]; congr 1; norm_num
    have hd1 : HasDerivAt (burgersSchrodingerGround Pe)
        (((3 / 2 : ℝ) * x ^ (1 / 2 : ℝ) - Pe / 2 * x ^ (5 / 2 : ℝ)) *
          Real.exp (-(Pe * x ^ 2 / 4))) x := by
      unfold burgersSchrodingerGround
      have hp : HasDerivAt (fun s : ℝ => s ^ (3 / 2 : ℝ))
          ((3 / 2 : ℝ) * x ^ (1 / 2 : ℝ)) x := by
        have h := F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_rpow_const_pos (p := (3 / 2 : ℝ)) hx
        refine h.congr_deriv ?_
        have hexp : (3 / 2 : ℝ) - 1 = 1 / 2 := by norm_num
        rw [hexp]
      refine (hp.fun_mul hd_e).congr_deriv ?_
      rw [hx_52]; ring
    have hd2 : HasDerivAt
        (fun s : ℝ => ((3 / 2 : ℝ) * s ^ (1 / 2 : ℝ) - Pe / 2 * s ^ (5 / 2 : ℝ)) *
          Real.exp (-(Pe * s ^ 2 / 4)))
        ((3 / (4 * x ^ 2) - 2 * Pe + Pe ^ 2 / 4 * x ^ 2) * burgersSchrodingerGround Pe x) x := by
      have hp1 : HasDerivAt (fun s : ℝ => (3 / 2 : ℝ) * s ^ (1 / 2 : ℝ))
          ((3 / 4 : ℝ) * x ^ (-(1 / 2 : ℝ))) x := by
        have h := (F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_rpow_const_pos (p := (1 / 2 : ℝ)) hx).const_mul (3 / 2)
        refine h.congr_deriv ?_
        have hexp : (1 / 2 : ℝ) - 1 = -(1 / 2) := by norm_num
        rw [hexp]; ring
      have hp2 : HasDerivAt (fun s : ℝ => Pe / 2 * s ^ (5 / 2 : ℝ))
          ((5 * Pe / 4) * x ^ (3 / 2 : ℝ)) x := by
        have h := (F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_rpow_const_pos (p := (5 / 2 : ℝ)) hx).const_mul (Pe / 2)
        refine h.congr_deriv ?_
        have hexp : (5 / 2 : ℝ) - 1 = 3 / 2 := by norm_num
        rw [hexp]; ring
      refine ((hp1.fun_sub hp2).fun_mul hd_e).congr_deriv ?_
      unfold burgersSchrodingerGround
      rw [hx_m12, hx_12, hx_52]
      field_simp [hxne]
      ring
    refine ⟨hd1, hd2, ?_⟩
    ring
  · -- Part (d3): Exact FTC Gaussian moments → first-order perturbation -16 & λ₁⁽¹⁾ = 2 α - 16 ν / r₀²
    intro Pe ν r₀ hPe hν hr₀
    dsimp only
    obtain ⟨hM3, hM5, hM7⟩ := gaussian_odd_moment_limits hPe
    have hPene : Pe ≠ 0 := ne_of_gt hPe
    have hr₀ne : r₀ ≠ 0 := ne_of_gt hr₀
    have hψ_sq : ∀ x : ℝ, 0 ≤ x →
        (burgersSchrodingerGround Pe x) ^ 2 = x ^ 3 * Real.exp (-(Pe * x ^ 2 / 2)) := by
      intro x hx
      unfold burgersSchrodingerGround
      rw [mul_pow, ← Real.rpow_natCast (x ^ (3 / 2 : ℝ)) 2, ← Real.rpow_mul hx,
        ← Real.exp_nat_mul]
      have h1 : (3 / 2 : ℝ) * (2 : ℕ) = (3 : ℕ) := by norm_num
      have h2 : (2 : ℕ) * -(Pe * x ^ 2 / 4) = -(Pe * x ^ 2 / 2) := by push_cast; ring
      rw [h1, Real.rpow_natCast, h2]
    have hI0 : Tendsto (fun R : ℝ =>
        ∫ x in (0 : ℝ)..R, (burgersSchrodingerGround Pe x) ^ 2) atTop (nhds (2 / Pe ^ 2)) := by
      refine hM3.congr' ?_
      filter_upwards [Ici_mem_atTop (0 : ℝ)] with R hR
      refine intervalIntegral.integral_congr fun x hx => ?_
      rw [Set.uIcc_of_le hR] at hx
      exact (hψ_sq x hx.1).symm
    have hIpert : Tendsto (fun R : ℝ =>
        ∫ x in (0 : ℝ)..R, (-Pe * x ^ 2 - Pe ^ 2 / 2 * x ^ 4) *
          (burgersSchrodingerGround Pe x) ^ 2) atTop (nhds (-32 / Pe ^ 2)) := by
      have hcomb := (hM5.const_mul (-Pe)).add (hM7.const_mul (-(Pe ^ 2 / 2)))
      have hval : -Pe * (8 / Pe ^ 3) + -(Pe ^ 2 / 2) * (48 / Pe ^ 4) = -32 / Pe ^ 2 := by
        field_simp [hPene]; ring
      rw [hval] at hcomb
      refine hcomb.congr' ?_
      filter_upwards [Ici_mem_atTop (0 : ℝ)] with R hR
      have hcont5 : Continuous (fun x : ℝ => x ^ 5 * Real.exp (-(Pe * x ^ 2 / 2))) :=
        (continuous_pow 5).mul (Real.continuous_exp.comp
          (((continuous_const.mul (continuous_pow 2)).div_const 2).neg))
      have hcont7 : Continuous (fun x : ℝ => x ^ 7 * Real.exp (-(Pe * x ^ 2 / 2))) :=
        (continuous_pow 7).mul (Real.continuous_exp.comp
          (((continuous_const.mul (continuous_pow 2)).div_const 2).neg))
      rw [← intervalIntegral.integral_const_mul, ← intervalIntegral.integral_const_mul,
        ← intervalIntegral.integral_add ((hcont5.const_mul _).intervalIntegrable 0 R)
          ((hcont7.const_mul _).intervalIntegrable 0 R)]
      refine intervalIntegral.integral_congr fun x hx => ?_
      rw [Set.uIcc_of_le hR] at hx
      rw [hψ_sq x hx.1]
      ring
    refine ⟨hI0, hIpert, ?_, ?_⟩
    · field_simp [hPene]; norm_num
    · field_simp [hr₀ne]
  · -- Part (d4): Level-crossing threshold Pe_×(Λ) = 8 Λ²
    intro Pe Λ hPe hΛ
    have hden : 0 < 4 * Λ ^ 2 := by positivity
    have hmul : Pe ^ 2 / (4 * Λ ^ 2) - 2 * Pe = Pe * (Pe - 8 * Λ ^ 2) / (4 * Λ ^ 2) := by
      field_simp [ne_of_gt hΛ]; ring
    refine ⟨?_, ?_, ?_⟩
    · constructor
      · intro heq
        have hz : Pe * (Pe - 8 * Λ ^ 2) / (4 * Λ ^ 2) = 0 := by linarith only [hmul, heq]
        have hz2 : Pe * (Pe - 8 * Λ ^ 2) = 0 := (div_eq_zero_iff.mp hz).resolve_right (ne_of_gt hden)
        linarith only [(mul_eq_zero.mp hz2).resolve_left (ne_of_gt hPe)]
      · intro heq; rw [heq]; field_simp [ne_of_gt hΛ]; ring
    · constructor
      · intro hlt
        have hneg : Pe * (Pe - 8 * Λ ^ 2) / (4 * Λ ^ 2) < 0 := by linarith only [hmul, hlt]
        have hneg2 : Pe * (Pe - 8 * Λ ^ 2) < 0 := (div_neg_iff.mp hneg).elim
          (fun h => absurd h.2 (not_lt.mpr (le_of_lt hden))) (fun h => h.1)
        nlinarith only [hPe, hneg2]
      · intro hlt
        have hneg : Pe * (Pe - 8 * Λ ^ 2) / (4 * Λ ^ 2) < 0 :=
          div_neg_of_neg_of_pos (mul_neg_of_pos_of_neg hPe (by linarith only [hlt])) hden
        linarith only [hmul, hneg]
    · constructor
      · intro hgt
        have hpos : 0 < Pe * (Pe - 8 * Λ ^ 2) / (4 * Λ ^ 2) := by linarith only [hmul, hgt]
        have hpos2 : 0 < Pe * (Pe - 8 * Λ ^ 2) := (div_pos_iff.mp hpos).elim
          (fun h => h.1) (fun h => absurd h.2 (not_lt.mpr (le_of_lt hden)))
        nlinarith only [hPe, hpos2]
      · intro hgt
        have hpos : 0 < Pe * (Pe - 8 * Λ ^ 2) / (4 * Λ ^ 2) :=
          div_pos (mul_pos hPe (by linarith only [hgt])) hden
        linarith only [hmul, hpos]

-- ============================================================================
-- Section 3: Theorem 65 — Burgers–Lundgren Self-Similar Swirl Trichotomy
-- ============================================================================

private lemma blClock_nonneg {c_R T t : ℝ} (hT : 0 < T) (ht0 : 0 ≤ t) (htT : t < T) :
    0 ≤ blClock c_R T t := by
  have hτ : 0 < T - t := by linarith only [htT]
  have hratio : 1 ≤ T / (T - t) := (one_le_div hτ).mpr (by linarith only [ht0])
  unfold blClock
  split_ifs with hc
  · exact mul_nonneg (le_of_lt hT) (Real.log_nonneg hratio)
  · rcases lt_or_gt_of_ne hc with hlt | hgt
    · have hd : 2 * c_R - 1 < 0 := by linarith only [hlt]
      have hpow : (T / (T - t)) ^ (2 * c_R - 1) ≤ 1 :=
        Real.rpow_le_one_of_one_le_of_nonpos hratio (le_of_lt hd)
      exact mul_nonneg_of_nonpos_of_nonpos
        (div_nonpos_of_nonneg_of_nonpos (le_of_lt hT) (le_of_lt hd))
        (by linarith only [hpow])
    · have hd : 0 < 2 * c_R - 1 := by linarith only [hgt]
      have hpow : 1 ≤ (T / (T - t)) ^ (2 * c_R - 1) :=
        Real.one_le_rpow hratio (le_of_lt hd)
      exact mul_nonneg (div_nonneg (le_of_lt hT) (le_of_lt hd)) (by linarith only [hpow])

private lemma blClock_zero (c_R T : ℝ) (hT : 0 < T) : blClock c_R T 0 = 0 := by
  have hTne : T ≠ 0 := ne_of_gt hT
  unfold blClock
  split_ifs <;> simp [div_self hTne]

private lemma hasDerivAt_blClock {c_R T t : ℝ} (hT : 0 < T) (htT : t < T) :
    HasDerivAt (blClock c_R T) (T ^ (2 * c_R) * (T - t) ^ (-(2 * c_R))) t := by
  have hτ : 0 < T - t := by linarith only [htT]
  have hτne : T - t ≠ 0 := ne_of_gt hτ
  have hTne : T ≠ 0 := ne_of_gt hT
  have hq_pos : 0 < T / (T - t) := div_pos hT hτ
  have hd_q : HasDerivAt (fun u : ℝ => T / (T - u)) (T / (T - t) ^ 2) t := by
    have hden : HasDerivAt (fun u : ℝ => T - u) (-1) t := (hasDerivAt_id' t).const_sub T
    refine ((hasDerivAt_const t T).fun_div hden hτne).congr_deriv ?_
    ring
  unfold blClock
  by_cases hc : c_R = 1 / 2
  · simp only [hc, ↓reduceIte]
    refine ((hasDerivAt_comp_log hd_q hq_pos).const_mul T).congr_deriv ?_
    have h1 : 2 * (1 / 2 : ℝ) = 1 := by norm_num
    rw [h1, Real.rpow_one, Real.rpow_neg_one]
    field_simp [hTne, hτne]
  · simp only [hc, ↓reduceIte]
    have h2ne : 2 * c_R - 1 ≠ 0 := by intro h; apply hc; linarith only [h]
    have hpow := (hasDerivAt_comp_rpow (p := 2 * c_R - 1) hd_q hq_pos).sub_const 1
    refine (hpow.const_mul (T / (2 * c_R - 1))).congr_deriv ?_
    have hexp : 2 * c_R - 1 - 1 = 2 * c_R - 2 := by ring
    rw [hexp, Real.div_rpow (le_of_lt hT) (le_of_lt hτ),
      Real.rpow_sub hT, Real.rpow_sub hτ, Real.rpow_neg (le_of_lt hτ)]
    have hT2 : T ^ (2 : ℝ) = T ^ 2 := Real.rpow_two T
    have hτ2 : (T - t) ^ (2 : ℝ) = (T - t) ^ 2 := Real.rpow_two (T - t)
    rw [hT2, hτ2]
    field_simp [h2ne, hTne, hτne]

private lemma hasDerivAt_blScaleFactor {c_R T t : ℝ} (hT : 0 < T) (htT : t < T) :
    HasDerivAt (blScaleFactor c_R T)
      ((-(2 * c_R / (T - t))) * blScaleFactor c_R T t) t := by
  have hτ : 0 < T - t := by linarith only [htT]
  have hτne : T - t ≠ 0 := ne_of_gt hτ
  have hTne : T ≠ 0 := ne_of_gt hT
  have hq : 0 < (T - t) / T := div_pos hτ hT
  have hd_q : HasDerivAt (fun u : ℝ => (T - u) / T) (-(1 / T)) t := by
    have h := ((hasDerivAt_id' t).const_sub T).div_const T
    refine h.congr_deriv ?_; ring
  unfold blScaleFactor
  refine (hasDerivAt_comp_rpow (p := 2 * c_R) hd_q hq).congr_deriv ?_
  rw [Real.rpow_sub hq, Real.rpow_one]
  field_simp [hTne, hτne]

/-- **Theorem 65 (Burgers–Lundgren Exact Self-Similar Swirl PDE & Three-Regime Trichotomy):**
Under self-similar radial inflow `u_r(r, t) = -(c_R / (T - t)) r` (`0 ≤ t < T`, `ν > 0`, `R₀ > 0`,
`A₀ > 0`):
1. **Exact `HasDerivAt`-certified axisymmetric Navier–Stokes swirl PDE solution:**
   - `blClock c_R T 0 = 0` and `HasDerivAt (blClock c_R T) (T^(2 c_R) (T - t)^(-2 c_R)) t`;
   - `blGamma c_R T ν R₀ A₀ r t = A(t) r² exp(-r² / R(t)²)` satisfies
     `∂_t Γ + u_r ∂_r Γ = ν (∂_{rr} Γ - (1/r) ∂_r Γ)` identically via `HasDerivAt` for every
     `r > 0` and `t ∈ [0, T)`;
   - Exact global radial maximum: for every `r ∈ ℝ`, `blGamma ... r t ≤ blGammaMax ... t`,
     attained at `r = √(blRadiusSq ... t)` with
     `blGammaMax ... t = blGammaMax ... 0 * (R₀² / (R₀² + 4 ν s(t)))`.
2. **Exact three-regime trichotomy as `τ = T - t → 0⁺`:**
   - **Subcritical (`c_R < 1/2`):** `s(t) < T / (1 - 2 c_R)` and uniform positive floor
     `blGammaMax ... t > blGammaMax ... 0 * R₀² / (R₀² + 4 ν T / (1 - 2 c_R)) > 0`.
   - **Critical (`c_R = 1/2`):** exact logarithmic decay
     `blGammaMax ... t = blGammaMax ... 0 * R₀² / (R₀² + 4 ν T ln(T / τ))` (`q = 1 < 3/2`)
     and exact squared core radius `R(t)² = (τ / T) (R₀² + 4 ν T ln(T / τ))`.
   - **Supercritical (`c_R > 1/2`):** exact algebraic axis annihilation at exponent
     `γ_Γ = 2 c_R - 1 > 0`:
     - global bound valid for all `t ∈ [0, T)`:
       `blGammaMax ... t ≤ blGammaMax ... 0 * ((2 c_R - 1) R₀² / (min (4 ν T) ((2 c_R - 1) R₀²) * T^(2 c_R - 1))) * τ^(2 c_R - 1)`,
     - sharp-constant bound when `4 ν T ≤ (2 c_R - 1) R₀²`:
       `blGammaMax ... t ≤ blGammaMax ... 0 * (R₀² (2 c_R - 1) / (4 ν T^(2 c_R))) * τ^(2 c_R - 1)`,
     - exact asymptotic limit
       `lim_{τ → 0⁺} blGammaMax ... (T - τ) / τ^(2 c_R - 1) = blGammaMax ... 0 * R₀² (2 c_R - 1) / (4 ν T^(2 c_R))`. -/
theorem burgers_lundgren_self_similar_swirl_trichotomy
    (c_R T ν R₀ A₀ : ℝ) (hT : 0 < T) (hν : 0 < ν) (hR₀ : 0 < R₀) (hA₀ : 0 < A₀) :
    (blClock c_R T 0 = 0 ∧
      (∀ t : ℝ, 0 ≤ t → t < T →
        HasDerivAt (blClock c_R T) (T ^ (2 * c_R) * (T - t) ^ (-(2 * c_R))) t) ∧
      (∀ r t : ℝ, 0 < r → 0 ≤ t → t < T →
        let B := blRadiusSq c_R T ν R₀ t
        let A := blAmp c_R T ν R₀ A₀ t
        let Γ_r : ℝ → ℝ := fun ρ => A * (2 * ρ - 2 * ρ ^ 3 / B) * Real.exp (-(ρ ^ 2 / B))
        let Γ_rr : ℝ := A * (2 - 10 * r ^ 2 / B + 4 * r ^ 4 / B ^ 2) * Real.exp (-(r ^ 2 / B))
        let Γ_t : ℝ :=
          A * (((-8 * ν / B + 2 * c_R / (T - t)) * r ^ 2 +
            (-(2 * c_R / (T - t)) / B + 4 * ν / B ^ 2) * r ^ 4)) * Real.exp (-(r ^ 2 / B))
        let u_r : ℝ := -(c_R / (T - t)) * r
        HasDerivAt (fun ρ => blGamma c_R T ν R₀ A₀ ρ t) (Γ_r r) r ∧
        HasDerivAt Γ_r Γ_rr r ∧
        HasDerivAt (fun u => blGamma c_R T ν R₀ A₀ r u) Γ_t t ∧
        Γ_t + u_r * Γ_r r = ν * (Γ_rr - Γ_r r / r)) ∧
      (∀ t : ℝ, 0 ≤ t → t < T →
        0 < blRadiusSq c_R T ν R₀ t ∧
        (∀ r : ℝ, blGamma c_R T ν R₀ A₀ r t ≤ blGammaMax c_R T ν R₀ A₀ t) ∧
        blGamma c_R T ν R₀ A₀ (Real.sqrt (blRadiusSq c_R T ν R₀ t)) t =
          blGammaMax c_R T ν R₀ A₀ t ∧
        blGammaMax c_R T ν R₀ A₀ t =
          blGammaMax c_R T ν R₀ A₀ 0 * (R₀ ^ 2 / (R₀ ^ 2 + 4 * ν * blClock c_R T t)))) ∧
    ((c_R < 1 / 2 → ∀ t : ℝ, 0 ≤ t → t < T →
        blClock c_R T t < T / (1 - 2 * c_R) ∧
        0 < blGammaMax c_R T ν R₀ A₀ 0 * (R₀ ^ 2 / (R₀ ^ 2 + 4 * ν * T / (1 - 2 * c_R))) ∧
        blGammaMax c_R T ν R₀ A₀ 0 * (R₀ ^ 2 / (R₀ ^ 2 + 4 * ν * T / (1 - 2 * c_R))) <
          blGammaMax c_R T ν R₀ A₀ t) ∧
      (c_R = 1 / 2 → ∀ t : ℝ, 0 ≤ t → t < T →
        let τ := T - t
        blClock c_R T t = T * Real.log (T / τ) ∧
        blGammaMax c_R T ν R₀ A₀ t =
          blGammaMax c_R T ν R₀ A₀ 0 * (R₀ ^ 2 / (R₀ ^ 2 + 4 * ν * T * Real.log (T / τ))) ∧
        blRadiusSq c_R T ν R₀ t = (τ / T) * (R₀ ^ 2 + 4 * ν * T * Real.log (T / τ))) ∧
      (1 / 2 < c_R →
        0 < 2 * c_R - 1 ∧
        (∀ t : ℝ, 0 ≤ t → t < T →
          let τ := T - t
          blClock c_R T t = (T / (2 * c_R - 1)) * ((T / τ) ^ (2 * c_R - 1) - 1) ∧
          blGammaMax c_R T ν R₀ A₀ t ≤
            blGammaMax c_R T ν R₀ A₀ 0 *
              ((2 * c_R - 1) * R₀ ^ 2 /
                (min (4 * ν * T) ((2 * c_R - 1) * R₀ ^ 2) * T ^ (2 * c_R - 1))) *
              τ ^ (2 * c_R - 1) ∧
          (4 * ν * T ≤ (2 * c_R - 1) * R₀ ^ 2 →
            blGammaMax c_R T ν R₀ A₀ t ≤
              blGammaMax c_R T ν R₀ A₀ 0 * (R₀ ^ 2 * (2 * c_R - 1) / (4 * ν * T ^ (2 * c_R))) *
                τ ^ (2 * c_R - 1))) ∧
        Tendsto (fun τ : ℝ => blGammaMax c_R T ν R₀ A₀ (T - τ) / τ ^ (2 * c_R - 1))
          (nhdsWithin 0 (Set.Ioi 0))
          (nhds (blGammaMax c_R T ν R₀ A₀ 0 *
            (R₀ ^ 2 * (2 * c_R - 1) / (4 * ν * T ^ (2 * c_R))))))) := by
  have hTne : T ≠ 0 := ne_of_gt hT
  have hR₀ne : R₀ ≠ 0 := ne_of_gt hR₀
  have hνne : ν ≠ 0 := ne_of_gt hν
  have hG0 : blGammaMax c_R T ν R₀ A₀ 0 = A₀ * R₀ ^ 2 * Real.exp (-1) := by
    unfold blGammaMax blDenom
    rw [blClock_zero c_R T hT, mul_zero, add_zero, div_self (pow_ne_zero 2 hR₀ne), mul_one]
  have hG0_pos : 0 < blGammaMax c_R T ν R₀ A₀ 0 := by rw [hG0]; positivity
  have hD_pos : ∀ t : ℝ, 0 ≤ t → t < T → 0 < blDenom c_R T ν R₀ t := fun t ht0 htT => by
    unfold blDenom
    have hs := blClock_nonneg (c_R := c_R) hT ht0 htT
    positivity
  have hE_pos : ∀ t : ℝ, t < T → 0 < blScaleFactor c_R T t := fun t htT => by
    unfold blScaleFactor
    exact Real.rpow_pos_of_pos (div_pos (by linarith only [htT]) hT) _
  refine ⟨⟨blClock_zero c_R T hT, fun t _ htT => hasDerivAt_blClock hT htT, ?_, ?_⟩,
    ⟨?_, ?_, ?_⟩⟩
  · -- Part (a3): Exact HasDerivAt PDE verification
    intro r t hr ht0 htT
    dsimp only
    have hτ : 0 < T - t := by linarith only [htT]
    have hτne : T - t ≠ 0 := ne_of_gt hτ
    have hrne : r ≠ 0 := ne_of_gt hr
    have hDp : 0 < blDenom c_R T ν R₀ t := hD_pos t ht0 htT
    have hEp : 0 < blScaleFactor c_R T t := hE_pos t htT
    have hBp : 0 < blRadiusSq c_R T ν R₀ t := mul_pos hEp hDp
    have hDne : blDenom c_R T ν R₀ t ≠ 0 := ne_of_gt hDp
    have hEne : blScaleFactor c_R T t ≠ 0 := ne_of_gt hEp
    have hBne : blRadiusSq c_R T ν R₀ t ≠ 0 := ne_of_gt hBp
    set B := blRadiusSq c_R T ν R₀ t
    set A := blAmp c_R T ν R₀ A₀ t
    -- Spatial derivatives
    have hd_er : HasDerivAt (fun ρ : ℝ => Real.exp (-(ρ ^ 2 / B)))
        ((-(2 * r / B)) * Real.exp (-(r ^ 2 / B))) r := by
      have harg : HasDerivAt (fun ρ : ℝ => -(ρ ^ 2 / B)) (-(2 * r / B)) r := by
        have h := ((hasDerivAt_pow 2 r).div_const B).neg
        refine h.congr_deriv ?_; ring
      refine harg.exp.congr_deriv ?_; ring
    have hd_r : HasDerivAt (fun ρ => blGamma c_R T ν R₀ A₀ ρ t)
        (A * (2 * r - 2 * r ^ 3 / B) * Real.exp (-(r ^ 2 / B))) r := by
      unfold blGamma
      have h1 := ((hasDerivAt_pow 2 r).const_mul A).fun_mul hd_er
      refine h1.congr_deriv ?_
      ring
    have hd_rr : HasDerivAt (fun ρ => A * (2 * ρ - 2 * ρ ^ 3 / B) * Real.exp (-(ρ ^ 2 / B)))
        (A * (2 - 10 * r ^ 2 / B + 4 * r ^ 4 / B ^ 2) * Real.exp (-(r ^ 2 / B))) r := by
      have hpoly : HasDerivAt (fun ρ : ℝ => A * (2 * ρ - 2 * ρ ^ 3 / B))
          (A * (2 - 6 * r ^ 2 / B)) r := by
        have h1 : HasDerivAt (fun ρ : ℝ => 2 * ρ) 2 r := by
          simpa using (hasDerivAt_id' r).const_mul (2 : ℝ)
        have h2 : HasDerivAt (fun ρ : ℝ => 2 * ρ ^ 3 / B) (6 * r ^ 2 / B) r := by
          have h := ((hasDerivAt_pow 3 r).const_mul 2).div_const B
          refine h.congr_deriv ?_; ring
        exact (h1.fun_sub h2).const_mul A
      refine (hpoly.fun_mul hd_er).congr_deriv ?_
      field_simp [hBne]; ring
    -- Time derivatives of E, D, B = E*D, A = A₀*R₀⁴ / (D²*E)
    have hE_inv : T ^ (2 * c_R) * (T - t) ^ (-(2 * c_R)) = (blScaleFactor c_R T t)⁻¹ := by
      unfold blScaleFactor
      rw [Real.div_rpow (le_of_lt hτ) (le_of_lt hT), inv_div,
        Real.rpow_neg (le_of_lt hτ), div_eq_mul_inv]
    have hd_s : HasDerivAt (blClock c_R T) (blScaleFactor c_R T t)⁻¹ t := by
      rw [← hE_inv]; exact hasDerivAt_blClock hT htT
    have hd_E : HasDerivAt (blScaleFactor c_R T)
        ((-(2 * c_R / (T - t))) * blScaleFactor c_R T t) t :=
      hasDerivAt_blScaleFactor hT htT
    have hd_D : HasDerivAt (blDenom c_R T ν R₀) (4 * ν / blScaleFactor c_R T t) t := by
      unfold blDenom
      refine ((hd_s.const_mul (4 * ν)).const_add (R₀ ^ 2)).congr_deriv ?_
      rw [div_eq_mul_inv]
    have hd_B : HasDerivAt (blRadiusSq c_R T ν R₀)
        (-(2 * c_R / (T - t)) * B + 4 * ν) t := by
      unfold blRadiusSq
      refine (hd_E.fun_mul hd_D).congr_deriv ?_
      change (-(2 * c_R / (T - t))) * blScaleFactor c_R T t * blDenom c_R T ν R₀ t +
          blScaleFactor c_R T t * (4 * ν / blScaleFactor c_R T t) =
        -(2 * c_R / (T - t)) * (blScaleFactor c_R T t * blDenom c_R T ν R₀ t) + 4 * ν
      field_simp [hEne]
    have hd_A : HasDerivAt (blAmp c_R T ν R₀ A₀)
        ((-8 * ν / B + 2 * c_R / (T - t)) * A) t := by
      unfold blAmp
      have hden_d : HasDerivAt (fun u => (blDenom c_R T ν R₀ u) ^ 2 * blScaleFactor c_R T u)
          ((2 * blDenom c_R T ν R₀ t * (4 * ν / blScaleFactor c_R T t)) * blScaleFactor c_R T t +
            (blDenom c_R T ν R₀ t) ^ 2 * (-(2 * c_R / (T - t)) * blScaleFactor c_R T t)) t := by
        have hD2 : HasDerivAt (fun u => (blDenom c_R T ν R₀ u) ^ 2)
            (2 * blDenom c_R T ν R₀ t * (4 * ν / blScaleFactor c_R T t)) t := by
          refine (hd_D.fun_pow 2).congr_deriv ?_; ring
        exact hD2.fun_mul hd_E
      have hden_ne : (blDenom c_R T ν R₀ t) ^ 2 * blScaleFactor c_R T t ≠ 0 := by positivity
      refine ((hasDerivAt_const t (A₀ * R₀ ^ 4)).fun_div hden_d hden_ne).congr_deriv ?_
      change (0 * ((blDenom c_R T ν R₀ t) ^ 2 * blScaleFactor c_R T t) -
          A₀ * R₀ ^ 4 * ((2 * blDenom c_R T ν R₀ t * (4 * ν / blScaleFactor c_R T t)) *
            blScaleFactor c_R T t + (blDenom c_R T ν R₀ t) ^ 2 *
            (-(2 * c_R / (T - t)) * blScaleFactor c_R T t))) /
          ((blDenom c_R T ν R₀ t) ^ 2 * blScaleFactor c_R T t) ^ 2 =
        (-8 * ν / (blScaleFactor c_R T t * blDenom c_R T ν R₀ t) + 2 * c_R / (T - t)) *
          (A₀ * R₀ ^ 4 / ((blDenom c_R T ν R₀ t) ^ 2 * blScaleFactor c_R T t))
      field_simp [hDne, hEne, hτne]
      ring
    have hd_et : HasDerivAt (fun u => Real.exp (-(r ^ 2 / blRadiusSq c_R T ν R₀ u)))
        ((r ^ 2 * (-(2 * c_R / (T - t)) * B + 4 * ν) / B ^ 2) * Real.exp (-(r ^ 2 / B))) t := by
      have harg : HasDerivAt (fun u => -(r ^ 2 / blRadiusSq c_R T ν R₀ u))
          (r ^ 2 * (-(2 * c_R / (T - t)) * B + 4 * ν) / B ^ 2) t := by
        have h := ((hasDerivAt_const t (r ^ 2)).fun_div hd_B hBne).neg
        refine h.congr_deriv ?_; ring
      refine harg.exp.congr_deriv ?_; ring
    have hd_t : HasDerivAt (fun u => blGamma c_R T ν R₀ A₀ r u)
        (A * ((-8 * ν / B + 2 * c_R / (T - t)) * r ^ 2 +
          (-(2 * c_R / (T - t)) / B + 4 * ν / B ^ 2) * r ^ 4) * Real.exp (-(r ^ 2 / B))) t := by
      unfold blGamma
      have h1 := (hd_A.mul_const (r ^ 2)).fun_mul hd_et
      refine h1.congr_deriv ?_
      field_simp [hBne, hτne]
      ring
    refine ⟨hd_r, hd_rr, hd_t, ?_⟩
    field_simp [hBne, hrne, hτne]
    ring
  · -- Part (a4): Exact radial supremum & attainment
    intro t ht0 htT
    have hDp : 0 < blDenom c_R T ν R₀ t := hD_pos t ht0 htT
    have hEp : 0 < blScaleFactor c_R T t := hE_pos t htT
    have hBp : 0 < blRadiusSq c_R T ν R₀ t := mul_pos hEp hDp
    have hDne : blDenom c_R T ν R₀ t ≠ 0 := ne_of_gt hDp
    have hEne : blScaleFactor c_R T t ≠ 0 := ne_of_gt hEp
    have hBne : blRadiusSq c_R T ν R₀ t ≠ 0 := ne_of_gt hBp
    have hAB : blAmp c_R T ν R₀ A₀ t * blRadiusSq c_R T ν R₀ t =
        A₀ * R₀ ^ 4 / blDenom c_R T ν R₀ t := by
      unfold blAmp blRadiusSq
      field_simp [hDne, hEne]
    have hGm_eq : blGammaMax c_R T ν R₀ A₀ t =
        blGammaMax c_R T ν R₀ A₀ 0 * (R₀ ^ 2 / (R₀ ^ 2 + 4 * ν * blClock c_R T t)) := by
      rw [hG0]; rfl
    refine ⟨hBp, ?_, ?_, hGm_eq⟩
    · intro r
      unfold blGamma blGammaMax
      set x : ℝ := r ^ 2 / blRadiusSq c_R T ν R₀ t
      have hxe : x * Real.exp (-x) ≤ Real.exp (-1) := by
        have hlin : x ≤ Real.exp (x - 1) := by
          have := Real.add_one_le_exp (x - 1)
          linarith only [this]
        have hmul := mul_le_mul_of_nonneg_right hlin (le_of_lt (Real.exp_pos (-x)))
        rw [← Real.exp_add] at hmul
        have hadd : x - 1 + -x = -1 := by ring
        rwa [hadd] at hmul
      have hrew : blAmp c_R T ν R₀ A₀ t * r ^ 2 * Real.exp (-x) =
          (blAmp c_R T ν R₀ A₀ t * blRadiusSq c_R T ν R₀ t) * (x * Real.exp (-x)) := by
        dsimp only [x]; field_simp [hBne]
      rw [hrew, hAB]
      have hnn : 0 ≤ A₀ * R₀ ^ 4 / blDenom c_R T ν R₀ t := by positivity
      have hle := mul_le_mul_of_nonneg_left hxe hnn
      have hrew2 : (A₀ * R₀ ^ 4 / blDenom c_R T ν R₀ t) * Real.exp (-1) =
          (A₀ * R₀ ^ 2 * Real.exp (-1)) * (R₀ ^ 2 / blDenom c_R T ν R₀ t) := by ring
      linarith only [hle, hrew2]
    · unfold blGamma blGammaMax
      rw [Real.sq_sqrt (le_of_lt hBp), div_self hBne]
      have hrew : blAmp c_R T ν R₀ A₀ t * blRadiusSq c_R T ν R₀ t * Real.exp (-1) =
          (A₀ * R₀ ^ 2 * Real.exp (-1)) * (R₀ ^ 2 / blDenom c_R T ν R₀ t) := by
        rw [hAB]; ring
      exact hrew
  · -- Part (b1): Subcritical c_R < 1/2 uniform positive floor
    intro hc t ht0 htT
    have hτ : 0 < T - t := by linarith only [htT]
    have h12 : 0 < 1 - 2 * c_R := by linarith only [hc]
    have hcne : c_R ≠ 1 / 2 := ne_of_lt hc
    have hclock : blClock c_R T t =
        (T / (1 - 2 * c_R)) * (1 - ((T - t) / T) ^ (1 - 2 * c_R)) := by
      unfold blClock
      simp only [hcne, ↓reduceIte]
      have hpow : (T / (T - t)) ^ (2 * c_R - 1) = ((T - t) / T) ^ (1 - 2 * c_R) := by
        rw [Real.div_rpow (le_of_lt hT) (le_of_lt hτ),
          Real.div_rpow (le_of_lt hτ) (le_of_lt hT)]
        have h1 : 2 * c_R - 1 = -(1 - 2 * c_R) := by ring
        rw [h1, Real.rpow_neg (le_of_lt hT), Real.rpow_neg (le_of_lt hτ), inv_div_inv]
      rw [hpow]
      have hne1 : 2 * c_R - 1 ≠ 0 := by linarith only [hc]
      have hne2 : 1 - 2 * c_R ≠ 0 := ne_of_gt h12
      field_simp [hne1, hne2]; ring
    have hpow_pos : 0 < ((T - t) / T) ^ (1 - 2 * c_R) :=
      Real.rpow_pos_of_pos (div_pos hτ hT) _
    have hs_lt : blClock c_R T t < T / (1 - 2 * c_R) := by
      rw [hclock]
      nlinarith only [div_pos hT h12, hpow_pos]
    have hfloor_pos : 0 < blGammaMax c_R T ν R₀ A₀ 0 *
        (R₀ ^ 2 / (R₀ ^ 2 + 4 * ν * T / (1 - 2 * c_R))) := by positivity
    refine ⟨hs_lt, hfloor_pos, ?_⟩
    have hden_lt : blDenom c_R T ν R₀ t < R₀ ^ 2 + 4 * ν * T / (1 - 2 * c_R) := by
      unfold blDenom
      have hmul : 4 * ν * blClock c_R T t < 4 * ν * (T / (1 - 2 * c_R)) :=
        mul_lt_mul_of_pos_left hs_lt (by positivity)
      linarith only [hmul, show 4 * ν * (T / (1 - 2 * c_R)) = 4 * ν * T / (1 - 2 * c_R) by ring]
    have hDp : 0 < blDenom c_R T ν R₀ t := hD_pos t ht0 htT
    have hdiv_lt : R₀ ^ 2 / (R₀ ^ 2 + 4 * ν * T / (1 - 2 * c_R)) <
        R₀ ^ 2 / blDenom c_R T ν R₀ t :=
      div_lt_div_of_pos_left (by positivity) hDp hden_lt
    rw [hG0] at hG0_pos ⊢
    unfold blGammaMax
    exact mul_lt_mul_of_pos_left hdiv_lt hG0_pos
  · -- Part (b2): Critical c_R = 1/2 exact logarithmic decay & core radius
    intro hc t ht0 htT
    dsimp only
    have hs : blClock c_R T t = T * Real.log (T / (T - t)) := by
      unfold blClock; simp only [hc, ↓reduceIte]
    have hE : blScaleFactor c_R T t = (T - t) / T := by
      unfold blScaleFactor
      rw [hc]
      have h1 : 2 * (1 / 2 : ℝ) = 1 := by norm_num
      rw [h1, Real.rpow_one]
    refine ⟨hs, ?_, ?_⟩
    · rw [hG0]
      unfold blGammaMax blDenom
      rw [hs]
      ring
    · unfold blRadiusSq blDenom
      rw [hE, hs]
      ring
  · -- Part (b3): Supercritical c_R > 1/2 algebraic axis annihilation
    intro hc
    have h21 : 0 < 2 * c_R - 1 := by linarith only [hc]
    have hcne : c_R ≠ 1 / 2 := ne_of_gt hc
    refine ⟨h21, ?_, ?_⟩
    · intro t ht0 htT
      dsimp only
      have hτ : 0 < T - t := by linarith only [htT]
      have hτle : T - t ≤ T := by linarith only [ht0]
      have hs : blClock c_R T t = (T / (2 * c_R - 1)) * ((T / (T - t)) ^ (2 * c_R - 1) - 1) := by
        unfold blClock; simp only [hcne, ↓reduceIte]
      have hpow_le : (T - t) ^ (2 * c_R - 1) ≤ T ^ (2 * c_R - 1) :=
        Real.rpow_le_rpow (le_of_lt hτ) hτle (le_of_lt h21)
      have hτp_pos : 0 < (T - t) ^ (2 * c_R - 1) := Real.rpow_pos_of_pos hτ _
      have hTp_pos : 0 < T ^ (2 * c_R - 1) := Real.rpow_pos_of_pos hT _
      have hD_rew : blDenom c_R T ν R₀ t =
          ((2 * c_R - 1) * R₀ ^ 2 * (T - t) ^ (2 * c_R - 1) +
            4 * ν * T * (T ^ (2 * c_R - 1) - (T - t) ^ (2 * c_R - 1))) /
            ((2 * c_R - 1) * (T - t) ^ (2 * c_R - 1)) := by
        unfold blDenom
        rw [hs, Real.div_rpow (le_of_lt hT) (le_of_lt hτ)]
        field_simp [ne_of_gt h21, ne_of_gt hτp_pos]
      have hnum_ge : min (4 * ν * T) ((2 * c_R - 1) * R₀ ^ 2) * T ^ (2 * c_R - 1) ≤
          (2 * c_R - 1) * R₀ ^ 2 * (T - t) ^ (2 * c_R - 1) +
            4 * ν * T * (T ^ (2 * c_R - 1) - (T - t) ^ (2 * c_R - 1)) := by
        have h1 : min (4 * ν * T) ((2 * c_R - 1) * R₀ ^ 2) * (T - t) ^ (2 * c_R - 1) ≤
            (2 * c_R - 1) * R₀ ^ 2 * (T - t) ^ (2 * c_R - 1) :=
          mul_le_mul_of_nonneg_right (min_le_right _ _) (le_of_lt hτp_pos)
        have h2 : min (4 * ν * T) ((2 * c_R - 1) * R₀ ^ 2) *
            (T ^ (2 * c_R - 1) - (T - t) ^ (2 * c_R - 1)) ≤
            4 * ν * T * (T ^ (2 * c_R - 1) - (T - t) ^ (2 * c_R - 1)) :=
          mul_le_mul_of_nonneg_right (min_le_left _ _) (by linarith only [hpow_le])
        linarith only [h1, h2]
      have hmin_pos : 0 < min (4 * ν * T) ((2 * c_R - 1) * R₀ ^ 2) :=
        lt_min (by positivity) (by positivity)
      have hD_ge : min (4 * ν * T) ((2 * c_R - 1) * R₀ ^ 2) * T ^ (2 * c_R - 1) /
          ((2 * c_R - 1) * (T - t) ^ (2 * c_R - 1)) ≤ blDenom c_R T ν R₀ t := by
        rw [hD_rew]
        exact div_le_div_of_nonneg_right hnum_ge (by positivity)
      have hbound : blGammaMax c_R T ν R₀ A₀ t ≤
          blGammaMax c_R T ν R₀ A₀ 0 *
            ((2 * c_R - 1) * R₀ ^ 2 /
              (min (4 * ν * T) ((2 * c_R - 1) * R₀ ^ 2) * T ^ (2 * c_R - 1))) *
            (T - t) ^ (2 * c_R - 1) := by
        have hdiv_le : R₀ ^ 2 / blDenom c_R T ν R₀ t ≤
            R₀ ^ 2 / (min (4 * ν * T) ((2 * c_R - 1) * R₀ ^ 2) * T ^ (2 * c_R - 1) /
              ((2 * c_R - 1) * (T - t) ^ (2 * c_R - 1))) :=
          div_le_div_of_nonneg_left (by positivity) (by positivity) hD_ge
        have hrew : R₀ ^ 2 / (min (4 * ν * T) ((2 * c_R - 1) * R₀ ^ 2) * T ^ (2 * c_R - 1) /
              ((2 * c_R - 1) * (T - t) ^ (2 * c_R - 1))) =
            ((2 * c_R - 1) * R₀ ^ 2 /
              (min (4 * ν * T) ((2 * c_R - 1) * R₀ ^ 2) * T ^ (2 * c_R - 1))) *
              (T - t) ^ (2 * c_R - 1) := by
          field_simp [ne_of_gt hmin_pos, ne_of_gt hTp_pos, ne_of_gt h21, ne_of_gt hτp_pos]
        rw [hG0] at hG0_pos ⊢
        unfold blGammaMax
        have hmul := mul_le_mul_of_nonneg_left hdiv_le (le_of_lt hG0_pos)
        rw [hrew] at hmul
        linarith only [hmul]
      refine ⟨hs, hbound, ?_⟩
      intro hsharp
      rw [min_eq_left hsharp] at hbound
      have hTpow : T * T ^ (2 * c_R - 1) = T ^ (2 * c_R) := by
        rw [mul_comm, ← Real.rpow_add_one hTne]
        congr 1; ring
      have hrew : (2 * c_R - 1) * R₀ ^ 2 / (4 * ν * T * T ^ (2 * c_R - 1)) =
          R₀ ^ 2 * (2 * c_R - 1) / (4 * ν * T ^ (2 * c_R)) := by
        rw [mul_assoc (4 * ν) T _, hTpow]; ring
      rwa [hrew] at hbound
    · -- Exact asymptotic limit as τ → 0⁺
      have hTpow : T * T ^ (2 * c_R - 1) = T ^ (2 * c_R) := by
        rw [mul_comm, ← Real.rpow_add_one hTne]
        congr 1; ring
      have h0 : Tendsto (fun τ : ℝ => τ ^ (2 * c_R - 1)) (nhdsWithin 0 (Set.Ioi 0)) (nhds 0) :=
        tendsto_rpow_pos_nhdsGT_zero h21
      have hden_lim : Tendsto
          (fun τ : ℝ => ((2 * c_R - 1) * R₀ ^ 2 - 4 * ν * T) * τ ^ (2 * c_R - 1) +
            4 * ν * T ^ (2 * c_R))
          (nhdsWithin 0 (Set.Ioi 0)) (nhds (4 * ν * T ^ (2 * c_R))) := by
        have h1 := (h0.const_mul ((2 * c_R - 1) * R₀ ^ 2 - 4 * ν * T)).add
          (tendsto_const_nhds (x := 4 * ν * T ^ (2 * c_R)))
        simpa only [mul_zero, zero_add] using h1
      have hlim := ((tendsto_const_nhds (x := blGammaMax c_R T ν R₀ A₀ 0 * (R₀ ^ 2 * (2 * c_R - 1)))).div
        hden_lim (by positivity))
      have hrew_target : blGammaMax c_R T ν R₀ A₀ 0 * (R₀ ^ 2 * (2 * c_R - 1)) /
          (4 * ν * T ^ (2 * c_R)) =
          blGammaMax c_R T ν R₀ A₀ 0 * (R₀ ^ 2 * (2 * c_R - 1) / (4 * ν * T ^ (2 * c_R))) := by ring
      rw [hrew_target] at hlim
      refine hlim.congr' ?_
      filter_upwards [Ioo_mem_nhdsGT hT] with τ hτ
      have hτpos : 0 < τ := hτ.1
      have hsub : T - (T - τ) = τ := by ring
      dsimp only [Pi.div_apply]
      rw [hG0]
      unfold blGammaMax blDenom blClock
      simp only [hcne, ↓reduceIte, hsub]
      rw [Real.div_rpow (le_of_lt hT) (le_of_lt hτpos)]
      have hτp_ne : τ ^ (2 * c_R - 1) ≠ 0 := ne_of_gt (Real.rpow_pos_of_pos hτpos _)
      have hTp_ne : T ^ (2 * c_R - 1) ≠ 0 := ne_of_gt (Real.rpow_pos_of_pos hT _)
      have h21_ne : 2 * c_R - 1 ≠ 0 := ne_of_gt h21
      have hD_ne : R₀ ^ 2 + 4 * ν * (T / (2 * c_R - 1) * (T ^ (2 * c_R - 1) / τ ^ (2 * c_R - 1) - 1)) ≠ 0 := by
        have hratio : 1 ≤ T / τ := (one_le_div hτpos).mpr (le_of_lt hτ.2)
        have hpow : 1 ≤ T ^ (2 * c_R - 1) / τ ^ (2 * c_R - 1) := by
          rw [← Real.div_rpow (le_of_lt hT) (le_of_lt hτpos)]
          exact Real.one_le_rpow hratio (le_of_lt h21)
        have hnn : 0 ≤ 4 * ν * (T / (2 * c_R - 1) * (T ^ (2 * c_R - 1) / τ ^ (2 * c_R - 1) - 1)) :=
          mul_nonneg (by positivity) (mul_nonneg (by positivity) (by linarith only [hpow]))
        linarith only [sq_pos_of_pos hR₀, hnn]
      have hD_lhs_ne : ((2 * c_R - 1) * R₀ ^ 2 - 4 * ν * T) * τ ^ (2 * c_R - 1) +
          4 * ν * (T * T ^ (2 * c_R - 1)) ≠ 0 := by
        have hpow : τ ^ (2 * c_R - 1) ≤ T ^ (2 * c_R - 1) :=
          Real.rpow_le_rpow (le_of_lt hτpos) (le_of_lt hτ.2) (le_of_lt h21)
        have h1 : 0 < (2 * c_R - 1) * R₀ ^ 2 * τ ^ (2 * c_R - 1) := by positivity
        have h2 : 0 ≤ 4 * ν * T * (T ^ (2 * c_R - 1) - τ ^ (2 * c_R - 1)) :=
          mul_nonneg (by positivity) (by linarith only [hpow])
        linarith only [h1, h2]
      rw [← hTpow]
      field_simp [hτp_ne, h21_ne, hD_ne, hD_lhs_ne]
      ring

-- ============================================================================
-- Section 4: Theorem 66 — Five-Architecture Dynamic Rescaling Obstruction
-- ============================================================================

/-- **Theorem 66 (Five-Architecture Dynamic-Rescaling Circulation–Viscosity Obstruction):**
1. **Exact dynamic-rescaling viscosity-drift law (`HasDerivAt`):**
   For positive differentiable scale trajectories `C_L(t), C_ω(t)` with
   `C_L' = -c_L C_L C_ω` and `C_ω' = c_ω C_ω²`, `ν_eff(t) = ν / (C_L(t)² C_ω(t))` satisfies
   `HasDerivAt (fun t => Real.log (ν / (C_L t ^ 2 * C_ω t))) (C_ω t * (2 * c_L - c_ω)) t`,
   and the rescaled amplitude factor `C_ω / C_L` of `ω₁` obeys
   `HasDerivAt (fun t => C_ω t / C_L t) ((c_ω + c_L) * C_ω t ^ 2 / C_L t) t`.
2. **All five dynamic-rescaling architectures (`k ∈ {0, 2, 1, 3/2, 2}`):**
   For any `ν, Γ, R, δ, Z > 0` with `δ ≤ R` (and `δ ≤ Z` in prolate):
   - **Arch 1 (Isotropic, `k = 0`):** `C_ω = Γ / R² ⇒ ν_eff,r = (ν / Γ) (R / R)^0`.
   - **Arch 2 (Pancake, `k = 2`):** `C_ω = Γ / R² ⇒ ν_eff,r = ν / Γ`, `ν_eff,z = (ν / Γ) (R / δ)^2`.
   - **Arch 3 (Prolate, `k = 1`):** `C_ω = Γ / (δ Z) ⇒ ν_eff,r = (ν / Γ) (Z / δ)^1`.
   - **Arch 4 (Shifted 2D Boussinesq / Thin Ring, `k = 3/2`):**
     `C_ω = Γ / (R^(3/2) δ^(1/2)) ⇒ ν_eff,δ = (ν / Γ) (R / δ)^(3/2)` and
     `R δ C_ω = Γ (δ / R)^(1/2) ≤ Γ`.
   - **Arch 5 (Shifted Traveling Wave, `k = 2`):**
     `C_ω = Γ / R² ⇒ ν_eff,r = ν / Γ`, `ν_eff,δ = (ν / Γ) (R / δ)^2`.
3. **Universal circulation–viscosity inequality & exact two-horn obstruction:**
   With `Re_Γ = Γ₀ / ν`, `0 ≤ Γ ≤ Γ₀`, `Γ̃ = (Γ / ν) ν_eff,r`, and
   `ν_eff,max = ν_eff,r (R / δ)^k`:
   - Universal bound `Γ̃ ≤ Re_Γ · ν_eff,r`, and at `Γ̃ = 1` (`Γ > 0`), `ν_eff,max = (ν / Γ) (R / δ)^k`.
   - **Horn 1 (Vanishing viscosity):** along any filter `l`, `ν_eff,r → 0 ⇒ Γ̃ → 0` (swirl
     decouples completely); in power-law scaling `ν τ^(m - 2 α)`, `ν_eff → 0` as `τ → 0⁺` iff `m > 2 α`.
   - **Horn 2 (Sustained nontrivial swirl `Γ̃ ≥ c₀ > 0`):** pointwise floor
     `ν_eff,r ≥ c₀ / Re_Γ > 0` and `ν_eff,max ≥ (c₀ / Re_Γ) (R / δ)^k`, so for every `k > 0`,
     any scale separation `R / δ → +∞` drives thin-scale viscosity `ν_eff,max → +∞`. -/
theorem five_architecture_dynamic_rescaling_circulation_viscosity_obstruction :
    (∀ (ν c_L c_ω t : ℝ) (C_L C_ω : ℝ → ℝ),
      0 < ν → 0 < C_L t → 0 < C_ω t →
      HasDerivAt C_L (-c_L * C_L t * C_ω t) t →
      HasDerivAt C_ω (c_ω * (C_ω t) ^ 2) t →
      HasDerivAt (fun u => Real.log (ν / ((C_L u) ^ 2 * C_ω u)))
        (C_ω t * (2 * c_L - c_ω)) t ∧
      HasDerivAt (fun u => C_ω u / C_L u)
        ((c_ω + c_L) * (C_ω t) ^ 2 / C_L t) t) ∧
    (∀ ν Γ R δ Z : ℝ, 0 < ν → 0 < Γ → 0 < R → 0 < δ → δ ≤ R → 0 < Z →
      -- Arch 1 (Isotropic, k = 0)
      (let Cω₁ := Γ / R ^ 2;
        ν / (R ^ 2 * Cω₁) = (ν / Γ) * (R / R) ^ (0 : ℝ)) ∧
      -- Arch 2 (Pancake, k = 2)
      (let Cω₂ := Γ / R ^ 2;
        ν / (R ^ 2 * Cω₂) = ν / Γ ∧
        ν / (δ ^ 2 * Cω₂) = (ν / Γ) * (R / δ) ^ (2 : ℝ)) ∧
      -- Arch 3 (Prolate, k = 1)
      (let Cω₃ := Γ / (δ * Z);
        ν / (δ ^ 2 * Cω₃) = (ν / Γ) * (Z / δ) ^ (1 : ℝ)) ∧
      -- Arch 4 (Shifted 2D Boussinesq / Thin Ring, k = 3/2)
      (let Cω₄ := Γ / (R ^ (3 / 2 : ℝ) * δ ^ (1 / 2 : ℝ));
        ν / (δ ^ 2 * Cω₄) = (ν / Γ) * (R / δ) ^ (3 / 2 : ℝ) ∧
        R * δ * Cω₄ = Γ * (δ / R) ^ (1 / 2 : ℝ) ∧
        R * δ * Cω₄ ≤ Γ) ∧
      -- Arch 5 (Shifted Traveling Wave, k = 2)
      (let Cω₅ := Γ / R ^ 2;
        ν / (R ^ 2 * Cω₅) = ν / Γ ∧
        ν / (δ ^ 2 * Cω₅) = (ν / Γ) * (R / δ) ^ (2 : ℝ))) ∧
    ((∀ ν Γ Γ₀ ν_eff_r R δ k : ℝ,
        0 < ν → 0 ≤ Γ → Γ ≤ Γ₀ → 0 < ν_eff_r → 0 < R → 0 < δ →
        let Re_Γ := Γ₀ / ν
        let Γ_tilde := (Γ / ν) * ν_eff_r
        let ν_eff_max := ν_eff_r * (R / δ) ^ k
        Γ_tilde ≤ Re_Γ * ν_eff_r ∧
        (0 < Γ → Γ_tilde = 1 → ν_eff_max = (ν / Γ) * (R / δ) ^ k)) ∧
      (∀ {ι : Type*} (l : Filter ι) (Re_Γ : ℝ) (ν_eff_r Γ_tilde : ι → ℝ),
        0 < Re_Γ →
        (∀ i, 0 ≤ Γ_tilde i ∧ Γ_tilde i ≤ Re_Γ * ν_eff_r i) →
        Tendsto ν_eff_r l (nhds 0) →
        Tendsto Γ_tilde l (nhds 0)) ∧
      (∀ ν m α : ℝ, 0 < ν →
        (Tendsto (fun τ : ℝ => ν * τ ^ (m - 2 * α)) (nhdsWithin 0 (Set.Ioi 0)) (nhds 0) ↔
          2 * α < m)) ∧
      (∀ (Re_Γ c₀ ν_eff_r R δ k : ℝ),
        0 < Re_Γ → 0 < c₀ → 0 < R → 0 < δ →
        c₀ ≤ Re_Γ * ν_eff_r →
        c₀ / Re_Γ ≤ ν_eff_r ∧
        (c₀ / Re_Γ) * (R / δ) ^ k ≤ ν_eff_r * (R / δ) ^ k) ∧
      (∀ {ι : Type*} (l : Filter ι) (Re_Γ c₀ k : ℝ) (ν_eff_r R δ : ι → ℝ),
        0 < Re_Γ → 0 < c₀ → 0 < k →
        (∀ i, 0 < R i ∧ 0 < δ i ∧ c₀ ≤ Re_Γ * ν_eff_r i) →
        Tendsto (fun i => R i / δ i) l atTop →
        Tendsto (fun i => ν_eff_r i * (R i / δ i) ^ k) l atTop)) := by
  refine ⟨?_, ?_, ⟨?_, ?_, ?_, ?_, ?_⟩⟩
  · -- Part (a): Dynamic-rescaling viscosity-drift & ω₁ amplitude HasDerivAt identities
    intro ν c_L c_ω t C_L C_ω hν hCL hCω hdL hdω
    have hCLne : C_L t ≠ 0 := ne_of_gt hCL
    have hCωne : C_ω t ≠ 0 := ne_of_gt hCω
    have hνne : ν ≠ 0 := ne_of_gt hν
    have hd_den : HasDerivAt (fun u => (C_L u) ^ 2 * C_ω u)
        ((2 * C_L t * (-c_L * C_L t * C_ω t)) * C_ω t + (C_L t) ^ 2 * (c_ω * (C_ω t) ^ 2)) t := by
      have hL2 : HasDerivAt (fun u => (C_L u) ^ 2) (2 * C_L t * (-c_L * C_L t * C_ω t)) t := by
        refine (hdL.fun_pow 2).congr_deriv ?_; ring
      exact hL2.fun_mul hdω
    have hden_ne : (C_L t) ^ 2 * C_ω t ≠ 0 := by positivity
    have hd_nu : HasDerivAt (fun u => ν / ((C_L u) ^ 2 * C_ω u))
        ((0 * ((C_L t) ^ 2 * C_ω t) - ν * ((2 * C_L t * (-c_L * C_L t * C_ω t)) * C_ω t +
          (C_L t) ^ 2 * (c_ω * (C_ω t) ^ 2))) / ((C_L t) ^ 2 * C_ω t) ^ 2) t :=
      (hasDerivAt_const t ν).fun_div hd_den hden_ne
    have hnu_pos : 0 < ν / ((C_L t) ^ 2 * C_ω t) := by positivity
    have hd_log : HasDerivAt (fun u => Real.log (ν / ((C_L u) ^ 2 * C_ω u)))
        (C_ω t * (2 * c_L - c_ω)) t := by
      refine (hasDerivAt_comp_log hd_nu hnu_pos).congr_deriv ?_
      field_simp [hνne, hCLne, hCωne]
      ring
    have hd_rat : HasDerivAt (fun u => C_ω u / C_L u)
        ((c_ω + c_L) * (C_ω t) ^ 2 / C_L t) t := by
      refine (hdω.fun_div hdL hCLne).congr_deriv ?_
      field_simp [hCLne]
      ring
    exact ⟨hd_log, hd_rat⟩
  · -- Part (b): All five dynamic-rescaling architectures
    intro ν Γ R δ Z hν hΓ hR hδ hδR hZ
    have hΓne : Γ ≠ 0 := ne_of_gt hΓ
    have hRne : R ≠ 0 := ne_of_gt hR
    have hδne : δ ≠ 0 := ne_of_gt hδ
    have hZne : Z ≠ 0 := ne_of_gt hZ
    refine ⟨?_, ⟨?_, ?_⟩, ?_, ⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩
    · rw [Real.rpow_zero, mul_one]
      field_simp [hRne, hΓne]
    · field_simp [hRne, hΓne]
    · rw [Real.rpow_two]
      field_simp [hRne, hδne, hΓne]
    · rw [Real.rpow_one]
      field_simp [hδne, hZne, hΓne]
    · rw [Real.div_rpow (le_of_lt hR) (le_of_lt hδ)]
      have hδ_split : δ ^ 2 = δ ^ (1 / 2 : ℝ) * δ ^ (3 / 2 : ℝ) := by
        rw [← Real.rpow_add hδ, ← Real.rpow_two δ]
        congr 1; norm_num
      have h1 : δ ^ (1 / 2 : ℝ) ≠ 0 := ne_of_gt (Real.rpow_pos_of_pos hδ _)
      have h2 : δ ^ (3 / 2 : ℝ) ≠ 0 := ne_of_gt (Real.rpow_pos_of_pos hδ _)
      have h3 : R ^ (3 / 2 : ℝ) ≠ 0 := ne_of_gt (Real.rpow_pos_of_pos hR _)
      rw [hδ_split]
      field_simp [hΓne, h1, h2, h3]
    · rw [Real.div_rpow (le_of_lt hδ) (le_of_lt hR)]
      have hR_split : R ^ (3 / 2 : ℝ) = R * R ^ (1 / 2 : ℝ) := by
        rw [mul_comm, ← Real.rpow_add_one hRne]; congr 1; norm_num
      have hδ_split : δ ^ (1 / 2 : ℝ) * δ ^ (1 / 2 : ℝ) = δ := by
        rw [← Real.rpow_add hδ]; norm_num
      have h1 : R ^ (1 / 2 : ℝ) ≠ 0 := ne_of_gt (Real.rpow_pos_of_pos hR _)
      have h2 : δ ^ (1 / 2 : ℝ) ≠ 0 := ne_of_gt (Real.rpow_pos_of_pos hδ _)
      rw [hR_split]
      field_simp [hRne, h1, h2]
      linear_combination -hδ_split
    · have hrew : R * δ * (Γ / (R ^ (3 / 2 : ℝ) * δ ^ (1 / 2 : ℝ))) =
          Γ * (δ / R) ^ (1 / 2 : ℝ) := by
        rw [Real.div_rpow (le_of_lt hδ) (le_of_lt hR)]
        have hR_split : R ^ (3 / 2 : ℝ) = R * R ^ (1 / 2 : ℝ) := by
          rw [mul_comm, ← Real.rpow_add_one hRne]; congr 1; norm_num
        have hδ_split : δ ^ (1 / 2 : ℝ) * δ ^ (1 / 2 : ℝ) = δ := by
          rw [← Real.rpow_add hδ]; norm_num
        have h1 : R ^ (1 / 2 : ℝ) ≠ 0 := ne_of_gt (Real.rpow_pos_of_pos hR _)
        have h2 : δ ^ (1 / 2 : ℝ) ≠ 0 := ne_of_gt (Real.rpow_pos_of_pos hδ _)
        rw [hR_split]
        field_simp [hRne, h1, h2]
        linear_combination -hδ_split
      rw [hrew]
      have hratio : δ / R ≤ 1 := (div_le_one hR).mpr hδR
      have hpow : (δ / R) ^ (1 / 2 : ℝ) ≤ 1 :=
        Real.rpow_le_one (by positivity) hratio (by norm_num)
      nlinarith only [hΓ, hpow]
    · field_simp [hRne, hΓne]
    · rw [Real.rpow_two]
      field_simp [hRne, hδne, hΓne]
  · -- Part (c1): Universal circulation-viscosity inequality
    intro ν Γ Γ₀ ν_eff_r R δ k hν hΓ hΓ₀ hνr hR hδ
    dsimp only
    refine ⟨?_, ?_⟩
    · have hdiv : Γ / ν ≤ Γ₀ / ν := div_le_div_of_nonneg_right hΓ₀ (le_of_lt hν)
      exact mul_le_mul_of_nonneg_right hdiv (le_of_lt hνr)
    · intro hΓpos h1
      have hνr_eq : ν_eff_r = ν / Γ := by
        have hνne : ν ≠ 0 := ne_of_gt hν
        have hΓne : Γ ≠ 0 := ne_of_gt hΓpos
        field_simp [hνne] at h1
        field_simp [hΓne]
        linarith only [h1]
      rw [hνr_eq]
  · -- Part (c2): Horn 1 — vanishing viscosity forces swirl decoupling
    intro ι l Re_Γ ν_eff_r Γ_tilde _ hbd hlim
    have hupper : Tendsto (fun i => Re_Γ * ν_eff_r i) l (nhds 0) := by
      simpa only [mul_zero] using hlim.const_mul Re_Γ
    exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hupper
      (fun i => (hbd i).1) (fun i => (hbd i).2)
  · -- Part (c3): Power-law vanishing viscosity iff m > 2 α
    intro ν m α hν
    constructor
    · intro hlim
      by_contra hle
      push Not at hle
      have hexp : m - 2 * α ≤ 0 := by linarith only [hle]
      have hge : ∀ᶠ τ : ℝ in nhdsWithin 0 (Set.Ioi 0), ν ≤ ν * τ ^ (m - 2 * α) := by
        filter_upwards [Ioo_mem_nhdsGT (by norm_num : (0 : ℝ) < 1)] with τ hτ
        have hpow : 1 ≤ τ ^ (m - 2 * α) := by
          have hinv : 1 ≤ τ⁻¹ := (one_le_inv₀ hτ.1).mpr (le_of_lt hτ.2)
          have h1 : 1 ≤ (τ⁻¹) ^ (2 * α - m) := Real.one_le_rpow hinv (by linarith only [hle])
          rw [Real.inv_rpow (le_of_lt hτ.1), ← Real.rpow_neg (le_of_lt hτ.1)] at h1
          have heq : -(2 * α - m) = m - 2 * α := by ring
          rwa [heq] at h1
        nlinarith only [hν, hpow]
      have h0 : ν ≤ 0 := ge_of_tendsto hlim hge
      linarith only [hν, h0]
    · intro hgt
      have hpos : 0 < m - 2 * α := by linarith only [hgt]
      simpa only [mul_zero] using (tendsto_rpow_pos_nhdsGT_zero hpos).const_mul ν
  · -- Part (c4): Horn 2 pointwise floor
    intro Re_Γ c₀ ν_eff_r R δ k hRe hc₀ hR hδ hfloor
    have h1 : c₀ / Re_Γ ≤ ν_eff_r := (div_le_iff₀' hRe).mpr hfloor
    have hpow_nn : 0 ≤ (R / δ) ^ k := Real.rpow_nonneg (by positivity) k
    exact ⟨h1, mul_le_mul_of_nonneg_right h1 hpow_nn⟩
  · -- Part (c5): Horn 2 thin-scale viscosity blowup as R/δ → +∞ for k > 0
    intro ι l Re_Γ c₀ k ν_eff_r R δ hRe hc₀ hk hall hsep
    have hlow : Tendsto (fun i => (c₀ / Re_Γ) * (R i / δ i) ^ k) l atTop :=
      Filter.Tendsto.const_mul_atTop (div_pos hc₀ hRe) ((tendsto_rpow_atTop hk).comp hsep)
    refine tendsto_atTop_mono (fun i => ?_) hlow
    have hi := hall i
    have h1 : c₀ / Re_Γ ≤ ν_eff_r i := (div_le_iff₀' hRe).mpr hi.2.2
    have hpow_nn : 0 ≤ (R i / δ i) ^ k := Real.rpow_nonneg (div_nonneg (le_of_lt hi.1) (le_of_lt hi.2.1)) k
    exact mul_le_mul_of_nonneg_right h1 hpow_nn

-- ============================================================================
-- Section 5: Theorem 67 — z = 0 Eigen-Geometry & Double-Edged Aspect-Ratio Vise
-- ============================================================================

/-- **Theorem 67 (`z = 0` Symmetry-Plane Eigen-Geometry & Double-Edged Aspect-Ratio Vise):**
1. **Exact `3×3` eigen-geometry on `z = 0` (`A = z0VelGradMat a b g`):**
   - `A.trace = 0`, `vortVec A = ![-g, 0, 0]`, `skewPart A = skewOfOmega (vortVec A)`,
   - `symPart A *ᵥ vortVec A = a • vortVec A` and
     `quadForm (vortVec A) (symPart A) = a * vecSqNorm (vortVec A)`.
2. **Exact principal invariants & normalized stretching:**
   - `invQ A = -(a² + a b + b²) = -((a + b/2)² + (3/4) b²) ≤ 0` (independent of `g`), with
     `invQ A = 0 ↔ a = 0 ∧ b = 0`;
   - `invR A = -A.det = a b (a + b)` (independent of `g`), satisfying Module 29 Theorem 57's
     eigenvector identity `-invR A = a³ + invQ A * a`;
   - `hsNormSq (symPart A) = 2 (a² + a b + b²) + (1/2) g² ≥ (1/2) g²`;
   - For `g ≠ 0`, `σ̂ = a / √(hsNormSq (symPart A))` obeys `|σ̂| ≤ √2 |a| / |g|` and
     `σ̂² = a² / (2 (a² + a b + b²) + (1/2) g²)`.
3. **Double-edged aspect-ratio vise (coupled to Module 29 Theorem 57's `σ̂_crit = √6 / 9`):**
   With `|a| = |u_r| / R`, `|g| = |u_θ| / δ_z`, `ρ = |u_r| / |u_θ| > 0`, `Re_Γ > 0`,
   `ν_eff,z = (1 / Re_Γ) (R / δ_z)²`, and `C_S = 2 (a² + a b + b²) / a²`:
   - Exact closed-form vise identity: `σ̂² * ((Re_Γ / (2 ρ²)) * ν_eff,z + C_S) = 1`,
     equivalently `ν_eff,z = (2 ρ² / Re_Γ) * (1 / σ̂² - C_S)`;
   - Sharp two-sided product bounds: `σ̂² * ν_eff,z ≤ 2 ρ² / Re_Γ`, and whenever
     `C_S * σ̂² ≤ 1/2`, `ρ² / Re_Γ ≤ σ̂² * ν_eff,z`;
   - Hatch #3 threshold coupling: `(3/2) σ̂ - 1 / √6 > 0 ↔ √6 / 9 < σ̂`; staying inside the safe
     window `0 < σ̂ < √6 / 9` under linear-inflow bound `|b| ≤ |a|` (`C_S ≤ 6`) forces
     `(R / δ_z)² > 15 ρ²` and `ν_eff,z > 15 ρ² / Re_Γ`;
   - Asymptotic vise: along any filter `l` with bounded `C_S ≤ C_max`, `ρ ≥ ρ₀ > 0`, and
     `σ̂ → 0⁺`, axial effective viscosity diverges `ν_eff,z → +∞` and aspect ratio collapses
     `δ_z / R → 0`. -/
theorem z0_symmetry_plane_eigen_geometry_and_aspect_ratio_vise :
    (∀ a b g : ℝ,
      let A := z0VelGradMat a b g
      let S := symPart A
      let Ω := skewPart A
      let ω := vortVec A
      A.trace = 0 ∧
      ω = ![-g, 0, 0] ∧
      Ω = skewOfOmega ω ∧
      S *ᵥ ω = a • ω ∧
      quadForm ω S = a * vecSqNorm ω) ∧
    (∀ a b g : ℝ,
      let A := z0VelGradMat a b g
      let S := symPart A
      invQ A = -(a ^ 2 + a * b + b ^ 2) ∧
      invQ A = -((a + b / 2) ^ 2 + (3 / 4 : ℝ) * b ^ 2) ∧
      invQ A ≤ 0 ∧
      (invQ A = 0 ↔ a = 0 ∧ b = 0) ∧
      invR A = a * b * (a + b) ∧
      invR A = -A.det ∧
      -invR A = a ^ 3 + invQ A * a ∧
      hsNormSq S = 2 * (a ^ 2 + a * b + b ^ 2) + (1 / 2 : ℝ) * g ^ 2 ∧
      (1 / 2 : ℝ) * g ^ 2 ≤ hsNormSq S ∧
      (g ≠ 0 →
        let σhat := a / Real.sqrt (hsNormSq S)
        σhat ^ 2 = a ^ 2 / (2 * (a ^ 2 + a * b + b ^ 2) + (1 / 2 : ℝ) * g ^ 2) ∧
        |σhat| ≤ Real.sqrt 2 * |a| / |g|)) ∧
    ((∀ σhat : ℝ, ((3 / 2 : ℝ) * σhat - 1 / Real.sqrt 6 > 0 ↔ Real.sqrt 6 / 9 < σhat) ∧
        (0 < σhat → (σhat < Real.sqrt 6 / 9 ↔ σhat ^ 2 < 2 / 27))) ∧
      (∀ a b g R δ_z ur ut Re_Γ : ℝ,
        a ≠ 0 → g ≠ 0 → 0 < R → 0 < δ_z → 0 < ur → 0 < ut → 0 < Re_Γ →
        |a| = ur / R → |g| = ut / δ_z →
        let A := z0VelGradMat a b g
        let σhat := a / Real.sqrt (hsNormSq (symPart A))
        let ρ := ur / ut
        let ν_eff_z := (1 / Re_Γ) * (R / δ_z) ^ 2
        let C_S := 2 * (a ^ 2 + a * b + b ^ 2) / a ^ 2
        σhat ^ 2 * ((Re_Γ / (2 * ρ ^ 2)) * ν_eff_z + C_S) = 1 ∧
        ν_eff_z = (2 * ρ ^ 2 / Re_Γ) * (1 / σhat ^ 2 - C_S) ∧
        σhat ^ 2 * ν_eff_z ≤ 2 * ρ ^ 2 / Re_Γ ∧
        (C_S * σhat ^ 2 ≤ 1 / 2 → ρ ^ 2 / Re_Γ ≤ σhat ^ 2 * ν_eff_z) ∧
        (|b| ≤ |a| → C_S ≤ 6) ∧
        (|b| ≤ |a| → 0 < σhat → σhat < Real.sqrt 6 / 9 →
          15 * ρ ^ 2 < (R / δ_z) ^ 2 ∧ 15 * ρ ^ 2 / Re_Γ < ν_eff_z)) ∧
      (∀ {ι : Type*} (l : Filter ι) (Re_Γ ρ₀ C_max : ℝ)
        (σhat ν_eff_z C_S ρ R δ_z : ι → ℝ),
        0 < Re_Γ → 0 < ρ₀ → 0 ≤ C_max →
        (∀ i, 0 < σhat i ∧ ρ₀ ≤ ρ i ∧ 0 ≤ C_S i ∧ C_S i ≤ C_max ∧ 0 < R i ∧ 0 < δ_z i ∧
          ν_eff_z i = (1 / Re_Γ) * (R i / δ_z i) ^ 2 ∧
          (σhat i) ^ 2 * ((Re_Γ / (2 * (ρ i) ^ 2)) * ν_eff_z i + C_S i) = 1) →
        Tendsto σhat l (nhds 0) →
        Tendsto ν_eff_z l atTop ∧ Tendsto (fun i => δ_z i / R i) l (nhds 0))) := by
  refine ⟨?_, ?_, ⟨?_, ?_, ?_⟩⟩
  · -- Part (a): Exact 3×3 eigen-geometry on z = 0
    intro a b g
    dsimp only
    refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · simp only [z0VelGradMat, Matrix.trace, Matrix.diag, Matrix.of_apply, Fin.sum_univ_three,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
        Matrix.tail_cons, Fin.isValue]
      ring
    · apply vec3_ext'' <;>
        simp only [vortVec, z0VelGradMat, Matrix.of_apply, Matrix.cons_val_zero,
          Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons,
          Fin.isValue] <;> ring
    · apply mat3_ext'' <;>
        simp only [skewPart, skewOfOmega, vortVec, z0VelGradMat, Matrix.sub_apply,
          Matrix.smul_apply, Matrix.transpose_apply, Matrix.of_apply, smul_eq_mul,
          Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
          Matrix.tail_cons, Fin.isValue] <;> ring
    · apply vec3_ext'' <;>
        simp only [symPart, vortVec, z0VelGradMat, Matrix.mulVec, dotProduct, Matrix.add_apply,
          Matrix.smul_apply, Matrix.transpose_apply, Matrix.of_apply, Pi.smul_apply,
          smul_eq_mul, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one,
          Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, Fin.isValue] <;> ring
    · simp only [quadForm, symPart, vortVec, z0VelGradMat, vecSqNorm, Matrix.add_apply,
        Matrix.smul_apply, Matrix.transpose_apply, Matrix.of_apply, smul_eq_mul,
        Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons, Fin.isValue]
      ring
  · -- Part (b): Exact invariants Q, R, ‖S‖_F², and |σ̂| bound
    intro a b g
    dsimp only
    have hQ1 : invQ (z0VelGradMat a b g) = -(a ^ 2 + a * b + b ^ 2) := by
      simp only [invQ, z0VelGradMat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.of_apply,
        Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons, Fin.isValue]
      ring
    have hQ2 : invQ (z0VelGradMat a b g) = -((a + b / 2) ^ 2 + (3 / 4 : ℝ) * b ^ 2) := by
      rw [hQ1]; ring
    have hQle : invQ (z0VelGradMat a b g) ≤ 0 := by
      rw [hQ2]; nlinarith only [sq_nonneg (a + b / 2), sq_nonneg b]
    have hQ0 : invQ (z0VelGradMat a b g) = 0 ↔ a = 0 ∧ b = 0 := by
      rw [hQ2]
      constructor
      · intro h
        have hb0 : b = 0 := by nlinarith only [h, sq_nonneg (a + b / 2)]
        have ha0 : a = 0 := by subst hb0; nlinarith only [h]
        exact ⟨ha0, hb0⟩
      · rintro ⟨rfl, rfl⟩; norm_num
    have hR1 : invR (z0VelGradMat a b g) = a * b * (a + b) := by
      simp only [invR, z0VelGradMat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.of_apply,
        Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons, Fin.isValue]
      ring
    have hdet : -(z0VelGradMat a b g).det = a * b * (a + b) := by
      simp only [Matrix.det_fin_three, z0VelGradMat, Matrix.of_apply, Matrix.cons_val_zero,
        Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, Fin.isValue]
      ring
    have hS2 : hsNormSq (symPart (z0VelGradMat a b g)) =
        2 * (a ^ 2 + a * b + b ^ 2) + (1 / 2 : ℝ) * g ^ 2 := by
      rw [hsNormSq_expand']
      simp only [symPart, z0VelGradMat, Matrix.add_apply, Matrix.smul_apply,
        Matrix.transpose_apply, Matrix.of_apply, smul_eq_mul, Matrix.cons_val_zero,
        Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, Fin.isValue]
      ring
    have hquad_nn : 0 ≤ a ^ 2 + a * b + b ^ 2 := by
      have hid : a ^ 2 + a * b + b ^ 2 = (a + b / 2) ^ 2 + (3 / 4 : ℝ) * b ^ 2 := by ring
      rw [hid]; positivity
    have hS2_ge : (1 / 2 : ℝ) * g ^ 2 ≤ hsNormSq (symPart (z0VelGradMat a b g)) := by
      rw [hS2]; linarith only [hquad_nn]
    refine ⟨hQ1, hQ2, hQle, hQ0, hR1, by linarith only [hR1, hdet],
      by rw [hR1, hQ1]; ring, hS2, hS2_ge, ?_⟩
    intro hg
    have hg2 : 0 < g ^ 2 := sq_pos_of_ne_zero hg
    have hS2_pos : 0 < hsNormSq (symPart (z0VelGradMat a b g)) := by linarith only [hS2_ge, hg2]
    have hsig2 : (a / Real.sqrt (hsNormSq (symPart (z0VelGradMat a b g)))) ^ 2 =
        a ^ 2 / (2 * (a ^ 2 + a * b + b ^ 2) + (1 / 2 : ℝ) * g ^ 2) := by
      rw [div_pow, Real.sq_sqrt (le_of_lt hS2_pos), hS2]
    refine ⟨hsig2, ?_⟩
    have hsq_le : (a / Real.sqrt (hsNormSq (symPart (z0VelGradMat a b g)))) ^ 2 ≤
        (Real.sqrt 2 * |a| / |g|) ^ 2 := by
      rw [hsig2, div_pow, mul_pow, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2), sq_abs, sq_abs]
      have h1 : a ^ 2 / (2 * (a ^ 2 + a * b + b ^ 2) + (1 / 2 : ℝ) * g ^ 2) ≤
          a ^ 2 / ((1 / 2 : ℝ) * g ^ 2) :=
        div_le_div_of_nonneg_left (sq_nonneg a) (by positivity) (by linarith only [hquad_nn])
      have h2 : a ^ 2 / ((1 / 2 : ℝ) * g ^ 2) = 2 * a ^ 2 / g ^ 2 := by
        field_simp [hg]
      linarith only [h1, h2]
    exact abs_le_of_sq_le_sq hsq_le (by positivity)
  · -- Part (c1): Hatch #3 √6/9 threshold equivalence
    intro σhat
    have hsq6 : (Real.sqrt 6) ^ 2 = 6 := Real.sq_sqrt (by norm_num)
    have hsqrt6_pos : 0 < Real.sqrt 6 := Real.sqrt_pos.mpr (by norm_num)
    have hid : 1 / Real.sqrt 6 = Real.sqrt 6 / 6 := by
      field_simp [ne_of_gt hsqrt6_pos]; linarith only [hsq6]
    refine ⟨?_, ?_⟩
    · rw [hid]; constructor <;> intro h <;> linarith only [h]
    · intro hσ
      have hsq_val : (Real.sqrt 6 / 9) ^ 2 = 2 / 27 := by
        rw [div_pow, hsq6]; norm_num
      constructor
      · intro hlt
        have h := mul_lt_mul'' hlt hlt (le_of_lt hσ) (le_of_lt hσ)
        rw [← sq, ← sq, hsq_val] at h
        exact h
      · intro hlt
        by_contra hge
        push Not at hge
        have h := mul_le_mul hge hge (by positivity) (le_of_lt hσ)
        rw [← sq, ← sq, hsq_val] at h
        linarith only [h, hlt]
  · -- Part (c2): Exact closed-form aspect-ratio vise identity & Hatch #3 coupling
    intro a b g R δ_z ur ut Re_Γ ha hg hR hδ hur hut hRe habs_a habs_g
    dsimp only
    have hS2 : hsNormSq (symPart (z0VelGradMat a b g)) =
        2 * (a ^ 2 + a * b + b ^ 2) + (1 / 2 : ℝ) * g ^ 2 := by
      rw [hsNormSq_expand']
      simp only [symPart, z0VelGradMat, Matrix.add_apply, Matrix.smul_apply,
        Matrix.transpose_apply, Matrix.of_apply, smul_eq_mul, Matrix.cons_val_zero,
        Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, Fin.isValue]
      ring
    have hquad_nn : 0 ≤ a ^ 2 + a * b + b ^ 2 := by
      have hid : a ^ 2 + a * b + b ^ 2 = (a + b / 2) ^ 2 + (3 / 4 : ℝ) * b ^ 2 := by ring
      rw [hid]; positivity
    have hS2_pos : 0 < hsNormSq (symPart (z0VelGradMat a b g)) := by
      rw [hS2]; have := sq_pos_of_ne_zero hg; linarith only [hquad_nn, this]
    have ha2 : a ^ 2 = (ur / R) ^ 2 := by rw [← sq_abs a, habs_a]
    have hg2 : g ^ 2 = (ut / δ_z) ^ 2 := by rw [← sq_abs g, habs_g]
    have hsig2 : (a / Real.sqrt (hsNormSq (symPart (z0VelGradMat a b g)))) ^ 2 =
        a ^ 2 / (2 * (a ^ 2 + a * b + b ^ 2) + (1 / 2 : ℝ) * g ^ 2) := by
      rw [div_pow, Real.sq_sqrt (le_of_lt hS2_pos), hS2]
    have hga : g ^ 2 / (2 * a ^ 2) =
        (Re_Γ / (2 * (ur / ut) ^ 2)) * ((1 / Re_Γ) * (R / δ_z) ^ 2) := by
      rw [ha2, hg2]
      field_simp [ne_of_gt hR, ne_of_gt hδ, ne_of_gt hur, ne_of_gt hut, ne_of_gt hRe]
    have hvise : (a / Real.sqrt (hsNormSq (symPart (z0VelGradMat a b g)))) ^ 2 *
        ((Re_Γ / (2 * (ur / ut) ^ 2)) * ((1 / Re_Γ) * (R / δ_z) ^ 2) +
          2 * (a ^ 2 + a * b + b ^ 2) / a ^ 2) = 1 := by
      rw [hsig2, ← hga]
      have hden_ne : 2 * (a ^ 2 + a * b + b ^ 2) + (1 / 2 : ℝ) * g ^ 2 ≠ 0 := by
        rw [← hS2]; exact ne_of_gt hS2_pos
      have hsum : g ^ 2 / (2 * a ^ 2) + 2 * (a ^ 2 + a * b + b ^ 2) / a ^ 2 =
          (2 * (a ^ 2 + a * b + b ^ 2) + (1 / 2 : ℝ) * g ^ 2) / a ^ 2 := by
        field_simp [ha]; ring
      rw [hsum, div_mul_div_comm, mul_comm (a ^ 2),
        div_self (mul_ne_zero hden_ne (pow_ne_zero 2 ha))]
    have hsig2_pos : 0 < (a / Real.sqrt (hsNormSq (symPart (z0VelGradMat a b g)))) ^ 2 := by
      rw [hsig2]; exact div_pos (sq_pos_of_ne_zero ha) (by rwa [← hS2])
    have hnu_eq : (1 / Re_Γ) * (R / δ_z) ^ 2 =
        (2 * (ur / ut) ^ 2 / Re_Γ) *
          (1 / (a / Real.sqrt (hsNormSq (symPart (z0VelGradMat a b g)))) ^ 2 -
            2 * (a ^ 2 + a * b + b ^ 2) / a ^ 2) := by
      have hinv : (Re_Γ / (2 * (ur / ut) ^ 2)) * ((1 / Re_Γ) * (R / δ_z) ^ 2) +
          2 * (a ^ 2 + a * b + b ^ 2) / a ^ 2 =
          1 / (a / Real.sqrt (hsNormSq (symPart (z0VelGradMat a b g)))) ^ 2 := by
        have hinv' := eq_inv_of_mul_eq_one_right hvise
        rwa [← one_div] at hinv'
      have hsub : (Re_Γ / (2 * (ur / ut) ^ 2)) * ((1 / Re_Γ) * (R / δ_z) ^ 2) =
          1 / (a / Real.sqrt (hsNormSq (symPart (z0VelGradMat a b g)))) ^ 2 -
            2 * (a ^ 2 + a * b + b ^ 2) / a ^ 2 := by linarith only [hinv]
      have hRe_ne : Re_Γ ≠ 0 := ne_of_gt hRe
      have hur_ne : ur ≠ 0 := ne_of_gt hur
      have hut_ne : ut ≠ 0 := ne_of_gt hut
      have hmul := congr_arg (fun x => (2 * (ur / ut) ^ 2 / Re_Γ) * x) hsub
      rw [← hmul]
      field_simp [hRe_ne, hur_ne, hut_ne]
    have hCS_nn : 0 ≤ 2 * (a ^ 2 + a * b + b ^ 2) / a ^ 2 := by positivity
    have hprod_le : (a / Real.sqrt (hsNormSq (symPart (z0VelGradMat a b g)))) ^ 2 *
        ((1 / Re_Γ) * (R / δ_z) ^ 2) ≤ 2 * (ur / ut) ^ 2 / Re_Γ := by
      have h1 : (Re_Γ / (2 * (ur / ut) ^ 2)) *
          ((a / Real.sqrt (hsNormSq (symPart (z0VelGradMat a b g)))) ^ 2 *
            ((1 / Re_Γ) * (R / δ_z) ^ 2)) ≤ 1 := by
        have hnn : 0 ≤ (a / Real.sqrt (hsNormSq (symPart (z0VelGradMat a b g)))) ^ 2 *
            (2 * (a ^ 2 + a * b + b ^ 2) / a ^ 2) := mul_nonneg (le_of_lt hsig2_pos) hCS_nn
        linarith only [hvise, hnn]
      have hfac : 0 < 2 * (ur / ut) ^ 2 / Re_Γ := by positivity
      have h2 := mul_le_mul_of_nonneg_left h1 (le_of_lt hfac)
      have hrew : (2 * (ur / ut) ^ 2 / Re_Γ) *
          ((Re_Γ / (2 * (ur / ut) ^ 2)) *
            ((a / Real.sqrt (hsNormSq (symPart (z0VelGradMat a b g)))) ^ 2 *
              ((1 / Re_Γ) * (R / δ_z) ^ 2))) =
          (a / Real.sqrt (hsNormSq (symPart (z0VelGradMat a b g)))) ^ 2 *
            ((1 / Re_Γ) * (R / δ_z) ^ 2) := by
        field_simp [ne_of_gt hRe, ne_of_gt hur, ne_of_gt hut]
      linarith only [h2, hrew]
    have hprod_ge : 2 * (a ^ 2 + a * b + b ^ 2) / a ^ 2 *
        (a / Real.sqrt (hsNormSq (symPart (z0VelGradMat a b g)))) ^ 2 ≤ 1 / 2 →
        (ur / ut) ^ 2 / Re_Γ ≤
          (a / Real.sqrt (hsNormSq (symPart (z0VelGradMat a b g)))) ^ 2 *
            ((1 / Re_Γ) * (R / δ_z) ^ 2) := by
      intro hhalf
      have h1 : 1 / 2 ≤ (Re_Γ / (2 * (ur / ut) ^ 2)) *
          ((a / Real.sqrt (hsNormSq (symPart (z0VelGradMat a b g)))) ^ 2 *
            ((1 / Re_Γ) * (R / δ_z) ^ 2)) := by
        linarith only [hvise, hhalf]
      have hfac : 0 < 2 * (ur / ut) ^ 2 / Re_Γ := by positivity
      have h2 := mul_le_mul_of_nonneg_left h1 (le_of_lt hfac)
      have hrew : (2 * (ur / ut) ^ 2 / Re_Γ) *
          ((Re_Γ / (2 * (ur / ut) ^ 2)) *
            ((a / Real.sqrt (hsNormSq (symPart (z0VelGradMat a b g)))) ^ 2 *
              ((1 / Re_Γ) * (R / δ_z) ^ 2))) =
          (a / Real.sqrt (hsNormSq (symPart (z0VelGradMat a b g)))) ^ 2 *
            ((1 / Re_Γ) * (R / δ_z) ^ 2) := by
        field_simp [ne_of_gt hRe, ne_of_gt hur, ne_of_gt hut]
      have hrewL : (2 * (ur / ut) ^ 2 / Re_Γ) * (1 / 2) = (ur / ut) ^ 2 / Re_Γ := by ring
      linarith only [h2, hrew, hrewL]
    have hCS_le6 : |b| ≤ |a| → 2 * (a ^ 2 + a * b + b ^ 2) / a ^ 2 ≤ 6 := by
      intro hba
      have hb2 : b ^ 2 ≤ a ^ 2 := by
        have := mul_self_le_mul_self (abs_nonneg b) hba
        rwa [← sq, ← sq, sq_abs, sq_abs] at this
      have hab : a * b ≤ a ^ 2 := by
        have h1 : a * b ≤ |a * b| := le_abs_self _
        rw [abs_mul] at h1
        have h2 : |a| * |b| ≤ |a| * |a| := mul_le_mul_of_nonneg_left hba (abs_nonneg a)
        rw [← sq, sq_abs] at h2
        linarith only [h1, h2]
      rw [div_le_iff₀ (sq_pos_of_ne_zero ha)]
      linarith only [hb2, hab]
    refine ⟨hvise, hnu_eq, hprod_le, hprod_ge, hCS_le6, ?_⟩
    intro hba hσpos hσlt
    have hsq6 : (Real.sqrt 6) ^ 2 = 6 := Real.sq_sqrt (by norm_num)
    have hsig_lt : (a / Real.sqrt (hsNormSq (symPart (z0VelGradMat a b g)))) ^ 2 < 2 / 27 := by
      have h := mul_lt_mul'' hσlt hσlt (le_of_lt hσpos) (le_of_lt hσpos)
      rw [← sq, ← sq, div_pow (Real.sqrt 6) 9, hsq6] at h
      linarith only [h]
    have hinv_gt : 27 / 2 < 1 / (a / Real.sqrt (hsNormSq (symPart (z0VelGradMat a b g)))) ^ 2 := by
      rw [lt_div_iff₀ hsig2_pos]
      linarith only [hsig_lt]
    have h6 := hCS_le6 hba
    have hdiff_gt : 15 / 2 <
        1 / (a / Real.sqrt (hsNormSq (symPart (z0VelGradMat a b g)))) ^ 2 -
          2 * (a ^ 2 + a * b + b ^ 2) / a ^ 2 := by
      linarith only [hinv_gt, h6]
    have hnu_gt : 15 * (ur / ut) ^ 2 / Re_Γ < (1 / Re_Γ) * (R / δ_z) ^ 2 := by
      rw [hnu_eq]
      have hfac : 0 < 2 * (ur / ut) ^ 2 / Re_Γ := by positivity
      have hmul := mul_lt_mul_of_pos_left hdiff_gt hfac
      have hrew : (2 * (ur / ut) ^ 2 / Re_Γ) * (15 / 2) = 15 * (ur / ut) ^ 2 / Re_Γ := by ring
      linarith only [hmul, hrew]
    have hasp_gt : 15 * (ur / ut) ^ 2 < (R / δ_z) ^ 2 := by
      have hmul := mul_lt_mul_of_pos_left hnu_gt hRe
      have hL : Re_Γ * (15 * (ur / ut) ^ 2 / Re_Γ) = 15 * (ur / ut) ^ 2 := by
        field_simp [ne_of_gt hRe]
      have hR' : Re_Γ * ((1 / Re_Γ) * (R / δ_z) ^ 2) = (R / δ_z) ^ 2 := by
        field_simp [ne_of_gt hRe]
      linarith only [hmul, hL, hR']
    exact ⟨hasp_gt, hnu_gt⟩
  · -- Part (c3): Asymptotic vise σ̂ → 0⁺ ⇒ ν_eff,z → +∞ and δ_z / R → 0
    intro ι l Re_Γ ρ₀ C_max σhat ν_eff_z C_S ρ R δ_z hRe hρ₀ hCmax hall hσ0
    have hσ2_gt : Tendsto (fun i => (σhat i) ^ 2) l (nhdsWithin 0 (Set.Ioi 0)) := by
      have h0 : Tendsto (fun i => (σhat i) ^ 2) l (nhds 0) := by
        simpa only [zero_pow (by norm_num : 2 ≠ 0)] using hσ0.pow 2
      exact tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within _ h0
        (Eventually.of_forall fun i => sq_pos_of_pos (hall i).1)
    have hinv_top : Tendsto (fun i => ((σhat i) ^ 2)⁻¹) l atTop :=
      tendsto_inv_nhdsGT_zero'.comp hσ2_gt
    have hsub_top : Tendsto (fun i => ((σhat i) ^ 2)⁻¹ - C_max) l atTop := by
      simpa only [sub_eq_add_neg] using hinv_top.atTop_add (tendsto_const_nhds (x := -C_max))
    have hlow_top : Tendsto (fun i => (2 * ρ₀ ^ 2 / Re_Γ) * (((σhat i) ^ 2)⁻¹ - C_max)) l atTop :=
      Filter.Tendsto.const_mul_atTop (by positivity) hsub_top
    have hnu_top : Tendsto ν_eff_z l atTop := by
      refine tendsto_atTop_mono (fun i => ?_) hlow_top
      obtain ⟨hσi, hρi, _, hCSi, _, _, _, hvise_i⟩ := hall i
      have hρi_pos : 0 < ρ i := lt_of_lt_of_le hρ₀ hρi
      have hinv_eq : (Re_Γ / (2 * (ρ i) ^ 2)) * ν_eff_z i + C_S i = ((σhat i) ^ 2)⁻¹ :=
        eq_inv_of_mul_eq_one_right hvise_i
      have hnu_eq_i : ν_eff_z i = (2 * (ρ i) ^ 2 / Re_Γ) * (((σhat i) ^ 2)⁻¹ - C_S i) := by
        have h1 : (Re_Γ / (2 * (ρ i) ^ 2)) * ν_eff_z i = ((σhat i) ^ 2)⁻¹ - C_S i := by
          linarith only [hinv_eq]
        have h2 := congr_arg (fun x => (2 * (ρ i) ^ 2 / Re_Γ) * x) h1
        rw [← h2]
        field_simp [ne_of_gt hRe, ne_of_gt hρi_pos]
      have hρ2 : ρ₀ ^ 2 ≤ (ρ i) ^ 2 := by nlinarith only [hρ₀, hρi]
      have hfac_le : 2 * ρ₀ ^ 2 / Re_Γ ≤ 2 * (ρ i) ^ 2 / Re_Γ :=
        div_le_div_of_nonneg_right (by linarith only [hρ2]) (le_of_lt hRe)
      have hdiff_le : ((σhat i) ^ 2)⁻¹ - C_max ≤ ((σhat i) ^ 2)⁻¹ - C_S i := by
        linarith only [hCSi]
      have hnu_nn : 0 ≤ ν_eff_z i := by
        have := (hall i).2.2.2.2.2.2.1
        rw [this]; positivity
      have hdiff_nn : 0 ≤ ((σhat i) ^ 2)⁻¹ - C_S i := by
        have h1 : (Re_Γ / (2 * (ρ i) ^ 2)) * ν_eff_z i = ((σhat i) ^ 2)⁻¹ - C_S i := by
          linarith only [hinv_eq]
        rw [← h1]; positivity
      rw [hnu_eq_i]
      rcases le_or_gt (((σhat i) ^ 2)⁻¹ - C_max) 0 with hneg | hpos
      · exact le_trans (mul_nonpos_of_nonneg_of_nonpos (by positivity) hneg)
          (mul_nonneg (by positivity) hdiff_nn)
      · exact mul_le_mul hfac_le hdiff_le (le_of_lt hpos) (by positivity)
    refine ⟨hnu_top, ?_⟩
    have hsq_top : Tendsto (fun i => (R i / δ_z i) ^ 2) l atTop := by
      have h := Filter.Tendsto.const_mul_atTop hRe hnu_top
      refine h.congr fun i => ?_
      rw [(hall i).2.2.2.2.2.2.1]
      field_simp [ne_of_gt hRe]
    have hinv_sq : Tendsto (fun i => (δ_z i / R i) ^ 2) l (nhds 0) := by
      have h := tendsto_inv_atTop_zero.comp hsq_top
      refine h.congr fun i => ?_
      dsimp only [Function.comp_def]
      rw [div_pow, inv_div, div_pow]
    have hsqrt := (Real.continuous_sqrt.tendsto 0).comp hinv_sq
    rw [Real.sqrt_zero] at hsqrt
    refine hsqrt.congr fun i => ?_
    dsimp only [Function.comp_def]
    exact Real.sqrt_sq (div_nonneg (le_of_lt (hall i).2.2.2.2.2.1) (le_of_lt (hall i).2.2.2.2.1))

-- ============================================================================
-- Section 6: Theorem 68 — Nonlocal 5D Biharmonic Log Window & Wei's 3/2 Cutoff
-- ============================================================================

/-- **Theorem 68 (Nonlocal 5D Biharmonic Logarithmic Window & Wei's `q ≥ 3/2` Cutoff):**
For `0 < r_min < R < R₀`, letting `L_min = ln(R₀ / r_min) > L_R = ln(R₀ / R) > 0`:
1. **Exact FTC evaluation via `HasDerivAt` of `I_q(r_min, R, R₀) = ∫_{r_min}^R |ln(ρ / R₀)|^(-2q) / ρ dρ`:**
   - **`q = 0`:** `I₀ = ln(R / r_min) = L_min - L_R` (diverges to `+∞` as `r_min → 0⁺`).
   - **`0 < q < 1/2`:** `I_q = (L_min^(1 - 2q) - L_R^(1 - 2q)) / (1 - 2q)` (diverges to `+∞` as `r_min → 0⁺`).
   - **`q = 1/2`:** `I_{1/2} = ln(L_min / L_R)` (diverges doubly-logarithmically to `+∞` as `r_min → 0⁺`).
   - **`q > 1/2`:** `I_q = (L_R^(1 - 2q) - L_min^(1 - 2q)) / (2q - 1) < L_R^(1 - 2q) / (2q - 1)`
     (**uniformly bounded** independently of `r_min ∈ (0, R)`!) and converges to
     `L_R^(1 - 2q) / (2q - 1)` as `r_min → 0⁺`.
2. **Exact three-regime partition & Burgers–Lundgren / Wei unification:**
   - Every `q ≥ 0` falls into exclusively one of three regimes:
     - **Regime I (`0 ≤ q ≤ 1/2`):** biharmonic log-divergent (`I_q → +∞` as `r_min → 0⁺`);
     - **Regime II (`1/2 < q < 3/2`):** biharmonic uniformly bounded (`< L_R^(1 - 2q) / (2q - 1)`)
       yet strictly below Wei's 2016 regularity cutoff `q = 3/2`;
     - **Regime III (`3/2 ≤ q`):** both biharmonic uniformly bounded AND Wei-regular (`q ≥ 3/2`).
   - **Burgers–Lundgren `c_R = 1/2` (`q = 1`):** `1 ∈ (1/2, 3/2)` (strictly in Regime II),
     `I₁(r_min, R, R₀) = 1 / L_R - 1 / L_min < 1 / L_R` with limit `1 / L_R`, and the
     Theorem 65 critical solution obeys
     `lim_{τ → 0⁺} ln(T / τ) · blGammaMax (1/2) T ν R₀ A₀ (T - τ) = blGammaMax (1/2) T ν R₀ A₀ 0 · R₀² / (4 ν T) > 0`. -/
theorem nonlocal_5d_biharmonic_log_window_and_wei_cutoff :
    (∀ R R₀ : ℝ, 0 < R → R < R₀ →
      let L_R := Real.log (R₀ / R)
      0 < L_R ∧
      -- (a1) q = 0
      ((∀ r_min : ℝ, 0 < r_min → r_min < R →
          let L_min := Real.log (R₀ / r_min)
          biharmonicLogShellIntegral 0 r_min R R₀ = Real.log (R / r_min) ∧
          biharmonicLogShellIntegral 0 r_min R R₀ = L_min - L_R) ∧
        Tendsto (fun r_min => biharmonicLogShellIntegral 0 r_min R R₀)
          (nhdsWithin 0 (Set.Ioi 0)) atTop) ∧
      -- (a2) 0 < q < 1/2
      (∀ q : ℝ, 0 < q → q < 1 / 2 →
        (∀ r_min : ℝ, 0 < r_min → r_min < R →
          let L_min := Real.log (R₀ / r_min)
          biharmonicLogShellIntegral q r_min R R₀ =
            (L_min ^ (1 - 2 * q) - L_R ^ (1 - 2 * q)) / (1 - 2 * q)) ∧
        Tendsto (fun r_min => biharmonicLogShellIntegral q r_min R R₀)
          (nhdsWithin 0 (Set.Ioi 0)) atTop) ∧
      -- (a3) q = 1/2
      ((∀ r_min : ℝ, 0 < r_min → r_min < R →
          let L_min := Real.log (R₀ / r_min)
          biharmonicLogShellIntegral (1 / 2) r_min R R₀ = Real.log (L_min / L_R)) ∧
        Tendsto (fun r_min => biharmonicLogShellIntegral (1 / 2) r_min R R₀)
          (nhdsWithin 0 (Set.Ioi 0)) atTop) ∧
      -- (a4) q > 1/2
      (∀ q : ℝ, 1 / 2 < q →
        (∀ r_min : ℝ, 0 < r_min → r_min < R →
          let L_min := Real.log (R₀ / r_min)
          biharmonicLogShellIntegral q r_min R R₀ =
            (L_R ^ (1 - 2 * q) - L_min ^ (1 - 2 * q)) / (2 * q - 1) ∧
          biharmonicLogShellIntegral q r_min R R₀ < L_R ^ (1 - 2 * q) / (2 * q - 1)) ∧
        Tendsto (fun r_min => biharmonicLogShellIntegral q r_min R R₀)
          (nhdsWithin 0 (Set.Ioi 0)) (nhds (L_R ^ (1 - 2 * q) / (2 * q - 1))))) ∧
    ((∀ q R R₀ : ℝ, 0 ≤ q → 0 < R → R < R₀ →
        let L_R := Real.log (R₀ / R)
        (q ≤ 1 / 2 ∧ Tendsto (fun r_min => biharmonicLogShellIntegral q r_min R R₀)
          (nhdsWithin 0 (Set.Ioi 0)) atTop) ∨
        (1 / 2 < q ∧ q < 3 / 2 ∧
          ∀ r_min : ℝ, 0 < r_min → r_min < R →
            biharmonicLogShellIntegral q r_min R R₀ < L_R ^ (1 - 2 * q) / (2 * q - 1)) ∨
        (3 / 2 ≤ q ∧
          ∀ r_min : ℝ, 0 < r_min → r_min < R →
            biharmonicLogShellIntegral q r_min R R₀ < L_R ^ (1 - 2 * q) / (2 * q - 1))) ∧
      (∀ R R₀ : ℝ, 0 < R → R < R₀ →
        let L_R := Real.log (R₀ / R)
        (1 / 2 : ℝ) < 1 ∧ (1 : ℝ) < 3 / 2 ∧
        (∀ r_min : ℝ, 0 < r_min → r_min < R →
          let L_min := Real.log (R₀ / r_min)
          biharmonicLogShellIntegral 1 r_min R R₀ = 1 / L_R - 1 / L_min ∧
          biharmonicLogShellIntegral 1 r_min R R₀ < 1 / L_R) ∧
        Tendsto (fun r_min => biharmonicLogShellIntegral 1 r_min R R₀)
          (nhdsWithin 0 (Set.Ioi 0)) (nhds (1 / L_R))) ∧
      (∀ T ν R₀ A₀ : ℝ, 0 < T → 0 < ν → 0 < R₀ → 0 < A₀ →
        Tendsto (fun τ : ℝ => Real.log (T / τ) * blGammaMax (1 / 2) T ν R₀ A₀ (T - τ))
          (nhdsWithin 0 (Set.Ioi 0))
          (nhds (blGammaMax (1 / 2) T ν R₀ A₀ 0 * (R₀ ^ 2 / (4 * ν * T)))) ∧
        0 < blGammaMax (1 / 2) T ν R₀ A₀ 0 * (R₀ ^ 2 / (4 * ν * T)))) := by
  -- Helper: general FTC formula for q ≠ 1/2
  have hgen_ne : ∀ (q r_min R R₀ : ℝ), q ≠ 1 / 2 → 0 < r_min → r_min < R → R < R₀ →
      biharmonicLogShellIntegral q r_min R R₀ =
        (Real.log (R₀ / r_min) ^ (1 - 2 * q) - Real.log (R₀ / R) ^ (1 - 2 * q)) / (1 - 2 * q) := by
    intro q r_min R R₀ hq hrm hrmR hRR₀
    have hR₀ : 0 < R₀ := lt_trans (lt_trans hrm hrmR) hRR₀
    have h12ne : 1 - 2 * q ≠ 0 := by intro h; apply hq; linarith only [h]
    unfold biharmonicLogShellIntegral
    have hrew : Set.EqOn (fun ρ : ℝ => |Real.log (ρ / R₀)| ^ (-2 * q) / ρ)
        (fun ρ : ℝ => (Real.log (R₀ / ρ)) ^ (-2 * q) / ρ) (Set.uIcc r_min R) := by
      intro ρ hρ
      dsimp only
      rw [Set.uIcc_of_le (le_of_lt hrmR)] at hρ
      have hρpos : 0 < ρ := lt_of_lt_of_le hrm hρ.1
      have hρlt : ρ < R₀ := lt_of_le_of_lt hρ.2 hRR₀
      have hlog_neg : Real.log (ρ / R₀) < 0 := Real.log_neg (div_pos hρpos hR₀) ((div_lt_one hR₀).mpr hρlt)
      have habs : |Real.log (ρ / R₀)| = Real.log (R₀ / ρ) := by
        rw [abs_of_neg hlog_neg, Real.log_div (ne_of_gt hρpos) (ne_of_gt hR₀),
          Real.log_div (ne_of_gt hR₀) (ne_of_gt hρpos)]
        ring
      rw [habs]
    rw [intervalIntegral.integral_congr hrew]
    let F : ℝ → ℝ := fun ρ => -((Real.log (R₀ / ρ)) ^ (1 - 2 * q) / (1 - 2 * q))
    have hF : ∀ ρ ∈ Set.uIcc r_min R,
        HasDerivAt F ((Real.log (R₀ / ρ)) ^ (-2 * q) / ρ) ρ := by
      intro ρ hρ
      rw [Set.uIcc_of_le (le_of_lt hrmR)] at hρ
      have hρpos : 0 < ρ := lt_of_lt_of_le hrm hρ.1
      have hρlt : ρ < R₀ := lt_of_le_of_lt hρ.2 hRR₀
      have hLpos : 0 < Real.log (R₀ / ρ) := Real.log_pos ((one_lt_div hρpos).mpr hρlt)
      have hd_L : HasDerivAt (fun s : ℝ => Real.log (R₀ / s)) (-(1 / ρ)) ρ := by
        have hq_d : HasDerivAt (fun s : ℝ => R₀ / s) (-(R₀ / ρ ^ 2)) ρ := by
          refine ((hasDerivAt_const ρ R₀).fun_div (hasDerivAt_id' ρ) (ne_of_gt hρpos)).congr_deriv ?_
          ring
        refine (hasDerivAt_comp_log hq_d (div_pos hR₀ hρpos)).congr_deriv ?_
        field_simp [ne_of_gt hR₀, ne_of_gt hρpos]
      have hd_p := (hasDerivAt_comp_rpow (p := 1 - 2 * q) hd_L hLpos).div_const (1 - 2 * q)
      refine hd_p.neg.congr_deriv ?_
      have hexp : 1 - 2 * q - 1 = -2 * q := by ring
      rw [hexp]
      field_simp [h12ne, ne_of_gt hρpos]
    have hcont : ContinuousOn (fun ρ : ℝ => (Real.log (R₀ / ρ)) ^ (-2 * q) / ρ) (Set.Icc r_min R) := by
      intro ρ hρ
      have hρpos : 0 < ρ := lt_of_lt_of_le hrm hρ.1
      have hρlt : ρ < R₀ := lt_of_le_of_lt hρ.2 hRR₀
      have hLpos : 0 < Real.log (R₀ / ρ) := Real.log_pos ((one_lt_div hρpos).mpr hρlt)
      have hc1 : ContinuousAt (fun s : ℝ => Real.log (R₀ / s)) ρ :=
        (Real.continuousAt_log (ne_of_gt (div_pos hR₀ hρpos))).comp
          (continuousAt_const.div continuousAt_id (ne_of_gt hρpos))
      have hc2 : ContinuousAt (fun s : ℝ => (Real.log (R₀ / s)) ^ (-2 * q)) ρ :=
        ContinuousAt.comp (f := fun s : ℝ => Real.log (R₀ / s)) (g := fun y : ℝ => y ^ (-2 * q))
          (Real.continuousAt_rpow_const (Real.log (R₀ / ρ)) (-2 * q) (Or.inl (ne_of_gt hLpos))) hc1
      exact (hc2.div continuousAt_id (ne_of_gt hρpos)).continuousWithinAt
    have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt hF
      (hcont.intervalIntegrable_of_Icc (le_of_lt hrmR))
    rw [hftc]
    dsimp only [F]
    ring
  -- Helper: q = 1/2 FTC formula
  have hgen_half : ∀ (r_min R R₀ : ℝ), 0 < r_min → r_min < R → R < R₀ →
      biharmonicLogShellIntegral (1 / 2) r_min R R₀ =
        Real.log (Real.log (R₀ / r_min) / Real.log (R₀ / R)) := by
    intro r_min R R₀ hrm hrmR hRR₀
    have hR₀ : 0 < R₀ := lt_trans (lt_trans hrm hrmR) hRR₀
    have hLR : 0 < Real.log (R₀ / R) := Real.log_pos ((one_lt_div (lt_trans hrm hrmR)).mpr hRR₀)
    have hLm : 0 < Real.log (R₀ / r_min) :=
      Real.log_pos ((one_lt_div hrm).mpr (lt_trans hrmR hRR₀))
    unfold biharmonicLogShellIntegral
    have hrew : Set.EqOn (fun ρ : ℝ => |Real.log (ρ / R₀)| ^ (-2 * (1 / 2 : ℝ)) / ρ)
        (fun ρ : ℝ => (Real.log (R₀ / ρ))⁻¹ / ρ) (Set.uIcc r_min R) := by
      intro ρ hρ
      dsimp only
      rw [Set.uIcc_of_le (le_of_lt hrmR)] at hρ
      have hρpos : 0 < ρ := lt_of_lt_of_le hrm hρ.1
      have hρlt : ρ < R₀ := lt_of_le_of_lt hρ.2 hRR₀
      have hlog_neg : Real.log (ρ / R₀) < 0 := Real.log_neg (div_pos hρpos hR₀) ((div_lt_one hR₀).mpr hρlt)
      have habs : |Real.log (ρ / R₀)| = Real.log (R₀ / ρ) := by
        rw [abs_of_neg hlog_neg, Real.log_div (ne_of_gt hρpos) (ne_of_gt hR₀),
          Real.log_div (ne_of_gt hR₀) (ne_of_gt hρpos)]
        ring
      have hexp : (-2 * (1 / 2 : ℝ)) = -1 := by norm_num
      rw [habs, hexp, Real.rpow_neg_one]
    rw [intervalIntegral.integral_congr hrew]
    let F : ℝ → ℝ := fun ρ => -Real.log (Real.log (R₀ / ρ))
    have hF : ∀ ρ ∈ Set.uIcc r_min R, HasDerivAt F ((Real.log (R₀ / ρ))⁻¹ / ρ) ρ := by
      intro ρ hρ
      rw [Set.uIcc_of_le (le_of_lt hrmR)] at hρ
      have hρpos : 0 < ρ := lt_of_lt_of_le hrm hρ.1
      have hρlt : ρ < R₀ := lt_of_le_of_lt hρ.2 hRR₀
      have hLpos : 0 < Real.log (R₀ / ρ) := Real.log_pos ((one_lt_div hρpos).mpr hρlt)
      have hd_L : HasDerivAt (fun s : ℝ => Real.log (R₀ / s)) (-(1 / ρ)) ρ := by
        have hq_d : HasDerivAt (fun s : ℝ => R₀ / s) (-(R₀ / ρ ^ 2)) ρ := by
          refine ((hasDerivAt_const ρ R₀).fun_div (hasDerivAt_id' ρ) (ne_of_gt hρpos)).congr_deriv ?_
          ring
        refine (hasDerivAt_comp_log hq_d (div_pos hR₀ hρpos)).congr_deriv ?_
        field_simp [ne_of_gt hR₀, ne_of_gt hρpos]
      refine (hasDerivAt_comp_log hd_L hLpos).neg.congr_deriv ?_
      field_simp [ne_of_gt hLpos, ne_of_gt hρpos]
    have hcont : ContinuousOn (fun ρ : ℝ => (Real.log (R₀ / ρ))⁻¹ / ρ) (Set.Icc r_min R) := by
      intro ρ hρ
      have hρpos : 0 < ρ := lt_of_lt_of_le hrm hρ.1
      have hρlt : ρ < R₀ := lt_of_le_of_lt hρ.2 hRR₀
      have hLpos : 0 < Real.log (R₀ / ρ) := Real.log_pos ((one_lt_div hρpos).mpr hρlt)
      have hc1 : ContinuousAt (fun s : ℝ => Real.log (R₀ / s)) ρ :=
        (Real.continuousAt_log (ne_of_gt (div_pos hR₀ hρpos))).comp
          (continuousAt_const.div continuousAt_id (ne_of_gt hρpos))
      exact ((hc1.inv₀ (ne_of_gt hLpos)).div continuousAt_id (ne_of_gt hρpos)).continuousWithinAt
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hF
      (hcont.intervalIntegrable_of_Icc (le_of_lt hrmR))]
    dsimp only [F]
    rw [Real.log_div (ne_of_gt hLm) (ne_of_gt hLR)]
    ring
  -- Helper: L_min = ln(R₀ / r_min) → +∞ as r_min → 0⁺
  have hLmin_top : ∀ R₀ : ℝ, 0 < R₀ →
      Tendsto (fun r_min : ℝ => Real.log (R₀ / r_min)) (nhdsWithin 0 (Set.Ioi 0)) atTop :=
    fun R₀ hR₀ => Real.tendsto_log_atTop.comp (tendsto_const_div_nhdsGT_zero hR₀)
  -- Helper: divergence for q ∈ [0, 1/2]
  have hdiv_all : ∀ (q R R₀ : ℝ), 0 ≤ q → q ≤ 1 / 2 → 0 < R → R < R₀ →
      Tendsto (fun r_min => biharmonicLogShellIntegral q r_min R R₀)
        (nhdsWithin 0 (Set.Ioi 0)) atTop := by
    intro q R R₀ _ hqle hR hRR₀
    have hR₀ : 0 < R₀ := lt_trans hR hRR₀
    have hLR : 0 < Real.log (R₀ / R) := Real.log_pos ((one_lt_div hR).mpr hRR₀)
    by_cases hqhalf : q = 1 / 2
    · subst hqhalf
      have h1 : Tendsto (fun r_min : ℝ => Real.log (Real.log (R₀ / r_min) / Real.log (R₀ / R)))
          (nhdsWithin 0 (Set.Ioi 0)) atTop := by
        have hdiv : Tendsto (fun r_min : ℝ => Real.log (R₀ / r_min) / Real.log (R₀ / R))
            (nhdsWithin 0 (Set.Ioi 0)) atTop := by
          have h := Filter.Tendsto.const_mul_atTop (inv_pos.mpr hLR) (hLmin_top R₀ hR₀)
          refine h.congr fun x => by ring
        exact Real.tendsto_log_atTop.comp hdiv
      refine h1.congr' ?_
      filter_upwards [Ioo_mem_nhdsGT hR] with r_min hrm
      exact (hgen_half r_min R R₀ hrm.1 hrm.2 hRR₀).symm
    · have hqlt : q < 1 / 2 := lt_of_le_of_ne hqle hqhalf
      have h12 : 0 < 1 - 2 * q := by linarith only [hqlt]
      have hpow : Tendsto (fun r_min : ℝ => Real.log (R₀ / r_min) ^ (1 - 2 * q))
          (nhdsWithin 0 (Set.Ioi 0)) atTop :=
        (tendsto_rpow_atTop h12).comp (hLmin_top R₀ hR₀)
      have hsub : Tendsto (fun r_min : ℝ =>
          (Real.log (R₀ / r_min) ^ (1 - 2 * q) - Real.log (R₀ / R) ^ (1 - 2 * q)) / (1 - 2 * q))
          (nhdsWithin 0 (Set.Ioi 0)) atTop := by
        have h1 := hpow.atTop_add (tendsto_const_nhds (x := -(Real.log (R₀ / R) ^ (1 - 2 * q))))
        have h2 := Filter.Tendsto.const_mul_atTop (inv_pos.mpr h12) h1
        refine h2.congr fun x => by ring
      refine hsub.congr' ?_
      filter_upwards [Ioo_mem_nhdsGT hR] with r_min hrm
      exact (hgen_ne q r_min R R₀ hqhalf hrm.1 hrm.2 hRR₀).symm
  -- Helper: convergence and uniform bound for q > 1/2
  have hconv_gt : ∀ (q R R₀ : ℝ), 1 / 2 < q → 0 < R → R < R₀ →
      (∀ r_min : ℝ, 0 < r_min → r_min < R →
        biharmonicLogShellIntegral q r_min R R₀ =
          (Real.log (R₀ / R) ^ (1 - 2 * q) - Real.log (R₀ / r_min) ^ (1 - 2 * q)) / (2 * q - 1) ∧
        biharmonicLogShellIntegral q r_min R R₀ < Real.log (R₀ / R) ^ (1 - 2 * q) / (2 * q - 1)) ∧
      Tendsto (fun r_min => biharmonicLogShellIntegral q r_min R R₀)
        (nhdsWithin 0 (Set.Ioi 0)) (nhds (Real.log (R₀ / R) ^ (1 - 2 * q) / (2 * q - 1))) := by
    intro q R R₀ hq hR hRR₀
    have hR₀ : 0 < R₀ := lt_trans hR hRR₀
    have h21 : 0 < 2 * q - 1 := by linarith only [hq]
    have h12 : 1 - 2 * q < 0 := by linarith only [hq]
    have hqne : q ≠ 1 / 2 := ne_of_gt hq
    have heq_all : ∀ r_min : ℝ, 0 < r_min → r_min < R →
        biharmonicLogShellIntegral q r_min R R₀ =
          (Real.log (R₀ / R) ^ (1 - 2 * q) - Real.log (R₀ / r_min) ^ (1 - 2 * q)) / (2 * q - 1) := by
      intro r_min hrm hrmR
      rw [hgen_ne q r_min R R₀ hqne hrm hrmR hRR₀]
      have hne1 : 1 - 2 * q ≠ 0 := ne_of_lt h12
      have hne2 : 2 * q - 1 ≠ 0 := ne_of_gt h21
      field_simp [hne1, hne2]; ring
    refine ⟨?_, ?_⟩
    · intro r_min hrm hrmR
      refine ⟨heq_all r_min hrm hrmR, ?_⟩
      rw [heq_all r_min hrm hrmR]
      have hLm : 0 < Real.log (R₀ / r_min) :=
        Real.log_pos ((one_lt_div hrm).mpr (lt_trans hrmR hRR₀))
      have hpow_pos : 0 < Real.log (R₀ / r_min) ^ (1 - 2 * q) := Real.rpow_pos_of_pos hLm _
      exact div_lt_div_of_pos_right (by linarith only [hpow_pos]) h21
    · have hneg_lim : Tendsto (fun y : ℝ => y ^ (1 - 2 * q)) atTop (nhds 0) :=
        (tendsto_rpow_neg_atTop (by linarith only [h12] : 0 < -(1 - 2 * q))).congr
          (fun y => by rw [neg_neg])
      have h0 : Tendsto (fun r_min : ℝ => Real.log (R₀ / r_min) ^ (1 - 2 * q))
          (nhdsWithin 0 (Set.Ioi 0)) (nhds 0) :=
        hneg_lim.comp (hLmin_top R₀ hR₀)
      have hlim := ((tendsto_const_nhds (x := Real.log (R₀ / R) ^ (1 - 2 * q))).sub h0).div_const (2 * q - 1)
      rw [sub_zero] at hlim
      refine hlim.congr' ?_
      filter_upwards [Ioo_mem_nhdsGT hR] with r_min hrm
      exact (heq_all r_min hrm.1 hrm.2).symm
  refine ⟨?_, ⟨?_, ?_, ?_⟩⟩
  · -- Part (a): Complete 4-case evaluation
    intro R R₀ hR hRR₀
    have hR₀ : 0 < R₀ := lt_trans hR hRR₀
    have hLR : 0 < Real.log (R₀ / R) := Real.log_pos ((one_lt_div hR).mpr hRR₀)
    refine ⟨hLR, ⟨?_, hdiv_all 0 R R₀ le_rfl (by norm_num) hR hRR₀⟩, ?_,
      ⟨fun r_min hrm hrmR => hgen_half r_min R R₀ hrm hrmR hRR₀,
        hdiv_all (1 / 2) R R₀ (by norm_num) le_rfl hR hRR₀⟩, ?_⟩
    · intro r_min hrm hrmR
      have h0 := hgen_ne 0 r_min R R₀ (by norm_num) hrm hrmR hRR₀
      have hsimp : (Real.log (R₀ / r_min) ^ (1 - 2 * (0 : ℝ)) -
          Real.log (R₀ / R) ^ (1 - 2 * (0 : ℝ))) / (1 - 2 * (0 : ℝ)) =
          Real.log (R₀ / r_min) - Real.log (R₀ / R) := by
        have h1 : (1 - 2 * (0 : ℝ)) = 1 := by norm_num
        rw [h1, Real.rpow_one, Real.rpow_one, div_one]
      have hlog : Real.log (R₀ / r_min) - Real.log (R₀ / R) = Real.log (R / r_min) := by
        rw [Real.log_div (ne_of_gt hR₀) (ne_of_gt hrm),
          Real.log_div (ne_of_gt hR₀) (ne_of_gt hR),
          Real.log_div (ne_of_gt hR) (ne_of_gt hrm)]
        ring
      exact ⟨h0.trans (hsimp.trans hlog), h0.trans hsimp⟩
    · intro q hq0 hqhalf
      exact ⟨fun r_min hrm hrmR => hgen_ne q r_min R R₀ (ne_of_lt hqhalf) hrm hrmR hRR₀,
        hdiv_all q R R₀ (le_of_lt hq0) (le_of_lt hqhalf) hR hRR₀⟩
    · intro q hq
      exact hconv_gt q R R₀ hq hR hRR₀
  · -- Part (b1): Exact three-regime partition [0, 1/2] ⊔ (1/2, 3/2) ⊔ [3/2, ∞)
    intro q R R₀ hq0 hR hRR₀
    dsimp only
    by_cases h1 : q ≤ 1 / 2
    · exact Or.inl ⟨h1, hdiv_all q R R₀ hq0 h1 hR hRR₀⟩
    · push Not at h1
      by_cases h2 : q < 3 / 2
      · exact Or.inr (Or.inl ⟨h1, h2, fun r_min hrm hrmR =>
          ((hconv_gt q R R₀ h1 hR hRR₀).1 r_min hrm hrmR).2⟩)
      · push Not at h2
        exact Or.inr (Or.inr ⟨h2, fun r_min hrm hrmR =>
          ((hconv_gt q R R₀ h1 hR hRR₀).1 r_min hrm hrmR).2⟩)
  · -- Part (b2): Burgers–Lundgren q = 1 ∈ (1/2, 3/2) explicit shell integral
    intro R R₀ hR hRR₀
    dsimp only
    obtain ⟨h1_all, h1_lim⟩ := hconv_gt 1 R R₀ (by norm_num) hR hRR₀
    have hsimp_R : Real.log (R₀ / R) ^ (1 - 2 * (1 : ℝ)) / (2 * (1 : ℝ) - 1) =
        1 / Real.log (R₀ / R) := by
      have hexp : (1 - 2 * (1 : ℝ)) = -1 := by norm_num
      have hden : (2 * (1 : ℝ) - 1) = 1 := by norm_num
      rw [hexp, hden, div_one, Real.rpow_neg_one, one_div]
    rw [hsimp_R] at h1_lim
    refine ⟨by norm_num, by norm_num, ?_, h1_lim⟩
    intro r_min hrm hrmR
    obtain ⟨heq, hlt⟩ := h1_all r_min hrm hrmR
    rw [hsimp_R] at hlt
    have hexp : (1 - 2 * (1 : ℝ)) = -1 := by norm_num
    have hden : (2 * (1 : ℝ) - 1) = 1 := by norm_num
    rw [hexp, hden, div_one, Real.rpow_neg_one, Real.rpow_neg_one, ← one_div, ← one_div] at heq
    exact ⟨heq, hlt⟩
  · -- Part (b3): Burgers–Lundgren c_R = 1/2 critical solution has exact q = 1 log decay rate
    intro T ν R₀ A₀ hT hν hR₀ hA₀
    have hG0 : blGammaMax (1 / 2) T ν R₀ A₀ 0 = A₀ * R₀ ^ 2 * Real.exp (-1) := by
      unfold blGammaMax blDenom
      rw [blClock_zero (1 / 2) T hT, mul_zero, add_zero, div_self (pow_ne_zero 2 (ne_of_gt hR₀)), mul_one]
    have hpos : 0 < blGammaMax (1 / 2) T ν R₀ A₀ 0 * (R₀ ^ 2 / (4 * ν * T)) := by
      rw [hG0]; positivity
    refine ⟨?_, hpos⟩
    have hlog_top : Tendsto (fun τ : ℝ => Real.log (T / τ)) (nhdsWithin 0 (Set.Ioi 0)) atTop :=
      Real.tendsto_log_atTop.comp (tendsto_const_div_nhdsGT_zero hT)
    have hinv_zero : Tendsto (fun τ : ℝ => R₀ ^ 2 / Real.log (T / τ)) (nhdsWithin 0 (Set.Ioi 0)) (nhds 0) := by
      have h := (tendsto_inv_atTop_zero.comp hlog_top).const_mul (R₀ ^ 2)
      rw [mul_zero] at h
      refine h.congr fun τ => by dsimp only [Function.comp_def]; ring
    have hden_lim : Tendsto (fun τ : ℝ => R₀ ^ 2 / Real.log (T / τ) + 4 * ν * T)
        (nhdsWithin 0 (Set.Ioi 0)) (nhds (4 * ν * T)) := by
      simpa only [zero_add] using hinv_zero.add (tendsto_const_nhds (x := 4 * ν * T))
    have hlim := ((tendsto_const_nhds (x := blGammaMax (1 / 2) T ν R₀ A₀ 0 * R₀ ^ 2)).div
      hden_lim (by positivity))
    have htarget : blGammaMax (1 / 2) T ν R₀ A₀ 0 * R₀ ^ 2 / (4 * ν * T) =
        blGammaMax (1 / 2) T ν R₀ A₀ 0 * (R₀ ^ 2 / (4 * ν * T)) := by ring
    rw [htarget] at hlim
    refine hlim.congr' ?_
    filter_upwards [Ioo_mem_nhdsGT hT] with τ hτ
    have hL : 0 < Real.log (T / τ) := Real.log_pos ((one_lt_div hτ.1).mpr hτ.2)
    have hLne : Real.log (T / τ) ≠ 0 := ne_of_gt hL
    have hsub : T - (T - τ) = τ := by ring
    dsimp only [Pi.div_apply]
    rw [hG0]
    unfold blGammaMax blDenom blClock
    simp only [↓reduceIte, hsub]
    have hDne : R₀ ^ 2 + 4 * ν * (T * Real.log (T / τ)) ≠ 0 := by positivity
    have hDne2 : R₀ ^ 2 / Real.log (T / τ) + 4 * ν * T ≠ 0 := by positivity
    field_simp [hLne, hDne, hDne2]

end

end F02NavierStokes.NearAxisRadialPecletAndTwoScaleVise
