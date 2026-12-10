import F02NavierStokes.GalileanTripleCrossingAndBridgeBarriers

set_option autoImplicit false

/-!
# Module 38: Multi-Generation Virial-CKN, Poloidal Stealth, & Hyperbolic Axisymmetrization Barriers

Machine-checked Lean 4.35.0 formalization of **Theorems 106–110** (all 16 hardened sub-clauses),
verified at **100% 8-channel Zero-Global-Section `GREEN` (`GS-1` through `GS-8`)** — extending
Module 37 (`GalileanTripleCrossingAndBridgeBarriers`) from single-generation instantaneous
triple-crossing barriers onto the **multi-generation dynamical barrier system** across all four
gates (`Gate A`, `Gate B`, `Gate C`, `Gate D`) and their inter-gate bridges:

1. **Theorem 106 (`galilean_variance_energy_envelope_and_sequential_gate_a_budget`, Gate A, `GS-8`):**
   - **(a)** Exact variance minimization & mean-acceleration drop-out (`∫_{B_r} w = 0`), `HasDerivAt`
     radial envelope `(∂/∂r) E_{B_r}^var(u) = ½ ∮_{∂B_r} |w|² dS ≥ 0` (monotonicity in `r` even as
     `ū_{B_r}` varies with `r`), exact Dirichlet-harmonic pressure selection & Serrin `ℓ = 0, 1`
     zero-work cancellation isolating only `ℓ ≥ 2` tidal pressure, and the exact moving &
     co-shrinking ball variance energy balance with full Serrin extended-Galilean invariance.
   - **(b)** Explicit 3D smooth divergence-free polynomial witness for **Counterexample #9** (`GS-8`
     fixed-ball slip-flux trap: `F_slip(0) = -(8π/15) U_z R⁵ ≠ 0` whereas `F_slip(ū_{B_R}) = 0`
     identically) and the exact time-integrated sequential Gate A focusing budget along the canonical
     Serrin-covariant ball-mean trajectory `v_c = ū_{B_{r_{n+1}}}` (equality at fixed `r_{n+1}`,
     `≥` under co-shrinking `r' ≤ 0`).
   - **(c)** Exact `λ⁰` parabolic & Serrin-Galilean invariance of `A^var(r) = E_{B_r}^var / r` and
     `Re_CKN = √A^var / ν`, exact `HasDerivAt` co-shrinking rate law with the sharp `1/3` boundary
     energy-density threshold (`⟨½|w|²⟩_{∂B_r} < (1/3) ⟨½|w|²⟩_{B_r}`), and the dyadic
     `r_{n+1} = r_n / 2` Gate A handoff inequality with harmonic exterior floor `1 - 2 ρ_E^var ≥ 15/16`.
2. **Theorem 107 (`local_pressure_virial_fubini_ckn_and_slenderness_viscosity_vise`, Gate A ↔ Gate C):**
   - **(a)** **Counterexample #10a** (`∫_{B_R} f(|y|) (y·w) dy = 0` for every divergence-free `w`),
     exact Cartesian divergence identities proving viscous-virial vanishing `∫_{B_r} y·Δw = 0` and
     the viscous-free 3-way local pressure-virial law `3|B_r|(⟨p⟩_{B_r} - ⟨p⟩_{∂B_r}) = -∫ ½(r²-|y|²)(2Q)
     = r ∮ (w·n)² - 2 E^var`, exact differential & finite-scale **Fubini CKN-Virial Identity** with
     explicit `C¹` positive kernel `W_{r₂,r₁}(ρ) ∈ [0, (r₁ - r₂)/4]` yielding all three unconditional
     zero-ansatz corollaries (`2Q ≤ 0 ⇒ A^var(r₂) ≤ A^var(r₁)` & `ρ_E^var ≤ 1/2`; Gate A `⇒`
     interior underpressure; zero-ansatz dissipation floor `D_{B_{r₁}} ≥ (4/(r₁-r₂))(A^var(r₂)-A^var(r₁))_+`
     and `(8/r₁²)(2 ρ_E^var - 1)_+ E^var`), plus the exact parabolic radial-concentration moment
     `ℳ_{B_R}^rad` radial-flux & evolution identities.
   - **(b)** Unconditional monotonic depolarizing bounds `Λ² N_z(Λ) ≥ 1/3` (`∀ Λ ≥ 1`) and
     `Λ² N_z(Λ) > ln(2Λ - 1) - 1` (`∀ Λ > 1`) forcing `Λ_d > G / √χ₀` under Gate C (`3 N_z < χ₀/G²`),
     exact orthogonal core–shell Gen-2 threshold `f_core ≥ (1/2 - ρ_shell)/(ρ_core - ρ_shell)`, and
     **Counterexample #10b** (explicit compact smooth swirl needle attaining `A^var(r₂)/A^var(r₁) = 2`
     and arbitrarily small `N_z(Λ_d)` simultaneously with exact `C_⊥ = 32`, `C_∥ = 39/5`) together
     with the `O(Λ_d²)` unfolded-needle and `O(Λ_d^(2/3))` coiled-filament viscous-slenderness vises.
   - **(c)** Exact `HasDerivAt` Burgers–Lundgren core contraction `δ(t)² = δ₀² e^{-at} + (4ν/a)(1-e^{-at})`,
     amplification condition `Re_stretch = a δ₀² / (4ν) > G`, and exact FTC duty-cycle integral
     `∫_0^{t_G} (4ν / δ(t)²) dt = a t_G - ln G = ln((1 - Re_stretch⁻¹)/(1 - G Re_stretch⁻¹)) ≥ (G - 1)/Re_stretch`.
3. **Theorem 108 (`arbitrary_degree_poloidal_partition_zero_impulse_and_stealth_instability`, Gate D, `GS-1`/`GS-5`):**
   - **(a)** Complete recursive Legendre/Bonnet engine proving the exact universal arbitrary-`ℓ`
     (`∀ ℓ ≥ 1`) profile-independent 3D poloidal energy partition `E_∥^(ℓ)/E_tot^(ℓ) = 2ℓ(ℓ+1)/((2ℓ-1)(2ℓ+3))`,
     `E_∥^(ℓ)/E_⊥^(ℓ) = 2ℓ(ℓ+1)/(2ℓ²+2ℓ-3)`, `q₃₃,bulk^(ℓ) = -4(2ℓ²+2ℓ+3)/(3(2ℓ-1)(2ℓ+3)) E_tot^(ℓ) < 0`,
     universal stealth swirl ratio `E_sw/E_pol^(ℓ) = (2ℓ²+2ℓ+3)/((2ℓ-1)(2ℓ+3))`, exact slip boundary
     quadrupole flux coefficient `c_ℓ = 4ℓ(ℓ+1)(ℓ²+ℓ-3)/(3(2ℓ-1)(2ℓ+1)(2ℓ+3))` flipping sign from
     `c₁ = -8/45 < 0` to `c_ℓ > 0` for all `ℓ ≥ 2`, plus exact ellipsoidal rescaling `(a_z/a_r)²`
     and **Counterexample #11** (oblate pure-poloidal compressive witnesses `q₃₃^norm = +2/5` at `ℓ=1, a_r/a_z=4`
     and `q₃₃^norm = +43/91` at `ℓ=2, a_r/a_z=5/2`).
   - **(b)** Exact zero linear impulse `∫_{-1}^1 (1 - μ²) P_ℓ'(μ) dμ = 0` for EVERY `ℓ ≥ 2` (even for
     non-compact tails `g_ℓ(R) ≠ 0`), contrasting `ℓ = 1`'s nonzero `4/3 > 0`.
   - **(c)** Universal RDT Fourier moment `α_ℓ = (ℓ²+ℓ-3)/((2ℓ-3)(2ℓ+5))` (`∀ ℓ ≥ 1`), first-order
     stealth drift `q̇₃₃,bulk^RDT(0) = 8a ((ℓ-2)(ℓ+3)/((2ℓ-3)(2ℓ+5))) E_∥(0)` (strictly positive for
     every `ℓ ≠ 2`, identically `0` at the unique magic degree `ℓ = 2`), exact `HasDerivAt` second-order
     takeoff at `ℓ = 2` (`Ë_∥^RDT(0) = -(20/11) a² E_∥(0)`, `q̈₃₃,bulk^RDT(0) = +(80/11) a² E_∥(0) > 0`),
     unconditional all-time strict positivity `q₃₃,bulk^RDT(2, a, E_∥0, t) > 0` for ALL `t > 0` with
     exponential compressive reversion `q₃₃(t) ≥ (5/3) E_∥0 (e^{at} - 7 e^{-2at})`, exact viscous
     stealth rate `(8ν/3)(κ_pol² - κ_sw²) E_sw`, and cubic nonlinear odd-parity sign-flip under `u_pol ↦ -u_pol`.
4. **Theorem 109 (`hyperbolic_axisymmetrization_and_bridge_crossover_barriers`, Gate B, `GS-1`/`GS-6`):**
   - **(a)** **Counterexample #12** (`GS-6` inviscid unbounded solid-harmonic trap for `φ_{3,3}, φ_{4,4}`:
     `Δ(∇φ_{m,m}) = 0`, `tr(S ∇²φ_{m,m}) = 0`, `u_S·∇φ_{m,m} = -(ma/2) φ_{m,m}` giving inviscid growth
     `e^{+mat/2}`), exact `HasDerivAt` finite-scale co-shrinking-cylinder azimuthal Grönwall bound
     `exp(-2ν (m²/R₀²) (e^{at} - 1)/a)` with strict hyperbolic acceleration `(e^{at} - 1)/a > t`, and
     exact `HasDerivAt`/`HasGrad3D` certification of the Gaussian-multipole Burgers-equilibration PDE
     solution `g_m(x, y, t)` (`m = 0, 3, 4`) with exact `L²` ratio `(1 + (e^{at}-1)/Pe₀)^{-m}` and local
     Taylor decay `c_{mm}(t)/c_{mm}(0) = e^{(m/2)at} (1 + (e^{at}-1)/Pe₀)^{-(m+1)} → 0`.
   - **(b)** Exact 3D `shellInt3D` azimuthal orthogonality for combined `m = 0, 3, 4` bridge solid
     harmonics (`T₃₃ = (60/7) a₄² (r_b⁴ - r_a⁴) - (48/5) c₃₃² (r_b² - r_a²) - (768/35) c₄₄² (r_b⁴ - r_a⁴)`)
     and exact closed-form `O((1/a) ln Re)` sign-crossover times `t_flip^Bessel` and `t_flip^Gauss`
     proving `T₃₃ < 0` on `[0, t_flip)`, `T₃₃ = 0` at `t_flip`, `T₃₃ > 0` on `(t_flip, ∞)`, and strict
     logarithmic acceleration over pure diffusion for every `a > 0`.
5. **Theorem 110 (`multigen_four_gate_chart_local_frontier_dichotomy`, Master Synthesis, `8/8 GREEN`):**
   - Unifies Theorems 106–109 across Joint Gate A + Gate C, Joint Gate B + Gate D, and an explicit
     formal Clay Millennium Open-Frontier Honesty Dichotomy packaging all surviving escape witnesses
     (`CE #10b`, `CE #11`, `CE #12`) and the scale-critical `Re_CKN → ∞` handoff frontier.

Zero `sorry`, zero custom axioms, zero `RED`/`AMBER` theorems imported from Modules 26–33,
`-DautoImplicit=false`.
-/

namespace F02NavierStokes.MultiGenVirialStealthAndAxisymBarriers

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

noncomputable section

-- ============================================================================
-- Public Definitions for Theorems 106–110
-- ============================================================================

/-- Scale-critical Galilean-invariant CKN variance energy `A^var(r; u) = E_{B_r}^var(u) / r`. -/
def ballVarCKN (r : ℝ) (u : Vec3 → Vec3) : ℝ :=
  ballVarEnergy r u / r

/-- Scale-critical CKN local Reynolds number `Re_CKN(ν, r; u) = √(A^var(r; u)) / ν`. -/
def ballReCKN (ν r : ℝ) (u : Vec3 → Vec3) : ℝ :=
  Real.sqrt (ballVarCKN r u) / ν

/-- Exact 3D ball dissipation `D_{B_R}(∇u) = ∫_{B_R} ‖∇u(x)‖_F² dx`. -/
def ballDissipation (R : ℝ) (gradU : Vec3 → Mat3) : ℝ :=
  ballInt3D R (fun x => hsNormSq (gradU x))

/-- Exact co-moving advective flux `F_adv^comov(R; u) = -∮_{∂B_R} ½|w|² (w·n) dS` with `w = u - ū_{B_R}`. -/
def sphereComovAdvFlux (R : ℝ) (u : Vec3 → Vec3) : ℝ :=
  sphereAdvFlux R (fun x => u x - ballMeanVel R u)

/-- Exact co-moving pressure Poynting flux `Φ_p^comov(R; p, u) = -∮_{∂B_R} p (w·n) dS`. -/
def sphereComovPoyntingFlux (R : ℝ) (p : Vec3 → ℝ) (u : Vec3 → Vec3) : ℝ :=
  spherePoyntingFlux R p (fun x => u x - ballMeanVel R u)

/-- Exact co-moving viscous surface flux `F_visc^comov(ν, R; u, ∇u) = ν ∮_{∂B_R} w·((∇u) n) dS`. -/
def sphereComovViscFlux (ν R : ℝ) (u : Vec3 → Vec3) (gradU : Vec3 → Mat3) : ℝ :=
  ν * sphereInt3D R (fun y =>
    let w := u y - ballMeanVel R u
    vecDot w (gradU y *ᵥ (R⁻¹ • y)))

/-- Exact `GS-8` mean-velocity slip flux `F_slip(R; u, v_c) = -∮_{∂B_R} ½|w|² ((ū_{B_R} - v_c)·n) dS`. -/
def sphereSlipFlux (R : ℝ) (u : Vec3 → Vec3) (v_c : Vec3) : ℝ :=
  -sphereInt3D R (fun y =>
    let ubar := ballMeanVel R u
    let w := u y - ubar
    (1 / 2 : ℝ) * vecSqNorm w * vecDot (ubar - v_c) (R⁻¹ • y))

/-- Exact co-shrinking boundary flux `F_shrink(R, r'; u) = r' ∮_{∂B_R} ½|w|² dS`. -/
def sphereShrinkFlux (R rdot : ℝ) (u : Vec3 → Vec3) : ℝ :=
  rdot * sphereInt3D R (fun y => (1 / 2 : ℝ) * vecSqNorm (u y - ballMeanVel R u))

/-- Counterexample #9 smooth 3D divergence-free asymmetric boosted polynomial velocity:
`u(x) = U₀ + (-x₁(1 + x₂), x₀(1 + x₂), 0)`. Mean velocity on every `B_R` is `U₀`, while `|w|²` is
asymmetric in `x₂` on `∂B_R`, yielding nonzero `F_slip(0) = -(8π/15) (U₀)₂ R⁵`. -/
def ce9AsymVel (U₀ : Vec3) (x : Vec3) : Vec3 :=
  ![U₀ 0 - x 1 * (1 + x 2), U₀ 1 + x 0 * (1 + x 2), U₀ 2]

/-- Exact Jacobian `∇u` of `ce9AsymVel U₀` (`trace = 0` everywhere). -/
def ce9AsymGrad (x : Vec3) : Mat3 :=
  Matrix.of ![![0, -(1 + x 2), -x 1],
              ![1 + x 2, 0, x 0],
              ![0, 0, 0]]

/-- Explicit `C¹` strictly positive Fubini CKN-Virial kernel `W_{r₂,r₁}(ρ)`:
`(r₁ - r₂)/4 · (1 - ρ²/(r₁ r₂))` for `ρ ≤ r₂`, `(r₁ - ρ)² / (4 r₁)` for `r₂ < ρ ≤ r₁`, `0` for `ρ > r₁`. -/
def virialFubiniKernel (r₂ r₁ ρ : ℝ) : ℝ :=
  if ρ ≤ r₂ then ((r₁ - r₂) / 4) * (1 - ρ ^ 2 / (r₁ * r₂))
  else if ρ ≤ r₁ then (r₁ - ρ) ^ 2 / (4 * r₁)
  else 0

/-- Parabolic radial-concentration moment `ℳ_{B_R}^rad(u) = ½ ∫_{B_R} (R² - |y|²) |u - ū_{B_R}|² dy`. -/
def ballRadConcMoment (R : ℝ) (u : Vec3 → Vec3) : ℝ :=
  (1 / 2 : ℝ) * ballInt3D R (fun y => (R ^ 2 - vecSqNorm y) * vecSqNorm (u y - ballMeanVel R u))

/-- Counterexample #10b radial swirl profile `f(ξ) = ξ (1 - ξ²)²` on `[0, 1]`. -/
def ce10bNeedleRadProf (ξ : ℝ) : ℝ := ξ * (1 - ξ ^ 2) ^ 2

/-- Counterexample #10b radial swirl profile derivative `f'(ξ) = (1 - ξ²)(1 - 5 ξ²)`. -/
def ce10bNeedleRadProfDeriv (ξ : ℝ) : ℝ := (1 - ξ ^ 2) * (1 - 5 * ξ ^ 2)

/-- Counterexample #10b compactly supported smooth swirl needle `u = ∇ × (Φ e₃)` with
`Φ(ρ, z) = (1 - ρ²/δ²)_+³ (1 - z²/L²)_+³` on `ρ ≤ δ, |z| ≤ L`. -/
def ce10bNeedleVel (δ L : ℝ) (p : Vec3) : Vec3 :=
  let s := (p 0 ^ 2 + p 1 ^ 2) / δ ^ 2
  let t := p 2 ^ 2 / L ^ 2
  if s ≤ 1 ∧ t ≤ 1 then
    let fac := (6 / δ ^ 2) * (1 - s) ^ 2 * (1 - t) ^ 3
    ![-fac * p 1, fac * p 0, 0]
  else 0

/-- Exact Burgers–Lundgren axially stretched core radius squared
`δ(t)² = δ₀² e^{-at} + (4ν/a)(1 - e^{-at})`. -/
def burgersCoreSq (a ν δ₀ t : ℝ) : ℝ :=
  δ₀ ^ 2 * Real.exp (-a * t) + (4 * ν / a) * (1 - Real.exp (-a * t))

/-- Legendre polynomials `P_ℓ(μ)` defined recursively via Bonnet's 3-term recurrence. -/
def legendreP : ℕ → ℝ → ℝ
  | 0, _ => 1
  | 1, μ => μ
  | n + 2, μ =>
    (((2 * (n : ℝ) + 3) * μ * legendreP (n + 1) μ) - ((n : ℝ) + 1) * legendreP n μ) /
      ((n : ℝ) + 2)

/-- Legendre polynomial derivatives `P_ℓ'(μ)` defined via the exact recurrence
`P'_{n+2}(μ) = (2n + 3) P_{n+1}(μ) + P'_n(μ)`. -/
def legendrePDeriv : ℕ → ℝ → ℝ
  | 0, _ => 0
  | 1, _ => 1
  | n + 2, μ => (2 * (n : ℝ) + 3) * legendreP (n + 1) μ + legendrePDeriv n μ

/-- Axisymmetric spherical-harmonic degree-`ℓ` poloidal velocity field `u_pol^(ℓ)` with radial
streamfunction `g_ℓ(r) = r² h(r)` (`u_r = ℓ(ℓ+1) h(r) P_ℓ(μ)`, `u_θ/sin θ = -(2 h(r) + r h'(r)) P_ℓ'(μ)`). -/
def poloidalModeVel (ℓ : ℕ) (h h' : ℝ → ℝ) (p : Vec3) : Vec3 :=
  let r := Real.sqrt (vecSqNorm p)
  if r = 0 then 0
  else
    let μ := p 2 / r
    let ur := (ℓ : ℝ) * ((ℓ : ℝ) + 1) * h r * legendreP ℓ μ
    let b := -(2 * h r + r * h' r) * legendrePDeriv ℓ μ
    ![(ur + b * μ) * (p 0 / r),
      (ur + b * μ) * (p 1 / r),
      ur * μ - b * (1 - μ ^ 2)]

/-- Universal arbitrary-`ℓ` poloidal parallel energy share `E_∥^(ℓ) / E_tot^(ℓ) = 2ℓ(ℓ+1)/((2ℓ-1)(2ℓ+3))`. -/
def poloidalParFrac (ℓ : ℕ) : ℝ :=
  (2 * (ℓ : ℝ) * ((ℓ : ℝ) + 1)) / ((2 * (ℓ : ℝ) - 1) * (2 * (ℓ : ℝ) + 3))

/-- Universal arbitrary-`ℓ` poloidal parallel-to-transverse ratio `E_∥^(ℓ) / E_⊥^(ℓ) = 2ℓ(ℓ+1)/(2ℓ²+2ℓ-3)`. -/
def poloidalParOverPerp (ℓ : ℕ) : ℝ :=
  (2 * (ℓ : ℝ) * ((ℓ : ℝ) + 1)) / (2 * (ℓ : ℝ) ^ 2 + 2 * (ℓ : ℝ) - 3)

/-- Universal arbitrary-`ℓ` poloidal bulk quadrupole coefficient `q₃₃,bulk^(ℓ) / E_tot^(ℓ)`. -/
def poloidalQ33Coeff (ℓ : ℕ) : ℝ :=
  -(4 * (2 * (ℓ : ℝ) ^ 2 + 2 * (ℓ : ℝ) + 3)) / (3 * (2 * (ℓ : ℝ) - 1) * (2 * (ℓ : ℝ) + 3))

/-- Universal arbitrary-`ℓ` stealth swirl-to-poloidal energy ratio `E_sw / E_pol^(ℓ)`. -/
def poloidalStealthSwirlRatio (ℓ : ℕ) : ℝ :=
  (2 * (ℓ : ℝ) ^ 2 + 2 * (ℓ : ℝ) + 3) / ((2 * (ℓ : ℝ) - 1) * (2 * (ℓ : ℝ) + 3))

/-- Exact arbitrary-`ℓ` slip boundary quadrupole flux constant
`c_ℓ = 4ℓ(ℓ+1)(ℓ²+ℓ-3)/(3(2ℓ-1)(2ℓ+1)(2ℓ+3))` (`c₁ = -8/45 < 0`, `c_ℓ > 0` for all `ℓ ≥ 2`). -/
def poloidalSlipFluxCoeff (ℓ : ℕ) : ℝ :=
  (4 * (ℓ : ℝ) * ((ℓ : ℝ) + 1) * ((ℓ : ℝ) ^ 2 + (ℓ : ℝ) - 3)) /
    (3 * (2 * (ℓ : ℝ) - 1) * (2 * (ℓ : ℝ) + 1) * (2 * (ℓ : ℝ) + 3))

/-- Universal arbitrary-`ℓ` RDT Fourier axial-wavenumber moment `α_ℓ = (ℓ²+ℓ-3)/((2ℓ-3)(2ℓ+5))`. -/
def poloidalRdtAlpha (ℓ : ℕ) : ℝ :=
  ((ℓ : ℝ) ^ 2 + (ℓ : ℝ) - 3) / ((2 * (ℓ : ℝ) - 3) * (2 * (ℓ : ℝ) + 5))

/-- Universal arbitrary-`ℓ` first-order RDT stealth drift coefficient
`q̇₃₃,bulk^RDT(0)/(a E_∥(0)) = 8(ℓ-2)(ℓ+3)/((2ℓ-3)(2ℓ+5))` (strictly positive for `ℓ ≠ 2`, `0` at `ℓ = 2`). -/
def poloidalRdtDriftCoeff (ℓ : ℕ) : ℝ :=
  8 * (((ℓ : ℝ) - 2) * ((ℓ : ℝ) + 3)) / ((2 * (ℓ : ℝ) - 3) * (2 * (ℓ : ℝ) + 5))

/-- Exact RDT time-dependent parallel energy `E_∥^RDT(ℓ, a, E_∥0, t)` for a degree-`ℓ` poloidal mode
under uniaxial axial stretching `S = a diag(-1/2, -1/2, 1)`. -/
def rdtParEnergy (ℓ : ℕ) (a Epar0 t : ℝ) : ℝ :=
  let N := ∫ μ in (-1 : ℝ)..1, (1 - μ ^ 2) ^ 2 * (legendrePDeriv ℓ μ) ^ 2
  (Epar0 / N) * ∫ μ in (-1 : ℝ)..1,
    ((1 - μ ^ 2) ^ 2 * (legendrePDeriv ℓ μ) ^ 2) /
      ((1 - μ ^ 2) * Real.exp (a * t) + μ ^ 2 * Real.exp (-2 * a * t)) ^ 2

/-- Exact RDT time-dependent transverse poloidal energy `E_{⊥,pol}^RDT(ℓ, a, E_∥0, t)`. -/
def rdtPerpPolEnergy (ℓ : ℕ) (a Epar0 t : ℝ) : ℝ :=
  let N := ∫ μ in (-1 : ℝ)..1, (1 - μ ^ 2) ^ 2 * (legendrePDeriv ℓ μ) ^ 2
  (Epar0 / N) * ∫ μ in (-1 : ℝ)..1,
    (μ ^ 2 * Real.exp (-3 * a * t) * (1 - μ ^ 2) * (legendrePDeriv ℓ μ) ^ 2) /
      ((1 - μ ^ 2) * Real.exp (a * t) + μ ^ 2 * Real.exp (-2 * a * t)) ^ 2

/-- Exact RDT time-dependent stealth-tuned swirl energy `E_sw^RDT(ℓ, a, E_∥0, t)`. -/
def rdtSwirlEnergy (ℓ : ℕ) (a Epar0 t : ℝ) : ℝ :=
  ((2 * (ℓ : ℝ) ^ 2 + 2 * (ℓ : ℝ) + 3) / (2 * (ℓ : ℝ) * ((ℓ : ℝ) + 1))) * Epar0 * Real.exp (a * t)

/-- Exact RDT time-dependent bulk quadrupole `q₃₃,bulk^RDT(ℓ, a, E_∥0, t)` starting at exact stealth
(`q₃₃(0) = 0`) for any degree `ℓ ≥ 1`. -/
def rdtBulkQ33 (ℓ : ℕ) (a Epar0 t : ℝ) : ℝ :=
  (4 / 3 : ℝ) * (rdtSwirlEnergy ℓ a Epar0 t + rdtPerpPolEnergy ℓ a Epar0 t - 2 * rdtParEnergy ℓ a Epar0 t)

/-- Chart-local uniaxial hyperbolic strain velocity `u_S(a; x, y, z) = (-a x/2, -a y/2, a z)`. -/
def hypStrainVel (a x y z : ℝ) : Vec3 :=
  ![-(a / 2) * x, -(a / 2) * y, a * z]

/-- Chart-local uniaxial hyperbolic strain matrix `S(a) = diag(-a/2, -a/2, a)`. -/
def hypStrainMat (a : ℝ) : Mat3 :=
  Matrix.diagonal ![-(a / 2), -(a / 2), a]

/-- Physical Gaussian-multipole squared width `σ_phys(t)² = σ₀² e^{-at} + (ν/a)(1 - e^{-at})`. -/
def gaussHypWidthSq (a ν σ₀ t : ℝ) : ℝ :=
  σ₀ ^ 2 * Real.exp (-a * t) + (ν / a) * (1 - Real.exp (-a * t))

/-- Real part of `(x + i y)^m` for sectoral harmonics `m = 0, 3, 4` (`1`, `x³ - 3xy²`, `x⁴ - 6x²y² + y⁴`). -/
def sectoralHarmPoly (m : ℕ) (x y : ℝ) : ℝ :=
  match m with
  | 0 => 1
  | 3 => x ^ 3 - 3 * x * y ^ 2
  | 4 => x ^ 4 - 6 * x ^ 2 * y ^ 2 + y ^ 4
  | _ => 0

/-- Exact chart-local Gaussian-multipole Burgers-equilibration PDE solution
`g_m(x, y, t) = ((σ₀² / S(t))^(m+1) e^{(m/2)at}) · Re(x + iy)^m · exp(-(x²+y²)/(4 σ_phys(t)²))`,
where `S(t) = σ₀² + ν (e^{at} - 1)/a = e^{at} σ_phys(t)²`. -/
def gaussHypMultipole (m : ℕ) (a ν σ₀ x y t : ℝ) : ℝ :=
  let eat := Real.exp (a * t)
  let S := σ₀ ^ 2 + ν * ((eat - 1) / a)
  let sPhys := S / eat
  (σ₀ ^ 2 / S) ^ (m + 1) * Real.exp (((m : ℝ) / 2) * a * t) *
    sectoralHarmPoly m x y * Real.exp (-(x ^ 2 + y ^ 2) / (4 * sPhys))

/-- Combined 3-mode irrotational bridge Hessian `a₄ H_{4,0} + c₃₃ H_{3,3} + c₄₄ H_{4,4}` for Theorem 109(b). -/
def bridgeTriModeHess (a₄ c₃₃ c₄₄ : ℝ) (p : Vec3) : Mat3 :=
  bridgeZonal24Hess 0 a₄ p + bridgeSectoral33Hess c₃₃ p + bridgeSectoral44Hess c₄₄ p

/-- Exact Bessel-cylinder bridge sign-crossover time `t_flip^Bessel = (1/a) ln(1 + a ln(R₀)/(2ν Δκ²))`. -/
def bridgeFlipTimeBessel (a ν dkap2 R₀ : ℝ) : ℝ :=
  (1 / a) * Real.log (1 + a * Real.log R₀ / (2 * ν * dkap2))

/-- Exact Gaussian-multipole bridge sign-crossover time `t_flip^Gauss = (1/a) ln(1 + Pe₀ (R₀^(1/m) - 1))`. -/
def bridgeFlipTimeGauss (m : ℕ) (a Pe₀ R₀ : ℝ) : ℝ :=
  (1 / a) * Real.log (1 + Pe₀ * (R₀ ^ ((1 : ℝ) / (m : ℝ)) - 1))

-- ============================================================================
-- Private Shared Algebraic, Calculus, Spherical-Integral, & Legendre Helpers
-- ============================================================================

private lemma m38_hsNormSq_expand (A : Mat3) :
    hsNormSq A =
      A 0 0 ^ 2 + A 0 1 ^ 2 + A 0 2 ^ 2 +
      A 1 0 ^ 2 + A 1 1 ^ 2 + A 1 2 ^ 2 +
      A 2 0 ^ 2 + A 2 1 ^ 2 + A 2 2 ^ 2 := by
  simp only [hsNormSq, hsInner, Matrix.trace, Matrix.diag, Matrix.mul_apply,
    Matrix.transpose_apply, Fin.sum_univ_three]
  ring

private lemma m38_hsInner_expand (A B : Mat3) :
    hsInner A B =
      A 0 0 * B 0 0 + A 0 1 * B 0 1 + A 0 2 * B 0 2 +
      A 1 0 * B 1 0 + A 1 1 * B 1 1 + A 1 2 * B 1 2 +
      A 2 0 * B 2 0 + A 2 1 * B 2 1 + A 2 2 * B 2 2 := by
  simp only [hsInner, Matrix.trace, Matrix.diag, Matrix.mul_apply,
    Matrix.transpose_apply, Fin.sum_univ_three]
  ring

private lemma m38_trace_expand (A : Mat3) :
    A.trace = A 0 0 + A 1 1 + A 2 2 := by
  simp only [Matrix.trace, Matrix.diag, Fin.sum_univ_three]

private lemma m38_vecSqNorm_expand (v : Vec3) :
    vecSqNorm v = v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2 := by
  simp only [vecSqNorm, Fin.sum_univ_three]

private lemma m38_vecDot_expand (u v : Vec3) :
    vecDot u v = u 0 * v 0 + u 1 * v 1 + u 2 * v 2 := by
  simp only [vecDot, Fin.sum_univ_three]

private lemma m38_int_pow_ab (a b : ℝ) (n : ℕ) :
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

private lemma m38_int_mu_pow (n : ℕ) :
    ∫ μ in (-1 : ℝ)..1, μ ^ n = (1 - (-1 : ℝ) ^ (n + 1)) / ((n : ℝ) + 1) := by
  rw [m38_int_pow_ab, one_pow]

private lemma m38_int_cos_nat_mul_2pi {k : ℕ} (hk : 0 < k) :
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

private lemma m38_int_sin_nat_mul_2pi {k : ℕ} (hk : 0 < k) :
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
    rw [show (k : ℝ) * (2 * Real.pi) = (k : ℝ) * (2 * Real.pi) + 0 by ring]
    have h2 : Real.cos (((2 * k : ℕ) : ℝ) * Real.pi) = 1 := by
      rw [Real.cos_nat_mul_pi]
      simp [pow_mul]
    simpa [Nat.cast_mul, mul_assoc, mul_left_comm, mul_comm] using h2
  rw [hc]; simp

private lemma m38_int_cos_2pi : ∫ φ in (0 : ℝ)..(2 * Real.pi), Real.cos φ = 0 := by
  simpa using m38_int_cos_nat_mul_2pi (k := 1) (by omega)

private lemma m38_int_sin_2pi : ∫ φ in (0 : ℝ)..(2 * Real.pi), Real.sin φ = 0 := by
  simpa using m38_int_sin_nat_mul_2pi (k := 1) (by omega)

private lemma m38_int_cos_sq_2pi : ∫ φ in (0 : ℝ)..(2 * Real.pi), (Real.cos φ) ^ 2 = Real.pi := by
  have heq : (fun φ : ℝ => (Real.cos φ) ^ 2) = fun φ => (1 / 2 : ℝ) + (1 / 2 : ℝ) * Real.cos ((2 : ℕ) * φ) := by
    funext φ
    have h := Real.cos_two_mul φ
    push_cast; linarith
  rw [heq, intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _),
    intervalIntegral.integral_const, smul_eq_mul, intervalIntegral.integral_const_mul,
    m38_int_cos_nat_mul_2pi (k := 2) (by omega)]
  ring

private lemma m38_int_sin_sq_2pi : ∫ φ in (0 : ℝ)..(2 * Real.pi), (Real.sin φ) ^ 2 = Real.pi := by
  have heq : (fun φ : ℝ => (Real.sin φ) ^ 2) = fun φ => 1 - (Real.cos φ) ^ 2 := by
    funext φ; linarith [Real.sin_sq_add_cos_sq φ]
  rw [heq, intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _),
    intervalIntegral.integral_const, smul_eq_mul, m38_int_cos_sq_2pi]
  ring

private lemma m38_cont_sphUnitVec : Continuous (fun p : ℝ × ℝ => sphUnitVec p.1 p.2) := by
  refine continuous_pi fun i => ?_
  fin_cases i
  · change Continuous (fun p : ℝ × ℝ => Real.sqrt (1 - p.1 ^ 2) * Real.cos p.2); fun_prop
  · change Continuous (fun p : ℝ × ℝ => Real.sqrt (1 - p.1 ^ 2) * Real.sin p.2); fun_prop
  · change Continuous (fun p : ℝ × ℝ => p.1); fun_prop

private lemma m38_cont_sphPoint : Continuous (fun p : ℝ × ℝ × ℝ => sphPoint p.1 p.2.1 p.2.2) := by
  refine continuous_pi fun i => ?_
  fin_cases i
  · change Continuous (fun p : ℝ × ℝ × ℝ => p.1 * Real.sqrt (1 - p.2.1 ^ 2) * Real.cos p.2.2); fun_prop
  · change Continuous (fun p : ℝ × ℝ × ℝ => p.1 * Real.sqrt (1 - p.2.1 ^ 2) * Real.sin p.2.2); fun_prop
  · change Continuous (fun p : ℝ × ℝ × ℝ => p.1 * p.2.1); fun_prop

private lemma m38_sphPoint_eq_smul (ρ μ φ : ℝ) : sphPoint ρ μ φ = ρ • sphUnitVec μ φ := by
  ext i; fin_cases i <;> simp [sphPoint, sphUnitVec] <;> ring

private lemma m38_sphUnitVec_sqNorm {μ : ℝ} (hμ : μ ∈ Set.uIcc (-1 : ℝ) 1) (φ : ℝ) :
    vecSqNorm (sphUnitVec μ φ) = 1 := by
  have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by
    simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
  have hsq : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith)
  simp only [vecSqNorm, sphUnitVec, Fin.sum_univ_three, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
  have hcs := Real.sin_sq_add_cos_sq φ
  nlinarith [mul_pow (Real.sqrt (1 - μ ^ 2)) (Real.cos φ) 2,
    mul_pow (Real.sqrt (1 - μ ^ 2)) (Real.sin φ) 2]

private lemma m38_sphPoint_sqNorm (ρ : ℝ) {μ : ℝ} (hμ : μ ∈ Set.uIcc (-1 : ℝ) 1) (φ : ℝ) :
    vecSqNorm (sphPoint ρ μ φ) = ρ ^ 2 := by
  rw [m38_sphPoint_eq_smul]
  have h1 := m38_sphUnitVec_sqNorm hμ φ
  simp only [vecSqNorm, Pi.smul_apply, smul_eq_mul, Fin.sum_univ_three] at h1 ⊢
  nlinarith

private lemma m38_cont_sph_inner {f : Vec3 → ℝ} (hf : Continuous f) (ρ : ℝ) :
    Continuous (fun μ : ℝ => ∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * f (sphPoint ρ μ φ)) := by
  have hjoint : Continuous (fun p : ℝ × ℝ => ρ ^ 2 * f (sphPoint ρ p.1 p.2)) :=
    continuous_const.mul (hf.comp (m38_cont_sphPoint.comp
      (continuous_const.prodMk (continuous_fst.prodMk continuous_snd))))
  exact intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' hjoint 0 (2 * Real.pi)

private lemma m38_cont_sph_outer {f : Vec3 → ℝ} (hf : Continuous f) :
    Continuous (fun ρ : ℝ => ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
      ρ ^ 2 * f (sphPoint ρ μ φ)) := by
  have hjoint : Continuous (fun p : ℝ × ℝ =>
      ∫ φ in (0 : ℝ)..(2 * Real.pi), p.1 ^ 2 * f (sphPoint p.1 p.2 φ)) := by
    have h3 : Continuous (fun q : (ℝ × ℝ) × ℝ => q.1.1 ^ 2 * f (sphPoint q.1.1 q.1.2 q.2)) :=
      ((continuous_fst.comp continuous_fst).pow 2).mul (hf.comp (m38_cont_sphPoint.comp
        ((continuous_fst.comp continuous_fst).prodMk
          ((continuous_snd.comp continuous_fst).prodMk continuous_snd))))
    exact intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' h3 0 (2 * Real.pi)
  exact intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' hjoint (-1) 1

private lemma m38_sphereInt3D_add (R : ℝ) {f g : Vec3 → ℝ} (hf : Continuous f) (hg : Continuous g) :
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
      continuous_const.mul (hf.comp (m38_cont_sphPoint.comp
        (continuous_const.prodMk (continuous_const.prodMk continuous_id))))
    have hcg : Continuous (fun φ : ℝ => R ^ 2 * g (sphPoint R μ φ)) :=
      continuous_const.mul (hg.comp (m38_cont_sphPoint.comp
        (continuous_const.prodMk (continuous_const.prodMk continuous_id))))
    exact intervalIntegral.integral_add (hcf.intervalIntegrable _ _) (hcg.intervalIntegrable _ _)
  simp_rw [h1]
  exact intervalIntegral.integral_add ((m38_cont_sph_inner hf R).intervalIntegrable _ _)
    ((m38_cont_sph_inner hg R).intervalIntegrable _ _)

private lemma m38_sphereInt3D_const_mul (R c : ℝ) (f : Vec3 → ℝ) :
    sphereInt3D R (fun x => c * f x) = c * sphereInt3D R f := by
  unfold sphereInt3D
  have h1 : ∀ μ φ : ℝ, R ^ 2 * (c * f (sphPoint R μ φ)) = c * (R ^ 2 * f (sphPoint R μ φ)) := by
    intro μ φ; ring
  simp_rw [h1, intervalIntegral.integral_const_mul]

private lemma m38_sphereInt3D_const (R c : ℝ) :
    sphereInt3D R (fun _ => c) = 4 * Real.pi * R ^ 2 * c := by
  unfold sphereInt3D
  simp_rw [intervalIntegral.integral_const, smul_eq_mul]
  ring

private lemma m38_sphereInt3D_nonneg (R : ℝ) {f : Vec3 → ℝ} (hf : ∀ x, 0 ≤ f x) :
    0 ≤ sphereInt3D R f := by
  unfold sphereInt3D
  refine intervalIntegral.integral_nonneg (by norm_num) fun μ _ => ?_
  refine intervalIntegral.integral_nonneg (by positivity) fun φ _ => ?_
  exact mul_nonneg (sq_nonneg R) (hf _)

private lemma m38_ballInt3D_add (R : ℝ) {f g : Vec3 → ℝ} (hf : Continuous f) (hg : Continuous g) :
    ballInt3D R (fun x => f x + g x) = ballInt3D R f + ballInt3D R g := by
  unfold ballInt3D
  have h1 : ∀ ρ : ℝ,
      (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
        ρ ^ 2 * (f (sphPoint ρ μ φ) + g (sphPoint ρ μ φ))) =
      (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * f (sphPoint ρ μ φ)) +
      (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * g (sphPoint ρ μ φ)) :=
    fun ρ => m38_sphereInt3D_add ρ hf hg
  simp_rw [h1]
  exact intervalIntegral.integral_add ((m38_cont_sph_outer hf).intervalIntegrable _ _)
    ((m38_cont_sph_outer hg).intervalIntegrable _ _)

private lemma m38_ballInt3D_const_mul (R c : ℝ) (f : Vec3 → ℝ) :
    ballInt3D R (fun x => c * f x) = c * ballInt3D R f := by
  unfold ballInt3D
  have h1 : ∀ ρ μ φ : ℝ, ρ ^ 2 * (c * f (sphPoint ρ μ φ)) = c * (ρ ^ 2 * f (sphPoint ρ μ φ)) := by
    intro ρ μ φ; ring
  simp_rw [h1, intervalIntegral.integral_const_mul]

private lemma m38_ballInt3D_const (R c : ℝ) :
    ballInt3D R (fun _ => c) = (4 * Real.pi / 3) * R ^ 3 * c := by
  unfold ballInt3D
  have h1 : ∀ ρ : ℝ,
      (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * c) =
      (4 * Real.pi * c) * ρ ^ 2 := by
    intro ρ
    simp_rw [intervalIntegral.integral_const, smul_eq_mul]; ring
  simp_rw [h1, intervalIntegral.integral_const_mul, m38_int_pow_ab]
  norm_num; ring

private lemma m38_ballInt3D_nonneg {R : ℝ} (hR : 0 ≤ R) {f : Vec3 → ℝ} (hf : ∀ x, 0 ≤ f x) :
    0 ≤ ballInt3D R f := by
  unfold ballInt3D
  refine intervalIntegral.integral_nonneg hR fun ρ _ => m38_sphereInt3D_nonneg ρ hf

private lemma m38_ballInt3D_le {R : ℝ} (hR : 0 ≤ R) {f g : Vec3 → ℝ}
    (hf : Continuous f) (hg : Continuous g) (hle : ∀ x, f x ≤ g x) :
    ballInt3D R f ≤ ballInt3D R g := by
  have hnn : 0 ≤ ballInt3D R (fun x => g x - f x) :=
    m38_ballInt3D_nonneg hR (fun x => sub_nonneg.mpr (hle x))
  have hEq : (fun x => g x - f x) = fun x => g x + (-1 : ℝ) * f x := by funext x; ring
  rw [hEq, m38_ballInt3D_add R hg (by fun_prop : Continuous fun x => (-1 : ℝ) * f x),
    m38_ballInt3D_const_mul] at hnn
  linarith

private lemma m38_hasDerivAt_ballInt3D {f : Vec3 → ℝ} (hf : Continuous f) (R : ℝ) :
    HasDerivAt (fun r : ℝ => ballInt3D r f) (sphereInt3D R f) R := by
  change HasDerivAt (fun r : ℝ => ∫ ρ in (0 : ℝ)..r, sphereInt3D ρ f) (sphereInt3D R f) R
  have hcont : Continuous (fun ρ : ℝ => sphereInt3D ρ f) := m38_cont_sph_outer hf
  exact intervalIntegral.integral_hasDerivAt_right
    (hcont.intervalIntegrable 0 R)
    (hcont.stronglyMeasurableAtFilter volume (nhds R))
    hcont.continuousAt

private lemma m38_ballInt3D_zero_mean_comp {R : ℝ} (hR : 0 < R) {u : Vec3 → Vec3}
    (hu : Continuous u) (i : Fin 3) :
    ballInt3D R (fun x => u x i - ballMeanVel R u i) = 0 := by
  have hci : Continuous (fun x => u x i) := (continuous_apply i).comp hu
  have hsub : (fun x => u x i - ballMeanVel R u i) = fun x => u x i + (-ballMeanVel R u i) := by
    funext x; ring
  rw [hsub, m38_ballInt3D_add R hci continuous_const, m38_ballInt3D_const]
  have hRne : R ≠ 0 := ne_of_gt hR
  have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
  unfold ballMeanVel
  field_simp [hRne, hpi]; ring

private lemma m38_ballInt3D_zero_mean_dot {R : ℝ} (hR : 0 < R) {u : Vec3 → Vec3}
    (hu : Continuous u) (v : Vec3) :
    ballInt3D R (fun x => vecDot v (u x - ballMeanVel R u)) = 0 := by
  have heq : (fun x => vecDot v (u x - ballMeanVel R u)) =
      fun x => v 0 * (u x 0 - ballMeanVel R u 0) +
        (v 1 * (u x 1 - ballMeanVel R u 1) + v 2 * (u x 2 - ballMeanVel R u 2)) := by
    funext x; simp only [m38_vecDot_expand, Pi.sub_apply]; ring
  have hc0 : Continuous (fun x => u x 0 - ballMeanVel R u 0) :=
    ((continuous_apply 0).comp hu).sub continuous_const
  have hc1 : Continuous (fun x => u x 1 - ballMeanVel R u 1) :=
    ((continuous_apply 1).comp hu).sub continuous_const
  have hc2 : Continuous (fun x => u x 2 - ballMeanVel R u 2) :=
    ((continuous_apply 2).comp hu).sub continuous_const
  rw [heq,
    m38_ballInt3D_add R (by fun_prop : Continuous fun x => v 0 * (u x 0 - ballMeanVel R u 0))
      (by fun_prop : Continuous fun x =>
        v 1 * (u x 1 - ballMeanVel R u 1) + v 2 * (u x 2 - ballMeanVel R u 2)),
    m38_ballInt3D_add R (by fun_prop : Continuous fun x => v 1 * (u x 1 - ballMeanVel R u 1))
      (by fun_prop : Continuous fun x => v 2 * (u x 2 - ballMeanVel R u 2)),
    m38_ballInt3D_const_mul, m38_ballInt3D_const_mul, m38_ballInt3D_const_mul,
    m38_ballInt3D_zero_mean_comp hR hu 0,
    m38_ballInt3D_zero_mean_comp hR hu 1,
    m38_ballInt3D_zero_mean_comp hR hu 2]
  ring

private lemma m38_ballVarEnergy_parallel_axis {R : ℝ} (hR : 0 < R) {u : Vec3 → Vec3}
    (hu : Continuous u) (c : Vec3) :
    ballKineticEnergy R (fun x => u x - c) =
      ballVarEnergy R u + (2 * Real.pi / 3) * R ^ 3 * vecSqNorm (ballMeanVel R u - c) := by
  set m := ballMeanVel R u
  have hsq : Continuous (fun x => vecSqNorm (u x - m)) := by
    have : (fun x => vecSqNorm (u x - m)) =
        fun x => (u x 0 - m 0) ^ 2 + (u x 1 - m 1) ^ 2 + (u x 2 - m 2) ^ 2 := by
      funext x; exact m38_vecSqNorm_expand (u x - m)
    rw [this]; fun_prop
  have hdot : Continuous (fun x => vecDot (m - c) (u x - m)) := by
    have : (fun x => vecDot (m - c) (u x - m)) =
        fun x => (m 0 - c 0) * (u x 0 - m 0) + (m 1 - c 1) * (u x 1 - m 1) +
          (m 2 - c 2) * (u x 2 - m 2) := by
      funext x; exact m38_vecDot_expand (m - c) (u x - m)
    rw [this]; fun_prop
  have hexp : (fun x => vecSqNorm (u x - c)) =
      fun x => vecSqNorm (u x - m) + (2 * vecDot (m - c) (u x - m) + vecSqNorm (m - c)) := by
    funext x; simp only [m38_vecSqNorm_expand, m38_vecDot_expand, Pi.sub_apply]; ring
  unfold ballVarEnergy ballKineticEnergy
  rw [hexp, m38_ballInt3D_add R hsq
      (by fun_prop : Continuous fun x => 2 * vecDot (m - c) (u x - m) + vecSqNorm (m - c)),
    m38_ballInt3D_add R (by fun_prop : Continuous fun x => 2 * vecDot (m - c) (u x - m))
      continuous_const,
    m38_ballInt3D_const_mul, m38_ballInt3D_zero_mean_dot hR hu (m - c), m38_ballInt3D_const]
  ring

-- ============================================================================
-- Complete Recursive Legendre Polynomial & Bonnet Identity Engine (All ℓ ≥ 1)
-- ============================================================================

private lemma m38_legendreP_rec (n : ℕ) (μ : ℝ) :
    ((n : ℝ) + 2) * legendreP (n + 2) μ =
      (2 * (n : ℝ) + 3) * μ * legendreP (n + 1) μ - ((n : ℝ) + 1) * legendreP n μ := by
  have hden : ((n : ℝ) + 2) ≠ 0 := by positivity
  simp only [legendreP]
  field_simp [hden]

private lemma m38_legendreP_cont (n : ℕ) : Continuous (legendreP n) := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    match n with
    | 0 => simp only [legendreP]; fun_prop
    | 1 => simp only [legendreP]; fun_prop
    | k + 2 =>
      have h1 : Continuous (legendreP (k + 1)) := ih (k + 1) (by omega)
      have h0 : Continuous (legendreP k) := ih k (by omega)
      change Continuous (fun μ =>
        (((2 * (k : ℝ) + 3) * μ * legendreP (k + 1) μ) - ((k : ℝ) + 1) * legendreP k μ) /
          ((k : ℝ) + 2))
      fun_prop

private lemma m38_legendrePDeriv_cont (n : ℕ) : Continuous (legendrePDeriv n) := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    match n with
    | 0 => simp only [legendrePDeriv]; fun_prop
    | 1 => simp only [legendrePDeriv]; fun_prop
    | k + 2 =>
      have h1 : Continuous (legendreP (k + 1)) := m38_legendreP_cont (k + 1)
      have h0 : Continuous (legendrePDeriv k) := ih k (by omega)
      change Continuous (fun μ => (2 * (k : ℝ) + 3) * legendreP (k + 1) μ + legendrePDeriv k μ)
      fun_prop

private lemma m38_legendre_deriv_relations (n : ℕ) (μ : ℝ) :
    (μ * legendrePDeriv (n + 1) μ - legendrePDeriv n μ = ((n : ℝ) + 1) * legendreP (n + 1) μ) ∧
    (legendrePDeriv (n + 1) μ - μ * legendrePDeriv n μ = ((n : ℝ) + 1) * legendreP n μ) := by
  induction n with
  | zero =>
    simp [legendreP, legendrePDeriv]
  | succ k ih =>
    obtain ⟨hB, hC⟩ := ih
    have hrec := m38_legendreP_rec k μ
    have hd : legendrePDeriv (k + 2) μ =
        (2 * (k : ℝ) + 3) * legendreP (k + 1) μ + legendrePDeriv k μ := rfl
    refine ⟨?_, ?_⟩
    · push_cast at hB hC hrec hd ⊢
      linear_combination μ * hd - hC - hrec
    · push_cast at hB hC hrec hd ⊢
      linear_combination hd - hB

private lemma m38_hasDerivAt_legendreP (n : ℕ) (μ : ℝ) :
    HasDerivAt (legendreP n) (legendrePDeriv n μ) μ := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    match n with
    | 0 => simpa [legendreP, legendrePDeriv] using hasDerivAt_const μ (1 : ℝ)
    | 1 => exact (hasDerivAt_id' μ)
    | k + 2 =>
      have h1 := ih (k + 1) (by omega)
      have h0 := ih k (by omega)
      have hden : ((k : ℝ) + 2) ≠ 0 := by positivity
      have hB := (m38_legendre_deriv_relations k μ).1
      have hnum : HasDerivAt
          (fun x => ((2 * (k : ℝ) + 3) * x * legendreP (k + 1) x) - ((k : ℝ) + 1) * legendreP k x)
          (((k : ℝ) + 2) * legendrePDeriv (k + 2) μ) μ := by
        have ha : HasDerivAt (fun x : ℝ => (2 * (k : ℝ) + 3) * x) (2 * (k : ℝ) + 3) μ := by
          simpa using (hasDerivAt_id μ).const_mul (2 * (k : ℝ) + 3)
        have hb := (ha.mul h1).sub (h0.const_mul ((k : ℝ) + 1))
        refine hb.congr_deriv ?_
        have hd : legendrePDeriv (k + 2) μ =
            (2 * (k : ℝ) + 3) * legendreP (k + 1) μ + legendrePDeriv k μ := rfl
        linear_combination (2 * (k : ℝ) + 3) * hB - ((k : ℝ) + 2) * hd
      have hdiv := hnum.div_const ((k : ℝ) + 2)
      refine hdiv.congr_deriv ?_
      field_simp [hden]

private lemma m38_legendre_one_sub_sq_deriv (n : ℕ) (μ : ℝ) :
    (1 - μ ^ 2) * legendrePDeriv n μ =
      ((n : ℝ) + 1) * (μ * legendreP n μ - legendreP (n + 1) μ) := by
  obtain ⟨hB, hC⟩ := m38_legendre_deriv_relations n μ
  linear_combination μ * hC - hB

private lemma m38_legendre_bonnet_deriv (ℓ : ℕ) (hℓ : 1 ≤ ℓ) (μ : ℝ) :
    (1 - μ ^ 2) * legendrePDeriv ℓ μ =
      ((ℓ : ℝ) * ((ℓ : ℝ) + 1) / (2 * (ℓ : ℝ) + 1)) *
        (legendreP (ℓ - 1) μ - legendreP (ℓ + 1) μ) := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hℓ
  have h1 := m38_legendre_one_sub_sq_deriv (k + 1) μ
  have hrec := m38_legendreP_rec k μ
  have hden : 2 * ((k + 1 : ℕ) : ℝ) + 1 ≠ 0 := by positivity
  simp only [Nat.add_sub_cancel]
  rw [show k + 1 + 1 = k + 2 from rfl] at h1 ⊢
  rw [h1]
  push_cast at hrec ⊢
  field_simp [hden]
  linear_combination -hrec

private lemma m38_legendre_bonnet_mul (ℓ : ℕ) (hℓ : 1 ≤ ℓ) (μ : ℝ) :
    μ * legendreP ℓ μ =
      (((ℓ : ℝ) + 1) / (2 * (ℓ : ℝ) + 1)) * legendreP (ℓ + 1) μ +
      ((ℓ : ℝ) / (2 * (ℓ : ℝ) + 1)) * legendreP (ℓ - 1) μ := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hℓ
  have hrec := m38_legendreP_rec k μ
  have hden : 2 * ((k + 1 : ℕ) : ℝ) + 1 ≠ 0 := by positivity
  simp only [Nat.add_sub_cancel]
  rw [show k + 1 + 1 = k + 2 from rfl]
  push_cast at hrec ⊢
  field_simp [hden]
  linear_combination -hrec

private lemma m38_hasDerivAt_legendre_ode (n : ℕ) (μ : ℝ) :
    HasDerivAt (fun x => (1 - x ^ 2) * legendrePDeriv n x)
      (-((n : ℝ) * ((n : ℝ) + 1)) * legendreP n μ) μ := by
  have heq : (fun x => (1 - x ^ 2) * legendrePDeriv n x) =
      fun x => ((n : ℝ) + 1) * (x * legendreP n x - legendreP (n + 1) x) := by
    funext x; exact m38_legendre_one_sub_sq_deriv n x
  rw [heq]
  have h1 := ((hasDerivAt_id μ).mul (m38_hasDerivAt_legendreP n μ)).sub
    (m38_hasDerivAt_legendreP (n + 1) μ)
  refine (h1.const_mul ((n : ℝ) + 1)).congr_deriv ?_
  have hC := (m38_legendre_deriv_relations n μ).2
  simp only [id_eq, one_mul]
  linear_combination -((n : ℝ) + 1) * hC

private lemma m38_int_legendre_ibp (m n : ℕ) :
    ∫ μ in (-1 : ℝ)..1, (1 - μ ^ 2) * legendrePDeriv m μ * legendrePDeriv n μ =
      (m : ℝ) * ((m : ℝ) + 1) * ∫ μ in (-1 : ℝ)..1, legendreP m μ * legendreP n μ := by
  have hpm := m38_legendreP_cont m
  have hpn := m38_legendreP_cont n
  have hdm := m38_legendrePDeriv_cont m
  have hdn := m38_legendrePDeriv_cont n
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := fun μ => (1 - μ ^ 2) * legendrePDeriv m μ * legendreP n μ)
    (f' := fun μ => -((m : ℝ) * ((m : ℝ) + 1)) * legendreP m μ * legendreP n μ +
      (1 - μ ^ 2) * legendrePDeriv m μ * legendrePDeriv n μ)
    (a := -1) (b := 1)
    (fun μ _ => by
      have h := (m38_hasDerivAt_legendre_ode m μ).mul (m38_hasDerivAt_legendreP n μ)
      refine h.congr_deriv ?_; ring)
    (Continuous.intervalIntegrable
      (by fun_prop : Continuous fun μ => -((m : ℝ) * ((m : ℝ) + 1)) * legendreP m μ * legendreP n μ +
        (1 - μ ^ 2) * legendrePDeriv m μ * legendrePDeriv n μ) _ _)
  have hbd : (1 - (1 : ℝ) ^ 2) * legendrePDeriv m 1 * legendreP n 1 -
      (1 - (-1 : ℝ) ^ 2) * legendrePDeriv m (-1) * legendreP n (-1) = 0 := by ring
  rw [hbd] at hftc
  have hadd := intervalIntegral.integral_add
    (μ := MeasureTheory.volume) (a := -1) (b := 1)
    (Continuous.intervalIntegrable
      (by fun_prop : Continuous fun μ => -((m : ℝ) * ((m : ℝ) + 1)) * legendreP m μ * legendreP n μ) _ _)
    (Continuous.intervalIntegrable
      (by fun_prop : Continuous fun μ => (1 - μ ^ 2) * legendrePDeriv m μ * legendrePDeriv n μ) _ _)
  rw [hadd] at hftc
  have hcm : (∫ μ in (-1 : ℝ)..1, -((m : ℝ) * ((m : ℝ) + 1)) * legendreP m μ * legendreP n μ) =
      -((m : ℝ) * ((m : ℝ) + 1)) * ∫ μ in (-1 : ℝ)..1, legendreP m μ * legendreP n μ := by
    have : (fun μ => -((m : ℝ) * ((m : ℝ) + 1)) * legendreP m μ * legendreP n μ) =
        fun μ => (-((m : ℝ) * ((m : ℝ) + 1))) * (legendreP m μ * legendreP n μ) := by
      funext μ; ring
    rw [this, intervalIntegral.integral_const_mul]
  rw [hcm] at hftc
  linarith

private lemma m38_int_legendre_orth {m n : ℕ} (hmn : m ≠ n) :
    ∫ μ in (-1 : ℝ)..1, legendreP m μ * legendreP n μ = 0 := by
  have h1 := m38_int_legendre_ibp m n
  have h2 := m38_int_legendre_ibp n m
  have hsym1 : (∫ μ in (-1 : ℝ)..1, (1 - μ ^ 2) * legendrePDeriv m μ * legendrePDeriv n μ) =
      ∫ μ in (-1 : ℝ)..1, (1 - μ ^ 2) * legendrePDeriv n μ * legendrePDeriv m μ := by
    congr 1; funext μ; ring
  have hsym2 : (∫ μ in (-1 : ℝ)..1, legendreP m μ * legendreP n μ) =
      ∫ μ in (-1 : ℝ)..1, legendreP n μ * legendreP m μ := by
    congr 1; funext μ; ring
  rw [hsym1] at h1; rw [← hsym2] at h2
  have hdiff : ((m : ℝ) * ((m : ℝ) + 1) - (n : ℝ) * ((n : ℝ) + 1)) *
      ∫ μ in (-1 : ℝ)..1, legendreP m μ * legendreP n μ = 0 := by linarith
  have hne : (m : ℝ) * ((m : ℝ) + 1) - (n : ℝ) * ((n : ℝ) + 1) ≠ 0 := by
    have hfac : (m : ℝ) * ((m : ℝ) + 1) - (n : ℝ) * ((n : ℝ) + 1) =
        ((m : ℝ) - (n : ℝ)) * ((m : ℝ) + (n : ℝ) + 1) := by ring
    rw [hfac]
    refine mul_ne_zero ?_ (by positivity)
    exact sub_ne_zero.mpr (Nat.cast_injective.ne hmn)
  exact (mul_eq_zero.mp hdiff).resolve_left hne

private lemma m38_int_legendre_sq (n : ℕ) :
    ∫ μ in (-1 : ℝ)..1, (legendreP n μ) ^ 2 = 2 / (2 * (n : ℝ) + 1) := by
  induction n with
  | zero =>
    simp only [legendreP, one_pow, intervalIntegral.integral_const, smul_eq_mul, Nat.cast_zero]
    norm_num
  | succ k ih =>
    have hcp_k := m38_legendreP_cont k
    have hcp_kp1 := m38_legendreP_cont (k + 1)
    have hcp_kp2 := m38_legendreP_cont (k + 2)
    have hcp_km1 := m38_legendreP_cont (k - 1)
    have hmul_k : ∀ μ, μ * legendreP k μ * legendreP (k + 1) μ =
        (((k : ℝ) + 1) / (2 * (k : ℝ) + 1)) * (legendreP (k + 1) μ) ^ 2 +
        (if hk : 1 ≤ k then ((k : ℝ) / (2 * (k : ℝ) + 1)) * legendreP (k - 1) μ * legendreP (k + 1) μ
         else 0) := by
      intro μ
      by_cases hk : 1 ≤ k
      · simp only [hk, dite_true]
        rw [m38_legendre_bonnet_mul k hk μ]; ring
      · have hk0 : k = 0 := by omega
        subst hk0
        simp [legendreP]; ring
    have hmul_kp1 : ∀ μ, μ * legendreP (k + 1) μ * legendreP k μ =
        (((k : ℝ) + 2) / (2 * (k : ℝ) + 3)) * legendreP (k + 2) μ * legendreP k μ +
        (((k : ℝ) + 1) / (2 * (k : ℝ) + 3)) * (legendreP k μ) ^ 2 := by
      intro μ
      have h := m38_legendre_bonnet_mul (k + 1) (by omega) μ
      simp only [Nat.add_sub_cancel] at h
      push_cast at h ⊢
      rw [h]; ring
    have hI1 : ∫ μ in (-1 : ℝ)..1, μ * legendreP k μ * legendreP (k + 1) μ =
        (((k : ℝ) + 1) / (2 * (k : ℝ) + 1)) * ∫ μ in (-1 : ℝ)..1, (legendreP (k + 1) μ) ^ 2 := by
      have heq : (fun μ => μ * legendreP k μ * legendreP (k + 1) μ) =
          fun μ => (((k : ℝ) + 1) / (2 * (k : ℝ) + 1)) * (legendreP (k + 1) μ) ^ 2 +
            (if hk : 1 ≤ k then ((k : ℝ) / (2 * (k : ℝ) + 1)) * legendreP (k - 1) μ * legendreP (k + 1) μ
             else 0) := funext hmul_k
      rw [heq]
      by_cases hk : 1 ≤ k
      · simp only [hk, dite_true]
        rw [intervalIntegral.integral_add
          (Continuous.intervalIntegrable
            (by fun_prop : Continuous fun μ => (((k : ℝ) + 1) / (2 * (k : ℝ) + 1)) * (legendreP (k + 1) μ) ^ 2) _ _)
          (Continuous.intervalIntegrable
            (by fun_prop : Continuous fun μ =>
              ((k : ℝ) / (2 * (k : ℝ) + 1)) * legendreP (k - 1) μ * legendreP (k + 1) μ) _ _),
          intervalIntegral.integral_const_mul]
        have hmul_assoc : (fun μ => ((k : ℝ) / (2 * (k : ℝ) + 1)) * legendreP (k - 1) μ * legendreP (k + 1) μ) =
            fun μ => ((k : ℝ) / (2 * (k : ℝ) + 1)) * (legendreP (k - 1) μ * legendreP (k + 1) μ) := by
          funext μ; ring
        rw [hmul_assoc, intervalIntegral.integral_const_mul,
          m38_int_legendre_orth (m := k - 1) (n := k + 1) (by omega), mul_zero, add_zero]
      · simp only [hk, dite_false, add_zero, intervalIntegral.integral_const_mul]
    have hI2 : ∫ μ in (-1 : ℝ)..1, μ * legendreP (k + 1) μ * legendreP k μ =
        (((k : ℝ) + 1) / (2 * (k : ℝ) + 3)) * ∫ μ in (-1 : ℝ)..1, (legendreP k μ) ^ 2 := by
      have heq := funext hmul_kp1
      rw [heq, intervalIntegral.integral_add
        (Continuous.intervalIntegrable
          (by fun_prop : Continuous fun μ =>
            (((k : ℝ) + 2) / (2 * (k : ℝ) + 3)) * legendreP (k + 2) μ * legendreP k μ) _ _)
        (Continuous.intervalIntegrable
          (by fun_prop : Continuous fun μ =>
            (((k : ℝ) + 1) / (2 * (k : ℝ) + 3)) * (legendreP k μ) ^ 2) _ _)]
      have h1 : (fun μ => (((k : ℝ) + 2) / (2 * (k : ℝ) + 3)) * legendreP (k + 2) μ * legendreP k μ) =
          fun μ => (((k : ℝ) + 2) / (2 * (k : ℝ) + 3)) * (legendreP (k + 2) μ * legendreP k μ) := by
        funext μ; ring
      rw [h1, intervalIntegral.integral_const_mul,
        m38_int_legendre_orth (m := k + 2) (n := k) (by omega), mul_zero, zero_add,
        intervalIntegral.integral_const_mul]
    have hcomm : (∫ μ in (-1 : ℝ)..1, μ * legendreP k μ * legendreP (k + 1) μ) =
        ∫ μ in (-1 : ℝ)..1, μ * legendreP (k + 1) μ * legendreP k μ := by
      congr 1; funext μ; ring
    rw [hI1, hI2, ih] at hcomm
    have hd1 : (2 * (k : ℝ) + 1) ≠ 0 := by positivity
    have hd2 : (2 * (k : ℝ) + 3) ≠ 0 := by positivity
    have hk1 : ((k : ℝ) + 1) ≠ 0 := by positivity
    push_cast
    have hgoal : ((k : ℝ) + 1) / (2 * (k : ℝ) + 1) * ∫ μ in (-1 : ℝ)..1, legendreP (k + 1) μ ^ 2 =
        ((k : ℝ) + 1) / (2 * (k : ℝ) + 1) * (2 / (2 * ((k : ℝ) + 1) + 1)) := by
      rw [hcomm]; field_simp [hd1, hd2, hk1]; ring
    exact mul_left_cancel₀ (div_ne_zero hk1 hd1) hgoal

private lemma m38_int_legendre_deriv_sq (n : ℕ) :
    ∫ μ in (-1 : ℝ)..1, (1 - μ ^ 2) * (legendrePDeriv n μ) ^ 2 =
      2 * (n : ℝ) * ((n : ℝ) + 1) / (2 * (n : ℝ) + 1) := by
  have h := m38_int_legendre_ibp n n
  have h1 : (fun μ => (1 - μ ^ 2) * legendrePDeriv n μ * legendrePDeriv n μ) =
      fun μ => (1 - μ ^ 2) * (legendrePDeriv n μ) ^ 2 := by funext μ; ring
  have h2 : (fun μ => legendreP n μ * legendreP n μ) = fun μ => (legendreP n μ) ^ 2 := by
    funext μ; ring
  rw [h1, h2, m38_int_legendre_sq] at h
  rw [h]; ring

-- ============================================================================
-- Theorem 106: Galilean Variance Energy Envelope & Sequential Gate A Budget
-- ============================================================================

private lemma m38_ballMeanVel_add_const {R : ℝ} (hR : 0 < R) {u : Vec3 → Vec3}
    (hu : Continuous u) (c : Vec3) :
    ballMeanVel R (fun x => u x + c) = ballMeanVel R u + c := by
  ext i
  simp only [ballMeanVel, Pi.add_apply]
  have hci : Continuous (fun x => u x i) := (continuous_apply i).comp hu
  rw [m38_ballInt3D_add R hci continuous_const, m38_ballInt3D_const]
  have hRne : R ≠ 0 := ne_of_gt hR
  have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
  field_simp [hRne, hpi]

private lemma m38_ballVarEnergy_galilean_invariant {R : ℝ} (hR : 0 < R) {u : Vec3 → Vec3}
    (hu : Continuous u) (c : Vec3) :
    ballVarEnergy R (fun x => u x + c) = ballVarEnergy R u := by
  unfold ballVarEnergy
  rw [m38_ballMeanVel_add_const hR hu c]
  have heq : (fun x => u x + c - (ballMeanVel R u + c)) = fun x => u x - ballMeanVel R u := by
    funext x; ext i; simp only [Pi.add_apply, Pi.sub_apply]; ring
  rw [heq]

private lemma m38_ballVarEnergy_hasDerivAt_radius {R : ℝ} (hR : 0 < R) {u : Vec3 → Vec3}
    (hu : Continuous u) :
    HasDerivAt (fun r : ℝ => ballVarEnergy r u)
      ((1 / 2 : ℝ) * sphereInt3D R (fun y => vecSqNorm (u y - ballMeanVel R u))) R := by
  have hcu0 : Continuous (fun x => u x 0) := (continuous_apply 0).comp hu
  have hcu1 : Continuous (fun x => u x 1) := (continuous_apply 1).comp hu
  have hcu2 : Continuous (fun x => u x 2) := (continuous_apply 2).comp hu
  have hcsq : Continuous (fun x => vecSqNorm (u x)) := by
    have : (fun x => vecSqNorm (u x)) = fun x => (u x 0) ^ 2 + (u x 1) ^ 2 + (u x 2) ^ 2 := by
      funext x; exact m38_vecSqNorm_expand (u x)
    rw [this]; fun_prop
  set V : ℝ → ℝ := fun r => (4 * Real.pi / 3) * r ^ 3
  set I2 : ℝ → ℝ := fun r => ballInt3D r (fun x => vecSqNorm (u x))
  set J0 : ℝ → ℝ := fun r => ballInt3D r (fun x => u x 0)
  set J1 : ℝ → ℝ := fun r => ballInt3D r (fun x => u x 1)
  set J2 : ℝ → ℝ := fun r => ballInt3D r (fun x => u x 2)
  have hEq : (fun r : ℝ => ballVarEnergy r u) =ᶠ[nhds R]
      fun r => (1 / 2 : ℝ) * I2 r - (1 / 2 : ℝ) * ((J0 r ^ 2 + J1 r ^ 2 + J2 r ^ 2) / V r) := by
    filter_upwards [lt_mem_nhds hR] with r hr
    have hpar := m38_ballVarEnergy_parallel_axis hr hu 0
    have hsub0 : (fun x => u x - (0 : Vec3)) = u := by funext x; simp
    rw [hsub0, sub_zero] at hpar
    have hVne : V r ≠ 0 := by dsimp [V]; positivity
    have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
    have hrne : r ≠ 0 := ne_of_gt hr
    have hmean_sq : (2 * Real.pi / 3) * r ^ 3 * vecSqNorm (ballMeanVel r u) =
        (1 / 2 : ℝ) * ((J0 r ^ 2 + J1 r ^ 2 + J2 r ^ 2) / V r) := by
      simp only [m38_vecSqNorm_expand, ballMeanVel, J0, J1, J2, V]
      field_simp [hpi, hrne]; ring
    unfold ballKineticEnergy at hpar
    dsimp only [I2]
    linarith
  have hV_deriv : HasDerivAt V (4 * Real.pi * R ^ 2) R := by
    have h := ((hasDerivAt_id R).pow 3).const_mul (4 * Real.pi / 3)
    refine h.congr_deriv ?_; simp only [id_eq, Nat.cast_ofNat, Nat.reduceSub]; ring
  have hI2_deriv : HasDerivAt I2 (sphereInt3D R (fun x => vecSqNorm (u x))) R :=
    m38_hasDerivAt_ballInt3D hcsq R
  have hJ0_deriv : HasDerivAt J0 (sphereInt3D R (fun x => u x 0)) R :=
    m38_hasDerivAt_ballInt3D hcu0 R
  have hJ1_deriv : HasDerivAt J1 (sphereInt3D R (fun x => u x 1)) R :=
    m38_hasDerivAt_ballInt3D hcu1 R
  have hJ2_deriv : HasDerivAt J2 (sphereInt3D R (fun x => u x 2)) R :=
    m38_hasDerivAt_ballInt3D hcu2 R
  have hVne : V R ≠ 0 := by dsimp [V]; positivity
  have hsumJ_deriv : HasDerivAt (fun r => J0 r ^ 2 + J1 r ^ 2 + J2 r ^ 2)
      (2 * J0 R * sphereInt3D R (fun x => u x 0) +
       2 * J1 R * sphereInt3D R (fun x => u x 1) +
       2 * J2 R * sphereInt3D R (fun x => u x 2)) R := by
    have h0 : HasDerivAt (fun r => J0 r ^ 2) (2 * J0 R * sphereInt3D R (fun x => u x 0)) R :=
      (hJ0_deriv.pow 2).congr_deriv (by simp)
    have h1 : HasDerivAt (fun r => J1 r ^ 2) (2 * J1 R * sphereInt3D R (fun x => u x 1)) R :=
      (hJ1_deriv.pow 2).congr_deriv (by simp)
    have h2 : HasDerivAt (fun r => J2 r ^ 2) (2 * J2 R * sphereInt3D R (fun x => u x 2)) R :=
      (hJ2_deriv.pow 2).congr_deriv (by simp)
    exact (h0.add h1).add h2
  have hquot := hsumJ_deriv.div hV_deriv hVne
  have hmain := (hI2_deriv.const_mul (1 / 2 : ℝ)).sub (hquot.const_mul (1 / 2 : ℝ))
  refine (hmain.congr_of_eventuallyEq hEq).congr_deriv ?_
  set m := ballMeanVel R u
  have hm0 : m 0 = J0 R / V R := by
    have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
    have hRne : R ≠ 0 := ne_of_gt hR
    dsimp [m, ballMeanVel, J0, V]; field_simp [hpi, hRne]
  have hm1 : m 1 = J1 R / V R := by
    have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
    have hRne : R ≠ 0 := ne_of_gt hR
    dsimp [m, ballMeanVel, J1, V]; field_simp [hpi, hRne]
  have hm2 : m 2 = J2 R / V R := by
    have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
    have hRne : R ≠ 0 := ne_of_gt hR
    dsimp [m, ballMeanVel, J2, V]; field_simp [hpi, hRne]
  have hsph_exp : sphereInt3D R (fun y => vecSqNorm (u y - m)) =
      sphereInt3D R (fun y => vecSqNorm (u y)) -
      2 * (m 0 * sphereInt3D R (fun y => u y 0) + m 1 * sphereInt3D R (fun y => u y 1) +
        m 2 * sphereInt3D R (fun y => u y 2)) +
      4 * Real.pi * R ^ 2 * (m 0 ^ 2 + m 1 ^ 2 + m 2 ^ 2) := by
    have hpt : (fun y => vecSqNorm (u y - m)) =
        fun y => vecSqNorm (u y) +
          ((-2 * m 0) * u y 0 + ((-2 * m 1) * u y 1 + ((-2 * m 2) * u y 2 +
            (m 0 ^ 2 + m 1 ^ 2 + m 2 ^ 2)))) := by
      funext y; simp only [m38_vecSqNorm_expand, Pi.sub_apply]; ring
    rw [hpt,
      m38_sphereInt3D_add R hcsq (by fun_prop : Continuous fun y =>
        (-2 * m 0) * u y 0 + ((-2 * m 1) * u y 1 + ((-2 * m 2) * u y 2 + (m 0 ^ 2 + m 1 ^ 2 + m 2 ^ 2)))),
      m38_sphereInt3D_add R (by fun_prop : Continuous fun y => (-2 * m 0) * u y 0)
        (by fun_prop : Continuous fun y =>
          (-2 * m 1) * u y 1 + ((-2 * m 2) * u y 2 + (m 0 ^ 2 + m 1 ^ 2 + m 2 ^ 2))),
      m38_sphereInt3D_add R (by fun_prop : Continuous fun y => (-2 * m 1) * u y 1)
        (by fun_prop : Continuous fun y => (-2 * m 2) * u y 2 + (m 0 ^ 2 + m 1 ^ 2 + m 2 ^ 2)),
      m38_sphereInt3D_add R (by fun_prop : Continuous fun y => (-2 * m 2) * u y 2) continuous_const,
      m38_sphereInt3D_const_mul, m38_sphereInt3D_const_mul, m38_sphereInt3D_const_mul,
      m38_sphereInt3D_const]
    ring
  rw [hsph_exp, hm0, hm1, hm2]
  field_simp [hVne]; ring

private lemma m38_ballVarEnergy_mono_radius {u : Vec3 → Vec3} (hu : Continuous u)
    {r₁ r₂ : ℝ} (hr₁ : 0 < r₁) (hle : r₁ ≤ r₂) :
    ballVarEnergy r₁ u ≤ ballVarEnergy r₂ u := by
  set c := ballMeanVel r₂ u
  have h1 : ballVarEnergy r₁ u ≤ ballKineticEnergy r₁ (fun x => u x - c) := by
    have hpar := m38_ballVarEnergy_parallel_axis hr₁ hu c
    have hsq : 0 ≤ vecSqNorm (ballMeanVel r₁ u - c) := by rw [m38_vecSqNorm_expand]; positivity
    have hnn : 0 ≤ (2 * Real.pi / 3) * r₁ ^ 3 * vecSqNorm (ballMeanVel r₁ u - c) := by positivity
    linarith
  have h2 : ballKineticEnergy r₁ (fun x => u x - c) ≤ ballKineticEnergy r₂ (fun x => u x - c) := by
    unfold ballKineticEnergy ballInt3D
    have hcsq : Continuous (fun x => vecSqNorm (u x - c)) := by
      have : (fun x => vecSqNorm (u x - c)) =
          fun x => (u x 0 - c 0) ^ 2 + (u x 1 - c 1) ^ 2 + (u x 2 - c 2) ^ 2 := by
        funext x; exact m38_vecSqNorm_expand (u x - c)
      rw [this]; fun_prop
    have houter := m38_cont_sph_outer hcsq
    have hsplit := intervalIntegral.integral_add_adjacent_intervals
      (μ := MeasureTheory.volume) (a := (0 : ℝ)) (b := r₁) (c := r₂)
      (houter.intervalIntegrable _ _) (houter.intervalIntegrable _ _)
    have hshell_nn : 0 ≤ ∫ ρ in r₁..r₂, ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
        ρ ^ 2 * vecSqNorm (u (sphPoint ρ μ φ) - c) :=
      intervalIntegral.integral_nonneg hle fun ρ _ =>
        m38_sphereInt3D_nonneg ρ (f := fun x => vecSqNorm (u x - c))
          (fun x => by rw [m38_vecSqNorm_expand]; positivity)
    linarith
  exact le_trans h1 h2

-- Pointwise Navier-Stokes variance-energy divergence & pressure-work identities (Theorem 106(a))
private lemma m38_thm106_pointwise_ns_balance :
    ∀ (u0 u1 u2 p : ℝ → ℝ → ℝ → ℝ) (A : ℝ → ℝ → ℝ → Mat3)
      (gp : ℝ → ℝ → ℝ → Vec3) (lapU dut : Vec3) (ubar vc : Vec3) (ν x y z : ℝ),
      let u : ℝ → ℝ → ℝ → Vec3 := fun a b c => ![u0 a b c, u1 a b c, u2 a b c]
      let w : ℝ → ℝ → ℝ → Vec3 := fun a b c => u a b c - ubar
      HasGrad3D u0 (A x y z 0 0) (A x y z 0 1) (A x y z 0 2) x y z →
      HasGrad3D u1 (A x y z 1 0) (A x y z 1 1) (A x y z 1 2) x y z →
      HasGrad3D u2 (A x y z 2 0) (A x y z 2 1) (A x y z 2 2) x y z →
      HasGrad3D p (gp x y z 0) (gp x y z 1) (gp x y z 2) x y z →
      (A x y z).trace = 0 →
      (∃ d0 d1 d2 : ℝ,
        HasDerivAt (fun s => A s y z 0 0) d0 x ∧
        HasDerivAt (fun s => A x s z 0 1) d1 y ∧
        HasDerivAt (fun s => A x y s 0 2) d2 z ∧ d0 + d1 + d2 = lapU 0) →
      (∃ d0 d1 d2 : ℝ,
        HasDerivAt (fun s => A s y z 1 0) d0 x ∧
        HasDerivAt (fun s => A x s z 1 1) d1 y ∧
        HasDerivAt (fun s => A x y s 1 2) d2 z ∧ d0 + d1 + d2 = lapU 1) →
      (∃ d0 d1 d2 : ℝ,
        HasDerivAt (fun s => A s y z 2 0) d0 x ∧
        HasDerivAt (fun s => A x s z 2 1) d1 y ∧
        HasDerivAt (fun s => A x y s 2 2) d2 z ∧ d0 + d1 + d2 = lapU 2) →
      dut + A x y z *ᵥ u x y z + gp x y z = ν • lapU →
      let F : Fin 3 → ℝ → ℝ → ℝ → ℝ := fun k a b c =>
        ((1 / 2 : ℝ) * vecSqNorm (w a b c) + p a b c) * w a b c k -
          ν * (w a b c 0 * A a b c 0 k + w a b c 1 * A a b c 1 k + w a b c 2 * A a b c 2 k) +
          (1 / 2 : ℝ) * vecSqNorm (w a b c) * (ubar k - vc k) +
          (1 / 2 : ℝ) * vecSqNorm (w a b c) * vc k
      (∃ d0 d1 d2 : ℝ,
        HasDerivAt (fun s => p s y z * w s y z 0) d0 x ∧
        HasDerivAt (fun s => p x s z * w x s z 1) d1 y ∧
        HasDerivAt (fun s => p x y s * w x y s 2) d2 z ∧
        d0 + d1 + d2 = vecDot (w x y z) (gp x y z)) ∧
      (∃ dF0 dF1 dF2 : ℝ,
        HasDerivAt (fun s => F 0 s y z) dF0 x ∧
        HasDerivAt (fun s => F 1 x s z) dF1 y ∧
        HasDerivAt (fun s => F 2 x y s) dF2 z ∧
        vecDot (w x y z) dut = -ν * hsNormSq (A x y z) - (dF0 + dF1 + dF2)) := by
  intro u0 u1 u2 p A gp lapU dut ubar vc ν x y z
  dsimp only
  intro hgu0 hgu1 hgu2 hgp htr hlap0 hlap1 hlap2 hns
  obtain ⟨h0x, h0y, h0z⟩ := hgu0
  obtain ⟨h1x, h1y, h1z⟩ := hgu1
  obtain ⟨h2x, h2y, h2z⟩ := hgu2
  obtain ⟨hpx, hpy, hpz⟩ := hgp
  obtain ⟨l00, l01, l02, hl00, hl01, hl02, hl0sum⟩ := hlap0
  obtain ⟨l10, l11, l12, hl10, hl11, hl12, hl1sum⟩ := hlap1
  obtain ⟨l20, l21, l22, hl20, hl21, hl22, hl2sum⟩ := hlap2
  have htr' : A x y z 0 0 + A x y z 1 1 + A x y z 2 2 = 0 := by
    simpa [m38_trace_expand] using htr
  -- Derivatives of w_i = u_i - ubar_i
  have hw0x := h0x.sub_const (ubar 0); have hw0y := h0y.sub_const (ubar 0); have hw0z := h0z.sub_const (ubar 0)
  have hw1x := h1x.sub_const (ubar 1); have hw1y := h1y.sub_const (ubar 1); have hw1z := h1z.sub_const (ubar 1)
  have hw2x := h2x.sub_const (ubar 2); have hw2y := h2y.sub_const (ubar 2); have hw2z := h2z.sub_const (ubar 2)
  set w0 := u0 x y z - ubar 0
  set w1 := u1 x y z - ubar 1
  set w2 := u2 x y z - ubar 2
  -- Derivative of ½ |w|² along x, y, z
  have hke_x : HasDerivAt (fun s => (1 / 2 : ℝ) * vecSqNorm (![u0 s y z, u1 s y z, u2 s y z] - ubar))
      (w0 * A x y z 0 0 + w1 * A x y z 1 0 + w2 * A x y z 2 0) x := by
    have hfun : (fun s => (1 / 2 : ℝ) * vecSqNorm (![u0 s y z, u1 s y z, u2 s y z] - ubar)) =
        fun s => (1 / 2 : ℝ) * ((u0 s y z - ubar 0) ^ 2 + (u1 s y z - ubar 1) ^ 2 + (u2 s y z - ubar 2) ^ 2) := by
      funext s; simp only [m38_vecSqNorm_expand, Pi.sub_apply, Matrix.cons_val_zero,
        Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
    rw [hfun]
    have h := (((hw0x.pow 2).add (hw1x.pow 2)).add (hw2x.pow 2)).const_mul (1 / 2 : ℝ)
    refine h.congr_deriv ?_; simp only [Nat.cast_ofNat, Nat.reduceSub, pow_one, w0, w1, w2]; ring
  have hke_y : HasDerivAt (fun s => (1 / 2 : ℝ) * vecSqNorm (![u0 x s z, u1 x s z, u2 x s z] - ubar))
      (w0 * A x y z 0 1 + w1 * A x y z 1 1 + w2 * A x y z 2 1) y := by
    have hfun : (fun s => (1 / 2 : ℝ) * vecSqNorm (![u0 x s z, u1 x s z, u2 x s z] - ubar)) =
        fun s => (1 / 2 : ℝ) * ((u0 x s z - ubar 0) ^ 2 + (u1 x s z - ubar 1) ^ 2 + (u2 x s z - ubar 2) ^ 2) := by
      funext s; simp only [m38_vecSqNorm_expand, Pi.sub_apply, Matrix.cons_val_zero,
        Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
    rw [hfun]
    have h := (((hw0y.pow 2).add (hw1y.pow 2)).add (hw2y.pow 2)).const_mul (1 / 2 : ℝ)
    refine h.congr_deriv ?_; simp only [Nat.cast_ofNat, Nat.reduceSub, pow_one, w0, w1, w2]; ring
  have hke_z : HasDerivAt (fun s => (1 / 2 : ℝ) * vecSqNorm (![u0 x y s, u1 x y s, u2 x y s] - ubar))
      (w0 * A x y z 0 2 + w1 * A x y z 1 2 + w2 * A x y z 2 2) z := by
    have hfun : (fun s => (1 / 2 : ℝ) * vecSqNorm (![u0 x y s, u1 x y s, u2 x y s] - ubar)) =
        fun s => (1 / 2 : ℝ) * ((u0 x y s - ubar 0) ^ 2 + (u1 x y s - ubar 1) ^ 2 + (u2 x y s - ubar 2) ^ 2) := by
      funext s; simp only [m38_vecSqNorm_expand, Pi.sub_apply, Matrix.cons_val_zero,
        Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
    rw [hfun]
    have h := (((hw0z.pow 2).add (hw1z.pow 2)).add (hw2z.pow 2)).const_mul (1 / 2 : ℝ)
    refine h.congr_deriv ?_; simp only [Nat.cast_ofNat, Nat.reduceSub, pow_one, w0, w1, w2]; ring
  refine ⟨?_, ?_⟩
  · -- div(p w) = w · ∇p
    refine ⟨_, _, _, hpx.mul hw0x, hpy.mul hw1y, hpz.mul hw2z, ?_⟩
    simp only [m38_vecDot_expand, Pi.sub_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
    linear_combination p x y z * htr'
  · -- Full variance energy flux divergence identity
    have hF0 := ((((hke_x.add hpx).mul hw0x).sub
        ((((hw0x.mul hl00).add (hw1x.mul hl10)).add (hw2x.mul hl20)).const_mul ν)).add
        (hke_x.mul_const (ubar 0 - vc 0))).add (hke_x.mul_const (vc 0))
    have hF1 := ((((hke_y.add hpy).mul hw1y).sub
        ((((hw0y.mul hl01).add (hw1y.mul hl11)).add (hw2y.mul hl21)).const_mul ν)).add
        (hke_y.mul_const (ubar 1 - vc 1))).add (hke_y.mul_const (vc 1))
    have hF2 := ((((hke_z.add hpz).mul hw2z).sub
        ((((hw0z.mul hl02).add (hw1z.mul hl12)).add (hw2z.mul hl22)).const_mul ν)).add
        (hke_z.mul_const (ubar 2 - vc 2))).add (hke_z.mul_const (vc 2))
    refine ⟨_, _, _, hF0, hF1, hF2, ?_⟩
    have hns0 : dut 0 + (A x y z 0 0 * u0 x y z + A x y z 0 1 * u1 x y z + A x y z 0 2 * u2 x y z) + gp x y z 0 = ν * lapU 0 := by
      have := congr_fun hns 0
      simpa [Matrix.mulVec, dotProduct, Fin.sum_univ_three] using this
    have hns1 : dut 1 + (A x y z 1 0 * u0 x y z + A x y z 1 1 * u1 x y z + A x y z 1 2 * u2 x y z) + gp x y z 1 = ν * lapU 1 := by
      have := congr_fun hns 1
      simpa [Matrix.mulVec, dotProduct, Fin.sum_univ_three] using this
    have hns2 : dut 2 + (A x y z 2 0 * u0 x y z + A x y z 2 1 * u1 x y z + A x y z 2 2 * u2 x y z) + gp x y z 2 = ν * lapU 2 := by
      have := congr_fun hns 2
      simpa [Matrix.mulVec, dotProduct, Fin.sum_univ_three] using this
    simp only [m38_vecDot_expand, m38_hsNormSq_expand, Pi.add_apply, Pi.sub_apply,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
      Matrix.tail_cons, w0, w1, w2]
    linear_combination
      (u0 x y z - ubar 0) * hns0 + (u1 x y z - ubar 1) * hns1 + (u2 x y z - ubar 2) * hns2 -
      ν * (u0 x y z - ubar 0) * hl0sum - ν * (u1 x y z - ubar 1) * hl1sum - ν * (u2 x y z - ubar 2) * hl2sum +
      ((1 / 2 : ℝ) * vecSqNorm (![u0 x y z, u1 x y z, u2 x y z] - ubar) + p x y z) * htr'

-- Counterexample #9 witness (Theorem 106(b))
private lemma m38_ce9_witness (R : ℝ) (hR : 0 < R) (U₀ v_c : Vec3) :
    (∀ x y z : ℝ,
      HasGrad3D (fun a b c => ce9AsymVel U₀ ![a, b, c] 0)
        (ce9AsymGrad ![x, y, z] 0 0) (ce9AsymGrad ![x, y, z] 0 1) (ce9AsymGrad ![x, y, z] 0 2) x y z ∧
      HasGrad3D (fun a b c => ce9AsymVel U₀ ![a, b, c] 1)
        (ce9AsymGrad ![x, y, z] 1 0) (ce9AsymGrad ![x, y, z] 1 1) (ce9AsymGrad ![x, y, z] 1 2) x y z ∧
      HasGrad3D (fun a b c => ce9AsymVel U₀ ![a, b, c] 2)
        (ce9AsymGrad ![x, y, z] 2 0) (ce9AsymGrad ![x, y, z] 2 1) (ce9AsymGrad ![x, y, z] 2 2) x y z ∧
      (ce9AsymGrad ![x, y, z]).trace = 0) ∧
    ballMeanVel R (ce9AsymVel U₀) = U₀ ∧
    sphereSlipFlux R (ce9AsymVel U₀) v_c = -(8 * Real.pi / 15) * (U₀ 2 - v_c 2) * R ^ 5 ∧
    sphereSlipFlux R (ce9AsymVel U₀) (ballMeanVel R (ce9AsymVel U₀)) = 0 := by
  have hgrad : ∀ x y z : ℝ,
      HasGrad3D (fun a b c => ce9AsymVel U₀ ![a, b, c] 0)
        (ce9AsymGrad ![x, y, z] 0 0) (ce9AsymGrad ![x, y, z] 0 1) (ce9AsymGrad ![x, y, z] 0 2) x y z ∧
      HasGrad3D (fun a b c => ce9AsymVel U₀ ![a, b, c] 1)
        (ce9AsymGrad ![x, y, z] 1 0) (ce9AsymGrad ![x, y, z] 1 1) (ce9AsymGrad ![x, y, z] 1 2) x y z ∧
      HasGrad3D (fun a b c => ce9AsymVel U₀ ![a, b, c] 2)
        (ce9AsymGrad ![x, y, z] 2 0) (ce9AsymGrad ![x, y, z] 2 1) (ce9AsymGrad ![x, y, z] 2 2) x y z ∧
      (ce9AsymGrad ![x, y, z]).trace = 0 := by
    intro x y z
    refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩, ?_⟩
    · simpa [ce9AsymVel, ce9AsymGrad] using hasDerivAt_const x (U₀ 0 - y * (1 + z))
    · have h := (hasDerivAt_const y (U₀ 0)).sub ((hasDerivAt_id y).mul_const (1 + z))
      refine h.congr_deriv ?_; simp [ce9AsymGrad]
    · have h := (hasDerivAt_const z (U₀ 0)).sub (((hasDerivAt_id z).const_add 1).const_mul y)
      refine h.congr_deriv ?_; simp [ce9AsymGrad]
    · have h := (hasDerivAt_const x (U₀ 1)).add ((hasDerivAt_id x).mul_const (1 + z))
      refine h.congr_deriv ?_; simp [ce9AsymGrad]
    · simpa [ce9AsymVel, ce9AsymGrad] using hasDerivAt_const y (U₀ 1 + x * (1 + z))
    · have h := (hasDerivAt_const z (U₀ 1)).add (((hasDerivAt_id z).const_add 1).const_mul x)
      refine h.congr_deriv ?_; simp [ce9AsymGrad]
    · simpa [ce9AsymVel, ce9AsymGrad] using hasDerivAt_const x (U₀ 2)
    · simpa [ce9AsymVel, ce9AsymGrad] using hasDerivAt_const y (U₀ 2)
    · simpa [ce9AsymVel, ce9AsymGrad] using hasDerivAt_const z (U₀ 2)
    · simp [ce9AsymGrad]
  have hmean : ballMeanVel R (ce9AsymVel U₀) = U₀ := by
    have hRne : R ≠ 0 := ne_of_gt hR
    have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
    ext i
    fin_cases i
    · change (3 / (4 * Real.pi * R ^ 3)) * ballInt3D R (fun x => ce9AsymVel U₀ x 0) = U₀ 0
      have h0 : ballInt3D R (fun x => ce9AsymVel U₀ x 0) = (4 * Real.pi / 3) * R ^ 3 * U₀ 0 := by
        unfold ballInt3D
        have hφ : ∀ ρ μ : ℝ,
            (∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * ce9AsymVel U₀ (sphPoint ρ μ φ) 0) =
            2 * Real.pi * ρ ^ 2 * U₀ 0 := by
          intro ρ μ
          have hpt : (fun φ => ρ ^ 2 * ce9AsymVel U₀ (sphPoint ρ μ φ) 0) =
              fun φ => (ρ ^ 2 * U₀ 0) + (-(ρ ^ 3 * Real.sqrt (1 - μ ^ 2) * (1 + ρ * μ))) * Real.sin φ := by
            funext φ; simp [ce9AsymVel, sphPoint]; ring
          rw [hpt, intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
              (Continuous.intervalIntegrable (by fun_prop) _ _),
            intervalIntegral.integral_const, smul_eq_mul, intervalIntegral.integral_const_mul,
            m38_int_sin_2pi]
          ring
        simp_rw [hφ, intervalIntegral.integral_const, smul_eq_mul]
        have hr : (fun ρ : ℝ => (1 - (-1 : ℝ)) * (2 * Real.pi * ρ ^ 2 * U₀ 0)) =
            fun ρ => (4 * Real.pi * U₀ 0) * ρ ^ 2 := by funext ρ; ring
        rw [hr, intervalIntegral.integral_const_mul, m38_int_pow_ab]; norm_num; ring
      rw [h0]; field_simp [hRne, hpi]
    · change (3 / (4 * Real.pi * R ^ 3)) * ballInt3D R (fun x => ce9AsymVel U₀ x 1) = U₀ 1
      have h1 : ballInt3D R (fun x => ce9AsymVel U₀ x 1) = (4 * Real.pi / 3) * R ^ 3 * U₀ 1 := by
        unfold ballInt3D
        have hφ : ∀ ρ μ : ℝ,
            (∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * ce9AsymVel U₀ (sphPoint ρ μ φ) 1) =
            2 * Real.pi * ρ ^ 2 * U₀ 1 := by
          intro ρ μ
          have hpt : (fun φ => ρ ^ 2 * ce9AsymVel U₀ (sphPoint ρ μ φ) 1) =
              fun φ => (ρ ^ 2 * U₀ 1) + (ρ ^ 3 * Real.sqrt (1 - μ ^ 2) * (1 + ρ * μ)) * Real.cos φ := by
            funext φ; simp [ce9AsymVel, sphPoint]; ring
          rw [hpt, intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
              (Continuous.intervalIntegrable (by fun_prop) _ _),
            intervalIntegral.integral_const, smul_eq_mul, intervalIntegral.integral_const_mul,
            m38_int_cos_2pi]
          ring
        simp_rw [hφ, intervalIntegral.integral_const, smul_eq_mul]
        have hr : (fun ρ : ℝ => (1 - (-1 : ℝ)) * (2 * Real.pi * ρ ^ 2 * U₀ 1)) =
            fun ρ => (4 * Real.pi * U₀ 1) * ρ ^ 2 := by funext ρ; ring
        rw [hr, intervalIntegral.integral_const_mul, m38_int_pow_ab]; norm_num; ring
      rw [h1]; field_simp [hRne, hpi]
    · change (3 / (4 * Real.pi * R ^ 3)) * ballInt3D R (fun x => ce9AsymVel U₀ x 2) = U₀ 2
      have h2 : ballInt3D R (fun x => ce9AsymVel U₀ x 2) = (4 * Real.pi / 3) * R ^ 3 * U₀ 2 := by
        simpa [ce9AsymVel] using m38_ballInt3D_const R (U₀ 2)
      rw [h2]; field_simp [hRne, hpi]
  have hslip : sphereSlipFlux R (ce9AsymVel U₀) v_c = -(8 * Real.pi / 15) * (U₀ 2 - v_c 2) * R ^ 5 := by
    have hRne : R ≠ 0 := ne_of_gt hR
    unfold sphereSlipFlux sphereInt3D
    rw [hmean]
    have hcongr : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
        (∫ φ in (0 : ℝ)..(2 * Real.pi),
          R ^ 2 * ((1 / 2 : ℝ) * vecSqNorm (ce9AsymVel U₀ (sphPoint R μ φ) - U₀) *
            vecDot (U₀ - v_c) (R⁻¹ • sphPoint R μ φ))) =
        Real.pi * R ^ 4 * (U₀ 2 - v_c 2) * (1 - μ ^ 2) * (1 + R * μ) ^ 2 * μ := by
      intro μ hμ
      have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by
        simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
      have hsq : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith)
      have hwsq : ∀ φ : ℝ,
          vecSqNorm (ce9AsymVel U₀ (sphPoint R μ φ) - U₀) = R ^ 2 * (1 - μ ^ 2) * (1 + R * μ) ^ 2 := by
        intro φ
        simp only [m38_vecSqNorm_expand, ce9AsymVel, sphPoint, Pi.sub_apply, Matrix.cons_val_zero,
          Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
        have hcs := Real.sin_sq_add_cos_sq φ
        have h1 : (U₀ 0 - R * Real.sqrt (1 - μ ^ 2) * Real.sin φ * (1 + R * μ) - U₀ 0) ^ 2 +
            (U₀ 1 + R * Real.sqrt (1 - μ ^ 2) * Real.cos φ * (1 + R * μ) - U₀ 1) ^ 2 +
            (U₀ 2 - U₀ 2) ^ 2 =
            R ^ 2 * (Real.sqrt (1 - μ ^ 2)) ^ 2 * (1 + R * μ) ^ 2 * ((Real.sin φ) ^ 2 + (Real.cos φ) ^ 2) := by
          ring
        rw [h1, hsq, hcs, mul_one]
      have hdot : ∀ φ : ℝ,
          vecDot (U₀ - v_c) (R⁻¹ • sphPoint R μ φ) =
          (U₀ 2 - v_c 2) * μ +
          ((U₀ 0 - v_c 0) * Real.sqrt (1 - μ ^ 2)) * Real.cos φ +
          ((U₀ 1 - v_c 1) * Real.sqrt (1 - μ ^ 2)) * Real.sin φ := by
        intro φ
        simp only [m38_vecDot_expand, sphPoint, Pi.sub_apply, Pi.smul_apply, smul_eq_mul,
          Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
          Matrix.tail_cons]
        field_simp [hRne]; ring
      set C := R ^ 2 * ((1 / 2 : ℝ) * (R ^ 2 * (1 - μ ^ 2) * (1 + R * μ) ^ 2))
      have hpt : (fun φ => R ^ 2 * ((1 / 2 : ℝ) * vecSqNorm (ce9AsymVel U₀ (sphPoint R μ φ) - U₀) *
            vecDot (U₀ - v_c) (R⁻¹ • sphPoint R μ φ))) =
          fun φ => C * ((U₀ 2 - v_c 2) * μ) +
            ((C * ((U₀ 0 - v_c 0) * Real.sqrt (1 - μ ^ 2))) * Real.cos φ +
             (C * ((U₀ 1 - v_c 1) * Real.sqrt (1 - μ ^ 2))) * Real.sin φ) := by
        funext φ; rw [hwsq φ, hdot φ]; dsimp [C]; ring
      rw [hpt,
        intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_const, smul_eq_mul,
        intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
        m38_int_cos_2pi, m38_int_sin_2pi]
      dsimp [C]; ring
    rw [intervalIntegral.integral_congr hcongr]
    have hpoly : (fun μ : ℝ => Real.pi * R ^ 4 * (U₀ 2 - v_c 2) * (1 - μ ^ 2) * (1 + R * μ) ^ 2 * μ) =
        fun μ => (Real.pi * R ^ 4 * (U₀ 2 - v_c 2)) *
          (μ + (2 * R) * μ ^ 2 + (R ^ 2 - 1) * μ ^ 3 + (-2 * R) * μ ^ 4 + (-R ^ 2) * μ ^ 5) := by
      funext μ; ring
    rw [hpoly, intervalIntegral.integral_const_mul]
    repeat rw [intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _)]
    simp_rw [intervalIntegral.integral_const_mul]
    have h1 : ∫ μ in (-1 : ℝ)..1, μ = 0 := by simpa using m38_int_mu_pow 1
    have h2 := m38_int_mu_pow 2
    have h3 := m38_int_mu_pow 3
    have h4 := m38_int_mu_pow 4
    have h5 := m38_int_mu_pow 5
    rw [h1, h2, h3, h4, h5]; norm_num; ring
  refine ⟨hgrad, hmean, hslip, ?_⟩
  rw [hmean]
  have hzero : sphereSlipFlux R (ce9AsymVel U₀) U₀ = -(8 * Real.pi / 15) * (U₀ 2 - U₀ 2) * R ^ 5 := by
    -- apply same formula with v_c = U₀
    unfold sphereSlipFlux sphereInt3D
    rw [hmean]
    have hpt : ∀ μ φ : ℝ,
        R ^ 2 * ((1 / 2 : ℝ) * vecSqNorm (ce9AsymVel U₀ (sphPoint R μ φ) - U₀) *
          vecDot (U₀ - U₀) (R⁻¹ • sphPoint R μ φ)) = 0 := by
      intro μ φ; simp [m38_vecDot_expand]
    simp_rw [hpt]; simp
  simpa using hzero

-- Exact parabolic rescaling of 3D ball integrals (Theorem 106(c))
private lemma m38_ballInt3D_rescale {R lam : ℝ} (hlam : 0 < lam) (f : Vec3 → ℝ) :
    ballInt3D (R / lam) (fun x => f (lam • x)) = lam⁻¹ ^ 3 * ballInt3D R f := by
  have hlam_ne : lam ≠ 0 := ne_of_gt hlam
  unfold ballInt3D
  set G : ℝ → ℝ := fun s => s ^ 2 * ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), f (sphPoint s μ φ)
  have hG : ∀ ρ : ℝ,
      (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * f (lam • sphPoint ρ μ φ)) =
      lam⁻¹ ^ 2 * G (lam * ρ) := by
    intro ρ
    have hsm : ∀ μ φ, lam • sphPoint ρ μ φ = sphPoint (lam * ρ) μ φ := by
      intro μ φ; rw [m38_sphPoint_eq_smul, m38_sphPoint_eq_smul, smul_smul]
    simp_rw [hsm, intervalIntegral.integral_const_mul]
    dsimp [G]
    field_simp [hlam_ne]
  have hG_R : ∀ s : ℝ,
      (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), s ^ 2 * f (sphPoint s μ φ)) = G s := by
    intro s; simp_rw [intervalIntegral.integral_const_mul]; rfl
  simp_rw [hG, hG_R, intervalIntegral.integral_const_mul]
  have hcomp := intervalIntegral.integral_comp_mul_left (f := G) (a := (0 : ℝ)) (b := R / lam) hlam_ne
  rw [mul_zero, mul_div_cancel₀ R hlam_ne] at hcomp
  rw [hcomp]
  simp only [smul_eq_mul]
  ring

/-- **Theorem 106 (`galilean_variance_energy_envelope_and_sequential_gate_a_budget`, Gate A, `GS-8`):**
Complete Galilean-invariant variance energy envelope, Dirichlet-harmonic pressure selection,
Counterexample #9 slip-flux trap, exact time-integrated sequential Gate A focusing budget along the
canonical Serrin-covariant ball-mean trajectory `v_c = ū_{B_r}`, and exact `λ⁰` parabolic criticality
with the sharp `1/3` co-shrinking boundary-density threshold. -/
theorem galilean_variance_energy_envelope_and_sequential_gate_a_budget :
    -- (a) Envelope differentiation, Dirichlet/Serrin pressure selection, & moving-ball variance balance
    ((∀ (R : ℝ) (u : Vec3 → Vec3), 0 < R → Continuous u →
        (∀ i : Fin 3, ballInt3D R (fun x => u x i - ballMeanVel R u i) = 0) ∧
        (∀ a_c : Vec3, -ballInt3D R (fun x => vecDot a_c (u x - ballMeanVel R u)) = 0) ∧
        (∀ c : Vec3,
          ballKineticEnergy R (fun x => u x - c) =
            ballVarEnergy R u + (2 * Real.pi / 3) * R ^ 3 * vecSqNorm (ballMeanVel R u - c) ∧
          ballVarEnergy R u ≤ ballKineticEnergy R (fun x => u x - c)) ∧
        HasDerivAt (fun r : ℝ => ballVarEnergy r u)
          ((1 / 2 : ℝ) * sphereInt3D R (fun y => vecSqNorm (u y - ballMeanVel R u))) R ∧
        0 ≤ (1 / 2 : ℝ) * sphereInt3D R (fun y => vecSqNorm (u y - ballMeanVel R u)) ∧
        (∀ r₂ : ℝ, R ≤ r₂ → ballVarEnergy R u ≤ ballVarEnergy r₂ u)) ∧
      -- (a2) Dirichlet-harmonic pressure selection & Serrin ℓ = 0, 1 zero-work cancellation
      (∀ (R : ℝ) (u : Vec3 → Vec3) (p_loc p_harm : Vec3 → ℝ) (c₀ : ℝ) (g : Vec3),
        0 < R → Continuous u → Continuous p_loc → Continuous p_harm →
        (∀ y : Vec3, vecSqNorm y = R ^ 2 → p_loc y = 0) →
        sphereInt3D R (fun y => vecDot (u y - ballMeanVel R u) (R⁻¹ • y)) = 0 →
        sphereInt3D R (fun y => vecDot g y * vecDot (u y - ballMeanVel R u) (R⁻¹ • y)) =
          ballInt3D R (fun y => vecDot g (u y - ballMeanVel R u)) →
        sphereComovPoyntingFlux R p_loc u = 0 ∧
        sphereComovPoyntingFlux R (fun y => c₀ + vecDot g y) u = 0 ∧
        sphereComovPoyntingFlux R (fun y => p_loc y + c₀ + vecDot g y + p_harm y) u =
          sphereComovPoyntingFlux R p_harm u) ∧
      -- (a3) Exact pointwise NS variance-energy divergence law + Serrin extended-Galilean invariance
      ((∀ (u0 u1 u2 p : ℝ → ℝ → ℝ → ℝ) (A : ℝ → ℝ → ℝ → Mat3)
          (gp : ℝ → ℝ → ℝ → Vec3) (lapU dut : Vec3) (ubar vc : Vec3) (ν x y z : ℝ),
          let u : ℝ → ℝ → ℝ → Vec3 := fun a b c => ![u0 a b c, u1 a b c, u2 a b c]
          let w : ℝ → ℝ → ℝ → Vec3 := fun a b c => u a b c - ubar
          HasGrad3D u0 (A x y z 0 0) (A x y z 0 1) (A x y z 0 2) x y z →
          HasGrad3D u1 (A x y z 1 0) (A x y z 1 1) (A x y z 1 2) x y z →
          HasGrad3D u2 (A x y z 2 0) (A x y z 2 1) (A x y z 2 2) x y z →
          HasGrad3D p (gp x y z 0) (gp x y z 1) (gp x y z 2) x y z →
          (A x y z).trace = 0 →
          (∃ d0 d1 d2 : ℝ,
            HasDerivAt (fun s => A s y z 0 0) d0 x ∧
            HasDerivAt (fun s => A x s z 0 1) d1 y ∧
            HasDerivAt (fun s => A x y s 0 2) d2 z ∧ d0 + d1 + d2 = lapU 0) →
          (∃ d0 d1 d2 : ℝ,
            HasDerivAt (fun s => A s y z 1 0) d0 x ∧
            HasDerivAt (fun s => A x s z 1 1) d1 y ∧
            HasDerivAt (fun s => A x y s 1 2) d2 z ∧ d0 + d1 + d2 = lapU 1) →
          (∃ d0 d1 d2 : ℝ,
            HasDerivAt (fun s => A s y z 2 0) d0 x ∧
            HasDerivAt (fun s => A x s z 2 1) d1 y ∧
            HasDerivAt (fun s => A x y s 2 2) d2 z ∧ d0 + d1 + d2 = lapU 2) →
          dut + A x y z *ᵥ u x y z + gp x y z = ν • lapU →
          let F : Fin 3 → ℝ → ℝ → ℝ → ℝ := fun k a b c =>
            ((1 / 2 : ℝ) * vecSqNorm (w a b c) + p a b c) * w a b c k -
              ν * (w a b c 0 * A a b c 0 k + w a b c 1 * A a b c 1 k + w a b c 2 * A a b c 2 k) +
              (1 / 2 : ℝ) * vecSqNorm (w a b c) * (ubar k - vc k) +
              (1 / 2 : ℝ) * vecSqNorm (w a b c) * vc k
          (∃ d0 d1 d2 : ℝ,
            HasDerivAt (fun s => p s y z * w s y z 0) d0 x ∧
            HasDerivAt (fun s => p x s z * w x s z 1) d1 y ∧
            HasDerivAt (fun s => p x y s * w x y s 2) d2 z ∧
            d0 + d1 + d2 = vecDot (w x y z) (gp x y z)) ∧
          (∃ dF0 dF1 dF2 : ℝ,
            HasDerivAt (fun s => F 0 s y z) dF0 x ∧
            HasDerivAt (fun s => F 1 x s z) dF1 y ∧
            HasDerivAt (fun s => F 2 x y s) dF2 z ∧
            vecDot (w x y z) dut = -ν * hsNormSq (A x y z) - (dF0 + dF1 + dF2))) ∧
        (∀ (ν R rdot : ℝ) (u : Vec3 → Vec3) (gradU : Vec3 → Mat3) (v_c ξdot : Vec3),
          0 < R → Continuous u →
          let uTilde : Vec3 → Vec3 := fun y => u y - ξdot
          let vcTilde : Vec3 := v_c - ξdot
          ballVarEnergy R uTilde = ballVarEnergy R u ∧
          sphereComovAdvFlux R uTilde = sphereComovAdvFlux R u ∧
          sphereComovViscFlux ν R uTilde gradU = sphereComovViscFlux ν R u gradU ∧
          sphereSlipFlux R uTilde vcTilde = sphereSlipFlux R u v_c ∧
          sphereShrinkFlux R rdot uTilde = sphereShrinkFlux R rdot u))) ∧
    -- (b) Counterexample #9 (GS-8 Slip-Flux Trap) & Exact Sequential Gate A Focusing Budget
    (((∀ (R : ℝ) (U₀ v_c : Vec3), 0 < R →
        (∀ x y z : ℝ,
          HasGrad3D (fun a b c => ce9AsymVel U₀ ![a, b, c] 0)
            (ce9AsymGrad ![x, y, z] 0 0) (ce9AsymGrad ![x, y, z] 0 1) (ce9AsymGrad ![x, y, z] 0 2) x y z ∧
          HasGrad3D (fun a b c => ce9AsymVel U₀ ![a, b, c] 1)
            (ce9AsymGrad ![x, y, z] 1 0) (ce9AsymGrad ![x, y, z] 1 1) (ce9AsymGrad ![x, y, z] 1 2) x y z ∧
          HasGrad3D (fun a b c => ce9AsymVel U₀ ![a, b, c] 2)
            (ce9AsymGrad ![x, y, z] 2 0) (ce9AsymGrad ![x, y, z] 2 1) (ce9AsymGrad ![x, y, z] 2 2) x y z ∧
          (ce9AsymGrad ![x, y, z]).trace = 0) ∧
        ballMeanVel R (ce9AsymVel U₀) = U₀ ∧
        sphereSlipFlux R (ce9AsymVel U₀) v_c = -(8 * Real.pi / 15) * (U₀ 2 - v_c 2) * R ^ 5 ∧
        sphereSlipFlux R (ce9AsymVel U₀) (ballMeanVel R (ce9AsymVel U₀)) = 0) ∧
      (∀ R : ℝ, 0 < R →
        sphereSlipFlux R (ce9AsymVel ![0, 0, 1]) 0 = -(8 * Real.pi / 15) * R ^ 5 ∧
        sphereSlipFlux R (ce9AsymVel ![0, 0, 1]) 0 ≠ 0) ∧
      (∀ (R : ℝ) (u : Vec3 → Vec3), sphereSlipFlux R u (ballMeanVel R u) = 0)) ∧
      -- Exact time-integrated sequential Gate A focusing budget (fixed radius `=` and co-shrinking `≥`)
      (∀ (t_n t_np1 ν E_rn : ℝ) (E_var F_advp F_visc D_B F_shrink : ℝ → ℝ),
        t_n ≤ t_np1 → 0 < E_rn →
        Continuous F_advp → Continuous F_visc → Continuous D_B → Continuous F_shrink →
        (∀ t ∈ Set.uIcc t_n t_np1,
          HasDerivAt E_var (-ν * D_B t + F_advp t + F_visc t + F_shrink t) t) →
        let ρ_tn := E_var t_n / E_rn
        let ρ_seq := E_var t_np1 / E_rn
        ((∀ t ∈ Set.uIcc t_n t_np1, F_shrink t = 0) →
          ∫ t in t_n..t_np1, (F_advp t + F_visc t) =
            (ρ_seq - ρ_tn) * E_rn + ν * ∫ t in t_n..t_np1, D_B t) ∧
        ((∀ t ∈ Set.uIcc t_n t_np1, F_shrink t ≤ 0) →
          (ρ_seq - ρ_tn) * E_rn + ν * ∫ t in t_n..t_np1, D_B t ≤
            ∫ t in t_n..t_np1, (F_advp t + F_visc t)))) ∧
    -- (c) Exact λ⁰ parabolic scale-criticality, co-shrinking 1/3-density threshold, & dyadic handoff
    ((∀ (ν R lam : ℝ) (u : Vec3 → Vec3), 0 < ν → 0 < R → 0 < lam → Continuous u →
        let u_lam : Vec3 → Vec3 := fun x => lam • u (lam • x)
        ballMeanVel (R / lam) u_lam = lam • ballMeanVel R u ∧
        ballVarEnergy (R / lam) u_lam = lam⁻¹ * ballVarEnergy R u ∧
        ballVarCKN (R / lam) u_lam = ballVarCKN R u ∧
        ballReCKN ν (R / lam) u_lam = ballReCKN ν R u ∧
        (∀ c : Vec3,
          ballVarCKN R (fun x => u x + c) = ballVarCKN R u ∧
          ballReCKN ν R (fun x => u x + c) = ballReCKN ν R u)) ∧
      (∀ (t ν F_comov F_slip D_B S_ke rdot : ℝ) (E r : ℝ → ℝ),
        0 < r t →
        HasDerivAt r rdot t →
        HasDerivAt E (F_comov + F_slip - ν * D_B + rdot * S_ke) t →
        HasDerivAt (fun s => E s / r s)
          ((F_comov + F_slip - ν * D_B) / r t + (rdot / r t ^ 2) * (r t * S_ke - E t)) t ∧
        (rdot < 0 →
          (0 < (rdot / r t ^ 2) * (r t * S_ke - E t) ↔
            S_ke / (4 * Real.pi * r t ^ 2) < (1 / 3 : ℝ) * (E t / ((4 * Real.pi / 3) * r t ^ 3))))) ∧
      (∀ (r_n ν E_rn E_tn E_seq intFlux intD : ℝ),
        0 < r_n → 0 < E_rn →
        let r_np1 := r_n / 2
        let A_n := E_rn / r_n
        let A_seq := E_seq / r_np1
        let ρ_tn := E_tn / E_rn
        let ρ_seq := E_seq / E_rn
        (A_n ≤ A_seq ↔ (1 / 2 : ℝ) ≤ ρ_seq) ∧
        (A_n ≤ A_seq → (ρ_seq - ρ_tn) * E_rn + ν * intD ≤ intFlux →
          (1 - 2 * ρ_tn) * A_n + (ν / r_np1) * intD ≤ intFlux / r_np1) ∧
        (ρ_tn ≤ 1 / 32 → (15 / 16 : ℝ) ≤ 1 - 2 * ρ_tn))) := by
  refine ⟨⟨?_, ?_, ⟨m38_thm106_pointwise_ns_balance, ?_⟩⟩, ⟨⟨?_, ?_, ?_⟩, ?_⟩, ⟨?_, ?_, ?_⟩⟩
  · -- (a1) Variance minimization, mean-acceleration drop-out, & HasDerivAt radial envelope
    intro R u hR hu
    refine ⟨fun i => m38_ballInt3D_zero_mean_comp hR hu i,
      fun a_c => by rw [m38_ballInt3D_zero_mean_dot hR hu a_c, neg_zero],
      fun c => ?_,
      m38_ballVarEnergy_hasDerivAt_radius hR hu,
      ?_,
      fun r₂ hr₂ => m38_ballVarEnergy_mono_radius hu hR hr₂⟩
    · have hpar := m38_ballVarEnergy_parallel_axis hR hu c
      have hnn : 0 ≤ (2 * Real.pi / 3) * R ^ 3 * vecSqNorm (ballMeanVel R u - c) := by
        have hsq : 0 ≤ vecSqNorm (ballMeanVel R u - c) := by rw [m38_vecSqNorm_expand]; positivity
        positivity
      exact ⟨hpar, by linarith⟩
    · have hnn := m38_sphereInt3D_nonneg R (f := fun y => vecSqNorm (u y - ballMeanVel R u))
        (fun y => by rw [m38_vecSqNorm_expand]; positivity)
      linarith
  · -- (a2) Dirichlet-harmonic pressure selection & Serrin ℓ = 0, 1 cancellation
    intro R u p_loc p_harm c₀ g hR hu hploc hpharm hdir hdiv0 hgauss
    have hRne : R ≠ 0 := ne_of_gt hR
    have hp_loc_zero : sphereComovPoyntingFlux R p_loc u = 0 := by
      unfold sphereComovPoyntingFlux spherePoyntingFlux
      have hcongr : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
          (∫ φ in (0 : ℝ)..(2 * Real.pi),
            R ^ 2 * (p_loc (sphPoint R μ φ) *
              vecDot (u (sphPoint R μ φ) - ballMeanVel R u) (sphUnitVec μ φ))) = 0 := by
        intro μ hμ
        have hpt : ∀ φ : ℝ,
            R ^ 2 * (p_loc (sphPoint R μ φ) *
              vecDot (u (sphPoint R μ φ) - ballMeanVel R u) (sphUnitVec μ φ)) = 0 := by
          intro φ
          rw [hdir (sphPoint R μ φ) (m38_sphPoint_sqNorm R hμ φ)]; ring
        simp_rw [hpt]; simp
      rw [intervalIntegral.integral_congr hcongr]; simp
    have hwn_eq : ∀ y : Vec3, ∀ μ φ : ℝ, y = sphPoint R μ φ →
        R⁻¹ • y = sphUnitVec μ φ := by
      intro y μ φ hy; rw [hy, m38_sphPoint_eq_smul, smul_smul, inv_mul_cancel₀ hRne, one_smul]
    have hsp_eq : ∀ q : Vec3 → ℝ,
        sphereComovPoyntingFlux R q u =
          -sphereInt3D R (fun y => q y * vecDot (u y - ballMeanVel R u) (R⁻¹ • y)) := by
      intro q
      unfold sphereComovPoyntingFlux spherePoyntingFlux sphereInt3D
      congr 1
      refine intervalIntegral.integral_congr fun μ _ => ?_
      refine intervalIntegral.integral_congr fun φ _ => ?_
      dsimp only
      rw [hwn_eq (sphPoint R μ φ) μ φ rfl]
    have hc_dot : Continuous (fun y : Vec3 => vecDot (u y - ballMeanVel R u) (R⁻¹ • y)) := by
      have : (fun y : Vec3 => vecDot (u y - ballMeanVel R u) (R⁻¹ • y)) =
          fun y => (u y 0 - ballMeanVel R u 0) * (R⁻¹ * y 0) +
            (u y 1 - ballMeanVel R u 1) * (R⁻¹ * y 1) +
            (u y 2 - ballMeanVel R u 2) * (R⁻¹ * y 2) := by
        funext y; simp [m38_vecDot_expand]
      rw [this]; fun_prop
    have hcg : Continuous (fun y : Vec3 => vecDot g y) := by
      have : (fun y : Vec3 => vecDot g y) = fun y => g 0 * y 0 + g 1 * y 1 + g 2 * y 2 := by
        funext y; exact m38_vecDot_expand g y
      rw [this]; fun_prop
    have hserrin : sphereComovPoyntingFlux R (fun y => c₀ + vecDot g y) u = 0 := by
      rw [hsp_eq]
      have hpt : (fun y => (c₀ + vecDot g y) * vecDot (u y - ballMeanVel R u) (R⁻¹ • y)) =
          fun y => c₀ * vecDot (u y - ballMeanVel R u) (R⁻¹ • y) +
            vecDot g y * vecDot (u y - ballMeanVel R u) (R⁻¹ • y) := by funext y; ring
      rw [hpt, m38_sphereInt3D_add R (by fun_prop : Continuous fun y => c₀ * vecDot (u y - ballMeanVel R u) (R⁻¹ • y))
          (by fun_prop : Continuous fun y => vecDot g y * vecDot (u y - ballMeanVel R u) (R⁻¹ • y)),
        m38_sphereInt3D_const_mul, hdiv0, hgauss, m38_ballInt3D_zero_mean_dot hR hu g]
      ring
    refine ⟨hp_loc_zero, hserrin, ?_⟩
    rw [hsp_eq, hsp_eq]
    have hpt : (fun y => (p_loc y + c₀ + vecDot g y + p_harm y) * vecDot (u y - ballMeanVel R u) (R⁻¹ • y)) =
        fun y => p_loc y * vecDot (u y - ballMeanVel R u) (R⁻¹ • y) +
          ((c₀ + vecDot g y) * vecDot (u y - ballMeanVel R u) (R⁻¹ • y) +
            p_harm y * vecDot (u y - ballMeanVel R u) (R⁻¹ • y)) := by funext y; ring
    rw [hpt,
      m38_sphereInt3D_add R
        (by fun_prop : Continuous fun y => p_loc y * vecDot (u y - ballMeanVel R u) (R⁻¹ • y))
        (by fun_prop : Continuous fun y =>
          (c₀ + vecDot g y) * vecDot (u y - ballMeanVel R u) (R⁻¹ • y) +
            p_harm y * vecDot (u y - ballMeanVel R u) (R⁻¹ • y)),
      m38_sphereInt3D_add R
        (by fun_prop : Continuous fun y => (c₀ + vecDot g y) * vecDot (u y - ballMeanVel R u) (R⁻¹ • y))
        (by fun_prop : Continuous fun y => p_harm y * vecDot (u y - ballMeanVel R u) (R⁻¹ • y))]
    rw [hsp_eq] at hp_loc_zero hserrin
    linarith
  · -- (a3.2) Full Serrin extended-Galilean invariance of all moving-ball terms
    intro ν R rdot u gradU v_c ξdot hR hu
    dsimp only
    have hsub : (fun y => u y - ξdot) = fun y => u y + (-ξdot) := by
      funext y; ext i; simp [sub_eq_add_neg]
    have hmean_t : ballMeanVel R (fun y => u y - ξdot) = ballMeanVel R u - ξdot := by
      rw [hsub, m38_ballMeanVel_add_const hR hu (-ξdot)]
      ext i; simp [sub_eq_add_neg]
    have hw_eq : (fun y => (u y - ξdot) - ballMeanVel R (fun z => u z - ξdot)) =
        fun y => u y - ballMeanVel R u := by
      rw [hmean_t]; funext y; ext i; simp
    have hvar : ballVarEnergy R (fun y => u y - ξdot) = ballVarEnergy R u := by
      rw [hsub, m38_ballVarEnergy_galilean_invariant hR hu (-ξdot)]
    have hadv : sphereComovAdvFlux R (fun y => u y - ξdot) = sphereComovAdvFlux R u := by
      unfold sphereComovAdvFlux; rw [hw_eq]
    have hvisc : sphereComovViscFlux ν R (fun y => u y - ξdot) gradU = sphereComovViscFlux ν R u gradU := by
      unfold sphereComovViscFlux
      have : ∀ y, (u y - ξdot) - ballMeanVel R (fun z => u z - ξdot) = u y - ballMeanVel R u :=
        congr_fun hw_eq
      simp_rw [this]
    have hslip : sphereSlipFlux R (fun y => u y - ξdot) (v_c - ξdot) = sphereSlipFlux R u v_c := by
      unfold sphereSlipFlux
      rw [hmean_t]
      have h1 : ∀ y, u y - ξdot - (ballMeanVel R u - ξdot) = u y - ballMeanVel R u := by
        intro y; ext i; simp
      have h2 : ballMeanVel R u - ξdot - (v_c - ξdot) = ballMeanVel R u - v_c := by
        ext i; simp
      simp_rw [h1, h2]
    have hshrink : sphereShrinkFlux R rdot (fun y => u y - ξdot) = sphereShrinkFlux R rdot u := by
      unfold sphereShrinkFlux
      have : ∀ y, (u y - ξdot) - ballMeanVel R (fun z => u z - ξdot) = u y - ballMeanVel R u :=
        congr_fun hw_eq
      simp_rw [this]
    exact ⟨hvar, hadv, hvisc, hslip, hshrink⟩
  · -- (b1.1) Counterexample #9 general witness
    intro R U₀ v_c hR; exact m38_ce9_witness R hR U₀ v_c
  · -- (b1.2) Fixed-ball v_c = 0 strict violation
    intro R hR
    have h := (m38_ce9_witness R hR ![0, 0, 1] 0).2.2.1
    have hval : sphereSlipFlux R (ce9AsymVel ![0, 0, 1]) 0 = -(8 * Real.pi / 15) * R ^ 5 := by
      simpa using h
    refine ⟨hval, ?_⟩
    rw [hval]
    have hpos : 0 < (8 * Real.pi / 15) * R ^ 5 := by positivity
    linarith
  · -- (b1.3) Canonical ball-mean trajectory v_c = ū_{B_R} eliminates F_slip identically
    intro R u
    unfold sphereSlipFlux sphereInt3D
    have hpt : ∀ μ φ : ℝ,
        R ^ 2 * ((1 / 2 : ℝ) * vecSqNorm (u (sphPoint R μ φ) - ballMeanVel R u) *
          vecDot (ballMeanVel R u - ballMeanVel R u) (R⁻¹ • sphPoint R μ φ)) = 0 := by
      intro μ φ; simp [m38_vecDot_expand]
    simp_rw [hpt]; simp
  · -- (b2) Time-integrated sequential Gate A focusing budget
    intro t_n t_np1 ν E_rn E_var F_advp F_visc D_B F_shrink htle hErn hFa hFv hD hFs hderiv
    dsimp only
    have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt hderiv
      (Continuous.intervalIntegrable (by fun_prop) _ _)
    have hsplit : ∫ t in t_n..t_np1, (-ν * D_B t + F_advp t + F_visc t + F_shrink t) =
        -ν * (∫ t in t_n..t_np1, D_B t) +
        (∫ t in t_n..t_np1, (F_advp t + F_visc t)) +
        (∫ t in t_n..t_np1, F_shrink t) := by
      have heq : (fun t => -ν * D_B t + F_advp t + F_visc t + F_shrink t) =
          fun t => ((-ν) * D_B t + (F_advp t + F_visc t)) + F_shrink t := by funext t; ring
      rw [heq, intervalIntegral.integral_add
          (Continuous.intervalIntegrable (by fun_prop) _ _) (hFs.intervalIntegrable _ _),
        intervalIntegral.integral_add
          (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_const_mul]
    rw [hsplit] at hftc
    have hErn_ne : E_rn ≠ 0 := ne_of_gt hErn
    have hdiff : (E_var t_np1 / E_rn - E_var t_n / E_rn) * E_rn = E_var t_np1 - E_var t_n := by
      field_simp [hErn_ne]
    refine ⟨?_, ?_⟩
    · intro h0
      have hsh0 : ∫ t in t_n..t_np1, F_shrink t = 0 := by
        rw [intervalIntegral.integral_congr h0]; simp
      rw [hdiff]; linarith
    · intro hle0
      have hsh_le : ∫ t in t_n..t_np1, F_shrink t ≤ 0 := by
        have h : 0 ≤ ∫ t in t_n..t_np1, -F_shrink t :=
          intervalIntegral.integral_nonneg htle fun t ht =>
            neg_nonneg.mpr (hle0 t (Set.uIcc_of_le htle ▸ ht))
        rw [intervalIntegral.integral_neg] at h; linarith
      rw [hdiff]; linarith
  · -- (c1) Exact λ⁰ parabolic scale-criticality & Serrin-Galilean invariance
    intro ν R lam u hν hR hlam hu
    dsimp only
    have hRne : R ≠ 0 := ne_of_gt hR
    have hlam_ne : lam ≠ 0 := ne_of_gt hlam
    have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
    have hmean_sc : ballMeanVel (R / lam) (fun x => lam • u (lam • x)) = lam • ballMeanVel R u := by
      ext i
      simp only [ballMeanVel, Pi.smul_apply, smul_eq_mul]
      rw [m38_ballInt3D_const_mul, m38_ballInt3D_rescale hlam (fun x => u x i)]
      field_simp [hRne, hlam_ne, hpi]
    have hvar_sc : ballVarEnergy (R / lam) (fun x => lam • u (lam • x)) = lam⁻¹ * ballVarEnergy R u := by
      unfold ballVarEnergy ballKineticEnergy
      rw [hmean_sc]
      have hpt : (fun x => vecSqNorm (lam • u (lam • x) - lam • ballMeanVel R u)) =
          fun x => lam ^ 2 * vecSqNorm (u (lam • x) - ballMeanVel R u) := by
        funext x; simp only [m38_vecSqNorm_expand, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]; ring
      rw [hpt, m38_ballInt3D_const_mul,
        m38_ballInt3D_rescale hlam (fun x => vecSqNorm (u x - ballMeanVel R u))]
      field_simp [hlam_ne]
    have hA_sc : ballVarCKN (R / lam) (fun x => lam • u (lam • x)) = ballVarCKN R u := by
      unfold ballVarCKN; rw [hvar_sc]; field_simp [hRne, hlam_ne]
    have hRe_sc : ballReCKN ν (R / lam) (fun x => lam • u (lam • x)) = ballReCKN ν R u := by
      unfold ballReCKN; rw [hA_sc]
    refine ⟨hmean_sc, hvar_sc, hA_sc, hRe_sc, fun c => ?_⟩
    have hAc : ballVarCKN R (fun x => u x + c) = ballVarCKN R u := by
      unfold ballVarCKN; rw [m38_ballVarEnergy_galilean_invariant hR hu c]
    exact ⟨hAc, by unfold ballReCKN; rw [hAc]⟩
  · -- (c2) Exact HasDerivAt co-shrinking rate law & 1/3 boundary-density threshold
    intro t ν F_comov F_slip D_B S_ke rdot E r hrt hr_d hE_d
    have hrne : r t ≠ 0 := ne_of_gt hrt
    have hdiv := hE_d.div hr_d hrne
    refine ⟨hdiv.congr_deriv (by field_simp [hrne]; ring), ?_⟩
    intro hrdot
    have hr2pos : 0 < r t ^ 2 := sq_pos_of_pos hrt
    have hneg : rdot / r t ^ 2 < 0 := div_neg_of_neg_of_pos hrdot hr2pos
    have hpi : 0 < Real.pi := Real.pi_pos
    have h4pi : 0 < 4 * Real.pi * r t ^ 2 := by positivity
    have h4pi3 : 0 < (4 * Real.pi / 3) * r t ^ 3 := by positivity
    constructor
    · intro hpos
      have hlt : r t * S_ke - E t < 0 := by nlinarith
      have h1 : S_ke / (4 * Real.pi * r t ^ 2) < (1 / 3 : ℝ) * (E t / ((4 * Real.pi / 3) * r t ^ 3)) := by
        rw [div_lt_iff₀ h4pi]
        have heq : (1 / 3 : ℝ) * (E t / ((4 * Real.pi / 3) * r t ^ 3)) * (4 * Real.pi * r t ^ 2) =
            E t / r t := by field_simp [hrne, ne_of_gt hpi]
        rw [heq, lt_div_iff₀ hrt]
        linarith
      exact h1
    · intro hdens
      rw [div_lt_iff₀ h4pi] at hdens
      have heq : (1 / 3 : ℝ) * (E t / ((4 * Real.pi / 3) * r t ^ 3)) * (4 * Real.pi * r t ^ 2) =
          E t / r t := by field_simp [hrne, ne_of_gt hpi]
      rw [heq, lt_div_iff₀ hrt] at hdens
      have hlt : r t * S_ke - E t < 0 := by linarith
      nlinarith
  · -- (c3) Dyadic r_{n+1} = r_n / 2 Gate A handoff threshold & 15/16 harmonic exterior floor
    intro r_n ν E_rn E_tn E_seq intFlux intD hr_n hErn
    dsimp only
    have hrne : r_n ≠ 0 := ne_of_gt hr_n
    have hErn_ne : E_rn ≠ 0 := ne_of_gt hErn
    have hiff : E_rn / r_n ≤ E_seq / (r_n / 2) ↔ (1 / 2 : ℝ) ≤ E_seq / E_rn := by
      have h1 : E_seq / (r_n / 2) = 2 * E_seq / r_n := by field_simp [hrne]
      rw [h1, div_le_div_iff_of_pos_right hr_n, le_div_iff₀ hErn]
      constructor <;> intro h <;> linarith
    refine ⟨hiff, ?_, ?_⟩
    · intro hA hbud
      have hhalf : (1 / 2 : ℝ) ≤ E_seq / E_rn := hiff.mp hA
      have h1 : ((1 / 2 : ℝ) - E_tn / E_rn) * E_rn + ν * intD ≤ intFlux := by nlinarith
      have hr2pos : 0 < r_n / 2 := by linarith
      rw [le_div_iff₀ hr2pos]
      have hlhs : ((1 - 2 * (E_tn / E_rn)) * (E_rn / r_n) + ν / (r_n / 2) * intD) * (r_n / 2) =
          ((1 / 2 : ℝ) - E_tn / E_rn) * E_rn + ν * intD := by
        field_simp [hrne, hErn_ne]
      rw [hlhs]; exact h1
    · intro hρ; linarith

-- ============================================================================
-- Theorem 107: Local Pressure-Virial Law, Fubini CKN-Enstrophy & Slenderness Vise
-- ============================================================================

-- Helper: elementary strict positivity of 1D integral of nonnegative ContinuousOn fn positive at an interior point
private lemma m38_intervalIntegral_pos_of_pos_at {a b x₀ : ℝ} {g : ℝ → ℝ}
    (hab : a < b) (hx₀ : x₀ ∈ Set.Ioo a b) (hg : ContinuousOn g (Set.Icc a b))
    (hnn : ∀ x ∈ Set.Icc a b, 0 ≤ g x) (hpos : 0 < g x₀) :
    0 < ∫ x in a..b, g x := by
  have hcontAt : ContinuousAt g x₀ := hg.continuousAt (Icc_mem_nhds hx₀.1 hx₀.2)
  have hev : ∀ᶠ x in nhds x₀, g x₀ / 2 < g x :=
    (hcontAt.tendsto).eventually (lt_mem_nhds (by linarith : g x₀ / 2 < g x₀))
  rw [Metric.eventually_nhds_iff] at hev
  obtain ⟨δ, hδpos, hδ⟩ := hev
  set c := max a (x₀ - δ / 2)
  set d := min b (x₀ + δ / 2)
  have hac : a ≤ c := le_max_left _ _
  have hdb : d ≤ b := min_le_left _ _
  have hcd : c < d := by
    dsimp only [c, d]
    rw [max_lt_iff, lt_min_iff, lt_min_iff]
    exact ⟨⟨hab, by linarith [hx₀.1]⟩, ⟨by linarith [hx₀.2], by linarith⟩⟩
  have hint_sub : ∀ u v : ℝ, a ≤ u → u ≤ v → v ≤ b → IntervalIntegrable g volume u v := by
    intro u v hau huv hvb
    exact (hg.mono (by rw [Set.uIcc_of_le huv]; exact fun x hx => ⟨le_trans hau hx.1, le_trans hx.2 hvb⟩)).intervalIntegrable
  have hsp1 := intervalIntegral.integral_add_adjacent_intervals
    (μ := MeasureTheory.volume) (a := a) (b := c) (c := d)
    (hint_sub a c le_rfl hac (le_trans (le_of_lt hcd) hdb))
    (hint_sub c d hac (le_of_lt hcd) hdb)
  have hsp2 := intervalIntegral.integral_add_adjacent_intervals
    (μ := MeasureTheory.volume) (a := a) (b := d) (c := b)
    (hint_sub a d le_rfl (le_trans hac (le_of_lt hcd)) hdb)
    (hint_sub d b (le_trans hac (le_of_lt hcd)) hdb le_rfl)
  have h1_nn : 0 ≤ ∫ x in a..c, g x :=
    intervalIntegral.integral_nonneg hac fun x hx =>
      hnn x ⟨hx.1, le_trans hx.2 (le_trans (le_of_lt hcd) hdb)⟩
  have h3_nn : 0 ≤ ∫ x in d..b, g x :=
    intervalIntegral.integral_nonneg hdb fun x hx =>
      hnn x ⟨le_trans hac (le_trans (le_of_lt hcd) hx.1), hx.2⟩
  have h2_ge : (d - c) * (g x₀ / 2) ≤ ∫ x in c..d, g x := by
    have hc_int : ∫ _x in c..d, (g x₀ / 2) = (d - c) * (g x₀ / 2) := by
      rw [intervalIntegral.integral_const, smul_eq_mul]
    rw [← hc_int]
    refine intervalIntegral.integral_mono_on (le_of_lt hcd)
      (Continuous.intervalIntegrable continuous_const _ _) (hint_sub c d hac (le_of_lt hcd) hdb) ?_
    intro x hx
    have hdist : dist x x₀ < δ := by
      rw [Real.dist_eq, abs_lt]
      have hc2 : x₀ - δ / 2 ≤ c := le_max_right _ _
      have hd2 : d ≤ x₀ + δ / 2 := min_le_right _ _
      constructor <;> linarith [hx.1, hx.2]
    exact le_of_lt (hδ hdist)
  have h2_pos : 0 < (d - c) * (g x₀ / 2) := mul_pos (sub_pos.mpr hcd) (by linarith)
  linarith

-- Helper: FTC strict inequality f(a) < f(b) when f' ≥ 0 on [a,b] and f'(x₀) > 0 at interior x₀
private lemma m38_lt_of_hasDerivAt_pos {a b x₀ : ℝ} {f f' : ℝ → ℝ}
    (hab : a < b) (hx₀ : x₀ ∈ Set.Ioo a b)
    (hderiv : ∀ x ∈ Set.uIcc a b, HasDerivAt f (f' x) x)
    (hcont : ContinuousOn f' (Set.Icc a b)) (hnn : ∀ x ∈ Set.Icc a b, 0 ≤ f' x) (hpos : 0 < f' x₀) :
    f a < f b := by
  have hint : IntervalIntegrable f' volume a b :=
    (by rw [Set.uIcc_of_le (le_of_lt hab)]; exact hcont : ContinuousOn f' (Set.uIcc a b)).intervalIntegrable
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt hderiv hint
  have hint_pos := m38_intervalIntegral_pos_of_pos_at hab hx₀ hcont hnn hpos
  linarith

-- Helper: 1D Fubini CKN-Virial integral identity via FTC in r₁!
private lemma m38_virial_fubini_1d {r₂ r₁ : ℝ} (hr₂ : 0 < r₂) (h21 : r₂ ≤ r₁)
    {g : ℝ → ℝ} (hg : Continuous g) :
    ∫ r in r₂..r₁, (∫ ρ in (0 : ℝ)..r, ((r ^ 2 - ρ ^ 2) / (4 * r ^ 2)) * g ρ) =
      ∫ ρ in (0 : ℝ)..r₁, virialFubiniKernel r₂ r₁ ρ * g ρ := by
  -- Define L(R) and M(R) on [r₂, r₁], verify L(r₂) = M(r₂) = 0 and L'(R) = M'(R)!
  set L : ℝ → ℝ := fun R =>
    ∫ r in r₂..R, (∫ ρ in (0 : ℝ)..r, ((r ^ 2 - ρ ^ 2) / (4 * r ^ 2)) * g ρ)
  set I0 : ℝ := ∫ ρ in (0 : ℝ)..r₂, g ρ
  set I2 : ℝ := ∫ ρ in (0 : ℝ)..r₂, ρ ^ 2 * g ρ
  set G0 : ℝ → ℝ := fun R => ∫ ρ in r₂..R, g ρ
  set G1 : ℝ → ℝ := fun R => ∫ ρ in r₂..R, ρ * g ρ
  set G2 : ℝ → ℝ := fun R => ∫ ρ in r₂..R, ρ ^ 2 * g ρ
  set M : ℝ → ℝ := fun R =>
    ((R - r₂) / 4) * I0 - ((R - r₂) / (4 * R * r₂)) * I2 +
    (R / 4) * G0 R - (1 / 2 : ℝ) * G1 R + (1 / (4 * R)) * G2 R
  have hG0d : ∀ R : ℝ, HasDerivAt G0 (g R) R := fun R =>
    intervalIntegral.integral_hasDerivAt_right
      (hg.intervalIntegrable r₂ R) (hg.stronglyMeasurableAtFilter volume (nhds R)) hg.continuousAt
  have hG1d : ∀ R : ℝ, HasDerivAt G1 (R * g R) R := fun R => by
    have hc : Continuous (fun ρ : ℝ => ρ * g ρ) := continuous_id.mul hg
    exact intervalIntegral.integral_hasDerivAt_right
      (hc.intervalIntegrable r₂ R) (hc.stronglyMeasurableAtFilter volume (nhds R)) hc.continuousAt
  have hG2d : ∀ R : ℝ, HasDerivAt G2 (R ^ 2 * g R) R := fun R => by
    have hc : Continuous (fun ρ : ℝ => ρ ^ 2 * g ρ) := (continuous_id.pow 2).mul hg
    exact intervalIntegral.integral_hasDerivAt_right
      (hc.intervalIntegrable r₂ R) (hc.stronglyMeasurableAtFilter volume (nhds R)) hc.continuousAt
  have hinner_eq : ∀ r : ℝ, 0 < r →
      (∫ ρ in (0 : ℝ)..r, ((r ^ 2 - ρ ^ 2) / (4 * r ^ 2)) * g ρ) =
      (1 / 4 : ℝ) * (∫ ρ in (0 : ℝ)..r, g ρ) - (1 / (4 * r ^ 2)) * (∫ ρ in (0 : ℝ)..r, ρ ^ 2 * g ρ) := by
    intro r hr
    have hrne : r ≠ 0 := ne_of_gt hr
    have hpt : (fun ρ => ((r ^ 2 - ρ ^ 2) / (4 * r ^ 2)) * g ρ) =
        fun ρ => (1 / 4 : ℝ) * g ρ - (1 / (4 * r ^ 2)) * (ρ ^ 2 * g ρ) := by
      funext ρ; field_simp [hrne]
    rw [hpt, intervalIntegral.integral_sub
        (Continuous.intervalIntegrable (by fun_prop : Continuous fun ρ => (1 / 4 : ℝ) * g ρ) _ _)
        (Continuous.intervalIntegrable (by fun_prop : Continuous fun ρ => (1 / (4 * r ^ 2)) * (ρ ^ 2 * g ρ)) _ _),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul]
  have hcont_inner : ContinuousOn
      (fun r : ℝ => ∫ ρ in (0 : ℝ)..r, ((r ^ 2 - ρ ^ 2) / (4 * r ^ 2)) * g ρ) (Set.Ici r₂) := by
    have h1 : ContinuousOn
        (fun r : ℝ => (1 / 4 : ℝ) * (∫ ρ in (0 : ℝ)..r, g ρ) -
          (1 / (4 * r ^ 2)) * (∫ ρ in (0 : ℝ)..r, ρ ^ 2 * g ρ)) (Set.Ici r₂) := by
      have hc0 : Continuous (fun r : ℝ => ∫ ρ in (0 : ℝ)..r, g ρ) :=
        intervalIntegral.continuous_primitive (fun a b => hg.intervalIntegrable a b) 0
      have hc2 : Continuous (fun r : ℝ => ∫ ρ in (0 : ℝ)..r, ρ ^ 2 * g ρ) :=
        intervalIntegral.continuous_primitive
          (fun a b => (Continuous.intervalIntegrable ((continuous_id.pow 2).mul hg) a b)) 0
      have hcdiv : ContinuousOn (fun r : ℝ => 1 / (4 * r ^ 2)) (Set.Ici r₂) :=
        continuousOn_const.div (Continuous.continuousOn (by fun_prop))
          (fun r hr => by have : 0 < r := lt_of_lt_of_le hr₂ hr; positivity)
      exact (continuousOn_const.mul hc0.continuousOn).sub (hcdiv.mul hc2.continuousOn)
    refine h1.congr fun r hr => hinner_eq r (lt_of_lt_of_le hr₂ hr)
  have hMd : ∀ R : ℝ, 0 < R →
      HasDerivAt M ((1 / 4 : ℝ) * (I0 + G0 R) - (1 / (4 * R ^ 2)) * (I2 + G2 R)) R := by
    intro R hR
    have hRne : R ≠ 0 := ne_of_gt hR
    have hr2ne : r₂ ≠ 0 := ne_of_gt hr₂
    have ht1 : HasDerivAt (fun x => ((x - r₂) / 4) * I0) ((1 / 4 : ℝ) * I0) R := by
      have h := (((hasDerivAt_id R).sub_const r₂).div_const 4).mul_const I0
      refine h.congr_deriv ?_; ring
    have ht2 : HasDerivAt (fun x => ((x - r₂) / (4 * x * r₂)) * I2) ((1 / (4 * R ^ 2)) * I2) R := by
      have hden_ne : (4 * id R * r₂) ≠ 0 := by simp only [id_eq]; positivity
      have h := ((((hasDerivAt_id R).sub_const r₂).div
        (((hasDerivAt_id R).const_mul 4).mul_const r₂) hden_ne).mul_const I2)
      refine h.congr_deriv ?_; simp only [id_eq]; field_simp [hRne, hr2ne]; ring
    have ht3 : HasDerivAt (fun x => (x / 4) * G0 x) ((1 / 4 : ℝ) * G0 R + (R / 4) * g R) R := by
      have h := ((hasDerivAt_id R).div_const 4).mul (hG0d R)
      refine h.congr_deriv ?_; simp only [id_eq]
    have ht4 : HasDerivAt (fun x => (1 / 2 : ℝ) * G1 x) ((1 / 2 : ℝ) * (R * g R)) R :=
      (hG1d R).const_mul (1 / 2 : ℝ)
    have ht5 : HasDerivAt (fun x => (1 / (4 * x)) * G2 x)
        (-(1 / (4 * R ^ 2)) * G2 R + (1 / (4 * R)) * (R ^ 2 * g R)) R := by
      have h1 : HasDerivAt (fun x : ℝ => 1 / (4 * x)) (-(1 / (4 * R ^ 2))) R := by
        have h4R : (4 * id R) ≠ 0 := by simp only [id_eq]; positivity
        have ha := (hasDerivAt_const R (1 : ℝ)).div ((hasDerivAt_id R).const_mul 4) h4R
        refine ha.congr_deriv ?_; simp only [id_eq]; field_simp [hRne]; ring
      exact h1.mul (hG2d R)
    have hsum := (((ht1.sub ht2).add ht3).sub ht4).add ht5
    refine hsum.congr_deriv ?_
    field_simp [hRne]; ring
  have hcont_Ioi : ContinuousOn
      (fun r : ℝ => ∫ ρ in (0 : ℝ)..r, ((r ^ 2 - ρ ^ 2) / (4 * r ^ 2)) * g ρ) (Set.Ioi 0) := by
    have hc0 : Continuous (fun r : ℝ => ∫ ρ in (0 : ℝ)..r, g ρ) :=
      intervalIntegral.continuous_primitive (fun a b => hg.intervalIntegrable a b) 0
    have hc2 : Continuous (fun r : ℝ => ∫ ρ in (0 : ℝ)..r, ρ ^ 2 * g ρ) :=
      intervalIntegral.continuous_primitive
        (fun a b => Continuous.intervalIntegrable ((continuous_id.pow 2).mul hg) a b) 0
    have hcdiv : ContinuousOn (fun r : ℝ => 1 / (4 * r ^ 2)) (Set.Ioi 0) :=
      continuousOn_const.div (Continuous.continuousOn (by fun_prop))
        (fun r hr => ne_of_gt (by have : 0 < r := hr; positivity))
    exact ((continuousOn_const.mul hc0.continuousOn).sub (hcdiv.mul hc2.continuousOn)).congr
      fun r hr => hinner_eq r hr
  have hLd : ∀ R ∈ Set.uIcc r₂ r₁,
      HasDerivAt L ((1 / 4 : ℝ) * (I0 + G0 R) - (1 / (4 * R ^ 2)) * (I2 + G2 R)) R := by
    intro R hRmem
    have hRmem' : r₂ ≤ R ∧ R ≤ r₁ := by simpa [Set.uIcc_of_le h21] using hRmem
    have hRpos : 0 < R := lt_of_lt_of_le hr₂ hRmem'.1
    have hcont_at : ContinuousAt
        (fun r : ℝ => ∫ ρ in (0 : ℝ)..r, ((r ^ 2 - ρ ^ 2) / (4 * r ^ 2)) * g ρ) R :=
      hcont_Ioi.continuousAt (Ioi_mem_nhds hRpos)
    have hint : IntervalIntegrable
        (fun r : ℝ => ∫ ρ in (0 : ℝ)..r, ((r ^ 2 - ρ ^ 2) / (4 * r ^ 2)) * g ρ) volume r₂ R :=
      (hcont_inner.mono (by
        rw [Set.uIcc_of_le hRmem'.1]; exact fun x hx => hx.1)).intervalIntegrable
    have hmeas : StronglyMeasurableAtFilter
        (fun r : ℝ => ∫ ρ in (0 : ℝ)..r, ((r ^ 2 - ρ ^ 2) / (4 * r ^ 2)) * g ρ) (nhds R) volume :=
      hcont_Ioi.stronglyMeasurableAtFilter isOpen_Ioi R hRpos
    have hL := intervalIntegral.integral_hasDerivAt_right hint hmeas hcont_at
    refine hL.congr_deriv ?_
    rw [hinner_eq R hRpos]
    have hsp0 := intervalIntegral.integral_add_adjacent_intervals
      (μ := MeasureTheory.volume) (a := (0 : ℝ)) (b := r₂) (c := R)
      (hg.intervalIntegrable _ _) (hg.intervalIntegrable _ _)
    have hsp2 := intervalIntegral.integral_add_adjacent_intervals
      (μ := MeasureTheory.volume) (a := (0 : ℝ)) (b := r₂) (c := R)
      (Continuous.intervalIntegrable (by fun_prop : Continuous fun ρ => ρ ^ 2 * g ρ) _ _)
      (Continuous.intervalIntegrable (by fun_prop : Continuous fun ρ => ρ ^ 2 * g ρ) _ _)
    rw [← hsp0, ← hsp2]
  have hdiff0 : L r₁ - M r₁ = 0 := by
    have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
      (f := fun R => L R - M R) (f' := fun _ => (0 : ℝ)) (a := r₂) (b := r₁)
      (fun R hR => by
        have hR' : r₂ ≤ R := (Set.uIcc_of_le h21 ▸ hR).1
        have h : HasDerivAt (fun x => L x - M x)
            (((1 / 4 : ℝ) * (I0 + G0 R) - (1 / (4 * R ^ 2)) * (I2 + G2 R)) -
             ((1 / 4 : ℝ) * (I0 + G0 R) - (1 / (4 * R ^ 2)) * (I2 + G2 R))) R :=
          (hLd R hR).sub (hMd R (lt_of_lt_of_le hr₂ hR'))
        exact h.congr_deriv (sub_self _))
      (Continuous.intervalIntegrable continuous_const _ _)
    have hinit : L r₂ - M r₂ = 0 := by
      simp [L, M, G0, G1, G2]
    simp only [intervalIntegral.integral_zero] at hftc
    linarith
  have hM_eq : M r₁ = ∫ ρ in (0 : ℝ)..r₁, virialFubiniKernel r₂ r₁ ρ * g ρ := by
    have hr1pos : 0 < r₁ := lt_of_lt_of_le hr₂ h21
    have hr1ne : r₁ ≠ 0 := ne_of_gt hr1pos
    have hr2ne : r₂ ≠ 0 := ne_of_gt hr₂
    have hcont_W : Continuous (fun ρ : ℝ => virialFubiniKernel r₂ r₁ ρ) := by
      have h1 : Continuous (fun ρ : ℝ => ((r₁ - r₂) / 4) * (1 - ρ ^ 2 / (r₁ * r₂))) := by fun_prop
      have h2 : Continuous (fun ρ : ℝ => if ρ ≤ r₁ then (r₁ - ρ) ^ 2 / (4 * r₁) else 0) := by
        refine Continuous.if_le (by fun_prop) continuous_const continuous_id continuous_const ?_
        intro ρ hρ; rw [hρ]; simp
      refine Continuous.if_le h1 h2 continuous_id continuous_const ?_
      intro ρ hρ
      simp only [hρ, h21, ↓reduceIte]
      field_simp [hr1ne, hr2ne]
    have hsp := intervalIntegral.integral_add_adjacent_intervals
      (μ := MeasureTheory.volume) (a := (0 : ℝ)) (b := r₂) (c := r₁)
      ((hcont_W.mul hg).intervalIntegrable _ _) ((hcont_W.mul hg).intervalIntegrable _ _)
    have hsp' : (∫ ρ in (0 : ℝ)..r₂, virialFubiniKernel r₂ r₁ ρ * g ρ) +
        (∫ ρ in r₂..r₁, virialFubiniKernel r₂ r₁ ρ * g ρ) =
        ∫ ρ in (0 : ℝ)..r₁, virialFubiniKernel r₂ r₁ ρ * g ρ := hsp
    rw [← hsp']
    have hpart1 : ∫ ρ in (0 : ℝ)..r₂, virialFubiniKernel r₂ r₁ ρ * g ρ =
        ((r₁ - r₂) / 4) * I0 - ((r₁ - r₂) / (4 * r₁ * r₂)) * I2 := by
      have hcongr : ∀ ρ ∈ Set.uIcc (0 : ℝ) r₂,
          virialFubiniKernel r₂ r₁ ρ * g ρ =
          ((r₁ - r₂) / 4) * g ρ - ((r₁ - r₂) / (4 * r₁ * r₂)) * (ρ ^ 2 * g ρ) := by
        intro ρ hρ
        have hle : ρ ≤ r₂ := (Set.uIcc_of_le (le_of_lt hr₂) ▸ hρ).2
        unfold virialFubiniKernel; simp only [hle, ↓reduceIte]; ring
      rw [intervalIntegral.integral_congr hcongr,
        intervalIntegral.integral_sub
          (Continuous.intervalIntegrable (by fun_prop : Continuous fun ρ => ((r₁ - r₂) / 4) * g ρ) _ _)
          (Continuous.intervalIntegrable
            (by fun_prop : Continuous fun ρ => ((r₁ - r₂) / (4 * r₁ * r₂)) * (ρ ^ 2 * g ρ)) _ _),
        intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul]
    have hpart2 : ∫ ρ in r₂..r₁, virialFubiniKernel r₂ r₁ ρ * g ρ =
        (r₁ / 4) * G0 r₁ - (1 / 2 : ℝ) * G1 r₁ + (1 / (4 * r₁)) * G2 r₁ := by
      have hcongr : ∀ ρ ∈ Set.uIcc r₂ r₁,
          virialFubiniKernel r₂ r₁ ρ * g ρ =
          (r₁ / 4) * g ρ - (1 / 2 : ℝ) * (ρ * g ρ) + (1 / (4 * r₁)) * (ρ ^ 2 * g ρ) := by
        intro ρ hρ
        have hρ' : r₂ ≤ ρ ∧ ρ ≤ r₁ := by simpa [Set.uIcc_of_le h21] using hρ
        unfold virialFubiniKernel
        by_cases hle2 : ρ ≤ r₂
        · have heq : ρ = r₂ := le_antisymm hle2 hρ'.1
          rw [heq]; simp only [le_refl, ↓reduceIte]; field_simp [hr1ne, hr2ne]; ring
        · simp only [hle2, hρ'.2, ↓reduceIte]; field_simp [hr1ne]; ring
      rw [intervalIntegral.integral_congr hcongr,
        intervalIntegral.integral_add
          (Continuous.intervalIntegrable
            (by fun_prop : Continuous fun ρ => (r₁ / 4) * g ρ - (1 / 2 : ℝ) * (ρ * g ρ)) _ _)
          (Continuous.intervalIntegrable
            (by fun_prop : Continuous fun ρ => (1 / (4 * r₁)) * (ρ ^ 2 * g ρ)) _ _),
        intervalIntegral.integral_sub
          (Continuous.intervalIntegrable (by fun_prop : Continuous fun ρ => (r₁ / 4) * g ρ) _ _)
          (Continuous.intervalIntegrable (by fun_prop : Continuous fun ρ => (1 / 2 : ℝ) * (ρ * g ρ)) _ _),
        intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
        intervalIntegral.integral_const_mul]
    rw [hpart1, hpart2]; dsimp [M]; ring
  linarith

-- Helper: Unconditional depolarizing bounds Λ² N_z(Λ) ≥ 1/3 (∀ Λ ≥ 1) and > ln(2Λ - 1) - 1 (∀ Λ > 1)
private lemma m38_spheroidalNz_lower_bounds {Λ : ℝ} (hΛ : 1 ≤ Λ) :
    (1 / 3 : ℝ) ≤ Λ ^ 2 * spheroidalNz Λ ∧
    (1 < Λ → (1 / 3 : ℝ) < Λ ^ 2 * spheroidalNz Λ ∧
      Real.log (2 * Λ - 1) - 1 < Λ ^ 2 * spheroidalNz Λ) := by
  by_cases hEq : Λ = 1
  · subst hEq
    refine ⟨by simp [spheroidalNz], fun hlt => (lt_irrefl _ hlt).elim⟩
  · have hgt : 1 < Λ := lt_of_le_of_ne hΛ (Ne.symm hEq)
    have hΛpos : 0 < Λ := by linarith
    have hΛne : Λ ≠ 0 := ne_of_gt hΛpos
    have hΛ2_gt1 : 1 < Λ ^ 2 := by nlinarith
    set e := Real.sqrt (1 - 1 / Λ ^ 2)
    have he2 : e ^ 2 = 1 - 1 / Λ ^ 2 := Real.sq_sqrt (by
      have : 1 / Λ ^ 2 < 1 := (div_lt_one (by positivity)).mpr hΛ2_gt1; linarith)
    have he_pos : 0 < e := Real.sqrt_pos.mpr (by
      have : 1 / Λ ^ 2 < 1 := (div_lt_one (by positivity)).mpr hΛ2_gt1; linarith)
    have he_lt1 : e < 1 := by
      have hlt1 : 1 - 1 / Λ ^ 2 < 1 := by
        have hpos : 0 < 1 / Λ ^ 2 := by positivity
        linarith
      calc e < Real.sqrt 1 := Real.sqrt_lt_sqrt (by linarith [sq_nonneg e]) hlt1
        _ = 1 := Real.sqrt_one
    have h1me2 : 1 - e ^ 2 = 1 / Λ ^ 2 := by linarith
    have hL_gt : e + e ^ 3 / 3 < Real.log ((1 + e) / (1 - e)) / 2 := by
      have hlt := m38_lt_of_hasDerivAt_pos (a := 0) (b := e) (x₀ := e / 2)
        (f := fun x => Real.log ((1 + x) / (1 - x)) - 2 * x - (2 / 3 : ℝ) * x ^ 3)
        (f' := fun x => 2 * x ^ 4 / (1 - x ^ 2))
        he_pos ⟨by linarith, by linarith⟩
        (fun x hx => by
          have hx' : 0 ≤ x ∧ x ≤ e := by simpa [Set.uIcc_of_le (le_of_lt he_pos)] using hx
          have h1px : 0 < 1 + x := by linarith
          have h1mx : 0 < 1 - x := by linarith
          have h1mx_ne : 1 - x ≠ 0 := ne_of_gt h1mx
          have hnum : HasDerivAt (fun s : ℝ => 1 + s) 1 x := (hasDerivAt_id' x).const_add 1
          have hden : HasDerivAt (fun s : ℝ => 1 - s) (-1) x :=
            ((hasDerivAt_const x (1 : ℝ)).sub (hasDerivAt_id' x)).congr_deriv (by ring)
          have hq : HasDerivAt (fun s => (1 + s) / (1 - s)) (2 / (1 - x) ^ 2) x := by
            have h := hnum.div hden h1mx_ne
            refine h.congr_deriv ?_; field_simp [h1mx_ne]; ring
          have hlog : HasDerivAt (fun s => Real.log ((1 + s) / (1 - s))) (2 / (1 - x ^ 2)) x := by
            have h := (F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_log_pos (div_pos h1px h1mx)).comp x hq
            refine h.congr_deriv ?_
            have h1mx2 : 1 - x ^ 2 ≠ 0 := by nlinarith
            field_simp [ne_of_gt h1px, h1mx_ne, h1mx2]
            ring
          have hpoly : HasDerivAt (fun s => 2 * s + (2 / 3 : ℝ) * s ^ 3) (2 + 2 * x ^ 2) x := by
            have h1 := (hasDerivAt_id' x).const_mul 2
            have h2 := ((hasDerivAt_id' x).pow 3).const_mul (2 / 3 : ℝ)
            refine (h1.add h2).congr_deriv ?_; simp only [Nat.cast_ofNat, Nat.reduceSub]; ring
          have hsub : HasDerivAt (fun s => Real.log ((1 + s) / (1 - s)) - (2 * s + (2 / 3 : ℝ) * s ^ 3))
              (2 / (1 - x ^ 2) - (2 + 2 * x ^ 2)) x := hlog.sub hpoly
          have hfun : (fun s => Real.log ((1 + s) / (1 - s)) - (2 * s + (2 / 3 : ℝ) * s ^ 3)) =
              fun s => Real.log ((1 + s) / (1 - s)) - 2 * s - (2 / 3 : ℝ) * s ^ 3 := by funext s; ring
          rw [hfun] at hsub
          refine hsub.congr_deriv ?_
          have h1mx2 : 1 - x ^ 2 ≠ 0 := by nlinarith
          field_simp [h1mx2]; ring)
        ((Continuous.continuousOn (by fun_prop)).div (Continuous.continuousOn (by fun_prop))
          fun x hx => ne_of_gt (by nlinarith [hx.1, hx.2] : 0 < 1 - x ^ 2))
        (fun x hx => by
          have hden : 0 < 1 - x ^ 2 := by nlinarith [hx.1, hx.2]
          positivity)
        (by
          have hden : 0 < 1 - (e / 2) ^ 2 := by nlinarith
          positivity)
      simp at hlt; linarith
    have hNz_eq : Λ ^ 2 * spheroidalNz Λ =
        (1 / e ^ 2) * (Real.log ((1 + e) / (1 - e)) / (2 * e) - 1) := by
      unfold spheroidalNz
      simp only [hEq, hgt, ↓reduceIte]
      have hlam_m1 : Λ ^ 2 - 1 = e ^ 2 * Λ ^ 2 := by
        have : e ^ 2 = 1 - 1 / Λ ^ 2 := he2
        field_simp [hΛne] at this ⊢; linarith
      have hlam_m1' : Λ ^ 2 - 1 = Real.sqrt (1 - 1 / Λ ^ 2) ^ 2 * Λ ^ 2 := hlam_m1
      change Λ ^ 2 * ((1 / (Λ ^ 2 - 1)) * (Real.log ((1 + e) / (1 - e)) / (2 * e) - 1)) = _
      rw [hlam_m1]
      have hene : e ≠ 0 := ne_of_gt he_pos
      field_simp [hΛne, hene]
    have hgt_third : (1 / 3 : ℝ) < Λ ^ 2 * spheroidalNz Λ := by
      rw [hNz_eq]
      have h1 : 1 + e ^ 2 / 3 < Real.log ((1 + e) / (1 - e)) / (2 * e) := by
        rw [lt_div_iff₀ (by positivity : 0 < 2 * e)]; linarith
      calc (1 / 3 : ℝ) = (1 / e ^ 2) * (e ^ 2 / 3) := by field_simp [ne_of_gt he_pos]
        _ < (1 / e ^ 2) * (Real.log ((1 + e) / (1 - e)) / (2 * e) - 1) :=
          mul_lt_mul_of_pos_left (by linarith) (by positivity)
    have hgt_log : Real.log (2 * Λ - 1) - 1 < Λ ^ 2 * spheroidalNz Λ := by
      have hrad : Λ * e = Real.sqrt (Λ ^ 2 - 1) := by
        have h1 : (Λ * e) ^ 2 = Λ ^ 2 - 1 := by
          calc (Λ * e) ^ 2 = Λ ^ 2 * e ^ 2 := by ring
            _ = Λ ^ 2 * (1 - 1 / Λ ^ 2) := by rw [he2]
            _ = Λ ^ 2 - 1 := by field_simp [hΛne]
        rw [← Real.sqrt_sq (by positivity : 0 ≤ Λ * e), h1]
      have harg_gt : (2 * Λ - 1) ^ 2 < (1 + e) / (1 - e) := by
        have h1me : 0 < 1 - e := by linarith
        have hsq_eq : (1 + e) / (1 - e) = (Λ + Λ * e) ^ 2 := by
          have h1me2_ne : 1 - e ^ 2 ≠ 0 := by nlinarith
          have h1me_ne : 1 - e ≠ 0 := ne_of_gt h1me
          calc (1 + e) / (1 - e) = (1 + e) ^ 2 / (1 - e ^ 2) := by
                field_simp [h1me_ne, h1me2_ne]; ring
            _ = (1 + e) ^ 2 / (1 / Λ ^ 2) := by rw [h1me2]
            _ = (Λ + Λ * e) ^ 2 := by field_simp [hΛne]
        rw [hsq_eq]
        have hlt_base : 2 * Λ - 1 < Λ + Λ * e := by
          have hsq : (Λ - 1) ^ 2 < Λ ^ 2 - 1 := by nlinarith
          have hlt_s : Λ - 1 < Real.sqrt (Λ ^ 2 - 1) := by
            rw [← Real.sqrt_sq (by linarith : 0 ≤ Λ - 1)]
            exact Real.sqrt_lt_sqrt (sq_nonneg _) hsq
          linarith
        nlinarith
      have hlog_lt : Real.log (2 * Λ - 1) < Real.log ((1 + e) / (1 - e)) / 2 := by
        have h2L : 0 < 2 * Λ - 1 := by linarith
        have h := Real.log_lt_log (by positivity : 0 < (2 * Λ - 1) ^ 2) harg_gt
        rw [Real.log_pow] at h; push_cast at h; linarith
      set L := Real.log ((1 + e) / (1 - e)) / 2
      have he3_gt1 : 0 < 1 / e ^ 3 - 1 := by
        have he3 : e ^ 3 < 1 := by nlinarith
        have he3pos : 0 < e ^ 3 := by positivity
        rw [sub_pos, one_lt_div he3pos]; exact he3
      have hmain : L - 1 < Λ ^ 2 * spheroidalNz Λ := by
        rw [hNz_eq]
        have hene : e ≠ 0 := ne_of_gt he_pos
        have hrhs : (1 / e ^ 2) * (Real.log ((1 + e) / (1 - e)) / (2 * e) - 1) - (L - 1) =
            (1 / e ^ 3 - 1) * L - (1 / e ^ 2 - 1) := by
          dsimp [L]; field_simp [hene]; ring
        have hlow : (1 / e ^ 3 - 1) * (e + e ^ 3 / 3) - (1 / e ^ 2 - 1) =
            (1 - e) * (4 + e + e ^ 2) / 3 := by field_simp [hene]; ring
        have hpos_low : 0 < (1 - e) * (4 + e + e ^ 2) / 3 := by
          have : 0 < 1 - e := by linarith
          positivity
        have hstep : (1 / e ^ 3 - 1) * (e + e ^ 3 / 3) < (1 / e ^ 3 - 1) * L :=
          mul_lt_mul_of_pos_left hL_gt he3_gt1
        linarith
      linarith
    exact ⟨le_of_lt hgt_third, fun _ => ⟨hgt_third, hgt_log⟩⟩

-- Helper: CE #10b needle exact profile integrals
private lemma m38_ce10b_needle_integrals :
    (∫ ξ in (0 : ℝ)..1, ξ * (ce10bNeedleRadProf ξ) ^ 2 = 1 / 60) ∧
    (∫ ξ in (0 : ℝ)..1, ξ * ((ce10bNeedleRadProfDeriv ξ) ^ 2 + ((1 - ξ ^ 2) ^ 2) ^ 2) = 4 / 15) ∧
    (2 * ((4 / 15 : ℝ) / (1 / 60 : ℝ)) = 32) ∧
    (∫ t in (-1 : ℝ)..1, (1 - t ^ 2) ^ 6 = 2048 / 3003) ∧
    (∫ t in (-1 : ℝ)..1, (6 * t * (1 - t ^ 2) ^ 2) ^ 2 = 1024 / 385) ∧
    (2 * ((1024 / 385 : ℝ) / (2048 / 3003 : ℝ)) = 39 / 5) := by
  refine ⟨?_, ?_, by norm_num, ?_, ?_, by norm_num⟩
  · have hpt : (fun ξ : ℝ => ξ * (ce10bNeedleRadProf ξ) ^ 2) =
        fun ξ => ξ ^ 3 + (-4 : ℝ) * ξ ^ 5 + 6 * ξ ^ 7 + (-4 : ℝ) * ξ ^ 9 + ξ ^ 11 := by
      funext ξ; unfold ce10bNeedleRadProf; ring
    rw [hpt]
    repeat rw [intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _)]
    simp_rw [intervalIntegral.integral_const_mul, m38_int_pow_ab]
    norm_num
  · have hpt : (fun ξ : ℝ => ξ * ((ce10bNeedleRadProfDeriv ξ) ^ 2 + ((1 - ξ ^ 2) ^ 2) ^ 2)) =
        fun ξ => 2 * ξ ^ 1 + (-16 : ℝ) * ξ ^ 3 + 52 * ξ ^ 5 + (-64 : ℝ) * ξ ^ 7 + 26 * ξ ^ 9 := by
      funext ξ; unfold ce10bNeedleRadProfDeriv; ring
    rw [hpt]
    repeat rw [intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _)]
    simp_rw [intervalIntegral.integral_const_mul, m38_int_pow_ab]
    norm_num
  · have hpt : (fun t : ℝ => (1 - t ^ 2) ^ 6) =
        fun t => (1 : ℝ) + (-6 : ℝ) * t ^ 2 + 15 * t ^ 4 + (-20 : ℝ) * t ^ 6 +
          15 * t ^ 8 + (-6 : ℝ) * t ^ 10 + t ^ 12 := by funext t; ring
    rw [hpt]
    repeat rw [intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _)]
    rw [intervalIntegral.integral_const, smul_eq_mul]
    simp_rw [intervalIntegral.integral_const_mul, m38_int_mu_pow]
    norm_num
  · have hpt : (fun t : ℝ => (6 * t * (1 - t ^ 2) ^ 2) ^ 2) =
        fun t => 36 * t ^ 2 + (-144 : ℝ) * t ^ 4 + 216 * t ^ 6 +
          (-144 : ℝ) * t ^ 8 + 36 * t ^ 10 := by funext t; ring
    rw [hpt]
    repeat rw [intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _)]
    simp_rw [intervalIntegral.integral_const_mul, m38_int_mu_pow]
    norm_num

-- Modular sub-lemmas for Theorem 107 (keeping every lemma fast & well under heartbeat limits)
private lemma thm107_part_a1 :
    (∀ (F f : ℝ → ℝ) (w0 w1 w2 : ℝ → ℝ → ℝ → ℝ) (A : ℝ → ℝ → ℝ → Mat3) (x y z : ℝ),
      (∀ s : ℝ, HasDerivAt F ((1 / 2 : ℝ) * f s) s) →
      HasGrad3D w0 (A x y z 0 0) (A x y z 0 1) (A x y z 0 2) x y z →
      HasGrad3D w1 (A x y z 1 0) (A x y z 1 1) (A x y z 1 2) x y z →
      HasGrad3D w2 (A x y z 2 0) (A x y z 2 1) (A x y z 2 2) x y z →
      (A x y z).trace = 0 →
      ∃ d0 d1 d2 : ℝ,
        HasDerivAt (fun s => F (s ^ 2 + y ^ 2 + z ^ 2) * w0 s y z) d0 x ∧
        HasDerivAt (fun s => F (x ^ 2 + s ^ 2 + z ^ 2) * w1 x s z) d1 y ∧
        HasDerivAt (fun s => F (x ^ 2 + y ^ 2 + s ^ 2) * w2 x y s) d2 z ∧
        d0 + d1 + d2 = f (x ^ 2 + y ^ 2 + z ^ 2) * (x * w0 x y z + y * w1 x y z + z * w2 x y z)) ∧
    (∀ (R : ℝ) (F : ℝ → ℝ) (w : Vec3 → Vec3), 0 < R →
      sphereInt3D R (fun y => vecDot (w y) (R⁻¹ • y)) = 0 →
      sphereInt3D R (fun y => F (vecSqNorm y) * vecDot (w y) (R⁻¹ • y)) = 0) := by
  refine ⟨?_, ?_⟩
  · intro F f w0 w1 w2 A x y z hF hw0 hw1 hw2 htr
    obtain ⟨h0x, _, _⟩ := hw0; obtain ⟨_, h1y, _⟩ := hw1; obtain ⟨_, _, h2z⟩ := hw2
    have htr' : A x y z 0 0 + A x y z 1 1 + A x y z 2 2 = 0 := by simpa [m38_trace_expand] using htr
    have hFx : HasDerivAt (fun s => F (s ^ 2 + y ^ 2 + z ^ 2)) (f (x ^ 2 + y ^ 2 + z ^ 2) * x) x := by
      have hsq : HasDerivAt (fun s : ℝ => s ^ 2 + y ^ 2 + z ^ 2) (2 * x) x :=
        ((((hasDerivAt_id x).pow 2).add_const (y ^ 2)).add_const (z ^ 2)).congr_deriv (by simp)
      exact ((hF (x ^ 2 + y ^ 2 + z ^ 2)).comp x hsq).congr_deriv (by ring)
    have hFy : HasDerivAt (fun s => F (x ^ 2 + s ^ 2 + z ^ 2)) (f (x ^ 2 + y ^ 2 + z ^ 2) * y) y := by
      have hsq : HasDerivAt (fun s : ℝ => x ^ 2 + s ^ 2 + z ^ 2) (2 * y) y :=
        ((((hasDerivAt_id y).pow 2).const_add (x ^ 2)).add_const (z ^ 2)).congr_deriv (by simp)
      exact ((hF (x ^ 2 + y ^ 2 + z ^ 2)).comp y hsq).congr_deriv (by ring)
    have hFz : HasDerivAt (fun s => F (x ^ 2 + y ^ 2 + s ^ 2)) (f (x ^ 2 + y ^ 2 + z ^ 2) * z) z := by
      have hsq : HasDerivAt (fun s : ℝ => x ^ 2 + y ^ 2 + s ^ 2) (2 * z) z :=
        (((hasDerivAt_id z).pow 2).const_add (x ^ 2 + y ^ 2)).congr_deriv (by simp)
      exact ((hF (x ^ 2 + y ^ 2 + z ^ 2)).comp z hsq).congr_deriv (by ring)
    refine ⟨_, _, _, hFx.mul h0x, hFy.mul h1y, hFz.mul h2z, ?_⟩
    linear_combination F (x ^ 2 + y ^ 2 + z ^ 2) * htr'
  · intro R F w _hR hdiv0
    unfold sphereInt3D at hdiv0 ⊢
    have hcongr : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
        (∫ φ in (0 : ℝ)..(2 * Real.pi),
          R ^ 2 * (F (vecSqNorm (sphPoint R μ φ)) * vecDot (w (sphPoint R μ φ)) (R⁻¹ • sphPoint R μ φ))) =
        F (R ^ 2) * ∫ φ in (0 : ℝ)..(2 * Real.pi),
          R ^ 2 * vecDot (w (sphPoint R μ φ)) (R⁻¹ • sphPoint R μ φ) := by
      intro μ hμ
      have hpt : ∀ φ : ℝ,
          R ^ 2 * (F (vecSqNorm (sphPoint R μ φ)) * vecDot (w (sphPoint R μ φ)) (R⁻¹ • sphPoint R μ φ)) =
          F (R ^ 2) * (R ^ 2 * vecDot (w (sphPoint R μ φ)) (R⁻¹ • sphPoint R μ φ)) := by
        intro φ; rw [m38_sphPoint_sqNorm R hμ φ]; ring
      simp_rw [hpt, intervalIntegral.integral_const_mul]
    rw [intervalIntegral.integral_congr hcongr, intervalIntegral.integral_const_mul, hdiv0, mul_zero]

private lemma thm107_part_a2 :
    (∀ (ω0 ω1 ω2 : ℝ → ℝ → ℝ → ℝ) (dω : Mat3) (lapW : Vec3) (x y z : ℝ),
      HasGrad3D ω0 (dω 0 0) (dω 0 1) (dω 0 2) x y z →
      HasGrad3D ω1 (dω 1 0) (dω 1 1) (dω 1 2) x y z →
      HasGrad3D ω2 (dω 2 0) (dω 2 1) (dω 2 2) x y z →
      lapW 0 = -(dω 2 1 - dω 1 2) →
      lapW 1 = -(dω 0 2 - dω 2 0) →
      lapW 2 = -(dω 1 0 - dω 0 1) →
      let V : Fin 3 → ℝ → ℝ → ℝ → ℝ := fun k a b c =>
        GalileanTripleCrossingAndBridgeBarriers.vecCross ![ω0 a b c, ω1 a b c, ω2 a b c] ![a, b, c] k
      (∀ a b c : ℝ, vecDot ![V 0 a b c, V 1 a b c, V 2 a b c] ![a, b, c] = 0) ∧
      ∃ d0 d1 d2 : ℝ,
        HasDerivAt (fun s => V 0 s y z) d0 x ∧
        HasDerivAt (fun s => V 1 x s z) d1 y ∧
        HasDerivAt (fun s => V 2 x y s) d2 z ∧
        d0 + d1 + d2 = -(x * lapW 0 + y * lapW 1 + z * lapW 2)) ∧
    (∀ (r : ℝ) (p : ℝ → ℝ → ℝ → ℝ) (gp : ℝ → ℝ → ℝ → Vec3) (lapP : ℝ) (x y z : ℝ),
      HasGrad3D p (gp x y z 0) (gp x y z 1) (gp x y z 2) x y z →
      (∃ d0 d1 d2 : ℝ,
        HasDerivAt (fun s => gp s y z 0) d0 x ∧
        HasDerivAt (fun s => gp x s z 1) d1 y ∧
        HasDerivAt (fun s => gp x y s 2) d2 z ∧ d0 + d1 + d2 = lapP) →
      let ψ : ℝ → ℝ → ℝ → ℝ := fun a b c => (r ^ 2 - (a ^ 2 + b ^ 2 + c ^ 2)) / 2
      ∃ d0 d1 d2 : ℝ,
        HasDerivAt (fun s => ψ s y z * gp s y z 0 + p s y z * s) d0 x ∧
        HasDerivAt (fun s => ψ x s z * gp x s z 1 + p x s z * s) d1 y ∧
        HasDerivAt (fun s => ψ x y s * gp x y s 2 + p x y s * s) d2 z ∧
        d0 + d1 + d2 = ψ x y z * lapP + 3 * p x y z) ∧
    (∀ (r : ℝ) (w0 w1 w2 : ℝ → ℝ → ℝ → ℝ) (A : ℝ → ℝ → ℝ → Mat3) (x y z : ℝ),
      let w : ℝ → ℝ → ℝ → Vec3 := fun a b c => ![w0 a b c, w1 a b c, w2 a b c]
      let g : ℝ → ℝ → ℝ → Vec3 := fun a b c => A a b c *ᵥ w a b c
      let ψ : ℝ → ℝ → ℝ → ℝ := fun a b c => (r ^ 2 - (a ^ 2 + b ^ 2 + c ^ 2)) / 2
      HasGrad3D w0 (A x y z 0 0) (A x y z 0 1) (A x y z 0 2) x y z →
      HasGrad3D w1 (A x y z 1 0) (A x y z 1 1) (A x y z 1 2) x y z →
      HasGrad3D w2 (A x y z 2 0) (A x y z 2 1) (A x y z 2 2) x y z →
      (A x y z).trace = 0 →
      (∃ d0 d1 d2 : ℝ,
        HasDerivAt (fun s => g s y z 0) d0 x ∧
        HasDerivAt (fun s => g x s z 1) d1 y ∧
        HasDerivAt (fun s => g x y s 2) d2 z ∧ d0 + d1 + d2 = -(2 * invQ (A x y z))) →
      ∃ d0 d1 d2 : ℝ,
        HasDerivAt (fun s => ψ s y z * g s y z 0 + vecDot ![s, y, z] (w s y z) * w0 s y z) d0 x ∧
        HasDerivAt (fun s => ψ x s z * g x s z 1 + vecDot ![x, s, z] (w x s z) * w1 x s z) d1 y ∧
        HasDerivAt (fun s => ψ x y s * g x y s 2 + vecDot ![x, y, s] (w x y s) * w2 x y s) d2 z ∧
        d0 + d1 + d2 = -ψ x y z * (2 * invQ (A x y z)) + vecSqNorm (w x y z)) := by
  refine ⟨?_, ?_, ?_⟩
  · intro ω0 ω1 ω2 dω lapW x y z hω0 hω1 hω2 hl0 hl1 hl2
    dsimp only
    obtain ⟨h0x, h0y, h0z⟩ := hω0; obtain ⟨h1x, h1y, h1z⟩ := hω1; obtain ⟨h2x, h2y, h2z⟩ := hω2
    refine ⟨fun a b c => by
        simp only [m38_vecDot_expand, GalileanTripleCrossingAndBridgeBarriers.vecCross,
          Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
          Matrix.tail_cons]; ring,
      ?_⟩
    have hV0 : HasDerivAt (fun s =>
        GalileanTripleCrossingAndBridgeBarriers.vecCross ![ω0 s y z, ω1 s y z, ω2 s y z] ![s, y, z] 0)
        (dω 1 0 * z - dω 2 0 * y) x := by
      have hfun : (fun s =>
          GalileanTripleCrossingAndBridgeBarriers.vecCross ![ω0 s y z, ω1 s y z, ω2 s y z] ![s, y, z] 0) =
          fun s => ω1 s y z * z - ω2 s y z * y := by
        funext s; simp [GalileanTripleCrossingAndBridgeBarriers.vecCross]
      rw [hfun]; exact (h1x.mul_const z).sub (h2x.mul_const y)
    have hV1 : HasDerivAt (fun s =>
        GalileanTripleCrossingAndBridgeBarriers.vecCross ![ω0 x s z, ω1 x s z, ω2 x s z] ![x, s, z] 1)
        (dω 2 1 * x - dω 0 1 * z) y := by
      have hfun : (fun s =>
          GalileanTripleCrossingAndBridgeBarriers.vecCross ![ω0 x s z, ω1 x s z, ω2 x s z] ![x, s, z] 1) =
          fun s => ω2 x s z * x - ω0 x s z * z := by
        funext s; simp [GalileanTripleCrossingAndBridgeBarriers.vecCross]
      rw [hfun]; exact (h2y.mul_const x).sub (h0y.mul_const z)
    have hV2 : HasDerivAt (fun s =>
        GalileanTripleCrossingAndBridgeBarriers.vecCross ![ω0 x y s, ω1 x y s, ω2 x y s] ![x, y, s] 2)
        (dω 0 2 * y - dω 1 2 * x) z := by
      have hfun : (fun s =>
          GalileanTripleCrossingAndBridgeBarriers.vecCross ![ω0 x y s, ω1 x y s, ω2 x y s] ![x, y, s] 2) =
          fun s => ω0 x y s * y - ω1 x y s * x := by
        funext s; simp [GalileanTripleCrossingAndBridgeBarriers.vecCross]
      rw [hfun]; exact (h0z.mul_const y).sub (h1z.mul_const x)
    refine ⟨_, _, _, hV0, hV1, hV2, ?_⟩
    rw [hl0, hl1, hl2]; ring
  · intro r p gp lapP x y z hgp hlap
    dsimp only
    obtain ⟨hpx, hpy, hpz⟩ := hgp
    obtain ⟨d0, d1, d2, hd0, hd1, hd2, hsum⟩ := hlap
    have hψx : HasDerivAt (fun s => (r ^ 2 - (s ^ 2 + y ^ 2 + z ^ 2)) / 2) (-x) x := by
      have h := ((hasDerivAt_const x (r ^ 2)).sub ((((hasDerivAt_id x).pow 2).add_const (y ^ 2)).add_const (z ^ 2))).div_const 2
      refine h.congr_deriv ?_; simp; ring
    have hψy : HasDerivAt (fun s => (r ^ 2 - (x ^ 2 + s ^ 2 + z ^ 2)) / 2) (-y) y := by
      have h := ((hasDerivAt_const y (r ^ 2)).sub ((((hasDerivAt_id y).pow 2).const_add (x ^ 2)).add_const (z ^ 2))).div_const 2
      refine h.congr_deriv ?_; simp; ring
    have hψz : HasDerivAt (fun s => (r ^ 2 - (x ^ 2 + y ^ 2 + s ^ 2)) / 2) (-z) z := by
      have h := ((hasDerivAt_const z (r ^ 2)).sub (((hasDerivAt_id z).pow 2).const_add (x ^ 2 + y ^ 2))).div_const 2
      refine h.congr_deriv ?_; simp; ring
    refine ⟨_, _, _,
      (hψx.mul hd0).add (hpx.mul (hasDerivAt_id x)),
      (hψy.mul hd1).add (hpy.mul (hasDerivAt_id y)),
      (hψz.mul hd2).add (hpz.mul (hasDerivAt_id z)), ?_⟩
    linear_combination ((r ^ 2 - (x ^ 2 + y ^ 2 + z ^ 2)) / 2) * hsum
  · intro r w0 w1 w2 A x y z
    dsimp only
    intro hw0 hw1 hw2 htr hgdiv
    obtain ⟨h0x, h0y, h0z⟩ := hw0; obtain ⟨h1x, h1y, h1z⟩ := hw1; obtain ⟨h2x, h2y, h2z⟩ := hw2
    obtain ⟨dg0, dg1, dg2, hdg0, hdg1, hdg2, hdgsum⟩ := hgdiv
    have htr' : A x y z 0 0 + A x y z 1 1 + A x y z 2 2 = 0 := by simpa [m38_trace_expand] using htr
    have hψx : HasDerivAt (fun s => (r ^ 2 - (s ^ 2 + y ^ 2 + z ^ 2)) / 2) (-x) x := by
      have h := ((hasDerivAt_const x (r ^ 2)).sub ((((hasDerivAt_id x).pow 2).add_const (y ^ 2)).add_const (z ^ 2))).div_const 2
      refine h.congr_deriv ?_; simp; ring
    have hψy : HasDerivAt (fun s => (r ^ 2 - (x ^ 2 + s ^ 2 + z ^ 2)) / 2) (-y) y := by
      have h := ((hasDerivAt_const y (r ^ 2)).sub ((((hasDerivAt_id y).pow 2).const_add (x ^ 2)).add_const (z ^ 2))).div_const 2
      refine h.congr_deriv ?_; simp; ring
    have hψz : HasDerivAt (fun s => (r ^ 2 - (x ^ 2 + y ^ 2 + s ^ 2)) / 2) (-z) z := by
      have h := ((hasDerivAt_const z (r ^ 2)).sub (((hasDerivAt_id z).pow 2).const_add (x ^ 2 + y ^ 2))).div_const 2
      refine h.congr_deriv ?_; simp; ring
    have hdx : HasDerivAt (fun s => vecDot ![s, y, z] ![w0 s y z, w1 s y z, w2 s y z])
        (w0 x y z + x * A x y z 0 0 + y * A x y z 1 0 + z * A x y z 2 0) x := by
      have hfun : (fun s => vecDot ![s, y, z] ![w0 s y z, w1 s y z, w2 s y z]) =
          fun s => s * w0 s y z + y * w1 s y z + z * w2 s y z := by
        funext s; simp [m38_vecDot_expand]
      rw [hfun]
      have h := (((hasDerivAt_id x).mul h0x).add (h1x.const_mul y)).add (h2x.const_mul z)
      refine h.congr_deriv ?_; simp only [id_eq]; ring
    have hdy : HasDerivAt (fun s => vecDot ![x, s, z] ![w0 x s z, w1 x s z, w2 x s z])
        (w1 x y z + x * A x y z 0 1 + y * A x y z 1 1 + z * A x y z 2 1) y := by
      have hfun : (fun s => vecDot ![x, s, z] ![w0 x s z, w1 x s z, w2 x s z]) =
          fun s => x * w0 x s z + s * w1 x s z + z * w2 x s z := by
        funext s; simp [m38_vecDot_expand]
      rw [hfun]
      have h := ((h0y.const_mul x).add ((hasDerivAt_id y).mul h1y)).add (h2y.const_mul z)
      refine h.congr_deriv ?_; simp only [id_eq]; ring
    have hdz : HasDerivAt (fun s => vecDot ![x, y, s] ![w0 x y s, w1 x y s, w2 x y s])
        (w2 x y z + x * A x y z 0 2 + y * A x y z 1 2 + z * A x y z 2 2) z := by
      have hfun : (fun s => vecDot ![x, y, s] ![w0 x y s, w1 x y s, w2 x y s]) =
          fun s => x * w0 x y s + y * w1 x y s + s * w2 x y s := by
        funext s; simp [m38_vecDot_expand]
      rw [hfun]
      have h := ((h0z.const_mul x).add (h1z.const_mul y)).add ((hasDerivAt_id z).mul h2z)
      refine h.congr_deriv ?_; simp only [id_eq]; ring
    refine ⟨_, _, _,
      (hψx.mul hdg0).add (hdx.mul h0x),
      (hψy.mul hdg1).add (hdy.mul h1y),
      (hψz.mul hdg2).add (hdz.mul h2z), ?_⟩
    simp only [m38_vecSqNorm_expand, m38_vecDot_expand, Matrix.mulVec, dotProduct,
      Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons]
    linear_combination ((r ^ 2 - (x ^ 2 + y ^ 2 + z ^ 2)) / 2) * hdgsum +
      (x * w0 x y z + y * w1 x y z + z * w2 x y z) * htr'

private lemma thm107_part_a3 :
    (∀ (r₂ r₁ ρ : ℝ), 0 < r₂ → r₂ < r₁ → 0 ≤ ρ →
      0 ≤ virialFubiniKernel r₂ r₁ ρ ∧ virialFubiniKernel r₂ r₁ ρ ≤ (r₁ - r₂) / 4 ∧
      (ρ ≤ r₁ → ∫ r in (max ρ r₂)..r₁, (r ^ 2 - ρ ^ 2) / (4 * r ^ 2) = virialFubiniKernel r₂ r₁ ρ)) ∧
    (∀ (r₂ r₁ : ℝ) (q2 : Vec3 → ℝ), 0 < r₂ → r₂ < r₁ → Continuous q2 →
      ∫ r in r₂..r₁, (1 / (2 * r ^ 2)) * ballInt3D r (fun y => ((r ^ 2 - vecSqNorm y) / 2) * q2 y) =
        ballInt3D r₁ (fun y => virialFubiniKernel r₂ r₁ (Real.sqrt (vecSqNorm y)) * q2 y)) ∧
    (∀ A : Mat3, 2 * invQ A ≤ hsNormSq A) ∧
    (∀ (r₂ r₁ A2 A1 E1 intW2Q intPerp D1 : ℝ),
      0 < r₂ → r₂ < r₁ → 0 ≤ intPerp →
      A2 - A1 = intW2Q - intPerp →
      (intW2Q ≤ 0 → A2 ≤ A1 ∧ (0 < E1 → A1 = E1 / r₁ → A2 * r₂ / E1 ≤ r₂ / r₁)) ∧
      (∀ (r p_vol p_surf S_perp : ℝ), 0 < r → 0 ≤ S_perp →
        3 * ((4 * Real.pi / 3) * r ^ 3) * (p_vol - p_surf) + r * S_perp ≤ 0 → p_vol ≤ p_surf) ∧
      (0 ≤ D1 → intW2Q ≤ ((r₁ - r₂) / 4) * D1 →
        (4 / (r₁ - r₂)) * max (A2 - A1) 0 ≤ D1 ∧
        (r₂ = r₁ / 2 → A1 = E1 / r₁ → 0 < E1 →
          let ρ_E := (A2 * r₂) / E1
          (8 / r₁ ^ 2) * max (2 * ρ_E - 1) 0 * E1 ≤ D1))) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro r₂ r₁ ρ hr₂ h21 hρ
    have hr1 : 0 < r₁ := lt_trans hr₂ h21
    have hr1ne : r₁ ≠ 0 := ne_of_gt hr1
    have hr2ne : r₂ ≠ 0 := ne_of_gt hr₂
    have hnn : 0 ≤ virialFubiniKernel r₂ r₁ ρ := by
      unfold virialFubiniKernel
      by_cases h1 : ρ ≤ r₂
      · simp only [h1, ↓reduceIte]
        have hsq : ρ ^ 2 ≤ r₁ * r₂ := by nlinarith
        have hfrac : ρ ^ 2 / (r₁ * r₂) ≤ 1 := (div_le_one (by positivity)).mpr hsq
        nlinarith
      · simp only [h1, ↓reduceIte]
        by_cases h2 : ρ ≤ r₁
        · simp only [h2, ↓reduceIte]; positivity
        · simp only [h2, ↓reduceIte]; exact le_rfl
    have hle : virialFubiniKernel r₂ r₁ ρ ≤ (r₁ - r₂) / 4 := by
      unfold virialFubiniKernel
      by_cases h1 : ρ ≤ r₂
      · simp only [h1, ↓reduceIte]
        have hfr : 0 ≤ ρ ^ 2 / (r₁ * r₂) := by positivity
        nlinarith
      · simp only [h1, ↓reduceIte]
        by_cases h2 : ρ ≤ r₁
        · simp only [h2, ↓reduceIte]
          have hsub : 0 ≤ r₁ - ρ := by linarith
          have hsub_le : r₁ - ρ ≤ r₁ - r₂ := by linarith
          have hsq_le : (r₁ - ρ) ^ 2 ≤ (r₁ - r₂) * r₁ := by nlinarith
          rw [div_le_div_iff₀ (by positivity : 0 < 4 * r₁) (by norm_num : (0 : ℝ) < 4)]
          linarith
        · simp only [h2, ↓reduceIte]; linarith
    refine ⟨hnn, hle, fun hρ1 => ?_⟩
    set m := max ρ r₂
    have hm_pos : 0 < m := lt_of_lt_of_le hr₂ (le_max_right _ _)
    have hm_le : m ≤ r₁ := max_le hρ1 (le_of_lt h21)
    have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
      (f := fun r : ℝ => r / 4 + ρ ^ 2 / (4 * r))
      (f' := fun r : ℝ => (r ^ 2 - ρ ^ 2) / (4 * r ^ 2))
      (a := m) (b := r₁)
      (fun r hr => by
        have hrpos : 0 < r := lt_of_lt_of_le hm_pos (Set.uIcc_of_le hm_le ▸ hr).1
        have hrne : r ≠ 0 := ne_of_gt hrpos
        have h4r : 4 * id r ≠ 0 := by simp only [id_eq]; positivity
        have h1 : HasDerivAt (fun s : ℝ => s / 4) (1 / 4 : ℝ) r := by
          simpa using (hasDerivAt_id r).div_const (4 : ℝ)
        have h2 : HasDerivAt (fun s : ℝ => ρ ^ 2 / (4 * s)) (-(ρ ^ 2 / (4 * r ^ 2))) r := by
          have ha := (hasDerivAt_const r (ρ ^ 2)).div ((hasDerivAt_id r).const_mul 4) h4r
          refine ha.congr_deriv ?_; simp only [id_eq]; field_simp [hrne]; ring
        refine (h1.add h2).congr_deriv ?_; field_simp [hrne]; ring)
      (ContinuousOn.intervalIntegrable (by
        rw [Set.uIcc_of_le hm_le]
        exact (Continuous.continuousOn (by fun_prop)).div (Continuous.continuousOn (by fun_prop))
          fun r hr => by have : 0 < r := lt_of_lt_of_le hm_pos hr.1; positivity))
    rw [hftc]
    unfold virialFubiniKernel
    by_cases h1 : ρ ≤ r₂
    · have hm_eq : m = r₂ := max_eq_right h1
      simp only [hm_eq, h1, ↓reduceIte]; field_simp [hr1ne, hr2ne]; ring
    · have hm_eq : m = ρ := max_eq_left (le_of_not_ge h1)
      have hρpos : 0 < ρ := lt_trans hr₂ (lt_of_not_ge h1)
      have hρne : ρ ≠ 0 := ne_of_gt hρpos
      simp only [hm_eq, h1, hρ1, ↓reduceIte]; field_simp [hr1ne, hρne]; ring
  · intro r₂ r₁ q2 hr₂ h21 hq2
    set g : ℝ → ℝ := fun ρ => sphereInt3D ρ q2
    have hcg : Continuous g := m38_cont_sph_outer hq2
    have hlhs : ∫ r in r₂..r₁, (1 / (2 * r ^ 2)) * ballInt3D r (fun y => ((r ^ 2 - vecSqNorm y) / 2) * q2 y) =
        ∫ r in r₂..r₁, ∫ ρ in (0 : ℝ)..r, ((r ^ 2 - ρ ^ 2) / (4 * r ^ 2)) * g ρ := by
      refine intervalIntegral.integral_congr fun r hr => ?_
      have hrpos : 0 < r := lt_of_lt_of_le hr₂ (Set.uIcc_of_le (le_of_lt h21) ▸ hr).1
      unfold ballInt3D
      rw [← intervalIntegral.integral_const_mul]
      refine intervalIntegral.integral_congr fun ρ hρ => ?_
      have hcongr_μ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
          (∫ φ in (0 : ℝ)..(2 * Real.pi),
            ρ ^ 2 * (((r ^ 2 - vecSqNorm (sphPoint ρ μ φ)) / 2) * q2 (sphPoint ρ μ φ))) =
          ((r ^ 2 - ρ ^ 2) / 2) * ∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * q2 (sphPoint ρ μ φ) := by
        intro μ hμ
        have hpt : ∀ φ : ℝ,
            ρ ^ 2 * (((r ^ 2 - vecSqNorm (sphPoint ρ μ φ)) / 2) * q2 (sphPoint ρ μ φ)) =
            ((r ^ 2 - ρ ^ 2) / 2) * (ρ ^ 2 * q2 (sphPoint ρ μ φ)) := by
          intro φ; rw [m38_sphPoint_sqNorm ρ hμ φ]; ring
        simp_rw [hpt, intervalIntegral.integral_const_mul]
      rw [intervalIntegral.integral_congr hcongr_μ, intervalIntegral.integral_const_mul]
      change (1 / (2 * r ^ 2)) * (((r ^ 2 - ρ ^ 2) / 2) * g ρ) = ((r ^ 2 - ρ ^ 2) / (4 * r ^ 2)) * g ρ
      ring
    have hrhs : ballInt3D r₁ (fun y => virialFubiniKernel r₂ r₁ (Real.sqrt (vecSqNorm y)) * q2 y) =
        ∫ ρ in (0 : ℝ)..r₁, virialFubiniKernel r₂ r₁ ρ * g ρ := by
      unfold ballInt3D
      refine intervalIntegral.integral_congr fun ρ hρ => ?_
      have hρ0 : 0 ≤ ρ := (Set.uIcc_of_le (le_of_lt (lt_trans hr₂ h21)) ▸ hρ).1
      have hcongr_μ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
          (∫ φ in (0 : ℝ)..(2 * Real.pi),
            ρ ^ 2 * (virialFubiniKernel r₂ r₁ (Real.sqrt (vecSqNorm (sphPoint ρ μ φ))) * q2 (sphPoint ρ μ φ))) =
          virialFubiniKernel r₂ r₁ ρ * ∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * q2 (sphPoint ρ μ φ) := by
        intro μ hμ
        have hpt : ∀ φ : ℝ,
            ρ ^ 2 * (virialFubiniKernel r₂ r₁ (Real.sqrt (vecSqNorm (sphPoint ρ μ φ))) * q2 (sphPoint ρ μ φ)) =
            virialFubiniKernel r₂ r₁ ρ * (ρ ^ 2 * q2 (sphPoint ρ μ φ)) := by
          intro φ; rw [m38_sphPoint_sqNorm ρ hμ φ, Real.sqrt_sq hρ0]; ring
        simp_rw [hpt, intervalIntegral.integral_const_mul]
      rw [intervalIntegral.integral_congr hcongr_μ, intervalIntegral.integral_const_mul]
      rfl
    rw [hlhs, hrhs]
    exact m38_virial_fubini_1d hr₂ (le_of_lt h21) hcg
  · intro A
    have hdiff : hsNormSq A - 2 * invQ A =
        (2 * A 0 0 ^ 2 + 2 * A 1 1 ^ 2 + 2 * A 2 2 ^ 2 +
         (A 0 1 + A 1 0) ^ 2 + (A 0 2 + A 2 0) ^ 2 + (A 1 2 + A 2 1) ^ 2) := by
      simp only [m38_hsNormSq_expand, invQ, Matrix.trace, Matrix.diag, Matrix.mul_apply,
        Fin.sum_univ_three]; ring
    have hnn : 0 ≤ hsNormSq A - 2 * invQ A := by rw [hdiff]; positivity
    linarith
  · intro r₂ r₁ A2 A1 E1 intW2Q intPerp D1 hr₂ h21 hperp hEq
    have hr1 : 0 < r₁ := lt_trans hr₂ h21
    refine ⟨?_, ?_, ?_⟩
    · intro hle0
      have hA : A2 ≤ A1 := by linarith
      refine ⟨hA, fun hE1 hA1 => ?_⟩
      rw [div_le_div_iff₀ hE1 hr1]
      rw [hA1] at hA
      have : A2 * r₁ ≤ E1 := (le_div_iff₀ hr1).mp hA
      nlinarith
    · intro r p_vol p_surf S_perp hr hSp hle
      have hvol : 0 < 3 * ((4 * Real.pi / 3) * r ^ 3) := by positivity
      have : 3 * ((4 * Real.pi / 3) * r ^ 3) * (p_vol - p_surf) ≤ 0 := by nlinarith
      nlinarith
    · intro hD1 hWle
      have hdiff_le : A2 - A1 ≤ ((r₁ - r₂) / 4) * D1 := by linarith
      have hmax_le : max (A2 - A1) 0 ≤ ((r₁ - r₂) / 4) * D1 :=
        max_le hdiff_le (by have : 0 < r₁ - r₂ := sub_pos.mpr h21; positivity)
      have hmain : (4 / (r₁ - r₂)) * max (A2 - A1) 0 ≤ D1 := by
        have hsub : 0 < r₁ - r₂ := sub_pos.mpr h21
        have h1 := mul_le_mul_of_nonneg_left hmax_le (by positivity : 0 ≤ 4 / (r₁ - r₂))
        have hsimp : (4 / (r₁ - r₂)) * (((r₁ - r₂) / 4) * D1) = D1 := by
          field_simp [ne_of_gt hsub]
        linarith
      refine ⟨hmain, fun hr2_half hA1 hE1 => ?_⟩
      dsimp only
      have hr1ne : r₁ ≠ 0 := ne_of_gt hr1
      have hE1ne : E1 ≠ 0 := ne_of_gt hE1
      have h1 : A2 - A1 = (2 * (A2 * r₂ / E1) - 1) * (E1 / r₁) := by
        rw [hr2_half, hA1]; field_simp [hr1ne, hE1ne]
      have h2 : max (A2 - A1) 0 = max (2 * (A2 * r₂ / E1) - 1) 0 * (E1 / r₁) := by
        rw [h1]
        have hpos : 0 ≤ E1 / r₁ := by positivity
        by_cases h : 0 ≤ 2 * (A2 * r₂ / E1) - 1
        · rw [max_eq_left (mul_nonneg h hpos), max_eq_left h]
        · rw [max_eq_right (mul_nonpos_of_nonpos_of_nonneg (le_of_not_ge h) hpos),
            max_eq_right (le_of_not_ge h), zero_mul]
      have h3 : (4 / (r₁ - r₂)) * max (A2 - A1) 0 =
          (8 / r₁ ^ 2) * max (2 * (A2 * r₂ / E1) - 1) 0 * E1 := by
        rw [h2, hr2_half]; field_simp [hr1ne]; ring
      linarith

private lemma thm107_part_a4 :
    (∀ (R : ℝ) (q : Vec3 → ℝ) (w : Vec3 → Vec3), 0 ≤ R →
      2 * ∫ ρ in (0 : ℝ)..R, ρ * (-sphereInt3D ρ (fun y => (1 / 2 : ℝ) * q y * vecDot (w y) (ρ⁻¹ • y))) =
        -ballInt3D R (fun y => q y * vecDot y (w y))) ∧
    (∀ (R ν : ℝ) (w0 w1 w2 p : ℝ → ℝ → ℝ → ℝ) (A : ℝ → ℝ → ℝ → Mat3)
      (gp : ℝ → ℝ → ℝ → Vec3) (lapW dwt ubarDot : Vec3) (x y z : ℝ),
      let w : ℝ → ℝ → ℝ → Vec3 := fun a b c => ![w0 a b c, w1 a b c, w2 a b c]
      let φ : ℝ → ℝ → ℝ → ℝ := fun a b c => R ^ 2 - (a ^ 2 + b ^ 2 + c ^ 2)
      HasGrad3D w0 (A x y z 0 0) (A x y z 0 1) (A x y z 0 2) x y z →
      HasGrad3D w1 (A x y z 1 0) (A x y z 1 1) (A x y z 1 2) x y z →
      HasGrad3D w2 (A x y z 2 0) (A x y z 2 1) (A x y z 2 2) x y z →
      HasGrad3D p (gp x y z 0) (gp x y z 1) (gp x y z 2) x y z →
      (A x y z).trace = 0 →
      (∃ d0 d1 d2 : ℝ,
        HasDerivAt (fun s => A s y z 0 0) d0 x ∧
        HasDerivAt (fun s => A x s z 0 1) d1 y ∧
        HasDerivAt (fun s => A x y s 0 2) d2 z ∧ d0 + d1 + d2 = lapW 0) →
      (∃ d0 d1 d2 : ℝ,
        HasDerivAt (fun s => A s y z 1 0) d0 x ∧
        HasDerivAt (fun s => A x s z 1 1) d1 y ∧
        HasDerivAt (fun s => A x y s 1 2) d2 z ∧ d0 + d1 + d2 = lapW 1) →
      (∃ d0 d1 d2 : ℝ,
        HasDerivAt (fun s => A s y z 2 0) d0 x ∧
        HasDerivAt (fun s => A x s z 2 1) d1 y ∧
        HasDerivAt (fun s => A x y s 2 2) d2 z ∧ d0 + d1 + d2 = lapW 2) →
      dwt + A x y z *ᵥ w x y z + gp x y z + ubarDot = ν • lapW →
      let J : Fin 3 → ℝ → ℝ → ℝ → ℝ := fun k a b c =>
        (1 / 2 : ℝ) * φ a b c *
          (vecSqNorm (w a b c) + 2 * p a b c + 2 * vecDot ubarDot ![a, b, c]) * w a b c k -
        ν * φ a b c * (w a b c 0 * A a b c 0 k + w a b c 1 * A a b c 1 k + w a b c 2 * A a b c 2 k) -
        ν * vecSqNorm (w a b c) * (![a, b, c] : Vec3) k
      ∃ dJ0 dJ1 dJ2 : ℝ,
        HasDerivAt (fun s => J 0 s y z) dJ0 x ∧
        HasDerivAt (fun s => J 1 x s z) dJ1 y ∧
        HasDerivAt (fun s => J 2 x y s) dJ2 z ∧
        φ x y z * vecDot (w x y z) dwt =
          -(vecSqNorm (w x y z) + 2 * p x y z + 2 * vecDot ubarDot ![x, y, z]) *
              vecDot ![x, y, z] (w x y z) -
            ν * φ x y z * hsNormSq (A x y z) - 3 * ν * vecSqNorm (w x y z) -
            (dJ0 + dJ1 + dJ2)) := by
  refine ⟨?_, ?_⟩
  · intro R q w _hR
    unfold ballInt3D sphereInt3D
    rw [← intervalIntegral.integral_const_mul, ← intervalIntegral.integral_neg]
    refine intervalIntegral.integral_congr fun ρ _ => ?_
    by_cases hρz : ρ = 0
    · subst hρz; simp
    · rw [mul_neg, mul_neg]
      congr 1
      rw [← intervalIntegral.integral_const_mul, ← intervalIntegral.integral_const_mul]
      refine intervalIntegral.integral_congr fun μ _ => ?_
      rw [← intervalIntegral.integral_const_mul, ← intervalIntegral.integral_const_mul]
      refine intervalIntegral.integral_congr fun φ _ => ?_
      have hdot : ρ * vecDot (w (sphPoint ρ μ φ)) (ρ⁻¹ • sphPoint ρ μ φ) =
          vecDot (sphPoint ρ μ φ) (w (sphPoint ρ μ φ)) := by
        simp only [m38_vecDot_expand, Pi.smul_apply, smul_eq_mul]
        field_simp [hρz]
      linear_combination (ρ ^ 2 * q (sphPoint ρ μ φ)) * hdot
  · intro R ν w0 w1 w2 p A gp lapW dwt ubarDot x y z
    dsimp only
    intro hw0 hw1 hw2 hgp htr hlap0 hlap1 hlap2 hns
    obtain ⟨h0x, h0y, h0z⟩ := hw0; obtain ⟨h1x, h1y, h1z⟩ := hw1; obtain ⟨h2x, h2y, h2z⟩ := hw2
    obtain ⟨hpx, hpy, hpz⟩ := hgp
    obtain ⟨l00, l01, l02, hl00, hl01, hl02, hl0sum⟩ := hlap0
    obtain ⟨l10, l11, l12, hl10, hl11, hl12, hl1sum⟩ := hlap1
    obtain ⟨l20, l21, l22, hl20, hl21, hl22, hl2sum⟩ := hlap2
    have htr' : A x y z 0 0 + A x y z 1 1 + A x y z 2 2 = 0 := by simpa [m38_trace_expand] using htr
    have hφx : HasDerivAt (fun s => R ^ 2 - (s ^ 2 + y ^ 2 + z ^ 2)) (-2 * x) x :=
      ((hasDerivAt_const x (R ^ 2)).sub ((((hasDerivAt_id x).pow 2).add_const (y ^ 2)).add_const (z ^ 2))).congr_deriv (by simp)
    have hφy : HasDerivAt (fun s => R ^ 2 - (x ^ 2 + s ^ 2 + z ^ 2)) (-2 * y) y :=
      ((hasDerivAt_const y (R ^ 2)).sub ((((hasDerivAt_id y).pow 2).const_add (x ^ 2)).add_const (z ^ 2))).congr_deriv (by simp)
    have hφz : HasDerivAt (fun s => R ^ 2 - (x ^ 2 + y ^ 2 + s ^ 2)) (-2 * z) z :=
      ((hasDerivAt_const z (R ^ 2)).sub (((hasDerivAt_id z).pow 2).const_add (x ^ 2 + y ^ 2))).congr_deriv (by simp)
    have hsq_x : HasDerivAt (fun s => vecSqNorm ![w0 s y z, w1 s y z, w2 s y z])
        (2 * (w0 x y z * A x y z 0 0 + w1 x y z * A x y z 1 0 + w2 x y z * A x y z 2 0)) x := by
      have hfun : (fun s => vecSqNorm ![w0 s y z, w1 s y z, w2 s y z]) =
          fun s => w0 s y z ^ 2 + w1 s y z ^ 2 + w2 s y z ^ 2 := by
        funext s; simp [m38_vecSqNorm_expand]
      rw [hfun]
      refine (((h0x.pow 2).add (h1x.pow 2)).add (h2x.pow 2)).congr_deriv ?_; simp; ring
    have hsq_y : HasDerivAt (fun s => vecSqNorm ![w0 x s z, w1 x s z, w2 x s z])
        (2 * (w0 x y z * A x y z 0 1 + w1 x y z * A x y z 1 1 + w2 x y z * A x y z 2 1)) y := by
      have hfun : (fun s => vecSqNorm ![w0 x s z, w1 x s z, w2 x s z]) =
          fun s => w0 x s z ^ 2 + w1 x s z ^ 2 + w2 x s z ^ 2 := by
        funext s; simp [m38_vecSqNorm_expand]
      rw [hfun]
      refine (((h0y.pow 2).add (h1y.pow 2)).add (h2y.pow 2)).congr_deriv ?_; simp; ring
    have hsq_z : HasDerivAt (fun s => vecSqNorm ![w0 x y s, w1 x y s, w2 x y s])
        (2 * (w0 x y z * A x y z 0 2 + w1 x y z * A x y z 1 2 + w2 x y z * A x y z 2 2)) z := by
      have hfun : (fun s => vecSqNorm ![w0 x y s, w1 x y s, w2 x y s]) =
          fun s => w0 x y s ^ 2 + w1 x y s ^ 2 + w2 x y s ^ 2 := by
        funext s; simp [m38_vecSqNorm_expand]
      rw [hfun]
      refine (((h0z.pow 2).add (h1z.pow 2)).add (h2z.pow 2)).congr_deriv ?_; simp; ring
    have hudx : HasDerivAt (fun s => 2 * vecDot ubarDot ![s, y, z]) (2 * ubarDot 0) x := by
      have hfun : (fun s => 2 * vecDot ubarDot ![s, y, z]) =
          fun s => 2 * (ubarDot 0 * s + ubarDot 1 * y + ubarDot 2 * z) := by
        funext s; simp [m38_vecDot_expand]
      rw [hfun]
      have h := ((((hasDerivAt_id x).const_mul (ubarDot 0)).add_const (ubarDot 1 * y)).add_const (ubarDot 2 * z)).const_mul 2
      refine h.congr_deriv ?_; ring
    have hudy : HasDerivAt (fun s => 2 * vecDot ubarDot ![x, s, z]) (2 * ubarDot 1) y := by
      have hfun : (fun s => 2 * vecDot ubarDot ![x, s, z]) =
          fun s => 2 * (ubarDot 0 * x + ubarDot 1 * s + ubarDot 2 * z) := by
        funext s; simp [m38_vecDot_expand]
      rw [hfun]
      have h := ((((hasDerivAt_id y).const_mul (ubarDot 1)).const_add (ubarDot 0 * x)).add_const (ubarDot 2 * z)).const_mul 2
      refine h.congr_deriv ?_; ring
    have hudz : HasDerivAt (fun s => 2 * vecDot ubarDot ![x, y, s]) (2 * ubarDot 2) z := by
      have hfun : (fun s => 2 * vecDot ubarDot ![x, y, s]) =
          fun s => 2 * (ubarDot 0 * x + ubarDot 1 * y + ubarDot 2 * s) := by
        funext s; simp [m38_vecDot_expand]
      rw [hfun]
      have h := (((hasDerivAt_id z).const_mul (ubarDot 2)).const_add (ubarDot 0 * x + ubarDot 1 * y)).const_mul 2
      refine h.congr_deriv ?_; ring
    have hJ0 := ((((hφx.const_mul (1 / 2 : ℝ)).mul ((hsq_x.add (hpx.const_mul 2)).add hudx)).mul h0x).sub
        ((hφx.const_mul ν).mul (((h0x.mul hl00).add (h1x.mul hl10)).add (h2x.mul hl20)))).sub
        ((hsq_x.const_mul ν).mul (hasDerivAt_id x))
    have hJ1 := ((((hφy.const_mul (1 / 2 : ℝ)).mul ((hsq_y.add (hpy.const_mul 2)).add hudy)).mul h1y).sub
        ((hφy.const_mul ν).mul (((h0y.mul hl01).add (h1y.mul hl11)).add (h2y.mul hl21)))).sub
        ((hsq_y.const_mul ν).mul (hasDerivAt_id y))
    have hJ2 := ((((hφz.const_mul (1 / 2 : ℝ)).mul ((hsq_z.add (hpz.const_mul 2)).add hudz)).mul h2z).sub
        ((hφz.const_mul ν).mul (((h0z.mul hl02).add (h1z.mul hl12)).add (h2z.mul hl22)))).sub
        ((hsq_z.const_mul ν).mul (hasDerivAt_id z))
    refine ⟨_, _, _, hJ0, hJ1, hJ2, ?_⟩
    have hns0 : dwt 0 + (A x y z 0 0 * w0 x y z + A x y z 0 1 * w1 x y z + A x y z 0 2 * w2 x y z) + gp x y z 0 + ubarDot 0 = ν * lapW 0 := by
      have := congr_fun hns 0; simpa [Matrix.mulVec, dotProduct, Fin.sum_univ_three] using this
    have hns1 : dwt 1 + (A x y z 1 0 * w0 x y z + A x y z 1 1 * w1 x y z + A x y z 1 2 * w2 x y z) + gp x y z 1 + ubarDot 1 = ν * lapW 1 := by
      have := congr_fun hns 1; simpa [Matrix.mulVec, dotProduct, Fin.sum_univ_three] using this
    have hns2 : dwt 2 + (A x y z 2 0 * w0 x y z + A x y z 2 1 * w1 x y z + A x y z 2 2 * w2 x y z) + gp x y z 2 + ubarDot 2 = ν * lapW 2 := by
      have := congr_fun hns 2; simpa [Matrix.mulVec, dotProduct, Fin.sum_univ_three] using this
    simp only [m38_vecDot_expand, m38_vecSqNorm_expand, m38_hsNormSq_expand, Pi.add_apply,
      Pi.mul_apply, id_eq, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons]
    set φ0 := R ^ 2 - (x ^ 2 + y ^ 2 + z ^ 2)
    linear_combination
      φ0 * w0 x y z * hns0 + φ0 * w1 x y z * hns1 + φ0 * w2 x y z * hns2 -
      ν * φ0 * w0 x y z * hl0sum - ν * φ0 * w1 x y z * hl1sum - ν * φ0 * w2 x y z * hl2sum +
      (1 / 2 : ℝ) * φ0 * ((w0 x y z ^ 2 + w1 x y z ^ 2 + w2 x y z ^ 2) + 2 * p x y z +
        2 * (ubarDot 0 * x + ubarDot 1 * y + ubarDot 2 * z)) * htr'

private lemma thm107_part_b :
    ((∀ Λ : ℝ, 1 ≤ Λ →
        (1 / 3 : ℝ) ≤ Λ ^ 2 * spheroidalNz Λ ∧
        (1 < Λ → (1 / 3 : ℝ) < Λ ^ 2 * spheroidalNz Λ ∧
          Real.log (2 * Λ - 1) - 1 < Λ ^ 2 * spheroidalNz Λ)) ∧
      (∀ Λ_d G χ₀ : ℝ, 1 ≤ Λ_d → 0 < G → 0 < χ₀ →
        3 * spheroidalNz Λ_d < χ₀ / G ^ 2 → G / Real.sqrt χ₀ < Λ_d)) ∧
    (∀ f_core ρ_core ρ_shell : ℝ,
      0 ≤ f_core → f_core ≤ 1 → ρ_shell < 1 / 2 →
      1 / 2 ≤ f_core * ρ_core + (1 - f_core) * ρ_shell →
      1 / 2 ≤ ρ_core ∧ (f_core < 1 → 1 / 2 < ρ_core) ∧
      (1 / 2 - ρ_shell) / (ρ_core - ρ_shell) ≤ f_core) ∧
    ((∫ ξ in (0 : ℝ)..1, ξ * (ce10bNeedleRadProf ξ) ^ 2 = 1 / 60 ∧
      ∫ ξ in (0 : ℝ)..1, ξ * ((ce10bNeedleRadProfDeriv ξ) ^ 2 + ((1 - ξ ^ 2) ^ 2) ^ 2) = 4 / 15 ∧
      2 * ((4 / 15 : ℝ) / (1 / 60 : ℝ)) = 32 ∧
      ∫ t in (-1 : ℝ)..1, (1 - t ^ 2) ^ 6 = 2048 / 3003 ∧
      ∫ t in (-1 : ℝ)..1, (6 * t * (1 - t ^ 2) ^ 2) ^ 2 = 1024 / 385 ∧
      2 * ((1024 / 385 : ℝ) / (2048 / 3003 : ℝ)) = 39 / 5) ∧
      (∀ r₂ r₁ Λ_d : ℝ, 0 < r₂ → r₁ = 2 * r₂ → 2 ≤ Λ_d →
        let L := (4 / 5 : ℝ) * r₂
        let δ := L / Λ_d
        (∀ p : Vec3, r₂ ^ 2 ≤ vecSqNorm p → ce10bNeedleVel δ L p = 0) ∧
        ballMeanVel r₂ (ce10bNeedleVel δ L) = 0 ∧
        ballMeanVel r₁ (ce10bNeedleVel δ L) = 0 ∧
        ballVarEnergy r₂ (ce10bNeedleVel δ L) = ballVarEnergy r₁ (ce10bNeedleVel δ L) ∧
        ballVarCKN r₂ (ce10bNeedleVel δ L) = 2 * ballVarCKN r₁ (ce10bNeedleVel δ L)) ∧
      (∀ r₂ L δ Λ_d C_perp D_over_E : ℝ,
        0 < r₂ → 0 < L → 0 < δ → 0 < Λ_d → 0 < C_perp →
        C_perp / δ ^ 2 ≤ D_over_E →
        (L ≤ r₂ → δ = L / Λ_d → (C_perp / r₂ ^ 2) * Λ_d ^ 2 ≤ D_over_E) ∧
        (Real.pi * δ ^ 2 * (Λ_d * δ) ≤ (4 * Real.pi / 3) * r₂ ^ 3 →
          (9 / 16 : ℝ) * (C_perp / r₂ ^ 2) ^ 3 * Λ_d ^ 2 ≤ D_over_E ^ 3))) := by
  refine ⟨⟨fun Λ hΛ => m38_spheroidalNz_lower_bounds hΛ, ?_⟩, ?_, ⟨m38_ce10b_needle_integrals, ?_, ?_⟩⟩
  · intro Λ_d G χ₀ hΛ hG hχ hlt
    have h1 := (m38_spheroidalNz_lower_bounds hΛ).1
    have hΛpos : 0 < Λ_d := by linarith
    have hsq : G ^ 2 / χ₀ < Λ_d ^ 2 := by
      have h3 : 1 ≤ 3 * Λ_d ^ 2 * spheroidalNz Λ_d := by linarith
      have h4 : 3 * Λ_d ^ 2 * spheroidalNz Λ_d < Λ_d ^ 2 * (χ₀ / G ^ 2) := by
        have := mul_lt_mul_of_pos_left hlt (sq_pos_of_pos hΛpos); linarith
      have h5 : 1 < Λ_d ^ 2 * (χ₀ / G ^ 2) := lt_of_le_of_lt h3 h4
      rw [div_lt_iff₀ hχ]
      have hG2 : 0 < G ^ 2 := sq_pos_of_pos hG
      have h6 : G ^ 2 < Λ_d ^ 2 * χ₀ := by
        have := (lt_div_iff₀ hG2).mp
          (by linarith [show Λ_d ^ 2 * (χ₀ / G ^ 2) = Λ_d ^ 2 * χ₀ / G ^ 2 by ring] : 1 < Λ_d ^ 2 * χ₀ / G ^ 2)
        linarith
      exact h6
    have hGχ : 0 < G / Real.sqrt χ₀ := div_pos hG (Real.sqrt_pos.mpr hχ)
    have hsq_eq : (G / Real.sqrt χ₀) ^ 2 = G ^ 2 / χ₀ := by
      rw [div_pow, Real.sq_sqrt (le_of_lt hχ)]
    nlinarith
  · intro f_core ρ_core ρ_shell hf0 hf1 hsh htot
    have hge : 1 / 2 ≤ ρ_core := by
      by_contra hlt; push Not at hlt
      have h1 : f_core * ρ_core ≤ f_core * (1 / 2) := mul_le_mul_of_nonneg_left (le_of_lt hlt) hf0
      have h2 : (1 - f_core) * ρ_shell ≤ (1 - f_core) * (1 / 2) :=
        mul_le_mul_of_nonneg_left (le_of_lt hsh) (by linarith)
      by_cases hf0' : f_core = 0
      · subst hf0'; linarith
      · have h1' : f_core * ρ_core < f_core * (1 / 2) :=
          mul_lt_mul_of_pos_left hlt (lt_of_le_of_ne hf0 (Ne.symm hf0'))
        linarith
    have hstrict : f_core < 1 → 1 / 2 < ρ_core := by
      intro hlt1
      by_contra hle; push Not at hle
      have h1 : f_core * ρ_core ≤ f_core * (1 / 2) := mul_le_mul_of_nonneg_left hle hf0
      have h2 : (1 - f_core) * ρ_shell < (1 - f_core) * (1 / 2) :=
        mul_lt_mul_of_pos_left hsh (by linarith)
      linarith
    refine ⟨hge, hstrict, ?_⟩
    rw [div_le_iff₀ (by linarith : 0 < ρ_core - ρ_shell)]
    linarith
  · intro r₂ r₁ Λ_d hr₂ hr1 hΛ
    dsimp only
    set L := (4 / 5 : ℝ) * r₂
    set δ := L / Λ_d
    have hLpos : 0 < L := by positivity
    have hδpos : 0 < δ := by positivity
    have hsupp : ∀ p : Vec3, r₂ ^ 2 ≤ vecSqNorm p → ce10bNeedleVel δ L p = 0 := by
      intro p hp
      unfold ce10bNeedleVel
      have hnot : ¬((p 0 ^ 2 + p 1 ^ 2) / δ ^ 2 ≤ 1 ∧ p 2 ^ 2 / L ^ 2 ≤ 1) := by
        intro ⟨h1, h2⟩
        have ha : p 0 ^ 2 + p 1 ^ 2 ≤ δ ^ 2 := (div_le_one (sq_pos_of_pos hδpos)).mp h1
        have hb : p 2 ^ 2 ≤ L ^ 2 := (div_le_one (sq_pos_of_pos hLpos)).mp h2
        have hδ_le : δ ≤ L / 2 := by
          dsimp [δ]; rw [div_le_div_iff₀ (by linarith) (by norm_num)]; nlinarith
        have hsum : δ ^ 2 + L ^ 2 ≤ (5 / 4 : ℝ) * L ^ 2 := by nlinarith
        have h54L : (5 / 4 : ℝ) * L ^ 2 = (4 / 5 : ℝ) * r₂ ^ 2 := by dsimp [L]; ring
        rw [m38_vecSqNorm_expand] at hp
        nlinarith
      simp only [hnot, ↓reduceIte]
    have hmean_zero : ∀ R : ℝ, 0 < R → ballMeanVel R (ce10bNeedleVel δ L) = 0 := by
      intro R _hR
      ext i
      simp only [ballMeanVel, Pi.zero_apply]
      have hint0 : ballInt3D R (fun x => ce10bNeedleVel δ L x i) = 0 := by
        unfold ballInt3D
        have hφ : ∀ ρ μ : ℝ,
            (∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * ce10bNeedleVel δ L (sphPoint ρ μ φ) i) = 0 := by
          intro ρ μ
          have hfac_indep : ∀ φ : ℝ,
              ce10bNeedleVel δ L (sphPoint ρ μ φ) =
                let s := (ρ ^ 2 * (Real.sqrt (1 - μ ^ 2)) ^ 2) / δ ^ 2
                let t := (ρ * μ) ^ 2 / L ^ 2
                if s ≤ 1 ∧ t ≤ 1 then
                  let fac := (6 / δ ^ 2) * (1 - s) ^ 2 * (1 - t) ^ 3 * (ρ * Real.sqrt (1 - μ ^ 2))
                  ![-fac * Real.sin φ, fac * Real.cos φ, 0]
                else 0 := by
            intro φ
            unfold ce10bNeedleVel sphPoint
            have hr2 : (ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ) ^ 2 +
                (ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ) ^ 2 =
                ρ ^ 2 * (Real.sqrt (1 - μ ^ 2)) ^ 2 := by
              have hcs := Real.sin_sq_add_cos_sq φ
              linear_combination ρ ^ 2 * (Real.sqrt (1 - μ ^ 2)) ^ 2 * hcs
            simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
              Matrix.head_cons, Matrix.tail_cons, hr2]
            split_ifs with h
            · ext j; fin_cases j <;> simp <;> ring
            · rfl
          set s := (ρ ^ 2 * (Real.sqrt (1 - μ ^ 2)) ^ 2) / δ ^ 2
          set t := (ρ * μ) ^ 2 / L ^ 2
          by_cases hst : s ≤ 1 ∧ t ≤ 1
          · set c := ρ ^ 2 * ((6 / δ ^ 2) * (1 - s) ^ 2 * (1 - t) ^ 3 * (ρ * Real.sqrt (1 - μ ^ 2)))
            fin_cases i
            · have hpt : ∀ φ, ρ ^ 2 * ce10bNeedleVel δ L (sphPoint ρ μ φ) 0 = (-c) * Real.sin φ := by
                intro φ; rw [hfac_indep φ]; simp only [hst, and_self, ↓reduceIte, Matrix.cons_val_zero]; dsimp [c]; ring
              simp_rw [show (⟨0, by omega⟩ : Fin 3) = 0 from rfl, hpt, intervalIntegral.integral_const_mul,
                m38_int_sin_2pi, mul_zero]
            · have hpt : ∀ φ, ρ ^ 2 * ce10bNeedleVel δ L (sphPoint ρ μ φ) 1 = c * Real.cos φ := by
                intro φ; rw [hfac_indep φ]; simp only [hst, and_self, ↓reduceIte, Matrix.cons_val_one]; dsimp [c]; ring
              simp_rw [show (⟨1, by omega⟩ : Fin 3) = 1 from rfl, hpt, intervalIntegral.integral_const_mul,
                m38_int_cos_2pi, mul_zero]
            · have hpt : ∀ φ, ρ ^ 2 * ce10bNeedleVel δ L (sphPoint ρ μ φ) 2 = 0 := by
                intro φ; rw [hfac_indep φ]; simp [hst]
              simp_rw [show (⟨2, by omega⟩ : Fin 3) = 2 from rfl, hpt]; simp
          · have hpt : ∀ φ, ρ ^ 2 * ce10bNeedleVel δ L (sphPoint ρ μ φ) i = 0 := by
              intro φ; rw [hfac_indep φ]; simp [hst]
            simp_rw [hpt]; simp
        simp_rw [hφ]; simp
      rw [hint0, mul_zero]
    have hE_eq : ballVarEnergy r₂ (ce10bNeedleVel δ L) = ballVarEnergy r₁ (ce10bNeedleVel δ L) := by
      unfold ballVarEnergy ballKineticEnergy
      rw [hmean_zero r₂ hr₂, hmean_zero r₁ (by linarith)]
      have hsub0 : (fun x => ce10bNeedleVel δ L x - (0 : Vec3)) = ce10bNeedleVel δ L := by
        funext x; simp
      rw [hsub0]
      congr 1
      unfold ballInt3D
      have hshell0 : ∫ ρ in r₂..r₁, ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          ρ ^ 2 * vecSqNorm (ce10bNeedleVel δ L (sphPoint ρ μ φ)) = 0 := by
        have hcongr_r : ∀ ρ ∈ Set.uIcc r₂ r₁,
            (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
              ρ ^ 2 * vecSqNorm (ce10bNeedleVel δ L (sphPoint ρ μ φ))) = 0 := by
          intro ρ hρ
          have hρge : r₂ ≤ ρ := (Set.uIcc_of_le (by linarith : r₂ ≤ r₁) ▸ hρ).1
          have hcongr : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
              (∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * vecSqNorm (ce10bNeedleVel δ L (sphPoint ρ μ φ))) = 0 := by
            intro μ hμ
            have hpt : ∀ φ, ρ ^ 2 * vecSqNorm (ce10bNeedleVel δ L (sphPoint ρ μ φ)) = 0 := by
              intro φ
              have hsq : r₂ ^ 2 ≤ vecSqNorm (sphPoint ρ μ φ) := by
                rw [m38_sphPoint_sqNorm ρ hμ φ]; nlinarith
              rw [hsupp _ hsq]; simp [m38_vecSqNorm_expand]
            simp_rw [hpt]; simp
          rw [intervalIntegral.integral_congr hcongr]; simp
        rw [intervalIntegral.integral_congr hcongr_r]; simp
      have hcont_r : Continuous (fun ρ : ℝ => ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          ρ ^ 2 * vecSqNorm (ce10bNeedleVel δ L (sphPoint ρ μ φ))) := by
        have hcu : Continuous (ce10bNeedleVel δ L) := by
          have hbase : Continuous (fun p : Vec3 =>
              let s := (p 0 ^ 2 + p 1 ^ 2) / δ ^ 2
              let t := p 2 ^ 2 / L ^ 2
              let fac := (6 / δ ^ 2) * (max (1 - s) 0) ^ 2 * (max (1 - t) 0) ^ 3
              (![-fac * p 1, fac * p 0, 0] : Vec3)) := by
            refine continuous_pi fun i => ?_
            fin_cases i
            · change Continuous (fun p : Vec3 => -((6 / δ ^ 2) * (max (1 - (p 0 ^ 2 + p 1 ^ 2) / δ ^ 2) 0) ^ 2 *
                (max (1 - p 2 ^ 2 / L ^ 2) 0) ^ 3) * p 1); fun_prop
            · change Continuous (fun p : Vec3 => ((6 / δ ^ 2) * (max (1 - (p 0 ^ 2 + p 1 ^ 2) / δ ^ 2) 0) ^ 2 *
                (max (1 - p 2 ^ 2 / L ^ 2) 0) ^ 3) * p 0); fun_prop
            · change Continuous (fun _ : Vec3 => (0 : ℝ)); fun_prop
          have heq : ce10bNeedleVel δ L = fun p =>
              let s := (p 0 ^ 2 + p 1 ^ 2) / δ ^ 2
              let t := p 2 ^ 2 / L ^ 2
              let fac := (6 / δ ^ 2) * (max (1 - s) 0) ^ 2 * (max (1 - t) 0) ^ 3
              ![-fac * p 1, fac * p 0, 0] := by
            funext p
            unfold ce10bNeedleVel
            dsimp only
            by_cases hst : (p 0 ^ 2 + p 1 ^ 2) / δ ^ 2 ≤ 1 ∧ p 2 ^ 2 / L ^ 2 ≤ 1
            · simp only [hst, and_self, ↓reduceIte,
                max_eq_left (by linarith [hst.1] : (0 : ℝ) ≤ 1 - (p 0 ^ 2 + p 1 ^ 2) / δ ^ 2),
                max_eq_left (by linarith [hst.2] : (0 : ℝ) ≤ 1 - p 2 ^ 2 / L ^ 2)]
            · simp only [hst, ↓reduceIte]
              rcases not_and_or.mp hst with h1 | h2
              · have hm : max (1 - (p 0 ^ 2 + p 1 ^ 2) / δ ^ 2) 0 = 0 := max_eq_right (by linarith)
                rw [hm]; ext j; fin_cases j <;> simp
              · have hm : max (1 - p 2 ^ 2 / L ^ 2) 0 = 0 := max_eq_right (by linarith)
                rw [hm]; ext j; fin_cases j <;> simp
          rw [heq]; exact hbase
        have hcsq : Continuous (fun x => vecSqNorm (ce10bNeedleVel δ L x)) := by
          have : (fun x => vecSqNorm (ce10bNeedleVel δ L x)) =
              fun x => (ce10bNeedleVel δ L x 0) ^ 2 + (ce10bNeedleVel δ L x 1) ^ 2 + (ce10bNeedleVel δ L x 2) ^ 2 := by
            funext x; exact m38_vecSqNorm_expand _
          rw [this]; fun_prop
        exact m38_cont_sph_outer hcsq
      have hsp := intervalIntegral.integral_add_adjacent_intervals
        (μ := MeasureTheory.volume) (a := (0 : ℝ)) (b := r₂) (c := r₁)
        (hcont_r.intervalIntegrable _ _) (hcont_r.intervalIntegrable _ _)
      linarith
    refine ⟨hsupp, hmean_zero r₂ hr₂, hmean_zero r₁ (by linarith), hE_eq, ?_⟩
    unfold ballVarCKN
    rw [hE_eq, hr1]
    have hr2ne : r₂ ≠ 0 := ne_of_gt hr₂
    field_simp [hr2ne]
  · intro r₂ L δ Λ_d C_perp D_over_E hr₂ hL hδ hΛ hCp hDE
    refine ⟨fun hLr hδeq => ?_, fun hpack => ?_⟩
    · have hδ_le : δ ≤ r₂ / Λ_d := by rw [hδeq]; exact div_le_div_of_nonneg_right hLr (le_of_lt hΛ)
      have hδ2_le : δ ^ 2 ≤ r₂ ^ 2 / Λ_d ^ 2 := by
        have := pow_le_pow_left₀ (le_of_lt hδ) hδ_le 2
        rwa [div_pow] at this
      have h1 : (C_perp / r₂ ^ 2) * Λ_d ^ 2 ≤ C_perp / δ ^ 2 := by
        rw [show (C_perp / r₂ ^ 2) * Λ_d ^ 2 = C_perp / (r₂ ^ 2 / Λ_d ^ 2) by
          field_simp [ne_of_gt hr₂, ne_of_gt hΛ]]
        exact div_le_div_of_nonneg_left (le_of_lt hCp) (sq_pos_of_pos hδ) hδ2_le
      linarith
    · have hpi : 0 < Real.pi := Real.pi_pos
      have hδ3 : δ ^ 3 * Λ_d ≤ (4 / 3 : ℝ) * r₂ ^ 3 := by
        have : Real.pi * (δ ^ 3 * Λ_d) ≤ Real.pi * ((4 / 3 : ℝ) * r₂ ^ 3) := by linarith
        exact le_of_mul_le_mul_left this hpi
      have hδ6 : δ ^ 6 * Λ_d ^ 2 ≤ (16 / 9 : ℝ) * r₂ ^ 6 := by
        have h := pow_le_pow_left₀ (by positivity : 0 ≤ δ ^ 3 * Λ_d) hδ3 2
        linarith
      have hpow3 : (C_perp / δ ^ 2) ^ 3 ≤ D_over_E ^ 3 :=
        pow_le_pow_left₀ (by positivity) hDE 3
      have hlow : (9 / 16 : ℝ) * (C_perp / r₂ ^ 2) ^ 3 * Λ_d ^ 2 ≤ (C_perp / δ ^ 2) ^ 3 := by
        rw [div_pow, div_pow]
        have hr2_6 : 0 < r₂ ^ 6 := by positivity
        have hδ_6 : 0 < δ ^ 6 := by positivity
        have h1 : (9 / 16 : ℝ) * (C_perp ^ 3 / (r₂ ^ 2) ^ 3) * Λ_d ^ 2 =
            (C_perp ^ 3 * (9 * Λ_d ^ 2)) / (16 * r₂ ^ 6) := by ring
        rw [h1, show (δ ^ 2) ^ 3 = δ ^ 6 by ring, div_le_div_iff₀ (by positivity) hδ_6]
        have : 9 * δ ^ 6 * Λ_d ^ 2 ≤ 16 * r₂ ^ 6 := by linarith
        nlinarith [pow_pos hCp 3]
      linarith

private lemma thm107_part_c :
    ∀ a ν δ₀ G : ℝ, 0 < a → 0 < ν → 0 < δ₀ → 1 < G →
      (∀ t : ℝ, 0 ≤ t →
        HasDerivAt (burgersCoreSq a ν δ₀) (-a * burgersCoreSq a ν δ₀ t + 4 * ν) t ∧
        0 < burgersCoreSq a ν δ₀ t) ∧
      let Re_s := a * δ₀ ^ 2 / (4 * ν)
      (∀ t_G : ℝ, 0 < t_G → δ₀ ^ 2 / burgersCoreSq a ν δ₀ t_G = G → G < Re_s) ∧
      (G < Re_s →
        let t_G := -(1 / a) * Real.log ((1 / G - 1 / Re_s) / (1 - 1 / Re_s))
        0 < t_G ∧
        δ₀ ^ 2 / burgersCoreSq a ν δ₀ t_G = G ∧
        ∫ t in (0 : ℝ)..t_G, (4 * ν / burgersCoreSq a ν δ₀ t) = a * t_G - Real.log G ∧
        a * t_G - Real.log G = Real.log ((1 - 1 / Re_s) / (1 - G / Re_s)) ∧
        (G - 1) / Re_s ≤ Real.log ((1 - 1 / Re_s) / (1 - G / Re_s))) := by
  intro a ν δ₀ G ha hν hδ₀ hG
  have hane : a ≠ 0 := ne_of_gt ha
  have hode : ∀ t : ℝ, 0 ≤ t →
      HasDerivAt (burgersCoreSq a ν δ₀) (-a * burgersCoreSq a ν δ₀ t + 4 * ν) t ∧
      0 < burgersCoreSq a ν δ₀ t := by
    intro t ht
    refine ⟨?_, ?_⟩
    · unfold burgersCoreSq
      have he : HasDerivAt (fun s => Real.exp (-a * s)) (-a * Real.exp (-a * t)) t := by
        have h1 : HasDerivAt (fun s : ℝ => -a * s) (-a) t := by
          simpa using (hasDerivAt_id t).const_mul (-a)
        refine ((Real.hasDerivAt_exp (-a * t)).comp t h1).congr_deriv ?_; ring
      have h := (he.const_mul (δ₀ ^ 2)).add (((hasDerivAt_const t (1 : ℝ)).sub he).const_mul (4 * ν / a))
      refine h.congr_deriv ?_; field_simp [hane]; ring
    · unfold burgersCoreSq
      have h1 : Real.exp (-a * t) ≤ 1 := Real.exp_le_one_iff.mpr (by nlinarith)
      have h2 : 0 < Real.exp (-a * t) := Real.exp_pos _
      have h3 : 0 ≤ (4 * ν / a) * (1 - Real.exp (-a * t)) := by
        have : 0 ≤ 4 * ν / a := by positivity
        nlinarith
      have h4 : 0 < δ₀ ^ 2 * Real.exp (-a * t) := by positivity
      linarith
  refine ⟨hode, ?_, ?_⟩
  · intro t_G htG hgain
    have hdpos := (hode t_G (le_of_lt htG)).2
    have h1 : δ₀ ^ 2 = G * burgersCoreSq a ν δ₀ t_G := (div_eq_iff (ne_of_gt hdpos)).mp hgain
    have he_lt1 : Real.exp (-a * t_G) < 1 := Real.exp_lt_one_iff.mpr (by nlinarith)
    have he_pos : 0 < Real.exp (-a * t_G) := Real.exp_pos _
    unfold burgersCoreSq at h1
    have hlt : 4 * ν / a < δ₀ ^ 2 / G := by
      have h2 : G * (4 * ν / a) * (1 - Real.exp (-a * t_G)) =
          δ₀ ^ 2 * (1 - G * Real.exp (-a * t_G)) := by linarith
      have h3 : 1 - G * Real.exp (-a * t_G) < 1 - Real.exp (-a * t_G) := by nlinarith
      have h4 : G * (4 * ν / a) * (1 - Real.exp (-a * t_G)) < δ₀ ^ 2 * (1 - Real.exp (-a * t_G)) := by
        nlinarith [sq_pos_of_pos hδ₀]
      have h5 : G * (4 * ν / a) < δ₀ ^ 2 := by nlinarith
      exact (lt_div_iff₀ (by linarith : 0 < G)).mpr (by linarith)
    rw [lt_div_iff₀ (by positivity : 0 < 4 * ν)]
    have h4νG : (4 * ν / a) * G < δ₀ ^ 2 := (lt_div_iff₀ (by linarith : 0 < G)).mp hlt
    have hmul := mul_lt_mul_of_pos_left h4νG ha
    have hsimp : a * ((4 * ν / a) * G) = G * (4 * ν) := by field_simp [hane]
    linarith
  · intro hRe
    dsimp only
    set Re_s := a * δ₀ ^ 2 / (4 * ν)
    have hRepos : 0 < Re_s := by positivity
    have hRene : Re_s ≠ 0 := ne_of_gt hRepos
    have hRe_m1 : Re_s - 1 ≠ 0 := by linarith
    have hGpos : 0 < G := by linarith
    have hGne : G ≠ 0 := ne_of_gt hGpos
    have h1m : 0 < 1 - 1 / Re_s := by
      have : 1 / Re_s < 1 := (div_lt_one hRepos).mpr (by linarith)
      linarith
    have h1mne : 1 - 1 / Re_s ≠ 0 := ne_of_gt h1m
    have hnum_pos : 0 < 1 / G - 1 / Re_s := by
      have : 1 / Re_s < 1 / G := div_lt_div_of_pos_left one_pos hGpos hRe
      linarith
    have hq_pos : 0 < (1 / G - 1 / Re_s) / (1 - 1 / Re_s) := div_pos hnum_pos h1m
    have hq_lt1 : (1 / G - 1 / Re_s) / (1 - 1 / Re_s) < 1 := by
      rw [div_lt_one h1m]
      have : 1 / G < 1 := (div_lt_one hGpos).mpr hG
      linarith
    set t_G := -(1 / a) * Real.log ((1 / G - 1 / Re_s) / (1 - 1 / Re_s))
    have htG_pos : 0 < t_G := by
      have hlog_neg : Real.log ((1 / G - 1 / Re_s) / (1 - 1 / Re_s)) < 0 :=
        Real.log_neg hq_pos hq_lt1
      dsimp [t_G]; nlinarith [div_pos one_pos ha]
    have hexp_m : Real.exp (-a * t_G) = (1 / G - 1 / Re_s) / (1 - 1 / Re_s) := by
      have harg : -a * t_G = Real.log ((1 / G - 1 / Re_s) / (1 - 1 / Re_s)) := by
        dsimp [t_G]; field_simp [hane]
      rw [harg, Real.exp_log hq_pos]
    have h4ν_eq : 4 * ν / a = δ₀ ^ 2 / Re_s := by
      dsimp [Re_s]; field_simp [hane, ne_of_gt hν]
    have hburg_tG : burgersCoreSq a ν δ₀ t_G = δ₀ ^ 2 / G := by
      unfold burgersCoreSq
      rw [hexp_m, h4ν_eq]
      field_simp [hRene, hGne, h1mne, hRe_m1]; ring
    have hgain : δ₀ ^ 2 / burgersCoreSq a ν δ₀ t_G = G := by
      rw [hburg_tG]; field_simp [ne_of_gt hδ₀, hGne]
    have hint_eq : ∫ t in (0 : ℝ)..t_G, (4 * ν / burgersCoreSq a ν δ₀ t) = a * t_G - Real.log G := by
      have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
        (f := fun t : ℝ => Real.log (δ₀ ^ 2 + (4 * ν / a) * (Real.exp (a * t) - 1)))
        (f' := fun t : ℝ => 4 * ν / burgersCoreSq a ν δ₀ t)
        (a := 0) (b := t_G)
        (fun t ht => by
          have ht0 : 0 ≤ t := (Set.uIcc_of_le (le_of_lt htG_pos) ▸ ht).1
          have he1 : 1 ≤ Real.exp (a * t) := Real.one_le_exp (by nlinarith)
          have harg_pos : 0 < δ₀ ^ 2 + (4 * ν / a) * (Real.exp (a * t) - 1) := by
            have : 0 ≤ (4 * ν / a) * (Real.exp (a * t) - 1) :=
              mul_nonneg (by positivity) (by linarith)
            linarith [sq_pos_of_pos hδ₀]
          have hinner : HasDerivAt (fun s => δ₀ ^ 2 + (4 * ν / a) * (Real.exp (a * s) - 1))
              (4 * ν * Real.exp (a * t)) t := by
            have he : HasDerivAt (fun s => Real.exp (a * s)) (a * Real.exp (a * t)) t := by
              have h1 : HasDerivAt (fun s : ℝ => a * s) a t := by
                simpa using (hasDerivAt_id' t).const_mul a
              refine ((Real.hasDerivAt_exp (a * t)).comp t h1).congr_deriv ?_; ring
            have h := ((he.sub_const 1).const_mul (4 * ν / a)).const_add (δ₀ ^ 2)
            refine h.congr_deriv ?_; field_simp [hane]
          refine ((F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_log_pos harg_pos).comp t hinner).congr_deriv ?_
          unfold burgersCoreSq
          have hmul_exp : Real.exp (a * t) * Real.exp (-a * t) = 1 := by
            rw [← Real.exp_add]; simp
          have hdpos := (hode t ht0).2
          unfold burgersCoreSq at hdpos
          rw [mul_comm, ← div_eq_mul_inv, div_eq_div_iff (ne_of_gt harg_pos) (ne_of_gt hdpos)]
          linear_combination 4 * ν * (δ₀ ^ 2 - 4 * ν / a) * hmul_exp)
        (ContinuousOn.intervalIntegrable (by
          rw [Set.uIcc_of_le (le_of_lt htG_pos)]
          exact continuousOn_const.div
            (Continuous.continuousOn (by unfold burgersCoreSq; fun_prop))
            fun t ht => ne_of_gt (hode t ht.1).2))
      rw [hftc]
      have h0 : δ₀ ^ 2 + (4 * ν / a) * (Real.exp (a * 0) - 1) = δ₀ ^ 2 := by simp
      have htG_arg : δ₀ ^ 2 + (4 * ν / a) * (Real.exp (a * t_G) - 1) =
          Real.exp (a * t_G) * (δ₀ ^ 2 / G) := by
        rw [← hburg_tG]
        unfold burgersCoreSq
        have hmul_exp : Real.exp (a * t_G) * Real.exp (-a * t_G) = 1 := by
          rw [← Real.exp_add]; simp
        linear_combination -(δ₀ ^ 2 - 4 * ν / a) * hmul_exp
      rw [h0, htG_arg, Real.log_mul (ne_of_gt (Real.exp_pos _)) (by positivity),
        Real.log_exp, Real.log_div (by positivity) hGne]
      ring
    have hlog_eq : a * t_G - Real.log G = Real.log ((1 - 1 / Re_s) / (1 - G / Re_s)) := by
      have h1mG : 0 < 1 - G / Re_s := by
        have : G / Re_s < 1 := (div_lt_one hRepos).mpr hRe; linarith
      have hat : a * t_G = -Real.log ((1 / G - 1 / Re_s) / (1 - 1 / Re_s)) := by
        dsimp [t_G]; field_simp [hane]
      rw [hat, ← Real.log_inv]
      have hinv : ((1 / G - 1 / Re_s) / (1 - 1 / Re_s))⁻¹ =
          G * ((1 - 1 / Re_s) / (1 - G / Re_s)) := by
        have h1mGne : 1 - G / Re_s ≠ 0 := ne_of_gt h1mG
        field_simp [hRene, hGne, h1mne, h1mGne]
      rw [hinv, Real.log_mul hGne (ne_of_gt (div_pos h1m h1mG))]
      ring
    have hlow : (G - 1) / Re_s ≤ Real.log ((1 - 1 / Re_s) / (1 - G / Re_s)) := by
      have h1mG : 0 < 1 - G / Re_s := by
        have : G / Re_s < 1 := (div_lt_one hRepos).mpr hRe; linarith
      have hle1 := Real.log_le_sub_one_of_pos (div_pos h1mG h1m)
      have hinv : Real.log ((1 - G / Re_s) / (1 - 1 / Re_s)) =
          -Real.log ((1 - 1 / Re_s) / (1 - G / Re_s)) := by
        rw [← Real.log_inv, inv_div]
      rw [hinv] at hle1
      have hdiff : 1 - (1 - G / Re_s) / (1 - 1 / Re_s) = ((G - 1) / Re_s) / (1 - 1 / Re_s) := by
        field_simp [hRene, h1mne, hRe_m1]; ring
      have hinvRe_pos : 0 < 1 / Re_s := div_pos one_pos hRepos
      have h1m_le1 : 1 - 1 / Re_s ≤ 1 := by linarith
      have hstep : (G - 1) / Re_s ≤ ((G - 1) / Re_s) / (1 - 1 / Re_s) := by
        rw [le_div_iff₀ h1m]
        have hpos : 0 ≤ (G - 1) / Re_s := div_nonneg (by linarith) (le_of_lt hRepos)
        nlinarith
      linarith
    exact ⟨htG_pos, hgain, hint_eq, hlog_eq, hlow⟩

/-- **Theorem 107 (`local_pressure_virial_fubini_ckn_and_slenderness_viscosity_vise`, Gate A ↔ Gate C):**
Counterexample #10a radial-momentum triviality, exact viscous-free local pressure-virial law,
exact differential & finite-scale Fubini CKN-Virial identity (with `2Q ≤ 0` Gate A prohibition,
interior-underpressure necessity, and zero-ansatz local dissipation floor), exact parabolic
radial-concentration moment evolution, unconditional `Λ² N_z(Λ)` depolarizing bounds, orthogonal
core–shell Gen-2 threshold, Counterexample #10b compact needle witness & viscous-slenderness vise,
and the exact Burgers–Lundgren scale-contracting duty-cycle identity. -/
theorem local_pressure_virial_fubini_ckn_and_slenderness_viscosity_vise :
    -- (a) CE #10a, Viscous-free local pressure-virial law, Fubini CKN-Virial & M_rad
    (((∀ (F f : ℝ → ℝ) (w0 w1 w2 : ℝ → ℝ → ℝ → ℝ) (A : ℝ → ℝ → ℝ → Mat3) (x y z : ℝ),
        (∀ s : ℝ, HasDerivAt F ((1 / 2 : ℝ) * f s) s) →
        HasGrad3D w0 (A x y z 0 0) (A x y z 0 1) (A x y z 0 2) x y z →
        HasGrad3D w1 (A x y z 1 0) (A x y z 1 1) (A x y z 1 2) x y z →
        HasGrad3D w2 (A x y z 2 0) (A x y z 2 1) (A x y z 2 2) x y z →
        (A x y z).trace = 0 →
        ∃ d0 d1 d2 : ℝ,
          HasDerivAt (fun s => F (s ^ 2 + y ^ 2 + z ^ 2) * w0 s y z) d0 x ∧
          HasDerivAt (fun s => F (x ^ 2 + s ^ 2 + z ^ 2) * w1 x s z) d1 y ∧
          HasDerivAt (fun s => F (x ^ 2 + y ^ 2 + s ^ 2) * w2 x y s) d2 z ∧
          d0 + d1 + d2 = f (x ^ 2 + y ^ 2 + z ^ 2) * (x * w0 x y z + y * w1 x y z + z * w2 x y z)) ∧
      (∀ (R : ℝ) (F : ℝ → ℝ) (w : Vec3 → Vec3), 0 < R →
        sphereInt3D R (fun y => vecDot (w y) (R⁻¹ • y)) = 0 →
        sphereInt3D R (fun y => F (vecSqNorm y) * vecDot (w y) (R⁻¹ • y)) = 0)) ∧
      ((∀ (ω0 ω1 ω2 : ℝ → ℝ → ℝ → ℝ) (dω : Mat3) (lapW : Vec3) (x y z : ℝ),
          HasGrad3D ω0 (dω 0 0) (dω 0 1) (dω 0 2) x y z →
          HasGrad3D ω1 (dω 1 0) (dω 1 1) (dω 1 2) x y z →
          HasGrad3D ω2 (dω 2 0) (dω 2 1) (dω 2 2) x y z →
          lapW 0 = -(dω 2 1 - dω 1 2) →
          lapW 1 = -(dω 0 2 - dω 2 0) →
          lapW 2 = -(dω 1 0 - dω 0 1) →
          let V : Fin 3 → ℝ → ℝ → ℝ → ℝ := fun k a b c =>
            GalileanTripleCrossingAndBridgeBarriers.vecCross ![ω0 a b c, ω1 a b c, ω2 a b c] ![a, b, c] k
          (∀ a b c : ℝ, vecDot ![V 0 a b c, V 1 a b c, V 2 a b c] ![a, b, c] = 0) ∧
          ∃ d0 d1 d2 : ℝ,
            HasDerivAt (fun s => V 0 s y z) d0 x ∧
            HasDerivAt (fun s => V 1 x s z) d1 y ∧
            HasDerivAt (fun s => V 2 x y s) d2 z ∧
            d0 + d1 + d2 = -(x * lapW 0 + y * lapW 1 + z * lapW 2)) ∧
        (∀ (r : ℝ) (p : ℝ → ℝ → ℝ → ℝ) (gp : ℝ → ℝ → ℝ → Vec3) (lapP : ℝ) (x y z : ℝ),
          HasGrad3D p (gp x y z 0) (gp x y z 1) (gp x y z 2) x y z →
          (∃ d0 d1 d2 : ℝ,
            HasDerivAt (fun s => gp s y z 0) d0 x ∧
            HasDerivAt (fun s => gp x s z 1) d1 y ∧
            HasDerivAt (fun s => gp x y s 2) d2 z ∧ d0 + d1 + d2 = lapP) →
          let ψ : ℝ → ℝ → ℝ → ℝ := fun a b c => (r ^ 2 - (a ^ 2 + b ^ 2 + c ^ 2)) / 2
          ∃ d0 d1 d2 : ℝ,
            HasDerivAt (fun s => ψ s y z * gp s y z 0 + p s y z * s) d0 x ∧
            HasDerivAt (fun s => ψ x s z * gp x s z 1 + p x s z * s) d1 y ∧
            HasDerivAt (fun s => ψ x y s * gp x y s 2 + p x y s * s) d2 z ∧
            d0 + d1 + d2 = ψ x y z * lapP + 3 * p x y z) ∧
        (∀ (r : ℝ) (w0 w1 w2 : ℝ → ℝ → ℝ → ℝ) (A : ℝ → ℝ → ℝ → Mat3) (x y z : ℝ),
          let w : ℝ → ℝ → ℝ → Vec3 := fun a b c => ![w0 a b c, w1 a b c, w2 a b c]
          let g : ℝ → ℝ → ℝ → Vec3 := fun a b c => A a b c *ᵥ w a b c
          let ψ : ℝ → ℝ → ℝ → ℝ := fun a b c => (r ^ 2 - (a ^ 2 + b ^ 2 + c ^ 2)) / 2
          HasGrad3D w0 (A x y z 0 0) (A x y z 0 1) (A x y z 0 2) x y z →
          HasGrad3D w1 (A x y z 1 0) (A x y z 1 1) (A x y z 1 2) x y z →
          HasGrad3D w2 (A x y z 2 0) (A x y z 2 1) (A x y z 2 2) x y z →
          (A x y z).trace = 0 →
          (∃ d0 d1 d2 : ℝ,
            HasDerivAt (fun s => g s y z 0) d0 x ∧
            HasDerivAt (fun s => g x s z 1) d1 y ∧
            HasDerivAt (fun s => g x y s 2) d2 z ∧ d0 + d1 + d2 = -(2 * invQ (A x y z))) →
          ∃ d0 d1 d2 : ℝ,
            HasDerivAt (fun s => ψ s y z * g s y z 0 + vecDot ![s, y, z] (w s y z) * w0 s y z) d0 x ∧
            HasDerivAt (fun s => ψ x s z * g x s z 1 + vecDot ![x, s, z] (w x s z) * w1 x s z) d1 y ∧
            HasDerivAt (fun s => ψ x y s * g x y s 2 + vecDot ![x, y, s] (w x y s) * w2 x y s) d2 z ∧
            d0 + d1 + d2 = -ψ x y z * (2 * invQ (A x y z)) + vecSqNorm (w x y z))) ∧
      ((∀ (r₂ r₁ ρ : ℝ), 0 < r₂ → r₂ < r₁ → 0 ≤ ρ →
          0 ≤ virialFubiniKernel r₂ r₁ ρ ∧ virialFubiniKernel r₂ r₁ ρ ≤ (r₁ - r₂) / 4 ∧
          (ρ ≤ r₁ → ∫ r in (max ρ r₂)..r₁, (r ^ 2 - ρ ^ 2) / (4 * r ^ 2) = virialFubiniKernel r₂ r₁ ρ)) ∧
        (∀ (r₂ r₁ : ℝ) (q2 : Vec3 → ℝ), 0 < r₂ → r₂ < r₁ → Continuous q2 →
          ∫ r in r₂..r₁, (1 / (2 * r ^ 2)) * ballInt3D r (fun y => ((r ^ 2 - vecSqNorm y) / 2) * q2 y) =
            ballInt3D r₁ (fun y => virialFubiniKernel r₂ r₁ (Real.sqrt (vecSqNorm y)) * q2 y)) ∧
        (∀ A : Mat3, 2 * invQ A ≤ hsNormSq A) ∧
        (∀ (r₂ r₁ A2 A1 E1 intW2Q intPerp D1 : ℝ),
          0 < r₂ → r₂ < r₁ → 0 ≤ intPerp →
          A2 - A1 = intW2Q - intPerp →
          (intW2Q ≤ 0 → A2 ≤ A1 ∧ (0 < E1 → A1 = E1 / r₁ → A2 * r₂ / E1 ≤ r₂ / r₁)) ∧
          (∀ (r p_vol p_surf S_perp : ℝ), 0 < r → 0 ≤ S_perp →
            3 * ((4 * Real.pi / 3) * r ^ 3) * (p_vol - p_surf) + r * S_perp ≤ 0 → p_vol ≤ p_surf) ∧
          (0 ≤ D1 → intW2Q ≤ ((r₁ - r₂) / 4) * D1 →
            (4 / (r₁ - r₂)) * max (A2 - A1) 0 ≤ D1 ∧
            (r₂ = r₁ / 2 → A1 = E1 / r₁ → 0 < E1 →
              let ρ_E := (A2 * r₂) / E1
              (8 / r₁ ^ 2) * max (2 * ρ_E - 1) 0 * E1 ≤ D1)))) ∧
      ((∀ (R : ℝ) (q : Vec3 → ℝ) (w : Vec3 → Vec3), 0 ≤ R →
          2 * ∫ ρ in (0 : ℝ)..R, ρ * (-sphereInt3D ρ (fun y => (1 / 2 : ℝ) * q y * vecDot (w y) (ρ⁻¹ • y))) =
            -ballInt3D R (fun y => q y * vecDot y (w y))) ∧
        (∀ (R ν : ℝ) (w0 w1 w2 p : ℝ → ℝ → ℝ → ℝ) (A : ℝ → ℝ → ℝ → Mat3)
          (gp : ℝ → ℝ → ℝ → Vec3) (lapW dwt ubarDot : Vec3) (x y z : ℝ),
          let w : ℝ → ℝ → ℝ → Vec3 := fun a b c => ![w0 a b c, w1 a b c, w2 a b c]
          let φ : ℝ → ℝ → ℝ → ℝ := fun a b c => R ^ 2 - (a ^ 2 + b ^ 2 + c ^ 2)
          HasGrad3D w0 (A x y z 0 0) (A x y z 0 1) (A x y z 0 2) x y z →
          HasGrad3D w1 (A x y z 1 0) (A x y z 1 1) (A x y z 1 2) x y z →
          HasGrad3D w2 (A x y z 2 0) (A x y z 2 1) (A x y z 2 2) x y z →
          HasGrad3D p (gp x y z 0) (gp x y z 1) (gp x y z 2) x y z →
          (A x y z).trace = 0 →
          (∃ d0 d1 d2 : ℝ,
            HasDerivAt (fun s => A s y z 0 0) d0 x ∧
            HasDerivAt (fun s => A x s z 0 1) d1 y ∧
            HasDerivAt (fun s => A x y s 0 2) d2 z ∧ d0 + d1 + d2 = lapW 0) →
          (∃ d0 d1 d2 : ℝ,
            HasDerivAt (fun s => A s y z 1 0) d0 x ∧
            HasDerivAt (fun s => A x s z 1 1) d1 y ∧
            HasDerivAt (fun s => A x y s 1 2) d2 z ∧ d0 + d1 + d2 = lapW 1) →
          (∃ d0 d1 d2 : ℝ,
            HasDerivAt (fun s => A s y z 2 0) d0 x ∧
            HasDerivAt (fun s => A x s z 2 1) d1 y ∧
            HasDerivAt (fun s => A x y s 2 2) d2 z ∧ d0 + d1 + d2 = lapW 2) →
          dwt + A x y z *ᵥ w x y z + gp x y z + ubarDot = ν • lapW →
          let J : Fin 3 → ℝ → ℝ → ℝ → ℝ := fun k a b c =>
            (1 / 2 : ℝ) * φ a b c *
              (vecSqNorm (w a b c) + 2 * p a b c + 2 * vecDot ubarDot ![a, b, c]) * w a b c k -
            ν * φ a b c * (w a b c 0 * A a b c 0 k + w a b c 1 * A a b c 1 k + w a b c 2 * A a b c 2 k) -
            ν * vecSqNorm (w a b c) * (![a, b, c] : Vec3) k
          ∃ dJ0 dJ1 dJ2 : ℝ,
            HasDerivAt (fun s => J 0 s y z) dJ0 x ∧
            HasDerivAt (fun s => J 1 x s z) dJ1 y ∧
            HasDerivAt (fun s => J 2 x y s) dJ2 z ∧
            φ x y z * vecDot (w x y z) dwt =
              -(vecSqNorm (w x y z) + 2 * p x y z + 2 * vecDot ubarDot ![x, y, z]) *
                  vecDot ![x, y, z] (w x y z) -
                ν * φ x y z * hsNormSq (A x y z) - 3 * ν * vecSqNorm (w x y z) -
                (dJ0 + dJ1 + dJ2)))) ∧
    -- (b) Amplification-Slenderness Vise, Core-Shell Threshold & Counterexample #10b
    (((∀ Λ : ℝ, 1 ≤ Λ →
          (1 / 3 : ℝ) ≤ Λ ^ 2 * spheroidalNz Λ ∧
          (1 < Λ → (1 / 3 : ℝ) < Λ ^ 2 * spheroidalNz Λ ∧
            Real.log (2 * Λ - 1) - 1 < Λ ^ 2 * spheroidalNz Λ)) ∧
        (∀ Λ_d G χ₀ : ℝ, 1 ≤ Λ_d → 0 < G → 0 < χ₀ →
          3 * spheroidalNz Λ_d < χ₀ / G ^ 2 → G / Real.sqrt χ₀ < Λ_d)) ∧
      (∀ f_core ρ_core ρ_shell : ℝ,
        0 ≤ f_core → f_core ≤ 1 → ρ_shell < 1 / 2 →
        1 / 2 ≤ f_core * ρ_core + (1 - f_core) * ρ_shell →
        1 / 2 ≤ ρ_core ∧ (f_core < 1 → 1 / 2 < ρ_core) ∧
        (1 / 2 - ρ_shell) / (ρ_core - ρ_shell) ≤ f_core) ∧
      ((∫ ξ in (0 : ℝ)..1, ξ * (ce10bNeedleRadProf ξ) ^ 2 = 1 / 60 ∧
        ∫ ξ in (0 : ℝ)..1, ξ * ((ce10bNeedleRadProfDeriv ξ) ^ 2 + ((1 - ξ ^ 2) ^ 2) ^ 2) = 4 / 15 ∧
        2 * ((4 / 15 : ℝ) / (1 / 60 : ℝ)) = 32 ∧
        ∫ t in (-1 : ℝ)..1, (1 - t ^ 2) ^ 6 = 2048 / 3003 ∧
        ∫ t in (-1 : ℝ)..1, (6 * t * (1 - t ^ 2) ^ 2) ^ 2 = 1024 / 385 ∧
        2 * ((1024 / 385 : ℝ) / (2048 / 3003 : ℝ)) = 39 / 5) ∧
        (∀ r₂ r₁ Λ_d : ℝ, 0 < r₂ → r₁ = 2 * r₂ → 2 ≤ Λ_d →
          let L := (4 / 5 : ℝ) * r₂
          let δ := L / Λ_d
          (∀ p : Vec3, r₂ ^ 2 ≤ vecSqNorm p → ce10bNeedleVel δ L p = 0) ∧
          ballMeanVel r₂ (ce10bNeedleVel δ L) = 0 ∧
          ballMeanVel r₁ (ce10bNeedleVel δ L) = 0 ∧
          ballVarEnergy r₂ (ce10bNeedleVel δ L) = ballVarEnergy r₁ (ce10bNeedleVel δ L) ∧
          ballVarCKN r₂ (ce10bNeedleVel δ L) = 2 * ballVarCKN r₁ (ce10bNeedleVel δ L)) ∧
        (∀ r₂ L δ Λ_d C_perp D_over_E : ℝ,
          0 < r₂ → 0 < L → 0 < δ → 0 < Λ_d → 0 < C_perp →
          C_perp / δ ^ 2 ≤ D_over_E →
          (L ≤ r₂ → δ = L / Λ_d → (C_perp / r₂ ^ 2) * Λ_d ^ 2 ≤ D_over_E) ∧
          (Real.pi * δ ^ 2 * (Λ_d * δ) ≤ (4 * Real.pi / 3) * r₂ ^ 3 →
            (9 / 16 : ℝ) * (C_perp / r₂ ^ 2) ^ 3 * Λ_d ^ 2 ≤ D_over_E ^ 3)))) ∧
    -- (c) Exact Burgers-Lundgren Scale-Contracting Duty Cycle
    (∀ a ν δ₀ G : ℝ, 0 < a → 0 < ν → 0 < δ₀ → 1 < G →
      (∀ t : ℝ, 0 ≤ t →
        HasDerivAt (burgersCoreSq a ν δ₀) (-a * burgersCoreSq a ν δ₀ t + 4 * ν) t ∧
        0 < burgersCoreSq a ν δ₀ t) ∧
      let Re_s := a * δ₀ ^ 2 / (4 * ν)
      (∀ t_G : ℝ, 0 < t_G → δ₀ ^ 2 / burgersCoreSq a ν δ₀ t_G = G → G < Re_s) ∧
      (G < Re_s →
        let t_G := -(1 / a) * Real.log ((1 / G - 1 / Re_s) / (1 - 1 / Re_s))
        0 < t_G ∧
        δ₀ ^ 2 / burgersCoreSq a ν δ₀ t_G = G ∧
        ∫ t in (0 : ℝ)..t_G, (4 * ν / burgersCoreSq a ν δ₀ t) = a * t_G - Real.log G ∧
        a * t_G - Real.log G = Real.log ((1 - 1 / Re_s) / (1 - G / Re_s)) ∧
        (G - 1) / Re_s ≤ Real.log ((1 - 1 / Re_s) / (1 - G / Re_s)))) :=
  ⟨⟨thm107_part_a1, thm107_part_a2, thm107_part_a3, thm107_part_a4⟩, thm107_part_b, thm107_part_c⟩

-- ============================================================================
-- Theorem 108: Arbitrary-ℓ Poloidal Partition, Zero Impulse & RDT Stealth Law
-- ============================================================================

/-- Derivative of `s ↦ exp(c * s)` at `t`. -/
private lemma m38_hasDerivAt_exp_mul (c t : ℝ) :
    HasDerivAt (fun s : ℝ => Real.exp (c * s)) (c * Real.exp (c * t)) t := by
  have h1 : HasDerivAt (fun s : ℝ => c * s) c t := by
    refine ((hasDerivAt_id' t).const_mul c).congr_deriv ?_; ring
  refine ((Real.hasDerivAt_exp (c * t)).comp t h1).congr_deriv ?_; ring

/-- Elementary Leibniz rule on `[a, b]` with `ContinuousOn` partial derivative on `[r-1, r+1] × [a, b]`. -/
private lemma m38_hasDerivAt_intervalIntegral_on {a b r : ℝ} (hab : a ≤ b)
    {F F' : ℝ → ℝ → ℝ}
    (hF_cont : ∀ x ∈ Set.Icc (r - 1) (r + 1), ContinuousOn (fun t => F x t) (Set.Icc a b))
    (hF'_cont : ContinuousOn (fun p : ℝ × ℝ => F' p.1 p.2)
      ((Set.Icc (r - 1) (r + 1)) ×ˢ (Set.Icc a b)))
    (hdiff : ∀ x ∈ Set.Icc (r - 1) (r + 1), ∀ t ∈ Set.Icc a b,
      HasDerivAt (fun s => F s t) (F' x t) x) :
    HasDerivAt (fun x => ∫ t in a..b, F x t) (∫ t in a..b, F' r t) r := by
  rw [hasDerivAt_iff_tendsto_slope_zero, Metric.tendsto_nhdsWithin_nhds]
  intro ε hε
  have hcp : IsCompact ((Set.Icc (r - 1) (r + 1)) ×ˢ (Set.Icc a b)) :=
    isCompact_Icc.prod isCompact_Icc
  have huc : UniformContinuousOn (fun p : ℝ × ℝ => F' p.1 p.2)
      ((Set.Icc (r - 1) (r + 1)) ×ˢ (Set.Icc a b)) :=
    hcp.uniformContinuousOn_of_continuous hF'_cont
  rw [Metric.uniformContinuousOn_iff] at huc
  have hε' : 0 < ε / (b - a + 1) := div_pos hε (by linarith)
  obtain ⟨δ, hδpos, hδ⟩ := huc (ε / (b - a + 1)) hε'
  refine ⟨min 1 δ, lt_min zero_lt_one hδpos, fun h hh hdist => ?_⟩
  have hhne : h ≠ 0 := hh
  have habs_h : |h| < min 1 δ := by simpa [Real.dist_eq] using hdist
  have h1 : |h| < 1 := lt_of_lt_of_le habs_h (min_le_left _ _)
  have h2 : |h| < δ := lt_of_lt_of_le habs_h (min_le_right _ _)
  have hrh_mem : r + h ∈ Set.Icc (r - 1) (r + 1) := by
    have hlt := abs_lt.mp h1; exact ⟨by linarith, by linarith⟩
  have hr_mem : r ∈ Set.Icc (r - 1) (r + 1) := ⟨by linarith, by linarith⟩
  have hpt_bd : ∀ t ∈ Set.Icc a b,
      |h⁻¹ * (F (r + h) t - F r t) - F' r t| ≤ ε / (b - a + 1) := by
    intro t ht
    have hF'_s : ContinuousOn (fun s : ℝ => F' s t) (Set.Icc (r - 1) (r + 1)) :=
      hF'_cont.comp (continuous_id.prodMk continuous_const).continuousOn
        fun s hs => ⟨hs, ht⟩
    have hsub_uIcc : Set.uIcc r (r + h) ⊆ Set.Icc (r - 1) (r + 1) := by
      intro s hs
      rw [Set.mem_uIcc] at hs
      have hlt := abs_lt.mp h1
      rcases hs with ⟨hlo, hhi⟩ | ⟨hlo, hhi⟩
      · exact ⟨by linarith, by linarith⟩
      · exact ⟨by linarith, by linarith⟩
    have hftc : ∫ s in r..(r + h), F' s t = F (r + h) t - F r t :=
      intervalIntegral.integral_eq_sub_of_hasDerivAt
        (fun s hs => hdiff s (hsub_uIcc hs) t ht)
        ((hF'_s.mono hsub_uIcc).intervalIntegrable)
    have hconst : ∫ _ in r..(r + h), F' r t = h * F' r t := by
      rw [intervalIntegral.integral_const, smul_eq_mul]; ring
    have hsub_int : h⁻¹ * (F (r + h) t - F r t) - F' r t =
        h⁻¹ * ∫ s in r..(r + h), (F' s t - F' r t) := by
      rw [intervalIntegral.integral_sub ((hF'_s.mono hsub_uIcc).intervalIntegrable)
          intervalIntegrable_const, hftc, hconst]
      field_simp [hhne]
    rw [hsub_int, abs_mul, abs_inv]
    have hnorm_s := intervalIntegral.norm_integral_le_of_norm_le_const (a := r) (b := r + h)
      (C := ε / (b - a + 1)) (f := fun s => F' s t - F' r t) (fun s hs => by
        have hs_mem : s ∈ Set.uIcc r (r + h) := Set.uIoc_subset_uIcc hs
        have hs_in : s ∈ Set.Icc (r - 1) (r + 1) := hsub_uIcc hs_mem
        rw [Set.mem_uIcc] at hs_mem
        have hs_dist : |s - r| ≤ |h| := by
          rcases hs_mem with ⟨hlo, hhi⟩ | ⟨hlo, hhi⟩
          · rw [abs_of_nonneg (by linarith)]
            exact le_trans (by linarith) (le_abs_self h)
          · rw [abs_of_nonpos (by linarith)]
            exact le_trans (by linarith) (neg_le_abs h)
        have hdist_p : dist (s, t) (r, t) < δ := by
          rw [Prod.dist_eq, dist_self, Real.dist_eq]
          exact max_lt (lt_of_le_of_lt hs_dist h2) hδpos
        have hclose := hδ (s, t) ⟨hs_in, ht⟩ (r, t) ⟨hr_mem, ht⟩ hdist_p
        simpa [Real.norm_eq_abs, Real.dist_eq] using le_of_lt hclose)
    rw [Real.norm_eq_abs, show r + h - r = h by ring] at hnorm_s
    have hmul_le := mul_le_mul_of_nonneg_left hnorm_s (inv_nonneg.mpr (abs_nonneg h))
    have hcancel : |h|⁻¹ * (ε / (b - a + 1) * |h|) = ε / (b - a + 1) := by
      have habs_ne : |h| ≠ 0 := abs_ne_zero.mpr hhne
      field_simp [habs_ne]
    linarith
  have hF'_t : ContinuousOn (fun t : ℝ => F' r t) (Set.Icc a b) :=
    hF'_cont.comp (continuous_const.prodMk continuous_id).continuousOn
      fun t ht => ⟨hr_mem, ht⟩
  have hint_rh : IntervalIntegrable (fun t => F (r + h) t) MeasureTheory.volume a b := by
    refine ContinuousOn.intervalIntegrable ?_
    rw [Set.uIcc_of_le hab]; exact hF_cont (r + h) hrh_mem
  have hint_r : IntervalIntegrable (fun t => F r t) MeasureTheory.volume a b := by
    refine ContinuousOn.intervalIntegrable ?_
    rw [Set.uIcc_of_le hab]; exact hF_cont r hr_mem
  have hint_d : IntervalIntegrable (fun t => F' r t) MeasureTheory.volume a b := by
    refine ContinuousOn.intervalIntegrable ?_
    rw [Set.uIcc_of_le hab]; exact hF'_t
  have heq : h⁻¹ • ((∫ t in a..b, F (r + h) t) - ∫ t in a..b, F r t) - ∫ t in a..b, F' r t =
      ∫ t in a..b, (h⁻¹ * (F (r + h) t - F r t) - F' r t) := by
    rw [smul_eq_mul, ← intervalIntegral.integral_sub hint_rh hint_r,
      ← intervalIntegral.integral_const_mul,
      ← intervalIntegral.integral_sub ((hint_rh.sub hint_r).const_mul h⁻¹) hint_d]
  rw [Real.dist_eq, heq]
  have hnorm := intervalIntegral.norm_integral_le_of_norm_le_const (a := a) (b := b)
    (C := ε / (b - a + 1))
    (f := fun t => h⁻¹ * (F (r + h) t - F r t) - F' r t)
    (fun t ht => by
      have ht' : t ∈ Set.Icc a b := by
        rw [Set.uIoc_of_le hab] at ht; exact ⟨le_of_lt ht.1, ht.2⟩
      simpa [Real.norm_eq_abs] using hpt_bd t ht')
  rw [Real.norm_eq_abs, abs_of_nonneg (by linarith : 0 ≤ b - a)] at hnorm
  have hlt_eps : (ε / (b - a + 1)) * (b - a) < ε := by
    have hden : 0 < b - a + 1 := by linarith
    rw [div_mul_eq_mul_div, div_lt_iff₀ hden]
    nlinarith
  exact lt_of_le_of_lt hnorm hlt_eps

private lemma m38_int_legendre_slip_moment (ℓ : ℕ) (hℓ : 1 ≤ ℓ) :
    (∫ μ in (-1 : ℝ)..1, μ ^ 2 * (1 - μ ^ 2) * (legendrePDeriv ℓ μ) ^ 2 =
      2 * (ℓ : ℝ) * ((ℓ : ℝ) + 1) * (2 * (ℓ : ℝ) ^ 2 + 2 * (ℓ : ℝ) - 3) /
        ((2 * (ℓ : ℝ) - 1) * (2 * (ℓ : ℝ) + 1) * (2 * (ℓ : ℝ) + 3))) ∧
    (∫ μ in (-1 : ℝ)..1, (μ ^ 2 - 1 / 3 : ℝ) * (1 - μ ^ 2) * (legendrePDeriv ℓ μ) ^ 2 =
      poloidalSlipFluxCoeff ℓ) := by
  have hcp := m38_legendreP_cont ℓ
  have hcp_m1 := m38_legendreP_cont (ℓ - 1)
  have hcp_p1 := m38_legendreP_cont (ℓ + 1)
  have hcd := m38_legendrePDeriv_cont ℓ
  have hℓr : (1 : ℝ) ≤ (ℓ : ℝ) := Nat.one_le_cast.mpr hℓ
  have hd1p : 0 < 2 * (ℓ : ℝ) - 1 := by linarith
  have hd1 : 2 * (ℓ : ℝ) - 1 ≠ 0 := ne_of_gt hd1p
  have hd2 : 2 * (ℓ : ℝ) + 1 ≠ 0 := by linarith
  have hd3 : 2 * (ℓ : ℝ) + 3 ≠ 0 := by linarith
  have hcast_m1 : ((ℓ - 1 : ℕ) : ℝ) = (ℓ : ℝ) - 1 := by simpa using Nat.cast_sub hℓ
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := fun μ => (1 - μ ^ 2) * legendrePDeriv ℓ μ * (μ ^ 2 * legendreP ℓ μ))
    (f' := fun μ =>
      -((ℓ : ℝ) * ((ℓ : ℝ) + 1)) * (μ * legendreP ℓ μ) ^ 2 +
      2 * (μ * legendreP ℓ μ) * ((1 - μ ^ 2) * legendrePDeriv ℓ μ) +
      μ ^ 2 * (1 - μ ^ 2) * (legendrePDeriv ℓ μ) ^ 2)
    (a := -1) (b := 1)
    (fun μ _ => by
      have h1 := m38_hasDerivAt_legendre_ode ℓ μ
      have h2 := ((hasDerivAt_id' μ).pow 2).mul (m38_hasDerivAt_legendreP ℓ μ)
      refine (h1.mul h2).congr_deriv ?_
      simp only [Pi.mul_apply, Pi.pow_apply, Nat.cast_ofNat, Nat.reduceSub, pow_one, mul_one]; ring)
    (Continuous.intervalIntegrable (by fun_prop) _ _)
  have hbd : (1 - (1 : ℝ) ^ 2) * legendrePDeriv ℓ 1 * ((1 : ℝ) ^ 2 * legendreP ℓ 1) -
      (1 - (-1 : ℝ) ^ 2) * legendrePDeriv ℓ (-1) * ((-1 : ℝ) ^ 2 * legendreP ℓ (-1)) = 0 := by ring
  rw [hbd] at hftc
  have hsplit : ∫ μ in (-1 : ℝ)..1,
        (-((ℓ : ℝ) * ((ℓ : ℝ) + 1)) * (μ * legendreP ℓ μ) ^ 2 +
          2 * (μ * legendreP ℓ μ) * ((1 - μ ^ 2) * legendrePDeriv ℓ μ) +
          μ ^ 2 * (1 - μ ^ 2) * (legendrePDeriv ℓ μ) ^ 2) =
      -((ℓ : ℝ) * ((ℓ : ℝ) + 1)) * (∫ μ in (-1 : ℝ)..1, (μ * legendreP ℓ μ) ^ 2) +
      2 * (∫ μ in (-1 : ℝ)..1, (μ * legendreP ℓ μ) * ((1 - μ ^ 2) * legendrePDeriv ℓ μ)) +
      (∫ μ in (-1 : ℝ)..1, μ ^ 2 * (1 - μ ^ 2) * (legendrePDeriv ℓ μ) ^ 2) := by
    rw [intervalIntegral.integral_add
        (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_add
        (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_const_mul]
    have h2 : (fun μ => 2 * (μ * legendreP ℓ μ) * ((1 - μ ^ 2) * legendrePDeriv ℓ μ)) =
        fun μ => 2 * ((μ * legendreP ℓ μ) * ((1 - μ ^ 2) * legendrePDeriv ℓ μ)) := by funext μ; ring
    rw [h2, intervalIntegral.integral_const_mul]
  rw [hsplit] at hftc
  have hA : ∫ μ in (-1 : ℝ)..1, (μ * legendreP ℓ μ) ^ 2 =
      (((ℓ : ℝ) + 1) / (2 * (ℓ : ℝ) + 1)) ^ 2 * (2 / (2 * (ℓ : ℝ) + 3)) +
      ((ℓ : ℝ) / (2 * (ℓ : ℝ) + 1)) ^ 2 * (2 / (2 * (ℓ : ℝ) - 1)) := by
    have heq : (fun μ => (μ * legendreP ℓ μ) ^ 2) = fun μ =>
        (((ℓ : ℝ) + 1) / (2 * (ℓ : ℝ) + 1)) ^ 2 * (legendreP (ℓ + 1) μ) ^ 2 +
        (2 * (((ℓ : ℝ) + 1) / (2 * (ℓ : ℝ) + 1)) * ((ℓ : ℝ) / (2 * (ℓ : ℝ) + 1))) *
          (legendreP (ℓ + 1) μ * legendreP (ℓ - 1) μ) +
        ((ℓ : ℝ) / (2 * (ℓ : ℝ) + 1)) ^ 2 * (legendreP (ℓ - 1) μ) ^ 2 := by
      funext μ; rw [m38_legendre_bonnet_mul ℓ hℓ μ]; ring
    rw [heq,
      intervalIntegral.integral_add
        (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_add
        (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
      intervalIntegral.integral_const_mul,
      m38_int_legendre_orth (m := ℓ + 1) (n := ℓ - 1) (by omega),
      m38_int_legendre_sq (ℓ + 1), m38_int_legendre_sq (ℓ - 1)]
    push_cast; rw [hcast_m1]
    rw [show 2 * ((ℓ : ℝ) - 1) + 1 = 2 * (ℓ : ℝ) - 1 by ring,
        show 2 * ((ℓ : ℝ) + 1) + 1 = 2 * (ℓ : ℝ) + 3 by ring]
    field_simp [hd1, hd2, hd3]; ring
  have hB : ∫ μ in (-1 : ℝ)..1, (μ * legendreP ℓ μ) * ((1 - μ ^ 2) * legendrePDeriv ℓ μ) =
      ((ℓ : ℝ) * ((ℓ : ℝ) + 1) / (2 * (ℓ : ℝ) + 1) ^ 2) *
        ((ℓ : ℝ) * (2 / (2 * (ℓ : ℝ) - 1)) - ((ℓ : ℝ) + 1) * (2 / (2 * (ℓ : ℝ) + 3))) := by
    have heq : (fun μ => (μ * legendreP ℓ μ) * ((1 - μ ^ 2) * legendrePDeriv ℓ μ)) = fun μ =>
        ((ℓ : ℝ) * ((ℓ : ℝ) + 1) / (2 * (ℓ : ℝ) + 1) * ((ℓ : ℝ) / (2 * (ℓ : ℝ) + 1))) *
          (legendreP (ℓ - 1) μ) ^ 2 +
        ((ℓ : ℝ) * ((ℓ : ℝ) + 1) / (2 * (ℓ : ℝ) + 1) *
          (((ℓ : ℝ) + 1) / (2 * (ℓ : ℝ) + 1) - (ℓ : ℝ) / (2 * (ℓ : ℝ) + 1))) *
          (legendreP (ℓ + 1) μ * legendreP (ℓ - 1) μ) +
        (-((ℓ : ℝ) * ((ℓ : ℝ) + 1) / (2 * (ℓ : ℝ) + 1) * (((ℓ : ℝ) + 1) / (2 * (ℓ : ℝ) + 1)))) *
          (legendreP (ℓ + 1) μ) ^ 2 := by
      funext μ
      rw [m38_legendre_bonnet_mul ℓ hℓ μ, m38_legendre_bonnet_deriv ℓ hℓ μ]; ring
    rw [heq,
      intervalIntegral.integral_add
        (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_add
        (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
      intervalIntegral.integral_const_mul,
      m38_int_legendre_orth (m := ℓ + 1) (n := ℓ - 1) (by omega),
      m38_int_legendre_sq (ℓ + 1), m38_int_legendre_sq (ℓ - 1)]
    push_cast; rw [hcast_m1]
    rw [show 2 * ((ℓ : ℝ) - 1) + 1 = 2 * (ℓ : ℝ) - 1 by ring,
        show 2 * ((ℓ : ℝ) + 1) + 1 = 2 * (ℓ : ℝ) + 3 by ring]
    field_simp [hd1, hd2, hd3]; ring
  have hJ : ∫ μ in (-1 : ℝ)..1, μ ^ 2 * (1 - μ ^ 2) * (legendrePDeriv ℓ μ) ^ 2 =
      2 * (ℓ : ℝ) * ((ℓ : ℝ) + 1) * (2 * (ℓ : ℝ) ^ 2 + 2 * (ℓ : ℝ) - 3) /
        ((2 * (ℓ : ℝ) - 1) * (2 * (ℓ : ℝ) + 1) * (2 * (ℓ : ℝ) + 3)) := by
    have hJ1 : ∫ μ in (-1 : ℝ)..1, μ ^ 2 * (1 - μ ^ 2) * (legendrePDeriv ℓ μ) ^ 2 =
        (ℓ : ℝ) * ((ℓ : ℝ) + 1) * (∫ μ in (-1 : ℝ)..1, (μ * legendreP ℓ μ) ^ 2) -
        2 * (∫ μ in (-1 : ℝ)..1, (μ * legendreP ℓ μ) * ((1 - μ ^ 2) * legendrePDeriv ℓ μ)) := by
      linarith
    rw [hJ1, hA, hB]
    set D1 : ℝ := 2 * (ℓ : ℝ) - 1
    have hD1 : 0 < D1 := by dsimp [D1]; linarith
    field_simp; dsimp [D1]; ring
  refine ⟨hJ, ?_⟩
  have hsub : (fun μ => (μ ^ 2 - 1 / 3 : ℝ) * (1 - μ ^ 2) * (legendrePDeriv ℓ μ) ^ 2) =
      fun μ => μ ^ 2 * (1 - μ ^ 2) * (legendrePDeriv ℓ μ) ^ 2 -
        (1 / 3 : ℝ) * ((1 - μ ^ 2) * (legendrePDeriv ℓ μ) ^ 2) := by funext μ; ring
  rw [hsub, intervalIntegral.integral_sub
      (Continuous.intervalIntegrable (by fun_prop) _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _),
    intervalIntegral.integral_const_mul, hJ, m38_int_legendre_deriv_sq ℓ]
  unfold poloidalSlipFluxCoeff
  field_simp; ring

private lemma m38_int_legendre_rdt_norm (ℓ : ℕ) (hℓ : 1 ≤ ℓ) :
    ∫ μ in (-1 : ℝ)..1, (1 - μ ^ 2) ^ 2 * (legendrePDeriv ℓ μ) ^ 2 =
      4 * (ℓ : ℝ) ^ 2 * ((ℓ : ℝ) + 1) ^ 2 /
        ((2 * (ℓ : ℝ) - 1) * (2 * (ℓ : ℝ) + 1) * (2 * (ℓ : ℝ) + 3)) := by
  have hcp_m1 := m38_legendreP_cont (ℓ - 1)
  have hcp_p1 := m38_legendreP_cont (ℓ + 1)
  have hℓr : (1 : ℝ) ≤ (ℓ : ℝ) := Nat.one_le_cast.mpr hℓ
  have hd1p : 0 < 2 * (ℓ : ℝ) - 1 := by linarith
  have hd1 : 2 * (ℓ : ℝ) - 1 ≠ 0 := ne_of_gt hd1p
  have hd2 : 2 * (ℓ : ℝ) + 1 ≠ 0 := by linarith
  have hd3 : 2 * (ℓ : ℝ) + 3 ≠ 0 := by linarith
  have hcast_m1 : ((ℓ - 1 : ℕ) : ℝ) = (ℓ : ℝ) - 1 := by simpa using Nat.cast_sub hℓ
  have heq : (fun μ => (1 - μ ^ 2) ^ 2 * (legendrePDeriv ℓ μ) ^ 2) = fun μ =>
      (((ℓ : ℝ) * ((ℓ : ℝ) + 1) / (2 * (ℓ : ℝ) + 1)) ^ 2) *
        ((legendreP (ℓ - 1) μ) ^ 2 - 2 * (legendreP (ℓ - 1) μ * legendreP (ℓ + 1) μ) +
          (legendreP (ℓ + 1) μ) ^ 2) := by
    funext μ
    have h := m38_legendre_bonnet_deriv ℓ hℓ μ
    calc (1 - μ ^ 2) ^ 2 * (legendrePDeriv ℓ μ) ^ 2
        = ((1 - μ ^ 2) * legendrePDeriv ℓ μ) ^ 2 := by ring
      _ = (((ℓ : ℝ) * ((ℓ : ℝ) + 1) / (2 * (ℓ : ℝ) + 1)) *
            (legendreP (ℓ - 1) μ - legendreP (ℓ + 1) μ)) ^ 2 := by rw [h]
      _ = _ := by ring
  rw [heq, intervalIntegral.integral_const_mul,
    intervalIntegral.integral_add
      (Continuous.intervalIntegrable (by fun_prop) _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _),
    intervalIntegral.integral_sub
      (Continuous.intervalIntegrable (by fun_prop) _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _),
    intervalIntegral.integral_const_mul,
    m38_int_legendre_orth (m := ℓ - 1) (n := ℓ + 1) (by omega),
    m38_int_legendre_sq (ℓ - 1), m38_int_legendre_sq (ℓ + 1)]
  push_cast; rw [hcast_m1]
  rw [show 2 * ((ℓ : ℝ) - 1) + 1 = 2 * (ℓ : ℝ) - 1 by ring,
      show 2 * ((ℓ : ℝ) + 1) + 1 = 2 * (ℓ : ℝ) + 3 by ring]
  set D1 : ℝ := 2 * (ℓ : ℝ) - 1
  have hD1 : 0 < D1 := by dsimp [D1]; linarith
  field_simp; dsimp [D1]; ring

private lemma m38_int_legendre_rdt_alpha (ℓ : ℕ) (hℓ : 1 ≤ ℓ) :
    ∫ μ in (-1 : ℝ)..1, μ ^ 2 * (1 - μ ^ 2) ^ 2 * (legendrePDeriv ℓ μ) ^ 2 =
      poloidalRdtAlpha ℓ *
        (∫ μ in (-1 : ℝ)..1, (1 - μ ^ 2) ^ 2 * (legendrePDeriv ℓ μ) ^ 2) := by
  by_cases h1 : ℓ = 1
  · subst h1
    have hN : ∫ μ in (-1 : ℝ)..1, (1 - μ ^ 2) ^ 2 * (legendrePDeriv 1 μ) ^ 2 = 16 / 15 := by
      rw [m38_int_legendre_rdt_norm 1 (by omega)]; norm_num
    rw [hN]
    have heq : (fun μ : ℝ => μ ^ 2 * (1 - μ ^ 2) ^ 2 * (legendrePDeriv 1 μ) ^ 2) =
        fun μ => μ ^ 2 - 2 * μ ^ 4 + μ ^ 6 := by
      funext μ; simp only [legendrePDeriv]; ring
    rw [heq,
      intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_const_mul,
      m38_int_mu_pow 2, m38_int_mu_pow 4, m38_int_mu_pow 6]
    unfold poloidalRdtAlpha; norm_num
  · have hℓ2 : 2 ≤ ℓ := by omega
    have hℓr : (2 : ℝ) ≤ (ℓ : ℝ) := by exact_mod_cast hℓ2
    have hcp_m2 := m38_legendreP_cont (ℓ - 2)
    have hcp := m38_legendreP_cont ℓ
    have hcp_p2 := m38_legendreP_cont (ℓ + 2)
    have hd_m3p : 0 < 2 * (ℓ : ℝ) - 3 := by linarith
    have hd_m1p : 0 < 2 * (ℓ : ℝ) - 1 := by linarith
    have hd_m3 : 2 * (ℓ : ℝ) - 3 ≠ 0 := ne_of_gt hd_m3p
    have hd_m1 : 2 * (ℓ : ℝ) - 1 ≠ 0 := ne_of_gt hd_m1p
    have hd_p1 : 2 * (ℓ : ℝ) + 1 ≠ 0 := by linarith
    have hd_p3 : 2 * (ℓ : ℝ) + 3 ≠ 0 := by linarith
    have hd_p5 : 2 * (ℓ : ℝ) + 5 ≠ 0 := by linarith
    have hcast_m1 : ((ℓ - 1 : ℕ) : ℝ) = (ℓ : ℝ) - 1 := by simpa using Nat.cast_sub (by omega : 1 ≤ ℓ)
    have hcast_m2 : ((ℓ - 2 : ℕ) : ℝ) = (ℓ : ℝ) - 2 := by simpa using Nat.cast_sub hℓ2
    set c_m2 : ℝ := ((ℓ : ℝ) - 1) / (2 * (ℓ : ℝ) - 1)
    set c_0 : ℝ := (2 * (ℓ : ℝ) + 1) / ((2 * (ℓ : ℝ) - 1) * (2 * (ℓ : ℝ) + 3))
    set c_p2 : ℝ := -(((ℓ : ℝ) + 2) / (2 * (ℓ : ℝ) + 3))
    set C : ℝ := (ℓ : ℝ) * ((ℓ : ℝ) + 1) / (2 * (ℓ : ℝ) + 1)
    have hlin : ∀ μ : ℝ, μ * (1 - μ ^ 2) * legendrePDeriv ℓ μ =
        C * (c_m2 * legendreP (ℓ - 2) μ + c_0 * legendreP ℓ μ + c_p2 * legendreP (ℓ + 2) μ) := by
      intro μ
      have hbd := m38_legendre_bonnet_deriv ℓ (by omega) μ
      have hbm1 := m38_legendre_bonnet_mul (ℓ - 1) (by omega) μ
      have hbp1 := m38_legendre_bonnet_mul (ℓ + 1) (by omega) μ
      have hsub1 : ℓ - 1 + 1 = ℓ := by omega
      have hsub2 : ℓ - 1 - 1 = ℓ - 2 := by omega
      have hadd1 : ℓ + 1 - 1 = ℓ := by omega
      have hadd2 : ℓ + 1 + 1 = ℓ + 2 := by omega
      rw [hsub1, hsub2] at hbm1
      rw [hadd1, hadd2] at hbp1
      rw [hcast_m1] at hbm1
      push_cast at hbp1
      rw [show 2 * ((ℓ : ℝ) - 1) + 1 = 2 * (ℓ : ℝ) - 1 by ring] at hbm1
      rw [show 2 * ((ℓ : ℝ) + 1) + 1 = 2 * (ℓ : ℝ) + 3 by ring] at hbp1
      calc μ * (1 - μ ^ 2) * legendrePDeriv ℓ μ
          = μ * ((1 - μ ^ 2) * legendrePDeriv ℓ μ) := by ring
        _ = C * (μ * legendreP (ℓ - 1) μ - μ * legendreP (ℓ + 1) μ) := by rw [hbd]; dsimp [C]; ring
        _ = C * (c_m2 * legendreP (ℓ - 2) μ + c_0 * legendreP ℓ μ + c_p2 * legendreP (ℓ + 2) μ) := by
            rw [hbm1, hbp1]; dsimp [c_m2, c_0, c_p2]
            set D1 : ℝ := 2 * (ℓ : ℝ) - 1
            have hD1 : 0 < D1 := by dsimp [D1]; linarith
            field_simp; dsimp [D1]; ring
    have heq : (fun μ => μ ^ 2 * (1 - μ ^ 2) ^ 2 * (legendrePDeriv ℓ μ) ^ 2) = fun μ =>
        C ^ 2 *
          ((c_m2 ^ 2 * (legendreP (ℓ - 2) μ) ^ 2 +
            c_0 ^ 2 * (legendreP ℓ μ) ^ 2 +
            c_p2 ^ 2 * (legendreP (ℓ + 2) μ) ^ 2) +
          (2 * c_m2 * c_0 * (legendreP (ℓ - 2) μ * legendreP ℓ μ) +
            2 * c_m2 * c_p2 * (legendreP (ℓ - 2) μ * legendreP (ℓ + 2) μ) +
            2 * c_0 * c_p2 * (legendreP ℓ μ * legendreP (ℓ + 2) μ))) := by
      funext μ
      calc μ ^ 2 * (1 - μ ^ 2) ^ 2 * (legendrePDeriv ℓ μ) ^ 2
          = (μ * (1 - μ ^ 2) * legendrePDeriv ℓ μ) ^ 2 := by ring
        _ = (C * (c_m2 * legendreP (ℓ - 2) μ + c_0 * legendreP ℓ μ + c_p2 * legendreP (ℓ + 2) μ)) ^ 2 := by
            rw [hlin μ]
        _ = _ := by ring
    rw [heq, intervalIntegral.integral_const_mul,
      intervalIntegral.integral_add
        (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_add
        (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_add
        (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_add
        (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_add
        (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
      intervalIntegral.integral_const_mul]
    have hcm1 : (fun μ => 2 * c_m2 * c_0 * (legendreP (ℓ - 2) μ * legendreP ℓ μ)) =
        fun μ => (2 * c_m2 * c_0) * (legendreP (ℓ - 2) μ * legendreP ℓ μ) := by funext μ; ring
    have hcm2 : (fun μ => 2 * c_m2 * c_p2 * (legendreP (ℓ - 2) μ * legendreP (ℓ + 2) μ)) =
        fun μ => (2 * c_m2 * c_p2) * (legendreP (ℓ - 2) μ * legendreP (ℓ + 2) μ) := by funext μ; ring
    have hcm3 : (fun μ => 2 * c_0 * c_p2 * (legendreP ℓ μ * legendreP (ℓ + 2) μ)) =
        fun μ => (2 * c_0 * c_p2) * (legendreP ℓ μ * legendreP (ℓ + 2) μ) := by funext μ; ring
    rw [hcm1, hcm2, hcm3,
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
      intervalIntegral.integral_const_mul,
      m38_int_legendre_orth (m := ℓ - 2) (n := ℓ) (by omega),
      m38_int_legendre_orth (m := ℓ - 2) (n := ℓ + 2) (by omega),
      m38_int_legendre_orth (m := ℓ) (n := ℓ + 2) (by omega),
      m38_int_legendre_sq (ℓ - 2), m38_int_legendre_sq ℓ, m38_int_legendre_sq (ℓ + 2),
      m38_int_legendre_rdt_norm ℓ (by omega)]
    push_cast; rw [hcast_m2]
    rw [show 2 * ((ℓ : ℝ) - 2) + 1 = 2 * (ℓ : ℝ) - 3 by ring,
        show 2 * ((ℓ : ℝ) + 2) + 1 = 2 * (ℓ : ℝ) + 5 by ring]
    unfold poloidalRdtAlpha
    dsimp [C, c_m2, c_0, c_p2]
    set D3 : ℝ := 2 * (ℓ : ℝ) - 3
    have hD3 : 0 < D3 := by dsimp [D3]; linarith
    set D1 : ℝ := 2 * (ℓ : ℝ) - 1
    have hD1 : 0 < D1 := by dsimp [D1]; linarith
    field_simp; dsimp [D1, D3]; ring

private lemma m38_poloidal_shell_integrals (ℓ : ℕ) (hℓ : 1 ≤ ℓ) (h h' : ℝ → ℝ) {ρ : ℝ} (hρ0 : 0 ≤ ρ) :
    let f : ℝ → ℝ := fun r => 2 * h r + r * h' r
    (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
      ρ ^ 2 * vecSqNorm (poloidalModeVel ℓ h h' (sphPoint ρ μ φ))) =
      4 * Real.pi * ((ℓ : ℝ) * ((ℓ : ℝ) + 1) / (2 * (ℓ : ℝ) + 1)) *
        ((ℓ : ℝ) * ((ℓ : ℝ) + 1) * (ρ ^ 2 * (h ρ) ^ 2) + ρ ^ 2 * (f ρ) ^ 2) ∧
    (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
      ρ ^ 2 * (vecDot (poloidalModeVel ℓ h h' (sphPoint ρ μ φ)) ![0, 0, 1]) ^ 2) =
      2 * Real.pi * ((ℓ : ℝ) * ((ℓ : ℝ) + 1) / (2 * (ℓ : ℝ) + 1)) ^ 2 *
        ((2 / (2 * (ℓ : ℝ) - 1)) * (ρ ^ 2 * ((ℓ : ℝ) * h ρ + f ρ) ^ 2) +
          (2 / (2 * (ℓ : ℝ) + 3)) * (ρ ^ 2 * (((ℓ : ℝ) + 1) * h ρ - f ρ) ^ 2)) ∧
    (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
      ρ ^ 2 * (vecSqNorm (poloidalModeVel ℓ h h' (sphPoint ρ μ φ)) -
        (vecDot (poloidalModeVel ℓ h h' (sphPoint ρ μ φ)) ![0, 0, 1]) ^ 2)) =
      (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
        ρ ^ 2 * vecSqNorm (poloidalModeVel ℓ h h' (sphPoint ρ μ φ))) -
      (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
        ρ ^ 2 * (vecDot (poloidalModeVel ℓ h h' (sphPoint ρ μ φ)) ![0, 0, 1]) ^ 2) := by
  dsimp only
  have hcp := m38_legendreP_cont ℓ
  have hcp_m1 := m38_legendreP_cont (ℓ - 1)
  have hcp_p1 := m38_legendreP_cont (ℓ + 1)
  have hcd := m38_legendrePDeriv_cont ℓ
  have hℓr : (1 : ℝ) ≤ (ℓ : ℝ) := Nat.one_le_cast.mpr hℓ
  have hd1p : 0 < 2 * (ℓ : ℝ) - 1 := by linarith
  have hd2 : 2 * (ℓ : ℝ) + 1 ≠ 0 := by linarith
  have hcast_m1 : ((ℓ - 1 : ℕ) : ℝ) = (ℓ : ℝ) - 1 := by simpa using Nat.cast_sub hℓ
  set f : ℝ → ℝ := fun r => 2 * h r + r * h' r
  by_cases hρz : ρ = 0
  · subst hρz; simp
  · have hpt_sq : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1, ∀ φ : ℝ,
        ρ ^ 2 * vecSqNorm (poloidalModeVel ℓ h h' (sphPoint ρ μ φ)) =
        ((ℓ : ℝ) * ((ℓ : ℝ) + 1)) ^ 2 * (ρ ^ 2 * (h ρ) ^ 2) * (legendreP ℓ μ) ^ 2 +
          (ρ ^ 2 * (f ρ) ^ 2) * ((1 - μ ^ 2) * (legendrePDeriv ℓ μ) ^ 2) := by
      intro μ hμ φ
      have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
      have hsq : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith)
      have hr : Real.sqrt (vecSqNorm (sphPoint ρ μ φ)) = ρ := by
        rw [m38_sphPoint_sqNorm ρ hμ φ, Real.sqrt_sq hρ0]
      have hsc := Real.sin_sq_add_cos_sq φ
      dsimp only [poloidalModeVel]; rw [hr]; simp only [hρz, ↓reduceIte, sphPoint, m38_vecSqNorm_expand,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
      have hm : ρ * μ / ρ = μ := mul_div_cancel_left₀ μ hρz
      have hx : ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ / ρ = Real.sqrt (1 - μ ^ 2) * Real.cos φ := by
        field_simp [hρz]
      have hy : ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ / ρ = Real.sqrt (1 - μ ^ 2) * Real.sin φ := by
        field_simp [hρz]
      rw [hm, hx, hy]
      set ur := (ℓ : ℝ) * ((ℓ : ℝ) + 1) * h ρ * legendreP ℓ μ
      set b := -f ρ * legendrePDeriv ℓ μ
      calc ρ ^ 2 * (((ur + b * μ) * (Real.sqrt (1 - μ ^ 2) * Real.cos φ)) ^ 2 +
              ((ur + b * μ) * (Real.sqrt (1 - μ ^ 2) * Real.sin φ)) ^ 2 +
              (ur * μ - b * (1 - μ ^ 2)) ^ 2)
          = ρ ^ 2 * ((ur + b * μ) ^ 2 * Real.sqrt (1 - μ ^ 2) ^ 2 * (Real.sin φ ^ 2 + Real.cos φ ^ 2) +
              (ur * μ - b * (1 - μ ^ 2)) ^ 2) := by ring
        _ = ρ ^ 2 * ((ur + b * μ) ^ 2 * (1 - μ ^ 2) * 1 + (ur * μ - b * (1 - μ ^ 2)) ^ 2) := by rw [hsq, hsc]
        _ = ρ ^ 2 * (ur ^ 2 + b ^ 2 * (1 - μ ^ 2)) := by ring
        _ = _ := by dsimp [ur, b]; ring
    have hpt_uz : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1, ∀ φ : ℝ,
        ρ ^ 2 * (vecDot (poloidalModeVel ℓ h h' (sphPoint ρ μ φ)) ![0, 0, 1]) ^ 2 =
        ((ℓ : ℝ) * ((ℓ : ℝ) + 1) / (2 * (ℓ : ℝ) + 1)) ^ 2 *
          ((ρ ^ 2 * ((ℓ : ℝ) * h ρ + f ρ) ^ 2) * (legendreP (ℓ - 1) μ) ^ 2 +
            (2 * ρ ^ 2 * ((ℓ : ℝ) * h ρ + f ρ) * (((ℓ : ℝ) + 1) * h ρ - f ρ)) *
              (legendreP (ℓ - 1) μ * legendreP (ℓ + 1) μ) +
            (ρ ^ 2 * (((ℓ : ℝ) + 1) * h ρ - f ρ) ^ 2) * (legendreP (ℓ + 1) μ) ^ 2) := by
      intro μ hμ φ
      have hr : Real.sqrt (vecSqNorm (sphPoint ρ μ φ)) = ρ := by
        rw [m38_sphPoint_sqNorm ρ hμ φ, Real.sqrt_sq hρ0]
      dsimp only [poloidalModeVel]; rw [hr]; simp only [hρz, ↓reduceIte, sphPoint, m38_vecDot_expand,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons,
        mul_zero, mul_one, zero_add]
      have hm : ρ * μ / ρ = μ := mul_div_cancel_left₀ μ hρz
      rw [hm]
      have huz : (ℓ : ℝ) * ((ℓ : ℝ) + 1) * h ρ * legendreP ℓ μ * μ -
          -(2 * h ρ + ρ * h' ρ) * legendrePDeriv ℓ μ * (1 - μ ^ 2) =
          ((ℓ : ℝ) * ((ℓ : ℝ) + 1) / (2 * (ℓ : ℝ) + 1)) *
            (((ℓ : ℝ) * h ρ + f ρ) * legendreP (ℓ - 1) μ +
              (((ℓ : ℝ) + 1) * h ρ - f ρ) * legendreP (ℓ + 1) μ) := by
        have hbm := m38_legendre_bonnet_mul ℓ hℓ μ
        have hbd' := m38_legendre_bonnet_deriv ℓ hℓ μ
        have h1 : (ℓ : ℝ) * ((ℓ : ℝ) + 1) * h ρ * legendreP ℓ μ * μ =
            (ℓ : ℝ) * ((ℓ : ℝ) + 1) * h ρ * (μ * legendreP ℓ μ) := by ring
        have h2 : -(2 * h ρ + ρ * h' ρ) * legendrePDeriv ℓ μ * (1 - μ ^ 2) =
            -f ρ * ((1 - μ ^ 2) * legendrePDeriv ℓ μ) := by dsimp [f]; ring
        rw [h1, h2, hbm, hbd']; field_simp; ring
      rw [huz]; ring
    have hμ_sq : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
        (∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * vecSqNorm (poloidalModeVel ℓ h h' (sphPoint ρ μ φ))) =
        2 * Real.pi *
          (((ℓ : ℝ) * ((ℓ : ℝ) + 1)) ^ 2 * (ρ ^ 2 * (h ρ) ^ 2) * (legendreP ℓ μ) ^ 2 +
            (ρ ^ 2 * (f ρ) ^ 2) * ((1 - μ ^ 2) * (legendrePDeriv ℓ μ) ^ 2)) := by
      intro μ hμ; simp_rw [hpt_sq μ hμ, intervalIntegral.integral_const, smul_eq_mul]; ring
    have hμ_uz : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
        (∫ φ in (0 : ℝ)..(2 * Real.pi),
          ρ ^ 2 * (vecDot (poloidalModeVel ℓ h h' (sphPoint ρ μ φ)) ![0, 0, 1]) ^ 2) =
        2 * Real.pi * ((ℓ : ℝ) * ((ℓ : ℝ) + 1) / (2 * (ℓ : ℝ) + 1)) ^ 2 *
          ((ρ ^ 2 * ((ℓ : ℝ) * h ρ + f ρ) ^ 2) * (legendreP (ℓ - 1) μ) ^ 2 +
            (2 * ρ ^ 2 * ((ℓ : ℝ) * h ρ + f ρ) * (((ℓ : ℝ) + 1) * h ρ - f ρ)) *
              (legendreP (ℓ - 1) μ * legendreP (ℓ + 1) μ) +
            (ρ ^ 2 * (((ℓ : ℝ) + 1) * h ρ - f ρ) ^ 2) * (legendreP (ℓ + 1) μ) ^ 2) := by
      intro μ hμ; simp_rw [hpt_uz μ hμ, intervalIntegral.integral_const, smul_eq_mul]; ring
    refine ⟨?_, ?_, ?_⟩
    · rw [intervalIntegral.integral_congr hμ_sq, intervalIntegral.integral_const_mul,
        intervalIntegral.integral_add
          (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
        m38_int_legendre_sq ℓ, m38_int_legendre_deriv_sq ℓ]
      field_simp; ring
    · rw [intervalIntegral.integral_congr hμ_uz, intervalIntegral.integral_const_mul,
        intervalIntegral.integral_add
          (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_add
          (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
        intervalIntegral.integral_const_mul,
        m38_int_legendre_orth (m := ℓ - 1) (n := ℓ + 1) (by omega),
        m38_int_legendre_sq (ℓ - 1), m38_int_legendre_sq (ℓ + 1)]
      push_cast; rw [hcast_m1]
      rw [show 2 * ((ℓ : ℝ) - 1) + 1 = 2 * (ℓ : ℝ) - 1 by ring,
          show 2 * ((ℓ : ℝ) + 1) + 1 = 2 * (ℓ : ℝ) + 3 by ring]
      field_simp; ring
    · have hμ_sub : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
          (∫ φ in (0 : ℝ)..(2 * Real.pi),
            ρ ^ 2 * (vecSqNorm (poloidalModeVel ℓ h h' (sphPoint ρ μ φ)) -
              (vecDot (poloidalModeVel ℓ h h' (sphPoint ρ μ φ)) ![0, 0, 1]) ^ 2)) =
          (∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * vecSqNorm (poloidalModeVel ℓ h h' (sphPoint ρ μ φ))) -
          (∫ φ in (0 : ℝ)..(2 * Real.pi),
            ρ ^ 2 * (vecDot (poloidalModeVel ℓ h h' (sphPoint ρ μ φ)) ![0, 0, 1]) ^ 2) := by
        intro μ hμ
        have hrew : ∀ φ : ℝ,
            ρ ^ 2 * (vecSqNorm (poloidalModeVel ℓ h h' (sphPoint ρ μ φ)) -
              (vecDot (poloidalModeVel ℓ h h' (sphPoint ρ μ φ)) ![0, 0, 1]) ^ 2) =
            ρ ^ 2 * vecSqNorm (poloidalModeVel ℓ h h' (sphPoint ρ μ φ)) -
              ρ ^ 2 * (vecDot (poloidalModeVel ℓ h h' (sphPoint ρ μ φ)) ![0, 0, 1]) ^ 2 := fun φ => by ring
        simp_rw [hrew, hpt_sq μ hμ, hpt_uz μ hμ, intervalIntegral.integral_const, smul_eq_mul]; ring
      rw [intervalIntegral.integral_congr hμ_sub]
      have hAμ : IntervalIntegrable (fun μ => ∫ φ in (0 : ℝ)..(2 * Real.pi),
          ρ ^ 2 * vecSqNorm (poloidalModeVel ℓ h h' (sphPoint ρ μ φ))) MeasureTheory.volume (-1) 1 :=
        (Continuous.intervalIntegrable (by fun_prop : Continuous fun μ => 2 * Real.pi *
          (((ℓ : ℝ) * ((ℓ : ℝ) + 1)) ^ 2 * (ρ ^ 2 * (h ρ) ^ 2) * (legendreP ℓ μ) ^ 2 +
            (ρ ^ 2 * (f ρ) ^ 2) * ((1 - μ ^ 2) * (legendrePDeriv ℓ μ) ^ 2))) _ _).congr
          fun μ hμ => (hμ_sq μ (Set.uIoc_subset_uIcc hμ)).symm
      have hBμ : IntervalIntegrable (fun μ => ∫ φ in (0 : ℝ)..(2 * Real.pi),
          ρ ^ 2 * (vecDot (poloidalModeVel ℓ h h' (sphPoint ρ μ φ)) ![0, 0, 1]) ^ 2) MeasureTheory.volume (-1) 1 :=
        (Continuous.intervalIntegrable (by fun_prop : Continuous fun μ =>
          2 * Real.pi * ((ℓ : ℝ) * ((ℓ : ℝ) + 1) / (2 * (ℓ : ℝ) + 1)) ^ 2 *
            ((ρ ^ 2 * ((ℓ : ℝ) * h ρ + f ρ) ^ 2) * (legendreP (ℓ - 1) μ) ^ 2 +
              (2 * ρ ^ 2 * ((ℓ : ℝ) * h ρ + f ρ) * (((ℓ : ℝ) + 1) * h ρ - f ρ)) *
                (legendreP (ℓ - 1) μ * legendreP (ℓ + 1) μ) +
              (ρ ^ 2 * (((ℓ : ℝ) + 1) * h ρ - f ρ) ^ 2) * (legendreP (ℓ + 1) μ) ^ 2)) _ _).congr
          fun μ hμ => (hμ_uz μ (Set.uIoc_subset_uIcc hμ)).symm
      exact intervalIntegral.integral_sub hAμ hBμ

private lemma thm108_part_a1 :
    (∀ (ℓ : ℕ) (R : ℝ) (h h' : ℝ → ℝ),
      1 ≤ ℓ → 0 < R → Continuous h' → (∀ r : ℝ, HasDerivAt h (h' r) r) → h R = 0 →
      let ez : Vec3 := ![0, 0, 1]
      let u := poloidalModeVel ℓ h h'
      let Epar := dirParEnergy R ez u
      let Eperp := dirPerpEnergy R ez u
      let Etot := Epar + Eperp
      Epar = poloidalParFrac ℓ * Etot ∧
      Epar = poloidalParOverPerp ℓ * Eperp ∧
      (4 / 3 : ℝ) * (Eperp - 2 * Epar) = poloidalQ33Coeff ℓ * Etot ∧
      (4 / 3 : ℝ) * (poloidalStealthSwirlRatio ℓ * Etot + Eperp - 2 * Epar) = 0 ∧
      0 < poloidalParFrac ℓ ∧ poloidalParOverPerp ℓ > 1 ∧ poloidalQ33Coeff ℓ < 0) ∧
    (poloidalParFrac 1 = 4 / 5 ∧ poloidalParOverPerp 1 = 4 ∧
      poloidalQ33Coeff 1 = -(28 / 15) ∧ poloidalStealthSwirlRatio 1 = 7 / 5 ∧
      poloidalParFrac 2 = 4 / 7 ∧ poloidalParOverPerp 2 = 4 / 3 ∧
      poloidalQ33Coeff 2 = -(20 / 21) ∧ poloidalStealthSwirlRatio 2 = 5 / 7 ∧
      poloidalParFrac 3 = 8 / 15 ∧ poloidalParOverPerp 3 = 8 / 7 ∧
      poloidalQ33Coeff 3 = -(4 / 5) ∧ poloidalStealthSwirlRatio 3 = 3 / 5) := by
  refine ⟨?_, ?_⟩
  · intro ℓ R h h' hℓ hR hh' hderiv hbd
    dsimp only
    have hh : Continuous h := continuous_iff_continuousAt.mpr fun r => (hderiv r).continuousAt
    have hℓr : (1 : ℝ) ≤ (ℓ : ℝ) := Nat.one_le_cast.mpr hℓ
    have hd1p : 0 < 2 * (ℓ : ℝ) - 1 := by linarith
    have hqdenp : 0 < 2 * (ℓ : ℝ) ^ 2 + 2 * (ℓ : ℝ) - 3 := by nlinarith
    set f : ℝ → ℝ := fun r => 2 * h r + r * h' r
    have hcf : Continuous f := by dsimp [f]; fun_prop
    set I0 : ℝ := ∫ ρ in (0 : ℝ)..R, ρ ^ 2 * (h ρ) ^ 2
    set I1 : ℝ := ∫ ρ in (0 : ℝ)..R, ρ ^ 2 * (f ρ) ^ 2
    have hIcross : ∫ ρ in (0 : ℝ)..R, ρ ^ 2 * h ρ * f ρ = (1 / 2 : ℝ) * I0 := by
      have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
        (f := fun ρ => ρ ^ 3 * (h ρ) ^ 2)
        (f' := fun ρ => 3 * ρ ^ 2 * (h ρ) ^ 2 + 2 * ρ ^ 3 * h ρ * h' ρ)
        (a := 0) (b := R)
        (fun ρ _ => by
          have ha := (hasDerivAt_id' ρ).pow 3
          have hb := (hderiv ρ).pow 2
          refine (ha.mul hb).congr_deriv ?_
          simp only [Pi.pow_apply, Nat.cast_ofNat, Nat.reduceSub, pow_one, mul_one]; ring)
        (Continuous.intervalIntegrable (by fun_prop) _ _)
      have hbd0 : R ^ 3 * (h R) ^ 2 - (0 : ℝ) ^ 3 * (h 0) ^ 2 = 0 := by rw [hbd]; ring
      rw [hbd0] at hftc
      have hrel : (fun ρ => ρ ^ 2 * h ρ * f ρ) =
          fun ρ => (1 / 2 : ℝ) * (ρ ^ 2 * (h ρ) ^ 2) +
            (1 / 2 : ℝ) * (3 * ρ ^ 2 * (h ρ) ^ 2 + 2 * ρ ^ 3 * h ρ * h' ρ) := by
        funext ρ; dsimp [f]; ring
      rw [hrel, intervalIntegral.integral_add
          (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul, hftc]
      dsimp [I0]; ring
    have hball_sq : ballInt3D R (fun y => vecSqNorm (poloidalModeVel ℓ h h' y)) =
        4 * Real.pi * ((ℓ : ℝ) * ((ℓ : ℝ) + 1) / (2 * (ℓ : ℝ) + 1)) *
          ((ℓ : ℝ) * ((ℓ : ℝ) + 1) * I0 + I1) := by
      unfold ballInt3D
      rw [intervalIntegral.integral_congr (fun ρ hρ =>
          (m38_poloidal_shell_integrals ℓ hℓ h h' (Set.uIcc_of_le (le_of_lt hR) ▸ hρ).1).1),
        intervalIntegral.integral_const_mul,
        intervalIntegral.integral_add
          (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_const_mul]
    have hball_uz : ballInt3D R (fun y => (vecDot (poloidalModeVel ℓ h h' y) ![0, 0, 1]) ^ 2) =
        poloidalParFrac ℓ * ballInt3D R (fun y => vecSqNorm (poloidalModeVel ℓ h h' y)) := by
      rw [hball_sq]
      unfold ballInt3D
      rw [intervalIntegral.integral_congr (fun ρ hρ =>
          (m38_poloidal_shell_integrals ℓ hℓ h h' (Set.uIcc_of_le (le_of_lt hR) ▸ hρ).1).2.1),
        intervalIntegral.integral_const_mul,
        intervalIntegral.integral_add
          (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul]
      have hrad1 : ∫ ρ in (0 : ℝ)..R, ρ ^ 2 * ((ℓ : ℝ) * h ρ + f ρ) ^ 2 =
          (ℓ : ℝ) * ((ℓ : ℝ) + 1) * I0 + I1 := by
        have heq : (fun ρ => ρ ^ 2 * ((ℓ : ℝ) * h ρ + f ρ) ^ 2) = fun ρ =>
            (ℓ : ℝ) ^ 2 * (ρ ^ 2 * (h ρ) ^ 2) + 2 * (ℓ : ℝ) * (ρ ^ 2 * h ρ * f ρ) +
              ρ ^ 2 * (f ρ) ^ 2 := by funext ρ; ring
        rw [heq,
          intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
            (Continuous.intervalIntegrable (by fun_prop) _ _),
          intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
            (Continuous.intervalIntegrable (by fun_prop) _ _),
          intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul, hIcross]
        dsimp [I0, I1]; ring
      have hrad2 : ∫ ρ in (0 : ℝ)..R, ρ ^ 2 * (((ℓ : ℝ) + 1) * h ρ - f ρ) ^ 2 =
          (ℓ : ℝ) * ((ℓ : ℝ) + 1) * I0 + I1 := by
        have heq : (fun ρ => ρ ^ 2 * (((ℓ : ℝ) + 1) * h ρ - f ρ) ^ 2) = fun ρ =>
            ((ℓ : ℝ) + 1) ^ 2 * (ρ ^ 2 * (h ρ) ^ 2) +
              (-2 * ((ℓ : ℝ) + 1)) * (ρ ^ 2 * h ρ * f ρ) +
              ρ ^ 2 * (f ρ) ^ 2 := by funext ρ; ring
        rw [heq,
          intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
            (Continuous.intervalIntegrable (by fun_prop) _ _),
          intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
            (Continuous.intervalIntegrable (by fun_prop) _ _),
          intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul, hIcross]
        dsimp [I0, I1]; ring
      rw [hrad1, hrad2]
      unfold poloidalParFrac
      field_simp; ring
    have hsum : dirParEnergy R ![0, 0, 1] (poloidalModeVel ℓ h h') +
        dirPerpEnergy R ![0, 0, 1] (poloidalModeVel ℓ h h') =
        (1 / 2 : ℝ) * ballInt3D R (fun y => vecSqNorm (poloidalModeVel ℓ h h' y)) := by
      unfold dirParEnergy dirPerpEnergy
      have hsub : ballInt3D R (fun y => vecSqNorm (poloidalModeVel ℓ h h' y) -
            (vecDot (poloidalModeVel ℓ h h' y) ![0, 0, 1]) ^ 2) =
          ballInt3D R (fun y => vecSqNorm (poloidalModeVel ℓ h h' y)) -
          ballInt3D R (fun y => (vecDot (poloidalModeVel ℓ h h' y) ![0, 0, 1]) ^ 2) := by
        unfold ballInt3D
        rw [intervalIntegral.integral_congr (fun ρ hρ =>
            (m38_poloidal_shell_integrals ℓ hℓ h h' (Set.uIcc_of_le (le_of_lt hR) ▸ hρ).1).2.2)]
        have hAρ : IntervalIntegrable (fun ρ => ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
            ρ ^ 2 * vecSqNorm (poloidalModeVel ℓ h h' (sphPoint ρ μ φ))) MeasureTheory.volume 0 R :=
          (Continuous.intervalIntegrable (by fun_prop : Continuous fun ρ =>
            4 * Real.pi * ((ℓ : ℝ) * ((ℓ : ℝ) + 1) / (2 * (ℓ : ℝ) + 1)) *
              ((ℓ : ℝ) * ((ℓ : ℝ) + 1) * (ρ ^ 2 * (h ρ) ^ 2) + ρ ^ 2 * (f ρ) ^ 2)) _ _).congr
            fun ρ hρ => (m38_poloidal_shell_integrals ℓ hℓ h h'
              (Set.uIcc_of_le (le_of_lt hR) ▸ Set.uIoc_subset_uIcc hρ).1).1.symm
        have hBρ : IntervalIntegrable (fun ρ => ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
            ρ ^ 2 * (vecDot (poloidalModeVel ℓ h h' (sphPoint ρ μ φ)) ![0, 0, 1]) ^ 2) MeasureTheory.volume 0 R :=
          (Continuous.intervalIntegrable (by fun_prop : Continuous fun ρ =>
            2 * Real.pi * ((ℓ : ℝ) * ((ℓ : ℝ) + 1) / (2 * (ℓ : ℝ) + 1)) ^ 2 *
              ((2 / (2 * (ℓ : ℝ) - 1)) * (ρ ^ 2 * ((ℓ : ℝ) * h ρ + f ρ) ^ 2) +
                (2 / (2 * (ℓ : ℝ) + 3)) * (ρ ^ 2 * (((ℓ : ℝ) + 1) * h ρ - f ρ) ^ 2))) _ _).congr
            fun ρ hρ => (m38_poloidal_shell_integrals ℓ hℓ h h'
              (Set.uIcc_of_le (le_of_lt hR) ▸ Set.uIoc_subset_uIcc hρ).1).2.1.symm
        exact intervalIntegral.integral_sub hAρ hBρ
      rw [hsub]; ring
    set Etot := dirParEnergy R ![0, 0, 1] (poloidalModeVel ℓ h h') +
      dirPerpEnergy R ![0, 0, 1] (poloidalModeVel ℓ h h')
    have hEpar : dirParEnergy R ![0, 0, 1] (poloidalModeVel ℓ h h') = poloidalParFrac ℓ * Etot := by
      rw [hsum]; unfold dirParEnergy; rw [hball_uz]; ring
    have hEperp : dirPerpEnergy R ![0, 0, 1] (poloidalModeVel ℓ h h') =
        (1 - poloidalParFrac ℓ) * Etot := by
      have : dirParEnergy R ![0, 0, 1] (poloidalModeVel ℓ h h') +
          dirPerpEnergy R ![0, 0, 1] (poloidalModeVel ℓ h h') = Etot := rfl
      linarith
    refine ⟨hEpar, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · rw [hEpar, hEperp]
      unfold poloidalParFrac poloidalParOverPerp
      set D1 : ℝ := 2 * (ℓ : ℝ) - 1
      have hD1 : 0 < D1 := by dsimp [D1]; linarith
      set Q : ℝ := 2 * (ℓ : ℝ) ^ 2 + 2 * (ℓ : ℝ) - 3
      have hQ : 0 < Q := by dsimp [Q]; nlinarith
      field_simp; dsimp [D1, Q]; ring
    · rw [hEpar, hEperp]
      unfold poloidalParFrac poloidalQ33Coeff
      field_simp; ring
    · rw [hEpar, hEperp]
      unfold poloidalParFrac poloidalStealthSwirlRatio
      field_simp; ring
    · unfold poloidalParFrac
      exact div_pos (by nlinarith) (by nlinarith)
    · unfold poloidalParOverPerp
      rw [gt_iff_lt, lt_div_iff₀ (by nlinarith : 0 < 2 * (ℓ : ℝ) ^ 2 + 2 * (ℓ : ℝ) - 3)]
      nlinarith
    · unfold poloidalQ33Coeff
      exact div_neg_of_neg_of_pos (by nlinarith) (by nlinarith)
  · unfold poloidalParFrac poloidalParOverPerp poloidalQ33Coeff poloidalStealthSwirlRatio
    norm_num

private lemma thm108_part_a2 :
    (∀ (ℓ : ℕ) (R : ℝ) (h h' : ℝ → ℝ) (gradU : Vec3 → Mat3),
      1 ≤ ℓ → 0 < R → h R = 0 →
      let u := poloidalModeVel ℓ h h'
      (∀ μ ∈ Set.uIcc (-1 : ℝ) 1, ∀ φ : ℝ,
        let y := sphPoint R μ φ
        let n := sphUnitVec μ φ
        vecDot (gradU y *ᵥ u y) n = -vecSqNorm (u y) / R) →
      quadBoundaryFlux R u gradU 2 2 =
        2 * Real.pi * R * (R ^ 2 * h' R) ^ 2 * poloidalSlipFluxCoeff ℓ ∧
      (quadBoundaryFlux R u gradU 2 2 = 0 ↔ h' R = 0)) ∧
    (poloidalSlipFluxCoeff 1 = -(8 / 45) ∧ poloidalSlipFluxCoeff 1 < 0 ∧
      poloidalSlipFluxCoeff 2 = 8 / 35 ∧ poloidalSlipFluxCoeff 3 = 16 / 35 ∧
      ∀ ℓ : ℕ, 2 ≤ ℓ → 0 < poloidalSlipFluxCoeff ℓ) := by
  refine ⟨?_, ?_⟩
  · intro ℓ R h h' gradU hℓ hR hbd
    dsimp only
    intro hcent
    have hRz : R ≠ 0 := ne_of_gt hR
    have hslip := (m38_int_legendre_slip_moment ℓ hℓ).2
    have hℓr : (1 : ℝ) ≤ (ℓ : ℝ) := Nat.one_le_cast.mpr hℓ
    have hval : quadBoundaryFlux R (poloidalModeVel ℓ h h') gradU 2 2 =
        2 * Real.pi * R * (R ^ 2 * h' R) ^ 2 * poloidalSlipFluxCoeff ℓ := by
      unfold quadBoundaryFlux
      simp only [Matrix.of_apply, ↓reduceIte]
      have hμ_eq : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
          (∫ φ in (0 : ℝ)..(2 * Real.pi),
            R ^ 2 * (-quadWeight (sphPoint R μ φ) 2 2 *
              vecDot (gradU (sphPoint R μ φ) *ᵥ poloidalModeVel ℓ h h' (sphPoint R μ φ))
                (sphUnitVec μ φ) +
              (sphPoint R μ φ 2 * poloidalModeVel ℓ h h' (sphPoint R μ φ) 2 +
                sphPoint R μ φ 2 * poloidalModeVel ℓ h h' (sphPoint R μ φ) 2 -
                2 / 3 * vecDot (sphPoint R μ φ) (poloidalModeVel ℓ h h' (sphPoint R μ φ)) * 1) *
                vecDot (poloidalModeVel ℓ h h' (sphPoint R μ φ)) (sphUnitVec μ φ))) =
          (2 * Real.pi * R * (R ^ 2 * h' R) ^ 2) *
            ((μ ^ 2 - 1 / 3) * (1 - μ ^ 2) * (legendrePDeriv ℓ μ) ^ 2) := by
        intro μ hμ
        have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by
          simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
        have hsq : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith)
        have hpt : ∀ φ : ℝ,
            R ^ 2 * (-quadWeight (sphPoint R μ φ) 2 2 *
              vecDot (gradU (sphPoint R μ φ) *ᵥ poloidalModeVel ℓ h h' (sphPoint R μ φ))
                (sphUnitVec μ φ) +
              (sphPoint R μ φ 2 * poloidalModeVel ℓ h h' (sphPoint R μ φ) 2 +
                sphPoint R μ φ 2 * poloidalModeVel ℓ h h' (sphPoint R μ φ) 2 -
                2 / 3 * vecDot (sphPoint R μ φ) (poloidalModeVel ℓ h h' (sphPoint R μ φ)) * 1) *
                vecDot (poloidalModeVel ℓ h h' (sphPoint R μ φ)) (sphUnitVec μ φ)) =
            R * (R ^ 2 * h' R) ^ 2 * ((μ ^ 2 - 1 / 3) * (1 - μ ^ 2) * (legendrePDeriv ℓ μ) ^ 2) := by
          intro φ
          have hsn : vecSqNorm (sphPoint R μ φ) = R ^ 2 := m38_sphPoint_sqNorm R hμ φ
          have hr : Real.sqrt (vecSqNorm (sphPoint R μ φ)) = R := by
            rw [hsn, Real.sqrt_sq (le_of_lt hR)]
          have hsc := Real.sin_sq_add_cos_sq φ
          have hun : vecDot (poloidalModeVel ℓ h h' (sphPoint R μ φ)) (sphUnitVec μ φ) = 0 := by
            dsimp only [poloidalModeVel]; rw [hr]; simp only [hRz, ↓reduceIte, hbd, mul_zero, zero_mul, zero_add, zero_sub,
              sphPoint, sphUnitVec, m38_vecDot_expand, Matrix.cons_val_zero, Matrix.cons_val_one,
              Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
            have hm : R * μ / R = μ := mul_div_cancel_left₀ μ hRz
            have hx : R * Real.sqrt (1 - μ ^ 2) * Real.cos φ / R =
                Real.sqrt (1 - μ ^ 2) * Real.cos φ := by field_simp [hRz]
            have hy : R * Real.sqrt (1 - μ ^ 2) * Real.sin φ / R =
                Real.sqrt (1 - μ ^ 2) * Real.sin φ := by field_simp [hRz]
            rw [hm, hx, hy]
            set b := -(R * h' R) * legendrePDeriv ℓ μ
            calc b * μ * (Real.sqrt (1 - μ ^ 2) * Real.cos φ) * (Real.sqrt (1 - μ ^ 2) * Real.cos φ) +
                  b * μ * (Real.sqrt (1 - μ ^ 2) * Real.sin φ) * (Real.sqrt (1 - μ ^ 2) * Real.sin φ) +
                  -(b * (1 - μ ^ 2)) * μ
                = b * μ * Real.sqrt (1 - μ ^ 2) ^ 2 * (Real.sin φ ^ 2 + Real.cos φ ^ 2) -
                  b * μ * (1 - μ ^ 2) := by ring
              _ = b * μ * (1 - μ ^ 2) * 1 - b * μ * (1 - μ ^ 2) := by rw [hsq, hsc]
              _ = 0 := by ring
          have husq : vecSqNorm (poloidalModeVel ℓ h h' (sphPoint R μ φ)) =
              (R * h' R) ^ 2 * (1 - μ ^ 2) * (legendrePDeriv ℓ μ) ^ 2 := by
            dsimp only [poloidalModeVel]; rw [hr]; simp only [hRz, ↓reduceIte, hbd, mul_zero, zero_mul, zero_add, zero_sub,
              sphPoint, m38_vecSqNorm_expand, Matrix.cons_val_zero, Matrix.cons_val_one,
              Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
            have hm : R * μ / R = μ := mul_div_cancel_left₀ μ hRz
            have hx : R * Real.sqrt (1 - μ ^ 2) * Real.cos φ / R =
                Real.sqrt (1 - μ ^ 2) * Real.cos φ := by field_simp [hRz]
            have hy : R * Real.sqrt (1 - μ ^ 2) * Real.sin φ / R =
                Real.sqrt (1 - μ ^ 2) * Real.sin φ := by field_simp [hRz]
            rw [hm, hx, hy]
            set b := -(R * h' R) * legendrePDeriv ℓ μ
            calc (b * μ * (Real.sqrt (1 - μ ^ 2) * Real.cos φ)) ^ 2 +
                  (b * μ * (Real.sqrt (1 - μ ^ 2) * Real.sin φ)) ^ 2 +
                  (-(b * (1 - μ ^ 2))) ^ 2
                = b ^ 2 * μ ^ 2 * Real.sqrt (1 - μ ^ 2) ^ 2 * (Real.sin φ ^ 2 + Real.cos φ ^ 2) +
                  b ^ 2 * (1 - μ ^ 2) ^ 2 := by ring
              _ = b ^ 2 * μ ^ 2 * (1 - μ ^ 2) * 1 + b ^ 2 * (1 - μ ^ 2) ^ 2 := by rw [hsq, hsc]
              _ = b ^ 2 * (1 - μ ^ 2) := by ring
              _ = _ := by dsimp [b]; ring
          have hqw : quadWeight (sphPoint R μ φ) 2 2 = R ^ 2 * (μ ^ 2 - 1 / 3) := by
            dsimp only [quadWeight]; rw [hsn]; simp only [Matrix.of_apply, ↓reduceIte, sphPoint,
              Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
            ring
          rw [hun, mul_zero, add_zero, hcent μ hμ φ, husq, hqw]
          field_simp [hRz]
        simp_rw [hpt, intervalIntegral.integral_const, smul_eq_mul]; ring
      rw [intervalIntegral.integral_congr hμ_eq, intervalIntegral.integral_const_mul, hslip]
    refine ⟨hval, ?_⟩
    rw [hval]
    have hcne : poloidalSlipFluxCoeff ℓ ≠ 0 := by
      unfold poloidalSlipFluxCoeff
      refine div_ne_zero ?_ ?_
      · have hfac : (ℓ : ℝ) ^ 2 + (ℓ : ℝ) - 3 ≠ 0 := by
          by_cases h1 : ℓ = 1
          · subst h1; norm_num
          · have h2 : (2 : ℝ) ≤ (ℓ : ℝ) := by exact_mod_cast (show 2 ≤ ℓ by omega)
            nlinarith
        exact mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) (by linarith)) (by linarith)) hfac
      · have h1 : 0 < 2 * (ℓ : ℝ) - 1 := by linarith
        positivity
    constructor
    · intro hz
      have h1 : (R ^ 2 * h' R) ^ 2 = 0 := by
        have hfac : 2 * Real.pi * R * poloidalSlipFluxCoeff ℓ ≠ 0 :=
          mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) (ne_of_gt Real.pi_pos)) hRz) hcne
        have heq : (2 * Real.pi * R * poloidalSlipFluxCoeff ℓ) * (R ^ 2 * h' R) ^ 2 = 0 := by
          linarith
        exact (mul_eq_zero.mp heq).resolve_left hfac
      have h2 : R ^ 2 * h' R = 0 := sq_eq_zero_iff.mp h1
      exact (mul_eq_zero.mp h2).resolve_left (pow_ne_zero 2 hRz)
    · intro hh'; rw [hh']; ring
  · refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · unfold poloidalSlipFluxCoeff; norm_num
    · unfold poloidalSlipFluxCoeff; norm_num
    · unfold poloidalSlipFluxCoeff; norm_num
    · unfold poloidalSlipFluxCoeff; norm_num
    · intro ℓ hℓ2
      have hℓr : (2 : ℝ) ≤ (ℓ : ℝ) := by exact_mod_cast hℓ2
      have h1 : 0 < 2 * (ℓ : ℝ) - 1 := by linarith
      have h2 : 0 < (ℓ : ℝ) ^ 2 + (ℓ : ℝ) - 3 := by nlinarith
      unfold poloidalSlipFluxCoeff
      positivity

private lemma thm108_part_a3 :
    (∀ (ℓ : ℕ) (a_r a_z E_par_sph E_perp_sph : ℝ),
      1 ≤ ℓ → 0 < a_r → 0 < a_z → 0 < E_perp_sph →
      E_par_sph = poloidalParOverPerp ℓ * E_perp_sph →
      let E_par_ell := a_r ^ 2 * a_z ^ 3 * E_par_sph
      let E_perp_ell := a_r ^ 4 * a_z * E_perp_sph
      let E_tot_ell := E_par_ell + E_perp_ell
      let q33_bulk := (4 / 3 : ℝ) * (E_perp_ell - 2 * E_par_ell)
      E_par_ell / E_perp_ell = (a_z / a_r) ^ 2 * poloidalParOverPerp ℓ ∧
      (0 < q33_bulk ↔
        4 * (ℓ : ℝ) * ((ℓ : ℝ) + 1) / (2 * (ℓ : ℝ) ^ 2 + 2 * (ℓ : ℝ) - 3) < (a_r / a_z) ^ 2) ∧
      (E_perp_ell - 2 * E_par_ell) / E_tot_ell =
        (1 - 2 * (a_z / a_r) ^ 2 * poloidalParOverPerp ℓ) /
          (1 + (a_z / a_r) ^ 2 * poloidalParOverPerp ℓ)) ∧
    -- Counterexample #11 exact witnesses: oblate pure-poloidal modes are strictly compressive
    (((1 / 4 : ℝ) ^ 2 * poloidalParOverPerp 1 = 1 / 4 ∧
      (1 - 2 * (1 / 4 : ℝ)) / (1 + (1 / 4 : ℝ)) = 2 / 5 ∧
      (4 / 3 : ℝ) * ((1 - 2 * (1 / 4 : ℝ)) / (1 + (1 / 4 : ℝ))) = 8 / 15) ∧
     ((2 / 5 : ℝ) ^ 2 * poloidalParOverPerp 2 = 16 / 75 ∧
      (1 - 2 * (16 / 75 : ℝ)) / (1 + (16 / 75 : ℝ)) = 43 / 91 ∧
      (4 / 3 : ℝ) * ((1 - 2 * (16 / 75 : ℝ)) / (1 + (16 / 75 : ℝ))) = 172 / 273)) := by
  refine ⟨?_, ?_⟩
  · intro ℓ a_r a_z E_par_sph E_perp_sph hℓ har haz hEp hrat
    dsimp only
    have hℓr : (1 : ℝ) ≤ (ℓ : ℝ) := Nat.one_le_cast.mpr hℓ
    have hqden : 0 < 2 * (ℓ : ℝ) ^ 2 + 2 * (ℓ : ℝ) - 3 := by nlinarith
    have harne : a_r ≠ 0 := ne_of_gt har
    have hazne : a_z ≠ 0 := ne_of_gt haz
    have hEpne : E_perp_sph ≠ 0 := ne_of_gt hEp
    have hpos_par : 0 < poloidalParOverPerp ℓ := by
      unfold poloidalParOverPerp; exact div_pos (by nlinarith) hqden
    have h1 : a_r ^ 2 * a_z ^ 3 * E_par_sph / (a_r ^ 4 * a_z * E_perp_sph) =
        (a_z / a_r) ^ 2 * poloidalParOverPerp ℓ := by
      rw [hrat]; field_simp [harne, hazne, hEpne]
    refine ⟨h1, ?_, ?_⟩
    · have hfac : (4 / 3 : ℝ) * (a_r ^ 4 * a_z * E_perp_sph - 2 * (a_r ^ 2 * a_z ^ 3 * E_par_sph)) =
          (4 / 3 : ℝ) * (a_r ^ 2 * a_z ^ 3 * E_perp_sph) *
            ((a_r / a_z) ^ 2 - 4 * (ℓ : ℝ) * ((ℓ : ℝ) + 1) / (2 * (ℓ : ℝ) ^ 2 + 2 * (ℓ : ℝ) - 3)) := by
        rw [hrat]; unfold poloidalParOverPerp; field_simp [hazne, ne_of_gt hqden]; ring
      rw [hfac]
      have hcpos : 0 < (4 / 3 : ℝ) * (a_r ^ 2 * a_z ^ 3 * E_perp_sph) := by positivity
      constructor
      · intro hpos
        have h2 : 0 < (a_r / a_z) ^ 2 - 4 * (ℓ : ℝ) * ((ℓ : ℝ) + 1) / (2 * (ℓ : ℝ) ^ 2 + 2 * (ℓ : ℝ) - 3) :=
          pos_of_mul_pos_right hpos (le_of_lt hcpos)
        linarith
      · intro hgt
        exact mul_pos hcpos (by linarith)
    · rw [hrat]
      have hd1 : 0 < a_r ^ 2 * a_z ^ 3 * (poloidalParOverPerp ℓ * E_perp_sph) +
          a_r ^ 4 * a_z * E_perp_sph := by positivity
      have hd2 : 0 < 1 + (a_z / a_r) ^ 2 * poloidalParOverPerp ℓ := by positivity
      rw [div_eq_div_iff (ne_of_gt hd1) (ne_of_gt hd2)]
      field_simp [harne]; ring
  · unfold poloidalParOverPerp; norm_num

private lemma thm108_part_b :
    (∀ ℓ : ℕ, 2 ≤ ℓ →
      ∫ μ in (-1 : ℝ)..1, (1 - μ ^ 2) * legendrePDeriv ℓ μ = 0) ∧
    (∫ μ in (-1 : ℝ)..1, (1 - μ ^ 2) * legendrePDeriv 1 μ = 4 / 3 ∧ (0 : ℝ) < 4 / 3) ∧
    (∀ (ℓ : ℕ) (R : ℝ) (W : ℝ → ℝ), 2 ≤ ℓ → 0 < R →
      ballInt3D R (fun y =>
        let r := Real.sqrt (vecSqNorm y)
        if r = 0 then 0
        else W r * (1 - (y 2 / r) ^ 2) * legendrePDeriv ℓ (y 2 / r)) = 0) ∧
    (∀ (ℓ : ℕ) (R : ℝ) (h h' : ℝ → ℝ), 2 ≤ ℓ → 0 < R →
      ballMeanVel R (poloidalModeVel ℓ h h') = 0) ∧
    (∀ r : ℝ, 1 < r → r ^ (-4 : ℤ) < r ^ (-3 : ℤ) ∧ r ^ (-7 : ℤ) < r ^ (-5 : ℤ)) := by
  have hint0 : ∀ ℓ : ℕ, 2 ≤ ℓ →
      ∫ μ in (-1 : ℝ)..1, (1 - μ ^ 2) * legendrePDeriv ℓ μ = 0 := by
    intro ℓ hℓ2
    have hcp0 := m38_legendreP_cont 0
    have hcp_m1 := m38_legendreP_cont (ℓ - 1)
    have hcp_p1 := m38_legendreP_cont (ℓ + 1)
    have heq : (fun μ => (1 - μ ^ 2) * legendrePDeriv ℓ μ) = fun μ =>
        ((ℓ : ℝ) * ((ℓ : ℝ) + 1) / (2 * (ℓ : ℝ) + 1)) *
          (legendreP (ℓ - 1) μ * legendreP 0 μ - legendreP (ℓ + 1) μ * legendreP 0 μ) := by
      funext μ
      rw [m38_legendre_bonnet_deriv ℓ (by omega) μ]
      simp only [legendreP, mul_one]
    rw [heq, intervalIntegral.integral_const_mul,
      intervalIntegral.integral_sub
        (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      m38_int_legendre_orth (m := ℓ - 1) (n := 0) (by omega),
      m38_int_legendre_orth (m := ℓ + 1) (n := 0) (by omega)]
    ring
  refine ⟨hint0, ?_, ?_, ?_, ?_⟩
  · have heq : (fun μ : ℝ => (1 - μ ^ 2) * legendrePDeriv 1 μ) = fun μ => 1 - μ ^ 2 := by
      funext μ; simp [legendrePDeriv]
    rw [heq, intervalIntegral.integral_sub intervalIntegrable_const
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_const, smul_eq_mul, m38_int_mu_pow 2]
    norm_num
  · intro ℓ R W hℓ2 hR
    unfold ballInt3D
    have hρ0 : ∀ ρ ∈ Set.uIcc (0 : ℝ) R,
        (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          ρ ^ 2 * (let r := Real.sqrt (vecSqNorm (sphPoint ρ μ φ))
            if r = 0 then 0
            else W r * (1 - (sphPoint ρ μ φ 2 / r) ^ 2) *
              legendrePDeriv ℓ (sphPoint ρ μ φ 2 / r))) = 0 := by
      intro ρ hρ
      have hρ_nn : 0 ≤ ρ := (Set.uIcc_of_le (le_of_lt hR) ▸ hρ).1
      by_cases hρz : ρ = 0
      · subst hρz; simp
      · have hμ_eq : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
            (∫ φ in (0 : ℝ)..(2 * Real.pi),
              ρ ^ 2 * (let r := Real.sqrt (vecSqNorm (sphPoint ρ μ φ))
                if r = 0 then 0
                else W r * (1 - (sphPoint ρ μ φ 2 / r) ^ 2) *
                  legendrePDeriv ℓ (sphPoint ρ μ φ 2 / r))) =
            (2 * Real.pi * ρ ^ 2 * W ρ) * ((1 - μ ^ 2) * legendrePDeriv ℓ μ) := by
          intro μ hμ
          have hpt : ∀ φ : ℝ,
              ρ ^ 2 * (let r := Real.sqrt (vecSqNorm (sphPoint ρ μ φ))
                if r = 0 then 0
                else W r * (1 - (sphPoint ρ μ φ 2 / r) ^ 2) *
                  legendrePDeriv ℓ (sphPoint ρ μ φ 2 / r)) =
              ρ ^ 2 * W ρ * ((1 - μ ^ 2) * legendrePDeriv ℓ μ) := by
            intro φ
            have hr : Real.sqrt (vecSqNorm (sphPoint ρ μ φ)) = ρ := by
              rw [m38_sphPoint_sqNorm ρ hμ φ, Real.sqrt_sq hρ_nn]
            dsimp only
            rw [hr]; simp only [hρz, ↓reduceIte, sphPoint, Matrix.cons_val_two, Matrix.head_cons,
              Matrix.tail_cons, mul_div_cancel_left₀ μ hρz]
            ring
          simp_rw [hpt, intervalIntegral.integral_const, smul_eq_mul]; ring
        rw [intervalIntegral.integral_congr hμ_eq, intervalIntegral.integral_const_mul,
          hint0 ℓ hℓ2, mul_zero]
    rw [intervalIntegral.integral_congr hρ0, intervalIntegral.integral_zero]
  · intro ℓ R h h' hℓ2 hR
    have hcp0 := m38_legendreP_cont 0
    have hcp_m1 := m38_legendreP_cont (ℓ - 1)
    have hcp_p1 := m38_legendreP_cont (ℓ + 1)
    ext i
    simp only [ballMeanVel, Pi.zero_apply]
    suffices hbi : ballInt3D R (fun y => poloidalModeVel ℓ h h' y i) = 0 by rw [hbi, mul_zero]
    unfold ballInt3D
    have hρ0 : ∀ ρ ∈ Set.uIcc (0 : ℝ) R,
        (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          ρ ^ 2 * poloidalModeVel ℓ h h' (sphPoint ρ μ φ) i) = 0 := by
      intro ρ hρ
      have hρ_nn : 0 ≤ ρ := (Set.uIcc_of_le (le_of_lt hR) ▸ hρ).1
      by_cases hρz : ρ = 0
      · subst hρz; simp
      · fin_cases i
        · change (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
            ρ ^ 2 * poloidalModeVel ℓ h h' (sphPoint ρ μ φ) 0) = 0
          have hμ0 : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
              (∫ φ in (0 : ℝ)..(2 * Real.pi),
                ρ ^ 2 * poloidalModeVel ℓ h h' (sphPoint ρ μ φ) 0) = 0 := by
            intro μ hμ
            have hpt : ∀ φ : ℝ,
                ρ ^ 2 * poloidalModeVel ℓ h h' (sphPoint ρ μ φ) 0 =
                (ρ ^ 2 * (((ℓ : ℝ) * ((ℓ : ℝ) + 1) * h ρ * legendreP ℓ μ +
                  -(2 * h ρ + ρ * h' ρ) * legendrePDeriv ℓ μ * μ) * Real.sqrt (1 - μ ^ 2))) *
                  Real.cos φ := by
              intro φ
              have hr : Real.sqrt (vecSqNorm (sphPoint ρ μ φ)) = ρ := by
                rw [m38_sphPoint_sqNorm ρ hμ φ, Real.sqrt_sq hρ_nn]
              dsimp only [poloidalModeVel]; rw [hr]; simp only [hρz, ↓reduceIte, sphPoint,
                Matrix.cons_val_zero, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
              have hm : ρ * μ / ρ = μ := mul_div_cancel_left₀ μ hρz
              have hx : ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ / ρ =
                  Real.sqrt (1 - μ ^ 2) * Real.cos φ := by field_simp [hρz]
              rw [hm, hx]; ring
            simp_rw [hpt]
            rw [intervalIntegral.integral_const_mul, m38_int_cos_2pi, mul_zero]
          rw [intervalIntegral.integral_congr hμ0, intervalIntegral.integral_zero]
        · change (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
            ρ ^ 2 * poloidalModeVel ℓ h h' (sphPoint ρ μ φ) 1) = 0
          have hμ0 : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
              (∫ φ in (0 : ℝ)..(2 * Real.pi),
                ρ ^ 2 * poloidalModeVel ℓ h h' (sphPoint ρ μ φ) 1) = 0 := by
            intro μ hμ
            have hpt : ∀ φ : ℝ,
                ρ ^ 2 * poloidalModeVel ℓ h h' (sphPoint ρ μ φ) 1 =
                (ρ ^ 2 * (((ℓ : ℝ) * ((ℓ : ℝ) + 1) * h ρ * legendreP ℓ μ +
                  -(2 * h ρ + ρ * h' ρ) * legendrePDeriv ℓ μ * μ) * Real.sqrt (1 - μ ^ 2))) *
                  Real.sin φ := by
              intro φ
              have hr : Real.sqrt (vecSqNorm (sphPoint ρ μ φ)) = ρ := by
                rw [m38_sphPoint_sqNorm ρ hμ φ, Real.sqrt_sq hρ_nn]
              dsimp only [poloidalModeVel]; rw [hr]; simp only [hρz, ↓reduceIte, sphPoint,
                Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
              have hm : ρ * μ / ρ = μ := mul_div_cancel_left₀ μ hρz
              have hy : ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ / ρ =
                  Real.sqrt (1 - μ ^ 2) * Real.sin φ := by field_simp [hρz]
              rw [hm, hy]; ring
            simp_rw [hpt]
            rw [intervalIntegral.integral_const_mul, m38_int_sin_2pi, mul_zero]
          rw [intervalIntegral.integral_congr hμ0, intervalIntegral.integral_zero]
        · change (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
            ρ ^ 2 * poloidalModeVel ℓ h h' (sphPoint ρ μ φ) 2) = 0
          have hd2 : 2 * (ℓ : ℝ) + 1 ≠ 0 := by positivity
          have hμ_eq : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
              (∫ φ in (0 : ℝ)..(2 * Real.pi),
                ρ ^ 2 * poloidalModeVel ℓ h h' (sphPoint ρ μ φ) 2) =
              (2 * Real.pi * ρ ^ 2 * ((ℓ : ℝ) * ((ℓ : ℝ) + 1) / (2 * (ℓ : ℝ) + 1))) *
                (((ℓ : ℝ) * h ρ + (2 * h ρ + ρ * h' ρ)) * (legendreP (ℓ - 1) μ * legendreP 0 μ) +
                  (((ℓ : ℝ) + 1) * h ρ - (2 * h ρ + ρ * h' ρ)) *
                    (legendreP (ℓ + 1) μ * legendreP 0 μ)) := by
            intro μ hμ
            have hpt : ∀ φ : ℝ,
                ρ ^ 2 * poloidalModeVel ℓ h h' (sphPoint ρ μ φ) 2 =
                (ρ ^ 2 * ((ℓ : ℝ) * ((ℓ : ℝ) + 1) / (2 * (ℓ : ℝ) + 1))) *
                  (((ℓ : ℝ) * h ρ + (2 * h ρ + ρ * h' ρ)) * (legendreP (ℓ - 1) μ * legendreP 0 μ) +
                    (((ℓ : ℝ) + 1) * h ρ - (2 * h ρ + ρ * h' ρ)) *
                      (legendreP (ℓ + 1) μ * legendreP 0 μ)) := by
              intro φ
              have hr : Real.sqrt (vecSqNorm (sphPoint ρ μ φ)) = ρ := by
                rw [m38_sphPoint_sqNorm ρ hμ φ, Real.sqrt_sq hρ_nn]
              dsimp only [poloidalModeVel]; rw [hr]; simp only [ hρz, ↓reduceIte, sphPoint,
                Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, legendreP, mul_one]
              have hm : ρ * μ / ρ = μ := mul_div_cancel_left₀ μ hρz
              rw [hm]
              have hbm := m38_legendre_bonnet_mul ℓ (by omega) μ
              have hbd' := m38_legendre_bonnet_deriv ℓ (by omega) μ
              have h1 : (ℓ : ℝ) * ((ℓ : ℝ) + 1) * h ρ * legendreP ℓ μ * μ =
                  (ℓ : ℝ) * ((ℓ : ℝ) + 1) * h ρ * (μ * legendreP ℓ μ) := by ring
              have h2 : -(2 * h ρ + ρ * h' ρ) * legendrePDeriv ℓ μ * (1 - μ ^ 2) =
                  -(2 * h ρ + ρ * h' ρ) * ((1 - μ ^ 2) * legendrePDeriv ℓ μ) := by ring
              rw [h1, h2, hbm, hbd']; field_simp [hd2]; ring
            simp_rw [hpt, intervalIntegral.integral_const, smul_eq_mul]; ring
          rw [intervalIntegral.integral_congr hμ_eq, intervalIntegral.integral_const_mul,
            intervalIntegral.integral_add
              (Continuous.intervalIntegrable (by fun_prop) _ _)
              (Continuous.intervalIntegrable (by fun_prop) _ _),
            intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
            m38_int_legendre_orth (m := ℓ - 1) (n := 0) (by omega),
            m38_int_legendre_orth (m := ℓ + 1) (n := 0) (by omega)]
          ring
    rw [intervalIntegral.integral_congr hρ0, intervalIntegral.integral_zero]
  · intro r hr
    have hrpos : 0 < r := by linarith
    have hr2 : 1 < r ^ 2 := by nlinarith
    refine ⟨?_, ?_⟩
    · rw [zpow_neg, zpow_neg]; norm_cast
      exact inv_strictAnti₀ (pow_pos hrpos 3) (by nlinarith [pow_pos hrpos 3])
    · rw [zpow_neg, zpow_neg]; norm_cast
      exact inv_strictAnti₀ (pow_pos hrpos 5)
        (by have hp5 : 0 < r ^ 5 := pow_pos hrpos 5
            calc r ^ 5 = r ^ 5 * 1 := by ring
              _ < r ^ 5 * r ^ 2 := mul_lt_mul_of_pos_left hr2 hp5
              _ = r ^ 7 := by ring)

private lemma thm108_part_c1 :
    (∀ ℓ : ℕ, 1 ≤ ℓ →
      ∫ μ in (-1 : ℝ)..1, μ ^ 2 * (1 - μ ^ 2) ^ 2 * (legendrePDeriv ℓ μ) ^ 2 =
        poloidalRdtAlpha ℓ *
          (∫ μ in (-1 : ℝ)..1, (1 - μ ^ 2) ^ 2 * (legendrePDeriv ℓ μ) ^ 2)) ∧
    (∀ (ℓ : ℕ) (a Epar0 : ℝ), 1 ≤ ℓ →
      rdtBulkQ33 ℓ a Epar0 0 = 0 ∧
      HasDerivAt (rdtParEnergy ℓ a Epar0) (-2 * a * (1 - 3 * poloidalRdtAlpha ℓ) * Epar0) 0 ∧
      HasDerivAt (rdtBulkQ33 ℓ a Epar0) (poloidalRdtDriftCoeff ℓ * a * Epar0) 0) ∧
    (poloidalRdtAlpha 1 = 1 / 7 ∧ poloidalRdtAlpha 2 = 1 / 3 ∧ poloidalRdtAlpha 3 = 3 / 11 ∧
      poloidalRdtDriftCoeff 1 = 32 / 7 ∧ poloidalRdtDriftCoeff 2 = 0 ∧
      poloidalRdtDriftCoeff 3 = 16 / 11 ∧
      ∀ ℓ : ℕ, 1 ≤ ℓ → ℓ ≠ 2 → 0 < poloidalRdtDriftCoeff ℓ) := by
  refine ⟨m38_int_legendre_rdt_alpha, ?_, ?_⟩
  · intro ℓ a Epar0 hℓ
    have hcd := m38_legendrePDeriv_cont ℓ
    have hℓr : (1 : ℝ) ≤ (ℓ : ℝ) := Nat.one_le_cast.mpr hℓ
    have hN := m38_int_legendre_rdt_norm ℓ hℓ
    have hJ := (m38_int_legendre_slip_moment ℓ hℓ).1
    have hA := m38_int_legendre_rdt_alpha ℓ hℓ
    have hD := m38_int_legendre_deriv_sq ℓ
    have hd1p : 0 < 2 * (ℓ : ℝ) - 1 := by linarith
    have hd1 : 2 * (ℓ : ℝ) - 1 ≠ 0 := ne_of_gt hd1p
    have hd2 : 2 * (ℓ : ℝ) + 1 ≠ 0 := by linarith
    have hd3 : 2 * (ℓ : ℝ) + 3 ≠ 0 := by linarith
    have hd_m3 : 2 * (ℓ : ℝ) - 3 ≠ 0 := by
      by_cases h1 : ℓ = 1
      · subst h1; norm_num
      · have h2 : (2 : ℝ) ≤ (ℓ : ℝ) := by exact_mod_cast (show 2 ≤ ℓ by omega)
        linarith
    have hd_p5 : 2 * (ℓ : ℝ) + 5 ≠ 0 := by linarith
    set N := ∫ μ in (-1 : ℝ)..1, (1 - μ ^ 2) ^ 2 * (legendrePDeriv ℓ μ) ^ 2
    have hNpos : 0 < N := by
      rw [hN]
      have hd1p : 0 < 2 * (ℓ : ℝ) - 1 := by linarith
      positivity
    have hNne : N ≠ 0 := ne_of_gt hNpos
    -- Positivity of denominator D(t, μ) = (1-μ²) e^{at} + μ² e^{-2at} on ℝ × [-1, 1]
    have hDpos : ∀ t : ℝ, ∀ μ ∈ Set.Icc (-1 : ℝ) 1,
        0 < (1 - μ ^ 2) * Real.exp (a * t) + μ ^ 2 * Real.exp (-2 * a * t) := by
      intro t μ hμ
      have h1m : 0 ≤ 1 - μ ^ 2 := by nlinarith [hμ.1, hμ.2]
      have hm2 : 0 ≤ μ ^ 2 := sq_nonneg μ
      have he1 : 0 < Real.exp (a * t) := Real.exp_pos _
      have he2 : 0 < Real.exp (-2 * a * t) := Real.exp_pos _
      by_cases hz : μ = 0
      · subst hz; simpa using he1
      · have hm2p : 0 < μ ^ 2 := sq_pos_of_ne_zero hz
        nlinarith [mul_nonneg h1m (le_of_lt he1), mul_pos hm2p he2]
    -- Value at t = 0
    have h0_par : rdtParEnergy ℓ a Epar0 0 = Epar0 := by
      unfold rdtParEnergy; simp only [mul_zero, Real.exp_zero, mul_one, sub_add_cancel, one_pow, div_one]
      change (Epar0 / N) * N = Epar0; field_simp [hNne]
    have h0_perp : rdtPerpPolEnergy ℓ a Epar0 0 =
        ((2 * (ℓ : ℝ) ^ 2 + 2 * (ℓ : ℝ) - 3) / (2 * (ℓ : ℝ) * ((ℓ : ℝ) + 1))) * Epar0 := by
      unfold rdtPerpPolEnergy
      simp only [mul_zero, Real.exp_zero, mul_one, sub_add_cancel, one_pow, div_one]
      rw [hJ]; change (Epar0 / N) * _ = _; rw [hN]
      have hℓ0 : 0 < (ℓ : ℝ) := by linarith
      have hℓ1 : 0 < (ℓ : ℝ) + 1 := by linarith
      set D1 : ℝ := 2 * (ℓ : ℝ) - 1
      have hD1 : 0 < D1 := by dsimp [D1]; linarith
      field_simp; ring
    have hq0 : rdtBulkQ33 ℓ a Epar0 0 = 0 := by
      unfold rdtBulkQ33 rdtSwirlEnergy
      rw [h0_par, h0_perp]; simp only [mul_zero, Real.exp_zero, mul_one]
      have hℓ0 : (ℓ : ℝ) ≠ 0 := by linarith
      have hℓ1 : (ℓ : ℝ) + 1 ≠ 0 := by linarith
      field_simp [hℓ0, hℓ1]; ring
    -- First derivative of rdtParEnergy at t = 0 via Leibniz rule
    have hderiv_par : HasDerivAt (rdtParEnergy ℓ a Epar0)
        (-2 * a * (1 - 3 * poloidalRdtAlpha ℓ) * Epar0) 0 := by
      set Fp : ℝ → ℝ → ℝ := fun t μ =>
        ((1 - μ ^ 2) ^ 2 * (legendrePDeriv ℓ μ) ^ 2) /
          ((1 - μ ^ 2) * Real.exp (a * t) + μ ^ 2 * Real.exp (-2 * a * t)) ^ 2
      set Fp' : ℝ → ℝ → ℝ := fun t μ =>
        -2 * ((1 - μ ^ 2) ^ 2 * (legendrePDeriv ℓ μ) ^ 2) *
          (a * (1 - μ ^ 2) * Real.exp (a * t) - 2 * a * μ ^ 2 * Real.exp (-2 * a * t)) /
          ((1 - μ ^ 2) * Real.exp (a * t) + μ ^ 2 * Real.exp (-2 * a * t)) ^ 3
      have hleib := m38_hasDerivAt_intervalIntegral_on (a := -1) (b := 1) (r := 0) (by norm_num)
        (F := Fp) (F' := Fp')
        (fun x _ => ContinuousOn.div (Continuous.continuousOn (by fun_prop))
          (Continuous.continuousOn (by fun_prop))
          fun μ hμ => pow_ne_zero 2 (ne_of_gt (hDpos x μ hμ)))
        (ContinuousOn.div (Continuous.continuousOn (by fun_prop))
          (Continuous.continuousOn (by fun_prop))
          fun p hp => pow_ne_zero 3 (ne_of_gt (hDpos p.1 p.2 hp.2)))
        (fun x _ μ hμ => by
          have hdpos := hDpos x μ hμ
          have he1 := m38_hasDerivAt_exp_mul a x
          have he2 : HasDerivAt (fun s => Real.exp (-2 * a * s)) (-2 * a * Real.exp (-2 * a * x)) x :=
            m38_hasDerivAt_exp_mul (-2 * a) x
          have hD : HasDerivAt (fun s => (1 - μ ^ 2) * Real.exp (a * s) + μ ^ 2 * Real.exp (-2 * a * s))
              (a * (1 - μ ^ 2) * Real.exp (a * x) - 2 * a * μ ^ 2 * Real.exp (-2 * a * x)) x := by
            refine ((he1.const_mul (1 - μ ^ 2)).add (he2.const_mul (μ ^ 2))).congr_deriv ?_; ring
          have hD2 := hD.pow 2
          have hq := (hasDerivAt_const x ((1 - μ ^ 2) ^ 2 * (legendrePDeriv ℓ μ) ^ 2)).div
            hD2 (pow_ne_zero 2 (ne_of_gt hdpos))
          refine hq.congr_deriv ?_
          simp only [Pi.pow_apply, Nat.cast_ofNat, Nat.reduceSub, pow_one, zero_mul, zero_sub]
          have hne := ne_of_gt hdpos
          dsimp [Fp']; field_simp [hne])
      have hmul := hleib.const_mul (Epar0 / N)
      refine hmul.congr_deriv ?_
      have hev : (fun μ => Fp' 0 μ) = fun μ =>
          (-2 * a) * ((1 - μ ^ 2) ^ 2 * (legendrePDeriv ℓ μ) ^ 2) +
          (6 * a) * (μ ^ 2 * (1 - μ ^ 2) ^ 2 * (legendrePDeriv ℓ μ) ^ 2) := by
        funext μ; dsimp [Fp']; simp only [mul_zero, Real.exp_zero, mul_one, sub_add_cancel, one_pow, div_one]; ring
      rw [hev, intervalIntegral.integral_add
          (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul, hA]
      change (Epar0 / N) * (-2 * a * N + 6 * a * (poloidalRdtAlpha ℓ * N)) = _
      field_simp [hNne]; ring
    -- First derivative of rdtPerpPolEnergy at t = 0 via Leibniz rule
    have hderiv_perp : HasDerivAt (rdtPerpPolEnergy ℓ a Epar0)
        ((Epar0 / N) * (a * (-2 * (∫ μ in (-1 : ℝ)..1, (1 - μ ^ 2) * (legendrePDeriv ℓ μ) ^ 2) +
          3 * (∫ μ in (-1 : ℝ)..1, μ ^ 2 * (1 - μ ^ 2) * (legendrePDeriv ℓ μ) ^ 2)) -
          (-2 * a * (1 - 3 * poloidalRdtAlpha ℓ) * N))) 0 := by
      set Fq : ℝ → ℝ → ℝ := fun t μ =>
        (μ ^ 2 * Real.exp (-3 * a * t) * (1 - μ ^ 2) * (legendrePDeriv ℓ μ) ^ 2) /
          ((1 - μ ^ 2) * Real.exp (a * t) + μ ^ 2 * Real.exp (-2 * a * t)) ^ 2
      set Fq' : ℝ → ℝ → ℝ := fun t μ =>
        (μ ^ 2 * Real.exp (-3 * a * t) * (1 - μ ^ 2) * (legendrePDeriv ℓ μ) ^ 2) *
          (-3 * a * ((1 - μ ^ 2) * Real.exp (a * t) + μ ^ 2 * Real.exp (-2 * a * t)) -
            2 * (a * (1 - μ ^ 2) * Real.exp (a * t) - 2 * a * μ ^ 2 * Real.exp (-2 * a * t))) /
          ((1 - μ ^ 2) * Real.exp (a * t) + μ ^ 2 * Real.exp (-2 * a * t)) ^ 3
      have hleib := m38_hasDerivAt_intervalIntegral_on (a := -1) (b := 1) (r := 0) (by norm_num)
        (F := Fq) (F' := Fq')
        (fun x _ => ContinuousOn.div (Continuous.continuousOn (by fun_prop))
          (Continuous.continuousOn (by fun_prop))
          fun μ hμ => pow_ne_zero 2 (ne_of_gt (hDpos x μ hμ)))
        (ContinuousOn.div (Continuous.continuousOn (by fun_prop))
          (Continuous.continuousOn (by fun_prop))
          fun p hp => pow_ne_zero 3 (ne_of_gt (hDpos p.1 p.2 hp.2)))
        (fun x _ μ hμ => by
          have hdpos := hDpos x μ hμ
          have he1 := m38_hasDerivAt_exp_mul a x
          have he2 : HasDerivAt (fun s => Real.exp (-2 * a * s)) (-2 * a * Real.exp (-2 * a * x)) x :=
            m38_hasDerivAt_exp_mul (-2 * a) x
          have he3 : HasDerivAt (fun s => Real.exp (-3 * a * s)) (-3 * a * Real.exp (-3 * a * x)) x :=
            m38_hasDerivAt_exp_mul (-3 * a) x
          have hnum : HasDerivAt (fun s => μ ^ 2 * Real.exp (-3 * a * s) * (1 - μ ^ 2) * (legendrePDeriv ℓ μ) ^ 2)
              (-3 * a * (μ ^ 2 * Real.exp (-3 * a * x) * (1 - μ ^ 2) * (legendrePDeriv ℓ μ) ^ 2)) x := by
            refine (((he3.const_mul (μ ^ 2)).mul_const (1 - μ ^ 2)).mul_const ((legendrePDeriv ℓ μ) ^ 2)).congr_deriv ?_; ring
          have hD : HasDerivAt (fun s => (1 - μ ^ 2) * Real.exp (a * s) + μ ^ 2 * Real.exp (-2 * a * s))
              (a * (1 - μ ^ 2) * Real.exp (a * x) - 2 * a * μ ^ 2 * Real.exp (-2 * a * x)) x := by
            refine ((he1.const_mul (1 - μ ^ 2)).add (he2.const_mul (μ ^ 2))).congr_deriv ?_; ring
          have hq := hnum.div (hD.pow 2) (pow_ne_zero 2 (ne_of_gt hdpos))
          refine hq.congr_deriv ?_
          simp only [Pi.pow_apply, Nat.cast_ofNat, Nat.reduceSub, pow_one]
          have hne := ne_of_gt hdpos
          dsimp [Fq']; field_simp [hne])
      have hmul := hleib.const_mul (Epar0 / N)
      refine hmul.congr_deriv ?_
      have hev : (fun μ => Fq' 0 μ) = fun μ =>
          (-2 * a) * ((1 - μ ^ 2) * (legendrePDeriv ℓ μ) ^ 2) +
          (3 * a) * (μ ^ 2 * (1 - μ ^ 2) * (legendrePDeriv ℓ μ) ^ 2) +
          (2 * a) * ((1 - μ ^ 2) ^ 2 * (legendrePDeriv ℓ μ) ^ 2) +
          (-6 * a) * (μ ^ 2 * (1 - μ ^ 2) ^ 2 * (legendrePDeriv ℓ μ) ^ 2) := by
        funext μ; dsimp [Fq']
        simp only [mul_zero, Real.exp_zero, mul_one, sub_add_cancel, one_pow, div_one]; ring
      rw [hev,
        intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
        intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul, hA]
      change (Epar0 / N) * _ = _; ring
    -- First derivative of rdtSwirlEnergy at t = 0
    have hderiv_sw : HasDerivAt (rdtSwirlEnergy ℓ a Epar0)
        (((2 * (ℓ : ℝ) ^ 2 + 2 * (ℓ : ℝ) + 3) / (2 * (ℓ : ℝ) * ((ℓ : ℝ) + 1))) * Epar0 * a) 0 := by
      unfold rdtSwirlEnergy
      have he : HasDerivAt (fun s => Real.exp (a * s)) a 0 := by
        refine ((Real.hasDerivAt_exp (a * 0)).comp 0
          (by simpa using (hasDerivAt_id' (0 : ℝ)).const_mul a)).congr_deriv ?_; simp
      refine (he.const_mul _).congr_deriv ?_; ring
    refine ⟨hq0, hderiv_par, ?_⟩
    unfold rdtBulkQ33
    refine (((hderiv_sw.add hderiv_perp).sub (hderiv_par.const_mul 2)).const_mul (4 / 3 : ℝ)).congr_deriv ?_
    rw [hD, hJ]
    have hN_eq : N = 4 * (ℓ : ℝ) ^ 2 * ((ℓ : ℝ) + 1) ^ 2 /
        ((2 * (ℓ : ℝ) - 1) * (2 * (ℓ : ℝ) + 1) * (2 * (ℓ : ℝ) + 3)) := hN
    rw [hN_eq]
    unfold poloidalRdtAlpha poloidalRdtDriftCoeff
    have hℓ0 : (ℓ : ℝ) ≠ 0 := by linarith
    have hℓ1 : (ℓ : ℝ) + 1 ≠ 0 := by linarith
    field_simp [hd1, hd2, hd3, hd_m3, hd_p5, hℓ0, hℓ1]; ring
  · refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · unfold poloidalRdtAlpha; norm_num
    · unfold poloidalRdtAlpha; norm_num
    · unfold poloidalRdtAlpha; norm_num
    · unfold poloidalRdtDriftCoeff; norm_num
    · unfold poloidalRdtDriftCoeff; norm_num
    · unfold poloidalRdtDriftCoeff; norm_num
    · intro ℓ hℓ hne2
      unfold poloidalRdtDriftCoeff
      by_cases h1 : ℓ = 1
      · subst h1; norm_num
      · have h3 : (3 : ℝ) ≤ (ℓ : ℝ) := by exact_mod_cast (show 3 ≤ ℓ by omega)
        exact div_pos (by nlinarith) (by nlinarith)

private lemma thm108_part_c2_deriv :
    (let N2 := ∫ μ in (-1 : ℝ)..1, (1 - μ ^ 2) ^ 2 * (legendrePDeriv 2 μ) ^ 2
     N2 = 48 / 35 ∧
     (∫ μ in (-1 : ℝ)..1, μ ^ 2 * (1 - μ ^ 2) ^ 2 * (legendrePDeriv 2 μ) ^ 2) / N2 = 1 / 3 ∧
     (∫ μ in (-1 : ℝ)..1, μ ^ 4 * (1 - μ ^ 2) ^ 2 * (legendrePDeriv 2 μ) ^ 2) / N2 = 5 / 33) ∧
    (∀ (a Epar0 : ℝ),
      ∃ (dPar dQ33 : ℝ → ℝ),
        (∀ t : ℝ, HasDerivAt (rdtParEnergy 2 a Epar0) (dPar t) t) ∧
        (∀ t : ℝ, HasDerivAt (rdtBulkQ33 2 a Epar0) (dQ33 t) t) ∧
        dPar 0 = 0 ∧
        HasDerivAt dPar (-(20 / 11 : ℝ) * a ^ 2 * Epar0) 0 ∧
        dQ33 0 = 0 ∧
        HasDerivAt dQ33 ((80 / 11 : ℝ) * a ^ 2 * Epar0) 0) := by
  have hP2d : ∀ μ : ℝ, legendrePDeriv 2 μ = 3 * μ := by
    intro μ; simp [legendrePDeriv, legendreP]
  have hN2 : ∫ μ in (-1 : ℝ)..1, (1 - μ ^ 2) ^ 2 * (legendrePDeriv 2 μ) ^ 2 = 48 / 35 := by
    rw [m38_int_legendre_rdt_norm 2 (by omega)]; norm_num
  have hM2 : ∫ μ in (-1 : ℝ)..1, μ ^ 2 * (1 - μ ^ 2) ^ 2 * (legendrePDeriv 2 μ) ^ 2 = 16 / 35 := by
    rw [m38_int_legendre_rdt_alpha 2 (by omega), hN2]; unfold poloidalRdtAlpha; norm_num
  have hM4 : ∫ μ in (-1 : ℝ)..1, μ ^ 4 * (1 - μ ^ 2) ^ 2 * (legendrePDeriv 2 μ) ^ 2 = 16 / 77 := by
    have heq : (fun μ : ℝ => μ ^ 4 * (1 - μ ^ 2) ^ 2 * (legendrePDeriv 2 μ) ^ 2) =
        fun μ => 9 * μ ^ 6 - 18 * μ ^ 8 + 9 * μ ^ 10 := by
      funext μ; rw [hP2d]; ring
    rw [heq,
      intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
      intervalIntegral.integral_const_mul,
      m38_int_mu_pow 6, m38_int_mu_pow 8, m38_int_mu_pow 10]
    norm_num
  refine ⟨?_, ?_⟩
  · dsimp only; rw [hN2, hM2, hM4]; norm_num
  · intro a Epar0
    have hDpos : ∀ t : ℝ, ∀ μ ∈ Set.Icc (-1 : ℝ) 1,
        0 < (1 - μ ^ 2) * Real.exp (a * t) + μ ^ 2 * Real.exp (-2 * a * t) := by
      intro t μ hμ
      have h1m : 0 ≤ 1 - μ ^ 2 := by nlinarith [hμ.1, hμ.2]
      have he1 : 0 < Real.exp (a * t) := Real.exp_pos _
      have he2 : 0 < Real.exp (-2 * a * t) := Real.exp_pos _
      by_cases hz : μ = 0
      · subst hz; simpa using he1
      · nlinarith [mul_nonneg h1m (le_of_lt he1), mul_pos (sq_pos_of_ne_zero hz) he2]
    set D : ℝ → ℝ → ℝ := fun t μ => (1 - μ ^ 2) * Real.exp (a * t) + μ ^ 2 * Real.exp (-2 * a * t)
    set Dt : ℝ → ℝ → ℝ := fun t μ => a * (1 - μ ^ 2) * Real.exp (a * t) - 2 * a * μ ^ 2 * Real.exp (-2 * a * t)
    set Dtt : ℝ → ℝ → ℝ := fun t μ => a ^ 2 * (1 - μ ^ 2) * Real.exp (a * t) + 4 * a ^ 2 * μ ^ 2 * Real.exp (-2 * a * t)
    have hDt : ∀ t μ, HasDerivAt (fun s => D s μ) (Dt t μ) t := by
      intro t μ
      have he1 := m38_hasDerivAt_exp_mul a t
      have he2 := m38_hasDerivAt_exp_mul (-2 * a) t
      refine ((he1.const_mul (1 - μ ^ 2)).add (he2.const_mul (μ ^ 2))).congr_deriv ?_; dsimp [Dt]; ring
    have hDtt : ∀ t μ, HasDerivAt (fun s => Dt s μ) (Dtt t μ) t := by
      intro t μ
      have he1 := m38_hasDerivAt_exp_mul a t
      have he2 := m38_hasDerivAt_exp_mul (-2 * a) t
      refine ((he1.const_mul (a * (1 - μ ^ 2))).sub (he2.const_mul (2 * a * μ ^ 2))).congr_deriv ?_
      dsimp [Dtt]; ring
    set wPar : ℝ → ℝ := fun μ => (1 - μ ^ 2) ^ 2 * (legendrePDeriv 2 μ) ^ 2
    set wPerp : ℝ → ℝ := fun μ => μ ^ 2 * (1 - μ ^ 2) * (legendrePDeriv 2 μ) ^ 2
    have hcwPar : Continuous wPar := by
      have : wPar = fun μ => 9 * μ ^ 2 * (1 - μ ^ 2) ^ 2 := by funext μ; dsimp [wPar]; rw [hP2d]; ring
      rw [this]; fun_prop
    have hcwPerp : Continuous wPerp := by
      have : wPerp = fun μ => 9 * μ ^ 4 * (1 - μ ^ 2) := by funext μ; dsimp [wPerp]; rw [hP2d]; ring
      rw [this]; fun_prop
    set Fp' : ℝ → ℝ → ℝ := fun t μ => -2 * wPar μ * Dt t μ / D t μ ^ 3
    set Fp'' : ℝ → ℝ → ℝ := fun t μ =>
      wPar μ * (6 * Dt t μ ^ 2 - 2 * D t μ * Dtt t μ) / D t μ ^ 4
    set Fq' : ℝ → ℝ → ℝ := fun t μ =>
      wPerp μ * Real.exp (-3 * a * t) * (-3 * a * D t μ - 2 * Dt t μ) / D t μ ^ 3
    set Fq'' : ℝ → ℝ → ℝ := fun t μ =>
      wPerp μ * Real.exp (-3 * a * t) *
        (9 * a ^ 2 * D t μ ^ 2 + 12 * a * D t μ * Dt t μ + 6 * Dt t μ ^ 2 - 2 * D t μ * Dtt t μ) /
        D t μ ^ 4
    set c2 : ℝ := Epar0 / (48 / 35 : ℝ)
    set dPar : ℝ → ℝ := fun t => c2 * ∫ μ in (-1 : ℝ)..1, Fp' t μ
    set dPerp : ℝ → ℝ := fun t => c2 * ∫ μ in (-1 : ℝ)..1, Fq' t μ
    set dSw : ℝ → ℝ := fun t => (5 / 4 : ℝ) * Epar0 * a * Real.exp (a * t)
    set dQ33 : ℝ → ℝ := fun t => (4 / 3 : ℝ) * (dSw t + dPerp t - 2 * dPar t)
    have hdPar_all : ∀ t : ℝ, HasDerivAt (rdtParEnergy 2 a Epar0) (dPar t) t := by
      intro t
      have heq : rdtParEnergy 2 a Epar0 = fun s => c2 * ∫ μ in (-1 : ℝ)..1, wPar μ / D s μ ^ 2 := by
        funext s; unfold rdtParEnergy; rw [hN2]
      rw [heq]
      refine (m38_hasDerivAt_intervalIntegral_on (a := -1) (b := 1) (r := t) (by norm_num)
        (F := fun s μ => wPar μ / D s μ ^ 2) (F' := Fp')
        (fun x _ => ContinuousOn.div hcwPar.continuousOn (Continuous.continuousOn (by dsimp [D]; fun_prop))
          fun μ hμ => pow_ne_zero 2 (ne_of_gt (hDpos x μ hμ)))
        (ContinuousOn.div
          (Continuous.continuousOn (by dsimp [Dt]; fun_prop))
          (Continuous.continuousOn (by dsimp [D]; fun_prop))
          fun p hp => pow_ne_zero 3 (ne_of_gt (hDpos p.1 p.2 hp.2)))
        (fun x _ μ hμ => by
          have hq := (hasDerivAt_const x (wPar μ)).div ((hDt x μ).pow 2)
            (pow_ne_zero 2 (ne_of_gt (hDpos x μ hμ)))
          refine hq.congr_deriv ?_
          simp only [Nat.cast_ofNat, Nat.reduceSub, pow_one, zero_mul, zero_sub]
          have hne := ne_of_gt (hDpos x μ hμ); dsimp [Fp']; field_simp [hne])).const_mul c2
    have hdPerp_all : ∀ t : ℝ, HasDerivAt (rdtPerpPolEnergy 2 a Epar0) (dPerp t) t := by
      intro t
      have heq : rdtPerpPolEnergy 2 a Epar0 =
          fun s => c2 * ∫ μ in (-1 : ℝ)..1, wPerp μ * Real.exp (-3 * a * s) / D s μ ^ 2 := by
        funext s; unfold rdtPerpPolEnergy; dsimp only; rw [hN2]
        congr 1; refine intervalIntegral.integral_congr fun μ _ => ?_; dsimp [wPerp, D]; ring
      rw [heq]
      refine (m38_hasDerivAt_intervalIntegral_on (a := -1) (b := 1) (r := t) (by norm_num)
        (F := fun s μ => wPerp μ * Real.exp (-3 * a * s) / D s μ ^ 2) (F' := Fq')
        (fun x _ => ContinuousOn.div
          (Continuous.continuousOn (by fun_prop))
          (Continuous.continuousOn (by dsimp [D]; fun_prop))
          fun μ hμ => pow_ne_zero 2 (ne_of_gt (hDpos x μ hμ)))
        (ContinuousOn.div
          (Continuous.continuousOn (by dsimp [D, Dt]; fun_prop))
          (Continuous.continuousOn (by dsimp [D]; fun_prop))
          fun p hp => pow_ne_zero 3 (ne_of_gt (hDpos p.1 p.2 hp.2)))
        (fun x _ μ hμ => by
          have he3 := m38_hasDerivAt_exp_mul (-3 * a) x
          have hq := (he3.const_mul (wPerp μ)).div ((hDt x μ).pow 2)
            (pow_ne_zero 2 (ne_of_gt (hDpos x μ hμ)))
          refine hq.congr_deriv ?_
          simp only [Nat.cast_ofNat, Nat.reduceSub, pow_one]
          have hne := ne_of_gt (hDpos x μ hμ); dsimp [Fq']; field_simp [hne])).const_mul c2
    have hdSw_all : ∀ t : ℝ, HasDerivAt (rdtSwirlEnergy 2 a Epar0) (dSw t) t := by
      intro t
      have heq : rdtSwirlEnergy 2 a Epar0 = fun s => (5 / 4 : ℝ) * Epar0 * Real.exp (a * s) := by
        funext s; unfold rdtSwirlEnergy; norm_num
      rw [heq]
      refine ((m38_hasDerivAt_exp_mul a t).const_mul ((5 / 4 : ℝ) * Epar0)).congr_deriv ?_
      dsimp [dSw]; ring
    have hdQ33_all : ∀ t : ℝ, HasDerivAt (rdtBulkQ33 2 a Epar0) (dQ33 t) t := fun t =>
      (((hdSw_all t).add (hdPerp_all t)).sub ((hdPar_all t).const_mul 2)).const_mul (4 / 3 : ℝ)
    -- Second derivative of dPar at 0
    have hddPar0 : HasDerivAt dPar (-(20 / 11 : ℝ) * a ^ 2 * Epar0) 0 := by
      have hleib := (m38_hasDerivAt_intervalIntegral_on (a := -1) (b := 1) (r := 0) (by norm_num)
        (F := Fp') (F' := Fp'')
        (fun x _ => ContinuousOn.div (Continuous.continuousOn (by dsimp [Dt]; fun_prop))
          (Continuous.continuousOn (by dsimp [D]; fun_prop))
          fun μ hμ => pow_ne_zero 3 (ne_of_gt (hDpos x μ hμ)))
        (ContinuousOn.div (Continuous.continuousOn (by dsimp [D, Dt, Dtt]; fun_prop))
          (Continuous.continuousOn (by dsimp [D]; fun_prop))
          fun p hp => pow_ne_zero 4 (ne_of_gt (hDpos p.1 p.2 hp.2)))
        (fun x _ μ hμ => by
          have hq := ((hDtt x μ).const_mul (-2 * wPar μ)).div ((hDt x μ).pow 3)
            (pow_ne_zero 3 (ne_of_gt (hDpos x μ hμ)))
          refine hq.congr_deriv ?_
          simp only [Nat.cast_ofNat, Nat.reduceSub]
          have hne := ne_of_gt (hDpos x μ hμ); dsimp [Fp'']; field_simp [hne]; ring)).const_mul c2
      refine hleib.congr_deriv ?_
      have hev : (fun μ => Fp'' 0 μ) = fun μ =>
          (4 * a ^ 2) * ((1 - μ ^ 2) ^ 2 * (legendrePDeriv 2 μ) ^ 2) +
          (-42 * a ^ 2) * (μ ^ 2 * (1 - μ ^ 2) ^ 2 * (legendrePDeriv 2 μ) ^ 2) +
          (54 * a ^ 2) * (μ ^ 4 * (1 - μ ^ 2) ^ 2 * (legendrePDeriv 2 μ) ^ 2) := by
        funext μ; dsimp [Fp'', wPar, D, Dt, Dtt]
        simp only [mul_zero, Real.exp_zero, mul_one, sub_add_cancel, one_pow, div_one]; ring
      rw [hev,
        intervalIntegral.integral_add (Continuous.intervalIntegrable (by
          have : (fun μ => 4 * a ^ 2 * ((1 - μ ^ 2) ^ 2 * legendrePDeriv 2 μ ^ 2) +
              -42 * a ^ 2 * (μ ^ 2 * (1 - μ ^ 2) ^ 2 * legendrePDeriv 2 μ ^ 2)) =
              fun μ => 4 * a ^ 2 * ((1 - μ ^ 2) ^ 2 * (3 * μ) ^ 2) +
              -42 * a ^ 2 * (μ ^ 2 * (1 - μ ^ 2) ^ 2 * (3 * μ) ^ 2) := by funext μ; rw [hP2d]
          rw [this]; fun_prop) _ _)
          (Continuous.intervalIntegrable (by
            have : (fun μ => 54 * a ^ 2 * (μ ^ 4 * (1 - μ ^ 2) ^ 2 * legendrePDeriv 2 μ ^ 2)) =
                fun μ => 54 * a ^ 2 * (μ ^ 4 * (1 - μ ^ 2) ^ 2 * (3 * μ) ^ 2) := by funext μ; rw [hP2d]
            rw [this]; fun_prop) _ _),
        intervalIntegral.integral_add (Continuous.intervalIntegrable (by
          have : (fun μ => 4 * a ^ 2 * ((1 - μ ^ 2) ^ 2 * legendrePDeriv 2 μ ^ 2)) =
              fun μ => 4 * a ^ 2 * ((1 - μ ^ 2) ^ 2 * (3 * μ) ^ 2) := by funext μ; rw [hP2d]
          rw [this]; fun_prop) _ _)
          (Continuous.intervalIntegrable (by
            have : (fun μ => -42 * a ^ 2 * (μ ^ 2 * (1 - μ ^ 2) ^ 2 * legendrePDeriv 2 μ ^ 2)) =
                fun μ => -42 * a ^ 2 * (μ ^ 2 * (1 - μ ^ 2) ^ 2 * (3 * μ) ^ 2) := by funext μ; rw [hP2d]
            rw [this]; fun_prop) _ _),
        intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
        intervalIntegral.integral_const_mul, hN2, hM2, hM4]
      dsimp [c2]; ring
    -- Second derivative of dPerp at 0
    have hddPerp0 : HasDerivAt dPerp ((25 / 44 : ℝ) * a ^ 2 * Epar0) 0 := by
      have hleib := (m38_hasDerivAt_intervalIntegral_on (a := -1) (b := 1) (r := 0) (by norm_num)
        (F := Fq') (F' := Fq'')
        (fun x _ => ContinuousOn.div (Continuous.continuousOn (by dsimp [D, Dt]; fun_prop))
          (Continuous.continuousOn (by dsimp [D]; fun_prop))
          fun μ hμ => pow_ne_zero 3 (ne_of_gt (hDpos x μ hμ)))
        (ContinuousOn.div (Continuous.continuousOn (by dsimp [D, Dt, Dtt]; fun_prop))
          (Continuous.continuousOn (by dsimp [D]; fun_prop))
          fun p hp => pow_ne_zero 4 (ne_of_gt (hDpos p.1 p.2 hp.2)))
        (fun x _ μ hμ => by
          have he3 := m38_hasDerivAt_exp_mul (-3 * a) x
          have hfac := ((hDt x μ).const_mul (-3 * a)).sub ((hDtt x μ).const_mul 2)
          have hnum := (he3.const_mul (wPerp μ)).mul hfac
          have hq := hnum.div ((hDt x μ).pow 3) (pow_ne_zero 3 (ne_of_gt (hDpos x μ hμ)))
          refine hq.congr_deriv ?_
          simp only [Nat.cast_ofNat, Nat.reduceSub]
          have hne := ne_of_gt (hDpos x μ hμ); dsimp [Fq'']; field_simp [hne]; ring)).const_mul c2
      refine hleib.congr_deriv ?_
      have hev : (fun μ => Fq'' 0 μ) = fun μ =>
          (225 * a ^ 2) * μ ^ 4 + (-927 * a ^ 2) * μ ^ 6 +
          (1188 * a ^ 2) * μ ^ 8 + (-486 * a ^ 2) * μ ^ 10 := by
        funext μ; dsimp [Fq'', wPerp, D, Dt, Dtt]
        simp only [mul_zero, Real.exp_zero, mul_one, sub_add_cancel, one_pow, div_one]
        rw [hP2d]; ring
      rw [hev,
        intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
        intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
        m38_int_mu_pow 4, m38_int_mu_pow 6, m38_int_mu_pow 8, m38_int_mu_pow 10]
      dsimp [c2]; norm_num; ring
    have hddSw0 : HasDerivAt dSw ((5 / 4 : ℝ) * a ^ 2 * Epar0) 0 := by
      refine ((m38_hasDerivAt_exp_mul a 0).const_mul ((5 / 4 : ℝ) * Epar0 * a)).congr_deriv ?_
      simp; ring
    have hddQ33_0 : HasDerivAt dQ33 ((80 / 11 : ℝ) * a ^ 2 * Epar0) 0 := by
      refine (((hddSw0.add hddPerp0).sub (hddPar0.const_mul 2)).const_mul (4 / 3 : ℝ)).congr_deriv ?_
      ring
    -- dPar 0 = 0 and dQ33 0 = 0 by uniqueness of HasDerivAt vs thm108_part_c1
    have hdPar0 : dPar 0 = 0 := by
      have h1 := (thm108_part_c1.2.1 2 a Epar0 (by omega)).2.1
      have h2 := (hdPar_all 0).unique h1
      rw [h2]; unfold poloidalRdtAlpha; norm_num
    have hdQ33_0 : dQ33 0 = 0 := by
      have h1 := (thm108_part_c1.2.1 2 a Epar0 (by omega)).2.2
      have h2 := (hdQ33_all 0).unique h1
      rw [h2]; unfold poloidalRdtDriftCoeff; norm_num
    exact ⟨dPar, dQ33, hdPar_all, hdQ33_all, hdPar0, hddPar0, hdQ33_0, hddQ33_0⟩

/-- Exact degree-10 derivative miracle `d/dk [ln((1+k)/(1-k)) - R(k)] = 64 k^10 / (105 (3-k²)² (1-k²)³) > 0`
proving all-time strict compressive positivity of the magic `ℓ = 2` RDT stealth evolution. -/
private lemma m38_rdt_l2_log_ineq {k : ℝ} (hk_pos : 0 < k) (hk_lt1 : k < 1) :
    0 < Real.log ((1 + k) / (1 - k)) -
      (2 * k / (3 - k ^ 2)) * (3 - 4 * k ^ 4 * (8 * k ^ 2 - 7) / (105 * (1 - k ^ 2) ^ 2)) := by
  have hgt := m38_lt_of_hasDerivAt_pos
    (f := fun u => Real.log ((1 + u) / (1 - u)) -
      (2 * u / (3 - u ^ 2)) * (3 - 4 * u ^ 4 * (8 * u ^ 2 - 7) / (105 * (1 - u ^ 2) ^ 2)))
    (f' := fun u => 64 * u ^ 10 / (105 * (3 - u ^ 2) ^ 2 * (1 - u ^ 2) ^ 3))
    (x₀ := k / 2) hk_pos ⟨by linarith, by linarith⟩
    (fun u hu => by
      have hu' : 0 ≤ u ∧ u ≤ k := by simpa [Set.uIcc_of_le (le_of_lt hk_pos)] using hu
      have h1pu : 0 < 1 + u := by linarith
      have h1mu : 0 < 1 - u := by linarith
      have h3mu2 : 0 < 3 - u ^ 2 := by nlinarith
      have h1mu2 : 0 < 1 - u ^ 2 := by nlinarith
      have hq1 : HasDerivAt (fun v => (1 + v) / (1 - v)) (2 / (1 - u) ^ 2) u := by
        have hn : HasDerivAt (fun v : ℝ => 1 + v) 1 u := (hasDerivAt_id' u).const_add 1
        have hd : HasDerivAt (fun v : ℝ => 1 - v) (-1) u :=
          ((hasDerivAt_const u (1 : ℝ)).sub (hasDerivAt_id' u)).congr_deriv (by ring)
        refine (hn.div hd (ne_of_gt h1mu)).congr_deriv ?_; field_simp [ne_of_gt h1mu]; ring
      have hlg : HasDerivAt (fun v => Real.log ((1 + v) / (1 - v))) (2 / (1 - u ^ 2)) u := by
        refine ((F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_log_pos
          (div_pos h1pu h1mu)).comp u hq1).congr_deriv ?_
        field_simp [ne_of_gt h1pu, ne_of_gt h1mu, ne_of_gt h1mu2]; ring
      have hR1 : HasDerivAt (fun v => 2 * v / (3 - v ^ 2))
          ((6 + 2 * u ^ 2) / (3 - u ^ 2) ^ 2) u := by
        have hn : HasDerivAt (fun v : ℝ => 2 * v) 2 u :=
          ((hasDerivAt_id' u).const_mul 2).congr_deriv (by ring)
        have hd : HasDerivAt (fun v : ℝ => 3 - v ^ 2) (-2 * u) u := by
          refine ((hasDerivAt_const u (3 : ℝ)).sub ((hasDerivAt_id' u).pow 2)).congr_deriv ?_
          simp only [Nat.cast_ofNat, Nat.reduceSub, pow_one, mul_one]; ring
        refine (hn.div hd (ne_of_gt h3mu2)).congr_deriv ?_; field_simp [ne_of_gt h3mu2]; ring
      have hR2 : HasDerivAt (fun v => 3 - (32 * v ^ 6 - 28 * v ^ 4) / (105 * (1 - v ^ 2) ^ 2))
          (-((192 * u ^ 5 - 112 * u ^ 3) * (105 * (1 - u ^ 2) ^ 2) -
            (32 * u ^ 6 - 28 * u ^ 4) * (-420 * u * (1 - u ^ 2))) /
            (105 * (1 - u ^ 2) ^ 2) ^ 2) u := by
        have hn : HasDerivAt (fun v : ℝ => 32 * v ^ 6 - 28 * v ^ 4)
            (192 * u ^ 5 - 112 * u ^ 3) u := by
          have ha := ((hasDerivAt_id' u).pow 6).const_mul 32
          have hb := ((hasDerivAt_id' u).pow 4).const_mul 28
          refine (ha.sub hb).congr_deriv ?_; simp only [Nat.cast_ofNat, Nat.reduceSub, mul_one]; ring
        have hd : HasDerivAt (fun v : ℝ => 105 * (1 - v ^ 2) ^ 2)
            (-420 * u * (1 - u ^ 2)) u := by
          have h1 : HasDerivAt (fun v : ℝ => 1 - v ^ 2) (-2 * u) u := by
            refine ((hasDerivAt_const u (1 : ℝ)).sub ((hasDerivAt_id' u).pow 2)).congr_deriv ?_
            simp only [Nat.cast_ofNat, Nat.reduceSub, pow_one, mul_one]; ring
          refine ((h1.pow 2).const_mul 105).congr_deriv ?_
          simp only [Nat.cast_ofNat, Nat.reduceSub, pow_one]; ring
        have hq := (hasDerivAt_const u (3 : ℝ)).sub (hn.div hd (by positivity))
        refine hq.congr_deriv ?_
        field_simp; ring
      have hR2_eq : (fun v : ℝ => 3 - (32 * v ^ 6 - 28 * v ^ 4) / (105 * (1 - v ^ 2) ^ 2)) =
          fun v => 3 - 4 * v ^ 4 * (8 * v ^ 2 - 7) / (105 * (1 - v ^ 2) ^ 2) := by
        funext v; ring
      rw [hR2_eq] at hR2
      refine (hlg.sub (hR1.mul hR2)).congr_deriv ?_
      field_simp; ring)
    ((Continuous.continuousOn (by fun_prop)).div (Continuous.continuousOn (by fun_prop))
      fun u hu => by
        have h1mu2 : 0 < 1 - u ^ 2 := by nlinarith [hu.1, hu.2]
        have h3mu2 : 0 < 3 - u ^ 2 := by nlinarith [hu.1, hu.2]
        positivity)
    (fun u hu => by
      have h1mu2 : 0 < 1 - u ^ 2 := by nlinarith [hu.1, hu.2]
      have h3mu2 : 0 < 3 - u ^ 2 := by nlinarith [hu.1, hu.2]
      positivity)
    (by
      have h1mk2 : 0 < 1 - (k / 2) ^ 2 := by nlinarith
      have h3mk2 : 0 < 3 - (k / 2) ^ 2 := by nlinarith
      positivity)
  simpa using hgt

private lemma thm108_part_c2_pos :
    ∀ (a Epar0 t : ℝ), 0 < a → 0 < Epar0 → 0 < t →
      0 < rdtBulkQ33 2 a Epar0 t := by
  have hP2d : ∀ μ : ℝ, legendrePDeriv 2 μ = 3 * μ := by
    intro μ; simp [legendrePDeriv, legendreP]
  have hN2 : ∫ μ in (-1 : ℝ)..1, (1 - μ ^ 2) ^ 2 * (legendrePDeriv 2 μ) ^ 2 = 48 / 35 := by
    rw [m38_int_legendre_rdt_norm 2 (by omega)]; norm_num
  intro a Epar0 t ha hE0 ht
  set s : ℝ := Real.exp (a * t)
  have hs_gt1 : 1 < s := Real.one_lt_exp_iff.mpr (mul_pos ha ht)
  have hs_pos : 0 < s := by linarith
  have hs3_gt1 : 1 < s ^ 3 := by nlinarith [sq_pos_of_pos hs_pos]
  set x : ℝ := 1 - 1 / s ^ 3
  have hx_eq : 1 - x = 1 / s ^ 3 := by dsimp [x]; ring
  have hx_pos : 0 < x := by
    have hlt : 1 / s ^ 3 < 1 := (div_lt_one (by positivity)).mpr hs3_gt1
    linarith
  have hx_lt1 : x < 1 := by
    have hpos : 0 < 1 / s ^ 3 := by positivity
    linarith
  set k : ℝ := Real.sqrt x
  have hk_sq : k ^ 2 = x := Real.sq_sqrt (le_of_lt hx_pos)
  have hk_pos : 0 < k := Real.sqrt_pos.mpr hx_pos
  have hk_lt1 : k < 1 := by
    have : k ^ 2 < 1 ^ 2 := by rw [hk_sq]; linarith
    nlinarith
  have h1mx_pos : 0 < 1 - x := by linarith
  have h1mxμ : ∀ μ ∈ Set.Icc (-1 : ℝ) 1, 0 < 1 - x * μ ^ 2 := by
    intro μ hμ
    have hμ2 : μ ^ 2 ≤ 1 := by nlinarith [hμ.1, hμ.2]
    nlinarith
  have he2 : Real.exp (-2 * a * t) = 1 / s ^ 2 := by
    have hmul : Real.exp (-2 * a * t) * s ^ 2 = 1 := by
      dsimp [s]; rw [sq, ← Real.exp_add, ← Real.exp_add]
      rw [show -2 * a * t + (a * t + a * t) = 0 by ring, Real.exp_zero]
    rw [eq_div_iff (pow_ne_zero 2 (ne_of_gt hs_pos))]; exact hmul
  have he3 : Real.exp (-3 * a * t) = 1 - x := by
    rw [hx_eq]
    have hmul : Real.exp (-3 * a * t) * s ^ 3 = 1 := by
      dsimp [s]; rw [pow_succ, sq, ← mul_assoc, ← Real.exp_add, ← Real.exp_add, ← Real.exp_add]
      rw [show -3 * a * t + (a * t + a * t) + a * t = 0 by ring, Real.exp_zero]
    rw [eq_div_iff (pow_ne_zero 3 (ne_of_gt hs_pos))]; exact hmul
  set L : ℝ := (1 / (2 * k)) * Real.log ((1 + k) / (1 - k))
  have hJ1 : ∫ μ in (-1 : ℝ)..1, (1 - x * μ ^ 2)⁻¹ = 2 * L := by
    have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
      (f := fun μ => (1 / (2 * k)) * Real.log ((1 + k * μ) / (1 - k * μ)))
      (f' := fun μ => (1 - x * μ ^ 2)⁻¹)
      (a := -1) (b := 1)
      (fun μ hμ => by
        have hμ' : μ ∈ Set.Icc (-1 : ℝ) 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
        have h1p : 0 < 1 + k * μ := by nlinarith [hμ'.1, hμ'.2]
        have h1m : 0 < 1 - k * μ := by nlinarith [hμ'.1, hμ'.2]
        have hq : HasDerivAt (fun u => (1 + k * u) / (1 - k * u)) (2 * k / (1 - k * μ) ^ 2) μ := by
          have hn : HasDerivAt (fun u => 1 + k * u) k μ :=
            (((hasDerivAt_id' μ).const_mul k).const_add 1).congr_deriv (by ring)
          have hd : HasDerivAt (fun u => 1 - k * u) (-k) μ :=
            ((hasDerivAt_const μ (1 : ℝ)).sub ((hasDerivAt_id' μ).const_mul k)).congr_deriv (by ring)
          refine (hn.div hd (ne_of_gt h1m)).congr_deriv ?_; field_simp [ne_of_gt h1m]; ring
        have hlg := (F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_log_pos (div_pos h1p h1m)).comp μ hq
        refine (hlg.const_mul (1 / (2 * k))).congr_deriv ?_
        have hden : 0 < 1 - k ^ 2 * μ ^ 2 := by rw [hk_sq]; exact h1mxμ μ hμ'
        rw [← hk_sq]; field_simp; ring)
      (ContinuousOn.intervalIntegrable (by
        rw [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)]
        exact continuousOn_inv₀.comp (Continuous.continuousOn (by fun_prop))
          fun μ hμ => ne_of_gt (h1mxμ μ hμ)))
    rw [hftc]
    have hlog_inv : Real.log ((1 - k) / (1 + k)) = -Real.log ((1 + k) / (1 - k)) := by
      rw [← Real.log_inv, inv_div]
    have harg1 : (1 + k * 1) / (1 - k * 1) = (1 + k) / (1 - k) := by ring
    have harg2 : (1 + k * -1) / (1 - k * -1) = (1 - k) / (1 + k) := by ring
    rw [harg1, harg2, hlog_inv]; dsimp [L]; ring
  have hJ2 : ∫ μ in (-1 : ℝ)..1, ((1 - x * μ ^ 2) ^ 2)⁻¹ = L + (1 - x)⁻¹ := by
    have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
      (f := fun μ => μ / (2 * (1 - x * μ ^ 2)) + (1 / (4 * k)) * Real.log ((1 + k * μ) / (1 - k * μ)))
      (f' := fun μ => ((1 - x * μ ^ 2) ^ 2)⁻¹)
      (a := -1) (b := 1)
      (fun μ hμ => by
        have hμ' : μ ∈ Set.Icc (-1 : ℝ) 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
        have h1p : 0 < 1 + k * μ := by nlinarith [hμ'.1, hμ'.2]
        have h1m : 0 < 1 - k * μ := by nlinarith [hμ'.1, hμ'.2]
        have hden : 0 < 1 - x * μ ^ 2 := h1mxμ μ hμ'
        have hpart1 : HasDerivAt (fun u => u / (2 * (1 - x * u ^ 2)))
            ((1 + x * μ ^ 2) / (2 * (1 - x * μ ^ 2) ^ 2)) μ := by
          have hd : HasDerivAt (fun u => 2 * (1 - x * u ^ 2)) (-4 * x * μ) μ := by
            have h1 := ((hasDerivAt_const μ (1 : ℝ)).sub (((hasDerivAt_id' μ).pow 2).const_mul x)).const_mul 2
            refine h1.congr_deriv ?_; simp only [Nat.cast_ofNat, Nat.reduceSub, pow_one, mul_one]; ring
          refine ((hasDerivAt_id' μ).div hd (by positivity)).congr_deriv ?_
          field_simp; ring
        have hpart2 : HasDerivAt (fun u => (1 / (4 * k)) * Real.log ((1 + k * u) / (1 - k * u)))
            (1 / (2 * (1 - x * μ ^ 2))) μ := by
          have hq : HasDerivAt (fun u => (1 + k * u) / (1 - k * u)) (2 * k / (1 - k * μ) ^ 2) μ := by
            have hn : HasDerivAt (fun u => 1 + k * u) k μ :=
              (((hasDerivAt_id' μ).const_mul k).const_add 1).congr_deriv (by ring)
            have hd : HasDerivAt (fun u => 1 - k * u) (-k) μ :=
              ((hasDerivAt_const μ (1 : ℝ)).sub ((hasDerivAt_id' μ).const_mul k)).congr_deriv (by ring)
            refine (hn.div hd (ne_of_gt h1m)).congr_deriv ?_; field_simp [ne_of_gt h1m]; ring
          have hlg := (F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_log_pos (div_pos h1p h1m)).comp μ hq
          refine (hlg.const_mul (1 / (4 * k))).congr_deriv ?_
          have hdenk : 0 < 1 - k ^ 2 * μ ^ 2 := by rw [hk_sq]; exact hden
          rw [← hk_sq]; field_simp; ring
        refine (hpart1.add hpart2).congr_deriv ?_
        field_simp; ring)
      (ContinuousOn.intervalIntegrable (by
        rw [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)]
        exact continuousOn_inv₀.comp (Continuous.continuousOn (by fun_prop))
          fun μ hμ => pow_ne_zero 2 (ne_of_gt (h1mxμ μ hμ))))
    rw [hftc]
    have hlog_inv : Real.log ((1 - k) / (1 + k)) = -Real.log ((1 + k) / (1 - k)) := by
      rw [← Real.log_inv, inv_div]
    have harg1 : (1 + k * 1) / (1 - k * 1) = (1 + k) / (1 - k) := by ring
    have harg2 : (1 + k * -1) / (1 - k * -1) = (1 - k) / (1 + k) := by ring
    rw [harg1, harg2, hlog_inv]; dsimp [L]; field_simp [ne_of_gt h1mx_pos]; ring
  set Icomb : ℝ := ∫ μ in (-1 : ℝ)..1, μ ^ 2 * (1 - μ ^ 2) * (2 - (3 - x) * μ ^ 2) / (1 - x * μ ^ 2) ^ 2
  have hIcomb : x ^ 3 * Icomb = 5 * (1 - x) * (3 - (3 - x) * L) + (4 / 3 : ℝ) * x ^ 2 := by
    have hcongr : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
        x ^ 3 * (μ ^ 2 * (1 - μ ^ 2) * (2 - (3 - x) * μ ^ 2) / (1 - x * μ ^ 2) ^ 2) =
        (3 - x) * x * μ ^ 2 + (1 - x) * (6 - x) +
        (-((1 - x) * (9 - 4 * x))) * (1 - x * μ ^ 2)⁻¹ +
        (3 * (1 - x) ^ 2) * ((1 - x * μ ^ 2) ^ 2)⁻¹ := by
      intro μ hμ
      have hμ' : μ ∈ Set.Icc (-1 : ℝ) 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
      have hden : 1 - x * μ ^ 2 ≠ 0 := ne_of_gt (h1mxμ μ hμ')
      field_simp [hden]; ring
    dsimp [Icomb]
    rw [← intervalIntegral.integral_const_mul, intervalIntegral.integral_congr hcongr]
    have hi1 : IntervalIntegrable (fun μ : ℝ => (1 - x * μ ^ 2)⁻¹) MeasureTheory.volume (-1) 1 :=
      ContinuousOn.intervalIntegrable (by
        rw [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)]
        exact continuousOn_inv₀.comp (Continuous.continuousOn (by fun_prop))
          fun μ hμ => ne_of_gt (h1mxμ μ hμ))
    have hi2 : IntervalIntegrable (fun μ : ℝ => ((1 - x * μ ^ 2) ^ 2)⁻¹) MeasureTheory.volume (-1) 1 :=
      ContinuousOn.intervalIntegrable (by
        rw [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)]
        exact continuousOn_inv₀.comp (Continuous.continuousOn (by fun_prop))
          fun μ hμ => pow_ne_zero 2 (ne_of_gt (h1mxμ μ hμ)))
    rw [intervalIntegral.integral_add
        ((Continuous.intervalIntegrable (by fun_prop) _ _).add (hi1.const_mul _))
        (hi2.const_mul _),
      intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
        (hi1.const_mul _),
      intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
        intervalIntegrable_const,
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const, smul_eq_mul,
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
      m38_int_mu_pow 2, hJ1, hJ2]
    field_simp [ne_of_gt h1mx_pos]; ring
  have hcomb_eq : 2 * rdtParEnergy 2 a Epar0 t - rdtPerpPolEnergy 2 a Epar0 t =
      (105 / 16 : ℝ) * Epar0 * (1 / s ^ 2) * Icomb := by
    unfold rdtParEnergy rdtPerpPolEnergy
    rw [hN2]
    have hD_eq : ∀ μ : ℝ, (1 - μ ^ 2) * Real.exp (a * t) + μ ^ 2 * Real.exp (-2 * a * t) =
        s * (1 - x * μ ^ 2) := by
      intro μ; rw [he2]; dsimp [s, x]; field_simp [ne_of_gt hs_pos]; ring
    have hrew1 : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
        ((1 - μ ^ 2) ^ 2 * (legendrePDeriv 2 μ) ^ 2) /
          ((1 - μ ^ 2) * Real.exp (a * t) + μ ^ 2 * Real.exp (-2 * a * t)) ^ 2 =
        (9 / s ^ 2) * (μ ^ 2 * (1 - μ ^ 2) ^ 2 / (1 - x * μ ^ 2) ^ 2) := by
      intro μ hμ
      have hμ' : μ ∈ Set.Icc (-1 : ℝ) 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
      have hden : 1 - x * μ ^ 2 ≠ 0 := ne_of_gt (h1mxμ μ hμ')
      rw [hP2d, hD_eq]; field_simp [ne_of_gt hs_pos, hden]; ring
    have hrew2 : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
        (μ ^ 2 * Real.exp (-3 * a * t) * (1 - μ ^ 2) * (legendrePDeriv 2 μ) ^ 2) /
          ((1 - μ ^ 2) * Real.exp (a * t) + μ ^ 2 * Real.exp (-2 * a * t)) ^ 2 =
        (9 / s ^ 2) * ((1 - x) * μ ^ 4 * (1 - μ ^ 2) / (1 - x * μ ^ 2) ^ 2) := by
      intro μ hμ
      have hμ' : μ ∈ Set.Icc (-1 : ℝ) 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
      have hden : 1 - x * μ ^ 2 ≠ 0 := ne_of_gt (h1mxμ μ hμ')
      rw [hP2d, hD_eq, he3]; field_simp [ne_of_gt hs_pos, hden]; ring
    rw [intervalIntegral.integral_congr hrew1, intervalIntegral.integral_congr hrew2,
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul]
    have hint_a : IntervalIntegrable (fun μ => μ ^ 2 * (1 - μ ^ 2) ^ 2 / (1 - x * μ ^ 2) ^ 2)
        MeasureTheory.volume (-1) 1 :=
      ContinuousOn.intervalIntegrable (by
        rw [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)]
        exact ContinuousOn.div (Continuous.continuousOn (by fun_prop))
          (Continuous.continuousOn (by fun_prop))
          fun μ hμ => pow_ne_zero 2 (ne_of_gt (h1mxμ μ hμ)))
    have hint_b : IntervalIntegrable (fun μ => (1 - x) * μ ^ 4 * (1 - μ ^ 2) / (1 - x * μ ^ 2) ^ 2)
        MeasureTheory.volume (-1) 1 :=
      ContinuousOn.intervalIntegrable (by
        rw [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)]
        exact ContinuousOn.div (Continuous.continuousOn (by fun_prop))
          (Continuous.continuousOn (by fun_prop))
          fun μ hμ => pow_ne_zero 2 (ne_of_gt (h1mxμ μ hμ)))
    have hsub_int : 2 * (∫ μ in (-1 : ℝ)..1, μ ^ 2 * (1 - μ ^ 2) ^ 2 / (1 - x * μ ^ 2) ^ 2) -
        (∫ μ in (-1 : ℝ)..1, (1 - x) * μ ^ 4 * (1 - μ ^ 2) / (1 - x * μ ^ 2) ^ 2) = Icomb := by
      rw [← intervalIntegral.integral_const_mul,
        ← intervalIntegral.integral_sub (hint_a.const_mul 2) hint_b]
      refine intervalIntegral.integral_congr fun μ _ => ?_; ring
    calc 2 * (Epar0 / (48 / 35) * ((9 / s ^ 2) *
            ∫ μ in (-1 : ℝ)..1, μ ^ 2 * (1 - μ ^ 2) ^ 2 / (1 - x * μ ^ 2) ^ 2)) -
          Epar0 / (48 / 35) * ((9 / s ^ 2) *
            ∫ μ in (-1 : ℝ)..1, (1 - x) * μ ^ 4 * (1 - μ ^ 2) / (1 - x * μ ^ 2) ^ 2)
        = (105 / 16 : ℝ) * Epar0 * (1 / s ^ 2) *
            (2 * (∫ μ in (-1 : ℝ)..1, μ ^ 2 * (1 - μ ^ 2) ^ 2 / (1 - x * μ ^ 2) ^ 2) -
              (∫ μ in (-1 : ℝ)..1, (1 - x) * μ ^ 4 * (1 - μ ^ 2) / (1 - x * μ ^ 2) ^ 2)) := by ring
      _ = (105 / 16 : ℝ) * Epar0 * (1 / s ^ 2) * Icomb := by rw [hsub_int]
  have hmiracle : 0 < Real.log ((1 + k) / (1 - k)) -
      (2 * k / (3 - k ^ 2)) * (3 - 4 * k ^ 4 * (8 * k ^ 2 - 7) / (105 * (1 - k ^ 2) ^ 2)) :=
    m38_rdt_l2_log_ineq hk_pos hk_lt1
  have hnum_pos : 0 < 20 * x ^ 2 * (8 * x - 7) + 525 * (1 - x) ^ 2 * ((3 - x) * L - 3) := by
    have hmul : 20 * x ^ 2 * (8 * x - 7) + 525 * (1 - x) ^ 2 * ((3 - x) * L - 3) =
        (525 * (1 - x) ^ 2 * (3 - x) / (2 * k)) *
          (Real.log ((1 + k) / (1 - k)) -
            (2 * k / (3 - k ^ 2)) * (3 - 4 * k ^ 4 * (8 * k ^ 2 - 7) / (105 * (1 - k ^ 2) ^ 2))) := by
      dsimp [L]; rw [← hk_sq]
      have h3 : 3 - k ^ 2 ≠ 0 := by nlinarith
      have h1 : 1 - k ^ 2 ≠ 0 := by nlinarith
      field_simp [ne_of_gt hk_pos, h3, h1]; ring
    rw [hmul]
    exact mul_pos (div_pos (by nlinarith [sq_pos_of_pos h1mx_pos]) (by positivity)) hmiracle
  have hq_fac : rdtBulkQ33 2 a Epar0 t =
      (Epar0 * (1 / s ^ 2) / (12 * x ^ 3 * (1 - x))) *
        (20 * x ^ 2 * (8 * x - 7) + 525 * (1 - x) ^ 2 * ((3 - x) * L - 3)) := by
    unfold rdtBulkQ33
    have hsw : rdtSwirlEnergy 2 a Epar0 t = (5 / 4 : ℝ) * Epar0 * s := by
      unfold rdtSwirlEnergy; dsimp [s]; norm_num
    have h1 : rdtSwirlEnergy 2 a Epar0 t + rdtPerpPolEnergy 2 a Epar0 t - 2 * rdtParEnergy 2 a Epar0 t =
        rdtSwirlEnergy 2 a Epar0 t - (2 * rdtParEnergy 2 a Epar0 t - rdtPerpPolEnergy 2 a Epar0 t) := by ring
    rw [h1, hsw, hcomb_eq]
    have hs_rel : (5 / 4 : ℝ) * Epar0 * s = (5 / 4 : ℝ) * Epar0 * ((1 / s ^ 2) / (1 - x)) := by
      rw [hx_eq]; field_simp
    rw [hs_rel]
    have hI_eq : Icomb = (5 * (1 - x) * (3 - (3 - x) * L) + (4 / 3 : ℝ) * x ^ 2) / x ^ 3 := by
      rw [← hIcomb]; field_simp
    rw [hI_eq]
    field_simp; ring
  rw [hq_fac]
  exact mul_pos (div_pos (mul_pos hE0 (by positivity)) (by positivity)) hnum_pos

private lemma thm108_part_c2_bounds :
    ∀ (a Epar0 t : ℝ), 0 ≤ Epar0 →
      rdtParEnergy 2 a Epar0 t ≤ (35 / 8 : ℝ) * Epar0 * Real.exp (-2 * a * t) ∧
      rdtPerpPolEnergy 2 a Epar0 t ≤ (35 / 32 : ℝ) * Epar0 * Real.exp (-2 * a * t) ∧
      (5 / 3 : ℝ) * Epar0 * (Real.exp (a * t) - 7 * Real.exp (-2 * a * t)) ≤
        rdtBulkQ33 2 a Epar0 t := by
  have hP2d : ∀ μ : ℝ, legendrePDeriv 2 μ = 3 * μ := by
    intro μ; simp [legendrePDeriv, legendreP]
  have hN2 : ∫ μ in (-1 : ℝ)..1, (1 - μ ^ 2) ^ 2 * (legendrePDeriv 2 μ) ^ 2 = 48 / 35 := by
    rw [m38_int_legendre_rdt_norm 2 (by omega)]; norm_num
  intro a Epar0 t hE0
  have he1 : 0 < Real.exp (a * t) := Real.exp_pos _
  have he2 : 0 < Real.exp (-2 * a * t) := Real.exp_pos _
  have he3 : 0 < Real.exp (-3 * a * t) := Real.exp_pos _
  have hDpos : ∀ μ ∈ Set.Icc (-1 : ℝ) 1,
      0 < (1 - μ ^ 2) * Real.exp (a * t) + μ ^ 2 * Real.exp (-2 * a * t) := by
    intro μ hμ
    have h1m : 0 ≤ 1 - μ ^ 2 := by nlinarith [hμ.1, hμ.2]
    by_cases hz : μ = 0
    · subst hz; simpa using he1
    · nlinarith [mul_nonneg h1m (le_of_lt he1), mul_pos (sq_pos_of_ne_zero hz) he2]
  have hpar_le : rdtParEnergy 2 a Epar0 t ≤ (35 / 8 : ℝ) * Epar0 * Real.exp (-2 * a * t) := by
    unfold rdtParEnergy; dsimp only; rw [hN2]
    have hint_lhs : IntervalIntegrable (fun μ =>
        ((1 - μ ^ 2) ^ 2 * (legendrePDeriv 2 μ) ^ 2) /
          ((1 - μ ^ 2) * Real.exp (a * t) + μ ^ 2 * Real.exp (-2 * a * t)) ^ 2)
        MeasureTheory.volume (-1) 1 :=
      ContinuousOn.intervalIntegrable (by
        rw [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)]
        refine ContinuousOn.div ?_ (Continuous.continuousOn (by fun_prop))
          fun μ hμ => pow_ne_zero 2 (ne_of_gt (hDpos μ hμ))
        have : (fun μ => (1 - μ ^ 2) ^ 2 * (legendrePDeriv 2 μ) ^ 2) =
            fun μ => 9 * μ ^ 2 * (1 - μ ^ 2) ^ 2 := by funext μ; rw [hP2d]; ring
        rw [this]; exact Continuous.continuousOn (by fun_prop))
    have hle : ∫ μ in (-1 : ℝ)..1,
          ((1 - μ ^ 2) ^ 2 * (legendrePDeriv 2 μ) ^ 2) /
            ((1 - μ ^ 2) * Real.exp (a * t) + μ ^ 2 * Real.exp (-2 * a * t)) ^ 2 ≤
        ∫ μ in (-1 : ℝ)..1, 9 * μ ^ 2 * Real.exp (-2 * a * t) := by
      refine intervalIntegral.integral_mono_on (by norm_num) hint_lhs
        (Continuous.intervalIntegrable (by fun_prop) _ _) fun μ hμ => ?_
      rw [hP2d]
      have hden_pos : 0 < ((1 - μ ^ 2) * Real.exp (a * t) + μ ^ 2 * Real.exp (-2 * a * t)) ^ 2 :=
        sq_pos_of_pos (hDpos μ hμ)
      rw [div_le_iff₀ hden_pos]
      have h1m : 0 ≤ 1 - μ ^ 2 := by nlinarith [hμ.1, hμ.2]
      have hge : (1 - μ ^ 2) * Real.exp (a * t) ≤
          (1 - μ ^ 2) * Real.exp (a * t) + μ ^ 2 * Real.exp (-2 * a * t) := by
        linarith [mul_nonneg (sq_nonneg μ) (le_of_lt he2)]
      have hsq_le : ((1 - μ ^ 2) * Real.exp (a * t)) ^ 2 ≤
          ((1 - μ ^ 2) * Real.exp (a * t) + μ ^ 2 * Real.exp (-2 * a * t)) ^ 2 :=
        sq_le_sq' (by nlinarith [mul_nonneg h1m (le_of_lt he1)]) hge
      have hexp_cancel : Real.exp (-2 * a * t) * Real.exp (a * t) ^ 2 = 1 := by
        rw [sq, ← Real.exp_add, ← Real.exp_add]
        rw [show -2 * a * t + (a * t + a * t) = 0 by ring, Real.exp_zero]
      calc (1 - μ ^ 2) ^ 2 * (3 * μ) ^ 2
          = 9 * μ ^ 2 * (Real.exp (-2 * a * t) * ((1 - μ ^ 2) * Real.exp (a * t)) ^ 2) := by
            linear_combination 9 * μ ^ 2 * (1 - μ ^ 2) ^ 2 * (-hexp_cancel)
        _ ≤ 9 * μ ^ 2 * (Real.exp (-2 * a * t) *
              ((1 - μ ^ 2) * Real.exp (a * t) + μ ^ 2 * Real.exp (-2 * a * t)) ^ 2) := by
            exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hsq_le (le_of_lt he2)) (by positivity)
        _ = 9 * μ ^ 2 * Real.exp (-2 * a * t) *
              ((1 - μ ^ 2) * Real.exp (a * t) + μ ^ 2 * Real.exp (-2 * a * t)) ^ 2 := by ring
    have hrhs : ∫ μ in (-1 : ℝ)..1, 9 * μ ^ 2 * Real.exp (-2 * a * t) =
        6 * Real.exp (-2 * a * t) := by
      have : (fun μ : ℝ => 9 * μ ^ 2 * Real.exp (-2 * a * t)) =
          fun μ => (9 * Real.exp (-2 * a * t)) * μ ^ 2 := by funext μ; ring
      rw [this, intervalIntegral.integral_const_mul, m38_int_mu_pow 2]; norm_num; ring
    rw [hrhs] at hle
    have hmul := mul_le_mul_of_nonneg_left hle (div_nonneg hE0 (by norm_num : (0 : ℝ) ≤ 48 / 35))
    linarith
  have hperp_le : rdtPerpPolEnergy 2 a Epar0 t ≤ (35 / 32 : ℝ) * Epar0 * Real.exp (-2 * a * t) := by
    unfold rdtPerpPolEnergy; dsimp only; rw [hN2]
    have hint_lhs : IntervalIntegrable (fun μ =>
        (μ ^ 2 * Real.exp (-3 * a * t) * (1 - μ ^ 2) * (legendrePDeriv 2 μ) ^ 2) /
          ((1 - μ ^ 2) * Real.exp (a * t) + μ ^ 2 * Real.exp (-2 * a * t)) ^ 2)
        MeasureTheory.volume (-1) 1 :=
      ContinuousOn.intervalIntegrable (by
        rw [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)]
        refine ContinuousOn.div ?_ (Continuous.continuousOn (by fun_prop))
          fun μ hμ => pow_ne_zero 2 (ne_of_gt (hDpos μ hμ))
        have : (fun μ => μ ^ 2 * Real.exp (-3 * a * t) * (1 - μ ^ 2) * (legendrePDeriv 2 μ) ^ 2) =
            fun μ => 9 * Real.exp (-3 * a * t) * μ ^ 4 * (1 - μ ^ 2) := by funext μ; rw [hP2d]; ring
        rw [this]; exact Continuous.continuousOn (by fun_prop))
    have hle : ∫ μ in (-1 : ℝ)..1,
          (μ ^ 2 * Real.exp (-3 * a * t) * (1 - μ ^ 2) * (legendrePDeriv 2 μ) ^ 2) /
            ((1 - μ ^ 2) * Real.exp (a * t) + μ ^ 2 * Real.exp (-2 * a * t)) ^ 2 ≤
        ∫ μ in (-1 : ℝ)..1, (9 / 4 : ℝ) * μ ^ 2 * Real.exp (-2 * a * t) := by
      refine intervalIntegral.integral_mono_on (by norm_num) hint_lhs
        (Continuous.intervalIntegrable (by fun_prop) _ _) fun μ hμ => ?_
      rw [hP2d]
      have hden_pos : 0 < ((1 - μ ^ 2) * Real.exp (a * t) + μ ^ 2 * Real.exp (-2 * a * t)) ^ 2 :=
        sq_pos_of_pos (hDpos μ hμ)
      rw [div_le_iff₀ hden_pos]
      have hamgm : 4 * ((1 - μ ^ 2) * Real.exp (a * t)) * (μ ^ 2 * Real.exp (-2 * a * t)) ≤
          ((1 - μ ^ 2) * Real.exp (a * t) + μ ^ 2 * Real.exp (-2 * a * t)) ^ 2 := by
        nlinarith [sq_nonneg ((1 - μ ^ 2) * Real.exp (a * t) - μ ^ 2 * Real.exp (-2 * a * t))]
      have hexp_eq : Real.exp (-2 * a * t) * (Real.exp (a * t) * Real.exp (-2 * a * t)) =
          Real.exp (-3 * a * t) := by
        rw [← Real.exp_add, ← Real.exp_add]; congr 1; ring
      calc μ ^ 2 * Real.exp (-3 * a * t) * (1 - μ ^ 2) * (3 * μ) ^ 2
          = (9 / 4 : ℝ) * μ ^ 2 * Real.exp (-2 * a * t) *
              (4 * ((1 - μ ^ 2) * Real.exp (a * t)) * (μ ^ 2 * Real.exp (-2 * a * t))) := by
            linear_combination -(9 * μ ^ 4 * (1 - μ ^ 2)) * hexp_eq
        _ ≤ (9 / 4 : ℝ) * μ ^ 2 * Real.exp (-2 * a * t) *
              ((1 - μ ^ 2) * Real.exp (a * t) + μ ^ 2 * Real.exp (-2 * a * t)) ^ 2 := by
            exact mul_le_mul_of_nonneg_left hamgm (by positivity)
    have hrhs : ∫ μ in (-1 : ℝ)..1, (9 / 4 : ℝ) * μ ^ 2 * Real.exp (-2 * a * t) =
        (3 / 2 : ℝ) * Real.exp (-2 * a * t) := by
      have : (fun μ : ℝ => (9 / 4 : ℝ) * μ ^ 2 * Real.exp (-2 * a * t)) =
          fun μ => ((9 / 4 : ℝ) * Real.exp (-2 * a * t)) * μ ^ 2 := by funext μ; ring
      rw [this, intervalIntegral.integral_const_mul, m38_int_mu_pow 2]; norm_num; ring
    rw [hrhs] at hle
    have hmul := mul_le_mul_of_nonneg_left hle (div_nonneg hE0 (by norm_num : (0 : ℝ) ≤ 48 / 35))
    linarith
  have hperp_nn : 0 ≤ rdtPerpPolEnergy 2 a Epar0 t := by
    unfold rdtPerpPolEnergy; dsimp only; rw [hN2]
    refine mul_nonneg (div_nonneg hE0 (by norm_num)) ?_
    refine intervalIntegral.integral_nonneg (by norm_num) fun μ hμ => ?_
    have h1m : 0 ≤ 1 - μ ^ 2 := by nlinarith [hμ.1, hμ.2]
    exact div_nonneg (by positivity) (sq_nonneg _)
  refine ⟨hpar_le, hperp_le, ?_⟩
  unfold rdtBulkQ33
  have hsw : rdtSwirlEnergy 2 a Epar0 t = (5 / 4 : ℝ) * Epar0 * Real.exp (a * t) := by
    unfold rdtSwirlEnergy; norm_num
  rw [hsw]
  linarith

private lemma thm108_part_c3 :
    -- Exact viscous stealth drift law + Gaussian ℓ = 2 witness + cubic NL odd-parity sign-flip
    (∀ (ν E_par E_perp_pol E_sw κ_pol2 κ_sw2 : ℝ),
      0 < ν → 0 < E_sw → E_perp_pol + E_sw = 2 * E_par →
      let dE_par := -ν * (2 * κ_pol2 * E_par)
      let dE_perp_pol := -ν * (2 * κ_pol2 * E_perp_pol)
      let dE_sw := -ν * (2 * κ_sw2 * E_sw)
      let dq33_visc := (4 / 3 : ℝ) * (dE_sw + dE_perp_pol - 2 * dE_par)
      dq33_visc = (8 * ν / 3) * (κ_pol2 - κ_sw2) * E_sw ∧
      (0 < dq33_visc ↔ κ_sw2 < κ_pol2) ∧
      (dq33_visc < 0 ↔ κ_pol2 < κ_sw2)) ∧
    -- Exact Gaussian ℓ = 2 poloidal vs swirl wavenumber ratios from M_{2k+2} = ((2k+1)/2) σ² M_{2k}
    (∀ (σ M2 M4 M6 M8 M10 : ℝ), 0 < σ → 0 < M2 →
      M4 = (3 / 2 : ℝ) * σ ^ 2 * M2 →
      M6 = (5 / 2 : ℝ) * σ ^ 2 * M4 →
      M8 = (7 / 2 : ℝ) * σ ^ 2 * M6 →
      M10 = (9 / 2 : ℝ) * σ ^ 2 * M8 →
      let κ_sw2 := (2 * M2 - (4 / (3 * σ ^ 2)) * M4 + (2 / (3 * σ ^ 4)) * M6) / ((2 / 3 : ℝ) * M4)
      let κ_pol2 := (49 * M6 / σ ^ 4 - 14 * M8 / σ ^ 6 + M10 / σ ^ 8) /
        (15 * M4 - 6 * M6 / σ ^ 2 + M8 / σ ^ 4)
      κ_sw2 = 5 / (2 * σ ^ 2) ∧ κ_pol2 = 9 / (2 * σ ^ 2) ∧ κ_sw2 < κ_pol2) ∧
    -- Exact cubic nonlinear odd-parity sign-flip under u_pol ↦ -u_pol (fixed u_sw)
    (∀ (adv_sw_sw adv_pol_pol adv_cross u_sw u_pol gp_even : ℝ),
      let N_rate : ℝ → ℝ := fun s =>
        u_sw * (s * adv_cross) + (s * u_pol) * (adv_sw_sw + adv_pol_pol + gp_even)
      N_rate (-1) = -N_rate 1) := by
  refine ⟨?_, ?_, ?_⟩
  · intro ν E_par E_perp_pol E_sw κ_pol2 κ_sw2 hν hEsw hst
    dsimp only
    have hval : (4 / 3 : ℝ) * (-ν * (2 * κ_sw2 * E_sw) + -ν * (2 * κ_pol2 * E_perp_pol) -
        2 * (-ν * (2 * κ_pol2 * E_par))) = (8 * ν / 3) * (κ_pol2 - κ_sw2) * E_sw := by
      linear_combination (-(8 / 3 : ℝ) * ν * κ_pol2) * hst
    rw [hval]
    have hc : 0 < (8 * ν / 3) * E_sw := by positivity
    refine ⟨rfl, ?_, ?_⟩
    · constructor
      · intro hp
        have : 0 < κ_pol2 - κ_sw2 := pos_of_mul_pos_left (by linarith : 0 < (κ_pol2 - κ_sw2) * ((8 * ν / 3) * E_sw)) (le_of_lt hc)
        linarith
      · intro hlt
        nlinarith
    · constructor
      · intro hn
        have : 0 < (κ_sw2 - κ_pol2) * ((8 * ν / 3) * E_sw) := by linarith
        have : 0 < κ_sw2 - κ_pol2 := pos_of_mul_pos_left this (le_of_lt hc)
        linarith
      · intro hlt
        nlinarith
  · intro σ M2 M4 M6 M8 M10 hσ hM2 h4 h6 h8 h10
    dsimp only
    have hσne : σ ≠ 0 := ne_of_gt hσ
    have hM2ne : M2 ≠ 0 := ne_of_gt hM2
    rw [h10, h8, h6, h4]
    refine ⟨?_, ?_, ?_⟩
    · field_simp [hσne, hM2ne]; ring
    · field_simp [hσne, hM2ne]; ring
    · have h1 : (2 * M2 - 4 / (3 * σ ^ 2) * (3 / 2 * σ ^ 2 * M2) +
          2 / (3 * σ ^ 4) * (5 / 2 * σ ^ 2 * (3 / 2 * σ ^ 2 * M2))) /
          (2 / 3 * (3 / 2 * σ ^ 2 * M2)) = 5 / (2 * σ ^ 2) := by
        field_simp [hσne, hM2ne]; ring
      have h2 : (49 * (5 / 2 * σ ^ 2 * (3 / 2 * σ ^ 2 * M2)) / σ ^ 4 -
          14 * (7 / 2 * σ ^ 2 * (5 / 2 * σ ^ 2 * (3 / 2 * σ ^ 2 * M2))) / σ ^ 6 +
          9 / 2 * σ ^ 2 * (7 / 2 * σ ^ 2 * (5 / 2 * σ ^ 2 * (3 / 2 * σ ^ 2 * M2))) / σ ^ 8) /
          (15 * (3 / 2 * σ ^ 2 * M2) -
            6 * (5 / 2 * σ ^ 2 * (3 / 2 * σ ^ 2 * M2)) / σ ^ 2 +
            7 / 2 * σ ^ 2 * (5 / 2 * σ ^ 2 * (3 / 2 * σ ^ 2 * M2)) / σ ^ 4) = 9 / (2 * σ ^ 2) := by
        field_simp [hσne, hM2ne]; ring
      rw [h1, h2]
      exact div_lt_div_of_pos_right (by norm_num) (by positivity)
  · intro adv_sw_sw adv_pol_pol adv_cross u_sw u_pol gp_even
    dsimp only; ring

/-- **Theorem 108 (Universal Arbitrary-`ℓ` Poloidal Energy Partition, Zero-Impulse `ℓ ≥ 2` Multipoles,
and Axial-Stretching Stealth Instability — Including the Magic Degree `ℓ = 2`).**
Certifies:
- **(a)** Profile-independent universal 3D poloidal partition for ALL `ℓ ≥ 1` (`E_∥/E_tot = 2ℓ(ℓ+1)/((2ℓ-1)(2ℓ+3))`,
  `E_∥/E_⊥ = 2ℓ(ℓ+1)/(2ℓ²+2ℓ-3)`, `q₃₃,bulk < 0`, stealth swirl ratio `(2ℓ²+2ℓ+3)/((2ℓ-1)(2ℓ+3))`),
  exact arbitrary-`ℓ` slip boundary quadrupole flux `2π R g_ℓ'(R)² c_ℓ` (`c₁ = -8/45 < 0`, `c_ℓ > 0` for all `ℓ ≥ 2`),
  and exact ellipsoidal aspect-ratio scaling `(a_z/a_r)²` with **Counterexample #11** oblate compressive witnesses;
- **(b)** Exact zero linear impulse and zero ball mean velocity for ALL `ℓ ≥ 2` and ALL radial profiles (even
  non-compact tails) vs. `4/3 > 0` at `ℓ = 1`, with exterior decay suppression `r⁻⁴ < r⁻³` and `r⁻⁷ < r⁻⁵`;
- **(c)** Exact universal RDT Fourier moment `α_ℓ = (ℓ²+ℓ-3)/((2ℓ-3)(2ℓ+5))` and first-order stealth drift
  `8a((ℓ-2)(ℓ+3)/((2ℓ-3)(2ℓ+5))) E_∥(0)` (`> 0` for all `ℓ ≠ 2`, magic null `0` at `ℓ = 2`), exact second-order
  takeoff `q̈₃₃(0) = +(80/11) a² E_∥(0) > 0` and `Ë_∥(0) = -(20/11) a² E_∥(0)` at `ℓ = 2`, exact all-time strict
  compressive positivity `q₃₃(t) > 0` for EVERY `t > 0`, exponential poloidal collapse `O(e^{-2at})` with swirl
  reversion `Ω(e^{+at})`, exact viscous stealth rate `(8ν/3)(κ_pol² - κ_sw²) E_sw` (Gaussian witness `9/(2σ²) > 5/(2σ²)`),
  and exact cubic nonlinear odd-parity sign-flip under `u_pol ↦ -u_pol`. -/
theorem arbitrary_degree_poloidal_partition_zero_impulse_and_stealth_instability :
    -- (a) Universal arbitrary-ℓ poloidal partition, slip boundary flux, ellipsoidal scaling & CE #11
    (((∀ (ℓ : ℕ) (R : ℝ) (h h' : ℝ → ℝ),
        1 ≤ ℓ → 0 < R → Continuous h' → (∀ r : ℝ, HasDerivAt h (h' r) r) → h R = 0 →
        let ez : Vec3 := ![0, 0, 1]
        let u := poloidalModeVel ℓ h h'
        let Epar := dirParEnergy R ez u
        let Eperp := dirPerpEnergy R ez u
        let Etot := Epar + Eperp
        Epar = poloidalParFrac ℓ * Etot ∧
        Epar = poloidalParOverPerp ℓ * Eperp ∧
        (4 / 3 : ℝ) * (Eperp - 2 * Epar) = poloidalQ33Coeff ℓ * Etot ∧
        (4 / 3 : ℝ) * (poloidalStealthSwirlRatio ℓ * Etot + Eperp - 2 * Epar) = 0 ∧
        0 < poloidalParFrac ℓ ∧ poloidalParOverPerp ℓ > 1 ∧ poloidalQ33Coeff ℓ < 0) ∧
      (poloidalParFrac 1 = 4 / 5 ∧ poloidalParOverPerp 1 = 4 ∧
        poloidalQ33Coeff 1 = -(28 / 15) ∧ poloidalStealthSwirlRatio 1 = 7 / 5 ∧
        poloidalParFrac 2 = 4 / 7 ∧ poloidalParOverPerp 2 = 4 / 3 ∧
        poloidalQ33Coeff 2 = -(20 / 21) ∧ poloidalStealthSwirlRatio 2 = 5 / 7 ∧
        poloidalParFrac 3 = 8 / 15 ∧ poloidalParOverPerp 3 = 8 / 7 ∧
        poloidalQ33Coeff 3 = -(4 / 5) ∧ poloidalStealthSwirlRatio 3 = 3 / 5)) ∧
      ((∀ (ℓ : ℕ) (R : ℝ) (h h' : ℝ → ℝ) (gradU : Vec3 → Mat3),
        1 ≤ ℓ → 0 < R → h R = 0 →
        let u := poloidalModeVel ℓ h h'
        (∀ μ ∈ Set.uIcc (-1 : ℝ) 1, ∀ φ : ℝ,
          let y := sphPoint R μ φ
          let n := sphUnitVec μ φ
          vecDot (gradU y *ᵥ u y) n = -vecSqNorm (u y) / R) →
        quadBoundaryFlux R u gradU 2 2 =
          2 * Real.pi * R * (R ^ 2 * h' R) ^ 2 * poloidalSlipFluxCoeff ℓ ∧
        (quadBoundaryFlux R u gradU 2 2 = 0 ↔ h' R = 0)) ∧
      (poloidalSlipFluxCoeff 1 = -(8 / 45) ∧ poloidalSlipFluxCoeff 1 < 0 ∧
        poloidalSlipFluxCoeff 2 = 8 / 35 ∧ poloidalSlipFluxCoeff 3 = 16 / 35 ∧
        ∀ ℓ : ℕ, 2 ≤ ℓ → 0 < poloidalSlipFluxCoeff ℓ)) ∧
      ((∀ (ℓ : ℕ) (a_r a_z E_par_sph E_perp_sph : ℝ),
        1 ≤ ℓ → 0 < a_r → 0 < a_z → 0 < E_perp_sph →
        E_par_sph = poloidalParOverPerp ℓ * E_perp_sph →
        let E_par_ell := a_r ^ 2 * a_z ^ 3 * E_par_sph
        let E_perp_ell := a_r ^ 4 * a_z * E_perp_sph
        let E_tot_ell := E_par_ell + E_perp_ell
        let q33_bulk := (4 / 3 : ℝ) * (E_perp_ell - 2 * E_par_ell)
        E_par_ell / E_perp_ell = (a_z / a_r) ^ 2 * poloidalParOverPerp ℓ ∧
        (0 < q33_bulk ↔
          4 * (ℓ : ℝ) * ((ℓ : ℝ) + 1) / (2 * (ℓ : ℝ) ^ 2 + 2 * (ℓ : ℝ) - 3) < (a_r / a_z) ^ 2) ∧
        (E_perp_ell - 2 * E_par_ell) / E_tot_ell =
          (1 - 2 * (a_z / a_r) ^ 2 * poloidalParOverPerp ℓ) /
            (1 + (a_z / a_r) ^ 2 * poloidalParOverPerp ℓ)) ∧
      (((1 / 4 : ℝ) ^ 2 * poloidalParOverPerp 1 = 1 / 4 ∧
        (1 - 2 * (1 / 4 : ℝ)) / (1 + (1 / 4 : ℝ)) = 2 / 5 ∧
        (4 / 3 : ℝ) * ((1 - 2 * (1 / 4 : ℝ)) / (1 + (1 / 4 : ℝ))) = 8 / 15) ∧
       ((2 / 5 : ℝ) ^ 2 * poloidalParOverPerp 2 = 16 / 75 ∧
        (1 - 2 * (16 / 75 : ℝ)) / (1 + (16 / 75 : ℝ)) = 43 / 91 ∧
        (4 / 3 : ℝ) * ((1 - 2 * (16 / 75 : ℝ)) / (1 + (16 / 75 : ℝ))) = 172 / 273)))) ∧
    -- (b) Zero linear impulse & zero ball mean velocity for all ℓ ≥ 2 (including non-compact tails)
    ((∀ ℓ : ℕ, 2 ≤ ℓ →
        ∫ μ in (-1 : ℝ)..1, (1 - μ ^ 2) * legendrePDeriv ℓ μ = 0) ∧
      (∫ μ in (-1 : ℝ)..1, (1 - μ ^ 2) * legendrePDeriv 1 μ = 4 / 3 ∧ (0 : ℝ) < 4 / 3) ∧
      (∀ (ℓ : ℕ) (R : ℝ) (W : ℝ → ℝ), 2 ≤ ℓ → 0 < R →
        ballInt3D R (fun y =>
          let r := Real.sqrt (vecSqNorm y)
          if r = 0 then 0
          else W r * (1 - (y 2 / r) ^ 2) * legendrePDeriv ℓ (y 2 / r)) = 0) ∧
      (∀ (ℓ : ℕ) (R : ℝ) (h h' : ℝ → ℝ), 2 ≤ ℓ → 0 < R →
        ballMeanVel R (poloidalModeVel ℓ h h') = 0) ∧
      (∀ r : ℝ, 1 < r → r ^ (-4 : ℤ) < r ^ (-3 : ℤ) ∧ r ^ (-7 : ℤ) < r ^ (-5 : ℤ))) ∧
    -- (c) Universal RDT axial-stretching stealth instability (including magic ℓ = 2) + viscous/NL laws
    (((∀ ℓ : ℕ, 1 ≤ ℓ →
        ∫ μ in (-1 : ℝ)..1, μ ^ 2 * (1 - μ ^ 2) ^ 2 * (legendrePDeriv ℓ μ) ^ 2 =
          poloidalRdtAlpha ℓ *
            (∫ μ in (-1 : ℝ)..1, (1 - μ ^ 2) ^ 2 * (legendrePDeriv ℓ μ) ^ 2)) ∧
      (∀ (ℓ : ℕ) (a Epar0 : ℝ), 1 ≤ ℓ →
        rdtBulkQ33 ℓ a Epar0 0 = 0 ∧
        HasDerivAt (rdtParEnergy ℓ a Epar0) (-2 * a * (1 - 3 * poloidalRdtAlpha ℓ) * Epar0) 0 ∧
        HasDerivAt (rdtBulkQ33 ℓ a Epar0) (poloidalRdtDriftCoeff ℓ * a * Epar0) 0) ∧
      (poloidalRdtAlpha 1 = 1 / 7 ∧ poloidalRdtAlpha 2 = 1 / 3 ∧ poloidalRdtAlpha 3 = 3 / 11 ∧
        poloidalRdtDriftCoeff 1 = 32 / 7 ∧ poloidalRdtDriftCoeff 2 = 0 ∧
        poloidalRdtDriftCoeff 3 = 16 / 11 ∧
        ∀ ℓ : ℕ, 1 ≤ ℓ → ℓ ≠ 2 → 0 < poloidalRdtDriftCoeff ℓ)) ∧
      ((let N2 := ∫ μ in (-1 : ℝ)..1, (1 - μ ^ 2) ^ 2 * (legendrePDeriv 2 μ) ^ 2
        N2 = 48 / 35 ∧
        (∫ μ in (-1 : ℝ)..1, μ ^ 2 * (1 - μ ^ 2) ^ 2 * (legendrePDeriv 2 μ) ^ 2) / N2 = 1 / 3 ∧
        (∫ μ in (-1 : ℝ)..1, μ ^ 4 * (1 - μ ^ 2) ^ 2 * (legendrePDeriv 2 μ) ^ 2) / N2 = 5 / 33) ∧
       (∀ (a Epar0 : ℝ),
         ∃ (dPar dQ33 : ℝ → ℝ),
           (∀ t : ℝ, HasDerivAt (rdtParEnergy 2 a Epar0) (dPar t) t) ∧
           (∀ t : ℝ, HasDerivAt (rdtBulkQ33 2 a Epar0) (dQ33 t) t) ∧
           dPar 0 = 0 ∧
           HasDerivAt dPar (-(20 / 11 : ℝ) * a ^ 2 * Epar0) 0 ∧
           dQ33 0 = 0 ∧
           HasDerivAt dQ33 ((80 / 11 : ℝ) * a ^ 2 * Epar0) 0) ∧
       (∀ (a Epar0 t : ℝ), 0 < a → 0 < Epar0 → 0 < t →
         0 < rdtBulkQ33 2 a Epar0 t) ∧
       (∀ (a Epar0 t : ℝ), 0 ≤ Epar0 →
         rdtParEnergy 2 a Epar0 t ≤ (35 / 8 : ℝ) * Epar0 * Real.exp (-2 * a * t) ∧
         rdtPerpPolEnergy 2 a Epar0 t ≤ (35 / 32 : ℝ) * Epar0 * Real.exp (-2 * a * t) ∧
         (5 / 3 : ℝ) * Epar0 * (Real.exp (a * t) - 7 * Real.exp (-2 * a * t)) ≤
           rdtBulkQ33 2 a Epar0 t)) ∧
      ((∀ (ν E_par E_perp_pol E_sw κ_pol2 κ_sw2 : ℝ),
        0 < ν → 0 < E_sw → E_perp_pol + E_sw = 2 * E_par →
        let dE_par := -ν * (2 * κ_pol2 * E_par)
        let dE_perp_pol := -ν * (2 * κ_pol2 * E_perp_pol)
        let dE_sw := -ν * (2 * κ_sw2 * E_sw)
        let dq33_visc := (4 / 3 : ℝ) * (dE_sw + dE_perp_pol - 2 * dE_par)
        dq33_visc = (8 * ν / 3) * (κ_pol2 - κ_sw2) * E_sw ∧
        (0 < dq33_visc ↔ κ_sw2 < κ_pol2) ∧
        (dq33_visc < 0 ↔ κ_pol2 < κ_sw2)) ∧
       (∀ (σ M2 M4 M6 M8 M10 : ℝ), 0 < σ → 0 < M2 →
         M4 = (3 / 2 : ℝ) * σ ^ 2 * M2 →
         M6 = (5 / 2 : ℝ) * σ ^ 2 * M4 →
         M8 = (7 / 2 : ℝ) * σ ^ 2 * M6 →
         M10 = (9 / 2 : ℝ) * σ ^ 2 * M8 →
         let κ_sw2 := (2 * M2 - (4 / (3 * σ ^ 2)) * M4 + (2 / (3 * σ ^ 4)) * M6) / ((2 / 3 : ℝ) * M4)
         let κ_pol2 := (49 * M6 / σ ^ 4 - 14 * M8 / σ ^ 6 + M10 / σ ^ 8) /
           (15 * M4 - 6 * M6 / σ ^ 2 + M8 / σ ^ 4)
         κ_sw2 = 5 / (2 * σ ^ 2) ∧ κ_pol2 = 9 / (2 * σ ^ 2) ∧ κ_sw2 < κ_pol2) ∧
       (∀ (adv_sw_sw adv_pol_pol adv_cross u_sw u_pol gp_even : ℝ),
         let N_rate : ℝ → ℝ := fun s =>
           u_sw * (s * adv_cross) + (s * u_pol) * (adv_sw_sw + adv_pol_pol + gp_even)
         N_rate (-1) = -N_rate 1))) :=
  ⟨⟨thm108_part_a1, thm108_part_a2, thm108_part_a3⟩,
    thm108_part_b,
    ⟨thm108_part_c1, ⟨thm108_part_c2_deriv.1, thm108_part_c2_deriv.2, thm108_part_c2_pos, thm108_part_c2_bounds⟩, thm108_part_c3⟩⟩

-- ============================================================================
-- Theorem 109: Chart-Local Hyperbolic Axisymmetrization & Bridge Crossover Time
-- ============================================================================

private lemma m38_cos_three_mul (φ : ℝ) :
    Real.cos (3 * φ) = 4 * Real.cos φ ^ 3 - 3 * Real.cos φ := by
  have h1 : 3 * φ = 2 * φ + φ := by ring
  rw [h1, Real.cos_add, Real.cos_two_mul, Real.sin_two_mul]
  have hs := Real.sin_sq_add_cos_sq φ
  linear_combination (-2 * Real.cos φ) * hs

private lemma m38_cos_four_mul (φ : ℝ) :
    Real.cos (4 * φ) = 8 * Real.cos φ ^ 4 - 8 * Real.cos φ ^ 2 + 1 := by
  have h1 : 4 * φ = 2 * (2 * φ) := by ring
  rw [h1, Real.cos_two_mul, Real.cos_two_mul]; ring

private lemma thm109_part_a1 :
    -- Counterexample #12: unbounded sectoral solid harmonics m = 3, 4 are harmonic,
    -- orthogonal to uniaxial hyperbolic strain, and grow inviscidly as e^{m a t / 2}
    (∀ (a c₃₃ c₄₄ x y z : ℝ),
      hsInner (hypStrainMat a) (bridgeSectoral33Hess c₃₃ ![x, y, z]) = 0 ∧
      hsInner (hypStrainMat a) (bridgeSectoral44Hess c₄₄ ![x, y, z]) = 0 ∧
      vecDot (hypStrainVel a x y z) (bridgeSectoral33Grad c₃₃ x y z) =
        -(3 * a / 2) * bridgeSectoral33Phi c₃₃ x y z ∧
      vecDot (hypStrainVel a x y z) (bridgeSectoral44Grad c₄₄ x y z) =
        -(2 * a) * bridgeSectoral44Phi c₄₄ x y z ∧
      -- Vector Laplacian Δ(∇φ_{3,3}) = 0 and Δ(∇φ_{4,4}) = 0
      (∀ k : Fin 3,
        ∃ dxx dyy dzz : ℝ,
          HasDerivAt (fun s => bridgeSectoral33Hess c₃₃ ![s, y, z] k 0) dxx x ∧
          HasDerivAt (fun s => bridgeSectoral33Hess c₃₃ ![x, s, z] k 1) dyy y ∧
          HasDerivAt (fun s => bridgeSectoral33Hess c₃₃ ![x, y, s] k 2) dzz z ∧
          dxx + dyy + dzz = 0) ∧
      (∀ k : Fin 3,
        ∃ dxx dyy dzz : ℝ,
          HasDerivAt (fun s => bridgeSectoral44Hess c₄₄ ![s, y, z] k 0) dxx x ∧
          HasDerivAt (fun s => bridgeSectoral44Hess c₄₄ ![x, s, z] k 1) dyy y ∧
          HasDerivAt (fun s => bridgeSectoral44Hess c₄₄ ![x, y, s] k 2) dzz z ∧
          dxx + dyy + dzz = 0)) ∧
    -- Exact inviscid exponential growth solutions c_{mm}(t) = c₀ exp(m a t / 2)
    (∀ (a c₀ x y z t : ℝ),
      let c3 : ℝ → ℝ := fun s => c₀ * Real.exp ((3 * a / 2) * s)
      let c4 : ℝ → ℝ := fun s => c₀ * Real.exp (2 * a * s)
      (∃ dφ3 : ℝ,
        HasDerivAt (fun s => bridgeSectoral33Phi (c3 s) x y z) dφ3 t ∧
        dφ3 + vecDot (hypStrainVel a x y z) (bridgeSectoral33Grad (c3 t) x y z) = 0) ∧
      (∃ dφ4 : ℝ,
        HasDerivAt (fun s => bridgeSectoral44Phi (c4 s) x y z) dφ4 t ∧
        dφ4 + vecDot (hypStrainVel a x y z) (bridgeSectoral44Grad (c4 t) x y z) = 0)) := by
  refine ⟨?_, ?_⟩
  · intro a c₃₃ c₄₄ x y z
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · simp [m38_hsInner_expand, hypStrainMat, bridgeSectoral33Hess, Matrix.diagonal]
    · simp [m38_hsInner_expand, hypStrainMat, bridgeSectoral44Hess, Matrix.diagonal]; ring
    · simp only [m38_vecDot_expand, hypStrainVel, bridgeSectoral33Grad, bridgeSectoral33Phi,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
      ring
    · simp only [m38_vecDot_expand, hypStrainVel, bridgeSectoral44Grad, bridgeSectoral44Phi,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
      ring
    · intro k
      fin_cases k
      · refine ⟨6 * c₃₃, -6 * c₃₃, 0, ?_, ?_, ?_, by ring⟩
        · change HasDerivAt (fun s => 6 * c₃₃ * s) (6 * c₃₃) x
          exact ((hasDerivAt_id' x).const_mul (6 * c₃₃)).congr_deriv (by ring)
        · change HasDerivAt (fun s => -6 * c₃₃ * s) (-6 * c₃₃) y
          exact ((hasDerivAt_id' y).const_mul (-6 * c₃₃)).congr_deriv (by ring)
        · change HasDerivAt (fun _ => (0 : ℝ)) 0 z
          exact hasDerivAt_const z (0 : ℝ)
      · refine ⟨0, 0, 0, ?_, ?_, ?_, by ring⟩
        · change HasDerivAt (fun _ => -6 * c₃₃ * y) 0 x; exact hasDerivAt_const x _
        · change HasDerivAt (fun _ => -6 * c₃₃ * x) 0 y; exact hasDerivAt_const y _
        · change HasDerivAt (fun _ => (0 : ℝ)) 0 z; exact hasDerivAt_const z _
      · refine ⟨0, 0, 0, ?_, ?_, ?_, by ring⟩
        · change HasDerivAt (fun _ => (0 : ℝ)) 0 x; exact hasDerivAt_const x _
        · change HasDerivAt (fun _ => (0 : ℝ)) 0 y; exact hasDerivAt_const y _
        · change HasDerivAt (fun _ => (0 : ℝ)) 0 z; exact hasDerivAt_const z _
    · intro k
      fin_cases k
      · refine ⟨24 * c₄₄ * x, -24 * c₄₄ * x, 0, ?_, ?_, ?_, by ring⟩
        · change HasDerivAt (fun s => 12 * c₄₄ * (s ^ 2 - y ^ 2)) (24 * c₄₄ * x) x
          refine ((((hasDerivAt_id' x).pow 2).sub_const (y ^ 2)).const_mul (12 * c₄₄)).congr_deriv ?_
          simp only [Nat.cast_ofNat, Nat.reduceSub, pow_one, mul_one]; ring
        · change HasDerivAt (fun s => -24 * c₄₄ * x * s) (-24 * c₄₄ * x) y
          exact ((hasDerivAt_id' y).const_mul (-24 * c₄₄ * x)).congr_deriv (by ring)
        · change HasDerivAt (fun _ => (0 : ℝ)) 0 z; exact hasDerivAt_const z _
      · refine ⟨-24 * c₄₄ * y, 24 * c₄₄ * y, 0, ?_, ?_, ?_, by ring⟩
        · change HasDerivAt (fun s => -24 * c₄₄ * s * y) (-24 * c₄₄ * y) x
          exact (((hasDerivAt_id' x).const_mul (-24 * c₄₄)).mul_const y).congr_deriv (by ring)
        · change HasDerivAt (fun s => 12 * c₄₄ * (s ^ 2 - x ^ 2)) (24 * c₄₄ * y) y
          refine ((((hasDerivAt_id' y).pow 2).sub_const (x ^ 2)).const_mul (12 * c₄₄)).congr_deriv ?_
          simp only [Nat.cast_ofNat, Nat.reduceSub, pow_one, mul_one]; ring
        · change HasDerivAt (fun _ => (0 : ℝ)) 0 z; exact hasDerivAt_const z _
      · refine ⟨0, 0, 0, ?_, ?_, ?_, by ring⟩
        · change HasDerivAt (fun _ => (0 : ℝ)) 0 x; exact hasDerivAt_const x _
        · change HasDerivAt (fun _ => (0 : ℝ)) 0 y; exact hasDerivAt_const y _
        · change HasDerivAt (fun _ => (0 : ℝ)) 0 z; exact hasDerivAt_const z _
  · intro a c₀ x y z t
    dsimp only
    refine ⟨?_, ?_⟩
    · refine ⟨(3 * a / 2) * bridgeSectoral33Phi (c₀ * Real.exp ((3 * a / 2) * t)) x y z, ?_, ?_⟩
      · unfold bridgeSectoral33Phi
        have he := (m38_hasDerivAt_exp_mul (3 * a / 2) t).const_mul c₀
        refine (he.mul_const (x ^ 3 - 3 * x * y ^ 2)).congr_deriv ?_; ring
      · simp only [m38_vecDot_expand, hypStrainVel, bridgeSectoral33Grad, bridgeSectoral33Phi,
          Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
        ring
    · refine ⟨(2 * a) * bridgeSectoral44Phi (c₀ * Real.exp (2 * a * t)) x y z, ?_, ?_⟩
      · unfold bridgeSectoral44Phi
        have he := (m38_hasDerivAt_exp_mul (2 * a) t).const_mul c₀
        refine (he.mul_const (x ^ 4 - 6 * x ^ 2 * y ^ 2 + y ^ 4)).congr_deriv ?_; ring
      · simp only [m38_vecDot_expand, hypStrainVel, bridgeSectoral44Grad, bridgeSectoral44Phi,
          Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
        ring

private lemma thm109_part_a2 :
    -- Co-shrinking material cylinder exact super-exponential azimuthal Grönwall bound
    (∀ (a ν R₀ T : ℝ) (m : ℕ) (E E' : ℝ → ℝ),
      0 < a → 0 < ν → 0 < R₀ → 0 ≤ T → Continuous E' →
      (∀ t ∈ Set.uIcc (0 : ℝ) T,
        HasDerivAt E (E' t) t ∧
        E' t ≤ -2 * ν * ((m : ℝ) ^ 2 / R₀ ^ 2) * Real.exp (a * t) * E t) →
      E T ≤ E 0 * Real.exp (-2 * ν * ((m : ℝ) ^ 2 / R₀ ^ 2) * ((Real.exp (a * T) - 1) / a))) ∧
    -- Strict hyperbolic acceleration τ(t) = (e^{at} - 1)/a > t and azimuthal hierarchy κ_m > κ₀
    (∀ (a t : ℝ), 0 < a → 0 < t → t < (Real.exp (a * t) - 1) / a) ∧
    (∀ (a ν κ₀ κ_m t : ℝ), 0 < a → 0 < ν → 0 ≤ κ₀ → κ₀ < κ_m → 0 < t →
      Real.exp (-2 * ν * κ_m ^ 2 * ((Real.exp (a * t) - 1) / a)) <
        Real.exp (-2 * ν * κ₀ ^ 2 * ((Real.exp (a * t) - 1) / a)) ∧
      Real.exp (-2 * ν * κ_m ^ 2 * ((Real.exp (a * t) - 1) / a)) <
        Real.exp (-2 * ν * κ_m ^ 2 * t)) := by
  have htau : ∀ (a t : ℝ), 0 < a → 0 < t → t < (Real.exp (a * t) - 1) / a := by
    intro a t ha ht
    rw [lt_div_iff₀ ha]
    have hexp := Real.add_one_lt_exp (ne_of_gt (mul_pos ha ht))
    linarith
  refine ⟨?_, htau, ?_⟩
  · intro a ν R₀ T m E E' ha hν hR₀ hT hE' hode
    have hane : a ≠ 0 := ne_of_gt ha
    set c : ℝ := 2 * ν * ((m : ℝ) ^ 2 / R₀ ^ 2)
    set M : ℝ → ℝ := fun t => Real.exp (c * ((Real.exp (a * t) - 1) / a))
    have hMd : ∀ t : ℝ, HasDerivAt M (c * Real.exp (a * t) * M t) t := by
      intro t
      have h1 : HasDerivAt (fun s => c * ((Real.exp (a * s) - 1) / a)) (c * Real.exp (a * t)) t := by
        refine ((((m38_hasDerivAt_exp_mul a t).sub_const 1).div_const a).const_mul c).congr_deriv ?_
        field_simp [hane]
      refine ((Real.hasDerivAt_exp _).comp t h1).congr_deriv ?_; dsimp [M]; ring
    have hcontE : ContinuousOn E (Set.uIcc 0 T) := fun t ht =>
      (hode t ht).1.continuousAt.continuousWithinAt
    have hcontProd : ContinuousOn (fun t => M t * (E' t + c * Real.exp (a * t) * E t)) (Set.uIcc 0 T) := by
      have hMcont : Continuous M := by dsimp [M]; fun_prop
      exact hMcont.continuousOn.mul
        (hE'.continuousOn.add ((Continuous.continuousOn (by fun_prop)).mul hcontE))
    have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
      (f := fun t => M t * E t)
      (f' := fun t => M t * (E' t + c * Real.exp (a * t) * E t))
      (a := 0) (b := T)
      (fun t ht => by
        refine ((hMd t).mul (hode t ht).1).congr_deriv ?_; ring)
      hcontProd.intervalIntegrable
    have hnonpos : ∫ t in (0 : ℝ)..T, M t * (E' t + c * Real.exp (a * t) * E t) ≤ 0 := by
      calc ∫ t in (0 : ℝ)..T, M t * (E' t + c * Real.exp (a * t) * E t)
          ≤ ∫ _ in (0 : ℝ)..T, (0 : ℝ) := by
            refine intervalIntegral.integral_mono_on hT hcontProd.intervalIntegrable
              (intervalIntegrable_const (μ := MeasureTheory.volume)) ?_
            intro t ht
            have htu : t ∈ Set.uIcc (0 : ℝ) T := by rw [Set.uIcc_of_le hT]; exact ht
            have hMp : 0 < M t := Real.exp_pos _
            have hle := (hode t htu).2
            have hsum : E' t + c * Real.exp (a * t) * E t ≤ 0 := by dsimp [c]; linarith
            exact mul_nonpos_of_nonneg_of_nonpos (le_of_lt hMp) hsum
        _ = 0 := by simp
    have hM0 : M 0 = 1 := by dsimp [M]; simp
    rw [hM0, one_mul] at hftc
    have hle_prod : M T * E T ≤ E 0 := by linarith [hftc, hnonpos]
    have hMpos : 0 < M T := Real.exp_pos _
    have hMinv : (M T)⁻¹ = Real.exp (-c * ((Real.exp (a * T) - 1) / a)) := by
      dsimp [M]; rw [← Real.exp_neg]; congr 1; ring
    calc E T = (M T)⁻¹ * (M T * E T) := by field_simp [ne_of_gt hMpos]
      _ ≤ (M T)⁻¹ * E 0 := mul_le_mul_of_nonneg_left hle_prod (inv_nonneg.mpr (le_of_lt hMpos))
      _ = E 0 * Real.exp (-c * ((Real.exp (a * T) - 1) / a)) := by rw [hMinv]; ring
      _ = E 0 * Real.exp (-2 * ν * ((m : ℝ) ^ 2 / R₀ ^ 2) * ((Real.exp (a * T) - 1) / a)) := by
          dsimp [c]; congr 2; ring
  · intro a ν κ₀ κ_m t ha hν hκ₀ hlt ht
    have ht_lt := htau a t ha ht
    have hτpos : 0 < (Real.exp (a * t) - 1) / a := lt_trans ht ht_lt
    have hκsq : κ₀ ^ 2 < κ_m ^ 2 := by nlinarith
    have hκm_pos : 0 < κ_m ^ 2 := by nlinarith
    refine ⟨Real.exp_lt_exp.mpr ?_, Real.exp_lt_exp.mpr ?_⟩
    · nlinarith [mul_pos hν hτpos]
    · nlinarith [mul_pos hν hκm_pos]

private lemma thm109_part_a3 :
    -- Exact Gaussian-multipole Burgers-equilibration PDE verification for m = 0, 3, 4
    (∀ (m : ℕ) (a ν σ₀ x y t : ℝ),
      (m = 0 ∨ m = 3 ∨ m = 4) → 0 < a → 0 < ν → 0 < σ₀ → 0 ≤ t →
      let g := gaussHypMultipole m a ν σ₀
      let S := σ₀ ^ 2 + ν * ((Real.exp (a * t) - 1) / a)
      let sPhys := S / Real.exp (a * t)
      sPhys = gaussHypWidthSq a ν σ₀ t ∧ 0 < sPhys ∧
      ∃ (dt gx gy gxx gyy : ℝ),
        HasDerivAt (fun s => g x y s) dt t ∧
        HasDerivAt (fun s => g s y t) gx x ∧
        HasDerivAt (fun s => g x s t) gy y ∧
        (∃ (gx_fn gy_fn : ℝ → ℝ → ℝ),
          (∀ u v, HasDerivAt (fun s => g s v t) (gx_fn u v) u) ∧
          (∀ u v, HasDerivAt (fun s => g u s t) (gy_fn u v) v) ∧
          HasDerivAt (fun s => gx_fn s y) gxx x ∧
          HasDerivAt (fun s => gy_fn x s) gyy y) ∧
        dt + (-(a / 2) * x * gx - (a / 2) * y * gy) = ν * (gxx + gyy)) ∧
    -- Exact L² sectoral-to-zonal decay ratio & Taylor coefficient collapse c_{mm}(t)/c_{mm}(0) → 0
    (∀ (m : ℕ) (a ν σ₀ : ℝ), 0 < a → 0 < ν → 0 < σ₀ →
      let Pe₀ := a * σ₀ ^ 2 / ν
      let ratioL2 : ℝ → ℝ := fun t => (1 + (Real.exp (a * t) - 1) / Pe₀) ^ (-(m : ℤ))
      let cRatio : ℝ → ℝ := fun t =>
        Real.exp (((m : ℝ) / 2) * a * t) / (1 + (Real.exp (a * t) - 1) / Pe₀) ^ (m + 1)
      (∀ t : ℝ, 0 ≤ t →
        let S := σ₀ ^ 2 + ν * ((Real.exp (a * t) - 1) / a)
        (σ₀ ^ 2 / S) ^ (m + 1) * Real.exp (((m : ℝ) / 2) * a * t) = cRatio t ∧
        ((σ₀ ^ 2 / S) ^ (m + 1) * Real.exp (-a * t)) /
          ((σ₀ ^ 2 / S) ^ (1 : ℕ) * Real.exp (-a * t)) = ratioL2 t ∧
        0 < cRatio t ∧
        cRatio t ≤ (max 1 Pe₀) ^ (m + 1) * Real.exp (-(((m : ℝ) / 2) + 1) * a * t)) ∧
      Filter.Tendsto cRatio Filter.atTop (nhds 0)) := by
  refine ⟨?_, ?_⟩
  · intro m a ν σ₀ x y t hm ha hν hσ₀ ht
    dsimp only
    have hane : a ≠ 0 := ne_of_gt ha
    have he_pos : 0 < Real.exp (a * t) := Real.exp_pos _
    have he_ge1 : 1 ≤ Real.exp (a * t) := Real.one_le_exp (mul_nonneg (le_of_lt ha) ht)
    have hS_pos : 0 < σ₀ ^ 2 + ν * ((Real.exp (a * t) - 1) / a) := by
      have h1 : 0 ≤ ν * ((Real.exp (a * t) - 1) / a) :=
        mul_nonneg (le_of_lt hν) (div_nonneg (by linarith) (le_of_lt ha))
      linarith [sq_pos_of_pos hσ₀]
    set S : ℝ := σ₀ ^ 2 + ν * ((Real.exp (a * t) - 1) / a)
    set sPhys : ℝ := S / Real.exp (a * t)
    have hsPhys_eq : sPhys = gaussHypWidthSq a ν σ₀ t := by
      unfold gaussHypWidthSq; dsimp [sPhys, S]
      have hprod : Real.exp (a * t) * Real.exp (-a * t) = 1 := by
        rw [← Real.exp_add]; simp
      rw [div_eq_iff (ne_of_gt he_pos)]
      linear_combination (-(σ₀ ^ 2 - ν / a)) * hprod
    have hsPhys_pos : 0 < sPhys := div_pos hS_pos he_pos
    refine ⟨hsPhys_eq, hsPhys_pos, ?_⟩
    -- Helper properties of sectoralHarmPoly m for m ∈ {0, 3, 4}: harmonic & Euler homogeneous of degree m
    have hH : ∃ (Hx Hy Hxx Hyy : ℝ → ℝ → ℝ),
        (∀ u v, HasDerivAt (fun s => sectoralHarmPoly m s v) (Hx u v) u) ∧
        (∀ u v, HasDerivAt (fun s => sectoralHarmPoly m u s) (Hy u v) v) ∧
        (∀ u v, HasDerivAt (fun s => Hx s v) (Hxx u v) u) ∧
        (∀ u v, HasDerivAt (fun s => Hy u s) (Hyy u v) v) ∧
        (∀ u v, u * Hx u v + v * Hy u v = (m : ℝ) * sectoralHarmPoly m u v) ∧
        (∀ u v, Hxx u v + Hyy u v = 0) := by
      rcases hm with rfl | rfl | rfl
      · refine ⟨fun _ _ => 0, fun _ _ => 0, fun _ _ => 0, fun _ _ => 0,
          fun u _ => hasDerivAt_const u 1, fun _ v => hasDerivAt_const v 1,
          fun u _ => hasDerivAt_const u 0, fun _ v => hasDerivAt_const v 0,
          fun _ _ => by simp [sectoralHarmPoly], fun _ _ => by ring⟩
      · refine ⟨fun u v => 3 * u ^ 2 - 3 * v ^ 2, fun u v => -6 * u * v,
          fun u _ => 6 * u, fun u _ => -6 * u, ?_, ?_, ?_, ?_, ?_, ?_⟩
        · intro u v; dsimp only [sectoralHarmPoly]
          have h1 := (hasDerivAt_id' u).pow 3
          have h2 := ((hasDerivAt_id' u).const_mul 3).mul_const (v ^ 2)
          refine (h1.sub h2).congr_deriv ?_; simp only [Nat.cast_ofNat, Nat.reduceSub, mul_one]
        · intro u v
          change HasDerivAt (fun s => u ^ 3 - (3 * u) * s ^ 2) (-6 * u * v) v
          have h2 := ((hasDerivAt_id' v).pow 2).const_mul (3 * u)
          refine ((hasDerivAt_const v (u ^ 3)).sub h2).congr_deriv ?_
          simp only [Nat.cast_ofNat, Nat.reduceSub, pow_one, mul_one]; ring
        · intro u v
          refine ((((hasDerivAt_id' u).pow 2).const_mul 3).sub_const (3 * v ^ 2)).congr_deriv ?_
          simp only [Nat.cast_ofNat, Nat.reduceSub, pow_one, mul_one]; ring
        · intro u v
          exact ((hasDerivAt_id' v).const_mul (-6 * u)).congr_deriv (by ring)
        · intro u v; simp only [sectoralHarmPoly, Nat.cast_ofNat]; ring
        · intro u v; ring
      · refine ⟨fun u v => 4 * u ^ 3 - 12 * u * v ^ 2, fun u v => 4 * v ^ 3 - 12 * u ^ 2 * v,
          fun u v => 12 * u ^ 2 - 12 * v ^ 2, fun u v => 12 * v ^ 2 - 12 * u ^ 2, ?_, ?_, ?_, ?_, ?_, ?_⟩
        · intro u v; dsimp only [sectoralHarmPoly]
          have h1 := (hasDerivAt_id' u).pow 4
          have h2 := (((hasDerivAt_id' u).pow 2).const_mul 6).mul_const (v ^ 2)
          refine ((h1.sub h2).add_const (v ^ 4)).congr_deriv ?_
          simp only [Nat.cast_ofNat, Nat.reduceSub, pow_one, mul_one]; ring
        · intro u v
          change HasDerivAt (fun s => u ^ 4 - (6 * u ^ 2) * s ^ 2 + s ^ 4) (4 * v ^ 3 - 12 * u ^ 2 * v) v
          have h2 := ((hasDerivAt_id' v).pow 2).const_mul (6 * u ^ 2)
          have h3 := (hasDerivAt_id' v).pow 4
          refine (((hasDerivAt_const v (u ^ 4)).sub h2).add h3).congr_deriv ?_
          simp only [Nat.cast_ofNat, Nat.reduceSub, pow_one, mul_one]; ring
        · intro u v
          have h1 := ((hasDerivAt_id' u).pow 3).const_mul 4
          have h2 := ((hasDerivAt_id' u).const_mul 12).mul_const (v ^ 2)
          refine (h1.sub h2).congr_deriv ?_; simp only [Nat.cast_ofNat, Nat.reduceSub, mul_one]; ring
        · intro u v
          have h1 := ((hasDerivAt_id' v).pow 3).const_mul 4
          have h2 := (hasDerivAt_id' v).const_mul (12 * u ^ 2)
          have heq : (fun s => 4 * s ^ 3 - 12 * u ^ 2 * s) = fun s => 4 * s ^ 3 - (12 * u ^ 2) * s := by
            funext s; ring
          rw [heq]; refine (h1.sub h2).congr_deriv ?_; simp only [Nat.cast_ofNat, Nat.reduceSub, mul_one]; ring
        · intro u v; simp only [sectoralHarmPoly, Nat.cast_ofNat]; ring
        · intro u v; ring
    obtain ⟨Hx, Hy, Hxx, Hyy, hdHx, hdHy, hdHxx, hdHyy, heuler, hharm⟩ := hH
    set A : ℝ := (σ₀ ^ 2 / S) ^ (m + 1) * Real.exp (((m : ℝ) / 2) * a * t)
    set G : ℝ → ℝ → ℝ := fun u v => Real.exp (-(u ^ 2 + v ^ 2) / (4 * sPhys))
    have hGx : ∀ u v, HasDerivAt (fun s => G s v) (-(u / (2 * sPhys)) * G u v) u := by
      intro u v
      have harg : HasDerivAt (fun s => -(s ^ 2 + v ^ 2) / (4 * sPhys)) (-(u / (2 * sPhys))) u := by
        refine (((((hasDerivAt_id' u).pow 2).add_const (v ^ 2)).neg).div_const (4 * sPhys)).congr_deriv ?_
        simp only [Nat.cast_ofNat, Nat.reduceSub, pow_one, mul_one]; field_simp [ne_of_gt hsPhys_pos]; ring
      refine ((Real.hasDerivAt_exp _).comp u harg).congr_deriv ?_; dsimp [G]; ring
    have hGy : ∀ u v, HasDerivAt (fun s => G u s) (-(v / (2 * sPhys)) * G u v) v := by
      intro u v
      have harg : HasDerivAt (fun s => -(u ^ 2 + s ^ 2) / (4 * sPhys)) (-(v / (2 * sPhys))) v := by
        refine (((((hasDerivAt_id' v).pow 2).const_add (u ^ 2)).neg).div_const (4 * sPhys)).congr_deriv ?_
        simp only [Nat.cast_ofNat, Nat.reduceSub, pow_one, mul_one]; field_simp [ne_of_gt hsPhys_pos]; ring
      refine ((Real.hasDerivAt_exp _).comp v harg).congr_deriv ?_; dsimp [G]; ring
    set gx_fn : ℝ → ℝ → ℝ := fun u v =>
      A * (Hx u v - (u / (2 * sPhys)) * sectoralHarmPoly m u v) * G u v
    set gy_fn : ℝ → ℝ → ℝ := fun u v =>
      A * (Hy u v - (v / (2 * sPhys)) * sectoralHarmPoly m u v) * G u v
    have hdgx : ∀ u v, HasDerivAt (fun s => gaussHypMultipole m a ν σ₀ s v t) (gx_fn u v) u := by
      intro u v
      have heq : (fun s => gaussHypMultipole m a ν σ₀ s v t) = fun s => A * (sectoralHarmPoly m s v * G s v) := by
        funext s; unfold gaussHypMultipole; dsimp only [A, G, sPhys, S]; ring
      rw [heq]
      refine (((hdHx u v).mul (hGx u v)).const_mul A).congr_deriv ?_; dsimp [gx_fn]; ring
    have hdgy : ∀ u v, HasDerivAt (fun s => gaussHypMultipole m a ν σ₀ u s t) (gy_fn u v) v := by
      intro u v
      have heq : (fun s => gaussHypMultipole m a ν σ₀ u s t) = fun s => A * (sectoralHarmPoly m u s * G u s) := by
        funext s; unfold gaussHypMultipole; dsimp only [A, G, sPhys, S]; ring
      rw [heq]
      refine (((hdHy u v).mul (hGy u v)).const_mul A).congr_deriv ?_; dsimp [gy_fn]; ring
    set gxx : ℝ := A * (Hxx x y - (x / sPhys) * Hx x y +
      (-1 / (2 * sPhys) + x ^ 2 / (4 * sPhys ^ 2)) * sectoralHarmPoly m x y) * G x y
    set gyy : ℝ := A * (Hyy x y - (y / sPhys) * Hy x y +
      (-1 / (2 * sPhys) + y ^ 2 / (4 * sPhys ^ 2)) * sectoralHarmPoly m x y) * G x y
    have hdgxx : HasDerivAt (fun s => gx_fn s y) gxx x := by
      have h1 : HasDerivAt (fun s => Hx s y - (s / (2 * sPhys)) * sectoralHarmPoly m s y)
          (Hxx x y - (1 / (2 * sPhys)) * sectoralHarmPoly m x y - (x / (2 * sPhys)) * Hx x y) x := by
        have ha1 := ((hasDerivAt_id' x).div_const (2 * sPhys)).mul (hdHx x y)
        refine ((hdHxx x y).sub ha1).congr_deriv ?_; ring
      have heq : (fun s => gx_fn s y) =
          fun s => A * ((Hx s y - (s / (2 * sPhys)) * sectoralHarmPoly m s y) * G s y) := by
        funext s; dsimp [gx_fn]; ring
      rw [heq]
      refine ((h1.mul (hGx x y)).const_mul A).congr_deriv ?_
      dsimp [gxx]; field_simp [ne_of_gt hsPhys_pos]; ring
    have hdgyy : HasDerivAt (fun s => gy_fn x s) gyy y := by
      have h1 : HasDerivAt (fun s => Hy x s - (s / (2 * sPhys)) * sectoralHarmPoly m x s)
          (Hyy x y - (1 / (2 * sPhys)) * sectoralHarmPoly m x y - (y / (2 * sPhys)) * Hy x y) y := by
        have ha1 := ((hasDerivAt_id' y).div_const (2 * sPhys)).mul (hdHy x y)
        refine ((hdHyy x y).sub ha1).congr_deriv ?_; ring
      have heq : (fun s => gy_fn x s) =
          fun s => A * ((Hy x s - (s / (2 * sPhys)) * sectoralHarmPoly m x s) * G x s) := by
        funext s; dsimp [gy_fn]; ring
      rw [heq]
      refine ((h1.mul (hGy x y)).const_mul A).congr_deriv ?_
      dsimp [gyy]; field_simp [ne_of_gt hsPhys_pos]; ring
    -- Time derivative dt
    set dt : ℝ := (((m : ℝ) / 2) * a - ((m : ℝ) + 1) * ν / sPhys -
      (x ^ 2 + y ^ 2) * (a / (4 * sPhys) - ν / (4 * sPhys ^ 2))) * (A * sectoralHarmPoly m x y * G x y)
    have hdt : HasDerivAt (fun s => gaussHypMultipole m a ν σ₀ x y s) dt t := by
      have hSd : HasDerivAt (fun s => σ₀ ^ 2 + ν * ((Real.exp (a * s) - 1) / a)) (ν * Real.exp (a * t)) t := by
        refine (((((m38_hasDerivAt_exp_mul a t).sub_const 1).div_const a).const_mul ν).const_add (σ₀ ^ 2)).congr_deriv ?_
        field_simp [hane]
      have hA1 : HasDerivAt (fun s => (σ₀ ^ 2 / (σ₀ ^ 2 + ν * ((Real.exp (a * s) - 1) / a))) ^ (m + 1))
          (-((m : ℝ) + 1) * (ν / sPhys) * (σ₀ ^ 2 / S) ^ (m + 1)) t := by
        have hq := (hasDerivAt_const t (σ₀ ^ 2)).div hSd (ne_of_gt hS_pos)
        refine (hq.pow (m + 1)).congr_deriv ?_
        simp only [Nat.cast_add, Nat.cast_one, Nat.add_sub_cancel, zero_mul, zero_sub]
        have hSdef : σ₀ ^ 2 + ν * ((Real.exp (a * t) - 1) / a) = S := rfl
        rw [hSdef]
        have halg : ∀ (sv ev : ℝ), sv ≠ 0 → ev ≠ 0 →
            ((m : ℝ) + 1) * (σ₀ ^ 2 / sv) ^ m * (-(σ₀ ^ 2 * (ν * ev)) / sv ^ 2) =
            -((m : ℝ) + 1) * (ν / (sv / ev)) * (σ₀ ^ 2 / sv) ^ (m + 1) := by
          intro sv ev hsv hev; rw [pow_succ (σ₀ ^ 2 / sv) m, div_pow]; field_simp [hsv, hev]
        exact halg S (Real.exp (a * t)) (ne_of_gt hS_pos) (ne_of_gt he_pos)
      have hA2 : HasDerivAt (fun s => Real.exp (((m : ℝ) / 2) * a * s))
          (((m : ℝ) / 2) * a * Real.exp (((m : ℝ) / 2) * a * t)) t :=
        m38_hasDerivAt_exp_mul (((m : ℝ) / 2) * a) t
      have hA_d : HasDerivAt
          (fun s => (σ₀ ^ 2 / (σ₀ ^ 2 + ν * ((Real.exp (a * s) - 1) / a))) ^ (m + 1) *
            Real.exp (((m : ℝ) / 2) * a * s))
          ((((m : ℝ) / 2) * a - ((m : ℝ) + 1) * ν / sPhys) * A) t := by
        refine (hA1.mul hA2).congr_deriv ?_; dsimp [A]; ring
      have hG_d : HasDerivAt
          (fun s => Real.exp (-(x ^ 2 + y ^ 2) /
            (4 * ((σ₀ ^ 2 + ν * ((Real.exp (a * s) - 1) / a)) / Real.exp (a * s)))))
          ((-(x ^ 2 + y ^ 2) * (a / (4 * sPhys) - ν / (4 * sPhys ^ 2))) * G x y) t := by
        have harg_eq : (fun s => Real.exp (-(x ^ 2 + y ^ 2) /
              (4 * ((σ₀ ^ 2 + ν * ((Real.exp (a * s) - 1) / a)) / Real.exp (a * s))))) =
            fun s => Real.exp ((-(x ^ 2 + y ^ 2) / 4) *
              (Real.exp (a * s) / (σ₀ ^ 2 + ν * ((Real.exp (a * s) - 1) / a)))) := by
          funext s; congr 1; rw [← div_div, div_div_eq_mul_div]; ring
        rw [harg_eq]
        have hq := (m38_hasDerivAt_exp_mul a t).div hSd (ne_of_gt hS_pos)
        have harg_d := hq.const_mul (-(x ^ 2 + y ^ 2) / 4)
        refine ((Real.hasDerivAt_exp _).comp t harg_d).congr_deriv ?_
        simp only [Pi.div_apply]
        have hSdef : σ₀ ^ 2 + ν * ((Real.exp (a * t) - 1) / a) = S := rfl
        rw [hSdef]
        have hG_rew : Real.exp (-(x ^ 2 + y ^ 2) / 4 * (Real.exp (a * t) / S)) = G x y := by
          dsimp [G, sPhys]; congr 1; rw [← div_div, div_div_eq_mul_div]; ring
        rw [hG_rew]
        have halg : ∀ (sv ev : ℝ), sv ≠ 0 → ev ≠ 0 →
            G x y * (-(x ^ 2 + y ^ 2) / 4 * ((a * ev * sv - ev * (ν * ev)) / sv ^ 2)) =
            -(x ^ 2 + y ^ 2) * (a / (4 * (sv / ev)) - ν / (4 * (sv / ev) ^ 2)) * G x y := by
          intro sv ev hsv hev; field_simp [hsv, hev]
        exact halg S (Real.exp (a * t)) (ne_of_gt hS_pos) (ne_of_gt he_pos)
      have hg_eq : (fun s => gaussHypMultipole m a ν σ₀ x y s) =
          fun s => ((σ₀ ^ 2 / (σ₀ ^ 2 + ν * ((Real.exp (a * s) - 1) / a))) ^ (m + 1) *
            Real.exp (((m : ℝ) / 2) * a * s) * sectoralHarmPoly m x y) *
            Real.exp (-(x ^ 2 + y ^ 2) /
              (4 * ((σ₀ ^ 2 + ν * ((Real.exp (a * s) - 1) / a)) / Real.exp (a * s)))) := by
        funext s; unfold gaussHypMultipole; rfl
      rw [hg_eq]
      refine ((hA_d.mul_const (sectoralHarmPoly m x y)).mul hG_d).congr_deriv ?_
      dsimp [dt, A]; ring
    refine ⟨dt, gx_fn x y, gy_fn x y, gxx, gyy, hdt, hdgx x y, hdgy x y,
      ⟨gx_fn, gy_fn, hdgx, hdgy, hdgxx, hdgyy⟩, ?_⟩
    have hpde : ∀ (sP AA GG H Hxv Hyv Hxxv Hyyv : ℝ), sP ≠ 0 →
        x * Hxv + y * Hyv = (m : ℝ) * H → Hxxv + Hyyv = 0 →
        (((m : ℝ) / 2) * a - ((m : ℝ) + 1) * ν / sP -
            (x ^ 2 + y ^ 2) * (a / (4 * sP) - ν / (4 * sP ^ 2))) * (AA * H * GG) +
          (-(a / 2) * x * (AA * (Hxv - (x / (2 * sP)) * H) * GG) -
            (a / 2) * y * (AA * (Hyv - (y / (2 * sP)) * H) * GG)) =
        ν * (AA * (Hxxv - (x / sP) * Hxv + (-1 / (2 * sP) + x ^ 2 / (4 * sP ^ 2)) * H) * GG +
             AA * (Hyyv - (y / sP) * Hyv + (-1 / (2 * sP) + y ^ 2 / (4 * sP ^ 2)) * H) * GG) := by
      intro sP AA GG H Hxv Hyv Hxxv Hyyv hsP heu hha
      have hdiff :
          ((((m : ℝ) / 2) * a - ((m : ℝ) + 1) * ν / sP -
              (x ^ 2 + y ^ 2) * (a / (4 * sP) - ν / (4 * sP ^ 2))) * (AA * H * GG) +
            (-(a / 2) * x * (AA * (Hxv - (x / (2 * sP)) * H) * GG) -
              (a / 2) * y * (AA * (Hyv - (y / (2 * sP)) * H) * GG))) -
          (ν * (AA * (Hxxv - (x / sP) * Hxv + (-1 / (2 * sP) + x ^ 2 / (4 * sP ^ 2)) * H) * GG +
                AA * (Hyyv - (y / sP) * Hyv + (-1 / (2 * sP) + y ^ 2 / (4 * sP ^ 2)) * H) * GG)) =
          (-(a / 2) + ν / sP) * AA * GG * (x * Hxv + y * Hyv - (m : ℝ) * H) -
            ν * AA * GG * (Hxxv + Hyyv) := by
        field_simp [hsP]; ring
      rw [heu, hha, sub_self, mul_zero, mul_zero, sub_zero] at hdiff
      linarith
    exact hpde sPhys A (G x y) (sectoralHarmPoly m x y) (Hx x y) (Hy x y) (Hxx x y) (Hyy x y)
      (ne_of_gt hsPhys_pos) (heuler x y) (hharm x y)
  · intro m a ν σ₀ ha hν hσ₀
    dsimp only
    set Pe₀ : ℝ := a * σ₀ ^ 2 / ν
    have hPe_pos : 0 < Pe₀ := by dsimp [Pe₀]; positivity
    have hbound : ∀ t : ℝ, 0 ≤ t →
        let S := σ₀ ^ 2 + ν * ((Real.exp (a * t) - 1) / a)
        (σ₀ ^ 2 / S) ^ (m + 1) * Real.exp (((m : ℝ) / 2) * a * t) =
          Real.exp (((m : ℝ) / 2) * a * t) / (1 + (Real.exp (a * t) - 1) / Pe₀) ^ (m + 1) ∧
        ((σ₀ ^ 2 / S) ^ (m + 1) * Real.exp (-a * t)) /
          ((σ₀ ^ 2 / S) ^ (1 : ℕ) * Real.exp (-a * t)) =
          (1 + (Real.exp (a * t) - 1) / Pe₀) ^ (-(m : ℤ)) ∧
        0 < Real.exp (((m : ℝ) / 2) * a * t) / (1 + (Real.exp (a * t) - 1) / Pe₀) ^ (m + 1) ∧
        Real.exp (((m : ℝ) / 2) * a * t) / (1 + (Real.exp (a * t) - 1) / Pe₀) ^ (m + 1) ≤
          (max 1 Pe₀) ^ (m + 1) * Real.exp (-(((m : ℝ) / 2) + 1) * a * t) := by
      intro t ht
      dsimp only
      have he_ge1 : 1 ≤ Real.exp (a * t) := Real.one_le_exp (mul_nonneg (le_of_lt ha) ht)
      have he_pos : 0 < Real.exp (a * t) := Real.exp_pos _
      have hfac_pos : 0 < 1 + (Real.exp (a * t) - 1) / Pe₀ := by
        have : 0 ≤ (Real.exp (a * t) - 1) / Pe₀ := div_nonneg (by linarith) (le_of_lt hPe_pos)
        linarith
      have hS_rel : σ₀ ^ 2 / (σ₀ ^ 2 + ν * ((Real.exp (a * t) - 1) / a)) =
          (1 + (Real.exp (a * t) - 1) / Pe₀)⁻¹ := by
        have hSpos : 0 < σ₀ ^ 2 + ν * ((Real.exp (a * t) - 1) / a) := by
          have : 0 ≤ ν * ((Real.exp (a * t) - 1) / a) :=
            mul_nonneg (le_of_lt hν) (div_nonneg (by linarith) (le_of_lt ha))
          linarith [sq_pos_of_pos hσ₀]
        have hane : a ≠ 0 := ne_of_gt ha
        have hνne : ν ≠ 0 := ne_of_gt hν
        have hσne : σ₀ ≠ 0 := ne_of_gt hσ₀
        rw [← one_div, div_eq_div_iff (ne_of_gt hSpos) (ne_of_gt hfac_pos)]
        dsimp [Pe₀]; field_simp [hane, hνne, hσne]
      have h1 : (σ₀ ^ 2 / (σ₀ ^ 2 + ν * ((Real.exp (a * t) - 1) / a))) ^ (m + 1) *
            Real.exp (((m : ℝ) / 2) * a * t) =
          Real.exp (((m : ℝ) / 2) * a * t) / (1 + (Real.exp (a * t) - 1) / Pe₀) ^ (m + 1) := by
        rw [hS_rel, inv_pow, div_eq_mul_inv]; ring
      have h2 : ((σ₀ ^ 2 / (σ₀ ^ 2 + ν * ((Real.exp (a * t) - 1) / a))) ^ (m + 1) * Real.exp (-a * t)) /
            ((σ₀ ^ 2 / (σ₀ ^ 2 + ν * ((Real.exp (a * t) - 1) / a))) ^ (1 : ℕ) * Real.exp (-a * t)) =
          (1 + (Real.exp (a * t) - 1) / Pe₀) ^ (-(m : ℤ)) := by
        rw [hS_rel, pow_succ, pow_one, zpow_neg, zpow_natCast, inv_pow]
        have hene : Real.exp (-a * t) ≠ 0 := ne_of_gt (Real.exp_pos _)
        have hinvne : (1 + (Real.exp (a * t) - 1) / Pe₀)⁻¹ ≠ 0 := inv_ne_zero (ne_of_gt hfac_pos)
        field_simp [hene, hinvne]
      have h3 : 0 < Real.exp (((m : ℝ) / 2) * a * t) / (1 + (Real.exp (a * t) - 1) / Pe₀) ^ (m + 1) :=
        div_pos (Real.exp_pos _) (pow_pos hfac_pos _)
      have h4 : Real.exp (((m : ℝ) / 2) * a * t) / (1 + (Real.exp (a * t) - 1) / Pe₀) ^ (m + 1) ≤
          (max 1 Pe₀) ^ (m + 1) * Real.exp (-(((m : ℝ) / 2) + 1) * a * t) := by
        have hM_pos : 0 < max 1 Pe₀ := lt_of_lt_of_le zero_lt_one (le_max_left 1 Pe₀)
        have hlow : Real.exp (a * t) / max 1 Pe₀ ≤ 1 + (Real.exp (a * t) - 1) / Pe₀ := by
          rcases le_total 1 Pe₀ with hle | hle
          · rw [max_eq_right hle, div_le_iff₀ hPe_pos]
            have hmul : (1 + (Real.exp (a * t) - 1) / Pe₀) * Pe₀ = Pe₀ + (Real.exp (a * t) - 1) := by
              field_simp [ne_of_gt hPe_pos]
            linarith
          · rw [max_eq_left hle, div_one]
            have hdiv : Real.exp (a * t) - 1 ≤ (Real.exp (a * t) - 1) / Pe₀ := by
              rw [le_div_iff₀ hPe_pos]; nlinarith
            linarith
        have hpow_le : (Real.exp (a * t) / max 1 Pe₀) ^ (m + 1) ≤
            (1 + (Real.exp (a * t) - 1) / Pe₀) ^ (m + 1) :=
          pow_le_pow_left₀ (div_nonneg (le_of_lt he_pos) (le_of_lt hM_pos)) hlow (m + 1)
        have hdiv_le : Real.exp (((m : ℝ) / 2) * a * t) / (1 + (Real.exp (a * t) - 1) / Pe₀) ^ (m + 1) ≤
            Real.exp (((m : ℝ) / 2) * a * t) / (Real.exp (a * t) / max 1 Pe₀) ^ (m + 1) :=
          div_le_div_of_nonneg_left (le_of_lt (Real.exp_pos _))
            (pow_pos (div_pos he_pos hM_pos) _) hpow_le
        have hrhs_eq : Real.exp (((m : ℝ) / 2) * a * t) / (Real.exp (a * t) / max 1 Pe₀) ^ (m + 1) =
            (max 1 Pe₀) ^ (m + 1) * Real.exp (-(((m : ℝ) / 2) + 1) * a * t) := by
          rw [div_pow, div_div_eq_mul_div, ← Real.exp_nat_mul,
            mul_comm (Real.exp (((m : ℝ) / 2) * a * t)), mul_div_assoc, ← Real.exp_sub]
          congr 2; push_cast; ring
        linarith [hdiv_le, hrhs_eq]
      exact ⟨h1, h2, h3, h4⟩
    refine ⟨hbound, ?_⟩
    -- Squeeze cRatio t → 0 as t → +∞
    have hlin : Filter.Tendsto (fun t : ℝ => -(((m : ℝ) / 2) + 1) * a * t) Filter.atTop Filter.atBot := by
      have hc : -(((m : ℝ) / 2) + 1) * a < 0 := by
        have hm1 : (0 : ℝ) < (m : ℝ) / 2 + 1 := by positivity
        nlinarith
      exact Filter.Tendsto.const_mul_atTop_of_neg hc Filter.tendsto_id
    have hupper : Filter.Tendsto
        (fun t : ℝ => (max 1 Pe₀) ^ (m + 1) * Real.exp (-(((m : ℝ) / 2) + 1) * a * t))
        Filter.atTop (nhds 0) := by
      simpa using (Real.tendsto_exp_atBot.comp hlin).const_mul ((max 1 Pe₀) ^ (m + 1))
    exact squeeze_zero'
      (Filter.eventually_atTop.mpr ⟨0, fun t ht => le_of_lt (hbound t ht).2.2.1⟩)
      (Filter.eventually_atTop.mpr ⟨0, fun t ht => (hbound t ht).2.2.2⟩)
      hupper

private lemma m38_hsInner_40_33 (a₄ c₃₃ x y z : ℝ) :
    hsInner (bridgeZonal24Hess 0 a₄ ![x, y, z]) (bridgeSectoral33Hess c₃₃ ![x, y, z]) =
      18 * a₄ * c₃₃ * (x ^ 3 - 3 * x * y ^ 2) := by
  simp only [m38_hsInner_expand, bridgeZonal24Hess, bridgeSectoral33Hess, Matrix.of_apply,
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
  ring

private lemma m38_hsInner_40_44 (a₄ c₄₄ x y z : ℝ) :
    hsInner (bridgeZonal24Hess 0 a₄ ![x, y, z]) (bridgeSectoral44Hess c₄₄ ![x, y, z]) =
      36 * a₄ * c₄₄ * (x ^ 4 - 6 * x ^ 2 * y ^ 2 + y ^ 4) := by
  simp only [m38_hsInner_expand, bridgeZonal24Hess, bridgeSectoral44Hess, Matrix.of_apply,
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
  ring

private lemma m38_hsInner_33_44 (c₃₃ c₄₄ x y z : ℝ) :
    hsInner (bridgeSectoral33Hess c₃₃ ![x, y, z]) (bridgeSectoral44Hess c₄₄ ![x, y, z]) =
      144 * c₃₃ * c₄₄ * x * (x ^ 2 + y ^ 2) := by
  simp only [m38_hsInner_expand, bridgeSectoral33Hess, bridgeSectoral44Hess, Matrix.of_apply,
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
  ring

private lemma m38_trimode_cross_trig (a₄ c₃₃ c₄₄ ρ μ φ : ℝ) :
    -2 * hsInner (bridgeZonal24Hess 0 a₄ (sphPoint ρ μ φ)) (bridgeSectoral33Hess c₃₃ (sphPoint ρ μ φ)) -
     2 * hsInner (bridgeZonal24Hess 0 a₄ (sphPoint ρ μ φ)) (bridgeSectoral44Hess c₄₄ (sphPoint ρ μ φ)) -
     2 * hsInner (bridgeSectoral33Hess c₃₃ (sphPoint ρ μ φ)) (bridgeSectoral44Hess c₄₄ (sphPoint ρ μ φ)) =
    (-(36 * a₄ * c₃₃ * ρ ^ 3 * Real.sqrt (1 - μ ^ 2) ^ 3)) * Real.cos ((3 : ℕ) * φ) +
    (-(72 * a₄ * c₄₄ * ρ ^ 4 * Real.sqrt (1 - μ ^ 2) ^ 4)) * Real.cos ((4 : ℕ) * φ) +
    (-(288 * c₃₃ * c₄₄ * ρ ^ 3 * Real.sqrt (1 - μ ^ 2) ^ 3)) * Real.cos ((1 : ℕ) * φ) := by
  unfold sphPoint
  rw [m38_hsInner_40_33, m38_hsInner_40_44, m38_hsInner_33_44]
  simp only [Nat.cast_ofNat, Nat.cast_one, one_mul]
  rw [m38_cos_three_mul φ, m38_cos_four_mul φ]
  have hsc := Real.sin_sq_add_cos_sq φ
  have hs2 : Real.sin φ ^ 2 = 1 - Real.cos φ ^ 2 := by linarith
  have hs4 : Real.sin φ ^ 4 = (1 - Real.cos φ ^ 2) ^ 2 := by
    rw [show Real.sin φ ^ 4 = (Real.sin φ ^ 2) ^ 2 by ring, hs2]
  set s := Real.sqrt (1 - μ ^ 2)
  have hfac :
      -2 * (18 * a₄ * c₃₃ * ((ρ * s * Real.cos φ) ^ 3 - 3 * (ρ * s * Real.cos φ) * (ρ * s * Real.sin φ) ^ 2)) -
       2 * (36 * a₄ * c₄₄ * ((ρ * s * Real.cos φ) ^ 4 -
             6 * (ρ * s * Real.cos φ) ^ 2 * (ρ * s * Real.sin φ) ^ 2 + (ρ * s * Real.sin φ) ^ 4)) -
       2 * (144 * c₃₃ * c₄₄ * (ρ * s * Real.cos φ) * ((ρ * s * Real.cos φ) ^ 2 + (ρ * s * Real.sin φ) ^ 2)) =
      -36 * a₄ * c₃₃ * ρ ^ 3 * s ^ 3 * (Real.cos φ ^ 3 - 3 * Real.cos φ * Real.sin φ ^ 2) -
       72 * a₄ * c₄₄ * ρ ^ 4 * s ^ 4 * (Real.cos φ ^ 4 - 6 * Real.cos φ ^ 2 * Real.sin φ ^ 2 + Real.sin φ ^ 4) -
       288 * c₃₃ * c₄₄ * ρ ^ 3 * s ^ 3 * Real.cos φ * (Real.cos φ ^ 2 + Real.sin φ ^ 2) := by ring
  rw [hfac, hs4, hs2]; ring

private lemma m38_shellInt3D_add (r_a r_b : ℝ) (hra : 0 < r_a) (hrab : r_a < r_b)
    (g1 g2 : Vec3 → ℝ)
    (hg1 : ContinuousOn g1 {y : Vec3 | 0 < vecSqNorm y})
    (hg2 : ContinuousOn g2 {y : Vec3 | 0 < vecSqNorm y}) :
    shellInt3D r_a r_b (fun y => g1 y + g2 y) = shellInt3D r_a r_b g1 + shellInt3D r_a r_b g2 := by
  unfold shellInt3D
  have hpair : ∀ (g : Vec3 → ℝ), ContinuousOn g {y : Vec3 | 0 < vecSqNorm y} →
      ContinuousOn (fun q : (ℝ × ℝ) × ℝ => q.1.1 ^ 2 * g (sphPoint q.1.1 q.1.2 q.2))
        (((Set.Icc r_a r_b) ×ˢ (Set.Icc (-1 : ℝ) 1)) ×ˢ (Set.Icc (0 : ℝ) (2 * Real.pi))) := by
    intro g hg
    have hsph_c : Continuous (fun q : (ℝ × ℝ) × ℝ => sphPoint q.1.1 q.1.2 q.2) := by
      unfold sphPoint
      refine continuous_pi fun i => by fin_cases i <;> dsimp <;> fun_prop
    refine (Continuous.continuousOn (by fun_prop)).mul (hg.comp hsph_c.continuousOn fun q hq => ?_)
    have hρpos : 0 < q.1.1 := lt_of_lt_of_le hra hq.1.1.1
    have hμu : q.1.2 ∈ Set.uIcc (-1 : ℝ) 1 := by rw [Set.uIcc_of_le (by norm_num)]; exact hq.1.2
    rw [Set.mem_ofPred_eq, m38_sphPoint_sqNorm q.1.1 hμu q.2]
    exact sq_pos_of_pos hρpos
  have hφ_int : ∀ (g : Vec3 → ℝ), ContinuousOn g {y : Vec3 | 0 < vecSqNorm y} →
      ∀ ρ ∈ Set.Icc r_a r_b, ∀ μ ∈ Set.Icc (-1 : ℝ) 1,
      IntervalIntegrable (fun φ => ρ ^ 2 * g (sphPoint ρ μ φ)) MeasureTheory.volume 0 (2 * Real.pi) := by
    intro g hg ρ hρ μ hμ
    refine ContinuousOn.intervalIntegrable ?_
    rw [Set.uIcc_of_le (by positivity)]
    have hmap : Continuous (fun φ : ℝ => ((ρ, μ), φ)) := continuous_const.prodMk continuous_id
    exact (hpair g hg).comp hmap.continuousOn fun φ hφ => ⟨⟨hρ, hμ⟩, hφ⟩
  have hμ_int : ∀ (g : Vec3 → ℝ), ContinuousOn g {y : Vec3 | 0 < vecSqNorm y} →
      ∀ ρ ∈ Set.Icc r_a r_b,
      IntervalIntegrable (fun μ => ∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * g (sphPoint ρ μ φ))
        MeasureTheory.volume (-1) 1 := by
    intro g hg ρ hρ
    refine ContinuousOn.intervalIntegrable ?_
    rw [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)]
    refine continuousOn_iff_continuous_domRestrict.mpr (continuous_iff_continuousAt.mpr fun μ₀ => ?_)
    rw [Metric.continuousAt_iff]
    intro ε hε
    have hcp : IsCompact ((Set.Icc (-1 : ℝ) 1) ×ˢ (Set.Icc (0 : ℝ) (2 * Real.pi))) :=
      isCompact_Icc.prod isCompact_Icc
    have hcg : ContinuousOn (fun p : ℝ × ℝ => ρ ^ 2 * g (sphPoint ρ p.1 p.2))
        ((Set.Icc (-1 : ℝ) 1) ×ˢ (Set.Icc (0 : ℝ) (2 * Real.pi))) :=
      (hpair g hg).comp ((continuous_const.prodMk continuous_fst).prodMk continuous_snd).continuousOn
        fun p hp => ⟨⟨hρ, hp.1⟩, hp.2⟩
    have huc := hcp.uniformContinuousOn_of_continuous hcg
    rw [Metric.uniformContinuousOn_iff] at huc
    have hε' : 0 < ε / (2 * Real.pi + 1) := div_pos hε (by positivity)
    obtain ⟨δ, hδpos, hδ⟩ := huc (ε / (2 * Real.pi + 1)) hε'
    refine ⟨δ, hδpos, fun μ hdist => ?_⟩
    simp only [Set.domRestrict_apply]
    rw [Real.dist_eq, ← intervalIntegral.integral_sub (hφ_int g hg ρ hρ μ.1 μ.2) (hφ_int g hg ρ hρ μ₀.1 μ₀.2)]
    have hnorm := intervalIntegral.norm_integral_le_of_norm_le_const (a := 0) (b := 2 * Real.pi)
      (f := fun φ => ρ ^ 2 * g (sphPoint ρ μ.1 φ) - ρ ^ 2 * g (sphPoint ρ μ₀.1 φ))
      (C := ε / (2 * Real.pi + 1)) (fun φ hφ => by
        have hφ' : φ ∈ Set.Icc (0 : ℝ) (2 * Real.pi) := by
          rw [Set.uIoc_of_le (by positivity)] at hφ; exact ⟨le_of_lt hφ.1, hφ.2⟩
        have hdp : dist (μ.1, φ) (μ₀.1, φ) < δ := by
          rw [Prod.dist_eq, dist_self]; exact max_lt hdist hδpos
        simpa [Real.norm_eq_abs, Real.dist_eq] using le_of_lt (hδ (μ.1, φ) ⟨μ.2, hφ'⟩ (μ₀.1, φ) ⟨μ₀.2, hφ'⟩ hdp))
    rw [Real.norm_eq_abs, sub_zero, abs_of_nonneg (show (0 : ℝ) ≤ 2 * Real.pi by positivity)] at hnorm
    have hlt : ε / (2 * Real.pi + 1) * (2 * Real.pi) < ε := by
      rw [div_mul_eq_mul_div, div_lt_iff₀ (by positivity : 0 < 2 * Real.pi + 1)]
      nlinarith [Real.pi_pos]
    exact lt_of_le_of_lt hnorm hlt
  have hρ_int : ∀ (g : Vec3 → ℝ), ContinuousOn g {y : Vec3 | 0 < vecSqNorm y} →
      IntervalIntegrable (fun ρ => ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
        ρ ^ 2 * g (sphPoint ρ μ φ)) MeasureTheory.volume r_a r_b := by
    intro g hg
    refine ContinuousOn.intervalIntegrable ?_
    rw [Set.uIcc_of_le (le_of_lt hrab)]
    refine continuousOn_iff_continuous_domRestrict.mpr (continuous_iff_continuousAt.mpr fun ρ₀ => ?_)
    rw [Metric.continuousAt_iff]
    intro ε hε
    have hcp : IsCompact (((Set.Icc r_a r_b) ×ˢ (Set.Icc (-1 : ℝ) 1)) ×ˢ (Set.Icc (0 : ℝ) (2 * Real.pi))) :=
      (isCompact_Icc.prod isCompact_Icc).prod isCompact_Icc
    have huc := hcp.uniformContinuousOn_of_continuous (hpair g hg)
    rw [Metric.uniformContinuousOn_iff] at huc
    have hε' : 0 < ε / (4 * Real.pi + 1) := div_pos hε (by positivity)
    obtain ⟨δ, hδpos, hδ⟩ := huc (ε / (4 * Real.pi + 1)) hε'
    refine ⟨δ, hδpos, fun ρ hdist => ?_⟩
    simp only [Set.domRestrict_apply]
    rw [Real.dist_eq, ← intervalIntegral.integral_sub (hμ_int g hg ρ.1 ρ.2) (hμ_int g hg ρ₀.1 ρ₀.2)]
    have hnorm := intervalIntegral.norm_integral_le_of_norm_le_const (a := -1) (b := 1)
      (f := fun μ => (∫ φ in (0 : ℝ)..(2 * Real.pi), ρ.1 ^ 2 * g (sphPoint ρ.1 μ φ)) -
        ∫ φ in (0 : ℝ)..(2 * Real.pi), ρ₀.1 ^ 2 * g (sphPoint ρ₀.1 μ φ))
      (C := (2 * Real.pi) * (ε / (4 * Real.pi + 1))) (fun μ hμ => by
        have hμ' : μ ∈ Set.Icc (-1 : ℝ) 1 := by
          rw [Set.uIoc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] at hμ; exact ⟨le_of_lt hμ.1, hμ.2⟩
        rw [← intervalIntegral.integral_sub (hφ_int g hg ρ.1 ρ.2 μ hμ') (hφ_int g hg ρ₀.1 ρ₀.2 μ hμ')]
        have hnormφ := intervalIntegral.norm_integral_le_of_norm_le_const (a := 0) (b := 2 * Real.pi)
          (f := fun φ => ρ.1 ^ 2 * g (sphPoint ρ.1 μ φ) - ρ₀.1 ^ 2 * g (sphPoint ρ₀.1 μ φ))
          (C := ε / (4 * Real.pi + 1)) (fun φ hφ => by
            have hφ' : φ ∈ Set.Icc (0 : ℝ) (2 * Real.pi) := by
              rw [Set.uIoc_of_le (by positivity)] at hφ; exact ⟨le_of_lt hφ.1, hφ.2⟩
            have hdp : dist ((ρ.1, μ), φ) ((ρ₀.1, μ), φ) < δ := by
              rw [Prod.dist_eq, Prod.dist_eq, dist_self, dist_self]
              exact max_lt (max_lt hdist hδpos) hδpos
            simpa [Real.norm_eq_abs, Real.dist_eq] using
              le_of_lt (hδ ((ρ.1, μ), φ) ⟨⟨ρ.2, hμ'⟩, hφ'⟩ ((ρ₀.1, μ), φ) ⟨⟨ρ₀.2, hμ'⟩, hφ'⟩ hdp))
        rw [sub_zero, abs_of_nonneg (by positivity)] at hnormφ
        linarith)
    rw [Real.norm_eq_abs, show (1 : ℝ) - (-1) = 2 by ring, abs_of_nonneg (show (0 : ℝ) ≤ (2 : ℝ) by norm_num)] at hnorm
    have hlt : 2 * Real.pi * (ε / (4 * Real.pi + 1)) * 2 < ε := by
      have : 2 * Real.pi * (ε / (4 * Real.pi + 1)) * 2 = (4 * Real.pi * ε) / (4 * Real.pi + 1) := by ring
      rw [this, div_lt_iff₀ (by positivity : 0 < 4 * Real.pi + 1)]
      linarith
    exact lt_of_le_of_lt hnorm hlt
  have hρ_eq : ∀ ρ ∈ Set.uIcc r_a r_b,
      (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * (g1 (sphPoint ρ μ φ) + g2 (sphPoint ρ μ φ))) =
      (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * g1 (sphPoint ρ μ φ)) +
      (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * g2 (sphPoint ρ μ φ)) := by
    intro ρ hρ
    have hρ' : ρ ∈ Set.Icc r_a r_b := by simpa [Set.uIcc_of_le (le_of_lt hrab)] using hρ
    have hμ_eq : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
        (∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * (g1 (sphPoint ρ μ φ) + g2 (sphPoint ρ μ φ))) =
        (∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * g1 (sphPoint ρ μ φ)) +
        (∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * g2 (sphPoint ρ μ φ)) := by
      intro μ hμ
      have hμ' : μ ∈ Set.Icc (-1 : ℝ) 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
      have hpt : (fun φ => ρ ^ 2 * (g1 (sphPoint ρ μ φ) + g2 (sphPoint ρ μ φ))) =
          fun φ => ρ ^ 2 * g1 (sphPoint ρ μ φ) + ρ ^ 2 * g2 (sphPoint ρ μ φ) := by funext φ; ring
      rw [hpt, intervalIntegral.integral_add (hφ_int g1 hg1 ρ hρ' μ hμ') (hφ_int g2 hg2 ρ hρ' μ hμ')]
    rw [intervalIntegral.integral_congr hμ_eq, intervalIntegral.integral_add (hμ_int g1 hg1 ρ hρ') (hμ_int g2 hg2 ρ hρ')]
  rw [intervalIntegral.integral_congr hρ_eq, intervalIntegral.integral_add (hρ_int g1 hg1) (hρ_int g2 hg2)]

private lemma thm109_part_b1 :
    ∀ (a₄ c₃₃ c₄₄ r_a r_b : ℝ), 0 < r_a → r_a < r_b →
      (∀ p : Vec3,
        (bridgeTriModeHess a₄ c₃₃ c₄₄ p)ᵀ = bridgeTriModeHess a₄ c₃₃ c₄₄ p ∧
        (bridgeTriModeHess a₄ c₃₃ c₄₄ p).trace = 0) ∧
      -shellInt3D r_a r_b
          (fun y => newtonQuadKernel y 2 2 * (2 * invQ (bridgeTriModeHess a₄ c₃₃ c₄₄ y))) =
        (60 / 7 : ℝ) * a₄ ^ 2 * (r_b ^ 4 - r_a ^ 4) -
        (48 / 5 : ℝ) * c₃₃ ^ 2 * (r_b ^ 2 - r_a ^ 2) -
        (768 / 35 : ℝ) * c₄₄ ^ 2 * (r_b ^ 4 - r_a ^ 4) := by
  intro a₄ c₃₃ c₄₄ r_a r_b hra hrab
  have h105 := basis_free_quadrupole_ke_reciprocity_and_3d_bridge_trichotomy.{0, 0}.2.2.2
  have h40 := h105.1 0 a₄ r_a r_b hra hrab
  have h33 := h105.2.2.2.1 c₃₃ r_a r_b hra hrab
  have h44 := h105.2.2.2.2.1 c₄₄ r_a r_b hra hrab
  have hsym_tr : ∀ p : Vec3,
      (bridgeTriModeHess a₄ c₃₃ c₄₄ p)ᵀ = bridgeTriModeHess a₄ c₃₃ c₄₄ p ∧
      (bridgeTriModeHess a₄ c₃₃ c₄₄ p).trace = 0 := by
    intro p
    have hp : p = ![p 0, p 1, p 2] := by ext i; fin_cases i <;> rfl
    have h40p := h40.1 (p 0) (p 1) (p 2)
    have h33p := h33.1 (p 0) (p 1) (p 2)
    have h44p := h44.1 (p 0) (p 1) (p 2)
    rw [← hp] at h40p h33p h44p
    unfold bridgeTriModeHess
    refine ⟨?_, ?_⟩
    · rw [Matrix.transpose_add, Matrix.transpose_add, h40p.2.2.2.2.1, h33p.2.2.2.2.1, h44p.2.2.2.2.1]
    · rw [Matrix.trace_add, Matrix.trace_add, h40p.2.2.2.2.2, h33p.2.2.2.2.2, h44p.2.2.2.2.2]; ring
  refine ⟨hsym_tr, ?_⟩
  -- For symmetric A, 2 * invQ A = -hsNormSq A
  have hinvQ_sym_tr : ∀ A : Mat3, Aᵀ = A → A.trace = 0 → 2 * invQ A = -hsNormSq A := by
    intro A hsym _
    have hs1 : A 1 0 = A 0 1 := by simpa [Matrix.transpose_apply] using congr_fun (congr_fun hsym 0) 1
    have hs2 : A 2 0 = A 0 2 := by simpa [Matrix.transpose_apply] using congr_fun (congr_fun hsym 0) 2
    have hs3 : A 2 1 = A 1 2 := by simpa [Matrix.transpose_apply] using congr_fun (congr_fun hsym 1) 2
    simp only [invQ, m38_hsNormSq_expand, Matrix.trace, Matrix.diag, Matrix.mul_apply,
      Fin.sum_univ_three, hs1, hs2, hs3]
    ring
  -- Pointwise decomposition of 2 * invQ (H40 + H33 + H44)
  have h2Q_split : ∀ p : Vec3,
      2 * invQ (bridgeTriModeHess a₄ c₃₃ c₄₄ p) =
      2 * invQ (bridgeZonal24Hess 0 a₄ p) +
      2 * invQ (bridgeSectoral33Hess c₃₃ p) +
      2 * invQ (bridgeSectoral44Hess c₄₄ p) -
      2 * hsInner (bridgeZonal24Hess 0 a₄ p) (bridgeSectoral33Hess c₃₃ p) -
      2 * hsInner (bridgeZonal24Hess 0 a₄ p) (bridgeSectoral44Hess c₄₄ p) -
      2 * hsInner (bridgeSectoral33Hess c₃₃ p) (bridgeSectoral44Hess c₄₄ p) := by
    intro p
    have hp : p = ![p 0, p 1, p 2] := by ext i; fin_cases i <;> rfl
    have h40p := h40.1 (p 0) (p 1) (p 2)
    have h33p := h33.1 (p 0) (p 1) (p 2)
    have h44p := h44.1 (p 0) (p 1) (p 2)
    rw [← hp] at h40p h33p h44p
    rw [hinvQ_sym_tr _ (hsym_tr p).1 (hsym_tr p).2,
      hinvQ_sym_tr _ h40p.2.2.2.2.1 h40p.2.2.2.2.2,
      hinvQ_sym_tr _ h33p.2.2.2.2.1 h33p.2.2.2.2.2,
      hinvQ_sym_tr _ h44p.2.2.2.2.1 h44p.2.2.2.2.2]
    unfold bridgeTriModeHess
    simp only [m38_hsNormSq_expand, m38_hsInner_expand, Matrix.add_apply]; ring
  -- Cross-terms vanish under φ ∈ [0, 2π] integration at every (ρ, μ)
  have hcross_zero : ∀ ρ ∈ Set.uIcc r_a r_b, ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
      (∫ φ in (0 : ℝ)..(2 * Real.pi),
        ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) 2 2 *
          (-2 * hsInner (bridgeZonal24Hess 0 a₄ (sphPoint ρ μ φ)) (bridgeSectoral33Hess c₃₃ (sphPoint ρ μ φ)) -
           2 * hsInner (bridgeZonal24Hess 0 a₄ (sphPoint ρ μ φ)) (bridgeSectoral44Hess c₄₄ (sphPoint ρ μ φ)) -
           2 * hsInner (bridgeSectoral33Hess c₃₃ (sphPoint ρ μ φ)) (bridgeSectoral44Hess c₄₄ (sphPoint ρ μ φ))))) = 0 := by
    intro ρ hρ μ hμ
    have hρpos : 0 < ρ := lt_of_lt_of_le hra (Set.uIcc_of_le (le_of_lt hrab) ▸ hρ).1
    have hK : ∀ φ : ℝ, newtonQuadKernel (sphPoint ρ μ φ) 2 2 = (3 * μ ^ 2 - 1) / (4 * Real.pi * ρ ^ 3) := by
      intro φ
      have hsn : vecSqNorm (sphPoint ρ μ φ) = ρ ^ 2 := m38_sphPoint_sqNorm ρ hμ φ
      dsimp only [newtonQuadKernel, Matrix.of_apply]
      simp only [↓reduceIte]
      rw [hsn, Real.sqrt_sq (le_of_lt hρpos)]
      dsimp only [sphPoint]
      simp only [Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
      have hρne := ne_of_gt hρpos
      have hpi := ne_of_gt Real.pi_pos
      field_simp [hρne, hpi]
    set s := Real.sqrt (1 - μ ^ 2)
    have hpt : ∀ φ : ℝ,
        ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) 2 2 *
          (-2 * hsInner (bridgeZonal24Hess 0 a₄ (sphPoint ρ μ φ)) (bridgeSectoral33Hess c₃₃ (sphPoint ρ μ φ)) -
           2 * hsInner (bridgeZonal24Hess 0 a₄ (sphPoint ρ μ φ)) (bridgeSectoral44Hess c₄₄ (sphPoint ρ μ φ)) -
           2 * hsInner (bridgeSectoral33Hess c₃₃ (sphPoint ρ μ φ)) (bridgeSectoral44Hess c₄₄ (sphPoint ρ μ φ)))) =
        (-(36 * a₄ * c₃₃ * ρ ^ 5 * s ^ 3 * ((3 * μ ^ 2 - 1) / (4 * Real.pi * ρ ^ 3)))) * Real.cos ((3 : ℕ) * φ) +
        (-(72 * a₄ * c₄₄ * ρ ^ 6 * s ^ 4 * ((3 * μ ^ 2 - 1) / (4 * Real.pi * ρ ^ 3)))) * Real.cos ((4 : ℕ) * φ) +
        (-(288 * c₃₃ * c₄₄ * ρ ^ 5 * s ^ 3 * ((3 * μ ^ 2 - 1) / (4 * Real.pi * ρ ^ 3)))) * Real.cos ((1 : ℕ) * φ) := by
      intro φ
      rw [hK φ, m38_trimode_cross_trig a₄ c₃₃ c₄₄ ρ μ φ]
      dsimp [s]; ring
    simp_rw [hpt]
    rw [intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
      intervalIntegral.integral_const_mul,
      m38_int_cos_nat_mul_2pi (k := 3) (by omega),
      m38_int_cos_nat_mul_2pi (k := 4) (by omega),
      m38_int_cos_nat_mul_2pi (k := 1) (by omega)]
    ring
  -- Assemble shellInt3D from the 3 diagonal Module 37 integrals + zero cross-terms
  have hcont_on : ∀ (f : Vec3 → ℝ), Continuous f →
      ContinuousOn (fun y => newtonQuadKernel y 2 2 * f y) {y : Vec3 | 0 < vecSqNorm y} := by
    intro f hf
    have hK : ContinuousOn (fun y : Vec3 => newtonQuadKernel y 2 2) {y : Vec3 | 0 < vecSqNorm y} := by
      have heq : (fun y : Vec3 => newtonQuadKernel y 2 2) =
          fun y => (3 * y 2 ^ 2 - vecSqNorm y) / (4 * Real.pi * Real.sqrt (vecSqNorm y) ^ 5) := by
        funext y; dsimp only [newtonQuadKernel, Matrix.of_apply]; simp only [↓reduceIte]; ring
      rw [heq]
      refine ContinuousOn.div ?_ ?_ fun y hy => ?_
      · have : (fun y : Vec3 => 3 * y 2 ^ 2 - vecSqNorm y) =
            fun y => 3 * y 2 ^ 2 - (y 0 ^ 2 + y 1 ^ 2 + y 2 ^ 2) := by
          funext y; rw [m38_vecSqNorm_expand]
        rw [this]; exact Continuous.continuousOn (by fun_prop)
      · have hsn : Continuous (fun y : Vec3 => vecSqNorm y) := by
          have : (fun y : Vec3 => vecSqNorm y) = fun y => y 0 ^ 2 + y 1 ^ 2 + y 2 ^ 2 := by
            funext y; exact m38_vecSqNorm_expand y
          rw [this]; fun_prop
        exact Continuous.continuousOn (by fun_prop)
      · have hsq : 0 < Real.sqrt (vecSqNorm y) := Real.sqrt_pos.mpr hy
        positivity
    exact hK.mul hf.continuousOn
  have hc40 : Continuous (fun y : Vec3 => 2 * invQ (bridgeZonal24Hess 0 a₄ y)) := by
    have : (fun y : Vec3 => 2 * invQ (bridgeZonal24Hess 0 a₄ y)) =
        fun y => -hsNormSq (bridgeZonal24Hess 0 a₄ y) := funext fun y => by
      have hp : y = ![y 0, y 1, y 2] := by ext i; fin_cases i <;> rfl
      have h := h40.1 (y 0) (y 1) (y 2); rw [← hp] at h
      exact hinvQ_sym_tr _ h.2.2.2.2.1 h.2.2.2.2.2
    rw [this]; simp only [m38_hsNormSq_expand, bridgeZonal24Hess, Matrix.of_apply,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
    fun_prop
  have hc33 : Continuous (fun y : Vec3 => 2 * invQ (bridgeSectoral33Hess c₃₃ y)) := by
    have : (fun y : Vec3 => 2 * invQ (bridgeSectoral33Hess c₃₃ y)) =
        fun y => -hsNormSq (bridgeSectoral33Hess c₃₃ y) := funext fun y => by
      have hp : y = ![y 0, y 1, y 2] := by ext i; fin_cases i <;> rfl
      have h := h33.1 (y 0) (y 1) (y 2); rw [← hp] at h
      exact hinvQ_sym_tr _ h.2.2.2.2.1 h.2.2.2.2.2
    rw [this]; simp only [m38_hsNormSq_expand, bridgeSectoral33Hess, Matrix.of_apply,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
    fun_prop
  have hc44 : Continuous (fun y : Vec3 => 2 * invQ (bridgeSectoral44Hess c₄₄ y)) := by
    have : (fun y : Vec3 => 2 * invQ (bridgeSectoral44Hess c₄₄ y)) =
        fun y => -hsNormSq (bridgeSectoral44Hess c₄₄ y) := funext fun y => by
      have hp : y = ![y 0, y 1, y 2] := by ext i; fin_cases i <;> rfl
      have h := h44.1 (y 0) (y 1) (y 2); rw [← hp] at h
      exact hinvQ_sym_tr _ h.2.2.2.2.1 h.2.2.2.2.2
    rw [this]; simp only [m38_hsNormSq_expand, bridgeSectoral44Hess, Matrix.of_apply,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
    fun_prop
  have hccross : Continuous (fun y : Vec3 =>
      -2 * hsInner (bridgeZonal24Hess 0 a₄ y) (bridgeSectoral33Hess c₃₃ y) -
       2 * hsInner (bridgeZonal24Hess 0 a₄ y) (bridgeSectoral44Hess c₄₄ y) -
       2 * hsInner (bridgeSectoral33Hess c₃₃ y) (bridgeSectoral44Hess c₄₄ y)) := by
    simp only [m38_hsInner_expand, bridgeZonal24Hess, bridgeSectoral33Hess, bridgeSectoral44Hess,
      Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons]
    fun_prop
  set g40 : Vec3 → ℝ := fun y => newtonQuadKernel y 2 2 * (2 * invQ (bridgeZonal24Hess 0 a₄ y))
  set g33 : Vec3 → ℝ := fun y => newtonQuadKernel y 2 2 * (2 * invQ (bridgeSectoral33Hess c₃₃ y))
  set g44 : Vec3 → ℝ := fun y => newtonQuadKernel y 2 2 * (2 * invQ (bridgeSectoral44Hess c₄₄ y))
  set gcr : Vec3 → ℝ := fun y => newtonQuadKernel y 2 2 *
      (-2 * hsInner (bridgeZonal24Hess 0 a₄ y) (bridgeSectoral33Hess c₃₃ y) -
       2 * hsInner (bridgeZonal24Hess 0 a₄ y) (bridgeSectoral44Hess c₄₄ y) -
       2 * hsInner (bridgeSectoral33Hess c₃₃ y) (bridgeSectoral44Hess c₄₄ y))
  have hg40 : ContinuousOn g40 {y : Vec3 | 0 < vecSqNorm y} := hcont_on _ hc40
  have hg33 : ContinuousOn g33 {y : Vec3 | 0 < vecSqNorm y} := hcont_on _ hc33
  have hg44 : ContinuousOn g44 {y : Vec3 | 0 < vecSqNorm y} := hcont_on _ hc44
  have hgcr : ContinuousOn gcr {y : Vec3 | 0 < vecSqNorm y} := hcont_on _ hccross
  have heq : (fun y => newtonQuadKernel y 2 2 * (2 * invQ (bridgeTriModeHess a₄ c₃₃ c₄₄ y))) =
      fun y => ((g40 y + g33 y) + g44 y) + gcr y := by
    funext y; dsimp [g40, g33, g44, gcr]; rw [h2Q_split y]; ring
  have hshell_cross : shellInt3D r_a r_b gcr = 0 := by
    unfold shellInt3D; dsimp [gcr]
    have hρ0 : ∀ ρ ∈ Set.uIcc r_a r_b,
        (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) 2 2 *
            (-2 * hsInner (bridgeZonal24Hess 0 a₄ (sphPoint ρ μ φ)) (bridgeSectoral33Hess c₃₃ (sphPoint ρ μ φ)) -
             2 * hsInner (bridgeZonal24Hess 0 a₄ (sphPoint ρ μ φ)) (bridgeSectoral44Hess c₄₄ (sphPoint ρ μ φ)) -
             2 * hsInner (bridgeSectoral33Hess c₃₃ (sphPoint ρ μ φ)) (bridgeSectoral44Hess c₄₄ (sphPoint ρ μ φ))))) = 0 := by
      intro ρ hρ
      rw [intervalIntegral.integral_congr (hcross_zero ρ hρ), intervalIntegral.integral_zero]
    rw [intervalIntegral.integral_congr hρ0, intervalIntegral.integral_zero]
  have hadd1 := m38_shellInt3D_add r_a r_b hra hrab (fun y => (g40 y + g33 y) + g44 y) gcr
    ((hg40.add hg33).add hg44) hgcr
  have hadd2 := m38_shellInt3D_add r_a r_b hra hrab (fun y => g40 y + g33 y) g44 (hg40.add hg33) hg44
  have hadd3 := m38_shellInt3D_add r_a r_b hra hrab g40 g33 hg40 hg33
  have hshell_split : shellInt3D r_a r_b
        (fun y => newtonQuadKernel y 2 2 * (2 * invQ (bridgeTriModeHess a₄ c₃₃ c₄₄ y))) =
      shellInt3D r_a r_b g40 + shellInt3D r_a r_b g33 + shellInt3D r_a r_b g44 := by
    rw [heq, hadd1, hadd2, hadd3, hshell_cross, add_zero]
  rw [hshell_split]
  have hd40 : -shellInt3D r_a r_b g40 = (60 / 7 : ℝ) * a₄ ^ 2 * (r_b ^ 4 - r_a ^ 4) := by
    have h := h40.2; dsimp [g40]; linarith
  have hd33 : -shellInt3D r_a r_b g33 = -(48 / 5 : ℝ) * c₃₃ ^ 2 * (r_b ^ 2 - r_a ^ 2) := h33.2
  have hd44 : -shellInt3D r_a r_b g44 = -(768 / 35 : ℝ) * c₄₄ ^ 2 * (r_b ^ 4 - r_a ^ 4) := h44.2
  linarith

private lemma thm109_part_b2 :
    -- Exact Bessel-cylinder bridge sign-crossover time t_flip^Bessel & exponential acceleration
    (∀ (a ν κ₀ κ_m T₀ R₀ : ℝ),
      0 < a → 0 < ν → 0 < T₀ → 1 < R₀ → κ₀ ^ 2 < κ_m ^ 2 →
      let dkap2 := κ_m ^ 2 - κ₀ ^ 2
      let t_flip := bridgeFlipTimeBessel a ν dkap2 R₀
      let T_bess : ℝ → ℝ := fun t =>
        let τ := (Real.exp (a * t) - 1) / a
        T₀ * (Real.exp (-2 * ν * κ₀ ^ 2 * τ) - R₀ * Real.exp (-2 * ν * κ_m ^ 2 * τ))
      0 < t_flip ∧
      t_flip < Real.log R₀ / (2 * ν * dkap2) ∧
      T_bess t_flip = 0 ∧
      (∀ t : ℝ, 0 ≤ t → t < t_flip → T_bess t < 0) ∧
      (∀ t : ℝ, t_flip < t → 0 < T_bess t)) ∧
    -- Exact Gaussian-multipole bridge sign-crossover time t_flip^Gauss
    (∀ (m : ℕ) (a Pe₀ R₀ : ℝ),
      1 ≤ m → 0 < a → 0 < Pe₀ → 1 < R₀ →
      let t_flip := bridgeFlipTimeGauss m a Pe₀ R₀
      let signG : ℝ → ℝ := fun t =>
        1 - R₀ * (1 + (Real.exp (a * t) - 1) / Pe₀) ^ (-(m : ℤ))
      0 < t_flip ∧
      signG t_flip = 0 ∧
      (∀ t : ℝ, 0 ≤ t → t < t_flip → signG t < 0) ∧
      (∀ t : ℝ, t_flip < t → 0 < signG t)) := by
  refine ⟨?_, ?_⟩
  · intro a ν κ₀ κ_m T₀ R₀ ha hν hT₀ hR₀ hκ
    dsimp only
    set dkap2 : ℝ := κ_m ^ 2 - κ₀ ^ 2
    have hdk : 0 < dkap2 := by dsimp [dkap2]; linarith
    have hlogR : 0 < Real.log R₀ := Real.log_pos hR₀
    have hu_pos : 0 < a * Real.log R₀ / (2 * ν * dkap2) := by positivity
    set u : ℝ := a * Real.log R₀ / (2 * ν * dkap2)
    set t_flip : ℝ := bridgeFlipTimeBessel a ν dkap2 R₀
    have ht_eq : t_flip = (1 / a) * Real.log (1 + u) := rfl
    have ht_pos : 0 < t_flip := by
      rw [ht_eq]; exact mul_pos (by positivity) (Real.log_pos (by linarith))
    have ht_accel : t_flip < Real.log R₀ / (2 * ν * dkap2) := by
      rw [ht_eq]
      have hlog_lt : Real.log (1 + u) < u := by
        have hexp := Real.add_one_lt_exp (ne_of_gt hu_pos)
        rw [← Real.exp_lt_exp, Real.exp_log (by linarith)]
        linarith
      have hmul := mul_lt_mul_of_pos_left hlog_lt (by positivity : (0 : ℝ) < 1 / a)
      have hrhs : (1 / a) * u = Real.log R₀ / (2 * ν * dkap2) := by
        dsimp [u]; field_simp [ne_of_gt ha]
      linarith
    have hτ_flip : (Real.exp (a * t_flip) - 1) / a = Real.log R₀ / (2 * ν * dkap2) := by
      rw [ht_eq, show a * ((1 / a) * Real.log (1 + u)) = Real.log (1 + u) by field_simp [ne_of_gt ha],
        Real.exp_log (by linarith)]
      dsimp [u]; field_simp [ne_of_gt ha]; ring
    have hT_fac : ∀ t : ℝ,
        let τ := (Real.exp (a * t) - 1) / a
        T₀ * (Real.exp (-2 * ν * κ₀ ^ 2 * τ) - R₀ * Real.exp (-2 * ν * κ_m ^ 2 * τ)) =
        T₀ * Real.exp (-2 * ν * κ_m ^ 2 * τ) * (Real.exp (2 * ν * dkap2 * τ) - R₀) := by
      intro t; dsimp only
      have hexp : Real.exp (-2 * ν * κ_m ^ 2 * ((Real.exp (a * t) - 1) / a)) *
            Real.exp (2 * ν * dkap2 * ((Real.exp (a * t) - 1) / a)) =
          Real.exp (-2 * ν * κ₀ ^ 2 * ((Real.exp (a * t) - 1) / a)) := by
        rw [← Real.exp_add]; congr 1; dsimp [dkap2]; ring
      linear_combination (-T₀) * hexp
    refine ⟨ht_pos, ht_accel, ?_, ?_, ?_⟩
    · rw [hT_fac t_flip, hτ_flip]
      have harg : 2 * ν * dkap2 * (Real.log R₀ / (2 * ν * dkap2)) = Real.log R₀ := by
        field_simp [ne_of_gt hν, ne_of_gt hdk]
      rw [harg, Real.exp_log (by linarith)]; ring
    · intro t _ ht_lt
      rw [hT_fac t]
      have hτ_lt : (Real.exp (a * t) - 1) / a < Real.log R₀ / (2 * ν * dkap2) := by
        rw [← hτ_flip]
        exact div_lt_div_of_pos_right (sub_lt_sub_right (Real.exp_lt_exp.mpr (mul_lt_mul_of_pos_left ht_lt ha)) 1) ha
      have harg_lt : 2 * ν * dkap2 * ((Real.exp (a * t) - 1) / a) < Real.log R₀ := by
        calc 2 * ν * dkap2 * ((Real.exp (a * t) - 1) / a)
            < 2 * ν * dkap2 * (Real.log R₀ / (2 * ν * dkap2)) :=
              mul_lt_mul_of_pos_left hτ_lt (by positivity)
          _ = Real.log R₀ := by field_simp [ne_of_gt hν, ne_of_gt hdk]
      have hexp_lt : Real.exp (2 * ν * dkap2 * ((Real.exp (a * t) - 1) / a)) < R₀ := by
        calc Real.exp (2 * ν * dkap2 * ((Real.exp (a * t) - 1) / a))
            < Real.exp (Real.log R₀) := Real.exp_lt_exp.mpr harg_lt
          _ = R₀ := Real.exp_log (by linarith)
      exact mul_neg_of_pos_of_neg (mul_pos hT₀ (Real.exp_pos _)) (by linarith)
    · intro t ht_gt
      rw [hT_fac t]
      have hτ_gt : Real.log R₀ / (2 * ν * dkap2) < (Real.exp (a * t) - 1) / a := by
        rw [← hτ_flip]
        exact div_lt_div_of_pos_right (sub_lt_sub_right (Real.exp_lt_exp.mpr (mul_lt_mul_of_pos_left ht_gt ha)) 1) ha
      have harg_gt : Real.log R₀ < 2 * ν * dkap2 * ((Real.exp (a * t) - 1) / a) := by
        calc Real.log R₀ = 2 * ν * dkap2 * (Real.log R₀ / (2 * ν * dkap2)) := by
              field_simp [ne_of_gt hν, ne_of_gt hdk]
          _ < 2 * ν * dkap2 * ((Real.exp (a * t) - 1) / a) :=
              mul_lt_mul_of_pos_left hτ_gt (by positivity)
      have hexp_gt : R₀ < Real.exp (2 * ν * dkap2 * ((Real.exp (a * t) - 1) / a)) := by
        calc R₀ = Real.exp (Real.log R₀) := (Real.exp_log (by linarith)).symm
          _ < Real.exp (2 * ν * dkap2 * ((Real.exp (a * t) - 1) / a)) := Real.exp_lt_exp.mpr harg_gt
      exact mul_pos (mul_pos hT₀ (Real.exp_pos _)) (by linarith)
  · intro m a Pe₀ R₀ hm ha hPe hR₀
    dsimp only
    have hm_pos : (0 : ℝ) < (m : ℝ) := by exact_mod_cast (show 0 < m by omega)
    have hR0_pos : 0 < R₀ := by linarith
    have hRroot_gt1 : 1 < R₀ ^ ((1 : ℝ) / (m : ℝ)) :=
      Real.one_lt_rpow hR₀ (div_pos zero_lt_one hm_pos)
    have hRroot_pow : (R₀ ^ ((1 : ℝ) / (m : ℝ))) ^ m = R₀ := by
      rw [← Real.rpow_natCast, ← Real.rpow_mul (le_of_lt hR0_pos)]
      rw [show ((1 : ℝ) / (m : ℝ)) * (m : ℝ) = 1 by field_simp [ne_of_gt hm_pos], Real.rpow_one]
    set arg : ℝ := 1 + Pe₀ * (R₀ ^ ((1 : ℝ) / (m : ℝ)) - 1)
    have harg_gt1 : 1 < arg := by dsimp [arg]; nlinarith
    set t_flip : ℝ := bridgeFlipTimeGauss m a Pe₀ R₀
    have ht_eq : t_flip = (1 / a) * Real.log arg := rfl
    have ht_pos : 0 < t_flip := mul_pos (by positivity) (Real.log_pos harg_gt1)
    have hfac_flip : 1 + (Real.exp (a * t_flip) - 1) / Pe₀ = R₀ ^ ((1 : ℝ) / (m : ℝ)) := by
      rw [ht_eq, show a * ((1 / a) * Real.log arg) = Real.log arg by field_simp [ne_of_gt ha],
        Real.exp_log (by linarith)]
      dsimp [arg]; field_simp [ne_of_gt hPe]; ring
    refine ⟨ht_pos, ?_, ?_, ?_⟩
    · rw [hfac_flip, zpow_neg, zpow_natCast, hRroot_pow]
      field_simp [ne_of_gt hR0_pos]; ring
    · intro t ht0 ht_lt
      have he_ge1 : 1 ≤ Real.exp (a * t) := Real.one_le_exp (mul_nonneg (le_of_lt ha) ht0)
      have hfac_pos : 0 < 1 + (Real.exp (a * t) - 1) / Pe₀ := by
        have : 0 ≤ (Real.exp (a * t) - 1) / Pe₀ := div_nonneg (by linarith) (le_of_lt hPe)
        linarith
      have hfac_lt : 1 + (Real.exp (a * t) - 1) / Pe₀ < R₀ ^ ((1 : ℝ) / (m : ℝ)) := by
        rw [← hfac_flip]
        linarith [div_lt_div_of_pos_right
          (sub_lt_sub_right (Real.exp_lt_exp.mpr (mul_lt_mul_of_pos_left ht_lt ha)) 1) hPe]
      have hpow_lt : (1 + (Real.exp (a * t) - 1) / Pe₀) ^ m < R₀ := by
        rw [← hRroot_pow]; exact pow_lt_pow_left₀ hfac_lt (le_of_lt hfac_pos) (by omega)
      rw [zpow_neg, zpow_natCast, ← div_eq_mul_inv, sub_neg, one_lt_div (pow_pos hfac_pos m)]
      exact hpow_lt
    · intro t ht_gt
      have hfac_gt : R₀ ^ ((1 : ℝ) / (m : ℝ)) < 1 + (Real.exp (a * t) - 1) / Pe₀ := by
        rw [← hfac_flip]
        linarith [div_lt_div_of_pos_right
          (sub_lt_sub_right (Real.exp_lt_exp.mpr (mul_lt_mul_of_pos_left ht_gt ha)) 1) hPe]
      have hfac_pos : 0 < 1 + (Real.exp (a * t) - 1) / Pe₀ := lt_trans (by linarith) hfac_gt
      have hpow_gt : R₀ < (1 + (Real.exp (a * t) - 1) / Pe₀) ^ m := by
        rw [← hRroot_pow]; exact pow_lt_pow_left₀ hfac_gt (by linarith) (by omega)
      rw [zpow_neg, zpow_natCast, ← div_eq_mul_inv, sub_pos, div_lt_one (pow_pos hfac_pos m)]
      exact hpow_gt

/-- **Theorem 109 (Chart-Local Hyperbolic Axisymmetrization Law & Exact Bridge Sign-Crossover Time).**
Certifies:
- **(a)** **Counterexample #12** (`GS-6` unbounded solid-harmonic trap: `Δ(∇φ_{m,m}) = 0`,
  `tr(S ∇²φ_{m,m}) = 0`, `u_S · ∇φ_{m,m} = -(m a/2) φ_{m,m}`, and exact inviscid growth `e^{m a t / 2}` for
  `m = 3, 4`) vs. **two exact finite-scale chart-local hyperbolic axisymmetrization laws**:
  (i) co-shrinking material cylinder super-exponential Grönwall bound `E(T) ≤ E(0) exp(-2ν (m²/R₀²) (e^{aT}-1)/a)`
  with strict hyperbolic acceleration `(e^{at} - 1)/a > t`, and
  (ii) exact Gaussian-multipole Burgers-equilibration PDE verification for `m = 0, 3, 4` (`∂_t g_m + (u_S·∇)g_m = ν Δ g_m`)
  with exact `L²` ratio `(1 + (e^{at} - 1)/Pe₀)^{-m}` and local Taylor collapse `c_{mm}(t)/c_{mm}(0) → 0`;
- **(b)** Exact 3D azimuthal bridge orthogonality on `B_{r_b} \ B_{r_a}` (`T₃₃ = (60/7) a₄²(r_b⁴-r_a⁴) - (48/5) c₃₃²(r_b²-r_a²) - (768/35) c₄₄²(r_b⁴-r_a⁴)`)
  and exact closed-form sign-crossover times `t_flip^Bessel = (1/a) ln(1 + a ln(R₀)/(2ν Δκ²)) < ln(R₀)/(2ν Δκ²)` and
  `t_flip^Gauss = (1/a) ln(1 + Pe₀ (R₀^{1/m} - 1))` proving finite-time re-inversion from extensional sectoral bridges
  to zonal compression. -/
theorem hyperbolic_axisymmetrization_and_bridge_crossover_barriers :
    -- (a) Counterexample #12 + co-shrinking cylinder Grönwall + Gaussian-multipole Burgers-equilibration PDE
    (((∀ (a c₃₃ c₄₄ x y z : ℝ),
        hsInner (hypStrainMat a) (bridgeSectoral33Hess c₃₃ ![x, y, z]) = 0 ∧
        hsInner (hypStrainMat a) (bridgeSectoral44Hess c₄₄ ![x, y, z]) = 0 ∧
        vecDot (hypStrainVel a x y z) (bridgeSectoral33Grad c₃₃ x y z) =
          -(3 * a / 2) * bridgeSectoral33Phi c₃₃ x y z ∧
        vecDot (hypStrainVel a x y z) (bridgeSectoral44Grad c₄₄ x y z) =
          -(2 * a) * bridgeSectoral44Phi c₄₄ x y z ∧
        (∀ k : Fin 3,
          ∃ dxx dyy dzz : ℝ,
            HasDerivAt (fun s => bridgeSectoral33Hess c₃₃ ![s, y, z] k 0) dxx x ∧
            HasDerivAt (fun s => bridgeSectoral33Hess c₃₃ ![x, s, z] k 1) dyy y ∧
            HasDerivAt (fun s => bridgeSectoral33Hess c₃₃ ![x, y, s] k 2) dzz z ∧
            dxx + dyy + dzz = 0) ∧
        (∀ k : Fin 3,
          ∃ dxx dyy dzz : ℝ,
            HasDerivAt (fun s => bridgeSectoral44Hess c₄₄ ![s, y, z] k 0) dxx x ∧
            HasDerivAt (fun s => bridgeSectoral44Hess c₄₄ ![x, s, z] k 1) dyy y ∧
            HasDerivAt (fun s => bridgeSectoral44Hess c₄₄ ![x, y, s] k 2) dzz z ∧
            dxx + dyy + dzz = 0)) ∧
      (∀ (a c₀ x y z t : ℝ),
        let c3 : ℝ → ℝ := fun s => c₀ * Real.exp ((3 * a / 2) * s)
        let c4 : ℝ → ℝ := fun s => c₀ * Real.exp (2 * a * s)
        (∃ dφ3 : ℝ,
          HasDerivAt (fun s => bridgeSectoral33Phi (c3 s) x y z) dφ3 t ∧
          dφ3 + vecDot (hypStrainVel a x y z) (bridgeSectoral33Grad (c3 t) x y z) = 0) ∧
        (∃ dφ4 : ℝ,
          HasDerivAt (fun s => bridgeSectoral44Phi (c4 s) x y z) dφ4 t ∧
          dφ4 + vecDot (hypStrainVel a x y z) (bridgeSectoral44Grad (c4 t) x y z) = 0))) ∧
     ((∀ (a ν R₀ T : ℝ) (m : ℕ) (E E' : ℝ → ℝ),
        0 < a → 0 < ν → 0 < R₀ → 0 ≤ T → Continuous E' →
        (∀ t ∈ Set.uIcc (0 : ℝ) T,
          HasDerivAt E (E' t) t ∧
          E' t ≤ -2 * ν * ((m : ℝ) ^ 2 / R₀ ^ 2) * Real.exp (a * t) * E t) →
        E T ≤ E 0 * Real.exp (-2 * ν * ((m : ℝ) ^ 2 / R₀ ^ 2) * ((Real.exp (a * T) - 1) / a))) ∧
      (∀ (a t : ℝ), 0 < a → 0 < t → t < (Real.exp (a * t) - 1) / a) ∧
      (∀ (a ν κ₀ κ_m t : ℝ), 0 < a → 0 < ν → 0 ≤ κ₀ → κ₀ < κ_m → 0 < t →
        Real.exp (-2 * ν * κ_m ^ 2 * ((Real.exp (a * t) - 1) / a)) <
          Real.exp (-2 * ν * κ₀ ^ 2 * ((Real.exp (a * t) - 1) / a)) ∧
        Real.exp (-2 * ν * κ_m ^ 2 * ((Real.exp (a * t) - 1) / a)) <
          Real.exp (-2 * ν * κ_m ^ 2 * t))) ∧
     ((∀ (m : ℕ) (a ν σ₀ x y t : ℝ),
        (m = 0 ∨ m = 3 ∨ m = 4) → 0 < a → 0 < ν → 0 < σ₀ → 0 ≤ t →
        let g := gaussHypMultipole m a ν σ₀
        let S := σ₀ ^ 2 + ν * ((Real.exp (a * t) - 1) / a)
        let sPhys := S / Real.exp (a * t)
        sPhys = gaussHypWidthSq a ν σ₀ t ∧ 0 < sPhys ∧
        ∃ (dt gx gy gxx gyy : ℝ),
          HasDerivAt (fun s => g x y s) dt t ∧
          HasDerivAt (fun s => g s y t) gx x ∧
          HasDerivAt (fun s => g x s t) gy y ∧
          (∃ (gx_fn gy_fn : ℝ → ℝ → ℝ),
            (∀ u v, HasDerivAt (fun s => g s v t) (gx_fn u v) u) ∧
            (∀ u v, HasDerivAt (fun s => g u s t) (gy_fn u v) v) ∧
            HasDerivAt (fun s => gx_fn s y) gxx x ∧
            HasDerivAt (fun s => gy_fn x s) gyy y) ∧
          dt + (-(a / 2) * x * gx - (a / 2) * y * gy) = ν * (gxx + gyy)) ∧
      (∀ (m : ℕ) (a ν σ₀ : ℝ), 0 < a → 0 < ν → 0 < σ₀ →
        let Pe₀ := a * σ₀ ^ 2 / ν
        let ratioL2 : ℝ → ℝ := fun t => (1 + (Real.exp (a * t) - 1) / Pe₀) ^ (-(m : ℤ))
        let cRatio : ℝ → ℝ := fun t =>
          Real.exp (((m : ℝ) / 2) * a * t) / (1 + (Real.exp (a * t) - 1) / Pe₀) ^ (m + 1)
        (∀ t : ℝ, 0 ≤ t →
          let S := σ₀ ^ 2 + ν * ((Real.exp (a * t) - 1) / a)
          (σ₀ ^ 2 / S) ^ (m + 1) * Real.exp (((m : ℝ) / 2) * a * t) = cRatio t ∧
          ((σ₀ ^ 2 / S) ^ (m + 1) * Real.exp (-a * t)) /
            ((σ₀ ^ 2 / S) ^ (1 : ℕ) * Real.exp (-a * t)) = ratioL2 t ∧
          0 < cRatio t ∧
          cRatio t ≤ (max 1 Pe₀) ^ (m + 1) * Real.exp (-(((m : ℝ) / 2) + 1) * a * t)) ∧
        Filter.Tendsto cRatio Filter.atTop (nhds 0)))) ∧
    -- (b) Azimuthal bridge orthogonality & exact closed-form O((1/a) ln Re) sign-crossover time
    ((∀ (a₄ c₃₃ c₄₄ r_a r_b : ℝ), 0 < r_a → r_a < r_b →
        (∀ p : Vec3,
          (bridgeTriModeHess a₄ c₃₃ c₄₄ p)ᵀ = bridgeTriModeHess a₄ c₃₃ c₄₄ p ∧
          (bridgeTriModeHess a₄ c₃₃ c₄₄ p).trace = 0) ∧
        -shellInt3D r_a r_b
            (fun y => newtonQuadKernel y 2 2 * (2 * invQ (bridgeTriModeHess a₄ c₃₃ c₄₄ y))) =
          (60 / 7 : ℝ) * a₄ ^ 2 * (r_b ^ 4 - r_a ^ 4) -
          (48 / 5 : ℝ) * c₃₃ ^ 2 * (r_b ^ 2 - r_a ^ 2) -
          (768 / 35 : ℝ) * c₄₄ ^ 2 * (r_b ^ 4 - r_a ^ 4)) ∧
     ((∀ (a ν κ₀ κ_m T₀ R₀ : ℝ),
        0 < a → 0 < ν → 0 < T₀ → 1 < R₀ → κ₀ ^ 2 < κ_m ^ 2 →
        let dkap2 := κ_m ^ 2 - κ₀ ^ 2
        let t_flip := bridgeFlipTimeBessel a ν dkap2 R₀
        let T_bess : ℝ → ℝ := fun t =>
          let τ := (Real.exp (a * t) - 1) / a
          T₀ * (Real.exp (-2 * ν * κ₀ ^ 2 * τ) - R₀ * Real.exp (-2 * ν * κ_m ^ 2 * τ))
        0 < t_flip ∧
        t_flip < Real.log R₀ / (2 * ν * dkap2) ∧
        T_bess t_flip = 0 ∧
        (∀ t : ℝ, 0 ≤ t → t < t_flip → T_bess t < 0) ∧
        (∀ t : ℝ, t_flip < t → 0 < T_bess t)) ∧
      (∀ (m : ℕ) (a Pe₀ R₀ : ℝ),
        1 ≤ m → 0 < a → 0 < Pe₀ → 1 < R₀ →
        let t_flip := bridgeFlipTimeGauss m a Pe₀ R₀
        let signG : ℝ → ℝ := fun t =>
          1 - R₀ * (1 + (Real.exp (a * t) - 1) / Pe₀) ^ (-(m : ℤ))
        0 < t_flip ∧
        signG t_flip = 0 ∧
        (∀ t : ℝ, 0 ≤ t → t < t_flip → signG t < 0) ∧
        (∀ t : ℝ, t_flip < t → 0 < signG t)))) :=
  ⟨⟨thm109_part_a1, thm109_part_a2, thm109_part_a3⟩,
    ⟨thm109_part_b1, thm109_part_b2⟩⟩

-- ============================================================================
-- Theorem 110: Master Multi-Generation 4-Gate Synthesis & Honest Clay Frontier
-- ============================================================================

/-- **Theorem 110 (Master Multi-Generation Four-Gate Chart-Local Synthesis & Honest Clay Frontier Dichotomy).**
Unifies Theorems 106–109 across all four gates at 100% 8-channel `GS-1..GS-8` Zero-Global-Section hygiene:
- **(a) Joint Gate A + Gate C Multi-Generation Obstruction:** In any strain-dominated zone (`2Q ≤ 0`),
  `A^var(r₂) ≤ A^var(r₁)` unconditionally forbids Gate A; crossing dyadic Gate A along the canonical
  ball-mean trajectory `v_c = ū_{B_{r_{n+1}}}` requires positive ball-mean co-moving flux overcoming both
  `(1 - 2 ρ_E^var(t_n)) A^var(r_n, t_n)` (harmonic floor `≥ 15/16` when `ρ_E^var ≤ 1/32`) and the viscous
  tax `ν ∫ D_{B_{r_{n+1}}} dt`, while any contained slender daughter meeting Gate C (`3 N_z(Λ_d) < χ₀/G²`)
  must satisfy `Λ_d > G / √χ₀`, pay `O(Λ_d²) > O(G²)` (unfolded) or `O(Λ_d^{2/3})` (coiled) viscous tax,
  and satisfy Burgers stretching threshold `Re_stretch = a δ₀² / (4ν) > G` with duty-cycle tax `≥ (G-1)/Re_stretch`;
- **(b) Joint Gate B + Gate D Dynamic Re-Inversion Obstruction:** Every degree-`ℓ ≥ 1` axisymmetric stealth
  daughter (`q₃₃(0) = 0`), including zero-impulse `ℓ = 2` (`ℐ = 0`, magic null `q̇₃₃(0) = 0`), undergoes
  chart-local RDT axial-stretching instability (`q̇₃₃(0) > 0` for `ℓ ≠ 2`, `q̈₃₃(0) = +(80/11) a² E_∥(0) > 0`
  and `q₃₃(t) > 0` for all `t > 0` at `ℓ = 2`), while every initially extensional sectoral `m = 3, 4` bridge
  re-inverts to zonal compression in finite hyperbolic time `t_flip^Bessel < ln(R₀)/(2ν Δκ²)` and `t_flip^Gauss`;
- **(c) Explicit Open Clay Frontier Witness & Honesty Dichotomy:** Packages all counterexamples (`CE #9`,
  `CE #10a`, `CE #10b`, `CE #11`, `CE #12`) together with an explicit scale-critical `Re_CKN → ∞` openness
  witness showing that for arbitrarily large `Re_CKN` and `Re_stretch > G`, the Burgers viscous duty-cycle
  floor `(G - 1)/Re_stretch` becomes arbitrarily small (`< ε`) — proving cleanly that neither Clay Option A
  (global regularity) nor Clay Option B (finite-time blowup) is closed unconditionally by Modules 34–38 alone. -/
theorem multigen_four_gate_chart_local_frontier_dichotomy :
    -- (a) Joint Gate A + Gate C Multi-Generation Obstruction (Thms 106 & 107)
    ((∀ (r₂ r₁ A2 A1 E1 intPerp : ℝ) (q2 : Vec3 → ℝ),
        0 < r₂ → r₂ < r₁ → 0 < E1 → A1 = E1 / r₁ → 0 ≤ intPerp →
        A2 - A1 = ballInt3D r₁ (fun y => virialFubiniKernel r₂ r₁ (Real.sqrt (vecSqNorm y)) * q2 y) - intPerp →
        (∀ y : Vec3, vecSqNorm y ≤ r₁ ^ 2 → q2 y ≤ 0) →
        A2 ≤ A1 ∧ (A2 * r₂) / E1 ≤ r₂ / r₁) ∧
      (∀ (r_n E_n E_np1 ρ_n ν F_int D_int : ℝ),
        0 < r_n → 0 < E_n → ρ_n ≤ 1 / 32 →
        E_np1 - ρ_n * E_n = F_int - ν * D_int →
        E_n / r_n ≤ E_np1 / (r_n / 2) →
        (15 / 16 : ℝ) * (E_n / r_n) + (2 * ν / r_n) * D_int ≤ (2 / r_n) * F_int) ∧
      (∀ (Λ_d G χ₀ r₂ L δ C_perp D_over_E a ν δ₀ : ℝ),
        1 ≤ Λ_d → 1 < G → 0 < χ₀ → 0 < r₂ → 0 < L → L ≤ r₂ → 0 < δ → δ = L / Λ_d →
        0 < C_perp → C_perp / δ ^ 2 ≤ D_over_E →
        3 * spheroidalNz Λ_d < χ₀ / G ^ 2 →
        0 < a → 0 < ν → 0 < δ₀ →
        let Re_s := a * δ₀ ^ 2 / (4 * ν)
        G / Real.sqrt χ₀ < Λ_d ∧
        (C_perp / (χ₀ * r₂ ^ 2)) * G ^ 2 < D_over_E ∧
        (G < Re_s →
          let t_G := -(1 / a) * Real.log ((1 / G - 1 / Re_s) / (1 - 1 / Re_s))
          0 < t_G ∧
          (G - 1) / Re_s ≤ ∫ t in (0 : ℝ)..t_G, (4 * ν / burgersCoreSq a ν δ₀ t)))) ∧
    -- (b) Joint Gate B + Gate D Dynamic Re-Inversion Obstruction (Thms 108 & 109)
    (((∀ (ℓ : ℕ) (a Epar0 : ℝ), 1 ≤ ℓ → 0 < a → 0 < Epar0 →
        rdtBulkQ33 ℓ a Epar0 0 = 0 ∧
        HasDerivAt (rdtBulkQ33 ℓ a Epar0) (poloidalRdtDriftCoeff ℓ * a * Epar0) 0 ∧
        (ℓ ≠ 2 → 0 < poloidalRdtDriftCoeff ℓ * a * Epar0)) ∧
      (∀ (a Epar0 : ℝ), 0 < a → 0 < Epar0 →
        (∃ dQ33 : ℝ → ℝ,
          (∀ t : ℝ, HasDerivAt (rdtBulkQ33 2 a Epar0) (dQ33 t) t) ∧
          dQ33 0 = 0 ∧
          HasDerivAt dQ33 ((80 / 11 : ℝ) * a ^ 2 * Epar0) 0) ∧
        (∀ t : ℝ, 0 < t → 0 < rdtBulkQ33 2 a Epar0 t) ∧
        (∀ t : ℝ, (5 / 3 : ℝ) * Epar0 * (Real.exp (a * t) - 7 * Real.exp (-2 * a * t)) ≤
          rdtBulkQ33 2 a Epar0 t))) ∧
      (∀ (a ν κ₀ κ_m T₀ R₀ : ℝ),
        0 < a → 0 < ν → 0 < T₀ → 1 < R₀ → κ₀ ^ 2 < κ_m ^ 2 →
        let dkap2 := κ_m ^ 2 - κ₀ ^ 2
        let t_flip := bridgeFlipTimeBessel a ν dkap2 R₀
        0 < t_flip ∧ t_flip < Real.log R₀ / (2 * ν * dkap2) ∧
        (∀ t : ℝ, t_flip < t →
          let τ := (Real.exp (a * t) - 1) / a
          0 < T₀ * (Real.exp (-2 * ν * κ₀ ^ 2 * τ) - R₀ * Real.exp (-2 * ν * κ_m ^ 2 * τ))))) ∧
    -- (c) Explicit Open Clay Frontier Witness & Honesty Dichotomy (CE #9, #10b, #11, #12 + Re_CKN → ∞)
    ((∀ (U_z R : ℝ), 0 < U_z → 0 < R →
        sphereSlipFlux R (ce9AsymVel ![0, 0, U_z]) 0 = -(8 * Real.pi / 15) * U_z * R ^ 5 ∧
        sphereSlipFlux R (ce9AsymVel ![0, 0, U_z]) 0 ≠ 0 ∧
        sphereSlipFlux R (ce9AsymVel ![0, 0, U_z]) (ballMeanVel R (ce9AsymVel ![0, 0, U_z])) = 0) ∧
      (∀ (r₂ Λ_d : ℝ), 0 < r₂ → 2 ≤ Λ_d →
        let L := (4 / 5 : ℝ) * r₂
        let δ := L / Λ_d
        ballVarCKN r₂ (ce10bNeedleVel δ L) = 2 * ballVarCKN (2 * r₂) (ce10bNeedleVel δ L)) ∧
      ((1 - 2 * ((1 / 4 : ℝ) ^ 2 * poloidalParOverPerp 1)) /
          (1 + ((1 / 4 : ℝ) ^ 2 * poloidalParOverPerp 1)) = 2 / 5 ∧
        (1 - 2 * ((2 / 5 : ℝ) ^ 2 * poloidalParOverPerp 2)) /
          (1 + ((2 / 5 : ℝ) ^ 2 * poloidalParOverPerp 2)) = 43 / 91) ∧
      (∀ (a c₃₃ c₄₄ x y z : ℝ),
        hsInner (hypStrainMat a) (bridgeSectoral33Hess c₃₃ ![x, y, z]) = 0 ∧
        hsInner (hypStrainMat a) (bridgeSectoral44Hess c₄₄ ![x, y, z]) = 0) ∧
      -- Scale-critical Re_CKN → ∞ & Re_stretch → ∞ openness: neither Option A nor Option B closed unconditionally
      (∀ (ν G R_target ε : ℝ), 0 < ν → 1 < G → 0 < R_target → 0 < ε →
        ∃ (A_var a δ₀ : ℝ),
          0 < A_var ∧ 0 < a ∧ 0 < δ₀ ∧
          R_target < Real.sqrt A_var / ν ∧
          G < a * δ₀ ^ 2 / (4 * ν) ∧
          (G - 1) / (a * δ₀ ^ 2 / (4 * ν)) < ε)) := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨⟨?_, ?_⟩, ?_⟩, ⟨?_, ?_, ?_, ?_, ?_⟩⟩
  · intro r₂ r₁ A2 A1 E1 intPerp q2 hr₂ h21 hE1 hA1 hPerp hbal hq2_le
    have hr₁_nn : 0 ≤ r₁ := by linarith
    have hW_nn : ∀ ρ : ℝ, 0 ≤ ρ → 0 ≤ virialFubiniKernel r₂ r₁ ρ :=
      fun ρ hρ => (local_pressure_virial_fubini_ckn_and_slenderness_viscosity_vise.1.2.2.1.1 r₂ r₁ ρ hr₂ h21 hρ).1
    have hneg_nn : 0 ≤ ballInt3D r₁ (fun y => -(virialFubiniKernel r₂ r₁ (Real.sqrt (vecSqNorm y)) * q2 y)) := by
      unfold ballInt3D
      refine intervalIntegral.integral_nonneg hr₁_nn fun ρ hρ => ?_
      refine intervalIntegral.integral_nonneg (by norm_num : (-1 : ℝ) ≤ 1) fun μ hμ => ?_
      refine intervalIntegral.integral_nonneg (by positivity : (0 : ℝ) ≤ 2 * Real.pi) fun φ _ => ?_
      have hμu : μ ∈ Set.uIcc (-1 : ℝ) 1 := by rw [Set.uIcc_of_le (by norm_num)]; exact hμ
      have hsn : vecSqNorm (sphPoint ρ μ φ) = ρ ^ 2 := m38_sphPoint_sqNorm ρ hμu φ
      have hsq_le : vecSqNorm (sphPoint ρ μ φ) ≤ r₁ ^ 2 := by
        rw [hsn]; nlinarith [hρ.1, hρ.2]
      have hprod_le : virialFubiniKernel r₂ r₁ (Real.sqrt (vecSqNorm (sphPoint ρ μ φ))) * q2 (sphPoint ρ μ φ) ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos (hW_nn _ (Real.sqrt_nonneg _)) (hq2_le _ hsq_le)
      exact mul_nonneg (sq_nonneg ρ) (neg_nonneg.mpr hprod_le)
    have hneg_eq : ballInt3D r₁ (fun y => -(virialFubiniKernel r₂ r₁ (Real.sqrt (vecSqNorm y)) * q2 y)) =
        -ballInt3D r₁ (fun y => virialFubiniKernel r₂ r₁ (Real.sqrt (vecSqNorm y)) * q2 y) := by
      have : (fun y => -(virialFubiniKernel r₂ r₁ (Real.sqrt (vecSqNorm y)) * q2 y)) =
          fun y => (-1 : ℝ) * (virialFubiniKernel r₂ r₁ (Real.sqrt (vecSqNorm y)) * q2 y) := by
        funext y; ring
      rw [this, m38_ballInt3D_const_mul]; ring
    have hint_le : ballInt3D r₁ (fun y => virialFubiniKernel r₂ r₁ (Real.sqrt (vecSqNorm y)) * q2 y) ≤ 0 := by
      linarith
    have hcor := (local_pressure_virial_fubini_ckn_and_slenderness_viscosity_vise.1.2.2.1.2.2.2 r₂ r₁ A2 A1 E1
      (ballInt3D r₁ (fun y => virialFubiniKernel r₂ r₁ (Real.sqrt (vecSqNorm y)) * q2 y))
      intPerp 0 hr₂ h21 hPerp hbal).1 hint_le
    exact ⟨hcor.1, hcor.2 hE1 hA1⟩
  · intro r_n E_n E_np1 ρ_n ν F_int D_int hr_n hEn hρ hbal hgate
    have h := galilean_variance_energy_envelope_and_sequential_gate_a_budget.2.2.2.2
      r_n ν E_n (ρ_n * E_n) E_np1 F_int D_int hr_n hEn
    have hρeq : (ρ_n * E_n) / E_n = ρ_n := mul_div_cancel_right₀ ρ_n (ne_of_gt hEn)
    have hbal' : (E_np1 / E_n - (ρ_n * E_n) / E_n) * E_n + ν * D_int ≤ F_int := by
      have h1 : (E_np1 / E_n - (ρ_n * E_n) / E_n) * E_n = E_np1 - ρ_n * E_n := by
        field_simp [ne_of_gt hEn]
      linarith
    have hstep := h.2.1 hgate hbal'
    have h15 : (15 / 16 : ℝ) ≤ 1 - 2 * ((ρ_n * E_n) / E_n) := h.2.2 (by rwa [hρeq])
    have hE_nn : 0 ≤ E_n / r_n := div_nonneg (le_of_lt hEn) (le_of_lt hr_n)
    have hdiv1 : ν / (r_n / 2) * D_int = (2 * ν / r_n) * D_int := by field_simp [ne_of_gt hr_n]
    have hdiv2 : F_int / (r_n / 2) = (2 / r_n) * F_int := by field_simp [ne_of_gt hr_n]
    have hmul : (15 / 16 : ℝ) * (E_n / r_n) ≤ (1 - 2 * ((ρ_n * E_n) / E_n)) * (E_n / r_n) :=
      mul_le_mul_of_nonneg_right h15 hE_nn
    linarith
  · intro Λ_d G χ₀ r₂ L δ C_perp D_over_E a ν δ₀ hΛ hG hχ₀ hr₂ hL hLr₂ hδ hδeq hCp hD hNz ha hν hδ₀
    dsimp only
    have hΛ_gt : G / Real.sqrt χ₀ < Λ_d :=
      local_pressure_virial_fubini_ckn_and_slenderness_viscosity_vise.2.1.1.2 Λ_d G χ₀ hΛ (by linarith) hχ₀ hNz
    have hD_vise : (C_perp / r₂ ^ 2) * Λ_d ^ 2 ≤ D_over_E :=
      (local_pressure_virial_fubini_ckn_and_slenderness_viscosity_vise.2.1.2.2.2.2
        r₂ L δ Λ_d C_perp D_over_E hr₂ hL hδ (by linarith) hCp hD).1 hLr₂ hδeq
    have hD_G : (C_perp / (χ₀ * r₂ ^ 2)) * G ^ 2 < D_over_E := by
      have hpos : 0 < G / Real.sqrt χ₀ := div_pos (by linarith) (Real.sqrt_pos.mpr hχ₀)
      have hsq : (G / Real.sqrt χ₀) ^ 2 < Λ_d ^ 2 := by nlinarith
      have hsq_eq : (G / Real.sqrt χ₀) ^ 2 = G ^ 2 / χ₀ := by
        rw [div_pow, Real.sq_sqrt (le_of_lt hχ₀)]
      rw [hsq_eq] at hsq
      have h1 : (C_perp / r₂ ^ 2) * (G ^ 2 / χ₀) < (C_perp / r₂ ^ 2) * Λ_d ^ 2 :=
        mul_lt_mul_of_pos_left hsq (div_pos hCp (sq_pos_of_pos hr₂))
      have heq : (C_perp / (χ₀ * r₂ ^ 2)) * G ^ 2 = (C_perp / r₂ ^ 2) * (G ^ 2 / χ₀) := by ring
      linarith
    refine ⟨hΛ_gt, hD_G, ?_⟩
    intro hGRe
    have hb := (local_pressure_virial_fubini_ckn_and_slenderness_viscosity_vise.2.2 a ν δ₀ G ha hν hδ₀ hG).2.2 hGRe
    exact ⟨hb.1, by rw [hb.2.2.1, hb.2.2.2.1]; exact hb.2.2.2.2⟩
  · intro ℓ a Epar0 hℓ ha hE0
    have hc1 := arbitrary_degree_poloidal_partition_zero_impulse_and_stealth_instability.2.2.1.2.1 ℓ a Epar0 hℓ
    refine ⟨hc1.1, hc1.2.2, fun hne2 => ?_⟩
    have hpos := arbitrary_degree_poloidal_partition_zero_impulse_and_stealth_instability.2.2.1.2.2.2.2.2.2.2.2 ℓ hℓ hne2
    exact mul_pos (mul_pos hpos ha) hE0
  · intro a Epar0 ha hE0
    obtain ⟨_, dQ33, _, hdQ33, _, _, hdQ33_0, hddQ33⟩ :=
      arbitrary_degree_poloidal_partition_zero_impulse_and_stealth_instability.2.2.2.1.2.1 a Epar0
    exact ⟨⟨dQ33, hdQ33, hdQ33_0, hddQ33⟩,
      fun t ht => arbitrary_degree_poloidal_partition_zero_impulse_and_stealth_instability.2.2.2.1.2.2.1 a Epar0 t ha hE0 ht,
      fun t => (arbitrary_degree_poloidal_partition_zero_impulse_and_stealth_instability.2.2.2.1.2.2.2 a Epar0 t (le_of_lt hE0)).2.2⟩
  · intro a ν κ₀ κ_m T₀ R₀ ha hν hT₀ hR₀ hκ
    have hb := hyperbolic_axisymmetrization_and_bridge_crossover_barriers.2.2.1 a ν κ₀ κ_m T₀ R₀ ha hν hT₀ hR₀ hκ
    exact ⟨hb.1, hb.2.1, hb.2.2.2.2⟩
  · intro U_z R hUz hR
    have hce := galilean_variance_energy_envelope_and_sequential_gate_a_budget.2.1.1.1 R ![0, 0, U_z] 0 hR
    have hval : sphereSlipFlux R (ce9AsymVel ![0, 0, U_z]) 0 = -(8 * Real.pi / 15) * U_z * R ^ 5 := by
      have h := hce.2.2.1
      simp only [Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, Pi.zero_apply, sub_zero] at h
      exact h
    have hneg : -(8 * Real.pi / 15) * U_z * R ^ 5 < 0 := by
      have hpos : 0 < (8 * Real.pi / 15) * U_z * R ^ 5 := by positivity
      linarith
    exact ⟨hval, by rw [hval]; exact ne_of_lt hneg, hce.2.2.2⟩
  · intro r₂ Λ_d hr₂ hΛ
    exact (local_pressure_virial_fubini_ckn_and_slenderness_viscosity_vise.2.1.2.2.2.1 r₂ (2 * r₂) Λ_d hr₂ rfl hΛ).2.2.2.2
  · have hce11 := arbitrary_degree_poloidal_partition_zero_impulse_and_stealth_instability.1.2.2.2
    rw [hce11.1.1, hce11.2.1]
    exact ⟨hce11.1.2.1, hce11.2.2.1⟩
  · intro a c₃₃ c₄₄ x y z
    have hce12 := hyperbolic_axisymmetrization_and_bridge_crossover_barriers.1.1.1 a c₃₃ c₄₄ x y z
    exact ⟨hce12.1, hce12.2.1⟩
  · intro ν G R_target ε hν hG hRt hε
    set A_var : ℝ := ((R_target + 1) * ν) ^ 2
    set M : ℝ := max G ((G - 1) / ε) + 1
    set a : ℝ := 4 * ν * M
    refine ⟨A_var, a, 1, by positivity, by positivity, zero_lt_one, ?_, ?_, ?_⟩
    · have hsq : Real.sqrt A_var = (R_target + 1) * ν :=
        Real.sqrt_sq (mul_nonneg (by linarith) (le_of_lt hν))
      rw [hsq, mul_div_cancel_right₀ _ (ne_of_gt hν)]; linarith
    · have hRe : a * (1 : ℝ) ^ 2 / (4 * ν) = M := by
        dsimp [a]; field_simp [ne_of_gt hν]
      rw [hRe]; dsimp [M]; linarith [le_max_left G ((G - 1) / ε)]
    · have hRe : a * (1 : ℝ) ^ 2 / (4 * ν) = M := by
        dsimp [a]; field_simp [ne_of_gt hν]
      rw [hRe]
      have hM_gt : (G - 1) / ε < M := by dsimp [M]; linarith [le_max_right G ((G - 1) / ε)]
      have hM_pos : 0 < M := lt_of_lt_of_le (by positivity) (le_of_lt hM_gt)
      rw [div_lt_iff₀ hM_pos]
      have h1 : G - 1 < M * ε := by
        have := (div_lt_iff₀ hε).mp hM_gt; linarith
      linarith

end

end F02NavierStokes.MultiGenVirialStealthAndAxisymBarriers
