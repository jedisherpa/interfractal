import F02NavierStokes.UniversalRadialWeightSwirlAndOutflowObstructions

/-!
# Module 33: 3D Cylindrical Reconnection Wavepacket Focusing, Topological Flip Spiral, Helical Bessel–Hardy Floor, Azimuthal Triads & S-Symmetry, and Stretched-Tube Viscous-Memory Quenching Barriers

Machine-checked Lean 4.35.0 formalization of **Theorems 81–85**, establishing the five
exact analytical mechanisms, sharp constants, PDE identities, and explicit adversarial
escape-hatch counterexamples governing the 3D cylindrical reconnection cycle:

1. **Theorem 81 (`azimuthal_wavepacket_focusing_and_quartic_dissipation_tax`):**
   - Sharp discrete multi-`m` azimuthal focusing ceilings (`foc² ≤ 2 M` mean-zero,
     `foc² ≤ 2 M + 1` with `m = 0`), exact Parseval identities, coherent Dirichlet attainment
     with exact dissipation rate `m₀² (M+1)(2M+1)/6`, and pure-sine `M = 2` deficit `25/8 < 4`.
   - Sharp continuous `H¹(S¹)` ceilings on `C¹([0, L])` with `f(0) = f(L)`, `∫₀ᴸ f = 0`:
     periodic Bernoulli Sobolev bound `L² / 12` (attained by `bernoulliB2`), periodic
     Helmholtz Green's-function bound `coth(αL/2)/(2α) - 1/(α²L)` (attained by `periodicGreen`),
     Carlson–Agmon ceiling `L = 2π/m₀` with strict `coth(πκ/m₀) - m₀/(πκ) < 1` sharpening and
     asymptotic attainment along `G_α`, plus `2×` odd-function sharpening (`π/m₀`).
   - Cylindrical 3D vector quartic azimuthal dissipation tax `(ν/r²) max(0, (m₀/(2π)) foc² - 1)² E`
     and unconditional `m₀ ≥ 2` finite-mode quartic tax `(ν/r²) ((m₀-1)²/(4π²)) foc⁴ E`.
   - Adversarial localized 3D scale-collapse witness (`ℓ_n = 16⁻ⁿ, U_n = 32ⁿ`, `β = 5/4`):
     diverging velocity and focusing yet finite blowup time, kinetic energy, and dissipation.
2. **Theorem 82 (`topological_reconnection_flip_and_restricted_euler_spiral`):**
   - Exact Module 27 `(invQ, invR, vieillefosseD)` eigen-basis bridge, simplicial `(α, β)` cone,
     exact `2×` stretching-ceiling jump (`1/√6 → √(2/3)`), eigen-aligned cancellation
     `-R = λ_j (λ_j² + Q)` and Vieillefosse factorization `D = (Q + 3 λ_j²)² (Q + (3/4) λ_j²)`,
     and unconditional `c₁² = 1` sign-lock (`R < 0, D > 0` for all `Q > -(3/4) λ₁²`).
   - Sharp 1-parameter (`3 c₁² - 2`, attained simultaneously at biaxial `(1, 1, -2)`) and
     2-parameter positive-cone (`min(3 c₁² - 1, 1 - 3 c₃²)`) imperfect-alignment thresholds
     and exact 1st-quadrant de-alignment corollary (`c₁² ≤ 8/9`).
   - Exact `HasDerivAt` Restricted-Euler 2nd-quadrant spiral with constant `D = D₀`,
     singularity-free `Φ(t) = √(a - Q(t))` ODE `Φ' = -√(a² + aQ + Q²)/√3 ∈ [-a, -a/√3]`,
     and sharp crossing-time bracket `[√(a - Q₀)/a, √3 √(a - Q₀)/a]`.
   - Bounded nonlocal-forcing robustness and explicit symmetric traceless `Π°` stall witness
     (`S = diag(2, -1, -1)`, `ω = (4, 0, 0)`, `Π° = diag(-2/21, 1/21, 1/21)`, `Ṙ_full = 0`).
3. **Theorem 83 (`cylindrical_helical_diagonalization_bessel_floor_and_subharmonic_advantage`):**
   - Exact helical diagonalization `Q_m(u) = ½(m+1)²|u₊|² + ½(m-1)²|u₋|² + m²|u_z|²`,
     exact vector-Laplacian decoupling into scalar Bessel orders `m ± 1`, and `m = 1` shift-mode
     vs. `|m| ≥ 2` centrifugal floor `(|m| - 1)²` dichotomy.
   - Exact `[ε, R]` Bessel–Hardy identity, singularity-free `[0, R]` upgrade to `m²/R²`
     (including `m = ±1`), and unbounded `(0, ∞)` Kneser log-bump sharpness `π² / (ln(b/a))² → 0`.
   - Exact subharmonic survival advantage `(2k - 1)²/(k - 1)² > 4` and `(4k - 1)²/(k - 1)² > 16`,
     coupled axisymmetric/3D energy-drain threshold, cumulative 3D dissipation cap, and
     explicit `r → ∞` radial-escape caveat.
4. **Theorem 84 (`cylindrical_azimuthal_triads_s_symmetry_and_viscous_cutoff`):**
   - Exact pointwise metric skew-symmetry, triad divergence identity for `m₁ + m₂ + m₃ = 0`,
     detailed triad energy conservation `𝒯₁ + 𝒯₂ + 𝒯₃ = 0`, and axial angular-momentum balance.
   - Difference-mode quadratic beating, `HasDerivAt` forced Duhamel pumping law, exact `SO(3)`
     `S`-symmetry `(r, θ, z) ↦ (r, -θ, -z)` invariance of all four cylindrical NS operators,
     Fourier-space parity rules, and discrete phase-lock `e^{imφ} ∈ {±1}`.
   - Unconditional linearized-NS Rayleigh cutoff and exact viscous shear-sheet dispersion
     cutoff `x_cut`, unique global maximizer `x_max`, and sharp two-sided scaling bracket
     `(4/9) M_u < y_* M_u ≤ x_max < M_u` (attained at `ε² Re_s = 2`).
5. **Theorem 85 (`stretched_tube_viscous_memory_quenching_and_multigen_dichotomy`):**
   - Exact `HasDerivAt` 3D Navier–Stokes PDE certification for Burgers–Lundgren vortex-tube
     vorticity `ω_s` and circulation `Γ`, exact closed-form variance `v(t)`, necessity of strain
     reversal, universal stretch-then-compress viscous-memory quenching via strict convexity of
     `exp`, explicit Act I → Act II witness `E(t) = (1 + β t) exp(-κ t)`, and time-reversed
     compress-then-stretch counterexample.
   - Exact coupled 2D-sheet / 3D-tube dissipation-surge quenching identity, post-turnover
     exponential floor `(1 - η) + η exp(-(λ₃ - λ₂) t)`, and combined core vorticity quench.
   - Multi-generation circulation-retention dichotomy: divergent loss `∑ η_j = ∞` forces
     finite-generation viscous arrest, while both summable circulation loss (`η_n = ε/(n+2)²`)
     and supercritical 3D circulation re-bundling (`δ_n = 16⁻ⁿ δ₀, Γ_n = 2ⁿ Γ₀`) yield explicit
     Leray-compatible finite-time blowup witnesses.

Zero `sorry`, zero custom axioms, `-DautoImplicit=false`.
-/

namespace F02NavierStokes.ThreeDReconnectionFocusingAndQuenchingBarriers

open scoped BigOperators
open MeasureTheory
open Filter
open Matrix
open F02NavierStokes.LinearAlgebra3D
open F02NavierStokes.PressureHessianVieillefosseAndSelfDecompression

noncomputable section

-- ============================================================================
-- Section 0: Core Definitions & Shared Calculus / Integration Helpers
-- ============================================================================

/-- Real `m₀`-sector trigonometric polynomial of order `M` (mean-zero, modes `k * m₀`,
`1 ≤ k ≤ M`). -/
def trigPoly (m₀ M : ℕ) (a b : ℕ → ℝ) (θ : ℝ) : ℝ :=
  ∑ k ∈ Finset.Icc 1 M,
    (a k * Real.cos ((k * m₀ : ℝ) * θ) + b k * Real.sin ((k * m₀ : ℝ) * θ))

/-- Exact derivative of `trigPoly m₀ M a b` with respect to `θ`. -/
def trigPolyDeriv (m₀ M : ℕ) (a b : ℕ → ℝ) (θ : ℝ) : ℝ :=
  ∑ k ∈ Finset.Icc 1 M,
    (-((k * m₀ : ℝ)) * a k * Real.sin ((k * m₀ : ℝ) * θ) +
      (k * m₀ : ℝ) * b k * Real.cos ((k * m₀ : ℝ) * θ))

/-- Exact `L²`-average norm squared of `trigPoly m₀ M a b`: `½ ∑_{k=1}^M (a_k² + b_k²)`. -/
def trigL2AvgSq (M : ℕ) (a b : ℕ → ℝ) : ℝ :=
  (1 / 2 : ℝ) * ∑ k ∈ Finset.Icc 1 M, (a k ^ 2 + b k ^ 2)

/-- Periodic Bernoulli `B₂` extremizer on `[0, L]`: `s/2 - s²/(2L) - L/12`. -/
def bernoulliB2 (L s : ℝ) : ℝ :=
  s / 2 - s ^ 2 / (2 * L) - L / 12

/-- Periodic Helmholtz Green's function extremizer `G_α(s)` on `[0, L]`. -/
def periodicGreen (α L s : ℝ) : ℝ :=
  Real.cosh (α * (s - L / 2)) / (2 * α * Real.sinh (α * L / 2)) - 1 / (α ^ 2 * L)

/-- Cylindrical angular-centrifugal dissipation integrand
`|u'_r - u_θ|² + |u'_θ + u_r|² + |u'_z|²`. -/
def cylAngDissIntegrand (ur ut _uz dur dut duz : ℝ → ℝ) (θ : ℝ) : ℝ :=
  (dur θ - ut θ) ^ 2 + (dut θ + ur θ) ^ 2 + (duz θ) ^ 2

/-- Eigen-basis Frobenius norm squared `λ₁² + λ₂² + λ₃²`. -/
def strainNormSq (l1 l2 l3 : ℝ) : ℝ := l1 ^ 2 + l2 ^ 2 + l3 ^ 2

/-- Eigen-basis second invariant `Q = ¼ |ω|² - ½ ‖S‖_F²`. -/
def eigenQ (l1 l2 l3 w2 : ℝ) : ℝ :=
  (1 / 4 : ℝ) * w2 - (1 / 2 : ℝ) * strainNormSq l1 l2 l3

/-- Eigen-basis vortex-stretching rate `σ = λ₁ c₁² + λ₂ c₂² + λ₃ c₃²`. -/
def eigenSigma (l1 l2 l3 c1s c2s c3s : ℝ) : ℝ :=
  l1 * c1s + l2 * c2s + l3 * c3s

/-- Eigen-basis third invariant `R = -λ₁ λ₂ λ₃ - ¼ |ω|² σ`. -/
def eigenR (l1 l2 l3 c1s c2s c3s w2 : ℝ) : ℝ :=
  -(l1 * l2 * l3) - (1 / 4 : ℝ) * w2 * eigenSigma l1 l2 l3 c1s c2s c3s

/-- Eigen-basis Vieillefosse discriminant `D = (27/4) R² + Q³`. -/
def eigenD (Q R : ℝ) : ℝ := (27 / 4 : ℝ) * R ^ 2 + Q ^ 3

/-- Cylindrical mode-`m` angular-centrifugal quadratic form on `ℂ³`:
`|i m u_r - u_θ|² + |i m u_θ + u_r|² + m² |u_z|²`. -/
def cylModeAngForm (m : ℤ) (ur ut uz : ℂ) : ℝ :=
  Complex.normSq (Complex.I * (m : ℂ) * ur - ut) +
  Complex.normSq (Complex.I * (m : ℂ) * ut + ur) +
  ((m : ℝ) ^ 2) * Complex.normSq uz

/-- Helical components `u₊ = u_r + i u_θ` and `u₋ = u_r - i u_θ`. -/
def helicalPlus (ur ut : ℂ) : ℂ := ur + Complex.I * ut
def helicalMinus (ur ut : ℂ) : ℂ := ur - Complex.I * ut

/-- Cylindrical mode-`m` advection operator `N_m(u, v)` evaluated pointwise from jets. -/
def cylAdvMode (r : ℝ) (mv : ℤ) (u v dvdr dvdz : Fin 3 → ℂ) : Fin 3 → ℂ :=
  ![u 0 * dvdr 0 + (Complex.I * (mv : ℂ) / (r : ℂ)) * u 1 * v 0 + u 2 * dvdz 0 -
      (u 1 * v 1) / (r : ℂ),
    u 0 * dvdr 1 + (Complex.I * (mv : ℂ) / (r : ℂ)) * u 1 * v 1 + u 2 * dvdz 1 +
      (u 1 * v 0) / (r : ℂ),
    u 0 * dvdr 2 + (Complex.I * (mv : ℂ) / (r : ℂ)) * u 1 * v 2 + u 2 * dvdz 2]

/-- Metric-connection part `N_metric(u, v) = (-u_θ v_θ / r, u_θ v_r / r, 0)`. -/
def cylAdvMetric (r : ℝ) (u v : Fin 3 → ℂ) : Fin 3 → ℂ :=
  ![-(u 1 * v 1) / (r : ℂ), (u 1 * v 0) / (r : ℂ), 0]

/-- Cylindrical mode-`m` divergence `(1/r) ∂_r(r u_r) + (i m / r) u_θ + ∂_z u_z`. -/
def cylDivMode (r : ℝ) (m : ℤ) (u dudr dudz : Fin 3 → ℂ) : ℂ :=
  u 0 / (r : ℂ) + dudr 0 + (Complex.I * (m : ℂ) / (r : ℂ)) * u 1 + dudz 2

/-- Viscous shear-sheet dispersion relation `σ(x) = γ₀ ε x / (1 + ε x) - ν_ang x²`. -/
def viscDispersion (γ₀ ε ν_ang x : ℝ) : ℝ :=
  γ₀ * ε * x / (1 + ε * x) - ν_ang * x ^ 2

/-- Burgers–Lundgren Gaussian vortex-tube vorticity `ω_s(ρ, t) = (Γ₀ / (π v(t))) exp(-ρ² / v(t))`. -/
def blTubeOmega (Γ₀ : ℝ) (v : ℝ → ℝ) (ρ t : ℝ) : ℝ :=
  (Γ₀ / (Real.pi * v t)) * Real.exp (-(ρ ^ 2) / v t)

/-- Burgers–Lundgren circulation `Γ(ρ, t) = (Γ₀ / (2π)) (1 - exp(-ρ² / v(t)))`. -/
def blTubeGamma (Γ₀ : ℝ) (v : ℝ → ℝ) (ρ t : ℝ) : ℝ :=
  (Γ₀ / (2 * Real.pi)) * (1 - Real.exp (-(ρ ^ 2) / v t))

/-- Explicit elementary stretch-then-compress exponential factor `E(t) = (1 + β t) exp(-κ t)`. -/
def turnoverStretchE (β κ t : ℝ) : ℝ :=
  (1 + β * t) * Real.exp (-κ * t)

/-- Exact closed-form integral `∫₀ᵗ (1 + β τ) exp(-κ τ) dτ`. -/
def turnoverStretchInt (β κ t : ℝ) : ℝ :=
  (1 / κ) * (1 - Real.exp (-κ * t)) + (β / κ ^ 2) * (1 - (1 + κ * t) * Real.exp (-κ * t))

-- Elementary calculus helpers

private lemma hasDerivAt_comp_exp_m33 {f : ℝ → ℝ} {f' x : ℝ}
    (hf : HasDerivAt f f' x) :
    HasDerivAt (fun s => Real.exp (f s)) (Real.exp (f x) * f') x := by
  simpa only [Function.comp_def] using (Real.hasDerivAt_exp (f x)).comp x hf

private lemma hasDerivAt_comp_log_m33 {f : ℝ → ℝ} {f' x : ℝ}
    (hf : HasDerivAt f f' x) (hpos : 0 < f x) :
    HasDerivAt (fun s => Real.log (f s)) (f' / f x) x := by
  have h := (F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_log_pos hpos).comp x hf
  refine h.congr_deriv ?_
  rw [div_eq_inv_mul]

private lemma hasDerivAt_sqrt_pos_m33 {x : ℝ} (hx : 0 < x) :
    HasDerivAt Real.sqrt (1 / (2 * Real.sqrt x)) x := by
  have h1 := F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_rpow_const_pos
    (p := (1 / 2 : ℝ)) hx
  have hEq : (fun s : ℝ => s ^ (1 / 2 : ℝ)) =ᶠ[nhds x] Real.sqrt := by
    filter_upwards [lt_mem_nhds hx] with s hs
    exact (Real.sqrt_eq_rpow s).symm
  refine (h1.congr_of_eventuallyEq hEq.symm).congr_deriv ?_
  have hexp : (1 / 2 : ℝ) - 1 = -(1 / 2 : ℝ) := by norm_num
  rw [hexp, Real.rpow_neg (le_of_lt hx), ← Real.sqrt_eq_rpow]
  have hsqne : Real.sqrt x ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hx)
  field_simp [hsqne]

private lemma hasDerivAt_comp_sqrt_m33 {f : ℝ → ℝ} {f' x : ℝ}
    (hf : HasDerivAt f f' x) (hpos : 0 < f x) :
    HasDerivAt (fun s => Real.sqrt (f s)) (f' / (2 * Real.sqrt (f x))) x := by
  have h := (hasDerivAt_sqrt_pos_m33 hpos).comp x hf
  refine h.congr_deriv ?_
  ring

private lemma quadratic_discriminant_nonpos {A B C : ℝ}
    (hA : 0 ≤ A) (hquad : ∀ t : ℝ, 0 ≤ t ^ 2 * A - 2 * t * B + C) :
    B ^ 2 ≤ A * C := by
  rcases eq_or_lt_of_le hA with rfl | hApos
  · have hB : B = 0 := by
      by_contra hBne
      have h1 := hquad ((C + 1) / (2 * B))
      have h2 : ((C + 1) / (2 * B)) ^ 2 * 0 - 2 * ((C + 1) / (2 * B)) * B + C = -1 := by
        field_simp [hBne]; ring
      linarith only [h1, h2]
    subst hB; norm_num
  · have h1 := hquad (B / A)
    have hAne : A ≠ 0 := ne_of_gt hApos
    have h2 : (B / A) ^ 2 * A - 2 * (B / A) * B + C = (A * C - B ^ 2) / A := by
      field_simp [hAne]; ring
    rw [h2] at h1
    have h3 : 0 ≤ A * C - B ^ 2 := by
      have := mul_nonneg h1 (le_of_lt hApos)
      rwa [div_mul_cancel₀ _ hAne] at this
    linarith only [h3]

private lemma intervalIntegral_cauchy_schwarz {a b : ℝ} {u v : ℝ → ℝ} (hab : a ≤ b)
    (hu : ContinuousOn u (Set.Icc a b)) (hv : ContinuousOn v (Set.Icc a b)) :
    (∫ x in a..b, u x * v x) ^ 2 ≤
      (∫ x in a..b, (u x) ^ 2) * (∫ x in a..b, (v x) ^ 2) := by
  have hiu2 : IntervalIntegrable (fun x => (u x) ^ 2) volume a b :=
    (hu.pow 2).intervalIntegrable_of_Icc hab
  have hiv2 : IntervalIntegrable (fun x => (v x) ^ 2) volume a b :=
    (hv.pow 2).intervalIntegrable_of_Icc hab
  have hiuv : IntervalIntegrable (fun x => u x * v x) volume a b :=
    (hu.mul hv).intervalIntegrable_of_Icc hab
  have hA : 0 ≤ ∫ x in a..b, (u x) ^ 2 :=
    intervalIntegral.integral_nonneg hab fun x _ => sq_nonneg (u x)
  refine quadratic_discriminant_nonpos hA fun t => ?_
  have hnn : 0 ≤ ∫ x in a..b, (t * u x - v x) ^ 2 :=
    intervalIntegral.integral_nonneg hab fun x _ => sq_nonneg _
  have hexp : (fun x => (t * u x - v x) ^ 2) =
      fun x => (t ^ 2 * (u x) ^ 2 - 2 * t * (u x * v x)) + (v x) ^ 2 := by
    funext x; ring
  rw [hexp,
    intervalIntegral.integral_add ((hiu2.const_mul (t ^ 2)).sub (hiuv.const_mul (2 * t))) hiv2,
    intervalIntegral.integral_sub (hiu2.const_mul (t ^ 2)) (hiuv.const_mul (2 * t)),
    intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul] at hnn
  linarith only [hnn]

private lemma intervalIntegral_weighted_H1_cauchy_schwarz {a b α : ℝ}
    {u u' v v' : ℝ → ℝ} (hab : a ≤ b)
    (hu : ContinuousOn u (Set.Icc a b)) (hu' : ContinuousOn u' (Set.Icc a b))
    (hv : ContinuousOn v (Set.Icc a b)) (hv' : ContinuousOn v' (Set.Icc a b)) :
    (∫ x in a..b, (u' x * v' x + α ^ 2 * (u x * v x))) ^ 2 ≤
      (∫ x in a..b, ((u' x) ^ 2 + α ^ 2 * (u x) ^ 2)) *
        (∫ x in a..b, ((v' x) ^ 2 + α ^ 2 * (v x) ^ 2)) := by
  have hiA : IntervalIntegrable (fun x => (u' x) ^ 2 + α ^ 2 * (u x) ^ 2) volume a b :=
    ((hu'.pow 2).add (continuousOn_const.mul (hu.pow 2))).intervalIntegrable_of_Icc hab
  have hiC : IntervalIntegrable (fun x => (v' x) ^ 2 + α ^ 2 * (v x) ^ 2) volume a b :=
    ((hv'.pow 2).add (continuousOn_const.mul (hv.pow 2))).intervalIntegrable_of_Icc hab
  have hiB : IntervalIntegrable (fun x => u' x * v' x + α ^ 2 * (u x * v x)) volume a b :=
    ((hu'.mul hv').add (continuousOn_const.mul (hu.mul hv))).intervalIntegrable_of_Icc hab
  have hA : 0 ≤ ∫ x in a..b, ((u' x) ^ 2 + α ^ 2 * (u x) ^ 2) :=
    intervalIntegral.integral_nonneg hab fun x _ => by positivity
  refine quadratic_discriminant_nonpos hA fun t => ?_
  have hnn : 0 ≤ ∫ x in a..b, ((t * u' x - v' x) ^ 2 + α ^ 2 * (t * u x - v x) ^ 2) :=
    intervalIntegral.integral_nonneg hab fun x _ => by positivity
  have hexp : (fun x => (t * u' x - v' x) ^ 2 + α ^ 2 * (t * u x - v x) ^ 2) =
      fun x =>
        (t ^ 2 * ((u' x) ^ 2 + α ^ 2 * (u x) ^ 2) -
          2 * t * (u' x * v' x + α ^ 2 * (u x * v x))) +
          ((v' x) ^ 2 + α ^ 2 * (v x) ^ 2) := by
    funext x; ring
  rw [hexp,
    intervalIntegral.integral_add ((hiA.const_mul (t ^ 2)).sub (hiB.const_mul (2 * t))) hiC,
    intervalIntegral.integral_sub (hiA.const_mul (t ^ 2)) (hiB.const_mul (2 * t)),
    intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul] at hnn
  linarith only [hnn]

private lemma intervalIntegral_pos_of_nonneg_of_pos {a b c : ℝ} {g : ℝ → ℝ}
    (hab : a < b) (hc : c ∈ Set.Icc a b) (hg_cont : ContinuousOn g (Set.Icc a b))
    (hg_nn : ∀ x ∈ Set.Icc a b, 0 ≤ g x) (hg_pos : 0 < g c) :
    0 < ∫ x in a..b, g x := by
  have hball := Metric.continuousOn_iff.mp hg_cont c hc (g c / 2) (by linarith only [hg_pos])
  rcases hball with ⟨δ, hδpos, hδ⟩
  set l : ℝ := max a (c - δ / 2)
  set r : ℝ := min b (c + δ / 2)
  have hal : a ≤ l := le_max_left _ _
  have hrb : r ≤ b := min_le_left _ _
  have hlr : l < r := by
    dsimp only [l, r]
    refine max_lt (lt_min hab (by linarith [hc.1, hδpos]))
      (lt_min (by linarith [hc.2, hδpos]) (by linarith only [hδpos]))
  have hg_sub : ∀ x ∈ Set.Icc l r, g c / 2 ≤ g x := by
    intro x hx
    have hxab : x ∈ Set.Icc a b := ⟨le_trans hal hx.1, le_trans hx.2 hrb⟩
    have hdist : dist x c < δ := by
      rw [Real.dist_eq, abs_lt]
      have h1 : c - δ / 2 ≤ x := le_trans (le_max_right _ _) hx.1
      have h2 : x ≤ c + δ / 2 := le_trans hx.2 (min_le_right _ _)
      constructor <;> linarith only [h1, h2, hδpos]
    have hdiff := hδ x hxab hdist
    rw [Real.dist_eq, abs_lt] at hdiff
    linarith only [hdiff.1]
  have hi1 : IntervalIntegrable g volume a l :=
    (hg_cont.mono fun x hx => ⟨hx.1, le_trans hx.2 (le_trans (le_of_lt hlr) hrb)⟩).intervalIntegrable_of_Icc hal
  have hi2 : IntervalIntegrable g volume l r :=
    (hg_cont.mono fun x hx => ⟨le_trans hal hx.1, le_trans hx.2 hrb⟩).intervalIntegrable_of_Icc (le_of_lt hlr)
  have hi3 : IntervalIntegrable g volume r b :=
    (hg_cont.mono fun x hx => ⟨le_trans hal (le_trans (le_of_lt hlr) hx.1), hx.2⟩).intervalIntegrable_of_Icc hrb
  have hsplit : (∫ x in a..b, g x) =
      ((∫ x in a..l, g x) + (∫ x in l..r, g x)) + (∫ x in r..b, g x) := by
    rw [intervalIntegral.integral_add_adjacent_intervals hi1 hi2,
      intervalIntegral.integral_add_adjacent_intervals (hi1.trans hi2) hi3]
  have h1nn : 0 ≤ ∫ x in a..l, g x :=
    intervalIntegral.integral_nonneg hal fun x hx =>
      hg_nn x ⟨hx.1, le_trans hx.2 (le_trans (le_of_lt hlr) hrb)⟩
  have h3nn : 0 ≤ ∫ x in r..b, g x :=
    intervalIntegral.integral_nonneg hrb fun x hx =>
      hg_nn x ⟨le_trans hal (le_trans (le_of_lt hlr) hx.1), hx.2⟩
  have h2lb : (r - l) * (g c / 2) ≤ ∫ x in l..r, g x := by
    have hconst : (∫ _ in l..r, (g c / 2 : ℝ)) = (r - l) * (g c / 2) := by
      rw [intervalIntegral.integral_const, smul_eq_mul]
    rw [← hconst]
    exact intervalIntegral.integral_mono_on (le_of_lt hlr) intervalIntegrable_const hi2 hg_sub
  have h2pos : 0 < (r - l) * (g c / 2) := mul_pos (by linarith only [hlr]) (by linarith only [hg_pos])
  linarith only [hsplit, h1nn, h2lb, h2pos, h3nn]

private lemma sinh_pos_m33 {x : ℝ} (hx : 0 < x) : 0 < Real.sinh x := by
  rw [Real.sinh_eq]
  have hlt : Real.exp (-x) < Real.exp x := Real.exp_lt_exp.mpr (by linarith only [hx])
  linarith only [hlt]

private lemma sinh_nonneg_m33 {x : ℝ} (hx : 0 ≤ x) : 0 ≤ Real.sinh x := by
  rw [Real.sinh_eq]
  have hle : Real.exp (-x) ≤ Real.exp x := Real.exp_le_exp.mpr (by linarith only [hx])
  linarith only [hle]

private lemma hasDerivAt_sinh_m33 (x : ℝ) : HasDerivAt Real.sinh (Real.cosh x) x := by
  have heq : Real.sinh = fun t => (Real.exp t - Real.exp (-t)) / 2 := by
    funext t; exact Real.sinh_eq t
  rw [heq]
  have h1 : HasDerivAt (fun t => Real.exp (-t)) (Real.exp (-x) * (-1)) x :=
    hasDerivAt_comp_exp_m33 (hasDerivAt_id' x).neg
  have h := ((Real.hasDerivAt_exp x).sub h1).div_const 2
  refine h.congr_deriv ?_
  rw [Real.cosh_eq]; ring

private lemma hasDerivAt_cosh_m33 (x : ℝ) : HasDerivAt Real.cosh (Real.sinh x) x := by
  have heq : Real.cosh = fun t => (Real.exp t + Real.exp (-t)) / 2 := by
    funext t; exact Real.cosh_eq t
  rw [heq]
  have h1 : HasDerivAt (fun t => Real.exp (-t)) (Real.exp (-x) * (-1)) x :=
    hasDerivAt_comp_exp_m33 (hasDerivAt_id' x).neg
  have h := ((Real.hasDerivAt_exp x).add h1).div_const 2
  refine h.congr_deriv ?_
  rw [Real.sinh_eq]; ring

private lemma coth_sub_inv_bounds {x : ℝ} (hx : 0 < x) :
    0 < Real.cosh x / Real.sinh x - 1 / x ∧
      Real.cosh x / Real.sinh x - 1 / x < 1 := by
  have hsh : 0 < Real.sinh x := sinh_pos_m33 hx
  have hsh_ne : Real.sinh x ≠ 0 := ne_of_gt hsh
  have hx_ne : x ≠ 0 := ne_of_gt hx
  constructor
  · -- x cosh x - sinh x > 0 via FTC: d/dt (t cosh t - sinh t) = t sinh t > 0
    have hftc : (∫ t in (0 : ℝ)..x, t * Real.sinh t) = x * Real.cosh x - Real.sinh x := by
      have h := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := (0 : ℝ)) (b := x)
        (f := fun t => t * Real.cosh t - Real.sinh t) (f' := fun t => t * Real.sinh t)
        (fun t _ => by
          have hd := ((hasDerivAt_id' t).mul (hasDerivAt_cosh_m33 t)).sub (hasDerivAt_sinh_m33 t)
          refine hd.congr_deriv ?_
          ring)
        ((continuous_id.mul Real.continuous_sinh).intervalIntegrable 0 x)
      simpa [Real.sinh_zero] using h
    have hpos_int : 0 < ∫ t in (0 : ℝ)..x, t * Real.sinh t :=
      intervalIntegral_pos_of_nonneg_of_pos hx ⟨le_of_lt hx, le_refl x⟩
        (continuous_id.mul Real.continuous_sinh).continuousOn
        (fun t ht => mul_nonneg ht.1 (sinh_nonneg_m33 ht.1))
        (mul_pos hx hsh)
    have hnum : 0 < x * Real.cosh x - Real.sinh x := by linarith only [hftc, hpos_int]
    have hrew : Real.cosh x / Real.sinh x - 1 / x =
        (x * Real.cosh x - Real.sinh x) / (Real.sinh x * x) := by
      field_simp [hsh_ne, hx_ne]
    rw [hrew]
    exact div_pos hnum (mul_pos hsh hx)
  · -- cosh x / sinh x - 1 = 2 / (exp(2x) - 1) < 1/x since 1 + 2x < exp(2x)
    have hexp : 2 * x + 1 < Real.exp (2 * x) :=
      Real.add_one_lt_exp (ne_of_gt (by linarith only [hx]))
    have hepos : 0 < Real.exp x := Real.exp_pos x
    have hdiff : 0 < Real.exp (2 * x) - 1 := by linarith only [hexp, hx]
    have hsh_eq : Real.sinh x = (Real.exp x - Real.exp (-x)) / 2 := Real.sinh_eq x
    have hch_eq : Real.cosh x = (Real.exp x + Real.exp (-x)) / 2 := Real.cosh_eq x
    have hsub1 : Real.cosh x / Real.sinh x - 1 = 2 / (Real.exp (2 * x) - 1) := by
      have hsq : Real.exp (2 * x) = Real.exp x ^ 2 := by
        rw [sq, ← Real.exp_add]; congr 1; ring
      have hneg : Real.exp (-x) = (Real.exp x)⁻¹ := Real.exp_neg x
      rw [hch_eq, hsh_eq, hneg, hsq]
      have hne1 : Real.exp x ≠ 0 := ne_of_gt hepos
      have hne2 : Real.exp x ^ 2 - 1 ≠ 0 := by rw [← hsq]; exact ne_of_gt hdiff
      have hne3 : Real.exp x - (Real.exp x)⁻¹ ≠ 0 := by
        intro h0
        have : Real.exp x * (Real.exp x - (Real.exp x)⁻¹) = 0 := by rw [h0, mul_zero]
        rw [mul_sub, ← sq, mul_inv_cancel₀ hne1] at this
        exact hne2 this
      field_simp [hne1, hne2, hne3]
      ring
    have hlt : 2 / (Real.exp (2 * x) - 1) < 1 / x := by
      rw [div_lt_div_iff₀ hdiff hx]
      linarith only [hexp]
    linarith only [hsub1, hlt]

private lemma coth_sub_inv_tendsto_one :
    Tendsto (fun x : ℝ => Real.cosh x / Real.sinh x - 1 / x) atTop (nhds 1) := by
  have h1 : Tendsto (fun x : ℝ => (1 : ℝ) + 2 / (Real.exp (2 * x) - 1) - 1 / x) atTop (nhds 1) := by
    have hexp2 : Tendsto (fun x : ℝ => Real.exp (2 * x) - 1) atTop atTop :=
      (Real.tendsto_exp_atTop.comp (tendsto_id.const_mul_atTop (by norm_num : (0 : ℝ) < 2))).atTop_add
        tendsto_const_nhds
    have hterm1 : Tendsto (fun x : ℝ => 2 / (Real.exp (2 * x) - 1)) atTop (nhds 0) :=
      tendsto_const_nhds.div_atTop hexp2
    have hterm2 : Tendsto (fun x : ℝ => 1 / x) atTop (nhds 0) :=
      tendsto_const_nhds.div_atTop tendsto_id
    simpa only [add_zero, sub_zero] using (tendsto_const_nhds.add hterm1).sub hterm2
  refine h1.congr' ?_
  filter_upwards [eventually_gt_atTop (0 : ℝ)] with x hx
  have hepos : 0 < Real.exp x := Real.exp_pos x
  have hexp : 2 * x + 1 < Real.exp (2 * x) :=
    Real.add_one_lt_exp (ne_of_gt (by linarith only [hx]))
  have hdiff : 0 < Real.exp (2 * x) - 1 := by linarith only [hexp, hx]
  have hsq : Real.exp (2 * x) = Real.exp x ^ 2 := by
    rw [sq, ← Real.exp_add]; congr 1; ring
  have hne1 : Real.exp x ≠ 0 := ne_of_gt hepos
  have hne2 : Real.exp x ^ 2 - 1 ≠ 0 := by rw [← hsq]; exact ne_of_gt hdiff
  have hsh_eq : Real.sinh x = (Real.exp x - (Real.exp x)⁻¹) / 2 := by
    rw [Real.sinh_eq, Real.exp_neg]
  have hch_eq : Real.cosh x = (Real.exp x + (Real.exp x)⁻¹) / 2 := by
    rw [Real.cosh_eq, Real.exp_neg]
  have hne3 : Real.exp x - (Real.exp x)⁻¹ ≠ 0 := by
    intro h0
    have : Real.exp x * (Real.exp x - (Real.exp x)⁻¹) = 0 := by rw [h0, mul_zero]
    rw [mul_sub, ← sq, mul_inv_cancel₀ hne1] at this
    exact hne2 this
  have hsub1 : Real.cosh x / Real.sinh x - 1 = 2 / (Real.exp (2 * x) - 1) := by
    rw [hch_eq, hsh_eq, hsq]; field_simp [hne1, hne2, hne3]; ring
  linarith only [hsub1]

private lemma sin_nat_mul_two_pi_m33 (n : ℕ) : Real.sin ((n : ℝ) * (2 * Real.pi)) = 0 := by
  have h : (n : ℝ) * (2 * Real.pi) = ((2 * n : ℕ) : ℝ) * Real.pi := by push_cast; ring
  rw [h, Real.sin_nat_mul_pi]

private lemma cos_nat_mul_two_pi_m33 (n : ℕ) : Real.cos ((n : ℝ) * (2 * Real.pi)) = 1 := by
  have h : (n : ℝ) * (2 * Real.pi) = ((2 * n : ℕ) : ℝ) * Real.pi := by push_cast; ring
  rw [h, Real.cos_nat_mul_pi, pow_mul]; norm_num

private lemma finset_sq_sum_le_card_mul_sum_sq {ι : Type*} (s : Finset ι) (f : ι → ℝ) :
    (∑ k ∈ s, f k) ^ 2 ≤ (s.card : ℝ) * ∑ k ∈ s, (f k) ^ 2 := by
  have hA : 0 ≤ (s.card : ℝ) := Nat.cast_nonneg _
  refine quadratic_discriminant_nonpos hA fun t => ?_
  have hnn : 0 ≤ ∑ k ∈ s, (t - f k) ^ 2 := Finset.sum_nonneg fun k _ => sq_nonneg _
  have hexp : (∑ k ∈ s, (t - f k) ^ 2) =
      t ^ 2 * (s.card : ℝ) - 2 * t * (∑ k ∈ s, f k) + ∑ k ∈ s, (f k) ^ 2 := by
    have h1 : (∑ k ∈ s, (t - f k) ^ 2) =
        ∑ k ∈ s, ((t ^ 2 - 2 * t * f k) + (f k) ^ 2) :=
      Finset.sum_congr rfl fun k _ => by ring
    rw [h1, Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.sum_const, nsmul_eq_mul,
      ← Finset.mul_sum]
    ring
  linarith only [hnn, hexp]

private lemma intervalIntegral_add_cont {a b : ℝ} {f g : ℝ → ℝ}
    (hf : Continuous f) (hg : Continuous g) :
    (∫ x in a..b, (f x + g x)) = (∫ x in a..b, f x) + (∫ x in a..b, g x) :=
  intervalIntegral.integral_add (hf.intervalIntegrable a b) (hg.intervalIntegrable a b)

private lemma intervalIntegral_sub_cont {a b : ℝ} {f g : ℝ → ℝ}
    (hf : Continuous f) (hg : Continuous g) :
    (∫ x in a..b, (f x - g x)) = (∫ x in a..b, f x) - (∫ x in a..b, g x) :=
  intervalIntegral.integral_sub (hf.intervalIntegrable a b) (hg.intervalIntegrable a b)

private lemma intervalIntegral_add_contOn {a b : ℝ} {f g : ℝ → ℝ} (hab : a ≤ b)
    (hf : ContinuousOn f (Set.Icc a b)) (hg : ContinuousOn g (Set.Icc a b)) :
    (∫ x in a..b, (f x + g x)) = (∫ x in a..b, f x) + (∫ x in a..b, g x) :=
  intervalIntegral.integral_add (hf.intervalIntegrable_of_Icc hab) (hg.intervalIntegrable_of_Icc hab)

private lemma intervalIntegral_sub_contOn {a b : ℝ} {f g : ℝ → ℝ} (hab : a ≤ b)
    (hf : ContinuousOn f (Set.Icc a b)) (hg : ContinuousOn g (Set.Icc a b)) :
    (∫ x in a..b, (f x - g x)) = (∫ x in a..b, f x) - (∫ x in a..b, g x) :=
  intervalIntegral.integral_sub (hf.intervalIntegrable_of_Icc hab) (hg.intervalIntegrable_of_Icc hab)

-- ============================================================================
-- Section 1: Theorem 81 — Azimuthal Wavepacket Focusing & Quartic Dissipation Tax
-- ============================================================================

private lemma integral_cos_sector_zero {m₀ : ℕ} (hm₀ : 1 ≤ m₀) {n : ℕ} (hn : 1 ≤ n) :
    (∫ θ in (0 : ℝ)..(2 * Real.pi / (m₀ : ℝ)), Real.cos ((n * m₀ : ℝ) * θ)) = 0 := by
  have hmpos : (0 : ℝ) < (m₀ : ℝ) := by exact_mod_cast (lt_of_lt_of_le Nat.zero_lt_one hm₀)
  have hnpos : (0 : ℝ) < (n : ℝ) := by exact_mod_cast (lt_of_lt_of_le Nat.zero_lt_one hn)
  have hnm_ne : (n * m₀ : ℝ) ≠ 0 := ne_of_gt (mul_pos hnpos hmpos)
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (a := (0 : ℝ)) (b := 2 * Real.pi / (m₀ : ℝ))
    (f := fun θ => Real.sin ((n * m₀ : ℝ) * θ) / (n * m₀ : ℝ))
    (f' := fun θ => Real.cos ((n * m₀ : ℝ) * θ))
    (fun θ _ => by
      have h := ((Real.hasDerivAt_sin ((n * m₀ : ℝ) * θ)).comp θ
        ((hasDerivAt_id' θ).const_mul (n * m₀ : ℝ))).div_const (n * m₀ : ℝ)
      refine h.congr_deriv ?_
      field_simp [hnm_ne])
    ((Real.continuous_cos.comp (continuous_const.mul continuous_id)).intervalIntegrable _ _)
  rw [hftc]
  have harg : (n * m₀ : ℝ) * (2 * Real.pi / (m₀ : ℝ)) = (n : ℝ) * (2 * Real.pi) := by
    field_simp [ne_of_gt hmpos]
  rw [harg, sin_nat_mul_two_pi_m33, mul_zero, Real.sin_zero]
  ring

private lemma integral_sin_sector_zero {m₀ : ℕ} (hm₀ : 1 ≤ m₀) {n : ℕ} (hn : 1 ≤ n) :
    (∫ θ in (0 : ℝ)..(2 * Real.pi / (m₀ : ℝ)), Real.sin ((n * m₀ : ℝ) * θ)) = 0 := by
  have hmpos : (0 : ℝ) < (m₀ : ℝ) := by exact_mod_cast (lt_of_lt_of_le Nat.zero_lt_one hm₀)
  have hnpos : (0 : ℝ) < (n : ℝ) := by exact_mod_cast (lt_of_lt_of_le Nat.zero_lt_one hn)
  have hnm_ne : (n * m₀ : ℝ) ≠ 0 := ne_of_gt (mul_pos hnpos hmpos)
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (a := (0 : ℝ)) (b := 2 * Real.pi / (m₀ : ℝ))
    (f := fun θ => -(Real.cos ((n * m₀ : ℝ) * θ) / (n * m₀ : ℝ)))
    (f' := fun θ => Real.sin ((n * m₀ : ℝ) * θ))
    (fun θ _ => by
      have h := (((Real.hasDerivAt_cos ((n * m₀ : ℝ) * θ)).comp θ
        ((hasDerivAt_id' θ).const_mul (n * m₀ : ℝ))).div_const (n * m₀ : ℝ)).neg
      refine h.congr_deriv ?_
      field_simp [hnm_ne])
    ((Real.continuous_sin.comp (continuous_const.mul continuous_id)).intervalIntegrable _ _)
  rw [hftc]
  have harg : (n * m₀ : ℝ) * (2 * Real.pi / (m₀ : ℝ)) = (n : ℝ) * (2 * Real.pi) := by
    field_simp [ne_of_gt hmpos]
  rw [harg, cos_nat_mul_two_pi_m33, mul_zero, Real.cos_zero]
  ring

private lemma integral_cos_mul_cos_sector {m₀ : ℕ} (hm₀ : 1 ≤ m₀) {j k : ℕ}
    (hj : 1 ≤ j) (hk : 1 ≤ k) :
    (∫ θ in (0 : ℝ)..(2 * Real.pi / (m₀ : ℝ)),
      Real.cos ((j * m₀ : ℝ) * θ) * Real.cos ((k * m₀ : ℝ) * θ)) =
    if j = k then Real.pi / (m₀ : ℝ) else 0 := by
  set L : ℝ := 2 * Real.pi / (m₀ : ℝ)
  have hsplit : (fun θ : ℝ => Real.cos ((j * m₀ : ℝ) * θ) * Real.cos ((k * m₀ : ℝ) * θ)) =
      fun θ => (1 / 2 : ℝ) *
        (Real.cos (((j : ℝ) - (k : ℝ)) * (m₀ : ℝ) * θ) +
          Real.cos (((j + k : ℕ) : ℝ) * (m₀ : ℝ) * θ)) := by
    funext θ
    have h1 := Real.cos_sub ((j * m₀ : ℝ) * θ) ((k * m₀ : ℝ) * θ)
    have h2 := Real.cos_add ((j * m₀ : ℝ) * θ) ((k * m₀ : ℝ) * θ)
    have ha1 : (j * m₀ : ℝ) * θ - (k * m₀ : ℝ) * θ = ((j : ℝ) - (k : ℝ)) * (m₀ : ℝ) * θ := by ring
    have ha2 : (j * m₀ : ℝ) * θ + (k * m₀ : ℝ) * θ = ((j + k : ℕ) : ℝ) * (m₀ : ℝ) * θ := by
      push_cast; ring
    rw [ha1] at h1; rw [ha2] at h2
    linarith only [h1, h2]
  rw [hsplit, intervalIntegral.integral_const_mul,
    intervalIntegral_add_cont (by fun_prop) (by fun_prop)]
  have hsum_zero :
      (∫ θ in (0 : ℝ)..L, Real.cos (((j + k : ℕ) : ℝ) * (m₀ : ℝ) * θ)) = 0 := by
    have h := integral_cos_sector_zero hm₀ (n := j + k) (by omega)
    simpa only [L, Nat.cast_add, mul_assoc] using h
  rw [hsum_zero, add_zero]
  split_ifs with hjk
  · subst hjk
    have h0 : (fun θ : ℝ => Real.cos (((j : ℝ) - (j : ℝ)) * (m₀ : ℝ) * θ)) = fun _ => (1 : ℝ) := by
      funext θ; simp
    rw [h0, intervalIntegral.integral_const, sub_zero, smul_eq_mul]
    dsimp only [L]; ring
  · have hdiff_zero :
        (∫ θ in (0 : ℝ)..L, Real.cos (((j : ℝ) - (k : ℝ)) * (m₀ : ℝ) * θ)) = 0 := by
      rcases lt_or_gt_of_ne hjk with hlt | hgt
      · have hpos : 1 ≤ k - j := by omega
        have heq : (fun θ : ℝ => Real.cos (((j : ℝ) - (k : ℝ)) * (m₀ : ℝ) * θ)) =
            fun θ => Real.cos ((((k - j : ℕ) : ℝ) * (m₀ : ℝ)) * θ) := by
          funext θ
          have hc : ((j : ℝ) - (k : ℝ)) * (m₀ : ℝ) * θ =
              -((((k - j : ℕ) : ℝ) * (m₀ : ℝ)) * θ) := by
            rw [Nat.cast_sub (le_of_lt hlt)]; ring
          rw [hc, Real.cos_neg]
        rw [heq]
        exact integral_cos_sector_zero hm₀ hpos
      · have hpos : 1 ≤ j - k := by omega
        have heq : (fun θ : ℝ => Real.cos (((j : ℝ) - (k : ℝ)) * (m₀ : ℝ) * θ)) =
            fun θ => Real.cos ((((j - k : ℕ) : ℝ) * (m₀ : ℝ)) * θ) := by
          funext θ
          rw [Nat.cast_sub (le_of_lt hgt)]
        rw [heq]
        exact integral_cos_sector_zero hm₀ hpos
    rw [hdiff_zero, mul_zero]

private lemma integral_sin_mul_sin_sector {m₀ : ℕ} (hm₀ : 1 ≤ m₀) {j k : ℕ}
    (hj : 1 ≤ j) (hk : 1 ≤ k) :
    (∫ θ in (0 : ℝ)..(2 * Real.pi / (m₀ : ℝ)),
      Real.sin ((j * m₀ : ℝ) * θ) * Real.sin ((k * m₀ : ℝ) * θ)) =
    if j = k then Real.pi / (m₀ : ℝ) else 0 := by
  set L : ℝ := 2 * Real.pi / (m₀ : ℝ)
  have hsplit : (fun θ : ℝ => Real.sin ((j * m₀ : ℝ) * θ) * Real.sin ((k * m₀ : ℝ) * θ)) =
      fun θ => (1 / 2 : ℝ) *
        (Real.cos (((j : ℝ) - (k : ℝ)) * (m₀ : ℝ) * θ) -
          Real.cos (((j + k : ℕ) : ℝ) * (m₀ : ℝ) * θ)) := by
    funext θ
    have h1 := Real.cos_sub ((j * m₀ : ℝ) * θ) ((k * m₀ : ℝ) * θ)
    have h2 := Real.cos_add ((j * m₀ : ℝ) * θ) ((k * m₀ : ℝ) * θ)
    have ha1 : (j * m₀ : ℝ) * θ - (k * m₀ : ℝ) * θ = ((j : ℝ) - (k : ℝ)) * (m₀ : ℝ) * θ := by ring
    have ha2 : (j * m₀ : ℝ) * θ + (k * m₀ : ℝ) * θ = ((j + k : ℕ) : ℝ) * (m₀ : ℝ) * θ := by
      push_cast; ring
    rw [ha1] at h1; rw [ha2] at h2
    linarith only [h1, h2]
  rw [hsplit, intervalIntegral.integral_const_mul,
    intervalIntegral_sub_cont (by fun_prop) (by fun_prop)]
  have hsum_zero :
      (∫ θ in (0 : ℝ)..L, Real.cos (((j + k : ℕ) : ℝ) * (m₀ : ℝ) * θ)) = 0 := by
    have h := integral_cos_sector_zero hm₀ (n := j + k) (by omega)
    simpa only [L, Nat.cast_add, mul_assoc] using h
  rw [hsum_zero, sub_zero]
  split_ifs with hjk
  · subst hjk
    have h0 : (fun θ : ℝ => Real.cos (((j : ℝ) - (j : ℝ)) * (m₀ : ℝ) * θ)) = fun _ => (1 : ℝ) := by
      funext θ; simp
    rw [h0, intervalIntegral.integral_const, sub_zero, smul_eq_mul]
    dsimp only [L]; ring
  · have hdiff_zero :
        (∫ θ in (0 : ℝ)..L, Real.cos (((j : ℝ) - (k : ℝ)) * (m₀ : ℝ) * θ)) = 0 := by
      rcases lt_or_gt_of_ne hjk with hlt | hgt
      · have hpos : 1 ≤ k - j := by omega
        have heq : (fun θ : ℝ => Real.cos (((j : ℝ) - (k : ℝ)) * (m₀ : ℝ) * θ)) =
            fun θ => Real.cos ((((k - j : ℕ) : ℝ) * (m₀ : ℝ)) * θ) := by
          funext θ
          have hc : ((j : ℝ) - (k : ℝ)) * (m₀ : ℝ) * θ =
              -((((k - j : ℕ) : ℝ) * (m₀ : ℝ)) * θ) := by
            rw [Nat.cast_sub (le_of_lt hlt)]; ring
          rw [hc, Real.cos_neg]
        rw [heq]
        exact integral_cos_sector_zero hm₀ hpos
      · have hpos : 1 ≤ j - k := by omega
        have heq : (fun θ : ℝ => Real.cos (((j : ℝ) - (k : ℝ)) * (m₀ : ℝ) * θ)) =
            fun θ => Real.cos ((((j - k : ℕ) : ℝ) * (m₀ : ℝ)) * θ) := by
          funext θ
          rw [Nat.cast_sub (le_of_lt hgt)]
        rw [heq]
        exact integral_cos_sector_zero hm₀ hpos
    rw [hdiff_zero, mul_zero]

private lemma integral_cos_mul_sin_sector {m₀ : ℕ} (hm₀ : 1 ≤ m₀) {j k : ℕ}
    (hj : 1 ≤ j) (hk : 1 ≤ k) :
    (∫ θ in (0 : ℝ)..(2 * Real.pi / (m₀ : ℝ)),
      Real.cos ((j * m₀ : ℝ) * θ) * Real.sin ((k * m₀ : ℝ) * θ)) = 0 := by
  set L : ℝ := 2 * Real.pi / (m₀ : ℝ)
  have hsplit : (fun θ : ℝ => Real.cos ((j * m₀ : ℝ) * θ) * Real.sin ((k * m₀ : ℝ) * θ)) =
      fun θ => (1 / 2 : ℝ) *
        (Real.sin (((j + k : ℕ) : ℝ) * (m₀ : ℝ) * θ) -
          Real.sin (((j : ℝ) - (k : ℝ)) * (m₀ : ℝ) * θ)) := by
    funext θ
    have h1 := Real.sin_add ((j * m₀ : ℝ) * θ) ((k * m₀ : ℝ) * θ)
    have h2 := Real.sin_sub ((j * m₀ : ℝ) * θ) ((k * m₀ : ℝ) * θ)
    have ha1 : (j * m₀ : ℝ) * θ + (k * m₀ : ℝ) * θ = ((j + k : ℕ) : ℝ) * (m₀ : ℝ) * θ := by
      push_cast; ring
    have ha2 : (j * m₀ : ℝ) * θ - (k * m₀ : ℝ) * θ = ((j : ℝ) - (k : ℝ)) * (m₀ : ℝ) * θ := by ring
    rw [ha1] at h1; rw [ha2] at h2
    linarith only [h1, h2]
  rw [hsplit, intervalIntegral.integral_const_mul,
    intervalIntegral_sub_cont (by fun_prop) (by fun_prop)]
  have hsum_zero :
      (∫ θ in (0 : ℝ)..L, Real.sin (((j + k : ℕ) : ℝ) * (m₀ : ℝ) * θ)) = 0 := by
    have h := integral_sin_sector_zero hm₀ (n := j + k) (by omega)
    simpa only [L, Nat.cast_add, mul_assoc] using h
  have hdiff_zero :
      (∫ θ in (0 : ℝ)..L, Real.sin (((j : ℝ) - (k : ℝ)) * (m₀ : ℝ) * θ)) = 0 := by
    by_cases hjk : j = k
    · subst hjk; simp
    · rcases lt_or_gt_of_ne hjk with hlt | hgt
      · have hpos : 1 ≤ k - j := by omega
        have heq : (fun θ : ℝ => Real.sin (((j : ℝ) - (k : ℝ)) * (m₀ : ℝ) * θ)) =
            fun θ => -Real.sin ((((k - j : ℕ) : ℝ) * (m₀ : ℝ)) * θ) := by
          funext θ
          have hc : ((j : ℝ) - (k : ℝ)) * (m₀ : ℝ) * θ =
              -((((k - j : ℕ) : ℝ) * (m₀ : ℝ)) * θ) := by
            rw [Nat.cast_sub (le_of_lt hlt)]; ring
          rw [hc, Real.sin_neg]
        rw [heq, intervalIntegral.integral_neg, integral_sin_sector_zero hm₀ hpos, neg_zero]
      · have hpos : 1 ≤ j - k := by omega
        have heq : (fun θ : ℝ => Real.sin (((j : ℝ) - (k : ℝ)) * (m₀ : ℝ) * θ)) =
            fun θ => Real.sin ((((j - k : ℕ) : ℝ) * (m₀ : ℝ)) * θ) := by
          funext θ
          rw [Nat.cast_sub (le_of_lt hgt)]
        rw [heq]
        exact integral_sin_sector_zero hm₀ hpos
  rw [hsum_zero, hdiff_zero, sub_self, mul_zero]

private lemma integral_trigPoly_zero {m₀ M : ℕ} (hm₀ : 1 ≤ m₀) (a b : ℕ → ℝ) :
    (∫ θ in (0 : ℝ)..(2 * Real.pi / (m₀ : ℝ)), trigPoly m₀ M a b θ) = 0 := by
  unfold trigPoly
  rw [intervalIntegral.integral_finsetSum]
  · refine Finset.sum_eq_zero fun k hk => ?_
    have hk1 : 1 ≤ k := (Finset.mem_Icc.mp hk).1
    rw [intervalIntegral_add_cont (by fun_prop) (by fun_prop),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
      integral_cos_sector_zero hm₀ hk1, integral_sin_sector_zero hm₀ hk1]
    ring
  · intro k _
    exact (by fun_prop : Continuous fun θ =>
      a k * Real.cos ((k * m₀ : ℝ) * θ) + b k * Real.sin ((k * m₀ : ℝ) * θ)).intervalIntegrable _ _

private lemma integral_trigPoly_mul {m₀ M : ℕ} (hm₀ : 1 ≤ m₀) (a₁ b₁ a₂ b₂ : ℕ → ℝ) :
    (1 / (2 * Real.pi / (m₀ : ℝ))) *
      (∫ θ in (0 : ℝ)..(2 * Real.pi / (m₀ : ℝ)),
        trigPoly m₀ M a₁ b₁ θ * trigPoly m₀ M a₂ b₂ θ) =
      (1 / 2 : ℝ) * ∑ k ∈ Finset.Icc 1 M, (a₁ k * a₂ k + b₁ k * b₂ k) := by
  set L : ℝ := 2 * Real.pi / (m₀ : ℝ)
  have hmpos : (0 : ℝ) < (m₀ : ℝ) := by exact_mod_cast (lt_of_lt_of_le Nat.zero_lt_one hm₀)
  have hprod : (fun θ : ℝ => trigPoly m₀ M a₁ b₁ θ * trigPoly m₀ M a₂ b₂ θ) =
      fun θ => ∑ j ∈ Finset.Icc 1 M, ∑ k ∈ Finset.Icc 1 M,
        ((a₁ j * Real.cos ((j * m₀ : ℝ) * θ) + b₁ j * Real.sin ((j * m₀ : ℝ) * θ)) *
          (a₂ k * Real.cos ((k * m₀ : ℝ) * θ) + b₂ k * Real.sin ((k * m₀ : ℝ) * θ))) := by
    funext θ; unfold trigPoly; rw [Finset.sum_mul]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [Finset.mul_sum]
  rw [hprod, intervalIntegral.integral_finsetSum]
  · have hinner : ∀ j ∈ Finset.Icc 1 M,
        (∫ θ in (0 : ℝ)..L, ∑ k ∈ Finset.Icc 1 M,
          ((a₁ j * Real.cos ((j * m₀ : ℝ) * θ) + b₁ j * Real.sin ((j * m₀ : ℝ) * θ)) *
            (a₂ k * Real.cos ((k * m₀ : ℝ) * θ) + b₂ k * Real.sin ((k * m₀ : ℝ) * θ)))) =
        (Real.pi / (m₀ : ℝ)) * (a₁ j * a₂ j + b₁ j * b₂ j) := by
      intro j hj
      have hj1 : 1 ≤ j := (Finset.mem_Icc.mp hj).1
      rw [intervalIntegral.integral_finsetSum]
      · have hterm : ∀ k ∈ Finset.Icc 1 M,
            (∫ θ in (0 : ℝ)..L,
              (a₁ j * Real.cos ((j * m₀ : ℝ) * θ) + b₁ j * Real.sin ((j * m₀ : ℝ) * θ)) *
                (a₂ k * Real.cos ((k * m₀ : ℝ) * θ) + b₂ k * Real.sin ((k * m₀ : ℝ) * θ))) =
            if j = k then (Real.pi / (m₀ : ℝ)) * (a₁ j * a₂ j + b₁ j * b₂ j) else 0 := by
          intro k hk
          have hk1 : 1 ≤ k := (Finset.mem_Icc.mp hk).1
          have hexp :
              (fun θ : ℝ =>
                (a₁ j * Real.cos ((j * m₀ : ℝ) * θ) + b₁ j * Real.sin ((j * m₀ : ℝ) * θ)) *
                  (a₂ k * Real.cos ((k * m₀ : ℝ) * θ) + b₂ k * Real.sin ((k * m₀ : ℝ) * θ))) =
              fun θ =>
                ((a₁ j * a₂ k) * (Real.cos ((j * m₀ : ℝ) * θ) * Real.cos ((k * m₀ : ℝ) * θ)) +
                  (a₁ j * b₂ k) * (Real.cos ((j * m₀ : ℝ) * θ) * Real.sin ((k * m₀ : ℝ) * θ))) +
                ((b₁ j * a₂ k) * (Real.cos ((k * m₀ : ℝ) * θ) * Real.sin ((j * m₀ : ℝ) * θ)) +
                  (b₁ j * b₂ k) * (Real.sin ((j * m₀ : ℝ) * θ) * Real.sin ((k * m₀ : ℝ) * θ))) := by
            funext θ; ring
          rw [hexp,
              intervalIntegral_add_cont (by fun_prop) (by fun_prop),
              intervalIntegral_add_cont (by fun_prop) (by fun_prop),
              intervalIntegral_add_cont (by fun_prop) (by fun_prop),
              intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
              intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
              integral_cos_mul_cos_sector hm₀ hj1 hk1,
              integral_cos_mul_sin_sector hm₀ hj1 hk1,
              integral_cos_mul_sin_sector hm₀ hk1 hj1,
              integral_sin_mul_sin_sector hm₀ hj1 hk1]
          split_ifs with hjk
          · subst hjk; ring
          · ring
        rw [Finset.sum_congr rfl hterm, Finset.sum_ite_eq (Finset.Icc 1 M) j]
        simp [hj]
      · intro k _
        exact (by fun_prop : Continuous fun θ =>
          (a₁ j * Real.cos ((j * m₀ : ℝ) * θ) + b₁ j * Real.sin ((j * m₀ : ℝ) * θ)) *
            (a₂ k * Real.cos ((k * m₀ : ℝ) * θ) + b₂ k * Real.sin ((k * m₀ : ℝ) * θ))).intervalIntegrable _ _
    rw [Finset.sum_congr rfl hinner, ← Finset.mul_sum]
    have hfac : (1 / L) * (Real.pi / (m₀ : ℝ)) = (1 / 2 : ℝ) := by
      dsimp only [L]
      field_simp [ne_of_gt hmpos, ne_of_gt Real.pi_pos]
    rw [← mul_assoc, hfac]
  · intro j _
    refine (continuous_finsetSum _ fun k _ => ?_).intervalIntegrable _ _
    fun_prop

private lemma hasDerivAt_trigPoly (m₀ M : ℕ) (a b : ℕ → ℝ) (θ : ℝ) :
    HasDerivAt (trigPoly m₀ M a b) (trigPolyDeriv m₀ M a b θ) θ := by
  unfold trigPoly trigPolyDeriv
  refine HasDerivAt.fun_sum fun k _ => ?_
  have hc : HasDerivAt (fun t => a k * Real.cos ((k * m₀ : ℝ) * t))
      (-((k * m₀ : ℝ)) * a k * Real.sin ((k * m₀ : ℝ) * θ)) θ := by
    have h := ((Real.hasDerivAt_cos ((k * m₀ : ℝ) * θ)).comp θ
      ((hasDerivAt_id' θ).const_mul (k * m₀ : ℝ))).const_mul (a k)
    refine h.congr_deriv ?_; ring
  have hs : HasDerivAt (fun t => b k * Real.sin ((k * m₀ : ℝ) * t))
      ((k * m₀ : ℝ) * b k * Real.cos ((k * m₀ : ℝ) * θ)) θ := by
    have h := ((Real.hasDerivAt_sin ((k * m₀ : ℝ) * θ)).comp θ
      ((hasDerivAt_id' θ).const_mul (k * m₀ : ℝ))).const_mul (b k)
    refine h.congr_deriv ?_; ring
  exact hc.add hs

private lemma trigPolyDeriv_eq_trigPoly (m₀ M : ℕ) (a b : ℕ → ℝ) :
    trigPolyDeriv m₀ M a b =
      trigPoly m₀ M (fun k => (k * m₀ : ℝ) * b k) (fun k => -((k * m₀ : ℝ) * a k)) := by
  funext θ; unfold trigPolyDeriv trigPoly
  refine Finset.sum_congr rfl fun k _ => ?_; ring

private lemma trigPoly_periodic (m₀ M : ℕ) (a b : ℕ → ℝ) (hm₀ : 1 ≤ m₀) (θ : ℝ) :
    trigPoly m₀ M a b (θ + 2 * Real.pi / (m₀ : ℝ)) = trigPoly m₀ M a b θ := by
  have hmpos : (0 : ℝ) < (m₀ : ℝ) := by exact_mod_cast (lt_of_lt_of_le Nat.zero_lt_one hm₀)
  unfold trigPoly
  refine Finset.sum_congr rfl fun k _ => ?_
  have harg : (k * m₀ : ℝ) * (θ + 2 * Real.pi / (m₀ : ℝ)) =
      (k * m₀ : ℝ) * θ + (k : ℝ) * (2 * Real.pi) := by
    field_simp [ne_of_gt hmpos]
  rw [harg, Real.cos_add, Real.sin_add, cos_nat_mul_two_pi_m33, sin_nat_mul_two_pi_m33]
  ring

private lemma sum_sq_Icc_one (M : ℕ) :
    (∑ k ∈ Finset.Icc 1 M, (k : ℝ) ^ 2) =
      (M : ℝ) * ((M : ℝ) + 1) * (2 * (M : ℝ) + 1) / 6 := by
  induction M with
  | zero => simp
  | succ n ih =>
    have hsplit : Finset.Icc 1 (n + 1) = insert (n + 1) (Finset.Icc 1 n) := by
      ext x; simp only [Finset.mem_Icc, Finset.mem_insert]; omega
    rw [hsplit, Finset.sum_insert (by simp), ih]
    push_cast; ring

private lemma bernoulliB2_props {L : ℝ} (hL : 0 < L) :
    (∀ s : ℝ, HasDerivAt (bernoulliB2 L) (1 / 2 - s / L) s) ∧
    bernoulliB2 L 0 = -(L / 12) ∧
    bernoulliB2 L L = bernoulliB2 L 0 ∧
    (∫ s in (0 : ℝ)..L, bernoulliB2 L s) = 0 ∧
    (∫ s in (0 : ℝ)..L, (1 / 2 - s / L) ^ 2) = L / 12 := by
  have hLne : L ≠ 0 := ne_of_gt hL
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro s
    unfold bernoulliB2
    have h1 := ((hasDerivAt_id' s).div_const 2).sub
      ((((hasDerivAt_id' s).pow 2).div_const (2 * L)))
    have h2 := h1.sub (hasDerivAt_const s (L / 12))
    refine h2.congr_deriv ?_
    field_simp [hLne]; ring
  · unfold bernoulliB2; ring
  · unfold bernoulliB2; field_simp [hLne]; ring
  · have hcB : Continuous (bernoulliB2 L) := by unfold bernoulliB2; fun_prop
    have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := (0 : ℝ)) (b := L)
      (f := fun s => s ^ 2 / 4 - s ^ 3 / (6 * L) - L * s / 12)
      (f' := bernoulliB2 L)
      (fun s _ => by
        unfold bernoulliB2
        have h := ((((hasDerivAt_id' s).pow 2).div_const 4).sub
          (((hasDerivAt_id' s).pow 3).div_const (6 * L))).sub
          (((hasDerivAt_id' s).const_mul L).div_const 12)
        refine h.congr_deriv ?_
        field_simp [hLne]; ring)
      (hcB.intervalIntegrable 0 L)
    rw [hftc]; field_simp [hLne]; ring
  · have hcD : Continuous (fun s : ℝ => (1 / 2 - s / L) ^ 2) := by fun_prop
    have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := (0 : ℝ)) (b := L)
      (f := fun s => -(L / 3) * (1 / 2 - s / L) ^ 3)
      (f' := fun s => (1 / 2 - s / L) ^ 2)
      (fun s _ => by
        have hg : HasDerivAt (fun t => 1 / 2 - t / L) (-(1 / L)) s := by
          have h := (hasDerivAt_const s (1 / 2 : ℝ)).sub ((hasDerivAt_id' s).div_const L)
          refine h.congr_deriv ?_; ring
        have h := (hg.pow 3).const_mul (-(L / 3))
        refine h.congr_deriv ?_
        simp only [Nat.cast_ofNat, Nat.reduceSub]
        field_simp [hLne])
      (hcD.intervalIntegrable 0 L)
    rw [hftc]; field_simp [hLne]; ring

private lemma periodicGreen_props {α L : ℝ} (hα : 0 < α) (hL : 0 < L) :
    let G' : ℝ → ℝ := fun s => Real.sinh (α * (s - L / 2)) / (2 * Real.sinh (α * L / 2))
    (∀ s : ℝ, HasDerivAt (periodicGreen α L) (G' s) s) ∧
    (∀ s : ℝ, HasDerivAt G' (α ^ 2 * periodicGreen α L s + 1 / L) s) ∧
    G' 0 = -(1 / 2 : ℝ) ∧
    G' L = (1 / 2 : ℝ) ∧
    periodicGreen α L 0 = Real.cosh (α * L / 2) / (2 * α * Real.sinh (α * L / 2)) - 1 / (α ^ 2 * L) ∧
    periodicGreen α L L = periodicGreen α L 0 ∧
    (∫ s in (0 : ℝ)..L, periodicGreen α L s) = 0 ∧
    (∫ s in (0 : ℝ)..L, ((G' s) ^ 2 + α ^ 2 * (periodicGreen α L s) ^ 2)) = periodicGreen α L 0 ∧
    0 < periodicGreen α L 0 := by
  intro G'
  have hαne : α ≠ 0 := ne_of_gt hα
  have hLne : L ≠ 0 := ne_of_gt hL
  have hshpos : 0 < Real.sinh (α * L / 2) := sinh_pos_m33 (by positivity)
  have hshne : Real.sinh (α * L / 2) ≠ 0 := ne_of_gt hshpos
  have hdG : ∀ s : ℝ, HasDerivAt (periodicGreen α L) (G' s) s := by
    intro s
    unfold periodicGreen
    have hlin : HasDerivAt (fun t => α * (t - L / 2)) α s := by
      simpa only [mul_one] using ((hasDerivAt_id' s).sub_const (L / 2)).const_mul α
    have h := (((hasDerivAt_cosh_m33 (α * (s - L / 2))).comp s hlin).div_const
      (2 * α * Real.sinh (α * L / 2))).sub (hasDerivAt_const s (1 / (α ^ 2 * L)))
    refine h.congr_deriv ?_
    dsimp only [G']; field_simp [hαne, hshne]; ring
  have hdG' : ∀ s : ℝ, HasDerivAt G' (α ^ 2 * periodicGreen α L s + 1 / L) s := by
    intro s
    have hlin : HasDerivAt (fun t => α * (t - L / 2)) α s := by
      simpa only [mul_one] using ((hasDerivAt_id' s).sub_const (L / 2)).const_mul α
    have h := ((hasDerivAt_sinh_m33 (α * (s - L / 2))).comp s hlin).div_const
      (2 * Real.sinh (α * L / 2))
    refine h.congr_deriv ?_
    unfold periodicGreen; field_simp [hαne, hLne, hshne]; ring
  have hG'0 : G' 0 = -(1 / 2 : ℝ) := by
    dsimp only [G']
    have harg : α * (0 - L / 2) = -(α * L / 2) := by ring
    rw [harg, Real.sinh_neg]; field_simp [hshne]
  have hG'L : G' L = 1 / 2 := by
    dsimp only [G']
    have harg : α * (L - L / 2) = α * L / 2 := by ring
    rw [harg]; field_simp [hshne]
  have hG0 : periodicGreen α L 0 =
      Real.cosh (α * L / 2) / (2 * α * Real.sinh (α * L / 2)) - 1 / (α ^ 2 * L) := by
    unfold periodicGreen
    have harg : α * (0 - L / 2) = -(α * L / 2) := by ring
    rw [harg, Real.cosh_neg]
  have hGL : periodicGreen α L L = periodicGreen α L 0 := by
    rw [hG0]; unfold periodicGreen
    have harg : α * (L - L / 2) = α * L / 2 := by ring
    rw [harg]
  have hcG : Continuous (periodicGreen α L) := by unfold periodicGreen; fun_prop
  have hcG' : Continuous G' := by dsimp only [G']; fun_prop
  have hintG : (∫ s in (0 : ℝ)..L, periodicGreen α L s) = 0 := by
    have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := (0 : ℝ)) (b := L)
      (f := G') (f' := fun s => α ^ 2 * periodicGreen α L s + 1 / L)
      (fun s _ => hdG' s)
      ((by fun_prop : Continuous fun s => α ^ 2 * periodicGreen α L s + 1 / L).intervalIntegrable 0 L)
    rw [hG'L, hG'0, intervalIntegral_add_cont (by fun_prop) (by fun_prop),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const,
      sub_zero, smul_eq_mul] at hftc
    have h1 : L * (1 / L) = 1 := by field_simp [hLne]
    have h2 : α ^ 2 * (∫ s in (0 : ℝ)..L, periodicGreen α L s) = 0 := by linarith only [hftc, h1]
    exact (mul_eq_zero.mp h2).resolve_left (pow_ne_zero 2 hαne)
  have hnorm : (∫ s in (0 : ℝ)..L, ((G' s) ^ 2 + α ^ 2 * (periodicGreen α L s) ^ 2)) =
      periodicGreen α L 0 := by
    have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := (0 : ℝ)) (b := L)
      (f := fun s => G' s * periodicGreen α L s)
      (f' := fun s => ((G' s) ^ 2 + α ^ 2 * (periodicGreen α L s) ^ 2) + (1 / L) * periodicGreen α L s)
      (fun s _ => by
        have h := (hdG' s).mul (hdG s)
        refine h.congr_deriv ?_; ring)
      ((by fun_prop : Continuous fun s =>
        ((G' s) ^ 2 + α ^ 2 * (periodicGreen α L s) ^ 2) + (1 / L) * periodicGreen α L s).intervalIntegrable 0 L)
    rw [hG'L, hG'0, hGL,
      intervalIntegral_add_cont (by fun_prop) (by fun_prop),
      intervalIntegral.integral_const_mul, hintG, mul_zero, add_zero] at hftc
    linarith only [hftc]
  have hG0pos : 0 < periodicGreen α L 0 := by
    rw [hG0]
    have hcb := (coth_sub_inv_bounds (x := α * L / 2) (by positivity)).1
    have hrew : Real.cosh (α * L / 2) / (2 * α * Real.sinh (α * L / 2)) - 1 / (α ^ 2 * L) =
        (Real.cosh (α * L / 2) / Real.sinh (α * L / 2) - 1 / (α * L / 2)) / (2 * α) := by
      field_simp [hαne, hLne, hshne]
    rw [hrew]
    exact div_pos hcb (by positivity)
  exact ⟨hdG, hdG', hG'0, hG'L, hG0, hGL, hintG, hnorm, hG0pos⟩

private lemma carlson_agmon_pointwise_Icc {L θ_star : ℝ} {f f' : ℝ → ℝ} (hL : 0 < L)
    (hθ : θ_star ∈ Set.Icc 0 L)
    (hf : ∀ s ∈ Set.uIcc 0 L, HasDerivAt f (f' s) s)
    (hcf' : ContinuousOn f' (Set.Icc 0 L))
    (hper : f 0 = f L) (hmean : (∫ s in (0 : ℝ)..L, f s) = 0) :
    (f θ_star) ^ 2 ≤
      Real.sqrt (∫ s in (0 : ℝ)..L, (f s) ^ 2) *
        Real.sqrt (∫ s in (0 : ℝ)..L, (f' s) ^ 2) := by
  have hcf : ContinuousOn f (Set.Icc 0 L) := fun s hs =>
    (hf s (by rwa [Set.uIcc_of_le (le_of_lt hL)])).continuousAt.continuousWithinAt
  -- Find a zero θ₀ ∈ [0, L] of f using mean-zero + IVT
  have hzero : ∃ θ₀ ∈ Set.Icc (0 : ℝ) L, f θ₀ = 0 := by
    by_contra hno
    simp only [not_exists, not_and] at hno
    have hall_pos_or_neg :
        (∀ x ∈ Set.Icc (0 : ℝ) L, 0 < f x) ∨ (∀ x ∈ Set.Icc (0 : ℝ) L, f x < 0) := by
      by_cases h0 : 0 < f 0
      · left; intro x hx
        by_contra hle
        have hfx_neg : f x < 0 := lt_of_le_of_ne (not_lt.mp hle) (hno x hx)
        have hmem : (0 : ℝ) ∈ Set.Icc (f x) (f 0) := ⟨le_of_lt hfx_neg, le_of_lt h0⟩
        have hivt := intermediate_value_Icc' hx.1
          (hcf.mono fun y hy => ⟨hy.1, le_trans hy.2 hx.2⟩) hmem
        rcases hivt with ⟨c, hc, hfc⟩
        exact hno c ⟨hc.1, le_trans hc.2 hx.2⟩ hfc
      · right
        have h0neg : f 0 < 0 := lt_of_le_of_ne (not_lt.mp h0) (hno 0 ⟨le_refl 0, le_of_lt hL⟩)
        intro x hx
        by_contra hge
        have hfx_pos : 0 < f x := lt_of_le_of_ne (not_lt.mp hge) (Ne.symm (hno x hx))
        have hmem : (0 : ℝ) ∈ Set.Icc (f 0) (f x) := ⟨le_of_lt h0neg, le_of_lt hfx_pos⟩
        have hivt := intermediate_value_Icc hx.1
          (hcf.mono fun y hy => ⟨hy.1, le_trans hy.2 hx.2⟩) hmem
        rcases hivt with ⟨c, hc, hfc⟩
        exact hno c ⟨hc.1, le_trans hc.2 hx.2⟩ hfc
    rcases hall_pos_or_neg with hpos | hneg
    · have hint_pos := intervalIntegral_pos_of_nonneg_of_pos hL ⟨le_refl 0, le_of_lt hL⟩
        hcf (fun x hx => le_of_lt (hpos x hx)) (hpos 0 ⟨le_refl 0, le_of_lt hL⟩)
      linarith only [hint_pos, hmean]
    · have hint_pos := intervalIntegral_pos_of_nonneg_of_pos (g := fun x => -f x) hL ⟨le_refl 0, le_of_lt hL⟩
        hcf.neg (fun x hx => by linarith only [hneg x hx]) (by linarith only [hneg 0 ⟨le_refl 0, le_of_lt hL⟩])
      rw [intervalIntegral.integral_neg] at hint_pos
      linarith only [hint_pos, hmean]
  rcases hzero with ⟨θ₀, hθ₀, hfθ₀⟩
  -- Helper: for any [p, q] ⊆ [0, L], |f(q)^2 - f(p)^2| ≤ 2 ∫_p^q |f| |f'|
  have hseg : ∀ p q : ℝ, 0 ≤ p → p ≤ q → q ≤ L →
      |(f q) ^ 2 - (f p) ^ 2| ≤ 2 * ∫ s in p..q, |f s| * |f' s| := by
    intro p q hp hpq hq
    have hftc : (∫ s in p..q, 2 * f s * f' s) = (f q) ^ 2 - (f p) ^ 2 := by
      refine intervalIntegral.integral_eq_sub_of_hasDerivAt (a := p) (b := q)
        (f := fun s => (f s) ^ 2) (f' := fun s => 2 * f s * f' s)
        (fun s hs => by
          rw [Set.uIcc_of_le hpq] at hs
          have h := (hf s (by rw [Set.uIcc_of_le (le_of_lt hL)]; exact ⟨le_trans hp hs.1, le_trans hs.2 hq⟩)).pow 2
          refine h.congr_deriv ?_; ring)
        (((continuousOn_const.mul (hcf.mono fun s hs => ⟨le_trans hp hs.1, le_trans hs.2 hq⟩)).mul
          (hcf'.mono fun s hs => ⟨le_trans hp hs.1, le_trans hs.2 hq⟩)).intervalIntegrable_of_Icc hpq)
    rw [← hftc]
    have habs : |∫ s in p..q, 2 * f s * f' s| ≤ ∫ s in p..q, |2 * f s * f' s| :=
      intervalIntegral.abs_integral_le_integral_abs hpq
    have heq : (fun s => |2 * f s * f' s|) = fun s => 2 * (|f s| * |f' s|) := by
      funext s; rw [abs_mul, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2)]; ring
    rw [heq, intervalIntegral.integral_const_mul] at habs
    exact habs
  -- Show f(θ_star)^2 ≤ ∫_0^L |f| |f'|
  have hca1 : (f θ_star) ^ 2 ≤ ∫ s in (0 : ℝ)..L, |f s| * |f' s| := by
    have hi_abs : ∀ p q : ℝ, 0 ≤ p → p ≤ q → q ≤ L →
        IntervalIntegrable (fun s => |f s| * |f' s|) volume p q := fun p q hp hpq hq =>
      ((hcf.mono fun s hs => ⟨le_trans hp hs.1, le_trans hs.2 hq⟩).abs.mul
        (hcf'.mono fun s hs => ⟨le_trans hp hs.1, le_trans hs.2 hq⟩).abs).intervalIntegrable_of_Icc hpq
    rcases le_total θ₀ θ_star with hle | hle
    · have s2 := hseg θ₀ θ_star hθ₀.1 hle hθ.2
      have h12 : (f θ_star) ^ 2 ≤ 2 * ∫ s in θ₀..θ_star, |f s| * |f' s| := by
        rw [hfθ₀] at s2; norm_num at s2
        have hself := le_abs_self ((f θ_star) ^ 2)
        linarith only [hself, s2]
      have hrest : (f θ_star) ^ 2 ≤
          2 * (∫ s in (0 : ℝ)..θ₀, |f s| * |f' s|) +
            2 * (∫ s in θ_star..L, |f s| * |f' s|) := by
        have hsum : -((f θ_star) ^ 2) =
            ((f L) ^ 2 - (f θ_star) ^ 2) + ((f θ₀) ^ 2 - (f 0) ^ 2) := by
          rw [hper, hfθ₀]; ring
        have b1 := hseg 0 θ₀ (le_refl 0) hθ₀.1 hθ₀.2
        have b3 := hseg θ_star L hθ.1 hθ.2 (le_refl L)
        have ha1 := neg_le_abs ((f L) ^ 2 - (f θ_star) ^ 2)
        have ha2 := neg_le_abs ((f θ₀) ^ 2 - (f 0) ^ 2)
        linarith only [hsum, ha1, ha2, b1, b3]
      have htot : (∫ s in (0 : ℝ)..L, |f s| * |f' s|) =
          ((∫ s in (0 : ℝ)..θ₀, |f s| * |f' s|) +
            (∫ s in θ₀..θ_star, |f s| * |f' s|)) +
            (∫ s in θ_star..L, |f s| * |f' s|) := by
        rw [intervalIntegral.integral_add_adjacent_intervals
              (hi_abs 0 θ₀ (le_refl 0) hθ₀.1 hθ₀.2)
              (hi_abs θ₀ θ_star hθ₀.1 hle hθ.2),
            intervalIntegral.integral_add_adjacent_intervals
              (hi_abs 0 θ_star (le_refl 0) hθ.1 hθ.2)
              (hi_abs θ_star L hθ.1 hθ.2 (le_refl L))]
      linarith only [h12, hrest, htot]
    · have s2 := hseg θ_star θ₀ hθ.1 hle hθ₀.2
      have h12 : (f θ_star) ^ 2 ≤ 2 * ∫ s in θ_star..θ₀, |f s| * |f' s| := by
        rw [hfθ₀] at s2; norm_num at s2
        have hself := le_abs_self ((f θ_star) ^ 2)
        linarith only [hself, s2]
      have hrest : (f θ_star) ^ 2 ≤
          2 * (∫ s in (0 : ℝ)..θ_star, |f s| * |f' s|) +
            2 * (∫ s in θ₀..L, |f s| * |f' s|) := by
        have hsum : (f θ_star) ^ 2 =
            ((f θ_star) ^ 2 - (f 0) ^ 2) + ((f L) ^ 2 - (f θ₀) ^ 2) := by
          rw [hper, hfθ₀]; ring
        have b1 := hseg 0 θ_star (le_refl 0) hθ.1 hθ.2
        have b3 := hseg θ₀ L hθ₀.1 hθ₀.2 (le_refl L)
        have ha1 := le_abs_self ((f θ_star) ^ 2 - (f 0) ^ 2)
        have ha2 := le_abs_self ((f L) ^ 2 - (f θ₀) ^ 2)
        linarith only [hsum, ha1, ha2, b1, b3]
      have htot : (∫ s in (0 : ℝ)..L, |f s| * |f' s|) =
          ((∫ s in (0 : ℝ)..θ_star, |f s| * |f' s|) +
            (∫ s in θ_star..θ₀, |f s| * |f' s|)) +
            (∫ s in θ₀..L, |f s| * |f' s|) := by
        rw [intervalIntegral.integral_add_adjacent_intervals
              (hi_abs 0 θ_star (le_refl 0) hθ.1 hθ.2)
              (hi_abs θ_star θ₀ hθ.1 hle hθ₀.2),
            intervalIntegral.integral_add_adjacent_intervals
              (hi_abs 0 θ₀ (le_refl 0) hθ₀.1 hθ₀.2)
              (hi_abs θ₀ L hθ₀.1 hθ₀.2 (le_refl L))]
      linarith only [h12, hrest, htot]
  have hcs := intervalIntegral_cauchy_schwarz (le_of_lt hL) hcf.abs hcf'.abs
  have hsq1 : (fun s => |f s| ^ 2) = fun s => (f s) ^ 2 := by funext s; exact sq_abs (f s)
  have hsq2 : (fun s => |f' s| ^ 2) = fun s => (f' s) ^ 2 := by funext s; exact sq_abs (f' s)
  rw [hsq1, hsq2] at hcs
  have hE_nn : 0 ≤ ∫ s in (0 : ℝ)..L, (f s) ^ 2 :=
    intervalIntegral.integral_nonneg (le_of_lt hL) fun s _ => sq_nonneg _
  have hcs_sqrt : (∫ s in (0 : ℝ)..L, |f s| * |f' s|) ≤
      Real.sqrt (∫ s in (0 : ℝ)..L, (f s) ^ 2) * Real.sqrt (∫ s in (0 : ℝ)..L, (f' s) ^ 2) := by
    rw [← Real.sqrt_mul hE_nn]
    exact Real.le_sqrt_of_sq_le hcs
  exact le_trans hca1 hcs_sqrt

private lemma disc_cauchy_schwarz_three (a1 a2 a3 b1 b2 b3 : ℝ) :
    (a1 * b1 + a2 * b2 + a3 * b3) ^ 2 ≤ (a1 ^ 2 + a2 ^ 2 + a3 ^ 2) * (b1 ^ 2 + b2 ^ 2 + b3 ^ 2) := by
  nlinarith [sq_nonneg (a1 * b2 - a2 * b1), sq_nonneg (a1 * b3 - a3 * b1),
    sq_nonneg (a2 * b3 - a3 * b2)]

private lemma sqrt_sum_three_cs {a1 a2 a3 b1 b2 b3 : ℝ}
    (ha1 : 0 ≤ a1) (ha2 : 0 ≤ a2) (ha3 : 0 ≤ a3)
    (hb1 : 0 ≤ b1) (hb2 : 0 ≤ b2) (hb3 : 0 ≤ b3) :
    Real.sqrt a1 * Real.sqrt b1 + Real.sqrt a2 * Real.sqrt b2 + Real.sqrt a3 * Real.sqrt b3 ≤
      Real.sqrt (a1 + a2 + a3) * Real.sqrt (b1 + b2 + b3) := by
  have hcs := disc_cauchy_schwarz_three (Real.sqrt a1) (Real.sqrt a2) (Real.sqrt a3)
    (Real.sqrt b1) (Real.sqrt b2) (Real.sqrt b3)
  rw [Real.sq_sqrt ha1, Real.sq_sqrt ha2, Real.sq_sqrt ha3,
    Real.sq_sqrt hb1, Real.sq_sqrt hb2, Real.sq_sqrt hb3] at hcs
  calc Real.sqrt a1 * Real.sqrt b1 + Real.sqrt a2 * Real.sqrt b2 + Real.sqrt a3 * Real.sqrt b3
      ≤ Real.sqrt ((a1 + a2 + a3) * (b1 + b2 + b3)) := Real.le_sqrt_of_sq_le hcs
    _ = Real.sqrt (a1 + a2 + a3) * Real.sqrt (b1 + b2 + b3) :=
        Real.sqrt_mul (by linarith only [ha1, ha2, ha3]) _

private lemma thm81_part_a :
    (∀ (m₀ M : ℕ) (a b : ℕ → ℝ) (a₀ : ℝ), 1 ≤ m₀ → 1 ≤ M →
      let L : ℝ := 2 * Real.pi / (m₀ : ℝ)
      let f : ℝ → ℝ := trigPoly m₀ M a b
      let f' : ℝ → ℝ := trigPolyDeriv m₀ M a b
      let E : ℝ := trigL2AvgSq M a b
      (∀ θ : ℝ, HasDerivAt f (f' θ) θ) ∧
      (1 / L) * (∫ θ in (0 : ℝ)..L, (f θ) ^ 2) = E ∧
      (1 / L) * (∫ θ in (0 : ℝ)..L, (f' θ) ^ 2) =
        ((m₀ : ℝ) ^ 2 / 2) * ∑ k ∈ Finset.Icc 1 M, (k : ℝ) ^ 2 * (a k ^ 2 + b k ^ 2) ∧
      (m₀ : ℝ) ^ 2 * E ≤ (1 / L) * (∫ θ in (0 : ℝ)..L, (f' θ) ^ 2) ∧
      (∀ θ : ℝ, (f θ) ^ 2 ≤ 2 * (M : ℝ) * E) ∧
      (let aD : ℕ → ℝ := fun _ => 1
       let bD : ℕ → ℝ := fun _ => 0
       (trigPoly m₀ M aD bD 0) ^ 2 = 2 * (M : ℝ) * trigL2AvgSq M aD bD ∧
       ((1 / L) * (∫ θ in (0 : ℝ)..L, (trigPolyDeriv m₀ M aD bD θ) ^ 2)) /
           trigL2AvgSq M aD bD =
         (m₀ : ℝ) ^ 2 * ((M : ℝ) + 1) * (2 * (M : ℝ) + 1) / 6) ∧
      (1 / L) * (∫ θ in (0 : ℝ)..L, (a₀ + f θ) ^ 2) = a₀ ^ 2 + E ∧
      (∀ θ : ℝ, (a₀ + f θ) ^ 2 ≤ (2 * (M : ℝ) + 1) * (a₀ ^ 2 + E)) ∧
      (1 + trigPoly m₀ M (fun _ => 2) (fun _ => 0) 0) ^ 2 =
        (2 * (M : ℝ) + 1) * (1 ^ 2 + trigL2AvgSq M (fun _ => 2) (fun _ => 0)) ∧
      (∀ b₁ b₂ θ : ℝ,
        (b₁ * Real.sin ((m₀ : ℝ) * θ) + b₂ * Real.sin (2 * (m₀ : ℝ) * θ)) ^ 2 ≤
          (25 / 8 : ℝ) * ((1 / 2 : ℝ) * (b₁ ^ 2 + b₂ ^ 2))) ∧
      (∃ b₁ b₂ θ_star : ℝ, 0 < b₁ ^ 2 + b₂ ^ 2 ∧
        (b₁ * Real.sin ((m₀ : ℝ) * θ_star) + b₂ * Real.sin (2 * (m₀ : ℝ) * θ_star)) ^ 2 =
          (25 / 8 : ℝ) * ((1 / 2 : ℝ) * (b₁ ^ 2 + b₂ ^ 2)))) := by
  intro m₀ M a b a₀ hm₀ hM L f f' E
  have hmpos : (0 : ℝ) < (m₀ : ℝ) := by exact_mod_cast (lt_of_lt_of_le Nat.zero_lt_one hm₀)
  have hMpos : (0 : ℝ) < (M : ℝ) := by exact_mod_cast (lt_of_lt_of_le Nat.zero_lt_one hM)
  have hLpos : 0 < L := div_pos (by positivity) hmpos
  have hpars_f : (1 / L) * (∫ θ in (0 : ℝ)..L, (f θ) ^ 2) = E := by
    have h := integral_trigPoly_mul hm₀ a b a b (M := M)
    have hsq : (fun θ => (f θ) ^ 2) = fun θ => trigPoly m₀ M a b θ * trigPoly m₀ M a b θ := by
      funext θ; dsimp only [f]; ring
    rw [hsq, h]
    dsimp only [E, trigL2AvgSq]
    congr 1; refine Finset.sum_congr rfl fun k _ => by ring
  have hpars_f' : (1 / L) * (∫ θ in (0 : ℝ)..L, (f' θ) ^ 2) =
      ((m₀ : ℝ) ^ 2 / 2) * ∑ k ∈ Finset.Icc 1 M, (k : ℝ) ^ 2 * (a k ^ 2 + b k ^ 2) := by
    have hrew : f' = trigPoly m₀ M (fun k => (k * m₀ : ℝ) * b k) (fun k => -((k * m₀ : ℝ) * a k)) :=
      trigPolyDeriv_eq_trigPoly m₀ M a b
    have h := integral_trigPoly_mul hm₀ (fun k => (k * m₀ : ℝ) * b k)
      (fun k => -((k * m₀ : ℝ) * a k)) (fun k => (k * m₀ : ℝ) * b k)
      (fun k => -((k * m₀ : ℝ) * a k)) (M := M)
    have hsq : (fun θ => (f' θ) ^ 2) =
        fun θ => trigPoly m₀ M (fun k => (k * m₀ : ℝ) * b k) (fun k => -((k * m₀ : ℝ) * a k)) θ *
          trigPoly m₀ M (fun k => (k * m₀ : ℝ) * b k) (fun k => -((k * m₀ : ℝ) * a k)) θ := by
      funext θ; rw [hrew]; ring
    rw [hsq, h]
    have hsum : (∑ k ∈ Finset.Icc 1 M,
        ((k * m₀ : ℝ) * b k * ((k * m₀ : ℝ) * b k) +
          -((k * m₀ : ℝ) * a k) * -((k * m₀ : ℝ) * a k))) =
        (m₀ : ℝ) ^ 2 * ∑ k ∈ Finset.Icc 1 M, (k : ℝ) ^ 2 * (a k ^ 2 + b k ^ 2) := by
      rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun k _ => by ring
    rw [hsum]; ring
  have hpoinc : (m₀ : ℝ) ^ 2 * E ≤ (1 / L) * (∫ θ in (0 : ℝ)..L, (f' θ) ^ 2) := by
    rw [hpars_f']
    dsimp only [E, trigL2AvgSq]
    have hsum_le : (∑ k ∈ Finset.Icc 1 M, (a k ^ 2 + b k ^ 2)) ≤
        ∑ k ∈ Finset.Icc 1 M, (k : ℝ) ^ 2 * (a k ^ 2 + b k ^ 2) := by
      refine Finset.sum_le_sum fun k hk => ?_
      have hk1 : (1 : ℝ) ≤ (k : ℝ) := by exact_mod_cast (Finset.mem_Icc.mp hk).1
      have hk2 : (1 : ℝ) ≤ (k : ℝ) ^ 2 := by nlinarith only [hk1]
      nlinarith only [hk2, sq_nonneg (a k), sq_nonneg (b k)]
    nlinarith only [hsum_le, sq_nonneg (m₀ : ℝ)]
  have hceil : ∀ θ : ℝ, (f θ) ^ 2 ≤ 2 * (M : ℝ) * E := by
    intro θ
    have hcs := finset_sq_sum_le_card_mul_sum_sq (s := Finset.Icc 1 M)
      (f := fun k => a k * Real.cos ((k * m₀ : ℝ) * θ) + b k * Real.sin ((k * m₀ : ℝ) * θ))
    have hcard : ((Finset.Icc 1 M).card : ℝ) = (M : ℝ) := by
      rw [Nat.card_Icc]; simp
    have hterm : (∑ k ∈ Finset.Icc 1 M,
        (a k * Real.cos ((k * m₀ : ℝ) * θ) + b k * Real.sin ((k * m₀ : ℝ) * θ)) ^ 2) ≤
        ∑ k ∈ Finset.Icc 1 M, (a k ^ 2 + b k ^ 2) := by
      refine Finset.sum_le_sum fun k _ => ?_
      have hsc := Real.sin_sq_add_cos_sq ((k * m₀ : ℝ) * θ)
      nlinarith [sq_nonneg (a k * Real.sin ((k * m₀ : ℝ) * θ) - b k * Real.cos ((k * m₀ : ℝ) * θ)), hsc]
    dsimp only [f, trigPoly, E, trigL2AvgSq]
    rw [hcard] at hcs
    nlinarith only [hcs, hterm, hMpos]
  refine ⟨fun θ => hasDerivAt_trigPoly m₀ M a b θ, hpars_f, hpars_f', hpoinc, hceil, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- Dirichlet attainment
    have hE_D : trigL2AvgSq M (fun _ => 1) (fun _ => 0) = (M : ℝ) / 2 := by
      unfold trigL2AvgSq; simp; ring
    have hf0_D : trigPoly m₀ M (fun _ => 1) (fun _ => 0) 0 = (M : ℝ) := by
      unfold trigPoly; simp
    refine ⟨by rw [hf0_D, hE_D]; ring, ?_⟩
    have hrew : trigPolyDeriv m₀ M (fun _ => 1) (fun _ => 0) =
        trigPoly m₀ M (fun _ => 0) (fun k => -((k * m₀ : ℝ) * 1)) := by
      funext θ; unfold trigPolyDeriv trigPoly
      refine Finset.sum_congr rfl fun k _ => by ring
    have h := integral_trigPoly_mul hm₀ (fun _ => 0) (fun k => -((k * m₀ : ℝ) * 1))
      (fun _ => 0) (fun k => -((k * m₀ : ℝ) * 1)) (M := M)
    have hsq : (fun θ => (trigPolyDeriv m₀ M (fun _ => 1) (fun _ => 0) θ) ^ 2) =
        fun θ => trigPoly m₀ M (fun _ => 0) (fun k => -((k * m₀ : ℝ) * 1)) θ *
          trigPoly m₀ M (fun _ => 0) (fun k => -((k * m₀ : ℝ) * 1)) θ := by
      funext θ; rw [hrew]; ring
    rw [hsq, h, hE_D]
    have hsum : (∑ k ∈ Finset.Icc 1 M,
        ((0 : ℝ) * 0 + -((k * m₀ : ℝ) * 1) * -((k * m₀ : ℝ) * 1))) =
        (m₀ : ℝ) ^ 2 * ∑ k ∈ Finset.Icc 1 M, (k : ℝ) ^ 2 := by
      rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun k _ => by ring
    rw [hsum, sum_sq_Icc_one M]
    field_simp [ne_of_gt hMpos]
  · -- Parseval with m=0
    have hcf : Continuous f :=
      continuous_finsetSum _ fun k _ =>
        (continuous_const.mul (Real.continuous_cos.comp (continuous_const.mul continuous_id))).add
          (continuous_const.mul (Real.continuous_sin.comp (continuous_const.mul continuous_id)))
    have hexp : (fun θ => (a₀ + f θ) ^ 2) = fun θ => (a₀ ^ 2 + 2 * a₀ * f θ) + (f θ) ^ 2 := by
      funext θ; ring
    rw [hexp,
      intervalIntegral_add_cont (by fun_prop) (by fun_prop),
      intervalIntegral_add_cont (by fun_prop) (by fun_prop),
      intervalIntegral.integral_const, sub_zero, smul_eq_mul,
      intervalIntegral.integral_const_mul, integral_trigPoly_zero hm₀ a b, mul_zero, add_zero,
      mul_add, hpars_f]
    have hLne : L ≠ 0 := ne_of_gt hLpos
    field_simp [hLne]
  · -- Ceiling with m=0
    intro θ
    have hf2 := hceil θ
    -- (a₀ + f θ)^2 ≤ (1 + 2M) (a₀^2 + f(θ)^2/(2M)) ≤ (2M+1)(a₀^2 + E)
    have hcs : (a₀ + f θ) ^ 2 ≤ (2 * (M : ℝ) + 1) * (a₀ ^ 2 + (f θ) ^ 2 / (2 * (M : ℝ))) := by
      have hM2 : 0 < 2 * (M : ℝ) := by positivity
      have hsq : 0 ≤ (2 * (M : ℝ) * a₀ - f θ) ^ 2 / (2 * (M : ℝ)) :=
        div_nonneg (sq_nonneg _) (le_of_lt hM2)
      have hrew : (2 * (M : ℝ) + 1) * (a₀ ^ 2 + (f θ) ^ 2 / (2 * (M : ℝ))) - (a₀ + f θ) ^ 2 =
          (2 * (M : ℝ) * a₀ - f θ) ^ 2 / (2 * (M : ℝ)) := by
        field_simp [ne_of_gt hM2]; ring
      linarith only [hsq, hrew]
    have hdiv : (f θ) ^ 2 / (2 * (M : ℝ)) ≤ E := (div_le_iff₀ (by positivity)).mpr (by linarith only [hf2])
    nlinarith only [hcs, hdiv, hMpos]
  · -- Attainment with m=0
    have hf0 : trigPoly m₀ M (fun _ => 2) (fun _ => 0) 0 = 2 * (M : ℝ) := by
      unfold trigPoly; simp; ring
    have hE2 : trigL2AvgSq M (fun _ => 2) (fun _ => 0) = 2 * (M : ℝ) := by
      unfold trigL2AvgSq; simp; ring
    rw [hf0, hE2]; ring
  · -- Pure-sine M=2 deficit upper bound 25/8
    intro b₁ b₂ θ
    set φ : ℝ := (m₀ : ℝ) * θ
    have h2φ : 2 * (m₀ : ℝ) * θ = 2 * φ := by dsimp only [φ]; ring
    rw [h2φ, Real.sin_two_mul]
    have hsc := Real.sin_sq_add_cos_sq φ
    set s : ℝ := (Real.sin φ) ^ 2
    have hcs : (b₁ * Real.sin φ + b₂ * (2 * Real.sin φ * Real.cos φ)) ^ 2 ≤
        (b₁ ^ 2 + b₂ ^ 2) * (Real.sin φ ^ 2 + (2 * Real.sin φ * Real.cos φ) ^ 2) := by
      nlinarith [sq_nonneg (b₁ * (2 * Real.sin φ * Real.cos φ) - b₂ * Real.sin φ)]
    have hpoly : Real.sin φ ^ 2 + (2 * Real.sin φ * Real.cos φ) ^ 2 ≤ 25 / 16 := by
      have h1 : Real.sin φ ^ 2 + (2 * Real.sin φ * Real.cos φ) ^ 2 = s + 4 * s * (1 - s) := by
        dsimp only [s]; nlinarith only [hsc]
      rw [h1]
      nlinarith [sq_nonneg (s - 5 / 8)]
    nlinarith [hcs, hpoly, sq_nonneg b₁, sq_nonneg b₂]
  · -- Pure-sine M=2 exact attainment at sin²(m₀ θ_*) = 5/8
    set s0 : ℝ := Real.sqrt (5 / 8 : ℝ)
    have hs0_nn : 0 ≤ s0 := Real.sqrt_nonneg _
    have hs0_le : s0 ≤ 1 := by
      rw [Real.sqrt_le_one]; norm_num
    set φ : ℝ := Real.arcsin s0
    set θ_star : ℝ := φ / (m₀ : ℝ)
    have hmφ : (m₀ : ℝ) * θ_star = φ := by
      dsimp only [θ_star]; field_simp [ne_of_gt hmpos]
    have hsinφ : Real.sin φ = s0 := Real.sin_arcsin (by linarith only [hs0_nn]) hs0_le
    have hsin2 : (Real.sin φ) ^ 2 = 5 / 8 := by
      rw [hsinφ]; exact Real.sq_sqrt (by norm_num)
    have hcos2 : (Real.cos φ) ^ 2 = 3 / 8 := by
      have := Real.sin_sq_add_cos_sq φ; linarith only [this, hsin2]
    refine ⟨Real.sin φ, Real.sin (2 * φ), θ_star, ?_, ?_⟩
    · have hsq : Real.sin φ ^ 2 + Real.sin (2 * φ) ^ 2 = 25 / 16 := by
        rw [Real.sin_two_mul]
        have : (2 * Real.sin φ * Real.cos φ) ^ 2 = 4 * Real.sin φ ^ 2 * Real.cos φ ^ 2 := by ring
        rw [this, hsin2, hcos2]; norm_num
      linarith only [hsq]
    · have h2 : 2 * (m₀ : ℝ) * θ_star = 2 * φ := by rw [mul_assoc, hmφ]
      rw [hmφ, h2]
      have hsq : Real.sin φ ^ 2 + Real.sin (2 * φ) ^ 2 = 25 / 16 := by
        rw [Real.sin_two_mul]
        have : (2 * Real.sin φ * Real.cos φ) ^ 2 = 4 * Real.sin φ ^ 2 * Real.cos φ ^ 2 := by ring
        rw [this, hsin2, hcos2]; norm_num
      nlinarith only [hsq]

private lemma thm81_part_b1 :
    (∀ (L : ℝ) (f f' : ℝ → ℝ), 0 < L →
        (∀ s ∈ Set.uIcc 0 L, HasDerivAt f (f' s) s) →
        ContinuousOn f' (Set.Icc 0 L) →
        f 0 = f L → (∫ s in (0 : ℝ)..L, f s) = 0 →
        let E_f : ℝ := (1 / L) * (∫ s in (0 : ℝ)..L, (f s) ^ 2)
        let D_f : ℝ := (1 / L) * (∫ s in (0 : ℝ)..L, (f' s) ^ 2)
        (f 0) ^ 2 ≤ (L ^ 2 / 12) * D_f ∧
        (∀ α : ℝ, 0 < α →
          (f 0) ^ 2 ≤
            (Real.cosh (α * L / 2) / (2 * α * Real.sinh (α * L / 2)) - 1 / (α ^ 2 * L)) *
              (∫ s in (0 : ℝ)..L, ((f' s) ^ 2 + α ^ 2 * (f s) ^ 2))) ∧
        (∀ θ_star ∈ Set.Icc (0 : ℝ) L,
          (f θ_star) ^ 2 ≤ L * Real.sqrt E_f * Real.sqrt D_f) ∧
        (0 < E_f →
          0 < D_f ∧
          let κ : ℝ := Real.sqrt (D_f / E_f)
          0 < κ ∧
          Real.cosh (κ * L / 2) / Real.sinh (κ * L / 2) - 2 / (κ * L) < 1 ∧
          (f 0) ^ 2 ≤
            (Real.cosh (κ * L / 2) / Real.sinh (κ * L / 2) - 2 / (κ * L)) *
              (L * Real.sqrt E_f * Real.sqrt D_f)) ∧
        (f 0 = 0 → f (L / 2) = 0 →
          (∫ s in (0 : ℝ)..(L / 2), (f s) ^ 2) = (1 / 2 : ℝ) * (∫ s in (0 : ℝ)..L, (f s) ^ 2) →
          (∫ s in (0 : ℝ)..(L / 2), (f' s) ^ 2) = (1 / 2 : ℝ) * (∫ s in (0 : ℝ)..L, (f' s) ^ 2) →
          ∀ θ_star ∈ Set.Icc (0 : ℝ) (L / 2),
            (f θ_star) ^ 2 ≤ (L / 2) * Real.sqrt E_f * Real.sqrt D_f)) := by
  intro L f f' hL hf hcf' hper hmean E_f D_f
  have hLne : L ≠ 0 := ne_of_gt hL
  have hcf : ContinuousOn f (Set.Icc 0 L) := fun s hs =>
    (hf s (by rwa [Set.uIcc_of_le (le_of_lt hL)])).continuousAt.continuousWithinAt
  have hEf_nn : 0 ≤ E_f := mul_nonneg (by positivity)
    (intervalIntegral.integral_nonneg (le_of_lt hL) fun s _ => sq_nonneg _)
  have hDf_nn : 0 ≤ D_f := mul_nonneg (by positivity)
    (intervalIntegral.integral_nonneg (le_of_lt hL) fun s _ => sq_nonneg _)
  -- (b1) Bernoulli Sobolev bound
  have hbern : (f 0) ^ 2 ≤ (L ^ 2 / 12) * D_f := by
    have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := (0 : ℝ)) (b := L)
      (f := fun s => (1 / 2 - s / L) * f s)
      (f' := fun s => -(1 / L) * f s + (1 / 2 - s / L) * f' s)
      (fun s hs => by
        have hg : HasDerivAt (fun t => 1 / 2 - t / L) (-(1 / L)) s := by
          have h := (hasDerivAt_const s (1 / 2 : ℝ)).sub ((hasDerivAt_id' s).div_const L)
          refine h.congr_deriv ?_; ring
        exact hg.mul (hf s hs))
      (((continuousOn_const.mul hcf).add
        ((continuousOn_const.sub (continuousOn_id.div_const L)).mul hcf')).intervalIntegrable_of_Icc
          (le_of_lt hL))
    rw [intervalIntegral_add_contOn (le_of_lt hL) (by fun_prop) (by fun_prop),
      intervalIntegral.integral_const_mul, hmean, mul_zero, zero_add] at hftc
    have hbdry : (1 / 2 - L / L) * f L - (1 / 2 - 0 / L) * f 0 = -f 0 := by
      rw [div_self hLne, zero_div, hper]; ring
    rw [hbdry] at hftc
    have hcs := intervalIntegral_cauchy_schwarz (u := fun s => 1 / 2 - s / L) (le_of_lt hL)
      (by fun_prop) hcf'
    have hgnorm := (bernoulliB2_props hL).2.2.2.2
    rw [hftc, hgnorm] at hcs
    have hf0sq : (-f 0) ^ 2 = (f 0) ^ 2 := by ring
    rw [hf0sq] at hcs
    have hrew : (L ^ 2 / 12) * D_f = (L / 12) * ∫ s in (0 : ℝ)..L, (f' s) ^ 2 := by
      dsimp only [D_f]; field_simp [hLne]
    rw [hrew]; exact hcs
  -- (b2) Periodic Green's-function bound
  have hgreen : ∀ α : ℝ, 0 < α →
      (f 0) ^ 2 ≤
        (Real.cosh (α * L / 2) / (2 * α * Real.sinh (α * L / 2)) - 1 / (α ^ 2 * L)) *
          (∫ s in (0 : ℝ)..L, ((f' s) ^ 2 + α ^ 2 * (f s) ^ 2)) := by
    intro α hα
    set G : ℝ → ℝ := periodicGreen α L
    set G' : ℝ → ℝ := fun s => Real.sinh (α * (s - L / 2)) / (2 * Real.sinh (α * L / 2))
    rcases periodicGreen_props hα hL with ⟨hdG, hdG', hG'0, hG'L, hG0, _, _, hGnorm, _⟩
    have hcG : ContinuousOn G (Set.Icc 0 L) := by dsimp only [G]; unfold periodicGreen; fun_prop
    have hcG' : ContinuousOn G' (Set.Icc 0 L) := by dsimp only [G']; fun_prop
    have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := (0 : ℝ)) (b := L)
      (f := fun s => G' s * f s)
      (f' := fun s => (G' s * f' s + α ^ 2 * (G s * f s)) + (1 / L) * f s)
      (fun s hs => by
        have h := (hdG' s).mul (hf s hs)
        refine h.congr_deriv ?_; ring)
      ((((hcG'.mul hcf').add (continuousOn_const.mul (hcG.mul hcf))).add
        (continuousOn_const.mul hcf)).intervalIntegrable_of_Icc (le_of_lt hL))
    have hG'L_val : G' L = 1 / 2 := hG'L
    have hG'0_val : G' 0 = -(1 / 2) := hG'0
    rw [hG'L_val, hG'0_val, hper,
      intervalIntegral_add_contOn (le_of_lt hL) (by fun_prop) (by fun_prop),
      intervalIntegral.integral_const_mul, hmean, mul_zero, add_zero] at hftc
    have hbdry : (1 / 2 : ℝ) * f L - -(1 / 2 : ℝ) * f L = f 0 := by rw [hper]; ring
    rw [hbdry] at hftc
    have hcs := intervalIntegral_weighted_H1_cauchy_schwarz (α := α) (le_of_lt hL) hcG hcG' hcf hcf'
    have hGnorm' : (∫ s in (0 : ℝ)..L, ((G' s) ^ 2 + α ^ 2 * (G s) ^ 2)) = G 0 := hGnorm
    rw [hftc, hGnorm', show G 0 = Real.cosh (α * L / 2) / (2 * α * Real.sinh (α * L / 2)) - 1 / (α ^ 2 * L) from hG0] at hcs
    exact hcs
  -- (b3) Carlson-Agmon bound
  have hca : ∀ θ_star ∈ Set.Icc (0 : ℝ) L,
      (f θ_star) ^ 2 ≤ L * Real.sqrt E_f * Real.sqrt D_f := by
    intro θ_star hθ
    have h1 := carlson_agmon_pointwise_Icc hL hθ hf hcf' hper hmean
    have hE_eq : Real.sqrt (∫ s in (0 : ℝ)..L, (f s) ^ 2) = Real.sqrt L * Real.sqrt E_f := by
      rw [← Real.sqrt_mul (le_of_lt hL)]
      congr 1; dsimp only [E_f]; field_simp [hLne]
    have hD_eq : Real.sqrt (∫ s in (0 : ℝ)..L, (f' s) ^ 2) = Real.sqrt L * Real.sqrt D_f := by
      rw [← Real.sqrt_mul (le_of_lt hL)]
      congr 1; dsimp only [D_f]; field_simp [hLne]
    rw [hE_eq, hD_eq] at h1
    have hsqL : Real.sqrt L * Real.sqrt L = L := Real.mul_self_sqrt (le_of_lt hL)
    have hrew : Real.sqrt L * Real.sqrt E_f * (Real.sqrt L * Real.sqrt D_f) =
        L * Real.sqrt E_f * Real.sqrt D_f := by
      calc Real.sqrt L * Real.sqrt E_f * (Real.sqrt L * Real.sqrt D_f)
          = (Real.sqrt L * Real.sqrt L) * Real.sqrt E_f * Real.sqrt D_f := by ring
        _ = L * Real.sqrt E_f * Real.sqrt D_f := by rw [hsqL]
    linarith only [h1, hrew]
  refine ⟨hbern, hgreen, hca, ?_, ?_⟩
  · -- (b4) Strict coth-sharpening when E_f > 0
    intro hEf_pos
    have hDf_pos : 0 < D_f := by
      by_contra hle
      have hDf0 : D_f = 0 := le_antisymm (not_lt.mp hle) hDf_nn
      have hf0_all : ∀ s ∈ Set.Icc (0 : ℝ) L, f s = 0 := by
        intro s hs
        have hle0 := hca s hs
        rw [hDf0, Real.sqrt_zero, mul_zero] at hle0
        exact sq_eq_zero_iff.mp (le_antisymm hle0 (sq_nonneg _))
      have hE0 : (∫ s in (0 : ℝ)..L, (f s) ^ 2) = 0 := by
        have hcongr : Set.EqOn (fun s => (f s) ^ 2) (fun _ => (0 : ℝ)) (Set.uIcc 0 L) := by
          intro s hs; rw [Set.uIcc_of_le (le_of_lt hL)] at hs
          simp [hf0_all s hs]
        rw [intervalIntegral.integral_congr hcongr, intervalIntegral.integral_zero]
      have hEf0 : E_f = 0 := by dsimp only [E_f]; rw [hE0, mul_zero]
      linarith only [hEf_pos, hEf0]
    set κ : ℝ := Real.sqrt (D_f / E_f)
    have hκpos : 0 < κ := Real.sqrt_pos.mpr (div_pos hDf_pos hEf_pos)
    have hκne : κ ≠ 0 := ne_of_gt hκpos
    have hcb := (coth_sub_inv_bounds (x := κ * L / 2) (by positivity)).2
    have hinv_eq : 1 / (κ * L / 2) = 2 / (κ * L) := by field_simp [hκne, hLne]
    rw [hinv_eq] at hcb
    refine ⟨hDf_pos, hκpos, hcb, ?_⟩
    have hg := hgreen κ hκpos
    have hsplit_int : (∫ s in (0 : ℝ)..L, ((f' s) ^ 2 + κ ^ 2 * (f s) ^ 2)) =
        L * D_f + κ ^ 2 * (L * E_f) := by
      rw [intervalIntegral_add_contOn (le_of_lt hL) (by fun_prop) (by fun_prop),
        intervalIntegral.integral_const_mul]
      dsimp only [E_f, D_f]; field_simp [hLne]
    have hκsq : κ ^ 2 = D_f / E_f := Real.sq_sqrt (le_of_lt (div_pos hDf_pos hEf_pos))
    have hval_int : L * D_f + κ ^ 2 * (L * E_f) =
        2 * κ * (L * Real.sqrt E_f * Real.sqrt D_f) := by
      have hsqD : Real.sqrt D_f * Real.sqrt D_f = D_f := Real.mul_self_sqrt (le_of_lt hDf_pos)
      have hκ_eq : κ = Real.sqrt D_f / Real.sqrt E_f := Real.sqrt_div (le_of_lt hDf_pos) E_f
      have hsEne : Real.sqrt E_f ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hEf_pos)
      have hEfne : E_f ≠ 0 := ne_of_gt hEf_pos
      have hlhs : L * D_f + κ ^ 2 * (L * E_f) = 2 * L * D_f := by
        rw [hκsq]; field_simp [hEfne]; ring
      have hrhs : 2 * κ * (L * Real.sqrt E_f * Real.sqrt D_f) = 2 * L * D_f := by
        rw [hκ_eq]
        calc 2 * (Real.sqrt D_f / Real.sqrt E_f) * (L * Real.sqrt E_f * Real.sqrt D_f)
            = 2 * L * (Real.sqrt D_f * Real.sqrt D_f) * (Real.sqrt E_f / Real.sqrt E_f) := by ring
          _ = 2 * L * D_f * 1 := by rw [hsqD, div_self hsEne]
          _ = 2 * L * D_f := by ring
      rw [hlhs, hrhs]
    rw [hsplit_int, hval_int] at hg
    have hshne : Real.sinh (κ * L / 2) ≠ 0 := ne_of_gt (sinh_pos_m33 (by positivity))
    have hfac_eq :
        (Real.cosh (κ * L / 2) / (2 * κ * Real.sinh (κ * L / 2)) - 1 / (κ ^ 2 * L)) *
          (2 * κ * (L * Real.sqrt E_f * Real.sqrt D_f)) =
        (Real.cosh (κ * L / 2) / Real.sinh (κ * L / 2) - 2 / (κ * L)) *
          (L * Real.sqrt E_f * Real.sqrt D_f) := by
      field_simp [hκne, hLne, hshne]
    linarith only [hg, hfac_eq]
  · -- (b5) Odd-function 2× sharpening on [0, L/2]
    intro hf0 hfhalf hEhalf hDhalf θ_star hθ
    have hL2pos : 0 < L / 2 := by positivity
    have hftc1 : (f θ_star) ^ 2 = ∫ s in (0 : ℝ)..θ_star, 2 * f s * f' s := by
      have h := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := (0 : ℝ)) (b := θ_star)
        (f := fun s => (f s) ^ 2) (f' := fun s => 2 * f s * f' s)
        (fun s hs => by
          rw [Set.uIcc_of_le hθ.1] at hs
          have hd := (hf s (by rw [Set.uIcc_of_le (le_of_lt hL)]; exact ⟨hs.1, by linarith [hs.2, hθ.2]⟩)).pow 2
          refine hd.congr_deriv ?_; ring)
        (((continuousOn_const.mul (hcf.mono fun s hs => ⟨hs.1, by linarith [hs.2, hθ.2]⟩)).mul
          (hcf'.mono fun s hs => ⟨hs.1, by linarith [hs.2, hθ.2]⟩)).intervalIntegrable_of_Icc hθ.1)
      rw [hf0] at h; linarith only [h]
    have hftc2 : -((f θ_star) ^ 2) = ∫ s in θ_star..(L / 2), 2 * f s * f' s := by
      have h := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := θ_star) (b := L / 2)
        (f := fun s => (f s) ^ 2) (f' := fun s => 2 * f s * f' s)
        (fun s hs => by
          rw [Set.uIcc_of_le hθ.2] at hs
          have hd := (hf s (by rw [Set.uIcc_of_le (le_of_lt hL)]; exact ⟨le_trans hθ.1 hs.1, by linarith [hs.2]⟩)).pow 2
          refine hd.congr_deriv ?_; ring)
        (((continuousOn_const.mul (hcf.mono fun s hs => ⟨le_trans hθ.1 hs.1, by linarith [hs.2]⟩)).mul
          (hcf'.mono fun s hs => ⟨le_trans hθ.1 hs.1, by linarith [hs.2]⟩)).intervalIntegrable_of_Icc hθ.2)
      rw [hfhalf] at h; linarith only [h]
    have habs1 : (f θ_star) ^ 2 ≤ 2 * ∫ s in (0 : ℝ)..θ_star, |f s| * |f' s| := by
      have h1 : |∫ s in (0 : ℝ)..θ_star, 2 * f s * f' s| ≤ ∫ s in (0 : ℝ)..θ_star, |2 * f s * f' s| :=
        intervalIntegral.abs_integral_le_integral_abs hθ.1
      have heq : (fun s => |2 * f s * f' s|) = fun s => 2 * (|f s| * |f' s|) := by
        funext s; rw [abs_mul, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2)]; ring
      rw [heq, intervalIntegral.integral_const_mul, ← hftc1, abs_of_nonneg (sq_nonneg _)] at h1
      exact h1
    have habs2 : (f θ_star) ^ 2 ≤ 2 * ∫ s in θ_star..(L / 2), |f s| * |f' s| := by
      have h1 : |∫ s in θ_star..(L / 2), 2 * f s * f' s| ≤ ∫ s in θ_star..(L / 2), |2 * f s * f' s| :=
        intervalIntegral.abs_integral_le_integral_abs hθ.2
      have heq : (fun s => |2 * f s * f' s|) = fun s => 2 * (|f s| * |f' s|) := by
        funext s; rw [abs_mul, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2)]; ring
      rw [heq, intervalIntegral.integral_const_mul, ← hftc2, abs_neg, abs_of_nonneg (sq_nonneg _)] at h1
      exact h1
    have htot : (∫ s in (0 : ℝ)..(L / 2), |f s| * |f' s|) =
        (∫ s in (0 : ℝ)..θ_star, |f s| * |f' s|) + (∫ s in θ_star..(L / 2), |f s| * |f' s|) :=
      (intervalIntegral.integral_add_adjacent_intervals
        (((hcf.mono fun s hs => ⟨hs.1, by linarith [hs.2, hθ.2]⟩).abs.mul
          (hcf'.mono fun s hs => ⟨hs.1, by linarith [hs.2, hθ.2]⟩).abs).intervalIntegrable_of_Icc hθ.1)
        (((hcf.mono fun s hs => ⟨le_trans hθ.1 hs.1, by linarith [hs.2]⟩).abs.mul
          (hcf'.mono fun s hs => ⟨le_trans hθ.1 hs.1, by linarith [hs.2]⟩).abs).intervalIntegrable_of_Icc hθ.2)).symm
    have hhalf_ca : (f θ_star) ^ 2 ≤ ∫ s in (0 : ℝ)..(L / 2), |f s| * |f' s| := by
      linarith only [habs1, habs2, htot]
    have hcs := intervalIntegral_cauchy_schwarz (le_of_lt hL2pos)
      (hcf.mono fun s hs => ⟨hs.1, by linarith [hs.2]⟩).abs
      (hcf'.mono fun s hs => ⟨hs.1, by linarith [hs.2]⟩).abs
    have hsq1 : (fun s => |f s| ^ 2) = fun s => (f s) ^ 2 := by funext s; exact sq_abs (f s)
    have hsq2 : (fun s => |f' s| ^ 2) = fun s => (f' s) ^ 2 := by funext s; exact sq_abs (f' s)
    rw [hsq1, hsq2, hEhalf, hDhalf] at hcs
    have hI_nn : 0 ≤ ∫ s in (0 : ℝ)..(L / 2), |f s| * |f' s| :=
      intervalIntegral.integral_nonneg (le_of_lt hL2pos) fun s _ => mul_nonneg (abs_nonneg _) (abs_nonneg _)
    have hcs_sq : (∫ s in (0 : ℝ)..(L / 2), |f s| * |f' s|) ^ 2 ≤
        ((L / 2) * Real.sqrt E_f * Real.sqrt D_f) ^ 2 := by
      have hrhs : ((L / 2) * Real.sqrt E_f * Real.sqrt D_f) ^ 2 =
          ((1 / 2 : ℝ) * ∫ s in (0 : ℝ)..L, (f s) ^ 2) *
            ((1 / 2 : ℝ) * ∫ s in (0 : ℝ)..L, (f' s) ^ 2) := by
        rw [mul_pow, mul_pow, Real.sq_sqrt hEf_nn, Real.sq_sqrt hDf_nn]
        dsimp only [E_f, D_f]; field_simp [hLne]
      rw [hrhs]; exact hcs
    have hrhs_nn : 0 ≤ (L / 2) * Real.sqrt E_f * Real.sqrt D_f := by positivity
    have hle_sqrt : (∫ s in (0 : ℝ)..(L / 2), |f s| * |f' s|) ≤
        (L / 2) * Real.sqrt E_f * Real.sqrt D_f := by
      nlinarith only [hcs_sq, hI_nn, hrhs_nn]
    exact le_trans hhalf_ca hle_sqrt

private lemma thm81_part_b2 :
      (∀ L : ℝ, 0 < L →
        (bernoulliB2 L 0) ^ 2 =
          (L ^ 2 / 12) * ((1 / L) * (∫ s in (0 : ℝ)..L, (1 / 2 - s / L) ^ 2)) ∧
        (∀ α : ℝ, 0 < α →
          let G' : ℝ → ℝ := fun s => Real.sinh (α * (s - L / 2)) / (2 * Real.sinh (α * L / 2))
          (periodicGreen α L 0) ^ 2 =
            (Real.cosh (α * L / 2) / (2 * α * Real.sinh (α * L / 2)) - 1 / (α ^ 2 * L)) *
              (∫ s in (0 : ℝ)..L, ((G' s) ^ 2 + α ^ 2 * (periodicGreen α L s) ^ 2))) ∧
        Tendsto (fun α : ℝ =>
          let G' : ℝ → ℝ := fun s => Real.sinh (α * (s - L / 2)) / (2 * Real.sinh (α * L / 2))
          (periodicGreen α L 0) ^ 2 /
            (L * Real.sqrt ((1 / L) * ∫ s in (0 : ℝ)..L, (periodicGreen α L s) ^ 2) *
              Real.sqrt ((1 / L) * ∫ s in (0 : ℝ)..L, (G' s) ^ 2)))
          atTop (nhds 1)) := by
  intro L hL
  have hLne : L ≠ 0 := ne_of_gt hL
  refine ⟨?_, ?_, ?_⟩
  · rcases bernoulliB2_props hL with ⟨_, hB0, _, _, hBd⟩
    rw [hB0, hBd]; field_simp [hLne]
  · intro α hα
    dsimp only
    rcases periodicGreen_props hα hL with ⟨_, _, _, _, hG0, _, _, hGnorm, _⟩
    dsimp only at hGnorm
    rw [hGnorm, hG0]; ring
  · -- Asymptotic Carlson–Agmon sharpness: ratio along G_α → 1 as α → +∞
    have hlow_tend :
        Tendsto (fun α : ℝ =>
          Real.cosh (α * L / 2) / Real.sinh (α * L / 2) - 1 / (α * L / 2))
          atTop (nhds 1) :=
      coth_sub_inv_tendsto_one.comp
        (tendsto_id.atTop_mul_const (by positivity : (0 : ℝ) < L / 2) |>.congr fun α => by
          change α * (L / 2) = α * L / 2; ring)
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hlow_tend tendsto_const_nhds ?_ ?_
    · filter_upwards [eventually_gt_atTop (0 : ℝ)] with α hα
      set G := periodicGreen α L
      set G' : ℝ → ℝ := fun s => Real.sinh (α * (s - L / 2)) / (2 * Real.sinh (α * L / 2))
      rcases periodicGreen_props hα hL with ⟨hdG, _, hG'0, _, hG0, hGL, hintG, hGnorm, hG0pos⟩
      set A : ℝ := ∫ s in (0 : ℝ)..L, (G' s) ^ 2
      set B : ℝ := ∫ s in (0 : ℝ)..L, (G s) ^ 2
      have hcG : Continuous G := by dsimp only [G]; unfold periodicGreen; fun_prop
      have hcG' : Continuous G' := by dsimp only [G']; fun_prop
      have hA_nn : 0 ≤ A := intervalIntegral.integral_nonneg (le_of_lt hL) fun s _ => sq_nonneg _
      have hB_nn : 0 ≤ B := intervalIntegral.integral_nonneg (le_of_lt hL) fun s _ => sq_nonneg _
      have hB_pos : 0 < B :=
        intervalIntegral_pos_of_nonneg_of_pos hL ⟨le_refl 0, le_of_lt hL⟩
          (hcG.pow 2).continuousOn (fun s _ => sq_nonneg _) (pow_pos hG0pos 2)
      have hG'0_val : G' 0 = -(1 / 2) := hG'0
      have hA_pos : 0 < A :=
        intervalIntegral_pos_of_nonneg_of_pos hL ⟨le_refl 0, le_of_lt hL⟩
          (hcG'.pow 2).continuousOn (fun s _ => sq_nonneg _) (by rw [hG'0_val]; norm_num)
      have hsumAB : A + α ^ 2 * B = G 0 := by
        dsimp only [A, B]
        rw [← intervalIntegral.integral_const_mul,
          ← intervalIntegral_add_cont (by fun_prop) (by fun_prop)]
        exact hGnorm
      have hamgm : 2 * α * (Real.sqrt B * Real.sqrt A) ≤ G 0 := by
        have hsq : 0 ≤ (Real.sqrt A - α * Real.sqrt B) ^ 2 := sq_nonneg _
        rw [sub_sq, Real.sq_sqrt hA_nn, mul_pow, Real.sq_sqrt hB_nn] at hsq
        linarith only [hsq, hsumAB]
      have hden_eq : L * Real.sqrt ((1 / L) * B) * Real.sqrt ((1 / L) * A) =
          Real.sqrt B * Real.sqrt A := by
        rw [Real.sqrt_mul (by positivity : (0 : ℝ) ≤ 1 / L),
          Real.sqrt_mul (by positivity : (0 : ℝ) ≤ 1 / L)]
        have hsq1L : Real.sqrt (1 / L) * Real.sqrt (1 / L) = 1 / L :=
          Real.mul_self_sqrt (by positivity)
        have : L * (Real.sqrt (1 / L) * Real.sqrt B) * (Real.sqrt (1 / L) * Real.sqrt A) =
            L * (Real.sqrt (1 / L) * Real.sqrt (1 / L)) * (Real.sqrt B * Real.sqrt A) := by ring
        rw [this, hsq1L]; field_simp [hLne]
      have hden_pos : 0 < Real.sqrt B * Real.sqrt A :=
        mul_pos (Real.sqrt_pos.mpr hB_pos) (Real.sqrt_pos.mpr hA_pos)
      dsimp only
      rw [hden_eq, le_div_iff₀ hden_pos]
      have h2aG : 2 * α * G 0 =
          Real.cosh (α * L / 2) / Real.sinh (α * L / 2) - 1 / (α * L / 2) := by
        dsimp only [G]; rw [hG0]
        have hshne : Real.sinh (α * L / 2) ≠ 0 := ne_of_gt (sinh_pos_m33 (by positivity))
        field_simp [ne_of_gt hα, hLne, hshne]
      rw [← h2aG]
      nlinarith only [hamgm, hG0pos]
    · filter_upwards [eventually_gt_atTop (0 : ℝ)] with α hα
      set G := periodicGreen α L
      set G' : ℝ → ℝ := fun s => Real.sinh (α * (s - L / 2)) / (2 * Real.sinh (α * L / 2))
      rcases periodicGreen_props hα hL with ⟨hdG, _, hG'0, _, _, hGL, hintG, _, hG0pos⟩
      have hcG : Continuous G := by dsimp only [G]; unfold periodicGreen; fun_prop
      have hcG' : Continuous G' := by dsimp only [G']; fun_prop
      have hcaG := carlson_agmon_pointwise_Icc hL ⟨le_refl 0, le_of_lt hL⟩
        (fun s _ => hdG s) hcG'.continuousOn hGL.symm hintG
      set A : ℝ := ∫ s in (0 : ℝ)..L, (G' s) ^ 2
      set B : ℝ := ∫ s in (0 : ℝ)..L, (G s) ^ 2
      have hB_pos : 0 < B :=
        intervalIntegral_pos_of_nonneg_of_pos hL ⟨le_refl 0, le_of_lt hL⟩
          (hcG.pow 2).continuousOn (fun s _ => sq_nonneg _) (pow_pos hG0pos 2)
      have hG'0_val : G' 0 = -(1 / 2) := hG'0
      have hA_pos : 0 < A :=
        intervalIntegral_pos_of_nonneg_of_pos hL ⟨le_refl 0, le_of_lt hL⟩
          (hcG'.pow 2).continuousOn (fun s _ => sq_nonneg _) (by rw [hG'0_val]; norm_num)
      have hden_eq : L * Real.sqrt ((1 / L) * B) * Real.sqrt ((1 / L) * A) =
          Real.sqrt B * Real.sqrt A := by
        rw [Real.sqrt_mul (by positivity : (0 : ℝ) ≤ 1 / L),
          Real.sqrt_mul (by positivity : (0 : ℝ) ≤ 1 / L)]
        have hsq1L : Real.sqrt (1 / L) * Real.sqrt (1 / L) = 1 / L :=
          Real.mul_self_sqrt (by positivity)
        have : L * (Real.sqrt (1 / L) * Real.sqrt B) * (Real.sqrt (1 / L) * Real.sqrt A) =
            L * (Real.sqrt (1 / L) * Real.sqrt (1 / L)) * (Real.sqrt B * Real.sqrt A) := by ring
        rw [this, hsq1L]; field_simp [hLne]
      have hden_pos : 0 < Real.sqrt B * Real.sqrt A :=
        mul_pos (Real.sqrt_pos.mpr hB_pos) (Real.sqrt_pos.mpr hA_pos)
      dsimp only
      rw [hden_eq, div_le_one hden_pos]
      exact hcaG

private lemma thm81_part_c1 :
    (∀ (m₀ : ℕ) (r ν θ_star : ℝ) (ur ut uz dur dut duz : ℝ → ℝ),
        1 ≤ m₀ → 0 < r → 0 ≤ ν →
        let L : ℝ := 2 * Real.pi / (m₀ : ℝ)
        θ_star ∈ Set.Icc 0 L →
        (∀ s ∈ Set.uIcc 0 L, HasDerivAt ur (dur s) s ∧ HasDerivAt ut (dut s) s ∧ HasDerivAt uz (duz s) s) →
        ContinuousOn dur (Set.Icc 0 L) → ContinuousOn dut (Set.Icc 0 L) → ContinuousOn duz (Set.Icc 0 L) →
        ur 0 = ur L → ut 0 = ut L → uz 0 = uz L →
        (∫ s in (0 : ℝ)..L, ur s) = 0 → (∫ s in (0 : ℝ)..L, ut s) = 0 → (∫ s in (0 : ℝ)..L, uz s) = 0 →
        let E_avg : ℝ := (1 / L) * ∫ s in (0 : ℝ)..L, ((ur s) ^ 2 + (ut s) ^ 2 + (uz s) ^ 2)
        let D_grad : ℝ := (1 / L) * ∫ s in (0 : ℝ)..L, ((dur s) ^ 2 + (dut s) ^ 2 + (duz s) ^ 2)
        let D_cyl : ℝ := (1 / L) * ∫ s in (0 : ℝ)..L, cylAngDissIntegrand ur ut uz dur dut duz s
        0 < E_avg →
        let focSq : ℝ := ((ur θ_star) ^ 2 + (ut θ_star) ^ 2 + (uz θ_star) ^ 2) / E_avg
        Real.sqrt D_grad - Real.sqrt E_avg ≤ Real.sqrt D_cyl ∧
        (ν / r ^ 2) * (max 0 (((m₀ : ℝ) / (2 * Real.pi)) * focSq - 1)) ^ 2 * E_avg ≤
          (ν / r ^ 2) * D_cyl) := by
  intro m₀ r ν θ_star ur ut uz dur dut duz hm₀ hr hν L hθ hder
    hcdur hcdut hcduz hur_p hut_p huz_p hur_m hut_m huz_m E_avg D_grad D_cyl hEpos focSq
  have hmpos : (0 : ℝ) < (m₀ : ℝ) := by exact_mod_cast (lt_of_lt_of_le Nat.zero_lt_one hm₀)
  have hLpos : 0 < L := div_pos (by positivity) hmpos
  have hLne : L ≠ 0 := ne_of_gt hLpos
  have hcur : ContinuousOn ur (Set.Icc 0 L) := fun s hs =>
    (hder s (by rwa [Set.uIcc_of_le (le_of_lt hLpos)])).1.continuousAt.continuousWithinAt
  have hcut : ContinuousOn ut (Set.Icc 0 L) := fun s hs =>
    (hder s (by rwa [Set.uIcc_of_le (le_of_lt hLpos)])).2.1.continuousAt.continuousWithinAt
  have hcuz : ContinuousOn uz (Set.Icc 0 L) := fun s hs =>
    (hder s (by rwa [Set.uIcc_of_le (le_of_lt hLpos)])).2.2.continuousAt.continuousWithinAt
  -- Componentwise Carlson-Agmon
  have hcar := carlson_agmon_pointwise_Icc hLpos hθ (fun s hs => (hder s hs).1) hcdur hur_p hur_m
  have hcat := carlson_agmon_pointwise_Icc hLpos hθ (fun s hs => (hder s hs).2.1) hcdut hut_p hut_m
  have hcaz := carlson_agmon_pointwise_Icc hLpos hθ (fun s hs => (hder s hs).2.2) hcduz huz_p huz_m
  set Er := ∫ s in (0 : ℝ)..L, (ur s) ^ 2
  set Et := ∫ s in (0 : ℝ)..L, (ut s) ^ 2
  set Ez := ∫ s in (0 : ℝ)..L, (uz s) ^ 2
  set Dr := ∫ s in (0 : ℝ)..L, (dur s) ^ 2
  set Dt := ∫ s in (0 : ℝ)..L, (dut s) ^ 2
  set Dz := ∫ s in (0 : ℝ)..L, (duz s) ^ 2
  have hEr_nn : 0 ≤ Er := intervalIntegral.integral_nonneg (le_of_lt hLpos) fun s _ => sq_nonneg _
  have hEt_nn : 0 ≤ Et := intervalIntegral.integral_nonneg (le_of_lt hLpos) fun s _ => sq_nonneg _
  have hEz_nn : 0 ≤ Ez := intervalIntegral.integral_nonneg (le_of_lt hLpos) fun s _ => sq_nonneg _
  have hDr_nn : 0 ≤ Dr := intervalIntegral.integral_nonneg (le_of_lt hLpos) fun s _ => sq_nonneg _
  have hDt_nn : 0 ≤ Dt := intervalIntegral.integral_nonneg (le_of_lt hLpos) fun s _ => sq_nonneg _
  have hDz_nn : 0 ≤ Dz := intervalIntegral.integral_nonneg (le_of_lt hLpos) fun s _ => sq_nonneg _
  have hE_split : E_avg = (1 / L) * (Er + Et + Ez) := by
    dsimp only [E_avg, Er, Et, Ez]
    rw [intervalIntegral_add_contOn (le_of_lt hLpos) (by fun_prop) (by fun_prop),
      intervalIntegral_add_contOn (le_of_lt hLpos) (by fun_prop) (by fun_prop)]
  have hD_split : D_grad = (1 / L) * (Dr + Dt + Dz) := by
    dsimp only [D_grad, Dr, Dt, Dz]
    rw [intervalIntegral_add_contOn (le_of_lt hLpos) (by fun_prop) (by fun_prop),
      intervalIntegral_add_contOn (le_of_lt hLpos) (by fun_prop) (by fun_prop)]
  have hvec_ca : (ur θ_star) ^ 2 + (ut θ_star) ^ 2 + (uz θ_star) ^ 2 ≤
      L * Real.sqrt E_avg * Real.sqrt D_grad := by
    have hsum3 := sqrt_sum_three_cs hEr_nn hEt_nn hEz_nn hDr_nn hDt_nn hDz_nn
    have h1 : (ur θ_star) ^ 2 + (ut θ_star) ^ 2 + (uz θ_star) ^ 2 ≤
        Real.sqrt (Er + Et + Ez) * Real.sqrt (Dr + Dt + Dz) := by
      linarith only [hcar, hcat, hcaz, hsum3]
    have hE_eq : Real.sqrt (Er + Et + Ez) = Real.sqrt L * Real.sqrt E_avg := by
      rw [hE_split, ← Real.sqrt_mul (le_of_lt hLpos)]
      congr 1; field_simp [hLne]
    have hD_eq : Real.sqrt (Dr + Dt + Dz) = Real.sqrt L * Real.sqrt D_grad := by
      rw [hD_split, ← Real.sqrt_mul (le_of_lt hLpos)]
      congr 1; field_simp [hLne]
    rw [hE_eq, hD_eq] at h1
    have hsqL : Real.sqrt L * Real.sqrt L = L := Real.mul_self_sqrt (le_of_lt hLpos)
    have hrew : Real.sqrt L * Real.sqrt E_avg * (Real.sqrt L * Real.sqrt D_grad) =
        L * Real.sqrt E_avg * Real.sqrt D_grad := by
      calc Real.sqrt L * Real.sqrt E_avg * (Real.sqrt L * Real.sqrt D_grad)
          = (Real.sqrt L * Real.sqrt L) * Real.sqrt E_avg * Real.sqrt D_grad := by ring
        _ = L * Real.sqrt E_avg * Real.sqrt D_grad := by rw [hsqL]
    linarith only [h1, hrew]
  -- Reverse triangle inequality: √D_cyl ≥ √D_grad - √E_avg
  have hrev_tri : Real.sqrt D_grad - Real.sqrt E_avg ≤ Real.sqrt D_cyl := by
    set C1 : ℝ := ∫ s in (0 : ℝ)..L, dur s * ut s
    set C2 : ℝ := ∫ s in (0 : ℝ)..L, dut s * ur s
    have hcs1 := intervalIntegral_cauchy_schwarz (le_of_lt hLpos) hcdur hcut
    have hcs2 := intervalIntegral_cauchy_schwarz (le_of_lt hLpos) hcdut hcur
    have hDcyl_expand : D_cyl = D_grad + (1 / L) * (Er + Et) + (2 / L) * (C2 - C1) := by
      dsimp only [D_cyl, cylAngDissIntegrand]
      have hexp : (fun s => (dur s - ut s) ^ 2 + (dut s + ur s) ^ 2 + (duz s) ^ 2) =
          fun s => (((dur s) ^ 2 + (dut s) ^ 2 + (duz s) ^ 2) + ((ur s) ^ 2 + (ut s) ^ 2)) +
            (2 * (dut s * ur s) - 2 * (dur s * ut s)) := by
        funext s; ring
      have hrt : (∫ s in (0 : ℝ)..L, ((ur s) ^ 2 + (ut s) ^ 2)) = Er + Et :=
        intervalIntegral_add_contOn (le_of_lt hLpos) (by fun_prop) (by fun_prop)
      rw [hexp,
        intervalIntegral_add_contOn (le_of_lt hLpos) (by fun_prop) (by fun_prop),
        intervalIntegral_add_contOn (le_of_lt hLpos) (by fun_prop) (by fun_prop),
        hrt,
        intervalIntegral_sub_contOn (le_of_lt hLpos) (by fun_prop) (by fun_prop),
        intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul]
      dsimp only [D_grad, C1, C2]; ring
    have hDcyl_nn : 0 ≤ D_cyl := mul_nonneg (by positivity)
      (intervalIntegral.integral_nonneg (le_of_lt hLpos) fun s _ => by unfold cylAngDissIntegrand; positivity)
    -- Use |(1/L)(C2 - C1)| ≤ √D_grad * √((1/L)(Er + Et)) ≤ √D_grad * √E_avg
    have hC_ge : -((1 / L) * (C2 - C1)) ≤ Real.sqrt D_grad * Real.sqrt ((1 / L) * (Er + Et)) := by
      have h1 : |C1| ≤ Real.sqrt Dr * Real.sqrt Et := by
        rw [← Real.sqrt_mul hDr_nn]
        exact Real.le_sqrt_of_sq_le (by rw [sq_abs]; exact hcs1)
      have h2 : |C2| ≤ Real.sqrt Dt * Real.sqrt Er := by
        rw [← Real.sqrt_mul hDt_nn]
        exact Real.le_sqrt_of_sq_le (by rw [sq_abs]; exact hcs2)
      have hsq_b : (C2 - C1) ^ 2 ≤ (Dr + Dt + Dz) * (Er + Et) := by
        have habs : |C2 - C1| ≤ Real.sqrt Dt * Real.sqrt Er + Real.sqrt Dr * Real.sqrt Et := by
          have := abs_sub C2 C1; linarith only [this, h1, h2]
        have hcs2d : (Real.sqrt Dt * Real.sqrt Er + Real.sqrt Dr * Real.sqrt Et) ^ 2 ≤
            (Dt + Dr) * (Er + Et) := by
          have h := disc_cauchy_schwarz_three (Real.sqrt Dt) (Real.sqrt Dr) 0 (Real.sqrt Er) (Real.sqrt Et) 0
          rw [Real.sq_sqrt hDt_nn, Real.sq_sqrt hDr_nn, Real.sq_sqrt hEr_nn, Real.sq_sqrt hEt_nn] at h
          simpa using h
        have hsq : |C2 - C1| ^ 2 ≤ (Real.sqrt Dt * Real.sqrt Er + Real.sqrt Dr * Real.sqrt Et) ^ 2 := by
          nlinarith only [habs, abs_nonneg (C2 - C1)]
        rw [sq_abs] at hsq
        nlinarith only [hsq, hcs2d, hDz_nn, hEr_nn, hEt_nn]
      have hsq_scaled : ((1 / L) * (C2 - C1)) ^ 2 ≤ D_grad * ((1 / L) * (Er + Et)) := by
        have hrew : D_grad * ((1 / L) * (Er + Et)) = (1 / L) ^ 2 * ((Dr + Dt + Dz) * (Er + Et)) := by
          rw [hD_split]; ring
        rw [hrew, mul_pow]
        exact mul_le_mul_of_nonneg_left hsq_b (sq_nonneg _)
      have hDgrad_nn : 0 ≤ D_grad := by rw [hD_split]; positivity
      have habs_sc : |(1 / L) * (C2 - C1)| ≤ Real.sqrt D_grad * Real.sqrt ((1 / L) * (Er + Et)) := by
        rw [← Real.sqrt_mul hDgrad_nn]
        exact Real.le_sqrt_of_sq_le (by rw [sq_abs]; exact hsq_scaled)
      have hneg := neg_le_abs ((1 / L) * (C2 - C1))
      linarith only [hneg, habs_sc]
    have hDcyl_sq : (Real.sqrt D_grad - Real.sqrt ((1 / L) * (Er + Et))) ^ 2 ≤ D_cyl := by
      have hDgrad_nn : 0 ≤ D_grad := by rw [hD_split]; positivity
      have hErt_nn : 0 ≤ (1 / L) * (Er + Et) := by positivity
      have h2L : (2 / L) * (C2 - C1) = 2 * ((1 / L) * (C2 - C1)) := by ring
      rw [sub_sq, Real.sq_sqrt hDgrad_nn, Real.sq_sqrt hErt_nn, hDcyl_expand, h2L]
      linarith only [hC_ge]
    have hErt_le : Real.sqrt ((1 / L) * (Er + Et)) ≤ Real.sqrt E_avg := by
      apply Real.sqrt_le_sqrt
      rw [hE_split]
      exact mul_le_mul_of_nonneg_left (by linarith only [hEz_nn]) (by positivity)
    have hstep1 : Real.sqrt D_grad - Real.sqrt ((1 / L) * (Er + Et)) ≤ Real.sqrt D_cyl := by
      by_cases hnonneg : 0 ≤ Real.sqrt D_grad - Real.sqrt ((1 / L) * (Er + Et))
      · exact (Real.le_sqrt hnonneg hDcyl_nn).mpr hDcyl_sq
      · exact le_trans (le_of_lt (not_le.mp hnonneg)) (Real.sqrt_nonneg _)
    linarith only [hstep1, hErt_le]
  refine ⟨hrev_tri, ?_⟩
  -- Derive quartic tax from hvec_ca and hrev_tri
  have hDgrad_lb : ((m₀ : ℝ) / (2 * Real.pi)) * focSq * Real.sqrt E_avg ≤ Real.sqrt D_grad := by
    have h1 : focSq * E_avg ≤ L * Real.sqrt E_avg * Real.sqrt D_grad := by
      dsimp only [focSq]; rw [div_mul_cancel₀ _ (ne_of_gt hEpos)]; exact hvec_ca
    have hsqE : Real.sqrt E_avg * Real.sqrt E_avg = E_avg := Real.mul_self_sqrt (le_of_lt hEpos)
    have hErt_pos : 0 < Real.sqrt E_avg := Real.sqrt_pos.mpr hEpos
    have h2 : focSq * Real.sqrt E_avg ≤ L * Real.sqrt D_grad := by
      have h1' : focSq * Real.sqrt E_avg * Real.sqrt E_avg ≤ L * Real.sqrt D_grad * Real.sqrt E_avg := by
        calc focSq * Real.sqrt E_avg * Real.sqrt E_avg
            = focSq * (Real.sqrt E_avg * Real.sqrt E_avg) := by ring
          _ = focSq * E_avg := by rw [hsqE]
          _ ≤ L * Real.sqrt E_avg * Real.sqrt D_grad := h1
          _ = L * Real.sqrt D_grad * Real.sqrt E_avg := by ring
      exact le_of_mul_le_mul_right h1' hErt_pos
    have hdiv : (focSq / L) * Real.sqrt E_avg ≤ Real.sqrt D_grad := by
      rw [div_mul_eq_mul_div, div_le_iff₀ hLpos]; linarith only [h2]
    have hinvL : focSq / L = ((m₀ : ℝ) / (2 * Real.pi)) * focSq := by
      dsimp only [L]; field_simp [ne_of_gt hmpos, ne_of_gt Real.pi_pos]
    rwa [hinvL] at hdiv
  have hDcyl_lb : max 0 (((m₀ : ℝ) / (2 * Real.pi)) * focSq - 1) * Real.sqrt E_avg ≤ Real.sqrt D_cyl := by
    by_cases hpos : 0 ≤ ((m₀ : ℝ) / (2 * Real.pi)) * focSq - 1
    · rw [max_eq_right hpos]; linarith only [hrev_tri, hDgrad_lb]
    · rw [max_eq_left (le_of_lt (not_le.mp hpos)), zero_mul]; exact Real.sqrt_nonneg _
  have hDcyl_sq_lb : (max 0 (((m₀ : ℝ) / (2 * Real.pi)) * focSq - 1)) ^ 2 * E_avg ≤ D_cyl := by
    have hnn : 0 ≤ max 0 (((m₀ : ℝ) / (2 * Real.pi)) * focSq - 1) * Real.sqrt E_avg := by positivity
    have hsq := mul_self_le_mul_self hnn hDcyl_lb
    have hDcyl_nn : 0 ≤ D_cyl := mul_nonneg (by positivity)
      (intervalIntegral.integral_nonneg (le_of_lt hLpos) fun s _ => by unfold cylAngDissIntegrand; positivity)
    have hsqE : Real.sqrt E_avg * Real.sqrt E_avg = E_avg := Real.mul_self_sqrt (le_of_lt hEpos)
    have hsqD : Real.sqrt D_cyl * Real.sqrt D_cyl = D_cyl := Real.mul_self_sqrt hDcyl_nn
    nlinarith only [hsq, hsqE, hsqD]
  have hfac_nn : 0 ≤ ν / r ^ 2 := by positivity
  nlinarith only [hDcyl_sq_lb, hfac_nn]

private lemma thm81_part_c2 :
      (∀ (m₀ M : ℕ) (r ν θ_star : ℝ) (ar br at_ bt az bz : ℕ → ℝ),
        2 ≤ m₀ → 1 ≤ M → 0 < r → 0 ≤ ν →
        let L : ℝ := 2 * Real.pi / (m₀ : ℝ)
        θ_star ∈ Set.Icc 0 L →
        let ur := trigPoly m₀ M ar br
        let ut := trigPoly m₀ M at_ bt
        let uz := trigPoly m₀ M az bz
        let dur := trigPolyDeriv m₀ M ar br
        let dut := trigPolyDeriv m₀ M at_ bt
        let duz := trigPolyDeriv m₀ M az bz
        let E_avg : ℝ := (1 / L) * ∫ s in (0 : ℝ)..L, ((ur s) ^ 2 + (ut s) ^ 2 + (uz s) ^ 2)
        let D_cyl : ℝ := (1 / L) * ∫ s in (0 : ℝ)..L, cylAngDissIntegrand ur ut uz dur dut duz s
        0 < E_avg →
        let focSq : ℝ := ((ur θ_star) ^ 2 + (ut θ_star) ^ 2 + (uz θ_star) ^ 2) / E_avg
        (ν / r ^ 2) *
          max (((m₀ : ℝ) - 1) ^ 2)
            (max ((((m₀ : ℝ) - 1) ^ 2 / (4 * Real.pi ^ 2)) * focSq ^ 2)
              ((max 0 (((m₀ : ℝ) / (2 * Real.pi)) * focSq - 1)) ^ 2)) * E_avg ≤
          (ν / r ^ 2) * D_cyl) := by
  intro m₀ M r ν θ_star ar br at_ bt az bz hm₀ hM hr hν L hθ ur ut uz dur dut duz
    E_avg D_cyl hEpos focSq
  have hm1 : 1 ≤ m₀ := by omega
  have hmpos : (0 : ℝ) < (m₀ : ℝ) := by exact_mod_cast (lt_of_lt_of_le Nat.zero_lt_one hm1)
  have hm2 : (2 : ℝ) ≤ (m₀ : ℝ) := by exact_mod_cast hm₀
  have hLpos : 0 < L := div_pos (by positivity) hmpos
  have hLne : L ≠ 0 := ne_of_gt hLpos
  have hc_tp : ∀ (a b : ℕ → ℝ), Continuous (trigPoly m₀ M a b) := fun a b =>
    continuous_finsetSum _ fun k _ =>
      (continuous_const.mul (Real.continuous_cos.comp (continuous_const.mul continuous_id))).add
        (continuous_const.mul (Real.continuous_sin.comp (continuous_const.mul continuous_id)))
  have hc_dur : Continuous dur := by
    dsimp only [dur]; rw [trigPolyDeriv_eq_trigPoly]; exact hc_tp _ _
  have hc_dut : Continuous dut := by
    dsimp only [dut]; rw [trigPolyDeriv_eq_trigPoly]; exact hc_tp _ _
  have hc_duz : Continuous duz := by
    dsimp only [duz]; rw [trigPolyDeriv_eq_trigPoly]; exact hc_tp _ _
  have hcur : Continuous ur := hc_tp ar br
  have hcut : Continuous ut := hc_tp at_ bt
  have hcuz : Continuous uz := hc_tp az bz
  have hper_r : ur 0 = ur L := by
    have := trigPoly_periodic m₀ M ar br hm1 0; simpa [ur, L] using this.symm
  have hper_t : ut 0 = ut L := by
    have := trigPoly_periodic m₀ M at_ bt hm1 0; simpa [ut, L] using this.symm
  have hper_z : uz 0 = uz L := by
    have := trigPoly_periodic m₀ M az bz hm1 0; simpa [uz, L] using this.symm
  -- Exact mode-by-mode Parseval for E_avg, D_grad, and D_cyl
  have hE_eq : E_avg = (1 / 2 : ℝ) * ∑ k ∈ Finset.Icc 1 M,
      (ar k ^ 2 + br k ^ 2 + at_ k ^ 2 + bt k ^ 2 + az k ^ 2 + bz k ^ 2) := by
    dsimp only [E_avg]
    rw [intervalIntegral_add_cont (by fun_prop) (by fun_prop),
        intervalIntegral_add_cont (by fun_prop) (by fun_prop),
        mul_add, mul_add]
    have hr_p := integral_trigPoly_mul hm1 ar br ar br (M := M)
    have ht_p := integral_trigPoly_mul hm1 at_ bt at_ bt (M := M)
    have hz_p := integral_trigPoly_mul hm1 az bz az bz (M := M)
    have hsq_r : (fun s => (ur s) ^ 2) = fun s => ur s * ur s := by funext s; ring
    have hsq_t : (fun s => (ut s) ^ 2) = fun s => ut s * ut s := by funext s; ring
    have hsq_z : (fun s => (uz s) ^ 2) = fun s => uz s * uz s := by funext s; ring
    rw [hsq_r, hsq_t, hsq_z, hr_p, ht_p, hz_p]
    rw [← mul_add, ← mul_add, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
    congr 1; refine Finset.sum_congr rfl fun k _ => by ring
  set D_grad : ℝ := (1 / L) * ∫ s in (0 : ℝ)..L, ((dur s) ^ 2 + (dut s) ^ 2 + (duz s) ^ 2)
  have hDg_eq : D_grad = (1 / 2 : ℝ) * ∑ k ∈ Finset.Icc 1 M,
      ((k * m₀ : ℝ) ^ 2 * (ar k ^ 2 + br k ^ 2 + at_ k ^ 2 + bt k ^ 2 + az k ^ 2 + bz k ^ 2)) := by
    dsimp only [D_grad]
    rw [intervalIntegral_add_cont (by fun_prop) (by fun_prop),
        intervalIntegral_add_cont (by fun_prop) (by fun_prop),
        mul_add, mul_add]
    have hpr : (1 / L) * ∫ s in (0 : ℝ)..L, (dur s) ^ 2 =
        (1 / 2 : ℝ) * ∑ k ∈ Finset.Icc 1 M, (k * m₀ : ℝ) ^ 2 * (ar k ^ 2 + br k ^ 2) := by
      have hrew := trigPolyDeriv_eq_trigPoly m₀ M ar br
      have h := integral_trigPoly_mul hm1 (fun k => (k * m₀ : ℝ) * br k)
        (fun k => -((k * m₀ : ℝ) * ar k)) (fun k => (k * m₀ : ℝ) * br k)
        (fun k => -((k * m₀ : ℝ) * ar k)) (M := M)
      have hsq : (fun s => (dur s) ^ 2) =
          fun s => trigPoly m₀ M (fun k => (k * m₀ : ℝ) * br k) (fun k => -((k * m₀ : ℝ) * ar k)) s *
            trigPoly m₀ M (fun k => (k * m₀ : ℝ) * br k) (fun k => -((k * m₀ : ℝ) * ar k)) s := by
        funext s; dsimp only [dur]; rw [hrew]; ring
      rw [hsq, h]; congr 1; refine Finset.sum_congr rfl fun k _ => by ring
    have hpt : (1 / L) * ∫ s in (0 : ℝ)..L, (dut s) ^ 2 =
        (1 / 2 : ℝ) * ∑ k ∈ Finset.Icc 1 M, (k * m₀ : ℝ) ^ 2 * (at_ k ^ 2 + bt k ^ 2) := by
      have hrew := trigPolyDeriv_eq_trigPoly m₀ M at_ bt
      have h := integral_trigPoly_mul hm1 (fun k => (k * m₀ : ℝ) * bt k)
        (fun k => -((k * m₀ : ℝ) * at_ k)) (fun k => (k * m₀ : ℝ) * bt k)
        (fun k => -((k * m₀ : ℝ) * at_ k)) (M := M)
      have hsq : (fun s => (dut s) ^ 2) =
          fun s => trigPoly m₀ M (fun k => (k * m₀ : ℝ) * bt k) (fun k => -((k * m₀ : ℝ) * at_ k)) s *
            trigPoly m₀ M (fun k => (k * m₀ : ℝ) * bt k) (fun k => -((k * m₀ : ℝ) * at_ k)) s := by
        funext s; dsimp only [dut]; rw [hrew]; ring
      rw [hsq, h]; congr 1; refine Finset.sum_congr rfl fun k _ => by ring
    have hpz : (1 / L) * ∫ s in (0 : ℝ)..L, (duz s) ^ 2 =
        (1 / 2 : ℝ) * ∑ k ∈ Finset.Icc 1 M, (k * m₀ : ℝ) ^ 2 * (az k ^ 2 + bz k ^ 2) := by
      have hrew := trigPolyDeriv_eq_trigPoly m₀ M az bz
      have h := integral_trigPoly_mul hm1 (fun k => (k * m₀ : ℝ) * bz k)
        (fun k => -((k * m₀ : ℝ) * az k)) (fun k => (k * m₀ : ℝ) * bz k)
        (fun k => -((k * m₀ : ℝ) * az k)) (M := M)
      have hsq : (fun s => (duz s) ^ 2) =
          fun s => trigPoly m₀ M (fun k => (k * m₀ : ℝ) * bz k) (fun k => -((k * m₀ : ℝ) * az k)) s *
            trigPoly m₀ M (fun k => (k * m₀ : ℝ) * bz k) (fun k => -((k * m₀ : ℝ) * az k)) s := by
        funext s; dsimp only [duz]; rw [hrew]; ring
      rw [hsq, h]; congr 1; refine Finset.sum_congr rfl fun k _ => by ring
    rw [hpr, hpt, hpz, ← mul_add, ← mul_add, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
    congr 1; refine Finset.sum_congr rfl fun k _ => by ring
  have hDcyl_mode : D_cyl = (1 / 2 : ℝ) * ∑ k ∈ Finset.Icc 1 M,
      (((k * m₀ : ℝ) ^ 2 + 1) * (ar k ^ 2 + br k ^ 2 + at_ k ^ 2 + bt k ^ 2) +
        4 * (k * m₀ : ℝ) * (ar k * bt k - br k * at_ k) +
        (k * m₀ : ℝ) ^ 2 * (az k ^ 2 + bz k ^ 2)) := by
    dsimp only [D_cyl, cylAngDissIntegrand]
    have hexp : (fun s => (dur s - ut s) ^ 2 + (dut s + ur s) ^ 2 + (duz s) ^ 2) =
        fun s =>
          (((dur s) ^ 2 + (dut s) ^ 2 + (duz s) ^ 2) + ((ur s) ^ 2 + (ut s) ^ 2)) +
            (2 * (ur s * dut s) - 2 * (ut s * dur s)) := by
      funext s; ring
    have hrt_int : (∫ s in (0 : ℝ)..L, ((ur s) ^ 2 + (ut s) ^ 2)) =
        (∫ s in (0 : ℝ)..L, (ur s) ^ 2) + (∫ s in (0 : ℝ)..L, (ut s) ^ 2) :=
      intervalIntegral_add_cont (by fun_prop) (by fun_prop)
    rw [hexp,
      intervalIntegral_add_cont (by fun_prop) (by fun_prop),
      intervalIntegral_add_cont (by fun_prop) (by fun_prop),
      hrt_int,
      intervalIntegral_sub_cont (by fun_prop) (by fun_prop),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
      mul_add, mul_add, mul_add, mul_sub]
    have hcross1 : (1 / L) * (2 * ∫ s in (0 : ℝ)..L, ur s * dut s) =
        2 * ((1 / 2 : ℝ) * ∑ k ∈ Finset.Icc 1 M,
          (ar k * ((k * m₀ : ℝ) * bt k) + br k * -((k * m₀ : ℝ) * at_ k))) := by
      have hrew := trigPolyDeriv_eq_trigPoly m₀ M at_ bt
      have h := integral_trigPoly_mul hm1 ar br (fun k => (k * m₀ : ℝ) * bt k)
        (fun k => -((k * m₀ : ℝ) * at_ k)) (M := M)
      have heq : (fun s => ur s * dut s) =
          fun s => trigPoly m₀ M ar br s *
            trigPoly m₀ M (fun k => (k * m₀ : ℝ) * bt k) (fun k => -((k * m₀ : ℝ) * at_ k)) s := by
        funext s; dsimp only [ur, dut]; rw [hrew]
      rw [heq]
      calc (1 / L) * (2 * ∫ s in (0 : ℝ)..L,
              trigPoly m₀ M ar br s *
                trigPoly m₀ M (fun k => (k * m₀ : ℝ) * bt k) (fun k => -((k * m₀ : ℝ) * at_ k)) s)
          = 2 * ((1 / L) * ∫ s in (0 : ℝ)..L,
              trigPoly m₀ M ar br s *
                trigPoly m₀ M (fun k => (k * m₀ : ℝ) * bt k) (fun k => -((k * m₀ : ℝ) * at_ k)) s) := by ring
        _ = _ := by rw [h]
    have hcross2 : (1 / L) * (2 * ∫ s in (0 : ℝ)..L, ut s * dur s) =
        2 * ((1 / 2 : ℝ) * ∑ k ∈ Finset.Icc 1 M,
          (at_ k * ((k * m₀ : ℝ) * br k) + bt k * -((k * m₀ : ℝ) * ar k))) := by
      have hrew := trigPolyDeriv_eq_trigPoly m₀ M ar br
      have h := integral_trigPoly_mul hm1 at_ bt (fun k => (k * m₀ : ℝ) * br k)
        (fun k => -((k * m₀ : ℝ) * ar k)) (M := M)
      have heq : (fun s => ut s * dur s) =
          fun s => trigPoly m₀ M at_ bt s *
            trigPoly m₀ M (fun k => (k * m₀ : ℝ) * br k) (fun k => -((k * m₀ : ℝ) * ar k)) s := by
        funext s; dsimp only [ut, dur]; rw [hrew]
      rw [heq]
      calc (1 / L) * (2 * ∫ s in (0 : ℝ)..L,
              trigPoly m₀ M at_ bt s *
                trigPoly m₀ M (fun k => (k * m₀ : ℝ) * br k) (fun k => -((k * m₀ : ℝ) * ar k)) s)
          = 2 * ((1 / L) * ∫ s in (0 : ℝ)..L,
              trigPoly m₀ M at_ bt s *
                trigPoly m₀ M (fun k => (k * m₀ : ℝ) * br k) (fun k => -((k * m₀ : ℝ) * ar k)) s) := by ring
        _ = _ := by rw [h]
    have hr_p : (1 / L) * ∫ s in (0 : ℝ)..L, (ur s) ^ 2 =
        (1 / 2 : ℝ) * ∑ k ∈ Finset.Icc 1 M, (ar k ^ 2 + br k ^ 2) := by
      have h := integral_trigPoly_mul hm1 ar br ar br (M := M)
      have hsq : (fun s => (ur s) ^ 2) = fun s => ur s * ur s := by funext s; ring
      rw [hsq, h]; congr 1; refine Finset.sum_congr rfl fun k _ => by ring
    have ht_p : (1 / L) * ∫ s in (0 : ℝ)..L, (ut s) ^ 2 =
        (1 / 2 : ℝ) * ∑ k ∈ Finset.Icc 1 M, (at_ k ^ 2 + bt k ^ 2) := by
      have h := integral_trigPoly_mul hm1 at_ bt at_ bt (M := M)
      have hsq : (fun s => (ut s) ^ 2) = fun s => ut s * ut s := by funext s; ring
      rw [hsq, h]; congr 1; refine Finset.sum_congr rfl fun k _ => by ring
    have hDg_ref : (1 / L) * ∫ s in (0 : ℝ)..L, ((dur s) ^ 2 + (dut s) ^ 2 + (duz s) ^ 2) = D_grad := rfl
    rw [hDg_ref, hDg_eq, hr_p, ht_p, hcross1, hcross2]
    have hcomb :
        (1 / 2 : ℝ) * (∑ k ∈ Finset.Icc 1 M,
          (k * m₀ : ℝ) ^ 2 * (ar k ^ 2 + br k ^ 2 + at_ k ^ 2 + bt k ^ 2 + az k ^ 2 + bz k ^ 2)) +
        ((1 / 2 : ℝ) * (∑ k ∈ Finset.Icc 1 M, (ar k ^ 2 + br k ^ 2)) +
          (1 / 2 : ℝ) * (∑ k ∈ Finset.Icc 1 M, (at_ k ^ 2 + bt k ^ 2))) +
        (2 * ((1 / 2 : ℝ) * ∑ k ∈ Finset.Icc 1 M,
          (ar k * ((k * m₀ : ℝ) * bt k) + br k * -((k * m₀ : ℝ) * at_ k))) -
          2 * ((1 / 2 : ℝ) * ∑ k ∈ Finset.Icc 1 M,
          (at_ k * ((k * m₀ : ℝ) * br k) + bt k * -((k * m₀ : ℝ) * ar k)))) =
        (1 / 2 : ℝ) * ∑ k ∈ Finset.Icc 1 M,
          (((k * m₀ : ℝ) ^ 2 + 1) * (ar k ^ 2 + br k ^ 2 + at_ k ^ 2 + bt k ^ 2) +
            4 * (k * m₀ : ℝ) * (ar k * bt k - br k * at_ k) +
            (k * m₀ : ℝ) ^ 2 * (az k ^ 2 + bz k ^ 2)) := by
      have h1 : ∀ f₁ f₂ : ℕ → ℝ,
          (1 / 2 : ℝ) * ∑ k ∈ Finset.Icc 1 M, f₁ k + (1 / 2 : ℝ) * ∑ k ∈ Finset.Icc 1 M, f₂ k =
          (1 / 2 : ℝ) * ∑ k ∈ Finset.Icc 1 M, (f₁ k + f₂ k) := fun f₁ f₂ => by
        rw [← mul_add, ← Finset.sum_add_distrib]
      have h2 : ∀ f₁ f₂ : ℕ → ℝ,
          2 * ((1 / 2 : ℝ) * ∑ k ∈ Finset.Icc 1 M, f₁ k) -
            2 * ((1 / 2 : ℝ) * ∑ k ∈ Finset.Icc 1 M, f₂ k) =
          (1 / 2 : ℝ) * ∑ k ∈ Finset.Icc 1 M, (2 * f₁ k - 2 * f₂ k) := fun f₁ f₂ => by
        have hmul : (1 / 2 : ℝ) * ∑ k ∈ Finset.Icc 1 M, (2 * f₁ k - 2 * f₂ k) =
            ∑ k ∈ Finset.Icc 1 M, (f₁ k - f₂ k) := by
          rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun k _ => by ring
        rw [hmul, Finset.sum_sub_distrib]; ring
      rw [h1, h1, h2, h1]
      congr 1; refine Finset.sum_congr rfl fun k _ => by ring
    exact hcomb
  -- Mode-by-mode inequalities:
  -- (1) D_cyl ≥ (m₀ - 1)^2 * E_avg
  have hb1 : ((m₀ : ℝ) - 1) ^ 2 * E_avg ≤ D_cyl := by
    rw [hE_eq, hDcyl_mode]
    have hsum : ((m₀ : ℝ) - 1) ^ 2 * (∑ k ∈ Finset.Icc 1 M,
        (ar k ^ 2 + br k ^ 2 + at_ k ^ 2 + bt k ^ 2 + az k ^ 2 + bz k ^ 2)) ≤
        ∑ k ∈ Finset.Icc 1 M,
          (((k * m₀ : ℝ) ^ 2 + 1) * (ar k ^ 2 + br k ^ 2 + at_ k ^ 2 + bt k ^ 2) +
            4 * (k * m₀ : ℝ) * (ar k * bt k - br k * at_ k) +
            (k * m₀ : ℝ) ^ 2 * (az k ^ 2 + bz k ^ 2)) := by
      rw [Finset.mul_sum]
      refine Finset.sum_le_sum fun k hk => ?_
      have hk1 : (1 : ℝ) ≤ (k : ℝ) := by exact_mod_cast (Finset.mem_Icc.mp hk).1
      have hkm : (m₀ : ℝ) ≤ (k * m₀ : ℝ) := by nlinarith only [hk1, hmpos]
      have hkm_sq : ((m₀ : ℝ) - 1) ^ 2 ≤ ((k * m₀ : ℝ) - 1) ^ 2 := by nlinarith only [hkm, hm2]
      have hkm_sq2 : ((m₀ : ℝ) - 1) ^ 2 ≤ (k * m₀ : ℝ) ^ 2 := by nlinarith only [hkm, hm2]
      have hid : ((k * m₀ : ℝ) ^ 2 + 1) * (ar k ^ 2 + br k ^ 2 + at_ k ^ 2 + bt k ^ 2) +
          4 * (k * m₀ : ℝ) * (ar k * bt k - br k * at_ k) =
          ((k * m₀ : ℝ) - 1) ^ 2 * (ar k ^ 2 + br k ^ 2 + at_ k ^ 2 + bt k ^ 2) +
            2 * (k * m₀ : ℝ) * ((ar k + bt k) ^ 2 + (br k - at_ k) ^ 2) := by ring
      rw [hid]
      have ht1 : ((m₀ : ℝ) - 1) ^ 2 * (ar k ^ 2 + br k ^ 2 + at_ k ^ 2 + bt k ^ 2) ≤
          ((k * m₀ : ℝ) - 1) ^ 2 * (ar k ^ 2 + br k ^ 2 + at_ k ^ 2 + bt k ^ 2) :=
        mul_le_mul_of_nonneg_right hkm_sq (by positivity)
      have ht2 : ((m₀ : ℝ) - 1) ^ 2 * (az k ^ 2 + bz k ^ 2) ≤
          (k * m₀ : ℝ) ^ 2 * (az k ^ 2 + bz k ^ 2) :=
        mul_le_mul_of_nonneg_right hkm_sq2 (by positivity)
      have ht3 : 0 ≤ 2 * (k * m₀ : ℝ) * ((ar k + bt k) ^ 2 + (br k - at_ k) ^ 2) := by positivity
      linarith only [ht1, ht2, ht3]
    nlinarith only [hsum]
  -- (2) D_cyl ≥ ((m₀ - 1) / m₀)^2 * D_grad
  have hDcyl_ge_Dg : (((m₀ : ℝ) - 1) / (m₀ : ℝ)) ^ 2 * D_grad ≤ D_cyl := by
    rw [hDg_eq, hDcyl_mode]
    have hsum : (((m₀ : ℝ) - 1) / (m₀ : ℝ)) ^ 2 *
        (∑ k ∈ Finset.Icc 1 M,
          (k * m₀ : ℝ) ^ 2 * (ar k ^ 2 + br k ^ 2 + at_ k ^ 2 + bt k ^ 2 + az k ^ 2 + bz k ^ 2)) ≤
        ∑ k ∈ Finset.Icc 1 M,
          (((k * m₀ : ℝ) ^ 2 + 1) * (ar k ^ 2 + br k ^ 2 + at_ k ^ 2 + bt k ^ 2) +
            4 * (k * m₀ : ℝ) * (ar k * bt k - br k * at_ k) +
            (k * m₀ : ℝ) ^ 2 * (az k ^ 2 + bz k ^ 2)) := by
      rw [Finset.mul_sum]
      refine Finset.sum_le_sum fun k hk => ?_
      have hk1 : (1 : ℝ) ≤ (k : ℝ) := by exact_mod_cast (Finset.mem_Icc.mp hk).1
      have hcoef1 : (((m₀ : ℝ) - 1) / (m₀ : ℝ)) ^ 2 * (k * m₀ : ℝ) ^ 2 ≤ ((k * m₀ : ℝ) - 1) ^ 2 := by
        have h1 : (((m₀ : ℝ) - 1) / (m₀ : ℝ)) * (k * m₀ : ℝ) = (k : ℝ) * ((m₀ : ℝ) - 1) := by
          field_simp [ne_of_gt hmpos]
        have h2 : (((m₀ : ℝ) - 1) / (m₀ : ℝ)) ^ 2 * (k * m₀ : ℝ) ^ 2 =
            ((k : ℝ) * ((m₀ : ℝ) - 1)) ^ 2 := by
          rw [← mul_pow, h1]
        rw [h2]
        have h3 : (k : ℝ) * ((m₀ : ℝ) - 1) ≤ (k * m₀ : ℝ) - 1 := by nlinarith only [hk1]
        have h4 : 0 ≤ (k : ℝ) * ((m₀ : ℝ) - 1) := by nlinarith only [hk1, hm2]
        nlinarith only [h3, h4]
      have hcoef2 : (((m₀ : ℝ) - 1) / (m₀ : ℝ)) ^ 2 * (k * m₀ : ℝ) ^ 2 ≤ (k * m₀ : ℝ) ^ 2 := by
        have hlt1 : (((m₀ : ℝ) - 1) / (m₀ : ℝ)) ^ 2 ≤ 1 := by
          rw [div_pow, div_le_one (pow_pos hmpos 2)]
          nlinarith only [hm2]
        nlinarith [hlt1, sq_nonneg (k * m₀ : ℝ)]
      have hid : ((k * m₀ : ℝ) ^ 2 + 1) * (ar k ^ 2 + br k ^ 2 + at_ k ^ 2 + bt k ^ 2) +
          4 * (k * m₀ : ℝ) * (ar k * bt k - br k * at_ k) =
          ((k * m₀ : ℝ) - 1) ^ 2 * (ar k ^ 2 + br k ^ 2 + at_ k ^ 2 + bt k ^ 2) +
            2 * (k * m₀ : ℝ) * ((ar k + bt k) ^ 2 + (br k - at_ k) ^ 2) := by ring
      rw [hid]
      have ht1 : ((((m₀ : ℝ) - 1) / (m₀ : ℝ)) ^ 2 * (k * m₀ : ℝ) ^ 2) *
          (ar k ^ 2 + br k ^ 2 + at_ k ^ 2 + bt k ^ 2) ≤
          ((k * m₀ : ℝ) - 1) ^ 2 * (ar k ^ 2 + br k ^ 2 + at_ k ^ 2 + bt k ^ 2) :=
        mul_le_mul_of_nonneg_right hcoef1 (by positivity)
      have ht2 : ((((m₀ : ℝ) - 1) / (m₀ : ℝ)) ^ 2 * (k * m₀ : ℝ) ^ 2) *
          (az k ^ 2 + bz k ^ 2) ≤
          (k * m₀ : ℝ) ^ 2 * (az k ^ 2 + bz k ^ 2) :=
        mul_le_mul_of_nonneg_right hcoef2 (by positivity)
      have ht3 : 0 ≤ 2 * (k * m₀ : ℝ) * ((ar k + bt k) ^ 2 + (br k - at_ k) ^ 2) := by positivity
      linarith only [ht1, ht2, ht3]
    nlinarith only [hsum]
  -- Combine with Carlson-Agmon to get Branch 2: ((m₀-1)^2 / (4π^2)) * focSq^2 * E_avg ≤ D_cyl
  have hcar := carlson_agmon_pointwise_Icc hLpos hθ (fun s _ => hasDerivAt_trigPoly m₀ M ar br s)
    hc_dur.continuousOn hper_r (integral_trigPoly_zero hm1 ar br)
  have hcat := carlson_agmon_pointwise_Icc hLpos hθ (fun s _ => hasDerivAt_trigPoly m₀ M at_ bt s)
    hc_dut.continuousOn hper_t (integral_trigPoly_zero hm1 at_ bt)
  have hcaz := carlson_agmon_pointwise_Icc hLpos hθ (fun s _ => hasDerivAt_trigPoly m₀ M az bz s)
    hc_duz.continuousOn hper_z (integral_trigPoly_zero hm1 az bz)
  have hvec_ca : (ur θ_star) ^ 2 + (ut θ_star) ^ 2 + (uz θ_star) ^ 2 ≤
      L * Real.sqrt E_avg * Real.sqrt D_grad := by
    set Er := ∫ s in (0 : ℝ)..L, (ur s) ^ 2
    set Et := ∫ s in (0 : ℝ)..L, (ut s) ^ 2
    set Ez := ∫ s in (0 : ℝ)..L, (uz s) ^ 2
    set Dr := ∫ s in (0 : ℝ)..L, (dur s) ^ 2
    set Dt := ∫ s in (0 : ℝ)..L, (dut s) ^ 2
    set Dz := ∫ s in (0 : ℝ)..L, (duz s) ^ 2
    have hEr_nn : 0 ≤ Er := intervalIntegral.integral_nonneg (le_of_lt hLpos) fun s _ => sq_nonneg _
    have hEt_nn : 0 ≤ Et := intervalIntegral.integral_nonneg (le_of_lt hLpos) fun s _ => sq_nonneg _
    have hEz_nn : 0 ≤ Ez := intervalIntegral.integral_nonneg (le_of_lt hLpos) fun s _ => sq_nonneg _
    have hDr_nn : 0 ≤ Dr := intervalIntegral.integral_nonneg (le_of_lt hLpos) fun s _ => sq_nonneg _
    have hDt_nn : 0 ≤ Dt := intervalIntegral.integral_nonneg (le_of_lt hLpos) fun s _ => sq_nonneg _
    have hDz_nn : 0 ≤ Dz := intervalIntegral.integral_nonneg (le_of_lt hLpos) fun s _ => sq_nonneg _
    have hsum3 := sqrt_sum_three_cs hEr_nn hEt_nn hEz_nn hDr_nn hDt_nn hDz_nn
    have h1 : (ur θ_star) ^ 2 + (ut θ_star) ^ 2 + (uz θ_star) ^ 2 ≤
        Real.sqrt (Er + Et + Ez) * Real.sqrt (Dr + Dt + Dz) := by
      linarith only [hcar, hcat, hcaz, hsum3]
    have hE_sp : E_avg = (1 / L) * (Er + Et + Ez) := by
      dsimp only [E_avg, Er, Et, Ez]
      rw [intervalIntegral_add_cont (by fun_prop) (by fun_prop),
          intervalIntegral_add_cont (by fun_prop) (by fun_prop)]
    have hD_sp : D_grad = (1 / L) * (Dr + Dt + Dz) := by
      dsimp only [D_grad, Dr, Dt, Dz]
      rw [intervalIntegral_add_cont (by fun_prop) (by fun_prop),
          intervalIntegral_add_cont (by fun_prop) (by fun_prop)]
    have hE_eq : Real.sqrt (Er + Et + Ez) = Real.sqrt L * Real.sqrt E_avg := by
      rw [hE_sp, ← Real.sqrt_mul (le_of_lt hLpos)]; congr 1; field_simp [hLne]
    have hD_eq : Real.sqrt (Dr + Dt + Dz) = Real.sqrt L * Real.sqrt D_grad := by
      rw [hD_sp, ← Real.sqrt_mul (le_of_lt hLpos)]; congr 1; field_simp [hLne]
    rw [hE_eq, hD_eq] at h1
    have hsqL : Real.sqrt L * Real.sqrt L = L := Real.mul_self_sqrt (le_of_lt hLpos)
    have hrew : Real.sqrt L * Real.sqrt E_avg * (Real.sqrt L * Real.sqrt D_grad) =
        L * Real.sqrt E_avg * Real.sqrt D_grad := by
      calc Real.sqrt L * Real.sqrt E_avg * (Real.sqrt L * Real.sqrt D_grad)
          = (Real.sqrt L * Real.sqrt L) * Real.sqrt E_avg * Real.sqrt D_grad := by ring
        _ = L * Real.sqrt E_avg * Real.sqrt D_grad := by rw [hsqL]
    linarith only [h1, hrew]
  have hDg_nn : 0 ≤ D_grad := mul_nonneg (by positivity)
    (intervalIntegral.integral_nonneg (le_of_lt hLpos) fun s _ => by positivity)
  have hDg_lb : (((m₀ : ℝ) / (2 * Real.pi)) * focSq) ^ 2 * E_avg ≤ D_grad := by
    have h1 : focSq * E_avg ≤ L * Real.sqrt E_avg * Real.sqrt D_grad := by
      dsimp only [focSq]; rw [div_mul_cancel₀ _ (ne_of_gt hEpos)]; exact hvec_ca
    have hnn : 0 ≤ focSq * E_avg := by
      dsimp only [focSq]; rw [div_mul_cancel₀ _ (ne_of_gt hEpos)]; positivity
    have hsq := mul_self_le_mul_self hnn h1
    have hsqE : Real.sqrt E_avg * Real.sqrt E_avg = E_avg := Real.mul_self_sqrt (le_of_lt hEpos)
    have hsqD : Real.sqrt D_grad * Real.sqrt D_grad = D_grad := Real.mul_self_sqrt hDg_nn
    have h2 : focSq ^ 2 * E_avg ≤ L ^ 2 * D_grad := by
      have h3 : (focSq * E_avg) ^ 2 ≤ L ^ 2 * E_avg * D_grad := by
        have hrhs_eq : (L * Real.sqrt E_avg * Real.sqrt D_grad) * (L * Real.sqrt E_avg * Real.sqrt D_grad) =
            L ^ 2 * E_avg * D_grad := by
          calc (L * Real.sqrt E_avg * Real.sqrt D_grad) * (L * Real.sqrt E_avg * Real.sqrt D_grad)
              = L ^ 2 * (Real.sqrt E_avg * Real.sqrt E_avg) * (Real.sqrt D_grad * Real.sqrt D_grad) := by ring
            _ = L ^ 2 * E_avg * D_grad := by rw [hsqE, hsqD]
        linarith only [hsq, hrhs_eq]
      nlinarith only [h3, hEpos]
    have hrew : (((m₀ : ℝ) / (2 * Real.pi)) * focSq) ^ 2 * E_avg = (focSq ^ 2 * E_avg) / L ^ 2 := by
      dsimp only [L]; field_simp [ne_of_gt hmpos, ne_of_gt Real.pi_pos]
    rw [hrew, div_le_iff₀ (pow_pos hLpos 2)]
    linarith only [h2]
  have hb2 : ((((m₀ : ℝ) - 1) ^ 2 / (4 * Real.pi ^ 2)) * focSq ^ 2) * E_avg ≤ D_cyl := by
    have hcomb : (((m₀ : ℝ) - 1) / (m₀ : ℝ)) ^ 2 * ((((m₀ : ℝ) / (2 * Real.pi)) * focSq) ^ 2 * E_avg) ≤ D_cyl :=
      le_trans (mul_le_mul_of_nonneg_left hDg_lb (sq_nonneg _)) hDcyl_ge_Dg
    have hrew : (((m₀ : ℝ) - 1) / (m₀ : ℝ)) ^ 2 * ((((m₀ : ℝ) / (2 * Real.pi)) * focSq) ^ 2 * E_avg) =
        ((((m₀ : ℝ) - 1) ^ 2 / (4 * Real.pi ^ 2)) * focSq ^ 2) * E_avg := by
      field_simp [ne_of_gt hmpos, ne_of_gt Real.pi_pos]; ring
    linarith only [hcomb, hrew]
  -- Branch 3: (max 0 (m₀/(2π) * focSq - 1))^2 * E_avg ≤ D_cyl (via thm81_part_c1)
  have hb3 : (max 0 (((m₀ : ℝ) / (2 * Real.pi)) * focSq - 1)) ^ 2 * E_avg ≤ D_cyl := by
    have hc1 := (thm81_part_c1 m₀ 1 1 θ_star ur ut uz dur dut duz hm1 (by norm_num) (by norm_num)
      hθ (fun s _ => ⟨hasDerivAt_trigPoly m₀ M ar br s, hasDerivAt_trigPoly m₀ M at_ bt s,
        hasDerivAt_trigPoly m₀ M az bz s⟩)
      hc_dur.continuousOn hc_dut.continuousOn hc_duz.continuousOn
      hper_r hper_t hper_z
      (integral_trigPoly_zero hm1 ar br) (integral_trigPoly_zero hm1 at_ bt)
      (integral_trigPoly_zero hm1 az bz) hEpos).2
    simpa only [one_pow, div_one, one_mul] using hc1
  have hmax_le :
      max (((m₀ : ℝ) - 1) ^ 2)
        (max ((((m₀ : ℝ) - 1) ^ 2 / (4 * Real.pi ^ 2)) * focSq ^ 2)
          ((max 0 (((m₀ : ℝ) / (2 * Real.pi)) * focSq - 1)) ^ 2)) * E_avg ≤ D_cyl := by
    rw [max_mul_of_nonneg _ _ (le_of_lt hEpos), max_mul_of_nonneg _ _ (le_of_lt hEpos)]
    exact max_le hb1 (max_le hb2 hb3)
  have hfac_nn : 0 ≤ ν / r ^ 2 := by positivity
  nlinarith only [hmax_le, hfac_nn]

private lemma thm81_part_d :
    (∀ (r₀ ν : ℝ), 0 < r₀ → 0 < ν →
      let ell : ℕ → ℝ := fun n => (1 / 16 : ℝ) ^ n
      let U : ℕ → ℝ := fun n => (32 : ℝ) ^ n
      let dt : ℕ → ℝ := fun n => ell n / U n
      let E : ℕ → ℝ := fun n => (U n) ^ 2 * (ell n) ^ 3
      let D : ℕ → ℝ := fun n => ν * (U n) ^ 2 * ell n
      let focSq : ℕ → ℝ := fun n => r₀ / ell n
      Tendsto U atTop atTop ∧
      Tendsto focSq atTop atTop ∧
      (∀ n : ℕ, D n / ((ν / r₀ ^ 2) * E n) = (focSq n) ^ 2) ∧
      Summable dt ∧ (∑' n : ℕ, dt n) = 512 / 511 ∧
      Summable E ∧ (∑' n : ℕ, E n) = 4 / 3 ∧
      Summable (fun n => D n * dt n) ∧ (∑' n : ℕ, D n * dt n) = (8 / 7 : ℝ) * ν) := by
  intro r₀ ν hr₀ hν ell U dt E D focSq
  have hr₀ne : r₀ ≠ 0 := ne_of_gt hr₀
  have hνne : ν ≠ 0 := ne_of_gt hν
  have hU_tend : Tendsto U atTop atTop :=
    tendsto_pow_atTop_atTop_of_one_lt (by norm_num : (1 : ℝ) < 32)
  have hfoc_eq : focSq = fun n : ℕ => r₀ * (16 : ℝ) ^ n := by
    funext n; dsimp only [focSq, ell]
    rw [one_div_pow, div_div_eq_mul_div, div_one]
  have hfoc_tend : Tendsto focSq atTop atTop := by
    rw [hfoc_eq]
    exact (tendsto_pow_atTop_atTop_of_one_lt (by norm_num : (1 : ℝ) < 16)).const_mul_atTop hr₀
  have hdt_eq : dt = fun n : ℕ => (1 / 512 : ℝ) ^ n := by
    funext n; dsimp only [dt, ell, U]
    rw [← div_pow]; norm_num
  have hE_eq : E = fun n : ℕ => (1 / 4 : ℝ) ^ n := by
    funext n; dsimp only [E, ell, U]
    have h1 : ((32 : ℝ) ^ n) ^ 2 = (1024 : ℝ) ^ n := by
      rw [← pow_mul, mul_comm, pow_mul]; norm_num
    have h2 : ((1 / 16 : ℝ) ^ n) ^ 3 = (1 / 4096 : ℝ) ^ n := by
      rw [← pow_mul, mul_comm, pow_mul]; norm_num
    rw [h1, h2, ← mul_pow]; norm_num
  have hDdt_eq : (fun n => D n * dt n) = fun n : ℕ => ν * (1 / 8 : ℝ) ^ n := by
    funext n; dsimp only [D, dt, ell, U]
    have hU2 : ((32 : ℝ) ^ n) ^ 2 / (32 : ℝ) ^ n = (32 : ℝ) ^ n := by
      have hne : (32 : ℝ) ^ n ≠ 0 := pow_ne_zero n (by norm_num)
      field_simp [hne]
    have hl2 : ((1 / 16 : ℝ) ^ n) * ((1 / 16 : ℝ) ^ n) = (1 / 256 : ℝ) ^ n := by
      rw [← mul_pow]; norm_num
    calc ν * ((32 : ℝ) ^ n) ^ 2 * (1 / 16 : ℝ) ^ n * ((1 / 16 : ℝ) ^ n / (32 : ℝ) ^ n)
        = ν * (((32 : ℝ) ^ n) ^ 2 / (32 : ℝ) ^ n) * ((1 / 16 : ℝ) ^ n * (1 / 16 : ℝ) ^ n) := by ring
      _ = ν * (32 : ℝ) ^ n * (1 / 256 : ℝ) ^ n := by rw [hU2, hl2]
      _ = ν * ((32 : ℝ) * (1 / 256 : ℝ)) ^ n := by rw [mul_assoc, ← mul_pow]
      _ = ν * (1 / 8 : ℝ) ^ n := by norm_num
  refine ⟨hU_tend, hfoc_tend, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro n
    dsimp only [D, E, focSq, ell, U]
    have h1 : (32 : ℝ) ^ n ≠ 0 := pow_ne_zero n (by norm_num)
    have h2 : (1 / 16 : ℝ) ^ n ≠ 0 := pow_ne_zero n (by norm_num)
    field_simp [hνne, hr₀ne, h1, h2]
  · rw [hdt_eq]; exact summable_geometric_of_lt_one (by norm_num) (by norm_num)
  · rw [hdt_eq, tsum_geometric_of_lt_one (by norm_num) (by norm_num)]; norm_num
  · rw [hE_eq]; exact summable_geometric_of_lt_one (by norm_num) (by norm_num)
  · rw [hE_eq, tsum_geometric_of_lt_one (by norm_num) (by norm_num)]; norm_num
  · rw [hDdt_eq]
    exact (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left ν
  · rw [hDdt_eq, tsum_mul_left, tsum_geometric_of_lt_one (by norm_num) (by norm_num)]; ring


/-- **Theorem 81 (Azimuthal Wavepacket Focusing Ceiling & Quartic Dissipation Tax):**
1. **Part (a) — Sharp Discrete Multi-`m` Azimuthal Focusing Ceilings & Dirichlet Attainment:**
   For every `m₀ ≥ 1`, `M ≥ 1`, `L = 2π/m₀`, and mean-zero trigonometric polynomial `f = trigPoly m₀ M a b`:
   - Exact `HasDerivAt` and exact Parseval identities for `f` and `f'`, with `‖f'‖² ≥ m₀² ‖f‖²`.
   - Sharp mean-zero ceiling `f(θ)² ≤ 2 M ‖f‖²_{L²_avg}`, attained at `θ = 0` by the coherent
     Dirichlet kernel `a_k = 1, b_k = 0` with exact dissipation rate `m₀² (M+1)(2M+1)/6`.
   - Sharp with-`m = 0` ceiling `(a₀ + f(θ))² ≤ (2 M + 1)(a₀² + ‖f‖²_{L²_avg})`, attained at
     `θ = 0` by `a₀ = 1, a_k = 2, b_k = 0`.
   - Sharp odd pure-sine `M = 2` deficit `f(θ)² ≤ (25/8) ‖f‖²_{L²_avg} < 4 ‖f‖²_{L²_avg}`,
     strictly attained at `sin²(m₀ θ_*) = 5/8`.
2. **Part (b) — Sharp Continuous `H¹(S¹)` Ceilings (Bernoulli, Periodic Green, Carlson–Agmon & Odd):**
   For every `L > 0` and every `f ∈ C¹([0, L])` with `f(0) = f(L)` and `∫₀ᴸ f = 0`:
   - Periodic Bernoulli Sobolev bound `f(0)² ≤ (L²/12) ‖f'‖²_{L²_avg}` (exact equality for `bernoulliB2 L`).
   - Periodic Helmholtz Green's-function bound for every `α > 0`:
     `f(0)² ≤ (coth(αL/2)/(2α) - 1/(α²L)) ∫₀ᴸ ((f')² + α² f²)` (exact equality for `periodicGreen α L`).
   - Carlson–Agmon ceiling `f(θ_*)² ≤ L ‖f‖_{L²_avg} ‖f'‖_{L²_avg}` for all `θ_* ∈ [0, L]`,
     strictly sharpened at `θ_* = 0` for nonzero `f` by `coth(κL/2) - 2/(κL) < 1`, while
     the ratio along `periodicGreen α L` converges to `1` as `α → +∞`.
   - Odd-function `2×` sharpening `f(θ_*)² ≤ (L/2) ‖f‖_{L²_avg} ‖f'‖_{L²_avg}` (quadrupling
     the quartic dissipation tax).
3. **Part (c) — Cylindrical 3D Vector Quartic Azimuthal Dissipation Tax:**
   - General `C¹` 3D vector bound `√D_θ^cyl ≥ ‖∂_θ u‖ - ‖u‖`, yielding
     `(ν/r²) D_θ^cyl ≥ (ν/r²) max(0, (m₀/(2π)) foc_θ² - 1)² E_avg`.
   - Unconditional `m₀ ≥ 2` finite-mode quartic tax
     `(ν/r²) D_θ^cyl ≥ (ν/r²) max((m₀-1)², ((m₀-1)²/(4π²)) foc_θ⁴, max(0, (m₀/(2π)) foc_θ² - 1)²) E_avg`.
4. **Part (d) — Adversarial Localized 3D Scale-Collapse Non-Sufficiency Witness:**
   With `ℓ_n = 16⁻ⁿ`, `U_n = 32ⁿ`, `Δt_n = ℓ_n / U_n`, `E_n = U_n² ℓ_n³`, `D_n = ν U_n² ℓ_n`,
   `foc_n² = r₀ / ℓ_n`: `U_n → +∞`, `foc_n² → +∞`, and `D_n / ((ν/r₀²) E_n) = foc_n⁴ → +∞`,
   yet `∑ Δt_n = 512/511 < ∞`, `∑ E_n = 4/3 < ∞`, and `∑ D_n Δt_n = (8/7) ν < ∞`. -/
theorem azimuthal_wavepacket_focusing_and_quartic_dissipation_tax :
    -- Part (a): Discrete multi-m azimuthal focusing ceilings & Dirichlet attainment
    (∀ (m₀ M : ℕ) (a b : ℕ → ℝ) (a₀ : ℝ), 1 ≤ m₀ → 1 ≤ M →
      let L : ℝ := 2 * Real.pi / (m₀ : ℝ)
      let f : ℝ → ℝ := trigPoly m₀ M a b
      let f' : ℝ → ℝ := trigPolyDeriv m₀ M a b
      let E : ℝ := trigL2AvgSq M a b
      (∀ θ : ℝ, HasDerivAt f (f' θ) θ) ∧
      (1 / L) * (∫ θ in (0 : ℝ)..L, (f θ) ^ 2) = E ∧
      (1 / L) * (∫ θ in (0 : ℝ)..L, (f' θ) ^ 2) =
        ((m₀ : ℝ) ^ 2 / 2) * ∑ k ∈ Finset.Icc 1 M, (k : ℝ) ^ 2 * (a k ^ 2 + b k ^ 2) ∧
      (m₀ : ℝ) ^ 2 * E ≤ (1 / L) * (∫ θ in (0 : ℝ)..L, (f' θ) ^ 2) ∧
      (∀ θ : ℝ, (f θ) ^ 2 ≤ 2 * (M : ℝ) * E) ∧
      (let aD : ℕ → ℝ := fun _ => 1
       let bD : ℕ → ℝ := fun _ => 0
       (trigPoly m₀ M aD bD 0) ^ 2 = 2 * (M : ℝ) * trigL2AvgSq M aD bD ∧
       ((1 / L) * (∫ θ in (0 : ℝ)..L, (trigPolyDeriv m₀ M aD bD θ) ^ 2)) /
           trigL2AvgSq M aD bD =
         (m₀ : ℝ) ^ 2 * ((M : ℝ) + 1) * (2 * (M : ℝ) + 1) / 6) ∧
      (1 / L) * (∫ θ in (0 : ℝ)..L, (a₀ + f θ) ^ 2) = a₀ ^ 2 + E ∧
      (∀ θ : ℝ, (a₀ + f θ) ^ 2 ≤ (2 * (M : ℝ) + 1) * (a₀ ^ 2 + E)) ∧
      (1 + trigPoly m₀ M (fun _ => 2) (fun _ => 0) 0) ^ 2 =
        (2 * (M : ℝ) + 1) * (1 ^ 2 + trigL2AvgSq M (fun _ => 2) (fun _ => 0)) ∧
      (∀ b₁ b₂ θ : ℝ,
        (b₁ * Real.sin ((m₀ : ℝ) * θ) + b₂ * Real.sin (2 * (m₀ : ℝ) * θ)) ^ 2 ≤
          (25 / 8 : ℝ) * ((1 / 2 : ℝ) * (b₁ ^ 2 + b₂ ^ 2))) ∧
      (∃ b₁ b₂ θ_star : ℝ, 0 < b₁ ^ 2 + b₂ ^ 2 ∧
        (b₁ * Real.sin ((m₀ : ℝ) * θ_star) + b₂ * Real.sin (2 * (m₀ : ℝ) * θ_star)) ^ 2 =
          (25 / 8 : ℝ) * ((1 / 2 : ℝ) * (b₁ ^ 2 + b₂ ^ 2)))) ∧
    -- Part (b): Sharp continuous H¹(S¹) ceilings (Bernoulli, Green, Carlson-Agmon, Odd)
    ((∀ (L : ℝ) (f f' : ℝ → ℝ), 0 < L →
        (∀ s ∈ Set.uIcc 0 L, HasDerivAt f (f' s) s) →
        ContinuousOn f' (Set.Icc 0 L) →
        f 0 = f L → (∫ s in (0 : ℝ)..L, f s) = 0 →
        let E_f : ℝ := (1 / L) * (∫ s in (0 : ℝ)..L, (f s) ^ 2)
        let D_f : ℝ := (1 / L) * (∫ s in (0 : ℝ)..L, (f' s) ^ 2)
        (f 0) ^ 2 ≤ (L ^ 2 / 12) * D_f ∧
        (∀ α : ℝ, 0 < α →
          (f 0) ^ 2 ≤
            (Real.cosh (α * L / 2) / (2 * α * Real.sinh (α * L / 2)) - 1 / (α ^ 2 * L)) *
              (∫ s in (0 : ℝ)..L, ((f' s) ^ 2 + α ^ 2 * (f s) ^ 2))) ∧
        (∀ θ_star ∈ Set.Icc (0 : ℝ) L,
          (f θ_star) ^ 2 ≤ L * Real.sqrt E_f * Real.sqrt D_f) ∧
        (0 < E_f →
          0 < D_f ∧
          let κ : ℝ := Real.sqrt (D_f / E_f)
          0 < κ ∧
          Real.cosh (κ * L / 2) / Real.sinh (κ * L / 2) - 2 / (κ * L) < 1 ∧
          (f 0) ^ 2 ≤
            (Real.cosh (κ * L / 2) / Real.sinh (κ * L / 2) - 2 / (κ * L)) *
              (L * Real.sqrt E_f * Real.sqrt D_f)) ∧
        (f 0 = 0 → f (L / 2) = 0 →
          (∫ s in (0 : ℝ)..(L / 2), (f s) ^ 2) = (1 / 2 : ℝ) * (∫ s in (0 : ℝ)..L, (f s) ^ 2) →
          (∫ s in (0 : ℝ)..(L / 2), (f' s) ^ 2) = (1 / 2 : ℝ) * (∫ s in (0 : ℝ)..L, (f' s) ^ 2) →
          ∀ θ_star ∈ Set.Icc (0 : ℝ) (L / 2),
            (f θ_star) ^ 2 ≤ (L / 2) * Real.sqrt E_f * Real.sqrt D_f)) ∧
      (∀ L : ℝ, 0 < L →
        (bernoulliB2 L 0) ^ 2 =
          (L ^ 2 / 12) * ((1 / L) * (∫ s in (0 : ℝ)..L, (1 / 2 - s / L) ^ 2)) ∧
        (∀ α : ℝ, 0 < α →
          let G' : ℝ → ℝ := fun s => Real.sinh (α * (s - L / 2)) / (2 * Real.sinh (α * L / 2))
          (periodicGreen α L 0) ^ 2 =
            (Real.cosh (α * L / 2) / (2 * α * Real.sinh (α * L / 2)) - 1 / (α ^ 2 * L)) *
              (∫ s in (0 : ℝ)..L, ((G' s) ^ 2 + α ^ 2 * (periodicGreen α L s) ^ 2))) ∧
        Tendsto (fun α : ℝ =>
          let G' : ℝ → ℝ := fun s => Real.sinh (α * (s - L / 2)) / (2 * Real.sinh (α * L / 2))
          (periodicGreen α L 0) ^ 2 /
            (L * Real.sqrt ((1 / L) * ∫ s in (0 : ℝ)..L, (periodicGreen α L s) ^ 2) *
              Real.sqrt ((1 / L) * ∫ s in (0 : ℝ)..L, (G' s) ^ 2)))
          atTop (nhds 1))) ∧
    -- Part (c): Cylindrical 3D vector quartic azimuthal dissipation tax
    ((∀ (m₀ : ℕ) (r ν θ_star : ℝ) (ur ut uz dur dut duz : ℝ → ℝ),
        1 ≤ m₀ → 0 < r → 0 ≤ ν →
        let L : ℝ := 2 * Real.pi / (m₀ : ℝ)
        θ_star ∈ Set.Icc 0 L →
        (∀ s ∈ Set.uIcc 0 L, HasDerivAt ur (dur s) s ∧ HasDerivAt ut (dut s) s ∧ HasDerivAt uz (duz s) s) →
        ContinuousOn dur (Set.Icc 0 L) → ContinuousOn dut (Set.Icc 0 L) → ContinuousOn duz (Set.Icc 0 L) →
        ur 0 = ur L → ut 0 = ut L → uz 0 = uz L →
        (∫ s in (0 : ℝ)..L, ur s) = 0 → (∫ s in (0 : ℝ)..L, ut s) = 0 → (∫ s in (0 : ℝ)..L, uz s) = 0 →
        let E_avg : ℝ := (1 / L) * ∫ s in (0 : ℝ)..L, ((ur s) ^ 2 + (ut s) ^ 2 + (uz s) ^ 2)
        let D_grad : ℝ := (1 / L) * ∫ s in (0 : ℝ)..L, ((dur s) ^ 2 + (dut s) ^ 2 + (duz s) ^ 2)
        let D_cyl : ℝ := (1 / L) * ∫ s in (0 : ℝ)..L, cylAngDissIntegrand ur ut uz dur dut duz s
        0 < E_avg →
        let focSq : ℝ := ((ur θ_star) ^ 2 + (ut θ_star) ^ 2 + (uz θ_star) ^ 2) / E_avg
        Real.sqrt D_grad - Real.sqrt E_avg ≤ Real.sqrt D_cyl ∧
        (ν / r ^ 2) * (max 0 (((m₀ : ℝ) / (2 * Real.pi)) * focSq - 1)) ^ 2 * E_avg ≤
          (ν / r ^ 2) * D_cyl) ∧
      (∀ (m₀ M : ℕ) (r ν θ_star : ℝ) (ar br at_ bt az bz : ℕ → ℝ),
        2 ≤ m₀ → 1 ≤ M → 0 < r → 0 ≤ ν →
        let L : ℝ := 2 * Real.pi / (m₀ : ℝ)
        θ_star ∈ Set.Icc 0 L →
        let ur := trigPoly m₀ M ar br
        let ut := trigPoly m₀ M at_ bt
        let uz := trigPoly m₀ M az bz
        let dur := trigPolyDeriv m₀ M ar br
        let dut := trigPolyDeriv m₀ M at_ bt
        let duz := trigPolyDeriv m₀ M az bz
        let E_avg : ℝ := (1 / L) * ∫ s in (0 : ℝ)..L, ((ur s) ^ 2 + (ut s) ^ 2 + (uz s) ^ 2)
        let D_cyl : ℝ := (1 / L) * ∫ s in (0 : ℝ)..L, cylAngDissIntegrand ur ut uz dur dut duz s
        0 < E_avg →
        let focSq : ℝ := ((ur θ_star) ^ 2 + (ut θ_star) ^ 2 + (uz θ_star) ^ 2) / E_avg
        (ν / r ^ 2) *
          max (((m₀ : ℝ) - 1) ^ 2)
            (max ((((m₀ : ℝ) - 1) ^ 2 / (4 * Real.pi ^ 2)) * focSq ^ 2)
              ((max 0 (((m₀ : ℝ) / (2 * Real.pi)) * focSq - 1)) ^ 2)) * E_avg ≤
          (ν / r ^ 2) * D_cyl)) ∧
    -- Part (d): Adversarial localized 3D scale-collapse non-sufficiency witness
    (∀ (r₀ ν : ℝ), 0 < r₀ → 0 < ν →
      let ell : ℕ → ℝ := fun n => (1 / 16 : ℝ) ^ n
      let U : ℕ → ℝ := fun n => (32 : ℝ) ^ n
      let dt : ℕ → ℝ := fun n => ell n / U n
      let E : ℕ → ℝ := fun n => (U n) ^ 2 * (ell n) ^ 3
      let D : ℕ → ℝ := fun n => ν * (U n) ^ 2 * ell n
      let focSq : ℕ → ℝ := fun n => r₀ / ell n
      Tendsto U atTop atTop ∧
      Tendsto focSq atTop atTop ∧
      (∀ n : ℕ, D n / ((ν / r₀ ^ 2) * E n) = (focSq n) ^ 2) ∧
      Summable dt ∧ (∑' n : ℕ, dt n) = 512 / 511 ∧
      Summable E ∧ (∑' n : ℕ, E n) = 4 / 3 ∧
      Summable (fun n => D n * dt n) ∧ (∑' n : ℕ, D n * dt n) = (8 / 7 : ℝ) * ν) := by
  exact ⟨thm81_part_a, ⟨thm81_part_b1, thm81_part_b2⟩, ⟨thm81_part_c1, thm81_part_c2⟩, thm81_part_d⟩

-- ============================================================================
-- Section 2: Theorem 82 — Topological Reconnection Flip Geometry & RE Spiral
-- ============================================================================

private lemma det_diag_three (l1 l2 l3 : ℝ) :
    (Matrix.diagonal ![l1, l2, l3] : Mat3).det = l1 * l2 * l3 := by
  rw [Matrix.det_diagonal, Fin.prod_univ_three]
  simp [mul_assoc]

private lemma thm82_bridge :
    ∀ (l1 l2 l3 w1 w2 w3 : ℝ), l1 + l2 + l3 = 0 →
      let S : Mat3 := Matrix.diagonal ![l1, l2, l3]
      let ω : Vec3 := ![w1, w2, w3]
      let A : Mat3 := S + skewOfOmega ω
      let wn2 : ℝ := w1 ^ 2 + w2 ^ 2 + w3 ^ 2
      A.trace = 0 ∧
      PressureHessianVieillefosseAndSelfDecompression.symPart A = S ∧
      vortVec A = ω ∧
      hsNormSq S = strainNormSq l1 l2 l3 ∧
      invQ A = eigenQ l1 l2 l3 wn2 ∧
      (0 < wn2 →
        invR A = eigenR l1 l2 l3 (w1 ^ 2 / wn2) (w2 ^ 2 / wn2) (w3 ^ 2 / wn2) wn2 ∧
        vieillefosseD A = eigenD (invQ A) (invR A)) := by
  intro l1 l2 l3 w1 w2 w3 htr S ω A wn2
  have hAtr : A.trace = 0 := by
    dsimp only [A, S, skewOfOmega]
    simp [Matrix.trace, Matrix.diag, Fin.sum_univ_three]
    linarith only [htr]
  have hsym : PressureHessianVieillefosseAndSelfDecompression.symPart A = S := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [PressureHessianVieillefosseAndSelfDecompression.symPart, A, S, skewOfOmega] <;> ring
  have hvort : vortVec A = ω := by
    funext i
    fin_cases i <;> simp [vortVec, A, S, skewOfOmega, ω] <;> ring
  have hhs : hsNormSq S = strainNormSq l1 l2 l3 := by
    rw [hsNormSq_eq_sum]
    dsimp only [S, strainNormSq]
    simp [Fin.sum_univ_three]
  have h43 := F02NavierStokes.PressureHessianVieillefosseAndSelfDecompression.velocity_gradient_QRD_and_restricted_euler_cancellation.2.1 A hAtr
  have hwsq : vecSqNorm ω = wn2 := by
    simp [vecSqNorm, ω, wn2, Fin.sum_univ_three]
  have hQ : invQ A = eigenQ l1 l2 l3 wn2 := by
    have h1 := h43.1
    rw [hsym, hvort, hwsq, hhs] at h1
    exact h1
  refine ⟨hAtr, hsym, hvort, hhs, hQ, ?_⟩
  intro hwn2
  have hR : invR A = eigenR l1 l2 l3 (w1 ^ 2 / wn2) (w2 ^ 2 / wn2) (w3 ^ 2 / wn2) wn2 := by
    have h2 := h43.2.2.1
    rw [hsym, hvort, det_diag_three] at h2
    have hqf : quadForm ω S = l1 * w1 ^ 2 + l2 * w2 ^ 2 + l3 * w3 ^ 2 := by
      dsimp only [quadForm, S, ω]
      simp [Fin.sum_univ_three]; ring
    rw [hqf] at h2
    rw [h2]
    unfold eigenR eigenSigma
    have hne : wn2 ≠ 0 := ne_of_gt hwn2
    field_simp [hne]
  exact ⟨hR, rfl⟩

private lemma thm82_part_a :
    ∀ (l1 l2 l3 w2 : ℝ), l2 ≤ l1 → l3 ≤ l2 → l1 + l2 + l3 = 0 →
      let S2 : ℝ := strainNormSq l1 l2 l3
      0 < S2 →
      let α : ℝ := (l1 - l2) / 3
      let β : ℝ := (l2 - l3) / 3
      let Q : ℝ := eigenQ l1 l2 l3 w2
      0 ≤ α ∧ 0 ≤ β ∧
      l1 = 2 * α + β ∧ l2 = -α + β ∧ l3 = -α - 2 * β ∧
      S2 = 6 * (α ^ 2 + α * β + β ^ 2) ∧ 0 < l1 ∧
      1 / Real.sqrt 6 ≤ l1 / Real.sqrt S2 ∧
      l1 / Real.sqrt S2 ≤ Real.sqrt (2 / 3) ∧
      |l2 / Real.sqrt S2| ≤ 1 / Real.sqrt 6 ∧
      (-eigenR l1 l2 l3 1 0 0 w2 = l1 * (l1 ^ 2 + Q) ∧
        eigenD Q (eigenR l1 l2 l3 1 0 0 w2) = (Q + 3 * l1 ^ 2) ^ 2 * (Q + (3 / 4 : ℝ) * l1 ^ 2)) ∧
      (-eigenR l1 l2 l3 0 1 0 w2 = l2 * (l2 ^ 2 + Q) ∧
        eigenD Q (eigenR l1 l2 l3 0 1 0 w2) = (Q + 3 * l2 ^ 2) ^ 2 * (Q + (3 / 4 : ℝ) * l2 ^ 2)) ∧
      (-eigenR l1 l2 l3 0 0 1 w2 = l3 * (l3 ^ 2 + Q) ∧
        eigenD Q (eigenR l1 l2 l3 0 0 1 w2) = (Q + 3 * l3 ^ 2) ^ 2 * (Q + (3 / 4 : ℝ) * l3 ^ 2)) ∧
      (-(3 / 4 : ℝ) * l1 ^ 2 < Q →
        eigenR l1 l2 l3 1 0 0 w2 < 0 ∧ 0 < eigenD Q (eigenR l1 l2 l3 1 0 0 w2)) ∧
      (0 ≤ Q →
        (1 / (6 * Real.sqrt 6)) * (S2 * Real.sqrt S2) ≤ -eigenR l1 l2 l3 1 0 0 w2 ∧
        (1 / 32 : ℝ) * S2 ^ 3 ≤ eigenD Q (eigenR l1 l2 l3 1 0 0 w2)) := by
  intro l1 l2 l3 w2 h12 h23 htr S2 hS2 α β Q
  have hα : 0 ≤ α := by dsimp only [α]; linarith only [h12]
  have hβ : 0 ≤ β := by dsimp only [β]; linarith only [h23]
  have hl1 : l1 = 2 * α + β := by dsimp only [α, β]; linarith only [htr]
  have hl2 : l2 = -α + β := by dsimp only [α, β]; linarith only [htr]
  have hl3 : l3 = -α - 2 * β := by dsimp only [α, β]; linarith only [htr]
  have hS2eq : S2 = 6 * (α ^ 2 + α * β + β ^ 2) := by
    dsimp only [S2, strainNormSq]; rw [hl1, hl2, hl3]; ring
  have hl1_pos : 0 < l1 := by
    have hsq : (1 / 6 : ℝ) * S2 ≤ l1 ^ 2 := by
      rw [hS2eq, hl1]; nlinarith only [hα, hβ]
    have hnn : 0 ≤ l1 := by rw [hl1]; linarith only [hα, hβ]
    nlinarith only [hsq, hS2, hnn]
  have hsq6 : (Real.sqrt 6) ^ 2 = 6 := Real.sq_sqrt (by norm_num)
  have hsqS2 : (Real.sqrt S2) ^ 2 = S2 := Real.sq_sqrt (le_of_lt hS2)
  have hsq6pos : 0 < Real.sqrt 6 := Real.sqrt_pos.mpr (by norm_num)
  have hsqS2pos : 0 < Real.sqrt S2 := Real.sqrt_pos.mpr hS2
  have hl1_lb_sq : (1 / 6 : ℝ) * S2 ≤ l1 ^ 2 := by rw [hS2eq, hl1]; nlinarith only [hα, hβ]
  have hl1_ub_sq : l1 ^ 2 ≤ (2 / 3 : ℝ) * S2 := by rw [hS2eq, hl1]; nlinarith only [hα, hβ]
  have hl2_ub_sq : l2 ^ 2 ≤ (1 / 6 : ℝ) * S2 := by rw [hS2eq, hl2]; nlinarith only [hα, hβ]
  have hl1_lb : 1 / Real.sqrt 6 ≤ l1 / Real.sqrt S2 := by
    rw [div_le_div_iff₀ hsq6pos hsqS2pos]
    have hsq : (Real.sqrt S2) ^ 2 ≤ (l1 * Real.sqrt 6) ^ 2 := by
      rw [mul_pow, hsqS2, hsq6]; linarith only [hl1_lb_sq]
    have hprod : 0 ≤ l1 * Real.sqrt 6 := mul_nonneg (le_of_lt hl1_pos) (le_of_lt hsq6pos)
    nlinarith only [hsq, hsqS2pos, hprod]
  have hl1_ub : l1 / Real.sqrt S2 ≤ Real.sqrt (2 / 3) := by
    rw [div_le_iff₀ hsqS2pos]
    have hsq : l1 ^ 2 ≤ (Real.sqrt (2 / 3) * Real.sqrt S2) ^ 2 := by
      rw [mul_pow, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2 / 3), hsqS2]; exact hl1_ub_sq
    have hprod : 0 ≤ Real.sqrt (2 / 3) * Real.sqrt S2 := by positivity
    nlinarith only [hsq, hprod, hl1_pos]
  have hl2_ub : |l2 / Real.sqrt S2| ≤ 1 / Real.sqrt 6 := by
    rw [abs_div, abs_of_pos hsqS2pos, div_le_div_iff₀ hsqS2pos hsq6pos]
    have hsq : (|l2| * Real.sqrt 6) ^ 2 ≤ (Real.sqrt S2) ^ 2 := by
      rw [mul_pow, sq_abs, hsq6, hsqS2]; linarith only [hl2_ub_sq]
    nlinarith [hsq, abs_nonneg l2, hsq6pos, hsqS2pos]
  have hR1 : -eigenR l1 l2 l3 1 0 0 w2 = l1 * (l1 ^ 2 + Q) := by
    dsimp only [Q, eigenR, eigenQ, eigenSigma, strainNormSq]
    have hl3' : l3 = -(l1 + l2) := by linarith only [htr]
    rw [hl3']; ring
  have hR2 : -eigenR l1 l2 l3 0 1 0 w2 = l2 * (l2 ^ 2 + Q) := by
    dsimp only [Q, eigenR, eigenQ, eigenSigma, strainNormSq]
    have hl3' : l3 = -(l1 + l2) := by linarith only [htr]
    rw [hl3']; ring
  have hR3 : -eigenR l1 l2 l3 0 0 1 w2 = l3 * (l3 ^ 2 + Q) := by
    dsimp only [Q, eigenR, eigenQ, eigenSigma, strainNormSq]
    have hl3' : l3 = -(l1 + l2) := by linarith only [htr]
    rw [hl3']; ring
  have hD1 : eigenD Q (eigenR l1 l2 l3 1 0 0 w2) = (Q + 3 * l1 ^ 2) ^ 2 * (Q + (3 / 4 : ℝ) * l1 ^ 2) := by
    have hRe : eigenR l1 l2 l3 1 0 0 w2 = -(l1 * (l1 ^ 2 + Q)) := by linarith only [hR1]
    rw [hRe]; unfold eigenD; ring
  have hD2 : eigenD Q (eigenR l1 l2 l3 0 1 0 w2) = (Q + 3 * l2 ^ 2) ^ 2 * (Q + (3 / 4 : ℝ) * l2 ^ 2) := by
    have hRe : eigenR l1 l2 l3 0 1 0 w2 = -(l2 * (l2 ^ 2 + Q)) := by linarith only [hR2]
    rw [hRe]; unfold eigenD; ring
  have hD3 : eigenD Q (eigenR l1 l2 l3 0 0 1 w2) = (Q + 3 * l3 ^ 2) ^ 2 * (Q + (3 / 4 : ℝ) * l3 ^ 2) := by
    have hRe : eigenR l1 l2 l3 0 0 1 w2 = -(l3 * (l3 ^ 2 + Q)) := by linarith only [hR3]
    rw [hRe]; unfold eigenD; ring
  refine ⟨hα, hβ, hl1, hl2, hl3, hS2eq, hl1_pos, hl1_lb, hl1_ub, hl2_ub,
    ⟨hR1, hD1⟩, ⟨hR2, hD2⟩, ⟨hR3, hD3⟩, ?_, ?_⟩
  · intro hQgt
    have hl1sq_pos : 0 < l1 ^ 2 := pow_pos hl1_pos 2
    have hRneg : eigenR l1 l2 l3 1 0 0 w2 < 0 := by nlinarith only [hR1, hl1_pos, hQgt, hl1sq_pos]
    have hDpos : 0 < eigenD Q (eigenR l1 l2 l3 1 0 0 w2) := by
      rw [hD1]
      exact mul_pos (pow_pos (by linarith only [hQgt, hl1sq_pos]) 2) (by linarith only [hQgt])
    exact ⟨hRneg, hDpos⟩
  · intro hQnn
    have hl1_ge : Real.sqrt S2 / Real.sqrt 6 ≤ l1 := by
      have := (div_le_div_iff₀ hsq6pos hsqS2pos).mp hl1_lb
      rw [div_le_iff₀ hsq6pos]; linarith only [this]
    have hl1_cube : (1 / (6 * Real.sqrt 6)) * (S2 * Real.sqrt S2) ≤ l1 ^ 3 := by
      have h1 : (1 / 6 : ℝ) * S2 * (Real.sqrt S2 / Real.sqrt 6) ≤ l1 ^ 2 * l1 :=
        mul_le_mul hl1_lb_sq hl1_ge (by positivity) (by positivity)
      have hrew : (1 / 6 : ℝ) * S2 * (Real.sqrt S2 / Real.sqrt 6) =
          (1 / (6 * Real.sqrt 6)) * (S2 * Real.sqrt S2) := by ring
      linarith only [h1, hrew]
    have hR_lb : (1 / (6 * Real.sqrt 6)) * (S2 * Real.sqrt S2) ≤ -eigenR l1 l2 l3 1 0 0 w2 := by
      rw [hR1]; nlinarith only [hl1_cube, hl1_pos, hQnn]
    have hD_lb : (1 / 32 : ℝ) * S2 ^ 3 ≤ eigenD Q (eigenR l1 l2 l3 1 0 0 w2) := by
      rw [hD1]
      have h1 : (3 * l1 ^ 2) ^ 2 * ((3 / 4 : ℝ) * l1 ^ 2) ≤
          (Q + 3 * l1 ^ 2) ^ 2 * (Q + (3 / 4 : ℝ) * l1 ^ 2) := by
        have hsq : (3 * l1 ^ 2) ^ 2 ≤ (Q + 3 * l1 ^ 2) ^ 2 := by
          nlinarith only [hQnn, sq_nonneg l1]
        exact mul_le_mul hsq (by linarith only [hQnn]) (by positivity) (by positivity)
      have h2 : ((1 / 6 : ℝ) * S2) ^ 3 ≤ (l1 ^ 2) ^ 3 :=
        pow_le_pow_left₀ (by positivity) hl1_lb_sq 3
      have h3 : (3 * l1 ^ 2) ^ 2 * ((3 / 4 : ℝ) * l1 ^ 2) = (27 / 4 : ℝ) * (l1 ^ 2) ^ 3 := by ring
      have h4 : (27 / 4 : ℝ) * ((1 / 6 : ℝ) * S2) ^ 3 = (1 / 32 : ℝ) * S2 ^ 3 := by ring
      linarith only [h1, h2, h3, h4]
    exact ⟨hR_lb, hD_lb⟩

private lemma thm82_part_b :
    (∀ (l1 l2 l3 c1s c2s c3s w2 : ℝ),
      l2 ≤ l1 → l3 ≤ l2 → l1 + l2 + l3 = 0 →
      let S2 : ℝ := strainNormSq l1 l2 l3
      0 < S2 →
      0 ≤ c1s → 0 ≤ c2s → 0 ≤ c3s → c1s + c2s + c3s = 1 → 0 ≤ w2 →
      let Q : ℝ := eigenQ l1 l2 l3 w2
      let Q_norm : ℝ := Q / S2
      let σ_hat : ℝ := eigenSigma l1 l2 l3 c1s c2s c3s / Real.sqrt S2
      let R : ℝ := eigenR l1 l2 l3 c1s c2s c3s w2
      (3 * c1s - 2) / Real.sqrt 6 ≤ σ_hat ∧
      (1 / Real.sqrt 6) * ((Q_norm + 1 / 2) * (3 * c1s - 2) - 1 / 3) ≤ -R / (S2 * Real.sqrt S2) ∧
      (0 < 2 * Q_norm + 1 → 2 / 3 + 2 / (9 * (2 * Q_norm + 1)) < c1s →
        R < 0 ∧ (0 ≤ Q_norm → 0 < eigenD Q R)) ∧
      (1 / 3 ≤ c1s → c3s ≤ 1 / 3 →
        min (3 * c1s - 1) (1 - 3 * c3s) / Real.sqrt 6 ≤ σ_hat ∧
        (1 / Real.sqrt 6) * ((Q_norm + 1 / 2) * min (3 * c1s - 1) (1 - 3 * c3s) - 1 / 3) ≤
          -R / (S2 * Real.sqrt S2) ∧
        (0 < 2 * Q_norm + 1 → 2 / (3 * (2 * Q_norm + 1)) < min (3 * c1s - 1) (1 - 3 * c3s) →
          R < 0 ∧ (0 ≤ Q_norm → 0 < eigenD Q R))) ∧
      (0 ≤ Q → 0 ≤ R →
        c1s ≤ 2 / 3 + 2 / (9 * (2 * Q_norm + 1)) ∧ c1s ≤ 8 / 9 ∧
        min (3 * c1s - 1) (1 - 3 * c3s) ≤ 2 / (3 * (2 * Q_norm + 1)))) ∧
    (∀ (c1s w2 : ℝ), 0 ≤ c1s → c1s ≤ 1 → 0 ≤ w2 →
      let S2 : ℝ := strainNormSq 1 1 (-2)
      let Q_norm : ℝ := eigenQ 1 1 (-2) w2 / S2
      eigenSigma 1 1 (-2) c1s 0 (1 - c1s) / Real.sqrt S2 = (3 * c1s - 2) / Real.sqrt 6 ∧
      -eigenR 1 1 (-2) c1s 0 (1 - c1s) w2 / (S2 * Real.sqrt S2) =
        (1 / Real.sqrt 6) * ((Q_norm + 1 / 2) * (3 * c1s - 2) - 1 / 3)) := by
  constructor
  · intro l1 l2 l3 c1s c2s c3s w2 h12 h23 htr S2 hS2 hc1 hc2 hc3 hcsum hw2 Q Q_norm σ_hat R
    set α : ℝ := (l1 - l2) / 3
    set β : ℝ := (l2 - l3) / 3
    have hα : 0 ≤ α := by dsimp only [α]; linarith only [h12]
    have hβ : 0 ≤ β := by dsimp only [β]; linarith only [h23]
    have hl1 : l1 = 2 * α + β := by dsimp only [α, β]; linarith only [htr]
    have hl2 : l2 = -α + β := by dsimp only [α, β]; linarith only [htr]
    have hl3 : l3 = -α - 2 * β := by dsimp only [α, β]; linarith only [htr]
    have hS2eq : S2 = 6 * (α ^ 2 + α * β + β ^ 2) := by
      dsimp only [S2, strainNormSq]; rw [hl1, hl2, hl3]; ring
    set r : ℝ := Real.sqrt (α ^ 2 + α * β + β ^ 2)
    have hrad_pos : 0 < α ^ 2 + α * β + β ^ 2 := by linarith only [hS2, hS2eq]
    have hr_pos : 0 < r := Real.sqrt_pos.mpr hrad_pos
    have hr_sq : r ^ 2 = α ^ 2 + α * β + β ^ 2 := Real.sq_sqrt (le_of_lt hrad_pos)
    have hsq6pos : 0 < Real.sqrt 6 := Real.sqrt_pos.mpr (by norm_num)
    have hsqS2pos : 0 < Real.sqrt S2 := Real.sqrt_pos.mpr hS2
    have hsqS2_eq : Real.sqrt S2 = Real.sqrt 6 * r := by
      rw [hS2eq, Real.sqrt_mul (by norm_num : (0 : ℝ) ≤ 6)]
    -- Universal det S bound: l1*l2*l3 ≥ -S2 * √S2 / (3 √6)
    have hdet_lb : -(1 / (3 * Real.sqrt 6)) * (S2 * Real.sqrt S2) ≤ l1 * l2 * l3 := by
      have hdet_cone : l1 * l2 * l3 = 2 * α ^ 3 + 3 * α ^ 2 * β - 3 * α * β ^ 2 - 2 * β ^ 3 := by
        rw [hl1, hl2, hl3]; ring
      have hsq_id : 4 * (α ^ 2 + α * β + β ^ 2) ^ 3 -
          (2 * α ^ 3 + 3 * α ^ 2 * β - 3 * α * β ^ 2 - 2 * β ^ 3) ^ 2 =
          27 * α ^ 2 * β ^ 2 * (α + β) ^ 2 := by ring
      have hsq_le : (l1 * l2 * l3) ^ 2 ≤ 4 * (α ^ 2 + α * β + β ^ 2) ^ 3 := by
        rw [hdet_cone]; nlinarith [hsq_id, sq_nonneg (α * β * (α + β))]
      have hrhs_sq : ((1 / (3 * Real.sqrt 6)) * (S2 * Real.sqrt S2)) ^ 2 =
          4 * (α ^ 2 + α * β + β ^ 2) ^ 3 := by
        rw [mul_pow, div_pow, one_pow, mul_pow, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 6),
          mul_pow, Real.sq_sqrt (le_of_lt hS2), hS2eq]
        ring
      have hpos : 0 ≤ (1 / (3 * Real.sqrt 6)) * (S2 * Real.sqrt S2) := by positivity
      nlinarith only [hsq_le, hrhs_sq, hpos]
    have hQn_eq : Q_norm + 1 / 2 = w2 / (4 * S2) := by
      dsimp only [Q_norm, Q, eigenQ]; field_simp [ne_of_gt hS2]; ring
    have hQn_nn : 0 ≤ Q_norm + 1 / 2 := by rw [hQn_eq]; positivity
    -- 1-parameter stretching bound
    have hsig1 : (3 * c1s - 2) / Real.sqrt 6 ≤ σ_hat := by
      have hsig_ge : α * (3 * c1s - 1) + β * (3 * c1s - 2) ≤ eigenSigma l1 l2 l3 c1s c2s c3s := by
        have hstep : l1 * c1s + l3 * (1 - c1s) ≤ eigenSigma l1 l2 l3 c1s c2s c3s := by
          dsimp only [eigenSigma]
          have hc3' : c3s = 1 - c1s - c2s := by linarith only [hcsum]
          rw [hc3']; nlinarith only [h23, hc2]
        have heq : l1 * c1s + l3 * (1 - c1s) = α * (3 * c1s - 1) + β * (3 * c1s - 2) := by
          rw [hl1, hl3]; ring
        linarith only [hstep, heq]
      have hcone : (3 * c1s - 2) * r ≤ α * (3 * c1s - 1) + β * (3 * c1s - 2) := by
        by_cases hpos : 0 ≤ 3 * c1s - 2
        · have hr_le : r ≤ α + β := by
            have hsq : r ^ 2 ≤ (α + β) ^ 2 := by rw [hr_sq]; nlinarith only [hα, hβ]
            nlinarith only [hsq, hr_pos, hα, hβ]
          nlinarith only [hr_le, hpos, hα]
        · set t : ℝ := 2 - 3 * c1s
          have htpos : 0 < t := by dsimp only [t]; linarith only [hpos]
          have htle2 : t ≤ 2 := by dsimp only [t]; linarith only [hc1]
          have hgoal_eq : α * (3 * c1s - 1) + β * (3 * c1s - 2) - (3 * c1s - 2) * r =
              t * r - (β * t + α * (t - 1)) := by dsimp only [t]; ring
          rw [← sub_nonneg, hgoal_eq]
          by_cases hlin : β * t + α * (t - 1) ≤ 0
          · have : 0 < t * r := mul_pos htpos hr_pos; linarith only [this, hlin]
          · have hlin_pos : 0 ≤ β * t + α * (t - 1) := le_of_lt (not_le.mp hlin)
            have hsq_diff : (t * r) ^ 2 - (β * t + α * (t - 1)) ^ 2 =
                α * (2 - t) * (β * t + α * (t - 1)) + α ^ 2 * ((t - 1 / 2) ^ 2 + 3 / 4) := by
              rw [mul_pow, hr_sq]; ring
            have hsq_ge : (β * t + α * (t - 1)) ^ 2 ≤ (t * r) ^ 2 := by
              have hp1 : 0 ≤ α * (2 - t) * (β * t + α * (t - 1)) :=
                mul_nonneg (mul_nonneg hα (by linarith only [htle2])) hlin_pos
              have hp2 : 0 ≤ α ^ 2 * ((t - 1 / 2) ^ 2 + 3 / 4) := by positivity
              linarith only [hsq_diff, hp1, hp2]
            have htr_pos : 0 ≤ t * r := le_of_lt (mul_pos htpos hr_pos)
            nlinarith only [hsq_ge, hlin_pos, htr_pos]
      dsimp only [σ_hat]
      rw [hsqS2_eq, div_le_div_iff₀ hsq6pos (mul_pos hsq6pos hr_pos)]
      have hcomb : (3 * c1s - 2) * r ≤ eigenSigma l1 l2 l3 c1s c2s c3s := le_trans hcone hsig_ge
      have h6nn : 0 ≤ Real.sqrt 6 := le_of_lt hsq6pos
      have := mul_le_mul_of_nonneg_left hcomb h6nn
      linarith only [this]
    -- Helper: lift any lower bound `m / √6 ≤ σ_hat` to `-R / (S2 √S2)`
    have hR_from_sig : ∀ m : ℝ, m / Real.sqrt 6 ≤ σ_hat →
        (1 / Real.sqrt 6) * ((Q_norm + 1 / 2) * m - 1 / 3) ≤ -R / (S2 * Real.sqrt S2) := by
      intro m hm
      have hR_split : -R / (S2 * Real.sqrt S2) =
          (l1 * l2 * l3) / (S2 * Real.sqrt S2) + (Q_norm + 1 / 2) * σ_hat := by
        dsimp only [R, eigenR, σ_hat]
        rw [hQn_eq]
        field_simp [ne_of_gt hS2, ne_of_gt hsqS2pos]
        ring
      have hdet_div : -(1 / (3 * Real.sqrt 6)) ≤ (l1 * l2 * l3) / (S2 * Real.sqrt S2) := by
        rw [le_div_iff₀ (mul_pos hS2 hsqS2pos)]; linarith only [hdet_lb]
      have hprod : (Q_norm + 1 / 2) * (m / Real.sqrt 6) ≤ (Q_norm + 1 / 2) * σ_hat :=
        mul_le_mul_of_nonneg_left hm hQn_nn
      rw [hR_split]
      have hrew : (1 / Real.sqrt 6) * ((Q_norm + 1 / 2) * m - 1 / 3) =
          -(1 / (3 * Real.sqrt 6)) + (Q_norm + 1 / 2) * (m / Real.sqrt 6) := by ring
      linarith only [hdet_div, hprod, hrew]
    have hR1 : (1 / Real.sqrt 6) * ((Q_norm + 1 / 2) * (3 * c1s - 2) - 1 / 3) ≤
        -R / (S2 * Real.sqrt S2) := hR_from_sig (3 * c1s - 2) hsig1
    have hlock1 : 0 < 2 * Q_norm + 1 → 2 / 3 + 2 / (9 * (2 * Q_norm + 1)) < c1s →
        R < 0 ∧ (0 ≤ Q_norm → 0 < eigenD Q R) := by
      intro hden hc1gt
      have hpos_br : 0 < (Q_norm + 1 / 2) * (3 * c1s - 2) - 1 / 3 := by
        have h1 : 2 / (3 * (2 * Q_norm + 1)) < 3 * c1s - 2 := by
          have : 3 * (2 / 3 + 2 / (9 * (2 * Q_norm + 1))) = 2 + 2 / (3 * (2 * Q_norm + 1)) := by
            field_simp [ne_of_gt hden]; ring
          linarith only [hc1gt, this]
        have h2 : (2 * Q_norm + 1) * (2 / (3 * (2 * Q_norm + 1))) < (2 * Q_norm + 1) * (3 * c1s - 2) :=
          mul_lt_mul_of_pos_left h1 hden
        have h3 : (2 * Q_norm + 1) * (2 / (3 * (2 * Q_norm + 1))) = 2 / 3 := by
          field_simp [ne_of_gt hden]
        linarith only [h2, h3]
      have hnegR : 0 < -R / (S2 * Real.sqrt S2) :=
        lt_of_lt_of_le (mul_pos (by positivity) hpos_br) hR1
      have hRneg : R < 0 := by
        have := (div_pos_iff_of_pos_right (mul_pos hS2 hsqS2pos)).mp hnegR
        linarith only [this]
      refine ⟨hRneg, fun hQn0 => ?_⟩
      have hQ0 : 0 ≤ Q := by
        have := mul_nonneg hQn0 (le_of_lt hS2)
        dsimp only [Q_norm] at this
        rwa [div_mul_cancel₀ _ (ne_of_gt hS2)] at this
      unfold eigenD
      have hRsq : 0 < R ^ 2 := sq_pos_of_ne_zero (ne_of_lt hRneg)
      have hQ3 : 0 ≤ Q ^ 3 := pow_nonneg hQ0 3
      linarith only [hRsq, hQ3]
    -- 2-parameter positive-cone bounds
    have hcone2 : 1 / 3 ≤ c1s → c3s ≤ 1 / 3 →
        min (3 * c1s - 1) (1 - 3 * c3s) / Real.sqrt 6 ≤ σ_hat ∧
        (1 / Real.sqrt 6) * ((Q_norm + 1 / 2) * min (3 * c1s - 1) (1 - 3 * c3s) - 1 / 3) ≤
          -R / (S2 * Real.sqrt S2) ∧
        (0 < 2 * Q_norm + 1 → 2 / (3 * (2 * Q_norm + 1)) < min (3 * c1s - 1) (1 - 3 * c3s) →
          R < 0 ∧ (0 ≤ Q_norm → 0 < eigenD Q R)) := by
      intro hc1_lo hc3_hi
      set m := min (3 * c1s - 1) (1 - 3 * c3s)
      have hm_nn : 0 ≤ m := le_min (by linarith only [hc1_lo]) (by linarith only [hc3_hi])
      have hsig_cone : eigenSigma l1 l2 l3 c1s c2s c3s = α * (3 * c1s - 1) + β * (1 - 3 * c3s) := by
        dsimp only [eigenSigma]
        have hc2' : c2s = 1 - c1s - c3s := by linarith only [hcsum]
        rw [hc2', hl1, hl2, hl3]; ring
      have hr_le : r ≤ α + β := by
        have hsq : r ^ 2 ≤ (α + β) ^ 2 := by rw [hr_sq]; nlinarith only [hα, hβ]
        nlinarith only [hsq, hr_pos, hα, hβ]
      have hsig_ge : m * r ≤ eigenSigma l1 l2 l3 c1s c2s c3s := by
        rw [hsig_cone]
        have h1 : m * α ≤ α * (3 * c1s - 1) := by
          have := mul_le_mul_of_nonneg_left (min_le_left (3 * c1s - 1) (1 - 3 * c3s)) hα
          linarith only [this]
        have h2 : m * β ≤ β * (1 - 3 * c3s) := by
          have := mul_le_mul_of_nonneg_left (min_le_right (3 * c1s - 1) (1 - 3 * c3s)) hβ
          linarith only [this]
        have h3 : m * r ≤ m * (α + β) := mul_le_mul_of_nonneg_left hr_le hm_nn
        linarith only [h1, h2, h3]
      have hsig2 : m / Real.sqrt 6 ≤ σ_hat := by
        dsimp only [σ_hat]
        rw [hsqS2_eq, div_le_div_iff₀ hsq6pos (mul_pos hsq6pos hr_pos)]
        have := mul_le_mul_of_nonneg_left hsig_ge (le_of_lt hsq6pos)
        linarith only [this]
      have hR2 := hR_from_sig m hsig2
      refine ⟨hsig2, hR2, fun hden hmgt => ?_⟩
      have hpos_br : 0 < (Q_norm + 1 / 2) * m - 1 / 3 := by
        have h2 : (2 * Q_norm + 1) * (2 / (3 * (2 * Q_norm + 1))) < (2 * Q_norm + 1) * m :=
          mul_lt_mul_of_pos_left hmgt hden
        have h3 : (2 * Q_norm + 1) * (2 / (3 * (2 * Q_norm + 1))) = 2 / 3 := by
          field_simp [ne_of_gt hden]
        linarith only [h2, h3]
      have hnegR : 0 < -R / (S2 * Real.sqrt S2) :=
        lt_of_lt_of_le (mul_pos (by positivity) hpos_br) hR2
      have hRneg : R < 0 := by
        have := (div_pos_iff_of_pos_right (mul_pos hS2 hsqS2pos)).mp hnegR
        linarith only [this]
      refine ⟨hRneg, fun hQn0 => ?_⟩
      have hQ0 : 0 ≤ Q := by
        have := mul_nonneg hQn0 (le_of_lt hS2)
        dsimp only [Q_norm] at this
        rwa [div_mul_cancel₀ _ (ne_of_gt hS2)] at this
      unfold eigenD
      have hRsq : 0 < R ^ 2 := sq_pos_of_ne_zero (ne_of_lt hRneg)
      have hQ3 : 0 ≤ Q ^ 3 := pow_nonneg hQ0 3
      linarith only [hRsq, hQ3]
    refine ⟨hsig1, hR1, hlock1, hcone2, ?_⟩
    -- 1st-quadrant de-alignment corollary
    intro hQ0 hR0
    have hQn0 : 0 ≤ Q_norm := div_nonneg hQ0 (le_of_lt hS2)
    have hden : 0 < 2 * Q_norm + 1 := by linarith only [hQn0]
    have h1 : c1s ≤ 2 / 3 + 2 / (9 * (2 * Q_norm + 1)) := by
      by_contra hgt
      have hRneg := (hlock1 hden (not_le.mp hgt)).1
      linarith only [hR0, hRneg]
    have h2 : c1s ≤ 8 / 9 := by
      have hdiv : 2 / (9 * (2 * Q_norm + 1)) ≤ 2 / 9 := by
        rw [div_le_div_iff₀ (by positivity) (by norm_num)]; linarith only [hQn0]
      linarith only [h1, hdiv]
    have h3 : min (3 * c1s - 1) (1 - 3 * c3s) ≤ 2 / (3 * (2 * Q_norm + 1)) := by
      by_cases hcone : 1 / 3 ≤ c1s ∧ c3s ≤ 1 / 3
      · by_contra hgt
        have hRneg := ((hcone2 hcone.1 hcone.2).2.2 hden (not_le.mp hgt)).1
        linarith only [hR0, hRneg]
      · have hle0 : min (3 * c1s - 1) (1 - 3 * c3s) ≤ 0 := by
          by_cases hc1' : 1 / 3 ≤ c1s
          · have hc3' : 1 / 3 < c3s := not_le.mp (fun h => hcone ⟨hc1', h⟩)
            exact le_trans (min_le_right _ _) (by linarith only [hc3'])
          · exact le_trans (min_le_left _ _) (by linarith only [not_le.mp hc1'])
        have hrhs_pos : 0 < 2 / (3 * (2 * Q_norm + 1)) := by positivity
        linarith only [hle0, hrhs_pos]
    exact ⟨h1, h2, h3⟩
  · -- Simultaneous biaxial attainment at (1, 1, -2), c2s = 0, c3s = 1 - c1s
    intro c1s w2 _ _ _ S2 Q_norm
    have hS2 : S2 = 6 := by dsimp only [S2, strainNormSq]; norm_num
    have hsq6ne : Real.sqrt 6 ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr (by norm_num))
    constructor
    · rw [hS2]; unfold eigenSigma; ring
    · dsimp only [Q_norm]
      rw [hS2]; unfold eigenR eigenQ eigenSigma strainNormSq
      field_simp [hsq6ne]; ring

private lemma thm82_part_c :
    ∀ (Q R : ℝ → ℝ) (T Q₀ R₀ : ℝ),
      0 < T → 0 ≤ Q₀ → R₀ < 0 → Q 0 = Q₀ → R 0 = R₀ →
      (∀ t ∈ Set.Icc (0 : ℝ) T,
        HasDerivAt Q (-3 * R t) t ∧ HasDerivAt R ((2 / 3 : ℝ) * (Q t) ^ 2) t) →
      let D₀ : ℝ := eigenD Q₀ R₀
      let a : ℝ := D₀ ^ (1 / 3 : ℝ)
      0 < D₀ ∧ 0 < a ∧ a ^ 3 = D₀ ∧
      (∀ t ∈ Set.Icc (0 : ℝ) T, eigenD (Q t) (R t) = D₀) ∧
      (∀ t ∈ Set.Icc (0 : ℝ) T, 0 ≤ Q t →
        Q t ≤ a ∧ |R t| ≤ (2 / (3 * Real.sqrt 3)) * Real.sqrt D₀) ∧
      ((∀ t ∈ Set.Icc (0 : ℝ) T, R t < 0) →
        (∀ t ∈ Set.Icc (0 : ℝ) T, Q₀ ≤ Q t ∧ Q t < a) ∧
        (∀ t ∈ Set.Icc (0 : ℝ) T,
          HasDerivAt (fun s => Real.sqrt (a - Q s))
            (-(Real.sqrt (a ^ 2 + a * Q t + (Q t) ^ 2) / Real.sqrt 3)) t) ∧
        (∀ t ∈ Set.Icc (0 : ℝ) T,
          -a ≤ -(Real.sqrt (a ^ 2 + a * Q t + (Q t) ^ 2) / Real.sqrt 3) ∧
          -(Real.sqrt (a ^ 2 + a * Q t + (Q t) ^ 2) / Real.sqrt 3) ≤ -(a / Real.sqrt 3)) ∧
        (∀ t ∈ Set.Icc (0 : ℝ) T,
          Real.sqrt (a - Q₀) - a * t ≤ Real.sqrt (a - Q t) ∧
          Real.sqrt (a - Q t) ≤ Real.sqrt (a - Q₀) - (a / Real.sqrt 3) * t) ∧
        T < Real.sqrt 3 * Real.sqrt (a - Q₀) / a ∧
        (0 < Q₀ → T < 3 * |R₀| / (2 * Q₀ ^ 2))) ∧
      ((∀ t ∈ Set.Ico (0 : ℝ) T, R t < 0) → R T = 0 →
        Q T = a ∧
        HasDerivAt R ((2 / 3 : ℝ) * a ^ 2) T ∧ 0 < (2 / 3 : ℝ) * a ^ 2 ∧
        Real.sqrt (a - Q₀) / a ≤ T ∧ T ≤ Real.sqrt 3 * Real.sqrt (a - Q₀) / a) := by
  intro Q R T Q₀ R₀ hT hQ₀ hR₀ hQat0 hRat0 hode D₀ a
  have hD₀pos : 0 < D₀ := by
    dsimp only [D₀, eigenD]
    have hR0sq : 0 < R₀ ^ 2 := sq_pos_of_ne_zero (ne_of_lt hR₀)
    have hQ03 : 0 ≤ Q₀ ^ 3 := pow_nonneg hQ₀ 3
    linarith only [hR0sq, hQ03]
  have hapos : 0 < a := Real.rpow_pos_of_pos hD₀pos (1 / 3 : ℝ)
  have ha3 : a ^ 3 = D₀ := by
    dsimp only [a]
    rw [← Real.rpow_natCast, ← Real.rpow_mul (le_of_lt hD₀pos)]
    norm_num
  have hcontQ : ContinuousOn Q (Set.Icc 0 T) := fun t ht => (hode t ht).1.continuousAt.continuousWithinAt
  have hcontR : ContinuousOn R (Set.Icc 0 T) := fun t ht => (hode t ht).2.continuousAt.continuousWithinAt
  have hD_const : ∀ t ∈ Set.Icc (0 : ℝ) T, eigenD (Q t) (R t) = D₀ := by
    intro t ht
    have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := (0 : ℝ)) (b := t)
      (f := fun s => eigenD (Q s) (R s)) (f' := fun _ => (0 : ℝ))
      (fun s hs => by
        rw [Set.uIcc_of_le ht.1] at hs
        have hsT : s ∈ Set.Icc 0 T := ⟨hs.1, le_trans hs.2 ht.2⟩
        rcases hode s hsT with ⟨hdQ, hdR⟩
        unfold eigenD
        have h := ((hdR.pow 2).const_mul (27 / 4 : ℝ)).add (hdQ.pow 3)
        refine h.congr_deriv ?_; ring)
      intervalIntegrable_const
    rw [intervalIntegral.integral_zero, hQat0, hRat0] at hftc
    dsimp only [D₀]; linarith only [hftc]
  have hbounds : ∀ t ∈ Set.Icc (0 : ℝ) T, 0 ≤ Q t →
      Q t ≤ a ∧ |R t| ≤ (2 / (3 * Real.sqrt 3)) * Real.sqrt D₀ := by
    intro t ht hQt0
    have hD := hD_const t ht
    unfold eigenD at hD
    have hQ3le : (Q t) ^ 3 ≤ a ^ 3 := by
      have : 0 ≤ (27 / 4 : ℝ) * (R t) ^ 2 := by positivity
      linarith only [hD, ha3, this]
    have hQle : Q t ≤ a := by
      by_contra hgt
      have h1 : a < Q t := not_le.mp hgt
      have h2 : a ^ 3 < (Q t) ^ 3 := pow_lt_pow_left₀ h1 (le_of_lt hapos) (by norm_num)
      linarith only [hQ3le, h2]
    have hRsq : (27 / 4 : ℝ) * (R t) ^ 2 ≤ D₀ := by
      have : 0 ≤ (Q t) ^ 3 := pow_nonneg hQt0 3
      linarith only [hD, this]
    have hRabs : |R t| ≤ (2 / (3 * Real.sqrt 3)) * Real.sqrt D₀ := by
      have hsq : |R t| ^ 2 ≤ ((2 / (3 * Real.sqrt 3)) * Real.sqrt D₀) ^ 2 := by
        rw [sq_abs, mul_pow, div_pow, mul_pow, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 3),
          Real.sq_sqrt (le_of_lt hD₀pos)]
        linarith only [hRsq]
      have hpos : 0 ≤ (2 / (3 * Real.sqrt 3)) * Real.sqrt D₀ := by positivity
      nlinarith only [hsq, abs_nonneg (R t), hpos]
    exact ⟨hQle, hRabs⟩
  -- Helper for Φ(t) = √(a - Q t) on any [0, T'] ⊆ [0, T] where R < 0
  have hphi_on : ∀ T' : ℝ, 0 ≤ T' → T' ≤ T → (∀ t ∈ Set.Icc (0 : ℝ) T', R t < 0) →
      (∀ t ∈ Set.Icc (0 : ℝ) T', Q₀ ≤ Q t ∧ Q t < a) ∧
      (∀ t ∈ Set.Icc (0 : ℝ) T',
        HasDerivAt (fun s => Real.sqrt (a - Q s))
          (-(Real.sqrt (a ^ 2 + a * Q t + (Q t) ^ 2) / Real.sqrt 3)) t) ∧
      (∀ t ∈ Set.Icc (0 : ℝ) T',
        -a ≤ -(Real.sqrt (a ^ 2 + a * Q t + (Q t) ^ 2) / Real.sqrt 3) ∧
        -(Real.sqrt (a ^ 2 + a * Q t + (Q t) ^ 2) / Real.sqrt 3) ≤ -(a / Real.sqrt 3)) ∧
      (∀ t ∈ Set.Icc (0 : ℝ) T',
        Real.sqrt (a - Q₀) - a * t ≤ Real.sqrt (a - Q t) ∧
        Real.sqrt (a - Q t) ≤ Real.sqrt (a - Q₀) - (a / Real.sqrt 3) * t) := by
    intro T' hT'0 hT'T hRneg
    have hQge : ∀ t ∈ Set.Icc (0 : ℝ) T', Q₀ ≤ Q t := by
      intro t ht
      have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := (0 : ℝ)) (b := t)
        (f := Q) (f' := fun s => -3 * R s)
        (fun s hs => by
          rw [Set.uIcc_of_le ht.1] at hs
          exact (hode s ⟨hs.1, le_trans (le_trans hs.2 ht.2) hT'T⟩).1)
        ((continuousOn_const.mul (hcontR.mono fun s hs => ⟨hs.1, le_trans (le_trans hs.2 ht.2) hT'T⟩)).intervalIntegrable_of_Icc ht.1)
      have hnn : 0 ≤ ∫ s in (0 : ℝ)..t, (-3 * R s) :=
        intervalIntegral.integral_nonneg ht.1 fun s hs => by
          have := hRneg s ⟨hs.1, le_trans hs.2 ht.2⟩; linarith only [this]
      rw [hQat0] at hftc; linarith only [hftc, hnn]
    have hQlt : ∀ t ∈ Set.Icc (0 : ℝ) T', Q t < a := by
      intro t ht
      have hD := hD_const t ⟨ht.1, le_trans ht.2 hT'T⟩
      unfold eigenD at hD
      have hRsq : 0 < (R t) ^ 2 := sq_pos_of_ne_zero (ne_of_lt (hRneg t ht))
      have hQ3lt : (Q t) ^ 3 < a ^ 3 := by linarith only [hD, ha3, hRsq]
      by_contra hge
      have h1 : a ≤ Q t := not_lt.mp hge
      have h2 : a ^ 3 ≤ (Q t) ^ 3 := pow_le_pow_left₀ (le_of_lt hapos) h1 3
      linarith only [hQ3lt, h2]
    have hdPhi : ∀ t ∈ Set.Icc (0 : ℝ) T',
        HasDerivAt (fun s => Real.sqrt (a - Q s))
          (-(Real.sqrt (a ^ 2 + a * Q t + (Q t) ^ 2) / Real.sqrt 3)) t := by
      intro t ht
      have htT : t ∈ Set.Icc 0 T := ⟨ht.1, le_trans ht.2 hT'T⟩
      have hdiff_pos : 0 < a - Q t := by linarith only [hQlt t ht]
      have hd1 : HasDerivAt (fun s => a - Q s) (3 * R t) t := by
        have h := (hode t htT).1.const_sub a
        refine h.congr_deriv ?_; ring
      have hd2 := hasDerivAt_comp_sqrt_m33 hd1 hdiff_pos
      refine hd2.congr_deriv ?_
      have hD := hD_const t htT
      unfold eigenD at hD
      have hRneg_t : R t < 0 := hRneg t ht
      have hpoly_pos : 0 < a ^ 2 + a * Q t + (Q t) ^ 2 := by
        have hQt0 : 0 ≤ Q t := le_trans hQ₀ (hQge t ht)
        nlinarith only [hapos, hQt0]
      have h3R_sq : (-3 * R t) ^ 2 = (4 / 3 : ℝ) * ((a - Q t) * (a ^ 2 + a * Q t + (Q t) ^ 2)) := by
        have hfac : a ^ 3 - (Q t) ^ 3 = (a - Q t) * (a ^ 2 + a * Q t + (Q t) ^ 2) := by ring
        linarith only [hD, ha3, hfac]
      have h3R_eq : -3 * R t =
          (2 / Real.sqrt 3) * (Real.sqrt (a - Q t) * Real.sqrt (a ^ 2 + a * Q t + (Q t) ^ 2)) := by
        have hrhs_sq : ((2 / Real.sqrt 3) * (Real.sqrt (a - Q t) * Real.sqrt (a ^ 2 + a * Q t + (Q t) ^ 2))) ^ 2 =
            (-3 * R t) ^ 2 := by
          rw [mul_pow, div_pow, mul_pow, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 3),
            Real.sq_sqrt (le_of_lt hdiff_pos), Real.sq_sqrt (le_of_lt hpoly_pos), h3R_sq]
          ring
        have hl_nn : 0 ≤ -3 * R t := by linarith only [hRneg_t]
        have hr_nn : 0 ≤ (2 / Real.sqrt 3) * (Real.sqrt (a - Q t) * Real.sqrt (a ^ 2 + a * Q t + (Q t) ^ 2)) := by
          positivity
        nlinarith only [hrhs_sq, hl_nn, hr_nn]
      have hsq3ne : Real.sqrt 3 ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr (by norm_num))
      have hsqdne : Real.sqrt (a - Q t) ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hdiff_pos)
      have hR_eq : 3 * R t = -((2 / Real.sqrt 3) * (Real.sqrt (a - Q t) * Real.sqrt (a ^ 2 + a * Q t + (Q t) ^ 2))) := by
        linarith only [h3R_eq]
      rw [hR_eq]; field_simp [hsq3ne, hsqdne]
    have hPhi_bds : ∀ t ∈ Set.Icc (0 : ℝ) T',
        -a ≤ -(Real.sqrt (a ^ 2 + a * Q t + (Q t) ^ 2) / Real.sqrt 3) ∧
        -(Real.sqrt (a ^ 2 + a * Q t + (Q t) ^ 2) / Real.sqrt 3) ≤ -(a / Real.sqrt 3) := by
      intro t ht
      have hQt0 : 0 ≤ Q t := le_trans hQ₀ (hQge t ht)
      have hQtlt : Q t < a := hQlt t ht
      have hpoly_lb : a ^ 2 ≤ a ^ 2 + a * Q t + (Q t) ^ 2 := by nlinarith only [hapos, hQt0]
      have hpoly_ub : a ^ 2 + a * Q t + (Q t) ^ 2 ≤ 3 * a ^ 2 := by nlinarith only [hapos, hQt0, hQtlt]
      have hsq3pos : 0 < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
      have hlo : a ≤ Real.sqrt (a ^ 2 + a * Q t + (Q t) ^ 2) := by
        calc a = Real.sqrt (a ^ 2) := (Real.sqrt_sq (le_of_lt hapos)).symm
          _ ≤ Real.sqrt (a ^ 2 + a * Q t + (Q t) ^ 2) := Real.sqrt_le_sqrt hpoly_lb
      have hhi : Real.sqrt (a ^ 2 + a * Q t + (Q t) ^ 2) ≤ Real.sqrt 3 * a := by
        calc Real.sqrt (a ^ 2 + a * Q t + (Q t) ^ 2)
            ≤ Real.sqrt (3 * a ^ 2) := Real.sqrt_le_sqrt hpoly_ub
          _ = Real.sqrt 3 * Real.sqrt (a ^ 2) := Real.sqrt_mul (by norm_num : (0 : ℝ) ≤ 3) _
          _ = Real.sqrt 3 * a := by rw [Real.sqrt_sq (le_of_lt hapos)]
      constructor
      · have h1 : Real.sqrt (a ^ 2 + a * Q t + (Q t) ^ 2) / Real.sqrt 3 ≤ a := by
          rw [div_le_iff₀ hsq3pos]; linarith only [hhi]
        linarith only [h1]
      · have h1 : a / Real.sqrt 3 ≤ Real.sqrt (a ^ 2 + a * Q t + (Q t) ^ 2) / Real.sqrt 3 :=
          div_le_div_of_nonneg_right hlo (le_of_lt hsq3pos)
        linarith only [h1]
    have hPhi_lin : ∀ t ∈ Set.Icc (0 : ℝ) T',
        Real.sqrt (a - Q₀) - a * t ≤ Real.sqrt (a - Q t) ∧
        Real.sqrt (a - Q t) ≤ Real.sqrt (a - Q₀) - (a / Real.sqrt 3) * t := by
      intro t ht
      have hc_sub : ContinuousOn Q (Set.Icc 0 t) :=
        hcontQ.mono fun s hs => ⟨hs.1, le_trans (le_trans hs.2 ht.2) hT'T⟩
      have hc_dPhi : ContinuousOn
          (fun s => -(Real.sqrt (a ^ 2 + a * Q s + (Q s) ^ 2) / Real.sqrt 3)) (Set.Icc 0 t) := by
        fun_prop
      have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := (0 : ℝ)) (b := t)
        (f := fun s => Real.sqrt (a - Q s))
        (f' := fun s => -(Real.sqrt (a ^ 2 + a * Q s + (Q s) ^ 2) / Real.sqrt 3))
        (fun s hs => by rw [Set.uIcc_of_le ht.1] at hs; exact hdPhi s ⟨hs.1, le_trans hs.2 ht.2⟩)
        (hc_dPhi.intervalIntegrable_of_Icc ht.1)
      have hlo := intervalIntegral.integral_mono_on (μ := volume) ht.1
        (intervalIntegrable_const (c := -a))
        (hc_dPhi.intervalIntegrable_of_Icc ht.1)
        (fun s hs => (hPhi_bds s ⟨hs.1, le_trans hs.2 ht.2⟩).1)
      have hhi := intervalIntegral.integral_mono_on (μ := volume) ht.1
        (hc_dPhi.intervalIntegrable_of_Icc ht.1)
        (intervalIntegrable_const (c := -(a / Real.sqrt 3)))
        (fun s hs => (hPhi_bds s ⟨hs.1, le_trans hs.2 ht.2⟩).2)
      rw [intervalIntegral.integral_const, sub_zero, smul_eq_mul] at hlo hhi
      rw [hftc, hQat0] at hlo hhi
      constructor <;> linarith only [hlo, hhi]
    exact ⟨fun t ht => ⟨hQge t ht, hQlt t ht⟩, hdPhi, hPhi_bds, hPhi_lin⟩
  refine ⟨hD₀pos, hapos, ha3, hD_const, hbounds, ?_, ?_⟩
  · -- Strict negativity R < 0 on [0, T]
    intro hRneg
    rcases hphi_on T (le_of_lt hT) (le_refl T) hRneg with ⟨hQ_rg, hdPhi, hPhi_bds, hPhi_lin⟩
    refine ⟨hQ_rg, hdPhi, hPhi_bds, hPhi_lin, ?_, ?_⟩
    · have hT_hi := (hPhi_lin T ⟨le_of_lt hT, le_refl T⟩).2
      have hPhi_pos : 0 < Real.sqrt (a - Q T) :=
        Real.sqrt_pos.mpr (by linarith only [(hQ_rg T ⟨le_of_lt hT, le_refl T⟩).2])
      have h1 : (a / Real.sqrt 3) * T < Real.sqrt (a - Q₀) := by linarith only [hT_hi, hPhi_pos]
      have hsq3pos : 0 < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
      rw [lt_div_iff₀ hapos]
      have h2 : a * T < Real.sqrt 3 * Real.sqrt (a - Q₀) := by
        have := mul_lt_mul_of_pos_left h1 hsq3pos
        have hl : Real.sqrt 3 * ((a / Real.sqrt 3) * T) = a * T := by
          field_simp [ne_of_gt hsq3pos]
        linarith only [this, hl]
      linarith only [h2]
    · intro hQ₀pos
      have hcR' : ContinuousOn (fun s => (2 / 3 : ℝ) * (Q s) ^ 2) (Set.Icc 0 T) := by fun_prop
      have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := (0 : ℝ)) (b := T)
        (f := R) (f' := fun s => (2 / 3 : ℝ) * (Q s) ^ 2)
        (fun s hs => by rw [Set.uIcc_of_le (le_of_lt hT)] at hs; exact (hode s hs).2)
        (hcR'.intervalIntegrable_of_Icc (le_of_lt hT))
      have hlb := intervalIntegral.integral_mono_on (μ := volume) (f := fun _ => (2 / 3 : ℝ) * Q₀ ^ 2)
        (le_of_lt hT) intervalIntegrable_const
        (hcR'.intervalIntegrable_of_Icc (le_of_lt hT)) fun s hs => by
          have hQs := (hQ_rg s hs).1
          nlinarith only [hQs, hQ₀pos]
      rw [intervalIntegral.integral_const, sub_zero, smul_eq_mul, hftc, hRat0] at hlb
      have hRT : R T < 0 := hRneg T ⟨le_of_lt hT, le_refl T⟩
      have habsR0 : |R₀| = -R₀ := abs_of_neg hR₀
      rw [habsR0, lt_div_iff₀ (by positivity : (0 : ℝ) < 2 * Q₀ ^ 2)]
      linarith only [hlb, hRT]
  · -- Exact first crossing R < 0 on [0, T) and R T = 0
    intro hRneg_lt hRT0
    have hQT_ge : Q₀ ≤ Q T := by
      have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := (0 : ℝ)) (b := T)
        (f := Q) (f' := fun s => -3 * R s)
        (fun s hs => by rw [Set.uIcc_of_le (le_of_lt hT)] at hs; exact (hode s hs).1)
        ((continuousOn_const.mul hcontR).intervalIntegrable_of_Icc (le_of_lt hT))
      have hnn : 0 ≤ ∫ s in (0 : ℝ)..T, (-3 * R s) :=
        intervalIntegral.integral_nonneg (le_of_lt hT) fun s hs => by
          rcases eq_or_lt_of_le hs.2 with rfl | hlt
          · rw [hRT0]; norm_num
          · have := hRneg_lt s ⟨hs.1, hlt⟩; linarith only [this]
      rw [hQat0] at hftc; linarith only [hftc, hnn]
    have hQT : Q T = a := by
      have hD := hD_const T ⟨le_of_lt hT, le_refl T⟩
      unfold eigenD at hD
      rw [hRT0] at hD
      have hQ3 : (Q T) ^ 3 = a ^ 3 := by linarith only [hD, ha3]
      have hQT0 : 0 ≤ Q T := le_trans hQ₀ hQT_ge
      by_contra hne
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · have := pow_lt_pow_left₀ hlt hQT0 (by norm_num : 3 ≠ 0); linarith only [hQ3, this]
      · have := pow_lt_pow_left₀ hgt (le_of_lt hapos) (by norm_num : 3 ≠ 0); linarith only [hQ3, this]
    have hdRT : HasDerivAt R ((2 / 3 : ℝ) * a ^ 2) T := by
      have h := (hode T ⟨le_of_lt hT, le_refl T⟩).2
      rwa [hQT] at h
    -- Pass to limit t → T⁻ in the linear upper/lower bounds for √(a - Q t)
    have hlin_lt : ∀ t ∈ Set.Ico (0 : ℝ) T,
        Real.sqrt (a - Q₀) - a * t ≤ Real.sqrt (a - Q t) ∧
        Real.sqrt (a - Q t) ≤ Real.sqrt (a - Q₀) - (a / Real.sqrt 3) * t := by
      intro t ht
      have h := (hphi_on t ht.1 (le_of_lt ht.2) fun s hs => hRneg_lt s ⟨hs.1, lt_of_le_of_lt hs.2 ht.2⟩).2.2.2
      exact h t ⟨ht.1, le_refl t⟩
    have hcPhi_T : ContinuousOn (fun s => Real.sqrt (a - Q s)) (Set.Icc 0 T) := by fun_prop
    have hPhi_tend : Tendsto (fun s => Real.sqrt (a - Q s)) (nhdsWithin T (Set.Iio T)) (nhds 0) := by
      have h1 : Tendsto (fun s => Real.sqrt (a - Q s)) (nhdsWithin T (Set.Ioo 0 T)) (nhds 0) := by
        have h2 := (hcPhi_T T ⟨le_of_lt hT, le_refl T⟩).mono_left
          (nhdsWithin_mono T Set.Ioo_subset_Icc_self)
        simpa [hQT] using h2
      have hnhds : nhdsWithin T (Set.Ioo 0 T) = nhdsWithin T (Set.Iio T) := by
        rw [nhdsWithin_eq_iff_eventuallyEqSet]
        filter_upwards [Ioi_mem_nhds hT] with x hx
        exact propext ⟨fun h => h.2, fun h => ⟨hx, h⟩⟩
      rwa [hnhds] at h1
    have hneBot : Filter.NeBot (nhdsWithin T (Set.Iio T)) :=
      mem_closure_iff_nhdsWithin_neBot.mp (by rw [closure_Iio]; exact le_refl T)
    have hlow_T : Real.sqrt (a - Q₀) - a * T ≤ 0 := by
      have hL : Tendsto (fun s => Real.sqrt (a - Q₀) - a * s) (nhdsWithin T (Set.Iio T))
          (nhds (Real.sqrt (a - Q₀) - a * T)) :=
        ((continuous_const.sub (continuous_const.mul continuous_id)).continuousAt).tendsto.mono_left
          nhdsWithin_le_nhds
      refine le_of_tendsto_of_tendsto hL hPhi_tend ?_
      filter_upwards [nhdsWithin_le_nhds (Ioi_mem_nhds hT), self_mem_nhdsWithin] with s hs0 hsT
      exact (hlin_lt s ⟨le_of_lt hs0, hsT⟩).1
    have hhi_T : 0 ≤ Real.sqrt (a - Q₀) - (a / Real.sqrt 3) * T := by
      have hR : Tendsto (fun s => Real.sqrt (a - Q₀) - (a / Real.sqrt 3) * s)
          (nhdsWithin T (Set.Iio T)) (nhds (Real.sqrt (a - Q₀) - (a / Real.sqrt 3) * T)) :=
        ((continuous_const.sub (continuous_const.mul continuous_id)).continuousAt).tendsto.mono_left
          nhdsWithin_le_nhds
      refine le_of_tendsto_of_tendsto hPhi_tend hR ?_
      filter_upwards [nhdsWithin_le_nhds (Ioi_mem_nhds hT), self_mem_nhdsWithin] with s hs0 hsT
      exact (hlin_lt s ⟨le_of_lt hs0, hsT⟩).2
    have hT_lb : Real.sqrt (a - Q₀) / a ≤ T := by
      rw [div_le_iff₀ hapos]; linarith only [hlow_T]
    have hT_ub : T ≤ Real.sqrt 3 * Real.sqrt (a - Q₀) / a := by
      have hsq3pos : 0 < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
      rw [le_div_iff₀ hapos]
      have h1 : (a / Real.sqrt 3) * T ≤ Real.sqrt (a - Q₀) := by linarith only [hhi_T]
      have h2 := mul_le_mul_of_nonneg_left h1 (le_of_lt hsq3pos)
      have hl : Real.sqrt 3 * ((a / Real.sqrt 3) * T) = a * T := by
        field_simp [ne_of_gt hsq3pos]
      linarith only [h2, hl]
    exact ⟨hQT, hdRT, by positivity, hT_lb, hT_ub⟩

private lemma thm82_part_d :
    (∀ (Q R Q' R' : ℝ → ℝ) (T θ Q₀ R₀ : ℝ),
      0 < T → 0 < θ → 0 < Q₀ → R₀ < 0 → Q 0 = Q₀ → R 0 = R₀ →
      ContinuousOn Q' (Set.Icc 0 T) → ContinuousOn R' (Set.Icc 0 T) →
      (∀ t ∈ Set.Icc (0 : ℝ) T,
        HasDerivAt Q (Q' t) t ∧ HasDerivAt R (R' t) t ∧
        -3 * R t ≤ Q' t ∧ θ * (2 / 3 : ℝ) * (Q t) ^ 2 ≤ R' t ∧ R t < 0) →
      T < 3 * |R₀| / (2 * θ * Q₀ ^ 2)) ∧
    (let S : Mat3 := Matrix.diagonal ![(2 : ℝ), -1, -1]
     let ω : Vec3 := ![(4 : ℝ), 0, 0]
     let A : Mat3 := S + skewOfOmega ω
     let P₀ : Mat3 := Matrix.diagonal ![-(2 / 21 : ℝ), 1 / 21, 1 / 21]
     A.trace = 0 ∧ P₀ᵀ = P₀ ∧ P₀.trace = 0 ∧
     invQ A = 1 ∧ invR A = -10 ∧ vieillefosseD A = 676 ∧
     (2 / 3 : ℝ) * (invQ A) ^ 2 + (S * S * P₀).trace + (1 / 4 : ℝ) * quadForm ω P₀ = 0) := by
  constructor
  · intro Q R Q' R' T θ Q₀ R₀ hT hθ hQ₀ hR₀ hQat0 hRat0 hcQ' hcR' hode
    have hQge : ∀ t ∈ Set.Icc (0 : ℝ) T, Q₀ ≤ Q t := by
      intro t ht
      have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := (0 : ℝ)) (b := t)
        (f := Q) (f' := Q')
        (fun s hs => by rw [Set.uIcc_of_le ht.1] at hs; exact (hode s ⟨hs.1, le_trans hs.2 ht.2⟩).1)
        ((hcQ'.mono fun s hs => ⟨hs.1, le_trans hs.2 ht.2⟩).intervalIntegrable_of_Icc ht.1)
      have hnn : 0 ≤ ∫ s in (0 : ℝ)..t, Q' s :=
        intervalIntegral.integral_nonneg ht.1 fun s hs => by
          have h := hode s ⟨hs.1, le_trans hs.2 ht.2⟩; linarith only [h.2.2.1, h.2.2.2.2]
      rw [hQat0] at hftc; linarith only [hftc, hnn]
    have hftcR := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := (0 : ℝ)) (b := T)
      (f := R) (f' := R')
      (fun s hs => by rw [Set.uIcc_of_le (le_of_lt hT)] at hs; exact (hode s hs).2.1)
      (hcR'.intervalIntegrable_of_Icc (le_of_lt hT))
    have hlb := intervalIntegral.integral_mono_on (μ := volume)
      (f := fun _ => θ * (2 / 3 : ℝ) * Q₀ ^ 2)
      (le_of_lt hT) intervalIntegrable_const
      (hcR'.intervalIntegrable_of_Icc (le_of_lt hT)) fun s hs => by
        have hQs := hQge s hs
        have hR's := (hode s hs).2.2.2.1
        have hsq : Q₀ ^ 2 ≤ (Q s) ^ 2 := by nlinarith only [hQs, hQ₀]
        have hmul : θ * (2 / 3 : ℝ) * Q₀ ^ 2 ≤ θ * (2 / 3 : ℝ) * (Q s) ^ 2 :=
          mul_le_mul_of_nonneg_left hsq (by positivity)
        linarith only [hmul, hR's]
    rw [intervalIntegral.integral_const, sub_zero, smul_eq_mul, hftcR, hRat0] at hlb
    have hRT : R T < 0 := (hode T ⟨le_of_lt hT, le_refl T⟩).2.2.2.2
    have habsR0 : |R₀| = -R₀ := abs_of_neg hR₀
    rw [habsR0, lt_div_iff₀ (by positivity : (0 : ℝ) < 2 * θ * Q₀ ^ 2)]
    linarith only [hlb, hRT]
  · intro S ω A P₀
    have hbr := thm82_bridge 2 (-1) (-1) 4 0 0 (by norm_num)
    have hQ : invQ A = 1 := by
      rw [hbr.2.2.2.2.1]; unfold eigenQ strainNormSq; norm_num
    have hR : invR A = -10 := by
      have h := (hbr.2.2.2.2.2 (by norm_num)).1
      rw [h]; unfold eigenR eigenSigma; norm_num
    have hD : vieillefosseD A = 676 := by
      have h := (hbr.2.2.2.2.2 (by norm_num)).2
      rw [h, hQ, hR]; unfold eigenD; norm_num
    have hPsym : P₀ᵀ = P₀ := by
      ext i j; fin_cases i <;> fin_cases j <;> simp [P₀]
    have hPtr : P₀.trace = 0 := by
      simp [P₀, Matrix.trace, Matrix.diag, Fin.sum_univ_three]; norm_num
    have hRdot : (2 / 3 : ℝ) * (invQ A) ^ 2 + (S * S * P₀).trace + (1 / 4 : ℝ) * quadForm ω P₀ = 0 := by
      rw [hQ]
      have htr2 : (S * S * P₀).trace = -(6 / 21 : ℝ) := by
        simp [S, P₀, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three]; norm_num
      have hqf : quadForm ω P₀ = -(32 / 21 : ℝ) := by
        simp [quadForm, ω, P₀, Fin.sum_univ_three]; norm_num
      rw [htr2, hqf]; norm_num
    exact ⟨hbr.1, hPsym, hPtr, hQ, hR, hD, hRdot⟩

/-- **Theorem 82 (Universal Topological Reconnection Flip Geometry & Restricted-Euler Self-Quenching Spiral):**
1. **Module 27 Bridge & Part (a) — Extensional-Tube (`c₁² = 1`) Geometry & Unconditional Sign-Lock:**
   - Exact bridge proving `eigenQ, eigenR, eigenD` equal Module 27's `invQ A, invR A, vieillefosseD A`
     for `A = diag(λ₁, λ₂, λ₃) + skewOfOmega ω`.
   - Simplicial `(α, β)` cone parameterization, exact `2×` stretching-ceiling jump (`1/√6 → √(2/3)`),
     exact eigen-aligned cancellation `-R = λ_j (λ_j² + Q)` and Vieillefosse factorization
     `D = (Q + 3 λ_j²)² (Q + (3/4) λ_j²)` for all three principal axes, and unconditional
     extensional sign-lock (`R < 0, D > 0` for every `Q > -(3/4) λ₁²`, with `-R ≥ S₂^(3/2)/(6√6)`
     and `D ≥ S₂³/32` for `Q ≥ 0`).
2. **Part (b) — Sharp Imperfect-Alignment (`c₁² < 1`) Thresholds & 1st-Quadrant De-alignment:**
   - Sharp 1-parameter (`(3 c₁² - 2)/√6`, simultaneously attained at biaxial `(1, 1, -2)`) and
     2-parameter positive-cone (`min(3 c₁² - 1, 1 - 3 c₃²)/√6`) lower bounds on `σ̂` and `-R/S₂^(3/2)`,
     exact sign-lock thresholds (`c₁² > 2/3 + 2/(9(2 Q_n + 1))`), and the 1st-quadrant (`Q ≥ 0, R ≥ 0`)
     de-alignment corollary (`c₁² ≤ 8/9`).
3. **Part (c) — Exact Restricted-Euler 2nd-Quadrant Self-Quenching Spiral & Crossing Time:**
   - Exact `HasDerivAt` invariant conservation `D(t) = D₀`, singularity-free ODE for
     `Φ(t) = √(a - Q(t))` (`a = D₀^(1/3)`), `Φ'(t) = -√(a² + aQ + Q²)/√3 ∈ [-a, -a/√3]`,
     strict upper bound `T < √3 √(a - Q₀)/a` (and `T < 3 |R₀|/(2 Q₀²)` for `Q₀ > 0`), and exact
     first-crossing bracket `T ∈ [√(a - Q₀)/a, √3 √(a - Q₀)/a]` with `Q(T) = a, Ṙ(T) = (2/3) a² > 0`.
4. **Part (d) — Honest Nonlocal Pressure-Hessian Audit:**
   - Bounded-nonlocal-forcing crossing bound `T < 3 |R₀|/(2 θ Q₀²)` and explicit symmetric
     traceless `Π° = diag(-2/21, 1/21, 1/21)` stalling `Ṙ_full = 0` at `S = diag(2, -1, -1)`,
     `ω = (4, 0, 0)` (`Q = 1, R = -10, D = 676`). -/
theorem topological_reconnection_flip_and_restricted_euler_spiral :
    -- Module 27 eigen-basis bridge
    (∀ (l1 l2 l3 w1 w2 w3 : ℝ), l1 + l2 + l3 = 0 →
      let S : Mat3 := Matrix.diagonal ![l1, l2, l3]
      let ω : Vec3 := ![w1, w2, w3]
      let A : Mat3 := S + skewOfOmega ω
      let wn2 : ℝ := w1 ^ 2 + w2 ^ 2 + w3 ^ 2
      A.trace = 0 ∧
      PressureHessianVieillefosseAndSelfDecompression.symPart A = S ∧
      vortVec A = ω ∧
      hsNormSq S = strainNormSq l1 l2 l3 ∧
      invQ A = eigenQ l1 l2 l3 wn2 ∧
      (0 < wn2 →
        invR A = eigenR l1 l2 l3 (w1 ^ 2 / wn2) (w2 ^ 2 / wn2) (w3 ^ 2 / wn2) wn2 ∧
        vieillefosseD A = eigenD (invQ A) (invR A))) ∧
    -- Part (a): Extensional-tube identity, 2× stretching jump & unconditional sign-lock
    (∀ (l1 l2 l3 w2 : ℝ), l2 ≤ l1 → l3 ≤ l2 → l1 + l2 + l3 = 0 →
      let S2 : ℝ := strainNormSq l1 l2 l3
      0 < S2 →
      let α : ℝ := (l1 - l2) / 3
      let β : ℝ := (l2 - l3) / 3
      let Q : ℝ := eigenQ l1 l2 l3 w2
      0 ≤ α ∧ 0 ≤ β ∧
      l1 = 2 * α + β ∧ l2 = -α + β ∧ l3 = -α - 2 * β ∧
      S2 = 6 * (α ^ 2 + α * β + β ^ 2) ∧ 0 < l1 ∧
      1 / Real.sqrt 6 ≤ l1 / Real.sqrt S2 ∧
      l1 / Real.sqrt S2 ≤ Real.sqrt (2 / 3) ∧
      |l2 / Real.sqrt S2| ≤ 1 / Real.sqrt 6 ∧
      (-eigenR l1 l2 l3 1 0 0 w2 = l1 * (l1 ^ 2 + Q) ∧
        eigenD Q (eigenR l1 l2 l3 1 0 0 w2) = (Q + 3 * l1 ^ 2) ^ 2 * (Q + (3 / 4 : ℝ) * l1 ^ 2)) ∧
      (-eigenR l1 l2 l3 0 1 0 w2 = l2 * (l2 ^ 2 + Q) ∧
        eigenD Q (eigenR l1 l2 l3 0 1 0 w2) = (Q + 3 * l2 ^ 2) ^ 2 * (Q + (3 / 4 : ℝ) * l2 ^ 2)) ∧
      (-eigenR l1 l2 l3 0 0 1 w2 = l3 * (l3 ^ 2 + Q) ∧
        eigenD Q (eigenR l1 l2 l3 0 0 1 w2) = (Q + 3 * l3 ^ 2) ^ 2 * (Q + (3 / 4 : ℝ) * l3 ^ 2)) ∧
      (-(3 / 4 : ℝ) * l1 ^ 2 < Q →
        eigenR l1 l2 l3 1 0 0 w2 < 0 ∧ 0 < eigenD Q (eigenR l1 l2 l3 1 0 0 w2)) ∧
      (0 ≤ Q →
        (1 / (6 * Real.sqrt 6)) * (S2 * Real.sqrt S2) ≤ -eigenR l1 l2 l3 1 0 0 w2 ∧
        (1 / 32 : ℝ) * S2 ^ 3 ≤ eigenD Q (eigenR l1 l2 l3 1 0 0 w2))) ∧
    -- Part (b): Sharp imperfect-alignment thresholds & 1st-quadrant de-alignment
    ((∀ (l1 l2 l3 c1s c2s c3s w2 : ℝ),
        l2 ≤ l1 → l3 ≤ l2 → l1 + l2 + l3 = 0 →
        let S2 : ℝ := strainNormSq l1 l2 l3
        0 < S2 →
        0 ≤ c1s → 0 ≤ c2s → 0 ≤ c3s → c1s + c2s + c3s = 1 → 0 ≤ w2 →
        let Q : ℝ := eigenQ l1 l2 l3 w2
        let Q_norm : ℝ := Q / S2
        let σ_hat : ℝ := eigenSigma l1 l2 l3 c1s c2s c3s / Real.sqrt S2
        let R : ℝ := eigenR l1 l2 l3 c1s c2s c3s w2
        (3 * c1s - 2) / Real.sqrt 6 ≤ σ_hat ∧
        (1 / Real.sqrt 6) * ((Q_norm + 1 / 2) * (3 * c1s - 2) - 1 / 3) ≤ -R / (S2 * Real.sqrt S2) ∧
        (0 < 2 * Q_norm + 1 → 2 / 3 + 2 / (9 * (2 * Q_norm + 1)) < c1s →
          R < 0 ∧ (0 ≤ Q_norm → 0 < eigenD Q R)) ∧
        (1 / 3 ≤ c1s → c3s ≤ 1 / 3 →
          min (3 * c1s - 1) (1 - 3 * c3s) / Real.sqrt 6 ≤ σ_hat ∧
          (1 / Real.sqrt 6) * ((Q_norm + 1 / 2) * min (3 * c1s - 1) (1 - 3 * c3s) - 1 / 3) ≤
            -R / (S2 * Real.sqrt S2) ∧
          (0 < 2 * Q_norm + 1 → 2 / (3 * (2 * Q_norm + 1)) < min (3 * c1s - 1) (1 - 3 * c3s) →
            R < 0 ∧ (0 ≤ Q_norm → 0 < eigenD Q R))) ∧
        (0 ≤ Q → 0 ≤ R →
          c1s ≤ 2 / 3 + 2 / (9 * (2 * Q_norm + 1)) ∧ c1s ≤ 8 / 9 ∧
          min (3 * c1s - 1) (1 - 3 * c3s) ≤ 2 / (3 * (2 * Q_norm + 1)))) ∧
      (∀ (c1s w2 : ℝ), 0 ≤ c1s → c1s ≤ 1 → 0 ≤ w2 →
        let S2 : ℝ := strainNormSq 1 1 (-2)
        let Q_norm : ℝ := eigenQ 1 1 (-2) w2 / S2
        eigenSigma 1 1 (-2) c1s 0 (1 - c1s) / Real.sqrt S2 = (3 * c1s - 2) / Real.sqrt 6 ∧
        -eigenR 1 1 (-2) c1s 0 (1 - c1s) w2 / (S2 * Real.sqrt S2) =
          (1 / Real.sqrt 6) * ((Q_norm + 1 / 2) * (3 * c1s - 2) - 1 / 3))) ∧
    -- Part (c): Exact Restricted-Euler 2nd-quadrant spiral & finite crossing time
    (∀ (Q R : ℝ → ℝ) (T Q₀ R₀ : ℝ),
      0 < T → 0 ≤ Q₀ → R₀ < 0 → Q 0 = Q₀ → R 0 = R₀ →
      (∀ t ∈ Set.Icc (0 : ℝ) T,
        HasDerivAt Q (-3 * R t) t ∧ HasDerivAt R ((2 / 3 : ℝ) * (Q t) ^ 2) t) →
      let D₀ : ℝ := eigenD Q₀ R₀
      let a : ℝ := D₀ ^ (1 / 3 : ℝ)
      0 < D₀ ∧ 0 < a ∧ a ^ 3 = D₀ ∧
      (∀ t ∈ Set.Icc (0 : ℝ) T, eigenD (Q t) (R t) = D₀) ∧
      (∀ t ∈ Set.Icc (0 : ℝ) T, 0 ≤ Q t →
        Q t ≤ a ∧ |R t| ≤ (2 / (3 * Real.sqrt 3)) * Real.sqrt D₀) ∧
      ((∀ t ∈ Set.Icc (0 : ℝ) T, R t < 0) →
        (∀ t ∈ Set.Icc (0 : ℝ) T, Q₀ ≤ Q t ∧ Q t < a) ∧
        (∀ t ∈ Set.Icc (0 : ℝ) T,
          HasDerivAt (fun s => Real.sqrt (a - Q s))
            (-(Real.sqrt (a ^ 2 + a * Q t + (Q t) ^ 2) / Real.sqrt 3)) t) ∧
        (∀ t ∈ Set.Icc (0 : ℝ) T,
          -a ≤ -(Real.sqrt (a ^ 2 + a * Q t + (Q t) ^ 2) / Real.sqrt 3) ∧
          -(Real.sqrt (a ^ 2 + a * Q t + (Q t) ^ 2) / Real.sqrt 3) ≤ -(a / Real.sqrt 3)) ∧
        (∀ t ∈ Set.Icc (0 : ℝ) T,
          Real.sqrt (a - Q₀) - a * t ≤ Real.sqrt (a - Q t) ∧
          Real.sqrt (a - Q t) ≤ Real.sqrt (a - Q₀) - (a / Real.sqrt 3) * t) ∧
        T < Real.sqrt 3 * Real.sqrt (a - Q₀) / a ∧
        (0 < Q₀ → T < 3 * |R₀| / (2 * Q₀ ^ 2))) ∧
      ((∀ t ∈ Set.Ico (0 : ℝ) T, R t < 0) → R T = 0 →
        Q T = a ∧
        HasDerivAt R ((2 / 3 : ℝ) * a ^ 2) T ∧ 0 < (2 / 3 : ℝ) * a ^ 2 ∧
        Real.sqrt (a - Q₀) / a ≤ T ∧ T ≤ Real.sqrt 3 * Real.sqrt (a - Q₀) / a)) ∧
    -- Part (d): Honest nonlocal pressure-Hessian audit & explicit stall witness
    ((∀ (Q R Q' R' : ℝ → ℝ) (T θ Q₀ R₀ : ℝ),
        0 < T → 0 < θ → 0 < Q₀ → R₀ < 0 → Q 0 = Q₀ → R 0 = R₀ →
        ContinuousOn Q' (Set.Icc 0 T) → ContinuousOn R' (Set.Icc 0 T) →
        (∀ t ∈ Set.Icc (0 : ℝ) T,
          HasDerivAt Q (Q' t) t ∧ HasDerivAt R (R' t) t ∧
          -3 * R t ≤ Q' t ∧ θ * (2 / 3 : ℝ) * (Q t) ^ 2 ≤ R' t ∧ R t < 0) →
        T < 3 * |R₀| / (2 * θ * Q₀ ^ 2)) ∧
      (let S : Mat3 := Matrix.diagonal ![(2 : ℝ), -1, -1]
       let ω : Vec3 := ![(4 : ℝ), 0, 0]
       let A : Mat3 := S + skewOfOmega ω
       let P₀ : Mat3 := Matrix.diagonal ![-(2 / 21 : ℝ), 1 / 21, 1 / 21]
       A.trace = 0 ∧ P₀ᵀ = P₀ ∧ P₀.trace = 0 ∧
       invQ A = 1 ∧ invR A = -10 ∧ vieillefosseD A = 676 ∧
       (2 / 3 : ℝ) * (invQ A) ^ 2 + (S * S * P₀).trace + (1 / 4 : ℝ) * quadForm ω P₀ = 0)) := by
  exact ⟨thm82_bridge, thm82_part_a, thm82_part_b, thm82_part_c, thm82_part_d⟩

-- ============================================================================
-- Section 3: Theorem 83 — Helical Diagonalization, Bessel–Hardy Floor & Survival
-- ============================================================================

/-- Singularity-free radial Bessel integrand on `[0, R]` for a regular mode
`f(r) = r^k g(r)` (`k = |m| - 1`), equal to `((f'(r))² + (k²/r²) f(r)²) r` on `(0, ∞)`. -/
def besselRegIntegrand (k : ℕ) (g g' : ℝ → ℝ) (r : ℝ) : ℝ :=
  if k = 0 then
    (g' r) ^ 2 * r
  else
    ((k : ℝ) * r ^ (k - 1) * g r + r ^ k * g' r) ^ 2 * r +
      (k : ℝ) ^ 2 * r ^ (2 * k - 1) * (g r) ^ 2

private lemma thm83_part_a :
    (∀ (m : ℤ) (ur ut uz : ℂ),
      cylModeAngForm m ur ut uz =
        (1 / 2 : ℝ) * ((m : ℝ) + 1) ^ 2 * Complex.normSq (helicalPlus ur ut) +
        (1 / 2 : ℝ) * ((m : ℝ) - 1) ^ 2 * Complex.normSq (helicalMinus ur ut) +
        (m : ℝ) ^ 2 * Complex.normSq uz ∧
      (1 / 2 : ℝ) * Complex.normSq (helicalPlus ur ut) +
        (1 / 2 : ℝ) * Complex.normSq (helicalMinus ur ut) =
        Complex.normSq ur + Complex.normSq ut) ∧
    (∀ (m : ℤ) (r : ℝ) (ur ur_r ur_rr ur_zz ut ut_r ut_rr ut_zz : ℂ), 0 < r →
      let lap_r : ℂ :=
        ur_rr + (1 / (r : ℂ)) * ur_r + ur_zz -
          (((m : ℂ) ^ 2 + 1) / ((r : ℂ) ^ 2)) * ur -
          (2 * Complex.I * (m : ℂ) / ((r : ℂ) ^ 2)) * ut
      let lap_t : ℂ :=
        ut_rr + (1 / (r : ℂ)) * ut_r + ut_zz -
          (((m : ℂ) ^ 2 + 1) / ((r : ℂ) ^ 2)) * ut +
          (2 * Complex.I * (m : ℂ) / ((r : ℂ) ^ 2)) * ur
      lap_r + Complex.I * lap_t =
        (ur_rr + Complex.I * ut_rr) + (1 / (r : ℂ)) * (ur_r + Complex.I * ut_r) +
          (ur_zz + Complex.I * ut_zz) -
          ((((m : ℂ) + 1) ^ 2) / ((r : ℂ) ^ 2)) * helicalPlus ur ut ∧
      lap_r - Complex.I * lap_t =
        (ur_rr - Complex.I * ut_rr) + (1 / (r : ℂ)) * (ur_r - Complex.I * ut_r) +
          (ur_zz - Complex.I * ut_zz) -
          ((((m : ℂ) - 1) ^ 2) / ((r : ℂ) ^ 2)) * helicalMinus ur ut) ∧
    ((∀ (ur ut uz : ℂ),
        cylModeAngForm 1 ur ut uz = 0 ↔ helicalPlus ur ut = 0 ∧ uz = 0) ∧
      (∀ c : ℂ,
        cylModeAngForm 1 (-Complex.I * c) c 0 = 0 ∧
        Complex.normSq (-Complex.I * c) + Complex.normSq c = 2 * Complex.normSq c) ∧
      (∀ (m : ℤ) (ur ut uz : ℂ), m ≠ 0 →
        ((|(m : ℝ)| - 1) ^ 2) * (Complex.normSq ur + Complex.normSq ut + Complex.normSq uz) ≤
          cylModeAngForm m ur ut uz ∧
        (2 ≤ m.natAbs → (ur ≠ 0 ∨ ut ≠ 0 ∨ uz ≠ 0) → 0 < cylModeAngForm m ur ut uz)) ∧
      (∀ (m : ℤ) (c : ℂ), 0 < m →
        cylModeAngForm m (-Complex.I * c) c 0 =
          ((|(m : ℝ)| - 1) ^ 2) *
            (Complex.normSq (-Complex.I * c) + Complex.normSq c + Complex.normSq 0)) ∧
      (∀ (m : ℤ) (c : ℂ), m < 0 →
        cylModeAngForm m (Complex.I * c) c 0 =
          ((|(m : ℝ)| - 1) ^ 2) *
            (Complex.normSq (Complex.I * c) + Complex.normSq c + Complex.normSq 0))) := by
  have hdiag : ∀ (m : ℤ) (ur ut uz : ℂ),
      cylModeAngForm m ur ut uz =
        (1 / 2 : ℝ) * ((m : ℝ) + 1) ^ 2 * Complex.normSq (helicalPlus ur ut) +
        (1 / 2 : ℝ) * ((m : ℝ) - 1) ^ 2 * Complex.normSq (helicalMinus ur ut) +
        (m : ℝ) ^ 2 * Complex.normSq uz ∧
      (1 / 2 : ℝ) * Complex.normSq (helicalPlus ur ut) +
        (1 / 2 : ℝ) * Complex.normSq (helicalMinus ur ut) =
        Complex.normSq ur + Complex.normSq ut := by
    intro m ur ut uz
    unfold cylModeAngForm helicalPlus helicalMinus
    simp only [Complex.normSq_apply, Complex.sub_re, Complex.sub_im, Complex.add_re,
      Complex.add_im, Complex.mul_re, Complex.mul_im, Complex.I_re, Complex.I_im,
      Complex.intCast_re, Complex.intCast_im]
    constructor <;> ring
  refine ⟨hdiag, ?_, ?_⟩
  · -- Exact vector-Laplacian decoupling into Bessel orders m + 1 and m - 1
    intro m r ur ur_r ur_rr ur_zz ut ut_r ut_rr ut_zz hr lap_r lap_t
    have hrne : (r : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr (ne_of_gt hr)
    dsimp only [lap_r, lap_t, helicalPlus, helicalMinus]
    constructor
    · field_simp [hrne]
      linear_combination (2 * (m : ℂ) * ur) * Complex.I_sq
    · field_simp [hrne]
      linear_combination (-(2 * (m : ℂ) * ur)) * Complex.I_sq
  · refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · intro ur ut uz
      have hd := (hdiag 1 ur ut uz).1
      rw [hd]
      simp only [Int.cast_one]
      have hrew : (1 / 2 : ℝ) * ((1 : ℝ) + 1) ^ 2 * Complex.normSq (helicalPlus ur ut) +
          (1 / 2 : ℝ) * ((1 : ℝ) - 1) ^ 2 * Complex.normSq (helicalMinus ur ut) +
          (1 : ℝ) ^ 2 * Complex.normSq uz =
          2 * Complex.normSq (helicalPlus ur ut) + Complex.normSq uz := by ring
      rw [hrew]
      constructor
      · intro h0
        have hp : 0 ≤ Complex.normSq (helicalPlus ur ut) := Complex.normSq_nonneg _
        have hz : 0 ≤ Complex.normSq uz := Complex.normSq_nonneg _
        have hp0 : Complex.normSq (helicalPlus ur ut) = 0 := by linarith only [h0, hp, hz]
        have hz0 : Complex.normSq uz = 0 := by linarith only [h0, hp, hz]
        exact ⟨Complex.normSq_eq_zero.mp hp0, Complex.normSq_eq_zero.mp hz0⟩
      · rintro ⟨hp, hz⟩
        rw [hp, hz, Complex.normSq_zero]; ring
    · intro c
      have hd := (hdiag 1 (-Complex.I * c) c 0).1
      have hplus : helicalPlus (-Complex.I * c) c = 0 := by
        unfold helicalPlus; ring
      rw [hd, hplus, Complex.normSq_zero]
      simp only [Int.cast_one]
      refine ⟨by ring, ?_⟩
      simp only [Complex.normSq_mul, Complex.normSq_neg, Complex.normSq_I]
      ring
    · intro m ur ut uz hmne
      rcases hdiag m ur ut uz with ⟨hd, hpyth⟩
      have hcoef : ((|(m : ℝ)| - 1) ^ 2) ≤ ((m : ℝ) + 1) ^ 2 ∧
          ((|(m : ℝ)| - 1) ^ 2) ≤ ((m : ℝ) - 1) ^ 2 ∧
          ((|(m : ℝ)| - 1) ^ 2) ≤ (m : ℝ) ^ 2 := by
        rcases lt_or_gt_of_ne hmne with hneg | hpos
        · have hmr : (m : ℝ) ≤ -1 := by exact_mod_cast Int.le_sub_one_of_lt hneg
          have habs : |(m : ℝ)| = -(m : ℝ) := abs_of_neg (by linarith only [hmr])
          rw [habs]
          refine ⟨by nlinarith only [hmr], by nlinarith only [hmr], by nlinarith only [hmr]⟩
        · have hmr : (1 : ℝ) ≤ (m : ℝ) := by exact_mod_cast hpos
          have habs : |(m : ℝ)| = (m : ℝ) := abs_of_pos (by linarith only [hmr])
          rw [habs]
          refine ⟨by nlinarith only [hmr], by nlinarith only [hmr], by nlinarith only [hmr]⟩
      have hlb : ((|(m : ℝ)| - 1) ^ 2) * (Complex.normSq ur + Complex.normSq ut + Complex.normSq uz) ≤
          cylModeAngForm m ur ut uz := by
        rw [hd, ← hpyth]
        have hp_nn : 0 ≤ (1 / 2 : ℝ) * Complex.normSq (helicalPlus ur ut) :=
          mul_nonneg (by norm_num) (Complex.normSq_nonneg _)
        have hm_nn : 0 ≤ (1 / 2 : ℝ) * Complex.normSq (helicalMinus ur ut) :=
          mul_nonneg (by norm_num) (Complex.normSq_nonneg _)
        have hz_nn : 0 ≤ Complex.normSq uz := Complex.normSq_nonneg _
        have h1 : ((|(m : ℝ)| - 1) ^ 2) * ((1 / 2 : ℝ) * Complex.normSq (helicalPlus ur ut)) ≤
            ((m : ℝ) + 1) ^ 2 * ((1 / 2 : ℝ) * Complex.normSq (helicalPlus ur ut)) :=
          mul_le_mul_of_nonneg_right hcoef.1 hp_nn
        have h2 : ((|(m : ℝ)| - 1) ^ 2) * ((1 / 2 : ℝ) * Complex.normSq (helicalMinus ur ut)) ≤
            ((m : ℝ) - 1) ^ 2 * ((1 / 2 : ℝ) * Complex.normSq (helicalMinus ur ut)) :=
          mul_le_mul_of_nonneg_right hcoef.2.1 hm_nn
        have h3 : ((|(m : ℝ)| - 1) ^ 2) * Complex.normSq uz ≤ (m : ℝ) ^ 2 * Complex.normSq uz :=
          mul_le_mul_of_nonneg_right hcoef.2.2 hz_nn
        linarith only [h1, h2, h3]
      refine ⟨hlb, fun hm2 hnz => ?_⟩
      have habs2 : (2 : ℝ) ≤ |(m : ℝ)| := by
        rcases le_or_gt 0 m with hm0 | hm0
        · have h2m : (2 : ℤ) ≤ m := by omega
          have h2mr : (2 : ℝ) ≤ (m : ℝ) := by exact_mod_cast h2m
          rw [abs_of_nonneg (by linarith only [h2mr])]; exact h2mr
        · have hm2' : m ≤ -2 := by omega
          have hm2r : (m : ℝ) ≤ -2 := by exact_mod_cast hm2'
          rw [abs_of_neg (by linarith only [hm2r])]; linarith only [hm2r]
      have hcpos : 0 < (|(m : ℝ)| - 1) ^ 2 := by nlinarith only [habs2]
      have hnorm_pos : 0 < Complex.normSq ur + Complex.normSq ut + Complex.normSq uz := by
        have hr := Complex.normSq_nonneg ur
        have ht := Complex.normSq_nonneg ut
        have hz := Complex.normSq_nonneg uz
        rcases hnz with h | h | h
        · have := Complex.normSq_pos.mpr h; linarith only [this, ht, hz]
        · have := Complex.normSq_pos.mpr h; linarith only [this, hr, hz]
        · have := Complex.normSq_pos.mpr h; linarith only [this, hr, ht]
      exact lt_of_lt_of_le (mul_pos hcpos hnorm_pos) hlb
    · intro m c hmpos
      rcases hdiag m (-Complex.I * c) c 0 with ⟨hd, hpyth⟩
      have hplus : helicalPlus (-Complex.I * c) c = 0 := by unfold helicalPlus; ring
      have habs : |(m : ℝ)| = (m : ℝ) := abs_of_pos (by exact_mod_cast hmpos)
      rw [hd, ← hpyth, hplus, Complex.normSq_zero, habs]
      ring
    · intro m c hmneg
      rcases hdiag m (Complex.I * c) c 0 with ⟨hd, hpyth⟩
      have hminus : helicalMinus (Complex.I * c) c = 0 := by unfold helicalMinus; ring
      have habs : |(m : ℝ)| = -(m : ℝ) := abs_of_neg (by exact_mod_cast hmneg)
      rw [hd, ← hpyth, hminus, Complex.normSq_zero, habs]
      ring

private lemma thm83_part_b1 :
    -- Exact [ε, R] Bessel–Hardy identity & singularity-free [0, R] corollaries
    (∀ (α ε R : ℝ) (f f' : ℝ → ℝ),
      0 ≤ α → 0 < ε → ε < R →
      (∀ r ∈ Set.uIcc ε R, HasDerivAt f (f' r) r) →
      ContinuousOn f' (Set.Icc ε R) →
      f R = 0 →
      (∫ r in ε..R, ((f' r) ^ 2 + (α ^ 2 / r ^ 2) * (f r) ^ 2) * r) =
        (∫ r in ε..R, (f' r - (α / r) * f r + ((α + 1) / R ^ 2) * r * f r) ^ 2 * r) +
        ((α + 1) ^ 2 / R ^ 2) * (∫ r in ε..R, (2 - r ^ 2 / R ^ 2) * (f r) ^ 2 * r) +
        (((α + 1) / R ^ 2) * ε ^ 2 - α) * (f ε) ^ 2) ∧
    (∀ (R : ℝ) (f f' : ℝ → ℝ), 0 < R →
      (∀ r ∈ Set.uIcc 0 R, HasDerivAt f (f' r) r) →
      ContinuousOn f' (Set.Icc 0 R) →
      f R = 0 →
      (1 / R ^ 2) * (∫ r in (0 : ℝ)..R, (f r) ^ 2 * r) ≤
        (1 / R ^ 2) * (∫ r in (0 : ℝ)..R, (2 - r ^ 2 / R ^ 2) * (f r) ^ 2 * r) ∧
      (1 / R ^ 2) * (∫ r in (0 : ℝ)..R, (2 - r ^ 2 / R ^ 2) * (f r) ^ 2 * r) ≤
        ∫ r in (0 : ℝ)..R, (f' r) ^ 2 * r) ∧
    (∀ (m : ℤ) (R : ℝ) (g g' : ℝ → ℝ), m ≠ 0 → 0 < R →
      (∀ r ∈ Set.uIcc 0 R, HasDerivAt g (g' r) r) →
      ContinuousOn g' (Set.Icc 0 R) →
      g R = 0 →
      let k : ℕ := m.natAbs - 1
      let f : ℝ → ℝ := fun r => r ^ k * g r
      let f' : ℝ → ℝ := fun r =>
        if k = 0 then g' r else (k : ℝ) * r ^ (k - 1) * g r + r ^ k * g' r
      (∀ r ∈ Set.Icc (0 : ℝ) R, HasDerivAt f (f' r) r) ∧
      (∀ r : ℝ, 0 < r →
        besselRegIntegrand k g g' r = ((f' r) ^ 2 + ((k : ℝ) ^ 2 / r ^ 2) * (f r) ^ 2) * r) ∧
      ((m : ℝ) ^ 2 / R ^ 2) * (∫ r in (0 : ℝ)..R, (f r) ^ 2 * r) ≤
        ∫ r in (0 : ℝ)..R, besselRegIntegrand k g g' r) := by
  refine ⟨?_, ?_, ?_⟩
  · -- Exact [ε, R] Bessel–Hardy identity
    intro α ε R f f' _ hε hεR hf hcf' hfR
    have hRpos : 0 < R := lt_trans hε hεR
    have hRne : R ≠ 0 := ne_of_gt hRpos
    have hcf : ContinuousOn f (Set.Icc ε R) := fun r hr =>
      (hf r (by rwa [Set.uIcc_of_le (le_of_lt hεR)])).continuousAt.continuousWithinAt
    set H : ℝ → ℝ := fun r => α * (f r) ^ 2 - ((α + 1) / R ^ 2) * r ^ 2 * (f r) ^ 2
    set H' : ℝ → ℝ := fun r =>
      2 * α * f r * f' r -
        ((α + 1) / R ^ 2) * (2 * r * (f r) ^ 2 + 2 * r ^ 2 * f r * f' r)
    have hftc : (∫ r in ε..R, H' r) = (((α + 1) / R ^ 2) * ε ^ 2 - α) * (f ε) ^ 2 := by
      have h := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := ε) (b := R) (f := H) (f' := H')
        (fun r hr => by
          have hd := ((hf r hr).pow 2 |>.const_mul α).sub
            ((((hasDerivAt_id' r).pow 2).const_mul ((α + 1) / R ^ 2)).mul ((hf r hr).pow 2))
          refine hd.congr_deriv ?_; dsimp only [H']; simp only [Pi.pow_apply]; ring)
        ((by dsimp only [H']; fun_prop : ContinuousOn H' (Set.Icc ε R)).intervalIntegrable_of_Icc (le_of_lt hεR))
      rw [h]; dsimp only [H]; rw [hfR]; ring
    have hpt : Set.EqOn
        (fun r => ((f' r) ^ 2 + (α ^ 2 / r ^ 2) * (f r) ^ 2) * r)
        (fun r =>
          ((f' r - (α / r) * f r + ((α + 1) / R ^ 2) * r * f r) ^ 2 * r +
            ((α + 1) ^ 2 / R ^ 2) * ((2 - r ^ 2 / R ^ 2) * (f r) ^ 2 * r)) + H' r)
        (Set.uIcc ε R) := by
      intro r hr
      rw [Set.uIcc_of_le (le_of_lt hεR)] at hr
      have hrne : r ≠ 0 := ne_of_gt (lt_of_lt_of_le hε hr.1)
      dsimp only [H']; field_simp [hrne, hRne]; ring
    have hc1 : ContinuousOn
        (fun r => (f' r - (α / r) * f r + ((α + 1) / R ^ 2) * r * f r) ^ 2 * r) (Set.Icc ε R) := by
      have hinv : ContinuousOn (fun r : ℝ => α / r) (Set.Icc ε R) :=
        continuousOn_const.div continuousOn_id fun r hr => ne_of_gt (lt_of_lt_of_le hε hr.1)
      fun_prop
    have hc2 : ContinuousOn (fun r => ((α + 1) ^ 2 / R ^ 2) * ((2 - r ^ 2 / R ^ 2) * (f r) ^ 2 * r)) (Set.Icc ε R) := by
      fun_prop
    have hc12 : ContinuousOn
        (fun r => (f' r - (α / r) * f r + ((α + 1) / R ^ 2) * r * f r) ^ 2 * r +
          ((α + 1) ^ 2 / R ^ 2) * ((2 - r ^ 2 / R ^ 2) * (f r) ^ 2 * r)) (Set.Icc ε R) :=
      hc1.add hc2
    have hc3 : ContinuousOn H' (Set.Icc ε R) := by dsimp only [H']; fun_prop
    rw [intervalIntegral.integral_congr hpt,
      intervalIntegral_add_contOn (le_of_lt hεR) hc12 hc3,
      intervalIntegral_add_contOn (le_of_lt hεR) hc1 hc2,
      intervalIntegral.integral_const_mul, hftc]
  · -- Singularity-free α = 0 bound on [0, R] (NO vanishing at r = 0 required!)
    intro R f f' hR hf hcf' hfR
    have hRne : R ≠ 0 := ne_of_gt hR
    have hcf : ContinuousOn f (Set.Icc 0 R) := fun r hr =>
      (hf r (by rwa [Set.uIcc_of_le (le_of_lt hR)])).continuousAt.continuousWithinAt
    have hmono1 : (∫ r in (0 : ℝ)..R, (f r) ^ 2 * r) ≤
        ∫ r in (0 : ℝ)..R, (2 - r ^ 2 / R ^ 2) * (f r) ^ 2 * r := by
      refine intervalIntegral.integral_mono_on (μ := volume) (le_of_lt hR)
        ((by fun_prop : ContinuousOn (fun r => (f r) ^ 2 * r) (Set.Icc 0 R)).intervalIntegrable_of_Icc (le_of_lt hR))
        ((by fun_prop : ContinuousOn (fun r => (2 - r ^ 2 / R ^ 2) * (f r) ^ 2 * r) (Set.Icc 0 R)).intervalIntegrable_of_Icc (le_of_lt hR))
        fun r hr => ?_
      have hle1 : r ^ 2 / R ^ 2 ≤ 1 := by
        rw [div_le_one (pow_pos hR 2)]; nlinarith only [hr.1, hr.2, hR]
      have hnn : 0 ≤ (f r) ^ 2 * r := mul_nonneg (sq_nonneg _) hr.1
      nlinarith only [hle1, hnn]
    refine ⟨mul_le_mul_of_nonneg_left hmono1 (by positivity), ?_⟩
    set H : ℝ → ℝ := fun r => -(1 / R ^ 2) * r ^ 2 * (f r) ^ 2
    set H' : ℝ → ℝ := fun r => -(1 / R ^ 2) * (2 * r * (f r) ^ 2 + 2 * r ^ 2 * f r * f' r)
    have hftc : (∫ r in (0 : ℝ)..R, H' r) = 0 := by
      have h := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := (0 : ℝ)) (b := R) (f := H) (f' := H')
        (fun r hr => by
          have hd := (((hasDerivAt_id' r).pow 2).const_mul (-(1 / R ^ 2))).mul ((hf r hr).pow 2)
          refine hd.congr_deriv ?_; dsimp only [H']; simp only [Pi.pow_apply]; ring)
        ((by dsimp only [H']; fun_prop : ContinuousOn H' (Set.Icc 0 R)).intervalIntegrable_of_Icc (le_of_lt hR))
      rw [h]; dsimp only [H]; rw [hfR]; ring
    have hexp : (fun r => (f' r) ^ 2 * r) = fun r =>
        ((f' r + (1 / R ^ 2) * r * f r) ^ 2 * r +
          (1 / R ^ 2) * ((2 - r ^ 2 / R ^ 2) * (f r) ^ 2 * r)) + H' r := by
      funext r; dsimp only [H']; field_simp [hRne]; ring
    rw [hexp,
      intervalIntegral_add_contOn (le_of_lt hR) (by fun_prop) (by dsimp only [H']; fun_prop),
      intervalIntegral_add_contOn (le_of_lt hR) (by fun_prop) (by fun_prop),
      intervalIntegral.integral_const_mul, hftc, add_zero]
    have hsq_nn : 0 ≤ ∫ r in (0 : ℝ)..R, (f' r + (1 / R ^ 2) * r * f r) ^ 2 * r :=
      intervalIntegral.integral_nonneg (le_of_lt hR) fun r hr => mul_nonneg (sq_nonneg _) hr.1
    linarith only [hsq_nn]
  · -- Regular-mode upgrade to m²/R² on [0, R] for ALL m ≠ 0
    intro m R g g' hmne hR hg hcg' hgR k f f'
    have hRne : R ≠ 0 := ne_of_gt hR
    have hcg : ContinuousOn g (Set.Icc 0 R) := fun r hr =>
      (hg r (by rwa [Set.uIcc_of_le (le_of_lt hR)])).continuousAt.continuousWithinAt
    have hmabs_ge : 1 ≤ m.natAbs := Int.natAbs_pos.mpr hmne
    have hk1 : ((k : ℝ) + 1) ^ 2 = (m : ℝ) ^ 2 := by
      have hz : ((k : ℤ) + 1) ^ 2 = m ^ 2 := by
        rcases le_or_gt 0 m with hm0 | hm0
        · have hkm : (k : ℤ) + 1 = m := by omega
          rw [hkm]
        · have hkm : (k : ℤ) + 1 = -m := by omega
          rw [hkm]; ring
      exact_mod_cast hz
    have hdf : ∀ r ∈ Set.Icc (0 : ℝ) R, HasDerivAt f (f' r) r := by
      intro r hr
      have hdr := hg r (by rwa [Set.uIcc_of_le (le_of_lt hR)])
      dsimp only [f, f']
      split_ifs with hk0
      · simpa only [hk0, pow_zero, one_mul] using hdr
      · have h := ((hasDerivAt_id' r).pow k).mul hdr
        refine h.congr_deriv ?_; simp only [Pi.pow_apply]; ring
    have hpt_pos : ∀ r : ℝ, 0 < r →
        besselRegIntegrand k g g' r = ((f' r) ^ 2 + ((k : ℝ) ^ 2 / r ^ 2) * (f r) ^ 2) * r := by
      intro r hr
      have hrne : r ≠ 0 := ne_of_gt hr
      unfold besselRegIntegrand; dsimp only [f, f']
      split_ifs with hk0
      · simp [hk0]
      · have hkpos : 1 ≤ k := Nat.pos_of_ne_zero hk0
        have hpow : r ^ (2 * k - 1) = (r ^ k) ^ 2 / r := by
          have h1 : r ^ (2 * k - 1) * r = r ^ (2 * k) := by
            rw [← pow_succ, Nat.sub_add_cancel (by omega : 1 ≤ 2 * k)]
          rw [eq_div_iff hrne, h1, ← pow_mul, mul_comm k 2]
        rw [hpow]; field_simp [hrne]
    refine ⟨hdf, hpt_pos, ?_⟩
    -- Prove ((k+1)^2 / R^2) ∫_0^R f^2 r ≤ ∫_0^R besselRegIntegrand k g g' r directly via FTC!
    rw [← hk1]
    have hmono1 : (∫ r in (0 : ℝ)..R, (f r) ^ 2 * r) ≤
        ∫ r in (0 : ℝ)..R, (2 - r ^ 2 / R ^ 2) * (f r) ^ 2 * r := by
      have hcf : ContinuousOn f (Set.Icc 0 R) := by dsimp only [f]; fun_prop
      refine intervalIntegral.integral_mono_on (μ := volume) (le_of_lt hR)
        ((by fun_prop : ContinuousOn (fun r => (f r) ^ 2 * r) (Set.Icc 0 R)).intervalIntegrable_of_Icc (le_of_lt hR))
        ((by fun_prop : ContinuousOn (fun r => (2 - r ^ 2 / R ^ 2) * (f r) ^ 2 * r) (Set.Icc 0 R)).intervalIntegrable_of_Icc (le_of_lt hR))
        fun r hr => ?_
      have hle1 : r ^ 2 / R ^ 2 ≤ 1 := by
        rw [div_le_one (pow_pos hR 2)]; nlinarith only [hr.1, hr.2, hR]
      have hnn : 0 ≤ (f r) ^ 2 * r := mul_nonneg (sq_nonneg _) hr.1
      nlinarith only [hle1, hnn]
    have hstep1 : (((k : ℝ) + 1) ^ 2 / R ^ 2) * (∫ r in (0 : ℝ)..R, (f r) ^ 2 * r) ≤
        (((k : ℝ) + 1) ^ 2 / R ^ 2) * (∫ r in (0 : ℝ)..R, (2 - r ^ 2 / R ^ 2) * (f r) ^ 2 * r) :=
      mul_le_mul_of_nonneg_left hmono1 (by positivity)
    refine le_trans hstep1 ?_
    by_cases hk0 : k = 0
    · -- k = 0 reduces directly to the singularity-free α = 0 case
      have hbi : besselRegIntegrand k g g' = fun r => (g' r) ^ 2 * r := by
        funext r; unfold besselRegIntegrand; simp [hk0]
      have hfeq : f = g := by funext r; dsimp only [f]; simp [hk0]
      rw [hbi, hfeq, hk0]; norm_num
      set H : ℝ → ℝ := fun r => -(1 / R ^ 2) * r ^ 2 * (g r) ^ 2
      set H' : ℝ → ℝ := fun r => -(1 / R ^ 2) * (2 * r * (g r) ^ 2 + 2 * r ^ 2 * g r * g' r)
      have hftc : (∫ r in (0 : ℝ)..R, H' r) = 0 := by
        have h := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := (0 : ℝ)) (b := R) (f := H) (f' := H')
          (fun r hr => by
            have hd := (((hasDerivAt_id' r).pow 2).const_mul (-(1 / R ^ 2))).mul ((hg r hr).pow 2)
            refine hd.congr_deriv ?_; dsimp only [H']; simp only [Pi.pow_apply]; ring)
          ((by dsimp only [H']; fun_prop : ContinuousOn H' (Set.Icc 0 R)).intervalIntegrable_of_Icc (le_of_lt hR))
        rw [h]; dsimp only [H]; rw [hgR]; ring
      have hexp : (fun r => (g' r) ^ 2 * r) = fun r =>
          ((g' r + (1 / R ^ 2) * r * g r) ^ 2 * r +
            (1 / R ^ 2) * ((2 - r ^ 2 / R ^ 2) * (g r) ^ 2 * r)) + H' r := by
        funext r; dsimp only [H']; field_simp [hRne]; ring
      rw [hexp,
        intervalIntegral_add_contOn (le_of_lt hR) (by fun_prop) (by dsimp only [H']; fun_prop),
        intervalIntegral_add_contOn (le_of_lt hR) (by fun_prop) (by fun_prop),
        intervalIntegral.integral_const_mul, hftc, add_zero]
      have hsq_nn : 0 ≤ ∫ r in (0 : ℝ)..R, (g' r + (1 / R ^ 2) * r * g r) ^ 2 * r :=
        intervalIntegral.integral_nonneg (le_of_lt hR) fun r hr => mul_nonneg (sq_nonneg _) hr.1
      simp only [one_div] at hsq_nn ⊢
      linarith only [hsq_nn]
    · -- k ≥ 1: exact polynomial FTC on [0, R] with H(0) = 0 and H(R) = 0!
      have hkpos : 1 ≤ k := Nat.pos_of_ne_zero hk0
      set H : ℝ → ℝ := fun r =>
        (k : ℝ) * r ^ (2 * k) * (g r) ^ 2 - (((k : ℝ) + 1) / R ^ 2) * r ^ (2 * k + 2) * (g r) ^ 2
      set H' : ℝ → ℝ := fun r =>
        (k : ℝ) * ((2 * k : ℝ) * r ^ (2 * k - 1) * (g r) ^ 2 + r ^ (2 * k) * (2 * g r * g' r)) -
        (((k : ℝ) + 1) / R ^ 2) *
          ((2 * k + 2 : ℝ) * r ^ (2 * k + 1) * (g r) ^ 2 + r ^ (2 * k + 2) * (2 * g r * g' r))
      have hftc : (∫ r in (0 : ℝ)..R, H' r) = 0 := by
        have h := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := (0 : ℝ)) (b := R) (f := H) (f' := H')
          (fun r hr => by
            have hd1 := (((hasDerivAt_id' r).pow (2 * k)).const_mul (k : ℝ)).mul ((hg r hr).pow 2)
            have hd2 := (((hasDerivAt_id' r).pow (2 * k + 2)).const_mul (((k : ℝ) + 1) / R ^ 2)).mul ((hg r hr).pow 2)
            refine (hd1.sub hd2).congr_deriv ?_
            dsimp only [H']
            simp only [Pi.pow_apply]
            have hc1 : ((2 * k : ℕ) : ℝ) = (2 * k : ℝ) := by push_cast; ring
            have hc2 : ((2 * k + 2 : ℕ) : ℝ) = (2 * k + 2 : ℝ) := by push_cast; ring
            have he2 : 2 * k + 2 - 1 = 2 * k + 1 := by omega
            rw [hc1, hc2, he2]; ring)
          ((by dsimp only [H']; fun_prop : ContinuousOn H' (Set.Icc 0 R)).intervalIntegrable_of_Icc (le_of_lt hR))
        rw [h]; dsimp only [H]
        rw [hgR, zero_pow (by norm_num : 2 ≠ 0), zero_pow (by omega : 2 * k ≠ 0),
          zero_pow (by omega : 2 * k + 2 ≠ 0)]
        ring
      have hexp : besselRegIntegrand k g g' = fun r =>
          ((r ^ k * g' r + (((k : ℝ) + 1) / R ^ 2) * r ^ (k + 1) * g r) ^ 2 * r +
            (((k : ℝ) + 1) ^ 2 / R ^ 2) * ((2 - r ^ 2 / R ^ 2) * (f r) ^ 2 * r)) + H' r := by
        funext r
        unfold besselRegIntegrand; simp only [hk0, ↓reduceIte]
        dsimp only [f, H']
        have hp1 : r ^ (2 * k - 1) = (r ^ (k - 1)) ^ 2 * r := by
          rw [← pow_mul, ← pow_succ]; congr 1; omega
        have hp2 : r ^ (2 * k) = r ^ (k - 1) * r ^ k * r := by
          rw [← pow_add, ← pow_succ]; congr 1; omega
        have hp3 : r ^ (2 * k + 1) = (r ^ k) ^ 2 * r := by
          rw [← pow_mul, ← pow_succ]; congr 1; omega
        have hp4 : r ^ (2 * k + 2) = r ^ k * r ^ (k + 1) * r := by
          rw [← pow_add, ← pow_succ]; congr 1; omega
        have hp5 : (r ^ (k + 1)) ^ 2 * r = (r ^ k) ^ 2 * r ^ 3 := by
          rw [← pow_mul, ← pow_succ, ← pow_mul, ← pow_add]; congr 1; omega
        rw [hp1, hp2, hp3, hp4]
        field_simp [hRne]
        linear_combination (((k : ℝ) + 1) ^ 2 * (g r) ^ 2) * hp5
      have hcf : ContinuousOn f (Set.Icc 0 R) := by dsimp only [f]; fun_prop
      rw [hexp,
        intervalIntegral_add_contOn (le_of_lt hR) (by fun_prop) (by dsimp only [H']; fun_prop),
        intervalIntegral_add_contOn (le_of_lt hR) (by fun_prop) (by fun_prop),
        intervalIntegral.integral_const_mul, hftc, add_zero]
      have hsq_nn : 0 ≤ ∫ r in (0 : ℝ)..R,
          (r ^ k * g' r + (((k : ℝ) + 1) / R ^ 2) * r ^ (k + 1) * g r) ^ 2 * r :=
        intervalIntegral.integral_nonneg (le_of_lt hR) fun r hr => mul_nonneg (sq_nonneg _) hr.1
      linarith only [hsq_nn]

private lemma thm83_part_b2 :
    -- Unbounded (0, ∞) sharpness via Kneser log-bump
    (∀ (a b : ℝ), 0 < a → a < b →
      let ω : ℝ := Real.pi / Real.log (b / a)
      let f : ℝ → ℝ := fun r => Real.sin (ω * Real.log (r / a))
      let f' : ℝ → ℝ := fun r => ω * Real.cos (ω * Real.log (r / a)) / r
      f a = 0 ∧ f b = 0 ∧
      (∀ r : ℝ, 0 < r → HasDerivAt f (f' r) r) ∧
      (∫ r in a..b, (f r) ^ 2 / r) = (1 / 2 : ℝ) * Real.log (b / a) ∧
      (∫ r in a..b, (f' r) ^ 2 * r) = Real.pi ^ 2 / (2 * Real.log (b / a)) ∧
      (∫ r in a..b, (f' r) ^ 2 * r) / (∫ r in a..b, (f r) ^ 2 / r) =
        Real.pi ^ 2 / (Real.log (b / a)) ^ 2) ∧
    (∀ (m : ℤ) (c : ℝ), ((|(m : ℝ)| - 1) ^ 2) < c →
      ∃ (a b : ℝ), 0 < a ∧ a < b ∧
        let ω : ℝ := Real.pi / Real.log (b / a)
        let f : ℝ → ℝ := fun r => Real.sin (ω * Real.log (r / a))
        let f' : ℝ → ℝ := fun r => ω * Real.cos (ω * Real.log (r / a)) / r
        f a = 0 ∧ f b = 0 ∧
        (∫ r in a..b, ((f' r) ^ 2 + (((|(m : ℝ)| - 1) ^ 2) / r ^ 2) * (f r) ^ 2) * r) <
          c * (∫ r in a..b, (f r) ^ 2 / r)) := by
  have hkneser : ∀ (a b : ℝ), 0 < a → a < b →
      let ω : ℝ := Real.pi / Real.log (b / a)
      let f : ℝ → ℝ := fun r => Real.sin (ω * Real.log (r / a))
      let f' : ℝ → ℝ := fun r => ω * Real.cos (ω * Real.log (r / a)) / r
      f a = 0 ∧ f b = 0 ∧
      (∀ r : ℝ, 0 < r → HasDerivAt f (f' r) r) ∧
      (∫ r in a..b, (f r) ^ 2 / r) = (1 / 2 : ℝ) * Real.log (b / a) ∧
      (∫ r in a..b, (f' r) ^ 2 * r) = Real.pi ^ 2 / (2 * Real.log (b / a)) ∧
      (∫ r in a..b, (f' r) ^ 2 * r) / (∫ r in a..b, (f r) ^ 2 / r) =
        Real.pi ^ 2 / (Real.log (b / a)) ^ 2 := by
    intro a b ha hab ω f f'
    have hba_gt1 : 1 < b / a := (one_lt_div ha).mpr hab
    have hlog_pos : 0 < Real.log (b / a) := Real.log_pos hba_gt1
    have hlog_ne : Real.log (b / a) ≠ 0 := ne_of_gt hlog_pos
    have hω_pos : 0 < ω := div_pos Real.pi_pos hlog_pos
    have hω_ne : ω ≠ 0 := ne_of_gt hω_pos
    have hfa : f a = 0 := by dsimp only [f]; rw [div_self (ne_of_gt ha), Real.log_one, mul_zero, Real.sin_zero]
    have hfb : f b = 0 := by
      dsimp only [f, ω]; rw [div_mul_cancel₀ _ hlog_ne, Real.sin_pi]
    have hdf : ∀ r : ℝ, 0 < r → HasDerivAt f (f' r) r := by
      intro r hr
      dsimp only [f, f']
      have hlog : HasDerivAt (fun t => Real.log (t / a)) (1 / r) r := by
        have h := hasDerivAt_comp_log_m33 ((hasDerivAt_id' r).div_const a) (div_pos hr ha)
        refine h.congr_deriv ?_; field_simp [ne_of_gt ha, ne_of_gt hr]
      have h := (Real.hasDerivAt_sin (ω * Real.log (r / a))).comp r (hlog.const_mul ω)
      refine h.congr_deriv ?_; ring
    have hc_log : ContinuousOn (fun r : ℝ => Real.log (r / a)) (Set.Icc a b) := fun r hr =>
      (Real.continuousAt_log (ne_of_gt (div_pos (lt_of_lt_of_le ha hr.1) ha))).comp
        (f := fun t => t / a) (continuous_id.div_const a).continuousAt |>.continuousWithinAt
    have hc_sin2 : ContinuousOn (fun r : ℝ => (f r) ^ 2 / r) (Set.Icc a b) :=
      (((Real.continuous_sin.comp_continuousOn (continuousOn_const.mul hc_log)).pow 2).div
        continuousOn_id fun r hr => ne_of_gt (lt_of_lt_of_le ha hr.1))
    have hc_cos2 : ContinuousOn (fun r : ℝ => (Real.cos (ω * Real.log (r / a))) ^ 2 / r) (Set.Icc a b) :=
      (((Real.continuous_cos.comp_continuousOn (continuousOn_const.mul hc_log)).pow 2).div
        continuousOn_id fun r hr => ne_of_gt (lt_of_lt_of_le ha hr.1))
    have hint_sin : (∫ r in a..b, (f r) ^ 2 / r) = (1 / 2 : ℝ) * Real.log (b / a) := by
      have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := a) (b := b)
        (f := fun r => (1 / 2 : ℝ) * Real.log (r / a) -
          Real.sin (2 * ω * Real.log (r / a)) / (4 * ω))
        (f' := fun r => (f r) ^ 2 / r)
        (fun r hr => by
          rw [Set.uIcc_of_le (le_of_lt hab)] at hr
          have hrpos : 0 < r := lt_of_lt_of_le ha hr.1
          have hlog : HasDerivAt (fun t => Real.log (t / a)) (1 / r) r := by
            have h := hasDerivAt_comp_log_m33 ((hasDerivAt_id' r).div_const a) (div_pos hrpos ha)
            refine h.congr_deriv ?_; field_simp [ne_of_gt ha, ne_of_gt hrpos]
          have h1 := hlog.const_mul (1 / 2 : ℝ)
          have h2 := ((Real.hasDerivAt_sin (2 * ω * Real.log (r / a))).comp r
            (hlog.const_mul (2 * ω))).div_const (4 * ω)
          refine (h1.sub h2).congr_deriv ?_
          dsimp only [f]
          have h2u : 2 * ω * Real.log (r / a) = 2 * (ω * Real.log (r / a)) := by ring
          have h2c : Real.cos (2 * (ω * Real.log (r / a))) =
              1 - 2 * Real.sin (ω * Real.log (r / a)) ^ 2 := by
            rw [Real.cos_two_mul]
            linarith only [Real.sin_sq_add_cos_sq (ω * Real.log (r / a))]
          rw [h2u, h2c]
          field_simp [hω_ne, ne_of_gt hrpos]; ring)
        (hc_sin2.intervalIntegrable_of_Icc (le_of_lt hab))
      rw [hftc, div_self (ne_of_gt ha), Real.log_one, mul_zero, mul_zero, Real.sin_zero]
      have h2pi : 2 * ω * Real.log (b / a) = 2 * Real.pi := by
        dsimp only [ω]; field_simp [hlog_ne]
      rw [h2pi, Real.sin_two_pi]; ring
    have hint_cos : (∫ r in a..b, (Real.cos (ω * Real.log (r / a))) ^ 2 / r) =
        (1 / 2 : ℝ) * Real.log (b / a) := by
      have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := a) (b := b)
        (f := fun r => (1 / 2 : ℝ) * Real.log (r / a) +
          Real.sin (2 * ω * Real.log (r / a)) / (4 * ω))
        (f' := fun r => (Real.cos (ω * Real.log (r / a))) ^ 2 / r)
        (fun r hr => by
          rw [Set.uIcc_of_le (le_of_lt hab)] at hr
          have hrpos : 0 < r := lt_of_lt_of_le ha hr.1
          have hlog : HasDerivAt (fun t => Real.log (t / a)) (1 / r) r := by
            have h := hasDerivAt_comp_log_m33 ((hasDerivAt_id' r).div_const a) (div_pos hrpos ha)
            refine h.congr_deriv ?_; field_simp [ne_of_gt ha, ne_of_gt hrpos]
          have h1 := hlog.const_mul (1 / 2 : ℝ)
          have h2 := ((Real.hasDerivAt_sin (2 * ω * Real.log (r / a))).comp r
            (hlog.const_mul (2 * ω))).div_const (4 * ω)
          refine (h1.add h2).congr_deriv ?_
          have h2u : 2 * ω * Real.log (r / a) = 2 * (ω * Real.log (r / a)) := by ring
          rw [h2u, Real.cos_two_mul]
          field_simp [hω_ne, ne_of_gt hrpos]; ring)
        (hc_cos2.intervalIntegrable_of_Icc (le_of_lt hab))
      rw [hftc, div_self (ne_of_gt ha), Real.log_one, mul_zero, mul_zero, Real.sin_zero]
      have h2pi : 2 * ω * Real.log (b / a) = 2 * Real.pi := by
        dsimp only [ω]; field_simp [hlog_ne]
      rw [h2pi, Real.sin_two_pi]; ring
    have hint_der : (∫ r in a..b, (f' r) ^ 2 * r) = Real.pi ^ 2 / (2 * Real.log (b / a)) := by
      have hcongr : Set.EqOn (fun r => (f' r) ^ 2 * r)
          (fun r => ω ^ 2 * ((Real.cos (ω * Real.log (r / a))) ^ 2 / r)) (Set.uIcc a b) := by
        intro r hr
        rw [Set.uIcc_of_le (le_of_lt hab)] at hr
        have hrne : r ≠ 0 := ne_of_gt (lt_of_lt_of_le ha hr.1)
        dsimp only [f']; field_simp [hrne]
      rw [intervalIntegral.integral_congr hcongr, intervalIntegral.integral_const_mul, hint_cos]
      dsimp only [ω]; field_simp [hlog_ne]
    have hratio : (∫ r in a..b, (f' r) ^ 2 * r) / (∫ r in a..b, (f r) ^ 2 / r) =
        Real.pi ^ 2 / (Real.log (b / a)) ^ 2 := by
      rw [hint_der, hint_sin]; field_simp [hlog_ne]
    exact ⟨hfa, hfb, hdf, hint_sin, hint_der, hratio⟩
  refine ⟨hkneser, ?_⟩
  intro m c hclt
  set δ : ℝ := c - (|(m : ℝ)| - 1) ^ 2
  have hδpos : 0 < δ := by dsimp only [δ]; linarith only [hclt]
  set Tlog : ℝ := Real.pi / Real.sqrt δ + 1
  have hTlog_pos : 0 < Tlog := by positivity
  refine ⟨1, Real.exp Tlog, by norm_num, Real.one_lt_exp_iff.mpr hTlog_pos, ?_⟩
  have hlog : Real.log (Real.exp Tlog / 1) = Tlog := by rw [div_one, Real.log_exp]
  rcases hkneser 1 (Real.exp Tlog) (by norm_num) (Real.one_lt_exp_iff.mpr hTlog_pos) with
    ⟨hfa, hfb, _, hIsin, hIder, _⟩
  refine ⟨hfa, hfb, ?_⟩
  set ω := Real.pi / Real.log (Real.exp Tlog / 1)
  set f : ℝ → ℝ := fun r => Real.sin (ω * Real.log (r / 1))
  set f' : ℝ → ℝ := fun r => ω * Real.cos (ω * Real.log (r / 1)) / r
  have hba : (1 : ℝ) < Real.exp Tlog := Real.one_lt_exp_iff.mpr hTlog_pos
  have hc_log : ContinuousOn (fun r : ℝ => Real.log (r / 1)) (Set.Icc 1 (Real.exp Tlog)) := fun r hr =>
    (Real.continuousAt_log (ne_of_gt (div_pos (lt_of_lt_of_le (by norm_num) hr.1) (by norm_num)))).comp
      (f := fun t => t / 1) (continuous_id.div_const 1).continuousAt |>.continuousWithinAt
  have hc_f : ContinuousOn f (Set.Icc 1 (Real.exp Tlog)) :=
    Real.continuous_sin.comp_continuousOn (continuousOn_const.mul hc_log)
  have hc_f' : ContinuousOn f' (Set.Icc 1 (Real.exp Tlog)) :=
    (continuousOn_const.mul (Real.continuous_cos.comp_continuousOn (continuousOn_const.mul hc_log))).div
      continuousOn_id fun r hr => ne_of_gt (lt_of_lt_of_le (by norm_num) hr.1)
  have hsplit : Set.EqOn
      (fun r => ((f' r) ^ 2 + (((|(m : ℝ)| - 1) ^ 2) / r ^ 2) * (f r) ^ 2) * r)
      (fun r => (f' r) ^ 2 * r + ((|(m : ℝ)| - 1) ^ 2) * ((f r) ^ 2 / r))
      (Set.uIcc 1 (Real.exp Tlog)) := by
    intro r hr
    rw [Set.uIcc_of_le (le_of_lt hba)] at hr
    have hrne : r ≠ 0 := ne_of_gt (lt_of_lt_of_le (by norm_num) hr.1)
    field_simp [hrne]
  have hc_t1 : ContinuousOn (fun r => (f' r) ^ 2 * r) (Set.Icc 1 (Real.exp Tlog)) := by fun_prop
  have hc_t2 : ContinuousOn (fun r => ((|(m : ℝ)| - 1) ^ 2) * ((f r) ^ 2 / r)) (Set.Icc 1 (Real.exp Tlog)) :=
    continuousOn_const.mul ((hc_f.pow 2).div continuousOn_id fun r hr =>
      ne_of_gt (lt_of_lt_of_le (by norm_num) hr.1))
  rw [intervalIntegral.integral_congr hsplit,
    intervalIntegral_add_contOn (le_of_lt hba) hc_t1 hc_t2,
    intervalIntegral.integral_const_mul, hIder, hIsin, hlog]
  have hpi_lt : Real.pi ^ 2 / (2 * Tlog) < δ * ((1 / 2 : ℝ) * Tlog) := by
    have hgt : Real.pi / Real.sqrt δ < Tlog := by dsimp only [Tlog]; linarith
    have hsq : (Real.pi / Real.sqrt δ) ^ 2 < Tlog ^ 2 := by
      have hnn : 0 ≤ Real.pi / Real.sqrt δ := by positivity
      nlinarith only [hgt, hnn]
    rw [div_pow, Real.sq_sqrt (le_of_lt hδpos), div_lt_iff₀ hδpos] at hsq
    rw [div_lt_iff₀ (by positivity : (0 : ℝ) < 2 * Tlog)]
    nlinarith only [hsq]
  dsimp only [δ] at hpi_lt
  linarith only [hpi_lt]

private lemma thm83_part_c :
    -- Subharmonic > 4× survival advantage & coupled axisymmetric/3D energy-drain threshold
    ((∀ k : ℕ, 2 ≤ k →
        ((2 * (k : ℝ) - 1) ^ 2) / ((k : ℝ) - 1) ^ 2 =
          4 + (4 * (k : ℝ) - 3) / ((k : ℝ) - 1) ^ 2 ∧
        4 < ((2 * (k : ℝ) - 1) ^ 2) / ((k : ℝ) - 1) ^ 2 ∧
        ((4 * (k : ℝ) - 1) ^ 2) / ((k : ℝ) - 1) ^ 2 =
          16 + (24 * (k : ℝ) - 15) / ((k : ℝ) - 1) ^ 2 ∧
        16 < ((4 * (k : ℝ) - 1) ^ 2) / ((k : ℝ) - 1) ^ 2) ∧
      ((2 * (12 : ℝ) - 1) ^ 2) / ((12 : ℝ) - 1) ^ 2 = 529 / 121 ∧
      ((2 * (6 : ℝ) - 1) ^ 2) / ((6 : ℝ) - 1) ^ 2 = 121 / 25 ∧
      ((2 * (4 : ℝ) - 1) ^ 2) / ((4 : ℝ) - 1) ^ 2 = 49 / 9) ∧
    (∀ (E₀ E3D T_tr D₀ D3D : ℝ → ℝ) (T : ℝ), 0 ≤ T →
      (∀ t ∈ Set.Icc (0 : ℝ) T,
        HasDerivAt E₀ (-T_tr t - D₀ t) t ∧ HasDerivAt E3D (T_tr t - D3D t) t) →
      ContinuousOn D₀ (Set.Icc 0 T) → ContinuousOn D3D (Set.Icc 0 T) →
      (∀ t ∈ Set.Icc (0 : ℝ) T, HasDerivAt (fun s => E₀ s + E3D s) (-(D₀ t + D3D t)) t) ∧
      (∀ t ∈ Set.Icc (0 : ℝ) T, 0 < E₀ t → 0 < E3D t →
        let Λ₀ : ℝ := D₀ t / E₀ t
        let Λ3D : ℝ := D3D t / E3D t
        let f3D : ℝ := E3D t / (E₀ t + E3D t)
        (D₀ t + D3D t) / (E₀ t + E3D t) = Λ₀ + f3D * (Λ3D - Λ₀) ∧
        (Λ₀ * (E₀ t + E3D t) < D₀ t + D3D t ↔ Λ₀ < Λ3D) ∧
        (∀ (ν R_max : ℝ) (m₀ : ℕ),
          Λ₀ < ν * ((m₀ : ℝ) - 1) ^ 2 / R_max ^ 2 →
          ν * ((m₀ : ℝ) - 1) ^ 2 / R_max ^ 2 ≤ Λ3D →
          Λ₀ * (E₀ t + E3D t) < D₀ t + D3D t)) ∧
      ((∀ t ∈ Set.Icc (0 : ℝ) T, 0 ≤ D₀ t) → 0 ≤ E₀ T → 0 ≤ E3D T →
        (∫ t in (0 : ℝ)..T, D3D t) ≤ E₀ 0 + E3D 0) ∧
      (∀ t_pk ∈ Set.Icc (0 : ℝ) T, HasDerivAt E3D 0 t_pk → T_tr t_pk = D3D t_pk)) ∧
    (∀ (ν : ℝ) (m : ℤ),
      Tendsto (fun r : ℝ => ν * ((|(m : ℝ)| - 1) ^ 2) / r ^ 2) atTop (nhds 0)) := by
  refine ⟨?_, ?_, ?_⟩
  · refine ⟨fun k hk => ?_, by norm_num, by norm_num, by norm_num⟩
    have hk2 : (2 : ℝ) ≤ (k : ℝ) := by exact_mod_cast hk
    have hden_pos : 0 < ((k : ℝ) - 1) ^ 2 := by nlinarith only [hk2]
    have hden_ne : (k : ℝ) - 1 ≠ 0 := by linarith only [hk2]
    have h4 : ((2 * (k : ℝ) - 1) ^ 2) / ((k : ℝ) - 1) ^ 2 =
        4 + (4 * (k : ℝ) - 3) / ((k : ℝ) - 1) ^ 2 := by
      field_simp [hden_ne]; ring
    have h16 : ((4 * (k : ℝ) - 1) ^ 2) / ((k : ℝ) - 1) ^ 2 =
        16 + (24 * (k : ℝ) - 15) / ((k : ℝ) - 1) ^ 2 := by
      field_simp [hden_ne]; ring
    have hp1 : 0 < (4 * (k : ℝ) - 3) / ((k : ℝ) - 1) ^ 2 := div_pos (by linarith only [hk2]) hden_pos
    have hp2 : 0 < (24 * (k : ℝ) - 15) / ((k : ℝ) - 1) ^ 2 := div_pos (by linarith only [hk2]) hden_pos
    exact ⟨h4, by linarith only [h4, hp1], h16, by linarith only [h16, hp2]⟩
  · intro E₀ E3D T_tr D₀ D3D T hT hode hcD₀ hcD3D
    have hdtot : ∀ t ∈ Set.Icc (0 : ℝ) T,
        HasDerivAt (fun s => E₀ s + E3D s) (-(D₀ t + D3D t)) t := by
      intro t ht
      have h := (hode t ht).1.add (hode t ht).2
      refine h.congr_deriv ?_; ring
    refine ⟨hdtot, ?_, ?_, ?_⟩
    · intro t _ hE0 hE3 Λ₀ Λ3D f3D
      have hEtot : 0 < E₀ t + E3D t := by linarith only [hE0, hE3]
      have hid : (D₀ t + D3D t) / (E₀ t + E3D t) = Λ₀ + f3D * (Λ3D - Λ₀) := by
        dsimp only [Λ₀, Λ3D, f3D]
        field_simp [ne_of_gt hE0, ne_of_gt hE3, ne_of_gt hEtot]; ring
      have hiff : Λ₀ * (E₀ t + E3D t) < D₀ t + D3D t ↔ Λ₀ < Λ3D := by
        have hrew : D₀ t + D3D t - Λ₀ * (E₀ t + E3D t) = E3D t * (Λ3D - Λ₀) := by
          dsimp only [Λ₀, Λ3D]; field_simp [ne_of_gt hE0, ne_of_gt hE3]; ring
        constructor
        · intro hlt
          have hpos : 0 < E3D t * (Λ3D - Λ₀) := by linarith only [hlt, hrew]
          have := (mul_pos_iff_of_pos_left hE3).mp hpos
          linarith only [this]
        · intro hlt
          have hpos : 0 < E3D t * (Λ3D - Λ₀) := mul_pos hE3 (by linarith only [hlt])
          linarith only [hpos, hrew]
      exact ⟨hid, hiff, fun ν R_max m₀ h1 h2 => hiff.mpr (lt_of_lt_of_le h1 h2)⟩
    · intro hD0nn hE0T hE3T
      have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := (0 : ℝ)) (b := T)
        (f := fun s => E₀ s + E3D s) (f' := fun s => -(D₀ s + D3D s))
        (fun s hs => by rw [Set.uIcc_of_le hT] at hs; exact hdtot s hs)
        ((hcD₀.add hcD3D).neg.intervalIntegrable_of_Icc hT)
      rw [intervalIntegral.integral_neg, intervalIntegral_add_contOn hT hcD₀ hcD3D] at hftc
      have hI0nn : 0 ≤ ∫ t in (0 : ℝ)..T, D₀ t := intervalIntegral.integral_nonneg hT hD0nn
      linarith only [hftc, hI0nn, hE0T, hE3T]
    · intro t_pk htpk hd0
      have huniq := (hode t_pk htpk).2.unique hd0
      linarith only [huniq]
  · intro ν m
    have hsq : Tendsto (fun r : ℝ => r ^ 2) atTop atTop :=
      tendsto_pow_atTop (by norm_num : 2 ≠ 0)
    exact tendsto_const_nhds.div_atTop hsq

/-- **Theorem 83 (Cylindrical Vector-Laplacian Helical Diagonalization, Bessel–Hardy Floor & Subharmonic `> 4×` Survival Advantage):**
1. **Part (a) — Exact Helical Diagonalization, Operator Decoupling & `m = 1` vs `|m| ≥ 2` Dichotomy:**
   - Exact identity `Q_m(u) = ½(m+1)² |u₊|² + ½(m-1)² |u₋|² + m² |u_z|²` and Pythagorean
     norm preservation `½|u₊|² + ½|u₋|² = |u_r|² + |u_θ|²`.
   - Exact cylindrical vector-Laplacian decoupling of `(Δ_vec u)_r ± i (Δ_vec u)_θ` into scalar
     Bessel operators of orders `m + 1` and `m - 1`.
   - Exact dichotomy: at `m = 1`, `Q₁(u) = 0 ↔ u₊ = 0 ∧ u_z = 0` (nontrivial shift mode
     `u_r = -i c, u_θ = c, u_z = 0`), whereas for every `m ≠ 0`, `Q_m(u) ≥ (|m| - 1)² |u|²`,
     strictly positive for `|m| ≥ 2` and attained with equality.
2. **Part (b) — Exact Bounded-Disk Bessel–Hardy Floor (`m²/R²`) & Unbounded Kneser Sharpness:**
   - Exact `[ε, R]` Bessel–Hardy identity with explicit `r = ε` boundary term
     `(((α+1)/R²) ε² - α) f(ε)²`.
   - Singularity-free `[0, R]` corollaries: for `α = 0` (`m = 1` shift mode, no `r = 0`
     vanishing needed) and for regular modes `f(r) = r^(|m|-1) g(r)` (`g(R) = 0`), upgrading
     the floor to `m²/R²` across ALL modes `m ≠ 0` (including `m = ±1`).
   - Unbounded `(0, ∞)` Kneser log-bump sharpness: `∫ (f')² r / ∫ (f²/r) = π² / (ln(b/a))² → 0`,
     refuting any constant `c > (|m| - 1)²` on `(0, ∞)`.
3. **Part (c) — Subharmonic `> 4×` Survival Advantage & Coupled Axisymmetric/3D Energy-Drain:**
   - Exact identities `(2k - 1)²/(k - 1)² = 4 + (4k - 3)/(k - 1)² > 4` and
     `(4k - 1)²/(k - 1)² = 16 + (24k - 15)/(k - 1)² > 16` (`529/121, 121/25, 49/9`).
   - Exact coupled axisymmetric/3D energy-drain threshold `Λ_tot = Λ₀ + f_3D (Λ_3D - Λ₀)`,
     cumulative 3D dissipation cap `∫₀ᵀ D_3D ≤ E₀(0) + E_3D(0)`, peak balance `T = D_3D`,
     and explicit `r → ∞` radial-escape caveat. -/
theorem cylindrical_helical_diagonalization_bessel_floor_and_subharmonic_advantage :
    -- Part (a): Helical diagonalization, operator decoupling & m = 1 vs |m| ≥ 2 dichotomy
    ((∀ (m : ℤ) (ur ut uz : ℂ),
        cylModeAngForm m ur ut uz =
          (1 / 2 : ℝ) * ((m : ℝ) + 1) ^ 2 * Complex.normSq (helicalPlus ur ut) +
          (1 / 2 : ℝ) * ((m : ℝ) - 1) ^ 2 * Complex.normSq (helicalMinus ur ut) +
          (m : ℝ) ^ 2 * Complex.normSq uz ∧
        (1 / 2 : ℝ) * Complex.normSq (helicalPlus ur ut) +
          (1 / 2 : ℝ) * Complex.normSq (helicalMinus ur ut) =
          Complex.normSq ur + Complex.normSq ut) ∧
      (∀ (m : ℤ) (r : ℝ) (ur ur_r ur_rr ur_zz ut ut_r ut_rr ut_zz : ℂ), 0 < r →
        let lap_r : ℂ :=
          ur_rr + (1 / (r : ℂ)) * ur_r + ur_zz -
            (((m : ℂ) ^ 2 + 1) / ((r : ℂ) ^ 2)) * ur -
            (2 * Complex.I * (m : ℂ) / ((r : ℂ) ^ 2)) * ut
        let lap_t : ℂ :=
          ut_rr + (1 / (r : ℂ)) * ut_r + ut_zz -
            (((m : ℂ) ^ 2 + 1) / ((r : ℂ) ^ 2)) * ut +
            (2 * Complex.I * (m : ℂ) / ((r : ℂ) ^ 2)) * ur
        lap_r + Complex.I * lap_t =
          (ur_rr + Complex.I * ut_rr) + (1 / (r : ℂ)) * (ur_r + Complex.I * ut_r) +
            (ur_zz + Complex.I * ut_zz) -
            ((((m : ℂ) + 1) ^ 2) / ((r : ℂ) ^ 2)) * helicalPlus ur ut ∧
        lap_r - Complex.I * lap_t =
          (ur_rr - Complex.I * ut_rr) + (1 / (r : ℂ)) * (ur_r - Complex.I * ut_r) +
            (ur_zz - Complex.I * ut_zz) -
            ((((m : ℂ) - 1) ^ 2) / ((r : ℂ) ^ 2)) * helicalMinus ur ut) ∧
      ((∀ (ur ut uz : ℂ),
          cylModeAngForm 1 ur ut uz = 0 ↔ helicalPlus ur ut = 0 ∧ uz = 0) ∧
        (∀ c : ℂ,
          cylModeAngForm 1 (-Complex.I * c) c 0 = 0 ∧
          Complex.normSq (-Complex.I * c) + Complex.normSq c = 2 * Complex.normSq c) ∧
        (∀ (m : ℤ) (ur ut uz : ℂ), m ≠ 0 →
          ((|(m : ℝ)| - 1) ^ 2) * (Complex.normSq ur + Complex.normSq ut + Complex.normSq uz) ≤
            cylModeAngForm m ur ut uz ∧
          (2 ≤ m.natAbs → (ur ≠ 0 ∨ ut ≠ 0 ∨ uz ≠ 0) → 0 < cylModeAngForm m ur ut uz)) ∧
        (∀ (m : ℤ) (c : ℂ), 0 < m →
          cylModeAngForm m (-Complex.I * c) c 0 =
            ((|(m : ℝ)| - 1) ^ 2) *
              (Complex.normSq (-Complex.I * c) + Complex.normSq c + Complex.normSq 0)) ∧
        (∀ (m : ℤ) (c : ℂ), m < 0 →
          cylModeAngForm m (Complex.I * c) c 0 =
            ((|(m : ℝ)| - 1) ^ 2) *
              (Complex.normSq (Complex.I * c) + Complex.normSq c + Complex.normSq 0)))) ∧
    -- Part (b): Bounded-disk Bessel–Hardy floor (m²/R²) & unbounded Kneser sharpness
    (((∀ (α ε R : ℝ) (f f' : ℝ → ℝ),
        0 ≤ α → 0 < ε → ε < R →
        (∀ r ∈ Set.uIcc ε R, HasDerivAt f (f' r) r) →
        ContinuousOn f' (Set.Icc ε R) →
        f R = 0 →
        (∫ r in ε..R, ((f' r) ^ 2 + (α ^ 2 / r ^ 2) * (f r) ^ 2) * r) =
          (∫ r in ε..R, (f' r - (α / r) * f r + ((α + 1) / R ^ 2) * r * f r) ^ 2 * r) +
          ((α + 1) ^ 2 / R ^ 2) * (∫ r in ε..R, (2 - r ^ 2 / R ^ 2) * (f r) ^ 2 * r) +
          (((α + 1) / R ^ 2) * ε ^ 2 - α) * (f ε) ^ 2) ∧
      (∀ (R : ℝ) (f f' : ℝ → ℝ), 0 < R →
        (∀ r ∈ Set.uIcc 0 R, HasDerivAt f (f' r) r) →
        ContinuousOn f' (Set.Icc 0 R) →
        f R = 0 →
        (1 / R ^ 2) * (∫ r in (0 : ℝ)..R, (f r) ^ 2 * r) ≤
          (1 / R ^ 2) * (∫ r in (0 : ℝ)..R, (2 - r ^ 2 / R ^ 2) * (f r) ^ 2 * r) ∧
        (1 / R ^ 2) * (∫ r in (0 : ℝ)..R, (2 - r ^ 2 / R ^ 2) * (f r) ^ 2 * r) ≤
          ∫ r in (0 : ℝ)..R, (f' r) ^ 2 * r) ∧
      (∀ (m : ℤ) (R : ℝ) (g g' : ℝ → ℝ), m ≠ 0 → 0 < R →
        (∀ r ∈ Set.uIcc 0 R, HasDerivAt g (g' r) r) →
        ContinuousOn g' (Set.Icc 0 R) →
        g R = 0 →
        let k : ℕ := m.natAbs - 1
        let f : ℝ → ℝ := fun r => r ^ k * g r
        let f' : ℝ → ℝ := fun r =>
          if k = 0 then g' r else (k : ℝ) * r ^ (k - 1) * g r + r ^ k * g' r
        (∀ r ∈ Set.Icc (0 : ℝ) R, HasDerivAt f (f' r) r) ∧
        (∀ r : ℝ, 0 < r →
          besselRegIntegrand k g g' r = ((f' r) ^ 2 + ((k : ℝ) ^ 2 / r ^ 2) * (f r) ^ 2) * r) ∧
        ((m : ℝ) ^ 2 / R ^ 2) * (∫ r in (0 : ℝ)..R, (f r) ^ 2 * r) ≤
          ∫ r in (0 : ℝ)..R, besselRegIntegrand k g g' r)) ∧
      ((∀ (a b : ℝ), 0 < a → a < b →
          let ω : ℝ := Real.pi / Real.log (b / a)
          let f : ℝ → ℝ := fun r => Real.sin (ω * Real.log (r / a))
          let f' : ℝ → ℝ := fun r => ω * Real.cos (ω * Real.log (r / a)) / r
          f a = 0 ∧ f b = 0 ∧
          (∀ r : ℝ, 0 < r → HasDerivAt f (f' r) r) ∧
          (∫ r in a..b, (f r) ^ 2 / r) = (1 / 2 : ℝ) * Real.log (b / a) ∧
          (∫ r in a..b, (f' r) ^ 2 * r) = Real.pi ^ 2 / (2 * Real.log (b / a)) ∧
          (∫ r in a..b, (f' r) ^ 2 * r) / (∫ r in a..b, (f r) ^ 2 / r) =
            Real.pi ^ 2 / (Real.log (b / a)) ^ 2) ∧
        (∀ (m : ℤ) (c : ℝ), ((|(m : ℝ)| - 1) ^ 2) < c →
          ∃ (a b : ℝ), 0 < a ∧ a < b ∧
            let ω : ℝ := Real.pi / Real.log (b / a)
            let f : ℝ → ℝ := fun r => Real.sin (ω * Real.log (r / a))
            let f' : ℝ → ℝ := fun r => ω * Real.cos (ω * Real.log (r / a)) / r
            f a = 0 ∧ f b = 0 ∧
            (∫ r in a..b, ((f' r) ^ 2 + (((|(m : ℝ)| - 1) ^ 2) / r ^ 2) * (f r) ^ 2) * r) <
              c * (∫ r in a..b, (f r) ^ 2 / r)))) ∧
    -- Part (c): Subharmonic > 4× survival advantage & coupled axisymmetric/3D energy-drain
    (((∀ k : ℕ, 2 ≤ k →
          ((2 * (k : ℝ) - 1) ^ 2) / ((k : ℝ) - 1) ^ 2 =
            4 + (4 * (k : ℝ) - 3) / ((k : ℝ) - 1) ^ 2 ∧
          4 < ((2 * (k : ℝ) - 1) ^ 2) / ((k : ℝ) - 1) ^ 2 ∧
          ((4 * (k : ℝ) - 1) ^ 2) / ((k : ℝ) - 1) ^ 2 =
            16 + (24 * (k : ℝ) - 15) / ((k : ℝ) - 1) ^ 2 ∧
          16 < ((4 * (k : ℝ) - 1) ^ 2) / ((k : ℝ) - 1) ^ 2) ∧
        ((2 * (12 : ℝ) - 1) ^ 2) / ((12 : ℝ) - 1) ^ 2 = 529 / 121 ∧
        ((2 * (6 : ℝ) - 1) ^ 2) / ((6 : ℝ) - 1) ^ 2 = 121 / 25 ∧
        ((2 * (4 : ℝ) - 1) ^ 2) / ((4 : ℝ) - 1) ^ 2 = 49 / 9) ∧
      (∀ (E₀ E3D T_tr D₀ D3D : ℝ → ℝ) (T : ℝ), 0 ≤ T →
        (∀ t ∈ Set.Icc (0 : ℝ) T,
          HasDerivAt E₀ (-T_tr t - D₀ t) t ∧ HasDerivAt E3D (T_tr t - D3D t) t) →
        ContinuousOn D₀ (Set.Icc 0 T) → ContinuousOn D3D (Set.Icc 0 T) →
        (∀ t ∈ Set.Icc (0 : ℝ) T, HasDerivAt (fun s => E₀ s + E3D s) (-(D₀ t + D3D t)) t) ∧
        (∀ t ∈ Set.Icc (0 : ℝ) T, 0 < E₀ t → 0 < E3D t →
          let Λ₀ : ℝ := D₀ t / E₀ t
          let Λ3D : ℝ := D3D t / E3D t
          let f3D : ℝ := E3D t / (E₀ t + E3D t)
          (D₀ t + D3D t) / (E₀ t + E3D t) = Λ₀ + f3D * (Λ3D - Λ₀) ∧
          (Λ₀ * (E₀ t + E3D t) < D₀ t + D3D t ↔ Λ₀ < Λ3D) ∧
          (∀ (ν R_max : ℝ) (m₀ : ℕ),
            Λ₀ < ν * ((m₀ : ℝ) - 1) ^ 2 / R_max ^ 2 →
            ν * ((m₀ : ℝ) - 1) ^ 2 / R_max ^ 2 ≤ Λ3D →
            Λ₀ * (E₀ t + E3D t) < D₀ t + D3D t)) ∧
        ((∀ t ∈ Set.Icc (0 : ℝ) T, 0 ≤ D₀ t) → 0 ≤ E₀ T → 0 ≤ E3D T →
          (∫ t in (0 : ℝ)..T, D3D t) ≤ E₀ 0 + E3D 0) ∧
        (∀ t_pk ∈ Set.Icc (0 : ℝ) T, HasDerivAt E3D 0 t_pk → T_tr t_pk = D3D t_pk)) ∧
      (∀ (ν : ℝ) (m : ℤ),
        Tendsto (fun r : ℝ => ν * ((|(m : ℝ)| - 1) ^ 2) / r ^ 2) atTop (nhds 0))) := by
  exact ⟨thm83_part_a, ⟨thm83_part_b1, thm83_part_b2⟩, thm83_part_c⟩

-- ============================================================================
-- Section 4: Theorem 84 — Cylindrical Azimuthal Triad Conservation,
-- Difference-Mode Subharmonic Pumping, S-Symmetry & Viscous Cutoff Law
-- ============================================================================

private lemma hasDerivAt_ofReal_m33 (x : ℝ) :
    HasDerivAt (fun s : ℝ => (s : ℂ)) (1 : ℂ) x := by
  change HasDerivAt (fun s : ℝ => Complex.ofRealCLM s) (Complex.ofRealCLM 1) x
  exact Complex.ofRealCLM.hasDerivAt

private lemma thm84_part_a :
    -- Pointwise metric skew-symmetry
    (∀ (r : ℝ) (u v w : Fin 3 → ℂ), r ≠ 0 →
      (∑ j : Fin 3, w j * cylAdvMetric r u v j) +
        (∑ j : Fin 3, v j * cylAdvMetric r u w j) = 0) ∧
    -- Exact cylindrical triad divergence identity + HasDerivAt flux certification
    (∀ (m₁ m₂ m₃ : ℤ) (r : ℝ) (u₁ du₁dr du₁dz v₂ dv₂dr dv₂dz w₃ dw₃dr dw₃dz : Fin 3 → ℂ),
      m₁ + m₂ + m₃ = 0 → r ≠ 0 →
      let I123 : ℂ := (r : ℂ) * ∑ j : Fin 3, w₃ j * cylAdvMode r m₂ u₁ v₂ dv₂dr dv₂dz j
      let I132 : ℂ := (r : ℂ) * ∑ j : Fin 3, v₂ j * cylAdvMode r m₃ u₁ w₃ dw₃dr dw₃dz j
      let vw : ℂ := ∑ j : Fin 3, v₂ j * w₃ j
      let dr_flux : ℂ :=
        u₁ 0 * vw + (r : ℂ) * du₁dr 0 * vw +
          (r : ℂ) * u₁ 0 * (∑ j : Fin 3, (dv₂dr j * w₃ j + v₂ j * dw₃dr j))
      let dz_flux : ℂ :=
        (r : ℂ) * du₁dz 2 * vw +
          (r : ℂ) * u₁ 2 * (∑ j : Fin 3, (dv₂dz j * w₃ j + v₂ j * dw₃dz j))
      I123 + I132 = dr_flux + dz_flux - (r : ℂ) * cylDivMode r m₁ u₁ du₁dr du₁dz * vw) ∧
    (∀ (r z : ℝ) (u₁r v₂r w₃r u₁z v₂z w₃z : ℝ → Fin 3 → ℂ)
        (du₁dr dv₂dr dw₃dr du₁dz dv₂dz dw₃dz : Fin 3 → ℂ),
      (∀ j : Fin 3, HasDerivAt (fun s => u₁r s j) (du₁dr j) r) →
      (∀ j : Fin 3, HasDerivAt (fun s => v₂r s j) (dv₂dr j) r) →
      (∀ j : Fin 3, HasDerivAt (fun s => w₃r s j) (dw₃dr j) r) →
      (∀ j : Fin 3, HasDerivAt (fun s => u₁z s j) (du₁dz j) z) →
      (∀ j : Fin 3, HasDerivAt (fun s => v₂z s j) (dv₂dz j) z) →
      (∀ j : Fin 3, HasDerivAt (fun s => w₃z s j) (dw₃dz j) z) →
      HasDerivAt
        (fun s : ℝ => (s : ℂ) * u₁r s 0 * (∑ j : Fin 3, v₂r s j * w₃r s j))
        (u₁r r 0 * (∑ j : Fin 3, v₂r r j * w₃r r j) +
          (r : ℂ) * du₁dr 0 * (∑ j : Fin 3, v₂r r j * w₃r r j) +
          (r : ℂ) * u₁r r 0 * (∑ j : Fin 3, (dv₂dr j * w₃r r j + v₂r r j * dw₃dr j))) r ∧
      HasDerivAt
        (fun s : ℝ => (r : ℂ) * u₁z s 2 * (∑ j : Fin 3, v₂z s j * w₃z s j))
        ((r : ℂ) * du₁dz 2 * (∑ j : Fin 3, v₂z z j * w₃z z j) +
          (r : ℂ) * u₁z z 2 * (∑ j : Fin 3, (dv₂dz j * w₃z z j + v₂z z j * dw₃dz j))) z) ∧
    -- Detailed triad energy conservation
    (∀ (T : Fin 3 → Fin 3 → Fin 3 → ℂ),
      (∀ a b c : Fin 3, T a b c + T a c b = 0) →
      let τ₀ : ℝ := -(T 1 2 0 + T 2 1 0).re
      let τ₁ : ℝ := -(T 2 0 1 + T 0 2 1).re
      let τ₂ : ℝ := -(T 0 1 2 + T 1 0 2).re
      τ₀ + τ₁ + τ₂ = 0) ∧
    -- Exact axial angular-momentum identity + HasDerivAt + 2π-periodic θ-average vanishing
    ((∀ (r ur ut uz dur_dr dut_dr dut_dt dut_dz duz_dz : ℝ), r ≠ 0 →
      r ^ 2 * (ur * dut_dr + (ut / r) * dut_dt + uz * dut_dz + ur * ut / r) =
        (2 * r * ur * ut + r ^ 2 * dur_dr * ut + r ^ 2 * ur * dut_dr) +
        (2 * r * ut * dut_dt) +
        (r ^ 2 * duz_dz * ut + r ^ 2 * uz * dut_dz) -
        r ^ 2 * (ur / r + dur_dr + dut_dt / r + duz_dz) * ut) ∧
     (∀ (r θ z : ℝ) (ur_r ut_r ut_t uz_z ut_z : ℝ → ℝ)
        (dur_dr dut_dr dut_dt duz_dz dut_dz : ℝ),
      HasDerivAt ur_r dur_dr r → HasDerivAt ut_r dut_dr r →
      HasDerivAt ut_t dut_dt θ →
      HasDerivAt uz_z duz_dz z → HasDerivAt ut_z dut_dz z →
      HasDerivAt (fun s => s ^ 2 * ur_r s * ut_r s)
        (2 * r * ur_r r * ut_r r + r ^ 2 * dur_dr * ut_r r + r ^ 2 * ur_r r * dut_dr) r ∧
      HasDerivAt (fun s => r * (ut_t s) ^ 2) (2 * r * ut_t θ * dut_dt) θ ∧
      HasDerivAt (fun s => r ^ 2 * uz_z s * ut_z s)
        (r ^ 2 * duz_dz * ut_z z + r ^ 2 * uz_z z * dut_dz) z) ∧
     (∀ (r : ℝ) (ut dut p dp : ℝ → ℝ),
      (∀ θ ∈ Set.uIcc (0 : ℝ) (2 * Real.pi), HasDerivAt ut (dut θ) θ ∧ HasDerivAt p (dp θ) θ) →
      ContinuousOn dut (Set.Icc 0 (2 * Real.pi)) →
      ContinuousOn dp (Set.Icc 0 (2 * Real.pi)) →
      ut (2 * Real.pi) = ut 0 → p (2 * Real.pi) = p 0 →
      (∫ θ in (0 : ℝ)..(2 * Real.pi), 2 * r * ut θ * dut θ) = 0 ∧
      (∫ θ in (0 : ℝ)..(2 * Real.pi), dp θ) = 0)) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · -- Pointwise metric skew-symmetry
    intro r u v w _
    unfold cylAdvMetric
    simp [Fin.sum_univ_three]
    ring
  · -- Exact cylindrical triad divergence identity
    intro m₁ m₂ m₃ r u₁ du₁dr du₁dz v₂ dv₂dr dv₂dz w₃ dw₃dr dw₃dz hm0 hrne
    have hrcne : (r : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hrne
    have hm23 : (m₂ : ℂ) + (m₃ : ℂ) = -(m₁ : ℂ) := by
      have hz : (m₂ : ℂ) + (m₃ : ℂ) + (m₁ : ℂ) = 0 := by exact_mod_cast (by omega : m₂ + m₃ + m₁ = 0)
      linear_combination hz
    dsimp only
    unfold cylAdvMode cylDivMode
    simp only [Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
    field_simp [hrcne]
    linear_combination
      (Complex.I * u₁ 1 * (v₂ 0 * w₃ 0 + v₂ 1 * w₃ 1 + v₂ 2 * w₃ 2)) * hm23
  · -- HasDerivAt certification of radial and axial triad fluxes
    intro r z u₁r v₂r w₃r u₁z v₂z w₃z du₁dr dv₂dr dw₃dr du₁dz dv₂dz dw₃dz
      hu₁r hv₂r hw₃r hu₁z hv₂z hw₃z
    constructor
    · have hvw : HasDerivAt (fun s : ℝ => ∑ j : Fin 3, v₂r s j * w₃r s j)
          (∑ j : Fin 3, (dv₂dr j * w₃r r j + v₂r r j * dw₃dr j)) r := by
        simp only [Fin.sum_univ_three]
        exact (((hv₂r 0).mul (hw₃r 0)).add ((hv₂r 1).mul (hw₃r 1))).add ((hv₂r 2).mul (hw₃r 2))
      have hru : HasDerivAt (fun s : ℝ => (s : ℂ) * u₁r s 0)
          (1 * u₁r r 0 + (r : ℂ) * du₁dr 0) r :=
        (hasDerivAt_ofReal_m33 r).mul (hu₁r 0)
      refine (hru.mul hvw).congr_deriv ?_
      ring
    · have hvw : HasDerivAt (fun s : ℝ => ∑ j : Fin 3, v₂z s j * w₃z s j)
          (∑ j : Fin 3, (dv₂dz j * w₃z z j + v₂z z j * dw₃dz j)) z := by
        simp only [Fin.sum_univ_three]
        exact (((hv₂z 0).mul (hw₃z 0)).add ((hv₂z 1).mul (hw₃z 1))).add ((hv₂z 2).mul (hw₃z 2))
      have hru : HasDerivAt (fun s : ℝ => (r : ℂ) * u₁z s 2) ((r : ℂ) * du₁dz 2) z :=
        (hu₁z 2).const_mul (r : ℂ)
      refine (hru.mul hvw).congr_deriv ?_
      ring
  · -- Detailed triad energy conservation
    intro T hskew τ₀ τ₁ τ₂
    have hsum : (T 1 2 0 + T 2 1 0) + (T 2 0 1 + T 0 2 1) + (T 0 1 2 + T 1 0 2) = 0 := by
      have h0 := hskew 0 1 2
      have h1 := hskew 1 2 0
      have h2 := hskew 2 0 1
      linear_combination h0 + h1 + h2
    have hre : ((T 1 2 0 + T 2 1 0) + (T 2 0 1 + T 0 2 1) + (T 0 1 2 + T 1 0 2)).re = 0 := by
      rw [hsum]; simp
    simp only [Complex.add_re] at hre
    dsimp only [τ₀, τ₁, τ₂]
    simp only [Complex.add_re]
    linarith only [hre]
  · -- Axial angular-momentum balance + HasDerivAt + 2π-periodic θ-average vanishing
    refine ⟨?_, ?_, ?_⟩
    · intro r ur ut uz dur_dr dut_dr dut_dt dut_dz duz_dz hrne
      field_simp [hrne]; ring
    · intro r θ z ur_r ut_r ut_t uz_z ut_z dur_dr dut_dr dut_dt duz_dz dut_dz
        hur hut_r hut_t huz hut_z
      refine ⟨?_, ?_, ?_⟩
      · have h := (((hasDerivAt_id' r).pow 2).mul hur).mul hut_r
        refine h.congr_deriv ?_; simp only [Pi.mul_apply, Pi.pow_apply]; ring
      · have h := (hut_t.pow 2).const_mul r
        refine h.congr_deriv ?_; ring
      · have h := (huz.const_mul (r ^ 2)).mul hut_z
        refine h.congr_deriv ?_; ring
    · intro r ut dut p dp hder hcdut hcdp hut_per hp_per
      have h2pi : (0 : ℝ) ≤ 2 * Real.pi := by positivity
      have hcut : ContinuousOn ut (Set.Icc 0 (2 * Real.pi)) := fun θ hθ =>
        (hder θ (by rwa [Set.uIcc_of_le h2pi])).1.continuousAt.continuousWithinAt
      constructor
      · have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := (0 : ℝ)) (b := 2 * Real.pi)
          (f := fun θ => r * (ut θ) ^ 2) (f' := fun θ => 2 * r * ut θ * dut θ)
          (fun θ hθ => by
            have h := ((hder θ hθ).1.pow 2).const_mul r
            refine h.congr_deriv ?_; ring)
          ((by fun_prop : ContinuousOn (fun θ => 2 * r * ut θ * dut θ) (Set.Icc 0 (2 * Real.pi))).intervalIntegrable_of_Icc h2pi)
        rw [hftc, hut_per]; ring
      · have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := (0 : ℝ)) (b := 2 * Real.pi)
          (f := p) (f' := dp) (fun θ hθ => (hder θ hθ).2) (hcdp.intervalIntegrable_of_Icc h2pi)
        rw [hftc, hp_per]; ring

private lemma thm84_part_b :
    -- Difference-mode quadratic beating (all four cos/sin product-to-sum identities)
    (∀ (ma mb : ℕ) (θ : ℝ), mb ≤ ma →
      let m₀ : ℕ := ma - mb
      Real.cos ((ma : ℝ) * θ) * Real.cos ((mb : ℝ) * θ) =
        (1 / 2 : ℝ) * (Real.cos ((m₀ : ℝ) * θ) + Real.cos (((ma + mb : ℕ) : ℝ) * θ)) ∧
      Real.sin ((ma : ℝ) * θ) * Real.sin ((mb : ℝ) * θ) =
        (1 / 2 : ℝ) * (Real.cos ((m₀ : ℝ) * θ) - Real.cos (((ma + mb : ℕ) : ℝ) * θ)) ∧
      Real.sin ((ma : ℝ) * θ) * Real.cos ((mb : ℝ) * θ) =
        (1 / 2 : ℝ) * (Real.sin ((m₀ : ℝ) * θ) + Real.sin (((ma + mb : ℕ) : ℝ) * θ)) ∧
      Real.cos ((ma : ℝ) * θ) * Real.sin ((mb : ℝ) * θ) =
        (1 / 2 : ℝ) * (-Real.sin ((m₀ : ℝ) * θ) + Real.sin (((ma + mb : ℕ) : ℝ) * θ))) ∧
    -- Exact HasDerivAt forced Duhamel pumping law
    (∀ (σa σb σ₀ F₀ : ℝ), σ₀ < σa + σb → 0 < F₀ →
      let y : ℝ → ℝ := fun t =>
        (F₀ / (σa + σb - σ₀)) * (Real.exp ((σa + σb) * t) - Real.exp (σ₀ * t))
      y 0 = 0 ∧
      (∀ t : ℝ, HasDerivAt y (σ₀ * y t + F₀ * Real.exp ((σa + σb) * t)) t) ∧
      (∀ t : ℝ, 0 < t → 0 < y t) ∧
      Tendsto (fun t : ℝ => y t / Real.exp (σ₀ * t)) atTop atTop) ∧
    -- Exact SO(3) S-symmetry invariance of all four cylindrical 3D NS operators
    (∀ (r ur ur_r ur_t ur_z ur_rr ur_tt ur_zz
        ut ut_r ut_t ut_z ut_rr ut_tt ut_zz
        uz uz_r uz_t uz_z uz_rr uz_tt uz_zz
        p_r p_t p_z : ℝ), r ≠ 0 →
      -- Transformed jets under S(r, θ, z) = (r, -θ, -z), (Su) = (+ur, -ut, -uz), Sp = +p
      let ur' := ur;   let ur_r' := ur_r;   let ur_t' := -ur_t;  let ur_z' := -ur_z
      let ur_rr' := ur_rr; let ur_tt' := ur_tt; let ur_zz' := ur_zz
      let ut' := -ut;  let ut_r' := -ut_r;  let ut_t' := ut_t;   let ut_z' := ut_z
      let ut_rr' := -ut_rr; let ut_tt' := -ut_tt; let ut_zz' := -ut_zz
      let uz' := -uz;  let uz_r' := -uz_r;  let uz_t' := uz_t;   let uz_z' := uz_z
      let uz_rr' := -uz_rr; let uz_tt' := -uz_tt; let uz_zz' := -uz_zz
      let p_r' := p_r; let p_t' := -p_t;    let p_z' := -p_z
      -- 1. Divergence is even (+1)
      (ur' / r + ur_r' + ut_t' / r + uz_z' = ur / r + ur_r + ut_t / r + uz_z) ∧
      -- 2. Pressure gradient has exact signs (+, -, -)
      (p_r' = p_r ∧ p_t' / r = -(p_t / r) ∧ p_z' = -p_z) ∧
      -- 3. Cylindrical advection (u·∇)u has exact signs (+, -, -)
      (ur' * ur_r' + (ut' / r) * ur_t' + uz' * ur_z' - ut' ^ 2 / r =
          (ur * ur_r + (ut / r) * ur_t + uz * ur_z - ut ^ 2 / r) ∧
       ur' * ut_r' + (ut' / r) * ut_t' + uz' * ut_z' + ur' * ut' / r =
          -(ur * ut_r + (ut / r) * ut_t + uz * ut_z + ur * ut / r) ∧
       ur' * uz_r' + (ut' / r) * uz_t' + uz' * uz_z' =
          -(ur * uz_r + (ut / r) * uz_t + uz * uz_z)) ∧
      -- 4. Cylindrical vector Laplacian Δ_vec u has exact signs (+, -, -)
      (ur_rr' + ur_r' / r + ur_tt' / r ^ 2 + ur_zz' - ur' / r ^ 2 - 2 * ut_t' / r ^ 2 =
          (ur_rr + ur_r / r + ur_tt / r ^ 2 + ur_zz - ur / r ^ 2 - 2 * ut_t / r ^ 2) ∧
       ut_rr' + ut_r' / r + ut_tt' / r ^ 2 + ut_zz' - ut' / r ^ 2 + 2 * ur_t' / r ^ 2 =
          -(ut_rr + ut_r / r + ut_tt / r ^ 2 + ut_zz - ut / r ^ 2 + 2 * ur_t / r ^ 2) ∧
       uz_rr' + uz_r' / r + uz_tt' / r ^ 2 + uz_zz' =
          -(uz_rr + uz_r / r + uz_tt / r ^ 2 + uz_zz))) ∧
    -- Fourier-space S-symmetry equivalence, z = 0 & m = 0 parity, and phase-lock corollary
    ((∀ (m : ℕ) (c : ℝ → ℂ) (z : ℝ), 1 ≤ m →
      let modeVal : ℝ → ℝ → ℝ := fun θ ζ =>
        2 * ((c ζ).re * Real.cos ((m : ℝ) * θ) - (c ζ).im * Real.sin ((m : ℝ) * θ))
      ((∀ θ : ℝ, modeVal (-θ) (-z) = modeVal θ z) ↔ c (-z) = star (c z)) ∧
      ((∀ θ : ℝ, modeVal (-θ) (-z) = -modeVal θ z) ↔ c (-z) = -star (c z)) ∧
      (c 0 = star (c 0) →
        (c 0).im = 0 ∧ ∀ θ : ℝ, modeVal θ 0 = 2 * (c 0).re * Real.cos ((m : ℝ) * θ)) ∧
      (c 0 = -star (c 0) →
        (c 0).re = 0 ∧ ∀ θ : ℝ, modeVal θ 0 = -2 * (c 0).im * Real.sin ((m : ℝ) * θ))) ∧
     (∀ (ur0 ut0 uz0 : ℝ → ℝ) (z : ℝ),
      (((ur0 (-z) : ℂ) = star (ur0 z : ℂ)) ↔ ur0 (-z) = ur0 z) ∧
      (((ut0 (-z) : ℂ) = -star (ut0 z : ℂ)) ↔ ut0 (-z) = -ut0 z) ∧
      (((uz0 (-z) : ℂ) = -star (uz0 z : ℂ)) ↔ uz0 (-z) = -uz0 z)) ∧
     (∀ (m : ℤ) (φ s : ℝ) (u_pos u_neg : ℂ),
      u_pos ≠ 0 → (s = 1 ∨ s = -1) → u_neg = (s : ℂ) * star u_pos →
      let rot : ℂ := Complex.exp (Complex.I * (m : ℂ) * (φ : ℂ))
      (rot * u_neg = (s : ℂ) * star (rot * u_pos) ↔ Real.sin ((m : ℝ) * φ) = 0) ∧
      (Real.sin ((m : ℝ) * φ) = 0 ↔ (rot = 1 ∨ rot = -1)))) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · -- Difference-mode quadratic beating
    intro ma mb θ hle m₀
    have hm0 : ((m₀ : ℝ) * θ) = (ma : ℝ) * θ - (mb : ℝ) * θ := by
      dsimp only [m₀]; rw [Nat.cast_sub hle]; ring
    have hsum : (((ma + mb : ℕ) : ℝ) * θ) = (ma : ℝ) * θ + (mb : ℝ) * θ := by
      push_cast; ring
    rw [hm0, hsum, Real.cos_sub, Real.cos_add, Real.sin_sub, Real.sin_add]
    refine ⟨by ring, by ring, by ring, by ring⟩
  · -- Forced Duhamel law
    intro σa σb σ₀ F₀ hgap hF₀ y
    have hgap_pos : 0 < σa + σb - σ₀ := by linarith only [hgap]
    have hgap_ne : σa + σb - σ₀ ≠ 0 := ne_of_gt hgap_pos
    refine ⟨?_, ?_, ?_, ?_⟩
    · dsimp only [y]; simp
    · intro t
      dsimp only [y]
      have hd1 : HasDerivAt (fun s => Real.exp ((σa + σb) * s))
          (Real.exp ((σa + σb) * t) * (σa + σb)) t := by
        have h := hasDerivAt_comp_exp_m33 ((hasDerivAt_id' t).const_mul (σa + σb))
        refine h.congr_deriv ?_; ring
      have hd2 : HasDerivAt (fun s => Real.exp (σ₀ * s))
          (Real.exp (σ₀ * t) * σ₀) t := by
        have h := hasDerivAt_comp_exp_m33 ((hasDerivAt_id' t).const_mul σ₀)
        refine h.congr_deriv ?_; ring
      have hd := (hd1.sub hd2).const_mul (F₀ / (σa + σb - σ₀))
      refine hd.congr_deriv ?_
      field_simp [hgap_ne]; ring
    · intro t ht
      dsimp only [y]
      have hexp_lt : Real.exp (σ₀ * t) < Real.exp ((σa + σb) * t) :=
        Real.exp_lt_exp.mpr (by nlinarith only [hgap, ht])
      exact mul_pos (div_pos hF₀ hgap_pos) (by linarith only [hexp_lt])
    · have hrew : (fun t : ℝ => y t / Real.exp (σ₀ * t)) =
          fun t => (F₀ / (σa + σb - σ₀)) * (Real.exp ((σa + σb - σ₀) * t) - 1) := by
        funext t
        dsimp only [y]
        have hepos : Real.exp (σ₀ * t) ≠ 0 := ne_of_gt (Real.exp_pos _)
        have hsplit : Real.exp ((σa + σb) * t) =
            Real.exp ((σa + σb - σ₀) * t) * Real.exp (σ₀ * t) := by
          rw [← Real.exp_add]; congr 1; ring
        rw [hsplit]
        field_simp [hepos, hgap_ne]
      rw [hrew]
      have hexp_top : Tendsto (fun t : ℝ => Real.exp ((σa + σb - σ₀) * t)) atTop atTop :=
        Real.tendsto_exp_atTop.comp (tendsto_id.const_mul_atTop hgap_pos)
      have hsub_top : Tendsto (fun t : ℝ => Real.exp ((σa + σb - σ₀) * t) - 1) atTop atTop := by
        simpa only [sub_eq_add_neg] using hexp_top.atTop_add tendsto_const_nhds
      exact hsub_top.const_mul_atTop (div_pos hF₀ hgap_pos)
  · -- Exact S-symmetry invariance of all four cylindrical NS operators
    intro r ur ur_r ur_t ur_z ur_rr ur_tt ur_zz
      ut ut_r ut_t ut_z ut_rr ut_tt ut_zz
      uz uz_r uz_t uz_z uz_rr uz_tt uz_zz
      p_r p_t p_z _
    dsimp only
    refine ⟨by ring, ⟨by ring, by ring, by ring⟩, ⟨by ring, by ring, by ring⟩,
      ⟨by ring, by ring, by ring⟩⟩
  · -- Fourier-space S-symmetry equivalence, z = 0 / m = 0 parity, and phase-lock
    refine ⟨?_, ?_, ?_⟩
    · intro m c z hm modeVal
      have hmpos : (0 : ℝ) < (m : ℝ) := by exact_mod_cast hm
      have hmne : (m : ℝ) ≠ 0 := ne_of_gt hmpos
      have hmode_neg : ∀ θ : ℝ, modeVal (-θ) (-z) =
          2 * ((c (-z)).re * Real.cos ((m : ℝ) * θ) + (c (-z)).im * Real.sin ((m : ℝ) * θ)) := by
        intro θ
        dsimp only [modeVal]
        have h1 : (m : ℝ) * -θ = -((m : ℝ) * θ) := by ring
        rw [h1, Real.cos_neg, Real.sin_neg]; ring
      refine ⟨?_, ?_, ?_, ?_⟩
      · constructor
        · intro hall
          have h0 := hall 0
          rw [hmode_neg 0] at h0
          dsimp only [modeVal] at h0
          simp only [mul_zero, Real.cos_zero, Real.sin_zero] at h0
          have hpi2 := hall (Real.pi / (2 * (m : ℝ)))
          rw [hmode_neg (Real.pi / (2 * (m : ℝ)))] at hpi2
          dsimp only [modeVal] at hpi2
          have harg : (m : ℝ) * (Real.pi / (2 * (m : ℝ))) = Real.pi / 2 := by
            field_simp [hmne]
          rw [harg, Real.cos_pi_div_two, Real.sin_pi_div_two] at hpi2
          apply Complex.ext
          · simp only [Complex.star_def, Complex.conj_re]; linarith only [h0]
          · simp only [Complex.star_def, Complex.conj_im]; linarith only [hpi2]
        · intro hc θ
          rw [hmode_neg θ, hc]
          dsimp only [modeVal]
          simp only [Complex.star_def, Complex.conj_re, Complex.conj_im]
          ring
      · constructor
        · intro hall
          have h0 := hall 0
          rw [hmode_neg 0] at h0
          dsimp only [modeVal] at h0
          simp only [mul_zero, Real.cos_zero, Real.sin_zero] at h0
          have hpi2 := hall (Real.pi / (2 * (m : ℝ)))
          rw [hmode_neg (Real.pi / (2 * (m : ℝ)))] at hpi2
          dsimp only [modeVal] at hpi2
          have harg : (m : ℝ) * (Real.pi / (2 * (m : ℝ))) = Real.pi / 2 := by
            field_simp [hmne]
          rw [harg, Real.cos_pi_div_two, Real.sin_pi_div_two] at hpi2
          apply Complex.ext
          · simp only [Complex.neg_re, Complex.star_def, Complex.conj_re]; linarith only [h0]
          · simp only [Complex.neg_im, Complex.star_def, Complex.conj_im]; linarith only [hpi2]
        · intro hc θ
          rw [hmode_neg θ, hc]
          dsimp only [modeVal]
          simp only [Complex.neg_re, Complex.neg_im, Complex.star_def, Complex.conj_re, Complex.conj_im]
          ring
      · intro hc0
        have him : (c 0).im = 0 := by
          have := congrArg Complex.im hc0
          simp only [Complex.star_def, Complex.conj_im] at this
          linarith only [this]
        refine ⟨him, fun θ => ?_⟩
        dsimp only [modeVal]; rw [him]; ring
      · intro hc0
        have hre : (c 0).re = 0 := by
          have := congrArg Complex.re hc0
          simp only [Complex.neg_re, Complex.star_def, Complex.conj_re] at this
          linarith only [this]
        refine ⟨hre, fun θ => ?_⟩
        dsimp only [modeVal]; rw [hre]; ring
    · intro ur0 ut0 uz0 z
      refine ⟨?_, ?_, ?_⟩
      · simp only [Complex.star_def, Complex.conj_ofReal, Complex.ofReal_inj]
      · simp only [Complex.star_def, Complex.conj_ofReal, ← Complex.ofReal_neg, Complex.ofReal_inj]
      · simp only [Complex.star_def, Complex.conj_ofReal, ← Complex.ofReal_neg, Complex.ofReal_inj]
    · intro m φ s u_pos u_neg hupos hs huneg rot
      have hrot_eq : rot = ((Real.cos ((m : ℝ) * φ) : ℝ) : ℂ) +
          ((Real.sin ((m : ℝ) * φ) : ℝ) : ℂ) * Complex.I := by
        dsimp only [rot]
        have harg : Complex.I * (m : ℂ) * (φ : ℂ) = ((((m : ℝ) * φ : ℝ) : ℂ)) * Complex.I := by
          push_cast; ring
        rw [harg, Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin]
      have hrot_re : rot.re = Real.cos ((m : ℝ) * φ) := by
        rw [hrot_eq]
        simp only [Complex.add_re, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im,
          Complex.I_re, Complex.I_im]
        ring
      have hrot_im : rot.im = Real.sin ((m : ℝ) * φ) := by
        rw [hrot_eq]
        simp only [Complex.add_im, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im,
          Complex.I_re, Complex.I_im]
        ring
      have hsne : (s : ℂ) ≠ 0 := by
        rcases hs with rfl | rfl <;> norm_num
      have hstar_ne : star u_pos ≠ 0 := by
        intro h0
        have := congrArg star h0
        simp only [star_star, star_zero] at this
        exact hupos this
      constructor
      · constructor
        · intro heq
          rw [huneg, star_mul'] at heq
          have hmul : ((s : ℂ) * star u_pos) * (rot - star rot) = 0 := by
            linear_combination heq
          have hfac : (s : ℂ) * star u_pos ≠ 0 := mul_ne_zero hsne hstar_ne
          have hdiff0 : rot - star rot = 0 := (mul_eq_zero.mp hmul).resolve_left hfac
          have hre_eq : rot = star rot := sub_eq_zero.mp hdiff0
          have him := congrArg Complex.im hre_eq
          simp only [Complex.star_def, Complex.conj_im, hrot_im] at him
          linarith only [him]
        · intro hsin0
          have hrot_self : rot = star rot := by
            apply Complex.ext
            · simp only [Complex.star_def, Complex.conj_re]
            · simp only [Complex.star_def, Complex.conj_im, hrot_im, hsin0, neg_zero]
          rw [huneg, star_mul', ← hrot_self]
          ring
      · constructor
        · intro hsin0
          have hcos2 : Real.cos ((m : ℝ) * φ) ^ 2 = 1 := by
            have := Real.sin_sq_add_cos_sq ((m : ℝ) * φ)
            rw [hsin0] at this; linarith only [this]
          have hcos : Real.cos ((m : ℝ) * φ) = 1 ∨ Real.cos ((m : ℝ) * φ) = -1 := by
            have hfac : (Real.cos ((m : ℝ) * φ) - 1) * (Real.cos ((m : ℝ) * φ) + 1) = 0 := by
              nlinarith only [hcos2]
            rcases mul_eq_zero.mp hfac with h1 | h2
            · left; linarith only [h1]
            · right; linarith only [h2]
          rcases hcos with hc1 | hc2
          · left; apply Complex.ext
            · simp [hrot_re, hc1]
            · simp [hrot_im, hsin0]
          · right; apply Complex.ext
            · simp [hrot_re, hc2]
            · simp [hrot_im, hsin0]
        · rintro (h1 | h2)
          · have := congrArg Complex.im h1; simpa [hrot_im] using this
          · have := congrArg Complex.im h2; simpa [hrot_im] using this

private lemma thm84_part_c :
    -- Unconditional linearized-NS Rayleigh-quotient cutoff
    (∀ (Λ_str ν κ_rz r_eff σ : ℝ) (m : ℤ), 0 < ν → 0 < r_eff →
      σ ≤ Λ_str - ν * (κ_rz ^ 2 + ((|(m : ℝ)| - 1) ^ 2) / r_eff ^ 2) →
      1 + r_eff * Real.sqrt (max 0 (Λ_str - ν * κ_rz ^ 2) / ν) < |(m : ℝ)| →
      σ < 0) ∧
    -- Unique universal scaling constant y_* solving y_*(1 + y_*)² = 1 with 4/9 < y_* < 1/2
    (∃ y_star : ℝ, (4 / 9 : ℝ) < y_star ∧ y_star < 1 / 2 ∧
      y_star * (1 + y_star) ^ 2 = 1 ∧
      (∀ y : ℝ, 0 ≤ y → y * (1 + y) ^ 2 = 1 → y = y_star) ∧
      -- Exact viscous shear-sheet dispersion cutoff, global maximizer, and sharp bracket
      (∀ (γ₀ ε ν_ang : ℝ), 0 < γ₀ → 0 < ε → 0 < ν_ang →
        let Re_s : ℝ := γ₀ / ν_ang
        let x_cut : ℝ := (Real.sqrt (1 + 4 * ε ^ 2 * Re_s) - 1) / (2 * ε)
        let M_u : ℝ := min (ε * Re_s / 2) ((Re_s / (2 * ε)) ^ (1 / 3 : ℝ))
        0 < x_cut ∧
        viscDispersion γ₀ ε ν_ang x_cut = 0 ∧
        (∀ x : ℝ, 0 < x → x < x_cut → 0 < viscDispersion γ₀ ε ν_ang x) ∧
        (∀ x : ℝ, x_cut < x → viscDispersion γ₀ ε ν_ang x < 0) ∧
        x_cut ≤ min (ε * Re_s) (Real.sqrt Re_s) ∧
        (∀ x : ℝ, 0 ≤ x →
          HasDerivAt (viscDispersion γ₀ ε ν_ang)
            (γ₀ * ε / (1 + ε * x) ^ 2 - 2 * ν_ang * x) x) ∧
        (∃ x_max : ℝ, 0 < x_max ∧ x_max < x_cut ∧
          2 * x_max * (1 + ε * x_max) ^ 2 = ε * Re_s ∧
          γ₀ * ε / (1 + ε * x_max) ^ 2 - 2 * ν_ang * x_max = 0 ∧
          (∀ x : ℝ, 0 ≤ x → 2 * x * (1 + ε * x) ^ 2 = ε * Re_s → x = x_max) ∧
          (∀ x : ℝ, 0 ≤ x → viscDispersion γ₀ ε ν_ang x ≤ viscDispersion γ₀ ε ν_ang x_max) ∧
          (4 / 9 : ℝ) * M_u < y_star * M_u ∧
          y_star * M_u ≤ x_max ∧
          x_max < M_u ∧
          (ε ^ 2 * Re_s = 2 → x_max = y_star * M_u)))) := by
  refine ⟨?_, ?_⟩
  · -- Unconditional Rayleigh-quotient cutoff
    intro Λ_str ν κ_rz r_eff σ m hν hr hσ hmlt
    set P : ℝ := max 0 (Λ_str - ν * κ_rz ^ 2)
    have hPnn : 0 ≤ P := le_max_left _ _
    have hPle : Λ_str - ν * κ_rz ^ 2 ≤ P := le_max_right _ _
    have hsq_lt : r_eff * Real.sqrt (P / ν) < |(m : ℝ)| - 1 := by linarith only [hmlt]
    have hsq_nn : 0 ≤ r_eff * Real.sqrt (P / ν) := by positivity
    have hsq2 : (r_eff * Real.sqrt (P / ν)) ^ 2 < (|(m : ℝ)| - 1) ^ 2 := by
      nlinarith only [hsq_lt, hsq_nn]
    rw [mul_pow, Real.sq_sqrt (div_nonneg hPnn (le_of_lt hν))] at hsq2
    have hP_lt : P < ν * (((|(m : ℝ)| - 1) ^ 2) / r_eff ^ 2) := by
      have hdiv : P / ν < ((|(m : ℝ)| - 1) ^ 2) / r_eff ^ 2 := by
        rw [lt_div_iff₀ (pow_pos hr 2)]; linarith only [hsq2]
      have hmul := mul_lt_mul_of_pos_left hdiv hν
      rwa [mul_div_cancel₀ _ (ne_of_gt hν)] at hmul
    linarith only [hσ, hPle, hP_lt]
  · -- Universal scaling root y_* and exact viscous shear-sheet dispersion theorem
    set p : ℝ → ℝ := fun y => y * (1 + y) ^ 2
    have hp_cont : ContinuousOn p (Set.Icc (4 / 9 : ℝ) (1 / 2 : ℝ)) := by
      dsimp only [p]; fun_prop
    have hp_strict : ∀ {y₁ y₂ : ℝ}, 0 ≤ y₁ → y₁ < y₂ → p y₁ < p y₂ := by
      intro y₁ y₂ hy₁ hlt
      dsimp only [p]
      have h1 : 0 < 1 + y₁ := by linarith only [hy₁]
      have h2 : (1 + y₁) ^ 2 < (1 + y₂) ^ 2 := by nlinarith only [h1, hlt]
      nlinarith only [hy₁, hlt, h1, h2]
    have hp_lo : p (4 / 9 : ℝ) < 1 := by dsimp only [p]; norm_num
    have hp_hi : 1 < p (1 / 2 : ℝ) := by dsimp only [p]; norm_num
    have hivt := intermediate_value_Icc (by norm_num : (4 / 9 : ℝ) ≤ 1 / 2) hp_cont
    have h1mem : (1 : ℝ) ∈ Set.Icc (p (4 / 9 : ℝ)) (p (1 / 2 : ℝ)) :=
      ⟨le_of_lt hp_lo, le_of_lt hp_hi⟩
    rcases hivt h1mem with ⟨y_star, ⟨hy_lo_le, hy_hi_le⟩, hy_eq⟩
    have hy_lo : (4 / 9 : ℝ) < y_star := lt_of_le_of_ne hy_lo_le fun h => by
      rw [← h] at hy_eq; linarith only [hp_lo, hy_eq]
    have hy_hi : y_star < 1 / 2 := lt_of_le_of_ne hy_hi_le fun h => by
      rw [h] at hy_eq; linarith only [hp_hi, hy_eq]
    have hy_pos : 0 < y_star := by linarith only [hy_lo]
    have hy_uniq : ∀ y : ℝ, 0 ≤ y → y * (1 + y) ^ 2 = 1 → y = y_star := by
      intro y hy hpy
      rcases lt_trichotomy y y_star with hlt | heq | hgt
      · exfalso; have := hp_strict hy hlt; dsimp only [p] at this; linarith only [this, hpy, hy_eq]
      · exact heq
      · exfalso; have := hp_strict (le_of_lt hy_pos) hgt; dsimp only [p] at this
        linarith only [this, hpy, hy_eq]
    refine ⟨y_star, hy_lo, hy_hi, hy_eq, hy_uniq, ?_⟩
    intro γ₀ ε ν_ang hγ₀ hε hν Re_s x_cut M_u
    have hRe_pos : 0 < Re_s := div_pos hγ₀ hν
    have hεne : ε ≠ 0 := ne_of_gt hε
    have hνne : ν_ang ≠ 0 := ne_of_gt hν
    set S : ℝ := Real.sqrt (1 + 4 * ε ^ 2 * Re_s)
    have hS2 : S ^ 2 = 1 + 4 * ε ^ 2 * Re_s := Real.sq_sqrt (by positivity)
    have hS_gt1 : 1 < S := by
      have h1 : (1 : ℝ) < 1 + 4 * ε ^ 2 * Re_s := by
        have : 0 < 4 * ε ^ 2 * Re_s := by positivity
        linarith only [this]
      calc (1 : ℝ) = Real.sqrt 1 := Real.sqrt_one.symm
        _ < Real.sqrt (1 + 4 * ε ^ 2 * Re_s) := Real.sqrt_lt_sqrt (by norm_num) h1
    have hxcut_pos : 0 < x_cut := div_pos (by linarith only [hS_gt1]) (by linarith only [hε])
    have hxcut_eq : x_cut * (1 + ε * x_cut) = ε * Re_s := by
      have h2 : 2 * ε * x_cut = S - 1 := by
        dsimp only [x_cut, S]; field_simp [hεne]
      have h3 : (2 * ε * x_cut) * (2 + 2 * ε * x_cut) = S ^ 2 - 1 := by
        rw [h2]; ring
      rw [hS2] at h3
      have h4 : 4 * ε * (x_cut * (1 + ε * x_cut)) = 4 * ε * (ε * Re_s) := by linarith only [h3]
      nlinarith only [h4, hε]
    have hdisp_fac : ∀ x : ℝ, 0 ≤ x →
        viscDispersion γ₀ ε ν_ang x =
          (ν_ang * x / (1 + ε * x)) * (ε * Re_s - x * (1 + ε * x)) := by
      intro x hx
      have hdpos : 0 < 1 + ε * x := by nlinarith only [hε, hx]
      have hdne : 1 + ε * x ≠ 0 := ne_of_gt hdpos
      unfold viscDispersion; dsimp only [Re_s]
      field_simp [hdne, hνne]
    have hdisp_cut : viscDispersion γ₀ ε ν_ang x_cut = 0 := by
      rw [hdisp_fac x_cut (le_of_lt hxcut_pos), hxcut_eq, sub_self, mul_zero]
    have hdisp_pos : ∀ x : ℝ, 0 < x → x < x_cut → 0 < viscDispersion γ₀ ε ν_ang x := by
      intro x hx hlt
      rw [hdisp_fac x (le_of_lt hx)]
      have hεx : ε * x < ε * x_cut := mul_lt_mul_of_pos_left hlt hε
      have hq : x * (1 + ε * x) < x_cut * (1 + ε * x_cut) := by nlinarith only [hx, hlt, hεx]
      have hden : 0 < 1 + ε * x := by nlinarith only [hε, hx]
      exact mul_pos (div_pos (mul_pos hν hx) hden) (by linarith only [hq, hxcut_eq])
    have hdisp_neg : ∀ x : ℝ, x_cut < x → viscDispersion γ₀ ε ν_ang x < 0 := by
      intro x hgt
      have hx : 0 < x := lt_trans hxcut_pos hgt
      rw [hdisp_fac x (le_of_lt hx)]
      have hεx : ε * x_cut < ε * x := mul_lt_mul_of_pos_left hgt hε
      have hq : x_cut * (1 + ε * x_cut) < x * (1 + ε * x) := by
        nlinarith only [hxcut_pos, hgt, hεx]
      have hden : 0 < 1 + ε * x := by nlinarith only [hε, hx]
      exact mul_neg_of_pos_of_neg (div_pos (mul_pos hν hx) hden) (by linarith only [hq, hxcut_eq])
    have hxcut_ub : x_cut ≤ min (ε * Re_s) (Real.sqrt Re_s) := by
      refine le_min ?_ ?_
      · have : 0 < ε * x_cut ^ 2 := by positivity
        nlinarith only [hxcut_eq, this]
      · have hsq_le : x_cut ^ 2 ≤ Re_s := by
          have : ε * x_cut ^ 2 ≤ ε * Re_s := by nlinarith only [hxcut_eq, hxcut_pos]
          nlinarith only [this, hε]
        exact Real.le_sqrt_of_sq_le hsq_le
    have hderiv : ∀ x : ℝ, 0 ≤ x →
        HasDerivAt (viscDispersion γ₀ ε ν_ang)
          (γ₀ * ε / (1 + ε * x) ^ 2 - 2 * ν_ang * x) x := by
      intro x hx
      have hdpos : 0 < 1 + ε * x := by nlinarith only [hε, hx]
      have hdne : 1 + ε * x ≠ 0 := ne_of_gt hdpos
      have hnum : HasDerivAt (fun t => γ₀ * ε * t) (γ₀ * ε) x := by
        have h := (hasDerivAt_id' x).const_mul (γ₀ * ε)
        refine h.congr_deriv ?_; ring
      have hden : HasDerivAt (fun t => 1 + ε * t) ε x := by
        have h := ((hasDerivAt_id' x).const_mul ε).const_add 1
        refine h.congr_deriv ?_; ring
      have h1 : HasDerivAt (fun t => γ₀ * ε * t / (1 + ε * t))
          ((γ₀ * ε * (1 + ε * x) - γ₀ * ε * x * ε) / (1 + ε * x) ^ 2) x :=
        hnum.div hden hdne
      have h2 : HasDerivAt (fun t => ν_ang * t ^ 2) (ν_ang * (2 * x)) x := by
        have h := ((hasDerivAt_id' x).pow 2).const_mul ν_ang
        refine h.congr_deriv ?_; ring
      refine (h1.sub h2).congr_deriv ?_
      field_simp [hdne]; ring
    refine ⟨hxcut_pos, hdisp_cut, hdisp_pos, hdisp_neg, hxcut_ub, hderiv, ?_⟩
    -- Unique global maximizer x_max solving g(x) := 2 x (1 + ε x)² = ε Re_s
    set g : ℝ → ℝ := fun x => 2 * x * (1 + ε * x) ^ 2
    have hg_strict : ∀ {x₁ x₂ : ℝ}, 0 ≤ x₁ → x₁ < x₂ → g x₁ < g x₂ := by
      intro x₁ x₂ hx₁ hlt
      dsimp only [g]
      have h1 : 0 < 1 + ε * x₁ := by nlinarith only [hε, hx₁]
      have hεx : ε * x₁ < ε * x₂ := mul_lt_mul_of_pos_left hlt hε
      have h2 : (1 + ε * x₁) ^ 2 < (1 + ε * x₂) ^ 2 := by nlinarith only [h1, hεx]
      nlinarith only [hx₁, hlt, h1, h2]
    have hg0 : g 0 = 0 := by dsimp only [g]; ring
    have hg_cut : ε * Re_s < g x_cut := by
      have hrew : g x_cut = 2 * (x_cut * (1 + ε * x_cut)) * (1 + ε * x_cut) := by
        dsimp only [g]; ring
      rw [hrew, hxcut_eq]
      have h1 : 1 < 1 + ε * x_cut := by nlinarith only [hε, hxcut_pos]
      have hεRe : 0 < ε * Re_s := mul_pos hε hRe_pos
      nlinarith only [h1, hεRe]
    have hg_cont : ContinuousOn g (Set.Icc 0 x_cut) := by dsimp only [g]; fun_prop
    have hivt_g := intermediate_value_Icc (le_of_lt hxcut_pos) hg_cont
    have hmem_g : ε * Re_s ∈ Set.Icc (g 0) (g x_cut) :=
      ⟨by rw [hg0]; exact le_of_lt (mul_pos hε hRe_pos), le_of_lt hg_cut⟩
    rcases hivt_g hmem_g with ⟨x_max, ⟨hxm0_le, hxmcut_le⟩, hxm_eq⟩
    have hxm_pos : 0 < x_max := lt_of_le_of_ne hxm0_le fun h => by
      rw [← h, hg0] at hxm_eq; linarith only [hxm_eq, mul_pos hε hRe_pos]
    have hxm_lt : x_max < x_cut := lt_of_le_of_ne hxmcut_le fun h => by
      rw [h] at hxm_eq; linarith only [hg_cut, hxm_eq]
    have hxm_uniq : ∀ x : ℝ, 0 ≤ x → 2 * x * (1 + ε * x) ^ 2 = ε * Re_s → x = x_max := by
      intro x hx hgx
      rcases lt_trichotomy x x_max with hlt | heq | hgt
      · exfalso; have := hg_strict hx hlt; dsimp only [g] at this; linarith only [this, hgx, hxm_eq]
      · exact heq
      · exfalso; have := hg_strict (le_of_lt hxm_pos) hgt; dsimp only [g] at this
        linarith only [this, hgx, hxm_eq]
    have hder_zero : γ₀ * ε / (1 + ε * x_max) ^ 2 - 2 * ν_ang * x_max = 0 := by
      have hdne : 1 + ε * x_max ≠ 0 := ne_of_gt (by nlinarith only [hε, hxm_pos])
      dsimp only [g, Re_s] at hxm_eq
      have h1 : γ₀ * ε = 2 * ν_ang * x_max * (1 + ε * x_max) ^ 2 := by
        have hmul := congrArg (fun t => ν_ang * t) hxm_eq
        have hrr : ν_ang * (ε * (γ₀ / ν_ang)) = γ₀ * ε := by field_simp [hνne]
        linarith only [hmul, hrr]
      field_simp [hdne]; linarith only [h1]
    have hglobal_max : ∀ x : ℝ, 0 ≤ x →
        viscDispersion γ₀ ε ν_ang x ≤ viscDispersion γ₀ ε ν_ang x_max := by
      intro x hx
      have hder_fac : ∀ t : ℝ, 0 ≤ t →
          γ₀ * ε / (1 + ε * t) ^ 2 - 2 * ν_ang * t =
            (ν_ang / (1 + ε * t) ^ 2) * (ε * Re_s - g t) := by
        intro t ht
        have hdne : 1 + ε * t ≠ 0 := ne_of_gt (by nlinarith only [hε, ht])
        dsimp only [g, Re_s]; field_simp [hdne, hνne]
      rcases le_or_gt x x_max with hle | hgt
      · have hc : ContinuousOn (fun t => γ₀ * ε / (1 + ε * t) ^ 2 - 2 * ν_ang * t)
            (Set.Icc x x_max) := by
          refine (continuousOn_const.div ?_ fun t ht => ?_).sub (by fun_prop)
          · fun_prop
          · exact ne_of_gt (pow_pos (by nlinarith only [hε, hx, ht.1]) 2)
        have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := x) (b := x_max)
          (f := viscDispersion γ₀ ε ν_ang)
          (f' := fun t => γ₀ * ε / (1 + ε * t) ^ 2 - 2 * ν_ang * t)
          (fun t ht => by
            rw [Set.uIcc_of_le hle] at ht
            exact hderiv t (le_trans hx ht.1))
          (hc.intervalIntegrable_of_Icc hle)
        have hnn : 0 ≤ ∫ t in x..x_max, (γ₀ * ε / (1 + ε * t) ^ 2 - 2 * ν_ang * t) := by
          refine intervalIntegral.integral_nonneg hle fun t ht => ?_
          have ht0 : 0 ≤ t := le_trans hx ht.1
          rw [hder_fac t ht0]
          have hg_le : g t ≤ ε * Re_s := by
            rw [← hxm_eq]
            rcases eq_or_lt_of_le ht.2 with rfl | hlt
            · exact le_refl _
            · exact le_of_lt (hg_strict ht0 hlt)
          exact mul_nonneg (div_nonneg (le_of_lt hν) (sq_nonneg _)) (by linarith only [hg_le])
        linarith only [hftc, hnn]
      · have hle : x_max ≤ x := le_of_lt hgt
        have hc : ContinuousOn (fun t => γ₀ * ε / (1 + ε * t) ^ 2 - 2 * ν_ang * t)
            (Set.Icc x_max x) := by
          refine (continuousOn_const.div ?_ fun t ht => ?_).sub (by fun_prop)
          · fun_prop
          · exact ne_of_gt (pow_pos (by nlinarith only [hε, hxm_pos, ht.1]) 2)
        have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := x_max) (b := x)
          (f := viscDispersion γ₀ ε ν_ang)
          (f' := fun t => γ₀ * ε / (1 + ε * t) ^ 2 - 2 * ν_ang * t)
          (fun t ht => by
            rw [Set.uIcc_of_le hle] at ht
            exact hderiv t (le_trans (le_of_lt hxm_pos) ht.1))
          (hc.intervalIntegrable_of_Icc hle)
        have hnp : (∫ t in x_max..x, (γ₀ * ε / (1 + ε * t) ^ 2 - 2 * ν_ang * t)) ≤ 0 := by
          have hneg_nn : 0 ≤ ∫ t in x_max..x, -(γ₀ * ε / (1 + ε * t) ^ 2 - 2 * ν_ang * t) := by
            refine intervalIntegral.integral_nonneg hle fun t ht => ?_
            have ht0 : 0 ≤ t := le_trans (le_of_lt hxm_pos) ht.1
            rw [hder_fac t ht0]
            have hg_ge : ε * Re_s ≤ g t := by
              rw [← hxm_eq]
              rcases eq_or_lt_of_le ht.1 with rfl | hlt
              · exact le_refl _
              · exact le_of_lt (hg_strict (le_of_lt hxm_pos) hlt)
            have hprod : (ν_ang / (1 + ε * t) ^ 2) * (ε * Re_s - g t) ≤ 0 :=
              mul_nonpos_of_nonneg_of_nonpos (div_nonneg (le_of_lt hν) (sq_nonneg _))
                (by linarith only [hg_ge])
            linarith only [hprod]
          rw [intervalIntegral.integral_neg] at hneg_nn
          linarith only [hneg_nn]
        linarith only [hftc, hnp]
    -- Sharp two-sided scaling bracket (4/9) M_u < y_* M_u ≤ x_max < M_u, attained at ε² Re_s = 2
    set A : ℝ := ε * Re_s / 2
    set B : ℝ := (Re_s / (2 * ε)) ^ (1 / 3 : ℝ)
    have hApos : 0 < A := by dsimp only [A]; positivity
    have hBpos : 0 < B := Real.rpow_pos_of_pos (by positivity) _
    have hB3 : B ^ 3 = Re_s / (2 * ε) := by
      dsimp only [B]
      rw [← Real.rpow_natCast, ← Real.rpow_mul (by positivity)]
      norm_num
    have hMpos : 0 < M_u := lt_min hApos hBpos
    have h49_lt : (4 / 9 : ℝ) * M_u < y_star * M_u := mul_lt_mul_of_pos_right hy_lo hMpos
    have hxm_lt_Mu : x_max < M_u := by
      have hg_Mu : ε * Re_s < g M_u := by
        rcases le_or_gt A B with hAB | hBA
        · have hMA : M_u = A := min_eq_left hAB
          rw [hMA]
          have h1 : g A = (ε * Re_s) * (1 + ε * A) ^ 2 := by dsimp only [g, A]; ring
          rw [h1]
          have hgt1 : 1 < (1 + ε * A) ^ 2 := by nlinarith only [mul_pos hε hApos]
          nlinarith only [hgt1, mul_pos hε hRe_pos]
        · have hMB : M_u = B := min_eq_right (le_of_lt hBA)
          rw [hMB]
          have h1 : 2 * ε ^ 2 * B ^ 3 = ε * Re_s := by
            rw [hB3]; field_simp [hεne]
          have hgt : 2 * ε ^ 2 * B ^ 3 < g B := by
            dsimp only [g]
            have : (ε * B) ^ 2 < (1 + ε * B) ^ 2 := by nlinarith only [mul_pos hε hBpos]
            nlinarith only [this, hBpos]
          linarith only [h1, hgt]
      by_contra hge
      push Not at hge
      rcases eq_or_lt_of_le hge with heq | hlt
      · rw [← heq] at hxm_eq; linarith only [hxm_eq, hg_Mu]
      · have := hg_strict (le_of_lt hMpos) hlt; linarith only [this, hxm_eq, hg_Mu]
    have hy_eq' : y_star * (1 + y_star) ^ 2 = 1 := hy_eq
    have hyMu_le : y_star * M_u ≤ x_max := by
      have hg_lo : g (y_star * M_u) ≤ ε * Re_s := by
        rcases le_or_gt (ε ^ 2 * Re_s) 2 with hreg | hreg
        · -- Sub-crossover regime ε² Re_s ≤ 2: M_u = A and ε A ≤ 1
          have hεA_le1 : ε * A ≤ 1 := by dsimp only [A]; linarith only [hreg]
          have hA3_le_B3 : A ^ 3 ≤ B ^ 3 := by
            have hdiff : B ^ 3 - A ^ 3 = (Re_s / (2 * ε)) * (1 - (ε ^ 2 * Re_s / 2) ^ 2) := by
              rw [hB3]; dsimp only [A]; field_simp [hεne]
            have h1 : (ε ^ 2 * Re_s / 2) ^ 2 ≤ 1 := by
              have hnn : 0 ≤ ε ^ 2 * Re_s / 2 := by positivity
              nlinarith only [hreg, hnn]
            have : 0 ≤ (Re_s / (2 * ε)) * (1 - (ε ^ 2 * Re_s / 2) ^ 2) :=
              mul_nonneg (by positivity) (by linarith only [h1])
            linarith only [hdiff, this]
          have hAB : A ≤ B := by
            have hfac : B ^ 3 - A ^ 3 = (B - A) * (B ^ 2 + B * A + A ^ 2) := by ring
            have hqpos : 0 < B ^ 2 + B * A + A ^ 2 := by positivity
            nlinarith only [hA3_le_B3, hfac, hqpos]
          have hMA : M_u = A := min_eq_left hAB
          rw [hMA]
          have h1 : 1 + ε * (y_star * A) ≤ 1 + y_star := by nlinarith only [hεA_le1, hy_pos]
          have h2 : (1 + ε * (y_star * A)) ^ 2 ≤ (1 + y_star) ^ 2 := by
            have : 0 < 1 + ε * (y_star * A) := by positivity
            nlinarith only [h1, this]
          calc g (y_star * A)
              = 2 * (y_star * A) * (1 + ε * (y_star * A)) ^ 2 := rfl
            _ ≤ 2 * (y_star * A) * (1 + y_star) ^ 2 :=
                mul_le_mul_of_nonneg_left h2 (by positivity)
            _ = (ε * Re_s) * (y_star * (1 + y_star) ^ 2) := by dsimp only [A]; ring
            _ = ε * Re_s := by rw [hy_eq', mul_one]
        · -- Super-crossover regime ε² Re_s > 2: M_u = B and ε B > 1
          have hB3_lt_A3 : B ^ 3 < A ^ 3 := by
            have hdiff : A ^ 3 - B ^ 3 = (Re_s / (2 * ε)) * ((ε ^ 2 * Re_s / 2) ^ 2 - 1) := by
              rw [hB3]; dsimp only [A]; field_simp [hεne]
            have h1 : 1 < (ε ^ 2 * Re_s / 2) ^ 2 := by nlinarith only [hreg]
            have : 0 < (Re_s / (2 * ε)) * ((ε ^ 2 * Re_s / 2) ^ 2 - 1) :=
              mul_pos (by positivity) (by linarith only [h1])
            linarith only [hdiff, this]
          have hBA : B < A := by
            have hfac : A ^ 3 - B ^ 3 = (A - B) * (A ^ 2 + A * B + B ^ 2) := by ring
            have hqpos : 0 < A ^ 2 + A * B + B ^ 2 := by positivity
            nlinarith only [hB3_lt_A3, hfac, hqpos]
          have hMB : M_u = B := min_eq_right (le_of_lt hBA)
          rw [hMB]
          have hεB3 : 1 < (ε * B) ^ 3 := by
            have : (ε * B) ^ 3 = ε ^ 2 * Re_s / 2 := by
              rw [mul_pow, hB3]; field_simp [hεne]
            linarith only [this, hreg]
          have hεB_gt1 : 1 < ε * B := by
            have hfac : (ε * B) ^ 3 - 1 = (ε * B - 1) * ((ε * B) ^ 2 + ε * B + 1) := by ring
            have hqpos : 0 < (ε * B) ^ 2 + ε * B + 1 := by positivity
            nlinarith only [hεB3, hfac, hqpos]
          have h1 : 1 + ε * (y_star * B) ≤ (ε * B) * (1 + y_star) := by
            nlinarith only [hεB_gt1]
          have h2 : (1 + ε * (y_star * B)) ^ 2 ≤ ((ε * B) * (1 + y_star)) ^ 2 := by
            have : 0 < 1 + ε * (y_star * B) := by positivity
            nlinarith only [h1, this]
          have hB3_eq : 2 * ε ^ 2 * B ^ 3 = ε * Re_s := by
            rw [hB3]; field_simp [hεne]
          calc g (y_star * B)
              = 2 * (y_star * B) * (1 + ε * (y_star * B)) ^ 2 := rfl
            _ ≤ 2 * (y_star * B) * ((ε * B) * (1 + y_star)) ^ 2 :=
                mul_le_mul_of_nonneg_left h2 (by positivity)
            _ = (2 * ε ^ 2 * B ^ 3) * (y_star * (1 + y_star) ^ 2) := by ring
            _ = ε * Re_s := by rw [hB3_eq, hy_eq', mul_one]
      by_contra hlt
      push Not at hlt
      have := hg_strict (le_of_lt hxm_pos) hlt
      linarith only [this, hxm_eq, hg_lo]
    have hatt : ε ^ 2 * Re_s = 2 → x_max = y_star * M_u := by
      intro hcrit
      have hA_eq : A = 1 / ε := by
        dsimp only [A]; field_simp [hεne]; linarith only [hcrit]
      have hB3_eq : B ^ 3 = (1 / ε) ^ 3 := by
        rw [hB3]; field_simp [hεne]; linarith only [hcrit]
      have hB_eq : B = 1 / ε := by
        have hfac : B ^ 3 - (1 / ε) ^ 3 = (B - 1 / ε) * (B ^ 2 + B * (1 / ε) + (1 / ε) ^ 2) := by ring
        have hqpos : 0 < B ^ 2 + B * (1 / ε) + (1 / ε) ^ 2 := by positivity
        nlinarith only [hB3_eq, hfac, hqpos]
      have hM_eq : M_u = 1 / ε := by
        change min A B = 1 / ε
        rw [hA_eq, hB_eq, min_self]
      have hg_att : 2 * (y_star * M_u) * (1 + ε * (y_star * M_u)) ^ 2 = ε * Re_s := by
        rw [hM_eq]
        have hmul1 : ε * (y_star * (1 / ε)) = y_star := by field_simp [hεne]
        rw [hmul1]
        have h2 : 2 * (y_star * (1 / ε)) * (1 + y_star) ^ 2 = (2 / ε) * (y_star * (1 + y_star) ^ 2) := by ring
        rw [h2, hy_eq', mul_one]
        field_simp [hεne]; linarith only [hcrit]
      exact (hxm_uniq (y_star * M_u) (by positivity) hg_att).symm
    exact ⟨x_max, hxm_pos, hxm_lt, hxm_eq, hder_zero, hxm_uniq, hglobal_max,
      h49_lt, hyMu_le, hxm_lt_Mu, hatt⟩

/-- **Theorem 84 (Cylindrical Azimuthal Triad Conservation, Difference-Mode Subharmonic
Pumping, `SO(3)` `S`-Symmetry Invariance, and Exact Viscous Dispersion Cutoff & Peak Law).**
Establishes:
- **(a)** Exact pointwise metric skew-symmetry, exact cylindrical triad divergence identity
  for `m₁ + m₂ + m₃ = 0` with `HasDerivAt` flux certification, detailed triad energy
  conservation `τ₀ + τ₁ + τ₂ = 0`, and exact cylindrical axial angular-momentum balance
  with `2π`-periodic `θ`-average elimination of convective and pressure torques;
- **(b)** Exact difference-mode quadratic beating across all four `cos`/`sin` pairings,
  exact `HasDerivAt` forced Duhamel law with unbounded growth over `exp(σ₀ t)`, exact
  `SO(3)` `S`-symmetry invariance of all four cylindrical 3D Navier–Stokes operators,
  Fourier-space parity equivalence at `z = 0` and `m = 0`, and the discrete phase-lock
  corollary `e^{i m φ} ∈ {±1}`;
- **(c)** Unconditional linearized-NS Rayleigh-quotient viscous cutoff and exact viscous
  shear-sheet dispersion cutoff `x_cut`, global maximizer `x_max`, and sharp universal
  two-sided bracket `(4/9) M_u < y_* M_u ≤ x_max < M_u` attained at `ε² Re_s = 2`. -/
theorem cylindrical_azimuthal_triads_s_symmetry_and_viscous_cutoff :
    -- Part 84(a): Cylindrical azimuthal triad conservation & axial angular-momentum balance
    ((∀ (r : ℝ) (u v w : Fin 3 → ℂ), r ≠ 0 →
        (∑ j : Fin 3, w j * cylAdvMetric r u v j) +
          (∑ j : Fin 3, v j * cylAdvMetric r u w j) = 0) ∧
      (∀ (m₁ m₂ m₃ : ℤ) (r : ℝ) (u₁ du₁dr du₁dz v₂ dv₂dr dv₂dz w₃ dw₃dr dw₃dz : Fin 3 → ℂ),
        m₁ + m₂ + m₃ = 0 → r ≠ 0 →
        let I123 : ℂ := (r : ℂ) * ∑ j : Fin 3, w₃ j * cylAdvMode r m₂ u₁ v₂ dv₂dr dv₂dz j
        let I132 : ℂ := (r : ℂ) * ∑ j : Fin 3, v₂ j * cylAdvMode r m₃ u₁ w₃ dw₃dr dw₃dz j
        let vw : ℂ := ∑ j : Fin 3, v₂ j * w₃ j
        let dr_flux : ℂ :=
          u₁ 0 * vw + (r : ℂ) * du₁dr 0 * vw +
            (r : ℂ) * u₁ 0 * (∑ j : Fin 3, (dv₂dr j * w₃ j + v₂ j * dw₃dr j))
        let dz_flux : ℂ :=
          (r : ℂ) * du₁dz 2 * vw +
            (r : ℂ) * u₁ 2 * (∑ j : Fin 3, (dv₂dz j * w₃ j + v₂ j * dw₃dz j))
        I123 + I132 = dr_flux + dz_flux - (r : ℂ) * cylDivMode r m₁ u₁ du₁dr du₁dz * vw) ∧
      (∀ (r z : ℝ) (u₁r v₂r w₃r u₁z v₂z w₃z : ℝ → Fin 3 → ℂ)
          (du₁dr dv₂dr dw₃dr du₁dz dv₂dz dw₃dz : Fin 3 → ℂ),
        (∀ j : Fin 3, HasDerivAt (fun s => u₁r s j) (du₁dr j) r) →
        (∀ j : Fin 3, HasDerivAt (fun s => v₂r s j) (dv₂dr j) r) →
        (∀ j : Fin 3, HasDerivAt (fun s => w₃r s j) (dw₃dr j) r) →
        (∀ j : Fin 3, HasDerivAt (fun s => u₁z s j) (du₁dz j) z) →
        (∀ j : Fin 3, HasDerivAt (fun s => v₂z s j) (dv₂dz j) z) →
        (∀ j : Fin 3, HasDerivAt (fun s => w₃z s j) (dw₃dz j) z) →
        HasDerivAt
          (fun s : ℝ => (s : ℂ) * u₁r s 0 * (∑ j : Fin 3, v₂r s j * w₃r s j))
          (u₁r r 0 * (∑ j : Fin 3, v₂r r j * w₃r r j) +
            (r : ℂ) * du₁dr 0 * (∑ j : Fin 3, v₂r r j * w₃r r j) +
            (r : ℂ) * u₁r r 0 * (∑ j : Fin 3, (dv₂dr j * w₃r r j + v₂r r j * dw₃dr j))) r ∧
        HasDerivAt
          (fun s : ℝ => (r : ℂ) * u₁z s 2 * (∑ j : Fin 3, v₂z s j * w₃z s j))
          ((r : ℂ) * du₁dz 2 * (∑ j : Fin 3, v₂z z j * w₃z z j) +
            (r : ℂ) * u₁z z 2 * (∑ j : Fin 3, (dv₂dz j * w₃z z j + v₂z z j * dw₃dz j))) z) ∧
      (∀ (T : Fin 3 → Fin 3 → Fin 3 → ℂ),
        (∀ a b c : Fin 3, T a b c + T a c b = 0) →
        let τ₀ : ℝ := -(T 1 2 0 + T 2 1 0).re
        let τ₁ : ℝ := -(T 2 0 1 + T 0 2 1).re
        let τ₂ : ℝ := -(T 0 1 2 + T 1 0 2).re
        τ₀ + τ₁ + τ₂ = 0) ∧
      ((∀ (r ur ut uz dur_dr dut_dr dut_dt dut_dz duz_dz : ℝ), r ≠ 0 →
        r ^ 2 * (ur * dut_dr + (ut / r) * dut_dt + uz * dut_dz + ur * ut / r) =
          (2 * r * ur * ut + r ^ 2 * dur_dr * ut + r ^ 2 * ur * dut_dr) +
          (2 * r * ut * dut_dt) +
          (r ^ 2 * duz_dz * ut + r ^ 2 * uz * dut_dz) -
          r ^ 2 * (ur / r + dur_dr + dut_dt / r + duz_dz) * ut) ∧
       (∀ (r θ z : ℝ) (ur_r ut_r ut_t uz_z ut_z : ℝ → ℝ)
          (dur_dr dut_dr dut_dt duz_dz dut_dz : ℝ),
        HasDerivAt ur_r dur_dr r → HasDerivAt ut_r dut_dr r →
        HasDerivAt ut_t dut_dt θ →
        HasDerivAt uz_z duz_dz z → HasDerivAt ut_z dut_dz z →
        HasDerivAt (fun s => s ^ 2 * ur_r s * ut_r s)
          (2 * r * ur_r r * ut_r r + r ^ 2 * dur_dr * ut_r r + r ^ 2 * ur_r r * dut_dr) r ∧
        HasDerivAt (fun s => r * (ut_t s) ^ 2) (2 * r * ut_t θ * dut_dt) θ ∧
        HasDerivAt (fun s => r ^ 2 * uz_z s * ut_z s)
          (r ^ 2 * duz_dz * ut_z z + r ^ 2 * uz_z z * dut_dz) z) ∧
       (∀ (r : ℝ) (ut dut p dp : ℝ → ℝ),
        (∀ θ ∈ Set.uIcc (0 : ℝ) (2 * Real.pi), HasDerivAt ut (dut θ) θ ∧ HasDerivAt p (dp θ) θ) →
        ContinuousOn dut (Set.Icc 0 (2 * Real.pi)) →
        ContinuousOn dp (Set.Icc 0 (2 * Real.pi)) →
        ut (2 * Real.pi) = ut 0 → p (2 * Real.pi) = p 0 →
        (∫ θ in (0 : ℝ)..(2 * Real.pi), 2 * r * ut θ * dut θ) = 0 ∧
        (∫ θ in (0 : ℝ)..(2 * Real.pi), dp θ) = 0))) ∧
    -- Part 84(b): Difference-mode subharmonic pumping & exact S-symmetry invariance
    ((∀ (ma mb : ℕ) (θ : ℝ), mb ≤ ma →
        let m₀ : ℕ := ma - mb
        Real.cos ((ma : ℝ) * θ) * Real.cos ((mb : ℝ) * θ) =
          (1 / 2 : ℝ) * (Real.cos ((m₀ : ℝ) * θ) + Real.cos (((ma + mb : ℕ) : ℝ) * θ)) ∧
        Real.sin ((ma : ℝ) * θ) * Real.sin ((mb : ℝ) * θ) =
          (1 / 2 : ℝ) * (Real.cos ((m₀ : ℝ) * θ) - Real.cos (((ma + mb : ℕ) : ℝ) * θ)) ∧
        Real.sin ((ma : ℝ) * θ) * Real.cos ((mb : ℝ) * θ) =
          (1 / 2 : ℝ) * (Real.sin ((m₀ : ℝ) * θ) + Real.sin (((ma + mb : ℕ) : ℝ) * θ)) ∧
        Real.cos ((ma : ℝ) * θ) * Real.sin ((mb : ℝ) * θ) =
          (1 / 2 : ℝ) * (-Real.sin ((m₀ : ℝ) * θ) + Real.sin (((ma + mb : ℕ) : ℝ) * θ))) ∧
      (∀ (σa σb σ₀ F₀ : ℝ), σ₀ < σa + σb → 0 < F₀ →
        let y : ℝ → ℝ := fun t =>
          (F₀ / (σa + σb - σ₀)) * (Real.exp ((σa + σb) * t) - Real.exp (σ₀ * t))
        y 0 = 0 ∧
        (∀ t : ℝ, HasDerivAt y (σ₀ * y t + F₀ * Real.exp ((σa + σb) * t)) t) ∧
        (∀ t : ℝ, 0 < t → 0 < y t) ∧
        Tendsto (fun t : ℝ => y t / Real.exp (σ₀ * t)) atTop atTop) ∧
      (∀ (r ur ur_r ur_t ur_z ur_rr ur_tt ur_zz
          ut ut_r ut_t ut_z ut_rr ut_tt ut_zz
          uz uz_r uz_t uz_z uz_rr uz_tt uz_zz
          p_r p_t p_z : ℝ), r ≠ 0 →
        let ur' := ur;   let ur_r' := ur_r;   let ur_t' := -ur_t;  let ur_z' := -ur_z
        let ur_rr' := ur_rr; let ur_tt' := ur_tt; let ur_zz' := ur_zz
        let ut' := -ut;  let ut_r' := -ut_r;  let ut_t' := ut_t;   let ut_z' := ut_z
        let ut_rr' := -ut_rr; let ut_tt' := -ut_tt; let ut_zz' := -ut_zz
        let uz' := -uz;  let uz_r' := -uz_r;  let uz_t' := uz_t;   let uz_z' := uz_z
        let uz_rr' := -uz_rr; let uz_tt' := -uz_tt; let uz_zz' := -uz_zz
        let p_r' := p_r; let p_t' := -p_t;    let p_z' := -p_z
        (ur' / r + ur_r' + ut_t' / r + uz_z' = ur / r + ur_r + ut_t / r + uz_z) ∧
        (p_r' = p_r ∧ p_t' / r = -(p_t / r) ∧ p_z' = -p_z) ∧
        (ur' * ur_r' + (ut' / r) * ur_t' + uz' * ur_z' - ut' ^ 2 / r =
            (ur * ur_r + (ut / r) * ur_t + uz * ur_z - ut ^ 2 / r) ∧
         ur' * ut_r' + (ut' / r) * ut_t' + uz' * ut_z' + ur' * ut' / r =
            -(ur * ut_r + (ut / r) * ut_t + uz * ut_z + ur * ut / r) ∧
         ur' * uz_r' + (ut' / r) * uz_t' + uz' * uz_z' =
            -(ur * uz_r + (ut / r) * uz_t + uz * uz_z)) ∧
        (ur_rr' + ur_r' / r + ur_tt' / r ^ 2 + ur_zz' - ur' / r ^ 2 - 2 * ut_t' / r ^ 2 =
            (ur_rr + ur_r / r + ur_tt / r ^ 2 + ur_zz - ur / r ^ 2 - 2 * ut_t / r ^ 2) ∧
         ut_rr' + ut_r' / r + ut_tt' / r ^ 2 + ut_zz' - ut' / r ^ 2 + 2 * ur_t' / r ^ 2 =
            -(ut_rr + ut_r / r + ut_tt / r ^ 2 + ut_zz - ut / r ^ 2 + 2 * ur_t / r ^ 2) ∧
         uz_rr' + uz_r' / r + uz_tt' / r ^ 2 + uz_zz' =
            -(uz_rr + uz_r / r + uz_tt / r ^ 2 + uz_zz))) ∧
      ((∀ (m : ℕ) (c : ℝ → ℂ) (z : ℝ), 1 ≤ m →
        let modeVal : ℝ → ℝ → ℝ := fun θ ζ =>
          2 * ((c ζ).re * Real.cos ((m : ℝ) * θ) - (c ζ).im * Real.sin ((m : ℝ) * θ))
        ((∀ θ : ℝ, modeVal (-θ) (-z) = modeVal θ z) ↔ c (-z) = star (c z)) ∧
        ((∀ θ : ℝ, modeVal (-θ) (-z) = -modeVal θ z) ↔ c (-z) = -star (c z)) ∧
        (c 0 = star (c 0) →
          (c 0).im = 0 ∧ ∀ θ : ℝ, modeVal θ 0 = 2 * (c 0).re * Real.cos ((m : ℝ) * θ)) ∧
        (c 0 = -star (c 0) →
          (c 0).re = 0 ∧ ∀ θ : ℝ, modeVal θ 0 = -2 * (c 0).im * Real.sin ((m : ℝ) * θ))) ∧
       (∀ (ur0 ut0 uz0 : ℝ → ℝ) (z : ℝ),
        (((ur0 (-z) : ℂ) = star (ur0 z : ℂ)) ↔ ur0 (-z) = ur0 z) ∧
        (((ut0 (-z) : ℂ) = -star (ut0 z : ℂ)) ↔ ut0 (-z) = -ut0 z) ∧
        (((uz0 (-z) : ℂ) = -star (uz0 z : ℂ)) ↔ uz0 (-z) = -uz0 z)) ∧
       (∀ (m : ℤ) (φ s : ℝ) (u_pos u_neg : ℂ),
        u_pos ≠ 0 → (s = 1 ∨ s = -1) → u_neg = (s : ℂ) * star u_pos →
        let rot : ℂ := Complex.exp (Complex.I * (m : ℂ) * (φ : ℂ))
        (rot * u_neg = (s : ℂ) * star (rot * u_pos) ↔ Real.sin ((m : ℝ) * φ) = 0) ∧
        (Real.sin ((m : ℝ) * φ) = 0 ↔ (rot = 1 ∨ rot = -1))))) ∧
    -- Part 84(c): Unconditional Rayleigh cutoff & exact viscous shear-sheet dispersion law
    ((∀ (Λ_str ν κ_rz r_eff σ : ℝ) (m : ℤ), 0 < ν → 0 < r_eff →
        σ ≤ Λ_str - ν * (κ_rz ^ 2 + ((|(m : ℝ)| - 1) ^ 2) / r_eff ^ 2) →
        1 + r_eff * Real.sqrt (max 0 (Λ_str - ν * κ_rz ^ 2) / ν) < |(m : ℝ)| →
        σ < 0) ∧
      (∃ y_star : ℝ, (4 / 9 : ℝ) < y_star ∧ y_star < 1 / 2 ∧
        y_star * (1 + y_star) ^ 2 = 1 ∧
        (∀ y : ℝ, 0 ≤ y → y * (1 + y) ^ 2 = 1 → y = y_star) ∧
        (∀ (γ₀ ε ν_ang : ℝ), 0 < γ₀ → 0 < ε → 0 < ν_ang →
          let Re_s : ℝ := γ₀ / ν_ang
          let x_cut : ℝ := (Real.sqrt (1 + 4 * ε ^ 2 * Re_s) - 1) / (2 * ε)
          let M_u : ℝ := min (ε * Re_s / 2) ((Re_s / (2 * ε)) ^ (1 / 3 : ℝ))
          0 < x_cut ∧
          viscDispersion γ₀ ε ν_ang x_cut = 0 ∧
          (∀ x : ℝ, 0 < x → x < x_cut → 0 < viscDispersion γ₀ ε ν_ang x) ∧
          (∀ x : ℝ, x_cut < x → viscDispersion γ₀ ε ν_ang x < 0) ∧
          x_cut ≤ min (ε * Re_s) (Real.sqrt Re_s) ∧
          (∀ x : ℝ, 0 ≤ x →
            HasDerivAt (viscDispersion γ₀ ε ν_ang)
              (γ₀ * ε / (1 + ε * x) ^ 2 - 2 * ν_ang * x) x) ∧
          (∃ x_max : ℝ, 0 < x_max ∧ x_max < x_cut ∧
            2 * x_max * (1 + ε * x_max) ^ 2 = ε * Re_s ∧
            γ₀ * ε / (1 + ε * x_max) ^ 2 - 2 * ν_ang * x_max = 0 ∧
            (∀ x : ℝ, 0 ≤ x → 2 * x * (1 + ε * x) ^ 2 = ε * Re_s → x = x_max) ∧
            (∀ x : ℝ, 0 ≤ x → viscDispersion γ₀ ε ν_ang x ≤ viscDispersion γ₀ ε ν_ang x_max) ∧
            (4 / 9 : ℝ) * M_u < y_star * M_u ∧
            y_star * M_u ≤ x_max ∧
            x_max < M_u ∧
            (ε ^ 2 * Re_s = 2 → x_max = y_star * M_u))))) := by
  exact ⟨thm84_part_a, thm84_part_b, thm84_part_c⟩

-- ============================================================================
-- Section 5: Theorem 85 — Exact Stretched-Tube Viscous Memory Quenching PDE,
-- Coupled Dissipation-Surge Criterion & Multi-Generation Escape-Hatch Dichotomy
-- ============================================================================

private lemma prod_one_sub_le_exp_neg_sum {η : ℕ → ℝ} :
    ∀ n : ℕ, (∀ j < n, 0 ≤ η j ∧ η j ≤ 1) →
      (∏ j ∈ Finset.range n, (1 - η j)) ≤ Real.exp (-(∑ j ∈ Finset.range n, η j)) := by
  intro n
  induction n with
  | zero =>
      intro _; simp
  | succ k ih =>
      intro hη
      have ih' := ih fun j hj => hη j (Nat.lt_succ_of_lt hj)
      have hk := hη k (Nat.lt_succ_self k)
      have h1sub_nn : 0 ≤ 1 - η k := by linarith only [hk.2]
      have h1sub_exp : 1 - η k ≤ Real.exp (-η k) := by
        have := Real.add_one_le_exp (-η k)
        linarith only [this]
      rw [Finset.prod_range_succ, Finset.sum_range_succ, neg_add, Real.exp_add]
      have hprod_nn : 0 ≤ ∏ j ∈ Finset.range k, (1 - η j) :=
        Finset.prod_nonneg fun j hj => by
          have hjlt : j < k := Finset.mem_range.mp hj
          linarith only [(hη j (Nat.lt_succ_of_lt hjlt)).2]
      calc (∏ j ∈ Finset.range k, (1 - η j)) * (1 - η k)
          ≤ Real.exp (-(∑ j ∈ Finset.range k, η j)) * (1 - η k) :=
            mul_le_mul_of_nonneg_right ih' h1sub_nn
        _ ≤ Real.exp (-(∑ j ∈ Finset.range k, η j)) * Real.exp (-η k) :=
            mul_le_mul_of_nonneg_left h1sub_exp (le_of_lt (Real.exp_pos _))

private lemma one_sub_sum_le_prod_one_sub {η : ℕ → ℝ} :
    ∀ n : ℕ, (∀ j < n, 0 ≤ η j ∧ η j ≤ 1) →
      1 - (∑ j ∈ Finset.range n, η j) ≤ ∏ j ∈ Finset.range n, (1 - η j) := by
  intro n
  induction n with
  | zero =>
      intro _; simp
  | succ k ih =>
      intro hη
      have ih' := ih fun j hj => hη j (Nat.lt_succ_of_lt hj)
      have hk := hη k (Nat.lt_succ_self k)
      have h1sub_nn : 0 ≤ 1 - η k := by linarith only [hk.2]
      have hS_nn : 0 ≤ ∑ j ∈ Finset.range k, η j :=
        Finset.sum_nonneg fun j hj => (hη j (Nat.lt_succ_of_lt (Finset.mem_range.mp hj))).1
      rw [Finset.prod_range_succ, Finset.sum_range_succ]
      have hmul : (1 - ∑ j ∈ Finset.range k, η j) * (1 - η k) ≤
          (∏ j ∈ Finset.range k, (1 - η j)) * (1 - η k) :=
        mul_le_mul_of_nonneg_right ih' h1sub_nn
      have hprod_nn : 0 ≤ (∑ j ∈ Finset.range k, η j) * η k := mul_nonneg hS_nn hk.1
      nlinarith only [hmul, hprod_nn]

private lemma sum_inv_sq_shift_two_le (n : ℕ) :
    (∑ j ∈ Finset.range n, (1 : ℝ) / ((j : ℝ) + 2) ^ 2) ≤ 1 - 1 / ((n : ℝ) + 1) := by
  induction n with
  | zero =>
      simp
  | succ k ih =>
      rw [Finset.sum_range_succ]
      have hk1 : (0 : ℝ) < (k : ℝ) + 1 := by positivity
      have hk2 : (0 : ℝ) < (k : ℝ) + 2 := by positivity
      have hterm : (1 : ℝ) / ((k : ℝ) + 2) ^ 2 ≤ 1 / ((k : ℝ) + 1) - 1 / ((k : ℝ) + 2) := by
        have htele : 1 / ((k : ℝ) + 1) - 1 / ((k : ℝ) + 2) =
            1 / (((k : ℝ) + 1) * ((k : ℝ) + 2)) := by
          field_simp [ne_of_gt hk1, ne_of_gt hk2]; ring
        rw [htele, div_le_div_iff₀ (pow_pos hk2 2) (mul_pos hk1 hk2)]
        nlinarith only [hk1, hk2]
      have hcast : ((k + 1 : ℕ) : ℝ) + 1 = (k : ℝ) + 2 := by push_cast; ring
      rw [hcast]
      linarith only [ih, hterm]

private lemma thm85_part_a1 :
    -- 1. Exact 3D cylindrical stretched-tube Navier–Stokes PDE certification for ω_s and Γ
    (∀ (Γ₀ ν ρ t : ℝ) (v lam_s : ℝ → ℝ),
      0 < v t → 0 < ρ → HasDerivAt v (4 * ν - lam_s t * v t) t →
      let vt : ℝ := v t
      let v' : ℝ := 4 * ν - lam_s t * vt
      let E : ℝ := Real.exp (-(ρ ^ 2) / vt)
      let ω_t : ℝ := (Γ₀ / (Real.pi * vt ^ 2)) * E * (ρ ^ 2 / vt - 1) * v'
      let ω_ρ_fn : ℝ → ℝ := fun r =>
        (Γ₀ / (Real.pi * vt)) * Real.exp (-(r ^ 2) / vt) * (-2 * r / vt)
      let ω_ρρ : ℝ := (Γ₀ / (Real.pi * vt)) * E * (4 * ρ ^ 2 / vt ^ 2 - 2 / vt)
      let Γ_t : ℝ := -(Γ₀ / (2 * Real.pi)) * E * (ρ ^ 2 * v' / vt ^ 2)
      let Γ_ρ_fn : ℝ → ℝ := fun r =>
        (Γ₀ / (2 * Real.pi)) * Real.exp (-(r ^ 2) / vt) * (2 * r / vt)
      let Γ_ρρ : ℝ := (Γ₀ / (2 * Real.pi)) * E * (2 / vt - 4 * ρ ^ 2 / vt ^ 2)
      HasDerivAt (fun s => blTubeOmega Γ₀ v ρ s) ω_t t ∧
      HasDerivAt (fun r => blTubeOmega Γ₀ v r t) (ω_ρ_fn ρ) ρ ∧
      HasDerivAt ω_ρ_fn ω_ρρ ρ ∧
      ω_t + (-(1 / 2 : ℝ) * lam_s t * ρ) * ω_ρ_fn ρ =
        lam_s t * blTubeOmega Γ₀ v ρ t + ν * (ω_ρρ + (1 / ρ) * ω_ρ_fn ρ) ∧
      HasDerivAt (fun s => blTubeGamma Γ₀ v ρ s) Γ_t t ∧
      HasDerivAt (fun r => blTubeGamma Γ₀ v r t) (Γ_ρ_fn ρ) ρ ∧
      HasDerivAt Γ_ρ_fn Γ_ρρ ρ ∧
      Γ_t + (-(1 / 2 : ℝ) * lam_s t * ρ) * Γ_ρ_fn ρ =
        ν * (Γ_ρρ - (1 / ρ) * Γ_ρ_fn ρ)) ∧
    -- 2. Exact closed-form integral, Act I amplification, peak condition & strain-reversal necessity
    (∀ (Γ₀ ν δ₀sq T : ℝ) (v lam_s Λ : ℝ → ℝ),
      0 < Γ₀ → 0 < ν → 0 < δ₀sq → 0 ≤ T →
      v 0 = δ₀sq → Λ 0 = 0 →
      (∀ s ∈ Set.Icc (0 : ℝ) T, HasDerivAt v (4 * ν - lam_s s * v s) s ∧ HasDerivAt Λ (lam_s s) s) →
      ContinuousOn lam_s (Set.Icc 0 T) →
      (∀ t ∈ Set.Icc (0 : ℝ) T,
        v t = Real.exp (-Λ t) * (δ₀sq + 4 * ν * ∫ s in (0 : ℝ)..t, Real.exp (Λ s)) ∧
        0 < v t ∧
        blTubeOmega Γ₀ v 0 t = Γ₀ / (Real.pi * v t)) ∧
      (4 * ν < lam_s 0 * δ₀sq →
        4 * ν - lam_s 0 * v 0 < 0 ∧
        ∃ dω₀ : ℝ, 0 < dω₀ ∧ HasDerivAt (fun s => blTubeOmega Γ₀ v 0 s) dω₀ 0) ∧
      (∀ t_pk ∈ Set.Icc (0 : ℝ) T,
        HasDerivAt (fun s => blTubeOmega Γ₀ v 0 s) 0 t_pk ↔ lam_s t_pk * v t_pk = 4 * ν) ∧
      (∀ t ∈ Set.Icc (0 : ℝ) T, (∀ s ∈ Set.Icc (0 : ℝ) t, 0 ≤ lam_s s) →
        v t ≤ δ₀sq + 4 * ν * t ∧
        Γ₀ / (Real.pi * (δ₀sq + 4 * ν * t)) ≤ blTubeOmega Γ₀ v 0 t)) ∧
    -- 3. Universal stretch-then-compress viscous memory quenching theorem
    (∀ (Γ₀ ν δ₀sq t_star : ℝ) (Λ : ℝ → ℝ),
      0 < Γ₀ → 0 < ν → 0 < δ₀sq → 0 < t_star →
      ContinuousOn Λ (Set.Icc 0 t_star) →
      Λ t_star ≤ 0 →
      0 ≤ (∫ s in (0 : ℝ)..t_star, Λ s) →
      (∃ τ₀ ∈ Set.Icc (0 : ℝ) t_star, Λ τ₀ ≠ 0) →
      let v_star : ℝ :=
        Real.exp (-Λ t_star) * (δ₀sq + 4 * ν * ∫ s in (0 : ℝ)..t_star, Real.exp (Λ s))
      let v_ctrl : ℝ := δ₀sq + 4 * ν * t_star
      v_ctrl < δ₀sq + 4 * ν * (∫ s in (0 : ℝ)..t_star, Real.exp (Λ s)) ∧
      δ₀sq + 4 * ν * (∫ s in (0 : ℝ)..t_star, Real.exp (Λ s)) ≤ v_star ∧
      Γ₀ / (Real.pi * v_star) < Γ₀ / (Real.pi * v_ctrl)) := by
  refine ⟨?_, ?_, ?_⟩
  · -- Exact 3D Burgers–Lundgren PDEs via HasDerivAt
    intro Γ₀ ν ρ t v lam_s hvt hρ hv vt v' E ω_t ω_ρ_fn ω_ρρ Γ_t Γ_ρ_fn Γ_ρρ
    have hvt_ne : vt ≠ 0 := ne_of_gt hvt
    have hρ_ne : ρ ≠ 0 := ne_of_gt hρ
    have hpi_ne : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
    have hpiv_ne : Real.pi * vt ≠ 0 := mul_ne_zero hpi_ne hvt_ne
    have harg_t : HasDerivAt (fun s => -(ρ ^ 2) / v s) (ρ ^ 2 * v' / vt ^ 2) t := by
      have h := (hasDerivAt_const t (-(ρ ^ 2))).div hv hvt_ne
      refine h.congr_deriv ?_; dsimp only [vt, v']; field_simp [hvt_ne]; ring
    have hexp_t : HasDerivAt (fun s => Real.exp (-(ρ ^ 2) / v s)) (E * (ρ ^ 2 * v' / vt ^ 2)) t :=
      hasDerivAt_comp_exp_m33 harg_t
    have hpre_t : HasDerivAt (fun s => Γ₀ / (Real.pi * v s)) (-(Γ₀ * v') / (Real.pi * vt ^ 2)) t := by
      have h := (hasDerivAt_const t Γ₀).div (hv.const_mul Real.pi) hpiv_ne
      refine h.congr_deriv ?_; dsimp only [vt, v']; field_simp [hpi_ne, hvt_ne]; ring
    have hω_t : HasDerivAt (fun s => blTubeOmega Γ₀ v ρ s) ω_t t := by
      unfold blTubeOmega
      refine (hpre_t.mul hexp_t).congr_deriv ?_
      dsimp only [ω_t, vt, v', E]; field_simp [hpi_ne, hvt_ne]; ring
    have harg_ρ : HasDerivAt (fun r => -(r ^ 2) / vt) (-2 * ρ / vt) ρ := by
      have h := (((hasDerivAt_id' ρ).pow 2).neg).div_const vt
      refine h.congr_deriv ?_; ring
    have hexp_ρ : HasDerivAt (fun r => Real.exp (-(r ^ 2) / vt)) (E * (-2 * ρ / vt)) ρ :=
      hasDerivAt_comp_exp_m33 harg_ρ
    have hω_ρ : HasDerivAt (fun r => blTubeOmega Γ₀ v r t) (ω_ρ_fn ρ) ρ := by
      unfold blTubeOmega
      refine (hexp_ρ.const_mul (Γ₀ / (Real.pi * vt))).congr_deriv ?_
      dsimp only [ω_ρ_fn, vt, E]; ring
    have hω_ρρ : HasDerivAt ω_ρ_fn ω_ρρ ρ := by
      dsimp only [ω_ρ_fn]
      have hlin : HasDerivAt (fun r => -2 * r / vt) (-2 / vt) ρ := by
        have h := ((hasDerivAt_id' ρ).const_mul (-2 : ℝ)).div_const vt
        refine h.congr_deriv ?_; ring
      have hmul := (hexp_ρ.const_mul (Γ₀ / (Real.pi * vt))).mul hlin
      refine hmul.congr_deriv ?_
      dsimp only [ω_ρρ, vt, E]; field_simp [hpi_ne, hvt_ne]; ring
    have hpde_ω : ω_t + (-(1 / 2 : ℝ) * lam_s t * ρ) * ω_ρ_fn ρ =
        lam_s t * blTubeOmega Γ₀ v ρ t + ν * (ω_ρρ + (1 / ρ) * ω_ρ_fn ρ) := by
      unfold blTubeOmega
      dsimp only [ω_t, ω_ρ_fn, ω_ρρ, vt, v', E]
      field_simp [hpi_ne, hvt_ne, hρ_ne]; ring
    have hΓ_t : HasDerivAt (fun s => blTubeGamma Γ₀ v ρ s) Γ_t t := by
      unfold blTubeGamma
      have h := ((hasDerivAt_const t (1 : ℝ)).sub hexp_t).const_mul (Γ₀ / (2 * Real.pi))
      refine h.congr_deriv ?_
      dsimp only [Γ_t, vt, v', E]; field_simp [hpi_ne, hvt_ne]; ring
    have hΓ_ρ : HasDerivAt (fun r => blTubeGamma Γ₀ v r t) (Γ_ρ_fn ρ) ρ := by
      unfold blTubeGamma
      have h := ((hasDerivAt_const ρ (1 : ℝ)).sub hexp_ρ).const_mul (Γ₀ / (2 * Real.pi))
      refine h.congr_deriv ?_
      dsimp only [Γ_ρ_fn, vt, E]; ring
    have hΓ_ρρ : HasDerivAt Γ_ρ_fn Γ_ρρ ρ := by
      dsimp only [Γ_ρ_fn]
      have hlin : HasDerivAt (fun r => 2 * r / vt) (2 / vt) ρ := by
        have h := ((hasDerivAt_id' ρ).const_mul (2 : ℝ)).div_const vt
        refine h.congr_deriv ?_; ring
      have hmul := (hexp_ρ.const_mul (Γ₀ / (2 * Real.pi))).mul hlin
      refine hmul.congr_deriv ?_
      dsimp only [Γ_ρρ, vt, E]; field_simp [hpi_ne, hvt_ne]; ring
    have hpde_Γ : Γ_t + (-(1 / 2 : ℝ) * lam_s t * ρ) * Γ_ρ_fn ρ =
        ν * (Γ_ρρ - (1 / ρ) * Γ_ρ_fn ρ) := by
      dsimp only [Γ_t, Γ_ρ_fn, Γ_ρρ, vt, v', E]
      field_simp [hpi_ne, hvt_ne, hρ_ne]; ring
    exact ⟨hω_t, hω_ρ, hω_ρρ, hpde_ω, hΓ_t, hΓ_ρ, hΓ_ρρ, hpde_Γ⟩
  · -- Exact closed-form integral, Act I amplification, peak condition & strain-reversal necessity
    intro Γ₀ ν δ₀sq T v lam_s Λ hΓ₀ hν hδ₀ hT hv0 hΛ0 hode hclam
    have hcΛ : ContinuousOn Λ (Set.Icc 0 T) := fun s hs =>
      (hode s hs).2.continuousAt.continuousWithinAt
    have hclosed : ∀ t ∈ Set.Icc (0 : ℝ) T,
        v t = Real.exp (-Λ t) * (δ₀sq + 4 * ν * ∫ s in (0 : ℝ)..t, Real.exp (Λ s)) ∧
        0 < v t ∧
        blTubeOmega Γ₀ v 0 t = Γ₀ / (Real.pi * v t) := by
      intro t ht
      have hcExp : ContinuousOn (fun s => 4 * ν * Real.exp (Λ s)) (Set.Icc 0 t) :=
        continuousOn_const.mul (Real.continuous_exp.comp_continuousOn
          (hcΛ.mono fun s hs => ⟨hs.1, le_trans hs.2 ht.2⟩))
      have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := (0 : ℝ)) (b := t)
        (f := fun s => Real.exp (Λ s) * v s) (f' := fun s => 4 * ν * Real.exp (Λ s))
        (fun s hs => by
          rw [Set.uIcc_of_le ht.1] at hs
          have hsT : s ∈ Set.Icc (0 : ℝ) T := ⟨hs.1, le_trans hs.2 ht.2⟩
          have hd := (hasDerivAt_comp_exp_m33 (hode s hsT).2).mul (hode s hsT).1
          refine hd.congr_deriv ?_; ring)
        (hcExp.intervalIntegrable_of_Icc ht.1)
      rw [intervalIntegral.integral_const_mul, hΛ0, Real.exp_zero, one_mul, hv0] at hftc
      have hv_eq : v t = Real.exp (-Λ t) * (δ₀sq + 4 * ν * ∫ s in (0 : ℝ)..t, Real.exp (Λ s)) := by
        have hmul := congrArg (fun x => Real.exp (-Λ t) * x)
          (by linarith only [hftc] : Real.exp (Λ t) * v t = δ₀sq + 4 * ν * ∫ s in (0 : ℝ)..t, Real.exp (Λ s))
        have hcan : Real.exp (-Λ t) * (Real.exp (Λ t) * v t) = v t := by
          rw [← mul_assoc, ← Real.exp_add, neg_add_cancel, Real.exp_zero, one_mul]
        linarith only [hmul, hcan]
      have hint_nn : 0 ≤ ∫ s in (0 : ℝ)..t, Real.exp (Λ s) :=
        intervalIntegral.integral_nonneg ht.1 fun s _ => le_of_lt (Real.exp_pos _)
      have hv_pos : 0 < v t := by
        rw [hv_eq]
        exact mul_pos (Real.exp_pos _) (by nlinarith only [hδ₀, hν, hint_nn])
      have hω0 : blTubeOmega Γ₀ v 0 t = Γ₀ / (Real.pi * v t) := by
        unfold blTubeOmega; simp
      exact ⟨hv_eq, hv_pos, hω0⟩
    have hω0_deriv : ∀ t ∈ Set.Icc (0 : ℝ) T,
        HasDerivAt (fun s => blTubeOmega Γ₀ v 0 s)
          (-(Γ₀ * (4 * ν - lam_s t * v t)) / (Real.pi * (v t) ^ 2)) t := by
      intro t ht
      have hvt : 0 < v t := (hclosed t ht).2.1
      have hvt_ne : v t ≠ 0 := ne_of_gt hvt
      have hpi_ne : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
      have hfun : (fun s => blTubeOmega Γ₀ v 0 s) = fun s => Γ₀ / (Real.pi * v s) := by
        funext s; unfold blTubeOmega; simp
      rw [hfun]
      have h := (hasDerivAt_const t Γ₀).div ((hode t ht).1.const_mul Real.pi)
        (mul_ne_zero hpi_ne hvt_ne)
      refine h.congr_deriv ?_; field_simp [hpi_ne, hvt_ne]; ring
    refine ⟨hclosed, ?_, ?_, ?_⟩
    · intro hact1
      have h0mem : (0 : ℝ) ∈ Set.Icc (0 : ℝ) T := ⟨le_refl 0, hT⟩
      have hv0_neg : 4 * ν - lam_s 0 * v 0 < 0 := by rw [hv0]; linarith only [hact1]
      refine ⟨hv0_neg, -(Γ₀ * (4 * ν - lam_s 0 * v 0)) / (Real.pi * (v 0) ^ 2), ?_, hω0_deriv 0 h0mem⟩
      have hnum : 0 < -(Γ₀ * (4 * ν - lam_s 0 * v 0)) := by nlinarith only [hΓ₀, hv0_neg]
      have hden : 0 < Real.pi * (v 0) ^ 2 := mul_pos Real.pi_pos (pow_pos (by rw [hv0]; exact hδ₀) 2)
      exact div_pos hnum hden
    · intro t_pk ht_pk
      have hd := hω0_deriv t_pk ht_pk
      have hvt : 0 < v t_pk := (hclosed t_pk ht_pk).2.1
      have hden_ne : Real.pi * (v t_pk) ^ 2 ≠ 0 :=
        ne_of_gt (mul_pos Real.pi_pos (pow_pos hvt 2))
      constructor
      · intro h0
        have heq := hd.unique h0
        have hnum0 : -(Γ₀ * (4 * ν - lam_s t_pk * v t_pk)) = 0 := (div_eq_zero_iff.mp heq).resolve_right hden_ne
        have hfac : 4 * ν - lam_s t_pk * v t_pk = 0 := by
          have : Γ₀ * (4 * ν - lam_s t_pk * v t_pk) = 0 := by linarith only [hnum0]
          exact (mul_eq_zero.mp this).resolve_left (ne_of_gt hΓ₀)
        linarith only [hfac]
      · intro hpk
        have h0val : -(Γ₀ * (4 * ν - lam_s t_pk * v t_pk)) / (Real.pi * (v t_pk) ^ 2) = 0 := by
          rw [show 4 * ν - lam_s t_pk * v t_pk = 0 by linarith only [hpk]]; ring
        rwa [h0val] at hd
    · -- Necessity of strain reversal: lam_s ≥ 0 on [0, t] implies v t ≤ δ₀sq + 4 ν t
      intro t ht hlamnn
      rcases hclosed t ht with ⟨hv_eq, hv_pos, hω_eq⟩
      have hΛ_mono : ∀ s ∈ Set.Icc (0 : ℝ) t, Λ s ≤ Λ t := by
        intro s hs
        have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := s) (b := t)
          (f := Λ) (f' := lam_s)
          (fun u hu => by
            rw [Set.uIcc_of_le hs.2] at hu
            exact (hode u ⟨le_trans hs.1 hu.1, le_trans hu.2 ht.2⟩).2)
          ((hclam.mono fun u hu => ⟨le_trans hs.1 hu.1, le_trans hu.2 ht.2⟩).intervalIntegrable_of_Icc hs.2)
        have hnn : 0 ≤ ∫ u in s..t, lam_s u :=
          intervalIntegral.integral_nonneg hs.2 fun u hu => hlamnn u ⟨le_trans hs.1 hu.1, hu.2⟩
        linarith only [hftc, hnn]
      have hΛt_nn : 0 ≤ Λ t := by
        have := hΛ_mono 0 ⟨le_refl 0, ht.1⟩; linarith only [this, hΛ0]
      have hexp_le1 : Real.exp (-Λ t) ≤ 1 := Real.exp_le_one_iff.mpr (by linarith only [hΛt_nn])
      have hint_le : (∫ s in (0 : ℝ)..t, Real.exp (Λ s)) ≤ t * Real.exp (Λ t) := by
        have hcE : ContinuousOn (fun s => Real.exp (Λ s)) (Set.Icc 0 t) :=
          Real.continuous_exp.comp_continuousOn (hcΛ.mono fun s hs => ⟨hs.1, le_trans hs.2 ht.2⟩)
        have hmono := intervalIntegral.integral_mono_on (μ := volume)
          (g := fun _ => Real.exp (Λ t)) ht.1
          (hcE.intervalIntegrable_of_Icc ht.1) intervalIntegrable_const
          fun s hs => Real.exp_le_exp.mpr (hΛ_mono s hs)
        rw [intervalIntegral.integral_const, sub_zero, smul_eq_mul] at hmono
        exact hmono
      have hv_le : v t ≤ δ₀sq + 4 * ν * t := by
        rw [hv_eq, mul_add]
        have h1 : Real.exp (-Λ t) * δ₀sq ≤ δ₀sq := by nlinarith only [hexp_le1, hδ₀]
        have h2 : Real.exp (-Λ t) * (4 * ν * ∫ s in (0 : ℝ)..t, Real.exp (Λ s)) ≤ 4 * ν * t := by
          have hmul := mul_le_mul_of_nonneg_left hint_le (by positivity : (0 : ℝ) ≤ Real.exp (-Λ t) * (4 * ν))
          have hrhs : Real.exp (-Λ t) * (4 * ν) * (t * Real.exp (Λ t)) = 4 * ν * t := by
            have hcan : Real.exp (-Λ t) * Real.exp (Λ t) = 1 := by
              rw [← Real.exp_add, neg_add_cancel, Real.exp_zero]
            linear_combination (4 * ν * t) * hcan
          linarith only [hmul, hrhs]
        linarith only [h1, h2]
      refine ⟨hv_le, ?_⟩
      rw [hω_eq]
      exact div_le_div_of_nonneg_left (le_of_lt hΓ₀) (mul_pos Real.pi_pos hv_pos)
        (mul_le_mul_of_nonneg_left hv_le (le_of_lt Real.pi_pos))
  · -- Universal stretch-then-compress viscous memory quenching
    intro Γ₀ ν δ₀sq t_star Λ hΓ₀ hν hδ₀ ht_star hcΛ hΛ_end hΛ_int ⟨τ₀, hτ₀, hτ₀_ne⟩ v_star v_ctrl
    have hcExp : ContinuousOn (fun s => Real.exp (Λ s)) (Set.Icc 0 t_star) :=
      Real.continuous_exp.comp_continuousOn hcΛ
    have hcDiff : ContinuousOn (fun s => Real.exp (Λ s) - (1 + Λ s)) (Set.Icc 0 t_star) :=
      hcExp.sub (continuousOn_const.add hcΛ)
    have hpos_int : 0 < ∫ s in (0 : ℝ)..t_star, (Real.exp (Λ s) - (1 + Λ s)) :=
      intervalIntegral_pos_of_nonneg_of_pos ht_star hτ₀ hcDiff
        (fun s _ => by have := Real.add_one_le_exp (Λ s); linarith only [this])
        (by have := Real.add_one_lt_exp hτ₀_ne; linarith only [this])
    have hsplit : (∫ s in (0 : ℝ)..t_star, (Real.exp (Λ s) - (1 + Λ s))) =
        (∫ s in (0 : ℝ)..t_star, Real.exp (Λ s)) - (t_star + ∫ s in (0 : ℝ)..t_star, Λ s) := by
      rw [intervalIntegral_sub_contOn (le_of_lt ht_star) hcExp (by fun_prop),
        intervalIntegral_add_contOn (le_of_lt ht_star) continuousOn_const hcΛ,
        intervalIntegral.integral_const, sub_zero, smul_eq_mul, mul_one]
    have ht_lt : t_star < ∫ s in (0 : ℝ)..t_star, Real.exp (Λ s) := by
      linarith only [hpos_int, hsplit, hΛ_int]
    have hv_ctrl_pos : 0 < v_ctrl := by dsimp only [v_ctrl]; positivity
    have hstep1 : v_ctrl < δ₀sq + 4 * ν * ∫ s in (0 : ℝ)..t_star, Real.exp (Λ s) := by
      dsimp only [v_ctrl]; nlinarith only [hν, ht_lt]
    have hexp_ge1 : 1 ≤ Real.exp (-Λ t_star) := Real.one_le_exp (by linarith only [hΛ_end])
    have hstep2 : δ₀sq + 4 * ν * ∫ s in (0 : ℝ)..t_star, Real.exp (Λ s) ≤ v_star := by
      dsimp only [v_star]
      have hpos_inner : 0 < δ₀sq + 4 * ν * ∫ s in (0 : ℝ)..t_star, Real.exp (Λ s) :=
        lt_trans hv_ctrl_pos hstep1
      nlinarith only [hexp_ge1, hpos_inner]
    have hv_lt : v_ctrl < v_star := lt_of_lt_of_le hstep1 hstep2
    refine ⟨hstep1, hstep2, ?_⟩
    exact div_lt_div_of_pos_left hΓ₀ (mul_pos Real.pi_pos hv_ctrl_pos)
      (mul_lt_mul_of_pos_left hv_lt Real.pi_pos)

private lemma thm85_part_a2 :
    -- Explicit elementary Act I → Act II witness E(t) = (1 + β t) exp(-κ t)
    -- and time-reversed compress-then-stretch counterexample E_rev(t) = exp(κ t) / (1 + β t)
    ∀ (β κ Γ₀ ν δ₀sq : ℝ), 0 < κ → κ < β → 0 < Γ₀ → 0 < ν → 0 < δ₀sq →
      4 * ν < (β - κ) * δ₀sq →
      let t_flip : ℝ := (β - κ) / (β * κ)
      let lam_s : ℝ → ℝ := fun t => β / (1 + β * t) - κ
      let v : ℝ → ℝ := fun t =>
        (1 / turnoverStretchE β κ t) * (δ₀sq + 4 * ν * turnoverStretchInt β κ t)
      0 < t_flip ∧
      (∀ t : ℝ, HasDerivAt (turnoverStretchInt β κ) (turnoverStretchE β κ t) t) ∧
      turnoverStretchInt β κ 0 = 0 ∧
      (∀ t : ℝ, 0 ≤ t → t < t_flip → 0 < lam_s t) ∧
      lam_s t_flip = 0 ∧
      (∀ t : ℝ, t_flip < t → lam_s t < 0) ∧
      v 0 = δ₀sq ∧
      (∀ t : ℝ, 0 ≤ t → HasDerivAt v (4 * ν - lam_s t * v t) t) ∧
      4 * ν - lam_s 0 * v 0 < 0 ∧
      (∃ t_star : ℝ, t_flip < t_star ∧
        turnoverStretchE β κ t_star = 1 ∧
        (∀ t : ℝ, 0 < t → turnoverStretchE β κ t = 1 → t = t_star) ∧
        (∀ t ∈ Set.Ioo (0 : ℝ) t_star, 1 < turnoverStretchE β κ t) ∧
        δ₀sq + 4 * ν * t_star < v t_star ∧
        blTubeOmega Γ₀ v 0 t_star < Γ₀ / (Real.pi * (δ₀sq + 4 * ν * t_star)) ∧
        -- Time-reversed compress-then-stretch counterexample on [0, t_star]
        let E_rev : ℝ → ℝ := fun t => Real.exp (κ * t) / (1 + β * t)
        let v_rev_star : ℝ :=
          (1 / E_rev t_star) * (δ₀sq + 4 * ν * ∫ s in (0 : ℝ)..t_star, E_rev s)
        E_rev 0 = 1 ∧
        E_rev t_star = 1 ∧
        (∀ t ∈ Set.Ioo (0 : ℝ) t_star, E_rev t < 1) ∧
        0 < v_rev_star ∧
        v_rev_star < δ₀sq + 4 * ν * t_star ∧
        Γ₀ / (Real.pi * (δ₀sq + 4 * ν * t_star)) < Γ₀ / (Real.pi * v_rev_star)) := by
  intro β κ Γ₀ ν δ₀sq hκ hκβ hΓ₀ hν hδ₀ hact1 t_flip lam_s v
  have hβ : 0 < β := lt_trans hκ hκβ
  have hκne : κ ≠ 0 := ne_of_gt hκ
  have hβne : β ≠ 0 := ne_of_gt hβ
  have htflip_pos : 0 < t_flip := div_pos (by linarith only [hκβ]) (mul_pos hβ hκ)
  have hInt_deriv : ∀ t : ℝ, HasDerivAt (turnoverStretchInt β κ) (turnoverStretchE β κ t) t := by
    intro t
    unfold turnoverStretchInt turnoverStretchE
    have hexp : HasDerivAt (fun s => Real.exp (-κ * s)) (Real.exp (-κ * t) * (-κ)) t := by
      have h := hasDerivAt_comp_exp_m33 ((hasDerivAt_id' t).const_mul (-κ))
      refine h.congr_deriv ?_; ring
    have hlin : HasDerivAt (fun s => 1 + κ * s) κ t := by
      have h := ((hasDerivAt_id' t).const_mul κ).const_add 1
      refine h.congr_deriv ?_; ring
    have h1 := ((hasDerivAt_const t (1 : ℝ)).sub hexp).const_mul (1 / κ)
    have h2 := ((hasDerivAt_const t (1 : ℝ)).sub (hlin.mul hexp)).const_mul (β / κ ^ 2)
    refine (h1.add h2).congr_deriv ?_
    field_simp [hκne]; ring
  have hInt0 : turnoverStretchInt β κ 0 = 0 := by
    unfold turnoverStretchInt; simp
  have hlam_pos : ∀ t : ℝ, 0 ≤ t → t < t_flip → 0 < lam_s t := by
    intro t ht hlt
    dsimp only [lam_s]
    have hden : 0 < 1 + β * t := by nlinarith only [hβ, ht]
    rw [sub_pos, lt_div_iff₀ hden]
    have hmul : β * κ * t < β - κ := by
      dsimp only [t_flip] at hlt
      rw [lt_div_iff₀ (mul_pos hβ hκ)] at hlt
      linarith only [hlt]
    linarith only [hmul]
  have hlam_flip : lam_s t_flip = 0 := by
    dsimp only [lam_s, t_flip]
    have hden : 1 + β * ((β - κ) / (β * κ)) = β / κ := by field_simp [hβne, hκne]; ring
    rw [hden]; field_simp [hβne, hκne]; ring
  have hlam_neg : ∀ t : ℝ, t_flip < t → lam_s t < 0 := by
    intro t hgt
    dsimp only [lam_s]
    have hden : 0 < 1 + β * t := by nlinarith only [hβ, htflip_pos, hgt]
    rw [sub_neg, div_lt_iff₀ hden]
    have hmul : β - κ < β * κ * t := by
      dsimp only [t_flip] at hgt
      rw [div_lt_iff₀ (mul_pos hβ hκ)] at hgt
      linarith only [hgt]
    linarith only [hmul]
  have hv0 : v 0 = δ₀sq := by
    dsimp only [v]; unfold turnoverStretchE; rw [hInt0]; simp
  have hv_deriv : ∀ t : ℝ, 0 ≤ t → HasDerivAt v (4 * ν - lam_s t * v t) t := by
    intro t ht
    have h1bt : 0 < 1 + β * t := by nlinarith only [hβ, ht]
    have hEpos : 0 < turnoverStretchE β κ t := mul_pos h1bt (Real.exp_pos _)
    have hEne : turnoverStretchE β κ t ≠ 0 := ne_of_gt hEpos
    have hE_deriv : HasDerivAt (turnoverStretchE β κ) (lam_s t * turnoverStretchE β κ t) t := by
      unfold turnoverStretchE
      have hlin : HasDerivAt (fun s => 1 + β * s) β t := by
        have h := ((hasDerivAt_id' t).const_mul β).const_add 1
        refine h.congr_deriv ?_; ring
      have hexp : HasDerivAt (fun s => Real.exp (-κ * s)) (Real.exp (-κ * t) * (-κ)) t := by
        have h := hasDerivAt_comp_exp_m33 ((hasDerivAt_id' t).const_mul (-κ))
        refine h.congr_deriv ?_; ring
      refine (hlin.mul hexp).congr_deriv ?_
      dsimp only [lam_s]; field_simp [ne_of_gt h1bt]; ring
    have hinvE : HasDerivAt (fun s => 1 / turnoverStretchE β κ s)
        (-(lam_s t) / turnoverStretchE β κ t) t := by
      have h := (hasDerivAt_const t (1 : ℝ)).div hE_deriv hEne
      refine h.congr_deriv ?_; field_simp [hEne]; ring
    have hnum : HasDerivAt (fun s => δ₀sq + 4 * ν * turnoverStretchInt β κ s)
        (4 * ν * turnoverStretchE β κ t) t := by
      have h := ((hInt_deriv t).const_mul (4 * ν)).const_add δ₀sq
      refine h.congr_deriv ?_; ring
    dsimp only [v]
    refine (hinvE.mul hnum).congr_deriv ?_
    field_simp [hEne]; ring
  have hact1_v : 4 * ν - lam_s 0 * v 0 < 0 := by
    rw [hv0]; dsimp only [lam_s]; simp; linarith only [hact1]
  refine ⟨htflip_pos, hInt_deriv, hInt0, hlam_pos, hlam_flip, hlam_neg, hv0, hv_deriv, hact1_v, ?_⟩
  -- Analyze Λ(t) = log(1 + β t) - κ t on [0, ∞) to locate unique zero-net-stretch return time t_star
  set Λ : ℝ → ℝ := fun t => Real.log (1 + β * t) - κ * t
  have hΛ0 : Λ 0 = 0 := by dsimp only [Λ]; simp
  have hΛ_exp : ∀ t : ℝ, 0 ≤ t → Real.exp (Λ t) = turnoverStretchE β κ t := by
    intro t ht
    have h1bt : 0 < 1 + β * t := by nlinarith only [hβ, ht]
    dsimp only [Λ]; unfold turnoverStretchE
    rw [sub_eq_add_neg, Real.exp_add, Real.exp_log h1bt, neg_mul]
  have hΛ_deriv : ∀ t : ℝ, 0 ≤ t → HasDerivAt Λ (lam_s t) t := by
    intro t ht
    have h1bt : 0 < 1 + β * t := by nlinarith only [hβ, ht]
    have hlin : HasDerivAt (fun s => 1 + β * s) β t := by
      have h := ((hasDerivAt_id' t).const_mul β).const_add 1
      refine h.congr_deriv ?_; ring
    have hlog := hasDerivAt_comp_log_m33 hlin h1bt
    have hkt : HasDerivAt (fun s => κ * s) κ t := by
      have h := (hasDerivAt_id' t).const_mul κ
      refine h.congr_deriv ?_; ring
    exact hlog.sub hkt
  have hclam_on : ∀ a b : ℝ, 0 ≤ a → a ≤ b → ContinuousOn lam_s (Set.Icc a b) := by
    intro a b ha _
    dsimp only [lam_s]
    refine (continuousOn_const.div ?_ fun t ht => ?_).sub continuousOn_const
    · fun_prop
    · exact ne_of_gt (by nlinarith only [hβ, ha, ht.1])
  have hΛ_inc_flip : ∀ t : ℝ, 0 < t → t ≤ t_flip → 0 < Λ t := by
    intro t ht hle
    have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := (0 : ℝ)) (b := t)
      (f := Λ) (f' := lam_s)
      (fun s hs => by rw [Set.uIcc_of_le (le_of_lt ht)] at hs; exact hΛ_deriv s hs.1)
      ((hclam_on 0 t (le_refl 0) (le_of_lt ht)).intervalIntegrable_of_Icc (le_of_lt ht))
    have hpos_int : 0 < ∫ s in (0 : ℝ)..t, lam_s s :=
      intervalIntegral_pos_of_nonneg_of_pos ht ⟨le_refl 0, le_of_lt ht⟩
        (hclam_on 0 t (le_refl 0) (le_of_lt ht))
        (fun s hs => by
          rcases eq_or_lt_of_le (le_trans hs.2 hle) with rfl | hlt
          · rw [hlam_flip]
          · exact le_of_lt (hlam_pos s hs.1 hlt))
        (hlam_pos 0 (le_refl 0) htflip_pos)
    linarith only [hftc, hΛ0, hpos_int]
  have hΛ_dec_after : ∀ t₁ t₂ : ℝ, t_flip ≤ t₁ → t₁ < t₂ → Λ t₂ < Λ t₁ := by
    intro t₁ t₂ ht₁ hlt
    have ht₁_nn : 0 ≤ t₁ := le_trans (le_of_lt htflip_pos) ht₁
    have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := t₁) (b := t₂)
      (f := Λ) (f' := lam_s)
      (fun s hs => by rw [Set.uIcc_of_le (le_of_lt hlt)] at hs; exact hΛ_deriv s (le_trans ht₁_nn hs.1))
      ((hclam_on t₁ t₂ ht₁_nn (le_of_lt hlt)).intervalIntegrable_of_Icc (le_of_lt hlt))
    have hneg_int : 0 < ∫ s in t₁..t₂, (-lam_s s) :=
      intervalIntegral_pos_of_nonneg_of_pos hlt ⟨le_of_lt hlt, le_refl t₂⟩
        ((hclam_on t₁ t₂ ht₁_nn (le_of_lt hlt)).neg)
        (fun s hs => by
          rcases eq_or_lt_of_le (le_trans ht₁ hs.1) with rfl | hgt
          · rw [hlam_flip, neg_zero]
          · have := hlam_neg s hgt; linarith only [this])
        (by have := hlam_neg t₂ (lt_of_le_of_lt ht₁ hlt); linarith only [this])
    rw [intervalIntegral.integral_neg] at hneg_int
    linarith only [hftc, hneg_int]
  -- Explicit large T_big where Λ(T_big) < 0 via exp(u) ≥ 1 + u + u²/2
  have hexp_quad : ∀ u : ℝ, 0 ≤ u → 1 + u + u ^ 2 / 2 ≤ Real.exp u := by
    intro u hu
    have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := (0 : ℝ)) (b := u)
      (f := fun s => Real.exp s - (1 + s + s ^ 2 / 2)) (f' := fun s => Real.exp s - (1 + s))
      (fun s _ => by
        have h1 := Real.hasDerivAt_exp s
        have h2 := ((hasDerivAt_id' s).const_add (1 : ℝ)).add (((hasDerivAt_id' s).pow 2).div_const 2)
        refine (h1.sub h2).congr_deriv ?_; ring)
      ((by fun_prop : Continuous (fun s => Real.exp s - (1 + s))).intervalIntegrable 0 u)
    have hnn : 0 ≤ ∫ s in (0 : ℝ)..u, (Real.exp s - (1 + s)) :=
      intervalIntegral.integral_nonneg hu fun s _ => by
        have := Real.add_one_le_exp s; linarith only [this]
    simp only [Real.exp_zero] at hftc
    linarith only [hftc, hnn]
  set T_big : ℝ := max (t_flip + 1) (2 * β / κ ^ 2 + 1)
  have hTbig_gt : t_flip < T_big := lt_of_lt_of_le (by linarith only) (le_max_left _ _)
  have hTbig_pos : 0 < T_big := lt_trans htflip_pos hTbig_gt
  have hΛ_big_neg : Λ T_big < 0 := by
    have hT_ge : 2 * β / κ ^ 2 < T_big := lt_of_lt_of_le (by linarith only) (le_max_right _ _)
    have h1 : 2 * β < κ ^ 2 * T_big := by
      rw [div_lt_iff₀ (pow_pos hκ 2)] at hT_ge
      linarith only [hT_ge]
    have h2 : β * T_big < (κ * T_big) ^ 2 / 2 := by
      have hmul := mul_lt_mul_of_pos_right h1 hTbig_pos
      nlinarith only [hmul]
    have h3 : 1 + β * T_big < Real.exp (κ * T_big) := by
      have hq := hexp_quad (κ * T_big) (le_of_lt (mul_pos hκ hTbig_pos))
      have hκT : 0 < κ * T_big := mul_pos hκ hTbig_pos
      linarith only [hq, h2, hκT]
    dsimp only [Λ]
    have hlog := Real.log_lt_log (by positivity : (0 : ℝ) < 1 + β * T_big) h3
    rw [Real.log_exp] at hlog
    linarith only [hlog]
  have hΛ_flip_pos : 0 < Λ t_flip := hΛ_inc_flip t_flip htflip_pos (le_refl t_flip)
  have hΛ_cont_sub : ContinuousOn Λ (Set.Icc t_flip T_big) := fun s hs =>
    (hΛ_deriv s (le_trans (le_of_lt htflip_pos) hs.1)).continuousAt.continuousWithinAt
  have hivt := intermediate_value_Icc' (le_of_lt hTbig_gt) hΛ_cont_sub
  have h0mem : (0 : ℝ) ∈ Set.Icc (Λ T_big) (Λ t_flip) := ⟨le_of_lt hΛ_big_neg, le_of_lt hΛ_flip_pos⟩
  rcases hivt h0mem with ⟨t_star, ⟨hts_lo, _⟩, hΛ_ts⟩
  have hts_gt_flip : t_flip < t_star := lt_of_le_of_ne hts_lo fun h => by
    rw [← h] at hΛ_ts; linarith only [hΛ_flip_pos, hΛ_ts]
  have hts_pos : 0 < t_star := lt_trans htflip_pos hts_gt_flip
  have hE_ts : turnoverStretchE β κ t_star = 1 := by
    rw [← hΛ_exp t_star (le_of_lt hts_pos), hΛ_ts, Real.exp_zero]
  have hΛ_pos_Ioo : ∀ t ∈ Set.Ioo (0 : ℝ) t_star, 0 < Λ t := by
    intro t ⟨ht0, htts⟩
    rcases le_or_gt t t_flip with hle | hgt
    · exact hΛ_inc_flip t ht0 hle
    · have := hΛ_dec_after t t_star (le_of_lt hgt) htts
      linarith only [this, hΛ_ts]
  have hE_gt1_Ioo : ∀ t ∈ Set.Ioo (0 : ℝ) t_star, 1 < turnoverStretchE β κ t := by
    intro t ht
    rw [← hΛ_exp t (le_of_lt ht.1)]
    exact Real.one_lt_exp_iff.mpr (hΛ_pos_Ioo t ht)
  have hts_uniq : ∀ t : ℝ, 0 < t → turnoverStretchE β κ t = 1 → t = t_star := by
    intro t ht hEt
    have hΛt : Λ t = 0 := by
      have hexp1 : Real.exp (Λ t) = 1 := by rw [hΛ_exp t (le_of_lt ht), hEt]
      have hlog := congrArg Real.log hexp1
      rwa [Real.log_exp, Real.log_one] at hlog
    rcases lt_trichotomy t t_star with hlt | heq | hgt
    · exfalso; have := hΛ_pos_Ioo t ⟨ht, hlt⟩; linarith only [this, hΛt]
    · exact heq
    · exfalso; have := hΛ_dec_after t_star t (le_of_lt hts_gt_flip) hgt
      linarith only [this, hΛ_ts, hΛt]
  have hInt_eq : turnoverStretchInt β κ t_star = ∫ s in (0 : ℝ)..t_star, turnoverStretchE β κ s := by
    have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := (0 : ℝ)) (b := t_star)
      (f := turnoverStretchInt β κ) (f' := turnoverStretchE β κ)
      (fun s _ => hInt_deriv s)
      ((by unfold turnoverStretchE; fun_prop : Continuous (turnoverStretchE β κ)).intervalIntegrable 0 t_star)
    rw [hInt0, sub_zero] at hftc
    exact hftc.symm
  have hE_ge1_Icc : ∀ s ∈ Set.Icc (0 : ℝ) t_star, 1 ≤ turnoverStretchE β κ s := by
    intro s ⟨hs0, hsts⟩
    rcases eq_or_lt_of_le hs0 with rfl | hs_pos
    · unfold turnoverStretchE; simp
    · rcases eq_or_lt_of_le hsts with rfl | hs_lt
      · rw [hE_ts]
      · exact le_of_lt (hE_gt1_Ioo s ⟨hs_pos, hs_lt⟩)
  have hInt_gt : t_star < turnoverStretchInt β κ t_star := by
    rw [hInt_eq]
    have hcE : ContinuousOn (turnoverStretchE β κ) (Set.Icc 0 t_star) := by
      unfold turnoverStretchE; fun_prop
    have hpos_int : 0 < ∫ s in (0 : ℝ)..t_star, (turnoverStretchE β κ s - 1) :=
      intervalIntegral_pos_of_nonneg_of_pos hts_pos ⟨le_of_lt htflip_pos, le_of_lt hts_gt_flip⟩
        (hcE.sub continuousOn_const)
        (fun s hs => by linarith only [hE_ge1_Icc s hs])
        (by linarith only [hE_gt1_Ioo t_flip ⟨htflip_pos, hts_gt_flip⟩])
    rw [intervalIntegral_sub_contOn (le_of_lt hts_pos) hcE continuousOn_const,
      intervalIntegral.integral_const, sub_zero, smul_eq_mul, mul_one] at hpos_int
    linarith only [hpos_int]
  have hv_ctrl_pos : 0 < δ₀sq + 4 * ν * t_star := by positivity
  have hv_ts_gt : δ₀sq + 4 * ν * t_star < v t_star := by
    dsimp only [v]; rw [hE_ts, div_one, one_mul]
    nlinarith only [hν, hInt_gt]
  have hω_quench : blTubeOmega Γ₀ v 0 t_star < Γ₀ / (Real.pi * (δ₀sq + 4 * ν * t_star)) := by
    unfold blTubeOmega; simp only [ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow,
      neg_zero, zero_div, Real.exp_zero, mul_one]
    exact div_lt_div_of_pos_left hΓ₀ (mul_pos Real.pi_pos hv_ctrl_pos)
      (mul_lt_mul_of_pos_left hv_ts_gt Real.pi_pos)
  -- Time-reversed compress-then-stretch counterexample E_rev(t) = exp(κ t) / (1 + β t) = 1 / E(t)
  refine ⟨t_star, hts_gt_flip, hE_ts, hts_uniq, hE_gt1_Ioo, hv_ts_gt, hω_quench, ?_⟩
  intro E_rev v_rev_star
  have hErev_inv : ∀ t : ℝ, 0 ≤ t → E_rev t = 1 / turnoverStretchE β κ t := by
    intro t ht
    have h1bt : 0 < 1 + β * t := by nlinarith only [hβ, ht]
    dsimp only [E_rev]; unfold turnoverStretchE
    rw [neg_mul, Real.exp_neg]
    field_simp [ne_of_gt h1bt, ne_of_gt (Real.exp_pos (κ * t))]
  have hErev0 : E_rev 0 = 1 := by dsimp only [E_rev]; simp
  have hErev_ts : E_rev t_star = 1 := by
    rw [hErev_inv t_star (le_of_lt hts_pos), hE_ts, div_one]
  have hErev_lt1 : ∀ t ∈ Set.Ioo (0 : ℝ) t_star, E_rev t < 1 := by
    intro t ht
    rw [hErev_inv t (le_of_lt ht.1)]
    exact (div_lt_one (lt_trans zero_lt_one (hE_gt1_Ioo t ht))).mpr (hE_gt1_Ioo t ht)
  have hcErev : ContinuousOn E_rev (Set.Icc 0 t_star) := by
    dsimp only [E_rev]
    refine (by fun_prop : ContinuousOn (fun t => Real.exp (κ * t)) (Set.Icc 0 t_star)).div
      (by fun_prop) fun t ht => ne_of_gt (by nlinarith only [hβ, ht.1])
  have hErev_nn : ∀ s ∈ Set.Icc (0 : ℝ) t_star, 0 ≤ E_rev s := by
    intro s hs; dsimp only [E_rev]
    exact div_nonneg (le_of_lt (Real.exp_pos _)) (by nlinarith only [hβ, hs.1])
  have hErev_le1 : ∀ s ∈ Set.Icc (0 : ℝ) t_star, E_rev s ≤ 1 := by
    intro s hs
    rw [hErev_inv s hs.1]
    exact (div_le_one (lt_of_lt_of_le zero_lt_one (hE_ge1_Icc s hs))).mpr (hE_ge1_Icc s hs)
  have hInt_rev_lt : (∫ s in (0 : ℝ)..t_star, E_rev s) < t_star := by
    have hpos_int : 0 < ∫ s in (0 : ℝ)..t_star, (1 - E_rev s) :=
      intervalIntegral_pos_of_nonneg_of_pos hts_pos ⟨le_of_lt htflip_pos, le_of_lt hts_gt_flip⟩
        (continuousOn_const.sub hcErev)
        (fun s hs => by linarith only [hErev_le1 s hs])
        (by linarith only [hErev_lt1 t_flip ⟨htflip_pos, hts_gt_flip⟩])
    rw [intervalIntegral_sub_contOn (le_of_lt hts_pos) continuousOn_const hcErev,
      intervalIntegral.integral_const, sub_zero, smul_eq_mul, mul_one] at hpos_int
    linarith only [hpos_int]
  have hInt_rev_nn : 0 ≤ ∫ s in (0 : ℝ)..t_star, E_rev s :=
    intervalIntegral.integral_nonneg (le_of_lt hts_pos) hErev_nn
  have hv_rev_pos : 0 < v_rev_star := by
    dsimp only [v_rev_star]; rw [hErev_ts, div_one, one_mul]
    nlinarith only [hδ₀, hν, hInt_rev_nn]
  have hv_rev_lt : v_rev_star < δ₀sq + 4 * ν * t_star := by
    dsimp only [v_rev_star]; rw [hErev_ts, div_one, one_mul]
    nlinarith only [hν, hInt_rev_lt]
  have hω_rev_gt : Γ₀ / (Real.pi * (δ₀sq + 4 * ν * t_star)) < Γ₀ / (Real.pi * v_rev_star) :=
    div_lt_div_of_pos_left hΓ₀ (mul_pos Real.pi_pos hv_rev_pos)
      (mul_lt_mul_of_pos_left hv_rev_lt Real.pi_pos)
  exact ⟨hErev0, hErev_ts, hErev_lt1, hv_rev_pos, hv_rev_lt, hω_rev_gt⟩

private lemma thm85_part_b :
    -- Exact coupled 2D-sheet + 3D-tube dissipation-surge quenching criterion
    (∀ (lam2 lam3 E₀ T : ℝ) (Es E3d T_tr : ℝ → ℝ),
      0 < lam2 → lam2 < lam3 → 0 < E₀ → 0 ≤ T →
      Es 0 + E3d 0 = E₀ →
      (∀ s ∈ Set.Icc (0 : ℝ) T,
        HasDerivAt Es (-T_tr s - lam2 * Es s) s ∧ HasDerivAt E3d (T_tr s - lam3 * E3d s) s) →
      let E2d : ℝ → ℝ := fun t => E₀ * Real.exp (-lam2 * t)
      (∀ t ∈ Set.Icc (0 : ℝ) T,
        (Es t + E3d t) / E2d t =
          1 - ((lam3 - lam2) / E₀) * ∫ s in (0 : ℝ)..t, Real.exp (lam2 * s) * E3d s) ∧
      (∀ η : ℝ, 0 < η → η ≤ 1 → E3d 0 = η * E₀ →
        ContinuousOn T_tr (Set.Icc 0 T) →
        (∀ s ∈ Set.Icc (0 : ℝ) T, 0 ≤ T_tr s) →
        (∀ s ∈ Set.Icc (0 : ℝ) T, η * E₀ * Real.exp (-lam3 * s) ≤ E3d s) ∧
        (∀ t ∈ Set.Icc (0 : ℝ) T,
          (Es t + E3d t) / E2d t ≤ (1 - η) + η * Real.exp (-(lam3 - lam2) * t)) ∧
        (∀ t ∈ Set.Ioc (0 : ℝ) T, (1 - η) + η * Real.exp (-(lam3 - lam2) * t) < 1))) ∧
    -- Combined core vorticity quench factor (1 - η_rec) / κ_broad < 1
    (∀ (Γ₀ v2d η_rec κ_broad : ℝ), 0 < Γ₀ → 0 < v2d → 0 < η_rec → η_rec < 1 → 1 ≤ κ_broad →
      (((1 - η_rec) * Γ₀) / (Real.pi * (κ_broad * v2d))) / (Γ₀ / (Real.pi * v2d)) =
        (1 - η_rec) / κ_broad ∧
      (1 - η_rec) / κ_broad < 1) := by
  refine ⟨?_, ?_⟩
  · intro lam2 lam3 E₀ T Es E3d T_tr hlam2 hlam23 hE₀ hT hinit hode E2d
    have hE₀ne : E₀ ≠ 0 := ne_of_gt hE₀
    have hcE3d : ContinuousOn E3d (Set.Icc 0 T) := fun s hs =>
      (hode s hs).2.continuousAt.continuousWithinAt
    have hid : ∀ t ∈ Set.Icc (0 : ℝ) T,
        (Es t + E3d t) / E2d t =
          1 - ((lam3 - lam2) / E₀) * ∫ s in (0 : ℝ)..t, Real.exp (lam2 * s) * E3d s := by
      intro t ht
      have hcInt : ContinuousOn (fun s => -(lam3 - lam2) * (Real.exp (lam2 * s) * E3d s)) (Set.Icc 0 t) :=
        continuousOn_const.mul ((by fun_prop : ContinuousOn (fun s => Real.exp (lam2 * s)) (Set.Icc 0 t)).mul
          (hcE3d.mono fun s hs => ⟨hs.1, le_trans hs.2 ht.2⟩))
      have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := (0 : ℝ)) (b := t)
        (f := fun s => Real.exp (lam2 * s) * (Es s + E3d s))
        (f' := fun s => -(lam3 - lam2) * (Real.exp (lam2 * s) * E3d s))
        (fun s hs => by
          rw [Set.uIcc_of_le ht.1] at hs
          have hsT : s ∈ Set.Icc (0 : ℝ) T := ⟨hs.1, le_trans hs.2 ht.2⟩
          have hexp : HasDerivAt (fun u => Real.exp (lam2 * u)) (Real.exp (lam2 * s) * lam2) s := by
            have h := hasDerivAt_comp_exp_m33 ((hasDerivAt_id' s).const_mul lam2)
            refine h.congr_deriv ?_; ring
          have hsum := (hode s hsT).1.add (hode s hsT).2
          refine (hexp.mul hsum).congr_deriv ?_; simp only [Pi.add_apply]; ring)
        (hcInt.intervalIntegrable_of_Icc ht.1)
      rw [intervalIntegral.integral_const_mul, mul_zero, Real.exp_zero, one_mul, hinit] at hftc
      have hdiv : (Es t + E3d t) / E2d t = (Real.exp (lam2 * t) * (Es t + E3d t)) / E₀ := by
        dsimp only [E2d]
        rw [neg_mul, Real.exp_neg]
        field_simp [hE₀ne, ne_of_gt (Real.exp_pos (lam2 * t))]
      rw [hdiv]
      have hnum : Real.exp (lam2 * t) * (Es t + E3d t) =
          E₀ - (lam3 - lam2) * ∫ s in (0 : ℝ)..t, Real.exp (lam2 * s) * E3d s := by
        linarith only [hftc]
      rw [hnum]; field_simp [hE₀ne]
    refine ⟨hid, ?_⟩
    intro η hηpos hηle1 hE3d0 hcTtr hTtr_nn
    have hfloor : ∀ s ∈ Set.Icc (0 : ℝ) T, η * E₀ * Real.exp (-lam3 * s) ≤ E3d s := by
      intro s hs
      have hcG' : ContinuousOn (fun u => Real.exp (lam3 * u) * T_tr u) (Set.Icc 0 s) :=
        (by fun_prop : ContinuousOn (fun u => Real.exp (lam3 * u)) (Set.Icc 0 s)).mul
          (hcTtr.mono fun u hu => ⟨hu.1, le_trans hu.2 hs.2⟩)
      have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := (0 : ℝ)) (b := s)
        (f := fun u => Real.exp (lam3 * u) * E3d u)
        (f' := fun u => Real.exp (lam3 * u) * T_tr u)
        (fun u hu => by
          rw [Set.uIcc_of_le hs.1] at hu
          have huT : u ∈ Set.Icc (0 : ℝ) T := ⟨hu.1, le_trans hu.2 hs.2⟩
          have hexp : HasDerivAt (fun w => Real.exp (lam3 * w)) (Real.exp (lam3 * u) * lam3) u := by
            have h := hasDerivAt_comp_exp_m33 ((hasDerivAt_id' u).const_mul lam3)
            refine h.congr_deriv ?_; ring
          refine (hexp.mul (hode u huT).2).congr_deriv ?_; ring)
        (hcG'.intervalIntegrable_of_Icc hs.1)
      have hnn : 0 ≤ ∫ u in (0 : ℝ)..s, Real.exp (lam3 * u) * T_tr u :=
        intervalIntegral.integral_nonneg hs.1 fun u hu =>
          mul_nonneg (le_of_lt (Real.exp_pos _)) (hTtr_nn u ⟨hu.1, le_trans hu.2 hs.2⟩)
      rw [mul_zero, Real.exp_zero, one_mul, hE3d0] at hftc
      have hle : η * E₀ ≤ Real.exp (lam3 * s) * E3d s := by linarith only [hftc, hnn]
      have hmul := mul_le_mul_of_nonneg_left hle (le_of_lt (Real.exp_pos (-lam3 * s)))
      have hcan : Real.exp (-lam3 * s) * (Real.exp (lam3 * s) * E3d s) = E3d s := by
        rw [← mul_assoc, ← Real.exp_add, show -lam3 * s + lam3 * s = 0 by ring, Real.exp_zero, one_mul]
      linarith only [hmul, hcan]
    refine ⟨hfloor, ?_, ?_⟩
    · intro t ht
      rw [hid t ht]
      have hgap : 0 < lam3 - lam2 := by linarith only [hlam23]
      have hgap_ne : lam3 - lam2 ≠ 0 := ne_of_gt hgap
      have hint_exp : (∫ s in (0 : ℝ)..t, Real.exp (-(lam3 - lam2) * s)) =
          (1 - Real.exp (-(lam3 - lam2) * t)) / (lam3 - lam2) := by
        have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := (0 : ℝ)) (b := t)
          (f := fun s => -Real.exp (-(lam3 - lam2) * s) / (lam3 - lam2))
          (f' := fun s => Real.exp (-(lam3 - lam2) * s))
          (fun s _ => by
            have hexp : HasDerivAt (fun u => Real.exp (-(lam3 - lam2) * u))
                (Real.exp (-(lam3 - lam2) * s) * (-(lam3 - lam2))) s := by
              have h := hasDerivAt_comp_exp_m33 ((hasDerivAt_id' s).const_mul (-(lam3 - lam2)))
              refine h.congr_deriv ?_; ring
            refine (hexp.neg.div_const (lam3 - lam2)).congr_deriv ?_
            field_simp [hgap_ne])
          ((by fun_prop : Continuous (fun s => Real.exp (-(lam3 - lam2) * s))).intervalIntegrable 0 t)
        rw [mul_zero, Real.exp_zero] at hftc
        rw [hftc]; field_simp [hgap_ne]; ring
      have hcLHS : ContinuousOn (fun s => η * E₀ * Real.exp (-(lam3 - lam2) * s)) (Set.Icc 0 t) := by
        fun_prop
      have hcRHS : ContinuousOn (fun s => Real.exp (lam2 * s) * E3d s) (Set.Icc 0 t) :=
        (by fun_prop : ContinuousOn (fun s => Real.exp (lam2 * s)) (Set.Icc 0 t)).mul
          (hcE3d.mono fun s hs => ⟨hs.1, le_trans hs.2 ht.2⟩)
      have hmono := intervalIntegral.integral_mono_on (μ := volume) ht.1
        (hcLHS.intervalIntegrable_of_Icc ht.1) (hcRHS.intervalIntegrable_of_Icc ht.1)
        fun s hs => by
          have hf := hfloor s ⟨hs.1, le_trans hs.2 ht.2⟩
          have hmul := mul_le_mul_of_nonneg_left hf (le_of_lt (Real.exp_pos (lam2 * s)))
          have hlhs : Real.exp (lam2 * s) * (η * E₀ * Real.exp (-lam3 * s)) =
              η * E₀ * Real.exp (-(lam3 - lam2) * s) := by
            have hadd : Real.exp (lam2 * s) * Real.exp (-lam3 * s) = Real.exp (-(lam3 - lam2) * s) := by
              rw [← Real.exp_add]; congr 1; ring
            linear_combination (η * E₀) * hadd
          linarith only [hmul, hlhs]
      rw [intervalIntegral.integral_const_mul, hint_exp] at hmono
      have hscaled := mul_le_mul_of_nonneg_left hmono (div_nonneg (le_of_lt hgap) (le_of_lt hE₀))
      have hsimp : ((lam3 - lam2) / E₀) * (η * E₀ * ((1 - Real.exp (-(lam3 - lam2) * t)) / (lam3 - lam2))) =
          η * (1 - Real.exp (-(lam3 - lam2) * t)) := by
        field_simp [hE₀ne, hgap_ne]
      linarith only [hscaled, hsimp]
    · intro t ⟨htpos, _⟩
      have hlt1 : Real.exp (-(lam3 - lam2) * t) < 1 :=
        Real.exp_lt_one_iff.mpr (by nlinarith only [hlam23, htpos])
      nlinarith only [hηpos, hlt1]
  · -- Combined core vorticity quench factor (1 - η_rec) / κ_broad < 1
    intro Γ₀ v2d η_rec κ_broad hΓ₀ hv2d hηpos hηlt1 hκ
    have hΓne : Γ₀ ≠ 0 := ne_of_gt hΓ₀
    have hvne : v2d ≠ 0 := ne_of_gt hv2d
    have hpine : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
    have hκpos : 0 < κ_broad := by linarith only [hκ]
    have hκne : κ_broad ≠ 0 := ne_of_gt hκpos
    constructor
    · field_simp [hΓne, hvne, hpine, hκne]
    · rw [div_lt_one hκpos]; linarith only [hηpos, hκ]

private lemma thm85_part_c :
    -- 1. Divergent-loss finite-generation arrest theorem (general, uniform, and viscous-timescale)
    (∀ (Γ₀ ν c_γ : ℝ) (η Γ : ℕ → ℝ),
      0 < Γ₀ → 0 < ν → 0 < c_γ →
      (∀ n : ℕ, 0 ≤ η n ∧ η n < 1) →
      Γ 0 = Γ₀ →
      (∀ n : ℕ, Γ (n + 1) = (1 - η n) * Γ n) →
      (∀ n : ℕ, Γ n = Γ₀ * ∏ j ∈ Finset.range n, (1 - η j) ∧
        0 < Γ n ∧ Γ n ≤ Γ₀ * Real.exp (-(∑ j ∈ Finset.range n, η j))) ∧
      (∀ (n : ℕ) (δ : ℝ), 0 < δ →
        (4 * ν < (c_γ * Γ n / δ ^ 2) * δ ^ 2 ↔ 4 / c_γ < Γ n / ν)) ∧
      (Tendsto (fun n : ℕ => ∑ j ∈ Finset.range n, η j) atTop atTop →
        ∃ N_star : ℕ, ∀ n : ℕ, N_star ≤ n → Γ n / ν < 4 / c_γ) ∧
      (∀ η_star : ℝ, 0 < η_star → (∀ n : ℕ, η_star ≤ η n) →
        ∀ N : ℕ, Real.log ((Γ₀ / ν) / (4 / c_γ)) / η_star < (N : ℝ) →
        ∀ n : ℕ, N ≤ n → Γ n / ν < 4 / c_γ) ∧
      (∀ c : ℝ, 0 < c → (∀ n : ℕ, c / (Γ n / ν) ≤ η n) →
        ∃ N_star : ℕ, ∀ n : ℕ, N_star ≤ n → Γ n / ν < 4 / c_γ)) ∧
    -- 2. Adversarial Escape-Hatch Witness #1: Summable circulation loss η_n = ε / (n + 2)²
    (∀ (Γ₀ δ₀ ν c_γ c_t ρ ε : ℝ),
      0 < Γ₀ → 0 < δ₀ → 0 < ν → 0 < c_γ → 0 < c_t →
      0 < ρ → ρ < 1 → 4 * ν < c_γ * Γ₀ →
      0 < ε → ε < 1 - 4 * ν / (c_γ * Γ₀) →
      let η : ℕ → ℝ := fun n => ε / ((n : ℝ) + 2) ^ 2
      let Γ : ℕ → ℝ := fun n => Γ₀ * ∏ j ∈ Finset.range n, (1 - η j)
      let δ : ℕ → ℝ := fun n => ρ ^ n * δ₀
      let Δt : ℕ → ℝ := fun n => c_t * (δ n) ^ 2 / Γ n
      let ω : ℕ → ℝ := fun n => Γ n / (Real.pi * (δ n) ^ 2)
      Γ 0 = Γ₀ ∧
      (∀ n : ℕ, Γ (n + 1) = (1 - η n) * Γ n) ∧
      (∀ n : ℕ, Γ (n + 1) < Γ n) ∧
      (∀ n : ℕ, Γ₀ * (1 - ε) < Γ n ∧ 4 * ν < c_γ * Γ n) ∧
      Summable Δt ∧
      Tendsto ω atTop atTop ∧
      (∀ N : ℕ, (∑ n ∈ Finset.range N, ω n * Δt n) = (c_t / Real.pi) * (N : ℝ)) ∧
      Tendsto (fun N : ℕ => ∑ n ∈ Finset.range N, ω n * Δt n) atTop atTop ∧
      Summable (fun n : ℕ => (Γ n) ^ 2 * δ n) ∧
      Summable (fun n : ℕ => ν * Γ n * δ n)) ∧
    -- 3. Adversarial Escape-Hatch Witness #2: Supercritical 3D circulation re-bundling
    (∀ (Γ₀ δ₀ ν c_t : ℝ), 0 < Γ₀ → 0 < δ₀ → 0 < ν → 0 < c_t →
      let δ : ℕ → ℝ := fun n => (1 / 16 : ℝ) ^ n * δ₀
      let Γ : ℕ → ℝ := fun n => (2 : ℝ) ^ n * Γ₀
      let Re : ℕ → ℝ := fun n => Γ n / ν
      let Δt : ℕ → ℝ := fun n => c_t * (δ n) ^ 2 / Γ n
      let ω : ℕ → ℝ := fun n => Γ n / (Real.pi * (δ n) ^ 2)
      Tendsto Re atTop atTop ∧
      Tendsto ω atTop atTop ∧
      (∀ n : ℕ, Δt n = (c_t * δ₀ ^ 2 / Γ₀) * (1 / 512 : ℝ) ^ n) ∧
      Summable Δt ∧
      (∀ n : ℕ, (Γ n) ^ 2 * δ n = (Γ₀ ^ 2 * δ₀) * (1 / 4 : ℝ) ^ n) ∧
      Summable (fun n : ℕ => (Γ n) ^ 2 * δ n) ∧
      (∀ n : ℕ, ν * Γ n * δ n = (ν * Γ₀ * δ₀) * (1 / 8 : ℝ) ^ n) ∧
      Summable (fun n : ℕ => ν * Γ n * δ n) ∧
      (∀ N : ℕ, (∑ n ∈ Finset.range N, ω n * Δt n) = (c_t / Real.pi) * (N : ℝ)) ∧
      Tendsto (fun N : ℕ => ∑ n ∈ Finset.range N, ω n * Δt n) atTop atTop) := by
  refine ⟨?_, ?_, ?_⟩
  · -- 1. Divergent-loss finite-generation arrest theorem
    intro Γ₀ ν c_γ η Γ hΓ₀ hν hcγ hη hΓ0 hΓrec
    have hprod : ∀ n : ℕ, Γ n = Γ₀ * ∏ j ∈ Finset.range n, (1 - η j) ∧
        0 < Γ n ∧ Γ n ≤ Γ₀ * Real.exp (-(∑ j ∈ Finset.range n, η j)) := by
      intro n
      have hrec_eq : Γ n = Γ₀ * ∏ j ∈ Finset.range n, (1 - η j) := by
        induction n with
        | zero => simp [hΓ0]
        | succ k ih => rw [hΓrec k, ih, Finset.prod_range_succ]; ring
      have hpos : 0 < Γ n := by
        rw [hrec_eq]
        exact mul_pos hΓ₀ (Finset.prod_pos fun j _ => by linarith only [(hη j).2])
      have hub : Γ n ≤ Γ₀ * Real.exp (-(∑ j ∈ Finset.range n, η j)) := by
        rw [hrec_eq]
        exact mul_le_mul_of_nonneg_left
          (prod_one_sub_le_exp_neg_sum n fun j _ => ⟨(hη j).1, le_of_lt (hη j).2⟩)
          (le_of_lt hΓ₀)
      exact ⟨hrec_eq, hpos, hub⟩
    have hthresh : ∀ (n : ℕ) (δ : ℝ), 0 < δ →
        (4 * ν < (c_γ * Γ n / δ ^ 2) * δ ^ 2 ↔ 4 / c_γ < Γ n / ν) := by
      intro n δ hδ
      rw [div_mul_cancel₀ _ (ne_of_gt (pow_pos hδ 2)), div_lt_div_iff₀ hcγ hν]
      constructor <;> intro h <;> linarith only [h]
    have harrest_div : Tendsto (fun n : ℕ => ∑ j ∈ Finset.range n, η j) atTop atTop →
        ∃ N_star : ℕ, ∀ n : ℕ, N_star ≤ n → Γ n / ν < 4 / c_γ := by
      intro hdiv
      have hev := Filter.eventually_atTop.mp
        (hdiv.eventually_gt_atTop (Real.log ((Γ₀ / ν) / (4 / c_γ))))
      rcases hev with ⟨N_star, hN⟩
      refine ⟨N_star, fun n hn => ?_⟩
      have hS_gt : Real.log ((Γ₀ / ν) / (4 / c_γ)) < ∑ j ∈ Finset.range n, η j := hN n hn
      have hratio_pos : 0 < (Γ₀ / ν) / (4 / c_γ) := by positivity
      have hexp_lt : Real.exp (-(∑ j ∈ Finset.range n, η j)) < (4 / c_γ) / (Γ₀ / ν) := by
        have h1 : (Γ₀ / ν) / (4 / c_γ) < Real.exp (∑ j ∈ Finset.range n, η j) := by
          rw [← Real.exp_log hratio_pos]
          exact Real.exp_lt_exp.mpr hS_gt
        rw [Real.exp_neg]
        have h2 : (Real.exp (∑ j ∈ Finset.range n, η j))⁻¹ < ((Γ₀ / ν) / (4 / c_γ))⁻¹ :=
          inv_strictAnti₀ hratio_pos h1
        rwa [inv_div] at h2
      have hΓ_le := (hprod n).2.2
      have hdiv_le : Γ n / ν ≤ (Γ₀ / ν) * Real.exp (-(∑ j ∈ Finset.range n, η j)) := by
        have := div_le_div_of_nonneg_right hΓ_le (le_of_lt hν)
        linarith only [this, (by ring : (Γ₀ * Real.exp (-(∑ j ∈ Finset.range n, η j))) / ν =
          (Γ₀ / ν) * Real.exp (-(∑ j ∈ Finset.range n, η j)))]
      have hmul_lt : (Γ₀ / ν) * Real.exp (-(∑ j ∈ Finset.range n, η j)) < 4 / c_γ := by
        have h := mul_lt_mul_of_pos_left hexp_lt (div_pos hΓ₀ hν)
        rwa [mul_div_cancel₀ _ (ne_of_gt (div_pos hΓ₀ hν))] at h
      exact lt_of_le_of_lt hdiv_le hmul_lt
    have harrest_unif : ∀ η_star : ℝ, 0 < η_star → (∀ n : ℕ, η_star ≤ η n) →
        ∀ N : ℕ, Real.log ((Γ₀ / ν) / (4 / c_γ)) / η_star < (N : ℝ) →
        ∀ n : ℕ, N ≤ n → Γ n / ν < 4 / c_γ := by
      intro η_star hηs hge N hN n hn
      have hNn : (N : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
      have hsum_lb : (n : ℝ) * η_star ≤ ∑ j ∈ Finset.range n, η j := by
        have h := Finset.sum_le_sum (s := Finset.range n) fun j _ => hge j
        rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul] at h
        exact h
      have hlog_lt : Real.log ((Γ₀ / ν) / (4 / c_γ)) < (n : ℝ) * η_star := by
        have h1 : Real.log ((Γ₀ / ν) / (4 / c_γ)) < (N : ℝ) * η_star := by
          rwa [div_lt_iff₀ hηs] at hN
        nlinarith only [h1, hNn, hηs]
      have hS_gt : Real.log ((Γ₀ / ν) / (4 / c_γ)) < ∑ j ∈ Finset.range n, η j :=
        lt_of_lt_of_le hlog_lt hsum_lb
      have hratio_pos : 0 < (Γ₀ / ν) / (4 / c_γ) := by positivity
      have hexp_lt : Real.exp (-(∑ j ∈ Finset.range n, η j)) < (4 / c_γ) / (Γ₀ / ν) := by
        have h1 : (Γ₀ / ν) / (4 / c_γ) < Real.exp (∑ j ∈ Finset.range n, η j) := by
          rw [← Real.exp_log hratio_pos]
          exact Real.exp_lt_exp.mpr hS_gt
        rw [Real.exp_neg]
        have h2 : (Real.exp (∑ j ∈ Finset.range n, η j))⁻¹ < ((Γ₀ / ν) / (4 / c_γ))⁻¹ :=
          inv_strictAnti₀ hratio_pos h1
        rwa [inv_div] at h2
      have hΓ_le := (hprod n).2.2
      have hdiv_le : Γ n / ν ≤ (Γ₀ / ν) * Real.exp (-(∑ j ∈ Finset.range n, η j)) := by
        have := div_le_div_of_nonneg_right hΓ_le (le_of_lt hν)
        linarith only [this, (by ring : (Γ₀ * Real.exp (-(∑ j ∈ Finset.range n, η j))) / ν =
          (Γ₀ / ν) * Real.exp (-(∑ j ∈ Finset.range n, η j)))]
      have hmul_lt : (Γ₀ / ν) * Real.exp (-(∑ j ∈ Finset.range n, η j)) < 4 / c_γ := by
        have h := mul_lt_mul_of_pos_left hexp_lt (div_pos hΓ₀ hν)
        rwa [mul_div_cancel₀ _ (ne_of_gt (div_pos hΓ₀ hν))] at h
      exact lt_of_le_of_lt hdiv_le hmul_lt
    have harrest_visc : ∀ c : ℝ, 0 < c → (∀ n : ℕ, c / (Γ n / ν) ≤ η n) →
        ∃ N_star : ℕ, ∀ n : ℕ, N_star ≤ n → Γ n / ν < 4 / c_γ := by
      intro c hc hvisc
      have hΓ_le0 : ∀ n : ℕ, Γ n ≤ Γ₀ := by
        intro n
        have hsum_nn : 0 ≤ ∑ j ∈ Finset.range n, η j :=
          Finset.sum_nonneg fun j _ => (hη j).1
        have hexp_le1 : Real.exp (-(∑ j ∈ Finset.range n, η j)) ≤ 1 :=
          Real.exp_le_one_iff.mpr (by linarith only [hsum_nn])
        have hub := (hprod n).2.2
        nlinarith only [hub, hexp_le1, hΓ₀]
      have hη_unif : ∀ n : ℕ, c / (Γ₀ / ν) ≤ η n := by
        intro n
        have hRe_pos : 0 < Γ n / ν := div_pos (hprod n).2.1 hν
        have hRe_le : Γ n / ν ≤ Γ₀ / ν := div_le_div_of_nonneg_right (hΓ_le0 n) (le_of_lt hν)
        exact le_trans (div_le_div_of_nonneg_left (le_of_lt hc) hRe_pos hRe_le) (hvisc n)
      have hdiv : Tendsto (fun n : ℕ => ∑ j ∈ Finset.range n, η j) atTop atTop := by
        refine tendsto_atTop_mono (fun n => ?_)
          (tendsto_natCast_atTop_atTop.atTop_mul_const (by positivity : (0 : ℝ) < c / (Γ₀ / ν)))
        have h := Finset.sum_le_sum (s := Finset.range n) fun j _ => hη_unif j
        rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul] at h
        exact h
      exact harrest_div hdiv
    exact ⟨hprod, hthresh, harrest_div, harrest_unif, harrest_visc⟩
  · -- 2. Adversarial Escape-Hatch Witness #1: Summable loss η_n = ε / (n + 2)²
    intro Γ₀ δ₀ ν c_γ c_t ρ ε hΓ₀ hδ₀ hν hcγ hct hρ0 hρ1 hsuper hε0 hε1 η Γ δ Δt ω
    have hε_lt1 : ε < 1 := by
      have : 0 < 4 * ν / (c_γ * Γ₀) := by positivity
      linarith only [hε1, this]
    have h1mε_pos : 0 < 1 - ε := by linarith only [hε_lt1]
    have hη_rg : ∀ n : ℕ, 0 < η n ∧ η n < 1 := by
      intro n
      dsimp only [η]
      have hden_ge4 : (4 : ℝ) ≤ ((n : ℝ) + 2) ^ 2 := by
        have hn : (0 : ℝ) ≤ (n : ℝ) := Nat.cast_nonneg n
        nlinarith only [hn]
      refine ⟨div_pos hε0 (by linarith only [hden_ge4]), ?_⟩
      rw [div_lt_one (by linarith only [hden_ge4])]
      linarith only [hε_lt1, hden_ge4]
    have hΓ0 : Γ 0 = Γ₀ := by dsimp only [Γ]; simp
    have hΓrec : ∀ n : ℕ, Γ (n + 1) = (1 - η n) * Γ n := by
      intro n; dsimp only [Γ]; rw [Finset.prod_range_succ]; ring
    have hΓ_lb : ∀ n : ℕ, Γ₀ * (1 - ε) < Γ n ∧ 4 * ν < c_γ * Γ n := by
      intro n
      have hsum_lt : (∑ j ∈ Finset.range n, η j) < ε := by
        have hfac : (∑ j ∈ Finset.range n, η j) =
            ε * ∑ j ∈ Finset.range n, (1 : ℝ) / ((j : ℝ) + 2) ^ 2 := by
          dsimp only [η]
          rw [Finset.mul_sum]
          refine Finset.sum_congr rfl fun j _ => ?_; ring
        rw [hfac]
        have htele := sum_inv_sq_shift_two_le n
        have hpos_rem : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
        nlinarith only [hε0, htele, hpos_rem]
      have hprod_lb := one_sub_sum_le_prod_one_sub (η := η) n fun j _ =>
        ⟨le_of_lt (hη_rg j).1, le_of_lt (hη_rg j).2⟩
      have h1 : Γ₀ * (1 - ε) < Γ n := by
        dsimp only [Γ]
        have hgt : 1 - ε < ∏ j ∈ Finset.range n, (1 - η j) := by linarith only [hsum_lt, hprod_lb]
        exact mul_lt_mul_of_pos_left hgt hΓ₀
      have h2 : 4 * ν < c_γ * Γ n := by
        have h3 : 4 * ν / (c_γ * Γ₀) < 1 - ε := by linarith only [hε1]
        have h4 : 4 * ν < c_γ * (Γ₀ * (1 - ε)) := by
          have := (div_lt_iff₀ (mul_pos hcγ hΓ₀)).mp h3
          linarith only [this]
        have h5 : c_γ * (Γ₀ * (1 - ε)) < c_γ * Γ n := mul_lt_mul_of_pos_left h1 hcγ
        linarith only [h4, h5]
      exact ⟨h1, h2⟩
    have hΓ_pos : ∀ n : ℕ, 0 < Γ n := fun n => lt_trans (mul_pos hΓ₀ h1mε_pos) (hΓ_lb n).1
    have hΓ_le0 : ∀ n : ℕ, Γ n ≤ Γ₀ := by
      intro n
      dsimp only [Γ]
      have hprod_le1 : (∏ j ∈ Finset.range n, (1 - η j)) ≤ 1 := by
        have h1 := prod_one_sub_le_exp_neg_sum (η := η) n fun j _ =>
          ⟨le_of_lt (hη_rg j).1, le_of_lt (hη_rg j).2⟩
        have hsum_nn : 0 ≤ ∑ j ∈ Finset.range n, η j :=
          Finset.sum_nonneg fun j _ => le_of_lt (hη_rg j).1
        have h2 : Real.exp (-(∑ j ∈ Finset.range n, η j)) ≤ 1 :=
          Real.exp_le_one_iff.mpr (by linarith only [hsum_nn])
        linarith only [h1, h2]
      nlinarith only [hprod_le1, hΓ₀]
    have hΓ_dec : ∀ n : ℕ, Γ (n + 1) < Γ n := by
      intro n; rw [hΓrec n]; nlinarith only [(hη_rg n).1, hΓ_pos n]
    have hδ_pos : ∀ n : ℕ, 0 < δ n := fun n => mul_pos (pow_pos hρ0 n) hδ₀
    have hsum_dt : Summable Δt := by
      have hgeom : Summable (fun n : ℕ => (c_t * δ₀ ^ 2 / (Γ₀ * (1 - ε))) * (ρ ^ 2) ^ n) :=
        (summable_geometric_of_lt_one (by positivity) (by nlinarith only [hρ0, hρ1])).mul_left _
      refine Summable.of_nonneg_of_le (fun n => by dsimp only [Δt]; exact div_nonneg (by positivity) (le_of_lt (hΓ_pos n)))
        (fun n => ?_) hgeom
      dsimp only [Δt, δ]
      have hpow : (ρ ^ n * δ₀) ^ 2 = δ₀ ^ 2 * (ρ ^ 2) ^ n := by
        rw [mul_pow, ← pow_mul, mul_comm n 2, pow_mul]; ring
      rw [hpow]
      have hdiv_le : c_t * (δ₀ ^ 2 * (ρ ^ 2) ^ n) / Γ n ≤
          c_t * (δ₀ ^ 2 * (ρ ^ 2) ^ n) / (Γ₀ * (1 - ε)) :=
        div_le_div_of_nonneg_left (by positivity) (mul_pos hΓ₀ h1mε_pos) (le_of_lt (hΓ_lb n).1)
      linarith only [hdiv_le, (by ring : c_t * (δ₀ ^ 2 * (ρ ^ 2) ^ n) / (Γ₀ * (1 - ε)) =
        (c_t * δ₀ ^ 2 / (Γ₀ * (1 - ε))) * (ρ ^ 2) ^ n)]
    have hω_top : Tendsto ω atTop atTop := by
      have hbase : 1 < (1 / ρ ^ 2) := (one_lt_div (pow_pos hρ0 2)).mpr (by nlinarith only [hρ0, hρ1])
      have htend : Tendsto (fun n : ℕ => (Γ₀ * (1 - ε) / (Real.pi * δ₀ ^ 2)) * (1 / ρ ^ 2) ^ n)
          atTop atTop :=
        (tendsto_pow_atTop_atTop_of_one_lt hbase).const_mul_atTop (by positivity)
      refine tendsto_atTop_mono (fun n => ?_) htend
      dsimp only [ω, δ]
      have hpow : (ρ ^ n * δ₀) ^ 2 = δ₀ ^ 2 * (ρ ^ 2) ^ n := by
        rw [mul_pow, ← pow_mul, mul_comm n 2, pow_mul]; ring
      rw [hpow]
      have hlb1 : Γ₀ * (1 - ε) / (Real.pi * (δ₀ ^ 2 * (ρ ^ 2) ^ n)) ≤
          Γ n / (Real.pi * (δ₀ ^ 2 * (ρ ^ 2) ^ n)) :=
        div_le_div_of_nonneg_right (le_of_lt (hΓ_lb n).1) (by positivity)
      have hrew : (Γ₀ * (1 - ε) / (Real.pi * δ₀ ^ 2)) * (1 / ρ ^ 2) ^ n =
          Γ₀ * (1 - ε) / (Real.pi * (δ₀ ^ 2 * (ρ ^ 2) ^ n)) := by
        rw [one_div, inv_pow]; ring
      linarith only [hlb1, hrew]
    have hbkm : ∀ N : ℕ, (∑ n ∈ Finset.range N, ω n * Δt n) = (c_t / Real.pi) * (N : ℝ) := by
      intro N
      have hterm : ∀ n : ℕ, ω n * Δt n = c_t / Real.pi := by
        intro n; dsimp only [ω, Δt]
        field_simp [ne_of_gt Real.pi_pos, ne_of_gt (hΓ_pos n), ne_of_gt (hδ_pos n)]
      have hsum : (∑ n ∈ Finset.range N, ω n * Δt n) = ∑ _n ∈ Finset.range N, (c_t / Real.pi) :=
        Finset.sum_congr rfl fun n _ => hterm n
      rw [hsum, Finset.sum_const, Finset.card_range, nsmul_eq_mul]; ring
    have hbkm_top : Tendsto (fun N : ℕ => ∑ n ∈ Finset.range N, ω n * Δt n) atTop atTop := by
      have hrew : (fun N : ℕ => ∑ n ∈ Finset.range N, ω n * Δt n) =
          fun N : ℕ => (c_t / Real.pi) * (N : ℝ) := funext hbkm
      rw [hrew]
      exact tendsto_natCast_atTop_atTop.const_mul_atTop (div_pos hct Real.pi_pos)
    have hsum_E : Summable (fun n : ℕ => (Γ n) ^ 2 * δ n) := by
      have hgeom : Summable (fun n : ℕ => (Γ₀ ^ 2 * δ₀) * ρ ^ n) :=
        (summable_geometric_of_lt_one (le_of_lt hρ0) hρ1).mul_left _
      refine Summable.of_nonneg_of_le (fun n => mul_nonneg (sq_nonneg _) (le_of_lt (hδ_pos n)))
        (fun n => ?_) hgeom
      dsimp only [δ]
      have hsq : (Γ n) ^ 2 ≤ Γ₀ ^ 2 := by nlinarith only [hΓ_pos n, hΓ_le0 n]
      have hmul := mul_le_mul_of_nonneg_right hsq (le_of_lt (mul_pos (pow_pos hρ0 n) hδ₀))
      linarith only [hmul, (by ring : Γ₀ ^ 2 * (ρ ^ n * δ₀) = (Γ₀ ^ 2 * δ₀) * ρ ^ n)]
    have hsum_D : Summable (fun n : ℕ => ν * Γ n * δ n) := by
      have hgeom : Summable (fun n : ℕ => (ν * Γ₀ * δ₀) * ρ ^ n) :=
        (summable_geometric_of_lt_one (le_of_lt hρ0) hρ1).mul_left _
      refine Summable.of_nonneg_of_le
        (fun n => mul_nonneg (mul_nonneg (le_of_lt hν) (le_of_lt (hΓ_pos n))) (le_of_lt (hδ_pos n)))
        (fun n => ?_) hgeom
      dsimp only [δ]
      have hmul := mul_le_mul_of_nonneg_right (hΓ_le0 n) (le_of_lt (mul_pos (pow_pos hρ0 n) hδ₀))
      have hmul2 := mul_le_mul_of_nonneg_left hmul (le_of_lt hν)
      linarith only [hmul2, (by ring : ν * (Γ₀ * (ρ ^ n * δ₀)) = (ν * Γ₀ * δ₀) * ρ ^ n),
        (by ring : ν * (Γ n * (ρ ^ n * δ₀)) = ν * Γ n * (ρ ^ n * δ₀))]
    exact ⟨hΓ0, hΓrec, hΓ_dec, hΓ_lb, hsum_dt, hω_top, hbkm, hbkm_top, hsum_E, hsum_D⟩
  · -- 3. Adversarial Escape-Hatch Witness #2: Supercritical 3D circulation re-bundling
    intro Γ₀ δ₀ ν c_t hΓ₀ hδ₀ hν hct δ Γ Re Δt ω
    have hΓne : Γ₀ ≠ 0 := ne_of_gt hΓ₀
    have hδne : δ₀ ≠ 0 := ne_of_gt hδ₀
    have hRe_top : Tendsto Re atTop atTop := by
      have hrew : Re = fun n : ℕ => (Γ₀ / ν) * (2 : ℝ) ^ n := by
        funext n; dsimp only [Re, Γ]; ring
      rw [hrew]
      exact (tendsto_pow_atTop_atTop_of_one_lt (by norm_num : (1 : ℝ) < 2)).const_mul_atTop
        (div_pos hΓ₀ hν)
    have hω_eq : ∀ n : ℕ, ω n = (Γ₀ / (Real.pi * δ₀ ^ 2)) * (512 : ℝ) ^ n := by
      intro n
      dsimp only [ω, Γ, δ]
      have hpow : ((1 / 16 : ℝ) ^ n * δ₀) ^ 2 = (1 / 256 : ℝ) ^ n * δ₀ ^ 2 := by
        rw [mul_pow, ← pow_mul, mul_comm n 2, pow_mul]; norm_num
      rw [hpow]
      have h512 : (2 : ℝ) ^ n / (1 / 256 : ℝ) ^ n = (512 : ℝ) ^ n := by
        rw [← div_pow]; norm_num
      calc (2 : ℝ) ^ n * Γ₀ / (Real.pi * ((1 / 256 : ℝ) ^ n * δ₀ ^ 2))
          = (Γ₀ / (Real.pi * δ₀ ^ 2)) * ((2 : ℝ) ^ n / (1 / 256 : ℝ) ^ n) := by ring
        _ = (Γ₀ / (Real.pi * δ₀ ^ 2)) * (512 : ℝ) ^ n := by rw [h512]
    have hω_top : Tendsto ω atTop atTop := by
      rw [funext hω_eq]
      exact (tendsto_pow_atTop_atTop_of_one_lt (by norm_num : (1 : ℝ) < 512)).const_mul_atTop
        (by positivity)
    have hΔt_eq : ∀ n : ℕ, Δt n = (c_t * δ₀ ^ 2 / Γ₀) * (1 / 512 : ℝ) ^ n := by
      intro n
      dsimp only [Δt, Γ, δ]
      have hpow : ((1 / 16 : ℝ) ^ n * δ₀) ^ 2 = (1 / 256 : ℝ) ^ n * δ₀ ^ 2 := by
        rw [mul_pow, ← pow_mul, mul_comm n 2, pow_mul]; norm_num
      rw [hpow]
      have h512 : (1 / 256 : ℝ) ^ n / (2 : ℝ) ^ n = (1 / 512 : ℝ) ^ n := by
        rw [← div_pow]; norm_num
      calc c_t * ((1 / 256 : ℝ) ^ n * δ₀ ^ 2) / ((2 : ℝ) ^ n * Γ₀)
          = (c_t * δ₀ ^ 2 / Γ₀) * ((1 / 256 : ℝ) ^ n / (2 : ℝ) ^ n) := by ring
        _ = (c_t * δ₀ ^ 2 / Γ₀) * (1 / 512 : ℝ) ^ n := by rw [h512]
    have hsum_dt : Summable Δt := by
      rw [funext hΔt_eq]
      exact (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _
    have hE_eq : ∀ n : ℕ, (Γ n) ^ 2 * δ n = (Γ₀ ^ 2 * δ₀) * (1 / 4 : ℝ) ^ n := by
      intro n
      dsimp only [Γ, δ]
      have hpow : ((2 : ℝ) ^ n * Γ₀) ^ 2 = (4 : ℝ) ^ n * Γ₀ ^ 2 := by
        rw [mul_pow, ← pow_mul, mul_comm n 2, pow_mul]; norm_num
      rw [hpow]
      have h4 : (4 : ℝ) ^ n * (1 / 16 : ℝ) ^ n = (1 / 4 : ℝ) ^ n := by
        rw [← mul_pow]; norm_num
      calc (4 : ℝ) ^ n * Γ₀ ^ 2 * ((1 / 16 : ℝ) ^ n * δ₀)
          = (Γ₀ ^ 2 * δ₀) * ((4 : ℝ) ^ n * (1 / 16 : ℝ) ^ n) := by ring
        _ = (Γ₀ ^ 2 * δ₀) * (1 / 4 : ℝ) ^ n := by rw [h4]
    have hsum_E : Summable (fun n : ℕ => (Γ n) ^ 2 * δ n) := by
      rw [funext hE_eq]
      exact (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _
    have hD_eq : ∀ n : ℕ, ν * Γ n * δ n = (ν * Γ₀ * δ₀) * (1 / 8 : ℝ) ^ n := by
      intro n
      dsimp only [Γ, δ]
      have h8 : (2 : ℝ) ^ n * (1 / 16 : ℝ) ^ n = (1 / 8 : ℝ) ^ n := by
        rw [← mul_pow]; norm_num
      calc ν * ((2 : ℝ) ^ n * Γ₀) * ((1 / 16 : ℝ) ^ n * δ₀)
          = (ν * Γ₀ * δ₀) * ((2 : ℝ) ^ n * (1 / 16 : ℝ) ^ n) := by ring
        _ = (ν * Γ₀ * δ₀) * (1 / 8 : ℝ) ^ n := by rw [h8]
    have hsum_D : Summable (fun n : ℕ => ν * Γ n * δ n) := by
      rw [funext hD_eq]
      exact (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _
    have hbkm : ∀ N : ℕ, (∑ n ∈ Finset.range N, ω n * Δt n) = (c_t / Real.pi) * (N : ℝ) := by
      intro N
      have hterm : ∀ n : ℕ, ω n * Δt n = c_t / Real.pi := by
        intro n
        rw [hω_eq n, hΔt_eq n]
        have h1 : (512 : ℝ) ^ n * (1 / 512 : ℝ) ^ n = 1 := by
          rw [← mul_pow]; norm_num
        calc (Γ₀ / (Real.pi * δ₀ ^ 2)) * (512 : ℝ) ^ n * ((c_t * δ₀ ^ 2 / Γ₀) * (1 / 512 : ℝ) ^ n)
            = ((Γ₀ / (Real.pi * δ₀ ^ 2)) * (c_t * δ₀ ^ 2 / Γ₀)) * ((512 : ℝ) ^ n * (1 / 512 : ℝ) ^ n) := by ring
          _ = c_t / Real.pi := by rw [h1, mul_one]; field_simp [hΓne, hδne, ne_of_gt Real.pi_pos]
      have hsum : (∑ n ∈ Finset.range N, ω n * Δt n) = ∑ _n ∈ Finset.range N, (c_t / Real.pi) :=
        Finset.sum_congr rfl fun n _ => hterm n
      rw [hsum, Finset.sum_const, Finset.card_range, nsmul_eq_mul]; ring
    have hbkm_top : Tendsto (fun N : ℕ => ∑ n ∈ Finset.range N, ω n * Δt n) atTop atTop := by
      rw [funext hbkm]
      exact tendsto_natCast_atTop_atTop.const_mul_atTop (div_pos hct Real.pi_pos)
    exact ⟨hRe_top, hω_top, hΔt_eq, hsum_dt, hE_eq, hsum_E, hD_eq, hsum_D, hbkm, hbkm_top⟩

/-- **Theorem 85 (Exact Stretched-Tube Viscous Memory Quenching PDE, Coupled 2D/3D
Dissipation-Surge Quenching Criterion, and Multi-Generation Escape-Hatch Dichotomy).**
Establishes:
- **(a)** Exact `HasDerivAt` 3D cylindrical stretched-tube Navier–Stokes PDE certification for
  both Burgers–Lundgren Gaussian vorticity `ω_s(ρ, t)` and circulation `Γ(ρ, t)`, exact
  closed-form core variance `v(t)`, Act I amplification & peak condition, necessity of strain
  reversal (`lam_s ≥ 0`), universal stretch-then-compress viscous memory quenching
  (`ω_max(t_*) < ω_ctrl(t_*)`), explicit elementary Act I → Act II witness
  `E(t) = (1 + β t) exp(-κ t)`, and time-reversed compress-then-stretch counterexample
  proving stretch-first time-ordering is essential;
- **(b)** Exact coupled 2D-sheet + 3D-tube dissipation-surge quenching identity, post-turnover
  exponential floor `(E_s + E_3D) / E_2D ≤ (1 - η) + η exp(-(lam3 - lam2) t) < 1`, and combined
  core vorticity quench factor `(1 - η_rec) / κ_broad < 1`;
- **(c)** Multi-generation circulation-retention dichotomy: divergent relative circulation loss
  (`∑ η_n = ∞`, including uniform `η_n ≥ η_* > 0` with explicit generation bound and
  viscous-timescale `η_n ≥ c / Re_n`) forces finite-generation viscous arrest, paired with
  two explicit Leray-compatible adversarial escape-hatch witnesses (summable circulation loss
  `η_n = ε / (n + 2)²` and supercritical 3D circulation re-bundling `δ_n = 16⁻ⁿ δ₀, Γ_n = 2ⁿ Γ₀`). -/
theorem stretched_tube_viscous_memory_quenching_and_multigen_dichotomy :
    -- Part 85(a): Exact Burgers–Lundgren 3D NS PDE & universal viscous memory quenching
    (((∀ (Γ₀ ν ρ t : ℝ) (v lam_s : ℝ → ℝ),
        0 < v t → 0 < ρ → HasDerivAt v (4 * ν - lam_s t * v t) t →
        let vt : ℝ := v t
        let v' : ℝ := 4 * ν - lam_s t * vt
        let E : ℝ := Real.exp (-(ρ ^ 2) / vt)
        let ω_t : ℝ := (Γ₀ / (Real.pi * vt ^ 2)) * E * (ρ ^ 2 / vt - 1) * v'
        let ω_ρ_fn : ℝ → ℝ := fun r =>
          (Γ₀ / (Real.pi * vt)) * Real.exp (-(r ^ 2) / vt) * (-2 * r / vt)
        let ω_ρρ : ℝ := (Γ₀ / (Real.pi * vt)) * E * (4 * ρ ^ 2 / vt ^ 2 - 2 / vt)
        let Γ_t : ℝ := -(Γ₀ / (2 * Real.pi)) * E * (ρ ^ 2 * v' / vt ^ 2)
        let Γ_ρ_fn : ℝ → ℝ := fun r =>
          (Γ₀ / (2 * Real.pi)) * Real.exp (-(r ^ 2) / vt) * (2 * r / vt)
        let Γ_ρρ : ℝ := (Γ₀ / (2 * Real.pi)) * E * (2 / vt - 4 * ρ ^ 2 / vt ^ 2)
        HasDerivAt (fun s => blTubeOmega Γ₀ v ρ s) ω_t t ∧
        HasDerivAt (fun r => blTubeOmega Γ₀ v r t) (ω_ρ_fn ρ) ρ ∧
        HasDerivAt ω_ρ_fn ω_ρρ ρ ∧
        ω_t + (-(1 / 2 : ℝ) * lam_s t * ρ) * ω_ρ_fn ρ =
          lam_s t * blTubeOmega Γ₀ v ρ t + ν * (ω_ρρ + (1 / ρ) * ω_ρ_fn ρ) ∧
        HasDerivAt (fun s => blTubeGamma Γ₀ v ρ s) Γ_t t ∧
        HasDerivAt (fun r => blTubeGamma Γ₀ v r t) (Γ_ρ_fn ρ) ρ ∧
        HasDerivAt Γ_ρ_fn Γ_ρρ ρ ∧
        Γ_t + (-(1 / 2 : ℝ) * lam_s t * ρ) * Γ_ρ_fn ρ =
          ν * (Γ_ρρ - (1 / ρ) * Γ_ρ_fn ρ)) ∧
      (∀ (Γ₀ ν δ₀sq T : ℝ) (v lam_s Λ : ℝ → ℝ),
        0 < Γ₀ → 0 < ν → 0 < δ₀sq → 0 ≤ T →
        v 0 = δ₀sq → Λ 0 = 0 →
        (∀ s ∈ Set.Icc (0 : ℝ) T, HasDerivAt v (4 * ν - lam_s s * v s) s ∧ HasDerivAt Λ (lam_s s) s) →
        ContinuousOn lam_s (Set.Icc 0 T) →
        (∀ t ∈ Set.Icc (0 : ℝ) T,
          v t = Real.exp (-Λ t) * (δ₀sq + 4 * ν * ∫ s in (0 : ℝ)..t, Real.exp (Λ s)) ∧
          0 < v t ∧
          blTubeOmega Γ₀ v 0 t = Γ₀ / (Real.pi * v t)) ∧
        (4 * ν < lam_s 0 * δ₀sq →
          4 * ν - lam_s 0 * v 0 < 0 ∧
          ∃ dω₀ : ℝ, 0 < dω₀ ∧ HasDerivAt (fun s => blTubeOmega Γ₀ v 0 s) dω₀ 0) ∧
        (∀ t_pk ∈ Set.Icc (0 : ℝ) T,
          HasDerivAt (fun s => blTubeOmega Γ₀ v 0 s) 0 t_pk ↔ lam_s t_pk * v t_pk = 4 * ν) ∧
        (∀ t ∈ Set.Icc (0 : ℝ) T, (∀ s ∈ Set.Icc (0 : ℝ) t, 0 ≤ lam_s s) →
          v t ≤ δ₀sq + 4 * ν * t ∧
          Γ₀ / (Real.pi * (δ₀sq + 4 * ν * t)) ≤ blTubeOmega Γ₀ v 0 t)) ∧
      (∀ (Γ₀ ν δ₀sq t_star : ℝ) (Λ : ℝ → ℝ),
        0 < Γ₀ → 0 < ν → 0 < δ₀sq → 0 < t_star →
        ContinuousOn Λ (Set.Icc 0 t_star) →
        Λ t_star ≤ 0 →
        0 ≤ (∫ s in (0 : ℝ)..t_star, Λ s) →
        (∃ τ₀ ∈ Set.Icc (0 : ℝ) t_star, Λ τ₀ ≠ 0) →
        let v_star : ℝ :=
          Real.exp (-Λ t_star) * (δ₀sq + 4 * ν * ∫ s in (0 : ℝ)..t_star, Real.exp (Λ s))
        let v_ctrl : ℝ := δ₀sq + 4 * ν * t_star
        v_ctrl < δ₀sq + 4 * ν * (∫ s in (0 : ℝ)..t_star, Real.exp (Λ s)) ∧
        δ₀sq + 4 * ν * (∫ s in (0 : ℝ)..t_star, Real.exp (Λ s)) ≤ v_star ∧
        Γ₀ / (Real.pi * v_star) < Γ₀ / (Real.pi * v_ctrl))) ∧
      (∀ (β κ Γ₀ ν δ₀sq : ℝ), 0 < κ → κ < β → 0 < Γ₀ → 0 < ν → 0 < δ₀sq →
        4 * ν < (β - κ) * δ₀sq →
        let t_flip : ℝ := (β - κ) / (β * κ)
        let lam_s : ℝ → ℝ := fun t => β / (1 + β * t) - κ
        let v : ℝ → ℝ := fun t =>
          (1 / turnoverStretchE β κ t) * (δ₀sq + 4 * ν * turnoverStretchInt β κ t)
        0 < t_flip ∧
        (∀ t : ℝ, HasDerivAt (turnoverStretchInt β κ) (turnoverStretchE β κ t) t) ∧
        turnoverStretchInt β κ 0 = 0 ∧
        (∀ t : ℝ, 0 ≤ t → t < t_flip → 0 < lam_s t) ∧
        lam_s t_flip = 0 ∧
        (∀ t : ℝ, t_flip < t → lam_s t < 0) ∧
        v 0 = δ₀sq ∧
        (∀ t : ℝ, 0 ≤ t → HasDerivAt v (4 * ν - lam_s t * v t) t) ∧
        4 * ν - lam_s 0 * v 0 < 0 ∧
        (∃ t_star : ℝ, t_flip < t_star ∧
          turnoverStretchE β κ t_star = 1 ∧
          (∀ t : ℝ, 0 < t → turnoverStretchE β κ t = 1 → t = t_star) ∧
          (∀ t ∈ Set.Ioo (0 : ℝ) t_star, 1 < turnoverStretchE β κ t) ∧
          δ₀sq + 4 * ν * t_star < v t_star ∧
          blTubeOmega Γ₀ v 0 t_star < Γ₀ / (Real.pi * (δ₀sq + 4 * ν * t_star)) ∧
          let E_rev : ℝ → ℝ := fun t => Real.exp (κ * t) / (1 + β * t)
          let v_rev_star : ℝ :=
            (1 / E_rev t_star) * (δ₀sq + 4 * ν * ∫ s in (0 : ℝ)..t_star, E_rev s)
          E_rev 0 = 1 ∧
          E_rev t_star = 1 ∧
          (∀ t ∈ Set.Ioo (0 : ℝ) t_star, E_rev t < 1) ∧
          0 < v_rev_star ∧
          v_rev_star < δ₀sq + 4 * ν * t_star ∧
          Γ₀ / (Real.pi * (δ₀sq + 4 * ν * t_star)) < Γ₀ / (Real.pi * v_rev_star)))) ∧
    -- Part 85(b): Exact coupled 2D-sheet + 3D-tube dissipation-surge quenching criterion
    ((∀ (lam2 lam3 E₀ T : ℝ) (Es E3d T_tr : ℝ → ℝ),
        0 < lam2 → lam2 < lam3 → 0 < E₀ → 0 ≤ T →
        Es 0 + E3d 0 = E₀ →
        (∀ s ∈ Set.Icc (0 : ℝ) T,
          HasDerivAt Es (-T_tr s - lam2 * Es s) s ∧ HasDerivAt E3d (T_tr s - lam3 * E3d s) s) →
        let E2d : ℝ → ℝ := fun t => E₀ * Real.exp (-lam2 * t)
        (∀ t ∈ Set.Icc (0 : ℝ) T,
          (Es t + E3d t) / E2d t =
            1 - ((lam3 - lam2) / E₀) * ∫ s in (0 : ℝ)..t, Real.exp (lam2 * s) * E3d s) ∧
        (∀ η : ℝ, 0 < η → η ≤ 1 → E3d 0 = η * E₀ →
          ContinuousOn T_tr (Set.Icc 0 T) →
          (∀ s ∈ Set.Icc (0 : ℝ) T, 0 ≤ T_tr s) →
          (∀ s ∈ Set.Icc (0 : ℝ) T, η * E₀ * Real.exp (-lam3 * s) ≤ E3d s) ∧
          (∀ t ∈ Set.Icc (0 : ℝ) T,
            (Es t + E3d t) / E2d t ≤ (1 - η) + η * Real.exp (-(lam3 - lam2) * t)) ∧
          (∀ t ∈ Set.Ioc (0 : ℝ) T, (1 - η) + η * Real.exp (-(lam3 - lam2) * t) < 1))) ∧
      (∀ (Γ₀ v2d η_rec κ_broad : ℝ), 0 < Γ₀ → 0 < v2d → 0 < η_rec → η_rec < 1 → 1 ≤ κ_broad →
        (((1 - η_rec) * Γ₀) / (Real.pi * (κ_broad * v2d))) / (Γ₀ / (Real.pi * v2d)) =
          (1 - η_rec) / κ_broad ∧
        (1 - η_rec) / κ_broad < 1)) ∧
    -- Part 85(c): Multi-generation circulation-retention dichotomy & Clay escape-hatch witnesses
    ((∀ (Γ₀ ν c_γ : ℝ) (η Γ : ℕ → ℝ),
        0 < Γ₀ → 0 < ν → 0 < c_γ →
        (∀ n : ℕ, 0 ≤ η n ∧ η n < 1) →
        Γ 0 = Γ₀ →
        (∀ n : ℕ, Γ (n + 1) = (1 - η n) * Γ n) →
        (∀ n : ℕ, Γ n = Γ₀ * ∏ j ∈ Finset.range n, (1 - η j) ∧
          0 < Γ n ∧ Γ n ≤ Γ₀ * Real.exp (-(∑ j ∈ Finset.range n, η j))) ∧
        (∀ (n : ℕ) (δ : ℝ), 0 < δ →
          (4 * ν < (c_γ * Γ n / δ ^ 2) * δ ^ 2 ↔ 4 / c_γ < Γ n / ν)) ∧
        (Tendsto (fun n : ℕ => ∑ j ∈ Finset.range n, η j) atTop atTop →
          ∃ N_star : ℕ, ∀ n : ℕ, N_star ≤ n → Γ n / ν < 4 / c_γ) ∧
        (∀ η_star : ℝ, 0 < η_star → (∀ n : ℕ, η_star ≤ η n) →
          ∀ N : ℕ, Real.log ((Γ₀ / ν) / (4 / c_γ)) / η_star < (N : ℝ) →
          ∀ n : ℕ, N ≤ n → Γ n / ν < 4 / c_γ) ∧
        (∀ c : ℝ, 0 < c → (∀ n : ℕ, c / (Γ n / ν) ≤ η n) →
          ∃ N_star : ℕ, ∀ n : ℕ, N_star ≤ n → Γ n / ν < 4 / c_γ)) ∧
      (∀ (Γ₀ δ₀ ν c_γ c_t ρ ε : ℝ),
        0 < Γ₀ → 0 < δ₀ → 0 < ν → 0 < c_γ → 0 < c_t →
        0 < ρ → ρ < 1 → 4 * ν < c_γ * Γ₀ →
        0 < ε → ε < 1 - 4 * ν / (c_γ * Γ₀) →
        let η : ℕ → ℝ := fun n => ε / ((n : ℝ) + 2) ^ 2
        let Γ : ℕ → ℝ := fun n => Γ₀ * ∏ j ∈ Finset.range n, (1 - η j)
        let δ : ℕ → ℝ := fun n => ρ ^ n * δ₀
        let Δt : ℕ → ℝ := fun n => c_t * (δ n) ^ 2 / Γ n
        let ω : ℕ → ℝ := fun n => Γ n / (Real.pi * (δ n) ^ 2)
        Γ 0 = Γ₀ ∧
        (∀ n : ℕ, Γ (n + 1) = (1 - η n) * Γ n) ∧
        (∀ n : ℕ, Γ (n + 1) < Γ n) ∧
        (∀ n : ℕ, Γ₀ * (1 - ε) < Γ n ∧ 4 * ν < c_γ * Γ n) ∧
        Summable Δt ∧
        Tendsto ω atTop atTop ∧
        (∀ N : ℕ, (∑ n ∈ Finset.range N, ω n * Δt n) = (c_t / Real.pi) * (N : ℝ)) ∧
        Tendsto (fun N : ℕ => ∑ n ∈ Finset.range N, ω n * Δt n) atTop atTop ∧
        Summable (fun n : ℕ => (Γ n) ^ 2 * δ n) ∧
        Summable (fun n : ℕ => ν * Γ n * δ n)) ∧
      (∀ (Γ₀ δ₀ ν c_t : ℝ), 0 < Γ₀ → 0 < δ₀ → 0 < ν → 0 < c_t →
        let δ : ℕ → ℝ := fun n => (1 / 16 : ℝ) ^ n * δ₀
        let Γ : ℕ → ℝ := fun n => (2 : ℝ) ^ n * Γ₀
        let Re : ℕ → ℝ := fun n => Γ n / ν
        let Δt : ℕ → ℝ := fun n => c_t * (δ n) ^ 2 / Γ n
        let ω : ℕ → ℝ := fun n => Γ n / (Real.pi * (δ n) ^ 2)
        Tendsto Re atTop atTop ∧
        Tendsto ω atTop atTop ∧
        (∀ n : ℕ, Δt n = (c_t * δ₀ ^ 2 / Γ₀) * (1 / 512 : ℝ) ^ n) ∧
        Summable Δt ∧
        (∀ n : ℕ, (Γ n) ^ 2 * δ n = (Γ₀ ^ 2 * δ₀) * (1 / 4 : ℝ) ^ n) ∧
        Summable (fun n : ℕ => (Γ n) ^ 2 * δ n) ∧
        (∀ n : ℕ, ν * Γ n * δ n = (ν * Γ₀ * δ₀) * (1 / 8 : ℝ) ^ n) ∧
        Summable (fun n : ℕ => ν * Γ n * δ n) ∧
        (∀ N : ℕ, (∑ n ∈ Finset.range N, ω n * Δt n) = (c_t / Real.pi) * (N : ℝ)) ∧
        Tendsto (fun N : ℕ => ∑ n ∈ Finset.range N, ω n * Δt n) atTop atTop)) := by
  exact ⟨⟨thm85_part_a1, thm85_part_a2⟩, thm85_part_b, thm85_part_c⟩

end

end F02NavierStokes.ThreeDReconnectionFocusingAndQuenchingBarriers
