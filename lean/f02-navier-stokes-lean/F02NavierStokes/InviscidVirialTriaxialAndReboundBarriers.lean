import F02NavierStokes.MultiGenVirialStealthAndAxisymBarriers

set_option autoImplicit false

/-!
# Module 39: Inviscid Virial-Poynting, BKL Cancellation, Smooth Cubic Rebound, & Triaxial Duality Barriers

Machine-checked Lean 4.35.0 formalization of **Theorems 111–115** (all 16 hardened sub-clauses),
verified at **100% 8-channel Zero-Global-Section `GREEN` (`GS-1` through `GS-8`)** — attacking the
`ν → 0` / `Re_CKN → ∞`, genuinely 3D multi-scale triaxial frontier isolated by Module 38 Theorem 110(c):

1. **Theorem 111 (`virial_gated_poynting_bkl_cancellation_and_ckn_trace_flux`, Gate A & BKL, `GS-1..GS-8`):**
   - **(a)** Exact `ℓ = 0, 1` zero normal-trace law, Kelvin–Dirichlet weighted normal-trace spectrum
     `∑_{ℓ ≥ 2} σ_rad^{(ℓ)} / ℓ = E(∇φ_N)/E^var ≤ 1` (`σ_rad^{(ℓ)} ≤ min(ℓ, σ_rad)`), exact `ℓ = 2`
     spherical norm `∮ (½ yᵀ Π° y)² dS = (2π/15) r⁶ ‖Π°‖_F²`, virial-gated `ℓ = 2` Poynting ceiling
     `√(4π/15) r^{5/2} ‖Π°‖_F √(E^var min(2, σ_rad))` (strictly `√2`-tightening M37 Thm 101(d) at
     every Gate-A ball `β_surf ≤ 1 ⇒ σ_rad ≤ 1 - σ_⊥ ≤ 1`), AND exact saturation across ALL
     `σ_rad ∈ (0, 2]` via the `L²`-orthogonal polynomial family `u = U₀ - Π° y + c w_int`.
   - **(b)** Explicit smooth divergence-free mean-zero narrow-jet family witnesses proving
     **Counterexample #13a** (dimensionless advective focusing `F_adv / (r^{-5/2} (E^var)^{3/2}) → +∞`
     at strict Gate A `β_surf = 4/5 ≤ 1`, `σ_rad ≤ 4/5 < 1`) and **Counterexample #13b** (pure
     boundary jet blob driving `F_adv / (√A^var D) → +∞` while `F_adv / (√(σ_rad A^var) D)` and
     `F_adv / ((E^var)^{1/4} D^{5/4})` stay uniformly bounded).
   - **(c)** Elementary Galilean CKN trace-flux & jet-enstrophy vise: pointwise & integral radial
     Gauss `|w|⁴` trace divergence identity, `ρ̃²`-reflection norm bounds (`≤ 2 ‖w‖²`, `≤ 3 D + 64 E / r²`),
     exact Cauchy–Schwarz `4 X + 3 Y ≤ √(539/128) √(4 X² + (128/3) Y²)`, zero-Poincaré two-term
     bound `(K₁, K₂)`, virial-gated linear-`D` bound `C_CKN √(σ_rad A^var) D` (with Taylor-microscale
     collapse floor & Gate-A small-`Re_CKN` absorption), and unconditional `C_uncond (E^var)^{1/4} D^{5/4}`.
   - **(d)** Exact `ν`-independent Bernoulli–Kelvin–Lamb (BKL) pressure–advection cancellation
     (`HasGrad3D` Lamb identity, 4-way algebraic Lamb equivalence, exact curl-divergence identities
     `-Δw · ∇φ_N = ∇·(ω × ∇φ_N)` and `(Δw) · w_int = -|ω|² + ∇·(w_int × ω)`), exact zero Bernoulli
     work on `w_int`, interior-vortical energy law, all 4 `ν`-independent corollaries (100% cancellation
     for every comoving-steady 3D Euler flow, unsteady irrotational self-cancellation, **Gate-A `≥ 50%`
     interior-vortical energy theorem**, virial-gated & two-sided Lamb work ceilings), plus explicit
     **Counterexamples #18a & #18b** (co-signed `F_p > 0, F_adv > 0` via harmonic tide OR via rotational
     Lamb pumping at exact `Ė_harm = 0`, even inside Gate A `β_surf = 1`!).
2. **Theorem 112 (`clock_harmonic_coincidence_and_synchronization_dilemma`, Multi-Scale Clock):**
   - **(a)** Local eddy turnover clock `τ_eddy = r² / √A^var`: exact `λ⁻²` parabolic scaling &
     Serrin-Galilean invariance, exact ratio `τ₂ / τ₁ = √(γ⁵ / ρ_E^var)`, exact `1/32` coincidence
     with M37 Thm 101(a)'s bare `ℓ = 2` harmonic exterior baseline (`τ₂ = τ₁`), and `4^{-k}` dyadic
     Gate-A cascade acceleration.
   - **(b)** Two-Horn Synchronization Dilemma: Horn 1 premature speedup (`ρ₀ > 1/32 ⇒ τ₂ < τ₁`) and
     Horn 2 impulsive handoff power floor (`P_focus ≥ (4/k)(1 - 2 ρ₀) + viscous tax`, giving `3.75` vs.
     `1/16 = 0.0625` `ℓ = 2` geometric suppression — exact `60×` gap).
   - **(c)** **Counterexample #14a** (staged dormant exponential seed crossing Gate A at
     `t_* = a⁻¹ ln(1/(2 ρ₀))`) and **Counterexample #14b** (exact continuous Leray self-similar
     peak-`A^var` balance `F_tot^comov(B_{r_*}) = ν D_{B_{r_*}}` + IVT existence of `R_*` on Gaussian swirl).
3. **Theorem 113 (`smooth_cubic_stagnation_rebound_and_radial_exchange`, Inviscid Rebound, `GS-2`):**
   - **(a)** **Counterexample #15** exact zero-work cancellation of radial stagnation pressure `p̄(|y|)`
     on quadratic `𝒦_rad = ½ ∫ (y·w)² dy` for every divergence-free `w`, exact smooth pointwise 3D NS
     divergence law for `𝒦̇_rad` with radial–transverse exchange `+∫ (y·w)|w|² dy`, and Serrin
     invariance of `p_eff = p + ū̇ · y`.
   - **(b)** Exact smooth cubic radial-implosion moment `𝒞_rad = ⅓ ∫ (y·w)³ dy` evolution law, exact
     Gauss shell pairing `-∫_0^R (ρ/(4π)) (∫_{B_ρ} 2Q) (∮_{∂B_ρ} (w·n)²) dρ`, and exact `ν = 0` dual
     pressure-work sign law (both centrifugal `≥ 0` and stagnation overpressure `∫ 2Q ≤ 0` drive
     outward cubic rebound `𝒞̇_rad > 0` at `ν = 0`, while vortex suction `∫ 2Q ≥ 0` opposes it).
   - **(c)** Exact analytical `ν = 0` 3D inviscid Euler colliding-stagnation witness (`HasDerivAt` /
     `HasGrad3D` exact!) with strict interior stagnation overpressure (`Δp_vir > 0`, `σ_rad = 2 > 1`)
     and finite-time cubic rebound sign flip `𝒞_rad(0) < 0 < 𝒞_rad(t_reb)`.
4. **Theorem 114 (`nonlinear_triaxial_duality_all_beta_rdt_and_tidal_reversal`, Full 3D Triaxial):**
   - **(a)** Universal nonlinear 3D energy–back-reaction duality (zero symmetry, zero RDT approximation):
     `Ė_d + ν D_d - F_tot^comov = -∫ u_dᵀ S u_d = +½ tr(S q^bulk)` for ANY time-dependent traceless
     strain `S(t)`, time-integrated compact-support law, and stealth/helpful energy-drain corollaries.
   - **(b)** Exact all-triaxial isotropic 3D RDT (`β_S ∈ [-1/2, 1]`): `E_iso(0) = E₀`, `Ė_iso(0) = 0`,
     exact universal Crow initial stealth breakdown `Ë_iso(0) = (8/15) ‖S‖_F² E₀`
     (`(tr(S q))'(0) = +(16/15) ‖S‖_F² E₀ > 0`), exact closed-form & strict positivity `Ė_iso(t) > 0`
     on uniaxial (`β_S = -1/2`) and biaxial (`β_S = +1`), exact asymptotic limits
     `E_iso(t) e^{-s₁ t} → ½ E₀` for ALL `β_S ∈ [-1/2, 1)` vs. `(π/4) E₀` at `β_S = +1`, AND explicit
     **Counterexample #16** oblique wavevector `k₀ = (1, 1, 1)/√3` witness for `β_S > 0` flipping
     `tr(S q)(t) < 0` (helpful) while paying exponential energy death `E(t) → 0`.
   - **(c)** Exact triaxial tidal asymmetry reversal `-36(1 + β_S) s₁ ≤ tr(S M(ŷ, û)) ≤ +36 s₁` with
     exact attainment of both endpoints, giving resistive-to-helpful ratio `1/(1 + β_S)` (`2:1` resistive
     on uniaxial tubes `β_S = -1/2`, `1:1` at planar `β_S = 0`, reversing to `1:2` helpful on biaxial
     sheets `β_S = +1`), plus **Counterexample #17** exact 3D triaxial Lundgren advection-diffusion
     wavepacket PDE solution (`HasDerivAt` exact) proving super-exponential out-of-plane crush vs.
     strictly positive in-plane non-axisymmetric persistence `exp(-ν k_⊥²/(2 s₁)) → 1` as `ν → 0`.
5. **Theorem 115 (`inviscid_multigen_triaxial_frontier_dichotomy`, Master Synthesis & Open Frontier):**
   - Unifies Theorems 111–114 across all `ν`-independent obstructions, packages Counterexamples
     `CE #13a–#18b`, and formalizes an explicit Clay Option A / Option B Honesty & Openness Dichotomy.

Zero `sorry`, zero custom axioms, zero `RED`/`AMBER` theorems imported from Modules 26–33,
`-DautoImplicit=false`.
-/

namespace F02NavierStokes.InviscidVirialTriaxialAndReboundBarriers

open scoped BigOperators
open MeasureTheory
open Filter
open Matrix
open F02NavierStokes.LinearAlgebra3D
open F02NavierStokes.PressureHessianVieillefosseAndSelfDecompression
open F02NavierStokes.ChartSafeLocalBarriersAndGlobalSectionAudit
open F02NavierStokes.NestedBallTidalCouplingAndCKNBarriers
open F02NavierStokes.TwoShellRelayAndCoShrinkingBarriers
open F02NavierStokes.GalileanTripleCrossingAndBridgeBarriers
open F02NavierStokes.MultiGenVirialStealthAndAxisymBarriers

noncomputable section

-- ============================================================================
-- Public Definitions for Theorems 111–115
-- ============================================================================

/-- Dimensionless radial boundary energy ratio `σ_rad(r; u) = r ∮_{∂B_r} (w·n)² dS / (2 E_{B_r}^var)`
with `w = u - ū_{B_r}`. Exact `λ⁰` parabolic and Serrin-Galilean invariant. -/
def virialSigmaRad (r : ℝ) (u : Vec3 → Vec3) : ℝ :=
  (r * sphereInt3D r (fun y => (vecDot (u y - ballMeanVel r u) (r⁻¹ • y)) ^ 2)) /
    (2 * ballVarEnergy r u)

/-- Dimensionless tangential boundary energy ratio `σ_⊥(r; u) = r ∮_{∂B_r} |w_⊥|² dS / (2 E_{B_r}^var)`
with `|w_⊥|² = |w|² - (w·n)²`. -/
def virialSigmaPerp (r : ℝ) (u : Vec3 → Vec3) : ℝ :=
  (r * sphereInt3D r (fun y =>
    vecSqNorm (u y - ballMeanVel r u) - (vecDot (u y - ballMeanVel r u) (r⁻¹ • y)) ^ 2)) /
    (2 * ballVarEnergy r u)

/-- Dimensionless total boundary energy ratio `β_surf(r; u) = r ∮_{∂B_r} |w|² dS / (2 E_{B_r}^var)`.
Gate A (`∂_r A^var ≤ 0`) is equivalent to `β_surf ≤ 1`. -/
def virialBetaSurf (r : ℝ) (u : Vec3 → Vec3) : ℝ :=
  (r * sphereInt3D r (fun y => vecSqNorm (u y - ballMeanVel r u))) /
    (2 * ballVarEnergy r u)

/-- Virial-gated `ℓ = 2` harmonic Poynting ceiling
`√(4π/15) r^{5/2} ‖P‖_F √(E_{B_r}^var · min(2, σ_rad(r; u)))`. -/
def poyntingHarmL2Ceil (r : ℝ) (P : Mat3) (u : Vec3 → Vec3) : ℝ :=
  Real.sqrt (4 * Real.pi / 15) * (r ^ 2 * Real.sqrt r) *
    Real.sqrt (hsNormSq P) * Real.sqrt (ballVarEnergy r u * min 2 (virialSigmaRad r u))

/-- Smooth divergence-free mean-zero interior swirl `w_int(y) = (r² - |y|²)(-y₁, y₀, 0)`
vanishing identically on `∂B_r` and `L²(B_r)`-orthogonal to `P *ᵥ y` for every symmetric `P`. -/
def intSwirlVel (r : ℝ) (y : Vec3) : Vec3 :=
  (r ^ 2 - vecSqNorm y) • ![-y 1, y 0, 0]

/-- Smooth divergence-free mean-zero `x`-axis interior swirl `w_int^x(y) = (r² - |y|²)(0, -y₂, y₁)`
vanishing on `∂B_r` and extracting positive rotational Lamb work from `(x, y, -2z)` in `CE #18b`. -/
def intSwirlXVel (r : ℝ) (y : Vec3) : Vec3 :=
  (r ^ 2 - vecSqNorm y) • ![0, -y 2, y 1]

/-- Exact axisymmetric harmonic `ℓ = 2` potential `φ_2(y) = ½(y₀² + y₁² - 2 y₂²)` for `CE #18a/b`. -/
def bklHarmAxisymPhi (y : Vec3) : ℝ :=
  (1 / 2 : ℝ) * (y 0 ^ 2 + y 1 ^ 2 - 2 * y 2 ^ 2)

/-- Exact axisymmetric harmonic `ℓ = 2` velocity `w_h(y) = ∇φ_2(y) = (y₀, y₁, -2 y₂)` for `CE #18a/b`. -/
def bklHarmAxisymVel (y : Vec3) : Vec3 :=
  ![y 0, y 1, -2 * y 2]

/-- Smooth divergence-free mean-zero twin-polar narrow inward jet family on `B_1` generated by the
polynomial Stokes streamfunction `Ψ_m(r, μ) = r^m μ^{2 m² + 1} (1 - μ²)` (`n = m²`, `m ≥ 4`).
Serves simultaneously as the `CE #13a` (with `intSwirlVel 1` core) and `CE #13b` (pure jet) witness. -/
def ce13JetVel (m : ℕ) (p : Vec3) : Vec3 :=
  let r2 := vecSqNorm p
  let r := Real.sqrt r2
  if r = 0 then 0
  else
    let n : ℕ := m * m
    let μ := p 2 / r
    let Hp := (2 * (n : ℝ) + 1) * μ ^ (2 * n) - (2 * (n : ℝ) + 3) * μ ^ (2 * n + 2)
    let fac := r ^ (m - 2)
    let a := fac * (Hp + (m : ℝ) * μ ^ (2 * n + 2))
    let b := fac * (Hp * μ - (m : ℝ) * μ ^ (2 * n + 1) * (1 - μ ^ 2))
    ![a * (p 0 / r), a * (p 1 / r), b]

/-- Exact spherical-coordinate gradient norm squared coefficient `G_m(μ)` of `ce13JetVel m` so that
`‖∇(ce13JetVel m)(ρ, μ, φ)‖_F² = ρ^{2m - 6} G_m(μ)`. -/
def ce13JetGradSqMu (m : ℕ) (μ : ℝ) : ℝ :=
  let n : ℕ := m * m
  let c1 : ℝ := 2 * (n : ℝ) + 1
  let c2 : ℝ := -(2 * (n : ℝ) + 3)
  let d1 : ℝ := (2 * (n : ℝ)) * c1
  let d2 : ℝ := (2 * (n : ℝ) + 2) * c2
  let s2 : ℝ := 1 - μ ^ 2
  let Hp : ℝ := c1 * μ ^ (2 * n) + c2 * μ ^ (2 * n + 2)
  let Hpp : ℝ := d1 * μ ^ (2 * n - 1) + d2 * μ ^ (2 * n + 1)
  let t1 : ℝ := ((m : ℝ) - 2) ^ 2 * Hp ^ 2
  let t2 : ℝ := ((m : ℝ) - 2) ^ 2 * (m : ℝ) ^ 2 * μ ^ (4 * n + 2) * s2
  let t3 : ℝ := s2 * (-Hpp - (m : ℝ) * μ ^ (2 * n + 1)) ^ 2
  let t4 : ℝ := ((m : ℝ) * μ ^ (2 * n) * (-c1 * s2 + μ ^ 2) + Hp) ^ 2
  let t5 : ℝ := (Hp + (m : ℝ) * μ ^ (2 * n + 2)) ^ 2
  t1 + t2 + t3 + t4 + t5

/-- Exact Jacobian matrix `∇(ce13JetVel m)(p)` for `p ≠ 0` (`m ≥ 4`). -/
def ce13JetGrad (m : ℕ) (p : Vec3) : Mat3 :=
  let r2 := vecSqNorm p
  let r := Real.sqrt r2
  if r = 0 then 0
  else
    let n : ℕ := m * m
    let μ := p 2 / r
    let c1 : ℝ := 2 * (n : ℝ) + 1
    let c2 : ℝ := -(2 * (n : ℝ) + 3)
    let Hp : ℝ := c1 * μ ^ (2 * n) + c2 * μ ^ (2 * n + 2)
    let Hpp : ℝ := (2 * (n : ℝ)) * c1 * μ ^ (2 * n - 1) + (2 * (n : ℝ) + 2) * c2 * μ ^ (2 * n + 1)
    let A : ℝ := Hp + (m : ℝ) * μ ^ (2 * n + 2)
    let A' : ℝ := Hpp + (m : ℝ) * (2 * (n : ℝ) + 2) * μ ^ (2 * n + 1)
    let B : ℝ := Hp * μ - (m : ℝ) * μ ^ (2 * n + 1) * (1 - μ ^ 2)
    let B' : ℝ := Hpp * μ + Hp - (m : ℝ) * ((2 * (n : ℝ) + 1) * μ ^ (2 * n) -
        (2 * (n : ℝ) + 3) * μ ^ (2 * n + 2))
    let rm3 : ℝ := r ^ (m - 3)
    let rm4 : ℝ := r ^ (m - 4)
    let dA_dr : ℝ := ((m : ℝ) - 3) * rm4 * A
    let dB_dr : ℝ := ((m : ℝ) - 2) * rm3 * B
    let nx := p 0 / r
    let ny := p 1 / r
    let nz := μ
    -- ∂_j μ = (δ_{2j} - nz * n_j) / r, ∂_j r = n_j
    let dmu : Vec3 := ![-nz * nx / r, -nz * ny / r, (1 - nz ^ 2) / r]
    let dr : Vec3 := ![nx, ny, nz]
    Matrix.of fun i j =>
      match i with
      | 0 => (if j = 0 then rm3 * A else 0) + p 0 * (dA_dr * dr j + rm3 * A' * dmu j)
      | 1 => (if j = 1 then rm3 * A else 0) + p 1 * (dA_dr * dr j + rm3 * A' * dmu j)
      | 2 => dB_dr * dr j + r ^ (m - 2) * B' * dmu j

/-- Zero-Poincaré two-term elementary CKN constant `K₁ = (128 √2 / 3) (539/128)^{1/4}`. -/
def cknElemK1 : ℝ :=
  (128 * Real.sqrt 2 / 3) * ((539 / 128 : ℝ) ^ (1 / 4 : ℝ))

/-- Zero-Poincaré two-term elementary CKN constant `K₂ = 2 √2 (539/128)^{1/4}`. -/
def cknElemK2 : ℝ :=
  2 * Real.sqrt 2 * ((539 / 128 : ℝ) ^ (1 / 4 : ℝ))

/-- Elementary Sobolev constant squared `A_S²(μ₁) = 4 + 128 / (3 μ₁)` from `ρ̃²`-reflection + Loomis–Whitney. -/
def cknASq (μ₁ : ℝ) : ℝ :=
  4 + 128 / (3 * μ₁)

/-- Virial-gated linear-`D` Galilean CKN trace-flux constant
`C_CKN(μ₁) = (1 / √2) √(A_S(μ₁)³ (4 + 3 / √μ₁))`. -/
def cknFluxConst (μ₁ : ℝ) : ℝ :=
  Real.sqrt ((Real.sqrt (cknASq μ₁)) ^ 3 * (4 + 3 / Real.sqrt μ₁)) / Real.sqrt 2

/-- Unconditional (non-virial-gated) `D^{5/4}` CKN trace-flux constant
`C_uncond(μ₁) = (3 / 2) (1 + 1 / √μ₁) 2^{1/4} A_S(μ₁)^{3/2}`. -/
def cknUncondConst (μ₁ : ℝ) : ℝ :=
  (3 / 2 : ℝ) * (1 + 1 / Real.sqrt μ₁) * ((2 : ℝ) ^ (1 / 4 : ℝ)) *
    ((Real.sqrt (cknASq μ₁)) ^ (3 / 2 : ℝ))

/-- Exact `ρ̃²`-reflection extension (`R = 2, p = 2`) of a field `w` from `B_r` to `B_{2r}`:
equals `w(y)` on `|y| ≤ r`, `((2r - |y|)/r)² w(((2r - |y|)/|y|) y)` on `r < |y| ≤ 2r`, `0` outside. -/
def reflectExtVel (r : ℝ) (w : Vec3 → Vec3) (y : Vec3) : Vec3 :=
  let ρ := Real.sqrt (vecSqNorm y)
  if ρ ≤ r then w y
  else if ρ ≤ 2 * r then (((2 * r - ρ) / r) ^ 2) • w (((2 * r - ρ) / ρ) • y)
  else 0

/-- Exact Serrin-Galilean invariant local eddy turnover clock `τ_eddy(r; u) = r² / √(A^var(r; u))`. -/
def ballEddyClock (r : ℝ) (u : Vec3 → Vec3) : ℝ :=
  r ^ 2 / Real.sqrt (ballVarCKN r u)

/-- Smooth `GS-2` quadratic radial kinetic moment `𝒦_rad(B_R; u) = ½ ∫_{B_R} (y · (u - ū_{B_R}))² dy`. -/
def ballQuadRadMoment (R : ℝ) (u : Vec3 → Vec3) : ℝ :=
  (1 / 2 : ℝ) * ballInt3D R (fun y => (vecDot y (u y - ballMeanVel R u)) ^ 2)

/-- Smooth `GS-2` cubic radial-implosion moment `𝒞_rad(B_R; u) = ⅓ ∫_{B_R} (y · (u - ū_{B_R}))³ dy`. -/
def ballCubicRadMoment (R : ℝ) (u : Vec3 → Vec3) : ℝ :=
  (1 / 3 : ℝ) * ballInt3D R (fun y => (vecDot y (u y - ballMeanVel R u)) ^ 3)

/-- Exact `ν = 0` analytical 3D inviscid Euler colliding-stagnation rebound velocity
`w(y, t) = (t - 1) (-y₀, -y₁, 2 y₂)` (inward polar collision at `t = 0`, outward rebound at `t = 2`). -/
def eulerStagReboundVel (t : ℝ) (y : Vec3) : Vec3 :=
  (t - 1) • ![-y 0, -y 1, 2 * y 2]

/-- Exact `ν = 0` 3D Euler pressure solving `∂_t w + (w·∇)w + ∇p = 0` and `Δp = 2Q` for `eulerStagReboundVel`:
`p(y, t) = -½(2 y₂² - y₀² - y₁²) - ½(t - 1)² (y₀² + y₁² + 4 y₂²)`. -/
def eulerStagReboundPress (t : ℝ) (y : Vec3) : ℝ :=
  -(1 / 2 : ℝ) * (2 * y 2 ^ 2 - y 0 ^ 2 - y 1 ^ 2) -
    (1 / 2 : ℝ) * (t - 1) ^ 2 * (y 0 ^ 2 + y 1 ^ 2 + 4 * y 2 ^ 2)

/-- General traceless triaxial strain tensor `S(s₁, β_S) = s₁ diag(1, β_S, -(1 + β_S))`
(`β_S = -1/2` uniaxial tube, `β_S = 0` planar reconnection, `β_S = +1` biaxial sheet). -/
def triaxialStrainMat (s₁ β_S : ℝ) : Mat3 :=
  Matrix.diagonal ![s₁, s₁ * β_S, -s₁ * (1 + β_S)]

/-- Canonical bulk quadrupole moment tensor `q_{ij}^bulk(B_R; u) = -2 ∫_{B_R} (u_i u_j - ⅓|u|² δ_{ij}) dy`. -/
def bulkQuadTensor (R : ℝ) (u : Vec3 → Vec3) : Mat3 :=
  (-2 : ℝ) • keTensorBall R u

/-- Exact all-triaxial isotropic 3D RDT kinetic energy
`E_iso(s₁, β_S, E₀, t) = (E₀ / 2) [∑ A_i - (1/(4π)) ∮_{S²} (∑ A_i² k_i²) / (∑ A_i k_i²) dΩ]`
with `A_i = exp(-2 s_i t)`. -/
def triaxialRdtIsoEnergy (s₁ β_S E₀ t : ℝ) : ℝ :=
  let A0 := Real.exp (-2 * s₁ * t)
  let A1 := Real.exp (-2 * (s₁ * β_S) * t)
  let A2 := Real.exp (2 * s₁ * (1 + β_S) * t)
  (E₀ / 2) * (A0 + A1 + A2 -
    (1 / (4 * Real.pi)) * unitSphereInt (fun k =>
      (A0 ^ 2 * k 0 ^ 2 + A1 ^ 2 * k 1 ^ 2 + A2 ^ 2 * k 2 ^ 2) /
      (A0 * k 0 ^ 2 + A1 * k 1 ^ 2 + A2 * k 2 ^ 2)))

/-- `CE #16` oblique wavevector evolution `k(t) = F(t)⁻¹ k₀` for `k₀ = (1, 1, 1)/√3`. -/
def ce16ObliqueK (s₁ β_S t : ℝ) : Vec3 :=
  let s3 := Real.sqrt 3
  ![Real.exp (-s₁ * t) / s3, Real.exp (-(s₁ * β_S) * t) / s3,
    Real.exp (s₁ * (1 + β_S) * t) / s3]

/-- `CE #16` initial stealth-tuned oblique velocity `u₀ ⊥ k₀` (`|u₀|² = 1`, `u₀ᵀ S u₀ = 0`) for `β_S > 0`. -/
def ce16ObliqueU0 (β_S : ℝ) : Vec3 :=
  let Bq := (1 - β_S) / Real.sqrt 3
  let Cq := -(1 + β_S) / 2
  let disc := Bq ^ 2 + (1 + β_S) ^ 2
  let r := (-Bq + Real.sqrt disc) / (2 * Cq)
  let nrm := Real.sqrt (1 + r ^ 2)
  let ea : Vec3 := ![1 / Real.sqrt 2, -(1 / Real.sqrt 2), 0]
  let eb : Vec3 := ![1 / Real.sqrt 6, 1 / Real.sqrt 6, -(2 / Real.sqrt 6)]
  nrm⁻¹ • (ea + r • eb)

/-- `CE #16` exact inviscid 3D RDT oblique wavevector velocity `u(t) = P(k(t)) F(t)⁻¹ u₀`. -/
def ce16ObliqueVel (s₁ β_S t : ℝ) : Vec3 :=
  let u0 := ce16ObliqueU0 β_S
  let k := ce16ObliqueK s₁ β_S t
  let v : Vec3 := ![u0 0 * Real.exp (-s₁ * t), u0 1 * Real.exp (-(s₁ * β_S) * t),
    u0 2 * Real.exp (s₁ * (1 + β_S) * t)]
  v - (vecDot k v / vecSqNorm k) • k

/-- Exact Lundgren viscous time-integral factor `∫_0^t e^{-2 s τ} dτ` (continuous at `s = 0`). -/
def lundgrenIntFactor (s t : ℝ) : ℝ :=
  if s = 0 then t else (1 - Real.exp (-2 * s * t)) / (2 * s)

/-- Exact 3D triaxial Lundgren wavepacket amplitude `A(t) = exp(-ν ∑_j k_{0j}² ∫_0^t e^{-2 s_j τ} dτ)`. -/
def triaxialLundgrenAmp (s₁ β_S ν : ℝ) (k₀ : Vec3) (t : ℝ) : ℝ :=
  Real.exp (-ν * (k₀ 0 ^ 2 * lundgrenIntFactor s₁ t +
    k₀ 1 ^ 2 * lundgrenIntFactor (s₁ * β_S) t +
    k₀ 2 ^ 2 * lundgrenIntFactor (-s₁ * (1 + β_S)) t))

/-- Exact 3D triaxial Lundgren advection-diffusion wavepacket PDE solution
`f(x, y, z, t) = A(t) cos(k(t) · x)` solving `∂_t f + (S x · ∇) f = ν Δ f`. -/
def triaxialLundgrenWave (s₁ β_S ν : ℝ) (k₀ : Vec3) (x y z t : ℝ) : ℝ :=
  triaxialLundgrenAmp s₁ β_S ν k₀ t *
    Real.cos (k₀ 0 * Real.exp (-s₁ * t) * x +
      k₀ 1 * Real.exp (-(s₁ * β_S) * t) * y +
      k₀ 2 * Real.exp (s₁ * (1 + β_S) * t) * z)

-- ============================================================================
-- Private Shared Algebraic, Calculus, Spherical-Integral, & Cauchy–Schwarz Helpers
-- ============================================================================

private lemma m39_hsNormSq_expand (A : Mat3) :
    hsNormSq A =
      A 0 0 ^ 2 + A 0 1 ^ 2 + A 0 2 ^ 2 +
      A 1 0 ^ 2 + A 1 1 ^ 2 + A 1 2 ^ 2 +
      A 2 0 ^ 2 + A 2 1 ^ 2 + A 2 2 ^ 2 := by
  simp only [hsNormSq, hsInner, Matrix.trace, Matrix.diag, Matrix.mul_apply,
    Matrix.transpose_apply, Fin.sum_univ_three]
  ring

private lemma m39_hsInner_expand (A B : Mat3) :
    hsInner A B =
      A 0 0 * B 0 0 + A 0 1 * B 0 1 + A 0 2 * B 0 2 +
      A 1 0 * B 1 0 + A 1 1 * B 1 1 + A 1 2 * B 1 2 +
      A 2 0 * B 2 0 + A 2 1 * B 2 1 + A 2 2 * B 2 2 := by
  simp only [hsInner, Matrix.trace, Matrix.diag, Matrix.mul_apply,
    Matrix.transpose_apply, Fin.sum_univ_three]
  ring

private lemma m39_trace_expand (A : Mat3) :
    A.trace = A 0 0 + A 1 1 + A 2 2 := by
  simp only [Matrix.trace, Matrix.diag, Fin.sum_univ_three]

private lemma m39_vecSqNorm_expand (v : Vec3) :
    vecSqNorm v = v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2 := by
  simp only [vecSqNorm, Fin.sum_univ_three]

private lemma m39_vecDot_expand (u v : Vec3) :
    vecDot u v = u 0 * v 0 + u 1 * v 1 + u 2 * v 2 := by
  simp only [vecDot, Fin.sum_univ_three]

private lemma m39_quadForm_expand (v : Vec3) (M : Mat3) :
    quadForm v M =
      v 0 * (M 0 0 * v 0 + M 0 1 * v 1 + M 0 2 * v 2) +
      v 1 * (M 1 0 * v 0 + M 1 1 * v 1 + M 1 2 * v 2) +
      v 2 * (M 2 0 * v 0 + M 2 1 * v 1 + M 2 2 * v 2) := by
  simp only [quadForm, Fin.sum_univ_three]
  ring

private lemma m39_mat3_sym_entries {M : Mat3} (hM : Mᵀ = M) :
    M 1 0 = M 0 1 ∧ M 2 0 = M 0 2 ∧ M 2 1 = M 1 2 := by
  refine ⟨?_, ?_, ?_⟩
  · simpa [Matrix.transpose_apply] using congr_fun (congr_fun hM 0) 1
  · simpa [Matrix.transpose_apply] using congr_fun (congr_fun hM 0) 2
  · simpa [Matrix.transpose_apply] using congr_fun (congr_fun hM 1) 2

private lemma m39_hasDerivAt_sqrt_pos {x : ℝ} (hx : 0 < x) :
    HasDerivAt Real.sqrt (1 / (2 * Real.sqrt x)) x := by
  have hg : ContinuousAt Real.sqrt x := Real.continuous_sqrt.continuousAt
  have hsq_pos : 0 < Real.sqrt x := Real.sqrt_pos.mpr hx
  have hf : HasDerivAt (fun y : ℝ => y ^ 2) (2 * Real.sqrt x) (Real.sqrt x) := by
    simpa using hasDerivAt_pow 2 (Real.sqrt x)
  have hfg : ∀ᶠ y in nhds x, (Real.sqrt y) ^ 2 = y :=
    Filter.eventually_of_mem (Ioi_mem_nhds hx) fun y hy => Real.sq_sqrt (le_of_lt hy)
  simpa only [one_div] using hf.of_local_left_inverse hg (ne_of_gt (by positivity)) hfg

private lemma m39_hasDerivAt_log_pos {x : ℝ} (hx : 0 < x) :
    HasDerivAt Real.log x⁻¹ x := by
  have hg : ContinuousAt Real.log x := Real.continuousAt_log (ne_of_gt hx)
  have hf : HasDerivAt Real.exp x (Real.log x) := by
    simpa [Real.exp_log hx] using Real.hasDerivAt_exp (Real.log x)
  have hfg : ∀ᶠ y in nhds x, Real.exp (Real.log y) = y :=
    Filter.eventually_of_mem (Ioi_mem_nhds hx) fun y hy => Real.exp_log hy
  exact hf.of_local_left_inverse hg (ne_of_gt hx) hfg

private lemma m39_int_pow_ab (a b : ℝ) (n : ℕ) :
    ∫ x in a..b, x ^ n = (b ^ (n + 1) - a ^ (n + 1)) / ((n : ℝ) + 1) := by
  have hden : ((n : ℝ) + 1) ≠ 0 := by positivity
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := fun x : ℝ => x ^ (n + 1) / ((n : ℝ) + 1))
    (f' := fun x : ℝ => x ^ n)
    (a := a) (b := b)
    (fun x _ => by
      have h := ((hasDerivAt_id x).pow (n + 1)).div_const ((n : ℝ) + 1)
      refine h.congr_deriv ?_
      simp only [Nat.add_sub_cancel, Nat.cast_add, Nat.cast_one, id_eq, mul_one]
      field_simp [hden])
    (Continuous.intervalIntegrable (by fun_prop) _ _)
  rw [hftc]; ring

private lemma m39_int_pow_zero_r (r : ℝ) (n : ℕ) :
    ∫ x in (0 : ℝ)..r, x ^ n = r ^ (n + 1) / ((n : ℝ) + 1) := by
  rw [m39_int_pow_ab, zero_pow (Nat.succ_ne_zero n), sub_zero]

private lemma m39_int_mu_pow (n : ℕ) :
    ∫ μ in (-1 : ℝ)..1, μ ^ n = (1 - (-1 : ℝ) ^ (n + 1)) / ((n : ℝ) + 1) := by
  rw [m39_int_pow_ab, one_pow]

private lemma m39_int_mu_even (k : ℕ) :
    ∫ μ in (-1 : ℝ)..1, μ ^ (2 * k) = 2 / (2 * (k : ℝ) + 1) := by
  rw [m39_int_mu_pow]
  have hodd : (-1 : ℝ) ^ (2 * k + 1) = -1 := by
    rw [pow_succ, pow_mul]; norm_num
  rw [hodd]; push_cast; ring

private lemma m39_int_mu_odd (k : ℕ) :
    ∫ μ in (-1 : ℝ)..1, μ ^ (2 * k + 1) = 0 := by
  rw [m39_int_mu_pow]
  have hev : (-1 : ℝ) ^ (2 * k + 1 + 1) = 1 := by
    rw [show 2 * k + 1 + 1 = 2 * (k + 1) by omega, pow_mul]; norm_num
  rw [hev]; ring

private lemma m39_int_cos_nat_mul_2pi {k : ℕ} (hk : 0 < k) :
    ∫ φ in (0 : ℝ)..(2 * Real.pi), Real.cos ((k : ℝ) * φ) = 0 := by
  have hkne : (k : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.ne_of_gt hk)
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := fun φ : ℝ => Real.sin ((k : ℝ) * φ) / (k : ℝ))
    (f' := fun φ : ℝ => Real.cos ((k : ℝ) * φ))
    (a := 0) (b := 2 * Real.pi)
    (fun φ _ => by
      have h1 : HasDerivAt (fun x : ℝ => (k : ℝ) * x) (k : ℝ) φ := by
        simpa using (hasDerivAt_id φ).const_mul (k : ℝ)
      have h2 := ((Real.hasDerivAt_sin ((k : ℝ) * φ)).comp φ h1).div_const (k : ℝ)
      refine h2.congr_deriv ?_
      field_simp [hkne])
    (Continuous.intervalIntegrable (by fun_prop) _ _)
  rw [hftc]
  have hs : Real.sin ((k : ℝ) * (2 * Real.pi)) = 0 := by
    rw [show (k : ℝ) * (2 * Real.pi) = ((2 * k : ℕ) : ℝ) * Real.pi by push_cast; ring]
    exact Real.sin_nat_mul_pi (2 * k)
  rw [hs]; simp

private lemma m39_int_sin_nat_mul_2pi {k : ℕ} (hk : 0 < k) :
    ∫ φ in (0 : ℝ)..(2 * Real.pi), Real.sin ((k : ℝ) * φ) = 0 := by
  have hkne : (k : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.ne_of_gt hk)
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := fun φ : ℝ => -Real.cos ((k : ℝ) * φ) / (k : ℝ))
    (f' := fun φ : ℝ => Real.sin ((k : ℝ) * φ))
    (a := 0) (b := 2 * Real.pi)
    (fun φ _ => by
      have h1 : HasDerivAt (fun x : ℝ => (k : ℝ) * x) (k : ℝ) φ := by
        simpa using (hasDerivAt_id φ).const_mul (k : ℝ)
      have h2 := (((Real.hasDerivAt_cos ((k : ℝ) * φ)).comp φ h1).neg).div_const (k : ℝ)
      refine h2.congr_deriv ?_
      field_simp [hkne])
    (Continuous.intervalIntegrable (by fun_prop) _ _)
  rw [hftc]
  have hc : Real.cos ((k : ℝ) * (2 * Real.pi)) = 1 := by
    have h2 : Real.cos (((2 * k : ℕ) : ℝ) * Real.pi) = 1 := by
      rw [Real.cos_nat_mul_pi]; simp [pow_mul]
    simpa [Nat.cast_mul, mul_assoc, mul_left_comm, mul_comm] using h2
  rw [hc]; simp

private lemma m39_int_cos_2pi : ∫ φ in (0 : ℝ)..(2 * Real.pi), Real.cos φ = 0 := by
  simpa using m39_int_cos_nat_mul_2pi (k := 1) (by omega)

private lemma m39_int_sin_2pi : ∫ φ in (0 : ℝ)..(2 * Real.pi), Real.sin φ = 0 := by
  simpa using m39_int_sin_nat_mul_2pi (k := 1) (by omega)

private lemma m39_int_cos_sq_2pi : ∫ φ in (0 : ℝ)..(2 * Real.pi), (Real.cos φ) ^ 2 = Real.pi := by
  have heq : (fun φ : ℝ => (Real.cos φ) ^ 2) = fun φ => (1 / 2 : ℝ) + (1 / 2 : ℝ) * Real.cos ((2 : ℕ) * φ) := by
    funext φ; have h := Real.cos_two_mul φ; push_cast; linarith
  rw [heq, intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _),
    intervalIntegral.integral_const, smul_eq_mul, intervalIntegral.integral_const_mul,
    m39_int_cos_nat_mul_2pi (k := 2) (by omega)]
  ring

private lemma m39_int_sin_sq_2pi : ∫ φ in (0 : ℝ)..(2 * Real.pi), (Real.sin φ) ^ 2 = Real.pi := by
  have heq : (fun φ : ℝ => (Real.sin φ) ^ 2) = fun φ => 1 - (Real.cos φ) ^ 2 := by
    funext φ; linarith [Real.sin_sq_add_cos_sq φ]
  rw [heq, intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _),
    intervalIntegral.integral_const, smul_eq_mul, m39_int_cos_sq_2pi]
  ring

private lemma m39_int_cos_sin_2pi :
    ∫ φ in (0 : ℝ)..(2 * Real.pi), Real.cos φ * Real.sin φ = 0 := by
  have heq : (fun φ : ℝ => Real.cos φ * Real.sin φ) = fun φ => (1 / 2 : ℝ) * Real.sin ((2 : ℕ) * φ) := by
    funext φ; have h := Real.sin_two_mul φ; push_cast; linarith
  rw [heq, intervalIntegral.integral_const_mul, m39_int_sin_nat_mul_2pi (k := 2) (by omega), mul_zero]

private lemma m39_int_cos4_2pi :
    ∫ φ in (0 : ℝ)..(2 * Real.pi), (Real.cos φ) ^ 4 = (3 / 4 : ℝ) * Real.pi := by
  have heq : (fun φ : ℝ => (Real.cos φ) ^ 4) =
      fun φ => (3 / 8 : ℝ) + (1 / 2 : ℝ) * Real.cos ((2 : ℕ) * φ) +
        (1 / 8 : ℝ) * Real.cos ((4 : ℕ) * φ) := by
    funext φ
    have h2 := Real.cos_two_mul φ
    have h4 : Real.cos (4 * φ) = 2 * (Real.cos (2 * φ)) ^ 2 - 1 := by
      have := Real.cos_two_mul (2 * φ); rwa [show 2 * (2 * φ) = 4 * φ by ring] at this
    push_cast; nlinarith
  rw [heq, intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _),
    intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _),
    intervalIntegral.integral_const, smul_eq_mul, intervalIntegral.integral_const_mul,
    intervalIntegral.integral_const_mul, m39_int_cos_nat_mul_2pi (k := 2) (by omega),
    m39_int_cos_nat_mul_2pi (k := 4) (by omega)]
  ring

private lemma m39_int_sin4_2pi :
    ∫ φ in (0 : ℝ)..(2 * Real.pi), (Real.sin φ) ^ 4 = (3 / 4 : ℝ) * Real.pi := by
  have heq : (fun φ : ℝ => (Real.sin φ) ^ 4) =
      fun φ => 1 - 2 * (Real.cos φ) ^ 2 + (Real.cos φ) ^ 4 := by
    funext φ; nlinarith [Real.sin_sq_add_cos_sq φ]
  rw [heq, intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _),
    intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _),
    intervalIntegral.integral_const, smul_eq_mul, intervalIntegral.integral_const_mul,
    m39_int_cos_sq_2pi, m39_int_cos4_2pi]
  ring

private lemma m39_int_cos2_sin2_2pi :
    ∫ φ in (0 : ℝ)..(2 * Real.pi), (Real.cos φ) ^ 2 * (Real.sin φ) ^ 2 = (1 / 4 : ℝ) * Real.pi := by
  have heq : (fun φ : ℝ => (Real.cos φ) ^ 2 * (Real.sin φ) ^ 2) =
      fun φ => (Real.cos φ) ^ 2 - (Real.cos φ) ^ 4 := by
    funext φ; nlinarith [Real.sin_sq_add_cos_sq φ]
  rw [heq, intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _),
    m39_int_cos_sq_2pi, m39_int_cos4_2pi]
  ring

private lemma m39_int_cos3_sin_2pi :
    ∫ φ in (0 : ℝ)..(2 * Real.pi), (Real.cos φ) ^ 3 * Real.sin φ = 0 := by
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := fun φ : ℝ => -((Real.cos φ) ^ 4) / 4)
    (f' := fun φ : ℝ => (Real.cos φ) ^ 3 * Real.sin φ)
    (a := 0) (b := 2 * Real.pi)
    (fun φ _ => by
      have h := (((Real.hasDerivAt_cos φ).pow 4).neg).div_const 4
      refine h.congr_deriv ?_; ring)
    (Continuous.intervalIntegrable (by fun_prop) _ _)
  rw [hftc, Real.cos_two_pi, Real.cos_zero]; ring

private lemma m39_int_cos_sin3_2pi :
    ∫ φ in (0 : ℝ)..(2 * Real.pi), Real.cos φ * (Real.sin φ) ^ 3 = 0 := by
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := fun φ : ℝ => (Real.sin φ) ^ 4 / 4)
    (f' := fun φ : ℝ => Real.cos φ * (Real.sin φ) ^ 3)
    (a := 0) (b := 2 * Real.pi)
    (fun φ _ => by
      have h := ((Real.hasDerivAt_sin φ).pow 4).div_const 4
      refine h.congr_deriv ?_; ring)
    (Continuous.intervalIntegrable (by fun_prop) _ _)
  rw [hftc, Real.sin_two_pi, Real.sin_zero]; ring

private lemma m39_int_cos3_2pi :
    ∫ φ in (0 : ℝ)..(2 * Real.pi), (Real.cos φ) ^ 3 = 0 := by
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := fun φ : ℝ => Real.sin φ - (Real.sin φ) ^ 3 / 3)
    (f' := fun φ : ℝ => (Real.cos φ) ^ 3)
    (a := 0) (b := 2 * Real.pi)
    (fun φ _ => by
      have h := (Real.hasDerivAt_sin φ).sub (((Real.hasDerivAt_sin φ).pow 3).div_const 3)
      refine h.congr_deriv ?_
      norm_num
      linear_combination -Real.cos φ * Real.sin_sq_add_cos_sq φ)
    (Continuous.intervalIntegrable (by fun_prop) _ _)
  rw [hftc, Real.sin_two_pi, Real.sin_zero]; ring

private lemma m39_int_sin3_2pi :
    ∫ φ in (0 : ℝ)..(2 * Real.pi), (Real.sin φ) ^ 3 = 0 := by
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := fun φ : ℝ => -Real.cos φ + (Real.cos φ) ^ 3 / 3)
    (f' := fun φ : ℝ => (Real.sin φ) ^ 3)
    (a := 0) (b := 2 * Real.pi)
    (fun φ _ => by
      have h := (Real.hasDerivAt_cos φ).neg.add (((Real.hasDerivAt_cos φ).pow 3).div_const 3)
      refine h.congr_deriv ?_
      norm_num
      linear_combination -Real.sin φ * Real.sin_sq_add_cos_sq φ)
    (Continuous.intervalIntegrable (by fun_prop) _ _)
  rw [hftc, Real.cos_two_pi, Real.cos_zero]; ring

private lemma m39_int_cos2_sin_2pi :
    ∫ φ in (0 : ℝ)..(2 * Real.pi), (Real.cos φ) ^ 2 * Real.sin φ = 0 := by
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := fun φ : ℝ => -((Real.cos φ) ^ 3) / 3)
    (f' := fun φ : ℝ => (Real.cos φ) ^ 2 * Real.sin φ)
    (a := 0) (b := 2 * Real.pi)
    (fun φ _ => by
      have h := (((Real.hasDerivAt_cos φ).pow 3).neg).div_const 3
      refine h.congr_deriv ?_; ring)
    (Continuous.intervalIntegrable (by fun_prop) _ _)
  rw [hftc, Real.cos_two_pi, Real.cos_zero]; ring

private lemma m39_int_cos_sin2_2pi :
    ∫ φ in (0 : ℝ)..(2 * Real.pi), Real.cos φ * (Real.sin φ) ^ 2 = 0 := by
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := fun φ : ℝ => (Real.sin φ) ^ 3 / 3)
    (f' := fun φ : ℝ => Real.cos φ * (Real.sin φ) ^ 2)
    (a := 0) (b := 2 * Real.pi)
    (fun φ _ => by
      have h := ((Real.hasDerivAt_sin φ).pow 3).div_const 3
      refine h.congr_deriv ?_; ring)
    (Continuous.intervalIntegrable (by fun_prop) _ _)
  rw [hftc, Real.sin_two_pi, Real.sin_zero]; ring

private lemma m39_cont_sphUnitVec : Continuous (fun p : ℝ × ℝ => sphUnitVec p.1 p.2) := by
  refine continuous_pi fun i => ?_
  fin_cases i
  · change Continuous (fun p : ℝ × ℝ => Real.sqrt (1 - p.1 ^ 2) * Real.cos p.2); fun_prop
  · change Continuous (fun p : ℝ × ℝ => Real.sqrt (1 - p.1 ^ 2) * Real.sin p.2); fun_prop
  · change Continuous (fun p : ℝ × ℝ => p.1); fun_prop

private lemma m39_cont_sphPoint : Continuous (fun p : ℝ × ℝ × ℝ => sphPoint p.1 p.2.1 p.2.2) := by
  refine continuous_pi fun i => ?_
  fin_cases i
  · change Continuous (fun p : ℝ × ℝ × ℝ => p.1 * Real.sqrt (1 - p.2.1 ^ 2) * Real.cos p.2.2); fun_prop
  · change Continuous (fun p : ℝ × ℝ × ℝ => p.1 * Real.sqrt (1 - p.2.1 ^ 2) * Real.sin p.2.2); fun_prop
  · change Continuous (fun p : ℝ × ℝ × ℝ => p.1 * p.2.1); fun_prop

private lemma m39_sphPoint_eq_smul (ρ μ φ : ℝ) : sphPoint ρ μ φ = ρ • sphUnitVec μ φ := by
  ext i; fin_cases i <;> simp [sphPoint, sphUnitVec] <;> ring

private lemma m39_sphUnitVec_sqNorm {μ : ℝ} (hμ : μ ∈ Set.uIcc (-1 : ℝ) 1) (φ : ℝ) :
    vecSqNorm (sphUnitVec μ φ) = 1 := by
  have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by
    simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
  have hsq : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith)
  simp only [vecSqNorm, sphUnitVec, Fin.sum_univ_three, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
  have hcs := Real.sin_sq_add_cos_sq φ
  nlinarith [mul_pow (Real.sqrt (1 - μ ^ 2)) (Real.cos φ) 2,
    mul_pow (Real.sqrt (1 - μ ^ 2)) (Real.sin φ) 2]

private lemma m39_sphPoint_sqNorm (ρ : ℝ) {μ : ℝ} (hμ : μ ∈ Set.uIcc (-1 : ℝ) 1) (φ : ℝ) :
    vecSqNorm (sphPoint ρ μ φ) = ρ ^ 2 := by
  rw [m39_sphPoint_eq_smul]
  have h1 := m39_sphUnitVec_sqNorm hμ φ
  simp only [vecSqNorm, Pi.smul_apply, smul_eq_mul, Fin.sum_univ_three] at h1 ⊢
  nlinarith

private lemma m39_cont_sph_inner {f : Vec3 → ℝ} (hf : Continuous f) (ρ : ℝ) :
    Continuous (fun μ : ℝ => ∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * f (sphPoint ρ μ φ)) := by
  have hjoint : Continuous (fun p : ℝ × ℝ => ρ ^ 2 * f (sphPoint ρ p.1 p.2)) :=
    continuous_const.mul (hf.comp (m39_cont_sphPoint.comp
      (continuous_const.prodMk (continuous_fst.prodMk continuous_snd))))
  exact intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' hjoint 0 (2 * Real.pi)

private lemma m39_cont_sph_outer {f : Vec3 → ℝ} (hf : Continuous f) :
    Continuous (fun ρ : ℝ => ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
      ρ ^ 2 * f (sphPoint ρ μ φ)) := by
  have hjoint : Continuous (fun p : ℝ × ℝ =>
      ∫ φ in (0 : ℝ)..(2 * Real.pi), p.1 ^ 2 * f (sphPoint p.1 p.2 φ)) := by
    have h3 : Continuous (fun q : (ℝ × ℝ) × ℝ => q.1.1 ^ 2 * f (sphPoint q.1.1 q.1.2 q.2)) :=
      ((continuous_fst.comp continuous_fst).pow 2).mul (hf.comp (m39_cont_sphPoint.comp
        ((continuous_fst.comp continuous_fst).prodMk
          ((continuous_snd.comp continuous_fst).prodMk continuous_snd))))
    exact intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' h3 0 (2 * Real.pi)
  exact intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' hjoint (-1) 1

private lemma m39_sphereInt3D_add (R : ℝ) {f g : Vec3 → ℝ} (hf : Continuous f) (hg : Continuous g) :
    sphereInt3D R (fun x => f x + g x) = sphereInt3D R f + sphereInt3D R g := by
  unfold sphereInt3D
  have h1 : ∀ μ : ℝ,
      (∫ φ in (0 : ℝ)..(2 * Real.pi), R ^ 2 * (f (sphPoint R μ φ) + g (sphPoint R μ φ))) =
      (∫ φ in (0 : ℝ)..(2 * Real.pi), R ^ 2 * f (sphPoint R μ φ)) +
      (∫ φ in (0 : ℝ)..(2 * Real.pi), R ^ 2 * g (sphPoint R μ φ)) := by
    intro μ
    have hpt : (fun φ => R ^ 2 * (f (sphPoint R μ φ) + g (sphPoint R μ φ))) =
        fun φ => R ^ 2 * f (sphPoint R μ φ) + R ^ 2 * g (sphPoint R μ φ) := by funext φ; ring
    rw [hpt]
    have hcf : Continuous (fun φ : ℝ => R ^ 2 * f (sphPoint R μ φ)) :=
      continuous_const.mul (hf.comp (m39_cont_sphPoint.comp
        (continuous_const.prodMk (continuous_const.prodMk continuous_id))))
    have hcg : Continuous (fun φ : ℝ => R ^ 2 * g (sphPoint R μ φ)) :=
      continuous_const.mul (hg.comp (m39_cont_sphPoint.comp
        (continuous_const.prodMk (continuous_const.prodMk continuous_id))))
    exact intervalIntegral.integral_add (hcf.intervalIntegrable _ _) (hcg.intervalIntegrable _ _)
  simp_rw [h1]
  exact intervalIntegral.integral_add ((m39_cont_sph_inner hf R).intervalIntegrable _ _)
    ((m39_cont_sph_inner hg R).intervalIntegrable _ _)

private lemma m39_sphereInt3D_sub (R : ℝ) {f g : Vec3 → ℝ} (hf : Continuous f) (hg : Continuous g) :
    sphereInt3D R (fun x => f x - g x) = sphereInt3D R f - sphereInt3D R g := by
  have h : (fun x => f x - g x) = fun x => f x + (-1 : ℝ) * g x := by funext x; ring
  have hng : Continuous (fun x => (-1 : ℝ) * g x) := by fun_prop
  rw [h, m39_sphereInt3D_add R hf hng]
  have hmul : sphereInt3D R (fun x => (-1 : ℝ) * g x) = (-1 : ℝ) * sphereInt3D R g := by
    unfold sphereInt3D
    have h1 : ∀ μ φ : ℝ, R ^ 2 * ((-1 : ℝ) * g (sphPoint R μ φ)) = (-1 : ℝ) * (R ^ 2 * g (sphPoint R μ φ)) := by
      intro μ φ; ring
    simp_rw [h1, intervalIntegral.integral_const_mul]
  rw [hmul]; ring

private lemma m39_sphereInt3D_const_mul (R c : ℝ) (f : Vec3 → ℝ) :
    sphereInt3D R (fun x => c * f x) = c * sphereInt3D R f := by
  unfold sphereInt3D
  have h1 : ∀ μ φ : ℝ, R ^ 2 * (c * f (sphPoint R μ φ)) = c * (R ^ 2 * f (sphPoint R μ φ)) := by
    intro μ φ; ring
  simp_rw [h1, intervalIntegral.integral_const_mul]

private lemma m39_sphereInt3D_const (R c : ℝ) :
    sphereInt3D R (fun _ => c) = 4 * Real.pi * R ^ 2 * c := by
  unfold sphereInt3D
  simp_rw [intervalIntegral.integral_const, smul_eq_mul]
  ring

private lemma m39_sphereInt3D_nonneg (R : ℝ) {f : Vec3 → ℝ} (hf : ∀ x, 0 ≤ f x) :
    0 ≤ sphereInt3D R f := by
  unfold sphereInt3D
  refine intervalIntegral.integral_nonneg (by norm_num) fun μ _ => ?_
  refine intervalIntegral.integral_nonneg (by positivity) fun φ _ => ?_
  exact mul_nonneg (sq_nonneg R) (hf _)

private lemma m39_ballInt3D_add (R : ℝ) {f g : Vec3 → ℝ} (hf : Continuous f) (hg : Continuous g) :
    ballInt3D R (fun x => f x + g x) = ballInt3D R f + ballInt3D R g := by
  unfold ballInt3D
  have h1 : ∀ ρ : ℝ,
      (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
        ρ ^ 2 * (f (sphPoint ρ μ φ) + g (sphPoint ρ μ φ))) =
      (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * f (sphPoint ρ μ φ)) +
      (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * g (sphPoint ρ μ φ)) :=
    fun ρ => m39_sphereInt3D_add ρ hf hg
  simp_rw [h1]
  exact intervalIntegral.integral_add ((m39_cont_sph_outer hf).intervalIntegrable _ _)
    ((m39_cont_sph_outer hg).intervalIntegrable _ _)

private lemma m39_ballInt3D_const_mul (R c : ℝ) (f : Vec3 → ℝ) :
    ballInt3D R (fun x => c * f x) = c * ballInt3D R f := by
  unfold ballInt3D
  have h1 : ∀ ρ μ φ : ℝ, ρ ^ 2 * (c * f (sphPoint ρ μ φ)) = c * (ρ ^ 2 * f (sphPoint ρ μ φ)) := by
    intro ρ μ φ; ring
  simp_rw [h1, intervalIntegral.integral_const_mul]

private lemma m39_ballInt3D_const (R c : ℝ) :
    ballInt3D R (fun _ => c) = (4 * Real.pi / 3) * R ^ 3 * c := by
  unfold ballInt3D
  have h1 : ∀ ρ : ℝ,
      (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * c) =
      (4 * Real.pi * c) * ρ ^ 2 := by
    intro ρ; simp_rw [intervalIntegral.integral_const, smul_eq_mul]; ring
  simp_rw [h1, intervalIntegral.integral_const_mul, m39_int_pow_zero_r]
  ring

private lemma m39_ballInt3D_nonneg {R : ℝ} (hR : 0 ≤ R) {f : Vec3 → ℝ} (hf : ∀ x, 0 ≤ f x) :
    0 ≤ ballInt3D R f := by
  unfold ballInt3D
  refine intervalIntegral.integral_nonneg hR fun ρ _ => ?_
  refine intervalIntegral.integral_nonneg (by norm_num) fun μ _ => ?_
  refine intervalIntegral.integral_nonneg (by positivity) fun φ _ => ?_
  exact mul_nonneg (sq_nonneg ρ) (hf _)

private lemma m39_sphereInt3D_cauchy_schwarz (R : ℝ) {f g : Vec3 → ℝ}
    (hf : Continuous f) (hg : Continuous g) :
    (sphereInt3D R (fun x => f x * g x)) ^ 2 ≤
      sphereInt3D R (fun x => f x ^ 2) * sphereInt3D R (fun x => g x ^ 2) := by
  have hq : ∀ t : ℝ,
      0 ≤ sphereInt3D R (fun x => f x ^ 2) * t ^ 2 +
        2 * sphereInt3D R (fun x => f x * g x) * t +
        sphereInt3D R (fun x => g x ^ 2) := by
    intro t
    have hnn : 0 ≤ sphereInt3D R (fun x => (t * f x + g x) ^ 2) :=
      m39_sphereInt3D_nonneg R fun x => sq_nonneg _
    have hexp : (fun x => (t * f x + g x) ^ 2) =
        fun x => (t ^ 2 * f x ^ 2 + (2 * t) * (f x * g x)) + g x ^ 2 := by funext x; ring
    have hc1 : Continuous (fun x => t ^ 2 * f x ^ 2) := by fun_prop
    have hc2 : Continuous (fun x => (2 * t) * (f x * g x)) := by fun_prop
    have hc12 : Continuous (fun x => t ^ 2 * f x ^ 2 + (2 * t) * (f x * g x)) := by fun_prop
    have hc3 : Continuous (fun x => g x ^ 2) := by fun_prop
    rw [hexp, m39_sphereInt3D_add R hc12 hc3,
      m39_sphereInt3D_add R hc1 hc2,
      m39_sphereInt3D_const_mul, m39_sphereInt3D_const_mul] at hnn
    linarith
  set A := sphereInt3D R (fun x => f x ^ 2)
  set B := sphereInt3D R (fun x => f x * g x)
  set C := sphereInt3D R (fun x => g x ^ 2)
  have hA : 0 ≤ A := m39_sphereInt3D_nonneg R fun x => sq_nonneg _
  have hC : 0 ≤ C := m39_sphereInt3D_nonneg R fun x => sq_nonneg _
  by_cases hA0 : A = 0
  · have hlin : ∀ t : ℝ, 0 ≤ 2 * B * t + C := fun t => by
      have := hq t; rw [hA0, zero_mul, zero_add] at this; exact this
    have hB0 : B = 0 := by
      by_contra hne
      have := hlin (-(C + 1) / (2 * B))
      have h1 : 2 * B * (-(C + 1) / (2 * B)) + C = -1 := by
        have h2B : 2 * B ≠ 0 := mul_ne_zero two_ne_zero hne
        field_simp [h2B]; ring
      linarith
    rw [hA0, hB0]; norm_num
  · have hApos : 0 < A := lt_of_le_of_ne hA (Ne.symm hA0)
    have hmin := hq (-B / A)
    have h1 : A * (-B / A) ^ 2 + 2 * B * (-B / A) + C = (A * C - B ^ 2) / A := by
      field_simp [ne_of_gt hApos]; ring
    rw [h1, div_nonneg_iff] at hmin
    rcases hmin with ⟨hnum, _⟩ | ⟨_, hden⟩
    · linarith
    · linarith

private lemma m39_ballInt3D_cauchy_schwarz {R : ℝ} (hR : 0 ≤ R) {f g : Vec3 → ℝ}
    (hf : Continuous f) (hg : Continuous g) :
    (ballInt3D R (fun x => f x * g x)) ^ 2 ≤
      ballInt3D R (fun x => f x ^ 2) * ballInt3D R (fun x => g x ^ 2) := by
  have hq : ∀ t : ℝ,
      0 ≤ ballInt3D R (fun x => f x ^ 2) * t ^ 2 +
        2 * ballInt3D R (fun x => f x * g x) * t +
        ballInt3D R (fun x => g x ^ 2) := by
    intro t
    have hnn : 0 ≤ ballInt3D R (fun x => (t * f x + g x) ^ 2) :=
      m39_ballInt3D_nonneg hR fun x => sq_nonneg _
    have hexp : (fun x => (t * f x + g x) ^ 2) =
        fun x => (t ^ 2 * f x ^ 2 + (2 * t) * (f x * g x)) + g x ^ 2 := by funext x; ring
    have hc1 : Continuous (fun x => t ^ 2 * f x ^ 2) := by fun_prop
    have hc2 : Continuous (fun x => (2 * t) * (f x * g x)) := by fun_prop
    have hc12 : Continuous (fun x => t ^ 2 * f x ^ 2 + (2 * t) * (f x * g x)) := by fun_prop
    have hc3 : Continuous (fun x => g x ^ 2) := by fun_prop
    rw [hexp, m39_ballInt3D_add R hc12 hc3,
      m39_ballInt3D_add R hc1 hc2,
      m39_ballInt3D_const_mul, m39_ballInt3D_const_mul] at hnn
    linarith
  set A := ballInt3D R (fun x => f x ^ 2)
  set B := ballInt3D R (fun x => f x * g x)
  set C := ballInt3D R (fun x => g x ^ 2)
  have hA : 0 ≤ A := m39_ballInt3D_nonneg hR fun x => sq_nonneg _
  by_cases hA0 : A = 0
  · have hlin : ∀ t : ℝ, 0 ≤ 2 * B * t + C := fun t => by
      have := hq t; rw [hA0, zero_mul, zero_add] at this; exact this
    have hB0 : B = 0 := by
      by_contra hne
      have := hlin (-(C + 1) / (2 * B))
      have h1 : 2 * B * (-(C + 1) / (2 * B)) + C = -1 := by
        have h2B : 2 * B ≠ 0 := mul_ne_zero two_ne_zero hne
        field_simp [h2B]; ring
      linarith
    rw [hA0, hB0]; norm_num
  · have hApos : 0 < A := lt_of_le_of_ne hA (Ne.symm hA0)
    have hmin := hq (-B / A)
    have h1 : A * (-B / A) ^ 2 + 2 * B * (-B / A) + C = (A * C - B ^ 2) / A := by
      field_simp [ne_of_gt hApos]; ring
    rw [h1, div_nonneg_iff] at hmin
    rcases hmin with ⟨hnum, _⟩ | ⟨_, hden⟩
    · linarith
    · linarith

-- ============================================================================
-- Theorem 111: Virial-Gated Poynting Ceiling, CE #13a/b, CKN Trace-Flux, & BKL
-- ============================================================================

private lemma m39_unitSphere_quad_sq {P : Mat3} (hPs : Pᵀ = P) (hPt : P.trace = 0) :
    unitSphereInt (fun n => (quadForm n P) ^ 2) = (8 * Real.pi / 15) * hsNormSq P := by
  obtain ⟨h10, h20, h21⟩ := m39_mat3_sym_entries hPs
  have htr : P 0 0 + P 1 1 + P 2 2 = 0 := by rwa [m39_trace_expand] at hPt
  have h22 : P 2 2 = -(P 0 0 + P 1 1) := by linarith
  have hhs : hsNormSq P =
      2 * (P 0 0 ^ 2 + P 1 1 ^ 2 + P 0 0 * P 1 1 + P 0 1 ^ 2 + P 0 2 ^ 2 + P 1 2 ^ 2) := by
    rw [m39_hsNormSq_expand, h10, h20, h21, h22]; ring
  set a := P 0 0
  set b := P 1 1
  set d := P 0 1
  set e := P 0 2
  set f := P 1 2
  unfold unitSphereInt
  have hphi : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
      (∫ φ in (0 : ℝ)..(2 * Real.pi), (quadForm (sphUnitVec μ φ) P) ^ 2) =
      Real.pi * (
        ((3 / 4 : ℝ) * a ^ 2 + (3 / 4 : ℝ) * b ^ 2 + (1 / 2 : ℝ) * a * b + d ^ 2) * (1 - μ ^ 2) ^ 2 +
        (4 * e ^ 2 + 4 * f ^ 2 - 2 * (a + b) ^ 2) * (1 - μ ^ 2) * μ ^ 2 +
        2 * (a + b) ^ 2 * μ ^ 4) := by
    intro μ hμ
    have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by
      simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
    set s := Real.sqrt (1 - μ ^ 2)
    have hs2 : s ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith)
    have hexp : ∀ φ : ℝ,
        (quadForm (sphUnitVec μ φ) P) ^ 2 =
        (a ^ 2 * s ^ 4) * (Real.cos φ) ^ 4 +
        (b ^ 2 * s ^ 4) * (Real.sin φ) ^ 4 +
        ((2 * a * b + 4 * d ^ 2) * s ^ 4) * ((Real.cos φ) ^ 2 * (Real.sin φ) ^ 2) +
        (4 * a * d * s ^ 4) * ((Real.cos φ) ^ 3 * Real.sin φ) +
        (4 * b * d * s ^ 4) * (Real.cos φ * (Real.sin φ) ^ 3) +
        (4 * a * e * s ^ 3 * μ) * (Real.cos φ) ^ 3 +
        (4 * b * f * s ^ 3 * μ) * (Real.sin φ) ^ 3 +
        ((4 * a * f + 8 * d * e) * s ^ 3 * μ) * ((Real.cos φ) ^ 2 * Real.sin φ) +
        ((4 * b * e + 8 * d * f) * s ^ 3 * μ) * (Real.cos φ * (Real.sin φ) ^ 2) +
        ((4 * e ^ 2 - 2 * a * (a + b)) * s ^ 2 * μ ^ 2) * (Real.cos φ) ^ 2 +
        ((4 * f ^ 2 - 2 * b * (a + b)) * s ^ 2 * μ ^ 2) * (Real.sin φ) ^ 2 +
        ((8 * e * f - 4 * d * (a + b)) * s ^ 2 * μ ^ 2) * (Real.cos φ * Real.sin φ) +
        (-4 * e * (a + b) * s * μ ^ 3) * Real.cos φ +
        (-4 * f * (a + b) * s * μ ^ 3) * Real.sin φ +
        ((a + b) ^ 2 * μ ^ 4) := by
      intro φ
      rw [m39_quadForm_expand]
      simp only [sphUnitVec, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons, h10, h20, h21, h22]
      ring
    simp_rw [hexp]
    repeat (rw [intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _)])
    simp_rw [intervalIntegral.integral_const_mul, intervalIntegral.integral_const, smul_eq_mul,
      m39_int_cos4_2pi, m39_int_sin4_2pi, m39_int_cos2_sin2_2pi, m39_int_cos3_sin_2pi,
      m39_int_cos_sin3_2pi, m39_int_cos3_2pi, m39_int_sin3_2pi, m39_int_cos2_sin_2pi,
      m39_int_cos_sin2_2pi, m39_int_cos_sq_2pi, m39_int_sin_sq_2pi, m39_int_cos_sin_2pi,
      m39_int_cos_2pi, m39_int_sin_2pi]
    have hs4 : s ^ 4 = (1 - μ ^ 2) ^ 2 := by rw [show s ^ 4 = (s ^ 2) ^ 2 by ring, hs2]
    rw [hs4, hs2]; ring
  rw [intervalIntegral.integral_congr hphi, intervalIntegral.integral_const_mul]
  set C0 := (3 / 4 : ℝ) * a ^ 2 + (3 / 4 : ℝ) * b ^ 2 + (1 / 2 : ℝ) * a * b + d ^ 2
  set C1 := 4 * e ^ 2 + 4 * f ^ 2 - 2 * (a + b) ^ 2
  set C2 := 2 * (a + b) ^ 2
  have hmu : (fun μ : ℝ => C0 * (1 - μ ^ 2) ^ 2 + C1 * (1 - μ ^ 2) * μ ^ 2 + C2 * μ ^ 4) =
      fun μ => C0 * μ ^ (2 * 0) + (C1 - 2 * C0) * μ ^ (2 * 1) + (C0 - C1 + C2) * μ ^ (2 * 2) := by
    funext μ; ring
  rw [hmu,
    intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _),
    intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _),
    intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
    intervalIntegral.integral_const_mul,
    m39_int_mu_even 0, m39_int_mu_even 1, m39_int_mu_even 2]
  rw [hhs]; dsimp [C0, C1, C2]; norm_num; ring

private lemma m39_sphere_p2_sq {r : ℝ} {P : Mat3} (hPs : Pᵀ = P) (hPt : P.trace = 0) :
    sphereInt3D r (fun y => ((1 / 2 : ℝ) * quadForm y P) ^ 2) =
      (2 * Real.pi / 15) * r ^ 6 * hsNormSq P := by
  unfold sphereInt3D
  have hpt : ∀ μ φ : ℝ,
      r ^ 2 * ((1 / 2 : ℝ) * quadForm (sphPoint r μ φ) P) ^ 2 =
      ((1 / 4 : ℝ) * r ^ 6) * (quadForm (sphUnitVec μ φ) P) ^ 2 := by
    intro μ φ
    rw [m39_sphPoint_eq_smul, m39_quadForm_expand, m39_quadForm_expand]
    simp only [Pi.smul_apply, smul_eq_mul]; ring
  simp_rw [hpt, intervalIntegral.integral_const_mul]
  change ((1 / 4 : ℝ) * r ^ 6) * unitSphereInt (fun n => (quadForm n P) ^ 2) = _
  rw [m39_unitSphere_quad_sq hPs hPt]; ring

private lemma m39_sphere_linear_sq {r : ℝ} {P : Mat3} (hPs : Pᵀ = P) :
    sphereInt3D r (fun y => vecSqNorm (P *ᵥ y)) = (4 * Real.pi / 3) * r ^ 4 * hsNormSq P := by
  obtain ⟨h10, h20, h21⟩ := m39_mat3_sym_entries hPs
  set M := Pᵀ * P
  have hM : ∀ y : Vec3, vecSqNorm (P *ᵥ y) = quadForm y M := by
    intro y
    rw [m39_vecSqNorm_expand, m39_quadForm_expand]
    simp only [M, Matrix.mul_apply, Matrix.transpose_apply, Matrix.mulVec, dotProduct,
      Fin.sum_univ_three]
    ring
  have hhs : hsNormSq P = M 0 0 + M 1 1 + M 2 2 := by
    simp only [M, hsNormSq, hsInner, Matrix.trace, Matrix.diag, Fin.sum_univ_three]
  unfold sphereInt3D
  have hphi : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
      (∫ φ in (0 : ℝ)..(2 * Real.pi), r ^ 2 * vecSqNorm (P *ᵥ sphPoint r μ φ)) =
      Real.pi * r ^ 4 * ((M 0 0 + M 1 1) * (1 - μ ^ 2) + 2 * M 2 2 * μ ^ 2) := by
    intro μ hμ
    have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by
      simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
    set s := Real.sqrt (1 - μ ^ 2)
    have hs2 : s ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith)
    have hexp : ∀ φ : ℝ,
        r ^ 2 * vecSqNorm (P *ᵥ sphPoint r μ φ) =
        (r ^ 4 * M 0 0 * s ^ 2) * (Real.cos φ) ^ 2 +
        (r ^ 4 * M 1 1 * s ^ 2) * (Real.sin φ) ^ 2 +
        (r ^ 4 * (M 0 1 + M 1 0) * s ^ 2) * (Real.cos φ * Real.sin φ) +
        (r ^ 4 * (M 0 2 + M 2 0) * s * μ) * Real.cos φ +
        (r ^ 4 * (M 1 2 + M 2 1) * s * μ) * Real.sin φ +
        (r ^ 4 * M 2 2 * μ ^ 2) := by
      intro φ
      rw [hM, m39_quadForm_expand]
      simp only [sphPoint, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons]
      ring
    simp_rw [hexp]
    repeat (rw [intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _)])
    simp_rw [intervalIntegral.integral_const_mul, intervalIntegral.integral_const, smul_eq_mul,
      m39_int_cos_sq_2pi, m39_int_sin_sq_2pi, m39_int_cos_sin_2pi, m39_int_cos_2pi, m39_int_sin_2pi]
    rw [hs2]; ring
  rw [intervalIntegral.integral_congr hphi, intervalIntegral.integral_const_mul]
  have hmu : (fun μ : ℝ => (M 0 0 + M 1 1) * (1 - μ ^ 2) + 2 * M 2 2 * μ ^ 2) =
      fun μ => (M 0 0 + M 1 1) * μ ^ (2 * 0) + (2 * M 2 2 - M 0 0 - M 1 1) * μ ^ (2 * 1) := by
    funext μ; ring
  rw [hmu,
    intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _),
    intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
    m39_int_mu_even 0, m39_int_mu_even 1, hhs]
  norm_num; ring

private lemma m39_intSwirl_props {r : ℝ} (_hr : 0 < r) :
    Continuous (intSwirlVel r) ∧
    (∀ y : Vec3, vecSqNorm y = r ^ 2 → intSwirlVel r y = 0) ∧
    ballMeanVel r (intSwirlVel r) = 0 ∧
    ballKineticEnergy r (intSwirlVel r) = (32 * Real.pi / 945) * r ^ 9 ∧
    (∀ x y z : ℝ,
      ∃ d0 d1 d2 : ℝ,
        HasDerivAt (fun s => intSwirlVel r ![s, y, z] 0) d0 x ∧
        HasDerivAt (fun s => intSwirlVel r ![x, s, z] 1) d1 y ∧
        HasDerivAt (fun s => intSwirlVel r ![x, y, s] 2) d2 z ∧
        d0 + d1 + d2 = 0) ∧
    (∀ P : Mat3, Pᵀ = P → ballVecInner r (fun y => -(P *ᵥ y)) (intSwirlVel r) = 0) := by
  have hcont : Continuous (intSwirlVel r) := by
    refine continuous_pi fun i => ?_
    fin_cases i
    · change Continuous (fun y : Vec3 => (r ^ 2 - vecSqNorm y) * (-y 1))
      have : (fun y : Vec3 => (r ^ 2 - vecSqNorm y) * (-y 1)) =
          fun y => (r ^ 2 - (y 0 ^ 2 + y 1 ^ 2 + y 2 ^ 2)) * (-y 1) := by
        funext y; rw [m39_vecSqNorm_expand]
      rw [this]; fun_prop
    · change Continuous (fun y : Vec3 => (r ^ 2 - vecSqNorm y) * y 0)
      have : (fun y : Vec3 => (r ^ 2 - vecSqNorm y) * y 0) =
          fun y => (r ^ 2 - (y 0 ^ 2 + y 1 ^ 2 + y 2 ^ 2)) * y 0 := by
        funext y; rw [m39_vecSqNorm_expand]
      rw [this]; fun_prop
    · change Continuous (fun y : Vec3 => (r ^ 2 - vecSqNorm y) * (0 : ℝ))
      simp only [mul_zero]; exact continuous_const
  refine ⟨hcont, ?_, ?_, ?_, ?_, ?_⟩
  · intro y hy
    simp only [intSwirlVel, hy, sub_self, zero_smul]
  · ext i; fin_cases i
    · change (3 / (4 * Real.pi * r ^ 3)) * ballInt3D r (fun x => intSwirlVel r x 0) = 0
      suffices h0 : ballInt3D r (fun x => intSwirlVel r x 0) = 0 by rw [h0, mul_zero]
      unfold ballInt3D
      have hρ : ∀ ρ ∈ Set.uIcc (0 : ℝ) r,
          (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
            ρ ^ 2 * intSwirlVel r (sphPoint ρ μ φ) 0) = 0 := by
        intro ρ _
        have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
            (∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * intSwirlVel r (sphPoint ρ μ φ) 0) = 0 := by
          intro μ hμ
          have hpt : ∀ φ : ℝ,
              ρ ^ 2 * intSwirlVel r (sphPoint ρ μ φ) 0 =
              (-(ρ ^ 3 * (r ^ 2 - ρ ^ 2) * Real.sqrt (1 - μ ^ 2))) * Real.sin φ := by
            intro φ
            unfold intSwirlVel
            rw [m39_sphPoint_sqNorm ρ hμ φ]
            simp only [Pi.smul_apply, smul_eq_mul, sphPoint, Matrix.cons_val_zero,
              Matrix.cons_val_one]
            ring
          simp_rw [hpt, intervalIntegral.integral_const_mul, m39_int_sin_2pi, mul_zero]
        rw [intervalIntegral.integral_congr hμ, intervalIntegral.integral_zero]
      rw [intervalIntegral.integral_congr hρ, intervalIntegral.integral_zero]
    · change (3 / (4 * Real.pi * r ^ 3)) * ballInt3D r (fun x => intSwirlVel r x 1) = 0
      suffices h0 : ballInt3D r (fun x => intSwirlVel r x 1) = 0 by rw [h0, mul_zero]
      unfold ballInt3D
      have hρ : ∀ ρ ∈ Set.uIcc (0 : ℝ) r,
          (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
            ρ ^ 2 * intSwirlVel r (sphPoint ρ μ φ) 1) = 0 := by
        intro ρ _
        have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
            (∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * intSwirlVel r (sphPoint ρ μ φ) 1) = 0 := by
          intro μ hμ
          have hpt : ∀ φ : ℝ,
              ρ ^ 2 * intSwirlVel r (sphPoint ρ μ φ) 1 =
              (ρ ^ 3 * (r ^ 2 - ρ ^ 2) * Real.sqrt (1 - μ ^ 2)) * Real.cos φ := by
            intro φ
            unfold intSwirlVel
            rw [m39_sphPoint_sqNorm ρ hμ φ]
            simp only [Pi.smul_apply, smul_eq_mul, sphPoint, Matrix.cons_val_zero,
              Matrix.cons_val_one]
            ring
          simp_rw [hpt, intervalIntegral.integral_const_mul, m39_int_cos_2pi, mul_zero]
        rw [intervalIntegral.integral_congr hμ, intervalIntegral.integral_zero]
      rw [intervalIntegral.integral_congr hρ, intervalIntegral.integral_zero]
    · change (3 / (4 * Real.pi * r ^ 3)) * ballInt3D r (fun x => intSwirlVel r x 2) = 0
      have h0 : (fun x : Vec3 => intSwirlVel r x 2) = fun _ => 0 := by
        funext x; simp [intSwirlVel]
      rw [h0, m39_ballInt3D_const, mul_zero, mul_zero]
  · unfold ballKineticEnergy ballInt3D
    have hρ : ∀ ρ ∈ Set.uIcc (0 : ℝ) r,
        (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          ρ ^ 2 * vecSqNorm (intSwirlVel r (sphPoint ρ μ φ))) =
        (8 * Real.pi / 3) * (r ^ 4 * ρ ^ 4 - 2 * r ^ 2 * ρ ^ 6 + ρ ^ 8) := by
      intro ρ _
      have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
          (∫ φ in (0 : ℝ)..(2 * Real.pi),
            ρ ^ 2 * vecSqNorm (intSwirlVel r (sphPoint ρ μ φ))) =
          (2 * Real.pi * ρ ^ 4 * (r ^ 2 - ρ ^ 2) ^ 2) * (1 - μ ^ 2) := by
        intro μ hμ
        have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by
          simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
        have hs2 : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith)
        have hpt : ∀ φ : ℝ,
            ρ ^ 2 * vecSqNorm (intSwirlVel r (sphPoint ρ μ φ)) =
            ρ ^ 4 * (r ^ 2 - ρ ^ 2) ^ 2 * (1 - μ ^ 2) := by
          intro φ
          unfold intSwirlVel
          rw [m39_sphPoint_sqNorm ρ hμ φ, m39_vecSqNorm_expand]
          simp only [Pi.smul_apply, smul_eq_mul, sphPoint, Matrix.cons_val_zero,
            Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
          have hcs := Real.sin_sq_add_cos_sq φ
          calc ρ ^ 2 * (((r ^ 2 - ρ ^ 2) * -(ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ)) ^ 2 +
                ((r ^ 2 - ρ ^ 2) * (ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ)) ^ 2 + ((r ^ 2 - ρ ^ 2) * 0) ^ 2)
              = ρ ^ 4 * (r ^ 2 - ρ ^ 2) ^ 2 * (Real.sqrt (1 - μ ^ 2) ^ 2) *
                (Real.sin φ ^ 2 + Real.cos φ ^ 2) := by ring
            _ = ρ ^ 4 * (r ^ 2 - ρ ^ 2) ^ 2 * (1 - μ ^ 2) := by rw [hs2, hcs, mul_one]
        simp_rw [hpt, intervalIntegral.integral_const, smul_eq_mul]; ring
      rw [intervalIntegral.integral_congr hμ, intervalIntegral.integral_const_mul]
      have h1m : (fun μ : ℝ => 1 - μ ^ 2) = fun μ => μ ^ (2 * 0) - μ ^ (2 * 1) := by funext μ; ring
      rw [h1m, intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        m39_int_mu_even 0, m39_int_mu_even 1]
      norm_num; ring
    rw [intervalIntegral.integral_congr hρ, intervalIntegral.integral_const_mul]
    have hpoly : (fun ρ : ℝ => r ^ 4 * ρ ^ 4 - 2 * r ^ 2 * ρ ^ 6 + ρ ^ 8) =
        fun ρ => (r ^ 4 * ρ ^ 4 - (2 * r ^ 2) * ρ ^ 6) + ρ ^ 8 := by funext ρ; ring
    rw [hpoly,
      intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
      m39_int_pow_zero_r r 4, m39_int_pow_zero_r r 6, m39_int_pow_zero_r r 8]
    norm_num; ring
  · intro x y z
    refine ⟨2 * x * y, -2 * x * y, 0, ?_, ?_, ?_, by ring⟩
    · have hfn : (fun s => intSwirlVel r ![s, y, z] 0) =
          fun s => (r ^ 2 - (s ^ 2 + y ^ 2 + z ^ 2)) * (-y) := by
        funext s
        simp only [intSwirlVel, Pi.smul_apply, smul_eq_mul, m39_vecSqNorm_expand,
          Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.head_cons, Matrix.tail_cons]
      rw [hfn]
      have hd := (((hasDerivAt_const x (r ^ 2)).sub ((((hasDerivAt_id x).pow 2).add
        (hasDerivAt_const x (y ^ 2))).add (hasDerivAt_const x (z ^ 2)))).mul_const (-y))
      refine hd.congr_deriv ?_; simp
    · have hfn : (fun s => intSwirlVel r ![x, s, z] 1) =
          fun s => (r ^ 2 - (x ^ 2 + s ^ 2 + z ^ 2)) * x := by
        funext s
        simp only [intSwirlVel, Pi.smul_apply, smul_eq_mul, m39_vecSqNorm_expand,
          Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.head_cons, Matrix.tail_cons]
      rw [hfn]
      have hd := (((hasDerivAt_const y (r ^ 2)).sub (((hasDerivAt_const y (x ^ 2)).add
        ((hasDerivAt_id y).pow 2)).add (hasDerivAt_const y (z ^ 2)))).mul_const x)
      refine hd.congr_deriv ?_; simp; ring
    · have hfn : (fun s => intSwirlVel r ![x, y, s] 2) = fun _ => (0 : ℝ) := by
        funext s
        simp only [intSwirlVel, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_two,
          Matrix.head_cons, Matrix.tail_cons, mul_zero]
      rw [hfn]; exact hasDerivAt_const z 0
  · intro P hPs
    obtain ⟨h10, _, _⟩ := m39_mat3_sym_entries hPs
    unfold ballVecInner ballInt3D
    have hρ : ∀ ρ ∈ Set.uIcc (0 : ℝ) r,
        (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          ρ ^ 2 * vecDot (-(P *ᵥ sphPoint ρ μ φ)) (intSwirlVel r (sphPoint ρ μ φ))) = 0 := by
      intro ρ _
      have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
          (∫ φ in (0 : ℝ)..(2 * Real.pi),
            ρ ^ 2 * vecDot (-(P *ᵥ sphPoint ρ μ φ)) (intSwirlVel r (sphPoint ρ μ φ))) = 0 := by
        intro μ hμ
        set s := Real.sqrt (1 - μ ^ 2)
        have hpt : ∀ φ : ℝ,
            ρ ^ 2 * vecDot (-(P *ᵥ sphPoint ρ μ φ)) (intSwirlVel r (sphPoint ρ μ φ)) =
            (ρ ^ 4 * (r ^ 2 - ρ ^ 2) * (P 0 0 - P 1 1) * s ^ 2) * (Real.cos φ * Real.sin φ) +
            (-ρ ^ 4 * (r ^ 2 - ρ ^ 2) * P 0 1 * s ^ 2) * ((Real.cos φ) ^ 2 - (Real.sin φ) ^ 2) +
            (-ρ ^ 4 * (r ^ 2 - ρ ^ 2) * P 1 2 * s * μ) * Real.cos φ +
            (ρ ^ 4 * (r ^ 2 - ρ ^ 2) * P 0 2 * s * μ) * Real.sin φ := by
          intro φ
          unfold intSwirlVel
          rw [m39_sphPoint_sqNorm ρ hμ φ, m39_vecDot_expand]
          simp only [Pi.neg_apply, Pi.smul_apply, smul_eq_mul, Matrix.mulVec,
            dotProduct, Fin.sum_univ_three, sphPoint, Matrix.cons_val_zero, Matrix.cons_val_one,
            Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, h10]
          ring
        simp_rw [hpt]
        repeat (rw [intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _)])
        have hcs_sub : ∫ φ in (0 : ℝ)..(2 * Real.pi), ((Real.cos φ) ^ 2 - (Real.sin φ) ^ 2) = 0 := by
          rw [intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
            (Continuous.intervalIntegrable (by fun_prop) _ _),
            m39_int_cos_sq_2pi, m39_int_sin_sq_2pi, sub_self]
        simp_rw [intervalIntegral.integral_const_mul, m39_int_cos_sin_2pi, hcs_sub,
          m39_int_cos_2pi, m39_int_sin_2pi]
        ring
      rw [intervalIntegral.integral_congr hμ, intervalIntegral.integral_zero]
    rw [intervalIntegral.integral_congr hρ, intervalIntegral.integral_zero]

private lemma thm111_part_a :
    -- (a1) Virial ratios, Gate A tightening by √2 over M37 Thm 101(d), & d(A^var)/dr
    ((∀ (r : ℝ) (u : Vec3 → Vec3) (P : Mat3),
        0 < r → Continuous u → 0 < ballVarEnergy r u →
        0 ≤ virialSigmaRad r u ∧
        0 ≤ virialSigmaPerp r u ∧
        virialBetaSurf r u = virialSigmaRad r u + virialSigmaPerp r u ∧
        HasDerivAt (fun ρ : ℝ => ballVarCKN ρ u)
          ((ballVarCKN r u / r) * (virialBetaSurf r u - 1)) r ∧
        (virialBetaSurf r u ≤ 1 ↔
          r * sphereInt3D r (fun y => vecSqNorm (u y - ballMeanVel r u)) ≤ 2 * ballVarEnergy r u) ∧
        (virialBetaSurf r u ≤ 1 →
          virialSigmaRad r u ≤ 1 - virialSigmaPerp r u ∧
          virialSigmaRad r u ≤ 1 ∧
          poyntingHarmL2Ceil r P u ≤
            (1 / Real.sqrt 2) * (Real.sqrt (8 * Real.pi / 15) * (r ^ 2 * Real.sqrt r) *
              Real.sqrt (hsNormSq P) * Real.sqrt (ballVarEnergy r u)))) ∧
      Real.sqrt (4 * Real.pi / 15) = (1 / Real.sqrt 2) * Real.sqrt (8 * Real.pi / 15)) ∧
    -- (a2) Zero ℓ = 0, 1 normal trace, Kelvin-Dirichlet weighted spectrum, & pure harmonic β_surf ≥ 5
    ((∀ (r : ℝ) (u : Vec3 → Vec3), 0 < r → Continuous u →
        sphereInt3D r (fun y => vecDot (u y - ballMeanVel r u) (r⁻¹ • y)) = 0 →
        (∀ g : Vec3,
          sphereInt3D r (fun y => vecDot g y * vecDot (u y - ballMeanVel r u) (r⁻¹ • y)) =
            ballInt3D r (fun y => vecDot g (u y - ballMeanVel r u))) →
        sphereInt3D r (fun y => vecDot (u y - ballMeanVel r u) (r⁻¹ • y)) = 0 ∧
        (∀ i : Fin 3,
          sphereInt3D r (fun y => y i * vecDot (u y - ballMeanVel r u) (r⁻¹ • y)) = 0)) ∧
      (∀ (L : ℕ) (E_var E_int : ℝ) (S_mode : ℕ → ℝ),
        2 ≤ L → 0 < E_var → 0 ≤ E_int → (∀ ℓ, 0 ≤ S_mode ℓ) →
        let E_harm := ∑ ℓ ∈ Finset.Icc 2 L, (1 / (2 * (ℓ : ℝ))) * S_mode ℓ
        let σ_rad := (∑ ℓ ∈ Finset.Icc 2 L, S_mode ℓ) / (2 * E_var)
        let σ_mode : ℕ → ℝ := fun ℓ => S_mode ℓ / (2 * E_var)
        E_var = E_harm + E_int →
        (∑ ℓ ∈ Finset.Icc 2 L, σ_mode ℓ) = σ_rad ∧
        (∑ ℓ ∈ Finset.Icc 2 L, (1 / (ℓ : ℝ)) * σ_mode ℓ) = E_harm / E_var ∧
        E_harm / E_var ≤ 1 ∧
        (∀ ℓ ∈ Finset.Icc 2 L, σ_mode ℓ ≤ min (ℓ : ℝ) σ_rad) ∧
        (E_int = 0 →
          2 ≤ σ_rad ∧
          5 ≤ (∑ ℓ ∈ Finset.Icc 2 L, (2 * (ℓ : ℝ) + 1) * ((1 / (2 * (ℓ : ℝ))) * S_mode ℓ)) / E_var)) ∧
      (∀ (r : ℝ) (ℓ : ℕ) (g : Vec3 → Vec3), 0 < r → 2 ≤ ℓ → Continuous g →
        (∀ ρ : ℝ, 0 ≤ ρ → ∀ n : Vec3, g (ρ • n) = (ρ ^ (ℓ - 1)) • g n) →
        0 < ballKineticEnergy r g →
        (r * sphereInt3D r (fun y => vecSqNorm (g y))) / (2 * ballKineticEnergy r g) =
          2 * (ℓ : ℝ) + 1 ∧
        5 ≤ (r * sphereInt3D r (fun y => vecSqNorm (g y))) / (2 * ballKineticEnergy r g))) ∧
    -- (a3) Exact ℓ = 2 spherical norm, virial-gated Poynting ceiling, & saturation ∀ σ_rad ∈ (0, 2]
    ((∀ (r : ℝ) (P : Mat3), 0 < r → Pᵀ = P → P.trace = 0 →
        sphereInt3D r (fun y => ((1 / 2 : ℝ) * quadForm y P) ^ 2) =
          (2 * Real.pi / 15) * r ^ 6 * hsNormSq P) ∧
      (∀ (r : ℝ) (P : Mat3) (u : Vec3 → Vec3),
        0 < r → Pᵀ = P → P.trace = 0 → Continuous u → 0 < ballVarEnergy r u →
        let p2 : Vec3 → ℝ := fun y => (1 / 2 : ℝ) * quadForm y P
        |sphereComovPoyntingFlux r p2 u| ≤
          Real.sqrt (4 * Real.pi / 15) * (r ^ 2 * Real.sqrt r) *
            Real.sqrt (hsNormSq P) * Real.sqrt (ballVarEnergy r u * virialSigmaRad r u) ∧
        (sphereComovPoyntingFlux r p2 u =
            -ballVecInner r (fun y => P *ᵥ y) (fun y => u y - ballMeanVel r u) →
          |sphereComovPoyntingFlux r p2 u| ≤ poyntingHarmL2Ceil r P u)) ∧
      (∀ (r σ_target : ℝ) (P : Mat3) (U₀ : Vec3),
        0 < r → 0 < σ_target → σ_target ≤ 2 → Pᵀ = P → P.trace = 0 → 0 < hsNormSq P →
        let c := Real.sqrt ((2 / σ_target - 1) * ((2 * Real.pi / 15) * r ^ 5 * hsNormSq P) /
          ((32 * Real.pi / 945) * r ^ 9))
        let u_sat : Vec3 → Vec3 := fun y => U₀ - P *ᵥ y + c • intSwirlVel r y
        let p2 : Vec3 → ℝ := fun y => (1 / 2 : ℝ) * quadForm y P
        ballMeanVel r u_sat = U₀ ∧
        virialSigmaRad r u_sat = σ_target ∧
        virialBetaSurf r u_sat = (5 / 2 : ℝ) * σ_target ∧
        sphereComovPoyntingFlux r p2 u_sat = poyntingHarmL2Ceil r P u_sat ∧
        (σ_target = 2 → virialSigmaRad r u_sat = 2 ∧ virialBetaSurf r u_sat = 5))) := by
  have hsqrt_rat : Real.sqrt (4 * Real.pi / 15) = (1 / Real.sqrt 2) * Real.sqrt (8 * Real.pi / 15) := by
    have h2 : (0 : ℝ) < Real.sqrt 2 := Real.sqrt_pos.mpr (by norm_num)
    rw [one_div, inv_mul_eq_div, eq_div_iff (ne_of_gt h2), ← Real.sqrt_mul (by positivity)]
    congr 1; ring
  refine ⟨⟨?_, hsqrt_rat⟩, ⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩
  · intro r u P hr hu hE
    set ubar := ballMeanVel r u
    set w : Vec3 → Vec3 := fun y => u y - ubar
    have hcw : Continuous w := hu.sub continuous_const
    have hcw2 : Continuous (fun y => vecSqNorm (w y)) := by
      have : (fun y => vecSqNorm (w y)) = fun y => w y 0 ^ 2 + w y 1 ^ 2 + w y 2 ^ 2 := by
        funext y; exact m39_vecSqNorm_expand _
      rw [this]
      have h0 : Continuous (fun y => w y 0) := (continuous_apply 0).comp hcw
      have h1 : Continuous (fun y => w y 1) := (continuous_apply 1).comp hcw
      have h2 : Continuous (fun y => w y 2) := (continuous_apply 2).comp hcw
      fun_prop
    have hcwn2 : Continuous (fun y => (vecDot (w y) (r⁻¹ • y)) ^ 2) := by
      have : (fun y => (vecDot (w y) (r⁻¹ • y)) ^ 2) =
          fun y => (w y 0 * (r⁻¹ * y 0) + w y 1 * (r⁻¹ * y 1) + w y 2 * (r⁻¹ * y 2)) ^ 2 := by
        funext y; rw [m39_vecDot_expand]; simp [Pi.smul_apply, smul_eq_mul]
      rw [this]
      have h0 : Continuous (fun y => w y 0) := (continuous_apply 0).comp hcw
      have h1 : Continuous (fun y => w y 1) := (continuous_apply 1).comp hcw
      have h2 : Continuous (fun y => w y 2) := (continuous_apply 2).comp hcw
      fun_prop
    have hsig_nn : 0 ≤ virialSigmaRad r u := by
      unfold virialSigmaRad
      exact div_nonneg (mul_nonneg (le_of_lt hr) (m39_sphereInt3D_nonneg r fun _ => sq_nonneg _))
        (by linarith)
    have hperp_nn : 0 ≤ virialSigmaPerp r u := by
      unfold virialSigmaPerp
      refine div_nonneg (mul_nonneg (le_of_lt hr) ?_) (by linarith)
      unfold sphereInt3D
      refine intervalIntegral.integral_nonneg (by norm_num) fun μ hμ => ?_
      refine intervalIntegral.integral_nonneg (by positivity) fun φ _ => ?_
      have hμu : μ ∈ Set.uIcc (-1 : ℝ) 1 := by rw [Set.uIcc_of_le (by norm_num)]; exact hμ
      refine mul_nonneg (sq_nonneg r) ?_
      have hunit : vecSqNorm (r⁻¹ • sphPoint r μ φ) = 1 := by
        rw [m39_sphPoint_eq_smul, smul_smul, inv_mul_cancel₀ (ne_of_gt hr), one_smul]
        exact m39_sphUnitVec_sqNorm hμu φ
      set v := u (sphPoint r μ φ) - ballMeanVel r u
      set n := r⁻¹ • sphPoint r μ φ
      dsimp only
      rw [m39_vecSqNorm_expand, m39_vecDot_expand]
      rw [m39_vecSqNorm_expand] at hunit
      have hcs : (v 0 * n 0 + v 1 * n 1 + v 2 * n 2) ^ 2 ≤
          (v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2) * (n 0 ^ 2 + n 1 ^ 2 + n 2 ^ 2) := by
        nlinarith [sq_nonneg (v 0 * n 1 - v 1 * n 0), sq_nonneg (v 0 * n 2 - v 2 * n 0),
          sq_nonneg (v 1 * n 2 - v 2 * n 1)]
      rw [hunit, mul_one] at hcs; linarith
    have hsum : virialBetaSurf r u = virialSigmaRad r u + virialSigmaPerp r u := by
      unfold virialBetaSurf virialSigmaRad virialSigmaPerp
      have hsub := m39_sphereInt3D_sub r hcw2 hcwn2
      change _ = _ + (r * sphereInt3D r (fun y => vecSqNorm (w y) - (vecDot (w y) (r⁻¹ • y)) ^ 2)) / _
      rw [hsub]; ring
    have hdA : HasDerivAt (fun ρ : ℝ => ballVarCKN ρ u)
        ((ballVarCKN r u / r) * (virialBetaSurf r u - 1)) r := by
      have hdE := (galilean_variance_energy_envelope_and_sequential_gate_a_budget.1.1 r u hr hu).2.2.2.1
      have hq := hdE.div (hasDerivAt_id r) (ne_of_gt hr)
      refine hq.congr_deriv ?_
      simp only [id_eq, mul_one, ballVarCKN, virialBetaSurf]
      field_simp [ne_of_gt hr, ne_of_gt hE]
    have hgate_iff : virialBetaSurf r u ≤ 1 ↔
        r * sphereInt3D r (fun y => vecSqNorm (u y - ballMeanVel r u)) ≤ 2 * ballVarEnergy r u := by
      unfold virialBetaSurf; exact div_le_one (by linarith)
    refine ⟨hsig_nn, hperp_nn, hsum, hdA, hgate_iff, ?_⟩
    intro hbeta
    have hsig1 : virialSigmaRad r u ≤ 1 - virialSigmaPerp r u := by linarith
    have hsig_le1 : virialSigmaRad r u ≤ 1 := by linarith
    refine ⟨hsig1, hsig_le1, ?_⟩
    unfold poyntingHarmL2Ceil
    rw [hsqrt_rat]
    have hmin_le : min 2 (virialSigmaRad r u) ≤ 1 := le_trans (min_le_right _ _) hsig_le1
    have hsq_le : Real.sqrt (ballVarEnergy r u * min 2 (virialSigmaRad r u)) ≤
        Real.sqrt (ballVarEnergy r u) := by
      apply Real.sqrt_le_sqrt
      nlinarith
    have hfac_nn : 0 ≤ (1 / Real.sqrt 2) * Real.sqrt (8 * Real.pi / 15) *
        (r ^ 2 * Real.sqrt r) * Real.sqrt (hsNormSq P) := by positivity
    calc (1 / Real.sqrt 2) * Real.sqrt (8 * Real.pi / 15) * (r ^ 2 * Real.sqrt r) *
          Real.sqrt (hsNormSq P) * Real.sqrt (ballVarEnergy r u * min 2 (virialSigmaRad r u))
        ≤ (1 / Real.sqrt 2) * Real.sqrt (8 * Real.pi / 15) * (r ^ 2 * Real.sqrt r) *
          Real.sqrt (hsNormSq P) * Real.sqrt (ballVarEnergy r u) :=
            mul_le_mul_of_nonneg_left hsq_le hfac_nn
      _ = (1 / Real.sqrt 2) * (Real.sqrt (8 * Real.pi / 15) * (r ^ 2 * Real.sqrt r) *
          Real.sqrt (hsNormSq P) * Real.sqrt (ballVarEnergy r u)) := by ring
  · intro r u hr hu h0 h1
    refine ⟨h0, fun i => ?_⟩
    set e_i : Vec3 := fun j => if j = i then 1 else 0
    have hge : ∀ y : Vec3, vecDot e_i y = y i := fun y => by
      rw [m39_vecDot_expand]; fin_cases i <;> simp [e_i]
    have hgw : ∀ y : Vec3, vecDot e_i (u y - ballMeanVel r u) = u y i - ballMeanVel r u i := fun y => by
      rw [m39_vecDot_expand]; fin_cases i <;> simp [e_i]
    have hi := h1 e_i
    have hlhs : (fun y : Vec3 => vecDot e_i y * vecDot (u y - ballMeanVel r u) (r⁻¹ • y)) =
        fun y => y i * vecDot (u y - ballMeanVel r u) (r⁻¹ • y) := by funext y; rw [hge y]
    have hrhs : (fun y : Vec3 => vecDot e_i (u y - ballMeanVel r u)) =
        fun y => u y i - ballMeanVel r u i := by funext y; rw [hgw y]
    rw [hlhs, hrhs] at hi
    rw [hi]
    exact (galilean_variance_energy_envelope_and_sequential_gate_a_budget.1.1 r u hr hu).1 i
  · intro L E_var E_int S_mode hL hE hEint hS
    dsimp only
    set E_harm := ∑ ℓ ∈ Finset.Icc 2 L, (1 / (2 * (ℓ : ℝ))) * S_mode ℓ
    set σ_rad := (∑ ℓ ∈ Finset.Icc 2 L, S_mode ℓ) / (2 * E_var)
    intro hpyth
    have hsum_sig : (∑ ℓ ∈ Finset.Icc 2 L, S_mode ℓ / (2 * E_var)) = σ_rad := by
      rw [← Finset.sum_div]
    have hsum_wt : (∑ ℓ ∈ Finset.Icc 2 L, (1 / (ℓ : ℝ)) * (S_mode ℓ / (2 * E_var))) = E_harm / E_var := by
      rw [Finset.sum_div]
      refine Finset.sum_congr rfl fun ℓ _ => ?_
      ring
    have hEh_le : E_harm / E_var ≤ 1 := by
      rw [div_le_one hE]; linarith
    refine ⟨hsum_sig, hsum_wt, hEh_le, ?_, ?_⟩
    · intro ℓ hℓ
      have hℓ2 : (2 : ℝ) ≤ (ℓ : ℝ) := by exact_mod_cast (Finset.mem_Icc.mp hℓ).1
      have hℓ_pos : (0 : ℝ) < (ℓ : ℝ) := by linarith
      rw [le_min_iff]
      refine ⟨?_, ?_⟩
      · have hsingle : (1 / (ℓ : ℝ)) * (S_mode ℓ / (2 * E_var)) ≤
            ∑ k ∈ Finset.Icc 2 L, (1 / (k : ℝ)) * (S_mode k / (2 * E_var)) := by
          refine Finset.single_le_sum (f := fun k : ℕ => (1 / (k : ℝ)) * (S_mode k / (2 * E_var)))
            (fun k hk => ?_) hℓ
          have hk2 : (2 : ℝ) ≤ (k : ℝ) := by exact_mod_cast (Finset.mem_Icc.mp hk).1
          exact mul_nonneg (div_nonneg zero_le_one (by linarith))
            (div_nonneg (hS k) (by linarith))
        rw [hsum_wt] at hsingle
        have hle1 : (1 / (ℓ : ℝ)) * (S_mode ℓ / (2 * E_var)) ≤ 1 := le_trans hsingle hEh_le
        have hmul := mul_le_mul_of_nonneg_left hle1 (le_of_lt hℓ_pos)
        rwa [← mul_assoc, mul_one_div_cancel (ne_of_gt hℓ_pos), one_mul, mul_one] at hmul
      · rw [← hsum_sig]
        exact Finset.single_le_sum (fun k _ => div_nonneg (hS k) (by linarith)) hℓ
    · intro hEint0
      have hEq : E_var = E_harm := by linarith
      have h2_le : 2 ≤ σ_rad := by
        rw [le_div_iff₀ (by linarith : 0 < 2 * E_var)]
        have hterm : ∀ ℓ ∈ Finset.Icc 2 L, 4 * ((1 / (2 * (ℓ : ℝ))) * S_mode ℓ) ≤ S_mode ℓ := by
          intro ℓ hℓ
          have hℓ2 : (2 : ℝ) ≤ (ℓ : ℝ) := by exact_mod_cast (Finset.mem_Icc.mp hℓ).1
          have hℓ_pos : (0 : ℝ) < (ℓ : ℝ) := by linarith
          have hfac : 4 * (1 / (2 * (ℓ : ℝ))) ≤ 1 := by
            rw [mul_one_div, div_le_one (by linarith)]; linarith
          calc 4 * ((1 / (2 * (ℓ : ℝ))) * S_mode ℓ)
              = (4 * (1 / (2 * (ℓ : ℝ)))) * S_mode ℓ := by ring
            _ ≤ 1 * S_mode ℓ := mul_le_mul_of_nonneg_right hfac (hS ℓ)
            _ = S_mode ℓ := one_mul _
        have hsum_le := Finset.sum_le_sum hterm
        rw [← Finset.mul_sum] at hsum_le
        linarith
      have h5_le : 5 ≤ (∑ ℓ ∈ Finset.Icc 2 L, (2 * (ℓ : ℝ) + 1) * ((1 / (2 * (ℓ : ℝ))) * S_mode ℓ)) / E_var := by
        rw [le_div_iff₀ hE]
        have hterm : ∀ ℓ ∈ Finset.Icc 2 L,
            5 * ((1 / (2 * (ℓ : ℝ))) * S_mode ℓ) ≤ (2 * (ℓ : ℝ) + 1) * ((1 / (2 * (ℓ : ℝ))) * S_mode ℓ) := by
          intro ℓ hℓ
          have hℓ2 : (2 : ℝ) ≤ (ℓ : ℝ) := by exact_mod_cast (Finset.mem_Icc.mp hℓ).1
          exact mul_le_mul_of_nonneg_right (by linarith)
            (mul_nonneg (div_nonneg zero_le_one (by linarith)) (hS ℓ))
        have hsum_le := Finset.sum_le_sum hterm
        rw [← Finset.mul_sum] at hsum_le
        linarith
      exact ⟨h2_le, h5_le⟩
  · intro r ℓ g hr hℓ hcg hhom hEg
    have hE_eq : ballKineticEnergy r g =
        (r ^ (2 * (ℓ - 1) + 3) / (2 * ((2 * ((ℓ - 1 : ℕ) : ℝ)) + 3))) *
          unitSphereInt (fun n => vecSqNorm (g n)) :=
      (galilean_kinetic_retention_and_poynting_focusing_barriers.1.1 r (ℓ - 1) g hr hhom).1
    have hS_eq : sphereInt3D r (fun y => vecSqNorm (g y)) =
        r ^ (2 * (ℓ - 1) + 2) * unitSphereInt (fun n => vecSqNorm (g n)) := by
      unfold sphereInt3D unitSphereInt
      have hpt : ∀ μ φ : ℝ,
          r ^ 2 * vecSqNorm (g (sphPoint r μ φ)) =
          r ^ (2 * (ℓ - 1) + 2) * vecSqNorm (g (sphUnitVec μ φ)) := by
        intro μ φ
        rw [m39_sphPoint_eq_smul, hhom r (le_of_lt hr)]
        simp only [m39_vecSqNorm_expand, Pi.smul_apply, smul_eq_mul]
        have : r ^ (2 * (ℓ - 1) + 2) = r ^ 2 * (r ^ (ℓ - 1)) ^ 2 := by
          rw [pow_add, ← pow_mul, mul_comm (ℓ - 1) 2]; ring
        rw [this]; ring
      simp_rw [hpt, intervalIntegral.integral_const_mul]
    have hU_ne : unitSphereInt (fun n => vecSqNorm (g n)) ≠ 0 := by
      intro h0; rw [h0, mul_zero] at hE_eq; linarith
    have hℓ_pos : (0 : ℝ) < 2 * (ℓ : ℝ) + 1 := by
      have : (2 : ℝ) ≤ (ℓ : ℝ) := by exact_mod_cast hℓ
      linarith
    have hrat : (r * sphereInt3D r (fun y => vecSqNorm (g y))) / (2 * ballKineticEnergy r g) =
        2 * (ℓ : ℝ) + 1 := by
      rw [hS_eq, hE_eq]
      have hpow : r * r ^ (2 * (ℓ - 1) + 2) = r ^ (2 * (ℓ - 1) + 3) := by
        rw [← pow_succ']
      rw [← mul_assoc, hpow]
      have hden_eq : (2 * ((ℓ - 1 : ℕ) : ℝ) + 3) = 2 * (ℓ : ℝ) + 1 := by
        have h1 : ((ℓ - 1 : ℕ) : ℝ) = (ℓ : ℝ) - 1 := by
          rw [Nat.cast_sub (by omega : 1 ≤ ℓ)]; norm_num
        rw [h1]; ring
      rw [hden_eq]
      have hrp : r ^ (2 * (ℓ - 1) + 3) ≠ 0 := pow_ne_zero _ (ne_of_gt hr)
      field_simp [hrp, hU_ne, ne_of_gt hℓ_pos]
    refine ⟨hrat, ?_⟩
    rw [hrat]
    have : (2 : ℝ) ≤ (ℓ : ℝ) := by exact_mod_cast hℓ
    linarith
  · intro r P _ hPs hPt
    exact m39_sphere_p2_sq hPs hPt
  · intro r P u hr hPs hPt hu hE
    dsimp only
    set p2 : Vec3 → ℝ := fun y => (1 / 2 : ℝ) * quadForm y P
    set w : Vec3 → Vec3 := fun y => u y - ballMeanVel r u
    have hcp2 : Continuous p2 := by
      have : p2 = fun y => (1 / 2 : ℝ) * (
          y 0 * (P 0 0 * y 0 + P 0 1 * y 1 + P 0 2 * y 2) +
          y 1 * (P 1 0 * y 0 + P 1 1 * y 1 + P 1 2 * y 2) +
          y 2 * (P 2 0 * y 0 + P 2 1 * y 1 + P 2 2 * y 2)) := by
        funext y; dsimp [p2]; rw [m39_quadForm_expand]
      rw [this]; fun_prop
    have hcwn : Continuous (fun y => vecDot (w y) (r⁻¹ • y)) := by
      have hcw : Continuous w := hu.sub continuous_const
      have : (fun y => vecDot (w y) (r⁻¹ • y)) =
          fun y => w y 0 * (r⁻¹ * y 0) + w y 1 * (r⁻¹ * y 1) + w y 2 * (r⁻¹ * y 2) := by
        funext y; rw [m39_vecDot_expand]; simp [Pi.smul_apply, smul_eq_mul]
      rw [this]
      have h0 : Continuous (fun y => w y 0) := (continuous_apply 0).comp hcw
      have h1 : Continuous (fun y => w y 1) := (continuous_apply 1).comp hcw
      have h2 : Continuous (fun y => w y 2) := (continuous_apply 2).comp hcw
      fun_prop
    have hflux_eq : sphereComovPoyntingFlux r p2 u =
        -sphereInt3D r (fun y => p2 y * vecDot (w y) (r⁻¹ • y)) := by
      unfold sphereComovPoyntingFlux spherePoyntingFlux sphereInt3D
      congr 1; apply intervalIntegral.integral_congr; intro μ _
      apply intervalIntegral.integral_congr; intro φ _
      dsimp only
      have hyn : r⁻¹ • sphPoint r μ φ = sphUnitVec μ φ := by
        rw [m39_sphPoint_eq_smul, smul_smul, inv_mul_cancel₀ (ne_of_gt hr), one_smul]
      rw [hyn]
    have hcs := m39_sphereInt3D_cauchy_schwarz r hcp2 hcwn
    have hp2_sq := m39_sphere_p2_sq (r := r) hPs hPt
    have hwn_sq : sphereInt3D r (fun y => (vecDot (w y) (r⁻¹ • y)) ^ 2) =
        (2 * ballVarEnergy r u / r) * virialSigmaRad r u := by
      unfold virialSigmaRad
      change sphereInt3D r (fun y => (vecDot (w y) (r⁻¹ • y)) ^ 2) =
        (2 * ballVarEnergy r u / r) * ((r * sphereInt3D r (fun y => (vecDot (w y) (r⁻¹ • y)) ^ 2)) / (2 * ballVarEnergy r u))
      field_simp [ne_of_gt hr, ne_of_gt hE]
    have hsig_nn : 0 ≤ virialSigmaRad r u := by
      unfold virialSigmaRad
      exact div_nonneg (mul_nonneg (le_of_lt hr) (m39_sphereInt3D_nonneg r fun _ => sq_nonneg _))
        (by linarith)
    have hsurf_bound : |sphereComovPoyntingFlux r p2 u| ≤
        Real.sqrt (4 * Real.pi / 15) * (r ^ 2 * Real.sqrt r) *
          Real.sqrt (hsNormSq P) * Real.sqrt (ballVarEnergy r u * virialSigmaRad r u) := by
      rw [hflux_eq, abs_neg]
      have hrhs_nn : 0 ≤ Real.sqrt (4 * Real.pi / 15) * (r ^ 2 * Real.sqrt r) *
          Real.sqrt (hsNormSq P) * Real.sqrt (ballVarEnergy r u * virialSigmaRad r u) := by positivity
      rw [← Real.sqrt_sq_eq_abs]
      calc Real.sqrt ((sphereInt3D r (fun y => p2 y * vecDot (w y) (r⁻¹ • y))) ^ 2)
          ≤ Real.sqrt (sphereInt3D r (fun y => p2 y ^ 2) *
              sphereInt3D r (fun y => (vecDot (w y) (r⁻¹ • y)) ^ 2)) := Real.sqrt_le_sqrt hcs
        _ = Real.sqrt (((2 * Real.pi / 15) * r ^ 6 * hsNormSq P) *
              ((2 * ballVarEnergy r u / r) * virialSigmaRad r u)) := by rw [hp2_sq, hwn_sq]
        _ = Real.sqrt ((4 * Real.pi / 15) * (r ^ 5) * hsNormSq P *
              (ballVarEnergy r u * virialSigmaRad r u)) := by
            congr 1; field_simp [ne_of_gt hr]; ring
        _ = Real.sqrt (4 * Real.pi / 15) * (r ^ 2 * Real.sqrt r) *
              Real.sqrt (hsNormSq P) * Real.sqrt (ballVarEnergy r u * virialSigmaRad r u) := by
            have hhs_nn : 0 ≤ hsNormSq P := by
              rw [m39_hsNormSq_expand]; positivity
            have hr5 : Real.sqrt (r ^ 5) = r ^ 2 * Real.sqrt r := by
              rw [show r ^ 5 = (r ^ 2) ^ 2 * r by ring, Real.sqrt_mul (sq_nonneg _),
                Real.sqrt_sq (sq_nonneg r)]
            rw [Real.sqrt_mul (by positivity), Real.sqrt_mul (by positivity),
              Real.sqrt_mul (by positivity), hr5]
    refine ⟨hsurf_bound, fun hvol => ?_⟩
    unfold poyntingHarmL2Ceil
    by_cases hsig2 : virialSigmaRad r u ≤ 2
    · rw [min_eq_right hsig2]; exact hsurf_bound
    · push Not at hsig2
      rw [min_eq_left (le_of_lt hsig2)]
      have hcw : Continuous w := hu.sub continuous_const
      have hvol_bd := (galilean_kinetic_retention_and_poynting_focusing_barriers.2.2.2.2.2.2.1
        r P hr hPs hPt).2.1 w hcw
      rw [hvol]
      have hke_eq : ballKineticEnergy r w = ballVarEnergy r u := rfl
      rw [hke_eq] at hvol_bd
      have hrhs_eq : Real.sqrt (4 * Real.pi / 15) * (r ^ 2 * Real.sqrt r) *
            Real.sqrt (hsNormSq P) * Real.sqrt (ballVarEnergy r u * 2) =
          Real.sqrt (8 * Real.pi / 15) * (r ^ 2 * Real.sqrt r) *
            Real.sqrt (hsNormSq P) * Real.sqrt (ballVarEnergy r u) := by
        rw [Real.sqrt_mul (le_of_lt hE), hsqrt_rat]
        have h2 : Real.sqrt 2 ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr (by norm_num))
        field_simp [h2]
      linarith
  · intro r σ_target P U₀ hr hσ0 hσ2 hPs hPt hPpos
    dsimp only
    set E_h : ℝ := (2 * Real.pi / 15) * r ^ 5 * hsNormSq P
    set E_i : ℝ := (32 * Real.pi / 945) * r ^ 9
    have hEh_pos : 0 < E_h := by positivity
    have hEi_pos : 0 < E_i := by positivity
    have hfac_nn : 0 ≤ (2 / σ_target - 1) * E_h / E_i := by
      have : 1 ≤ 2 / σ_target := (one_le_div hσ0).mpr hσ2
      exact div_nonneg (mul_nonneg (by linarith) (le_of_lt hEh_pos)) (le_of_lt hEi_pos)
    set c : ℝ := Real.sqrt ((2 / σ_target - 1) * E_h / E_i)
    have hc2 : c ^ 2 = (2 / σ_target - 1) * E_h / E_i := Real.sq_sqrt hfac_nn
    set w_h : Vec3 → Vec3 := fun y => -(P *ᵥ y)
    set w_i : Vec3 → Vec3 := intSwirlVel r
    set u_sat : Vec3 → Vec3 := fun y => U₀ - P *ᵥ y + c • w_i y
    obtain ⟨hwi_cont, hwi_bdry, hwi_mean, hwi_ke, _, hwi_ortho⟩ := m39_intSwirl_props hr
    have hlin := galilean_kinetic_retention_and_poynting_focusing_barriers.1.2.2.2 r U₀ (-P) hr
      (by rw [Matrix.transpose_neg, hPs])
    have hlin_u : (fun y : Vec3 => U₀ + (-P) *ᵥ y) = fun y => U₀ - P *ᵥ y := by
      funext y; ext i; simp [Matrix.neg_mulVec, sub_eq_add_neg]
    rw [hlin_u] at hlin
    have hmean_lin : ballMeanVel r (fun y => U₀ - P *ᵥ y) = U₀ := hlin.2.1
    have hmean_sat : ballMeanVel r u_sat = U₀ := by
      ext i
      have hcw_lin : Continuous (fun y : Vec3 => (U₀ - P *ᵥ y) i) := by
        have : (fun y : Vec3 => (U₀ - P *ᵥ y) i) =
            fun y => U₀ i - (P i 0 * y 0 + P i 1 * y 1 + P i 2 * y 2) := by
          funext y; simp [Matrix.mulVec, dotProduct, Fin.sum_univ_three]
        rw [this]; fun_prop
      have hcw_i : Continuous (fun y : Vec3 => c * w_i y i) :=
        continuous_const.mul ((continuous_apply i).comp hwi_cont)
      change (3 / (4 * Real.pi * r ^ 3)) * ballInt3D r (fun y => (U₀ - P *ᵥ y) i + c * w_i y i) = U₀ i
      rw [m39_ballInt3D_add r hcw_lin hcw_i, m39_ballInt3D_const_mul]
      have hwi0 : ballInt3D r (fun y => w_i y i) = 0 := by
        have hm := congr_fun hwi_mean i
        simp only [ballMeanVel, Pi.zero_apply] at hm
        have h3 : (3 / (4 * Real.pi * r ^ 3)) ≠ 0 := by positivity
        exact (mul_eq_zero.mp hm).resolve_left h3
      rw [hwi0, mul_zero, add_zero]
      exact congr_fun hmean_lin i
    have hw_sat : (fun y : Vec3 => u_sat y - ballMeanVel r u_sat) = fun y => w_h y + c • w_i y := by
      funext y; rw [hmean_sat]; ext i; simp [u_sat, w_h]; ring
    have hE_h_eq : ballKineticEnergy r w_h = E_h := by
      have h1 : ballVarEnergy r (fun y => U₀ - P *ᵥ y) = (2 * Real.pi / 15) * r ^ 5 * hsNormSq (-P) :=
        hlin.2.2.1
      have hhs_neg : hsNormSq (-P) = hsNormSq P := by
        simp only [m39_hsNormSq_expand, Matrix.neg_apply, neg_sq]
      rw [hhs_neg] at h1
      have hw_eq : (fun y : Vec3 => (U₀ - P *ᵥ y) - ballMeanVel r (fun y => U₀ - P *ᵥ y)) = w_h := by
        funext y; rw [hmean_lin]; ext i; simp [w_h]
      unfold ballVarEnergy at h1
      rwa [hw_eq] at h1
    have hE_sat : ballVarEnergy r u_sat = (2 / σ_target) * E_h := by
      unfold ballVarEnergy
      rw [hw_sat]
      unfold ballKineticEnergy
      have hexp : (fun y => vecSqNorm (w_h y + c • w_i y)) =
          fun y => (vecSqNorm (w_h y) + (2 * c) * vecDot (w_h y) (w_i y)) + c ^ 2 * vecSqNorm (w_i y) := by
        funext y
        simp only [m39_vecSqNorm_expand, m39_vecDot_expand, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
        ring
      have hwh_cont : Continuous w_h := by
        refine continuous_pi fun i => ?_
        have : (fun y : Vec3 => w_h y i) =
            fun y => -(P i 0 * y 0 + P i 1 * y 1 + P i 2 * y 2) := by
          funext y; simp [w_h, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
        rw [this]; fun_prop
      have hc1 : Continuous (fun y => vecSqNorm (w_h y)) := by
        have : (fun y => vecSqNorm (w_h y)) = fun y => w_h y 0 ^ 2 + w_h y 1 ^ 2 + w_h y 2 ^ 2 := by
          funext y; exact m39_vecSqNorm_expand _
        rw [this]
        have h0 := (continuous_apply 0).comp hwh_cont
        have h1 := (continuous_apply 1).comp hwh_cont
        have h2 := (continuous_apply 2).comp hwh_cont
        fun_prop
      have hc2' : Continuous (fun y => (2 * c) * vecDot (w_h y) (w_i y)) := by
        have : (fun y => (2 * c) * vecDot (w_h y) (w_i y)) =
            fun y => (2 * c) * (w_h y 0 * w_i y 0 + w_h y 1 * w_i y 1 + w_h y 2 * w_i y 2) := by
          funext y; rw [m39_vecDot_expand]
        rw [this]
        have h0 := (continuous_apply 0).comp hwh_cont
        have h1 := (continuous_apply 1).comp hwh_cont
        have h2 := (continuous_apply 2).comp hwh_cont
        have k0 := (continuous_apply 0).comp hwi_cont
        have k1 := (continuous_apply 1).comp hwi_cont
        have k2 := (continuous_apply 2).comp hwi_cont
        fun_prop
      have hc3 : Continuous (fun y => c ^ 2 * vecSqNorm (w_i y)) := by
        have : (fun y => c ^ 2 * vecSqNorm (w_i y)) =
            fun y => c ^ 2 * (w_i y 0 ^ 2 + w_i y 1 ^ 2 + w_i y 2 ^ 2) := by
          funext y; rw [m39_vecSqNorm_expand]
        rw [this]
        have k0 := (continuous_apply 0).comp hwi_cont
        have k1 := (continuous_apply 1).comp hwi_cont
        have k2 := (continuous_apply 2).comp hwi_cont
        fun_prop
      have hc12 : Continuous (fun y => vecSqNorm (w_h y) + (2 * c) * vecDot (w_h y) (w_i y)) :=
        Continuous.add hc1 hc2'
      rw [hexp, m39_ballInt3D_add r hc12 hc3, m39_ballInt3D_add r hc1 hc2',
        m39_ballInt3D_const_mul, m39_ballInt3D_const_mul]
      have hortho : ballInt3D r (fun y => vecDot (w_h y) (w_i y)) = 0 := hwi_ortho P hPs
      rw [hortho, mul_zero, add_zero]
      have h1 : (1 / 2 : ℝ) * ballInt3D r (fun y => vecSqNorm (w_h y)) = E_h := hE_h_eq
      have h2 : (1 / 2 : ℝ) * ballInt3D r (fun y => vecSqNorm (w_i y)) = E_i := hwi_ke
      rw [mul_add, h1, show (1 / 2 : ℝ) * (c ^ 2 * ballInt3D r (fun y => vecSqNorm (w_i y))) =
          c ^ 2 * ((1 / 2 : ℝ) * ballInt3D r (fun y => vecSqNorm (w_i y))) by ring, h2, hc2]
      field_simp [ne_of_gt hEi_pos, ne_of_gt hσ0]; ring
    have hsat_bdry : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1, ∀ φ : ℝ,
        u_sat (sphPoint r μ φ) - ballMeanVel r u_sat = w_h (sphPoint r μ φ) := by
      intro μ hμ φ
      rw [show u_sat (sphPoint r μ φ) - ballMeanVel r u_sat =
          w_h (sphPoint r μ φ) + c • w_i (sphPoint r μ φ) from congr_fun hw_sat _]
      dsimp [w_i]
      rw [hwi_bdry _ (m39_sphPoint_sqNorm r hμ φ), smul_zero, add_zero]
    have hSrad_eq : sphereInt3D r (fun y => (vecDot (u_sat y - ballMeanVel r u_sat) (r⁻¹ • y)) ^ 2) =
        (8 * Real.pi / 15) * r ^ 4 * hsNormSq P := by
      have hcong : sphereInt3D r (fun y => (vecDot (u_sat y - ballMeanVel r u_sat) (r⁻¹ • y)) ^ 2) =
          sphereInt3D r (fun y => (4 / r ^ 2) * ((1 / 2 : ℝ) * quadForm y P) ^ 2) := by
        unfold sphereInt3D
        apply intervalIntegral.integral_congr; intro μ hμ
        apply intervalIntegral.integral_congr; intro φ _
        dsimp only
        rw [hsat_bdry μ hμ φ]
        congr 1
        rw [m39_vecDot_expand, m39_quadForm_expand]
        simp only [w_h, Pi.neg_apply, Pi.smul_apply, smul_eq_mul, Matrix.mulVec, dotProduct,
          Fin.sum_univ_three]
        field_simp [ne_of_gt hr]; ring
      rw [hcong, m39_sphereInt3D_const_mul, m39_sphere_p2_sq hPs hPt]
      field_simp [ne_of_gt hr]; ring
    have hStot_eq : sphereInt3D r (fun y => vecSqNorm (u_sat y - ballMeanVel r u_sat)) =
        (4 * Real.pi / 3) * r ^ 4 * hsNormSq P := by
      have hcong : sphereInt3D r (fun y => vecSqNorm (u_sat y - ballMeanVel r u_sat)) =
          sphereInt3D r (fun y => vecSqNorm (P *ᵥ y)) := by
        unfold sphereInt3D
        apply intervalIntegral.integral_congr; intro μ hμ
        apply intervalIntegral.integral_congr; intro φ _
        dsimp only
        rw [hsat_bdry μ hμ φ]
        simp only [w_h, m39_vecSqNorm_expand, Pi.neg_apply, neg_sq]
      rw [hcong, m39_sphere_linear_sq hPs]
    have hsig_eq : virialSigmaRad r u_sat = σ_target := by
      unfold virialSigmaRad
      rw [hSrad_eq, hE_sat]
      dsimp [E_h]
      field_simp [ne_of_gt hr, ne_of_gt hσ0, ne_of_gt hPpos, ne_of_gt Real.pi_pos]; ring
    have hbeta_eq : virialBetaSurf r u_sat = (5 / 2 : ℝ) * σ_target := by
      unfold virialBetaSurf
      rw [hStot_eq, hE_sat]
      dsimp [E_h]
      field_simp [ne_of_gt hr, ne_of_gt hσ0, ne_of_gt hPpos, ne_of_gt Real.pi_pos]; ring
    have hFp_eq : sphereComovPoyntingFlux r (fun y => (1 / 2 : ℝ) * quadForm y P) u_sat =
        (4 * Real.pi / 15) * r ^ 5 * hsNormSq P := by
      unfold sphereComovPoyntingFlux spherePoyntingFlux
      have hcong : (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
            r ^ 2 * (((1 / 2 : ℝ) * quadForm (sphPoint r μ φ) P) *
              vecDot (u_sat (sphPoint r μ φ) - ballMeanVel r u_sat) (sphUnitVec μ φ))) =
          -sphereInt3D r (fun y => (2 / r) * ((1 / 2 : ℝ) * quadForm y P) ^ 2) := by
        unfold sphereInt3D
        rw [← intervalIntegral.integral_neg]
        apply intervalIntegral.integral_congr; intro μ hμ
        dsimp only
        rw [← intervalIntegral.integral_neg]
        apply intervalIntegral.integral_congr; intro φ _
        dsimp only
        rw [hsat_bdry μ hμ φ, m39_sphPoint_eq_smul, m39_vecDot_expand, m39_quadForm_expand]
        simp only [w_h, Pi.neg_apply, Pi.smul_apply, smul_eq_mul, Matrix.mulVec, dotProduct,
          Fin.sum_univ_three]
        field_simp [ne_of_gt hr]; ring
      rw [hcong, neg_neg, m39_sphereInt3D_const_mul, m39_sphere_p2_sq hPs hPt]
      field_simp [ne_of_gt hr]; ring
    have hceil_eq : poyntingHarmL2Ceil r P u_sat = (4 * Real.pi / 15) * r ^ 5 * hsNormSq P := by
      unfold poyntingHarmL2Ceil
      rw [hsig_eq, min_eq_right hσ2, hE_sat]
      have hprod : (2 / σ_target) * E_h * σ_target = 2 * E_h := by
        field_simp [ne_of_gt hσ0]
      rw [hprod]
      have h2Eh : 2 * E_h = (4 * Real.pi / 15) * r ^ 5 * hsNormSq P := by dsimp [E_h]; ring
      rw [h2Eh]
      have hr5 : Real.sqrt (r ^ 5) = r ^ 2 * Real.sqrt r := by
        rw [show r ^ 5 = (r ^ 2) ^ 2 * r by ring, Real.sqrt_mul (sq_nonneg _),
          Real.sqrt_sq (sq_nonneg r)]
      rw [Real.sqrt_mul (by positivity), Real.sqrt_mul (by positivity), hr5]
      have hsq1 : Real.sqrt (4 * Real.pi / 15) * Real.sqrt (4 * Real.pi / 15) = 4 * Real.pi / 15 :=
        Real.mul_self_sqrt (by positivity)
      have hsq2 : (r ^ 2 * Real.sqrt r) * (r ^ 2 * Real.sqrt r) = r ^ 5 := by
        rw [← hr5]; exact Real.mul_self_sqrt (by positivity)
      have hsq3 : Real.sqrt (hsNormSq P) * Real.sqrt (hsNormSq P) = hsNormSq P :=
        Real.mul_self_sqrt (le_of_lt hPpos)
      calc Real.sqrt (4 * Real.pi / 15) * (r ^ 2 * Real.sqrt r) * Real.sqrt (hsNormSq P) *
            (Real.sqrt (4 * Real.pi / 15) * (r ^ 2 * Real.sqrt r) * Real.sqrt (hsNormSq P))
          = (Real.sqrt (4 * Real.pi / 15) * Real.sqrt (4 * Real.pi / 15)) *
            ((r ^ 2 * Real.sqrt r) * (r ^ 2 * Real.sqrt r)) *
            (Real.sqrt (hsNormSq P) * Real.sqrt (hsNormSq P)) := by ring
        _ = (4 * Real.pi / 15) * r ^ 5 * hsNormSq P := by rw [hsq1, hsq2, hsq3]
    refine ⟨hmean_sat, hsig_eq, hbeta_eq, by rw [hFp_eq, hceil_eq], fun h2 => ?_⟩
    rw [hsig_eq, hbeta_eq, h2]; norm_num

-- ---- Theorem 111(b): CE #13a & CE #13b Polynomial Narrow-Jet Family ----

private lemma m39_ce13_jet_cont {m : ℕ} (hm : 4 ≤ m) : Continuous (ce13JetVel m) := by
  set n : ℕ := m * m
  have hr_cont : Continuous (fun p : Vec3 => Real.sqrt (vecSqNorm p)) := by
    have : (fun p : Vec3 => Real.sqrt (vecSqNorm p)) =
        fun p => Real.sqrt (p 0 ^ 2 + p 1 ^ 2 + p 2 ^ 2) := by
      funext p; rw [m39_vecSqNorm_expand]
    rw [this]; fun_prop
  refine continuous_pi fun i => continuous_iff_continuousAt.mpr fun p => ?_
  by_cases hp0 : Real.sqrt (vecSqNorm p) = 0
  · -- Continuity at p = 0: |ce13JetVel m q i| ≤ C * (√(vecSqNorm q))^(m - 2) → 0
    have hp_eq : p = 0 := by
      have hsq0 : vecSqNorm p = 0 := by
        have hnn : 0 ≤ vecSqNorm p := by rw [m39_vecSqNorm_expand]; positivity
        nlinarith [Real.sq_sqrt hnn, sq_nonneg (Real.sqrt (vecSqNorm p))]
      rw [m39_vecSqNorm_expand] at hsq0
      ext j; fin_cases j <;> simp <;> nlinarith [sq_nonneg (p 0), sq_nonneg (p 1), sq_nonneg (p 2)]
    rw [ContinuousAt]
    simp only [ce13JetVel, hp0, ↓reduceIte, Pi.zero_apply]
    set C : ℝ := 4 * (n : ℝ) + 4 + (m : ℝ)
    have hC_pos : 0 < C := by positivity
    have hbd : ∀ q : Vec3, |ce13JetVel m q i| ≤ C * (Real.sqrt (vecSqNorm q)) ^ (m - 2) := by
      intro q
      by_cases hq : Real.sqrt (vecSqNorm q) = 0
      · simp only [ce13JetVel, hq, ↓reduceIte, Pi.zero_apply, abs_zero]
        positivity
      · set r := Real.sqrt (vecSqNorm q)
        have hr_pos : 0 < r := lt_of_le_of_ne (Real.sqrt_nonneg _) (Ne.symm hq)
        have hsq : vecSqNorm q = q 0 ^ 2 + q 1 ^ 2 + q 2 ^ 2 := m39_vecSqNorm_expand q
        have hcoord : ∀ j : Fin 3, |q j / r| ≤ 1 := fun j => by
          rw [abs_div, abs_of_pos hr_pos, div_le_one hr_pos, ← Real.sqrt_sq_eq_abs]
          apply Real.sqrt_le_sqrt
          fin_cases j <;> (dsimp; rw [hsq]; nlinarith [sq_nonneg (q 0), sq_nonneg (q 1), sq_nonneg (q 2)])
        have hμ1 : |q 2 / r| ≤ 1 := hcoord 2
        have hpow_le : ∀ k : ℕ, |(q 2 / r) ^ k| ≤ 1 := fun k => by
          rw [abs_pow]; exact pow_le_one₀ (abs_nonneg _) hμ1
        have h1m : |1 - (q 2 / r) ^ 2| ≤ 1 := by
          have hsq1 : (q 2 / r) ^ 2 ≤ 1 := by
            have := sq_le_sq.mpr (by rwa [abs_one] : |q 2 / r| ≤ |1|); simpa using this
          rw [abs_of_nonneg (by linarith)]; linarith [sq_nonneg (q 2 / r)]
        set Hp := (2 * (n : ℝ) + 1) * (q 2 / r) ^ (2 * n) - (2 * (n : ℝ) + 3) * (q 2 / r) ^ (2 * n + 2)
        have hc1_nn : (0 : ℝ) ≤ 2 * (n : ℝ) + 1 := by positivity
        have hc2_nn : (0 : ℝ) ≤ 2 * (n : ℝ) + 3 := by positivity
        have hHp_le : |Hp| ≤ 4 * (n : ℝ) + 4 := by
          calc |Hp| ≤ |(2 * (n : ℝ) + 1) * (q 2 / r) ^ (2 * n)| +
                |(2 * (n : ℝ) + 3) * (q 2 / r) ^ (2 * n + 2)| := abs_sub _ _
            _ = (2 * (n : ℝ) + 1) * |(q 2 / r) ^ (2 * n)| +
                (2 * (n : ℝ) + 3) * |(q 2 / r) ^ (2 * n + 2)| := by
                rw [abs_mul, abs_mul, abs_of_nonneg hc1_nn, abs_of_nonneg hc2_nn]
            _ ≤ (2 * (n : ℝ) + 1) * 1 + (2 * (n : ℝ) + 3) * 1 := by
                linarith [mul_le_mul_of_nonneg_left (hpow_le (2 * n)) hc1_nn,
                  mul_le_mul_of_nonneg_left (hpow_le (2 * n + 2)) hc2_nn]
            _ = 4 * (n : ℝ) + 4 := by ring
        have hA_le : |Hp + (m : ℝ) * (q 2 / r) ^ (2 * n + 2)| ≤ C := by
          have hm_abs : |(m : ℝ) * (q 2 / r) ^ (2 * n + 2)| = (m : ℝ) * |(q 2 / r) ^ (2 * n + 2)| := by
            rw [abs_mul, abs_of_nonneg (Nat.cast_nonneg m)]
          calc |Hp + (m : ℝ) * (q 2 / r) ^ (2 * n + 2)|
              ≤ |Hp| + |(m : ℝ) * (q 2 / r) ^ (2 * n + 2)| := abs_add_le _ _
            _ = |Hp| + (m : ℝ) * |(q 2 / r) ^ (2 * n + 2)| := by rw [hm_abs]
            _ ≤ (4 * (n : ℝ) + 4) + (m : ℝ) * 1 := by
                linarith [mul_le_mul_of_nonneg_left (hpow_le (2 * n + 2)) (Nat.cast_nonneg m)]
            _ = C := by dsimp [C]; ring
        have hB_le : |Hp * (q 2 / r) - (m : ℝ) * (q 2 / r) ^ (2 * n + 1) * (1 - (q 2 / r) ^ 2)| ≤ C := by
          have hm_abs : |(m : ℝ) * (q 2 / r) ^ (2 * n + 1) * (1 - (q 2 / r) ^ 2)| =
              (m : ℝ) * |(q 2 / r) ^ (2 * n + 1)| * |1 - (q 2 / r) ^ 2| := by
            rw [abs_mul, abs_mul, abs_of_nonneg (Nat.cast_nonneg m)]
          calc |Hp * (q 2 / r) - (m : ℝ) * (q 2 / r) ^ (2 * n + 1) * (1 - (q 2 / r) ^ 2)|
              ≤ |Hp * (q 2 / r)| + |(m : ℝ) * (q 2 / r) ^ (2 * n + 1) * (1 - (q 2 / r) ^ 2)| := abs_sub _ _
            _ = |Hp| * |q 2 / r| + (m : ℝ) * |(q 2 / r) ^ (2 * n + 1)| * |1 - (q 2 / r) ^ 2| := by
                rw [abs_mul, hm_abs]
            _ ≤ (4 * (n : ℝ) + 4) * 1 + (m : ℝ) * 1 * 1 := by
                have h1 : |Hp| * |q 2 / r| ≤ (4 * (n : ℝ) + 4) * 1 :=
                  mul_le_mul hHp_le hμ1 (abs_nonneg _) (by positivity)
                have h2 : (m : ℝ) * |(q 2 / r) ^ (2 * n + 1)| ≤ (m : ℝ) * 1 :=
                  mul_le_mul_of_nonneg_left (hpow_le (2 * n + 1)) (Nat.cast_nonneg m)
                have h3 : (m : ℝ) * |(q 2 / r) ^ (2 * n + 1)| * |1 - (q 2 / r) ^ 2| ≤ ((m : ℝ) * 1) * 1 :=
                  mul_le_mul h2 h1m (abs_nonneg _) (by positivity)
                linarith
            _ = C := by dsimp [C]; ring
        have hpow_nn : 0 ≤ r ^ (m - 2) := pow_nonneg (le_of_lt hr_pos) _
        fin_cases i
        · change |ce13JetVel m q 0| ≤ C * r ^ (m - 2)
          simp only [ce13JetVel, show Real.sqrt (vecSqNorm q) = r from rfl, hq, ↓reduceIte,
            Matrix.cons_val_zero]
          rw [abs_mul, abs_mul, abs_of_nonneg hpow_nn]
          calc r ^ (m - 2) * |Hp + (m : ℝ) * (q 2 / r) ^ (2 * n + 2)| * |q 0 / r|
              ≤ r ^ (m - 2) * C * 1 :=
                mul_le_mul (mul_le_mul_of_nonneg_left hA_le hpow_nn) (hcoord 0) (abs_nonneg _) (by positivity)
            _ = C * r ^ (m - 2) := by ring
        · change |ce13JetVel m q 1| ≤ C * r ^ (m - 2)
          simp only [ce13JetVel, show Real.sqrt (vecSqNorm q) = r from rfl, hq, ↓reduceIte,
            Matrix.cons_val_one, Matrix.cons_val_zero]
          rw [abs_mul, abs_mul, abs_of_nonneg hpow_nn]
          calc r ^ (m - 2) * |Hp + (m : ℝ) * (q 2 / r) ^ (2 * n + 2)| * |q 1 / r|
              ≤ r ^ (m - 2) * C * 1 :=
                mul_le_mul (mul_le_mul_of_nonneg_left hA_le hpow_nn) (hcoord 1) (abs_nonneg _) (by positivity)
            _ = C * r ^ (m - 2) := by ring
        · change |ce13JetVel m q 2| ≤ C * r ^ (m - 2)
          simp only [ce13JetVel, show Real.sqrt (vecSqNorm q) = r from rfl, hq, ↓reduceIte,
            Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
          rw [abs_mul, abs_of_nonneg hpow_nn]
          calc r ^ (m - 2) * |Hp * (q 2 / r) - (m : ℝ) * (q 2 / r) ^ (2 * n + 1) * (1 - (q 2 / r) ^ 2)|
              ≤ r ^ (m - 2) * C := mul_le_mul_of_nonneg_left hB_le hpow_nn
            _ = C * r ^ (m - 2) := by ring
    have hlim : Tendsto (fun q : Vec3 => C * (Real.sqrt (vecSqNorm q)) ^ (m - 2)) (nhds p) (nhds 0) := by
      have hc : Continuous (fun q : Vec3 => C * (Real.sqrt (vecSqNorm q)) ^ (m - 2)) :=
        continuous_const.mul (hr_cont.pow (m - 2))
      have ht := (hc.continuousAt (x := p)).tendsto
      simpa [hp0, zero_pow (by omega : m - 2 ≠ 0)] using ht
    exact squeeze_zero_norm hbd hlim
  · -- Continuity at p ≠ 0: agrees on an open neighborhood with a manifestly continuous formula
    have hopen : ∀ᶠ q in nhds p, Real.sqrt (vecSqNorm q) ≠ 0 :=
      (isOpen_ne.preimage hr_cont).mem_nhds hp0
    let f_cont : Vec3 → ℝ := fun q =>
      let r := Real.sqrt (vecSqNorm q)
      let μ := q 2 / r
      let Hp := (2 * (n : ℝ) + 1) * μ ^ (2 * n) - (2 * (n : ℝ) + 3) * μ ^ (2 * n + 2)
      let fac := r ^ (m - 2)
      let a := fac * (Hp + (m : ℝ) * μ ^ (2 * n + 2))
      let b := fac * (Hp * μ - (m : ℝ) * μ ^ (2 * n + 1) * (1 - μ ^ 2))
      (![a * (q 0 / r), a * (q 1 / r), b] : Vec3) i
    have hfc : ContinuousAt f_cont p := by
      have hr_at : ContinuousAt (fun q : Vec3 => Real.sqrt (vecSqNorm q)) p := hr_cont.continuousAt
      have h0 : ContinuousAt (fun q : Vec3 => q 0) p := (continuous_apply 0).continuousAt
      have h1 : ContinuousAt (fun q : Vec3 => q 1) p := (continuous_apply 1).continuousAt
      have h2 : ContinuousAt (fun q : Vec3 => q 2) p := (continuous_apply 2).continuousAt
      have hμ : ContinuousAt (fun q : Vec3 => q 2 / Real.sqrt (vecSqNorm q)) p := h2.div hr_at hp0
      have hq0 : ContinuousAt (fun q : Vec3 => q 0 / Real.sqrt (vecSqNorm q)) p := h0.div hr_at hp0
      have hq1 : ContinuousAt (fun q : Vec3 => q 1 / Real.sqrt (vecSqNorm q)) p := h1.div hr_at hp0
      fin_cases i
      · change ContinuousAt (fun q : Vec3 => (Real.sqrt (vecSqNorm q)) ^ (m - 2) *
          (((2 * (n : ℝ) + 1) * (q 2 / Real.sqrt (vecSqNorm q)) ^ (2 * n) -
            (2 * (n : ℝ) + 3) * (q 2 / Real.sqrt (vecSqNorm q)) ^ (2 * n + 2)) +
            (m : ℝ) * (q 2 / Real.sqrt (vecSqNorm q)) ^ (2 * n + 2)) * (q 0 / Real.sqrt (vecSqNorm q))) p
        exact (((hr_at.pow (m - 2)).mul ((((continuousAt_const.mul (hμ.pow (2 * n))).sub
          (continuousAt_const.mul (hμ.pow (2 * n + 2)))).add
          (continuousAt_const.mul (hμ.pow (2 * n + 2)))))).mul hq0)
      · change ContinuousAt (fun q : Vec3 => (Real.sqrt (vecSqNorm q)) ^ (m - 2) *
          (((2 * (n : ℝ) + 1) * (q 2 / Real.sqrt (vecSqNorm q)) ^ (2 * n) -
            (2 * (n : ℝ) + 3) * (q 2 / Real.sqrt (vecSqNorm q)) ^ (2 * n + 2)) +
            (m : ℝ) * (q 2 / Real.sqrt (vecSqNorm q)) ^ (2 * n + 2)) * (q 1 / Real.sqrt (vecSqNorm q))) p
        exact (((hr_at.pow (m - 2)).mul ((((continuousAt_const.mul (hμ.pow (2 * n))).sub
          (continuousAt_const.mul (hμ.pow (2 * n + 2)))).add
          (continuousAt_const.mul (hμ.pow (2 * n + 2)))))).mul hq1)
      · change ContinuousAt (fun q : Vec3 => (Real.sqrt (vecSqNorm q)) ^ (m - 2) *
          (((2 * (n : ℝ) + 1) * (q 2 / Real.sqrt (vecSqNorm q)) ^ (2 * n) -
            (2 * (n : ℝ) + 3) * (q 2 / Real.sqrt (vecSqNorm q)) ^ (2 * n + 2)) *
            (q 2 / Real.sqrt (vecSqNorm q)) -
            (m : ℝ) * (q 2 / Real.sqrt (vecSqNorm q)) ^ (2 * n + 1) *
              (1 - (q 2 / Real.sqrt (vecSqNorm q)) ^ 2))) p
        exact ((hr_at.pow (m - 2)).mul (((((continuousAt_const.mul (hμ.pow (2 * n))).sub
          (continuousAt_const.mul (hμ.pow (2 * n + 2)))).mul hμ).sub
          ((continuousAt_const.mul (hμ.pow (2 * n + 1))).mul (continuousAt_const.sub (hμ.pow 2))))))
    exact hfc.congr (hopen.mono fun q hq => by simp only [f_cont, ce13JetVel, hq, ↓reduceIte, n])

private lemma m39_ce13_jet_div_free {m : ℕ} (hm : 4 ≤ m) (x y z : ℝ)
    (hp : 0 < x ^ 2 + y ^ 2 + z ^ 2) :
    HasGrad3D (fun a b c => ce13JetVel m ![a, b, c] 0)
      (ce13JetGrad m ![x, y, z] 0 0) (ce13JetGrad m ![x, y, z] 0 1) (ce13JetGrad m ![x, y, z] 0 2) x y z ∧
    HasGrad3D (fun a b c => ce13JetVel m ![a, b, c] 1)
      (ce13JetGrad m ![x, y, z] 1 0) (ce13JetGrad m ![x, y, z] 1 1) (ce13JetGrad m ![x, y, z] 1 2) x y z ∧
    HasGrad3D (fun a b c => ce13JetVel m ![a, b, c] 2)
      (ce13JetGrad m ![x, y, z] 2 0) (ce13JetGrad m ![x, y, z] 2 1) (ce13JetGrad m ![x, y, z] 2 2) x y z ∧
    (ce13JetGrad m ![x, y, z]).trace = 0 := by
  set n : ℕ := m * m
  have hn_pos : 1 ≤ n := by dsimp [n]; nlinarith
  set r : ℝ := Real.sqrt (x ^ 2 + y ^ 2 + z ^ 2)
  have hr_eq : Real.sqrt (x ^ 2 + y ^ 2 + z ^ 2) = r := rfl
  have hr_pos : 0 < r := Real.sqrt_pos.mpr hp
  have hr_ne : r ≠ 0 := ne_of_gt hr_pos
  have hr2 : r ^ 2 = x ^ 2 + y ^ 2 + z ^ 2 := Real.sq_sqrt (le_of_lt hp)
  set c1 : ℝ := 2 * (n : ℝ) + 1
  set c2 : ℝ := -(2 * (n : ℝ) + 3)
  set Af : ℝ → ℝ := fun μ => c1 * μ ^ (2 * n) + (c2 + (m : ℝ)) * μ ^ (2 * n + 2)
  set Af' : ℝ → ℝ := fun μ =>
    (2 * (n : ℝ)) * c1 * μ ^ (2 * n - 1) + ((2 * (n : ℝ) + 2) * (c2 + (m : ℝ))) * μ ^ (2 * n + 1)
  set Bf : ℝ → ℝ := fun μ =>
    (c1 - (m : ℝ)) * μ ^ (2 * n + 1) + (c2 + (m : ℝ)) * μ ^ (2 * n + 3)
  set Bf' : ℝ → ℝ := fun μ =>
    (2 * (n : ℝ) + 1) * (c1 - (m : ℝ)) * μ ^ (2 * n) +
      (2 * (n : ℝ) + 3) * (c2 + (m : ℝ)) * μ ^ (2 * n + 2)
  have hAf_deriv : ∀ μ : ℝ, HasDerivAt Af (Af' μ) μ := fun μ => by
    have h1 := ((hasDerivAt_id μ).pow (2 * n)).const_mul c1
    have h2 := ((hasDerivAt_id μ).pow (2 * n + 2)).const_mul (c2 + (m : ℝ))
    refine (h1.add h2).congr_deriv ?_
    simp only [id_eq, mul_one, Nat.cast_mul, Nat.cast_add, Nat.cast_ofNat]
    have hsub : 2 * n + 2 - 1 = 2 * n + 1 := by omega
    rw [hsub]; ring
  have hBf_deriv : ∀ μ : ℝ, HasDerivAt Bf (Bf' μ) μ := fun μ => by
    have h1 := ((hasDerivAt_id μ).pow (2 * n + 1)).const_mul (c1 - (m : ℝ))
    have h2 := ((hasDerivAt_id μ).pow (2 * n + 3)).const_mul (c2 + (m : ℝ))
    refine (h1.add h2).congr_deriv ?_
    simp only [id_eq, mul_one, Nat.cast_mul, Nat.cast_add, Nat.cast_ofNat, Nat.cast_one]
    have hsub1 : 2 * n + 1 - 1 = 2 * n := by omega
    have hsub2 : 2 * n + 3 - 1 = 2 * n + 2 := by omega
    rw [hsub1, hsub2]; ring
  have hr_dx : HasDerivAt (fun s => Real.sqrt (s ^ 2 + y ^ 2 + z ^ 2)) (x / r) x := by
    have hq : HasDerivAt (fun s => s ^ 2 + y ^ 2 + z ^ 2) (2 * x) x := by
      have := (((hasDerivAt_id x).pow 2).add (hasDerivAt_const x (y ^ 2))).add (hasDerivAt_const x (z ^ 2))
      refine this.congr_deriv ?_; simp
    have hs := (m39_hasDerivAt_sqrt_pos hp).comp x hq
    refine hs.congr_deriv ?_; rw [hr_eq]; field_simp [hr_ne]
  have hr_dy : HasDerivAt (fun s => Real.sqrt (x ^ 2 + s ^ 2 + z ^ 2)) (y / r) y := by
    have hq : HasDerivAt (fun s => x ^ 2 + s ^ 2 + z ^ 2) (2 * y) y := by
      have := (((hasDerivAt_const y (x ^ 2)).add ((hasDerivAt_id y).pow 2)).add (hasDerivAt_const y (z ^ 2)))
      refine this.congr_deriv ?_; simp
    have hs := (m39_hasDerivAt_sqrt_pos hp).comp y hq
    refine hs.congr_deriv ?_; rw [hr_eq]; field_simp [hr_ne]
  have hr_dz : HasDerivAt (fun s => Real.sqrt (x ^ 2 + y ^ 2 + s ^ 2)) (z / r) z := by
    have hq : HasDerivAt (fun s => x ^ 2 + y ^ 2 + s ^ 2) (2 * z) z := by
      have := (hasDerivAt_const z (x ^ 2 + y ^ 2)).add ((hasDerivAt_id z).pow 2)
      refine this.congr_deriv ?_; simp
    have hs := (m39_hasDerivAt_sqrt_pos hp).comp z hq
    refine hs.congr_deriv ?_; rw [hr_eq]; field_simp [hr_ne]
  have hμ_dx : HasDerivAt (fun s => z / Real.sqrt (s ^ 2 + y ^ 2 + z ^ 2)) (-(z / r) * (x / r) / r) x := by
    have hd := (hasDerivAt_const x z).div hr_dx hr_ne
    refine hd.congr_deriv ?_; rw [hr_eq]; field_simp [hr_ne]; ring
  have hμ_dy : HasDerivAt (fun s => z / Real.sqrt (x ^ 2 + s ^ 2 + z ^ 2)) (-(z / r) * (y / r) / r) y := by
    have hd := (hasDerivAt_const y z).div hr_dy hr_ne
    refine hd.congr_deriv ?_; rw [hr_eq]; field_simp [hr_ne]; ring
  have hμ_dz : HasDerivAt (fun s => s / Real.sqrt (x ^ 2 + y ^ 2 + s ^ 2)) ((1 - (z / r) ^ 2) / r) z := by
    have hd := (hasDerivAt_id z).div hr_dz hr_ne
    refine hd.congr_deriv ?_; simp only [id_eq]; rw [hr_eq]; field_simp [hr_ne]
  have hopen_x : ∀ᶠ s in nhds x, 0 < s ^ 2 + y ^ 2 + z ^ 2 :=
    (isOpen_lt continuous_const (by fun_prop : Continuous fun s => s ^ 2 + y ^ 2 + z ^ 2)).mem_nhds hp
  have hopen_y : ∀ᶠ s in nhds y, 0 < x ^ 2 + s ^ 2 + z ^ 2 :=
    (isOpen_lt continuous_const (by fun_prop : Continuous fun s => x ^ 2 + s ^ 2 + z ^ 2)).mem_nhds hp
  have hopen_z : ∀ᶠ s in nhds z, 0 < x ^ 2 + y ^ 2 + s ^ 2 :=
    (isOpen_lt continuous_const (by fun_prop : Continuous fun s => x ^ 2 + y ^ 2 + s ^ 2)).mem_nhds hp
  have hvel_eq : ∀ a b c : ℝ, 0 < a ^ 2 + b ^ 2 + c ^ 2 →
      let R := Real.sqrt (a ^ 2 + b ^ 2 + c ^ 2)
      ce13JetVel m ![a, b, c] 0 = a * R ^ (m - 3) * Af (c / R) ∧
      ce13JetVel m ![a, b, c] 1 = b * R ^ (m - 3) * Af (c / R) ∧
      ce13JetVel m ![a, b, c] 2 = R ^ (m - 2) * Bf (c / R) := by
    intro a b c habc
    dsimp only
    set R := Real.sqrt (a ^ 2 + b ^ 2 + c ^ 2)
    have hReq : Real.sqrt (a ^ 2 + b ^ 2 + c ^ 2) = R := rfl
    have hRne : R ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr habc)
    have hvsq : vecSqNorm ![a, b, c] = a ^ 2 + b ^ 2 + c ^ 2 := by simp [m39_vecSqNorm_expand]
    have hpow_div : R ^ (m - 2) / R = R ^ (m - 3) := by
      have hm2 : m - 2 = (m - 3) + 1 := by omega
      rw [hm2, pow_succ, mul_div_cancel_right₀ _ hRne]
    refine ⟨?_, ?_, ?_⟩
    · simp only [ce13JetVel, hvsq, hReq, hRne, ↓reduceIte, Matrix.cons_val_zero, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons]
      have : R ^ (m - 2) * ((2 * (n : ℝ) + 1) * (c / R) ^ (2 * n) -
            (2 * (n : ℝ) + 3) * (c / R) ^ (2 * n + 2) + (m : ℝ) * (c / R) ^ (2 * n + 2)) * (a / R) =
          a * (R ^ (m - 2) / R) * Af (c / R) := by dsimp [Af, c1, c2]; ring
      rw [this, hpow_div]
    · simp only [ce13JetVel, hvsq, hReq, hRne, ↓reduceIte, Matrix.cons_val_one, Matrix.cons_val_zero,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
      have : R ^ (m - 2) * ((2 * (n : ℝ) + 1) * (c / R) ^ (2 * n) -
            (2 * (n : ℝ) + 3) * (c / R) ^ (2 * n + 2) + (m : ℝ) * (c / R) ^ (2 * n + 2)) * (b / R) =
          b * (R ^ (m - 2) / R) * Af (c / R) := by dsimp [Af, c1, c2]; ring
      rw [show m * m = n from rfl, this, hpow_div]
    · simp only [ce13JetVel, hvsq, hReq, hRne, ↓reduceIte, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons]
      congr 1; dsimp [Bf, c1, c2]; ring
  have hAf_match : Af (z / r) =
      (c1 * (z / r) ^ (2 * n) + c2 * (z / r) ^ (2 * n + 2)) + (m : ℝ) * (z / r) ^ (2 * n + 2) := by
    dsimp [Af]; ring
  have hAf'_match : Af' (z / r) =
      ((2 * (n : ℝ)) * c1 * (z / r) ^ (2 * n - 1) + (2 * (n : ℝ) + 2) * c2 * (z / r) ^ (2 * n + 1)) +
        (m : ℝ) * (2 * (n : ℝ) + 2) * (z / r) ^ (2 * n + 1) := by
    dsimp [Af']; ring
  have hBf_match : Bf (z / r) =
      (c1 * (z / r) ^ (2 * n) + c2 * (z / r) ^ (2 * n + 2)) * (z / r) -
        (m : ℝ) * (z / r) ^ (2 * n + 1) * (1 - (z / r) ^ 2) := by
    dsimp [Bf]; ring
  have hBf'_match : Bf' (z / r) =
      ((2 * (n : ℝ)) * c1 * (z / r) ^ (2 * n - 1) + (2 * (n : ℝ) + 2) * c2 * (z / r) ^ (2 * n + 1)) * (z / r) +
        (c1 * (z / r) ^ (2 * n) + c2 * (z / r) ^ (2 * n + 2)) -
        (m : ℝ) * ((2 * (n : ℝ) + 1) * (z / r) ^ (2 * n) - (2 * (n : ℝ) + 3) * (z / r) ^ (2 * n + 2)) := by
    have hpow : (z / r) ^ (2 * n - 1) * (z / r) = (z / r) ^ (2 * n) := by
      have h2n : 2 * n = (2 * n - 1) + 1 := by omega
      conv_rhs => rw [h2n, pow_succ]
    dsimp [Bf', c1, c2]
    linear_combination (-2 * (n : ℝ) * (2 * (n : ℝ) + 1)) * hpow
  have hcast_m3 : ((m - 3 : ℕ) : ℝ) = (m : ℝ) - 3 := by rw [Nat.cast_sub (by omega : 3 ≤ m)]; norm_num
  have hcast_m2 : ((m - 2 : ℕ) : ℝ) = (m : ℝ) - 2 := by rw [Nat.cast_sub (by omega : 2 ≤ m)]; norm_num
  have hsub_m3 : m - 3 - 1 = m - 4 := by omega
  have hsub_m2 : m - 2 - 1 = m - 3 := by omega
  have hvsq0 : vecSqNorm ![x, y, z] = x ^ 2 + y ^ 2 + z ^ 2 := by simp [m39_vecSqNorm_expand]
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩, ?_⟩
  · have hd := (((hasDerivAt_id x).mul (hr_dx.pow (m - 3))).mul ((hAf_deriv (z / r)).comp x hμ_dx))
    refine (hd.congr_of_eventuallyEq (hopen_x.mono fun s hs => (hvel_eq s y z hs).1)).congr_deriv ?_
    simp only [ce13JetGrad, hvsq0, hr_eq, hr_ne, ↓reduceIte, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, id_eq, one_mul, hsub_m3, hcast_m3,
      Function.comp_apply, Pi.mul_apply, Pi.pow_apply]
    rw [← hAf_match, ← hAf'_match]; ring
  · have hd := (((hasDerivAt_const y x).mul (hr_dy.pow (m - 3))).mul ((hAf_deriv (z / r)).comp y hμ_dy))
    refine (hd.congr_of_eventuallyEq (hopen_y.mono fun s hs => (hvel_eq x s z hs).1)).congr_deriv ?_
    simp only [ce13JetGrad, hvsq0, hr_eq, hr_ne, ↓reduceIte, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons,
      zero_mul, zero_add, hsub_m3, hcast_m3, Function.comp_apply, Pi.mul_apply, Pi.pow_apply,
      show ¬((1 : Fin 3) = 0) by decide]
    rw [← hAf_match, ← hAf'_match]; ring
  · have hd := (((hasDerivAt_const z x).mul (hr_dz.pow (m - 3))).mul ((hAf_deriv (z / r)).comp z hμ_dz))
    refine (hd.congr_of_eventuallyEq (hopen_z.mono fun s hs => (hvel_eq x y s hs).1)).congr_deriv ?_
    simp only [ce13JetGrad, hvsq0, hr_eq, hr_ne, ↓reduceIte, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons,
      zero_mul, zero_add, hsub_m3, hcast_m3, Function.comp_apply, Pi.mul_apply, Pi.pow_apply,
      show ¬((2 : Fin 3) = 0) by decide]
    rw [← hAf_match, ← hAf'_match]; ring
  · have hd := (((hasDerivAt_const x y).mul (hr_dx.pow (m - 3))).mul ((hAf_deriv (z / r)).comp x hμ_dx))
    refine (hd.congr_of_eventuallyEq (hopen_x.mono fun s hs => (hvel_eq s y z hs).2.1)).congr_deriv ?_
    simp only [ce13JetGrad, hvsq0, hr_eq, hr_ne, ↓reduceIte, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons,
      zero_mul, zero_add, hsub_m3, hcast_m3, Function.comp_apply, Pi.mul_apply, Pi.pow_apply,
      show ¬((0 : Fin 3) = 1) by decide]
    rw [← hAf_match, ← hAf'_match]; ring
  · have hd := (((hasDerivAt_id y).mul (hr_dy.pow (m - 3))).mul ((hAf_deriv (z / r)).comp y hμ_dy))
    refine (hd.congr_of_eventuallyEq (hopen_y.mono fun s hs => (hvel_eq x s z hs).2.1)).congr_deriv ?_
    simp only [ce13JetGrad, hvsq0, hr_eq, hr_ne, ↓reduceIte, Matrix.of_apply, Matrix.cons_val_one,
      Matrix.cons_val_zero, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, id_eq, one_mul,
      hsub_m3, hcast_m3, Function.comp_apply, Pi.mul_apply, Pi.pow_apply]
    rw [show m * m = n from rfl, ← hAf_match, ← hAf'_match]; ring
  · have hd := (((hasDerivAt_const z y).mul (hr_dz.pow (m - 3))).mul ((hAf_deriv (z / r)).comp z hμ_dz))
    refine (hd.congr_of_eventuallyEq (hopen_z.mono fun s hs => (hvel_eq x y s hs).2.1)).congr_deriv ?_
    simp only [ce13JetGrad, hvsq0, hr_eq, hr_ne, ↓reduceIte, Matrix.of_apply, Matrix.cons_val_one,
      Matrix.cons_val_zero, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons,
      zero_mul, zero_add, hsub_m3, hcast_m3, Function.comp_apply, Pi.mul_apply, Pi.pow_apply,
      show ¬((2 : Fin 3) = 1) by decide]
    rw [show m * m = n from rfl, ← hAf_match, ← hAf'_match]; ring
  · have hd := (hr_dx.pow (m - 2)).mul ((hBf_deriv (z / r)).comp x hμ_dx)
    refine (hd.congr_of_eventuallyEq (hopen_x.mono fun s hs => (hvel_eq s y z hs).2.2)).congr_deriv ?_
    simp only [ce13JetGrad, hvsq0, hr_eq, hr_ne, ↓reduceIte, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, hsub_m2, hcast_m2,
      Function.comp_apply, Pi.pow_apply]
    rw [show m * m = n from rfl, ← hBf_match, ← hBf'_match]; ring
  · have hd := (hr_dy.pow (m - 2)).mul ((hBf_deriv (z / r)).comp y hμ_dy)
    refine (hd.congr_of_eventuallyEq (hopen_y.mono fun s hs => (hvel_eq x s z hs).2.2)).congr_deriv ?_
    simp only [ce13JetGrad, hvsq0, hr_eq, hr_ne, ↓reduceIte, Matrix.of_apply, Matrix.cons_val_one,
      Matrix.cons_val_zero, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, hsub_m2,
      hcast_m2, Function.comp_apply, Pi.pow_apply]
    rw [show m * m = n from rfl, ← hBf_match, ← hBf'_match]; ring
  · have hd := (hr_dz.pow (m - 2)).mul ((hBf_deriv (z / r)).comp z hμ_dz)
    refine (hd.congr_of_eventuallyEq (hopen_z.mono fun s hs => (hvel_eq x y s hs).2.2)).congr_deriv ?_
    simp only [ce13JetGrad, hvsq0, hr_eq, hr_ne, ↓reduceIte, Matrix.of_apply, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons, hsub_m2, hcast_m2,
      Function.comp_apply, Pi.pow_apply]
    rw [← hBf_match, ← hBf'_match]; ring
  · rw [m39_trace_expand]
    simp only [ce13JetGrad, hvsq0, hr_eq, hr_ne, ↓reduceIte, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
    rw [← hAf_match, ← hAf'_match, ← hBf_match, ← hBf'_match]
    have hrm2 : r ^ (m - 2) = r * r ^ (m - 3) := by
      have : m - 2 = (m - 3) + 1 := by omega
      rw [this, pow_succ']
    have hrm3 : r ^ (m - 3) = r * r ^ (m - 4) := by
      have : m - 3 = (m - 4) + 1 := by omega
      rw [this, pow_succ']
    have hxy : x ^ 2 + y ^ 2 = r ^ 2 - z ^ 2 := by linarith
    have hpow_n : (z / r) ^ (2 * n - 1) * (z / r) = (z / r) ^ (2 * n) := by
      have h2n : 2 * n = (2 * n - 1) + 1 := by omega
      conv_rhs => rw [h2n, pow_succ]
    rw [hrm2, hrm3]
    set μ := z / r
    have hz : z = r * μ := by dsimp [μ]; field_simp [hr_ne]
    dsimp [Af, Af', Bf, Bf', c1, c2]
    have hxy_sub : x ^ 2 + y ^ 2 = r ^ 2 * (1 - μ ^ 2) := by rw [hxy, hz]; ring
    field_simp [hr_ne]
    have hpow2 : μ ^ (2 * n + 1) = μ ^ (2 * n) * μ := by rw [pow_succ]
    have hpow3 : μ ^ (2 * n + 2) = μ ^ (2 * n) * μ ^ 2 := by rw [pow_add]
    have hpow4 : μ ^ (2 * n + 3) = μ ^ (2 * n) * μ ^ 3 := by rw [pow_add]
    linear_combination
      (r ^ (m - 4) * ((m : ℝ) - 3) * ((2 * (n : ℝ) + 1) * μ ^ (2 * n) + (-(2 * (n : ℝ) + 3) + (m : ℝ)) * μ ^ (2 * n + 2)) -
        r ^ (m - 4) * μ * ((2 * (n : ℝ)) * (2 * (n : ℝ) + 1) * μ ^ (2 * n - 1) + (2 * (n : ℝ) + 2) * (-(2 * (n : ℝ) + 3) + (m : ℝ)) * μ ^ (2 * n + 1))) * hxy_sub +
      (-r ^ 2 * r ^ (m - 4) * (1 - μ ^ 2) * (2 * (n : ℝ)) * (2 * (n : ℝ) + 1)) * hpow_n +
      (r ^ 2 * r ^ (m - 4) * (2 * (n : ℝ) + 1 - (m : ℝ)) * ((m : ℝ) - 2) * μ) * hpow2 +
      (-r ^ 2 * r ^ (m - 4) * (2 * (n : ℝ) + 2) * (-(2 * (n : ℝ) + 3) + (m : ℝ)) * (1 - μ ^ 2) * μ) * hpow2 +
      (r ^ 2 * r ^ (m - 4) * ((m : ℝ) + (2 * (n : ℝ) + 3) * (1 - μ ^ 2)) * (-(2 * (n : ℝ) + 3) + (m : ℝ))) * hpow3 +
      (r ^ 2 * r ^ (m - 4) * ((m : ℝ) - 2) * (-(2 * (n : ℝ) + 3) + (m : ℝ)) * μ) * hpow4

private lemma m39_ce13_grad_hsNormSq {m : ℕ} (hm : 4 ≤ m) {ρ μ φ : ℝ}
    (hρ : 0 < ρ) (hμ : μ ∈ Set.uIcc (-1 : ℝ) 1) :
    hsNormSq (ce13JetGrad m (sphPoint ρ μ φ)) = ρ ^ (2 * m - 6) * ce13JetGradSqMu m μ := by
  have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by
    simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
  set s := Real.sqrt (1 - μ ^ 2)
  have hs2 : s ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith)
  have hcs : (Real.cos φ) ^ 2 + (Real.sin φ) ^ 2 = 1 := by linarith [Real.sin_sq_add_cos_sq φ]
  have hsq : vecSqNorm (sphPoint ρ μ φ) = ρ ^ 2 := m39_sphPoint_sqNorm ρ hμ φ
  have hr : Real.sqrt (vecSqNorm (sphPoint ρ μ φ)) = ρ := by rw [hsq, Real.sqrt_sq (le_of_lt hρ)]
  have hρne : ρ ≠ 0 := ne_of_gt hρ
  have hrm2 : ρ ^ (m - 2) = ρ * ρ ^ (m - 3) := by
    have : m - 2 = (m - 3) + 1 := by omega
    rw [this, pow_succ']
  have hrm3 : ρ ^ (m - 3) = ρ * ρ ^ (m - 4) := by
    have : m - 3 = (m - 4) + 1 := by omega
    rw [this, pow_succ']
  have hpow_sq : (ρ ^ (m - 3)) ^ 2 = ρ ^ (2 * m - 6) := by
    rw [← pow_mul]; congr 1; omega
  set n : ℕ := m * m
  set c1 : ℝ := 2 * (n : ℝ) + 1
  set c2 : ℝ := -(2 * (n : ℝ) + 3)
  set Hp : ℝ := c1 * μ ^ (2 * n) + c2 * μ ^ (2 * n + 2)
  set Hpp : ℝ := (2 * (n : ℝ)) * c1 * μ ^ (2 * n - 1) + (2 * (n : ℝ) + 2) * c2 * μ ^ (2 * n + 1)
  set u : ℝ := μ ^ (2 * n)
  have hu1 : μ ^ (2 * n + 1) = μ * u := by dsimp [u]; rw [pow_succ]; ring
  have hu2 : μ ^ (2 * n + 2) = μ ^ 2 * u := by dsimp [u]; rw [pow_add]; ring
  have hu4 : μ ^ (4 * n + 2) = μ ^ 2 * u ^ 2 := by
    dsimp [u]; rw [pow_add, show 4 * n = 2 * n * 2 by omega, pow_mul]; ring
  have hnz : sphPoint ρ μ φ 2 / ρ = μ := by
    simp only [sphPoint, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
    exact mul_div_cancel_left₀ μ hρne
  have hnx : sphPoint ρ μ φ 0 / ρ = s * Real.cos φ := by
    simp only [sphPoint, Matrix.cons_val_zero]; dsimp [s]; field_simp [hρne]
  have hny : sphPoint ρ μ φ 1 / ρ = s * Real.sin φ := by
    simp only [sphPoint, Matrix.cons_val_one, Matrix.cons_val_zero]; dsimp [s]; field_simp [hρne]
  set A : ℝ := Hp + (m : ℝ) * μ ^ 2 * u
  set Ap : ℝ := Hpp + (m : ℝ) * (2 * (n : ℝ) + 2) * μ * u
  set B : ℝ := Hp * μ - (m : ℝ) * μ * (1 - μ ^ 2) * u
  set Bp : ℝ := Hpp * μ + Hp - (m : ℝ) * ((2 * (n : ℝ) + 1) * u - (2 * (n : ℝ) + 3) * (μ ^ 2 * u))
  set j00 : ℝ := A + (s * Real.cos φ) * (((m : ℝ) - 3) * A * (s * Real.cos φ) + Ap * (-μ * (s * Real.cos φ)))
  set j01 : ℝ := (s * Real.cos φ) * (((m : ℝ) - 3) * A * (s * Real.sin φ) + Ap * (-μ * (s * Real.sin φ)))
  set j02 : ℝ := (s * Real.cos φ) * (((m : ℝ) - 3) * A * μ + Ap * (1 - μ ^ 2))
  set j10 : ℝ := (s * Real.sin φ) * (((m : ℝ) - 3) * A * (s * Real.cos φ) + Ap * (-μ * (s * Real.cos φ)))
  set j11 : ℝ := A + (s * Real.sin φ) * (((m : ℝ) - 3) * A * (s * Real.sin φ) + Ap * (-μ * (s * Real.sin φ)))
  set j12 : ℝ := (s * Real.sin φ) * (((m : ℝ) - 3) * A * μ + Ap * (1 - μ ^ 2))
  set j20 : ℝ := ((m : ℝ) - 2) * B * (s * Real.cos φ) + Bp * (-μ * (s * Real.cos φ))
  set j21 : ℝ := ((m : ℝ) - 2) * B * (s * Real.sin φ) + Bp * (-μ * (s * Real.sin φ))
  set j22 : ℝ := ((m : ℝ) - 2) * B * μ + Bp * (1 - μ ^ 2)
  have he00 : ce13JetGrad m (sphPoint ρ μ φ) 0 0 = ρ ^ (m - 3) * j00 := by
    simp only [ce13JetGrad, hr, hρne, ↓reduceIte, hnz, hnx, hny, Matrix.of_apply, Matrix.cons_val_zero]
    have hx : sphPoint ρ μ φ 0 = ρ * (s * Real.cos φ) := by simp [sphPoint, s]; ring
    rw [hx, hrm3]; dsimp only [j00, A, Ap, Hp, Hpp, c1, c2]; rw [show m * m = n from rfl, hu1, hu2]; field_simp [hρne]
  have he01 : ce13JetGrad m (sphPoint ρ μ φ) 0 1 = ρ ^ (m - 3) * j01 := by
    simp only [ce13JetGrad, hr, hρne, ↓reduceIte, hnz, hnx, hny, Matrix.of_apply,
      Matrix.cons_val_one, Matrix.cons_val_zero, show ¬((1 : Fin 3) = 0) by decide]
    have hx : sphPoint ρ μ φ 0 = ρ * (s * Real.cos φ) := by simp [sphPoint, s]; ring
    rw [hx, hrm3]; dsimp only [j01, A, Ap, Hp, Hpp, c1, c2]; rw [show m * m = n from rfl, hu1, hu2]; field_simp [hρne]; ring
  have he02 : ce13JetGrad m (sphPoint ρ μ φ) 0 2 = ρ ^ (m - 3) * j02 := by
    simp only [ce13JetGrad, hr, hρne, ↓reduceIte, hnz, hnx, hny, Matrix.of_apply,
      Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, show ¬((2 : Fin 3) = 0) by decide]
    have hx : sphPoint ρ μ φ 0 = ρ * (s * Real.cos φ) := by simp [sphPoint, s]; ring
    rw [hx, hrm3]; dsimp only [j02, A, Ap, Hp, Hpp, c1, c2]; rw [show m * m = n from rfl, hu1, hu2]; field_simp [hρne]; ring
  have he10 : ce13JetGrad m (sphPoint ρ μ φ) 1 0 = ρ ^ (m - 3) * j10 := by
    simp only [ce13JetGrad, hr, hρne, ↓reduceIte, hnz, hnx, hny, Matrix.of_apply,
      Matrix.cons_val_zero, show ¬((0 : Fin 3) = 1) by decide]
    have hy : sphPoint ρ μ φ 1 = ρ * (s * Real.sin φ) := by simp [sphPoint, s]; ring
    rw [hy, hrm3]; dsimp only [j10, A, Ap, Hp, Hpp, c1, c2]; rw [show m * m = n from rfl, hu1, hu2]; field_simp [hρne]; ring
  have he11 : ce13JetGrad m (sphPoint ρ μ φ) 1 1 = ρ ^ (m - 3) * j11 := by
    simp only [ce13JetGrad, hr, hρne, ↓reduceIte, hnz, hnx, hny, Matrix.of_apply,
      Matrix.cons_val_one, Matrix.cons_val_zero]
    have hy : sphPoint ρ μ φ 1 = ρ * (s * Real.sin φ) := by simp [sphPoint, s]; ring
    rw [hy, hrm3]; dsimp only [j11, A, Ap, Hp, Hpp, c1, c2]; rw [show m * m = n from rfl, hu1, hu2]; field_simp [hρne]
  have he12 : ce13JetGrad m (sphPoint ρ μ φ) 1 2 = ρ ^ (m - 3) * j12 := by
    simp only [ce13JetGrad, hr, hρne, ↓reduceIte, hnz, hnx, hny, Matrix.of_apply,
      Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, show ¬((2 : Fin 3) = 1) by decide]
    have hy : sphPoint ρ μ φ 1 = ρ * (s * Real.sin φ) := by simp [sphPoint, s]; ring
    rw [hy, hrm3]; dsimp only [j12, A, Ap, Hp, Hpp, c1, c2]; rw [show m * m = n from rfl, hu1, hu2]; field_simp [hρne]; ring
  have he20 : ce13JetGrad m (sphPoint ρ μ φ) 2 0 = ρ ^ (m - 3) * j20 := by
    simp only [ce13JetGrad, hr, hρne, ↓reduceIte, hnz, hnx, hny, Matrix.of_apply, Matrix.cons_val_zero]
    rw [hrm2]; dsimp only [j20, B, Bp, Hp, Hpp, c1, c2]; rw [show m * m = n from rfl, hu1, hu2]; field_simp [hρne]; ring
  have he21 : ce13JetGrad m (sphPoint ρ μ φ) 2 1 = ρ ^ (m - 3) * j21 := by
    simp only [ce13JetGrad, hr, hρne, ↓reduceIte, hnz, hnx, hny, Matrix.of_apply,
      Matrix.cons_val_one, Matrix.cons_val_zero]
    rw [hrm2]; dsimp only [j21, B, Bp, Hp, Hpp, c1, c2]; rw [show m * m = n from rfl, hu1, hu2]; field_simp [hρne]; ring
  have he22 : ce13JetGrad m (sphPoint ρ μ φ) 2 2 = ρ ^ (m - 3) * j22 := by
    simp only [ce13JetGrad, hr, hρne, ↓reduceIte, hnz, hnx, hny, Matrix.of_apply,
      Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
    rw [hrm2]; dsimp only [j22, B, Bp, Hp, Hpp, c1, c2]; rw [show m * m = n from rfl, hu1, hu2]; field_simp [hρne]; ring
  have hkey : j00 ^ 2 + j01 ^ 2 + j02 ^ 2 + j10 ^ 2 + j11 ^ 2 + j12 ^ 2 + j20 ^ 2 + j21 ^ 2 + j22 ^ 2 =
      ce13JetGradSqMu m μ := by
    set P := (((m : ℝ) - 3) * A - μ * Ap) * s ^ 2
    set Q := (((m : ℝ) - 3) * A * μ + Ap * (1 - μ ^ 2)) * s
    set R := (((m : ℝ) - 2) * B - μ * Bp) * s
    set S := ((m : ℝ) - 2) * B * μ + Bp * (1 - μ ^ 2)
    have hrot :
        j00 ^ 2 + j01 ^ 2 + j02 ^ 2 + j10 ^ 2 + j11 ^ 2 + j12 ^ 2 + j20 ^ 2 + j21 ^ 2 + j22 ^ 2 =
        A ^ 2 + (A + P) ^ 2 + Q ^ 2 + R ^ 2 + S ^ 2 := by
      have h1 : j00 ^ 2 + j01 ^ 2 + j02 ^ 2 + j10 ^ 2 + j11 ^ 2 + j12 ^ 2 + j20 ^ 2 + j21 ^ 2 + j22 ^ 2 =
          2 * A ^ 2 + 2 * A * P * ((Real.cos φ) ^ 2 + (Real.sin φ) ^ 2) +
          P ^ 2 * ((Real.cos φ) ^ 2 + (Real.sin φ) ^ 2) ^ 2 +
          (Q ^ 2 + R ^ 2) * ((Real.cos φ) ^ 2 + (Real.sin φ) ^ 2) + S ^ 2 := by
        dsimp only [j00, j01, j02, j10, j11, j12, j20, j21, j22, P, Q, R, S]; ring
      rw [h1, hcs]; ring
    rw [hrot]
    have hs4 : s ^ 4 = (1 - μ ^ 2) ^ 2 := by rw [show s ^ 4 = (s ^ 2) ^ 2 by ring, hs2]
    dsimp only [ce13JetGradSqMu, P, Q, R, S, A, Ap, B, Bp]
    have hHp_eq : (2 * (n : ℝ) + 1) * μ ^ (2 * n) + -(2 * (n : ℝ) + 3) * μ ^ (2 * n + 2) = Hp := rfl
    have hHpp_eq : (2 * (n : ℝ)) * (2 * (n : ℝ) + 1) * μ ^ (2 * n - 1) +
        (2 * (n : ℝ) + 2) * -(2 * (n : ℝ) + 3) * μ ^ (2 * n + 1) = Hpp := rfl
    rw [show m * m = n from rfl, hHp_eq, hHpp_eq, hu1, hu2, hu4]
    have hu_eq : μ ^ (2 * n) = u := rfl
    rw [hu_eq]
    linear_combination
      (2 * (Hp + (m : ℝ) * μ ^ 2 * u) * (((m : ℝ) - 3) * (Hp + (m : ℝ) * μ ^ 2 * u) -
        μ * (Hpp + (m : ℝ) * (2 * (n : ℝ) + 2) * μ * u))) * hs2 +
      ((((m : ℝ) - 3) * (Hp + (m : ℝ) * μ ^ 2 * u) -
        μ * (Hpp + (m : ℝ) * (2 * (n : ℝ) + 2) * μ * u)) ^ 2) * hs4 +
      ((((m : ℝ) - 3) * (Hp + (m : ℝ) * μ ^ 2 * u) * μ +
        (Hpp + (m : ℝ) * (2 * (n : ℝ) + 2) * μ * u) * (1 - μ ^ 2)) ^ 2) * hs2 +
      ((((m : ℝ) - 2) * (Hp * μ - (m : ℝ) * μ * (1 - μ ^ 2) * u) -
        μ * (Hpp * μ + Hp - (m : ℝ) * ((2 * (n : ℝ) + 1) * u - (2 * (n : ℝ) + 3) * (μ ^ 2 * u)))) ^ 2) * hs2
  rw [m39_hsNormSq_expand, he00, he01, he02, he10, he11, he12, he20, he21, he22, ← hpow_sq]
  calc _ = (ρ ^ (m - 3)) ^ 2 * (j00 ^ 2 + j01 ^ 2 + j02 ^ 2 + j10 ^ 2 + j11 ^ 2 + j12 ^ 2 +
            j20 ^ 2 + j21 ^ 2 + j22 ^ 2) := by ring
    _ = (ρ ^ (m - 3)) ^ 2 * ce13JetGradSqMu m μ := by rw [hkey]

private lemma m39_ce13_jet_sph_eval {m : ℕ} (_hm : 4 ≤ m) {ρ μ φ : ℝ}
    (hρ : 0 < ρ) (hμ : μ ∈ Set.uIcc (-1 : ℝ) 1) :
    let n := m * m
    let Hp := (2 * (n : ℝ) + 1) * μ ^ (2 * n) - (2 * (n : ℝ) + 3) * μ ^ (2 * n + 2)
    vecDot (ce13JetVel m (sphPoint ρ μ φ)) (sphUnitVec μ φ) = ρ ^ (m - 2) * Hp ∧
    vecSqNorm (ce13JetVel m (sphPoint ρ μ φ)) =
      ρ ^ (2 * (m - 2)) * (Hp ^ 2 + (m : ℝ) ^ 2 * μ ^ (4 * n + 2) * (1 - μ ^ 2)) := by
  dsimp only
  set n : ℕ := m * m
  set Hp : ℝ := (2 * (n : ℝ) + 1) * μ ^ (2 * n) - (2 * (n : ℝ) + 3) * μ ^ (2 * n + 2)
  have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by
    simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
  have hs2 : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith)
  have hcs := Real.sin_sq_add_cos_sq φ
  have hr : Real.sqrt (vecSqNorm (sphPoint ρ μ φ)) = ρ := by
    rw [m39_sphPoint_sqNorm ρ hμ φ, Real.sqrt_sq (le_of_lt hρ)]
  have hρne : ρ ≠ 0 := ne_of_gt hρ
  have hnz : sphPoint ρ μ φ 2 / ρ = μ := by
    simp only [sphPoint, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
    exact mul_div_cancel_left₀ μ hρne
  have hnx : sphPoint ρ μ φ 0 / ρ = Real.sqrt (1 - μ ^ 2) * Real.cos φ := by
    simp only [sphPoint, Matrix.cons_val_zero]; field_simp [hρne]
  have hny : sphPoint ρ μ φ 1 / ρ = Real.sqrt (1 - μ ^ 2) * Real.sin φ := by
    simp only [sphPoint, Matrix.cons_val_one, Matrix.cons_val_zero]; field_simp [hρne]
  have h1 : (Real.sqrt (1 - μ ^ 2) * Real.cos φ) ^ 2 +
      (Real.sqrt (1 - μ ^ 2) * Real.sin φ) ^ 2 = 1 - μ ^ 2 := by
    nlinarith [mul_pow (Real.sqrt (1 - μ ^ 2)) (Real.cos φ) 2,
      mul_pow (Real.sqrt (1 - μ ^ 2)) (Real.sin φ) 2]
  have hmu_pow : (μ ^ (2 * n + 1)) ^ 2 = μ ^ (4 * n + 2) := by rw [← pow_mul]; congr 1; omega
  have hmu_pow2 : μ ^ (2 * n + 2) = μ * μ ^ (2 * n + 1) := by rw [pow_succ']
  have hpow2 : (ρ ^ (m - 2)) ^ 2 = ρ ^ (2 * (m - 2)) := by rw [← pow_mul, mul_comm]
  refine ⟨?_, ?_⟩
  · rw [m39_vecDot_expand]
    simp only [ce13JetVel, hr, hρne, ↓reduceIte, hnz, hnx, hny, sphUnitVec,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons]
    set A := ρ ^ (m - 2) * (Hp + (m : ℝ) * μ ^ (2 * n + 2))
    set B := ρ ^ (m - 2) * (Hp * μ - (m : ℝ) * μ ^ (2 * n + 1) * (1 - μ ^ 2))
    calc A * (Real.sqrt (1 - μ ^ 2) * Real.cos φ) * (Real.sqrt (1 - μ ^ 2) * Real.cos φ) +
        A * (Real.sqrt (1 - μ ^ 2) * Real.sin φ) * (Real.sqrt (1 - μ ^ 2) * Real.sin φ) + B * μ
        = A * ((Real.sqrt (1 - μ ^ 2) * Real.cos φ) ^ 2 +
            (Real.sqrt (1 - μ ^ 2) * Real.sin φ) ^ 2) + B * μ := by ring
      _ = A * (1 - μ ^ 2) + B * μ := by rw [h1]
      _ = ρ ^ (m - 2) * Hp := by dsimp [A, B]; rw [hmu_pow2]; ring
  · rw [m39_vecSqNorm_expand]
    simp only [ce13JetVel, hr, hρne, ↓reduceIte, hnz, hnx, hny,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons]
    set A := ρ ^ (m - 2) * (Hp + (m : ℝ) * μ ^ (2 * n + 2))
    set B := ρ ^ (m - 2) * (Hp * μ - (m : ℝ) * μ ^ (2 * n + 1) * (1 - μ ^ 2))
    calc (A * (Real.sqrt (1 - μ ^ 2) * Real.cos φ)) ^ 2 +
        (A * (Real.sqrt (1 - μ ^ 2) * Real.sin φ)) ^ 2 + B ^ 2
        = A ^ 2 * ((Real.sqrt (1 - μ ^ 2) * Real.cos φ) ^ 2 +
            (Real.sqrt (1 - μ ^ 2) * Real.sin φ) ^ 2) + B ^ 2 := by ring
      _ = A ^ 2 * (1 - μ ^ 2) + B ^ 2 := by rw [h1]
      _ = (ρ ^ (m - 2)) ^ 2 * (Hp ^ 2 + (m : ℝ) ^ 2 * (μ ^ (2 * n + 1)) ^ 2 * (1 - μ ^ 2)) := by
          dsimp [A, B]; rw [hmu_pow2]; ring
      _ = ρ ^ (2 * (m - 2)) * (Hp ^ 2 + (m : ℝ) ^ 2 * μ ^ (4 * n + 2) * (1 - μ ^ 2)) := by
          rw [hpow2, hmu_pow]

private lemma m39_ce13_jet_mean {m : ℕ} (_hm : 4 ≤ m) :
    ballMeanVel 1 (ce13JetVel m) = 0 := by
  set n : ℕ := m * m
  ext i; fin_cases i
  · change (3 / (4 * Real.pi * 1 ^ 3)) * ballInt3D 1 (fun x => ce13JetVel m x 0) = 0
    suffices h0 : ballInt3D 1 (fun x => ce13JetVel m x 0) = 0 by rw [h0, mul_zero]
    unfold ballInt3D
    have hρ : ∀ ρ ∈ Set.uIcc (0 : ℝ) 1,
        (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          ρ ^ 2 * ce13JetVel m (sphPoint ρ μ φ) 0) = 0 := by
      intro ρ hρ
      have hρ0 : 0 ≤ ρ := (Set.uIcc_of_le (by norm_num : (0 : ℝ) ≤ 1) ▸ hρ).1
      by_cases hρz : ρ = 0
      · subst hρz; simp only [zero_pow (by norm_num : 2 ≠ 0), zero_mul, intervalIntegral.integral_zero]
      · have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
            (∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * ce13JetVel m (sphPoint ρ μ φ) 0) = 0 := by
          intro μ hμ
          have hpt : ∀ φ : ℝ,
              ρ ^ 2 * ce13JetVel m (sphPoint ρ μ φ) 0 =
              (ρ ^ 2 * (ρ ^ (m - 2) * ((2 * (n : ℝ) + 1) * μ ^ (2 * n) -
                (2 * (n : ℝ) + 3) * μ ^ (2 * n + 2) + (m : ℝ) * μ ^ (2 * n + 2))) *
                Real.sqrt (1 - μ ^ 2)) * Real.cos φ := fun φ => by
            have hr : Real.sqrt (vecSqNorm (sphPoint ρ μ φ)) = ρ := by
              rw [m39_sphPoint_sqNorm ρ hμ φ, Real.sqrt_sq hρ0]
            simp only [ce13JetVel, hr, hρz, ↓reduceIte]
            simp only [sphPoint, Matrix.cons_val_zero, Matrix.cons_val_two, Matrix.head_cons,
              Matrix.tail_cons, mul_div_cancel_left₀ _ hρz]
            field_simp [hρz]; ring
          simp_rw [hpt, intervalIntegral.integral_const_mul, m39_int_cos_2pi, mul_zero]
        rw [intervalIntegral.integral_congr hμ, intervalIntegral.integral_zero]
    rw [intervalIntegral.integral_congr hρ, intervalIntegral.integral_zero]
  · change (3 / (4 * Real.pi * 1 ^ 3)) * ballInt3D 1 (fun x => ce13JetVel m x 1) = 0
    suffices h0 : ballInt3D 1 (fun x => ce13JetVel m x 1) = 0 by rw [h0, mul_zero]
    unfold ballInt3D
    have hρ : ∀ ρ ∈ Set.uIcc (0 : ℝ) 1,
        (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          ρ ^ 2 * ce13JetVel m (sphPoint ρ μ φ) 1) = 0 := by
      intro ρ hρ
      have hρ0 : 0 ≤ ρ := (Set.uIcc_of_le (by norm_num : (0 : ℝ) ≤ 1) ▸ hρ).1
      by_cases hρz : ρ = 0
      · subst hρz; simp only [zero_pow (by norm_num : 2 ≠ 0), zero_mul, intervalIntegral.integral_zero]
      · have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
            (∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * ce13JetVel m (sphPoint ρ μ φ) 1) = 0 := by
          intro μ hμ
          have hpt : ∀ φ : ℝ,
              ρ ^ 2 * ce13JetVel m (sphPoint ρ μ φ) 1 =
              (ρ ^ 2 * (ρ ^ (m - 2) * ((2 * (n : ℝ) + 1) * μ ^ (2 * n) -
                (2 * (n : ℝ) + 3) * μ ^ (2 * n + 2) + (m : ℝ) * μ ^ (2 * n + 2))) *
                Real.sqrt (1 - μ ^ 2)) * Real.sin φ := fun φ => by
            have hr : Real.sqrt (vecSqNorm (sphPoint ρ μ φ)) = ρ := by
              rw [m39_sphPoint_sqNorm ρ hμ φ, Real.sqrt_sq hρ0]
            simp only [ce13JetVel, hr, hρz, ↓reduceIte]
            simp only [sphPoint, Matrix.cons_val_one, Matrix.cons_val_zero, Matrix.cons_val_two,
              Matrix.head_cons, Matrix.tail_cons, mul_div_cancel_left₀ _ hρz]
            field_simp [hρz]; ring
          simp_rw [hpt, intervalIntegral.integral_const_mul, m39_int_sin_2pi, mul_zero]
        rw [intervalIntegral.integral_congr hμ, intervalIntegral.integral_zero]
    rw [intervalIntegral.integral_congr hρ, intervalIntegral.integral_zero]
  · change (3 / (4 * Real.pi * 1 ^ 3)) * ballInt3D 1 (fun x => ce13JetVel m x 2) = 0
    suffices h0 : ballInt3D 1 (fun x => ce13JetVel m x 2) = 0 by rw [h0, mul_zero]
    unfold ballInt3D
    have hρ : ∀ ρ ∈ Set.uIcc (0 : ℝ) 1,
        (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          ρ ^ 2 * ce13JetVel m (sphPoint ρ μ φ) 2) = 0 := by
      intro ρ hρ
      have hρ0 : 0 ≤ ρ := (Set.uIcc_of_le (by norm_num : (0 : ℝ) ≤ 1) ▸ hρ).1
      by_cases hρz : ρ = 0
      · subst hρz; simp only [zero_pow (by norm_num : 2 ≠ 0), zero_mul, intervalIntegral.integral_zero]
      · have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
            (∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * ce13JetVel m (sphPoint ρ μ φ) 2) =
            (2 * Real.pi * ρ ^ 2 * ρ ^ (m - 2)) *
              (((2 * (n : ℝ) + 1) - (m : ℝ)) * μ ^ (2 * n + 1) +
                (-(2 * (n : ℝ) + 3) + (m : ℝ)) * μ ^ (2 * (n + 1) + 1)) := by
          intro μ hμ
          have hpt : ∀ φ : ℝ,
              ρ ^ 2 * ce13JetVel m (sphPoint ρ μ φ) 2 =
              ρ ^ 2 * ρ ^ (m - 2) *
                (((2 * (n : ℝ) + 1) - (m : ℝ)) * μ ^ (2 * n + 1) +
                  (-(2 * (n : ℝ) + 3) + (m : ℝ)) * μ ^ (2 * (n + 1) + 1)) := fun φ => by
            have hr : Real.sqrt (vecSqNorm (sphPoint ρ μ φ)) = ρ := by
              rw [m39_sphPoint_sqNorm ρ hμ φ, Real.sqrt_sq hρ0]
            simp only [ce13JetVel, hr, hρz, ↓reduceIte]
            simp only [sphPoint, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons,
              mul_div_cancel_left₀ _ hρz]
            have hp1 : μ ^ (2 * n + 1) = μ ^ (2 * n) * μ := by rw [pow_succ]
            have hp3 : μ ^ (2 * (n + 1) + 1) = μ ^ (2 * n + 2) * μ := by
              rw [show 2 * (n + 1) + 1 = (2 * n + 2) + 1 by omega, pow_succ]
            have hp2 : μ ^ (2 * n + 1) * μ ^ 2 = μ ^ (2 * (n + 1) + 1) := by
              rw [← pow_add, show 2 * n + 1 + 2 = 2 * (n + 1) + 1 by omega]
            calc ρ ^ 2 * (ρ ^ (m - 2) * (((2 * (n : ℝ) + 1) * μ ^ (2 * n) - (2 * (n : ℝ) + 3) * μ ^ (2 * n + 2)) * μ -
                    (m : ℝ) * μ ^ (2 * n + 1) * (1 - μ ^ 2)))
                = ρ ^ 2 * ρ ^ (m - 2) * ((2 * (n : ℝ) + 1) * (μ ^ (2 * n) * μ) -
                    (2 * (n : ℝ) + 3) * (μ ^ (2 * n + 2) * μ) -
                    (m : ℝ) * μ ^ (2 * n + 1) + (m : ℝ) * (μ ^ (2 * n + 1) * μ ^ 2)) := by ring
              _ = _ := by rw [← hp1, ← hp3, hp2]; ring
          simp_rw [hpt, intervalIntegral.integral_const, smul_eq_mul]; ring
        rw [intervalIntegral.integral_congr hμ, intervalIntegral.integral_const_mul,
          intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
            (Continuous.intervalIntegrable (by fun_prop) _ _),
          intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
          m39_int_mu_odd n, m39_int_mu_odd (n + 1)]
        ring
    rw [intervalIntegral.integral_congr hρ, intervalIntegral.integral_zero]

private lemma m39_ce13_jet_surf_energy {m : ℕ} (hm : 4 ≤ m) :
    let w := ce13JetVel m
    Real.pi / (m : ℝ) ^ 2 ≤ sphereInt3D 1 (fun y => (vecDot (w y) y) ^ 2) ∧
    sphereInt3D 1 (fun y => (vecDot (w y) y) ^ 2) ≤ (2 * Real.pi) / (m : ℝ) ^ 2 ∧
    sphereInt3D 1 (fun y => (vecDot (w y) y) ^ 2) ≤ sphereInt3D 1 (fun y => vecSqNorm (w y)) ∧
    sphereInt3D 1 (fun y => vecSqNorm (w y)) ≤ (5 * Real.pi / 2) / (m : ℝ) ^ 2 ∧
    ballVarEnergy 1 w = sphereInt3D 1 (fun y => vecSqNorm (w y)) / (2 * (2 * (m : ℝ) - 1)) ∧
    Real.pi / (4 * (m : ℝ) ^ 3) ≤ ballVarEnergy 1 w ∧
    ballVarEnergy 1 w ≤ (5 * Real.pi / 4) / (m : ℝ) ^ 3 := by
  dsimp only
  set n : ℕ := m * m
  have hm_r : (4 : ℝ) ≤ (m : ℝ) := by exact_mod_cast hm
  have hm_pos : (0 : ℝ) < (m : ℝ) := by linarith
  have hn_eq : (n : ℝ) = (m : ℝ) ^ 2 := by dsimp [n]; push_cast; ring
  have hn_ge : (16 : ℝ) ≤ (n : ℝ) := by rw [hn_eq]; nlinarith
  have hn_pos : (0 : ℝ) < (n : ℝ) := by linarith
  set c1 : ℝ := 2 * (n : ℝ) + 1
  set c2 : ℝ := -(2 * (n : ℝ) + 3)
  set Hp : ℝ → ℝ := fun μ => c1 * μ ^ (2 * n) + c2 * μ ^ (2 * n + 2)
  have hI_Hp2 : ∫ μ in (-1 : ℝ)..1, (Hp μ) ^ 2 =
      8 * (8 * (n : ℝ) ^ 2 + 12 * (n : ℝ) + 3) / ((4 * (n : ℝ) + 1) * (4 * (n : ℝ) + 3) * (4 * (n : ℝ) + 5)) := by
    have hexp : (fun μ : ℝ => (Hp μ) ^ 2) =
        fun μ => c1 ^ 2 * μ ^ (2 * (2 * n)) + (2 * c1 * c2) * μ ^ (2 * (2 * n + 1)) +
          c2 ^ 2 * μ ^ (2 * (2 * n + 2)) := by
      funext μ; dsimp [Hp]
      have h1 : (μ ^ (2 * n)) ^ 2 = μ ^ (2 * (2 * n)) := by rw [← pow_mul, mul_comm]
      have h2 : μ ^ (2 * n) * μ ^ (2 * n + 2) = μ ^ (2 * (2 * n + 1)) := by rw [← pow_add]; congr 1; omega
      have h3 : (μ ^ (2 * n + 2)) ^ 2 = μ ^ (2 * (2 * n + 2)) := by rw [← pow_mul]; congr 1; omega
      calc (c1 * μ ^ (2 * n) + c2 * μ ^ (2 * n + 2)) ^ 2
          = c1 ^ 2 * (μ ^ (2 * n)) ^ 2 + (2 * c1 * c2) * (μ ^ (2 * n) * μ ^ (2 * n + 2)) +
              c2 ^ 2 * (μ ^ (2 * n + 2)) ^ 2 := by ring
        _ = _ := by rw [h1, h2, h3]
    rw [hexp,
      intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
      intervalIntegral.integral_const_mul,
      m39_int_mu_even (2 * n), m39_int_mu_even (2 * n + 1), m39_int_mu_even (2 * n + 2)]
    push_cast; dsimp [c1, c2]
    have hd1 : (0 : ℝ) < 4 * (n : ℝ) + 1 := by linarith
    have hd2 : (0 : ℝ) < 4 * (n : ℝ) + 3 := by linarith
    have hd3 : (0 : ℝ) < 4 * (n : ℝ) + 5 := by linarith
    field_simp [ne_of_gt hd1, ne_of_gt hd2, ne_of_gt hd3]; ring
  have hI_Hp2_lo : 1 / (2 * (n : ℝ)) ≤ ∫ μ in (-1 : ℝ)..1, (Hp μ) ^ 2 := by
    rw [hI_Hp2, div_le_div_iff₀ (by positivity) (by positivity)]; nlinarith
  have hI_Hp2_hi : ∫ μ in (-1 : ℝ)..1, (Hp μ) ^ 2 ≤ 1 / (n : ℝ) := by
    rw [hI_Hp2, div_le_div_iff₀ (by positivity) (by positivity)]; nlinarith
  have hI_th2 : ∫ μ in (-1 : ℝ)..1, μ ^ (4 * n + 2) * (1 - μ ^ 2) =
      4 / ((4 * (n : ℝ) + 3) * (4 * (n : ℝ) + 5)) := by
    have hexp : (fun μ : ℝ => μ ^ (4 * n + 2) * (1 - μ ^ 2)) =
        fun μ => μ ^ (2 * (2 * n + 1)) - μ ^ (2 * (2 * n + 2)) := by
      funext μ
      have h1 : μ ^ (4 * n + 2) = μ ^ (2 * (2 * n + 1)) := by congr 1; omega
      have h2 : μ ^ (4 * n + 2) * μ ^ 2 = μ ^ (2 * (2 * n + 2)) := by rw [← pow_add]; congr 1; omega
      linarith [mul_sub (μ ^ (4 * n + 2)) 1 (μ ^ 2)]
    rw [hexp, intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      m39_int_mu_even (2 * n + 1), m39_int_mu_even (2 * n + 2)]
    push_cast
    have hd2 : (0 : ℝ) < 4 * (n : ℝ) + 3 := by linarith
    have hd3 : (0 : ℝ) < 4 * (n : ℝ) + 5 := by linarith
    field_simp [ne_of_gt hd2, ne_of_gt hd3]; ring
  have hI_th2_hi : (m : ℝ) ^ 2 * (∫ μ in (-1 : ℝ)..1, μ ^ (4 * n + 2) * (1 - μ ^ 2)) ≤ 1 / (4 * (n : ℝ)) := by
    rw [hI_th2, ← hn_eq,
      show (n : ℝ) * (4 / ((4 * (n : ℝ) + 3) * (4 * (n : ℝ) + 5))) =
        (4 * (n : ℝ)) / ((4 * (n : ℝ) + 3) * (4 * (n : ℝ) + 5)) by ring,
      div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith
  have hSrad_eq : sphereInt3D 1 (fun y => (vecDot (ce13JetVel m y) y) ^ 2) =
      2 * Real.pi * ∫ μ in (-1 : ℝ)..1, (Hp μ) ^ 2 := by
    unfold sphereInt3D
    have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
        (∫ φ in (0 : ℝ)..(2 * Real.pi), (1 : ℝ) ^ 2 * (vecDot (ce13JetVel m (sphPoint 1 μ φ)) (sphPoint 1 μ φ)) ^ 2) =
        2 * Real.pi * (Hp μ) ^ 2 := by
      intro μ hμ
      have hpt : ∀ φ : ℝ,
          (1 : ℝ) ^ 2 * (vecDot (ce13JetVel m (sphPoint 1 μ φ)) (sphPoint 1 μ φ)) ^ 2 = (Hp μ) ^ 2 := by
        intro φ
        have hv := (m39_ce13_jet_sph_eval hm (ρ := 1) (μ := μ) (φ := φ) zero_lt_one hμ).1
        rw [one_pow, one_mul] at hv
        have hsp : sphPoint 1 μ φ = sphUnitVec μ φ := by rw [m39_sphPoint_eq_smul, one_smul]
        calc (1 : ℝ) ^ 2 * (vecDot (ce13JetVel m (sphPoint 1 μ φ)) (sphPoint 1 μ φ)) ^ 2
            = (vecDot (ce13JetVel m (sphPoint 1 μ φ)) (sphUnitVec μ φ)) ^ 2 := by
                rw [one_pow, one_mul]; exact congrArg (· ^ 2) (congrArg (vecDot _) hsp)
          _ = (Hp μ) ^ 2 := by rw [hv]; dsimp [Hp, c1, c2]; ring
      simp_rw [hpt, intervalIntegral.integral_const, smul_eq_mul]; ring
    rw [intervalIntegral.integral_congr hμ, intervalIntegral.integral_const_mul]
  have hStot_eq : sphereInt3D 1 (fun y => vecSqNorm (ce13JetVel m y)) =
      2 * Real.pi * ((∫ μ in (-1 : ℝ)..1, (Hp μ) ^ 2) +
        (m : ℝ) ^ 2 * ∫ μ in (-1 : ℝ)..1, μ ^ (4 * n + 2) * (1 - μ ^ 2)) := by
    unfold sphereInt3D
    have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
        (∫ φ in (0 : ℝ)..(2 * Real.pi), (1 : ℝ) ^ 2 * vecSqNorm (ce13JetVel m (sphPoint 1 μ φ))) =
        2 * Real.pi * ((Hp μ) ^ 2 + (m : ℝ) ^ 2 * μ ^ (4 * n + 2) * (1 - μ ^ 2)) := by
      intro μ hμ
      have hpt : ∀ φ : ℝ,
          (1 : ℝ) ^ 2 * vecSqNorm (ce13JetVel m (sphPoint 1 μ φ)) =
          (Hp μ) ^ 2 + (m : ℝ) ^ 2 * μ ^ (4 * n + 2) * (1 - μ ^ 2) := by
        intro φ
        have hv := (m39_ce13_jet_sph_eval hm (ρ := 1) (μ := μ) (φ := φ) zero_lt_one hμ).2
        rw [one_pow, one_mul] at hv; rw [hv]; dsimp [Hp, c1, c2]; ring
      simp_rw [hpt, intervalIntegral.integral_const, smul_eq_mul]; ring
    rw [intervalIntegral.integral_congr hμ, intervalIntegral.integral_const_mul,
      intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _)]
    have hmul : (fun μ : ℝ => (m : ℝ) ^ 2 * μ ^ (4 * n + 2) * (1 - μ ^ 2)) =
        fun μ => (m : ℝ) ^ 2 * (μ ^ (4 * n + 2) * (1 - μ ^ 2)) := by funext μ; ring
    rw [hmul, intervalIntegral.integral_const_mul]
  have hSrad_lo : Real.pi / (m : ℝ) ^ 2 ≤ sphereInt3D 1 (fun y => (vecDot (ce13JetVel m y) y) ^ 2) := by
    rw [hSrad_eq, ← hn_eq]
    have := mul_le_mul_of_nonneg_left hI_Hp2_lo (by positivity : (0 : ℝ) ≤ 2 * Real.pi)
    linarith [show 2 * Real.pi * (1 / (2 * (n : ℝ))) = Real.pi / (n : ℝ) by ring]
  have hSrad_hi : sphereInt3D 1 (fun y => (vecDot (ce13JetVel m y) y) ^ 2) ≤ (2 * Real.pi) / (m : ℝ) ^ 2 := by
    rw [hSrad_eq, ← hn_eq]
    have := mul_le_mul_of_nonneg_left hI_Hp2_hi (by positivity : (0 : ℝ) ≤ 2 * Real.pi)
    linarith [show 2 * Real.pi * (1 / (n : ℝ)) = 2 * Real.pi / (n : ℝ) by ring]
  have hSrad_le_Stot : sphereInt3D 1 (fun y => (vecDot (ce13JetVel m y) y) ^ 2) ≤
      sphereInt3D 1 (fun y => vecSqNorm (ce13JetVel m y)) := by
    rw [hSrad_eq, hStot_eq, hI_th2]
    have : 0 ≤ (m : ℝ) ^ 2 * (4 / ((4 * (n : ℝ) + 3) * (4 * (n : ℝ) + 5))) := by positivity
    nlinarith [Real.pi_pos]
  have hStot_hi : sphereInt3D 1 (fun y => vecSqNorm (ce13JetVel m y)) ≤ (5 * Real.pi / 2) / (m : ℝ) ^ 2 := by
    have hsum : (∫ μ in (-1 : ℝ)..1, (Hp μ) ^ 2) +
        (m : ℝ) ^ 2 * (∫ μ in (-1 : ℝ)..1, μ ^ (4 * n + 2) * (1 - μ ^ 2)) ≤ 5 / (4 * (n : ℝ)) := by
      have : 1 / (n : ℝ) + 1 / (4 * (n : ℝ)) = 5 / (4 * (n : ℝ)) := by field_simp [ne_of_gt hn_pos]; ring
      linarith
    calc sphereInt3D 1 (fun y => vecSqNorm (ce13JetVel m y))
        = 2 * Real.pi * ((∫ μ in (-1 : ℝ)..1, (Hp μ) ^ 2) +
            (m : ℝ) ^ 2 * ∫ μ in (-1 : ℝ)..1, μ ^ (4 * n + 2) * (1 - μ ^ 2)) := hStot_eq
      _ ≤ 2 * Real.pi * (5 / (4 * (n : ℝ))) := mul_le_mul_of_nonneg_left hsum (by positivity)
      _ = (5 * Real.pi / 2) / (m : ℝ) ^ 2 := by rw [hn_eq]; ring
  have hE_eq : ballVarEnergy 1 (ce13JetVel m) =
      sphereInt3D 1 (fun y => vecSqNorm (ce13JetVel m y)) / (2 * (2 * (m : ℝ) - 1)) := by
    unfold ballVarEnergy ballKineticEnergy
    rw [m39_ce13_jet_mean hm]
    have hsub : (fun x => ce13JetVel m x - 0) = ce13JetVel m := by funext x; exact sub_zero _
    rw [hsub]
    unfold ballInt3D
    set S := sphereInt3D 1 (fun y => vecSqNorm (ce13JetVel m y))
    have hρ : ∀ ρ ∈ Set.uIcc (0 : ℝ) 1,
        (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          ρ ^ 2 * vecSqNorm (ce13JetVel m (sphPoint ρ μ φ))) = S * ρ ^ (2 * m - 2) := by
      intro ρ hρ
      have hρ0 : 0 ≤ ρ := (Set.uIcc_of_le (by norm_num : (0 : ℝ) ≤ 1) ▸ hρ).1
      by_cases hρz : ρ = 0
      · subst hρz
        rw [zero_pow (by omega : 2 * m - 2 ≠ 0), mul_zero]
        simp only [zero_pow (by norm_num : 2 ≠ 0), zero_mul, intervalIntegral.integral_zero]
      · have hρp : 0 < ρ := lt_of_le_of_ne hρ0 (Ne.symm hρz)
        have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
            (∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * vecSqNorm (ce13JetVel m (sphPoint ρ μ φ))) =
            ρ ^ (2 * m - 2) * (2 * Real.pi * ((Hp μ) ^ 2 + (m : ℝ) ^ 2 * μ ^ (4 * n + 2) * (1 - μ ^ 2))) := by
          intro μ hμ
          have hpt : ∀ φ : ℝ,
              ρ ^ 2 * vecSqNorm (ce13JetVel m (sphPoint ρ μ φ)) =
              ρ ^ (2 * m - 2) * ((Hp μ) ^ 2 + (m : ℝ) ^ 2 * μ ^ (4 * n + 2) * (1 - μ ^ 2)) := by
            intro φ
            rw [(m39_ce13_jet_sph_eval hm hρp hμ).2]
            have hpow : ρ ^ 2 * ρ ^ (2 * (m - 2)) = ρ ^ (2 * m - 2) := by rw [← pow_add]; congr 1; omega
            rw [← mul_assoc, hpow]; dsimp [Hp, c1, c2]; ring
          simp_rw [hpt, intervalIntegral.integral_const, smul_eq_mul]; ring
        rw [intervalIntegral.integral_congr hμ, intervalIntegral.integral_const_mul,
          intervalIntegral.integral_const_mul,
          intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
            (Continuous.intervalIntegrable (by fun_prop) _ _)]
        have hmul : (fun μ : ℝ => (m : ℝ) ^ 2 * μ ^ (4 * n + 2) * (1 - μ ^ 2)) =
            fun μ => (m : ℝ) ^ 2 * (μ ^ (4 * n + 2) * (1 - μ ^ 2)) := by funext μ; ring
        rw [hmul, intervalIntegral.integral_const_mul]
        rw [show S = 2 * Real.pi * ((∫ μ in (-1 : ℝ)..1, (Hp μ) ^ 2) +
            (m : ℝ) ^ 2 * ∫ μ in (-1 : ℝ)..1, μ ^ (4 * n + 2) * (1 - μ ^ 2)) from hStot_eq]
        ring
    rw [intervalIntegral.integral_congr hρ, intervalIntegral.integral_const_mul,
      m39_int_pow_zero_r 1 (2 * m - 2), one_pow]
    have hcast : ((2 * m - 2 : ℕ) : ℝ) + 1 = 2 * (m : ℝ) - 1 := by
      have : ((2 * m - 2 : ℕ) : ℝ) = 2 * (m : ℝ) - 2 := by
        rw [Nat.cast_sub (by omega : 2 ≤ 2 * m)]; push_cast; ring
      linarith
    rw [hcast]; field_simp [show 2 * (m : ℝ) - 1 ≠ 0 by linarith]
  have hE_lo : Real.pi / (4 * (m : ℝ) ^ 3) ≤ ballVarEnergy 1 (ce13JetVel m) := by
    rw [hE_eq]
    have hS_lo : Real.pi / (m : ℝ) ^ 2 ≤ sphereInt3D 1 (fun y => vecSqNorm (ce13JetVel m y)) :=
      le_trans hSrad_lo hSrad_le_Stot
    have hden_le : 2 * (2 * (m : ℝ) - 1) ≤ 4 * (m : ℝ) := by linarith
    have hden_pos : 0 < 2 * (2 * (m : ℝ) - 1) := by linarith
    calc Real.pi / (4 * (m : ℝ) ^ 3)
        = (Real.pi / (m : ℝ) ^ 2) / (4 * (m : ℝ)) := by field_simp [ne_of_gt hm_pos]
      _ ≤ (Real.pi / (m : ℝ) ^ 2) / (2 * (2 * (m : ℝ) - 1)) :=
          div_le_div_of_nonneg_left (by positivity) hden_pos hden_le
      _ ≤ sphereInt3D 1 (fun y => vecSqNorm (ce13JetVel m y)) / (2 * (2 * (m : ℝ) - 1)) :=
          div_le_div_of_nonneg_right hS_lo (le_of_lt hden_pos)
  have hE_hi : ballVarEnergy 1 (ce13JetVel m) ≤ (5 * Real.pi / 4) / (m : ℝ) ^ 3 := by
    rw [hE_eq]
    have hden_ge : 2 * (m : ℝ) ≤ 2 * (2 * (m : ℝ) - 1) := by linarith
    have hden_pos : 0 < 2 * (2 * (m : ℝ) - 1) := by linarith
    calc sphereInt3D 1 (fun y => vecSqNorm (ce13JetVel m y)) / (2 * (2 * (m : ℝ) - 1))
        ≤ ((5 * Real.pi / 2) / (m : ℝ) ^ 2) / (2 * (2 * (m : ℝ) - 1)) :=
          div_le_div_of_nonneg_right hStot_hi (le_of_lt hden_pos)
      _ ≤ ((5 * Real.pi / 2) / (m : ℝ) ^ 2) / (2 * (m : ℝ)) :=
          div_le_div_of_nonneg_left (by positivity) (by positivity) hden_ge
      _ = (5 * Real.pi / 4) / (m : ℝ) ^ 3 := by field_simp [ne_of_gt hm_pos]; ring
  exact ⟨hSrad_lo, hSrad_hi, hSrad_le_Stot, hStot_hi, hE_eq, hE_lo, hE_hi⟩

private lemma m39_ce13_jet_flux {m : ℕ} (hm : 4 ≤ m) :
    Real.pi / (m : ℝ) ^ 2 ≤ sphereComovAdvFlux 1 (ce13JetVel m) ∧
    sphereComovAdvFlux 1 (ce13JetVel m) ≤ (9 * Real.pi / 4) / (m : ℝ) ^ 2 := by
  set n : ℕ := m * m
  have hm_r : (4 : ℝ) ≤ (m : ℝ) := by exact_mod_cast hm
  have hm_pos : (0 : ℝ) < (m : ℝ) := by linarith
  have hn_eq : (n : ℝ) = (m : ℝ) ^ 2 := by dsimp [n]; push_cast; ring
  have hn_ge : (16 : ℝ) ≤ (n : ℝ) := by rw [hn_eq]; nlinarith
  have hn_pos : (0 : ℝ) < (n : ℝ) := by linarith
  set c1 : ℝ := 2 * (n : ℝ) + 1
  set c2 : ℝ := -(2 * (n : ℝ) + 3)
  set Hp : ℝ → ℝ := fun μ => c1 * μ ^ (2 * n) + c2 * μ ^ (2 * n + 2)
  have hF_eq : sphereComovAdvFlux 1 (ce13JetVel m) =
      Real.pi * (-(∫ μ in (-1 : ℝ)..1, (Hp μ) ^ 3) -
        (m : ℝ) ^ 2 * ∫ μ in (-1 : ℝ)..1, μ ^ (4 * n + 2) * (1 - μ ^ 2) * Hp μ) := by
    unfold sphereComovAdvFlux sphereAdvFlux
    rw [m39_ce13_jet_mean hm]
    have hsub : (fun x => ce13JetVel m x - 0) = ce13JetVel m := by funext x; exact sub_zero _
    rw [hsub]
    have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
        (∫ φ in (0 : ℝ)..(2 * Real.pi),
          (1 : ℝ) ^ 2 * ((1 / 2 : ℝ) * vecSqNorm (ce13JetVel m (sphPoint 1 μ φ)) *
            vecDot (ce13JetVel m (sphPoint 1 μ φ)) (sphUnitVec μ φ))) =
        Real.pi * ((Hp μ) ^ 3 + (m : ℝ) ^ 2 * (μ ^ (4 * n + 2) * (1 - μ ^ 2) * Hp μ)) := by
      intro μ hμ
      have hpt : ∀ φ : ℝ,
          (1 : ℝ) ^ 2 * ((1 / 2 : ℝ) * vecSqNorm (ce13JetVel m (sphPoint 1 μ φ)) *
            vecDot (ce13JetVel m (sphPoint 1 μ φ)) (sphUnitVec μ φ)) =
          (1 / 2 : ℝ) * ((Hp μ) ^ 3 + (m : ℝ) ^ 2 * (μ ^ (4 * n + 2) * (1 - μ ^ 2) * Hp μ)) := by
        intro φ
        obtain ⟨hv1, hv2⟩ := m39_ce13_jet_sph_eval hm (ρ := 1) (μ := μ) (φ := φ) zero_lt_one hμ
        rw [hv1, hv2]; dsimp [Hp, c1, c2]; rw [one_pow, one_pow]; ring
      simp_rw [hpt, intervalIntegral.integral_const, smul_eq_mul]; ring
    rw [intervalIntegral.integral_congr hμ, intervalIntegral.integral_const_mul,
      intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_const_mul]
    ring
  have hI_Hp3 : -(∫ μ in (-1 : ℝ)..1, (Hp μ) ^ 3) =
      -(2 * c1 ^ 3 / (6 * (n : ℝ) + 1) + 6 * c1 ^ 2 * c2 / (6 * (n : ℝ) + 3) +
        6 * c1 * c2 ^ 2 / (6 * (n : ℝ) + 5) + 2 * c2 ^ 3 / (6 * (n : ℝ) + 7)) := by
    have hexp : (fun μ : ℝ => (Hp μ) ^ 3) =
        fun μ => ((c1 ^ 3 * μ ^ (2 * (3 * n)) + (3 * c1 ^ 2 * c2) * μ ^ (2 * (3 * n + 1))) +
          (3 * c1 * c2 ^ 2) * μ ^ (2 * (3 * n + 2))) + c2 ^ 3 * μ ^ (2 * (3 * n + 3)) := by
      funext μ; dsimp [Hp]
      have h0 : (μ ^ (2 * n)) ^ 3 = μ ^ (2 * (3 * n)) := by rw [← pow_mul]; congr 1; omega
      have h1 : (μ ^ (2 * n)) ^ 2 * μ ^ (2 * n + 2) = μ ^ (2 * (3 * n + 1)) := by rw [← pow_mul, ← pow_add]; congr 1; omega
      have h2 : μ ^ (2 * n) * (μ ^ (2 * n + 2)) ^ 2 = μ ^ (2 * (3 * n + 2)) := by rw [← pow_mul, ← pow_add]; congr 1; omega
      have h3 : (μ ^ (2 * n + 2)) ^ 3 = μ ^ (2 * (3 * n + 3)) := by rw [← pow_mul]; congr 1; omega
      calc (c1 * μ ^ (2 * n) + c2 * μ ^ (2 * n + 2)) ^ 3
          = ((c1 ^ 3 * (μ ^ (2 * n)) ^ 3 + (3 * c1 ^ 2 * c2) * ((μ ^ (2 * n)) ^ 2 * μ ^ (2 * n + 2))) +
              (3 * c1 * c2 ^ 2) * (μ ^ (2 * n) * (μ ^ (2 * n + 2)) ^ 2)) +
              c2 ^ 3 * (μ ^ (2 * n + 2)) ^ 3 := by ring
        _ = _ := by rw [h0, h1, h2, h3]
    rw [hexp,
      intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
      m39_int_mu_even (3 * n), m39_int_mu_even (3 * n + 1),
      m39_int_mu_even (3 * n + 2), m39_int_mu_even (3 * n + 3)]
    push_cast; ring
  have hI_Hp3_bds : 1 / (n : ℝ) ≤ -(∫ μ in (-1 : ℝ)..1, (Hp μ) ^ 3) ∧
      -(∫ μ in (-1 : ℝ)..1, (Hp μ) ^ 3) ≤ 2 / (n : ℝ) := by
    rw [hI_Hp3]
    have hd1 : (0 : ℝ) < 6 * (n : ℝ) + 1 := by linarith
    have hd2 : (0 : ℝ) < 6 * (n : ℝ) + 3 := by linarith
    have hd3 : (0 : ℝ) < 6 * (n : ℝ) + 5 := by linarith
    have hd4 : (0 : ℝ) < 6 * (n : ℝ) + 7 := by linarith
    have hcomb :
        -(2 * c1 ^ 3 / (6 * (n : ℝ) + 1) + 6 * c1 ^ 2 * c2 / (6 * (n : ℝ) + 3) +
          6 * c1 * c2 ^ 2 / (6 * (n : ℝ) + 5) + 2 * c2 ^ 3 / (6 * (n : ℝ) + 7)) =
        (1536 * (n : ℝ) ^ 3 + 2688 * (n : ℝ) ^ 2 + 1152 * (n : ℝ) + 96) /
          ((6 * (n : ℝ) + 1) * (6 * (n : ℝ) + 3) * (6 * (n : ℝ) + 5) * (6 * (n : ℝ) + 7)) := by
      dsimp [c1, c2]; field_simp [ne_of_gt hd1, ne_of_gt hd2, ne_of_gt hd3, ne_of_gt hd4]; ring
    rw [hcomb]
    set u : ℝ := (n : ℝ) - 16
    have hu : 0 ≤ u := by linarith
    have hnu : (n : ℝ) = u + 16 := by linarith
    refine ⟨?_, ?_⟩
    · rw [div_le_div_iff₀ hn_pos (by positivity)]
      have hdiff : (1536 * (n : ℝ) ^ 3 + 2688 * (n : ℝ) ^ 2 + 1152 * (n : ℝ) + 96) * (n : ℝ) -
          1 * ((6 * (n : ℝ) + 1) * (6 * (n : ℝ) + 3) * (6 * (n : ℝ) + 5) * (6 * (n : ℝ) + 7)) =
          12069783 + 3279168 * u + 329832 * u ^ 2 + 14592 * u ^ 3 + 240 * u ^ 4 := by
        rw [hnu]; ring
      have hpos : (0 : ℝ) ≤ 12069783 + 3279168 * u + 329832 * u ^ 2 + 14592 * u ^ 3 + 240 * u ^ 4 := by positivity
      linarith
    · rw [div_le_div_iff₀ (by positivity) hn_pos]
      have hdiff : 2 * ((6 * (n : ℝ) + 1) * (6 * (n : ℝ) + 3) * (6 * (n : ℝ) + 5) * (6 * (n : ℝ) + 7)) -
          (1536 * (n : ℝ) ^ 3 + 2688 * (n : ℝ) ^ 2 + 1152 * (n : ℝ) + 96) * (n : ℝ) =
          87830226 + 20708832 * u + 1829808 * u ^ 2 + 71808 * u ^ 3 + 1056 * u ^ 4 := by
        rw [hnu]; ring
      have hpos : (0 : ℝ) ≤ 87830226 + 20708832 * u + 1829808 * u ^ 2 + 71808 * u ^ 3 + 1056 * u ^ 4 := by positivity
      linarith
  have hI_thHp : -(∫ μ in (-1 : ℝ)..1, μ ^ (4 * n + 2) * (1 - μ ^ 2) * Hp μ) =
      (8 * (2 * (n : ℝ) + 1)) / ((6 * (n : ℝ) + 3) * (6 * (n : ℝ) + 5) * (6 * (n : ℝ) + 7)) := by
    have hexp : (fun μ : ℝ => μ ^ (4 * n + 2) * (1 - μ ^ 2) * Hp μ) =
        fun μ => (c1 * μ ^ (2 * (3 * n + 1)) + (c2 - c1) * μ ^ (2 * (3 * n + 2))) -
          c2 * μ ^ (2 * (3 * n + 3)) := by
      funext μ; dsimp [Hp]
      have h1 : μ ^ (4 * n + 2) * μ ^ (2 * n) = μ ^ (2 * (3 * n + 1)) := by rw [← pow_add]; congr 1; omega
      have h2 : μ ^ (4 * n + 2) * μ ^ (2 * n + 2) = μ ^ (2 * (3 * n + 2)) := by rw [← pow_add]; congr 1; omega
      have h3 : μ ^ (4 * n + 2) * μ ^ 2 * μ ^ (2 * n) = μ ^ (2 * (3 * n + 2)) := by rw [← pow_add, ← pow_add]; congr 1; omega
      have h4 : μ ^ (4 * n + 2) * μ ^ 2 * μ ^ (2 * n + 2) = μ ^ (2 * (3 * n + 3)) := by rw [← pow_add, ← pow_add]; congr 1; omega
      calc μ ^ (4 * n + 2) * (1 - μ ^ 2) * (c1 * μ ^ (2 * n) + c2 * μ ^ (2 * n + 2))
          = c1 * (μ ^ (4 * n + 2) * μ ^ (2 * n)) + c2 * (μ ^ (4 * n + 2) * μ ^ (2 * n + 2)) -
              c1 * (μ ^ (4 * n + 2) * μ ^ 2 * μ ^ (2 * n)) -
              c2 * (μ ^ (4 * n + 2) * μ ^ 2 * μ ^ (2 * n + 2)) := by ring
        _ = _ := by rw [h1, h2, h3, h4]; ring
    rw [hexp,
      intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
      intervalIntegral.integral_const_mul,
      m39_int_mu_even (3 * n + 1), m39_int_mu_even (3 * n + 2), m39_int_mu_even (3 * n + 3)]
    push_cast; dsimp [c1, c2]
    have hd2 : (0 : ℝ) < 6 * (n : ℝ) + 3 := by linarith
    have hd3 : (0 : ℝ) < 6 * (n : ℝ) + 5 := by linarith
    have hd4 : (0 : ℝ) < 6 * (n : ℝ) + 7 := by linarith
    field_simp [ne_of_gt hd2, ne_of_gt hd3, ne_of_gt hd4]; ring
  have hF_lo : Real.pi / (m : ℝ) ^ 2 ≤ sphereComovAdvFlux 1 (ce13JetVel m) := by
    have hpos2 : 0 ≤ -(m : ℝ) ^ 2 * ∫ μ in (-1 : ℝ)..1, μ ^ (4 * n + 2) * (1 - μ ^ 2) * Hp μ := by
      rw [show -(m : ℝ) ^ 2 * ∫ μ in (-1 : ℝ)..1, μ ^ (4 * n + 2) * (1 - μ ^ 2) * Hp μ =
          (m : ℝ) ^ 2 * (-(∫ μ in (-1 : ℝ)..1, μ ^ (4 * n + 2) * (1 - μ ^ 2) * Hp μ)) by ring, hI_thHp]
      positivity
    calc Real.pi / (m : ℝ) ^ 2 = Real.pi * (1 / (n : ℝ)) := by rw [hn_eq]; ring
      _ ≤ Real.pi * (-(∫ μ in (-1 : ℝ)..1, (Hp μ) ^ 3) -
            (m : ℝ) ^ 2 * ∫ μ in (-1 : ℝ)..1, μ ^ (4 * n + 2) * (1 - μ ^ 2) * Hp μ) :=
          mul_le_mul_of_nonneg_left (by linarith [hI_Hp3_bds.1]) (le_of_lt Real.pi_pos)
      _ = sphereComovAdvFlux 1 (ce13JetVel m) := hF_eq.symm
  have hF_hi : sphereComovAdvFlux 1 (ce13JetVel m) ≤ (9 * Real.pi / 4) / (m : ℝ) ^ 2 := by
    have h2_hi : (m : ℝ) ^ 2 * (-(∫ μ in (-1 : ℝ)..1, μ ^ (4 * n + 2) * (1 - μ ^ 2) * Hp μ)) ≤ 1 / (4 * (n : ℝ)) := by
      rw [hI_thHp, ← hn_eq,
        show (n : ℝ) * (8 * (2 * (n : ℝ) + 1) / ((6 * (n : ℝ) + 3) * (6 * (n : ℝ) + 5) * (6 * (n : ℝ) + 7))) =
          (8 * (n : ℝ) * (2 * (n : ℝ) + 1)) / ((6 * (n : ℝ) + 3) * (6 * (n : ℝ) + 5) * (6 * (n : ℝ) + 7)) by ring,
        div_le_div_iff₀ (by positivity) (by positivity)]
      nlinarith
    have hsum : -(∫ μ in (-1 : ℝ)..1, (Hp μ) ^ 3) -
        (m : ℝ) ^ 2 * ∫ μ in (-1 : ℝ)..1, μ ^ (4 * n + 2) * (1 - μ ^ 2) * Hp μ ≤ 9 / (4 * (n : ℝ)) := by
      have : 2 / (n : ℝ) + 1 / (4 * (n : ℝ)) = 9 / (4 * (n : ℝ)) := by field_simp [ne_of_gt hn_pos]; ring
      linarith [hI_Hp3_bds.2]
    calc sphereComovAdvFlux 1 (ce13JetVel m)
        = Real.pi * (-(∫ μ in (-1 : ℝ)..1, (Hp μ) ^ 3) -
            (m : ℝ) ^ 2 * ∫ μ in (-1 : ℝ)..1, μ ^ (4 * n + 2) * (1 - μ ^ 2) * Hp μ) := hF_eq
      _ ≤ Real.pi * (9 / (4 * (n : ℝ))) := mul_le_mul_of_nonneg_left hsum (le_of_lt Real.pi_pos)
      _ = (9 * Real.pi / 4) / (m : ℝ) ^ 2 := by rw [hn_eq]; ring
  exact ⟨hF_lo, hF_hi⟩

private lemma m39_ce13_jet_diss {m : ℕ} (hm : 4 ≤ m) :
    (5 * Real.pi) / (m : ℝ) ≤ ballDissipation 1 (ce13JetGrad m) ∧
    ballDissipation 1 (ce13JetGrad m) ≤ (22 * Real.pi) / (m : ℝ) := by
  set n : ℕ := m * m
  have hm_r : (4 : ℝ) ≤ (m : ℝ) := by exact_mod_cast hm
  have hm_pos : (0 : ℝ) < (m : ℝ) := by linarith
  have hn_eq : (n : ℝ) = (m : ℝ) ^ 2 := by dsimp [n]; push_cast; ring
  have hn_ge : (16 : ℝ) ≤ (n : ℝ) := by rw [hn_eq]; nlinarith
  have hn_pos : (0 : ℝ) < (n : ℝ) := by linarith
  set k : ℝ := (m : ℝ) - 4
  have hk : 0 ≤ k := by linarith
  have hm_k : (m : ℝ) = k + 4 := by linarith
  set c1 : ℝ := 2 * (n : ℝ) + 1
  set c2 : ℝ := -(2 * (n : ℝ) + 3)
  set Hp : ℝ → ℝ := fun μ => c1 * μ ^ (2 * n) + c2 * μ ^ (2 * n + 2)
  have hD_eq : ballDissipation 1 (ce13JetGrad m) =
      (2 * Real.pi / (2 * (m : ℝ) - 3)) * ∫ μ in (-1 : ℝ)..1, ce13JetGradSqMu m μ := by
    unfold ballDissipation ballInt3D
    have hρ : ∀ ρ ∈ Set.uIcc (0 : ℝ) 1,
        (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          ρ ^ 2 * hsNormSq (ce13JetGrad m (sphPoint ρ μ φ))) =
        (2 * Real.pi * ∫ μ in (-1 : ℝ)..1, ce13JetGradSqMu m μ) * ρ ^ (2 * m - 4) := by
      intro ρ hρ
      have hρ0 : 0 ≤ ρ := (Set.uIcc_of_le (by norm_num : (0 : ℝ) ≤ 1) ▸ hρ).1
      by_cases hρz : ρ = 0
      · subst hρz
        rw [zero_pow (by omega : 2 * m - 4 ≠ 0), mul_zero]
        simp only [zero_pow (by norm_num : 2 ≠ 0), zero_mul, intervalIntegral.integral_zero]
      · have hρp : 0 < ρ := lt_of_le_of_ne hρ0 (Ne.symm hρz)
        have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
            (∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * hsNormSq (ce13JetGrad m (sphPoint ρ μ φ))) =
            (2 * Real.pi * ρ ^ (2 * m - 4)) * ce13JetGradSqMu m μ := by
          intro μ hμ
          have hpt : ∀ φ : ℝ,
              ρ ^ 2 * hsNormSq (ce13JetGrad m (sphPoint ρ μ φ)) = ρ ^ (2 * m - 4) * ce13JetGradSqMu m μ := by
            intro φ
            rw [m39_ce13_grad_hsNormSq hm hρp hμ, ← mul_assoc, ← pow_add]; congr 2; omega
          simp_rw [hpt, intervalIntegral.integral_const, smul_eq_mul]; ring
        rw [intervalIntegral.integral_congr hμ, intervalIntegral.integral_const_mul]; ring
    rw [intervalIntegral.integral_congr hρ, intervalIntegral.integral_const_mul,
      m39_int_pow_zero_r 1 (2 * m - 4), one_pow]
    have hcast : ((2 * m - 4 : ℕ) : ℝ) + 1 = 2 * (m : ℝ) - 3 := by
      have : ((2 * m - 4 : ℕ) : ℝ) = 2 * (m : ℝ) - 4 := by
        rw [Nat.cast_sub (by omega : 4 ≤ 2 * m)]; push_cast; ring
      linarith
    rw [hcast]; ring
  have hI_grad_bds : 5 ≤ (∫ μ in (-1 : ℝ)..1, ce13JetGradSqMu m μ) ∧
      (∫ μ in (-1 : ℝ)..1, ce13JetGradSqMu m μ) ≤ 11 := by
    set d1 : ℝ := (2 * (n : ℝ)) * c1
    set d2 : ℝ := (2 * (n : ℝ) + 2) * c2
    set t1 : ℝ → ℝ := fun μ => ((m : ℝ) - 2) ^ 2 * (Hp μ) ^ 2
    set t2 : ℝ → ℝ := fun μ => ((m : ℝ) - 2) ^ 2 * (m : ℝ) ^ 2 * μ ^ (4 * n + 2) * (1 - μ ^ 2)
    set t3 : ℝ → ℝ := fun μ => (1 - μ ^ 2) * (-(d1 * μ ^ (2 * n - 1) + d2 * μ ^ (2 * n + 1)) - (m : ℝ) * μ ^ (2 * n + 1)) ^ 2
    set t4 : ℝ → ℝ := fun μ => ((m : ℝ) * μ ^ (2 * n) * (-c1 * (1 - μ ^ 2) + μ ^ 2) + Hp μ) ^ 2
    set t5 : ℝ → ℝ := fun μ => (Hp μ + (m : ℝ) * μ ^ (2 * n + 2)) ^ 2
    have hsplit : ce13JetGradSqMu m = fun μ => (((t1 μ + t2 μ) + t3 μ) + t4 μ) + t5 μ := by funext μ; rfl
    rw [hsplit,
      intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _)]
    have hquad_int : ∀ a b : ℝ,
        ∫ μ in (-1 : ℝ)..1, (a * μ ^ (2 * n) + b * μ ^ (2 * n + 2)) ^ 2 =
        2 * a ^ 2 / (4 * (n : ℝ) + 1) + 4 * a * b / (4 * (n : ℝ) + 3) + 2 * b ^ 2 / (4 * (n : ℝ) + 5) := by
      intro a b
      have hexp : (fun μ : ℝ => (a * μ ^ (2 * n) + b * μ ^ (2 * n + 2)) ^ 2) =
          fun μ => (a ^ 2 * μ ^ (2 * (2 * n)) + (2 * a * b) * μ ^ (2 * (2 * n + 1))) +
            b ^ 2 * μ ^ (2 * (2 * n + 2)) := by
        funext μ
        have h1 : (μ ^ (2 * n)) ^ 2 = μ ^ (2 * (2 * n)) := by rw [← pow_mul, mul_comm]
        have h2 : μ ^ (2 * n) * μ ^ (2 * n + 2) = μ ^ (2 * (2 * n + 1)) := by rw [← pow_add]; congr 1; omega
        have h3 : (μ ^ (2 * n + 2)) ^ 2 = μ ^ (2 * (2 * n + 2)) := by rw [← pow_mul]; congr 1; omega
        calc (a * μ ^ (2 * n) + b * μ ^ (2 * n + 2)) ^ 2
            = (a ^ 2 * (μ ^ (2 * n)) ^ 2 + (2 * a * b) * (μ ^ (2 * n) * μ ^ (2 * n + 2))) +
                b ^ 2 * (μ ^ (2 * n + 2)) ^ 2 := by ring
          _ = _ := by rw [h1, h2, h3]
      rw [hexp,
        intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
        intervalIntegral.integral_const_mul,
        m39_int_mu_even (2 * n), m39_int_mu_even (2 * n + 1), m39_int_mu_even (2 * n + 2)]
      push_cast; ring
    have hd1 : (0 : ℝ) < 4 * (n : ℝ) + 1 := by linarith
    have hd2 : (0 : ℝ) < 4 * (n : ℝ) + 3 := by linarith
    have hd3 : (0 : ℝ) < 4 * (n : ℝ) + 5 := by linarith
    have ht1_nn : 0 ≤ ∫ μ in (-1 : ℝ)..1, t1 μ :=
      intervalIntegral.integral_nonneg (by norm_num) fun μ _ => by dsimp [t1]; positivity
    have ht1_hi : (∫ μ in (-1 : ℝ)..1, t1 μ) ≤ 1 := by
      dsimp [t1]; rw [intervalIntegral.integral_const_mul]
      have hHp2_hi : ∫ μ in (-1 : ℝ)..1, (Hp μ) ^ 2 ≤ 1 / (n : ℝ) := by
        rw [show (fun μ => (Hp μ) ^ 2) = fun μ => (c1 * μ ^ (2 * n) + c2 * μ ^ (2 * n + 2)) ^ 2 from rfl,
          hquad_int]
        have hcomb : 2 * c1 ^ 2 / (4 * (n : ℝ) + 1) + 4 * c1 * c2 / (4 * (n : ℝ) + 3) +
            2 * c2 ^ 2 / (4 * (n : ℝ) + 5) =
            8 * (8 * (n : ℝ) ^ 2 + 12 * (n : ℝ) + 3) /
              ((4 * (n : ℝ) + 1) * (4 * (n : ℝ) + 3) * (4 * (n : ℝ) + 5)) := by
          dsimp [c1, c2]; field_simp [ne_of_gt hd1, ne_of_gt hd2, ne_of_gt hd3]; ring
        rw [hcomb, div_le_div_iff₀ (by positivity) hn_pos]; nlinarith
      calc ((m : ℝ) - 2) ^ 2 * (∫ μ in (-1 : ℝ)..1, (Hp μ) ^ 2)
          ≤ ((m : ℝ) - 2) ^ 2 * (1 / (n : ℝ)) := mul_le_mul_of_nonneg_left hHp2_hi (sq_nonneg _)
        _ ≤ 1 := by rw [hn_eq, mul_one_div, div_le_one (by positivity)]; nlinarith
    have ht2_nn : 0 ≤ ∫ μ in (-1 : ℝ)..1, t2 μ :=
      intervalIntegral.integral_nonneg (by norm_num) fun μ hμ => by
        dsimp [t2]; have : 0 ≤ 1 - μ ^ 2 := by nlinarith [hμ.1, hμ.2]
        have : 0 ≤ μ ^ (4 * n + 2) := by rw [show 4 * n + 2 = 2 * (2 * n + 1) by omega, pow_mul]; positivity
        positivity
    have ht2_hi : (∫ μ in (-1 : ℝ)..1, t2 μ) ≤ 1 := by
      have heq : t2 = fun μ => ((m : ℝ) - 2) ^ 2 * ((m : ℝ) ^ 2 * (μ ^ (2 * (2 * n + 1)) - μ ^ (2 * (2 * n + 2)))) := by
        funext μ; dsimp [t2]
        have h1 : μ ^ (4 * n + 2) = μ ^ (2 * (2 * n + 1)) := by congr 1; omega
        have h2 : μ ^ (4 * n + 2) * μ ^ 2 = μ ^ (2 * (2 * n + 2)) := by rw [← pow_add]; congr 1; omega
        linear_combination (((m : ℝ) - 2) ^ 2 * (m : ℝ) ^ 2) * h1 - (((m : ℝ) - 2) ^ 2 * (m : ℝ) ^ 2) * h2
      rw [heq, intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
        intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        m39_int_mu_even (2 * n + 1), m39_int_mu_even (2 * n + 2)]
      push_cast
      have hcomb : 2 / (2 * (2 * (n : ℝ) + 1) + 1) - 2 / (2 * (2 * (n : ℝ) + 2) + 1) =
          4 / ((4 * (n : ℝ) + 3) * (4 * (n : ℝ) + 5)) := by
        field_simp [ne_of_gt hd2, ne_of_gt hd3]; ring
      rw [hcomb, ← hn_eq, show ((m : ℝ) - 2) ^ 2 * ((n : ℝ) * (4 / ((4 * (n : ℝ) + 3) * (4 * (n : ℝ) + 5)))) =
          (4 * ((m : ℝ) - 2) ^ 2 * (n : ℝ)) / ((4 * (n : ℝ) + 3) * (4 * (n : ℝ) + 5)) by ring,
        div_le_one (by positivity), hn_eq]
      have hdiff : (4 * (m : ℝ) ^ 2 + 3) * (4 * (m : ℝ) ^ 2 + 5) - 4 * ((m : ℝ) - 2) ^ 2 * (m : ℝ) ^ 2 =
          4367 + 3968 * k + 1360 * k ^ 2 + 208 * k ^ 3 + 12 * k ^ 4 := by
        rw [hm_k]; ring
      have hpos : (0 : ℝ) ≤ 4367 + 3968 * k + 1360 * k ^ 2 + 208 * k ^ 3 + 12 * k ^ 4 := by positivity
      linarith
    have ht4_nn : 0 ≤ ∫ μ in (-1 : ℝ)..1, t4 μ :=
      intervalIntegral.integral_nonneg (by norm_num) fun μ _ => sq_nonneg _
    have ht4_hi : (∫ μ in (-1 : ℝ)..1, t4 μ) ≤ 1 := by
      have heq : t4 = fun μ => (c1 * (1 - (m : ℝ)) * μ ^ (2 * n) + (c2 + (m : ℝ) * (2 * (n : ℝ) + 2)) * μ ^ (2 * n + 2)) ^ 2 := by
        funext μ; dsimp [t4, Hp, c1, c2]; rw [pow_add]; ring
      rw [heq, hquad_int]
      have hden_pos : (0 : ℝ) < (4 * (n : ℝ) + 1) * (4 * (n : ℝ) + 3) * (4 * (n : ℝ) + 5) := by positivity
      have hcomb :
          2 * (c1 * (1 - (m : ℝ))) ^ 2 / (4 * (n : ℝ) + 1) +
          4 * (c1 * (1 - (m : ℝ))) * (c2 + (m : ℝ) * (2 * (n : ℝ) + 2)) / (4 * (n : ℝ) + 3) +
          2 * (c2 + (m : ℝ) * (2 * (n : ℝ) + 2)) ^ 2 / (4 * (n : ℝ) + 5) =
          (2 * (c1 * (1 - (m : ℝ))) ^ 2 * (4 * (n : ℝ) + 3) * (4 * (n : ℝ) + 5) +
            4 * (c1 * (1 - (m : ℝ))) * (c2 + (m : ℝ) * (2 * (n : ℝ) + 2)) * (4 * (n : ℝ) + 1) * (4 * (n : ℝ) + 5) +
            2 * (c2 + (m : ℝ) * (2 * (n : ℝ) + 2)) ^ 2 * (4 * (n : ℝ) + 1) * (4 * (n : ℝ) + 3)) /
            ((4 * (n : ℝ) + 1) * (4 * (n : ℝ) + 3) * (4 * (n : ℝ) + 5)) := by
        field_simp [ne_of_gt hd1, ne_of_gt hd2, ne_of_gt hd3]
      rw [hcomb, div_le_one hden_pos]
      have hdiff : (4 * (n : ℝ) + 1) * (4 * (n : ℝ) + 3) * (4 * (n : ℝ) + 5) -
          (2 * (c1 * (1 - (m : ℝ))) ^ 2 * (4 * (n : ℝ) + 3) * (4 * (n : ℝ) + 5) +
            4 * (c1 * (1 - (m : ℝ))) * (c2 + (m : ℝ) * (2 * (n : ℝ) + 2)) * (4 * (n : ℝ) + 1) * (4 * (n : ℝ) + 5) +
            2 * (c2 + (m : ℝ) * (2 * (n : ℝ) + 2)) ^ 2 * (4 * (n : ℝ) + 1) * (4 * (n : ℝ) + 3)) =
          211799 + 291984 * k + 168238 * k ^ 2 + 51824 * k ^ 3 + 8992 * k ^ 4 + 832 * k ^ 5 + 32 * k ^ 6 := by
        dsimp [c1, c2]; rw [hn_eq, hm_k]; ring
      have hpos : (0 : ℝ) ≤ 211799 + 291984 * k + 168238 * k ^ 2 + 51824 * k ^ 3 +
          8992 * k ^ 4 + 832 * k ^ 5 + 32 * k ^ 6 := by positivity
      linarith
    have ht5_nn : 0 ≤ ∫ μ in (-1 : ℝ)..1, t5 μ :=
      intervalIntegral.integral_nonneg (by norm_num) fun μ _ => sq_nonneg _
    have ht5_hi : (∫ μ in (-1 : ℝ)..1, t5 μ) ≤ 1 := by
      have heq : t5 = fun μ => (c1 * μ ^ (2 * n) + (c2 + (m : ℝ)) * μ ^ (2 * n + 2)) ^ 2 := by
        funext μ; dsimp [t5, Hp]; ring
      rw [heq, hquad_int]
      have hden_pos : (0 : ℝ) < (4 * (n : ℝ) + 1) * (4 * (n : ℝ) + 3) * (4 * (n : ℝ) + 5) := by positivity
      have hcomb :
          2 * c1 ^ 2 / (4 * (n : ℝ) + 1) +
          4 * c1 * (c2 + (m : ℝ)) / (4 * (n : ℝ) + 3) +
          2 * (c2 + (m : ℝ)) ^ 2 / (4 * (n : ℝ) + 5) =
          (2 * c1 ^ 2 * (4 * (n : ℝ) + 3) * (4 * (n : ℝ) + 5) +
            4 * c1 * (c2 + (m : ℝ)) * (4 * (n : ℝ) + 1) * (4 * (n : ℝ) + 5) +
            2 * (c2 + (m : ℝ)) ^ 2 * (4 * (n : ℝ) + 1) * (4 * (n : ℝ) + 3)) /
            ((4 * (n : ℝ) + 1) * (4 * (n : ℝ) + 3) * (4 * (n : ℝ) + 5)) := by
        field_simp [ne_of_gt hd1, ne_of_gt hd2, ne_of_gt hd3]
      rw [hcomb, div_le_one hden_pos]
      have hdiff : (4 * (n : ℝ) + 1) * (4 * (n : ℝ) + 3) * (4 * (n : ℝ) + 5) -
          (2 * c1 ^ 2 * (4 * (n : ℝ) + 3) * (4 * (n : ℝ) + 5) +
            4 * c1 * (c2 + (m : ℝ)) * (4 * (n : ℝ) + 1) * (4 * (n : ℝ) + 5) +
            2 * (c2 + (m : ℝ)) ^ 2 * (4 * (n : ℝ) + 1) * (4 * (n : ℝ) + 3)) =
          213911 + 294592 * k + 169398 * k ^ 2 + 52048 * k ^ 3 + 9008 * k ^ 4 + 832 * k ^ 5 + 32 * k ^ 6 := by
        dsimp [c1, c2]; rw [hn_eq, hm_k]; ring
      have hpos : (0 : ℝ) ≤ 213911 + 294592 * k + 169398 * k ^ 2 + 52048 * k ^ 3 +
          9008 * k ^ 4 + 832 * k ^ 5 + 32 * k ^ 6 := by positivity
      linarith
    have ht3_bds : 5 ≤ (∫ μ in (-1 : ℝ)..1, t3 μ) ∧ (∫ μ in (-1 : ℝ)..1, t3 μ) ≤ 7 := by
      set e1 : ℝ := -d1
      set e2 : ℝ := -d2 - (m : ℝ)
      have hn1 : 1 ≤ n := by dsimp [n]; nlinarith
      have hexp : t3 = fun μ =>
          (e1 ^ 2 * (μ ^ (2 * (2 * n - 1)) - μ ^ (2 * (2 * n))) +
            (2 * e1 * e2) * (μ ^ (2 * (2 * n)) - μ ^ (2 * (2 * n + 1)))) +
            e2 ^ 2 * (μ ^ (2 * (2 * n + 1)) - μ ^ (2 * (2 * n + 2))) := by
        funext μ; dsimp [t3]
        have h1 : (μ ^ (2 * n - 1)) ^ 2 = μ ^ (2 * (2 * n - 1)) := by rw [← pow_mul, mul_comm]
        have h1' : (μ ^ (2 * n - 1)) ^ 2 * μ ^ 2 = μ ^ (2 * (2 * n)) := by rw [h1, ← pow_add]; congr 1; omega
        have h2 : μ ^ (2 * n - 1) * μ ^ (2 * n + 1) = μ ^ (2 * (2 * n)) := by rw [← pow_add]; congr 1; omega
        have h2' : μ ^ (2 * n - 1) * μ ^ (2 * n + 1) * μ ^ 2 = μ ^ (2 * (2 * n + 1)) := by
          rw [h2, ← pow_add, show 2 * (2 * n) + 2 = 2 * (2 * n + 1) by omega]
        have h3 : (μ ^ (2 * n + 1)) ^ 2 = μ ^ (2 * (2 * n + 1)) := by rw [← pow_mul, mul_comm]
        have h3' : (μ ^ (2 * n + 1)) ^ 2 * μ ^ 2 = μ ^ (2 * (2 * n + 2)) := by
          rw [h3, ← pow_add, show 2 * (2 * n + 1) + 2 = 2 * (2 * n + 2) by omega]
        calc (1 - μ ^ 2) * (-(d1 * μ ^ (2 * n - 1) + d2 * μ ^ (2 * n + 1)) - (m : ℝ) * μ ^ (2 * n + 1)) ^ 2
            = (1 - μ ^ 2) * (e1 * μ ^ (2 * n - 1) + e2 * μ ^ (2 * n + 1)) ^ 2 := by dsimp [e1, e2]; ring
          _ = (e1 ^ 2 * ((μ ^ (2 * n - 1)) ^ 2 - (μ ^ (2 * n - 1)) ^ 2 * μ ^ 2) +
                (2 * e1 * e2) * (μ ^ (2 * n - 1) * μ ^ (2 * n + 1) - μ ^ (2 * n - 1) * μ ^ (2 * n + 1) * μ ^ 2)) +
                e2 ^ 2 * ((μ ^ (2 * n + 1)) ^ 2 - (μ ^ (2 * n + 1)) ^ 2 * μ ^ 2) := by ring
          _ = _ := by rw [h1', h1, h2', h2, h3', h3]
      rw [hexp,
        intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
        intervalIntegral.integral_const_mul,
        intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        m39_int_mu_even (2 * n - 1), m39_int_mu_even (2 * n),
        m39_int_mu_even (2 * n + 1), m39_int_mu_even (2 * n + 2)]
      have hcast_2nm1 : ((2 * n - 1 : ℕ) : ℝ) = 2 * (n : ℝ) - 1 := by
        rw [Nat.cast_sub (by omega : 1 ≤ 2 * n)]; push_cast; ring
      rw [hcast_2nm1]; push_cast
      have hd0 : (0 : ℝ) < 4 * (n : ℝ) - 1 := by linarith
      have hden4 : (0 : ℝ) < (4 * (n : ℝ) - 1) * (4 * (n : ℝ) + 1) * (4 * (n : ℝ) + 3) * (4 * (n : ℝ) + 5) := by positivity
      have hcomb :
          e1 ^ 2 * (2 / (2 * (2 * (n : ℝ) - 1) + 1) - 2 / (2 * (2 * (n : ℝ)) + 1)) +
          2 * e1 * e2 * (2 / (2 * (2 * (n : ℝ)) + 1) - 2 / (2 * (2 * (n : ℝ) + 1) + 1)) +
          e2 ^ 2 * (2 / (2 * (2 * (n : ℝ) + 1) + 1) - 2 / (2 * (2 * (n : ℝ) + 2) + 1)) =
          (4 * e1 ^ 2 * (4 * (n : ℝ) + 3) * (4 * (n : ℝ) + 5) +
            8 * e1 * e2 * (4 * (n : ℝ) - 1) * (4 * (n : ℝ) + 5) +
            4 * e2 ^ 2 * (4 * (n : ℝ) - 1) * (4 * (n : ℝ) + 1)) /
            ((4 * (n : ℝ) - 1) * (4 * (n : ℝ) + 1) * (4 * (n : ℝ) + 3) * (4 * (n : ℝ) + 5)) := by
        rw [show 2 * (2 * (n : ℝ) - 1) + 1 = 4 * (n : ℝ) - 1 by ring,
          show 2 * (2 * (n : ℝ)) + 1 = 4 * (n : ℝ) + 1 by ring,
          show 2 * (2 * (n : ℝ) + 1) + 1 = 4 * (n : ℝ) + 3 by ring,
          show 2 * (2 * (n : ℝ) + 2) + 1 = 4 * (n : ℝ) + 5 by ring]
        field_simp [ne_of_gt hd0, ne_of_gt hd1, ne_of_gt hd2, ne_of_gt hd3]; ring
      rw [hcomb]
      refine ⟨?_, ?_⟩
      · rw [le_div_iff₀ hden4]
        have hdiff : (4 * e1 ^ 2 * (4 * (n : ℝ) + 3) * (4 * (n : ℝ) + 5) +
            8 * e1 * e2 * (4 * (n : ℝ) - 1) * (4 * (n : ℝ) + 5) +
            4 * e2 ^ 2 * (4 * (n : ℝ) - 1) * (4 * (n : ℝ) + 1)) -
            5 * ((4 * (n : ℝ) - 1) * (4 * (n : ℝ) + 1) * (4 * (n : ℝ) + 3) * (4 * (n : ℝ) + 5)) =
            12462651 + 25011472 * k + 22219932 * k ^ 2 + 11399680 * k ^ 3 +
              3690016 * k ^ 4 + 770944 * k ^ 5 + 101440 * k ^ 6 + 7680 * k ^ 7 + 256 * k ^ 8 := by
          dsimp [e1, e2, d1, d2, c1, c2]; rw [hn_eq, hm_k]; ring
        have hpos : (0 : ℝ) ≤ 12462651 + 25011472 * k + 22219932 * k ^ 2 + 11399680 * k ^ 3 +
            3690016 * k ^ 4 + 770944 * k ^ 5 + 101440 * k ^ 6 + 7680 * k ^ 7 + 256 * k ^ 8 := by positivity
        linarith
      · rw [div_le_iff₀ hden4]
        have hdiff : 7 * ((4 * (n : ℝ) - 1) * (4 * (n : ℝ) + 1) * (4 * (n : ℝ) + 3) * (4 * (n : ℝ) + 5)) -
            (4 * e1 ^ 2 * (4 * (n : ℝ) + 3) * (4 * (n : ℝ) + 5) +
              8 * e1 * e2 * (4 * (n : ℝ) - 1) * (4 * (n : ℝ) + 5) +
              4 * e2 ^ 2 * (4 * (n : ℝ) - 1) * (4 * (n : ℝ) + 1)) =
            25399719 + 48503024 * k + 40475428 * k ^ 2 + 19278336 * k ^ 3 +
              5731232 * k ^ 4 + 1088640 * k ^ 5 + 128960 * k ^ 6 + 8704 * k ^ 7 + 256 * k ^ 8 := by
          dsimp [e1, e2, d1, d2, c1, c2]; rw [hn_eq, hm_k]; ring
        have hpos : (0 : ℝ) ≤ 25399719 + 48503024 * k + 40475428 * k ^ 2 + 19278336 * k ^ 3 +
            5731232 * k ^ 4 + 1088640 * k ^ 5 + 128960 * k ^ 6 + 8704 * k ^ 7 + 256 * k ^ 8 := by positivity
        linarith
    exact ⟨by linarith [ht3_bds.1], by linarith [ht3_bds.2]⟩
  have hD_lo : (5 * Real.pi) / (m : ℝ) ≤ ballDissipation 1 (ce13JetGrad m) := by
    rw [hD_eq]
    have hden_le : 2 * (m : ℝ) - 3 ≤ 2 * (m : ℝ) := by linarith
    have hden_pos : 0 < 2 * (m : ℝ) - 3 := by linarith
    calc (5 * Real.pi) / (m : ℝ)
        = (2 * Real.pi / (2 * (m : ℝ))) * 5 := by field_simp [ne_of_gt hm_pos]
      _ ≤ (2 * Real.pi / (2 * (m : ℝ) - 3)) * 5 :=
          mul_le_mul_of_nonneg_right (div_le_div_of_nonneg_left (by positivity) hden_pos hden_le) (by norm_num)
      _ ≤ (2 * Real.pi / (2 * (m : ℝ) - 3)) * ∫ μ in (-1 : ℝ)..1, ce13JetGradSqMu m μ :=
          mul_le_mul_of_nonneg_left hI_grad_bds.1 (by positivity)
  have hD_hi : ballDissipation 1 (ce13JetGrad m) ≤ (22 * Real.pi) / (m : ℝ) := by
    rw [hD_eq]
    have hden_ge : (m : ℝ) ≤ 2 * (m : ℝ) - 3 := by linarith
    have hden_pos : 0 < 2 * (m : ℝ) - 3 := by linarith
    calc (2 * Real.pi / (2 * (m : ℝ) - 3)) * ∫ μ in (-1 : ℝ)..1, ce13JetGradSqMu m μ
        ≤ (2 * Real.pi / (2 * (m : ℝ) - 3)) * 11 :=
          mul_le_mul_of_nonneg_left hI_grad_bds.2 (by positivity)
      _ ≤ (2 * Real.pi / (m : ℝ)) * 11 :=
          mul_le_mul_of_nonneg_right (div_le_div_of_nonneg_left (by positivity) hm_pos hden_ge) (by norm_num)
      _ = (22 * Real.pi) / (m : ℝ) := by ring
  exact ⟨hD_lo, hD_hi⟩

private lemma thm111_part_b :
    -- (b1) CE #13a: Smooth divergence-free mean-zero narrow jet + swirl core keeps β_surf = 4/5 ≤ 1 & σ_rad ≤ 4/5 < 1
    --      yet drives dimensionless advective flux F_adv / (E^var)^{3/2} → +∞!
    (∀ M : ℝ, 0 < M →
      ∃ (m : ℕ) (c : ℝ), 4 ≤ m ∧
        let u_a : Vec3 → Vec3 := fun y => ce13JetVel m y + c • intSwirlVel 1 y
        (∀ x y z : ℝ, 0 < x ^ 2 + y ^ 2 + z ^ 2 →
          (ce13JetGrad m ![x, y, z]).trace = 0) ∧
        ballMeanVel 1 u_a = 0 ∧
        virialBetaSurf 1 u_a = 4 / 5 ∧
        virialSigmaRad 1 u_a ≤ 4 / 5 ∧
        0 < ballVarEnergy 1 u_a ∧
        M < sphereComovAdvFlux 1 u_a / (ballVarEnergy 1 u_a * Real.sqrt (ballVarEnergy 1 u_a))) ∧
    -- (b2) CE #13b: Pure boundary narrow-jet blob blows up F_adv / (√A^var D) → +∞ & σ_rad → +∞,
    --      while BOTH F_adv / (√(σ_rad A^var) D) ≤ 1 AND F_adv / ((E^var)^{1/4} D^{5/4}) ≤ 1 uniformly!
    (∀ M : ℝ, 0 < M →
      ∃ m : ℕ, 4 ≤ m ∧
        let u_b := ce13JetVel m
        let G_b := ce13JetGrad m
        (∀ x y z : ℝ, 0 < x ^ 2 + y ^ 2 + z ^ 2 →
          HasGrad3D (fun a b c => u_b ![a, b, c] 0) (G_b ![x, y, z] 0 0) (G_b ![x, y, z] 0 1) (G_b ![x, y, z] 0 2) x y z ∧
          HasGrad3D (fun a b c => u_b ![a, b, c] 1) (G_b ![x, y, z] 1 0) (G_b ![x, y, z] 1 1) (G_b ![x, y, z] 1 2) x y z ∧
          HasGrad3D (fun a b c => u_b ![a, b, c] 2) (G_b ![x, y, z] 2 0) (G_b ![x, y, z] 2 1) (G_b ![x, y, z] 2 2) x y z ∧
          (G_b ![x, y, z]).trace = 0) ∧
        ballMeanVel 1 u_b = 0 ∧
        M < virialSigmaRad 1 u_b ∧
        M < sphereComovAdvFlux 1 u_b / (Real.sqrt (ballVarCKN 1 u_b) * ballDissipation 1 G_b) ∧
        sphereComovAdvFlux 1 u_b / (Real.sqrt (virialSigmaRad 1 u_b * ballVarCKN 1 u_b) * ballDissipation 1 G_b) ≤ 1 ∧
        sphereComovAdvFlux 1 u_b / ((ballVarEnergy 1 u_b) ^ (1 / 4 : ℝ) * (ballDissipation 1 G_b) ^ (5 / 4 : ℝ)) ≤ 1) := by
  have hpi_ge2 : (2 : ℝ) ≤ Real.pi := Real.two_le_pi
  refine ⟨?_, ?_⟩
  · intro M hM
    obtain ⟨m0, hm0⟩ := exists_nat_gt (10 * Real.sqrt Real.pi * M)
    set m : ℕ := max 4 m0
    have hm4 : 4 ≤ m := le_max_left 4 m0
    have hm_gt : 10 * Real.sqrt Real.pi * M < (m : ℝ) :=
      lt_of_lt_of_le hm0 (by exact_mod_cast le_max_right 4 m0)
    have hm_r : (4 : ℝ) ≤ (m : ℝ) := by exact_mod_cast hm4
    have hm_pos : (0 : ℝ) < (m : ℝ) := by linarith
    have hmean_j := m39_ce13_jet_mean hm4
    obtain ⟨hSrad_lo, _, hSrad_le, hStot_hi, hEj_eq, _, _⟩ := m39_ce13_jet_surf_energy hm4
    obtain ⟨hF_lo, _⟩ := m39_ce13_jet_flux hm4
    obtain ⟨hwi_cont, hwi_bdry, hwi_mean, hwi_ke, _, _⟩ := m39_intSwirl_props (r := 1) zero_lt_one
    have hcj : Continuous (ce13JetVel m) := m39_ce13_jet_cont hm4
    set S_tot : ℝ := sphereInt3D 1 (fun y => vecSqNorm (ce13JetVel m y))
    have hStot_pos : 0 < S_tot := lt_of_lt_of_le (by positivity) (le_trans hSrad_lo hSrad_le)
    have hEi_pos : 0 < ballKineticEnergy 1 (intSwirlVel 1) := by rw [hwi_ke]; positivity
    have hneed_pos : 0 < (5 / 8 : ℝ) * S_tot - ballVarEnergy 1 (ce13JetVel m) := by
      rw [hEj_eq]
      have hden : (14 : ℝ) ≤ 2 * (2 * (m : ℝ) - 1) := by linarith
      have hle : S_tot / (2 * (2 * (m : ℝ) - 1)) ≤ S_tot / 14 :=
        div_le_div_of_nonneg_left (le_of_lt hStot_pos) (by norm_num) hden
      linarith
    set c : ℝ := Real.sqrt (((5 / 8 : ℝ) * S_tot - ballVarEnergy 1 (ce13JetVel m)) /
      ballKineticEnergy 1 (intSwirlVel 1))
    have hc2 : c ^ 2 * ballKineticEnergy 1 (intSwirlVel 1) =
        (5 / 8 : ℝ) * S_tot - ballVarEnergy 1 (ce13JetVel m) := by
      rw [Real.sq_sqrt (div_nonneg (le_of_lt hneed_pos) (le_of_lt hEi_pos)),
        div_mul_cancel₀ _ (ne_of_gt hEi_pos)]
    have hmean_a : ballMeanVel 1 (fun y => ce13JetVel m y + c • intSwirlVel 1 y) = 0 := by
      ext i
      change (3 / (4 * Real.pi * 1 ^ 3)) * ballInt3D 1 (fun y => ce13JetVel m y i + c * intSwirlVel 1 y i) = 0
      have hc1 : Continuous (fun y => ce13JetVel m y i) := (continuous_apply i).comp hcj
      have hc2' : Continuous (fun y => c * intSwirlVel 1 y i) := continuous_const.mul ((continuous_apply i).comp hwi_cont)
      rw [m39_ballInt3D_add 1 hc1 hc2', m39_ballInt3D_const_mul]
      have h1 : ballInt3D 1 (fun y => ce13JetVel m y i) = 0 := by
        have hm' := congr_fun hmean_j i
        simp only [ballMeanVel, Pi.zero_apply] at hm'
        exact (mul_eq_zero.mp hm').resolve_left (by positivity)
      have h2 : ballInt3D 1 (fun y => intSwirlVel 1 y i) = 0 := by
        have hm' := congr_fun hwi_mean i
        simp only [ballMeanVel, Pi.zero_apply] at hm'
        exact (mul_eq_zero.mp hm').resolve_left (by positivity)
      rw [h1, h2]; ring
    have hpt_ortho : ∀ y : Vec3, vecDot (ce13JetVel m y) (intSwirlVel 1 y) = 0 := by
      intro y
      rw [m39_vecDot_expand]
      by_cases hr0 : Real.sqrt (vecSqNorm y) = 0
      · simp [ce13JetVel, hr0]
      · simp only [ce13JetVel, hr0, ↓reduceIte, intSwirlVel, Pi.smul_apply, smul_eq_mul,
          Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.head_cons, Matrix.tail_cons]; ring
    have hEa : ballVarEnergy 1 (fun y => ce13JetVel m y + c • intSwirlVel 1 y) = (5 / 8 : ℝ) * S_tot := by
      unfold ballVarEnergy ballKineticEnergy
      rw [hmean_a]
      have hsub : (fun x => ce13JetVel m x + c • intSwirlVel 1 x - 0) =
          fun x => ce13JetVel m x + c • intSwirlVel 1 x := by funext x; exact sub_zero _
      rw [hsub]
      have hsq_split : (fun y => vecSqNorm (ce13JetVel m y + c • intSwirlVel 1 y)) =
          fun y => vecSqNorm (ce13JetVel m y) + c ^ 2 * vecSqNorm (intSwirlVel 1 y) := by
        funext y
        have ho := hpt_ortho y
        simp only [m39_vecSqNorm_expand, m39_vecDot_expand, Pi.add_apply, Pi.smul_apply, smul_eq_mul] at ho ⊢
        linear_combination 2 * c * ho
      have hc1 : Continuous (fun y => vecSqNorm (ce13JetVel m y)) := by
        have : (fun y => vecSqNorm (ce13JetVel m y)) =
            fun y => ce13JetVel m y 0 ^ 2 + ce13JetVel m y 1 ^ 2 + ce13JetVel m y 2 ^ 2 := by
          funext y; exact m39_vecSqNorm_expand _
        rw [this]
        have f0 := (continuous_apply 0).comp hcj
        have f1 := (continuous_apply 1).comp hcj
        have f2 := (continuous_apply 2).comp hcj
        fun_prop
      have hc2' : Continuous (fun y => c ^ 2 * vecSqNorm (intSwirlVel 1 y)) := by
        have : (fun y => c ^ 2 * vecSqNorm (intSwirlVel 1 y)) =
            fun y => c ^ 2 * (intSwirlVel 1 y 0 ^ 2 + intSwirlVel 1 y 1 ^ 2 + intSwirlVel 1 y 2 ^ 2) := by
          funext y; rw [m39_vecSqNorm_expand]
        rw [this]
        have f0 := (continuous_apply 0).comp hwi_cont
        have f1 := (continuous_apply 1).comp hwi_cont
        have f2 := (continuous_apply 2).comp hwi_cont
        fun_prop
      rw [hsq_split, m39_ballInt3D_add 1 hc1 hc2', m39_ballInt3D_const_mul, mul_add]
      have h1 : (1 / 2 : ℝ) * ballInt3D 1 (fun x => vecSqNorm (ce13JetVel m x)) =
          ballVarEnergy 1 (ce13JetVel m) := by
        unfold ballVarEnergy ballKineticEnergy; rw [hmean_j]
        congr 2; funext x; dsimp only; rw [sub_zero]
      have h2 : (1 / 2 : ℝ) * (c ^ 2 * ballInt3D 1 (fun x => vecSqNorm (intSwirlVel 1 x))) =
          c ^ 2 * ballKineticEnergy 1 (intSwirlVel 1) := by
        unfold ballKineticEnergy; ring
      rw [h1, h2, hc2]; ring
    have hbdry_a : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1, ∀ φ : ℝ,
        ce13JetVel m (sphPoint 1 μ φ) + c • intSwirlVel 1 (sphPoint 1 μ φ) =
        ce13JetVel m (sphPoint 1 μ φ) := fun μ hμ φ => by
      rw [hwi_bdry _ (m39_sphPoint_sqNorm 1 hμ φ), smul_zero, add_zero]
    refine ⟨m, c, hm4, fun x y z hp => (m39_ce13_jet_div_free hm4 x y z hp).2.2.2, hmean_a, ?_, ?_, ?_, ?_⟩
    · unfold virialBetaSurf
      rw [hmean_a, hEa]
      have hS : sphereInt3D 1 (fun y => vecSqNorm (ce13JetVel m y + c • intSwirlVel 1 y - 0)) = S_tot := by
        unfold sphereInt3D
        apply intervalIntegral.integral_congr; intro μ hμ
        apply intervalIntegral.integral_congr; intro φ _
        dsimp only; rw [sub_zero, hbdry_a μ hμ φ]
      rw [hS]; field_simp [ne_of_gt hStot_pos]; ring
    · unfold virialSigmaRad
      rw [hmean_a, hEa]
      have hSr : sphereInt3D 1 (fun y => (vecDot (ce13JetVel m y + c • intSwirlVel 1 y - 0) ((1 : ℝ)⁻¹ • y)) ^ 2) =
          sphereInt3D 1 (fun y => (vecDot (ce13JetVel m y) y) ^ 2) := by
        unfold sphereInt3D
        apply intervalIntegral.integral_congr; intro μ hμ
        apply intervalIntegral.integral_congr; intro φ _
        dsimp only; rw [sub_zero, inv_one, one_smul, hbdry_a μ hμ φ]
      rw [hSr, one_mul, div_le_iff₀ (by positivity)]
      linarith
    · rw [hEa]; positivity
    · have hFa : sphereComovAdvFlux 1 (fun y => ce13JetVel m y + c • intSwirlVel 1 y) =
          sphereComovAdvFlux 1 (ce13JetVel m) := by
        unfold sphereComovAdvFlux sphereAdvFlux
        rw [hmean_a, hmean_j]
        congr 1; apply intervalIntegral.integral_congr; intro μ hμ
        apply intervalIntegral.integral_congr; intro φ _
        dsimp only; rw [sub_zero, sub_zero, hbdry_a μ hμ φ]
      rw [hFa, hEa]
      have hEa_le : (5 / 8 : ℝ) * S_tot ≤ (25 * Real.pi / 16) / (m : ℝ) ^ 2 := by
        calc (5 / 8 : ℝ) * S_tot ≤ (5 / 8 : ℝ) * ((5 * Real.pi / 2) / (m : ℝ) ^ 2) :=
              mul_le_mul_of_nonneg_left hStot_hi (by norm_num)
          _ = (25 * Real.pi / 16) / (m : ℝ) ^ 2 := by ring
      have hsqrt_le : Real.sqrt ((5 / 8 : ℝ) * S_tot) ≤ (5 * Real.sqrt Real.pi / 4) / (m : ℝ) := by
        calc Real.sqrt ((5 / 8 : ℝ) * S_tot)
            ≤ Real.sqrt ((25 * Real.pi / 16) / (m : ℝ) ^ 2) := Real.sqrt_le_sqrt hEa_le
          _ = (5 * Real.sqrt Real.pi / 4) / (m : ℝ) := by
              rw [show (25 * Real.pi / 16) / (m : ℝ) ^ 2 = ((5 * Real.sqrt Real.pi / 4) / (m : ℝ)) ^ 2 by
                rw [div_pow, div_pow, mul_pow, Real.sq_sqrt (le_of_lt Real.pi_pos)]; ring,
                Real.sqrt_sq (by positivity)]
      have hden_le : (5 / 8 : ℝ) * S_tot * Real.sqrt ((5 / 8 : ℝ) * S_tot) ≤
          (125 * Real.pi * Real.sqrt Real.pi / 64) / (m : ℝ) ^ 3 := by
        calc (5 / 8 : ℝ) * S_tot * Real.sqrt ((5 / 8 : ℝ) * S_tot)
            ≤ ((25 * Real.pi / 16) / (m : ℝ) ^ 2) * ((5 * Real.sqrt Real.pi / 4) / (m : ℝ)) :=
              mul_le_mul hEa_le hsqrt_le (Real.sqrt_nonneg _) (by positivity)
          _ = (125 * Real.pi * Real.sqrt Real.pi / 64) / (m : ℝ) ^ 3 := by ring
      rw [lt_div_iff₀ (by positivity)]
      have h1 : (125 / 64 : ℝ) * Real.sqrt Real.pi * M < (m : ℝ) := by
        have : 0 < Real.sqrt Real.pi * M := mul_pos (Real.sqrt_pos.mpr Real.pi_pos) hM
        linarith
      have h2 : M * ((125 * Real.pi * Real.sqrt Real.pi / 64) / (m : ℝ) ^ 3) < Real.pi / (m : ℝ) ^ 2 := by
        have hmul := mul_lt_mul_of_pos_right h1 (by positivity : 0 < Real.pi / (m : ℝ) ^ 3)
        have hl : M * ((125 * Real.pi * Real.sqrt Real.pi / 64) / (m : ℝ) ^ 3) =
            ((125 / 64 : ℝ) * Real.sqrt Real.pi * M) * (Real.pi / (m : ℝ) ^ 3) := by ring
        have hr : (m : ℝ) * (Real.pi / (m : ℝ) ^ 3) = Real.pi / (m : ℝ) ^ 2 := by
          field_simp [ne_of_gt hm_pos]
        linarith
      calc M * ((5 / 8 : ℝ) * S_tot * Real.sqrt ((5 / 8 : ℝ) * S_tot))
          ≤ M * ((125 * Real.pi * Real.sqrt Real.pi / 64) / (m : ℝ) ^ 3) :=
            mul_le_mul_of_nonneg_left hden_le (le_of_lt hM)
        _ < Real.pi / (m : ℝ) ^ 2 := h2
        _ ≤ sphereComovAdvFlux 1 (ce13JetVel m) := hF_lo
  · -- (b2) CE #13b: Pure boundary narrow-jet blob
    intro M hM
    obtain ⟨m0, hm0⟩ := exists_nat_gt ((100 * Real.sqrt Real.pi * M + 4) ^ 2)
    set m : ℕ := max 4 m0
    have hm4 : 4 ≤ m := le_max_left 4 m0
    have hm_r : (4 : ℝ) ≤ (m : ℝ) := by exact_mod_cast hm4
    have hm_pos : (0 : ℝ) < (m : ℝ) := by linarith
    have hm_gt : (100 * Real.sqrt Real.pi * M + 4) ^ 2 < (m : ℝ) :=
      lt_of_lt_of_le hm0 (by exact_mod_cast le_max_right 4 m0)
    have hsqrt_m : 100 * Real.sqrt Real.pi * M + 4 < Real.sqrt (m : ℝ) := by
      have := Real.sqrt_lt_sqrt (by positivity) hm_gt
      rwa [Real.sqrt_sq (by positivity)] at this
    have hmean_j := m39_ce13_jet_mean hm4
    obtain ⟨hSrad_lo, _, _, hStot_hi, hEj_eq, hEj_lo, hEj_hi⟩ := m39_ce13_jet_surf_energy hm4
    obtain ⟨hF_lo, hF_hi⟩ := m39_ce13_jet_flux hm4
    obtain ⟨hD_lo, hD_hi⟩ := m39_ce13_jet_diss hm4
    have hEj_pos : 0 < ballVarEnergy 1 (ce13JetVel m) := lt_of_lt_of_le (by positivity) hEj_lo
    have hD_pos : 0 < ballDissipation 1 (ce13JetGrad m) := lt_of_lt_of_le (by positivity) hD_lo
    have hA_eq : ballVarCKN 1 (ce13JetVel m) = ballVarEnergy 1 (ce13JetVel m) := by
      unfold ballVarCKN; exact div_one _
    have hsig_eq : virialSigmaRad 1 (ce13JetVel m) =
        sphereInt3D 1 (fun y => (vecDot (ce13JetVel m y) y) ^ 2) / (2 * ballVarEnergy 1 (ce13JetVel m)) := by
      unfold virialSigmaRad
      rw [hmean_j, one_mul]
      congr 1; unfold sphereInt3D
      apply intervalIntegral.integral_congr; intro μ _
      apply intervalIntegral.integral_congr; intro φ _
      dsimp only; rw [sub_zero, inv_one, one_smul]
    have hsig_lo : (m : ℝ) / 2 ≤ virialSigmaRad 1 (ce13JetVel m) := by
      rw [hsig_eq, le_div_iff₀ (by linarith), hEj_eq]
      have hcalc : (m : ℝ) / 2 * (2 * (sphereInt3D 1 (fun y => vecSqNorm (ce13JetVel m y)) / (2 * (2 * (m : ℝ) - 1)))) =
          ((m : ℝ) / (2 * (2 * (m : ℝ) - 1))) * sphereInt3D 1 (fun y => vecSqNorm (ce13JetVel m y)) := by ring
      rw [hcalc]
      have hf1 : (m : ℝ) / (2 * (2 * (m : ℝ) - 1)) ≤ 2 / 5 := by
        rw [div_le_div_iff₀ (by linarith) (by norm_num)]; linarith
      calc ((m : ℝ) / (2 * (2 * (m : ℝ) - 1))) * sphereInt3D 1 (fun y => vecSqNorm (ce13JetVel m y))
          ≤ (2 / 5 : ℝ) * ((5 * Real.pi / 2) / (m : ℝ) ^ 2) :=
            mul_le_mul hf1 hStot_hi (m39_sphereInt3D_nonneg 1 fun _ => by rw [m39_vecSqNorm_expand]; positivity) (by norm_num)
        _ = Real.pi / (m : ℝ) ^ 2 := by ring
        _ ≤ sphereInt3D 1 (fun y => (vecDot (ce13JetVel m y) y) ^ 2) := hSrad_lo
    refine ⟨m, hm4, fun x y z hp => m39_ce13_jet_div_free hm4 x y z hp, hmean_j, ?_, ?_, ?_, ?_⟩
    · have hsqpi : 1 ≤ Real.sqrt Real.pi := by
        rw [← Real.sqrt_one]; exact Real.sqrt_le_sqrt (by linarith)
      have h1 : 2 * M < 100 * Real.sqrt Real.pi * M + 4 := by nlinarith
      have h1_gt4 : 4 < 100 * Real.sqrt Real.pi * M + 4 := by nlinarith
      have h2 : 100 * Real.sqrt Real.pi * M + 4 < (100 * Real.sqrt Real.pi * M + 4) ^ 2 := by nlinarith [h1_gt4]
      linarith
    · rw [hA_eq, lt_div_iff₀ (mul_pos (Real.sqrt_pos.mpr hEj_pos) hD_pos)]
      have hsqE : Real.sqrt (ballVarEnergy 1 (ce13JetVel m)) ≤
          (2 * Real.sqrt Real.pi) / ((m : ℝ) * Real.sqrt (m : ℝ)) := by
        have h1 : (5 * Real.pi / 4) / (m : ℝ) ^ 3 ≤ (4 * Real.pi) / (m : ℝ) ^ 3 := by
          apply div_le_div_of_nonneg_right _ (by positivity); linarith [Real.pi_pos]
        calc Real.sqrt (ballVarEnergy 1 (ce13JetVel m))
            ≤ Real.sqrt ((4 * Real.pi) / (m : ℝ) ^ 3) := Real.sqrt_le_sqrt (le_trans hEj_hi h1)
          _ = (2 * Real.sqrt Real.pi) / ((m : ℝ) * Real.sqrt (m : ℝ)) := by
              rw [show (4 * Real.pi) / (m : ℝ) ^ 3 = ((2 * Real.sqrt Real.pi) / ((m : ℝ) * Real.sqrt (m : ℝ))) ^ 2 by
                rw [div_pow, mul_pow, mul_pow, Real.sq_sqrt (le_of_lt Real.pi_pos),
                  Real.sq_sqrt (le_of_lt hm_pos)]; ring,
                Real.sqrt_sq (by positivity)]
      have hden_le : Real.sqrt (ballVarEnergy 1 (ce13JetVel m)) * ballDissipation 1 (ce13JetGrad m) ≤
          (44 * Real.pi * Real.sqrt Real.pi) / ((m : ℝ) ^ 2 * Real.sqrt (m : ℝ)) := by
        calc Real.sqrt (ballVarEnergy 1 (ce13JetVel m)) * ballDissipation 1 (ce13JetGrad m)
            ≤ ((2 * Real.sqrt Real.pi) / ((m : ℝ) * Real.sqrt (m : ℝ))) * ((22 * Real.pi) / (m : ℝ)) :=
              mul_le_mul hsqE hD_hi (le_of_lt hD_pos) (by positivity)
          _ = (44 * Real.pi * Real.sqrt Real.pi) / ((m : ℝ) ^ 2 * Real.sqrt (m : ℝ)) := by ring
      have h1 : 44 * Real.sqrt Real.pi * M < Real.sqrt (m : ℝ) := by
        have : 0 < Real.sqrt Real.pi * M := mul_pos (Real.sqrt_pos.mpr Real.pi_pos) hM
        linarith
      have hM_lt : M * ((44 * Real.pi * Real.sqrt Real.pi) / ((m : ℝ) ^ 2 * Real.sqrt (m : ℝ))) <
          Real.pi / (m : ℝ) ^ 2 := by
        have h2 := mul_lt_mul_of_pos_right h1
          (by positivity : 0 < Real.pi / ((m : ℝ) ^ 2 * Real.sqrt (m : ℝ)))
        have hlhs : M * ((44 * Real.pi * Real.sqrt Real.pi) / ((m : ℝ) ^ 2 * Real.sqrt (m : ℝ))) =
            (44 * Real.sqrt Real.pi * M) * (Real.pi / ((m : ℝ) ^ 2 * Real.sqrt (m : ℝ))) := by ring
        have hrhs : Real.sqrt (m : ℝ) * (Real.pi / ((m : ℝ) ^ 2 * Real.sqrt (m : ℝ))) = Real.pi / (m : ℝ) ^ 2 := by
          field_simp [ne_of_gt (Real.sqrt_pos.mpr hm_pos)]
        linarith
      calc M * (Real.sqrt (ballVarEnergy 1 (ce13JetVel m)) * ballDissipation 1 (ce13JetGrad m))
          ≤ M * ((44 * Real.pi * Real.sqrt Real.pi) / ((m : ℝ) ^ 2 * Real.sqrt (m : ℝ))) :=
            mul_le_mul_of_nonneg_left hden_le (le_of_lt hM)
        _ < Real.pi / (m : ℝ) ^ 2 := hM_lt
        _ ≤ sphereComovAdvFlux 1 (ce13JetVel m) := hF_lo
    · rw [hA_eq]
      have hprod : virialSigmaRad 1 (ce13JetVel m) * ballVarEnergy 1 (ce13JetVel m) =
          sphereInt3D 1 (fun y => (vecDot (ce13JetVel m y) y) ^ 2) / 2 := by
        rw [hsig_eq]; field_simp [ne_of_gt hEj_pos]
      have hprod_pos : 0 < virialSigmaRad 1 (ce13JetVel m) * ballVarEnergy 1 (ce13JetVel m) := by
        rw [hprod]; linarith [hSrad_lo, show (0 : ℝ) < Real.pi / (m : ℝ) ^ 2 by positivity]
      rw [div_le_one (mul_pos (Real.sqrt_pos.mpr hprod_pos) hD_pos)]
      have hsq_lo : 1 / (m : ℝ) ≤ Real.sqrt (virialSigmaRad 1 (ce13JetVel m) * ballVarEnergy 1 (ce13JetVel m)) := by
        rw [hprod]
        have h1 : (1 / (m : ℝ)) ^ 2 ≤ sphereInt3D 1 (fun y => (vecDot (ce13JetVel m y) y) ^ 2) / 2 := by
          have : 1 / (m : ℝ) ^ 2 ≤ (Real.pi / (m : ℝ) ^ 2) / 2 := by
            rw [show (Real.pi / (m : ℝ) ^ 2) / 2 = (Real.pi / 2) / (m : ℝ) ^ 2 by ring]
            exact div_le_div_of_nonneg_right (by linarith) (sq_nonneg _)
          rw [one_div, inv_pow, ← one_div]; linarith
        calc 1 / (m : ℝ) = Real.sqrt ((1 / (m : ℝ)) ^ 2) := (Real.sqrt_sq (by positivity)).symm
          _ ≤ Real.sqrt (sphereInt3D 1 (fun y => (vecDot (ce13JetVel m y) y) ^ 2) / 2) := Real.sqrt_le_sqrt h1
      calc sphereComovAdvFlux 1 (ce13JetVel m)
          ≤ (9 * Real.pi / 4) / (m : ℝ) ^ 2 := hF_hi
        _ ≤ (5 * Real.pi) / (m : ℝ) ^ 2 := by
            apply div_le_div_of_nonneg_right _ (sq_nonneg _); linarith [Real.pi_pos]
        _ = (1 / (m : ℝ)) * ((5 * Real.pi) / (m : ℝ)) := by ring
        _ ≤ Real.sqrt (virialSigmaRad 1 (ce13JetVel m) * ballVarEnergy 1 (ce13JetVel m)) *
              ballDissipation 1 (ce13JetGrad m) :=
            mul_le_mul hsq_lo hD_lo (by positivity) (Real.sqrt_nonneg _)
    · have hden_pos : 0 < (ballVarEnergy 1 (ce13JetVel m)) ^ (1 / 4 : ℝ) *
          (ballDissipation 1 (ce13JetGrad m)) ^ (5 / 4 : ℝ) :=
        mul_pos (Real.rpow_pos_of_pos hEj_pos _) (Real.rpow_pos_of_pos hD_pos _)
      rw [div_le_one hden_pos]
      have hF_nn : 0 ≤ sphereComovAdvFlux 1 (ce13JetVel m) := le_trans (by positivity) hF_lo
      have hpow4 : (sphereComovAdvFlux 1 (ce13JetVel m)) ^ 4 ≤
          ((ballVarEnergy 1 (ce13JetVel m)) ^ (1 / 4 : ℝ) *
            (ballDissipation 1 (ce13JetGrad m)) ^ (5 / 4 : ℝ)) ^ 4 := by
        rw [mul_pow, ← Real.rpow_natCast (_ ^ (1 / 4 : ℝ)) 4, ← Real.rpow_natCast (_ ^ (5 / 4 : ℝ)) 4,
          ← Real.rpow_mul (le_of_lt hEj_pos), ← Real.rpow_mul (le_of_lt hD_pos)]
        norm_num
        have hF4 : (sphereComovAdvFlux 1 (ce13JetVel m)) ^ 4 ≤ ((9 * Real.pi / 4) / (m : ℝ) ^ 2) ^ 4 :=
          pow_le_pow_left₀ hF_nn hF_hi 4
        have hD5 : ((5 * Real.pi) / (m : ℝ)) ^ 5 ≤ (ballDissipation 1 (ce13JetGrad m)) ^ 5 :=
          pow_le_pow_left₀ (by positivity) hD_lo 5
        have hED : (Real.pi / (4 * (m : ℝ) ^ 3)) * ((5 * Real.pi) / (m : ℝ)) ^ 5 ≤
            ballVarEnergy 1 (ce13JetVel m) * (ballDissipation 1 (ce13JetGrad m)) ^ 5 :=
          mul_le_mul hEj_lo hD5 (by positivity) (le_of_lt hEj_pos)
        have hcomp : ((9 * Real.pi / 4) / (m : ℝ) ^ 2) ^ 4 ≤
            (Real.pi / (4 * (m : ℝ) ^ 3)) * ((5 * Real.pi) / (m : ℝ)) ^ 5 := by
          have hl : ((9 * Real.pi / 4) / (m : ℝ) ^ 2) ^ 4 = (6561 / 256 : ℝ) * (Real.pi ^ 4 / (m : ℝ) ^ 8) := by ring
          have hr : (Real.pi / (4 * (m : ℝ) ^ 3)) * ((5 * Real.pi) / (m : ℝ)) ^ 5 =
              (3125 / 4 : ℝ) * Real.pi ^ 2 * (Real.pi ^ 4 / (m : ℝ) ^ 8) := by ring
          rw [hl, hr]
          exact mul_le_mul_of_nonneg_right (by nlinarith) (by positivity)
        linarith
      exact le_of_pow_le_pow_left₀ (by norm_num : 4 ≠ 0) (le_of_lt hden_pos) hpow4

private lemma m39_fubini_Icc {a b c d : ℝ} (hab : a ≤ b) (hcd : c ≤ d) {g : ℝ → ℝ → ℝ}
    (hg : ContinuousOn (fun p : ℝ × ℝ => g p.1 p.2) (Set.Icc a b ×ˢ Set.Icc c d)) :
    (∫ x in a..b, ∫ y in c..d, g x y) = (∫ y in c..d, ∫ x in a..b, g x y) := by
  have hIoc_sub : Set.Ioc a b ×ˢ Set.Ioc c d ⊆ Set.Icc a b ×ˢ Set.Icc c d :=
    Set.prod_mono Set.Ioc_subset_Icc_self Set.Ioc_subset_Icc_self
  have hcomp : IsCompact (Set.Icc a b ×ˢ Set.Icc c d) := isCompact_Icc.prod isCompact_Icc
  have hint_prod : Integrable (fun p : ℝ × ℝ => g p.1 p.2)
      ((volume.restrict (Set.Ioc a b)).prod (volume.restrict (Set.Ioc c d))) := by
    have h1 : IntegrableOn (fun p : ℝ × ℝ => g p.1 p.2)
        (Set.Icc a b ×ˢ Set.Icc c d) (volume.prod volume) :=
      hg.integrableOn_compact hcomp
    have h2 := h1.mono_set hIoc_sub
    simpa only [IntegrableOn, ← Measure.prod_restrict] using h2
  simp only [intervalIntegral.integral_of_le hab, intervalIntegral.integral_of_le hcd]
  exact MeasureTheory.integral_integral_swap hint_prod

private lemma m39_cont_vecSqNorm {u : Vec3 → Vec3} (hu : Continuous u) :
    Continuous (fun y : Vec3 => vecSqNorm (u y)) := by
  have h : (fun y : Vec3 => vecSqNorm (u y)) =
      fun y => u y 0 ^ 2 + u y 1 ^ 2 + u y 2 ^ 2 := by funext y; exact m39_vecSqNorm_expand _
  rw [h]
  have f0 := (continuous_apply 0).comp hu
  have f1 := (continuous_apply 1).comp hu
  have f2 := (continuous_apply 2).comp hu
  fun_prop

private lemma m39_cont_vecDot {u v : Vec3 → Vec3} (hu : Continuous u) (hv : Continuous v) :
    Continuous (fun y : Vec3 => vecDot (u y) (v y)) := by
  have h : (fun y : Vec3 => vecDot (u y) (v y)) =
      fun y => u y 0 * v y 0 + u y 1 * v y 1 + u y 2 * v y 2 := by funext y; exact m39_vecDot_expand _ _
  rw [h]
  have u0 := (continuous_apply 0).comp hu
  have u1 := (continuous_apply 1).comp hu
  have u2 := (continuous_apply 2).comp hu
  have v0 := (continuous_apply 0).comp hv
  have v1 := (continuous_apply 1).comp hv
  have v2 := (continuous_apply 2).comp hv
  fun_prop

private lemma m39_ballInt3D_vec_cauchy_schwarz {R : ℝ} (hR : 0 ≤ R) {u v : Vec3 → Vec3}
    (hu : Continuous u) (hv : Continuous v) :
    (ballInt3D R (fun y => vecDot (u y) (v y))) ^ 2 ≤
      ballInt3D R (fun y => vecSqNorm (u y)) * ballInt3D R (fun y => vecSqNorm (v y)) := by
  have hq : ∀ t : ℝ,
      0 ≤ ballInt3D R (fun y => vecSqNorm (u y)) * t ^ 2 +
        2 * ballInt3D R (fun y => vecDot (u y) (v y)) * t +
        ballInt3D R (fun y => vecSqNorm (v y)) := by
    intro t
    have hnn : 0 ≤ ballInt3D R (fun y => vecSqNorm (t • u y + v y)) :=
      m39_ballInt3D_nonneg hR fun y => by rw [m39_vecSqNorm_expand]; positivity
    have hexp : (fun y => vecSqNorm (t • u y + v y)) =
        fun y => (t ^ 2 * vecSqNorm (u y) + (2 * t) * vecDot (u y) (v y)) + vecSqNorm (v y) := by
      funext y
      simp only [m39_vecSqNorm_expand, m39_vecDot_expand, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
      ring
    have hcu := m39_cont_vecSqNorm hu
    have hcv := m39_cont_vecSqNorm hv
    have hcuv := m39_cont_vecDot hu hv
    have hc1 : Continuous (fun y => t ^ 2 * vecSqNorm (u y)) := by fun_prop
    have hc2 : Continuous (fun y => (2 * t) * vecDot (u y) (v y)) := by fun_prop
    have hc12 : Continuous (fun y => t ^ 2 * vecSqNorm (u y) + (2 * t) * vecDot (u y) (v y)) := hc1.add hc2
    rw [hexp, m39_ballInt3D_add R hc12 hcv, m39_ballInt3D_add R hc1 hc2,
      m39_ballInt3D_const_mul, m39_ballInt3D_const_mul] at hnn
    linarith
  set A := ballInt3D R (fun y => vecSqNorm (u y))
  set B := ballInt3D R (fun y => vecDot (u y) (v y))
  set C := ballInt3D R (fun y => vecSqNorm (v y))
  have hA : 0 ≤ A := m39_ballInt3D_nonneg hR fun y => by rw [m39_vecSqNorm_expand]; positivity
  have hC : 0 ≤ C := m39_ballInt3D_nonneg hR fun y => by rw [m39_vecSqNorm_expand]; positivity
  by_cases hA0 : A = 0
  · have hlin : ∀ t : ℝ, 0 ≤ 2 * B * t + C := fun t => by
      have := hq t; rw [hA0, zero_mul, zero_add] at this; exact this
    have hB0 : B = 0 := by
      by_contra hne
      have := hlin (-(C + 1) / (2 * B))
      have h1 : 2 * B * (-(C + 1) / (2 * B)) + C = -1 := by
        have h2B : 2 * B ≠ 0 := mul_ne_zero two_ne_zero hne
        field_simp [h2B]; ring
      linarith
    rw [hA0, hB0]; norm_num
  · have hApos : 0 < A := lt_of_le_of_ne hA (Ne.symm hA0)
    have hmin := hq (-B / A)
    have h1 : A * (-B / A) ^ 2 + 2 * B * (-B / A) + C = (A * C - B ^ 2) / A := by
      field_simp [ne_of_gt hApos]; ring
    rw [h1, div_nonneg_iff] at hmin
    rcases hmin with ⟨hnum, _⟩ | ⟨_, hden⟩
    · linarith
    · linarith

private lemma thm111_part_c1_pt :
    -- (c1a) Exact pointwise HasGrad3D radial Gauss |w|⁴ identity + pointwise Cauchy–Schwarz bound
    ∀ (w0 w1 w2 : ℝ → ℝ → ℝ → ℝ) (G : Mat3) (x y z r : ℝ),
        0 ≤ r → x ^ 2 + y ^ 2 + z ^ 2 ≤ r ^ 2 →
        HasGrad3D w0 (G 0 0) (G 0 1) (G 0 2) x y z →
        HasGrad3D w1 (G 1 0) (G 1 1) (G 1 2) x y z →
        HasGrad3D w2 (G 2 0) (G 2 1) (G 2 2) x y z →
        let q : ℝ → ℝ → ℝ → ℝ := fun a b c => (w0 a b c ^ 2 + w1 a b c ^ 2 + w2 a b c ^ 2) ^ 2
        let wv : Vec3 := ![w0 x y z, w1 x y z, w2 x y z]
        (∃ d0 d1 d2 : ℝ,
          HasDerivAt (fun s => s * q s y z) d0 x ∧
          HasDerivAt (fun s => s * q x s z) d1 y ∧
          HasDerivAt (fun s => s * q x y s) d2 z ∧
          d0 + d1 + d2 = 3 * q x y z + 4 * vecSqNorm wv * vecDot wv (G *ᵥ ![x, y, z])) ∧
        (4 * vecSqNorm wv * vecDot wv (G *ᵥ ![x, y, z])) ^ 2 ≤
          16 * r ^ 2 * (vecSqNorm wv) ^ 3 * hsNormSq G := by
    intro w0 w1 w2 G x y z r hr hxyz hw0 hw1 hw2
    dsimp only
    set W : ℝ := w0 x y z ^ 2 + w1 x y z ^ 2 + w2 x y z ^ 2
    have hq_dx : HasDerivAt (fun s => (w0 s y z ^ 2 + w1 s y z ^ 2 + w2 s y z ^ 2) ^ 2)
        (4 * W * (w0 x y z * G 0 0 + w1 x y z * G 1 0 + w2 x y z * G 2 0)) x := by
      have hd := (((hw0.1.pow 2).add (hw1.1.pow 2)).add (hw2.1.pow 2)).pow 2
      refine hd.congr_deriv ?_; dsimp [W]; ring
    have hq_dy : HasDerivAt (fun s => (w0 x s z ^ 2 + w1 x s z ^ 2 + w2 x s z ^ 2) ^ 2)
        (4 * W * (w0 x y z * G 0 1 + w1 x y z * G 1 1 + w2 x y z * G 2 1)) y := by
      have hd := (((hw0.2.1.pow 2).add (hw1.2.1.pow 2)).add (hw2.2.1.pow 2)).pow 2
      refine hd.congr_deriv ?_; dsimp [W]; ring
    have hq_dz : HasDerivAt (fun s => (w0 x y s ^ 2 + w1 x y s ^ 2 + w2 x y s ^ 2) ^ 2)
        (4 * W * (w0 x y z * G 0 2 + w1 x y z * G 1 2 + w2 x y z * G 2 2)) z := by
      have hd := (((hw0.2.2.pow 2).add (hw1.2.2.pow 2)).add (hw2.2.2.pow 2)).pow 2
      refine hd.congr_deriv ?_; dsimp [W]; ring
    refine ⟨⟨_, _, _, (hasDerivAt_id x).mul hq_dx, (hasDerivAt_id y).mul hq_dy,
        (hasDerivAt_id z).mul hq_dz, ?_⟩, ?_⟩
    · simp only [id_eq, one_mul, m39_vecSqNorm_expand, m39_vecDot_expand, Matrix.mulVec, dotProduct,
        Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons]
      dsimp [W]; ring
    · have hW_nn : 0 ≤ W := by dsimp [W]; positivity
      have hvec : vecSqNorm ![w0 x y z, w1 x y z, w2 x y z] = W := by
        simp [m39_vecSqNorm_expand, W]
      rw [hvec]
      have hcs1 : (vecDot ![w0 x y z, w1 x y z, w2 x y z] (G *ᵥ ![x, y, z])) ^ 2 ≤
          W * vecSqNorm (G *ᵥ ![x, y, z]) := by
        simp only [m39_vecDot_expand, m39_vecSqNorm_expand, Matrix.cons_val_zero, Matrix.cons_val_one,
          Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
        set a0 := (G *ᵥ ![x, y, z]) 0
        set a1 := (G *ᵥ ![x, y, z]) 1
        set a2 := (G *ᵥ ![x, y, z]) 2
        dsimp [W]
        have hdiff : (w0 x y z ^ 2 + w1 x y z ^ 2 + w2 x y z ^ 2) * (a0 ^ 2 + a1 ^ 2 + a2 ^ 2) -
            (w0 x y z * a0 + w1 x y z * a1 + w2 x y z * a2) ^ 2 =
            (w0 x y z * a1 - w1 x y z * a0) ^ 2 + (w0 x y z * a2 - w2 x y z * a0) ^ 2 +
            (w1 x y z * a2 - w2 x y z * a1) ^ 2 := by ring
        have hnn : (0 : ℝ) ≤ (w0 x y z * a1 - w1 x y z * a0) ^ 2 +
            (w0 x y z * a2 - w2 x y z * a0) ^ 2 + (w1 x y z * a2 - w2 x y z * a1) ^ 2 := by positivity
        linarith
      have hcs2 : vecSqNorm (G *ᵥ ![x, y, z]) ≤ hsNormSq G * (x ^ 2 + y ^ 2 + z ^ 2) := by
        rw [m39_vecSqNorm_expand, m39_hsNormSq_expand]
        simp only [Matrix.mulVec, dotProduct, Fin.sum_univ_three, Matrix.cons_val_zero,
          Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
        have hdiff :
            (G 0 0 ^ 2 + G 0 1 ^ 2 + G 0 2 ^ 2 + G 1 0 ^ 2 + G 1 1 ^ 2 + G 1 2 ^ 2 +
              G 2 0 ^ 2 + G 2 1 ^ 2 + G 2 2 ^ 2) * (x ^ 2 + y ^ 2 + z ^ 2) -
            ((G 0 0 * x + G 0 1 * y + G 0 2 * z) ^ 2 +
              (G 1 0 * x + G 1 1 * y + G 1 2 * z) ^ 2 +
              (G 2 0 * x + G 2 1 * y + G 2 2 * z) ^ 2) =
            (G 0 0 * y - G 0 1 * x) ^ 2 + (G 0 0 * z - G 0 2 * x) ^ 2 + (G 0 1 * z - G 0 2 * y) ^ 2 +
            (G 1 0 * y - G 1 1 * x) ^ 2 + (G 1 0 * z - G 1 2 * x) ^ 2 + (G 1 1 * z - G 1 2 * y) ^ 2 +
            (G 2 0 * y - G 2 1 * x) ^ 2 + (G 2 0 * z - G 2 2 * x) ^ 2 + (G 2 1 * z - G 2 2 * y) ^ 2 := by ring
        have hnn : (0 : ℝ) ≤
            (G 0 0 * y - G 0 1 * x) ^ 2 + (G 0 0 * z - G 0 2 * x) ^ 2 + (G 0 1 * z - G 0 2 * y) ^ 2 +
            (G 1 0 * y - G 1 1 * x) ^ 2 + (G 1 0 * z - G 1 2 * x) ^ 2 + (G 1 1 * z - G 1 2 * y) ^ 2 +
            (G 2 0 * y - G 2 1 * x) ^ 2 + (G 2 0 * z - G 2 2 * x) ^ 2 + (G 2 1 * z - G 2 2 * y) ^ 2 := by
          positivity
        linarith
      have hcs3 : vecSqNorm (G *ᵥ ![x, y, z]) ≤ hsNormSq G * r ^ 2 :=
        le_trans hcs2 (mul_le_mul_of_nonneg_left hxyz (by rw [m39_hsNormSq_expand]; positivity))
      have hmul : (vecDot ![w0 x y z, w1 x y z, w2 x y z] (G *ᵥ ![x, y, z])) ^ 2 ≤
          W * (hsNormSq G * r ^ 2) := le_trans hcs1 (mul_le_mul_of_nonneg_left hcs3 hW_nn)
      have hW2_nn : 0 ≤ 16 * W ^ 2 := by positivity
      calc (4 * W * vecDot ![w0 x y z, w1 x y z, w2 x y z] (G *ᵥ ![x, y, z])) ^ 2
          = (16 * W ^ 2) * (vecDot ![w0 x y z, w1 x y z, w2 x y z] (G *ᵥ ![x, y, z])) ^ 2 := by ring
        _ ≤ (16 * W ^ 2) * (W * (hsNormSq G * r ^ 2)) := mul_le_mul_of_nonneg_left hmul hW2_nn
        _ = 16 * r ^ 2 * W ^ 3 * hsNormSq G := by ring

private lemma thm111_part_c1_ftc :
    -- (c1b) Exact 3D spherical-coordinate radial FTC Gauss |w|⁴ integral identity
    ∀ (r : ℝ) (w : Vec3 → Vec3) (g : ℝ → ℝ → ℝ → ℝ),
        0 ≤ r → Continuous w →
        ContinuousOn (fun p : ℝ × ℝ × ℝ => g p.1 p.2.1 p.2.2)
          (Set.Icc 0 r ×ˢ (Set.Icc (-1 : ℝ) 1 ×ˢ Set.Icc (0 : ℝ) (2 * Real.pi))) →
        (∀ μ ∈ Set.Icc (-1 : ℝ) 1, ∀ φ ∈ Set.Icc (0 : ℝ) (2 * Real.pi), ∀ ρ ∈ Set.Icc (0 : ℝ) r,
          HasDerivAt (fun s => (vecSqNorm (w (sphPoint s μ φ))) ^ 2) (g ρ μ φ) ρ) →
        r * sphereInt3D r (fun y => (vecSqNorm (w y)) ^ 2) =
          3 * ballInt3D r (fun y => (vecSqNorm (w y)) ^ 2) +
          ∫ ρ in (0 : ℝ)..r, ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 3 * g ρ μ φ := by
    intro r w g hr hw hg hderiv
    set q : ℝ → ℝ → ℝ → ℝ := fun ρ μ φ => (vecSqNorm (w (sphPoint ρ μ φ))) ^ 2
    have hq_cont : Continuous (fun p : ℝ × ℝ × ℝ => q p.1 p.2.1 p.2.2) := by
      have h1 : Continuous (fun p : ℝ × ℝ × ℝ => sphPoint p.1 p.2.1 p.2.2) := by
        refine continuous_pi fun i => ?_
        fin_cases i
        · change Continuous (fun p : ℝ × ℝ × ℝ => p.1 * Real.sqrt (1 - p.2.1 ^ 2) * Real.cos p.2.2); fun_prop
        · change Continuous (fun p : ℝ × ℝ × ℝ => p.1 * Real.sqrt (1 - p.2.1 ^ 2) * Real.sin p.2.2); fun_prop
        · change Continuous (fun p : ℝ × ℝ × ℝ => p.1 * p.2.1); fun_prop
      exact ((m39_cont_vecSqNorm hw).comp h1).pow 2
    have hftc_pt : ∀ μ ∈ Set.Icc (-1 : ℝ) 1, ∀ φ ∈ Set.Icc (0 : ℝ) (2 * Real.pi),
        r ^ 3 * q r μ φ = ∫ ρ in (0 : ℝ)..r, (3 * ρ ^ 2 * q ρ μ φ + ρ ^ 3 * g ρ μ φ) := by
      intro μ hμ φ hφ
      have hint : IntervalIntegrable (fun ρ => 3 * ρ ^ 2 * q ρ μ φ + ρ ^ 3 * g ρ μ φ) volume 0 r := by
        have h1 : ContinuousOn (fun ρ => 3 * ρ ^ 2 * q ρ μ φ) (Set.Icc 0 r) :=
          ((continuous_const.mul (continuous_id.pow 2)).mul
            (hq_cont.comp (continuous_id.prodMk (continuous_const.prodMk continuous_const)))).continuousOn
        have h2 : ContinuousOn (fun ρ => ρ ^ 3 * g ρ μ φ) (Set.Icc 0 r) := by
          have hmap : Set.MapsTo (fun ρ : ℝ => (ρ, μ, φ)) (Set.Icc 0 r)
              (Set.Icc 0 r ×ˢ (Set.Icc (-1 : ℝ) 1 ×ˢ Set.Icc (0 : ℝ) (2 * Real.pi))) :=
            fun ρ hρ => ⟨hρ, hμ, hφ⟩
          exact (continuous_id.pow 3).continuousOn.mul
            (hg.comp (continuous_id.prodMk (continuous_const.prodMk continuous_const)).continuousOn hmap)
        exact (h1.add h2).intervalIntegrable_of_Icc hr
      have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
        (f := fun ρ => ρ ^ 3 * q ρ μ φ)
        (f' := fun ρ => 3 * ρ ^ 2 * q ρ μ φ + ρ ^ 3 * g ρ μ φ)
        (a := 0) (b := r)
        (fun ρ hρ => by
          have hρ' : ρ ∈ Set.Icc (0 : ℝ) r := by rwa [Set.uIcc_of_le hr] at hρ
          have hd := ((hasDerivAt_id ρ).pow 3).mul (hderiv μ hμ φ hφ ρ hρ')
          refine hd.congr_deriv ?_; simp only [Pi.pow_apply, id_eq]; dsimp only [q]; ring)
        hint
      rw [hftc, zero_pow (by norm_num : 3 ≠ 0), zero_mul, sub_zero]
    have hL : r * sphereInt3D r (fun y => (vecSqNorm (w y)) ^ 2) =
        ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          ∫ ρ in (0 : ℝ)..r, (3 * ρ ^ 2 * q ρ μ φ + ρ ^ 3 * g ρ μ φ) := by
      unfold sphereInt3D
      rw [← intervalIntegral.integral_const_mul]
      apply intervalIntegral.integral_congr; intro μ hμ
      dsimp only
      rw [← intervalIntegral.integral_const_mul]
      apply intervalIntegral.integral_congr; intro φ hφ
      dsimp only
      have hμ' : μ ∈ Set.Icc (-1 : ℝ) 1 := by rwa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] at hμ
      have hφ' : φ ∈ Set.Icc (0 : ℝ) (2 * Real.pi) := by rwa [Set.uIcc_of_le (by positivity)] at hφ
      rw [show r * (r ^ 2 * (vecSqNorm (w (sphPoint r μ φ))) ^ 2) = r ^ 3 * q r μ φ by dsimp [q]; ring]
      exact hftc_pt μ hμ' φ hφ'
    have hfg_cont : ContinuousOn (fun p : ℝ × ℝ × ℝ => 3 * p.1 ^ 2 * q p.1 p.2.1 p.2.2 + p.1 ^ 3 * g p.1 p.2.1 p.2.2)
        (Set.Icc 0 r ×ˢ (Set.Icc (-1 : ℝ) 1 ×ˢ Set.Icc (0 : ℝ) (2 * Real.pi))) := by
      have h1 : ContinuousOn (fun p : ℝ × ℝ × ℝ => 3 * p.1 ^ 2 * q p.1 p.2.1 p.2.2)
          (Set.Icc 0 r ×ˢ (Set.Icc (-1 : ℝ) 1 ×ˢ Set.Icc (0 : ℝ) (2 * Real.pi))) :=
        ((continuous_const.mul (continuous_fst.pow 2)).mul hq_cont).continuousOn
      have h2 : ContinuousOn (fun p : ℝ × ℝ × ℝ => p.1 ^ 3 * g p.1 p.2.1 p.2.2)
          (Set.Icc 0 r ×ˢ (Set.Icc (-1 : ℝ) 1 ×ˢ Set.Icc (0 : ℝ) (2 * Real.pi))) :=
        (continuous_fst.pow 3).continuousOn.mul hg
      exact h1.add h2
    -- Swap φ and ρ for each μ ∈ [-1, 1]
    have hsw1 : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
        (∫ φ in (0 : ℝ)..(2 * Real.pi), ∫ ρ in (0 : ℝ)..r, (3 * ρ ^ 2 * q ρ μ φ + ρ ^ 3 * g ρ μ φ)) =
        ∫ ρ in (0 : ℝ)..r, ∫ φ in (0 : ℝ)..(2 * Real.pi), (3 * ρ ^ 2 * q ρ μ φ + ρ ^ 3 * g ρ μ φ) := by
      intro μ hμ
      have hμ' : μ ∈ Set.Icc (-1 : ℝ) 1 := by rwa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] at hμ
      apply m39_fubini_Icc (by positivity) hr
      have hmap : Set.MapsTo (fun p : ℝ × ℝ => (p.2, μ, p.1))
          (Set.Icc (0 : ℝ) (2 * Real.pi) ×ˢ Set.Icc (0 : ℝ) r)
          (Set.Icc 0 r ×ˢ (Set.Icc (-1 : ℝ) 1 ×ˢ Set.Icc (0 : ℝ) (2 * Real.pi))) :=
        fun p hp => ⟨hp.2, hμ', hp.1⟩
      exact hfg_cont.comp (continuous_snd.prodMk (continuous_const.prodMk continuous_fst)).continuousOn hmap
    -- Clamp map onto the compact box so parametric continuity works cleanly everywhere
    let cl : ℝ → ℝ → ℝ → ℝ := fun a b t => max a (min b t)
    have hcl_cont : ∀ a b : ℝ, Continuous (cl a b) := fun a b => by dsimp [cl]; fun_prop
    have hcl_mem : ∀ {a b : ℝ}, a ≤ b → ∀ t : ℝ, cl a b t ∈ Set.Icc a b := fun hab t =>
      ⟨le_max_left _ _, max_le hab (min_le_left _ _)⟩
    have hcl_eq : ∀ {a b t : ℝ}, t ∈ Set.Icc a b → cl a b t = t := fun ht => by
      dsimp [cl]; rw [min_eq_right ht.2, max_eq_right ht.1]
    let g_cl : ℝ → ℝ → ℝ → ℝ := fun ρ μ φ =>
      g (cl 0 r ρ) (cl (-1) 1 μ) (cl 0 (2 * Real.pi) φ)
    have hg_cl_cont : Continuous (fun p : ℝ × ℝ × ℝ => g_cl p.1 p.2.1 p.2.2) := by
      have hmap : Continuous (fun p : ℝ × ℝ × ℝ =>
          (cl 0 r p.1, cl (-1) 1 p.2.1, cl 0 (2 * Real.pi) p.2.2)) :=
        ((hcl_cont 0 r).comp continuous_fst).prodMk
          (((hcl_cont (-1) 1).comp (continuous_fst.comp continuous_snd)).prodMk
            ((hcl_cont 0 (2 * Real.pi)).comp (continuous_snd.comp continuous_snd)))
      exact hg.comp_continuous hmap fun p =>
        ⟨hcl_mem hr p.1, hcl_mem (by norm_num) p.2.1, hcl_mem (by positivity) p.2.2⟩
    have hg_cl_eq : ∀ {ρ μ φ : ℝ}, ρ ∈ Set.Icc (0 : ℝ) r → μ ∈ Set.Icc (-1 : ℝ) 1 →
        φ ∈ Set.Icc (0 : ℝ) (2 * Real.pi) → g_cl ρ μ φ = g ρ μ φ := fun hρ hμ hφ => by
      dsimp [g_cl]; rw [hcl_eq hρ, hcl_eq hμ, hcl_eq hφ]
    -- Swap μ and ρ
    have hc1_3 : Continuous (fun p : ℝ × ℝ × ℝ => 3 * p.1 ^ 2 * q p.1 p.2.1 p.2.2) :=
      ((continuous_const (y := (3 : ℝ))).mul (continuous_fst.pow 2)).mul hq_cont
    have hc2_3 : Continuous (fun p : ℝ × ℝ × ℝ => p.1 ^ 3 * g_cl p.1 p.2.1 p.2.2) :=
      (continuous_fst.pow 3).mul hg_cl_cont
    have hsw2 :
        (∫ μ in (-1 : ℝ)..1, ∫ ρ in (0 : ℝ)..r, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          (3 * ρ ^ 2 * q ρ μ φ + ρ ^ 3 * g ρ μ φ)) =
        ∫ ρ in (0 : ℝ)..r, ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          (3 * ρ ^ 2 * q ρ μ φ + ρ ^ 3 * g ρ μ φ) := by
      apply m39_fubini_Icc (by norm_num : (-1 : ℝ) ≤ 1) hr
      have htot_3 : Continuous (fun p : ℝ × ℝ × ℝ =>
          3 * p.1 ^ 2 * q p.1 p.2.1 p.2.2 + p.1 ^ 3 * g_cl p.1 p.2.1 p.2.2) := hc1_3.add hc2_3
      have hmap : Continuous (fun s : (ℝ × ℝ) × ℝ => (s.1.2, s.1.1, s.2)) :=
        (continuous_snd.comp continuous_fst).prodMk
          ((continuous_fst.comp continuous_fst).prodMk continuous_snd)
      have hcont_cl : Continuous (fun p : ℝ × ℝ =>
          ∫ φ in (0 : ℝ)..(2 * Real.pi), (3 * p.2 ^ 2 * q p.2 p.1 φ + p.2 ^ 3 * g_cl p.2 p.1 φ)) :=
        intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
          (f := fun (p : ℝ × ℝ) (φ : ℝ) => 3 * p.2 ^ 2 * q p.2 p.1 φ + p.2 ^ 3 * g_cl p.2 p.1 φ)
          (htot_3.comp hmap) 0 (2 * Real.pi)
      refine hcont_cl.continuousOn.congr fun p hp => ?_
      apply intervalIntegral.integral_congr; intro φ hφ
      have hφ' : φ ∈ Set.Icc (0 : ℝ) (2 * Real.pi) := by rwa [Set.uIcc_of_le (by positivity)] at hφ
      dsimp only; rw [hg_cl_eq hp.2 hp.1 hφ']
    rw [hL, intervalIntegral.integral_congr hsw1, hsw2]
    have hsplit_eq :
        (∫ ρ in (0 : ℝ)..r, ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          (3 * ρ ^ 2 * q ρ μ φ + ρ ^ 3 * g ρ μ φ)) =
        (∫ ρ in (0 : ℝ)..r, ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          (3 * ρ ^ 2 * q ρ μ φ + ρ ^ 3 * g_cl ρ μ φ)) := by
      apply intervalIntegral.integral_congr; intro ρ hρ
      apply intervalIntegral.integral_congr; intro μ hμ
      apply intervalIntegral.integral_congr; intro φ hφ
      have hρ' : ρ ∈ Set.Icc (0 : ℝ) r := by rwa [Set.uIcc_of_le hr] at hρ
      have hμ' : μ ∈ Set.Icc (-1 : ℝ) 1 := by rwa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] at hμ
      have hφ' : φ ∈ Set.Icc (0 : ℝ) (2 * Real.pi) := by rwa [Set.uIcc_of_le (by positivity)] at hφ
      dsimp only; rw [hg_cl_eq hρ' hμ' hφ']
    have hsplit_g :
        (∫ ρ in (0 : ℝ)..r, ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 3 * g_cl ρ μ φ) =
        (∫ ρ in (0 : ℝ)..r, ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 3 * g ρ μ φ) := by
      apply intervalIntegral.integral_congr; intro ρ hρ
      apply intervalIntegral.integral_congr; intro μ hμ
      apply intervalIntegral.integral_congr; intro φ hφ
      have hρ' : ρ ∈ Set.Icc (0 : ℝ) r := by rwa [Set.uIcc_of_le hr] at hρ
      have hμ' : μ ∈ Set.Icc (-1 : ℝ) 1 := by rwa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] at hμ
      have hφ' : φ ∈ Set.Icc (0 : ℝ) (2 * Real.pi) := by rwa [Set.uIcc_of_le (by positivity)] at hφ
      dsimp only; rw [hg_cl_eq hρ' hμ' hφ']
    have hmap2 : Continuous (fun s : (ℝ × ℝ) × ℝ => (s.1.1, s.1.2, s.2)) :=
      (continuous_fst.comp continuous_fst).prodMk
        ((continuous_snd.comp continuous_fst).prodMk continuous_snd)
    have hc1_φ : Continuous (fun p : ℝ × ℝ => ∫ φ in (0 : ℝ)..(2 * Real.pi), 3 * p.1 ^ 2 * q p.1 p.2 φ) :=
      intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
        (f := fun (p : ℝ × ℝ) (φ : ℝ) => 3 * p.1 ^ 2 * q p.1 p.2 φ) (hc1_3.comp hmap2) (0 : ℝ) (2 * Real.pi)
    have hc2_φ : Continuous (fun p : ℝ × ℝ => ∫ φ in (0 : ℝ)..(2 * Real.pi), p.1 ^ 3 * g_cl p.1 p.2 φ) :=
      intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
        (f := fun (p : ℝ × ℝ) (φ : ℝ) => p.1 ^ 3 * g_cl p.1 p.2 φ) (hc2_3.comp hmap2) (0 : ℝ) (2 * Real.pi)
    have hc1_μ : Continuous (fun ρ : ℝ => ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), 3 * ρ ^ 2 * q ρ μ φ) :=
      intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' hc1_φ (-1 : ℝ) 1
    have hc2_μ : Continuous (fun ρ : ℝ => ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 3 * g_cl ρ μ φ) :=
      intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' hc2_φ (-1 : ℝ) 1
    rw [hsplit_eq, ← hsplit_g]
    have hstep1 : ∀ ρ μ : ℝ,
        (∫ φ in (0 : ℝ)..(2 * Real.pi), (3 * ρ ^ 2 * q ρ μ φ + ρ ^ 3 * g_cl ρ μ φ)) =
        (∫ φ in (0 : ℝ)..(2 * Real.pi), 3 * ρ ^ 2 * q ρ μ φ) +
        (∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 3 * g_cl ρ μ φ) := fun ρ μ =>
      intervalIntegral.integral_add
        ((hc1_3.comp (continuous_const.prodMk (continuous_const.prodMk continuous_id))).intervalIntegrable _ _)
        ((hc2_3.comp (continuous_const.prodMk (continuous_const.prodMk continuous_id))).intervalIntegrable _ _)
    simp_rw [hstep1]
    have hstep2 : ∀ ρ : ℝ,
        (∫ μ in (-1 : ℝ)..1, ((∫ φ in (0 : ℝ)..(2 * Real.pi), 3 * ρ ^ 2 * q ρ μ φ) +
          (∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 3 * g_cl ρ μ φ))) =
        (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), 3 * ρ ^ 2 * q ρ μ φ) +
        (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 3 * g_cl ρ μ φ) := fun ρ =>
      intervalIntegral.integral_add
        ((hc1_φ.comp (continuous_const.prodMk continuous_id)).intervalIntegrable _ _)
        ((hc2_φ.comp (continuous_const.prodMk continuous_id)).intervalIntegrable _ _)
    simp_rw [hstep2]
    rw [intervalIntegral.integral_add (hc1_μ.intervalIntegrable _ _) (hc2_μ.intervalIntegrable _ _)]
    congr 1
    unfold ballInt3D
    have h3 : ∀ ρ μ φ : ℝ, 3 * ρ ^ 2 * q ρ μ φ = 3 * (ρ ^ 2 * (vecSqNorm (w (sphPoint ρ μ φ))) ^ 2) := by
      intro ρ μ φ; dsimp [q]; ring
    simp_rw [h3, intervalIntegral.integral_const_mul]

private lemma thm111_part_c2 :
    (∀ t : ℝ, 0 ≤ t → t ≤ 1 →
        (2 - t) ^ 2 * t ^ 4 ≤ 1 ∧
        8 * (2 - t) ^ 2 * t ^ 2 ≤ 32 * t ^ 2 ∧
        2 * (2 - t) ^ 2 * t ^ 4 ≤ 2 * t ^ 2 ∧
        t ^ 4 * t ^ 2 ≤ 2 * t ^ 2) ∧
      (∀ (r : ℝ) (w : Vec3 → Vec3), 0 < r → Continuous w →
        ballInt3D (2 * r) (fun y => vecSqNorm (reflectExtVel r w y)) ≤
          2 * ballInt3D r (fun y => vecSqNorm (w y))) ∧
      (∀ (r s dwtangSq : ℝ) (wval dwrad : Vec3),
        0 < r → 0 < s → s ≤ r → 0 ≤ dwtangSq →
        let ρ := 2 * r - s
        let t := s / r
        ρ ^ 2 * (vecSqNorm ((-(2 * t / r)) • wval - (t ^ 2) • dwrad) +
            (t ^ 2 * s / ρ) ^ 2 * dwtangSq) ≤
          s ^ 2 * (2 * (vecSqNorm dwrad + dwtangSq) + (32 / r ^ 2) * vecSqNorm wval)) := by
  refine ⟨?_, ?_, ?_⟩
  · -- Algebraic ρ̃²-reflection inequalities
    intro t ht0 ht1
    refine ⟨?_, ?_, ?_, ?_⟩
    · have h0 : 0 ≤ (2 - t) * t := by nlinarith
      have h1 : (2 - t) * t ≤ 1 := by nlinarith [sq_nonneg (1 - t)]
      have h2 : (2 - t) ^ 2 * t ^ 2 ≤ 1 := by
        rw [show (2 - t) ^ 2 * t ^ 2 = ((2 - t) * t) ^ 2 by ring]; nlinarith
      have h3 : t ^ 2 ≤ 1 := by nlinarith
      nlinarith [sq_nonneg ((2 - t) * t), sq_nonneg t]
    · have h1 : (2 - t) ^ 2 ≤ 4 := by nlinarith
      nlinarith [sq_nonneg t]
    · have h0 : 0 ≤ (2 - t) * t := by nlinarith
      have h1 : (2 - t) * t ≤ 1 := by nlinarith [sq_nonneg (1 - t)]
      have h2 : (2 - t) ^ 2 * t ^ 2 ≤ 1 := by
        rw [show (2 - t) ^ 2 * t ^ 2 = ((2 - t) * t) ^ 2 by ring]; nlinarith
      nlinarith [sq_nonneg t]
    · have h1 : t ^ 4 ≤ 1 := by
        have : t ^ 2 ≤ 1 := by nlinarith
        nlinarith [sq_nonneg t]
      nlinarith [sq_nonneg t]
  · -- 3D ballInt3D (2*r) norm bound for reflectExtVel r w
    intro r w hr hw
    unfold ballInt3D
    set H : ℝ → ℝ := fun ρ => ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
      ρ ^ 2 * vecSqNorm (w (sphPoint ρ μ φ))
    set Hext : ℝ → ℝ := fun ρ => ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
      ρ ^ 2 * vecSqNorm (reflectExtVel r w (sphPoint ρ μ φ))
    have hH_cont : Continuous H := m39_cont_sph_outer (m39_cont_vecSqNorm hw)
    have hHext_eq_in : ∀ ρ ∈ Set.uIcc (0 : ℝ) r, Hext ρ = H ρ := by
      intro ρ hρ
      have hρ' : 0 ≤ ρ ∧ ρ ≤ r := by simpa [Set.uIcc_of_le (le_of_lt hr)] using hρ
      apply intervalIntegral.integral_congr; intro μ hμ
      apply intervalIntegral.integral_congr; intro φ _
      have hsn : Real.sqrt (vecSqNorm (sphPoint ρ μ φ)) = ρ := by
        rw [m39_sphPoint_sqNorm ρ hμ φ, Real.sqrt_sq hρ'.1]
      dsimp only [reflectExtVel]; rw [hsn]; simp only [hρ'.2, ↓reduceIte]
    have hHext_eq_out : ∀ ρ ∈ Set.Icc r (2 * r),
        Hext ρ = (ρ ^ 2 * ((2 * r - ρ) / r) ^ 4) *
          ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), vecSqNorm (w (sphPoint (2 * r - ρ) μ φ)) := by
      intro ρ hρ
      have hρ0 : 0 ≤ ρ := by linarith [hρ.1]
      have hρp : 0 < ρ := by linarith [hρ.1]
      by_cases hρr : ρ = r
      · rw [hρr]
        have h1 : (2 * r - r) / r = 1 := by field_simp [ne_of_gt hr]; ring
        have h2 : 2 * r - r = r := by ring
        rw [h1, one_pow, mul_one, h2]
        have heq := hHext_eq_in r (by rw [Set.uIcc_of_le (le_of_lt hr)]; exact ⟨le_of_lt hr, le_refl r⟩)
        rw [heq]; dsimp [H]
        simp_rw [intervalIntegral.integral_const_mul]
      · have hgt : ¬(ρ ≤ r) := not_le.mpr (lt_of_le_of_ne hρ.1 (Ne.symm hρr))
        dsimp [Hext]
        have hpt : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1, ∀ φ : ℝ,
            ρ ^ 2 * vecSqNorm (reflectExtVel r w (sphPoint ρ μ φ)) =
            (ρ ^ 2 * ((2 * r - ρ) / r) ^ 4) * vecSqNorm (w (sphPoint (2 * r - ρ) μ φ)) := by
          intro μ hμ φ
          have hsn : Real.sqrt (vecSqNorm (sphPoint ρ μ φ)) = ρ := by
            rw [m39_sphPoint_sqNorm ρ hμ φ, Real.sqrt_sq hρ0]
          have hsm : ((2 * r - ρ) / ρ) • sphPoint ρ μ φ = sphPoint (2 * r - ρ) μ φ := by
            rw [m39_sphPoint_eq_smul, m39_sphPoint_eq_smul, smul_smul, div_mul_cancel₀ _ (ne_of_gt hρp)]
          dsimp only [reflectExtVel]
          rw [hsn]; simp only [hgt, hρ.2, ↓reduceIte]; rw [hsm]
          simp only [m39_vecSqNorm_expand, Pi.smul_apply, smul_eq_mul]; ring
        have hμ' : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
            (∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * vecSqNorm (reflectExtVel r w (sphPoint ρ μ φ))) =
            (ρ ^ 2 * ((2 * r - ρ) / r) ^ 4) *
              ∫ φ in (0 : ℝ)..(2 * Real.pi), vecSqNorm (w (sphPoint (2 * r - ρ) μ φ)) := by
          intro μ hμ
          rw [intervalIntegral.integral_congr (fun φ _ => hpt μ hμ φ), intervalIntegral.integral_const_mul]
        rw [intervalIntegral.integral_congr hμ', intervalIntegral.integral_const_mul]
    have hHext_le_out : ∀ ρ ∈ Set.Icc r (2 * r), Hext ρ ≤ H (2 * r - ρ) := by
      intro ρ hρ
      rw [hHext_eq_out ρ hρ]
      dsimp [H]
      have hfac : ρ ^ 2 * ((2 * r - ρ) / r) ^ 4 ≤ (2 * r - ρ) ^ 2 := by
        set t := (2 * r - ρ) / r
        have ht0 : 0 ≤ t := div_nonneg (by linarith [hρ.2]) (le_of_lt hr)
        have ht1 : t ≤ 1 := (div_le_one hr).mpr (by linarith [hρ.1])
        have hρ_eq : ρ = r * (2 - t) := by dsimp [t]; field_simp [ne_of_gt hr]; ring
        have hs_eq : 2 * r - ρ = r * t := by dsimp [t]; field_simp [ne_of_gt hr]
        have h0 : 0 ≤ (2 - t) * t := by nlinarith
        have h1 : (2 - t) * t ≤ 1 := by nlinarith [sq_nonneg (1 - t)]
        have h2 : (2 - t) ^ 2 * t ^ 2 ≤ 1 := by
          rw [show (2 - t) ^ 2 * t ^ 2 = ((2 - t) * t) ^ 2 by ring]; nlinarith
        rw [hs_eq, hρ_eq]
        have : (r * (2 - t)) ^ 2 * t ^ 4 = ((2 - t) ^ 2 * t ^ 2) * (r * t) ^ 2 := by ring
        rw [this]
        exact mul_le_of_le_one_left (sq_nonneg _) h2
      have hnn : 0 ≤ ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          vecSqNorm (w (sphPoint (2 * r - ρ) μ φ)) :=
        intervalIntegral.integral_nonneg (by norm_num) fun μ _ =>
          intervalIntegral.integral_nonneg (by positivity) fun φ _ => by rw [m39_vecSqNorm_expand]; positivity
      have hHrew : (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
            (2 * r - ρ) ^ 2 * vecSqNorm (w (sphPoint (2 * r - ρ) μ φ))) =
          (2 * r - ρ) ^ 2 * ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
            vecSqNorm (w (sphPoint (2 * r - ρ) μ φ)) := by
        simp_rw [intervalIntegral.integral_const_mul]
      rw [hHrew]
      exact mul_le_mul_of_nonneg_right hfac hnn
    have hint1 : IntervalIntegrable Hext volume 0 r :=
      (hH_cont.intervalIntegrable 0 r).congr (fun ρ hρ => (hHext_eq_in ρ (Set.uIoc_subset_uIcc hρ)).symm)
    have hOut_cont : ContinuousOn Hext (Set.Icc r (2 * r)) := by
      have hbase : Continuous (fun ρ : ℝ => ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          vecSqNorm (w (sphPoint (2 * r - ρ) μ φ))) := by
        have h1 : Continuous (fun ρ : ℝ => ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
            vecSqNorm (w (sphPoint ρ μ φ))) := by
          have hinner : Continuous (fun p : ℝ × ℝ => ∫ φ in (0 : ℝ)..(2 * Real.pi),
              vecSqNorm (w (sphPoint p.1 p.2 φ))) := by
            apply intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
            have hsp : Continuous (fun q : (ℝ × ℝ) × ℝ => sphPoint q.1.1 q.1.2 q.2) := by
              refine continuous_pi fun i => ?_
              fin_cases i
              · change Continuous (fun q : (ℝ × ℝ) × ℝ => q.1.1 * Real.sqrt (1 - q.1.2 ^ 2) * Real.cos q.2); fun_prop
              · change Continuous (fun q : (ℝ × ℝ) × ℝ => q.1.1 * Real.sqrt (1 - q.1.2 ^ 2) * Real.sin q.2); fun_prop
              · change Continuous (fun q : (ℝ × ℝ) × ℝ => q.1.1 * q.1.2); fun_prop
            exact (m39_cont_vecSqNorm hw).comp hsp
          exact intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' hinner (-1 : ℝ) 1
        exact h1.comp (continuous_const.sub continuous_id)
      have hprod : Continuous (fun ρ : ℝ => (ρ ^ 2 * ((2 * r - ρ) / r) ^ 4) *
          ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), vecSqNorm (w (sphPoint (2 * r - ρ) μ φ))) :=
        ((continuous_id.pow 2).mul (((continuous_const.sub continuous_id).div_const r).pow 4)).mul hbase
      exact hprod.continuousOn.congr (fun ρ hρ => hHext_eq_out ρ hρ)
    have hint2 : IntervalIntegrable Hext volume r (2 * r) :=
      hOut_cont.intervalIntegrable_of_Icc (by linarith)
    change ∫ ρ in (0 : ℝ)..(2 * r), Hext ρ ≤ 2 * ∫ ρ in (0 : ℝ)..r, H ρ
    rw [← intervalIntegral.integral_add_adjacent_intervals hint1 hint2,
      intervalIntegral.integral_congr hHext_eq_in]
    have h2_le : ∫ ρ in r..(2 * r), Hext ρ ≤ ∫ ρ in r..(2 * r), H (2 * r - ρ) :=
      intervalIntegral.integral_mono_on (by linarith) hint2
        ((hH_cont.comp (continuous_const.sub continuous_id)).intervalIntegrable r (2 * r))
        hHext_le_out
    have hsub : ∫ ρ in r..(2 * r), H (2 * r - ρ) = ∫ s in (0 : ℝ)..r, H s := by
      have h := intervalIntegral.integral_comp_sub_left (f := H) (a := r) (b := 2 * r) (2 * r)
      simp only [show 2 * r - 2 * r = 0 by ring, show 2 * r - r = r by ring] at h
      exact h
    linarith
  · -- Exact pointwise reflected-gradient bound
    intro r s dwtangSq wval dwrad hr hs hsr hdt
    dsimp only
    set ρ := 2 * r - s
    set t := s / r
    have hρ_pos : 0 < ρ := by dsimp [ρ]; linarith
    have ht0 : 0 ≤ t := div_nonneg (le_of_lt hs) (le_of_lt hr)
    have ht1 : t ≤ 1 := (div_le_one hr).mpr hsr
    have hρ_eq : ρ = r * (2 - t) := by dsimp [ρ, t]; field_simp [ne_of_gt hr]
    have hs_eq : s = r * t := by dsimp [t]; field_simp [ne_of_gt hr]
    have hvec_tri : vecSqNorm ((-(2 * t / r)) • wval - (t ^ 2) • dwrad) ≤
        2 * (4 * t ^ 2 / r ^ 2) * vecSqNorm wval + 2 * t ^ 4 * vecSqNorm dwrad := by
      simp only [m39_vecSqNorm_expand, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
      have hdiff :
          (2 * (4 * t ^ 2 / r ^ 2) * (wval 0 ^ 2 + wval 1 ^ 2 + wval 2 ^ 2) +
            2 * t ^ 4 * (dwrad 0 ^ 2 + dwrad 1 ^ 2 + dwrad 2 ^ 2)) -
          ((-(2 * t / r) * wval 0 - t ^ 2 * dwrad 0) ^ 2 +
            (-(2 * t / r) * wval 1 - t ^ 2 * dwrad 1) ^ 2 +
            (-(2 * t / r) * wval 2 - t ^ 2 * dwrad 2) ^ 2) =
          (-(2 * t / r) * wval 0 + t ^ 2 * dwrad 0) ^ 2 +
          (-(2 * t / r) * wval 1 + t ^ 2 * dwrad 1) ^ 2 +
          (-(2 * t / r) * wval 2 + t ^ 2 * dwrad 2) ^ 2 := by ring
      have hnn : (0 : ℝ) ≤ (-(2 * t / r) * wval 0 + t ^ 2 * dwrad 0) ^ 2 +
          (-(2 * t / r) * wval 1 + t ^ 2 * dwrad 1) ^ 2 +
          (-(2 * t / r) * wval 2 + t ^ 2 * dwrad 2) ^ 2 := by positivity
      linarith
    have h0 : 0 ≤ (2 - t) * t := by nlinarith
    have h1 : (2 - t) * t ≤ 1 := by nlinarith [sq_nonneg (1 - t)]
    have h2 : (2 - t) ^ 2 * t ^ 2 ≤ 1 := by
      rw [show (2 - t) ^ 2 * t ^ 2 = ((2 - t) * t) ^ 2 by ring]; nlinarith
    have h3 : (2 - t) ^ 2 ≤ 4 := by nlinarith
    have h4 : t ^ 4 ≤ 2 := by
      have : t ^ 2 ≤ 1 := by nlinarith
      nlinarith [sq_nonneg t]
    have hcoef_w : ρ ^ 2 * (2 * (4 * t ^ 2 / r ^ 2)) ≤ s ^ 2 * (32 / r ^ 2) := by
      rw [hρ_eq, hs_eq]
      have hl : (r * (2 - t)) ^ 2 * (2 * (4 * t ^ 2 / r ^ 2)) = (8 * (2 - t) ^ 2) * t ^ 2 := by
        field_simp [ne_of_gt hr]; ring
      have hr' : (r * t) ^ 2 * (32 / r ^ 2) = 32 * t ^ 2 := by field_simp [ne_of_gt hr]
      rw [hl, hr']; nlinarith [sq_nonneg t]
    have hcoef_dr : ρ ^ 2 * (2 * t ^ 4) ≤ 2 * s ^ 2 := by
      rw [hρ_eq, hs_eq]
      have hl : (r * (2 - t)) ^ 2 * (2 * t ^ 4) = ((2 - t) ^ 2 * t ^ 2) * (2 * (r * t) ^ 2) := by ring
      rw [hl]; exact mul_le_of_le_one_left (by positivity) h2
    have hcoef_dt : ρ ^ 2 * (t ^ 2 * s / ρ) ^ 2 ≤ 2 * s ^ 2 := by
      have hl : ρ ^ 2 * (t ^ 2 * s / ρ) ^ 2 = t ^ 4 * s ^ 2 := by field_simp [ne_of_gt hρ_pos]
      rw [hl]; exact mul_le_mul_of_nonneg_right h4 (sq_nonneg s)
    have hwnn : 0 ≤ vecSqNorm wval := by rw [m39_vecSqNorm_expand]; positivity
    have hdnn : 0 ≤ vecSqNorm dwrad := by rw [m39_vecSqNorm_expand]; positivity
    calc ρ ^ 2 * (vecSqNorm ((-(2 * t / r)) • wval - (t ^ 2) • dwrad) + (t ^ 2 * s / ρ) ^ 2 * dwtangSq)
        ≤ ρ ^ 2 * (2 * (4 * t ^ 2 / r ^ 2) * vecSqNorm wval + 2 * t ^ 4 * vecSqNorm dwrad) +
            (ρ ^ 2 * (t ^ 2 * s / ρ) ^ 2) * dwtangSq := by
          have := mul_le_mul_of_nonneg_left hvec_tri (sq_nonneg ρ); linarith
      _ = (ρ ^ 2 * (2 * (4 * t ^ 2 / r ^ 2))) * vecSqNorm wval +
            (ρ ^ 2 * (2 * t ^ 4)) * vecSqNorm dwrad +
            (ρ ^ 2 * (t ^ 2 * s / ρ) ^ 2) * dwtangSq := by ring
      _ ≤ (s ^ 2 * (32 / r ^ 2)) * vecSqNorm wval + (2 * s ^ 2) * vecSqNorm dwrad +
            (2 * s ^ 2) * dwtangSq := by
          linarith [mul_le_mul_of_nonneg_right hcoef_w hwnn,
            mul_le_mul_of_nonneg_right hcoef_dr hdnn,
            mul_le_mul_of_nonneg_right hcoef_dt hdt]
      _ = s ^ 2 * (2 * (vecSqNorm dwrad + dwtangSq) + (32 / r ^ 2) * vecSqNorm wval) := by ring

private lemma thm111_part_c3 :
    (∀ X Y : ℝ,
        (539 / 128 : ℝ) * (4 * X ^ 2 + (128 / 3 : ℝ) * Y ^ 2) - (4 * X + 3 * Y) ^ 2 =
          (9 * X - 128 * Y) ^ 2 / 96 ∧
        (0 ≤ X → 0 ≤ Y →
          4 * X + 3 * Y ≤ Real.sqrt (539 / 128) * Real.sqrt (4 * X ^ 2 + (128 / 3 : ℝ) * Y ^ 2))) ∧
      (∀ (r E D L6 S4 Srad Fadv : ℝ),
        0 < r → 0 < E → 0 < D → 0 ≤ L6 → 0 ≤ S4 → 0 ≤ Srad →
        L6 ^ 2 ≤ 4 * D + (256 / (3 * r ^ 2)) * E →
        S4 ≤ L6 ^ 3 * ((3 / r) * Real.sqrt (2 * E) + 4 * Real.sqrt D) →
        |Fadv| ≤ (1 / 2 : ℝ) * Real.sqrt S4 * Real.sqrt Srad →
        let σ_rad := r * Srad / (2 * E)
        let A := E / r
        |Fadv| ≤ Real.sqrt σ_rad *
          (cknElemK1 * ((E * Real.sqrt E) / (r ^ 2 * Real.sqrt r)) + cknElemK2 * Real.sqrt A * D) ∧
        (∀ μ₁ : ℝ, 0 < μ₁ → E ≤ (r ^ 2 / (2 * μ₁)) * D →
          |Fadv| ≤ cknFluxConst μ₁ * Real.sqrt (σ_rad * A) * D ∧
          (0 < σ_rad →
            (|Fadv| / ((E * Real.sqrt E) / (r ^ 2 * Real.sqrt r))) /
              (cknFluxConst μ₁ * Real.sqrt σ_rad) ≤ r ^ 2 * D / E) ∧
          (σ_rad ≤ 1 → ∀ ν : ℝ, 0 < ν →
            |Fadv| / (ν * D) ≤ cknFluxConst μ₁ * (Real.sqrt A / ν))) ∧
        (∀ μ₁ : ℝ, 0 < μ₁ → E ≤ (r ^ 2 / (2 * μ₁)) * D →
          |Fadv| ≤ (1 / 2 : ℝ) * ((3 / r) * (2 * E) ^ (3 / 4 : ℝ) * L6 ^ (3 / 2 : ℝ) +
            3 * (2 * E) ^ (1 / 4 : ℝ) * L6 ^ (3 / 2 : ℝ) * Real.sqrt D) →
          |Fadv| ≤ cknUncondConst μ₁ * E ^ (1 / 4 : ℝ) * D ^ (5 / 4 : ℝ))) := by
  refine ⟨?_, ?_⟩
  · -- Zero-Young Cauchy–Schwarz
    intro X Y
    refine ⟨by ring, fun hX hY => ?_⟩
    have hsq : (4 * X + 3 * Y) ^ 2 ≤ (539 / 128 : ℝ) * (4 * X ^ 2 + (128 / 3 : ℝ) * Y ^ 2) := by
      nlinarith [sq_nonneg (9 * X - 128 * Y)]
    calc 4 * X + 3 * Y = Real.sqrt ((4 * X + 3 * Y) ^ 2) := (Real.sqrt_sq (by linarith)).symm
      _ ≤ Real.sqrt ((539 / 128 : ℝ) * (4 * X ^ 2 + (128 / 3 : ℝ) * Y ^ 2)) := Real.sqrt_le_sqrt hsq
      _ = Real.sqrt (539 / 128) * Real.sqrt (4 * X ^ 2 + (128 / 3 : ℝ) * Y ^ 2) :=
          Real.sqrt_mul (by norm_num) _
  · -- All three elementary Galilean CKN trace-flux inequalities
    intro r E D L6 S4 Srad Fadv hr hE hD hL6 hS4 hSrad hLW hG4 hCS
    dsimp only
    set σ_rad := r * Srad / (2 * E)
    set A := E / r
    have hA_pos : 0 < A := div_pos hE hr
    have hσ_nn : 0 ≤ σ_rad := by positivity
    have hSrad_eq : Srad = 2 * σ_rad * A := by
      dsimp [σ_rad, A]; field_simp [ne_of_gt hr, ne_of_gt hE]
    have hCS' : |Fadv| ≤ Real.sqrt S4 * Real.sqrt (σ_rad * A) / Real.sqrt 2 := by
      rw [hSrad_eq, show 2 * σ_rad * A = 2 * (σ_rad * A) by ring,
        Real.sqrt_mul (by norm_num : (0 : ℝ) ≤ 2)] at hCS
      have hsq2 : (1 / 2 : ℝ) * Real.sqrt S4 * (Real.sqrt 2 * Real.sqrt (σ_rad * A)) =
          Real.sqrt S4 * Real.sqrt (σ_rad * A) / Real.sqrt 2 := by
        have h2ne : Real.sqrt 2 ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr (by norm_num))
        field_simp [h2ne]; rw [Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)]; ring
      linarith
    refine ⟨?_, ?_, ?_⟩
    · -- (i) Zero-Poincaré two-term elementary bound
      set X := Real.sqrt D
      set Y := Real.sqrt (2 * E) / r
      set Q := 4 * D + (256 / (3 * r ^ 2)) * E
      have hQ_pos : 0 < Q := by positivity
      have hQ_eq : 4 * X ^ 2 + (128 / 3 : ℝ) * Y ^ 2 = Q := by
        dsimp [X, Y, Q]; rw [div_pow, Real.sq_sqrt (le_of_lt hD), Real.sq_sqrt (by linarith)]; ring
      have hL6_le : L6 ≤ Real.sqrt Q := by
        calc L6 = Real.sqrt (L6 ^ 2) := (Real.sqrt_sq hL6).symm
          _ ≤ Real.sqrt Q := Real.sqrt_le_sqrt hLW
      have hL6_3 : L6 ^ 3 ≤ Q * Real.sqrt Q := by
        calc L6 ^ 3 ≤ (Real.sqrt Q) ^ 3 := pow_le_pow_left₀ hL6 hL6_le 3
          _ = (Real.sqrt Q) ^ 2 * Real.sqrt Q := by ring
          _ = Q * Real.sqrt Q := by rw [Real.sq_sqrt (le_of_lt hQ_pos)]
      have h4X3Y : (3 / r) * Real.sqrt (2 * E) + 4 * Real.sqrt D ≤
          Real.sqrt (539 / 128) * Real.sqrt Q := by
        rw [show (3 / r) * Real.sqrt (2 * E) + 4 * Real.sqrt D = 4 * X + 3 * Y by dsimp [X, Y]; ring, ← hQ_eq]
        have hsq : (4 * X + 3 * Y) ^ 2 ≤ (539 / 128 : ℝ) * (4 * X ^ 2 + (128 / 3 : ℝ) * Y ^ 2) := by
          nlinarith [sq_nonneg (9 * X - 128 * Y)]
        calc 4 * X + 3 * Y = Real.sqrt ((4 * X + 3 * Y) ^ 2) := (Real.sqrt_sq (by positivity)).symm
          _ ≤ Real.sqrt ((539 / 128 : ℝ) * (4 * X ^ 2 + (128 / 3 : ℝ) * Y ^ 2)) := Real.sqrt_le_sqrt hsq
          _ = Real.sqrt (539 / 128) * Real.sqrt (4 * X ^ 2 + (128 / 3 : ℝ) * Y ^ 2) :=
              Real.sqrt_mul (by norm_num) _
      have hS4_le : S4 ≤ Real.sqrt (539 / 128) * Q ^ 2 := by
        calc S4 ≤ L6 ^ 3 * ((3 / r) * Real.sqrt (2 * E) + 4 * Real.sqrt D) := hG4
          _ ≤ (Q * Real.sqrt Q) * (Real.sqrt (539 / 128) * Real.sqrt Q) :=
              mul_le_mul hL6_3 h4X3Y (by positivity) (by positivity)
          _ = Real.sqrt (539 / 128) * (Q * (Real.sqrt Q * Real.sqrt Q)) := by ring
          _ = Real.sqrt (539 / 128) * Q ^ 2 := by rw [Real.mul_self_sqrt (le_of_lt hQ_pos)]; ring
      have h539_q : Real.sqrt (Real.sqrt (539 / 128)) = (539 / 128 : ℝ) ^ (1 / 4 : ℝ) := by
        rw [Real.sqrt_eq_rpow, Real.sqrt_eq_rpow, ← Real.rpow_mul (by norm_num)]; norm_num
      have hsqrtS4 : Real.sqrt S4 ≤ ((539 / 128 : ℝ) ^ (1 / 4 : ℝ)) * Q := by
        calc Real.sqrt S4 ≤ Real.sqrt (Real.sqrt (539 / 128) * Q ^ 2) := Real.sqrt_le_sqrt hS4_le
          _ = Real.sqrt (Real.sqrt (539 / 128)) * Real.sqrt (Q ^ 2) := Real.sqrt_mul (Real.sqrt_nonneg _) _
          _ = ((539 / 128 : ℝ) ^ (1 / 4 : ℝ)) * Q := by rw [h539_q, Real.sqrt_sq (le_of_lt hQ_pos)]
      have hsqrtA : Real.sqrt A = Real.sqrt E / Real.sqrt r := Real.sqrt_div (le_of_lt hE) r
      have h2ne : Real.sqrt 2 ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr (by norm_num))
      have hsq2 : Real.sqrt 2 * Real.sqrt 2 = 2 := Real.mul_self_sqrt (by norm_num)
      calc |Fadv| ≤ Real.sqrt S4 * Real.sqrt (σ_rad * A) / Real.sqrt 2 := hCS'
        _ ≤ (((539 / 128 : ℝ) ^ (1 / 4 : ℝ)) * Q) * Real.sqrt (σ_rad * A) / Real.sqrt 2 := by
            apply div_le_div_of_nonneg_right _ (Real.sqrt_nonneg _)
            exact mul_le_mul_of_nonneg_right hsqrtS4 (Real.sqrt_nonneg _)
        _ = Real.sqrt σ_rad *
              (cknElemK1 * ((E * Real.sqrt E) / (r ^ 2 * Real.sqrt r)) + cknElemK2 * Real.sqrt A * D) := by
            rw [Real.sqrt_mul hσ_nn]
            dsimp [cknElemK1, cknElemK2, Q]
            have hA_mul : Real.sqrt A * (E / r ^ 2) = (E * Real.sqrt E) / (r ^ 2 * Real.sqrt r) := by
              rw [hsqrtA]; field_simp [ne_of_gt hr, ne_of_gt (Real.sqrt_pos.mpr hr)]
            have h4 : (4 : ℝ) / Real.sqrt 2 = 2 * Real.sqrt 2 := by field_simp [h2ne]; linarith
            have h256 : (256 / 3 : ℝ) / Real.sqrt 2 = 128 * Real.sqrt 2 / 3 := by field_simp [h2ne]; linarith
            calc ((539 / 128 : ℝ) ^ (1 / 4 : ℝ)) * (4 * D + 256 / (3 * r ^ 2) * E) *
                    (Real.sqrt σ_rad * Real.sqrt A) / Real.sqrt 2
                = Real.sqrt σ_rad * ((539 / 128 : ℝ) ^ (1 / 4 : ℝ)) *
                    (((256 / 3 : ℝ) / Real.sqrt 2) * (Real.sqrt A * (E / r ^ 2)) +
                      ((4 : ℝ) / Real.sqrt 2) * Real.sqrt A * D) := by ring
              _ = Real.sqrt σ_rad * (((128 * Real.sqrt 2 / 3) * (539 / 128 : ℝ) ^ (1 / 4 : ℝ)) *
                    ((E * Real.sqrt E) / (r ^ 2 * Real.sqrt r)) +
                    (2 * Real.sqrt 2 * (539 / 128 : ℝ) ^ (1 / 4 : ℝ)) * Real.sqrt A * D) := by
                  rw [hA_mul, h4, h256]; ring
    · -- (ii) Virial-gated linear-D bound + Taylor-microscale bill + Gate-A absorption
      intro μ₁ hμ₁ hPoin
      have hAsq_pos : 0 < cknASq μ₁ := by unfold cknASq; positivity
      have hL6_sq : L6 ^ 2 ≤ cknASq μ₁ * D := by
        calc L6 ^ 2 ≤ 4 * D + (256 / (3 * r ^ 2)) * E := hLW
          _ ≤ 4 * D + (256 / (3 * r ^ 2)) * ((r ^ 2 / (2 * μ₁)) * D) := by
              linarith [mul_le_mul_of_nonneg_left hPoin (by positivity : (0 : ℝ) ≤ 256 / (3 * r ^ 2))]
          _ = cknASq μ₁ * D := by unfold cknASq; field_simp [ne_of_gt hr, ne_of_gt hμ₁]; ring
      have hL6_le : L6 ≤ Real.sqrt (cknASq μ₁) * Real.sqrt D := by
        calc L6 = Real.sqrt (L6 ^ 2) := (Real.sqrt_sq hL6).symm
          _ ≤ Real.sqrt (cknASq μ₁ * D) := Real.sqrt_le_sqrt hL6_sq
          _ = Real.sqrt (cknASq μ₁) * Real.sqrt D := Real.sqrt_mul (le_of_lt hAsq_pos) _
      have hE_over_r : Real.sqrt (2 * E) / r ≤ Real.sqrt D / Real.sqrt μ₁ := by
        have h1 : 2 * E / r ^ 2 ≤ D / μ₁ := by
          rw [div_le_div_iff₀ (sq_pos_of_pos hr) hμ₁]
          have h2 : E * (2 * μ₁) ≤ r ^ 2 * D := by
            have hmul := mul_le_mul_of_nonneg_right hPoin (by positivity : (0 : ℝ) ≤ 2 * μ₁)
            rw [show r ^ 2 / (2 * μ₁) * D * (2 * μ₁) = r ^ 2 * D by field_simp [ne_of_gt hμ₁]] at hmul
            exact hmul
          linarith
        calc Real.sqrt (2 * E) / r = Real.sqrt (2 * E / r ^ 2) := by
              rw [Real.sqrt_div (by linarith), Real.sqrt_sq (le_of_lt hr)]
          _ ≤ Real.sqrt (D / μ₁) := Real.sqrt_le_sqrt h1
          _ = Real.sqrt D / Real.sqrt μ₁ := Real.sqrt_div (le_of_lt hD) _
      have hS4_le : S4 ≤ ((Real.sqrt (cknASq μ₁)) ^ 3 * (4 + 3 / Real.sqrt μ₁)) * D ^ 2 := by
        have h3 : L6 ^ 3 ≤ (Real.sqrt (cknASq μ₁)) ^ 3 * (D * Real.sqrt D) := by
          calc L6 ^ 3 ≤ (Real.sqrt (cknASq μ₁) * Real.sqrt D) ^ 3 := pow_le_pow_left₀ hL6 hL6_le 3
            _ = (Real.sqrt (cknASq μ₁)) ^ 3 * ((Real.sqrt D) ^ 2 * Real.sqrt D) := by ring
            _ = (Real.sqrt (cknASq μ₁)) ^ 3 * (D * Real.sqrt D) := by rw [Real.sq_sqrt (le_of_lt hD)]
        have hsum : (3 / r) * Real.sqrt (2 * E) + 4 * Real.sqrt D ≤ (4 + 3 / Real.sqrt μ₁) * Real.sqrt D := by
          have hstep : (3 / r) * Real.sqrt (2 * E) = 3 * (Real.sqrt (2 * E) / r) := by ring
          have hmul := mul_le_mul_of_nonneg_left hE_over_r (by norm_num : (0 : ℝ) ≤ 3)
          have hrhs : 3 * (Real.sqrt D / Real.sqrt μ₁) = (3 / Real.sqrt μ₁) * Real.sqrt D := by ring
          linarith
        calc S4 ≤ L6 ^ 3 * ((3 / r) * Real.sqrt (2 * E) + 4 * Real.sqrt D) := hG4
          _ ≤ ((Real.sqrt (cknASq μ₁)) ^ 3 * (D * Real.sqrt D)) * ((4 + 3 / Real.sqrt μ₁) * Real.sqrt D) :=
              mul_le_mul h3 hsum (by positivity) (by positivity)
          _ = ((Real.sqrt (cknASq μ₁)) ^ 3 * (4 + 3 / Real.sqrt μ₁)) * (D * (Real.sqrt D * Real.sqrt D)) := by ring
          _ = ((Real.sqrt (cknASq μ₁)) ^ 3 * (4 + 3 / Real.sqrt μ₁)) * D ^ 2 := by
              rw [Real.mul_self_sqrt (le_of_lt hD)]; ring
      have hC_pos : 0 < cknFluxConst μ₁ := by unfold cknFluxConst; positivity
      have hF_ckn : |Fadv| ≤ cknFluxConst μ₁ * Real.sqrt (σ_rad * A) * D := by
        have hsqrtS4 : Real.sqrt S4 ≤ Real.sqrt ((Real.sqrt (cknASq μ₁)) ^ 3 * (4 + 3 / Real.sqrt μ₁)) * D := by
          calc Real.sqrt S4 ≤ Real.sqrt (((Real.sqrt (cknASq μ₁)) ^ 3 * (4 + 3 / Real.sqrt μ₁)) * D ^ 2) :=
                Real.sqrt_le_sqrt hS4_le
            _ = Real.sqrt ((Real.sqrt (cknASq μ₁)) ^ 3 * (4 + 3 / Real.sqrt μ₁)) * Real.sqrt (D ^ 2) :=
                Real.sqrt_mul (by positivity) _
            _ = Real.sqrt ((Real.sqrt (cknASq μ₁)) ^ 3 * (4 + 3 / Real.sqrt μ₁)) * D := by
                rw [Real.sqrt_sq (le_of_lt hD)]
        unfold cknFluxConst
        calc |Fadv| ≤ Real.sqrt S4 * Real.sqrt (σ_rad * A) / Real.sqrt 2 := hCS'
          _ ≤ (Real.sqrt ((Real.sqrt (cknASq μ₁)) ^ 3 * (4 + 3 / Real.sqrt μ₁)) * D) *
                Real.sqrt (σ_rad * A) / Real.sqrt 2 := by
              apply div_le_div_of_nonneg_right _ (Real.sqrt_nonneg _)
              exact mul_le_mul_of_nonneg_right hsqrtS4 (Real.sqrt_nonneg _)
          _ = Real.sqrt ((Real.sqrt (cknASq μ₁)) ^ 3 * (4 + 3 / Real.sqrt μ₁)) / Real.sqrt 2 *
                Real.sqrt (σ_rad * A) * D := by ring
      refine ⟨hF_ckn, ?_, ?_⟩
      · intro hσp
        rw [div_le_iff₀ (mul_pos hC_pos (Real.sqrt_pos.mpr hσp)),
          div_le_iff₀ (by positivity : 0 < (E * Real.sqrt E) / (r ^ 2 * Real.sqrt r))]
        have hsqA : Real.sqrt (σ_rad * A) = Real.sqrt σ_rad * (Real.sqrt E / Real.sqrt r) := by
          rw [Real.sqrt_mul (le_of_lt hσp), Real.sqrt_div (le_of_lt hE)]
        have hrew : r ^ 2 * D / E * (cknFluxConst μ₁ * Real.sqrt σ_rad) *
              ((E * Real.sqrt E) / (r ^ 2 * Real.sqrt r)) =
            cknFluxConst μ₁ * (Real.sqrt σ_rad * (Real.sqrt E / Real.sqrt r)) * D := by
          field_simp [ne_of_gt hr, ne_of_gt hE, ne_of_gt (Real.sqrt_pos.mpr hr)]
        rw [hrew, ← hsqA]; exact hF_ckn
      · intro hσ1 ν hν
        rw [div_le_iff₀ (mul_pos hν hD)]
        have hsq_le : Real.sqrt (σ_rad * A) ≤ Real.sqrt A := by
          rw [Real.sqrt_mul hσ_nn]
          exact mul_le_of_le_one_left (Real.sqrt_nonneg _) (by rw [← Real.sqrt_one]; exact Real.sqrt_le_sqrt hσ1)
        calc |Fadv| ≤ cknFluxConst μ₁ * Real.sqrt (σ_rad * A) * D := hF_ckn
          _ ≤ cknFluxConst μ₁ * Real.sqrt A * D :=
              mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hsq_le (le_of_lt hC_pos)) (le_of_lt hD)
          _ = cknFluxConst μ₁ * (Real.sqrt A / ν) * (ν * D) := by field_simp [ne_of_gt hν]
    · -- (iii) Unconditional (non-virial-gated) D^{5/4} law
      intro μ₁ hμ₁ hPoin hG3
      have hAsq_pos : 0 < cknASq μ₁ := by unfold cknASq; positivity
      have hL6_sq : L6 ^ 2 ≤ cknASq μ₁ * D := by
        calc L6 ^ 2 ≤ 4 * D + (256 / (3 * r ^ 2)) * E := hLW
          _ ≤ 4 * D + (256 / (3 * r ^ 2)) * ((r ^ 2 / (2 * μ₁)) * D) := by
              linarith [mul_le_mul_of_nonneg_left hPoin (by positivity : (0 : ℝ) ≤ 256 / (3 * r ^ 2))]
          _ = cknASq μ₁ * D := by unfold cknASq; field_simp [ne_of_gt hr, ne_of_gt hμ₁]; ring
      have hL6_le : L6 ≤ Real.sqrt (cknASq μ₁) * Real.sqrt D := by
        calc L6 = Real.sqrt (L6 ^ 2) := (Real.sqrt_sq hL6).symm
          _ ≤ Real.sqrt (cknASq μ₁ * D) := Real.sqrt_le_sqrt hL6_sq
          _ = Real.sqrt (cknASq μ₁) * Real.sqrt D := Real.sqrt_mul (le_of_lt hAsq_pos) _
      have hE_over_r : Real.sqrt (2 * E) / r ≤ Real.sqrt D / Real.sqrt μ₁ := by
        have h1 : 2 * E / r ^ 2 ≤ D / μ₁ := by
          rw [div_le_div_iff₀ (sq_pos_of_pos hr) hμ₁]
          have h2 : E * (2 * μ₁) ≤ r ^ 2 * D := by
            have hmul := mul_le_mul_of_nonneg_right hPoin (by positivity : (0 : ℝ) ≤ 2 * μ₁)
            rw [show r ^ 2 / (2 * μ₁) * D * (2 * μ₁) = r ^ 2 * D by field_simp [ne_of_gt hμ₁]] at hmul
            exact hmul
          linarith
        calc Real.sqrt (2 * E) / r = Real.sqrt (2 * E / r ^ 2) := by
              rw [Real.sqrt_div (by linarith), Real.sqrt_sq (le_of_lt hr)]
          _ ≤ Real.sqrt (D / μ₁) := Real.sqrt_le_sqrt h1
          _ = Real.sqrt D / Real.sqrt μ₁ := Real.sqrt_div (le_of_lt hD) _
      have h2E34 : (2 * E) ^ (3 / 4 : ℝ) = (2 * E) ^ (1 / 4 : ℝ) * Real.sqrt (2 * E) := by
        rw [Real.sqrt_eq_rpow, ← Real.rpow_add (by linarith : 0 < 2 * E)]; norm_num
      have hL6_32 : L6 ^ (3 / 2 : ℝ) ≤ (Real.sqrt (cknASq μ₁)) ^ (3 / 2 : ℝ) * D ^ (3 / 4 : ℝ) := by
        have hd34 : (Real.sqrt D) ^ (3 / 2 : ℝ) = D ^ (3 / 4 : ℝ) := by
          rw [Real.sqrt_eq_rpow, ← Real.rpow_mul (le_of_lt hD)]; norm_num
        calc L6 ^ (3 / 2 : ℝ) ≤ (Real.sqrt (cknASq μ₁) * Real.sqrt D) ^ (3 / 2 : ℝ) :=
              Real.rpow_le_rpow hL6 hL6_le (by norm_num)
          _ = (Real.sqrt (cknASq μ₁)) ^ (3 / 2 : ℝ) * (Real.sqrt D) ^ (3 / 2 : ℝ) :=
              Real.mul_rpow (Real.sqrt_nonneg _) (Real.sqrt_nonneg _)
          _ = (Real.sqrt (cknASq μ₁)) ^ (3 / 2 : ℝ) * D ^ (3 / 4 : ℝ) := by rw [hd34]
      have hD54 : D ^ (3 / 4 : ℝ) * Real.sqrt D = D ^ (5 / 4 : ℝ) := by
        rw [Real.sqrt_eq_rpow, ← Real.rpow_add hD]; norm_num
      have h2E14 : (2 * E) ^ (1 / 4 : ℝ) = (2 : ℝ) ^ (1 / 4 : ℝ) * E ^ (1 / 4 : ℝ) :=
        Real.mul_rpow (by norm_num) (le_of_lt hE)
      have h1 : (3 / r) * (2 * E) ^ (3 / 4 : ℝ) * L6 ^ (3 / 2 : ℝ) +
            3 * (2 * E) ^ (1 / 4 : ℝ) * L6 ^ (3 / 2 : ℝ) * Real.sqrt D ≤
          3 * (1 + 1 / Real.sqrt μ₁) * (2 * E) ^ (1 / 4 : ℝ) * L6 ^ (3 / 2 : ℝ) * Real.sqrt D := by
        rw [h2E34]
        have hstep : (3 / r) * ((2 * E) ^ (1 / 4 : ℝ) * Real.sqrt (2 * E)) * L6 ^ (3 / 2 : ℝ) =
            (3 * (Real.sqrt (2 * E) / r)) * ((2 * E) ^ (1 / 4 : ℝ) * L6 ^ (3 / 2 : ℝ)) := by ring
        have hmul : 3 * (Real.sqrt (2 * E) / r) ≤ 3 * (Real.sqrt D / Real.sqrt μ₁) :=
          mul_le_mul_of_nonneg_left hE_over_r (by norm_num)
        have hnn : 0 ≤ (2 * E) ^ (1 / 4 : ℝ) * L6 ^ (3 / 2 : ℝ) := by positivity
        have h2 := mul_le_mul_of_nonneg_right hmul hnn
        have hrhs : 3 * (Real.sqrt D / Real.sqrt μ₁) * ((2 * E) ^ (1 / 4 : ℝ) * L6 ^ (3 / 2 : ℝ)) +
            3 * (2 * E) ^ (1 / 4 : ℝ) * L6 ^ (3 / 2 : ℝ) * Real.sqrt D =
            3 * (1 + 1 / Real.sqrt μ₁) * (2 * E) ^ (1 / 4 : ℝ) * L6 ^ (3 / 2 : ℝ) * Real.sqrt D := by ring
        linarith
      unfold cknUncondConst
      calc |Fadv| ≤ (1 / 2 : ℝ) * ((3 / r) * (2 * E) ^ (3 / 4 : ℝ) * L6 ^ (3 / 2 : ℝ) +
              3 * (2 * E) ^ (1 / 4 : ℝ) * L6 ^ (3 / 2 : ℝ) * Real.sqrt D) := hG3
        _ ≤ (1 / 2 : ℝ) * (3 * (1 + 1 / Real.sqrt μ₁) * (2 * E) ^ (1 / 4 : ℝ) *
              L6 ^ (3 / 2 : ℝ) * Real.sqrt D) := mul_le_mul_of_nonneg_left h1 (by norm_num)
        _ ≤ (1 / 2 : ℝ) * (3 * (1 + 1 / Real.sqrt μ₁) * (2 * E) ^ (1 / 4 : ℝ) *
              ((Real.sqrt (cknASq μ₁)) ^ (3 / 2 : ℝ) * D ^ (3 / 4 : ℝ)) * Real.sqrt D) := by
            have hcoef_nn : 0 ≤ (1 / 2 : ℝ) * (3 * (1 + 1 / Real.sqrt μ₁) * (2 * E) ^ (1 / 4 : ℝ)) := by positivity
            have := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hL6_32 hcoef_nn) (Real.sqrt_nonneg D)
            linarith
        _ = (3 / 2 : ℝ) * (1 + 1 / Real.sqrt μ₁) * ((2 : ℝ) ^ (1 / 4 : ℝ)) *
              ((Real.sqrt (cknASq μ₁)) ^ (3 / 2 : ℝ)) * E ^ (1 / 4 : ℝ) * D ^ (5 / 4 : ℝ) := by
            rw [h2E14, ← hD54]; ring

private lemma m39_bkl_ce18_props :
    let ω_x : Vec3 → Vec3 := fun y => ![2 - 2 * y 0 ^ 2 - 4 * y 1 ^ 2 - 4 * y 2 ^ 2, 2 * y 0 * y 1, 2 * y 0 * y 2]
    Continuous bklHarmAxisymVel ∧
    Continuous (intSwirlXVel 1) ∧
    (∀ y : Vec3, vecSqNorm y = 1 → intSwirlXVel 1 y = 0) ∧
    (∀ x y z : ℝ,
      ∃ g12 g21 g20 g02 g01 g10 d0 d1 d2 : ℝ,
        HasDerivAt (fun s => intSwirlXVel 1 ![s, y, z] 0) d0 x ∧
        HasDerivAt (fun s => intSwirlXVel 1 ![x, s, z] 1) d1 y ∧
        HasDerivAt (fun s => intSwirlXVel 1 ![x, y, s] 2) d2 z ∧
        d0 + d1 + d2 = 0 ∧
        HasDerivAt (fun s => intSwirlXVel 1 ![x, s, z] 2) g21 y ∧
        HasDerivAt (fun s => intSwirlXVel 1 ![x, y, s] 1) g12 z ∧
        HasDerivAt (fun s => intSwirlXVel 1 ![x, y, s] 0) g02 z ∧
        HasDerivAt (fun s => intSwirlXVel 1 ![s, y, z] 2) g20 x ∧
        HasDerivAt (fun s => intSwirlXVel 1 ![s, y, z] 1) g10 x ∧
        HasDerivAt (fun s => intSwirlXVel 1 ![x, s, z] 0) g01 y ∧
        ![g21 - g12, g02 - g20, g10 - g01] = ω_x ![x, y, z]) ∧
    ballMeanVel 1 bklHarmAxisymVel = 0 ∧
    ballMeanVel 1 (intSwirlXVel 1) = 0 ∧
    ballVarEnergy 1 bklHarmAxisymVel = 4 * Real.pi / 5 ∧
    ballKineticEnergy 1 (intSwirlXVel 1) = 32 * Real.pi / 945 ∧
    ballVecInner 1 bklHarmAxisymVel (intSwirlXVel 1) = 0 ∧
    sphereInt3D 1 (fun y => vecSqNorm (bklHarmAxisymVel y)) = 8 * Real.pi ∧
    sphereInt3D 1 (fun y => (vecDot (bklHarmAxisymVel y) y) ^ 2) = 16 * Real.pi / 5 ∧
    sphereComovAdvFlux 1 bklHarmAxisymVel = 8 * Real.pi / 5 ∧
    (∀ A : ℝ, sphereComovPoyntingFlux 1 (fun y => -A * bklHarmAxisymPhi y) bklHarmAxisymVel = (8 * Real.pi / 5) * A) ∧
    (-ballInt3D 1 (fun y => vecDot (GalileanTripleCrossingAndBridgeBarriers.vecCross (intSwirlXVel 1 y) (ω_x y))
      (bklHarmAxisymVel y)) = 32 * Real.pi / 945) := by
  dsimp only
  set ω_x : Vec3 → Vec3 := fun y => ![2 - 2 * y 0 ^ 2 - 4 * y 1 ^ 2 - 4 * y 2 ^ 2, 2 * y 0 * y 1, 2 * y 0 * y 2]
  have hch : Continuous bklHarmAxisymVel := by
    refine continuous_pi fun i => ?_
    fin_cases i
    · change Continuous (fun y : Vec3 => y 0); exact continuous_apply 0
    · change Continuous (fun y : Vec3 => y 1); exact continuous_apply 1
    · change Continuous (fun y : Vec3 => -2 * y 2); exact continuous_const.mul (continuous_apply 2)
  have hcx : Continuous (intSwirlXVel 1) := by
    refine continuous_pi fun i => ?_
    fin_cases i
    · change Continuous (fun y : Vec3 => ((1 : ℝ) ^ 2 - vecSqNorm y) * 0)
      simp only [mul_zero]; exact continuous_const
    · change Continuous (fun y : Vec3 => ((1 : ℝ) ^ 2 - vecSqNorm y) * (-y 2))
      have : (fun y : Vec3 => ((1 : ℝ) ^ 2 - vecSqNorm y) * (-y 2)) =
          fun y => (1 - (y 0 ^ 2 + y 1 ^ 2 + y 2 ^ 2)) * (-y 2) := by funext y; rw [m39_vecSqNorm_expand]; ring
      rw [this]; fun_prop
    · change Continuous (fun y : Vec3 => ((1 : ℝ) ^ 2 - vecSqNorm y) * y 1)
      have : (fun y : Vec3 => ((1 : ℝ) ^ 2 - vecSqNorm y) * y 1) =
          fun y => (1 - (y 0 ^ 2 + y 1 ^ 2 + y 2 ^ 2)) * y 1 := by funext y; rw [m39_vecSqNorm_expand]; ring
      rw [this]; fun_prop
  have hbdry : ∀ y : Vec3, vecSqNorm y = 1 → intSwirlXVel 1 y = 0 := fun y hy => by
    simp only [intSwirlXVel, one_pow, hy, sub_self, zero_smul]
  have hmean_h : ballMeanVel 1 bklHarmAxisymVel = 0 := by
    have hP : bklHarmAxisymVel = fun y => (0 : Vec3) + Matrix.diagonal ![(1 : ℝ), 1, -2] *ᵥ y := by
      funext y; ext i; fin_cases i <;>
        simp [bklHarmAxisymVel, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
    rw [hP]
    exact (galilean_kinetic_retention_and_poynting_focusing_barriers.1.2.2.2 1 0
      (Matrix.diagonal ![(1 : ℝ), 1, -2]) zero_lt_one (Matrix.diagonal_transpose _)).2.1
  have hmean_x : ballMeanVel 1 (intSwirlXVel 1) = 0 := by
    ext i; fin_cases i
    · change (3 / (4 * Real.pi * 1 ^ 3)) * ballInt3D 1 (fun y => intSwirlXVel 1 y 0) = 0
      have h0 : (fun y : Vec3 => intSwirlXVel 1 y 0) = fun _ => 0 := by funext y; simp [intSwirlXVel]
      rw [h0, m39_ballInt3D_const]; ring
    · change (3 / (4 * Real.pi * 1 ^ 3)) * ballInt3D 1 (fun y => intSwirlXVel 1 y 1) = 0
      suffices h0 : ballInt3D 1 (fun y => intSwirlXVel 1 y 1) = 0 by rw [h0, mul_zero]
      unfold ballInt3D
      have hρ : ∀ ρ ∈ Set.uIcc (0 : ℝ) 1,
          (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
            ρ ^ 2 * intSwirlXVel 1 (sphPoint ρ μ φ) 1) = 0 := by
        intro ρ _
        have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
            (∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * intSwirlXVel 1 (sphPoint ρ μ φ) 1) =
            (-(2 * Real.pi) * ρ ^ 3 * (1 - ρ ^ 2)) * μ ^ (2 * 0 + 1) := by
          intro μ hμ
          have hpt : ∀ φ : ℝ,
              ρ ^ 2 * intSwirlXVel 1 (sphPoint ρ μ φ) 1 = (-(ρ ^ 3 * (1 - ρ ^ 2))) * μ := fun φ => by
            unfold intSwirlXVel; rw [m39_sphPoint_sqNorm ρ hμ φ]
            simp only [Pi.smul_apply, smul_eq_mul, sphPoint, Matrix.cons_val_one, Matrix.cons_val_zero,
              Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]; ring
          simp_rw [hpt, intervalIntegral.integral_const, smul_eq_mul]; ring
        rw [intervalIntegral.integral_congr hμ, intervalIntegral.integral_const_mul, m39_int_mu_odd 0, mul_zero]
      rw [intervalIntegral.integral_congr hρ, intervalIntegral.integral_zero]
    · change (3 / (4 * Real.pi * 1 ^ 3)) * ballInt3D 1 (fun y => intSwirlXVel 1 y 2) = 0
      suffices h0 : ballInt3D 1 (fun y => intSwirlXVel 1 y 2) = 0 by rw [h0, mul_zero]
      unfold ballInt3D
      have hρ : ∀ ρ ∈ Set.uIcc (0 : ℝ) 1,
          (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
            ρ ^ 2 * intSwirlXVel 1 (sphPoint ρ μ φ) 2) = 0 := by
        intro ρ _
        have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
            (∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * intSwirlXVel 1 (sphPoint ρ μ φ) 2) = 0 := by
          intro μ hμ
          have hpt : ∀ φ : ℝ,
              ρ ^ 2 * intSwirlXVel 1 (sphPoint ρ μ φ) 2 =
              (ρ ^ 3 * (1 - ρ ^ 2) * Real.sqrt (1 - μ ^ 2)) * Real.sin φ := fun φ => by
            unfold intSwirlXVel; rw [m39_sphPoint_sqNorm ρ hμ φ]
            simp only [Pi.smul_apply, smul_eq_mul, sphPoint, Matrix.cons_val_one, Matrix.cons_val_zero,
              Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]; ring
          simp_rw [hpt, intervalIntegral.integral_const_mul, m39_int_sin_2pi, mul_zero]
        rw [intervalIntegral.integral_congr hμ, intervalIntegral.integral_zero]
      rw [intervalIntegral.integral_congr hρ, intervalIntegral.integral_zero]
  refine ⟨hch, hcx, hbdry, ?_, hmean_h, hmean_x, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- Exact div = 0 and curl = ω_x for intSwirlXVel 1
    intro x y z
    have h0 : ∀ a b c : ℝ, intSwirlXVel 1 ![a, b, c] 0 = 0 := fun a b c => by simp [intSwirlXVel]
    have h1 : ∀ a b c : ℝ, intSwirlXVel 1 ![a, b, c] 1 = -(1 - (a ^ 2 + b ^ 2 + c ^ 2)) * c := fun a b c => by
      simp [intSwirlXVel, m39_vecSqNorm_expand]; ring
    have h2 : ∀ a b c : ℝ, intSwirlXVel 1 ![a, b, c] 2 = (1 - (a ^ 2 + b ^ 2 + c ^ 2)) * b := fun a b c => by
      simp [intSwirlXVel, m39_vecSqNorm_expand]
    refine ⟨-(1 - (x ^ 2 + y ^ 2 + z ^ 2)) + 2 * z ^ 2, (1 - (x ^ 2 + y ^ 2 + z ^ 2)) - 2 * y ^ 2,
      -2 * x * y, 0, 0, 2 * x * z, 0, 2 * y * z, -2 * y * z, ?_, ?_, ?_, by ring, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · simp_rw [h0]; exact hasDerivAt_const x 0
    · simp_rw [h1]
      have hd := (((hasDerivAt_const y (1 - x ^ 2 - z ^ 2)).sub ((hasDerivAt_id y).pow 2)).neg).mul_const z
      refine (hd.congr_of_eventuallyEq (Filter.Eventually.of_forall fun s => by
        simp only [Pi.neg_apply, Pi.sub_apply, Pi.pow_apply, id_eq]; ring)).congr_deriv ?_
      simp
    · simp_rw [h2]
      have hd := ((hasDerivAt_const z (1 - x ^ 2 - y ^ 2)).sub ((hasDerivAt_id z).pow 2)).mul_const y
      refine (hd.congr_of_eventuallyEq (Filter.Eventually.of_forall fun s => by
        simp only [Pi.sub_apply, Pi.pow_apply, id_eq]; ring)).congr_deriv ?_
      simp; ring
    · simp_rw [h2]
      have hd := ((hasDerivAt_const y (1 - x ^ 2 - z ^ 2)).sub ((hasDerivAt_id y).pow 2)).mul (hasDerivAt_id y)
      refine (hd.congr_of_eventuallyEq (Filter.Eventually.of_forall fun s => by
        simp only [Pi.mul_apply, Pi.sub_apply, Pi.pow_apply, id_eq]; ring)).congr_deriv ?_
      simp; ring
    · simp_rw [h1]
      have hd := (((hasDerivAt_const z (1 - x ^ 2 - y ^ 2)).sub ((hasDerivAt_id z).pow 2)).neg).mul (hasDerivAt_id z)
      refine (hd.congr_of_eventuallyEq (Filter.Eventually.of_forall fun s => by
        simp only [Pi.mul_apply, Pi.neg_apply, Pi.sub_apply, Pi.pow_apply, id_eq]; ring)).congr_deriv ?_
      simp; ring
    · simp_rw [h0]; exact hasDerivAt_const z 0
    · simp_rw [h2]
      have hd := ((hasDerivAt_const x (1 - y ^ 2 - z ^ 2)).sub ((hasDerivAt_id x).pow 2)).mul_const y
      refine (hd.congr_of_eventuallyEq (Filter.Eventually.of_forall fun s => by
        simp only [Pi.sub_apply, Pi.pow_apply, id_eq]; ring)).congr_deriv ?_
      simp
    · simp_rw [h1]
      have hd := (((hasDerivAt_const x (1 - y ^ 2 - z ^ 2)).sub ((hasDerivAt_id x).pow 2)).neg).mul_const z
      refine (hd.congr_of_eventuallyEq (Filter.Eventually.of_forall fun s => by
        simp only [Pi.neg_apply, Pi.sub_apply, Pi.pow_apply, id_eq]; ring)).congr_deriv ?_
      simp
    · simp_rw [h0]; exact hasDerivAt_const y 0
    · ext i; fin_cases i
      · simp; ring
      · simp
      · simp
  · -- ballVarEnergy 1 bklHarmAxisymVel = 4π/5
    unfold ballVarEnergy ballKineticEnergy; rw [hmean_h]
    have hsub : (fun x => bklHarmAxisymVel x - 0) = bklHarmAxisymVel := by funext x; exact sub_zero _
    rw [hsub]; unfold ballInt3D
    have hρ : ∀ ρ ∈ Set.uIcc (0 : ℝ) 1,
        (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          ρ ^ 2 * vecSqNorm (bklHarmAxisymVel (sphPoint ρ μ φ))) = 8 * Real.pi * ρ ^ 4 := by
      intro ρ _
      have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
          (∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * vecSqNorm (bklHarmAxisymVel (sphPoint ρ μ φ))) =
          (2 * Real.pi * ρ ^ 4) * (1 + 3 * μ ^ 2) := by
        intro μ hμ
        have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
        have hs2 : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith)
        have hpt : ∀ φ : ℝ,
            ρ ^ 2 * vecSqNorm (bklHarmAxisymVel (sphPoint ρ μ φ)) = ρ ^ 4 * (1 + 3 * μ ^ 2) := fun φ => by
          rw [m39_vecSqNorm_expand]
          simp only [bklHarmAxisymVel, sphPoint, Matrix.cons_val_zero, Matrix.cons_val_one,
            Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
          linear_combination (ρ ^ 4 * Real.sqrt (1 - μ ^ 2) ^ 2) * Real.sin_sq_add_cos_sq φ + ρ ^ 4 * hs2
        simp_rw [hpt, intervalIntegral.integral_const, smul_eq_mul]; ring
      rw [intervalIntegral.integral_congr hμ, intervalIntegral.integral_const_mul,
        intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_const, smul_eq_mul, intervalIntegral.integral_const_mul,
        m39_int_mu_even 1]
      norm_num; ring
    rw [intervalIntegral.integral_congr hρ, intervalIntegral.integral_const_mul, m39_int_pow_zero_r 1 4]
    norm_num; ring
  · -- ballKineticEnergy 1 (intSwirlXVel 1) = 32π/945
    unfold ballKineticEnergy ballInt3D
    have hρ : ∀ ρ ∈ Set.uIcc (0 : ℝ) 1,
        (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          ρ ^ 2 * vecSqNorm (intSwirlXVel 1 (sphPoint ρ μ φ))) =
        (8 * Real.pi / 3) * (ρ ^ 4 - 2 * ρ ^ 6 + ρ ^ 8) := by
      intro ρ _
      have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
          (∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * vecSqNorm (intSwirlXVel 1 (sphPoint ρ μ φ))) =
          (Real.pi * ρ ^ 4 * (1 - ρ ^ 2) ^ 2) * (1 + μ ^ 2) := by
        intro μ hμ
        have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
        have hs2 : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith)
        have hpt : ∀ φ : ℝ,
            ρ ^ 2 * vecSqNorm (intSwirlXVel 1 (sphPoint ρ μ φ)) =
            (ρ ^ 4 * (1 - ρ ^ 2) ^ 2 * μ ^ 2) +
            (ρ ^ 4 * (1 - ρ ^ 2) ^ 2 * (1 - μ ^ 2)) * (Real.sin φ) ^ 2 := fun φ => by
          unfold intSwirlXVel; rw [m39_sphPoint_sqNorm ρ hμ φ, m39_vecSqNorm_expand]
          simp only [Pi.smul_apply, smul_eq_mul, sphPoint, Matrix.cons_val_zero, Matrix.cons_val_one,
            Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
          linear_combination (ρ ^ 4 * (1 - ρ ^ 2) ^ 2 * Real.sin φ ^ 2) * hs2
        simp_rw [hpt]
        rw [intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
            (Continuous.intervalIntegrable (by fun_prop) _ _),
          intervalIntegral.integral_const, smul_eq_mul, intervalIntegral.integral_const_mul,
          m39_int_sin_sq_2pi]
        ring
      rw [intervalIntegral.integral_congr hμ, intervalIntegral.integral_const_mul,
        intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_const, smul_eq_mul, m39_int_mu_even 1]
      norm_num; ring
    rw [intervalIntegral.integral_congr hρ, intervalIntegral.integral_const_mul,
      intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_const_mul,
      m39_int_pow_zero_r 1 4, m39_int_pow_zero_r 1 6, m39_int_pow_zero_r 1 8]
    norm_num; ring
  · -- L²-orthogonality ballVecInner 1 bklHarmAxisymVel (intSwirlXVel 1) = 0
    unfold ballVecInner ballInt3D
    have hρ : ∀ ρ ∈ Set.uIcc (0 : ℝ) 1,
        (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          ρ ^ 2 * vecDot (bklHarmAxisymVel (sphPoint ρ μ φ)) (intSwirlXVel 1 (sphPoint ρ μ φ))) = 0 := by
      intro ρ _
      have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
          (∫ φ in (0 : ℝ)..(2 * Real.pi),
            ρ ^ 2 * vecDot (bklHarmAxisymVel (sphPoint ρ μ φ)) (intSwirlXVel 1 (sphPoint ρ μ φ))) = 0 := by
        intro μ hμ
        have hpt : ∀ φ : ℝ,
            ρ ^ 2 * vecDot (bklHarmAxisymVel (sphPoint ρ μ φ)) (intSwirlXVel 1 (sphPoint ρ μ φ)) =
            (-3 * ρ ^ 4 * (1 - ρ ^ 2) * μ * Real.sqrt (1 - μ ^ 2)) * Real.sin φ := fun φ => by
          unfold intSwirlXVel; rw [m39_sphPoint_sqNorm ρ hμ φ, m39_vecDot_expand]
          simp only [bklHarmAxisymVel, Pi.smul_apply, smul_eq_mul, sphPoint, Matrix.cons_val_zero,
            Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]; ring
        simp_rw [hpt, intervalIntegral.integral_const_mul, m39_int_sin_2pi, mul_zero]
      rw [intervalIntegral.integral_congr hμ, intervalIntegral.integral_zero]
    rw [intervalIntegral.integral_congr hρ, intervalIntegral.integral_zero]
  · -- sphereInt3D 1 |w_h|² = 8π
    unfold sphereInt3D
    have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
        (∫ φ in (0 : ℝ)..(2 * Real.pi), (1 : ℝ) ^ 2 * vecSqNorm (bklHarmAxisymVel (sphPoint 1 μ φ))) =
        2 * Real.pi * (1 + 3 * μ ^ 2) := by
      intro μ hμ
      have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
      have hs2 : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith)
      have hpt : ∀ φ : ℝ,
          (1 : ℝ) ^ 2 * vecSqNorm (bklHarmAxisymVel (sphPoint 1 μ φ)) = 1 + 3 * μ ^ 2 := fun φ => by
        rw [m39_vecSqNorm_expand]
        simp only [bklHarmAxisymVel, sphPoint, Matrix.cons_val_zero, Matrix.cons_val_one,
          Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
        linear_combination Real.sqrt (1 - μ ^ 2) ^ 2 * Real.sin_sq_add_cos_sq φ + hs2
      simp_rw [hpt, intervalIntegral.integral_const, smul_eq_mul]; ring
    rw [intervalIntegral.integral_congr hμ, intervalIntegral.integral_const_mul,
      intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_const, smul_eq_mul, intervalIntegral.integral_const_mul,
      m39_int_mu_even 1]
    norm_num; ring
  · -- sphereInt3D 1 (w_h · n)² = 16π/5
    unfold sphereInt3D
    have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
        (∫ φ in (0 : ℝ)..(2 * Real.pi), (1 : ℝ) ^ 2 * (vecDot (bklHarmAxisymVel (sphPoint 1 μ φ)) (sphPoint 1 μ φ)) ^ 2) =
        2 * Real.pi * (1 - 6 * μ ^ 2 + 9 * μ ^ 4) := by
      intro μ hμ
      have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
      have hs2 : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith)
      have hpt : ∀ φ : ℝ,
          (1 : ℝ) ^ 2 * (vecDot (bklHarmAxisymVel (sphPoint 1 μ φ)) (sphPoint 1 μ φ)) ^ 2 =
          1 - 6 * μ ^ 2 + 9 * μ ^ 4 := fun φ => by
        have hdot : vecDot (bklHarmAxisymVel (sphPoint 1 μ φ)) (sphPoint 1 μ φ) = 1 - 3 * μ ^ 2 := by
          rw [m39_vecDot_expand]
          simp only [bklHarmAxisymVel, sphPoint, Matrix.cons_val_zero, Matrix.cons_val_one,
            Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
          linear_combination Real.sqrt (1 - μ ^ 2) ^ 2 * Real.sin_sq_add_cos_sq φ + hs2
        rw [hdot]; ring
      simp_rw [hpt, intervalIntegral.integral_const, smul_eq_mul]; ring
    rw [intervalIntegral.integral_congr hμ, intervalIntegral.integral_const_mul,
      intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_const, smul_eq_mul, intervalIntegral.integral_const_mul,
      intervalIntegral.integral_const_mul, m39_int_mu_even 1, m39_int_mu_even 2]
    norm_num; ring
  · -- sphereComovAdvFlux 1 bklHarmAxisymVel = 8π/5
    unfold sphereComovAdvFlux sphereAdvFlux; rw [hmean_h]
    have hsub : (fun x => bklHarmAxisymVel x - 0) = bklHarmAxisymVel := by funext x; exact sub_zero _
    rw [hsub]
    have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
        (∫ φ in (0 : ℝ)..(2 * Real.pi),
          (1 : ℝ) ^ 2 * ((1 / 2 : ℝ) * vecSqNorm (bklHarmAxisymVel (sphPoint 1 μ φ)) *
            vecDot (bklHarmAxisymVel (sphPoint 1 μ φ)) (sphUnitVec μ φ))) =
        Real.pi * (1 - 9 * μ ^ 4) := by
      intro μ hμ
      have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
      have hs2 : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith)
      have hpt : ∀ φ : ℝ,
          (1 : ℝ) ^ 2 * ((1 / 2 : ℝ) * vecSqNorm (bklHarmAxisymVel (sphPoint 1 μ φ)) *
            vecDot (bklHarmAxisymVel (sphPoint 1 μ φ)) (sphUnitVec μ φ)) =
          (1 / 2 : ℝ) * (1 - 9 * μ ^ 4) := fun φ => by
        have hsq : vecSqNorm (bklHarmAxisymVel (sphPoint 1 μ φ)) = 1 + 3 * μ ^ 2 := by
          rw [m39_vecSqNorm_expand]
          simp only [bklHarmAxisymVel, sphPoint, Matrix.cons_val_zero, Matrix.cons_val_one,
            Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
          linear_combination Real.sqrt (1 - μ ^ 2) ^ 2 * Real.sin_sq_add_cos_sq φ + hs2
        have hdot : vecDot (bklHarmAxisymVel (sphPoint 1 μ φ)) (sphUnitVec μ φ) = 1 - 3 * μ ^ 2 := by
          rw [m39_vecDot_expand]
          simp only [bklHarmAxisymVel, sphPoint, sphUnitVec, Matrix.cons_val_zero, Matrix.cons_val_one,
            Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
          linear_combination Real.sqrt (1 - μ ^ 2) ^ 2 * Real.sin_sq_add_cos_sq φ + hs2
        rw [hsq, hdot]; ring
      simp_rw [hpt, intervalIntegral.integral_const, smul_eq_mul]; ring
    rw [intervalIntegral.integral_congr hμ, intervalIntegral.integral_const_mul,
      intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_const, smul_eq_mul, intervalIntegral.integral_const_mul,
      m39_int_mu_even 2]
    norm_num; ring
  · -- CE #18a Poynting flux of -A * bklHarmAxisymPhi on bklHarmAxisymVel = (8π/5) A
    intro A
    unfold sphereComovPoyntingFlux spherePoyntingFlux; rw [hmean_h]
    have hsub : (fun x => bklHarmAxisymVel x - 0) = bklHarmAxisymVel := by funext x; exact sub_zero _
    rw [hsub]
    have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
        (∫ φ in (0 : ℝ)..(2 * Real.pi),
          (1 : ℝ) ^ 2 * ((-A * bklHarmAxisymPhi (sphPoint 1 μ φ)) *
            vecDot (bklHarmAxisymVel (sphPoint 1 μ φ)) (sphUnitVec μ φ))) =
        (-(Real.pi * A)) * (1 - 6 * μ ^ 2 + 9 * μ ^ 4) := by
      intro μ hμ
      have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
      have hs2 : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith)
      have hpt : ∀ φ : ℝ,
          (1 : ℝ) ^ 2 * ((-A * bklHarmAxisymPhi (sphPoint 1 μ φ)) *
            vecDot (bklHarmAxisymVel (sphPoint 1 μ φ)) (sphUnitVec μ φ)) =
          (-(A / 2)) * (1 - 6 * μ ^ 2 + 9 * μ ^ 4) := fun φ => by
        have hphi : bklHarmAxisymPhi (sphPoint 1 μ φ) = (1 / 2 : ℝ) * (1 - 3 * μ ^ 2) := by
          unfold bklHarmAxisymPhi
          simp only [sphPoint, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
            Matrix.head_cons, Matrix.tail_cons]
          linear_combination ((1 / 2 : ℝ) * Real.sqrt (1 - μ ^ 2) ^ 2) * Real.sin_sq_add_cos_sq φ + (1 / 2 : ℝ) * hs2
        have hdot : vecDot (bklHarmAxisymVel (sphPoint 1 μ φ)) (sphUnitVec μ φ) = 1 - 3 * μ ^ 2 := by
          rw [m39_vecDot_expand]
          simp only [bklHarmAxisymVel, sphPoint, sphUnitVec, Matrix.cons_val_zero, Matrix.cons_val_one,
            Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
          linear_combination Real.sqrt (1 - μ ^ 2) ^ 2 * Real.sin_sq_add_cos_sq φ + hs2
        rw [hphi, hdot]; ring
      simp_rw [hpt, intervalIntegral.integral_const, smul_eq_mul]; ring
    rw [intervalIntegral.integral_congr hμ, intervalIntegral.integral_const_mul,
      intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_const, smul_eq_mul, intervalIntegral.integral_const_mul,
      intervalIntegral.integral_const_mul, m39_int_mu_even 1, m39_int_mu_even 2]
    norm_num; ring
  · -- CE #18b exact Lamb work: -∫_{B_1} (w_x × ω_x) · w_h dy = +32π/945
    have hpt_alg : ∀ p : Vec3,
        -vecDot (GalileanTripleCrossingAndBridgeBarriers.vecCross (intSwirlXVel 1 p) (ω_x p)) (bklHarmAxisymVel p) =
        (1 - vecSqNorm p) * (2 * p 0 ^ 2 * (p 1 ^ 2 + p 2 ^ 2) +
          (2 * p 2 ^ 2 - p 1 ^ 2) * (2 - 2 * vecSqNorm p - 2 * (p 1 ^ 2 + p 2 ^ 2))) := by
      intro p
      simp only [m39_vecDot_expand, m39_vecSqNorm_expand, GalileanTripleCrossingAndBridgeBarriers.vecCross,
        intSwirlXVel, ω_x, bklHarmAxisymVel, Pi.smul_apply, smul_eq_mul,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
      ring
    have hneg_eq : -ballInt3D 1 (fun p => vecDot (GalileanTripleCrossingAndBridgeBarriers.vecCross
          (intSwirlXVel 1 p) (ω_x p)) (bklHarmAxisymVel p)) =
        ballInt3D 1 (fun p => -vecDot (GalileanTripleCrossingAndBridgeBarriers.vecCross
          (intSwirlXVel 1 p) (ω_x p)) (bklHarmAxisymVel p)) := by
      have : (fun p => -vecDot (GalileanTripleCrossingAndBridgeBarriers.vecCross
            (intSwirlXVel 1 p) (ω_x p)) (bklHarmAxisymVel p)) =
          fun p => (-1 : ℝ) * vecDot (GalileanTripleCrossingAndBridgeBarriers.vecCross
            (intSwirlXVel 1 p) (ω_x p)) (bklHarmAxisymVel p) := by funext p; ring
      rw [this, m39_ballInt3D_const_mul]; ring
    rw [hneg_eq]; unfold ballInt3D
    have hρ : ∀ ρ ∈ Set.uIcc (0 : ℝ) 1,
        (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          ρ ^ 2 * (-vecDot (GalileanTripleCrossingAndBridgeBarriers.vecCross
            (intSwirlXVel 1 (sphPoint ρ μ φ)) (ω_x (sphPoint ρ μ φ)))
            (bklHarmAxisymVel (sphPoint ρ μ φ)))) =
        (8 * Real.pi / 3) * (ρ ^ 4 - 2 * ρ ^ 6 + ρ ^ 8) -
          (16 * Real.pi / 15) * (ρ ^ 6 - ρ ^ 8) := by
      intro ρ _
      have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
          (∫ φ in (0 : ℝ)..(2 * Real.pi),
            ρ ^ 2 * (-vecDot (GalileanTripleCrossingAndBridgeBarriers.vecCross
              (intSwirlXVel 1 (sphPoint ρ μ φ)) (ω_x (sphPoint ρ μ φ)))
              (bklHarmAxisymVel (sphPoint ρ μ φ)))) =
          (2 * Real.pi * ρ ^ 4 * (1 - ρ ^ 2) ^ 2) * (5 * μ ^ 2 - 1) +
          (2 * Real.pi * ρ ^ 6 * (1 - ρ ^ 2)) * (1 - 2 * μ ^ 2 - 3 * μ ^ 4) := by
        intro μ hμ
        have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
        set s := Real.sqrt (1 - μ ^ 2)
        have hs2 : s ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith)
        have hs4 : s ^ 4 = (1 - μ ^ 2) ^ 2 := by rw [show s ^ 4 = (s ^ 2) ^ 2 by ring, hs2]
        have hpt : ∀ φ : ℝ,
            ρ ^ 2 * (-vecDot (GalileanTripleCrossingAndBridgeBarriers.vecCross
              (intSwirlXVel 1 (sphPoint ρ μ φ)) (ω_x (sphPoint ρ μ φ)))
              (bklHarmAxisymVel (sphPoint ρ μ φ))) =
            ((2 * ρ ^ 6 * (1 - ρ ^ 2) * s ^ 4) * ((Real.cos φ) ^ 2 * (Real.sin φ) ^ 2) +
              (2 * ρ ^ 6 * (1 - ρ ^ 2) * s ^ 2 * μ ^ 2) * (Real.cos φ) ^ 2) +
            (((4 * ρ ^ 4 * (1 - ρ ^ 2) ^ 2 * μ ^ 2 - 4 * ρ ^ 6 * (1 - ρ ^ 2) * μ ^ 4) +
              (-2 * ρ ^ 4 * (1 - ρ ^ 2) ^ 2 * s ^ 2 - 2 * ρ ^ 6 * (1 - ρ ^ 2) * s ^ 2 * μ ^ 2) * (Real.sin φ) ^ 2) +
              (2 * ρ ^ 6 * (1 - ρ ^ 2) * s ^ 4) * (Real.sin φ) ^ 4) := fun φ => by
          rw [hpt_alg, m39_sphPoint_sqNorm ρ hμ φ]
          simp only [sphPoint, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
            Matrix.head_cons, Matrix.tail_cons]
          dsimp [s]; ring
        simp_rw [hpt]
        rw [intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
            (Continuous.intervalIntegrable (by fun_prop) _ _),
          intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
            (Continuous.intervalIntegrable (by fun_prop) _ _),
          intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
            (Continuous.intervalIntegrable (by fun_prop) _ _),
          intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
            (Continuous.intervalIntegrable (by fun_prop) _ _),
          intervalIntegral.integral_const, smul_eq_mul,
          intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
          intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
          m39_int_cos2_sin2_2pi, m39_int_cos_sq_2pi, m39_int_sin_sq_2pi, m39_int_sin4_2pi]
        linear_combination (2 * Real.pi * ρ ^ 6 * (1 - ρ ^ 2)) * hs4 +
          (-2 * Real.pi * ρ ^ 4 * (1 - ρ ^ 2) ^ 2) * hs2
      rw [intervalIntegral.integral_congr hμ,
        intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
        intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_const, smul_eq_mul,
        intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
        intervalIntegral.integral_const_mul,
        m39_int_mu_even 1, m39_int_mu_even 2]
      norm_num; ring
    rw [intervalIntegral.integral_congr hρ,
      intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
      intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_const_mul,
      m39_int_pow_zero_r 1 4, m39_int_pow_zero_r 1 6, m39_int_pow_zero_r 1 8]
    norm_num; ring

private lemma thm111_part_d12 :
    -- (d1) Pointwise HasGrad3D Lamb identity, comoving Lamb-form NS, 4-way algebraic Lamb equivalence,
    --      & exact curl-divergence identities (-Δw·∇φ = ∇·(ω×∇φ), Δw·w_int = -|ω|² + ∇·(w_int×ω))
    ((∀ (w0 w1 w2 : ℝ → ℝ → ℝ → ℝ) (A : Mat3) (dwt gp_eff lapW : Vec3) (ν x y z : ℝ),
        HasGrad3D w0 (A 0 0) (A 0 1) (A 0 2) x y z →
        HasGrad3D w1 (A 1 0) (A 1 1) (A 1 2) x y z →
        HasGrad3D w2 (A 2 0) (A 2 1) (A 2 2) x y z →
        let wv : Vec3 := ![w0 x y z, w1 x y z, w2 x y z]
        let ω : Vec3 := vortVec A
        let gk : Vec3 := ![w0 x y z * A 0 0 + w1 x y z * A 1 0 + w2 x y z * A 2 0,
                           w0 x y z * A 0 1 + w1 x y z * A 1 1 + w2 x y z * A 2 1,
                           w0 x y z * A 0 2 + w1 x y z * A 1 2 + w2 x y z * A 2 2]
        HasGrad3D (fun a b c => (1 / 2 : ℝ) * (w0 a b c ^ 2 + w1 a b c ^ 2 + w2 a b c ^ 2))
          (gk 0) (gk 1) (gk 2) x y z ∧
        A *ᵥ wv = gk - GalileanTripleCrossingAndBridgeBarriers.vecCross wv ω ∧
        (dwt + A *ᵥ wv + gp_eff = ν • lapW ↔
          dwt + (gk + gp_eff) = GalileanTripleCrossingAndBridgeBarriers.vecCross wv ω + ν • lapW)) ∧
      (∀ (gφ w_int ω : Vec3),
        let w := gφ + w_int;
        -vecDot (GalileanTripleCrossingAndBridgeBarriers.vecCross w ω) gφ =
          -vecDot (GalileanTripleCrossingAndBridgeBarriers.vecCross w_int ω) gφ ∧
        -vecDot (GalileanTripleCrossingAndBridgeBarriers.vecCross w_int ω) gφ =
          vecDot (GalileanTripleCrossingAndBridgeBarriers.vecCross w ω) w_int ∧
        vecDot (GalileanTripleCrossingAndBridgeBarriers.vecCross w ω) w_int =
          vecDot (GalileanTripleCrossingAndBridgeBarriers.vecCross gφ ω) w_int ∧
        vecDot w (GalileanTripleCrossingAndBridgeBarriers.vecCross w ω) = 0) ∧
      (∀ (ω0 ω1 ω2 φ0 φ1 φ2 wi0 wi1 wi2 : ℝ → ℝ → ℝ → ℝ) (Gω Gφ Gwi : Mat3) (x y z : ℝ),
        HasGrad3D ω0 (Gω 0 0) (Gω 0 1) (Gω 0 2) x y z →
        HasGrad3D ω1 (Gω 1 0) (Gω 1 1) (Gω 1 2) x y z →
        HasGrad3D ω2 (Gω 2 0) (Gω 2 1) (Gω 2 2) x y z →
        HasGrad3D φ0 (Gφ 0 0) (Gφ 0 1) (Gφ 0 2) x y z →
        HasGrad3D φ1 (Gφ 1 0) (Gφ 1 1) (Gφ 1 2) x y z →
        HasGrad3D φ2 (Gφ 2 0) (Gφ 2 1) (Gφ 2 2) x y z →
        HasGrad3D wi0 (Gwi 0 0) (Gwi 0 1) (Gwi 0 2) x y z →
        HasGrad3D wi1 (Gwi 1 0) (Gwi 1 1) (Gwi 1 2) x y z →
        HasGrad3D wi2 (Gwi 2 0) (Gwi 2 1) (Gwi 2 2) x y z →
        Gφᵀ = Gφ →
        let ωv : Vec3 := ![ω0 x y z, ω1 x y z, ω2 x y z]
        let gφv : Vec3 := ![φ0 x y z, φ1 x y z, φ2 x y z]
        let wiv : Vec3 := ![wi0 x y z, wi1 x y z, wi2 x y z]
        let lapW : Vec3 := -vortVec Gω
        vortVec Gwi = ωv →
        (∃ d0 d1 d2 : ℝ,
          HasDerivAt (fun s => ω1 s y z * φ2 s y z - ω2 s y z * φ1 s y z) d0 x ∧
          HasDerivAt (fun s => ω2 x s z * φ0 x s z - ω0 x s z * φ2 x s z) d1 y ∧
          HasDerivAt (fun s => ω0 x y s * φ1 x y s - ω1 x y s * φ0 x y s) d2 z ∧
          d0 + d1 + d2 = -vecDot lapW gφv) ∧
        (∃ d0 d1 d2 : ℝ,
          HasDerivAt (fun s => wi1 s y z * ω2 s y z - wi2 s y z * ω1 s y z) d0 x ∧
          HasDerivAt (fun s => wi2 x s z * ω0 x s z - wi0 x s z * ω2 x s z) d1 y ∧
          HasDerivAt (fun s => wi0 x y s * ω1 x y s - wi1 x y s * ω0 x y s) d2 z ∧
          d0 + d1 + d2 = vecDot lapW wiv + vecSqNorm ωv))) ∧
    -- (d2) Exact BKL flux & interior-vortical laws + all 4 ν-independent corollaries
    --      (steady Euler 100% cancellation, unsteady irrotational cancellation, Gate-A ≥ 50% vortical theorem,
    --       virial-gated & two-sided Lamb work ceilings)
    ((∀ (F_adv F_p dE_harm W_Lamb F_visc_harm dE_int ν Z F_visc_int : ℝ),
        F_adv + F_p = dE_harm + W_Lamb + F_visc_harm →
        dE_int = W_Lamb - ν * Z + F_visc_int →
        -- Steady 3D Euler (dE_harm = 0, W_Lamb = 0, ν = 0, F_visc_harm = 0) ⇒ exact 100% cancellation
        ((dE_harm = 0 ∧ W_Lamb = 0 ∧ F_visc_harm = 0) → F_adv + F_p = 0 ∧ F_p = -F_adv) ∧
        -- Unsteady irrotational jet (W_Lamb = 0, F_visc_harm = 0) ⇒ F_adv + F_p = dE_harm
        ((W_Lamb = 0 ∧ F_visc_harm = 0) → F_adv + F_p = dE_harm) ∧
        -- Total energy conservation splits cleanly into harmonic + interior-vortical
        dE_harm + dE_int = (F_adv + F_p) - ν * Z + (F_visc_int - F_visc_harm)) ∧
      -- Gate-A ≥ 50% Interior-Vortical Energy Theorem (pure harmonic fails Gate A; Gate A ⇒ f_int ≥ 1/2)
      ((∀ (N : ℕ) (E_mode : ℕ → ℝ),
          (∀ ℓ, 2 ≤ ℓ → ℓ ≤ N → 0 ≤ E_mode ℓ) →
          0 < ∑ ℓ ∈ Finset.Icc 2 N, E_mode ℓ →
          let Etot := ∑ ℓ ∈ Finset.Icc 2 N, E_mode ℓ
          2 ≤ (∑ ℓ ∈ Finset.Icc 2 N, (ℓ : ℝ) * E_mode ℓ) / Etot ∧
          5 ≤ (∑ ℓ ∈ Finset.Icc 2 N, (2 * (ℓ : ℝ) + 1) * E_mode ℓ) / Etot) ∧
        (∀ (E_var E_harm E_int σ_rad β_surf : ℝ),
          0 < E_var → 0 ≤ E_harm → 0 ≤ E_int → E_harm + E_int = E_var →
          0 ≤ σ_rad → σ_rad ≤ β_surf → E_harm / E_var ≤ min 1 (σ_rad / 2) →
          1 - σ_rad / 2 ≤ E_int / E_var ∧
          (β_surf ≤ 1 → E_harm / E_var ≤ 1 / 2 ∧ (1 / 2 : ℝ) ≤ E_int / E_var))) ∧
      -- Exact Virial-Gated & Two-Sided Lamb Work Ceilings on B_r
      (∀ (r σ_rad Ω_max : ℝ) (gφ w_int ω : Vec3 → Vec3),
        0 < r → 0 ≤ σ_rad → 0 ≤ Ω_max →
        Continuous gφ → Continuous w_int → Continuous ω →
        let w := fun y => gφ y + w_int y
        let E_harm := ballKineticEnergy r gφ
        let E_int := ballKineticEnergy r w_int
        let E_var := E_harm + E_int
        let W_Lamb := -ballInt3D r (fun y =>
          vecDot (GalileanTripleCrossingAndBridgeBarriers.vecCross (w y) (ω y)) (gφ y))
        E_harm ≤ (1 / 2 : ℝ) * min 2 σ_rad * E_var →
        |W_Lamb| ≤ Real.sqrt (ballInt3D r (fun y =>
          vecSqNorm (GalileanTripleCrossingAndBridgeBarriers.vecCross (w_int y) (ω y)))) *
            Real.sqrt (E_var * min 2 σ_rad) ∧
        |W_Lamb| ≤ Real.sqrt (ballInt3D r (fun y =>
          vecSqNorm (GalileanTripleCrossingAndBridgeBarriers.vecCross (w y) (ω y)))) *
            Real.sqrt (E_var * min 2 σ_rad) ∧
        ((∀ y : Vec3, vecSqNorm (ω y) ≤ Ω_max ^ 2) →
          |W_Lamb| ≤ 2 * Ω_max * Real.sqrt (E_int * E_harm)))) := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ⟨?_, ?_⟩, ?_⟩⟩
  · -- (d1.1) Pointwise HasGrad3D Lamb identity & comoving Lamb-form NS
    intro w0 w1 w2 A dwt gp_eff lapW ν x y z hw0 hw1 hw2
    dsimp only
    have hgk : HasGrad3D (fun a b c => (1 / 2 : ℝ) * (w0 a b c ^ 2 + w1 a b c ^ 2 + w2 a b c ^ 2))
        (w0 x y z * A 0 0 + w1 x y z * A 1 0 + w2 x y z * A 2 0)
        (w0 x y z * A 0 1 + w1 x y z * A 1 1 + w2 x y z * A 2 1)
        (w0 x y z * A 0 2 + w1 x y z * A 1 2 + w2 x y z * A 2 2) x y z := by
      refine ⟨?_, ?_, ?_⟩
      · refine ((((hw0.1.pow 2).add (hw1.1.pow 2)).add (hw2.1.pow 2)).const_mul (1 / 2 : ℝ)).congr_deriv ?_; ring
      · refine ((((hw0.2.1.pow 2).add (hw1.2.1.pow 2)).add (hw2.2.1.pow 2)).const_mul (1 / 2 : ℝ)).congr_deriv ?_; ring
      · refine ((((hw0.2.2.pow 2).add (hw1.2.2.pow 2)).add (hw2.2.2.pow 2)).const_mul (1 / 2 : ℝ)).congr_deriv ?_; ring
    have hlamb : A *ᵥ ![w0 x y z, w1 x y z, w2 x y z] =
        ![w0 x y z * A 0 0 + w1 x y z * A 1 0 + w2 x y z * A 2 0,
          w0 x y z * A 0 1 + w1 x y z * A 1 1 + w2 x y z * A 2 1,
          w0 x y z * A 0 2 + w1 x y z * A 1 2 + w2 x y z * A 2 2] -
        GalileanTripleCrossingAndBridgeBarriers.vecCross ![w0 x y z, w1 x y z, w2 x y z] (vortVec A) := by
      ext i; fin_cases i <;>
        simp [Matrix.mulVec, dotProduct, Fin.sum_univ_three, GalileanTripleCrossingAndBridgeBarriers.vecCross,
          vortVec] <;> ring
    refine ⟨hgk, hlamb, ?_⟩
    rw [hlamb]
    constructor <;> intro h <;> ext i <;> have hi := congr_fun h i <;>
      simp only [Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul] at hi ⊢ <;> linarith
  · -- (d1.2) 4-way algebraic Lamb equivalence + w · (w × ω) = 0
    intro gφ w_int ω
    refine ⟨?_, ?_, ?_, ?_⟩ <;>
      simp only [m39_vecDot_expand, GalileanTripleCrossingAndBridgeBarriers.vecCross, Pi.add_apply,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons] <;>
      ring
  · -- (d1.3) Exact curl-divergence identities (-Δw·∇φ = ∇·(ω×∇φ) and Δw·w_int + |ω|² = ∇·(w_int×ω))
    intro ω0 ω1 ω2 φ0 φ1 φ2 wi0 wi1 wi2 Gω Gφ Gwi x y z
      hω0 hω1 hω2 hφ0 hφ1 hφ2 hwi0 hwi1 hwi2 hGφ_sym
    dsimp only
    intro hcurl_wi
    obtain ⟨hs10, hs20, hs21⟩ := m39_mat3_sym_entries hGφ_sym
    have hc0 : Gwi 2 1 - Gwi 1 2 = ω0 x y z := by simpa [vortVec] using congr_fun hcurl_wi 0
    have hc1 : Gwi 0 2 - Gwi 2 0 = ω1 x y z := by simpa [vortVec] using congr_fun hcurl_wi 1
    have hc2 : Gwi 1 0 - Gwi 0 1 = ω2 x y z := by simpa [vortVec] using congr_fun hcurl_wi 2
    refine ⟨⟨_, _, _, (hω1.1.mul hφ2.1).sub (hω2.1.mul hφ1.1),
        (hω2.2.1.mul hφ0.2.1).sub (hω0.2.1.mul hφ2.2.1),
        (hω0.2.2.mul hφ1.2.2).sub (hω1.2.2.mul hφ0.2.2), ?_⟩,
      ⟨_, _, _, (hwi1.1.mul hω2.1).sub (hwi2.1.mul hω1.1),
        (hwi2.2.1.mul hω0.2.1).sub (hwi0.2.1.mul hω2.2.1),
        (hwi0.2.2.mul hω1.2.2).sub (hwi1.2.2.mul hω0.2.2), ?_⟩⟩
    · simp only [m39_vecDot_expand, Pi.neg_apply, vortVec, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
      rw [hs10, hs20, hs21]; ring
    · simp only [m39_vecDot_expand, m39_vecSqNorm_expand, Pi.neg_apply, vortVec, Matrix.cons_val_zero,
        Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
      rw [← hc0, ← hc1, ← hc2]; ring
  · -- (d2.1) BKL + interior-vortical corollaries
    intro F_adv F_p dE_harm W_Lamb F_visc_harm dE_int ν Z F_visc_int hBKL hVort
    refine ⟨fun ⟨h1, h2, h3⟩ => ⟨by linarith, by linarith⟩, fun ⟨h1, h2⟩ => by linarith, by linarith⟩
  · -- (d2.2a) Pure harmonic flow fails Gate A (σ_rad ≥ 2, β_surf ≥ 5)
    intro N E_mode hnn hpos
    dsimp only
    set Etot := ∑ ℓ ∈ Finset.Icc 2 N, E_mode ℓ
    refine ⟨?_, ?_⟩
    · rw [le_div_iff₀ hpos]
      calc 2 * Etot = ∑ ℓ ∈ Finset.Icc 2 N, 2 * E_mode ℓ := by rw [Finset.mul_sum]
        _ ≤ ∑ ℓ ∈ Finset.Icc 2 N, (ℓ : ℝ) * E_mode ℓ :=
            Finset.sum_le_sum fun ℓ hℓ => by
              have h2 : (2 : ℝ) ≤ (ℓ : ℝ) := by exact_mod_cast (Finset.mem_Icc.mp hℓ).1
              exact mul_le_mul_of_nonneg_right h2 (hnn ℓ (Finset.mem_Icc.mp hℓ).1 (Finset.mem_Icc.mp hℓ).2)
    · rw [le_div_iff₀ hpos]
      calc 5 * Etot = ∑ ℓ ∈ Finset.Icc 2 N, 5 * E_mode ℓ := by rw [Finset.mul_sum]
        _ ≤ ∑ ℓ ∈ Finset.Icc 2 N, (2 * (ℓ : ℝ) + 1) * E_mode ℓ :=
            Finset.sum_le_sum fun ℓ hℓ => by
              have h2 : (2 : ℝ) ≤ (ℓ : ℝ) := by exact_mod_cast (Finset.mem_Icc.mp hℓ).1
              exact mul_le_mul_of_nonneg_right (by linarith) (hnn ℓ (Finset.mem_Icc.mp hℓ).1 (Finset.mem_Icc.mp hℓ).2)
  · -- (d2.2b) Gate-A ≥ 50% Interior-Vortical Energy Theorem
    intro E_var E_harm E_int σ_rad β_surf hEv hEh hEi hsum hσ hσβ hKD
    have hfh_le : E_harm / E_var ≤ σ_rad / 2 := le_trans hKD (min_le_right _ _)
    have hsplit : E_harm / E_var + E_int / E_var = 1 := by rw [← add_div, hsum, div_self (ne_of_gt hEv)]
    refine ⟨by linarith, fun hβ1 => ⟨by linarith, by linarith⟩⟩
  · -- (d2.3) Exact Virial-Gated & Two-Sided Lamb Work Ceilings
    intro r σ_rad Ω_max gφ w_int ω hr hσ hΩ hgφ hwi hω
    dsimp only
    intro hEharm_le
    set w := fun y => gφ y + w_int y
    set E_harm := ballKineticEnergy r gφ
    set E_int := ballKineticEnergy r w_int
    set E_var := E_harm + E_int
    set W_Lamb := -ballInt3D r (fun y =>
      vecDot (GalileanTripleCrossingAndBridgeBarriers.vecCross (w y) (ω y)) (gφ y))
    have hc_cross : ∀ u : Vec3 → Vec3, Continuous u →
        Continuous (fun y => GalileanTripleCrossingAndBridgeBarriers.vecCross (u y) (ω y)) := fun u hu => by
      refine continuous_pi fun i => ?_
      have u0 := (continuous_apply 0).comp hu
      have u1 := (continuous_apply 1).comp hu
      have u2 := (continuous_apply 2).comp hu
      have o0 := (continuous_apply 0).comp hω
      have o1 := (continuous_apply 1).comp hω
      have o2 := (continuous_apply 2).comp hω
      fin_cases i
      · change Continuous (fun y => u y 1 * ω y 2 - u y 2 * ω y 1); fun_prop
      · change Continuous (fun y => u y 2 * ω y 0 - u y 0 * ω y 2); fun_prop
      · change Continuous (fun y => u y 0 * ω y 1 - u y 1 * ω y 0); fun_prop
    have hcw : Continuous w := hgφ.add hwi
    have hW_eq_int : W_Lamb = -ballInt3D r (fun y =>
        vecDot (GalileanTripleCrossingAndBridgeBarriers.vecCross (w_int y) (ω y)) (gφ y)) := by
      dsimp [W_Lamb]; congr 1; unfold ballInt3D
      apply intervalIntegral.integral_congr; intro ρ _
      apply intervalIntegral.integral_congr; intro μ _
      apply intervalIntegral.integral_congr; intro φ _
      dsimp [w]
      simp only [m39_vecDot_expand, GalileanTripleCrossingAndBridgeBarriers.vecCross, Pi.add_apply,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
      ring
    have h2Eh_eq : ballInt3D r (fun y => vecSqNorm (gφ y)) = 2 * E_harm := by
      dsimp [E_harm, ballKineticEnergy]; ring
    have h2Eh_le : 2 * E_harm ≤ E_var * min 2 σ_rad := by linarith
    have h2Ei_eq : ballInt3D r (fun y => vecSqNorm (w_int y)) = 2 * E_int := by
      dsimp [E_int, ballKineticEnergy]; ring
    have hEi_nn : 0 ≤ E_int := mul_nonneg (by norm_num)
      (m39_ballInt3D_nonneg (le_of_lt hr) fun y => by rw [m39_vecSqNorm_expand]; positivity)
    have hEh_nn : 0 ≤ E_harm := mul_nonneg (by norm_num)
      (m39_ballInt3D_nonneg (le_of_lt hr) fun y => by rw [m39_vecSqNorm_expand]; positivity)
    have hcs_int := m39_ballInt3D_vec_cauchy_schwarz (le_of_lt hr) (hc_cross w_int hwi) hgφ
    have hcs_w := m39_ballInt3D_vec_cauchy_schwarz (le_of_lt hr) (hc_cross w hcw) hgφ
    have hbd_int : |W_Lamb| ≤ Real.sqrt (ballInt3D r (fun y =>
        vecSqNorm (GalileanTripleCrossingAndBridgeBarriers.vecCross (w_int y) (ω y)))) * Real.sqrt (2 * E_harm) := by
      rw [hW_eq_int, abs_neg, ← Real.sqrt_sq_eq_abs]
      calc Real.sqrt ((ballInt3D r (fun y =>
              vecDot (GalileanTripleCrossingAndBridgeBarriers.vecCross (w_int y) (ω y)) (gφ y))) ^ 2)
          ≤ Real.sqrt (ballInt3D r (fun y =>
                vecSqNorm (GalileanTripleCrossingAndBridgeBarriers.vecCross (w_int y) (ω y))) *
              ballInt3D r (fun y => vecSqNorm (gφ y))) := Real.sqrt_le_sqrt hcs_int
        _ = Real.sqrt (ballInt3D r (fun y =>
                vecSqNorm (GalileanTripleCrossingAndBridgeBarriers.vecCross (w_int y) (ω y)))) *
              Real.sqrt (2 * E_harm) := by
            rw [h2Eh_eq, Real.sqrt_mul (m39_ballInt3D_nonneg (le_of_lt hr) fun y => by
              rw [m39_vecSqNorm_expand]; positivity)]
    have hbd_w : |W_Lamb| ≤ Real.sqrt (ballInt3D r (fun y =>
        vecSqNorm (GalileanTripleCrossingAndBridgeBarriers.vecCross (w y) (ω y)))) * Real.sqrt (2 * E_harm) := by
      dsimp [W_Lamb]; rw [abs_neg, ← Real.sqrt_sq_eq_abs]
      calc Real.sqrt ((ballInt3D r (fun y =>
              vecDot (GalileanTripleCrossingAndBridgeBarriers.vecCross (w y) (ω y)) (gφ y))) ^ 2)
          ≤ Real.sqrt (ballInt3D r (fun y =>
                vecSqNorm (GalileanTripleCrossingAndBridgeBarriers.vecCross (w y) (ω y))) *
              ballInt3D r (fun y => vecSqNorm (gφ y))) := Real.sqrt_le_sqrt hcs_w
        _ = Real.sqrt (ballInt3D r (fun y =>
                vecSqNorm (GalileanTripleCrossingAndBridgeBarriers.vecCross (w y) (ω y)))) *
              Real.sqrt (2 * E_harm) := by
            rw [h2Eh_eq, Real.sqrt_mul (m39_ballInt3D_nonneg (le_of_lt hr) fun y => by
              rw [m39_vecSqNorm_expand]; positivity)]
    refine ⟨le_trans hbd_int (mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt h2Eh_le) (Real.sqrt_nonneg _)),
      le_trans hbd_w (mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt h2Eh_le) (Real.sqrt_nonneg _)), ?_⟩
    intro hω_bd
    have hcross_pt : ∀ y : Vec3,
        vecSqNorm (GalileanTripleCrossingAndBridgeBarriers.vecCross (w_int y) (ω y)) ≤
          Ω_max ^ 2 * vecSqNorm (w_int y) := fun y => by
      have hlag : vecSqNorm (GalileanTripleCrossingAndBridgeBarriers.vecCross (w_int y) (ω y)) ≤
          vecSqNorm (w_int y) * vecSqNorm (ω y) := by
        simp only [m39_vecSqNorm_expand, GalileanTripleCrossingAndBridgeBarriers.vecCross,
          Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
        have hdiff : (w_int y 0 ^ 2 + w_int y 1 ^ 2 + w_int y 2 ^ 2) * (ω y 0 ^ 2 + ω y 1 ^ 2 + ω y 2 ^ 2) -
            ((w_int y 1 * ω y 2 - w_int y 2 * ω y 1) ^ 2 +
              (w_int y 2 * ω y 0 - w_int y 0 * ω y 2) ^ 2 +
              (w_int y 0 * ω y 1 - w_int y 1 * ω y 0) ^ 2) =
            (w_int y 0 * ω y 0 + w_int y 1 * ω y 1 + w_int y 2 * ω y 2) ^ 2 := by ring
        linarith [sq_nonneg (w_int y 0 * ω y 0 + w_int y 1 * ω y 1 + w_int y 2 * ω y 2)]
      have h1 := mul_le_mul_of_nonneg_left (hω_bd y) (by rw [m39_vecSqNorm_expand]; positivity : 0 ≤ vecSqNorm (w_int y))
      linarith
    have hcr_int : ballInt3D r (fun y =>
        vecSqNorm (GalileanTripleCrossingAndBridgeBarriers.vecCross (w_int y) (ω y))) ≤
        2 * Ω_max ^ 2 * E_int := by
      have hdiff_nn : 0 ≤ ballInt3D r (fun y =>
          Ω_max ^ 2 * vecSqNorm (w_int y) -
          vecSqNorm (GalileanTripleCrossingAndBridgeBarriers.vecCross (w_int y) (ω y))) :=
        m39_ballInt3D_nonneg (le_of_lt hr) fun y => sub_nonneg.mpr (hcross_pt y)
      have hsub : ballInt3D r (fun y =>
            Ω_max ^ 2 * vecSqNorm (w_int y) -
            vecSqNorm (GalileanTripleCrossingAndBridgeBarriers.vecCross (w_int y) (ω y))) =
          Ω_max ^ 2 * ballInt3D r (fun y => vecSqNorm (w_int y)) -
          ballInt3D r (fun y => vecSqNorm (GalileanTripleCrossingAndBridgeBarriers.vecCross (w_int y) (ω y))) := by
        have hrew : (fun y => Ω_max ^ 2 * vecSqNorm (w_int y) -
              vecSqNorm (GalileanTripleCrossingAndBridgeBarriers.vecCross (w_int y) (ω y))) =
            fun y => Ω_max ^ 2 * vecSqNorm (w_int y) +
              (-1 : ℝ) * vecSqNorm (GalileanTripleCrossingAndBridgeBarriers.vecCross (w_int y) (ω y)) := by
          funext y; ring
        have hc_a : Continuous (fun y => Ω_max ^ 2 * vecSqNorm (w_int y)) :=
          continuous_const.mul (m39_cont_vecSqNorm hwi)
        have hc_b : Continuous (fun y =>
            (-1 : ℝ) * vecSqNorm (GalileanTripleCrossingAndBridgeBarriers.vecCross (w_int y) (ω y))) :=
          continuous_const.mul (m39_cont_vecSqNorm (hc_cross w_int hwi))
        rw [hrew, m39_ballInt3D_add r hc_a hc_b,
          m39_ballInt3D_const_mul, m39_ballInt3D_const_mul]; ring
      rw [hsub, h2Ei_eq] at hdiff_nn; linarith
    have hsqrt_cr : Real.sqrt (ballInt3D r (fun y =>
        vecSqNorm (GalileanTripleCrossingAndBridgeBarriers.vecCross (w_int y) (ω y)))) ≤
        Ω_max * Real.sqrt (2 * E_int) := by
      calc Real.sqrt (ballInt3D r (fun y =>
              vecSqNorm (GalileanTripleCrossingAndBridgeBarriers.vecCross (w_int y) (ω y))))
          ≤ Real.sqrt (Ω_max ^ 2 * (2 * E_int)) := Real.sqrt_le_sqrt (by linarith)
        _ = Real.sqrt (Ω_max ^ 2) * Real.sqrt (2 * E_int) := Real.sqrt_mul (sq_nonneg _) _
        _ = Ω_max * Real.sqrt (2 * E_int) := by rw [Real.sqrt_sq hΩ]
    calc |W_Lamb| ≤ Real.sqrt (ballInt3D r (fun y =>
            vecSqNorm (GalileanTripleCrossingAndBridgeBarriers.vecCross (w_int y) (ω y)))) *
            Real.sqrt (2 * E_harm) := hbd_int
      _ ≤ (Ω_max * Real.sqrt (2 * E_int)) * Real.sqrt (2 * E_harm) :=
          mul_le_mul_of_nonneg_right hsqrt_cr (Real.sqrt_nonneg _)
      _ = Ω_max * Real.sqrt ((2 * E_int) * (2 * E_harm)) := by
          rw [mul_assoc, ← Real.sqrt_mul (by linarith)]
      _ = 2 * Ω_max * Real.sqrt (E_int * E_harm) := by
          rw [show (2 * E_int) * (2 * E_harm) = 2 ^ 2 * (E_int * E_harm) by ring,
            Real.sqrt_mul (sq_nonneg 2), Real.sqrt_sq (by norm_num : (0 : ℝ) ≤ 2)]; ring

private lemma thm111_part_d3 :
    (∀ M : ℝ, 0 < M →
        ∃ A : ℝ, 0 < A ∧
          sphereComovAdvFlux 1 bklHarmAxisymVel = 8 * Real.pi / 5 ∧
          0 < sphereComovAdvFlux 1 bklHarmAxisymVel ∧
          sphereComovPoyntingFlux 1 (fun y => -A * bklHarmAxisymPhi y) bklHarmAxisymVel =
            (8 * Real.pi / 5) * A ∧
          M < sphereComovPoyntingFlux 1 (fun y => -A * bklHarmAxisymPhi y) bklHarmAxisymVel /
            sphereComovAdvFlux 1 bklHarmAxisymVel ∧
          ballVecInner 1 (fun y => (-A) • bklHarmAxisymVel y) (intSwirlXVel 1) = 0) ∧
      (∀ M : ℝ, 0 < M →
        ∃ c : ℝ, 0 < c ∧
          let w_c : Vec3 → Vec3 := fun y => bklHarmAxisymVel y + c • intSwirlXVel 1 y
          let ω_c : Vec3 → Vec3 := fun y => c • ![2 - 2 * y 0 ^ 2 - 4 * y 1 ^ 2 - 4 * y 2 ^ 2, 2 * y 0 * y 1, 2 * y 0 * y 2]
          let F_adv := sphereComovAdvFlux 1 w_c
          let W_Lamb := -ballInt3D 1 (fun y =>
            vecDot (GalileanTripleCrossingAndBridgeBarriers.vecCross (w_c y) (ω_c y)) (bklHarmAxisymVel y))
          let F_p_zeroHarm := -F_adv + W_Lamb
          ballMeanVel 1 w_c = 0 ∧
          F_adv = 8 * Real.pi / 5 ∧
          W_Lamb = (32 * Real.pi / 945) * c ^ 2 ∧
          virialBetaSurf 1 w_c ≤ 1 ∧
          virialSigmaRad 1 w_c ≤ 2 / 5 ∧
          0 < F_p_zeroHarm ∧
          M < F_p_zeroHarm / F_adv) := by
  refine ⟨?_, ?_⟩
  · -- (d3.1) CE #18a: Unsteady exterior harmonic pressure tide drives F_p/F_adv > M
    intro M hM
    obtain ⟨_, _, _, _, _, _, _, _, hortho, _, _, hFadv, hFp, _⟩ := m39_bkl_ce18_props
    refine ⟨M + 1, by linarith, hFadv, by rw [hFadv]; positivity, hFp (M + 1), ?_, ?_⟩
    · rw [hFadv, hFp (M + 1)]
      have hpos : (0 : ℝ) < 8 * Real.pi / 5 := by positivity
      rw [mul_div_cancel_left₀ _ (ne_of_gt hpos)]; linarith
    · unfold ballVecInner
      have hpull : (fun y => vecDot ((- (M + 1)) • bklHarmAxisymVel y) (intSwirlXVel 1 y)) =
          fun y => (-(M + 1)) * vecDot (bklHarmAxisymVel y) (intSwirlXVel 1 y) := by
        funext y; simp only [m39_vecDot_expand, Pi.smul_apply, smul_eq_mul]; ring
      rw [hpull, m39_ballInt3D_const_mul, show ballInt3D 1 (fun y => vecDot (bklHarmAxisymVel y) (intSwirlXVel 1 y)) = 0 from hortho,
        mul_zero]
  · -- (d3.2) CE #18b: Rotational Lamb pumping breaks cancellation at exact dE_harm = 0 AND Gate A!
    intro M hM
    obtain ⟨hch, hcx, hbdry, _, hmean_h, hmean_x, hEh, hEx, hortho, hSh, hSrad_h, hFadv_h, _, hW1⟩ :=
      m39_bkl_ce18_props
    set c2 : ℝ := max (189 / 2 : ℝ) ((189 / 4 : ℝ) * (M + 2))
    have hc2_pos : 0 < c2 := lt_of_lt_of_le (by norm_num) (le_max_left _ _)
    set c : ℝ := Real.sqrt c2
    have hc_pos : 0 < c := Real.sqrt_pos.mpr hc2_pos
    have hc_sq : c ^ 2 = c2 := Real.sq_sqrt (le_of_lt hc2_pos)
    refine ⟨c, hc_pos, ?_⟩
    dsimp only
    set w_c : Vec3 → Vec3 := fun y => bklHarmAxisymVel y + c • intSwirlXVel 1 y
    set ω_x : Vec3 → Vec3 := fun y => ![2 - 2 * y 0 ^ 2 - 4 * y 1 ^ 2 - 4 * y 2 ^ 2, 2 * y 0 * y 1, 2 * y 0 * y 2]
    set ω_c : Vec3 → Vec3 := fun y => c • ω_x y
    have hmean_c : ballMeanVel 1 w_c = 0 := by
      ext i
      change (3 / (4 * Real.pi * 1 ^ 3)) * ballInt3D 1 (fun y => bklHarmAxisymVel y i + c * intSwirlXVel 1 y i) = 0
      have hc_h : Continuous (fun y => bklHarmAxisymVel y i) := (continuous_apply i).comp hch
      have hc_x : Continuous (fun y => c * intSwirlXVel 1 y i) :=
        continuous_const.mul ((continuous_apply i).comp hcx)
      rw [m39_ballInt3D_add 1 hc_h hc_x, m39_ballInt3D_const_mul]
      have h1 : ballInt3D 1 (fun y => bklHarmAxisymVel y i) = 0 := by
        have hm' := congr_fun hmean_h i; simp only [ballMeanVel, Pi.zero_apply] at hm'
        exact (mul_eq_zero.mp hm').resolve_left (by positivity)
      have h2 : ballInt3D 1 (fun y => intSwirlXVel 1 y i) = 0 := by
        have hm' := congr_fun hmean_x i; simp only [ballMeanVel, Pi.zero_apply] at hm'
        exact (mul_eq_zero.mp hm').resolve_left (by positivity)
      rw [h1, h2]; ring
    have hbdry_c : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1, ∀ φ : ℝ,
        w_c (sphPoint 1 μ φ) = bklHarmAxisymVel (sphPoint 1 μ φ) := fun μ hμ φ => by
      dsimp [w_c]; rw [hbdry _ (by simpa using m39_sphPoint_sqNorm 1 hμ φ), smul_zero, add_zero]
    have hFadv_c : sphereComovAdvFlux 1 w_c = 8 * Real.pi / 5 := by
      have heq : sphereComovAdvFlux 1 w_c = sphereComovAdvFlux 1 bklHarmAxisymVel := by
        unfold sphereComovAdvFlux sphereAdvFlux; rw [hmean_c, hmean_h]
        congr 1; apply intervalIntegral.integral_congr; intro μ hμ
        apply intervalIntegral.integral_congr; intro φ _
        dsimp only; rw [sub_zero, sub_zero, hbdry_c μ hμ φ]
      rw [heq, hFadv_h]
    have hW_c : -ballInt3D 1 (fun y =>
        vecDot (GalileanTripleCrossingAndBridgeBarriers.vecCross (w_c y) (ω_c y)) (bklHarmAxisymVel y)) =
        (32 * Real.pi / 945) * c ^ 2 := by
      have hpt : (fun y => vecDot (GalileanTripleCrossingAndBridgeBarriers.vecCross (w_c y) (ω_c y)) (bklHarmAxisymVel y)) =
          fun y => c ^ 2 * vecDot (GalileanTripleCrossingAndBridgeBarriers.vecCross (intSwirlXVel 1 y) (ω_x y)) (bklHarmAxisymVel y) := by
        funext y; dsimp [w_c, ω_c]
        simp only [m39_vecDot_expand, GalileanTripleCrossingAndBridgeBarriers.vecCross, Pi.add_apply,
          Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.head_cons, Matrix.tail_cons]; ring
      rw [hpt, m39_ballInt3D_const_mul]
      linear_combination c ^ 2 * hW1
    have hEc : ballVarEnergy 1 w_c = 4 * Real.pi / 5 + (32 * Real.pi / 945) * c ^ 2 := by
      unfold ballVarEnergy ballKineticEnergy; rw [hmean_c]
      have hsub : (fun x => w_c x - 0) = w_c := by funext x; exact sub_zero _
      rw [hsub]
      have hsq : (fun y => vecSqNorm (w_c y)) =
          fun y => (vecSqNorm (bklHarmAxisymVel y) + (2 * c) * vecDot (bklHarmAxisymVel y) (intSwirlXVel 1 y)) +
            c ^ 2 * vecSqNorm (intSwirlXVel 1 y) := by
        funext y; dsimp [w_c]
        simp only [m39_vecSqNorm_expand, m39_vecDot_expand, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
      have hc1 : Continuous (fun y => vecSqNorm (bklHarmAxisymVel y)) := m39_cont_vecSqNorm hch
      have hc2 : Continuous (fun y => (2 * c) * vecDot (bklHarmAxisymVel y) (intSwirlXVel 1 y)) :=
        continuous_const.mul (m39_cont_vecDot hch hcx)
      have hc3 : Continuous (fun y => c ^ 2 * vecSqNorm (intSwirlXVel 1 y)) :=
        continuous_const.mul (m39_cont_vecSqNorm hcx)
      have hc12 : Continuous (fun y =>
          vecSqNorm (bklHarmAxisymVel y) + (2 * c) * vecDot (bklHarmAxisymVel y) (intSwirlXVel 1 y)) :=
        hc1.add hc2
      rw [hsq, m39_ballInt3D_add 1 hc12 hc3, m39_ballInt3D_add 1 hc1 hc2,
        m39_ballInt3D_const_mul, m39_ballInt3D_const_mul]
      have hh : ballInt3D 1 (fun y => vecSqNorm (bklHarmAxisymVel y)) = 8 * Real.pi / 5 := by
        have h1 : ballVarEnergy 1 bklHarmAxisymVel = (1 / 2 : ℝ) * ballInt3D 1 (fun y => vecSqNorm (bklHarmAxisymVel y)) := by
          unfold ballVarEnergy ballKineticEnergy; rw [hmean_h]; congr 2; funext x; dsimp only; rw [sub_zero]
        linarith
      have hx : ballInt3D 1 (fun y => vecSqNorm (intSwirlXVel 1 y)) = 64 * Real.pi / 945 := by
        unfold ballKineticEnergy at hEx; linarith
      have ho : ballInt3D 1 (fun y => vecDot (bklHarmAxisymVel y) (intSwirlXVel 1 y)) = 0 := hortho
      rw [hh, hx, ho]; ring
    have hEc_ge : 4 * Real.pi ≤ ballVarEnergy 1 w_c := by
      rw [hEc, hc_sq]
      have hge : (189 / 2 : ℝ) ≤ c2 := le_max_left _ _
      nlinarith [Real.pi_pos]
    have hEc_pos : 0 < ballVarEnergy 1 w_c := lt_of_lt_of_le (by positivity) hEc_ge
    refine ⟨hmean_c, hFadv_c, hW_c, ?_, ?_, ?_, ?_⟩
    · unfold virialBetaSurf; rw [hmean_c, one_mul, div_le_one (by linarith)]
      have hS : sphereInt3D 1 (fun y => vecSqNorm (w_c y - 0)) = 8 * Real.pi := by
        rw [← hSh]; unfold sphereInt3D
        apply intervalIntegral.integral_congr; intro μ hμ
        apply intervalIntegral.integral_congr; intro φ _
        dsimp only; rw [sub_zero, hbdry_c μ hμ φ]
      rw [hS]; linarith
    · unfold virialSigmaRad; rw [hmean_c, one_mul, div_le_iff₀ (by linarith)]
      have hSr : sphereInt3D 1 (fun y => (vecDot (w_c y - 0) ((1 : ℝ)⁻¹ • y)) ^ 2) = 16 * Real.pi / 5 := by
        rw [← hSrad_h]; unfold sphereInt3D
        apply intervalIntegral.integral_congr; intro μ hμ
        apply intervalIntegral.integral_congr; intro φ _
        dsimp only; rw [sub_zero, inv_one, one_smul, hbdry_c μ hμ φ]
      rw [hSr]; linarith
    · rw [hFadv_c, hW_c, hc_sq]
      have hge : (189 / 2 : ℝ) ≤ c2 := le_max_left _ _
      nlinarith [Real.pi_pos]
    · rw [hFadv_c, hW_c, hc_sq, lt_div_iff₀ (by positivity : (0 : ℝ) < 8 * Real.pi / 5)]
      have hge : (189 / 4 : ℝ) * (M + 2) ≤ c2 := le_max_right _ _
      nlinarith [Real.pi_pos]

/-- **Theorem 111 (`virial_gated_poynting_bkl_cancellation_and_ckn_trace_flux`, Gate A & BKL, `GS-1..GS-8`):**
Complete `ν`-independent Gate A virial-Poynting, narrow-jet advective trap (`CE #13a/b`), elementary
Galilean CKN trace-flux vise, and exact Bernoulli–Kelvin–Lamb (BKL) pressure–advection cancellation
(`CE #18a/b`):
- **(a)** Exact `ℓ = 0, 1` zero normal-trace law, Kelvin–Dirichlet weighted normal-trace spectrum
  `∑_{ℓ ≥ 2} σ_rad^{(ℓ)} / ℓ ≤ 1`, exact `ℓ = 2` spherical norm `(2π/15) r⁶ ‖P‖_F²`, virial-gated
  `ℓ = 2` Poynting ceiling `√(4π/15) r^{5/2} ‖P‖_F √(E^var min(2, σ_rad))` (`√2`-tightening M37
  Thm 101(d) under Gate A `β_surf ≤ 1`), and exact saturation across ALL `σ_rad ∈ (0, 2]`;
- **(b)** Explicit smooth divergence-free mean-zero narrow-jet witnesses proving **Counterexample #13a**
  (unbounded `F_adv / (E^var)^{3/2}` inside strict Gate A `β_surf = 4/5 ≤ 1`) and **Counterexample #13b**
  (unbounded `F_adv / (√A^var D)` while virial-gated `F_adv / (√(σ_rad A^var) D)` and unconditional
  `F_adv / ((E^var)^{1/4} D^{5/4})` stay uniformly bounded);
- **(c)** Elementary Galilean CKN trace-flux & jet-enstrophy vise: pointwise & spherical-FTC Gauss
  `|w|⁴` identity, `ρ̃²`-reflection norm & gradient bounds (`≤ 2 ‖w‖²`, `≤ 3 D + 64 E / r²`), exact
  zero-Young Cauchy–Schwarz `4 X + 3 Y ≤ √(539/128) √(4 X² + (128/3) Y²)`, zero-Poincaré two-term
  bound `(K₁, K₂)`, virial-gated linear-`D` bound `C_CKN √(σ_rad A^var) D` (with Taylor-microscale
  collapse floor & Gate-A small-`Re_CKN` absorption), and unconditional `C_uncond E^{1/4} D^{5/4}`;
- **(d)** Exact `ν`-independent Bernoulli–Kelvin–Lamb (BKL) cancellation: pointwise `HasGrad3D` Lamb
  identity, 4-way algebraic Lamb equivalence, exact curl-divergence identities (`-Δw·∇φ_N = ∇·(ω×∇φ_N)`,
  `Δw·w_int = -|ω|² + ∇·(w_int×ω)`), 100% steady 3D Euler & irrotational cancellation, **Gate-A `≥ 50%`
  interior-vortical energy theorem**, virial-gated & two-sided Lamb work ceilings, plus explicit
  **Counterexamples #18a & #18b** (co-signed positive `F_p > 0, F_adv > 0` via harmonic tide OR via
  rotational Lamb pumping at exact `Ė_harm = 0`, even inside Gate A `β_surf ≤ 1`). -/
theorem virial_gated_poynting_bkl_cancellation_and_ckn_trace_flux :
    -- (a) Virial-gated ℓ = 2 Poynting ceiling, Kelvin–Dirichlet spectrum, & exact saturation ∀ σ_rad ∈ (0, 2]
    (((∀ (r : ℝ) (u : Vec3 → Vec3) (P : Mat3),
        0 < r → Continuous u → 0 < ballVarEnergy r u →
        0 ≤ virialSigmaRad r u ∧
        0 ≤ virialSigmaPerp r u ∧
        virialBetaSurf r u = virialSigmaRad r u + virialSigmaPerp r u ∧
        HasDerivAt (fun ρ : ℝ => ballVarCKN ρ u)
          ((ballVarCKN r u / r) * (virialBetaSurf r u - 1)) r ∧
        (virialBetaSurf r u ≤ 1 ↔
          r * sphereInt3D r (fun y => vecSqNorm (u y - ballMeanVel r u)) ≤ 2 * ballVarEnergy r u) ∧
        (virialBetaSurf r u ≤ 1 →
          virialSigmaRad r u ≤ 1 - virialSigmaPerp r u ∧
          virialSigmaRad r u ≤ 1 ∧
          poyntingHarmL2Ceil r P u ≤
            (1 / Real.sqrt 2) * (Real.sqrt (8 * Real.pi / 15) * (r ^ 2 * Real.sqrt r) *
              Real.sqrt (hsNormSq P) * Real.sqrt (ballVarEnergy r u)))) ∧
      Real.sqrt (4 * Real.pi / 15) = (1 / Real.sqrt 2) * Real.sqrt (8 * Real.pi / 15)) ∧
      ((∀ (r : ℝ) (u : Vec3 → Vec3), 0 < r → Continuous u →
          sphereInt3D r (fun y => vecDot (u y - ballMeanVel r u) (r⁻¹ • y)) = 0 →
          (∀ g : Vec3,
            sphereInt3D r (fun y => vecDot g y * vecDot (u y - ballMeanVel r u) (r⁻¹ • y)) =
              ballInt3D r (fun y => vecDot g (u y - ballMeanVel r u))) →
          sphereInt3D r (fun y => vecDot (u y - ballMeanVel r u) (r⁻¹ • y)) = 0 ∧
          (∀ i : Fin 3,
            sphereInt3D r (fun y => y i * vecDot (u y - ballMeanVel r u) (r⁻¹ • y)) = 0)) ∧
        (∀ (L : ℕ) (E_var E_int : ℝ) (S_mode : ℕ → ℝ),
          2 ≤ L → 0 < E_var → 0 ≤ E_int → (∀ ℓ, 0 ≤ S_mode ℓ) →
          let E_harm := ∑ ℓ ∈ Finset.Icc 2 L, (1 / (2 * (ℓ : ℝ))) * S_mode ℓ
          let σ_rad := (∑ ℓ ∈ Finset.Icc 2 L, S_mode ℓ) / (2 * E_var)
          let σ_mode : ℕ → ℝ := fun ℓ => S_mode ℓ / (2 * E_var)
          E_var = E_harm + E_int →
          (∑ ℓ ∈ Finset.Icc 2 L, σ_mode ℓ) = σ_rad ∧
          (∑ ℓ ∈ Finset.Icc 2 L, (1 / (ℓ : ℝ)) * σ_mode ℓ) = E_harm / E_var ∧
          E_harm / E_var ≤ 1 ∧
          (∀ ℓ ∈ Finset.Icc 2 L, σ_mode ℓ ≤ min (ℓ : ℝ) σ_rad) ∧
          (E_int = 0 →
            2 ≤ σ_rad ∧
            5 ≤ (∑ ℓ ∈ Finset.Icc 2 L, (2 * (ℓ : ℝ) + 1) * ((1 / (2 * (ℓ : ℝ))) * S_mode ℓ)) / E_var)) ∧
        (∀ (r : ℝ) (ℓ : ℕ) (g : Vec3 → Vec3), 0 < r → 2 ≤ ℓ → Continuous g →
          (∀ ρ : ℝ, 0 ≤ ρ → ∀ n : Vec3, g (ρ • n) = (ρ ^ (ℓ - 1)) • g n) →
          0 < ballKineticEnergy r g →
          (r * sphereInt3D r (fun y => vecSqNorm (g y))) / (2 * ballKineticEnergy r g) =
            2 * (ℓ : ℝ) + 1 ∧
          5 ≤ (r * sphereInt3D r (fun y => vecSqNorm (g y))) / (2 * ballKineticEnergy r g))) ∧
      ((∀ (r : ℝ) (P : Mat3), 0 < r → Pᵀ = P → P.trace = 0 →
          sphereInt3D r (fun y => ((1 / 2 : ℝ) * quadForm y P) ^ 2) =
            (2 * Real.pi / 15) * r ^ 6 * hsNormSq P) ∧
        (∀ (r : ℝ) (P : Mat3) (u : Vec3 → Vec3),
          0 < r → Pᵀ = P → P.trace = 0 → Continuous u → 0 < ballVarEnergy r u →
          let p2 : Vec3 → ℝ := fun y => (1 / 2 : ℝ) * quadForm y P
          |sphereComovPoyntingFlux r p2 u| ≤
            Real.sqrt (4 * Real.pi / 15) * (r ^ 2 * Real.sqrt r) *
              Real.sqrt (hsNormSq P) * Real.sqrt (ballVarEnergy r u * virialSigmaRad r u) ∧
          (sphereComovPoyntingFlux r p2 u =
              -ballVecInner r (fun y => P *ᵥ y) (fun y => u y - ballMeanVel r u) →
            |sphereComovPoyntingFlux r p2 u| ≤ poyntingHarmL2Ceil r P u)) ∧
        (∀ (r σ_target : ℝ) (P : Mat3) (U₀ : Vec3),
          0 < r → 0 < σ_target → σ_target ≤ 2 → Pᵀ = P → P.trace = 0 → 0 < hsNormSq P →
          let c := Real.sqrt ((2 / σ_target - 1) * ((2 * Real.pi / 15) * r ^ 5 * hsNormSq P) /
            ((32 * Real.pi / 945) * r ^ 9))
          let u_sat : Vec3 → Vec3 := fun y => U₀ - P *ᵥ y + c • intSwirlVel r y
          let p2 : Vec3 → ℝ := fun y => (1 / 2 : ℝ) * quadForm y P
          ballMeanVel r u_sat = U₀ ∧
          virialSigmaRad r u_sat = σ_target ∧
          virialBetaSurf r u_sat = (5 / 2 : ℝ) * σ_target ∧
          sphereComovPoyntingFlux r p2 u_sat = poyntingHarmL2Ceil r P u_sat ∧
          (σ_target = 2 → virialSigmaRad r u_sat = 2 ∧ virialBetaSurf r u_sat = 5)))) ∧
    -- (b) Counterexamples CE #13a & CE #13b
    ((∀ M : ℝ, 0 < M →
        ∃ (m : ℕ) (c : ℝ), 4 ≤ m ∧
          let u_a : Vec3 → Vec3 := fun y => ce13JetVel m y + c • intSwirlVel 1 y
          (∀ x y z : ℝ, 0 < x ^ 2 + y ^ 2 + z ^ 2 →
            (ce13JetGrad m ![x, y, z]).trace = 0) ∧
          ballMeanVel 1 u_a = 0 ∧
          virialBetaSurf 1 u_a = 4 / 5 ∧
          virialSigmaRad 1 u_a ≤ 4 / 5 ∧
          0 < ballVarEnergy 1 u_a ∧
          M < sphereComovAdvFlux 1 u_a / (ballVarEnergy 1 u_a * Real.sqrt (ballVarEnergy 1 u_a))) ∧
      (∀ M : ℝ, 0 < M →
        ∃ m : ℕ, 4 ≤ m ∧
          let u_b := ce13JetVel m
          let G_b := ce13JetGrad m
          (∀ x y z : ℝ, 0 < x ^ 2 + y ^ 2 + z ^ 2 →
            HasGrad3D (fun a b c => u_b ![a, b, c] 0) (G_b ![x, y, z] 0 0) (G_b ![x, y, z] 0 1) (G_b ![x, y, z] 0 2) x y z ∧
            HasGrad3D (fun a b c => u_b ![a, b, c] 1) (G_b ![x, y, z] 1 0) (G_b ![x, y, z] 1 1) (G_b ![x, y, z] 1 2) x y z ∧
            HasGrad3D (fun a b c => u_b ![a, b, c] 2) (G_b ![x, y, z] 2 0) (G_b ![x, y, z] 2 1) (G_b ![x, y, z] 2 2) x y z ∧
            (G_b ![x, y, z]).trace = 0) ∧
          ballMeanVel 1 u_b = 0 ∧
          M < virialSigmaRad 1 u_b ∧
          M < sphereComovAdvFlux 1 u_b / (Real.sqrt (ballVarCKN 1 u_b) * ballDissipation 1 G_b) ∧
          sphereComovAdvFlux 1 u_b / (Real.sqrt (virialSigmaRad 1 u_b * ballVarCKN 1 u_b) * ballDissipation 1 G_b) ≤ 1 ∧
          sphereComovAdvFlux 1 u_b / ((ballVarEnergy 1 u_b) ^ (1 / 4 : ℝ) * (ballDissipation 1 G_b) ^ (5 / 4 : ℝ)) ≤ 1)) ∧
    -- (c) Elementary Galilean CKN trace-flux & jet-enstrophy vise
    (((∀ (w0 w1 w2 : ℝ → ℝ → ℝ → ℝ) (G : Mat3) (x y z r : ℝ),
        0 ≤ r → x ^ 2 + y ^ 2 + z ^ 2 ≤ r ^ 2 →
        HasGrad3D w0 (G 0 0) (G 0 1) (G 0 2) x y z →
        HasGrad3D w1 (G 1 0) (G 1 1) (G 1 2) x y z →
        HasGrad3D w2 (G 2 0) (G 2 1) (G 2 2) x y z →
        let q : ℝ → ℝ → ℝ → ℝ := fun a b c => (w0 a b c ^ 2 + w1 a b c ^ 2 + w2 a b c ^ 2) ^ 2
        let wv : Vec3 := ![w0 x y z, w1 x y z, w2 x y z]
        (∃ d0 d1 d2 : ℝ,
          HasDerivAt (fun s => s * q s y z) d0 x ∧
          HasDerivAt (fun s => s * q x s z) d1 y ∧
          HasDerivAt (fun s => s * q x y s) d2 z ∧
          d0 + d1 + d2 = 3 * q x y z + 4 * vecSqNorm wv * vecDot wv (G *ᵥ ![x, y, z])) ∧
        (4 * vecSqNorm wv * vecDot wv (G *ᵥ ![x, y, z])) ^ 2 ≤
          16 * r ^ 2 * (vecSqNorm wv) ^ 3 * hsNormSq G) ∧
      (∀ (r : ℝ) (w : Vec3 → Vec3) (g : ℝ → ℝ → ℝ → ℝ),
        0 ≤ r → Continuous w →
        ContinuousOn (fun p : ℝ × ℝ × ℝ => g p.1 p.2.1 p.2.2)
          (Set.Icc 0 r ×ˢ (Set.Icc (-1 : ℝ) 1 ×ˢ Set.Icc (0 : ℝ) (2 * Real.pi))) →
        (∀ μ ∈ Set.Icc (-1 : ℝ) 1, ∀ φ ∈ Set.Icc (0 : ℝ) (2 * Real.pi), ∀ ρ ∈ Set.Icc (0 : ℝ) r,
          HasDerivAt (fun s => (vecSqNorm (w (sphPoint s μ φ))) ^ 2) (g ρ μ φ) ρ) →
        r * sphereInt3D r (fun y => (vecSqNorm (w y)) ^ 2) =
          3 * ballInt3D r (fun y => (vecSqNorm (w y)) ^ 2) +
          ∫ ρ in (0 : ℝ)..r, ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 3 * g ρ μ φ)) ∧
      ((∀ t : ℝ, 0 ≤ t → t ≤ 1 →
          (2 - t) ^ 2 * t ^ 4 ≤ 1 ∧
          8 * (2 - t) ^ 2 * t ^ 2 ≤ 32 * t ^ 2 ∧
          2 * (2 - t) ^ 2 * t ^ 4 ≤ 2 * t ^ 2 ∧
          t ^ 4 * t ^ 2 ≤ 2 * t ^ 2) ∧
        (∀ (r : ℝ) (w : Vec3 → Vec3), 0 < r → Continuous w →
          ballInt3D (2 * r) (fun y => vecSqNorm (reflectExtVel r w y)) ≤
            2 * ballInt3D r (fun y => vecSqNorm (w y))) ∧
        (∀ (r s dwtangSq : ℝ) (wval dwrad : Vec3),
          0 < r → 0 < s → s ≤ r → 0 ≤ dwtangSq →
          let ρ := 2 * r - s
          let t := s / r
          ρ ^ 2 * (vecSqNorm ((-(2 * t / r)) • wval - (t ^ 2) • dwrad) +
              (t ^ 2 * s / ρ) ^ 2 * dwtangSq) ≤
            s ^ 2 * (2 * (vecSqNorm dwrad + dwtangSq) + (32 / r ^ 2) * vecSqNorm wval))) ∧
      ((∀ X Y : ℝ,
          (539 / 128 : ℝ) * (4 * X ^ 2 + (128 / 3 : ℝ) * Y ^ 2) - (4 * X + 3 * Y) ^ 2 =
            (9 * X - 128 * Y) ^ 2 / 96 ∧
          (0 ≤ X → 0 ≤ Y →
            4 * X + 3 * Y ≤ Real.sqrt (539 / 128) * Real.sqrt (4 * X ^ 2 + (128 / 3 : ℝ) * Y ^ 2))) ∧
        (∀ (r E D L6 S4 Srad Fadv : ℝ),
          0 < r → 0 < E → 0 < D → 0 ≤ L6 → 0 ≤ S4 → 0 ≤ Srad →
          L6 ^ 2 ≤ 4 * D + (256 / (3 * r ^ 2)) * E →
          S4 ≤ L6 ^ 3 * ((3 / r) * Real.sqrt (2 * E) + 4 * Real.sqrt D) →
          |Fadv| ≤ (1 / 2 : ℝ) * Real.sqrt S4 * Real.sqrt Srad →
          let σ_rad := r * Srad / (2 * E)
          let A := E / r
          |Fadv| ≤ Real.sqrt σ_rad *
            (cknElemK1 * ((E * Real.sqrt E) / (r ^ 2 * Real.sqrt r)) + cknElemK2 * Real.sqrt A * D) ∧
          (∀ μ₁ : ℝ, 0 < μ₁ → E ≤ (r ^ 2 / (2 * μ₁)) * D →
            |Fadv| ≤ cknFluxConst μ₁ * Real.sqrt (σ_rad * A) * D ∧
            (0 < σ_rad →
              (|Fadv| / ((E * Real.sqrt E) / (r ^ 2 * Real.sqrt r))) /
                (cknFluxConst μ₁ * Real.sqrt σ_rad) ≤ r ^ 2 * D / E) ∧
            (σ_rad ≤ 1 → ∀ ν : ℝ, 0 < ν →
              |Fadv| / (ν * D) ≤ cknFluxConst μ₁ * (Real.sqrt A / ν))) ∧
          (∀ μ₁ : ℝ, 0 < μ₁ → E ≤ (r ^ 2 / (2 * μ₁)) * D →
            |Fadv| ≤ (1 / 2 : ℝ) * ((3 / r) * (2 * E) ^ (3 / 4 : ℝ) * L6 ^ (3 / 2 : ℝ) +
              3 * (2 * E) ^ (1 / 4 : ℝ) * L6 ^ (3 / 2 : ℝ) * Real.sqrt D) →
            |Fadv| ≤ cknUncondConst μ₁ * E ^ (1 / 4 : ℝ) * D ^ (5 / 4 : ℝ))))) ∧
    -- (d) Exact BKL pressure–advection cancellation, interior-vortical energy law, Gate-A ≥ 50% theorem, & CE #18a/b
    (((∀ (w0 w1 w2 : ℝ → ℝ → ℝ → ℝ) (A : Mat3) (dwt gp_eff lapW : Vec3) (ν x y z : ℝ),
        HasGrad3D w0 (A 0 0) (A 0 1) (A 0 2) x y z →
        HasGrad3D w1 (A 1 0) (A 1 1) (A 1 2) x y z →
        HasGrad3D w2 (A 2 0) (A 2 1) (A 2 2) x y z →
        let wv : Vec3 := ![w0 x y z, w1 x y z, w2 x y z]
        let ω : Vec3 := vortVec A
        let gk : Vec3 := ![w0 x y z * A 0 0 + w1 x y z * A 1 0 + w2 x y z * A 2 0,
                           w0 x y z * A 0 1 + w1 x y z * A 1 1 + w2 x y z * A 2 1,
                           w0 x y z * A 0 2 + w1 x y z * A 1 2 + w2 x y z * A 2 2]
        HasGrad3D (fun a b c => (1 / 2 : ℝ) * (w0 a b c ^ 2 + w1 a b c ^ 2 + w2 a b c ^ 2))
          (gk 0) (gk 1) (gk 2) x y z ∧
        A *ᵥ wv = gk - GalileanTripleCrossingAndBridgeBarriers.vecCross wv ω ∧
        (dwt + A *ᵥ wv + gp_eff = ν • lapW ↔
          dwt + (gk + gp_eff) = GalileanTripleCrossingAndBridgeBarriers.vecCross wv ω + ν • lapW)) ∧
      (∀ (gφ w_int ω : Vec3),
        let w := gφ + w_int;
        -vecDot (GalileanTripleCrossingAndBridgeBarriers.vecCross w ω) gφ =
          -vecDot (GalileanTripleCrossingAndBridgeBarriers.vecCross w_int ω) gφ ∧
        -vecDot (GalileanTripleCrossingAndBridgeBarriers.vecCross w_int ω) gφ =
          vecDot (GalileanTripleCrossingAndBridgeBarriers.vecCross w ω) w_int ∧
        vecDot (GalileanTripleCrossingAndBridgeBarriers.vecCross w ω) w_int =
          vecDot (GalileanTripleCrossingAndBridgeBarriers.vecCross gφ ω) w_int ∧
        vecDot w (GalileanTripleCrossingAndBridgeBarriers.vecCross w ω) = 0) ∧
      (∀ (ω0 ω1 ω2 φ0 φ1 φ2 wi0 wi1 wi2 : ℝ → ℝ → ℝ → ℝ) (Gω Gφ Gwi : Mat3) (x y z : ℝ),
        HasGrad3D ω0 (Gω 0 0) (Gω 0 1) (Gω 0 2) x y z →
        HasGrad3D ω1 (Gω 1 0) (Gω 1 1) (Gω 1 2) x y z →
        HasGrad3D ω2 (Gω 2 0) (Gω 2 1) (Gω 2 2) x y z →
        HasGrad3D φ0 (Gφ 0 0) (Gφ 0 1) (Gφ 0 2) x y z →
        HasGrad3D φ1 (Gφ 1 0) (Gφ 1 1) (Gφ 1 2) x y z →
        HasGrad3D φ2 (Gφ 2 0) (Gφ 2 1) (Gφ 2 2) x y z →
        HasGrad3D wi0 (Gwi 0 0) (Gwi 0 1) (Gwi 0 2) x y z →
        HasGrad3D wi1 (Gwi 1 0) (Gwi 1 1) (Gwi 1 2) x y z →
        HasGrad3D wi2 (Gwi 2 0) (Gwi 2 1) (Gwi 2 2) x y z →
        Gφᵀ = Gφ →
        let ωv : Vec3 := ![ω0 x y z, ω1 x y z, ω2 x y z]
        let gφv : Vec3 := ![φ0 x y z, φ1 x y z, φ2 x y z]
        let wiv : Vec3 := ![wi0 x y z, wi1 x y z, wi2 x y z]
        let lapW : Vec3 := -vortVec Gω
        vortVec Gwi = ωv →
        (∃ d0 d1 d2 : ℝ,
          HasDerivAt (fun s => ω1 s y z * φ2 s y z - ω2 s y z * φ1 s y z) d0 x ∧
          HasDerivAt (fun s => ω2 x s z * φ0 x s z - ω0 x s z * φ2 x s z) d1 y ∧
          HasDerivAt (fun s => ω0 x y s * φ1 x y s - ω1 x y s * φ0 x y s) d2 z ∧
          d0 + d1 + d2 = -vecDot lapW gφv) ∧
        (∃ d0 d1 d2 : ℝ,
          HasDerivAt (fun s => wi1 s y z * ω2 s y z - wi2 s y z * ω1 s y z) d0 x ∧
          HasDerivAt (fun s => wi2 x s z * ω0 x s z - wi0 x s z * ω2 x s z) d1 y ∧
          HasDerivAt (fun s => wi0 x y s * ω1 x y s - wi1 x y s * ω0 x y s) d2 z ∧
          d0 + d1 + d2 = vecDot lapW wiv + vecSqNorm ωv))) ∧
      ((∀ (F_adv F_p dE_harm W_Lamb F_visc_harm dE_int ν Z F_visc_int : ℝ),
          F_adv + F_p = dE_harm + W_Lamb + F_visc_harm →
          dE_int = W_Lamb - ν * Z + F_visc_int →
          ((dE_harm = 0 ∧ W_Lamb = 0 ∧ F_visc_harm = 0) → F_adv + F_p = 0 ∧ F_p = -F_adv) ∧
          ((W_Lamb = 0 ∧ F_visc_harm = 0) → F_adv + F_p = dE_harm) ∧
          dE_harm + dE_int = (F_adv + F_p) - ν * Z + (F_visc_int - F_visc_harm)) ∧
        ((∀ (N : ℕ) (E_mode : ℕ → ℝ),
            (∀ ℓ, 2 ≤ ℓ → ℓ ≤ N → 0 ≤ E_mode ℓ) →
            0 < ∑ ℓ ∈ Finset.Icc 2 N, E_mode ℓ →
            let Etot := ∑ ℓ ∈ Finset.Icc 2 N, E_mode ℓ
            2 ≤ (∑ ℓ ∈ Finset.Icc 2 N, (ℓ : ℝ) * E_mode ℓ) / Etot ∧
            5 ≤ (∑ ℓ ∈ Finset.Icc 2 N, (2 * (ℓ : ℝ) + 1) * E_mode ℓ) / Etot) ∧
          (∀ (E_var E_harm E_int σ_rad β_surf : ℝ),
            0 < E_var → 0 ≤ E_harm → 0 ≤ E_int → E_harm + E_int = E_var →
            0 ≤ σ_rad → σ_rad ≤ β_surf → E_harm / E_var ≤ min 1 (σ_rad / 2) →
            1 - σ_rad / 2 ≤ E_int / E_var ∧
            (β_surf ≤ 1 → E_harm / E_var ≤ 1 / 2 ∧ (1 / 2 : ℝ) ≤ E_int / E_var))) ∧
        (∀ (r σ_rad Ω_max : ℝ) (gφ w_int ω : Vec3 → Vec3),
          0 < r → 0 ≤ σ_rad → 0 ≤ Ω_max →
          Continuous gφ → Continuous w_int → Continuous ω →
          let w := fun y => gφ y + w_int y
          let E_harm := ballKineticEnergy r gφ
          let E_int := ballKineticEnergy r w_int
          let E_var := E_harm + E_int
          let W_Lamb := -ballInt3D r (fun y =>
            vecDot (GalileanTripleCrossingAndBridgeBarriers.vecCross (w y) (ω y)) (gφ y))
          E_harm ≤ (1 / 2 : ℝ) * min 2 σ_rad * E_var →
          |W_Lamb| ≤ Real.sqrt (ballInt3D r (fun y =>
            vecSqNorm (GalileanTripleCrossingAndBridgeBarriers.vecCross (w_int y) (ω y)))) *
              Real.sqrt (E_var * min 2 σ_rad) ∧
          |W_Lamb| ≤ Real.sqrt (ballInt3D r (fun y =>
            vecSqNorm (GalileanTripleCrossingAndBridgeBarriers.vecCross (w y) (ω y)))) *
              Real.sqrt (E_var * min 2 σ_rad) ∧
          ((∀ y : Vec3, vecSqNorm (ω y) ≤ Ω_max ^ 2) →
            |W_Lamb| ≤ 2 * Ω_max * Real.sqrt (E_int * E_harm)))) ∧
      ((∀ M : ℝ, 0 < M →
          ∃ A : ℝ, 0 < A ∧
            sphereComovAdvFlux 1 bklHarmAxisymVel = 8 * Real.pi / 5 ∧
            0 < sphereComovAdvFlux 1 bklHarmAxisymVel ∧
            sphereComovPoyntingFlux 1 (fun y => -A * bklHarmAxisymPhi y) bklHarmAxisymVel =
              (8 * Real.pi / 5) * A ∧
            M < sphereComovPoyntingFlux 1 (fun y => -A * bklHarmAxisymPhi y) bklHarmAxisymVel /
              sphereComovAdvFlux 1 bklHarmAxisymVel ∧
            ballVecInner 1 (fun y => (-A) • bklHarmAxisymVel y) (intSwirlXVel 1) = 0) ∧
        (∀ M : ℝ, 0 < M →
          ∃ c : ℝ, 0 < c ∧
            let w_c : Vec3 → Vec3 := fun y => bklHarmAxisymVel y + c • intSwirlXVel 1 y
            let ω_c : Vec3 → Vec3 := fun y => c • ![2 - 2 * y 0 ^ 2 - 4 * y 1 ^ 2 - 4 * y 2 ^ 2, 2 * y 0 * y 1, 2 * y 0 * y 2]
            let F_adv := sphereComovAdvFlux 1 w_c
            let W_Lamb := -ballInt3D 1 (fun y =>
              vecDot (GalileanTripleCrossingAndBridgeBarriers.vecCross (w_c y) (ω_c y)) (bklHarmAxisymVel y))
            let F_p_zeroHarm := -F_adv + W_Lamb
            ballMeanVel 1 w_c = 0 ∧
            F_adv = 8 * Real.pi / 5 ∧
            W_Lamb = (32 * Real.pi / 945) * c ^ 2 ∧
            virialBetaSurf 1 w_c ≤ 1 ∧
            virialSigmaRad 1 w_c ≤ 2 / 5 ∧
            0 < F_p_zeroHarm ∧
            M < F_p_zeroHarm / F_adv))) :=
  ⟨thm111_part_a, thm111_part_b, ⟨⟨thm111_part_c1_pt, thm111_part_c1_ftc⟩, thm111_part_c2, thm111_part_c3⟩, ⟨thm111_part_d12.1, thm111_part_d12.2, thm111_part_d3⟩⟩

-- ============================================================================
-- Theorem 112: Exact 1/32 Clock–Harmonic Coincidence, Two-Horn Synchronization
-- Dilemma, & Honest Carve-Outs (CE #14a, CE #14b)
-- ============================================================================

private lemma thm112_part_a :
    -- (a1) Exact λ⁻² parabolic scaling & Serrin-Galilean invariance of ballEddyClock
    ((∀ (R lam : ℝ) (u : Vec3 → Vec3), 0 < R → 0 < lam → Continuous u →
        let u_lam : Vec3 → Vec3 := fun x => lam • u (lam • x)
        ballEddyClock (R / lam) u_lam = lam⁻¹ ^ 2 * ballEddyClock R u ∧
        (∀ c : Vec3, ballEddyClock R (fun x => u x + c) = ballEddyClock R u)) ∧
      (∀ (r : ℝ) (u : Vec3 → Vec3), 0 < r → 0 < ballVarEnergy r u →
        ballEddyClock r u = (r ^ 2 * Real.sqrt r) / Real.sqrt (ballVarEnergy r u))) ∧
    -- (a2) Exact nested clock ratio τ₂/τ₁ = √(γ⁵/ρ_E), 1/32 coincidence on U₀ + S*y, & 4⁻ᵏ cascade
    ((∀ (r₁ r₂ E₁ E₂ : ℝ), 0 < r₁ → 0 < r₂ → 0 < E₁ → 0 < E₂ →
        let γ := r₂ / r₁
        let ρ_E := E₂ / E₁
        let τ₁ := r₁ ^ 2 / Real.sqrt (E₁ / r₁)
        let τ₂ := r₂ ^ 2 / Real.sqrt (E₂ / r₂)
        τ₂ / τ₁ = Real.sqrt (γ ^ 5 / ρ_E) ∧
        (τ₂ < τ₁ ↔ γ ^ 5 < ρ_E) ∧
        (r₂ = r₁ / 2 → (τ₂ < τ₁ ↔ (1 / 32 : ℝ) < ρ_E) ∧
          ((1 / 2 : ℝ) ≤ ρ_E → τ₂ / τ₁ ≤ 1 / 4))) ∧
      (∀ (r₁ γ : ℝ) (U₀ : Vec3) (S : Mat3), 0 < r₁ → 0 < γ → Sᵀ = S → 0 < hsNormSq S →
        let u_lin : Vec3 → Vec3 := fun y => U₀ + S *ᵥ y
        ballVarEnergy (γ * r₁) u_lin / ballVarEnergy r₁ u_lin = γ ^ 5 ∧
        ballEddyClock (γ * r₁) u_lin = ballEddyClock r₁ u_lin ∧
        ballVarEnergy (r₁ / 2) u_lin / ballVarEnergy r₁ u_lin = 1 / 32 ∧
        ballEddyClock (r₁ / 2) u_lin = ballEddyClock r₁ u_lin) ∧
      (∀ (k : ℕ) (r E : ℕ → ℝ),
        (∀ j, j ≤ k → 0 < r j ∧ 0 < E j) →
        (∀ j, j < k → r (j + 1) = r j / 2 ∧ E j / r j ≤ E (j + 1) / r (j + 1)) →
        r k ^ 2 / Real.sqrt (E k / r k) ≤ (1 / 4 : ℝ) ^ k * (r 0 ^ 2 / Real.sqrt (E 0 / r 0)))) := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩
  · -- (a1.1) Exact λ⁻² parabolic scaling & Serrin-Galilean invariance
    intro R lam u hR hlam hu
    dsimp only
    have hm38 := galilean_variance_energy_envelope_and_sequential_gate_a_budget.2.2.1
      1 R lam u zero_lt_one hR hlam hu
    refine ⟨?_, fun c => ?_⟩
    · unfold ballEddyClock
      rw [hm38.2.2.1]; ring
    · unfold ballEddyClock
      rw [(hm38.2.2.2.2 c).1]
  · -- (a1.2) Equivalent energy form r^{5/2} / √E
    intro r u hr hE
    unfold ballEddyClock ballVarCKN
    rw [Real.sqrt_div (le_of_lt hE) r]
    have hsr : Real.sqrt r ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hr)
    have hsE : Real.sqrt (ballVarEnergy r u) ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hE)
    field_simp [hsr, hsE]
  · -- (a2.1) Exact nested clock ratio τ₂ / τ₁ = √(γ⁵ / ρ_E)
    intro r₁ r₂ E₁ E₂ hr₁ hr₂ hE₁ hE₂
    dsimp only
    set γ := r₂ / r₁
    set ρ_E := E₂ / E₁
    set τ₁ := r₁ ^ 2 / Real.sqrt (E₁ / r₁)
    set τ₂ := r₂ ^ 2 / Real.sqrt (E₂ / r₂)
    have hτ₁_pos : 0 < τ₁ := div_pos (sq_pos_of_pos hr₁) (Real.sqrt_pos.mpr (div_pos hE₁ hr₁))
    have hτ₂_pos : 0 < τ₂ := div_pos (sq_pos_of_pos hr₂) (Real.sqrt_pos.mpr (div_pos hE₂ hr₂))
    have hsq_eq : (τ₂ / τ₁) ^ 2 = γ ^ 5 / ρ_E := by
      dsimp [τ₁, τ₂, γ, ρ_E]
      rw [div_pow, div_pow, div_pow, Real.sq_sqrt (le_of_lt (div_pos hE₂ hr₂)),
        Real.sq_sqrt (le_of_lt (div_pos hE₁ hr₁))]
      field_simp [ne_of_gt hr₁, ne_of_gt hr₂, ne_of_gt hE₁, ne_of_gt hE₂]
    have hratio : τ₂ / τ₁ = Real.sqrt (γ ^ 5 / ρ_E) := by
      rw [← hsq_eq, Real.sqrt_sq (le_of_lt (div_pos hτ₂_pos hτ₁_pos))]
    have hlt_iff : τ₂ < τ₁ ↔ γ ^ 5 < ρ_E := by
      rw [← div_lt_one hτ₁_pos, hratio]
      constructor
      · intro h
        have h1 : γ ^ 5 / ρ_E < 1 := by
          have := mul_lt_mul h (le_of_lt h) (Real.sqrt_pos.mpr (div_pos (pow_pos (div_pos hr₂ hr₁) 5) (div_pos hE₂ hE₁))) zero_le_one
          rwa [Real.mul_self_sqrt (le_of_lt (div_pos (pow_pos (div_pos hr₂ hr₁) 5) (div_pos hE₂ hE₁))), one_mul] at this
        exact (div_lt_one (div_pos hE₂ hE₁)).mp h1
      · intro h
        have h1 : γ ^ 5 / ρ_E < 1 := (div_lt_one (div_pos hE₂ hE₁)).mpr h
        rw [← Real.sqrt_one]
        exact Real.sqrt_lt_sqrt (le_of_lt (div_pos (pow_pos (div_pos hr₂ hr₁) 5) (div_pos hE₂ hE₁))) h1
    refine ⟨hratio, hlt_iff, fun hr2 => ?_⟩
    have hγ : γ = 1 / 2 := by dsimp [γ]; rw [hr2]; field_simp [ne_of_gt hr₁]
    have hγ5 : γ ^ 5 = 1 / 32 := by rw [hγ]; norm_num
    refine ⟨by rw [hlt_iff, hγ5], fun hρ => ?_⟩
    rw [hratio, hγ5]
    have hle : (1 / 32 : ℝ) / ρ_E ≤ 1 / 16 := by
      rw [div_le_iff₀ (by linarith : 0 < ρ_E)]; linarith
    calc Real.sqrt ((1 / 32 : ℝ) / ρ_E) ≤ Real.sqrt (1 / 16) := Real.sqrt_le_sqrt hle
      _ = 1 / 4 := by rw [show (1 / 16 : ℝ) = (1 / 4) ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  · -- (a2.2) Exact 1/32 coincidence on bare ℓ = 2 harmonic linear flow u = U₀ + S*y
    intro r₁ γ U₀ S hr₁ hγ hSs hSpos
    dsimp only
    set u_lin : Vec3 → Vec3 := fun y => U₀ + S *ᵥ y
    have hE_form : ∀ r : ℝ, 0 < r → ballVarEnergy r u_lin = (2 * Real.pi / 15) * r ^ 5 * hsNormSq S :=
      fun r hr => (galilean_kinetic_retention_and_poynting_focusing_barriers.1.2.2.2 r U₀ S hr hSs).2.2.1
    have hE1 : ballVarEnergy r₁ u_lin = (2 * Real.pi / 15) * r₁ ^ 5 * hsNormSq S := hE_form r₁ hr₁
    have hEγ : ballVarEnergy (γ * r₁) u_lin = (2 * Real.pi / 15) * (γ * r₁) ^ 5 * hsNormSq S :=
      hE_form (γ * r₁) (mul_pos hγ hr₁)
    have hEhalf : ballVarEnergy (r₁ / 2) u_lin = (2 * Real.pi / 15) * (r₁ / 2) ^ 5 * hsNormSq S :=
      hE_form (r₁ / 2) (by linarith)
    have hclk : ∀ r : ℝ, 0 < r →
        ballEddyClock r u_lin = 1 / Real.sqrt ((2 * Real.pi / 15) * hsNormSq S) := by
      intro r hr
      unfold ballEddyClock ballVarCKN
      rw [hE_form r hr]
      have harg : (2 * Real.pi / 15) * r ^ 5 * hsNormSq S / r =
          (r ^ 2) ^ 2 * ((2 * Real.pi / 15) * hsNormSq S) := by field_simp [ne_of_gt hr]
      rw [harg, Real.sqrt_mul (sq_nonneg _), Real.sqrt_sq (sq_nonneg r)]
      have hr2_ne : r ^ 2 ≠ 0 := ne_of_gt (sq_pos_of_pos hr)
      have hc_ne : Real.sqrt ((2 * Real.pi / 15) * hsNormSq S) ≠ 0 :=
        ne_of_gt (Real.sqrt_pos.mpr (by positivity))
      field_simp [hr2_ne, hc_ne]
    refine ⟨?_, ?_, ?_, ?_⟩
    · rw [hEγ, hE1]; field_simp [ne_of_gt hr₁, ne_of_gt hSpos, ne_of_gt Real.pi_pos]
    · rw [hclk (γ * r₁) (mul_pos hγ hr₁), hclk r₁ hr₁]
    · rw [hEhalf, hE1]; field_simp [ne_of_gt hr₁, ne_of_gt hSpos, ne_of_gt Real.pi_pos]; norm_num
    · rw [hclk (r₁ / 2) (by linarith), hclk r₁ hr₁]
  · -- (a2.3) Geometric 4⁻ᵏ dyadic Gate-A clock acceleration
    intro k r E hpos hstep
    induction k with
    | zero => simp
    | succ m ih =>
      have hm_le : ∀ j, j ≤ m → 0 < r j ∧ 0 < E j := fun j hj => hpos j (Nat.le_succ_of_le hj)
      have hm_step : ∀ j, j < m → r (j + 1) = r j / 2 ∧ E j / r j ≤ E (j + 1) / r (j + 1) :=
        fun j hj => hstep j (Nat.lt_succ_of_lt hj)
      have hih := ih hm_le hm_step
      have hlast := hstep m (Nat.lt_succ_self m)
      have hrm : 0 < r m := (hpos m (Nat.le_succ m)).1
      have hEm : 0 < E m := (hpos m (Nat.le_succ m)).2
      have hsq_le : Real.sqrt (E m / r m) ≤ Real.sqrt (E (m + 1) / r (m + 1)) :=
        Real.sqrt_le_sqrt hlast.2
      have hstep_le : r (m + 1) ^ 2 / Real.sqrt (E (m + 1) / r (m + 1)) ≤
          (1 / 4 : ℝ) * (r m ^ 2 / Real.sqrt (E m / r m)) := by
        rw [hlast.1] at hsq_le ⊢
        have h1 : (r m / 2) ^ 2 = (1 / 4 : ℝ) * r m ^ 2 := by ring
        rw [h1, mul_div_assoc]
        apply mul_le_mul_of_nonneg_left _ (by norm_num)
        exact div_le_div_of_nonneg_left (sq_nonneg _) (Real.sqrt_pos.mpr (div_pos hEm hrm)) hsq_le
      calc r (m + 1) ^ 2 / Real.sqrt (E (m + 1) / r (m + 1))
          ≤ (1 / 4 : ℝ) * (r m ^ 2 / Real.sqrt (E m / r m)) := hstep_le
        _ ≤ (1 / 4 : ℝ) * ((1 / 4 : ℝ) ^ m * (r 0 ^ 2 / Real.sqrt (E 0 / r 0))) :=
            mul_le_mul_of_nonneg_left hih (by norm_num)
        _ = (1 / 4 : ℝ) ^ (m + 1) * (r 0 ^ 2 / Real.sqrt (E 0 / r 0)) := by rw [pow_succ']; ring

private lemma thm112_part_b :
    -- Horn 1 (Pre-seeded daughter ρ₀ > 1/32 runs √(32 ρ₀)× faster + H4 exact ratio)
    (∀ (r₁ E₁ E₂ : ℝ), 0 < r₁ → 0 < E₁ → 0 < E₂ →
      let r₂ := r₁ / 2
      let ρ₀ := E₂ / E₁
      let τ₁ := r₁ ^ 2 / Real.sqrt (E₁ / r₁)
      let τ₂ := r₂ ^ 2 / Real.sqrt (E₂ / r₂)
      ((1 / 32 : ℝ) < ρ₀ → τ₂ = τ₁ / Real.sqrt (32 * ρ₀) ∧ τ₂ < τ₁) ∧
      (ρ₀ = 251 / 1000 → (τ₂ / τ₁) ^ 2 = 125 / 1004 ∧ (1 / 3 : ℝ) < τ₂ / τ₁ ∧ τ₂ / τ₁ < 1 / 2)) ∧
    -- Horn 2 (Impulsive handoff power amplification floor + exact 60× gap vs ℓ = 2 harmonic tide)
    ((∀ (r₁ E₁ E₂₀ E₂f Δt k ν intD intFlux : ℝ),
        0 < r₁ → 0 < E₁ → 0 < E₂₀ → 0 < E₂f → 0 < Δt → 0 < k → 0 ≤ ν → 0 ≤ intD →
        let r₂ := r₁ / 2
        let A₁ := E₁ / r₁
        let A₂f := E₂f / r₂
        let ρ₀ := E₂₀ / E₁
        let τ₁ := r₁ ^ 2 / Real.sqrt A₁
        let τ₂f := r₂ ^ 2 / Real.sqrt A₂f
        let P_focus := (intFlux / (r₂ * Δt)) / (A₁ / τ₁)
        A₁ ≤ A₂f →
        ρ₀ ≤ 1 / 2 →
        Δt ≤ k * τ₂f →
        (E₂f - E₂₀) + ν * intD ≤ intFlux →
        τ₂f ≤ (1 / 4 : ℝ) * τ₁ ∧
        Δt ≤ (k / 4) * τ₁ ∧
        (4 / k) * (1 - 2 * ρ₀) + (τ₁ / Δt) * (ν * intD / (r₂ * A₁)) ≤ P_focus ∧
        (ρ₀ = 1 / 32 → k = 1 → (15 / 4 : ℝ) ≤ P_focus)) ∧
      ((1 / 2 : ℝ) * Real.sqrt (1 / 2) * Real.sqrt ((1 / 32 : ℝ) * min 2 1) = 1 / 16 ∧
        (1 / 2 : ℝ) * Real.sqrt (1 / 2) * Real.sqrt ((1 / 2 : ℝ) * min 2 1) = 1 / 4 ∧
        ((15 / 4 : ℝ) / (1 / 16 : ℝ) = 60))) := by
  refine ⟨?_, ⟨?_, ?_⟩⟩
  · -- Horn 1
    intro r₁ E₁ E₂ hr₁ hE₁ hE₂
    dsimp only
    set r₂ := r₁ / 2
    set ρ₀ := E₂ / E₁
    set τ₁ := r₁ ^ 2 / Real.sqrt (E₁ / r₁)
    set τ₂ := r₂ ^ 2 / Real.sqrt (E₂ / r₂)
    have hr₂ : 0 < r₂ := by dsimp [r₂]; linarith
    have hτ₁_pos : 0 < τ₁ := div_pos (sq_pos_of_pos hr₁) (Real.sqrt_pos.mpr (div_pos hE₁ hr₁))
    have hτ₂_pos : 0 < τ₂ := div_pos (sq_pos_of_pos hr₂) (Real.sqrt_pos.mpr (div_pos hE₂ hr₂))
    have hratio : τ₂ / τ₁ = Real.sqrt ((1 / 32 : ℝ) / ρ₀) := by
      have h := (thm112_part_a.2.1 r₁ r₂ E₁ E₂ hr₁ hr₂ hE₁ hE₂).1
      have hγ : r₂ / r₁ = 1 / 2 := by dsimp [r₂]; field_simp [ne_of_gt hr₁]
      dsimp [τ₁, τ₂, ρ₀]; rw [h, hγ]; norm_num
    refine ⟨fun hρ => ?_, fun hH4 => ?_⟩
    · have hτ2_eq : τ₂ = τ₁ / Real.sqrt (32 * ρ₀) := by
        have h1 : Real.sqrt ((1 / 32 : ℝ) / ρ₀) = 1 / Real.sqrt (32 * ρ₀) := by
          rw [show (1 / 32 : ℝ) / ρ₀ = 1 / (32 * ρ₀) by ring, Real.sqrt_div zero_le_one, Real.sqrt_one]
        have h2 : τ₂ / τ₁ = 1 / Real.sqrt (32 * ρ₀) := by rw [hratio, h1]
        rw [div_eq_iff (ne_of_gt hτ₁_pos)] at h2
        rw [h2]; ring
      refine ⟨hτ2_eq, ?_⟩
      rw [hτ2_eq, div_lt_iff₀ (Real.sqrt_pos.mpr (by linarith))]
      have hgt1 : 1 < Real.sqrt (32 * ρ₀) := by
        rw [← Real.sqrt_one]; exact Real.sqrt_lt_sqrt zero_le_one (by linarith)
      nlinarith
    · have hsq : (τ₂ / τ₁) ^ 2 = 125 / 1004 := by
        rw [hratio, hH4, Real.sq_sqrt (by norm_num)]; norm_num
      refine ⟨hsq, ?_, ?_⟩
      · have h1 : (1 / 3 : ℝ) ^ 2 < (τ₂ / τ₁) ^ 2 := by rw [hsq]; norm_num
        nlinarith [div_pos hτ₂_pos hτ₁_pos]
      · have h1 : (τ₂ / τ₁) ^ 2 < (1 / 2 : ℝ) ^ 2 := by rw [hsq]; norm_num
        nlinarith [div_pos hτ₂_pos hτ₁_pos]
  · -- Horn 2 power floor
    intro r₁ E₁ E₂₀ E₂f Δt k ν intD intFlux hr₁ hE₁ hE₂₀ hE₂f hΔt hk hν hintD
    dsimp only
    set r₂ := r₁ / 2
    set A₁ := E₁ / r₁
    set A₂f := E₂f / r₂
    set ρ₀ := E₂₀ / E₁
    set τ₁ := r₁ ^ 2 / Real.sqrt A₁
    set τ₂f := r₂ ^ 2 / Real.sqrt A₂f
    set P_focus := (intFlux / (r₂ * Δt)) / (A₁ / τ₁)
    intro hGA hρ_le_half hdt hbud
    have hr₂ : 0 < r₂ := by dsimp [r₂]; linarith
    have hA₁ : 0 < A₁ := div_pos hE₁ hr₁
    have hτ₁ : 0 < τ₁ := div_pos (sq_pos_of_pos hr₁) (Real.sqrt_pos.mpr hA₁)
    have hτ2_le : τ₂f ≤ (1 / 4 : ℝ) * τ₁ := by
      dsimp [τ₁, τ₂f, r₂]
      rw [show (r₁ / 2) ^ 2 = (1 / 4 : ℝ) * r₁ ^ 2 by ring, mul_div_assoc]
      exact mul_le_mul_of_nonneg_left
        (div_le_div_of_nonneg_left (sq_nonneg r₁) (Real.sqrt_pos.mpr hA₁) (Real.sqrt_le_sqrt hGA))
        (by norm_num)
    have hdt_le : Δt ≤ (k / 4) * τ₁ := by nlinarith
    have hE2f_ge : E₁ / 2 ≤ E₂f := by
      dsimp [A₁, A₂f, r₂] at hGA
      rw [div_le_div_iff₀ hr₁ (by linarith)] at hGA; nlinarith
    have hE20_eq : E₂₀ = ρ₀ * E₁ := by dsimp [ρ₀]; field_simp [ne_of_gt hE₁]
    have hA1_eq : r₂ * A₁ = E₁ / 2 := by dsimp [r₂, A₁]; field_simp [ne_of_gt hr₁]
    have hbud_div : (1 - 2 * ρ₀) * (τ₁ / Δt) + (τ₁ / Δt) * (ν * intD / (r₂ * A₁)) ≤ P_focus := by
      have hP_eq : P_focus = (τ₁ / Δt) * (intFlux / (r₂ * A₁)) := by
        dsimp [P_focus]; field_simp [ne_of_gt hr₂, ne_of_gt hΔt, ne_of_gt hA₁, ne_of_gt hτ₁]
      rw [hP_eq]
      have h1 : (1 - 2 * ρ₀) + ν * intD / (r₂ * A₁) ≤ intFlux / (r₂ * A₁) := by
        rw [hA1_eq]
        have hnum : (1 - 2 * ρ₀) * (E₁ / 2) + ν * intD ≤ intFlux := by
          rw [hE20_eq] at hbud; linarith
        have hrew : (1 - 2 * ρ₀) + ν * intD / (E₁ / 2) =
            ((1 - 2 * ρ₀) * (E₁ / 2) + ν * intD) / (E₁ / 2) := by
          field_simp [ne_of_gt hE₁]
        rw [hrew]
        exact div_le_div_of_nonneg_right hnum (by linarith)
      have h2 := mul_le_mul_of_nonneg_left h1 (le_of_lt (div_pos hτ₁ hΔt))
      linarith
    have h4k_le : 4 / k ≤ τ₁ / Δt := by
      rw [div_le_div_iff₀ hk hΔt]; linarith
    have hmain : (4 / k) * (1 - 2 * ρ₀) + (τ₁ / Δt) * (ν * intD / (r₂ * A₁)) ≤ P_focus := by
      have h1m2 : 0 ≤ 1 - 2 * ρ₀ := by linarith
      have := mul_le_mul_of_nonneg_right h4k_le h1m2
      linarith
    refine ⟨hτ2_le, hdt_le, hmain, fun hρ hkeq => ?_⟩
    have hvisc_nn : 0 ≤ (τ₁ / Δt) * (ν * intD / (r₂ * A₁)) := by positivity
    rw [hρ, hkeq] at hmain; linarith
  · -- Exact ℓ = 2 geometric suppression & 60× gap
    refine ⟨?_, ?_, by norm_num⟩
    · have hmin : min (2 : ℝ) 1 = 1 := min_eq_right (by norm_num)
      rw [hmin, mul_one, mul_assoc, ← Real.sqrt_mul (by norm_num)]
      rw [show (1 / 2 : ℝ) * (1 / 32 : ℝ) = (1 / 8 : ℝ) ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
      norm_num
    · have hmin : min (2 : ℝ) 1 = 1 := min_eq_right (by norm_num)
      rw [hmin, mul_one, mul_assoc, ← Real.sqrt_mul (by norm_num)]
      rw [show (1 / 2 : ℝ) * (1 / 2 : ℝ) = (1 / 2 : ℝ) ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
      norm_num

private lemma m39_exp_one_bounds : (5 / 2 : ℝ) < Real.exp 1 ∧ Real.exp 1 ≤ 287 / 100 := by
  constructor
  · have h1 : (7 / 6 : ℝ) ≤ Real.exp (1 / 6) := by
      have := Real.add_one_le_exp (1 / 6 : ℝ); linarith
    have hpow : (7 / 6 : ℝ) ^ 6 ≤ (Real.exp (1 / 6)) ^ 6 := pow_le_pow_left₀ (by norm_num) h1 6
    rw [← Real.exp_nat_mul] at hpow
    norm_num at hpow
    linarith
  · have h1 : (9 / 10 : ℝ) ≤ Real.exp (-(1 / 10 : ℝ)) := by
      have := Real.add_one_le_exp (-(1 / 10 : ℝ)); linarith
    have h2 : Real.exp (1 / 10 : ℝ) ≤ 10 / 9 := by
      rw [Real.exp_neg] at h1
      have hpos : 0 < Real.exp (1 / 10 : ℝ) := Real.exp_pos _
      have hinv : (10 / 9 : ℝ)⁻¹ ≤ (Real.exp (1 / 10 : ℝ))⁻¹ := by norm_num; exact h1
      exact (inv_le_inv₀ (by norm_num : (0 : ℝ) < 10 / 9) hpos).mp hinv
    have hpow : (Real.exp (1 / 10 : ℝ)) ^ 10 ≤ (10 / 9 : ℝ) ^ 10 :=
      pow_le_pow_left₀ (le_of_lt (Real.exp_pos _)) h2 10
    rw [← Real.exp_nat_mul] at hpow
    norm_num at hpow
    linarith

private lemma thm112_part_c :
    -- CE #14a: Staged dormant passive-seed exponential activation crossing Gate A at t_* = a⁻¹ ln(1/(2ρ₀))
    (∀ (E₁ ρ₀ a : ℝ), 0 < E₁ → 0 < ρ₀ → ρ₀ < 1 / 2 → 0 < a →
      let E₂ : ℝ → ℝ := fun t => ρ₀ * E₁ * Real.exp (a * t)
      let t_star := Real.log (1 / (2 * ρ₀)) / a
      0 < t_star ∧
      (∀ t : ℝ, HasDerivAt E₂ (a * E₂ t) t) ∧
      E₂ 0 / E₁ = ρ₀ ∧
      E₂ t_star / E₁ = 1 / 2 ∧
      (∀ t : ℝ, 0 ≤ t → t < t_star → E₂ t / E₁ < 1 / 2) ∧
      (ρ₀ = 1 / 10000 → 8 < Real.log (1 / (2 * ρ₀)))) ∧
    -- CE #14b: Exact self-similar Leray peak-A^var balance F_tot^comov = ν D & Gaussian swirl IVT existence of R_*
    ((∀ (R_star E_prof S_prof sdot ν D F_tot : ℝ) (s : ℝ → ℝ) (t : ℝ),
        0 < R_star → 0 < E_prof → 0 < S_prof → 0 < s t →
        HasDerivAt s sdot t →
        let E_t : ℝ → ℝ := fun τ => s τ * E_prof
        let r_t : ℝ → ℝ := fun τ => R_star * s τ
        let F_shrink := (R_star * sdot) * S_prof
        HasDerivAt E_t (F_tot - ν * D + F_shrink) t →
        HasDerivAt E_t (sdot * E_prof) t ∧
        HasDerivAt r_t (R_star * sdot) t ∧
        HasDerivAt (fun τ => E_t τ / r_t τ) 0 t ∧
        (R_star * S_prof = E_prof → F_tot = ν * D ∧ (ν = 0 → F_tot = 0)) ∧
        (R_star * S_prof < E_prof → sdot < 0 → F_tot < ν * D)) ∧
      (let E_gauss : ℝ → ℝ := fun R => ∫ r in (0 : ℝ)..R, r ^ 4 * Real.exp (-r ^ 2)
       (∀ R : ℝ, 0 < R →
          HasDerivAt E_gauss (R ^ 4 * Real.exp (-R ^ 2)) R ∧
          HasDerivAt (fun ρ => E_gauss ρ / ρ) ((R ^ 5 * Real.exp (-R ^ 2) - E_gauss R) / R ^ 2) R) ∧
       E_gauss 1 < 1 ^ 5 * Real.exp (-(1 : ℝ) ^ 2) ∧
       3 ^ 5 * Real.exp (-(3 : ℝ) ^ 2) < E_gauss 3 ∧
       ∃ R_star : ℝ, 1 < R_star ∧ R_star < 3 ∧
         R_star ^ 5 * Real.exp (-R_star ^ 2) = E_gauss R_star ∧
         HasDerivAt (fun ρ => E_gauss ρ / ρ) 0 R_star)) := by
  refine ⟨?_, ⟨?_, ?_⟩⟩
  · -- CE #14a
    intro E₁ ρ₀ a hE₁ hρ₀ hρ_lt ha
    dsimp only
    set E₂ : ℝ → ℝ := fun t => ρ₀ * E₁ * Real.exp (a * t)
    set t_star := Real.log (1 / (2 * ρ₀)) / a
    have hgt1 : 1 < 1 / (2 * ρ₀) := by rw [one_lt_div (by linarith)]; linarith
    have hlog_pos : 0 < Real.log (1 / (2 * ρ₀)) := Real.log_pos hgt1
    have ht_pos : 0 < t_star := div_pos hlog_pos ha
    refine ⟨ht_pos, ?_, ?_, ?_, ?_, ?_⟩
    · intro t
      have hd := (((hasDerivAt_id t).const_mul a).exp).const_mul (ρ₀ * E₁)
      refine hd.congr_deriv ?_; simp only [id_eq]; ring
    · rw [mul_zero, Real.exp_zero, mul_one, mul_div_cancel_right₀ _ (ne_of_gt hE₁)]
    · dsimp [t_star]
      rw [mul_div_cancel₀ _ (ne_of_gt ha), Real.exp_log (by positivity)]
      field_simp [ne_of_gt hE₁, ne_of_gt hρ₀]
    · intro t _ ht_lt
      have hat : a * t < Real.log (1 / (2 * ρ₀)) := by
        have := mul_lt_mul_of_pos_left ht_lt ha
        rwa [mul_div_cancel₀ _ (ne_of_gt ha)] at this
      have hexp : Real.exp (a * t) < 1 / (2 * ρ₀) := by
        calc Real.exp (a * t) < Real.exp (Real.log (1 / (2 * ρ₀))) := Real.exp_lt_exp.mpr hat
          _ = 1 / (2 * ρ₀) := Real.exp_log (by positivity)
      rw [show ρ₀ * E₁ * Real.exp (a * t) / E₁ = ρ₀ * Real.exp (a * t) by field_simp [ne_of_gt hE₁]]
      calc ρ₀ * Real.exp (a * t) < ρ₀ * (1 / (2 * ρ₀)) := mul_lt_mul_of_pos_left hexp hρ₀
        _ = 1 / 2 := by field_simp [ne_of_gt hρ₀]
    · intro hρ_val
      rw [hρ_val, show (1 : ℝ) / (2 * (1 / 10000 : ℝ)) = 5000 by norm_num]
      have he_le : Real.exp 1 ≤ 287 / 100 := m39_exp_one_bounds.2
      have hpow : Real.exp 8 < 5000 := by
        have h1 : Real.exp 8 = (Real.exp 1) ^ 8 := by rw [← Real.exp_nat_mul]; norm_num
        rw [h1]
        have h2 : (Real.exp 1) ^ 8 ≤ (287 / 100 : ℝ) ^ 8 :=
          pow_le_pow_left₀ (le_of_lt (Real.exp_pos 1)) he_le 8
        have h3 : (287 / 100 : ℝ) ^ 8 < 5000 := by norm_num
        linarith
      rw [← Real.exp_lt_exp, Real.exp_log (by norm_num)]
      exact hpow
  · -- CE #14b part 1: Exact self-similar peak-A^var balance
    intro R_star E_prof S_prof sdot ν D F_tot s t hRs hEp hSp hst hsdot
    dsimp only
    set E_t : ℝ → ℝ := fun τ => s τ * E_prof
    set r_t : ℝ → ℝ := fun τ => R_star * s τ
    set F_shrink := (R_star * sdot) * S_prof
    intro hbal
    have hdE : HasDerivAt E_t (sdot * E_prof) t := hsdot.mul_const E_prof
    have hdr : HasDerivAt r_t (R_star * sdot) t := hsdot.const_mul R_star
    have hdA : HasDerivAt (fun τ => E_t τ / r_t τ) 0 t := by
      have hd := hdE.div hdr (ne_of_gt (mul_pos hRs hst))
      refine hd.congr_deriv ?_; dsimp [E_t, r_t]; ring
    have heq_deriv : F_tot - ν * D + F_shrink = sdot * E_prof := hbal.unique hdE
    refine ⟨hdE, hdr, hdA, fun hbeta => ?_, fun hlt hsneg => ?_⟩
    · have hF : F_shrink = sdot * E_prof := by dsimp [F_shrink]; rw [← hbeta]; ring
      exact ⟨by linarith, fun hν => by rw [hν] at heq_deriv; linarith⟩
    · have hF_gt : sdot * E_prof < F_shrink := by
        dsimp [F_shrink]
        have := mul_lt_mul_of_neg_left hlt hsneg
        linarith
      linarith
  · -- CE #14b part 2: Exact Gaussian swirl IVT existence of R_* ∈ (1, 3)
    dsimp only
    set f : ℝ → ℝ := fun r => r ^ 4 * Real.exp (-r ^ 2)
    set E_gauss : ℝ → ℝ := fun R => ∫ r in (0 : ℝ)..R, f r
    have hf_cont : Continuous f := by dsimp [f]; fun_prop
    have hdE_all : ∀ R : ℝ, HasDerivAt E_gauss (f R) R := fun R =>
      intervalIntegral.integral_hasDerivAt_right (hf_cont.intervalIntegrable 0 R)
        hf_cont.stronglyMeasurable.stronglyMeasurableAtFilter hf_cont.continuousAt
    have hE_cont : Continuous E_gauss := Differentiable.continuous fun R => (hdE_all R).differentiableAt
    have hd_all : ∀ R : ℝ, 0 < R →
        HasDerivAt E_gauss (R ^ 4 * Real.exp (-R ^ 2)) R ∧
        HasDerivAt (fun ρ => E_gauss ρ / ρ) ((R ^ 5 * Real.exp (-R ^ 2) - E_gauss R) / R ^ 2) R := by
      intro R hR
      refine ⟨hdE_all R, ?_⟩
      have hd := (hdE_all R).div (hasDerivAt_id R) (ne_of_gt hR)
      refine hd.congr_deriv ?_; simp only [f, id_eq]; ring
    have hE1_lt : E_gauss 1 < 1 ^ 5 * Real.exp (-(1 : ℝ) ^ 2) := by
      have h1 : E_gauss 1 ≤ ∫ r in (0 : ℝ)..1, r ^ 4 := by
        apply intervalIntegral.integral_mono_on zero_le_one (hf_cont.intervalIntegrable 0 1)
          (Continuous.intervalIntegrable (by fun_prop) 0 1)
        intro r hr
        have hexp : Real.exp (-r ^ 2) ≤ 1 := Real.exp_le_one_iff.mpr (by nlinarith)
        calc r ^ 4 * Real.exp (-r ^ 2) ≤ r ^ 4 * 1 := mul_le_mul_of_nonneg_left hexp (by positivity)
          _ = r ^ 4 := mul_one _
      have hint4 : (∫ r in (0 : ℝ)..1, r ^ 4) = 1 / 5 := by
        rw [m39_int_pow_zero_r 1 4]; norm_num
      have he_inv : (1 / 5 : ℝ) < Real.exp (-1) := by
        have he_le : Real.exp 1 ≤ 287 / 100 := m39_exp_one_bounds.2
        rw [Real.exp_neg]
        have := (inv_lt_inv₀ (by norm_num : (0 : ℝ) < 5) (Real.exp_pos 1)).mpr (by linarith)
        linarith
      norm_num; linarith
    have hE3_gt : 3 ^ 5 * Real.exp (-(3 : ℝ) ^ 2) < E_gauss 3 := by
      have hE3_ge_E1 : E_gauss 1 ≤ E_gauss 3 := by
        have hsplit := intervalIntegral.integral_add_adjacent_intervals (μ := volume)
          (hf_cont.intervalIntegrable 0 1) (hf_cont.intervalIntegrable 1 3)
        have hnn : 0 ≤ ∫ r in (1 : ℝ)..3, f r :=
          intervalIntegral.integral_nonneg (by norm_num) fun r _ => by dsimp [f]; positivity
        change E_gauss 1 ≤ ∫ r in (0 : ℝ)..3, f r
        rw [← hsplit]; linarith
      have hE1_ge : (1 / 5 : ℝ) * Real.exp (-1) ≤ E_gauss 1 := by
        have h1 : ∫ r in (0 : ℝ)..1, r ^ 4 * Real.exp (-1) ≤ E_gauss 1 := by
          apply intervalIntegral.integral_mono_on zero_le_one
            (Continuous.intervalIntegrable (by fun_prop) 0 1) (hf_cont.intervalIntegrable 0 1)
          intro r hr
          have hexp : Real.exp (-1) ≤ Real.exp (-r ^ 2) := Real.exp_le_exp.mpr (by nlinarith [hr.1, hr.2])
          exact mul_le_mul_of_nonneg_left hexp (by positivity)
        have hint : (∫ r in (0 : ℝ)..1, r ^ 4 * Real.exp (-1)) = (1 / 5 : ℝ) * Real.exp (-1) := by
          rw [intervalIntegral.integral_mul_const, m39_int_pow_zero_r 1 4]; norm_num
        linarith
      have h243_lt : 3 ^ 5 * Real.exp (-(3 : ℝ) ^ 2) < (1 / 5 : ℝ) * Real.exp (-1) := by
        have he_gt : (5 / 2 : ℝ) < Real.exp 1 := m39_exp_one_bounds.1
        have he8 : (1215 : ℝ) < Real.exp 8 := by
          have h1 : Real.exp 8 = (Real.exp 1) ^ 8 := by rw [← Real.exp_nat_mul]; norm_num
          rw [h1]
          have h2 : (5 / 2 : ℝ) ^ 8 < (Real.exp 1) ^ 8 := pow_lt_pow_left₀ he_gt (by norm_num) (by norm_num)
          have h3 : (1215 : ℝ) < (5 / 2 : ℝ) ^ 8 := by norm_num
          linarith
        have hrew : 3 ^ 5 * Real.exp (-(3 : ℝ) ^ 2) = 243 * (Real.exp 8)⁻¹ * Real.exp (-1) := by
          rw [← Real.exp_neg, mul_assoc, ← Real.exp_add]; norm_num
        rw [hrew]
        have hlt : 243 * (Real.exp 8)⁻¹ < 1 / 5 := by
          have hinv : (Real.exp 8)⁻¹ < (1215 : ℝ)⁻¹ := inv_strictAnti₀ (by norm_num) he8
          nlinarith
        exact mul_lt_mul_of_pos_right hlt (Real.exp_pos (-1))
      exact lt_of_lt_of_le h243_lt (le_trans hE1_ge hE3_ge_E1)
    refine ⟨hd_all, hE1_lt, hE3_gt, ?_⟩
    set g : ℝ → ℝ := fun R => R ^ 5 * Real.exp (-R ^ 2) - E_gauss R
    have hg_cont : Continuous g := by
      dsimp [g]; exact ((continuous_id.pow 5).mul (Real.continuous_exp.comp (continuous_id.pow 2).neg)).sub hE_cont
    have hg1 : 0 < g 1 := by dsimp [g]; linarith
    have hg3 : g 3 < 0 := by dsimp [g]; linarith
    have hmem : (0 : ℝ) ∈ Set.Icc (g 3) (g 1) := ⟨le_of_lt hg3, le_of_lt hg1⟩
    obtain ⟨R_star, hR_mem, hR_zero⟩ := intermediate_value_Icc' (by norm_num : (1 : ℝ) ≤ 3) hg_cont.continuousOn hmem
    have hR_gt1 : 1 < R_star := lt_of_le_of_ne hR_mem.1 fun heq => by rw [← heq] at hR_zero; linarith
    have hR_lt3 : R_star < 3 := lt_of_le_of_ne hR_mem.2 fun heq => by rw [heq] at hR_zero; linarith
    have hEq : R_star ^ 5 * Real.exp (-R_star ^ 2) = E_gauss R_star := by dsimp [g] at hR_zero; linarith
    have hd0 : HasDerivAt (fun ρ => E_gauss ρ / ρ) 0 R_star := by
      have hd := (hd_all R_star (by linarith)).2
      refine hd.congr_deriv ?_; rw [hEq]; ring
    exact ⟨R_star, hR_gt1, hR_lt3, hEq, hd0⟩

/-- **Theorem 112 (`clock_harmonic_coincidence_and_synchronization_dilemma`, Multi-Scale Clock):**
Certifies the exact `ν`-independent multi-scale clock barrier and its honest `GS-7` carve-outs:
- **(a)** Exact `λ⁻²` parabolic scaling and Serrin-Galilean invariance of `ballEddyClock r u = r² / √A^var`,
  exact nested clock ratio `τ₂ / τ₁ = √(γ⁵ / ρ_E^var)`, exact `1/32` coincidence with M37 Thm 101(a)'s bare
  `ℓ = 2` harmonic exterior tide (`τ₂ = τ₁` identically on `U₀ + S *ᵥ y`), and geometric `4⁻ᵏ` dyadic Gate-A
  cascade acceleration;
- **(b)** Exact Two-Horn Synchronization Dilemma: Horn 1 pre-seeded daughter speedup (`ρ₀ > 1/32 ⇒ τ₂ < τ₁`,
  H4 exact ratio `(τ₂/τ₁)² = 125/1004`), and Horn 2 impulsive handoff power floor
  `P_focus ≥ (4/k)(1 - 2 ρ₀) + viscous tax` (`≥ 3.75` at `ρ₀ = 1/32, k = 1` vs. `1/16 = 0.0625` `ℓ = 2`
  geometric suppression — exact `60×` gap);
- **(c)** Mandatory `GS-7` carve-outs: **Counterexample #14a** (staged dormant passive-seed exponential
  activation crossing Gate A at `t_* = a⁻¹ ln(1/(2 ρ₀))`, `> 8` parent turnovers at `ρ₀ = 10⁻⁴`) and
  **Counterexample #14b** (exact continuous Leray self-similar peak-`A^var` balance `F_tot^comov = ν D`
  at `β_surf(R_*) = 1` plus IVT existence of `R_* ∈ (1, 3)` on the Gaussian swirl profile). -/
theorem clock_harmonic_coincidence_and_synchronization_dilemma :
    -- (a) Local eddy turnover clock scaling, exact 1/32 harmonic coincidence, & 4⁻ᵏ dyadic cascade
    (((∀ (R lam : ℝ) (u : Vec3 → Vec3), 0 < R → 0 < lam → Continuous u →
          let u_lam : Vec3 → Vec3 := fun x => lam • u (lam • x)
          ballEddyClock (R / lam) u_lam = lam⁻¹ ^ 2 * ballEddyClock R u ∧
          (∀ c : Vec3, ballEddyClock R (fun x => u x + c) = ballEddyClock R u)) ∧
        (∀ (r : ℝ) (u : Vec3 → Vec3), 0 < r → 0 < ballVarEnergy r u →
          ballEddyClock r u = (r ^ 2 * Real.sqrt r) / Real.sqrt (ballVarEnergy r u))) ∧
      ((∀ (r₁ r₂ E₁ E₂ : ℝ), 0 < r₁ → 0 < r₂ → 0 < E₁ → 0 < E₂ →
          let γ := r₂ / r₁
          let ρ_E := E₂ / E₁
          let τ₁ := r₁ ^ 2 / Real.sqrt (E₁ / r₁)
          let τ₂ := r₂ ^ 2 / Real.sqrt (E₂ / r₂)
          τ₂ / τ₁ = Real.sqrt (γ ^ 5 / ρ_E) ∧
          (τ₂ < τ₁ ↔ γ ^ 5 < ρ_E) ∧
          (r₂ = r₁ / 2 → (τ₂ < τ₁ ↔ (1 / 32 : ℝ) < ρ_E) ∧
            ((1 / 2 : ℝ) ≤ ρ_E → τ₂ / τ₁ ≤ 1 / 4))) ∧
        (∀ (r₁ γ : ℝ) (U₀ : Vec3) (S : Mat3), 0 < r₁ → 0 < γ → Sᵀ = S → 0 < hsNormSq S →
          let u_lin : Vec3 → Vec3 := fun y => U₀ + S *ᵥ y
          ballVarEnergy (γ * r₁) u_lin / ballVarEnergy r₁ u_lin = γ ^ 5 ∧
          ballEddyClock (γ * r₁) u_lin = ballEddyClock r₁ u_lin ∧
          ballVarEnergy (r₁ / 2) u_lin / ballVarEnergy r₁ u_lin = 1 / 32 ∧
          ballEddyClock (r₁ / 2) u_lin = ballEddyClock r₁ u_lin) ∧
        (∀ (k : ℕ) (r E : ℕ → ℝ),
          (∀ j, j ≤ k → 0 < r j ∧ 0 < E j) →
          (∀ j, j < k → r (j + 1) = r j / 2 ∧ E j / r j ≤ E (j + 1) / r (j + 1)) →
          r k ^ 2 / Real.sqrt (E k / r k) ≤ (1 / 4 : ℝ) ^ k * (r 0 ^ 2 / Real.sqrt (E 0 / r 0))))) ∧
    -- (b) Two-Horn Synchronization Dilemma & exact 60× quadrupole gap
    ((∀ (r₁ E₁ E₂ : ℝ), 0 < r₁ → 0 < E₁ → 0 < E₂ →
        let r₂ := r₁ / 2
        let ρ₀ := E₂ / E₁
        let τ₁ := r₁ ^ 2 / Real.sqrt (E₁ / r₁)
        let τ₂ := r₂ ^ 2 / Real.sqrt (E₂ / r₂)
        ((1 / 32 : ℝ) < ρ₀ → τ₂ = τ₁ / Real.sqrt (32 * ρ₀) ∧ τ₂ < τ₁) ∧
        (ρ₀ = 251 / 1000 → (τ₂ / τ₁) ^ 2 = 125 / 1004 ∧ (1 / 3 : ℝ) < τ₂ / τ₁ ∧ τ₂ / τ₁ < 1 / 2)) ∧
      ((∀ (r₁ E₁ E₂₀ E₂f Δt k ν intD intFlux : ℝ),
          0 < r₁ → 0 < E₁ → 0 < E₂₀ → 0 < E₂f → 0 < Δt → 0 < k → 0 ≤ ν → 0 ≤ intD →
          let r₂ := r₁ / 2
          let A₁ := E₁ / r₁
          let A₂f := E₂f / r₂
          let ρ₀ := E₂₀ / E₁
          let τ₁ := r₁ ^ 2 / Real.sqrt A₁
          let τ₂f := r₂ ^ 2 / Real.sqrt A₂f
          let P_focus := (intFlux / (r₂ * Δt)) / (A₁ / τ₁)
          A₁ ≤ A₂f →
          ρ₀ ≤ 1 / 2 →
          Δt ≤ k * τ₂f →
          (E₂f - E₂₀) + ν * intD ≤ intFlux →
          τ₂f ≤ (1 / 4 : ℝ) * τ₁ ∧
          Δt ≤ (k / 4) * τ₁ ∧
          (4 / k) * (1 - 2 * ρ₀) + (τ₁ / Δt) * (ν * intD / (r₂ * A₁)) ≤ P_focus ∧
          (ρ₀ = 1 / 32 → k = 1 → (15 / 4 : ℝ) ≤ P_focus)) ∧
        ((1 / 2 : ℝ) * Real.sqrt (1 / 2) * Real.sqrt ((1 / 32 : ℝ) * min 2 1) = 1 / 16 ∧
          (1 / 2 : ℝ) * Real.sqrt (1 / 2) * Real.sqrt ((1 / 2 : ℝ) * min 2 1) = 1 / 4 ∧
          ((15 / 4 : ℝ) / (1 / 16 : ℝ) = 60)))) ∧
    -- (c) Counterexamples CE #14a (staged dormant seed) & CE #14b (self-similar peak-A^var & Gaussian swirl R_*)
    ((∀ (E₁ ρ₀ a : ℝ), 0 < E₁ → 0 < ρ₀ → ρ₀ < 1 / 2 → 0 < a →
        let E₂ : ℝ → ℝ := fun t => ρ₀ * E₁ * Real.exp (a * t)
        let t_star := Real.log (1 / (2 * ρ₀)) / a
        0 < t_star ∧
        (∀ t : ℝ, HasDerivAt E₂ (a * E₂ t) t) ∧
        E₂ 0 / E₁ = ρ₀ ∧
        E₂ t_star / E₁ = 1 / 2 ∧
        (∀ t : ℝ, 0 ≤ t → t < t_star → E₂ t / E₁ < 1 / 2) ∧
        (ρ₀ = 1 / 10000 → 8 < Real.log (1 / (2 * ρ₀)))) ∧
      ((∀ (R_star E_prof S_prof sdot ν D F_tot : ℝ) (s : ℝ → ℝ) (t : ℝ),
          0 < R_star → 0 < E_prof → 0 < S_prof → 0 < s t →
          HasDerivAt s sdot t →
          let E_t : ℝ → ℝ := fun τ => s τ * E_prof
          let r_t : ℝ → ℝ := fun τ => R_star * s τ
          let F_shrink := (R_star * sdot) * S_prof
          HasDerivAt E_t (F_tot - ν * D + F_shrink) t →
          HasDerivAt E_t (sdot * E_prof) t ∧
          HasDerivAt r_t (R_star * sdot) t ∧
          HasDerivAt (fun τ => E_t τ / r_t τ) 0 t ∧
          (R_star * S_prof = E_prof → F_tot = ν * D ∧ (ν = 0 → F_tot = 0)) ∧
          (R_star * S_prof < E_prof → sdot < 0 → F_tot < ν * D)) ∧
        (let E_gauss : ℝ → ℝ := fun R => ∫ r in (0 : ℝ)..R, r ^ 4 * Real.exp (-r ^ 2)
         (∀ R : ℝ, 0 < R →
            HasDerivAt E_gauss (R ^ 4 * Real.exp (-R ^ 2)) R ∧
            HasDerivAt (fun ρ => E_gauss ρ / ρ) ((R ^ 5 * Real.exp (-R ^ 2) - E_gauss R) / R ^ 2) R) ∧
         E_gauss 1 < 1 ^ 5 * Real.exp (-(1 : ℝ) ^ 2) ∧
         3 ^ 5 * Real.exp (-(3 : ℝ) ^ 2) < E_gauss 3 ∧
         ∃ R_star : ℝ, 1 < R_star ∧ R_star < 3 ∧
           R_star ^ 5 * Real.exp (-R_star ^ 2) = E_gauss R_star ∧
           HasDerivAt (fun ρ => E_gauss ρ / ρ) 0 R_star))) :=
  ⟨thm112_part_a, thm112_part_b, thm112_part_c⟩

-- ============================================================================
-- Theorem 113: Smooth GS-2 Radial–Transverse Exchange (CE #15), Exact Cubic
-- Stagnation-Overpressure Rebound Law, & Analytical ν = 0 3D Euler Witness
-- ============================================================================

private lemma thm113_part_a :
    -- (a1) Counterexample #15: exact zero-work cancellation of radial pressure p̄(|y|) on 𝒦_rad
    (∀ (R : ℝ) (w : Vec3 → Vec3) (pbar' : ℝ → ℝ),
      0 < R → Continuous w → Continuous pbar' →
      (∀ ρ : ℝ, 0 < ρ → ρ ≤ R → sphereInt3D ρ (fun y => vecDot (w y) (ρ⁻¹ • y)) = 0) →
      -ballInt3D R (fun y => vecDot y (w y) * (Real.sqrt (vecSqNorm y) * pbar' (Real.sqrt (vecSqNorm y)))) = 0) ∧
    -- (a2) Exact smooth pointwise HasGrad3D 3D NS divergence law for 𝒦̇_rad = d/dt ½ ∫ (y·w)² dy
    (∀ (w0 w1 w2 : ℝ → ℝ → ℝ → ℝ) (A : Mat3) (dwt gp_eff lapW : Vec3) (ν x y z : ℝ),
      HasGrad3D w0 (A 0 0) (A 0 1) (A 0 2) x y z →
      HasGrad3D w1 (A 1 0) (A 1 1) (A 1 2) x y z →
      HasGrad3D w2 (A 2 0) (A 2 1) (A 2 2) x y z →
      A.trace = 0 →
      let yv : Vec3 := ![x, y, z]
      let wv : Vec3 := ![w0 x y z, w1 x y z, w2 x y z]
      let rdot : ℝ → ℝ → ℝ → ℝ := fun a b c => a * w0 a b c + b * w1 a b c + c * w2 a b c
      dwt + A *ᵥ wv + gp_eff = ν • lapW →
      ∃ d0 d1 d2 : ℝ,
        HasDerivAt (fun s => (1 / 2 : ℝ) * (rdot s y z) ^ 2 * w0 s y z) d0 x ∧
        HasDerivAt (fun s => (1 / 2 : ℝ) * (rdot x s z) ^ 2 * w1 x s z) d1 y ∧
        HasDerivAt (fun s => (1 / 2 : ℝ) * (rdot x y s) ^ 2 * w2 x y s) d2 z ∧
        vecDot yv wv * vecDot yv dwt =
          vecDot yv wv * vecSqNorm wv - (d0 + d1 + d2) -
            vecDot yv wv * vecDot yv gp_eff + ν * vecDot yv wv * vecDot yv lapW) ∧
    -- (a3) Exact Serrin extended-Galilean invariance of p_eff = p + ū̇ · y
    (∀ (p : Vec3 → ℝ) (ubar_dot ξ_ddot y : Vec3),
      let p_tilde : Vec3 → ℝ := fun z => p z + vecDot ξ_ddot z
      let ubar_dot_tilde : Vec3 := ubar_dot - ξ_ddot
      p_tilde y + vecDot ubar_dot_tilde y = p y + vecDot ubar_dot y) := by
  refine ⟨?_, ?_, ?_⟩
  · -- (a1) CE #15 zero radial-pressure work on 𝒦_rad
    intro R w pbar' hR _ _ hdiv
    suffices h0 : ballInt3D R (fun y => vecDot y (w y) *
        (Real.sqrt (vecSqNorm y) * pbar' (Real.sqrt (vecSqNorm y)))) = 0 by rw [h0, neg_zero]
    unfold ballInt3D
    have hρ : ∀ ρ ∈ Set.uIcc (0 : ℝ) R,
        (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          ρ ^ 2 * (vecDot (sphPoint ρ μ φ) (w (sphPoint ρ μ φ)) *
            (Real.sqrt (vecSqNorm (sphPoint ρ μ φ)) * pbar' (Real.sqrt (vecSqNorm (sphPoint ρ μ φ)))))) = 0 := by
      intro ρ hρ
      have hρ' : 0 ≤ ρ ∧ ρ ≤ R := by simpa [Set.uIcc_of_le (le_of_lt hR)] using hρ
      by_cases hρ0 : ρ = 0
      · subst hρ0; simp
      · have hρp : 0 < ρ := lt_of_le_of_ne hρ'.1 (Ne.symm hρ0)
        have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
            (∫ φ in (0 : ℝ)..(2 * Real.pi),
              ρ ^ 2 * (vecDot (sphPoint ρ μ φ) (w (sphPoint ρ μ φ)) *
                (Real.sqrt (vecSqNorm (sphPoint ρ μ φ)) * pbar' (Real.sqrt (vecSqNorm (sphPoint ρ μ φ)))))) =
            (ρ ^ 2 * pbar' ρ) * (∫ φ in (0 : ℝ)..(2 * Real.pi),
              ρ ^ 2 * vecDot (w (sphPoint ρ μ φ)) (ρ⁻¹ • sphPoint ρ μ φ)) := by
          intro μ hμ
          rw [← intervalIntegral.integral_const_mul]
          apply intervalIntegral.integral_congr; intro φ _
          dsimp only
          have hsn : Real.sqrt (vecSqNorm (sphPoint ρ μ φ)) = ρ := by
            rw [m39_sphPoint_sqNorm ρ hμ φ, Real.sqrt_sq hρ'.1]
          rw [hsn]
          simp only [m39_vecDot_expand, Pi.smul_apply, smul_eq_mul]
          field_simp [hρ0]
        rw [intervalIntegral.integral_congr hμ, intervalIntegral.integral_const_mul]
        change (ρ ^ 2 * pbar' ρ) * sphereInt3D ρ (fun y => vecDot (w y) (ρ⁻¹ • y)) = 0
        rw [hdiv ρ hρp hρ'.2, mul_zero]
    rw [intervalIntegral.integral_congr hρ, intervalIntegral.integral_zero]
  · -- (a2) Exact smooth pointwise HasGrad3D 3D NS divergence law for 𝒦̇_rad
    intro w0 w1 w2 A dwt gp_eff lapW ν x y z hw0 hw1 hw2 htr
    dsimp only
    intro hNS
    set rdot : ℝ → ℝ → ℝ → ℝ := fun a b c => a * w0 a b c + b * w1 a b c + c * w2 a b c
    have hr_dx : HasDerivAt (fun s => rdot s y z)
        (w0 x y z + x * A 0 0 + y * A 1 0 + z * A 2 0) x := by
      have hd := (((hasDerivAt_id x).mul hw0.1).add (hw1.1.const_mul y)).add (hw2.1.const_mul z)
      refine hd.congr_deriv ?_; simp only [id_eq]; ring
    have hr_dy : HasDerivAt (fun s => rdot x s z)
        (w1 x y z + x * A 0 1 + y * A 1 1 + z * A 2 1) y := by
      have hd := ((hw0.2.1.const_mul x).add ((hasDerivAt_id y).mul hw1.2.1)).add (hw2.2.1.const_mul z)
      refine hd.congr_deriv ?_; simp only [id_eq]; ring
    have hr_dz : HasDerivAt (fun s => rdot x y s)
        (w2 x y z + x * A 0 2 + y * A 1 2 + z * A 2 2) z := by
      have hd := ((hw0.2.2.const_mul x).add (hw1.2.2.const_mul y)).add ((hasDerivAt_id z).mul hw2.2.2)
      refine hd.congr_deriv ?_; simp only [id_eq]; ring
    have htr' : A 0 0 + A 1 1 + A 2 2 = 0 := by
      simpa [Matrix.trace, Matrix.diag, Fin.sum_univ_three] using htr
    have hNS0 := congr_fun hNS 0
    have hNS1 := congr_fun hNS 1
    have hNS2 := congr_fun hNS 2
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.mulVec, dotProduct, Fin.sum_univ_three,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
      at hNS0 hNS1 hNS2
    refine ⟨_, _, _, (((hr_dx.pow 2).const_mul (1 / 2 : ℝ)).mul hw0.1),
      (((hr_dy.pow 2).const_mul (1 / 2 : ℝ)).mul hw1.2.1),
      (((hr_dz.pow 2).const_mul (1 / 2 : ℝ)).mul hw2.2.2), ?_⟩
    simp only [m39_vecDot_expand, m39_vecSqNorm_expand, rdot, Pi.pow_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
    linear_combination (x * (x * w0 x y z + y * w1 x y z + z * w2 x y z)) * hNS0 +
      (y * (x * w0 x y z + y * w1 x y z + z * w2 x y z)) * hNS1 +
      (z * (x * w0 x y z + y * w1 x y z + z * w2 x y z)) * hNS2 +
      ((1 / 2 : ℝ) * (x * w0 x y z + y * w1 x y z + z * w2 x y z) ^ 2) * htr'
  · -- (a3) Exact Serrin invariance of p_eff = p + ū̇ · y
    intro p ubar_dot ξ_ddot y
    dsimp only
    simp only [m39_vecDot_expand, Pi.sub_apply]; ring

private lemma thm113_part_b :
    -- (b1) Exact smooth pointwise HasGrad3D 3D NS divergence law for 𝒞̇_rad = d/dt ⅓ ∫ (y·w)³ dy
    (∀ (w0 w1 w2 : ℝ → ℝ → ℝ → ℝ) (A : Mat3) (dwt gp_eff lapW : Vec3) (ν x y z : ℝ),
      HasGrad3D w0 (A 0 0) (A 0 1) (A 0 2) x y z →
      HasGrad3D w1 (A 1 0) (A 1 1) (A 1 2) x y z →
      HasGrad3D w2 (A 2 0) (A 2 1) (A 2 2) x y z →
      A.trace = 0 →
      let yv : Vec3 := ![x, y, z]
      let wv : Vec3 := ![w0 x y z, w1 x y z, w2 x y z]
      let rdot : ℝ → ℝ → ℝ → ℝ := fun a b c => a * w0 a b c + b * w1 a b c + c * w2 a b c
      dwt + A *ᵥ wv + gp_eff = ν • lapW →
      ∃ d0 d1 d2 : ℝ,
        HasDerivAt (fun s => (1 / 3 : ℝ) * (rdot s y z) ^ 3 * w0 s y z) d0 x ∧
        HasDerivAt (fun s => (1 / 3 : ℝ) * (rdot x s z) ^ 3 * w1 x s z) d1 y ∧
        HasDerivAt (fun s => (1 / 3 : ℝ) * (rdot x y s) ^ 3 * w2 x y s) d2 z ∧
        (vecDot yv wv) ^ 2 * vecDot yv dwt =
          (vecDot yv wv) ^ 2 * vecSqNorm wv - (d0 + d1 + d2) -
            (vecDot yv wv) ^ 2 * vecDot yv gp_eff + ν * (vecDot yv wv) ^ 2 * vecDot yv lapW) ∧
    -- (b2) Exact Gauss shell pairing & ν = 0 dual pressure-work sign law on 𝒞_rad
    (∀ (R : ℝ) (w : Vec3 → Vec3) (pbar' Q_int : ℝ → ℝ),
      0 < R → Continuous w → Continuous pbar' → Continuous Q_int →
      (∀ ρ : ℝ, 0 < ρ → ρ ≤ R → 4 * Real.pi * ρ ^ 2 * pbar' ρ = Q_int ρ) →
      let W_cent := ballInt3D R (fun y => (vecDot y (w y)) ^ 2 * vecSqNorm (w y))
      let W_radP := -ballInt3D R (fun y =>
        (vecDot y (w y)) ^ 2 * (Real.sqrt (vecSqNorm y) * pbar' (Real.sqrt (vecSqNorm y))))
      W_radP = -∫ ρ in (0 : ℝ)..R,
        (ρ / (4 * Real.pi)) * Q_int ρ * sphereInt3D ρ (fun y => (vecDot (w y) (ρ⁻¹ • y)) ^ 2) ∧
      0 ≤ W_cent ∧
      ((∀ ρ ∈ Set.Icc (0 : ℝ) R, Q_int ρ ≤ 0) → 0 ≤ W_radP ∧ 0 ≤ W_cent + W_radP) ∧
      ((∀ ρ ∈ Set.Icc (0 : ℝ) R, 0 ≤ Q_int ρ) → W_radP ≤ 0)) := by
  refine ⟨?_, ?_⟩
  · -- (b1) Pointwise HasGrad3D 3D NS divergence law for 𝒞̇_rad
    intro w0 w1 w2 A dwt gp_eff lapW ν x y z hw0 hw1 hw2 htr
    dsimp only
    intro hNS
    set rdot : ℝ → ℝ → ℝ → ℝ := fun a b c => a * w0 a b c + b * w1 a b c + c * w2 a b c
    have hr_dx : HasDerivAt (fun s => rdot s y z)
        (w0 x y z + x * A 0 0 + y * A 1 0 + z * A 2 0) x := by
      have hd := (((hasDerivAt_id x).mul hw0.1).add (hw1.1.const_mul y)).add (hw2.1.const_mul z)
      refine hd.congr_deriv ?_; simp only [id_eq]; ring
    have hr_dy : HasDerivAt (fun s => rdot x s z)
        (w1 x y z + x * A 0 1 + y * A 1 1 + z * A 2 1) y := by
      have hd := ((hw0.2.1.const_mul x).add ((hasDerivAt_id y).mul hw1.2.1)).add (hw2.2.1.const_mul z)
      refine hd.congr_deriv ?_; simp only [id_eq]; ring
    have hr_dz : HasDerivAt (fun s => rdot x y s)
        (w2 x y z + x * A 0 2 + y * A 1 2 + z * A 2 2) z := by
      have hd := ((hw0.2.2.const_mul x).add (hw1.2.2.const_mul y)).add ((hasDerivAt_id z).mul hw2.2.2)
      refine hd.congr_deriv ?_; simp only [id_eq]; ring
    have htr' : A 0 0 + A 1 1 + A 2 2 = 0 := by
      simpa [Matrix.trace, Matrix.diag, Fin.sum_univ_three] using htr
    have hNS0 := congr_fun hNS 0
    have hNS1 := congr_fun hNS 1
    have hNS2 := congr_fun hNS 2
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.mulVec, dotProduct, Fin.sum_univ_three,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
      at hNS0 hNS1 hNS2
    refine ⟨_, _, _, (((hr_dx.pow 3).const_mul (1 / 3 : ℝ)).mul hw0.1),
      (((hr_dy.pow 3).const_mul (1 / 3 : ℝ)).mul hw1.2.1),
      (((hr_dz.pow 3).const_mul (1 / 3 : ℝ)).mul hw2.2.2), ?_⟩
    simp only [m39_vecDot_expand, m39_vecSqNorm_expand, rdot, Pi.pow_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
    linear_combination (x * (x * w0 x y z + y * w1 x y z + z * w2 x y z) ^ 2) * hNS0 +
      (y * (x * w0 x y z + y * w1 x y z + z * w2 x y z) ^ 2) * hNS1 +
      (z * (x * w0 x y z + y * w1 x y z + z * w2 x y z) ^ 2) * hNS2 +
      ((1 / 3 : ℝ) * (x * w0 x y z + y * w1 x y z + z * w2 x y z) ^ 3) * htr'
  · -- (b2) Exact Gauss shell pairing & ν = 0 dual sign law
    intro R w pbar' Q_int hR _ _ _ hGauss
    dsimp only
    have hshell : ballInt3D R (fun y =>
        (vecDot y (w y)) ^ 2 * (Real.sqrt (vecSqNorm y) * pbar' (Real.sqrt (vecSqNorm y)))) =
        ∫ ρ in (0 : ℝ)..R,
          (ρ / (4 * Real.pi)) * Q_int ρ * sphereInt3D ρ (fun y => (vecDot (w y) (ρ⁻¹ • y)) ^ 2) := by
      unfold ballInt3D
      apply intervalIntegral.integral_congr; intro ρ hρ
      have hρ' : 0 ≤ ρ ∧ ρ ≤ R := by simpa [Set.uIcc_of_le (le_of_lt hR)] using hρ
      by_cases hρ0 : ρ = 0
      · subst hρ0; simp [sphereInt3D]
      · have hρp : 0 < ρ := lt_of_le_of_ne hρ'.1 (Ne.symm hρ0)
        have hG := hGauss ρ hρp hρ'.2
        have hcoef : ρ ^ 3 * pbar' ρ = (ρ / (4 * Real.pi)) * Q_int ρ := by
          rw [← hG]; field_simp [ne_of_gt Real.pi_pos]
        have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
            (∫ φ in (0 : ℝ)..(2 * Real.pi),
              ρ ^ 2 * ((vecDot (sphPoint ρ μ φ) (w (sphPoint ρ μ φ))) ^ 2 *
                (Real.sqrt (vecSqNorm (sphPoint ρ μ φ)) * pbar' (Real.sqrt (vecSqNorm (sphPoint ρ μ φ)))))) =
            ((ρ / (4 * Real.pi)) * Q_int ρ) * (∫ φ in (0 : ℝ)..(2 * Real.pi),
              ρ ^ 2 * (vecDot (w (sphPoint ρ μ φ)) (ρ⁻¹ • sphPoint ρ μ φ)) ^ 2) := by
          intro μ hμ
          rw [← intervalIntegral.integral_const_mul]
          apply intervalIntegral.integral_congr; intro φ _
          dsimp only
          have hsn : Real.sqrt (vecSqNorm (sphPoint ρ μ φ)) = ρ := by
            rw [m39_sphPoint_sqNorm ρ hμ φ, Real.sqrt_sq hρ'.1]
          rw [hsn, ← hcoef]
          simp only [m39_vecDot_expand, Pi.smul_apply, smul_eq_mul]
          field_simp [hρ0]
        dsimp only
        rw [intervalIntegral.integral_congr hμ, intervalIntegral.integral_const_mul]; rfl
    have hW_eq : -ballInt3D R (fun y =>
        (vecDot y (w y)) ^ 2 * (Real.sqrt (vecSqNorm y) * pbar' (Real.sqrt (vecSqNorm y)))) =
        -∫ ρ in (0 : ℝ)..R,
          (ρ / (4 * Real.pi)) * Q_int ρ * sphereInt3D ρ (fun y => (vecDot (w y) (ρ⁻¹ • y)) ^ 2) := by
      rw [hshell]
    have hcent_nn : 0 ≤ ballInt3D R (fun y => (vecDot y (w y)) ^ 2 * vecSqNorm (w y)) :=
      m39_ballInt3D_nonneg (le_of_lt hR) fun y =>
        mul_nonneg (sq_nonneg _) (by rw [m39_vecSqNorm_expand]; positivity)
    refine ⟨hW_eq, hcent_nn, fun hQle => ?_, fun hQge => ?_⟩
    · have hnonpos : ∫ ρ in (0 : ℝ)..R,
          (ρ / (4 * Real.pi)) * Q_int ρ * sphereInt3D ρ (fun y => (vecDot (w y) (ρ⁻¹ • y)) ^ 2) ≤ 0 := by
        have hnn : 0 ≤ ∫ ρ in (0 : ℝ)..R,
            -((ρ / (4 * Real.pi)) * Q_int ρ * sphereInt3D ρ (fun y => (vecDot (w y) (ρ⁻¹ • y)) ^ 2)) := by
          apply intervalIntegral.integral_nonneg (le_of_lt hR)
          intro ρ hρ
          have hSnn : 0 ≤ sphereInt3D ρ (fun y => (vecDot (w y) (ρ⁻¹ • y)) ^ 2) :=
            m39_sphereInt3D_nonneg ρ fun _ => sq_nonneg _
          have h1 : (ρ / (4 * Real.pi)) * Q_int ρ ≤ 0 :=
            mul_nonpos_of_nonneg_of_nonpos (div_nonneg hρ.1 (by positivity)) (hQle ρ hρ)
          have h2 : (ρ / (4 * Real.pi)) * Q_int ρ * sphereInt3D ρ (fun y => (vecDot (w y) (ρ⁻¹ • y)) ^ 2) ≤ 0 :=
            mul_nonpos_of_nonpos_of_nonneg h1 hSnn
          linarith
        rw [intervalIntegral.integral_neg] at hnn; linarith
      rw [hW_eq]; exact ⟨by linarith, by linarith⟩
    · have hnonneg : 0 ≤ ∫ ρ in (0 : ℝ)..R,
          (ρ / (4 * Real.pi)) * Q_int ρ * sphereInt3D ρ (fun y => (vecDot (w y) (ρ⁻¹ • y)) ^ 2) := by
        apply intervalIntegral.integral_nonneg (le_of_lt hR)
        intro ρ hρ
        have hSnn : 0 ≤ sphereInt3D ρ (fun y => (vecDot (w y) (ρ⁻¹ • y)) ^ 2) :=
          m39_sphereInt3D_nonneg ρ fun _ => sq_nonneg _
        exact mul_nonneg (mul_nonneg (div_nonneg hρ.1 (by positivity)) (hQge ρ hρ)) hSnn
      rw [hW_eq]; linarith

private lemma thm113_part_c :
    -- Exact ν = 0 3D inviscid Euler colliding-stagnation rebound witness
    (∀ (t x y z : ℝ),
      let w := eulerStagReboundVel
      let p := eulerStagReboundPress
      let A : Mat3 := Matrix.diagonal ![-(t - 1), -(t - 1), 2 * (t - 1)]
      let gp : Vec3 := ![(1 - (t - 1) ^ 2) * x, (1 - (t - 1) ^ 2) * y, (-2 - 4 * (t - 1) ^ 2) * z]
      let dwt : Vec3 := ![-x, -y, 2 * z]
      (∀ i : Fin 3, HasDerivAt (fun τ => w τ ![x, y, z] i) (dwt i) t) ∧
      HasGrad3D (fun a b c => w t ![a, b, c] 0) (A 0 0) (A 0 1) (A 0 2) x y z ∧
      HasGrad3D (fun a b c => w t ![a, b, c] 1) (A 1 0) (A 1 1) (A 1 2) x y z ∧
      HasGrad3D (fun a b c => w t ![a, b, c] 2) (A 2 0) (A 2 1) (A 2 2) x y z ∧
      HasGrad3D (fun a b c => p t ![a, b, c]) (gp 0) (gp 1) (gp 2) x y z ∧
      A.trace = 0 ∧
      dwt + A *ᵥ (w t ![x, y, z]) + gp = 0 ∧
      (1 - (t - 1) ^ 2) + (1 - (t - 1) ^ 2) + (-2 - 4 * (t - 1) ^ 2) = 2 * invQ A ∧
      2 * invQ A = -6 * (t - 1) ^ 2) ∧
    (∀ t : ℝ,
      ballMeanVel 1 (eulerStagReboundVel t) = 0 ∧
      ballVarEnergy 1 (eulerStagReboundVel t) = (4 * Real.pi / 5) * (t - 1) ^ 2 ∧
      (t ≠ 1 → virialSigmaRad 1 (eulerStagReboundVel t) = 2 ∧
        virialBetaSurf 1 (eulerStagReboundVel t) = 5) ∧
      ballInt3D 1 (eulerStagReboundPress t) / (4 * Real.pi / 3) -
        sphereInt3D 1 (eulerStagReboundPress t) / (4 * Real.pi) = (2 / 5 : ℝ) * (t - 1) ^ 2 ∧
      sphereComovAdvFlux 1 (eulerStagReboundVel t) = -(8 * Real.pi / 5) * (t - 1) ^ 3 ∧
      sphereComovPoyntingFlux 1 (eulerStagReboundPress t) (eulerStagReboundVel t) =
        (8 * Real.pi / 5) * (t - 1) + (8 * Real.pi / 5) * (t - 1) ^ 3 ∧
      HasDerivAt (fun τ => ballVarEnergy 1 (eulerStagReboundVel τ))
        (sphereComovAdvFlux 1 (eulerStagReboundVel t) +
          sphereComovPoyntingFlux 1 (eulerStagReboundPress t) (eulerStagReboundVel t)) t ∧
      ballCubicRadMoment 1 (eulerStagReboundVel t) = (64 * Real.pi / 945) * (t - 1) ^ 3 ∧
      HasDerivAt (fun τ => ballCubicRadMoment 1 (eulerStagReboundVel τ))
        ((64 * Real.pi / 315) * (t - 1) ^ 2) t) ∧
    (ballCubicRadMoment 1 (eulerStagReboundVel 0) < 0 ∧
      0 < ballCubicRadMoment 1 (eulerStagReboundVel 2) ∧
      0 < sphereComovAdvFlux 1 (eulerStagReboundVel 0) ∧
      sphereComovAdvFlux 1 (eulerStagReboundVel 2) < 0 ∧
      0 < ballInt3D 1 (eulerStagReboundPress 0) / (4 * Real.pi / 3) -
        sphereInt3D 1 (eulerStagReboundPress 0) / (4 * Real.pi)) := by
  have hrel : ∀ t y, eulerStagReboundVel t y = (1 - t) • bklHarmAxisymVel y := fun t y => by
    ext i; fin_cases i <;> simp [eulerStagReboundVel, bklHarmAxisymVel] <;> ring
  obtain ⟨_, _, _, _, hmean_h, _, hEh, _, _, hSh, hSrad_h, hFadv_h, _, _⟩ := m39_bkl_ce18_props
  have hbulk : ∀ t : ℝ,
      ballMeanVel 1 (eulerStagReboundVel t) = 0 ∧
      ballVarEnergy 1 (eulerStagReboundVel t) = (4 * Real.pi / 5) * (t - 1) ^ 2 ∧
      (t ≠ 1 → virialSigmaRad 1 (eulerStagReboundVel t) = 2 ∧
        virialBetaSurf 1 (eulerStagReboundVel t) = 5) ∧
      ballInt3D 1 (eulerStagReboundPress t) / (4 * Real.pi / 3) -
        sphereInt3D 1 (eulerStagReboundPress t) / (4 * Real.pi) = (2 / 5 : ℝ) * (t - 1) ^ 2 ∧
      sphereComovAdvFlux 1 (eulerStagReboundVel t) = -(8 * Real.pi / 5) * (t - 1) ^ 3 ∧
      sphereComovPoyntingFlux 1 (eulerStagReboundPress t) (eulerStagReboundVel t) =
        (8 * Real.pi / 5) * (t - 1) + (8 * Real.pi / 5) * (t - 1) ^ 3 ∧
      HasDerivAt (fun τ => ballVarEnergy 1 (eulerStagReboundVel τ))
        (sphereComovAdvFlux 1 (eulerStagReboundVel t) +
          sphereComovPoyntingFlux 1 (eulerStagReboundPress t) (eulerStagReboundVel t)) t ∧
      ballCubicRadMoment 1 (eulerStagReboundVel t) = (64 * Real.pi / 945) * (t - 1) ^ 3 ∧
      HasDerivAt (fun τ => ballCubicRadMoment 1 (eulerStagReboundVel τ))
        ((64 * Real.pi / 315) * (t - 1) ^ 2) t := by
    intro t
    have hmean : ballMeanVel 1 (eulerStagReboundVel t) = 0 := by
      ext i
      change (3 / (4 * Real.pi * 1 ^ 3)) * ballInt3D 1 (fun y => eulerStagReboundVel t y i) = 0
      have h1 : (fun y => eulerStagReboundVel t y i) = fun y => (1 - t) * bklHarmAxisymVel y i := by
        funext y; rw [hrel]; simp
      rw [h1, m39_ballInt3D_const_mul]
      have hm := congr_fun hmean_h i
      simp only [ballMeanVel, Pi.zero_apply] at hm
      have hb0 : ballInt3D 1 (fun y => bklHarmAxisymVel y i) = 0 :=
        (mul_eq_zero.mp hm).resolve_left (by positivity)
      rw [hb0]; ring
    have hE : ballVarEnergy 1 (eulerStagReboundVel t) = (4 * Real.pi / 5) * (t - 1) ^ 2 := by
      unfold ballVarEnergy ballKineticEnergy; rw [hmean]
      have h1 : (fun y => vecSqNorm (eulerStagReboundVel t y - 0)) =
          fun y => (t - 1) ^ 2 * vecSqNorm (bklHarmAxisymVel y) := by
        funext y; rw [sub_zero, hrel]
        simp only [m39_vecSqNorm_expand, Pi.smul_apply, smul_eq_mul]; ring
      rw [h1, m39_ballInt3D_const_mul]
      have hh : ballInt3D 1 (fun y => vecSqNorm (bklHarmAxisymVel y)) = 8 * Real.pi / 5 := by
        have h2 : ballVarEnergy 1 bklHarmAxisymVel = (1 / 2 : ℝ) * ballInt3D 1 (fun y => vecSqNorm (bklHarmAxisymVel y)) := by
          unfold ballVarEnergy ballKineticEnergy; rw [hmean_h]; congr 2; funext x; dsimp only; rw [sub_zero]
        linarith
      rw [hh]; ring
    have hvir : t ≠ 1 → virialSigmaRad 1 (eulerStagReboundVel t) = 2 ∧
        virialBetaSurf 1 (eulerStagReboundVel t) = 5 := fun hne => by
      have ht2 : (t - 1) ^ 2 ≠ 0 := pow_ne_zero 2 (sub_ne_zero.mpr hne)
      have hS : sphereInt3D 1 (fun y => vecSqNorm (eulerStagReboundVel t y - 0)) =
          (t - 1) ^ 2 * (8 * Real.pi) := by
        have h1 : (fun y => vecSqNorm (eulerStagReboundVel t y - 0)) =
            fun y => (t - 1) ^ 2 * vecSqNorm (bklHarmAxisymVel y) := by
          funext y; rw [sub_zero, hrel]
          simp only [m39_vecSqNorm_expand, Pi.smul_apply, smul_eq_mul]; ring
        rw [h1, m39_sphereInt3D_const_mul, hSh]
      have hSr : sphereInt3D 1 (fun y => (vecDot (eulerStagReboundVel t y - 0) ((1 : ℝ)⁻¹ • y)) ^ 2) =
          (t - 1) ^ 2 * (16 * Real.pi / 5) := by
        have h1 : (fun y => (vecDot (eulerStagReboundVel t y - 0) ((1 : ℝ)⁻¹ • y)) ^ 2) =
            fun y => (t - 1) ^ 2 * (vecDot (bklHarmAxisymVel y) y) ^ 2 := by
          funext y; rw [sub_zero, inv_one, one_smul, hrel]
          simp only [m39_vecDot_expand, Pi.smul_apply, smul_eq_mul]; ring
        rw [h1, m39_sphereInt3D_const_mul, hSrad_h]
      refine ⟨?_, ?_⟩
      · unfold virialSigmaRad; rw [hmean, hE, hSr]; field_simp [ht2, ne_of_gt Real.pi_pos]; ring
      · unfold virialBetaSurf; rw [hmean, hE, hS]; field_simp [ht2, ne_of_gt Real.pi_pos]; ring
    have hp_sph : ∀ ρ : ℝ,
        (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          eulerStagReboundPress t (sphPoint ρ μ φ)) = -4 * Real.pi * (t - 1) ^ 2 * ρ ^ 2 := by
      intro ρ
      have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
          (∫ φ in (0 : ℝ)..(2 * Real.pi), eulerStagReboundPress t (sphPoint ρ μ φ)) =
          (-Real.pi * ρ ^ 2) * (3 * μ ^ 2 - 1) + (-Real.pi * (t - 1) ^ 2 * ρ ^ 2) * (1 + 3 * μ ^ 2) := by
        intro μ hμ
        have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
        have hs2 : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith)
        have hpt : ∀ φ : ℝ, eulerStagReboundPress t (sphPoint ρ μ φ) =
            (-(1 / 2 : ℝ) * ρ ^ 2) * (3 * μ ^ 2 - 1) + (-(1 / 2 : ℝ) * (t - 1) ^ 2 * ρ ^ 2) * (1 + 3 * μ ^ 2) := by
          intro φ; unfold eulerStagReboundPress
          simp only [sphPoint, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
            Matrix.head_cons, Matrix.tail_cons]
          linear_combination ((1 / 2 : ℝ) * (1 - (t - 1) ^ 2) * ρ ^ 2 * Real.sqrt (1 - μ ^ 2) ^ 2) *
            Real.sin_sq_add_cos_sq φ + ((1 / 2 : ℝ) * (1 - (t - 1) ^ 2) * ρ ^ 2) * hs2
        simp_rw [hpt, intervalIntegral.integral_const, smul_eq_mul]; ring
      rw [intervalIntegral.integral_congr hμ,
        intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
        intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_const_mul, intervalIntegral.integral_const, smul_eq_mul,
        m39_int_mu_even 1]
      norm_num; ring
    have hp_jump : ballInt3D 1 (eulerStagReboundPress t) / (4 * Real.pi / 3) -
        sphereInt3D 1 (eulerStagReboundPress t) / (4 * Real.pi) = (2 / 5 : ℝ) * (t - 1) ^ 2 := by
      have hSp : sphereInt3D 1 (eulerStagReboundPress t) = -4 * Real.pi * (t - 1) ^ 2 := by
        unfold sphereInt3D; simp only [one_pow, one_mul]; rw [hp_sph 1]; ring
      have hBp : ballInt3D 1 (eulerStagReboundPress t) = -(4 * Real.pi / 5) * (t - 1) ^ 2 := by
        unfold ballInt3D
        have hρ : ∀ ρ ∈ Set.uIcc (0 : ℝ) 1,
            (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
              ρ ^ 2 * eulerStagReboundPress t (sphPoint ρ μ φ)) =
            (-4 * Real.pi * (t - 1) ^ 2) * ρ ^ 4 := by
          intro ρ _
          simp_rw [intervalIntegral.integral_const_mul, hp_sph ρ]; ring
        rw [intervalIntegral.integral_congr hρ, intervalIntegral.integral_const_mul, m39_int_pow_zero_r 1 4]
        norm_num; ring
      rw [hBp, hSp]; field_simp [ne_of_gt Real.pi_pos]; ring
    have hFadv : sphereComovAdvFlux 1 (eulerStagReboundVel t) = -(8 * Real.pi / 5) * (t - 1) ^ 3 := by
      have heq : sphereComovAdvFlux 1 (eulerStagReboundVel t) =
          (1 - t) ^ 3 * sphereComovAdvFlux 1 bklHarmAxisymVel := by
        unfold sphereComovAdvFlux sphereAdvFlux; rw [hmean, hmean_h]
        have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
            (∫ φ in (0 : ℝ)..(2 * Real.pi),
              (1 : ℝ) ^ 2 * ((1 / 2 : ℝ) * vecSqNorm (eulerStagReboundVel t (sphPoint 1 μ φ) - 0) *
                vecDot (eulerStagReboundVel t (sphPoint 1 μ φ) - 0) (sphUnitVec μ φ))) =
            (1 - t) ^ 3 * ∫ φ in (0 : ℝ)..(2 * Real.pi),
              (1 : ℝ) ^ 2 * ((1 / 2 : ℝ) * vecSqNorm (bklHarmAxisymVel (sphPoint 1 μ φ) - 0) *
                vecDot (bklHarmAxisymVel (sphPoint 1 μ φ) - 0) (sphUnitVec μ φ)) := by
          intro μ _; rw [← intervalIntegral.integral_const_mul]
          apply intervalIntegral.integral_congr; intro φ _
          dsimp only
          rw [sub_zero, sub_zero, hrel]
          simp only [m39_vecSqNorm_expand, m39_vecDot_expand, Pi.smul_apply, smul_eq_mul]; ring
        rw [intervalIntegral.integral_congr hμ, intervalIntegral.integral_const_mul]; ring
      rw [heq, hFadv_h]; ring
    have hFp : sphereComovPoyntingFlux 1 (eulerStagReboundPress t) (eulerStagReboundVel t) =
        (8 * Real.pi / 5) * (t - 1) + (8 * Real.pi / 5) * (t - 1) ^ 3 := by
      unfold sphereComovPoyntingFlux spherePoyntingFlux; rw [hmean]
      have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
          (∫ φ in (0 : ℝ)..(2 * Real.pi),
            (1 : ℝ) ^ 2 * (eulerStagReboundPress t (sphPoint 1 μ φ) *
              vecDot (eulerStagReboundVel t (sphPoint 1 μ φ) - 0) (sphUnitVec μ φ))) =
          (-Real.pi * (t - 1)) * (1 - 6 * μ ^ 2 + 9 * μ ^ 4) +
          (-Real.pi * (t - 1) ^ 3) * (9 * μ ^ 4 - 1) := by
        intro μ hμ
        have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
        have hs2 : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith)
        have hpt : ∀ φ : ℝ,
            (1 : ℝ) ^ 2 * (eulerStagReboundPress t (sphPoint 1 μ φ) *
              vecDot (eulerStagReboundVel t (sphPoint 1 μ φ) - 0) (sphUnitVec μ φ)) =
            (-(1 / 2 : ℝ) * (t - 1)) * (1 - 6 * μ ^ 2 + 9 * μ ^ 4) +
            (-(1 / 2 : ℝ) * (t - 1) ^ 3) * (9 * μ ^ 4 - 1) := by
          intro φ
          have hp_val : eulerStagReboundPress t (sphPoint 1 μ φ) =
              -(1 / 2 : ℝ) * (3 * μ ^ 2 - 1) - (1 / 2 : ℝ) * (t - 1) ^ 2 * (1 + 3 * μ ^ 2) := by
            unfold eulerStagReboundPress
            simp only [sphPoint, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
              Matrix.head_cons, Matrix.tail_cons]
            linear_combination ((1 / 2 : ℝ) * (1 - (t - 1) ^ 2) * Real.sqrt (1 - μ ^ 2) ^ 2) *
              Real.sin_sq_add_cos_sq φ + ((1 / 2 : ℝ) * (1 - (t - 1) ^ 2)) * hs2
          have hdot : vecDot (eulerStagReboundVel t (sphPoint 1 μ φ) - 0) (sphUnitVec μ φ) =
              (t - 1) * (3 * μ ^ 2 - 1) := by
            rw [sub_zero, m39_vecDot_expand]
            simp only [eulerStagReboundVel, Pi.smul_apply, smul_eq_mul, sphPoint, sphUnitVec,
              Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
            linear_combination (-(t - 1) * Real.sqrt (1 - μ ^ 2) ^ 2) * Real.sin_sq_add_cos_sq φ +
              (-(t - 1)) * hs2
          rw [hp_val, hdot]; ring
        simp_rw [hpt, intervalIntegral.integral_const, smul_eq_mul]; ring
      rw [intervalIntegral.integral_congr hμ,
        intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
        intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_const, smul_eq_mul,
        intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
        m39_int_mu_even 1, m39_int_mu_even 2]
      norm_num; ring
    have hCrad : ballCubicRadMoment 1 (eulerStagReboundVel t) = (64 * Real.pi / 945) * (t - 1) ^ 3 := by
      unfold ballCubicRadMoment ballInt3D; rw [hmean]
      have hρ : ∀ ρ ∈ Set.uIcc (0 : ℝ) 1,
          (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
            ρ ^ 2 * (vecDot (sphPoint ρ μ φ) (eulerStagReboundVel t (sphPoint ρ μ φ) - 0)) ^ 3) =
          (64 * Real.pi / 35) * (t - 1) ^ 3 * ρ ^ 8 := by
        intro ρ _
        have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
            (∫ φ in (0 : ℝ)..(2 * Real.pi),
              ρ ^ 2 * (vecDot (sphPoint ρ μ φ) (eulerStagReboundVel t (sphPoint ρ μ φ) - 0)) ^ 3) =
            (2 * Real.pi * (t - 1) ^ 3 * ρ ^ 8) * (27 * μ ^ 6 - 27 * μ ^ 4 + 9 * μ ^ 2 - 1) := by
          intro μ hμ
          have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
          have hs2 : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith)
          have hpt : ∀ φ : ℝ,
              ρ ^ 2 * (vecDot (sphPoint ρ μ φ) (eulerStagReboundVel t (sphPoint ρ μ φ) - 0)) ^ 3 =
              ((t - 1) ^ 3 * ρ ^ 8) * (27 * μ ^ 6 - 27 * μ ^ 4 + 9 * μ ^ 2 - 1) := by
            intro φ
            have hdot : vecDot (sphPoint ρ μ φ) (eulerStagReboundVel t (sphPoint ρ μ φ) - 0) =
                (t - 1) * ρ ^ 2 * (3 * μ ^ 2 - 1) := by
              rw [sub_zero, m39_vecDot_expand]
              simp only [eulerStagReboundVel, Pi.smul_apply, smul_eq_mul, sphPoint,
                Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
              linear_combination (-(t - 1) * ρ ^ 2 * Real.sqrt (1 - μ ^ 2) ^ 2) *
                Real.sin_sq_add_cos_sq φ + (-(t - 1) * ρ ^ 2) * hs2
            rw [hdot]; ring
          simp_rw [hpt, intervalIntegral.integral_const, smul_eq_mul]; ring
        rw [intervalIntegral.integral_congr hμ, intervalIntegral.integral_const_mul,
          intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
            (Continuous.intervalIntegrable (by fun_prop) _ _),
          intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
            (Continuous.intervalIntegrable (by fun_prop) _ _),
          intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
            (Continuous.intervalIntegrable (by fun_prop) _ _),
          intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
          intervalIntegral.integral_const_mul, intervalIntegral.integral_const, smul_eq_mul,
          m39_int_mu_even 1, m39_int_mu_even 2, m39_int_mu_even 3]
        norm_num; ring
      rw [intervalIntegral.integral_congr hρ, intervalIntegral.integral_const_mul, m39_int_pow_zero_r 1 8]
      norm_num; ring
    have hdE : HasDerivAt (fun τ => ballVarEnergy 1 (eulerStagReboundVel τ))
        (sphereComovAdvFlux 1 (eulerStagReboundVel t) +
          sphereComovPoyntingFlux 1 (eulerStagReboundPress t) (eulerStagReboundVel t)) t := by
      have hfn : (fun τ => ballVarEnergy 1 (eulerStagReboundVel τ)) =
          fun τ => (4 * Real.pi / 5) * (τ - 1) ^ 2 := by
        funext τ
        unfold ballVarEnergy ballKineticEnergy
        have hmt : ballMeanVel 1 (eulerStagReboundVel τ) = 0 := by
          ext i
          change (3 / (4 * Real.pi * 1 ^ 3)) * ballInt3D 1 (fun y => eulerStagReboundVel τ y i) = 0
          have h1 : (fun y => eulerStagReboundVel τ y i) = fun y => (1 - τ) * bklHarmAxisymVel y i := by
            funext y; rw [hrel]; simp
          rw [h1, m39_ballInt3D_const_mul]
          have hm := congr_fun hmean_h i; simp only [ballMeanVel, Pi.zero_apply] at hm
          rw [(mul_eq_zero.mp hm).resolve_left (by positivity)]; ring
        rw [hmt]
        have h1 : (fun y => vecSqNorm (eulerStagReboundVel τ y - 0)) =
            fun y => (τ - 1) ^ 2 * vecSqNorm (bklHarmAxisymVel y) := by
          funext y; rw [sub_zero, hrel]
          simp only [m39_vecSqNorm_expand, Pi.smul_apply, smul_eq_mul]; ring
        rw [h1, m39_ballInt3D_const_mul]
        have hh : ballInt3D 1 (fun y => vecSqNorm (bklHarmAxisymVel y)) = 8 * Real.pi / 5 := by
          have h2 : ballVarEnergy 1 bklHarmAxisymVel = (1 / 2 : ℝ) * ballInt3D 1 (fun y => vecSqNorm (bklHarmAxisymVel y)) := by
            unfold ballVarEnergy ballKineticEnergy; rw [hmean_h]; congr 2; funext x; dsimp only; rw [sub_zero]
          linarith
        rw [hh]; ring
      rw [hfn, hFadv, hFp]
      have hd := (((hasDerivAt_id t).sub_const 1).pow 2).const_mul (4 * Real.pi / 5)
      refine hd.congr_deriv ?_; simp only [id_eq]; ring
    have hdC : HasDerivAt (fun τ => ballCubicRadMoment 1 (eulerStagReboundVel τ))
        ((64 * Real.pi / 315) * (t - 1) ^ 2) t := by
      have hfn : (fun τ => ballCubicRadMoment 1 (eulerStagReboundVel τ)) =
          fun τ => (64 * Real.pi / 945) * (τ - 1) ^ 3 := by
        funext τ
        have hmt : ballMeanVel 1 (eulerStagReboundVel τ) = 0 := by
          ext i
          change (3 / (4 * Real.pi * 1 ^ 3)) * ballInt3D 1 (fun y => eulerStagReboundVel τ y i) = 0
          have h1 : (fun y => eulerStagReboundVel τ y i) = fun y => (1 - τ) * bklHarmAxisymVel y i := by
            funext y; rw [hrel]; simp
          rw [h1, m39_ballInt3D_const_mul]
          have hm := congr_fun hmean_h i; simp only [ballMeanVel, Pi.zero_apply] at hm
          rw [(mul_eq_zero.mp hm).resolve_left (by positivity)]; ring
        unfold ballCubicRadMoment ballInt3D; rw [hmt]
        have hscale : ∀ ρ μ φ, ρ ^ 2 * (vecDot (sphPoint ρ μ φ) (eulerStagReboundVel τ (sphPoint ρ μ φ) - 0)) ^ 3 =
            (τ - 1) ^ 3 * (ρ ^ 2 * (vecDot (sphPoint ρ μ φ) (eulerStagReboundVel 2 (sphPoint ρ μ φ) - 0)) ^ 3) := by
          intro ρ μ φ; simp only [sub_zero, eulerStagReboundVel, m39_vecDot_expand, Pi.smul_apply, smul_eq_mul]; ring
        have hρ : ∀ ρ ∈ Set.uIcc (0 : ℝ) 1,
            (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
              ρ ^ 2 * (vecDot (sphPoint ρ μ φ) (eulerStagReboundVel τ (sphPoint ρ μ φ) - 0)) ^ 3) =
            (64 * Real.pi / 35) * (τ - 1) ^ 3 * ρ ^ 8 := by
          intro ρ _
          have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
              (∫ φ in (0 : ℝ)..(2 * Real.pi),
                ρ ^ 2 * (vecDot (sphPoint ρ μ φ) (eulerStagReboundVel τ (sphPoint ρ μ φ) - 0)) ^ 3) =
              (2 * Real.pi * (τ - 1) ^ 3 * ρ ^ 8) * (27 * μ ^ 6 - 27 * μ ^ 4 + 9 * μ ^ 2 - 1) := by
            intro μ hμ
            have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
            have hs2 : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith)
            have hpt : ∀ φ : ℝ,
                ρ ^ 2 * (vecDot (sphPoint ρ μ φ) (eulerStagReboundVel τ (sphPoint ρ μ φ) - 0)) ^ 3 =
                ((τ - 1) ^ 3 * ρ ^ 8) * (27 * μ ^ 6 - 27 * μ ^ 4 + 9 * μ ^ 2 - 1) := by
              intro φ
              rw [hscale]
              have hdot : vecDot (sphPoint ρ μ φ) (eulerStagReboundVel 2 (sphPoint ρ μ φ) - 0) =
                  ρ ^ 2 * (3 * μ ^ 2 - 1) := by
                rw [sub_zero, m39_vecDot_expand]
                simp only [eulerStagReboundVel, Pi.smul_apply, smul_eq_mul, sphPoint,
                  Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
                linear_combination (-ρ ^ 2 * Real.sqrt (1 - μ ^ 2) ^ 2) * Real.sin_sq_add_cos_sq φ + (-ρ ^ 2) * hs2
              rw [hdot]; ring
            simp_rw [hpt, intervalIntegral.integral_const, smul_eq_mul]; ring
          rw [intervalIntegral.integral_congr hμ, intervalIntegral.integral_const_mul,
            intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
              (Continuous.intervalIntegrable (by fun_prop) _ _),
            intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
              (Continuous.intervalIntegrable (by fun_prop) _ _),
            intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
              (Continuous.intervalIntegrable (by fun_prop) _ _),
            intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
            intervalIntegral.integral_const_mul, intervalIntegral.integral_const, smul_eq_mul,
            m39_int_mu_even 1, m39_int_mu_even 2, m39_int_mu_even 3]
          norm_num; ring
        rw [intervalIntegral.integral_congr hρ, intervalIntegral.integral_const_mul, m39_int_pow_zero_r 1 8]
        norm_num; ring
      rw [hfn]
      have hd := (((hasDerivAt_id t).sub_const 1).pow 3).const_mul (64 * Real.pi / 945)
      refine hd.congr_deriv ?_; simp only [id_eq]; ring
    exact ⟨hmean, hE, hvir, hp_jump, hFadv, hFp, hdE, hCrad, hdC⟩
  refine ⟨?_, hbulk, ?_⟩
  · -- Exact ν = 0 3D Euler PDE + Δp = 2Q = -6(t - 1)²
    intro t x y z
    dsimp only
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro i; fin_cases i
      · change HasDerivAt (fun τ => (τ - 1) * (-x)) (-x) t
        refine (((hasDerivAt_id t).sub_const 1).mul_const (-x)).congr_deriv ?_; ring
      · change HasDerivAt (fun τ => (τ - 1) * (-y)) (-y) t
        refine (((hasDerivAt_id t).sub_const 1).mul_const (-y)).congr_deriv ?_; ring
      · change HasDerivAt (fun τ => (τ - 1) * (2 * z)) (2 * z) t
        refine (((hasDerivAt_id t).sub_const 1).mul_const (2 * z)).congr_deriv ?_; ring
    · refine ⟨?_, ?_, ?_⟩
      · change HasDerivAt (fun s => (t - 1) * (-s)) (-(t - 1)) x
        refine (((hasDerivAt_id x).neg).const_mul (t - 1)).congr_deriv ?_; ring
      · change HasDerivAt (fun _ => (t - 1) * (-x)) 0 y; exact hasDerivAt_const y _
      · change HasDerivAt (fun _ => (t - 1) * (-x)) 0 z; exact hasDerivAt_const z _
    · refine ⟨?_, ?_, ?_⟩
      · change HasDerivAt (fun _ => (t - 1) * (-y)) 0 x; exact hasDerivAt_const x _
      · change HasDerivAt (fun s => (t - 1) * (-s)) (-(t - 1)) y
        refine (((hasDerivAt_id y).neg).const_mul (t - 1)).congr_deriv ?_; ring
      · change HasDerivAt (fun _ => (t - 1) * (-y)) 0 z; exact hasDerivAt_const z _
    · refine ⟨?_, ?_, ?_⟩
      · change HasDerivAt (fun _ => (t - 1) * (2 * z)) 0 x; exact hasDerivAt_const x _
      · change HasDerivAt (fun _ => (t - 1) * (2 * z)) 0 y; exact hasDerivAt_const y _
      · change HasDerivAt (fun s => (t - 1) * (2 * s)) (2 * (t - 1)) z
        refine (((hasDerivAt_id z).const_mul 2).const_mul (t - 1)).congr_deriv ?_; ring
    · refine ⟨?_, ?_, ?_⟩
      · have hd : HasDerivAt (fun s => -(1 / 2 : ℝ) * (2 * z ^ 2 - s ^ 2 - y ^ 2) -
            (1 / 2 : ℝ) * (t - 1) ^ 2 * (s ^ 2 + y ^ 2 + 4 * z ^ 2)) ((1 - (t - 1) ^ 2) * x) x := by
          have h1 := ((((hasDerivAt_const x (2 * z ^ 2)).sub ((hasDerivAt_id x).pow 2)).sub_const (y ^ 2)).const_mul (-(1 / 2 : ℝ))).sub
            (((((hasDerivAt_id x).pow 2).add_const (y ^ 2)).add_const (4 * z ^ 2)).const_mul ((1 / 2 : ℝ) * (t - 1) ^ 2))
          refine (h1.congr_of_eventuallyEq (Filter.Eventually.of_forall fun s => by
            simp only [Pi.sub_apply, Pi.pow_apply, id_eq])).congr_deriv ?_; simp; ring
        simpa [eulerStagReboundPress] using hd
      · have hd : HasDerivAt (fun s => -(1 / 2 : ℝ) * (2 * z ^ 2 - x ^ 2 - s ^ 2) -
            (1 / 2 : ℝ) * (t - 1) ^ 2 * (x ^ 2 + s ^ 2 + 4 * z ^ 2)) ((1 - (t - 1) ^ 2) * y) y := by
          have h1 := (((hasDerivAt_const y (2 * z ^ 2 - x ^ 2)).sub ((hasDerivAt_id y).pow 2)).const_mul (-(1 / 2 : ℝ))).sub
            ((((hasDerivAt_const y (x ^ 2)).add ((hasDerivAt_id y).pow 2)).add_const (4 * z ^ 2)).const_mul ((1 / 2 : ℝ) * (t - 1) ^ 2))
          refine (h1.congr_of_eventuallyEq (Filter.Eventually.of_forall fun s => by
            simp only [Pi.sub_apply, Pi.add_apply, Pi.pow_apply, id_eq])).congr_deriv ?_; simp; ring
        simpa [eulerStagReboundPress] using hd
      · have hd : HasDerivAt (fun s => -(1 / 2 : ℝ) * (2 * s ^ 2 - x ^ 2 - y ^ 2) -
            (1 / 2 : ℝ) * (t - 1) ^ 2 * (x ^ 2 + y ^ 2 + 4 * s ^ 2)) ((-2 - 4 * (t - 1) ^ 2) * z) z := by
          have h1 := ((((((hasDerivAt_id z).pow 2).const_mul 2).sub_const (x ^ 2)).sub_const (y ^ 2)).const_mul (-(1 / 2 : ℝ))).sub
            (((hasDerivAt_const z (x ^ 2 + y ^ 2)).add (((hasDerivAt_id z).pow 2).const_mul 4)).const_mul ((1 / 2 : ℝ) * (t - 1) ^ 2))
          refine (h1.congr_of_eventuallyEq (Filter.Eventually.of_forall fun s => by
            simp only [Pi.sub_apply, Pi.add_apply, Pi.pow_apply, id_eq])).congr_deriv ?_; simp; ring
        simpa [eulerStagReboundPress] using hd
    · simp [Matrix.trace, Matrix.diag, Fin.sum_univ_three]; ring
    · ext i; simp only [Pi.add_apply, Matrix.mulVec_diagonal]
      fin_cases i <;> simp [eulerStagReboundVel] <;> ring
    · simp [invQ, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three]; ring
    · simp [invQ, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three]; ring
  · -- Finite-time cubic rebound sign flip C_rad(0) < 0 < C_rad(2), F_adv(0) > 0 > F_adv(2), Δp_vir(0) > 0
    have h0 := hbulk 0
    have h2 := hbulk 2
    refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · rw [h0.2.2.2.2.2.2.2.1]; norm_num; linarith [Real.pi_pos]
    · rw [h2.2.2.2.2.2.2.2.1]; norm_num; linarith [Real.pi_pos]
    · rw [h0.2.2.2.2.1]; norm_num; linarith [Real.pi_pos]
    · rw [h2.2.2.2.2.1]; norm_num; linarith [Real.pi_pos]
    · rw [h0.2.2.2.1]; norm_num

/-- **Theorem 113 (`smooth_cubic_stagnation_rebound_and_radial_exchange`, Inviscid Rebound, `GS-2`):**
Certifies the smooth `GS-2` quadratic radial-exchange law (`CE #15`), the exact cubic stagnation-overpressure
rebound law (`ν`-independent), and an exact analytical `ν = 0` 3D inviscid Euler colliding-stagnation witness:
- **(a)** **Counterexample #15** (exact zero-work cancellation of any radial stagnation pressure `p̄(|y|)`
  on `𝒦_rad = ½ ∫ (y·w)² dy` for every divergence-free `w`), exact smooth pointwise `HasGrad3D` 3D NS
  divergence law for `𝒦̇_rad` exposing radial–transverse exchange `+(y·w)|w|²`, and exact Serrin invariance
  of `p_eff = p + ū̇ · y`;
- **(b)** Exact smooth cubic radial-implosion moment `𝒞_rad = ⅓ ∫ (y·w)³ dy` pointwise `HasGrad3D` 3D NS
  divergence law, exact Gauss shell pairing `-∫_0^R (ρ/(4π)) Q_int(ρ) (∮_{∂B_ρ} (w·n)² dS) dρ`, and exact
  `ν = 0` dual pressure-work sign law (both centrifugal `≥ 0` and stagnation overpressure `Q_int ≤ 0` drive
  outward rebound `𝒞̇_rad > 0` without viscosity, whereas vortex suction `Q_int ≥ 0` opposes it);
- **(c)** Exact analytical `ν = 0` 3D inviscid Euler colliding-stagnation witness (`eulerStagReboundVel`,
  `eulerStagReboundPress`) satisfying `∂_t w + (∇w) w + ∇p = 0`, `div w = 0`, `Δp = 2Q = -6(t - 1)²`,
  strict interior stagnation overpressure `⟨p⟩_{B_1} - ⟨p⟩_{∂B_1} = +(2/5)(t - 1)² > 0`, `σ_rad = 2 > 1`,
  exact energy conservation `Ė_var = F_adv + F_p = (8π/5)(t - 1)` (with 100% cubic BKL cancellation),
  and finite-time cubic rebound sign flip `𝒞_rad(0) = -64π/945 < 0 < +64π/945 = 𝒞_rad(2)`. -/
theorem smooth_cubic_stagnation_rebound_and_radial_exchange :
    -- (a) CE #15 zero-work on 𝒦_rad, pointwise HasGrad3D 3D NS law for 𝒦̇_rad, & Serrin invariance of p_eff
    ((∀ (R : ℝ) (w : Vec3 → Vec3) (pbar' : ℝ → ℝ),
        0 < R → Continuous w → Continuous pbar' →
        (∀ ρ : ℝ, 0 < ρ → ρ ≤ R → sphereInt3D ρ (fun y => vecDot (w y) (ρ⁻¹ • y)) = 0) →
        -ballInt3D R (fun y => vecDot y (w y) * (Real.sqrt (vecSqNorm y) * pbar' (Real.sqrt (vecSqNorm y)))) = 0) ∧
      (∀ (w0 w1 w2 : ℝ → ℝ → ℝ → ℝ) (A : Mat3) (dwt gp_eff lapW : Vec3) (ν x y z : ℝ),
        HasGrad3D w0 (A 0 0) (A 0 1) (A 0 2) x y z →
        HasGrad3D w1 (A 1 0) (A 1 1) (A 1 2) x y z →
        HasGrad3D w2 (A 2 0) (A 2 1) (A 2 2) x y z →
        A.trace = 0 →
        let yv : Vec3 := ![x, y, z]
        let wv : Vec3 := ![w0 x y z, w1 x y z, w2 x y z]
        let rdot : ℝ → ℝ → ℝ → ℝ := fun a b c => a * w0 a b c + b * w1 a b c + c * w2 a b c
        dwt + A *ᵥ wv + gp_eff = ν • lapW →
        ∃ d0 d1 d2 : ℝ,
          HasDerivAt (fun s => (1 / 2 : ℝ) * (rdot s y z) ^ 2 * w0 s y z) d0 x ∧
          HasDerivAt (fun s => (1 / 2 : ℝ) * (rdot x s z) ^ 2 * w1 x s z) d1 y ∧
          HasDerivAt (fun s => (1 / 2 : ℝ) * (rdot x y s) ^ 2 * w2 x y s) d2 z ∧
          vecDot yv wv * vecDot yv dwt =
            vecDot yv wv * vecSqNorm wv - (d0 + d1 + d2) -
              vecDot yv wv * vecDot yv gp_eff + ν * vecDot yv wv * vecDot yv lapW) ∧
      (∀ (p : Vec3 → ℝ) (ubar_dot ξ_ddot y : Vec3),
        let p_tilde : Vec3 → ℝ := fun z => p z + vecDot ξ_ddot z
        let ubar_dot_tilde : Vec3 := ubar_dot - ξ_ddot
        p_tilde y + vecDot ubar_dot_tilde y = p y + vecDot ubar_dot y)) ∧
    -- (b) Exact smooth cubic 𝒞_rad pointwise HasGrad3D law, Gauss shell pairing, & ν = 0 dual sign law
    ((∀ (w0 w1 w2 : ℝ → ℝ → ℝ → ℝ) (A : Mat3) (dwt gp_eff lapW : Vec3) (ν x y z : ℝ),
        HasGrad3D w0 (A 0 0) (A 0 1) (A 0 2) x y z →
        HasGrad3D w1 (A 1 0) (A 1 1) (A 1 2) x y z →
        HasGrad3D w2 (A 2 0) (A 2 1) (A 2 2) x y z →
        A.trace = 0 →
        let yv : Vec3 := ![x, y, z]
        let wv : Vec3 := ![w0 x y z, w1 x y z, w2 x y z]
        let rdot : ℝ → ℝ → ℝ → ℝ := fun a b c => a * w0 a b c + b * w1 a b c + c * w2 a b c
        dwt + A *ᵥ wv + gp_eff = ν • lapW →
        ∃ d0 d1 d2 : ℝ,
          HasDerivAt (fun s => (1 / 3 : ℝ) * (rdot s y z) ^ 3 * w0 s y z) d0 x ∧
          HasDerivAt (fun s => (1 / 3 : ℝ) * (rdot x s z) ^ 3 * w1 x s z) d1 y ∧
          HasDerivAt (fun s => (1 / 3 : ℝ) * (rdot x y s) ^ 3 * w2 x y s) d2 z ∧
          (vecDot yv wv) ^ 2 * vecDot yv dwt =
            (vecDot yv wv) ^ 2 * vecSqNorm wv - (d0 + d1 + d2) -
              (vecDot yv wv) ^ 2 * vecDot yv gp_eff + ν * (vecDot yv wv) ^ 2 * vecDot yv lapW) ∧
      (∀ (R : ℝ) (w : Vec3 → Vec3) (pbar' Q_int : ℝ → ℝ),
        0 < R → Continuous w → Continuous pbar' → Continuous Q_int →
        (∀ ρ : ℝ, 0 < ρ → ρ ≤ R → 4 * Real.pi * ρ ^ 2 * pbar' ρ = Q_int ρ) →
        let W_cent := ballInt3D R (fun y => (vecDot y (w y)) ^ 2 * vecSqNorm (w y))
        let W_radP := -ballInt3D R (fun y =>
          (vecDot y (w y)) ^ 2 * (Real.sqrt (vecSqNorm y) * pbar' (Real.sqrt (vecSqNorm y))))
        W_radP = -∫ ρ in (0 : ℝ)..R,
          (ρ / (4 * Real.pi)) * Q_int ρ * sphereInt3D ρ (fun y => (vecDot (w y) (ρ⁻¹ • y)) ^ 2) ∧
        0 ≤ W_cent ∧
        ((∀ ρ ∈ Set.Icc (0 : ℝ) R, Q_int ρ ≤ 0) → 0 ≤ W_radP ∧ 0 ≤ W_cent + W_radP) ∧
        ((∀ ρ ∈ Set.Icc (0 : ℝ) R, 0 ≤ Q_int ρ) → W_radP ≤ 0))) ∧
    -- (c) Exact analytical ν = 0 3D inviscid Euler colliding-stagnation rebound witness
    ((∀ (t x y z : ℝ),
        let w := eulerStagReboundVel
        let p := eulerStagReboundPress
        let A : Mat3 := Matrix.diagonal ![-(t - 1), -(t - 1), 2 * (t - 1)]
        let gp : Vec3 := ![(1 - (t - 1) ^ 2) * x, (1 - (t - 1) ^ 2) * y, (-2 - 4 * (t - 1) ^ 2) * z]
        let dwt : Vec3 := ![-x, -y, 2 * z]
        (∀ i : Fin 3, HasDerivAt (fun τ => w τ ![x, y, z] i) (dwt i) t) ∧
        HasGrad3D (fun a b c => w t ![a, b, c] 0) (A 0 0) (A 0 1) (A 0 2) x y z ∧
        HasGrad3D (fun a b c => w t ![a, b, c] 1) (A 1 0) (A 1 1) (A 1 2) x y z ∧
        HasGrad3D (fun a b c => w t ![a, b, c] 2) (A 2 0) (A 2 1) (A 2 2) x y z ∧
        HasGrad3D (fun a b c => p t ![a, b, c]) (gp 0) (gp 1) (gp 2) x y z ∧
        A.trace = 0 ∧
        dwt + A *ᵥ (w t ![x, y, z]) + gp = 0 ∧
        (1 - (t - 1) ^ 2) + (1 - (t - 1) ^ 2) + (-2 - 4 * (t - 1) ^ 2) = 2 * invQ A ∧
        2 * invQ A = -6 * (t - 1) ^ 2) ∧
      (∀ t : ℝ,
        ballMeanVel 1 (eulerStagReboundVel t) = 0 ∧
        ballVarEnergy 1 (eulerStagReboundVel t) = (4 * Real.pi / 5) * (t - 1) ^ 2 ∧
        (t ≠ 1 → virialSigmaRad 1 (eulerStagReboundVel t) = 2 ∧
          virialBetaSurf 1 (eulerStagReboundVel t) = 5) ∧
        ballInt3D 1 (eulerStagReboundPress t) / (4 * Real.pi / 3) -
          sphereInt3D 1 (eulerStagReboundPress t) / (4 * Real.pi) = (2 / 5 : ℝ) * (t - 1) ^ 2 ∧
        sphereComovAdvFlux 1 (eulerStagReboundVel t) = -(8 * Real.pi / 5) * (t - 1) ^ 3 ∧
        sphereComovPoyntingFlux 1 (eulerStagReboundPress t) (eulerStagReboundVel t) =
          (8 * Real.pi / 5) * (t - 1) + (8 * Real.pi / 5) * (t - 1) ^ 3 ∧
        HasDerivAt (fun τ => ballVarEnergy 1 (eulerStagReboundVel τ))
          (sphereComovAdvFlux 1 (eulerStagReboundVel t) +
            sphereComovPoyntingFlux 1 (eulerStagReboundPress t) (eulerStagReboundVel t)) t ∧
        ballCubicRadMoment 1 (eulerStagReboundVel t) = (64 * Real.pi / 945) * (t - 1) ^ 3 ∧
        HasDerivAt (fun τ => ballCubicRadMoment 1 (eulerStagReboundVel τ))
          ((64 * Real.pi / 315) * (t - 1) ^ 2) t) ∧
      (ballCubicRadMoment 1 (eulerStagReboundVel 0) < 0 ∧
        0 < ballCubicRadMoment 1 (eulerStagReboundVel 2) ∧
        0 < sphereComovAdvFlux 1 (eulerStagReboundVel 0) ∧
        sphereComovAdvFlux 1 (eulerStagReboundVel 2) < 0 ∧
        0 < ballInt3D 1 (eulerStagReboundPress 0) / (4 * Real.pi / 3) -
          sphereInt3D 1 (eulerStagReboundPress 0) / (4 * Real.pi))) :=
  ⟨thm113_part_a, thm113_part_b, thm113_part_c⟩

-- ============================================================================
-- Theorem 114: Universal Nonlinear 3D Triaxial Energy–Back-Reaction Duality,
-- All-β_S Isotropic 3D RDT (CE #16), & Tidal Reversal / Sheet Persistence (CE #17)
-- ============================================================================

/-- Elementary `arctan(x) := arcsin(x / √(1 + x²))` defined directly from already-imported `Real.arcsin`
with zero extra Mathlib imports. -/
def realArctan (x : ℝ) : ℝ :=
  Real.arcsin (x / Real.sqrt (1 + x ^ 2))

private lemma m39_nonneg_of_deriv_nonneg {f f' : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b)
    (hfa : f a = 0)
    (hd : ∀ x ∈ Set.Icc a b, HasDerivAt f (f' x) x)
    (hc : ContinuousOn f' (Set.Icc a b))
    (hnn : ∀ x ∈ Set.Icc a b, 0 ≤ f' x) : 0 ≤ f b := by
  have hftc : (∫ x in a..b, f' x) = f b - f a :=
    intervalIntegral.integral_eq_sub_of_hasDerivAt
      (fun x hx => hd x (by rwa [Set.uIcc_of_le hab] at hx))
      (hc.intervalIntegrable_of_Icc hab)
  have hint_nn : 0 ≤ ∫ x in a..b, f' x :=
    intervalIntegral.integral_nonneg hab hnn
  linarith

private lemma m39_pos_of_deriv_pos {f f' : ℝ → ℝ} {a b : ℝ} (hab : a < b)
    (hfa : f a = 0)
    (hd : ∀ x ∈ Set.Icc a b, HasDerivAt f (f' x) x)
    (hc : ContinuousOn f' (Set.Icc a b))
    (hnn : ∀ x ∈ Set.Icc a b, 0 ≤ f' x)
    (hpos : 0 < f' b) : 0 < f b := by
  have hftc : (∫ x in a..b, f' x) = f b - f a :=
    intervalIntegral.integral_eq_sub_of_hasDerivAt
      (fun x hx => hd x (by rwa [Set.uIcc_of_le (le_of_lt hab)] at hx))
      (hc.intervalIntegrable_of_Icc (le_of_lt hab))
  have hint_pos : 0 < ∫ x in a..b, f' x :=
    intervalIntegral.integral_pos hab hc
      (fun x hx => hnn x ⟨le_of_lt hx.1, hx.2⟩) ⟨b, ⟨le_of_lt hab, le_refl b⟩, hpos⟩
  linarith

private lemma m39_pi_gt_two : (2 : ℝ) < Real.pi := by
  rcases eq_or_lt_of_le Real.two_le_pi with hpi | hpi
  · exfalso
    have h2 : Real.pi / 2 = 1 := by linarith
    have hs1 : Real.sin 1 = 1 := by simpa [h2] using Real.sin_pi_div_two
    have hc1 : Real.cos 1 = 0 := by simpa [h2] using Real.cos_pi_div_two
    have hpos : 0 < (1 : ℝ) - Real.sin 1 :=
      m39_pos_of_deriv_pos (f := fun x => x - Real.sin x) (f' := fun x => 1 - Real.cos x)
        zero_lt_one (by simp)
        (fun x _ => (hasDerivAt_id x).sub (Real.hasDerivAt_sin x))
        (Continuous.continuousOn (by fun_prop))
        (fun x _ => by linarith [Real.cos_le_one x])
        (by rw [hc1]; norm_num)
    linarith
  · exact hpi

private lemma m39_realArctan_arg_bounds (x : ℝ) :
    -1 < x / Real.sqrt (1 + x ^ 2) ∧ x / Real.sqrt (1 + x ^ 2) < 1 := by
  have hs_pos : 0 < Real.sqrt (1 + x ^ 2) := Real.sqrt_pos.mpr (by positivity)
  have hs_sq : Real.sqrt (1 + x ^ 2) ^ 2 = 1 + x ^ 2 := Real.sq_sqrt (by positivity)
  have habs : |x| < Real.sqrt (1 + x ^ 2) := by
    rw [← Real.sqrt_sq_eq_abs]; exact Real.sqrt_lt_sqrt (sq_nonneg x) (by linarith)
  have hlt := abs_lt.mp habs
  exact ⟨(lt_div_iff₀ hs_pos).mpr (by linarith), (div_lt_iff₀ hs_pos).mpr (by linarith)⟩

private lemma m39_realArctan_zero : realArctan 0 = 0 := by
  simp [realArctan]

private lemma m39_realArctan_neg (x : ℝ) : realArctan (-x) = -realArctan x := by
  unfold realArctan
  rw [neg_sq, neg_div, Real.arcsin_neg]

private lemma m39_realArctan_pos {x : ℝ} (hx : 0 < x) : 0 < realArctan x :=
  Real.arcsin_pos.mpr (div_pos hx (Real.sqrt_pos.mpr (by positivity)))

private lemma m39_realArctan_nonneg {x : ℝ} (hx : 0 ≤ x) : 0 ≤ realArctan x :=
  Real.arcsin_nonneg.mpr (div_nonneg hx (Real.sqrt_nonneg _))

private lemma m39_realArctan_lt_pi_div_two (x : ℝ) : realArctan x < Real.pi / 2 :=
  Real.arcsin_lt_pi_div_two.mpr (m39_realArctan_arg_bounds x).2

private lemma m39_realArctan_mono {x y : ℝ} (hxy : x ≤ y) : realArctan x ≤ realArctan y := by
  unfold realArctan
  refine Real.arcsin_le_arcsin ?_
  have hsx_pos : 0 < Real.sqrt (1 + x ^ 2) := Real.sqrt_pos.mpr (by positivity)
  have hsy_pos : 0 < Real.sqrt (1 + y ^ 2) := Real.sqrt_pos.mpr (by positivity)
  have hsx_sq : Real.sqrt (1 + x ^ 2) ^ 2 = 1 + x ^ 2 := Real.sq_sqrt (by positivity)
  have hsy_sq : Real.sqrt (1 + y ^ 2) ^ 2 = 1 + y ^ 2 := Real.sq_sqrt (by positivity)
  rw [div_le_div_iff₀ hsx_pos hsy_pos]
  rcases le_or_gt 0 x with hx0 | hxneg
  · have hy0 : 0 ≤ y := le_trans hx0 hxy
    have hsq : (x * Real.sqrt (1 + y ^ 2)) ^ 2 ≤ (y * Real.sqrt (1 + x ^ 2)) ^ 2 := by
      have h1 : (x * Real.sqrt (1 + y ^ 2)) ^ 2 = x ^ 2 * (1 + y ^ 2) := by rw [mul_pow, hsy_sq]
      have h2 : (y * Real.sqrt (1 + x ^ 2)) ^ 2 = y ^ 2 * (1 + x ^ 2) := by rw [mul_pow, hsx_sq]
      rw [h1, h2]; nlinarith
    nlinarith [mul_nonneg hx0 (le_of_lt hsy_pos), mul_nonneg hy0 (le_of_lt hsx_pos)]
  · rcases le_or_gt 0 y with hy0 | hyneg
    · nlinarith [mul_nonpos_of_nonpos_of_nonneg (le_of_lt hxneg) (le_of_lt hsy_pos),
        mul_nonneg hy0 (le_of_lt hsx_pos)]
    · have hsq : (-y * Real.sqrt (1 + x ^ 2)) ^ 2 ≤ (-x * Real.sqrt (1 + y ^ 2)) ^ 2 := by
        have h1 : (-y * Real.sqrt (1 + x ^ 2)) ^ 2 = y ^ 2 * (1 + x ^ 2) := by rw [mul_pow, neg_sq, hsx_sq]
        have h2 : (-x * Real.sqrt (1 + y ^ 2)) ^ 2 = x ^ 2 * (1 + y ^ 2) := by rw [mul_pow, neg_sq, hsy_sq]
        rw [h1, h2]; nlinarith
      nlinarith [mul_nonneg (by linarith : 0 ≤ -x) (le_of_lt hsy_pos),
        mul_nonneg (by linarith : 0 ≤ -y) (le_of_lt hsx_pos)]

private lemma m39_realArctan_continuous : Continuous realArctan := by
  unfold realArctan
  exact Real.continuous_arcsin.comp
    (continuous_id.div (Real.continuous_sqrt.comp (continuous_const.add (continuous_id.pow 2)))
      fun x => ne_of_gt (Real.sqrt_pos.mpr (by positivity)))

private lemma m39_cos_realArctan (x : ℝ) :
    Real.cos (realArctan x) = 1 / Real.sqrt (1 + x ^ 2) := by
  unfold realArctan
  rw [Real.cos_arcsin]
  have hs_pos : 0 < Real.sqrt (1 + x ^ 2) := Real.sqrt_pos.mpr (by positivity)
  have hs_sq : Real.sqrt (1 + x ^ 2) ^ 2 = 1 + x ^ 2 := Real.sq_sqrt (by positivity)
  have h1 : 1 - (x / Real.sqrt (1 + x ^ 2)) ^ 2 = (1 / Real.sqrt (1 + x ^ 2)) ^ 2 := by
    rw [div_pow, div_pow, one_pow, hs_sq]; field_simp [(by positivity : 1 + x ^ 2 ≠ 0)]; ring
  rw [h1, Real.sqrt_sq (by positivity)]

private lemma m39_tan_realArctan (x : ℝ) : Real.tan (realArctan x) = x := by
  rw [Real.tan_eq_sin_div_cos, m39_cos_realArctan]
  have hb := m39_realArctan_arg_bounds x
  have hsin : Real.sin (realArctan x) = x / Real.sqrt (1 + x ^ 2) :=
    Real.sin_arcsin (le_of_lt hb.1) (le_of_lt hb.2)
  rw [hsin]
  have hs_ne : Real.sqrt (1 + x ^ 2) ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr (by positivity))
  field_simp [hs_ne]

private lemma m39_hasDerivAt_realArctan (x : ℝ) :
    HasDerivAt realArctan (1 / (1 + x ^ 2)) x := by
  set y := realArctan x
  have hcos_eq : Real.cos y = 1 / Real.sqrt (1 + x ^ 2) := m39_cos_realArctan x
  have hs_pos : 0 < Real.sqrt (1 + x ^ 2) := Real.sqrt_pos.mpr (by positivity)
  have hcos_ne : Real.cos y ≠ 0 := by rw [hcos_eq]; exact ne_of_gt (div_pos one_pos hs_pos)
  have hsec2 : 1 / Real.cos y ^ 2 = 1 + x ^ 2 := by
    rw [hcos_eq, div_pow, one_pow, Real.sq_sqrt (by positivity), one_div_one_div]
  have hdtan : HasDerivAt Real.tan (1 + x ^ 2) y := by
    have hd : HasDerivAt (fun θ => Real.sin θ / Real.cos θ)
        ((Real.cos y * Real.cos y - Real.sin y * (-Real.sin y)) / Real.cos y ^ 2) y :=
      (Real.hasDerivAt_sin y).div (Real.hasDerivAt_cos y) hcos_ne
    have heq : (fun θ => Real.sin θ / Real.cos θ) = Real.tan := by
      funext θ; exact (Real.tan_eq_sin_div_cos θ).symm
    rw [heq] at hd
    refine hd.congr_deriv ?_
    have hnum : Real.cos y * Real.cos y - Real.sin y * -Real.sin y = 1 := by
      linear_combination Real.sin_sq_add_cos_sq y
    rw [hnum, hsec2]
  have hinv_near : ∀ᶠ z in nhds x, Real.tan (realArctan z) = z :=
    Filter.Eventually.of_forall m39_tan_realArctan
  have hd := HasDerivAt.of_local_left_inverse m39_realArctan_continuous.continuousAt hdtan
    (by positivity : 1 + x ^ 2 ≠ 0) hinv_near
  simpa [one_div] using hd

private lemma m39_tendsto_realArctan_atTop :
    Tendsto realArctan atTop (nhds (Real.pi / 2)) := by
  have hq : Tendsto (fun x : ℝ => x / Real.sqrt (1 + x ^ 2)) atTop (nhds 1) := by
    have hinv2 : Tendsto (fun x : ℝ => (1 : ℝ) / x ^ 2) atTop (nhds 0) :=
      tendsto_const_nhds.div_atTop (tendsto_pow_atTop (by norm_num : 2 ≠ 0))
    have hden : Tendsto (fun x : ℝ => Real.sqrt (1 / x ^ 2 + 1)) atTop (nhds 1) := by
      have h1 : Tendsto (fun x : ℝ => 1 / x ^ 2 + 1) atTop (nhds 1) := by
        simpa using hinv2.add (tendsto_const_nhds (x := (1 : ℝ)))
      have h2 := Real.continuous_sqrt.continuousAt.tendsto.comp h1
      rw [Real.sqrt_one] at h2
      exact h2
    have hlim : Tendsto (fun x : ℝ => (1 : ℝ) / Real.sqrt (1 / x ^ 2 + 1)) atTop (nhds 1) := by
      have h2 := (tendsto_const_nhds (x := (1 : ℝ))).div hden one_ne_zero
      rw [div_one] at h2
      exact h2
    refine hlim.congr' ?_
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with x hx
    have h1 : 1 + x ^ 2 = x ^ 2 * (1 / x ^ 2 + 1) := by field_simp [ne_of_gt hx]
    rw [h1, Real.sqrt_mul (sq_nonneg x), Real.sqrt_sq (le_of_lt hx)]
    field_simp [ne_of_gt hx, ne_of_gt (Real.sqrt_pos.mpr (by positivity : 0 < 1 / x ^ 2 + 1))]
  have hc := Real.continuous_arcsin.continuousAt.tendsto.comp hq
  rwa [Real.arcsin_one] at hc

private lemma m39_exp_quad_remainder {x : ℝ} (hx : |x| ≤ 1) :
    |Real.exp x - (1 + x + x ^ 2 / 2)| ≤ |x| ^ 3 := by
  have he_lt6 : Real.exp 1 < 6 := lt_of_le_of_lt m39_exp_one_bounds.2 (by norm_num)
  rcases le_or_gt 0 x with hx0 | hxneg
  · have hx1 : x ≤ 1 := by rwa [abs_of_nonneg hx0] at hx
    -- Lower: 0 ≤ exp x - (1 + x + x²/2)
    have hlo : 1 + x + x ^ 2 / 2 ≤ Real.exp x := by
      have h1 : 0 ≤ Real.exp x - (1 + x + x ^ 2 / 2) :=
        m39_nonneg_of_deriv_nonneg (f := fun t => Real.exp t - (1 + t + t ^ 2 / 2))
          (f' := fun t => Real.exp t - (1 + t)) hx0 (by simp)
          (fun t _ => by
            have hd := (Real.hasDerivAt_exp t).sub
              (((hasDerivAt_const t (1 : ℝ)).add (hasDerivAt_id t)).add (((hasDerivAt_id t).pow 2).div_const 2))
            refine hd.congr_deriv ?_; simp only [id_eq]; ring)
          (Continuous.continuousOn (by fun_prop))
          (fun t _ => by linarith [Real.add_one_le_exp t])
      linarith
    -- Upper: exp x ≤ 1 + x + x²/2 + x³
    have hhi : Real.exp x ≤ 1 + x + x ^ 2 / 2 + x ^ 3 := by
      have hd1 : ∀ s ∈ Set.Icc (0 : ℝ) x, 0 ≤ 1 + 6 * s - Real.exp s := fun s hs => by
        have hs1 : s ≤ 1 := le_trans hs.2 hx1
        have h0 : 0 ≤ 6 * s + 1 - Real.exp s :=
          m39_nonneg_of_deriv_nonneg (f := fun u => 6 * u + 1 - Real.exp u)
            (f' := fun u => 6 - Real.exp u) hs.1 (by simp)
            (fun u _ => (((hasDerivAt_id u).const_mul 6).add_const 1).sub (Real.hasDerivAt_exp u) |>.congr_deriv (by ring))
            (Continuous.continuousOn (by fun_prop))
            (fun u hu => by linarith [Real.exp_le_exp.mpr (le_trans hu.2 hs1)])
        linarith
      have hd2 : ∀ t ∈ Set.Icc (0 : ℝ) x, 0 ≤ 1 + t + 3 * t ^ 2 - Real.exp t := fun t ht =>
        m39_nonneg_of_deriv_nonneg (f := fun u => 1 + u + 3 * u ^ 2 - Real.exp u)
          (f' := fun u => 1 + 6 * u - Real.exp u) ht.1 (by simp)
          (fun u _ => by
            have hd := (((hasDerivAt_const u (1 : ℝ)).add (hasDerivAt_id u)).add
              (((hasDerivAt_id u).pow 2).const_mul 3)).sub (Real.hasDerivAt_exp u)
            refine hd.congr_deriv ?_; simp only [id_eq]; ring)
          (Continuous.continuousOn (by fun_prop))
          (fun u hu => hd1 u ⟨hu.1, le_trans hu.2 ht.2⟩)
      have h0 : 0 ≤ 1 + x + x ^ 2 / 2 + x ^ 3 - Real.exp x :=
        m39_nonneg_of_deriv_nonneg (f := fun t => 1 + t + t ^ 2 / 2 + t ^ 3 - Real.exp t)
          (f' := fun t => 1 + t + 3 * t ^ 2 - Real.exp t) hx0 (by simp)
          (fun t _ => by
            have hd := ((((hasDerivAt_const t (1 : ℝ)).add (hasDerivAt_id t)).add
              (((hasDerivAt_id t).pow 2).div_const 2)).add ((hasDerivAt_id t).pow 3)).sub (Real.hasDerivAt_exp t)
            refine hd.congr_deriv ?_; simp only [id_eq]; ring)
          (Continuous.continuousOn (by fun_prop)) hd2
      linarith
    rw [abs_of_nonneg hx0, abs_of_nonneg (by linarith)]; linarith
  · set y := -x
    have hy0 : 0 ≤ y := by dsimp [y]; linarith
    have hxy : x = -y := by dsimp [y]; ring
    rw [hxy, abs_neg, abs_of_nonneg hy0]
    -- Upper: exp (-y) ≤ 1 - y + y²/2
    have hhi : Real.exp (-y) ≤ 1 - y + y ^ 2 / 2 := by
      have h0 : 0 ≤ 1 - y + y ^ 2 / 2 - Real.exp (-y) :=
        m39_nonneg_of_deriv_nonneg (f := fun t => 1 - t + t ^ 2 / 2 - Real.exp (-t))
          (f' := fun t => -1 + t + Real.exp (-t)) hy0 (by simp)
          (fun t _ => by
            have hd := (((hasDerivAt_const t (1 : ℝ)).sub (hasDerivAt_id t)).add
              (((hasDerivAt_id t).pow 2).div_const 2)).sub ((hasDerivAt_id t).neg.exp)
            refine hd.congr_deriv ?_; simp only [Pi.neg_apply, id_eq]; ring)
          (Continuous.continuousOn (by fun_prop))
          (fun t _ => by linarith [Real.add_one_le_exp (-t)])
      linarith
    -- Lower: 1 - y + y²/2 - y³ ≤ exp (-y)
    have hlo : 1 - y + y ^ 2 / 2 - y ^ 3 ≤ Real.exp (-y) := by
      have hd1 : ∀ s ∈ Set.Icc (0 : ℝ) y, 0 ≤ -1 + 6 * s + Real.exp (-s) := fun s hs =>
        m39_nonneg_of_deriv_nonneg (f := fun u => -1 + 6 * u + Real.exp (-u))
          (f' := fun u => 6 - Real.exp (-u)) hs.1 (by simp)
          (fun u _ => by
            have hd := (((hasDerivAt_const u (-1 : ℝ)).add ((hasDerivAt_id u).const_mul 6)).add
              ((hasDerivAt_id u).neg.exp))
            refine hd.congr_deriv ?_; simp only [Pi.neg_apply, id_eq]; ring)
          (Continuous.continuousOn (by fun_prop))
          (fun u hu => by linarith [Real.exp_le_one_iff.mpr (by linarith [hu.1] : -u ≤ 0)])
      have hd2 : ∀ t ∈ Set.Icc (0 : ℝ) y, 0 ≤ 1 - t + 3 * t ^ 2 - Real.exp (-t) := fun t ht =>
        m39_nonneg_of_deriv_nonneg (f := fun u => 1 - u + 3 * u ^ 2 - Real.exp (-u))
          (f' := fun u => -1 + 6 * u + Real.exp (-u)) ht.1 (by simp)
          (fun u _ => by
            have hd := (((hasDerivAt_const u (1 : ℝ)).sub (hasDerivAt_id u)).add
              (((hasDerivAt_id u).pow 2).const_mul 3)).sub ((hasDerivAt_id u).neg.exp)
            refine hd.congr_deriv ?_; simp only [Pi.neg_apply, id_eq]; ring)
          (Continuous.continuousOn (by fun_prop))
          (fun u hu => hd1 u ⟨hu.1, le_trans hu.2 ht.2⟩)
      have h0 : 0 ≤ Real.exp (-y) - (1 - y + y ^ 2 / 2 - y ^ 3) :=
        m39_nonneg_of_deriv_nonneg (f := fun t => Real.exp (-t) - (1 - t + t ^ 2 / 2 - t ^ 3))
          (f' := fun t => 1 - t + 3 * t ^ 2 - Real.exp (-t)) hy0 (by simp)
          (fun t _ => by
            have hd := ((hasDerivAt_id t).neg.exp).sub
              ((((hasDerivAt_const t (1 : ℝ)).sub (hasDerivAt_id t)).add
                (((hasDerivAt_id t).pow 2).div_const 2)).sub ((hasDerivAt_id t).pow 3))
            refine hd.congr_deriv ?_; simp only [Pi.neg_apply, id_eq]; ring)
          (Continuous.continuousOn (by fun_prop)) hd2
      linarith
    have heq : 1 + -y + (-y) ^ 2 / 2 = 1 - y + y ^ 2 / 2 := by ring
    rw [heq, abs_of_nonpos (by linarith)]; linarith

/-- Exact smooth Poisson integral `∫_0^{2π} 1 / (p - q cos(2 φ)) dφ = 2π / √(p² - q²)` for `|q| < p`. -/
private lemma m39_poisson_cos2_int {p q : ℝ} (hp : 0 < p) (hq : |q| < p) :
    (∫ φ in (0 : ℝ)..(2 * Real.pi), 1 / (p - q * Real.cos (2 * φ))) =
      2 * Real.pi / Real.sqrt (p ^ 2 - q ^ 2) := by
  have hdet_pos : 0 < p ^ 2 - q ^ 2 := by
    have : q ^ 2 < p ^ 2 := by nlinarith [abs_lt.mp hq]
    linarith
  set s := Real.sqrt (p ^ 2 - q ^ 2)
  have hs_pos : 0 < s := Real.sqrt_pos.mpr hdet_pos
  have hs_sq : s ^ 2 = p ^ 2 - q ^ 2 := Real.sq_sqrt (le_of_lt hdet_pos)
  set r := q / (p + s)
  have hr_abs : |r| < 1 := by
    rw [abs_div, abs_of_pos (by linarith : 0 < p + s), div_lt_one (by linarith)]
    linarith
  have hden_pos : ∀ θ : ℝ, 0 < 1 - r * Real.cos θ := fun θ => by
    have h1 : |r * Real.cos θ| ≤ |r| := by
      rw [abs_mul]; exact mul_le_of_le_one_right (abs_nonneg r) (Real.abs_cos_le_one θ)
    linarith [(abs_le.mp h1).2]
  have h1mr2 : 1 - r ^ 2 = 2 * s / (p + s) := by
    dsimp [r]; field_simp [ne_of_gt (by linarith : 0 < p + s)]
    linear_combination -hs_sq
  have hden_rel : ∀ θ : ℝ, (1 - 2 * r * Real.cos θ + r ^ 2) = (2 / (p + s)) * (p - q * Real.cos θ) := fun θ => by
    dsimp [r]; field_simp [ne_of_gt (by linarith : 0 < p + s)]
    linear_combination hs_sq
  have hpq_pos : ∀ θ : ℝ, 0 < p - q * Real.cos θ := fun θ => by
    have h1 : |q * Real.cos θ| ≤ |q| := by
      rw [abs_mul]; exact mul_le_of_le_one_right (abs_nonneg q) (Real.abs_cos_le_one θ)
    linarith [(abs_le.mp h1).2]
  set F : ℝ → ℝ := fun φ =>
    (1 / (2 * s)) * (2 * φ + 2 * realArctan (r * Real.sin (2 * φ) / (1 - r * Real.cos (2 * φ))))
  have hderiv : ∀ φ : ℝ, HasDerivAt F (1 / (p - q * Real.cos (2 * φ))) φ := by
    intro φ
    set θ := 2 * φ
    have hθ : HasDerivAt (fun t => 2 * t) 2 φ := by
      simpa using (hasDerivAt_id φ).const_mul (2 : ℝ)
    have hsin : HasDerivAt (fun t => r * Real.sin (2 * t)) (2 * r * Real.cos θ) φ := by
      have hd := ((Real.hasDerivAt_sin θ).comp φ hθ).const_mul r
      refine hd.congr_deriv ?_; ring
    have hcos : HasDerivAt (fun t => 1 - r * Real.cos (2 * t)) (2 * r * Real.sin θ) φ := by
      have hd := (hasDerivAt_const φ (1 : ℝ)).sub (((Real.hasDerivAt_cos θ).comp φ hθ).const_mul r)
      refine hd.congr_deriv ?_; ring
    have hD_ne : 1 - r * Real.cos θ ≠ 0 := ne_of_gt (hden_pos θ)
    have hquot := hsin.div hcos hD_ne
    have harc := (m39_hasDerivAt_realArctan (r * Real.sin θ / (1 - r * Real.cos θ))).comp φ hquot
    have hF := (hθ.add (harc.const_mul 2)).const_mul (1 / (2 * s))
    refine hF.congr_deriv ?_
    have hsc : Real.sin θ ^ 2 + Real.cos θ ^ 2 = 1 := Real.sin_sq_add_cos_sq θ
    have h1 : 1 + (r * Real.sin θ / (1 - r * Real.cos θ)) ^ 2 =
        (1 - 2 * r * Real.cos θ + r ^ 2) / (1 - r * Real.cos θ) ^ 2 := by
      field_simp [hD_ne]; linear_combination r ^ 2 * hsc
    have hnum : (2 * r * Real.cos θ) * (1 - r * Real.cos θ) -
        (r * Real.sin θ) * (2 * r * Real.sin θ) = 2 * r * Real.cos θ - 2 * r ^ 2 := by
      linear_combination (-2 * r ^ 2) * hsc
    have hq_pos : 0 < 1 - 2 * r * Real.cos θ + r ^ 2 := by
      rw [hden_rel θ]; exact mul_pos (by positivity) (hpq_pos θ)
    rw [h1, hnum]
    have hcomb : (1 / (2 * s)) * (2 + 2 * (1 / ((1 - 2 * r * Real.cos θ + r ^ 2) / (1 - r * Real.cos θ) ^ 2) *
        ((2 * r * Real.cos θ - 2 * r ^ 2) / (1 - r * Real.cos θ) ^ 2))) =
        (1 / s) * ((1 - r ^ 2) / (1 - 2 * r * Real.cos θ + r ^ 2)) := by
      field_simp [ne_of_gt hs_pos, hD_ne, ne_of_gt hq_pos]; ring
    rw [hcomb, h1mr2, hden_rel θ]
    field_simp [ne_of_gt hs_pos, ne_of_gt (by linarith : 0 < p + s), ne_of_gt (hpq_pos θ)]
  have hcont : Continuous (fun φ : ℝ => 1 / (p - q * Real.cos (2 * φ))) :=
    continuous_const.div (continuous_const.sub (continuous_const.mul (Real.continuous_cos.comp (continuous_const.mul continuous_id))))
      fun φ => ne_of_gt (hpq_pos (2 * φ))
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt (fun φ _ => hderiv φ)
    (hcont.intervalIntegrable 0 (2 * Real.pi))
  rw [hftc]
  dsimp [F]
  have hs4 : Real.sin (2 * (2 * Real.pi)) = 0 := by
    rw [show 2 * (2 * Real.pi) = 0 + 2 * Real.pi + 2 * Real.pi by ring,
      Real.sin_add_two_pi, Real.sin_add_two_pi, Real.sin_zero]
  rw [hs4, mul_zero, zero_div, m39_realArctan_zero, mul_zero, Real.sin_zero, mul_zero, zero_div,
    m39_realArctan_zero]
  field_simp [ne_of_gt hs_pos]; ring

private lemma m39_int_abs_sin_2pi :
    (∫ φ in (0 : ℝ)..(2 * Real.pi), |Real.sin φ|) = 4 := by
  have hc : Continuous (fun φ : ℝ => |Real.sin φ|) := continuous_abs.comp Real.continuous_sin
  have hsplit := intervalIntegral.integral_add_adjacent_intervals (μ := volume)
    (hc.intervalIntegrable 0 Real.pi) (hc.intervalIntegrable Real.pi (2 * Real.pi))
  rw [← hsplit]
  have h1 : (∫ φ in (0 : ℝ)..Real.pi, |Real.sin φ|) = 2 := by
    have hcongr : ∀ φ ∈ Set.uIcc (0 : ℝ) Real.pi, |Real.sin φ| = Real.sin φ := fun φ hφ => by
      have hφ' : 0 ≤ φ ∧ φ ≤ Real.pi := by simpa [Set.uIcc_of_le (le_of_lt Real.pi_pos)] using hφ
      exact abs_of_nonneg (Real.sin_nonneg_of_nonneg_of_le_pi hφ'.1 hφ'.2)
    rw [intervalIntegral.integral_congr hcongr]
    have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
      (f := fun φ => -Real.cos φ) (f' := Real.sin) (a := 0) (b := Real.pi)
      (fun φ _ => ((Real.hasDerivAt_cos φ).neg).congr_deriv (by ring))
      (Real.continuous_sin.intervalIntegrable 0 Real.pi)
    rw [hftc, Real.cos_pi, Real.cos_zero]; ring
  have h2 : (∫ φ in Real.pi..(2 * Real.pi), |Real.sin φ|) = 2 := by
    have hcongr : ∀ φ ∈ Set.uIcc Real.pi (2 * Real.pi), |Real.sin φ| = -Real.sin φ := fun φ hφ => by
      have hφ' : Real.pi ≤ φ ∧ φ ≤ 2 * Real.pi := by
        simpa [Set.uIcc_of_le (by linarith [Real.pi_pos] : Real.pi ≤ 2 * Real.pi)] using hφ
      have hsin_le : Real.sin φ ≤ 0 := by
        have h := Real.sin_nonneg_of_nonneg_of_le_pi (x := φ - Real.pi) (by linarith) (by linarith)
        rw [Real.sin_sub_pi] at h; linarith
      exact abs_of_nonpos hsin_le
    rw [intervalIntegral.integral_congr hcongr]
    have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
      (f := fun φ => Real.cos φ) (f' := fun φ => -Real.sin φ) (a := Real.pi) (b := 2 * Real.pi)
      (fun φ _ => Real.hasDerivAt_cos φ)
      (Real.continuous_sin.neg.intervalIntegrable Real.pi (2 * Real.pi))
    rw [hftc, Real.cos_two_pi, Real.cos_pi]; ring
  rw [h1, h2]; norm_num

private lemma thm114_part_a :
    -- (a1) Exact basis-free algebraic-integral duality -∫ uᵀ S u = ½ tr(S q^bulk) for ANY traceless S
    (∀ (R : ℝ) (S : Mat3) (u : Vec3 → Vec3),
      0 < R → S.trace = 0 → Continuous u →
      -ballInt3D R (fun y => quadForm (u y) S) = (1 / 2 : ℝ) * hsInner S (bulkQuadTensor R u)) ∧
    -- (a2) Exact full nonlinear 3D NS pointwise HasGrad3D energy law in arbitrary traceless strain S
    (∀ (u0 u1 u2 p : ℝ → ℝ → ℝ → ℝ) (A : ℝ → ℝ → ℝ → Mat3) (S : Mat3)
        (gp dudt lapU : Vec3) (ν x y z : ℝ),
      let u : ℝ → ℝ → ℝ → Vec3 := fun a b c => ![u0 a b c, u1 a b c, u2 a b c]
      let Ubg : ℝ → ℝ → ℝ → Vec3 := fun a b c => S *ᵥ ![a, b, c] + u a b c
      HasGrad3D u0 (A x y z 0 0) (A x y z 0 1) (A x y z 0 2) x y z →
      HasGrad3D u1 (A x y z 1 0) (A x y z 1 1) (A x y z 1 2) x y z →
      HasGrad3D u2 (A x y z 2 0) (A x y z 2 1) (A x y z 2 2) x y z →
      HasGrad3D p (gp 0) (gp 1) (gp 2) x y z →
      S.trace = 0 → (A x y z).trace = 0 →
      (∃ d0 d1 d2 : ℝ,
        HasDerivAt (fun s => A s y z 0 0) d0 x ∧ HasDerivAt (fun s => A x s z 0 1) d1 y ∧
        HasDerivAt (fun s => A x y s 0 2) d2 z ∧ d0 + d1 + d2 = lapU 0) →
      (∃ d0 d1 d2 : ℝ,
        HasDerivAt (fun s => A s y z 1 0) d0 x ∧ HasDerivAt (fun s => A x s z 1 1) d1 y ∧
        HasDerivAt (fun s => A x y s 1 2) d2 z ∧ d0 + d1 + d2 = lapU 1) →
      (∃ d0 d1 d2 : ℝ,
        HasDerivAt (fun s => A s y z 2 0) d0 x ∧ HasDerivAt (fun s => A x s z 2 1) d1 y ∧
        HasDerivAt (fun s => A x y s 2 2) d2 z ∧ d0 + d1 + d2 = lapU 2) →
      dudt + A x y z *ᵥ Ubg x y z + S *ᵥ u x y z + gp = ν • lapU →
      let F : Fin 3 → ℝ → ℝ → ℝ → ℝ := fun k a b c =>
        (1 / 2 : ℝ) * vecSqNorm (u a b c) * Ubg a b c k + p a b c * u a b c k -
          ν * (u a b c 0 * A a b c 0 k + u a b c 1 * A a b c 1 k + u a b c 2 * A a b c 2 k)
      ∃ dF0 dF1 dF2 : ℝ,
        HasDerivAt (fun s => F 0 s y z) dF0 x ∧
        HasDerivAt (fun s => F 1 x s z) dF1 y ∧
        HasDerivAt (fun s => F 2 x y s) dF2 z ∧
        vecDot (u x y z) dudt = -quadForm (u x y z) S - ν * hsNormSq (A x y z) - (dF0 + dF1 + dF2)) ∧
    -- (a3) Exact time-integrated duality law + stealth & helpful-back-reaction energy-drain corollaries
    (∀ (t₀ t₁ ν : ℝ) (E_d trSq D_d F_tot : ℝ → ℝ),
      t₀ ≤ t₁ → 0 ≤ ν → Continuous trSq → Continuous D_d → Continuous F_tot →
      (∀ t ∈ Set.uIcc t₀ t₁, 0 ≤ D_d t) →
      (∀ t ∈ Set.uIcc t₀ t₁, HasDerivAt E_d ((1 / 2 : ℝ) * trSq t - ν * D_d t + F_tot t) t) →
      (∫ t in t₀..t₁, trSq t) =
        2 * (E_d t₁ - E_d t₀) + 2 * ν * (∫ t in t₀..t₁, D_d t) - 2 * (∫ t in t₀..t₁, F_tot t) ∧
      ((∀ t ∈ Set.uIcc t₀ t₁, F_tot t = 0) →
        (∫ t in t₀..t₁, trSq t) = 2 * (E_d t₁ - E_d t₀) + 2 * ν * (∫ t in t₀..t₁, D_d t) ∧
        ((∀ t ∈ Set.uIcc t₀ t₁, trSq t = 0) → E_d t₁ ≤ E_d t₀) ∧
        ((∀ t ∈ Set.uIcc t₀ t₁, trSq t ≤ 0) → E_d t₁ ≤ E_d t₀ - ν * (∫ t in t₀..t₁, D_d t)) ∧
        (t₀ < t₁ → (∀ t ∈ Set.Icc t₀ t₁, trSq t < 0) → E_d t₁ < E_d t₀))) := by
  refine ⟨?_, ?_, ?_⟩
  · -- (a1) -∫ uᵀ S u = ½ tr(S q^bulk) for ANY traceless S
    intro R S u _ htr hu
    have htr' : S 0 0 + S 1 1 + S 2 2 = 0 := by
      simpa [Matrix.trace, Matrix.diag, Fin.sum_univ_three] using htr
    unfold bulkQuadTensor
    have hsm : hsInner S ((-2 : ℝ) • keTensorBall R u) = -2 * hsInner S (keTensorBall R u) := by
      simp only [m39_hsInner_expand, Matrix.smul_apply, smul_eq_mul]; ring
    rw [hsm]
    suffices hke : hsInner S (keTensorBall R u) = ballInt3D R (fun y => quadForm (u y) S) by
      rw [hke]; ring
    have hc_comp : ∀ i j : Fin 3, Continuous (fun y : Vec3 =>
        S i j * (u y i * u y j - (vecSqNorm (u y) / 3) * (if i = j then (1 : ℝ) else 0))) := fun i j => by
      have hi := (continuous_apply i).comp hu
      have hj := (continuous_apply j).comp hu
      have hsq := m39_cont_vecSqNorm hu
      fun_prop
    have hsum_ball : ∀ (f g : Vec3 → ℝ), Continuous f → Continuous g →
        ballInt3D R (fun y => f y + g y) = ballInt3D R f + ballInt3D R g :=
      fun f g hf hg => m39_ballInt3D_add R hf hg
    have hfin : ∀ (s : Finset (Fin 3 × Fin 3)) (F : Fin 3 × Fin 3 → Vec3 → ℝ),
        (∀ p ∈ s, Continuous (F p)) →
        ballInt3D R (fun y => ∑ p ∈ s, F p y) = ∑ p ∈ s, ballInt3D R (F p) := by
      intro s
      induction s using Finset.cons_induction with
      | empty =>
        intro F _; simp only [Finset.sum_empty]
        unfold ballInt3D; simp
      | cons a s ha ih =>
        intro F hF
        simp only [Finset.sum_cons]
        rw [hsum_ball (F a) (fun y => ∑ p ∈ s, F p y) (hF a (Finset.mem_cons_self a s))
          (continuous_finsetSum s fun p hp => hF p (Finset.mem_cons_of_mem hp))]
        rw [ih F fun p hp => hF p (Finset.mem_cons_of_mem hp)]
    have hpt : (fun y : Vec3 => quadForm (u y) S) =
        fun y => ∑ p : Fin 3 × Fin 3,
          S p.1 p.2 * (u y p.1 * u y p.2 - (vecSqNorm (u y) / 3) * (if p.1 = p.2 then (1 : ℝ) else 0)) := by
      funext y
      rw [Fintype.sum_prod_type]
      simp only [quadForm, Fin.sum_univ_three, ↓reduceIte,
        show (0 : Fin 3) ≠ 1 by decide, show (0 : Fin 3) ≠ 2 by decide,
        show (1 : Fin 3) ≠ 0 by decide, show (1 : Fin 3) ≠ 2 by decide,
        show (2 : Fin 3) ≠ 0 by decide, show (2 : Fin 3) ≠ 1 by decide]
      linear_combination (vecSqNorm (u y) / 3) * htr'
    rw [hpt, hfin Finset.univ _ (fun p _ => hc_comp p.1 p.2)]
    rw [Fintype.sum_prod_type]
    simp only [m39_hsInner_expand, keTensorBall, Matrix.of_apply, Fin.sum_univ_three]
    simp_rw [m39_ballInt3D_const_mul]
    ring
  · -- (a2) Exact full nonlinear 3D NS pointwise HasGrad3D energy law in arbitrary traceless S
    intro u0 u1 u2 p A S gp dudt lapU ν x y z
    dsimp only
    intro hu0 hu1 hu2 hp hStr hAtr hlap0 hlap1 hlap2 hNS
    obtain ⟨dA00, dA01, dA02, hdA00, hdA01, hdA02, hL0⟩ := hlap0
    obtain ⟨dA10, dA11, dA12, hdA10, hdA11, hdA12, hL1⟩ := hlap1
    obtain ⟨dA20, dA21, dA22, hdA20, hdA21, hdA22, hL2⟩ := hlap2
    have hStr' : S 0 0 + S 1 1 + S 2 2 = 0 := by
      simpa [Matrix.trace, Matrix.diag, Fin.sum_univ_three] using hStr
    have hAtr' : A x y z 0 0 + A x y z 1 1 + A x y z 2 2 = 0 := by
      simpa [Matrix.trace, Matrix.diag, Fin.sum_univ_three] using hAtr
    have hke_x : HasDerivAt (fun s => (1 / 2 : ℝ) * (u0 s y z ^ 2 + u1 s y z ^ 2 + u2 s y z ^ 2))
        (u0 x y z * A x y z 0 0 + u1 x y z * A x y z 1 0 + u2 x y z * A x y z 2 0) x := by
      refine ((((hu0.1.pow 2).add (hu1.1.pow 2)).add (hu2.1.pow 2)).const_mul (1 / 2 : ℝ)).congr_deriv ?_; ring
    have hke_y : HasDerivAt (fun s => (1 / 2 : ℝ) * (u0 x s z ^ 2 + u1 x s z ^ 2 + u2 x s z ^ 2))
        (u0 x y z * A x y z 0 1 + u1 x y z * A x y z 1 1 + u2 x y z * A x y z 2 1) y := by
      refine ((((hu0.2.1.pow 2).add (hu1.2.1.pow 2)).add (hu2.2.1.pow 2)).const_mul (1 / 2 : ℝ)).congr_deriv ?_; ring
    have hke_z : HasDerivAt (fun s => (1 / 2 : ℝ) * (u0 x y s ^ 2 + u1 x y s ^ 2 + u2 x y s ^ 2))
        (u0 x y z * A x y z 0 2 + u1 x y z * A x y z 1 2 + u2 x y z * A x y z 2 2) z := by
      refine ((((hu0.2.2.pow 2).add (hu1.2.2.pow 2)).add (hu2.2.2.pow 2)).const_mul (1 / 2 : ℝ)).congr_deriv ?_; ring
    have hU0_x : HasDerivAt (fun s => S 0 0 * s + S 0 1 * y + S 0 2 * z + u0 s y z)
        (S 0 0 + A x y z 0 0) x := by
      have hd := ((((hasDerivAt_id x).const_mul (S 0 0)).add_const (S 0 1 * y)).add_const (S 0 2 * z)).add hu0.1
      refine hd.congr_deriv ?_; ring
    have hU1_y : HasDerivAt (fun s => S 1 0 * x + S 1 1 * s + S 1 2 * z + u1 x s z)
        (S 1 1 + A x y z 1 1) y := by
      have hd := ((((hasDerivAt_const y (S 1 0 * x)).add ((hasDerivAt_id y).const_mul (S 1 1))).add_const (S 1 2 * z))).add hu1.2.1
      refine hd.congr_deriv ?_; ring
    have hU2_z : HasDerivAt (fun s => S 2 0 * x + S 2 1 * y + S 2 2 * s + u2 x y s)
        (S 2 2 + A x y z 2 2) z := by
      have hd := (((hasDerivAt_const z (S 2 0 * x + S 2 1 * y)).add ((hasDerivAt_id z).const_mul (S 2 2)))).add hu2.2.2
      refine (hd.congr_of_eventuallyEq (Filter.Eventually.of_forall fun s => by
        simp only [Pi.add_apply, id_eq])).congr_deriv ?_; ring
    have hF0 : HasDerivAt (fun s =>
        (1 / 2 : ℝ) * vecSqNorm ![u0 s y z, u1 s y z, u2 s y z] *
          ((S *ᵥ ![s, y, z] + ![u0 s y z, u1 s y z, u2 s y z]) 0) +
        p s y z * u0 s y z -
        ν * (u0 s y z * A s y z 0 0 + u1 s y z * A s y z 1 0 + u2 s y z * A s y z 2 0))
        ((u0 x y z * A x y z 0 0 + u1 x y z * A x y z 1 0 + u2 x y z * A x y z 2 0) *
            (S 0 0 * x + S 0 1 * y + S 0 2 * z + u0 x y z) +
          ((1 / 2 : ℝ) * (u0 x y z ^ 2 + u1 x y z ^ 2 + u2 x y z ^ 2)) * (S 0 0 + A x y z 0 0) +
          (gp 0 * u0 x y z + p x y z * A x y z 0 0) -
          ν * ((A x y z 0 0 * A x y z 0 0 + u0 x y z * dA00) +
               (A x y z 1 0 * A x y z 1 0 + u1 x y z * dA10) +
               (A x y z 2 0 * A x y z 2 0 + u2 x y z * dA20))) x := by
      have hd := ((hke_x.mul hU0_x).add (hp.1.mul hu0.1)).sub
        ((((hu0.1.mul hdA00).add (hu1.1.mul hdA10)).add (hu2.1.mul hdA20)).const_mul ν)
      refine (hd.congr_of_eventuallyEq (Filter.Eventually.of_forall fun s => by
        simp only [Pi.sub_apply, Pi.add_apply, Pi.mul_apply, m39_vecSqNorm_expand, Matrix.mulVec,
          dotProduct, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.head_cons, Matrix.tail_cons])).congr_deriv ?_; ring
    have hF1 : HasDerivAt (fun s =>
        (1 / 2 : ℝ) * vecSqNorm ![u0 x s z, u1 x s z, u2 x s z] *
          ((S *ᵥ ![x, s, z] + ![u0 x s z, u1 x s z, u2 x s z]) 1) +
        p x s z * u1 x s z -
        ν * (u0 x s z * A x s z 0 1 + u1 x s z * A x s z 1 1 + u2 x s z * A x s z 2 1))
        ((u0 x y z * A x y z 0 1 + u1 x y z * A x y z 1 1 + u2 x y z * A x y z 2 1) *
            (S 1 0 * x + S 1 1 * y + S 1 2 * z + u1 x y z) +
          ((1 / 2 : ℝ) * (u0 x y z ^ 2 + u1 x y z ^ 2 + u2 x y z ^ 2)) * (S 1 1 + A x y z 1 1) +
          (gp 1 * u1 x y z + p x y z * A x y z 1 1) -
          ν * ((A x y z 0 1 * A x y z 0 1 + u0 x y z * dA01) +
               (A x y z 1 1 * A x y z 1 1 + u1 x y z * dA11) +
               (A x y z 2 1 * A x y z 2 1 + u2 x y z * dA21))) y := by
      have hd := ((hke_y.mul hU1_y).add (hp.2.1.mul hu1.2.1)).sub
        ((((hu0.2.1.mul hdA01).add (hu1.2.1.mul hdA11)).add (hu2.2.1.mul hdA21)).const_mul ν)
      refine (hd.congr_of_eventuallyEq (Filter.Eventually.of_forall fun s => by
        simp only [Pi.sub_apply, Pi.add_apply, Pi.mul_apply, m39_vecSqNorm_expand, Matrix.mulVec,
          dotProduct, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.head_cons, Matrix.tail_cons])).congr_deriv ?_; ring
    have hF2 : HasDerivAt (fun s =>
        (1 / 2 : ℝ) * vecSqNorm ![u0 x y s, u1 x y s, u2 x y s] *
          ((S *ᵥ ![x, y, s] + ![u0 x y s, u1 x y s, u2 x y s]) 2) +
        p x y s * u2 x y s -
        ν * (u0 x y s * A x y s 0 2 + u1 x y s * A x y s 1 2 + u2 x y s * A x y s 2 2))
        ((u0 x y z * A x y z 0 2 + u1 x y z * A x y z 1 2 + u2 x y z * A x y z 2 2) *
            (S 2 0 * x + S 2 1 * y + S 2 2 * z + u2 x y z) +
          ((1 / 2 : ℝ) * (u0 x y z ^ 2 + u1 x y z ^ 2 + u2 x y z ^ 2)) * (S 2 2 + A x y z 2 2) +
          (gp 2 * u2 x y z + p x y z * A x y z 2 2) -
          ν * ((A x y z 0 2 * A x y z 0 2 + u0 x y z * dA02) +
               (A x y z 1 2 * A x y z 1 2 + u1 x y z * dA12) +
               (A x y z 2 2 * A x y z 2 2 + u2 x y z * dA22))) z := by
      have hd := ((hke_z.mul hU2_z).add (hp.2.2.mul hu2.2.2)).sub
        ((((hu0.2.2.mul hdA02).add (hu1.2.2.mul hdA12)).add (hu2.2.2.mul hdA22)).const_mul ν)
      refine (hd.congr_of_eventuallyEq (Filter.Eventually.of_forall fun s => by
        simp only [Pi.sub_apply, Pi.add_apply, Pi.mul_apply, m39_vecSqNorm_expand, Matrix.mulVec,
          dotProduct, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.head_cons, Matrix.tail_cons])).congr_deriv ?_; ring
    refine ⟨_, _, _, hF0, hF1, hF2, ?_⟩
    have hNS0 := congr_fun hNS 0
    have hNS1 := congr_fun hNS 1
    have hNS2 := congr_fun hNS 2
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.mulVec, dotProduct, Fin.sum_univ_three,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
      at hNS0 hNS1 hNS2
    simp only [m39_vecDot_expand, quadForm, Fin.sum_univ_three,
      m39_hsNormSq_expand, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons]
    linear_combination u0 x y z * hNS0 + u1 x y z * hNS1 + u2 x y z * hNS2 +
      ((1 / 2 : ℝ) * (u0 x y z ^ 2 + u1 x y z ^ 2 + u2 x y z ^ 2)) * (hStr' + hAtr') +
      p x y z * hAtr' - (ν * u0 x y z) * hL0 - (ν * u1 x y z) * hL1 - (ν * u2 x y z) * hL2
  · -- (a3) Exact time-integrated duality law + stealth & helpful-back-reaction corollaries
    intro t₀ t₁ ν E_d trSq D_d F_tot ht hν hctr hcD hcF hDnn hderiv
    have hi1 : IntervalIntegrable (fun t => (1 / 2 : ℝ) * trSq t) volume t₀ t₁ :=
      (continuous_const.mul hctr).intervalIntegrable t₀ t₁
    have hi2 : IntervalIntegrable (fun t => ν * D_d t) volume t₀ t₁ :=
      (continuous_const.mul hcD).intervalIntegrable t₀ t₁
    have hi12 : IntervalIntegrable (fun t => (1 / 2 : ℝ) * trSq t - ν * D_d t) volume t₀ t₁ :=
      hi1.sub hi2
    have hi3 : IntervalIntegrable F_tot volume t₀ t₁ := hcF.intervalIntegrable t₀ t₁
    have hftc : (∫ t in t₀..t₁, ((1 / 2 : ℝ) * trSq t - ν * D_d t + F_tot t)) = E_d t₁ - E_d t₀ :=
      intervalIntegral.integral_eq_sub_of_hasDerivAt hderiv (hi12.add hi3)
    rw [intervalIntegral.integral_add hi12 hi3, intervalIntegral.integral_sub hi1 hi2,
        intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul] at hftc
    have hmain : (∫ t in t₀..t₁, trSq t) =
        2 * (E_d t₁ - E_d t₀) + 2 * ν * (∫ t in t₀..t₁, D_d t) - 2 * (∫ t in t₀..t₁, F_tot t) := by
      linarith
    refine ⟨hmain, fun hF0 => ?_⟩
    have hintF : (∫ t in t₀..t₁, F_tot t) = 0 := by
      rw [intervalIntegral.integral_congr hF0, intervalIntegral.integral_zero]
    have hloc : (∫ t in t₀..t₁, trSq t) = 2 * (E_d t₁ - E_d t₀) + 2 * ν * (∫ t in t₀..t₁, D_d t) := by
      rw [hintF] at hmain; linarith
    have hintD_nn : 0 ≤ ∫ t in t₀..t₁, D_d t :=
      intervalIntegral.integral_nonneg ht fun t ht' => hDnn t (by rwa [Set.uIcc_of_le ht])
    refine ⟨hloc, fun hst => ?_, fun hle => ?_, fun hlt hneg => ?_⟩
    · have hintS : (∫ t in t₀..t₁, trSq t) = 0 := by
        rw [intervalIntegral.integral_congr hst, intervalIntegral.integral_zero]
      have hνD : 0 ≤ ν * (∫ t in t₀..t₁, D_d t) := mul_nonneg hν hintD_nn
      linarith
    · have hintS : (∫ t in t₀..t₁, trSq t) ≤ 0 := by
        have hnn : 0 ≤ ∫ t in t₀..t₁, -trSq t :=
          intervalIntegral.integral_nonneg ht fun t ht' => by linarith [hle t (by rwa [Set.uIcc_of_le ht])]
        rw [intervalIntegral.integral_neg] at hnn; linarith
      linarith
    · have hpos_neg : 0 < ∫ t in t₀..t₁, -trSq t :=
        intervalIntegral.integral_pos hlt (hctr.neg.continuousOn)
          (fun t ht' => le_of_lt (neg_pos.mpr (hneg t ⟨le_of_lt ht'.1, ht'.2⟩)))
          ⟨t₁, ⟨le_of_lt hlt, le_refl t₁⟩, neg_pos.mpr (hneg t₁ ⟨le_of_lt hlt, le_refl t₁⟩)⟩
      rw [intervalIntegral.integral_neg] at hpos_neg
      have hνD : 0 ≤ ν * (∫ t in t₀..t₁, D_d t) := mul_nonneg hν hintD_nn
      linarith

private lemma m39_rdt_init_decomp (s₁ β_S E₀ : ℝ) :
    triaxialRdtIsoEnergy s₁ β_S E₀ 0 = E₀ ∧
    (∀ t : ℝ,
      let s0 := s₁
      let s1 := s₁ * β_S
      let s2 := -s₁ * (1 + β_S)
      let u0 := Real.exp (-2 * s0 * t) - 1
      let u1 := Real.exp (-2 * s1 * t) - 1
      let u2 := Real.exp (-2 * s2 * t) - 1
      triaxialRdtIsoEnergy s₁ β_S E₀ t - E₀ =
        (E₀ / 2) * ((2 / 3 : ℝ) * (u0 + u1 + u2) - (1 / 5 : ℝ) * (u0 ^ 2 + u1 ^ 2 + u2 ^ 2) +
          (1 / 15 : ℝ) * (u0 + u1 + u2) ^ 2 +
          (1 / (4 * Real.pi)) * unitSphereInt (fun k =>
            let P := u0 * k 0 ^ 2 + u1 * k 1 ^ 2 + u2 * k 2 ^ 2
            let Q := u0 ^ 2 * k 0 ^ 2 + u1 ^ 2 * k 1 ^ 2 + u2 ^ 2 * k 2 ^ 2
            P * (Q - P ^ 2) / (1 + P)))) := by
  set s0 := s₁
  set s1 := s₁ * β_S
  set s2 := -s₁ * (1 + β_S)
  have hS_one : unitSphereInt (fun _ => (1 : ℝ)) = 4 * Real.pi := by
    unfold unitSphereInt; simp [intervalIntegral.integral_const, smul_eq_mul]; ring
  have hS_k2 : ∀ c0 c1 c2 : ℝ,
      unitSphereInt (fun k => c0 * k 0 ^ 2 + c1 * k 1 ^ 2 + c2 * k 2 ^ 2) =
      (4 * Real.pi / 3) * (c0 + c1 + c2) := by
    intro c0 c1 c2; unfold unitSphereInt
    have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
        (∫ φ in (0 : ℝ)..(2 * Real.pi),
          c0 * sphUnitVec μ φ 0 ^ 2 + c1 * sphUnitVec μ φ 1 ^ 2 + c2 * sphUnitVec μ φ 2 ^ 2) =
        (Real.pi * (c0 + c1)) * (1 - μ ^ 2) + (2 * Real.pi * c2) * μ ^ 2 := by
      intro μ hμ
      have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
      have hs2 : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith)
      have hpt : ∀ φ : ℝ,
          c0 * sphUnitVec μ φ 0 ^ 2 + c1 * sphUnitVec μ φ 1 ^ 2 + c2 * sphUnitVec μ φ 2 ^ 2 =
          (c0 * (1 - μ ^ 2)) * (Real.cos φ) ^ 2 + (c1 * (1 - μ ^ 2)) * (Real.sin φ) ^ 2 + c2 * μ ^ 2 := fun φ => by
        simp only [sphUnitVec, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.head_cons, Matrix.tail_cons]
        linear_combination (c0 * (Real.cos φ) ^ 2 + c1 * (Real.sin φ) ^ 2) * hs2
      simp_rw [hpt]
      rw [intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
            (Continuous.intervalIntegrable (by fun_prop) _ _),
          intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
            (Continuous.intervalIntegrable (by fun_prop) _ _),
          intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
          intervalIntegral.integral_const, smul_eq_mul,
          m39_int_cos_sq_2pi, m39_int_sin_sq_2pi]; ring
    rw [intervalIntegral.integral_congr hμ,
      intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
      intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_const, smul_eq_mul, m39_int_mu_even 1]
    norm_num; ring
  have hS_P2 : ∀ u0 u1 u2 : ℝ,
      unitSphereInt (fun k => (u0 * k 0 ^ 2 + u1 * k 1 ^ 2 + u2 * k 2 ^ 2) ^ 2) =
      (4 * Real.pi / 15) * (3 * (u0 ^ 2 + u1 ^ 2 + u2 ^ 2) + 2 * (u0 * u1 + u0 * u2 + u1 * u2)) := by
    intro u0 u1 u2; unfold unitSphereInt
    have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
        (∫ φ in (0 : ℝ)..(2 * Real.pi),
          (u0 * sphUnitVec μ φ 0 ^ 2 + u1 * sphUnitVec μ φ 1 ^ 2 + u2 * sphUnitVec μ φ 2 ^ 2) ^ 2) =
        (Real.pi / 4) * (3 * u0 ^ 2 + 2 * u0 * u1 + 3 * u1 ^ 2) * (1 - 2 * μ ^ 2 + μ ^ 4) +
        (2 * Real.pi * u2 * (u0 + u1)) * (μ ^ 2 - μ ^ 4) + (2 * Real.pi * u2 ^ 2) * μ ^ 4 := by
      intro μ hμ
      have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
      set s := Real.sqrt (1 - μ ^ 2)
      have hs2 : s ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith)
      have hs4 : s ^ 4 = (1 - μ ^ 2) ^ 2 := by rw [show s ^ 4 = (s ^ 2) ^ 2 by ring, hs2]
      have hpt : ∀ φ : ℝ,
          (u0 * sphUnitVec μ φ 0 ^ 2 + u1 * sphUnitVec μ φ 1 ^ 2 + u2 * sphUnitVec μ φ 2 ^ 2) ^ 2 =
          ((u0 ^ 2 * s ^ 4) * (Real.cos φ) ^ 4 + (u1 ^ 2 * s ^ 4) * (Real.sin φ) ^ 4) +
          ((2 * u0 * u1 * s ^ 4) * ((Real.cos φ) ^ 2 * (Real.sin φ) ^ 2) +
            ((2 * u0 * u2 * s ^ 2 * μ ^ 2) * (Real.cos φ) ^ 2 +
              ((2 * u1 * u2 * s ^ 2 * μ ^ 2) * (Real.sin φ) ^ 2 + u2 ^ 2 * μ ^ 4))) := fun φ => by
        simp only [sphUnitVec, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.head_cons, Matrix.tail_cons]; dsimp [s]; ring
      simp_rw [hpt]
      rw [intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
            (Continuous.intervalIntegrable (by fun_prop) _ _),
          intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
            (Continuous.intervalIntegrable (by fun_prop) _ _),
          intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
            (Continuous.intervalIntegrable (by fun_prop) _ _),
          intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
            (Continuous.intervalIntegrable (by fun_prop) _ _),
          intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
            (Continuous.intervalIntegrable (by fun_prop) _ _),
          intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
          intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
          intervalIntegral.integral_const_mul, intervalIntegral.integral_const, smul_eq_mul,
          m39_int_cos4_2pi, m39_int_sin4_2pi, m39_int_cos2_sin2_2pi, m39_int_cos_sq_2pi, m39_int_sin_sq_2pi]
      linear_combination ((Real.pi / 4) * (3 * u0 ^ 2 + 2 * u0 * u1 + 3 * u1 ^ 2)) * hs4 +
        (2 * Real.pi * u2 * (u0 + u1) * μ ^ 2) * hs2
    rw [intervalIntegral.integral_congr hμ,
      intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
      intervalIntegral.integral_const_mul,
      intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_const, smul_eq_mul, intervalIntegral.integral_const_mul,
      m39_int_mu_even 1, m39_int_mu_even 2]
    norm_num; ring
  have hE0 : triaxialRdtIsoEnergy s₁ β_S E₀ 0 = E₀ := by
    unfold triaxialRdtIsoEnergy
    simp only [mul_zero, Real.exp_zero, one_pow, one_mul]
    have hcongr : unitSphereInt (fun k => (k 0 ^ 2 + k 1 ^ 2 + k 2 ^ 2) / (k 0 ^ 2 + k 1 ^ 2 + k 2 ^ 2)) =
        unitSphereInt (fun _ => (1 : ℝ)) := by
      unfold unitSphereInt
      apply intervalIntegral.integral_congr; intro μ hμ
      apply intervalIntegral.integral_congr; intro φ _
      have hsq := m39_sphUnitVec_sqNorm hμ φ
      rw [m39_vecSqNorm_expand] at hsq
      dsimp only; rw [hsq, div_self one_ne_zero]
    rw [hcongr, hS_one]
    field_simp [ne_of_gt Real.pi_pos]; ring
  refine ⟨hE0, fun t => ?_⟩
  dsimp only
  set A0 := Real.exp (-2 * s0 * t)
  set A1 := Real.exp (-2 * s1 * t)
  set A2 := Real.exp (-2 * s2 * t)
  set u0 := A0 - 1
  set u1 := A1 - 1
  set u2 := A2 - 1
  have hA2_eq : Real.exp (2 * s₁ * (1 + β_S) * t) = A2 := by dsimp [A2, s2]; congr 1; ring
  have hA_pos : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1, ∀ φ : ℝ,
      0 < A0 * sphUnitVec μ φ 0 ^ 2 + A1 * sphUnitVec μ φ 1 ^ 2 + A2 * sphUnitVec μ φ 2 ^ 2 := by
    intro μ hμ φ
    have hsq := m39_sphUnitVec_sqNorm hμ φ
    rw [m39_vecSqNorm_expand] at hsq
    set m := min A0 (min A1 A2)
    have hm_pos : 0 < m := lt_min (Real.exp_pos _) (lt_min (Real.exp_pos _) (Real.exp_pos _))
    have hge : m * (sphUnitVec μ φ 0 ^ 2 + sphUnitVec μ φ 1 ^ 2 + sphUnitVec μ φ 2 ^ 2) ≤
        A0 * sphUnitVec μ φ 0 ^ 2 + A1 * sphUnitVec μ φ 1 ^ 2 + A2 * sphUnitVec μ φ 2 ^ 2 := by
      have h0 : m ≤ A0 := min_le_left _ _
      have h1 : m ≤ A1 := le_trans (min_le_right _ _) (min_le_left _ _)
      have h2 : m ≤ A2 := le_trans (min_le_right _ _) (min_le_right _ _)
      nlinarith [sq_nonneg (sphUnitVec μ φ 0), sq_nonneg (sphUnitVec μ φ 1), sq_nonneg (sphUnitVec μ φ 2)]
    rw [hsq, mul_one] at hge; linarith
  have hpt' : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1, ∀ φ : ℝ,
      let k := sphUnitVec μ φ
      let P := u0 * k 0 ^ 2 + u1 * k 1 ^ 2 + u2 * k 2 ^ 2
      let Q := u0 ^ 2 * k 0 ^ 2 + u1 ^ 2 * k 1 ^ 2 + u2 ^ 2 * k 2 ^ 2
      (A0 ^ 2 * k 0 ^ 2 + A1 ^ 2 * k 1 ^ 2 + A2 ^ 2 * k 2 ^ 2) /
        (A0 * k 0 ^ 2 + A1 * k 1 ^ 2 + A2 * k 2 ^ 2) =
      (((1 + P) + Q) - P ^ 2) - P * (Q - P ^ 2) / (1 + P) := by
    intro μ hμ φ; dsimp only
    set k := sphUnitVec μ φ
    have hsq : k 0 ^ 2 + k 1 ^ 2 + k 2 ^ 2 = 1 := by
      simpa [m39_vecSqNorm_expand] using m39_sphUnitVec_sqNorm hμ φ
    have hA0 : A0 = 1 + u0 := by dsimp [u0]; ring
    have hA1 : A1 = 1 + u1 := by dsimp [u1]; ring
    have hA2 : A2 = 1 + u2 := by dsimp [u2]; ring
    have hden_pos := hA_pos μ hμ φ
    rw [hA0, hA1, hA2] at hden_pos ⊢
    have hden_eq : (1 + u0) * k 0 ^ 2 + (1 + u1) * k 1 ^ 2 + (1 + u2) * k 2 ^ 2 =
        1 + (u0 * k 0 ^ 2 + u1 * k 1 ^ 2 + u2 * k 2 ^ 2) := by linear_combination hsq
    have hnum_eq : (1 + u0) ^ 2 * k 0 ^ 2 + (1 + u1) ^ 2 * k 1 ^ 2 + (1 + u2) ^ 2 * k 2 ^ 2 =
        1 + 2 * (u0 * k 0 ^ 2 + u1 * k 1 ^ 2 + u2 * k 2 ^ 2) +
          (u0 ^ 2 * k 0 ^ 2 + u1 ^ 2 * k 1 ^ 2 + u2 ^ 2 * k 2 ^ 2) := by linear_combination hsq
    rw [hden_eq, hnum_eq]
    have hne : 1 + (u0 * k 0 ^ 2 + u1 * k 1 ^ 2 + u2 * k 2 ^ 2) ≠ 0 := by rw [← hden_eq]; exact ne_of_gt hden_pos
    field_simp [hne]; ring
  have hsplit_int : unitSphereInt (fun k =>
        (A0 ^ 2 * k 0 ^ 2 + A1 ^ 2 * k 1 ^ 2 + A2 ^ 2 * k 2 ^ 2) /
          (A0 * k 0 ^ 2 + A1 * k 1 ^ 2 + A2 * k 2 ^ 2)) =
      unitSphereInt (fun _ => (1 : ℝ)) +
      unitSphereInt (fun k => u0 * k 0 ^ 2 + u1 * k 1 ^ 2 + u2 * k 2 ^ 2) +
      unitSphereInt (fun k => u0 ^ 2 * k 0 ^ 2 + u1 ^ 2 * k 1 ^ 2 + u2 ^ 2 * k 2 ^ 2) -
      unitSphereInt (fun k => (u0 * k 0 ^ 2 + u1 * k 1 ^ 2 + u2 * k 2 ^ 2) ^ 2) -
      unitSphereInt (fun k =>
        let P := u0 * k 0 ^ 2 + u1 * k 1 ^ 2 + u2 * k 2 ^ 2
        let Q := u0 ^ 2 * k 0 ^ 2 + u1 ^ 2 * k 1 ^ 2 + u2 ^ 2 * k 2 ^ 2
        P * (Q - P ^ 2) / (1 + P)) := by
    unfold unitSphereInt
    have hcongr : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
        (∫ φ in (0 : ℝ)..(2 * Real.pi),
          (A0 ^ 2 * sphUnitVec μ φ 0 ^ 2 + A1 ^ 2 * sphUnitVec μ φ 1 ^ 2 + A2 ^ 2 * sphUnitVec μ φ 2 ^ 2) /
            (A0 * sphUnitVec μ φ 0 ^ 2 + A1 * sphUnitVec μ φ 1 ^ 2 + A2 * sphUnitVec μ φ 2 ^ 2)) =
        (∫ φ in (0 : ℝ)..(2 * Real.pi), (1 : ℝ)) +
        (∫ φ in (0 : ℝ)..(2 * Real.pi),
          u0 * sphUnitVec μ φ 0 ^ 2 + u1 * sphUnitVec μ φ 1 ^ 2 + u2 * sphUnitVec μ φ 2 ^ 2) +
        (∫ φ in (0 : ℝ)..(2 * Real.pi),
          u0 ^ 2 * sphUnitVec μ φ 0 ^ 2 + u1 ^ 2 * sphUnitVec μ φ 1 ^ 2 + u2 ^ 2 * sphUnitVec μ φ 2 ^ 2) -
        (∫ φ in (0 : ℝ)..(2 * Real.pi),
          (u0 * sphUnitVec μ φ 0 ^ 2 + u1 * sphUnitVec μ φ 1 ^ 2 + u2 * sphUnitVec μ φ 2 ^ 2) ^ 2) -
        (∫ φ in (0 : ℝ)..(2 * Real.pi),
          let k := sphUnitVec μ φ
          let P := u0 * k 0 ^ 2 + u1 * k 1 ^ 2 + u2 * k 2 ^ 2
          let Q := u0 ^ 2 * k 0 ^ 2 + u1 ^ 2 * k 1 ^ 2 + u2 ^ 2 * k 2 ^ 2
          P * (Q - P ^ 2) / (1 + P)) := by
      intro μ hμ
      have hcP : Continuous (fun φ : ℝ =>
          u0 * sphUnitVec μ φ 0 ^ 2 + u1 * sphUnitVec μ φ 1 ^ 2 + u2 * sphUnitVec μ φ 2 ^ 2) := by
        simp only [sphUnitVec, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.head_cons, Matrix.tail_cons]; fun_prop
      have hcQ : Continuous (fun φ : ℝ =>
          u0 ^ 2 * sphUnitVec μ φ 0 ^ 2 + u1 ^ 2 * sphUnitVec μ φ 1 ^ 2 + u2 ^ 2 * sphUnitVec μ φ 2 ^ 2) := by
        simp only [sphUnitVec, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.head_cons, Matrix.tail_cons]; fun_prop
      have hden_ne : ∀ φ : ℝ, 1 + (u0 * sphUnitVec μ φ 0 ^ 2 + u1 * sphUnitVec μ φ 1 ^ 2 +
          u2 * sphUnitVec μ φ 2 ^ 2) ≠ 0 := fun φ => by
        have hsq : sphUnitVec μ φ 0 ^ 2 + sphUnitVec μ φ 1 ^ 2 + sphUnitVec μ φ 2 ^ 2 = 1 := by
          simpa [m39_vecSqNorm_expand] using m39_sphUnitVec_sqNorm hμ φ
        have heq : 1 + (u0 * sphUnitVec μ φ 0 ^ 2 + u1 * sphUnitVec μ φ 1 ^ 2 + u2 * sphUnitVec μ φ 2 ^ 2) =
            A0 * sphUnitVec μ φ 0 ^ 2 + A1 * sphUnitVec μ φ 1 ^ 2 + A2 * sphUnitVec μ φ 2 ^ 2 := by
          dsimp [u0, u1, u2]; linear_combination -hsq
        rw [heq]; exact ne_of_gt (hA_pos μ hμ φ)
      have hcR : Continuous (fun φ : ℝ =>
          let k := sphUnitVec μ φ
          let P := u0 * k 0 ^ 2 + u1 * k 1 ^ 2 + u2 * k 2 ^ 2
          let Q := u0 ^ 2 * k 0 ^ 2 + u1 ^ 2 * k 1 ^ 2 + u2 ^ 2 * k 2 ^ 2
          P * (Q - P ^ 2) / (1 + P)) :=
        (hcP.mul (hcQ.sub (hcP.pow 2))).div (continuous_const.add hcP) hden_ne
      have hi1 : IntervalIntegrable (fun _ : ℝ => (1 : ℝ)) volume 0 (2 * Real.pi) :=
        continuous_const.intervalIntegrable _ _
      have hiP : IntervalIntegrable (fun φ : ℝ =>
          u0 * sphUnitVec μ φ 0 ^ 2 + u1 * sphUnitVec μ φ 1 ^ 2 + u2 * sphUnitVec μ φ 2 ^ 2) volume 0 (2 * Real.pi) :=
        hcP.intervalIntegrable _ _
      have hiQ : IntervalIntegrable (fun φ : ℝ =>
          u0 ^ 2 * sphUnitVec μ φ 0 ^ 2 + u1 ^ 2 * sphUnitVec μ φ 1 ^ 2 + u2 ^ 2 * sphUnitVec μ φ 2 ^ 2) volume 0 (2 * Real.pi) :=
        hcQ.intervalIntegrable _ _
      have hiP2 : IntervalIntegrable (fun φ : ℝ =>
          (u0 * sphUnitVec μ φ 0 ^ 2 + u1 * sphUnitVec μ φ 1 ^ 2 + u2 * sphUnitVec μ φ 2 ^ 2) ^ 2) volume 0 (2 * Real.pi) :=
        (hcP.pow 2).intervalIntegrable _ _
      have hiR : IntervalIntegrable _ volume 0 (2 * Real.pi) := hcR.intervalIntegrable 0 (2 * Real.pi)
      rw [intervalIntegral.integral_congr (fun φ _ => hpt' μ hμ φ),
        intervalIntegral.integral_sub (((hi1.add hiP).add hiQ).sub hiP2) hiR,
        intervalIntegral.integral_sub ((hi1.add hiP).add hiQ) hiP2,
        intervalIntegral.integral_add (hi1.add hiP) hiQ,
        intervalIntegral.integral_add hi1 hiP]
    have hcont_rem : ContinuousOn (fun μ : ℝ => ∫ φ in (0 : ℝ)..(2 * Real.pi),
        let k := sphUnitVec μ φ
        let P := u0 * k 0 ^ 2 + u1 * k 1 ^ 2 + u2 * k 2 ^ 2
        let Q := u0 ^ 2 * k 0 ^ 2 + u1 ^ 2 * k 1 ^ 2 + u2 ^ 2 * k 2 ^ 2
        P * (Q - P ^ 2) / (1 + P)) (Set.Icc (-1 : ℝ) 1) := by
      have hsp_cl : Continuous (fun s : ℝ × ℝ => sphUnitVec (max (-1) (min 1 s.1)) s.2) := by
        refine continuous_pi fun i => ?_
        fin_cases i
        · change Continuous (fun s : ℝ × ℝ => Real.sqrt (1 - (max (-1) (min 1 s.1)) ^ 2) * Real.cos s.2); fun_prop
        · change Continuous (fun s : ℝ × ℝ => Real.sqrt (1 - (max (-1) (min 1 s.1)) ^ 2) * Real.sin s.2); fun_prop
        · change Continuous (fun s : ℝ × ℝ => max (-1) (min 1 s.1)); fun_prop
      have hP_cl : Continuous (fun s : ℝ × ℝ =>
          u0 * (sphUnitVec (max (-1) (min 1 s.1)) s.2 0) ^ 2 +
          u1 * (sphUnitVec (max (-1) (min 1 s.1)) s.2 1) ^ 2 +
          u2 * (sphUnitVec (max (-1) (min 1 s.1)) s.2 2) ^ 2) := by
        have c0 := (continuous_apply 0).comp hsp_cl
        have c1 := (continuous_apply 1).comp hsp_cl
        have c2 := (continuous_apply 2).comp hsp_cl
        fun_prop
      have hQ_cl : Continuous (fun s : ℝ × ℝ =>
          u0 ^ 2 * (sphUnitVec (max (-1) (min 1 s.1)) s.2 0) ^ 2 +
          u1 ^ 2 * (sphUnitVec (max (-1) (min 1 s.1)) s.2 1) ^ 2 +
          u2 ^ 2 * (sphUnitVec (max (-1) (min 1 s.1)) s.2 2) ^ 2) := by
        have c0 := (continuous_apply 0).comp hsp_cl
        have c1 := (continuous_apply 1).comp hsp_cl
        have c2 := (continuous_apply 2).comp hsp_cl
        fun_prop
      have hden_cl : ∀ s : ℝ × ℝ, 1 + (u0 * (sphUnitVec (max (-1) (min 1 s.1)) s.2 0) ^ 2 +
          u1 * (sphUnitVec (max (-1) (min 1 s.1)) s.2 1) ^ 2 +
          u2 * (sphUnitVec (max (-1) (min 1 s.1)) s.2 2) ^ 2) ≠ 0 := fun s => by
        have hm : max (-1 : ℝ) (min 1 s.1) ∈ Set.uIcc (-1 : ℝ) 1 := by
          rw [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)]
          exact ⟨le_max_left _ _, max_le (by norm_num) (min_le_left _ _)⟩
        have hsq : sphUnitVec (max (-1) (min 1 s.1)) s.2 0 ^ 2 +
            sphUnitVec (max (-1) (min 1 s.1)) s.2 1 ^ 2 +
            sphUnitVec (max (-1) (min 1 s.1)) s.2 2 ^ 2 = 1 := by
          simpa [m39_vecSqNorm_expand] using m39_sphUnitVec_sqNorm hm s.2
        have heq : 1 + (u0 * sphUnitVec (max (-1) (min 1 s.1)) s.2 0 ^ 2 +
            u1 * sphUnitVec (max (-1) (min 1 s.1)) s.2 1 ^ 2 +
            u2 * sphUnitVec (max (-1) (min 1 s.1)) s.2 2 ^ 2) =
            A0 * sphUnitVec (max (-1) (min 1 s.1)) s.2 0 ^ 2 +
            A1 * sphUnitVec (max (-1) (min 1 s.1)) s.2 1 ^ 2 +
            A2 * sphUnitVec (max (-1) (min 1 s.1)) s.2 2 ^ 2 := by
          dsimp [u0, u1, u2]; linear_combination -hsq
        rw [heq]; exact ne_of_gt (hA_pos _ hm s.2)
      have hF_cl : Continuous (Function.uncurry fun (μ : ℝ) (φ : ℝ) =>
          let k := sphUnitVec (max (-1) (min 1 μ)) φ
          let P := u0 * k 0 ^ 2 + u1 * k 1 ^ 2 + u2 * k 2 ^ 2
          let Q := u0 ^ 2 * k 0 ^ 2 + u1 ^ 2 * k 1 ^ 2 + u2 ^ 2 * k 2 ^ 2
          P * (Q - P ^ 2) / (1 + P)) :=
        (hP_cl.mul (hQ_cl.sub (hP_cl.pow 2))).div (continuous_const.add hP_cl) hden_cl
      have hcont_full := intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
        (μ := volume) hF_cl 0 (2 * Real.pi)
      refine hcont_full.continuousOn.congr fun μ hμ => ?_
      apply intervalIntegral.integral_congr; intro φ _
      have hcl_eq : max (-1 : ℝ) (min 1 μ) = μ := by rw [min_eq_right hμ.2, max_eq_right hμ.1]
      dsimp only; rw [hcl_eq]
    have hcont_poly : ∀ (G : Vec3 → ℝ), Continuous G →
        Continuous (fun μ : ℝ => ∫ φ in (0 : ℝ)..(2 * Real.pi), G (sphUnitVec μ φ)) := fun G hG => by
      have hsp : Continuous (fun s : ℝ × ℝ => sphUnitVec s.1 s.2) := by
        refine continuous_pi fun i => ?_
        fin_cases i
        · change Continuous (fun s : ℝ × ℝ => Real.sqrt (1 - s.1 ^ 2) * Real.cos s.2); fun_prop
        · change Continuous (fun s : ℝ × ℝ => Real.sqrt (1 - s.1 ^ 2) * Real.sin s.2); fun_prop
        · change Continuous (fun s : ℝ × ℝ => s.1); fun_prop
      exact intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
        (f := fun μ φ => G (sphUnitVec μ φ)) (hG.comp hsp) 0 (2 * Real.pi)
    have hm1 : IntervalIntegrable (fun μ : ℝ => ∫ φ in (0 : ℝ)..(2 * Real.pi), (1 : ℝ)) volume (-1) 1 :=
      (hcont_poly (fun _ => 1) continuous_const).intervalIntegrable (-1) 1
    have hm2 : IntervalIntegrable (fun μ : ℝ => ∫ φ in (0 : ℝ)..(2 * Real.pi),
        u0 * sphUnitVec μ φ 0 ^ 2 + u1 * sphUnitVec μ φ 1 ^ 2 + u2 * sphUnitVec μ φ 2 ^ 2) volume (-1) 1 :=
      (hcont_poly (fun k => u0 * k 0 ^ 2 + u1 * k 1 ^ 2 + u2 * k 2 ^ 2) (by fun_prop)).intervalIntegrable (-1) 1
    have hm3 : IntervalIntegrable (fun μ : ℝ => ∫ φ in (0 : ℝ)..(2 * Real.pi),
        u0 ^ 2 * sphUnitVec μ φ 0 ^ 2 + u1 ^ 2 * sphUnitVec μ φ 1 ^ 2 + u2 ^ 2 * sphUnitVec μ φ 2 ^ 2) volume (-1) 1 :=
      (hcont_poly (fun k => u0 ^ 2 * k 0 ^ 2 + u1 ^ 2 * k 1 ^ 2 + u2 ^ 2 * k 2 ^ 2) (by fun_prop)).intervalIntegrable (-1) 1
    have hm4 : IntervalIntegrable (fun μ : ℝ => ∫ φ in (0 : ℝ)..(2 * Real.pi),
        (u0 * sphUnitVec μ φ 0 ^ 2 + u1 * sphUnitVec μ φ 1 ^ 2 + u2 * sphUnitVec μ φ 2 ^ 2) ^ 2) volume (-1) 1 :=
      (hcont_poly (fun k => (u0 * k 0 ^ 2 + u1 * k 1 ^ 2 + u2 * k 2 ^ 2) ^ 2) (by fun_prop)).intervalIntegrable (-1) 1
    have hm5 : IntervalIntegrable _ volume (-1) 1 :=
      hcont_rem.intervalIntegrable_of_Icc (by norm_num : (-1 : ℝ) ≤ 1)
    rw [intervalIntegral.integral_congr hcongr,
      intervalIntegral.integral_sub (((hm1.add hm2).add hm3).sub hm4) hm5,
      intervalIntegral.integral_sub ((hm1.add hm2).add hm3) hm4,
      intervalIntegral.integral_add (hm1.add hm2) hm3,
      intervalIntegral.integral_add hm1 hm2]
  unfold triaxialRdtIsoEnergy
  dsimp only
  rw [hA2_eq, hsplit_int, hS_one, hS_k2 u0 u1 u2, hS_k2 (u0 ^ 2) (u1 ^ 2) (u2 ^ 2), hS_P2 u0 u1 u2]
  have hA_sum : A0 + A1 + A2 = 3 + (u0 + u1 + u2) := by dsimp [u0, u1, u2]; ring
  rw [hA_sum]
  field_simp [ne_of_gt Real.pi_pos]; ring

private lemma m39_rdt_rem_bound (s0 s1 s2 : ℝ) :
    let M := |s0| + |s1| + |s2| + 1
    ∀ t : ℝ, |t| ≤ 1 / (4 * M) →
      let u0 := Real.exp (-2 * s0 * t) - 1
      let u1 := Real.exp (-2 * s1 * t) - 1
      let u2 := Real.exp (-2 * s2 * t) - 1
      |(1 / (4 * Real.pi)) * unitSphereInt (fun k =>
          let P := u0 * k 0 ^ 2 + u1 * k 1 ^ 2 + u2 * k 2 ^ 2
          let Q := u0 ^ 2 * k 0 ^ 2 + u1 ^ 2 * k 1 ^ 2 + u2 ^ 2 * k 2 ^ 2
          P * (Q - P ^ 2) / (1 + P))| ≤ 128 * M ^ 3 * |t| ^ 3 := by
  intro M t ht u0 u1 u2
  have hM_pos : 0 < M := by dsimp [M]; positivity
  have hst_le : ∀ s : ℝ, |s| ≤ M → |-2 * s * t| ≤ 1 / 2 := fun s hs => by
    have h1 : |-2 * s * t| = 2 * |s| * |t| := by rw [abs_mul, abs_mul]; norm_num
    rw [h1]
    calc 2 * |s| * |t| ≤ 2 * M * (1 / (4 * M)) :=
          mul_le_mul (mul_le_mul_of_nonneg_left hs (by norm_num)) ht (abs_nonneg t) (by positivity)
      _ = 1 / 2 := by field_simp [ne_of_gt hM_pos]; ring
  have hu_le : ∀ s : ℝ, |s| ≤ M → |Real.exp (-2 * s * t) - 1| ≤ 4 * M * |t| := fun s hs => by
    have hx := hst_le s hs
    have hrem := m39_exp_quad_remainder (x := -2 * s * t) (by linarith)
    have habs : |Real.exp (-2 * s * t) - 1| ≤ |-2 * s * t| + |-2 * s * t| ^ 2 / 2 + |-2 * s * t| ^ 3 := by
      have htri := abs_add_le (Real.exp (-2 * s * t) - (1 + (-2 * s * t) + (-2 * s * t) ^ 2 / 2))
        ((-2 * s * t) + (-2 * s * t) ^ 2 / 2)
      have h1 : Real.exp (-2 * s * t) - (1 + (-2 * s * t) + (-2 * s * t) ^ 2 / 2) +
          ((-2 * s * t) + (-2 * s * t) ^ 2 / 2) = Real.exp (-2 * s * t) - 1 := by ring
      rw [h1] at htri
      have htri2 := abs_add_le (-2 * s * t) ((-2 * s * t) ^ 2 / 2)
      rw [abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 2), abs_pow] at htri2
      linarith
    have harg : |-2 * s * t| ≤ 2 * M * |t| := by
      rw [abs_mul, abs_mul]; norm_num
      exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hs (by norm_num)) (abs_nonneg t)
    have hpow2 : |-2 * s * t| ^ 2 / 2 ≤ |-2 * s * t| / 4 := by nlinarith [abs_nonneg (-2 * s * t)]
    have hpow3 : |-2 * s * t| ^ 3 ≤ |-2 * s * t| / 4 := by nlinarith [sq_nonneg (-2 * s * t), abs_nonneg (-2 * s * t)]
    have hMt_nn : 0 ≤ M * |t| := mul_nonneg (le_of_lt hM_pos) (abs_nonneg t)
    linarith
  have hu0 : |u0| ≤ 4 * M * |t| := hu_le s0 (by dsimp [M]; linarith [abs_nonneg s1, abs_nonneg s2])
  have hu1 : |u1| ≤ 4 * M * |t| := hu_le s1 (by dsimp [M]; linarith [abs_nonneg s0, abs_nonneg s2])
  have hu2 : |u2| ≤ 4 * M * |t| := hu_le s2 (by dsimp [M]; linarith [abs_nonneg s0, abs_nonneg s1])
  set g : Vec3 → ℝ := fun k =>
    let P := u0 * k 0 ^ 2 + u1 * k 1 ^ 2 + u2 * k 2 ^ 2
    let Q := u0 ^ 2 * k 0 ^ 2 + u1 ^ 2 * k 1 ^ 2 + u2 ^ 2 * k 2 ^ 2
    P * (Q - P ^ 2) / (1 + P)
  have hpt_bd : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1, ∀ φ : ℝ, |g (sphUnitVec μ φ)| ≤ 128 * M ^ 3 * |t| ^ 3 := by
    intro μ hμ φ; dsimp only [g]
    set k := sphUnitVec μ φ
    set P := u0 * k 0 ^ 2 + u1 * k 1 ^ 2 + u2 * k 2 ^ 2
    set Q := u0 ^ 2 * k 0 ^ 2 + u1 ^ 2 * k 1 ^ 2 + u2 ^ 2 * k 2 ^ 2
    have hsq : k 0 ^ 2 + k 1 ^ 2 + k 2 ^ 2 = 1 := by
      simpa [m39_vecSqNorm_expand] using m39_sphUnitVec_sqNorm hμ φ
    have hP_abs : |P| ≤ 4 * M * |t| := by
      have ht1 := abs_add_le (u0 * k 0 ^ 2 + u1 * k 1 ^ 2) (u2 * k 2 ^ 2)
      have ht2 := abs_add_le (u0 * k 0 ^ 2) (u1 * k 1 ^ 2)
      rw [abs_mul, abs_of_nonneg (sq_nonneg (k 2))] at ht1
      rw [abs_mul, abs_mul, abs_of_nonneg (sq_nonneg (k 0)), abs_of_nonneg (sq_nonneg (k 1))] at ht2
      have hsum : |u0| * k 0 ^ 2 + |u1| * k 1 ^ 2 + |u2| * k 2 ^ 2 ≤
          (4 * M * |t|) * (k 0 ^ 2 + k 1 ^ 2 + k 2 ^ 2) := by
        nlinarith [sq_nonneg (k 0), sq_nonneg (k 1), sq_nonneg (k 2)]
      rw [hsq, mul_one] at hsum; dsimp only [P]; linarith
    have hden_ge : (1 / 2 : ℝ) ≤ 1 + P := by
      have hA0 : 1 / 2 ≤ Real.exp (-2 * s0 * t) := by
        have := Real.add_one_le_exp (-2 * s0 * t)
        have hle := (abs_le.mp (hst_le s0 (by dsimp [M]; linarith [abs_nonneg s1, abs_nonneg s2]))).1
        linarith
      have hA1 : 1 / 2 ≤ Real.exp (-2 * s1 * t) := by
        have := Real.add_one_le_exp (-2 * s1 * t)
        have hle := (abs_le.mp (hst_le s1 (by dsimp [M]; linarith [abs_nonneg s0, abs_nonneg s2]))).1
        linarith
      have hA2 : 1 / 2 ≤ Real.exp (-2 * s2 * t) := by
        have := Real.add_one_le_exp (-2 * s2 * t)
        have hle := (abs_le.mp (hst_le s2 (by dsimp [M]; linarith [abs_nonneg s0, abs_nonneg s1]))).1
        linarith
      have hrew : 1 + P = Real.exp (-2 * s0 * t) * k 0 ^ 2 + Real.exp (-2 * s1 * t) * k 1 ^ 2 +
          Real.exp (-2 * s2 * t) * k 2 ^ 2 := by
        dsimp [P, u0, u1, u2]; linear_combination -hsq
      rw [hrew]; nlinarith [sq_nonneg (k 0), sq_nonneg (k 1), sq_nonneg (k 2)]
    have hQP_nn : 0 ≤ Q - P ^ 2 := by
      have hdiff : (k 0 ^ 2 + k 1 ^ 2 + k 2 ^ 2) * Q - P ^ 2 =
          k 0 ^ 2 * k 1 ^ 2 * (u0 - u1) ^ 2 + k 0 ^ 2 * k 2 ^ 2 * (u0 - u2) ^ 2 +
          k 1 ^ 2 * k 2 ^ 2 * (u1 - u2) ^ 2 := by dsimp [P, Q]; ring
      rw [hsq, one_mul] at hdiff
      have hnn : 0 ≤ k 0 ^ 2 * k 1 ^ 2 * (u0 - u1) ^ 2 + k 0 ^ 2 * k 2 ^ 2 * (u0 - u2) ^ 2 +
          k 1 ^ 2 * k 2 ^ 2 * (u1 - u2) ^ 2 := by positivity
      linarith
    have hQ_le : Q ≤ (4 * M * |t|) ^ 2 := by
      have h0 : u0 ^ 2 ≤ (4 * M * |t|) ^ 2 := by rw [← sq_abs u0]; exact pow_le_pow_left₀ (abs_nonneg _) hu0 2
      have h1 : u1 ^ 2 ≤ (4 * M * |t|) ^ 2 := by rw [← sq_abs u1]; exact pow_le_pow_left₀ (abs_nonneg _) hu1 2
      have h2 : u2 ^ 2 ≤ (4 * M * |t|) ^ 2 := by rw [← sq_abs u2]; exact pow_le_pow_left₀ (abs_nonneg _) hu2 2
      have h0' : u0 ^ 2 * k 0 ^ 2 ≤ (4 * M * |t|) ^ 2 * k 0 ^ 2 := mul_le_mul_of_nonneg_right h0 (sq_nonneg _)
      have h1' : u1 ^ 2 * k 1 ^ 2 ≤ (4 * M * |t|) ^ 2 * k 1 ^ 2 := mul_le_mul_of_nonneg_right h1 (sq_nonneg _)
      have h2' : u2 ^ 2 * k 2 ^ 2 ≤ (4 * M * |t|) ^ 2 * k 2 ^ 2 := mul_le_mul_of_nonneg_right h2 (sq_nonneg _)
      have hsum : u0 ^ 2 * k 0 ^ 2 + u1 ^ 2 * k 1 ^ 2 + u2 ^ 2 * k 2 ^ 2 ≤
          (4 * M * |t|) ^ 2 * (k 0 ^ 2 + k 1 ^ 2 + k 2 ^ 2) := by linarith
      rw [hsq, mul_one] at hsum; exact hsum
    have hQP_le : Q - P ^ 2 ≤ (4 * M * |t|) ^ 2 := by linarith [sq_nonneg P]
    rw [abs_div, abs_mul, abs_of_nonneg hQP_nn, abs_of_pos (by linarith : 0 < 1 + P)]
    calc |P| * (Q - P ^ 2) / (1 + P)
        ≤ ((4 * M * |t|) * (4 * M * |t|) ^ 2) / (1 / 2) := by
          exact div_le_div₀ (by positivity)
            (mul_le_mul hP_abs hQP_le hQP_nn (by positivity)) (by norm_num) hden_ge
      _ = 128 * M ^ 3 * |t| ^ 3 := by ring
  change |(1 / (4 * Real.pi)) * unitSphereInt g| ≤ 128 * M ^ 3 * |t| ^ 3
  rw [abs_mul, abs_of_pos (by positivity : (0 : ℝ) < 1 / (4 * Real.pi))]
  have hmu_le : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
      |∫ φ in (0 : ℝ)..(2 * Real.pi), g (sphUnitVec μ φ)| ≤ 2 * Real.pi * (128 * M ^ 3 * |t| ^ 3) := fun μ hμ => by
    have h1 := intervalIntegral.norm_integral_le_of_norm_le_const (C := 128 * M ^ 3 * |t| ^ 3)
      (f := fun φ => g (sphUnitVec μ φ)) (a := (0 : ℝ)) (b := 2 * Real.pi)
      (fun φ _ => by rw [Real.norm_eq_abs]; exact hpt_bd μ hμ φ)
    rw [Real.norm_eq_abs, sub_zero, abs_of_pos (by positivity : 0 < 2 * Real.pi)] at h1
    linarith
  have hint_bd : |unitSphereInt g| ≤ 4 * Real.pi * (128 * M ^ 3 * |t| ^ 3) := by
    unfold unitSphereInt
    have h2 := intervalIntegral.norm_integral_le_of_norm_le_const (C := 2 * Real.pi * (128 * M ^ 3 * |t| ^ 3))
      (f := fun μ => ∫ φ in (0 : ℝ)..(2 * Real.pi), g (sphUnitVec μ φ)) (a := (-1 : ℝ)) (b := 1)
      (fun μ hμ => by rw [Real.norm_eq_abs]; exact hmu_le μ (Set.uIoc_subset_uIcc hμ))
    rw [Real.norm_eq_abs] at h2
    have habs2 : |(1 : ℝ) - (-1)| = 2 := by norm_num
    rw [habs2] at h2; linarith
  calc 1 / (4 * Real.pi) * |unitSphereInt g|
      ≤ 1 / (4 * Real.pi) * (4 * Real.pi * (128 * M ^ 3 * |t| ^ 3)) :=
        mul_le_mul_of_nonneg_left hint_bd (by positivity)
    _ = 128 * M ^ 3 * |t| ^ 3 := by field_simp [ne_of_gt Real.pi_pos]

private lemma thm114_part_b1_init :
    -- Triaxial strain tensor properties + exact E_iso(0) = E₀, Ė_iso(0) = 0, & universal (16/15) ‖S‖_F² E₀ breakdown
    (∀ (s₁ β_S : ℝ),
      let S := triaxialStrainMat s₁ β_S
      Sᵀ = S ∧ S.trace = 0 ∧ hsNormSq S = 2 * s₁ ^ 2 * (1 + β_S + β_S ^ 2)) ∧
    (∀ (s₁ β_S E₀ : ℝ),
      let S := triaxialStrainMat s₁ β_S
      triaxialRdtIsoEnergy s₁ β_S E₀ 0 = E₀ ∧
      HasDerivAt (triaxialRdtIsoEnergy s₁ β_S E₀) 0 0 ∧
      Tendsto (fun t => (triaxialRdtIsoEnergy s₁ β_S E₀ t - E₀) / t ^ 2)
        (nhdsWithin 0 {(0 : ℝ)}ᶜ) (nhds ((4 / 15 : ℝ) * hsNormSq S * E₀)) ∧
      Tendsto (fun t => 4 * (triaxialRdtIsoEnergy s₁ β_S E₀ t - E₀) / t ^ 2)
        (nhdsWithin 0 {(0 : ℝ)}ᶜ) (nhds ((16 / 15 : ℝ) * hsNormSq S * E₀))) := by
  have hS_props : ∀ (s₁ β_S : ℝ),
      let S := triaxialStrainMat s₁ β_S
      Sᵀ = S ∧ S.trace = 0 ∧ hsNormSq S = 2 * s₁ ^ 2 * (1 + β_S + β_S ^ 2) := fun s₁ β_S => by
    refine ⟨Matrix.diagonal_transpose _, ?_, ?_⟩
    · simp [triaxialStrainMat, Matrix.trace, Matrix.diag, Fin.sum_univ_three]; ring
    · simp [triaxialStrainMat, m39_hsNormSq_expand]; ring
  refine ⟨hS_props, ?_⟩
  intro s₁ β_S E₀
  dsimp only
  set S := triaxialStrainMat s₁ β_S
  set s0 := s₁
  set s1 := s₁ * β_S
  set s2 := -s₁ * (1 + β_S)
  have hs_sum : s0 + s1 + s2 = 0 := by dsimp [s0, s1, s2]; ring
  have hs_sq : s0 ^ 2 + s1 ^ 2 + s2 ^ 2 = hsNormSq S := by
    rw [(hS_props s₁ β_S).2.2]; dsimp [s0, s1, s2]; ring
  obtain ⟨hE0, hdecomp⟩ := m39_rdt_init_decomp s₁ β_S E₀
  -- Now take the exact t → 0 limit of (E_iso(t) - E₀)/t²!
  set M := |s0| + |s1| + |s2| + 1
  have hM_pos : 0 < M := by dsimp [M]; positivity
  set R_rem : ℝ → ℝ := fun t =>
    let u0 := Real.exp (-2 * s0 * t) - 1
    let u1 := Real.exp (-2 * s1 * t) - 1
    let u2 := Real.exp (-2 * s2 * t) - 1
    (1 / (4 * Real.pi)) * unitSphereInt (fun k =>
      let P := u0 * k 0 ^ 2 + u1 * k 1 ^ 2 + u2 * k 2 ^ 2
      let Q := u0 ^ 2 * k 0 ^ 2 + u1 ^ 2 * k 1 ^ 2 + u2 ^ 2 * k 2 ^ 2
      P * (Q - P ^ 2) / (1 + P))
  have hR_bound : ∀ t : ℝ, |t| ≤ 1 / (4 * M) → |R_rem t| ≤ 128 * M ^ 3 * |t| ^ 3 :=
    m39_rdt_rem_bound s0 s1 s2
  -- Limits of u_i(t)/t and (u0 + u1 + u2)/t² at t → 0
  have hu_div_t : ∀ s : ℝ,
      Tendsto (fun t : ℝ => (Real.exp (-2 * s * t) - 1) / t) (nhdsWithin 0 {(0 : ℝ)}ᶜ) (nhds (-2 * s)) := by
    intro s
    have hd : HasDerivAt (fun t : ℝ => Real.exp (-2 * s * t)) (-2 * s) 0 := by
      have h := ((hasDerivAt_id (0 : ℝ)).const_mul (-2 * s)).exp
      refine h.congr_deriv ?_; simp
    rw [hasDerivAt_iff_tendsto_slope_zero] at hd
    simpa [smul_eq_mul, div_eq_inv_mul] using hd
  have hsum_div_t2 :
      Tendsto (fun t : ℝ => ((Real.exp (-2 * s0 * t) - 1) + (Real.exp (-2 * s1 * t) - 1) +
          (Real.exp (-2 * s2 * t) - 1)) / t ^ 2)
        (nhdsWithin 0 {(0 : ℝ)}ᶜ) (nhds (2 * (s0 ^ 2 + s1 ^ 2 + s2 ^ 2))) := by
    rw [Metric.tendsto_nhdsWithin_nhds]
    intro ε hε
    refine ⟨min (1 / (4 * M)) (ε / (48 * M ^ 3)), lt_min (by positivity) (by positivity), fun t ht0 ht_dist => ?_⟩
    rw [Real.dist_eq, sub_zero] at ht_dist
    have ht_ne : t ≠ 0 := ht0
    have ht_le1 : |t| ≤ 1 / (4 * M) := le_of_lt (lt_of_lt_of_le ht_dist (min_le_left _ _))
    have ht_le2 : |t| < ε / (48 * M ^ 3) := lt_of_lt_of_le ht_dist (min_le_right _ _)
    have hrem : ∀ s : ℝ, |s| ≤ M →
        |Real.exp (-2 * s * t) - (1 + (-2 * s * t) + (-2 * s * t) ^ 2 / 2)| ≤ 8 * M ^ 3 * |t| ^ 3 := fun s hs => by
      have h1 : |-2 * s * t| ≤ 1 := by
        rw [abs_mul, abs_mul]; norm_num
        have := mul_le_mul (mul_le_mul_of_nonneg_left hs (by norm_num : (0 : ℝ) ≤ 2)) ht_le1 (abs_nonneg t) (by positivity)
        have hM1 : 2 * M * (1 / (4 * M)) = 1 / 2 := by field_simp [ne_of_gt hM_pos]; ring
        linarith
      have hr := m39_exp_quad_remainder h1
      have h2 : |-2 * s * t| ≤ 2 * M * |t| := by
        rw [abs_mul, abs_mul]; norm_num
        exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hs (by norm_num : (0 : ℝ) ≤ 2)) (abs_nonneg t)
      have h3 : |-2 * s * t| ^ 3 ≤ (2 * M * |t|) ^ 3 := pow_le_pow_left₀ (abs_nonneg _) h2 3
      linarith [show (2 * M * |t|) ^ 3 = 8 * M ^ 3 * |t| ^ 3 by ring]
    have hr0 := hrem s0 (by dsimp [M]; linarith [abs_nonneg s1, abs_nonneg s2])
    have hr1 := hrem s1 (by dsimp [M]; linarith [abs_nonneg s0, abs_nonneg s2])
    have hr2 := hrem s2 (by dsimp [M]; linarith [abs_nonneg s0, abs_nonneg s1])
    have hdiff : ((Real.exp (-2 * s0 * t) - 1) + (Real.exp (-2 * s1 * t) - 1) +
        (Real.exp (-2 * s2 * t) - 1)) / t ^ 2 - 2 * (s0 ^ 2 + s1 ^ 2 + s2 ^ 2) =
        ((Real.exp (-2 * s0 * t) - (1 + (-2 * s0 * t) + (-2 * s0 * t) ^ 2 / 2)) +
         (Real.exp (-2 * s1 * t) - (1 + (-2 * s1 * t) + (-2 * s1 * t) ^ 2 / 2)) +
         (Real.exp (-2 * s2 * t) - (1 + (-2 * s2 * t) + (-2 * s2 * t) ^ 2 / 2))) / t ^ 2 := by
      field_simp [ht_ne]; linear_combination (-2 * t) * hs_sum
    rw [Real.dist_eq, hdiff, abs_div, abs_of_pos (sq_pos_of_ne_zero ht_ne)]
    have hnum : |(Real.exp (-2 * s0 * t) - (1 + (-2 * s0 * t) + (-2 * s0 * t) ^ 2 / 2)) +
        (Real.exp (-2 * s1 * t) - (1 + (-2 * s1 * t) + (-2 * s1 * t) ^ 2 / 2)) +
        (Real.exp (-2 * s2 * t) - (1 + (-2 * s2 * t) + (-2 * s2 * t) ^ 2 / 2))| ≤ 24 * M ^ 3 * |t| ^ 3 := by
      have htri1 := abs_add_le
        ((Real.exp (-2 * s0 * t) - (1 + (-2 * s0 * t) + (-2 * s0 * t) ^ 2 / 2)) +
         (Real.exp (-2 * s1 * t) - (1 + (-2 * s1 * t) + (-2 * s1 * t) ^ 2 / 2)))
        (Real.exp (-2 * s2 * t) - (1 + (-2 * s2 * t) + (-2 * s2 * t) ^ 2 / 2))
      have htri2 := abs_add_le
        (Real.exp (-2 * s0 * t) - (1 + (-2 * s0 * t) + (-2 * s0 * t) ^ 2 / 2))
        (Real.exp (-2 * s1 * t) - (1 + (-2 * s1 * t) + (-2 * s1 * t) ^ 2 / 2))
      linarith
    calc _ ≤ (24 * M ^ 3 * |t| ^ 3) / t ^ 2 := div_le_div_of_nonneg_right hnum (sq_nonneg t)
      _ = 24 * M ^ 3 * |t| := by rw [← sq_abs t]; field_simp [abs_ne_zero.mpr ht_ne]
      _ < 24 * M ^ 3 * (ε / (48 * M ^ 3)) := mul_lt_mul_of_pos_left ht_le2 (by positivity)
      _ = ε / 2 := by field_simp [ne_of_gt hM_pos]; ring
      _ < ε := by linarith
  have hR_div_t2 : Tendsto (fun t : ℝ => R_rem t / t ^ 2) (nhdsWithin 0 {(0 : ℝ)}ᶜ) (nhds 0) := by
    rw [Metric.tendsto_nhdsWithin_nhds]
    intro ε hε
    refine ⟨min (1 / (4 * M)) (ε / (256 * M ^ 3)), lt_min (by positivity) (by positivity), fun t ht0 ht_dist => ?_⟩
    rw [Real.dist_eq, sub_zero] at ht_dist ⊢
    have ht_ne : t ≠ 0 := ht0
    have ht_le1 : |t| ≤ 1 / (4 * M) := le_of_lt (lt_of_lt_of_le ht_dist (min_le_left _ _))
    have ht_le2 : |t| < ε / (256 * M ^ 3) := lt_of_lt_of_le ht_dist (min_le_right _ _)
    rw [abs_div, abs_of_pos (sq_pos_of_ne_zero ht_ne)]
    calc |R_rem t| / t ^ 2 ≤ (128 * M ^ 3 * |t| ^ 3) / t ^ 2 :=
          div_le_div_of_nonneg_right (hR_bound t ht_le1) (sq_nonneg t)
      _ = 128 * M ^ 3 * |t| := by rw [← sq_abs t]; field_simp [abs_ne_zero.mpr ht_ne]
      _ < 128 * M ^ 3 * (ε / (256 * M ^ 3)) := mul_lt_mul_of_pos_left ht_le2 (by positivity)
      _ = ε / 2 := by field_simp [ne_of_gt hM_pos]; ring
      _ < ε := by linarith
  have hlim_t2 : Tendsto (fun t => (triaxialRdtIsoEnergy s₁ β_S E₀ t - E₀) / t ^ 2)
      (nhdsWithin 0 {(0 : ℝ)}ᶜ) (nhds ((4 / 15 : ℝ) * hsNormSq S * E₀)) := by
    have h0 := (hu_div_t s0).pow 2
    have h1 := (hu_div_t s1).pow 2
    have h2 := (hu_div_t s2).pow 2
    have hsq_lim := (h0.add h1).add h2
    have hsum_sq_lim : Tendsto (fun t : ℝ => (((Real.exp (-2 * s0 * t) - 1) +
        (Real.exp (-2 * s1 * t) - 1) + (Real.exp (-2 * s2 * t) - 1)) / t) ^ 2)
        (nhdsWithin 0 {(0 : ℝ)}ᶜ) (nhds 0) := by
      have hlin := ((hu_div_t s0).add (hu_div_t s1)).add (hu_div_t s2)
      have hpow := hlin.pow 2
      have h0eq : (-2 * s0 + -2 * s1 + -2 * s2) ^ 2 = 0 := by linear_combination (-2) * (-2 * s0 + -2 * s1 + -2 * s2) * hs_sum
      rw [h0eq] at hpow
      refine hpow.congr' (Filter.Eventually.of_forall fun t => ?_)
      dsimp only; ring
    have hcomb := (((hsum_div_t2.const_mul (2 / 3 : ℝ)).sub (hsq_lim.const_mul (1 / 5 : ℝ))).add
      (hsum_sq_lim.const_mul (1 / 15 : ℝ))).add hR_div_t2 |>.const_mul (E₀ / 2)
    have hval : (E₀ / 2) * ((2 / 3 : ℝ) * (2 * (s0 ^ 2 + s1 ^ 2 + s2 ^ 2)) -
        (1 / 5 : ℝ) * ((-2 * s0) ^ 2 + (-2 * s1) ^ 2 + (-2 * s2) ^ 2) + (1 / 15 : ℝ) * 0 + 0) =
        (4 / 15 : ℝ) * hsNormSq S * E₀ := by
      rw [← hs_sq]; ring
    rw [hval] at hcomb
    refine hcomb.congr' (eventually_nhdsWithin_of_forall fun t ht => ?_)
    have ht_ne : t ≠ 0 := ht
    dsimp only
    rw [hdecomp t]; dsimp only [R_rem, s0, s1, s2]; field_simp [ht_ne]
  have hderiv0 : HasDerivAt (triaxialRdtIsoEnergy s₁ β_S E₀) 0 0 := by
    rw [hasDerivAt_iff_tendsto_slope_zero, hE0]
    have ht_id : Tendsto (fun t : ℝ => t) (nhdsWithin 0 {(0 : ℝ)}ᶜ) (nhds 0) :=
      tendsto_nhdsWithin_of_tendsto_nhds tendsto_id
    have hprod := hlim_t2.mul ht_id
    rw [mul_zero] at hprod
    refine hprod.congr' (eventually_nhdsWithin_of_forall fun t ht => ?_)
    have ht_ne : t ≠ 0 := ht
    simp only [smul_eq_mul, zero_add]
    field_simp [ht_ne]
  have hlim4 : Tendsto (fun t => 4 * (triaxialRdtIsoEnergy s₁ β_S E₀ t - E₀) / t ^ 2)
      (nhdsWithin 0 {(0 : ℝ)}ᶜ) (nhds ((16 / 15 : ℝ) * hsNormSq S * E₀)) := by
    have h := hlim_t2.const_mul (4 : ℝ)
    rw [show (4 : ℝ) * ((4 / 15 : ℝ) * hsNormSq S * E₀) = (16 / 15 : ℝ) * hsNormSq S * E₀ by ring] at h
    refine h.congr' (Filter.Eventually.of_forall fun t => by ring)
  exact ⟨hE0, hderiv0, hlim_t2, hlim4⟩

private lemma thm114_part_b2_biaxial :
    -- Biaxial (β_S = +1): exact closed form, strict positivity Ė_iso(t) > 0 ∀ t > 0, & exact π/4 limit
    ∀ (s₁ E₀ : ℝ), 0 < s₁ → 0 < E₀ →
      (∀ t : ℝ, 0 < t →
        let v := Real.sqrt (Real.exp (6 * s₁ * t) - 1)
        triaxialRdtIsoEnergy s₁ 1 E₀ t =
          (E₀ / 2) * (Real.exp (-2 * s₁ * t) + (Real.exp (4 * s₁ * t) / v) * realArctan v) ∧
        ∃ dE : ℝ, HasDerivAt (triaxialRdtIsoEnergy s₁ 1 E₀) dE t ∧ 0 < dE) ∧
      Tendsto (fun t => triaxialRdtIsoEnergy s₁ 1 E₀ t * Real.exp (-s₁ * t))
        atTop (nhds ((Real.pi / 4) * E₀)) := by
  intro s₁ E₀ hs₁ hE₀
  have hclosed : ∀ t : ℝ, 0 < t →
      let v := Real.sqrt (Real.exp (6 * s₁ * t) - 1)
      triaxialRdtIsoEnergy s₁ 1 E₀ t =
        (E₀ / 2) * (Real.exp (-2 * s₁ * t) + (Real.exp (4 * s₁ * t) / v) * realArctan v) := by
    intro t ht; dsimp only
    set A0 := Real.exp (-2 * s₁ * t)
    set A2 := Real.exp (4 * s₁ * t)
    set r := Real.exp (6 * s₁ * t)
    set v := Real.sqrt (r - 1)
    have hr_gt1 : 1 < r := Real.one_lt_exp_iff.mpr (by positivity)
    have hv_pos : 0 < v := Real.sqrt_pos.mpr (by linarith)
    have hv_sq : v ^ 2 = r - 1 := Real.sq_sqrt (by linarith)
    have hA2_eq : A2 = A0 * r := by dsimp [A0, A2, r]; rw [← Real.exp_add]; congr 1; ring
    have hA_eq2 : Real.exp (2 * s₁ * (1 + (1 : ℝ)) * t) = A2 := by dsimp [A2]; congr 1; ring
    have hA_eq1 : Real.exp (-2 * (s₁ * (1 : ℝ)) * t) = A0 := by dsimp [A0]; ring_nf
    unfold triaxialRdtIsoEnergy; dsimp only
    rw [hA_eq1, hA_eq2]
    have hint_sph : unitSphereInt (fun k =>
          (A0 ^ 2 * k 0 ^ 2 + A0 ^ 2 * k 1 ^ 2 + A2 ^ 2 * k 2 ^ 2) /
            (A0 * k 0 ^ 2 + A0 * k 1 ^ 2 + A2 * k 2 ^ 2)) =
        4 * Real.pi * (A2 + A0 - (A2 / v) * realArctan v) := by
      unfold unitSphereInt
      have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
          (∫ φ in (0 : ℝ)..(2 * Real.pi),
            (A0 ^ 2 * sphUnitVec μ φ 0 ^ 2 + A0 ^ 2 * sphUnitVec μ φ 1 ^ 2 + A2 ^ 2 * sphUnitVec μ φ 2 ^ 2) /
              (A0 * sphUnitVec μ φ 0 ^ 2 + A0 * sphUnitVec μ φ 1 ^ 2 + A2 * sphUnitVec μ φ 2 ^ 2)) =
          2 * Real.pi * (A2 + A0 - A2 / (1 + v ^ 2 * μ ^ 2)) := by
        intro μ hμ
        have hpt : ∀ φ : ℝ,
            (A0 ^ 2 * sphUnitVec μ φ 0 ^ 2 + A0 ^ 2 * sphUnitVec μ φ 1 ^ 2 + A2 ^ 2 * sphUnitVec μ φ 2 ^ 2) /
              (A0 * sphUnitVec μ φ 0 ^ 2 + A0 * sphUnitVec μ φ 1 ^ 2 + A2 * sphUnitVec μ φ 2 ^ 2) =
            A2 + A0 - A2 / (1 + v ^ 2 * μ ^ 2) := fun φ => by
          have hsq : sphUnitVec μ φ 0 ^ 2 + sphUnitVec μ φ 1 ^ 2 + sphUnitVec μ φ 2 ^ 2 = 1 := by
            simpa [m39_vecSqNorm_expand] using m39_sphUnitVec_sqNorm hμ φ
          have hkz : sphUnitVec μ φ 2 = μ := by simp [sphUnitVec]
          rw [hkz] at hsq ⊢
          have hxy : sphUnitVec μ φ 0 ^ 2 + sphUnitVec μ φ 1 ^ 2 = 1 - μ ^ 2 := by linarith
          have hnum : A0 ^ 2 * sphUnitVec μ φ 0 ^ 2 + A0 ^ 2 * sphUnitVec μ φ 1 ^ 2 + A2 ^ 2 * μ ^ 2 =
              A0 ^ 2 * (1 - μ ^ 2) + A2 ^ 2 * μ ^ 2 := by linear_combination A0 ^ 2 * hxy
          have hden : A0 * sphUnitVec μ φ 0 ^ 2 + A0 * sphUnitVec μ φ 1 ^ 2 + A2 * μ ^ 2 =
              A0 * (1 + v ^ 2 * μ ^ 2) := by
            rw [hA2_eq, hv_sq]; linear_combination A0 * hxy
          rw [hnum, hden, hA2_eq]
          have hA0_ne : A0 ≠ 0 := ne_of_gt (Real.exp_pos _)
          have hd_ne : 1 + v ^ 2 * μ ^ 2 ≠ 0 := ne_of_gt (by positivity : 0 < 1 + v ^ 2 * μ ^ 2)
          field_simp [hA0_ne, hd_ne]
          rw [hv_sq]; ring
        simp_rw [hpt, intervalIntegral.integral_const, smul_eq_mul]; ring
      have hc_arc : Continuous (fun μ : ℝ => 1 / (1 + v ^ 2 * μ ^ 2)) :=
        continuous_const.div (continuous_const.add (continuous_const.mul (continuous_id.pow 2)))
          (fun μ => ne_of_gt (by positivity : 0 < 1 + v ^ 2 * μ ^ 2))
      have harc_int : (∫ μ in (-1 : ℝ)..1, 1 / (1 + v ^ 2 * μ ^ 2)) = (2 / v) * realArctan v := by
        have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
          (f := fun μ => (1 / v) * realArctan (v * μ))
          (f' := fun μ => 1 / (1 + v ^ 2 * μ ^ 2)) (a := (-1 : ℝ)) (b := 1)
          (fun μ _ => by
            have hd := ((m39_hasDerivAt_realArctan (v * μ)).comp μ ((hasDerivAt_id μ).const_mul v)).const_mul (1 / v)
            refine hd.congr_deriv ?_; field_simp [ne_of_gt hv_pos])
          (hc_arc.intervalIntegrable (-1) 1)
        rw [hftc, mul_one, mul_neg_one, m39_realArctan_neg]; ring
      have hc_inv : Continuous (fun μ : ℝ => A2 / (1 + v ^ 2 * μ ^ 2)) :=
        continuous_const.div (continuous_const.add (continuous_const.mul (continuous_id.pow 2)))
          (fun μ => ne_of_gt (by positivity : 0 < 1 + v ^ 2 * μ ^ 2))
      rw [intervalIntegral.integral_congr hμ, intervalIntegral.integral_const_mul,
        intervalIntegral.integral_sub (continuous_const.intervalIntegrable (-1) 1) (hc_inv.intervalIntegrable (-1) 1),
        intervalIntegral.integral_const, smul_eq_mul]
      have hpull : (∫ μ in (-1 : ℝ)..1, A2 / (1 + v ^ 2 * μ ^ 2)) = A2 * ∫ μ in (-1 : ℝ)..1, 1 / (1 + v ^ 2 * μ ^ 2) := by
        rw [← intervalIntegral.integral_const_mul]; apply intervalIntegral.integral_congr; intro μ _; ring
      rw [hpull, harc_int]; ring
    rw [hint_sph]
    change (E₀ / 2) * (A0 + A0 + A2 - 1 / (4 * Real.pi) * (4 * Real.pi * (A2 + A0 - A2 / v * realArctan v))) =
      (E₀ / 2) * (A0 + A2 / v * realArctan v)
    field_simp [ne_of_gt Real.pi_pos, ne_of_gt hv_pos]; ring
  -- Strict positivity of Ė_iso(t) for β_S = +1
  have hbi_ineq : ∀ v : ℝ, 0 < v → 0 < v * (v ^ 2 + 3) + (1 + v ^ 2) * (v ^ 2 - 3) * realArctan v := by
    intro v hv
    by_cases hv3 : 3 ≤ v ^ 2
    · have h1 : 0 ≤ (1 + v ^ 2) * (v ^ 2 - 3) * realArctan v :=
        mul_nonneg (mul_nonneg (by positivity) (by linarith)) (le_of_lt (m39_realArctan_pos hv))
      have h2 : 0 < v * (v ^ 2 + 3) := by positivity
      linarith
    · push Not at hv3
      set ψ : ℝ → ℝ := fun x => x * (3 + x ^ 2) / ((3 - x ^ 2) * (1 + x ^ 2)) - realArctan x
      have hψ0 : ψ 0 = 0 := by simp [ψ, m39_realArctan_zero]
      have hdψ : ∀ x ∈ Set.Icc (0 : ℝ) v,
          HasDerivAt ψ (16 * x ^ 4 / ((3 - x ^ 2) ^ 2 * (1 + x ^ 2) ^ 2)) x := by
        intro x hx
        have hx3 : 0 < 3 - x ^ 2 := by nlinarith [hx.1, hx.2]
        have hden_ne : (3 - x ^ 2) * (1 + x ^ 2) ≠ 0 := mul_ne_zero (ne_of_gt hx3) (by positivity)
        have hnum : HasDerivAt (fun s => s * (3 + s ^ 2)) (3 + 3 * x ^ 2) x := by
          have hd := (hasDerivAt_id x).mul ((hasDerivAt_const x (3 : ℝ)).add ((hasDerivAt_id x).pow 2))
          refine hd.congr_deriv ?_; simp only [Pi.add_apply, Pi.pow_apply, id_eq]; ring
        have hden : HasDerivAt (fun s => (3 - s ^ 2) * (1 + s ^ 2)) (4 * x - 4 * x ^ 3) x := by
          have hd := ((hasDerivAt_const x (3 : ℝ)).sub ((hasDerivAt_id x).pow 2)).mul
            ((hasDerivAt_const x (1 : ℝ)).add ((hasDerivAt_id x).pow 2))
          refine hd.congr_deriv ?_; simp only [Pi.add_apply, Pi.sub_apply, Pi.pow_apply, id_eq]; ring
        have hd := (hnum.div hden hden_ne).sub (m39_hasDerivAt_realArctan x)
        refine hd.congr_deriv ?_
        field_simp [ne_of_gt hx3, (by positivity : 1 + x ^ 2 ≠ 0)]; ring
      have hcψ' : ContinuousOn (fun x : ℝ => 16 * x ^ 4 / ((3 - x ^ 2) ^ 2 * (1 + x ^ 2) ^ 2)) (Set.Icc 0 v) :=
        ContinuousOn.div (Continuous.continuousOn (by fun_prop)) (Continuous.continuousOn (by fun_prop))
          fun x hx => mul_ne_zero (pow_ne_zero 2 (ne_of_gt (by nlinarith [hx.1, hx.2] : 0 < 3 - x ^ 2)))
            (pow_ne_zero 2 (by positivity : 1 + x ^ 2 ≠ 0))
      have hψv : 0 < ψ v := m39_pos_of_deriv_pos hv hψ0 hdψ hcψ'
        (fun x _ => div_nonneg (by positivity) (mul_nonneg (sq_nonneg _) (sq_nonneg _)))
        (div_pos (by positivity) (mul_pos (sq_pos_of_pos (by linarith)) (by positivity)))
      dsimp [ψ] at hψv
      have hpos_d : 0 < (3 - v ^ 2) * (1 + v ^ 2) := mul_pos (by linarith) (by positivity)
      have hmul := mul_lt_mul_of_pos_right (sub_pos.mp hψv) hpos_d
      rw [div_mul_cancel₀ _ (ne_of_gt hpos_d)] at hmul
      linarith
  refine ⟨fun t ht => ⟨hclosed t ht, ?_⟩, ?_⟩
  · set f_cl : ℝ → ℝ := fun τ =>
      (E₀ / 2) * (Real.exp (-2 * s₁ * τ) +
        (Real.exp (4 * s₁ * τ) / Real.sqrt (Real.exp (6 * s₁ * τ) - 1)) *
          realArctan (Real.sqrt (Real.exp (6 * s₁ * τ) - 1)))
    set v := Real.sqrt (Real.exp (6 * s₁ * t) - 1)
    have hr_gt1 : 1 < Real.exp (6 * s₁ * t) := Real.one_lt_exp_iff.mpr (by positivity)
    have hv_pos : 0 < v := Real.sqrt_pos.mpr (by linarith)
    have hv_sq : v ^ 2 = Real.exp (6 * s₁ * t) - 1 := Real.sq_sqrt (by linarith)
    have he6 : HasDerivAt (fun τ => Real.exp (6 * s₁ * τ) - 1) (6 * s₁ * Real.exp (6 * s₁ * t)) t := by
      have hd := (((hasDerivAt_id t).const_mul (6 * s₁)).exp).sub_const 1
      refine hd.congr_deriv ?_; simp only [id_eq]; ring
    have hdv : HasDerivAt (fun τ => Real.sqrt (Real.exp (6 * s₁ * τ) - 1))
        (3 * s₁ * Real.exp (6 * s₁ * t) / v) t := by
      have hd := (m39_hasDerivAt_sqrt_pos (by linarith : 0 < Real.exp (6 * s₁ * t) - 1)).comp t he6
      refine hd.congr_deriv ?_; dsimp [v]; field_simp [ne_of_gt hv_pos]; ring
    have he4 : HasDerivAt (fun τ => Real.exp (4 * s₁ * τ)) (4 * s₁ * Real.exp (4 * s₁ * t)) t := by
      have hd := ((hasDerivAt_id t).const_mul (4 * s₁)).exp
      refine hd.congr_deriv ?_; simp only [id_eq]; ring
    have hem2 : HasDerivAt (fun τ => Real.exp (-2 * s₁ * τ)) (-2 * s₁ * Real.exp (-2 * s₁ * t)) t := by
      have hd := ((hasDerivAt_id t).const_mul (-2 * s₁)).exp
      refine hd.congr_deriv ?_; simp only [id_eq]; ring
    have hq := he4.div hdv (ne_of_gt hv_pos)
    have ha := (m39_hasDerivAt_realArctan v).comp t hdv
    have hdf := (hem2.add (hq.mul ha)).const_mul (E₀ / 2)
    have hev : ∀ᶠ τ in nhds t, triaxialRdtIsoEnergy s₁ 1 E₀ τ = f_cl τ := by
      filter_upwards [Ioi_mem_nhds ht] with τ hτ
      exact hclosed τ hτ
    have hdE := hdf.congr_of_eventuallyEq hev
    refine ⟨(E₀ / 2) * ((s₁ * Real.exp (-2 * s₁ * t) / v ^ 3) *
      (v * (v ^ 2 + 3) + (1 + v ^ 2) * (v ^ 2 - 3) * realArctan v)), ?_, ?_⟩
    · refine hdE.congr_deriv ?_
      dsimp only [Function.comp_apply, Pi.div_apply]
      have hv_def : Real.sqrt (Real.exp (6 * s₁ * t) - 1) = v := rfl
      have he4_eq : Real.exp (4 * s₁ * t) = Real.exp (-2 * s₁ * t) * (1 + v ^ 2) := by
        rw [hv_sq, show 1 + (Real.exp (6 * s₁ * t) - 1) = Real.exp (6 * s₁ * t) by ring, ← Real.exp_add]
        congr 1; ring
      have he6_eq : Real.exp (6 * s₁ * t) = 1 + v ^ 2 := by linarith
      rw [hv_def, he4_eq, he6_eq]
      field_simp [ne_of_gt hv_pos, (by positivity : 1 + v ^ 2 ≠ 0)]; ring
    · exact mul_pos (by positivity) (mul_pos (by positivity) (hbi_ineq v hv_pos))
  · -- Exact π/4 limit at β_S = +1
    have h6_top : Tendsto (fun t => Real.exp (6 * s₁ * t) - 1) atTop atTop :=
      (Real.tendsto_exp_atTop.comp (tendsto_id.const_mul_atTop (by positivity : 0 < 6 * s₁))).atTop_add tendsto_const_nhds
    have hv_top : Tendsto (fun t => Real.sqrt (Real.exp (6 * s₁ * t) - 1)) atTop atTop :=
      Filter.tendsto_atTop_atTop.mpr fun b => by
        obtain ⟨T, hT⟩ := Filter.tendsto_atTop_atTop.mp h6_top ((max b 0) ^ 2)
        refine ⟨T, fun t ht => ?_⟩
        have h1 := hT t ht
        have h2 : max b 0 ≤ Real.sqrt (Real.exp (6 * s₁ * t) - 1) := by
          rw [← Real.sqrt_sq (le_max_right b 0)]; exact Real.sqrt_le_sqrt h1
        exact le_trans (le_max_left b 0) h2
    have harc : Tendsto (fun t => realArctan (Real.sqrt (Real.exp (6 * s₁ * t) - 1))) atTop (nhds (Real.pi / 2)) :=
      m39_tendsto_realArctan_atTop.comp hv_top
    have hm3 : Tendsto (fun t => Real.exp (-3 * s₁ * t)) atTop (nhds 0) := by
      have h : Tendsto (fun t => -(3 * s₁ * t)) atTop atBot :=
        tendsto_neg_atTop_atBot.comp (tendsto_id.const_mul_atTop (by positivity : 0 < 3 * s₁))
      exact (Real.tendsto_exp_atBot.comp h).congr fun t => by dsimp only [Function.comp_apply]; congr 1; ring
    have hm6 : Tendsto (fun t => Real.exp (-6 * s₁ * t)) atTop (nhds 0) := by
      have h : Tendsto (fun t => -(6 * s₁ * t)) atTop atBot :=
        tendsto_neg_atTop_atBot.comp (tendsto_id.const_mul_atTop (by positivity : 0 < 6 * s₁))
      exact (Real.tendsto_exp_atBot.comp h).congr fun t => by dsimp only [Function.comp_apply]; congr 1; ring
    have hden : Tendsto (fun t => Real.sqrt (1 - Real.exp (-6 * s₁ * t))) atTop (nhds 1) := by
      have h1 : Tendsto (fun t => 1 - Real.exp (-6 * s₁ * t)) atTop (nhds 1) := by
        simpa using (tendsto_const_nhds (x := (1 : ℝ))).sub hm6
      have h2 := Real.continuous_sqrt.continuousAt.tendsto.comp h1
      rw [Real.sqrt_one] at h2
      exact h2
    have hmain := (hm3.add (harc.div hden one_ne_zero)).const_mul (E₀ / 2)
    rw [div_one, zero_add, show (E₀ / 2) * (Real.pi / 2) = (Real.pi / 4) * E₀ by ring] at hmain
    refine hmain.congr' ?_
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with t ht
    rw [hclosed t ht]
    have h1 : Real.exp (-2 * s₁ * t) * Real.exp (-s₁ * t) = Real.exp (-3 * s₁ * t) := by
      rw [← Real.exp_add]; congr 1; ring
    have h2 : Real.exp (4 * s₁ * t) / Real.sqrt (Real.exp (6 * s₁ * t) - 1) * Real.exp (-s₁ * t) =
        1 / Real.sqrt (1 - Real.exp (-6 * s₁ * t)) := by
      have he6 : Real.exp (6 * s₁ * t) - 1 = (Real.exp (3 * s₁ * t)) ^ 2 * (1 - Real.exp (-6 * s₁ * t)) := by
        rw [mul_sub, mul_one, ← Real.exp_nat_mul, ← Real.exp_add]
        rw [show (2 : ℕ) * (3 * s₁ * t) = 6 * s₁ * t by push_cast; ring,
          show 6 * s₁ * t + -6 * s₁ * t = 0 by ring, Real.exp_zero]
      rw [he6, Real.sqrt_mul (sq_nonneg _), Real.sqrt_sq (le_of_lt (Real.exp_pos _))]
      have h4m1 : Real.exp (4 * s₁ * t) * Real.exp (-s₁ * t) = Real.exp (3 * s₁ * t) := by
        rw [← Real.exp_add]; congr 1; ring
      have hpos : 0 < 1 - Real.exp (-6 * s₁ * t) := by
        have : Real.exp (-6 * s₁ * t) < 1 := Real.exp_lt_one_iff.mpr (by nlinarith)
        linarith
      calc Real.exp (4 * s₁ * t) / (Real.exp (3 * s₁ * t) * Real.sqrt (1 - Real.exp (-6 * s₁ * t))) * Real.exp (-s₁ * t)
          = (Real.exp (4 * s₁ * t) * Real.exp (-s₁ * t)) / Real.exp (3 * s₁ * t) /
              Real.sqrt (1 - Real.exp (-6 * s₁ * t)) := by ring
        _ = 1 / Real.sqrt (1 - Real.exp (-6 * s₁ * t)) := by
            rw [h4m1, div_self (ne_of_gt (Real.exp_pos _))]
    calc (E₀ / 2) * (Real.exp (-3 * s₁ * t) +
            realArctan (Real.sqrt (Real.exp (6 * s₁ * t) - 1)) / Real.sqrt (1 - Real.exp (-6 * s₁ * t)))
        = (E₀ / 2) * (Real.exp (-2 * s₁ * t) * Real.exp (-s₁ * t) +
            (1 / Real.sqrt (1 - Real.exp (-6 * s₁ * t))) * realArctan (Real.sqrt (Real.exp (6 * s₁ * t) - 1))) := by
            rw [h1]; ring
      _ = (E₀ / 2) * (Real.exp (-2 * s₁ * t) +
            Real.exp (4 * s₁ * t) / Real.sqrt (Real.exp (6 * s₁ * t) - 1) *
              realArctan (Real.sqrt (Real.exp (6 * s₁ * t) - 1))) * Real.exp (-s₁ * t) := by
            rw [← h2]; ring

private lemma m39_uniaxial_closed {s₁ E₀ t : ℝ} (hs₁ : 0 < s₁) (ht : 0 < t) :
    let u := Real.sqrt (1 - Real.exp (-3 * s₁ * t))
    triaxialRdtIsoEnergy s₁ (-(1 / 2)) E₀ t =
      (E₀ / 2) * (Real.exp (s₁ * t) + (Real.exp (-2 * s₁ * t) / (2 * u)) * Real.log ((1 + u) / (1 - u))) := by
  dsimp only
  set A0 := Real.exp (-2 * s₁ * t)
  set A1 := Real.exp (s₁ * t)
  set u := Real.sqrt (1 - Real.exp (-3 * s₁ * t))
  have hm3_lt1 : Real.exp (-3 * s₁ * t) < 1 := Real.exp_lt_one_iff.mpr (by nlinarith)
  have hm3_pos : 0 < Real.exp (-3 * s₁ * t) := Real.exp_pos _
  have hu_pos : 0 < u := Real.sqrt_pos.mpr (by linarith)
  have hu_sq : u ^ 2 = 1 - Real.exp (-3 * s₁ * t) := Real.sq_sqrt (by linarith)
  have hu_lt1 : u < 1 := by
    rw [← Real.sqrt_one]; exact Real.sqrt_lt_sqrt (by linarith) (by linarith)
  have hA0_eq : A0 = A1 * (1 - u ^ 2) := by
    rw [hu_sq, show 1 - (1 - Real.exp (-3 * s₁ * t)) = Real.exp (-3 * s₁ * t) by ring]
    dsimp [A0, A1]; rw [← Real.exp_add]; congr 1; ring
  have hA_eq1 : Real.exp (-2 * (s₁ * -(1 / 2 : ℝ)) * t) = A1 := by dsimp [A1]; congr 1; ring
  have hA_eq2 : Real.exp (2 * s₁ * (1 + -(1 / 2 : ℝ)) * t) = A1 := by dsimp [A1]; congr 1; ring
  unfold triaxialRdtIsoEnergy; dsimp only
  rw [hA_eq1, hA_eq2]
  have hint_sph : unitSphereInt (fun k =>
        (A0 ^ 2 * k 0 ^ 2 + A1 ^ 2 * k 1 ^ 2 + A1 ^ 2 * k 2 ^ 2) /
          (A0 * k 0 ^ 2 + A1 * k 1 ^ 2 + A1 * k 2 ^ 2)) =
      4 * Real.pi * (A0 + A1 - (A0 / (2 * u)) * Real.log ((1 + u) / (1 - u))) := by
    unfold unitSphereInt
    have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
        (∫ φ in (0 : ℝ)..(2 * Real.pi),
          (A0 ^ 2 * sphUnitVec μ φ 0 ^ 2 + A1 ^ 2 * sphUnitVec μ φ 1 ^ 2 + A1 ^ 2 * sphUnitVec μ φ 2 ^ 2) /
            (A0 * sphUnitVec μ φ 0 ^ 2 + A1 * sphUnitVec μ φ 1 ^ 2 + A1 * sphUnitVec μ φ 2 ^ 2)) =
        2 * Real.pi * (A0 + A1) - (2 * Real.pi * A0) / Real.sqrt (1 - u ^ 2 + u ^ 2 * μ ^ 2) := by
      intro μ hμ
      have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
      have h1mμ2 : 0 ≤ 1 - μ ^ 2 := by nlinarith
      have hs2 : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt h1mμ2
      set p := 1 - (u ^ 2 * (1 - μ ^ 2)) / 2
      set q := (u ^ 2 * (1 - μ ^ 2)) / 2
      have hq_nn : 0 ≤ q := by dsimp [q]; positivity
      have hp_gt : |q| < p := by
        rw [abs_of_nonneg hq_nn]; dsimp [p, q]
        have : u ^ 2 * (1 - μ ^ 2) < 1 := by nlinarith [sq_nonneg μ]
        linarith
      have hp_pos : 0 < p := lt_of_le_of_lt (abs_nonneg q) hp_gt
      have hdet : p ^ 2 - q ^ 2 = 1 - u ^ 2 + u ^ 2 * μ ^ 2 := by dsimp [p, q]; ring
      have hpt : ∀ φ : ℝ,
          (A0 ^ 2 * sphUnitVec μ φ 0 ^ 2 + A1 ^ 2 * sphUnitVec μ φ 1 ^ 2 + A1 ^ 2 * sphUnitVec μ φ 2 ^ 2) /
            (A0 * sphUnitVec μ φ 0 ^ 2 + A1 * sphUnitVec μ φ 1 ^ 2 + A1 * sphUnitVec μ φ 2 ^ 2) =
          (A0 + A1) - A0 * (1 / (p - q * Real.cos (2 * φ))) := fun φ => by
        have hsq : sphUnitVec μ φ 0 ^ 2 + sphUnitVec μ φ 1 ^ 2 + sphUnitVec μ φ 2 ^ 2 = 1 := by
          simpa [m39_vecSqNorm_expand] using m39_sphUnitVec_sqNorm hμ φ
        have hkx : sphUnitVec μ φ 0 ^ 2 = (1 - μ ^ 2) * (Real.cos φ) ^ 2 := by
          simp only [sphUnitVec, Matrix.cons_val_zero, mul_pow, hs2]
        have h2c : (Real.cos φ) ^ 2 = (1 + Real.cos (2 * φ)) / 2 := by
          have := Real.cos_two_mul φ; linarith
        have h12 : sphUnitVec μ φ 1 ^ 2 + sphUnitVec μ φ 2 ^ 2 = 1 - sphUnitVec μ φ 0 ^ 2 := by linarith
        have hpq_eq : p - q * Real.cos (2 * φ) = 1 - u ^ 2 * sphUnitVec μ φ 0 ^ 2 := by
          dsimp [p, q]; linear_combination (u ^ 2) * hkx + (u ^ 2 * (1 - μ ^ 2)) * h2c
        have hnum : A0 ^ 2 * sphUnitVec μ φ 0 ^ 2 + A1 ^ 2 * sphUnitVec μ φ 1 ^ 2 + A1 ^ 2 * sphUnitVec μ φ 2 ^ 2 =
            A1 ^ 2 * ((1 - u ^ 2) ^ 2 * sphUnitVec μ φ 0 ^ 2 + (1 - sphUnitVec μ φ 0 ^ 2)) := by
          rw [hA0_eq]; linear_combination A1 ^ 2 * h12
        have hden : A0 * sphUnitVec μ φ 0 ^ 2 + A1 * sphUnitVec μ φ 1 ^ 2 + A1 * sphUnitVec μ φ 2 ^ 2 =
            A1 * (p - q * Real.cos (2 * φ)) := by
          rw [hA0_eq, hpq_eq]; linear_combination A1 * h12
        have hpq_pos : 0 < p - q * Real.cos (2 * φ) := by
          have h1 : |q * Real.cos (2 * φ)| ≤ |q| := by
            rw [abs_mul]; exact mul_le_of_le_one_right (abs_nonneg q) (Real.abs_cos_le_one _)
          linarith [(abs_le.mp h1).2]
        have hA1_ne : A1 ≠ 0 := ne_of_gt (Real.exp_pos (s₁ * t))
        rw [hnum, hden, hA0_eq]
        field_simp [hA1_ne, ne_of_gt hpq_pos]
        rw [hpq_eq]; ring
      have hc_pq : Continuous (fun φ : ℝ => A0 * (1 / (p - q * Real.cos (2 * φ)))) :=
        continuous_const.mul (continuous_const.div
          (continuous_const.sub (continuous_const.mul (Real.continuous_cos.comp (continuous_const.mul continuous_id))))
          fun φ => by
            have h1 : |q * Real.cos (2 * φ)| ≤ |q| := by
              rw [abs_mul]; exact mul_le_of_le_one_right (abs_nonneg q) (Real.abs_cos_le_one _)
            exact ne_of_gt (by linarith [(abs_le.mp h1).2]))
      simp_rw [hpt]
      rw [intervalIntegral.integral_sub (continuous_const.intervalIntegrable _ _) (hc_pq.intervalIntegrable _ _),
        intervalIntegral.integral_const, smul_eq_mul, intervalIntegral.integral_const_mul,
        m39_poisson_cos2_int hp_pos hp_gt, hdet]; ring
    have hlog_int : (∫ μ in (-1 : ℝ)..1, 1 / Real.sqrt (1 - u ^ 2 + u ^ 2 * μ ^ 2)) =
        (1 / u) * Real.log ((1 + u) / (1 - u)) := by
      have hrad_pos : ∀ μ : ℝ, 0 < 1 - u ^ 2 + u ^ 2 * μ ^ 2 := fun μ => by
        nlinarith [sq_nonneg μ]
      have harg_pos : ∀ μ : ℝ, 0 < u * μ + Real.sqrt (1 - u ^ 2 + u ^ 2 * μ ^ 2) := fun μ => by
        have h1 : (u * μ) ^ 2 < 1 - u ^ 2 + u ^ 2 * μ ^ 2 := by nlinarith
        have h2 : |u * μ| < Real.sqrt (1 - u ^ 2 + u ^ 2 * μ ^ 2) := by
          rw [← Real.sqrt_sq_eq_abs]; exact Real.sqrt_lt_sqrt (sq_nonneg _) h1
        linarith [(abs_lt.mp h2).1]
      have hc_inv_rad : Continuous (fun μ : ℝ => 1 / Real.sqrt (1 - u ^ 2 + u ^ 2 * μ ^ 2)) :=
        continuous_const.div (Real.continuous_sqrt.comp
          (continuous_const.add (continuous_const.mul (continuous_id.pow 2))))
          (fun μ => ne_of_gt (Real.sqrt_pos.mpr (hrad_pos μ)))
      have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
        (f := fun μ => (1 / u) * Real.log (u * μ + Real.sqrt (1 - u ^ 2 + u ^ 2 * μ ^ 2)))
        (f' := fun μ => 1 / Real.sqrt (1 - u ^ 2 + u ^ 2 * μ ^ 2)) (a := (-1 : ℝ)) (b := 1)
        (fun μ _ => by
          have hd_in : HasDerivAt (fun s => 1 - u ^ 2 + u ^ 2 * s ^ 2) (2 * u ^ 2 * μ) μ := by
            have hd := (hasDerivAt_const μ (1 - u ^ 2)).add (((hasDerivAt_id μ).pow 2).const_mul (u ^ 2))
            refine hd.congr_deriv ?_; simp only [id_eq]; ring
          have hd_sq := (m39_hasDerivAt_sqrt_pos (hrad_pos μ)).comp μ hd_in
          have hd_arg := ((hasDerivAt_id μ).const_mul u).add hd_sq
          have hd_log := (m39_hasDerivAt_log_pos (harg_pos μ)).comp μ hd_arg
          have hd_full := hd_log.const_mul (1 / u)
          refine hd_full.congr_deriv ?_
          have hsq_ne : Real.sqrt (1 - u ^ 2 + u ^ 2 * μ ^ 2) ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr (hrad_pos μ))
          field_simp [ne_of_gt hu_pos, ne_of_gt (harg_pos μ), hsq_ne]; ring)
        (hc_inv_rad.intervalIntegrable (-1) 1)
      rw [hftc]
      have h1 : 1 - u ^ 2 + u ^ 2 * (1 : ℝ) ^ 2 = 1 := by ring
      have hm1 : 1 - u ^ 2 + u ^ 2 * (-1 : ℝ) ^ 2 = 1 := by ring
      rw [h1, hm1, Real.sqrt_one, mul_one, mul_neg_one, ← mul_sub,
        ← Real.log_div (by linarith) (by linarith)]
      congr 2; ring
    have hc_rad : Continuous (fun μ : ℝ => (2 * Real.pi * A0) / Real.sqrt (1 - u ^ 2 + u ^ 2 * μ ^ 2)) :=
      continuous_const.div (Real.continuous_sqrt.comp
        (continuous_const.add (continuous_const.mul (continuous_id.pow 2))))
        (fun μ => ne_of_gt (Real.sqrt_pos.mpr (by nlinarith [sq_nonneg μ])))
    rw [intervalIntegral.integral_congr hμ,
      intervalIntegral.integral_sub (continuous_const.intervalIntegrable (-1) 1) (hc_rad.intervalIntegrable (-1) 1),
      intervalIntegral.integral_const, smul_eq_mul]
    have hpull : (∫ μ in (-1 : ℝ)..1, (2 * Real.pi * A0) / Real.sqrt (1 - u ^ 2 + u ^ 2 * μ ^ 2)) =
        (2 * Real.pi * A0) * ∫ μ in (-1 : ℝ)..1, 1 / Real.sqrt (1 - u ^ 2 + u ^ 2 * μ ^ 2) := by
      rw [← intervalIntegral.integral_const_mul]; apply intervalIntegral.integral_congr; intro μ _; ring
    rw [hpull, hlog_int]; ring
  rw [hint_sph]
  change (E₀ / 2) * (A0 + A1 + A1 - 1 / (4 * Real.pi) *
    (4 * Real.pi * (A0 + A1 - A0 / (2 * u) * Real.log ((1 + u) / (1 - u))))) =
    (E₀ / 2) * (A1 + A0 / (2 * u) * Real.log ((1 + u) / (1 - u)))
  field_simp [ne_of_gt Real.pi_pos, ne_of_gt hu_pos]; ring

private lemma thm114_part_b2_uniaxial :
    -- Uniaxial (β_S = -1/2): exact closed form, strict positivity Ė_iso(t) > 0 ∀ t > 0, & exact 1/2 limit
    ∀ (s₁ E₀ : ℝ), 0 < s₁ → 0 < E₀ →
      (∀ t : ℝ, 0 < t →
        let u := Real.sqrt (1 - Real.exp (-3 * s₁ * t))
        triaxialRdtIsoEnergy s₁ (-(1 / 2)) E₀ t =
          (E₀ / 2) * (Real.exp (s₁ * t) + (Real.exp (-2 * s₁ * t) / (2 * u)) * Real.log ((1 + u) / (1 - u))) ∧
        ∃ dE : ℝ, HasDerivAt (triaxialRdtIsoEnergy s₁ (-(1 / 2)) E₀) dE t ∧ 0 < dE) ∧
      Tendsto (fun t => triaxialRdtIsoEnergy s₁ (-(1 / 2)) E₀ t * Real.exp (-s₁ * t))
        atTop (nhds ((1 / 2 : ℝ) * E₀)) := by
  intro s₁ E₀ hs₁ hE₀
  have hclosed : ∀ t : ℝ, 0 < t →
      let u := Real.sqrt (1 - Real.exp (-3 * s₁ * t))
      triaxialRdtIsoEnergy s₁ (-(1 / 2)) E₀ t =
        (E₀ / 2) * (Real.exp (s₁ * t) + (Real.exp (-2 * s₁ * t) / (2 * u)) * Real.log ((1 + u) / (1 - u))) :=
    fun t ht => m39_uniaxial_closed hs₁ ht
  -- Strict positivity of Ė_iso(t) for β_S = -1/2
  have huni_ineq : ∀ u : ℝ, 0 < u → u < 1 →
      0 < u * (3 - u ^ 2) / ((3 + u ^ 2) * (1 - u ^ 2)) - (1 / 2 : ℝ) * Real.log ((1 + u) / (1 - u)) := by
    intro u hu0 hu1
    set φ : ℝ → ℝ := fun x => x * (3 - x ^ 2) / ((3 + x ^ 2) * (1 - x ^ 2)) - (1 / 2 : ℝ) * Real.log ((1 + x) / (1 - x))
    have hφ0 : φ 0 = 0 := by simp [φ]
    have hdφ : ∀ x ∈ Set.Icc (0 : ℝ) u,
        HasDerivAt φ (16 * x ^ 4 / ((3 + x ^ 2) ^ 2 * (1 - x ^ 2) ^ 2)) x := by
      intro x hx
      have hx1 : 0 < 1 - x ^ 2 := by nlinarith [hx.1, hx.2]
      have hx_pos1 : 0 < 1 - x := by linarith [hx.2]
      have hx_pos2 : 0 < 1 + x := by linarith [hx.1]
      have hden_ne : (3 + x ^ 2) * (1 - x ^ 2) ≠ 0 := mul_ne_zero (by positivity) (ne_of_gt hx1)
      have hnum : HasDerivAt (fun s => s * (3 - s ^ 2)) (3 - 3 * x ^ 2) x := by
        have hd := (hasDerivAt_id x).mul ((hasDerivAt_const x (3 : ℝ)).sub ((hasDerivAt_id x).pow 2))
        refine hd.congr_deriv ?_; simp only [Pi.sub_apply, Pi.pow_apply, id_eq]; ring
      have hden : HasDerivAt (fun s => (3 + s ^ 2) * (1 - s ^ 2)) (-4 * x - 4 * x ^ 3) x := by
        have hd := ((hasDerivAt_const x (3 : ℝ)).add ((hasDerivAt_id x).pow 2)).mul
          ((hasDerivAt_const x (1 : ℝ)).sub ((hasDerivAt_id x).pow 2))
        refine hd.congr_deriv ?_; simp only [Pi.add_apply, Pi.sub_apply, Pi.pow_apply, id_eq]; ring
      have harg : HasDerivAt (fun s => (1 + s) / (1 - s)) (2 / (1 - x) ^ 2) x := by
        have hd := ((hasDerivAt_const x (1 : ℝ)).add (hasDerivAt_id x)).div
          ((hasDerivAt_const x (1 : ℝ)).sub (hasDerivAt_id x)) (ne_of_gt hx_pos1)
        refine hd.congr_deriv ?_; simp only [Pi.add_apply, Pi.sub_apply, id_eq]; ring
      have hlog := ((m39_hasDerivAt_log_pos (div_pos hx_pos2 hx_pos1)).comp x harg).const_mul (1 / 2 : ℝ)
      have hd := (hnum.div hden hden_ne).sub hlog
      refine hd.congr_deriv ?_
      field_simp [ne_of_gt hx1, ne_of_gt hx_pos1, ne_of_gt hx_pos2, (by positivity : 3 + x ^ 2 ≠ 0)]; ring
    have hcφ' : ContinuousOn (fun x : ℝ => 16 * x ^ 4 / ((3 + x ^ 2) ^ 2 * (1 - x ^ 2) ^ 2)) (Set.Icc 0 u) :=
      ContinuousOn.div (Continuous.continuousOn (by fun_prop)) (Continuous.continuousOn (by fun_prop))
        fun x hx => mul_ne_zero (pow_ne_zero 2 (by positivity : 3 + x ^ 2 ≠ 0))
          (pow_ne_zero 2 (ne_of_gt (by nlinarith [hx.1, hx.2] : 0 < 1 - x ^ 2)))
    exact m39_pos_of_deriv_pos (f := φ)
      (f' := fun x => 16 * x ^ 4 / ((3 + x ^ 2) ^ 2 * (1 - x ^ 2) ^ 2)) hu0 hφ0 hdφ hcφ'
      (fun x _ => div_nonneg (by positivity) (mul_nonneg (sq_nonneg _) (sq_nonneg _)))
      (div_pos (by positivity) (mul_pos (by positivity) (sq_pos_of_pos (by nlinarith : 0 < 1 - u ^ 2))))
  refine ⟨fun t ht => ⟨hclosed t ht, ?_⟩, ?_⟩
  · set f_cl : ℝ → ℝ := fun τ =>
      let u := Real.sqrt (1 - Real.exp (-3 * s₁ * τ))
      (E₀ / 2) * (Real.exp (s₁ * τ) + (Real.exp (-2 * s₁ * τ) / (2 * u)) * Real.log ((1 + u) / (1 - u)))
    set u := Real.sqrt (1 - Real.exp (-3 * s₁ * t))
    have hm3_lt1 : Real.exp (-3 * s₁ * t) < 1 := Real.exp_lt_one_iff.mpr (by nlinarith)
    have hm3_pos : 0 < Real.exp (-3 * s₁ * t) := Real.exp_pos _
    have hu_pos : 0 < u := Real.sqrt_pos.mpr (by linarith)
    have hu_sq : u ^ 2 = 1 - Real.exp (-3 * s₁ * t) := Real.sq_sqrt (by linarith)
    have hu_lt1 : u < 1 := by
      rw [← Real.sqrt_one]; exact Real.sqrt_lt_sqrt (by linarith) (by linarith)
    have h1mu2 : 1 - u ^ 2 = Real.exp (-3 * s₁ * t) := by linarith
    have hm3d : HasDerivAt (fun τ => 1 - Real.exp (-3 * s₁ * τ)) (3 * s₁ * Real.exp (-3 * s₁ * t)) t := by
      have hd := (hasDerivAt_const t (1 : ℝ)).sub (((hasDerivAt_id t).const_mul (-3 * s₁)).exp)
      refine hd.congr_deriv ?_; simp only [id_eq]; ring
    have hdu : HasDerivAt (fun τ => Real.sqrt (1 - Real.exp (-3 * s₁ * τ)))
        ((3 / 2 : ℝ) * s₁ * (1 - u ^ 2) / u) t := by
      have hd := (m39_hasDerivAt_sqrt_pos (by linarith : 0 < 1 - Real.exp (-3 * s₁ * t))).comp t hm3d
      refine hd.congr_deriv ?_; dsimp [u]; rw [h1mu2]; field_simp [ne_of_gt hu_pos]
    have he1 : HasDerivAt (fun τ => Real.exp (s₁ * τ)) (s₁ * Real.exp (s₁ * t)) t := by
      have hd := ((hasDerivAt_id t).const_mul s₁).exp
      refine hd.congr_deriv ?_; simp only [id_eq]; ring
    have hem2 : HasDerivAt (fun τ => Real.exp (-2 * s₁ * τ)) (-2 * s₁ * Real.exp (-2 * s₁ * t)) t := by
      have hd := ((hasDerivAt_id t).const_mul (-2 * s₁)).exp
      refine hd.congr_deriv ?_; simp only [id_eq]; ring
    have hq := hem2.div (hdu.const_mul 2) (by positivity : 2 * u ≠ 0)
    have harg : HasDerivAt (fun τ => (1 + Real.sqrt (1 - Real.exp (-3 * s₁ * τ))) /
        (1 - Real.sqrt (1 - Real.exp (-3 * s₁ * τ))))
        (3 * s₁ * (1 + u) / (u * (1 - u))) t := by
      have hd := ((hasDerivAt_const t (1 : ℝ)).add hdu).div ((hasDerivAt_const t (1 : ℝ)).sub hdu)
        (ne_of_gt (by linarith : 0 < 1 - u))
      refine hd.congr_deriv ?_
      dsimp only [Pi.add_apply, Pi.sub_apply]
      have hu_def : Real.sqrt (1 - Real.exp (-3 * s₁ * t)) = u := rfl
      rw [hu_def]
      field_simp [ne_of_gt hu_pos, ne_of_gt (by linarith : 0 < 1 - u)]; ring
    have hlog := (m39_hasDerivAt_log_pos (div_pos (by linarith : 0 < 1 + u) (by linarith : 0 < 1 - u))).comp t harg
    have hdf := (he1.add (hq.mul hlog)).const_mul (E₀ / 2)
    have hev : ∀ᶠ τ in nhds t, triaxialRdtIsoEnergy s₁ (-(1 / 2)) E₀ τ = f_cl τ := by
      filter_upwards [Ioi_mem_nhds ht] with τ hτ
      exact hclosed τ hτ
    have hdE := hdf.congr_of_eventuallyEq hev
    refine ⟨(E₀ / 2) * ((s₁ * Real.exp (-2 * s₁ * t) * (3 + u ^ 2) / (2 * u ^ 3)) *
      (u * (3 - u ^ 2) / ((3 + u ^ 2) * (1 - u ^ 2)) - (1 / 2 : ℝ) * Real.log ((1 + u) / (1 - u)))), ?_, ?_⟩
    · refine hdE.congr_deriv ?_
      dsimp only [Function.comp_apply, Pi.div_apply, Pi.add_apply, Pi.sub_apply]
      have hu_def : Real.sqrt (1 - Real.exp (-3 * s₁ * t)) = u := rfl
      have he1_eq : Real.exp (s₁ * t) = Real.exp (-2 * s₁ * t) / (1 - u ^ 2) := by
        rw [h1mu2, ← Real.exp_sub]; congr 1; ring
      rw [hu_def, he1_eq]
      field_simp [ne_of_gt hu_pos, ne_of_gt (by linarith : 0 < 1 - u), ne_of_gt (by linarith : 0 < 1 + u),
        ne_of_gt (by nlinarith : 0 < 1 - u ^ 2), (by positivity : 3 + u ^ 2 ≠ 0)]; ring
    · exact mul_pos (by positivity) (mul_pos (by positivity) (huni_ineq u hu_pos hu_lt1))
  · -- Exact 1/2 limit at β_S = -1/2
    have hrem_zero : Tendsto (fun t =>
        (Real.exp (-3 * s₁ * t) / (2 * Real.sqrt (1 - Real.exp (-3 * s₁ * t)))) *
          Real.log ((1 + Real.sqrt (1 - Real.exp (-3 * s₁ * t))) /
            (1 - Real.sqrt (1 - Real.exp (-3 * s₁ * t))))) atTop (nhds 0) := by
      have h3t : Tendsto (fun t => 3 * s₁ * t) atTop atTop :=
        tendsto_id.const_mul_atTop (by positivity)
      have hbd_zero : Tendsto (fun t => (Real.log 4 + 3 * s₁ * t) * Real.exp (-3 * s₁ * t)) atTop (nhds 0) := by
        have hm1 : Tendsto (fun t => Real.exp (-3 * s₁ * t)) atTop (nhds 0) := by
          have h := tendsto_neg_atTop_atBot.comp h3t
          exact (Real.tendsto_exp_atBot.comp h).congr fun t => by dsimp only [Function.comp_apply, id_eq]; congr 1; ring
        have hm2 : Tendsto (fun t => (3 * s₁ * t) * Real.exp (-3 * s₁ * t)) atTop (nhds 0) := by
          have h := (Real.tendsto_pow_mul_exp_neg_atTop_nhds_zero 1).comp h3t
          exact h.congr fun t => by dsimp only [Function.comp_apply, id_eq]; rw [pow_one]; congr 2; ring
        have hsum := (hm1.const_mul (Real.log 4)).add hm2
        rw [mul_zero, add_zero] at hsum
        exact hsum.congr fun t => by ring
      refine squeeze_zero' ?_ ?_ hbd_zero
      · filter_upwards [eventually_gt_atTop (0 : ℝ)] with t ht
        set u := Real.sqrt (1 - Real.exp (-3 * s₁ * t))
        have hm3_lt1 : Real.exp (-3 * s₁ * t) < 1 := Real.exp_lt_one_iff.mpr (by nlinarith)
        have hu_pos : 0 < u := Real.sqrt_pos.mpr (by linarith)
        have hu_lt1 : u < 1 := by
          rw [← Real.sqrt_one]; exact Real.sqrt_lt_sqrt (by linarith) (by linarith [Real.exp_pos (-3 * s₁ * t)])
        have hgt1 : 1 ≤ (1 + u) / (1 - u) := by rw [one_le_div (by linarith)]; linarith
        exact mul_nonneg (by positivity) (Real.log_nonneg hgt1)
      · filter_upwards [eventually_gt_atTop (1 / s₁)] with t ht
        set u := Real.sqrt (1 - Real.exp (-3 * s₁ * t))
        have ht_pos : 0 < t := lt_trans (by positivity) ht
        have h3st : 3 < 3 * s₁ * t := by
          have := mul_lt_mul_of_pos_left ht (by positivity : 0 < 3 * s₁)
          rwa [show 3 * s₁ * (1 / s₁) = 3 by field_simp [ne_of_gt hs₁]] at this
        have hm3_le : Real.exp (-3 * s₁ * t) ≤ 3 / 4 := by
          have h1 : Real.exp (-3 * s₁ * t) < Real.exp (-3) := Real.exp_lt_exp.mpr (by linarith)
          have h2 : Real.exp (-3) ≤ 3 / 4 := by
            rw [Real.exp_neg]
            have he3 : (2 : ℝ) < Real.exp 3 := by
              have := Real.add_one_le_exp (3 : ℝ); linarith
            have := inv_le_inv₀ (by linarith) (by norm_num : (0 : ℝ) < 2) |>.mpr (le_of_lt he3)
            linarith
          linarith
        have hu_ge : 1 / 2 ≤ u := by
          have hhalf : (1 / 2 : ℝ) = Real.sqrt (1 / 4) := by
            rw [show (1 / 4 : ℝ) = (1 / 2) ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
          rw [hhalf]
          exact Real.sqrt_le_sqrt (by linarith)
        have hu_lt1 : u < 1 := by
          rw [← Real.sqrt_one]; exact Real.sqrt_lt_sqrt (by linarith) (by linarith [Real.exp_pos (-3 * s₁ * t)])
        have hu_sq : u ^ 2 = 1 - Real.exp (-3 * s₁ * t) := Real.sq_sqrt (by linarith)
        have hquot : (1 + u) / (1 - u) = (1 + u) ^ 2 * Real.exp (3 * s₁ * t) := by
          have h1mu2 : (1 - u) * (1 + u) = Real.exp (-3 * s₁ * t) := by nlinarith
          rw [show -3 * s₁ * t = -(3 * s₁ * t) by ring, Real.exp_neg] at h1mu2
          calc (1 + u) / (1 - u)
              = ((1 + u) * (1 + u)) / ((1 - u) * (1 + u)) := by
                  field_simp [ne_of_gt (by linarith : 0 < 1 - u), ne_of_gt (by linarith : 0 < 1 + u)]
            _ = (1 + u) ^ 2 * Real.exp (3 * s₁ * t) := by
                  rw [h1mu2, div_inv_eq_mul, sq]
        have hlog_le : Real.log ((1 + u) / (1 - u)) ≤ Real.log 4 + 3 * s₁ * t := by
          rw [hquot, Real.log_mul (by positivity) (ne_of_gt (Real.exp_pos _)), Real.log_exp]
          have h4 : (1 + u) ^ 2 ≤ 4 := by nlinarith
          linarith [Real.log_le_log (by positivity) h4]
        have h2u_ge1 : 1 ≤ 2 * u := by linarith
        calc Real.exp (-3 * s₁ * t) / (2 * u) * Real.log ((1 + u) / (1 - u))
            ≤ Real.exp (-3 * s₁ * t) * Real.log ((1 + u) / (1 - u)) := by
              apply mul_le_mul_of_nonneg_right _ (Real.log_nonneg (by rw [one_le_div (by linarith)]; linarith))
              exact div_le_self (le_of_lt (Real.exp_pos _)) h2u_ge1
          _ ≤ Real.exp (-3 * s₁ * t) * (Real.log 4 + 3 * s₁ * t) :=
              mul_le_mul_of_nonneg_left hlog_le (le_of_lt (Real.exp_pos _))
          _ = (Real.log 4 + 3 * s₁ * t) * Real.exp (-3 * s₁ * t) := by ring
    have hmain : Tendsto (fun t => (E₀ / 2) * (1 +
        (Real.exp (-3 * s₁ * t) / (2 * Real.sqrt (1 - Real.exp (-3 * s₁ * t)))) *
          Real.log ((1 + Real.sqrt (1 - Real.exp (-3 * s₁ * t))) /
            (1 - Real.sqrt (1 - Real.exp (-3 * s₁ * t)))))) atTop (nhds ((1 / 2 : ℝ) * E₀)) := by
      have h := ((tendsto_const_nhds (x := (1 : ℝ))).add hrem_zero).const_mul (E₀ / 2)
      have hval : (E₀ / 2) * (1 + 0) = (1 / 2 : ℝ) * E₀ := by ring
      rwa [hval] at h
    refine hmain.congr' ?_
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with t ht
    rw [hclosed t ht]
    have h1 : Real.exp (s₁ * t) * Real.exp (-s₁ * t) = 1 := by rw [← Real.exp_add]; simp
    have h2 : Real.exp (-2 * s₁ * t) * Real.exp (-s₁ * t) = Real.exp (-3 * s₁ * t) := by
      rw [← Real.exp_add]; congr 1; ring
    calc (E₀ / 2) * (1 + Real.exp (-3 * s₁ * t) / (2 * Real.sqrt (1 - Real.exp (-3 * s₁ * t))) *
            Real.log ((1 + Real.sqrt (1 - Real.exp (-3 * s₁ * t))) / (1 - Real.sqrt (1 - Real.exp (-3 * s₁ * t)))))
        = (E₀ / 2) * (Real.exp (s₁ * t) * Real.exp (-s₁ * t) +
            (Real.exp (-2 * s₁ * t) * Real.exp (-s₁ * t)) / (2 * Real.sqrt (1 - Real.exp (-3 * s₁ * t))) *
              Real.log ((1 + Real.sqrt (1 - Real.exp (-3 * s₁ * t))) / (1 - Real.sqrt (1 - Real.exp (-3 * s₁ * t))))) := by
            rw [h1, h2]
      _ = _ := by ring


private lemma thm114_part_b2_closed :
    (∀ (s₁ E₀ : ℝ), 0 < s₁ → 0 < E₀ →
      (∀ t : ℝ, 0 < t →
        let v := Real.sqrt (Real.exp (6 * s₁ * t) - 1)
        triaxialRdtIsoEnergy s₁ 1 E₀ t =
          (E₀ / 2) * (Real.exp (-2 * s₁ * t) + (Real.exp (4 * s₁ * t) / v) * realArctan v) ∧
        ∃ dE : ℝ, HasDerivAt (triaxialRdtIsoEnergy s₁ 1 E₀) dE t ∧ 0 < dE) ∧
      Tendsto (fun t => triaxialRdtIsoEnergy s₁ 1 E₀ t * Real.exp (-s₁ * t))
        atTop (nhds ((Real.pi / 4) * E₀))) ∧
    (∀ (s₁ E₀ : ℝ), 0 < s₁ → 0 < E₀ →
      (∀ t : ℝ, 0 < t →
        let u := Real.sqrt (1 - Real.exp (-3 * s₁ * t))
        triaxialRdtIsoEnergy s₁ (-(1 / 2)) E₀ t =
          (E₀ / 2) * (Real.exp (s₁ * t) + (Real.exp (-2 * s₁ * t) / (2 * u)) * Real.log ((1 + u) / (1 - u))) ∧
        ∃ dE : ℝ, HasDerivAt (triaxialRdtIsoEnergy s₁ (-(1 / 2)) E₀) dE t ∧ 0 < dE) ∧
      Tendsto (fun t => triaxialRdtIsoEnergy s₁ (-(1 / 2)) E₀ t * Real.exp (-s₁ * t))
        atTop (nhds ((1 / 2 : ℝ) * E₀))) :=
  ⟨thm114_part_b2_biaxial, thm114_part_b2_uniaxial⟩

private lemma m39_continuous_param_Icc {a b c d : ℝ} (hab : a ≤ b) (hcd : c ≤ d)
    {f : ℝ → ℝ → ℝ} (hf : ContinuousOn (fun p : ℝ × ℝ => f p.1 p.2) (Set.Icc a b ×ˢ Set.Icc c d)) :
    ContinuousOn (fun x : ℝ => ∫ y in c..d, f x y) (Set.Icc a b) := by
  have hcl_map : Continuous (fun s : ℝ × ℝ => (max a (min b s.1), max c (min d s.2))) :=
    (by fun_prop : Continuous fun s : ℝ × ℝ => max a (min b s.1)).prodMk
      (by fun_prop : Continuous fun s : ℝ × ℝ => max c (min d s.2))
  have hcl_cont : Continuous (fun s : ℝ × ℝ => f (max a (min b s.1)) (max c (min d s.2))) :=
    hf.comp_continuous hcl_map fun s =>
      ⟨⟨le_max_left _ _, max_le hab (min_le_left _ _)⟩,
       ⟨le_max_left _ _, max_le hcd (min_le_left _ _)⟩⟩
  have hpar := intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
    (μ := volume) (f := fun x y => f (max a (min b x)) (max c (min d y))) hcl_cont c d
  refine hpar.continuousOn.congr fun x hx => ?_
  apply intervalIntegral.integral_congr; intro y hy
  have hy' : y ∈ Set.Icc c d := by rwa [Set.uIcc_of_le hcd] at hy
  have hm : max a (min b x) = x := by rw [min_eq_right hx.2, max_eq_right hx.1]
  have hp : max c (min d y) = y := by rw [min_eq_right hy'.2, max_eq_right hy'.1]
  dsimp only; rw [hm, hp]

private lemma m39_unitSphere_sub_const_fubini (c : ℝ) {f : ℝ → ℝ → ℝ}
    (hf : ContinuousOn (fun p : ℝ × ℝ => f p.1 p.2) (Set.Icc (-1 : ℝ) 1 ×ˢ Set.Icc (0 : ℝ) (2 * Real.pi))) :
    (∫ _μ in (-1 : ℝ)..1, ∫ _φ in (0 : ℝ)..(2 * Real.pi), c) -
      (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), f μ φ) =
    ∫ φ in (0 : ℝ)..(2 * Real.pi), ∫ μ in (-1 : ℝ)..1, (c - f μ φ) := by
  have hcont_sub : ContinuousOn (fun p : ℝ × ℝ => c - f p.1 p.2)
      (Set.Icc (-1 : ℝ) 1 ×ˢ Set.Icc (0 : ℝ) (2 * Real.pi)) :=
    continuousOn_const.sub hf
  have hswap := m39_fubini_Icc (g := fun μ φ => c - f μ φ)
    (by norm_num : (-1 : ℝ) ≤ 1) (by positivity : (0 : ℝ) ≤ 2 * Real.pi) hcont_sub
  rw [← hswap]
  have hcont_int : ContinuousOn (fun μ : ℝ => ∫ φ in (0 : ℝ)..(2 * Real.pi), f μ φ) (Set.Icc (-1 : ℝ) 1) :=
    m39_continuous_param_Icc (by norm_num) (by positivity) hf
  have hstep : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
      (∫ _φ in (0 : ℝ)..(2 * Real.pi), c) - (∫ φ in (0 : ℝ)..(2 * Real.pi), f μ φ) =
      ∫ φ in (0 : ℝ)..(2 * Real.pi), (c - f μ φ) := fun μ hμ => by
    have hμ' : μ ∈ Set.Icc (-1 : ℝ) 1 := by rwa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] at hμ
    have hcφ : ContinuousOn (fun φ : ℝ => f μ φ) (Set.Icc 0 (2 * Real.pi)) :=
      hf.comp (continuous_const.prodMk continuous_id).continuousOn fun φ hφ => ⟨hμ', hφ⟩
    exact (intervalIntegral.integral_sub (continuous_const.intervalIntegrable _ _)
      (hcφ.intervalIntegrable_of_Icc (μ := volume) (by positivity))).symm
  rw [← intervalIntegral.integral_sub (continuous_const.intervalIntegrable (-1) 1)
    (hcont_int.intervalIntegrable_of_Icc (μ := volume) (by norm_num))]
  exact intervalIntegral.integral_congr hstep

private lemma m39_rdt_triaxial_mu_inner {A0 A1 A2 : ℝ}
    (hA0_pos : 0 < A0) (hA0_lt_A1 : A0 < A1) (hA1_lt_A2 : A1 < A2) (φ : ℝ) :
    let B := A0 * (Real.cos φ) ^ 2 + A1 * (Real.sin φ) ^ 2
    let C := A0 ^ 2 * (Real.cos φ) ^ 2 + A1 ^ 2 * (Real.sin φ) ^ 2
    (∫ μ in (-1 : ℝ)..1,
      (A2 - (A0 ^ 2 * sphUnitVec μ φ 0 ^ 2 + A1 ^ 2 * sphUnitVec μ φ 1 ^ 2 + A2 ^ 2 * sphUnitVec μ φ 2 ^ 2) /
        (A0 * sphUnitVec μ φ 0 ^ 2 + A1 * sphUnitVec μ φ 1 ^ 2 + A2 * sphUnitVec μ φ 2 ^ 2))) =
    (A2 * B - C) * (-2 / (A2 - B) +
      (2 * A2 / ((A2 - B) * Real.sqrt (B * (A2 - B)))) * realArctan (Real.sqrt ((A2 - B) / B))) := by
  intro B C
  have hsc := Real.sin_sq_add_cos_sq φ
  have hB_ge : A0 ≤ B := by dsimp [B]; nlinarith [sq_nonneg (Real.sin φ), sq_nonneg (Real.cos φ)]
  have hB_le : B ≤ A1 := by dsimp [B]; nlinarith [sq_nonneg (Real.sin φ), sq_nonneg (Real.cos φ)]
  have hB_pos : 0 < B := lt_of_lt_of_le hA0_pos hB_ge
  have hD_pos : 0 < A2 - B := by linarith
  set r := Real.sqrt ((A2 - B) / B)
  have hr_pos : 0 < r := Real.sqrt_pos.mpr (div_pos hD_pos hB_pos)
  have hr_sq : r ^ 2 = (A2 - B) / B := Real.sq_sqrt (le_of_lt (div_pos hD_pos hB_pos))
  have hpt : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
      A2 - (A0 ^ 2 * sphUnitVec μ φ 0 ^ 2 + A1 ^ 2 * sphUnitVec μ φ 1 ^ 2 + A2 ^ 2 * sphUnitVec μ φ 2 ^ 2) /
        (A0 * sphUnitVec μ φ 0 ^ 2 + A1 * sphUnitVec μ φ 1 ^ 2 + A2 * sphUnitVec μ φ 2 ^ 2) =
      (A2 * B - C) * (-1 / (A2 - B) + (A2 / ((A2 - B) * B)) * (1 / (1 + r ^ 2 * μ ^ 2))) := by
    intro μ hμ
    have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
    have hs2 : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith)
    have hnum : A0 ^ 2 * sphUnitVec μ φ 0 ^ 2 + A1 ^ 2 * sphUnitVec μ φ 1 ^ 2 + A2 ^ 2 * sphUnitVec μ φ 2 ^ 2 =
        C * (1 - μ ^ 2) + A2 ^ 2 * μ ^ 2 := by
      simp only [sphUnitVec, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons, mul_pow, hs2, C]; ring
    have hden : A0 * sphUnitVec μ φ 0 ^ 2 + A1 * sphUnitVec μ φ 1 ^ 2 + A2 * sphUnitVec μ φ 2 ^ 2 =
        B * (1 + r ^ 2 * μ ^ 2) := by
      simp only [sphUnitVec, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons, mul_pow, hs2, B]
      rw [hr_sq]; field_simp [ne_of_gt hB_pos]; ring
    rw [hnum, hden]
    field_simp [ne_of_gt hB_pos, ne_of_gt hD_pos, ne_of_gt (by positivity : 0 < 1 + r ^ 2 * μ ^ 2)]
    rw [hr_sq]; field_simp [ne_of_gt hB_pos]; ring
  have hc_arc : Continuous (fun μ : ℝ => 1 / (1 + r ^ 2 * μ ^ 2)) :=
    continuous_const.div (continuous_const.add (continuous_const.mul (continuous_id.pow 2)))
      (fun μ => ne_of_gt (by positivity : 0 < 1 + r ^ 2 * μ ^ 2))
  have harc_int : (∫ μ in (-1 : ℝ)..1, 1 / (1 + r ^ 2 * μ ^ 2)) = (2 / r) * realArctan r := by
    have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
      (f := fun μ => (1 / r) * realArctan (r * μ)) (f' := fun μ => 1 / (1 + r ^ 2 * μ ^ 2))
      (a := (-1 : ℝ)) (b := 1)
      (fun μ _ => by
        have hd := ((m39_hasDerivAt_realArctan (r * μ)).comp μ ((hasDerivAt_id μ).const_mul r)).const_mul (1 / r)
        refine hd.congr_deriv ?_; field_simp [ne_of_gt hr_pos])
      (hc_arc.intervalIntegrable (-1) 1)
    rw [hftc, mul_one, mul_neg_one, m39_realArctan_neg]; ring
  have hi_c : IntervalIntegrable (fun _ : ℝ => -1 / (A2 - B)) volume (-1) 1 :=
    continuous_const.intervalIntegrable (-1) 1
  have hi_a : IntervalIntegrable (fun μ : ℝ => (A2 / ((A2 - B) * B)) * (1 / (1 + r ^ 2 * μ ^ 2))) volume (-1) 1 :=
    (continuous_const.mul hc_arc).intervalIntegrable (-1) 1
  rw [intervalIntegral.integral_congr hpt, intervalIntegral.integral_const_mul,
    intervalIntegral.integral_add hi_c hi_a,
    intervalIntegral.integral_const, smul_eq_mul, intervalIntegral.integral_const_mul, harc_int]
  have hBr : B * r = Real.sqrt (B * (A2 - B)) := by
    dsimp [r]
    rw [Real.sqrt_div (le_of_lt hD_pos), Real.sqrt_mul (le_of_lt hB_pos)]
    have hsq : Real.sqrt B * Real.sqrt B = B := Real.mul_self_sqrt (le_of_lt hB_pos)
    field_simp [ne_of_gt (Real.sqrt_pos.mpr hB_pos)]; linarith
  congr 1
  have h1 : A2 / ((A2 - B) * B) * (2 / r * realArctan r) =
      2 * A2 / ((A2 - B) * (B * r)) * realArctan r := by
    field_simp [ne_of_gt hB_pos, ne_of_gt hD_pos, ne_of_gt hr_pos]
  rw [h1, hBr]; ring

private lemma m39_rdt_triaxial_mu_split {s₁ β_S E₀ t : ℝ}
    (hs₁ : 0 < s₁) (hβ_gt : -(1 / 2 : ℝ) < β_S) (hβ_hi : β_S < 1) (ht : 0 < t) :
    let A0 := Real.exp (-2 * s₁ * t)
    let A1 := Real.exp (-2 * (s₁ * β_S) * t)
    let A2 := Real.exp (2 * s₁ * (1 + β_S) * t)
    let B : ℝ → ℝ := fun φ => A0 * (Real.cos φ) ^ 2 + A1 * (Real.sin φ) ^ 2
    let C : ℝ → ℝ := fun φ => A0 ^ 2 * (Real.cos φ) ^ 2 + A1 ^ 2 * (Real.sin φ) ^ 2
    let G : ℝ → ℝ := fun φ =>
      (A2 * B φ - C φ) * (-2 / (A2 - B φ) +
        (2 * A2 / ((A2 - B φ) * Real.sqrt (B φ * (A2 - B φ)))) * realArctan (Real.sqrt ((A2 - B φ) / B φ)))
    triaxialRdtIsoEnergy s₁ β_S E₀ t =
      (E₀ / 2) * (A0 + A1 + (1 / (4 * Real.pi)) * ∫ φ in (0 : ℝ)..(2 * Real.pi), G φ) := by
  dsimp only
  set A0 := Real.exp (-2 * s₁ * t)
  set A1 := Real.exp (-2 * (s₁ * β_S) * t)
  set A2 := Real.exp (2 * s₁ * (1 + β_S) * t)
  have hst : 0 < s₁ * t := mul_pos hs₁ ht
  have hA0_pos : 0 < A0 := Real.exp_pos _
  have hA1_pos : 0 < A1 := Real.exp_pos _
  have hA2_pos : 0 < A2 := Real.exp_pos _
  have hA0_lt_A1 : A0 < A1 := Real.exp_lt_exp.mpr (by nlinarith)
  have hA1_lt_A2 : A1 < A2 := Real.exp_lt_exp.mpr (by nlinarith)
  set B : ℝ → ℝ := fun φ => A0 * (Real.cos φ) ^ 2 + A1 * (Real.sin φ) ^ 2
  set C : ℝ → ℝ := fun φ => A0 ^ 2 * (Real.cos φ) ^ 2 + A1 ^ 2 * (Real.sin φ) ^ 2
  have hB_bounds : ∀ φ : ℝ, A0 ≤ B φ ∧ B φ ≤ A1 := fun φ => by
    have hsc := Real.sin_sq_add_cos_sq φ
    exact ⟨by dsimp [B]; nlinarith [sq_nonneg (Real.sin φ), sq_nonneg (Real.cos φ)],
      by dsimp [B]; nlinarith [sq_nonneg (Real.sin φ), sq_nonneg (Real.cos φ)]⟩
  have hden_pos : ∀ μ ∈ Set.Icc (-1 : ℝ) 1, ∀ φ : ℝ,
      0 < B φ * (1 - μ ^ 2) + A2 * μ ^ 2 := fun μ hμ φ => by
    have hB_pos : 0 < B φ := lt_of_lt_of_le hA0_pos (hB_bounds φ).1
    have h1m : 0 ≤ 1 - μ ^ 2 := by nlinarith [hμ.1, hμ.2]
    by_cases hμ0 : μ = 0
    · subst hμ0; simpa using hB_pos
    · nlinarith [mul_nonneg (le_of_lt hB_pos) h1m, mul_pos hA2_pos (sq_pos_of_ne_zero hμ0)]
  set G : ℝ → ℝ := fun φ =>
    (A2 * B φ - C φ) * (-2 / (A2 - B φ) +
      (2 * A2 / ((A2 - B φ) * Real.sqrt (B φ * (A2 - B φ)))) * realArctan (Real.sqrt ((A2 - B φ) / B φ)))
  have hmu_int : ∀ φ : ℝ,
      (∫ μ in (-1 : ℝ)..1,
        (A2 - (A0 ^ 2 * sphUnitVec μ φ 0 ^ 2 + A1 ^ 2 * sphUnitVec μ φ 1 ^ 2 + A2 ^ 2 * sphUnitVec μ φ 2 ^ 2) /
          (A0 * sphUnitVec μ φ 0 ^ 2 + A1 * sphUnitVec μ φ 1 ^ 2 + A2 * sphUnitVec μ φ 2 ^ 2))) = G φ :=
    fun φ => m39_rdt_triaxial_mu_inner hA0_pos hA0_lt_A1 hA1_lt_A2 φ
  unfold triaxialRdtIsoEnergy; dsimp only
  have hA2_int : A2 = (1 / (4 * Real.pi)) * unitSphereInt (fun _ => A2) := by
    unfold unitSphereInt; simp [intervalIntegral.integral_const, smul_eq_mul]
    field_simp [ne_of_gt Real.pi_pos]; ring
  set f_sph : ℝ → ℝ → ℝ := fun μ φ =>
    (A0 ^ 2 * sphUnitVec μ φ 0 ^ 2 + A1 ^ 2 * sphUnitVec μ φ 1 ^ 2 + A2 ^ 2 * sphUnitVec μ φ 2 ^ 2) /
      (A0 * sphUnitVec μ φ 0 ^ 2 + A1 * sphUnitVec μ φ 1 ^ 2 + A2 * sphUnitVec μ φ 2 ^ 2)
  have hcont_fsph : ContinuousOn (fun p : ℝ × ℝ => f_sph p.1 p.2)
      (Set.Icc (-1 : ℝ) 1 ×ˢ Set.Icc (0 : ℝ) (2 * Real.pi)) := by
    have hsp : Continuous (fun p : ℝ × ℝ => sphUnitVec p.1 p.2) := by
      refine continuous_pi fun i => ?_
      fin_cases i
      · change Continuous (fun p : ℝ × ℝ => Real.sqrt (1 - p.1 ^ 2) * Real.cos p.2); fun_prop
      · change Continuous (fun p : ℝ × ℝ => Real.sqrt (1 - p.1 ^ 2) * Real.sin p.2); fun_prop
      · change Continuous (fun p : ℝ × ℝ => p.1); fun_prop
    have hc0 := (continuous_apply 0).comp hsp
    have hc1 := (continuous_apply 1).comp hsp
    have hc2 := (continuous_apply 2).comp hsp
    refine ContinuousOn.div (by fun_prop) (by fun_prop) fun p hp => ?_
    have hs2 : Real.sqrt (1 - p.1 ^ 2) ^ 2 = 1 - p.1 ^ 2 := Real.sq_sqrt (by nlinarith [hp.1.1, hp.1.2])
    have hden : A0 * sphUnitVec p.1 p.2 0 ^ 2 + A1 * sphUnitVec p.1 p.2 1 ^ 2 + A2 * sphUnitVec p.1 p.2 2 ^ 2 =
        B p.2 * (1 - p.1 ^ 2) + A2 * p.1 ^ 2 := by
      simp only [sphUnitVec, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons, mul_pow, hs2, B]; ring
    rw [hden]; exact ne_of_gt (hden_pos p.1 hp.1 p.2)
  set I2 := unitSphereInt (fun _ => A2)
  set I := unitSphereInt (fun k =>
    (A0 ^ 2 * k 0 ^ 2 + A1 ^ 2 * k 1 ^ 2 + A2 ^ 2 * k 2 ^ 2) /
      (A0 * k 0 ^ 2 + A1 * k 1 ^ 2 + A2 * k 2 ^ 2))
  have hdiff_eq : I2 - I = ∫ φ in (0 : ℝ)..(2 * Real.pi), G φ := by
    rw [← intervalIntegral.integral_congr (fun φ _ => hmu_int φ)]
    exact m39_unitSphere_sub_const_fubini A2 hcont_fsph
  change (E₀ / 2) * (A0 + A1 + A2 - (1 / (4 * Real.pi)) * I) =
    (E₀ / 2) * (A0 + A1 + (1 / (4 * Real.pi)) * ∫ φ in (0 : ℝ)..(2 * Real.pi), G φ)
  have hA2_eq : A2 = (1 / (4 * Real.pi)) * I2 := hA2_int
  rw [← hdiff_eq, hA2_eq]; ring

private lemma m39_rdt_triaxial_G_squeeze {s₁ β_S t : ℝ}
    (hs₁ : 0 < s₁) (hβ_gt : -(1 / 2 : ℝ) < β_S) (hβ_hi : β_S < 1) (ht : 0 < t)
    (hε1_half : Real.exp (-2 * s₁ * (1 + 2 * β_S) * t) ≤ 1 / 2) (φ : ℝ) :
    let ε₁ := Real.exp (-2 * s₁ * (1 + 2 * β_S) * t)
    let ε₂ := Real.exp (-2 * s₁ * (1 - β_S) * t)
    let A0 := Real.exp (-2 * s₁ * t)
    let A1 := Real.exp (-2 * (s₁ * β_S) * t)
    let A2 := Real.exp (2 * s₁ * (1 + β_S) * t)
    let B := A0 * (Real.cos φ) ^ 2 + A1 * (Real.sin φ) ^ 2
    let C := A0 ^ 2 * (Real.cos φ) ^ 2 + A1 ^ 2 * (Real.sin φ) ^ 2
    let G := (A2 * B - C) * (-2 / (A2 - B) +
      (2 * A2 / ((A2 - B) * Real.sqrt (B * (A2 - B)))) * realArctan (Real.sqrt ((A2 - B) / B)))
    (1 - ε₁) * (2 * realArctan (Real.sqrt (1 / ε₁ - 1))) * |Real.sin φ| -
      4 * Real.exp (-s₁ * (1 + 2 * β_S) * t) ≤ G * Real.exp (-s₁ * t) ∧
    G * Real.exp (-s₁ * t) ≤
      (Real.pi / ((1 - ε₁) * Real.sqrt (1 - ε₁))) * (|Real.sin φ| + Real.sqrt ε₂) := by
  intro ε₁ ε₂ A0 A1 A2 B C G
  have hst : 0 < s₁ * t := mul_pos hs₁ ht
  have hA0_pos : 0 < A0 := Real.exp_pos _
  have hA1_pos : 0 < A1 := Real.exp_pos _
  have hA2_pos : 0 < A2 := Real.exp_pos _
  have hA0_lt_A1 : A0 < A1 := Real.exp_lt_exp.mpr (by nlinarith)
  have hA1_lt_A2 : A1 < A2 := Real.exp_lt_exp.mpr (by nlinarith)
  have hε1_eq : ε₁ = A1 / A2 := by dsimp [ε₁, A1, A2]; rw [← Real.exp_sub]; congr 1; ring
  have hε2_eq : ε₂ = A0 / A1 := by dsimp [ε₂, A0, A1]; rw [← Real.exp_sub]; congr 1; ring
  have h2A1_le : 2 * A1 ≤ A2 := by
    have : ε₁ ≤ 1 / 2 := hε1_half
    rw [hε1_eq, div_le_iff₀ hA2_pos] at this; linarith
  have hprod_A12 : A1 * A2 = Real.exp (2 * s₁ * t) := by dsimp [A1, A2]; rw [← Real.exp_add]; congr 1; ring
  have hA1_m1 : A1 * Real.exp (-s₁ * t) = Real.exp (-s₁ * (1 + 2 * β_S) * t) := by
    dsimp [A1]; rw [← Real.exp_add]; congr 1; ring
  have hsc := Real.sin_sq_add_cos_sq φ
  have hdiff : A1 * B - C = A0 * (A1 - A0) * (Real.cos φ) ^ 2 := by dsimp [B, C]; ring
  have hdiff_nn : 0 ≤ A0 * (A1 - A0) * (Real.cos φ) ^ 2 :=
    mul_nonneg (mul_nonneg (le_of_lt hA0_pos) (by linarith)) (sq_nonneg _)
  have hB_ge : A0 ≤ B := by dsimp [B]; nlinarith [sq_nonneg (Real.sin φ), sq_nonneg (Real.cos φ)]
  have hB_le : B ≤ A1 := by dsimp [B]; nlinarith [sq_nonneg (Real.sin φ), sq_nonneg (Real.cos φ)]
  have hC_le : C ≤ A1 * B := by linarith
  have hC_nn : 0 ≤ C := by dsimp [C]; positivity
  have hB_pos : 0 < B := lt_of_lt_of_le hA0_pos hB_ge
  have hD_pos : 0 < A2 - B := by linarith
  have h1mε_pos : 0 < 1 - ε₁ := by rw [hε1_eq, sub_pos, div_lt_one hA2_pos]; exact hA1_lt_A2
  have hAB_pos : 0 < A2 * B - C := by nlinarith
  have hsqB_eq : Real.exp (-s₁ * t) * Real.sqrt (A2 * B) =
      Real.sqrt ((Real.sin φ) ^ 2 + ε₂ * (Real.cos φ) ^ 2) := by
    have h1 : Real.exp (-s₁ * t) = Real.sqrt (Real.exp (-2 * s₁ * t)) := by
      rw [show -2 * s₁ * t = (-s₁ * t) + (-s₁ * t) by ring, Real.exp_add, ← sq,
        Real.sqrt_sq (le_of_lt (Real.exp_pos _))]
    rw [h1, ← Real.sqrt_mul (le_of_lt (Real.exp_pos _))]
    congr 1; dsimp [B]; rw [hε2_eq]
    have heq1 : Real.exp (-2 * s₁ * t) * A2 = 1 / A1 := by
      rw [eq_div_iff (ne_of_gt hA1_pos), mul_assoc, mul_comm A2 A1, hprod_A12, ← Real.exp_add]; simp
    calc Real.exp (-2 * s₁ * t) * (A2 * (A0 * Real.cos φ ^ 2 + A1 * Real.sin φ ^ 2))
        = (Real.exp (-2 * s₁ * t) * A2) * (A0 * Real.cos φ ^ 2 + A1 * Real.sin φ ^ 2) := by ring
      _ = (1 / A1) * (A0 * Real.cos φ ^ 2 + A1 * Real.sin φ ^ 2) := by rw [heq1]
      _ = Real.sin φ ^ 2 + A0 / A1 * Real.cos φ ^ 2 := by field_simp [ne_of_gt hA1_pos]; ring
  have hsqB_lo : |Real.sin φ| ≤ Real.exp (-s₁ * t) * Real.sqrt (A2 * B) := by
    rw [hsqB_eq, ← Real.sqrt_sq_eq_abs]
    have hnn : 0 ≤ ε₂ * Real.cos φ ^ 2 := by dsimp [ε₂]; positivity
    exact Real.sqrt_le_sqrt (by linarith)
  have hsqB_hi : Real.exp (-s₁ * t) * Real.sqrt (A2 * B) ≤ |Real.sin φ| + Real.sqrt ε₂ := by
    rw [hsqB_eq]
    have hε_nn : 0 ≤ ε₂ := by dsimp [ε₂]; positivity
    have hsq : Real.sin φ ^ 2 + ε₂ * Real.cos φ ^ 2 ≤ (|Real.sin φ| + Real.sqrt ε₂) ^ 2 := by
      have hc : Real.cos φ ^ 2 ≤ 1 := by nlinarith [sq_nonneg (Real.sin φ)]
      have h1 : ε₂ * Real.cos φ ^ 2 ≤ ε₂ := mul_le_of_le_one_right hε_nn hc
      have h2 : (|Real.sin φ| + Real.sqrt ε₂) ^ 2 =
          Real.sin φ ^ 2 + 2 * |Real.sin φ| * Real.sqrt ε₂ + ε₂ := by
        rw [add_sq, sq_abs, Real.sq_sqrt hε_nn]
      have hcross : 0 ≤ 2 * |Real.sin φ| * Real.sqrt ε₂ := by positivity
      linarith
    calc Real.sqrt (Real.sin φ ^ 2 + ε₂ * Real.cos φ ^ 2)
        ≤ Real.sqrt ((|Real.sin φ| + Real.sqrt ε₂) ^ 2) := Real.sqrt_le_sqrt hsq
      _ = |Real.sin φ| + Real.sqrt ε₂ := Real.sqrt_sq (by positivity)
  have hmain_fac : (A2 * B - C) * (2 * A2 / ((A2 - B) * Real.sqrt (B * (A2 - B)))) *
        Real.exp (-s₁ * t) =
      ((A2 * B - C) / (A2 * B)) / ((1 - B / A2) * Real.sqrt (1 - B / A2)) *
        (2 * (Real.exp (-s₁ * t) * Real.sqrt (A2 * B))) := by
    have h1m : 1 - B / A2 = (A2 - B) / A2 := by field_simp [ne_of_gt hA2_pos]
    rw [h1m, Real.sqrt_div (le_of_lt hD_pos), Real.sqrt_mul (le_of_lt hB_pos),
      Real.sqrt_mul (le_of_lt hA2_pos)]
    have hsqA2 : Real.sqrt A2 ^ 2 = A2 := Real.sq_sqrt (le_of_lt hA2_pos)
    have hsqB : Real.sqrt B ^ 2 = B := Real.sq_sqrt (le_of_lt hB_pos)
    field_simp [ne_of_gt hA2_pos, ne_of_gt hB_pos, ne_of_gt hD_pos,
      ne_of_gt (Real.sqrt_pos.mpr hA2_pos), ne_of_gt (Real.sqrt_pos.mpr hB_pos),
      ne_of_gt (Real.sqrt_pos.mpr hD_pos)]
    rw [hsqA2, hsqB, mul_comm]
  have hneg_lo : -(4 * Real.exp (-s₁ * (1 + 2 * β_S) * t)) ≤
      (A2 * B - C) * (-2 / (A2 - B)) * Real.exp (-s₁ * t) := by
    have hle : (A2 * B - C) / (A2 - B) ≤ 2 * A1 := by
      rw [div_le_iff₀ hD_pos]
      have h1 : A2 * B - C ≤ A2 * A1 := by linarith [mul_le_mul_of_nonneg_left hB_le (le_of_lt hA2_pos)]
      have h2 : A2 / 2 ≤ A2 - B := by linarith
      calc A2 * B - C ≤ A2 * A1 := h1
        _ = 2 * A1 * (A2 / 2) := by ring
        _ ≤ 2 * A1 * (A2 - B) := mul_le_mul_of_nonneg_left h2 (by positivity)
    have hmul := mul_le_mul_of_nonneg_right hle (le_of_lt (Real.exp_pos (-s₁ * t)))
    have hrew : (A2 * B - C) * (-2 / (A2 - B)) * Real.exp (-s₁ * t) =
        -2 * ((A2 * B - C) / (A2 - B) * Real.exp (-s₁ * t)) := by ring
    rw [hrew, ← hA1_m1]; linarith
  have hneg_hi : (A2 * B - C) * (-2 / (A2 - B)) * Real.exp (-s₁ * t) ≤ 0 :=
    mul_nonpos_of_nonpos_of_nonneg (mul_nonpos_of_nonneg_of_nonpos (le_of_lt hAB_pos)
      (div_nonpos_of_nonpos_of_nonneg (by norm_num) (le_of_lt hD_pos))) (le_of_lt (Real.exp_pos _))
  have hratio_lo : 1 - ε₁ ≤ (A2 * B - C) / (A2 * B) := by
    rw [hε1_eq, le_div_iff₀ (mul_pos hA2_pos hB_pos)]
    have h1 : (1 - A1 / A2) * (A2 * B) = A2 * B - A1 * B := by field_simp [ne_of_gt hA2_pos]
    rw [h1]; linarith
  have hratio_hi : (A2 * B - C) / (A2 * B) ≤ 1 := by
    rw [div_le_one (mul_pos hA2_pos hB_pos)]; linarith
  have h1mB_ge : 1 - ε₁ ≤ 1 - B / A2 := by
    rw [hε1_eq]; linarith [div_le_div_of_nonneg_right hB_le (le_of_lt hA2_pos)]
  have h1mB_pos : 0 < 1 - B / A2 := lt_of_lt_of_le h1mε_pos h1mB_ge
  have h1mB_le1 : 1 - B / A2 ≤ 1 := by linarith [div_pos hB_pos hA2_pos]
  have hden32_le1 : (1 - B / A2) * Real.sqrt (1 - B / A2) ≤ 1 := by
    have hs1 : Real.sqrt (1 - B / A2) ≤ 1 := by
      calc Real.sqrt (1 - B / A2) ≤ Real.sqrt 1 := Real.sqrt_le_sqrt h1mB_le1
        _ = 1 := Real.sqrt_one
    calc (1 - B / A2) * Real.sqrt (1 - B / A2)
        ≤ 1 * 1 := mul_le_mul h1mB_le1 hs1 (Real.sqrt_nonneg _) zero_le_one
      _ = 1 := one_mul 1
  have hden32_ge : (1 - ε₁) * Real.sqrt (1 - ε₁) ≤ (1 - B / A2) * Real.sqrt (1 - B / A2) :=
    mul_le_mul h1mB_ge (Real.sqrt_le_sqrt h1mB_ge) (Real.sqrt_nonneg _) (by linarith)
  have harc_lo : realArctan (Real.sqrt (1 / ε₁ - 1)) ≤ realArctan (Real.sqrt ((A2 - B) / B)) := by
    apply m39_realArctan_mono; apply Real.sqrt_le_sqrt
    rw [hε1_eq, one_div_div]
    have h1 : A2 / A1 ≤ A2 / B := div_le_div_of_nonneg_left (le_of_lt hA2_pos) hB_pos hB_le
    have h2 : (A2 - B) / B = A2 / B - 1 := by field_simp [ne_of_gt hB_pos]
    linarith
  have harc_hi : realArctan (Real.sqrt ((A2 - B) / B)) ≤ Real.pi / 2 :=
    le_of_lt (m39_realArctan_lt_pi_div_two _)
  have harc_nn : 0 ≤ realArctan (Real.sqrt (1 / ε₁ - 1)) :=
    m39_realArctan_nonneg (Real.sqrt_nonneg _)
  have hG_split : G * Real.exp (-s₁ * t) =
      (A2 * B - C) * (-2 / (A2 - B)) * Real.exp (-s₁ * t) +
      ((A2 * B - C) / (A2 * B)) / ((1 - B / A2) * Real.sqrt (1 - B / A2)) *
        (2 * (Real.exp (-s₁ * t) * Real.sqrt (A2 * B))) *
        realArctan (Real.sqrt ((A2 - B) / B)) := by
    dsimp [G]; rw [← hmain_fac]; ring
  rw [hG_split]
  refine ⟨?_, ?_⟩
  · have hc1 : 1 - ε₁ ≤ ((A2 * B - C) / (A2 * B)) / ((1 - B / A2) * Real.sqrt (1 - B / A2)) := by
      calc 1 - ε₁ ≤ (A2 * B - C) / (A2 * B) := hratio_lo
        _ ≤ ((A2 * B - C) / (A2 * B)) / ((1 - B / A2) * Real.sqrt (1 - B / A2)) :=
            le_div_self (by positivity) (mul_pos (lt_of_lt_of_le h1mε_pos h1mB_ge)
              (Real.sqrt_pos.mpr (lt_of_lt_of_le h1mε_pos h1mB_ge))) hden32_le1
    have hprod1 : (1 - ε₁) * (2 * |Real.sin φ|) ≤
        ((A2 * B - C) / (A2 * B)) / ((1 - B / A2) * Real.sqrt (1 - B / A2)) *
          (2 * (Real.exp (-s₁ * t) * Real.sqrt (A2 * B))) :=
      mul_le_mul hc1 (by linarith) (by positivity) (by positivity)
    have hprod2 := mul_le_mul hprod1 harc_lo harc_nn (by positivity)
    linarith
  · have hc2 : ((A2 * B - C) / (A2 * B)) / ((1 - B / A2) * Real.sqrt (1 - B / A2)) ≤
        1 / ((1 - ε₁) * Real.sqrt (1 - ε₁)) := by
      calc ((A2 * B - C) / (A2 * B)) / ((1 - B / A2) * Real.sqrt (1 - B / A2))
          ≤ 1 / ((1 - B / A2) * Real.sqrt (1 - B / A2)) :=
            div_le_div_of_nonneg_right hratio_hi (by positivity)
        _ ≤ 1 / ((1 - ε₁) * Real.sqrt (1 - ε₁)) :=
            div_le_div_of_nonneg_left zero_le_one (mul_pos h1mε_pos (Real.sqrt_pos.mpr h1mε_pos)) hden32_ge
    have hprod1 : ((A2 * B - C) / (A2 * B)) / ((1 - B / A2) * Real.sqrt (1 - B / A2)) *
          (2 * (Real.exp (-s₁ * t) * Real.sqrt (A2 * B))) ≤
        (1 / ((1 - ε₁) * Real.sqrt (1 - ε₁))) * (2 * (|Real.sin φ| + Real.sqrt ε₂)) :=
      mul_le_mul hc2 (by linarith) (by positivity) (by positivity)
    have hprod2 := mul_le_mul hprod1 harc_hi (le_trans harc_nn harc_lo) (by positivity)
    have hrhs : (1 / ((1 - ε₁) * Real.sqrt (1 - ε₁))) * (2 * (|Real.sin φ| + Real.sqrt ε₂)) * (Real.pi / 2) =
        Real.pi / ((1 - ε₁) * Real.sqrt (1 - ε₁)) * (|Real.sin φ| + Real.sqrt ε₂) := by ring
    linarith

private lemma thm114_part_b3_asymp :
    -- Exact universal asymptotic limit E_iso(t) e^{-s₁ t} → ½ E₀ for ALL β_S ∈ [-1/2, 1) (vs π/4 at β_S = +1)
    (∀ (s₁ β_S E₀ : ℝ), 0 < s₁ → -(1 / 2 : ℝ) ≤ β_S → β_S < 1 → 0 < E₀ →
      Tendsto (fun t => triaxialRdtIsoEnergy s₁ β_S E₀ t * Real.exp (-s₁ * t))
        atTop (nhds ((1 / 2 : ℝ) * E₀))) ∧
    (∀ E₀ : ℝ, 0 < E₀ → (1 / 2 : ℝ) * E₀ < (Real.pi / 4) * E₀) := by
  refine ⟨?_, fun E₀ hE₀ => by nlinarith [m39_pi_gt_two]⟩
  intro s₁ β_S E₀ hs₁ hβ_lo hβ_hi hE₀
  rcases eq_or_lt_of_le hβ_lo with rfl | hβ_gt
  · exact (thm114_part_b2_uniaxial s₁ E₀ hs₁ hE₀).2
  have h1p2β : 0 < 1 + 2 * β_S := by linarith
  have h1mβ : 0 < 1 - β_S := by linarith
  set ε₁ : ℝ → ℝ := fun t => Real.exp (-2 * s₁ * (1 + 2 * β_S) * t)
  set ε₂ : ℝ → ℝ := fun t => Real.exp (-2 * s₁ * (1 - β_S) * t)
  have hε1_zero : Tendsto ε₁ atTop (nhds 0) := by
    have h := tendsto_neg_atTop_atBot.comp (tendsto_id.const_mul_atTop (by positivity : 0 < 2 * s₁ * (1 + 2 * β_S)))
    exact (Real.tendsto_exp_atBot.comp h).congr fun t => by dsimp only [Function.comp_apply, id_eq, ε₁]; congr 1; ring
  have hε2_zero : Tendsto ε₂ atTop (nhds 0) := by
    have h := tendsto_neg_atTop_atBot.comp (tendsto_id.const_mul_atTop (by positivity : 0 < 2 * s₁ * (1 - β_S)))
    exact (Real.tendsto_exp_atBot.comp h).congr fun t => by dsimp only [Function.comp_apply, id_eq, ε₂]; congr 1; ring
  have hL_lim : Tendsto (fun t => (E₀ / 2) *
      ((1 - ε₁ t) * (2 / Real.pi) * realArctan (Real.sqrt (1 / ε₁ t - 1)) -
        2 * Real.exp (-s₁ * (1 + 2 * β_S) * t))) atTop (nhds ((1 / 2 : ℝ) * E₀)) := by
    have hinv_top : Tendsto (fun t => 1 / ε₁ t - 1) atTop atTop := by
      have hpos : ∀ᶠ t in atTop, 0 < ε₁ t := Filter.Eventually.of_forall fun _ => Real.exp_pos _
      have h1 : Tendsto (fun t => (ε₁ t)⁻¹) atTop atTop :=
        Tendsto.inv_tendsto_nhdsGT_zero (tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within _ hε1_zero hpos)
      exact (h1.atTop_add (tendsto_const_nhds (x := (-1 : ℝ)))).congr fun t => by simp [one_div, sub_eq_add_neg]
    have hsq_top : Tendsto (fun t => Real.sqrt (1 / ε₁ t - 1)) atTop atTop :=
      Filter.tendsto_atTop_atTop.mpr fun b => by
        obtain ⟨T, hT⟩ := Filter.tendsto_atTop_atTop.mp hinv_top ((max b 0) ^ 2)
        refine ⟨T, fun t ht => le_trans (le_max_left b 0)
          (by rw [← Real.sqrt_sq (le_max_right b 0)]; exact Real.sqrt_le_sqrt (hT t ht))⟩
    have harc := m39_tendsto_realArctan_atTop.comp hsq_top
    have hrem : Tendsto (fun t => 2 * Real.exp (-s₁ * (1 + 2 * β_S) * t)) atTop (nhds 0) := by
      have h := tendsto_neg_atTop_atBot.comp (tendsto_id.const_mul_atTop (by positivity : 0 < s₁ * (1 + 2 * β_S)))
      have h0 : Tendsto (fun t => Real.exp (-s₁ * (1 + 2 * β_S) * t)) atTop (nhds 0) :=
        (Real.tendsto_exp_atBot.comp h).congr fun t => by dsimp only [Function.comp_apply, id_eq]; congr 1; ring
      simpa using h0.const_mul (2 : ℝ)
    have hcomb := (((((tendsto_const_nhds (x := (1 : ℝ))).sub hε1_zero).mul
      (tendsto_const_nhds (x := (2 / Real.pi)))).mul harc).sub hrem).const_mul (E₀ / 2)
    have hval : (E₀ / 2) * ((1 - 0) * (2 / Real.pi) * (Real.pi / 2) - 0) = (1 / 2 : ℝ) * E₀ := by
      field_simp [ne_of_gt Real.pi_pos]; ring
    rwa [hval] at hcomb
  have hU_lim : Tendsto (fun t => (E₀ / 2) *
      (Real.exp (-3 * s₁ * t) + Real.exp (-s₁ * (1 + 2 * β_S) * t) +
        (1 + (Real.pi / 2) * Real.sqrt (ε₂ t)) / ((1 - ε₁ t) * Real.sqrt (1 - ε₁ t))))
      atTop (nhds ((1 / 2 : ℝ) * E₀)) := by
    have h1 : Tendsto (fun t => Real.exp (-3 * s₁ * t)) atTop (nhds 0) := by
      have h := tendsto_neg_atTop_atBot.comp (tendsto_id.const_mul_atTop (by positivity : 0 < 3 * s₁))
      exact (Real.tendsto_exp_atBot.comp h).congr fun t => by dsimp only [Function.comp_apply, id_eq]; congr 1; ring
    have h2 : Tendsto (fun t => Real.exp (-s₁ * (1 + 2 * β_S) * t)) atTop (nhds 0) := by
      have h := tendsto_neg_atTop_atBot.comp (tendsto_id.const_mul_atTop (by positivity : 0 < s₁ * (1 + 2 * β_S)))
      exact (Real.tendsto_exp_atBot.comp h).congr fun t => by dsimp only [Function.comp_apply, id_eq]; congr 1; ring
    have hnum : Tendsto (fun t => 1 + (Real.pi / 2) * Real.sqrt (ε₂ t)) atTop (nhds 1) := by
      have hs := Real.continuous_sqrt.continuousAt.tendsto.comp hε2_zero
      simpa [Real.sqrt_zero] using tendsto_const_nhds.add (hs.const_mul (Real.pi / 2))
    have hden : Tendsto (fun t => (1 - ε₁ t) * Real.sqrt (1 - ε₁ t)) atTop (nhds 1) := by
      have h1m := tendsto_const_nhds (x := (1 : ℝ)) |>.sub hε1_zero
      simpa [Real.sqrt_one] using h1m.mul (Real.continuous_sqrt.continuousAt.tendsto.comp h1m)
    have hcomb := ((h1.add h2).add (hnum.div hden one_ne_zero)).const_mul (E₀ / 2)
    have hval : (E₀ / 2) * (0 + 0 + 1 / 1) = (1 / 2 : ℝ) * E₀ := by ring
    rwa [hval] at hcomb
  have hsqz : ∀ t : ℝ, 0 < t → ε₁ t ≤ 1 / 2 →
      (E₀ / 2) * ((1 - ε₁ t) * (2 / Real.pi) * realArctan (Real.sqrt (1 / ε₁ t - 1)) -
        2 * Real.exp (-s₁ * (1 + 2 * β_S) * t)) ≤
        triaxialRdtIsoEnergy s₁ β_S E₀ t * Real.exp (-s₁ * t) ∧
      triaxialRdtIsoEnergy s₁ β_S E₀ t * Real.exp (-s₁ * t) ≤
      (E₀ / 2) * (Real.exp (-3 * s₁ * t) + Real.exp (-s₁ * (1 + 2 * β_S) * t) +
        (1 + (Real.pi / 2) * Real.sqrt (ε₂ t)) / ((1 - ε₁ t) * Real.sqrt (1 - ε₁ t))) := by
    intro t ht hε1_half
    set A0 := Real.exp (-2 * s₁ * t)
    set A1 := Real.exp (-2 * (s₁ * β_S) * t)
    set A2 := Real.exp (2 * s₁ * (1 + β_S) * t)
    have hst : 0 < s₁ * t := mul_pos hs₁ ht
    have hA0_pos : 0 < A0 := Real.exp_pos _
    have hA1_pos : 0 < A1 := Real.exp_pos _
    have hA2_pos : 0 < A2 := Real.exp_pos _
    have hA0_lt_A1 : A0 < A1 := Real.exp_lt_exp.mpr (by nlinarith)
    have hA1_lt_A2 : A1 < A2 := Real.exp_lt_exp.mpr (by nlinarith)
    have hA1_m1 : A1 * Real.exp (-s₁ * t) = Real.exp (-s₁ * (1 + 2 * β_S) * t) := by
      dsimp [A1]; rw [← Real.exp_add]; congr 1; ring
    have hA0_m1 : A0 * Real.exp (-s₁ * t) = Real.exp (-3 * s₁ * t) := by
      dsimp [A0]; rw [← Real.exp_add]; congr 1; ring
    set B : ℝ → ℝ := fun φ => A0 * (Real.cos φ) ^ 2 + A1 * (Real.sin φ) ^ 2
    set C : ℝ → ℝ := fun φ => A0 ^ 2 * (Real.cos φ) ^ 2 + A1 ^ 2 * (Real.sin φ) ^ 2
    have hB_bounds : ∀ φ : ℝ, A0 ≤ B φ ∧ B φ ≤ A1 := fun φ => by
      have hsc := Real.sin_sq_add_cos_sq φ
      exact ⟨by dsimp [B]; nlinarith [sq_nonneg (Real.sin φ), sq_nonneg (Real.cos φ)],
        by dsimp [B]; nlinarith [sq_nonneg (Real.sin φ), sq_nonneg (Real.cos φ)]⟩
    set G : ℝ → ℝ := fun φ =>
      (A2 * B φ - C φ) * (-2 / (A2 - B φ) +
        (2 * A2 / ((A2 - B φ) * Real.sqrt (B φ * (A2 - B φ)))) * realArctan (Real.sqrt ((A2 - B φ) / B φ)))
    have hE_eq : triaxialRdtIsoEnergy s₁ β_S E₀ t =
        (E₀ / 2) * (A0 + A1 + (1 / (4 * Real.pi)) * ∫ φ in (0 : ℝ)..(2 * Real.pi), G φ) :=
      m39_rdt_triaxial_mu_split hs₁ hβ_gt hβ_hi ht
    have hG_cont : Continuous G := by
      have hB_cont : Continuous B := by dsimp [B]; fun_prop
      have hC_cont : Continuous C := by dsimp [C]; fun_prop
      have hB_ne : ∀ φ, B φ ≠ 0 := fun φ => ne_of_gt (lt_of_lt_of_le hA0_pos (hB_bounds φ).1)
      have hD_ne : ∀ φ, A2 - B φ ≠ 0 := fun φ => ne_of_gt (by linarith [(hB_bounds φ).2])
      have hsq_ne : ∀ φ, Real.sqrt (B φ * (A2 - B φ)) ≠ 0 := fun φ =>
        ne_of_gt (Real.sqrt_pos.mpr (mul_pos (lt_of_lt_of_le hA0_pos (hB_bounds φ).1) (by linarith [(hB_bounds φ).2])))
      dsimp [G]
      exact ((continuous_const.mul hB_cont).sub hC_cont).mul
        ((continuous_const.div (continuous_const.sub hB_cont) hD_ne).add
          ((continuous_const.div ((continuous_const.sub hB_cont).mul
            (Real.continuous_sqrt.comp (hB_cont.mul (continuous_const.sub hB_cont))))
            (fun φ => mul_ne_zero (hD_ne φ) (hsq_ne φ))).mul
            (m39_realArctan_continuous.comp (Real.continuous_sqrt.comp
              ((continuous_const.sub hB_cont).div hB_cont hB_ne)))))
    have hG_sqz : ∀ φ : ℝ,
        (1 - ε₁ t) * (2 * realArctan (Real.sqrt (1 / ε₁ t - 1))) * |Real.sin φ| -
          4 * Real.exp (-s₁ * (1 + 2 * β_S) * t) ≤ G φ * Real.exp (-s₁ * t) ∧
        G φ * Real.exp (-s₁ * t) ≤
          (Real.pi / ((1 - ε₁ t) * Real.sqrt (1 - ε₁ t))) * (|Real.sin φ| + Real.sqrt (ε₂ t)) :=
      fun φ => m39_rdt_triaxial_G_squeeze hs₁ hβ_gt hβ_hi ht hε1_half φ
    have hiG : IntervalIntegrable (fun φ : ℝ => G φ * Real.exp (-s₁ * t)) volume 0 (2 * Real.pi) :=
      (hG_cont.mul continuous_const).intervalIntegrable 0 (2 * Real.pi)
    have hlo_int :
        (1 - ε₁ t) * (2 / Real.pi) * realArctan (Real.sqrt (1 / ε₁ t - 1)) -
          2 * Real.exp (-s₁ * (1 + 2 * β_S) * t) ≤
        (1 / (4 * Real.pi)) * ∫ φ in (0 : ℝ)..(2 * Real.pi), G φ * Real.exp (-s₁ * t) := by
      have hi1 : IntervalIntegrable (fun φ : ℝ =>
          (1 - ε₁ t) * (2 * realArctan (Real.sqrt (1 / ε₁ t - 1))) * |Real.sin φ|) volume 0 (2 * Real.pi) :=
        (continuous_const.mul (continuous_abs.comp Real.continuous_sin)).intervalIntegrable 0 (2 * Real.pi)
      have hi2 : IntervalIntegrable (fun _ : ℝ => 4 * Real.exp (-s₁ * (1 + 2 * β_S) * t)) volume 0 (2 * Real.pi) :=
        continuous_const.intervalIntegrable 0 (2 * Real.pi)
      have hmono := intervalIntegral.integral_mono_on (by positivity : (0 : ℝ) ≤ 2 * Real.pi)
        (hi1.sub hi2) hiG (fun φ _ => (hG_sqz φ).1)
      rw [intervalIntegral.integral_sub hi1 hi2,
          intervalIntegral.integral_const_mul, intervalIntegral.integral_const, smul_eq_mul,
          m39_int_abs_sin_2pi] at hmono
      have hmul := mul_le_mul_of_nonneg_left hmono (by positivity : (0 : ℝ) ≤ 1 / (4 * Real.pi))
      have hlhs : 1 / (4 * Real.pi) * ((1 - ε₁ t) * (2 * realArctan (Real.sqrt (1 / ε₁ t - 1))) * 4 -
          (2 * Real.pi - 0) * (4 * Real.exp (-s₁ * (1 + 2 * β_S) * t))) =
          (1 - ε₁ t) * (2 / Real.pi) * realArctan (Real.sqrt (1 / ε₁ t - 1)) -
            2 * Real.exp (-s₁ * (1 + 2 * β_S) * t) := by
        field_simp [ne_of_gt Real.pi_pos]; ring
      linarith
    have hhi_int :
        (1 / (4 * Real.pi)) * ∫ φ in (0 : ℝ)..(2 * Real.pi), G φ * Real.exp (-s₁ * t) ≤
        (1 + (Real.pi / 2) * Real.sqrt (ε₂ t)) / ((1 - ε₁ t) * Real.sqrt (1 - ε₁ t)) := by
      have hi_s : IntervalIntegrable (fun φ : ℝ => |Real.sin φ|) volume 0 (2 * Real.pi) :=
        (continuous_abs.comp Real.continuous_sin).intervalIntegrable 0 (2 * Real.pi)
      have hi_c : IntervalIntegrable (fun _ : ℝ => Real.sqrt (ε₂ t)) volume 0 (2 * Real.pi) :=
        continuous_const.intervalIntegrable 0 (2 * Real.pi)
      have hmono := intervalIntegral.integral_mono_on (by positivity : (0 : ℝ) ≤ 2 * Real.pi)
        hiG ((hi_s.add hi_c).const_mul (Real.pi / ((1 - ε₁ t) * Real.sqrt (1 - ε₁ t))))
        (fun φ _ => (hG_sqz φ).2)
      rw [intervalIntegral.integral_const_mul, intervalIntegral.integral_add hi_s hi_c,
          m39_int_abs_sin_2pi, intervalIntegral.integral_const, smul_eq_mul] at hmono
      have hmul := mul_le_mul_of_nonneg_left hmono (by positivity : (0 : ℝ) ≤ 1 / (4 * Real.pi))
      have hrhs : 1 / (4 * Real.pi) * (Real.pi / ((1 - ε₁ t) * Real.sqrt (1 - ε₁ t)) *
          (4 + (2 * Real.pi - 0) * Real.sqrt (ε₂ t))) =
          (1 + (Real.pi / 2) * Real.sqrt (ε₂ t)) / ((1 - ε₁ t) * Real.sqrt (1 - ε₁ t)) := by
        have h1mε_pos : 0 < 1 - ε₁ t := by linarith
        field_simp [ne_of_gt Real.pi_pos, ne_of_gt h1mε_pos, ne_of_gt (Real.sqrt_pos.mpr h1mε_pos)]; ring
      linarith
    have hE_mul : triaxialRdtIsoEnergy s₁ β_S E₀ t * Real.exp (-s₁ * t) =
        (E₀ / 2) * (Real.exp (-3 * s₁ * t) + Real.exp (-s₁ * (1 + 2 * β_S) * t) +
          (1 / (4 * Real.pi)) * ∫ φ in (0 : ℝ)..(2 * Real.pi), G φ * Real.exp (-s₁ * t)) := by
      rw [hE_eq, intervalIntegral.integral_mul_const]
      calc (E₀ / 2) * (A0 + A1 + 1 / (4 * Real.pi) * ∫ φ in (0 : ℝ)..(2 * Real.pi), G φ) * Real.exp (-s₁ * t)
          = (E₀ / 2) * (A0 * Real.exp (-s₁ * t) + A1 * Real.exp (-s₁ * t) +
              1 / (4 * Real.pi) * ((∫ φ in (0 : ℝ)..(2 * Real.pi), G φ) * Real.exp (-s₁ * t))) := by ring
        _ = _ := by rw [hA0_m1, hA1_m1]
    rw [hE_mul]
    have h0_nn : 0 ≤ Real.exp (-3 * s₁ * t) + Real.exp (-s₁ * (1 + 2 * β_S) * t) := by positivity
    refine ⟨mul_le_mul_of_nonneg_left (by linarith) (by positivity),
      mul_le_mul_of_nonneg_left (by linarith) (by positivity)⟩
  have hev_half : ∀ᶠ t in atTop, ε₁ t ≤ 1 / 2 :=
    hε1_zero.eventually (Iic_mem_nhds (by norm_num : (0 : ℝ) < 1 / 2))
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le' hL_lim hU_lim
    (by filter_upwards [eventually_gt_atTop (0 : ℝ), hev_half] with t ht hhalf; exact (hsqz t ht hhalf).1)
    (by filter_upwards [eventually_gt_atTop (0 : ℝ), hev_half] with t ht hhalf; exact (hsqz t ht hhalf).2)

private lemma m39_ce16_init_and_ode {s₁ β_S : ℝ} (hβ_pos : 0 < β_S) (hβ_le1 : β_S ≤ 1) :
    let S := triaxialStrainMat s₁ β_S
    let k := ce16ObliqueK s₁ β_S
    let u0 := ce16ObliqueU0 β_S
    let u := ce16ObliqueVel s₁ β_S
    let E0 : ℝ → ℝ := fun t => Real.exp (-s₁ * t)
    let E1 : ℝ → ℝ := fun t => Real.exp (-(s₁ * β_S) * t)
    let E2 : ℝ → ℝ := fun t => Real.exp (s₁ * (1 + β_S) * t)
    let D : ℝ → ℝ := fun t => E0 t ^ 2 + E1 t ^ 2 + E2 t ^ 2
    vecSqNorm u0 = 1 ∧
    vecDot (k 0) u0 = 0 ∧
    quadForm u0 S = 0 ∧
    u 0 = u0 ∧
    u0 1 - u0 2 < 0 ∧
    (∀ t : ℝ,
      0 < vecSqNorm (k t) ∧
      vecDot (k t) (u t) = 0 ∧
      (∀ i : Fin 3, HasDerivAt (fun τ => u τ i)
        ((-(S *ᵥ u t) + (2 * vecDot (k t) (S *ᵥ u t) / vecSqNorm (k t)) • k t) i) t) ∧
      HasDerivAt (fun τ => (1 / 2 : ℝ) * vecSqNorm (u τ)) (-quadForm (u t) S) t) ∧
    (∀ t : ℝ,
      u t 0 = E0 t * ((u0 0 - u0 1) * E1 t ^ 2 + (u0 0 - u0 2) * E2 t ^ 2) / D t ∧
      u t 1 = E1 t * ((u0 1 - u0 0) * E0 t ^ 2 + (u0 1 - u0 2) * E2 t ^ 2) / D t ∧
      u t 2 = E2 t * ((u0 2 - u0 0) * E0 t ^ 2 + (u0 2 - u0 1) * E1 t ^ 2) / D t) := by
  dsimp only
  set S := triaxialStrainMat s₁ β_S
  set k := ce16ObliqueK s₁ β_S
  set u0 := ce16ObliqueU0 β_S
  set u := ce16ObliqueVel s₁ β_S
  have hs2_pos : (0 : ℝ) < Real.sqrt 2 := Real.sqrt_pos.mpr (by norm_num)
  have hs3_pos : (0 : ℝ) < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
  have hs6_pos : (0 : ℝ) < Real.sqrt 6 := Real.sqrt_pos.mpr (by norm_num)
  have hs2_sq : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have hs3_sq : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have hs6_sq : Real.sqrt 6 ^ 2 = 6 := Real.sq_sqrt (by norm_num)
  have hs26 : Real.sqrt 2 * Real.sqrt 6 = 2 * Real.sqrt 3 := by
    rw [← Real.sqrt_mul (by norm_num : (0 : ℝ) ≤ 2),
      show (2 : ℝ) * 6 = 2 ^ 2 * 3 by norm_num,
      Real.sqrt_mul (by positivity), Real.sqrt_sq (by norm_num)]
  set Bq := (1 - β_S) / Real.sqrt 3
  set Cq := -(1 + β_S) / 2
  set disc := Bq ^ 2 + (1 + β_S) ^ 2
  set r := (-Bq + Real.sqrt disc) / (2 * Cq)
  set nrm := Real.sqrt (1 + r ^ 2)
  have h1pβ : 0 < 1 + β_S := by linarith
  have hCq_neg : Cq < 0 := by dsimp [Cq]; linarith
  have hBq_nn : 0 ≤ Bq := div_nonneg (by linarith) (le_of_lt hs3_pos)
  have hdisc_gt : Bq ^ 2 < disc := by dsimp [disc]; linarith [sq_pos_of_pos h1pβ]
  have hdisc_pos : 0 < disc := lt_of_le_of_lt (sq_nonneg Bq) hdisc_gt
  have hsd_sq : Real.sqrt disc ^ 2 = disc := Real.sq_sqrt (le_of_lt hdisc_pos)
  have hsd_gt_Bq : Bq < Real.sqrt disc := by
    nlinarith [Real.sqrt_nonneg disc, hsd_sq, hdisc_gt]
  have hr_neg : r < 0 := div_neg_of_pos_of_neg (by linarith) (by linarith)
  have hr_quad : Cq * r ^ 2 + Bq * r - Cq = 0 := by
    have hCq_ne : Cq ≠ 0 := ne_of_lt hCq_neg
    have h1 : 2 * Cq * r + Bq = Real.sqrt disc := by
      dsimp [r]; field_simp [hCq_ne]; ring
    have hsq : (2 * Cq * r + Bq) ^ 2 = disc := by rw [h1, hsd_sq]
    have h4 : 4 * Cq * (Cq * r ^ 2 + Bq * r - Cq) = 0 := by
      have hdisc_eq : disc = Bq ^ 2 + 4 * Cq ^ 2 := by dsimp [disc, Cq]; ring
      linarith
    exact (mul_eq_zero.mp h4).resolve_left (by linarith)
  have hnrm_pos : 0 < nrm := Real.sqrt_pos.mpr (by positivity)
  have hnrm_sq : nrm ^ 2 = 1 + r ^ 2 := Real.sq_sqrt (by positivity)
  have hu0_0 : u0 0 = nrm⁻¹ * (1 / Real.sqrt 2 + r * (1 / Real.sqrt 6)) := by
    simp [u0, ce16ObliqueU0, Bq, Cq, disc, r, nrm]
  have hu0_1 : u0 1 = nrm⁻¹ * (-(1 / Real.sqrt 2) + r * (1 / Real.sqrt 6)) := by
    simp [u0, ce16ObliqueU0, Bq, Cq, disc, r, nrm]
  have hu0_2 : u0 2 = nrm⁻¹ * (r * -(2 / Real.sqrt 6)) := by
    simp [u0, ce16ObliqueU0, Bq, Cq, disc, r, nrm]
  have hdiff12_neg : u0 1 - u0 2 < 0 := by
    rw [hu0_1, hu0_2]
    have hfac : nrm⁻¹ * (-(1 / Real.sqrt 2) + r * (1 / Real.sqrt 6)) -
        nrm⁻¹ * (r * -(2 / Real.sqrt 6)) =
        nrm⁻¹ * (-(1 / Real.sqrt 2) + 3 * r / Real.sqrt 6) := by ring
    rw [hfac]
    have h1 : 0 < 1 / Real.sqrt 2 := div_pos one_pos hs2_pos
    have h2 : 3 * r / Real.sqrt 6 < 0 := div_neg_of_neg_of_pos (by linarith) hs6_pos
    exact mul_neg_of_pos_of_neg (inv_pos.mpr hnrm_pos) (by linarith)
  have hcross : (1 / Real.sqrt 2) * (1 / Real.sqrt 6) = 1 / (2 * Real.sqrt 3) := by
    rw [one_div_mul_one_div, hs26]
  have hsq_p : (1 / Real.sqrt 2 + r * (1 / Real.sqrt 6)) ^ 2 =
      1 / 2 + r / Real.sqrt 3 + r ^ 2 / 6 := by
    have h1 : (1 / Real.sqrt 2) ^ 2 = 1 / 2 := by rw [div_pow, one_pow, hs2_sq]
    have h2 : (1 / Real.sqrt 6) ^ 2 = 1 / 6 := by rw [div_pow, one_pow, hs6_sq]
    calc (1 / Real.sqrt 2 + r * (1 / Real.sqrt 6)) ^ 2
        = (1 / Real.sqrt 2) ^ 2 + 2 * r * ((1 / Real.sqrt 2) * (1 / Real.sqrt 6)) +
            r ^ 2 * (1 / Real.sqrt 6) ^ 2 := by ring
      _ = 1 / 2 + 2 * r * (1 / (2 * Real.sqrt 3)) + r ^ 2 * (1 / 6) := by rw [h1, h2, hcross]
      _ = 1 / 2 + r / Real.sqrt 3 + r ^ 2 / 6 := by ring
  have hsq_m : (-(1 / Real.sqrt 2) + r * (1 / Real.sqrt 6)) ^ 2 =
      1 / 2 - r / Real.sqrt 3 + r ^ 2 / 6 := by
    have h1 : (1 / Real.sqrt 2) ^ 2 = 1 / 2 := by rw [div_pow, one_pow, hs2_sq]
    have h2 : (1 / Real.sqrt 6) ^ 2 = 1 / 6 := by rw [div_pow, one_pow, hs6_sq]
    calc (-(1 / Real.sqrt 2) + r * (1 / Real.sqrt 6)) ^ 2
        = (1 / Real.sqrt 2) ^ 2 - 2 * r * ((1 / Real.sqrt 2) * (1 / Real.sqrt 6)) +
            r ^ 2 * (1 / Real.sqrt 6) ^ 2 := by ring
      _ = 1 / 2 - 2 * r * (1 / (2 * Real.sqrt 3)) + r ^ 2 * (1 / 6) := by rw [h1, h2, hcross]
      _ = 1 / 2 - r / Real.sqrt 3 + r ^ 2 / 6 := by ring
  have hsq_z : (r * -(2 / Real.sqrt 6)) ^ 2 = 2 * r ^ 2 / 3 := by
    have h2 : (2 / Real.sqrt 6) ^ 2 = 2 / 3 := by rw [div_pow, hs6_sq]; norm_num
    calc (r * -(2 / Real.sqrt 6)) ^ 2 = r ^ 2 * (2 / Real.sqrt 6) ^ 2 := by ring
      _ = r ^ 2 * (2 / 3) := by rw [h2]
      _ = 2 * r ^ 2 / 3 := by ring
  have hu0_norm : vecSqNorm u0 = 1 := by
    rw [m39_vecSqNorm_expand, hu0_0, hu0_1, hu0_2]
    have hsum : (nrm⁻¹ * (1 / Real.sqrt 2 + r * (1 / Real.sqrt 6))) ^ 2 +
        (nrm⁻¹ * (-(1 / Real.sqrt 2) + r * (1 / Real.sqrt 6))) ^ 2 +
        (nrm⁻¹ * (r * -(2 / Real.sqrt 6))) ^ 2 =
        (nrm ^ 2)⁻¹ * ((1 / Real.sqrt 2 + r * (1 / Real.sqrt 6)) ^ 2 +
          (-(1 / Real.sqrt 2) + r * (1 / Real.sqrt 6)) ^ 2 +
          (r * -(2 / Real.sqrt 6)) ^ 2) := by ring
    rw [hsum, hsq_p, hsq_m, hsq_z, hnrm_sq]
    have hadd : (1 / 2 + r / Real.sqrt 3 + r ^ 2 / 6) +
        (1 / 2 - r / Real.sqrt 3 + r ^ 2 / 6) + 2 * r ^ 2 / 3 = 1 + r ^ 2 := by ring
    rw [hadd, inv_mul_cancel₀ (by positivity)]
  have hu0_orth : vecDot (k 0) u0 = 0 := by
    rw [m39_vecDot_expand, hu0_0, hu0_1, hu0_2]
    simp only [k, ce16ObliqueK, mul_zero, Real.exp_zero, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
    ring
  have hu0_stealth : quadForm u0 S = 0 := by
    have hqf : quadForm u0 S = s₁ * u0 0 ^ 2 + (s₁ * β_S) * u0 1 ^ 2 - s₁ * (1 + β_S) * u0 2 ^ 2 := by
      simp [quadForm, S, triaxialStrainMat, Fin.sum_univ_three]; ring
    rw [hqf, hu0_0, hu0_1, hu0_2]
    have hfac : s₁ * (nrm⁻¹ * (1 / Real.sqrt 2 + r * (1 / Real.sqrt 6))) ^ 2 +
        (s₁ * β_S) * (nrm⁻¹ * (-(1 / Real.sqrt 2) + r * (1 / Real.sqrt 6))) ^ 2 -
        s₁ * (1 + β_S) * (nrm⁻¹ * (r * -(2 / Real.sqrt 6))) ^ 2 =
        (s₁ * (nrm ^ 2)⁻¹) * ((1 / Real.sqrt 2 + r * (1 / Real.sqrt 6)) ^ 2 +
          β_S * (-(1 / Real.sqrt 2) + r * (1 / Real.sqrt 6)) ^ 2 -
          (1 + β_S) * (r * -(2 / Real.sqrt 6)) ^ 2) := by ring
    rw [hfac, hsq_p, hsq_m, hsq_z]
    have hpoly : (1 / 2 + r / Real.sqrt 3 + r ^ 2 / 6) +
        β_S * (1 / 2 - r / Real.sqrt 3 + r ^ 2 / 6) - (1 + β_S) * (2 * r ^ 2 / 3) =
        Cq * r ^ 2 + Bq * r - Cq := by dsimp [Bq, Cq]; ring
    rw [hpoly, hr_quad, mul_zero]
  set E0 : ℝ → ℝ := fun t => Real.exp (-s₁ * t)
  set E1 : ℝ → ℝ := fun t => Real.exp (-(s₁ * β_S) * t)
  set E2 : ℝ → ℝ := fun t => Real.exp (s₁ * (1 + β_S) * t)
  set v : ℝ → Vec3 := fun t => ![u0 0 * E0 t, u0 1 * E1 t, u0 2 * E2 t]
  have hk_sq : ∀ t : ℝ, vecSqNorm (k t) = (E0 t ^ 2 + E1 t ^ 2 + E2 t ^ 2) / 3 := fun t => by
    rw [m39_vecSqNorm_expand]
    simp only [k, ce16ObliqueK, E0, E1, E2, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, div_pow, hs3_sq]
    ring
  have hk_sq_pos : ∀ t : ℝ, 0 < vecSqNorm (k t) := fun t => by
    rw [hk_sq]; positivity
  have hu_eq_def : ∀ t : ℝ, u t = v t - (vecDot (k t) (v t) / vecSqNorm (k t)) • k t := fun t => rfl
  have hu_at_0 : u 0 = u0 := by
    have hv0 : v 0 = u0 := by
      ext i; fin_cases i <;> simp [v, E0, E1, E2]
    rw [hu_eq_def 0, hv0, hu0_orth, zero_div, zero_smul, sub_zero]
  have hu_orth : ∀ t : ℝ, vecDot (k t) (u t) = 0 := fun t => by
    rw [hu_eq_def t]
    have hlin : vecDot (k t) (v t - (vecDot (k t) (v t) / vecSqNorm (k t)) • k t) =
        vecDot (k t) (v t) - (vecDot (k t) (v t) / vecSqNorm (k t)) * vecSqNorm (k t) := by
      simp [m39_vecDot_expand, m39_vecSqNorm_expand]; ring
    rw [hlin, div_mul_cancel₀ _ (ne_of_gt (hk_sq_pos t)), sub_self]
  have hode_all : ∀ t : ℝ,
      (∀ i : Fin 3, HasDerivAt (fun τ => u τ i)
        ((-(S *ᵥ u t) + (2 * vecDot (k t) (S *ᵥ u t) / vecSqNorm (k t)) • k t) i) t) ∧
      HasDerivAt (fun τ => (1 / 2 : ℝ) * vecSqNorm (u τ)) (-quadForm (u t) S) t := by
    intro t
    have hE0_d : HasDerivAt E0 (-s₁ * E0 t) t := by
      have h := ((hasDerivAt_id t).const_mul (-s₁)).exp
      exact h.congr_deriv (by dsimp [E0]; ring)
    have hE1_d : HasDerivAt E1 (-(s₁ * β_S) * E1 t) t := by
      have h := ((hasDerivAt_id t).const_mul (-(s₁ * β_S))).exp
      exact h.congr_deriv (by dsimp [E1]; ring)
    have hE2_d : HasDerivAt E2 ((s₁ * (1 + β_S)) * E2 t) t := by
      have h := ((hasDerivAt_id t).const_mul (s₁ * (1 + β_S))).exp
      exact h.congr_deriv (by dsimp [E2]; ring)
    have hk_d : ∀ i : Fin 3, HasDerivAt (fun τ => k τ i) (-(S *ᵥ k t) i) t := fun i => by
      fin_cases i
      · change HasDerivAt (fun τ => E0 τ / Real.sqrt 3) _ t
        refine (hE0_d.div_const (Real.sqrt 3)).congr_deriv ?_
        simp [S, triaxialStrainMat, Matrix.mulVec_diagonal, k, ce16ObliqueK, E0]; ring
      · change HasDerivAt (fun τ => E1 τ / Real.sqrt 3) _ t
        refine (hE1_d.div_const (Real.sqrt 3)).congr_deriv ?_
        simp [S, triaxialStrainMat, Matrix.mulVec_diagonal, k, ce16ObliqueK, E1]; ring
      · change HasDerivAt (fun τ => E2 τ / Real.sqrt 3) _ t
        refine (hE2_d.div_const (Real.sqrt 3)).congr_deriv ?_
        simp [S, triaxialStrainMat, Matrix.mulVec_diagonal, k, ce16ObliqueK, E2]; ring
    have hv_d : ∀ i : Fin 3, HasDerivAt (fun τ => v τ i) (-(S *ᵥ v t) i) t := fun i => by
      fin_cases i
      · change HasDerivAt (fun τ => u0 0 * E0 τ) _ t
        refine (hE0_d.const_mul (u0 0)).congr_deriv ?_
        simp [S, triaxialStrainMat, Matrix.mulVec_diagonal, v, E0]; ring
      · change HasDerivAt (fun τ => u0 1 * E1 τ) _ t
        refine (hE1_d.const_mul (u0 1)).congr_deriv ?_
        simp [S, triaxialStrainMat, Matrix.mulVec_diagonal, v, E1]; ring
      · change HasDerivAt (fun τ => u0 2 * E2 τ) _ t
        refine (hE2_d.const_mul (u0 2)).congr_deriv ?_
        simp [S, triaxialStrainMat, Matrix.mulVec_diagonal, v, E2]; ring
    have hkv_d : ∃ dkv : ℝ, HasDerivAt (fun τ => vecDot (k τ) (v τ)) dkv t := by
      have h0 := (hk_d 0).mul (hv_d 0)
      have h1 := (hk_d 1).mul (hv_d 1)
      have h2 := (hk_d 2).mul (hv_d 2)
      refine ⟨_, ((h0.add h1).add h2).congr_of_eventuallyEq (Filter.Eventually.of_forall fun τ => ?_)⟩
      simp only [Pi.add_apply, Pi.mul_apply, m39_vecDot_expand]
    have hkk_d : ∃ dkk : ℝ, HasDerivAt (fun τ => vecSqNorm (k τ)) dkk t := by
      have h0 := (hk_d 0).pow 2
      have h1 := (hk_d 1).pow 2
      have h2 := (hk_d 2).pow 2
      refine ⟨_, ((h0.add h1).add h2).congr_of_eventuallyEq (Filter.Eventually.of_forall fun τ => ?_)⟩
      simp only [Pi.add_apply, Pi.pow_apply, m39_vecSqNorm_expand]
    obtain ⟨dkv, hdkv⟩ := hkv_d
    obtain ⟨dkk, hdkk⟩ := hkk_d
    set α : ℝ → ℝ := fun τ => vecDot (k τ) (v τ) / vecSqNorm (k τ)
    have hα_d : ∃ dα : ℝ, HasDerivAt α dα t :=
      ⟨_, hdkv.div hdkk (ne_of_gt (hk_sq_pos t))⟩
    obtain ⟨dα, hdα⟩ := hα_d
    have hu_d_raw : ∀ i : Fin 3,
        HasDerivAt (fun τ => u τ i) (-(S *ᵥ u t) i - dα * k t i) t := fun i => by
      have hsub := (hv_d i).sub (hdα.mul (hk_d i))
      have heq : ∀ τ : ℝ, u τ i = v τ i - α τ * k τ i := fun τ => by
        simp [hu_eq_def, α, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
      refine (hsub.congr_of_eventuallyEq (Filter.Eventually.of_forall heq)).congr_deriv ?_
      have hSlin : (S *ᵥ u t) i = (S *ᵥ v t) i - α t * (S *ᵥ k t) i := by
        rw [hu_eq_def t, Matrix.mulVec_sub, Matrix.mulVec_smul]
        simp [α, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
      rw [hSlin]; ring
    have hku_zero_d : HasDerivAt (fun τ => vecDot (k τ) (u τ)) 0 t :=
      (hasDerivAt_const t (0 : ℝ)).congr_of_eventuallyEq (Filter.Eventually.of_forall fun τ => hu_orth τ)
    have hku_prod_d : HasDerivAt (fun τ => vecDot (k τ) (u τ))
        (-2 * vecDot (k t) (S *ᵥ u t) - dα * vecSqNorm (k t)) t := by
      have h0 := (hk_d 0).mul (hu_d_raw 0)
      have h1 := (hk_d 1).mul (hu_d_raw 1)
      have h2 := (hk_d 2).mul (hu_d_raw 2)
      refine (((h0.add h1).add h2).congr_of_eventuallyEq
        (Filter.Eventually.of_forall fun τ => by simp only [Pi.add_apply, Pi.mul_apply, m39_vecDot_expand])).congr_deriv ?_
      have hsym : vecDot (S *ᵥ k t) (u t) = vecDot (k t) (S *ᵥ u t) := by
        simp [S, triaxialStrainMat, Matrix.mulVec_diagonal, m39_vecDot_expand]; ring
      have h1 : (-(S *ᵥ k t) 0 * u t 0 + k t 0 * (-(S *ᵥ u t) 0 - dα * k t 0)) +
          (-(S *ᵥ k t) 1 * u t 1 + k t 1 * (-(S *ᵥ u t) 1 - dα * k t 1)) +
          (-(S *ᵥ k t) 2 * u t 2 + k t 2 * (-(S *ᵥ u t) 2 - dα * k t 2)) =
          -vecDot (S *ᵥ k t) (u t) - vecDot (k t) (S *ᵥ u t) - dα * vecSqNorm (k t) := by
        simp [m39_vecDot_expand, m39_vecSqNorm_expand]; ring
      rw [h1, hsym]; ring
    have hdα_eq : -dα = 2 * vecDot (k t) (S *ᵥ u t) / vecSqNorm (k t) := by
      have h0 := hku_prod_d.unique hku_zero_d
      have hpos := ne_of_gt (hk_sq_pos t)
      field_simp [hpos]; linarith
    have hu_ode : ∀ i : Fin 3, HasDerivAt (fun τ => u τ i)
        ((-(S *ᵥ u t) + (2 * vecDot (k t) (S *ᵥ u t) / vecSqNorm (k t)) • k t) i) t := fun i =>
      (hu_d_raw i).congr_deriv (by
        simp only [Pi.add_apply, Pi.neg_apply, Pi.smul_apply, smul_eq_mul, ← hdα_eq]; ring)
    have hE_d : HasDerivAt (fun τ => (1 / 2 : ℝ) * vecSqNorm (u τ)) (-quadForm (u t) S) t := by
      have h0 := (hu_ode 0).pow 2
      have h1 := (hu_ode 1).pow 2
      have h2 := (hu_ode 2).pow 2
      have hsq_d : HasDerivAt (fun τ => (1 / 2 : ℝ) * vecSqNorm (u τ)) _ t :=
        (((h0.add h1).add h2).const_mul (1 / 2 : ℝ)).congr_of_eventuallyEq
          (Filter.Eventually.of_forall fun τ => by simp only [Pi.add_apply, Pi.pow_apply, m39_vecSqNorm_expand])
      refine hsq_d.congr_deriv ?_
      set c := 2 * vecDot (k t) (S *ᵥ u t) / vecSqNorm (k t)
      have hku0 : vecDot (k t) (u t) = 0 := hu_orth t
      have hexp : (1 / 2 : ℝ) * (2 * u t 0 ^ 1 * (-(S *ᵥ u t) 0 + c * k t 0) +
          2 * u t 1 ^ 1 * (-(S *ᵥ u t) 1 + c * k t 1) +
          2 * u t 2 ^ 1 * (-(S *ᵥ u t) 2 + c * k t 2)) =
          -quadForm (u t) S + c * vecDot (k t) (u t) := by
        simp [quadForm, S, triaxialStrainMat, m39_vecDot_expand, Matrix.mulVec_diagonal, Fin.sum_univ_three]; ring
      rw [show (1 / 2 : ℝ) * (((2 : ℕ) * u t 0 ^ (2 - 1) *
            ((-(S *ᵥ u t) + c • k t) 0) +
          (2 : ℕ) * u t 1 ^ (2 - 1) * ((-(S *ᵥ u t) + c • k t) 1)) +
          (2 : ℕ) * u t 2 ^ (2 - 1) * ((-(S *ᵥ u t) + c • k t) 2)) =
          (1 / 2 : ℝ) * (2 * u t 0 ^ 1 * (-(S *ᵥ u t) 0 + c * k t 0) +
          2 * u t 1 ^ 1 * (-(S *ᵥ u t) 1 + c * k t 1) +
          2 * u t 2 ^ 1 * (-(S *ᵥ u t) 2 + c * k t 2)) by
        simp [Pi.add_apply, Pi.neg_apply, Pi.smul_apply, smul_eq_mul], hexp, hku0, mul_zero, add_zero]
    exact ⟨hu_ode, hE_d⟩
  set D : ℝ → ℝ := fun t => E0 t ^ 2 + E1 t ^ 2 + E2 t ^ 2
  have hD_pos : ∀ t : ℝ, 0 < D t := fun t => by dsimp [D, E0, E1, E2]; positivity
  have hu_comp : ∀ t : ℝ,
      u t 0 = E0 t * ((u0 0 - u0 1) * E1 t ^ 2 + (u0 0 - u0 2) * E2 t ^ 2) / D t ∧
      u t 1 = E1 t * ((u0 1 - u0 0) * E0 t ^ 2 + (u0 1 - u0 2) * E2 t ^ 2) / D t ∧
      u t 2 = E2 t * ((u0 2 - u0 0) * E0 t ^ 2 + (u0 2 - u0 1) * E1 t ^ 2) / D t := by
    intro t
    have hkv_eq : vecDot (k t) (v t) = (u0 0 * E0 t ^ 2 + u0 1 * E1 t ^ 2 + u0 2 * E2 t ^ 2) / Real.sqrt 3 := by
      rw [m39_vecDot_expand]
      simp only [k, ce16ObliqueK, v, E0, E1, E2, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]; ring
    have hD_ne : D t ≠ 0 := ne_of_gt (hD_pos t)
    have hαk : ∀ j : Fin 3, (vecDot (k t) (v t) / vecSqNorm (k t)) * k t j =
        (u0 0 * E0 t ^ 2 + u0 1 * E1 t ^ 2 + u0 2 * E2 t ^ 2) / D t *
          (![E0 t, E1 t, E2 t] j) := fun j => by
      rw [hkv_eq, hk_sq t]
      have hsq3 : Real.sqrt 3 * Real.sqrt 3 = 3 := by rw [← sq, hs3_sq]
      set N := u0 0 * E0 t ^ 2 + u0 1 * E1 t ^ 2 + u0 2 * E2 t ^ 2
      have hfrac : (N / Real.sqrt 3 / (D t / 3)) * (1 / Real.sqrt 3) = N / D t := by
        field_simp [hD_ne, ne_of_gt hs3_pos]; linear_combination -N * hsq3
      fin_cases j
      · change (N / Real.sqrt 3 / (D t / 3)) * (E0 t / Real.sqrt 3) = N / D t * E0 t
        calc (N / Real.sqrt 3 / (D t / 3)) * (E0 t / Real.sqrt 3)
            = ((N / Real.sqrt 3 / (D t / 3)) * (1 / Real.sqrt 3)) * E0 t := by ring
          _ = N / D t * E0 t := by rw [hfrac]
      · change (N / Real.sqrt 3 / (D t / 3)) * (E1 t / Real.sqrt 3) = N / D t * E1 t
        calc (N / Real.sqrt 3 / (D t / 3)) * (E1 t / Real.sqrt 3)
            = ((N / Real.sqrt 3 / (D t / 3)) * (1 / Real.sqrt 3)) * E1 t := by ring
          _ = N / D t * E1 t := by rw [hfrac]
      · change (N / Real.sqrt 3 / (D t / 3)) * (E2 t / Real.sqrt 3) = N / D t * E2 t
        calc (N / Real.sqrt 3 / (D t / 3)) * (E2 t / Real.sqrt 3)
            = ((N / Real.sqrt 3 / (D t / 3)) * (1 / Real.sqrt 3)) * E2 t := by ring
          _ = N / D t * E2 t := by rw [hfrac]
    refine ⟨?_, ?_, ?_⟩
    · change v t 0 - (vecDot (k t) (v t) / vecSqNorm (k t)) * k t 0 = _
      rw [hαk 0]; simp only [v, Matrix.cons_val_zero]; field_simp [hD_ne]; dsimp [D]; ring
    · change v t 1 - (vecDot (k t) (v t) / vecSqNorm (k t)) * k t 1 = _
      rw [hαk 1]; simp only [v, Matrix.cons_val_one]
      field_simp [hD_ne]; dsimp [D]; ring
    · change v t 2 - (vecDot (k t) (v t) / vecSqNorm (k t)) * k t 2 = _
      rw [hαk 2]; simp only [v, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
      field_simp [hD_ne]; dsimp [D]; ring
  exact ⟨hu0_norm, hu0_orth, hu0_stealth, hu_at_0, hdiff12_neg,
    fun t => ⟨hk_sq_pos t, hu_orth t, (hode_all t).1, (hode_all t).2⟩, hu_comp⟩

private lemma thm114_part_b4_ce16 :
    -- CE #16: Oblique single-wavevector stealth mode for ALL β_S ∈ (0, 1] solves exact 3D RDT,
    -- decays exponentially to 0, and flips strictly helpful (-2 uᵀ S u < 0) in finite time!
    ∀ (s₁ β_S : ℝ), 0 < s₁ → 0 < β_S → β_S ≤ 1 →
      let S := triaxialStrainMat s₁ β_S
      let k := ce16ObliqueK s₁ β_S
      let u0 := ce16ObliqueU0 β_S
      let u := ce16ObliqueVel s₁ β_S
      -- Exact t = 0 normalization, incompressibility, and stealth (u₀ᵀ S u₀ = 0)
      vecSqNorm u0 = 1 ∧
      vecDot (k 0) u0 = 0 ∧
      quadForm u0 S = 0 ∧
      u 0 = u0 ∧
      -- Exact all-time incompressibility, 3D RDT ODE, and energy–back-reaction duality
      (∀ t : ℝ,
        0 < vecSqNorm (k t) ∧
        vecDot (k t) (u t) = 0 ∧
        (∀ i : Fin 3, HasDerivAt (fun τ => u τ i)
          ((-(S *ᵥ u t) + (2 * vecDot (k t) (S *ᵥ u t) / vecSqNorm (k t)) • k t) i) t) ∧
        HasDerivAt (fun τ => (1 / 2 : ℝ) * vecSqNorm (u τ)) (-quadForm (u t) S) t) ∧
      -- Mandatory exponential energy death E(t) = ½ |u(t)|² → 0
      (∀ t : ℝ, 0 ≤ t → vecSqNorm (u t) ≤ 24 * Real.exp (-2 * s₁ * β_S * t)) ∧
      Tendsto (fun t => (1 / 2 : ℝ) * vecSqNorm (u t)) atTop (nhds 0) ∧
      -- Late-time strictly helpful back-reaction flip: tr(S q^bulk)(t) = -2 u(t)ᵀ S u(t) < 0
      (∃ T : ℝ, 0 < T ∧ ∀ t : ℝ, T ≤ t →
        0 < quadForm (u t) S ∧ -2 * quadForm (u t) S < 0) := by
  intro s₁ β_S hs₁ hβ_pos hβ_le1
  dsimp only
  set S := triaxialStrainMat s₁ β_S
  set k := ce16ObliqueK s₁ β_S
  set u0 := ce16ObliqueU0 β_S
  set u := ce16ObliqueVel s₁ β_S
  set E0 : ℝ → ℝ := fun t => Real.exp (-s₁ * t)
  set E1 : ℝ → ℝ := fun t => Real.exp (-(s₁ * β_S) * t)
  set E2 : ℝ → ℝ := fun t => Real.exp (s₁ * (1 + β_S) * t)
  set D : ℝ → ℝ := fun t => E0 t ^ 2 + E1 t ^ 2 + E2 t ^ 2
  have hD_pos : ∀ t : ℝ, 0 < D t := fun t => by dsimp [D, E0, E1, E2]; positivity
  obtain ⟨hu0_norm, hu0_orth, hu0_stealth, hu_at_0, hdiff12_neg, hode_pkg, hu_comp⟩ :
      vecSqNorm u0 = 1 ∧
      vecDot (k 0) u0 = 0 ∧
      quadForm u0 S = 0 ∧
      u 0 = u0 ∧
      u0 1 - u0 2 < 0 ∧
      (∀ t : ℝ,
        0 < vecSqNorm (k t) ∧
        vecDot (k t) (u t) = 0 ∧
        (∀ i : Fin 3, HasDerivAt (fun τ => u τ i)
          ((-(S *ᵥ u t) + (2 * vecDot (k t) (S *ᵥ u t) / vecSqNorm (k t)) • k t) i) t) ∧
        HasDerivAt (fun τ => (1 / 2 : ℝ) * vecSqNorm (u τ)) (-quadForm (u t) S) t) ∧
      (∀ t : ℝ,
        u t 0 = E0 t * ((u0 0 - u0 1) * E1 t ^ 2 + (u0 0 - u0 2) * E2 t ^ 2) / D t ∧
        u t 1 = E1 t * ((u0 1 - u0 0) * E0 t ^ 2 + (u0 1 - u0 2) * E2 t ^ 2) / D t ∧
        u t 2 = E2 t * ((u0 2 - u0 0) * E0 t ^ 2 + (u0 2 - u0 1) * E1 t ^ 2) / D t) :=
    m39_ce16_init_and_ode hβ_pos hβ_le1
  -- Component bounds |u0 i| ≤ 1 and exponential energy decay
  have hu0_abs_le : ∀ i : Fin 3, |u0 i| ≤ 1 := fun i => by
    have hsq_le : u0 i ^ 2 ≤ 1 := by
      have hn : u0 0 ^ 2 + u0 1 ^ 2 + u0 2 ^ 2 = 1 := by rwa [m39_vecSqNorm_expand] at hu0_norm
      match i with
      | 0 => nlinarith [sq_nonneg (u0 1), sq_nonneg (u0 2)]
      | 1 => nlinarith [sq_nonneg (u0 0), sq_nonneg (u0 2)]
      | 2 => nlinarith [sq_nonneg (u0 0), sq_nonneg (u0 1)]
    exact abs_le_of_sq_le_sq (by linarith : u0 i ^ 2 ≤ (1 : ℝ) ^ 2) (by norm_num)
  have hdiff_le : ∀ i j : Fin 3, |u0 i - u0 j| ≤ 2 := fun i j => by
    have := abs_sub (u0 i) (u0 j)
    linarith [hu0_abs_le i, hu0_abs_le j]
  have hE_ord : ∀ t : ℝ, 0 ≤ t → E0 t ≤ E1 t ∧ E1 t ≤ E2 t := fun t ht => by
    have hst : 0 ≤ s₁ * t := mul_nonneg (le_of_lt hs₁) ht
    refine ⟨Real.exp_le_exp.mpr (by nlinarith), Real.exp_le_exp.mpr (by nlinarith)⟩
  have hu2_bd : ∀ t : ℝ, 0 ≤ t → |u t 2| ≤ 4 * (E1 t ^ 2 / E2 t) := fun t ht => by
    rw [(hu_comp t).2.2, abs_div, abs_of_pos (hD_pos t), abs_mul, abs_of_pos (Real.exp_pos _)]
    have htri := abs_add_le ((u0 2 - u0 0) * E0 t ^ 2) ((u0 2 - u0 1) * E1 t ^ 2)
    rw [abs_mul, abs_mul, abs_of_nonneg (sq_nonneg (E0 t)), abs_of_nonneg (sq_nonneg (E1 t))] at htri
    have hE01 : E0 t ^ 2 ≤ E1 t ^ 2 := by nlinarith [(hE_ord t ht).1, Real.exp_pos (-s₁ * t)]
    have hnum : |(u0 2 - u0 0) * E0 t ^ 2 + (u0 2 - u0 1) * E1 t ^ 2| ≤ 4 * E1 t ^ 2 := by
      have h20 := hdiff_le 2 0; have h21 := hdiff_le 2 1
      nlinarith [sq_nonneg (E0 t), sq_nonneg (E1 t)]
    have hD_ge : E2 t ^ 2 ≤ D t := by dsimp [D]; linarith [sq_nonneg (E0 t), sq_nonneg (E1 t)]
    calc E2 t * |(u0 2 - u0 0) * E0 t ^ 2 + (u0 2 - u0 1) * E1 t ^ 2| / D t
        ≤ E2 t * (4 * E1 t ^ 2) / E2 t ^ 2 :=
          div_le_div₀ (by positivity) (mul_le_mul_of_nonneg_left hnum (le_of_lt (Real.exp_pos _)))
            (sq_pos_of_pos (Real.exp_pos _)) hD_ge
      _ = 4 * (E1 t ^ 2 / E2 t) := by
          field_simp [ne_of_gt (Real.exp_pos (s₁ * (1 + β_S) * t))]
  have hE_decay_bd : ∀ t : ℝ, 0 ≤ t → vecSqNorm (u t) ≤ 24 * Real.exp (-2 * s₁ * β_S * t) := by
    intro t ht
    have hu0_bd : |u t 0| ≤ 2 * E1 t := by
      rw [(hu_comp t).1, abs_div, abs_of_pos (hD_pos t), abs_mul, abs_of_pos (Real.exp_pos _)]
      have htri := abs_add_le ((u0 0 - u0 1) * E1 t ^ 2) ((u0 0 - u0 2) * E2 t ^ 2)
      rw [abs_mul, abs_mul, abs_of_nonneg (sq_nonneg (E1 t)), abs_of_nonneg (sq_nonneg (E2 t))] at htri
      have hnum : |(u0 0 - u0 1) * E1 t ^ 2 + (u0 0 - u0 2) * E2 t ^ 2| ≤ 2 * D t := by
        have h01 := hdiff_le 0 1; have h02 := hdiff_le 0 2
        dsimp [D]; nlinarith [sq_nonneg (E0 t), sq_nonneg (E1 t), sq_nonneg (E2 t)]
      calc E0 t * |(u0 0 - u0 1) * E1 t ^ 2 + (u0 0 - u0 2) * E2 t ^ 2| / D t
          ≤ E0 t * (2 * D t) / D t :=
            div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hnum (le_of_lt (Real.exp_pos _)))
              (le_of_lt (hD_pos t))
        _ = 2 * E0 t := by field_simp [ne_of_gt (hD_pos t)]
        _ ≤ 2 * E1 t := by linarith [(hE_ord t ht).1]
    have hu1_bd : |u t 1| ≤ 2 * E1 t := by
      rw [(hu_comp t).2.1, abs_div, abs_of_pos (hD_pos t), abs_mul, abs_of_pos (Real.exp_pos _)]
      have htri := abs_add_le ((u0 1 - u0 0) * E0 t ^ 2) ((u0 1 - u0 2) * E2 t ^ 2)
      rw [abs_mul, abs_mul, abs_of_nonneg (sq_nonneg (E0 t)), abs_of_nonneg (sq_nonneg (E2 t))] at htri
      have hnum : |(u0 1 - u0 0) * E0 t ^ 2 + (u0 1 - u0 2) * E2 t ^ 2| ≤ 2 * D t := by
        have h10 := hdiff_le 1 0; have h12 := hdiff_le 1 2
        dsimp [D]; nlinarith [sq_nonneg (E0 t), sq_nonneg (E1 t), sq_nonneg (E2 t)]
      calc E1 t * |(u0 1 - u0 0) * E0 t ^ 2 + (u0 1 - u0 2) * E2 t ^ 2| / D t
          ≤ E1 t * (2 * D t) / D t :=
            div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hnum (le_of_lt (Real.exp_pos _)))
              (le_of_lt (hD_pos t))
        _ = 2 * E1 t := by field_simp [ne_of_gt (hD_pos t)]
    have hu2_bd' : |u t 2| ≤ 4 * E1 t := by
      have h12 : E1 t ^ 2 / E2 t ≤ E1 t := by
        rw [div_le_iff₀ (Real.exp_pos _)]; nlinarith [(hE_ord t ht).2, Real.exp_pos (-(s₁ * β_S) * t)]
      linarith [hu2_bd t ht]
    have hE1_sq : E1 t ^ 2 = Real.exp (-2 * s₁ * β_S * t) := by
      dsimp [E1]; rw [sq, ← Real.exp_add]; congr 1; ring
    have hs0 : u t 0 ^ 2 ≤ 4 * E1 t ^ 2 := by
      have := sq_le_sq' (by linarith [abs_nonneg (u t 0), Real.exp_pos (-(s₁ * β_S) * t)]) hu0_bd
      nlinarith [sq_abs (u t 0)]
    have hs1 : u t 1 ^ 2 ≤ 4 * E1 t ^ 2 := by
      have := sq_le_sq' (by linarith [abs_nonneg (u t 1), Real.exp_pos (-(s₁ * β_S) * t)]) hu1_bd
      nlinarith [sq_abs (u t 1)]
    have hs2 : u t 2 ^ 2 ≤ 16 * E1 t ^ 2 := by
      have := sq_le_sq' (by linarith [abs_nonneg (u t 2), Real.exp_pos (-(s₁ * β_S) * t)]) hu2_bd'
      nlinarith [sq_abs (u t 2)]
    rw [m39_vecSqNorm_expand, ← hE1_sq]; linarith
  have hE_lim : Tendsto (fun t => (1 / 2 : ℝ) * vecSqNorm (u t)) atTop (nhds 0) := by
    have htop : Tendsto (fun t => 12 * Real.exp (-2 * s₁ * β_S * t)) atTop (nhds 0) := by
      have h := tendsto_neg_atTop_atBot.comp (tendsto_id.const_mul_atTop (by positivity : 0 < 2 * s₁ * β_S))
      have he : Tendsto (fun t => Real.exp (-2 * s₁ * β_S * t)) atTop (nhds 0) :=
        (Real.tendsto_exp_atBot.comp h).congr fun t => by dsimp only [Function.comp_apply, id_eq]; congr 1; ring
      simpa using he.const_mul (12 : ℝ)
    exact tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds htop
      (Filter.Eventually.of_forall fun t => mul_nonneg (by norm_num) (by rw [m39_vecSqNorm_expand]; positivity))
      (by filter_upwards [eventually_ge_atTop (0 : ℝ)] with t ht; linarith [hE_decay_bd t ht])
  have hhelpful : ∃ T : ℝ, 0 < T ∧ ∀ t : ℝ, T ≤ t →
      0 < quadForm (u t) S ∧ -2 * quadForm (u t) S < 0 := by
    have hrat02 : Tendsto (fun t => E0 t ^ 2 / E2 t ^ 2) atTop (nhds 0) := by
      have h := tendsto_neg_atTop_atBot.comp (tendsto_id.const_mul_atTop (by positivity : 0 < 2 * s₁ * (2 + β_S)))
      exact (Real.tendsto_exp_atBot.comp h).congr fun t => by
        dsimp only [Function.comp_apply, id_eq, E0, E2]; rw [sq, sq, ← Real.exp_add, ← Real.exp_add, ← Real.exp_sub]; congr 1; ring
    have hrat12 : Tendsto (fun t => E1 t ^ 2 / E2 t ^ 2) atTop (nhds 0) := by
      have h := tendsto_neg_atTop_atBot.comp (tendsto_id.const_mul_atTop (by positivity : 0 < 2 * s₁ * (1 + 2 * β_S)))
      exact (Real.tendsto_exp_atBot.comp h).congr fun t => by
        dsimp only [Function.comp_apply, id_eq, E1, E2]; rw [sq, sq, ← Real.exp_add, ← Real.exp_add, ← Real.exp_sub]; congr 1; ring
    have hu1_lim : Tendsto (fun t => u t 1 / E1 t) atTop (nhds (u0 1 - u0 2)) := by
      have hnum : Tendsto (fun t => (u0 1 - u0 0) * (E0 t ^ 2 / E2 t ^ 2) + (u0 1 - u0 2))
          atTop (nhds (u0 1 - u0 2)) := by
        simpa using (hrat02.const_mul (u0 1 - u0 0)).add tendsto_const_nhds
      have hden : Tendsto (fun t => E0 t ^ 2 / E2 t ^ 2 + E1 t ^ 2 / E2 t ^ 2 + 1)
          atTop (nhds 1) := by
        simpa using (hrat02.add hrat12).add tendsto_const_nhds
      have hq := hnum.div hden one_ne_zero
      rw [div_one] at hq
      exact hq.congr fun t => by
        rw [(hu_comp t).2.1]
        have hE1_ne : E1 t ≠ 0 := ne_of_gt (Real.exp_pos _)
        have hE2_ne : E2 t ≠ 0 := ne_of_gt (Real.exp_pos _)
        have hD_ne : D t ≠ 0 := ne_of_gt (hD_pos t)
        dsimp only [Pi.div_apply, D]; field_simp [hE1_ne, hE2_ne, hD_ne]
    have hu2_lim : Tendsto (fun t => u t 2 / E1 t) atTop (nhds 0) := by
      have hE12_zero : Tendsto (fun t => 4 * (E1 t / E2 t)) atTop (nhds 0) := by
        have h := tendsto_neg_atTop_atBot.comp (tendsto_id.const_mul_atTop (by positivity : 0 < s₁ * (1 + 2 * β_S)))
        have he : Tendsto (fun t => E1 t / E2 t) atTop (nhds 0) :=
          (Real.tendsto_exp_atBot.comp h).congr fun t => by
            dsimp only [Function.comp_apply, id_eq, E1, E2]; rw [← Real.exp_sub]; congr 1; ring
        simpa using he.const_mul (4 : ℝ)
      have habs_lim : Tendsto (fun t => |u t 2 / E1 t|) atTop (nhds 0) :=
        tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hE12_zero
          (Filter.Eventually.of_forall fun _ => abs_nonneg _)
          (by
            filter_upwards [eventually_ge_atTop (0 : ℝ)] with t ht
            rw [abs_div, abs_of_pos (Real.exp_pos _)]
            have h := div_le_div_of_nonneg_right (hu2_bd t ht) (le_of_lt (Real.exp_pos (-(s₁ * β_S) * t)))
            have hrhs : 4 * (E1 t ^ 2 / E2 t) / E1 t = 4 * (E1 t / E2 t) := by
              field_simp [ne_of_gt (Real.exp_pos (-(s₁ * β_S) * t)), ne_of_gt (Real.exp_pos (s₁ * (1 + β_S) * t))]
            linarith)
      exact tendsto_zero_iff_norm_tendsto_zero.mpr (habs_lim.congr fun t => (Real.norm_eq_abs _).symm)
    have hcomb_lim : Tendsto (fun t =>
        β_S * (u t 1 / E1 t) ^ 2 - (1 + β_S) * (u t 2 / E1 t) ^ 2)
        atTop (nhds (β_S * (u0 1 - u0 2) ^ 2)) := by
      simpa using ((hu1_lim.pow 2).const_mul β_S).sub ((hu2_lim.pow 2).const_mul (1 + β_S))
    have hlim_pos : 0 < β_S * (u0 1 - u0 2) ^ 2 := mul_pos hβ_pos (sq_pos_of_neg hdiff12_neg)
    have hev := hcomb_lim.eventually (Ioi_mem_nhds hlim_pos)
    rw [Filter.eventually_atTop] at hev
    obtain ⟨T0, hT0⟩ := hev
    refine ⟨max T0 1, lt_of_lt_of_le zero_lt_one (le_max_right _ _), fun t ht => ?_⟩
    have hpos_comb : 0 < β_S * (u t 1 / E1 t) ^ 2 - (1 + β_S) * (u t 2 / E1 t) ^ 2 :=
      hT0 t (le_trans (le_max_left _ _) ht)
    have hqf_ge : s₁ * E1 t ^ 2 * (β_S * (u t 1 / E1 t) ^ 2 - (1 + β_S) * (u t 2 / E1 t) ^ 2) ≤
        quadForm (u t) S := by
      have hqf : quadForm (u t) S =
          s₁ * u t 0 ^ 2 + (s₁ * β_S) * u t 1 ^ 2 - s₁ * (1 + β_S) * u t 2 ^ 2 := by
        simp [quadForm, S, triaxialStrainMat, Fin.sum_univ_three]; ring
      have hsimp : s₁ * E1 t ^ 2 * (β_S * (u t 1 / E1 t) ^ 2 - (1 + β_S) * (u t 2 / E1 t) ^ 2) =
          (s₁ * β_S) * u t 1 ^ 2 - s₁ * (1 + β_S) * u t 2 ^ 2 := by
        have hE1_ne : E1 t ≠ 0 := ne_of_gt (Real.exp_pos _)
        field_simp [hE1_ne]
      rw [hqf, hsimp]; nlinarith [sq_nonneg (u t 0)]
    have hqf_pos : 0 < quadForm (u t) S :=
      lt_of_lt_of_le (mul_pos (mul_pos hs₁ (sq_pos_of_pos (Real.exp_pos _))) hpos_comb) hqf_ge
    exact ⟨hqf_pos, by linarith⟩
  exact ⟨hu0_norm, hu0_orth, hu0_stealth, hu_at_0, hode_pkg, hE_decay_bd, hE_lim, hhelpful⟩

private lemma thm114_part_c :
    -- (c1) Exact triaxial tidal asymmetry reversal: -36(1+β_S)s₁ ≤ tr(S M(ŷ, û)) ≤ +36 s₁,
    -- exact endpoint attainment, and ratio 1/(1 + β_S) reversing from 2:1 (uniaxial) to 1:1 (planar) to 1:2 (biaxial)
    ((∀ (s₁ β_S : ℝ), 0 < s₁ → -(1 / 2 : ℝ) ≤ β_S → β_S ≤ 1 →
      let S := triaxialStrainMat s₁ β_S
      (∀ (y u : Vec3), vecSqNorm y = 1 → vecSqNorm u = 1 →
        -36 * (1 + β_S) * s₁ ≤ hsInner S (tidalKernelM y u) ∧
        hsInner S (tidalKernelM y u) ≤ 36 * s₁) ∧
      hsInner S (tidalKernelM ![1, 0, 0] ![1, 0, 0]) = 36 * s₁ ∧
      hsInner S (tidalKernelM ![0, 0, 1] ![0, 0, 1]) = -36 * (1 + β_S) * s₁ ∧
      (36 * s₁) / (36 * (1 + β_S) * s₁) = 1 / (1 + β_S)) ∧
      ((1 : ℝ) / (1 + (-(1 / 2 : ℝ))) = 2 ∧
        (1 : ℝ) / (1 + 0) = 1 ∧
        (1 : ℝ) / (1 + 1) = 1 / 2)) ∧
    -- (c2) CE #17: Exact 3D triaxial Lundgren wavepacket PDE + biaxial in-plane persistence vs out-of-plane crush
    ((∀ (s₁ β_S ν : ℝ) (k₀ : Vec3) (x y z t : ℝ),
      triaxialLundgrenAmp s₁ β_S ν k₀ 0 = 1 ∧
      ∃ (ft : ℝ) (fx fy fz : ℝ → ℝ → ℝ → ℝ) (fxx fyy fzz : ℝ),
        HasDerivAt (fun τ => triaxialLundgrenWave s₁ β_S ν k₀ x y z τ) ft t ∧
        (∀ a b c : ℝ, HasDerivAt (fun s => triaxialLundgrenWave s₁ β_S ν k₀ s b c t) (fx a b c) a) ∧
        (∀ a b c : ℝ, HasDerivAt (fun s => triaxialLundgrenWave s₁ β_S ν k₀ a s c t) (fy a b c) b) ∧
        (∀ a b c : ℝ, HasDerivAt (fun s => triaxialLundgrenWave s₁ β_S ν k₀ a b s t) (fz a b c) c) ∧
        HasDerivAt (fun s => fx s y z) fxx x ∧
        HasDerivAt (fun s => fy x s z) fyy y ∧
        HasDerivAt (fun s => fz x y s) fzz z ∧
        ft + s₁ * x * fx x y z + (s₁ * β_S) * y * fy x y z + (-s₁ * (1 + β_S)) * z * fz x y z =
          ν * (fxx + fyy + fzz)) ∧
     (∀ (s₁ ν : ℝ) (k₀ : Vec3), 0 < s₁ → 0 < ν →
      -- Out-of-plane modes (k₀ 2 ≠ 0) are crushed super-exponentially to 0
      (k₀ 2 ≠ 0 →
        (∀ t : ℝ, 0 ≤ t → triaxialLundgrenAmp s₁ 1 ν k₀ t ≤
          Real.exp (-ν * k₀ 2 ^ 2 * ((Real.exp (4 * s₁ * t) - 1) / (4 * s₁)))) ∧
        Tendsto (triaxialLundgrenAmp s₁ 1 ν k₀) atTop (nhds 0)) ∧
      -- In-plane non-axisymmetric modes (k₀ 2 = 0) persist above exp(-ν k_⊥²/(2 s₁)) → 1 as ν → 0!
      (k₀ 2 = 0 →
        let Ainf := Real.exp (-ν * (k₀ 0 ^ 2 + k₀ 1 ^ 2) / (2 * s₁))
        0 < Ainf ∧
        (∀ t : ℝ, 0 ≤ t → Ainf ≤ triaxialLundgrenAmp s₁ 1 ν k₀ t) ∧
        Tendsto (triaxialLundgrenAmp s₁ 1 ν k₀) atTop (nhds Ainf) ∧
        Tendsto (fun ν' : ℝ => Real.exp (-ν' * (k₀ 0 ^ 2 + k₀ 1 ^ 2) / (2 * s₁)))
          (nhds 0) (nhds 1)))) := by
  refine ⟨⟨?_, by norm_num⟩, ⟨?_, ?_⟩⟩
  · -- (c1) Triaxial tidal asymmetry reversal
    intro s₁ β_S hs₁ hβ_lo hβ_hi
    dsimp only
    set S := triaxialStrainMat s₁ β_S
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro y u hy hu
      obtain ⟨_, hM_tr, _, _, _, _, _, _, hM_qf⟩ :=
        galilean_zero_derivative_tidal_kernel_and_annular_ceilings.1.2.1 y u hy hu
      set M := tidalKernelM y u
      have htr : M 0 0 + M 1 1 + M 2 2 = 0 := by
        simpa [Matrix.trace, Matrix.diag, Fin.sum_univ_three] using hM_tr
      have he0 : vecSqNorm ![1, 0, 0] = 1 := by simp [m39_vecSqNorm_expand]
      have he2 : vecSqNorm ![0, 0, 1] = 1 := by simp [m39_vecSqNorm_expand]
      have hM0_bd : -12 ≤ M 0 0 ∧ M 0 0 ≤ 24 := by
        have h := (hM_qf ![1, 0, 0] he0).2.2
        have hq : quadForm ![1, 0, 0] M = M 0 0 := by simp [quadForm, Fin.sum_univ_three]
        rwa [hq] at h
      have hM2_bd : -12 ≤ M 2 2 ∧ M 2 2 ≤ 24 := by
        have h := (hM_qf ![0, 0, 1] he2).2.2
        have hq : quadForm ![0, 0, 1] M = M 2 2 := by simp [quadForm, Fin.sum_univ_three]
        rwa [hq] at h
      have hSM : hsInner S M = s₁ * ((1 - β_S) * M 0 0 - (1 + 2 * β_S) * M 2 2) := by
        have h1 : hsInner S M = s₁ * M 0 0 + s₁ * β_S * M 1 1 - s₁ * (1 + β_S) * M 2 2 := by
          simp [S, triaxialStrainMat, m39_hsInner_expand]; ring
        rw [h1]; linear_combination (s₁ * β_S) * htr
      rw [hSM]
      have hc1 : 0 ≤ 1 - β_S := by linarith
      have hc2 : 0 ≤ 1 + 2 * β_S := by linarith
      have hlo_inner : -36 * (1 + β_S) ≤ (1 - β_S) * M 0 0 - (1 + 2 * β_S) * M 2 2 := by
        nlinarith [hM0_bd.1, hM2_bd.2]
      have hhi_inner : (1 - β_S) * M 0 0 - (1 + 2 * β_S) * M 2 2 ≤ 36 := by
        nlinarith [hM0_bd.2, hM2_bd.1]
      exact ⟨by nlinarith, by nlinarith⟩
    · simp [S, triaxialStrainMat, tidalKernelM, m39_hsInner_expand, m39_vecDot_expand]; ring
    · simp [S, triaxialStrainMat, tidalKernelM, m39_hsInner_expand, m39_vecDot_expand]; ring
    · have h1pβ : 1 + β_S ≠ 0 := by linarith
      field_simp [ne_of_gt hs₁, h1pβ]
  · -- (c2.1) Exact 3D triaxial Lundgren wavepacket PDE
    have hlund_d : ∀ (s t : ℝ), HasDerivAt (lundgrenIntFactor s) (Real.exp (-2 * s * t)) t := by
      intro s t
      by_cases hs : s = 0
      · subst hs
        have hfun : lundgrenIntFactor 0 = id := by funext τ; simp [lundgrenIntFactor]
        rw [hfun]; simpa using hasDerivAt_id t
      · have hfun : lundgrenIntFactor s = fun τ => (1 - Real.exp (-2 * s * τ)) / (2 * s) := by
          funext τ; simp [lundgrenIntFactor, hs]
        rw [hfun]
        have hexp : HasDerivAt (fun τ => Real.exp (-2 * s * τ)) (-2 * s * Real.exp (-2 * s * t)) t := by
          exact (((hasDerivAt_id t).const_mul (-2 * s)).exp).congr_deriv (by simp only [id_eq]; ring)
        refine (((hasDerivAt_const t (1 : ℝ)).sub hexp).div_const (2 * s)).congr_deriv ?_
        field_simp [hs]; ring
    intro s₁ β_S ν k₀ x y z t
    have hA0 : triaxialLundgrenAmp s₁ β_S ν k₀ 0 = 1 := by
      have h0 : ∀ s : ℝ, lundgrenIntFactor s 0 = 0 := fun s => by
        by_cases hs : s = 0 <;> simp [lundgrenIntFactor, hs]
      simp [triaxialLundgrenAmp, h0]
    refine ⟨hA0, ?_⟩
    set kx : ℝ → ℝ := fun τ => k₀ 0 * Real.exp (-s₁ * τ)
    set ky : ℝ → ℝ := fun τ => k₀ 1 * Real.exp (-(s₁ * β_S) * τ)
    set kz : ℝ → ℝ := fun τ => k₀ 2 * Real.exp (s₁ * (1 + β_S) * τ)
    set θ : ℝ → ℝ → ℝ → ℝ → ℝ := fun a b c τ => kx τ * a + ky τ * b + kz τ * c
    set A : ℝ → ℝ := triaxialLundgrenAmp s₁ β_S ν k₀
    have hA_d : HasDerivAt A (-ν * (kx t ^ 2 + ky t ^ 2 + kz t ^ 2) * A t) t := by
      have h0 := (hlund_d s₁ t).const_mul (k₀ 0 ^ 2)
      have h1 := (hlund_d (s₁ * β_S) t).const_mul (k₀ 1 ^ 2)
      have h2 := (hlund_d (-s₁ * (1 + β_S)) t).const_mul (k₀ 2 ^ 2)
      have hexp := (((h0.add h1).add h2).const_mul (-ν)).exp
      refine hexp.congr_deriv ?_
      have he0 : Real.exp (-2 * s₁ * t) = Real.exp (-s₁ * t) ^ 2 := by
        rw [sq, ← Real.exp_add]; congr 1; ring
      have he1 : Real.exp (-2 * (s₁ * β_S) * t) = Real.exp (-(s₁ * β_S) * t) ^ 2 := by
        rw [sq, ← Real.exp_add]; congr 1; ring
      have he2 : Real.exp (-2 * (-s₁ * (1 + β_S)) * t) = Real.exp (s₁ * (1 + β_S) * t) ^ 2 := by
        rw [sq, ← Real.exp_add]; congr 1; ring
      change _ = -ν * (kx t ^ 2 + ky t ^ 2 + kz t ^ 2) * A t
      rw [he0, he1, he2]; dsimp [kx, ky, kz, A, triaxialLundgrenAmp]; ring
    have hθ_t : HasDerivAt (fun τ => θ x y z τ)
        (-s₁ * kx t * x - (s₁ * β_S) * ky t * y + s₁ * (1 + β_S) * kz t * z) t := by
      have h0 : HasDerivAt (fun τ => kx τ * x) (-s₁ * kx t * x) t := by
        have h := (((hasDerivAt_id t).const_mul (-s₁)).exp.const_mul (k₀ 0)).mul_const x
        exact h.congr_deriv (by dsimp [kx]; ring)
      have h1 : HasDerivAt (fun τ => ky τ * y) (-(s₁ * β_S) * ky t * y) t := by
        have h := (((hasDerivAt_id t).const_mul (-(s₁ * β_S))).exp.const_mul (k₀ 1)).mul_const y
        exact h.congr_deriv (by dsimp [ky]; ring)
      have h2 : HasDerivAt (fun τ => kz τ * z) (s₁ * (1 + β_S) * kz t * z) t := by
        have h := (((hasDerivAt_id t).const_mul (s₁ * (1 + β_S))).exp.const_mul (k₀ 2)).mul_const z
        exact h.congr_deriv (by dsimp [kz]; ring)
      exact ((h0.add h1).add h2).congr_deriv (by ring)
    set fx : ℝ → ℝ → ℝ → ℝ := fun a b c => -(A t * kx t * Real.sin (θ a b c t))
    set fy : ℝ → ℝ → ℝ → ℝ := fun a b c => -(A t * ky t * Real.sin (θ a b c t))
    set fz : ℝ → ℝ → ℝ → ℝ := fun a b c => -(A t * kz t * Real.sin (θ a b c t))
    set ft : ℝ := (-ν * (kx t ^ 2 + ky t ^ 2 + kz t ^ 2) * A t) * Real.cos (θ x y z t) -
      A t * Real.sin (θ x y z t) * (-s₁ * kx t * x - (s₁ * β_S) * ky t * y + s₁ * (1 + β_S) * kz t * z)
    refine ⟨ft, fx, fy, fz, -(A t * kx t ^ 2 * Real.cos (θ x y z t)),
      -(A t * ky t ^ 2 * Real.cos (θ x y z t)), -(A t * kz t ^ 2 * Real.cos (θ x y z t)),
      ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · exact (hA_d.mul (hθ_t.cos)).congr_deriv (by dsimp [ft]; ring)
    · intro a b c
      have hθx : HasDerivAt (fun s => θ s b c t) (kx t) a := by
        have h := (((hasDerivAt_id a).const_mul (kx t)).add (hasDerivAt_const a (ky t * b))).add
          (hasDerivAt_const a (kz t * c))
        exact h.congr_deriv (by ring)
      exact ((hθx.cos).const_mul (A t)).congr_deriv (by dsimp [fx]; ring)
    · intro a b c
      have hθy : HasDerivAt (fun s => θ a s c t) (ky t) b := by
        have h := ((hasDerivAt_const b (kx t * a)).add ((hasDerivAt_id b).const_mul (ky t))).add
          (hasDerivAt_const b (kz t * c))
        exact h.congr_deriv (by ring)
      exact ((hθy.cos).const_mul (A t)).congr_deriv (by dsimp [fy]; ring)
    · intro a b c
      have hθz : HasDerivAt (fun s => θ a b s t) (kz t) c := by
        have h := ((hasDerivAt_const c (kx t * a)).add (hasDerivAt_const c (ky t * b))).add
          ((hasDerivAt_id c).const_mul (kz t))
        exact h.congr_deriv (by ring)
      exact ((hθz.cos).const_mul (A t)).congr_deriv (by dsimp [fz]; ring)
    · have hθx : HasDerivAt (fun s => θ s y z t) (kx t) x := by
        have h := (((hasDerivAt_id x).const_mul (kx t)).add (hasDerivAt_const x (ky t * y))).add
          (hasDerivAt_const x (kz t * z))
        exact h.congr_deriv (by ring)
      exact (((hθx.sin).const_mul (A t * kx t)).neg).congr_deriv (by ring)
    · have hθy : HasDerivAt (fun s => θ x s z t) (ky t) y := by
        have h := ((hasDerivAt_const y (kx t * x)).add ((hasDerivAt_id y).const_mul (ky t))).add
          (hasDerivAt_const y (kz t * z))
        exact h.congr_deriv (by ring)
      exact (((hθy.sin).const_mul (A t * ky t)).neg).congr_deriv (by ring)
    · have hθz : HasDerivAt (fun s => θ x y s t) (kz t) z := by
        have h := ((hasDerivAt_const z (kx t * x)).add (hasDerivAt_const z (ky t * y))).add
          ((hasDerivAt_id z).const_mul (kz t))
        exact h.congr_deriv (by ring)
      exact (((hθz.sin).const_mul (A t * kz t)).neg).congr_deriv (by ring)
    · dsimp [ft, fx, fy, fz]; ring
  · -- (c2.2) Biaxial β_S = +1: out-of-plane crush vs in-plane persistence!
    intro s₁ ν k₀ hs₁ hν
    have hs1_ne : s₁ ≠ 0 := ne_of_gt hs₁
    have hm2s1_ne : -s₁ * (1 + (1 : ℝ)) ≠ 0 := by linarith
    have hL1 : ∀ t : ℝ, lundgrenIntFactor s₁ t = (1 - Real.exp (-2 * s₁ * t)) / (2 * s₁) := fun t => by
      simp [lundgrenIntFactor, hs1_ne]
    have hL1' : ∀ t : ℝ, lundgrenIntFactor (s₁ * 1) t = (1 - Real.exp (-2 * s₁ * t)) / (2 * s₁) := fun t => by
      rw [mul_one]; exact hL1 t
    have hL2 : ∀ t : ℝ, lundgrenIntFactor (-s₁ * (1 + 1)) t = (Real.exp (4 * s₁ * t) - 1) / (4 * s₁) := fun t => by
      simp only [lundgrenIntFactor, hm2s1_ne, ↓reduceIte]
      have hexp : -2 * (-s₁ * (1 + 1)) * t = 4 * s₁ * t := by ring
      rw [hexp]; field_simp [hs1_ne]; ring
    refine ⟨?_, ?_⟩
    · -- Out-of-plane k₀ 2 ≠ 0: super-exponential crush to 0
      intro hk2
      have hbd : ∀ t : ℝ, 0 ≤ t → triaxialLundgrenAmp s₁ 1 ν k₀ t ≤
          Real.exp (-ν * k₀ 2 ^ 2 * ((Real.exp (4 * s₁ * t) - 1) / (4 * s₁))) := fun t ht => by
        unfold triaxialLundgrenAmp
        rw [hL1, hL1', hL2]
        refine Real.exp_le_exp.mpr ?_
        have h1m : 0 ≤ (1 - Real.exp (-2 * s₁ * t)) / (2 * s₁) :=
          div_nonneg (by linarith [Real.exp_le_one_iff.mpr (by nlinarith : -2 * s₁ * t ≤ 0)]) (by positivity)
        nlinarith [mul_nonneg (sq_nonneg (k₀ 0)) h1m, mul_nonneg (sq_nonneg (k₀ 1)) h1m]
      refine ⟨hbd, ?_⟩
      have htop_lim : Tendsto (fun t =>
          Real.exp (-ν * k₀ 2 ^ 2 * ((Real.exp (4 * s₁ * t) - 1) / (4 * s₁)))) atTop (nhds 0) := by
        have h1 : Tendsto (fun t => Real.exp (4 * s₁ * t)) atTop atTop :=
          Real.tendsto_exp_atTop.comp (tendsto_id.const_mul_atTop (by positivity : 0 < 4 * s₁))
        have h2 : Tendsto (fun t => (Real.exp (4 * s₁ * t) - 1) / (4 * s₁)) atTop atTop :=
          (h1.atTop_add (tendsto_const_nhds (x := (-1 : ℝ)))).atTop_mul_const (by positivity : 0 < (4 * s₁)⁻¹) |>.congr
            fun t => by ring
        have h3 : Tendsto (fun t => -(ν * k₀ 2 ^ 2 * ((Real.exp (4 * s₁ * t) - 1) / (4 * s₁)))) atTop atBot :=
          tendsto_neg_atTop_atBot.comp (h2.const_mul_atTop (mul_pos hν (sq_pos_of_ne_zero hk2)))
        exact (Real.tendsto_exp_atBot.comp h3).congr fun t => by dsimp only [Function.comp_apply]; congr 1; ring
      exact tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds htop_lim
        (Filter.Eventually.of_forall fun t => le_of_lt (Real.exp_pos _))
        (by filter_upwards [eventually_ge_atTop (0 : ℝ)] with t ht; exact hbd t ht)
    · -- In-plane k₀ 2 = 0: strictly positive saturation Ainf → 1 as ν → 0!
      intro hk2; dsimp only
      set Ainf := Real.exp (-ν * (k₀ 0 ^ 2 + k₀ 1 ^ 2) / (2 * s₁))
      have hsimp : ∀ t : ℝ, triaxialLundgrenAmp s₁ 1 ν k₀ t =
          Real.exp (-ν * (k₀ 0 ^ 2 + k₀ 1 ^ 2) * ((1 - Real.exp (-2 * s₁ * t)) / (2 * s₁))) := fun t => by
        unfold triaxialLundgrenAmp
        rw [hL1, hL1', hk2]; simp only [zero_pow (by norm_num : 2 ≠ 0), zero_mul, add_zero]
        congr 1; ring
      refine ⟨Real.exp_pos _, ?_, ?_, ?_⟩
      · intro t _
        rw [hsimp t]
        refine Real.exp_le_exp.mpr ?_
        have hfac : -ν * (k₀ 0 ^ 2 + k₀ 1 ^ 2) * ((1 - Real.exp (-2 * s₁ * t)) / (2 * s₁)) -
            (-ν * (k₀ 0 ^ 2 + k₀ 1 ^ 2) / (2 * s₁)) =
            ν * (k₀ 0 ^ 2 + k₀ 1 ^ 2) * Real.exp (-2 * s₁ * t) / (2 * s₁) := by ring
        have hnn : 0 ≤ ν * (k₀ 0 ^ 2 + k₀ 1 ^ 2) * Real.exp (-2 * s₁ * t) / (2 * s₁) := by positivity
        linarith
      · have he : Tendsto (fun t => Real.exp (-2 * s₁ * t)) atTop (nhds 0) :=
          (Real.tendsto_exp_atBot.comp
            (tendsto_neg_atTop_atBot.comp (tendsto_id.const_mul_atTop (by positivity : 0 < 2 * s₁)))).congr
            fun t => by dsimp only [Function.comp_apply, id_eq]; congr 1; ring
        have harg : Tendsto (fun t => -ν * (k₀ 0 ^ 2 + k₀ 1 ^ 2) * ((1 - Real.exp (-2 * s₁ * t)) / (2 * s₁)))
            atTop (nhds (-ν * (k₀ 0 ^ 2 + k₀ 1 ^ 2) / (2 * s₁))) := by
          have h1 := ((tendsto_const_nhds (x := (1 : ℝ))).sub he).div_const (2 * s₁)
          have h2 := h1.const_mul (-ν * (k₀ 0 ^ 2 + k₀ 1 ^ 2))
          simpa [div_eq_mul_inv, mul_assoc] using h2
        exact (Real.continuous_exp.continuousAt.tendsto.comp harg).congr fun t => (hsimp t).symm
      · have hc : Continuous (fun ν' : ℝ => Real.exp (-ν' * (k₀ 0 ^ 2 + k₀ 1 ^ 2) / (2 * s₁))) := by fun_prop
        simpa using (hc.continuousAt (x := (0 : ℝ))).tendsto

-- ============================================================================
-- Master Theorem 114: Full 3D Triaxial Energy–Back-Reaction Duality, All-β_S RDT & Tidal Reversal
-- ============================================================================

/-- **Theorem 114 (Full 3D Non-Axisymmetric Triaxial Energy–Back-Reaction Duality, All-`β_S` Isotropic
RDT Law, Triaxial Tidal Asymmetry Reversal, & Counterexamples `#16` and `#17`).**
Generalizes Modules 37–38 beyond axisymmetry (`β_S = -1/2`) to arbitrary traceless 3D strain
`S(s₁, β_S) = s₁ diag(1, β_S, -(1 + β_S))` (`β_S ∈ [-1/2, 1]`):
- **(a) Universal Nonlinear 3D Energy–Back-Reaction Duality (Zero Symmetry, Zero RDT Approximation):**
  `-∫_{B_R} uᵀ S u = +½ tr(S q^bulk)` for EVERY traceless `S`, exact pointwise `HasGrad3D` full
  nonlinear 3D Navier–Stokes energy identity in arbitrary strain `S`, and time-integrated duality
  `∫ tr(S q^bulk) dt = 2(E_d(t₁) - E_d(t₀)) + 2ν ∫ D_d dt - 2 ∫ F_tot dt` proving that staying
  stealth extracts zero energy and helpful back-reaction strictly drains energy;
- **(b) Exact All-Triaxial Isotropic 3D RDT & `CE #16`:**
  Universal `β_S`-independent Crow initial stealth breakdown `(tr(S q))'(0) = +(16/15) ‖S‖_F² E₀ > 0`,
  exact closed forms + strict positivity `Ė_iso(t) > 0` on uniaxial (`β_S = -1/2`) and biaxial
  (`β_S = +1`), universal asymptotic limit `E_iso(t) e^{-s₁ t} → ½ E₀` for ALL `β_S ∈ [-1/2, 1)` vs.
  `(π/4) E₀` at `β_S = +1`, AND explicit **Counterexample #16** oblique wavevector `k₀ = (1, 1, 1)/√3`
  witness for every `β_S ∈ (0, 1]` flipping strictly helpful (`tr(S q)(t) < 0`) while dying
  exponentially (`E(t) → 0`);
- **(c) Triaxial Tidal Asymmetry Reversal (`1/(1 + β_S)`) & `CE #17`:**
  `-36(1 + β_S) s₁ ≤ tr(S M(ŷ, û)) ≤ +36 s₁` with exact attainment of both endpoints, reversing
  resistive-to-helpful tidal bias continuously from `2:1` resistive on uniaxial tubes (`β_S = -1/2`),
  through `1:1` planar (`β_S = 0`), to `1:2` helpful on biaxial sheets (`β_S = +1`), plus
  **Counterexample #17** exact 3D triaxial Lundgren wavepacket PDE (`HasDerivAt` exact) proving
  super-exponential crush of out-of-plane modes (`k₀ 2 ≠ 0`) vs. strictly positive in-plane
  non-axisymmetric persistence `exp(-ν k_⊥²/(2 s₁)) → 1` as `ν → 0`. -/
theorem nonlinear_triaxial_duality_all_beta_rdt_and_tidal_reversal :
    -- (a) Universal nonlinear 3D energy–back-reaction duality
    ((∀ (R : ℝ) (S : Mat3) (u : Vec3 → Vec3),
      0 < R → S.trace = 0 → Continuous u →
      -ballInt3D R (fun y => quadForm (u y) S) = (1 / 2 : ℝ) * hsInner S (bulkQuadTensor R u)) ∧
     (∀ (u0 u1 u2 p : ℝ → ℝ → ℝ → ℝ) (A : ℝ → ℝ → ℝ → Mat3) (S : Mat3)
        (gp dudt lapU : Vec3) (ν x y z : ℝ),
      let u : ℝ → ℝ → ℝ → Vec3 := fun a b c => ![u0 a b c, u1 a b c, u2 a b c]
      let Ubg : ℝ → ℝ → ℝ → Vec3 := fun a b c => S *ᵥ ![a, b, c] + u a b c
      HasGrad3D u0 (A x y z 0 0) (A x y z 0 1) (A x y z 0 2) x y z →
      HasGrad3D u1 (A x y z 1 0) (A x y z 1 1) (A x y z 1 2) x y z →
      HasGrad3D u2 (A x y z 2 0) (A x y z 2 1) (A x y z 2 2) x y z →
      HasGrad3D p (gp 0) (gp 1) (gp 2) x y z →
      S.trace = 0 → (A x y z).trace = 0 →
      (∃ d0 d1 d2 : ℝ,
        HasDerivAt (fun s => A s y z 0 0) d0 x ∧ HasDerivAt (fun s => A x s z 0 1) d1 y ∧
        HasDerivAt (fun s => A x y s 0 2) d2 z ∧ d0 + d1 + d2 = lapU 0) →
      (∃ d0 d1 d2 : ℝ,
        HasDerivAt (fun s => A s y z 1 0) d0 x ∧ HasDerivAt (fun s => A x s z 1 1) d1 y ∧
        HasDerivAt (fun s => A x y s 1 2) d2 z ∧ d0 + d1 + d2 = lapU 1) →
      (∃ d0 d1 d2 : ℝ,
        HasDerivAt (fun s => A s y z 2 0) d0 x ∧ HasDerivAt (fun s => A x s z 2 1) d1 y ∧
        HasDerivAt (fun s => A x y s 2 2) d2 z ∧ d0 + d1 + d2 = lapU 2) →
      dudt + A x y z *ᵥ Ubg x y z + S *ᵥ u x y z + gp = ν • lapU →
      let F : Fin 3 → ℝ → ℝ → ℝ → ℝ := fun k a b c =>
        (1 / 2 : ℝ) * vecSqNorm (u a b c) * Ubg a b c k + p a b c * u a b c k -
          ν * (u a b c 0 * A a b c 0 k + u a b c 1 * A a b c 1 k + u a b c 2 * A a b c 2 k)
      ∃ dF0 dF1 dF2 : ℝ,
        HasDerivAt (fun s => F 0 s y z) dF0 x ∧
        HasDerivAt (fun s => F 1 x s z) dF1 y ∧
        HasDerivAt (fun s => F 2 x y s) dF2 z ∧
        vecDot (u x y z) dudt = -quadForm (u x y z) S - ν * hsNormSq (A x y z) - (dF0 + dF1 + dF2)) ∧
     (∀ (t₀ t₁ ν : ℝ) (E_d trSq D_d F_tot : ℝ → ℝ),
      t₀ ≤ t₁ → 0 ≤ ν → Continuous trSq → Continuous D_d → Continuous F_tot →
      (∀ t ∈ Set.uIcc t₀ t₁, 0 ≤ D_d t) →
      (∀ t ∈ Set.uIcc t₀ t₁, HasDerivAt E_d ((1 / 2 : ℝ) * trSq t - ν * D_d t + F_tot t) t) →
      (∫ t in t₀..t₁, trSq t) =
        2 * (E_d t₁ - E_d t₀) + 2 * ν * (∫ t in t₀..t₁, D_d t) - 2 * (∫ t in t₀..t₁, F_tot t) ∧
      ((∀ t ∈ Set.uIcc t₀ t₁, F_tot t = 0) →
        (∫ t in t₀..t₁, trSq t) = 2 * (E_d t₁ - E_d t₀) + 2 * ν * (∫ t in t₀..t₁, D_d t) ∧
        ((∀ t ∈ Set.uIcc t₀ t₁, trSq t = 0) → E_d t₁ ≤ E_d t₀) ∧
        ((∀ t ∈ Set.uIcc t₀ t₁, trSq t ≤ 0) → E_d t₁ ≤ E_d t₀ - ν * (∫ t in t₀..t₁, D_d t)) ∧
        (t₀ < t₁ → (∀ t ∈ Set.Icc t₀ t₁, trSq t < 0) → E_d t₁ < E_d t₀)))) ∧
    -- (b) Exact all-triaxial isotropic 3D RDT & CE #16
    (((∀ (s₁ β_S : ℝ),
        let S := triaxialStrainMat s₁ β_S
        Sᵀ = S ∧ S.trace = 0 ∧ hsNormSq S = 2 * s₁ ^ 2 * (1 + β_S + β_S ^ 2)) ∧
      (∀ (s₁ β_S E₀ : ℝ),
        let S := triaxialStrainMat s₁ β_S
        triaxialRdtIsoEnergy s₁ β_S E₀ 0 = E₀ ∧
        HasDerivAt (triaxialRdtIsoEnergy s₁ β_S E₀) 0 0 ∧
        Tendsto (fun t => (triaxialRdtIsoEnergy s₁ β_S E₀ t - E₀) / t ^ 2)
          (nhdsWithin 0 {(0 : ℝ)}ᶜ) (nhds ((4 / 15 : ℝ) * hsNormSq S * E₀)) ∧
        Tendsto (fun t => 4 * (triaxialRdtIsoEnergy s₁ β_S E₀ t - E₀) / t ^ 2)
          (nhdsWithin 0 {(0 : ℝ)}ᶜ) (nhds ((16 / 15 : ℝ) * hsNormSq S * E₀)))) ∧
     ((∀ (s₁ E₀ : ℝ), 0 < s₁ → 0 < E₀ →
        (∀ t : ℝ, 0 < t →
          let v := Real.sqrt (Real.exp (6 * s₁ * t) - 1)
          triaxialRdtIsoEnergy s₁ 1 E₀ t =
            (E₀ / 2) * (Real.exp (-2 * s₁ * t) + (Real.exp (4 * s₁ * t) / v) * realArctan v) ∧
          ∃ dE : ℝ, HasDerivAt (triaxialRdtIsoEnergy s₁ 1 E₀) dE t ∧ 0 < dE) ∧
        Tendsto (fun t => triaxialRdtIsoEnergy s₁ 1 E₀ t * Real.exp (-s₁ * t))
          atTop (nhds ((Real.pi / 4) * E₀))) ∧
      (∀ (s₁ E₀ : ℝ), 0 < s₁ → 0 < E₀ →
        (∀ t : ℝ, 0 < t →
          let u := Real.sqrt (1 - Real.exp (-3 * s₁ * t))
          triaxialRdtIsoEnergy s₁ (-(1 / 2)) E₀ t =
            (E₀ / 2) * (Real.exp (s₁ * t) + (Real.exp (-2 * s₁ * t) / (2 * u)) * Real.log ((1 + u) / (1 - u))) ∧
          ∃ dE : ℝ, HasDerivAt (triaxialRdtIsoEnergy s₁ (-(1 / 2)) E₀) dE t ∧ 0 < dE) ∧
        Tendsto (fun t => triaxialRdtIsoEnergy s₁ (-(1 / 2)) E₀ t * Real.exp (-s₁ * t))
          atTop (nhds ((1 / 2 : ℝ) * E₀)))) ∧
     ((∀ (s₁ β_S E₀ : ℝ), 0 < s₁ → -(1 / 2 : ℝ) ≤ β_S → β_S < 1 → 0 < E₀ →
        Tendsto (fun t => triaxialRdtIsoEnergy s₁ β_S E₀ t * Real.exp (-s₁ * t))
          atTop (nhds ((1 / 2 : ℝ) * E₀))) ∧
      (∀ E₀ : ℝ, 0 < E₀ → (1 / 2 : ℝ) * E₀ < (Real.pi / 4) * E₀)) ∧
     (∀ (s₁ β_S : ℝ), 0 < s₁ → 0 < β_S → β_S ≤ 1 →
      let S := triaxialStrainMat s₁ β_S
      let k := ce16ObliqueK s₁ β_S
      let u0 := ce16ObliqueU0 β_S
      let u := ce16ObliqueVel s₁ β_S
      vecSqNorm u0 = 1 ∧ vecDot (k 0) u0 = 0 ∧ quadForm u0 S = 0 ∧ u 0 = u0 ∧
      (∀ t : ℝ, 0 < vecSqNorm (k t) ∧ vecDot (k t) (u t) = 0 ∧
        (∀ i : Fin 3, HasDerivAt (fun τ => u τ i)
          ((-(S *ᵥ u t) + (2 * vecDot (k t) (S *ᵥ u t) / vecSqNorm (k t)) • k t) i) t) ∧
        HasDerivAt (fun τ => (1 / 2 : ℝ) * vecSqNorm (u τ)) (-quadForm (u t) S) t) ∧
      (∀ t : ℝ, 0 ≤ t → vecSqNorm (u t) ≤ 24 * Real.exp (-2 * s₁ * β_S * t)) ∧
      Tendsto (fun t => (1 / 2 : ℝ) * vecSqNorm (u t)) atTop (nhds 0) ∧
      (∃ T : ℝ, 0 < T ∧ ∀ t : ℝ, T ≤ t → 0 < quadForm (u t) S ∧ -2 * quadForm (u t) S < 0))) ∧
    -- (c) Triaxial tidal asymmetry reversal & CE #17 Lundgren wavepacket persistence
    (((∀ (s₁ β_S : ℝ), 0 < s₁ → -(1 / 2 : ℝ) ≤ β_S → β_S ≤ 1 →
        let S := triaxialStrainMat s₁ β_S
        (∀ (y u : Vec3), vecSqNorm y = 1 → vecSqNorm u = 1 →
          -36 * (1 + β_S) * s₁ ≤ hsInner S (tidalKernelM y u) ∧
          hsInner S (tidalKernelM y u) ≤ 36 * s₁) ∧
        hsInner S (tidalKernelM ![1, 0, 0] ![1, 0, 0]) = 36 * s₁ ∧
        hsInner S (tidalKernelM ![0, 0, 1] ![0, 0, 1]) = -36 * (1 + β_S) * s₁ ∧
        (36 * s₁) / (36 * (1 + β_S) * s₁) = 1 / (1 + β_S)) ∧
      ((1 : ℝ) / (1 + (-(1 / 2 : ℝ))) = 2 ∧ (1 : ℝ) / (1 + 0) = 1 ∧ (1 : ℝ) / (1 + 1) = 1 / 2)) ∧
     ((∀ (s₁ β_S ν : ℝ) (k₀ : Vec3) (x y z t : ℝ),
        triaxialLundgrenAmp s₁ β_S ν k₀ 0 = 1 ∧
        ∃ (ft : ℝ) (fx fy fz : ℝ → ℝ → ℝ → ℝ) (fxx fyy fzz : ℝ),
          HasDerivAt (fun τ => triaxialLundgrenWave s₁ β_S ν k₀ x y z τ) ft t ∧
          (∀ a b c : ℝ, HasDerivAt (fun s => triaxialLundgrenWave s₁ β_S ν k₀ s b c t) (fx a b c) a) ∧
          (∀ a b c : ℝ, HasDerivAt (fun s => triaxialLundgrenWave s₁ β_S ν k₀ a s c t) (fy a b c) b) ∧
          (∀ a b c : ℝ, HasDerivAt (fun s => triaxialLundgrenWave s₁ β_S ν k₀ a b s t) (fz a b c) c) ∧
          HasDerivAt (fun s => fx s y z) fxx x ∧
          HasDerivAt (fun s => fy x s z) fyy y ∧
          HasDerivAt (fun s => fz x y s) fzz z ∧
          ft + s₁ * x * fx x y z + (s₁ * β_S) * y * fy x y z + (-s₁ * (1 + β_S)) * z * fz x y z =
            ν * (fxx + fyy + fzz)) ∧
      (∀ (s₁ ν : ℝ) (k₀ : Vec3), 0 < s₁ → 0 < ν →
        (k₀ 2 ≠ 0 →
          (∀ t : ℝ, 0 ≤ t → triaxialLundgrenAmp s₁ 1 ν k₀ t ≤
            Real.exp (-ν * k₀ 2 ^ 2 * ((Real.exp (4 * s₁ * t) - 1) / (4 * s₁)))) ∧
          Tendsto (triaxialLundgrenAmp s₁ 1 ν k₀) atTop (nhds 0)) ∧
        (k₀ 2 = 0 →
          let Ainf := Real.exp (-ν * (k₀ 0 ^ 2 + k₀ 1 ^ 2) / (2 * s₁))
          0 < Ainf ∧
          (∀ t : ℝ, 0 ≤ t → Ainf ≤ triaxialLundgrenAmp s₁ 1 ν k₀ t) ∧
          Tendsto (triaxialLundgrenAmp s₁ 1 ν k₀) atTop (nhds Ainf) ∧
          Tendsto (fun ν' : ℝ => Real.exp (-ν' * (k₀ 0 ^ 2 + k₀ 1 ^ 2) / (2 * s₁)))
            (nhds 0) (nhds 1))))) :=
  ⟨thm114_part_a, ⟨thm114_part_b1_init, thm114_part_b2_closed, thm114_part_b3_asymp, thm114_part_b4_ce16⟩,
    thm114_part_c⟩

-- ============================================================================
-- Theorem 115: Master ν → 0 Multi-Generation Triaxial Frontier Synthesis & GS-8 Projection
-- ============================================================================

/-- `GS-8` Serrin-invariant `ℓ ≥ 2` pressure-surface projection on `∂B_r`:
`p_{∂B_r}^{(ℓ≥2)}(y) = p(y) - c₀(p) - g₁(p) · y` with shell mean `c₀` and Serrin dipole `g₁`. -/
def sphereSerrinProjPress (r : ℝ) (p : Vec3 → ℝ) (y : Vec3) : ℝ :=
  let c0 := (1 / (4 * Real.pi * r ^ 2)) * sphereInt3D r p
  let g1 : Vec3 := fun i => (3 / (4 * Real.pi * r ^ 4)) * sphereInt3D r (fun z => p z * z i)
  p y - c0 - vecDot g1 y

private lemma m39_sphereInt3D_one (r : ℝ) :
    sphereInt3D r (fun _ => (1 : ℝ)) = 4 * Real.pi * r ^ 2 := by
  unfold sphereInt3D
  simp [intervalIntegral.integral_const, smul_eq_mul]; ring

private lemma m39_sphereInt3D_coord (r : ℝ) (i : Fin 3) :
    sphereInt3D r (fun y => y i) = 0 := by
  unfold sphereInt3D
  simp_rw [intervalIntegral.integral_const_mul]
  match i with
  | 0 =>
    have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
        (∫ φ in (0 : ℝ)..(2 * Real.pi), sphPoint r μ φ 0) = 0 := fun μ _ => by
      have : (fun φ => sphPoint r μ φ 0) = fun φ => (r * Real.sqrt (1 - μ ^ 2)) * Real.cos φ := by
        funext φ; simp [sphPoint]
      rw [this, intervalIntegral.integral_const_mul, m39_int_cos_2pi, mul_zero]
    rw [intervalIntegral.integral_congr hμ]; simp
  | 1 =>
    have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
        (∫ φ in (0 : ℝ)..(2 * Real.pi), sphPoint r μ φ 1) = 0 := fun μ _ => by
      have : (fun φ => sphPoint r μ φ 1) = fun φ => (r * Real.sqrt (1 - μ ^ 2)) * Real.sin φ := by
        funext φ; simp [sphPoint]
      rw [this, intervalIntegral.integral_const_mul, m39_int_sin_2pi, mul_zero]
    rw [intervalIntegral.integral_congr hμ]; simp
  | 2 =>
    have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
        (∫ φ in (0 : ℝ)..(2 * Real.pi), sphPoint r μ φ 2) = (2 * Real.pi * r) * μ := fun μ _ => by
      have : (fun φ => sphPoint r μ φ 2) = fun _ => r * μ := by funext φ; simp [sphPoint]
      rw [this, intervalIntegral.integral_const, smul_eq_mul]; ring
    have hodd : (∫ μ in (-1 : ℝ)..1, μ) = 0 := by simpa using m39_int_mu_odd 0
    rw [intervalIntegral.integral_congr hμ, intervalIntegral.integral_const_mul, hodd]; ring

private lemma m39_sphereInt3D_coord_mul (r : ℝ) (i j : Fin 3) :
    sphereInt3D r (fun y => y i * y j) =
      (if i = j then (4 * Real.pi / 3) * r ^ 4 else 0) := by
  unfold sphereInt3D
  simp_rw [intervalIntegral.integral_const_mul]
  match i, j with
  | 0, 0 =>
    have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
        (∫ φ in (0 : ℝ)..(2 * Real.pi), sphPoint r μ φ 0 * sphPoint r μ φ 0) =
        (Real.pi * r ^ 2) * (1 - μ ^ 2) := fun μ hμ => by
      have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
      have hs2 : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith)
      have hpt : (fun φ => sphPoint r μ φ 0 * sphPoint r μ φ 0) =
          fun φ => (r ^ 2 * (1 - μ ^ 2)) * Real.cos φ ^ 2 := by
        funext φ; simp only [sphPoint, Matrix.cons_val_zero]; linear_combination (r ^ 2 * Real.cos φ ^ 2) * hs2
      rw [hpt, intervalIntegral.integral_const_mul, m39_int_cos_sq_2pi]; ring
    rw [intervalIntegral.integral_congr hμ, intervalIntegral.integral_const_mul,
      intervalIntegral.integral_sub (continuous_const.intervalIntegrable _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_const, smul_eq_mul, m39_int_mu_even 1]
    simp; ring
  | 0, 1 =>
    have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
        (∫ φ in (0 : ℝ)..(2 * Real.pi), sphPoint r μ φ 0 * sphPoint r μ φ 1) = 0 := fun μ _ => by
      have hpt : (fun φ => sphPoint r μ φ 0 * sphPoint r μ φ 1) =
          fun φ => (r ^ 2 * Real.sqrt (1 - μ ^ 2) ^ 2) * (Real.cos φ * Real.sin φ) := by
        funext φ; simp [sphPoint]; ring
      rw [hpt, intervalIntegral.integral_const_mul, m39_int_cos_sin_2pi, mul_zero]
    rw [intervalIntegral.integral_congr hμ]; simp
  | 0, 2 =>
    have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
        (∫ φ in (0 : ℝ)..(2 * Real.pi), sphPoint r μ φ 0 * sphPoint r μ φ 2) = 0 := fun μ _ => by
      have hpt : (fun φ => sphPoint r μ φ 0 * sphPoint r μ φ 2) =
          fun φ => (r ^ 2 * μ * Real.sqrt (1 - μ ^ 2)) * Real.cos φ := by
        funext φ; simp [sphPoint]; ring
      rw [hpt, intervalIntegral.integral_const_mul, m39_int_cos_2pi, mul_zero]
    rw [intervalIntegral.integral_congr hμ]; simp
  | 1, 0 =>
    have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
        (∫ φ in (0 : ℝ)..(2 * Real.pi), sphPoint r μ φ 1 * sphPoint r μ φ 0) = 0 := fun μ _ => by
      have hpt : (fun φ => sphPoint r μ φ 1 * sphPoint r μ φ 0) =
          fun φ => (r ^ 2 * Real.sqrt (1 - μ ^ 2) ^ 2) * (Real.cos φ * Real.sin φ) := by
        funext φ; simp [sphPoint]; ring
      rw [hpt, intervalIntegral.integral_const_mul, m39_int_cos_sin_2pi, mul_zero]
    rw [intervalIntegral.integral_congr hμ]; simp
  | 1, 1 =>
    have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
        (∫ φ in (0 : ℝ)..(2 * Real.pi), sphPoint r μ φ 1 * sphPoint r μ φ 1) =
        (Real.pi * r ^ 2) * (1 - μ ^ 2) := fun μ hμ => by
      have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
      have hs2 : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith)
      have hpt : (fun φ => sphPoint r μ φ 1 * sphPoint r μ φ 1) =
          fun φ => (r ^ 2 * (1 - μ ^ 2)) * Real.sin φ ^ 2 := by
        funext φ; simp only [sphPoint, Matrix.cons_val_one, Matrix.cons_val_zero]
        linear_combination (r ^ 2 * Real.sin φ ^ 2) * hs2
      rw [hpt, intervalIntegral.integral_const_mul, m39_int_sin_sq_2pi]; ring
    rw [intervalIntegral.integral_congr hμ, intervalIntegral.integral_const_mul,
      intervalIntegral.integral_sub (continuous_const.intervalIntegrable _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_const, smul_eq_mul, m39_int_mu_even 1]
    simp; ring
  | 1, 2 =>
    have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
        (∫ φ in (0 : ℝ)..(2 * Real.pi), sphPoint r μ φ 1 * sphPoint r μ φ 2) = 0 := fun μ _ => by
      have hpt : (fun φ => sphPoint r μ φ 1 * sphPoint r μ φ 2) =
          fun φ => (r ^ 2 * μ * Real.sqrt (1 - μ ^ 2)) * Real.sin φ := by
        funext φ; simp [sphPoint]; ring
      rw [hpt, intervalIntegral.integral_const_mul, m39_int_sin_2pi, mul_zero]
    rw [intervalIntegral.integral_congr hμ]; simp
  | 2, 0 =>
    have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
        (∫ φ in (0 : ℝ)..(2 * Real.pi), sphPoint r μ φ 2 * sphPoint r μ φ 0) = 0 := fun μ _ => by
      have hpt : (fun φ => sphPoint r μ φ 2 * sphPoint r μ φ 0) =
          fun φ => (r ^ 2 * μ * Real.sqrt (1 - μ ^ 2)) * Real.cos φ := by
        funext φ; simp [sphPoint]; ring
      rw [hpt, intervalIntegral.integral_const_mul, m39_int_cos_2pi, mul_zero]
    rw [intervalIntegral.integral_congr hμ]; simp
  | 2, 1 =>
    have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
        (∫ φ in (0 : ℝ)..(2 * Real.pi), sphPoint r μ φ 2 * sphPoint r μ φ 1) = 0 := fun μ _ => by
      have hpt : (fun φ => sphPoint r μ φ 2 * sphPoint r μ φ 1) =
          fun φ => (r ^ 2 * μ * Real.sqrt (1 - μ ^ 2)) * Real.sin φ := by
        funext φ; simp [sphPoint]; ring
      rw [hpt, intervalIntegral.integral_const_mul, m39_int_sin_2pi, mul_zero]
    rw [intervalIntegral.integral_congr hμ]; simp
  | 2, 2 =>
    have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
        (∫ φ in (0 : ℝ)..(2 * Real.pi), sphPoint r μ φ 2 * sphPoint r μ φ 2) =
        (2 * Real.pi * r ^ 2) * μ ^ 2 := fun μ _ => by
      have hpt : (fun φ => sphPoint r μ φ 2 * sphPoint r μ φ 2) = fun _ => r ^ 2 * μ ^ 2 := by
        funext φ; simp [sphPoint]; ring
      rw [hpt, intervalIntegral.integral_const, smul_eq_mul]; ring
    rw [intervalIntegral.integral_congr hμ, intervalIntegral.integral_const_mul, m39_int_mu_even 1]
    simp; ring

/-- **Theorem 115 (Master `ν → 0` Multi-Generation Triaxial Frontier Synthesis, `GS-8` Pressure
Projection Certification, `CE #13a–#18b` Exclusion Ledger, & Honest Clay Option A / Option B Dichotomy).**
Unifies Theorems 111–114 at 100% 8-channel `GS-1..GS-8` Zero-Global-Section hygiene (zero `RED`/`AMBER`
dependencies from Modules 26–33, crediting Module 35 Thm 95(c) for `2 I₂ ≤ (4/3) S₂ W₂`):
- **(a) Four-Obstruction `ν`-Independent Frontier Bundle (Thms 111–114):**
  1. Gate-A virial-gated `ℓ = 2` Poynting tightening (`√2`-sharper than M37 Thm 101(d)), Gate-A
     `≥ 50%` interior-vortical energy barrier (`f_int ≥ 1 - ½ σ_rad ≥ ½`), and exact `100%` BKL
     pressure–advection cancellation for every comoving-steady 3D Euler flow (`∂_t w|_y = 0, ν = 0`);
  2. Clock–harmonic `1/32` coincidence (`τ₂ = τ₁ ⇔ ρ = 1/32`, `τ₂ = ¼ τ₁` at Gate A) & Horn-2
     impulsive power floor (`15/4` vs. `1/16` — `60×` gap);
  3. Inviscid (`ν = 0`) smooth cubic rebound sign law (`𝒞̇_rad ≥ 0` under stagnation overpressure)
     + exact analytical 3D Euler rebound witness (`𝒞_rad(0) < 0 < 𝒞_rad(2)`);
  4. Universal nonlinear 3D triaxial energy–back-reaction duality (`-∫ uᵀ S u = ½ tr(S q^bulk)`),
     `+(16/15) ‖S‖_F² E₀` isotropic stealth breakdown with `e^{+s₁ t}` growth (`½ E₀` vs `(π/4) E₀`),
     and `1/(1 + β_S)` triaxial tidal asymmetry reversal (`2:1` resistive on uniaxial tubes → `1:1`
     planar → `1:2` helpful on biaxial sheets);
- **(b) Hardened `GS-8` `ℓ = 0, 1` Serrin Pressure-Surface Projection Invariance (`H6` Diagnostic):**
  Subtracting shell mean `c₀` and Serrin dipole `g₁` via `sphereSerrinProjPress` yields exact
  invariance under arbitrary affine Serrin gauges `p ↦ p + C + a · y`, exact `ℓ = 0, 1` shell
  orthogonality, and exact preservation of `sphereComovPoyntingFlux` on every zero-`ℓ = 0, 1`-trace flow;
- **(c) Complete Counterexample Exclusion Ledger (`CE #13a–#18b`) & Honest Clay Openness Witness:**
  Packages sharp formal witnesses for all 9 adversarial counterexamples (`CE #13a`, `CE #13b`,
  `CE #14a`, `CE #14b`, `CE #15`, `CE #16`, `CE #17`, `CE #18a`, `CE #18b`) AND an explicit
  simultaneous open-window witness showing that arbitrary `Re_CKN`, arbitrary Gate-A narrow-jet
  advective focusing (`CE #13a`), `1:2` helpful biaxial sheet tides with `A(∞) > 1 - ε` in-plane
  survival (`CE #17`), and staged dormant seed amplification (`CE #14a`) coexist — proving cleanly
  that neither Clay Option A (global regularity) nor Clay Option B (finite-time blowup) is closed
  unconditionally by Modules 34–39 alone. -/
theorem inviscid_multigen_triaxial_frontier_dichotomy :
    -- (a) Master Four-Obstruction ν-Independent Frontier Synthesis (Thms 111–114)
    (((∀ (r f_harm : ℝ) (u : Vec3 → Vec3) (P : Mat3),
        0 < r → Continuous u → 0 < ballVarEnergy r u → virialBetaSurf r u ≤ 1 →
        0 ≤ f_harm → f_harm ≤ min 1 ((1 / 2 : ℝ) * virialSigmaRad r u) →
        virialSigmaRad r u ≤ 1 ∧
        (1 / 2 : ℝ) ≤ 1 - f_harm ∧
        poyntingHarmL2Ceil r P u ≤
          (1 / Real.sqrt 2) * (Real.sqrt (8 * Real.pi / 15) * (r ^ 2 * Real.sqrt r) *
            Real.sqrt (hsNormSq P) * Real.sqrt (ballVarEnergy r u))) ∧
      (∀ (F_adv F_p E_dot_harm W_Lamb F_visc_harm : ℝ),
        F_adv + F_p = E_dot_harm + W_Lamb + F_visc_harm →
        E_dot_harm = 0 → W_Lamb = 0 → F_visc_harm = 0 →
        F_adv + F_p = 0 ∧ F_p = -F_adv)) ∧
     (∀ (r₁ E₁ E₂ : ℝ), 0 < r₁ → 0 < E₁ → 0 < E₂ →
        let ρ := E₂ / E₁
        let τ₁ := r₁ ^ 2 / Real.sqrt (E₁ / r₁)
        let τ₂ := (r₁ / 2) ^ 2 / Real.sqrt (E₂ / (r₁ / 2))
        τ₂ / τ₁ = Real.sqrt ((1 / 32 : ℝ) / ρ) ∧
        (ρ = 1 / 32 → τ₂ = τ₁) ∧
        (1 / 32 < ρ → τ₂ < τ₁) ∧
        (ρ = 1 / 2 → τ₂ = (1 / 4 : ℝ) * τ₁)) ∧
     (ballCubicRadMoment 1 (eulerStagReboundVel 0) < 0 ∧
      ballCubicRadMoment 1 (eulerStagReboundVel 1) = 0 ∧
      0 < ballCubicRadMoment 1 (eulerStagReboundVel 2)) ∧
     ((∀ (R : ℝ) (S : Mat3) (u : Vec3 → Vec3),
        0 < R → S.trace = 0 → Continuous u →
        -ballInt3D R (fun y => quadForm (u y) S) = (1 / 2 : ℝ) * hsInner S (bulkQuadTensor R u)) ∧
      (∀ (s₁ β_S E₀ : ℝ), 0 < s₁ → -(1 / 2 : ℝ) ≤ β_S → β_S ≤ 1 → 0 < E₀ →
        let S := triaxialStrainMat s₁ β_S
        Tendsto (fun t => 4 * (triaxialRdtIsoEnergy s₁ β_S E₀ t - E₀) / t ^ 2)
          (nhdsWithin 0 {(0 : ℝ)}ᶜ) (nhds ((16 / 15 : ℝ) * hsNormSq S * E₀)) ∧
        (∀ (y u : Vec3), vecSqNorm y = 1 → vecSqNorm u = 1 →
          -36 * (1 + β_S) * s₁ ≤ hsInner S (tidalKernelM y u) ∧
          hsInner S (tidalKernelM y u) ≤ 36 * s₁) ∧
        (36 * s₁) / (36 * (1 + β_S) * s₁) = 1 / (1 + β_S)))) ∧
    -- (b) Hardened GS-8 ℓ = 0, 1 Serrin Pressure-Surface Projection Invariance (H6 Diagnostic)
    (∀ (r C : ℝ) (a : Vec3) (p : Vec3 → ℝ) (u : Vec3 → Vec3),
      0 < r → Continuous p → Continuous u →
      let pProj := sphereSerrinProjPress r p
      (∀ y : Vec3, sphereSerrinProjPress r (fun z => p z + C + vecDot a z) y = pProj y) ∧
      sphereInt3D r pProj = 0 ∧
      (∀ i : Fin 3, sphereInt3D r (fun y => pProj y * y i) = 0) ∧
      (let w := fun y => u y - ballMeanVel r u
       sphereInt3D r (fun y => vecDot (w y) (r⁻¹ • y)) = 0 →
       (∀ i : Fin 3, sphereInt3D r (fun y => y i * vecDot (w y) (r⁻¹ • y)) = 0) →
       sphereComovPoyntingFlux r pProj u = sphereComovPoyntingFlux r p u)) ∧
    -- (c) Complete CE #13a–#18b Exclusion Ledger & Honest Clay Option A / Option B Openness Witness
    ((∀ M : ℝ, 0 < M → ∃ (m : ℕ) (c : ℝ), 4 ≤ m ∧
        let u_a : Vec3 → Vec3 := fun y => ce13JetVel m y + c • intSwirlVel 1 y
        virialBetaSurf 1 u_a = 4 / 5 ∧ virialSigmaRad 1 u_a ≤ 4 / 5 ∧
        M < sphereComovAdvFlux 1 u_a / (ballVarEnergy 1 u_a * Real.sqrt (ballVarEnergy 1 u_a))) ∧
     (∀ M : ℝ, 0 < M → ∃ m : ℕ, 4 ≤ m ∧
        M < sphereComovAdvFlux 1 (ce13JetVel m) /
          (Real.sqrt (ballVarCKN 1 (ce13JetVel m)) * ballDissipation 1 (ce13JetGrad m))) ∧
     (∀ (E₁ ρ₀ a : ℝ), 0 < E₁ → 0 < ρ₀ → ρ₀ < 1 / 2 → 0 < a →
        let t_star := Real.log (1 / (2 * ρ₀)) / a
        0 < t_star ∧ (ρ₀ * E₁ * Real.exp (a * t_star)) / E₁ = 1 / 2) ∧
     (∀ (R : ℝ) (w : Vec3 → Vec3) (pbar' : ℝ → ℝ),
        0 < R → Continuous w → Continuous pbar' →
        (∀ ρ : ℝ, 0 < ρ → ρ ≤ R → sphereInt3D ρ (fun y => vecDot (w y) (ρ⁻¹ • y)) = 0) →
        -ballInt3D R (fun y => vecDot y (w y) * (Real.sqrt (vecSqNorm y) * pbar' (Real.sqrt (vecSqNorm y)))) = 0) ∧
     (∀ (s₁ β_S : ℝ), 0 < s₁ → 0 < β_S → β_S ≤ 1 →
        Tendsto (fun t => (1 / 2 : ℝ) * vecSqNorm (ce16ObliqueVel s₁ β_S t)) atTop (nhds 0) ∧
        ∃ T : ℝ, 0 < T ∧ ∀ t : ℝ, T ≤ t → -2 * quadForm (ce16ObliqueVel s₁ β_S t) (triaxialStrainMat s₁ β_S) < 0) ∧
     (∀ (s₁ ν : ℝ) (k₀ : Vec3), 0 < s₁ → 0 < ν → k₀ 2 = 0 →
        Tendsto (triaxialLundgrenAmp s₁ 1 ν k₀) atTop
          (nhds (Real.exp (-ν * (k₀ 0 ^ 2 + k₀ 1 ^ 2) / (2 * s₁))))) ∧
     ((∀ M : ℝ, 0 < M → ∃ A : ℝ, 0 < A ∧
        0 < sphereComovAdvFlux 1 bklHarmAxisymVel ∧
        M < sphereComovPoyntingFlux 1 (fun y => -A * bklHarmAxisymPhi y) bklHarmAxisymVel /
          sphereComovAdvFlux 1 bklHarmAxisymVel) ∧
      (∀ M : ℝ, 0 < M → ∃ c : ℝ, 0 < c ∧
        let w_c : Vec3 → Vec3 := fun y => bklHarmAxisymVel y + c • intSwirlXVel 1 y
        let ω_c : Vec3 → Vec3 := fun y => c • ![2 - 2 * y 0 ^ 2 - 4 * y 1 ^ 2 - 4 * y 2 ^ 2, 2 * y 0 * y 1, 2 * y 0 * y 2]
        let F_adv := sphereComovAdvFlux 1 w_c
        let W_Lamb := -ballInt3D 1 (fun y =>
          vecDot (GalileanTripleCrossingAndBridgeBarriers.vecCross (w_c y) (ω_c y)) (bklHarmAxisymVel y))
        virialBetaSurf 1 w_c ≤ 1 ∧ 0 < -F_adv + W_Lamb ∧ M < (-F_adv + W_Lamb) / F_adv)) ∧
     -- Simultaneous Clay Option A / Option B Open-Window Witness:
     -- arbitrary Re_CKN + arbitrary Gate-A narrow-jet flux (CE #13a) + 1:2 helpful biaxial sheet
     -- with in-plane survival > 1 - ε (CE #17) + dormant staged seed crossing Gate A (CE #14a)!
     (∀ (s₁ R_target M ε : ℝ), 0 < s₁ → 0 < R_target → 0 < M → 0 < ε → ε < 1 →
        ∃ (ν A_var c : ℝ) (m : ℕ) (k₀ : Vec3),
          0 < ν ∧ 0 < A_var ∧ 4 ≤ m ∧ k₀ 0 = 1 ∧ k₀ 1 = 0 ∧ k₀ 2 = 0 ∧
          R_target < Real.sqrt A_var / ν ∧
          let u_a : Vec3 → Vec3 := fun y => ce13JetVel m y + c • intSwirlVel 1 y
          virialBetaSurf 1 u_a = 4 / 5 ∧
          M < sphereComovAdvFlux 1 u_a / (ballVarEnergy 1 u_a * Real.sqrt (ballVarEnergy 1 u_a)) ∧
          hsInner (triaxialStrainMat s₁ 1) (tidalKernelM ![0, 0, 1] ![0, 0, 1]) = -72 * s₁ ∧
          1 - ε < Real.exp (-ν * (k₀ 0 ^ 2 + k₀ 1 ^ 2) / (2 * s₁)))) := by
  refine ⟨⟨⟨?_, ?_⟩, ?_, ?_, ⟨?_, ?_⟩⟩, ?_, ⟨?_, ?_, ?_, ?_, ?_, ?_, ⟨?_, ?_⟩, ?_⟩⟩
  · -- (a1.1) Virial-gated Poynting + Gate-A ≥ 50% interior-vortical energy
    intro r f_harm u P hr hu hE hβ1 hf_nn hf_le
    have hgate := (virial_gated_poynting_bkl_cancellation_and_ckn_trace_flux.1.1.1 r u P hr hu hE).2.2.2.2.2 hβ1
    have hsr1 : virialSigmaRad r u ≤ 1 := hgate.2.1
    have hf_half : f_harm ≤ 1 / 2 := le_trans hf_le (le_trans (min_le_right _ _) (by linarith))
    exact ⟨hsr1, by linarith, hgate.2.2⟩
  · -- (a1.2) Comoving-steady Euler 100% BKL cancellation
    intro F_adv F_p E_dot W_L F_vh hbal h1 h2 h3
    rw [h1, h2, h3] at hbal; exact ⟨by linarith, by linarith⟩
  · -- (a2) Clock–harmonic coincidence
    intro r₁ E₁ E₂ hr₁ hE₁ hE₂
    dsimp only
    have hclk := clock_harmonic_coincidence_and_synchronization_dilemma.1.2.1 r₁ (r₁ / 2) E₁ E₂
      hr₁ (by positivity) hE₁ hE₂
    have hrat_eq : (r₁ / 2 / r₁) ^ 5 = (1 / 32 : ℝ) := by
      rw [show r₁ / 2 / r₁ = (1 / 2 : ℝ) by field_simp [ne_of_gt hr₁]]; norm_num
    have hmain : (r₁ / 2) ^ 2 / Real.sqrt (E₂ / (r₁ / 2)) / (r₁ ^ 2 / Real.sqrt (E₁ / r₁)) =
        Real.sqrt ((1 / 32 : ℝ) / (E₂ / E₁)) := by
      simpa [hrat_eq] using hclk.1
    have hτ1_pos : 0 < r₁ ^ 2 / Real.sqrt (E₁ / r₁) := by positivity
    refine ⟨hmain, ?_, ?_, ?_⟩
    · intro hρ; rw [hρ, div_self (by norm_num), Real.sqrt_one] at hmain
      exact (div_eq_one_iff_eq (ne_of_gt hτ1_pos)).mp hmain
    · intro hρ
      have hlt : (1 / 32 : ℝ) / (E₂ / E₁) < 1 := (div_lt_one (by linarith)).mpr hρ
      have hsq : Real.sqrt ((1 / 32 : ℝ) / (E₂ / E₁)) < 1 := by
        calc Real.sqrt ((1 / 32 : ℝ) / (E₂ / E₁)) < Real.sqrt 1 := Real.sqrt_lt_sqrt (by positivity) hlt
          _ = 1 := Real.sqrt_one
      rw [← hmain] at hsq; exact (div_lt_one hτ1_pos).mp hsq
    · intro hρ
      rw [hρ, show (1 / 32 : ℝ) / (1 / 2 : ℝ) = (1 / 4 : ℝ) ^ 2 by norm_num,
        Real.sqrt_sq (by norm_num)] at hmain
      exact (div_eq_iff (ne_of_gt hτ1_pos)).mp hmain
  · -- (a3) Exact analytical ν = 0 Euler cubic rebound
    have he := smooth_cubic_stagnation_rebound_and_radial_exchange.2.2
    have h1 := (he.2.1 1).2.2.2.2.2.2.2.1
    refine ⟨he.2.2.1, ?_, he.2.2.2.1⟩
    rw [h1]; ring
  · -- (a4.1) Universal nonlinear 3D triaxial duality
    exact nonlinear_triaxial_duality_all_beta_rdt_and_tidal_reversal.1.1
  · -- (a4.2) Universal Crow initial breakdown + triaxial tidal asymmetry reversal
    intro s₁ β_S E₀ hs₁ hβ_lo hβ_hi hE₀
    have hb := nonlinear_triaxial_duality_all_beta_rdt_and_tidal_reversal.2.1.1.2 s₁ β_S E₀
    have hc := nonlinear_triaxial_duality_all_beta_rdt_and_tidal_reversal.2.2.1.1 s₁ β_S hs₁ hβ_lo hβ_hi
    exact ⟨hb.2.2.2, hc.1, hc.2.2.2⟩
  · -- (b) Hardened GS-8 ℓ = 0, 1 Serrin pressure-surface projection invariance
    intro r C a p u hr hp hu
    dsimp only
    have hr_ne : r ≠ 0 := ne_of_gt hr
    have hpi_ne : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
    have hc_a : Continuous (fun z : Vec3 => vecDot a z) := by
      have : (fun z : Vec3 => vecDot a z) = fun z => a 0 * z 0 + a 1 * z 1 + a 2 * z 2 := by
        funext z; exact m39_vecDot_expand a z
      rw [this]; fun_prop
    have hint_a : sphereInt3D r (fun z => vecDot a z) = 0 := by
      have : (fun z : Vec3 => vecDot a z) = fun z => a 0 * z 0 + (a 1 * z 1 + a 2 * z 2) := by
        funext z; rw [m39_vecDot_expand]; ring
      rw [this, m39_sphereInt3D_add r (by fun_prop) (by fun_prop),
        m39_sphereInt3D_add r (by fun_prop) (by fun_prop),
        m39_sphereInt3D_const_mul, m39_sphereInt3D_const_mul, m39_sphereInt3D_const_mul,
        m39_sphereInt3D_coord r 0, m39_sphereInt3D_coord r 1, m39_sphereInt3D_coord r 2]
      ring
    have hint_a_mul : ∀ i : Fin 3, sphereInt3D r (fun z => vecDot a z * z i) =
        (4 * Real.pi / 3) * r ^ 4 * a i := fun i => by
      have : (fun z : Vec3 => vecDot a z * z i) =
          fun z => a 0 * (z 0 * z i) + (a 1 * (z 1 * z i) + a 2 * (z 2 * z i)) := by
        funext z; rw [m39_vecDot_expand]; ring
      rw [this, m39_sphereInt3D_add r (by fun_prop) (by fun_prop),
        m39_sphereInt3D_add r (by fun_prop) (by fun_prop),
        m39_sphereInt3D_const_mul, m39_sphereInt3D_const_mul, m39_sphereInt3D_const_mul,
        m39_sphereInt3D_coord_mul r 0 i, m39_sphereInt3D_coord_mul r 1 i, m39_sphereInt3D_coord_mul r 2 i]
      fin_cases i <;> simp <;> ring
    have hc0_shift : (1 / (4 * Real.pi * r ^ 2)) * sphereInt3D r (fun z => p z + C + vecDot a z) =
        (1 / (4 * Real.pi * r ^ 2)) * sphereInt3D r p + C := by
      rw [m39_sphereInt3D_add r (f := fun z => p z + C) (g := fun z => vecDot a z) (by fun_prop) hc_a,
        m39_sphereInt3D_add r (f := p) (g := fun _ => C) hp continuous_const, hint_a, add_zero]
      have hC : sphereInt3D r (fun _ => C) = C * (4 * Real.pi * r ^ 2) := by
        have : (fun _ : Vec3 => C) = fun _ => C * (1 : ℝ) := by funext _; ring
        rw [this, m39_sphereInt3D_const_mul, m39_sphereInt3D_one]
      rw [hC]; field_simp [hr_ne, hpi_ne]
    have hg1_shift : ∀ i : Fin 3,
        (3 / (4 * Real.pi * r ^ 4)) * sphereInt3D r (fun z => (p z + C + vecDot a z) * z i) =
        (3 / (4 * Real.pi * r ^ 4)) * sphereInt3D r (fun z => p z * z i) + a i := fun i => by
      have hsplit : (fun z : Vec3 => (p z + C + vecDot a z) * z i) =
          fun z => (p z * z i + C * z i) + vecDot a z * z i := by funext z; ring
      rw [hsplit,
        m39_sphereInt3D_add r (f := fun z => p z * z i + C * z i) (g := fun z => vecDot a z * z i)
          (by fun_prop) (hc_a.mul (continuous_apply i)),
        m39_sphereInt3D_add r (f := fun z => p z * z i) (g := fun z => C * z i)
          (hp.mul (continuous_apply i)) (by fun_prop),
        m39_sphereInt3D_const_mul, m39_sphereInt3D_coord r i, mul_zero, add_zero, hint_a_mul i]
      field_simp [hr_ne, hpi_ne]
    set c0 := (1 / (4 * Real.pi * r ^ 2)) * sphereInt3D r p
    set g1 : Vec3 := fun i => (3 / (4 * Real.pi * r ^ 4)) * sphereInt3D r (fun z => p z * z i)
    have hc_g1 : Continuous (fun z : Vec3 => vecDot g1 z) := by
      have : (fun z : Vec3 => vecDot g1 z) = fun z => g1 0 * z 0 + g1 1 * z 1 + g1 2 * z 2 := by
        funext z; exact m39_vecDot_expand g1 z
      rw [this]; fun_prop
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro y
      unfold sphereSerrinProjPress; dsimp only
      rw [hc0_shift]
      have hdot : vecDot (fun i => (3 / (4 * Real.pi * r ^ 4)) * sphereInt3D r (fun z => (p z + C + vecDot a z) * z i)) y =
          vecDot g1 y + vecDot a y := by
        rw [m39_vecDot_expand, m39_vecDot_expand, m39_vecDot_expand]
        rw [hg1_shift 0, hg1_shift 1, hg1_shift 2]
        dsimp only [g1]; ring
      rw [hdot]; dsimp [c0, g1]; ring
    · have hsub : sphereSerrinProjPress r p =
          fun y => (p y + (-c0)) + (-1 : ℝ) * vecDot g1 y := by
        funext y; unfold sphereSerrinProjPress; dsimp only [c0, g1]; ring
      rw [hsub,
        m39_sphereInt3D_add r (f := fun y => p y + (-c0)) (g := fun y => (-1 : ℝ) * vecDot g1 y)
          (by fun_prop) (continuous_const.mul hc_g1),
        m39_sphereInt3D_add r (f := p) (g := fun _ => -c0) hp continuous_const, m39_sphereInt3D_const_mul]
      have hgd : sphereInt3D r (fun y => vecDot g1 y) = 0 := by
        have : (fun z : Vec3 => vecDot g1 z) = fun z => g1 0 * z 0 + (g1 1 * z 1 + g1 2 * z 2) := by
          funext z; rw [m39_vecDot_expand]; ring
        rw [this, m39_sphereInt3D_add r (by fun_prop) (by fun_prop),
          m39_sphereInt3D_add r (by fun_prop) (by fun_prop),
          m39_sphereInt3D_const_mul, m39_sphereInt3D_const_mul, m39_sphereInt3D_const_mul,
          m39_sphereInt3D_coord r 0, m39_sphereInt3D_coord r 1, m39_sphereInt3D_coord r 2]
        ring
      have hcm : sphereInt3D r (fun _ => -c0) = -c0 * (4 * Real.pi * r ^ 2) := by
        have : (fun _ : Vec3 => -c0) = fun _ => (-c0) * (1 : ℝ) := by funext _; ring
        rw [this, m39_sphereInt3D_const_mul, m39_sphereInt3D_one]
      rw [hgd, hcm]; dsimp [c0]; field_simp [hr_ne, hpi_ne]; ring
    · intro i
      have hsub : (fun y => sphereSerrinProjPress r p y * y i) =
          fun y => (p y * y i + (-c0) * y i) + (-1 : ℝ) * (vecDot g1 y * y i) := by
        funext y; unfold sphereSerrinProjPress; dsimp only [c0, g1]; ring
      rw [hsub,
        m39_sphereInt3D_add r (f := fun y => p y * y i + (-c0) * y i)
          (g := fun y => (-1 : ℝ) * (vecDot g1 y * y i)) (by fun_prop)
          (continuous_const.mul (hc_g1.mul (continuous_apply i))),
        m39_sphereInt3D_add r (f := fun y => p y * y i) (g := fun y => (-c0) * y i)
          (hp.mul (continuous_apply i)) (by fun_prop),
        m39_sphereInt3D_const_mul, m39_sphereInt3D_const_mul, m39_sphereInt3D_coord r i]
      have hgm : sphereInt3D r (fun y => vecDot g1 y * y i) = (4 * Real.pi / 3) * r ^ 4 * g1 i := by
        have : (fun z : Vec3 => vecDot g1 z * z i) =
            fun z => g1 0 * (z 0 * z i) + (g1 1 * (z 1 * z i) + g1 2 * (z 2 * z i)) := by
          funext z; rw [m39_vecDot_expand]; ring
        rw [this, m39_sphereInt3D_add r (by fun_prop) (by fun_prop),
          m39_sphereInt3D_add r (by fun_prop) (by fun_prop),
          m39_sphereInt3D_const_mul, m39_sphereInt3D_const_mul, m39_sphereInt3D_const_mul,
          m39_sphereInt3D_coord_mul r 0 i, m39_sphereInt3D_coord_mul r 1 i, m39_sphereInt3D_coord_mul r 2 i]
        fin_cases i <;> simp <;> ring
      rw [hgm]; dsimp [g1]; field_simp [hr_ne, hpi_ne]; ring
    · intro h0 h1
      set w : Vec3 → Vec3 := fun y => u y - ballMeanVel r u
      have hcomov_eq : ∀ q : Vec3 → ℝ,
          sphereComovPoyntingFlux r q u = -sphereInt3D r (fun y => q y * vecDot (w y) (r⁻¹ • y)) := fun q => by
        unfold sphereComovPoyntingFlux spherePoyntingFlux sphereInt3D
        congr 1
        apply intervalIntegral.integral_congr; intro μ _
        apply intervalIntegral.integral_congr; intro φ _
        have hunit : r⁻¹ • sphPoint r μ φ = sphUnitVec μ φ := by
          ext j; fin_cases j <;> (simp [sphPoint, sphUnitVec]; field_simp [hr_ne])
        dsimp only [w]; rw [hunit]
      have hwn_cont : Continuous (fun y : Vec3 => vecDot (w y) (r⁻¹ • y)) := by
        have : (fun y : Vec3 => vecDot (w y) (r⁻¹ • y)) =
            fun y => (u y 0 - ballMeanVel r u 0) * (r⁻¹ * y 0) +
              (u y 1 - ballMeanVel r u 1) * (r⁻¹ * y 1) +
              (u y 2 - ballMeanVel r u 2) * (r⁻¹ * y 2) := by
          funext y; simp [w, m39_vecDot_expand, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
        rw [this]
        have hc0 := (continuous_apply 0).comp hu
        have hc1 := (continuous_apply 1).comp hu
        have hc2 := (continuous_apply 2).comp hu
        fun_prop
      rw [hcomov_eq (sphereSerrinProjPress r p), hcomov_eq p]
      congr 1
      have hsplit : (fun y => sphereSerrinProjPress r p y * vecDot (w y) (r⁻¹ • y)) =
          fun y => (p y * vecDot (w y) (r⁻¹ • y) + (-c0) * vecDot (w y) (r⁻¹ • y)) +
            ((-g1 0) * (y 0 * vecDot (w y) (r⁻¹ • y)) +
              ((-g1 1) * (y 1 * vecDot (w y) (r⁻¹ • y)) +
                (-g1 2) * (y 2 * vecDot (w y) (r⁻¹ • y)))) := by
        funext y; unfold sphereSerrinProjPress; dsimp only [c0, g1]; rw [m39_vecDot_expand]; ring
      rw [hsplit,
        m39_sphereInt3D_add r
          (f := fun y => p y * vecDot (w y) (r⁻¹ • y) + (-c0) * vecDot (w y) (r⁻¹ • y))
          (g := fun y => (-g1 0) * (y 0 * vecDot (w y) (r⁻¹ • y)) +
            ((-g1 1) * (y 1 * vecDot (w y) (r⁻¹ • y)) + (-g1 2) * (y 2 * vecDot (w y) (r⁻¹ • y))))
          (by fun_prop) (by fun_prop),
        m39_sphereInt3D_add r
          (f := fun y => p y * vecDot (w y) (r⁻¹ • y)) (g := fun y => (-c0) * vecDot (w y) (r⁻¹ • y))
          (by fun_prop) (by fun_prop),
        m39_sphereInt3D_add r
          (f := fun y => (-g1 0) * (y 0 * vecDot (w y) (r⁻¹ • y)))
          (g := fun y => (-g1 1) * (y 1 * vecDot (w y) (r⁻¹ • y)) + (-g1 2) * (y 2 * vecDot (w y) (r⁻¹ • y)))
          (by fun_prop) (by fun_prop),
        m39_sphereInt3D_add r
          (f := fun y => (-g1 1) * (y 1 * vecDot (w y) (r⁻¹ • y)))
          (g := fun y => (-g1 2) * (y 2 * vecDot (w y) (r⁻¹ • y)))
          (by fun_prop) (by fun_prop),
        m39_sphereInt3D_const_mul, m39_sphereInt3D_const_mul,
        m39_sphereInt3D_const_mul, m39_sphereInt3D_const_mul,
        h0, h1 0, h1 1, h1 2]
      ring
  · -- (c1) CE #13a
    intro M hM
    obtain ⟨m, c, hm, _, _, hβ, hσ, _, hF⟩ := virial_gated_poynting_bkl_cancellation_and_ckn_trace_flux.2.1.1 M hM
    exact ⟨m, c, hm, hβ, hσ, hF⟩
  · -- (c2) CE #13b
    intro M hM
    obtain ⟨m, hm, _, _, _, hF, _, _⟩ := virial_gated_poynting_bkl_cancellation_and_ckn_trace_flux.2.1.2 M hM
    exact ⟨m, hm, hF⟩
  · -- (c3) CE #14a
    intro E₁ ρ₀ a hE₁ hρ₀ hρ_half ha
    have h := clock_harmonic_coincidence_and_synchronization_dilemma.2.2.1 E₁ ρ₀ a hE₁ hρ₀ hρ_half ha
    exact ⟨h.1, h.2.2.2.1⟩
  · -- (c4) CE #15
    exact smooth_cubic_stagnation_rebound_and_radial_exchange.1.1
  · -- (c5) CE #16
    intro s₁ β_S hs₁ hβ_pos hβ_le1
    have h := nonlinear_triaxial_duality_all_beta_rdt_and_tidal_reversal.2.1.2.2.2 s₁ β_S hs₁ hβ_pos hβ_le1
    obtain ⟨T, hT, hflip⟩ := h.2.2.2.2.2.2.2
    exact ⟨h.2.2.2.2.2.2.1, ⟨T, hT, fun t ht => (hflip t ht).2⟩⟩
  · -- (c6) CE #17
    intro s₁ ν k₀ hs₁ hν hk2
    exact ((nonlinear_triaxial_duality_all_beta_rdt_and_tidal_reversal.2.2.2.2 s₁ ν k₀ hs₁ hν).2 hk2).2.2.1
  · -- (c7a) CE #18a
    intro M hM
    obtain ⟨A, hA, _, hFpos, _, hrat, _⟩ :=
      virial_gated_poynting_bkl_cancellation_and_ckn_trace_flux.2.2.2.2.2.1 M hM
    exact ⟨A, hA, hFpos, hrat⟩
  · -- (c7b) CE #18b
    intro M hM
    obtain ⟨c, hc, _, _, _, hβ, _, hFp, hrat⟩ :=
      virial_gated_poynting_bkl_cancellation_and_ckn_trace_flux.2.2.2.2.2.2 M hM
    exact ⟨c, hc, hβ, hFp, hrat⟩
  · -- (c8) Simultaneous Clay Option A / Option B Open-Window Witness
    intro s₁ R_target M ε hs₁ hRt hM hε hε1
    obtain ⟨m, c, hm, _, _, hβ, _, _, hF⟩ := virial_gated_poynting_bkl_cancellation_and_ckn_trace_flux.2.1.1 M hM
    set ν : ℝ := min 1 (s₁ * (-Real.log (1 - ε)))
    have h1mε_pos : 0 < 1 - ε := by linarith
    have hlog_neg : Real.log (1 - ε) < 0 := Real.log_neg h1mε_pos (by linarith)
    have hν_pos : 0 < ν := lt_min zero_lt_one (mul_pos hs₁ (neg_pos.mpr hlog_neg))
    set A_var : ℝ := ((R_target + 1) * ν) ^ 2
    refine ⟨ν, A_var, c, m, ![1, 0, 0], hν_pos, by positivity, hm, rfl, rfl, rfl, ?_, hβ, hF, ?_, ?_⟩
    · have hsq : Real.sqrt A_var = (R_target + 1) * ν :=
        Real.sqrt_sq (mul_nonneg (by linarith) (le_of_lt hν_pos))
      rw [hsq, mul_div_cancel_right₀ _ (ne_of_gt hν_pos)]; linarith
    · have hc := (nonlinear_triaxial_duality_all_beta_rdt_and_tidal_reversal.2.2.1.1 s₁ 1 hs₁
        (by norm_num) le_rfl).2.2.1
      linarith
    · simp only [Matrix.cons_val_zero, Matrix.cons_val_one]
      have harg : Real.log (1 - ε) < -ν * (1 ^ 2 + 0 ^ 2) / (2 * s₁) := by
        have hν_le : ν ≤ s₁ * (-Real.log (1 - ε)) := min_le_right _ _
        have hdiv : ν / (2 * s₁) ≤ (-Real.log (1 - ε)) / 2 := by
          rw [div_le_div_iff₀ (by positivity) (by norm_num)]; linarith
        have : -ν * (1 ^ 2 + 0 ^ 2) / (2 * s₁) = -(ν / (2 * s₁)) := by ring
        rw [this]; linarith
      calc 1 - ε = Real.exp (Real.log (1 - ε)) := (Real.exp_log h1mε_pos).symm
        _ < Real.exp (-ν * (1 ^ 2 + 0 ^ 2) / (2 * s₁)) := Real.exp_lt_exp.mpr harg

end

end F02NavierStokes.InviscidVirialTriaxialAndReboundBarriers
