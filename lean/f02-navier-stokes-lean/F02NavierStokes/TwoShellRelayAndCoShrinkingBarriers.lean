import F02NavierStokes.NestedBallTidalCouplingAndCKNBarriers

set_option autoImplicit false

/-!
# Module 36: Two-Shell Dynamical Relay, Co-Shrinking CKN Barriers, & Magic-Angle Detuning

Machine-checked Lean 4.35.0 formalization of **Theorems 96–100**, advancing Module 35
(`NestedBallTidalCouplingAndCKNBarriers`) from static concentric ball screening to the
time-dependent two-shell dynamical relay under the Zero-Global-Section Gate
(5/5 GREEN — zero `p(∞) = 0`, zero global `E₀`, zero eigenframes):

1. **Theorem 96 (`co_shrinking_ball_ckn_cocycle_and_moving_boundary_flux`):**
   - Global `C²` radial quintic cutoff `radialCutoffQuintic` extending Module 35's `cknCutoffStep`,
     exact co-shrinking time derivative `∂_t ψ = -(r'/r) s η'(s) ≤ 0`, exact Reynolds transport
     moving-boundary energy subtraction sign (`< 0` on `r < ρ < 2r`), and exact radial moments
     (`33/28`, `3/2`, and FTC cancellation `∫_0^2 (η + s η') = 0`).
   - Scale-critical CKN quotient paradox (`HasDerivAt`): exact quotient rule for `A = E/r`,
     homogeneous power-law drift `-2(β + 1)(-r'/r) A` (strict drain for `β > -1`, exact zero
     geometric drift at `L^{3,∞}`-critical `β = -1`, amplification for `-3/2 < β < -1`), and
     inner-supported core amplification.
   - Exact pointwise co-shrinking NS energy-dissipation cocycle (explicit `p_loc + p_harm` split)
     and exact `λ⁰` parabolic scaling invariance of all four integrated `Ȧ_ψ` cocycle weights.
   - Explicit globally-`C²`, compactly supported, divergence-free swirling witness (`HasDerivAt`
     exact zero divergence everywhere on `ℝ³`, closed-form 3D ball energy `(4096π/765765) e^(-2γt)`)
     simultaneously realizing `Ė_ψ < 0` and `Ȧ_ψ > 0`.
2. **Theorem 97 (`pointwise_q_dissipation_dominance_and_quadrupole_evolution_identity`):**
   - Zero-BC pointwise Frobenius Pythagorean identity `‖A‖_F² = S₂ + ½ W₂`, exact `2Q = ½ W₂ - S₂`,
     unconditional zero-IBP dominance `|2Q| ≤ ‖A‖_F²`, and exact attainment/zero `↔` classification
     (`S = 0`, `ω = 0`, `S₂ = ½ W₂`).
   - True 3D spherical-shell matrix integral neighbor-annulus tide bound
     `‖T_{A₀}‖_F ≤ (√6 / (4π r³)) D_{A₀}` and dyadic tower dissipation sums (`8⁻ᵏ` raw `> 87.5%`
     and `4⁻ᵏ` scale-invariant `> 75%`).
   - Exact basis-free chart-local `HasDerivAt` `Q`-evolution
     `Q̇ = -3 R + tr(S (Π_loc° + Π_harm°)) - tr(A V_visc)` (exact non-transposed `-(A * V_visc).trace`,
     free of the skew-vorticity transpose sign trap) and spatial `HasDerivAt`-certified viscous
     Laplacian identity `-(A ΔA).trace = ΔQ + ‖∇S‖_F² - ½ |∇ω|²`.
   - Full `O(3)` invariance (including reflections `det R = -1`) and pure-integer attainment &
     zero-tide balanced-shear witness (`pureShearGradMat γ` with `annularTidalMatInt3D = 0`).
3. **Theorem 98 (`annular_dissipation_floor_and_two_shell_energy_relay_ceiling`):**
   - Exact FTC dyadic epoch integral `∫_{t_n}^{t_{n+1}} (T - t)⁻² dt = 3 / (T - t_n)`, general
     `(κ, c₀)` viscosity-quantized annular dissipation floor for BOTH pure `A₀` (`2√6 π c₀ κ ν`)
     and the full multi-shell dyadic tower (`(3√6/2) π c₀ κ ν`, immune to outer-shell conspiracy),
     and exact `α = 2` (`c₀ = 2√6`) specializations linked to Module 35 Thm 94(c):
     `72πν` / `54πν` at start-of-epoch `κ = 3` and `18πν` / `(27/2)πν` at end-of-epoch `κ = 3/4`.
   - Physical-space two-shell energy relay threshold (`A_{n+1} ≥ A_n ↔ ρ_E(n) ≥ 1/2`), geometric
     decay under `ρ_max < 1/2`, and explicit finite-generation Gate-1 breach index.
   - Gross local influx + irreversible annular dissipation tax ceiling, strict depletion when
     `η_gross < 1/2 + c_diss ν² / A_n`, arithmetic extinction for `η_gross ≤ 1/2`, and exact sharp
     affine survival threshold `A_crit = 2 c_diss ν² / (2 η_gross - 1)` for `η_gross > 1/2`.
   - Global dissipation supercriticality honesty witness (`∑ ν r_n E_ann_* < 2 ν R₀ E_ann_*`,
     arbitrarily `< E₀`) contrasted with finite-step arrest of non-summable per-generation waste.
4. **Theorem 99 (`tidal_magic_angle_detuning_and_two_generation_handoff_dichotomy`):**
   - Basis-free uniaxial tide `T(a, e) = a(3 e ⊗ e - I)` on arbitrary `e ∈ S²`, exact detuning
     law `η_tidal = P₂(√c) = (3c - 1)/2`, magic angle `c_* = 1/3` (`arccos(1/√3)`), exact `S²`
     zero-average theorem for every symmetric traceless `T`, and compressive solid-angle majority
     (`1/√3 > 1/2`).
   - Constructive Duhamel solution `duhamelTubeVar`, exact stretch-then-compress Viscous Memory
     Quenching (`v(t_*) ≥ e^(-Λ(t_*)) v₀ + 4ν t_* + 4ν ∫ (Λ - Λ(t_*)) > v₀ + 4ν t_*`) with strict
     vorticity cap below pure diffusion, and explicit smooth cosine-detuning witness.
   - Exact constructive multi-generation handoff escape (`handoffVarInit` / `handoffTubeVar`) for
     every gain `G > 1`: finite blowup time `T_∞ = (G/(G-1)) τ₀ < ∞`, every individual tube still
     suffers post-handoff Viscous Memory Quenching at `t = 6 Δt_n`, yet `v_init(n) ≤ v₀ / Gⁿ → 0⁺`
     and peak vorticity `→ +∞`.
   - Unconditional logarithmic-dissipation identity `Λ(τ) = ln(v₀/v₁) + 4ν ∫_0^τ v⁻¹`, sharp
     `V_max` viscous surcharge (recovering `4ντ/v₀` on non-expanding tubes), unconditional
     non-negative-stretching bound `Λ(τ) ≥ ln((v₀ + 4ντ)/v₁)`, and minimum alignment duty cycle.
5. **Theorem 100 (`basis_free_net_pressure_braking_criterion_and_relay_frontier_dichotomy`):**
   - Exact basis-free net pressure-Hessian braking criterion
     `η_loc ‖Π_loc°‖_F + η_harm ‖Π_harm°‖_F < √(2/3) Q ↔ χ_cancel < 1 ↔ 𝒫_net < 0` and full `O(3)`
     invariance (including reflections `det R = -1` and axial sign `σ = ±1`).
   - Pure-integer scale-separation witness family `χ(s) = 7/(16s)`: core-center residual brake
     at `β = 1` (`1 - χ = 1/22 ∈ (2.3%, 5.1%)`, `𝒫_net = -288 < 0`) vs. softened neck
     over-compensation at `β = 3` (`χ = 7/2`, `𝒫_net = +4320 > 0`) and divergence as `s → 0⁺`.
   - Complete basis-free enstrophy-acceleration sign barrier
     `2 S₂ + √6 (η_loc ‖Π_loc°‖_F + η_harm ‖Π_harm°‖_F) < 2 Q ⇒ W₂'' < 0` with exact zero-gap
     boundary attainment witness (`2 S₂ + √6 η_harm ‖Π_harm°‖_F = 2 Q = 44`, `W₂'' = 0`).
   - Master Four-Gate Two-Shell Relay Frontier Dichotomy synthesizing Theorems 94 & 96–100:
     failure of ANY single gate forces Option A arrest/quenching, while simultaneous 4-gate
     realization is constructively certified at finite energy, finite dissipation, and finite time.

All proofs complete, standard three axioms only, default heartbeat budget, `-DautoImplicit=false`.
-/

namespace F02NavierStokes.TwoShellRelayAndCoShrinkingBarriers

open scoped BigOperators
open MeasureTheory
open Filter
open Matrix
open F02NavierStokes.LinearAlgebra3D
open F02NavierStokes.PressureHessianVieillefosseAndSelfDecompression
open F02NavierStokes.ChartSafeLocalBarriersAndGlobalSectionAudit
open F02NavierStokes.NestedBallTidalCouplingAndCKNBarriers

noncomputable section

-- ============================================================================
-- Public Definitions for Theorems 96–100
-- ============================================================================

/-- Unambiguous symmetric part `S = ½(A + Aᵀ)` of a `3×3` matrix. -/
abbrev sym3 (A : Mat3) : Mat3 :=
  PressureHessianVieillefosseAndSelfDecompression.symPart A

/-- Unambiguous skew-symmetric part `Ω = ½(A - Aᵀ)` of a `3×3` matrix. -/
abbrev skew3 (A : Mat3) : Mat3 :=
  PressureHessianVieillefosseAndSelfDecompression.skewPart A

/-- Standard Cartesian basis vector `e_k ∈ ℝ³` (`k : Fin 3`). -/
def stdAxis3 (k : Fin 3) : Vec3 := fun m => if m = k then (1 : ℝ) else 0

/-- Global `C²` radial quintic cutoff extending Module 35's `cknCutoffStep`:
`1` on `(-∞, 1]`, `cknCutoffStep s` on `[1, 2]`, and `0` on `[2, ∞)`. -/
def radialCutoffQuintic (s : ℝ) : ℝ :=
  if s ≤ 1 then 1 else if s ≤ 2 then cknCutoffStep s else 0

/-- Exact global first derivative of `radialCutoffQuintic` (everywhere `≤ 0`). -/
def radialCutoffQuinticDeriv (s : ℝ) : ℝ :=
  if s ≤ 1 then 0 else if s ≤ 2 then cknCutoffStepDeriv s else 0

/-- Exact global second derivative of `radialCutoffQuintic`. -/
def radialCutoffQuinticDeriv2 (s : ℝ) : ℝ :=
  if s ≤ 1 then 0 else if s ≤ 2 then cknCutoffStepDeriv2 s else 0

/-- Co-shrinking radial cutoff `ψ(ρ, t) = radialCutoffQuintic (ρ / r(t))`. -/
def coShrinkingCutoff (r : ℝ → ℝ) (ρ t : ℝ) : ℝ :=
  radialCutoffQuintic (ρ / r t)

/-- Exact time derivative `∂_t ψ = -(r'/r) · s · η'(s)` of the co-shrinking cutoff. -/
def coShrinkingCutoffTimeDeriv (r r' ρ : ℝ) : ℝ :=
  -(r' / r) * (ρ / r) * radialCutoffQuinticDeriv (ρ / r)

/-- Compactly supported globally-`C²` radial envelope `(1 - ρ²)³ · 1_{ρ ≤ 1}`. -/
def smoothCoreProfile (r2 : ℝ) : ℝ :=
  if r2 ≤ 1 then (1 - r2) ^ 3 else 0

/-- Exact global first derivative `-3 (1 - ρ²)² · 1_{ρ ≤ 1}` of `smoothCoreProfile`. -/
def smoothCoreProfileDeriv (r2 : ℝ) : ℝ :=
  if r2 ≤ 1 then -3 * (1 - r2) ^ 2 else 0

/-- Smooth globally-`C²` compactly supported divergence-free swirling velocity witness
`u(x, y, z, t) = exp(-γ t) · (1 - |x|²)³ · 1_{|x|≤1} · (-y, x, 0)`. -/
def coShrinkingCoreVel (γ x y z t : ℝ) : Vec3 :=
  let f := Real.exp (-γ * t) * smoothCoreProfile (x ^ 2 + y ^ 2 + z ^ 2)
  ![-y * f, x * f, 0]

/-- Exact 3D spherical ball kinetic energy integral on `B_{2 r}` weighted by `radialCutoffQuintic`. -/
def ballEnergyCutoff3D (r : ℝ) (uSq : ℝ → ℝ → ℝ → ℝ) : ℝ :=
  (1 / 2 : ℝ) *
    ∫ ρ in (0 : ℝ)..(2 * r), ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
      ρ ^ 2 * radialCutoffQuintic (ρ / r) *
        uSq (ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ)
            (ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ)
            (ρ * μ)

/-- Exact 3D spherical-shell scalar integral `∫_{A_0(r)} f(y) dy` over `r ≤ |y| ≤ 2r`. -/
def annularScalarInt3D (r : ℝ) (f : Vec3 → ℝ) : ℝ :=
  ∫ ρ in r..(2 * r), ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
    ρ ^ 2 * f ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
                ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ,
                ρ * μ]

/-- Exact 3D spherical-shell matrix integral `T_{A_0} = -∫_{A_0(r)} K(y) · 2Q(A(y)) dy`
defined entrywise via iterated `intervalIntegral`. -/
def annularTidalMatInt3D (r : ℝ) (A_field : Vec3 → Mat3) : Mat3 :=
  Matrix.of fun i j =>
    annularScalarInt3D r fun y => -(newtonQuadKernel y i j * (2 * invQ (A_field y)))

/-- Pure-integer pure-rotation velocity-gradient witness `A_rot` (`S = 0`, `2Q = +‖A‖_F² = 2`). -/
def pureRotGradMat : Mat3 := Matrix.of ![![0, -1, 0], ![1, 0, 0], ![0, 0, 0]]

/-- Pure-integer pure-strain velocity-gradient witness `A_str` (`ω = 0`, `2Q = -‖A‖_F² = -6`). -/
def pureStrainGradMat : Mat3 := axisymTidalMat 1

/-- Pure-shear velocity-gradient family `A_sh(γ)` (`‖A‖_F² = γ²`, yet `2Q = 0` identically!). -/
def pureShearGradMat (γ : ℝ) : Mat3 := Matrix.of ![![0, γ, 0], ![0, 0, 0], ![0, 0, 0]]

/-- Single neighbor-shell `A₀` viscosity-quantized dissipation floor `2 √6 π c₀ κ ν`. -/
def annulusDissFloorA0 (c₀ κ ν : ℝ) : ℝ := 2 * Real.sqrt 6 * Real.pi * c₀ * κ * ν

/-- Full dyadic-tower (`4⁻ᵏ` sum `< 4/3`) dissipation floor `(3 √6 / 2) π c₀ κ ν = (3/4) · A₀ floor`. -/
def annulusDissFloorTower (c₀ κ ν : ℝ) : ℝ := (3 * Real.sqrt 6 / 2) * Real.pi * c₀ * κ * ν

/-- Affine dissipation-tax critical survival amplitude `A_crit = 2 c_diss ν² / (2 η_gross - 1)`
for gross supply ratio `η_gross > 1/2`. -/
def affineSurvivalCrit (c_diss ν η_gross : ℝ) : ℝ :=
  (2 * c_diss * ν ^ 2) / (2 * η_gross - 1)

/-- Basis-free uniaxial traceless quadrupole tidal tensor `T(a, e) = a (3 e ⊗ e - I₃)`
for arbitrary unit axis `e ∈ S²` (`vecSqNorm e = 1`). Extensional pressure Hessian is `Π_harm° = -T`. -/
def uniaxialTideMat (a : ℝ) (e : Vec3) : Mat3 :=
  a • ((3 : ℝ) • outerProd e e - (1 : Mat3))

/-- Second Legendre polynomial detuning factor `P₂(√c) = (3 c - 1) / 2` for `c = (ω·e)² / |ω|²`. -/
def legendreP2Sq (c : ℝ) : ℝ := (3 * c - 1) / 2

/-- Constructive Duhamel solution `v(t) = exp(-Λ(t)) · (v₀ + 4 ν ∫_0^t exp(Λ(s)) ds)`
to the stretched-tube variance ODE `v'(t) = 4 ν - λ_s(t) v(t)`. -/
def duhamelTubeVar (ν v₀ : ℝ) (Lam : ℝ → ℝ) (t : ℝ) : ℝ :=
  Real.exp (-Lam t) * (v₀ + 4 * ν * ∫ s in (0 : ℝ)..t, Real.exp (Lam s))

/-- Smooth rotating-tide cumulative strain `Λ_cos(A, ω₀, t) = (A / ω₀) sin(ω₀ t)`
with strain rate `λ_s(t) = A cos(ω₀ t)` crossing the magic angle at `t_det = π / (2 ω₀)`. -/
def rotatingTideCumStrain (A ω₀ t : ℝ) : ℝ := (A / ω₀) * Real.sin (ω₀ * t)

/-- Generation-`n` handoff duration `Δt_n = (v₀ / (8 G ν)) / G^n` for Theorem 99(c). -/
def handoffStepTime (G ν v₀ : ℝ) (n : ℕ) : ℝ := (v₀ / (8 * G * ν)) / G ^ n

/-- Generation-`n` rotating-tide cumulative strain `Λ_n(s)` for Theorem 99(c). -/
def handoffCumStrain (G ν v₀ : ℝ) (n : ℕ) (s : ℝ) : ℝ :=
  let ωn := Real.pi / (6 * handoffStepTime G ν v₀ n)
  let An := 2 * ωn * Real.log (2 * G)
  rotatingTideCumStrain An ωn s

/-- Recursively constructed initial variance `v_init(n)` of generation `n` in Theorem 99(c). -/
def handoffVarInit (G ν v₀ : ℝ) : ℕ → ℝ
  | 0 => v₀
  | n + 1 =>
      duhamelTubeVar ν (handoffVarInit G ν v₀ n) (handoffCumStrain G ν v₀ n)
        (handoffStepTime G ν v₀ n)

/-- Full post-handoff trajectory `v_{tube, n}(s)` of generation `n` in Theorem 99(c). -/
def handoffTubeVar (G ν v₀ : ℝ) (n : ℕ) (s : ℝ) : ℝ :=
  duhamelTubeVar ν (handoffVarInit G ν v₀ n) (handoffCumStrain G ν v₀ n) s

/-- Basis-free signed tidal alignment efficiency `η(P°, ω) ∈ [-1, 1]`
normalized against Theorem 95(b)'s exact `2 √(2/3) W₂ ‖P°‖_F` ceiling (0 when `‖P°‖_F = 0` or `W₂ = 0`). -/
def tidalAlignEff (P0 : Mat3) (ω : Vec3) : ℝ :=
  let W2 := invW2 ω
  let nP := Real.sqrt (hsNormSq P0)
  if W2 = 0 ∨ nP = 0 then 0
  else (-2 * quadForm ω P0) / (2 * Real.sqrt (2 / 3 : ℝ) * W2 * nP)

/-- Exact basis-free net pressure-Hessian forcing `𝒫_net = -2 ωᵀ Π ω` on Ohkitani–Gibbon. -/
def netPressForcing (S P_loc0 P_harm0 : Mat3) (ω : Vec3) : ℝ :=
  let Q := invQ (S + skewOfOmega ω);
  -(4 / 3 : ℝ) * Q * invW2 ω - 2 * quadForm ω P_loc0 - 2 * quadForm ω P_harm0

/-- Dimensionless pressure-Hessian cancellation ratio `χ_cancel = -2 ωᵀ(Π_loc° + Π_harm°)ω / ((4/3) Q W₂)`. -/
def pressCancelRatio (S P_loc0 P_harm0 : Mat3) (ω : Vec3) : ℝ :=
  let Q := invQ (S + skewOfOmega ω)
  (-2 * quadForm ω (P_loc0 + P_harm0)) / ((4 / 3 : ℝ) * Q * invW2 ω)

/-- Complete basis-free Ohkitani–Gibbon enstrophy acceleration `W₂'' = 2 I₂ + 𝒫_net`. -/
def enstrophyAccelTotal (S P_loc0 P_harm0 : Mat3) (ω : Vec3) : ℝ :=
  2 * invI2 S ω + netPressForcing S P_loc0 P_harm0 ω

/-- Pure-integer scale-separation witness vorticity `ω = (0, 0, 12)` for Theorem 100(b). -/
def scaleSepOmega : Vec3 := ![0, 0, 12]

/-- Pure-integer scale-separation witness local traceless pressure Hessian `diag(1, -2, 1)`. -/
def scaleSepPloc0 : Mat3 := Matrix.diagonal ![1, -2, 1]

/-- Pure-integer scale-separation witness harmonic traceless pressure Hessian `diag(11, 11, -22)`. -/
def scaleSepPharm0 : Mat3 := Matrix.diagonal ![11, 11, -22]

-- ============================================================================
-- Private Shared Algebraic, Calculus, Matrix, and Integral Helpers
-- ============================================================================

private lemma m36_hsNormSq_expand (A : Mat3) :
    hsNormSq A =
      A 0 0 ^ 2 + A 0 1 ^ 2 + A 0 2 ^ 2 +
      A 1 0 ^ 2 + A 1 1 ^ 2 + A 1 2 ^ 2 +
      A 2 0 ^ 2 + A 2 1 ^ 2 + A 2 2 ^ 2 := by
  simp only [hsNormSq, hsInner, Matrix.trace, Matrix.diag, Matrix.mul_apply,
    Matrix.transpose_apply, Fin.sum_univ_three]
  ring

private lemma m36_hsInner_expand (A B : Mat3) :
    hsInner A B =
      A 0 0 * B 0 0 + A 0 1 * B 0 1 + A 0 2 * B 0 2 +
      A 1 0 * B 1 0 + A 1 1 * B 1 1 + A 1 2 * B 1 2 +
      A 2 0 * B 2 0 + A 2 1 * B 2 1 + A 2 2 * B 2 2 := by
  simp only [hsInner, Matrix.trace, Matrix.diag, Matrix.mul_apply,
    Matrix.transpose_apply, Fin.sum_univ_three]
  ring

private lemma m36_hsNormSq_eq_zero_iff (A : Mat3) :
    hsNormSq A = 0 ↔ A = 0 := by
  constructor
  · intro h
    rw [m36_hsNormSq_expand] at h
    have hsq : ∀ i j : Fin 3, 0 ≤ A i j ^ 2 := fun i j => sq_nonneg (A i j)
    have h00 : A 0 0 = 0 := by
      nlinarith [hsq 0 0, hsq 0 1, hsq 0 2, hsq 1 0, hsq 1 1, hsq 1 2, hsq 2 0, hsq 2 1, hsq 2 2]
    have h01 : A 0 1 = 0 := by
      nlinarith [hsq 0 0, hsq 0 1, hsq 0 2, hsq 1 0, hsq 1 1, hsq 1 2, hsq 2 0, hsq 2 1, hsq 2 2]
    have h02 : A 0 2 = 0 := by
      nlinarith [hsq 0 0, hsq 0 1, hsq 0 2, hsq 1 0, hsq 1 1, hsq 1 2, hsq 2 0, hsq 2 1, hsq 2 2]
    have h10 : A 1 0 = 0 := by
      nlinarith [hsq 0 0, hsq 0 1, hsq 0 2, hsq 1 0, hsq 1 1, hsq 1 2, hsq 2 0, hsq 2 1, hsq 2 2]
    have h11 : A 1 1 = 0 := by
      nlinarith [hsq 0 0, hsq 0 1, hsq 0 2, hsq 1 0, hsq 1 1, hsq 1 2, hsq 2 0, hsq 2 1, hsq 2 2]
    have h12 : A 1 2 = 0 := by
      nlinarith [hsq 0 0, hsq 0 1, hsq 0 2, hsq 1 0, hsq 1 1, hsq 1 2, hsq 2 0, hsq 2 1, hsq 2 2]
    have h20 : A 2 0 = 0 := by
      nlinarith [hsq 0 0, hsq 0 1, hsq 0 2, hsq 1 0, hsq 1 1, hsq 1 2, hsq 2 0, hsq 2 1, hsq 2 2]
    have h21 : A 2 1 = 0 := by
      nlinarith [hsq 0 0, hsq 0 1, hsq 0 2, hsq 1 0, hsq 1 1, hsq 1 2, hsq 2 0, hsq 2 1, hsq 2 2]
    have h22 : A 2 2 = 0 := by
      nlinarith [hsq 0 0, hsq 0 1, hsq 0 2, hsq 1 0, hsq 1 1, hsq 1 2, hsq 2 0, hsq 2 1, hsq 2 2]
    ext i j
    fin_cases i <;> fin_cases j <;> simp [h00, h01, h02, h10, h11, h12, h20, h21, h22]
  · intro h
    subst h
    simp [m36_hsNormSq_expand]

private lemma m36_vecSqNorm_eq_zero_iff (v : Vec3) :
    vecSqNorm v = 0 ↔ v = 0 := by
  constructor
  · intro h
    simp only [vecSqNorm, Fin.sum_univ_three] at h
    have h0 : v 0 = 0 := by nlinarith [sq_nonneg (v 0), sq_nonneg (v 1), sq_nonneg (v 2)]
    have h1 : v 1 = 0 := by nlinarith [sq_nonneg (v 0), sq_nonneg (v 1), sq_nonneg (v 2)]
    have h2 : v 2 = 0 := by nlinarith [sq_nonneg (v 0), sq_nonneg (v 1), sq_nonneg (v 2)]
    ext i
    fin_cases i <;> simp [h0, h1, h2]
  · intro h
    subst h
    simp [vecSqNorm]

private lemma m36_mat3_sym_entries {M : Mat3} (hM : Mᵀ = M) :
    M 1 0 = M 0 1 ∧ M 2 0 = M 0 2 ∧ M 2 1 = M 1 2 := by
  refine ⟨?_, ?_, ?_⟩
  · simpa [Matrix.transpose_apply] using congr_fun (congr_fun hM 0) 1
  · simpa [Matrix.transpose_apply] using congr_fun (congr_fun hM 0) 2
  · simpa [Matrix.transpose_apply] using congr_fun (congr_fun hM 1) 2

private lemma m36_trace_expand (A : Mat3) :
    A.trace = A 0 0 + A 1 1 + A 2 2 := by
  simp only [Matrix.trace, Matrix.diag, Fin.sum_univ_three]

private lemma m36_ortho_mul_transpose {R : Mat3} (hR : Rᵀ * R = 1) : R * Rᵀ = 1 :=
  mul_eq_one_comm.mp hR

private lemma m36_int_pow_ab (a b : ℝ) (n : ℕ) :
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

private lemma m36_int_cos_2pi : ∫ φ in (0 : ℝ)..(2 * Real.pi), Real.cos φ = 0 := by
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := Real.sin) (f' := Real.cos) (a := 0) (b := 2 * Real.pi)
    (fun φ _ => Real.hasDerivAt_sin φ)
    (Continuous.intervalIntegrable (by fun_prop) _ _)
  rw [hftc]; simp [Real.sin_two_pi]

private lemma m36_int_sin_2pi : ∫ φ in (0 : ℝ)..(2 * Real.pi), Real.sin φ = 0 := by
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := -Real.cos) (f' := Real.sin) (a := 0) (b := 2 * Real.pi)
    (fun φ _ => by simpa using (Real.hasDerivAt_cos φ).neg)
    (Continuous.intervalIntegrable Real.continuous_sin _ _)
  rw [hftc]; simp [Real.cos_two_pi]

private lemma m36_int_cos_sq_2pi :
    ∫ φ in (0 : ℝ)..(2 * Real.pi), (Real.cos φ) ^ 2 = Real.pi := by
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := fun φ => φ / 2 + Real.sin (2 * φ) / 4)
    (f' := fun φ => (Real.cos φ) ^ 2)
    (a := 0) (b := 2 * Real.pi)
    (fun φ _ => by
      have h1 : HasDerivAt (fun x : ℝ => x / 2) (1 / 2) φ := by
        simpa using (hasDerivAt_id φ).div_const (2 : ℝ)
      have h2 : HasDerivAt (fun x : ℝ => Real.sin (2 * x) / 4) (Real.cos (2 * φ) / 2) φ := by
        have h2a := (Real.hasDerivAt_sin (2 * φ)).comp φ
          (by simpa using (hasDerivAt_id φ).const_mul (2 : ℝ))
        refine (h2a.div_const 4).congr_deriv ?_; ring
      refine (h1.add h2).congr_deriv ?_
      rw [Real.cos_two_mul]; ring)
    (Continuous.intervalIntegrable (by fun_prop) _ _)
  rw [hftc]
  have hs : Real.sin (2 * (2 * Real.pi)) = 0 := by
    rw [show 2 * (2 * Real.pi) = (4 : ℕ) * Real.pi by ring]
    exact Real.sin_nat_mul_pi 4
  rw [hs]; simp

private lemma m36_int_sin_sq_2pi :
    ∫ φ in (0 : ℝ)..(2 * Real.pi), (Real.sin φ) ^ 2 = Real.pi := by
  have h1 : ∫ φ in (0 : ℝ)..(2 * Real.pi), ((Real.sin φ) ^ 2 + (Real.cos φ) ^ 2) = 2 * Real.pi := by
    have heq : (fun φ : ℝ => (Real.sin φ) ^ 2 + (Real.cos φ) ^ 2) = fun _ => (1 : ℝ) := by
      funext φ; exact Real.sin_sq_add_cos_sq φ
    rw [heq, intervalIntegral.integral_const, smul_eq_mul]; ring
  rw [intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
    (Continuous.intervalIntegrable (by fun_prop) _ _), m36_int_cos_sq_2pi] at h1
  linarith

private lemma m36_int_cos_sin_2pi :
    ∫ φ in (0 : ℝ)..(2 * Real.pi), Real.cos φ * Real.sin φ = 0 := by
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := fun φ => (Real.sin φ) ^ 2 / 2)
    (f' := fun φ => Real.cos φ * Real.sin φ)
    (a := 0) (b := 2 * Real.pi)
    (fun φ _ => by
      have h := ((Real.hasDerivAt_sin φ).pow 2).div_const 2
      refine h.congr_deriv ?_; ring)
    (Continuous.intervalIntegrable (by fun_prop) _ _)
  rw [hftc]; simp [Real.sin_two_pi]

/-- Universal piecewise-`C¹` gluing lemma at a junction `a : ℝ` using only `isLittleO`. -/
private lemma m36_hasDerivAt_glue {f g h : ℝ → ℝ} {d a δ : ℝ}
    (hδ : 0 < δ)
    (hg : HasDerivAt g d a) (hh : HasDerivAt h d a)
    (hfa_g : f a = g a) (hfa_h : f a = h a)
    (hleft : ∀ x, a - δ < x → x ≤ a → f x = g x)
    (hright : ∀ x, a ≤ x → x < a + δ → f x = h x) :
    HasDerivAt f d a := by
  rw [hasDerivAt_iff_isLittleO] at hg hh ⊢
  rw [Asymptotics.isLittleO_iff] at hg hh ⊢
  intro c hc
  have h_ioo : Set.Ioo (a - δ) (a + δ) ∈ nhds a :=
    Ioo_mem_nhds (by linarith) (by linarith)
  filter_upwards [hg hc, hh hc, h_ioo] with x hxg hxh hxI
  rcases le_total x a with hle | hge
  · rw [hleft x hxI.1 hle, hfa_g]; exact hxg
  · rw [hright x hge hxI.2, hfa_h]; exact hxh

-- ============================================================================
-- Theorem 96: Co-Shrinking Ball CKN Cocycle & Moving-Boundary Flux
-- ============================================================================

private lemma radialCutoffQuintic_hasDerivAt (s : ℝ) :
    HasDerivAt radialCutoffQuintic (radialCutoffQuinticDeriv s) s := by
  have h93 := ckn_local_cocycle_and_campanato_morrey_regularity_dichotomy.1.1
  obtain ⟨hderiv, hstep1, hstep2, hd1, hd2, _, _, _, _⟩ := h93
  rcases lt_trichotomy s 1 with hs1 | rfl | hs1
  · have hEq : radialCutoffQuintic =ᶠ[nhds s] fun _ => (1 : ℝ) := by
      filter_upwards [gt_mem_nhds hs1] with t ht
      simp [radialCutoffQuintic, le_of_lt ht]
    have hval : radialCutoffQuinticDeriv s = 0 := by
      simp [radialCutoffQuinticDeriv, le_of_lt hs1]
    rw [hval]
    exact (hasDerivAt_const s (1 : ℝ)).congr_of_eventuallyEq hEq
  · have hval : radialCutoffQuinticDeriv 1 = 0 := by simp [radialCutoffQuinticDeriv]
    rw [hval]
    refine m36_hasDerivAt_glue (δ := (1 / 2 : ℝ)) (by norm_num)
      (hasDerivAt_const (1 : ℝ) (1 : ℝ))
      (by simpa [hd1] using (hderiv 1).1)
      (by simp [radialCutoffQuintic])
      (by simp [radialCutoffQuintic, hstep1])
      (fun x _ hx => by simp [radialCutoffQuintic, hx])
      (fun x hx1 hx2 => by
        rcases eq_or_lt_of_le hx1 with rfl | hlt
        · simp [radialCutoffQuintic, hstep1]
        · have hnot : ¬ (x ≤ 1) := not_le.mpr hlt
          have hle2 : x ≤ 2 := by linarith
          simp [radialCutoffQuintic, hnot, hle2])
  · rcases lt_trichotomy s 2 with hs2 | rfl | hs2
    · have hEq : radialCutoffQuintic =ᶠ[nhds s] cknCutoffStep := by
        filter_upwards [Ioo_mem_nhds hs1 hs2] with t ht
        simp [radialCutoffQuintic, not_le.mpr ht.1, le_of_lt ht.2]
      have hval : radialCutoffQuinticDeriv s = cknCutoffStepDeriv s := by
        simp [radialCutoffQuinticDeriv, not_le.mpr hs1, le_of_lt hs2]
      rw [hval]
      exact (hderiv s).1.congr_of_eventuallyEq hEq
    · have hval : radialCutoffQuinticDeriv 2 = 0 := by
        simp [radialCutoffQuinticDeriv, hd2]
      rw [hval]
      refine m36_hasDerivAt_glue (δ := (1 / 2 : ℝ)) (by norm_num)
        (by simpa [hd2] using (hderiv 2).1)
        (hasDerivAt_const (2 : ℝ) (0 : ℝ))
        (by simp [radialCutoffQuintic, hstep2])
        (by simp [radialCutoffQuintic, hstep2])
        (fun x hx1 hx2 => by
          have hgt1 : ¬ (x ≤ 1) := by linarith
          simp [radialCutoffQuintic, hgt1, hx2])
        (fun x hx1 _ => by
          rcases eq_or_lt_of_le hx1 with rfl | hlt
          · simp [radialCutoffQuintic, hstep2]
          · have hgt1 : ¬ (x ≤ 1) := by linarith
            have hgt2 : ¬ (x ≤ 2) := not_le.mpr hlt
            simp [radialCutoffQuintic, hgt1, hgt2])
    · have hEq : radialCutoffQuintic =ᶠ[nhds s] fun _ => (0 : ℝ) := by
        filter_upwards [lt_mem_nhds hs2] with t ht
        have hgt1 : ¬ (t ≤ 1) := by linarith
        have hgt2 : ¬ (t ≤ 2) := not_le.mpr ht
        simp [radialCutoffQuintic, hgt1, hgt2]
      have hval : radialCutoffQuinticDeriv s = 0 := by
        have hgt1 : ¬ (s ≤ 1) := by linarith
        have hgt2 : ¬ (s ≤ 2) := not_le.mpr hs2
        simp [radialCutoffQuinticDeriv, hgt1, hgt2]
      rw [hval]
      exact (hasDerivAt_const s (0 : ℝ)).congr_of_eventuallyEq hEq

private lemma radialCutoffQuinticDeriv_hasDerivAt (s : ℝ) :
    HasDerivAt radialCutoffQuinticDeriv (radialCutoffQuinticDeriv2 s) s := by
  have h93 := ckn_local_cocycle_and_campanato_morrey_regularity_dichotomy.1.1
  obtain ⟨hderiv, _, _, hd1, hd2, hdd1, hdd2, _, _⟩ := h93
  rcases lt_trichotomy s 1 with hs1 | rfl | hs1
  · have hEq : radialCutoffQuinticDeriv =ᶠ[nhds s] fun _ => (0 : ℝ) := by
      filter_upwards [gt_mem_nhds hs1] with t ht
      simp [radialCutoffQuinticDeriv, le_of_lt ht]
    have hval : radialCutoffQuinticDeriv2 s = 0 := by
      simp [radialCutoffQuinticDeriv2, le_of_lt hs1]
    rw [hval]
    exact (hasDerivAt_const s (0 : ℝ)).congr_of_eventuallyEq hEq
  · have hval : radialCutoffQuinticDeriv2 1 = 0 := by simp [radialCutoffQuinticDeriv2]
    rw [hval]
    refine m36_hasDerivAt_glue (δ := (1 / 2 : ℝ)) (by norm_num)
      (hasDerivAt_const (1 : ℝ) (0 : ℝ))
      (by simpa [hdd1] using (hderiv 1).2)
      (by simp [radialCutoffQuinticDeriv])
      (by simp [radialCutoffQuinticDeriv, hd1])
      (fun x _ hx => by simp [radialCutoffQuinticDeriv, hx])
      (fun x hx1 hx2 => by
        rcases eq_or_lt_of_le hx1 with rfl | hlt
        · simp [radialCutoffQuinticDeriv, hd1]
        · have hnot : ¬ (x ≤ 1) := not_le.mpr hlt
          have hle2 : x ≤ 2 := by linarith
          simp [radialCutoffQuinticDeriv, hnot, hle2])
  · rcases lt_trichotomy s 2 with hs2 | rfl | hs2
    · have hEq : radialCutoffQuinticDeriv =ᶠ[nhds s] cknCutoffStepDeriv := by
        filter_upwards [Ioo_mem_nhds hs1 hs2] with t ht
        simp [radialCutoffQuinticDeriv, not_le.mpr ht.1, le_of_lt ht.2]
      have hval : radialCutoffQuinticDeriv2 s = cknCutoffStepDeriv2 s := by
        simp [radialCutoffQuinticDeriv2, not_le.mpr hs1, le_of_lt hs2]
      rw [hval]
      exact (hderiv s).2.congr_of_eventuallyEq hEq
    · have hval : radialCutoffQuinticDeriv2 2 = 0 := by
        simp [radialCutoffQuinticDeriv2, hdd2]
      rw [hval]
      refine m36_hasDerivAt_glue (δ := (1 / 2 : ℝ)) (by norm_num)
        (by simpa [hdd2] using (hderiv 2).2)
        (hasDerivAt_const (2 : ℝ) (0 : ℝ))
        (by simp [radialCutoffQuinticDeriv, hd2])
        (by simp [radialCutoffQuinticDeriv, hd2])
        (fun x hx1 hx2 => by
          have hgt1 : ¬ (x ≤ 1) := by linarith
          simp [radialCutoffQuinticDeriv, hgt1, hx2])
        (fun x hx1 _ => by
          rcases eq_or_lt_of_le hx1 with rfl | hlt
          · simp [radialCutoffQuinticDeriv, hd2]
          · have hgt1 : ¬ (x ≤ 1) := by linarith
            have hgt2 : ¬ (x ≤ 2) := not_le.mpr hlt
            simp [radialCutoffQuinticDeriv, hgt1, hgt2])
    · have hEq : radialCutoffQuinticDeriv =ᶠ[nhds s] fun _ => (0 : ℝ) := by
        filter_upwards [lt_mem_nhds hs2] with t ht
        have hgt1 : ¬ (t ≤ 1) := by linarith
        have hgt2 : ¬ (t ≤ 2) := not_le.mpr ht
        simp [radialCutoffQuinticDeriv, hgt1, hgt2]
      have hval : radialCutoffQuinticDeriv2 s = 0 := by
        have hgt1 : ¬ (s ≤ 1) := by linarith
        have hgt2 : ¬ (s ≤ 2) := not_le.mpr hs2
        simp [radialCutoffQuinticDeriv2, hgt1, hgt2]
      rw [hval]
      exact (hasDerivAt_const s (0 : ℝ)).congr_of_eventuallyEq hEq

private lemma radialCutoffQuintic_continuous : Continuous radialCutoffQuintic :=
  continuous_iff_continuousAt.mpr fun s => (radialCutoffQuintic_hasDerivAt s).continuousAt

private lemma radialCutoffQuinticDeriv_continuous : Continuous radialCutoffQuinticDeriv :=
  continuous_iff_continuousAt.mpr fun s => (radialCutoffQuinticDeriv_hasDerivAt s).continuousAt

private lemma smoothCoreProfile_hasDerivAt (r2 : ℝ) :
    HasDerivAt smoothCoreProfile (smoothCoreProfileDeriv r2) r2 := by
  have hpoly : ∀ x : ℝ, HasDerivAt (fun u : ℝ => (1 - u) ^ 3) (-3 * (1 - x) ^ 2) x := by
    intro x
    have h1 : HasDerivAt (fun u : ℝ => 1 - u) (-1) x := by
      have h := (hasDerivAt_id x).neg.const_add (1 : ℝ)
      exact (h.congr_of_eventuallyEq (Filter.Eventually.of_forall fun u => by simp; ring))
    refine (h1.pow 3).congr_deriv ?_; ring
  rcases lt_trichotomy r2 1 with hlt | rfl | hgt
  · have hEq : smoothCoreProfile =ᶠ[nhds r2] fun u => (1 - u) ^ 3 := by
      filter_upwards [gt_mem_nhds hlt] with u hu
      simp [smoothCoreProfile, le_of_lt hu]
    have hval : smoothCoreProfileDeriv r2 = -3 * (1 - r2) ^ 2 := by
      simp [smoothCoreProfileDeriv, le_of_lt hlt]
    rw [hval]
    exact (hpoly r2).congr_of_eventuallyEq hEq
  · have hval : smoothCoreProfileDeriv 1 = 0 := by simp [smoothCoreProfileDeriv]
    rw [hval]
    refine m36_hasDerivAt_glue (δ := (1 / 2 : ℝ)) (by norm_num)
      (by simpa using hpoly 1)
      (hasDerivAt_const (1 : ℝ) (0 : ℝ))
      (by simp [smoothCoreProfile])
      (by simp [smoothCoreProfile])
      (fun u _ hu => by simp [smoothCoreProfile, hu])
      (fun u hu _ => by
        rcases eq_or_lt_of_le hu with rfl | hlt
        · simp [smoothCoreProfile]
        · simp [smoothCoreProfile, not_le.mpr hlt])
  · have hEq : smoothCoreProfile =ᶠ[nhds r2] fun _ => (0 : ℝ) := by
      filter_upwards [lt_mem_nhds hgt] with u hu
      simp [smoothCoreProfile, not_le.mpr hu]
    have hval : smoothCoreProfileDeriv r2 = 0 := by
      simp [smoothCoreProfileDeriv, not_le.mpr hgt]
    rw [hval]
    exact (hasDerivAt_const r2 (0 : ℝ)).congr_of_eventuallyEq hEq

private lemma smoothCoreProfile_continuous : Continuous smoothCoreProfile :=
  continuous_iff_continuousAt.mpr fun r2 => (smoothCoreProfile_hasDerivAt r2).continuousAt

private lemma thm96_part_a :
    (∀ s : ℝ,
      HasDerivAt radialCutoffQuintic (radialCutoffQuinticDeriv s) s ∧
      HasDerivAt radialCutoffQuinticDeriv (radialCutoffQuinticDeriv2 s) s ∧
      0 ≤ radialCutoffQuintic s ∧ radialCutoffQuintic s ≤ 1 ∧
      radialCutoffQuinticDeriv s ≤ 0 ∧
      (1 < s → s < 2 → radialCutoffQuinticDeriv s < 0) ∧
      |s * radialCutoffQuinticDeriv s| ≤ 15 / 4) ∧
    (∀ (r e : ℝ → ℝ) (r' e' t ρ : ℝ),
      0 < r t → 0 ≤ ρ →
      HasDerivAt r r' t → HasDerivAt e e' t →
      HasDerivAt (fun τ => coShrinkingCutoff r ρ τ) (coShrinkingCutoffTimeDeriv (r t) r' ρ) t ∧
      HasDerivAt (fun τ => coShrinkingCutoff r ρ τ * e τ)
        (coShrinkingCutoff r ρ t * e' + coShrinkingCutoffTimeDeriv (r t) r' ρ * e t) t ∧
      (r' < 0 → 0 ≤ e t →
        coShrinkingCutoffTimeDeriv (r t) r' ρ ≤ 0 ∧
        coShrinkingCutoffTimeDeriv (r t) r' ρ * e t ≤ 0 ∧
        (r t < ρ → ρ < 2 * r t → 0 < e t →
          coShrinkingCutoffTimeDeriv (r t) r' ρ * e t < 0))) ∧
    ((∫ s in (0 : ℝ)..2, radialCutoffQuintic s * s ^ 2) = 33 / 28 ∧
      (∫ s in (0 : ℝ)..2, radialCutoffQuintic s) = 3 / 2 ∧
      (∫ s in (0 : ℝ)..2, (radialCutoffQuintic s + s * radialCutoffQuinticDeriv s)) = 0) := by
  obtain ⟨_, _, _, _, _, _, _, h93_bds, _⟩ :=
    ckn_local_cocycle_and_campanato_morrey_regularity_dichotomy.1.1
  refine ⟨?_, ?_, ?_⟩
  · intro s
    refine ⟨radialCutoffQuintic_hasDerivAt s, radialCutoffQuinticDeriv_hasDerivAt s, ?_, ?_, ?_, ?_, ?_⟩
    · unfold radialCutoffQuintic
      split_ifs with h1 h2
      · norm_num
      · exact (h93_bds s ⟨le_of_not_ge h1, h2⟩).1
      · norm_num
    · unfold radialCutoffQuintic
      split_ifs with h1 h2
      · norm_num
      · exact (h93_bds s ⟨le_of_not_ge h1, h2⟩).2.1
      · norm_num
    · unfold radialCutoffQuinticDeriv
      split_ifs with h1 h2
      · norm_num
      · unfold cknCutoffStepDeriv
        nlinarith [sq_nonneg (s - 1), sq_nonneg (2 - s)]
      · norm_num
    · intro hs1 hs2
      have hnot : ¬ (s ≤ 1) := not_le.mpr hs1
      have hle2 : s ≤ 2 := le_of_lt hs2
      simp only [radialCutoffQuinticDeriv, hnot, hle2, ↓reduceIte, cknCutoffStepDeriv]
      have hpos1 : 0 < (s - 1) ^ 2 := sq_pos_of_pos (by linarith)
      have hpos2 : 0 < (2 - s) ^ 2 := sq_pos_of_pos (by linarith)
      nlinarith
    · unfold radialCutoffQuinticDeriv
      split_ifs with h1 h2
      · norm_num
      · have hs_ge : 1 ≤ s := le_of_not_ge h1
        have hd_le : |cknCutoffStepDeriv s| ≤ 15 / 8 := (h93_bds s ⟨hs_ge, h2⟩).2.2.1
        rw [abs_mul, abs_of_nonneg (by linarith : 0 ≤ s)]
        have h0 : 0 ≤ |cknCutoffStepDeriv s| := abs_nonneg _
        nlinarith
      · norm_num
  · intro r e r' e' t ρ hrt hρ hr he
    have hrne : r t ≠ 0 := ne_of_gt hrt
    have hdiv : HasDerivAt (fun τ => ρ / r τ) (-(r' / r t) * (ρ / r t)) t := by
      have h1 := (hasDerivAt_const t ρ).div hr hrne
      refine h1.congr_deriv ?_
      field_simp [hrne]
      ring
    have hψ : HasDerivAt (fun τ => coShrinkingCutoff r ρ τ)
        (coShrinkingCutoffTimeDeriv (r t) r' ρ) t := by
      have hcomp := (radialCutoffQuintic_hasDerivAt (ρ / r t)).comp t hdiv
      refine hcomp.congr_deriv ?_
      unfold coShrinkingCutoffTimeDeriv
      ring
    refine ⟨hψ, ?_, ?_⟩
    · have hmul := hψ.mul he
      refine hmul.congr_deriv ?_
      ring
    · intro hr' het
      have hs_nn : 0 ≤ ρ / r t := div_nonneg hρ (le_of_lt hrt)
      have hneg_r : 0 < -(r' / r t) := by
        have : r' / r t < 0 := div_neg_of_neg_of_pos hr' hrt
        linarith
      have hη'_le : radialCutoffQuinticDeriv (ρ / r t) ≤ 0 := by
        unfold radialCutoffQuinticDeriv
        split_ifs with h1 h2
        · norm_num
        · unfold cknCutoffStepDeriv; nlinarith [sq_nonneg (ρ / r t - 1), sq_nonneg (2 - ρ / r t)]
        · norm_num
      have hdt_le : coShrinkingCutoffTimeDeriv (r t) r' ρ ≤ 0 := by
        unfold coShrinkingCutoffTimeDeriv
        have hprod_nn : 0 ≤ -(r' / r t) * (ρ / r t) := mul_nonneg (le_of_lt hneg_r) hs_nn
        exact mul_nonpos_of_nonneg_of_nonpos hprod_nn hη'_le
      refine ⟨hdt_le, mul_nonpos_of_nonpos_of_nonneg hdt_le het, ?_⟩
      intro hlt1 hlt2 het_pos
      have hs1 : 1 < ρ / r t := (one_lt_div hrt).mpr hlt1
      have hs2 : ρ / r t < 2 := (div_lt_iff₀ hrt).mpr hlt2
      have hη'_neg : radialCutoffQuinticDeriv (ρ / r t) < 0 := by
        have hnot : ¬ (ρ / r t ≤ 1) := not_le.mpr hs1
        have hle2 : ρ / r t ≤ 2 := le_of_lt hs2
        simp only [radialCutoffQuinticDeriv, hnot, hle2, ↓reduceIte, cknCutoffStepDeriv]
        have hpos1 : 0 < (ρ / r t - 1) ^ 2 := sq_pos_of_pos (by linarith)
        have hpos2 : 0 < (2 - ρ / r t) ^ 2 := sq_pos_of_pos (by linarith)
        nlinarith
      have hdt_neg : coShrinkingCutoffTimeDeriv (r t) r' ρ < 0 := by
        unfold coShrinkingCutoffTimeDeriv
        have hprod_pos : 0 < -(r' / r t) * (ρ / r t) := mul_pos hneg_r (by linarith)
        exact mul_neg_of_pos_of_neg hprod_pos hη'_neg
      exact mul_neg_of_neg_of_pos hdt_neg het_pos
  · have hcont_q : Continuous radialCutoffQuintic := radialCutoffQuintic_continuous
    have hcont_qd : Continuous radialCutoffQuinticDeriv := radialCutoffQuinticDeriv_continuous
    have hstep1 : cknCutoffStep 1 = 1 :=
      ckn_local_cocycle_and_campanato_morrey_regularity_dichotomy.1.1.2.1
    refine ⟨?_, ?_, ?_⟩
    · -- ∫_0^2 η(s) s^2 ds = 33/28
      have hcont_q2 : Continuous (fun s : ℝ => radialCutoffQuintic s * s ^ 2) :=
        hcont_q.mul (by fun_prop)
      have hsplit := (intervalIntegral.integral_add_adjacent_intervals
        (μ := volume) (a := (0 : ℝ)) (b := 1) (c := 2)
        (hcont_q2.intervalIntegrable 0 1)
        (hcont_q2.intervalIntegrable 1 2)).symm
      rw [hsplit]
      have hI1 : ∫ s in (0 : ℝ)..1, radialCutoffQuintic s * s ^ 2 = 1 / 3 := by
        have hcongr : ∫ s in (0 : ℝ)..1, radialCutoffQuintic s * s ^ 2 =
            ∫ s in (0 : ℝ)..1, s ^ 2 := by
          refine intervalIntegral.integral_congr fun s hs => ?_
          rw [Set.uIcc_of_le (by norm_num : (0 : ℝ) ≤ 1)] at hs
          simp [radialCutoffQuintic, hs.2]
        rw [hcongr, m36_int_pow_ab]; norm_num
      have hI2 : ∫ s in (1 : ℝ)..2, radialCutoffQuintic s * s ^ 2 = 71 / 84 := by
        have hcongr : ∫ s in (1 : ℝ)..2, radialCutoffQuintic s * s ^ 2 =
            ∫ s in (1 : ℝ)..2, cknCutoffStep s * s ^ 2 := by
          refine intervalIntegral.integral_congr fun s hs => ?_
          rw [Set.uIcc_of_le (by norm_num : (1 : ℝ) ≤ 2)] at hs
          rcases eq_or_lt_of_le hs.1 with rfl | hgt
          · simp [radialCutoffQuintic, hstep1]
          · simp [radialCutoffQuintic, not_le.mpr hgt, hs.2]
        rw [hcongr]
        have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
          (f := fun s : ℝ =>
            (1 / 3 : ℝ) * s ^ 3
            - (10 / 4 : ℝ) * (s - 1) ^ 4 - (20 / 5 : ℝ) * (s - 1) ^ 5 - (10 / 6 : ℝ) * (s - 1) ^ 6
            + (15 / 5 : ℝ) * (s - 1) ^ 5 + (30 / 6 : ℝ) * (s - 1) ^ 6 + (15 / 7 : ℝ) * (s - 1) ^ 7
            - (6 / 6 : ℝ) * (s - 1) ^ 6 - (12 / 7 : ℝ) * (s - 1) ^ 7 - (6 / 8 : ℝ) * (s - 1) ^ 8)
          (f' := fun s : ℝ => cknCutoffStep s * s ^ 2)
          (a := 1) (b := 2)
          (fun s _ => by
            have hu : HasDerivAt (fun x : ℝ => x - 1) 1 s := by
              simpa using (hasDerivAt_id s).sub_const (1 : ℝ)
            have h0 := ((hasDerivAt_id s).pow 3).const_mul (1 / 3 : ℝ)
            have h1 := (hu.pow 4).const_mul (10 / 4 : ℝ)
            have h2 := (hu.pow 5).const_mul (20 / 5 : ℝ)
            have h3 := (hu.pow 6).const_mul (10 / 6 : ℝ)
            have h4 := (hu.pow 5).const_mul (15 / 5 : ℝ)
            have h5 := (hu.pow 6).const_mul (30 / 6 : ℝ)
            have h6 := (hu.pow 7).const_mul (15 / 7 : ℝ)
            have h7 := (hu.pow 6).const_mul (6 / 6 : ℝ)
            have h8 := (hu.pow 7).const_mul (12 / 7 : ℝ)
            have h9 := (hu.pow 8).const_mul (6 / 8 : ℝ)
            have hall := ((((((((h0.sub h1).sub h2).sub h3).add h4).add h5).add h6).sub h7).sub h8).sub h9
            refine hall.congr_deriv ?_
            unfold cknCutoffStep
            norm_num
            ring)
          (Continuous.intervalIntegrable (by unfold cknCutoffStep; fun_prop) _ _)
        rw [hftc]; norm_num
      rw [hI1, hI2]; norm_num
    · -- ∫_0^2 η(s) ds = 3/2
      have hsplit := (intervalIntegral.integral_add_adjacent_intervals
        (μ := volume) (a := (0 : ℝ)) (b := 1) (c := 2)
        (hcont_q.intervalIntegrable 0 1)
        (hcont_q.intervalIntegrable 1 2)).symm
      rw [hsplit]
      have hI1 : ∫ s in (0 : ℝ)..1, radialCutoffQuintic s = 1 := by
        have hcongr : ∫ s in (0 : ℝ)..1, radialCutoffQuintic s = ∫ _ in (0 : ℝ)..1, (1 : ℝ) := by
          refine intervalIntegral.integral_congr fun s hs => ?_
          rw [Set.uIcc_of_le (by norm_num : (0 : ℝ) ≤ 1)] at hs
          simp [radialCutoffQuintic, hs.2]
        rw [hcongr, intervalIntegral.integral_const, smul_eq_mul]; ring
      have hI2 : ∫ s in (1 : ℝ)..2, radialCutoffQuintic s = 1 / 2 := by
        have hcongr : ∫ s in (1 : ℝ)..2, radialCutoffQuintic s =
            ∫ s in (1 : ℝ)..2, cknCutoffStep s := by
          refine intervalIntegral.integral_congr fun s hs => ?_
          rw [Set.uIcc_of_le (by norm_num : (1 : ℝ) ≤ 2)] at hs
          rcases eq_or_lt_of_le hs.1 with rfl | hgt
          · simp [radialCutoffQuintic, hstep1]
          · simp [radialCutoffQuintic, not_le.mpr hgt, hs.2]
        rw [hcongr]
        have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
          (f := fun s : ℝ =>
            s - (10 / 4 : ℝ) * (s - 1) ^ 4 + (15 / 5 : ℝ) * (s - 1) ^ 5 - (6 / 6 : ℝ) * (s - 1) ^ 6)
          (f' := cknCutoffStep)
          (a := 1) (b := 2)
          (fun s _ => by
            have hu : HasDerivAt (fun x : ℝ => x - 1) 1 s := by
              simpa using (hasDerivAt_id s).sub_const (1 : ℝ)
            have hall := (((hasDerivAt_id s).sub ((hu.pow 4).const_mul (10 / 4 : ℝ))).add
              ((hu.pow 5).const_mul (15 / 5 : ℝ))).sub ((hu.pow 6).const_mul (6 / 6 : ℝ))
            refine hall.congr_deriv ?_
            unfold cknCutoffStep; norm_num; ring)
          (Continuous.intervalIntegrable (by unfold cknCutoffStep; fun_prop) _ _)
        rw [hftc]; norm_num
      rw [hI1, hI2]; norm_num
    · -- ∫_0^2 (η(s) + s η'(s)) ds = 0
      have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
        (f := fun s => s * radialCutoffQuintic s)
        (f' := fun s => radialCutoffQuintic s + s * radialCutoffQuinticDeriv s)
        (a := 0) (b := 2)
        (fun s _ => by
          have hm := (hasDerivAt_id s).mul (radialCutoffQuintic_hasDerivAt s)
          refine hm.congr_deriv ?_; simp)
        ((hcont_q.add (continuous_id.mul hcont_qd)).intervalIntegrable 0 2)
      rw [hftc]
      have h2 : radialCutoffQuintic 2 = 0 := by
        have hstep2 : cknCutoffStep 2 = 0 :=
          ckn_local_cocycle_and_campanato_morrey_regularity_dichotomy.1.1.2.2.1
        simp [radialCutoffQuintic, hstep2]
      rw [h2]; ring

private lemma thm96_part_b :
    (∀ (E r : ℝ → ℝ) (E' r' t : ℝ),
      0 < r t → HasDerivAt E E' t → HasDerivAt r r' t →
      HasDerivAt (fun τ => E τ / r τ) ((-(r' / r t)) * (E t / r t) + E' / r t) t) ∧
    (∀ (β C_β r' t : ℝ) (r : ℝ → ℝ),
      -(3 / 2 : ℝ) < β → 0 < C_β → 0 < r t → r' < 0 → HasDerivAt r r' t →
      let E_β : ℝ → ℝ := fun τ => C_β * (r τ) ^ (2 * β + 3)
      let A_β : ℝ → ℝ := fun τ => E_β τ / r τ
      let E_β' : ℝ := (2 * β + 3) * (r' / r t) * E_β t
      let A_β' : ℝ := -2 * (β + 1) * (-(r' / r t)) * A_β t
      HasDerivAt E_β E_β' t ∧ E_β' < 0 ∧
      HasDerivAt A_β A_β' t ∧
      A_β' = (-(r' / r t)) * (1 - (2 * β + 3)) * A_β t ∧
      (-1 < β → A_β' < 0) ∧
      (β = -1 → A_β' = 0) ∧
      (β < -1 → 0 < A_β')) ∧
    (∀ (E₀ r' t : ℝ) (r : ℝ → ℝ),
      0 < E₀ → 0 < r t → r' < 0 → HasDerivAt r r' t →
      HasDerivAt (fun τ => E₀ / r τ) ((-(r' / r t)) * (E₀ / r t)) t ∧
      0 < (-(r' / r t)) * (E₀ / r t)) := by
  refine ⟨?_, ?_, ?_⟩
  · intro E r E' r' t hrt hE hr
    have hrne : r t ≠ 0 := ne_of_gt hrt
    refine (hE.div hr hrne).congr_deriv ?_
    field_simp [hrne]; ring
  · intro β C_β r' t r hβ hC hrt hr' hr
    have hrne : r t ≠ 0 := ne_of_gt hrt
    have hpowE : HasDerivAt (fun τ => (r τ) ^ (2 * β + 3))
        ((2 * β + 3) * (r t) ^ ((2 * β + 3) - 1) * r') t :=
      (F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_rpow_const_pos
        (p := 2 * β + 3) hrt).comp t hr
    have hE : HasDerivAt (fun τ => C_β * (r τ) ^ (2 * β + 3))
        ((2 * β + 3) * (r' / r t) * (C_β * (r t) ^ (2 * β + 3))) t := by
      refine (hpowE.const_mul C_β).congr_deriv ?_
      have hrp : (r t) ^ ((2 * β + 3) - 1) * r t = (r t) ^ (2 * β + 3) := by
        rw [← Real.rpow_add_one hrne]; congr 1; ring
      field_simp [hrne]
      linear_combination (2 * β + 3) * r' * hrp
    have hEpos : 0 < C_β * (r t) ^ (2 * β + 3) := mul_pos hC (Real.rpow_pos_of_pos hrt _)
    have hApos : 0 < C_β * (r t) ^ (2 * β + 3) / r t := div_pos hEpos hrt
    have hrate_pos : 0 < -(r' / r t) := by
      have : r' / r t < 0 := div_neg_of_neg_of_pos hr' hrt
      linarith
    have hA : HasDerivAt (fun τ => (C_β * (r τ) ^ (2 * β + 3)) / r τ)
        (-2 * (β + 1) * (-(r' / r t)) * (C_β * (r t) ^ (2 * β + 3) / r t)) t := by
      refine (hE.div hr hrne).congr_deriv ?_
      field_simp [hrne]; ring
    refine ⟨hE, ?_, hA, by ring, ?_, ?_, ?_⟩
    · dsimp only
      have h2b : 0 < 2 * β + 3 := by linarith
      have hrr : r' / r t < 0 := div_neg_of_neg_of_pos hr' hrt
      exact mul_neg_of_neg_of_pos (mul_neg_of_pos_of_neg h2b hrr) hEpos
    · intro hgt; dsimp only
      have h1 : 0 < (β + 1) * (-(r' / r t)) * (C_β * r t ^ (2 * β + 3) / r t) :=
        mul_pos (mul_pos (by linarith) hrate_pos) hApos
      linarith
    · intro heq; subst heq; dsimp only; ring
    · intro hlt; dsimp only
      have h1 : 0 < (-(β + 1)) * (-(r' / r t)) * (C_β * r t ^ (2 * β + 3) / r t) :=
        mul_pos (mul_pos (by linarith) hrate_pos) hApos
      linarith
  · intro E₀ r' t r hE₀ hrt hr' hr
    have hrne : r t ≠ 0 := ne_of_gt hrt
    refine ⟨?_, ?_⟩
    · refine ((hasDerivAt_const t E₀).div hr hrne).congr_deriv ?_
      field_simp [hrne]; ring
    · have hrate : 0 < -(r' / r t) := by
        have : r' / r t < 0 := div_neg_of_neg_of_pos hr' hrt
        linarith
      exact mul_pos hrate (div_pos hE₀ hrt)

private lemma thm96_part_c :
    (∀ (ν r r' p_loc p_harm : ℝ) (x u u_t gradP lapU : Vec3) (A : Mat3),
      0 < r → 0 < vecSqNorm x → A.trace = 0 →
      (∀ i : Fin 3, u_t i + (A *ᵥ u) i + gradP i = ν * lapU i) →
      let ρ := Real.sqrt (vecSqNorm x)
      let s := ρ / r
      let xhat := ρ⁻¹ • x
      let φ := radialCutoffQuintic s
      let φ_t := coShrinkingCutoffTimeDeriv r r' ρ
      let gradφ := (r⁻¹ * radialCutoffQuinticDeriv s) • xhat
      let lapφ := (r ^ 2)⁻¹ * (radialCutoffQuinticDeriv2 s + (2 / s) * radialCutoffQuinticDeriv s)
      let E := (1 / 2 : ℝ) * vecSqNorm u
      let gradE := Aᵀ *ᵥ u
      let lapE := vecDot u lapU + hsNormSq A
      let div_flux := φ * (vecDot u gradE + vecDot u gradP - ν * lapE) +
        (E + p_loc + p_harm) * vecDot u gradφ + ν * E * lapφ
      (φ_t * E + φ * vecDot u u_t) + ν * φ * hsNormSq A + div_flux =
        E * (φ_t + ν * lapφ) + (E + p_loc + p_harm) * vecDot u gradφ) ∧
    (∀ (lam r r' ρ E : ℝ), 0 < lam → 0 < r → 0 < ρ →
      (r / lam) * (lam * r') = r * r' ∧
      (ρ / lam) / (r / lam) = ρ / r ∧
      lam ^ (-2 : ℤ) * lam ^ (2 : ℤ) * lam ^ (1 : ℤ) * lam ^ (-3 : ℤ) * lam ^ (2 : ℤ) = 1 ∧
      lam ^ (-2 : ℤ) * lam ^ (1 : ℤ) * lam ^ (-3 : ℤ) * lam ^ (4 : ℤ) = 1 ∧
      lam ^ (-2 : ℤ) * lam ^ (3 : ℤ) * lam ^ (-3 : ℤ) * lam ^ (2 : ℤ) = 1 ∧
      lam ^ (-2 : ℤ) * lam ^ (2 : ℤ) * lam ^ (-3 : ℤ) * lam ^ (2 : ℤ) * lam ^ (1 : ℤ) = 1 ∧
      (lam⁻¹ * E) / (r / lam) = E / r) := by
  refine ⟨?_, ?_⟩
  · intro ν r r' p_loc p_harm x u u_t gradP lapU A _ _ htr hNS
    have h93 := ckn_local_cocycle_and_campanato_morrey_regularity_dichotomy.1.2.1.1
      ν (radialCutoffQuintic (Real.sqrt (vecSqNorm x) / r))
      (coShrinkingCutoffTimeDeriv r r' (Real.sqrt (vecSqNorm x)))
      ((r ^ 2)⁻¹ * (radialCutoffQuinticDeriv2 (Real.sqrt (vecSqNorm x) / r) +
        2 / (Real.sqrt (vecSqNorm x) / r) * radialCutoffQuinticDeriv (Real.sqrt (vecSqNorm x) / r)))
      p_loc p_harm u u_t
      ((r⁻¹ * radialCutoffQuinticDeriv (Real.sqrt (vecSqNorm x) / r)) •
        ((Real.sqrt (vecSqNorm x))⁻¹ • x))
      gradP lapU A htr hNS
    dsimp only at h93 ⊢
    linarith
  · intro lam r r' ρ E hlam hr _
    have hne : lam ≠ 0 := ne_of_gt hlam
    have hrne : r ≠ 0 := ne_of_gt hr
    refine ⟨by field_simp [hne], by field_simp [hne, hrne], ?_, ?_, ?_, ?_, by field_simp [hne, hrne]⟩
    · rw [← zpow_add₀ hne, ← zpow_add₀ hne, ← zpow_add₀ hne, ← zpow_add₀ hne]; norm_num
    · rw [← zpow_add₀ hne, ← zpow_add₀ hne, ← zpow_add₀ hne]; norm_num
    · rw [← zpow_add₀ hne, ← zpow_add₀ hne, ← zpow_add₀ hne]; norm_num
    · rw [← zpow_add₀ hne, ← zpow_add₀ hne, ← zpow_add₀ hne, ← zpow_add₀ hne]; norm_num

private lemma int_rho4_one_sub_rho2_pow6 :
    ∫ ρ in (0 : ℝ)..1, ρ ^ 4 * (1 - ρ ^ 2) ^ 6 = 1024 / 255255 := by
  have hpoly : (fun ρ : ℝ => ρ ^ 4 * (1 - ρ ^ 2) ^ 6) =
      fun ρ => ρ ^ 4 - 6 * ρ ^ 6 + 15 * ρ ^ 8 - 20 * ρ ^ 10 +
        15 * ρ ^ 12 - 6 * ρ ^ 14 + ρ ^ 16 := by
    funext ρ; ring
  rw [hpoly]
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := fun ρ : ℝ =>
      ρ ^ 5 / 5 - 6 * ρ ^ 7 / 7 + 15 * ρ ^ 9 / 9 - 20 * ρ ^ 11 / 11 +
      15 * ρ ^ 13 / 13 - 6 * ρ ^ 15 / 15 + ρ ^ 17 / 17)
    (f' := fun ρ : ℝ =>
      ρ ^ 4 - 6 * ρ ^ 6 + 15 * ρ ^ 8 - 20 * ρ ^ 10 + 15 * ρ ^ 12 - 6 * ρ ^ 14 + ρ ^ 16)
    (a := 0) (b := 1)
    (fun ρ _ => by
      have h1 := ((hasDerivAt_id ρ).pow 5).div_const 5
      have h2 := (((hasDerivAt_id ρ).pow 7).const_mul 6).div_const 7
      have h3 := (((hasDerivAt_id ρ).pow 9).const_mul 15).div_const 9
      have h4 := (((hasDerivAt_id ρ).pow 11).const_mul 20).div_const 11
      have h5 := (((hasDerivAt_id ρ).pow 13).const_mul 15).div_const 13
      have h6 := (((hasDerivAt_id ρ).pow 15).const_mul 6).div_const 15
      have h7 := ((hasDerivAt_id ρ).pow 17).div_const 17
      refine ((((((h1.sub h2).add h3).sub h4).add h5).sub h6).add h7).congr_deriv ?_
      norm_num; ring)
    (Continuous.intervalIntegrable (by fun_prop) _ _)
  rw [hftc]; norm_num

private lemma ballEnergyCutoff3D_core_formula (γ r t : ℝ) (hr : 1 / 2 ≤ r) :
    ballEnergyCutoff3D r (fun x y z => vecSqNorm (coShrinkingCoreVel γ x y z t)) =
      (4 * Real.pi / 3) * Real.exp (-2 * γ * t) *
        ∫ ρ in (0 : ℝ)..1, ρ ^ 4 * (1 - ρ ^ 2) ^ 6 * radialCutoffQuintic (ρ / r) := by
  unfold ballEnergyCutoff3D
  have h2r : (1 : ℝ) ≤ 2 * r := by linarith
  have hinner : ∀ ρ : ℝ,
      (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
        ρ ^ 2 * radialCutoffQuintic (ρ / r) *
          vecSqNorm (coShrinkingCoreVel γ
            (ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ)
            (ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ)
            (ρ * μ) t)) =
      (8 * Real.pi / 3) * Real.exp (-2 * γ * t) *
        (ρ ^ 4 * (smoothCoreProfile (ρ ^ 2)) ^ 2 * radialCutoffQuintic (ρ / r)) := by
    intro ρ
    have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
        (∫ φ in (0 : ℝ)..(2 * Real.pi),
          ρ ^ 2 * radialCutoffQuintic (ρ / r) *
            vecSqNorm (coShrinkingCoreVel γ
              (ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ)
              (ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ)
              (ρ * μ) t)) =
        (2 * Real.pi * Real.exp (-2 * γ * t) *
          (ρ ^ 4 * (smoothCoreProfile (ρ ^ 2)) ^ 2 * radialCutoffQuintic (ρ / r))) * (1 - μ ^ 2) := by
      intro μ hμ_mem
      rw [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] at hμ_mem
      have h1m : 0 ≤ 1 - μ ^ 2 := by nlinarith [hμ_mem.1, hμ_mem.2]
      have hsq : (Real.sqrt (1 - μ ^ 2)) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt h1m
      have hφ_eq : ∀ φ : ℝ,
          ρ ^ 2 * radialCutoffQuintic (ρ / r) *
            vecSqNorm (coShrinkingCoreVel γ
              (ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ)
              (ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ)
              (ρ * μ) t) =
          Real.exp (-2 * γ * t) *
            (ρ ^ 4 * (smoothCoreProfile (ρ ^ 2)) ^ 2 * radialCutoffQuintic (ρ / r)) *
            (1 - μ ^ 2) := by
        intro φ
        have hsc := Real.sin_sq_add_cos_sq φ
        have hxy : (ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ) ^ 2 +
            (ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ) ^ 2 = ρ ^ 2 * (1 - μ ^ 2) := by
          calc (ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ) ^ 2 +
                (ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ) ^ 2
              = ρ ^ 2 * (Real.sqrt (1 - μ ^ 2)) ^ 2 * ((Real.sin φ) ^ 2 + (Real.cos φ) ^ 2) := by ring
            _ = ρ ^ 2 * (1 - μ ^ 2) := by rw [hsq, hsc, mul_one]
        have hr2 : (ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ) ^ 2 +
            (ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ) ^ 2 + (ρ * μ) ^ 2 = ρ ^ 2 := by
          rw [hxy]; ring
        simp only [coShrinkingCoreVel, vecSqNorm, Fin.sum_univ_three, Matrix.cons_val_zero,
          Matrix.cons_val_one, Matrix.cons_val_two, Matrix.tail_cons, Matrix.head_cons]
        rw [hr2]
        have hexp : Real.exp (-γ * t) ^ 2 = Real.exp (-2 * γ * t) := by
          rw [sq, ← Real.exp_add]; congr 1; ring
        calc ρ ^ 2 * radialCutoffQuintic (ρ / r) *
              ((-(ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ) *
                  (Real.exp (-γ * t) * smoothCoreProfile (ρ ^ 2))) ^ 2 +
                (ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ *
                  (Real.exp (-γ * t) * smoothCoreProfile (ρ ^ 2))) ^ 2 + 0 ^ 2)
            = ρ ^ 2 * radialCutoffQuintic (ρ / r) *
                (Real.exp (-γ * t) ^ 2 * (smoothCoreProfile (ρ ^ 2)) ^ 2 *
                  ((ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ) ^ 2 +
                    (ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ) ^ 2)) := by ring
          _ = Real.exp (-2 * γ * t) *
                (ρ ^ 4 * (smoothCoreProfile (ρ ^ 2)) ^ 2 * radialCutoffQuintic (ρ / r)) *
                (1 - μ ^ 2) := by rw [hexp, hxy]; ring
      simp_rw [hφ_eq]
      rw [intervalIntegral.integral_const, smul_eq_mul]; ring
    rw [intervalIntegral.integral_congr hμ, intervalIntegral.integral_const_mul]
    have hint_mu : ∫ μ in (-1 : ℝ)..1, (1 - μ ^ 2) = 4 / 3 := by
      rw [intervalIntegral.integral_sub
        (Continuous.intervalIntegrable continuous_const _ _)
        (Continuous.intervalIntegrable (by fun_prop : Continuous (fun μ : ℝ => μ ^ 2)) _ _),
        intervalIntegral.integral_const, smul_eq_mul, m36_int_pow_ab]
      norm_num
    rw [hint_mu]; ring
  simp_rw [hinner]
  rw [intervalIntegral.integral_const_mul]
  have hcont_rad : Continuous (fun ρ : ℝ =>
      ρ ^ 4 * (smoothCoreProfile (ρ ^ 2)) ^ 2 * radialCutoffQuintic (ρ / r)) :=
    ((continuous_id.pow 4).mul ((smoothCoreProfile_continuous.comp (continuous_id.pow 2)).pow 2)).mul
      (radialCutoffQuintic_continuous.comp (continuous_id.div_const r))
  have hsplit := (intervalIntegral.integral_add_adjacent_intervals
    (μ := volume) (a := (0 : ℝ)) (b := 1) (c := 2 * r)
    (hcont_rad.intervalIntegrable 0 1)
    (hcont_rad.intervalIntegrable 1 (2 * r))).symm
  rw [hsplit]
  have hzero : ∫ ρ in (1 : ℝ)..(2 * r),
      ρ ^ 4 * (smoothCoreProfile (ρ ^ 2)) ^ 2 * radialCutoffQuintic (ρ / r) = 0 := by
    have hcongr : ∫ ρ in (1 : ℝ)..(2 * r),
        ρ ^ 4 * (smoothCoreProfile (ρ ^ 2)) ^ 2 * radialCutoffQuintic (ρ / r) =
        ∫ _ in (1 : ℝ)..(2 * r), (0 : ℝ) := by
      refine intervalIntegral.integral_congr fun ρ hρ => ?_
      rw [Set.uIcc_of_le h2r] at hρ
      rcases eq_or_lt_of_le hρ.1 with rfl | hgt
      · simp [smoothCoreProfile]
      · have hsq : ¬ (ρ ^ 2 ≤ 1) := by nlinarith
        simp [smoothCoreProfile, hsq]
    rw [hcongr, intervalIntegral.integral_zero]
  have hunit : ∫ ρ in (0 : ℝ)..1,
      ρ ^ 4 * (smoothCoreProfile (ρ ^ 2)) ^ 2 * radialCutoffQuintic (ρ / r) =
      ∫ ρ in (0 : ℝ)..1, ρ ^ 4 * (1 - ρ ^ 2) ^ 6 * radialCutoffQuintic (ρ / r) := by
    refine intervalIntegral.integral_congr fun ρ hρ => ?_
    rw [Set.uIcc_of_le (by norm_num : (0 : ℝ) ≤ 1)] at hρ
    have hsq : ρ ^ 2 ≤ 1 := by nlinarith [hρ.1, hρ.2]
    simp only [smoothCoreProfile, hsq, ↓reduceIte]
    ring
  rw [hzero, add_zero, hunit]; ring

private lemma thm96_part_d :
    ∀ (γ σ r₀ : ℝ), 0 < γ → 2 * γ < σ → 1 < r₀ →
      let r : ℝ → ℝ := fun t => r₀ * Real.exp (-σ * t)
      let u : ℝ → ℝ → ℝ → ℝ → Vec3 := coShrinkingCoreVel γ
      let E_ψ : ℝ → ℝ := fun t => ballEnergyCutoff3D (r t) (fun x y z => vecSqNorm (u x y z t))
      (∀ x y z t : ℝ, ∃ dx dy dz : ℝ,
        HasDerivAt (fun s => u s y z t 0) dx x ∧
        HasDerivAt (fun s => u x s z t 1) dy y ∧
        HasDerivAt (fun s => u x y s t 2) dz z ∧
        dx + dy + dz = 0) ∧
      (∀ t ∈ Set.Icc (0 : ℝ) (Real.log r₀ / σ),
        1 ≤ r t ∧
        E_ψ t = (4096 * Real.pi / 765765) * Real.exp (-2 * γ * t) ∧
        0 < E_ψ t ∧
        HasDerivAt E_ψ (-2 * γ * E_ψ t) t ∧
        -2 * γ * E_ψ t < 0 ∧
        HasDerivAt (fun τ => E_ψ τ / r τ) ((σ - 2 * γ) * (E_ψ t / r t)) t ∧
        0 < (σ - 2 * γ) * (E_ψ t / r t)) := by
  intro γ σ r₀ hγ hσ hr₀
  have hσ_pos : 0 < σ := by linarith
  let r : ℝ → ℝ := fun t => r₀ * Real.exp (-σ * t)
  let E_ψ : ℝ → ℝ := fun t =>
    ballEnergyCutoff3D (r t) (fun x y z => vecSqNorm (coShrinkingCoreVel γ x y z t))
  let g : ℝ → ℝ := fun t => (4096 * Real.pi / 765765) * Real.exp (-2 * γ * t)
  have hr_deriv : ∀ t : ℝ, HasDerivAt r (-σ * r t) t := by
    intro t
    have hlin : HasDerivAt (fun τ : ℝ => -σ * τ) (-σ) t := by
      simpa using (hasDerivAt_id t).const_mul (-σ)
    have h1 := (Real.hasDerivAt_exp (-σ * t)).comp t hlin
    refine ((h1.const_mul r₀).congr_of_eventuallyEq
      (Filter.Eventually.of_forall fun τ => by rfl)).congr_deriv ?_
    dsimp only [r]; ring
  have hr_pos : ∀ t : ℝ, 0 < r t := fun t => mul_pos (by linarith) (Real.exp_pos _)
  have hg_deriv : ∀ t : ℝ, HasDerivAt g (-2 * γ * g t) t := by
    intro t
    have hlin : HasDerivAt (fun τ : ℝ => -2 * γ * τ) (-2 * γ) t := by
      simpa using (hasDerivAt_id t).const_mul (-2 * γ)
    have h1 := (Real.hasDerivAt_exp (-2 * γ * t)).comp t hlin
    refine ((h1.const_mul (4096 * Real.pi / 765765)).congr_of_eventuallyEq
      (Filter.Eventually.of_forall fun τ => by rfl)).congr_deriv ?_
    dsimp only [g]; ring
  have hE_eq_g : ∀ τ : ℝ, 1 ≤ r τ → E_ψ τ = g τ := by
    intro τ h1
    dsimp only [E_ψ, g]
    rw [ballEnergyCutoff3D_core_formula γ (r τ) τ (by linarith)]
    have hcongr : ∫ ρ in (0 : ℝ)..1, ρ ^ 4 * (1 - ρ ^ 2) ^ 6 * radialCutoffQuintic (ρ / r τ) =
        ∫ ρ in (0 : ℝ)..1, ρ ^ 4 * (1 - ρ ^ 2) ^ 6 := by
      refine intervalIntegral.integral_congr fun ρ hρ => ?_
      rw [Set.uIcc_of_le (by norm_num : (0 : ℝ) ≤ 1)] at hρ
      have hle : ρ / r τ ≤ 1 := (div_le_one (hr_pos τ)).mpr (le_trans hρ.2 h1)
      simp [radialCutoffQuintic, hle]
    rw [hcongr, int_rho4_one_sub_rho2_pow6]; ring
  refine ⟨?_, ?_⟩
  · intro x y z t
    let e := Real.exp (-γ * t)
    let f' := smoothCoreProfileDeriv (x ^ 2 + y ^ 2 + z ^ 2)
    refine ⟨-y * (e * (f' * (2 * x))), x * (e * (f' * (2 * y))), 0, ?_, ?_, ?_, by ring⟩
    · have hrad : HasDerivAt (fun s : ℝ => s ^ 2 + y ^ 2 + z ^ 2) (2 * x) x := by
        have h1 := ((hasDerivAt_id x).pow 2).add_const (y ^ 2)
        have h2 := h1.add_const (z ^ 2)
        refine h2.congr_deriv ?_; norm_num
      have hprof := (smoothCoreProfile_hasDerivAt (x ^ 2 + y ^ 2 + z ^ 2)).comp x hrad
      have hmul := (hprof.const_mul e).const_mul (-y)
      refine hmul.congr_of_eventuallyEq (Filter.Eventually.of_forall fun s => by
        simp [coShrinkingCoreVel, e]) |>.congr_deriv ?_
      ring
    · have hrad : HasDerivAt (fun s : ℝ => x ^ 2 + s ^ 2 + z ^ 2) (2 * y) y := by
        have h1 := ((hasDerivAt_const y (x ^ 2)).add ((hasDerivAt_id y).pow 2)).add_const (z ^ 2)
        refine h1.congr_deriv ?_; norm_num
      have hprof := (smoothCoreProfile_hasDerivAt (x ^ 2 + y ^ 2 + z ^ 2)).comp y hrad
      have hmul := (hprof.const_mul e).const_mul x
      refine hmul.congr_of_eventuallyEq (Filter.Eventually.of_forall fun s => by
        simp [coShrinkingCoreVel, e]) |>.congr_deriv ?_
      ring
    · simpa [coShrinkingCoreVel] using hasDerivAt_const z (0 : ℝ)
  · intro t ht
    have h1_le_rt : 1 ≤ r t := by
      dsimp only [r]
      have hmul : σ * t ≤ Real.log r₀ := by
        have := (le_div_iff₀ hσ_pos).mp ht.2
        linarith
      have h1 : Real.exp (σ * t) ≤ r₀ := by
        calc Real.exp (σ * t) ≤ Real.exp (Real.log r₀) := Real.exp_le_exp.mpr hmul
          _ = r₀ := Real.exp_log (by linarith)
      have h2 : r₀ * Real.exp (-σ * t) = r₀ / Real.exp (σ * t) := by
        rw [show -σ * t = -(σ * t) by ring, Real.exp_neg, div_eq_mul_inv]
      rw [h2]
      exact (one_le_div (Real.exp_pos _)).mpr h1
    have hEt_eq : E_ψ t = g t := hE_eq_g t h1_le_rt
    have hEt_pos : 0 < E_ψ t := by
      rw [hEt_eq]; dsimp only [g]; positivity
    have hE_deriv : HasDerivAt E_ψ (-2 * γ * E_ψ t) t := by
      rw [hEt_eq]
      rcases lt_or_eq_of_le h1_le_rt with hlt | heq
      · have hEq : E_ψ =ᶠ[nhds t] g := by
          have hcont : ContinuousAt r t := (hr_deriv t).continuousAt
          have hmem : {τ : ℝ | 1 < r τ} ∈ nhds t := hcont.preimage_mem_nhds (Ioi_mem_nhds hlt)
          filter_upwards [hmem] with τ hτ
          exact hE_eq_g τ (le_of_lt hτ)
        exact (hg_deriv t).congr_of_eventuallyEq hEq
      · -- Boundary t = log(r₀)/σ where r t = 1: |E_ψ τ - g τ| = O((1 - r τ)³) = o(|τ - t|)
        have hdiff0 : HasDerivAt (fun τ => E_ψ τ - g τ) 0 t := by
          rw [hasDerivAt_iff_isLittleO, Asymptotics.isLittleO_iff]
          intro c hc
          have hcont_r : ContinuousAt r t := (hr_deriv t).continuousAt
          have hhalf : {τ : ℝ | (1 / 2 : ℝ) < r τ} ∈ nhds t :=
            hcont_r.preimage_mem_nhds (Ioi_mem_nhds (by linarith : (1 / 2 : ℝ) < r t))
          have hcont_e : ContinuousAt (fun τ => Real.exp (-2 * γ * τ)) t := by fun_prop
          have hebd : {τ : ℝ | Real.exp (-2 * γ * τ) < Real.exp (-2 * γ * t) + 1} ∈ nhds t :=
            hcont_e.preimage_mem_nhds (Iio_mem_nhds (by linarith))
          let C₀ : ℝ := (4 * Real.pi / 3) * (Real.exp (-2 * γ * t) + 1) * 64
          have hC₀_pos : 0 < C₀ := by dsimp only [C₀]; positivity
          have hr_lip : ∀ᶠ τ in nhds t, ‖r τ - r t‖ ≤ (σ + 1) * ‖τ - t‖ := by
            have hd := hasDerivAt_iff_isLittleO.mp (hr_deriv t)
            rw [Asymptotics.isLittleO_iff] at hd
            filter_upwards [hd (by positivity : (0 : ℝ) < 1)] with τ hτ
            have htri : ‖r τ - r t‖ ≤ ‖r τ - r t - (τ - t) • (-σ * r t)‖ + ‖(τ - t) • (-σ * r t)‖ := by
              simpa [sub_add_cancel] using
                norm_add_le (r τ - r t - (τ - t) • (-σ * r t)) ((τ - t) • (-σ * r t))
            have hsm : ‖(τ - t) • (-σ * r t)‖ = σ * ‖τ - t‖ := by
              rw [smul_eq_mul, norm_mul, ← heq, mul_one, Real.norm_eq_abs, Real.norm_eq_abs,
                abs_neg, abs_of_pos hσ_pos]
              ring
            linarith
          let ε₁ : ℝ := c / (C₀ * (σ + 1))
          have hε₁_pos : 0 < ε₁ := by dsimp only [ε₁]; positivity
          have hclose : {τ : ℝ | |r τ - 1| < ε₁} ∈ nhds t := by
            have h1 : ContinuousAt (fun τ => |r τ - 1|) t := by fun_prop
            have h0 : |r t - 1| < ε₁ := by rw [← heq]; simpa using hε₁_pos
            exact h1.preimage_mem_nhds (Iio_mem_nhds h0)
          filter_upwards [hhalf, hebd, hr_lip, hclose] with τ hτ_half hτ_e hτ_lip hτ_cl
          simp only [hEt_eq, sub_self, sub_zero, smul_zero]
          rcases le_or_gt (1 : ℝ) (r τ) with hge | hlt_r
          · rw [hE_eq_g τ hge, sub_self, norm_zero]
            exact mul_nonneg (le_of_lt hc) (norm_nonneg _)
          · -- 1/2 < r τ < 1
            have hEτ := ballEnergyCutoff3D_core_formula γ (r τ) τ (le_of_lt hτ_half)
            have hgτ : g τ = (4 * Real.pi / 3) * Real.exp (-2 * γ * τ) *
                ∫ ρ in (0 : ℝ)..1, ρ ^ 4 * (1 - ρ ^ 2) ^ 6 := by
              dsimp only [g]; rw [int_rho4_one_sub_rho2_pow6]; ring
            have hdiff_eq : g τ - E_ψ τ = (4 * Real.pi / 3) * Real.exp (-2 * γ * τ) *
                ∫ ρ in (0 : ℝ)..1, ρ ^ 4 * (1 - ρ ^ 2) ^ 6 * (1 - radialCutoffQuintic (ρ / r τ)) := by
              dsimp only [E_ψ]
              rw [hEτ, hgτ, ← mul_sub]
              congr 1
              have hf1 : Continuous (fun ρ : ℝ => ρ ^ 4 * (1 - ρ ^ 2) ^ 6) := by fun_prop
              have hf2 : Continuous (fun ρ : ℝ => ρ ^ 4 * (1 - ρ ^ 2) ^ 6 * radialCutoffQuintic (ρ / r τ)) :=
                hf1.mul (radialCutoffQuintic_continuous.comp (continuous_id.div_const (r τ)))
              rw [← intervalIntegral.integral_sub (hf1.intervalIntegrable 0 1) (hf2.intervalIntegrable 0 1)]
              refine intervalIntegral.integral_congr fun ρ _ => by ring
            have hη_bds : ∀ s : ℝ, 0 ≤ radialCutoffQuintic s ∧ radialCutoffQuintic s ≤ 1 := by
              intro s
              have h93 := thm96_part_a.1 s
              exact ⟨h93.2.2.1, h93.2.2.2.1⟩
            have hint_nn : 0 ≤ ∫ ρ in (0 : ℝ)..1,
                ρ ^ 4 * (1 - ρ ^ 2) ^ 6 * (1 - radialCutoffQuintic (ρ / r τ)) := by
              refine intervalIntegral.integral_nonneg (by norm_num) fun ρ _ => ?_
              have h1m : 0 ≤ 1 - radialCutoffQuintic (ρ / r τ) := by linarith [(hη_bds (ρ / r τ)).2]
              positivity
            have hsplit : ∫ ρ in (0 : ℝ)..1,
                ρ ^ 4 * (1 - ρ ^ 2) ^ 6 * (1 - radialCutoffQuintic (ρ / r τ)) =
                ∫ ρ in (r τ)..1,
                  ρ ^ 4 * (1 - ρ ^ 2) ^ 6 * (1 - radialCutoffQuintic (ρ / r τ)) := by
              have hcont_f : Continuous (fun ρ : ℝ =>
                  ρ ^ 4 * (1 - ρ ^ 2) ^ 6 * (1 - radialCutoffQuintic (ρ / r τ))) :=
                (by fun_prop : Continuous (fun ρ : ℝ => ρ ^ 4 * (1 - ρ ^ 2) ^ 6)).mul
                  (continuous_const.sub (radialCutoffQuintic_continuous.comp (continuous_id.div_const (r τ))))
              have hs := (intervalIntegral.integral_add_adjacent_intervals
                (μ := volume) (a := (0 : ℝ)) (b := r τ) (c := 1)
                (hcont_f.intervalIntegrable 0 (r τ))
                (hcont_f.intervalIntegrable (r τ) 1)).symm
              rw [hs]
              have hz : ∫ ρ in (0 : ℝ)..(r τ),
                  ρ ^ 4 * (1 - ρ ^ 2) ^ 6 * (1 - radialCutoffQuintic (ρ / r τ)) = 0 := by
                have hc0 : ∫ ρ in (0 : ℝ)..(r τ),
                    ρ ^ 4 * (1 - ρ ^ 2) ^ 6 * (1 - radialCutoffQuintic (ρ / r τ)) =
                    ∫ _ in (0 : ℝ)..(r τ), (0 : ℝ) := by
                  refine intervalIntegral.integral_congr fun ρ hρ => ?_
                  rw [Set.uIcc_of_le (le_of_lt (hr_pos τ))] at hρ
                  have hle : ρ / r τ ≤ 1 := (div_le_one (hr_pos τ)).mpr hρ.2
                  simp [radialCutoffQuintic, hle]
                rw [hc0, intervalIntegral.integral_zero]
              rw [hz, zero_add]
            have hint_le : ∫ ρ in (r τ)..1,
                ρ ^ 4 * (1 - ρ ^ 2) ^ 6 * (1 - radialCutoffQuintic (ρ / r τ)) ≤
                64 * (1 - r τ) ^ 2 := by
              have hcont_f : Continuous (fun ρ : ℝ =>
                  ρ ^ 4 * (1 - ρ ^ 2) ^ 6 * (1 - radialCutoffQuintic (ρ / r τ))) :=
                (by fun_prop : Continuous (fun ρ : ℝ => ρ ^ 4 * (1 - ρ ^ 2) ^ 6)).mul
                  (continuous_const.sub (radialCutoffQuintic_continuous.comp (continuous_id.div_const (r τ))))
              have hmono := intervalIntegral.integral_mono_on (μ := volume) (le_of_lt hlt_r)
                (hcont_f.intervalIntegrable (r τ) 1)
                ((continuous_const (y := 64 * (1 - r τ))).intervalIntegrable (r τ) 1)
                (fun ρ hρ => by
                  have hρ0 : 0 ≤ ρ := by linarith [hρ.1, hr_pos τ]
                  have hρ1 : ρ ≤ 1 := hρ.2
                  have hρ4 : ρ ^ 4 ≤ 1 := by
                    calc ρ ^ 4 ≤ 1 ^ 4 := pow_le_pow_left₀ hρ0 hρ1 4
                      _ = 1 := by norm_num
                  have h1m_le : 1 - ρ ^ 2 ≤ 2 * (1 - r τ) := by nlinarith [hρ.1, hρ.2]
                  have h1m_nn : 0 ≤ 1 - ρ ^ 2 := by nlinarith [hρ0, hρ1]
                  have hpow6 : (1 - ρ ^ 2) ^ 6 ≤ (2 * (1 - r τ)) ^ 6 :=
                    pow_le_pow_left₀ h1m_nn h1m_le 6
                  have h1r_lt : 1 - r τ ≤ 1 := by linarith [hr_pos τ]
                  have h1r_nn : 0 ≤ 1 - r τ := by linarith
                  have hpow_drop : (1 - r τ) ^ 6 ≤ (1 - r τ) := by
                    calc (1 - r τ) ^ 6 = (1 - r τ) * (1 - r τ) ^ 5 := by ring
                      _ ≤ (1 - r τ) * 1 ^ 5 := mul_le_mul_of_nonneg_left
                          (pow_le_pow_left₀ h1r_nn h1r_lt 5) h1r_nn
                      _ = 1 - r τ := by ring
                  have h64 : (2 * (1 - r τ)) ^ 6 ≤ 64 * (1 - r τ) := by
                    have : (2 * (1 - r τ)) ^ 6 = 64 * (1 - r τ) ^ 6 := by ring
                    linarith
                  have hcut : 1 - radialCutoffQuintic (ρ / r τ) ≤ 1 := by
                    linarith [(hη_bds (ρ / r τ)).1]
                  have hcut_nn : 0 ≤ 1 - radialCutoffQuintic (ρ / r τ) := by
                    linarith [(hη_bds (ρ / r τ)).2]
                  calc ρ ^ 4 * (1 - ρ ^ 2) ^ 6 * (1 - radialCutoffQuintic (ρ / r τ))
                      ≤ 1 * (64 * (1 - r τ)) * 1 := by
                        have h12 : ρ ^ 4 * (1 - ρ ^ 2) ^ 6 ≤ 1 * (64 * (1 - r τ)) :=
                          mul_le_mul hρ4 (le_trans hpow6 h64) (by positivity) (by norm_num)
                        exact mul_le_mul h12 hcut hcut_nn (by linarith)
                    _ = 64 * (1 - r τ) := by ring)
              rw [intervalIntegral.integral_const, smul_eq_mul] at hmono
              linarith
            have hdiff_nn : 0 ≤ g τ - E_ψ τ := by
              rw [hdiff_eq]; positivity
            have hnorm_eq : ‖E_ψ τ - g τ‖ = g τ - E_ψ τ := by
              rw [Real.norm_eq_abs, abs_sub_comm, abs_of_nonneg hdiff_nn]
            rw [hnorm_eq, hdiff_eq, hsplit]
            have h1r_nn : 0 ≤ 1 - r τ := by linarith
            have h1r_eq : 1 - r τ = |r τ - 1| := by
              rw [abs_of_neg (by linarith)]; ring
            have hlip' : 1 - r τ ≤ (σ + 1) * ‖τ - t‖ := by
              have hnr : ‖r τ - 1‖ = ‖r τ - r t‖ := by rw [← heq]
              rw [h1r_eq, ← Real.norm_eq_abs, hnr]
              exact hτ_lip
            have hcl' : 1 - r τ ≤ ε₁ := by rw [h1r_eq]; exact le_of_lt hτ_cl
            have hpref_le : (4 * Real.pi / 3) * Real.exp (-2 * γ * τ) * 64 ≤ C₀ := by
              dsimp only [C₀]
              have hpi_nn : 0 ≤ 4 * Real.pi / 3 := by positivity
              nlinarith [hτ_e]
            calc (4 * Real.pi / 3) * Real.exp (-2 * γ * τ) *
                  (∫ ρ in (r τ)..1, ρ ^ 4 * (1 - ρ ^ 2) ^ 6 * (1 - radialCutoffQuintic (ρ / r τ)))
                ≤ (4 * Real.pi / 3) * Real.exp (-2 * γ * τ) * (64 * (1 - r τ) ^ 2) :=
                  mul_le_mul_of_nonneg_left hint_le (by positivity)
              _ = ((4 * Real.pi / 3) * Real.exp (-2 * γ * τ) * 64) * (1 - r τ) ^ 2 := by ring
              _ ≤ C₀ * (1 - r τ) ^ 2 := mul_le_mul_of_nonneg_right hpref_le (sq_nonneg _)
              _ = C₀ * (1 - r τ) * (1 - r τ) := by ring
              _ ≤ C₀ * ε₁ * ((σ + 1) * ‖τ - t‖) := by
                  have h1 : C₀ * (1 - r τ) ≤ C₀ * ε₁ := mul_le_mul_of_nonneg_left hcl' (le_of_lt hC₀_pos)
                  exact mul_le_mul h1 hlip' h1r_nn (by positivity)
              _ = c * ‖τ - t‖ := by
                  dsimp only [ε₁]
                  have hne1 : C₀ ≠ 0 := ne_of_gt hC₀_pos
                  have hne2 : σ + 1 ≠ 0 := by linarith
                  field_simp [hne1, hne2]
        have hsum := hdiff0.add (hg_deriv t)
        refine (hsum.congr_of_eventuallyEq (Filter.Eventually.of_forall fun τ => by
          simp only [Pi.add_apply]; ring)).congr_deriv ?_
        ring
    have hA_deriv : HasDerivAt (fun τ => E_ψ τ / r τ) ((σ - 2 * γ) * (E_ψ t / r t)) t := by
      have hq := thm96_part_b.1 E_ψ r (-2 * γ * E_ψ t) (-σ * r t) t (hr_pos t) hE_deriv (hr_deriv t)
      refine hq.congr_deriv ?_
      have hrne : r t ≠ 0 := ne_of_gt (hr_pos t)
      field_simp [hrne]; ring
    refine ⟨h1_le_rt, hEt_eq, hEt_pos, hE_deriv, by nlinarith, hA_deriv, ?_⟩
    exact mul_pos (by linarith) (div_pos hEt_pos (hr_pos t))

/-- **Theorem 96 (`co_shrinking_ball_ckn_cocycle_and_moving_boundary_flux`).**
Co-shrinking `C²` radial cutoff & Reynolds transport moving-boundary flux, scale-critical
CKN quotient paradox (`β = -1` zero geometric drift), exact pointwise co-shrinking CKN cocycle
with `λ⁰` parabolic scaling invariance, and globally-`C²` compactly supported divergence-free
witness with simultaneous `Ė_ψ < 0` and `Ȧ_ψ > 0`. -/
theorem co_shrinking_ball_ckn_cocycle_and_moving_boundary_flux :
    -- Part 96(a): Global C² cutoff, co-shrinking time derivative, moving-boundary sign, & moments
    ((∀ s : ℝ,
        HasDerivAt radialCutoffQuintic (radialCutoffQuinticDeriv s) s ∧
        HasDerivAt radialCutoffQuinticDeriv (radialCutoffQuinticDeriv2 s) s ∧
        0 ≤ radialCutoffQuintic s ∧ radialCutoffQuintic s ≤ 1 ∧
        radialCutoffQuinticDeriv s ≤ 0 ∧
        (1 < s → s < 2 → radialCutoffQuinticDeriv s < 0) ∧
        |s * radialCutoffQuinticDeriv s| ≤ 15 / 4) ∧
      (∀ (r e : ℝ → ℝ) (r' e' t ρ : ℝ),
        0 < r t → 0 ≤ ρ →
        HasDerivAt r r' t → HasDerivAt e e' t →
        HasDerivAt (fun τ => coShrinkingCutoff r ρ τ) (coShrinkingCutoffTimeDeriv (r t) r' ρ) t ∧
        HasDerivAt (fun τ => coShrinkingCutoff r ρ τ * e τ)
          (coShrinkingCutoff r ρ t * e' + coShrinkingCutoffTimeDeriv (r t) r' ρ * e t) t ∧
        (r' < 0 → 0 ≤ e t →
          coShrinkingCutoffTimeDeriv (r t) r' ρ ≤ 0 ∧
          coShrinkingCutoffTimeDeriv (r t) r' ρ * e t ≤ 0 ∧
          (r t < ρ → ρ < 2 * r t → 0 < e t →
            coShrinkingCutoffTimeDeriv (r t) r' ρ * e t < 0))) ∧
      ((∫ s in (0 : ℝ)..2, radialCutoffQuintic s * s ^ 2) = 33 / 28 ∧
        (∫ s in (0 : ℝ)..2, radialCutoffQuintic s) = 3 / 2 ∧
        (∫ s in (0 : ℝ)..2, (radialCutoffQuintic s + s * radialCutoffQuinticDeriv s)) = 0)) ∧
    -- Part 96(b): Scale-critical CKN quotient paradox (β = -1 zero drift, inner-core growth)
    ((∀ (E r : ℝ → ℝ) (E' r' t : ℝ),
        0 < r t → HasDerivAt E E' t → HasDerivAt r r' t →
        HasDerivAt (fun τ => E τ / r τ) ((-(r' / r t)) * (E t / r t) + E' / r t) t) ∧
      (∀ (β C_β r' t : ℝ) (r : ℝ → ℝ),
        -(3 / 2 : ℝ) < β → 0 < C_β → 0 < r t → r' < 0 → HasDerivAt r r' t →
        let E_β : ℝ → ℝ := fun τ => C_β * (r τ) ^ (2 * β + 3)
        let A_β : ℝ → ℝ := fun τ => E_β τ / r τ
        let E_β' : ℝ := (2 * β + 3) * (r' / r t) * E_β t
        let A_β' : ℝ := -2 * (β + 1) * (-(r' / r t)) * A_β t
        HasDerivAt E_β E_β' t ∧ E_β' < 0 ∧
        HasDerivAt A_β A_β' t ∧
        A_β' = (-(r' / r t)) * (1 - (2 * β + 3)) * A_β t ∧
        (-1 < β → A_β' < 0) ∧
        (β = -1 → A_β' = 0) ∧
        (β < -1 → 0 < A_β')) ∧
      (∀ (E₀ r' t : ℝ) (r : ℝ → ℝ),
        0 < E₀ → 0 < r t → r' < 0 → HasDerivAt r r' t →
        HasDerivAt (fun τ => E₀ / r τ) ((-(r' / r t)) * (E₀ / r t)) t ∧
        0 < (-(r' / r t)) * (E₀ / r t))) ∧
    -- Part 96(c): Co-shrinking local CKN energy-dissipation cocycle & λ⁰ parabolic scaling
    ((∀ (ν r r' p_loc p_harm : ℝ) (x u u_t gradP lapU : Vec3) (A : Mat3),
        0 < r → 0 < vecSqNorm x → A.trace = 0 →
        (∀ i : Fin 3, u_t i + (A *ᵥ u) i + gradP i = ν * lapU i) →
        let ρ := Real.sqrt (vecSqNorm x)
        let s := ρ / r
        let xhat := ρ⁻¹ • x
        let φ := radialCutoffQuintic s
        let φ_t := coShrinkingCutoffTimeDeriv r r' ρ
        let gradφ := (r⁻¹ * radialCutoffQuinticDeriv s) • xhat
        let lapφ := (r ^ 2)⁻¹ * (radialCutoffQuinticDeriv2 s + (2 / s) * radialCutoffQuinticDeriv s)
        let E := (1 / 2 : ℝ) * vecSqNorm u
        let gradE := Aᵀ *ᵥ u
        let lapE := vecDot u lapU + hsNormSq A
        let div_flux := φ * (vecDot u gradE + vecDot u gradP - ν * lapE) +
          (E + p_loc + p_harm) * vecDot u gradφ + ν * E * lapφ
        (φ_t * E + φ * vecDot u u_t) + ν * φ * hsNormSq A + div_flux =
          E * (φ_t + ν * lapφ) + (E + p_loc + p_harm) * vecDot u gradφ) ∧
      (∀ (lam r r' ρ E : ℝ), 0 < lam → 0 < r → 0 < ρ →
        (r / lam) * (lam * r') = r * r' ∧
        (ρ / lam) / (r / lam) = ρ / r ∧
        lam ^ (-2 : ℤ) * lam ^ (2 : ℤ) * lam ^ (1 : ℤ) * lam ^ (-3 : ℤ) * lam ^ (2 : ℤ) = 1 ∧
        lam ^ (-2 : ℤ) * lam ^ (1 : ℤ) * lam ^ (-3 : ℤ) * lam ^ (4 : ℤ) = 1 ∧
        lam ^ (-2 : ℤ) * lam ^ (3 : ℤ) * lam ^ (-3 : ℤ) * lam ^ (2 : ℤ) = 1 ∧
        lam ^ (-2 : ℤ) * lam ^ (2 : ℤ) * lam ^ (-3 : ℤ) * lam ^ (2 : ℤ) * lam ^ (1 : ℤ) = 1 ∧
        (lam⁻¹ * E) / (r / lam) = E / r)) ∧
    -- Part 96(d): Globally-C² compactly supported div-free witness (Ė_ψ < 0 while Ȧ_ψ > 0)
    (∀ (γ σ r₀ : ℝ), 0 < γ → 2 * γ < σ → 1 < r₀ →
      let r : ℝ → ℝ := fun t => r₀ * Real.exp (-σ * t)
      let u : ℝ → ℝ → ℝ → ℝ → Vec3 := coShrinkingCoreVel γ
      let E_ψ : ℝ → ℝ := fun t => ballEnergyCutoff3D (r t) (fun x y z => vecSqNorm (u x y z t))
      (∀ x y z t : ℝ, ∃ dx dy dz : ℝ,
        HasDerivAt (fun s => u s y z t 0) dx x ∧
        HasDerivAt (fun s => u x s z t 1) dy y ∧
        HasDerivAt (fun s => u x y s t 2) dz z ∧
        dx + dy + dz = 0) ∧
      (∀ t ∈ Set.Icc (0 : ℝ) (Real.log r₀ / σ),
        1 ≤ r t ∧
        E_ψ t = (4096 * Real.pi / 765765) * Real.exp (-2 * γ * t) ∧
        0 < E_ψ t ∧
        HasDerivAt E_ψ (-2 * γ * E_ψ t) t ∧
        -2 * γ * E_ψ t < 0 ∧
        HasDerivAt (fun τ => E_ψ τ / r τ) ((σ - 2 * γ) * (E_ψ t / r t)) t ∧
        0 < (σ - 2 * γ) * (E_ψ t / r t))) :=
  ⟨thm96_part_a, thm96_part_b, thm96_part_c, thm96_part_d⟩

-- ============================================================================
-- Theorem 97: Pointwise Q-Dissipation Dominance & Quadrupole Evolution Identity
-- ============================================================================

private lemma thm97_part_a :
    ∀ A : Mat3,
      let S := sym3 A
      let Ω := skew3 A
      let ω := vortVec A
      Ω = skewOfOmega ω ∧
      A = S + skewOfOmega ω ∧
      hsNormSq A = invS2 S + (1 / 2 : ℝ) * invW2 ω ∧
      2 * invQ A = (1 / 2 : ℝ) * invW2 ω - invS2 S ∧
      |2 * invQ A| ≤ hsNormSq A ∧
      (2 * invQ A = hsNormSq A ↔ S = 0) ∧
      (2 * invQ A = -hsNormSq A ↔ ω = 0) ∧
      (2 * invQ A = 0 ↔ invS2 S = (1 / 2 : ℝ) * invW2 ω) := by
  intro A
  have hΩ : skew3 A = skewOfOmega (vortVec A) := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [skew3, PressureHessianVieillefosseAndSelfDecompression.skewPart,
        skewOfOmega, vortVec] <;> ring
  have hdecomp : A = sym3 A + skewOfOmega (vortVec A) := by
    rw [← hΩ]
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [sym3, skew3, PressureHessianVieillefosseAndSelfDecompression.symPart,
        PressureHessianVieillefosseAndSelfDecompression.skewPart] <;> ring
  have hnorm : hsNormSq A = invS2 (sym3 A) + (1 / 2 : ℝ) * invW2 (vortVec A) := by
    simp only [m36_hsNormSq_expand, invS2, invW2, vecSqNorm, sym3,
      PressureHessianVieillefosseAndSelfDecompression.symPart, vortVec,
      Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.add_apply,
      Matrix.smul_apply, Matrix.transpose_apply, smul_eq_mul, Fin.sum_univ_three,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.tail_cons,
      Matrix.head_cons]
    ring
  have h2Q : 2 * invQ A = (1 / 2 : ℝ) * invW2 (vortVec A) - invS2 (sym3 A) := by
    simp only [invQ, invS2, invW2, vecSqNorm, sym3,
      PressureHessianVieillefosseAndSelfDecompression.symPart, vortVec,
      Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.add_apply,
      Matrix.smul_apply, Matrix.transpose_apply, smul_eq_mul, Fin.sum_univ_three,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.tail_cons,
      Matrix.head_cons]
    ring
  have hS_sym : (sym3 A)ᵀ = sym3 A := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [sym3, PressureHessianVieillefosseAndSelfDecompression.symPart] <;> ring
  have hS2_eq_hs : invS2 (sym3 A) = hsNormSq (sym3 A) := by
    simp only [invS2, hsNormSq, hsInner, hS_sym]
  have hS2_nn : 0 ≤ invS2 (sym3 A) := by rw [hS2_eq_hs]; exact hsNormSq_nonneg _
  have hW2_nn : 0 ≤ invW2 (vortVec A) := by
    simp only [invW2, vecSqNorm, Fin.sum_univ_three]; positivity
  refine ⟨hΩ, hdecomp, hnorm, h2Q, ?_, ?_, ?_, ?_⟩
  · rw [h2Q, hnorm, abs_le]; constructor <;> linarith
  · rw [h2Q, hnorm]
    constructor
    · intro h
      have h0 : hsNormSq (sym3 A) = 0 := by linarith
      exact (m36_hsNormSq_eq_zero_iff (sym3 A)).mp h0
    · intro h
      have h0 : invS2 (sym3 A) = 0 := by rw [hS2_eq_hs, h, m36_hsNormSq_eq_zero_iff]
      linarith
  · rw [h2Q, hnorm]
    constructor
    · intro h
      have h0 : vecSqNorm (vortVec A) = 0 := by simp only [invW2] at h; linarith
      exact (m36_vecSqNorm_eq_zero_iff (vortVec A)).mp h0
    · intro h
      have h0 : invW2 (vortVec A) = 0 := by
        simp only [invW2]; exact (m36_vecSqNorm_eq_zero_iff _).mpr h
      linarith
  · rw [h2Q]; constructor <;> intro h <;> linarith

private lemma m36_sph_vec_normSq (ρ μ φ : ℝ) (hμ : -1 ≤ μ ∧ μ ≤ 1) :
    vecSqNorm ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
                ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ,
                ρ * μ] = ρ ^ 2 := by
  have h1m : 0 ≤ 1 - μ ^ 2 := by nlinarith
  have hsq : (Real.sqrt (1 - μ ^ 2)) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt h1m
  have hsc := Real.sin_sq_add_cos_sq φ
  simp only [vecSqNorm, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Matrix.tail_cons, Matrix.head_cons]
  calc (ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ) ^ 2 +
        (ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ) ^ 2 + (ρ * μ) ^ 2
      = ρ ^ 2 * (Real.sqrt (1 - μ ^ 2)) ^ 2 * ((Real.sin φ) ^ 2 + (Real.cos φ) ^ 2) +
          ρ ^ 2 * μ ^ 2 := by ring
    _ = ρ ^ 2 * (1 - μ ^ 2) * 1 + ρ ^ 2 * μ ^ 2 := by rw [hsq, hsc]
    _ = ρ ^ 2 := by ring

/-- Clamped spherical map `y_clamp(r, ρ, μ, φ)` whose Euclidean norm squared is always `≥ r² > 0`,
matching the un-clamped spherical coordinates identically on `[r, 2r] × [-1, 1] × [0, 2π]`. -/
private def clampedSphVec (r ρ μ φ : ℝ) : Vec3 :=
  let ρ' := max r ρ
  let μ' := max (-1 : ℝ) (min 1 μ)
  ![ρ' * Real.sqrt (1 - μ' ^ 2) * Real.cos φ,
    ρ' * Real.sqrt (1 - μ' ^ 2) * Real.sin φ,
    ρ' * μ']

private lemma clampedSphVec_normSq {r : ℝ} (ρ μ φ : ℝ) :
    vecSqNorm (clampedSphVec r ρ μ φ) = (max r ρ) ^ 2 := by
  apply m36_sph_vec_normSq
  constructor
  · exact le_max_left (-1) _
  · exact max_le (by norm_num) (min_le_left 1 μ)

private lemma clampedSphVec_eq {r ρ μ φ : ℝ} (hρ : r ≤ ρ) (hμ1 : -1 ≤ μ) (hμ2 : μ ≤ 1) :
    clampedSphVec r ρ μ φ =
      ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
        ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ,
        ρ * μ] := by
  unfold clampedSphVec
  rw [max_eq_right hρ, min_eq_right hμ2, max_eq_right hμ1]

private lemma clampedSphVec_continuous (r : ℝ) :
    Continuous (fun q : (ℝ × ℝ) × ℝ => clampedSphVec r q.1.1 q.1.2 q.2) := by
  refine continuous_pi fun i => ?_
  fin_cases i
  · unfold clampedSphVec; dsimp only; fun_prop
  · unfold clampedSphVec; dsimp only; fun_prop
  · unfold clampedSphVec; dsimp only; fun_prop

private lemma annularScalarInt3D_eq_clamped {r : ℝ} (hr : 0 < r) (f : Vec3 → ℝ) :
    annularScalarInt3D r f =
      ∫ ρ in r..(2 * r), ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
        ρ ^ 2 * f (clampedSphVec r ρ μ φ) := by
  unfold annularScalarInt3D
  refine intervalIntegral.integral_congr fun ρ hρ => ?_
  rw [Set.uIcc_of_le (by linarith : r ≤ 2 * r)] at hρ
  refine intervalIntegral.integral_congr fun μ hμ => ?_
  rw [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] at hμ
  refine intervalIntegral.integral_congr fun φ _ => ?_
  rw [clampedSphVec_eq hρ.1 hμ.1 hμ.2]

private lemma annular_clamped_cont_layers {r : ℝ} (g : Vec3 → ℝ)
    (hg : Continuous (fun q : (ℝ × ℝ) × ℝ => g (clampedSphVec r q.1.1 q.1.2 q.2))) :
    (∀ ρ μ : ℝ, Continuous (fun φ : ℝ => ρ ^ 2 * g (clampedSphVec r ρ μ φ))) ∧
    (∀ ρ : ℝ, Continuous (fun μ : ℝ =>
      ∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * g (clampedSphVec r ρ μ φ))) ∧
    Continuous (fun ρ : ℝ =>
      ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * g (clampedSphVec r ρ μ φ)) := by
  have hF : Continuous (fun q : (ℝ × ℝ) × ℝ => q.1.1 ^ 2 * g (clampedSphVec r q.1.1 q.1.2 q.2)) :=
    (by fun_prop : Continuous (fun q : (ℝ × ℝ) × ℝ => q.1.1 ^ 2)).mul hg
  have hG : Continuous (fun p : ℝ × ℝ =>
      ∫ φ in (0 : ℝ)..(2 * Real.pi), p.1 ^ 2 * g (clampedSphVec r p.1 p.2 φ)) :=
    intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' hF 0 (2 * Real.pi)
  have hH : Continuous (fun ρ : ℝ =>
      ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * g (clampedSphVec r ρ μ φ)) :=
    intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' hG (-1) 1
  exact ⟨fun ρ μ => hF.comp (Continuous.prodMk (continuous_const (y := (ρ, μ))) continuous_id),
    fun ρ => hG.comp (Continuous.prodMk (continuous_const (y := ρ)) continuous_id), hH⟩

private lemma annularScalarInt3D_add_clamped {r : ℝ} (hr : 0 < r) (f g : Vec3 → ℝ)
    (hf : Continuous (fun q : (ℝ × ℝ) × ℝ => f (clampedSphVec r q.1.1 q.1.2 q.2)))
    (hg : Continuous (fun q : (ℝ × ℝ) × ℝ => g (clampedSphVec r q.1.1 q.1.2 q.2))) :
    annularScalarInt3D r (fun y => f y + g y) =
      annularScalarInt3D r f + annularScalarInt3D r g := by
  obtain ⟨hf1, hf2, hf3⟩ := annular_clamped_cont_layers f hf
  obtain ⟨hg1, hg2, hg3⟩ := annular_clamped_cont_layers g hg
  rw [annularScalarInt3D_eq_clamped hr, annularScalarInt3D_eq_clamped hr,
    annularScalarInt3D_eq_clamped hr]
  have h1 : ∀ ρ μ : ℝ,
      (∫ φ in (0 : ℝ)..(2 * Real.pi),
        ρ ^ 2 * (f (clampedSphVec r ρ μ φ) + g (clampedSphVec r ρ μ φ))) =
      (∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * f (clampedSphVec r ρ μ φ)) +
      (∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * g (clampedSphVec r ρ μ φ)) := by
    intro ρ μ
    have hmul : (fun φ => ρ ^ 2 * (f (clampedSphVec r ρ μ φ) + g (clampedSphVec r ρ μ φ))) =
        fun φ => ρ ^ 2 * f (clampedSphVec r ρ μ φ) + ρ ^ 2 * g (clampedSphVec r ρ μ φ) := by
      funext φ; ring
    rw [hmul]
    exact intervalIntegral.integral_add ((hf1 ρ μ).intervalIntegrable _ _)
      ((hg1 ρ μ).intervalIntegrable _ _)
  simp_rw [h1]
  have h2 : ∀ ρ : ℝ,
      (∫ μ in (-1 : ℝ)..1,
        ((∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * f (clampedSphVec r ρ μ φ)) +
          (∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * g (clampedSphVec r ρ μ φ)))) =
      (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * f (clampedSphVec r ρ μ φ)) +
      (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * g (clampedSphVec r ρ μ φ)) := by
    intro ρ
    exact intervalIntegral.integral_add ((hf2 ρ).intervalIntegrable _ _)
      ((hg2 ρ).intervalIntegrable _ _)
  simp_rw [h2]
  exact intervalIntegral.integral_add (hf3.intervalIntegrable _ _) (hg3.intervalIntegrable _ _)

private lemma annularScalarInt3D_const_mul (r c : ℝ) (f : Vec3 → ℝ) :
    annularScalarInt3D r (fun y => c * f y) = c * annularScalarInt3D r f := by
  unfold annularScalarInt3D
  have h1 : ∀ ρ μ : ℝ,
      (∫ φ in (0 : ℝ)..(2 * Real.pi),
        ρ ^ 2 * (c * f ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
          ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ])) =
      c * (∫ φ in (0 : ℝ)..(2 * Real.pi),
        ρ ^ 2 * f ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
          ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ]) := by
    intro ρ μ
    rw [← intervalIntegral.integral_const_mul]
    congr 1; funext φ; ring
  simp_rw [h1, intervalIntegral.integral_const_mul]

private lemma annularScalarInt3D_mono_clamped {r : ℝ} (hr : 0 < r) (f g : Vec3 → ℝ)
    (hf : Continuous (fun q : (ℝ × ℝ) × ℝ => f (clampedSphVec r q.1.1 q.1.2 q.2)))
    (hg : Continuous (fun q : (ℝ × ℝ) × ℝ => g (clampedSphVec r q.1.1 q.1.2 q.2)))
    (hle : ∀ y : Vec3, r ^ 2 ≤ vecSqNorm y → f y ≤ g y) :
    annularScalarInt3D r f ≤ annularScalarInt3D r g := by
  obtain ⟨hf1, hf2, hf3⟩ := annular_clamped_cont_layers f hf
  obtain ⟨hg1, hg2, hg3⟩ := annular_clamped_cont_layers g hg
  rw [annularScalarInt3D_eq_clamped hr, annularScalarInt3D_eq_clamped hr]
  refine intervalIntegral.integral_mono_on (by linarith : r ≤ 2 * r)
    (hf3.intervalIntegrable _ _) (hg3.intervalIntegrable _ _) fun ρ _ => ?_
  refine intervalIntegral.integral_mono_on (by norm_num : (-1 : ℝ) ≤ 1)
    ((hf2 ρ).intervalIntegrable _ _) ((hg2 ρ).intervalIntegrable _ _) fun μ _ => ?_
  refine intervalIntegral.integral_mono_on (by positivity : (0 : ℝ) ≤ 2 * Real.pi)
    ((hf1 ρ μ).intervalIntegrable _ _) ((hg1 ρ μ).intervalIntegrable _ _) fun φ _ => ?_
  refine mul_le_mul_of_nonneg_left ?_ (sq_nonneg ρ)
  refine hle (clampedSphVec r ρ μ φ) ?_
  rw [clampedSphVec_normSq]
  exact pow_le_pow_left₀ (le_of_lt hr) (le_max_left r ρ) 2

private lemma annularScalarInt3D_sum_clamped {ι : Type*} {r : ℝ} (hr : 0 < r)
    (s : Finset ι) (f : ι → Vec3 → ℝ)
    (hf : ∀ i ∈ s, Continuous (fun q : (ℝ × ℝ) × ℝ => f i (clampedSphVec r q.1.1 q.1.2 q.2))) :
    annularScalarInt3D r (fun y => ∑ i ∈ s, f i y) =
      ∑ i ∈ s, annularScalarInt3D r (f i) := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    simp [annularScalarInt3D]
  | insert a s ha ih =>
    have hf_a : Continuous (fun q : (ℝ × ℝ) × ℝ => f a (clampedSphVec r q.1.1 q.1.2 q.2)) :=
      hf a (Finset.mem_insert_self a s)
    have hf_s : Continuous (fun q : (ℝ × ℝ) × ℝ => ∑ i ∈ s, f i (clampedSphVec r q.1.1 q.1.2 q.2)) :=
      continuous_finsetSum s fun i hi => hf i (Finset.mem_insert_of_mem hi)
    have hfun : (fun y => ∑ i ∈ insert a s, f i y) = fun y => f a y + ∑ i ∈ s, f i y := by
      funext y; exact Finset.sum_insert ha
    rw [hfun, annularScalarInt3D_add_clamped hr (f a) (fun y => ∑ i ∈ s, f i y) hf_a hf_s,
      Finset.sum_insert ha, ih (fun i hi => hf i (Finset.mem_insert_of_mem hi))]

private lemma thm97_part_b :
    (∀ (r : ℝ) (A_field : Vec3 → Mat3), 0 < r → Continuous A_field →
      let T_A0 := annularTidalMatInt3D r A_field
      let D_A0 := annularScalarInt3D r (fun y => hsNormSq (A_field y))
      Real.sqrt (hsNormSq T_A0) ≤ (Real.sqrt 6 / (4 * Real.pi * r ^ 3)) * D_A0) ∧
    (∀ (r : ℝ) (K : ℕ) (T : ℕ → Mat3) (D : ℕ → ℝ),
      0 < r → 1 ≤ K →
      let Rk : ℕ → ℝ := fun k => (2 : ℝ) ^ k * r
      let E_inst : ℕ → ℝ := fun k => D k / Rk k
      (∀ k < K, 0 ≤ D k) →
      (∀ k < K, Real.sqrt (hsNormSq (T k)) ≤
        (Real.sqrt 6 / (4 * Real.pi * (Rk k) ^ 3)) * D k) →
      Real.sqrt (hsNormSq (∑ k ∈ Finset.range K, T k)) ≤
        (Real.sqrt 6 / (4 * Real.pi * r ^ 3)) * ∑ k ∈ Finset.range K, (1 / 8 : ℝ) ^ k * D k ∧
      (∀ D_max : ℝ, 0 < D_max → (∀ k < K, D k ≤ D_max) →
        Real.sqrt (hsNormSq (∑ k ∈ Finset.range K, T k)) <
          (2 * Real.sqrt 6 / (7 * Real.pi * r ^ 3)) * D_max ∧
        (7 / 8 : ℝ) < 1 / (∑ k ∈ Finset.range K, (1 / 8 : ℝ) ^ k)) ∧
      Real.sqrt (hsNormSq (∑ k ∈ Finset.range K, T k)) ≤
        (Real.sqrt 6 / (4 * Real.pi * r ^ 2)) * ∑ k ∈ Finset.range K, (1 / 4 : ℝ) ^ k * E_inst k ∧
      (∀ E_max : ℝ, 0 < E_max → (∀ k < K, E_inst k ≤ E_max) →
        Real.sqrt (hsNormSq (∑ k ∈ Finset.range K, T k)) <
          (Real.sqrt 6 / (3 * Real.pi * r ^ 2)) * E_max ∧
        (3 / 4 : ℝ) < 1 / (∑ k ∈ Finset.range K, (1 / 4 : ℝ) ^ k))) := by
  refine ⟨?_, ?_⟩
  · intro r A_field hr hcontA
    let M : Mat3 := annularTidalMatInt3D r A_field
    let D_A0 : ℝ := annularScalarInt3D r (fun y => hsNormSq (A_field y))
    have hcont_entry : ∀ i j : Fin 3,
        Continuous (fun q : (ℝ × ℝ) × ℝ => A_field (clampedSphVec r q.1.1 q.1.2 q.2) i j) := by
      intro i j
      exact ((continuous_apply j).comp ((continuous_apply i).comp hcontA)).comp
        (clampedSphVec_continuous r)
    have hcont_hs : Continuous (fun q : (ℝ × ℝ) × ℝ =>
        hsNormSq (A_field (clampedSphVec r q.1.1 q.1.2 q.2))) := by
      have heq : (fun q : (ℝ × ℝ) × ℝ => hsNormSq (A_field (clampedSphVec r q.1.1 q.1.2 q.2))) =
          fun q => ∑ i : Fin 3, ∑ j : Fin 3, (A_field (clampedSphVec r q.1.1 q.1.2 q.2) i j) ^ 2 := by
        funext q
        simp only [hsNormSq, hsInner, Matrix.trace, Matrix.diag, Matrix.mul_apply,
          Matrix.transpose_apply, Fin.sum_univ_three]
        ring
      rw [heq]
      exact continuous_finsetSum _ fun i _ => continuous_finsetSum _ fun j _ => (hcont_entry i j).pow 2
    have hcont_2Q : Continuous (fun q : (ℝ × ℝ) × ℝ =>
        2 * invQ (A_field (clampedSphVec r q.1.1 q.1.2 q.2))) := by
      have heq : (fun q : (ℝ × ℝ) × ℝ => 2 * invQ (A_field (clampedSphVec r q.1.1 q.1.2 q.2))) =
          fun q => -(∑ i : Fin 3, ∑ j : Fin 3,
            A_field (clampedSphVec r q.1.1 q.1.2 q.2) i j *
            A_field (clampedSphVec r q.1.1 q.1.2 q.2) j i) := by
        funext q
        simp only [invQ, Matrix.trace, Matrix.diag, Matrix.mul_apply]
        ring
      rw [heq]
      exact (continuous_finsetSum _ fun i _ => continuous_finsetSum _ fun j _ =>
        (hcont_entry i j).mul (hcont_entry j i)).neg
    have hcont_K : ∀ i j : Fin 3, Continuous (fun q : (ℝ × ℝ) × ℝ =>
        newtonQuadKernel (clampedSphVec r q.1.1 q.1.2 q.2) i j) := by
      intro i j
      have hvec := clampedSphVec_continuous r
      have hcomp_i : Continuous (fun q : (ℝ × ℝ) × ℝ => clampedSphVec r q.1.1 q.1.2 q.2 i) :=
        (continuous_apply i).comp hvec
      have hcomp_j : Continuous (fun q : (ℝ × ℝ) × ℝ => clampedSphVec r q.1.1 q.1.2 q.2 j) :=
        (continuous_apply j).comp hvec
      have hr2_eq : ∀ q : (ℝ × ℝ) × ℝ, vecSqNorm (clampedSphVec r q.1.1 q.1.2 q.2) =
          (max r q.1.1) ^ 2 := fun q => clampedSphVec_normSq q.1.1 q.1.2 q.2
      have hr2_c : Continuous (fun q : (ℝ × ℝ) × ℝ => vecSqNorm (clampedSphVec r q.1.1 q.1.2 q.2)) := by
        simp_rw [hr2_eq]
        exact (continuous_const.max (continuous_fst.comp continuous_fst)).pow 2
      have hden_ne : ∀ q : (ℝ × ℝ) × ℝ,
          4 * Real.pi * (Real.sqrt (vecSqNorm (clampedSphVec r q.1.1 q.1.2 q.2))) ^ 5 ≠ 0 := by
        intro q
        rw [hr2_eq q]
        have hpos : 0 < max r q.1.1 := lt_of_lt_of_le hr (le_max_left r q.1.1)
        rw [Real.sqrt_sq (le_of_lt hpos)]
        positivity
      unfold newtonQuadKernel
      simp only [Matrix.of_apply]
      refine Continuous.div ?_ ?_ hden_ne
      · exact ((continuous_const.mul hcomp_i).mul hcomp_j).sub (hr2_c.mul continuous_const)
      · exact continuous_const.mul ((Real.continuous_sqrt.comp hr2_c).pow 5)
    have hcont_term : ∀ i j : Fin 3, Continuous (fun q : (ℝ × ℝ) × ℝ =>
        -(newtonQuadKernel (clampedSphVec r q.1.1 q.1.2 q.2) i j *
          (2 * invQ (A_field (clampedSphVec r q.1.1 q.1.2 q.2))))) :=
      fun i j => ((hcont_K i j).mul hcont_2Q).neg
    have hD_nn : 0 ≤ D_A0 := by
      have h0 := annularScalarInt3D_mono_clamped hr (fun _ => (0 : ℝ))
        (fun y => hsNormSq (A_field y)) continuous_const hcont_hs
        (fun y _ => hsNormSq_nonneg _)
      have hzero : annularScalarInt3D r (fun _ => (0 : ℝ)) = 0 := by
        unfold annularScalarInt3D; simp
      linarith
    rcases eq_or_lt_of_le (hsNormSq_nonneg M) with hM0 | hMpos
    · change Real.sqrt (hsNormSq M) ≤ (Real.sqrt 6 / (4 * Real.pi * r ^ 3)) * D_A0
      rw [← hM0, Real.sqrt_zero]; positivity
    · let nM : ℝ := Real.sqrt (hsNormSq M)
      have hnM_pos : 0 < nM := Real.sqrt_pos.mpr hMpos
      let U : Mat3 := nM⁻¹ • M
      have hU_norm' : hsNormSq U = 1 := by
        dsimp only [U, nM]
        have hsq : Real.sqrt (hsNormSq M) ^ 2 = hsNormSq M := Real.sq_sqrt (le_of_lt hMpos)
        have hne : Real.sqrt (hsNormSq M) ≠ 0 := ne_of_gt hnM_pos
        simp only [hsNormSq, hsInner, Matrix.transpose_smul, Matrix.smul_mul, Matrix.mul_smul,
          Matrix.trace_smul, smul_eq_mul]
        have : (Mᵀ * M).trace = hsNormSq M := rfl
        rw [this]
        field_simp [hne]; linarith
      have hUM : hsInner U M = nM := by
        dsimp only [U, nM]
        have hsq : Real.sqrt (hsNormSq M) ^ 2 = hsNormSq M := Real.sq_sqrt (le_of_lt hMpos)
        have hne : Real.sqrt (hsNormSq M) ≠ 0 := ne_of_gt hnM_pos
        simp only [hsInner, Matrix.transpose_smul, Matrix.smul_mul, Matrix.trace_smul, smul_eq_mul]
        have : (Mᵀ * M).trace = hsNormSq M := rfl
        rw [this]
        field_simp [hne]; linarith
      let g_ij : Fin 3 → Fin 3 → Vec3 → ℝ := fun i j y =>
        -(newtonQuadKernel y i j * (2 * invQ (A_field y)))
      have hUM_int : hsInner U M =
          annularScalarInt3D r (fun y =>
            hsInner U (-(2 * invQ (A_field y)) • newtonQuadKernel y)) := by
        have h1 : hsInner U M = ∑ i : Fin 3, ∑ j : Fin 3, U i j * annularScalarInt3D r (g_ij i j) := by
          simp only [hsInner, Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.transpose_apply,
            M, annularTidalMatInt3D, Matrix.of_apply, g_ij]
          rw [Finset.sum_comm]
        rw [h1]
        have h2 : ∀ i : Fin 3,
            (∑ j : Fin 3, U i j * annularScalarInt3D r (g_ij i j)) =
            annularScalarInt3D r (fun y => ∑ j : Fin 3, U i j * g_ij i j y) := by
          intro i
          simp_rw [← annularScalarInt3D_const_mul]
          exact (annularScalarInt3D_sum_clamped hr Finset.univ (fun j y => U i j * g_ij i j y)
            (fun j _ => continuous_const.mul (hcont_term i j))).symm
        simp_rw [h2]
        rw [← annularScalarInt3D_sum_clamped hr Finset.univ
          (fun i y => ∑ j : Fin 3, U i j * g_ij i j y)
          (fun i _ => continuous_finsetSum _ fun j _ => continuous_const.mul (hcont_term i j))]
        congr 1; funext y
        simp only [hsInner, Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.transpose_apply,
          Matrix.smul_apply, smul_eq_mul, g_ij]
        rw [Finset.sum_comm]
        refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring
      have hcont_lhs : Continuous (fun q : (ℝ × ℝ) × ℝ =>
          hsInner U (-(2 * invQ (A_field (clampedSphVec r q.1.1 q.1.2 q.2))) •
            newtonQuadKernel (clampedSphVec r q.1.1 q.1.2 q.2))) := by
        have heq : (fun q : (ℝ × ℝ) × ℝ =>
            hsInner U (-(2 * invQ (A_field (clampedSphVec r q.1.1 q.1.2 q.2))) •
              newtonQuadKernel (clampedSphVec r q.1.1 q.1.2 q.2))) =
            fun q => ∑ i : Fin 3, ∑ j : Fin 3, U i j * g_ij i j (clampedSphVec r q.1.1 q.1.2 q.2) := by
          funext q
          simp only [hsInner, Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.transpose_apply,
            Matrix.smul_apply, smul_eq_mul, g_ij]
          rw [Finset.sum_comm]
          refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring
        rw [heq]
        exact continuous_finsetSum _ fun i _ => continuous_finsetSum _ fun j _ =>
          continuous_const.mul (hcont_term i j)
      have hmono := annularScalarInt3D_mono_clamped hr
        (fun y => hsInner U (-(2 * invQ (A_field y)) • newtonQuadKernel y))
        (fun y => (Real.sqrt 6 / (4 * Real.pi * r ^ 3)) * hsNormSq (A_field y))
        hcont_lhs (continuous_const.mul hcont_hs)
        (fun y hy => by
          have hypos : 0 < vecSqNorm y := lt_of_lt_of_le (sq_pos_of_pos hr) hy
          have hsqy : r ≤ Real.sqrt (vecSqNorm y) := by
            calc r = Real.sqrt (r ^ 2) := (Real.sqrt_sq (le_of_lt hr)).symm
              _ ≤ Real.sqrt (vecSqNorm y) := Real.sqrt_le_sqrt hy
          have hKnorm : Real.sqrt (hsNormSq (newtonQuadKernel y)) =
              Real.sqrt 6 / (4 * Real.pi * (Real.sqrt (vecSqNorm y)) ^ 3) :=
            (dyadic_annulus_tidal_screening_and_neighbor_shell_dominance.1.1 y hypos).2.2.2.2.1
          have hcs : |hsInner U (newtonQuadKernel y)| ≤
              Real.sqrt (hsNormSq (newtonQuadKernel y)) := by
            have h1 := hsInner_sq_le U (newtonQuadKernel y)
            rw [hU_norm', one_mul] at h1
            have hrhs_nn : 0 ≤ Real.sqrt (hsNormSq (newtonQuadKernel y)) := Real.sqrt_nonneg _
            have hrhs_sq : (Real.sqrt (hsNormSq (newtonQuadKernel y))) ^ 2 =
                hsNormSq (newtonQuadKernel y) := Real.sq_sqrt (hsNormSq_nonneg _)
            rw [abs_le]; constructor <;> nlinarith
          have h2Q_le : |2 * invQ (A_field y)| ≤ hsNormSq (A_field y) := (thm97_part_a (A_field y)).2.2.2.2.1
          have hK_le : Real.sqrt (hsNormSq (newtonQuadKernel y)) ≤
              Real.sqrt 6 / (4 * Real.pi * r ^ 3) := by
            rw [hKnorm]
            refine div_le_div_of_nonneg_left (Real.sqrt_nonneg 6) (by positivity) ?_
            exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (le_of_lt hr) hsqy 3) (by positivity)
          have hpull : hsInner U (-(2 * invQ (A_field y)) • newtonQuadKernel y) =
              -(2 * invQ (A_field y)) * hsInner U (newtonQuadKernel y) := by
            simp only [hsInner, Matrix.mul_smul, Matrix.trace_smul, smul_eq_mul]
          rw [hpull]
          calc -(2 * invQ (A_field y)) * hsInner U (newtonQuadKernel y)
              ≤ |-(2 * invQ (A_field y)) * hsInner U (newtonQuadKernel y)| := le_abs_self _
            _ = |2 * invQ (A_field y)| * |hsInner U (newtonQuadKernel y)| := by
                rw [abs_mul, abs_neg]
            _ ≤ hsNormSq (A_field y) * (Real.sqrt 6 / (4 * Real.pi * r ^ 3)) :=
                mul_le_mul h2Q_le (le_trans hcs hK_le) (abs_nonneg _) (hsNormSq_nonneg _)
            _ = (Real.sqrt 6 / (4 * Real.pi * r ^ 3)) * hsNormSq (A_field y) := by ring)
      rw [annularScalarInt3D_const_mul] at hmono
      calc Real.sqrt (hsNormSq M) = nM := rfl
        _ = hsInner U M := hUM.symm
        _ ≤ (Real.sqrt 6 / (4 * Real.pi * r ^ 3)) * D_A0 := by rw [hUM_int]; exact hmono
  · intro r K T D hr hK Rk E_inst hDnn hTbd
    have htri : Real.sqrt (hsNormSq (∑ k ∈ Finset.range K, T k)) ≤
        ∑ k ∈ Finset.range K, Real.sqrt (hsNormSq (T k)) :=
      (dyadic_annulus_tidal_screening_and_neighbor_shell_dominance.2.1.2.2 r K T hr hK).1
    have hgeom := dyadic_annulus_tidal_screening_and_neighbor_shell_dominance.2.1.2.1 K hK
    have hraw_sum : Real.sqrt (hsNormSq (∑ k ∈ Finset.range K, T k)) ≤
        (Real.sqrt 6 / (4 * Real.pi * r ^ 3)) * ∑ k ∈ Finset.range K, (1 / 8 : ℝ) ^ k * D k := by
      rw [Finset.mul_sum]
      refine le_trans htri (Finset.sum_le_sum fun k hk => ?_)
      rw [Finset.mem_range] at hk
      have h1 := hTbd k hk
      have hrk : ((2 : ℝ) ^ k * r) ^ 3 = (8 : ℝ) ^ k * r ^ 3 := by
        rw [mul_pow, ← pow_mul, mul_comm k 3, pow_mul]; norm_num
      have hterm : (Real.sqrt 6 / (4 * Real.pi * ((2 : ℝ) ^ k * r) ^ 3)) * D k =
          (Real.sqrt 6 / (4 * Real.pi * r ^ 3)) * ((1 / 8 : ℝ) ^ k * D k) := by
        rw [hrk, one_div, inv_pow]
        have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
        have hrne : r ≠ 0 := ne_of_gt hr
        have h8 : ((8 : ℝ) ^ k) ≠ 0 := by positivity
        field_simp [hpi, hrne, h8]
      linarith
    have hsc_sum : Real.sqrt (hsNormSq (∑ k ∈ Finset.range K, T k)) ≤
        (Real.sqrt 6 / (4 * Real.pi * r ^ 2)) *
          ∑ k ∈ Finset.range K, (1 / 4 : ℝ) ^ k * (D k / ((2 : ℝ) ^ k * r)) := by
      rw [Finset.mul_sum]
      refine le_trans htri (Finset.sum_le_sum fun k hk => ?_)
      rw [Finset.mem_range] at hk
      have h1 := hTbd k hk
      have hterm : (Real.sqrt 6 / (4 * Real.pi * ((2 : ℝ) ^ k * r) ^ 3)) * D k =
          (Real.sqrt 6 / (4 * Real.pi * r ^ 2)) *
            ((1 / 4 : ℝ) ^ k * (D k / ((2 : ℝ) ^ k * r))) := by
        have h4 : ((4 : ℝ) ^ k) = ((2 : ℝ) ^ k) ^ 2 := by
          rw [← pow_mul, mul_comm k 2, pow_mul]; norm_num
        rw [one_div, inv_pow, h4]
        have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
        have hrne : r ≠ 0 := ne_of_gt hr
        have h2k : ((2 : ℝ) ^ k) ≠ 0 := by positivity
        field_simp [hpi, hrne, h2k]
      linarith
    refine ⟨hraw_sum, ?_, hsc_sum, ?_⟩
    · intro D_max hDm hDle
      have hS8_lt : ∑ k ∈ Finset.range K, (1 / 8 : ℝ) ^ k < 8 / 7 := hgeom.2.2.2.2.1
      have hS8_sh : (7 / 8 : ℝ) < 1 / (∑ k ∈ Finset.range K, (1 / 8 : ℝ) ^ k) := hgeom.2.2.2.2.2.1
      have hle1 : ∑ k ∈ Finset.range K, (1 / 8 : ℝ) ^ k * D k ≤
          (∑ k ∈ Finset.range K, (1 / 8 : ℝ) ^ k) * D_max := by
        rw [Finset.sum_mul]
        exact Finset.sum_le_sum fun k hk =>
          mul_le_mul_of_nonneg_left (hDle k (Finset.mem_range.mp hk)) (by positivity)
      have hlt2 : (∑ k ∈ Finset.range K, (1 / 8 : ℝ) ^ k) * D_max < (8 / 7 : ℝ) * D_max :=
        mul_lt_mul_of_pos_right hS8_lt hDm
      refine ⟨?_, hS8_sh⟩
      calc Real.sqrt (hsNormSq (∑ k ∈ Finset.range K, T k))
          ≤ (Real.sqrt 6 / (4 * Real.pi * r ^ 3)) * ((∑ k ∈ Finset.range K, (1 / 8 : ℝ) ^ k) * D_max) :=
            le_trans hraw_sum (mul_le_mul_of_nonneg_left hle1 (by positivity))
        _ < (Real.sqrt 6 / (4 * Real.pi * r ^ 3)) * ((8 / 7 : ℝ) * D_max) :=
            mul_lt_mul_of_pos_left hlt2 (by positivity)
        _ = (2 * Real.sqrt 6 / (7 * Real.pi * r ^ 3)) * D_max := by ring
    · intro E_max hEm hEle
      have hS4_lt : ∑ k ∈ Finset.range K, (1 / 4 : ℝ) ^ k < 4 / 3 := hgeom.2.1
      have hS4_sh : (3 / 4 : ℝ) < 1 / (∑ k ∈ Finset.range K, (1 / 4 : ℝ) ^ k) := hgeom.2.2.1
      have hle1 : ∑ k ∈ Finset.range K, (1 / 4 : ℝ) ^ k * (D k / ((2 : ℝ) ^ k * r)) ≤
          (∑ k ∈ Finset.range K, (1 / 4 : ℝ) ^ k) * E_max := by
        rw [Finset.sum_mul]
        exact Finset.sum_le_sum fun k hk =>
          mul_le_mul_of_nonneg_left (hEle k (Finset.mem_range.mp hk)) (by positivity)
      have hlt2 : (∑ k ∈ Finset.range K, (1 / 4 : ℝ) ^ k) * E_max < (4 / 3 : ℝ) * E_max :=
        mul_lt_mul_of_pos_right hS4_lt hEm
      refine ⟨?_, hS4_sh⟩
      calc Real.sqrt (hsNormSq (∑ k ∈ Finset.range K, T k))
          ≤ (Real.sqrt 6 / (4 * Real.pi * r ^ 2)) * ((∑ k ∈ Finset.range K, (1 / 4 : ℝ) ^ k) * E_max) :=
            le_trans hsc_sum (mul_le_mul_of_nonneg_left hle1 (by positivity))
        _ < (Real.sqrt 6 / (4 * Real.pi * r ^ 2)) * ((4 / 3 : ℝ) * E_max) :=
            mul_lt_mul_of_pos_left hlt2 (by positivity)
        _ = (Real.sqrt 6 / (3 * Real.pi * r ^ 2)) * E_max := by ring

private lemma m36_hasDerivAt_invQ {A : ℝ → Mat3} {dA : Mat3} {t : ℝ}
    (hA : ∀ i j : Fin 3, HasDerivAt (fun τ => A τ i j) (dA i j) t) :
    HasDerivAt (fun τ => invQ (A τ)) (-(A t * dA).trace) t := by
  have hterm : ∀ i j : Fin 3,
      HasDerivAt (fun τ => A τ i j * A τ j i) (dA i j * A t j i + A t i j * dA j i) t :=
    fun i j => (hA i j).mul (hA j i)
  have hsum : HasDerivAt
      (fun τ => ∑ i : Fin 3, ∑ j : Fin 3, A τ i j * A τ j i)
      (∑ i : Fin 3, ∑ j : Fin 3, (dA i j * A t j i + A t i j * dA j i)) t :=
    HasDerivAt.fun_sum fun i _ => HasDerivAt.fun_sum fun j _ => hterm i j
  have hq := hsum.const_mul (-(1 / 2 : ℝ))
  refine (hq.congr_of_eventuallyEq (Filter.Eventually.of_forall fun τ => by
    simp only [invQ, Matrix.trace, Matrix.diag, Matrix.mul_apply])).congr_deriv ?_
  simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three]
  ring

private lemma thm97_part_c :
    (∀ (S : Mat3) (ω : Vec3), Sᵀ = S → S.trace = 0 →
      let A := S + skewOfOmega ω
      invR A = -(1 / 3 : ℝ) * invS3 S - (1 / 4 : ℝ) * invI1 S ω ∧
      -6 * invR A = 2 * invS3 S + (3 / 2 : ℝ) * invI1 S ω) ∧
    (∀ (A : ℝ → Mat3) (Pi_loc0 Pi_harm0 V_visc : Mat3) (t : ℝ),
      (A t).trace = 0 →
      Pi_loc0ᵀ = Pi_loc0 → Pi_loc0.trace = 0 →
      Pi_harm0ᵀ = Pi_harm0 → Pi_harm0.trace = 0 →
      let Pi := ((2 / 3 : ℝ) * invQ (A t)) • (1 : Mat3) + Pi_loc0 + Pi_harm0
      (∀ i j : Fin 3, HasDerivAt (fun τ => A τ i j) (-(A t * A t) i j - Pi i j + V_visc i j) t) →
      HasDerivAt (fun τ => invQ (A τ))
        (-3 * invR (A t) + hsInner (sym3 (A t)) (Pi_loc0 + Pi_harm0) - (A t * V_visc).trace) t ∧
      HasDerivAt (fun τ => 2 * invQ (A τ))
        (2 * invS3 (sym3 (A t)) + (3 / 2 : ℝ) * invI1 (sym3 (A t)) (vortVec (A t)) +
          2 * hsInner (sym3 (A t)) (Pi_loc0 + Pi_harm0) - 2 * (A t * V_visc).trace) t) ∧
    (∀ (A : Vec3 → Mat3) (dA_fn : Fin 3 → Vec3 → Mat3) (ddA : Fin 3 → Mat3) (x : Vec3),
      (∀ k i j : Fin 3,
        HasDerivAt (fun s : ℝ => A (x + s • stdAxis3 k) i j) (dA_fn k x i j) (0 : ℝ) ∧
        HasDerivAt (fun s : ℝ => dA_fn k (x + s • stdAxis3 k) i j) (ddA k i j) (0 : ℝ)) →
      let dA : Fin 3 → Mat3 := fun k => dA_fn k x
      let lapA : Mat3 := ∑ k : Fin 3, ddA k
      let lapQ : ℝ := ∑ k : Fin 3, -((dA k * dA k + A x * ddA k).trace)
      let gradSSq : ℝ := ∑ k : Fin 3, invS2 (sym3 (dA k))
      let gradOmegaSq : ℝ := ∑ k : Fin 3, invW2 (vortVec (dA k))
      (∀ k : Fin 3,
        HasDerivAt (fun s : ℝ => invQ (A (x + s • stdAxis3 k))) (-(A x * dA k).trace) (0 : ℝ) ∧
        HasDerivAt (fun s : ℝ => -(A (x + s • stdAxis3 k) * dA_fn k (x + s • stdAxis3 k)).trace)
          (-((dA k * dA k + A x * ddA k).trace)) (0 : ℝ)) ∧
      -(A x * lapA).trace = lapQ + gradSSq - (1 / 2 : ℝ) * gradOmegaSq) := by
  refine ⟨?_, ?_, ?_⟩
  · intro S ω hSsym hStr
    obtain ⟨h10, h20, h21⟩ := m36_mat3_sym_entries hSsym
    rw [m36_trace_expand] at hStr
    have hR : invR (S + skewOfOmega ω) = -(1 / 3 : ℝ) * invS3 S - (1 / 4 : ℝ) * invI1 S ω := by
      simp only [invR, invS3, invI1, quadForm, skewOfOmega, Matrix.trace, Matrix.diag,
        Matrix.mul_apply, Matrix.add_apply, Matrix.of_apply, Fin.sum_univ_three,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.tail_cons,
        Matrix.head_cons]
      rw [h10, h20, h21]
      linear_combination (1 / 4 : ℝ) * (ω 0 ^ 2 + ω 1 ^ 2 + ω 2 ^ 2) * hStr
    exact ⟨hR, by linarith⟩
  · intro A Pi_loc0 Pi_harm0 V_visc t hAtr hPlsym _ hPhsym _ Pi hA
    let dA : Mat3 := -(A t * A t) - Pi + V_visc
    have hA' : ∀ i j : Fin 3, HasDerivAt (fun τ => A τ i j) (dA i j) t := by
      intro i j
      simpa only [dA, Matrix.sub_apply, Matrix.add_apply, Matrix.neg_apply] using hA i j
    have hQ := m36_hasDerivAt_invQ hA'
    have htr_sym : ∀ P : Mat3, Pᵀ = P → (A t * P).trace = hsInner (sym3 (A t)) P := by
      intro P hPsym
      obtain ⟨p10, p20, p21⟩ := m36_mat3_sym_entries hPsym
      simp only [hsInner, sym3, PressureHessianVieillefosseAndSelfDecompression.symPart,
        Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.transpose_apply,
        Matrix.smul_apply, Matrix.add_apply, smul_eq_mul, Fin.sum_univ_three]
      rw [p10, p20, p21]; ring
    have hcalc : -(A t * dA).trace =
        -3 * invR (A t) + hsInner (sym3 (A t)) (Pi_loc0 + Pi_harm0) - (A t * V_visc).trace := by
      have h1 : A t * dA = -(A t * A t * A t) - A t * Pi + A t * V_visc := by
        dsimp only [dA]; noncomm_ring
      rw [h1, Matrix.trace_add, Matrix.trace_sub, Matrix.trace_neg]
      have h3 : (A t * A t * A t).trace = -3 * invR (A t) := by
        unfold invR; ring
      have hPsum : (Pi_loc0 + Pi_harm0)ᵀ = Pi_loc0 + Pi_harm0 := by
        rw [Matrix.transpose_add, hPlsym, hPhsym]
      have hAPi : (A t * Pi).trace = hsInner (sym3 (A t)) (Pi_loc0 + Pi_harm0) := by
        have hPi_split : A t * Pi = ((2 / 3 : ℝ) * invQ (A t)) • A t + A t * (Pi_loc0 + Pi_harm0) := by
          dsimp only [Pi]
          rw [add_assoc, Matrix.mul_add, Matrix.mul_smul, Matrix.mul_one]
        rw [hPi_split, Matrix.trace_add, Matrix.trace_smul, smul_eq_mul, hAtr, mul_zero, zero_add]
        exact htr_sym (Pi_loc0 + Pi_harm0) hPsum
      rw [h3, hAPi]; ring
    have hQ1 : HasDerivAt (fun τ => invQ (A τ))
        (-3 * invR (A t) + hsInner (sym3 (A t)) (Pi_loc0 + Pi_harm0) - (A t * V_visc).trace) t := by
      rwa [hcalc] at hQ
    have hSsym : (sym3 (A t))ᵀ = sym3 (A t) := by
      ext i j; fin_cases i <;> fin_cases j <;>
        simp [sym3, PressureHessianVieillefosseAndSelfDecompression.symPart] <;> ring
    have hStr : (sym3 (A t)).trace = 0 := by
      rw [m36_trace_expand] at hAtr ⊢
      simp only [sym3, PressureHessianVieillefosseAndSelfDecompression.symPart,
        Matrix.smul_apply, Matrix.add_apply, Matrix.transpose_apply, smul_eq_mul]
      linarith
    have hdecomp := (thm97_part_a (A t)).2.1
    have hR6 : -6 * invR (A t) =
        2 * invS3 (sym3 (A t)) + (3 / 2 : ℝ) * invI1 (sym3 (A t)) (vortVec (A t)) := by
      have hR := thm97_part_c_invR_aux (sym3 (A t)) (vortVec (A t)) hSsym hStr
      rw [← hdecomp] at hR
      linarith
    refine ⟨hQ1, ?_⟩
    refine (hQ1.const_mul 2).congr_deriv ?_
    linarith
  · intro A dA_fn ddA x hderiv
    let dA : Fin 3 → Mat3 := fun k => dA_fn k x
    have h1 : ∀ k : Fin 3,
        HasDerivAt (fun s : ℝ => invQ (A (x + s • stdAxis3 k))) (-(A x * dA k).trace) (0 : ℝ) ∧
        HasDerivAt (fun s : ℝ => -(A (x + s • stdAxis3 k) * dA_fn k (x + s • stdAxis3 k)).trace)
          (-((dA k * dA k + A x * ddA k).trace)) (0 : ℝ) := by
      intro k
      have hAk : ∀ i j : Fin 3, HasDerivAt (fun s : ℝ => A (x + s • stdAxis3 k) i j) (dA k i j) (0 : ℝ) :=
        fun i j => (hderiv k i j).1
      have hdAk : ∀ i j : Fin 3,
          HasDerivAt (fun s : ℝ => dA_fn k (x + s • stdAxis3 k) i j) (ddA k i j) (0 : ℝ) :=
        fun i j => (hderiv k i j).2
      have hQ0 : HasDerivAt (fun s : ℝ => invQ (A (x + s • stdAxis3 k))) (-(A x * dA k).trace) (0 : ℝ) := by
        have h := m36_hasDerivAt_invQ (A := fun s : ℝ => A (x + s • stdAxis3 k))
          (dA := dA k) (t := (0 : ℝ)) hAk
        simpa using h
      have hprod : HasDerivAt
          (fun s : ℝ => -(∑ i : Fin 3, ∑ j : Fin 3,
            A (x + s • stdAxis3 k) i j * dA_fn k (x + s • stdAxis3 k) j i))
          (-(∑ i : Fin 3, ∑ j : Fin 3,
            (dA k i j * dA k j i + A x i j * ddA k j i))) (0 : ℝ) := by
        have hs : HasDerivAt
            (fun s : ℝ => ∑ i : Fin 3, ∑ j : Fin 3,
              A (x + s • stdAxis3 k) i j * dA_fn k (x + s • stdAxis3 k) j i)
            (∑ i : Fin 3, ∑ j : Fin 3,
              (dA k i j * dA_fn k (x + (0 : ℝ) • stdAxis3 k) j i +
                A (x + (0 : ℝ) • stdAxis3 k) i j * ddA k j i)) (0 : ℝ) :=
          HasDerivAt.fun_sum fun i _ => HasDerivAt.fun_sum fun j _ =>
            (hAk i j).mul (hdAk j i)
        refine hs.neg.congr_deriv ?_
        simp [dA]
      refine ⟨hQ0, ?_⟩
      refine (hprod.congr_of_eventuallyEq (Filter.Eventually.of_forall fun s => by
        simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply])).congr_deriv ?_
      simp only [Matrix.trace, Matrix.diag, Matrix.add_apply, Matrix.mul_apply, Fin.sum_univ_three]
      ring
    refine ⟨h1, ?_⟩
    have hterm : ∀ k : Fin 3,
        -((dA k * dA k).trace) = (1 / 2 : ℝ) * invW2 (vortVec (dA k)) - invS2 (sym3 (dA k)) := by
      intro k
      have h2Q := (thm97_part_a (dA k)).2.2.2.1
      unfold invQ at h2Q
      linarith
    have hlap : -(A x * ∑ k : Fin 3, ddA k).trace = ∑ k : Fin 3, -(A x * ddA k).trace := by
      rw [Matrix.mul_sum, Matrix.trace_sum, Finset.sum_neg_distrib]
    rw [hlap]
    have hlapQ : (∑ k : Fin 3, -((dA k * dA k + A x * ddA k).trace)) =
        (∑ k : Fin 3, -(dA k * dA k).trace) + (∑ k : Fin 3, -(A x * ddA k).trace) := by
      rw [← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun k _ => ?_
      rw [Matrix.trace_add]; ring
    rw [hlapQ]
    simp_rw [hterm]
    rw [Finset.sum_sub_distrib, ← Finset.mul_sum]
    ring
where
  thm97_part_c_invR_aux (S : Mat3) (ω : Vec3) (hSsym : Sᵀ = S) (hStr : S.trace = 0) :
      invR (S + skewOfOmega ω) = -(1 / 3 : ℝ) * invS3 S - (1 / 4 : ℝ) * invI1 S ω := by
    obtain ⟨h10, h20, h21⟩ := m36_mat3_sym_entries hSsym
    rw [m36_trace_expand] at hStr
    simp only [invR, invS3, invI1, quadForm, skewOfOmega, Matrix.trace, Matrix.diag,
      Matrix.mul_apply, Matrix.add_apply, Matrix.of_apply, Fin.sum_univ_three,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.tail_cons,
      Matrix.head_cons]
    rw [h10, h20, h21]
    linear_combination (1 / 4 : ℝ) * (ω 0 ^ 2 + ω 1 ^ 2 + ω 2 ^ 2) * hStr

private lemma thm97_part_d :
    (∀ (R A Pi V : Mat3), Rᵀ * R = 1 →
      let A' := R * A * Rᵀ
      let Pi' := R * Pi * Rᵀ
      let V' := R * V * Rᵀ
      hsNormSq A' = hsNormSq A ∧
      invQ A' = invQ A ∧
      invR A' = invR A ∧
      hsInner (sym3 A') Pi' = hsInner (sym3 A) Pi ∧
      (A' * V').trace = (A * V).trace ∧
      invS2 (sym3 A') = invS2 (sym3 A) ∧
      invW2 (vortVec A') = invW2 (vortVec A)) ∧
    (pureRotGradMat.trace = 0 ∧ sym3 pureRotGradMat = 0 ∧
      hsNormSq pureRotGradMat = 2 ∧ 2 * invQ pureRotGradMat = 2 ∧
      2 * invQ pureRotGradMat = hsNormSq pureRotGradMat) ∧
    (pureStrainGradMat.trace = 0 ∧ vortVec pureStrainGradMat = 0 ∧
      hsNormSq pureStrainGradMat = 6 ∧ 2 * invQ pureStrainGradMat = -6 ∧
      2 * invQ pureStrainGradMat = -hsNormSq pureStrainGradMat) ∧
    (∀ (γ r : ℝ),
      (pureShearGradMat γ).trace = 0 ∧
      invS2 (sym3 (pureShearGradMat γ)) = γ ^ 2 / 2 ∧
      (1 / 2 : ℝ) * invW2 (vortVec (pureShearGradMat γ)) = γ ^ 2 / 2 ∧
      hsNormSq (pureShearGradMat γ) = γ ^ 2 ∧
      2 * invQ (pureShearGradMat γ) = 0 ∧
      annularTidalMatInt3D r (fun _ => pureShearGradMat γ) = 0) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro R A Pi V hR
    have hRRt : R * Rᵀ = 1 := m36_ortho_mul_transpose hR
    have hconj_mul : ∀ X Y : Mat3, (R * X * Rᵀ) * (R * Y * Rᵀ) = R * (X * Y) * Rᵀ := by
      intro X Y
      calc (R * X * Rᵀ) * (R * Y * Rᵀ)
          = R * X * (Rᵀ * R) * Y * Rᵀ := by simp only [Matrix.mul_assoc]
        _ = R * (X * Y) * Rᵀ := by rw [hR, Matrix.mul_one]; simp only [Matrix.mul_assoc]
    have hconj_tr : ∀ X : Mat3, (R * X * Rᵀ).trace = X.trace := by
      intro X
      rw [Matrix.trace_mul_cycle, hR, Matrix.one_mul]
    have hconj_trans : ∀ X : Mat3, (R * X * Rᵀ)ᵀ = R * Xᵀ * Rᵀ := by
      intro X; simp only [Matrix.transpose_mul, Matrix.transpose_transpose, Matrix.mul_assoc]
    have hsym_conj : sym3 (R * A * Rᵀ) = R * sym3 A * Rᵀ := by
      unfold sym3 PressureHessianVieillefosseAndSelfDecompression.symPart
      rw [hconj_trans, Matrix.mul_smul, Matrix.smul_mul, Matrix.mul_add, Matrix.add_mul]
    have hhs : hsNormSq (R * A * Rᵀ) = hsNormSq A := by
      simp only [hsNormSq, hsInner]
      rw [hconj_trans, hconj_mul, hconj_tr]
    have hQ : invQ (R * A * Rᵀ) = invQ A := by
      unfold invQ; rw [hconj_mul, hconj_tr]
    have hRinv : invR (R * A * Rᵀ) = invR A := by
      unfold invR; rw [hconj_mul, hconj_mul, hconj_tr]
    have hSPi : hsInner (sym3 (R * A * Rᵀ)) (R * Pi * Rᵀ) = hsInner (sym3 A) Pi := by
      unfold hsInner; rw [hsym_conj, hconj_trans, hconj_mul, hconj_tr]
    have hAV : ((R * A * Rᵀ) * (R * V * Rᵀ)).trace = (A * V).trace := by
      rw [hconj_mul, hconj_tr]
    have hS2 : invS2 (sym3 (R * A * Rᵀ)) = invS2 (sym3 A) := by
      unfold invS2; rw [hsym_conj, hconj_mul, hconj_tr]
    have hW2 : invW2 (vortVec (R * A * Rᵀ)) = invW2 (vortVec A) := by
      have ha1 := (thm97_part_a (R * A * Rᵀ)).2.2.1
      have ha2 := (thm97_part_a A).2.2.1
      linarith
    exact ⟨hhs, hQ, hRinv, hSPi, hAV, hS2, hW2⟩
  · refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · simp [pureRotGradMat]
    · ext i j; fin_cases i <;> fin_cases j <;>
        simp [sym3, PressureHessianVieillefosseAndSelfDecompression.symPart, pureRotGradMat]
    · simp [m36_hsNormSq_expand, pureRotGradMat]; norm_num
    · simp [invQ, pureRotGradMat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three]
      norm_num
    · simp [invQ, m36_hsNormSq_expand, pureRotGradMat, Matrix.trace, Matrix.diag,
        Matrix.mul_apply, Fin.sum_univ_three]
  · refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · simp [pureStrainGradMat, axisymTidalMat, Fin.sum_univ_three]; norm_num
    · ext i; fin_cases i <;> simp [vortVec, pureStrainGradMat, axisymTidalMat]
    · simp [m36_hsNormSq_expand, pureStrainGradMat, axisymTidalMat]; norm_num
    · simp [invQ, pureStrainGradMat, axisymTidalMat, Matrix.trace, Matrix.diag,
        Matrix.mul_apply, Fin.sum_univ_three]; norm_num
    · simp [invQ, m36_hsNormSq_expand, pureStrainGradMat, axisymTidalMat, Matrix.trace,
        Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three]; norm_num
  · intro γ r
    have h2Q : 2 * invQ (pureShearGradMat γ) = 0 := by
      simp [invQ, pureShearGradMat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three]
    refine ⟨?_, ?_, ?_, ?_, h2Q, ?_⟩
    · simp [pureShearGradMat]
    · simp [invS2, sym3, PressureHessianVieillefosseAndSelfDecompression.symPart,
        pureShearGradMat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three]; ring
    · simp [invW2, vecSqNorm, vortVec, pureShearGradMat, Fin.sum_univ_three]; ring
    · simp [m36_hsNormSq_expand, pureShearGradMat]
    · ext i j
      simp [annularTidalMatInt3D, annularScalarInt3D, h2Q]

/-- **Theorem 97 (`pointwise_q_dissipation_dominance_and_quadrupole_evolution_identity`).**
Zero-BC pointwise dominance `|2Q| ≤ ‖A‖_F²` with attainment/zero classification, true 3D
annular integral neighbor-shell tide bound & `8⁻ᵏ`/`4⁻ᵏ` dyadic tower screening, exact
basis-free chart-local `HasDerivAt` `Q`-evolution (`-(A * V_visc).trace`, free of the
skew-vorticity transpose sign trap) with spatial `HasDerivAt` viscous Laplacian identity,
and full `O(3)` invariance with pure-integer attainment and zero-tide balanced-shear witnesses. -/
theorem pointwise_q_dissipation_dominance_and_quadrupole_evolution_identity :
    -- Part 97(a): Pointwise zero-BC dominance identity & attainment/zero ↔ classification
    (∀ A : Mat3,
      let S := sym3 A
      let Ω := skew3 A
      let ω := vortVec A
      Ω = skewOfOmega ω ∧
      A = S + skewOfOmega ω ∧
      hsNormSq A = invS2 S + (1 / 2 : ℝ) * invW2 ω ∧
      2 * invQ A = (1 / 2 : ℝ) * invW2 ω - invS2 S ∧
      |2 * invQ A| ≤ hsNormSq A ∧
      (2 * invQ A = hsNormSq A ↔ S = 0) ∧
      (2 * invQ A = -hsNormSq A ↔ ω = 0) ∧
      (2 * invQ A = 0 ↔ invS2 S = (1 / 2 : ℝ) * invW2 ω)) ∧
    -- Part 97(b): 3D annular integral tide bound & dyadic tower dissipation sums (8⁻ᵏ & 4⁻ᵏ)
    ((∀ (r : ℝ) (A_field : Vec3 → Mat3), 0 < r → Continuous A_field →
        let T_A0 := annularTidalMatInt3D r A_field
        let D_A0 := annularScalarInt3D r (fun y => hsNormSq (A_field y))
        Real.sqrt (hsNormSq T_A0) ≤ (Real.sqrt 6 / (4 * Real.pi * r ^ 3)) * D_A0) ∧
      (∀ (r : ℝ) (K : ℕ) (T : ℕ → Mat3) (D : ℕ → ℝ),
        0 < r → 1 ≤ K →
        let Rk : ℕ → ℝ := fun k => (2 : ℝ) ^ k * r
        let E_inst : ℕ → ℝ := fun k => D k / Rk k
        (∀ k < K, 0 ≤ D k) →
        (∀ k < K, Real.sqrt (hsNormSq (T k)) ≤
          (Real.sqrt 6 / (4 * Real.pi * (Rk k) ^ 3)) * D k) →
        Real.sqrt (hsNormSq (∑ k ∈ Finset.range K, T k)) ≤
          (Real.sqrt 6 / (4 * Real.pi * r ^ 3)) * ∑ k ∈ Finset.range K, (1 / 8 : ℝ) ^ k * D k ∧
        (∀ D_max : ℝ, 0 < D_max → (∀ k < K, D k ≤ D_max) →
          Real.sqrt (hsNormSq (∑ k ∈ Finset.range K, T k)) <
            (2 * Real.sqrt 6 / (7 * Real.pi * r ^ 3)) * D_max ∧
          (7 / 8 : ℝ) < 1 / (∑ k ∈ Finset.range K, (1 / 8 : ℝ) ^ k)) ∧
        Real.sqrt (hsNormSq (∑ k ∈ Finset.range K, T k)) ≤
          (Real.sqrt 6 / (4 * Real.pi * r ^ 2)) * ∑ k ∈ Finset.range K, (1 / 4 : ℝ) ^ k * E_inst k ∧
        (∀ E_max : ℝ, 0 < E_max → (∀ k < K, E_inst k ≤ E_max) →
          Real.sqrt (hsNormSq (∑ k ∈ Finset.range K, T k)) <
            (Real.sqrt 6 / (3 * Real.pi * r ^ 2)) * E_max ∧
          (3 / 4 : ℝ) < 1 / (∑ k ∈ Finset.range K, (1 / 4 : ℝ) ^ k)))) ∧
    -- Part 97(c): Exact basis-free HasDerivAt Q-evolution & viscous Laplacian identity
    ((∀ (S : Mat3) (ω : Vec3), Sᵀ = S → S.trace = 0 →
        let A := S + skewOfOmega ω
        invR A = -(1 / 3 : ℝ) * invS3 S - (1 / 4 : ℝ) * invI1 S ω ∧
        -6 * invR A = 2 * invS3 S + (3 / 2 : ℝ) * invI1 S ω) ∧
      (∀ (A : ℝ → Mat3) (Pi_loc0 Pi_harm0 V_visc : Mat3) (t : ℝ),
        (A t).trace = 0 →
        Pi_loc0ᵀ = Pi_loc0 → Pi_loc0.trace = 0 →
        Pi_harm0ᵀ = Pi_harm0 → Pi_harm0.trace = 0 →
        let Pi := ((2 / 3 : ℝ) * invQ (A t)) • (1 : Mat3) + Pi_loc0 + Pi_harm0
        (∀ i j : Fin 3, HasDerivAt (fun τ => A τ i j) (-(A t * A t) i j - Pi i j + V_visc i j) t) →
        HasDerivAt (fun τ => invQ (A τ))
          (-3 * invR (A t) + hsInner (sym3 (A t)) (Pi_loc0 + Pi_harm0) - (A t * V_visc).trace) t ∧
        HasDerivAt (fun τ => 2 * invQ (A τ))
          (2 * invS3 (sym3 (A t)) + (3 / 2 : ℝ) * invI1 (sym3 (A t)) (vortVec (A t)) +
            2 * hsInner (sym3 (A t)) (Pi_loc0 + Pi_harm0) - 2 * (A t * V_visc).trace) t) ∧
      (∀ (A : Vec3 → Mat3) (dA_fn : Fin 3 → Vec3 → Mat3) (ddA : Fin 3 → Mat3) (x : Vec3),
        (∀ k i j : Fin 3,
          HasDerivAt (fun s : ℝ => A (x + s • stdAxis3 k) i j) (dA_fn k x i j) (0 : ℝ) ∧
          HasDerivAt (fun s : ℝ => dA_fn k (x + s • stdAxis3 k) i j) (ddA k i j) (0 : ℝ)) →
        let dA : Fin 3 → Mat3 := fun k => dA_fn k x
        let lapA : Mat3 := ∑ k : Fin 3, ddA k
        let lapQ : ℝ := ∑ k : Fin 3, -((dA k * dA k + A x * ddA k).trace)
        let gradSSq : ℝ := ∑ k : Fin 3, invS2 (sym3 (dA k))
        let gradOmegaSq : ℝ := ∑ k : Fin 3, invW2 (vortVec (dA k))
        (∀ k : Fin 3,
          HasDerivAt (fun s : ℝ => invQ (A (x + s • stdAxis3 k))) (-(A x * dA k).trace) (0 : ℝ) ∧
          HasDerivAt (fun s : ℝ => -(A (x + s • stdAxis3 k) * dA_fn k (x + s • stdAxis3 k)).trace)
            (-((dA k * dA k + A x * ddA k).trace)) (0 : ℝ)) ∧
        -(A x * lapA).trace = lapQ + gradSSq - (1 / 2 : ℝ) * gradOmegaSq)) ∧
    -- Part 97(d): Full O(3) invariance & pure-integer attainment / zero-tide shear witnesses
    ((∀ (R A Pi V : Mat3), Rᵀ * R = 1 →
        let A' := R * A * Rᵀ
        let Pi' := R * Pi * Rᵀ
        let V' := R * V * Rᵀ
        hsNormSq A' = hsNormSq A ∧
        invQ A' = invQ A ∧
        invR A' = invR A ∧
        hsInner (sym3 A') Pi' = hsInner (sym3 A) Pi ∧
        (A' * V').trace = (A * V).trace ∧
        invS2 (sym3 A') = invS2 (sym3 A) ∧
        invW2 (vortVec A') = invW2 (vortVec A)) ∧
      (pureRotGradMat.trace = 0 ∧ sym3 pureRotGradMat = 0 ∧
        hsNormSq pureRotGradMat = 2 ∧ 2 * invQ pureRotGradMat = 2 ∧
        2 * invQ pureRotGradMat = hsNormSq pureRotGradMat) ∧
      (pureStrainGradMat.trace = 0 ∧ vortVec pureStrainGradMat = 0 ∧
        hsNormSq pureStrainGradMat = 6 ∧ 2 * invQ pureStrainGradMat = -6 ∧
        2 * invQ pureStrainGradMat = -hsNormSq pureStrainGradMat) ∧
      (∀ (γ r : ℝ),
        (pureShearGradMat γ).trace = 0 ∧
        invS2 (sym3 (pureShearGradMat γ)) = γ ^ 2 / 2 ∧
        (1 / 2 : ℝ) * invW2 (vortVec (pureShearGradMat γ)) = γ ^ 2 / 2 ∧
        hsNormSq (pureShearGradMat γ) = γ ^ 2 ∧
        2 * invQ (pureShearGradMat γ) = 0 ∧
        annularTidalMatInt3D r (fun _ => pureShearGradMat γ) = 0)) :=
  ⟨thm97_part_a, thm97_part_b, thm97_part_c, thm97_part_d⟩

-- ============================================================================
-- Theorem 98: Annular Dissipation Floor & Two-Shell Energy Relay Ceiling
-- ============================================================================

private lemma dyadicCollapseTime_gap (T : ℝ) (n : ℕ) :
    T - dyadicCollapseTime T n = T * (1 / 4 : ℝ) ^ n := by
  unfold dyadicCollapseTime; ring

private lemma dyadicCollapseTime_step (T : ℝ) (n : ℕ) :
    T - dyadicCollapseTime T (n + 1) = (1 / 4 : ℝ) * (T - dyadicCollapseTime T n) := by
  rw [dyadicCollapseTime_gap, dyadicCollapseTime_gap, pow_succ]; ring

private lemma dyadicCollapseTime_lt_next {T : ℝ} (hT : 0 < T) (n : ℕ) :
    dyadicCollapseTime T n < dyadicCollapseTime T (n + 1) := by
  have h1 := dyadicCollapseTime_step T n
  have hpos : 0 < T - dyadicCollapseTime T n := by
    rw [dyadicCollapseTime_gap]; positivity
  linarith

private lemma dyadicCollapseTime_int_inv_sq {T : ℝ} (hT : 0 < T) (n : ℕ) :
    ∫ t in dyadicCollapseTime T n..dyadicCollapseTime T (n + 1), 1 / (T - t) ^ 2 =
      3 / (T - dyadicCollapseTime T n) := by
  set t0 := dyadicCollapseTime T n
  set t1 := dyadicCollapseTime T (n + 1)
  have ht01 : t0 ≤ t1 := le_of_lt (dyadicCollapseTime_lt_next hT n)
  have hT1_pos : 0 < T - t1 := by
    dsimp only [t1]; rw [dyadicCollapseTime_gap]; positivity
  have hT0_pos : 0 < T - t0 := by
    dsimp only [t0]; rw [dyadicCollapseTime_gap]; positivity
  have hmem_pos : ∀ t ∈ Set.uIcc t0 t1, 0 < T - t := by
    intro t ht
    rw [Set.uIcc_of_le ht01] at ht
    linarith [ht.2]
  have hderiv : ∀ t ∈ Set.uIcc t0 t1,
      HasDerivAt (fun τ : ℝ => (T - τ)⁻¹) (1 / (T - t) ^ 2) t := by
    intro t ht
    have hne : T - t ≠ 0 := ne_of_gt (hmem_pos t ht)
    have hsub : HasDerivAt (fun τ : ℝ => T - τ) (-1) t := by
      have h := (hasDerivAt_id t).neg.const_add T
      exact h.congr_of_eventuallyEq (Filter.Eventually.of_forall fun τ => by simp; ring)
    refine (hsub.inv hne).congr_deriv ?_
    field_simp [hne]
  have hcont : ContinuousOn (fun t : ℝ => 1 / (T - t) ^ 2) (Set.uIcc t0 t1) := by
    refine ContinuousOn.div continuousOn_const
      ((continuousOn_const.sub continuousOn_id).pow 2) fun t ht => ?_
    exact pow_ne_zero 2 (ne_of_gt (hmem_pos t ht))
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt hderiv hcont.intervalIntegrable
  rw [hftc]
  have hstep : T - t1 = (1 / 4 : ℝ) * (T - t0) := dyadicCollapseTime_step T n
  rw [hstep]
  have hne0 : T - t0 ≠ 0 := ne_of_gt hT0_pos
  field_simp [hne0]; ring

private lemma thm98_part_a :
    (∀ (T : ℝ) (n : ℕ), 0 < T →
      let t_n := dyadicCollapseTime T n
      let t_next := dyadicCollapseTime T (n + 1)
      T - t_next = (1 / 4 : ℝ) * (T - t_n) ∧
      (∫ t in t_n..t_next, 1 / (T - t) ^ 2) = 3 / (T - t_n)) ∧
    (∀ (T ν c₀ κ r_n : ℝ) (n : ℕ) (D_A0 : ℝ → ℝ) (T_A0 : ℝ → Mat3),
      0 < T → 0 < ν → 0 < c₀ → 0 < κ → 0 < r_n →
      let t_n := dyadicCollapseTime T n
      let t_next := dyadicCollapseTime T (n + 1)
      κ * ν * (T - t_n) ≤ r_n ^ 2 →
      Continuous D_A0 →
      (∀ t ∈ Set.Icc t_n t_next,
        c₀ / (T - t) ^ 2 ≤ Real.sqrt (hsNormSq (T_A0 t)) ∧
        Real.sqrt (hsNormSq (T_A0 t)) ≤ (Real.sqrt 6 / (4 * Real.pi * r_n ^ 3)) * D_A0 t) →
      let E_ann := r_n⁻¹ * ∫ t in t_n..t_next, D_A0 t
      annulusDissFloorA0 c₀ κ ν ≤ 2 * Real.sqrt 6 * Real.pi * c₀ * (r_n ^ 2 / (T - t_n)) ∧
      2 * Real.sqrt 6 * Real.pi * c₀ * (r_n ^ 2 / (T - t_n)) ≤ E_ann) ∧
    (∀ (T ν c₀ κ r_n E_tower : ℝ) (n K : ℕ) (D_k : ℕ → ℝ → ℝ) (T_k : ℕ → ℝ → Mat3),
      0 < T → 0 < ν → 0 < c₀ → 0 < κ → 0 < r_n → 1 ≤ K →
      let t_n := dyadicCollapseTime T n
      let t_next := dyadicCollapseTime T (n + 1)
      let Rk : ℕ → ℝ := fun k => (2 : ℝ) ^ k * r_n
      κ * ν * (T - t_n) ≤ r_n ^ 2 →
      (∀ k < K, Continuous (D_k k)) →
      (∀ t ∈ Set.Icc t_n t_next,
        c₀ / (T - t) ^ 2 ≤ Real.sqrt (hsNormSq (∑ k ∈ Finset.range K, T_k k t))) →
      (∀ k < K, ∀ t ∈ Set.Icc t_n t_next,
        Real.sqrt (hsNormSq (T_k k t)) ≤ (Real.sqrt 6 / (4 * Real.pi * (Rk k) ^ 3)) * D_k k t) →
      (∀ k < K, (Rk k)⁻¹ * (∫ t in t_n..t_next, D_k k t) ≤ E_tower) →
      annulusDissFloorTower c₀ κ ν = (3 / 4 : ℝ) * annulusDissFloorA0 c₀ κ ν ∧
      annulusDissFloorTower c₀ κ ν ≤ (3 * Real.sqrt 6 / 2) * Real.pi * c₀ * (r_n ^ 2 / (T - t_n)) ∧
      (3 * Real.sqrt 6 / 2) * Real.pi * c₀ * (r_n ^ 2 / (T - t_n)) < E_tower) ∧
    ((∀ κ ν : ℝ,
        annulusDissFloorA0 (2 * Real.sqrt 6) κ ν = 24 * Real.pi * κ * ν ∧
        annulusDissFloorTower (2 * Real.sqrt 6) κ ν = 18 * Real.pi * κ * ν ∧
        annulusDissFloorA0 (2 * Real.sqrt 6) 3 ν = 72 * Real.pi * ν ∧
        annulusDissFloorTower (2 * Real.sqrt 6) 3 ν = 54 * Real.pi * ν ∧
        annulusDissFloorA0 (2 * Real.sqrt 6) (3 / 4) ν = 18 * Real.pi * ν ∧
        annulusDissFloorTower (2 * Real.sqrt 6) (3 / 4) ν = (27 / 2 : ℝ) * Real.pi * ν) ∧
      (∀ (ν δ₀sq T : ℝ) (n : ℕ), 0 < ν → 0 < δ₀sq → 0 < T → 1 ≤ n →
        3 * ν * (T - dyadicCollapseTime T n) ≤
          harmOverrideVar ν δ₀sq T (dyadicCollapseTime T n) ∧
        (3 / 4 : ℝ) * ν * (T - dyadicCollapseTime T n) ≤
          harmOverrideVar ν δ₀sq T (dyadicCollapseTime T (n + 1)))) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro T n hT
    exact ⟨dyadicCollapseTime_step T n, dyadicCollapseTime_int_inv_sq hT n⟩
  · intro T ν c₀ κ r_n n D_A0 T_A0 hT hν hc₀ hκ hr t_n t_next hfloor hcontD hbd
    have ht_le : t_n ≤ t_next := le_of_lt (dyadicCollapseTime_lt_next hT n)
    have hTn_pos : 0 < T - t_n := by dsimp only [t_n]; rw [dyadicCollapseTime_gap]; positivity
    have hT1_pos : 0 < T - t_next := by dsimp only [t_next]; rw [dyadicCollapseTime_gap]; positivity
    have hpt : ∀ t ∈ Set.Icc t_n t_next,
        (4 * Real.pi * r_n ^ 3 * c₀ / Real.sqrt 6) * (1 / (T - t) ^ 2) ≤ D_A0 t := by
      intro t ht
      have h12 := le_trans (hbd t ht).1 (hbd t ht).2
      have hsq6_pos : 0 < Real.sqrt 6 := Real.sqrt_pos.mpr (by norm_num)
      have hden_pos : 0 < 4 * Real.pi * r_n ^ 3 := by positivity
      have hfac_pos : 0 < Real.sqrt 6 / (4 * Real.pi * r_n ^ 3) := div_pos hsq6_pos hden_pos
      have hmul := mul_le_mul_of_nonneg_left h12 (le_of_lt (inv_pos.mpr hfac_pos))
      have hne_s6 : Real.sqrt 6 ≠ 0 := ne_of_gt hsq6_pos
      have hne_den : 4 * Real.pi * r_n ^ 3 ≠ 0 := ne_of_gt hden_pos
      have hlhs : (Real.sqrt 6 / (4 * Real.pi * r_n ^ 3))⁻¹ * (c₀ / (T - t) ^ 2) =
          (4 * Real.pi * r_n ^ 3 * c₀ / Real.sqrt 6) * (1 / (T - t) ^ 2) := by
        field_simp [hne_s6, hne_den]
      have hrhs : (Real.sqrt 6 / (4 * Real.pi * r_n ^ 3))⁻¹ *
          ((Real.sqrt 6 / (4 * Real.pi * r_n ^ 3)) * D_A0 t) = D_A0 t := by
        field_simp [hne_s6, hne_den]
      linarith
    have hint_inv : IntervalIntegrable
        (fun t : ℝ => (4 * Real.pi * r_n ^ 3 * c₀ / Real.sqrt 6) * (1 / (T - t) ^ 2))
        volume t_n t_next := by
      refine ContinuousOn.intervalIntegrable ?_
      refine continuousOn_const.mul (ContinuousOn.div continuousOn_const
        ((continuousOn_const.sub continuousOn_id).pow 2) fun t ht => ?_)
      rw [Set.uIcc_of_le ht_le] at ht
      exact pow_ne_zero 2 (by linarith [ht.2])
    have hmono := intervalIntegral.integral_mono_on ht_le hint_inv
      (hcontD.intervalIntegrable t_n t_next) hpt
    rw [intervalIntegral.integral_const_mul, dyadicCollapseTime_int_inv_sq hT n] at hmono
    have hsq6_sq : Real.sqrt 6 ^ 2 = 6 := Real.sq_sqrt (by norm_num)
    have hsq6_ne : Real.sqrt 6 ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr (by norm_num))
    have hr_ne : r_n ≠ 0 := ne_of_gt hr
    have hTn_ne : T - t_n ≠ 0 := ne_of_gt hTn_pos
    have hdiv_r : 2 * Real.sqrt 6 * Real.pi * c₀ * (r_n ^ 2 / (T - t_n)) ≤
        r_n⁻¹ * ∫ t in t_n..t_next, D_A0 t := by
      have hm := mul_le_mul_of_nonneg_left hmono (inv_nonneg.mpr (le_of_lt hr))
      have heq : r_n⁻¹ * (4 * Real.pi * r_n ^ 3 * c₀ / Real.sqrt 6 * (3 / (T - t_n))) =
          2 * Real.sqrt 6 * Real.pi * c₀ * (r_n ^ 2 / (T - t_n)) := by
        field_simp [hsq6_ne, hr_ne, hTn_ne]
        nlinarith [hsq6_sq]
      linarith
    have hκ_le : κ * ν ≤ r_n ^ 2 / (T - t_n) := (le_div_iff₀ hTn_pos).mpr hfloor
    refine ⟨?_, hdiv_r⟩
    unfold annulusDissFloorA0
    have hpref : 0 ≤ 2 * Real.sqrt 6 * Real.pi * c₀ := by positivity
    calc 2 * Real.sqrt 6 * Real.pi * c₀ * κ * ν
        = (2 * Real.sqrt 6 * Real.pi * c₀) * (κ * ν) := by ring
      _ ≤ (2 * Real.sqrt 6 * Real.pi * c₀) * (r_n ^ 2 / (T - t_n)) :=
          mul_le_mul_of_nonneg_left hκ_le hpref
  · intro T ν c₀ κ r_n E_tower n K D_k T_k hT hν hc₀ hκ hr hK t_n t_next Rk hfloor hcontD hdem hTk hEt
    have ht_le : t_n ≤ t_next := le_of_lt (dyadicCollapseTime_lt_next hT n)
    have hTn_pos : 0 < T - t_n := by dsimp only [t_n]; rw [dyadicCollapseTime_gap]; positivity
    have hT1_pos : 0 < T - t_next := by dsimp only [t_next]; rw [dyadicCollapseTime_gap]; positivity
    have hpt : ∀ t ∈ Set.Icc t_n t_next,
        c₀ / (T - t) ^ 2 ≤ (Real.sqrt 6 / (4 * Real.pi * r_n ^ 2)) *
          ∑ k ∈ Finset.range K, (1 / 4 : ℝ) ^ k * ((Rk k)⁻¹ * D_k k t) := by
      intro t ht
      have htri : Real.sqrt (hsNormSq (∑ k ∈ Finset.range K, T_k k t)) ≤
          ∑ k ∈ Finset.range K, Real.sqrt (hsNormSq (T_k k t)) :=
        (dyadic_annulus_tidal_screening_and_neighbor_shell_dominance.2.1.2.2 r_n K (fun k => T_k k t) hr hK).1
      have hsum_le : ∑ k ∈ Finset.range K, Real.sqrt (hsNormSq (T_k k t)) ≤
          ∑ k ∈ Finset.range K,
            (Real.sqrt 6 / (4 * Real.pi * r_n ^ 2)) * ((1 / 4 : ℝ) ^ k * ((Rk k)⁻¹ * D_k k t)) := by
        refine Finset.sum_le_sum fun k hk => ?_
        have h1 := hTk k (Finset.mem_range.mp hk) t ht
        have heq : (Real.sqrt 6 / (4 * Real.pi * (Rk k) ^ 3)) * D_k k t =
            (Real.sqrt 6 / (4 * Real.pi * r_n ^ 2)) * ((1 / 4 : ℝ) ^ k * ((Rk k)⁻¹ * D_k k t)) := by
          dsimp only [Rk]
          have h4 : (4 : ℝ) ^ k = ((2 : ℝ) ^ k) ^ 2 := by
            rw [← pow_mul, mul_comm k 2, pow_mul]; norm_num
          rw [one_div, inv_pow, h4]
          have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
          have hrne : r_n ≠ 0 := ne_of_gt hr
          have h2k : ((2 : ℝ) ^ k) ≠ 0 := by positivity
          field_simp [hpi, hrne, h2k]
        linarith
      rw [← Finset.mul_sum] at hsum_le
      exact le_trans (hdem t ht) (le_trans htri hsum_le)
    have hint_lhs : IntervalIntegrable (fun t : ℝ => c₀ / (T - t) ^ 2) volume t_n t_next := by
      refine ContinuousOn.intervalIntegrable ?_
      refine ContinuousOn.div continuousOn_const
        ((continuousOn_const.sub continuousOn_id).pow 2) fun t ht => ?_
      rw [Set.uIcc_of_le ht_le] at ht
      exact pow_ne_zero 2 (by linarith [ht.2])
    have hint_rhs : IntervalIntegrable
        (fun t : ℝ => (Real.sqrt 6 / (4 * Real.pi * r_n ^ 2)) *
          ∑ k ∈ Finset.range K, (1 / 4 : ℝ) ^ k * ((Rk k)⁻¹ * D_k k t))
        volume t_n t_next := by
      refine Continuous.intervalIntegrable ?_ _ _
      refine continuous_const.mul (continuous_finsetSum _ fun k hk => ?_)
      exact continuous_const.mul (continuous_const.mul (hcontD k (Finset.mem_range.mp hk)))
    have hmono := intervalIntegral.integral_mono_on ht_le hint_lhs hint_rhs hpt
    have hlhs_eq : (∫ t in t_n..t_next, c₀ / (T - t) ^ 2) = 3 * c₀ / (T - t_n) := by
      have hrw : (fun t : ℝ => c₀ / (T - t) ^ 2) = fun t => c₀ * (1 / (T - t) ^ 2) := by
        funext t; ring
      rw [hrw, intervalIntegral.integral_const_mul, dyadicCollapseTime_int_inv_sq hT n]; ring
    have hrhs_eq : (∫ t in t_n..t_next,
        (Real.sqrt 6 / (4 * Real.pi * r_n ^ 2)) *
          ∑ k ∈ Finset.range K, (1 / 4 : ℝ) ^ k * ((Rk k)⁻¹ * D_k k t)) =
        (Real.sqrt 6 / (4 * Real.pi * r_n ^ 2)) *
          ∑ k ∈ Finset.range K, (1 / 4 : ℝ) ^ k * ((Rk k)⁻¹ * ∫ t in t_n..t_next, D_k k t) := by
      rw [intervalIntegral.integral_const_mul]
      congr 1
      rw [intervalIntegral.integral_finsetSum]
      · refine Finset.sum_congr rfl fun k _ => ?_
        rw [intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul]
      · intro k hk
        exact (continuous_const.mul (continuous_const.mul
          (hcontD k (Finset.mem_range.mp hk)))).intervalIntegrable _ _
    rw [hlhs_eq, hrhs_eq] at hmono
    have hsum_Et : ∑ k ∈ Finset.range K, (1 / 4 : ℝ) ^ k * ((Rk k)⁻¹ * ∫ t in t_n..t_next, D_k k t) ≤
        (∑ k ∈ Finset.range K, (1 / 4 : ℝ) ^ k) * E_tower := by
      rw [Finset.sum_mul]
      exact Finset.sum_le_sum fun k hk =>
        mul_le_mul_of_nonneg_left (hEt k (Finset.mem_range.mp hk)) (by positivity)
    have hS4_pos : 0 < ∑ k ∈ Finset.range K, (1 / 4 : ℝ) ^ k := by
      have h0 : (0 : ℕ) ∈ Finset.range K := Finset.mem_range.mpr (by omega)
      have hge : (1 / 4 : ℝ) ^ 0 ≤ ∑ k ∈ Finset.range K, (1 / 4 : ℝ) ^ k :=
        Finset.single_le_sum (fun k _ => by positivity) h0
      linarith
    have hS4_lt : ∑ k ∈ Finset.range K, (1 / 4 : ℝ) ^ k < 4 / 3 :=
      (dyadic_annulus_tidal_screening_and_neighbor_shell_dominance.2.1.2.1 K hK).2.1
    have hbound1 : 3 * c₀ / (T - t_n) ≤
        (Real.sqrt 6 / (4 * Real.pi * r_n ^ 2)) * ((∑ k ∈ Finset.range K, (1 / 4 : ℝ) ^ k) * E_tower) :=
      le_trans hmono (mul_le_mul_of_nonneg_left hsum_Et (by positivity))
    have hEt_pos : 0 < E_tower := by
      by_contra hle
      push Not at hle
      have h1 : (Real.sqrt 6 / (4 * Real.pi * r_n ^ 2)) *
          ((∑ k ∈ Finset.range K, (1 / 4 : ℝ) ^ k) * E_tower) ≤ 0 := by
        have hp : 0 ≤ (Real.sqrt 6 / (4 * Real.pi * r_n ^ 2)) *
            (∑ k ∈ Finset.range K, (1 / 4 : ℝ) ^ k) := by positivity
        nlinarith
      have hpos_l : 0 < 3 * c₀ / (T - t_n) := by positivity
      linarith
    have hstrict : 3 * c₀ / (T - t_n) < (Real.sqrt 6 / (3 * Real.pi * r_n ^ 2)) * E_tower := by
      calc 3 * c₀ / (T - t_n)
          ≤ (Real.sqrt 6 / (4 * Real.pi * r_n ^ 2)) *
              ((∑ k ∈ Finset.range K, (1 / 4 : ℝ) ^ k) * E_tower) := hbound1
        _ < (Real.sqrt 6 / (4 * Real.pi * r_n ^ 2)) * ((4 / 3 : ℝ) * E_tower) :=
            mul_lt_mul_of_pos_left (mul_lt_mul_of_pos_right hS4_lt hEt_pos) (by positivity)
        _ = (Real.sqrt 6 / (3 * Real.pi * r_n ^ 2)) * E_tower := by ring
    have hsq6_pos : 0 < Real.sqrt 6 := Real.sqrt_pos.mpr (by norm_num)
    have hsq6_sq : Real.sqrt 6 ^ 2 = 6 := Real.sq_sqrt (by norm_num)
    have hsq6_ne : Real.sqrt 6 ≠ 0 := ne_of_gt hsq6_pos
    have hpi_ne : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
    have hr_ne : r_n ≠ 0 := ne_of_gt hr
    have hTn_ne : T - t_n ≠ 0 := ne_of_gt hTn_pos
    have hEt_gt : (3 * Real.sqrt 6 / 2) * Real.pi * c₀ * (r_n ^ 2 / (T - t_n)) < E_tower := by
      have hm := mul_lt_mul_of_pos_left hstrict
        (by positivity : 0 < 3 * Real.pi * r_n ^ 2 / Real.sqrt 6)
      have hlhs' : (3 * Real.pi * r_n ^ 2 / Real.sqrt 6) * (3 * c₀ / (T - t_n)) =
          (3 * Real.sqrt 6 / 2) * Real.pi * c₀ * (r_n ^ 2 / (T - t_n)) := by
        field_simp [hsq6_ne, hTn_ne]; nlinarith [hsq6_sq]
      have hrhs' : (3 * Real.pi * r_n ^ 2 / Real.sqrt 6) *
          ((Real.sqrt 6 / (3 * Real.pi * r_n ^ 2)) * E_tower) = E_tower := by
        field_simp [hsq6_ne, hpi_ne, hr_ne]
      linarith
    have hκ_le : κ * ν ≤ r_n ^ 2 / (T - t_n) := (le_div_iff₀ hTn_pos).mpr hfloor
    refine ⟨by unfold annulusDissFloorTower annulusDissFloorA0; ring, ?_, hEt_gt⟩
    unfold annulusDissFloorTower
    have hpref : 0 ≤ (3 * Real.sqrt 6 / 2) * Real.pi * c₀ := by positivity
    calc (3 * Real.sqrt 6 / 2) * Real.pi * c₀ * κ * ν
        = ((3 * Real.sqrt 6 / 2) * Real.pi * c₀) * (κ * ν) := by ring
      _ ≤ ((3 * Real.sqrt 6 / 2) * Real.pi * c₀) * (r_n ^ 2 / (T - t_n)) :=
          mul_le_mul_of_nonneg_left hκ_le hpref
  · refine ⟨?_, ?_⟩
    · intro κ ν
      have hsq6 : Real.sqrt 6 * Real.sqrt 6 = 6 := Real.mul_self_sqrt (by norm_num)
      refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
      · simp only [annulusDissFloorA0]
        calc 2 * Real.sqrt 6 * Real.pi * (2 * Real.sqrt 6) * κ * ν
            = 4 * (Real.sqrt 6 * Real.sqrt 6) * Real.pi * κ * ν := by ring
          _ = 24 * Real.pi * κ * ν := by rw [hsq6]; ring
      · simp only [annulusDissFloorTower]
        calc 3 * Real.sqrt 6 / 2 * Real.pi * (2 * Real.sqrt 6) * κ * ν
            = 3 * (Real.sqrt 6 * Real.sqrt 6) * Real.pi * κ * ν := by ring
          _ = 18 * Real.pi * κ * ν := by rw [hsq6]; ring
      · simp only [annulusDissFloorA0]
        calc 2 * Real.sqrt 6 * Real.pi * (2 * Real.sqrt 6) * 3 * ν
            = 12 * (Real.sqrt 6 * Real.sqrt 6) * Real.pi * ν := by ring
          _ = 72 * Real.pi * ν := by rw [hsq6]; ring
      · simp only [annulusDissFloorTower]
        calc 3 * Real.sqrt 6 / 2 * Real.pi * (2 * Real.sqrt 6) * 3 * ν
            = 9 * (Real.sqrt 6 * Real.sqrt 6) * Real.pi * ν := by ring
          _ = 54 * Real.pi * ν := by rw [hsq6]; ring
      · simp only [annulusDissFloorA0]
        calc 2 * Real.sqrt 6 * Real.pi * (2 * Real.sqrt 6) * (3 / 4) * ν
            = 3 * (Real.sqrt 6 * Real.sqrt 6) * Real.pi * ν := by ring
          _ = 18 * Real.pi * ν := by rw [hsq6]; ring
      · simp only [annulusDissFloorTower]
        calc 3 * Real.sqrt 6 / 2 * Real.pi * (2 * Real.sqrt 6) * (3 / 4) * ν
            = (9 / 4 : ℝ) * (Real.sqrt 6 * Real.sqrt 6) * Real.pi * ν := by ring
          _ = 27 / 2 * Real.pi * ν := by rw [hsq6]; ring
    · intro ν δ₀sq T n hν hδ hT hn
      have h94 := tidal_collapse_ckn_flux_cost_and_multiscale_synchronization_barrier.2.2.1.2.2.1
        ν δ₀sq T hν hδ hT
      have h1 := h94.1 n hn
      have h2 := h94.1 (n + 1) (by omega)
      rw [dyadicCollapseTime_step T n] at h2
      exact ⟨h1, by linarith⟩

private lemma thm98_part_b :
    (∀ (r_n A_n A_next : ℝ), 0 < r_n → 0 < A_n →
      let r_next := r_n / 2
      let E_n := r_n * A_n
      let E_next := r_next * A_next
      let ρ_E := E_next / E_n
      A_next / A_n = 2 * ρ_E ∧ (A_n ≤ A_next ↔ (1 / 2 : ℝ) ≤ ρ_E)) ∧
    (∀ (ρ_max : ℝ) (A : ℕ → ℝ), 0 ≤ ρ_max → ρ_max < 1 / 2 →
      (∀ n : ℕ, 0 ≤ A n ∧ A (n + 1) ≤ (2 * ρ_max) * A n) →
      (∀ n : ℕ, A n ≤ (2 * ρ_max) ^ n * A 0) ∧
      Tendsto A atTop (nhds 0) ∧
      (∀ A_min : ℝ, 0 < A_min → A_min ≤ A 0 → 0 < ρ_max →
        ∀ n : ℕ, Real.log (A 0 / A_min) / Real.log (1 / (2 * ρ_max)) < (n : ℝ) →
          A n < A_min)) := by
  refine ⟨?_, ?_⟩
  · intro r_n A_n A_next hr hA
    have hrne : r_n ≠ 0 := ne_of_gt hr
    have hAne : A_n ≠ 0 := ne_of_gt hA
    have hrat : A_next / A_n = 2 * (r_n / 2 * A_next / (r_n * A_n)) := by
      field_simp [hrne, hAne]
    refine ⟨hrat, ?_⟩
    constructor
    · intro hle
      have h1 : 1 ≤ A_next / A_n := (one_le_div hA).mpr hle
      linarith
    · intro hge
      have h1 : 1 ≤ A_next / A_n := by linarith
      exact (one_le_div hA).mp h1
  · intro ρ_max A hρ0 hρhalf hA
    have hq0 : 0 ≤ 2 * ρ_max := by linarith
    have hq1 : 2 * ρ_max < 1 := by linarith
    have hbound : ∀ n : ℕ, A n ≤ (2 * ρ_max) ^ n * A 0 := by
      intro n
      induction n with
      | zero => simp
      | succ k ih =>
        calc A (k + 1) ≤ (2 * ρ_max) * A k := (hA k).2
          _ ≤ (2 * ρ_max) * ((2 * ρ_max) ^ k * A 0) := mul_le_mul_of_nonneg_left ih hq0
          _ = (2 * ρ_max) ^ (k + 1) * A 0 := by rw [pow_succ]; ring
    have htend : Tendsto A atTop (nhds 0) := by
      have hpow : Tendsto (fun n : ℕ => (2 * ρ_max) ^ n * A 0) atTop (nhds 0) := by
        simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one hq0 hq1).mul_const (A 0)
      exact squeeze_zero (fun n => (hA n).1) hbound hpow
    refine ⟨hbound, htend, ?_⟩
    intro A_min hAmin hAmin_le hρpos n hn
    have hq_pos : 0 < 2 * ρ_max := by linarith
    have hinv_gt : 1 < 1 / (2 * ρ_max) := (one_lt_div hq_pos).mpr hq1
    have hlog_pos : 0 < Real.log (1 / (2 * ρ_max)) := Real.log_pos hinv_gt
    have hmul : Real.log (A 0 / A_min) < (n : ℝ) * Real.log (1 / (2 * ρ_max)) :=
      (div_lt_iff₀ hlog_pos).mp hn
    have hlog_pow : (n : ℝ) * Real.log (1 / (2 * ρ_max)) =
        Real.log ((1 / (2 * ρ_max)) ^ n) := by
      rw [Real.log_pow]
    rw [hlog_pow] at hmul
    have hexp := Real.exp_lt_exp.mpr hmul
    rw [Real.exp_log (div_pos (lt_of_lt_of_le hAmin hAmin_le) hAmin),
      Real.exp_log (pow_pos (by positivity) n)] at hexp
    rw [one_div, inv_pow] at hexp
    have hlt : (2 * ρ_max) ^ n * A 0 < A_min := by
      have h1 := mul_lt_mul_of_pos_left hexp (mul_pos (pow_pos hq_pos n) hAmin)
      have hqne : (2 * ρ_max) ^ n ≠ 0 := ne_of_gt (pow_pos hq_pos n)
      have hAne : A_min ≠ 0 := ne_of_gt hAmin
      have hl : (2 * ρ_max) ^ n * A_min * (A 0 / A_min) = (2 * ρ_max) ^ n * A 0 := by
        field_simp [hAne]
      have hr : (2 * ρ_max) ^ n * A_min * ((2 * ρ_max) ^ n)⁻¹ = A_min := by
        field_simp [hqne]
      linarith
    exact lt_of_le_of_lt (hbound n) hlt

private lemma thm98_part_c :
    (∀ (r_n ν c_diss A_n A_next E_ann E_avail : ℝ),
      0 < r_n → 0 < ν → 0 < c_diss → 0 < A_n → 0 < E_avail →
      (1 / 2 : ℝ) * r_n * A_next + ν * r_n * E_ann ≤ E_avail →
      c_diss * ν ≤ E_ann →
      let η_gross := E_avail / (r_n * A_n)
      let ρ_E := ((1 / 2 : ℝ) * r_n * A_next) / (r_n * A_n)
      ((1 / 2 : ℝ) * A_next + c_diss * ν ^ 2) * r_n ≤ E_avail ∧
      ρ_E ≤ η_gross - c_diss * ν ^ 2 / A_n ∧
      A_next ≤ 2 * η_gross * A_n - 2 * c_diss * ν ^ 2 ∧
      (η_gross < 1 / 2 + c_diss * ν ^ 2 / A_n → A_next < A_n)) ∧
    (∀ (ν c_diss : ℝ) (A : ℕ → ℝ), 0 < ν → 0 < c_diss → 0 ≤ A 0 →
      (∀ n : ℕ, A (n + 1) ≤ A n - 2 * c_diss * ν ^ 2) →
      (∀ n : ℕ, A n ≤ A 0 - 2 * (n : ℝ) * c_diss * ν ^ 2) ∧
      A (Nat.floor (A 0 / (2 * c_diss * ν ^ 2)) + 1) < 0) ∧
    (∀ (ν c_diss η_gross : ℝ), 0 < ν → 0 < c_diss → (1 / 2 : ℝ) < η_gross →
      let q := 2 * η_gross
      let d := 2 * c_diss * ν ^ 2
      let A_crit := affineSurvivalCrit c_diss ν η_gross
      0 < A_crit ∧
      q * A_crit - d = A_crit ∧
      (∀ A : ℕ → ℝ, (∀ n : ℕ, A (n + 1) ≤ q * A n - d) → A 0 < A_crit →
        (∀ n : ℕ, A n ≤ A_crit - q ^ n * (A_crit - A 0)) ∧
        ∃ N : ℕ, A N < 0)) := by
  refine ⟨?_, ?_, ?_⟩
  · intro r_n ν c_diss A_n A_next E_ann E_avail hr hν hcd hA _ hbud hfloor
    have hrA_pos : 0 < r_n * A_n := mul_pos hr hA
    have hrne : r_n ≠ 0 := ne_of_gt hr
    have hAne : A_n ≠ 0 := ne_of_gt hA
    have h1 : ((1 / 2 : ℝ) * A_next + c_diss * ν ^ 2) * r_n ≤ E_avail := by
      have hsub : ν * r_n * (c_diss * ν) ≤ ν * r_n * E_ann :=
        mul_le_mul_of_nonneg_left hfloor (by positivity)
      linarith
    have h2 : (1 / 2 : ℝ) * r_n * A_next / (r_n * A_n) ≤
        E_avail / (r_n * A_n) - c_diss * ν ^ 2 / A_n := by
      have hdiv := div_le_div_of_nonneg_right h1 (le_of_lt hrA_pos)
      have heq : ((1 / 2 : ℝ) * A_next + c_diss * ν ^ 2) * r_n / (r_n * A_n) =
          (1 / 2 : ℝ) * r_n * A_next / (r_n * A_n) + c_diss * ν ^ 2 / A_n := by
        field_simp [hrne, hAne]
      linarith
    have h3 : A_next ≤ 2 * (E_avail / (r_n * A_n)) * A_n - 2 * c_diss * ν ^ 2 := by
      have hm := mul_le_mul_of_nonneg_left h2 (by positivity : 0 ≤ 2 * A_n)
      have hl : 2 * A_n * ((1 / 2 : ℝ) * r_n * A_next / (r_n * A_n)) = A_next := by
        field_simp [hrne, hAne]
      have hr' : 2 * A_n * (E_avail / (r_n * A_n) - c_diss * ν ^ 2 / A_n) =
          2 * (E_avail / (r_n * A_n)) * A_n - 2 * c_diss * ν ^ 2 := by
        field_simp [hrne, hAne]
      linarith
    refine ⟨h1, h2, h3, ?_⟩
    intro hlt
    have hm := mul_lt_mul_of_pos_left hlt (by positivity : 0 < 2 * A_n)
    have hr' : 2 * A_n * (1 / 2 + c_diss * ν ^ 2 / A_n) = A_n + 2 * c_diss * ν ^ 2 := by
      field_simp [hAne]
    linarith
  · intro ν c_diss A hν hcd _ hstep
    have hlin : ∀ n : ℕ, A n ≤ A 0 - 2 * (n : ℝ) * c_diss * ν ^ 2 := by
      intro n
      induction n with
      | zero => simp
      | succ k ih =>
        push_cast
        linarith [hstep k]
    refine ⟨hlin, ?_⟩
    set d : ℝ := 2 * c_diss * ν ^ 2
    have hd_pos : 0 < d := by dsimp only [d]; positivity
    have hfl : A 0 / d < (Nat.floor (A 0 / d) : ℝ) + 1 := Nat.lt_floor_add_one _
    have hm : A 0 < ((Nat.floor (A 0 / d) + 1 : ℕ) : ℝ) * d := by
      have := (div_lt_iff₀ hd_pos).mp hfl
      push_cast; linarith
    have hN := hlin (Nat.floor (A 0 / d) + 1)
    dsimp only [d] at hm
    linarith
  · intro ν c_diss η_gross hν hcd hη
    let q : ℝ := 2 * η_gross
    let d : ℝ := 2 * c_diss * ν ^ 2
    let A_crit : ℝ := affineSurvivalCrit c_diss ν η_gross
    have hq1 : 1 < q := by dsimp only [q]; linarith
    have hqm1 : 0 < q - 1 := by linarith
    have hd_pos : 0 < d := by dsimp only [d]; positivity
    have hAc_pos : 0 < A_crit := by
      dsimp only [A_crit, affineSurvivalCrit]
      exact div_pos hd_pos (by linarith)
    have hfp : q * A_crit - d = A_crit := by
      dsimp only [q, d, A_crit, affineSurvivalCrit]
      have hne : 2 * η_gross - 1 ≠ 0 := by linarith
      field_simp [hne]; ring
    refine ⟨hAc_pos, hfp, ?_⟩
    intro A hstep hA0
    have hbd : ∀ n : ℕ, A n ≤ A_crit - q ^ n * (A_crit - A 0) := by
      intro n
      induction n with
      | zero => simp
      | succ k ih =>
        have hq0 : 0 ≤ q := by linarith
        calc A (k + 1) ≤ q * A k - d := hstep k
          _ ≤ q * (A_crit - q ^ k * (A_crit - A 0)) - d := by
              linarith [mul_le_mul_of_nonneg_left ih hq0]
          _ = (q * A_crit - d) - q ^ (k + 1) * (A_crit - A 0) := by rw [pow_succ]; ring
          _ = A_crit - q ^ (k + 1) * (A_crit - A 0) := by rw [hfp]
    refine ⟨hbd, ?_⟩
    have hgap : 0 < A_crit - A 0 := by linarith
    have htend := tendsto_pow_atTop_atTop_of_one_lt hq1
    rw [Filter.tendsto_atTop_atTop] at htend
    obtain ⟨N, hN⟩ := htend (A_crit / (A_crit - A 0) + 1)
    have hqN : A_crit / (A_crit - A 0) < q ^ N := by linarith [hN N le_rfl]
    have hmul := (div_lt_iff₀ hgap).mp hqN
    exact ⟨N, by linarith [hbd N]⟩

private lemma thm98_part_d :
    (∀ (ν R₀ E_ann : ℝ), 0 < ν → 0 < R₀ → 0 < E_ann →
      let r : ℕ → ℝ := fun n => R₀ * (1 / 2 : ℝ) ^ n
      (∀ N : ℕ, ∑ n ∈ Finset.range N, ν * r n * E_ann =
          2 * ν * R₀ * E_ann * (1 - (1 / 2 : ℝ) ^ N) ∧
        ∑ n ∈ Finset.range N, ν * r n * E_ann < 2 * ν * R₀ * E_ann) ∧
      Tendsto (fun N : ℕ => ∑ n ∈ Finset.range N, ν * r n * E_ann) atTop
        (nhds (2 * ν * R₀ * E_ann)) ∧
      (∀ E₀ : ℝ, 0 < E₀ → ∃ R_small : ℝ, 0 < R_small ∧
        2 * ν * R_small * (72 * Real.pi * ν) < E₀)) ∧
    (∀ (ΔE : ℕ → ℝ) (δ₀ E_tot : ℝ), 0 < δ₀ → 0 ≤ E_tot →
      (∀ N : ℕ, ∑ n ∈ Finset.range N, ΔE n ≤ E_tot) →
      ∃ n : ℕ, n ≤ Nat.floor (E_tot / δ₀) ∧ ΔE n < δ₀) := by
  refine ⟨?_, ?_⟩
  · intro ν R₀ E_ann hν hR₀ hE
    have hsum : ∀ N : ℕ, ∑ n ∈ Finset.range N, ν * (R₀ * (1 / 2 : ℝ) ^ n) * E_ann =
        2 * ν * R₀ * E_ann * (1 - (1 / 2 : ℝ) ^ N) := by
      intro N
      have hrw : (∑ n ∈ Finset.range N, ν * (R₀ * (1 / 2 : ℝ) ^ n) * E_ann) =
          (ν * R₀ * E_ann) * ∑ n ∈ Finset.range N, (1 / 2 : ℝ) ^ n := by
        rw [Finset.mul_sum]
        exact Finset.sum_congr rfl fun n _ => by ring
      rw [hrw, geom_sum_eq (by norm_num : (1 / 2 : ℝ) ≠ 1)]
      ring
    refine ⟨fun N => ⟨hsum N, ?_⟩, ?_, ?_⟩
    · rw [hsum N]
      have hp : 0 < (1 / 2 : ℝ) ^ N := by positivity
      have hfac : 0 < 2 * ν * R₀ * E_ann := by positivity
      nlinarith
    · simp_rw [hsum]
      have h0 : Tendsto (fun N : ℕ => (1 / 2 : ℝ) ^ N) atTop (nhds 0) :=
        tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
      have h1 : Tendsto (fun N : ℕ => 2 * ν * R₀ * E_ann * (1 - (1 / 2 : ℝ) ^ N))
          atTop (nhds (2 * ν * R₀ * E_ann * (1 - 0))) :=
        tendsto_const_nhds.mul (tendsto_const_nhds.sub h0)
      simpa using h1
    · intro E₀ hE₀
      refine ⟨E₀ / (288 * Real.pi * ν ^ 2), by positivity, ?_⟩
      have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
      have hνne : ν ≠ 0 := ne_of_gt hν
      have heq : 2 * ν * (E₀ / (288 * Real.pi * ν ^ 2)) * (72 * Real.pi * ν) = E₀ / 2 := by
        field_simp [hpi, hνne]; ring
      linarith
  · intro ΔE δ₀ E_tot hδ _ hsum
    by_contra h
    push Not at h
    set M := Nat.floor (E_tot / δ₀)
    have hlb : ((M + 1 : ℕ) : ℝ) * δ₀ ≤ ∑ n ∈ Finset.range (M + 1), ΔE n := by
      calc ((M + 1 : ℕ) : ℝ) * δ₀
          = ∑ _n ∈ Finset.range (M + 1), δ₀ := by
            rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul]
        _ ≤ ∑ n ∈ Finset.range (M + 1), ΔE n :=
            Finset.sum_le_sum fun n hn => h n (Nat.lt_succ_iff.mp (Finset.mem_range.mp hn))
    have hfl : E_tot / δ₀ < (M : ℝ) + 1 := Nat.lt_floor_add_one _
    have hgt : E_tot < ((M + 1 : ℕ) : ℝ) * δ₀ := by
      have := (div_lt_iff₀ hδ).mp hfl
      push_cast; linarith
    linarith [hsum (M + 1)]

/-- **Theorem 98 (`annular_dissipation_floor_and_two_shell_energy_relay_ceiling`).**
Exact dyadic FTC epoch integral `3/(T - t_n)`, viscosity-quantized annular dissipation floor
for BOTH pure neighbor-shell `A₀` (`72πν` at `κ = 3`, `18πν` at `κ = 3/4`) and full dyadic
tower (`54πν` at `κ = 3`, `27πν/2` at `κ = 3/4`), physical-space two-shell energy relay
threshold (`ρ_E ≥ 1/2`), gross-influx + dissipation-tax affine phase transition (`A_crit`),
and global dissipation supercriticality honesty witness. -/
theorem annular_dissipation_floor_and_two_shell_energy_relay_ceiling :
    -- Part 98(a): Exact FTC & viscosity-quantized annular dissipation floor (A₀ & full tower)
    ((∀ (T : ℝ) (n : ℕ), 0 < T →
        let t_n := dyadicCollapseTime T n
        let t_next := dyadicCollapseTime T (n + 1)
        T - t_next = (1 / 4 : ℝ) * (T - t_n) ∧
        (∫ t in t_n..t_next, 1 / (T - t) ^ 2) = 3 / (T - t_n)) ∧
      (∀ (T ν c₀ κ r_n : ℝ) (n : ℕ) (D_A0 : ℝ → ℝ) (T_A0 : ℝ → Mat3),
        0 < T → 0 < ν → 0 < c₀ → 0 < κ → 0 < r_n →
        let t_n := dyadicCollapseTime T n
        let t_next := dyadicCollapseTime T (n + 1)
        κ * ν * (T - t_n) ≤ r_n ^ 2 →
        Continuous D_A0 →
        (∀ t ∈ Set.Icc t_n t_next,
          c₀ / (T - t) ^ 2 ≤ Real.sqrt (hsNormSq (T_A0 t)) ∧
          Real.sqrt (hsNormSq (T_A0 t)) ≤ (Real.sqrt 6 / (4 * Real.pi * r_n ^ 3)) * D_A0 t) →
        let E_ann := r_n⁻¹ * ∫ t in t_n..t_next, D_A0 t
        annulusDissFloorA0 c₀ κ ν ≤ 2 * Real.sqrt 6 * Real.pi * c₀ * (r_n ^ 2 / (T - t_n)) ∧
        2 * Real.sqrt 6 * Real.pi * c₀ * (r_n ^ 2 / (T - t_n)) ≤ E_ann) ∧
      (∀ (T ν c₀ κ r_n E_tower : ℝ) (n K : ℕ) (D_k : ℕ → ℝ → ℝ) (T_k : ℕ → ℝ → Mat3),
        0 < T → 0 < ν → 0 < c₀ → 0 < κ → 0 < r_n → 1 ≤ K →
        let t_n := dyadicCollapseTime T n
        let t_next := dyadicCollapseTime T (n + 1)
        let Rk : ℕ → ℝ := fun k => (2 : ℝ) ^ k * r_n
        κ * ν * (T - t_n) ≤ r_n ^ 2 →
        (∀ k < K, Continuous (D_k k)) →
        (∀ t ∈ Set.Icc t_n t_next,
          c₀ / (T - t) ^ 2 ≤ Real.sqrt (hsNormSq (∑ k ∈ Finset.range K, T_k k t))) →
        (∀ k < K, ∀ t ∈ Set.Icc t_n t_next,
          Real.sqrt (hsNormSq (T_k k t)) ≤ (Real.sqrt 6 / (4 * Real.pi * (Rk k) ^ 3)) * D_k k t) →
        (∀ k < K, (Rk k)⁻¹ * (∫ t in t_n..t_next, D_k k t) ≤ E_tower) →
        annulusDissFloorTower c₀ κ ν = (3 / 4 : ℝ) * annulusDissFloorA0 c₀ κ ν ∧
        annulusDissFloorTower c₀ κ ν ≤ (3 * Real.sqrt 6 / 2) * Real.pi * c₀ * (r_n ^ 2 / (T - t_n)) ∧
        (3 * Real.sqrt 6 / 2) * Real.pi * c₀ * (r_n ^ 2 / (T - t_n)) < E_tower) ∧
      ((∀ κ ν : ℝ,
          annulusDissFloorA0 (2 * Real.sqrt 6) κ ν = 24 * Real.pi * κ * ν ∧
          annulusDissFloorTower (2 * Real.sqrt 6) κ ν = 18 * Real.pi * κ * ν ∧
          annulusDissFloorA0 (2 * Real.sqrt 6) 3 ν = 72 * Real.pi * ν ∧
          annulusDissFloorTower (2 * Real.sqrt 6) 3 ν = 54 * Real.pi * ν ∧
          annulusDissFloorA0 (2 * Real.sqrt 6) (3 / 4) ν = 18 * Real.pi * ν ∧
          annulusDissFloorTower (2 * Real.sqrt 6) (3 / 4) ν = (27 / 2 : ℝ) * Real.pi * ν) ∧
        (∀ (ν δ₀sq T : ℝ) (n : ℕ), 0 < ν → 0 < δ₀sq → 0 < T → 1 ≤ n →
          3 * ν * (T - dyadicCollapseTime T n) ≤
            harmOverrideVar ν δ₀sq T (dyadicCollapseTime T n) ∧
          (3 / 4 : ℝ) * ν * (T - dyadicCollapseTime T n) ≤
            harmOverrideVar ν δ₀sq T (dyadicCollapseTime T (n + 1))))) ∧
    -- Part 98(b): Physical-space two-shell energy relay threshold (ρ_E ≥ 1/2) & geometric decay
    ((∀ (r_n A_n A_next : ℝ), 0 < r_n → 0 < A_n →
        let r_next := r_n / 2
        let E_n := r_n * A_n
        let E_next := r_next * A_next
        let ρ_E := E_next / E_n
        A_next / A_n = 2 * ρ_E ∧ (A_n ≤ A_next ↔ (1 / 2 : ℝ) ≤ ρ_E)) ∧
      (∀ (ρ_max : ℝ) (A : ℕ → ℝ), 0 ≤ ρ_max → ρ_max < 1 / 2 →
        (∀ n : ℕ, 0 ≤ A n ∧ A (n + 1) ≤ (2 * ρ_max) * A n) →
        (∀ n : ℕ, A n ≤ (2 * ρ_max) ^ n * A 0) ∧
        Tendsto A atTop (nhds 0) ∧
        (∀ A_min : ℝ, 0 < A_min → A_min ≤ A 0 → 0 < ρ_max →
          ∀ n : ℕ, Real.log (A 0 / A_min) / Real.log (1 / (2 * ρ_max)) < (n : ℝ) →
            A n < A_min))) ∧
    -- Part 98(c): Gross influx + irreversible dissipation tax & sharp affine phase transition
    ((∀ (r_n ν c_diss A_n A_next E_ann E_avail : ℝ),
        0 < r_n → 0 < ν → 0 < c_diss → 0 < A_n → 0 < E_avail →
        (1 / 2 : ℝ) * r_n * A_next + ν * r_n * E_ann ≤ E_avail →
        c_diss * ν ≤ E_ann →
        let η_gross := E_avail / (r_n * A_n)
        let ρ_E := ((1 / 2 : ℝ) * r_n * A_next) / (r_n * A_n)
        ((1 / 2 : ℝ) * A_next + c_diss * ν ^ 2) * r_n ≤ E_avail ∧
        ρ_E ≤ η_gross - c_diss * ν ^ 2 / A_n ∧
        A_next ≤ 2 * η_gross * A_n - 2 * c_diss * ν ^ 2 ∧
        (η_gross < 1 / 2 + c_diss * ν ^ 2 / A_n → A_next < A_n)) ∧
      (∀ (ν c_diss : ℝ) (A : ℕ → ℝ), 0 < ν → 0 < c_diss → 0 ≤ A 0 →
        (∀ n : ℕ, A (n + 1) ≤ A n - 2 * c_diss * ν ^ 2) →
        (∀ n : ℕ, A n ≤ A 0 - 2 * (n : ℝ) * c_diss * ν ^ 2) ∧
        A (Nat.floor (A 0 / (2 * c_diss * ν ^ 2)) + 1) < 0) ∧
      (∀ (ν c_diss η_gross : ℝ), 0 < ν → 0 < c_diss → (1 / 2 : ℝ) < η_gross →
        let q := 2 * η_gross
        let d := 2 * c_diss * ν ^ 2
        let A_crit := affineSurvivalCrit c_diss ν η_gross
        0 < A_crit ∧
        q * A_crit - d = A_crit ∧
        (∀ A : ℕ → ℝ, (∀ n : ℕ, A (n + 1) ≤ q * A n - d) → A 0 < A_crit →
          (∀ n : ℕ, A n ≤ A_crit - q ^ n * (A_crit - A 0)) ∧
          ∃ N : ℕ, A N < 0))) ∧
    -- Part 98(d): Global dissipation supercriticality honesty witness vs. non-summable arrest
    ((∀ (ν R₀ E_ann : ℝ), 0 < ν → 0 < R₀ → 0 < E_ann →
        let r : ℕ → ℝ := fun n => R₀ * (1 / 2 : ℝ) ^ n
        (∀ N : ℕ, ∑ n ∈ Finset.range N, ν * r n * E_ann =
            2 * ν * R₀ * E_ann * (1 - (1 / 2 : ℝ) ^ N) ∧
          ∑ n ∈ Finset.range N, ν * r n * E_ann < 2 * ν * R₀ * E_ann) ∧
        Tendsto (fun N : ℕ => ∑ n ∈ Finset.range N, ν * r n * E_ann) atTop
          (nhds (2 * ν * R₀ * E_ann)) ∧
        (∀ E₀ : ℝ, 0 < E₀ → ∃ R_small : ℝ, 0 < R_small ∧
          2 * ν * R_small * (72 * Real.pi * ν) < E₀)) ∧
      (∀ (ΔE : ℕ → ℝ) (δ₀ E_tot : ℝ), 0 < δ₀ → 0 ≤ E_tot →
        (∀ N : ℕ, ∑ n ∈ Finset.range N, ΔE n ≤ E_tot) →
        ∃ n : ℕ, n ≤ Nat.floor (E_tot / δ₀) ∧ ΔE n < δ₀)) :=
  ⟨thm98_part_a, thm98_part_b, thm98_part_c, thm98_part_d⟩

-- ============================================================================
-- Theorem 99: Tidal Magic-Angle Detuning & Two-Generation Handoff Dichotomy
-- ============================================================================

private lemma duhamelTubeVar_hasDerivAt (ν v₀ : ℝ) (lam_s Lam : ℝ → ℝ)
    (hLam : ∀ s : ℝ, HasDerivAt Lam (lam_s s) s) (t : ℝ) :
    HasDerivAt (duhamelTubeVar ν v₀ Lam) (4 * ν - lam_s t * duhamelTubeVar ν v₀ Lam t) t := by
  have hcont_Lam : Continuous Lam := continuous_iff_continuousAt.mpr fun s => (hLam s).continuousAt
  have hcont_exp : Continuous (fun s => Real.exp (Lam s)) := Real.continuous_exp.comp hcont_Lam
  have hint_deriv : HasDerivAt (fun τ => ∫ s in (0 : ℝ)..τ, Real.exp (Lam s)) (Real.exp (Lam t)) t :=
    intervalIntegral.integral_hasDerivAt_right (hcont_exp.intervalIntegrable 0 t)
      (hcont_exp.stronglyMeasurableAtFilter _ _) hcont_exp.continuousAt
  have hinner : HasDerivAt (fun τ => v₀ + 4 * ν * ∫ s in (0 : ℝ)..τ, Real.exp (Lam s))
      (4 * ν * Real.exp (Lam t)) t := by
    have h1 := (hint_deriv.const_mul (4 * ν)).const_add v₀
    refine h1.congr_deriv ?_; ring
  have hexp_neg : HasDerivAt (fun τ => Real.exp (-Lam τ)) (-lam_s t * Real.exp (-Lam t)) t := by
    have h1 := (Real.hasDerivAt_exp (-Lam t)).comp t (hLam t).neg
    refine h1.congr_deriv ?_; ring
  have hprod := hexp_neg.mul hinner
  refine hprod.congr_deriv ?_
  unfold duhamelTubeVar
  have hcancel : Real.exp (-Lam t) * Real.exp (Lam t) = 1 := by
    rw [← Real.exp_add, neg_add_cancel, Real.exp_zero]
  calc -lam_s t * Real.exp (-Lam t) * (v₀ + 4 * ν * ∫ s in (0 : ℝ)..t, Real.exp (Lam s)) +
        Real.exp (-Lam t) * (4 * ν * Real.exp (Lam t))
      = 4 * ν * (Real.exp (-Lam t) * Real.exp (Lam t)) -
        lam_s t * (Real.exp (-Lam t) * (v₀ + 4 * ν * ∫ s in (0 : ℝ)..t, Real.exp (Lam s))) := by ring
    _ = 4 * ν - lam_s t * (Real.exp (-Lam t) * (v₀ + 4 * ν * ∫ s in (0 : ℝ)..t, Real.exp (Lam s))) := by
        rw [hcancel, mul_one]

private lemma rotatingTideCumStrain_hasDerivAt (A ω₀ : ℝ) (hω : ω₀ ≠ 0) (s : ℝ) :
    HasDerivAt (rotatingTideCumStrain A ω₀) (A * Real.cos (ω₀ * s)) s := by
  have hsin := (Real.hasDerivAt_sin (ω₀ * s)).comp s
    (by simpa using (hasDerivAt_id s).const_mul ω₀)
  refine (hsin.const_mul (A / ω₀)).congr_deriv ?_
  field_simp [hω]

private lemma thm99_part_a :
    (∀ (a : ℝ) (e : Vec3), 0 < a → vecSqNorm e = 1 →
      let T := uniaxialTideMat a e
      let Pi_harm := -T
      Tᵀ = T ∧ T.trace = 0 ∧ hsNormSq T = 6 * a ^ 2 ∧ Real.sqrt (hsNormSq T) = Real.sqrt 6 * a ∧
      (∀ ω : Vec3, 0 < invW2 ω →
        let W₂ := invW2 ω
        let c := (vecDot ω e) ^ 2 / W₂
        let η_tidal := (-2 * quadForm ω Pi_harm) /
          (2 * Real.sqrt (2 / 3 : ℝ) * W₂ * Real.sqrt (hsNormSq T))
        0 ≤ c ∧ c ≤ 1 ∧
        -2 * quadForm ω Pi_harm = 2 * a * W₂ * (3 * c - 1) ∧
        η_tidal = legendreP2Sq c ∧
        -(1 / 2 : ℝ) ≤ η_tidal ∧ η_tidal ≤ 1 ∧
        (0 < η_tidal ↔ 1 / 3 < c) ∧
        (η_tidal = 0 ↔ c = 1 / 3) ∧
        (η_tidal < 0 ↔ c < 1 / 3) ∧
        HasDerivAt legendreP2Sq (3 / 2 : ℝ) c)) ∧
    ((Real.cos (Real.arccos (1 / Real.sqrt 3))) ^ 2 = 1 / 3 ∧
      legendreP2Sq (1 / 3 : ℝ) = 0 ∧
      (∫ μ in (0 : ℝ)..1, legendreP2Sq (μ ^ 2)) = 0 ∧
      (1 / 2 : ℝ) * (∫ μ in (-1 : ℝ)..1, legendreP2Sq (μ ^ 2)) = 0 ∧
      (∀ T : Mat3, Tᵀ = T → T.trace = 0 →
        (1 / (4 * Real.pi)) *
          ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
            quadForm ![Real.sqrt (1 - μ ^ 2) * Real.cos φ,
                       Real.sqrt (1 - μ ^ 2) * Real.sin φ, μ] T = 0) ∧
      1 - 1 / Real.sqrt 3 < 1 / 2 ∧
      (1 / 2 : ℝ) < 1 / Real.sqrt 3) := by
  refine ⟨?_, ?_⟩
  · intro a e ha he
    have he' : e 0 ^ 2 + e 1 ^ 2 + e 2 ^ 2 = 1 := by
      simpa [vecSqNorm, Fin.sum_univ_three] using he
    have hTsym : (uniaxialTideMat a e)ᵀ = uniaxialTideMat a e := by
      ext i j
      simp only [uniaxialTideMat, outerProd, Matrix.transpose_apply, Matrix.smul_apply,
        Matrix.sub_apply, Matrix.of_apply, Matrix.one_apply, eq_comm (a := i), smul_eq_mul]
      ring
    have hTtr : (uniaxialTideMat a e).trace = 0 := by
      simp only [m36_trace_expand, uniaxialTideMat, outerProd, Matrix.smul_apply,
        Matrix.sub_apply, Matrix.of_apply, Matrix.one_apply_eq, smul_eq_mul]
      linear_combination 3 * a * he'
    have hThs : hsNormSq (uniaxialTideMat a e) = 6 * a ^ 2 := by
      simp only [m36_hsNormSq_expand, uniaxialTideMat, outerProd, Matrix.smul_apply,
        Matrix.sub_apply, Matrix.of_apply, Matrix.one_apply_eq, Matrix.one_apply_ne,
        ne_eq, Fin.reduceEq, not_false_eq_true, smul_eq_mul]
      linear_combination (9 * a ^ 2 * (e 0 ^ 2 + e 1 ^ 2 + e 2 ^ 2) + 3 * a ^ 2) * he'
    have hTsqrt : Real.sqrt (hsNormSq (uniaxialTideMat a e)) = Real.sqrt 6 * a := by
      rw [hThs, Real.sqrt_mul (by norm_num), Real.sqrt_sq (le_of_lt ha)]
    refine ⟨hTsym, hTtr, hThs, hTsqrt, ?_⟩
    intro ω hW2
    let W₂ := invW2 ω
    let c := (vecDot ω e) ^ 2 / W₂
    have hcs : (vecDot ω e) ^ 2 ≤ W₂ := by
      have hdiff : W₂ * (e 0 ^ 2 + e 1 ^ 2 + e 2 ^ 2) - (vecDot ω e) ^ 2 =
          (ω 0 * e 1 - ω 1 * e 0) ^ 2 + (ω 0 * e 2 - ω 2 * e 0) ^ 2 +
            (ω 1 * e 2 - ω 2 * e 1) ^ 2 := by
        simp only [W₂, invW2, vecSqNorm, vecDot, Fin.sum_univ_three]; ring
      rw [he', mul_one] at hdiff
      nlinarith [sq_nonneg (ω 0 * e 1 - ω 1 * e 0), sq_nonneg (ω 0 * e 2 - ω 2 * e 0),
        sq_nonneg (ω 1 * e 2 - ω 2 * e 1)]
    have hc0 : 0 ≤ c := div_nonneg (sq_nonneg _) (le_of_lt hW2)
    have hc1 : c ≤ 1 := (div_le_one hW2).mpr hcs
    have hq_raw : -2 * quadForm ω (-uniaxialTideMat a e) = 2 * a * (3 * (vecDot ω e) ^ 2 - W₂) := by
      simp only [quadForm, uniaxialTideMat, outerProd, W₂, invW2, vecSqNorm, vecDot,
        Matrix.neg_apply, Matrix.smul_apply, Matrix.sub_apply, Matrix.of_apply,
        Matrix.one_apply_eq, Matrix.one_apply_ne, ne_eq, Fin.reduceEq, not_false_eq_true,
        smul_eq_mul, Fin.sum_univ_three]
      ring
    have hW2ne : W₂ ≠ 0 := ne_of_gt hW2
    have hq : -2 * quadForm ω (-uniaxialTideMat a e) = 2 * a * W₂ * (3 * c - 1) := by
      rw [hq_raw]; dsimp only [c]; field_simp [hW2ne]
    have hη_eq : (-2 * quadForm ω (-uniaxialTideMat a e)) /
        (2 * Real.sqrt (2 / 3 : ℝ) * W₂ * Real.sqrt (hsNormSq (uniaxialTideMat a e))) =
        legendreP2Sq c := by
      rw [hq, hTsqrt]
      have hmul_sq : Real.sqrt (2 / 3 : ℝ) * Real.sqrt 6 = 2 := by
        rw [← Real.sqrt_mul (by norm_num : (0 : ℝ) ≤ 2 / 3),
          show (2 / 3 : ℝ) * 6 = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
      have hden : 2 * Real.sqrt (2 / 3 : ℝ) * W₂ * (Real.sqrt 6 * a) = 4 * a * W₂ := by
        calc 2 * Real.sqrt (2 / 3 : ℝ) * W₂ * (Real.sqrt 6 * a)
            = 2 * (Real.sqrt (2 / 3 : ℝ) * Real.sqrt 6) * a * W₂ := by ring
          _ = 2 * 2 * a * W₂ := by rw [hmul_sq]
          _ = 4 * a * W₂ := by ring
      rw [hden]
      unfold legendreP2Sq
      have hane : a ≠ 0 := ne_of_gt ha
      field_simp [hane, hW2ne]; ring
    refine ⟨hc0, hc1, hq, hη_eq, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · rw [hη_eq]; unfold legendreP2Sq; linarith
    · rw [hη_eq]; unfold legendreP2Sq; linarith
    · rw [hη_eq]; unfold legendreP2Sq; constructor <;> intro h <;> linarith
    · rw [hη_eq]; unfold legendreP2Sq; constructor <;> intro h <;> linarith
    · rw [hη_eq]; unfold legendreP2Sq; constructor <;> intro h <;> linarith
    · unfold legendreP2Sq
      have h := (((hasDerivAt_id c).const_mul (3 : ℝ)).sub_const (1 : ℝ)).div_const (2 : ℝ)
      refine h.congr_deriv ?_; ring
  · have hsq3_pos : 0 < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
    have hsq3_sq : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
    have hinv_le : 1 / Real.sqrt 3 ≤ 1 := by
      rw [div_le_one hsq3_pos]
      have : (1 : ℝ) ≤ Real.sqrt 3 := by
        rw [← Real.sqrt_one]; exact Real.sqrt_le_sqrt (by norm_num)
      exact this
    have harccos : (Real.cos (Real.arccos (1 / Real.sqrt 3))) ^ 2 = 1 / 3 := by
      rw [Real.cos_arccos (by linarith [div_nonneg (by norm_num : (0 : ℝ) ≤ 1) (le_of_lt hsq3_pos)]) hinv_le]
      rw [div_pow, one_pow, hsq3_sq]
    have hint01 : ∫ μ in (0 : ℝ)..1, legendreP2Sq (μ ^ 2) = 0 := by
      have hrw : (fun μ : ℝ => legendreP2Sq (μ ^ 2)) = fun μ => (3 / 2 : ℝ) * μ ^ 2 - 1 / 2 := by
        funext μ; unfold legendreP2Sq; ring
      rw [hrw, intervalIntegral.integral_sub
        (Continuous.intervalIntegrable (by fun_prop : Continuous (fun μ : ℝ => (3 / 2 : ℝ) * μ ^ 2)) _ _)
        (Continuous.intervalIntegrable continuous_const _ _),
        intervalIntegral.integral_const_mul, m36_int_pow_ab,
        intervalIntegral.integral_const, smul_eq_mul]
      norm_num
    have hint11 : (1 / 2 : ℝ) * (∫ μ in (-1 : ℝ)..1, legendreP2Sq (μ ^ 2)) = 0 := by
      have hrw : (fun μ : ℝ => legendreP2Sq (μ ^ 2)) = fun μ => (3 / 2 : ℝ) * μ ^ 2 - 1 / 2 := by
        funext μ; unfold legendreP2Sq; ring
      rw [hrw, intervalIntegral.integral_sub
        (Continuous.intervalIntegrable (by fun_prop : Continuous (fun μ : ℝ => (3 / 2 : ℝ) * μ ^ 2)) _ _)
        (Continuous.intervalIntegrable continuous_const _ _),
        intervalIntegral.integral_const_mul, m36_int_pow_ab,
        intervalIntegral.integral_const, smul_eq_mul]
      norm_num
    have hsph : ∀ T : Mat3, Tᵀ = T → T.trace = 0 →
        (1 / (4 * Real.pi)) *
          ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
            quadForm ![Real.sqrt (1 - μ ^ 2) * Real.cos φ,
                       Real.sqrt (1 - μ ^ 2) * Real.sin φ, μ] T = 0 := by
      intro T hTsym hTtr
      obtain ⟨h10, h20, h21⟩ := m36_mat3_sym_entries hTsym
      rw [m36_trace_expand] at hTtr
      have hphi : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
          (∫ φ in (0 : ℝ)..(2 * Real.pi),
            quadForm ![Real.sqrt (1 - μ ^ 2) * Real.cos φ,
                       Real.sqrt (1 - μ ^ 2) * Real.sin φ, μ] T) =
          Real.pi * (T 0 0 + T 1 1) * (1 - μ ^ 2) + 2 * Real.pi * T 2 2 * μ ^ 2 := by
        intro μ hμ
        rw [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] at hμ
        have h1m : 0 ≤ 1 - μ ^ 2 := by nlinarith [hμ.1, hμ.2]
        have hsq : (Real.sqrt (1 - μ ^ 2)) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt h1m
        let c0 := T 2 2 * μ ^ 2
        let c1 := 2 * T 0 2 * Real.sqrt (1 - μ ^ 2) * μ
        let c2 := 2 * T 1 2 * Real.sqrt (1 - μ ^ 2) * μ
        let c3 := T 0 0 * (1 - μ ^ 2)
        let c4 := T 1 1 * (1 - μ ^ 2)
        let c5 := 2 * T 0 1 * (1 - μ ^ 2)
        have hfun : (fun φ : ℝ =>
            quadForm ![Real.sqrt (1 - μ ^ 2) * Real.cos φ,
                       Real.sqrt (1 - μ ^ 2) * Real.sin φ, μ] T) =
            fun φ => c0 + c1 * Real.cos φ + c2 * Real.sin φ +
              c3 * (Real.cos φ) ^ 2 + c4 * (Real.sin φ) ^ 2 + c5 * (Real.cos φ * Real.sin φ) := by
          funext φ
          simp only [quadForm, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one,
            Matrix.cons_val_two, Matrix.tail_cons, Matrix.head_cons, h10, h20, h21,
            c0, c1, c2, c3, c4, c5]
          linear_combination (T 0 0 * (Real.cos φ) ^ 2 + 2 * T 0 1 * Real.cos φ * Real.sin φ +
            T 1 1 * (Real.sin φ) ^ 2) * hsq
        rw [hfun]
        have h_add : ∀ (f g : ℝ → ℝ), Continuous f → Continuous g →
            ∫ φ in (0 : ℝ)..(2 * Real.pi), (f φ + g φ) =
              (∫ φ in (0 : ℝ)..(2 * Real.pi), f φ) + ∫ φ in (0 : ℝ)..(2 * Real.pi), g φ :=
          fun _ _ hf hg => intervalIntegral.integral_add (hf.intervalIntegrable _ _) (hg.intervalIntegrable _ _)
        rw [h_add (fun φ => c0 + c1 * Real.cos φ + c2 * Real.sin φ + c3 * (Real.cos φ) ^ 2 + c4 * (Real.sin φ) ^ 2)
              (fun φ => c5 * (Real.cos φ * Real.sin φ)) (by fun_prop) (by fun_prop),
            h_add (fun φ => c0 + c1 * Real.cos φ + c2 * Real.sin φ + c3 * (Real.cos φ) ^ 2)
              (fun φ => c4 * (Real.sin φ) ^ 2) (by fun_prop) (by fun_prop),
            h_add (fun φ => c0 + c1 * Real.cos φ + c2 * Real.sin φ)
              (fun φ => c3 * (Real.cos φ) ^ 2) (by fun_prop) (by fun_prop),
            h_add (fun φ => c0 + c1 * Real.cos φ)
              (fun φ => c2 * Real.sin φ) (by fun_prop) (by fun_prop),
            h_add (fun _ => c0)
              (fun φ => c1 * Real.cos φ) (by fun_prop) (by fun_prop),
            intervalIntegral.integral_const, smul_eq_mul,
            intervalIntegral.integral_const_mul, m36_int_cos_2pi,
            intervalIntegral.integral_const_mul, m36_int_sin_2pi,
            intervalIntegral.integral_const_mul, m36_int_cos_sq_2pi,
            intervalIntegral.integral_const_mul, m36_int_sin_sq_2pi,
            intervalIntegral.integral_const_mul, m36_int_cos_sin_2pi]
        dsimp only [c0, c3, c4]; ring
      rw [intervalIntegral.integral_congr hphi]
      have hμ_int : ∫ μ in (-1 : ℝ)..1,
          (Real.pi * (T 0 0 + T 1 1) * (1 - μ ^ 2) + 2 * Real.pi * T 2 2 * μ ^ 2) =
          (4 * Real.pi / 3) * (T 0 0 + T 1 1 + T 2 2) := by
        rw [intervalIntegral.integral_add
          (Continuous.intervalIntegrable (by fun_prop : Continuous (fun μ : ℝ => Real.pi * (T 0 0 + T 1 1) * (1 - μ ^ 2))) _ _)
          (Continuous.intervalIntegrable (by fun_prop : Continuous (fun μ : ℝ => 2 * Real.pi * T 2 2 * μ ^ 2)) _ _),
          intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
          intervalIntegral.integral_sub
            (Continuous.intervalIntegrable continuous_const _ _)
            (Continuous.intervalIntegrable (by fun_prop : Continuous (fun μ : ℝ => μ ^ 2)) _ _),
          intervalIntegral.integral_const, smul_eq_mul, m36_int_pow_ab]
        norm_num; ring
      rw [hμ_int, hTtr, mul_zero, mul_zero]
    have hsq3_lt2 : Real.sqrt 3 < 2 := by
      have : Real.sqrt 3 < Real.sqrt 4 := Real.sqrt_lt_sqrt (by norm_num) (by norm_num)
      have h4 : Real.sqrt 4 = 2 := by
        rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
      linarith
    have hhalf_lt : (1 / 2 : ℝ) < 1 / Real.sqrt 3 := by
      rw [div_lt_div_iff₀ (by norm_num) hsq3_pos]; linarith
    exact ⟨harccos, by unfold legendreP2Sq; norm_num, hint01, hint11, hsph, by linarith, hhalf_lt⟩

private lemma thm99_part_b :
    (∀ (ν v₀ t_star : ℝ) (lam_s v Lam : ℝ → ℝ),
      0 < ν → 0 < v₀ → 0 < t_star →
      Continuous lam_s → v 0 = v₀ → Lam 0 = 0 →
      (∀ t ∈ Set.Icc (0 : ℝ) t_star,
        HasDerivAt Lam (lam_s t) t ∧ HasDerivAt v (4 * ν - lam_s t * v t) t) →
      v t_star = Real.exp (-Lam t_star) * v₀ +
        4 * ν * ∫ s in (0 : ℝ)..t_star, Real.exp (Lam s - Lam t_star)) ∧
    (∀ (ν v₀ : ℝ) (lam_s Lam : ℝ → ℝ),
      Lam 0 = 0 → (∀ s : ℝ, HasDerivAt Lam (lam_s s) s) →
      duhamelTubeVar ν v₀ Lam 0 = v₀ ∧
      ∀ t : ℝ, HasDerivAt (duhamelTubeVar ν v₀ Lam)
        (4 * ν - lam_s t * duhamelTubeVar ν v₀ Lam t) t) ∧
    (∀ (ν v₀ t_det t_star : ℝ) (lam_s v Lam : ℝ → ℝ),
      0 < ν → 0 < v₀ → 0 < t_det → t_det < t_star →
      Continuous lam_s → v 0 = v₀ → Lam 0 = 0 →
      (∀ t ∈ Set.Icc (0 : ℝ) t_star,
        HasDerivAt Lam (lam_s t) t ∧ HasDerivAt v (4 * ν - lam_s t * v t) t) →
      (∀ t ∈ Set.Icc (0 : ℝ) t_det, 0 ≤ lam_s t) →
      (∀ t ∈ Set.Icc t_det t_star, lam_s t ≤ 0) →
      0 < Lam t_det → Lam t_star ≤ 0 →
      (∀ s ∈ Set.Icc (0 : ℝ) t_star, 0 ≤ Lam s - Lam t_star) ∧
      0 < Lam t_det - Lam t_star ∧
      Real.exp (-Lam t_star) * v₀ + 4 * ν * t_star +
          4 * ν * (∫ s in (0 : ℝ)..t_star, (Lam s - Lam t_star)) ≤ v t_star ∧
      v₀ + 4 * ν * t_star < v t_star ∧
      (∀ Γ₀ : ℝ, 0 < Γ₀ →
        Γ₀ / (Real.pi * v t_star) < Γ₀ / (Real.pi * (v₀ + 4 * ν * t_star)) ∧
        Γ₀ / (Real.pi * (v₀ + 4 * ν * t_star)) < Γ₀ / (Real.pi * v₀))) ∧
    (∀ (A ω₀ ν v₀ : ℝ), 0 < A → 0 < ω₀ → 0 < ν → 0 < v₀ →
      let Lam := rotatingTideCumStrain A ω₀
      let v := duhamelTubeVar ν v₀ Lam
      v₀ + 4 * ν * (Real.pi / ω₀) + 8 * ν * A / ω₀ ^ 2 ≤ v (Real.pi / ω₀) ∧
      v₀ + 4 * ν * (Real.pi / ω₀) < v (Real.pi / ω₀)) := by
  have hduhamel : ∀ (ν v₀ t_star : ℝ) (lam_s v Lam : ℝ → ℝ),
      0 < ν → 0 < v₀ → 0 < t_star →
      Continuous lam_s → v 0 = v₀ → Lam 0 = 0 →
      (∀ t ∈ Set.Icc (0 : ℝ) t_star,
        HasDerivAt Lam (lam_s t) t ∧ HasDerivAt v (4 * ν - lam_s t * v t) t) →
      v t_star = Real.exp (-Lam t_star) * v₀ +
        4 * ν * ∫ s in (0 : ℝ)..t_star, Real.exp (Lam s - Lam t_star) := by
    intro ν v₀ t_star lam_s v Lam _ _ ht _ hv0 hL0 hode
    have hcontL : ContinuousOn Lam (Set.uIcc 0 t_star) := by
      rw [Set.uIcc_of_le (le_of_lt ht)]
      exact fun t hmem => (hode t hmem).1.continuousAt.continuousWithinAt
    have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
      (f := fun s => Real.exp (Lam s) * v s)
      (f' := fun s => 4 * ν * Real.exp (Lam s))
      (a := 0) (b := t_star)
      (fun s hs => by
        rw [Set.uIcc_of_le (le_of_lt ht)] at hs
        have h1 := ((Real.hasDerivAt_exp (Lam s)).comp s (hode s hs).1).mul (hode s hs).2
        refine h1.congr_deriv ?_; simp only [Function.comp_apply]; ring)
      ((continuousOn_const.mul (Real.continuous_exp.comp_continuousOn hcontL)).intervalIntegrable)
    rw [hL0, hv0, Real.exp_zero, one_mul, intervalIntegral.integral_const_mul] at hftc
    have hmul := congr_arg (fun z => Real.exp (-Lam t_star) * z) hftc
    have hcancel : Real.exp (-Lam t_star) * (Real.exp (Lam t_star) * v t_star) = v t_star := by
      rw [← mul_assoc, ← Real.exp_add, neg_add_cancel, Real.exp_zero, one_mul]
    have hint_pull : Real.exp (-Lam t_star) * (4 * ν * ∫ s in (0 : ℝ)..t_star, Real.exp (Lam s)) =
        4 * ν * ∫ s in (0 : ℝ)..t_star, Real.exp (Lam s - Lam t_star) := by
      calc Real.exp (-Lam t_star) * (4 * ν * ∫ s in (0 : ℝ)..t_star, Real.exp (Lam s))
          = 4 * ν * (Real.exp (-Lam t_star) * ∫ s in (0 : ℝ)..t_star, Real.exp (Lam s)) := by ring
        _ = 4 * ν * ∫ s in (0 : ℝ)..t_star, Real.exp (-Lam t_star) * Real.exp (Lam s) := by
            rw [intervalIntegral.integral_const_mul]
        _ = 4 * ν * ∫ s in (0 : ℝ)..t_star, Real.exp (Lam s - Lam t_star) := by
            congr 1
            refine intervalIntegral.integral_congr fun s _ => ?_
            rw [← Real.exp_add]; congr 1; ring
    linarith
  have hquench : ∀ (ν v₀ t_det t_star : ℝ) (lam_s v Lam : ℝ → ℝ),
      0 < ν → 0 < v₀ → 0 < t_det → t_det < t_star →
      Continuous lam_s → v 0 = v₀ → Lam 0 = 0 →
      (∀ t ∈ Set.Icc (0 : ℝ) t_star,
        HasDerivAt Lam (lam_s t) t ∧ HasDerivAt v (4 * ν - lam_s t * v t) t) →
      (∀ t ∈ Set.Icc (0 : ℝ) t_det, 0 ≤ lam_s t) →
      (∀ t ∈ Set.Icc t_det t_star, lam_s t ≤ 0) →
      0 < Lam t_det → Lam t_star ≤ 0 →
      (∀ s ∈ Set.Icc (0 : ℝ) t_star, 0 ≤ Lam s - Lam t_star) ∧
      0 < Lam t_det - Lam t_star ∧
      Real.exp (-Lam t_star) * v₀ + 4 * ν * t_star +
          4 * ν * (∫ s in (0 : ℝ)..t_star, (Lam s - Lam t_star)) ≤ v t_star ∧
      v₀ + 4 * ν * t_star < v t_star ∧
      (∀ Γ₀ : ℝ, 0 < Γ₀ →
        Γ₀ / (Real.pi * v t_star) < Γ₀ / (Real.pi * (v₀ + 4 * ν * t_star)) ∧
        Γ₀ / (Real.pi * (v₀ + 4 * ν * t_star)) < Γ₀ / (Real.pi * v₀)) := by
    intro ν v₀ t_det t_star lam_s v Lam hν hv₀ htdet htdet_lt hcont hv0 hL0 hode hpos1 hneg2 hLtdet hLtstar
    have ht_pos : 0 < t_star := lt_trans htdet htdet_lt
    have hcontL : ContinuousOn Lam (Set.Icc 0 t_star) :=
      fun t hmem => (hode t hmem).1.continuousAt.continuousWithinAt
    have hnn : ∀ s ∈ Set.Icc (0 : ℝ) t_star, 0 ≤ Lam s - Lam t_star := by
      intro s hs
      rcases le_total s t_det with hle | hge
      · have hftc1 := intervalIntegral.integral_eq_sub_of_hasDerivAt
          (f := Lam) (f' := lam_s) (a := 0) (b := s)
          (fun τ hτ => by
            rw [Set.uIcc_of_le hs.1] at hτ
            exact (hode τ ⟨hτ.1, le_trans hτ.2 hs.2⟩).1)
          (hcont.intervalIntegrable 0 s)
        have hint1 : 0 ≤ ∫ τ in (0 : ℝ)..s, lam_s τ :=
          intervalIntegral.integral_nonneg hs.1 fun τ hτ => hpos1 τ ⟨hτ.1, le_trans hτ.2 hle⟩
        linarith
      · have hftc2 := intervalIntegral.integral_eq_sub_of_hasDerivAt
          (f := Lam) (f' := lam_s) (a := s) (b := t_star)
          (fun τ hτ => by
            rw [Set.uIcc_of_le hs.2] at hτ
            exact (hode τ ⟨le_trans hs.1 hτ.1, hτ.2⟩).1)
          (hcont.intervalIntegrable s t_star)
        have hint2 : 0 ≤ ∫ τ in s..t_star, (-lam_s τ) :=
          intervalIntegral.integral_nonneg hs.2 fun τ hτ => by
            have := hneg2 τ ⟨le_trans hge hτ.1, hτ.2⟩; linarith
        rw [intervalIntegral.integral_neg] at hint2
        linarith
    have hdet_pos : 0 < Lam t_det - Lam t_star := by linarith
    have hcont_diff : ContinuousOn (fun s => Lam s - Lam t_star) (Set.Icc 0 t_star) :=
      hcontL.sub continuousOn_const
    have hint_diff : IntervalIntegrable (fun s => Lam s - Lam t_star) volume 0 t_star := by
      rw [← Set.uIcc_of_le (le_of_lt ht_pos)] at hcont_diff
      exact hcont_diff.intervalIntegrable
    have hint_exp : IntervalIntegrable (fun s => Real.exp (Lam s - Lam t_star)) volume 0 t_star := by
      have hc : ContinuousOn (fun s => Real.exp (Lam s - Lam t_star)) (Set.uIcc 0 t_star) := by
        rw [Set.uIcc_of_le (le_of_lt ht_pos)]
        exact Real.continuous_exp.comp_continuousOn hcont_diff
      exact hc.intervalIntegrable
    have hexp_ge : t_star + ∫ s in (0 : ℝ)..t_star, (Lam s - Lam t_star) ≤
        ∫ s in (0 : ℝ)..t_star, Real.exp (Lam s - Lam t_star) := by
      have hcont_1p : ContinuousOn (fun s => (1 : ℝ) + (Lam s - Lam t_star)) (Set.uIcc 0 t_star) := by
        rw [Set.uIcc_of_le (le_of_lt ht_pos)]
        exact continuousOn_const.add hcont_diff
      have hmono := intervalIntegral.integral_mono_on (le_of_lt ht_pos)
        hcont_1p.intervalIntegrable hint_exp
        (fun s _ => by
          have := Real.add_one_le_exp (Lam s - Lam t_star)
          linarith)
      rw [intervalIntegral.integral_add (continuous_const.intervalIntegrable _ _) hint_diff,
        intervalIntegral.integral_const, smul_eq_mul] at hmono
      linarith
    have hv_eq := hduhamel ν v₀ t_star lam_s v Lam hν hv₀ ht_pos hcont hv0 hL0 hode
    have hquant : Real.exp (-Lam t_star) * v₀ + 4 * ν * t_star +
        4 * ν * (∫ s in (0 : ℝ)..t_star, (Lam s - Lam t_star)) ≤ v t_star := by
      rw [hv_eq]
      nlinarith
    have hint_pos : 0 < ∫ s in (0 : ℝ)..t_star, (Lam s - Lam t_star) :=
      intervalIntegral.integral_pos ht_pos hcont_diff (fun s hs => hnn s ⟨le_of_lt hs.1, hs.2⟩)
        ⟨t_det, ⟨le_of_lt htdet, le_of_lt htdet_lt⟩, hdet_pos⟩
    have hexp_ge1 : 1 ≤ Real.exp (-Lam t_star) := Real.one_le_exp (by linarith)
    have hstrict : v₀ + 4 * ν * t_star < v t_star := by nlinarith
    refine ⟨hnn, hdet_pos, hquant, hstrict, ?_⟩
    intro Γ₀ hΓ₀
    have hpos1' : 0 < Real.pi * v₀ := by positivity
    have hpos2' : 0 < Real.pi * (v₀ + 4 * ν * t_star) := by positivity
    have h4nt : 0 < 4 * ν * t_star := by positivity
    refine ⟨?_, ?_⟩
    · exact div_lt_div_of_pos_left hΓ₀ hpos2' (by nlinarith [Real.pi_pos])
    · exact div_lt_div_of_pos_left hΓ₀ hpos1' (by nlinarith [Real.pi_pos])
  refine ⟨hduhamel, ?_, hquench, ?_⟩
  · intro ν v₀ lam_s Lam hL0 hLam
    refine ⟨?_, fun t => duhamelTubeVar_hasDerivAt ν v₀ lam_s Lam hLam t⟩
    simp [duhamelTubeVar, hL0]
  · intro A ω₀ ν v₀ hA hω hν hv₀
    let Lam := rotatingTideCumStrain A ω₀
    let lam_s : ℝ → ℝ := fun s => A * Real.cos (ω₀ * s)
    let v := duhamelTubeVar ν v₀ Lam
    have hωne : ω₀ ≠ 0 := ne_of_gt hω
    have htdet_pos : 0 < Real.pi / (2 * ω₀) := by positivity
    have htdet_lt : Real.pi / (2 * ω₀) < Real.pi / ω₀ := by
      have : Real.pi / (2 * ω₀) = (1 / 2 : ℝ) * (Real.pi / ω₀) := by ring
      have hpos : 0 < Real.pi / ω₀ := by positivity
      linarith
    have hL0 : Lam 0 = 0 := by simp [Lam, rotatingTideCumStrain]
    have hv0 : v 0 = v₀ := by simp [v, duhamelTubeVar, hL0]
    have hLam_d : ∀ s : ℝ, HasDerivAt Lam (lam_s s) s :=
      fun s => rotatingTideCumStrain_hasDerivAt A ω₀ hωne s
    have hLtdet : 0 < Lam (Real.pi / (2 * ω₀)) := by
      dsimp only [Lam, rotatingTideCumStrain]
      have harg : ω₀ * (Real.pi / (2 * ω₀)) = Real.pi / 2 := by field_simp [hωne]
      rw [harg, Real.sin_pi_div_two, mul_one]
      exact div_pos hA hω
    have hLtstar : Lam (Real.pi / ω₀) = 0 := by
      dsimp only [Lam, rotatingTideCumStrain]
      have harg : ω₀ * (Real.pi / ω₀) = Real.pi := by field_simp [hωne]
      rw [harg, Real.sin_pi, mul_zero]
    have hq := hquench ν v₀ (Real.pi / (2 * ω₀)) (Real.pi / ω₀) lam_s v Lam
      hν hv₀ htdet_pos htdet_lt (by dsimp only [lam_s]; fun_prop) hv0 hL0
      (fun t _ => ⟨hLam_d t, duhamelTubeVar_hasDerivAt ν v₀ lam_s Lam hLam_d t⟩)
      (fun t ht => by
        dsimp only [lam_s]
        refine mul_nonneg (le_of_lt hA) (Real.cos_nonneg_of_mem_Icc ⟨?_, ?_⟩)
        · have : 0 ≤ ω₀ * t := mul_nonneg (le_of_lt hω) ht.1
          linarith [Real.pi_pos]
        · have : ω₀ * t ≤ ω₀ * (Real.pi / (2 * ω₀)) := mul_le_mul_of_nonneg_left ht.2 (le_of_lt hω)
          have harg : ω₀ * (Real.pi / (2 * ω₀)) = Real.pi / 2 := by field_simp [hωne]
          linarith)
      (fun t ht => by
        dsimp only [lam_s]
        refine mul_nonpos_of_nonneg_of_nonpos (le_of_lt hA) ?_
        have hlo : Real.pi / 2 ≤ ω₀ * t := by
          have : ω₀ * (Real.pi / (2 * ω₀)) ≤ ω₀ * t := mul_le_mul_of_nonneg_left ht.1 (le_of_lt hω)
          have harg : ω₀ * (Real.pi / (2 * ω₀)) = Real.pi / 2 := by field_simp [hωne]
          linarith
        have hhi : ω₀ * t ≤ Real.pi := by
          have : ω₀ * t ≤ ω₀ * (Real.pi / ω₀) := mul_le_mul_of_nonneg_left ht.2 (le_of_lt hω)
          have harg : ω₀ * (Real.pi / ω₀) = Real.pi := by field_simp [hωne]
          linarith
        have hcos : Real.cos (ω₀ * t) = -Real.cos (ω₀ * t - Real.pi) := by
          rw [Real.cos_sub_pi]; ring
        rw [hcos]
        have hnn : 0 ≤ Real.cos (ω₀ * t - Real.pi) :=
          Real.cos_nonneg_of_mem_Icc ⟨by linarith, by linarith [Real.pi_pos]⟩
        linarith)
      hLtdet (le_of_eq hLtstar)
    have hint_sin : ∫ s in (0 : ℝ)..(Real.pi / ω₀), (Lam s - Lam (Real.pi / ω₀)) =
        2 * A / ω₀ ^ 2 := by
      rw [hLtstar]
      simp only [sub_zero, Lam, rotatingTideCumStrain]
      have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
        (f := fun s : ℝ => -(A / ω₀ ^ 2) * Real.cos (ω₀ * s))
        (f' := fun s : ℝ => (A / ω₀) * Real.sin (ω₀ * s))
        (a := 0) (b := Real.pi / ω₀)
        (fun s _ => by
          have hc := (Real.hasDerivAt_cos (ω₀ * s)).comp s
            (by simpa using (hasDerivAt_id s).const_mul ω₀)
          refine (hc.const_mul (-(A / ω₀ ^ 2))).congr_deriv ?_
          field_simp [hωne])
        (Continuous.intervalIntegrable (by fun_prop) _ _)
      rw [hftc]
      have harg : ω₀ * (Real.pi / ω₀) = Real.pi := by field_simp [hωne]
      rw [harg, Real.cos_pi, mul_zero, Real.cos_zero]
      ring
    have hquant := hq.2.2.1
    rw [hint_sin, hLtstar, neg_zero, Real.exp_zero, one_mul] at hquant
    have heq : v₀ + 4 * ν * (Real.pi / ω₀) + 8 * ν * A / ω₀ ^ 2 =
        v₀ + 4 * ν * (Real.pi / ω₀) + 4 * ν * (2 * A / ω₀ ^ 2) := by ring
    exact ⟨by linarith, hq.2.2.2.1⟩

private lemma thm99_part_c :
    ∀ (G ν v₀ Γ₀ : ℝ), 1 < G → 0 < ν → 0 < v₀ → 0 < Γ₀ →
      let τ₀ := v₀ / (8 * G * ν)
      let dt : ℕ → ℝ := handoffStepTime G ν v₀
      let T_cum : ℕ → ℝ := fun n => ∑ k ∈ Finset.range n, dt k
      let ω_n : ℕ → ℝ := fun n => Real.pi / (6 * dt n)
      let A_n : ℕ → ℝ := fun n => 2 * ω_n n * Real.log (2 * G)
      let v_init : ℕ → ℝ := handoffVarInit G ν v₀
      let v_tube : ℕ → ℝ → ℝ := handoffTubeVar G ν v₀
      (∀ n : ℕ, 0 < v_init n ∧
        ∀ s : ℝ, HasDerivAt (v_tube n) (4 * ν - A_n n * Real.cos (ω_n n * s) * v_tube n s) s) ∧
      (∀ n : ℕ, T_cum n = τ₀ * (1 - (1 / G) ^ n) / (1 - 1 / G) ∧
        T_cum n < (G / (G - 1)) * τ₀) ∧
      Tendsto T_cum atTop (nhds ((G / (G - 1)) * τ₀)) ∧
      (∀ n : ℕ, v_init n + 4 * ν * (6 * dt n) < v_tube n (6 * dt n)) ∧
      (∀ n : ℕ, v_init n ≤ v₀ / G ^ n ∧
        G ^ n * (Γ₀ / (Real.pi * v₀)) ≤ Γ₀ / (Real.pi * v_init n)) ∧
      Tendsto v_init atTop (nhds 0) ∧
      Tendsto (fun n : ℕ => Γ₀ / (Real.pi * v_init n)) atTop atTop := by
  intro G ν v₀ Γ₀ hG hν hv₀ hΓ₀
  have hGpos : 0 < G := by linarith
  have hGne : G ≠ 0 := ne_of_gt hGpos
  have hτ₀_pos : 0 < v₀ / (8 * G * ν) := by positivity
  have hdt_pos : ∀ n : ℕ, 0 < handoffStepTime G ν v₀ n := fun n => by
    unfold handoffStepTime; positivity
  have hωn_pos : ∀ n : ℕ, 0 < Real.pi / (6 * handoffStepTime G ν v₀ n) := fun n =>
    div_pos Real.pi_pos (mul_pos (by norm_num) (hdt_pos n))
  have hlog2G_pos : 0 < Real.log (2 * G) := Real.log_pos (by linarith)
  have hAn_pos : ∀ n : ℕ, 0 < 2 * (Real.pi / (6 * handoffStepTime G ν v₀ n)) * Real.log (2 * G) :=
    fun n => by have := hωn_pos n; positivity
  have hv_init_pos : ∀ n : ℕ, 0 < handoffVarInit G ν v₀ n := by
    intro n
    induction n with
    | zero => simpa [handoffVarInit] using hv₀
    | succ k ih =>
      simp only [handoffVarInit, duhamelTubeVar]
      refine mul_pos (Real.exp_pos _) ?_
      have hint_nn : 0 ≤ ∫ s in (0 : ℝ)..handoffStepTime G ν v₀ k,
          Real.exp (handoffCumStrain G ν v₀ k s) :=
        intervalIntegral.integral_nonneg (le_of_lt (hdt_pos k)) (fun s _ => le_of_lt (Real.exp_pos _))
      linarith [mul_nonneg (by positivity : 0 ≤ 4 * ν) hint_nn]
  have hode : ∀ n : ℕ, ∀ s : ℝ,
      HasDerivAt (handoffTubeVar G ν v₀ n)
        (4 * ν - (2 * (Real.pi / (6 * handoffStepTime G ν v₀ n)) * Real.log (2 * G)) *
          Real.cos ((Real.pi / (6 * handoffStepTime G ν v₀ n)) * s) *
          handoffTubeVar G ν v₀ n s) s := by
    intro n s
    exact duhamelTubeVar_hasDerivAt ν (handoffVarInit G ν v₀ n)
      (fun τ => (2 * (Real.pi / (6 * handoffStepTime G ν v₀ n)) * Real.log (2 * G)) *
        Real.cos ((Real.pi / (6 * handoffStepTime G ν v₀ n)) * τ))
      (handoffCumStrain G ν v₀ n)
      (fun τ => rotatingTideCumStrain_hasDerivAt _ _ (ne_of_gt (hωn_pos n)) τ) s
  have hT_eq : ∀ n : ℕ, (∑ k ∈ Finset.range n, handoffStepTime G ν v₀ k) =
      (v₀ / (8 * G * ν)) * (1 - (1 / G) ^ n) / (1 - 1 / G) := by
    intro n
    have hrw : (∑ k ∈ Finset.range n, handoffStepTime G ν v₀ k) =
        (v₀ / (8 * G * ν)) * ∑ k ∈ Finset.range n, (1 / G) ^ k := by
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun k _ => ?_
      unfold handoffStepTime
      rw [one_div, inv_pow, div_eq_mul_inv]
    rw [hrw, geom_sum_eq (ne_of_lt ((div_lt_one hGpos).mpr hG))]
    have hlt1 : 1 / G < 1 := (div_lt_one hGpos).mpr hG
    have h1 : 1 - 1 / G ≠ 0 := by linarith
    have h2 : 1 / G - 1 ≠ 0 := by linarith
    have h1mG : 1 - G ≠ 0 := by linarith
    field_simp [hGne, h1, h2, h1mG]; ring
  have hT_lim_eq : (v₀ / (8 * G * ν)) / (1 - 1 / G) = (G / (G - 1)) * (v₀ / (8 * G * ν)) := by
    have hGm1 : G - 1 ≠ 0 := by linarith
    field_simp [hGne, hGm1]
  have hT_lt : ∀ n : ℕ, (∑ k ∈ Finset.range n, handoffStepTime G ν v₀ k) <
      (G / (G - 1)) * (v₀ / (8 * G * ν)) := by
    intro n
    rw [hT_eq n, ← hT_lim_eq]
    have hden_pos : 0 < 1 - 1 / G := by
      have : 1 / G < 1 := (div_lt_one hGpos).mpr hG
      linarith
    have hpow_pos : 0 < (1 / G) ^ n := by positivity
    rw [div_lt_div_iff_of_pos_right hden_pos]
    nlinarith
  have hT_tend : Tendsto (fun n : ℕ => ∑ k ∈ Finset.range n, handoffStepTime G ν v₀ k)
      atTop (nhds ((G / (G - 1)) * (v₀ / (8 * G * ν)))) := by
    simp_rw [hT_eq]
    rw [← hT_lim_eq]
    have h0 : Tendsto (fun n : ℕ => (1 / G) ^ n) atTop (nhds 0) :=
      tendsto_pow_atTop_nhds_zero_of_lt_one (by positivity) ((div_lt_one hGpos).mpr hG)
    have h1 : Tendsto (fun n : ℕ => (v₀ / (8 * G * ν)) * (1 - (1 / G) ^ n) / (1 - 1 / G))
        atTop (nhds ((v₀ / (8 * G * ν)) * (1 - 0) / (1 - 1 / G))) :=
      (tendsto_const_nhds.mul (tendsto_const_nhds.sub h0)).div_const (1 - 1 / G)
    simpa using h1
  have hquench_each : ∀ n : ℕ,
      handoffVarInit G ν v₀ n + 4 * ν * (6 * handoffStepTime G ν v₀ n) <
        handoffTubeVar G ν v₀ n (6 * handoffStepTime G ν v₀ n) := by
    intro n
    have hq := thm99_part_b.2.2.2
      (2 * (Real.pi / (6 * handoffStepTime G ν v₀ n)) * Real.log (2 * G))
      (Real.pi / (6 * handoffStepTime G ν v₀ n)) ν (handoffVarInit G ν v₀ n)
      (hAn_pos n) (hωn_pos n) hν (hv_init_pos n)
    have htime : Real.pi / (Real.pi / (6 * handoffStepTime G ν v₀ n)) =
        6 * handoffStepTime G ν v₀ n := by
      have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
      have hdt : handoffStepTime G ν v₀ n ≠ 0 := ne_of_gt (hdt_pos n)
      field_simp [hpi, hdt]
    have hEqL : rotatingTideCumStrain
        (2 * (Real.pi / (6 * handoffStepTime G ν v₀ n)) * Real.log (2 * G))
        (Real.pi / (6 * handoffStepTime G ν v₀ n)) = handoffCumStrain G ν v₀ n := rfl
    have hq2 := hq.2
    rw [htime, hEqL] at hq2
    exact hq2
  have hv_le : ∀ n : ℕ, handoffVarInit G ν v₀ n ≤ v₀ / G ^ n := by
    intro n
    induction n with
    | zero => simp [handoffVarInit]
    | succ k ih =>
      simp only [handoffVarInit, duhamelTubeVar]
      set dtk := handoffStepTime G ν v₀ k
      set ωk := Real.pi / (6 * dtk)
      set Ak := 2 * ωk * Real.log (2 * G)
      have hdtk_pos : 0 < dtk := hdt_pos k
      have hdtk_ne : dtk ≠ 0 := ne_of_gt hdtk_pos
      have hωk_pos : 0 < ωk := hωn_pos k
      have hωk_ne : ωk ≠ 0 := ne_of_gt hωk_pos
      have harg_end : ωk * dtk = Real.pi / 6 := by
        dsimp only [ωk]; field_simp [hdtk_ne]
      have hLam_end : handoffCumStrain G ν v₀ k dtk = Real.log (2 * G) := by
        simp only [handoffCumStrain, rotatingTideCumStrain]
        change (Ak / ωk) * Real.sin (ωk * dtk) = Real.log (2 * G)
        rw [harg_end, Real.sin_pi_div_six]
        dsimp only [Ak]; field_simp [hωk_ne]
      have hLam_le : ∀ s ∈ Set.Icc (0 : ℝ) dtk,
          Real.exp (handoffCumStrain G ν v₀ k s) ≤ 2 * G := by
        intro s hs
        have hsin_le : Real.sin (ωk * s) ≤ 1 / 2 := by
          rw [← Real.sin_pi_div_six]
          refine Real.sin_le_sin_of_le_of_le_pi_div_two ?_ (by linarith [Real.pi_pos]) ?_
          · have : 0 ≤ ωk * s := mul_nonneg (le_of_lt hωk_pos) hs.1
            linarith [Real.pi_pos]
          · calc ωk * s ≤ ωk * dtk := mul_le_mul_of_nonneg_left hs.2 (le_of_lt hωk_pos)
              _ = Real.pi / 6 := harg_end
        have hLs : handoffCumStrain G ν v₀ k s ≤ Real.log (2 * G) := by
          simp only [handoffCumStrain, rotatingTideCumStrain]
          change (Ak / ωk) * Real.sin (ωk * s) ≤ Real.log (2 * G)
          have hcoef : Ak / ωk = 2 * Real.log (2 * G) := by dsimp only [Ak]; field_simp [hωk_ne]
          rw [hcoef]
          nlinarith
        calc Real.exp (handoffCumStrain G ν v₀ k s) ≤ Real.exp (Real.log (2 * G)) :=
              Real.exp_le_exp.mpr hLs
          _ = 2 * G := Real.exp_log (by linarith)
      have hcont_L : Continuous (fun s => Real.exp (handoffCumStrain G ν v₀ k s)) := by
        unfold handoffCumStrain rotatingTideCumStrain; fun_prop
      have hint_le : ∫ s in (0 : ℝ)..dtk, Real.exp (handoffCumStrain G ν v₀ k s) ≤
          (2 * G) * dtk := by
        have hm := intervalIntegral.integral_mono_on (μ := volume) (le_of_lt hdtk_pos)
          (hcont_L.intervalIntegrable 0 dtk)
          ((continuous_const (y := 2 * G)).intervalIntegrable 0 dtk) hLam_le
        rw [intervalIntegral.integral_const, smul_eq_mul] at hm
        linarith
      have hexp_inv : Real.exp (-handoffCumStrain G ν v₀ k dtk) = (2 * G)⁻¹ := by
        rw [hLam_end, Real.exp_neg, Real.exp_log (by linarith)]
      rw [hexp_inv]
      have h1 : (2 * G)⁻¹ * (handoffVarInit G ν v₀ k +
          4 * ν * ∫ s in (0 : ℝ)..dtk, Real.exp (handoffCumStrain G ν v₀ k s)) ≤
          (2 * G)⁻¹ * (v₀ / G ^ k + 4 * ν * ((2 * G) * dtk)) := by
        refine mul_le_mul_of_nonneg_left ?_ (by positivity)
        linarith [mul_le_mul_of_nonneg_left hint_le (by positivity : 0 ≤ 4 * ν)]
      have h2 : (2 * G)⁻¹ * (v₀ / G ^ k + 4 * ν * ((2 * G) * dtk)) = v₀ / G ^ (k + 1) := by
        dsimp only [dtk, handoffStepTime]
        have hGk : G ^ k ≠ 0 := pow_ne_zero k hGne
        have hνne : ν ≠ 0 := ne_of_gt hν
        rw [pow_succ]
        field_simp [hGne, hGk, hνne]; ring
      linarith
  have hv_vort : ∀ n : ℕ, G ^ n * (Γ₀ / (Real.pi * v₀)) ≤
      Γ₀ / (Real.pi * handoffVarInit G ν v₀ n) := by
    intro n
    have h1 : Real.pi * handoffVarInit G ν v₀ n ≤ Real.pi * (v₀ / G ^ n) :=
      mul_le_mul_of_nonneg_left (hv_le n) (le_of_lt Real.pi_pos)
    have h2 : Γ₀ / (Real.pi * (v₀ / G ^ n)) ≤ Γ₀ / (Real.pi * handoffVarInit G ν v₀ n) :=
      div_le_div_of_nonneg_left (le_of_lt hΓ₀) (mul_pos Real.pi_pos (hv_init_pos n)) h1
    have h3 : G ^ n * (Γ₀ / (Real.pi * v₀)) = Γ₀ / (Real.pi * (v₀ / G ^ n)) := by
      have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
      have hvne : v₀ ≠ 0 := ne_of_gt hv₀
      have hGn : G ^ n ≠ 0 := pow_ne_zero n hGne
      field_simp [hpi, hvne, hGn]
    linarith
  have hv_tend : Tendsto (handoffVarInit G ν v₀) atTop (nhds 0) := by
    have hup : Tendsto (fun n : ℕ => v₀ / G ^ n) atTop (nhds 0) := by
      have hrw : (fun n : ℕ => v₀ / G ^ n) = fun n => v₀ * (1 / G) ^ n := by
        funext n; rw [one_div, inv_pow, div_eq_mul_inv]
      rw [hrw]
      simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (by positivity)
        ((div_lt_one hGpos).mpr hG)).const_mul v₀
    exact squeeze_zero (fun n => le_of_lt (hv_init_pos n)) hv_le hup
  have hvort_tend : Tendsto (fun n : ℕ => Γ₀ / (Real.pi * handoffVarInit G ν v₀ n)) atTop atTop := by
    have hlow : Tendsto (fun n : ℕ => G ^ n * (Γ₀ / (Real.pi * v₀))) atTop atTop :=
      (tendsto_pow_atTop_atTop_of_one_lt hG).atTop_mul_const (by positivity)
    exact tendsto_atTop_mono hv_vort hlow
  exact ⟨fun n => ⟨hv_init_pos n, hode n⟩, fun n => ⟨hT_eq n, hT_lt n⟩, hT_tend,
    hquench_each, fun n => ⟨hv_le n, hv_vort n⟩, hv_tend, hvort_tend⟩

private lemma thm99_part_d :
    ∀ (ν v₀ v₁ τ : ℝ) (lam_s v Lam : ℝ → ℝ),
      0 < ν → 0 < v₀ → 0 < v₁ → v₁ < v₀ → 0 < τ →
      Continuous lam_s → v 0 = v₀ → v τ = v₁ → Lam 0 = 0 →
      (∀ t ∈ Set.Icc (0 : ℝ) τ,
        0 < v t ∧ HasDerivAt v (4 * ν - lam_s t * v t) t ∧ HasDerivAt Lam (lam_s t) t) →
      Lam τ = Real.log (v₀ / v₁) + 4 * ν * ∫ s in (0 : ℝ)..τ, (v s)⁻¹ ∧
      (∀ V_max : ℝ, 0 < V_max → (∀ s ∈ Set.Icc (0 : ℝ) τ, v s ≤ V_max) → v₁ < V_max →
        Real.log (v₀ / v₁) + 4 * ν * τ / V_max < Lam τ ∧
        (∀ M_pos f_align : ℝ, 0 < M_pos → Lam τ ≤ f_align * M_pos * τ →
          (Real.log (v₀ / v₁) + 4 * ν * τ / V_max) / (M_pos * τ) < f_align)) ∧
      ((∀ s ∈ Set.Icc (0 : ℝ) τ, v s ≤ v₀) →
        Real.log (v₀ / v₁) + 4 * ν * τ / v₀ < Lam τ) ∧
      ((∀ s ∈ Set.Icc (0 : ℝ) τ, 0 ≤ Lam s) →
        Real.log ((v₀ + 4 * ν * τ) / v₁) ≤ Lam τ) := by
  intro ν v₀ v₁ τ lam_s v Lam hν hv₀ hv₁ hv10 hτ hcont hv0 hvτ hL0 hode
  have hcont_v : ContinuousOn v (Set.Icc 0 τ) :=
    fun t ht => (hode t ht).2.1.continuousAt.continuousWithinAt
  have hcont_inv : ContinuousOn (fun s => (v s)⁻¹) (Set.Icc 0 τ) :=
    hcont_v.inv₀ fun t ht => ne_of_gt (hode t ht).1
  have hint_inv : IntervalIntegrable (fun s => (v s)⁻¹) volume 0 τ := by
    rw [← Set.uIcc_of_le (le_of_lt hτ)] at hcont_inv
    exact hcont_inv.intervalIntegrable
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := fun s => Real.log (v s) + Lam s)
    (f' := fun s => 4 * ν * (v s)⁻¹)
    (a := 0) (b := τ)
    (fun s hs => by
      rw [Set.uIcc_of_le (le_of_lt hτ)] at hs
      have hv_pos := (hode s hs).1
      have hv_ne : v s ≠ 0 := ne_of_gt hv_pos
      have hlog : HasDerivAt (fun τ => Real.log (v τ)) ((4 * ν - lam_s s * v s) / v s) s := by
        have h := (F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_log_pos hv_pos).comp
          s (hode s hs).2.1
        refine h.congr_deriv ?_; ring
      refine (hlog.add (hode s hs).2.2).congr_deriv ?_
      field_simp [hv_ne]; ring)
    (hint_inv.const_mul (4 * ν))
  rw [hv0, hvτ, hL0, add_zero, intervalIntegral.integral_const_mul] at hftc
  have hid : Lam τ = Real.log (v₀ / v₁) + 4 * ν * ∫ s in (0 : ℝ)..τ, (v s)⁻¹ := by
    rw [Real.log_div (ne_of_gt hv₀) (ne_of_gt hv₁)]
    linarith
  have hVmax : ∀ V_max : ℝ, 0 < V_max → (∀ s ∈ Set.Icc (0 : ℝ) τ, v s ≤ V_max) → v₁ < V_max →
      Real.log (v₀ / v₁) + 4 * ν * τ / V_max < Lam τ := by
    intro V_max hVm hle hv1_lt
    have hcont_diff : ContinuousOn (fun s => (v s)⁻¹ - V_max⁻¹) (Set.Icc 0 τ) :=
      hcont_inv.sub continuousOn_const
    have hpos_int : 0 < ∫ s in (0 : ℝ)..τ, ((v s)⁻¹ - V_max⁻¹) :=
      intervalIntegral.integral_pos hτ hcont_diff
        (fun s hs => by
          have hs' : s ∈ Set.Icc (0 : ℝ) τ := ⟨le_of_lt hs.1, hs.2⟩
          have : V_max⁻¹ ≤ (v s)⁻¹ := (inv_le_inv₀ hVm (hode s hs').1).mpr (hle s hs')
          linarith)
        ⟨τ, ⟨le_of_lt hτ, le_rfl⟩, by
          rw [hvτ]
          have : V_max⁻¹ < v₁⁻¹ := (inv_lt_inv₀ hVm hv₁).mpr hv1_lt
          linarith⟩
    rw [intervalIntegral.integral_sub hint_inv (continuous_const.intervalIntegrable 0 τ),
      intervalIntegral.integral_const, smul_eq_mul] at hpos_int
    have hlt_int : τ / V_max < ∫ s in (0 : ℝ)..τ, (v s)⁻¹ := by
      rw [div_eq_mul_inv]; linarith
    have hmul : 4 * ν * τ / V_max < 4 * ν * ∫ s in (0 : ℝ)..τ, (v s)⁻¹ := by
      have h1 := mul_lt_mul_of_pos_left hlt_int (by positivity : 0 < 4 * ν)
      rw [← mul_div_assoc] at h1
      exact h1
    linarith
  refine ⟨hid, ?_, fun hle0 => hVmax v₀ hv₀ hle0 hv10, ?_⟩
  · intro V_max hVm hle hv1_lt
    have hlt := hVmax V_max hVm hle hv1_lt
    refine ⟨hlt, ?_⟩
    intro M_pos f_align hMp hfa
    have hden : 0 < M_pos * τ := mul_pos hMp hτ
    exact (div_lt_iff₀ hden).mpr (by linarith)
  · intro hLnn
    have hduh := thm99_part_b.1 ν v₀ τ lam_s v Lam hν hv₀ hτ hcont hv0 hL0
      (fun t ht => ⟨(hode t ht).2.2, (hode t ht).2.1⟩)
    rw [hvτ] at hduh
    have hcontL : ContinuousOn Lam (Set.Icc 0 τ) :=
      fun t ht => (hode t ht).2.2.continuousAt.continuousWithinAt
    have hint_e : IntervalIntegrable (fun s => Real.exp (Lam s)) volume 0 τ := by
      have hc : ContinuousOn (fun s => Real.exp (Lam s)) (Set.uIcc 0 τ) := by
        rw [Set.uIcc_of_le (le_of_lt hτ)]
        exact Real.continuous_exp.comp_continuousOn hcontL
      exact hc.intervalIntegrable
    have hint_ge : τ ≤ ∫ s in (0 : ℝ)..τ, Real.exp (Lam s) := by
      have hm := intervalIntegral.integral_mono_on (le_of_lt hτ)
        (continuous_const.intervalIntegrable 0 τ) hint_e
        (fun s hs => Real.one_le_exp (hLnn s hs))
      rw [intervalIntegral.integral_const, smul_eq_mul] at hm
      linarith
    have hpull : ∫ s in (0 : ℝ)..τ, Real.exp (Lam s - Lam τ) =
        Real.exp (-Lam τ) * ∫ s in (0 : ℝ)..τ, Real.exp (Lam s) := by
      rw [← intervalIntegral.integral_const_mul]
      refine intervalIntegral.integral_congr fun s _ => ?_
      rw [← Real.exp_add]; congr 1; ring
    rw [hpull] at hduh
    have hmul_exp : v₀ + 4 * ν * τ ≤ Real.exp (Lam τ) * v₁ := by
      have h1 : Real.exp (-Lam τ) * (v₀ + 4 * ν * τ) ≤ v₁ := by
        have h2 : Real.exp (-Lam τ) * (v₀ + 4 * ν * τ) ≤
            Real.exp (-Lam τ) * v₀ + 4 * ν * (Real.exp (-Lam τ) * ∫ s in (0 : ℝ)..τ, Real.exp (Lam s)) := by
          have : 0 ≤ 4 * ν * Real.exp (-Lam τ) := by positivity
          nlinarith
        linarith
      have h2 := mul_le_mul_of_nonneg_left h1 (le_of_lt (Real.exp_pos (Lam τ)))
      have hcancel : Real.exp (Lam τ) * (Real.exp (-Lam τ) * (v₀ + 4 * ν * τ)) = v₀ + 4 * ν * τ := by
        rw [← mul_assoc, ← Real.exp_add, add_neg_cancel, Real.exp_zero, one_mul]
      linarith
    have hdiv : (v₀ + 4 * ν * τ) / v₁ ≤ Real.exp (Lam τ) := (div_le_iff₀ hv₁).mpr hmul_exp
    have hlog := Real.log_le_log (by positivity) hdiv
    rwa [Real.log_exp] at hlog

/-- **Theorem 99 (`tidal_magic_angle_detuning_and_two_generation_handoff_dichotomy`).**
Basis-free uniaxial magic-angle detuning law `η_tidal = P₂(√c) = (3c - 1)/2` (`c_* = 1/3`),
exact `S²` zero average & compressive solid-angle majority (`1/√3 > 1/2`), stretch-then-compress
Viscous Memory Quenching (`v(t_*) > v₀ + 4ν t_*`) with cosine-detuning witness, constructive
multi-generation handoff finite-time blowup where every individual tube still quenches, and
exact viscous surcharge (`V_max` + unconditional non-negative-stretching) & minimum duty cycle. -/
theorem tidal_magic_angle_detuning_and_two_generation_handoff_dichotomy :
    -- Part 99(a): Basis-free magic-angle detuning law & isotropic S² zero-average theorem
    ((∀ (a : ℝ) (e : Vec3), 0 < a → vecSqNorm e = 1 →
        let T := uniaxialTideMat a e
        let Pi_harm := -T
        Tᵀ = T ∧ T.trace = 0 ∧ hsNormSq T = 6 * a ^ 2 ∧ Real.sqrt (hsNormSq T) = Real.sqrt 6 * a ∧
        (∀ ω : Vec3, 0 < invW2 ω →
          let W₂ := invW2 ω
          let c := (vecDot ω e) ^ 2 / W₂
          let η_tidal := (-2 * quadForm ω Pi_harm) /
            (2 * Real.sqrt (2 / 3 : ℝ) * W₂ * Real.sqrt (hsNormSq T))
          0 ≤ c ∧ c ≤ 1 ∧
          -2 * quadForm ω Pi_harm = 2 * a * W₂ * (3 * c - 1) ∧
          η_tidal = legendreP2Sq c ∧
          -(1 / 2 : ℝ) ≤ η_tidal ∧ η_tidal ≤ 1 ∧
          (0 < η_tidal ↔ 1 / 3 < c) ∧
          (η_tidal = 0 ↔ c = 1 / 3) ∧
          (η_tidal < 0 ↔ c < 1 / 3) ∧
          HasDerivAt legendreP2Sq (3 / 2 : ℝ) c)) ∧
      ((Real.cos (Real.arccos (1 / Real.sqrt 3))) ^ 2 = 1 / 3 ∧
        legendreP2Sq (1 / 3 : ℝ) = 0 ∧
        (∫ μ in (0 : ℝ)..1, legendreP2Sq (μ ^ 2)) = 0 ∧
        (1 / 2 : ℝ) * (∫ μ in (-1 : ℝ)..1, legendreP2Sq (μ ^ 2)) = 0 ∧
        (∀ T : Mat3, Tᵀ = T → T.trace = 0 →
          (1 / (4 * Real.pi)) *
            ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
              quadForm ![Real.sqrt (1 - μ ^ 2) * Real.cos φ,
                         Real.sqrt (1 - μ ^ 2) * Real.sin φ, μ] T = 0) ∧
        1 - 1 / Real.sqrt 3 < 1 / 2 ∧
        (1 / 2 : ℝ) < 1 / Real.sqrt 3)) ∧
    -- Part 99(b): Constructive Duhamel & stretch-then-compress Viscous Memory Quenching
    ((∀ (ν v₀ t_star : ℝ) (lam_s v Lam : ℝ → ℝ),
        0 < ν → 0 < v₀ → 0 < t_star →
        Continuous lam_s → v 0 = v₀ → Lam 0 = 0 →
        (∀ t ∈ Set.Icc (0 : ℝ) t_star,
          HasDerivAt Lam (lam_s t) t ∧ HasDerivAt v (4 * ν - lam_s t * v t) t) →
        v t_star = Real.exp (-Lam t_star) * v₀ +
          4 * ν * ∫ s in (0 : ℝ)..t_star, Real.exp (Lam s - Lam t_star)) ∧
      (∀ (ν v₀ : ℝ) (lam_s Lam : ℝ → ℝ),
        Lam 0 = 0 → (∀ s : ℝ, HasDerivAt Lam (lam_s s) s) →
        duhamelTubeVar ν v₀ Lam 0 = v₀ ∧
        ∀ t : ℝ, HasDerivAt (duhamelTubeVar ν v₀ Lam)
          (4 * ν - lam_s t * duhamelTubeVar ν v₀ Lam t) t) ∧
      (∀ (ν v₀ t_det t_star : ℝ) (lam_s v Lam : ℝ → ℝ),
        0 < ν → 0 < v₀ → 0 < t_det → t_det < t_star →
        Continuous lam_s → v 0 = v₀ → Lam 0 = 0 →
        (∀ t ∈ Set.Icc (0 : ℝ) t_star,
          HasDerivAt Lam (lam_s t) t ∧ HasDerivAt v (4 * ν - lam_s t * v t) t) →
        (∀ t ∈ Set.Icc (0 : ℝ) t_det, 0 ≤ lam_s t) →
        (∀ t ∈ Set.Icc t_det t_star, lam_s t ≤ 0) →
        0 < Lam t_det → Lam t_star ≤ 0 →
        (∀ s ∈ Set.Icc (0 : ℝ) t_star, 0 ≤ Lam s - Lam t_star) ∧
        0 < Lam t_det - Lam t_star ∧
        Real.exp (-Lam t_star) * v₀ + 4 * ν * t_star +
            4 * ν * (∫ s in (0 : ℝ)..t_star, (Lam s - Lam t_star)) ≤ v t_star ∧
        v₀ + 4 * ν * t_star < v t_star ∧
        (∀ Γ₀ : ℝ, 0 < Γ₀ →
          Γ₀ / (Real.pi * v t_star) < Γ₀ / (Real.pi * (v₀ + 4 * ν * t_star)) ∧
          Γ₀ / (Real.pi * (v₀ + 4 * ν * t_star)) < Γ₀ / (Real.pi * v₀))) ∧
      (∀ (A ω₀ ν v₀ : ℝ), 0 < A → 0 < ω₀ → 0 < ν → 0 < v₀ →
        let Lam := rotatingTideCumStrain A ω₀
        let v := duhamelTubeVar ν v₀ Lam
        v₀ + 4 * ν * (Real.pi / ω₀) + 8 * ν * A / ω₀ ^ 2 ≤ v (Real.pi / ω₀) ∧
        v₀ + 4 * ν * (Real.pi / ω₀) < v (Real.pi / ω₀))) ∧
    -- Part 99(c): Constructive multi-generation handoff escape (finite T_∞, every tube quenches!)
    (∀ (G ν v₀ Γ₀ : ℝ), 1 < G → 0 < ν → 0 < v₀ → 0 < Γ₀ →
      let τ₀ := v₀ / (8 * G * ν)
      let dt : ℕ → ℝ := handoffStepTime G ν v₀
      let T_cum : ℕ → ℝ := fun n => ∑ k ∈ Finset.range n, dt k
      let ω_n : ℕ → ℝ := fun n => Real.pi / (6 * dt n)
      let A_n : ℕ → ℝ := fun n => 2 * ω_n n * Real.log (2 * G)
      let v_init : ℕ → ℝ := handoffVarInit G ν v₀
      let v_tube : ℕ → ℝ → ℝ := handoffTubeVar G ν v₀
      (∀ n : ℕ, 0 < v_init n ∧
        ∀ s : ℝ, HasDerivAt (v_tube n) (4 * ν - A_n n * Real.cos (ω_n n * s) * v_tube n s) s) ∧
      (∀ n : ℕ, T_cum n = τ₀ * (1 - (1 / G) ^ n) / (1 - 1 / G) ∧
        T_cum n < (G / (G - 1)) * τ₀) ∧
      Tendsto T_cum atTop (nhds ((G / (G - 1)) * τ₀)) ∧
      (∀ n : ℕ, v_init n + 4 * ν * (6 * dt n) < v_tube n (6 * dt n)) ∧
      (∀ n : ℕ, v_init n ≤ v₀ / G ^ n ∧
        G ^ n * (Γ₀ / (Real.pi * v₀)) ≤ Γ₀ / (Real.pi * v_init n)) ∧
      Tendsto v_init atTop (nhds 0) ∧
      Tendsto (fun n : ℕ => Γ₀ / (Real.pi * v_init n)) atTop atTop) ∧
    -- Part 99(d): Unconditional log-dissipation identity, sharp V_max & Λ ≥ 0 surcharges, duty cycle
    (∀ (ν v₀ v₁ τ : ℝ) (lam_s v Lam : ℝ → ℝ),
      0 < ν → 0 < v₀ → 0 < v₁ → v₁ < v₀ → 0 < τ →
      Continuous lam_s → v 0 = v₀ → v τ = v₁ → Lam 0 = 0 →
      (∀ t ∈ Set.Icc (0 : ℝ) τ,
        0 < v t ∧ HasDerivAt v (4 * ν - lam_s t * v t) t ∧ HasDerivAt Lam (lam_s t) t) →
      Lam τ = Real.log (v₀ / v₁) + 4 * ν * ∫ s in (0 : ℝ)..τ, (v s)⁻¹ ∧
      (∀ V_max : ℝ, 0 < V_max → (∀ s ∈ Set.Icc (0 : ℝ) τ, v s ≤ V_max) → v₁ < V_max →
        Real.log (v₀ / v₁) + 4 * ν * τ / V_max < Lam τ ∧
        (∀ M_pos f_align : ℝ, 0 < M_pos → Lam τ ≤ f_align * M_pos * τ →
          (Real.log (v₀ / v₁) + 4 * ν * τ / V_max) / (M_pos * τ) < f_align)) ∧
      ((∀ s ∈ Set.Icc (0 : ℝ) τ, v s ≤ v₀) →
        Real.log (v₀ / v₁) + 4 * ν * τ / v₀ < Lam τ) ∧
      ((∀ s ∈ Set.Icc (0 : ℝ) τ, 0 ≤ Lam s) →
        Real.log ((v₀ + 4 * ν * τ) / v₁) ≤ Lam τ)) :=
  ⟨thm99_part_a, thm99_part_b, thm99_part_c, thm99_part_d⟩

-- ============================================================================
-- Theorem 100: Basis-Free Net Pressure-Braking Criterion & Relay Frontier Dichotomy
-- ============================================================================

private lemma tidalAlignEff_props (P0 : Mat3) (ω : Vec3) (hPsym : P0ᵀ = P0) (hPtr : P0.trace = 0) :
    |tidalAlignEff P0 ω| ≤ 1 ∧
    -2 * quadForm ω P0 =
      2 * Real.sqrt (2 / 3 : ℝ) * tidalAlignEff P0 ω * Real.sqrt (hsNormSq P0) * invW2 ω := by
  have h95b := (basis_free_tidal_alignment_and_o3_invariant_energy_barrier.2.1.1 P0 ω hPsym hPtr).2
  unfold tidalAlignEff
  dsimp only
  split_ifs with hzero
  · refine ⟨by norm_num, ?_⟩
    rcases hzero with hW | hP
    · have hω0 : ω = 0 := (m36_vecSqNorm_eq_zero_iff ω).mp hW
      subst hω0
      simp [quadForm, invW2, vecSqNorm]
    · have hP0 : hsNormSq P0 = 0 := by
        have hsq := Real.sq_sqrt (hsNormSq_nonneg P0)
        rw [hP] at hsq; linarith
      have hPm : P0 = 0 := (m36_hsNormSq_eq_zero_iff P0).mp hP0
      subst hPm
      simp [quadForm]
  · push Not at hzero
    have hW_pos : 0 < invW2 ω := lt_of_le_of_ne
      (by simp only [invW2, vecSqNorm, Fin.sum_univ_three]; positivity) (Ne.symm hzero.1)
    have hP_pos : 0 < Real.sqrt (hsNormSq P0) := lt_of_le_of_ne (Real.sqrt_nonneg _) (Ne.symm hzero.2)
    have hden_pos : 0 < 2 * Real.sqrt (2 / 3 : ℝ) * invW2 ω * Real.sqrt (hsNormSq P0) := by positivity
    have hden_ne : 2 * Real.sqrt (2 / 3 : ℝ) * invW2 ω * Real.sqrt (hsNormSq P0) ≠ 0 :=
      ne_of_gt hden_pos
    refine ⟨?_, ?_⟩
    · rw [abs_div, abs_of_pos hden_pos, div_le_one hden_pos, abs_mul, abs_neg, abs_of_pos (by norm_num)]
      linarith
    · field_simp [hden_ne]

private lemma thm100_part_a :
    (∀ (S P_loc0 P_harm0 : Mat3) (ω : Vec3),
      Sᵀ = S → S.trace = 0 →
      P_loc0ᵀ = P_loc0 → P_loc0.trace = 0 →
      P_harm0ᵀ = P_harm0 → P_harm0.trace = 0 →
      let A := S + skewOfOmega ω
      let Q := invQ A
      let W₂ := invW2 ω
      let Pi := ((2 / 3 : ℝ) * Q) • (1 : Mat3) + P_loc0 + P_harm0
      let η_loc := tidalAlignEff P_loc0 ω
      let η_harm := tidalAlignEff P_harm0 ω;
      -2 * quadForm ω Pi = netPressForcing S P_loc0 P_harm0 ω ∧
      |η_loc| ≤ 1 ∧ |η_harm| ≤ 1 ∧
      -2 * quadForm ω P_loc0 = 2 * Real.sqrt (2 / 3 : ℝ) * η_loc * Real.sqrt (hsNormSq P_loc0) * W₂ ∧
      -2 * quadForm ω P_harm0 = 2 * Real.sqrt (2 / 3 : ℝ) * η_harm * Real.sqrt (hsNormSq P_harm0) * W₂ ∧
      (0 < Q → 0 < W₂ →
        pressCancelRatio S P_loc0 P_harm0 ω =
          (η_loc * Real.sqrt (hsNormSq P_loc0) + η_harm * Real.sqrt (hsNormSq P_harm0)) /
            (Real.sqrt (2 / 3 : ℝ) * Q) ∧
        netPressForcing S P_loc0 P_harm0 ω =
          -(4 / 3 : ℝ) * Q * W₂ * (1 - pressCancelRatio S P_loc0 P_harm0 ω) ∧
        (η_loc * Real.sqrt (hsNormSq P_loc0) + η_harm * Real.sqrt (hsNormSq P_harm0) <
            Real.sqrt (2 / 3 : ℝ) * Q ↔ pressCancelRatio S P_loc0 P_harm0 ω < 1) ∧
        (pressCancelRatio S P_loc0 P_harm0 ω < 1 ↔ 0 < 1 - pressCancelRatio S P_loc0 P_harm0 ω) ∧
        (0 < 1 - pressCancelRatio S P_loc0 P_harm0 ω ↔ netPressForcing S P_loc0 P_harm0 ω < 0) ∧
        (Real.sqrt (hsNormSq P_loc0) + Real.sqrt (hsNormSq P_harm0) < Real.sqrt (2 / 3 : ℝ) * Q →
          netPressForcing S P_loc0 P_harm0 ω < 0))) ∧
    (∀ (R S P_loc0 P_harm0 : Mat3) (ω : Vec3) (σ : ℝ),
      Rᵀ * R = 1 → σ ^ 2 = 1 → Sᵀ = S →
      let S' := R * S * Rᵀ
      let P_loc' := R * P_loc0 * Rᵀ
      let P_harm' := R * P_harm0 * Rᵀ
      let ω' := σ • (R *ᵥ ω)
      tidalAlignEff P_loc' ω' = tidalAlignEff P_loc0 ω ∧
      tidalAlignEff P_harm' ω' = tidalAlignEff P_harm0 ω ∧
      netPressForcing S' P_loc' P_harm' ω' = netPressForcing S P_loc0 P_harm0 ω ∧
      pressCancelRatio S' P_loc' P_harm' ω' = pressCancelRatio S P_loc0 P_harm0 ω ∧
      enstrophyAccelTotal S' P_loc' P_harm' ω' = enstrophyAccelTotal S P_loc0 P_harm0 ω) := by
  refine ⟨?_, ?_⟩
  · intro S P_loc0 P_harm0 ω _ _ hPlsym hPltr hPhsym hPhtr
    have hloc := tidalAlignEff_props P_loc0 ω hPlsym hPltr
    have hharm := tidalAlignEff_props P_harm0 ω hPhsym hPhtr
    have hPi : -2 * quadForm ω (((2 / 3 : ℝ) * invQ (S + skewOfOmega ω)) • (1 : Mat3) + P_loc0 + P_harm0) =
        netPressForcing S P_loc0 P_harm0 ω := by
      simp only [netPressForcing, quadForm, invW2, vecSqNorm, Matrix.add_apply, Matrix.smul_apply,
        Matrix.one_apply_eq, Matrix.one_apply_ne, ne_eq, Fin.reduceEq, not_false_eq_true,
        smul_eq_mul, Fin.sum_univ_three]
      ring
    refine ⟨hPi, hloc.1, hharm.1, hloc.2, hharm.2, ?_⟩
    intro hQ hW2
    set Q := invQ (S + skewOfOmega ω)
    set W₂ := invW2 ω
    set η_loc := tidalAlignEff P_loc0 ω
    set η_harm := tidalAlignEff P_harm0 ω
    have hquad_add : quadForm ω (P_loc0 + P_harm0) = quadForm ω P_loc0 + quadForm ω P_harm0 := by
      simp only [quadForm, Matrix.add_apply, Fin.sum_univ_three]; ring
    have hsq23 : Real.sqrt (2 / 3 : ℝ) ^ 2 = 2 / 3 := Real.sq_sqrt (by norm_num)
    have hsq23_pos : 0 < Real.sqrt (2 / 3 : ℝ) := Real.sqrt_pos.mpr (by norm_num)
    have hsq23_ne : Real.sqrt (2 / 3 : ℝ) ≠ 0 := ne_of_gt hsq23_pos
    have hQne : Q ≠ 0 := ne_of_gt hQ
    have hW2ne : W₂ ≠ 0 := ne_of_gt hW2
    have hchi : pressCancelRatio S P_loc0 P_harm0 ω =
        (η_loc * Real.sqrt (hsNormSq P_loc0) + η_harm * Real.sqrt (hsNormSq P_harm0)) /
          (Real.sqrt (2 / 3 : ℝ) * Q) := by
      unfold pressCancelRatio
      change (-2 * quadForm ω (P_loc0 + P_harm0)) / ((4 / 3 : ℝ) * Q * W₂) = _
      rw [hquad_add]
      have hnum : -2 * (quadForm ω P_loc0 + quadForm ω P_harm0) =
          2 * Real.sqrt (2 / 3 : ℝ) * W₂ *
            (η_loc * Real.sqrt (hsNormSq P_loc0) + η_harm * Real.sqrt (hsNormSq P_harm0)) := by
        linarith [hloc.2, hharm.2]
      rw [hnum]
      field_simp [hQne, hW2ne, hsq23_ne]
      rw [hsq23]; ring
    have hnet : netPressForcing S P_loc0 P_harm0 ω =
        -(4 / 3 : ℝ) * Q * W₂ * (1 - pressCancelRatio S P_loc0 P_harm0 ω) := by
      unfold netPressForcing pressCancelRatio
      change -(4 / 3 : ℝ) * Q * W₂ - 2 * quadForm ω P_loc0 - 2 * quadForm ω P_harm0 =
        -(4 / 3 : ℝ) * Q * W₂ * (1 - (-2 * quadForm ω (P_loc0 + P_harm0)) / ((4 / 3 : ℝ) * Q * W₂))
      rw [hquad_add]
      field_simp [hQne, hW2ne]; ring
    have hiff1 : η_loc * Real.sqrt (hsNormSq P_loc0) + η_harm * Real.sqrt (hsNormSq P_harm0) <
        Real.sqrt (2 / 3 : ℝ) * Q ↔ pressCancelRatio S P_loc0 P_harm0 ω < 1 := by
      rw [hchi, div_lt_one (mul_pos hsq23_pos hQ)]
    have hiff2 : pressCancelRatio S P_loc0 P_harm0 ω < 1 ↔
        0 < 1 - pressCancelRatio S P_loc0 P_harm0 ω := by
      constructor <;> intro h <;> linarith
    have hiff3 : 0 < 1 - pressCancelRatio S P_loc0 P_harm0 ω ↔
        netPressForcing S P_loc0 P_harm0 ω < 0 := by
      rw [hnet]
      have hfac : 0 < (4 / 3 : ℝ) * Q * W₂ := by positivity
      constructor <;> intro h <;> nlinarith
    refine ⟨hchi, hnet, hiff1, hiff2, hiff3, ?_⟩
    intro hsum_lt
    have h1 : η_loc * Real.sqrt (hsNormSq P_loc0) ≤ Real.sqrt (hsNormSq P_loc0) := by
      have hle1 : η_loc ≤ 1 := (abs_le.mp hloc.1).2
      nlinarith [Real.sqrt_nonneg (hsNormSq P_loc0)]
    have h2 : η_harm * Real.sqrt (hsNormSq P_harm0) ≤ Real.sqrt (hsNormSq P_harm0) := by
      have hle1 : η_harm ≤ 1 := (abs_le.mp hharm.1).2
      nlinarith [Real.sqrt_nonneg (hsNormSq P_harm0)]
    exact hiff3.mp (hiff2.mp (hiff1.mp (by linarith)))
  · intro R S P_loc0 P_harm0 ω σ hR hσ hSsym
    have h95o3 := basis_free_tidal_alignment_and_o3_invariant_energy_barrier.1.2
      R S P_loc0 P_harm0 ω σ hR hσ
    have hRRt : R * Rᵀ = 1 := m36_ortho_mul_transpose hR
    have hdot : ∀ u : Vec3, vecSqNorm (R *ᵥ u) = vecSqNorm u := by
      intro u
      have h1 : vecSqNorm (R *ᵥ u) = dotProduct (R *ᵥ u) (R *ᵥ u) := by
        simp only [vecSqNorm, dotProduct, Fin.sum_univ_three]; ring
      have h2 : vecSqNorm u = dotProduct u u := by
        simp only [vecSqNorm, dotProduct, Fin.sum_univ_three]; ring
      rw [h1, h2, Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, Matrix.mulVec_mulVec, hR,
        Matrix.one_mulVec]
    have hW2_inv : invW2 (σ • (R *ᵥ ω)) = invW2 ω := by
      have hsc : vecSqNorm (σ • (R *ᵥ ω)) = σ ^ 2 * vecSqNorm (R *ᵥ ω) := by
        simp only [vecSqNorm, Pi.smul_apply, smul_eq_mul, Fin.sum_univ_three]; ring
      simp only [invW2, hsc, hσ, one_mul, hdot]
    have hhs_inv : ∀ M : Mat3, hsNormSq (R * M * Rᵀ) = hsNormSq M :=
      fun M => (thm97_part_d.1 R M M M hR).1
    have hSsym' : (R * S * Rᵀ)ᵀ = R * S * Rᵀ := by
      simp only [Matrix.transpose_mul, Matrix.transpose_transpose, hSsym, Matrix.mul_assoc]
    have hinvS2_inv : invS2 (R * S * Rᵀ) = invS2 S := by
      have h1 : invS2 (R * S * Rᵀ) = hsNormSq (R * S * Rᵀ) := by
        simp only [invS2, hsNormSq, hsInner, hSsym']
      have h2 : invS2 S = hsNormSq S := by simp only [invS2, hsNormSq, hsInner, hSsym]
      rw [h1, h2, hhs_inv]
    have hQ_inv : invQ (R * S * Rᵀ + skewOfOmega (σ • (R *ᵥ ω))) = invQ (S + skewOfOmega ω) := by
      have hsym_eq : ∀ (M : Mat3) (v : Vec3), Mᵀ = M →
          2 * invQ (M + skewOfOmega v) = (1 / 2 : ℝ) * invW2 v - invS2 M := by
        intro M v hMsym
        have h1 := (thm97_part_a (M + skewOfOmega v)).2.2.2.1
        have hsym_part : sym3 (M + skewOfOmega v) = M := by
          obtain ⟨m10, m20, m21⟩ := m36_mat3_sym_entries hMsym
          ext i j; fin_cases i <;> fin_cases j <;>
            simp [sym3, PressureHessianVieillefosseAndSelfDecompression.symPart, skewOfOmega,
              m10, m20, m21] <;> ring
        have hvort_part : vortVec (M + skewOfOmega v) = v := by
          obtain ⟨m10, m20, m21⟩ := m36_mat3_sym_entries hMsym
          ext i; fin_cases i <;> simp [vortVec, skewOfOmega, m10, m20, m21] <;> ring
        rw [hsym_part, hvort_part] at h1
        exact h1
      have h1 := hsym_eq (R * S * Rᵀ) (σ • (R *ᵥ ω)) hSsym'
      have h2 := hsym_eq S ω hSsym
      rw [hW2_inv, hinvS2_inv] at h1
      linarith
    have hI2_inv : invI2 (R * S * Rᵀ) (σ • (R *ᵥ ω)) = invI2 S ω := by
      have hvec : (R * S * Rᵀ) *ᵥ (σ • (R *ᵥ ω)) = σ • (R *ᵥ (S *ᵥ ω)) := by
        rw [Matrix.mulVec_smul]
        congr 1
        rw [Matrix.mulVec_mulVec]
        calc ((R * S * Rᵀ) * R) *ᵥ ω = ((R * S) * (Rᵀ * R)) *ᵥ ω := by simp only [Matrix.mul_assoc]
          _ = (R * S) *ᵥ ω := by rw [hR, Matrix.mul_one]
          _ = R *ᵥ (S *ᵥ ω) := by rw [Matrix.mulVec_mulVec]
      simp only [invI2, hvec]
      have hsc : vecSqNorm (σ • (R *ᵥ (S *ᵥ ω))) = σ ^ 2 * vecSqNorm (R *ᵥ (S *ᵥ ω)) := by
        simp only [vecSqNorm, Pi.smul_apply, smul_eq_mul, Fin.sum_univ_three]; ring
      rw [hsc, hσ, one_mul, hdot]
    have hqloc := h95o3.1
    have hqharm := h95o3.2.1
    have hqsum : quadForm (σ • (R *ᵥ ω)) (R * P_loc0 * Rᵀ + R * P_harm0 * Rᵀ) =
        quadForm ω (P_loc0 + P_harm0) := by
      have hadd : ∀ (v : Vec3) (X Y : Mat3), quadForm v (X + Y) = quadForm v X + quadForm v Y := by
        intro v X Y; simp only [quadForm, Matrix.add_apply, Fin.sum_univ_three]; ring
      rw [hadd, hadd, hqloc, hqharm]
    refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · simp only [tidalAlignEff, hW2_inv, hhs_inv, hqloc]
    · simp only [tidalAlignEff, hW2_inv, hhs_inv, hqharm]
    · simp only [netPressForcing, hQ_inv, hW2_inv, hqloc, hqharm]
    · simp only [pressCancelRatio, hQ_inv, hW2_inv, hqsum]
    · simp only [enstrophyAccelTotal, netPressForcing, hI2_inv, hQ_inv, hW2_inv, hqloc, hqharm]

private lemma thm100_part_b :
    let ω := scaleSepOmega
    let P_loc0 := scaleSepPloc0
    let P_harm0 := scaleSepPharm0
    (P_loc0ᵀ = P_loc0 ∧ P_loc0.trace = 0 ∧
      P_harm0ᵀ = P_harm0 ∧ P_harm0.trace = 0) ∧
    (∀ β : ℝ,
      let S := axisymTidalMat β
      let Q := invQ (S + skewOfOmega ω)
      let s := Q / ((1 / 2 : ℝ) * invW2 ω)
      Sᵀ = S ∧ S.trace = 0 ∧
      Q = 36 - 3 * β ^ 2 ∧
      (β ^ 2 < 12 →
        0 < Q ∧
        s = (12 - β ^ 2) / 24 ∧
        0 < s ∧ s ≤ 1 / 2 ∧
        pressCancelRatio S P_loc0 P_harm0 ω = 7 / (16 * s) ∧
        (pressCancelRatio S P_loc0 P_harm0 ω < 1 ∧ netPressForcing S P_loc0 P_harm0 ω < 0 ↔
          7 / 16 < s) ∧
        (1 < pressCancelRatio S P_loc0 P_harm0 ω ∧ 0 < netPressForcing S P_loc0 P_harm0 ω ↔
          s < 7 / 16))) ∧
    (let S1 := axisymTidalMat 1
     invQ (S1 + skewOfOmega ω) = 33 ∧
     invQ (S1 + skewOfOmega ω) / ((1 / 2 : ℝ) * invW2 ω) = 11 / 24 ∧
     pressCancelRatio S1 P_loc0 P_harm0 ω = 21 / 22 ∧
     1 - pressCancelRatio S1 P_loc0 P_harm0 ω = 1 / 22 ∧
     (23 / 1000 : ℝ) < 1 - pressCancelRatio S1 P_loc0 P_harm0 ω ∧
     1 - pressCancelRatio S1 P_loc0 P_harm0 ω < 51 / 1000 ∧
     netPressForcing S1 P_loc0 P_harm0 ω = -288 ∧
     netPressForcing S1 P_loc0 P_harm0 ω < 0) ∧
    (let S3 := axisymTidalMat 3
     invQ (S3 + skewOfOmega ω) = 9 ∧
     invQ (S3 + skewOfOmega ω) / ((1 / 2 : ℝ) * invW2 ω) = 1 / 8 ∧
     pressCancelRatio S3 P_loc0 P_harm0 ω = 7 / 2 ∧
     netPressForcing S3 P_loc0 P_harm0 ω = 4320 ∧
     0 < netPressForcing S3 P_loc0 P_harm0 ω ∧
     Tendsto (fun s : ℝ => 7 / (16 * s)) (nhdsWithin 0 (Set.Ioi 0)) atTop) := by
  have hW2 : invW2 scaleSepOmega = 144 := by
    simp [invW2, vecSqNorm, scaleSepOmega, Fin.sum_univ_three]; norm_num
  have hqloc : quadForm scaleSepOmega scaleSepPloc0 = 144 := by
    simp [quadForm, scaleSepOmega, scaleSepPloc0, Fin.sum_univ_three]; norm_num
  have hqharm : quadForm scaleSepOmega scaleSepPharm0 = -3168 := by
    simp [quadForm, scaleSepOmega, scaleSepPharm0, Fin.sum_univ_three]; norm_num
  have hqsum : quadForm scaleSepOmega (scaleSepPloc0 + scaleSepPharm0) = -3024 := by
    simp [quadForm, scaleSepOmega, scaleSepPloc0, scaleSepPharm0, Fin.sum_univ_three]; norm_num
  have hQ_eq : ∀ β : ℝ, invQ (axisymTidalMat β + skewOfOmega scaleSepOmega) = 36 - 3 * β ^ 2 := by
    intro β
    simp [invQ, axisymTidalMat, skewOfOmega, scaleSepOmega, Matrix.trace, Matrix.diag,
      Matrix.mul_apply, Fin.sum_univ_three]
    ring
  have hchi_eq : ∀ β : ℝ, β ^ 2 < 12 →
      pressCancelRatio (axisymTidalMat β) scaleSepPloc0 scaleSepPharm0 scaleSepOmega =
        7 / (16 * ((36 - 3 * β ^ 2) / ((1 / 2 : ℝ) * 144))) := by
    intro β hβ
    unfold pressCancelRatio
    rw [hQ_eq β, hW2, hqsum]
    have hne : 12 - β ^ 2 ≠ 0 := by linarith
    field_simp [hne]; ring
  have hnet_eq : ∀ β : ℝ,
      netPressForcing (axisymTidalMat β) scaleSepPloc0 scaleSepPharm0 scaleSepOmega =
        -4 * (12 - β ^ 2) * 144 + 6048 := by
    intro β
    unfold netPressForcing
    rw [hQ_eq β, hW2, hqloc, hqharm]; ring
  refine ⟨?_, ?_, ?_, ?_⟩
  · refine ⟨?_, ?_, ?_, ?_⟩
    · ext i j; fin_cases i <;> fin_cases j <;> simp [scaleSepPloc0]
    · simp [scaleSepPloc0, Fin.sum_univ_three]; norm_num
    · ext i j; fin_cases i <;> fin_cases j <;> simp [scaleSepPharm0]
    · simp [scaleSepPharm0, Fin.sum_univ_three]; norm_num
  · intro β
    refine ⟨?_, ?_, hQ_eq β, ?_⟩
    · ext i j; fin_cases i <;> fin_cases j <;> simp [axisymTidalMat]
    · simp [axisymTidalMat, Fin.sum_univ_three]; ring
    · intro hβ
      have hQpos : 0 < 36 - 3 * β ^ 2 := by linarith
      have hs_eq : (36 - 3 * β ^ 2) / ((1 / 2 : ℝ) * 144) = (12 - β ^ 2) / 24 := by ring
      have hs_pos : 0 < (12 - β ^ 2) / 24 := by linarith
      have hs_le : (12 - β ^ 2) / 24 ≤ 1 / 2 := by nlinarith [sq_nonneg β]
      rw [hQ_eq β, hW2]
      have hchi := hchi_eq β hβ
      have hnet := hnet_eq β
      refine ⟨hQpos, hs_eq, by linarith, by linarith, hchi, ?_, ?_⟩
      · rw [hchi, hnet, hs_eq]
        have hpos16 : 0 < 16 * ((12 - β ^ 2) / 24) := by linarith
        rw [div_lt_one hpos16]
        constructor
        · intro ⟨h1, _⟩; linarith
        · intro hgt; exact ⟨by linarith, by linarith⟩
      · rw [hchi, hnet, hs_eq]
        have hpos16 : 0 < 16 * ((12 - β ^ 2) / 24) := by linarith
        rw [one_lt_div hpos16]
        constructor
        · intro ⟨h1, _⟩; linarith
        · intro hlt; exact ⟨by linarith, by linarith⟩
  · dsimp only
    have h1 := hchi_eq 1 (by norm_num)
    have hn1 := hnet_eq 1
    rw [hQ_eq 1, hW2, h1, hn1]
    norm_num
  · dsimp only
    have h3 := hchi_eq 3 (by norm_num)
    have hn3 := hnet_eq 3
    rw [hQ_eq 3, hW2, h3, hn3]
    refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, ?_⟩
    have hrw : (fun s : ℝ => 7 / (16 * s)) = fun s => (7 / 16 : ℝ) * s⁻¹ := by
      funext s; ring
    rw [hrw]
    exact Tendsto.const_mul_atTop (by norm_num : (0 : ℝ) < 7 / 16) tendsto_inv_nhdsGT_zero

private lemma thm100_part_c :
    (∀ (S P_loc0 P_harm0 : Mat3) (ω : Vec3),
      Sᵀ = S → S.trace = 0 →
      P_loc0ᵀ = P_loc0 → P_loc0.trace = 0 →
      P_harm0ᵀ = P_harm0 → P_harm0.trace = 0 →
      0 < invW2 ω →
      let Q := invQ (S + skewOfOmega ω)
      let S₂ := invS2 S
      let W₂ := invW2 ω
      let η_loc := tidalAlignEff P_loc0 ω
      let η_harm := tidalAlignEff P_harm0 ω
      enstrophyAccelTotal S P_loc0 P_harm0 ω ≤
        (2 / 3 : ℝ) * W₂ *
          (2 * S₂ + Real.sqrt 6 * (η_loc * Real.sqrt (hsNormSq P_loc0) +
            η_harm * Real.sqrt (hsNormSq P_harm0)) - 2 * Q) ∧
      (2 / 3 : ℝ) * W₂ *
          (2 * S₂ + Real.sqrt 6 * (η_loc * Real.sqrt (hsNormSq P_loc0) +
            η_harm * Real.sqrt (hsNormSq P_harm0)) - 2 * Q) =
        (2 / 3 : ℝ) * W₂ *
          (3 * S₂ + Real.sqrt 6 * (η_loc * Real.sqrt (hsNormSq P_loc0) +
            η_harm * Real.sqrt (hsNormSq P_harm0)) - (1 / 2 : ℝ) * W₂) ∧
      (2 * S₂ + Real.sqrt 6 * (η_loc * Real.sqrt (hsNormSq P_loc0) +
          η_harm * Real.sqrt (hsNormSq P_harm0)) < 2 * Q →
        enstrophyAccelTotal S P_loc0 P_harm0 ω < 0)) ∧
    (let S := axisymTidalMat 1
     let ω : Vec3 := ![0, 0, 10]
     let P_loc0 : Mat3 := 0
     let P_harm0 : Mat3 := -(16 / 3 : ℝ) • axisymTidalMat 1
     let Q := invQ (S + skewOfOmega ω)
     Sᵀ = S ∧ S.trace = 0 ∧
     P_harm0ᵀ = P_harm0 ∧ P_harm0.trace = 0 ∧
     2 * Q = 44 ∧
     2 * invS2 S + Real.sqrt 6 *
       (tidalAlignEff P_loc0 ω * Real.sqrt (hsNormSq P_loc0) +
        tidalAlignEff P_harm0 ω * Real.sqrt (hsNormSq P_harm0)) = 44 ∧
     enstrophyAccelTotal S P_loc0 P_harm0 ω = 0) := by
  refine ⟨?_, ?_⟩
  · intro S P_loc0 P_harm0 ω hSsym hStr hPlsym hPltr hPhsym hPhtr hW2
    have hI2 := (basis_free_tidal_alignment_and_o3_invariant_energy_barrier.2.2.1.1.1 S ω hSsym hStr).2.2.2.2
    have hloc := (tidalAlignEff_props P_loc0 ω hPlsym hPltr).2
    have hharm := (tidalAlignEff_props P_harm0 ω hPhsym hPhtr).2
    have hsqrt_id : 2 * Real.sqrt (2 / 3 : ℝ) = (2 / 3 : ℝ) * Real.sqrt 6 := by
      have h6 : Real.sqrt 6 = 3 * Real.sqrt (2 / 3 : ℝ) := by
        rw [show (6 : ℝ) = 3 ^ 2 * (2 / 3 : ℝ) by norm_num, Real.sqrt_mul (by norm_num),
          Real.sqrt_sq (by norm_num)]
      linarith
    have h2Q : 2 * invQ (S + skewOfOmega ω) = (1 / 2 : ℝ) * invW2 ω - invS2 S := by
      have h1 := (thm97_part_a (S + skewOfOmega ω)).2.2.2.1
      have hsym_part : sym3 (S + skewOfOmega ω) = S := by
        obtain ⟨s10, s20, s21⟩ := m36_mat3_sym_entries hSsym
        ext i j; fin_cases i <;> fin_cases j <;>
          simp [sym3, PressureHessianVieillefosseAndSelfDecompression.symPart, skewOfOmega,
            s10, s20, s21] <;> ring
      have hvort_part : vortVec (S + skewOfOmega ω) = ω := by
        obtain ⟨s10, s20, s21⟩ := m36_mat3_sym_entries hSsym
        ext i; fin_cases i <;> simp [vortVec, skewOfOmega, s10, s20, s21] <;> ring
      rw [hsym_part, hvort_part] at h1
      exact h1
    have hbound : enstrophyAccelTotal S P_loc0 P_harm0 ω ≤
        (2 / 3 : ℝ) * invW2 ω *
          (2 * invS2 S + Real.sqrt 6 *
            (tidalAlignEff P_loc0 ω * Real.sqrt (hsNormSq P_loc0) +
              tidalAlignEff P_harm0 ω * Real.sqrt (hsNormSq P_harm0)) -
            2 * invQ (S + skewOfOmega ω)) := by
      unfold enstrophyAccelTotal netPressForcing
      have hl' : -2 * quadForm ω P_loc0 =
          (2 / 3 : ℝ) * invW2 ω * (Real.sqrt 6 * (tidalAlignEff P_loc0 ω * Real.sqrt (hsNormSq P_loc0))) := by
        calc -2 * quadForm ω P_loc0
            = (2 * Real.sqrt (2 / 3 : ℝ)) * tidalAlignEff P_loc0 ω * Real.sqrt (hsNormSq P_loc0) * invW2 ω := hloc
          _ = ((2 / 3 : ℝ) * Real.sqrt 6) * tidalAlignEff P_loc0 ω * Real.sqrt (hsNormSq P_loc0) * invW2 ω := by
              rw [hsqrt_id]
          _ = _ := by ring
      have hh' : -2 * quadForm ω P_harm0 =
          (2 / 3 : ℝ) * invW2 ω * (Real.sqrt 6 * (tidalAlignEff P_harm0 ω * Real.sqrt (hsNormSq P_harm0))) := by
        calc -2 * quadForm ω P_harm0
            = (2 * Real.sqrt (2 / 3 : ℝ)) * tidalAlignEff P_harm0 ω * Real.sqrt (hsNormSq P_harm0) * invW2 ω := hharm
          _ = ((2 / 3 : ℝ) * Real.sqrt 6) * tidalAlignEff P_harm0 ω * Real.sqrt (hsNormSq P_harm0) * invW2 ω := by
              rw [hsqrt_id]
          _ = _ := by ring
      linarith
    have heq2 : (2 / 3 : ℝ) * invW2 ω *
        (2 * invS2 S + Real.sqrt 6 *
          (tidalAlignEff P_loc0 ω * Real.sqrt (hsNormSq P_loc0) +
            tidalAlignEff P_harm0 ω * Real.sqrt (hsNormSq P_harm0)) -
          2 * invQ (S + skewOfOmega ω)) =
        (2 / 3 : ℝ) * invW2 ω *
        (3 * invS2 S + Real.sqrt 6 *
          (tidalAlignEff P_loc0 ω * Real.sqrt (hsNormSq P_loc0) +
            tidalAlignEff P_harm0 ω * Real.sqrt (hsNormSq P_harm0)) -
          (1 / 2 : ℝ) * invW2 ω) := by
      rw [h2Q]; ring
    refine ⟨hbound, heq2, ?_⟩
    intro hlt
    have hfac : 0 < (2 / 3 : ℝ) * invW2 ω := by positivity
    nlinarith
  · let S : Mat3 := axisymTidalMat 1
    let ω : Vec3 := ![0, 0, 10]
    let P_harm0 : Mat3 := -(16 / 3 : ℝ) • axisymTidalMat 1
    have hSsym : Sᵀ = S := by ext i j; fin_cases i <;> fin_cases j <;> simp [S, axisymTidalMat]
    have hStr : S.trace = 0 := by simp [S, axisymTidalMat, Fin.sum_univ_three]; norm_num
    have hPhsym : P_harm0ᵀ = P_harm0 := by
      ext i j; fin_cases i <;> fin_cases j <;> simp [P_harm0, axisymTidalMat]
    have hPhtr : P_harm0.trace = 0 := by simp [P_harm0, axisymTidalMat, Fin.sum_univ_three]; norm_num
    have hS2 : invS2 S = 6 := by
      simp [invS2, S, axisymTidalMat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three]
      norm_num
    have hW2 : invW2 ω = 100 := by simp [invW2, vecSqNorm, ω, Fin.sum_univ_three]; norm_num
    have hI2 : invI2 S ω = 400 := by
      simp [invI2, vecSqNorm, S, axisymTidalMat, ω, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
      norm_num
    have hQ : invQ (S + skewOfOmega ω) = 22 := by
      simp [invQ, S, axisymTidalMat, skewOfOmega, ω, Matrix.trace, Matrix.diag, Matrix.mul_apply,
        Fin.sum_univ_three]
      norm_num
    have hq_harm : quadForm ω P_harm0 = -(3200 / 3 : ℝ) := by
      simp [quadForm, P_harm0, axisymTidalMat, ω, Fin.sum_univ_three]; norm_num
    have hhs_harm : hsNormSq P_harm0 = (16 / 3 : ℝ) ^ 2 * 6 := by
      simp [m36_hsNormSq_expand, P_harm0, axisymTidalMat]; norm_num
    have hsqrt_harm : Real.sqrt (hsNormSq P_harm0) = (16 / 3 : ℝ) * Real.sqrt 6 := by
      rw [hhs_harm, Real.sqrt_mul (by positivity), Real.sqrt_sq (by norm_num)]
    have hη_loc : tidalAlignEff (0 : Mat3) ω = 0 := by
      have h0 : hsNormSq (0 : Mat3) = 0 := by simp [m36_hsNormSq_expand]
      simp [tidalAlignEff, h0]
    have hη_harm : tidalAlignEff P_harm0 ω = 1 := by
      unfold tidalAlignEff
      rw [hW2, hsqrt_harm, hq_harm]
      have hne1 : (100 : ℝ) ≠ 0 := by norm_num
      have hne2 : (16 / 3 : ℝ) * Real.sqrt 6 ≠ 0 := by positivity
      have hnot : ¬ ((100 : ℝ) = 0 ∨ (16 / 3 : ℝ) * Real.sqrt 6 = 0) := by
        push Not; exact ⟨hne1, hne2⟩
      simp only [hnot, ↓reduceIte]
      have hmul : Real.sqrt (2 / 3 : ℝ) * Real.sqrt 6 = 2 := by
        rw [← Real.sqrt_mul (by norm_num : (0 : ℝ) ≤ 2 / 3),
          show (2 / 3 : ℝ) * 6 = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
      have hden : 2 * Real.sqrt (2 / 3 : ℝ) * 100 * ((16 / 3 : ℝ) * Real.sqrt 6) = 6400 / 3 := by
        calc 2 * Real.sqrt (2 / 3 : ℝ) * 100 * ((16 / 3 : ℝ) * Real.sqrt 6)
            = 2 * (Real.sqrt (2 / 3 : ℝ) * Real.sqrt 6) * 100 * (16 / 3 : ℝ) := by ring
          _ = 2 * 2 * 100 * (16 / 3 : ℝ) := by rw [hmul]
          _ = 6400 / 3 := by norm_num
      rw [hden]; norm_num
    have hsq6 : Real.sqrt 6 ^ 2 = 6 := Real.sq_sqrt (by norm_num)
    refine ⟨hSsym, hStr, hPhsym, hPhtr, by rw [hQ]; norm_num, ?_, ?_⟩
    · rw [hS2, hη_loc, hη_harm, hsqrt_harm]; nlinarith [hsq6]
    · unfold enstrophyAccelTotal netPressForcing
      have hq0 : quadForm ω (0 : Mat3) = 0 := by simp [quadForm]
      rw [hI2, hQ, hW2, hq0, hq_harm]; norm_num

private lemma thm100_part_d :
    ∀ (ν R₀ T : ℝ), 0 < ν → 0 < R₀ → 0 < T →
      let r : ℕ → ℝ := fun n => R₀ * (1 / 2 : ℝ) ^ n
      -- Gate 1 Failure: Summable CKN flux forces finite-generation breach of (45π/8) ν²
      (∀ (A : ℕ → ℝ) (S_tot : ℝ), 0 ≤ S_tot →
        (∀ N : ℕ, ∑ k ∈ Finset.range N, A (k + 1) ≤ S_tot) →
        ∃ n : ℕ, 1 ≤ n ∧ n ≤ Nat.floor (8 * S_tot / (45 * Real.pi * ν ^ 2)) + 1 ∧
          A n < (45 * Real.pi / 8) * ν ^ 2) ∧
      -- Gate 2 Failure: Sub-floor A₀ dissipation (< 72πν) forbids collapse tide across [t_n, t_{n+1}]
      (∀ (n : ℕ) (r_n : ℝ) (D_A0 : ℝ → ℝ) (T_A0 : ℝ → Mat3),
        0 < r_n →
        let t_n := dyadicCollapseTime T n
        let t_next := dyadicCollapseTime T (n + 1)
        3 * ν * (T - t_n) ≤ r_n ^ 2 →
        Continuous D_A0 →
        r_n⁻¹ * (∫ t in t_n..t_next, D_A0 t) < 72 * Real.pi * ν →
        ¬ (∀ t ∈ Set.Icc t_n t_next,
          (2 * Real.sqrt 6) / (T - t) ^ 2 ≤ Real.sqrt (hsNormSq (T_A0 t)) ∧
          Real.sqrt (hsNormSq (T_A0 t)) ≤ (Real.sqrt 6 / (4 * Real.pi * r_n ^ 3)) * D_A0 t)) ∧
      -- Gate 3 Failure: Sub-threshold relay (ρ_max < 1/2) forces geometric decay & Gate 1 breach
      (∀ (ρ_max : ℝ) (A : ℕ → ℝ), 0 < ρ_max → ρ_max < 1 / 2 →
        (45 * Real.pi / 8) * ν ^ 2 ≤ A 0 →
        (∀ n : ℕ, 0 ≤ A n ∧ A (n + 1) ≤ (2 * ρ_max) * A n) →
        Tendsto A atTop (nhds 0) ∧
        ∃ n : ℕ, A n < (45 * Real.pi / 8) * ν ^ 2) ∧
      -- Gate 4 Failure: Magic-angle detuning (c ≤ 1/3) is non-amplifying & stretch-then-compress quenches
      ((∀ c : ℝ, c ≤ 1 / 3 → legendreP2Sq c ≤ 0) ∧
        (∀ (v₀ t_det t_star : ℝ) (lam_s v Lam : ℝ → ℝ),
          0 < v₀ → 0 < t_det → t_det < t_star →
          Continuous lam_s → v 0 = v₀ → Lam 0 = 0 →
          (∀ t ∈ Set.Icc (0 : ℝ) t_star,
            HasDerivAt Lam (lam_s t) t ∧ HasDerivAt v (4 * ν - lam_s t * v t) t) →
          (∀ t ∈ Set.Icc (0 : ℝ) t_det, 0 ≤ lam_s t) →
          (∀ t ∈ Set.Icc t_det t_star, lam_s t ≤ 0) →
          0 < Lam t_det → Lam t_star ≤ 0 →
          v₀ + 4 * ν * t_star < v t_star)) ∧
      -- Honest Clay Frontier: Simultaneous 4-gate realization at finite energy, dissipation, & time
      (let A_star := 10 * Real.pi * ν ^ 2
       let E_ann_star := 72 * Real.pi * ν
       let ρ_star : ℝ := 1 / 2
       let c_star : ℝ := 1
       let dt : ℕ → ℝ := fun n => (3 / 4 : ℝ) * T * (1 / 4 : ℝ) ^ n
       (45 * Real.pi / 8) * ν ^ 2 < A_star ∧
       72 * Real.pi * ν ≤ E_ann_star ∧
       (1 / 2 : ℝ) ≤ ρ_star ∧
       (1 / 3 : ℝ) < c_star ∧
       legendreP2Sq c_star = 1 ∧ 0 < legendreP2Sq c_star ∧
       (∀ N : ℕ, ∑ n ∈ Finset.range N, r n * A_star < 2 * R₀ * A_star) ∧
       (∀ N : ℕ, ∑ n ∈ Finset.range N, ν * r n * E_ann_star < 2 * ν * R₀ * E_ann_star) ∧
       (∀ N : ℕ, ∑ n ∈ Finset.range N, dt n < T)) := by
  intro ν R₀ T hν hR₀ hT
  refine ⟨?_, ?_, ?_, ⟨?_, ?_⟩, ?_⟩
  · intro A S_tot hS hsum
    exact (tidal_collapse_ckn_flux_cost_and_multiscale_synchronization_barrier.2.2.1.2.2.2 ν A hν).2
      S_tot hS hsum
  · intro n r_n D_A0 T_A0 hr t_n t_next hcore hcontD hlt hall
    have hfl := thm98_part_a.2.1 T ν (2 * Real.sqrt 6) 3 r_n n D_A0 T_A0
      hT hν (by positivity) (by norm_num) hr hcore hcontD hall
    have h72 : annulusDissFloorA0 (2 * Real.sqrt 6) 3 ν = 72 * Real.pi * ν :=
      (thm98_part_a.2.2.2.1 3 ν).2.2.1
    dsimp only [t_n, t_next] at hlt
    dsimp only at hfl
    linarith
  · intro ρ_max A hρpos hρhalf hA0 hstep
    have h98b := thm98_part_b.2 ρ_max A (le_of_lt hρpos) hρhalf hstep
    have hAmin : 0 < (45 * Real.pi / 8) * ν ^ 2 := by positivity
    refine ⟨h98b.2.1, ?_⟩
    set n0 := Nat.floor (Real.log (A 0 / ((45 * Real.pi / 8) * ν ^ 2)) /
      Real.log (1 / (2 * ρ_max))) + 1
    have hlt : Real.log (A 0 / ((45 * Real.pi / 8) * ν ^ 2)) /
        Real.log (1 / (2 * ρ_max)) < (n0 : ℝ) := by
      have := Nat.lt_floor_add_one (Real.log (A 0 / ((45 * Real.pi / 8) * ν ^ 2)) /
        Real.log (1 / (2 * ρ_max)))
      dsimp only [n0]; push_cast; linarith
    exact ⟨n0, h98b.2.2 ((45 * Real.pi / 8) * ν ^ 2) hAmin hA0 hρpos n0 hlt⟩
  · intro c hc; unfold legendreP2Sq; linarith
  · intro v₀ t_det t_star lam_s v Lam hv₀ htdet htdet_lt hcont hv0 hL0 hode hp1 hn2 hLtd hLts
    exact (thm99_part_b.2.2.1 ν v₀ t_det t_star lam_s v Lam hν hv₀ htdet htdet_lt hcont hv0 hL0
      hode hp1 hn2 hLtd hLts).2.2.2.1
  · refine ⟨by nlinarith [Real.pi_pos, sq_pos_of_pos hν], le_rfl, le_rfl, by norm_num,
      by unfold legendreP2Sq; norm_num, by unfold legendreP2Sq; norm_num, ?_, ?_, ?_⟩
    · intro N
      have hsum : ∑ n ∈ Finset.range N, R₀ * (1 / 2 : ℝ) ^ n * (10 * Real.pi * ν ^ 2) =
          2 * R₀ * (10 * Real.pi * ν ^ 2) * (1 - (1 / 2 : ℝ) ^ N) := by
        have hrw : (∑ n ∈ Finset.range N, R₀ * (1 / 2 : ℝ) ^ n * (10 * Real.pi * ν ^ 2)) =
            (R₀ * (10 * Real.pi * ν ^ 2)) * ∑ n ∈ Finset.range N, (1 / 2 : ℝ) ^ n := by
          rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun n _ => by ring
        rw [hrw, geom_sum_eq (by norm_num : (1 / 2 : ℝ) ≠ 1)]; ring
      rw [hsum]
      have hp : 0 < (1 / 2 : ℝ) ^ N := by positivity
      have hfac : 0 < 2 * R₀ * (10 * Real.pi * ν ^ 2) := by positivity
      nlinarith
    · intro N
      exact ((thm98_part_d.1 ν R₀ (72 * Real.pi * ν) hν hR₀ (by positivity)).1 N).2
    · intro N
      have hsum : ∑ n ∈ Finset.range N, (3 / 4 : ℝ) * T * (1 / 4 : ℝ) ^ n =
          T * (1 - (1 / 4 : ℝ) ^ N) := by
        have hrw : (∑ n ∈ Finset.range N, (3 / 4 : ℝ) * T * (1 / 4 : ℝ) ^ n) =
            ((3 / 4 : ℝ) * T) * ∑ n ∈ Finset.range N, (1 / 4 : ℝ) ^ n := by
          rw [Finset.mul_sum]
        rw [hrw, geom_sum_eq (by norm_num : (1 / 4 : ℝ) ≠ 1)]; ring
      rw [hsum]
      have hp : 0 < (1 / 4 : ℝ) ^ N := by positivity
      nlinarith

/-- **Theorem 100 (`basis_free_net_pressure_braking_criterion_and_relay_frontier_dichotomy`).**
Exact basis-free net pressure-Hessian braking criterion (`η_loc ‖Π_loc°‖_F + η_harm ‖Π_harm°‖_F
< √(2/3) Q ↔ χ_cancel < 1 ↔ 𝒫_net < 0`) with full `O(3)` invariance, pure-integer core-vs-neck
scale-separation witness (`χ(s) = 7/(16s)`: `1/22` core brake vs. `3.5` neck over-compensation),
complete basis-free enstrophy-acceleration sign barrier (`W₂'' < 0`) with exact boundary
attainment, and Master Four-Gate Two-Shell Relay Frontier Dichotomy. -/
theorem basis_free_net_pressure_braking_criterion_and_relay_frontier_dichotomy :
    -- Part 100(a): Exact basis-free net pressure-braking criterion & full O(3) invariance
    ((∀ (S P_loc0 P_harm0 : Mat3) (ω : Vec3),
        Sᵀ = S → S.trace = 0 →
        P_loc0ᵀ = P_loc0 → P_loc0.trace = 0 →
        P_harm0ᵀ = P_harm0 → P_harm0.trace = 0 →
        let A := S + skewOfOmega ω
        let Q := invQ A
        let W₂ := invW2 ω
        let Pi := ((2 / 3 : ℝ) * Q) • (1 : Mat3) + P_loc0 + P_harm0
        let η_loc := tidalAlignEff P_loc0 ω
        let η_harm := tidalAlignEff P_harm0 ω;
        -2 * quadForm ω Pi = netPressForcing S P_loc0 P_harm0 ω ∧
        |η_loc| ≤ 1 ∧ |η_harm| ≤ 1 ∧
        -2 * quadForm ω P_loc0 = 2 * Real.sqrt (2 / 3 : ℝ) * η_loc * Real.sqrt (hsNormSq P_loc0) * W₂ ∧
        -2 * quadForm ω P_harm0 = 2 * Real.sqrt (2 / 3 : ℝ) * η_harm * Real.sqrt (hsNormSq P_harm0) * W₂ ∧
        (0 < Q → 0 < W₂ →
          pressCancelRatio S P_loc0 P_harm0 ω =
            (η_loc * Real.sqrt (hsNormSq P_loc0) + η_harm * Real.sqrt (hsNormSq P_harm0)) /
              (Real.sqrt (2 / 3 : ℝ) * Q) ∧
          netPressForcing S P_loc0 P_harm0 ω =
            -(4 / 3 : ℝ) * Q * W₂ * (1 - pressCancelRatio S P_loc0 P_harm0 ω) ∧
          (η_loc * Real.sqrt (hsNormSq P_loc0) + η_harm * Real.sqrt (hsNormSq P_harm0) <
              Real.sqrt (2 / 3 : ℝ) * Q ↔ pressCancelRatio S P_loc0 P_harm0 ω < 1) ∧
          (pressCancelRatio S P_loc0 P_harm0 ω < 1 ↔ 0 < 1 - pressCancelRatio S P_loc0 P_harm0 ω) ∧
          (0 < 1 - pressCancelRatio S P_loc0 P_harm0 ω ↔ netPressForcing S P_loc0 P_harm0 ω < 0) ∧
          (Real.sqrt (hsNormSq P_loc0) + Real.sqrt (hsNormSq P_harm0) < Real.sqrt (2 / 3 : ℝ) * Q →
            netPressForcing S P_loc0 P_harm0 ω < 0))) ∧
      (∀ (R S P_loc0 P_harm0 : Mat3) (ω : Vec3) (σ : ℝ),
        Rᵀ * R = 1 → σ ^ 2 = 1 → Sᵀ = S →
        let S' := R * S * Rᵀ
        let P_loc' := R * P_loc0 * Rᵀ
        let P_harm' := R * P_harm0 * Rᵀ
        let ω' := σ • (R *ᵥ ω)
        tidalAlignEff P_loc' ω' = tidalAlignEff P_loc0 ω ∧
        tidalAlignEff P_harm' ω' = tidalAlignEff P_harm0 ω ∧
        netPressForcing S' P_loc' P_harm' ω' = netPressForcing S P_loc0 P_harm0 ω ∧
        pressCancelRatio S' P_loc' P_harm' ω' = pressCancelRatio S P_loc0 P_harm0 ω ∧
        enstrophyAccelTotal S' P_loc' P_harm' ω' = enstrophyAccelTotal S P_loc0 P_harm0 ω)) ∧
    -- Part 100(b): Pure-integer scale-separation witness (core 1/22 brake vs. neck 3.5 override)
    (let ω := scaleSepOmega
     let P_loc0 := scaleSepPloc0
     let P_harm0 := scaleSepPharm0
     (P_loc0ᵀ = P_loc0 ∧ P_loc0.trace = 0 ∧
       P_harm0ᵀ = P_harm0 ∧ P_harm0.trace = 0) ∧
     (∀ β : ℝ,
       let S := axisymTidalMat β
       let Q := invQ (S + skewOfOmega ω)
       let s := Q / ((1 / 2 : ℝ) * invW2 ω)
       Sᵀ = S ∧ S.trace = 0 ∧
       Q = 36 - 3 * β ^ 2 ∧
       (β ^ 2 < 12 →
         0 < Q ∧
         s = (12 - β ^ 2) / 24 ∧
         0 < s ∧ s ≤ 1 / 2 ∧
         pressCancelRatio S P_loc0 P_harm0 ω = 7 / (16 * s) ∧
         (pressCancelRatio S P_loc0 P_harm0 ω < 1 ∧ netPressForcing S P_loc0 P_harm0 ω < 0 ↔
           7 / 16 < s) ∧
         (1 < pressCancelRatio S P_loc0 P_harm0 ω ∧ 0 < netPressForcing S P_loc0 P_harm0 ω ↔
           s < 7 / 16))) ∧
     (let S1 := axisymTidalMat 1
      invQ (S1 + skewOfOmega ω) = 33 ∧
      invQ (S1 + skewOfOmega ω) / ((1 / 2 : ℝ) * invW2 ω) = 11 / 24 ∧
      pressCancelRatio S1 P_loc0 P_harm0 ω = 21 / 22 ∧
      1 - pressCancelRatio S1 P_loc0 P_harm0 ω = 1 / 22 ∧
      (23 / 1000 : ℝ) < 1 - pressCancelRatio S1 P_loc0 P_harm0 ω ∧
      1 - pressCancelRatio S1 P_loc0 P_harm0 ω < 51 / 1000 ∧
      netPressForcing S1 P_loc0 P_harm0 ω = -288 ∧
      netPressForcing S1 P_loc0 P_harm0 ω < 0) ∧
     (let S3 := axisymTidalMat 3
      invQ (S3 + skewOfOmega ω) = 9 ∧
      invQ (S3 + skewOfOmega ω) / ((1 / 2 : ℝ) * invW2 ω) = 1 / 8 ∧
      pressCancelRatio S3 P_loc0 P_harm0 ω = 7 / 2 ∧
      netPressForcing S3 P_loc0 P_harm0 ω = 4320 ∧
      0 < netPressForcing S3 P_loc0 P_harm0 ω ∧
      Tendsto (fun s : ℝ => 7 / (16 * s)) (nhdsWithin 0 (Set.Ioi 0)) atTop)) ∧
    -- Part 100(c): Complete basis-free enstrophy-acceleration sign barrier & exact boundary witness
    ((∀ (S P_loc0 P_harm0 : Mat3) (ω : Vec3),
        Sᵀ = S → S.trace = 0 →
        P_loc0ᵀ = P_loc0 → P_loc0.trace = 0 →
        P_harm0ᵀ = P_harm0 → P_harm0.trace = 0 →
        0 < invW2 ω →
        let Q := invQ (S + skewOfOmega ω)
        let S₂ := invS2 S
        let W₂ := invW2 ω
        let η_loc := tidalAlignEff P_loc0 ω
        let η_harm := tidalAlignEff P_harm0 ω
        enstrophyAccelTotal S P_loc0 P_harm0 ω ≤
          (2 / 3 : ℝ) * W₂ *
            (2 * S₂ + Real.sqrt 6 * (η_loc * Real.sqrt (hsNormSq P_loc0) +
              η_harm * Real.sqrt (hsNormSq P_harm0)) - 2 * Q) ∧
        (2 / 3 : ℝ) * W₂ *
            (2 * S₂ + Real.sqrt 6 * (η_loc * Real.sqrt (hsNormSq P_loc0) +
              η_harm * Real.sqrt (hsNormSq P_harm0)) - 2 * Q) =
          (2 / 3 : ℝ) * W₂ *
            (3 * S₂ + Real.sqrt 6 * (η_loc * Real.sqrt (hsNormSq P_loc0) +
              η_harm * Real.sqrt (hsNormSq P_harm0)) - (1 / 2 : ℝ) * W₂) ∧
        (2 * S₂ + Real.sqrt 6 * (η_loc * Real.sqrt (hsNormSq P_loc0) +
            η_harm * Real.sqrt (hsNormSq P_harm0)) < 2 * Q →
          enstrophyAccelTotal S P_loc0 P_harm0 ω < 0)) ∧
      (let S := axisymTidalMat 1
       let ω : Vec3 := ![0, 0, 10]
       let P_loc0 : Mat3 := 0
       let P_harm0 : Mat3 := -(16 / 3 : ℝ) • axisymTidalMat 1
       let Q := invQ (S + skewOfOmega ω)
       Sᵀ = S ∧ S.trace = 0 ∧
       P_harm0ᵀ = P_harm0 ∧ P_harm0.trace = 0 ∧
       2 * Q = 44 ∧
       2 * invS2 S + Real.sqrt 6 *
         (tidalAlignEff P_loc0 ω * Real.sqrt (hsNormSq P_loc0) +
          tidalAlignEff P_harm0 ω * Real.sqrt (hsNormSq P_harm0)) = 44 ∧
       enstrophyAccelTotal S P_loc0 P_harm0 ω = 0)) ∧
    -- Part 100(d): Master Four-Gate Two-Shell Relay Frontier Dichotomy
    (∀ (ν R₀ T : ℝ), 0 < ν → 0 < R₀ → 0 < T →
      let r : ℕ → ℝ := fun n => R₀ * (1 / 2 : ℝ) ^ n
      (∀ (A : ℕ → ℝ) (S_tot : ℝ), 0 ≤ S_tot →
        (∀ N : ℕ, ∑ k ∈ Finset.range N, A (k + 1) ≤ S_tot) →
        ∃ n : ℕ, 1 ≤ n ∧ n ≤ Nat.floor (8 * S_tot / (45 * Real.pi * ν ^ 2)) + 1 ∧
          A n < (45 * Real.pi / 8) * ν ^ 2) ∧
      (∀ (n : ℕ) (r_n : ℝ) (D_A0 : ℝ → ℝ) (T_A0 : ℝ → Mat3),
        0 < r_n →
        let t_n := dyadicCollapseTime T n
        let t_next := dyadicCollapseTime T (n + 1)
        3 * ν * (T - t_n) ≤ r_n ^ 2 →
        Continuous D_A0 →
        r_n⁻¹ * (∫ t in t_n..t_next, D_A0 t) < 72 * Real.pi * ν →
        ¬ (∀ t ∈ Set.Icc t_n t_next,
          (2 * Real.sqrt 6) / (T - t) ^ 2 ≤ Real.sqrt (hsNormSq (T_A0 t)) ∧
          Real.sqrt (hsNormSq (T_A0 t)) ≤ (Real.sqrt 6 / (4 * Real.pi * r_n ^ 3)) * D_A0 t)) ∧
      (∀ (ρ_max : ℝ) (A : ℕ → ℝ), 0 < ρ_max → ρ_max < 1 / 2 →
        (45 * Real.pi / 8) * ν ^ 2 ≤ A 0 →
        (∀ n : ℕ, 0 ≤ A n ∧ A (n + 1) ≤ (2 * ρ_max) * A n) →
        Tendsto A atTop (nhds 0) ∧
        ∃ n : ℕ, A n < (45 * Real.pi / 8) * ν ^ 2) ∧
      ((∀ c : ℝ, c ≤ 1 / 3 → legendreP2Sq c ≤ 0) ∧
        (∀ (v₀ t_det t_star : ℝ) (lam_s v Lam : ℝ → ℝ),
          0 < v₀ → 0 < t_det → t_det < t_star →
          Continuous lam_s → v 0 = v₀ → Lam 0 = 0 →
          (∀ t ∈ Set.Icc (0 : ℝ) t_star,
            HasDerivAt Lam (lam_s t) t ∧ HasDerivAt v (4 * ν - lam_s t * v t) t) →
          (∀ t ∈ Set.Icc (0 : ℝ) t_det, 0 ≤ lam_s t) →
          (∀ t ∈ Set.Icc t_det t_star, lam_s t ≤ 0) →
          0 < Lam t_det → Lam t_star ≤ 0 →
          v₀ + 4 * ν * t_star < v t_star)) ∧
      (let A_star := 10 * Real.pi * ν ^ 2
       let E_ann_star := 72 * Real.pi * ν
       let ρ_star : ℝ := 1 / 2
       let c_star : ℝ := 1
       let dt : ℕ → ℝ := fun n => (3 / 4 : ℝ) * T * (1 / 4 : ℝ) ^ n
       (45 * Real.pi / 8) * ν ^ 2 < A_star ∧
       72 * Real.pi * ν ≤ E_ann_star ∧
       (1 / 2 : ℝ) ≤ ρ_star ∧
       (1 / 3 : ℝ) < c_star ∧
       legendreP2Sq c_star = 1 ∧ 0 < legendreP2Sq c_star ∧
       (∀ N : ℕ, ∑ n ∈ Finset.range N, r n * A_star < 2 * R₀ * A_star) ∧
       (∀ N : ℕ, ∑ n ∈ Finset.range N, ν * r n * E_ann_star < 2 * ν * R₀ * E_ann_star) ∧
       (∀ N : ℕ, ∑ n ∈ Finset.range N, dt n < T))) :=
  ⟨thm100_part_a, thm100_part_b, thm100_part_c, thm100_part_d⟩

end

end F02NavierStokes.TwoShellRelayAndCoShrinkingBarriers
