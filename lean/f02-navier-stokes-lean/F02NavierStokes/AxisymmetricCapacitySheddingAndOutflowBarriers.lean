import F02NavierStokes.NearAxisRadialPecletAndTwoScaleVise

/-!
# Module 31: Axisymmetric Capacity Bounds, Vortex-Ring Shedding Attractors, Anomalous Burgers-Wall Bleed, and One-Sided Outflow Barriers

Machine-checked Lean 4.35.0 formalization of **Theorems 69–75**, certifying the seven
analytical PDE theorems and exact obstructions from the `H3-NearAxis` frontier study:

1. **Theorem 69 (`azimuthal_dissipation_hardy_and_weighted_gamma_coercivity`):**
   - Exact azimuthal cylindrical dissipation identity
     `r ((u_θ')² + u_θ²/r²) = (Γ')²/r - d/dr(u_θ²)` (`Γ = r u_θ`), exact square-completion
     Hardy identity `(Γ')²/r - Γ²/r³ = (1/r)(Γ' - Γ/r)² + d/dr(Γ²/r²)`, integrated FTC
     versions with explicit boundary terms, and sharp Hardy constant `c = 1` witness.
   - Exact axisymmetric half-plane `H¹` identity `(v')² = r((u_r')² + u_r²/(4r²)) + ½ d/dr(u_r²)`
     for `v = r^(1/2) u_r`.
   - Exact weighted `L^p` `Γ`-evolution radial divergence identity (for `Γ > 0`, `p > 1`,
     and for even `p = 2k + 2` on signed `Γ`), exact geometric coefficient `α(2 - α)/p`,
     exact advection divergence cancellation & `α = 0` vanishing, and sharp Hardy coercivity
     lower bound `≥ (α(2p - α)/p²) r^(-1 - α) Γ^p` for all `0 < α < 2p`.
2. **Theorem 70 (`biharmonic_5d_full_z_cancellation_and_neyman_pearson_bathtub_cap`):**
   - Exact 5D biharmonic kernel `K(A, s) = (2 s² - A)/(A + s²)^(5/2)` antiderivative
     `F(s) = -s/(A + s²)^(3/2)`, exact full-`z` cancellation `∫_{-L}^L K → 0`, sign switch at
     `s_* = √(A/2)`, exact half-integral `2 ∫_{√(A/2)}^∞ K = 4/(3√3 A)`, normalized 5D
     inflow prefactor `1/(6√3)`, and non-logarithmic outer integral `∫_R^∞ R²/ρ³ dρ = 1/2`
     yielding `1/(12√3)`.
   - Exact Neyman–Pearson Lagrange-duality bathtub theorem with global maximum
     `φ_max = 8√10/125` at `y = √(3/2)`, non-asymptotic cap
     `Pe_r^(bih,in) ≤ (Re_Γ²/(12√3)) [ln_+(R D_θ/(16πν Γ₀²)) + 1]`, and exponential
     time-integrated active-shell bound `∫₀ᵀ e^(2 N_eff(t))/R(t) dt ≤ 8 e² E₀/(ν Γ₀²)`.
3. **Theorem 71 (`kelvin_lamb_capacity_bound_and_aspect_free_exponent_ceiling`):**
   - Exact radial logarithmic Dirichlet capacity `∫_ρ^{R_out} s (w'(s))² ds ≥ W² / ln(R_out/ρ)`
     with exact deficit square and equality attainment by `w_*(s) = W ln(R_out/s)/ln(R_out/ρ)`.
   - Time-integrated Kelvin–Lamb capacity inequalities for `Pe_r` and `Γ_core`, and
     aspect-ratio-free algebraic exponent ceiling `2p + c_R ≤ 1` reproducing Escape Hatch #1's
     triple point `(c_R, p) = (1/3, 1/3)` under `p = 1 - 2 c_R`.
4. **Theorem 72 (`lundgren_lamb_oseen_single_ring_shedding_global_attractor`):**
   - Exact `HasDerivAt`-verified stretched Lamb–Oseen core PDE solution
     `∂_t ω_θ - (Ṙ/(2R)) ρ ∂_ρ ω_θ - (Ṙ/R) ω_θ = ν (∂_{ρρ} ω_θ + (1/ρ) ∂_ρ ω_θ)` under
     `d/dt(R a²) = 4 ν R`, with conserved poloidal circulation `κ`.
   - Transit-time core broadening `R a² ≥ R_src a_src² + (4ν/(3M))(R³ - R_src³)`, Kirchhoff
     ellipse bound `1/(a + b) ≤ 1/(2√(ab))`, exact self-consistent bootstrap canceling
     `R_ring / R_src`, strict numerical bound `0 < C_LO < 16/25` (`3 C_LO²/(16π²) < 1/125`).
   - Exact closed-form global attractor ODE solution `u(R) = u₀ + (γ/3)(R^(3/2) - R₀^(3/2))`
     showing monotone convergence `Pe_r(R) → Pe_r^* = (3 C_LO²/(16π²))(κ/ν)²` from above and below.
5. **Theorem 73 (`upper_half_plane_poloidal_circulation_and_odd_swirl_cancellation`):**
   - Exact cylindrical `ω_θ` divergence identity `ω_θ'' + ω_θ'/r - ω_θ/r² = ∂_r((1/r) ∂_r(r ω_θ))`,
     near-axis limit `2 ω₁(0)`, advection divergence form, and finite-box / upper-half-plane
     poloidal circulation law.
   - Exact odd-in-`z` swirl cancellation (`Γ(r, 0) = 0`) and static two-radius 5D Poisson /
     biharmonic multipole decay bounds (`k = 3, 2, 1` inner-to-outer; `k = 2` outer-to-inner).
6. **Theorem 74 (`burgers_wall_anomalous_self_bleed_and_universal_arrest_peclet`):**
   - Exact `HasDerivAt`-verified 1D Burgers-wall Gaussian PDE solution, closed-form variance
     `σ(t)² → ν/γ_r`, and `ν`-independent equilibrium bleed rate `-γ_r`.
   - Exact 5D axis-pull operator conversion `Γ'' - Γ'/r = r²(u₁'' + (3/r) u₁')`, inward crest
     drift `-3ν/r_*`, axis-pull bleed `-6ν/r_*²`, and universal arrest equivalence
     `u̇_{1,max} = 0 ↔ β = 2 ↔ Pe_{r,core} = ½ [κ̃_r (r_{u₁}/δ_r)² + κ̃_z (r_{u₁}/δ_z)²]`.
   - Exact coupled Stage I/II autonomous ODE attracting fixed point `(y_*, β_*)` with
     `β_* = 2(c_γ - 1)`, algebraic turnover exponents `p_r = 1/(c_γ - 1)`, `p_{u₁} = 2 p_r - 1`,
     and super-self-similar bleed onset vs. parabolically self-similar local turnover dichotomy.
7. **Theorem 75 (`one_sided_outflow_log_weighted_closure_and_theta_invariance_obstruction`):**
   - Exact one-sided outflow log-weighted 5D radial identity for `w(r) = (-ln r)^(-α)`, exact
     Hardy-completed global positivity for `0 < α ≤ 1`, stabilizing inflow advection commutator,
     and strict positivity whenever one-sided outflow `r u_r^+ / ν < 2`.
   - Exact leading-order `O((-ln r)^(β - 1)/r³)` cancellation and strict coercivity in
     log-weighted swirl dissipation for all `β ≥ 0`.
   - Exact `θ`-invariance obstruction proving Gronwall power `2` on `D_θ(t)` for all
     `θ ∈ (0, 1]`, and exact De Giorgi–Nash–Moser exponential-Harnack oscillation-sum ceiling
     `M ≤ (c⁻¹ ln(K / (q ln K)))^(1/κ)` plus super-threshold summability failure.

Zero `sorry`, zero custom axioms, `-DautoImplicit=false`.
-/

namespace F02NavierStokes.AxisymmetricCapacitySheddingAndOutflowBarriers

open scoped BigOperators
open MeasureTheory
open Filter

noncomputable section

-- ============================================================================
-- Section 0: Core Definitions & Elementary Calculus Helpers
-- ============================================================================

/-- 5D biharmonic axial kernel `K(A, s) = (2 s² - A) / (A + s²)^(5/2)`. -/
def biharmonicKernel5D (A s : ℝ) : ℝ :=
  (2 * s ^ 2 - A) / (A + s ^ 2) ^ (5 / 2 : ℝ)

/-- Exact antiderivative `F(A, s) = -s / (A + s²)^(3/2)` of `biharmonicKernel5D A`. -/
def biharmonicAntideriv5D (A s : ℝ) : ℝ :=
  -(s / (A + s ^ 2) ^ (3 / 2 : ℝ))

/-- Positive part of natural logarithm `ln_+(u) = max(0, ln u)`. -/
def logPos (u : ℝ) : ℝ :=
  max 0 (Real.log u)

/-- Exact radial logarithmic capacity minimizer `w_*(s) = W ln(R_out / s) / ln(R_out / ρ)`. -/
def logCapacityProfile (ρ R_out W s : ℝ) : ℝ :=
  W * (Real.log (R_out / s) / Real.log (R_out / ρ))

/-- Stretched axisymmetric Lundgren–Lamb–Oseen vorticity profile
`ω_θ(ρ, t) = (κ / (π v(t))) exp(-ρ² / v(t))` where `v(t) = a(t)²`. -/
def lundgrenOmegaTheta (κ : ℝ) (v : ℝ → ℝ) (ρ t : ℝ) : ℝ :=
  (κ / (Real.pi * v t)) * Real.exp (-(ρ ^ 2 / v t))

/-- Exact Lamb–Oseen azimuthal velocity profile `f_LO(x) = (1 - exp(-x²)) / x`. -/
def lambOseenProfile (x : ℝ) : ℝ :=
  (1 - Real.exp (-(x ^ 2))) / x

/-- Exact Lamb–Oseen peak constant `C_LO = sup_{x > 0} (1 - exp(-x²)) / x`. -/
def lambOseenPeakConst : ℝ :=
  sSup (Set.range (fun x : ℝ => if 0 < x then lambOseenProfile x else 0))

/-- Closed-form self-driven expanding-ring variable
`u(R) = √R₀ a₀ + (γ / 3) (R^(3/2) - R₀^(3/2))` solving `d/dR(u²) = γ R^(1/2) u`. -/
def expandingRingU (γ R₀ a₀ R : ℝ) : ℝ :=
  Real.sqrt R₀ * a₀ + (γ / 3) * (R ^ (3 / 2 : ℝ) - R₀ ^ (3 / 2 : ℝ))

/-- Closed-form self-driven expanding-ring core radius `a(R) = u(R) / √R`. -/
def expandingRingA (γ R₀ a₀ R : ℝ) : ℝ :=
  expandingRingU γ R₀ a₀ R / Real.sqrt R

/-- 1D Burgers-wall Gaussian variance `σ(t)² = ν/γ_r + (σ₀² - ν/γ_r) exp(-2 γ_r t)`. -/
def burgersWallVar (γ_r ν σ₀ t : ℝ) : ℝ :=
  ν / γ_r + (σ₀ ^ 2 - ν / γ_r) * Real.exp (-(2 * γ_r * t))

/-- 1D Burgers-wall Gaussian amplitude `A(t) = A₀ (σ₀ / √(σ(t)²)) exp(-γ_r t)`. -/
def burgersWallAmp (γ_r ν σ₀ A₀ t : ℝ) : ℝ :=
  A₀ * (σ₀ / Real.sqrt (burgersWallVar γ_r ν σ₀ t)) * Real.exp (-(γ_r * t))

/-- 1D Burgers-wall Gaussian profile `f(x, t) = A(t) exp(-x² / (2 σ(t)²))`. -/
def burgersWallGaussian (γ_r ν σ₀ A₀ x t : ℝ) : ℝ :=
  burgersWallAmp γ_r ν σ₀ A₀ t * Real.exp (-(x ^ 2 / (2 * burgersWallVar γ_r ν σ₀ t)))

/-- Logarithmic weight `w_α(r) = (-ln r)^(-α)` on `0 < r < 1`. -/
def logNegWeight (α r : ℝ) : ℝ :=
  (-Real.log r) ^ (-α)

/-- Logarithmic swirl weight `Φ_β(r) = (-ln r)^β` on `0 < r < 1`. -/
def logSwirlWeight (β r : ℝ) : ℝ :=
  (-Real.log r) ^ β

private lemma hasDerivAt_comp_log' {f : ℝ → ℝ} {f' x : ℝ}
    (hf : HasDerivAt f f' x) (hpos : 0 < f x) :
    HasDerivAt (fun s => Real.log (f s)) (f' / f x) x := by
  have h := (F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_log_pos hpos).comp x hf
  refine h.congr_deriv ?_
  rw [div_eq_inv_mul]

private lemma hasDerivAt_comp_rpow' {f : ℝ → ℝ} {f' x p : ℝ}
    (hf : HasDerivAt f f' x) (hpos : 0 < f x) :
    HasDerivAt (fun s => (f s) ^ p) (p * (f x) ^ (p - 1) * f') x := by
  have h := (F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_rpow_const_pos (p := p) hpos).comp x hf
  simpa only [Function.comp_def] using h

private lemma hasDerivAt_sqrt_pos' {x : ℝ} (hx : 0 < x) :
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

private lemma hasDerivAt_comp_sqrt' {f : ℝ → ℝ} {f' x : ℝ}
    (hf : HasDerivAt f f' x) (hpos : 0 < f x) :
    HasDerivAt (fun s => Real.sqrt (f s)) (f' / (2 * Real.sqrt (f x))) x := by
  have h := (hasDerivAt_sqrt_pos' hpos).comp x hf
  refine h.congr_deriv ?_
  ring

private lemma hasDerivAt_comp_exp' {f : ℝ → ℝ} {f' x : ℝ}
    (hf : HasDerivAt f f' x) :
    HasDerivAt (fun s => Real.exp (f s)) (Real.exp (f x) * f') x := by
  simpa only [Function.comp_def] using (Real.hasDerivAt_exp (f x)).comp x hf

private lemma rpow_three_halves_eq {x : ℝ} (hx : 0 ≤ x) :
    x ^ (3 / 2 : ℝ) = x * Real.sqrt x := by
  have h32 : (3 / 2 : ℝ) = (1 : ℝ) + (1 / 2 : ℝ) := by norm_num
  by_cases hx0 : x = 0
  · subst hx0
    rw [Real.zero_rpow (by norm_num), zero_mul]
  · have hxp : 0 < x := lt_of_le_of_ne hx (Ne.symm hx0)
    rw [h32, Real.rpow_add hxp, Real.rpow_one, ← Real.sqrt_eq_rpow]

private lemma rpow_five_halves_eq {x : ℝ} (hx : 0 ≤ x) :
    x ^ (5 / 2 : ℝ) = x ^ 2 * Real.sqrt x := by
  have h52 : (5 / 2 : ℝ) = (2 : ℝ) + (1 / 2 : ℝ) := by norm_num
  by_cases hx0 : x = 0
  · subst hx0
    rw [Real.zero_rpow (by norm_num)]
    simp
  · have hxp : 0 < x := lt_of_le_of_ne hx (Ne.symm hx0)
    rw [h52, Real.rpow_add hxp, Real.rpow_two, ← Real.sqrt_eq_rpow]

private lemma nonneg_of_hasDerivAt_nonneg {f f' : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b)
    (hfa : 0 ≤ f a) (hd : ∀ x ∈ Set.uIcc a b, HasDerivAt f (f' x) x)
    (hc : ContinuousOn f' (Set.Icc a b)) (hnn : ∀ x ∈ Set.Icc a b, 0 ≤ f' x) : 0 ≤ f b := by
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt hd
    (hc.intervalIntegrable_of_Icc (μ := volume) hab)
  have hge : 0 ≤ ∫ y in a..b, f' y := intervalIntegral.integral_nonneg hab hnn
  linarith only [hftc, hge, hfa]

private lemma pi_gt_314 : (314 / 100 : ℝ) < Real.pi := by
  -- 5-step Taylor tower: sin x ≤ x - x^3/6 + x^5/120 for all x ≥ 0
  have hf1 : ∀ x : ℝ, 0 ≤ x → 0 ≤ x - Real.sin x := fun x hx =>
    nonneg_of_hasDerivAt_nonneg (f := fun t : ℝ => t - Real.sin t)
      (f' := fun t : ℝ => 1 - Real.cos t) hx (by simp)
      (fun t _ => (hasDerivAt_id' t).sub (Real.hasDerivAt_sin t))
      (continuousOn_const.sub Real.continuous_cos.continuousOn)
      (fun t _ => by linarith only [Real.cos_le_one t])
  have hf2 : ∀ x : ℝ, 0 ≤ x → 0 ≤ Real.cos x - (1 - x ^ 2 / 2) := fun x hx =>
    nonneg_of_hasDerivAt_nonneg (f := fun t : ℝ => Real.cos t - (1 - t ^ 2 / 2))
      (f' := fun t : ℝ => t - Real.sin t) hx (by simp)
      (fun t _ => by
        have hd := (Real.hasDerivAt_cos t).sub
          ((hasDerivAt_const t (1 : ℝ)).sub (((hasDerivAt_id' t).pow 2).div_const 2))
        refine hd.congr_deriv ?_; ring)
      (continuousOn_id.sub Real.continuous_sin.continuousOn)
      (fun t ht => hf1 t ht.1)
  have hf3 : ∀ x : ℝ, 0 ≤ x → 0 ≤ Real.sin x - (x - x ^ 3 / 6) := fun x hx =>
    nonneg_of_hasDerivAt_nonneg (f := fun t : ℝ => Real.sin t - (t - t ^ 3 / 6))
      (f' := fun t : ℝ => Real.cos t - (1 - t ^ 2 / 2)) hx (by simp)
      (fun t _ => by
        have hd := (Real.hasDerivAt_sin t).sub
          ((hasDerivAt_id' t).sub (((hasDerivAt_id' t).pow 3).div_const 6))
        refine hd.congr_deriv ?_; ring)
      (Real.continuous_cos.continuousOn.sub
        (continuousOn_const.sub ((continuousOn_id.pow 2).div_const 2)))
      (fun t ht => hf2 t ht.1)
  have hf4 : ∀ x : ℝ, 0 ≤ x → 0 ≤ (1 - x ^ 2 / 2 + x ^ 4 / 24) - Real.cos x := fun x hx =>
    nonneg_of_hasDerivAt_nonneg (f := fun t : ℝ => (1 - t ^ 2 / 2 + t ^ 4 / 24) - Real.cos t)
      (f' := fun t : ℝ => Real.sin t - (t - t ^ 3 / 6)) hx (by simp)
      (fun t _ => by
        have hd := (((hasDerivAt_const t (1 : ℝ)).sub (((hasDerivAt_id' t).pow 2).div_const 2)).add
          (((hasDerivAt_id' t).pow 4).div_const 24)).sub (Real.hasDerivAt_cos t)
        refine hd.congr_deriv ?_; ring)
      (Real.continuous_sin.continuousOn.sub
        (continuousOn_id.sub ((continuousOn_id.pow 3).div_const 6)))
      (fun t ht => hf3 t ht.1)
  have hf5 : ∀ x : ℝ, 0 ≤ x → Real.sin x ≤ x - x ^ 3 / 6 + x ^ 5 / 120 := fun x hx => by
    have h := nonneg_of_hasDerivAt_nonneg
      (f := fun t : ℝ => (t - t ^ 3 / 6 + t ^ 5 / 120) - Real.sin t)
      (f' := fun t : ℝ => (1 - t ^ 2 / 2 + t ^ 4 / 24) - Real.cos t) hx (by simp)
      (fun t _ => by
        have hd := (((hasDerivAt_id' t).sub (((hasDerivAt_id' t).pow 3).div_const 6)).add
          (((hasDerivAt_id' t).pow 5).div_const 120)).sub (Real.hasDerivAt_sin t)
        refine hd.congr_deriv ?_; ring)
      (((continuousOn_const.sub ((continuousOn_id.pow 2).div_const 2)).add
        ((continuousOn_id.pow 4).div_const 24)).sub Real.continuous_cos.continuousOn)
      (fun t ht => hf4 t ht.1)
    linarith only [h]
  -- Evaluate at x₀ = 3.14 / 6 = 157 / 300 ∈ [0, π/2]
  have hsin_lt : Real.sin (157 / 300 : ℝ) < Real.sin (Real.pi / 6) := by
    have h1 := hf5 (157 / 300 : ℝ) (by norm_num)
    rw [Real.sin_pi_div_six]
    have hnum : (157 / 300 : ℝ) - (157 / 300) ^ 3 / 6 + (157 / 300) ^ 5 / 120 < 1 / 2 := by norm_num
    linarith only [h1, hnum]
  by_contra hle
  push Not at hle
  have h2le : (2 : ℝ) ≤ Real.pi := Real.two_le_pi
  have hmem1 : Real.pi / 6 ∈ Set.Icc (-(Real.pi / 2)) (Real.pi / 2) := by constructor <;> linarith only [h2le]
  have hmem2 : (157 / 300 : ℝ) ∈ Set.Icc (-(Real.pi / 2)) (Real.pi / 2) := by constructor <;> linarith only [h2le]
  have hmono : Real.sin (Real.pi / 6) ≤ Real.sin (157 / 300 : ℝ) :=
    Real.strictMonoOn_sin.monotoneOn hmem1 hmem2 (by linarith only [hle])
  linarith only [hsin_lt, hmono]

-- ============================================================================
-- Section 1: Theorem 69 — Azimuthal Dissipation, Hardy Identity & Weighted L^p Coercivity
-- ============================================================================

/-- **Theorem 69 (Azimuthal Cylindrical Dissipation, Sharp Hardy Constant `c = 1`,
Axisymmetric `r^(1/2) u_r` Identity, and Weighted `L^p` `Γ`-Evolution Coercivity):**
1. **Azimuthal cylindrical identity & sharp Hardy inequality (`HasDerivAt` / FTC):**
   - Pointwise (`r > 0`, `Γ(r) = r u_θ(r)`):
     `r ((u_θ')² + u_θ²/r²) = (Γ')²/r - d/dr(u_θ²)` and
     `(Γ')²/r - Γ²/r³ = (1/r)(Γ' - Γ/r)² + d/dr(Γ²/r²)`.
   - Integrated on `[a, b] ⊂ (0, ∞)` with explicit boundary terms; when `u_θ(a) = u_θ(b) = 0`
     and `ν ≥ 0`, `2πν ∫_a^b r ((u_θ')² + u_θ²/r²) dr = 2πν ∫_a^b (Γ')²/r dr ≥ 2πν ∫_a^b Γ²/r³ dr`.
   - Sharpness of `c = 1`: for every `a > 0` and `L > 0` (`b = a exp L`), the explicit `C¹`
     test profile `Γ_L(r) = r sin(π ln(r/a) / L)` vanishes at `a` and `b` and satisfies
     `∫_a^b (Γ_L')²/r dr = (1 + π²/L²) ∫_a^b Γ_L²/r³ dr` with `∫_a^b Γ_L²/r³ dr = L/2 > 0`,
     forcing any universal Hardy constant `c` to satisfy `c ≤ 1`.
2. **Exact axisymmetric half-plane `H¹` identity for `v(r) = √r · u_r(r)` (`HasDerivAt` / FTC):**
   `(v')² = r ((u_r')² + u_r²/(4r²)) + ½ d/dr(u_r²)` pointwise on `r > 0`, and integrated on
   `[a, b] ⊂ (0, ∞)` with boundary term `½ (u_r(b)² - u_r(a)²)`.
3. **Weighted `L^p` `Γ`-evolution radial divergence identity & sharp Hardy coercivity:**
   - For all `p > 1`, `α ∈ ℝ`, `r > 0`, `Γ(r) > 0`:
     exact viscous divergence identity for `r^(1-α) Γ^(p-1) (Γ'' - Γ'/r)` with exact geometric
     coefficient `α(2 - α)/p` on `r^(-1-α) Γ^p`; exact square-completion Hardy identity
     yielding lower bound `(α(2p - α)/p²) r^(-1-α) Γ^p` (strictly positive for all `0 < α < 2p`);
     exact divergence-free advection identity with bulk term `(α/p) r^(-α) u_r Γ^p`; and exact
     vanishing of both geometric and advection bulk terms at `α = 0`.
   - For all even integers `p = 2k + 2` (`k : ℕ`), the identical viscous divergence and
     square-completion Hardy coercivity identities hold for arbitrary **signed** `Γ : ℝ → ℝ`
     without any positivity hypothesis on `Γ`. -/
theorem azimuthal_dissipation_hardy_and_weighted_gamma_coercivity :
    -- Part (a1): Pointwise azimuthal cylindrical identity & square-completion Hardy identity
    (∀ (u_θ : ℝ → ℝ) (r u_θ' : ℝ), 0 < r → HasDerivAt u_θ u_θ' r →
      let Γ : ℝ → ℝ := fun s => s * u_θ s
      let Γ' : ℝ := u_θ r + r * u_θ'
      HasDerivAt Γ Γ' r ∧
      HasDerivAt (fun s => (u_θ s) ^ 2) (2 * u_θ r * u_θ') r ∧
      r * (u_θ' ^ 2 + (u_θ r) ^ 2 / r ^ 2) = Γ' ^ 2 / r - (2 * u_θ r * u_θ') ∧
      HasDerivAt (fun s => (Γ s) ^ 2 / s ^ 2)
        (2 * Γ r * Γ' / r ^ 2 - 2 * (Γ r) ^ 2 / r ^ 3) r ∧
      Γ' ^ 2 / r - (Γ r) ^ 2 / r ^ 3 =
        (1 / r) * (Γ' - Γ r / r) ^ 2 + (2 * Γ r * Γ' / r ^ 2 - 2 * (Γ r) ^ 2 / r ^ 3)) ∧
    -- Part (a2): Integrated FTC identities with explicit boundary terms & sharp Hardy bound
    (∀ (u_θ u_θ' : ℝ → ℝ) (a b ν : ℝ), 0 < a → a ≤ b → 0 ≤ ν →
      (∀ r ∈ Set.uIcc a b, HasDerivAt u_θ (u_θ' r) r) →
      ContinuousOn u_θ' (Set.Icc a b) →
      let Γ : ℝ → ℝ := fun s => s * u_θ s
      let Γ' : ℝ → ℝ := fun s => u_θ s + s * u_θ' s
      (∫ r in a..b, r * ((u_θ' r) ^ 2 + (u_θ r) ^ 2 / r ^ 2)) =
        (∫ r in a..b, (Γ' r) ^ 2 / r) - ((u_θ b) ^ 2 - (u_θ a) ^ 2) ∧
      (∫ r in a..b, (Γ' r) ^ 2 / r) - (∫ r in a..b, (Γ r) ^ 2 / r ^ 3) =
        (∫ r in a..b, (1 / r) * (Γ' r - Γ r / r) ^ 2) +
          ((Γ b) ^ 2 / b ^ 2 - (Γ a) ^ 2 / a ^ 2) ∧
      (u_θ a = 0 → u_θ b = 0 →
        2 * Real.pi * ν * (∫ r in a..b, r * ((u_θ' r) ^ 2 + (u_θ r) ^ 2 / r ^ 2)) =
          2 * Real.pi * ν * (∫ r in a..b, (Γ' r) ^ 2 / r) ∧
        2 * Real.pi * ν * (∫ r in a..b, (Γ r) ^ 2 / r ^ 3) ≤
          2 * Real.pi * ν * (∫ r in a..b, (Γ' r) ^ 2 / r))) ∧
    -- Part (a3): Exact sharpness of Hardy constant c = 1 via Γ_L(r) = r sin(π ln(r/a) / L)
    (∀ (a L : ℝ), 0 < a → 0 < L →
      let b : ℝ := a * Real.exp L
      let Γ_L : ℝ → ℝ := fun r => r * Real.sin (Real.pi * Real.log (r / a) / L)
      let Γ_L' : ℝ → ℝ := fun r =>
        Real.sin (Real.pi * Real.log (r / a) / L) +
          (Real.pi / L) * Real.cos (Real.pi * Real.log (r / a) / L)
      a < b ∧ Γ_L a = 0 ∧ Γ_L b = 0 ∧
      (∀ r ∈ Set.uIcc a b, HasDerivAt Γ_L (Γ_L' r) r) ∧
      (∫ r in a..b, (Γ_L r) ^ 2 / r ^ 3) = L / 2 ∧
      (∫ r in a..b, (Γ_L' r) ^ 2 / r) = (1 + Real.pi ^ 2 / L ^ 2) * (L / 2)) ∧
    -- Part (b): Exact axisymmetric half-plane H¹ identity for v = √r · u_r
    (∀ (u_r u_r' : ℝ → ℝ) (a b : ℝ), 0 < a → a ≤ b →
      (∀ r ∈ Set.uIcc a b, HasDerivAt u_r (u_r' r) r) →
      ContinuousOn u_r' (Set.Icc a b) →
      let v : ℝ → ℝ := fun r => Real.sqrt r * u_r r
      let v' : ℝ → ℝ := fun r => u_r r / (2 * Real.sqrt r) + Real.sqrt r * u_r' r
      (∀ r ∈ Set.Icc a b,
        HasDerivAt v (v' r) r ∧
        HasDerivAt (fun s => (1 / 2 : ℝ) * (u_r s) ^ 2) (u_r r * u_r' r) r ∧
        (v' r) ^ 2 = r * ((u_r' r) ^ 2 + (u_r r) ^ 2 / (4 * r ^ 2)) + u_r r * u_r' r) ∧
      (∫ r in a..b, (v' r) ^ 2) =
        (∫ r in a..b, r * ((u_r' r) ^ 2 + (u_r r) ^ 2 / (4 * r ^ 2))) +
          (1 / 2 : ℝ) * ((u_r b) ^ 2 - (u_r a) ^ 2)) ∧
    -- Part (c1): Weighted L^p Γ-evolution radial divergence, advection, and sharp Hardy coercivity (Γ > 0, p > 1)
    (∀ (Γ Γ_r u_r Γ_ax u_z : ℝ → ℝ) (r z Γ' Γ'' u_r' Γ_z u_z' p α : ℝ),
      0 < r → 0 < Γ r → Γ_ax z = Γ r → 1 < p →
      HasDerivAt Γ Γ' r → Γ_r r = Γ' → HasDerivAt Γ_r Γ'' r →
      HasDerivAt u_r u_r' r →
      HasDerivAt Γ_ax Γ_z z → HasDerivAt u_z u_z' z →
      let viscFlux : ℝ → ℝ := fun s =>
        s ^ (1 - α) * (Γ s) ^ (p - 1) * Γ_r s - ((2 - α) / p) * s ^ (-α) * (Γ s) ^ p
      let viscFlux' : ℝ :=
        r ^ (1 - α) * (Γ r) ^ (p - 1) * (Γ'' - Γ' / r) +
          (p - 1) * r ^ (1 - α) * (Γ r) ^ (p - 2) * Γ' ^ 2 +
          (α * (2 - α) / p) * r ^ (-1 - α) * (Γ r) ^ p
      let hardyFlux : ℝ → ℝ := fun s =>
        (2 * α * (p - 1) / p ^ 2) * s ^ (-α) * (Γ s) ^ p
      let hardyFlux' : ℝ :=
        -(2 * α ^ 2 * (p - 1) / p ^ 2) * r ^ (-1 - α) * (Γ r) ^ p +
          (2 * α * (p - 1) / p) * r ^ (-α) * (Γ r) ^ (p - 1) * Γ'
      HasDerivAt viscFlux viscFlux' r ∧
      HasDerivAt hardyFlux hardyFlux' r ∧
      (p - 1) * r ^ (1 - α) * (Γ r) ^ (p - 2) * Γ' ^ 2 +
          (α * (2 - α) / p) * r ^ (-1 - α) * (Γ r) ^ p =
        (p - 1) * r ^ (1 - α) * (Γ r) ^ (p - 2) * (Γ' - (α / (p * r)) * Γ r) ^ 2 +
          (α * (2 * p - α) / p ^ 2) * r ^ (-1 - α) * (Γ r) ^ p + hardyFlux' ∧
      (0 < α → α < 2 * p →
        0 < α * (2 * p - α) / p ^ 2 ∧
        (α * (2 * p - α) / p ^ 2) * r ^ (-1 - α) * (Γ r) ^ p ≤
          (p - 1) * r ^ (1 - α) * (Γ r) ^ (p - 2) * (Γ' - (α / (p * r)) * Γ r) ^ 2 +
            (α * (2 * p - α) / p ^ 2) * r ^ (-1 - α) * (Γ r) ^ p) ∧
      -- Exact 2D axisymmetric advection divergence identity under u_r + r u_r' + r u_z' = 0
      (u_r r + r * u_r' + r * u_z' = 0 →
        let advRadFlux : ℝ → ℝ := fun s => (1 / p) * s ^ (1 - α) * u_r s * (Γ s) ^ p
        let advRadFlux' : ℝ :=
          r ^ (1 - α) * (u_r r * Γ') * (Γ r) ^ (p - 1) +
            (1 / p) * r ^ (-α) * (u_r r + r * u_r') * (Γ r) ^ p -
            (α / p) * r ^ (-α) * u_r r * (Γ r) ^ p
        let advAxFlux : ℝ → ℝ := fun s => (1 / p) * r ^ (1 - α) * u_z s * (Γ_ax s) ^ p
        let advAxFlux' : ℝ :=
          r ^ (1 - α) * (u_z z * Γ_z) * (Γ r) ^ (p - 1) +
            (1 / p) * r ^ (1 - α) * u_z' * (Γ r) ^ p
        HasDerivAt advRadFlux advRadFlux' r ∧
        HasDerivAt advAxFlux advAxFlux' z ∧
        r ^ (1 - α) * (u_r r * Γ' + u_z z * Γ_z) * (Γ r) ^ (p - 1) =
          advRadFlux' + advAxFlux' + (α / p) * r ^ (-α) * u_r r * (Γ r) ^ p) ∧
      -- At α = 0 both geometric viscous term and advection bulk term vanish identically
      (α = 0 → α * (2 - α) / p = 0 ∧ α / p = 0)) ∧
    -- Part (c2): Signed Γ weighted even-integer L^(2k+2) radial divergence & Hardy coercivity
    (∀ (k : ℕ) (Γ Γ_r : ℝ → ℝ) (r Γ' Γ'' α : ℝ),
      0 < r → HasDerivAt Γ Γ' r → Γ_r r = Γ' → HasDerivAt Γ_r Γ'' r →
      let p : ℝ := (2 * k + 2 : ℕ)
      let viscFlux : ℝ → ℝ := fun s =>
        s ^ (1 - α) * (Γ s) ^ (2 * k + 1) * Γ_r s - ((2 - α) / p) * s ^ (-α) * (Γ s) ^ (2 * k + 2)
      let viscFlux' : ℝ :=
        r ^ (1 - α) * (Γ r) ^ (2 * k + 1) * (Γ'' - Γ' / r) +
          (p - 1) * r ^ (1 - α) * (Γ r) ^ (2 * k) * Γ' ^ 2 +
          (α * (2 - α) / p) * r ^ (-1 - α) * (Γ r) ^ (2 * k + 2)
      let hardyFlux : ℝ → ℝ := fun s =>
        (2 * α * (p - 1) / p ^ 2) * s ^ (-α) * (Γ s) ^ (2 * k + 2)
      let hardyFlux' : ℝ :=
        -(2 * α ^ 2 * (p - 1) / p ^ 2) * r ^ (-1 - α) * (Γ r) ^ (2 * k + 2) +
          (2 * α * (p - 1) / p) * r ^ (-α) * (Γ r) ^ (2 * k + 1) * Γ'
      HasDerivAt viscFlux viscFlux' r ∧
      HasDerivAt hardyFlux hardyFlux' r ∧
      (p - 1) * r ^ (1 - α) * (Γ r) ^ (2 * k) * Γ' ^ 2 +
          (α * (2 - α) / p) * r ^ (-1 - α) * (Γ r) ^ (2 * k + 2) =
        (p - 1) * r ^ (1 - α) * (Γ r) ^ (2 * k) * (Γ' - (α / (p * r)) * Γ r) ^ 2 +
          (α * (2 * p - α) / p ^ 2) * r ^ (-1 - α) * (Γ r) ^ (2 * k + 2) + hardyFlux' ∧
      (0 < α → α < 2 * p →
        (α * (2 * p - α) / p ^ 2) * r ^ (-1 - α) * (Γ r) ^ (2 * k + 2) ≤
          (p - 1) * r ^ (1 - α) * (Γ r) ^ (2 * k) * (Γ' - (α / (p * r)) * Γ r) ^ 2 +
            (α * (2 * p - α) / p ^ 2) * r ^ (-1 - α) * (Γ r) ^ (2 * k + 2))) := by
  -- Reusable Part (a1) proof
  have h_a1 : ∀ (u_θ : ℝ → ℝ) (r u_θ' : ℝ), 0 < r → HasDerivAt u_θ u_θ' r →
      let Γ : ℝ → ℝ := fun s => s * u_θ s
      let Γ' : ℝ := u_θ r + r * u_θ'
      HasDerivAt Γ Γ' r ∧
      HasDerivAt (fun s => (u_θ s) ^ 2) (2 * u_θ r * u_θ') r ∧
      r * (u_θ' ^ 2 + (u_θ r) ^ 2 / r ^ 2) = Γ' ^ 2 / r - (2 * u_θ r * u_θ') ∧
      HasDerivAt (fun s => (Γ s) ^ 2 / s ^ 2)
        (2 * Γ r * Γ' / r ^ 2 - 2 * (Γ r) ^ 2 / r ^ 3) r ∧
      Γ' ^ 2 / r - (Γ r) ^ 2 / r ^ 3 =
        (1 / r) * (Γ' - Γ r / r) ^ 2 + (2 * Γ r * Γ' / r ^ 2 - 2 * (Γ r) ^ 2 / r ^ 3) := by
    intro u_θ r u_θ' hr hu
    have hrne : r ≠ 0 := ne_of_gt hr
    have hΓ : HasDerivAt (fun s => s * u_θ s) (u_θ r + r * u_θ') r := by
      have h := (hasDerivAt_id' r).mul hu
      refine h.congr_deriv ?_; ring
    have hu2 : HasDerivAt (fun s => (u_θ s) ^ 2) (2 * u_θ r * u_θ') r := by
      have h := hu.pow 2
      refine h.congr_deriv ?_; ring
    have hq : HasDerivAt (fun s => (s * u_θ s) ^ 2 / s ^ 2)
        (2 * (r * u_θ r) * (u_θ r + r * u_θ') / r ^ 2 - 2 * (r * u_θ r) ^ 2 / r ^ 3) r := by
      have hnum := hΓ.pow 2
      have hden := (hasDerivAt_id' r).pow 2
      have hd := hnum.fun_div hden (pow_ne_zero 2 hrne)
      refine hd.congr_deriv ?_
      simp only [Pi.pow_apply]
      field_simp [hrne]; ring
    refine ⟨hΓ, hu2, ?_, hq, ?_⟩
    · field_simp [hrne]; ring
    · field_simp [hrne]; ring
  refine ⟨h_a1, ?_, ?_, ?_, ?_, ?_⟩
  · -- Part (a2): Integrated FTC identities & Hardy inequality
    intro u_θ u_θ' a b ν ha hab hν hderiv hcont
    dsimp only
    have hcont_u : ContinuousOn u_θ (Set.Icc a b) := by
      intro r hr
      have hr' : r ∈ Set.uIcc a b := by rw [Set.uIcc_of_le hab]; exact hr
      exact (hderiv r hr').continuousAt.continuousWithinAt
    have hcont_id : ContinuousOn (fun r : ℝ => r) (Set.Icc a b) := continuousOn_id
    have hpos_on : ∀ r ∈ Set.Icc a b, 0 < r := fun r hr => lt_of_lt_of_le ha hr.1
    have hne_on : ∀ r ∈ Set.Icc a b, r ≠ 0 := fun r hr => ne_of_gt (hpos_on r hr)
    have hcont_Γ : ContinuousOn (fun r => r * u_θ r) (Set.Icc a b) := hcont_id.mul hcont_u
    have hcont_Γ' : ContinuousOn (fun r => u_θ r + r * u_θ' r) (Set.Icc a b) :=
      hcont_u.add (hcont_id.mul hcont)
    have hint_lhs : IntervalIntegrable
        (fun r => r * ((u_θ' r) ^ 2 + (u_θ r) ^ 2 / r ^ 2)) volume a b := by
      refine ContinuousOn.intervalIntegrable_of_Icc hab ?_
      refine hcont_id.mul ((hcont.pow 2).add ((hcont_u.pow 2).div (hcont_id.pow 2) ?_))
      intro r hr; exact pow_ne_zero 2 (hne_on r hr)
    have hint_Γ'2 : IntervalIntegrable (fun r => (u_θ r + r * u_θ' r) ^ 2 / r) volume a b :=
      ((hcont_Γ'.pow 2).div hcont_id hne_on).intervalIntegrable_of_Icc hab
    have hint_u2' : IntervalIntegrable (fun r => 2 * u_θ r * u_θ' r) volume a b :=
      ((continuousOn_const.mul hcont_u).mul hcont).intervalIntegrable_of_Icc hab
    have hint_Γ2 : IntervalIntegrable (fun r => (r * u_θ r) ^ 2 / r ^ 3) volume a b := by
      refine ContinuousOn.intervalIntegrable_of_Icc hab ?_
      refine (hcont_Γ.pow 2).div (hcont_id.pow 3) ?_
      intro r hr; exact pow_ne_zero 3 (hne_on r hr)
    have hint_sq : IntervalIntegrable
        (fun r => (1 / r) * (u_θ r + r * u_θ' r - r * u_θ r / r) ^ 2) volume a b := by
      refine ContinuousOn.intervalIntegrable_of_Icc hab ?_
      refine (continuousOn_const.div hcont_id hne_on).mul
        ((hcont_Γ'.sub (hcont_Γ.div hcont_id hne_on)).pow 2)
    have hint_bdry : IntervalIntegrable
        (fun r => 2 * (r * u_θ r) * (u_θ r + r * u_θ' r) / r ^ 2 -
          2 * (r * u_θ r) ^ 2 / r ^ 3) volume a b := by
      refine ContinuousOn.intervalIntegrable_of_Icc hab ?_
      refine (((continuousOn_const.mul hcont_Γ).mul hcont_Γ').div (hcont_id.pow 2)
        (fun r hr => pow_ne_zero 2 (hne_on r hr))).sub
        ((continuousOn_const.mul (hcont_Γ.pow 2)).div (hcont_id.pow 3)
          (fun r hr => pow_ne_zero 3 (hne_on r hr)))
    have hftc_u2 : (∫ r in a..b, 2 * u_θ r * u_θ' r) = (u_θ b) ^ 2 - (u_θ a) ^ 2 := by
      refine intervalIntegral.integral_eq_sub_of_hasDerivAt (f := fun s => (u_θ s) ^ 2) ?_ hint_u2'
      intro r hr
      have hr' : r ∈ Set.Icc a b := by rwa [Set.uIcc_of_le hab] at hr
      exact (h_a1 u_θ r (u_θ' r) (hpos_on r hr') (hderiv r hr)).2.1
    have hftc_bdry :
        (∫ r in a..b, 2 * (r * u_θ r) * (u_θ r + r * u_θ' r) / r ^ 2 -
          2 * (r * u_θ r) ^ 2 / r ^ 3) =
        (b * u_θ b) ^ 2 / b ^ 2 - (a * u_θ a) ^ 2 / a ^ 2 := by
      refine intervalIntegral.integral_eq_sub_of_hasDerivAt
        (f := fun s => (s * u_θ s) ^ 2 / s ^ 2) ?_ hint_bdry
      intro r hr
      have hr' : r ∈ Set.Icc a b := by rwa [Set.uIcc_of_le hab] at hr
      exact (h_a1 u_θ r (u_θ' r) (hpos_on r hr') (hderiv r hr)).2.2.2.1
    have heq1 : (∫ r in a..b, r * ((u_θ' r) ^ 2 + (u_θ r) ^ 2 / r ^ 2)) =
        (∫ r in a..b, (u_θ r + r * u_θ' r) ^ 2 / r) - ((u_θ b) ^ 2 - (u_θ a) ^ 2) := by
      rw [← hftc_u2, ← intervalIntegral.integral_sub hint_Γ'2 hint_u2']
      refine intervalIntegral.integral_congr fun r hr => ?_
      have hr' : r ∈ Set.Icc a b := by rwa [Set.uIcc_of_le hab] at hr
      exact (h_a1 u_θ r (u_θ' r) (hpos_on r hr') (hderiv r hr)).2.2.1
    have heq2 : (∫ r in a..b, (u_θ r + r * u_θ' r) ^ 2 / r) -
          (∫ r in a..b, (r * u_θ r) ^ 2 / r ^ 3) =
        (∫ r in a..b, (1 / r) * (u_θ r + r * u_θ' r - r * u_θ r / r) ^ 2) +
          ((b * u_θ b) ^ 2 / b ^ 2 - (a * u_θ a) ^ 2 / a ^ 2) := by
      rw [← hftc_bdry, ← intervalIntegral.integral_sub hint_Γ'2 hint_Γ2,
        ← intervalIntegral.integral_add hint_sq hint_bdry]
      refine intervalIntegral.integral_congr fun r hr => ?_
      have hr' : r ∈ Set.Icc a b := by rwa [Set.uIcc_of_le hab] at hr
      exact (h_a1 u_θ r (u_θ' r) (hpos_on r hr') (hderiv r hr)).2.2.2.2
    refine ⟨heq1, heq2, ?_⟩
    intro hua hub
    have hsq_nn : 0 ≤ ∫ r in a..b, (1 / r) * (u_θ r + r * u_θ' r - r * u_θ r / r) ^ 2 := by
      refine intervalIntegral.integral_nonneg hab fun r hr => ?_
      exact mul_nonneg (div_nonneg zero_le_one (le_of_lt (hpos_on r hr))) (sq_nonneg _)
    have hfac : 0 ≤ 2 * Real.pi * ν := by positivity
    rw [hua, hub] at heq1 heq2
    simp only [ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, sub_self, sub_zero,
      mul_zero, zero_div, add_zero] at heq1 heq2
    refine ⟨by rw [heq1], ?_⟩
    exact mul_le_mul_of_nonneg_left (by linarith only [heq2, hsq_nn]) hfac
  · -- Part (a3): Sharpness witness Γ_L(r) = r sin(π ln(r/a) / L)
    intro a L ha hL
    dsimp only
    have hb_gt : a < a * Real.exp L := by
      have hexp : 1 < Real.exp L := Real.one_lt_exp_iff.mpr hL
      nlinarith
    have hab : a ≤ a * Real.exp L := le_of_lt hb_gt
    have hane : a ≠ 0 := ne_of_gt ha
    have hLne : L ≠ 0 := ne_of_gt hL
    have hpine : Real.pi ≠ 0 := Real.pi_ne_zero
    have hΓa : a * Real.sin (Real.pi * Real.log (a / a) / L) = 0 := by
      rw [div_self hane, Real.log_one, mul_zero, zero_div, Real.sin_zero, mul_zero]
    have hΓb : a * Real.exp L * Real.sin (Real.pi * Real.log (a * Real.exp L / a) / L) = 0 := by
      rw [mul_div_cancel_left₀ _ hane, Real.log_exp, mul_div_cancel_right₀ _ hLne,
        Real.sin_pi, mul_zero]
    have hθ_deriv : ∀ r > 0,
        HasDerivAt (fun s => Real.pi * Real.log (s / a) / L) (Real.pi / (L * r)) r := by
      intro r hr
      have hd1 : HasDerivAt (fun s => s / a) (1 / a) r := (hasDerivAt_id' r).div_const a
      have hd2 : HasDerivAt (fun s => Real.log (s / a)) (1 / r) r := by
        refine (hasDerivAt_comp_log' hd1 (div_pos hr ha)).congr_deriv ?_
        field_simp [hane, ne_of_gt hr]
      refine ((hd2.const_mul Real.pi).div_const L).congr_deriv ?_
      field_simp [hLne, ne_of_gt hr]
    have hΓ_deriv : ∀ r ∈ Set.uIcc a (a * Real.exp L),
        HasDerivAt (fun s => s * Real.sin (Real.pi * Real.log (s / a) / L))
          (Real.sin (Real.pi * Real.log (r / a) / L) +
            Real.pi / L * Real.cos (Real.pi * Real.log (r / a) / L)) r := by
      intro r hr
      rw [Set.uIcc_of_le hab] at hr
      have hrpos : 0 < r := lt_of_lt_of_le ha hr.1
      have hsin : HasDerivAt (fun s => Real.sin (Real.pi * Real.log (s / a) / L))
          (Real.cos (Real.pi * Real.log (r / a) / L) * (Real.pi / (L * r))) r :=
        (Real.hasDerivAt_sin _).comp r (hθ_deriv r hrpos)
      refine ((hasDerivAt_id' r).mul hsin).congr_deriv ?_
      field_simp [hLne, ne_of_gt hrpos]
    -- Exact antiderivatives for sin²(θ)/r and cos²(θ)/r where θ(r) = π ln(r/a) / L
    have hI_sin : (∫ r in a..(a * Real.exp L),
        (r * Real.sin (Real.pi * Real.log (r / a) / L)) ^ 2 / r ^ 3) = L / 2 := by
      have hrew : Set.EqOn
          (fun r => (r * Real.sin (Real.pi * Real.log (r / a) / L)) ^ 2 / r ^ 3)
          (fun r => (Real.sin (Real.pi * Real.log (r / a) / L)) ^ 2 / r)
          (Set.uIcc a (a * Real.exp L)) := by
        intro r hr
        rw [Set.uIcc_of_le hab] at hr
        have hrne : r ≠ 0 := ne_of_gt (lt_of_lt_of_le ha hr.1)
        field_simp [hrne]
      rw [intervalIntegral.integral_congr hrew]
      let F : ℝ → ℝ := fun r =>
        (1 / 2 : ℝ) * Real.log (r / a) -
          (L / (4 * Real.pi)) * Real.sin (2 * (Real.pi * Real.log (r / a) / L))
      have hF : ∀ r ∈ Set.uIcc a (a * Real.exp L),
          HasDerivAt F ((Real.sin (Real.pi * Real.log (r / a) / L)) ^ 2 / r) r := by
        intro r hr
        rw [Set.uIcc_of_le hab] at hr
        have hrpos : 0 < r := lt_of_lt_of_le ha hr.1
        have hrne : r ≠ 0 := ne_of_gt hrpos
        have hd_log : HasDerivAt (fun s => Real.log (s / a)) (1 / r) r := by
          refine (hasDerivAt_comp_log' ((hasDerivAt_id' r).div_const a) (div_pos hrpos ha)).congr_deriv ?_
          field_simp [hane, hrne]
        have hd_sin2 : HasDerivAt
            (fun s => Real.sin (2 * (Real.pi * Real.log (s / a) / L)))
            (Real.cos (2 * (Real.pi * Real.log (r / a) / L)) * (2 * (Real.pi / (L * r)))) r :=
          (Real.hasDerivAt_sin _).comp r ((hθ_deriv r hrpos).const_mul 2)
        refine ((hd_log.const_mul (1 / 2)).sub (hd_sin2.const_mul (L / (4 * Real.pi)))).congr_deriv ?_
        have hcos2 : Real.cos (2 * (Real.pi * Real.log (r / a) / L)) =
            Real.cos (Real.pi * Real.log (r / a) / L) ^ 2 -
              Real.sin (Real.pi * Real.log (r / a) / L) ^ 2 := Real.cos_two_mul' _
        have hpyth : Real.sin (Real.pi * Real.log (r / a) / L) ^ 2 +
            Real.cos (Real.pi * Real.log (r / a) / L) ^ 2 = 1 := Real.sin_sq_add_cos_sq _
        rw [hcos2]
        field_simp [hpine, hLne, hrne]
        nlinarith [hpyth]
      have hcont_s : ContinuousOn
          (fun r => (Real.sin (Real.pi * Real.log (r / a) / L)) ^ 2 / r)
          (Set.Icc a (a * Real.exp L)) := by
        intro r hr
        have hrpos : 0 < r := lt_of_lt_of_le ha hr.1
        have hc0 : ContinuousAt (fun s : ℝ => s / a) r := continuousAt_id.div_const a
        have hc1 : ContinuousAt (fun s => Real.pi * Real.log (s / a) / L) r :=
          (continuousAt_const.mul (hc0.log (ne_of_gt (div_pos hrpos ha)))).div_const L
        exact (((Real.continuous_sin.continuousAt.comp hc1).pow 2).div
          continuousAt_id (ne_of_gt hrpos)).continuousWithinAt
      rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hF
        (hcont_s.intervalIntegrable_of_Icc hab)]
      dsimp only [F]
      simp only [mul_div_cancel_left₀ _ hane, Real.log_exp, div_self hane, Real.log_one,
        mul_div_cancel_right₀ _ hLne, Real.sin_two_mul, Real.sin_pi, mul_zero, zero_mul,
        zero_div, Real.sin_zero]
      ring
    have hI_full : (∫ r in a..(a * Real.exp L),
        (Real.sin (Real.pi * Real.log (r / a) / L) +
          Real.pi / L * Real.cos (Real.pi * Real.log (r / a) / L)) ^ 2 / r) =
        (1 + Real.pi ^ 2 / L ^ 2) * (L / 2) := by
      let G : ℝ → ℝ := fun r =>
        (1 + Real.pi ^ 2 / L ^ 2) * ((1 / 2 : ℝ) * Real.log (r / a)) +
          ((Real.pi ^ 2 / L ^ 2 - 1) * (L / (4 * Real.pi))) *
            Real.sin (2 * (Real.pi * Real.log (r / a) / L)) +
          (Real.sin (Real.pi * Real.log (r / a) / L)) ^ 2
      have hG : ∀ r ∈ Set.uIcc a (a * Real.exp L),
          HasDerivAt G
            ((Real.sin (Real.pi * Real.log (r / a) / L) +
              Real.pi / L * Real.cos (Real.pi * Real.log (r / a) / L)) ^ 2 / r) r := by
        intro r hr
        rw [Set.uIcc_of_le hab] at hr
        have hrpos : 0 < r := lt_of_lt_of_le ha hr.1
        have hrne : r ≠ 0 := ne_of_gt hrpos
        have hd_log : HasDerivAt (fun s => Real.log (s / a)) (1 / r) r := by
          refine (hasDerivAt_comp_log' ((hasDerivAt_id' r).div_const a) (div_pos hrpos ha)).congr_deriv ?_
          field_simp [hane, hrne]
        have hd_sin : HasDerivAt (fun s => Real.sin (Real.pi * Real.log (s / a) / L))
            (Real.cos (Real.pi * Real.log (r / a) / L) * (Real.pi / (L * r))) r :=
          (Real.hasDerivAt_sin _).comp r (hθ_deriv r hrpos)
        have hd_sin2 : HasDerivAt
            (fun s => Real.sin (2 * (Real.pi * Real.log (s / a) / L)))
            (Real.cos (2 * (Real.pi * Real.log (r / a) / L)) * (2 * (Real.pi / (L * r)))) r :=
          (Real.hasDerivAt_sin _).comp r ((hθ_deriv r hrpos).const_mul 2)
        have hdG := (((hd_log.const_mul (1 / 2)).const_mul (1 + Real.pi ^ 2 / L ^ 2)).add
          (hd_sin2.const_mul ((Real.pi ^ 2 / L ^ 2 - 1) * (L / (4 * Real.pi))))).add
          (hd_sin.pow 2)
        refine hdG.congr_deriv ?_
        have hcos2 : Real.cos (2 * (Real.pi * Real.log (r / a) / L)) =
            Real.cos (Real.pi * Real.log (r / a) / L) ^ 2 -
              Real.sin (Real.pi * Real.log (r / a) / L) ^ 2 := Real.cos_two_mul' _
        have hpyth : Real.sin (Real.pi * Real.log (r / a) / L) ^ 2 +
            Real.cos (Real.pi * Real.log (r / a) / L) ^ 2 = 1 := Real.sin_sq_add_cos_sq _
        rw [hcos2]
        field_simp [hpine, hLne, hrne]
        nlinarith [hpyth]
      have hcont_g : ContinuousOn
          (fun r => (Real.sin (Real.pi * Real.log (r / a) / L) +
            Real.pi / L * Real.cos (Real.pi * Real.log (r / a) / L)) ^ 2 / r)
          (Set.Icc a (a * Real.exp L)) := by
        intro r hr
        have hrpos : 0 < r := lt_of_lt_of_le ha hr.1
        have hc0 : ContinuousAt (fun s : ℝ => s / a) r := continuousAt_id.div_const a
        have hc1 : ContinuousAt (fun s => Real.pi * Real.log (s / a) / L) r :=
          (continuousAt_const.mul (hc0.log (ne_of_gt (div_pos hrpos ha)))).div_const L
        exact ((((Real.continuous_sin.continuousAt.comp hc1).add
          (continuousAt_const.mul (Real.continuous_cos.continuousAt.comp hc1))).pow 2).div
          continuousAt_id (ne_of_gt hrpos)).continuousWithinAt
      rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hG
        (hcont_g.intervalIntegrable_of_Icc hab)]
      dsimp only [G]
      simp only [mul_div_cancel_left₀ _ hane, Real.log_exp, div_self hane, Real.log_one,
        mul_div_cancel_right₀ _ hLne, Real.sin_two_mul, Real.sin_pi, mul_zero, zero_mul,
        zero_div, Real.sin_zero]
      ring
    exact ⟨hb_gt, hΓa, hΓb, hΓ_deriv, hI_sin, hI_full⟩
  · -- Part (b): Exact axisymmetric half-plane H¹ identity for v = √r · u_r
    intro u_r u_r' a b ha hab hderiv hcont
    dsimp only
    have hpos_on : ∀ r ∈ Set.Icc a b, 0 < r := fun r hr => lt_of_lt_of_le ha hr.1
    have hne_on : ∀ r ∈ Set.Icc a b, r ≠ 0 := fun r hr => ne_of_gt (hpos_on r hr)
    have hpt : ∀ r ∈ Set.Icc a b,
        HasDerivAt (fun s => Real.sqrt s * u_r s)
          (u_r r / (2 * Real.sqrt r) + Real.sqrt r * u_r' r) r ∧
        HasDerivAt (fun s => (1 / 2 : ℝ) * (u_r s) ^ 2) (u_r r * u_r' r) r ∧
        (u_r r / (2 * Real.sqrt r) + Real.sqrt r * u_r' r) ^ 2 =
          r * ((u_r' r) ^ 2 + (u_r r) ^ 2 / (4 * r ^ 2)) + u_r r * u_r' r := by
      intro r hr
      have hrpos : 0 < r := hpos_on r hr
      have hrne : r ≠ 0 := ne_of_gt hrpos
      have hsq : Real.sqrt r ^ 2 = r := Real.sq_sqrt (le_of_lt hrpos)
      have hsqne : Real.sqrt r ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hrpos)
      have hr' : r ∈ Set.uIcc a b := by rw [Set.uIcc_of_le hab]; exact hr
      have hu : HasDerivAt u_r (u_r' r) r := hderiv r hr'
      have hv : HasDerivAt (fun s => Real.sqrt s * u_r s)
          (u_r r / (2 * Real.sqrt r) + Real.sqrt r * u_r' r) r := by
        refine ((hasDerivAt_sqrt_pos' hrpos).mul hu).congr_deriv ?_
        field_simp [hsqne]
      have hu2 : HasDerivAt (fun s => (1 / 2 : ℝ) * (u_r s) ^ 2) (u_r r * u_r' r) r := by
        refine ((hu.pow 2).const_mul (1 / 2)).congr_deriv ?_; ring
      refine ⟨hv, hu2, ?_⟩
      field_simp [hsqne, hrne]
      rw [hsq]; ring
    refine ⟨hpt, ?_⟩
    have hcont_u : ContinuousOn u_r (Set.Icc a b) := by
      intro r hr
      have hr' : r ∈ Set.uIcc a b := by rw [Set.uIcc_of_le hab]; exact hr
      exact (hderiv r hr').continuousAt.continuousWithinAt
    have hcont_sq : ContinuousOn Real.sqrt (Set.Icc a b) := Real.continuous_sqrt.continuousOn
    have hint_rhs : IntervalIntegrable
        (fun r => r * ((u_r' r) ^ 2 + (u_r r) ^ 2 / (4 * r ^ 2))) volume a b := by
      refine ContinuousOn.intervalIntegrable_of_Icc hab ?_
      refine continuousOn_id.mul ((hcont.pow 2).add ((hcont_u.pow 2).div
        (continuousOn_const.mul (continuousOn_id.pow 2)) ?_))
      intro r hr; positivity [hpos_on r hr]
    have hint_bdry : IntervalIntegrable (fun r => u_r r * u_r' r) volume a b :=
      (hcont_u.mul hcont).intervalIntegrable_of_Icc hab
    have hftc : (∫ r in a..b, u_r r * u_r' r) = (1 / 2 : ℝ) * ((u_r b) ^ 2 - (u_r a) ^ 2) := by
      have h := intervalIntegral.integral_eq_sub_of_hasDerivAt
        (f := fun s => (1 / 2 : ℝ) * (u_r s) ^ 2) (f' := fun r => u_r r * u_r' r)
        (fun r hr => by
          have hr' : r ∈ Set.Icc a b := by rwa [Set.uIcc_of_le hab] at hr
          exact (hpt r hr').2.1) hint_bdry
      linarith
    rw [← hftc, ← intervalIntegral.integral_add hint_rhs hint_bdry]
    refine intervalIntegral.integral_congr fun r hr => ?_
    have hr' : r ∈ Set.Icc a b := by rwa [Set.uIcc_of_le hab] at hr
    exact (hpt r hr').2.2
  · -- Part (c1): Weighted L^p Γ-evolution identity & sharp Hardy coercivity (Γ > 0, p > 1)
    intro Γ Γ_r u_r Γ_ax u_z r z Γ' Γ'' u_r' Γ_z u_z' p α hr hΓpos hΓax hp hΓ hΓr_eq hΓ_r hur hΓax_d huz
    dsimp only
    have hrne : r ≠ 0 := ne_of_gt hr
    have hΓne : Γ r ≠ 0 := ne_of_gt hΓpos
    have hppos : 0 < p := by linarith
    have hpne : p ≠ 0 := ne_of_gt hppos
    have hd_r1a : HasDerivAt (fun s => s ^ (1 - α)) ((1 - α) * r ^ (-α)) r := by
      have h := F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_rpow_const_pos
        (p := 1 - α) hr
      have hexp : (1 - α) - 1 = -α := by ring
      rwa [hexp] at h
    have hd_ra : HasDerivAt (fun s => s ^ (-α)) (-α * r ^ (-1 - α)) r := by
      have h := F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_rpow_const_pos
        (p := -α) hr
      have hexp : -α - 1 = -1 - α := by ring
      rwa [hexp] at h
    have hd_Gp : HasDerivAt (fun s => (Γ s) ^ p) (p * (Γ r) ^ (p - 1) * Γ') r :=
      hasDerivAt_comp_rpow' hΓ hΓpos
    have hd_Gp1 : HasDerivAt (fun s => (Γ s) ^ (p - 1)) ((p - 1) * (Γ r) ^ (p - 2) * Γ') r := by
      have h := hasDerivAt_comp_rpow' (p := p - 1) hΓ hΓpos
      have hexp : (p - 1) - 1 = p - 2 := by ring
      rwa [hexp] at h
    have hr_shift1 : r ^ (1 - α) = r * r ^ (-α) := by
      have h1 : (1 - α) = 1 + (-α) := by ring
      rw [h1, Real.rpow_add hr, Real.rpow_one]
    have hr_shift2 : r ^ (-α) = r * r ^ (-1 - α) := by
      have h1 : (-α) = 1 + (-1 - α) := by ring
      rw [h1, Real.rpow_add hr, Real.rpow_one]
    have hG_shift1 : (Γ r) ^ p = Γ r * (Γ r) ^ (p - 1) := by
      have h1 : p = 1 + (p - 1) := by ring
      conv_lhs => rw [h1, Real.rpow_add hΓpos, Real.rpow_one]
    have hG_shift2 : (Γ r) ^ (p - 1) = Γ r * (Γ r) ^ (p - 2) := by
      have h1 : p - 1 = 1 + (p - 2) := by ring
      conv_lhs => rw [h1, Real.rpow_add hΓpos, Real.rpow_one]
    have hd_visc : HasDerivAt
        (fun s => s ^ (1 - α) * (Γ s) ^ (p - 1) * Γ_r s - ((2 - α) / p) * s ^ (-α) * (Γ s) ^ p)
        (r ^ (1 - α) * (Γ r) ^ (p - 1) * (Γ'' - Γ' / r) +
          (p - 1) * r ^ (1 - α) * (Γ r) ^ (p - 2) * Γ' ^ 2 +
          (α * (2 - α) / p) * r ^ (-1 - α) * (Γ r) ^ p) r := by
      have hd1 := (hd_r1a.mul hd_Gp1).mul hΓ_r
      have hd2 := (hd_ra.const_mul ((2 - α) / p)).mul hd_Gp
      refine (hd1.sub hd2).congr_deriv ?_
      simp only [Pi.mul_apply]
      rw [hΓr_eq, hr_shift1, hr_shift2]
      field_simp [hrne, hpne]; ring
    have hd_hardy : HasDerivAt
        (fun s => (2 * α * (p - 1) / p ^ 2) * s ^ (-α) * (Γ s) ^ p)
        (-(2 * α ^ 2 * (p - 1) / p ^ 2) * r ^ (-1 - α) * (Γ r) ^ p +
          (2 * α * (p - 1) / p) * r ^ (-α) * (Γ r) ^ (p - 1) * Γ') r := by
      have hd := (hd_ra.const_mul (2 * α * (p - 1) / p ^ 2)).mul hd_Gp
      refine hd.congr_deriv ?_
      field_simp [hpne]
    have hsq_id :
        (p - 1) * r ^ (1 - α) * (Γ r) ^ (p - 2) * Γ' ^ 2 +
            (α * (2 - α) / p) * r ^ (-1 - α) * (Γ r) ^ p =
          (p - 1) * r ^ (1 - α) * (Γ r) ^ (p - 2) * (Γ' - (α / (p * r)) * Γ r) ^ 2 +
            (α * (2 * p - α) / p ^ 2) * r ^ (-1 - α) * (Γ r) ^ p +
            (-(2 * α ^ 2 * (p - 1) / p ^ 2) * r ^ (-1 - α) * (Γ r) ^ p +
              (2 * α * (p - 1) / p) * r ^ (-α) * (Γ r) ^ (p - 1) * Γ') := by
      rw [hr_shift1, hr_shift2, hG_shift1, hG_shift2]
      field_simp [hrne, hpne]; ring
    refine ⟨hd_visc, hd_hardy, hsq_id, ?_, ?_, ?_⟩
    · intro hα0 hα2p
      have hcpos : 0 < α * (2 * p - α) / p ^ 2 := by
        have h2 : 0 < 2 * p - α := by linarith
        positivity
      have hsq_nn : 0 ≤ (p - 1) * r ^ (1 - α) * (Γ r) ^ (p - 2) *
          (Γ' - (α / (p * r)) * Γ r) ^ 2 := by
        have hp1 : 0 ≤ p - 1 := by linarith
        have hr1 : 0 ≤ r ^ (1 - α) := le_of_lt (Real.rpow_pos_of_pos hr _)
        have hG2 : 0 ≤ (Γ r) ^ (p - 2) := le_of_lt (Real.rpow_pos_of_pos hΓpos _)
        positivity
      exact ⟨hcpos, by linarith only [hsq_nn]⟩
    · intro hdiv
      have hd_rad : HasDerivAt (fun s => (1 / p) * s ^ (1 - α) * u_r s * (Γ s) ^ p)
          (r ^ (1 - α) * (u_r r * Γ') * (Γ r) ^ (p - 1) +
            (1 / p) * r ^ (-α) * (u_r r + r * u_r') * (Γ r) ^ p -
            (α / p) * r ^ (-α) * u_r r * (Γ r) ^ p) r := by
        have hd := ((hd_r1a.const_mul (1 / p)).mul hur).mul hd_Gp
        refine hd.congr_deriv ?_
        simp only [Pi.mul_apply]
        rw [hr_shift1]
        field_simp [hpne]; ring
      have hΓax_pos : 0 < Γ_ax z := by rw [hΓax]; exact hΓpos
      have hd_Gax_p : HasDerivAt (fun s => (Γ_ax s) ^ p) (p * (Γ r) ^ (p - 1) * Γ_z) z := by
        have h := hasDerivAt_comp_rpow' (p := p) hΓax_d hΓax_pos
        rwa [hΓax] at h
      have hd_ax : HasDerivAt (fun s => (1 / p) * r ^ (1 - α) * u_z s * (Γ_ax s) ^ p)
          (r ^ (1 - α) * (u_z z * Γ_z) * (Γ r) ^ (p - 1) +
            (1 / p) * r ^ (1 - α) * u_z' * (Γ r) ^ p) z := by
        have hd := (huz.const_mul ((1 / p) * r ^ (1 - α))).mul hd_Gax_p
        refine hd.congr_deriv ?_
        rw [hΓax]
        field_simp [hpne]; ring
      refine ⟨hd_rad, hd_ax, ?_⟩
      rw [hr_shift1]
      have hcancel : (1 / p) * r ^ (-α) * (u_r r + r * u_r') * (Γ r) ^ p +
          (1 / p) * (r * r ^ (-α)) * u_z' * (Γ r) ^ p = 0 := by
        have hfac : (1 / p) * r ^ (-α) * (u_r r + r * u_r') * (Γ r) ^ p +
            (1 / p) * (r * r ^ (-α)) * u_z' * (Γ r) ^ p =
            (1 / p) * r ^ (-α) * (u_r r + r * u_r' + r * u_z') * (Γ r) ^ p := by ring
        rw [hfac, hdiv, mul_zero, zero_mul]
      have hlin : r * r ^ (-α) * (u_r r * Γ' + u_z z * Γ_z) * (Γ r) ^ (p - 1) -
          (r * r ^ (-α) * (u_r r * Γ') * (Γ r) ^ (p - 1) +
            (1 / p) * r ^ (-α) * (u_r r + r * u_r') * (Γ r) ^ p -
            (α / p) * r ^ (-α) * u_r r * (Γ r) ^ p +
          (r * r ^ (-α) * (u_z z * Γ_z) * (Γ r) ^ (p - 1) +
            (1 / p) * (r * r ^ (-α)) * u_z' * (Γ r) ^ p) +
          (α / p) * r ^ (-α) * u_r r * (Γ r) ^ p) =
          -((1 / p) * r ^ (-α) * (u_r r + r * u_r') * (Γ r) ^ p +
            (1 / p) * (r * r ^ (-α)) * u_z' * (Γ r) ^ p) := by ring
      linarith only [hcancel, hlin]
    · intro hα0; rw [hα0]; simp
  · -- Part (c2): Signed Γ weighted even-integer L^(2k+2) radial divergence & Hardy coercivity
    intro k Γ Γ_r r Γ' Γ'' α hr hΓ hΓr_eq hΓ_r
    dsimp only
    set p : ℝ := ((2 * k + 2 : ℕ) : ℝ)
    have hp_eq : p = 2 * (k : ℝ) + 2 := by push_cast [p]; ring
    have hppos : 0 < p := by positivity
    have hpne : p ≠ 0 := ne_of_gt hppos
    have hrne : r ≠ 0 := ne_of_gt hr
    have hd_r1a : HasDerivAt (fun s => s ^ (1 - α)) ((1 - α) * r ^ (-α)) r := by
      have h := F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_rpow_const_pos
        (p := 1 - α) hr
      have hexp : (1 - α) - 1 = -α := by ring
      rwa [hexp] at h
    have hd_ra : HasDerivAt (fun s => s ^ (-α)) (-α * r ^ (-1 - α)) r := by
      have h := F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_rpow_const_pos
        (p := -α) hr
      have hexp : -α - 1 = -1 - α := by ring
      rwa [hexp] at h
    have hd_G2k2 : HasDerivAt (fun s => (Γ s) ^ (2 * k + 2)) (p * (Γ r) ^ (2 * k + 1) * Γ') r := by
      have h := hΓ.pow (2 * k + 2)
      refine h.congr_deriv ?_
      rw [show (2 * k + 2 - 1 : ℕ) = 2 * k + 1 by omega]
    have hd_G2k1 : HasDerivAt (fun s => (Γ s) ^ (2 * k + 1)) ((p - 1) * (Γ r) ^ (2 * k) * Γ') r := by
      have h := hΓ.pow (2 * k + 1)
      refine h.congr_deriv ?_
      rw [show (2 * k + 1 - 1 : ℕ) = 2 * k by omega]
      push_cast [p]; ring
    have hr_shift1 : r ^ (1 - α) = r * r ^ (-α) := by
      have h1 : (1 - α) = 1 + (-α) := by ring
      rw [h1, Real.rpow_add hr, Real.rpow_one]
    have hr_shift2 : r ^ (-α) = r * r ^ (-1 - α) := by
      have h1 : (-α) = 1 + (-1 - α) := by ring
      rw [h1, Real.rpow_add hr, Real.rpow_one]
    have hG_pow1 : (Γ r) ^ (2 * k + 2) = Γ r * (Γ r) ^ (2 * k + 1) := by
      rw [pow_succ']
    have hG_pow2 : (Γ r) ^ (2 * k + 1) = Γ r * (Γ r) ^ (2 * k) := by
      rw [pow_succ']
    have hd_visc : HasDerivAt
        (fun s => s ^ (1 - α) * (Γ s) ^ (2 * k + 1) * Γ_r s -
          ((2 - α) / p) * s ^ (-α) * (Γ s) ^ (2 * k + 2))
        (r ^ (1 - α) * (Γ r) ^ (2 * k + 1) * (Γ'' - Γ' / r) +
          (p - 1) * r ^ (1 - α) * (Γ r) ^ (2 * k) * Γ' ^ 2 +
          (α * (2 - α) / p) * r ^ (-1 - α) * (Γ r) ^ (2 * k + 2)) r := by
      have hd1 := (hd_r1a.mul hd_G2k1).mul hΓ_r
      have hd2 := (hd_ra.const_mul ((2 - α) / p)).mul hd_G2k2
      refine (hd1.sub hd2).congr_deriv ?_
      simp only [Pi.mul_apply]
      rw [hΓr_eq, hr_shift1, hr_shift2]
      field_simp [hrne, hpne]; ring
    have hd_hardy : HasDerivAt
        (fun s => (2 * α * (p - 1) / p ^ 2) * s ^ (-α) * (Γ s) ^ (2 * k + 2))
        (-(2 * α ^ 2 * (p - 1) / p ^ 2) * r ^ (-1 - α) * (Γ r) ^ (2 * k + 2) +
          (2 * α * (p - 1) / p) * r ^ (-α) * (Γ r) ^ (2 * k + 1) * Γ') r := by
      have hd := (hd_ra.const_mul (2 * α * (p - 1) / p ^ 2)).mul hd_G2k2
      refine hd.congr_deriv ?_
      field_simp [hpne]
    have hsq_id :
        (p - 1) * r ^ (1 - α) * (Γ r) ^ (2 * k) * Γ' ^ 2 +
            (α * (2 - α) / p) * r ^ (-1 - α) * (Γ r) ^ (2 * k + 2) =
          (p - 1) * r ^ (1 - α) * (Γ r) ^ (2 * k) * (Γ' - (α / (p * r)) * Γ r) ^ 2 +
            (α * (2 * p - α) / p ^ 2) * r ^ (-1 - α) * (Γ r) ^ (2 * k + 2) +
            (-(2 * α ^ 2 * (p - 1) / p ^ 2) * r ^ (-1 - α) * (Γ r) ^ (2 * k + 2) +
              (2 * α * (p - 1) / p) * r ^ (-α) * (Γ r) ^ (2 * k + 1) * Γ') := by
      rw [hr_shift1, hr_shift2, hG_pow1, hG_pow2]
      field_simp [hrne, hpne]; ring
    refine ⟨hd_visc, hd_hardy, hsq_id, ?_⟩
    intro _ _
    have hsq_nn : 0 ≤ (p - 1) * r ^ (1 - α) * (Γ r) ^ (2 * k) *
        (Γ' - (α / (p * r)) * Γ r) ^ 2 := by
      have hp1 : 0 ≤ p - 1 := by linarith [hp_eq]
      have hr1 : 0 ≤ r ^ (1 - α) := le_of_lt (Real.rpow_pos_of_pos hr _)
      have hG2k : 0 ≤ (Γ r) ^ (2 * k) := by
        rw [pow_mul]; exact pow_nonneg (sq_nonneg _) k
      positivity
    linarith only [hsq_nn]

-- ============================================================================
-- Section 2: Theorem 70 — 5D Biharmonic Full-z Cancellation & Bathtub Cap
-- ============================================================================

private lemma exp_one_gt_five_halves : (5 / 2 : ℝ) < Real.exp 1 := by
  have h8 : (9 / 8 : ℝ) ≤ Real.exp (1 / 8 : ℝ) := by
    have h := Real.add_one_le_exp (1 / 8 : ℝ)
    linarith only [h]
  have hpow : (9 / 8 : ℝ) ^ 8 ≤ (Real.exp (1 / 8 : ℝ)) ^ 8 :=
    pow_le_pow_left₀ (by norm_num) h8 8
  have hexp8 : (Real.exp (1 / 8 : ℝ)) ^ 8 = Real.exp 1 := by
    rw [← Real.exp_nat_mul]; norm_num
  rw [hexp8] at hpow
  have hnum : (5 / 2 : ℝ) < (9 / 8 : ℝ) ^ 8 := by norm_num
  exact lt_of_lt_of_le hnum hpow

private lemma biharmonicKernel5D_hasDerivAt {A s : ℝ} (hA : 0 < A) :
    HasDerivAt (biharmonicAntideriv5D A) (biharmonicKernel5D A s) s := by
  unfold biharmonicAntideriv5D biharmonicKernel5D
  have hpos : 0 < A + s ^ 2 := by positivity
  have hd_in : HasDerivAt (fun t : ℝ => A + t ^ 2) (2 * s) s := by
    have h := (hasDerivAt_const s A).add ((hasDerivAt_id' s).pow 2)
    refine h.congr_deriv ?_; ring
  have hd_den : HasDerivAt (fun t : ℝ => (A + t ^ 2) ^ (3 / 2 : ℝ))
      ((3 / 2 : ℝ) * (A + s ^ 2) ^ ((3 / 2 : ℝ) - 1) * (2 * s)) s :=
    hasDerivAt_comp_rpow' (p := (3 / 2 : ℝ)) hd_in hpos
  have hd_q := ((hasDerivAt_id' s).fun_div hd_den (ne_of_gt (Real.rpow_pos_of_pos hpos _))).neg
  refine hd_q.congr_deriv ?_
  have hhalf : (3 / 2 : ℝ) - 1 = 1 / 2 := by norm_num
  rw [hhalf, ← Real.sqrt_eq_rpow, rpow_three_halves_eq (le_of_lt hpos),
    rpow_five_halves_eq (le_of_lt hpos)]
  have hsq : Real.sqrt (A + s ^ 2) ^ 2 = A + s ^ 2 := Real.sq_sqrt (le_of_lt hpos)
  have hsqne : Real.sqrt (A + s ^ 2) ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hpos)
  have hAne : A + s ^ 2 ≠ 0 := ne_of_gt hpos
  field_simp [hsqne, hAne]
  nlinarith [hsq]

private lemma biharmonicKernel5D_continuousOn {A a b : ℝ} (hA : 0 < A) :
    ContinuousOn (biharmonicKernel5D A) (Set.Icc a b) := by
  intro s _
  unfold biharmonicKernel5D
  have hpos : 0 < A + s ^ 2 := by positivity
  have hc_num : ContinuousAt (fun t : ℝ => 2 * t ^ 2 - A) s :=
    (continuousAt_const.mul (continuousAt_id.pow 2)).sub continuousAt_const
  have hc_in : ContinuousAt (fun t : ℝ => A + t ^ 2) s :=
    continuousAt_const.add (continuousAt_id.pow 2)
  have hc_den : ContinuousAt (fun t : ℝ => (A + t ^ 2) ^ (5 / 2 : ℝ)) s :=
    hc_in.rpow_const (Or.inl (ne_of_gt hpos))
  exact (hc_num.div hc_den (ne_of_gt (Real.rpow_pos_of_pos hpos _))).continuousWithinAt

private lemma biharmonicAntideriv5D_at_switch {A : ℝ} (hA : 0 < A) :
    biharmonicAntideriv5D A (Real.sqrt (A / 2)) = -(2 / (3 * Real.sqrt 3 * A)) := by
  unfold biharmonicAntideriv5D
  have hA2 : 0 < A / 2 := by positivity
  have hsqA2 : Real.sqrt (A / 2) ^ 2 = A / 2 := Real.sq_sqrt (le_of_lt hA2)
  have hsum : A + Real.sqrt (A / 2) ^ 2 = 3 * A / 2 := by rw [hsqA2]; ring
  rw [hsum, rpow_three_halves_eq (by positivity)]
  have hsq3 : Real.sqrt (3 * A / 2) = Real.sqrt 3 * Real.sqrt (A / 2) := by
    rw [show 3 * A / 2 = 3 * (A / 2) by ring, Real.sqrt_mul (by norm_num)]
  rw [hsq3]
  have h1 : Real.sqrt (A / 2) ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hA2)
  have h2 : Real.sqrt 3 ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr (by norm_num))
  have h3 : A ≠ 0 := ne_of_gt hA
  field_simp [h1, h2, h3]

private lemma biharmonicKernel5D_unit_le_max {y : ℝ} (hy : Real.sqrt (1 / 2) ≤ y) :
    biharmonicKernel5D 1 y ≤ 8 * Real.sqrt 10 / 125 := by
  unfold biharmonicKernel5D
  have hy0 : 0 ≤ y := le_trans (Real.sqrt_nonneg _) hy
  have hy2 : (1 / 2 : ℝ) ≤ y ^ 2 := by
    have h := mul_self_le_mul_self (Real.sqrt_nonneg _) hy
    rw [← sq, ← sq, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 1 / 2)] at h
    exact h
  have hnum_nn : 0 ≤ 2 * y ^ 2 - 1 := by linarith only [hy2]
  have hden_pos : 0 < (1 + y ^ 2) ^ (5 / 2 : ℝ) := Real.rpow_pos_of_pos (by positivity) _
  have hrhs_nn : 0 ≤ 8 * Real.sqrt 10 / 125 := by positivity
  rw [div_le_iff₀ hden_pos]
  -- Compare squares: (2 y² - 1)² ≤ (8√10 / 125)² * (1 + y²)⁵
  suffices hsq : (2 * y ^ 2 - 1) ^ 2 ≤ (8 * Real.sqrt 10 / 125 * (1 + y ^ 2) ^ (5 / 2 : ℝ)) ^ 2 by
    nlinarith [mul_nonneg hrhs_nn (le_of_lt hden_pos)]
  have hpow5 : ((1 + y ^ 2) ^ (5 / 2 : ℝ)) ^ 2 = (1 + y ^ 2) ^ 5 := by
    rw [rpow_five_halves_eq (by positivity), mul_pow, Real.sq_sqrt (by positivity)]; ring
  rw [mul_pow, hpow5, div_pow, mul_pow, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 10)]
  set t : ℝ := y ^ 2
  have hu : 0 ≤ t - 1 / 2 := by linarith only [hy2]
  have hpoly : 128 * (1 + t) ^ 5 - 3125 * (2 * t - 1) ^ 2 =
      (2 * t - 3) ^ 2 * (32 * (t - 1 / 2) ^ 3 + 304 * (t - 1 / 2) ^ 2 +
        1296 * (t - 1 / 2) + 243) := by ring
  have hpoly_nn : 0 ≤ 128 * (1 + t) ^ 5 - 3125 * (2 * t - 1) ^ 2 := by
    rw [hpoly]
    exact mul_nonneg (sq_nonneg _) (by positivity)
  linarith only [hpoly_nn]

private lemma biharmonicKernel5D_unit_at_peak :
    biharmonicKernel5D 1 (Real.sqrt (3 / 2)) = 8 * Real.sqrt 10 / 125 := by
  unfold biharmonicKernel5D
  have hsq32 : Real.sqrt (3 / 2) ^ 2 = 3 / 2 := Real.sq_sqrt (by norm_num)
  rw [hsq32]
  have h52 : (1 : ℝ) + 3 / 2 = 5 / 2 := by norm_num
  rw [h52, rpow_five_halves_eq (by norm_num)]
  have hsq10 : Real.sqrt (5 / 2) = Real.sqrt 10 / 2 := by
    have h1 : (5 / 2 : ℝ) = 10 / 4 := by norm_num
    rw [h1, Real.sqrt_div (by norm_num), show Real.sqrt 4 = 2 by
      rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]]
  rw [hsq10]
  have h10ne : Real.sqrt 10 ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr (by norm_num))
  have hsq10_2 : Real.sqrt 10 ^ 2 = 10 := Real.sq_sqrt (by norm_num)
  field_simp [h10ne]
  nlinarith [hsq10_2]

private lemma log_sub_one_add_inv_mono {z M : ℝ} (hz : 1 ≤ z) (hzm : z ≤ M) :
    0 ≤ Real.log z - 1 + z⁻¹ ∧ Real.log z - 1 + z⁻¹ ≤ Real.log M - 1 + M⁻¹ := by
  have hzpos : 0 < z := lt_of_lt_of_le zero_lt_one hz
  have hMpos : 0 < M := lt_of_lt_of_le hzpos hzm
  have h1 : 1 - z⁻¹ ≤ Real.log z := by
    have h := Real.add_one_le_exp (Real.log z⁻¹)
    rw [Real.exp_log (inv_pos.mpr hzpos), Real.log_inv] at h
    linarith only [h]
  have h2 : 1 - z / M ≤ Real.log (M / z) := by
    have h := Real.add_one_le_exp (Real.log (z / M))
    rw [Real.exp_log (div_pos hzpos hMpos), Real.log_div (ne_of_gt hzpos) (ne_of_gt hMpos)] at h
    rw [Real.log_div (ne_of_gt hMpos) (ne_of_gt hzpos)]
    linarith only [h]
  have hfrac : z⁻¹ - M⁻¹ ≤ 1 - z / M := by
    have hsub_nn : 0 ≤ 1 - z / M := by
      rw [sub_nonneg, div_le_one hMpos]; exact hzm
    have hinv_le : z⁻¹ ≤ 1 := inv_le_one_of_one_le₀ hz
    have heq : z⁻¹ - M⁻¹ = z⁻¹ * (1 - z / M) := by
      field_simp [ne_of_gt hzpos, ne_of_gt hMpos]
    rw [heq]
    nlinarith only [hsub_nn, hinv_le]
  rw [Real.log_div (ne_of_gt hMpos) (ne_of_gt hzpos)] at h2
  exact ⟨by linarith only [h1], by linarith only [h2, hfrac]⟩

private lemma log_bathtub_clean_ub {X : ℝ} (hX : 0 ≤ X) :
    Real.log (1 + 3 * Real.sqrt 30 / 125 * X) ≤ logPos (X / 8) + 1 := by
  have h30 : 3 * Real.sqrt 30 / 125 < 11 / 80 := by
    have hsq : (3 * Real.sqrt 30 / 125) ^ 2 < (11 / 80 : ℝ) ^ 2 := by
      rw [div_pow, mul_pow, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 30)]; norm_num
    nlinarith [Real.sqrt_nonneg 30]
  have he : (5 / 2 : ℝ) < Real.exp 1 := exp_one_gt_five_halves
  have hposL : 0 < 1 + 3 * Real.sqrt 30 / 125 * X := by positivity
  rw [← Real.log_exp (logPos (X / 8) + 1)]
  refine Real.log_le_log hposL ?_
  rw [Real.exp_add]
  by_cases hX8 : X ≤ 8
  · have hlp : 0 ≤ logPos (X / 8) := le_max_left 0 _
    have hexp_ge : 1 ≤ Real.exp (logPos (X / 8)) := Real.one_le_exp hlp
    have hbound : 1 + 3 * Real.sqrt 30 / 125 * X ≤ 21 / 10 := by
      nlinarith only [h30, hX, hX8]
    nlinarith only [hbound, he, hexp_ge]
  · push Not at hX8
    have hX8_gt : 1 < X / 8 := by linarith only [hX8]
    have hlog_pos : 0 < Real.log (X / 8) := Real.log_pos hX8_gt
    have hlp : logPos (X / 8) = Real.log (X / 8) := max_eq_right (le_of_lt hlog_pos)
    rw [hlp, Real.exp_log (by linarith only [hX8_gt])]
    nlinarith only [h30, hX, hX8, he]

/-- **Theorem 70 (Exact 5D Biharmonic Full-`z` Cancellation, Neyman–Pearson Bathtub Cap,
and Exponential Time-Integrated Active-Shell Bound):**
1. **Exact 5D biharmonic full-`z` cancellation & inflow prefactor (`HasDerivAt` / FTC):**
   For `K(A, s) = (2 s² - A)/(A + s²)^(5/2)` (`A > 0`) and `F(A, s) = -s/(A + s²)^(3/2)`:
   - `HasDerivAt (F A) (K A s) s` everywhere on `ℝ`;
   - exact full-`z` integral `∫_{-L}^L K(A, s) ds = -2 L / (A + L²)^(3/2) → 0` as `L → +∞`;
   - exact sign switch at `s_* = √(A/2)` (`K < 0` inside, `K = 0` at `s_*`, `K > 0` outside);
   - exact inflow half-integral `2 ∫_{√(A/2)}^L K(A, s) ds → 4 / (3√3 A)` (and outflow
     `2 ∫_0^{√(A/2)} K(A, s) ds = -4 / (3√3 A)`), normalized 5D prefactor
     `(2π² / (16π²)) · (4 / (3√3)) = 1 / (6√3)`, and non-logarithmic outer integral
     `∫_R^∞ R²/ρ³ dρ = 1/2` yielding `1 / (12√3)`.
2. **Exact Neyman–Pearson Lagrange-duality bathtub theorem & exponential active-shell cap:**
   - Exact radial Lagrange duality over `0 ≤ g(x) ≤ 1` on `[a, 1/2]` with exact dual-gap
     attainment by the threshold indicator `g_*(x) = 1_{x ≥ √(μ/φ(y))}`;
   - Global peak `max_{y ≥ 1/√2} φ(y) = φ(√(3/2)) = 8√10 / 125`;
   - Non-asymptotic pointwise-in-time Neyman–Pearson bathtub bound
     `Pe_r^(bih,in) ≤ (Re_Γ² / (12√3)) ln(1 + (3√30 / 125) (R D / Γ₀²))`
     `≤ (Re_Γ² / (12√3)) [ln_+(R D_θ / (16πν Γ₀²)) + 1]`;
   - Exponential time-integrated shell bounds under `∫₀ᵀ D_θ(t) dt ≤ E₀`: unconditionally
     `∫₀ᵀ (e^(2 N_eff(t)) - 1) / R(t) dt ≤ (3√30 / (250π)) E₀/(ν Γ₀²) ≤ 8 e² E₀/(ν Γ₀²)`,
     and on any active regime `N_eff(t) > 1/2` (which forces `R(t) D_θ(t) ≥ 16πν Γ₀²`),
     `∫₀ᵀ e^(2 N_eff(t)) / R(t) dt ≤ (e / (16π)) E₀/(ν Γ₀²) ≤ 8 e² E₀/(ν Γ₀²) = 8 e² Re_Γ (E₀/Γ₀³)`. -/
theorem biharmonic_5d_full_z_cancellation_and_neyman_pearson_bathtub_cap :
    -- Part (a): Exact 5D biharmonic full-z cancellation, sign switch, inflow prefactor & outer integral
    (∀ A : ℝ, 0 < A →
      (∀ s : ℝ, HasDerivAt (biharmonicAntideriv5D A) (biharmonicKernel5D A s) s) ∧
      (∀ L : ℝ, 0 ≤ L →
        (∫ s in (-L)..L, biharmonicKernel5D A s) = -(2 * L / (A + L ^ 2) ^ (3 / 2 : ℝ))) ∧
      Tendsto (fun L : ℝ => ∫ s in (-L)..L, biharmonicKernel5D A s) atTop (nhds 0) ∧
      (∀ s : ℝ, |s| < Real.sqrt (A / 2) → biharmonicKernel5D A s < 0) ∧
      (∀ s : ℝ, |s| = Real.sqrt (A / 2) → biharmonicKernel5D A s = 0) ∧
      (∀ s : ℝ, Real.sqrt (A / 2) < |s| → 0 < biharmonicKernel5D A s) ∧
      (2 * (∫ s in (0 : ℝ)..(Real.sqrt (A / 2)), biharmonicKernel5D A s) =
        -(4 / (3 * Real.sqrt 3 * A))) ∧
      (∀ L : ℝ, Real.sqrt (A / 2) ≤ L →
        2 * (∫ s in (Real.sqrt (A / 2))..L, biharmonicKernel5D A s) =
          4 / (3 * Real.sqrt 3 * A) - 2 * L / (A + L ^ 2) ^ (3 / 2 : ℝ)) ∧
      Tendsto (fun L : ℝ => 2 * (∫ s in (Real.sqrt (A / 2))..L, biharmonicKernel5D A s))
        atTop (nhds (4 / (3 * Real.sqrt 3 * A))) ∧
      (2 * Real.pi ^ 2 / (16 * Real.pi ^ 2)) * (4 / (3 * Real.sqrt 3)) = 1 / (6 * Real.sqrt 3) ∧
      (∀ R : ℝ, 0 < R →
        (∀ L : ℝ, R ≤ L → (∫ ρ in R..L, R ^ 2 / ρ ^ 3) = 1 / 2 - R ^ 2 / (2 * L ^ 2)) ∧
        Tendsto (fun L : ℝ => ∫ ρ in R..L, R ^ 2 / ρ ^ 3) atTop (nhds (1 / 2)) ∧
        (1 / (6 * Real.sqrt 3)) * (1 / 2) = 1 / (12 * Real.sqrt 3))) ∧
    -- Part (b1): Radial Neyman–Pearson Lagrange duality with exact indicator attainment
    (∀ (y μ a : ℝ), Real.sqrt (1 / 2) ≤ y → 0 < μ → 0 < a → a ≤ 1 / 2 →
      let φ : ℝ := biharmonicKernel5D 1 y
      φ ≤ 8 * Real.sqrt 10 / 125 ∧
      biharmonicKernel5D 1 (Real.sqrt (3 / 2)) = 8 * Real.sqrt 10 / 125 ∧
      (∀ g : ℝ → ℝ, IntervalIntegrable (fun x => g x / x) volume a (1 / 2) →
        IntervalIntegrable (fun x => g x / x ^ 3) volume a (1 / 2) →
        (∀ x ∈ Set.Icc a (1 / 2), 0 ≤ g x ∧ g x ≤ 1) →
        (∫ x in a..(1 / 2), (1 / 4 : ℝ) * φ * (g x / x)) ≤
          (μ / 4) * (∫ x in a..(1 / 2), g x / x ^ 3) +
            if 4 * μ ≤ φ then
              (1 / 4 : ℝ) * (φ * Real.log (Real.sqrt φ / (2 * Real.sqrt μ)) + 2 * μ - φ / 2)
            else 0) ∧
      (4 * μ < φ →
        let x_star : ℝ := Real.sqrt (μ / φ)
        0 < x_star ∧ x_star < 1 / 2 ∧
        (∫ x in x_star..(1 / 2), (1 / 4 : ℝ) * (φ / x - μ / x ^ 3)) =
          (1 / 4 : ℝ) * (φ * Real.log (Real.sqrt φ / (2 * Real.sqrt μ)) + 2 * μ - φ / 2))) ∧
    -- Part (b2): Non-asymptotic global Neyman–Pearson bathtub cap in terms of D and D_θ
    (∀ (R D D_θ ν Γ₀ L a : ℝ) (g : ℝ → ℝ → ℝ),
      0 < R → 0 ≤ D → 0 ≤ D_θ → 0 < ν → 0 < Γ₀ →
      Real.sqrt (1 / 2) ≤ L → 0 < a → a ≤ 1 / 2 →
      2 * Real.pi * ν * D ≤ D_θ →
      (∀ y ∈ Set.Icc (Real.sqrt (1 / 2)) L, ∀ x ∈ Set.Icc a (1 / 2), 0 ≤ g x y ∧ g x y ≤ 1) →
      (∀ y ∈ Set.Icc (Real.sqrt (1 / 2)) L,
        IntervalIntegrable (fun x => g x y / x) volume a (1 / 2) ∧
        IntervalIntegrable (fun x => g x y / x ^ 3) volume a (1 / 2)) →
      let J_rad : ℝ → ℝ := fun y => ∫ x in a..(1 / 2), (1 / 4 : ℝ) * biharmonicKernel5D 1 y * (g x y / x)
      let D_rad : ℝ → ℝ := fun y => ∫ x in a..(1 / 2), g x y / x ^ 3
      IntervalIntegrable J_rad volume (Real.sqrt (1 / 2)) L →
      IntervalIntegrable D_rad volume (Real.sqrt (1 / 2)) L →
      2 * (∫ y in (Real.sqrt (1 / 2))..L, D_rad y) ≤ R * D / Γ₀ ^ 2 →
      let J_in : ℝ := ∫ y in (Real.sqrt (1 / 2))..L, J_rad y
      let Re_Γ : ℝ := Γ₀ / ν
      let Pe_bih : ℝ := Re_Γ ^ 2 * J_in
      J_in ≤ (1 / (12 * Real.sqrt 3)) * Real.log (1 + 3 * Real.sqrt 30 / 125 * (R * D / Γ₀ ^ 2)) ∧
      Pe_bih ≤ (Re_Γ ^ 2 / (12 * Real.sqrt 3)) * (logPos (R * D_θ / (16 * Real.pi * ν * Γ₀ ^ 2)) + 1)) ∧
    -- Part (b3): Exponential time-integrated shell bounds under ∫₀ᵀ D_θ(t) dt ≤ E₀
    (∀ (T ν Γ₀ E₀ : ℝ) (R D_θ Pe_bih : ℝ → ℝ),
      0 ≤ T → 0 < ν → 0 < Γ₀ → 0 ≤ E₀ →
      let Re_Γ : ℝ := Γ₀ / ν
      let N_eff : ℝ → ℝ := fun t => Pe_bih t / (Re_Γ ^ 2 / (6 * Real.sqrt 3))
      (∀ t ∈ Set.Icc 0 T, 0 < R t ∧ 0 ≤ D_θ t) →
      IntervalIntegrable D_θ volume 0 T →
      (∫ t in (0 : ℝ)..T, D_θ t) ≤ E₀ →
      -- Unconditional subtracted shell bound from the sharp ln(1 + c u) cap:
      ((∀ t ∈ Set.Icc 0 T,
          Pe_bih t ≤ (Re_Γ ^ 2 / (12 * Real.sqrt 3)) *
            Real.log (1 + 3 * Real.sqrt 30 / (250 * Real.pi) * (R t * D_θ t / (ν * Γ₀ ^ 2)))) →
        IntervalIntegrable (fun t => (Real.exp (2 * N_eff t) - 1) / R t) volume 0 T →
        (∫ t in (0 : ℝ)..T, (Real.exp (2 * N_eff t) - 1) / R t) ≤
          (3 * Real.sqrt 30 / (250 * Real.pi)) * (E₀ / (ν * Γ₀ ^ 2)) ∧
        (3 * Real.sqrt 30 / (250 * Real.pi)) * (E₀ / (ν * Γ₀ ^ 2)) ≤
          8 * Real.exp 1 ^ 2 * E₀ / (ν * Γ₀ ^ 2)) ∧
      -- Active-shell exponential bound from the ln_+ + 1 cap whenever N_eff(t) > 1/2:
      ((∀ t ∈ Set.Icc 0 T,
          Pe_bih t ≤ (Re_Γ ^ 2 / (12 * Real.sqrt 3)) *
            (logPos (R t * D_θ t / (16 * Real.pi * ν * Γ₀ ^ 2)) + 1) ∧
          1 / 2 < N_eff t) →
        IntervalIntegrable (fun t => Real.exp (2 * N_eff t) / R t) volume 0 T →
        (∫ t in (0 : ℝ)..T, Real.exp (2 * N_eff t) / R t) ≤
          (Real.exp 1 / (16 * Real.pi)) * (E₀ / (ν * Γ₀ ^ 2)) ∧
        (Real.exp 1 / (16 * Real.pi)) * (E₀ / (ν * Γ₀ ^ 2)) ≤
          8 * Real.exp 1 ^ 2 * E₀ / (ν * Γ₀ ^ 2) ∧
        8 * Real.exp 1 ^ 2 * E₀ / (ν * Γ₀ ^ 2) = 8 * Real.exp 1 ^ 2 * Re_Γ * (E₀ / Γ₀ ^ 3))) := by
  -- Helper: L ↦ 2 L / (A + L²)^(3/2) → 0 as L → +∞
  have htail_zero : ∀ A : ℝ, 0 < A →
      Tendsto (fun L : ℝ => 2 * L / (A + L ^ 2) ^ (3 / 2 : ℝ)) atTop (nhds 0) := by
    intro A hA
    have hupper : Tendsto (fun L : ℝ => 2 / L ^ 2) atTop (nhds 0) := by
      have h1 : Tendsto (fun L : ℝ => (L ^ 2)⁻¹) atTop (nhds 0) :=
        tendsto_inv_atTop_zero.comp (tendsto_pow_atTop (by norm_num : 2 ≠ 0))
      simpa only [mul_zero, div_eq_mul_inv] using h1.const_mul 2
    refine squeeze_zero' ?_ ?_ hupper
    · filter_upwards [eventually_gt_atTop (0 : ℝ)] with L hL
      positivity [Real.rpow_pos_of_pos (by positivity : 0 < A + L ^ 2) (3 / 2 : ℝ)]
    · filter_upwards [eventually_gt_atTop (0 : ℝ)] with L hL
      have hden_le : (L ^ 2) ^ (3 / 2 : ℝ) ≤ (A + L ^ 2) ^ (3 / 2 : ℝ) :=
        Real.rpow_le_rpow (by positivity) (by linarith only [hA]) (by norm_num)
      have hL3 : (L ^ 2) ^ (3 / 2 : ℝ) = L ^ 3 := by
        rw [rpow_three_halves_eq (by positivity), Real.sqrt_sq (le_of_lt hL)]; ring
      rw [hL3] at hden_le
      have h1 : 2 * L / (A + L ^ 2) ^ (3 / 2 : ℝ) ≤ 2 * L / L ^ 3 :=
        div_le_div_of_nonneg_left (by positivity) (by positivity) hden_le
      have h2 : 2 * L / L ^ 3 = 2 / L ^ 2 := by
        have hLne : L ≠ 0 := ne_of_gt hL
        field_simp [hLne]
      rwa [h2] at h1
  -- Reusable exact integral on [a, b]
  have hK_int : ∀ {A a b : ℝ}, 0 < A → a ≤ b →
      (∫ s in a..b, biharmonicKernel5D A s) =
        biharmonicAntideriv5D A b - biharmonicAntideriv5D A a := by
    intro A a b hA hab
    exact intervalIntegral.integral_eq_sub_of_hasDerivAt
      (fun s _ => biharmonicKernel5D_hasDerivAt hA)
      ((biharmonicKernel5D_continuousOn hA).intervalIntegrable_of_Icc hab)
  -- Reusable radial duality helper
  have h_rad_dual : ∀ (y μ a : ℝ), Real.sqrt (1 / 2) ≤ y → 0 < μ → 0 < a → a ≤ 1 / 2 →
      let φ : ℝ := biharmonicKernel5D 1 y
      (∀ g : ℝ → ℝ, IntervalIntegrable (fun x => g x / x) volume a (1 / 2) →
        IntervalIntegrable (fun x => g x / x ^ 3) volume a (1 / 2) →
        (∀ x ∈ Set.Icc a (1 / 2), 0 ≤ g x ∧ g x ≤ 1) →
        (∫ x in a..(1 / 2), (1 / 4 : ℝ) * φ * (g x / x)) ≤
          (μ / 4) * (∫ x in a..(1 / 2), g x / x ^ 3) +
            if 4 * μ ≤ φ then
              (1 / 4 : ℝ) * (φ * Real.log (Real.sqrt φ / (2 * Real.sqrt μ)) + 2 * μ - φ / 2)
            else 0) ∧
      (4 * μ < φ →
        let x_star : ℝ := Real.sqrt (μ / φ)
        0 < x_star ∧ x_star < 1 / 2 ∧
        (∫ x in x_star..(1 / 2), (1 / 4 : ℝ) * (φ / x - μ / x ^ 3)) =
          (1 / 4 : ℝ) * (φ * Real.log (Real.sqrt φ / (2 * Real.sqrt μ)) + 2 * μ - φ / 2)) := by
    intro y μ a hy hμ ha ha_half
    dsimp only
    set φ : ℝ := biharmonicKernel5D 1 y
    have hy2 : (1 / 2 : ℝ) ≤ y ^ 2 := by
      have h := mul_self_le_mul_self (Real.sqrt_nonneg _) hy
      rw [← sq, ← sq, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 1 / 2)] at h
      exact h
    have hφ_nn : 0 ≤ φ := by
      unfold φ biharmonicKernel5D
      exact div_nonneg (by linarith only [hy2]) (le_of_lt (Real.rpow_pos_of_pos (by positivity) _))
    -- Exact FTC formula on [c, 1/2] for any 0 < c ≤ 1/2
    have hftc_rad : ∀ c : ℝ, 0 < c → c ≤ 1 / 2 →
        (∫ x in c..(1 / 2), (1 / 4 : ℝ) * (φ / x - μ / x ^ 3)) =
          (1 / 4 : ℝ) * (φ * Real.log (1 / (2 * c)) + μ * (2 - 1 / (2 * c ^ 2))) := by
      intro c hc hc_half
      let G : ℝ → ℝ := fun x => (1 / 4 : ℝ) * (φ * Real.log x + μ / (2 * x ^ 2))
      have hG : ∀ x ∈ Set.uIcc c (1 / 2),
          HasDerivAt G ((1 / 4 : ℝ) * (φ / x - μ / x ^ 3)) x := by
        intro x hx
        rw [Set.uIcc_of_le hc_half] at hx
        have hxpos : 0 < x := lt_of_lt_of_le hc hx.1
        have hxne : x ≠ 0 := ne_of_gt hxpos
        have hd_log := (F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_log_pos hxpos).const_mul φ
        have hd_inv : HasDerivAt (fun t : ℝ => μ / (2 * t ^ 2)) (-(μ / x ^ 3)) x := by
          have hd_den : HasDerivAt (fun t : ℝ => 2 * t ^ 2) (4 * x) x := by
            refine (((hasDerivAt_id' x).pow 2).const_mul 2).congr_deriv ?_; ring
          refine ((hasDerivAt_const x μ).fun_div hd_den (by positivity)).congr_deriv ?_
          field_simp [hxne]; ring
        refine ((hd_log.add hd_inv).const_mul (1 / 4)).congr_deriv ?_
        field_simp [hxne]; ring
      have hcont_r : ContinuousOn (fun x => (1 / 4 : ℝ) * (φ / x - μ / x ^ 3))
          (Set.Icc c (1 / 2)) := by
        intro x hx
        have hxne : x ≠ 0 := ne_of_gt (lt_of_lt_of_le hc hx.1)
        exact (continuousAt_const.mul
          ((continuousAt_const.div continuousAt_id hxne).sub
            (continuousAt_const.div (continuousAt_id.pow 3) (pow_ne_zero 3 hxne)))).continuousWithinAt
      rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hG
        (hcont_r.intervalIntegrable_of_Icc hc_half)]
      dsimp only [G]
      have hlog : Real.log (1 / 2) - Real.log c = Real.log (1 / (2 * c)) := by
        rw [Real.log_div (by norm_num) (by norm_num), Real.log_one, zero_sub,
          Real.log_div (by norm_num) (by positivity), Real.log_one, zero_sub,
          Real.log_mul (by norm_num) (ne_of_gt hc)]
        ring
      have hcne : c ≠ 0 := ne_of_gt hc
      have halg : (1 / 4 : ℝ) * (φ * Real.log (1 / 2) + μ / (2 * (1 / 2) ^ 2)) -
            (1 / 4 : ℝ) * (φ * Real.log c + μ / (2 * c ^ 2)) =
          (1 / 4 : ℝ) * (φ * (Real.log (1 / 2) - Real.log c) + μ * (2 - 1 / (2 * c ^ 2))) := by
        field_simp [hcne]; ring
      rw [halg, hlog]
    have h_exact : 4 * μ < φ →
        let x_star : ℝ := Real.sqrt (μ / φ)
        0 < x_star ∧ x_star < 1 / 2 ∧
        (∫ x in x_star..(1 / 2), (1 / 4 : ℝ) * (φ / x - μ / x ^ 3)) =
          (1 / 4 : ℝ) * (φ * Real.log (Real.sqrt φ / (2 * Real.sqrt μ)) + 2 * μ - φ / 2) := by
      intro hlt
      dsimp only
      have hφpos : 0 < φ := by linarith only [hμ, hlt]
      have hxpos : 0 < Real.sqrt (μ / φ) := Real.sqrt_pos.mpr (div_pos hμ hφpos)
      have hx_half : Real.sqrt (μ / φ) < 1 / 2 := by
        rw [show (1 / 2 : ℝ) = Real.sqrt (1 / 4) by
          rw [show (1 / 4 : ℝ) = (1 / 2) ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]]
        refine Real.sqrt_lt_sqrt (le_of_lt (div_pos hμ hφpos)) ?_
        rw [div_lt_div_iff₀ hφpos (by norm_num : (0 : ℝ) < 4)]
        linarith only [hlt]
      refine ⟨hxpos, hx_half, ?_⟩
      rw [hftc_rad _ hxpos (le_of_lt hx_half)]
      have hsq : Real.sqrt (μ / φ) ^ 2 = μ / φ := Real.sq_sqrt (le_of_lt (div_pos hμ hφpos))
      have hinv : 1 / (2 * Real.sqrt (μ / φ)) = Real.sqrt φ / (2 * Real.sqrt μ) := by
        rw [Real.sqrt_div (le_of_lt hμ)]
        have h1 : Real.sqrt μ ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hμ)
        have h2 : Real.sqrt φ ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hφpos)
        field_simp [h1, h2]
      rw [hinv, hsq]
      field_simp [ne_of_gt hμ, ne_of_gt hφpos]; ring
    refine ⟨?_, h_exact⟩
    intro g hg1 hg3 hg_bd
    have hint_diff : IntervalIntegrable
        (fun x => (1 / 4 : ℝ) * φ * (g x / x) - (μ / 4) * (g x / x ^ 3)) volume a (1 / 2) :=
      (hg1.const_mul ((1 / 4 : ℝ) * φ)).sub (hg3.const_mul (μ / 4))
    have hdiff_eq : (∫ x in a..(1 / 2), (1 / 4 : ℝ) * φ * (g x / x)) -
        (μ / 4) * (∫ x in a..(1 / 2), g x / x ^ 3) =
        ∫ x in a..(1 / 2), ((1 / 4 : ℝ) * φ * (g x / x) - (μ / 4) * (g x / x ^ 3)) := by
      rw [← intervalIntegral.integral_const_mul,
        ← intervalIntegral.integral_sub (hg1.const_mul ((1 / 4 : ℝ) * φ)) (hg3.const_mul (μ / 4))]
    by_cases h4μ : 4 * μ ≤ φ
    · simp only [h4μ, ↓reduceIte]
      by_cases hEq : 4 * μ = φ
      · -- At 4μ = φ, the excess is 0 and integrand ≤ 0 on [a, 1/2]
        have hφpos : 0 < φ := by linarith only [hμ, hEq]
        have hzero : (1 / 4 : ℝ) * (φ * Real.log (Real.sqrt φ / (2 * Real.sqrt μ)) + 2 * μ - φ / 2) = 0 := by
          have hsq : Real.sqrt φ = 2 * Real.sqrt μ := by
            rw [← hEq, show 4 * μ = 2 ^ 2 * μ by ring, Real.sqrt_mul (by norm_num),
              Real.sqrt_sq (by norm_num)]
          rw [hsq, div_self (ne_of_gt (mul_pos two_pos (Real.sqrt_pos.mpr hμ))), Real.log_one]
          linarith only [hEq]
        rw [hzero, add_zero]
        have hle0 : (∫ x in a..(1 / 2), ((1 / 4 : ℝ) * φ * (g x / x) - (μ / 4) * (g x / x ^ 3))) ≤ 0 := by
          rw [← intervalIntegral.integral_zero (a := a) (b := 1 / 2)]
          refine intervalIntegral.integral_mono_on ha_half hint_diff intervalIntegrable_const fun x hx => ?_
          have hxpos : 0 < x := lt_of_lt_of_le ha hx.1
          have hx2 : x ^ 2 ≤ 1 / 4 := by nlinarith [hx.1, hx.2, ha]
          have hcoeff : φ / x - μ / x ^ 3 ≤ 0 := by
            have h1 : φ * x ^ 2 ≤ μ := by nlinarith [hx2, hEq, hμ]
            have h3 : (φ * x ^ 2 - μ) / x ^ 3 ≤ 0 :=
              div_nonpos_of_nonpos_of_nonneg (by linarith only [h1]) (by positivity)
            have heq : φ / x - μ / x ^ 3 = (φ * x ^ 2 - μ) / x ^ 3 := by
              field_simp [ne_of_gt hxpos]
            rwa [heq]
          have hrew : (1 / 4 : ℝ) * φ * (g x / x) - (μ / 4) * (g x / x ^ 3) =
              (1 / 4 : ℝ) * (φ / x - μ / x ^ 3) * g x := by ring
          rw [hrew]
          exact mul_nonpos_of_nonpos_of_nonneg
            (mul_nonpos_of_nonneg_of_nonpos (by norm_num) hcoeff) (hg_bd x hx).1
        linarith only [hdiff_eq, hle0]
      · have hlt : 4 * μ < φ := lt_of_le_of_ne h4μ hEq
        obtain ⟨hxpos, hx_half, hstar_eq⟩ := h_exact hlt
        set x_star : ℝ := Real.sqrt (μ / φ)
        have hφpos : 0 < φ := by linarith only [hμ, hlt]
        have hsq_star : x_star ^ 2 = μ / φ := Real.sq_sqrt (le_of_lt (div_pos hμ hφpos))
        set c : ℝ := max a x_star
        have hac : a ≤ c := le_max_left a x_star
        have hxc : x_star ≤ c := le_max_right a x_star
        have hc_half : c ≤ 1 / 2 := max_le ha_half (le_of_lt hx_half)
        have hcpos : 0 < c := lt_of_lt_of_le ha hac
        have hsplit : (∫ x in a..(1 / 2), ((1 / 4 : ℝ) * φ * (g x / x) - (μ / 4) * (g x / x ^ 3))) =
            (∫ x in a..c, ((1 / 4 : ℝ) * φ * (g x / x) - (μ / 4) * (g x / x ^ 3))) +
            (∫ x in c..(1 / 2), ((1 / 4 : ℝ) * φ * (g x / x) - (μ / 4) * (g x / x ^ 3))) :=
          (intervalIntegral.integral_add_adjacent_intervals
            (hint_diff.mono_set (Set.uIcc_subset_uIcc_left (Set.mem_uIcc_of_le hac hc_half)))
            (hint_diff.mono_set (Set.uIcc_subset_uIcc_right (Set.mem_uIcc_of_le hac hc_half)))).symm
        -- First piece [a, c]: integrand ≤ 0 since x ≤ x_star (or empty if a ≥ x_star)
        have hpiece1 : (∫ x in a..c, ((1 / 4 : ℝ) * φ * (g x / x) - (μ / 4) * (g x / x ^ 3))) ≤ 0 := by
          by_cases hax : a ≤ x_star
          · have hc_eq : c = x_star := max_eq_right hax
            rw [hc_eq]
            rw [← intervalIntegral.integral_zero (a := a) (b := x_star)]
            refine intervalIntegral.integral_mono_on hax
              (hint_diff.mono_set (Set.uIcc_subset_uIcc_left
                (Set.mem_uIcc_of_le hax (le_of_lt hx_half))))
              intervalIntegrable_const fun x hx => ?_
            have hxpos' : 0 < x := lt_of_lt_of_le ha hx.1
            have hcoeff : φ / x - μ / x ^ 3 ≤ 0 := by
              have h1 : x ^ 2 ≤ μ / φ := by
                rw [← hsq_star]; exact pow_le_pow_left₀ (le_of_lt hxpos') hx.2 2
              have h2 : φ * x ^ 2 ≤ μ := (le_div_iff₀' hφpos).mp h1
              have heq : φ / x - μ / x ^ 3 = (φ * x ^ 2 - μ) / x ^ 3 := by
                field_simp [ne_of_gt hxpos']
              rw [heq]; exact div_nonpos_of_nonpos_of_nonneg (by linarith only [h2]) (by positivity)
            have hrew : (1 / 4 : ℝ) * φ * (g x / x) - (μ / 4) * (g x / x ^ 3) =
                (1 / 4 : ℝ) * (φ / x - μ / x ^ 3) * g x := by ring
            rw [hrew]
            exact mul_nonpos_of_nonpos_of_nonneg
              (mul_nonpos_of_nonneg_of_nonpos (by norm_num) hcoeff)
              (hg_bd x ⟨hx.1, le_trans hx.2 (le_of_lt hx_half)⟩).1
          · push Not at hax
            have hc_eq : c = a := max_eq_left (le_of_lt hax)
            rw [hc_eq, intervalIntegral.integral_same]
        -- Second piece [c, 1/2]: bounded by integral without g, then extended to [x_star, 1/2]
        have hcont_pos : ContinuousOn (fun x => (1 / 4 : ℝ) * (φ / x - μ / x ^ 3))
            (Set.Icc x_star (1 / 2)) := by
          intro x hx
          have hxne : x ≠ 0 := ne_of_gt (lt_of_lt_of_le hxpos hx.1)
          exact (continuousAt_const.mul
            ((continuousAt_const.div continuousAt_id hxne).sub
              (continuousAt_const.div (continuousAt_id.pow 3) (pow_ne_zero 3 hxne)))).continuousWithinAt
        have hpos_on : ∀ x ∈ Set.Icc x_star (1 / 2), 0 ≤ (1 / 4 : ℝ) * (φ / x - μ / x ^ 3) := by
          intro x hx
          have hxpos' : 0 < x := lt_of_lt_of_le hxpos hx.1
          have h1 : μ / φ ≤ x ^ 2 := by
            rw [← hsq_star]; exact pow_le_pow_left₀ (le_of_lt hxpos) hx.1 2
          have h2 : μ ≤ φ * x ^ 2 := (div_le_iff₀' hφpos).mp h1
          have heq : φ / x - μ / x ^ 3 = (φ * x ^ 2 - μ) / x ^ 3 := by
            field_simp [ne_of_gt hxpos']
          rw [heq]; exact mul_nonneg (by norm_num) (div_nonneg (by linarith only [h2]) (by positivity))
        have hpiece2 : (∫ x in c..(1 / 2), ((1 / 4 : ℝ) * φ * (g x / x) - (μ / 4) * (g x / x ^ 3))) ≤
            ∫ x in c..(1 / 2), (1 / 4 : ℝ) * (φ / x - μ / x ^ 3) := by
          refine intervalIntegral.integral_mono_on hc_half
            (hint_diff.mono_set (Set.uIcc_subset_uIcc_right (Set.mem_uIcc_of_le hac hc_half)))
            ((hcont_pos.mono (Set.Icc_subset_Icc_left hxc)).intervalIntegrable_of_Icc hc_half)
            fun x hx => ?_
          have hnn := hpos_on x ⟨le_trans hxc hx.1, hx.2⟩
          have hg1' := (hg_bd x ⟨le_trans hac hx.1, hx.2⟩).2
          have hrew : (1 / 4 : ℝ) * φ * (g x / x) - (μ / 4) * (g x / x ^ 3) =
              (1 / 4 : ℝ) * (φ / x - μ / x ^ 3) * g x := by ring
          rw [hrew]
          nlinarith only [hnn, hg1']
        have hpiece3 : (∫ x in c..(1 / 2), (1 / 4 : ℝ) * (φ / x - μ / x ^ 3)) ≤
            ∫ x in x_star..(1 / 2), (1 / 4 : ℝ) * (φ / x - μ / x ^ 3) := by
          have hint_all : IntervalIntegrable (fun x => (1 / 4 : ℝ) * (φ / x - μ / x ^ 3))
              volume x_star (1 / 2) :=
            hcont_pos.intervalIntegrable_of_Icc (le_of_lt hx_half)
          have hadd := intervalIntegral.integral_add_adjacent_intervals
            (hint_all.mono_set (Set.uIcc_subset_uIcc_left (Set.mem_uIcc_of_le hxc hc_half)))
            (hint_all.mono_set (Set.uIcc_subset_uIcc_right (Set.mem_uIcc_of_le hxc hc_half)))
          have hnn_pre : 0 ≤ ∫ x in x_star..c, (1 / 4 : ℝ) * (φ / x - μ / x ^ 3) :=
            intervalIntegral.integral_nonneg hxc fun x hx =>
              hpos_on x ⟨hx.1, le_trans hx.2 hc_half⟩
          linarith only [hadd, hnn_pre]
        linarith only [hdiff_eq, hsplit, hpiece1, hpiece2, hpiece3, hstar_eq]
    · simp only [h4μ, ↓reduceIte, add_zero]
      push Not at h4μ
      have hle0 : (∫ x in a..(1 / 2), ((1 / 4 : ℝ) * φ * (g x / x) - (μ / 4) * (g x / x ^ 3))) ≤ 0 := by
        rw [← intervalIntegral.integral_zero (a := a) (b := 1 / 2) (μ := volume)]
        refine intervalIntegral.integral_mono_on ha_half hint_diff intervalIntegrable_const fun x hx => ?_
        have hxpos : 0 < x := lt_of_lt_of_le ha hx.1
        have hx2 : x ^ 2 ≤ 1 / 4 := by nlinarith [hx.1, hx.2, ha]
        have hcoeff : φ / x - μ / x ^ 3 ≤ 0 := by
          have h1 : φ * x ^ 2 ≤ μ := by nlinarith [hx2, h4μ, hφ_nn]
          have heq : φ / x - μ / x ^ 3 = (φ * x ^ 2 - μ) / x ^ 3 := by
            field_simp [ne_of_gt hxpos]
          rw [heq]; exact div_nonpos_of_nonpos_of_nonneg (by linarith only [h1]) (by positivity)
        have hrew : (1 / 4 : ℝ) * φ * (g x / x) - (μ / 4) * (g x / x ^ 3) =
            (1 / 4 : ℝ) * (φ / x - μ / x ^ 3) * g x := by ring
        rw [hrew]
        exact mul_nonpos_of_nonpos_of_nonneg
          (mul_nonpos_of_nonneg_of_nonpos (by norm_num) hcoeff) (hg_bd x hx).1
      linarith only [hdiff_eq, hle0]
  refine ⟨?_, ?_, ?_, ?_⟩
  · -- Part (a): Exact 5D biharmonic full-z cancellation, sign switch, inflow prefactor & outer integral
    intro A hA
    have hsymm : ∀ L : ℝ, 0 ≤ L →
        (∫ s in (-L)..L, biharmonicKernel5D A s) = -(2 * L / (A + L ^ 2) ^ (3 / 2 : ℝ)) := by
      intro L hL
      rw [hK_int hA (by linarith only [hL])]
      unfold biharmonicAntideriv5D
      rw [neg_sq]; ring
    have hhalf_in : ∀ L : ℝ, Real.sqrt (A / 2) ≤ L →
        2 * (∫ s in (Real.sqrt (A / 2))..L, biharmonicKernel5D A s) =
          4 / (3 * Real.sqrt 3 * A) - 2 * L / (A + L ^ 2) ^ (3 / 2 : ℝ) := by
      intro L hL
      rw [hK_int hA hL, biharmonicAntideriv5D_at_switch hA]
      unfold biharmonicAntideriv5D; ring
    refine ⟨fun s => biharmonicKernel5D_hasDerivAt hA, hsymm, ?_, ?_, ?_, ?_, ?_, hhalf_in, ?_, ?_, ?_⟩
    · have hneg := (htail_zero A hA).neg
      rw [neg_zero] at hneg
      refine hneg.congr' ?_
      filter_upwards [eventually_ge_atTop (0 : ℝ)] with L hL
      exact (hsymm L hL).symm
    · intro s hs
      unfold biharmonicKernel5D
      have hsq : s ^ 2 < A / 2 := by
        have h := mul_self_lt_mul_self (abs_nonneg s) hs
        rw [← sq, sq_abs, ← sq, Real.sq_sqrt (by positivity)] at h; exact h
      exact div_neg_of_neg_of_pos (by linarith only [hsq]) (Real.rpow_pos_of_pos (by positivity) _)
    · intro s hs
      unfold biharmonicKernel5D
      have hsq : s ^ 2 = A / 2 := by
        have h : |s| ^ 2 = Real.sqrt (A / 2) ^ 2 := congrArg (· ^ 2) hs
        rw [sq_abs, Real.sq_sqrt (by positivity)] at h; exact h
      rw [hsq]; ring
    · intro s hs
      unfold biharmonicKernel5D
      have hsq : A / 2 < s ^ 2 := by
        have h := mul_self_lt_mul_self (Real.sqrt_nonneg _) hs
        rw [← sq, ← sq, sq_abs, Real.sq_sqrt (by positivity)] at h; exact h
      exact div_pos (by linarith only [hsq]) (Real.rpow_pos_of_pos (by positivity) _)
    · rw [hK_int hA (Real.sqrt_nonneg _), biharmonicAntideriv5D_at_switch hA]
      unfold biharmonicAntideriv5D
      simp only [zero_div, neg_zero, sub_zero]; ring
    · have hlim := (tendsto_const_nhds (x := 4 / (3 * Real.sqrt 3 * A))).sub (htail_zero A hA)
      rw [sub_zero] at hlim
      refine hlim.congr' ?_
      filter_upwards [eventually_ge_atTop (Real.sqrt (A / 2))] with L hL
      exact (hhalf_in L hL).symm
    · have hpi : Real.pi ≠ 0 := Real.pi_ne_zero
      have h3 : Real.sqrt 3 ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr (by norm_num))
      field_simp [hpi, h3]; ring
    · intro R hR
      have houter : ∀ L : ℝ, R ≤ L → (∫ ρ in R..L, R ^ 2 / ρ ^ 3) = 1 / 2 - R ^ 2 / (2 * L ^ 2) := by
        intro L hRL
        let H : ℝ → ℝ := fun ρ => -(R ^ 2 / (2 * ρ ^ 2))
        have hH : ∀ ρ ∈ Set.uIcc R L, HasDerivAt H (R ^ 2 / ρ ^ 3) ρ := by
          intro ρ hρ
          rw [Set.uIcc_of_le hRL] at hρ
          have hρne : ρ ≠ 0 := ne_of_gt (lt_of_lt_of_le hR hρ.1)
          have hd_den : HasDerivAt (fun t : ℝ => 2 * t ^ 2) (4 * ρ) ρ := by
            refine (((hasDerivAt_id' ρ).pow 2).const_mul 2).congr_deriv ?_; ring
          refine (((hasDerivAt_const ρ (R ^ 2)).fun_div hd_den (by positivity)).neg).congr_deriv ?_
          field_simp [hρne]; ring
        have hcont_o : ContinuousOn (fun ρ => R ^ 2 / ρ ^ 3) (Set.Icc R L) := by
          intro ρ hρ
          have hρne : ρ ≠ 0 := ne_of_gt (lt_of_lt_of_le hR hρ.1)
          exact (continuousAt_const.div (continuousAt_id.pow 3) (pow_ne_zero 3 hρne)).continuousWithinAt
        rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hH
          (hcont_o.intervalIntegrable_of_Icc hRL)]
        dsimp only [H]
        have hRne : R ≠ 0 := ne_of_gt hR
        field_simp [hRne]; ring
      refine ⟨houter, ?_, ?_⟩
      · have h0 : Tendsto (fun L : ℝ => R ^ 2 / (2 * L ^ 2)) atTop (nhds 0) := by
          have h1 : Tendsto (fun L : ℝ => (L ^ 2)⁻¹) atTop (nhds 0) :=
            tendsto_inv_atTop_zero.comp (tendsto_pow_atTop (by norm_num : 2 ≠ 0))
          have h2 := h1.const_mul (R ^ 2 / 2)
          rw [mul_zero] at h2
          refine h2.congr fun L => by ring
        have hlim := (tendsto_const_nhds (x := (1 / 2 : ℝ))).sub h0
        rw [sub_zero] at hlim
        refine hlim.congr' ?_
        filter_upwards [eventually_ge_atTop R] with L hL
        exact (houter L hL).symm
      · have h3 : Real.sqrt 3 ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr (by norm_num))
        field_simp [h3]; ring
  · -- Part (b1): Radial Neyman–Pearson Lagrange duality with exact indicator attainment
    intro y μ a hy hμ ha ha_half
    exact ⟨biharmonicKernel5D_unit_le_max hy, biharmonicKernel5D_unit_at_peak,
      (h_rad_dual y μ a hy hμ ha ha_half).1, (h_rad_dual y μ a hy hμ ha ha_half).2⟩
  · -- Part (b2): Global non-asymptotic Neyman–Pearson bathtub cap
    intro R D D_θ ν Γ₀ L a g hR hD hDθ hν hΓ₀ hL ha ha_half hD_le hg_bd hg_int
      J_rad D_rad hJ_int hD_int hLam_le
    dsimp only [J_rad, D_rad] at hJ_int hD_int hLam_le ⊢
    set Λ : ℝ := ∫ y in (Real.sqrt (1 / 2))..L, ∫ x in a..(1 / 2), g x y / x ^ 3
    set φ_max : ℝ := 8 * Real.sqrt 10 / 125
    have hφmax_pos : 0 < φ_max := by positivity
    have hΛ_nn : 0 ≤ Λ := by
      refine intervalIntegral.integral_nonneg hL fun y hy => ?_
      refine intervalIntegral.integral_nonneg ha_half fun x hx => ?_
      have hxpos : 0 < x := lt_of_lt_of_le ha hx.1
      exact div_nonneg (hg_bd y hy x hx).1 (by positivity)
    set M : ℝ := 1 + 3 * Real.sqrt 3 * φ_max / 4 * Λ
    have hM_ge1 : 1 ≤ M := by
      have : 0 ≤ 3 * Real.sqrt 3 * φ_max / 4 * Λ := by positivity
      linarith only [this, show M = 1 + 3 * Real.sqrt 3 * φ_max / 4 * Λ from rfl]
    have hM_pos : 0 < M := lt_of_lt_of_le zero_lt_one hM_ge1
    set μ : ℝ := φ_max / (4 * M)
    have hμ_pos : 0 < μ := div_pos hφmax_pos (by positivity)
    have h4μ_eq : 4 * μ = φ_max / M := by unfold μ; field_simp [ne_of_gt hM_pos]
    have hM_log_nn : 0 ≤ Real.log M - 1 + M⁻¹ := (log_sub_one_add_inv_mono hM_ge1 le_rfl).1
    -- Pointwise y-slice inequality
    have hslice : ∀ y ∈ Set.Icc (Real.sqrt (1 / 2)) L,
        (∫ x in a..(1 / 2), (1 / 4 : ℝ) * biharmonicKernel5D 1 y * (g x y / x)) ≤
          (μ / 4) * (∫ x in a..(1 / 2), g x y / x ^ 3) +
            (1 / 8 : ℝ) * (Real.log M - 1 + M⁻¹) * biharmonicKernel5D 1 y := by
      intro y hy
      have h1 := (h_rad_dual y μ a hy.1 hμ_pos ha ha_half).1 (fun x => g x y)
        (hg_int y hy).1 (hg_int y hy).2 (fun x hx => hg_bd y hy x hx)
      set φ : ℝ := biharmonicKernel5D 1 y
      have hφ_le : φ ≤ φ_max := biharmonicKernel5D_unit_le_max hy.1
      have hy2 : (1 / 2 : ℝ) ≤ y ^ 2 := by
        have h := mul_self_le_mul_self (Real.sqrt_nonneg _) hy.1
        rw [← sq, ← sq, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 1 / 2)] at h; exact h
      have hφ_nn : 0 ≤ φ := by
        unfold φ biharmonicKernel5D
        exact div_nonneg (by linarith only [hy2]) (le_of_lt (Real.rpow_pos_of_pos (by positivity) _))
      have hextra : (if 4 * μ ≤ φ then
            (1 / 4 : ℝ) * (φ * Real.log (Real.sqrt φ / (2 * Real.sqrt μ)) + 2 * μ - φ / 2)
          else 0) ≤ (1 / 8 : ℝ) * (Real.log M - 1 + M⁻¹) * φ := by
        by_cases h4 : 4 * μ ≤ φ
        · simp only [h4, ↓reduceIte]
          have hφpos : 0 < φ := lt_of_lt_of_le (by positivity) h4
          set z : ℝ := φ / (4 * μ)
          have hz_ge1 : 1 ≤ z := (one_le_div (by positivity)).mpr h4
          have hz_leM : z ≤ M := by
            unfold z
            rw [div_le_iff₀ (by positivity), h4μ_eq]
            have : φ_max / M * M = φ_max := div_mul_cancel₀ _ (ne_of_gt hM_pos)
            linarith only [hφ_le, this]
          have hmono := (log_sub_one_add_inv_mono hz_ge1 hz_leM).2
          have hlog_half : Real.log (Real.sqrt φ / (2 * Real.sqrt μ)) = (1 / 2 : ℝ) * Real.log z := by
            have hsq_z : (Real.sqrt φ / (2 * Real.sqrt μ)) ^ 2 = z := by
              rw [div_pow, mul_pow, Real.sq_sqrt (le_of_lt hφpos), Real.sq_sqrt (le_of_lt hμ_pos)]
              unfold z; ring
            have hpos_l : 0 < Real.sqrt φ / (2 * Real.sqrt μ) :=
              div_pos (Real.sqrt_pos.mpr hφpos) (mul_pos two_pos (Real.sqrt_pos.mpr hμ_pos))
            have h2 := Real.log_pow (Real.sqrt φ / (2 * Real.sqrt μ)) 2
            rw [hsq_z] at h2
            push_cast at h2; linarith only [h2]
          have hrew : (1 / 4 : ℝ) * (φ * Real.log (Real.sqrt φ / (2 * Real.sqrt μ)) + 2 * μ - φ / 2) =
              (1 / 8 : ℝ) * φ * (Real.log z - 1 + z⁻¹) := by
            rw [hlog_half]
            unfold z
            field_simp [ne_of_gt hφpos, ne_of_gt hμ_pos]; ring
          rw [hrew]
          have hmul := mul_le_mul_of_nonneg_left hmono (by positivity : 0 ≤ (1 / 8 : ℝ) * φ)
          linarith only [hmul]
        · simp only [h4, ↓reduceIte]
          exact mul_nonneg (mul_nonneg (by norm_num) hM_log_nn) hφ_nn
      linarith only [h1, hextra]
    -- Integrate over y ∈ [1/√2, L]
    have hK_int_ub : (∫ y in (Real.sqrt (1 / 2))..L, biharmonicKernel5D 1 y) ≤ 2 / (3 * Real.sqrt 3) := by
      rw [hK_int zero_lt_one hL, biharmonicAntideriv5D_at_switch zero_lt_one]
      unfold biharmonicAntideriv5D
      have hL0 : 0 ≤ L := le_trans (Real.sqrt_nonneg _) hL
      have htail_nn : 0 ≤ L / (1 + L ^ 2) ^ (3 / 2 : ℝ) :=
        div_nonneg hL0 (le_of_lt (Real.rpow_pos_of_pos (by positivity) _))
      have h1 : 2 / (3 * Real.sqrt 3 * 1) = 2 / (3 * Real.sqrt 3) := by ring
      linarith only [htail_nn, h1]
    have hK_integrable : IntervalIntegrable (biharmonicKernel5D 1) volume (Real.sqrt (1 / 2)) L :=
      (biharmonicKernel5D_continuousOn zero_lt_one).intervalIntegrable_of_Icc hL
    have hJ_le_M : (∫ y in (Real.sqrt (1 / 2))..L,
          ∫ x in a..(1 / 2), (1 / 4 : ℝ) * biharmonicKernel5D 1 y * (g x y / x)) ≤
        (μ / 4) * Λ + (1 / 8 : ℝ) * (Real.log M - 1 + M⁻¹) * (2 / (3 * Real.sqrt 3)) := by
      have hmono := intervalIntegral.integral_mono_on hL hJ_int
        ((hD_int.const_mul (μ / 4)).add
          (hK_integrable.const_mul ((1 / 8 : ℝ) * (Real.log M - 1 + M⁻¹)))) hslice
      rw [intervalIntegral.integral_add (hD_int.const_mul (μ / 4))
        (hK_integrable.const_mul ((1 / 8 : ℝ) * (Real.log M - 1 + M⁻¹))),
        intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul] at hmono
      have hmul := mul_le_mul_of_nonneg_left hK_int_ub
        (mul_nonneg (by norm_num : (0 : ℝ) ≤ 1 / 8) hM_log_nn)
      linarith only [hmono, hmul]
    have hcollapse : (μ / 4) * Λ + (1 / 8 : ℝ) * (Real.log M - 1 + M⁻¹) * (2 / (3 * Real.sqrt 3)) =
        (1 / (12 * Real.sqrt 3)) * Real.log M := by
      have h3ne : Real.sqrt 3 ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr (by norm_num))
      have hMne : M ≠ 0 := ne_of_gt hM_pos
      have h1 : (μ / 4) * Λ = (1 / (12 * Real.sqrt 3)) * ((3 * Real.sqrt 3 * φ_max / 4 * Λ) / M) := by
        unfold μ; field_simp [h3ne, hMne]; ring
      have h2 : (1 / 8 : ℝ) * (Real.log M - 1 + M⁻¹) * (2 / (3 * Real.sqrt 3)) =
          (1 / (12 * Real.sqrt 3)) * (Real.log M - 1 + 1 / M) := by
        field_simp [h3ne, hMne]; ring
      have h3 : 1 / M + (3 * Real.sqrt 3 * φ_max / 4 * Λ) / M = 1 := by
        rw [← add_div, show 1 + 3 * Real.sqrt 3 * φ_max / 4 * Λ = M by rfl, div_self hMne]
      rw [h1, h2]
      calc (1 / (12 * Real.sqrt 3)) * ((3 * Real.sqrt 3 * φ_max / 4 * Λ) / M) +
            (1 / (12 * Real.sqrt 3)) * (Real.log M - 1 + 1 / M)
          = (1 / (12 * Real.sqrt 3)) *
              (Real.log M - 1 + (1 / M + (3 * Real.sqrt 3 * φ_max / 4 * Λ) / M)) := by ring
        _ = (1 / (12 * Real.sqrt 3)) * Real.log M := by rw [h3]; ring
    have hcoeff_eq : 3 * Real.sqrt 3 * φ_max / 8 = 3 * Real.sqrt 30 / 125 := by
      unfold φ_max
      have hsq30 : Real.sqrt 3 * Real.sqrt 10 = Real.sqrt 30 := by
        rw [← Real.sqrt_mul (by norm_num)]; norm_num
      nlinarith [hsq30]
    have hM_le_RD : M ≤ 1 + 3 * Real.sqrt 30 / 125 * (R * D / Γ₀ ^ 2) := by
      have h1 : 3 * Real.sqrt 3 * φ_max / 4 * Λ = (3 * Real.sqrt 3 * φ_max / 8) * (2 * Λ) := by ring
      rw [show M = 1 + 3 * Real.sqrt 3 * φ_max / 4 * Λ from rfl, h1, hcoeff_eq]
      have h2 := mul_le_mul_of_nonneg_left hLam_le (by positivity : 0 ≤ 3 * Real.sqrt 30 / 125)
      linarith only [h2]
    have hJ_sharp : (∫ y in (Real.sqrt (1 / 2))..L,
          ∫ x in a..(1 / 2), (1 / 4 : ℝ) * biharmonicKernel5D 1 y * (g x y / x)) ≤
        (1 / (12 * Real.sqrt 3)) * Real.log (1 + 3 * Real.sqrt 30 / 125 * (R * D / Γ₀ ^ 2)) := by
      have hlog_le : Real.log M ≤ Real.log (1 + 3 * Real.sqrt 30 / 125 * (R * D / Γ₀ ^ 2)) :=
        Real.log_le_log hM_pos hM_le_RD
      have hmul := mul_le_mul_of_nonneg_left hlog_le (by positivity : 0 ≤ 1 / (12 * Real.sqrt 3))
      linarith only [hJ_le_M, hcollapse, hmul]
    refine ⟨hJ_sharp, ?_⟩
    have hclean := log_bathtub_clean_ub (X := R * D / Γ₀ ^ 2) (by positivity)
    have hD_ratio_le : R * D / Γ₀ ^ 2 / 8 ≤ R * D_θ / (16 * Real.pi * ν * Γ₀ ^ 2) := by
      have h1 : D ≤ D_θ / (2 * Real.pi * ν) := (le_div_iff₀ (by positivity)).mpr (by linarith only [hD_le])
      have h2 : R * D / Γ₀ ^ 2 / 8 = (R / (8 * Γ₀ ^ 2)) * D := by ring
      have h3 : R * D_θ / (16 * Real.pi * ν * Γ₀ ^ 2) =
          (R / (8 * Γ₀ ^ 2)) * (D_θ / (2 * Real.pi * ν)) := by
        have hpi : Real.pi ≠ 0 := Real.pi_ne_zero
        field_simp [hpi, ne_of_gt hν, ne_of_gt hΓ₀]; ring
      rw [h2, h3]
      exact mul_le_mul_of_nonneg_left h1 (by positivity)
    have hlogPos_le : logPos (R * D / Γ₀ ^ 2 / 8) ≤ logPos (R * D_θ / (16 * Real.pi * ν * Γ₀ ^ 2)) := by
      unfold logPos
      by_cases hD0 : D = 0
      · rw [hD0, mul_zero, zero_div, zero_div, Real.log_zero, max_self]
        exact le_max_left 0 _
      · have hDpos : 0 < D := lt_of_le_of_ne hD (Ne.symm hD0)
        exact max_le_max_left 0 (Real.log_le_log (by positivity) hD_ratio_le)
    have hJ_clean : (∫ y in (Real.sqrt (1 / 2))..L,
          ∫ x in a..(1 / 2), (1 / 4 : ℝ) * biharmonicKernel5D 1 y * (g x y / x)) ≤
        (1 / (12 * Real.sqrt 3)) * (logPos (R * D_θ / (16 * Real.pi * ν * Γ₀ ^ 2)) + 1) := by
      have hle' : Real.log (1 + 3 * Real.sqrt 30 / 125 * (R * D / Γ₀ ^ 2)) ≤
          logPos (R * D_θ / (16 * Real.pi * ν * Γ₀ ^ 2)) + 1 := by
        linarith only [hclean, hlogPos_le]
      have hmul := mul_le_mul_of_nonneg_left hle' (by positivity : 0 ≤ 1 / (12 * Real.sqrt 3))
      exact le_trans hJ_sharp hmul
    have hmul_Re := mul_le_mul_of_nonneg_left hJ_clean (sq_nonneg (Γ₀ / ν))
    have hrew : (Γ₀ / ν) ^ 2 * ((1 / (12 * Real.sqrt 3)) *
        (logPos (R * D_θ / (16 * Real.pi * ν * Γ₀ ^ 2)) + 1)) =
        (Γ₀ / ν) ^ 2 / (12 * Real.sqrt 3) *
        (logPos (R * D_θ / (16 * Real.pi * ν * Γ₀ ^ 2)) + 1) := by ring
    linarith only [hmul_Re, hrew]
  · -- Part (b3): Exponential time-integrated shell bounds
    intro T ν Γ₀ E₀ R D_θ Pe_bih hT hν hΓ₀ hE₀ Re_Γ N_eff hRD hDθ_int hE_le
    dsimp only [N_eff] at *
    have hRe_pos : 0 < Re_Γ := div_pos hΓ₀ hν
    have h3pos : 0 < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
    have h3ne : Real.sqrt 3 ≠ 0 := ne_of_gt h3pos
    have hRe_ne : Re_Γ ≠ 0 := ne_of_gt hRe_pos
    have h2N_rel : ∀ t, 2 * (Pe_bih t / (Re_Γ ^ 2 / (6 * Real.sqrt 3))) =
        Pe_bih t / (Re_Γ ^ 2 / (12 * Real.sqrt 3)) := by
      intro t; field_simp [hRe_ne, h3ne]; ring
    have he_gt : (5 / 2 : ℝ) < Real.exp 1 := exp_one_gt_five_halves
    have hpi_gt : (3 : ℝ) < Real.pi := lt_trans (by norm_num) pi_gt_314
    refine ⟨?_, ?_⟩
    · intro hcap hint_sub
      have hpt : ∀ t ∈ Set.Icc 0 T,
          (Real.exp (2 * (Pe_bih t / (Re_Γ ^ 2 / (6 * Real.sqrt 3)))) - 1) / R t ≤
            (3 * Real.sqrt 30 / (250 * Real.pi * ν * Γ₀ ^ 2)) * D_θ t := by
        intro t ht
        have hRt : 0 < R t := (hRD t ht).1
        have hDt : 0 ≤ D_θ t := (hRD t ht).2
        have h2N : 2 * (Pe_bih t / (Re_Γ ^ 2 / (6 * Real.sqrt 3))) ≤
            Real.log (1 + 3 * Real.sqrt 30 / (250 * Real.pi) * (R t * D_θ t / (ν * Γ₀ ^ 2))) := by
          rw [h2N_rel t]
          exact (div_le_iff₀' (by positivity)).mpr (hcap t ht)
        have hexp_le := Real.exp_le_exp.mpr h2N
        rw [Real.exp_log (by positivity)] at hexp_le
        have hsub : Real.exp (2 * (Pe_bih t / (Re_Γ ^ 2 / (6 * Real.sqrt 3)))) - 1 ≤
            3 * Real.sqrt 30 / (250 * Real.pi) * (R t * D_θ t / (ν * Γ₀ ^ 2)) := by
          linarith only [hexp_le]
        have hdiv := div_le_div_of_nonneg_right hsub (le_of_lt hRt)
        have hrew : 3 * Real.sqrt 30 / (250 * Real.pi) * (R t * D_θ t / (ν * Γ₀ ^ 2)) / R t =
            (3 * Real.sqrt 30 / (250 * Real.pi * ν * Γ₀ ^ 2)) * D_θ t := by
          field_simp [ne_of_gt hRt, Real.pi_ne_zero, ne_of_gt hν, ne_of_gt hΓ₀]
        rwa [hrew] at hdiv
      have hmono := intervalIntegral.integral_mono_on hT hint_sub
        (hDθ_int.const_mul (3 * Real.sqrt 30 / (250 * Real.pi * ν * Γ₀ ^ 2))) hpt
      rw [intervalIntegral.integral_const_mul] at hmono
      have h1 : (∫ t in (0 : ℝ)..T,
            (Real.exp (2 * (Pe_bih t / (Re_Γ ^ 2 / (6 * Real.sqrt 3)))) - 1) / R t) ≤
          (3 * Real.sqrt 30 / (250 * Real.pi)) * (E₀ / (ν * Γ₀ ^ 2)) := by
        have hmul := mul_le_mul_of_nonneg_left hE_le
          (by positivity : 0 ≤ 3 * Real.sqrt 30 / (250 * Real.pi * ν * Γ₀ ^ 2))
        have hrew : 3 * Real.sqrt 30 / (250 * Real.pi * ν * Γ₀ ^ 2) * E₀ =
            (3 * Real.sqrt 30 / (250 * Real.pi)) * (E₀ / (ν * Γ₀ ^ 2)) := by ring
        linarith only [hmono, hmul, hrew]
      refine ⟨h1, ?_⟩
      have hconst_le : 3 * Real.sqrt 30 / (250 * Real.pi) ≤ 8 * Real.exp 1 ^ 2 := by
        have hsq30 : Real.sqrt 30 < 6 := by
          rw [show (6 : ℝ) = Real.sqrt 36 by
            rw [show (36 : ℝ) = 6 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]]
          exact Real.sqrt_lt_sqrt (by norm_num) (by norm_num)
        have h1 : 3 * Real.sqrt 30 / (250 * Real.pi) < 1 := by
          rw [div_lt_one (by positivity)]; nlinarith only [hsq30, hpi_gt]
        nlinarith only [h1, he_gt]
      have hmul := mul_le_mul_of_nonneg_right hconst_le (by positivity : 0 ≤ E₀ / (ν * Γ₀ ^ 2))
      have hrew : 8 * Real.exp 1 ^ 2 * (E₀ / (ν * Γ₀ ^ 2)) =
          8 * Real.exp 1 ^ 2 * E₀ / (ν * Γ₀ ^ 2) := by ring
      linarith only [hmul, hrew]
    · intro hact hint_exp
      have hpt : ∀ t ∈ Set.Icc 0 T,
          Real.exp (2 * (Pe_bih t / (Re_Γ ^ 2 / (6 * Real.sqrt 3)))) / R t ≤
            (Real.exp 1 / (16 * Real.pi * ν * Γ₀ ^ 2)) * D_θ t := by
        intro t ht
        have hRt : 0 < R t := (hRD t ht).1
        have hDt : 0 ≤ D_θ t := (hRD t ht).2
        have h2N : 2 * (Pe_bih t / (Re_Γ ^ 2 / (6 * Real.sqrt 3))) ≤
            logPos (R t * D_θ t / (16 * Real.pi * ν * Γ₀ ^ 2)) + 1 := by
          rw [h2N_rel t]
          exact (div_le_iff₀' (by positivity)).mpr (hact t ht).1
        -- Active condition N_eff > 1/2 forces logPos(u) > 0, hence u > 1 and logPos(u) = log u!
        have h1_lt : 1 < 2 * (Pe_bih t / (Re_Γ ^ 2 / (6 * Real.sqrt 3))) := by
          linarith only [(hact t ht).2]
        have hlp_pos : 0 < logPos (R t * D_θ t / (16 * Real.pi * ν * Γ₀ ^ 2)) := by
          linarith only [h1_lt, h2N]
        have hlog_pos : 0 < Real.log (R t * D_θ t / (16 * Real.pi * ν * Γ₀ ^ 2)) := by
          unfold logPos at hlp_pos
          rcases lt_max_iff.mp hlp_pos with h0 | hlog
          · exact absurd h0 (lt_irrefl 0)
          · exact hlog
        have hu_pos : 0 < R t * D_θ t / (16 * Real.pi * ν * Γ₀ ^ 2) := by
          by_contra hle
          push Not at hle
          have h0 : R t * D_θ t / (16 * Real.pi * ν * Γ₀ ^ 2) = 0 :=
            le_antisymm hle (by positivity)
          rw [h0, Real.log_zero] at hlog_pos
          exact lt_irrefl 0 hlog_pos
        have hlp_eq : logPos (R t * D_θ t / (16 * Real.pi * ν * Γ₀ ^ 2)) =
            Real.log (R t * D_θ t / (16 * Real.pi * ν * Γ₀ ^ 2)) :=
          max_eq_right (le_of_lt hlog_pos)
        rw [hlp_eq] at h2N
        have hexp_le := Real.exp_le_exp.mpr h2N
        rw [Real.exp_add, Real.exp_log hu_pos] at hexp_le
        have hdiv := div_le_div_of_nonneg_right hexp_le (le_of_lt hRt)
        have hrew : R t * D_θ t / (16 * Real.pi * ν * Γ₀ ^ 2) * Real.exp 1 / R t =
            (Real.exp 1 / (16 * Real.pi * ν * Γ₀ ^ 2)) * D_θ t := by
          field_simp [ne_of_gt hRt, Real.pi_ne_zero, ne_of_gt hν, ne_of_gt hΓ₀]
        rwa [hrew] at hdiv
      have hmono := intervalIntegral.integral_mono_on hT hint_exp
        (hDθ_int.const_mul (Real.exp 1 / (16 * Real.pi * ν * Γ₀ ^ 2))) hpt
      rw [intervalIntegral.integral_const_mul] at hmono
      have h1 : (∫ t in (0 : ℝ)..T,
            Real.exp (2 * (Pe_bih t / (Re_Γ ^ 2 / (6 * Real.sqrt 3)))) / R t) ≤
          (Real.exp 1 / (16 * Real.pi)) * (E₀ / (ν * Γ₀ ^ 2)) := by
        have hmul := mul_le_mul_of_nonneg_left hE_le
          (by positivity : 0 ≤ Real.exp 1 / (16 * Real.pi * ν * Γ₀ ^ 2))
        have hrew : Real.exp 1 / (16 * Real.pi * ν * Γ₀ ^ 2) * E₀ =
            (Real.exp 1 / (16 * Real.pi)) * (E₀ / (ν * Γ₀ ^ 2)) := by ring
        linarith only [hmono, hmul, hrew]
      have h2 : (Real.exp 1 / (16 * Real.pi)) * (E₀ / (ν * Γ₀ ^ 2)) ≤
          8 * Real.exp 1 ^ 2 * E₀ / (ν * Γ₀ ^ 2) := by
        have hc : Real.exp 1 / (16 * Real.pi) ≤ 8 * Real.exp 1 ^ 2 := by
          rw [div_le_iff₀ (by positivity)]
          nlinarith only [he_gt, hpi_gt]
        have hmul := mul_le_mul_of_nonneg_right hc (by positivity : 0 ≤ E₀ / (ν * Γ₀ ^ 2))
        have hrew : 8 * Real.exp 1 ^ 2 * (E₀ / (ν * Γ₀ ^ 2)) =
            8 * Real.exp 1 ^ 2 * E₀ / (ν * Γ₀ ^ 2) := by ring
        linarith only [hmul, hrew]
      have h3 : 8 * Real.exp 1 ^ 2 * E₀ / (ν * Γ₀ ^ 2) =
          8 * Real.exp 1 ^ 2 * Re_Γ * (E₀ / Γ₀ ^ 3) := by
        unfold Re_Γ; field_simp [ne_of_gt hν, ne_of_gt hΓ₀]
      exact ⟨h1, h2, h3⟩

-- ============================================================================
-- Section 3: Theorem 71 — Kelvin–Lamb Capacity Bound & Exponent Ceiling 2p + c_R ≤ 1
-- ============================================================================

/-- **Theorem 71 (Radial Logarithmic Dirichlet Capacity, Time-Integrated Kelvin–Lamb Bounds,
and Aspect-Ratio-Free Exponent Ceiling `2p + c_R ≤ 1`):**
1. **Exact radial logarithmic Dirichlet capacity (`HasDerivAt` / FTC):**
   On any annulus `[ρ, R_out]` (`0 < ρ < R_out`), every `C¹` profile `w` with `w(ρ) = W` and
   `w(R_out) = 0` satisfies the exact square-deficit identity
   `∫_ρ^{R_out} s (w'(s))² ds - W² / ln(R_out / ρ) = ∫_ρ^{R_out} s (w'(s) + W / (s ln(R_out / ρ)))² ds ≥ 0`,
   hence `∫_ρ^{R_out} s (w'(s))² ds ≥ W² / ln(R_out / ρ)` with exact equality attained by
   `w_*(s) = W ln(R_out / s) / ln(R_out / ρ)`.
2. **Time-integrated Kelvin–Lamb capacity inequalities & aspect-ratio-free ceiling `2p + c_R ≤ 1`:**
   - For `0 < ρ < R`, the Kelvin–Lamb log factor satisfies `ln(8 R / ρ) - 2 > 0` (`e² < 8`).
   - From `D_*(t) ≥ 4π²ν W(t)² / (R(t) (ln(8 R(t)/ρ(t)) - 2))` and `∫_a^b D_*(t) dt ≤ E₀`,
     setting `W = ν Pe_r` and `W = Γ_core` certifies both time-integrated Kelvin–Lamb bounds
     `∫_a^b Pe_r² / (R (ln(8R/ρ) - 2)) ≤ E₀ / (4π²ν³)` and
     `∫_a^b Γ_core² / (R (ln(8R/ρ) - 2)) ≤ E₀ / (4π²ν)`.
   - **Aspect-ratio-free exponent ceiling:** If algebraic blowup satisfies `Pe_r(τ) ≥ c_P τ^(-p)`,
     `0 < R(τ) ≤ c_r τ^(c_R)`, and `0 < ln(8 R(τ)/ρ(τ)) - 2 ≤ C_L ln(T₀ / τ)` on `(0, T]`
     (`0 < T < T₀`) with uniform capacity integral bound `≤ B` on `[ε, T]` for all `0 < ε < T`,
     then unconditionally **`2p + c_R ≤ 1`** (with NO isotropic assumption `δ_r = δ_z`!).
   - Under advective balance `p = 1 - 2 c_R`, `2p + c_R ≤ 1` forces `c_R ≥ 1/3` and `p ≤ 1/3`,
     uniquely reproducing Escape Hatch #1's triple point `(c_R, p) = (1/3, 1/3)` at equality. -/
theorem kelvin_lamb_capacity_bound_and_aspect_free_exponent_ceiling :
    -- Part (a): Exact radial logarithmic Dirichlet capacity & minimizer attainment
    (∀ (ρ R_out W : ℝ), 0 < ρ → ρ < R_out →
      0 < Real.log (R_out / ρ) ∧
      (∀ w w' : ℝ → ℝ,
        (∀ s ∈ Set.uIcc ρ R_out, HasDerivAt w (w' s) s) →
        ContinuousOn w' (Set.Icc ρ R_out) →
        w ρ = W → w R_out = 0 →
        (∫ s in ρ..R_out, s * (w' s) ^ 2) - W ^ 2 / Real.log (R_out / ρ) =
          ∫ s in ρ..R_out, s * (w' s + W / (s * Real.log (R_out / ρ))) ^ 2 ∧
        W ^ 2 / Real.log (R_out / ρ) ≤ ∫ s in ρ..R_out, s * (w' s) ^ 2) ∧
      (logCapacityProfile ρ R_out W ρ = W ∧
        logCapacityProfile ρ R_out W R_out = 0 ∧
        (∀ s ∈ Set.uIcc ρ R_out,
          HasDerivAt (logCapacityProfile ρ R_out W) (-(W / (s * Real.log (R_out / ρ)))) s) ∧
        (∫ s in ρ..R_out, s * (-(W / (s * Real.log (R_out / ρ)))) ^ 2) =
          W ^ 2 / Real.log (R_out / ρ))) ∧
    -- Part (b1): Positivity of Kelvin–Lamb denominator & time-integrated capacity bounds
    (∀ (ρ R : ℝ), 0 < ρ → ρ < R → 0 < Real.log (8 * R / ρ) - 2) ∧
    (∀ (a b ν E₀ : ℝ) (D_star R ρ Pe_r Γ_core : ℝ → ℝ),
      a ≤ b → 0 < ν →
      (∀ t ∈ Set.Icc a b, 0 < ρ t ∧ ρ t < R t) →
      IntervalIntegrable D_star volume a b →
      (∫ t in a..b, D_star t) ≤ E₀ →
      ((∀ t ∈ Set.Icc a b,
          4 * Real.pi ^ 2 * ν * (ν * Pe_r t) ^ 2 / (R t * (Real.log (8 * R t / ρ t) - 2)) ≤
            D_star t) →
        IntervalIntegrable
          (fun t => (Pe_r t) ^ 2 / (R t * (Real.log (8 * R t / ρ t) - 2))) volume a b →
        (∫ t in a..b, (Pe_r t) ^ 2 / (R t * (Real.log (8 * R t / ρ t) - 2))) ≤
          E₀ / (4 * Real.pi ^ 2 * ν ^ 3)) ∧
      ((∀ t ∈ Set.Icc a b,
          4 * Real.pi ^ 2 * ν * (Γ_core t) ^ 2 / (R t * (Real.log (8 * R t / ρ t) - 2)) ≤
            D_star t) →
        IntervalIntegrable
          (fun t => (Γ_core t) ^ 2 / (R t * (Real.log (8 * R t / ρ t) - 2))) volume a b →
        (∫ t in a..b, (Γ_core t) ^ 2 / (R t * (Real.log (8 * R t / ρ t) - 2))) ≤
          E₀ / (4 * Real.pi ^ 2 * ν))) ∧
    -- Part (b2): Aspect-ratio-free exponent ceiling 2p + c_R ≤ 1 & Hatch #1 triple point
    (∀ (T T₀ c_P c_r C_L B p c_R : ℝ) (Pe_r R ρ : ℝ → ℝ),
      0 < T → T < T₀ → 0 < c_P → 0 < c_r → 0 < C_L →
      (∀ τ ∈ Set.Ioc 0 T,
        c_P * τ ^ (-p) ≤ Pe_r τ ∧
        0 < R τ ∧ R τ ≤ c_r * τ ^ c_R ∧
        0 < Real.log (8 * R τ / ρ τ) - 2 ∧
        Real.log (8 * R τ / ρ τ) - 2 ≤ C_L * Real.log (T₀ / τ)) →
      (∀ ε : ℝ, 0 < ε → ε < T →
        IntervalIntegrable
          (fun τ => (Pe_r τ) ^ 2 / (R τ * (Real.log (8 * R τ / ρ τ) - 2))) volume ε T ∧
        (∫ τ in ε..T, (Pe_r τ) ^ 2 / (R τ * (Real.log (8 * R τ / ρ τ) - 2))) ≤ B) →
      2 * p + c_R ≤ 1 ∧
      (p = 1 - 2 * c_R →
        1 / 3 ≤ c_R ∧ p ≤ 1 / 3 ∧
        (2 * p + c_R = 1 ↔ c_R = 1 / 3 ∧ p = 1 / 3))) := by
  -- Helper: e² < 8 (from (1 - 1/4)^8? No: use 1 - u ≤ e^(-u) at u = 1/4: 3/4 ≤ e^(-1/4) => e^(1/4) ≤ 4/3 => e² ≤ (4/3)^8 = 65536/6561 = 9.99; try u = 1/8: 7/8 ≤ e^(-1/8) => e^(1/8) ≤ 8/7 => e² ≤ (8/7)^16 = 8.51; try u = 1/16: (16/15)^32 = 7.926 < 8!)
  have hexp2_lt8 : Real.exp 2 < 8 := by
    have h16 : (15 / 16 : ℝ) ≤ Real.exp (-(1 / 16 : ℝ)) := by
      have h := Real.add_one_le_exp (-(1 / 16 : ℝ))
      linarith only [h]
    have hinv : Real.exp (1 / 16 : ℝ) ≤ 16 / 15 := by
      have h1 : Real.exp (1 / 16 : ℝ) * Real.exp (-(1 / 16 : ℝ)) = 1 := by
        rw [← Real.exp_add, add_neg_cancel, Real.exp_zero]
      have hmul := mul_le_mul_of_nonneg_left h16 (le_of_lt (Real.exp_pos (1 / 16 : ℝ)))
      linarith only [h1, hmul]
    have hpow := pow_le_pow_left₀ (le_of_lt (Real.exp_pos _)) hinv 32
    have hexp32 : (Real.exp (1 / 16 : ℝ)) ^ 32 = Real.exp 2 := by
      rw [← Real.exp_nat_mul]; norm_num
    rw [hexp32] at hpow
    have hnum : (16 / 15 : ℝ) ^ 32 < 8 := by norm_num
    exact lt_of_le_of_lt hpow hnum
  refine ⟨?_, ?_, ?_, ?_⟩
  · -- Part (a): Exact radial logarithmic Dirichlet capacity
    intro ρ R_out W hρ hρR
    have hRpos : 0 < R_out := lt_trans hρ hρR
    have hLpos : 0 < Real.log (R_out / ρ) := Real.log_pos ((one_lt_div hρ).mpr hρR)
    have hLne : Real.log (R_out / ρ) ≠ 0 := ne_of_gt hLpos
    have hle : ρ ≤ R_out := le_of_lt hρR
    refine ⟨hLpos, ?_, ?_⟩
    · intro w w' hw hcont hwρ hwR
      set c : ℝ := W / Real.log (R_out / ρ)
      have hint_w'2 : IntervalIntegrable (fun s => s * (w' s) ^ 2) volume ρ R_out :=
        (continuousOn_id.mul (hcont.pow 2)).intervalIntegrable_of_Icc hle
      have hint_w' : IntervalIntegrable (fun s => 2 * c * w' s) volume ρ R_out :=
        (continuousOn_const.mul hcont).intervalIntegrable_of_Icc hle
      have hint_inv : IntervalIntegrable (fun s => c ^ 2 / s) volume ρ R_out := by
        refine ContinuousOn.intervalIntegrable_of_Icc hle ?_
        exact continuousOn_const.div continuousOn_id (fun s hs => ne_of_gt (lt_of_lt_of_le hρ hs.1))
      have hftc_w : (∫ s in ρ..R_out, 2 * c * w' s) = -(2 * W ^ 2 / Real.log (R_out / ρ)) := by
        have h1 : (∫ s in ρ..R_out, 2 * c * w' s) = 2 * c * (w R_out - w ρ) := by
          rw [intervalIntegral.integral_const_mul,
            intervalIntegral.integral_eq_sub_of_hasDerivAt hw (hcont.intervalIntegrable_of_Icc hle)]
        rw [h1, hwR, hwρ]; unfold c; field_simp [hLne]; ring
      have hftc_inv : (∫ s in ρ..R_out, c ^ 2 / s) = W ^ 2 / Real.log (R_out / ρ) := by
        have hF : ∀ s ∈ Set.uIcc ρ R_out, HasDerivAt (fun t => c ^ 2 * Real.log t) (c ^ 2 / s) s := by
          intro s hs
          rw [Set.uIcc_of_le hle] at hs
          have hspos : 0 < s := lt_of_lt_of_le hρ hs.1
          refine ((F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_log_pos hspos).const_mul (c ^ 2)).congr_deriv ?_
          field_simp [ne_of_gt hspos]
        rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hF hint_inv]
        have hlog : Real.log R_out - Real.log ρ = Real.log (R_out / ρ) :=
          (Real.log_div (ne_of_gt hRpos) (ne_of_gt hρ)).symm
        calc c ^ 2 * Real.log R_out - c ^ 2 * Real.log ρ
            = c ^ 2 * (Real.log R_out - Real.log ρ) := by ring
          _ = c ^ 2 * Real.log (R_out / ρ) := by rw [hlog]
          _ = W ^ 2 / Real.log (R_out / ρ) := by unfold c; field_simp [hLne]
      have heq_sq : (∫ s in ρ..R_out, s * (w' s + W / (s * Real.log (R_out / ρ))) ^ 2) =
          (∫ s in ρ..R_out, s * (w' s) ^ 2) + (∫ s in ρ..R_out, 2 * c * w' s) +
            (∫ s in ρ..R_out, c ^ 2 / s) := by
        rw [← intervalIntegral.integral_add hint_w'2 hint_w',
          ← intervalIntegral.integral_add (hint_w'2.add hint_w') hint_inv]
        refine intervalIntegral.integral_congr fun s hs => ?_
        rw [Set.uIcc_of_le hle] at hs
        have hsne : s ≠ 0 := ne_of_gt (lt_of_lt_of_le hρ hs.1)
        unfold c; field_simp [hsne, hLne]; ring
      have hdeficit : (∫ s in ρ..R_out, s * (w' s) ^ 2) - W ^ 2 / Real.log (R_out / ρ) =
          ∫ s in ρ..R_out, s * (w' s + W / (s * Real.log (R_out / ρ))) ^ 2 := by
        have h2 : -(2 * W ^ 2 / Real.log (R_out / ρ)) = -2 * (W ^ 2 / Real.log (R_out / ρ)) := by ring
        linarith only [heq_sq, hftc_w, hftc_inv, h2]
      have hsq_nn : 0 ≤ ∫ s in ρ..R_out, s * (w' s + W / (s * Real.log (R_out / ρ))) ^ 2 := by
        refine intervalIntegral.integral_nonneg hle fun s hs => ?_
        exact mul_nonneg (le_of_lt (lt_of_lt_of_le hρ hs.1)) (sq_nonneg _)
      exact ⟨hdeficit, by linarith only [hdeficit, hsq_nn]⟩
    · -- Exact minimizer logCapacityProfile
      have hρ_val : logCapacityProfile ρ R_out W ρ = W := by
        unfold logCapacityProfile; rw [div_self hLne, mul_one]
      have hR_val : logCapacityProfile ρ R_out W R_out = 0 := by
        unfold logCapacityProfile
        rw [div_self (ne_of_gt hRpos), Real.log_one, zero_div, mul_zero]
      have hd_min : ∀ s ∈ Set.uIcc ρ R_out,
          HasDerivAt (logCapacityProfile ρ R_out W) (-(W / (s * Real.log (R_out / ρ)))) s := by
        intro s hs
        rw [Set.uIcc_of_le hle] at hs
        have hspos : 0 < s := lt_of_lt_of_le hρ hs.1
        have hsne : s ≠ 0 := ne_of_gt hspos
        have hq : HasDerivAt (fun t => R_out / t) (-(R_out / s ^ 2)) s := by
          refine ((hasDerivAt_const s R_out).fun_div (hasDerivAt_id' s) hsne).congr_deriv ?_; ring
        have hlog : HasDerivAt (fun t => Real.log (R_out / t)) (-(1 / s)) s := by
          refine (hasDerivAt_comp_log' hq (div_pos hRpos hspos)).congr_deriv ?_
          field_simp [ne_of_gt hRpos, hsne]
        unfold logCapacityProfile
        refine ((hlog.div_const (Real.log (R_out / ρ))).const_mul W).congr_deriv ?_
        field_simp [hsne, hLne]
      have hint_eq : (∫ s in ρ..R_out, s * (-(W / (s * Real.log (R_out / ρ)))) ^ 2) =
          W ^ 2 / Real.log (R_out / ρ) := by
        have hrew : Set.EqOn
            (fun s => s * (-(W / (s * Real.log (R_out / ρ)))) ^ 2)
            (fun s => (W / Real.log (R_out / ρ)) ^ 2 / s) (Set.uIcc ρ R_out) := by
          intro s hs
          rw [Set.uIcc_of_le hle] at hs
          have hsne : s ≠ 0 := ne_of_gt (lt_of_lt_of_le hρ hs.1)
          field_simp [hsne, hLne]
        rw [intervalIntegral.integral_congr hrew]
        have hF : ∀ s ∈ Set.uIcc ρ R_out,
            HasDerivAt (fun t => (W / Real.log (R_out / ρ)) ^ 2 * Real.log t)
              ((W / Real.log (R_out / ρ)) ^ 2 / s) s := by
          intro s hs
          rw [Set.uIcc_of_le hle] at hs
          have hspos : 0 < s := lt_of_lt_of_le hρ hs.1
          refine ((F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_log_pos hspos).const_mul _).congr_deriv ?_
          field_simp [ne_of_gt hspos]
        have hcont_i : ContinuousOn (fun s => (W / Real.log (R_out / ρ)) ^ 2 / s) (Set.Icc ρ R_out) :=
          continuousOn_const.div continuousOn_id (fun s hs => ne_of_gt (lt_of_lt_of_le hρ hs.1))
        rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hF (hcont_i.intervalIntegrable_of_Icc hle)]
        have hlog : Real.log R_out - Real.log ρ = Real.log (R_out / ρ) :=
          (Real.log_div (ne_of_gt hRpos) (ne_of_gt hρ)).symm
        calc (W / Real.log (R_out / ρ)) ^ 2 * Real.log R_out -
              (W / Real.log (R_out / ρ)) ^ 2 * Real.log ρ
            = (W / Real.log (R_out / ρ)) ^ 2 * (Real.log R_out - Real.log ρ) := by ring
          _ = (W / Real.log (R_out / ρ)) ^ 2 * Real.log (R_out / ρ) := by rw [hlog]
          _ = W ^ 2 / Real.log (R_out / ρ) := by field_simp [hLne]
      exact ⟨hρ_val, hR_val, hd_min, hint_eq⟩
  · -- Part (b1a): Positivity of ln(8 R / ρ) - 2 for 0 < ρ < R
    intro ρ R hρ hρR
    have hgt8 : (8 : ℝ) < 8 * R / ρ := by
      rw [lt_div_iff₀ hρ]; linarith only [hρR]
    have hlt : Real.exp 2 < 8 * R / ρ := lt_trans hexp2_lt8 hgt8
    have hlog := Real.log_lt_log (Real.exp_pos 2) hlt
    rw [Real.log_exp] at hlog
    linarith only [hlog]
  · -- Part (b1b): Time-integrated Kelvin–Lamb capacity inequalities
    intro a b ν E₀ D_star R ρ Pe_r Γ_core hab hν hρR hDint hE_le
    refine ⟨?_, ?_⟩
    · intro hpt hPe_int
      have hscale : ∀ t ∈ Set.Icc a b,
          (Pe_r t) ^ 2 / (R t * (Real.log (8 * R t / ρ t) - 2)) ≤
            (1 / (4 * Real.pi ^ 2 * ν ^ 3)) * D_star t := by
        intro t ht
        have h1 := hpt t ht
        have hrew : 4 * Real.pi ^ 2 * ν * (ν * Pe_r t) ^ 2 /
              (R t * (Real.log (8 * R t / ρ t) - 2)) =
            (4 * Real.pi ^ 2 * ν ^ 3) *
              ((Pe_r t) ^ 2 / (R t * (Real.log (8 * R t / ρ t) - 2))) := by ring
        rw [hrew] at h1
        have hmul := mul_le_mul_of_nonneg_left h1 (by positivity : 0 ≤ 1 / (4 * Real.pi ^ 2 * ν ^ 3))
        have hc : (1 / (4 * Real.pi ^ 2 * ν ^ 3)) * (4 * Real.pi ^ 2 * ν ^ 3) = 1 := by
          field_simp [Real.pi_ne_zero, ne_of_gt hν]
        linarith only [hmul, show (1 / (4 * Real.pi ^ 2 * ν ^ 3)) *
          ((4 * Real.pi ^ 2 * ν ^ 3) * ((Pe_r t) ^ 2 / (R t * (Real.log (8 * R t / ρ t) - 2)))) =
          (Pe_r t) ^ 2 / (R t * (Real.log (8 * R t / ρ t) - 2)) by rw [← mul_assoc, hc, one_mul]]
      have hmono := intervalIntegral.integral_mono_on hab hPe_int
        (hDint.const_mul (1 / (4 * Real.pi ^ 2 * ν ^ 3))) hscale
      rw [intervalIntegral.integral_const_mul] at hmono
      have hmul := mul_le_mul_of_nonneg_left hE_le (by positivity : 0 ≤ 1 / (4 * Real.pi ^ 2 * ν ^ 3))
      have hrew : 1 / (4 * Real.pi ^ 2 * ν ^ 3) * E₀ = E₀ / (4 * Real.pi ^ 2 * ν ^ 3) := by ring
      linarith only [hmono, hmul, hrew]
    · intro hpt hG_int
      have hscale : ∀ t ∈ Set.Icc a b,
          (Γ_core t) ^ 2 / (R t * (Real.log (8 * R t / ρ t) - 2)) ≤
            (1 / (4 * Real.pi ^ 2 * ν)) * D_star t := by
        intro t ht
        have h1 := hpt t ht
        have hrew : 4 * Real.pi ^ 2 * ν * (Γ_core t) ^ 2 /
              (R t * (Real.log (8 * R t / ρ t) - 2)) =
            (4 * Real.pi ^ 2 * ν) *
              ((Γ_core t) ^ 2 / (R t * (Real.log (8 * R t / ρ t) - 2))) := by ring
        rw [hrew] at h1
        have hmul := mul_le_mul_of_nonneg_left h1 (by positivity : 0 ≤ 1 / (4 * Real.pi ^ 2 * ν))
        have hc : (1 / (4 * Real.pi ^ 2 * ν)) * (4 * Real.pi ^ 2 * ν) = 1 := by
          field_simp [Real.pi_ne_zero, ne_of_gt hν]
        linarith only [hmul, show (1 / (4 * Real.pi ^ 2 * ν)) *
          ((4 * Real.pi ^ 2 * ν) * ((Γ_core t) ^ 2 / (R t * (Real.log (8 * R t / ρ t) - 2)))) =
          (Γ_core t) ^ 2 / (R t * (Real.log (8 * R t / ρ t) - 2)) by rw [← mul_assoc, hc, one_mul]]
      have hmono := intervalIntegral.integral_mono_on hab hG_int
        (hDint.const_mul (1 / (4 * Real.pi ^ 2 * ν))) hscale
      rw [intervalIntegral.integral_const_mul] at hmono
      have hmul := mul_le_mul_of_nonneg_left hE_le (by positivity : 0 ≤ 1 / (4 * Real.pi ^ 2 * ν))
      have hrew : 1 / (4 * Real.pi ^ 2 * ν) * E₀ = E₀ / (4 * Real.pi ^ 2 * ν) := by ring
      linarith only [hmono, hmul, hrew]
  · -- Part (b2): Aspect-ratio-free exponent ceiling 2p + c_R ≤ 1 & Hatch #1 triple point
    intro T T₀ c_P c_r C_L B p c_R Pe_r R ρ hT hTT₀ hcP hcr hCL hscale hcap
    have hT₀ : 0 < T₀ := lt_trans hT hTT₀
    have hceil : 2 * p + c_R ≤ 1 := by
      by_contra hgt
      push Not at hgt
      set γ : ℝ := 2 * p + c_R - 1
      have hγ : 0 < γ := by linarith only [hgt]
      set C₀ : ℝ := c_P ^ 2 * γ / (2 * c_r * C_L * T₀ ^ (γ / 2))
      have hC₀ : 0 < C₀ := by positivity [Real.rpow_pos_of_pos hT₀ (γ / 2)]
      -- Pointwise lower bound on (0, T]: integrand ≥ C₀ * τ^(-1 - γ/2)
      have hlb : ∀ τ ∈ Set.Ioc 0 T,
          C₀ * τ ^ (-1 - γ / 2) ≤
            (Pe_r τ) ^ 2 / (R τ * (Real.log (8 * R τ / ρ τ) - 2)) := by
        intro τ hτ
        obtain ⟨hPe, hRpos, hRle, hLpos, hLle⟩ := hscale τ hτ
        have hτpos : 0 < τ := hτ.1
        have hPe_nn : 0 ≤ c_P * τ ^ (-p) := mul_nonneg (le_of_lt hcP) (le_of_lt (Real.rpow_pos_of_pos hτpos _))
        have hPe2 : c_P ^ 2 * τ ^ (-2 * p) ≤ (Pe_r τ) ^ 2 := by
          have hsq := pow_le_pow_left₀ hPe_nn hPe 2
          rw [mul_pow, ← Real.rpow_natCast (τ ^ (-p)) 2, ← Real.rpow_mul (le_of_lt hτpos)] at hsq
          have hexp : (-p) * (2 : ℕ) = -2 * p := by push_cast; ring
          rwa [hexp] at hsq
        -- Elementary log bound: ln(T₀/τ) ≤ (2/γ) * (T₀/τ)^(γ/2)
        have hlog_ub : Real.log (T₀ / τ) ≤ (2 / γ) * (T₀ / τ) ^ (γ / 2) := by
          have hu : 0 < (T₀ / τ) ^ (γ / 2) := Real.rpow_pos_of_pos (div_pos hT₀ hτpos) _
          have h1 : Real.log ((T₀ / τ) ^ (γ / 2)) ≤ (T₀ / τ) ^ (γ / 2) := by
            have h := Real.add_one_le_exp (Real.log ((T₀ / τ) ^ (γ / 2)))
            rw [Real.exp_log hu] at h; linarith only [h]
          rw [Real.log_rpow (div_pos hT₀ hτpos)] at h1
          have hmul := mul_le_mul_of_nonneg_left h1 (by positivity : 0 ≤ 2 / γ)
          have hc : (2 / γ) * (γ / 2) = 1 := by field_simp [ne_of_gt hγ]
          linarith only [hmul, show (2 / γ) * (γ / 2 * Real.log (T₀ / τ)) = Real.log (T₀ / τ) by
            rw [← mul_assoc, hc, one_mul]]
        have hden_ub : R τ * (Real.log (8 * R τ / ρ τ) - 2) ≤
            (c_r * C_L * (2 / γ) * T₀ ^ (γ / 2)) * τ ^ (c_R - γ / 2) := by
          have hL_ub : Real.log (8 * R τ / ρ τ) - 2 ≤ C_L * ((2 / γ) * (T₀ / τ) ^ (γ / 2)) :=
            le_trans hLle (mul_le_mul_of_nonneg_left hlog_ub (le_of_lt hCL))
          have hprod := mul_le_mul hRle hL_ub (le_of_lt hLpos)
            (mul_nonneg (le_of_lt hcr) (le_of_lt (Real.rpow_pos_of_pos hτpos _)))
          have hrew : c_r * τ ^ c_R * (C_L * (2 / γ * (T₀ / τ) ^ (γ / 2))) =
              (c_r * C_L * (2 / γ) * T₀ ^ (γ / 2)) * τ ^ (c_R - γ / 2) := by
            rw [Real.div_rpow (le_of_lt hT₀) (le_of_lt hτpos),
              Real.rpow_sub hτpos]
            ring
          rwa [hrew] at hprod
        have hdiv : c_P ^ 2 * τ ^ (-2 * p) /
              ((c_r * C_L * (2 / γ) * T₀ ^ (γ / 2)) * τ ^ (c_R - γ / 2)) ≤
            (Pe_r τ) ^ 2 / (R τ * (Real.log (8 * R τ / ρ τ) - 2)) :=
          div_le_div₀ (by positivity) hPe2 (mul_pos hRpos hLpos) hden_ub
        have hrew_l : c_P ^ 2 * τ ^ (-2 * p) /
              ((c_r * C_L * (2 / γ) * T₀ ^ (γ / 2)) * τ ^ (c_R - γ / 2)) =
            C₀ * τ ^ (-1 - γ / 2) := by
          have hpow : τ ^ (-2 * p) / τ ^ (c_R - γ / 2) = τ ^ (-1 - γ / 2) := by
            rw [← Real.rpow_sub hτpos]
            congr 1; unfold γ; ring
          unfold C₀
          calc c_P ^ 2 * τ ^ (-2 * p) / ((c_r * C_L * (2 / γ) * T₀ ^ (γ / 2)) * τ ^ (c_R - γ / 2))
              = (c_P ^ 2 / (c_r * C_L * (2 / γ) * T₀ ^ (γ / 2))) *
                  (τ ^ (-2 * p) / τ ^ (c_R - γ / 2)) := by ring
            _ = (c_P ^ 2 * γ / (2 * c_r * C_L * T₀ ^ (γ / 2))) * τ ^ (-1 - γ / 2) := by
                rw [hpow]; congr 1
                field_simp [ne_of_gt hγ, ne_of_gt hcr, ne_of_gt hCL,
                  ne_of_gt (Real.rpow_pos_of_pos hT₀ (γ / 2))]
        rwa [hrew_l] at hdiv
      -- Exact FTC integral of C₀ * τ^(-1 - γ/2) on [ε, T] diverges as ε → 0⁺!
      have hdiv_bound : ∀ ε : ℝ, 0 < ε → ε < T →
          C₀ * ((2 / γ) * (ε ^ (-(γ / 2)) - T ^ (-(γ / 2)))) ≤ B := by
        intro ε hε hεT
        have hF : ∀ τ ∈ Set.uIcc ε T,
            HasDerivAt (fun s => -(2 / γ) * s ^ (-(γ / 2))) (τ ^ (-1 - γ / 2)) τ := by
          intro τ hτ
          rw [Set.uIcc_of_le (le_of_lt hεT)] at hτ
          have hτpos : 0 < τ := lt_of_lt_of_le hε hτ.1
          have hd := (F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_rpow_const_pos
            (p := -(γ / 2)) hτpos).const_mul (-(2 / γ))
          refine hd.congr_deriv ?_
          have hexp : -(γ / 2) - 1 = -1 - γ / 2 := by ring
          rw [hexp]; field_simp [ne_of_gt hγ]
        have hcont_p : ContinuousOn (fun τ => τ ^ (-1 - γ / 2)) (Set.Icc ε T) := by
          intro τ hτ
          have hτpos : 0 < τ := lt_of_lt_of_le hε hτ.1
          exact (Real.continuousAt_rpow_const τ (-1 - γ / 2) (Or.inl (ne_of_gt hτpos))).continuousWithinAt
        have hftc : (∫ τ in ε..T, C₀ * τ ^ (-1 - γ / 2)) =
            C₀ * ((2 / γ) * (ε ^ (-(γ / 2)) - T ^ (-(γ / 2)))) := by
          rw [intervalIntegral.integral_const_mul,
            intervalIntegral.integral_eq_sub_of_hasDerivAt hF
              (hcont_p.intervalIntegrable_of_Icc (le_of_lt hεT))]
          ring
        have hmono := intervalIntegral.integral_mono_on (le_of_lt hεT)
          ((hcont_p.intervalIntegrable_of_Icc (le_of_lt hεT)).const_mul C₀)
          (hcap ε hε hεT).1 (fun τ hτ => hlb τ ⟨lt_of_lt_of_le hε hτ.1, hτ.2⟩)
        linarith only [hftc, hmono, (hcap ε hε hεT).2]
      -- Pick explicit small ε > 0 violating the bound B!
      set M_req : ℝ := max 1 (T ^ (-(γ / 2)) + (|B| + 1) * γ / (2 * C₀))
      have hMpos : 0 < M_req := lt_of_lt_of_le zero_lt_one (le_max_left _ _)
      have hM_gt_T : T ^ (-(γ / 2)) < M_req := by
        have h2 : T ^ (-(γ / 2)) + (|B| + 1) * γ / (2 * C₀) ≤ M_req := le_max_right _ _
        have hpos : 0 < (|B| + 1) * γ / (2 * C₀) := by positivity
        linarith only [h2, hpos]
      set ε : ℝ := M_req ^ (-(2 / γ))
      have hε_pos : 0 < ε := Real.rpow_pos_of_pos hMpos _
      have hε_pow : ε ^ (-(γ / 2)) = M_req := by
        unfold ε
        rw [← Real.rpow_mul (le_of_lt hMpos)]
        have hexp : -(2 / γ) * -(γ / 2) = 1 := by field_simp [ne_of_gt hγ]
        rw [hexp, Real.rpow_one]
      have hε_lt_T : ε < T := by
        by_contra hge
        push Not at hge
        have h1 : ε ^ (-(γ / 2)) ≤ T ^ (-(γ / 2)) :=
          Real.rpow_le_rpow_of_nonpos hT hge (by linarith only [hγ])
        rw [hε_pow] at h1
        linarith only [h1, hM_gt_T]
      have hbd := hdiv_bound ε hε_pos hε_lt_T
      rw [hε_pow] at hbd
      have h2 : T ^ (-(γ / 2)) + (|B| + 1) * γ / (2 * C₀) ≤ M_req := le_max_right _ _
      have h3 : (|B| + 1) * γ / (2 * C₀) ≤ M_req - T ^ (-(γ / 2)) := by linarith only [h2]
      have h4 : |B| + 1 ≤ C₀ * ((2 / γ) * (M_req - T ^ (-(γ / 2)))) := by
        have hmul := mul_le_mul_of_nonneg_left h3 (by positivity : 0 ≤ C₀ * (2 / γ))
        have hcancel : C₀ * (2 / γ) * ((|B| + 1) * γ / (2 * C₀)) = |B| + 1 := by
          field_simp [ne_of_gt hC₀, ne_of_gt hγ]
        linarith only [hmul, hcancel]
      have hB_le : B ≤ |B| := le_abs_self B
      linarith only [hbd, h4, hB_le]
    refine ⟨hceil, ?_⟩
    intro hbal
    refine ⟨by linarith only [hceil, hbal], by linarith only [hceil, hbal], ?_⟩
    constructor
    · intro heq; constructor <;> linarith only [heq, hbal]
    · rintro ⟨hc, hp⟩; linarith only [hc, hp]

-- ============================================================================
-- Section 4: Theorem 72 — Lundgren–Lamb–Oseen Single-Ring Shedding Global Attractor
-- ============================================================================

private lemma exp_ge_taylor7 {u : ℝ} (hu : 0 ≤ u) :
    1 + u + u ^ 2 / 2 + u ^ 3 / 6 + u ^ 4 / 24 + u ^ 5 / 120 + u ^ 6 / 720 + u ^ 7 / 5040 ≤
      Real.exp u := by
  have h1 : ∀ t : ℝ, 0 ≤ t → 0 ≤ Real.exp t - (1 + t) := fun t _ => by
    linarith only [Real.add_one_le_exp t]
  have h2 : ∀ t : ℝ, 0 ≤ t → 0 ≤ Real.exp t - (1 + t + t ^ 2 / 2) := fun t ht =>
    nonneg_of_hasDerivAt_nonneg (f := fun s => Real.exp s - (1 + s + s ^ 2 / 2))
      (f' := fun s => Real.exp s - (1 + s)) ht (by simp)
      (fun s _ => by
        have hd := (Real.hasDerivAt_exp s).sub
          (((hasDerivAt_const s (1 : ℝ)).add (hasDerivAt_id' s)).add (((hasDerivAt_id' s).pow 2).div_const 2))
        refine hd.congr_deriv ?_; ring)
      (Real.continuous_exp.continuousOn.sub (continuousOn_const.add continuousOn_id))
      (fun s hs => h1 s hs.1)
  have h3 : ∀ t : ℝ, 0 ≤ t → 0 ≤ Real.exp t - (1 + t + t ^ 2 / 2 + t ^ 3 / 6) := fun t ht =>
    nonneg_of_hasDerivAt_nonneg (f := fun s => Real.exp s - (1 + s + s ^ 2 / 2 + s ^ 3 / 6))
      (f' := fun s => Real.exp s - (1 + s + s ^ 2 / 2)) ht (by simp)
      (fun s _ => by
        have hd := (Real.hasDerivAt_exp s).sub
          ((((hasDerivAt_const s (1 : ℝ)).add (hasDerivAt_id' s)).add
            (((hasDerivAt_id' s).pow 2).div_const 2)).add (((hasDerivAt_id' s).pow 3).div_const 6))
        refine hd.congr_deriv ?_; ring)
      (Real.continuous_exp.continuousOn.sub
        ((continuousOn_const.add continuousOn_id).add ((continuousOn_id.pow 2).div_const 2)))
      (fun s hs => h2 s hs.1)
  have h4 : ∀ t : ℝ, 0 ≤ t → 0 ≤ Real.exp t - (1 + t + t ^ 2 / 2 + t ^ 3 / 6 + t ^ 4 / 24) := fun t ht =>
    nonneg_of_hasDerivAt_nonneg
      (f := fun s => Real.exp s - (1 + s + s ^ 2 / 2 + s ^ 3 / 6 + s ^ 4 / 24))
      (f' := fun s => Real.exp s - (1 + s + s ^ 2 / 2 + s ^ 3 / 6)) ht (by simp)
      (fun s _ => by
        have hd := (Real.hasDerivAt_exp s).sub
          (((((hasDerivAt_const s (1 : ℝ)).add (hasDerivAt_id' s)).add
            (((hasDerivAt_id' s).pow 2).div_const 2)).add (((hasDerivAt_id' s).pow 3).div_const 6)).add
            (((hasDerivAt_id' s).pow 4).div_const 24))
        refine hd.congr_deriv ?_; ring)
      (Real.continuous_exp.continuousOn.sub
        (((continuousOn_const.add continuousOn_id).add ((continuousOn_id.pow 2).div_const 2)).add
          ((continuousOn_id.pow 3).div_const 6)))
      (fun s hs => h3 s hs.1)
  have h5 : ∀ t : ℝ, 0 ≤ t →
      0 ≤ Real.exp t - (1 + t + t ^ 2 / 2 + t ^ 3 / 6 + t ^ 4 / 24 + t ^ 5 / 120) := fun t ht =>
    nonneg_of_hasDerivAt_nonneg
      (f := fun s => Real.exp s - (1 + s + s ^ 2 / 2 + s ^ 3 / 6 + s ^ 4 / 24 + s ^ 5 / 120))
      (f' := fun s => Real.exp s - (1 + s + s ^ 2 / 2 + s ^ 3 / 6 + s ^ 4 / 24)) ht (by simp)
      (fun s _ => by
        have hd := (Real.hasDerivAt_exp s).sub
          ((((((hasDerivAt_const s (1 : ℝ)).add (hasDerivAt_id' s)).add
            (((hasDerivAt_id' s).pow 2).div_const 2)).add (((hasDerivAt_id' s).pow 3).div_const 6)).add
            (((hasDerivAt_id' s).pow 4).div_const 24)).add (((hasDerivAt_id' s).pow 5).div_const 120))
        refine hd.congr_deriv ?_; ring)
      (Real.continuous_exp.continuousOn.sub
        ((((continuousOn_const.add continuousOn_id).add ((continuousOn_id.pow 2).div_const 2)).add
          ((continuousOn_id.pow 3).div_const 6)).add ((continuousOn_id.pow 4).div_const 24)))
      (fun s hs => h4 s hs.1)
  have h6 : ∀ t : ℝ, 0 ≤ t →
      0 ≤ Real.exp t - (1 + t + t ^ 2 / 2 + t ^ 3 / 6 + t ^ 4 / 24 + t ^ 5 / 120 + t ^ 6 / 720) := fun t ht =>
    nonneg_of_hasDerivAt_nonneg
      (f := fun s => Real.exp s - (1 + s + s ^ 2 / 2 + s ^ 3 / 6 + s ^ 4 / 24 + s ^ 5 / 120 + s ^ 6 / 720))
      (f' := fun s => Real.exp s - (1 + s + s ^ 2 / 2 + s ^ 3 / 6 + s ^ 4 / 24 + s ^ 5 / 120)) ht (by simp)
      (fun s _ => by
        have hd := (Real.hasDerivAt_exp s).sub
          (((((((hasDerivAt_const s (1 : ℝ)).add (hasDerivAt_id' s)).add
            (((hasDerivAt_id' s).pow 2).div_const 2)).add (((hasDerivAt_id' s).pow 3).div_const 6)).add
            (((hasDerivAt_id' s).pow 4).div_const 24)).add (((hasDerivAt_id' s).pow 5).div_const 120)).add
            (((hasDerivAt_id' s).pow 6).div_const 720))
        refine hd.congr_deriv ?_; ring)
      (Real.continuous_exp.continuousOn.sub
        (((((continuousOn_const.add continuousOn_id).add ((continuousOn_id.pow 2).div_const 2)).add
          ((continuousOn_id.pow 3).div_const 6)).add ((continuousOn_id.pow 4).div_const 24)).add
          ((continuousOn_id.pow 5).div_const 120)))
      (fun s hs => h5 s hs.1)
  have h7 := nonneg_of_hasDerivAt_nonneg
    (f := fun s => Real.exp s -
      (1 + s + s ^ 2 / 2 + s ^ 3 / 6 + s ^ 4 / 24 + s ^ 5 / 120 + s ^ 6 / 720 + s ^ 7 / 5040))
    (f' := fun s => Real.exp s -
      (1 + s + s ^ 2 / 2 + s ^ 3 / 6 + s ^ 4 / 24 + s ^ 5 / 120 + s ^ 6 / 720)) hu (by simp)
    (fun s _ => by
      have hd := (Real.hasDerivAt_exp s).sub
        ((((((((hasDerivAt_const s (1 : ℝ)).add (hasDerivAt_id' s)).add
          (((hasDerivAt_id' s).pow 2).div_const 2)).add (((hasDerivAt_id' s).pow 3).div_const 6)).add
          (((hasDerivAt_id' s).pow 4).div_const 24)).add (((hasDerivAt_id' s).pow 5).div_const 120)).add
          (((hasDerivAt_id' s).pow 6).div_const 720)).add (((hasDerivAt_id' s).pow 7).div_const 5040))
      refine hd.congr_deriv ?_; ring)
    (Real.continuous_exp.continuousOn.sub
      ((((((continuousOn_const.add continuousOn_id).add ((continuousOn_id.pow 2).div_const 2)).add
        ((continuousOn_id.pow 3).div_const 6)).add ((continuousOn_id.pow 4).div_const 24)).add
        ((continuousOn_id.pow 5).div_const 120)).add ((continuousOn_id.pow 6).div_const 720)))
    (fun s hs => h6 s hs.1)
  linarith only [h7]

private lemma exp_le_taylor8_on_Icc {u : ℝ} (hu0 : 0 ≤ u) (hu1 : u ≤ 21 / 16) :
    Real.exp u ≤ 1 + u + u ^ 2 / 2 + u ^ 3 / 6 + u ^ 4 / 24 + u ^ 5 / 120 +
      u ^ 6 / 720 + u ^ 7 / 5040 + u ^ 8 / 10080 := by
  -- First prove exp t ≤ 4 on [0, 21/16] via (16/15)^21 < 4
  have hexp_le4 : ∀ t : ℝ, t ≤ 21 / 16 → Real.exp t ≤ 4 := by
    intro t ht
    have h16 : (15 / 16 : ℝ) ≤ Real.exp (-(1 / 16 : ℝ)) := by
      linarith only [Real.add_one_le_exp (-(1 / 16 : ℝ))]
    have hinv : Real.exp (1 / 16 : ℝ) ≤ 16 / 15 := by
      have h1 : Real.exp (1 / 16 : ℝ) * Real.exp (-(1 / 16 : ℝ)) = 1 := by
        rw [← Real.exp_add, add_neg_cancel, Real.exp_zero]
      have hmul := mul_le_mul_of_nonneg_left h16 (le_of_lt (Real.exp_pos (1 / 16 : ℝ)))
      linarith only [h1, hmul]
    have hpow := pow_le_pow_left₀ (le_of_lt (Real.exp_pos _)) hinv 21
    have hexp21 : (Real.exp (1 / 16 : ℝ)) ^ 21 = Real.exp (21 / 16 : ℝ) := by
      rw [← Real.exp_nat_mul]; norm_num
    rw [hexp21] at hpow
    have hnum : (16 / 15 : ℝ) ^ 21 ≤ 4 := by norm_num
    exact le_trans (Real.exp_le_exp.mpr ht) (le_trans hpow hnum)
  have g1 : ∀ t : ℝ, 0 ≤ t → t ≤ 21 / 16 → 0 ≤ (1 + 4 * t) - Real.exp t := fun t ht0 ht1 =>
    nonneg_of_hasDerivAt_nonneg (f := fun s => (1 + 4 * s) - Real.exp s)
      (f' := fun s => 4 - Real.exp s) ht0 (by simp)
      (fun s _ => by
        have hd := ((hasDerivAt_const s (1 : ℝ)).add ((hasDerivAt_id' s).const_mul 4)).sub
          (Real.hasDerivAt_exp s)
        refine hd.congr_deriv ?_; ring)
      (continuousOn_const.sub Real.continuous_exp.continuousOn)
      (fun s hs => by linarith only [hexp_le4 s (le_trans hs.2 ht1)])
  have g2 : ∀ t : ℝ, 0 ≤ t → t ≤ 21 / 16 → 0 ≤ (1 + t + 2 * t ^ 2) - Real.exp t := fun t ht0 ht1 =>
    nonneg_of_hasDerivAt_nonneg (f := fun s => (1 + s + 2 * s ^ 2) - Real.exp s)
      (f' := fun s => (1 + 4 * s) - Real.exp s) ht0 (by simp)
      (fun s _ => by
        have hd := (((hasDerivAt_const s (1 : ℝ)).add (hasDerivAt_id' s)).add
          (((hasDerivAt_id' s).pow 2).const_mul 2)).sub (Real.hasDerivAt_exp s)
        refine hd.congr_deriv ?_; ring)
      ((continuousOn_const.add (continuousOn_const.mul continuousOn_id)).sub Real.continuous_exp.continuousOn)
      (fun s hs => g1 s hs.1 (le_trans hs.2 ht1))
  have g3 : ∀ t : ℝ, 0 ≤ t → t ≤ 21 / 16 →
      0 ≤ (1 + t + t ^ 2 / 2 + 2 / 3 * t ^ 3) - Real.exp t := fun t ht0 ht1 =>
    nonneg_of_hasDerivAt_nonneg (f := fun s => (1 + s + s ^ 2 / 2 + 2 / 3 * s ^ 3) - Real.exp s)
      (f' := fun s => (1 + s + 2 * s ^ 2) - Real.exp s) ht0 (by simp)
      (fun s _ => by
        have hd := ((((hasDerivAt_const s (1 : ℝ)).add (hasDerivAt_id' s)).add
          (((hasDerivAt_id' s).pow 2).div_const 2)).add
          (((hasDerivAt_id' s).pow 3).const_mul (2 / 3))).sub (Real.hasDerivAt_exp s)
        refine hd.congr_deriv ?_; ring)
      (((continuousOn_const.add continuousOn_id).add
        (continuousOn_const.mul (continuousOn_id.pow 2))).sub Real.continuous_exp.continuousOn)
      (fun s hs => g2 s hs.1 (le_trans hs.2 ht1))
  have g4 : ∀ t : ℝ, 0 ≤ t → t ≤ 21 / 16 →
      0 ≤ (1 + t + t ^ 2 / 2 + t ^ 3 / 6 + t ^ 4 / 6) - Real.exp t := fun t ht0 ht1 =>
    nonneg_of_hasDerivAt_nonneg
      (f := fun s => (1 + s + s ^ 2 / 2 + s ^ 3 / 6 + s ^ 4 / 6) - Real.exp s)
      (f' := fun s => (1 + s + s ^ 2 / 2 + 2 / 3 * s ^ 3) - Real.exp s) ht0 (by simp)
      (fun s _ => by
        have hd := (((((hasDerivAt_const s (1 : ℝ)).add (hasDerivAt_id' s)).add
          (((hasDerivAt_id' s).pow 2).div_const 2)).add (((hasDerivAt_id' s).pow 3).div_const 6)).add
          (((hasDerivAt_id' s).pow 4).div_const 6)).sub (Real.hasDerivAt_exp s)
        refine hd.congr_deriv ?_; ring)
      ((((continuousOn_const.add continuousOn_id).add ((continuousOn_id.pow 2).div_const 2)).add
        (continuousOn_const.mul (continuousOn_id.pow 3))).sub Real.continuous_exp.continuousOn)
      (fun s hs => g3 s hs.1 (le_trans hs.2 ht1))
  have g5 : ∀ t : ℝ, 0 ≤ t → t ≤ 21 / 16 →
      0 ≤ (1 + t + t ^ 2 / 2 + t ^ 3 / 6 + t ^ 4 / 24 + t ^ 5 / 30) - Real.exp t := fun t ht0 ht1 =>
    nonneg_of_hasDerivAt_nonneg
      (f := fun s => (1 + s + s ^ 2 / 2 + s ^ 3 / 6 + s ^ 4 / 24 + s ^ 5 / 30) - Real.exp s)
      (f' := fun s => (1 + s + s ^ 2 / 2 + s ^ 3 / 6 + s ^ 4 / 6) - Real.exp s) ht0 (by simp)
      (fun s _ => by
        have hd := ((((((hasDerivAt_const s (1 : ℝ)).add (hasDerivAt_id' s)).add
          (((hasDerivAt_id' s).pow 2).div_const 2)).add (((hasDerivAt_id' s).pow 3).div_const 6)).add
          (((hasDerivAt_id' s).pow 4).div_const 24)).add (((hasDerivAt_id' s).pow 5).div_const 30)).sub
          (Real.hasDerivAt_exp s)
        refine hd.congr_deriv ?_; ring)
      (((((continuousOn_const.add continuousOn_id).add ((continuousOn_id.pow 2).div_const 2)).add
        ((continuousOn_id.pow 3).div_const 6)).add ((continuousOn_id.pow 4).div_const 6)).sub
        Real.continuous_exp.continuousOn)
      (fun s hs => g4 s hs.1 (le_trans hs.2 ht1))
  have g6 : ∀ t : ℝ, 0 ≤ t → t ≤ 21 / 16 →
      0 ≤ (1 + t + t ^ 2 / 2 + t ^ 3 / 6 + t ^ 4 / 24 + t ^ 5 / 120 + t ^ 6 / 180) - Real.exp t :=
      fun t ht0 ht1 =>
    nonneg_of_hasDerivAt_nonneg
      (f := fun s => (1 + s + s ^ 2 / 2 + s ^ 3 / 6 + s ^ 4 / 24 + s ^ 5 / 120 + s ^ 6 / 180) - Real.exp s)
      (f' := fun s => (1 + s + s ^ 2 / 2 + s ^ 3 / 6 + s ^ 4 / 24 + s ^ 5 / 30) - Real.exp s)
      ht0 (by simp)
      (fun s _ => by
        have hd := (((((((hasDerivAt_const s (1 : ℝ)).add (hasDerivAt_id' s)).add
          (((hasDerivAt_id' s).pow 2).div_const 2)).add (((hasDerivAt_id' s).pow 3).div_const 6)).add
          (((hasDerivAt_id' s).pow 4).div_const 24)).add (((hasDerivAt_id' s).pow 5).div_const 120)).add
          (((hasDerivAt_id' s).pow 6).div_const 180)).sub (Real.hasDerivAt_exp s)
        refine hd.congr_deriv ?_; ring)
      ((((((continuousOn_const.add continuousOn_id).add ((continuousOn_id.pow 2).div_const 2)).add
        ((continuousOn_id.pow 3).div_const 6)).add ((continuousOn_id.pow 4).div_const 24)).add
        ((continuousOn_id.pow 5).div_const 30)).sub Real.continuous_exp.continuousOn)
      (fun s hs => g5 s hs.1 (le_trans hs.2 ht1))
  have g7 : ∀ t : ℝ, 0 ≤ t → t ≤ 21 / 16 →
      0 ≤ (1 + t + t ^ 2 / 2 + t ^ 3 / 6 + t ^ 4 / 24 + t ^ 5 / 120 + t ^ 6 / 720 + t ^ 7 / 1260) -
        Real.exp t := fun t ht0 ht1 =>
    nonneg_of_hasDerivAt_nonneg
      (f := fun s => (1 + s + s ^ 2 / 2 + s ^ 3 / 6 + s ^ 4 / 24 + s ^ 5 / 120 +
        s ^ 6 / 720 + s ^ 7 / 1260) - Real.exp s)
      (f' := fun s => (1 + s + s ^ 2 / 2 + s ^ 3 / 6 + s ^ 4 / 24 + s ^ 5 / 120 +
        s ^ 6 / 180) - Real.exp s) ht0 (by simp)
      (fun s _ => by
        have hd := ((((((((hasDerivAt_const s (1 : ℝ)).add (hasDerivAt_id' s)).add
          (((hasDerivAt_id' s).pow 2).div_const 2)).add (((hasDerivAt_id' s).pow 3).div_const 6)).add
          (((hasDerivAt_id' s).pow 4).div_const 24)).add (((hasDerivAt_id' s).pow 5).div_const 120)).add
          (((hasDerivAt_id' s).pow 6).div_const 720)).add (((hasDerivAt_id' s).pow 7).div_const 1260)).sub
          (Real.hasDerivAt_exp s)
        refine hd.congr_deriv ?_; ring)
      (((((((continuousOn_const.add continuousOn_id).add ((continuousOn_id.pow 2).div_const 2)).add
        ((continuousOn_id.pow 3).div_const 6)).add ((continuousOn_id.pow 4).div_const 24)).add
        ((continuousOn_id.pow 5).div_const 120)).add ((continuousOn_id.pow 6).div_const 180)).sub
        Real.continuous_exp.continuousOn)
      (fun s hs => g6 s hs.1 (le_trans hs.2 ht1))
  have g8 := nonneg_of_hasDerivAt_nonneg
    (f := fun s => (1 + s + s ^ 2 / 2 + s ^ 3 / 6 + s ^ 4 / 24 + s ^ 5 / 120 +
      s ^ 6 / 720 + s ^ 7 / 5040 + s ^ 8 / 10080) - Real.exp s)
    (f' := fun s => (1 + s + s ^ 2 / 2 + s ^ 3 / 6 + s ^ 4 / 24 + s ^ 5 / 120 +
      s ^ 6 / 720 + s ^ 7 / 1260) - Real.exp s) hu0 (by simp)
    (fun s _ => by
      have hd := (((((((((hasDerivAt_const s (1 : ℝ)).add (hasDerivAt_id' s)).add
        (((hasDerivAt_id' s).pow 2).div_const 2)).add (((hasDerivAt_id' s).pow 3).div_const 6)).add
        (((hasDerivAt_id' s).pow 4).div_const 24)).add (((hasDerivAt_id' s).pow 5).div_const 120)).add
        (((hasDerivAt_id' s).pow 6).div_const 720)).add (((hasDerivAt_id' s).pow 7).div_const 5040)).add
        (((hasDerivAt_id' s).pow 8).div_const 10080)).sub (Real.hasDerivAt_exp s)
      refine hd.congr_deriv ?_; ring)
    ((((((((continuousOn_const.add continuousOn_id).add ((continuousOn_id.pow 2).div_const 2)).add
      ((continuousOn_id.pow 3).div_const 6)).add ((continuousOn_id.pow 4).div_const 24)).add
      ((continuousOn_id.pow 5).div_const 120)).add ((continuousOn_id.pow 6).div_const 720)).add
      ((continuousOn_id.pow 7).div_const 1260)).sub Real.continuous_exp.continuousOn)
    (fun s hs => g7 s hs.1 (le_trans hs.2 hu1))
  linarith only [g8]

private lemma lambOseenProfile_bounds :
    (∀ x : ℝ, 0 < x → 0 < lambOseenProfile x ∧ lambOseenProfile x ≤ 6399 / 10000) ∧
    0 < lambOseenPeakConst ∧ lambOseenPeakConst < 16 / 25 ∧
    3 * lambOseenPeakConst ^ 2 / (16 * Real.pi ^ 2) < 1 / 125 := by
  set x₁ : ℝ := 28 / 25
  set x₂ : ℝ := 46 / 41
  have hx1_pos : 0 < x₁ := by norm_num [x₁]
  have hx1_lt_x2 : x₁ < x₂ := by norm_num [x₁, x₂]
  have hx2_pos : 0 < x₂ := lt_trans hx1_pos hx1_lt_x2
  -- Key exp evaluations at u₁ = x₁² and u₂ = x₂²
  have hu1_ub : Real.exp (x₁ ^ 2) < 1 + 2 * x₁ ^ 2 := by
    have h := exp_le_taylor8_on_Icc (u := x₁ ^ 2) (by positivity) (by norm_num [x₁])
    have hnum : (1 : ℝ) + x₁ ^ 2 + (x₁ ^ 2) ^ 2 / 2 + (x₁ ^ 2) ^ 3 / 6 + (x₁ ^ 2) ^ 4 / 24 +
        (x₁ ^ 2) ^ 5 / 120 + (x₁ ^ 2) ^ 6 / 720 + (x₁ ^ 2) ^ 7 / 5040 + (x₁ ^ 2) ^ 8 / 10080 <
        1 + 2 * x₁ ^ 2 := by norm_num [x₁]
    exact lt_of_le_of_lt h hnum
  have hu2_lb : 1 + 2 * x₂ ^ 2 < Real.exp (x₂ ^ 2) := by
    have h := exp_ge_taylor7 (u := x₂ ^ 2) (by positivity)
    have hnum : 1 + 2 * x₂ ^ 2 < 1 + x₂ ^ 2 + (x₂ ^ 2) ^ 2 / 2 + (x₂ ^ 2) ^ 3 / 6 +
        (x₂ ^ 2) ^ 4 / 24 + (x₂ ^ 2) ^ 5 / 120 + (x₂ ^ 2) ^ 6 / 720 + (x₂ ^ 2) ^ 7 / 5040 := by
      norm_num [x₂]
    exact lt_of_lt_of_le hnum h
  have hu2_ub : Real.exp (x₂ ^ 2) < 3525 / 1000 := by
    have h := exp_le_taylor8_on_Icc (u := x₂ ^ 2) (by positivity) (by norm_num [x₂])
    have hnum : (1 : ℝ) + x₂ ^ 2 + (x₂ ^ 2) ^ 2 / 2 + (x₂ ^ 2) ^ 3 / 6 + (x₂ ^ 2) ^ 4 / 24 +
        (x₂ ^ 2) ^ 5 / 120 + (x₂ ^ 2) ^ 6 / 720 + (x₂ ^ 2) ^ 7 / 5040 + (x₂ ^ 2) ^ 8 / 10080 <
        3525 / 1000 := by norm_num [x₂]
    exact lt_of_le_of_lt h hnum
  -- Derivative of h(x) = (1 + 2 x²) exp(-x²) - 1 is 2 x (1 - 2 x²) exp(-x²)
  let h : ℝ → ℝ := fun x => (1 + 2 * x ^ 2) * Real.exp (-(x ^ 2)) - 1
  have hh_deriv : ∀ x : ℝ, HasDerivAt h (2 * x * (1 - 2 * x ^ 2) * Real.exp (-(x ^ 2))) x := by
    intro x
    have hd1 : HasDerivAt (fun t : ℝ => 1 + 2 * t ^ 2) (4 * x) x := by
      refine ((hasDerivAt_const x (1 : ℝ)).add (((hasDerivAt_id' x).pow 2).const_mul 2)).congr_deriv ?_
      ring
    have hd2 : HasDerivAt (fun t : ℝ => Real.exp (-(t ^ 2))) (Real.exp (-(x ^ 2)) * (-2 * x)) x := by
      have hneg : HasDerivAt (fun t : ℝ => -(t ^ 2)) (-2 * x) x := by
        refine ((hasDerivAt_id' x).pow 2).neg.congr_deriv ?_; ring
      exact hasDerivAt_comp_exp' hneg
    refine ((hd1.mul hd2).sub_const 1).congr_deriv ?_; ring
  have hh_cont : Continuous (fun x : ℝ => 2 * x * (1 - 2 * x ^ 2) * Real.exp (-(x ^ 2))) :=
    ((continuous_const.mul continuous_id).mul (continuous_const.sub (continuous_const.mul (continuous_id.pow 2)))).mul
      (Real.continuous_exp.comp (continuous_id.pow 2).neg)
  -- Derivative of lambOseenProfile on x > 0 is h(x) / x²
  have hf_deriv : ∀ x : ℝ, 0 < x → HasDerivAt lambOseenProfile (h x / x ^ 2) x := by
    intro x hx
    unfold lambOseenProfile
    have hd_exp : HasDerivAt (fun t : ℝ => Real.exp (-(t ^ 2))) (Real.exp (-(x ^ 2)) * (-2 * x)) x := by
      have hneg : HasDerivAt (fun t : ℝ => -(t ^ 2)) (-2 * x) x := by
        refine ((hasDerivAt_id' x).pow 2).neg.congr_deriv ?_; ring
      exact hasDerivAt_comp_exp' hneg
    have hd_num : HasDerivAt (fun t : ℝ => 1 - Real.exp (-(t ^ 2)))
        (2 * x * Real.exp (-(x ^ 2))) x := by
      refine ((hasDerivAt_const x (1 : ℝ)).sub hd_exp).congr_deriv ?_; ring
    refine (hd_num.fun_div (hasDerivAt_id' x) (ne_of_gt hx)).congr_deriv ?_
    dsimp only [h]; field_simp [ne_of_gt hx]; ring
  -- Sign of h on (0, x₁] is ≥ 0, and on [x₂, ∞) is ≤ 0
  have hh_pos_x1 : 0 < h x₁ := by
    dsimp only [h]
    have hmul : 1 < (1 + 2 * x₁ ^ 2) * Real.exp (-(x₁ ^ 2)) := by
      have h1 := mul_lt_mul_of_pos_right hu1_ub (Real.exp_pos (-(x₁ ^ 2)))
      rw [← Real.exp_add, add_neg_cancel, Real.exp_zero] at h1
      exact h1
    linarith only [hmul]
  have hh_neg_x2 : h x₂ < 0 := by
    dsimp only [h]
    have hmul : (1 + 2 * x₂ ^ 2) * Real.exp (-(x₂ ^ 2)) < 1 := by
      have h1 := mul_lt_mul_of_pos_right hu2_lb (Real.exp_pos (-(x₂ ^ 2)))
      rw [← Real.exp_add, add_neg_cancel, Real.exp_zero] at h1
      exact h1
    linarith only [hmul]
  have hh_nn_left : ∀ x : ℝ, 0 ≤ x → x ≤ x₁ → 0 ≤ h x := by
    intro x hx0 hxx1
    by_cases hle : x ≤ Real.sqrt (1 / 2)
    · refine nonneg_of_hasDerivAt_nonneg (f := h)
        (f' := fun t => 2 * t * (1 - 2 * t ^ 2) * Real.exp (-(t ^ 2))) hx0
        (by dsimp only [h]; simp) (fun t _ => hh_deriv t) hh_cont.continuousOn fun t ht => ?_
      have ht2 : t ^ 2 ≤ 1 / 2 := by
        have h := mul_self_le_mul_self ht.1 (le_trans ht.2 hle)
        rw [← sq, ← sq, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 1 / 2)] at h; exact h
      exact mul_nonneg (mul_nonneg (by linarith only [ht.1]) (by linarith only [ht2]))
        (le_of_lt (Real.exp_pos _))
    · push Not at hle
      -- On [x, x₁] ⊂ (1/√2, x₁], h' ≤ 0 so -h increases, hence h(x) ≥ h(x₁) > 0
      have hneg := nonneg_of_hasDerivAt_nonneg (f := fun t => h x - h t)
        (f' := fun t => -(2 * t * (1 - 2 * t ^ 2) * Real.exp (-(t ^ 2)))) hxx1
        (by ring_nf; exact le_rfl)
        (fun t _ => ((hasDerivAt_const t (h x)).sub (hh_deriv t)).congr_deriv (by ring))
        hh_cont.neg.continuousOn fun t ht => ?_
      · linarith only [hneg, hh_pos_x1]
      · have ht_gt : Real.sqrt (1 / 2) < t := lt_of_lt_of_le hle ht.1
        have ht2 : 1 / 2 < t ^ 2 := by
          have h := mul_self_lt_mul_self (Real.sqrt_nonneg _) ht_gt
          rw [← sq, ← sq, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 1 / 2)] at h; exact h
        have ht0 : 0 ≤ t := le_trans hx0 ht.1
        have hprod : 2 * t * (1 - 2 * t ^ 2) * Real.exp (-(t ^ 2)) ≤ 0 :=
          mul_nonpos_of_nonpos_of_nonneg
            (mul_nonpos_of_nonneg_of_nonpos (by linarith only [ht0]) (by linarith only [ht2]))
            (le_of_lt (Real.exp_pos _))
        linarith only [hprod]
  have hh_np_right : ∀ x : ℝ, x₂ ≤ x → h x ≤ 0 := by
    intro x hx2x
    have hneg := nonneg_of_hasDerivAt_nonneg (f := fun t => h x₂ - h t)
      (f' := fun t => -(2 * t * (1 - 2 * t ^ 2) * Real.exp (-(t ^ 2)))) hx2x
      (by ring_nf; exact le_rfl)
      (fun t _ => ((hasDerivAt_const t (h x₂)).sub (hh_deriv t)).congr_deriv (by ring))
      hh_cont.neg.continuousOn fun t ht => ?_
    · linarith only [hneg, hh_neg_x2]
    · have ht_ge : x₂ ≤ t := ht.1
      have ht2 : 1 / 2 < t ^ 2 := by nlinarith [ht_ge, show (1 : ℝ) < x₂ by norm_num [x₂]]
      have ht0 : 0 ≤ t := le_trans (le_of_lt hx2_pos) ht_ge
      have hprod : 2 * t * (1 - 2 * t ^ 2) * Real.exp (-(t ^ 2)) ≤ 0 :=
        mul_nonpos_of_nonpos_of_nonneg
          (mul_nonpos_of_nonneg_of_nonpos (by linarith only [ht0]) (by linarith only [ht2]))
          (le_of_lt (Real.exp_pos _))
      linarith only [hprod]
  -- Bracket ceiling (1 - exp(-x₂²)) / x₁ ≤ 6399 / 10000
  have hbracket : (1 - Real.exp (-(x₂ ^ 2))) / x₁ ≤ 6399 / 10000 := by
    have hinv : 1000 / 3525 < Real.exp (-(x₂ ^ 2)) := by
      have h1 : Real.exp (x₂ ^ 2) * Real.exp (-(x₂ ^ 2)) = 1 := by
        rw [← Real.exp_add, add_neg_cancel, Real.exp_zero]
      have h2 := mul_lt_mul_of_pos_right hu2_ub (Real.exp_pos (-(x₂ ^ 2)))
      rw [h1] at h2
      linarith only [h2]
    rw [div_le_iff₀ hx1_pos]
    have hnum : (1 : ℝ) - 1000 / 3525 ≤ 6399 / 10000 * x₁ := by norm_num [x₁]
    linarith only [hinv, hnum]
  have hall : ∀ x : ℝ, 0 < x → 0 < lambOseenProfile x ∧ lambOseenProfile x ≤ 6399 / 10000 := by
    intro x hx
    refine ⟨?_, ?_⟩
    · unfold lambOseenProfile
      have hexp_lt1 : Real.exp (-(x ^ 2)) < 1 := Real.exp_lt_one_iff.mpr (by nlinarith)
      exact div_pos (by linarith only [hexp_lt1]) hx
    · have hc_h : Continuous h :=
        ((continuous_const.add (continuous_const.mul (continuous_id.pow 2))).mul
          (Real.continuous_exp.comp (continuous_id.pow 2).neg)).sub continuous_const
      by_cases h1 : x ≤ x₁
      · have hinc := nonneg_of_hasDerivAt_nonneg (f := fun t => lambOseenProfile t - lambOseenProfile x)
          (f' := fun t => h t / t ^ 2) h1 (by ring_nf; exact le_rfl)
          (fun t ht => by
            rw [Set.uIcc_of_le h1] at ht
            exact (hf_deriv t (lt_of_lt_of_le hx ht.1)).sub_const _)
          (hc_h.continuousOn.div (continuousOn_id.pow 2)
            (fun t ht => pow_ne_zero 2 (ne_of_gt (lt_of_lt_of_le hx ht.1))))
          (fun t ht => div_nonneg (hh_nn_left t (le_of_lt (lt_of_lt_of_le hx ht.1)) ht.2) (sq_nonneg _))
        have hx1_le : lambOseenProfile x₁ ≤ (1 - Real.exp (-(x₂ ^ 2))) / x₁ := by
          unfold lambOseenProfile
          have hexp : Real.exp (-(x₂ ^ 2)) ≤ Real.exp (-(x₁ ^ 2)) :=
            Real.exp_le_exp.mpr (by nlinarith only [hx1_pos, hx1_lt_x2])
          exact div_le_div_of_nonneg_right (by linarith only [hexp]) (le_of_lt hx1_pos)
        linarith only [hinc, hx1_le, hbracket]
      · push Not at h1
        by_cases h2 : x ≤ x₂
        · -- Middle bracket [x₁, x₂]
          unfold lambOseenProfile
          have hexp : Real.exp (-(x₂ ^ 2)) ≤ Real.exp (-(x ^ 2)) :=
            Real.exp_le_exp.mpr (by nlinarith only [hx, h2])
          have hnum_le : 1 - Real.exp (-(x ^ 2)) ≤ 1 - Real.exp (-(x₂ ^ 2)) := by linarith only [hexp]
          have hnum_nn : 0 ≤ 1 - Real.exp (-(x ^ 2)) := by
            have := Real.exp_lt_one_iff.mpr (by nlinarith : -(x ^ 2) < 0)
            linarith only [this]
          have hstep1 : (1 - Real.exp (-(x ^ 2))) / x ≤ (1 - Real.exp (-(x ^ 2))) / x₁ :=
            div_le_div_of_nonneg_left hnum_nn hx1_pos (le_of_lt h1)
          have hstep2 : (1 - Real.exp (-(x ^ 2))) / x₁ ≤ (1 - Real.exp (-(x₂ ^ 2))) / x₁ :=
            div_le_div_of_nonneg_right hnum_le (le_of_lt hx1_pos)
          linarith only [hstep1, hstep2, hbracket]
        · push Not at h2
          -- Tail [x₂, ∞): lambOseenProfile is decreasing since h ≤ 0
          have hdec := nonneg_of_hasDerivAt_nonneg (f := fun t => lambOseenProfile x₂ - lambOseenProfile t)
            (f' := fun t => -(h t / t ^ 2)) (le_of_lt h2) (by ring_nf; exact le_rfl)
            (fun t ht => by
              rw [Set.uIcc_of_le (le_of_lt h2)] at ht
              exact ((hasDerivAt_const t (lambOseenProfile x₂)).sub
                (hf_deriv t (lt_of_lt_of_le hx2_pos ht.1))).congr_deriv (by ring))
            ((hc_h.continuousOn.div (continuousOn_id.pow 2)
              (fun t ht => pow_ne_zero 2 (ne_of_gt (lt_of_lt_of_le hx2_pos ht.1)))).neg)
            (fun t ht => by
              have hle0 : h t / t ^ 2 ≤ 0 := div_nonpos_of_nonpos_of_nonneg (hh_np_right t ht.1) (sq_nonneg t)
              linarith only [hle0])
          have hx2_le : lambOseenProfile x₂ ≤ (1 - Real.exp (-(x₂ ^ 2))) / x₁ := by
            unfold lambOseenProfile
            have hnum_nn : 0 ≤ 1 - Real.exp (-(x₂ ^ 2)) := by
              have := Real.exp_lt_one_iff.mpr (by nlinarith : -(x₂ ^ 2) < 0)
              linarith only [this]
            exact div_le_div_of_nonneg_left hnum_nn hx1_pos (le_of_lt hx1_lt_x2)
          linarith only [hdec, hx2_le, hbracket]
  -- Deduce bounds on sSup (lambOseenPeakConst)
  have hbdd : BddAbove (Set.range (fun x : ℝ => if 0 < x then lambOseenProfile x else 0)) := by
    refine ⟨6399 / 10000, ?_⟩
    rintro _ ⟨x, rfl⟩
    by_cases hx : 0 < x
    · simp only [hx, ↓reduceIte]; exact (hall x hx).2
    · simp only [hx, ↓reduceIte]; norm_num
  have hC_pos : 0 < lambOseenPeakConst := by
    have hmem : lambOseenProfile 1 ∈ Set.range (fun x : ℝ => if 0 < x then lambOseenProfile x else 0) :=
      ⟨1, by simp⟩
    exact lt_of_lt_of_le (hall 1 zero_lt_one).1 (le_csSup hbdd hmem)
  have hC_le : lambOseenPeakConst ≤ 6399 / 10000 := by
    refine csSup_le (Set.range_nonempty _) ?_
    rintro _ ⟨x, rfl⟩
    by_cases hx : 0 < x
    · simp only [hx, ↓reduceIte]; exact (hall x hx).2
    · simp only [hx, ↓reduceIte]; norm_num
  have hC_lt : lambOseenPeakConst < 16 / 25 := by linarith only [hC_le]
  have hconst_lt : 3 * lambOseenPeakConst ^ 2 / (16 * Real.pi ^ 2) < 1 / 125 := by
    have hpi : (314 / 100 : ℝ) < Real.pi := pi_gt_314
    rw [div_lt_div_iff₀ (by positivity) (by norm_num : (0 : ℝ) < 125)]
    nlinarith [hC_pos, hC_lt, hpi]
  exact ⟨hall, hC_pos, hC_lt, hconst_lt⟩

/-- **Theorem 72 (Lundgren–Lamb–Oseen Single-Ring Advective Shedding Bootstrap &
Closed-Form Global Attractor):**
1. **Exact `HasDerivAt`-verified Lundgren–Lamb–Oseen stretched core PDE & circulation conservation:**
   Under volume-preserving radial expansion `R(t) > 0` with `d/dt(R(t) v(t)) = 4 ν R(t)`
   (`v(t) = a(t)² > 0`), the stretched Lamb–Oseen vorticity profile
   `ω_θ(ρ, t) = (κ / (π v(t))) exp(-ρ² / v(t))` satisfies the exact stretched axisymmetric heat PDE
   `∂_t ω_θ - (Ṙ/(2R)) ρ ∂_ρ ω_θ - (Ṙ/R) ω_θ = ν (∂_{ρρ} ω_θ + (1/ρ) ∂_ρ ω_θ)`
   identically for all `ρ > 0`, with exact conserved poloidal circulation
   `∫₀^L 2πρ ω_θ(ρ, t) dρ = κ (1 - exp(-L² / v(t))) → κ` as `L → +∞`.
2. **Transit-time core broadening, Kirchhoff circularity optimality, bootstrap cancellation &
   strict Lamb–Oseen peak bound:**
   - Under `Ṙ ≤ M / R` (`M > 0`), `R(t₁) v(t₁) ≥ R(t₀) v(t₀) + (4ν / (3M)) (R(t₁)³ - R(t₀)³)`.
   - Kirchhoff ellipse optimality: `1 / (a + b) ≤ 1 / (2 √(ab))` for all `a, b > 0` (equality iff `a = b`).
   - Exact self-consistent bootstrap canceling `R_ring / R_src` identically: whenever
     `M = (C_LO κ / (2π)) (R_ring / a_ring) ≥ (C_LO κ / (2π)) (R_src / a_src)` and
     `R_ring a_ring² ≥ R_src a_src² + (4ν / (3M)) (R_ring³ - R_src³)` (`R_ring > R_src`),
     `Pe_r := M / ν ≤ (3 C_LO² / (16π²)) (κ / ν)²` with **zero** `R_ring / R_src` factor (`p_max = 0`).
   - Strict elementary numerical certificate: `0 < C_LO < 16/25 = 0.64` and
     `3 C_LO² / (16π²) < 1 / 125` (`0.008`).
3. **Exact closed-form global attractor ODE (`HasDerivAt`):**
   Setting `γ = 8πν / (C_LO κ)`, `u(R) = √R₀ a₀ + (γ/3)(R^(3/2) - R₀^(3/2))`, and
   `a(R) = u(R) / √R` solves `d/dR(R a(R)²) = (8πν / (C_LO κ)) R a(R)` identically on `R ≥ R₀`,
   and `Pe_r(R) = (C_LO κ / (2πν)) (R / a(R))` converges to
   `Pe_r^* = (3 C_LO² / (16π²)) (κ / ν)²` monotonically from **both** below (`Pe_r(R₀) < Pe_r^*`)
   and above (`Pe_r(R₀) > Pe_r^*`) as `R → +∞`. -/
theorem lundgren_lamb_oseen_single_ring_shedding_global_attractor :
    -- Part (a): Exact stretched Lamb–Oseen PDE & conserved circulation
    (∀ (κ ν : ℝ) (R v : ℝ → ℝ) (t R' v' : ℝ),
      0 < ν → 0 < R t → 0 < v t →
      HasDerivAt R R' t → HasDerivAt v v' t →
      R' * v t + R t * v' = 4 * ν * R t →
      HasDerivAt (fun s => R s * v s) (4 * ν * R t) t ∧
      (∀ ρ : ℝ, 0 < ρ →
        let ω := lundgrenOmegaTheta κ v ρ t
        let ω_t := ((v' / v t) * (ρ ^ 2 / v t - 1)) * ω
        let ω_r := -(2 * ρ / v t) * ω
        let ω_rr := (-(2 / v t) + 4 * ρ ^ 2 / v t ^ 2) * ω
        HasDerivAt (fun s => lundgrenOmegaTheta κ v ρ s) ω_t t ∧
        HasDerivAt (fun r => lundgrenOmegaTheta κ v r t) ω_r ρ ∧
        HasDerivAt (fun r => -(2 * r / v t) * lundgrenOmegaTheta κ v r t) ω_rr ρ ∧
        ω_t - (R' / (2 * R t)) * ρ * ω_r - (R' / R t) * ω = ν * (ω_rr + (1 / ρ) * ω_r)) ∧
      (∀ L : ℝ, 0 ≤ L →
        (∫ ρ in (0 : ℝ)..L, 2 * Real.pi * ρ * lundgrenOmegaTheta κ v ρ t) =
          κ * (1 - Real.exp (-(L ^ 2 / v t)))) ∧
      Tendsto (fun L : ℝ => ∫ ρ in (0 : ℝ)..L, 2 * Real.pi * ρ * lundgrenOmegaTheta κ v ρ t)
        atTop (nhds κ)) ∧
    -- Part (b1): Transit-time core broadening under Ṙ ≤ M / R
    (∀ (t₀ t₁ ν M : ℝ) (R v R' v' : ℝ → ℝ),
      t₀ ≤ t₁ → 0 < ν → 0 < M →
      (∀ t ∈ Set.uIcc t₀ t₁, HasDerivAt R (R' t) t ∧ HasDerivAt v (v' t) t) →
      ContinuousOn R' (Set.Icc t₀ t₁) → ContinuousOn v' (Set.Icc t₀ t₁) →
      (∀ t ∈ Set.Icc t₀ t₁, 0 < R t ∧ R' t ≤ M / R t ∧ R' t * v t + R t * v' t = 4 * ν * R t) →
      R t₀ * v t₀ + (4 * ν / (3 * M)) * (R t₁ ^ 3 - R t₀ ^ 3) ≤ R t₁ * v t₁) ∧
    -- Part (b2): Kirchhoff ellipse circularity optimality
    (∀ a b : ℝ, 0 < a → 0 < b →
      1 / (a + b) ≤ 1 / (2 * Real.sqrt (a * b)) ∧
      (1 / (a + b) = 1 / (2 * Real.sqrt (a * b)) ↔ a = b)) ∧
    -- Part (b3): Exact self-consistent bootstrap canceling R_ring / R_src & strict C_LO ceiling
    (∀ (R_src R_ring a_src a_ring ν κ C_LO M : ℝ),
      0 < R_src → R_src < R_ring → 0 < a_src → 0 < a_ring →
      0 < ν → 0 < κ → 0 < C_LO → 0 < M →
      M = (C_LO * κ / (2 * Real.pi)) * (R_ring / a_ring) →
      R_src * a_src ^ 2 + (4 * ν / (3 * M)) * (R_ring ^ 3 - R_src ^ 3) ≤ R_ring * a_ring ^ 2 →
      (((C_LO * κ / (2 * Real.pi)) * (R_src / a_src) ≤ M) →
        M / ν ≤ (3 * C_LO ^ 2 / (16 * Real.pi ^ 2)) * (κ / ν) ^ 2) ∧
      M / ν ≤ (3 * C_LO ^ 2 / (16 * Real.pi ^ 2)) * (κ / ν) ^ 2 /
        (1 - (R_src / R_ring) ^ 3)) ∧
    ((∀ x : ℝ, 0 < x → 0 < lambOseenProfile x ∧ lambOseenProfile x ≤ 6399 / 10000) ∧
      0 < lambOseenPeakConst ∧ lambOseenPeakConst < 16 / 25 ∧
      3 * lambOseenPeakConst ^ 2 / (16 * Real.pi ^ 2) < 1 / 125) ∧
    -- Part (c): Exact closed-form global attractor ODE & monotone convergence from above and below
    (∀ (ν κ C_LO R₀ a₀ : ℝ),
      0 < ν → 0 < κ → 0 < C_LO → 0 < R₀ → 0 < a₀ →
      let γ : ℝ := 8 * Real.pi * ν / (C_LO * κ)
      let Pe_star : ℝ := (3 * C_LO ^ 2 / (16 * Real.pi ^ 2)) * (κ / ν) ^ 2
      let Pe : ℝ → ℝ := fun R => (C_LO * κ / (2 * Real.pi * ν)) * (R / expandingRingA γ R₀ a₀ R)
      (∀ R : ℝ, R₀ ≤ R →
        0 < expandingRingU γ R₀ a₀ R ∧
        0 < expandingRingA γ R₀ a₀ R ∧
        R * (expandingRingA γ R₀ a₀ R) ^ 2 = (expandingRingU γ R₀ a₀ R) ^ 2 ∧
        HasDerivAt (expandingRingU γ R₀ a₀) ((γ / 2) * Real.sqrt R) R ∧
        HasDerivAt (fun r => r * (expandingRingA γ R₀ a₀ r) ^ 2)
          (γ * R * expandingRingA γ R₀ a₀ R) R) ∧
      Tendsto Pe atTop (nhds Pe_star) ∧
      (Pe R₀ < Pe_star → StrictMonoOn Pe (Set.Ici R₀) ∧ ∀ R : ℝ, R₀ ≤ R → Pe R < Pe_star) ∧
      (Pe_star < Pe R₀ → StrictAntiOn Pe (Set.Ici R₀) ∧ ∀ R : ℝ, R₀ ≤ R → Pe_star < Pe R) ∧
      (Pe R₀ = Pe_star → ∀ R : ℝ, R₀ ≤ R → Pe R = Pe_star)) := by
  refine ⟨?_, ?_, ?_, ?_, lambOseenProfile_bounds, ?_⟩
  · -- Part (a): Lundgren stretched Lamb–Oseen PDE & circulation conservation
    intro κ ν R v t R' v' hν hR hv hRd hvd hvar
    have hRne : R t ≠ 0 := ne_of_gt hR
    have hvne : v t ≠ 0 := ne_of_gt hv
    have hpine : Real.pi ≠ 0 := Real.pi_ne_zero
    have hd_Rv : HasDerivAt (fun s => R s * v s) (4 * ν * R t) t := by
      refine (hRd.mul hvd).congr_deriv ?_; linarith only [hvar]
    refine ⟨hd_Rv, ?_, ?_, ?_⟩
    · intro ρ hρ
      dsimp only
      have hρne : ρ ≠ 0 := ne_of_gt hρ
      have hd_t : HasDerivAt (fun s => lundgrenOmegaTheta κ v ρ s)
          (((v' / v t) * (ρ ^ 2 / v t - 1)) * lundgrenOmegaTheta κ v ρ t) t := by
        unfold lundgrenOmegaTheta
        have hd_pref : HasDerivAt (fun s => κ / (Real.pi * v s))
            (-(κ * v' / (Real.pi * v t ^ 2))) t := by
          have hd_den := hvd.const_mul Real.pi
          refine ((hasDerivAt_const t κ).fun_div hd_den (mul_ne_zero hpine hvne)).congr_deriv ?_
          field_simp [hpine, hvne]; ring
        have hd_arg : HasDerivAt (fun s => -(ρ ^ 2 / v s)) (ρ ^ 2 * v' / v t ^ 2) t := by
          refine (((hasDerivAt_const t (ρ ^ 2)).fun_div hvd hvne).neg).congr_deriv ?_
          field_simp [hvne]; ring
        have hd_exp := hasDerivAt_comp_exp' hd_arg
        refine (hd_pref.mul hd_exp).congr_deriv ?_
        field_simp [hpine, hvne]; ring
      have hd_r : HasDerivAt (fun r => lundgrenOmegaTheta κ v r t)
          (-(2 * ρ / v t) * lundgrenOmegaTheta κ v ρ t) ρ := by
        unfold lundgrenOmegaTheta
        have hd_arg : HasDerivAt (fun r => -(r ^ 2 / v t)) (-(2 * ρ / v t)) ρ := by
          refine ((((hasDerivAt_id' ρ).pow 2).div_const (v t)).neg).congr_deriv ?_
          field_simp [hvne]; ring
        refine ((hasDerivAt_comp_exp' hd_arg).const_mul (κ / (Real.pi * v t))).congr_deriv ?_
        ring
      have hd_rr : HasDerivAt (fun r => -(2 * r / v t) * lundgrenOmegaTheta κ v r t)
          ((-(2 / v t) + 4 * ρ ^ 2 / v t ^ 2) * lundgrenOmegaTheta κ v ρ t) ρ := by
        have hd_lin : HasDerivAt (fun r => -(2 * r / v t)) (-(2 / v t)) ρ := by
          refine ((((hasDerivAt_id' ρ).const_mul 2).div_const (v t)).neg).congr_deriv ?_
          field_simp [hvne]
        refine (hd_lin.mul hd_r).congr_deriv ?_
        field_simp [hvne]; ring
      refine ⟨hd_t, hd_r, hd_rr, ?_⟩
      have hv'_eq : v' = 4 * ν - (R' / R t) * v t := by
        have h1 : R t * v' = 4 * ν * R t - R' * v t := by linarith only [hvar]
        field_simp [hRne]; linarith only [h1]
      rw [hv'_eq]
      field_simp [hRne, hvne, hρne]; ring
    · -- Exact FTC poloidal circulation on [0, L]
      intro L hL
      let F : ℝ → ℝ := fun ρ => κ * (1 - Real.exp (-(ρ ^ 2 / v t)))
      have hF : ∀ ρ ∈ Set.uIcc (0 : ℝ) L,
          HasDerivAt F (2 * Real.pi * ρ * lundgrenOmegaTheta κ v ρ t) ρ := by
        intro ρ _
        unfold F lundgrenOmegaTheta
        have hd_arg : HasDerivAt (fun r => -(r ^ 2 / v t)) (-(2 * ρ / v t)) ρ := by
          refine ((((hasDerivAt_id' ρ).pow 2).div_const (v t)).neg).congr_deriv ?_
          field_simp [hvne]; ring
        have hd_e := hasDerivAt_comp_exp' hd_arg
        refine (((hasDerivAt_const ρ (1 : ℝ)).sub hd_e).const_mul κ).congr_deriv ?_
        field_simp [hpine, hvne]; ring
      have hcont : ContinuousOn (fun ρ => 2 * Real.pi * ρ * lundgrenOmegaTheta κ v ρ t) (Set.Icc 0 L) := by
        unfold lundgrenOmegaTheta
        exact ((continuousOn_const.mul continuousOn_id).mul
          (continuousOn_const.mul (Real.continuous_exp.continuousOn.comp
            (((continuousOn_id.pow 2).div_const (v t)).neg) (Set.mapsTo_univ _ _))))
      rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hF (hcont.intervalIntegrable_of_Icc hL)]
      dsimp only [F]
      simp only [ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, zero_div, neg_zero,
        Real.exp_zero, sub_self, mul_zero, sub_zero]
    · -- Limit as L → +∞ equals κ
      have hexp0 : Tendsto (fun L : ℝ => Real.exp (-(L ^ 2 / v t))) atTop (nhds 0) := by
        have htop : Tendsto (fun L : ℝ => L ^ 2 / v t) atTop atTop := by
          have h1 := Filter.Tendsto.const_mul_atTop (inv_pos.mpr hv)
            (tendsto_pow_atTop (by norm_num : 2 ≠ 0))
          refine h1.congr fun L => by ring
        exact Real.tendsto_exp_neg_atTop_nhds_zero.comp htop
      have hlim := ((tendsto_const_nhds (x := (1 : ℝ))).sub hexp0).const_mul κ
      simp only [sub_zero, mul_one] at hlim
      refine hlim.congr' ?_
      filter_upwards [eventually_ge_atTop (0 : ℝ)] with L hL
      let F : ℝ → ℝ := fun ρ => κ * (1 - Real.exp (-(ρ ^ 2 / v t)))
      have hF : ∀ ρ ∈ Set.uIcc (0 : ℝ) L,
          HasDerivAt F (2 * Real.pi * ρ * lundgrenOmegaTheta κ v ρ t) ρ := by
        intro ρ _
        unfold F lundgrenOmegaTheta
        have hd_arg : HasDerivAt (fun r => -(r ^ 2 / v t)) (-(2 * ρ / v t)) ρ := by
          refine ((((hasDerivAt_id' ρ).pow 2).div_const (v t)).neg).congr_deriv ?_
          field_simp [hvne]; ring
        refine (((hasDerivAt_const ρ (1 : ℝ)).sub (hasDerivAt_comp_exp' hd_arg)).const_mul κ).congr_deriv ?_
        field_simp [hpine, hvne]; ring
      have hcont : ContinuousOn (fun ρ => 2 * Real.pi * ρ * lundgrenOmegaTheta κ v ρ t) (Set.Icc 0 L) := by
        unfold lundgrenOmegaTheta
        exact ((continuousOn_const.mul continuousOn_id).mul
          (continuousOn_const.mul (Real.continuous_exp.continuousOn.comp
            (((continuousOn_id.pow 2).div_const (v t)).neg) (Set.mapsTo_univ _ _))))
      rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hF (hcont.intervalIntegrable_of_Icc hL)]
      dsimp only [F]
      simp only [ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, zero_div, neg_zero,
        Real.exp_zero, sub_self, mul_zero, sub_zero]
  · -- Part (b1): Transit-time core broadening under Ṙ ≤ M / R
    intro t₀ t₁ ν M R v R' v' ht hν hM hderiv hcontR' hcontv' hcond
    have hcontR : ContinuousOn R (Set.Icc t₀ t₁) := fun t ht' =>
      ((hderiv t (by rwa [Set.uIcc_of_le ht])).1).continuousAt.continuousWithinAt
    let g : ℝ → ℝ := fun t => R t * v t - (4 * ν / (3 * M)) * R t ^ 3 -
      (R t₀ * v t₀ - (4 * ν / (3 * M)) * R t₀ ^ 3)
    have hg : 0 ≤ g t₁ := by
      refine nonneg_of_hasDerivAt_nonneg (f := g)
        (f' := fun t => 4 * ν * R t - (4 * ν / M) * R t ^ 2 * R' t) ht
        (by dsimp only [g]; ring_nf; exact le_rfl)
        (fun t ht' => by
          have htI : t ∈ Set.Icc t₀ t₁ := by rwa [Set.uIcc_of_le ht] at ht'
          obtain ⟨hRd, hvd⟩ := hderiv t ht'
          have hd1 := hRd.mul hvd
          have hd2 := (hRd.pow 3).const_mul (4 * ν / (3 * M))
          refine ((hd1.sub hd2).sub_const _).congr_deriv ?_
          have hvar := (hcond t htI).2.2
          have hMne : M ≠ 0 := ne_of_gt hM
          norm_num
          field_simp [hMne]; nlinarith [hvar])
        ((continuousOn_const.mul hcontR).sub ((continuousOn_const.mul (hcontR.pow 2)).mul hcontR'))
        fun t htI => by
          obtain ⟨hRpos, hR'le, _⟩ := hcond t htI
          have hmul : R t ^ 2 * R' t ≤ M * R t := by
            have h1 := mul_le_mul_of_nonneg_left hR'le (sq_nonneg (R t))
            have h2 : R t ^ 2 * (M / R t) = M * R t := by field_simp [ne_of_gt hRpos]
            linarith only [h1, h2]
          have h3 := mul_le_mul_of_nonneg_left hmul (by positivity : 0 ≤ 4 * ν / M)
          have h4 : (4 * ν / M) * (M * R t) = 4 * ν * R t := by field_simp [ne_of_gt hM]
          have h5 : (4 * ν / M) * (R t ^ 2 * R' t) = (4 * ν / M) * R t ^ 2 * R' t := by ring
          linarith only [h3, h4, h5]
    dsimp only [g] at hg
    linarith only [hg]
  · -- Part (b2): Kirchhoff ellipse circularity optimality
    intro a b ha hb
    have hsq_a : Real.sqrt a ^ 2 = a := Real.sq_sqrt (le_of_lt ha)
    have hsq_b : Real.sqrt b ^ 2 = b := Real.sq_sqrt (le_of_lt hb)
    have hsq_ab : Real.sqrt (a * b) = Real.sqrt a * Real.sqrt b := Real.sqrt_mul (le_of_lt ha) b
    have hamgm : 2 * Real.sqrt (a * b) ≤ a + b := by
      rw [hsq_ab]; nlinarith [sq_nonneg (Real.sqrt a - Real.sqrt b), hsq_a, hsq_b]
    have hle : 1 / (a + b) ≤ 1 / (2 * Real.sqrt (a * b)) :=
      one_div_le_one_div_of_le (by positivity) hamgm
    refine ⟨hle, ?_⟩
    constructor
    · intro heq
      have h2 : a + b = 2 * Real.sqrt (a * b) := by
        have h1 : (a + b)⁻¹ = (2 * Real.sqrt (a * b))⁻¹ := by simpa only [one_div] using heq
        exact inv_inj.mp h1
      rw [hsq_ab] at h2
      have hsq0 : (Real.sqrt a - Real.sqrt b) ^ 2 = 0 := by nlinarith [h2, hsq_a, hsq_b]
      have heq_sq : Real.sqrt a = Real.sqrt b := sub_eq_zero.mp (sq_eq_zero_iff.mp hsq0)
      nlinarith [heq_sq, hsq_a, hsq_b]
    · intro hab; subst hab
      rw [Real.sqrt_mul_self (le_of_lt ha)]; ring
  · -- Part (b3): Exact self-consistent bootstrap canceling R_ring / R_src
    intro R_src R_ring a_src a_ring ν κ C_LO M hRs hRsRr has har hν hκ hC hM hM_eq hbroad
    have hpine : Real.pi ≠ 0 := Real.pi_ne_zero
    have hRrne : R_ring ≠ 0 := ne_of_gt (lt_trans hRs hRsRr)
    have hRr_pos : 0 < R_ring := lt_trans hRs hRsRr
    have ha_ring_eq : a_ring = (C_LO * κ / (2 * Real.pi * M)) * R_ring := by
      have h1 : M * a_ring = (C_LO * κ / (2 * Real.pi)) * R_ring := by
        rw [hM_eq]; field_simp [ne_of_gt har, hpine]
      field_simp [ne_of_gt hM, hpine] at h1 ⊢; linarith only [h1]
    refine ⟨?_, ?_⟩
    · -- Self-consistent global-max bootstrap: cancels R_ring / R_src completely!
      intro hM_src
      by_contra hgt
      push Not at hgt
      have hM_gt : 3 * C_LO ^ 2 * κ ^ 2 / (16 * Real.pi ^ 2 * ν) < M := by
        have hrew3 : (3 * C_LO ^ 2 / (16 * Real.pi ^ 2)) * (κ / ν) ^ 2 * ν =
            3 * C_LO ^ 2 * κ ^ 2 / (16 * Real.pi ^ 2 * ν) := by
          field_simp [hpine, ne_of_gt hν]
        have hmul := (lt_div_iff₀ hν).mp hgt
        linarith only [hmul, hrew3]
      have hcoeff_lt : (C_LO * κ / (2 * Real.pi * M)) ^ 2 < 4 * ν / (3 * M) := by
        rw [div_pow, div_lt_div_iff₀ (by positivity) (by positivity)]
        have hmul := (div_lt_iff₀ (by positivity : 0 < 16 * Real.pi ^ 2 * ν)).mp hM_gt
        nlinarith [hmul, hM]
      have has_ge : (C_LO * κ / (2 * Real.pi * M)) * R_src ≤ a_src := by
        have h1 : (C_LO * κ / (2 * Real.pi)) * R_src ≤ M * a_src := by
          have h := mul_le_mul_of_nonneg_right hM_src (le_of_lt has)
          have hrew : (C_LO * κ / (2 * Real.pi)) * (R_src / a_src) * a_src =
              (C_LO * κ / (2 * Real.pi)) * R_src := by field_simp [ne_of_gt has]
          linarith only [h, hrew]
        have h2 := mul_le_mul_of_nonneg_left h1 (le_of_lt (inv_pos.mpr hM))
        have hrew1 : M⁻¹ * ((C_LO * κ / (2 * Real.pi)) * R_src) =
            (C_LO * κ / (2 * Real.pi * M)) * R_src := by field_simp [ne_of_gt hM, hpine]
        have hrew2 : M⁻¹ * (M * a_src) = a_src := by field_simp [ne_of_gt hM]
        linarith only [h2, hrew1, hrew2]
      have hterm1 : (C_LO * κ / (2 * Real.pi * M)) ^ 2 * R_src ^ 3 ≤ R_src * a_src ^ 2 := by
        have hsq := pow_le_pow_left₀ (by positivity) has_ge 2
        rw [mul_pow] at hsq
        have hmul := mul_le_mul_of_nonneg_left hsq (le_of_lt hRs)
        linarith only [hmul, show R_src * ((C_LO * κ / (2 * Real.pi * M)) ^ 2 * R_src ^ 2) =
          (C_LO * κ / (2 * Real.pi * M)) ^ 2 * R_src ^ 3 by ring]
      have hdiff_pos : 0 < R_ring ^ 3 - R_src ^ 3 := by
        have hlt := pow_lt_pow_left₀ hRsRr (le_of_lt hRs) (by norm_num : 3 ≠ 0)
        linarith only [hlt]
      have hterm2 : (C_LO * κ / (2 * Real.pi * M)) ^ 2 * (R_ring ^ 3 - R_src ^ 3) <
          (4 * ν / (3 * M)) * (R_ring ^ 3 - R_src ^ 3) :=
        mul_lt_mul_of_pos_right hcoeff_lt hdiff_pos
      have hrhs_eq : R_ring * a_ring ^ 2 = (C_LO * κ / (2 * Real.pi * M)) ^ 2 * R_ring ^ 3 := by
        rw [ha_ring_eq]; ring
      linarith only [hbroad, hterm1, hterm2, hrhs_eq]
    · -- General bound without initial-radius hypothesis
      have hdiff_pos : 0 < 1 - (R_src / R_ring) ^ 3 := by
        have hlt : R_src / R_ring < 1 := (div_lt_one hRr_pos).mpr hRsRr
        have h3 : (R_src / R_ring) ^ 3 < 1 := by
          have := pow_lt_pow_left₀ hlt (by positivity) (by norm_num : 3 ≠ 0)
          simpa only [one_pow] using this
        linarith only [h3]
      have hdrop : (4 * ν / (3 * M)) * (R_ring ^ 3 - R_src ^ 3) ≤
          (C_LO * κ / (2 * Real.pi * M)) ^ 2 * R_ring ^ 3 := by
        have h1 : 0 ≤ R_src * a_src ^ 2 := by positivity
        have hrhs_eq : R_ring * a_ring ^ 2 = (C_LO * κ / (2 * Real.pi * M)) ^ 2 * R_ring ^ 3 := by
          rw [ha_ring_eq]; ring
        linarith only [hbroad, h1, hrhs_eq]
      have hfac : R_ring ^ 3 - R_src ^ 3 = R_ring ^ 3 * (1 - (R_src / R_ring) ^ 3) := by
        field_simp [hRrne]
      rw [hfac] at hdrop
      have hcancel : (4 * ν / (3 * M)) * (1 - (R_src / R_ring) ^ 3) ≤
          (C_LO * κ / (2 * Real.pi * M)) ^ 2 := by
        have hRr3 : 0 < R_ring ^ 3 := by positivity
        nlinarith [hdrop, hRr3]
      rw [div_le_div_iff₀ hν hdiff_pos]
      have hmul := mul_le_mul_of_nonneg_left hcancel (by positivity : 0 ≤ 3 * M ^ 2 / (4 * ν ^ 2))
      have hlhs : 3 * M ^ 2 / (4 * ν ^ 2) * (4 * ν / (3 * M) * (1 - (R_src / R_ring) ^ 3)) =
          M * (1 - (R_src / R_ring) ^ 3) / ν := by
        field_simp [ne_of_gt hM, ne_of_gt hν]
      have hrhs : 3 * M ^ 2 / (4 * ν ^ 2) * (C_LO * κ / (2 * Real.pi * M)) ^ 2 =
          (3 * C_LO ^ 2 / (16 * Real.pi ^ 2)) * (κ / ν) ^ 2 := by
        field_simp [ne_of_gt hM, ne_of_gt hν, hpine]; ring
      rw [hlhs, hrhs] at hmul
      have hmul2 := mul_le_mul_of_nonneg_right hmul (le_of_lt hν)
      rw [div_mul_cancel₀ _ (ne_of_gt hν)] at hmul2
      linarith only [hmul2]
  · -- Part (c): Exact closed-form global attractor ODE & monotone convergence
    intro ν κ C_LO R₀ a₀ hν hκ hC hR₀ ha₀
    dsimp only
    set γ : ℝ := 8 * Real.pi * ν / (C_LO * κ)
    set Pe_star : ℝ := (3 * C_LO ^ 2 / (16 * Real.pi ^ 2)) * (κ / ν) ^ 2
    set Pe : ℝ → ℝ := fun R => (C_LO * κ / (2 * Real.pi * ν)) * (R / expandingRingA γ R₀ a₀ R)
    have hγ_pos : 0 < γ := by positivity
    have hγ_ne : γ ≠ 0 := ne_of_gt hγ_pos
    have hpine : Real.pi ≠ 0 := Real.pi_ne_zero
    have hPe_star_eq : Pe_star = 12 / γ ^ 2 := by
      unfold Pe_star γ; field_simp [hpine, ne_of_gt hν, ne_of_gt hκ, ne_of_gt hC]; ring
    have hcoeff_eq : C_LO * κ / (2 * Real.pi * ν) = 4 / γ := by
      unfold γ; field_simp [hpine, ne_of_gt hν, ne_of_gt hκ, ne_of_gt hC]; ring
    have hu_pos : ∀ R : ℝ, R₀ ≤ R → 0 < expandingRingU γ R₀ a₀ R := by
      intro R hR
      unfold expandingRingU
      have hpow_le : R₀ ^ (3 / 2 : ℝ) ≤ R ^ (3 / 2 : ℝ) :=
        Real.rpow_le_rpow (le_of_lt hR₀) hR (by norm_num)
      have h1 : 0 < Real.sqrt R₀ * a₀ := mul_pos (Real.sqrt_pos.mpr hR₀) ha₀
      have h2 : 0 ≤ (γ / 3) * (R ^ (3 / 2 : ℝ) - R₀ ^ (3 / 2 : ℝ)) :=
        mul_nonneg (by positivity) (by linarith only [hpow_le])
      linarith only [h1, h2]
    have hODE : ∀ R : ℝ, R₀ ≤ R →
        0 < expandingRingU γ R₀ a₀ R ∧
        0 < expandingRingA γ R₀ a₀ R ∧
        R * (expandingRingA γ R₀ a₀ R) ^ 2 = (expandingRingU γ R₀ a₀ R) ^ 2 ∧
        HasDerivAt (expandingRingU γ R₀ a₀) ((γ / 2) * Real.sqrt R) R ∧
        HasDerivAt (fun r => r * (expandingRingA γ R₀ a₀ r) ^ 2)
          (γ * R * expandingRingA γ R₀ a₀ R) R := by
      intro R hR
      have hRpos : 0 < R := lt_of_lt_of_le hR₀ hR
      have hupos := hu_pos R hR
      have hapos : 0 < expandingRingA γ R₀ a₀ R :=
        div_pos hupos (Real.sqrt_pos.mpr hRpos)
      have hRa2 : R * (expandingRingA γ R₀ a₀ R) ^ 2 = (expandingRingU γ R₀ a₀ R) ^ 2 := by
        unfold expandingRingA
        rw [div_pow, Real.sq_sqrt (le_of_lt hRpos)]
        field_simp [ne_of_gt hRpos]
      have hd_u : HasDerivAt (expandingRingU γ R₀ a₀) ((γ / 2) * Real.sqrt R) R := by
        unfold expandingRingU
        have hd_p := F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_rpow_const_pos
          (p := (3 / 2 : ℝ)) hRpos
        refine (((hd_p.sub_const _).const_mul (γ / 3)).const_add _).congr_deriv ?_
        have hhalf : (3 / 2 : ℝ) - 1 = 1 / 2 := by norm_num
        rw [hhalf, ← Real.sqrt_eq_rpow]; ring
      have hd_Ra2 : HasDerivAt (fun r => r * (expandingRingA γ R₀ a₀ r) ^ 2)
          (γ * R * expandingRingA γ R₀ a₀ R) R := by
        have hEq : (fun r => r * (expandingRingA γ R₀ a₀ r) ^ 2) =ᶠ[nhds R]
            (fun r => (expandingRingU γ R₀ a₀ r) ^ 2) := by
          filter_upwards [lt_mem_nhds hRpos] with r hr
          unfold expandingRingA
          rw [div_pow, Real.sq_sqrt (le_of_lt hr)]
          field_simp [ne_of_gt hr]
        refine ((hd_u.pow 2).congr_of_eventuallyEq hEq).congr_deriv ?_
        unfold expandingRingA
        have hsq : Real.sqrt R ^ 2 = R := Real.sq_sqrt (le_of_lt hRpos)
        have hsqne : Real.sqrt R ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hRpos)
        norm_num
        field_simp [hsqne]
        rw [hsq]
      exact ⟨hupos, hapos, hRa2, hd_u, hd_Ra2⟩
    -- Closed-form representation Pe(R) = Pe_star / (1 + c₀ * R^(-3/2))
    set c₀ : ℝ := 3 * Real.sqrt R₀ * a₀ / γ - R₀ ^ (3 / 2 : ℝ)
    have hPe_rep : ∀ R : ℝ, R₀ ≤ R →
        0 < 1 + c₀ * R ^ (-(3 / 2 : ℝ)) ∧
        Pe R = Pe_star / (1 + c₀ * R ^ (-(3 / 2 : ℝ))) := by
      intro R hR
      have hRpos : 0 < R := lt_of_lt_of_le hR₀ hR
      have hR32_pos : 0 < R ^ (3 / 2 : ℝ) := Real.rpow_pos_of_pos hRpos _
      have hupos := hu_pos R hR
      have hden_eq : 1 + c₀ * R ^ (-(3 / 2 : ℝ)) =
          (3 / γ) * expandingRingU γ R₀ a₀ R / R ^ (3 / 2 : ℝ) := by
        unfold c₀ expandingRingU
        rw [Real.rpow_neg (le_of_lt hRpos)]
        field_simp [hγ_ne, ne_of_gt hR32_pos]; ring
      have hden_pos : 0 < 1 + c₀ * R ^ (-(3 / 2 : ℝ)) := by
        rw [hden_eq]; positivity
      refine ⟨hden_pos, ?_⟩
      rw [hden_eq, hPe_star_eq]
      unfold Pe expandingRingA
      rw [hcoeff_eq, rpow_three_halves_eq (le_of_lt hRpos)]
      have hsqne : Real.sqrt R ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hRpos)
      field_simp [hγ_ne, ne_of_gt hupos, ne_of_gt hRpos, hsqne]; ring
    have hc0_sign : (Pe R₀ < Pe_star → 0 < c₀) ∧
        (Pe_star < Pe R₀ → c₀ < 0) ∧ (Pe R₀ = Pe_star → c₀ = 0) := by
      obtain ⟨hden0_pos, hPe0⟩ := hPe_rep R₀ le_rfl
      have hR0_neg : 0 < R₀ ^ (-(3 / 2 : ℝ)) := Real.rpow_pos_of_pos hR₀ _
      have hPst_pos : 0 < Pe_star := by unfold Pe_star; positivity
      refine ⟨?_, ?_, ?_⟩
      · intro hlt
        rw [hPe0, div_lt_iff₀ hden0_pos] at hlt
        have h1 : 1 < 1 + c₀ * R₀ ^ (-(3 / 2 : ℝ)) := by nlinarith only [hlt, hPst_pos]
        nlinarith only [h1, hR0_neg]
      · intro hgt
        rw [hPe0, lt_div_iff₀ hden0_pos] at hgt
        have h1 : 1 + c₀ * R₀ ^ (-(3 / 2 : ℝ)) < 1 := by nlinarith only [hgt, hPst_pos]
        nlinarith only [h1, hR0_neg]
      · intro heq
        rw [hPe0] at heq
        have h1 : 1 + c₀ * R₀ ^ (-(3 / 2 : ℝ)) = 1 := by
          have := (div_eq_iff (ne_of_gt hden0_pos)).mp heq
          nlinarith only [this, hPst_pos]
        nlinarith only [h1, hR0_neg]
    refine ⟨hODE, ?_, ?_, ?_, ?_⟩
    · -- Convergence Pe(R) → Pe_star as R → +∞
      have h0 : Tendsto (fun R : ℝ => c₀ * R ^ (-(3 / 2 : ℝ))) atTop (nhds 0) := by
        have h := (tendsto_rpow_neg_atTop (by norm_num : (0 : ℝ) < 3 / 2)).const_mul c₀
        rwa [mul_zero] at h
      have hden_lim : Tendsto (fun R : ℝ => 1 + c₀ * R ^ (-(3 / 2 : ℝ))) atTop (nhds 1) := by
        simpa only [add_zero] using (tendsto_const_nhds (x := (1 : ℝ))).add h0
      have hlim := (tendsto_const_nhds (x := Pe_star)).div hden_lim one_ne_zero
      rw [div_one] at hlim
      refine hlim.congr' ?_
      filter_upwards [eventually_ge_atTop R₀] with R hR
      exact (hPe_rep R hR).2.symm
    · -- Monotone approach from BELOW
      intro hlt
      have hc0 := hc0_sign.1 hlt
      have hPst_pos : 0 < Pe_star := by unfold Pe_star; positivity
      refine ⟨?_, ?_⟩
      · intro R₁ hR₁ R₂ hR₂ h12
        obtain ⟨hd1, hrep1⟩ := hPe_rep R₁ hR₁
        obtain ⟨hd2, hrep2⟩ := hPe_rep R₂ hR₂
        rw [hrep1, hrep2]
        have hpow_lt : R₂ ^ (-(3 / 2 : ℝ)) < R₁ ^ (-(3 / 2 : ℝ)) :=
          Real.rpow_lt_rpow_of_neg (lt_of_lt_of_le hR₀ hR₁) h12 (by norm_num)
        exact div_lt_div_of_pos_left hPst_pos hd2 (by nlinarith only [hc0, hpow_lt])
      · intro R hR
        obtain ⟨hd, hrep⟩ := hPe_rep R hR
        change Pe R < Pe_star
        rw [hrep, div_lt_iff₀ hd]
        have hpow : 0 < R ^ (-(3 / 2 : ℝ)) := Real.rpow_pos_of_pos (lt_of_lt_of_le hR₀ hR) _
        have hcR : 0 < c₀ * R ^ (-(3 / 2 : ℝ)) := mul_pos hc0 hpow
        nlinarith only [hcR, hPst_pos]
    · -- Monotone approach from ABOVE
      intro hgt
      have hc0 := hc0_sign.2.1 hgt
      have hPst_pos : 0 < Pe_star := by unfold Pe_star; positivity
      refine ⟨?_, ?_⟩
      · intro R₁ hR₁ R₂ hR₂ h12
        obtain ⟨hd1, hrep1⟩ := hPe_rep R₁ hR₁
        obtain ⟨hd2, hrep2⟩ := hPe_rep R₂ hR₂
        rw [hrep1, hrep2]
        have hpow_lt : R₂ ^ (-(3 / 2 : ℝ)) < R₁ ^ (-(3 / 2 : ℝ)) :=
          Real.rpow_lt_rpow_of_neg (lt_of_lt_of_le hR₀ hR₁) h12 (by norm_num)
        exact div_lt_div_of_pos_left hPst_pos hd1 (by nlinarith only [hc0, hpow_lt])
      · intro R hR
        obtain ⟨hd, hrep⟩ := hPe_rep R hR
        change Pe_star < Pe R
        rw [hrep, lt_div_iff₀ hd]
        have hpow : 0 < R ^ (-(3 / 2 : ℝ)) := Real.rpow_pos_of_pos (lt_of_lt_of_le hR₀ hR) _
        have hcR : c₀ * R ^ (-(3 / 2 : ℝ)) < 0 := mul_neg_of_neg_of_pos hc0 hpow
        nlinarith only [hcR, hPst_pos]
    · -- Exact invariant fixed point
      intro heq R hR
      have hc0 := hc0_sign.2.2 heq
      change Pe R = Pe_star
      rw [(hPe_rep R hR).2, hc0, zero_mul, add_zero, div_one]

-- ============================================================================
-- Section 5: Theorem 73 — Upper-Half-Plane Poloidal Circulation & Static Two-Radius Multipoles
-- ============================================================================

private lemma multipole_dist_floor (R ρ s θ : ℝ) (hR : 0 ≤ R) (hρ : 0 ≤ ρ) :
    (R - ρ) ^ 2 + s ^ 2 ≤ R ^ 2 + ρ ^ 2 - 2 * R * ρ * Real.cos θ + s ^ 2 := by
  have hcos : Real.cos θ ≤ 1 := Real.cos_le_one θ
  have hprod : 0 ≤ 2 * R * ρ := by positivity
  nlinarith [hcos, hprod]

private lemma multipole_outer_to_inner
    (R R_src ρ s θ δ_r δ_z Γ₀ ν : ℝ)
    (hR : 0 < R) (hRs : 0 < R_src) (h2Rρ : 2 * R ≤ ρ) (hs : 0 ≤ s)
    (hδr : 0 < δ_r) (hδz : 0 < δ_z) (hν : 0 < ν) :
    let D2 : ℝ := R ^ 2 + ρ ^ 2 - 2 * R * ρ * Real.cos θ + s ^ 2
    let K_pois : ℝ := 3 * R ^ 2 * s * ρ ^ 3 * Real.sin θ ^ 2 / D2 ^ (5 / 2 : ℝ)
    let ω1_0 : ℝ := (min δ_r δ_z) ^ 2 / ν * (Γ₀ ^ 2 / (R_src ^ 4 * δ_z))
    let K_bih : ℝ := R ^ 2 * (2 * s ^ 2 - (R ^ 2 + ρ ^ 2 - 2 * R * ρ * Real.cos θ)) /
        (D2 ^ (5 / 2 : ℝ) * ρ)
    (R_src / 2 ≤ ρ → ρ ≤ 2 * R_src → s ≤ 2 * R_src → δ_r ≤ R_src → δ_z ≤ R_src →
      K_pois * ω1_0 * (δ_r * δ_z) ≤ 6144 * (Γ₀ ^ 2 / ν) * (R / R_src) ^ 2) ∧
    (δ_r ≤ ρ → δ_z ≤ ρ → |K_bih| * (δ_r * δ_z) ≤ 16 * (R / ρ) ^ 2) := by
  dsimp only
  have hρ_pos : 0 < ρ := by linarith only [hR, h2Rρ]
  set D2 : ℝ := R ^ 2 + ρ ^ 2 - 2 * R * ρ * Real.cos θ + s ^ 2
  have hD2_lb : (ρ / 2) ^ 2 ≤ D2 := by
    have hd := multipole_dist_floor R ρ s θ (le_of_lt hR) (le_of_lt hρ_pos)
    nlinarith [hd, h2Rρ, sq_nonneg s]
  have hD2_pos : 0 < D2 := lt_of_lt_of_le (by positivity) hD2_lb
  have hD2_52 : (ρ / 2) ^ 5 ≤ D2 ^ (5 / 2 : ℝ) := by
    have h := Real.rpow_le_rpow (by positivity) hD2_lb (by norm_num : (0 : ℝ) ≤ 5 / 2)
    have hl : ((ρ / 2) ^ 2) ^ (5 / 2 : ℝ) = (ρ / 2) ^ 5 := by
      rw [rpow_five_halves_eq (by positivity), Real.sqrt_sq (by positivity)]; ring
    rwa [hl] at h
  have hD2_32 : (ρ / 2) ^ 3 ≤ D2 ^ (3 / 2 : ℝ) := by
    have h := Real.rpow_le_rpow (by positivity) hD2_lb (by norm_num : (0 : ℝ) ≤ 3 / 2)
    have hl : ((ρ / 2) ^ 2) ^ (3 / 2 : ℝ) = (ρ / 2) ^ 3 := by
      rw [rpow_three_halves_eq (by positivity), Real.sqrt_sq (by positivity)]; ring
    rwa [hl] at h
  have hsin2 : Real.sin θ ^ 2 ≤ 1 := by
    nlinarith [Real.sin_sq_add_cos_sq θ, sq_nonneg (Real.cos θ)]
  refine ⟨?_, ?_⟩
  · intro hρlb hρub hs_ub hδrs hδzs
    have hK_ub : 3 * R ^ 2 * s * ρ ^ 3 * Real.sin θ ^ 2 / D2 ^ (5 / 2 : ℝ) ≤
        6144 * R ^ 2 / R_src := by
      have hnum1 : 3 * R ^ 2 * s * ρ ^ 3 * Real.sin θ ^ 2 ≤ 3 * R ^ 2 * s * ρ ^ 3 := by
        have : 0 ≤ 3 * R ^ 2 * s * ρ ^ 3 := by positivity
        nlinarith [hsin2, this]
      have hdiv := div_le_div₀ (by positivity) hnum1 (by positivity) hD2_52
      have hrew : 3 * R ^ 2 * s * ρ ^ 3 / (ρ / 2) ^ 5 = 96 * R ^ 2 * s / ρ ^ 2 := by
        field_simp [ne_of_gt hρ_pos]; ring
      rw [hrew] at hdiv
      have hρ2 : (R_src / 2) ^ 2 ≤ ρ ^ 2 := pow_le_pow_left₀ (by positivity) hρlb 2
      have hnum2 : 96 * R ^ 2 * s ≤ 96 * R ^ 2 * (2 * R_src) :=
        mul_le_mul_of_nonneg_left hs_ub (by positivity)
      have hdiv2 := div_le_div₀ (by positivity) hnum2 (by positivity) hρ2
      have hrew2 : 96 * R ^ 2 * (2 * R_src) / (R_src / 2) ^ 2 = 768 * R ^ 2 / R_src := by
        field_simp [ne_of_gt hRs]; ring
      have h768 : 768 * R ^ 2 / R_src ≤ 6144 * R ^ 2 / R_src :=
        div_le_div_of_nonneg_right (by nlinarith [sq_nonneg R]) (le_of_lt hRs)
      linarith only [hdiv, hdiv2, hrew2, h768]
    have hmin2 : (min δ_r δ_z) ^ 2 ≤ R_src ^ 2 :=
      pow_le_pow_left₀ (le_min (le_of_lt hδr) (le_of_lt hδz))
        (le_trans (min_le_left _ _) hδrs) 2
    have hω1_le : (min δ_r δ_z) ^ 2 / ν * (Γ₀ ^ 2 / (R_src ^ 4 * δ_z)) * (δ_r * δ_z) ≤
        (Γ₀ ^ 2 / ν) / R_src := by
      have hsimp : (min δ_r δ_z) ^ 2 / ν * (Γ₀ ^ 2 / (R_src ^ 4 * δ_z)) * (δ_r * δ_z) =
          (Γ₀ ^ 2 / ν) * ((min δ_r δ_z) ^ 2 * δ_r / R_src ^ 4) := by
        field_simp [ne_of_gt hν, ne_of_gt hRs, ne_of_gt hδz]
      rw [hsimp]
      have hfrac : (min δ_r δ_z) ^ 2 * δ_r / R_src ^ 4 ≤ 1 / R_src := by
        rw [div_le_div_iff₀ (by positivity) hRs]
        have h1 : (min δ_r δ_z) ^ 2 * δ_r ≤ R_src ^ 2 * R_src :=
          mul_le_mul hmin2 hδrs (le_of_lt hδr) (by positivity)
        nlinarith [h1, hRs]
      have hmul := mul_le_mul_of_nonneg_left hfrac (by positivity : 0 ≤ Γ₀ ^ 2 / ν)
      have hrew : Γ₀ ^ 2 / ν * (1 / R_src) = Γ₀ ^ 2 / ν / R_src := by ring
      linarith only [hmul, hrew]
    have hmul := mul_le_mul hK_ub hω1_le (by positivity) (by positivity)
    have hrew1 : 3 * R ^ 2 * s * ρ ^ 3 * Real.sin θ ^ 2 / D2 ^ (5 / 2 : ℝ) *
          ((min δ_r δ_z) ^ 2 / ν * (Γ₀ ^ 2 / (R_src ^ 4 * δ_z))) * (δ_r * δ_z) =
        (3 * R ^ 2 * s * ρ ^ 3 * Real.sin θ ^ 2 / D2 ^ (5 / 2 : ℝ)) *
          ((min δ_r δ_z) ^ 2 / ν * (Γ₀ ^ 2 / (R_src ^ 4 * δ_z)) * (δ_r * δ_z)) := by ring
    have hrew2 : 6144 * R ^ 2 / R_src * (Γ₀ ^ 2 / ν / R_src) =
        6144 * (Γ₀ ^ 2 / ν) * (R / R_src) ^ 2 := by
      field_simp [ne_of_gt hRs, ne_of_gt hν]
    linarith only [hmul, hrew1, hrew2]
  · intro hδrρ hδzρ
    set r_th2 : ℝ := R ^ 2 + ρ ^ 2 - 2 * R * ρ * Real.cos θ
    have hrth_nn : 0 ≤ r_th2 := by
      have h := multipole_dist_floor R ρ 0 θ (le_of_lt hR) (le_of_lt hρ_pos)
      simp only [ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, add_zero] at h
      exact le_trans (sq_nonneg _) h
    have habs_num : |2 * s ^ 2 - r_th2| ≤ 2 * D2 := by
      rw [abs_le]; constructor <;> nlinarith [hrth_nn, sq_nonneg s, show D2 = r_th2 + s ^ 2 from rfl]
    have hKbih_ub : |R ^ 2 * (2 * s ^ 2 - r_th2) / (D2 ^ (5 / 2 : ℝ) * ρ)| ≤
        16 * R ^ 2 / ρ ^ 4 := by
      rw [abs_div, abs_mul, abs_of_pos (sq_pos_of_pos hR),
        abs_of_pos (mul_pos (Real.rpow_pos_of_pos hD2_pos _) hρ_pos)]
      have hD52_eq : D2 ^ (5 / 2 : ℝ) = D2 * D2 ^ (3 / 2 : ℝ) := by
        rw [rpow_five_halves_eq (le_of_lt hD2_pos), rpow_three_halves_eq (le_of_lt hD2_pos)]; ring
      have hstep1 : R ^ 2 * |2 * s ^ 2 - r_th2| / (D2 ^ (5 / 2 : ℝ) * ρ) ≤
          2 * R ^ 2 / (D2 ^ (3 / 2 : ℝ) * ρ) := by
        rw [hD52_eq]
        have hnum := mul_le_mul_of_nonneg_left habs_num (sq_nonneg R)
        have hdiv := div_le_div_of_nonneg_right hnum
          (le_of_lt (mul_pos (mul_pos hD2_pos (Real.rpow_pos_of_pos hD2_pos (3 / 2 : ℝ))) hρ_pos))
        have hcancel : R ^ 2 * (2 * D2) / (D2 * D2 ^ (3 / 2 : ℝ) * ρ) =
            2 * R ^ 2 / (D2 ^ (3 / 2 : ℝ) * ρ) := by
          field_simp [ne_of_gt hD2_pos, ne_of_gt (Real.rpow_pos_of_pos hD2_pos (3 / 2 : ℝ)), ne_of_gt hρ_pos]
        linarith only [hdiv, hcancel]
      have hstep2 : 2 * R ^ 2 / (D2 ^ (3 / 2 : ℝ) * ρ) ≤ 16 * R ^ 2 / ρ ^ 4 := by
        have hdiv := div_le_div_of_nonneg_left (by positivity : 0 ≤ 2 * R ^ 2) (by positivity)
          (mul_le_mul_of_nonneg_right hD2_32 (le_of_lt hρ_pos))
        have hrew : 2 * R ^ 2 / ((ρ / 2) ^ 3 * ρ) = 16 * R ^ 2 / ρ ^ 4 := by
          field_simp [ne_of_gt hρ_pos]; ring
        rwa [hrew] at hdiv
      exact le_trans hstep1 hstep2
    have hvol : δ_r * δ_z ≤ ρ ^ 2 := by
      have := mul_le_mul hδrρ hδzρ (le_of_lt hδz) (le_of_lt hρ_pos); linarith only [this, sq ρ]
    have hmul := mul_le_mul hKbih_ub hvol (by positivity) (by positivity)
    have hrew : 16 * R ^ 2 / ρ ^ 4 * ρ ^ 2 = 16 * (R / ρ) ^ 2 := by
      field_simp [ne_of_gt hρ_pos]
    exact le_trans hmul (le_of_eq hrew)

/-- **Theorem 73 (Upper-Half-Plane Poloidal Circulation Law, Odd-in-`z` Swirl Cancellation,
and Static Two-Radius 5D Multipole Decay Laws):**
1. **Exact cylindrical `ω_θ` divergence identity, near-axis limit, advection divergence &
   finite-box FTC circulation balance (`HasDerivAt` / FTC):**
   - Pointwise on `r > 0`: `ω_θ'' + ω_θ'/r - ω_θ/r² = ∂_r((1/r) ∂_r(r ω_θ))`, and under the
     smooth near-axis factorization `ω_θ(r) = r ω₁(r)`, `(1/r) ∂_r(r² ω₁) = 2 ω₁(r) + r ω₁'(r) → 2 ω₁(0)`
     as `r → 0⁺`.
   - Advection divergence identity under axisymmetric incompressibility `u_r + r u_r' + r u_z' = 0`:
     `u_r ω_r + u_z ω_z - (u_r / r) ω_θ = ∂_r(u_r ω_θ) + ∂_z(u_z ω_θ)`.
   - Exact finite-box `[ε, R] × [0, Z]` FTC circulation balance: integrating the viscous and
     swirl forcing terms gives
     `ν ∫₀^Z [(2 ω₁(R, z) + R ω₁_r(R, z)) - (2 ω₁(ε, z) + ε ω₁_r(ε, z))] dz`
     `+ ν ∫_ε^R [ω_z(r, Z) - ω_z(r, 0)] dr + ∫_ε^R (Γ(r, Z)² - Γ(r, 0)²) / r³ dr`,
     yielding the exact upper-half-plane poloidal circulation law
     `-2ν ∫₀^Z ω₁(0, z) dz - ν ∫_ε^R ω_z(r, 0) dr - ∫_ε^R Γ(r, 0)² / r³ dr`
     when outer fluxes vanish and `ε → 0⁺`.
2. **Exact odd-in-`z` swirl cancellation & static two-radius 5D multipole decay exponents:**
   - Whenever `Γ(r, -z) = -Γ(r, z)` (odd-in-`z` `H3-NearAxis` swirl), `Γ(r, 0) = 0` identically,
     so the net upper-half-plane swirl poloidal circulation production vanishes identically.
   - From the exact 5D trigonometric distance floor
     `R² + ρ² - 2 R ρ cos θ + s² ≥ (R - ρ)² + s²` (for all `θ ∈ ℝ`):
     - **Inner-to-outer (`ρ ≤ R/2`):** 5D Poisson isotropic source decays cubically
       `(R_src / R)³` (`k = 3`), 5D Poisson tall source decays quadratically `(R_src / R)²` (`k = 2`),
       and 5D biharmonic isotropic source decays linearly `(R_src / R)¹` (`k = 1`).
     - **Outer-to-inner (`ρ ≥ 2 R`):** both 5D Poisson and 5D biharmonic sources decay
       quadratically `(R / R_src)²` (`k = 2`). -/
theorem upper_half_plane_poloidal_circulation_and_odd_swirl_cancellation :
    -- Part (a1): Exact cylindrical ω_θ radial divergence, near-axis limit & advection divergence
    (∀ (ω_θ ω_θ_r ω_1 : ℝ → ℝ) (r ω_θ' ω_θ'' ω_1' : ℝ), 0 < r →
      HasDerivAt ω_θ ω_θ' r → ω_θ_r r = ω_θ' → HasDerivAt ω_θ_r ω_θ'' r →
      HasDerivAt (fun s => (ω_θ s + s * ω_θ_r s) / s) (ω_θ'' + ω_θ' / r - ω_θ r / r ^ 2) r ∧
      (ω_θ r = r * ω_1 r → ω_θ' = ω_1 r + r * ω_1' →
        (ω_θ r + r * ω_θ') / r = 2 * ω_1 r + r * ω_1')) ∧
    (∀ (ω_1 ω_1_r : ℝ → ℝ), ContinuousAt ω_1 0 →
      Tendsto (fun r : ℝ => r * ω_1_r r) (nhdsWithin 0 (Set.Ioi 0)) (nhds 0) →
      Tendsto (fun r : ℝ => 2 * ω_1 r + r * ω_1_r r) (nhdsWithin 0 (Set.Ioi 0)) (nhds (2 * ω_1 0))) ∧
    (∀ (u_r u_z ω_rad ω_ax : ℝ → ℝ) (r z u_r' u_z' ω_r ω_z : ℝ), 0 < r →
      ω_ax z = ω_rad r →
      HasDerivAt u_r u_r' r → HasDerivAt ω_rad ω_r r →
      HasDerivAt u_z u_z' z → HasDerivAt ω_ax ω_z z →
      u_r r + r * u_r' + r * u_z' = 0 →
      HasDerivAt (fun s => u_r s * ω_rad s) (u_r' * ω_rad r + u_r r * ω_r) r ∧
      HasDerivAt (fun s => u_z s * ω_ax s) (u_z' * ω_rad r + u_z z * ω_z) z ∧
      u_r r * ω_r + u_z z * ω_z - (u_r r / r) * ω_rad r =
        (u_r' * ω_rad r + u_r r * ω_r) + (u_z' * ω_rad r + u_z z * ω_z)) ∧
    -- Part (a2): Exact finite-box [ε, R] × [0, Z] FTC poloidal circulation balance
    (∀ (ε R Z ν : ℝ) (ω_1 ω_1r ω_r ω_rr ω_z ω_zz Γ Γ_z : ℝ → ℝ → ℝ),
      0 < ε → ε ≤ R → 0 ≤ Z →
      (∀ z ∈ Set.Icc 0 Z, ∀ r ∈ Set.uIcc ε R,
        HasDerivAt (fun s => s * ω_1 s z) (ω_r r z) r ∧
        ω_r r z = ω_1 r z + r * ω_1r r z ∧
        HasDerivAt (fun s => ω_r s z) (ω_rr r z) r) →
      (∀ z ∈ Set.Icc 0 Z, ContinuousOn (fun r => ω_rr r z + ω_r r z / r - r * ω_1 r z / r ^ 2)
        (Set.Icc ε R)) →
      (∀ r ∈ Set.Icc ε R, ∀ z ∈ Set.uIcc 0 Z,
        HasDerivAt (fun s => ω_z r s) (ω_zz r z) z ∧
        HasDerivAt (fun s => Γ r s) (Γ_z r z) z) →
      (∀ r ∈ Set.Icc ε R, ContinuousOn (fun z => ω_zz r z) (Set.Icc 0 Z) ∧
        ContinuousOn (fun z => 2 * Γ r z * Γ_z r z / r ^ 3) (Set.Icc 0 Z)) →
      (∫ z in (0 : ℝ)..Z, ν * (∫ r in ε..R, (ω_rr r z + ω_r r z / r - r * ω_1 r z / r ^ 2))) +
        (∫ r in ε..R, ν * (∫ z in (0 : ℝ)..Z, ω_zz r z)) +
        (∫ r in ε..R, ∫ z in (0 : ℝ)..Z, 2 * Γ r z * Γ_z r z / r ^ 3) =
      (∫ z in (0 : ℝ)..Z, ν * ((2 * ω_1 R z + R * ω_1r R z) - (2 * ω_1 ε z + ε * ω_1r ε z))) +
        (∫ r in ε..R, ν * (ω_z r Z - ω_z r 0)) +
        (∫ r in ε..R, (Γ r Z ^ 2 - Γ r 0 ^ 2) / r ^ 3)) ∧
    -- Part (b1): Odd-in-z swirl cancellation
    (∀ (ε R Z : ℝ) (Γ : ℝ → ℝ → ℝ),
      (∀ r z, Γ r (-z) = -(Γ r z)) →
      (∀ r, Γ r 0 = 0) ∧
      ((∀ r ∈ Set.Icc ε R, Γ r Z = 0) →
        ε ≤ R → (∫ r in ε..R, (Γ r Z ^ 2 - Γ r 0 ^ 2) / r ^ 3) = 0)) ∧
    -- Part (b2): Static two-radius 5D Poisson & biharmonic multipole decay bounds
    ((∀ R ρ s θ : ℝ, 0 ≤ R → 0 ≤ ρ →
        (R - ρ) ^ 2 + s ^ 2 ≤ R ^ 2 + ρ ^ 2 - 2 * R * ρ * Real.cos θ + s ^ 2) ∧
      -- Inner-to-outer (ρ ≤ R/2): k = 3 (Poisson isotropic), k = 2 (Poisson tall), k = 1 (biharmonic isotropic)
      (∀ (R R_src ρ s θ δ_r δ_z Γ₀ ν : ℝ),
        0 < R → 0 < R_src → 0 < ρ → ρ ≤ R / 2 → 0 ≤ s → 0 < δ_r → 0 < δ_z → 0 < ν →
        let D2 : ℝ := R ^ 2 + ρ ^ 2 - 2 * R * ρ * Real.cos θ + s ^ 2
        let K_pois : ℝ := 3 * R ^ 2 * s * ρ ^ 3 * Real.sin θ ^ 2 / D2 ^ (5 / 2 : ℝ)
        let ω1_0 : ℝ := (min δ_r δ_z) ^ 2 / ν * (Γ₀ ^ 2 / (R_src ^ 4 * δ_z))
        let K_bih : ℝ := R ^ 2 * (2 * s ^ 2 - (R ^ 2 + ρ ^ 2 - 2 * R * ρ * Real.cos θ)) /
            (D2 ^ (5 / 2 : ℝ) * ρ)
        (ρ ≤ R_src → s ≤ R_src → δ_r ≤ R_src → δ_z ≤ R_src →
          K_pois * ω1_0 * (δ_r * δ_z) ≤ 96 * (Γ₀ ^ 2 / ν) * (R_src / R) ^ 3) ∧
        (ρ ≤ R_src → s ≤ R → δ_r ≤ R_src → δ_r ≤ δ_z →
          K_pois * ω1_0 * (δ_r * δ_z) ≤ 96 * (Γ₀ ^ 2 / ν) * (R_src / R) ^ 2) ∧
        (R_src / 2 ≤ ρ → δ_r ≤ R_src → δ_z ≤ R_src →
          |K_bih| * (δ_r * δ_z) ≤ 32 * (R_src / R))) ∧
      -- Outer-to-inner (ρ ≥ 2 R): k = 2 for both 5D Poisson and 5D biharmonic
      (∀ (R R_src ρ s θ δ_r δ_z Γ₀ ν : ℝ),
        0 < R → 0 < R_src → 2 * R ≤ ρ → 0 ≤ s → 0 < δ_r → 0 < δ_z → 0 < ν →
        let D2 : ℝ := R ^ 2 + ρ ^ 2 - 2 * R * ρ * Real.cos θ + s ^ 2
        let K_pois : ℝ := 3 * R ^ 2 * s * ρ ^ 3 * Real.sin θ ^ 2 / D2 ^ (5 / 2 : ℝ)
        let ω1_0 : ℝ := (min δ_r δ_z) ^ 2 / ν * (Γ₀ ^ 2 / (R_src ^ 4 * δ_z))
        let K_bih : ℝ := R ^ 2 * (2 * s ^ 2 - (R ^ 2 + ρ ^ 2 - 2 * R * ρ * Real.cos θ)) /
            (D2 ^ (5 / 2 : ℝ) * ρ)
        (R_src / 2 ≤ ρ → ρ ≤ 2 * R_src → s ≤ 2 * R_src → δ_r ≤ R_src → δ_z ≤ R_src →
          K_pois * ω1_0 * (δ_r * δ_z) ≤ 6144 * (Γ₀ ^ 2 / ν) * (R / R_src) ^ 2) ∧
        (δ_r ≤ ρ → δ_z ≤ ρ → |K_bih| * (δ_r * δ_z) ≤ 16 * (R / ρ) ^ 2))) := by
  have hdist : ∀ R ρ s θ : ℝ, 0 ≤ R → 0 ≤ ρ →
      (R - ρ) ^ 2 + s ^ 2 ≤ R ^ 2 + ρ ^ 2 - 2 * R * ρ * Real.cos θ + s ^ 2 := by
    intro R ρ s θ hR hρ
    have hcos : Real.cos θ ≤ 1 := Real.cos_le_one θ
    have hprod : 0 ≤ 2 * R * ρ := by positivity
    nlinarith [hcos, hprod]
  refine ⟨?_, ?_, ?_, ?_, ?_, hdist, ?_, ?_⟩
  · -- Part (a1): Cylindrical ω_θ radial divergence identity
    intro ω_θ ω_θ_r ω_1 r ω_θ' ω_θ'' ω_1' hr hω hωr_eq hωr
    have hrne : r ≠ 0 := ne_of_gt hr
    refine ⟨?_, ?_⟩
    · have hnum := hω.add ((hasDerivAt_id' r).mul hωr)
      refine (hnum.fun_div (hasDerivAt_id' r) hrne).congr_deriv ?_
      simp only [Pi.add_apply, Pi.mul_apply]
      rw [hωr_eq]; field_simp [hrne]; ring
    · intro hfac hder
      rw [hfac, hder]; field_simp [hrne]; ring
  · -- Near-axis limit 2 ω₁(r) + r ω₁'(r) → 2 ω₁(0)
    intro ω_1 ω_1_r hcont htail
    have h1 : Tendsto (fun r => 2 * ω_1 r) (nhdsWithin 0 (Set.Ioi 0)) (nhds (2 * ω_1 0)) :=
      (hcont.tendsto.mono_left nhdsWithin_le_nhds).const_mul 2
    simpa only [add_zero] using h1.add htail
  · -- Advection divergence identity under axisymmetric incompressibility
    intro u_r u_z ω_rad ω_ax r z u_r' u_z' ω_r ω_z hr hωeq hur hωrd huz hωzd hdiv
    refine ⟨hur.mul hωrd, ?_, ?_⟩
    · have h := huz.mul hωzd; rwa [hωeq] at h
    · have h1 : u_r' + u_z' = -(u_r r / r) := by
        field_simp [ne_of_gt hr]; linarith only [hdiv]
      have h2 : (u_r' + u_z') * ω_rad r = -(u_r r / r) * ω_rad r := congrArg (· * ω_rad r) h1
      linarith only [h2]
  · -- Part (a2): Exact finite-box [ε, R] × [0, Z] FTC poloidal circulation balance
    intro ε R Z ν ω_1 ω_1r ω_r ω_rr ω_z ω_zz Γ Γ_z hε hεR hZ hrad hcont_rad hax hcont_ax
    have hrad_eq : ∀ z ∈ Set.uIcc (0 : ℝ) Z,
        ν * (∫ r in ε..R, (ω_rr r z + ω_r r z / r - r * ω_1 r z / r ^ 2)) =
          ν * ((2 * ω_1 R z + R * ω_1r R z) - (2 * ω_1 ε z + ε * ω_1r ε z)) := by
      intro z hz
      rw [Set.uIcc_of_le hZ] at hz
      congr 1
      have hF : ∀ r ∈ Set.uIcc ε R,
          HasDerivAt (fun s => (s * ω_1 s z + s * ω_r s z) / s)
            (ω_rr r z + ω_r r z / r - r * ω_1 r z / r ^ 2) r := by
        intro r hr
        rw [Set.uIcc_of_le hεR] at hr
        have hrpos : 0 < r := lt_of_lt_of_le hε hr.1
        have hrne : r ≠ 0 := ne_of_gt hrpos
        obtain ⟨hd1, _, hd2⟩ := hrad z hz r (by rwa [Set.uIcc_of_le hεR])
        have hnum := hd1.add ((hasDerivAt_id' r).mul hd2)
        refine (hnum.fun_div (hasDerivAt_id' r) hrne).congr_deriv ?_
        simp only [Pi.add_apply, Pi.mul_apply]
        field_simp [hrne]; ring
      rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hF
        ((hcont_rad z hz).intervalIntegrable_of_Icc hεR)]
      have hεne : ε ≠ 0 := ne_of_gt hε
      have hRne : R ≠ 0 := ne_of_gt (lt_of_lt_of_le hε hεR)
      have hR_r := (hrad z hz R (Set.right_mem_uIcc)).2.1
      have hε_r := (hrad z hz ε (Set.left_mem_uIcc)).2.1
      rw [hR_r, hε_r]
      field_simp [hεne, hRne]; ring
    have hax_eq1 : ∀ r ∈ Set.uIcc ε R,
        ν * (∫ z in (0 : ℝ)..Z, ω_zz r z) = ν * (ω_z r Z - ω_z r 0) := by
      intro r hr
      rw [Set.uIcc_of_le hεR] at hr
      congr 1
      exact intervalIntegral.integral_eq_sub_of_hasDerivAt
        (fun z hz => (hax r hr z hz).1) ((hcont_ax r hr).1.intervalIntegrable_of_Icc hZ)
    have hax_eq2 : ∀ r ∈ Set.uIcc ε R,
        (∫ z in (0 : ℝ)..Z, 2 * Γ r z * Γ_z r z / r ^ 3) = (Γ r Z ^ 2 - Γ r 0 ^ 2) / r ^ 3 := by
      intro r hr
      rw [Set.uIcc_of_le hεR] at hr
      have hF : ∀ z ∈ Set.uIcc (0 : ℝ) Z,
          HasDerivAt (fun s => Γ r s ^ 2 / r ^ 3) (2 * Γ r z * Γ_z r z / r ^ 3) z := by
        intro z hz
        refine (((hax r hr z hz).2.pow 2).div_const (r ^ 3)).congr_deriv ?_; ring
      rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hF
        ((hcont_ax r hr).2.intervalIntegrable_of_Icc hZ)]
      ring
    rw [intervalIntegral.integral_congr hrad_eq,
      intervalIntegral.integral_congr hax_eq1,
      intervalIntegral.integral_congr hax_eq2]
  · -- Part (b1): Odd-in-z swirl cancellation
    intro ε R Z Γ hodd
    have h0 : ∀ r, Γ r 0 = 0 := by
      intro r
      have h := hodd r 0
      rw [neg_zero] at h
      linarith only [h]
    refine ⟨h0, ?_⟩
    intro htop hεR
    have hrew : Set.EqOn (fun r => (Γ r Z ^ 2 - Γ r 0 ^ 2) / r ^ 3) (fun _ => 0) (Set.uIcc ε R) := by
      intro r hr
      dsimp only
      rw [Set.uIcc_of_le hεR] at hr
      rw [htop r hr, h0 r]; simp
    rw [intervalIntegral.integral_congr hrew, intervalIntegral.integral_zero]
  · -- Part (b2a): Inner-to-outer multipole decay bounds (ρ ≤ R/2)
    intro R R_src ρ s θ δ_r δ_z Γ₀ ν hR hRs hρ hρ_half hs hδr hδz hν
    dsimp only
    set D2 : ℝ := R ^ 2 + ρ ^ 2 - 2 * R * ρ * Real.cos θ + s ^ 2
    have hD2_lb : (R / 2) ^ 2 ≤ D2 := by
      have hd := hdist R ρ s θ (le_of_lt hR) (le_of_lt hρ)
      nlinarith [hd, hρ_half, sq_nonneg s]
    have hD2_pos : 0 < D2 := lt_of_lt_of_le (by positivity) hD2_lb
    have hD2_52 : (R / 2) ^ 5 ≤ D2 ^ (5 / 2 : ℝ) := by
      have h := Real.rpow_le_rpow (by positivity) hD2_lb (by norm_num : (0 : ℝ) ≤ 5 / 2)
      have hl : ((R / 2) ^ 2) ^ (5 / 2 : ℝ) = (R / 2) ^ 5 := by
        rw [rpow_five_halves_eq (by positivity), Real.sqrt_sq (by positivity)]; ring
      rwa [hl] at h
    have hD2_32 : (R / 2) ^ 3 ≤ D2 ^ (3 / 2 : ℝ) := by
      have h := Real.rpow_le_rpow (by positivity) hD2_lb (by norm_num : (0 : ℝ) ≤ 3 / 2)
      have hl : ((R / 2) ^ 2) ^ (3 / 2 : ℝ) = (R / 2) ^ 3 := by
        rw [rpow_three_halves_eq (by positivity), Real.sqrt_sq (by positivity)]; ring
      rwa [hl] at h
    have hsin2 : Real.sin θ ^ 2 ≤ 1 := by
      nlinarith [Real.sin_sq_add_cos_sq θ, sq_nonneg (Real.cos θ)]
    have hKpois_ub : 3 * R ^ 2 * s * ρ ^ 3 * Real.sin θ ^ 2 / D2 ^ (5 / 2 : ℝ) ≤
        96 * s * ρ ^ 3 / R ^ 3 := by
      have hnum : 3 * R ^ 2 * s * ρ ^ 3 * Real.sin θ ^ 2 ≤ 3 * R ^ 2 * s * ρ ^ 3 := by
        have : 0 ≤ 3 * R ^ 2 * s * ρ ^ 3 := by positivity
        nlinarith [hsin2, this]
      have hdiv := div_le_div₀ (by positivity) hnum (by positivity) hD2_52
      have hrew : 3 * R ^ 2 * s * ρ ^ 3 / (R / 2) ^ 5 = 96 * s * ρ ^ 3 / R ^ 3 := by
        field_simp [ne_of_gt hR]; ring
      rwa [hrew] at hdiv
    have hKbih_ub : |R ^ 2 * (2 * s ^ 2 - (R ^ 2 + ρ ^ 2 - 2 * R * ρ * Real.cos θ)) /
        (D2 ^ (5 / 2 : ℝ) * ρ)| ≤ 16 / (R * ρ) := by
      set r_th2 : ℝ := R ^ 2 + ρ ^ 2 - 2 * R * ρ * Real.cos θ
      have hrth_nn : 0 ≤ r_th2 := by
        have h := hdist R ρ 0 θ (le_of_lt hR) (le_of_lt hρ)
        simp only [ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, add_zero] at h
        exact le_trans (sq_nonneg _) h
      have habs_num : |2 * s ^ 2 - r_th2| ≤ 2 * D2 := by
        rw [abs_le]; constructor <;> nlinarith [hrth_nn, sq_nonneg s, show D2 = r_th2 + s ^ 2 from rfl]
      rw [abs_div, abs_mul, abs_of_pos (sq_pos_of_pos hR),
        abs_of_pos (mul_pos (Real.rpow_pos_of_pos hD2_pos _) hρ)]
      have hstep1 : R ^ 2 * |2 * s ^ 2 - r_th2| / (D2 ^ (5 / 2 : ℝ) * ρ) ≤
          2 * R ^ 2 / (D2 ^ (3 / 2 : ℝ) * ρ) := by
        have hD52_eq : D2 ^ (5 / 2 : ℝ) = D2 * D2 ^ (3 / 2 : ℝ) := by
          rw [rpow_five_halves_eq (le_of_lt hD2_pos), rpow_three_halves_eq (le_of_lt hD2_pos)]; ring
        rw [hD52_eq]
        have hnum := mul_le_mul_of_nonneg_left habs_num (sq_nonneg R)
        have hdiv := div_le_div_of_nonneg_right hnum
          (le_of_lt (mul_pos (mul_pos hD2_pos (Real.rpow_pos_of_pos hD2_pos (3 / 2 : ℝ))) hρ))
        have hcancel : R ^ 2 * (2 * D2) / (D2 * D2 ^ (3 / 2 : ℝ) * ρ) =
            2 * R ^ 2 / (D2 ^ (3 / 2 : ℝ) * ρ) := by
          field_simp [ne_of_gt hD2_pos, ne_of_gt (Real.rpow_pos_of_pos hD2_pos (3 / 2 : ℝ)), ne_of_gt hρ]
        linarith only [hdiv, hcancel]
      have hstep2 : 2 * R ^ 2 / (D2 ^ (3 / 2 : ℝ) * ρ) ≤ 16 / (R * ρ) := by
        have hdiv := div_le_div_of_nonneg_left (by positivity : 0 ≤ 2 * R ^ 2) (by positivity)
          (mul_le_mul_of_nonneg_right hD2_32 (le_of_lt hρ))
        have hrew : 2 * R ^ 2 / ((R / 2) ^ 3 * ρ) = 16 / (R * ρ) := by
          field_simp [ne_of_gt hR, ne_of_gt hρ]; ring
        rwa [hrew] at hdiv
      exact le_trans hstep1 hstep2
    refine ⟨?_, ?_, ?_⟩
    · -- Poisson isotropic (k = 3)
      intro hρs hsRs hδrs hδzs
      have hmin_le : min δ_r δ_z ≤ R_src := le_trans (min_le_left _ _) hδrs
      have hmin2 : (min δ_r δ_z) ^ 2 ≤ R_src ^ 2 :=
        pow_le_pow_left₀ (le_min (le_of_lt hδr) (le_of_lt hδz)) hmin_le 2
      have hω1_le : (min δ_r δ_z) ^ 2 / ν * (Γ₀ ^ 2 / (R_src ^ 4 * δ_z)) * (δ_r * δ_z) ≤
          (Γ₀ ^ 2 / ν) / R_src := by
        have hsimp : (min δ_r δ_z) ^ 2 / ν * (Γ₀ ^ 2 / (R_src ^ 4 * δ_z)) * (δ_r * δ_z) =
            (Γ₀ ^ 2 / ν) * ((min δ_r δ_z) ^ 2 * δ_r / R_src ^ 4) := by
          field_simp [ne_of_gt hν, ne_of_gt hRs, ne_of_gt hδz]
        rw [hsimp]
        have hfrac : (min δ_r δ_z) ^ 2 * δ_r / R_src ^ 4 ≤ 1 / R_src := by
          rw [div_le_div_iff₀ (by positivity) hRs]
          have h1 : (min δ_r δ_z) ^ 2 * δ_r ≤ R_src ^ 2 * R_src :=
            mul_le_mul hmin2 hδrs (le_of_lt hδr) (by positivity)
          nlinarith [h1, hRs]
        have hmul := mul_le_mul_of_nonneg_left hfrac (by positivity : 0 ≤ Γ₀ ^ 2 / ν)
        have hrew : Γ₀ ^ 2 / ν * (1 / R_src) = Γ₀ ^ 2 / ν / R_src := by ring
        linarith only [hmul, hrew]
      have hK_le : 3 * R ^ 2 * s * ρ ^ 3 * Real.sin θ ^ 2 / D2 ^ (5 / 2 : ℝ) ≤
          96 * R_src ^ 4 / R ^ 3 := by
        have hρ3 : ρ ^ 3 ≤ R_src ^ 3 := pow_le_pow_left₀ (le_of_lt hρ) hρs 3
        have hprod : s * ρ ^ 3 ≤ R_src ^ 4 := by
          have := mul_le_mul hsRs hρ3 (by positivity) (le_of_lt hRs)
          linarith only [this, show R_src * R_src ^ 3 = R_src ^ 4 by ring]
        exact le_trans hKpois_ub
          (div_le_div_of_nonneg_right (by linarith only [hprod]) (by positivity))
      have hmul := mul_le_mul hK_le hω1_le (by positivity) (by positivity)
      have hrew1 : 3 * R ^ 2 * s * ρ ^ 3 * Real.sin θ ^ 2 / D2 ^ (5 / 2 : ℝ) *
            ((min δ_r δ_z) ^ 2 / ν * (Γ₀ ^ 2 / (R_src ^ 4 * δ_z))) * (δ_r * δ_z) =
          (3 * R ^ 2 * s * ρ ^ 3 * Real.sin θ ^ 2 / D2 ^ (5 / 2 : ℝ)) *
            ((min δ_r δ_z) ^ 2 / ν * (Γ₀ ^ 2 / (R_src ^ 4 * δ_z)) * (δ_r * δ_z)) := by ring
      have hrew2 : 96 * R_src ^ 4 / R ^ 3 * (Γ₀ ^ 2 / ν / R_src) =
          96 * (Γ₀ ^ 2 / ν) * (R_src / R) ^ 3 := by
        field_simp [ne_of_gt hR, ne_of_gt hRs, ne_of_gt hν]
      linarith only [hmul, hrew1, hrew2]
    · -- Poisson tall (k = 2)
      intro hρs hsR hδrs hδrz
      have hmin_eq : min δ_r δ_z = δ_r := min_eq_left hδrz
      have hω1_le : (min δ_r δ_z) ^ 2 / ν * (Γ₀ ^ 2 / (R_src ^ 4 * δ_z)) * (δ_r * δ_z) ≤
          (Γ₀ ^ 2 / ν) / R_src := by
        rw [hmin_eq]
        have hsimp : δ_r ^ 2 / ν * (Γ₀ ^ 2 / (R_src ^ 4 * δ_z)) * (δ_r * δ_z) =
            (Γ₀ ^ 2 / ν) * (δ_r ^ 3 / R_src ^ 4) := by
          field_simp [ne_of_gt hν, ne_of_gt hRs, ne_of_gt hδz]
        rw [hsimp]
        have hδr3 : δ_r ^ 3 ≤ R_src ^ 3 := pow_le_pow_left₀ (le_of_lt hδr) hδrs 3
        have hfrac : δ_r ^ 3 / R_src ^ 4 ≤ 1 / R_src := by
          rw [div_le_div_iff₀ (by positivity) hRs]; nlinarith [hδr3, hRs]
        have hmul := mul_le_mul_of_nonneg_left hfrac (by positivity : 0 ≤ Γ₀ ^ 2 / ν)
        have hrew : Γ₀ ^ 2 / ν * (1 / R_src) = Γ₀ ^ 2 / ν / R_src := by ring
        linarith only [hmul, hrew]
      have hK_le : 3 * R ^ 2 * s * ρ ^ 3 * Real.sin θ ^ 2 / D2 ^ (5 / 2 : ℝ) ≤
          96 * R_src ^ 3 / R ^ 2 := by
        have hρ3 : ρ ^ 3 ≤ R_src ^ 3 := pow_le_pow_left₀ (le_of_lt hρ) hρs 3
        have hprod : s * ρ ^ 3 ≤ R * R_src ^ 3 :=
          mul_le_mul hsR hρ3 (by positivity) (le_of_lt hR)
        have hnum : 96 * s * ρ ^ 3 ≤ 96 * (R * R_src ^ 3) := by linarith only [hprod]
        have h1 := le_trans hKpois_ub (div_le_div_of_nonneg_right hnum (by positivity))
        have hrew : 96 * (R * R_src ^ 3) / R ^ 3 = 96 * R_src ^ 3 / R ^ 2 := by
          field_simp [ne_of_gt hR]
        rwa [hrew] at h1
      have hmul := mul_le_mul hK_le hω1_le (by positivity) (by positivity)
      have hrew1 : 3 * R ^ 2 * s * ρ ^ 3 * Real.sin θ ^ 2 / D2 ^ (5 / 2 : ℝ) *
            ((min δ_r δ_z) ^ 2 / ν * (Γ₀ ^ 2 / (R_src ^ 4 * δ_z))) * (δ_r * δ_z) =
          (3 * R ^ 2 * s * ρ ^ 3 * Real.sin θ ^ 2 / D2 ^ (5 / 2 : ℝ)) *
            ((min δ_r δ_z) ^ 2 / ν * (Γ₀ ^ 2 / (R_src ^ 4 * δ_z)) * (δ_r * δ_z)) := by ring
      have hrew2 : 96 * R_src ^ 3 / R ^ 2 * (Γ₀ ^ 2 / ν / R_src) =
          96 * (Γ₀ ^ 2 / ν) * (R_src / R) ^ 2 := by
        field_simp [ne_of_gt hR, ne_of_gt hRs, ne_of_gt hν]
      linarith only [hmul, hrew1, hrew2]
    · -- Biharmonic isotropic (k = 1)
      intro hρlb hδrs hδzs
      have hvol : δ_r * δ_z ≤ R_src ^ 2 := by
        have := mul_le_mul hδrs hδzs (le_of_lt hδz) (le_of_lt hRs); linarith only [this, sq R_src]
      have hmul := mul_le_mul hKbih_ub hvol (by positivity) (by positivity)
      have hstep : 16 / (R * ρ) * R_src ^ 2 ≤ 32 * (R_src / R) := by
        have h1 : 16 / (R * ρ) ≤ 16 / (R * (R_src / 2)) :=
          div_le_div_of_nonneg_left (by norm_num) (by positivity)
            (mul_le_mul_of_nonneg_left hρlb (le_of_lt hR))
        have h2 := mul_le_mul_of_nonneg_right h1 (sq_nonneg R_src)
        have hrew : 16 / (R * (R_src / 2)) * R_src ^ 2 = 32 * (R_src / R) := by
          field_simp [ne_of_gt hR, ne_of_gt hRs]; ring
        linarith only [h2, hrew]
      exact le_trans hmul hstep
  · -- Part (b2b): Outer-to-inner multipole decay bounds (ρ ≥ 2 R)
    exact multipole_outer_to_inner

-- ============================================================================
-- Section 6: Theorem 74 — Burgers-Wall Anomalous Self-Bleed & Arrest Peclet Criterion
-- ============================================================================

/-- **Theorem 74 (1D Burgers-Wall Anomalous Self-Bleed, 5D Axis-Pull Arrest Criterion,
and Stage I/II Coupled Hollow-Ring Fixed Point & Turnover Self-Similarity Dichotomy):**
1. **Exact `HasDerivAt`-verified 1D Burgers-wall Gaussian PDE & `ν`-independent bleed equilibrium:**
   - Any positive `C¹` pair `(v(t), A(t))` solving `v̇ + 2 γ_r v = 2 ν` and `Ȧ / A = -ν / v`
     makes `f(x, t) = A(t) exp(-x² / (2 v(t)))` solve `∂_t f - γ_r x ∂_x f = ν ∂_{xx} f` identically.
   - Closed-form solution `v(t) = ν/γ_r + (σ₀² - ν/γ_r) exp(-2 γ_r t)`,
     `A(t) = A₀ (σ₀ / √v(t)) exp(-γ_r t)` satisfies both ODEs for all `t ≥ 0`, converges to
     `σ_eq² = ν / γ_r`, and achieves the strictly `ν`-independent equilibrium bleed rate `-γ_r`.
2. **Exact 5D axis-pull identity at `u_{1,max}` & universal arrest Péclet criterion (`HasDerivAt`):**
   - For `Γ(r) = r² u₁(r)` (`r > 0`), `Γ'' - Γ'/r = r² (u₁'' + (3/r) u₁')`, reducing at a radial
     crest `u₁'(r_*) = 0` to `r_*² u₁''`.
   - Under pure 5D radial diffusion `∂_t u₁ = ν (u₁'' + (3/r) u₁')` at a symmetric crest
     (`u₁' = 0`, `u₁'' < 0`, `u₁''' = 0`), the crest drifts inward at `ṙ_* = -3ν / r_*`, adding
     the exact `-6ν / r_*²` geometric axis-pull bleed term to `Γ̇_core / Γ_core = -6ν/r_*² + ν u₁''/u₁`.
   - Exact arrest equivalence: for `Γ_core = r_{u₁}² u_{1,max}` with `Γ̇_core / Γ_core = β ṙ_{u₁}/r_{u₁}`
     and `u̇_{1,max}/u_{1,max} = 2(-u_r)/r_{u₁} - ν(κ̃_r/δ_r² + κ̃_z/δ_z²)`,
     `u̇_{1,max} = 0 ↔ β = 2 ↔ Pe_{r,core} = ½ [κ̃_r (r_{u₁}/δ_r)² + κ̃_z (r_{u₁}/δ_z)²]`.
3. **Stage I/II anomalous bleed fixed point `β_* = 2(c_γ - 1)` & turnover self-similarity dichotomy:**
   - For `c_γ > 1` (`β_* = 2(c_γ - 1) > 0`), the autonomous product variable `w = Pe · y` satisfies
     `dw/dℓ = 1 - β_* w` with exact closed-form exponential attraction `w(ℓ) → 1 / β_*`;
   - The unique Stage II fixed point `(y_*, β_*) = ((β_* Pe_R)⁻¹, 2(c_γ - 1))` solves
     `dy/dℓ + 2(c_γ - 1) y = 2 / Pe` and `d(ln Γ_c)/dℓ = -1 / (Pe · y) = -β_*`;
   - Algebraic turnover exponents `p_r = 2 / β_* = 1 / (c_γ - 1)` and `p_{u₁} = 2 p_r - 1`,
     super-self-similar bleed onset `R_BL / √(ν τ_BL) = √c_u Re_Γ^(1/2) → +∞` as `ν → 0⁺`, and
     strictly `ν`-independent parabolically self-similar local turnover
     `r_turn / √(ν τ_loc) = √(c_u / ν_eff,t) = O(1)`. -/
theorem burgers_wall_anomalous_self_bleed_and_universal_arrest_peclet :
    -- Part (a1): General ODE-to-PDE reduction for 1D Burgers-wall Gaussian
    (∀ (γ_r ν x t v' A' : ℝ) (v A : ℝ → ℝ),
      0 < v t → 0 < A t →
      HasDerivAt v v' t → HasDerivAt A A' t →
      v' + 2 * γ_r * v t = 2 * ν →
      A' / A t = -(ν / v t) →
      let f : ℝ → ℝ → ℝ := fun y s => A s * Real.exp (-(y ^ 2 / (2 * v s)))
      let f_t : ℝ := f x t * (A' / A t + x ^ 2 * v' / (2 * v t ^ 2))
      let f_x : ℝ := -(x / v t) * f x t
      let f_xx : ℝ := (-(1 / v t) + x ^ 2 / v t ^ 2) * f x t
      HasDerivAt (fun s => f x s) f_t t ∧
      HasDerivAt (fun y => f y t) f_x x ∧
      HasDerivAt (fun y => -(y / v t) * f y t) f_xx x ∧
      f_t - γ_r * x * f_x = ν * f_xx) ∧
    -- Part (a2): Closed-form solution, equilibrium convergence & ν-independent bleed rate -γ_r
    (∀ (γ_r ν σ₀ A₀ : ℝ), 0 < γ_r → 0 < ν → 0 < σ₀ → 0 < A₀ →
      (∀ t : ℝ, 0 ≤ t →
        0 < burgersWallVar γ_r ν σ₀ t ∧
        0 < burgersWallAmp γ_r ν σ₀ A₀ t ∧
        HasDerivAt (burgersWallVar γ_r ν σ₀)
          (2 * ν - 2 * γ_r * burgersWallVar γ_r ν σ₀ t) t ∧
        HasDerivAt (burgersWallAmp γ_r ν σ₀ A₀)
          (-(ν / burgersWallVar γ_r ν σ₀ t) * burgersWallAmp γ_r ν σ₀ A₀ t) t ∧
        (∀ x : ℝ,
          let f := burgersWallGaussian γ_r ν σ₀ A₀ x t
          let v := burgersWallVar γ_r ν σ₀ t
          let v' := 2 * ν - 2 * γ_r * v
          let f_t := f * (-(ν / v) + x ^ 2 * v' / (2 * v ^ 2))
          let f_x := -(x / v) * f
          let f_xx := (-(1 / v) + x ^ 2 / v ^ 2) * f
          HasDerivAt (fun s => burgersWallGaussian γ_r ν σ₀ A₀ x s) f_t t ∧
          HasDerivAt (fun y => burgersWallGaussian γ_r ν σ₀ A₀ y t) f_x x ∧
          HasDerivAt (fun y => -(y / v) * burgersWallGaussian γ_r ν σ₀ A₀ y t) f_xx x ∧
          f_t - γ_r * x * f_x = ν * f_xx)) ∧
      Tendsto (burgersWallVar γ_r ν σ₀) atTop (nhds (ν / γ_r)) ∧
      Tendsto (fun t => -(ν / burgersWallVar γ_r ν σ₀ t)) atTop (nhds (-γ_r)) ∧
      (σ₀ ^ 2 = ν / γ_r → ∀ t : ℝ,
        burgersWallVar γ_r ν σ₀ t = ν / γ_r ∧ -(ν / burgersWallVar γ_r ν σ₀ t) = -γ_r)) ∧
    -- Part (b1): Exact 5D operator conversion & axis-pull crest bleed
    (∀ (u₁ u₁_r : ℝ → ℝ) (r u₁' u₁'' : ℝ), 0 < r →
      HasDerivAt u₁ u₁' r → u₁_r r = u₁' → HasDerivAt u₁_r u₁'' r →
      let Γ : ℝ → ℝ := fun s => s ^ 2 * u₁ s
      let Γ_r : ℝ → ℝ := fun s => 2 * s * u₁ s + s ^ 2 * u₁_r s
      let Γ'' : ℝ := 2 * u₁ r + 4 * r * u₁' + r ^ 2 * u₁''
      HasDerivAt Γ (Γ_r r) r ∧
      HasDerivAt Γ_r Γ'' r ∧
      Γ'' - Γ_r r / r = r ^ 2 * (u₁'' + (3 / r) * u₁') ∧
      (u₁' = 0 → Γ'' - Γ_r r / r = r ^ 2 * u₁'')) ∧
    (∀ (r_star u1_max : ℝ → ℝ) (t r_dot u1_rr u1_rt ν : ℝ),
      0 < r_star t → 0 < u1_max t → u1_rr < 0 →
      HasDerivAt r_star r_dot t → HasDerivAt u1_max (ν * u1_rr) t →
      u1_rt = ν * ((3 / r_star t) * u1_rr) →
      u1_rr * r_dot + u1_rt = 0 →
      r_dot = -(3 * ν / r_star t) ∧
      HasDerivAt (fun s => r_star s ^ 2 * u1_max s)
        (2 * r_star t * r_dot * u1_max t + r_star t ^ 2 * (ν * u1_rr)) t ∧
      (2 * r_star t * r_dot * u1_max t + r_star t ^ 2 * (ν * u1_rr)) /
          (r_star t ^ 2 * u1_max t) =
        -(6 * ν / r_star t ^ 2) + ν * u1_rr / u1_max t) ∧
    -- Part (b2): Universal arrest equivalence u̇_{1,max} = 0 ↔ β = 2 ↔ Pe_{r,core} = ½[...]
    (∀ (r_u1 u1_max r_dot u1_dot u_r ν δ_r δ_z κ_r κ_z β : ℝ),
      0 < r_u1 → 0 < u1_max → r_dot ≠ 0 → 0 < ν → 0 < δ_r → 0 < δ_z →
      (2 * r_u1 * r_dot * u1_max + r_u1 ^ 2 * u1_dot) / (r_u1 ^ 2 * u1_max) = β * (r_dot / r_u1) →
      u1_dot / u1_max = 2 * (-u_r) / r_u1 - ν * (κ_r / δ_r ^ 2 + κ_z / δ_z ^ 2) →
      let Pe_core : ℝ := r_u1 * (-u_r) / ν
      (u1_dot = 0 ↔ β = 2) ∧
      (u1_dot = 0 ↔ Pe_core = (1 / 2 : ℝ) * (κ_r * (r_u1 / δ_r) ^ 2 + κ_z * (r_u1 / δ_z) ^ 2))) ∧
    -- Part (c): Stage I/II coupled ODE fixed point β_* = 2(c_γ - 1) & turnover self-similarity dichotomy
    (∀ (c_γ : ℝ), 1 < c_γ →
      let β_star : ℝ := 2 * (c_γ - 1)
      0 < β_star ∧
      -- Autonomous ODE dw/dℓ = 1 - β_* w global attraction to 1 / β_*
      (∀ w₀ : ℝ,
        let w : ℝ → ℝ := fun ℓ => 1 / β_star + (w₀ - 1 / β_star) * Real.exp (-(β_star * ℓ))
        (∀ ℓ : ℝ, HasDerivAt w (1 - β_star * w ℓ) ℓ) ∧
        Tendsto w atTop (nhds (1 / β_star))) ∧
      -- Exact Stage II fixed point trajectory & uniqueness
      (∀ (Pe₀ G₁ : ℝ), 0 < Pe₀ → 0 < G₁ →
        let Pe : ℝ → ℝ := fun ℓ => Pe₀ * Real.exp (-(β_star * ℓ))
        let y : ℝ → ℝ := fun ℓ => 1 / (β_star * Pe ℓ)
        ∀ ℓ : ℝ,
          HasDerivAt y (2 / Pe ℓ - 2 * (c_γ - 1) * y ℓ) ℓ ∧
          1 / (Pe ℓ * y ℓ) = β_star ∧
          HasDerivAt (fun s => Real.log (G₁ * Real.exp (-(β_star * s)))) (-(1 / (Pe ℓ * y ℓ))) ℓ) ∧
      (∀ (Pe_R y β : ℝ), 0 < Pe_R → 0 < y →
        β * y + 2 * (c_γ - 1) * y = 2 / Pe_R →
        β = 1 / (Pe_R * y) →
        β = β_star ∧ y = (β_star * Pe_R)⁻¹) ∧
      -- Algebraic turnover exponents & super-self-similar onset vs self-similar turnover dichotomy
      (let p_r : ℝ := 2 / β_star
       let p_u1 : ℝ := 2 * p_r - 1
       p_r = 1 / (c_γ - 1) ∧
       p_u1 = 4 / β_star - 1 ∧
       (∀ (R₀ Γ₀ c_t c_u ν_eff_t : ℝ),
         0 < R₀ → 0 < Γ₀ → 0 < c_t → 0 < c_u → 0 < ν_eff_t →
         (∀ ν : ℝ, 0 < ν →
           let R_BL : ℝ := R₀ * (ν / Γ₀) ^ (1 / β_star)
           let r_turn : ℝ := R_BL * (c_t * (ν / Γ₀)) ^ (1 / β_star)
           let τ_BL : ℝ := R_BL ^ 2 / (c_u * Γ₀)
           let τ_loc : ℝ := r_turn ^ 2 / (c_u * (ν / ν_eff_t))
           r_turn = R₀ * c_t ^ (1 / β_star) * (ν / Γ₀) ^ p_r ∧
           (c_t * ν) / r_turn ^ 2 =
             c_t ^ (1 - 2 / β_star) * R₀ ^ (-(2 : ℝ)) * Γ₀ ^ (2 * p_r) * ν ^ (-p_u1) ∧
           R_BL / Real.sqrt (ν * τ_BL) = Real.sqrt c_u * (Γ₀ / ν) ^ (1 / 2 : ℝ) ∧
           r_turn / Real.sqrt (ν * τ_loc) = Real.sqrt (c_u / ν_eff_t)) ∧
         Tendsto (fun ν : ℝ => Real.sqrt c_u * (Γ₀ / ν) ^ (1 / 2 : ℝ))
           (nhdsWithin 0 (Set.Ioi 0)) atTop))) := by
  -- Reusable Part (a1) proof
  have h_a1 : ∀ (γ_r ν x t v' A' : ℝ) (v A : ℝ → ℝ),
      0 < v t → 0 < A t →
      HasDerivAt v v' t → HasDerivAt A A' t →
      v' + 2 * γ_r * v t = 2 * ν →
      A' / A t = -(ν / v t) →
      let f : ℝ → ℝ → ℝ := fun y s => A s * Real.exp (-(y ^ 2 / (2 * v s)))
      let f_t : ℝ := f x t * (A' / A t + x ^ 2 * v' / (2 * v t ^ 2))
      let f_x : ℝ := -(x / v t) * f x t
      let f_xx : ℝ := (-(1 / v t) + x ^ 2 / v t ^ 2) * f x t
      HasDerivAt (fun s => f x s) f_t t ∧
      HasDerivAt (fun y => f y t) f_x x ∧
      HasDerivAt (fun y => -(y / v t) * f y t) f_xx x ∧
      f_t - γ_r * x * f_x = ν * f_xx := by
    intro γ_r ν x t v' A' v A hv hA hvd hAd hv_ode hA_ode
    dsimp only
    have hvne : v t ≠ 0 := ne_of_gt hv
    have hAne : A t ≠ 0 := ne_of_gt hA
    have hd_t : HasDerivAt (fun s => A s * Real.exp (-(x ^ 2 / (2 * v s))))
        (A t * Real.exp (-(x ^ 2 / (2 * v t))) * (A' / A t + x ^ 2 * v' / (2 * v t ^ 2))) t := by
      have hd_arg : HasDerivAt (fun s => -(x ^ 2 / (2 * v s))) (x ^ 2 * v' / (2 * v t ^ 2)) t := by
        have hd_den := hvd.const_mul 2
        refine (((hasDerivAt_const t (x ^ 2)).fun_div hd_den (by positivity)).neg).congr_deriv ?_
        field_simp [hvne]; ring
      refine (hAd.mul (hasDerivAt_comp_exp' hd_arg)).congr_deriv ?_
      field_simp [hAne, hvne]
    have hd_x : HasDerivAt (fun y => A t * Real.exp (-(y ^ 2 / (2 * v t))))
        (-(x / v t) * (A t * Real.exp (-(x ^ 2 / (2 * v t))))) x := by
      have hd_arg : HasDerivAt (fun y => -(y ^ 2 / (2 * v t))) (-(x / v t)) x := by
        refine ((((hasDerivAt_id' x).pow 2).div_const (2 * v t)).neg).congr_deriv ?_
        field_simp [hvne]; ring
      refine ((hasDerivAt_comp_exp' hd_arg).const_mul (A t)).congr_deriv ?_; ring
    have hd_xx : HasDerivAt (fun y => -(y / v t) * (A t * Real.exp (-(y ^ 2 / (2 * v t)))))
        ((-(1 / v t) + x ^ 2 / v t ^ 2) * (A t * Real.exp (-(x ^ 2 / (2 * v t))))) x := by
      have hd_lin : HasDerivAt (fun y => -(y / v t)) (-(1 / v t)) x := by
        refine (((hasDerivAt_id' x).div_const (v t)).neg).congr_deriv ?_; ring
      refine (hd_lin.mul hd_x).congr_deriv ?_
      field_simp [hvne]
    refine ⟨hd_t, hd_x, hd_xx, ?_⟩
    have hv'_eq : v' = 2 * ν - 2 * γ_r * v t := by linarith only [hv_ode]
    rw [hA_ode, hv'_eq]
    field_simp [hvne]; ring
  refine ⟨h_a1, ?_, ?_, ?_, ?_, ?_⟩
  · -- Part (a2): Closed-form solution, equilibrium limit & ν-independent bleed rate
    intro γ_r ν σ₀ A₀ hγ hν hσ₀ hA₀
    have hγne : γ_r ≠ 0 := ne_of_gt hγ
    have hvar_pos : ∀ t : ℝ, 0 ≤ t → 0 < burgersWallVar γ_r ν σ₀ t := by
      intro t ht
      unfold burgersWallVar
      have he_le1 : Real.exp (-(2 * γ_r * t)) ≤ 1 := Real.exp_le_one_iff.mpr (by nlinarith)
      have he_pos : 0 < Real.exp (-(2 * γ_r * t)) := Real.exp_pos _
      have hconv : ν / γ_r + (σ₀ ^ 2 - ν / γ_r) * Real.exp (-(2 * γ_r * t)) =
          (ν / γ_r) * (1 - Real.exp (-(2 * γ_r * t))) + σ₀ ^ 2 * Real.exp (-(2 * γ_r * t)) := by ring
      rw [hconv]
      have h1 : 0 ≤ (ν / γ_r) * (1 - Real.exp (-(2 * γ_r * t))) :=
        mul_nonneg (by positivity) (by linarith only [he_le1])
      have h2 : 0 < σ₀ ^ 2 * Real.exp (-(2 * γ_r * t)) := by positivity
      linarith only [h1, h2]
    have hvar_deriv : ∀ t : ℝ,
        HasDerivAt (burgersWallVar γ_r ν σ₀)
          (2 * ν - 2 * γ_r * burgersWallVar γ_r ν σ₀ t) t := by
      intro t
      unfold burgersWallVar
      have hd_arg : HasDerivAt (fun s => -(2 * γ_r * s)) (-(2 * γ_r)) t := by
        refine (((hasDerivAt_id' t).const_mul (2 * γ_r)).neg).congr_deriv ?_; ring
      have hd := ((hasDerivAt_comp_exp' hd_arg).const_mul (σ₀ ^ 2 - ν / γ_r)).const_add (ν / γ_r)
      refine hd.congr_deriv ?_
      field_simp [hγne]; ring
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro t ht
      have hv := hvar_pos t ht
      have hA : 0 < burgersWallAmp γ_r ν σ₀ A₀ t := by
        unfold burgersWallAmp; positivity [Real.sqrt_pos.mpr hv, Real.exp_pos (-(γ_r * t))]
      have hvd := hvar_deriv t
      have hAd : HasDerivAt (burgersWallAmp γ_r ν σ₀ A₀)
          (-(ν / burgersWallVar γ_r ν σ₀ t) * burgersWallAmp γ_r ν σ₀ A₀ t) t := by
        unfold burgersWallAmp
        have hd_sq := hasDerivAt_comp_sqrt' hvd hv
        have hd_q : HasDerivAt (fun s => σ₀ / Real.sqrt (burgersWallVar γ_r ν σ₀ s))
            (-(σ₀ * ((2 * ν - 2 * γ_r * burgersWallVar γ_r ν σ₀ t) /
              (2 * Real.sqrt (burgersWallVar γ_r ν σ₀ t))) /
              (Real.sqrt (burgersWallVar γ_r ν σ₀ t)) ^ 2)) t := by
          refine ((hasDerivAt_const t σ₀).fun_div hd_sq
            (ne_of_gt (Real.sqrt_pos.mpr hv))).congr_deriv ?_; ring
        have hd_e : HasDerivAt (fun s => Real.exp (-(γ_r * s)))
            (Real.exp (-(γ_r * t)) * (-γ_r)) t := by
          have harg : HasDerivAt (fun s => -(γ_r * s)) (-γ_r) t := by
            refine (((hasDerivAt_id' t).const_mul γ_r).neg).congr_deriv ?_; ring
          exact hasDerivAt_comp_exp' harg
        refine ((hd_q.const_mul A₀).mul hd_e).congr_deriv ?_
        have hsq : Real.sqrt (burgersWallVar γ_r ν σ₀ t) ^ 2 = burgersWallVar γ_r ν σ₀ t :=
          Real.sq_sqrt (le_of_lt hv)
        have hsqne : Real.sqrt (burgersWallVar γ_r ν σ₀ t) ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hv)
        have hvne : burgersWallVar γ_r ν σ₀ t ≠ 0 := ne_of_gt hv
        rw [hsq]; field_simp [hsqne, hvne]; ring
      refine ⟨hv, hA, hvd, hAd, ?_⟩
      intro x
      have hA_ratio : (-(ν / burgersWallVar γ_r ν σ₀ t) * burgersWallAmp γ_r ν σ₀ A₀ t) /
          burgersWallAmp γ_r ν σ₀ A₀ t = -(ν / burgersWallVar γ_r ν σ₀ t) :=
        mul_div_cancel_right₀ _ (ne_of_gt hA)
      have hres := h_a1 γ_r ν x t (2 * ν - 2 * γ_r * burgersWallVar γ_r ν σ₀ t)
        (-(ν / burgersWallVar γ_r ν σ₀ t) * burgersWallAmp γ_r ν σ₀ A₀ t)
        (burgersWallVar γ_r ν σ₀) (burgersWallAmp γ_r ν σ₀ A₀)
        hv hA hvd hAd (by ring) hA_ratio
      dsimp only at hres ⊢
      rw [hA_ratio] at hres
      exact hres
    · -- Limit of variance → ν / γ_r
      have hexp0 : Tendsto (fun t : ℝ => Real.exp (-(2 * γ_r * t))) atTop (nhds 0) :=
        Real.tendsto_exp_neg_atTop_nhds_zero.comp
          (Filter.Tendsto.const_mul_atTop (by positivity : 0 < 2 * γ_r) tendsto_id)
      have hlim := (tendsto_const_nhds (x := ν / γ_r)).add (hexp0.const_mul (σ₀ ^ 2 - ν / γ_r))
      unfold burgersWallVar
      simpa only [mul_zero, add_zero] using hlim
    · -- Limit of bleed rate → -γ_r
      have hexp0 : Tendsto (fun t : ℝ => Real.exp (-(2 * γ_r * t))) atTop (nhds 0) :=
        Real.tendsto_exp_neg_atTop_nhds_zero.comp
          (Filter.Tendsto.const_mul_atTop (by positivity : 0 < 2 * γ_r) tendsto_id)
      have hvlim : Tendsto (burgersWallVar γ_r ν σ₀) atTop (nhds (ν / γ_r)) := by
        have h := (tendsto_const_nhds (x := ν / γ_r)).add (hexp0.const_mul (σ₀ ^ 2 - ν / γ_r))
        unfold burgersWallVar
        simpa only [mul_zero, add_zero] using h
      have hdiv := ((tendsto_const_nhds (x := ν)).div hvlim (by positivity)).neg
      have hval : -(ν / (ν / γ_r)) = -γ_r := by field_simp [ne_of_gt hν, hγne]
      rwa [hval] at hdiv
    · -- Exact equilibrium σ₀² = ν / γ_r
      intro heq t
      have hv_eq : burgersWallVar γ_r ν σ₀ t = ν / γ_r := by
        unfold burgersWallVar; rw [heq]; ring
      refine ⟨hv_eq, ?_⟩
      rw [hv_eq]; field_simp [ne_of_gt hν, hγne]
  · -- Part (b1a): Exact 5D operator conversion Γ'' - Γ'/r = r² (u₁'' + 3/r u₁')
    intro u₁ u₁_r r u₁' u₁'' hr hu₁ hu₁r_eq hu₁_r
    dsimp only
    have hrne : r ≠ 0 := ne_of_gt hr
    have hd1 : HasDerivAt (fun s => s ^ 2 * u₁ s) (2 * r * u₁ r + r ^ 2 * u₁_r r) r := by
      have hd := ((hasDerivAt_id' r).pow 2).mul hu₁
      refine hd.congr_deriv ?_; simp only [Pi.pow_apply]; rw [hu₁r_eq]; ring
    have hd2 : HasDerivAt (fun s => 2 * s * u₁ s + s ^ 2 * u₁_r s)
        (2 * u₁ r + 4 * r * u₁' + r ^ 2 * u₁'') r := by
      have h1 := ((hasDerivAt_id' r).const_mul 2).mul hu₁
      have h2 := ((hasDerivAt_id' r).pow 2).mul hu₁_r
      refine (h1.add h2).congr_deriv ?_; simp only [Pi.pow_apply]; rw [hu₁r_eq]; ring
    refine ⟨hd1, hd2, ?_, ?_⟩
    · rw [hu₁r_eq]; field_simp [hrne]; ring
    · intro h0; rw [hu₁r_eq, h0]; field_simp [hrne]; ring
  · -- Part (b1b): Exact 5D axis-pull crest drift -3ν/r_* and -6ν/r_*² bleed
    intro r_star u1_max t r_dot u1_rr u1_rt ν hr_pos hu1_pos hu1_rr hdr hdu hrt hcrest
    have hrne : r_star t ≠ 0 := ne_of_gt hr_pos
    have hu1_rr_ne : u1_rr ≠ 0 := ne_of_lt hu1_rr
    have hr_dot_eq : r_dot = -(3 * ν / r_star t) := by
      rw [hrt] at hcrest
      have h1 : u1_rr * (r_dot + 3 * ν / r_star t) = 0 := by
        have : u1_rr * (r_dot + 3 * ν / r_star t) = u1_rr * r_dot + ν * (3 / r_star t * u1_rr) := by ring
        linarith only [this, hcrest]
      rcases mul_eq_zero.mp h1 with h0 | h0
      · exact absurd h0 hu1_rr_ne
      · linarith only [h0]
    have hd_Gc : HasDerivAt (fun s => r_star s ^ 2 * u1_max s)
        (2 * r_star t * r_dot * u1_max t + r_star t ^ 2 * (ν * u1_rr)) t := by
      refine ((hdr.pow 2).mul hdu).congr_deriv ?_; simp only [Pi.pow_apply]; ring
    refine ⟨hr_dot_eq, hd_Gc, ?_⟩
    rw [hr_dot_eq]
    field_simp [hrne, ne_of_gt hu1_pos]; ring
  · -- Part (b2): Universal arrest equivalence u̇_{1,max} = 0 ↔ β = 2 ↔ Pe_{r,core} = ½[...]
    intro r_u1 u1_max r_dot u1_dot u_r ν δ_r δ_z κ_r κ_z β hr hu1 hrdot hν hδr hδz hβ hu1_eq
    dsimp only
    have hrne : r_u1 ≠ 0 := ne_of_gt hr
    have hu1ne : u1_max ≠ 0 := ne_of_gt hu1
    have hνne : ν ≠ 0 := ne_of_gt hν
    have hrel : u1_dot / u1_max = (β - 2) * (r_dot / r_u1) := by
      have hsplit : (2 * r_u1 * r_dot * u1_max + r_u1 ^ 2 * u1_dot) / (r_u1 ^ 2 * u1_max) =
          2 * (r_dot / r_u1) + u1_dot / u1_max := by
        field_simp [hrne, hu1ne]
      linarith only [hβ, hsplit]
    refine ⟨?_, ?_⟩
    · constructor
      · intro h0
        rw [h0, zero_div] at hrel
        have hqne : r_dot / r_u1 ≠ 0 := div_ne_zero hrdot hrne
        rcases mul_eq_zero.mp hrel.symm with hβ2 | hq0
        · linarith only [hβ2]
        · exact absurd hq0 hqne
      · intro hβ2
        rw [hβ2] at hrel
        simp only [sub_self, zero_mul] at hrel
        exact (div_eq_zero_iff.mp hrel).resolve_right hu1ne
    · constructor
      · intro h0
        rw [h0, zero_div] at hu1_eq
        have h1 : 2 * (-u_r) / r_u1 = ν * (κ_r / δ_r ^ 2 + κ_z / δ_z ^ 2) := by linarith only [hu1_eq]
        field_simp [hνne, ne_of_gt hδr, ne_of_gt hδz]
        field_simp [hrne, ne_of_gt hδr, ne_of_gt hδz] at h1
        nlinarith [h1]
      · intro hPe
        have h1 : 2 * (-u_r) / r_u1 - ν * (κ_r / δ_r ^ 2 + κ_z / δ_z ^ 2) = 0 := by
          field_simp [hνne, ne_of_gt hδr, ne_of_gt hδz] at hPe
          field_simp [hrne, ne_of_gt hδr, ne_of_gt hδz]
          nlinarith [hPe]
        rw [h1] at hu1_eq
        exact (div_eq_zero_iff.mp hu1_eq).resolve_right hu1ne
  · -- Part (c): Stage I/II coupled ODE fixed point β_* = 2(c_γ - 1) & self-similarity dichotomy
    intro c_γ hcγ
    dsimp only
    set β_star : ℝ := 2 * (c_γ - 1)
    have hβpos : 0 < β_star := by unfold β_star; linarith only [hcγ]
    have hβne : β_star ≠ 0 := ne_of_gt hβpos
    refine ⟨hβpos, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · -- Autonomous ODE dw/dℓ = 1 - β_* w
      intro w₀
      refine ⟨?_, ?_⟩
      · intro ℓ
        have hd_arg : HasDerivAt (fun s => -(β_star * s)) (-β_star) ℓ := by
          refine (((hasDerivAt_id' ℓ).const_mul β_star).neg).congr_deriv ?_; ring
        have hd := ((hasDerivAt_comp_exp' hd_arg).const_mul (w₀ - 1 / β_star)).const_add (1 / β_star)
        refine hd.congr_deriv ?_; field_simp [hβne]; ring
      · have hexp0 : Tendsto (fun ℓ : ℝ => Real.exp (-(β_star * ℓ))) atTop (nhds 0) :=
          Real.tendsto_exp_neg_atTop_nhds_zero.comp
            (Filter.Tendsto.const_mul_atTop hβpos tendsto_id)
        have h := (tendsto_const_nhds (x := 1 / β_star)).add (hexp0.const_mul (w₀ - 1 / β_star))
        simpa only [mul_zero, add_zero] using h
    · -- Exact Stage II fixed point trajectory
      intro Pe₀ G₁ hPe₀ hG₁ ℓ
      have hPe_pos : 0 < Pe₀ * Real.exp (-(β_star * ℓ)) := mul_pos hPe₀ (Real.exp_pos _)
      have hPe_ne : Pe₀ * Real.exp (-(β_star * ℓ)) ≠ 0 := ne_of_gt hPe_pos
      have hd_y : HasDerivAt (fun s => 1 / (β_star * (Pe₀ * Real.exp (-(β_star * s)))))
          (2 / (Pe₀ * Real.exp (-(β_star * ℓ))) -
            2 * (c_γ - 1) * (1 / (β_star * (Pe₀ * Real.exp (-(β_star * ℓ)))))) ℓ := by
        have hd_arg : HasDerivAt (fun s => -(β_star * s)) (-β_star) ℓ := by
          refine (((hasDerivAt_id' ℓ).const_mul β_star).neg).congr_deriv ?_; ring
        have hd_den := ((hasDerivAt_comp_exp' hd_arg).const_mul Pe₀).const_mul β_star
        refine ((hasDerivAt_const ℓ (1 : ℝ)).fun_div hd_den (mul_ne_zero hβne hPe_ne)).congr_deriv ?_
        have hβdef : 2 * (c_γ - 1) = β_star := rfl
        rw [hβdef]; field_simp [hβne, hPe_ne]; ring
      have hprod : 1 / (Pe₀ * Real.exp (-(β_star * ℓ)) *
          (1 / (β_star * (Pe₀ * Real.exp (-(β_star * ℓ)))))) = β_star := by
        field_simp [hβne, hPe_ne]
      have hd_log : HasDerivAt (fun s => Real.log (G₁ * Real.exp (-(β_star * s))))
          (-(1 / (Pe₀ * Real.exp (-(β_star * ℓ)) *
            (1 / (β_star * (Pe₀ * Real.exp (-(β_star * ℓ)))))))) ℓ := by
        have hd_arg : HasDerivAt (fun s => -(β_star * s)) (-β_star) ℓ := by
          refine (((hasDerivAt_id' ℓ).const_mul β_star).neg).congr_deriv ?_; ring
        have hd_in := (hasDerivAt_comp_exp' hd_arg).const_mul G₁
        refine (hasDerivAt_comp_log' hd_in (mul_pos hG₁ (Real.exp_pos _))).congr_deriv ?_
        rw [hprod]; field_simp [ne_of_gt hG₁, ne_of_gt (Real.exp_pos (-(β_star * ℓ)))]
      exact ⟨hd_y, hprod, hd_log⟩
    · -- Uniqueness of Stage II fixed point
      intro Pe_R y β hPeR hy hode hβ_eq
      have hβy : β * y = 1 / Pe_R := by
        rw [hβ_eq]; field_simp [ne_of_gt hPeR, ne_of_gt hy]
      have h2 : β_star * y = 1 / Pe_R := by
        rw [show (2 : ℝ) / Pe_R = 1 / Pe_R + 1 / Pe_R by ring, ← hβy] at hode
        linarith only [hode, hβy]
      have hy_eq : y = (β_star * Pe_R)⁻¹ := by
        field_simp [hβne, ne_of_gt hPeR] at h2 ⊢; linarith only [h2]
      have hβ_val : β = β_star := by
        rw [hβ_eq, hy_eq]; field_simp [hβne, ne_of_gt hPeR]
      exact ⟨hβ_val, hy_eq⟩
    · -- p_r = 1 / (c_γ - 1)
      unfold β_star; field_simp [show c_γ - 1 ≠ 0 by linarith only [hcγ]]
    · -- p_u1 = 4 / β_* - 1
      ring
    · -- Algebraic turnover scaling & super-self-similar onset vs self-similar turnover dichotomy
      intro R₀ Γ₀ c_t c_u ν_eff_t hR₀ hΓ₀ hct hcu hneff
      refine ⟨?_, ?_⟩
      · intro ν hν
        have hratio_pos : 0 < ν / Γ₀ := div_pos hν hΓ₀
        have hRBL_pos : 0 < R₀ * (ν / Γ₀) ^ (1 / β_star) :=
          mul_pos hR₀ (Real.rpow_pos_of_pos hratio_pos _)
        have hrt_pos : 0 < R₀ * (ν / Γ₀) ^ (1 / β_star) * (c_t * (ν / Γ₀)) ^ (1 / β_star) :=
          mul_pos hRBL_pos (Real.rpow_pos_of_pos (mul_pos hct hratio_pos) _)
        have hrt_eq : R₀ * (ν / Γ₀) ^ (1 / β_star) * (c_t * (ν / Γ₀)) ^ (1 / β_star) =
            R₀ * c_t ^ (1 / β_star) * (ν / Γ₀) ^ (2 / β_star) := by
          rw [Real.mul_rpow (le_of_lt hct) (le_of_lt hratio_pos)]
          have hadd : (ν / Γ₀) ^ (1 / β_star) * (ν / Γ₀) ^ (1 / β_star) =
              (ν / Γ₀) ^ (2 / β_star) := by
            rw [← Real.rpow_add hratio_pos]; congr 1; ring
          calc R₀ * (ν / Γ₀) ^ (1 / β_star) * (c_t ^ (1 / β_star) * (ν / Γ₀) ^ (1 / β_star))
              = R₀ * c_t ^ (1 / β_star) * ((ν / Γ₀) ^ (1 / β_star) * (ν / Γ₀) ^ (1 / β_star)) := by ring
            _ = R₀ * c_t ^ (1 / β_star) * (ν / Γ₀) ^ (2 / β_star) := by rw [hadd]
        have hu1_eq : c_t * ν / (R₀ * (ν / Γ₀) ^ (1 / β_star) * (c_t * (ν / Γ₀)) ^ (1 / β_star)) ^ 2 =
            c_t ^ (1 - 2 / β_star) * R₀ ^ (-(2 : ℝ)) * Γ₀ ^ (2 * (2 / β_star)) *
              ν ^ (-(2 * (2 / β_star) - 1)) := by
          rw [hrt_eq, mul_pow, mul_pow]
          have hct2 : (c_t ^ (1 / β_star)) ^ 2 = c_t ^ (2 / β_star) := by
            rw [← Real.rpow_natCast _ 2, ← Real.rpow_mul (le_of_lt hct)]; congr 1; push_cast; ring
          have hrat2 : ((ν / Γ₀) ^ (2 / β_star)) ^ 2 = ν ^ (2 * (2 / β_star)) / Γ₀ ^ (2 * (2 / β_star)) := by
            rw [← Real.rpow_natCast _ 2, ← Real.rpow_mul (le_of_lt hratio_pos),
              Real.div_rpow (le_of_lt hν) (le_of_lt hΓ₀)]
            congr 1 <;> (congr 1; push_cast; ring)
          have hR2 : R₀ ^ (-(2 : ℝ)) = (R₀ ^ 2)⁻¹ := by
            rw [Real.rpow_neg (le_of_lt hR₀), Real.rpow_two]
          have hct_div : c_t / c_t ^ (2 / β_star) = c_t ^ (1 - 2 / β_star) := by
            rw [Real.rpow_sub hct, Real.rpow_one]
          have hν_div : ν / ν ^ (2 * (2 / β_star)) = ν ^ (-(2 * (2 / β_star) - 1)) := by
            have hexp : -(2 * (2 / β_star) - 1) = 1 - 2 * (2 / β_star) := by ring
            rw [hexp, Real.rpow_sub hν, Real.rpow_one]
          rw [hct2, hrat2, hR2, ← hct_div, ← hν_div]
          field_simp [ne_of_gt hR₀, ne_of_gt (Real.rpow_pos_of_pos hct (2 / β_star)),
            ne_of_gt (Real.rpow_pos_of_pos hν (2 * (2 / β_star))),
            ne_of_gt (Real.rpow_pos_of_pos hΓ₀ (2 * (2 / β_star)))]
        have hBL_ratio : R₀ * (ν / Γ₀) ^ (1 / β_star) /
            Real.sqrt (ν * ((R₀ * (ν / Γ₀) ^ (1 / β_star)) ^ 2 / (c_u * Γ₀))) =
            Real.sqrt c_u * (Γ₀ / ν) ^ (1 / 2 : ℝ) := by
          set R_BL := R₀ * (ν / Γ₀) ^ (1 / β_star)
          have hrew : ν * (R_BL ^ 2 / (c_u * Γ₀)) = R_BL ^ 2 * (ν / (c_u * Γ₀)) := by ring
          rw [hrew, Real.sqrt_mul (sq_nonneg R_BL), Real.sqrt_sq (le_of_lt hRBL_pos),
            Real.sqrt_div (le_of_lt hν), Real.sqrt_mul (le_of_lt hcu), ← Real.sqrt_eq_rpow,
            Real.sqrt_div (le_of_lt hΓ₀)]
          have h1 : Real.sqrt ν ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hν)
          have h2 : Real.sqrt c_u ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hcu)
          have h3 : Real.sqrt Γ₀ ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hΓ₀)
          field_simp [ne_of_gt hRBL_pos, h1, h2, h3]
        have hloc_ratio : R₀ * (ν / Γ₀) ^ (1 / β_star) * (c_t * (ν / Γ₀)) ^ (1 / β_star) /
            Real.sqrt (ν * ((R₀ * (ν / Γ₀) ^ (1 / β_star) * (c_t * (ν / Γ₀)) ^ (1 / β_star)) ^ 2 /
              (c_u * (ν / ν_eff_t)))) = Real.sqrt (c_u / ν_eff_t) := by
          set r_t := R₀ * (ν / Γ₀) ^ (1 / β_star) * (c_t * (ν / Γ₀)) ^ (1 / β_star)
          have hrew : ν * (r_t ^ 2 / (c_u * (ν / ν_eff_t))) = r_t ^ 2 * (ν_eff_t / c_u) := by
            field_simp [ne_of_gt hν, ne_of_gt hcu, ne_of_gt hneff]
          rw [hrew, Real.sqrt_mul (sq_nonneg r_t), Real.sqrt_sq (le_of_lt hrt_pos),
            Real.sqrt_div (le_of_lt hneff), Real.sqrt_div (le_of_lt hcu)]
          have h1 : Real.sqrt c_u ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hcu)
          have h2 : Real.sqrt ν_eff_t ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hneff)
          field_simp [ne_of_gt hrt_pos, h1, h2]
        exact ⟨hrt_eq, hu1_eq, hBL_ratio, hloc_ratio⟩
      · -- Super-self-similar bleed onset → +∞ as ν → 0⁺
        have hinv : Tendsto (fun ν : ℝ => Γ₀ / ν) (nhdsWithin 0 (Set.Ioi 0)) atTop := by
          have hrew : (fun ν : ℝ => Γ₀ / ν) = fun ν => Γ₀ * ν⁻¹ := by funext ν; rw [div_eq_mul_inv]
          rw [hrew]
          exact Filter.Tendsto.const_mul_atTop hΓ₀ tendsto_inv_nhdsGT_zero
        have hpow : Tendsto (fun ν : ℝ => (Γ₀ / ν) ^ (1 / 2 : ℝ))
            (nhdsWithin 0 (Set.Ioi 0)) atTop :=
          (tendsto_rpow_atTop (by norm_num : (0 : ℝ) < 1 / 2)).comp hinv
        exact Filter.Tendsto.const_mul_atTop (Real.sqrt_pos.mpr hcu) hpow

-- ============================================================================
-- Section 7: Theorem 75 — One-Sided Outflow Log-Weighted Closure & θ-Invariance Obstruction
-- ============================================================================

/-- **Theorem 75 (One-Sided Outflow Log-Weighted `(Ω, J)` Closure, Log-Weighted Swirl
Leading-Order Cancellation, Exact `θ`-Invariance Obstruction, and DNM Exponential-Harnack Ceiling):**
1. **Exact one-sided outflow log-weighted `(Ω, J)` identity (`HasDerivAt` / FTC):**
   For `w_α(r) = (-ln r)^(-α)` (`α > 0`, `0 < r < 1`):
   - Exact radial 5D viscous divergence identity for `r w_α(r) f (f'' + (3/r) f')` yielding
     coercive bonus `+ν α f² / (r (-ln r)^(1+α))` minus higher-order term
     `ν (α(α+1)/2) f² / (r (-ln r)^(2+α))`;
   - Exact Hardy square-completion identity for all `0 < α ≤ 1` absorbing the ENTIRE
     `-ν (α(α+1)/2) f² / (r (-ln r)^(2+α))` term on all of `(0, 1)` with nonnegative remainder
     `+ν ((1 - α²)/4) f² / (r (-ln r)^(2+α)) ≥ 0`;
   - Exact 2D axisymmetric advection divergence identity (`u_r + r u_r' + r u_z' = 0`) yielding
     exact advection commutator `+(α/2) (r (-u_r)) f² / (r (-ln r)^(1+α))`, which is **strictly
     stabilizing (`≥ 0`) for inflow (`u_r ≤ 0`)**;
   - Strict combined positivity `ν α - (α/2)(r u_r) ≥ (α ν / 2)(2 - r u_r^+ / ν) > 0` whenever
     the **one-sided outflow Péclet number** satisfies `r u_r^+ / ν < 2` (`u_r^+ = max u_r 0`),
     plus integrated FTC form on `[a, b] ⊂ (0, 1)` with vanishing endpoint values.
2. **Exact leading-order cancellation in log-weighted swirl dissipation (`HasDerivAt` / FTC):**
   For `Φ_β(r) = (-ln r)^β` (`β ≥ 0`, `0 < r < 1`) and `Γ(r) = r u_θ(r)`, the `O((-ln r)^(β-1)/r³)`
   commutator terms cancel **identically**, giving
   `(Φ_β/r)(Γ')² - ½ (Φ_β'/r)' Γ² = Φ_β r (u_θ')² + (Φ_β - (β(β-1)/2)(-ln r)^(β-2)) Γ²/r³ + d/dr(Φ_β u_θ²)`,
   with strict coercivity on all of `(0, 1)` for `0 ≤ β ≤ 1` and on `(0, exp(-β))` for all `β ≥ 0`.
3. **Exact `θ`-invariance obstruction against `D_θ` Grönwall closure & DNM exponential-Harnack ceiling:**
   - For EVERY `θ ∈ (0, 1]` with `p = 4/(2 - θ)`, `α = 4(1 - θ)/(2 - θ)`, and
     `s = 3/2 - (3 - α)/p`, `2 < p ≤ 4`, `0 ≤ α < 2`, `s = 1 - θ/4`, and the Young/CKN
     Grönwall exponent `(θ/2) / (1 - s)` on `D_θ(t)` equals **`2` identically** (independent of `θ`).
   - Exact De Giorgi–Nash–Moser dyadic oscillation-sum ceiling: if `θ_k ≤ exp(-c M^κ)` (`c > 0`,
     `κ ≥ 1`) across `|S| ≤ K` dyadic shells (`K > 1`, `q ln K > 0`) and `∑_{k ∈ S} θ_k ≥ q ln K`,
     then `M ≤ ((1/c) ln(K / (q ln K)))^(1/κ)` (capping pure DNM at `(c⁻¹ ln|ln r|)^(1/κ)`).
   - Super-threshold DNM non-decay failure: for any `A > 1`, `M_k = ((A/c) ln k)^(1/κ)` yields
     `∑_{k=2}^N exp(-c M_k^κ) = ∑_{k=2}^N k^(-A) ≤ (1 - N^(1-A))/(A - 1) < 1/(A - 1)` uniformly in `N`. -/
theorem one_sided_outflow_log_weighted_closure_and_theta_invariance_obstruction :
    -- Part (a1): Pointwise 5D log-weighted viscous, Hardy-completed & advection commutator identities
    (∀ (f f_r u_r f_ax u_z : ℝ → ℝ) (r z f' f'' u_r' f_z u_z' α ν : ℝ),
      0 < r → r < 1 → 0 < α → 0 < ν →
      HasDerivAt f f' r → f_r r = f' → HasDerivAt f_r f'' r →
      f_ax z = f r → HasDerivAt f_ax f_z z →
      HasDerivAt u_r u_r' r → HasDerivAt u_z u_z' z →
      let s : ℝ := -Real.log r
      let w : ℝ → ℝ := logNegWeight α
      let viscFlux : ℝ → ℝ := fun t =>
        t * w t * f t * f_r t + (w t - (α / 2) * (-Real.log t) ^ (-1 - α)) * f t ^ 2
      let viscFlux' : ℝ :=
        r * w r * f r * (f'' + (3 / r) * f') + r * w r * f' ^ 2 +
          α * (f r ^ 2 / (r * s ^ (1 + α))) -
          (α * (α + 1) / 2) * (f r ^ 2 / (r * s ^ (2 + α)))
      let hardyFlux : ℝ → ℝ := fun t => ((α + 1) / 2) * (-Real.log t) ^ (-1 - α) * f t ^ 2
      let hardyFlux' : ℝ :=
        ((α + 1) ^ 2 / 2) * (f r ^ 2 / (r * s ^ (2 + α))) +
          (α + 1) * s ^ (-1 - α) * f r * f'
      0 < s ∧
      HasDerivAt w (α / (r * s ^ (1 + α))) r ∧
      HasDerivAt viscFlux viscFlux' r ∧
      HasDerivAt hardyFlux hardyFlux' r ∧
      -- Exact Hardy square completion absorbing -(α(α+1)/2) for all 0 < α ≤ 1 globally on (0, 1)
      (r * w r * f' ^ 2 - (α * (α + 1) / 2) * (f r ^ 2 / (r * s ^ (2 + α))) =
        r * w r * (f' + ((α + 1) / (2 * r * s)) * f r) ^ 2 +
          ((1 - α ^ 2) / 4) * (f r ^ 2 / (r * s ^ (2 + α))) - hardyFlux') ∧
      (α ≤ 1 →
        0 ≤ r * w r * (f' + ((α + 1) / (2 * r * s)) * f r) ^ 2 +
          ((1 - α ^ 2) / 4) * (f r ^ 2 / (r * s ^ (2 + α)))) ∧
      -- Exact 2D axisymmetric advection commutator & one-sided outflow Peclet < 2 positivity
      (u_r r + r * u_r' + r * u_z' = 0 →
        let advRad : ℝ → ℝ := fun t => (1 / 2 : ℝ) * t * u_r t * w t * f t ^ 2
        let advRad' : ℝ :=
          r * w r * f r * (u_r r * f') +
            (1 / 2 : ℝ) * (u_r r + r * u_r') * w r * f r ^ 2 +
            (α / 2) * (r * u_r r) * (f r ^ 2 / (r * s ^ (1 + α)))
        let advAx : ℝ → ℝ := fun t => (1 / 2 : ℝ) * r * u_z t * w r * f_ax t ^ 2
        let advAx' : ℝ :=
          r * w r * f r * (u_z z * f_z) + (1 / 2 : ℝ) * r * u_z' * w r * f r ^ 2
        HasDerivAt advRad advRad' r ∧
        HasDerivAt advAx advAx' z ∧
        r * w r * f r * (u_r r * f' + u_z z * f_z) =
          advRad' + advAx' + (α / 2) * (r * (-u_r r)) * (f r ^ 2 / (r * s ^ (1 + α)))) ∧
      (u_r r ≤ 0 → 0 ≤ (α / 2) * (r * (-u_r r)) * (f r ^ 2 / (r * s ^ (1 + α)))) ∧
      (let u_r_pos : ℝ := max (u_r r) 0
       ν * α - (α / 2) * (r * u_r r) ≥ (α * ν / 2) * (2 - r * u_r_pos / ν) ∧
       (r * u_r_pos / ν < 2 → 0 < ν * α - (α / 2) * (r * u_r r)))) ∧
    -- Part (a2): Integrated FTC log-weighted coercivity on [a, b] ⊂ (0, 1) with f(a) = f(b) = 0
    (∀ (a b α ν : ℝ) (f f_r f_rr : ℝ → ℝ),
      0 < a → a ≤ b → b < 1 → 0 < α → α ≤ 1 → 0 < ν →
      f a = 0 → f b = 0 →
      (∀ r ∈ Set.uIcc a b, HasDerivAt f (f_r r) r ∧ HasDerivAt f_r (f_rr r) r) →
      ContinuousOn f_r (Set.Icc a b) → ContinuousOn f_rr (Set.Icc a b) →
      (∫ r in a..b, (-ν) * (r * logNegWeight α r * f r * (f_rr r + (3 / r) * f_r r))) ≥
        ν * α * (∫ r in a..b, f r ^ 2 / (r * (-Real.log r) ^ (1 + α)))) ∧
    -- Part (b): Exact leading-order cancellation & strict coercivity in log-weighted swirl dissipation
    (∀ (u_θ : ℝ → ℝ) (r u_θ' β : ℝ), 0 < r → r < 1 → 0 ≤ β → HasDerivAt u_θ u_θ' r →
      let s : ℝ := -Real.log r
      let Φ : ℝ → ℝ := logSwirlWeight β
      let Γ : ℝ := r * u_θ r
      let Γ' : ℝ := u_θ r + r * u_θ'
      let d_Φp_r : ℝ := (2 * β * s ^ (β - 1) + β * (β - 1) * s ^ (β - 2)) / r ^ 3
      let bdry' : ℝ := -(β * s ^ (β - 1) / r ^ 3) * Γ ^ 2 + Φ r * (2 * u_θ r * u_θ')
      HasDerivAt Φ (-(β * s ^ (β - 1) / r)) r ∧
      HasDerivAt (fun t => -(β * (-Real.log t) ^ (β - 1) / t ^ 2)) d_Φp_r r ∧
      HasDerivAt (fun t => Φ t * u_θ t ^ 2) bdry' r ∧
      (Φ r / r) * Γ' ^ 2 - (1 / 2 : ℝ) * d_Φp_r * Γ ^ 2 =
        Φ r * r * u_θ' ^ 2 +
          (Φ r - (β * (β - 1) / 2) * s ^ (β - 2)) * (Γ ^ 2 / r ^ 3) + bdry' ∧
      (β ≤ 1 → 0 < Φ r - (β * (β - 1) / 2) * s ^ (β - 2)) ∧
      (r < Real.exp (-β) → 0 < Φ r - (β * (β - 1) / 2) * s ^ (β - 2))) ∧
    -- Part (c1): Exact θ-invariance obstruction against D_θ Gronwall closure
    (∀ θ : ℝ, 0 < θ → θ ≤ 1 →
      let p : ℝ := 4 / (2 - θ)
      let α : ℝ := 4 * (1 - θ) / (2 - θ)
      let s : ℝ := 3 / 2 - (3 - α) / p
      2 < p ∧ p ≤ 4 ∧ 0 ≤ α ∧ α < 2 ∧ s = 1 - θ / 4 ∧ (θ / 2) / (1 - s) = 2) ∧
    -- Part (c2): Exact DNM exponential-Harnack oscillation-sum ceiling & super-threshold failure
    (∀ (c κ q M K : ℝ) (S : Finset ℕ) (θ_shell : ℕ → ℝ),
      0 < c → 1 ≤ κ → 0 < q → 0 ≤ M → 1 < K →
      (S.card : ℝ) ≤ K →
      (∀ k ∈ S, θ_shell k ≤ Real.exp (-(c * M ^ κ))) →
      q * Real.log K ≤ ∑ k ∈ S, θ_shell k →
      0 < q * Real.log K ∧
      q * Real.log K ≤ K ∧
      c * M ^ κ ≤ Real.log (K / (q * Real.log K)) ∧
      M ≤ ((1 / c) * Real.log (K / (q * Real.log K))) ^ (1 / κ) ∧
      (1 ≤ q * Real.log K → M ≤ ((1 / c) * Real.log K) ^ (1 / κ))) ∧
    (∀ (A c κ : ℝ) (N : ℕ), 1 < A → 0 < c → 0 < κ → 1 ≤ N →
      (∀ k : ℕ, 2 ≤ k →
        let M_k : ℝ := ((A / c) * Real.log (k : ℝ)) ^ (1 / κ)
        Real.exp (-(c * M_k ^ κ)) = (k : ℝ) ^ (-A)) ∧
      (∑ k ∈ Finset.Icc 2 N, (k : ℝ) ^ (-A)) ≤ (1 - (N : ℝ) ^ (1 - A)) / (A - 1) ∧
      (1 - (N : ℝ) ^ (1 - A)) / (A - 1) < 1 / (A - 1)) := by
  -- Reusable Part (a1) derivative & algebraic identity proof
  have h_a1 : ∀ (f f_r u_r f_ax u_z : ℝ → ℝ) (r z f' f'' u_r' f_z u_z' α ν : ℝ),
      0 < r → r < 1 → 0 < α → 0 < ν →
      HasDerivAt f f' r → f_r r = f' → HasDerivAt f_r f'' r →
      f_ax z = f r → HasDerivAt f_ax f_z z →
      HasDerivAt u_r u_r' r → HasDerivAt u_z u_z' z →
      let s : ℝ := -Real.log r
      let w : ℝ → ℝ := logNegWeight α
      let viscFlux : ℝ → ℝ := fun t =>
        t * w t * f t * f_r t + (w t - (α / 2) * (-Real.log t) ^ (-1 - α)) * f t ^ 2
      let viscFlux' : ℝ :=
        r * w r * f r * (f'' + (3 / r) * f') + r * w r * f' ^ 2 +
          α * (f r ^ 2 / (r * s ^ (1 + α))) -
          (α * (α + 1) / 2) * (f r ^ 2 / (r * s ^ (2 + α)))
      let hardyFlux : ℝ → ℝ := fun t => ((α + 1) / 2) * (-Real.log t) ^ (-1 - α) * f t ^ 2
      let hardyFlux' : ℝ :=
        ((α + 1) ^ 2 / 2) * (f r ^ 2 / (r * s ^ (2 + α))) +
          (α + 1) * s ^ (-1 - α) * f r * f'
      0 < s ∧
      HasDerivAt w (α / (r * s ^ (1 + α))) r ∧
      HasDerivAt viscFlux viscFlux' r ∧
      HasDerivAt hardyFlux hardyFlux' r ∧
      (r * w r * f' ^ 2 - (α * (α + 1) / 2) * (f r ^ 2 / (r * s ^ (2 + α))) =
        r * w r * (f' + ((α + 1) / (2 * r * s)) * f r) ^ 2 +
          ((1 - α ^ 2) / 4) * (f r ^ 2 / (r * s ^ (2 + α))) - hardyFlux') ∧
      (α ≤ 1 →
        0 ≤ r * w r * (f' + ((α + 1) / (2 * r * s)) * f r) ^ 2 +
          ((1 - α ^ 2) / 4) * (f r ^ 2 / (r * s ^ (2 + α)))) ∧
      (u_r r + r * u_r' + r * u_z' = 0 →
        let advRad : ℝ → ℝ := fun t => (1 / 2 : ℝ) * t * u_r t * w t * f t ^ 2
        let advRad' : ℝ :=
          r * w r * f r * (u_r r * f') +
            (1 / 2 : ℝ) * (u_r r + r * u_r') * w r * f r ^ 2 +
            (α / 2) * (r * u_r r) * (f r ^ 2 / (r * s ^ (1 + α)))
        let advAx : ℝ → ℝ := fun t => (1 / 2 : ℝ) * r * u_z t * w r * f_ax t ^ 2
        let advAx' : ℝ :=
          r * w r * f r * (u_z z * f_z) + (1 / 2 : ℝ) * r * u_z' * w r * f r ^ 2
        HasDerivAt advRad advRad' r ∧
        HasDerivAt advAx advAx' z ∧
        r * w r * f r * (u_r r * f' + u_z z * f_z) =
          advRad' + advAx' + (α / 2) * (r * (-u_r r)) * (f r ^ 2 / (r * s ^ (1 + α)))) ∧
      (u_r r ≤ 0 → 0 ≤ (α / 2) * (r * (-u_r r)) * (f r ^ 2 / (r * s ^ (1 + α)))) ∧
      (let u_r_pos : ℝ := max (u_r r) 0
       ν * α - (α / 2) * (r * u_r r) ≥ (α * ν / 2) * (2 - r * u_r_pos / ν) ∧
       (r * u_r_pos / ν < 2 → 0 < ν * α - (α / 2) * (r * u_r r))) := by
    intro f f_r u_r f_ax u_z r z f' f'' u_r' f_z u_z' α ν hr hr1 hα hν hf hfr_eq hfr
      hfax_eq hfax hur huz
    dsimp only
    have hrne : r ≠ 0 := ne_of_gt hr
    have hs : 0 < -Real.log r := neg_pos.mpr (Real.log_neg hr hr1)
    set s : ℝ := -Real.log r
    have hsne : s ≠ 0 := ne_of_gt hs
    have hd_s : HasDerivAt (fun t => -Real.log t) (-(1 / r)) r := by
      have h := (F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_log_pos hr).neg
      refine h.congr_deriv ?_; rw [one_div]
    have hs_inv1 : s ^ (-1 - α) = (s ^ (1 + α))⁻¹ := by
      rw [show -1 - α = -(1 + α) by ring, Real.rpow_neg (le_of_lt hs)]
    have hs_inv2 : s ^ (-2 - α) = (s ^ (2 + α))⁻¹ := by
      rw [show -2 - α = -(2 + α) by ring, Real.rpow_neg (le_of_lt hs)]
    have hs_shift1 : s ^ (-α) = s * s ^ (-1 - α) := by
      conv_lhs => rw [show -α = 1 + (-1 - α) by ring, Real.rpow_add hs, Real.rpow_one]
    have hs_shift2 : s ^ (-1 - α) = s * s ^ (-2 - α) := by
      conv_lhs => rw [show -1 - α = 1 + (-2 - α) by ring, Real.rpow_add hs, Real.rpow_one]
    have hd_w : HasDerivAt (logNegWeight α) (α / (r * s ^ (1 + α))) r := by
      unfold logNegWeight
      have hd := hasDerivAt_comp_rpow' (p := -α) hd_s hs
      refine hd.congr_deriv ?_
      have hexp : -α - 1 = -1 - α := by ring
      rw [hexp, hs_inv1]
      field_simp [hrne, ne_of_gt (Real.rpow_pos_of_pos hs (1 + α))]
    have hd_s1 : HasDerivAt (fun t => (-Real.log t) ^ (-1 - α))
        ((1 + α) / (r * s ^ (2 + α))) r := by
      have hd := hasDerivAt_comp_rpow' (p := -1 - α) hd_s hs
      refine hd.congr_deriv ?_
      have hexp : -1 - α - 1 = -2 - α := by ring
      rw [hexp, hs_inv2]
      field_simp [hrne, ne_of_gt (Real.rpow_pos_of_pos hs (2 + α))]; ring
    have hd_visc : HasDerivAt
        (fun t => t * logNegWeight α t * f t * f_r t +
          (logNegWeight α t - α / 2 * (-Real.log t) ^ (-1 - α)) * f t ^ 2)
        (r * logNegWeight α r * f r * (f'' + 3 / r * f') + r * logNegWeight α r * f' ^ 2 +
          α * (f r ^ 2 / (r * s ^ (1 + α))) -
          α * (α + 1) / 2 * (f r ^ 2 / (r * s ^ (2 + α)))) r := by
      have hd1 := (((hasDerivAt_id' r).mul hd_w).mul hf).mul hfr
      have hd2 := (hd_w.sub (hd_s1.const_mul (α / 2))).mul (hf.pow 2)
      refine (hd1.add hd2).congr_deriv ?_
      simp only [Pi.mul_apply, Pi.sub_apply, Pi.pow_apply]
      rw [hfr_eq]
      have h1ne : s ^ (1 + α) ≠ 0 := ne_of_gt (Real.rpow_pos_of_pos hs (1 + α))
      have h2ne : s ^ (2 + α) ≠ 0 := ne_of_gt (Real.rpow_pos_of_pos hs (2 + α))
      have hw_eq : logNegWeight α r = s ^ (-α) := rfl
      have hs_eq : -Real.log r = s := rfl
      rw [hw_eq, hs_eq, hs_shift1, hs_inv1]
      field_simp [hrne, h1ne, h2ne]; ring
    have hd_hardy : HasDerivAt
        (fun t => (α + 1) / 2 * (-Real.log t) ^ (-1 - α) * f t ^ 2)
        ((α + 1) ^ 2 / 2 * (f r ^ 2 / (r * s ^ (2 + α))) +
          (α + 1) * s ^ (-1 - α) * f r * f') r := by
      have hd := (hd_s1.const_mul ((α + 1) / 2)).mul (hf.pow 2)
      refine hd.congr_deriv ?_
      simp only [Pi.pow_apply]
      have h2ne : s ^ (2 + α) ≠ 0 := ne_of_gt (Real.rpow_pos_of_pos hs (2 + α))
      have hs_eq : -Real.log r = s := rfl
      rw [hs_eq]
      field_simp [hrne, h2ne]; ring
    have hsq_id :
        r * logNegWeight α r * f' ^ 2 - α * (α + 1) / 2 * (f r ^ 2 / (r * s ^ (2 + α))) =
          r * logNegWeight α r * (f' + (α + 1) / (2 * r * s) * f r) ^ 2 +
            (1 - α ^ 2) / 4 * (f r ^ 2 / (r * s ^ (2 + α))) -
          ((α + 1) ^ 2 / 2 * (f r ^ 2 / (r * s ^ (2 + α))) +
            (α + 1) * s ^ (-1 - α) * f r * f') := by
      have hw_eq : logNegWeight α r = s ^ (-α) := rfl
      have h2ne : s ^ (2 + α) ≠ 0 := ne_of_gt (Real.rpow_pos_of_pos hs (2 + α))
      rw [hw_eq, hs_shift1, hs_shift2, hs_inv2]
      field_simp [hrne, hsne, h2ne]; ring
    refine ⟨hs, hd_w, hd_visc, hd_hardy, hsq_id, ?_, ?_, ?_, ?_⟩
    · intro hα1
      have hw_pos : 0 < logNegWeight α r := Real.rpow_pos_of_pos hs _
      have h1a : 0 ≤ 1 - α ^ 2 := by nlinarith only [hα, hα1]
      have hden : 0 < r * s ^ (2 + α) := mul_pos hr (Real.rpow_pos_of_pos hs _)
      positivity
    · intro hdiv
      have hd_rad : HasDerivAt (fun t => 1 / 2 * t * u_r t * logNegWeight α t * f t ^ 2)
          (r * logNegWeight α r * f r * (u_r r * f') +
            1 / 2 * (u_r r + r * u_r') * logNegWeight α r * f r ^ 2 +
            α / 2 * (r * u_r r) * (f r ^ 2 / (r * s ^ (1 + α)))) r := by
        have hd := ((((hasDerivAt_id' r).const_mul (1 / 2)).mul hur).mul hd_w).mul (hf.pow 2)
        refine hd.congr_deriv ?_
        simp only [Pi.mul_apply, Pi.pow_apply]
        have h1ne : s ^ (1 + α) ≠ 0 := ne_of_gt (Real.rpow_pos_of_pos hs (1 + α))
        field_simp [hrne, h1ne]; ring
      have hd_ax : HasDerivAt (fun t => 1 / 2 * r * u_z t * logNegWeight α r * f_ax t ^ 2)
          (r * logNegWeight α r * f r * (u_z z * f_z) +
            1 / 2 * r * u_z' * logNegWeight α r * f r ^ 2) z := by
        have hd1 : HasDerivAt (fun t => 1 / 2 * r * u_z t * logNegWeight α r)
            (1 / 2 * r * u_z' * logNegWeight α r) z := by
          refine ((huz.const_mul (1 / 2 * r)).mul_const (logNegWeight α r)).congr_deriv ?_; ring
        refine (hd1.mul (hfax.pow 2)).congr_deriv ?_
        simp only [Pi.pow_apply]
        rw [hfax_eq]; ring
      refine ⟨hd_rad, hd_ax, ?_⟩
      have hcancel : 1 / 2 * (u_r r + r * u_r') * logNegWeight α r * f r ^ 2 +
          1 / 2 * r * u_z' * logNegWeight α r * f r ^ 2 = 0 := by
        have hfac : 1 / 2 * (u_r r + r * u_r') * logNegWeight α r * f r ^ 2 +
            1 / 2 * r * u_z' * logNegWeight α r * f r ^ 2 =
            1 / 2 * (u_r r + r * u_r' + r * u_z') * logNegWeight α r * f r ^ 2 := by ring
        rw [hfac, hdiv]; ring
      have hlin : r * logNegWeight α r * f r * (u_r r * f' + u_z z * f_z) -
          (r * logNegWeight α r * f r * (u_r r * f') +
            1 / 2 * (u_r r + r * u_r') * logNegWeight α r * f r ^ 2 +
            α / 2 * (r * u_r r) * (f r ^ 2 / (r * s ^ (1 + α))) +
          (r * logNegWeight α r * f r * (u_z z * f_z) +
            1 / 2 * r * u_z' * logNegWeight α r * f r ^ 2) +
          α / 2 * (r * (-u_r r)) * (f r ^ 2 / (r * s ^ (1 + α)))) =
          -(1 / 2 * (u_r r + r * u_r') * logNegWeight α r * f r ^ 2 +
            1 / 2 * r * u_z' * logNegWeight α r * f r ^ 2) := by ring
      linarith only [hcancel, hlin]
    · intro hur_le0
      have hden : 0 < r * s ^ (1 + α) := mul_pos hr (Real.rpow_pos_of_pos hs _)
      have hneg : 0 ≤ -u_r r := by linarith only [hur_le0]
      positivity
    · have hle_pos : u_r r ≤ max (u_r r) 0 := le_max_left _ _
      have hge : ν * α - α / 2 * (r * u_r r) ≥ α * ν / 2 * (2 - r * max (u_r r) 0 / ν) := by
        have hrew : α * ν / 2 * (2 - r * max (u_r r) 0 / ν) =
            ν * α - α / 2 * (r * max (u_r r) 0) := by field_simp [ne_of_gt hν]
        rw [hrew]
        have hmul : r * u_r r ≤ r * max (u_r r) 0 := mul_le_mul_of_nonneg_left hle_pos (le_of_lt hr)
        nlinarith only [hα, hmul]
      refine ⟨hge, ?_⟩
      intro hlt
      have hpos : 0 < α * ν / 2 * (2 - r * max (u_r r) 0 / ν) :=
        mul_pos (by positivity) (by linarith only [hlt])
      linarith only [hge, hpos]
  refine ⟨h_a1, ?_, ?_, ?_, ?_, ?_⟩
  · -- Part (a2): Integrated FTC log-weighted coercivity on [a, b] ⊂ (0, 1) with f(a) = f(b) = 0
    intro a b α ν f f_r f_rr ha hab hb1 hα hα1 hν hfa hfb hderiv hcont_r hcont_rr
    have hpos_on : ∀ r ∈ Set.Icc a b, 0 < r ∧ r < 1 := fun r hr =>
      ⟨lt_of_lt_of_le ha hr.1, lt_of_le_of_lt hr.2 hb1⟩
    have hs_pos : ∀ r ∈ Set.Icc a b, 0 < -Real.log r := fun r hr =>
      neg_pos.mpr (Real.log_neg (hpos_on r hr).1 (hpos_on r hr).2)
    have hcont_f : ContinuousOn f (Set.Icc a b) := fun r hr =>
      ((hderiv r (by rwa [Set.uIcc_of_le hab])).1).continuousAt.continuousWithinAt
    have hcont_s : ContinuousOn (fun r => -Real.log r) (Set.Icc a b) :=
      (ContinuousOn.log continuousOn_id (fun r hr => ne_of_gt (hpos_on r hr).1)).neg
    have hcont_w : ContinuousOn (logNegWeight α) (Set.Icc a b) := by
      intro r hr
      exact (hcont_s r hr).rpow_const (Or.inl (ne_of_gt (hs_pos r hr)))
    have hcont_s1 : ContinuousOn (fun r => (-Real.log r) ^ (1 + α)) (Set.Icc a b) := by
      intro r hr
      exact (hcont_s r hr).rpow_const (Or.inl (ne_of_gt (hs_pos r hr)))
    have hcont_s2 : ContinuousOn (fun r => (-Real.log r) ^ (2 + α)) (Set.Icc a b) := by
      intro r hr
      exact (hcont_s r hr).rpow_const (Or.inl (ne_of_gt (hs_pos r hr)))
    have hcont_sn1 : ContinuousOn (fun r => (-Real.log r) ^ (-1 - α)) (Set.Icc a b) := by
      intro r hr
      exact (hcont_s r hr).rpow_const (Or.inl (ne_of_gt (hs_pos r hr)))
    -- Combined total derivative flux F(r) = -(viscFlux r + hardyFlux r) vanishes at a and b!
    let F : ℝ → ℝ := fun t =>
      ν * (-(t * logNegWeight α t * f t * f_r t +
        (logNegWeight α t - (α / 2) * (-Real.log t) ^ (-1 - α)) * f t ^ 2) -
        ((α + 1) / 2) * (-Real.log t) ^ (-1 - α) * f t ^ 2)
    let lhs_fn : ℝ → ℝ := fun r => (-ν) * (r * logNegWeight α r * f r * (f_rr r + (3 / r) * f_r r))
    let bon_fn : ℝ → ℝ := fun r => ν * α * (f r ^ 2 / (r * (-Real.log r) ^ (1 + α)))
    let rem_fn : ℝ → ℝ := fun r =>
      ν * (r * logNegWeight α r * (f_r r + ((α + 1) / (2 * r * (-Real.log r))) * f r) ^ 2 +
        ((1 - α ^ 2) / 4) * (f r ^ 2 / (r * (-Real.log r) ^ (2 + α))))
    have hF_deriv : ∀ r ∈ Set.uIcc a b, HasDerivAt F (lhs_fn r - bon_fn r - rem_fn r) r := by
      intro r hr
      have hrI : r ∈ Set.Icc a b := by rwa [Set.uIcc_of_le hab] at hr
      obtain ⟨hr0, hr1⟩ := hpos_on r hrI
      obtain ⟨hdf, hdfr⟩ := hderiv r hr
      have h1 := h_a1 f f_r (fun _ => 0) (fun _ => f r) (fun _ => 0) r 0 (f_r r) (f_rr r) 0 0 0 α ν
        hr0 hr1 hα hν hdf rfl hdfr rfl (hasDerivAt_const 0 _) (hasDerivAt_const r _) (hasDerivAt_const 0 _)
      have hd_visc := h1.2.2.1
      have hd_hardy := h1.2.2.2.1
      have hsq_id := h1.2.2.2.2.1
      have hdF := (hd_visc.neg.sub hd_hardy).const_mul ν
      refine hdF.congr_deriv ?_
      dsimp only [lhs_fn, bon_fn, rem_fn]
      have hmul := congrArg (ν * ·) hsq_id
      ring_nf at hmul ⊢
      linarith only [hmul]
    have hcont_lhs : ContinuousOn lhs_fn (Set.Icc a b) := by
      dsimp only [lhs_fn]
      exact continuousOn_const.mul (((continuousOn_id.mul hcont_w).mul hcont_f).mul
        (hcont_rr.add ((continuousOn_const.div continuousOn_id
          (fun r hr => ne_of_gt (hpos_on r hr).1)).mul hcont_r)))
    have hcont_bon : ContinuousOn bon_fn (Set.Icc a b) := by
      dsimp only [bon_fn]
      exact continuousOn_const.mul ((hcont_f.pow 2).div (continuousOn_id.mul hcont_s1)
        (fun r hr => mul_ne_zero (ne_of_gt (hpos_on r hr).1)
          (ne_of_gt (Real.rpow_pos_of_pos (hs_pos r hr) _))))
    have hcont_rem : ContinuousOn rem_fn (Set.Icc a b) := by
      dsimp only [rem_fn]
      refine continuousOn_const.mul (((continuousOn_id.mul hcont_w).mul
        ((hcont_r.add ((continuousOn_const.div
          ((continuousOn_const.mul continuousOn_id).mul hcont_s)
          (fun r hr => mul_ne_zero (mul_ne_zero two_ne_zero (ne_of_gt (hpos_on r hr).1))
            (ne_of_gt (hs_pos r hr)))).mul hcont_f)).pow 2)).add
        (continuousOn_const.mul ((hcont_f.pow 2).div (continuousOn_id.mul hcont_s2)
          (fun r hr => mul_ne_zero (ne_of_gt (hpos_on r hr).1)
            (ne_of_gt (Real.rpow_pos_of_pos (hs_pos r hr) _))))))
    have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt hF_deriv
      (((hcont_lhs.sub hcont_bon).sub hcont_rem).intervalIntegrable_of_Icc hab)
    have hFa : F a = 0 := by dsimp only [F]; rw [hfa]; ring
    have hFb : F b = 0 := by dsimp only [F]; rw [hfb]; ring
    have hint_lb : IntervalIntegrable (fun y => lhs_fn y - bon_fn y) volume a b :=
      (hcont_lhs.sub hcont_bon).intervalIntegrable_of_Icc hab
    rw [hFa, hFb, sub_zero,
      intervalIntegral.integral_sub hint_lb (hcont_rem.intervalIntegrable_of_Icc hab),
      intervalIntegral.integral_sub (hcont_lhs.intervalIntegrable_of_Icc hab)
        (hcont_bon.intervalIntegrable_of_Icc hab)] at hftc
    have hrem_nn : 0 ≤ ∫ r in a..b, rem_fn r := by
      refine intervalIntegral.integral_nonneg hab fun r hr => ?_
      dsimp only [rem_fn]
      have hpos_r := (hpos_on r hr).1
      have hs_r := hs_pos r hr
      have hw_r : 0 < logNegWeight α r := Real.rpow_pos_of_pos hs_r _
      have h1a : 0 ≤ 1 - α ^ 2 := by nlinarith only [hα, hα1]
      have hs2_r : 0 < (-Real.log r) ^ (2 + α) := Real.rpow_pos_of_pos hs_r _
      positivity
    have hbon_eq : (∫ r in a..b, bon_fn r) =
        ν * α * (∫ r in a..b, f r ^ 2 / (r * (-Real.log r) ^ (1 + α))) := by
      dsimp only [bon_fn]; rw [intervalIntegral.integral_const_mul]
    linarith only [hftc, hrem_nn, hbon_eq]
  · -- Part (b): Exact leading-order cancellation & strict coercivity in log-weighted swirl dissipation
    intro u_θ r u_θ' β hr hr1 hβ hu
    dsimp only
    have hrne : r ≠ 0 := ne_of_gt hr
    have hs : 0 < -Real.log r := neg_pos.mpr (Real.log_neg hr hr1)
    set s : ℝ := -Real.log r
    have hsne : s ≠ 0 := ne_of_gt hs
    have hd_s : HasDerivAt (fun t => -Real.log t) (-(1 / r)) r := by
      have h := (F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_log_pos hr).neg
      refine h.congr_deriv ?_; rw [one_div]
    have hd_Φ : HasDerivAt (logSwirlWeight β) (-(β * s ^ (β - 1) / r)) r := by
      unfold logSwirlWeight
      refine (hasDerivAt_comp_rpow' (p := β) hd_s hs).congr_deriv ?_
      field_simp [hrne]; ring
    have hd_s1 : HasDerivAt (fun t => (-Real.log t) ^ (β - 1))
        (-((β - 1) * s ^ (β - 2) / r)) r := by
      have hd := hasDerivAt_comp_rpow' (p := β - 1) hd_s hs
      refine hd.congr_deriv ?_
      have hexp : β - 1 - 1 = β - 2 := by ring
      rw [hexp]; field_simp [hrne]; ring
    have hd_Φpr : HasDerivAt (fun t => -(β * (-Real.log t) ^ (β - 1) / t ^ 2))
        ((2 * β * s ^ (β - 1) + β * (β - 1) * s ^ (β - 2)) / r ^ 3) r := by
      have hd_num := hd_s1.const_mul β
      have hd_den := (hasDerivAt_id' r).pow 2
      refine ((hd_num.fun_div hd_den (pow_ne_zero 2 hrne)).neg).congr_deriv ?_
      simp only [Pi.pow_apply]
      field_simp [hrne]; ring
    have hd_bdry : HasDerivAt (fun t => logSwirlWeight β t * u_θ t ^ 2)
        (-(β * s ^ (β - 1) / r ^ 3) * (r * u_θ r) ^ 2 +
          logSwirlWeight β r * (2 * u_θ r * u_θ')) r := by
      refine (hd_Φ.mul (hu.pow 2)).congr_deriv ?_
      simp only [Pi.pow_apply]
      field_simp [hrne]; ring
    have hcancel :
        logSwirlWeight β r / r * (u_θ r + r * u_θ') ^ 2 -
            1 / 2 * ((2 * β * s ^ (β - 1) + β * (β - 1) * s ^ (β - 2)) / r ^ 3) * (r * u_θ r) ^ 2 =
          logSwirlWeight β r * r * u_θ' ^ 2 +
            (logSwirlWeight β r - β * (β - 1) / 2 * s ^ (β - 2)) * ((r * u_θ r) ^ 2 / r ^ 3) +
            (-(β * s ^ (β - 1) / r ^ 3) * (r * u_θ r) ^ 2 +
              logSwirlWeight β r * (2 * u_θ r * u_θ')) := by
      field_simp [hrne]; ring
    have hfac : logSwirlWeight β r - β * (β - 1) / 2 * s ^ (β - 2) =
        s ^ (β - 2) * (s ^ 2 - β * (β - 1) / 2) := by
      have hshift : logSwirlWeight β r = s ^ 2 * s ^ (β - 2) := by
        unfold logSwirlWeight
        conv_lhs => rw [show β = 2 + (β - 2) by ring, Real.rpow_add hs, Real.rpow_two]
      rw [hshift]; ring
    refine ⟨hd_Φ, hd_Φpr, hd_bdry, hcancel, ?_, ?_⟩
    · intro hβ1
      rw [hfac]
      have hnonpos : β * (β - 1) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hβ (by linarith only [hβ1])
      exact mul_pos (Real.rpow_pos_of_pos hs _) (by nlinarith [sq_pos_of_pos hs, hnonpos])
    · intro hr_exp
      rw [hfac]
      have hlog := Real.log_lt_log hr hr_exp
      rw [Real.log_exp] at hlog
      have hs_gt : β < s := by unfold s; linarith only [hlog]
      have hquad : 0 < s ^ 2 - β * (β - 1) / 2 := by nlinarith [hs_gt, hβ, hs]
      exact mul_pos (Real.rpow_pos_of_pos hs _) hquad
  · -- Part (c1): Exact θ-invariance obstruction (Gronwall power ≡ 2 for all θ ∈ (0, 1])
    intro θ hθ0 hθ1
    dsimp only
    have h2θ : 0 < 2 - θ := by linarith only [hθ1]
    have h2θ_ne : 2 - θ ≠ 0 := ne_of_gt h2θ
    have hθ_ne : θ ≠ 0 := ne_of_gt hθ0
    have hp_gt2 : 2 < 4 / (2 - θ) := by rw [lt_div_iff₀ h2θ]; linarith only [hθ0]
    have hp_le4 : 4 / (2 - θ) ≤ 4 := by rw [div_le_iff₀ h2θ]; linarith only [hθ1]
    have hα_nn : 0 ≤ 4 * (1 - θ) / (2 - θ) := div_nonneg (by linarith only [hθ1]) (le_of_lt h2θ)
    have hα_lt2 : 4 * (1 - θ) / (2 - θ) < 2 := by rw [div_lt_iff₀ h2θ]; linarith only [hθ0]
    have hs_eq : 3 / 2 - (3 - 4 * (1 - θ) / (2 - θ)) / (4 / (2 - θ)) = 1 - θ / 4 := by
      field_simp [h2θ_ne]; ring
    have hpow2 : θ / 2 / (1 - (3 / 2 - (3 - 4 * (1 - θ) / (2 - θ)) / (4 / (2 - θ)))) = 2 := by
      rw [hs_eq]; field_simp [hθ_ne]; ring
    exact ⟨hp_gt2, hp_le4, hα_nn, hα_lt2, hs_eq, hpow2⟩
  · -- Part (c2a): Exact DNM exponential-Harnack oscillation-sum ceiling
    intro c κ q M K S θ_shell hc hκ hq hM hK1 hcard hθ_ub hsum_lb
    have hκ_pos : 0 < κ := by linarith only [hκ]
    have hK_pos : 0 < K := lt_trans zero_lt_one hK1
    have hlogK_pos : 0 < Real.log K := Real.log_pos hK1
    have hqlog_pos : 0 < q * Real.log K := mul_pos hq hlogK_pos
    have hsum_ub : ∑ k ∈ S, θ_shell k ≤ K * Real.exp (-(c * M ^ κ)) := by
      have h1 : ∑ k ∈ S, θ_shell k ≤ ∑ _k ∈ S, Real.exp (-(c * M ^ κ)) :=
        Finset.sum_le_sum fun k hk => hθ_ub k hk
      rw [Finset.sum_const, nsmul_eq_mul] at h1
      have h2 : (S.card : ℝ) * Real.exp (-(c * M ^ κ)) ≤ K * Real.exp (-(c * M ^ κ)) :=
        mul_le_mul_of_nonneg_right hcard (le_of_lt (Real.exp_pos _))
      exact le_trans h1 h2
    have hkey : q * Real.log K ≤ K * Real.exp (-(c * M ^ κ)) := le_trans hsum_lb hsum_ub
    have hexp_le1 : Real.exp (-(c * M ^ κ)) ≤ 1 :=
      Real.exp_le_one_iff.mpr (by
        have : 0 ≤ c * M ^ κ := mul_nonneg (le_of_lt hc) (Real.rpow_nonneg hM κ)
        linarith only [this])
    have hqlog_leK : q * Real.log K ≤ K := by
      have h1 : K * Real.exp (-(c * M ^ κ)) ≤ K * 1 :=
        mul_le_mul_of_nonneg_left hexp_le1 (le_of_lt hK_pos)
      linarith only [hkey, h1]
    have hexp_pos_ub : Real.exp (c * M ^ κ) ≤ K / (q * Real.log K) := by
      rw [le_div_iff₀ hqlog_pos]
      have hmul := mul_le_mul_of_nonneg_right hkey (le_of_lt (Real.exp_pos (c * M ^ κ)))
      have hcancel : K * Real.exp (-(c * M ^ κ)) * Real.exp (c * M ^ κ) = K := by
        rw [mul_assoc, ← Real.exp_add, neg_add_cancel, Real.exp_zero, mul_one]
      linarith only [hmul, hcancel]
    have hcMk_le : c * M ^ κ ≤ Real.log (K / (q * Real.log K)) := by
      have h := Real.log_le_log (Real.exp_pos _) hexp_pos_ub
      rwa [Real.log_exp] at h
    have hMk_le : M ^ κ ≤ (1 / c) * Real.log (K / (q * Real.log K)) := by
      have hmul := mul_le_mul_of_nonneg_left hcMk_le (le_of_lt (inv_pos.mpr hc))
      have hrew1 : c⁻¹ * (c * M ^ κ) = M ^ κ := by field_simp [ne_of_gt hc]
      have hrew2 : c⁻¹ * Real.log (K / (q * Real.log K)) =
          (1 / c) * Real.log (K / (q * Real.log K)) := by ring
      linarith only [hmul, hrew1, hrew2]
    have hM_le : M ≤ ((1 / c) * Real.log (K / (q * Real.log K))) ^ (1 / κ) := by
      have hrhs := Real.rpow_le_rpow (Real.rpow_nonneg hM κ) hMk_le (by positivity : 0 ≤ 1 / κ)
      rw [← Real.rpow_mul hM, mul_one_div_cancel (ne_of_gt hκ_pos), Real.rpow_one] at hrhs
      exact hrhs
    refine ⟨hqlog_pos, hqlog_leK, hcMk_le, hM_le, ?_⟩
    intro hge1
    have hdiv_le : K / (q * Real.log K) ≤ K := div_le_self (le_of_lt hK_pos) hge1
    have hlog_le : Real.log (K / (q * Real.log K)) ≤ Real.log K :=
      Real.log_le_log (div_pos hK_pos hqlog_pos) hdiv_le
    have hmul_le : (1 / c) * Real.log (K / (q * Real.log K)) ≤ (1 / c) * Real.log K :=
      mul_le_mul_of_nonneg_left hlog_le (by positivity)
    have hnn : 0 ≤ (1 / c) * Real.log (K / (q * Real.log K)) :=
      le_trans (Real.rpow_nonneg hM κ) hMk_le
    exact le_trans hM_le (Real.rpow_le_rpow hnn hmul_le (by positivity))
  · -- Part (c2b): Super-threshold DNM non-decay failure (summability for A > 1)
    intro A c κ N hA hc hκ hN1
    have hA1 : 0 < A - 1 := by linarith only [hA]
    have hA1_ne : A - 1 ≠ 0 := ne_of_gt hA1
    refine ⟨?_, ?_, ?_⟩
    · intro k hk2
      dsimp only
      have hk_gt1 : (1 : ℝ) < (k : ℝ) := by exact_mod_cast (by omega : 1 < k)
      have hk_pos : (0 : ℝ) < (k : ℝ) := lt_trans zero_lt_one hk_gt1
      have hlogk : 0 < Real.log (k : ℝ) := Real.log_pos hk_gt1
      have hpow : (((A / c) * Real.log (k : ℝ)) ^ (1 / κ)) ^ κ = (A / c) * Real.log (k : ℝ) := by
        rw [← Real.rpow_mul (by positivity), one_div_mul_cancel (ne_of_gt hκ), Real.rpow_one]
      rw [hpow]
      have hc_cancel : -(c * ((A / c) * Real.log (k : ℝ))) = Real.log (k : ℝ) * (-A) := by
        field_simp [ne_of_gt hc]
      rw [hc_cancel, Real.rpow_def_of_pos hk_pos]
    · -- Induction on N ≥ 1 using single-step FTC inequality k^(-A) ≤ ((k-1)^(1-A) - k^(1-A))/(A-1)
      have hstep : ∀ k : ℕ, 2 ≤ k →
          (k : ℝ) ^ (-A) ≤ (((k - 1 : ℕ) : ℝ) ^ (1 - A) - (k : ℝ) ^ (1 - A)) / (A - 1) := by
        intro k hk2
        have hk1_pos : (0 : ℝ) < ((k - 1 : ℕ) : ℝ) := by exact_mod_cast (by omega : 0 < k - 1)
        have hcast : ((k - 1 : ℕ) : ℝ) + 1 = (k : ℝ) := by
          have : (k - 1) + 1 = k := by omega
          exact_mod_cast this
        have hle : ((k - 1 : ℕ) : ℝ) ≤ (k : ℝ) := by linarith only [hcast]
        let g : ℝ → ℝ := fun x =>
          (((k - 1 : ℕ) : ℝ) ^ (1 - A) - x ^ (1 - A)) / (A - 1) -
            (x - ((k - 1 : ℕ) : ℝ)) * (k : ℝ) ^ (-A)
        have hcont_pow : ContinuousOn (fun x : ℝ => x ^ (-A))
            (Set.Icc ((k - 1 : ℕ) : ℝ) (k : ℝ)) := fun x hx =>
          (Real.continuousAt_rpow_const x (-A)
            (Or.inl (ne_of_gt (lt_of_lt_of_le hk1_pos hx.1)))).continuousWithinAt
        have hg := nonneg_of_hasDerivAt_nonneg (f := g)
          (f' := fun x => x ^ (-A) - (k : ℝ) ^ (-A)) hle
          (by dsimp only [g]; simp)
          (fun x hx => by
            rw [Set.uIcc_of_le hle] at hx
            have hxpos : 0 < x := lt_of_lt_of_le hk1_pos hx.1
            have hd1 : HasDerivAt (fun t : ℝ => (((k - 1 : ℕ) : ℝ) ^ (1 - A) - t ^ (1 - A)) / (A - 1))
                (x ^ (-A)) x := by
              have h := ((F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_rpow_const_pos
                (p := 1 - A) hxpos).const_sub (((k - 1 : ℕ) : ℝ) ^ (1 - A))).div_const (A - 1)
              refine h.congr_deriv ?_
              have hexp : 1 - A - 1 = -A := by ring
              rw [hexp]; field_simp [hA1_ne]; ring
            have hd2 : HasDerivAt (fun t : ℝ => (t - ((k - 1 : ℕ) : ℝ)) * (k : ℝ) ^ (-A))
                ((k : ℝ) ^ (-A)) x := by
              have h := ((hasDerivAt_id' x).sub_const (((k - 1 : ℕ) : ℝ))).mul_const ((k : ℝ) ^ (-A))
              refine h.congr_deriv ?_; ring
            exact hd1.sub hd2)
          (hcont_pow.sub continuousOn_const)
          (fun x hx => by
            have hxpos : 0 < x := lt_of_lt_of_le hk1_pos hx.1
            have hle_pow : (k : ℝ) ^ (-A) ≤ x ^ (-A) :=
              Real.rpow_le_rpow_of_nonpos hxpos hx.2 (by linarith only [hA])
            linarith only [hle_pow])
        dsimp only [g] at hg
        have hsub1 : (k : ℝ) - ((k - 1 : ℕ) : ℝ) = 1 := by linarith only [hcast]
        rw [hsub1, one_mul] at hg
        linarith only [hg]
      -- Induction for N ≥ 1
      have hind : ∀ n : ℕ, 1 ≤ n →
          (∑ k ∈ Finset.Icc 2 n, (k : ℝ) ^ (-A)) ≤ (1 - (n : ℝ) ^ (1 - A)) / (A - 1) := by
        intro n hn
        induction n with
        | zero => omega
        | succ m ih =>
          by_cases hm : m = 0
          · subst hm
            have hemp : Finset.Icc 2 1 = ∅ := by decide
            rw [hemp, Finset.sum_empty]
            simp
          · have hm1 : 1 ≤ m := by omega
            have hm2 : 2 ≤ m + 1 := by omega
            have hsplit : Finset.Icc 2 (m + 1) = insert (m + 1) (Finset.Icc 2 m) := by
              ext k; simp only [Finset.mem_Icc, Finset.mem_insert]; omega
            have hnotmem : m + 1 ∉ Finset.Icc 2 m := by simp
            rw [hsplit, Finset.sum_insert hnotmem]
            have hih := ih hm1
            have hs := hstep (m + 1) hm2
            have hsub_eq : ((m + 1 - 1 : ℕ) : ℝ) = (m : ℝ) := by simp
            rw [hsub_eq] at hs
            have htel : (1 - (m : ℝ) ^ (1 - A)) / (A - 1) +
                ((m : ℝ) ^ (1 - A) - ((m + 1 : ℕ) : ℝ) ^ (1 - A)) / (A - 1) =
                (1 - ((m + 1 : ℕ) : ℝ) ^ (1 - A)) / (A - 1) := by
              rw [← add_div]; congr 1; ring
            linarith only [hih, hs, htel]
      exact hind N hN1
    · have hNpos : (0 : ℝ) < (N : ℝ) := by exact_mod_cast (by omega : 0 < N)
      have hpow_pos : 0 < (N : ℝ) ^ (1 - A) := Real.rpow_pos_of_pos hNpos _
      exact div_lt_div_of_pos_right (by linarith only [hpow_pos]) hA1

end

end F02NavierStokes.AxisymmetricCapacitySheddingAndOutflowBarriers

