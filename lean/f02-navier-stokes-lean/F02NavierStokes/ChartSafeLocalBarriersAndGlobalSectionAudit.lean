import F02NavierStokes.ThreeDReconnectionFocusingAndQuenchingBarriers
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse

/-!
# Module 34: Chart-Safe Local Barriers, Global-Section Obstruction Remediation, and Local Flux Cocycles

Machine-checked Lean 4.35.0 formalization of **Theorems 86–90**, systematically repairing
all global-section regressions identified across Modules 26–33 (Theorems 37–85) and restoring
the Zero-Global-Section discipline of Module 25 (`GlobalSectionObstructionsAndChartSafeFixes`):

1. **Theorem 86 (`so3_invariant_ring_s4_berry_monodromy_and_basis_free_flip`):**
   - Exact `2π`-periodic traceless symmetric loop `S_ε(φ)` in `Sym₀(3)` encircling the uniaxial
     degeneracy `λ₁ = λ₂ = 1/2` (`0 < ε < 3/2`), constant separated eigenvalues, exact
     anti-periodicity (`ℤ₂` Berry monodromy `-1`), Berry connection holonomy `π`, and elementary
     IVT no-global-section theorem proving NO continuous `2π`-periodic unit eigenvector exists
     for either `λ₁ = 1/2 + ε` or `λ₂ = 1/2 - ε`.
   - Degeneracy indeterminacy of `c₁²` across `[0, 1/(1+c²)]` on `diag(1, 1, -2)` and `O(1)`
     jump discontinuity `|c₁²(+δ) - c₁²(-δ)| = 1` across `λ₁ = λ₂` vs. globally smooth
     `O(3)`-invariants `(S₂, S₃, W₂, I₁, I₂)`.
   - Exact `O(3)` invariance of `(S₂, S₃, W₂, I₁, I₂)`, exact polynomial `(Q, R)` & traceless
     Cayley–Hamilton / Lagrange syzygies, and unnormalized `HasDerivAt` Ohkitani–Gibbon evolution
     valid everywhere including `|ω| = 0`.
   - Basis-free polynomial topological-flip cones: sharp Tier 1 (`27 I₁² > 8 S₂³`, exact `Q = 0`
     recovery of `σ̂ = √6/9` with zero eigenframes) and sufficient all-`Q` Tier 2
     (`27 I₁² > 32 S₂³ ⇒ R < 0 ∧ D > 0` even for `Q < 0`), plus explicit sharpness witnesses.
2. **Theorem 87 (`local_chart_flux_cocycles_serrin_harmonic_indefiniteness_and_local_biotsavart`):**
   - Exact pointwise localized cutoff flux cocycles (`HasDerivAt` + algebra) for strain–pressure-
     Hessian `χ tr(S Π°)` (repairing Thm 46), Piola–pressure-Hessian with exact Schwarz-symmetry
     column-divergence cancellation `∑_j ∂_j (adj A)_{jk} = 0` (repairing Thm 61(2)), and local
     kinetic energy budget `χ u·u_t + ν χ |∇u|²`.
   - Exact Serrin harmonic pressure indefiniteness on any finite cube `[-R, R]³`: quadratic `h₂`
     with curl-potential swirling flow `∇ × localSwirlPotB = (x - y, x + y, -2 z)` achieving every
     target `T ∈ ℝ` for both `∭ tr(S Π°)` and `∭ (4 tr((S²)° Π°) + ωᵀ Π° ω)`; and quartic `h₄`
     preserving biharmonic compatibility while reversing `d_z' - c_r'` (`-20 c₄`) and Thm 50's
     flattening rate (`-(12 R² + 16 h²) c₄ / a`).
   - Exact 5D harmonic stream-function inflow obstruction `ψ_{1,harm}(r, z) = c z` (`Δ₅ ψ₁ = 0`,
     `ψ₁(r, 0) = 0`) annihilating Thm 79's outflow cone and `256/(343√7)` floor.
   - Measure-theoretic solid-ball harmonic Cauchy–Schwarz mean-value bound, exact chart-local
     zero-boundary-flux Biot–Savart / Green kernel integrals (`localBSKernel`, `localGreenWeight`),
     and exact `2×` chart-local velocity bound `(15 π² / 4)^(1/5)` eliminating global `E₀` and
     `u(∞) = 0`.
3. **Theorem 88 (`local_vs_global_energy_cocycle_reservoir_dilution_and_ckn_invariance`):**
   - Exact `2π`-periodic smooth 3D Navier–Stokes solution `nsTorusU` on `𝕋³` (`p ≡ 0`) with
     strictly decaying global energy `E_glob'(0) < 0` simultaneous with strictly growing local
     sub-box energy `E_loc'(0) = 2 π² - π³ ν > 0` for `0 < ν < 2/π`, diverging local-to-dissipation
     ratio as `ν → 0⁺`, and finite-time net local energy gain at `ν = 1/10`.
   - Exact reservoir-dilution error amplification law `|Δ_err|/E_active = (|Δ_err|/E_tot)/ε`
     and quantitative `Re_Γ = 86,603` witness.
   - Exact `λ⁰` parabolic scaling invariance of all four local CKN functionals (`cknA`, `cknE`,
     `cknC`, `cknD`) via iterated Lebesgue change-of-variables vs. `λ⁻¹ → 0` global kinetic energy
     and dissipation supercriticality, plus pointwise/chain-rule 3D NS parabolic covariance.
4. **Theorem 89 (`cartesian_laplacian_invariance_polar_winding_artifact_and_s_symmetry`):**
   - Smooth Cartesian translation invariance (`HasDerivAt`) and zero-derivative constant
     horizontal translation `(U_x, U_y, 0)` across `r = 0`.
   - Exact winding-`+1` polar-frame artifact: `θ ↔ θ + π` discontinuity `4(U_x² + U_y²)`,
     complex helical `e^(∓ i θ)` identity, `0%` projection onto EVERY sector `m₀ ≥ 2`, `100%`
     `|m| = 1` ring energy, exact zero cylindrical angular-Laplacian penalty in both physical
     space (`cylAngDissIntegrand = 0`) and Fourier space (`cylModeAngForm 1 = 0`), and Berry
     winding number `+1`.
   - Smooth Cartesian `S`-symmetry `sSymMat3 = diag(1, -1, -1) ∈ SO(3)`: exact vorticity
     covariance & helicity-density preservation, translation projection onto `e_x`, combined
     `(S, R_{2π/m₀})` annihilation of all translations AND angular momenta for `m₀ ≥ 2` (with
     `m₀ = 1` counter-witness), and standing-wave projection of traveling waves.
   - `C¹` off-axis vortex core translation dilution law (`offAxisCoreBump`): exact `L²` (`3α/4`)
     and angular `H¹` (`π²/(4α)`) integrals, `r₀`-invariant physical gradient scale `π²/(3δ²)`,
     exact closed-form broadband cosine Fourier spectrum with removable-singularity guard at
     `m α = π` (`c_m = α/2`), Jordan broadband floor `2α/π ≤ c_m` on `m α ≤ π/2`, and
     single-mode energy dilution `≤ 4 δ / (3 π r₀) → 0`.
5. **Theorem 90 (`finite_cylinder_flux_reconciliation_unbounded_tube_energy_and_local_axis_pressure`):**
   - General finite-cylinder radial–axial flux reconciliation on `[0, R] × [-Z, Z]` (resolving
     Thm 78(b) vs. 78(c)), global no-pure-inflow corollary for periodic/vanishing end-caps, and
     explicit smooth bounded divergence-free realization (`localPureInflowUr`, `localPureInflowUz`)
     that is 100% pure inflow on `[-π/2, π/2]` and globally balanced on `[-π, π]`.
   - Infinite global energy (`(11π/6) c² R⁵ → ∞`) and dissipation (`12π ν c² R³ → ∞`) quarantine
     for Burgers–Lundgren linear-strain tubes, plus `π (Pe ν)² log(R/r₀) → ∞` quarantine at BOTH
     `R → ∞` and `r₀ → 0⁺` for punctured `1/r` inflow.
   - Exact finite-cylinder axis-pressure identity retaining all four dropped terms
     (`M_{z,t}`, `flux_{rz}`, viscous radial/axial terms, and boundary head `P(R) + U_{r2}(R)`),
     explicit recovery of Thm 80(b1), and exact Burgers–Lundgren + harmonic-pressure violation
     witness reversing `P(r₀) - P(R)` freely.
   - Exact localized stretched-tube enstrophy flux identity (`HasDerivAt` + algebra), Serrin
     harmonic pressure driving arbitrary `λ_s^{harm}(t)`, unconditional constant-harmonic-strain
     override of Thm 85(a)'s Viscous Memory Quenching, and exact quadratic-polynomial finite-time
     blowup override (`harmOverrideVar`).

Zero `sorry`, zero custom axioms, `-DautoImplicit=false`.
-/

namespace F02NavierStokes.ChartSafeLocalBarriersAndGlobalSectionAudit

open scoped BigOperators
open MeasureTheory
open Filter
open Matrix
open F02NavierStokes.LinearAlgebra3D
open F02NavierStokes.PressureHessianVieillefosseAndSelfDecompression
open F02NavierStokes.ClayFourEscapeHatchesAndPiolaIdentity
open F02NavierStokes.UniversalRadialWeightSwirlAndOutflowObstructions
open F02NavierStokes.ThreeDReconnectionFocusingAndQuenchingBarriers

noncomputable section

-- ============================================================================
-- Section 0: Core Definitions & Shared Private Helpers
-- ============================================================================

/-- Explicit `2π`-periodic traceless symmetric loop `S_ε(φ)` in `Sym₀(3)` encircling the
uniaxial degeneracy `λ₁ = λ₂ = 1/2` (`0 < ε < 3/2` keeps all 3 eigenvalues strictly separated). -/
def berryLoopS (ε φ : ℝ) : Mat3 :=
  Matrix.of
    ![![(1 / 2 : ℝ) + ε * Real.cos φ, ε * Real.sin φ, 0],
      ![ε * Real.sin φ, (1 / 2 : ℝ) - ε * Real.cos φ, 0],
      ![0, 0, -1]]

/-- Smooth continuous maximal unit eigenvector `e₁(φ) = (cos(φ/2), sin(φ/2), 0)` (anti-periodic). -/
def berryE1 (φ : ℝ) : Vec3 := ![Real.cos (φ / 2), Real.sin (φ / 2), 0]

/-- Smooth continuous intermediate unit eigenvector `e₂(φ) = (-sin(φ/2), cos(φ/2), 0)`. -/
def berryE2 (φ : ℝ) : Vec3 := ![-Real.sin (φ / 2), Real.cos (φ / 2), 0]

/-- Constant third unit eigenvector `e₃ = (0, 0, 1)`. -/
def berryE3 : Vec3 := ![0, 0, 1]

/-- Smooth crossing path `S_cross(t) = diag(1/2 + t, 1/2 - t, -1)` through `λ₁ = λ₂` at `t = 0`. -/
def crossingS (t : ℝ) : Mat3 := Matrix.diagonal ![(1 / 2 : ℝ) + t, (1 / 2 : ℝ) - t, -1]

/-- Degeneracy witness `S_deg = diag(1, 1, -2)` (sharpness matrix on `λ₁ = λ₂ = 1`). -/
def degStrainMat : Mat3 := Matrix.diagonal ![1, 1, -2]

/-- The 5 smooth global `O(3)`-invariant generators on `(S, ω) ∈ Sym₀(3) × ℝ³`. -/
def invS2 (S : Mat3) : ℝ := (S * S).trace
def invS3 (S : Mat3) : ℝ := (S * S * S).trace
def invW2 (ω : Vec3) : ℝ := vecSqNorm ω
def invI1 (S : Mat3) (ω : Vec3) : ℝ := quadForm ω S
def invI2 (S : Mat3) (ω : Vec3) : ℝ := vecSqNorm (S *ᵥ ω)

/-- Directional derivative of `adjMat3` at `A` in direction `B` (bilinear in `(A, B)`). -/
def adjMat3Deriv (A B : Mat3) : Mat3 :=
  Matrix.of
    ![![B 1 1 * A 2 2 + A 1 1 * B 2 2 - (B 1 2 * A 2 1 + A 1 2 * B 2 1),
        -(B 0 1 * A 2 2 + A 0 1 * B 2 2 - (B 0 2 * A 2 1 + A 0 2 * B 2 1)),
        B 0 1 * A 1 2 + A 0 1 * B 1 2 - (B 0 2 * A 1 1 + A 0 2 * B 1 1)],
      ![-(B 1 0 * A 2 2 + A 1 0 * B 2 2 - (B 1 2 * A 2 0 + A 1 2 * B 2 0)),
        B 0 0 * A 2 2 + A 0 0 * B 2 2 - (B 0 2 * A 2 0 + A 0 2 * B 2 0),
        -(B 0 0 * A 1 2 + A 0 0 * B 1 2 - (B 0 2 * A 1 0 + A 0 2 * B 1 0))],
      ![B 1 0 * A 2 1 + A 1 0 * B 2 1 - (B 1 1 * A 2 0 + A 1 1 * B 2 0),
        -(B 0 0 * A 2 1 + A 0 0 * B 2 1 - (B 0 1 * A 2 0 + A 0 1 * B 2 0)),
        B 0 0 * A 1 1 + A 0 0 * B 1 1 - (B 0 1 * A 1 0 + A 0 1 * B 1 0)]]

/-- Serrin quadratic harmonic pressure `h₂(x, y, z) = (1/2)(x² + y² - 2 z²)`. -/
def serrinH2 (x y z : ℝ) : ℝ := (1 / 2 : ℝ) * (x ^ 2 + y ^ 2 - 2 * z ^ 2)

/-- Serrin quartic harmonic pressure `h₄(x, y, z) = 8 z⁴ - 24 z²(x² + y²) + 3(x² + y²)²`. -/
def serrinH4 (x y z : ℝ) : ℝ :=
  8 * z ^ 4 - 24 * z ^ 2 * (x ^ 2 + y ^ 2) + 3 * (x ^ 2 + y ^ 2) ^ 2

/-- Smooth local vector potential `B(x, y, z) = (y z, -x z, -(1/2)(x² + y²))` whose curl is
the swirling uniaxial flow `(x - y, x + y, -2 z)`. -/
def localSwirlPotB (x y z : ℝ) : Vec3 := ![y * z, -x * z, -(1 / 2 : ℝ) * (x ^ 2 + y ^ 2)]

/-- Smooth 5D harmonic stream function `ψ_{1,harm}(c, r, z) = c z`. -/
def harmStream5D (c _r z : ℝ) : ℝ := c * z

/-- Chart-local radial Biot–Savart vorticity kernel `K_BS(s) = χ*(s) - s (χ*)'(s) = 1 + 8 s³ - 9 s⁴`. -/
def localBSKernel (s : ℝ) : ℝ := 1 + 8 * s ^ 3 - 9 * s ^ 4

/-- Chart-local Green mean-value weight `-Φ_R(s) = 3 (3 s - 2) / (π R³)` arising from
`Δ(χ*(|y|/R) G(|y|)) = δ₀ + Φ_R(|y|)` with zero boundary flux on `∂B_R`. -/
def localGreenWeight (R s : ℝ) : ℝ := 3 * (3 * s - 2) / (Real.pi * R ^ 3)

/-- Exact global smooth time-dependent 3D Navier–Stokes solution on `𝕋³ = [0, 2π]³`:
`u(x, y, z, t) = (1, exp(-ν t) sin(x - t), 0)`, `p ≡ 0`. -/
def nsTorusU (ν x _y _z t : ℝ) : Vec3 := ![1, Real.exp (-ν * t) * Real.sin (x - t), 0]

/-- Exact closed-form global kinetic energy on `[0, 2π]³`: `4 π³ + 2 π³ exp(-2 ν t)`. -/
def nsTorusEGlob (ν t : ℝ) : ℝ := 4 * Real.pi ^ 3 + 2 * Real.pi ^ 3 * Real.exp (-2 * ν * t)

/-- Exact closed-form local kinetic energy on sub-box `B = [π/2, π] × [0, 2π]²`:
`π³ + π² exp(-2 ν t) (π/2 + sin(2 t))`. -/
def nsTorusELoc (ν t : ℝ) : ℝ :=
  Real.pi ^ 3 + Real.pi ^ 2 * Real.exp (-2 * ν * t) * (Real.pi / 2 + Real.sin (2 * t))

/-- Navier–Stokes parabolic rescaling on scalar fields:
`f_λ(x, y, z, t) = λ^k f(λ x, λ y, λ z, λ² t)`. -/
def paraScale3D (k : ℝ) (lam : ℝ) (f : ℝ → ℝ → ℝ → ℝ → ℝ) (x y z t : ℝ) : ℝ :=
  lam ^ k * f (lam * x) (lam * y) (lam * z) (lam ^ 2 * t)

/-- CKN local scale-invariant spatial kinetic energy functional `A(r, s)` on `[-r, r]³`. -/
def cknA (uSq : ℝ → ℝ → ℝ → ℝ → ℝ) (r s : ℝ) : ℝ :=
  r⁻¹ * ∫ x in (-r)..r, ∫ y in (-r)..r, ∫ z in (-r)..r, uSq x y z s

/-- CKN local scale-invariant dissipation functional `E(r)` on `[-r, r]³ × [-r², 0]`. -/
def cknE (gradUSq : ℝ → ℝ → ℝ → ℝ → ℝ) (r : ℝ) : ℝ :=
  r⁻¹ * ∫ t in (-(r ^ 2))..0, ∫ x in (-r)..r, ∫ y in (-r)..r, ∫ z in (-r)..r, gradUSq x y z t

/-- CKN local scale-invariant cubic velocity functional `C(r)` on `[-r, r]³ × [-r², 0]`. -/
def cknC (uCube : ℝ → ℝ → ℝ → ℝ → ℝ) (r : ℝ) : ℝ :=
  (r⁻¹) ^ 2 * ∫ t in (-(r ^ 2))..0, ∫ x in (-r)..r, ∫ y in (-r)..r, ∫ z in (-r)..r, uCube x y z t

/-- CKN local scale-invariant `L^{3/2}` pressure functional `D(r)` on `[-r, r]³ × [-r², 0]`. -/
def cknD (p32 : ℝ → ℝ → ℝ → ℝ → ℝ) (r : ℝ) : ℝ :=
  (r⁻¹) ^ 2 * ∫ t in (-(r ^ 2))..0, ∫ x in (-r)..r, ∫ y in (-r)..r, ∫ z in (-r)..r, p32 x y z t

/-- Cylindrical polar unit basis `(e_r(θ), e_θ(θ), e_z)` on `S¹`. -/
def polarEr (θ : ℝ) : Vec3 := ![Real.cos θ, Real.sin θ, 0]
def polarEt (θ : ℝ) : Vec3 := ![-Real.sin θ, Real.cos θ, 0]

/-- Polar components `(u_r(θ), u_θ(θ))` of constant Cartesian horizontal translation `(U_x, U_y, 0)`. -/
def transUr (Ux Uy θ : ℝ) : ℝ := Ux * Real.cos θ + Uy * Real.sin θ
def transUt (Ux Uy θ : ℝ) : ℝ := -Ux * Real.sin θ + Uy * Real.cos θ

/-- Smooth Cartesian `S`-symmetry matrix `S = diag(1, -1, -1) ∈ SO(3)` (`180°` rotation about `e_x`). -/
def sSymMat3 : Mat3 := Matrix.diagonal ![1, -1, -1]

/-- Discrete rotation matrix `R_φ` about `e_z`. -/
def rotZMat3 (φ : ℝ) : Mat3 :=
  Matrix.of ![![Real.cos φ, -Real.sin φ, 0], ![Real.sin φ, Real.cos φ, 0], ![0, 0, 1]]

/-- `C¹` raised-cosine off-axis vortex core bump `h_α(θ) = cos²(π θ / (2 α))` on `[-α, α]`. -/
def offAxisCoreBump (α θ : ℝ) : ℝ := (Real.cos (Real.pi * θ / (2 * α))) ^ 2

/-- Exact derivative `h_α'(θ) = -(π / (2 α)) sin(π θ / α)` of `offAxisCoreBump α`. -/
def offAxisCoreBumpDeriv (α θ : ℝ) : ℝ := -(Real.pi / (2 * α)) * Real.sin (Real.pi * θ / α)

/-- Smooth bounded divergence-free axisymmetric velocity realizing 100% pure radial inflow
on `[-π/2, π/2]` and exact global balance on `[-π, π]`. -/
def localPureInflowUr (r z : ℝ) : ℝ := -r * Real.cos z * Real.exp (-(r ^ 2))
def localPureInflowUz (r z : ℝ) : ℝ := 2 * (1 - r ^ 2) * Real.sin z * Real.exp (-(r ^ 2))

/-- Burgers–Lundgren / linear-strain cylinder kinetic energy density `½ · 2π r (c² r² + 4 c² z²)`. -/
def blCylEnergyDensity (c r z : ℝ) : ℝ := Real.pi * r * (c ^ 2 * r ^ 2 + 4 * c ^ 2 * z ^ 2)

/-- Exact quadratic-polynomial finite-time collapse variance
`v(t) = δ₀²(1 - t/T)² + 4 ν t(T - t)/T` under local harmonic axial strain `λ_s(t) = 2 / (T - t)`. -/
def harmOverrideVar (ν δ₀sq T t : ℝ) : ℝ :=
  δ₀sq * (1 - t / T) ^ 2 + 4 * ν * t * (T - t) / T

-- Private 3D vector/matrix helpers

private lemma vec3_ext' {u v : Vec3} (h0 : u 0 = v 0) (h1 : u 1 = v 1) (h2 : u 2 = v 2) :
    u = v := by
  funext i
  fin_cases i
  · exact h0
  · exact h1
  · exact h2

private lemma mat3_ext' {A B : Mat3}
    (h00 : A 0 0 = B 0 0) (h01 : A 0 1 = B 0 1) (h02 : A 0 2 = B 0 2)
    (h10 : A 1 0 = B 1 0) (h11 : A 1 1 = B 1 1) (h12 : A 1 2 = B 1 2)
    (h20 : A 2 0 = B 2 0) (h21 : A 2 1 = B 2 1) (h22 : A 2 2 = B 2 2) :
    A = B := by
  ext i j
  fin_cases i <;> fin_cases j <;> assumption

private lemma mat3_sym_entries {M : Mat3} (hM : Mᵀ = M) :
    M 1 0 = M 0 1 ∧ M 2 0 = M 0 2 ∧ M 2 1 = M 1 2 := by
  have h10 : M 1 0 = M 0 1 := by
    have := congr_fun (congr_fun hM 0) 1
    simpa [Matrix.transpose_apply] using this
  have h20 : M 2 0 = M 0 2 := by
    have := congr_fun (congr_fun hM 0) 2
    simpa [Matrix.transpose_apply] using this
  have h21 : M 2 1 = M 1 2 := by
    have := congr_fun (congr_fun hM 1) 2
    simpa [Matrix.transpose_apply] using this
  exact ⟨h10, h20, h21⟩

private lemma m3_sum_expand (A : Mat3) :
    A.trace = A 0 0 + A 1 1 + A 2 2 := by
  simp only [Matrix.trace, Matrix.diag, Fin.sum_univ_three]

private lemma hsNormSq_expand (A : Mat3) :
    hsNormSq A =
      A 0 0 ^ 2 + A 0 1 ^ 2 + A 0 2 ^ 2 +
      A 1 0 ^ 2 + A 1 1 ^ 2 + A 1 2 ^ 2 +
      A 2 0 ^ 2 + A 2 1 ^ 2 + A 2 2 ^ 2 := by
  simp only [hsNormSq, hsInner, Matrix.trace, Matrix.diag, Matrix.mul_apply,
    Matrix.transpose_apply, Fin.sum_univ_three]
  ring

-- ============================================================================
-- Section 1: Theorem 86 — SO(3)-Invariant Ring, S⁴ \ Σ ℤ₂ Berry Monodromy,
--            and Basis-Free Topological-Flip Cone
-- ============================================================================

private lemma berry_pythagorean (w : Vec3) (φ : ℝ) :
    (vecDot w (berryE1 φ)) ^ 2 + (vecDot w (berryE2 φ)) ^ 2 + (w 2) ^ 2 = vecSqNorm w := by
  simp only [vecDot, vecSqNorm, berryE1, berryE2, Fin.sum_univ_three,
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
    Matrix.tail_cons]
  have hsc := Real.sin_sq_add_cos_sq (φ / 2)
  linear_combination (w 0 ^ 2 + w 1 ^ 2) * hsc

private lemma vecDot_sym_mulVec {S : Mat3} (hS : Sᵀ = S) (u v : Vec3) :
    vecDot (S *ᵥ u) v = vecDot u (S *ᵥ v) := by
  obtain ⟨h10, h20, h21⟩ := mat3_sym_entries hS
  simp only [vecDot, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
  rw [h10, h20, h21]
  ring

private lemma thm86_part_a :
    ∀ ε : ℝ, 0 < ε → ε < 3 / 2 →
      (∀ φ : ℝ,
        (berryLoopS ε φ)ᵀ = berryLoopS ε φ ∧
        (berryLoopS ε φ).trace = 0 ∧
        berryLoopS ε (φ + 2 * Real.pi) = berryLoopS ε φ ∧
        invS2 (berryLoopS ε φ) = 3 / 2 + 2 * ε ^ 2 ∧
        invS3 (berryLoopS ε φ) = 3 * ε ^ 2 - 3 / 4 ∧
        (berryLoopS ε φ).det = ε ^ 2 - 1 / 4 ∧
        (1 / 2 - ε < 1 / 2 + ε ∧ (-1 : ℝ) < 1 / 2 - ε) ∧
        berryLoopS ε φ *ᵥ berryE1 φ = (1 / 2 + ε) • berryE1 φ ∧
        berryLoopS ε φ *ᵥ berryE2 φ = (1 / 2 - ε) • berryE2 φ ∧
        berryLoopS ε φ *ᵥ berryE3 = (-1 : ℝ) • berryE3 ∧
        vecSqNorm (berryE1 φ) = 1 ∧
        vecSqNorm (berryE2 φ) = 1 ∧
        vecDot (berryE1 φ) (berryE2 φ) = 0 ∧
        berryE1 (φ + 2 * Real.pi) = -berryE1 φ ∧
        vecDot (berryE1 0) (berryE1 (2 * Real.pi)) = -1 ∧
        berryE2 (φ + 2 * Real.pi) = -berryE2 φ ∧
        vecDot (berryE2 0) (berryE2 (2 * Real.pi)) = -1 ∧
        (∀ i : Fin 3, HasDerivAt (fun s => berryE1 s i) ((1 / 2 : ℝ) * berryE2 φ i) φ) ∧
        vecDot (berryE1 φ) ((1 / 2 : ℝ) • berryE2 φ) = 0 ∧
        vecDot (berryE2 φ) ((1 / 2 : ℝ) • berryE2 φ) = 1 / 2 ∧
        (∫ _s in (0 : ℝ)..2 * Real.pi, (1 / 2 : ℝ)) = Real.pi) ∧
      (¬ ∃ v : ℝ → Vec3,
        (∀ i : Fin 3, ContinuousOn (fun φ => v φ i) (Set.Icc (0 : ℝ) (2 * Real.pi))) ∧
        (∀ φ ∈ Set.Icc (0 : ℝ) (2 * Real.pi),
          vecSqNorm (v φ) = 1 ∧ berryLoopS ε φ *ᵥ v φ = (1 / 2 + ε) • v φ) ∧
        v (2 * Real.pi) = v 0) ∧
      (¬ ∃ v : ℝ → Vec3,
        (∀ i : Fin 3, ContinuousOn (fun φ => v φ i) (Set.Icc (0 : ℝ) (2 * Real.pi))) ∧
        (∀ φ ∈ Set.Icc (0 : ℝ) (2 * Real.pi),
          vecSqNorm (v φ) = 1 ∧ berryLoopS ε φ *ᵥ v φ = (1 / 2 - ε) • v φ) ∧
        v (2 * Real.pi) = v 0) := by
  intro ε hε0 hε32
  have hS_sym : ∀ φ : ℝ, (berryLoopS ε φ)ᵀ = berryLoopS ε φ := fun φ => by
    apply mat3_ext' <;>
      simp [berryLoopS, Matrix.transpose_apply]
  have hE1_eig : ∀ φ : ℝ, berryLoopS ε φ *ᵥ berryE1 φ = (1 / 2 + ε) • berryE1 φ := fun φ => by
    have hcos2 : Real.cos φ = 2 * (Real.cos (φ / 2)) ^ 2 - 1 := by
      have h := Real.cos_two_mul (φ / 2)
      rw [show 2 * (φ / 2) = φ by ring] at h
      exact h
    have hsin2 : Real.sin φ = 2 * Real.sin (φ / 2) * Real.cos (φ / 2) := by
      have h := Real.sin_two_mul (φ / 2)
      rw [show 2 * (φ / 2) = φ by ring] at h
      exact h
    have hsc := Real.sin_sq_add_cos_sq (φ / 2)
    apply vec3_ext'
    · simp only [berryLoopS, berryE1, Matrix.mulVec, dotProduct, Pi.smul_apply, smul_eq_mul,
        Fin.sum_univ_three, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
      rw [hcos2, hsin2]
      linear_combination 2 * ε * Real.cos (φ / 2) * hsc
    · simp only [berryLoopS, berryE1, Matrix.mulVec, dotProduct, Pi.smul_apply, smul_eq_mul,
        Fin.sum_univ_three, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
      rw [hcos2, hsin2]
      ring
    · simp [berryLoopS, berryE1, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
  have hE2_eig : ∀ φ : ℝ, berryLoopS ε φ *ᵥ berryE2 φ = (1 / 2 - ε) • berryE2 φ := fun φ => by
    have hcos2 : Real.cos φ = 2 * (Real.cos (φ / 2)) ^ 2 - 1 := by
      have h := Real.cos_two_mul (φ / 2)
      rw [show 2 * (φ / 2) = φ by ring] at h
      exact h
    have hsin2 : Real.sin φ = 2 * Real.sin (φ / 2) * Real.cos (φ / 2) := by
      have h := Real.sin_two_mul (φ / 2)
      rw [show 2 * (φ / 2) = φ by ring] at h
      exact h
    have hsc := Real.sin_sq_add_cos_sq (φ / 2)
    apply vec3_ext'
    · simp only [berryLoopS, berryE2, Matrix.mulVec, dotProduct, Pi.smul_apply, smul_eq_mul,
        Fin.sum_univ_three, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
      rw [hcos2, hsin2]
      ring
    · simp only [berryLoopS, berryE2, Matrix.mulVec, dotProduct, Pi.smul_apply, smul_eq_mul,
        Fin.sum_univ_three, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
      rw [hcos2, hsin2]
      linear_combination -2 * ε * Real.cos (φ / 2) * hsc
    · simp [berryLoopS, berryE2, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
  have hE1_anti : ∀ φ : ℝ, berryE1 (φ + 2 * Real.pi) = -berryE1 φ := fun φ => by
    apply vec3_ext' <;>
      simp only [berryE1, Pi.neg_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
    · rw [show (φ + 2 * Real.pi) / 2 = φ / 2 + Real.pi by ring, Real.cos_add_pi]
    · rw [show (φ + 2 * Real.pi) / 2 = φ / 2 + Real.pi by ring, Real.sin_add_pi]
    · ring
  have hE2_anti : ∀ φ : ℝ, berryE2 (φ + 2 * Real.pi) = -berryE2 φ := fun φ => by
    apply vec3_ext' <;>
      simp only [berryE2, Pi.neg_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
    · rw [show (φ + 2 * Real.pi) / 2 = φ / 2 + Real.pi by ring, Real.sin_add_pi]
    · rw [show (φ + 2 * Real.pi) / 2 = φ / 2 + Real.pi by ring, Real.cos_add_pi]
    · ring
  refine ⟨?_, ?_, ?_⟩
  · intro φ
    have hscφ := Real.sin_sq_add_cos_sq φ
    have hsc2 := Real.sin_sq_add_cos_sq (φ / 2)
    refine ⟨hS_sym φ, ?_, ?_, ?_, ?_, ?_, ⟨by linarith, by linarith⟩, hE1_eig φ, hE2_eig φ, ?_,
      ?_, ?_, ?_, hE1_anti φ, ?_, hE2_anti φ, ?_, ?_, ?_, ?_, ?_⟩
    · simp only [berryLoopS, Matrix.trace, Matrix.diag, Fin.sum_univ_three, Matrix.of_apply,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
        Matrix.tail_cons]
      ring
    · apply mat3_ext' <;>
        simp [berryLoopS, Real.cos_add_two_pi, Real.sin_add_two_pi]
    · simp only [invS2, berryLoopS, Matrix.trace, Matrix.diag, Matrix.mul_apply,
        Fin.sum_univ_three, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
      linear_combination 2 * ε ^ 2 * hscφ
    · simp only [invS3, berryLoopS, Matrix.trace, Matrix.diag, Matrix.mul_apply,
        Fin.sum_univ_three, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
      linear_combination 3 * ε ^ 2 * hscφ
    · simp only [berryLoopS, Matrix.det_fin_three, Matrix.of_apply, Matrix.cons_val_zero,
        Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
      linear_combination ε ^ 2 * hscφ
    · apply vec3_ext' <;>
        simp [berryLoopS, berryE3, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
    · simp only [vecSqNorm, berryE1, Fin.sum_univ_three, Matrix.cons_val_zero,
        Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
      linear_combination hsc2
    · simp only [vecSqNorm, berryE2, Fin.sum_univ_three, Matrix.cons_val_zero,
        Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
      linear_combination hsc2
    · simp only [vecDot, berryE1, berryE2, Fin.sum_univ_three, Matrix.cons_val_zero,
        Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
      ring
    · simp only [vecDot, berryE1, Fin.sum_univ_three, Matrix.cons_val_zero,
        Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
      rw [show (0 : ℝ) / 2 = 0 by ring, show (2 * Real.pi) / 2 = Real.pi by ring]
      simp [Real.cos_zero, Real.sin_zero, Real.cos_pi, Real.sin_pi]
    · simp only [vecDot, berryE2, Fin.sum_univ_three, Matrix.cons_val_zero,
        Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
      rw [show (0 : ℝ) / 2 = 0 by ring, show (2 * Real.pi) / 2 = Real.pi by ring]
      simp [Real.cos_zero, Real.sin_zero, Real.cos_pi, Real.sin_pi]
    · intro i
      fin_cases i
      · change HasDerivAt (fun s : ℝ => Real.cos (s / 2)) ((1 / 2 : ℝ) * (-Real.sin (φ / 2))) φ
        have hd : HasDerivAt (fun s : ℝ => Real.cos (s / 2))
            (-Real.sin (φ / 2) * (1 / 2 : ℝ)) φ := by
          have hcomp := (Real.hasDerivAt_cos (φ / 2)).comp φ ((hasDerivAt_id' φ).div_const 2)
          exact hcomp.congr_deriv (by ring)
        exact hd.congr_deriv (by ring)
      · change HasDerivAt (fun s : ℝ => Real.sin (s / 2)) ((1 / 2 : ℝ) * Real.cos (φ / 2)) φ
        have hd : HasDerivAt (fun s : ℝ => Real.sin (s / 2))
            (Real.cos (φ / 2) * (1 / 2 : ℝ)) φ := by
          have hcomp := (Real.hasDerivAt_sin (φ / 2)).comp φ ((hasDerivAt_id' φ).div_const 2)
          exact hcomp.congr_deriv (by ring)
        exact hd.congr_deriv (by ring)
      · change HasDerivAt (fun _s : ℝ => (0 : ℝ)) ((1 / 2 : ℝ) * 0) φ
        simpa using hasDerivAt_const φ (0 : ℝ)
    · simp only [vecDot, berryE1, berryE2, Pi.smul_apply, smul_eq_mul, Fin.sum_univ_three,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
        Matrix.tail_cons]
      ring
    · simp only [vecDot, berryE2, Pi.smul_apply, smul_eq_mul, Fin.sum_univ_three,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
        Matrix.tail_cons]
      linear_combination (1 / 2 : ℝ) * hsc2
    · rw [intervalIntegral.integral_const, smul_eq_mul]; ring
  · rintro ⟨v, hv_cont, hv_eig, hv_per⟩
    let σ : ℝ → ℝ := fun φ => vecDot (v φ) (berryE1 φ)
    have hσ_sq : ∀ φ ∈ Set.Icc (0 : ℝ) (2 * Real.pi), (σ φ) ^ 2 = 1 := by
      intro φ hφ
      obtain ⟨hv_norm, hv_eq⟩ := hv_eig φ hφ
      have hdot_e2 : vecDot (v φ) (berryE2 φ) = 0 := by
        have h1 : vecDot (berryLoopS ε φ *ᵥ v φ) (berryE2 φ) =
            (1 / 2 + ε) * vecDot (v φ) (berryE2 φ) := by
          rw [hv_eq]
          simp only [vecDot, Pi.smul_apply, smul_eq_mul, Fin.sum_univ_three]; ring
        have h2 : vecDot (v φ) (berryLoopS ε φ *ᵥ berryE2 φ) =
            (1 / 2 - ε) * vecDot (v φ) (berryE2 φ) := by
          rw [hE2_eig φ]
          simp only [vecDot, Pi.smul_apply, smul_eq_mul, Fin.sum_univ_three]; ring
        have h3 := vecDot_sym_mulVec (hS_sym φ) (v φ) (berryE2 φ)
        nlinarith only [h1, h2, h3, hε0]
      have hv2 : v φ 2 = 0 := by
        have hrow2 := congr_fun hv_eq 2
        simp only [berryLoopS, Matrix.mulVec, dotProduct, Pi.smul_apply, smul_eq_mul,
          Fin.sum_univ_three, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
          Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons] at hrow2
        nlinarith only [hrow2, hε0]
      have hpyth := berry_pythagorean (v φ) φ
      dsimp only [σ]
      rw [hdot_e2, hv2, hv_norm] at hpyth
      linarith
    have hσ_cont : ContinuousOn σ (Set.Icc (0 : ℝ) (2 * Real.pi)) := by
      have heq : σ = fun φ => v φ 0 * Real.cos (φ / 2) + v φ 1 * Real.sin (φ / 2) := by
        funext φ
        simp only [σ, vecDot, berryE1, Fin.sum_univ_three, Matrix.cons_val_zero,
          Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
        ring
      rw [heq]
      exact ((hv_cont 0).mul (by fun_prop)).add ((hv_cont 1).mul (by fun_prop))
    have h2pi_pos : (0 : ℝ) ≤ 2 * Real.pi := by positivity
    have hσ0_sq : (σ 0) ^ 2 = 1 := hσ_sq 0 ⟨le_refl _, h2pi_pos⟩
    have hσ_end : σ (2 * Real.pi) = -σ 0 := by
      have hanti := hE1_anti 0
      rw [zero_add] at hanti
      dsimp only [σ]
      rw [hv_per, hanti]
      simp only [vecDot, Pi.neg_apply, Fin.sum_univ_three]; ring
    have h0_mem_range : (0 : ℝ) ∈ σ '' Set.Icc (0 : ℝ) (2 * Real.pi) := by
      rcases sq_eq_one_iff.mp hσ0_sq with hpos | hneg
      · have hle : σ (2 * Real.pi) ≤ 0 := by linarith
        have hge : (0 : ℝ) ≤ σ 0 := by linarith
        exact intermediate_value_Icc' h2pi_pos hσ_cont ⟨hle, hge⟩
      · have hle : σ 0 ≤ 0 := by linarith
        have hge : (0 : ℝ) ≤ σ (2 * Real.pi) := by linarith
        exact intermediate_value_Icc h2pi_pos hσ_cont ⟨hle, hge⟩
    obtain ⟨φ₀, hφ₀_mem, hφ₀_zero⟩ := h0_mem_range
    have := hσ_sq φ₀ hφ₀_mem
    rw [hφ₀_zero] at this
    norm_num at this
  · rintro ⟨v, hv_cont, hv_eig, hv_per⟩
    let σ : ℝ → ℝ := fun φ => vecDot (v φ) (berryE2 φ)
    have hσ_sq : ∀ φ ∈ Set.Icc (0 : ℝ) (2 * Real.pi), (σ φ) ^ 2 = 1 := by
      intro φ hφ
      obtain ⟨hv_norm, hv_eq⟩ := hv_eig φ hφ
      have hdot_e1 : vecDot (v φ) (berryE1 φ) = 0 := by
        have h1 : vecDot (berryLoopS ε φ *ᵥ v φ) (berryE1 φ) =
            (1 / 2 - ε) * vecDot (v φ) (berryE1 φ) := by
          rw [hv_eq]
          simp only [vecDot, Pi.smul_apply, smul_eq_mul, Fin.sum_univ_three]; ring
        have h2 : vecDot (v φ) (berryLoopS ε φ *ᵥ berryE1 φ) =
            (1 / 2 + ε) * vecDot (v φ) (berryE1 φ) := by
          rw [hE1_eig φ]
          simp only [vecDot, Pi.smul_apply, smul_eq_mul, Fin.sum_univ_three]; ring
        have h3 := vecDot_sym_mulVec (hS_sym φ) (v φ) (berryE1 φ)
        nlinarith only [h1, h2, h3, hε0]
      have hv2 : v φ 2 = 0 := by
        have hrow2 := congr_fun hv_eq 2
        simp only [berryLoopS, Matrix.mulVec, dotProduct, Pi.smul_apply, smul_eq_mul,
          Fin.sum_univ_three, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
          Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons] at hrow2
        nlinarith only [hrow2, hε32]
      have hpyth := berry_pythagorean (v φ) φ
      dsimp only [σ]
      rw [hdot_e1, hv2, hv_norm] at hpyth
      linarith
    have hσ_cont : ContinuousOn σ (Set.Icc (0 : ℝ) (2 * Real.pi)) := by
      have heq : σ = fun φ => v φ 0 * (-Real.sin (φ / 2)) + v φ 1 * Real.cos (φ / 2) := by
        funext φ
        simp only [σ, vecDot, berryE2, Fin.sum_univ_three, Matrix.cons_val_zero,
          Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
        ring
      rw [heq]
      exact ((hv_cont 0).mul (by fun_prop)).add ((hv_cont 1).mul (by fun_prop))
    have h2pi_pos : (0 : ℝ) ≤ 2 * Real.pi := by positivity
    have hσ0_sq : (σ 0) ^ 2 = 1 := hσ_sq 0 ⟨le_refl _, h2pi_pos⟩
    have hσ_end : σ (2 * Real.pi) = -σ 0 := by
      have hanti := hE2_anti 0
      rw [zero_add] at hanti
      dsimp only [σ]
      rw [hv_per, hanti]
      simp only [vecDot, Pi.neg_apply, Fin.sum_univ_three]; ring
    have h0_mem_range : (0 : ℝ) ∈ σ '' Set.Icc (0 : ℝ) (2 * Real.pi) := by
      rcases sq_eq_one_iff.mp hσ0_sq with hpos | hneg
      · have hle : σ (2 * Real.pi) ≤ 0 := by linarith
        have hge : (0 : ℝ) ≤ σ 0 := by linarith
        exact intermediate_value_Icc' h2pi_pos hσ_cont ⟨hle, hge⟩
      · have hle : σ 0 ≤ 0 := by linarith
        have hge : (0 : ℝ) ≤ σ (2 * Real.pi) := by linarith
        exact intermediate_value_Icc h2pi_pos hσ_cont ⟨hle, hge⟩
    obtain ⟨φ₀, hφ₀_mem, hφ₀_zero⟩ := h0_mem_range
    have := hσ_sq φ₀ hφ₀_mem
    rw [hφ₀_zero] at this
    norm_num at this

private lemma thm86_part_b :
    ((∀ θ : ℝ,
        let u : Vec3 := ![Real.cos θ, Real.sin θ, 0]
        vecSqNorm u = 1 ∧ degStrainMat *ᵥ u = u) ∧
      (∀ c : ℝ,
        let ωc : Vec3 := ![1, 0, c]
        (∀ θ : ℝ,
          let u : Vec3 := ![Real.cos θ, Real.sin θ, 0]
          (vecDot ωc u) ^ 2 / vecSqNorm ωc = (Real.cos θ) ^ 2 / (1 + c ^ 2)) ∧
        (∀ y ∈ Set.Icc (0 : ℝ) (1 / (1 + c ^ 2)),
          ∃ θ ∈ Set.Icc (0 : ℝ) (Real.pi / 2),
            let u : Vec3 := ![Real.cos θ, Real.sin θ, 0]
            (vecDot ωc u) ^ 2 / vecSqNorm ωc = y) ∧
        invS2 degStrainMat = 6 ∧
        invS3 degStrainMat = -6 ∧
        invW2 ωc = 1 + c ^ 2 ∧
        invI1 degStrainMat ωc = 1 - 2 * c ^ 2 ∧
        invI2 degStrainMat ωc = 1 + 4 * c ^ 2)) ∧
    ((∀ δ : ℝ, 0 < δ → δ < 3 / 2 →
        (∀ vPos : Vec3, vecSqNorm vPos = 1 → crossingS δ *ᵥ vPos = (1 / 2 + δ) • vPos →
          (vecDot (![1, 0, 0] : Vec3) vPos) ^ 2 = 1) ∧
        (∀ vNeg : Vec3, vecSqNorm vNeg = 1 → crossingS (-δ) *ᵥ vNeg = (1 / 2 + δ) • vNeg →
          (vecDot (![1, 0, 0] : Vec3) vNeg) ^ 2 = 0) ∧
        (∀ vPos vNeg : Vec3,
          vecSqNorm vPos = 1 → crossingS δ *ᵥ vPos = (1 / 2 + δ) • vPos →
          vecSqNorm vNeg = 1 → crossingS (-δ) *ᵥ vNeg = (1 / 2 + δ) • vNeg →
          |(vecDot (![1, 0, 0] : Vec3) vPos) ^ 2 - (vecDot (![1, 0, 0] : Vec3) vNeg) ^ 2| = 1) ∧
        |invI1 (crossingS δ) ![1, 0, 0] - invI1 (crossingS (-δ)) ![1, 0, 0]| = 2 * δ) ∧
      (∀ t : ℝ,
        invI1 (crossingS t) ![1, 0, 0] = 1 / 2 + t ∧
        invI2 (crossingS t) ![1, 0, 0] = (1 / 2 + t) ^ 2 ∧
        HasDerivAt (fun τ => invI1 (crossingS τ) ![1, 0, 0]) 1 t ∧
        HasDerivAt (fun τ => invI2 (crossingS τ) ![1, 0, 0]) (2 * (1 / 2 + t)) t)) := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
  · intro θ
    dsimp only
    constructor
    · simp only [vecSqNorm, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
      linarith [Real.sin_sq_add_cos_sq θ]
    · apply vec3_ext' <;>
        simp [degStrainMat, Matrix.mulVec_diagonal]
  · intro c
    dsimp only
    have hc_pos : 0 < 1 + c ^ 2 := by positivity
    have hdot_eq : ∀ θ : ℝ,
        (vecDot (![1, 0, c] : Vec3) ![Real.cos θ, Real.sin θ, 0]) ^ 2 /
          vecSqNorm (![1, 0, c] : Vec3) = (Real.cos θ) ^ 2 / (1 + c ^ 2) := fun θ => by
      simp only [vecDot, vecSqNorm, Fin.sum_univ_three, Matrix.cons_val_zero,
        Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
      ring
    refine ⟨hdot_eq, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro y hy
      have hz0 : 0 ≤ (1 + c ^ 2) * y := mul_nonneg (le_of_lt hc_pos) hy.1
      have hz1 : (1 + c ^ 2) * y ≤ 1 := by
        have := mul_le_mul_of_nonneg_left hy.2 (le_of_lt hc_pos)
        rwa [mul_one_div_cancel (ne_of_gt hc_pos)] at this
      let s : ℝ := Real.sqrt ((1 + c ^ 2) * y)
      have hs0 : 0 ≤ s := Real.sqrt_nonneg _
      have hs1 : s ≤ 1 := by
        rw [show (1 : ℝ) = Real.sqrt 1 by norm_num]
        exact Real.sqrt_le_sqrt hz1
      refine ⟨Real.arccos s, ⟨Real.arccos_nonneg s, Real.arccos_le_pi_div_two.mpr hs0⟩, ?_⟩
      rw [hdot_eq, Real.cos_arccos (by linarith) hs1, Real.sq_sqrt hz0]
      field_simp [ne_of_gt hc_pos]
    · simp only [invS2, degStrainMat, Matrix.trace, Matrix.diag, Matrix.mul_apply,
        Matrix.diagonal_apply, Fin.sum_univ_three, Fin.isValue]
      norm_num
    · simp only [invS3, degStrainMat, Matrix.trace, Matrix.diag, Matrix.mul_apply,
        Matrix.diagonal_apply, Fin.sum_univ_three, Fin.isValue]
      norm_num
    · simp only [invW2, vecSqNorm, Fin.sum_univ_three, Matrix.cons_val_zero,
        Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
      ring
    · simp only [invI1, quadForm, degStrainMat, Matrix.diagonal_apply, Fin.sum_univ_three,
        Fin.isValue, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons]
      norm_num; ring
    · simp only [invI2, vecSqNorm, degStrainMat, Matrix.mulVec_diagonal, Fin.sum_univ_three,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
      ring
  · intro δ hδ0 _hδ32
    have hvPos_claim : ∀ vPos : Vec3, vecSqNorm vPos = 1 → crossingS δ *ᵥ vPos = (1 / 2 + δ) • vPos →
        (vecDot (![1, 0, 0] : Vec3) vPos) ^ 2 = 1 := by
      intro vPos hnorm heig
      have hr1 := congr_fun heig 1
      have hr2 := congr_fun heig 2
      simp only [crossingS, Matrix.mulVec_diagonal, Pi.smul_apply, smul_eq_mul,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
        Matrix.tail_cons] at hr1 hr2
      have hv1 : vPos 1 = 0 := by nlinarith
      have hv2 : vPos 2 = 0 := by nlinarith
      simp only [vecSqNorm, Fin.sum_univ_three] at hnorm
      simp only [vecDot, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
      nlinarith [hv1, hv2, hnorm]
    have hvNeg_claim : ∀ vNeg : Vec3, vecSqNorm vNeg = 1 → crossingS (-δ) *ᵥ vNeg = (1 / 2 + δ) • vNeg →
        (vecDot (![1, 0, 0] : Vec3) vNeg) ^ 2 = 0 := by
      intro vNeg _ heig
      have hr0 := congr_fun heig 0
      simp only [crossingS, Matrix.mulVec_diagonal, Pi.smul_apply, smul_eq_mul,
        Matrix.cons_val_zero] at hr0
      have hv0 : vNeg 0 = 0 := by nlinarith
      simp only [vecDot, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
      nlinarith [hv0]
    refine ⟨hvPos_claim, hvNeg_claim, ?_, ?_⟩
    · intro vPos vNeg hn1 he1 hn2 he2
      rw [hvPos_claim vPos hn1 he1, hvNeg_claim vNeg hn2 he2]
      norm_num
    · have h1 : invI1 (crossingS δ) ![1, 0, 0] = 1 / 2 + δ := by
        simp only [invI1, quadForm, crossingS, Matrix.diagonal_apply, Fin.sum_univ_three,
          Fin.isValue, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.head_cons, Matrix.tail_cons]
        norm_num
      have h2 : invI1 (crossingS (-δ)) ![1, 0, 0] = 1 / 2 - δ := by
        simp only [invI1, quadForm, crossingS, Matrix.diagonal_apply, Fin.sum_univ_three,
          Fin.isValue, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.head_cons, Matrix.tail_cons]
        norm_num; ring
      rw [h1, h2, show (1 / 2 + δ) - (1 / 2 - δ) = 2 * δ by ring, abs_of_pos (by linarith)]
  · intro t
    have hI1_eq : (fun τ => invI1 (crossingS τ) ![1, 0, 0]) = fun τ => 1 / 2 + τ := by
      funext τ
      simp only [invI1, quadForm, crossingS, Matrix.diagonal_apply, Fin.sum_univ_three,
        Fin.isValue, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons]
      norm_num
    have hI2_eq : (fun τ => invI2 (crossingS τ) ![1, 0, 0]) = fun τ => (1 / 2 + τ) ^ 2 := by
      funext τ
      simp only [invI2, vecSqNorm, crossingS, Matrix.mulVec_diagonal, Fin.sum_univ_three,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
      ring
    refine ⟨congr_fun hI1_eq t, congr_fun hI2_eq t, ?_, ?_⟩
    · rw [hI1_eq]
      simpa using (hasDerivAt_id' t).const_add (1 / 2 : ℝ)
    · rw [hI2_eq]
      have hd := ((hasDerivAt_id' t).const_add (1 / 2 : ℝ)).pow 2
      refine hd.congr_deriv ?_
      push_cast; ring

private lemma vecSqNorm_eq_dotProduct (v : Vec3) : vecSqNorm v = v ⬝ᵥ v := by
  simp only [vecSqNorm, dotProduct, Fin.sum_univ_three]; ring

private lemma quadForm_eq_dotProduct (v : Vec3) (M : Mat3) : quadForm v M = v ⬝ᵥ (M *ᵥ v) := by
  simp only [quadForm, dotProduct, Matrix.mulVec, Fin.sum_univ_three]; ring

private lemma thm86_part_c :
    (∀ (R S : Mat3) (ω : Vec3) (σ : ℝ), Rᵀ * R = 1 → σ ^ 2 = 1 →
      let S' := R * S * Rᵀ
      let ω' := σ • (R *ᵥ ω)
      invS2 S' = invS2 S ∧
      invS3 S' = invS3 S ∧
      invW2 ω' = invW2 ω ∧
      invI1 S' ω' = invI1 S ω ∧
      invI2 S' ω' = invI2 S ω) ∧
    (∀ (S : Mat3) (ω : Vec3), Sᵀ = S → S.trace = 0 →
      let A := S + skewOfOmega ω
      invS2 S = hsNormSq S ∧
      invS3 S = 3 * S.det ∧
      invI2 S ω = quadForm ω (S * S) ∧
      invQ A = (1 / 4 : ℝ) * invW2 ω - (1 / 2 : ℝ) * invS2 S ∧
      invR A = -(1 / 3 : ℝ) * invS3 S - (1 / 4 : ℝ) * invI1 S ω ∧
      S * S * S = ((1 / 2 : ℝ) * invS2 S) • S + ((1 / 3 : ℝ) * invS3 S) • (1 : Mat3) ∧
      quadForm ω (S * S * S) =
        (1 / 2 : ℝ) * invS2 S * invI1 S ω + (1 / 3 : ℝ) * invS3 S * invW2 ω ∧
      invW2 ω * invI2 S ω - (invI1 S ω) ^ 2 = vecSqNorm (vecCross ω (S *ᵥ ω)) ∧
      (invI1 S ω) ^ 2 ≤ invW2 ω * invI2 S ω) ∧
    (∀ (S P : ℝ → Mat3) (ω : ℝ → Vec3) (t : ℝ),
      (S t)ᵀ = S t → (P t)ᵀ = P t →
      (∀ i : Fin 3, HasDerivAt (fun τ => ω τ i) ((S t *ᵥ ω t) i) t) →
      (∀ i j : Fin 3,
        HasDerivAt (fun τ => S τ i j)
          (-(S t * S t) i j -
            (1 / 4 : ℝ) * (outerProd (ω t) (ω t) i j - vecSqNorm (ω t) * (1 : Mat3) i j) -
            P t i j) t) →
      (∀ i : Fin 3, HasDerivAt (fun τ => (S τ *ᵥ ω τ) i) (-(P t *ᵥ ω t) i) t) ∧
      HasDerivAt (fun τ => invW2 (ω τ)) (2 * invI1 (S t) (ω t)) t ∧
      HasDerivAt (fun τ => invI1 (S τ) (ω τ)) (invI2 (S t) (ω t) - quadForm (ω t) (P t)) t ∧
      HasDerivAt (fun τ => 2 * invI1 (S τ) (ω τ))
        (2 * invI2 (S t) (ω t) - 2 * quadForm (ω t) (P t)) t) := by
  refine ⟨?_, ?_, ?_⟩
  · intro R S ω σ hRtR hσ
    dsimp only
    have hnorm_orth : ∀ u : Vec3, vecSqNorm (σ • (R *ᵥ u)) = vecSqNorm u := fun u => by
      rw [vecSqNorm_eq_dotProduct, vecSqNorm_eq_dotProduct, smul_dotProduct, dotProduct_smul,
        smul_eq_mul, smul_eq_mul, ← mul_assoc, ← sq, hσ, one_mul,
        Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, Matrix.mulVec_mulVec, hRtR,
        Matrix.one_mulVec]
    have hS'ω' : (R * S * Rᵀ) *ᵥ (σ • (R *ᵥ ω)) = σ • (R *ᵥ (S *ᵥ ω)) := by
      rw [Matrix.mulVec_smul, Matrix.mulVec_mulVec, Matrix.mul_assoc R S Rᵀ,
        Matrix.mul_assoc R (S * Rᵀ) R, Matrix.mul_assoc S Rᵀ R, hRtR, Matrix.mul_one,
        ← Matrix.mulVec_mulVec]
    refine ⟨?_, ?_, hnorm_orth ω, ?_, ?_⟩
    · unfold invS2
      calc
        ((R * S * Rᵀ) * (R * S * Rᵀ)).trace
            = (R * (S * (Rᵀ * R) * S * Rᵀ)).trace := by simp only [Matrix.mul_assoc]
        _ = (R * (S * S * Rᵀ)).trace := by rw [hRtR, Matrix.mul_one]
        _ = ((S * S * Rᵀ) * R).trace := Matrix.trace_mul_comm R (S * S * Rᵀ)
        _ = (S * S * (Rᵀ * R)).trace := by simp only [Matrix.mul_assoc]
        _ = (S * S).trace := by rw [hRtR, Matrix.mul_one]
    · unfold invS3
      calc
        ((R * S * Rᵀ) * (R * S * Rᵀ) * (R * S * Rᵀ)).trace
            = (R * (S * (Rᵀ * R) * S * (Rᵀ * R) * S * Rᵀ)).trace := by
              simp only [Matrix.mul_assoc]
        _ = (R * (S * S * S * Rᵀ)).trace := by rw [hRtR, Matrix.mul_one, Matrix.mul_one]
        _ = ((S * S * S * Rᵀ) * R).trace := Matrix.trace_mul_comm R (S * S * S * Rᵀ)
        _ = (S * S * S * (Rᵀ * R)).trace := by simp only [Matrix.mul_assoc]
        _ = (S * S * S).trace := by rw [hRtR, Matrix.mul_one]
    · unfold invI1
      rw [quadForm_eq_dotProduct, quadForm_eq_dotProduct, hS'ω', smul_dotProduct, dotProduct_smul,
        smul_eq_mul, smul_eq_mul, ← mul_assoc, ← sq, hσ, one_mul,
        Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, Matrix.mulVec_mulVec, hRtR,
        Matrix.one_mulVec]
    · unfold invI2
      rw [hS'ω']
      exact hnorm_orth (S *ᵥ ω)
  · intro S ω hSsym hStr
    dsimp only
    obtain ⟨hS10, hS20, hS21⟩ := mat3_sym_entries hSsym
    have htr : S 0 0 + S 1 1 + S 2 2 = 0 := by rwa [m3_sum_expand] at hStr
    have hS22 : S 2 2 = -(S 0 0 + S 1 1) := by linarith only [htr]
    have hS2 : invS2 S = hsNormSq S := by
      unfold invS2 hsNormSq hsInner
      rw [hSsym]
    have hS3 : invS3 S = 3 * S.det := by
      simp only [invS3, Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.det_fin_three,
        Fin.sum_univ_three]
      rw [hS10, hS20, hS21, hS22]
      ring
    have hI2 : invI2 S ω = quadForm ω (S * S) := by
      simp only [invI2, vecSqNorm, quadForm, Matrix.mulVec, dotProduct, Matrix.mul_apply,
        Fin.sum_univ_three]
      rw [hS10, hS20, hS21]
      ring
    have hQ : invQ (S + skewOfOmega ω) = (1 / 4 : ℝ) * invW2 ω - (1 / 2 : ℝ) * invS2 S := by
      simp only [invQ, invW2, invS2, vecSqNorm, skewOfOmega, Matrix.trace, Matrix.diag,
        Matrix.mul_apply, Matrix.add_apply, Matrix.of_apply, Fin.sum_univ_three,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
      rw [hS10, hS20, hS21]
      ring
    have hR : invR (S + skewOfOmega ω) =
        -(1 / 3 : ℝ) * invS3 S - (1 / 4 : ℝ) * invI1 S ω := by
      simp only [invR, invS3, invI1, quadForm, skewOfOmega, Matrix.trace, Matrix.diag,
        Matrix.mul_apply, Matrix.add_apply, Matrix.of_apply, Fin.sum_univ_three,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
      rw [hS10, hS20, hS21, hS22]
      ring
    have hCH : S * S * S = ((1 / 2 : ℝ) * invS2 S) • S + ((1 / 3 : ℝ) * invS3 S) • (1 : Mat3) := by
      apply mat3_ext' <;>
        (simp only [invS2, invS3, Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.add_apply,
          Matrix.smul_apply, Matrix.one_apply, smul_eq_mul, Fin.sum_univ_three, Fin.isValue];
         norm_num;
         rw [hS10, hS20, hS21, hS22];
         ring)
    have hDeg3 : quadForm ω (S * S * S) =
        (1 / 2 : ℝ) * invS2 S * invI1 S ω + (1 / 3 : ℝ) * invS3 S * invW2 ω := by
      rw [hCH]
      simp only [quadForm, invI1, invW2, vecSqNorm, Matrix.add_apply, Matrix.smul_apply,
        Matrix.one_apply, smul_eq_mul, Fin.sum_univ_three, Fin.isValue]
      norm_num; ring
    have hLag : invW2 ω * invI2 S ω - (invI1 S ω) ^ 2 = vecSqNorm (vecCross ω (S *ᵥ ω)) := by
      simp only [invW2, invI2, invI1, vecSqNorm, quadForm, vecCross, Matrix.mulVec, dotProduct,
        Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons]
      rw [hS10, hS20, hS21]
      ring
    have hCS : (invI1 S ω) ^ 2 ≤ invW2 ω * invI2 S ω := by
      linarith [hLag, vecSqNorm_nonneg (vecCross ω (S *ᵥ ω))]
    exact ⟨hS2, hS3, hI2, hQ, hR, hCH, hDeg3, hLag, hCS⟩
  · intro S P ω t hSsym _hPsym hdω hdS
    obtain ⟨hS10, hS20, hS21⟩ := mat3_sym_entries hSsym
    have hd_Sω : ∀ i : Fin 3, HasDerivAt (fun τ => (S τ *ᵥ ω τ) i) (-(P t *ᵥ ω t) i) t := by
      intro i
      have hsum : HasDerivAt (fun τ => ∑ j : Fin 3, S τ i j * ω τ j)
          (∑ j : Fin 3,
            ((-(S t * S t) i j -
              (1 / 4 : ℝ) * (outerProd (ω t) (ω t) i j - vecSqNorm (ω t) * (1 : Mat3) i j) -
              P t i j) * ω t j + S t i j * (S t *ᵥ ω t) j)) t :=
        HasDerivAt.fun_sum fun j _ => (hdS i j).mul (hdω j)
      have heq : (fun τ => (S τ *ᵥ ω τ) i) = fun τ => ∑ j : Fin 3, S τ i j * ω τ j := by
        funext τ; simp [Matrix.mulVec, dotProduct]
      rw [heq]
      refine hsum.congr_deriv ?_
      fin_cases i <;>
        (simp only [outerProd, vecSqNorm, Matrix.mulVec, dotProduct, Matrix.mul_apply,
          Matrix.of_apply, Matrix.one_apply, Fin.sum_univ_three, Fin.isValue];
         norm_num; ring)
    have hd_W2 : HasDerivAt (fun τ => invW2 (ω τ)) (2 * invI1 (S t) (ω t)) t := by
      have heq : (fun τ => invW2 (ω τ)) = fun τ => ∑ i : Fin 3, (ω τ i) ^ 2 := rfl
      rw [heq]
      have hsum : HasDerivAt (fun τ => ∑ i : Fin 3, (ω τ i) ^ 2)
          (∑ i : Fin 3, ((2 : ℕ) * (ω t i) ^ 1 * (S t *ᵥ ω t) i)) t :=
        HasDerivAt.fun_sum fun i _ => (hdω i).pow 2
      refine hsum.congr_deriv ?_
      simp only [invI1, quadForm, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
      push_cast; rw [hS10, hS20, hS21]; ring
    have hd_I1 : HasDerivAt (fun τ => invI1 (S τ) (ω τ))
        (invI2 (S t) (ω t) - quadForm (ω t) (P t)) t := by
      have heq : (fun τ => invI1 (S τ) (ω τ)) =
          fun τ => ∑ i : Fin 3, ω τ i * (S τ *ᵥ ω τ) i := by
        funext τ
        simp only [invI1, quadForm, Matrix.mulVec, dotProduct, Fin.sum_univ_three]; ring
      rw [heq]
      have hsum : HasDerivAt (fun τ => ∑ i : Fin 3, ω τ i * (S τ *ᵥ ω τ) i)
          (∑ i : Fin 3, ((S t *ᵥ ω t) i * (S t *ᵥ ω t) i + ω t i * (-(P t *ᵥ ω t) i))) t :=
        HasDerivAt.fun_sum fun i _ => (hdω i).mul (hd_Sω i)
      refine hsum.congr_deriv ?_
      simp only [invI2, vecSqNorm, quadForm, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
      ring
    have hd_2I1 : HasDerivAt (fun τ => 2 * invI1 (S τ) (ω τ))
        (2 * invI2 (S t) (ω t) - 2 * quadForm (ω t) (P t)) t := by
      refine (hd_I1.const_mul 2).congr_deriv ?_
      ring
    exact ⟨hd_Sω, hd_W2, hd_I1, hd_2I1⟩

private lemma thm86_part_d :
    (∀ (S : Mat3) (ω : Vec3), Sᵀ = S → S.trace = 0 →
      let A := S + skewOfOmega ω
      0 < invI1 S ω → 8 * (invS2 S) ^ 3 < 27 * (invI1 S ω) ^ 2 →
      invR A < 0 ∧ (2 * invS2 S ≤ invW2 ω → 0 ≤ invQ A ∧ 0 < vieillefosseD A)) ∧
    (∀ (S : Mat3) (ω : Vec3), Sᵀ = S → S.trace = 0 →
      let A := S + skewOfOmega ω
      0 < invI1 S ω → 32 * (invS2 S) ^ 3 < 27 * (invI1 S ω) ^ 2 →
      invR A < 0 ∧ 0 < vieillefosseD A) ∧
    (let S₁ := degStrainMat
     let ω₁ : Vec3 := ![4, 0, 2]
     let A₁ := S₁ + skewOfOmega ω₁
     S₁ᵀ = S₁ ∧ S₁.trace = 0 ∧ invS2 S₁ = 6 ∧ invI1 S₁ ω₁ = 8 ∧
     27 * (invI1 S₁ ω₁) ^ 2 = 8 * (invS2 S₁) ^ 3 ∧
     invQ A₁ = 2 ∧ 0 ≤ invQ A₁ ∧ invR A₁ = 0) ∧
    (let S₂ := degStrainMat
     let ω₂ : Vec3 := ![Real.sqrt (32 / 3), 0, Real.sqrt (4 / 3)]
     let A₂ := S₂ + skewOfOmega ω₂
     invQ A₂ = 0 ∧ invR A₂ = 0 ∧ vieillefosseD A₂ = 0 ∧
     27 * (invI1 S₂ ω₂) ^ 2 = 8 * (invS2 S₂) ^ 3 ∧
     invI1 S₂ ω₂ / (invW2 ω₂ * Real.sqrt (invS2 S₂)) = Real.sqrt 6 / 9) ∧
    (let S₃ : Mat3 := Matrix.diagonal ![2, -1, -1]
     let ω₃ : Vec3 := ![3, 0, 0]
     let A₃ := S₃ + skewOfOmega ω₃
     S₃ᵀ = S₃ ∧ S₃.trace = 0 ∧ invQ A₃ = -(3 / 4 : ℝ) ∧ invQ A₃ < 0 ∧
     32 * (invS2 S₃) ^ 3 < 27 * (invI1 S₃ ω₃) ^ 2 ∧
     invR A₃ = -(13 / 2 : ℝ) ∧ invR A₃ < 0 ∧
     vieillefosseD A₃ = 18225 / 64 ∧ 0 < vieillefosseD A₃) := by
  have hS3_bound : ∀ S : Mat3, Sᵀ = S → S.trace = 0 →
      (invS3 S) ^ 2 ≤ (1 / 6 : ℝ) * (invS2 S) ^ 3 := by
    intro S hSsym hStr
    have hring := thm86_part_c.2.1 S 0 hSsym hStr
    have h45 := (vieillefosse_manifold_degeneracy_second_order_escape_and_strain_threshold.1
      S hSsym hStr).1
    rw [hring.2.1, hring.1]
    exact h45
  have hS2_nonneg : ∀ S : Mat3, Sᵀ = S → 0 ≤ invS2 S := by
    intro S hSsym
    rw [show invS2 S = hsNormSq S by unfold invS2 hsNormSq hsInner; rw [hSsym], hsNormSq_expand]
    positivity
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro S ω hSsym hStr _A hI1 hcone
    have hring := thm86_part_c.2.1 S ω hSsym hStr
    have hQeq := hring.2.2.2.1
    have hReq := hring.2.2.2.2.1
    have hS3b := hS3_bound S hSsym hStr
    have hsq_strict : (4 * invS3 S) ^ 2 < (3 * invI1 S ω) ^ 2 := by nlinarith
    have hsum_pos : 0 < 4 * invS3 S + 3 * invI1 S ω := by nlinarith
    have hRneg : invR (S + skewOfOmega ω) < 0 := by rw [hReq]; linarith
    refine ⟨hRneg, ?_⟩
    intro hW2
    have hQnn : 0 ≤ invQ (S + skewOfOmega ω) := by rw [hQeq]; linarith
    refine ⟨hQnn, ?_⟩
    unfold vieillefosseD
    have hRsq : 0 < (invR (S + skewOfOmega ω)) ^ 2 := sq_pos_of_ne_zero (ne_of_lt hRneg)
    have hQ3 : 0 ≤ (invQ (S + skewOfOmega ω)) ^ 3 := pow_nonneg hQnn 3
    nlinarith
  · intro S ω hSsym hStr _A hI1 hcone
    have hring := thm86_part_c.2.1 S ω hSsym hStr
    have hQeq := hring.2.2.2.1
    have hReq := hring.2.2.2.2.1
    have hS3b := hS3_bound S hSsym hStr
    have hS2nn := hS2_nonneg S hSsym
    have hW2nn : 0 ≤ invW2 ω := vecSqNorm_nonneg ω
    have h8_strict : (8 * invS3 S) ^ 2 < (3 * invI1 S ω) ^ 2 := by nlinarith
    have hlin : (3 / 2 : ℝ) * invI1 S ω < 4 * invS3 S + 3 * invI1 S ω := by nlinarith
    have hRneg : invR (S + skewOfOmega ω) < 0 := by rw [hReq]; linarith
    have hRsq_lb : (1 / 8 : ℝ) * (invS2 S) ^ 3 < (27 / 4 : ℝ) * (invR (S + skewOfOmega ω)) ^ 2 := by
      have hnegR : (1 / 8 : ℝ) * invI1 S ω < -invR (S + skewOfOmega ω) := by
        rw [hReq]; linarith
      have hsq : ((1 / 8 : ℝ) * invI1 S ω) ^ 2 < (-invR (S + skewOfOmega ω)) ^ 2 := by
        nlinarith
      nlinarith
    refine ⟨hRneg, ?_⟩
    unfold vieillefosseD
    by_cases hQ : 0 ≤ invQ (S + skewOfOmega ω)
    · have hQ3 : 0 ≤ (invQ (S + skewOfOmega ω)) ^ 3 := pow_nonneg hQ 3
      have hRsq : 0 < (invR (S + skewOfOmega ω)) ^ 2 := sq_pos_of_ne_zero (ne_of_lt hRneg)
      nlinarith
    · have hQlt : invQ (S + skewOfOmega ω) < 0 := lt_of_not_ge hQ
      have hnegQ_pos : 0 < -invQ (S + skewOfOmega ω) := by linarith
      have hnegQ_le : -invQ (S + skewOfOmega ω) ≤ (1 / 2 : ℝ) * invS2 S := by
        rw [hQeq]; linarith
      have hcube : (-invQ (S + skewOfOmega ω)) ^ 3 ≤ ((1 / 2 : ℝ) * invS2 S) ^ 3 :=
        pow_le_pow_left₀ (le_of_lt hnegQ_pos) hnegQ_le 3
      have hQ3_lb : -((1 / 8 : ℝ) * (invS2 S) ^ 3) ≤ (invQ (S + skewOfOmega ω)) ^ 3 := by
        nlinarith
      linarith
  · dsimp only
    have hsym : degStrainMatᵀ = degStrainMat := by
      apply mat3_ext' <;> simp [degStrainMat]
    have htr : degStrainMat.trace = 0 := by
      simp [degStrainMat, Matrix.trace, Matrix.diag, Fin.sum_univ_three]; norm_num
    have hS2 : invS2 degStrainMat = 6 := by
      simp [invS2, degStrainMat, Matrix.trace, Matrix.diag, Matrix.mul_apply,
        Matrix.diagonal_apply, Fin.sum_univ_three]; norm_num
    have hS3 : invS3 degStrainMat = -6 := by
      simp [invS3, degStrainMat, Matrix.trace, Matrix.diag, Matrix.mul_apply,
        Matrix.diagonal_apply, Fin.sum_univ_three]; norm_num
    have hW2 : invW2 (![4, 0, 2] : Vec3) = 20 := by
      simp [invW2, vecSqNorm, Fin.sum_univ_three]; norm_num
    have hI1 : invI1 degStrainMat ![4, 0, 2] = 8 := by
      simp [invI1, quadForm, degStrainMat, Matrix.diagonal_apply, Fin.sum_univ_three]; norm_num
    have hring := thm86_part_c.2.1 degStrainMat ![4, 0, 2] hsym htr
    have hQ : invQ (degStrainMat + skewOfOmega ![4, 0, 2]) = 2 := by
      rw [hring.2.2.2.1, hW2, hS2]; norm_num
    have hR : invR (degStrainMat + skewOfOmega ![4, 0, 2]) = 0 := by
      rw [hring.2.2.2.2.1, hS3, hI1]; norm_num
    refine ⟨hsym, htr, hS2, hI1, by rw [hI1, hS2]; norm_num, hQ, by linarith, hR⟩
  · dsimp only
    have hsym : degStrainMatᵀ = degStrainMat := by
      apply mat3_ext' <;> simp [degStrainMat]
    have htr : degStrainMat.trace = 0 := by
      simp [degStrainMat, Matrix.trace, Matrix.diag, Fin.sum_univ_three]; norm_num
    have hS2 : invS2 degStrainMat = 6 := by
      simp [invS2, degStrainMat, Matrix.trace, Matrix.diag, Matrix.mul_apply,
        Matrix.diagonal_apply, Fin.sum_univ_three]; norm_num
    have hS3 : invS3 degStrainMat = -6 := by
      simp [invS3, degStrainMat, Matrix.trace, Matrix.diag, Matrix.mul_apply,
        Matrix.diagonal_apply, Fin.sum_univ_three]; norm_num
    have hsq1 : (Real.sqrt (32 / 3 : ℝ)) ^ 2 = 32 / 3 := Real.sq_sqrt (by norm_num)
    have hsq2 : (Real.sqrt (4 / 3 : ℝ)) ^ 2 = 4 / 3 := Real.sq_sqrt (by norm_num)
    have hW2 : invW2 (![Real.sqrt (32 / 3), 0, Real.sqrt (4 / 3)] : Vec3) = 12 := by
      simp only [invW2, vecSqNorm, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
      rw [hsq1, hsq2]; norm_num
    have hI1 : invI1 degStrainMat ![Real.sqrt (32 / 3), 0, Real.sqrt (4 / 3)] = 8 := by
      unfold invI1
      rw [quadForm_eq_dotProduct]
      simp only [degStrainMat, Matrix.mulVec_diagonal, dotProduct, Fin.sum_univ_three,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
        Matrix.tail_cons]
      linear_combination hsq1 - 2 * hsq2
    have hring := thm86_part_c.2.1 degStrainMat ![Real.sqrt (32 / 3), 0, Real.sqrt (4 / 3)] hsym htr
    have hQ : invQ (degStrainMat + skewOfOmega ![Real.sqrt (32 / 3), 0, Real.sqrt (4 / 3)]) = 0 := by
      rw [hring.2.2.2.1, hW2, hS2]; norm_num
    have hR : invR (degStrainMat + skewOfOmega ![Real.sqrt (32 / 3), 0, Real.sqrt (4 / 3)]) = 0 := by
      rw [hring.2.2.2.2.1, hS3, hI1]; norm_num
    have hD : vieillefosseD
        (degStrainMat + skewOfOmega ![Real.sqrt (32 / 3), 0, Real.sqrt (4 / 3)]) = 0 := by
      unfold vieillefosseD; rw [hQ, hR]; norm_num
    refine ⟨hQ, hR, hD, by rw [hI1, hS2]; norm_num, ?_⟩
    rw [hI1, hW2, hS2]
    have hsq6 : (Real.sqrt 6) ^ 2 = 6 := Real.sq_sqrt (by norm_num)
    have hne6 : Real.sqrt 6 ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr (by norm_num))
    field_simp [hne6]
    nlinarith [hsq6]
  · dsimp only
    let S₃ : Mat3 := Matrix.diagonal ![2, -1, -1]
    let ω₃ : Vec3 := ![3, 0, 0]
    have hsym : S₃ᵀ = S₃ := by
      apply mat3_ext' <;> simp [S₃]
    have htr : S₃.trace = 0 := by
      simp [S₃, Matrix.trace, Matrix.diag, Fin.sum_univ_three]; norm_num
    have hS2 : invS2 S₃ = 6 := by
      simp [invS2, S₃, Matrix.trace, Matrix.diag, Matrix.mul_apply,
        Matrix.diagonal_apply, Fin.sum_univ_three]; norm_num
    have hS3 : invS3 S₃ = 6 := by
      simp [invS3, S₃, Matrix.trace, Matrix.diag, Matrix.mul_apply,
        Matrix.diagonal_apply, Fin.sum_univ_three]; norm_num
    have hW2 : invW2 ω₃ = 9 := by
      simp [invW2, ω₃, vecSqNorm, Fin.sum_univ_three]; norm_num
    have hI1 : invI1 S₃ ω₃ = 18 := by
      simp [invI1, S₃, ω₃, quadForm, Matrix.diagonal_apply, Fin.sum_univ_three]; norm_num
    have hring := thm86_part_c.2.1 S₃ ω₃ hsym htr
    have hQ : invQ (S₃ + skewOfOmega ω₃) = -(3 / 4 : ℝ) := by
      rw [hring.2.2.2.1, hW2, hS2]; norm_num
    have hR : invR (S₃ + skewOfOmega ω₃) = -(13 / 2 : ℝ) := by
      rw [hring.2.2.2.2.1, hS3, hI1]; norm_num
    have hD : vieillefosseD (S₃ + skewOfOmega ω₃) = 18225 / 64 := by
      unfold vieillefosseD; rw [hQ, hR]; norm_num
    refine ⟨hsym, htr, hQ, by linarith, by rw [hS2, hI1]; norm_num, hR, by linarith, hD,
      by linarith⟩

/-- **Theorem 86 (`so3_invariant_ring_s4_berry_monodromy_and_basis_free_flip`):**
Repairs GS-2 global eigenframe regressions across Theorems 44(3), 45(3), 55, 57(1), and 82(a–b)
by proving:
- **(a)** Exact `ℤ₂` Berry monodromy (`-1`) and elementary IVT no-global-section theorem on
  `S⁴ \ Σ` along `berryLoopS ε φ` for BOTH `λ₁ = 1/2 + ε` and `λ₂ = 1/2 - ε`;
- **(b)** Degeneracy indeterminacy of `c₁²` across `[0, 1/(1+c²)]` on `diag(1, 1, -2)` and
  `O(1)` jump discontinuity `|c₁²(+δ) - c₁²(-δ)| = 1` across `λ₁ = λ₂` vs. smooth invariants;
- **(c)** Exact `O(3)` invariance of `(invS2, invS3, invW2, invI1, invI2)`, exact polynomial
  `(Q, R)` / traceless Cayley–Hamilton / Lagrange syzygies, and unnormalized `HasDerivAt`
  Ohkitani–Gibbon evolution valid everywhere including `|ω| = 0`;
- **(d)** Basis-free polynomial topological-flip cones (sharp Tier 1 `27 I₁² > 8 S₂³` recovering
  `σ̂ = √6/9` at `Q = 0`, and sufficient all-`Q` Tier 2 `27 I₁² > 32 S₂³` even for `Q < 0`) with
  explicit eigenframe-free sharpness witnesses. -/
theorem so3_invariant_ring_s4_berry_monodromy_and_basis_free_flip :
    -- Part 86(a): Exact S⁴ \ Σ ℤ₂ Berry monodromy & IVT no-global-section theorem
    (∀ ε : ℝ, 0 < ε → ε < 3 / 2 →
      (∀ φ : ℝ,
        (berryLoopS ε φ)ᵀ = berryLoopS ε φ ∧
        (berryLoopS ε φ).trace = 0 ∧
        berryLoopS ε (φ + 2 * Real.pi) = berryLoopS ε φ ∧
        invS2 (berryLoopS ε φ) = 3 / 2 + 2 * ε ^ 2 ∧
        invS3 (berryLoopS ε φ) = 3 * ε ^ 2 - 3 / 4 ∧
        (berryLoopS ε φ).det = ε ^ 2 - 1 / 4 ∧
        (1 / 2 - ε < 1 / 2 + ε ∧ (-1 : ℝ) < 1 / 2 - ε) ∧
        berryLoopS ε φ *ᵥ berryE1 φ = (1 / 2 + ε) • berryE1 φ ∧
        berryLoopS ε φ *ᵥ berryE2 φ = (1 / 2 - ε) • berryE2 φ ∧
        berryLoopS ε φ *ᵥ berryE3 = (-1 : ℝ) • berryE3 ∧
        vecSqNorm (berryE1 φ) = 1 ∧
        vecSqNorm (berryE2 φ) = 1 ∧
        vecDot (berryE1 φ) (berryE2 φ) = 0 ∧
        berryE1 (φ + 2 * Real.pi) = -berryE1 φ ∧
        vecDot (berryE1 0) (berryE1 (2 * Real.pi)) = -1 ∧
        berryE2 (φ + 2 * Real.pi) = -berryE2 φ ∧
        vecDot (berryE2 0) (berryE2 (2 * Real.pi)) = -1 ∧
        (∀ i : Fin 3, HasDerivAt (fun s => berryE1 s i) ((1 / 2 : ℝ) * berryE2 φ i) φ) ∧
        vecDot (berryE1 φ) ((1 / 2 : ℝ) • berryE2 φ) = 0 ∧
        vecDot (berryE2 φ) ((1 / 2 : ℝ) • berryE2 φ) = 1 / 2 ∧
        (∫ _s in (0 : ℝ)..2 * Real.pi, (1 / 2 : ℝ)) = Real.pi) ∧
      (¬ ∃ v : ℝ → Vec3,
        (∀ i : Fin 3, ContinuousOn (fun φ => v φ i) (Set.Icc (0 : ℝ) (2 * Real.pi))) ∧
        (∀ φ ∈ Set.Icc (0 : ℝ) (2 * Real.pi),
          vecSqNorm (v φ) = 1 ∧ berryLoopS ε φ *ᵥ v φ = (1 / 2 + ε) • v φ) ∧
        v (2 * Real.pi) = v 0) ∧
      (¬ ∃ v : ℝ → Vec3,
        (∀ i : Fin 3, ContinuousOn (fun φ => v φ i) (Set.Icc (0 : ℝ) (2 * Real.pi))) ∧
        (∀ φ ∈ Set.Icc (0 : ℝ) (2 * Real.pi),
          vecSqNorm (v φ) = 1 ∧ berryLoopS ε φ *ᵥ v φ = (1 / 2 - ε) • v φ) ∧
        v (2 * Real.pi) = v 0)) ∧
    -- Part 86(b): Degeneracy indeterminacy & O(1) discontinuity of c₁² vs. smooth invariants
    (((∀ θ : ℝ,
        let u : Vec3 := ![Real.cos θ, Real.sin θ, 0]
        vecSqNorm u = 1 ∧ degStrainMat *ᵥ u = u) ∧
      (∀ c : ℝ,
        let ωc : Vec3 := ![1, 0, c]
        (∀ θ : ℝ,
          let u : Vec3 := ![Real.cos θ, Real.sin θ, 0]
          (vecDot ωc u) ^ 2 / vecSqNorm ωc = (Real.cos θ) ^ 2 / (1 + c ^ 2)) ∧
        (∀ y ∈ Set.Icc (0 : ℝ) (1 / (1 + c ^ 2)),
          ∃ θ ∈ Set.Icc (0 : ℝ) (Real.pi / 2),
            let u : Vec3 := ![Real.cos θ, Real.sin θ, 0]
            (vecDot ωc u) ^ 2 / vecSqNorm ωc = y) ∧
        invS2 degStrainMat = 6 ∧
        invS3 degStrainMat = -6 ∧
        invW2 ωc = 1 + c ^ 2 ∧
        invI1 degStrainMat ωc = 1 - 2 * c ^ 2 ∧
        invI2 degStrainMat ωc = 1 + 4 * c ^ 2)) ∧
      ((∀ δ : ℝ, 0 < δ → δ < 3 / 2 →
          (∀ vPos : Vec3, vecSqNorm vPos = 1 → crossingS δ *ᵥ vPos = (1 / 2 + δ) • vPos →
            (vecDot (![1, 0, 0] : Vec3) vPos) ^ 2 = 1) ∧
          (∀ vNeg : Vec3, vecSqNorm vNeg = 1 → crossingS (-δ) *ᵥ vNeg = (1 / 2 + δ) • vNeg →
            (vecDot (![1, 0, 0] : Vec3) vNeg) ^ 2 = 0) ∧
          (∀ vPos vNeg : Vec3,
            vecSqNorm vPos = 1 → crossingS δ *ᵥ vPos = (1 / 2 + δ) • vPos →
            vecSqNorm vNeg = 1 → crossingS (-δ) *ᵥ vNeg = (1 / 2 + δ) • vNeg →
            |(vecDot (![1, 0, 0] : Vec3) vPos) ^ 2 - (vecDot (![1, 0, 0] : Vec3) vNeg) ^ 2| = 1) ∧
          |invI1 (crossingS δ) ![1, 0, 0] - invI1 (crossingS (-δ)) ![1, 0, 0]| = 2 * δ) ∧
        (∀ t : ℝ,
          invI1 (crossingS t) ![1, 0, 0] = 1 / 2 + t ∧
          invI2 (crossingS t) ![1, 0, 0] = (1 / 2 + t) ^ 2 ∧
          HasDerivAt (fun τ => invI1 (crossingS τ) ![1, 0, 0]) 1 t ∧
          HasDerivAt (fun τ => invI2 (crossingS τ) ![1, 0, 0]) (2 * (1 / 2 + t)) t))) ∧
    -- Part 86(c): Smooth global O(3)-invariant polynomial ring & unnormalized Ohkitani–Gibbon
    ((∀ (R S : Mat3) (ω : Vec3) (σ : ℝ), Rᵀ * R = 1 → σ ^ 2 = 1 →
        let S' := R * S * Rᵀ
        let ω' := σ • (R *ᵥ ω)
        invS2 S' = invS2 S ∧
        invS3 S' = invS3 S ∧
        invW2 ω' = invW2 ω ∧
        invI1 S' ω' = invI1 S ω ∧
        invI2 S' ω' = invI2 S ω) ∧
      (∀ (S : Mat3) (ω : Vec3), Sᵀ = S → S.trace = 0 →
        let A := S + skewOfOmega ω
        invS2 S = hsNormSq S ∧
        invS3 S = 3 * S.det ∧
        invI2 S ω = quadForm ω (S * S) ∧
        invQ A = (1 / 4 : ℝ) * invW2 ω - (1 / 2 : ℝ) * invS2 S ∧
        invR A = -(1 / 3 : ℝ) * invS3 S - (1 / 4 : ℝ) * invI1 S ω ∧
        S * S * S = ((1 / 2 : ℝ) * invS2 S) • S + ((1 / 3 : ℝ) * invS3 S) • (1 : Mat3) ∧
        quadForm ω (S * S * S) =
          (1 / 2 : ℝ) * invS2 S * invI1 S ω + (1 / 3 : ℝ) * invS3 S * invW2 ω ∧
        invW2 ω * invI2 S ω - (invI1 S ω) ^ 2 = vecSqNorm (vecCross ω (S *ᵥ ω)) ∧
        (invI1 S ω) ^ 2 ≤ invW2 ω * invI2 S ω) ∧
      (∀ (S P : ℝ → Mat3) (ω : ℝ → Vec3) (t : ℝ),
        (S t)ᵀ = S t → (P t)ᵀ = P t →
        (∀ i : Fin 3, HasDerivAt (fun τ => ω τ i) ((S t *ᵥ ω t) i) t) →
        (∀ i j : Fin 3,
          HasDerivAt (fun τ => S τ i j)
            (-(S t * S t) i j -
              (1 / 4 : ℝ) * (outerProd (ω t) (ω t) i j - vecSqNorm (ω t) * (1 : Mat3) i j) -
              P t i j) t) →
        (∀ i : Fin 3, HasDerivAt (fun τ => (S τ *ᵥ ω τ) i) (-(P t *ᵥ ω t) i) t) ∧
        HasDerivAt (fun τ => invW2 (ω τ)) (2 * invI1 (S t) (ω t)) t ∧
        HasDerivAt (fun τ => invI1 (S τ) (ω τ)) (invI2 (S t) (ω t) - quadForm (ω t) (P t)) t ∧
        HasDerivAt (fun τ => 2 * invI1 (S τ) (ω τ))
          (2 * invI2 (S t) (ω t) - 2 * quadForm (ω t) (P t)) t)) ∧
    -- Part 86(d): Basis-free polynomial topological-flip cones & sharpness witnesses
    ((∀ (S : Mat3) (ω : Vec3), Sᵀ = S → S.trace = 0 →
        let A := S + skewOfOmega ω
        0 < invI1 S ω → 8 * (invS2 S) ^ 3 < 27 * (invI1 S ω) ^ 2 →
        invR A < 0 ∧ (2 * invS2 S ≤ invW2 ω → 0 ≤ invQ A ∧ 0 < vieillefosseD A)) ∧
      (∀ (S : Mat3) (ω : Vec3), Sᵀ = S → S.trace = 0 →
        let A := S + skewOfOmega ω
        0 < invI1 S ω → 32 * (invS2 S) ^ 3 < 27 * (invI1 S ω) ^ 2 →
        invR A < 0 ∧ 0 < vieillefosseD A) ∧
      (let S₁ := degStrainMat
       let ω₁ : Vec3 := ![4, 0, 2]
       let A₁ := S₁ + skewOfOmega ω₁
       S₁ᵀ = S₁ ∧ S₁.trace = 0 ∧ invS2 S₁ = 6 ∧ invI1 S₁ ω₁ = 8 ∧
       27 * (invI1 S₁ ω₁) ^ 2 = 8 * (invS2 S₁) ^ 3 ∧
       invQ A₁ = 2 ∧ 0 ≤ invQ A₁ ∧ invR A₁ = 0) ∧
      (let S₂ := degStrainMat
       let ω₂ : Vec3 := ![Real.sqrt (32 / 3), 0, Real.sqrt (4 / 3)]
       let A₂ := S₂ + skewOfOmega ω₂
       invQ A₂ = 0 ∧ invR A₂ = 0 ∧ vieillefosseD A₂ = 0 ∧
       27 * (invI1 S₂ ω₂) ^ 2 = 8 * (invS2 S₂) ^ 3 ∧
       invI1 S₂ ω₂ / (invW2 ω₂ * Real.sqrt (invS2 S₂)) = Real.sqrt 6 / 9) ∧
      (let S₃ : Mat3 := Matrix.diagonal ![2, -1, -1]
       let ω₃ : Vec3 := ![3, 0, 0]
       let A₃ := S₃ + skewOfOmega ω₃
       S₃ᵀ = S₃ ∧ S₃.trace = 0 ∧ invQ A₃ = -(3 / 4 : ℝ) ∧ invQ A₃ < 0 ∧
       32 * (invS2 S₃) ^ 3 < 27 * (invI1 S₃ ω₃) ^ 2 ∧
       invR A₃ = -(13 / 2 : ℝ) ∧ invR A₃ < 0 ∧
       vieillefosseD A₃ = 18225 / 64 ∧ 0 < vieillefosseD A₃)) :=
  ⟨thm86_part_a, thm86_part_b, thm86_part_c, thm86_part_d⟩

-- ============================================================================
-- Section 2: Theorem 87 — Local Chart Flux Cocycles, Serrin Harmonic
--            Indefiniteness, 5D Inflow Obstruction & Chart-Local Biot–Savart
-- ============================================================================

private lemma hasDerivAt_adjMat3 (A : ℝ → Mat3) (B : Mat3) (t : ℝ)
    (hA : ∀ i j : Fin 3, HasDerivAt (fun τ => A τ i j) (B i j) t) :
    ∀ i j : Fin 3, HasDerivAt (fun τ => adjMat3 (A τ) i j) (adjMat3Deriv (A t) B i j) t := by
  intro i j
  fin_cases i <;> fin_cases j <;>
    (dsimp [adjMat3, adjMat3Deriv];
     try simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
       Matrix.head_cons, Matrix.tail_cons])
  · refine (((hA 1 1).mul (hA 2 2)).sub ((hA 1 2).mul (hA 2 1))).congr_deriv (by ring)
  · refine ((((hA 0 1).mul (hA 2 2)).sub ((hA 0 2).mul (hA 2 1))).neg).congr_deriv (by ring)
  · refine (((hA 0 1).mul (hA 1 2)).sub ((hA 0 2).mul (hA 1 1))).congr_deriv (by ring)
  · refine ((((hA 1 0).mul (hA 2 2)).sub ((hA 1 2).mul (hA 2 0))).neg).congr_deriv (by ring)
  · refine (((hA 0 0).mul (hA 2 2)).sub ((hA 0 2).mul (hA 2 0))).congr_deriv (by ring)
  · refine ((((hA 0 0).mul (hA 1 2)).sub ((hA 0 2).mul (hA 1 0))).neg).congr_deriv (by ring)
  · refine (((hA 1 0).mul (hA 2 1)).sub ((hA 1 1).mul (hA 2 0))).congr_deriv (by ring)
  · refine ((((hA 0 0).mul (hA 2 1)).sub ((hA 0 1).mul (hA 2 0))).neg).congr_deriv (by ring)
  · refine (((hA 0 0).mul (hA 1 1)).sub ((hA 0 1).mul (hA 1 0))).congr_deriv (by ring)

private lemma piola_column_div_zero (A : Mat3) (dA : Fin 3 → Mat3)
    (hSchwarz : ∀ j a c : Fin 3, dA j a c = dA c a j) :
    ∀ k : Fin 3, ∑ j : Fin 3, adjMat3Deriv A (dA j) j k = 0 := by
  intro k
  fin_cases k <;>
    (simp only [Fin.sum_univ_three];
     dsimp [adjMat3Deriv];
     simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
       Matrix.head_cons, Matrix.tail_cons])
  · rw [hSchwarz 1 1 0, hSchwarz 2 1 0, hSchwarz 2 1 1,
        hSchwarz 1 2 0, hSchwarz 2 2 0, hSchwarz 2 2 1]
    ring
  · rw [hSchwarz 1 0 0, hSchwarz 2 0 0, hSchwarz 2 0 1,
        hSchwarz 1 2 0, hSchwarz 2 2 0, hSchwarz 2 2 1]
    ring
  · rw [hSchwarz 1 0 0, hSchwarz 2 0 0, hSchwarz 2 0 1,
        hSchwarz 1 1 0, hSchwarz 2 1 0, hSchwarz 2 1 1]
    ring

private lemma thm87_part_a :
    -- (a1) Localized strain–pressure-Hessian cutoff flux cocycle (repairs Thm 46)
    ((∀ (χ : ℝ) (gχ u dΔp : Vec3) (A P : Mat3) (dP : Fin 3 → Mat3),
        A.trace = 0 → Pᵀ = P →
        (∀ i : Fin 3, ∑ j : Fin 3, dP j j i = dΔp i) →
        let P₀ := P - (P.trace / 3) • (1 : Mat3)
        let F_SP : Vec3 := P *ᵥ u - P.trace • u
        let dF_SP : Vec3 := fun j =>
          (∑ i : Fin 3, (dP j j i * u i + P j i * A i j)) - (dΔp j * u j + P.trace * A j j)
        χ * (PressureHessianVieillefosseAndSelfDecompression.symPart A * P₀).trace =
          (∑ j : Fin 3, (gχ j * F_SP j + χ * dF_SP j)) - vecDot gχ F_SP) ∧
      (∀ (χ_f F_f : Fin 3 → ℝ → ℝ) (x gχ dF : Vec3),
        (∀ j : Fin 3, HasDerivAt (χ_f j) (gχ j) (x j)) →
        (∀ j : Fin 3, HasDerivAt (F_f j) (dF j) (x j)) →
        ∀ j : Fin 3,
          HasDerivAt (fun s => χ_f j s * F_f j s)
            (gχ j * F_f j (x j) + χ_f j (x j) * dF j) (x j))) ∧
    -- (a2) Localized Piola–pressure-Hessian cutoff flux cocycle (repairs Thm 61(2))
    ((∀ (A : ℝ → Mat3) (B : Mat3) (t : ℝ),
        (∀ i j : Fin 3, HasDerivAt (fun τ => A τ i j) (B i j) t) →
        ∀ i j : Fin 3,
          HasDerivAt (fun τ => adjMat3 (A τ) i j) (adjMat3Deriv (A t) B i j) t) ∧
      (∀ (A : Mat3) (dA : Fin 3 → Mat3),
        (∀ j a c : Fin 3, dA j a c = dA c a j) →
        ∀ k : Fin 3, ∑ j : Fin 3, adjMat3Deriv A (dA j) j k = 0) ∧
      (∀ (χ : ℝ) (gχ gradP : Vec3) (A P : Mat3) (dA : Fin 3 → Mat3),
        A.trace = 0 → Pᵀ = P → P.trace = 2 * invQ A →
        (∀ j a c : Fin 3, dA j a c = dA c a j) →
        let S := PressureHessianVieillefosseAndSelfDecompression.symPart A
        let ω := vortVec A
        let P₀ := P - (P.trace / 3) • (1 : Mat3)
        let S2₀ := S * S - ((hsNormSq S / 3) • (1 : Mat3))
        let V_Piola : Vec3 := adjMat3 A *ᵥ gradP
        let dV_Piola : Vec3 := fun j =>
          ∑ k : Fin 3, (adjMat3Deriv A (dA j) j k * gradP k + adjMat3 A j k * P k j)
        (∑ j : Fin 3, dV_Piola j) = (adjMat3 A * P).trace ∧
        χ * (4 * (S2₀ * P₀).trace + quadForm ω P₀ + (8 / 3 : ℝ) * (invQ A) ^ 2) =
          4 * (∑ j : Fin 3, (gχ j * V_Piola j + χ * dV_Piola j)) - 4 * vecDot gχ V_Piola)) ∧
    -- (a3) Localized kinetic energy budget cutoff flux cocycle (repairs GS-3 / GS-5)
    ((∀ (ν χ p : ℝ) (u u_t gradP gχ lapU : Vec3) (A : Mat3) (d2u : Fin 3 → Fin 3 → ℝ),
        A.trace = 0 →
        (∀ i : Fin 3, lapU i = ∑ j : Fin 3, d2u i j) →
        (∀ i : Fin 3, u_t i + (∑ j : Fin 3, A i j * u j) + gradP i = ν * lapU i) →
        let E_den : ℝ := (1 / 2 : ℝ) * vecSqNorm u
        let gradE : Vec3 := fun j => ∑ i : Fin 3, u i * A i j
        let J_E : Vec3 := ν • gradE - (E_den + p) • u
        let dJ_E : Vec3 := fun j =>
          ν * ((∑ i : Fin 3, u i * d2u i j) + ∑ i : Fin 3, (A i j) ^ 2) -
            ((gradE j + gradP j) * u j + (E_den + p) * A j j)
        (∑ j : Fin 3, dJ_E j) = vecDot u u_t + ν * hsNormSq A ∧
        χ * vecDot u u_t + ν * χ * hsNormSq A =
          (∑ j : Fin 3, (gχ j * J_E j + χ * dJ_E j)) +
            vecDot gχ ((E_den + p) • u - ν • gradE)) ∧
      (∀ (χ t : ℝ) (u_f : ℝ → Vec3) (u_t : Vec3),
        (∀ i : Fin 3, HasDerivAt (fun τ => u_f τ i) (u_t i) t) →
        HasDerivAt (fun τ => (1 / 2 : ℝ) * χ * vecSqNorm (u_f τ))
          (χ * vecDot (u_f t) u_t) t)) := by
  refine ⟨⟨?_, ?_⟩, ⟨hasDerivAt_adjMat3, piola_column_div_zero, ?_⟩, ⟨?_, ?_⟩⟩
  · intro χ gχ u dΔp A P dP hAtr hPsym hSchwarz
    dsimp only
    have h46 := global_zero_mean_strain_pressure_hessian_torus.1 u dΔp A P dP hAtr hPsym hSchwarz
    dsimp only at h46
    rw [h46]
    simp only [vecDot, Fin.sum_univ_three]
    ring
  · intro χ_f F_f x gχ dF hχ hF j
    exact (hχ j).mul (hF j)
  · intro χ gχ gradP A P dA hAtr hPsym hPtr hSchwarz
    dsimp only
    have hcol := piola_column_div_zero A dA hSchwarz
    have hdiv : (∑ j : Fin 3,
        ∑ k : Fin 3, (adjMat3Deriv A (dA j) j k * gradP k + adjMat3 A j k * P k j)) =
        (adjMat3 A * P).trace := by
      have h0 := hcol 0
      have h1 := hcol 1
      have h2 := hcol 2
      simp only [Fin.sum_univ_three] at h0 h1 h2
      simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three]
      linear_combination gradP 0 * h0 + gradP 1 * h1 + gradP 2 * h2
    refine ⟨hdiv, ?_⟩
    have h61 := (piola_pressure_hessian_algebraic_identity.{0}.1 A P hAtr hPsym hPtr).2.2.2.1
    rw [← h61, ← hdiv]
    simp only [vecDot, Fin.sum_univ_three]
    ring
  · intro ν χ p u u_t gradP gχ lapU A d2u hAtr hlap hNS
    dsimp only
    have htr : A 0 0 + A 1 1 + A 2 2 = 0 := by rwa [m3_sum_expand] at hAtr
    have h0 := hNS 0; have h1 := hNS 1; have h2 := hNS 2
    have hl0 := hlap 0; have hl1 := hlap 1; have hl2 := hlap 2
    simp only [Fin.sum_univ_three] at h0 h1 h2 hl0 hl1 hl2
    have hdiv :
        (∑ j : Fin 3,
          (ν * ((∑ i : Fin 3, u i * d2u i j) + ∑ i : Fin 3, (A i j) ^ 2) -
            (((∑ i : Fin 3, u i * A i j) + gradP j) * u j +
              ((1 / 2 : ℝ) * vecSqNorm u + p) * A j j))) =
        vecDot u u_t + ν * hsNormSq A := by
      rw [hsNormSq_expand]
      simp only [vecDot, Fin.sum_univ_three]
      linear_combination -(u 0) * h0 - (u 1) * h1 - (u 2) * h2 -
        ν * (u 0) * hl0 - ν * (u 1) * hl1 - ν * (u 2) * hl2 -
        ((1 / 2 : ℝ) * vecSqNorm u + p) * htr
    refine ⟨hdiv, ?_⟩
    rw [show χ * vecDot u u_t + ν * χ * hsNormSq A = χ * (vecDot u u_t + ν * hsNormSq A) by ring,
      ← hdiv]
    simp only [vecDot, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, Fin.sum_univ_three]
    ring
  · intro χ t u_f u_t hdu
    have heq : (fun τ => (1 / 2 : ℝ) * χ * vecSqNorm (u_f τ)) =
        fun τ => ((1 / 2 : ℝ) * χ) * ∑ i : Fin 3, (u_f τ i) ^ 2 := rfl
    rw [heq]
    have hsum : HasDerivAt (fun τ => ∑ i : Fin 3, (u_f τ i) ^ 2)
        (∑ i : Fin 3, ((2 : ℕ) * (u_f t i) ^ 1 * u_t i)) t :=
      HasDerivAt.fun_sum fun i _ => (hdu i).pow 2
    refine (hsum.const_mul ((1 / 2 : ℝ) * χ)).congr_deriv ?_
    simp only [vecDot, Fin.sum_univ_three]
    push_cast; ring

private lemma thm87_part_b :
    -- (b1) Quadratic Serrin harmonic pressure h₂
    (∀ x y z : ℝ,
      HasDerivAt (fun t => serrinH2 t y z) x x ∧
      HasDerivAt (fun t => serrinH2 x t z) y y ∧
      HasDerivAt (fun t => serrinH2 x y t) (-2 * z) z ∧
      HasDerivAt (fun t : ℝ => t) 1 x ∧
      HasDerivAt (fun t : ℝ => t) 1 y ∧
      HasDerivAt (fun t : ℝ => -2 * t) (-2) z ∧
      (1 : ℝ) + 1 + (-2) = 0 ∧
      degStrainMat.trace = 0) ∧
    -- (b2) Curl-potential swirling flow & exact cube-integral surjectivity onto (-∞, +∞)
    ((∀ x y z : ℝ,
        HasDerivAt (fun s => localSwirlPotB x s z 2) (-y) y ∧
        HasDerivAt (fun s => localSwirlPotB x y s 1) (-x) z ∧
        HasDerivAt (fun s => localSwirlPotB x y s 0) y z ∧
        HasDerivAt (fun s => localSwirlPotB s y z 2) (-x) x ∧
        HasDerivAt (fun s => localSwirlPotB s y z 1) (-z) x ∧
        HasDerivAt (fun s => localSwirlPotB x s z 0) z y ∧
        (-y - (-x) = x - y ∧ y - (-x) = x + y ∧ -z - z = -2 * z)) ∧
      (let A_s : Mat3 := Matrix.of ![![1, -1, 0], ![1, 1, 0], ![0, 0, -2]]
       let S_s := PressureHessianVieillefosseAndSelfDecompression.symPart A_s
       let ω_s := vortVec A_s
       let S2₀ := S_s * S_s - ((hsNormSq S_s / 3) • (1 : Mat3))
       A_s.trace = 0 ∧ S_s = degStrainMat ∧ ω_s = ![0, 0, 2] ∧ invQ A_s = -2 ∧
       (∀ a : ℝ,
         let P_a : Mat3 := (-(4 / 3 : ℝ)) • (1 : Mat3) + a • degStrainMat
         let P_a₀ := P_a - (P_a.trace / 3) • (1 : Mat3)
         (∀ x y z : ℝ,
           let p_a := fun x' y' z' => -(2 / 3 : ℝ) * (x' ^ 2 + y' ^ 2 + z' ^ 2) + a * serrinH2 x' y' z'
           HasDerivAt (fun t => p_a t y z) ((-(4 / 3 : ℝ) + a) * x) x ∧
           HasDerivAt (fun t => p_a x t z) ((-(4 / 3 : ℝ) + a) * y) y ∧
           HasDerivAt (fun t => p_a x y t) ((-(4 / 3 : ℝ) - 2 * a) * z) z) ∧
         P_aᵀ = P_a ∧
         P_a.trace = -4 ∧
         P_a.trace = 2 * invQ A_s ∧
         P_a₀ = a • degStrainMat ∧
         (S_s * P_a₀).trace = 6 * a ∧
         4 * (S2₀ * P_a₀).trace + quadForm ω_s P_a₀ = -32 * a ∧
         (∀ R : ℝ, 0 < R →
           (∫ _x in (-R)..R, ∫ _y in (-R)..R, ∫ _z in (-R)..R, (S_s * P_a₀).trace) =
             48 * R ^ 3 * a ∧
           (∫ _x in (-R)..R, ∫ _y in (-R)..R, ∫ _z in (-R)..R,
             (4 * (S2₀ * P_a₀).trace + quadForm ω_s P_a₀)) = -256 * R ^ 3 * a)) ∧
       (∀ R T : ℝ, 0 < R →
         (∃ a₁ : ℝ,
           let P₁ : Mat3 := (-(4 / 3 : ℝ)) • (1 : Mat3) + a₁ • degStrainMat
           let P₁₀ := P₁ - (P₁.trace / 3) • (1 : Mat3)
           (∫ _x in (-R)..R, ∫ _y in (-R)..R, ∫ _z in (-R)..R, (S_s * P₁₀).trace) = T) ∧
         (∃ a₂ : ℝ,
           let P₂ : Mat3 := (-(4 / 3 : ℝ)) • (1 : Mat3) + a₂ • degStrainMat
           let P₂₀ := P₂ - (P₂.trace / 3) • (1 : Mat3)
           (∫ _x in (-R)..R, ∫ _y in (-R)..R, ∫ _z in (-R)..R,
             (4 * (S2₀ * P₂₀).trace + quadForm ω_s P₂₀)) = T)))) ∧
    -- (b3) Quartic Serrin harmonic pressure h₄ & reversal of Thm 50 flattening
    ((∀ x y z : ℝ,
        let h4_x := fun x' y' z' : ℝ => 12 * x' ^ 3 + 12 * x' * y' ^ 2 - 48 * x' * z' ^ 2
        let h4_xx := fun x' y' z' : ℝ => 36 * x' ^ 2 + 12 * y' ^ 2 - 48 * z' ^ 2
        let h4_y := fun x' y' z' : ℝ => 12 * y' ^ 3 + 12 * x' ^ 2 * y' - 48 * y' * z' ^ 2
        let h4_yy := fun x' y' z' : ℝ => 12 * x' ^ 2 + 36 * y' ^ 2 - 48 * z' ^ 2
        let h4_z := fun x' y' z' : ℝ => 32 * z' ^ 3 - 48 * z' * (x' ^ 2 + y' ^ 2)
        let h4_zz := fun x' y' z' : ℝ => 96 * z' ^ 2 - 48 * (x' ^ 2 + y' ^ 2)
        HasDerivAt (fun t => serrinH4 t y z) (h4_x x y z) x ∧
        HasDerivAt (fun t => h4_x t y z) (h4_xx x y z) x ∧
        HasDerivAt (fun t => h4_xx t y z) (72 * x) x ∧
        HasDerivAt (fun t => 72 * t) 72 x ∧
        HasDerivAt (fun t => serrinH4 x t z) (h4_y x y z) y ∧
        HasDerivAt (fun t => h4_y x t z) (h4_yy x y z) y ∧
        HasDerivAt (fun t => h4_yy x t z) (72 * y) y ∧
        HasDerivAt (fun t => 72 * t) 72 y ∧
        HasDerivAt (fun t => serrinH4 x y t) (h4_z x y z) z ∧
        HasDerivAt (fun t => h4_z x y t) (h4_zz x y z) z ∧
        HasDerivAt (fun t => h4_zz x y t) (192 * z) z ∧
        HasDerivAt (fun t => 192 * t) 192 z ∧
        HasDerivAt (fun t => h4_xx x y t) (-96 * z) z ∧
        HasDerivAt (fun t => -96 * t) (-96) z ∧
        h4_xx x y z + h4_yy x y z + h4_zz x y z = 0) ∧
      (2 * (-96 : ℝ) + 192 = 0 ∧ (8 / 3 : ℝ) * 72 + 2 * (-96) = 0) ∧
      (∀ (a c_r d_z P_xxxx P_zzzz P_xxzz R2 h2 c₄ : ℝ),
        0 < a → 0 < R2 → 0 < h2 →
        2 * (P_xxzz - 96 * c₄) + (P_zzzz + 192 * c₄) = 2 * P_xxzz + P_zzzz ∧
        (8 / 3 : ℝ) * (P_xxxx + 72 * c₄) + 2 * (P_xxzz - 96 * c₄) =
          (8 / 3 : ℝ) * P_xxxx + 2 * P_xxzz ∧
        ((8 * a * d_z - (1 / 6 : ℝ) * (P_zzzz + 192 * c₄)) -
          (-4 * a * c_r - (1 / 6 : ℝ) * (P_xxxx + 72 * c₄))) =
          ((8 * a * d_z - (1 / 6 : ℝ) * P_zzzz) - (-4 * a * c_r - (1 / 6 : ℝ) * P_xxxx)) -
            20 * c₄ ∧
        (6 * a - R2 * (P_xxxx + 72 * c₄) / (6 * a) - h2 * (P_zzzz + 192 * c₄) / (12 * a)) =
          (6 * a - R2 * P_xxxx / (6 * a) - h2 * P_zzzz / (12 * a)) -
            (12 * R2 + 16 * h2) * c₄ / a ∧
        (6 * a - R2 * P_xxxx / (6 * a) - h2 * P_zzzz / (12 * a) = a →
          a ^ 2 / (12 * R2 + 16 * h2) < c₄ →
          6 * a - R2 * (P_xxxx + 72 * c₄) / (6 * a) - h2 * (P_zzzz + 192 * c₄) / (12 * a) < 0))) := by
  refine ⟨?_, ⟨?_, ?_⟩, ⟨?_, by norm_num, ?_⟩⟩
  · intro x y z
    refine ⟨?_, ?_, ?_, hasDerivAt_id' x, hasDerivAt_id' y, ?_, by norm_num, ?_⟩
    · have hd := ((((hasDerivAt_pow 2 x).add_const (y ^ 2)).sub_const (2 * z ^ 2)).const_mul
        (1 / 2 : ℝ))
      refine hd.congr_deriv ?_; push_cast; ring
    · have hd := ((((hasDerivAt_pow 2 y).const_add (x ^ 2)).sub_const (2 * z ^ 2)).const_mul
        (1 / 2 : ℝ))
      refine hd.congr_deriv ?_; push_cast; ring
    · have hd := (((hasDerivAt_const z (x ^ 2 + y ^ 2)).sub
        ((hasDerivAt_pow 2 z).const_mul 2)).const_mul (1 / 2 : ℝ))
      refine hd.congr_deriv ?_; push_cast; ring
    · simpa using (hasDerivAt_id' z).const_mul (-2 : ℝ)
    · simp [degStrainMat, Matrix.trace, Matrix.diag, Fin.sum_univ_three]; norm_num
  · intro x y z
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, by ring, by ring, by ring⟩
    · simp only [localSwirlPotB, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
      have hd := (((hasDerivAt_pow 2 y).const_add (x ^ 2)).const_mul (-(1 / 2 : ℝ)))
      refine hd.congr_deriv ?_; push_cast; ring
    · simp only [localSwirlPotB, Matrix.cons_val_one]
      have hd := (hasDerivAt_id' z).const_mul (-x)
      refine hd.congr_deriv ?_; ring
    · simp only [localSwirlPotB, Matrix.cons_val_zero]
      have hd := (hasDerivAt_id' z).const_mul y
      refine hd.congr_deriv ?_; ring
    · simp only [localSwirlPotB, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
      have hd := (((hasDerivAt_pow 2 x).add_const (y ^ 2)).const_mul (-(1 / 2 : ℝ)))
      refine hd.congr_deriv ?_; push_cast; ring
    · simp only [localSwirlPotB, Matrix.cons_val_one]
      have hd := ((hasDerivAt_id' x).neg).mul_const z
      refine hd.congr_deriv ?_; ring
    · simp only [localSwirlPotB, Matrix.cons_val_zero]
      have hd := (hasDerivAt_id' y).mul_const z
      refine hd.congr_deriv ?_; ring
  · dsimp only
    let A_s : Mat3 := Matrix.of ![![1, -1, 0], ![1, 1, 0], ![0, 0, -2]]
    let S_s := PressureHessianVieillefosseAndSelfDecompression.symPart A_s
    let ω_s := vortVec A_s
    let S2₀ := S_s * S_s - ((hsNormSq S_s / 3) • (1 : Mat3))
    have hAtr : A_s.trace = 0 := by
      simp [A_s, Matrix.trace, Matrix.diag, Fin.sum_univ_three]; norm_num
    have hSs : S_s = degStrainMat := by
      apply mat3_ext' <;>
        (simp [S_s, A_s, degStrainMat,
          PressureHessianVieillefosseAndSelfDecompression.symPart]; try norm_num)
    have hωs : ω_s = ![0, 0, 2] := by
      apply vec3_ext' <;> (simp [ω_s, A_s, vortVec]; try norm_num)
    have hQs : invQ A_s = -2 := by
      simp [invQ, A_s, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three]
    have hPa_props : ∀ a : ℝ,
        let P_a : Mat3 := (-(4 / 3 : ℝ)) • (1 : Mat3) + a • degStrainMat
        let P_a₀ := P_a - (P_a.trace / 3) • (1 : Mat3)
        (∀ x y z : ℝ,
          let p_a := fun x' y' z' => -(2 / 3 : ℝ) * (x' ^ 2 + y' ^ 2 + z' ^ 2) + a * serrinH2 x' y' z'
          HasDerivAt (fun t => p_a t y z) ((-(4 / 3 : ℝ) + a) * x) x ∧
          HasDerivAt (fun t => p_a x t z) ((-(4 / 3 : ℝ) + a) * y) y ∧
          HasDerivAt (fun t => p_a x y t) ((-(4 / 3 : ℝ) - 2 * a) * z) z) ∧
        P_aᵀ = P_a ∧ P_a.trace = -4 ∧ P_a.trace = 2 * invQ A_s ∧
        P_a₀ = a • degStrainMat ∧
        (S_s * P_a₀).trace = 6 * a ∧
        4 * (S2₀ * P_a₀).trace + quadForm ω_s P_a₀ = -32 * a ∧
        (∀ R : ℝ, 0 < R →
          (∫ _x in (-R)..R, ∫ _y in (-R)..R, ∫ _z in (-R)..R, (S_s * P_a₀).trace) =
            48 * R ^ 3 * a ∧
          (∫ _x in (-R)..R, ∫ _y in (-R)..R, ∫ _z in (-R)..R,
            (4 * (S2₀ * P_a₀).trace + quadForm ω_s P_a₀)) = -256 * R ^ 3 * a) := by
      intro a
      dsimp only
      let P_a : Mat3 := (-(4 / 3 : ℝ)) • (1 : Mat3) + a • degStrainMat
      have hPsym : P_aᵀ = P_a := by
        apply mat3_ext' <;> simp [P_a, degStrainMat]
      have hPtr : P_a.trace = -4 := by
        simp [P_a, degStrainMat, Matrix.trace, Matrix.diag, Fin.sum_univ_three]; ring
      have hP0 : P_a - (P_a.trace / 3) • (1 : Mat3) = a • degStrainMat := by
        rw [hPtr]
        apply mat3_ext' <;> simp [P_a, degStrainMat] <;> ring
      have htrSP : (S_s * (P_a - (P_a.trace / 3) • (1 : Mat3))).trace = 6 * a := by
        rw [hSs, hP0]
        simp [degStrainMat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three]
        ring
      have hPiola_val :
          4 * (S2₀ * (P_a - (P_a.trace / 3) • (1 : Mat3))).trace +
            quadForm ω_s (P_a - (P_a.trace / 3) • (1 : Mat3)) = -32 * a := by
        have hhs : hsNormSq S_s = 6 := by
          rw [hSs, hsNormSq_expand]; simp [degStrainMat]; norm_num
        dsimp only [S2₀]
        rw [hhs, hSs, hωs, hP0]
        simp [degStrainMat, quadForm, Matrix.trace, Matrix.diag, Matrix.mul_apply,
          Fin.sum_univ_three]
        ring
      refine ⟨?_, hPsym, hPtr, by rw [hPtr, hQs]; norm_num, hP0, htrSP, hPiola_val, ?_⟩
      · intro x y z
        refine ⟨?_, ?_, ?_⟩
        · have h1 := ((((hasDerivAt_pow 2 x).add_const (y ^ 2)).add_const (z ^ 2)).const_mul
            (-(2 / 3 : ℝ)))
          have h2 := ((((hasDerivAt_pow 2 x).add_const (y ^ 2)).sub_const (2 * z ^ 2)).const_mul
            (1 / 2 : ℝ)).const_mul a
          refine (h1.add h2).congr_deriv ?_; push_cast; ring
        · have h1 := ((((hasDerivAt_pow 2 y).const_add (x ^ 2)).add_const (z ^ 2)).const_mul
            (-(2 / 3 : ℝ)))
          have h2 := ((((hasDerivAt_pow 2 y).const_add (x ^ 2)).sub_const (2 * z ^ 2)).const_mul
            (1 / 2 : ℝ)).const_mul a
          refine (h1.add h2).congr_deriv ?_; push_cast; ring
        · have h1 := (((hasDerivAt_pow 2 z).const_add (x ^ 2 + y ^ 2)).const_mul (-(2 / 3 : ℝ)))
          have h2 := (((hasDerivAt_const z (x ^ 2 + y ^ 2)).sub
            ((hasDerivAt_pow 2 z).const_mul 2)).const_mul (1 / 2 : ℝ)).const_mul a
          refine (h1.add h2).congr_deriv ?_; push_cast; ring
      · intro R _hR
        constructor
        · rw [htrSP]
          simp only [intervalIntegral.integral_const, smul_eq_mul]; ring
        · rw [hPiola_val]
          simp only [intervalIntegral.integral_const, smul_eq_mul]; ring
    refine ⟨hAtr, hSs, hωs, hQs, hPa_props, ?_⟩
    intro R T hR
    have hR3 : R ^ 3 ≠ 0 := pow_ne_zero 3 (ne_of_gt hR)
    constructor
    · refine ⟨T / (48 * R ^ 3), ?_⟩
      rw [((hPa_props (T / (48 * R ^ 3))).2.2.2.2.2.2.2 R hR).1]
      field_simp [hR3]
    · refine ⟨-T / (256 * R ^ 3), ?_⟩
      rw [((hPa_props (-T / (256 * R ^ 3))).2.2.2.2.2.2.2 R hR).2]
      field_simp [hR3]
  · intro x y z
    dsimp only
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, by ring⟩
    · have h1 := hasDerivAt_const x (8 * z ^ 4)
      have h2 := ((hasDerivAt_pow 2 x).add_const (y ^ 2)).const_mul (24 * z ^ 2)
      have h3 := (((hasDerivAt_pow 2 x).add_const (y ^ 2)).pow 2).const_mul 3
      refine ((h1.sub h2).add h3).congr_deriv ?_; push_cast; ring
    · have h1 := (hasDerivAt_pow 3 x).const_mul 12
      have h2 := (hasDerivAt_id' x).const_mul 12 |>.mul_const (y ^ 2)
      have h3 := (hasDerivAt_id' x).const_mul 48 |>.mul_const (z ^ 2)
      refine ((h1.add h2).sub h3).congr_deriv ?_; push_cast; ring
    · have h1 := (hasDerivAt_pow 2 x).const_mul 36
      refine ((h1.add_const (12 * y ^ 2)).sub_const (48 * z ^ 2)).congr_deriv ?_; push_cast; ring
    · simpa using (hasDerivAt_id' x).const_mul (72 : ℝ)
    · have h1 := hasDerivAt_const y (8 * z ^ 4)
      have h2 := ((hasDerivAt_pow 2 y).const_add (x ^ 2)).const_mul (24 * z ^ 2)
      have h3 := (((hasDerivAt_pow 2 y).const_add (x ^ 2)).pow 2).const_mul 3
      refine ((h1.sub h2).add h3).congr_deriv ?_; push_cast; ring
    · have h1 := (hasDerivAt_pow 3 y).const_mul 12
      have h2 := (hasDerivAt_id' y).const_mul (12 * x ^ 2)
      have h3 := (hasDerivAt_id' y).const_mul 48 |>.mul_const (z ^ 2)
      refine ((h1.add h2).sub h3).congr_deriv ?_; push_cast; ring
    · have h1 := (hasDerivAt_pow 2 y).const_mul 36
      refine ((h1.const_add (12 * x ^ 2)).sub_const (48 * z ^ 2)).congr_deriv ?_; push_cast; ring
    · simpa using (hasDerivAt_id' y).const_mul (72 : ℝ)
    · have h1 := (hasDerivAt_pow 4 z).const_mul 8
      have h2 := ((hasDerivAt_pow 2 z).const_mul 24).mul_const (x ^ 2 + y ^ 2)
      refine ((h1.sub h2).add_const (3 * (x ^ 2 + y ^ 2) ^ 2)).congr_deriv ?_; push_cast; ring
    · have h1 := (hasDerivAt_pow 3 z).const_mul 32
      have h2 := ((hasDerivAt_id' z).const_mul 48).mul_const (x ^ 2 + y ^ 2)
      refine (h1.sub h2).congr_deriv ?_; push_cast; ring
    · have h1 := (hasDerivAt_pow 2 z).const_mul 96
      refine (h1.sub_const (48 * (x ^ 2 + y ^ 2))).congr_deriv ?_; push_cast; ring
    · simpa using (hasDerivAt_id' z).const_mul (192 : ℝ)
    · have h1 := (hasDerivAt_pow 2 z).const_mul 48
      refine ((hasDerivAt_const z (36 * x ^ 2 + 12 * y ^ 2)).sub h1).congr_deriv ?_
      push_cast; ring
    · simpa using (hasDerivAt_id' z).const_mul (-96 : ℝ)
  · intro a c_r d_z P_xxxx P_zzzz P_xxzz R2 h2 c₄ ha hR2 hh2
    have hane : a ≠ 0 := ne_of_gt ha
    have hden_pos : 0 < 12 * R2 + 16 * h2 := by linarith
    refine ⟨by ring, by ring, by ring, ?_, ?_⟩
    · field_simp [hane]; ring
    · intro hiso hc4
      have hshift :
          6 * a - R2 * (P_xxxx + 72 * c₄) / (6 * a) - h2 * (P_zzzz + 192 * c₄) / (12 * a) =
            (6 * a - R2 * P_xxxx / (6 * a) - h2 * P_zzzz / (12 * a)) -
              (12 * R2 + 16 * h2) * c₄ / a := by
        field_simp [hane]; ring
      rw [hshift, hiso]
      have hmul : a ^ 2 < (12 * R2 + 16 * h2) * c₄ := by
        have := mul_lt_mul_of_pos_left hc4 hden_pos
        rwa [mul_div_cancel₀ _ (ne_of_gt hden_pos)] at this
      have hdiv : a < (12 * R2 + 16 * h2) * c₄ / a := by
        rw [lt_div_iff₀ ha]; nlinarith
      linarith

private lemma thm87_part_c :
    -- (c1) 5D harmonic stream function ψ_{1,harm}(r, z) = c z
    (∀ c r z : ℝ, 0 < r →
      HasDerivAt (fun ρ => harmStream5D c ρ z) 0 r ∧
      HasDerivAt (fun _ρ : ℝ => (0 : ℝ)) 0 r ∧
      HasDerivAt (fun ζ => harmStream5D c r ζ) c z ∧
      HasDerivAt (fun _ζ : ℝ => c) 0 z ∧
      (0 : ℝ) + (3 / r) * 0 + 0 = 0 ∧
      harmStream5D c r 0 = 0) ∧
    -- (c2) Induced axisymmetric & smooth Cartesian velocity (div = 0, curl = 0)
    (∀ c r z : ℝ,
      HasDerivAt (fun ρ => ρ * (-c * ρ)) (-2 * c * r) r ∧
      HasDerivAt (fun ζ => 2 * c * ζ) (2 * c) z ∧
      -2 * c * r + r * (2 * c) = 0 ∧
      (let A_harm : Mat3 := Matrix.diagonal ![-c, -c, 2 * c]
       A_harm.trace = 0 ∧ vortVec A_harm = 0)) ∧
    -- (c3) Annihilation of Thm 79's outflow cone & 256 / (343 √7) floor
    ((∀ (R Z M : ℝ) (u_r_loc : ℝ → ℝ → ℝ),
        0 < R → 0 < Z →
        (∀ r ∈ Set.Ioc (0 : ℝ) R, ∀ z ∈ Set.Icc (0 : ℝ) Z, u_r_loc r z ≤ M * r) →
        ∀ c : ℝ, M < c →
        ∀ r ∈ Set.Ioc (0 : ℝ) R, ∀ z ∈ Set.Icc (0 : ℝ) Z,
          u_r_loc r z - c * r < 0) ∧
      (∀ c : ℝ, 256 / (343 * Real.sqrt 7) ≤ c →
        (∀ s : ℝ, 0 ≤ s →
          flatSheetProfile s - c ≤ 0 ∧ max (flatSheetProfile s - c) 0 = 0) ∧
        -(flatSheetProfile 0 - c) = 1 + c ∧
        0 < 1 + c ∧
        (∀ s : ℝ, 0 ≤ s →
          max (flatSheetProfile s - c) 0 / (-(flatSheetProfile 0 - c)) = 0))) := by
  refine ⟨?_, ?_, ⟨?_, ?_⟩⟩
  · intro c r z _hr
    refine ⟨hasDerivAt_const r (c * z), hasDerivAt_const r (0 : ℝ), ?_, hasDerivAt_const z c,
      by ring, by simp [harmStream5D]⟩
    simpa [harmStream5D] using (hasDerivAt_id' z).const_mul c
  · intro c r z
    refine ⟨?_, ?_, by ring, ?_, ?_⟩
    · have h1 : (fun ρ : ℝ => ρ * (-c * ρ)) = fun ρ => (-c) * ρ ^ 2 := by funext ρ; ring
      rw [h1]
      refine ((hasDerivAt_pow 2 r).const_mul (-c)).congr_deriv ?_; push_cast; ring
    · simpa using (hasDerivAt_id' z).const_mul (2 * c)
    · simp [Matrix.trace, Matrix.diag, Fin.sum_univ_three]; ring
    · apply vec3_ext' <;> simp [vortVec]
  · intro R Z M u_r_loc _hR _hZ hle c hc r hr z hz
    have h1 := hle r hr z hz
    have h2 : M * r < c * r := mul_lt_mul_of_pos_right hc hr.1
    linarith
  · intro c hc
    have h79 := five_d_biotsavart_outflow_cone_dominance_and_flat_sheet_floor.2.2.2
    have h0 : flatSheetProfile 0 = -1 := h79.2.2.1
    have hfloor_pos : 0 < 256 / (343 * Real.sqrt 7) := by positivity
    have h1c : 0 < 1 + c := by linarith
    have hle : ∀ s : ℝ, 0 ≤ s → flatSheetProfile s - c ≤ 0 := fun s hs => by
      have hmax := (h79.2.2.2.2.1 s hs).2
      linarith
    refine ⟨fun s hs => ⟨hle s hs, max_eq_right (hle s hs)⟩, by rw [h0]; ring, h1c, ?_⟩
    intro s hs
    rw [max_eq_right (hle s hs), zero_div]

private lemma solid_ball_harmonic_cs {X : Type*} [MeasurableSpace X]
    (μ : Measure X) (B : Set X) (h : X → ℝ) (h0 R : ℝ)
    (hR : 0 < R) (hVol : μ.real B = (4 / 3 : ℝ) * Real.pi * R ^ 3)
    (hInt1 : IntegrableOn h B μ) (hInt2 : IntegrableOn (fun x => (h x) ^ 2) B μ)
    (hh0 : h0 = (μ.real B)⁻¹ * ∫ x in B, h x ∂μ) :
    h0 ^ 2 ≤ (3 / (4 * Real.pi * R ^ 3)) * ∫ x in B, (h x) ^ 2 ∂μ ∧
    |h0| ≤ Real.sqrt (3 / (4 * Real.pi)) * R ^ (-(3 / 2 : ℝ)) *
      Real.sqrt (∫ x in B, (h x) ^ 2 ∂μ) := by
  have hpine : Real.pi ≠ 0 := Real.pi_ne_zero
  have hVpos : 0 < μ.real B := by rw [hVol]; positivity
  have hBne : μ B ≠ ⊤ := by
    intro htop
    rw [Measure.real, htop, ENNReal.toReal_top] at hVpos
    linarith
  have hInt_const : IntegrableOn (fun _ : X => h0 ^ 2) B μ := integrableOn_const hBne
  have hInt_mid : IntegrableOn (fun x => 2 * h0 * h x) B μ := hInt1.const_mul (2 * h0)
  have hInt_sub : IntegrableOn (fun x => (h x) ^ 2 - 2 * h0 * h x) B μ := hInt2.sub hInt_mid
  have hnonneg : 0 ≤ ∫ x in B, (h x - h0) ^ 2 ∂μ :=
    MeasureTheory.integral_nonneg fun x => sq_nonneg (h x - h0)
  have hexpand : (fun x => (h x - h0) ^ 2) = fun x => (h x) ^ 2 - 2 * h0 * h x + h0 ^ 2 := by
    funext x; ring
  rw [hexpand] at hnonneg
  have hsplit :
      (∫ x in B, ((h x) ^ 2 - 2 * h0 * h x + h0 ^ 2) ∂μ) =
        (∫ x in B, (h x) ^ 2 ∂μ) - 2 * h0 * (∫ x in B, h x ∂μ) + μ.real B * h0 ^ 2 := by
    rw [MeasureTheory.integral_add hInt_sub hInt_const,
      MeasureTheory.integral_sub hInt2 hInt_mid,
      MeasureTheory.integral_const_mul,
      MeasureTheory.setIntegral_const, smul_eq_mul]
  rw [hsplit] at hnonneg
  have hInt_h_eq : ∫ x in B, h x ∂μ = μ.real B * h0 := by
    rw [hh0, ← mul_assoc, mul_inv_cancel₀ (ne_of_gt hVpos), one_mul]
  rw [hInt_h_eq] at hnonneg
  have hmain : μ.real B * h0 ^ 2 ≤ ∫ x in B, (h x) ^ 2 ∂μ := by linarith
  have hbound : h0 ^ 2 ≤ (3 / (4 * Real.pi * R ^ 3)) * ∫ x in B, (h x) ^ 2 ∂μ := by
    have h1 : h0 ^ 2 ≤ (μ.real B)⁻¹ * ∫ x in B, (h x) ^ 2 ∂μ := by
      have := mul_le_mul_of_nonneg_left hmain (inv_nonneg.mpr (le_of_lt hVpos))
      rwa [← mul_assoc, inv_mul_cancel₀ (ne_of_gt hVpos), one_mul] at this
    have hinv : (μ.real B)⁻¹ = 3 / (4 * Real.pi * R ^ 3) := by
      rw [hVol]; field_simp [hpine, ne_of_gt hR]
    rwa [hinv] at h1
  refine ⟨hbound, ?_⟩
  have habs : |h0| ≤ Real.sqrt ((3 / (4 * Real.pi * R ^ 3)) * ∫ x in B, (h x) ^ 2 ∂μ) := by
    rw [← Real.sqrt_sq_eq_abs]
    exact Real.sqrt_le_sqrt hbound
  have hfac : 3 / (4 * Real.pi * R ^ 3) =
      (3 / (4 * Real.pi)) * (R ^ (-(3 / 2 : ℝ))) ^ 2 := by
    have hrp : (R ^ (-(3 / 2 : ℝ))) ^ 2 = (R ^ 3)⁻¹ := by
      rw [← Real.rpow_natCast (R ^ (-(3 / 2 : ℝ))) 2, ← Real.rpow_mul (le_of_lt hR)]
      have hexp : (-(3 / 2 : ℝ)) * (2 : ℕ) = -(3 : ℝ) := by norm_num
      rw [hexp, Real.rpow_neg (le_of_lt hR), show (3 : ℝ) = (3 : ℕ) by norm_num,
        Real.rpow_natCast]
    rw [hrp]
    field_simp [hpine, ne_of_gt hR]
  rw [hfac, Real.sqrt_mul (by positivity), Real.sqrt_mul (by positivity),
    Real.sqrt_sq (le_of_lt (Real.rpow_pos_of_pos hR _))] at habs
  exact habs

private lemma thm87_part_d :
    -- (d1) Solid-ball volume & measure-theoretic harmonic mean-value Cauchy–Schwarz bound
    ((∀ R : ℝ, 0 < R → (∫ r in (0 : ℝ)..R, 4 * Real.pi * r ^ 2) = (4 / 3 : ℝ) * Real.pi * R ^ 3) ∧
      (∀ {X : Type*} [MeasurableSpace X] (μ : Measure X) (B : Set X) (h : X → ℝ) (h0 R : ℝ),
        0 < R →
        μ.real B = (4 / 3 : ℝ) * Real.pi * R ^ 3 →
        IntegrableOn h B μ →
        IntegrableOn (fun x => (h x) ^ 2) B μ →
        h0 = (μ.real B)⁻¹ * ∫ x in B, h x ∂μ →
        h0 ^ 2 ≤ (3 / (4 * Real.pi * R ^ 3)) * ∫ x in B, (h x) ^ 2 ∂μ ∧
        |h0| ≤ Real.sqrt (3 / (4 * Real.pi)) * R ^ (-(3 / 2 : ℝ)) *
          Real.sqrt (∫ x in B, (h x) ^ 2 ∂μ)) ∧
      (∀ {X : Type*} [MeasurableSpace X] (μ : Measure X) (B : Set X)
        (u : X → Vec3) (u0 : Vec3) (R : ℝ),
        0 < R →
        μ.real B = (4 / 3 : ℝ) * Real.pi * R ^ 3 →
        (∀ i : Fin 3, IntegrableOn (fun x => u x i) B μ) →
        (∀ i : Fin 3, IntegrableOn (fun x => (u x i) ^ 2) B μ) →
        (∀ i : Fin 3, u0 i = (μ.real B)⁻¹ * ∫ x in B, u x i ∂μ) →
        vecSqNorm u0 ≤ (3 / (4 * Real.pi * R ^ 3)) * ∫ x in B, vecSqNorm (u x) ∂μ)) ∧
    -- (d2) Exact chart-local zero-boundary-flux Green & Biot–Savart kernel integrals
    ((chiStar 0 = 1 ∧ chiStar 1 = 0 ∧ chiStarDeriv 0 = 0 ∧ chiStarDeriv 1 = 0) ∧
      (∀ s : ℝ,
        HasDerivAt chiStar (chiStarDeriv s) s ∧
        HasDerivAt chiStarDeriv (-24 * s + 36 * s ^ 2) s ∧
        localBSKernel s = chiStar s - s * chiStarDeriv s) ∧
      (∀ s ∈ Set.Icc (0 : ℝ) 1, 0 ≤ localBSKernel s) ∧
      (∫ s in (0 : ℝ)..1, 4 * Real.pi * s ^ 2 * (3 * (3 * s - 2) / Real.pi)) = 1 ∧
      (∫ s in (0 : ℝ)..1, 4 * Real.pi * s ^ 2 * (3 * (3 * s - 2) / Real.pi) ^ 2) =
        24 / (5 * Real.pi) ∧
      (∀ R : ℝ, 0 < R →
        (∫ r in (0 : ℝ)..R, 4 * Real.pi * r ^ 2 * localGreenWeight R (r / R)) = 1 ∧
        (∫ r in (0 : ℝ)..R, 4 * Real.pi * r ^ 2 * (localGreenWeight R (r / R)) ^ 2) =
          24 / (5 * Real.pi * R ^ 3)) ∧
      (∫ s in (0 : ℝ)..1, localBSKernel s) = 6 / 5 ∧
      (Real.pi / 4) * (∫ s in (0 : ℝ)..1, localBSKernel s) = 3 * Real.pi / 10) ∧
    -- (d3) Exact chart-local velocity bound & exact 2× doubling law over global Thm 56
    ((∀ R E2_loc M_loc : ℝ, 0 < R → 0 < E2_loc → 0 < M_loc →
        let rhs := (3 * Real.pi / 10) * R * M_loc +
          Real.sqrt (24 / (5 * Real.pi)) * R ^ (-(3 / 2 : ℝ)) * E2_loc
        (15 * Real.pi ^ 2 / 4) * E2_loc ^ 2 * M_loc ^ 3 ≤ rhs ^ 5 ∧
        (15 * Real.pi ^ 2 / 4) ^ (1 / 5 : ℝ) * E2_loc ^ (2 / 5 : ℝ) * M_loc ^ (3 / 5 : ℝ) ≤ rhs) ∧
      (∀ E2_loc M_loc : ℝ, 0 < E2_loc → 0 < M_loc →
        let R_opt := (120 / Real.pi ^ 3) ^ (1 / 5 : ℝ) * (E2_loc / M_loc) ^ (2 / 5 : ℝ)
        0 < R_opt ∧
        (15 * Real.pi ^ 2 / 4) ^ (1 / 5 : ℝ) * E2_loc ^ (2 / 5 : ℝ) * M_loc ^ (3 / 5 : ℝ) =
          (3 * Real.pi / 10) * R_opt * M_loc +
            Real.sqrt (24 / (5 * Real.pi)) * R_opt ^ (-(3 / 2 : ℝ)) * E2_loc) ∧
      (15 * Real.pi ^ 2 / 4) ^ (1 / 5 : ℝ) = 2 * (15 * Real.pi ^ 2 / 128) ^ (1 / 5 : ℝ)) := by
  have hpine : Real.pi ≠ 0 := Real.pi_ne_zero
  have hdoubling :
      (15 * Real.pi ^ 2 / 4) ^ (1 / 5 : ℝ) = 2 * (15 * Real.pi ^ 2 / 128) ^ (1 / 5 : ℝ) := by
    have h1 : (15 * Real.pi ^ 2 / 4 : ℝ) = 2 ^ (5 : ℝ) * (15 * Real.pi ^ 2 / 128) := by
      norm_num; ring
    rw [h1, Real.mul_rpow (by positivity) (by positivity),
      ← Real.rpow_mul (by norm_num : (0 : ℝ) ≤ 2)]
    norm_num
  have hsqrt_double : Real.sqrt (24 / (5 * Real.pi)) = 2 * Real.sqrt (6 / (5 * Real.pi)) := by
    have h1 : (24 / (5 * Real.pi) : ℝ) = 2 ^ 2 * (6 / (5 * Real.pi)) := by ring
    rw [h1, Real.sqrt_mul (by positivity), Real.sqrt_sq (by norm_num)]
  refine ⟨⟨?_, fun μ B h h0 R => solid_ball_harmonic_cs μ B h h0 R, ?_⟩,
    ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, hdoubling⟩⟩
  · intro R _hR
    let F : ℝ → ℝ := fun r => (4 / 3 : ℝ) * Real.pi * r ^ 3
    have hF : ∀ r ∈ Set.uIcc (0 : ℝ) R, HasDerivAt F (4 * Real.pi * r ^ 2) r := by
      intro r _
      refine ((hasDerivAt_pow 3 r).const_mul ((4 / 3 : ℝ) * Real.pi)).congr_deriv ?_
      push_cast; ring
    have hint : IntervalIntegrable (fun r : ℝ => 4 * Real.pi * r ^ 2) volume 0 R :=
      (by fun_prop : Continuous fun r : ℝ => 4 * Real.pi * r ^ 2).intervalIntegrable 0 R
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hF hint]
    dsimp only [F]; ring
  · intro X _ μ B u u0 R hR hVol hInt1 hInt2 hu0
    have h0 := (solid_ball_harmonic_cs μ B (fun x => u x 0) (u0 0) R hR hVol (hInt1 0) (hInt2 0) (hu0 0)).1
    have h1 := (solid_ball_harmonic_cs μ B (fun x => u x 1) (u0 1) R hR hVol (hInt1 1) (hInt2 1) (hu0 1)).1
    have h2 := (solid_ball_harmonic_cs μ B (fun x => u x 2) (u0 2) R hR hVol (hInt1 2) (hInt2 2) (hu0 2)).1
    have hsum :
        (∫ x in B, vecSqNorm (u x) ∂μ) =
          (∫ x in B, (u x 0) ^ 2 ∂μ) + (∫ x in B, (u x 1) ^ 2 ∂μ) +
            (∫ x in B, (u x 2) ^ 2 ∂μ) := by
      have heq : (fun x => vecSqNorm (u x)) =
          fun x => (u x 0) ^ 2 + (u x 1) ^ 2 + (u x 2) ^ 2 := by
        funext x; simp only [vecSqNorm, Fin.sum_univ_three]
      have h01 : IntegrableOn (fun x => (u x 0) ^ 2 + (u x 1) ^ 2) B μ := (hInt2 0).add (hInt2 1)
      rw [heq, MeasureTheory.integral_add h01 (hInt2 2),
        MeasureTheory.integral_add (hInt2 0) (hInt2 1)]
    rw [hsum]
    simp only [vecSqNorm, Fin.sum_univ_three]
    linarith
  · exact ⟨by norm_num [chiStar], by norm_num [chiStar],
      by norm_num [chiStarDeriv], by norm_num [chiStarDeriv]⟩
  · intro s
    refine ⟨biot_savart_radial_cutoff_constants_and_hatch2_closure.1.2.2.2.1 s, ?_, ?_⟩
    · have h1 := (hasDerivAt_pow 2 s).const_mul (-12 : ℝ)
      have h2 := (hasDerivAt_pow 3 s).const_mul (12 : ℝ)
      refine (h1.add h2).congr_deriv ?_; push_cast; ring
    · simp only [localBSKernel, chiStar, chiStarDeriv]; ring
  · intro s hs
    have hfac : localBSKernel s = (1 - s) * (1 + s + s ^ 2 + 9 * s ^ 3) := by
      simp only [localBSKernel]; ring
    rw [hfac]
    have h1s : 0 ≤ 1 - s := by linarith [hs.2]
    have h2s : 0 ≤ 1 + s + s ^ 2 + 9 * s ^ 3 := by
      have := hs.1
      positivity
    exact mul_nonneg h1s h2s
  · let F : ℝ → ℝ := fun s => 9 * s ^ 4 - 8 * s ^ 3
    have hF : ∀ s ∈ Set.uIcc (0 : ℝ) 1,
        HasDerivAt F (4 * Real.pi * s ^ 2 * (3 * (3 * s - 2) / Real.pi)) s := by
      intro s _
      refine (((hasDerivAt_pow 4 s).const_mul 9).sub ((hasDerivAt_pow 3 s).const_mul 8)).congr_deriv ?_
      push_cast; field_simp [hpine]; ring
    have hint : IntervalIntegrable
        (fun s : ℝ => 4 * Real.pi * s ^ 2 * (3 * (3 * s - 2) / Real.pi)) volume 0 1 :=
      (by fun_prop : Continuous fun s : ℝ =>
        4 * Real.pi * s ^ 2 * (3 * (3 * s - 2) / Real.pi)).intervalIntegrable 0 1
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hF hint]
    dsimp only [F]; norm_num
  · let F : ℝ → ℝ := fun s => (36 / Real.pi) * ((9 / 5 : ℝ) * s ^ 5 - 3 * s ^ 4 + (4 / 3 : ℝ) * s ^ 3)
    have hF : ∀ s ∈ Set.uIcc (0 : ℝ) 1,
        HasDerivAt F (4 * Real.pi * s ^ 2 * (3 * (3 * s - 2) / Real.pi) ^ 2) s := by
      intro s _
      have h1 := (hasDerivAt_pow 5 s).const_mul (9 / 5 : ℝ)
      have h2 := (hasDerivAt_pow 4 s).const_mul (3 : ℝ)
      have h3 := (hasDerivAt_pow 3 s).const_mul (4 / 3 : ℝ)
      refine (((h1.sub h2).add h3).const_mul (36 / Real.pi)).congr_deriv ?_
      push_cast; field_simp [hpine]; ring
    have hint : IntervalIntegrable
        (fun s : ℝ => 4 * Real.pi * s ^ 2 * (3 * (3 * s - 2) / Real.pi) ^ 2) volume 0 1 :=
      (by fun_prop : Continuous fun s : ℝ =>
        4 * Real.pi * s ^ 2 * (3 * (3 * s - 2) / Real.pi) ^ 2).intervalIntegrable 0 1
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hF hint]
    dsimp only [F]; field_simp [hpine]; ring
  · intro R hR
    have hRne : R ≠ 0 := ne_of_gt hR
    constructor
    · let F : ℝ → ℝ := fun r => 9 * r ^ 4 / R ^ 4 - 8 * r ^ 3 / R ^ 3
      have hF : ∀ r ∈ Set.uIcc (0 : ℝ) R,
          HasDerivAt F (4 * Real.pi * r ^ 2 * localGreenWeight R (r / R)) r := by
        intro r _
        have h1 := ((hasDerivAt_pow 4 r).const_mul 9).div_const (R ^ 4)
        have h2 := ((hasDerivAt_pow 3 r).const_mul 8).div_const (R ^ 3)
        refine (h1.sub h2).congr_deriv ?_
        unfold localGreenWeight; push_cast; field_simp [hpine, hRne]; ring
      have hint : IntervalIntegrable
          (fun r : ℝ => 4 * Real.pi * r ^ 2 * localGreenWeight R (r / R)) volume 0 R := by
        unfold localGreenWeight
        exact (by fun_prop : Continuous fun r : ℝ =>
          4 * Real.pi * r ^ 2 * (3 * (3 * (r / R) - 2) / (Real.pi * R ^ 3))).intervalIntegrable 0 R
      rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hF hint]
      dsimp only [F]; field_simp [hRne]; ring
    · let F : ℝ → ℝ := fun r =>
        (36 / (Real.pi * R ^ 3)) *
          ((9 / 5 : ℝ) * r ^ 5 / R ^ 5 - 3 * r ^ 4 / R ^ 4 + (4 / 3 : ℝ) * r ^ 3 / R ^ 3)
      have hF : ∀ r ∈ Set.uIcc (0 : ℝ) R,
          HasDerivAt F (4 * Real.pi * r ^ 2 * (localGreenWeight R (r / R)) ^ 2) r := by
        intro r _
        have h1 := ((hasDerivAt_pow 5 r).const_mul (9 / 5 : ℝ)).div_const (R ^ 5)
        have h2 := ((hasDerivAt_pow 4 r).const_mul 3).div_const (R ^ 4)
        have h3 := ((hasDerivAt_pow 3 r).const_mul (4 / 3 : ℝ)).div_const (R ^ 3)
        refine (((h1.sub h2).add h3).const_mul (36 / (Real.pi * R ^ 3))).congr_deriv ?_
        unfold localGreenWeight; push_cast; field_simp [hpine, hRne]; ring
      have hint : IntervalIntegrable
          (fun r : ℝ => 4 * Real.pi * r ^ 2 * (localGreenWeight R (r / R)) ^ 2) volume 0 R := by
        unfold localGreenWeight
        exact (by fun_prop : Continuous fun r : ℝ =>
          4 * Real.pi * r ^ 2 * (3 * (3 * (r / R) - 2) / (Real.pi * R ^ 3)) ^ 2).intervalIntegrable 0 R
      rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hF hint]
      dsimp only [F]; field_simp [hpine, hRne]; ring
  · let F : ℝ → ℝ := fun s => s + 2 * s ^ 4 - (9 / 5 : ℝ) * s ^ 5
    have hF : ∀ s ∈ Set.uIcc (0 : ℝ) 1, HasDerivAt F (localBSKernel s) s := by
      intro s _
      refine (((hasDerivAt_id' s).add ((hasDerivAt_pow 4 s).const_mul 2)).sub
        ((hasDerivAt_pow 5 s).const_mul (9 / 5 : ℝ))).congr_deriv ?_
      unfold localBSKernel; push_cast; ring
    have hint : IntervalIntegrable localBSKernel volume 0 1 := by
      unfold localBSKernel
      exact (by fun_prop : Continuous fun s : ℝ => 1 + 8 * s ^ 3 - 9 * s ^ 4).intervalIntegrable 0 1
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hF hint]
    dsimp only [F]; norm_num
  · let F : ℝ → ℝ := fun s => s + 2 * s ^ 4 - (9 / 5 : ℝ) * s ^ 5
    have hF : ∀ s ∈ Set.uIcc (0 : ℝ) 1, HasDerivAt F (localBSKernel s) s := by
      intro s _
      refine (((hasDerivAt_id' s).add ((hasDerivAt_pow 4 s).const_mul 2)).sub
        ((hasDerivAt_pow 5 s).const_mul (9 / 5 : ℝ))).congr_deriv ?_
      unfold localBSKernel; push_cast; ring
    have hint : IntervalIntegrable localBSKernel volume 0 1 := by
      unfold localBSKernel
      exact (by fun_prop : Continuous fun s : ℝ => 1 + 8 * s ^ 3 - 9 * s ^ 4).intervalIntegrable 0 1
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hF hint]
    dsimp only [F]; ring
  · intro R E2 M hR hE2 hM
    dsimp only
    have h56 := biot_savart_radial_cutoff_constants_and_hatch2_closure.2.2.1.1 R E2 M hR hE2 hM
    dsimp only at h56
    have hrhs_eq :
        (3 * Real.pi / 10) * R * M + Real.sqrt (24 / (5 * Real.pi)) * R ^ (-(3 / 2 : ℝ)) * E2 =
          2 * ((3 * Real.pi / 20) * R * M +
            Real.sqrt (6 / (5 * Real.pi)) * R ^ (-(3 / 2 : ℝ)) * E2) := by
      rw [hsqrt_double]; ring
    rw [hrhs_eq]
    constructor
    · have hpow : (2 * ((3 * Real.pi / 20) * R * M +
          Real.sqrt (6 / (5 * Real.pi)) * R ^ (-(3 / 2 : ℝ)) * E2)) ^ 5 =
          32 * ((3 * Real.pi / 20) * R * M +
            Real.sqrt (6 / (5 * Real.pi)) * R ^ (-(3 / 2 : ℝ)) * E2) ^ 5 := by ring
      rw [hpow]
      linarith [h56.1]
    · rw [hdoubling]
      nlinarith [h56.2]
  · intro E2 M hE2 hM
    dsimp only
    have h56 := biot_savart_radial_cutoff_constants_and_hatch2_closure.2.2.1.2.1 E2 M hE2 hM
    dsimp only at h56
    refine ⟨h56.1, ?_⟩
    rw [hdoubling, hsqrt_double]
    linear_combination 2 * h56.2

/-- **Theorem 87 (`local_chart_flux_cocycles_serrin_harmonic_indefiniteness_and_local_biotsavart`):**
Repairs GS-4 and GS-5 regressions across Theorems 46, 47–53, 55, 56, 60–61, 70, 79, and 80(b):
- **(a)** Exact pointwise localized cutoff flux cocycles (`HasDerivAt` + algebra) for
  `χ tr(S Π°)` (Thm 46), Piola–pressure-Hessian with Schwarz-symmetry column-divergence
  annihilation `∑_j ∂_j (adj A)_{jk} = 0` (Thm 61), and local kinetic energy budget;
- **(b)** Exact Serrin harmonic pressure indefiniteness on any finite cube `[-R, R]³`: quadratic
  `h₂` with curl-potential swirling flow achieving every target `T ∈ ℝ` for both `∭ tr(S Π°)`
  and `∭ (4 tr((S²)° Π°) + ωᵀ Π° ω)`, and quartic `h₄` preserving biharmonic compatibility while
  reversing `d_z' - c_r'` (`-20 c₄`) and Thm 50's flattening rate;
- **(c)** Exact 5D harmonic stream function `ψ_{1,harm}(r, z) = c z` (`Δ₅ ψ₁ = 0`, `ψ₁(r, 0) = 0`)
  annihilating Thm 79's outflow cone and `256/(343√7)` floor;
- **(d)** Measure-theoretic solid-ball harmonic Cauchy–Schwarz mean-value bound, exact chart-local
  zero-boundary-flux Biot–Savart / Green kernel integrals, and exact `2×` chart-local velocity
  bound `(15 π² / 4)^(1/5)` eliminating global `E₀` and `u(∞) = 0`. -/
theorem local_chart_flux_cocycles_serrin_harmonic_indefiniteness_and_local_biotsavart :
    -- Part 87(a): Exact pointwise localized cutoff flux cocycles
    (((∀ (χ : ℝ) (gχ u dΔp : Vec3) (A P : Mat3) (dP : Fin 3 → Mat3),
          A.trace = 0 → Pᵀ = P →
          (∀ i : Fin 3, ∑ j : Fin 3, dP j j i = dΔp i) →
          let P₀ := P - (P.trace / 3) • (1 : Mat3)
          let F_SP : Vec3 := P *ᵥ u - P.trace • u
          let dF_SP : Vec3 := fun j =>
            (∑ i : Fin 3, (dP j j i * u i + P j i * A i j)) - (dΔp j * u j + P.trace * A j j)
          χ * (PressureHessianVieillefosseAndSelfDecompression.symPart A * P₀).trace =
            (∑ j : Fin 3, (gχ j * F_SP j + χ * dF_SP j)) - vecDot gχ F_SP) ∧
        (∀ (χ_f F_f : Fin 3 → ℝ → ℝ) (x gχ dF : Vec3),
          (∀ j : Fin 3, HasDerivAt (χ_f j) (gχ j) (x j)) →
          (∀ j : Fin 3, HasDerivAt (F_f j) (dF j) (x j)) →
          ∀ j : Fin 3,
            HasDerivAt (fun s => χ_f j s * F_f j s)
              (gχ j * F_f j (x j) + χ_f j (x j) * dF j) (x j))) ∧
      ((∀ (A : ℝ → Mat3) (B : Mat3) (t : ℝ),
          (∀ i j : Fin 3, HasDerivAt (fun τ => A τ i j) (B i j) t) →
          ∀ i j : Fin 3,
            HasDerivAt (fun τ => adjMat3 (A τ) i j) (adjMat3Deriv (A t) B i j) t) ∧
        (∀ (A : Mat3) (dA : Fin 3 → Mat3),
          (∀ j a c : Fin 3, dA j a c = dA c a j) →
          ∀ k : Fin 3, ∑ j : Fin 3, adjMat3Deriv A (dA j) j k = 0) ∧
        (∀ (χ : ℝ) (gχ gradP : Vec3) (A P : Mat3) (dA : Fin 3 → Mat3),
          A.trace = 0 → Pᵀ = P → P.trace = 2 * invQ A →
          (∀ j a c : Fin 3, dA j a c = dA c a j) →
          let S := PressureHessianVieillefosseAndSelfDecompression.symPart A
          let ω := vortVec A
          let P₀ := P - (P.trace / 3) • (1 : Mat3)
          let S2₀ := S * S - ((hsNormSq S / 3) • (1 : Mat3))
          let V_Piola : Vec3 := adjMat3 A *ᵥ gradP
          let dV_Piola : Vec3 := fun j =>
            ∑ k : Fin 3, (adjMat3Deriv A (dA j) j k * gradP k + adjMat3 A j k * P k j)
          (∑ j : Fin 3, dV_Piola j) = (adjMat3 A * P).trace ∧
          χ * (4 * (S2₀ * P₀).trace + quadForm ω P₀ + (8 / 3 : ℝ) * (invQ A) ^ 2) =
            4 * (∑ j : Fin 3, (gχ j * V_Piola j + χ * dV_Piola j)) - 4 * vecDot gχ V_Piola)) ∧
      ((∀ (ν χ p : ℝ) (u u_t gradP gχ lapU : Vec3) (A : Mat3) (d2u : Fin 3 → Fin 3 → ℝ),
          A.trace = 0 →
          (∀ i : Fin 3, lapU i = ∑ j : Fin 3, d2u i j) →
          (∀ i : Fin 3, u_t i + (∑ j : Fin 3, A i j * u j) + gradP i = ν * lapU i) →
          let E_den : ℝ := (1 / 2 : ℝ) * vecSqNorm u
          let gradE : Vec3 := fun j => ∑ i : Fin 3, u i * A i j
          let J_E : Vec3 := ν • gradE - (E_den + p) • u
          let dJ_E : Vec3 := fun j =>
            ν * ((∑ i : Fin 3, u i * d2u i j) + ∑ i : Fin 3, (A i j) ^ 2) -
              ((gradE j + gradP j) * u j + (E_den + p) * A j j)
          (∑ j : Fin 3, dJ_E j) = vecDot u u_t + ν * hsNormSq A ∧
          χ * vecDot u u_t + ν * χ * hsNormSq A =
            (∑ j : Fin 3, (gχ j * J_E j + χ * dJ_E j)) +
              vecDot gχ ((E_den + p) • u - ν • gradE)) ∧
        (∀ (χ t : ℝ) (u_f : ℝ → Vec3) (u_t : Vec3),
          (∀ i : Fin 3, HasDerivAt (fun τ => u_f τ i) (u_t i) t) →
          HasDerivAt (fun τ => (1 / 2 : ℝ) * χ * vecSqNorm (u_f τ))
            (χ * vecDot (u_f t) u_t) t))) ∧
    -- Part 87(b): Exact Serrin harmonic pressure indefiniteness (h₂ & h₄) on any finite cube
    ((∀ x y z : ℝ,
        HasDerivAt (fun t => serrinH2 t y z) x x ∧
        HasDerivAt (fun t => serrinH2 x t z) y y ∧
        HasDerivAt (fun t => serrinH2 x y t) (-2 * z) z ∧
        HasDerivAt (fun t : ℝ => t) 1 x ∧
        HasDerivAt (fun t : ℝ => t) 1 y ∧
        HasDerivAt (fun t : ℝ => -2 * t) (-2) z ∧
        (1 : ℝ) + 1 + (-2) = 0 ∧
        degStrainMat.trace = 0) ∧
      ((∀ x y z : ℝ,
          HasDerivAt (fun s => localSwirlPotB x s z 2) (-y) y ∧
          HasDerivAt (fun s => localSwirlPotB x y s 1) (-x) z ∧
          HasDerivAt (fun s => localSwirlPotB x y s 0) y z ∧
          HasDerivAt (fun s => localSwirlPotB s y z 2) (-x) x ∧
          HasDerivAt (fun s => localSwirlPotB s y z 1) (-z) x ∧
          HasDerivAt (fun s => localSwirlPotB x s z 0) z y ∧
          (-y - (-x) = x - y ∧ y - (-x) = x + y ∧ -z - z = -2 * z)) ∧
        (let A_s : Mat3 := Matrix.of ![![1, -1, 0], ![1, 1, 0], ![0, 0, -2]]
         let S_s := PressureHessianVieillefosseAndSelfDecompression.symPart A_s
         let ω_s := vortVec A_s
         let S2₀ := S_s * S_s - ((hsNormSq S_s / 3) • (1 : Mat3))
         A_s.trace = 0 ∧ S_s = degStrainMat ∧ ω_s = ![0, 0, 2] ∧ invQ A_s = -2 ∧
         (∀ a : ℝ,
           let P_a : Mat3 := (-(4 / 3 : ℝ)) • (1 : Mat3) + a • degStrainMat
           let P_a₀ := P_a - (P_a.trace / 3) • (1 : Mat3)
           (∀ x y z : ℝ,
             let p_a := fun x' y' z' => -(2 / 3 : ℝ) * (x' ^ 2 + y' ^ 2 + z' ^ 2) + a * serrinH2 x' y' z'
             HasDerivAt (fun t => p_a t y z) ((-(4 / 3 : ℝ) + a) * x) x ∧
             HasDerivAt (fun t => p_a x t z) ((-(4 / 3 : ℝ) + a) * y) y ∧
             HasDerivAt (fun t => p_a x y t) ((-(4 / 3 : ℝ) - 2 * a) * z) z) ∧
           P_aᵀ = P_a ∧ P_a.trace = -4 ∧ P_a.trace = 2 * invQ A_s ∧
           P_a₀ = a • degStrainMat ∧
           (S_s * P_a₀).trace = 6 * a ∧
           4 * (S2₀ * P_a₀).trace + quadForm ω_s P_a₀ = -32 * a ∧
           (∀ R : ℝ, 0 < R →
             (∫ _x in (-R)..R, ∫ _y in (-R)..R, ∫ _z in (-R)..R, (S_s * P_a₀).trace) =
               48 * R ^ 3 * a ∧
             (∫ _x in (-R)..R, ∫ _y in (-R)..R, ∫ _z in (-R)..R,
               (4 * (S2₀ * P_a₀).trace + quadForm ω_s P_a₀)) = -256 * R ^ 3 * a)) ∧
         (∀ R T : ℝ, 0 < R →
           (∃ a₁ : ℝ,
             let P₁ : Mat3 := (-(4 / 3 : ℝ)) • (1 : Mat3) + a₁ • degStrainMat
             let P₁₀ := P₁ - (P₁.trace / 3) • (1 : Mat3)
             (∫ _x in (-R)..R, ∫ _y in (-R)..R, ∫ _z in (-R)..R, (S_s * P₁₀).trace) = T) ∧
           (∃ a₂ : ℝ,
             let P₂ : Mat3 := (-(4 / 3 : ℝ)) • (1 : Mat3) + a₂ • degStrainMat
             let P₂₀ := P₂ - (P₂.trace / 3) • (1 : Mat3)
             (∫ _x in (-R)..R, ∫ _y in (-R)..R, ∫ _z in (-R)..R,
               (4 * (S2₀ * P₂₀).trace + quadForm ω_s P₂₀)) = T)))) ∧
      ((∀ x y z : ℝ,
          let h4_x := fun x' y' z' : ℝ => 12 * x' ^ 3 + 12 * x' * y' ^ 2 - 48 * x' * z' ^ 2
          let h4_xx := fun x' y' z' : ℝ => 36 * x' ^ 2 + 12 * y' ^ 2 - 48 * z' ^ 2
          let h4_y := fun x' y' z' : ℝ => 12 * y' ^ 3 + 12 * x' ^ 2 * y' - 48 * y' * z' ^ 2
          let h4_yy := fun x' y' z' : ℝ => 12 * x' ^ 2 + 36 * y' ^ 2 - 48 * z' ^ 2
          let h4_z := fun x' y' z' : ℝ => 32 * z' ^ 3 - 48 * z' * (x' ^ 2 + y' ^ 2)
          let h4_zz := fun x' y' z' : ℝ => 96 * z' ^ 2 - 48 * (x' ^ 2 + y' ^ 2)
          HasDerivAt (fun t => serrinH4 t y z) (h4_x x y z) x ∧
          HasDerivAt (fun t => h4_x t y z) (h4_xx x y z) x ∧
          HasDerivAt (fun t => h4_xx t y z) (72 * x) x ∧
          HasDerivAt (fun t => 72 * t) 72 x ∧
          HasDerivAt (fun t => serrinH4 x t z) (h4_y x y z) y ∧
          HasDerivAt (fun t => h4_y x t z) (h4_yy x y z) y ∧
          HasDerivAt (fun t => h4_yy x t z) (72 * y) y ∧
          HasDerivAt (fun t => 72 * t) 72 y ∧
          HasDerivAt (fun t => serrinH4 x y t) (h4_z x y z) z ∧
          HasDerivAt (fun t => h4_z x y t) (h4_zz x y z) z ∧
          HasDerivAt (fun t => h4_zz x y t) (192 * z) z ∧
          HasDerivAt (fun t => 192 * t) 192 z ∧
          HasDerivAt (fun t => h4_xx x y t) (-96 * z) z ∧
          HasDerivAt (fun t => -96 * t) (-96) z ∧
          h4_xx x y z + h4_yy x y z + h4_zz x y z = 0) ∧
        (2 * (-96 : ℝ) + 192 = 0 ∧ (8 / 3 : ℝ) * 72 + 2 * (-96) = 0) ∧
        (∀ (a c_r d_z P_xxxx P_zzzz P_xxzz R2 h2 c₄ : ℝ),
          0 < a → 0 < R2 → 0 < h2 →
          2 * (P_xxzz - 96 * c₄) + (P_zzzz + 192 * c₄) = 2 * P_xxzz + P_zzzz ∧
          (8 / 3 : ℝ) * (P_xxxx + 72 * c₄) + 2 * (P_xxzz - 96 * c₄) =
            (8 / 3 : ℝ) * P_xxxx + 2 * P_xxzz ∧
          ((8 * a * d_z - (1 / 6 : ℝ) * (P_zzzz + 192 * c₄)) -
            (-4 * a * c_r - (1 / 6 : ℝ) * (P_xxxx + 72 * c₄))) =
            ((8 * a * d_z - (1 / 6 : ℝ) * P_zzzz) - (-4 * a * c_r - (1 / 6 : ℝ) * P_xxxx)) -
              20 * c₄ ∧
          (6 * a - R2 * (P_xxxx + 72 * c₄) / (6 * a) - h2 * (P_zzzz + 192 * c₄) / (12 * a)) =
            (6 * a - R2 * P_xxxx / (6 * a) - h2 * P_zzzz / (12 * a)) -
              (12 * R2 + 16 * h2) * c₄ / a ∧
          (6 * a - R2 * P_xxxx / (6 * a) - h2 * P_zzzz / (12 * a) = a →
            a ^ 2 / (12 * R2 + 16 * h2) < c₄ →
            6 * a - R2 * (P_xxxx + 72 * c₄) / (6 * a) - h2 * (P_zzzz + 192 * c₄) / (12 * a) < 0)))) ∧
    -- Part 87(c): Exact 5D harmonic stream-function inflow obstruction (repairs Thm 79)
    ((∀ c r z : ℝ, 0 < r →
        HasDerivAt (fun ρ => harmStream5D c ρ z) 0 r ∧
        HasDerivAt (fun _ρ : ℝ => (0 : ℝ)) 0 r ∧
        HasDerivAt (fun ζ => harmStream5D c r ζ) c z ∧
        HasDerivAt (fun _ζ : ℝ => c) 0 z ∧
        (0 : ℝ) + (3 / r) * 0 + 0 = 0 ∧
        harmStream5D c r 0 = 0) ∧
      (∀ c r z : ℝ,
        HasDerivAt (fun ρ => ρ * (-c * ρ)) (-2 * c * r) r ∧
        HasDerivAt (fun ζ => 2 * c * ζ) (2 * c) z ∧
        -2 * c * r + r * (2 * c) = 0 ∧
        (let A_harm : Mat3 := Matrix.diagonal ![-c, -c, 2 * c]
         A_harm.trace = 0 ∧ vortVec A_harm = 0)) ∧
      ((∀ (R Z M : ℝ) (u_r_loc : ℝ → ℝ → ℝ),
          0 < R → 0 < Z →
          (∀ r ∈ Set.Ioc (0 : ℝ) R, ∀ z ∈ Set.Icc (0 : ℝ) Z, u_r_loc r z ≤ M * r) →
          ∀ c : ℝ, M < c →
          ∀ r ∈ Set.Ioc (0 : ℝ) R, ∀ z ∈ Set.Icc (0 : ℝ) Z,
            u_r_loc r z - c * r < 0) ∧
        (∀ c : ℝ, 256 / (343 * Real.sqrt 7) ≤ c →
          (∀ s : ℝ, 0 ≤ s →
            flatSheetProfile s - c ≤ 0 ∧ max (flatSheetProfile s - c) 0 = 0) ∧
          -(flatSheetProfile 0 - c) = 1 + c ∧
          0 < 1 + c ∧
          (∀ s : ℝ, 0 ≤ s →
            max (flatSheetProfile s - c) 0 / (-(flatSheetProfile 0 - c)) = 0)))) ∧
    -- Part 87(d): Solid-ball harmonic mean-value bound & chart-local Biot–Savart repair
    (((∀ R : ℝ, 0 < R → (∫ r in (0 : ℝ)..R, 4 * Real.pi * r ^ 2) = (4 / 3 : ℝ) * Real.pi * R ^ 3) ∧
        (∀ {X : Type*} [MeasurableSpace X] (μ : Measure X) (B : Set X) (h : X → ℝ) (h0 R : ℝ),
          0 < R →
          μ.real B = (4 / 3 : ℝ) * Real.pi * R ^ 3 →
          IntegrableOn h B μ →
          IntegrableOn (fun x => (h x) ^ 2) B μ →
          h0 = (μ.real B)⁻¹ * ∫ x in B, h x ∂μ →
          h0 ^ 2 ≤ (3 / (4 * Real.pi * R ^ 3)) * ∫ x in B, (h x) ^ 2 ∂μ ∧
          |h0| ≤ Real.sqrt (3 / (4 * Real.pi)) * R ^ (-(3 / 2 : ℝ)) *
            Real.sqrt (∫ x in B, (h x) ^ 2 ∂μ)) ∧
        (∀ {X : Type*} [MeasurableSpace X] (μ : Measure X) (B : Set X)
          (u : X → Vec3) (u0 : Vec3) (R : ℝ),
          0 < R →
          μ.real B = (4 / 3 : ℝ) * Real.pi * R ^ 3 →
          (∀ i : Fin 3, IntegrableOn (fun x => u x i) B μ) →
          (∀ i : Fin 3, IntegrableOn (fun x => (u x i) ^ 2) B μ) →
          (∀ i : Fin 3, u0 i = (μ.real B)⁻¹ * ∫ x in B, u x i ∂μ) →
          vecSqNorm u0 ≤ (3 / (4 * Real.pi * R ^ 3)) * ∫ x in B, vecSqNorm (u x) ∂μ)) ∧
      ((chiStar 0 = 1 ∧ chiStar 1 = 0 ∧ chiStarDeriv 0 = 0 ∧ chiStarDeriv 1 = 0) ∧
        (∀ s : ℝ,
          HasDerivAt chiStar (chiStarDeriv s) s ∧
          HasDerivAt chiStarDeriv (-24 * s + 36 * s ^ 2) s ∧
          localBSKernel s = chiStar s - s * chiStarDeriv s) ∧
        (∀ s ∈ Set.Icc (0 : ℝ) 1, 0 ≤ localBSKernel s) ∧
        (∫ s in (0 : ℝ)..1, 4 * Real.pi * s ^ 2 * (3 * (3 * s - 2) / Real.pi)) = 1 ∧
        (∫ s in (0 : ℝ)..1, 4 * Real.pi * s ^ 2 * (3 * (3 * s - 2) / Real.pi) ^ 2) =
          24 / (5 * Real.pi) ∧
        (∀ R : ℝ, 0 < R →
          (∫ r in (0 : ℝ)..R, 4 * Real.pi * r ^ 2 * localGreenWeight R (r / R)) = 1 ∧
          (∫ r in (0 : ℝ)..R, 4 * Real.pi * r ^ 2 * (localGreenWeight R (r / R)) ^ 2) =
            24 / (5 * Real.pi * R ^ 3)) ∧
        (∫ s in (0 : ℝ)..1, localBSKernel s) = 6 / 5 ∧
        (Real.pi / 4) * (∫ s in (0 : ℝ)..1, localBSKernel s) = 3 * Real.pi / 10) ∧
      ((∀ R E2_loc M_loc : ℝ, 0 < R → 0 < E2_loc → 0 < M_loc →
          let rhs := (3 * Real.pi / 10) * R * M_loc +
            Real.sqrt (24 / (5 * Real.pi)) * R ^ (-(3 / 2 : ℝ)) * E2_loc
          (15 * Real.pi ^ 2 / 4) * E2_loc ^ 2 * M_loc ^ 3 ≤ rhs ^ 5 ∧
          (15 * Real.pi ^ 2 / 4) ^ (1 / 5 : ℝ) * E2_loc ^ (2 / 5 : ℝ) * M_loc ^ (3 / 5 : ℝ) ≤ rhs) ∧
        (∀ E2_loc M_loc : ℝ, 0 < E2_loc → 0 < M_loc →
          let R_opt := (120 / Real.pi ^ 3) ^ (1 / 5 : ℝ) * (E2_loc / M_loc) ^ (2 / 5 : ℝ)
          0 < R_opt ∧
          (15 * Real.pi ^ 2 / 4) ^ (1 / 5 : ℝ) * E2_loc ^ (2 / 5 : ℝ) * M_loc ^ (3 / 5 : ℝ) =
            (3 * Real.pi / 10) * R_opt * M_loc +
              Real.sqrt (24 / (5 * Real.pi)) * R_opt ^ (-(3 / 2 : ℝ)) * E2_loc) ∧
        (15 * Real.pi ^ 2 / 4) ^ (1 / 5 : ℝ) = 2 * (15 * Real.pi ^ 2 / 128) ^ (1 / 5 : ℝ))) :=
  ⟨thm87_part_a, thm87_part_b, thm87_part_c, thm87_part_d⟩

-- ============================================================================
-- Section 3: Theorem 88 — Local-Growth vs. Global-Decay Cocycle Witness,
--            Reservoir Dilution, and Exact L⁰ CKN Parabolic Invariance
-- ============================================================================

private lemma integral_sin_sq_shift (a b t : ℝ) :
    (∫ x in a..b, (Real.sin (x - t)) ^ 2) =
      ((1 / 2 : ℝ) * b - (1 / 4 : ℝ) * Real.sin (2 * (b - t))) -
      ((1 / 2 : ℝ) * a - (1 / 4 : ℝ) * Real.sin (2 * (a - t))) := by
  let F : ℝ → ℝ := fun x => (1 / 2 : ℝ) * x - (1 / 4 : ℝ) * Real.sin (2 * (x - t))
  have hF : ∀ x ∈ Set.uIcc a b, HasDerivAt F ((Real.sin (x - t)) ^ 2) x := by
    intro x _
    have h1 : HasDerivAt (fun s : ℝ => (1 / 2 : ℝ) * s) (1 / 2 : ℝ) x := by
      simpa using (hasDerivAt_id' x).const_mul (1 / 2 : ℝ)
    have hlin : HasDerivAt (fun s : ℝ => 2 * (s - t)) 2 x := by
      simpa using ((hasDerivAt_id' x).sub_const t).const_mul 2
    have h2 : HasDerivAt (fun s : ℝ => (1 / 4 : ℝ) * Real.sin (2 * (s - t)))
        ((1 / 4 : ℝ) * (Real.cos (2 * (x - t)) * 2)) x :=
      hlin.sin.const_mul (1 / 4 : ℝ)
    refine (h1.sub h2).congr_deriv ?_
    have hcos := Real.cos_two_mul (x - t)
    have hsc := Real.sin_sq_add_cos_sq (x - t)
    rw [hcos]
    linear_combination -hsc
  have hint : IntervalIntegrable (fun x : ℝ => (Real.sin (x - t)) ^ 2) volume a b :=
    (by fun_prop : Continuous fun x : ℝ => (Real.sin (x - t)) ^ 2).intervalIntegrable a b
  exact intervalIntegral.integral_eq_sub_of_hasDerivAt hF hint

private lemma integral_cos_sq_shift (a b t : ℝ) :
    (∫ x in a..b, (Real.cos (x - t)) ^ 2) =
      ((1 / 2 : ℝ) * b + (1 / 4 : ℝ) * Real.sin (2 * (b - t))) -
      ((1 / 2 : ℝ) * a + (1 / 4 : ℝ) * Real.sin (2 * (a - t))) := by
  let F : ℝ → ℝ := fun x => (1 / 2 : ℝ) * x + (1 / 4 : ℝ) * Real.sin (2 * (x - t))
  have hF : ∀ x ∈ Set.uIcc a b, HasDerivAt F ((Real.cos (x - t)) ^ 2) x := by
    intro x _
    have h1 : HasDerivAt (fun s : ℝ => (1 / 2 : ℝ) * s) (1 / 2 : ℝ) x := by
      simpa using (hasDerivAt_id' x).const_mul (1 / 2 : ℝ)
    have hlin : HasDerivAt (fun s : ℝ => 2 * (s - t)) 2 x := by
      simpa using ((hasDerivAt_id' x).sub_const t).const_mul 2
    have h2 : HasDerivAt (fun s : ℝ => (1 / 4 : ℝ) * Real.sin (2 * (s - t)))
        ((1 / 4 : ℝ) * (Real.cos (2 * (x - t)) * 2)) x :=
      hlin.sin.const_mul (1 / 4 : ℝ)
    refine (h1.add h2).congr_deriv ?_
    have hcos := Real.cos_two_mul (x - t)
    rw [hcos]; ring
  have hint : IntervalIntegrable (fun x : ℝ => (Real.cos (x - t)) ^ 2) volume a b :=
    (by fun_prop : Continuous fun x : ℝ => (Real.cos (x - t)) ^ 2).intervalIntegrable a b
  exact intervalIntegral.integral_eq_sub_of_hasDerivAt hF hint

private lemma thm88_part_a :
    -- (a1) Exact 2π-periodic 3D Navier–Stokes PDE certification on 𝕋³ (p ≡ 0)
    (∀ ν : ℝ, 0 < ν →
      (∀ x y z t : ℝ,
        nsTorusU ν (x + 2 * Real.pi) y z t = nsTorusU ν x y z t ∧
        nsTorusU ν x (y + 2 * Real.pi) z t = nsTorusU ν x y z t ∧
        nsTorusU ν x y (z + 2 * Real.pi) t = nsTorusU ν x y z t ∧
        (let uy_t : ℝ := -ν * Real.exp (-ν * t) * Real.sin (x - t) -
            Real.exp (-ν * t) * Real.cos (x - t)
         let uy_x : ℝ := Real.exp (-ν * t) * Real.cos (x - t)
         let uy_xx : ℝ := -Real.exp (-ν * t) * Real.sin (x - t)
         let A_ns : Mat3 := Matrix.of ![![0, 0, 0], ![uy_x, 0, 0], ![0, 0, 0]]
         HasDerivAt (fun τ => nsTorusU ν x y z τ 0) 0 t ∧
         HasDerivAt (fun τ => nsTorusU ν x y z τ 1) uy_t t ∧
         HasDerivAt (fun τ => nsTorusU ν x y z τ 2) 0 t ∧
         HasDerivAt (fun s => nsTorusU ν s y z t 1) uy_x x ∧
         HasDerivAt (fun s => Real.exp (-ν * t) * Real.cos (s - t)) uy_xx x ∧
         A_ns.trace = 0 ∧
         invQ A_ns = 0 ∧
         uy_t + 1 * uy_x - ν * uy_xx = 0)) ∧
      -- (a2) Exact global & local box integrals, dissipations, and flux-cocycle derivatives
      (∀ t : ℝ,
        (∫ x in (0 : ℝ)..2 * Real.pi, ∫ y in (0 : ℝ)..2 * Real.pi, ∫ z in (0 : ℝ)..2 * Real.pi,
          (1 / 2 : ℝ) * vecSqNorm (nsTorusU ν x y z t)) = nsTorusEGlob ν t ∧
        (∫ x in (Real.pi / 2)..Real.pi, ∫ y in (0 : ℝ)..2 * Real.pi, ∫ z in (0 : ℝ)..2 * Real.pi,
          (1 / 2 : ℝ) * vecSqNorm (nsTorusU ν x y z t)) = nsTorusELoc ν t ∧
        (∫ x in (0 : ℝ)..2 * Real.pi, ∫ _y in (0 : ℝ)..2 * Real.pi, ∫ _z in (0 : ℝ)..2 * Real.pi,
          (Real.exp (-ν * t) * Real.cos (x - t)) ^ 2) =
            4 * Real.pi ^ 3 * Real.exp (-2 * ν * t) ∧
        0 < 4 * Real.pi ^ 3 * Real.exp (-2 * ν * t) ∧
        HasDerivAt (nsTorusEGlob ν) (-4 * Real.pi ^ 3 * ν * Real.exp (-2 * ν * t)) t ∧
        -4 * Real.pi ^ 3 * ν * Real.exp (-2 * ν * t) < 0) ∧
      (∫ x in (Real.pi / 2)..Real.pi, ∫ _y in (0 : ℝ)..2 * Real.pi, ∫ _z in (0 : ℝ)..2 * Real.pi,
        (Real.cos x) ^ 2) = Real.pi ^ 3 ∧
      0 < Real.pi ^ 3 ∧
      HasDerivAt (nsTorusELoc ν) (2 * Real.pi ^ 2 - Real.pi ^ 3 * ν) 0 ∧
      -- (a3) Simultaneous global decay & local growth on 0 < ν < 2 / π
      (ν < 2 / Real.pi →
        -4 * Real.pi ^ 3 * ν * Real.exp (-2 * ν * 0) < 0 ∧
        0 < 2 * Real.pi ^ 2 - Real.pi ^ 3 * ν)) ∧
    -- (a4) Diverging local-growth-to-dissipation ratio & finite-time net local energy gain
    Tendsto (fun ν : ℝ => (2 * Real.pi ^ 2 - Real.pi ^ 3 * ν) / (ν * Real.pi ^ 3))
      (nhdsWithin 0 (Set.Ioi 0)) atTop ∧
    (nsTorusEGlob (1 / 10) (Real.pi / 4) < nsTorusEGlob (1 / 10) 0 ∧
      nsTorusELoc (1 / 10) 0 < nsTorusELoc (1 / 10) (Real.pi / 4)) := by
  have hpi : 0 < Real.pi := Real.pi_pos
  have hpine : Real.pi ≠ 0 := Real.pi_ne_zero
  refine ⟨?_, ?_, ?_⟩
  · intro ν hν
    refine ⟨?_, ?_, ?_, by positivity, ?_, ?_⟩
    · intro x y z t
      refine ⟨?_, rfl, rfl, ?_⟩
      · apply vec3_ext' <;> simp only [nsTorusU, Matrix.cons_val_zero, Matrix.cons_val_one,
          Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
        rw [show x + 2 * Real.pi - t = (x - t) + 2 * Real.pi by ring, Real.sin_add_two_pi]
      · dsimp only
        refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, by ring⟩
        · change HasDerivAt (fun _τ : ℝ => (1 : ℝ)) 0 t
          exact hasDerivAt_const t (1 : ℝ)
        · change HasDerivAt (fun τ : ℝ => Real.exp (-ν * τ) * Real.sin (x - τ)) _ t
          have h1 : HasDerivAt (fun τ : ℝ => Real.exp (-ν * τ)) (Real.exp (-ν * t) * (-ν)) t := by
            have hl : HasDerivAt (fun τ : ℝ => -ν * τ) (-ν) t := by
              simpa using (hasDerivAt_id' t).const_mul (-ν)
            exact hl.exp
          have h2 : HasDerivAt (fun τ : ℝ => Real.sin (x - τ)) (Real.cos (x - t) * (-1)) t := by
            have hl : HasDerivAt (fun τ : ℝ => x - τ) (-1) t := by
              simpa [sub_eq_add_neg] using (hasDerivAt_id' t).neg.const_add x
            exact hl.sin
          refine (h1.mul h2).congr_deriv ?_; ring
        · change HasDerivAt (fun _τ : ℝ => (0 : ℝ)) 0 t
          exact hasDerivAt_const t (0 : ℝ)
        · change HasDerivAt (fun s : ℝ => Real.exp (-ν * t) * Real.sin (s - t)) _ x
          have hlin : HasDerivAt (fun s : ℝ => s - t) 1 x := by
            simpa using (hasDerivAt_id' x).sub_const t
          refine (hlin.sin.const_mul (Real.exp (-ν * t))).congr_deriv ?_; ring
        · have hlin : HasDerivAt (fun s : ℝ => s - t) 1 x := by
            simpa using (hasDerivAt_id' x).sub_const t
          refine (hlin.cos.const_mul (Real.exp (-ν * t))).congr_deriv ?_; ring
        · simp [Matrix.trace, Matrix.diag, Fin.sum_univ_three]
        · simp [invQ, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three]
    · intro t
      have hexp_sq : (Real.exp (-ν * t)) ^ 2 = Real.exp (-2 * ν * t) := by
        rw [sq, ← Real.exp_add]; congr 1; ring
      have hvnorm : ∀ x y z : ℝ,
          (1 / 2 : ℝ) * vecSqNorm (nsTorusU ν x y z t) =
            (1 / 2 : ℝ) + (1 / 2 : ℝ) * Real.exp (-2 * ν * t) * (Real.sin (x - t)) ^ 2 := by
        intro x y z
        simp only [vecSqNorm, nsTorusU, Fin.sum_univ_three, Matrix.cons_val_zero,
          Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
        rw [mul_pow, hexp_sq]; ring
      have hbox_eval : ∀ a b : ℝ,
          (∫ x in a..b, ∫ y in (0 : ℝ)..2 * Real.pi, ∫ z in (0 : ℝ)..2 * Real.pi,
            (1 / 2 : ℝ) * vecSqNorm (nsTorusU ν x y z t)) =
          2 * Real.pi ^ 2 * (b - a) +
            2 * Real.pi ^ 2 * Real.exp (-2 * ν * t) * ∫ x in a..b, (Real.sin (x - t)) ^ 2 := by
        intro a b
        have hinner : ∀ x : ℝ,
            (∫ y in (0 : ℝ)..2 * Real.pi, ∫ z in (0 : ℝ)..2 * Real.pi,
              (1 / 2 : ℝ) * vecSqNorm (nsTorusU ν x y z t)) =
            2 * Real.pi ^ 2 + 2 * Real.pi ^ 2 * Real.exp (-2 * ν * t) * (Real.sin (x - t)) ^ 2 := by
          intro x
          simp only [hvnorm, intervalIntegral.integral_const, smul_eq_mul]
          ring
        simp_rw [hinner]
        have hi1 : IntervalIntegrable (fun _ : ℝ => 2 * Real.pi ^ 2) volume a b :=
          intervalIntegrable_const
        have hi2 : IntervalIntegrable
            (fun x : ℝ => 2 * Real.pi ^ 2 * Real.exp (-2 * ν * t) * (Real.sin (x - t)) ^ 2)
            volume a b :=
          (by fun_prop : Continuous fun x : ℝ =>
            2 * Real.pi ^ 2 * Real.exp (-2 * ν * t) * (Real.sin (x - t)) ^ 2).intervalIntegrable a b
        rw [intervalIntegral.integral_add hi1 hi2, intervalIntegral.integral_const, smul_eq_mul,
          intervalIntegral.integral_const_mul]
        ring
      refine ⟨?_, ?_, ?_, by positivity, ?_, ?_⟩
      · rw [hbox_eval 0 (2 * Real.pi), integral_sin_sq_shift 0 (2 * Real.pi) t]
        have hsin4 : Real.sin (2 * (2 * Real.pi - t)) = Real.sin (2 * (0 - t)) := by
          rw [show 2 * (2 * Real.pi - t) = (2 * (0 - t) + 2 * Real.pi) + 2 * Real.pi by ring,
            Real.sin_add_two_pi, Real.sin_add_two_pi]
        rw [hsin4]; unfold nsTorusEGlob; ring
      · rw [hbox_eval (Real.pi / 2) Real.pi, integral_sin_sq_shift (Real.pi / 2) Real.pi t]
        have h1 : Real.sin (2 * (Real.pi - t)) = -Real.sin (2 * t) := by
          rw [show 2 * (Real.pi - t) = (-2 * t) + 2 * Real.pi by ring, Real.sin_add_two_pi,
            show -2 * t = -(2 * t) by ring, Real.sin_neg]
        have h2 : Real.sin (2 * (Real.pi / 2 - t)) = Real.sin (2 * t) := by
          rw [show 2 * (Real.pi / 2 - t) = Real.pi - 2 * t by ring, Real.sin_pi_sub]
        rw [h1, h2]; unfold nsTorusELoc; ring
      · have hinner : ∀ x : ℝ,
            (∫ _y in (0 : ℝ)..2 * Real.pi, ∫ _z in (0 : ℝ)..2 * Real.pi,
              (Real.exp (-ν * t) * Real.cos (x - t)) ^ 2) =
            4 * Real.pi ^ 2 * Real.exp (-2 * ν * t) * (Real.cos (x - t)) ^ 2 := by
          intro x
          simp only [intervalIntegral.integral_const, smul_eq_mul, mul_pow, hexp_sq]
          ring
        simp_rw [hinner]
        rw [intervalIntegral.integral_const_mul, integral_cos_sq_shift 0 (2 * Real.pi) t]
        have hsin4 : Real.sin (2 * (2 * Real.pi - t)) = Real.sin (2 * (0 - t)) := by
          rw [show 2 * (2 * Real.pi - t) = (2 * (0 - t) + 2 * Real.pi) + 2 * Real.pi by ring,
            Real.sin_add_two_pi, Real.sin_add_two_pi]
        rw [hsin4]; ring
      · unfold nsTorusEGlob
        have hl : HasDerivAt (fun τ : ℝ => -2 * ν * τ) (-2 * ν) t := by
          simpa using (hasDerivAt_id' t).const_mul (-2 * ν)
        have h2 := hl.exp.const_mul (2 * Real.pi ^ 3)
        refine ((hasDerivAt_const t (4 * Real.pi ^ 3)).add h2).congr_deriv ?_; ring
      · have hexp_pos : 0 < Real.exp (-2 * ν * t) := Real.exp_pos _
        have hpos : 0 < 4 * Real.pi ^ 3 * ν * Real.exp (-2 * ν * t) := by positivity
        linarith
    · have hinner : ∀ x : ℝ,
          (∫ _y in (0 : ℝ)..2 * Real.pi, ∫ _z in (0 : ℝ)..2 * Real.pi, (Real.cos x) ^ 2) =
          4 * Real.pi ^ 2 * (Real.cos (x - 0)) ^ 2 := by
        intro x
        simp only [intervalIntegral.integral_const, smul_eq_mul, sub_zero]; ring
      simp_rw [hinner]
      rw [intervalIntegral.integral_const_mul, integral_cos_sq_shift (Real.pi / 2) Real.pi 0]
      simp [Real.sin_two_mul, Real.sin_pi]
      ring
    · unfold nsTorusELoc
      have hl1 : HasDerivAt (fun τ : ℝ => -2 * ν * τ) (-2 * ν) 0 := by
        simpa using (hasDerivAt_id' (0 : ℝ)).const_mul (-2 * ν)
      have hl2 : HasDerivAt (fun τ : ℝ => 2 * τ) 2 0 := by
        simpa using (hasDerivAt_id' (0 : ℝ)).const_mul (2 : ℝ)
      have hf1 := hl1.exp.const_mul (Real.pi ^ 2)
      have hf2 := (hasDerivAt_const (0 : ℝ) (Real.pi / 2)).add hl2.sin
      refine ((hasDerivAt_const (0 : ℝ) (Real.pi ^ 3)).add (hf1.mul hf2)).congr_deriv ?_
      simp [Real.exp_zero, Real.sin_zero, Real.cos_zero]
      ring
    · intro hνlt
      have h1 : ν * Real.pi < 2 := by
        have := mul_lt_mul_of_pos_right hνlt hpi
        rwa [div_mul_cancel₀ _ hpine] at this
      constructor
      · simp only [mul_zero, Real.exp_zero, mul_one]
        have : 0 < 4 * Real.pi ^ 3 * ν := by positivity
        linarith
      · have hpi2 : 0 < Real.pi ^ 2 := by positivity
        nlinarith [h1, hpi2]
  · have heq : ∀ᶠ ν : ℝ in nhdsWithin 0 (Set.Ioi 0),
        (2 * Real.pi ^ 2 - Real.pi ^ 3 * ν) / (ν * Real.pi ^ 3) =
          (2 / Real.pi) * ν⁻¹ - 1 := by
      filter_upwards [self_mem_nhdsWithin] with ν hν
      have hνne : ν ≠ 0 := ne_of_gt hν
      field_simp [hνne, hpine]
    rw [tendsto_congr' heq]
    have hinv : Tendsto (fun ν : ℝ => ν⁻¹) (nhdsWithin 0 (Set.Ioi 0)) atTop :=
      tendsto_inv_nhdsGT_zero
    have hmul : Tendsto (fun ν : ℝ => (2 / Real.pi) * ν⁻¹) (nhdsWithin 0 (Set.Ioi 0)) atTop :=
      Tendsto.const_mul_atTop (by positivity) hinv
    exact Filter.Tendsto.atTop_add hmul tendsto_const_nhds
  · constructor
    · unfold nsTorusEGlob
      have hexp_lt : Real.exp (-2 * (1 / 10 : ℝ) * (Real.pi / 4)) < Real.exp (-2 * (1 / 10 : ℝ) * 0) :=
        Real.exp_lt_exp.mpr (by linarith)
      have hpos : 0 < 2 * Real.pi ^ 3 := by positivity
      nlinarith
    · unfold nsTorusELoc
      simp only [mul_zero, Real.exp_zero, Real.sin_zero, add_zero]
      have hsin : Real.sin (2 * (Real.pi / 4)) = 1 := by
        rw [show 2 * (Real.pi / 4) = Real.pi / 2 by ring, Real.sin_pi_div_two]
      rw [hsin]
      have hexp_lb : (-2 * (1 / 10 : ℝ) * (Real.pi / 4)) + 1 ≤
          Real.exp (-2 * (1 / 10 : ℝ) * (Real.pi / 4)) :=
        Real.add_one_le_exp _
      have hpi4 : Real.pi ≤ 4 := Real.pi_le_four
      have hstrict : Real.pi / 2 < (1 - Real.pi / 20) * (Real.pi / 2 + 1) := by nlinarith [hpi, hpi4]
      have hstep : Real.pi / 2 <
          Real.exp (-2 * (1 / 10 : ℝ) * (Real.pi / 4)) * (Real.pi / 2 + 1) := by
        have hpos2 : 0 < Real.pi / 2 + 1 := by linarith
        nlinarith
      have hpi2 : 0 < Real.pi ^ 2 := by positivity
      nlinarith

private lemma thm88_part_b :
    (∀ (E_outer E_active Δ_err : ℝ),
      0 < E_outer → 0 < E_active →
      let E_tot := E_outer + E_active
      let ε := E_active / E_tot
      0 < E_tot ∧ 0 < ε ∧ ε < 1 ∧
      |Δ_err| / E_active = (|Δ_err| / E_tot) / ε ∧
      (ε ≤ 21 / 10 ^ 8 → (4761904 : ℝ) < ε⁻¹) ∧
      (ε ≤ 21 / 10 ^ 8 → 4 / 10 ^ 11 ≤ |Δ_err| / E_tot →
        (19 / 10 ^ 5 : ℝ) < |Δ_err| / E_active)) ∧
    (let ε : ℝ := 201 / 10 ^ 9
     let rel_tot : ℝ := 4089 / 10 ^ 14
     (4970000 : ℝ) < ε⁻¹ ∧ (203 / 10 ^ 6 : ℝ) < rel_tot / ε) := by
  refine ⟨?_, by norm_num⟩
  intro E_outer E_active Δ_err hEo hEa
  dsimp only
  have hEt : 0 < E_outer + E_active := by linarith
  have hε0 : 0 < E_active / (E_outer + E_active) := div_pos hEa hEt
  have hε1 : E_active / (E_outer + E_active) < 1 := (div_lt_one hEt).mpr (by linarith)
  have hamp : |Δ_err| / E_active =
      (|Δ_err| / (E_outer + E_active)) / (E_active / (E_outer + E_active)) := by
    field_simp [ne_of_gt hEa, ne_of_gt hEt]
  refine ⟨hEt, hε0, hε1, hamp, ?_, ?_⟩
  · intro hεle
    have hmul : (4761904 : ℝ) * (E_active / (E_outer + E_active)) < 1 := by
      have : (4761904 : ℝ) * (21 / 10 ^ 8 : ℝ) < 1 := by norm_num
      nlinarith
    rw [lt_inv_comm₀ (by norm_num) hε0]
    rw [inv_eq_one_div, lt_div_iff₀ (by norm_num : (0 : ℝ) < 4761904)]
    linarith
  · intro hεle htot
    rw [hamp, lt_div_iff₀ hε0]
    have h1 : (19 / 10 ^ 5 : ℝ) * (21 / 10 ^ 8 : ℝ) < 4 / 10 ^ 11 := by norm_num
    nlinarith

private lemma iterated_box3_scale (lam r s : ℝ) (hlam : lam ≠ 0) (f : ℝ → ℝ → ℝ → ℝ → ℝ) :
    (∫ x in (-(r / lam))..(r / lam),
      ∫ y in (-(r / lam))..(r / lam),
        ∫ z in (-(r / lam))..(r / lam), f (lam * x) (lam * y) (lam * z) s) =
    (lam⁻¹) ^ 3 *
      (∫ x in (-r)..r, ∫ y in (-r)..r, ∫ z in (-r)..r, f x y z s) := by
  have ha : lam * (-(r / lam)) = -r := by field_simp [hlam]
  have hb : lam * (r / lam) = r := by field_simp [hlam]
  have hz : ∀ x y : ℝ,
      (∫ z in (-(r / lam))..(r / lam), f (lam * x) (lam * y) (lam * z) s) =
      lam⁻¹ * (∫ z in (-r)..r, f (lam * x) (lam * y) z s) := by
    intro x y
    rw [intervalIntegral.integral_comp_mul_left (f := fun z => f (lam * x) (lam * y) z s) hlam,
      smul_eq_mul, ha, hb]
  simp_rw [hz]
  have hy : ∀ x : ℝ,
      (∫ y in (-(r / lam))..(r / lam), lam⁻¹ * (∫ z in (-r)..r, f (lam * x) (lam * y) z s)) =
      lam⁻¹ * lam⁻¹ * (∫ y in (-r)..r, ∫ z in (-r)..r, f (lam * x) y z s) := by
    intro x
    rw [intervalIntegral.integral_const_mul,
      intervalIntegral.integral_comp_mul_left (f := fun y => ∫ z in (-r)..r, f (lam * x) y z s) hlam,
      smul_eq_mul, ha, hb, mul_assoc]
  simp_rw [hy]
  rw [intervalIntegral.integral_const_mul,
    intervalIntegral.integral_comp_mul_left (f := fun x => ∫ y in (-r)..r, ∫ z in (-r)..r, f x y z s) hlam,
    smul_eq_mul, ha, hb]
  ring

private lemma iterated_cyl4_scale (lam r : ℝ) (hlam : lam ≠ 0) (f : ℝ → ℝ → ℝ → ℝ → ℝ) :
    (∫ t in (-((r / lam) ^ 2))..(0 : ℝ),
      ∫ x in (-(r / lam))..(r / lam),
        ∫ y in (-(r / lam))..(r / lam),
          ∫ z in (-(r / lam))..(r / lam), f (lam * x) (lam * y) (lam * z) (lam ^ 2 * t)) =
    (lam⁻¹) ^ 5 *
      (∫ t in (-(r ^ 2))..(0 : ℝ),
        ∫ x in (-r)..r, ∫ y in (-r)..r, ∫ z in (-r)..r, f x y z t) := by
  have hlam2 : lam ^ 2 ≠ 0 := pow_ne_zero 2 hlam
  have hta : lam ^ 2 * (-((r / lam) ^ 2)) = -(r ^ 2) := by field_simp [hlam]
  have htb : lam ^ 2 * (0 : ℝ) = 0 := mul_zero _
  simp_rw [iterated_box3_scale lam r _ hlam f]
  rw [intervalIntegral.integral_const_mul,
    intervalIntegral.integral_comp_mul_left
      (f := fun t => ∫ x in (-r)..r, ∫ y in (-r)..r, ∫ z in (-r)..r, f x y z t) hlam2,
    smul_eq_mul, hta, htb]
  field_simp [hlam]

private lemma thm88_part_c :
    -- (c1) Exact λ⁰ parabolic scaling invariance of all 4 local CKN functionals
    (∀ (r lam s : ℝ) (uSq gradUSq uCube p32 : ℝ → ℝ → ℝ → ℝ → ℝ),
      0 < r → 0 < lam →
      cknA (paraScale3D 2 lam uSq) (r / lam) (s / lam ^ 2) = cknA uSq r s ∧
      cknE (paraScale3D 4 lam gradUSq) (r / lam) = cknE gradUSq r ∧
      cknC (paraScale3D 3 lam uCube) (r / lam) = cknC uCube r ∧
      cknD (paraScale3D 3 lam p32) (r / lam) = cknD p32 r ∧
      -- (c2) Contrast with λ⁻¹ global kinetic energy & time-integrated dissipation supercriticality
      ((1 / 2 : ℝ) * ∫ x in (-(r / lam))..(r / lam), ∫ y in (-(r / lam))..(r / lam),
        ∫ z in (-(r / lam))..(r / lam), paraScale3D 2 lam uSq x y z (s / lam ^ 2)) =
        lam⁻¹ * ((1 / 2 : ℝ) * ∫ x in (-r)..r, ∫ y in (-r)..r, ∫ z in (-r)..r, uSq x y z s) ∧
      (∫ t in (-((r / lam) ^ 2))..(0 : ℝ), ∫ x in (-(r / lam))..(r / lam),
        ∫ y in (-(r / lam))..(r / lam), ∫ z in (-(r / lam))..(r / lam),
        paraScale3D 4 lam gradUSq x y z t) =
        lam⁻¹ * (∫ t in (-(r ^ 2))..(0 : ℝ), ∫ x in (-r)..r, ∫ y in (-r)..r, ∫ z in (-r)..r,
          gradUSq x y z t)) ∧
    (∀ E₀ D₀ : ℝ,
      Tendsto (fun lam : ℝ => lam⁻¹ * E₀) atTop (nhds 0) ∧
      Tendsto (fun lam : ℝ => lam⁻¹ * D₀) atTop (nhds 0)) ∧
    -- (c3) Pointwise & HasDerivAt 3D Navier–Stokes parabolic covariance
    ((∀ (lam ν : ℝ) (u_t adv gradP lapU : Vec3) (divU : ℝ),
        (∀ i : Fin 3, u_t i + adv i + gradP i - ν * lapU i = 0) →
        divU = 0 →
        (∀ i : Fin 3,
          (lam ^ 3 * u_t i) + (lam ^ 3 * adv i) + (lam ^ 3 * gradP i) -
            ν * (lam ^ 3 * lapU i) = 0) ∧
        lam ^ 2 * divU = 0) ∧
      (∀ (lam x t ux uxx ut : ℝ) (u_x u_x' u_t : ℝ → ℝ),
        HasDerivAt u_x ux (lam * x) →
        HasDerivAt u_x' uxx (lam * x) →
        HasDerivAt u_t ut (lam ^ 2 * t) →
        HasDerivAt (fun s => lam * u_x (lam * s)) (lam ^ 2 * ux) x ∧
        HasDerivAt (fun s => lam ^ 2 * u_x' (lam * s)) (lam ^ 3 * uxx) x ∧
        HasDerivAt (fun τ => lam * u_t (lam ^ 2 * τ)) (lam ^ 3 * ut) t)) := by
  refine ⟨?_, ?_, ⟨?_, ?_⟩⟩
  · intro r lam s uSq gradUSq uCube p32 hr hlam
    have hlam_ne : lam ≠ 0 := ne_of_gt hlam
    have hr_ne : r ≠ 0 := ne_of_gt hr
    have hs_eq : lam ^ 2 * (s / lam ^ 2) = s := by field_simp [hlam_ne]
    have hp2 : lam ^ (2 : ℝ) = lam ^ 2 := Real.rpow_two lam
    have hp3 : lam ^ (3 : ℝ) = lam ^ 3 := by
      rw [show (3 : ℝ) = (3 : ℕ) by norm_num, Real.rpow_natCast]
    have hp4 : lam ^ (4 : ℝ) = lam ^ 4 := by
      rw [show (4 : ℝ) = (4 : ℕ) by norm_num, Real.rpow_natCast]
    have hA_int :
        (∫ x in (-(r / lam))..(r / lam), ∫ y in (-(r / lam))..(r / lam),
          ∫ z in (-(r / lam))..(r / lam), paraScale3D 2 lam uSq x y z (s / lam ^ 2)) =
        lam⁻¹ * (∫ x in (-r)..r, ∫ y in (-r)..r, ∫ z in (-r)..r, uSq x y z s) := by
      simp only [paraScale3D, hs_eq, hp2, intervalIntegral.integral_const_mul]
      rw [iterated_box3_scale lam r s hlam_ne uSq]
      field_simp [hlam_ne]
    have hE_int :
        (∫ t in (-((r / lam) ^ 2))..(0 : ℝ), ∫ x in (-(r / lam))..(r / lam),
          ∫ y in (-(r / lam))..(r / lam), ∫ z in (-(r / lam))..(r / lam),
          paraScale3D 4 lam gradUSq x y z t) =
        lam⁻¹ * (∫ t in (-(r ^ 2))..(0 : ℝ), ∫ x in (-r)..r, ∫ y in (-r)..r, ∫ z in (-r)..r,
          gradUSq x y z t) := by
      simp only [paraScale3D, hp4, intervalIntegral.integral_const_mul]
      rw [iterated_cyl4_scale lam r hlam_ne gradUSq]
      field_simp [hlam_ne]
    have hCD_int : ∀ g : ℝ → ℝ → ℝ → ℝ → ℝ,
        (∫ t in (-((r / lam) ^ 2))..(0 : ℝ), ∫ x in (-(r / lam))..(r / lam),
          ∫ y in (-(r / lam))..(r / lam), ∫ z in (-(r / lam))..(r / lam),
          paraScale3D 3 lam g x y z t) =
        (lam⁻¹) ^ 2 * (∫ t in (-(r ^ 2))..(0 : ℝ), ∫ x in (-r)..r, ∫ y in (-r)..r, ∫ z in (-r)..r,
          g x y z t) := by
      intro g
      simp only [paraScale3D, hp3, intervalIntegral.integral_const_mul]
      rw [iterated_cyl4_scale lam r hlam_ne g]
      field_simp [hlam_ne]
    refine ⟨?_, ?_, ?_, ?_, ?_, hE_int⟩
    · unfold cknA
      rw [hA_int]; field_simp [hlam_ne, hr_ne]
    · unfold cknE
      rw [hE_int]; field_simp [hlam_ne, hr_ne]
    · unfold cknC
      rw [hCD_int uCube]; field_simp [hlam_ne, hr_ne]
    · unfold cknD
      rw [hCD_int p32]; field_simp [hlam_ne, hr_ne]
    · rw [hA_int]; ring
  · intro E₀ D₀
    have h0 : Tendsto (fun lam : ℝ => lam⁻¹) atTop (nhds 0) := tendsto_inv_atTop_zero
    exact ⟨by simpa using h0.mul_const E₀, by simpa using h0.mul_const D₀⟩
  · intro lam ν u_t adv gradP lapU divU hNS hdiv
    refine ⟨fun i => by linear_combination lam ^ 3 * hNS i, by rw [hdiv, mul_zero]⟩
  · intro lam x t ux uxx ut u_x u_x' u_t hux huxx hut
    refine ⟨?_, ?_, ?_⟩
    · have hl : HasDerivAt (fun s : ℝ => lam * s) lam x := by
        simpa using (hasDerivAt_id' x).const_mul lam
      refine ((hux.comp x hl).const_mul lam).congr_deriv ?_; ring
    · have hl : HasDerivAt (fun s : ℝ => lam * s) lam x := by
        simpa using (hasDerivAt_id' x).const_mul lam
      refine ((huxx.comp x hl).const_mul (lam ^ 2)).congr_deriv ?_; ring
    · have hl : HasDerivAt (fun τ : ℝ => lam ^ 2 * τ) (lam ^ 2) t := by
        simpa using (hasDerivAt_id' t).const_mul (lam ^ 2)
      refine ((hut.comp t hl).const_mul lam).congr_deriv ?_; ring

/-- **Theorem 88 (`local_vs_global_energy_cocycle_reservoir_dilution_and_ckn_invariance`):**
Repairs GS-3 global-energy smuggling across Modules 26–33:
- **(a)** Exact `2π`-periodic smooth 3D Navier–Stokes solution `nsTorusU` on `𝕋³` (`p ≡ 0`) whose
  global energy strictly decays (`E_glob'(0) < 0`) while local sub-box energy strictly grows
  (`E_loc'(0) = 2 π² - π³ ν > 0` for `0 < ν < 2 / π`), with diverging local-to-dissipation ratio
  as `ν → 0⁺` and finite-time net local energy gain at `ν = 1/10`;
- **(b)** Exact reservoir-dilution error amplification law `|Δ_err|/E_active = (|Δ_err|/E_tot)/ε`
  and quantitative `Re_Γ = 86,603` witness;
- **(c)** Exact `λ⁰` parabolic scaling invariance of all four local CKN functionals
  (`cknA`, `cknE`, `cknC`, `cknD`) via iterated Lebesgue change-of-variables vs. `λ⁻¹ → 0` global
  energy/dissipation supercriticality, plus pointwise & `HasDerivAt` 3D NS parabolic covariance. -/
theorem local_vs_global_energy_cocycle_reservoir_dilution_and_ckn_invariance :
    -- Part 88(a): Exact local energy growth under strictly decaying global energy on 𝕋³
    ((∀ ν : ℝ, 0 < ν →
        (∀ x y z t : ℝ,
          nsTorusU ν (x + 2 * Real.pi) y z t = nsTorusU ν x y z t ∧
          nsTorusU ν x (y + 2 * Real.pi) z t = nsTorusU ν x y z t ∧
          nsTorusU ν x y (z + 2 * Real.pi) t = nsTorusU ν x y z t ∧
          (let uy_t : ℝ := -ν * Real.exp (-ν * t) * Real.sin (x - t) -
              Real.exp (-ν * t) * Real.cos (x - t)
           let uy_x : ℝ := Real.exp (-ν * t) * Real.cos (x - t)
           let uy_xx : ℝ := -Real.exp (-ν * t) * Real.sin (x - t)
           let A_ns : Mat3 := Matrix.of ![![0, 0, 0], ![uy_x, 0, 0], ![0, 0, 0]]
           HasDerivAt (fun τ => nsTorusU ν x y z τ 0) 0 t ∧
           HasDerivAt (fun τ => nsTorusU ν x y z τ 1) uy_t t ∧
           HasDerivAt (fun τ => nsTorusU ν x y z τ 2) 0 t ∧
           HasDerivAt (fun s => nsTorusU ν s y z t 1) uy_x x ∧
           HasDerivAt (fun s => Real.exp (-ν * t) * Real.cos (s - t)) uy_xx x ∧
           A_ns.trace = 0 ∧
           invQ A_ns = 0 ∧
           uy_t + 1 * uy_x - ν * uy_xx = 0)) ∧
        (∀ t : ℝ,
          (∫ x in (0 : ℝ)..2 * Real.pi, ∫ y in (0 : ℝ)..2 * Real.pi, ∫ z in (0 : ℝ)..2 * Real.pi,
            (1 / 2 : ℝ) * vecSqNorm (nsTorusU ν x y z t)) = nsTorusEGlob ν t ∧
          (∫ x in (Real.pi / 2)..Real.pi, ∫ y in (0 : ℝ)..2 * Real.pi, ∫ z in (0 : ℝ)..2 * Real.pi,
            (1 / 2 : ℝ) * vecSqNorm (nsTorusU ν x y z t)) = nsTorusELoc ν t ∧
          (∫ x in (0 : ℝ)..2 * Real.pi, ∫ _y in (0 : ℝ)..2 * Real.pi, ∫ _z in (0 : ℝ)..2 * Real.pi,
            (Real.exp (-ν * t) * Real.cos (x - t)) ^ 2) =
              4 * Real.pi ^ 3 * Real.exp (-2 * ν * t) ∧
          0 < 4 * Real.pi ^ 3 * Real.exp (-2 * ν * t) ∧
          HasDerivAt (nsTorusEGlob ν) (-4 * Real.pi ^ 3 * ν * Real.exp (-2 * ν * t)) t ∧
          -4 * Real.pi ^ 3 * ν * Real.exp (-2 * ν * t) < 0) ∧
        (∫ x in (Real.pi / 2)..Real.pi, ∫ _y in (0 : ℝ)..2 * Real.pi, ∫ _z in (0 : ℝ)..2 * Real.pi,
          (Real.cos x) ^ 2) = Real.pi ^ 3 ∧
        0 < Real.pi ^ 3 ∧
        HasDerivAt (nsTorusELoc ν) (2 * Real.pi ^ 2 - Real.pi ^ 3 * ν) 0 ∧
        (ν < 2 / Real.pi →
          -4 * Real.pi ^ 3 * ν * Real.exp (-2 * ν * 0) < 0 ∧
          0 < 2 * Real.pi ^ 2 - Real.pi ^ 3 * ν)) ∧
      Tendsto (fun ν : ℝ => (2 * Real.pi ^ 2 - Real.pi ^ 3 * ν) / (ν * Real.pi ^ 3))
        (nhdsWithin 0 (Set.Ioi 0)) atTop ∧
      (nsTorusEGlob (1 / 10) (Real.pi / 4) < nsTorusEGlob (1 / 10) 0 ∧
        nsTorusELoc (1 / 10) 0 < nsTorusELoc (1 / 10) (Real.pi / 4))) ∧
    -- Part 88(b): Reservoir-dilution error amplification law
    ((∀ (E_outer E_active Δ_err : ℝ),
        0 < E_outer → 0 < E_active →
        let E_tot := E_outer + E_active
        let ε := E_active / E_tot
        0 < E_tot ∧ 0 < ε ∧ ε < 1 ∧
        |Δ_err| / E_active = (|Δ_err| / E_tot) / ε ∧
        (ε ≤ 21 / 10 ^ 8 → (4761904 : ℝ) < ε⁻¹) ∧
        (ε ≤ 21 / 10 ^ 8 → 4 / 10 ^ 11 ≤ |Δ_err| / E_tot →
          (19 / 10 ^ 5 : ℝ) < |Δ_err| / E_active)) ∧
      (let ε : ℝ := 201 / 10 ^ 9
       let rel_tot : ℝ := 4089 / 10 ^ 14
       (4970000 : ℝ) < ε⁻¹ ∧ (203 / 10 ^ 6 : ℝ) < rel_tot / ε)) ∧
    -- Part 88(c): Exact L⁰ parabolic scaling invariance of all 4 CKN functionals vs. L⁺¹ global energy
    ((∀ (r lam s : ℝ) (uSq gradUSq uCube p32 : ℝ → ℝ → ℝ → ℝ → ℝ),
        0 < r → 0 < lam →
        cknA (paraScale3D 2 lam uSq) (r / lam) (s / lam ^ 2) = cknA uSq r s ∧
        cknE (paraScale3D 4 lam gradUSq) (r / lam) = cknE gradUSq r ∧
        cknC (paraScale3D 3 lam uCube) (r / lam) = cknC uCube r ∧
        cknD (paraScale3D 3 lam p32) (r / lam) = cknD p32 r ∧
        ((1 / 2 : ℝ) * ∫ x in (-(r / lam))..(r / lam), ∫ y in (-(r / lam))..(r / lam),
          ∫ z in (-(r / lam))..(r / lam), paraScale3D 2 lam uSq x y z (s / lam ^ 2)) =
          lam⁻¹ * ((1 / 2 : ℝ) * ∫ x in (-r)..r, ∫ y in (-r)..r, ∫ z in (-r)..r, uSq x y z s) ∧
        (∫ t in (-((r / lam) ^ 2))..(0 : ℝ), ∫ x in (-(r / lam))..(r / lam),
          ∫ y in (-(r / lam))..(r / lam), ∫ z in (-(r / lam))..(r / lam),
          paraScale3D 4 lam gradUSq x y z t) =
          lam⁻¹ * (∫ t in (-(r ^ 2))..(0 : ℝ), ∫ x in (-r)..r, ∫ y in (-r)..r, ∫ z in (-r)..r,
            gradUSq x y z t)) ∧
      (∀ E₀ D₀ : ℝ,
        Tendsto (fun lam : ℝ => lam⁻¹ * E₀) atTop (nhds 0) ∧
        Tendsto (fun lam : ℝ => lam⁻¹ * D₀) atTop (nhds 0)) ∧
      ((∀ (lam ν : ℝ) (u_t adv gradP lapU : Vec3) (divU : ℝ),
          (∀ i : Fin 3, u_t i + adv i + gradP i - ν * lapU i = 0) →
          divU = 0 →
          (∀ i : Fin 3,
            (lam ^ 3 * u_t i) + (lam ^ 3 * adv i) + (lam ^ 3 * gradP i) -
              ν * (lam ^ 3 * lapU i) = 0) ∧
          lam ^ 2 * divU = 0) ∧
        (∀ (lam x t ux uxx ut : ℝ) (u_x u_x' u_t : ℝ → ℝ),
          HasDerivAt u_x ux (lam * x) →
          HasDerivAt u_x' uxx (lam * x) →
          HasDerivAt u_t ut (lam ^ 2 * t) →
          HasDerivAt (fun s => lam * u_x (lam * s)) (lam ^ 2 * ux) x ∧
          HasDerivAt (fun s => lam ^ 2 * u_x' (lam * s)) (lam ^ 3 * uxx) x ∧
          HasDerivAt (fun τ => lam * u_t (lam ^ 2 * τ)) (lam ^ 3 * ut) t))) :=
  ⟨thm88_part_a, thm88_part_b, thm88_part_c⟩

-- ============================================================================
-- Section 4: Theorem 89 — Smooth Cartesian Laplacian Invariance,
--            Winding-+1 Polar-Frame Artifact, S-Symmetry, & Off-Axis Dilution
-- ============================================================================

private lemma integral_cos_int_two_pi (n : ℤ) (hn : n ≠ 0) :
    (∫ θ in (0 : ℝ)..2 * Real.pi, Real.cos ((n : ℝ) * θ)) = 0 := by
  have hnr : (n : ℝ) ≠ 0 := Int.cast_ne_zero.mpr hn
  let F : ℝ → ℝ := fun θ => Real.sin ((n : ℝ) * θ) / (n : ℝ)
  have hF : ∀ θ ∈ Set.uIcc (0 : ℝ) (2 * Real.pi), HasDerivAt F (Real.cos ((n : ℝ) * θ)) θ := by
    intro θ _
    have hlin : HasDerivAt (fun s : ℝ => (n : ℝ) * s) (n : ℝ) θ := by
      simpa using (hasDerivAt_id' θ).const_mul (n : ℝ)
    refine (hlin.sin.div_const (n : ℝ)).congr_deriv ?_
    field_simp [hnr]
  have hint : IntervalIntegrable (fun θ : ℝ => Real.cos ((n : ℝ) * θ)) volume 0 (2 * Real.pi) :=
    (by fun_prop : Continuous fun θ : ℝ => Real.cos ((n : ℝ) * θ)).intervalIntegrable 0 (2 * Real.pi)
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hF hint]
  dsimp only [F]
  have hsin : Real.sin ((n : ℝ) * (2 * Real.pi)) = 0 := by
    rw [show (n : ℝ) * (2 * Real.pi) = ((2 * n : ℤ) : ℝ) * Real.pi by push_cast; ring]
    exact Real.sin_int_mul_pi (2 * n)
  rw [hsin, mul_zero, Real.sin_zero]; ring

private lemma integral_sin_int_two_pi (n : ℤ) (hn : n ≠ 0) :
    (∫ θ in (0 : ℝ)..2 * Real.pi, Real.sin ((n : ℝ) * θ)) = 0 := by
  have hnr : (n : ℝ) ≠ 0 := Int.cast_ne_zero.mpr hn
  let F : ℝ → ℝ := fun θ => -Real.cos ((n : ℝ) * θ) / (n : ℝ)
  have hF : ∀ θ ∈ Set.uIcc (0 : ℝ) (2 * Real.pi), HasDerivAt F (Real.sin ((n : ℝ) * θ)) θ := by
    intro θ _
    have hlin : HasDerivAt (fun s : ℝ => (n : ℝ) * s) (n : ℝ) θ := by
      simpa using (hasDerivAt_id' θ).const_mul (n : ℝ)
    refine (hlin.cos.neg.div_const (n : ℝ)).congr_deriv ?_
    field_simp [hnr]
  have hint : IntervalIntegrable (fun θ : ℝ => Real.sin ((n : ℝ) * θ)) volume 0 (2 * Real.pi) :=
    (by fun_prop : Continuous fun θ : ℝ => Real.sin ((n : ℝ) * θ)).intervalIntegrable 0 (2 * Real.pi)
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hF hint]
  dsimp only [F]
  have hcos : Real.cos ((n : ℝ) * (2 * Real.pi)) = 1 := by
    rw [show (n : ℝ) * (2 * Real.pi) = ((2 * n : ℤ) : ℝ) * Real.pi by push_cast; ring,
      Real.cos_int_mul_pi]
    have heven : Even (2 * n) := ⟨n, by ring⟩
    simp [heven.neg_one_zpow]
  rw [hcos, mul_zero, Real.cos_zero]; ring

private lemma jordan_sin_ge_linear {x : ℝ} (hx0 : 0 ≤ x) (hx1 : x ≤ Real.pi / 2) :
    (2 / Real.pi) * x ≤ Real.sin x := by
  have hpi : 0 < Real.pi := Real.pi_pos
  have hpine : Real.pi ≠ 0 := Real.pi_ne_zero
  have h2pi_pos : 0 < 2 / Real.pi := by positivity
  have h2pi_le1 : 2 / Real.pi ≤ 1 := (div_le_one hpi).mpr Real.two_le_pi
  let c : ℝ := 2 / Real.pi
  let xstar : ℝ := Real.arccos c
  have hxs0 : 0 ≤ xstar := Real.arccos_nonneg c
  have hxs1 : xstar ≤ Real.pi / 2 := Real.arccos_le_pi_div_two.mpr (le_of_lt h2pi_pos)
  have hcos_xs : Real.cos xstar = c := Real.cos_arccos (by linarith) h2pi_le1
  let f : ℝ → ℝ := fun t => Real.sin t - c * t
  have hf_deriv : ∀ t : ℝ, HasDerivAt f (Real.cos t - c) t := fun t => by
    have h2 : HasDerivAt (fun s : ℝ => c * s) c t := by simpa using (hasDerivAt_id' t).const_mul c
    exact (Real.hasDerivAt_sin t).sub h2
  have hf_cont : Continuous f := by
    unfold f; fun_prop
  by_cases hle : x ≤ xstar
  · -- On [0, xstar], cos t ≥ c so f' ≥ 0 ⇒ (-f)' ≤ 0 ⇒ -f x ≤ -f 0 = 0
    have hbound := image_le_of_deriv_right_le_deriv_boundary
      (f := fun t => -f t) (f' := fun t => -(Real.cos t - c))
      (a := 0) (b := xstar) hf_cont.neg.continuousOn
      (fun t _ => (hf_deriv t).neg.hasDerivWithinAt)
      (B := fun _ => 0) (B' := fun _ => 0)
      (by simp [f, Real.sin_zero]) continuousOn_const
      (fun t _ => hasDerivWithinAt_const t (Set.Ici t) (0 : ℝ))
      (fun t ht => by
        have hcos_ge : c ≤ Real.cos t := by
          rw [← hcos_xs]
          exact Real.cos_le_cos_of_nonneg_of_le_pi ht.1 (by linarith [hxs1]) (le_of_lt ht.2)
        linarith)
    have hxmem : x ∈ Set.Icc (0 : ℝ) xstar := ⟨hx0, hle⟩
    have := hbound hxmem
    dsimp only [f, c] at this
    linarith
  · -- On [xstar, π/2], cos t ≤ c so f' ≤ 0 ⇒ g(s) = -f(π/2 - s) has g' ≤ 0 ⇒ -f x ≤ -f(π/2) = 0
    have hgt : xstar ≤ x := le_of_not_ge hle
    let g : ℝ → ℝ := fun s => -f (Real.pi / 2 - s)
    have hg_deriv : ∀ s : ℝ, HasDerivAt g (Real.cos (Real.pi / 2 - s) - c) s := fun s => by
      have hl : HasDerivAt (fun τ : ℝ => Real.pi / 2 - τ) (-1) s := by
        simpa [sub_eq_add_neg] using (hasDerivAt_id' s).neg.const_add (Real.pi / 2)
      refine ((hf_deriv (Real.pi / 2 - s)).comp s hl).neg.congr_deriv ?_; ring
    have hg_cont : Continuous g := by
      unfold g f; fun_prop
    have hbound := image_le_of_deriv_right_le_deriv_boundary
      (f := g) (f' := fun s => Real.cos (Real.pi / 2 - s) - c)
      (a := 0) (b := Real.pi / 2 - xstar) hg_cont.continuousOn
      (fun s _ => (hg_deriv s).hasDerivWithinAt)
      (B := fun _ => 0) (B' := fun _ => 0)
      (by
        dsimp only [g, f, c]
        rw [sub_zero, Real.sin_pi_div_two]
        have : 2 / Real.pi * (Real.pi / 2) = 1 := by field_simp [hpine]
        linarith)
      continuousOn_const
      (fun s _ => hasDerivWithinAt_const s (Set.Ici s) (0 : ℝ))
      (fun s hs => by
        have hcos_le : Real.cos (Real.pi / 2 - s) ≤ c := by
          rw [← hcos_xs]
          exact Real.cos_le_cos_of_nonneg_of_le_pi hxs0 (by linarith [hs.1]) (by linarith [hs.2])
        linarith)
    have hsmem : Real.pi / 2 - x ∈ Set.Icc (0 : ℝ) (Real.pi / 2 - xstar) :=
      ⟨by linarith, by linarith⟩
    have := hbound hsmem
    dsimp only [g, f, c] at this
    rw [show Real.pi / 2 - (Real.pi / 2 - x) = x by ring] at this
    linarith

private lemma thm89_part_a :
    (∀ (f f'fn : ℝ → ℝ) (x x₀ f' f'' : ℝ),
      HasDerivAt f f' (x - x₀) →
      HasDerivAt f'fn f'' (x - x₀) →
      HasDerivAt (fun s => f (s - x₀)) f' x ∧
      HasDerivAt (fun s => f'fn (s - x₀)) f'' x) ∧
    (∀ (Ux Uy x y z : ℝ),
      let u_tr : ℝ → ℝ → ℝ → Vec3 := fun _ _ _ => ![Ux, Uy, 0]
      (∀ i : Fin 3,
        HasDerivAt (fun s => u_tr s y z i) 0 x ∧
        HasDerivAt (fun s => u_tr x s z i) 0 y ∧
        HasDerivAt (fun s => u_tr x y s i) 0 z) ∧
      (0 : Mat3).trace = 0 ∧
      hsNormSq (0 : Mat3) = 0 ∧
      vortVec (0 : Mat3) = 0) := by
  refine ⟨?_, ?_⟩
  · intro f f'fn x x₀ f' f'' hf hf'
    have hlin : HasDerivAt (fun s : ℝ => s - x₀) 1 x := by
      simpa using (hasDerivAt_id' x).sub_const x₀
    exact ⟨(hf.comp x hlin).congr_deriv (by ring), (hf'.comp x hlin).congr_deriv (by ring)⟩
  · intro Ux Uy x y z
    dsimp only
    refine ⟨fun i => ⟨hasDerivAt_const x _, hasDerivAt_const y _, hasDerivAt_const z _⟩,
      by simp [Matrix.trace], by simp [hsNormSq_expand],
      by apply vec3_ext' <;> simp [vortVec]⟩

private lemma thm89_part_b :
    (∀ Ux Uy : ℝ,
      -- (b1) Polar discontinuity across r = 0 (θ ↔ θ + π)
      (∀ θ : ℝ,
        transUr Ux Uy (θ + Real.pi) = -transUr Ux Uy θ ∧
        transUt Ux Uy (θ + Real.pi) = -transUt Ux Uy θ ∧
        (transUr Ux Uy θ - transUr Ux Uy (θ + Real.pi)) ^ 2 +
          (transUt Ux Uy θ - transUt Ux Uy (θ + Real.pi)) ^ 2 = 4 * (Ux ^ 2 + Uy ^ 2)) ∧
      -- (b2) Complex helical representation, 0% projection onto every m₀ ≥ 2, & 100% |m|=1 energy
      (∀ θ : ℝ,
        ((transUr Ux Uy θ : ℂ) + Complex.I * (transUt Ux Uy θ : ℂ)) =
          ((Ux : ℂ) + Complex.I * (Uy : ℂ)) * Complex.exp (-Complex.I * (θ : ℂ)) ∧
        ((transUr Ux Uy θ : ℂ) - Complex.I * (transUt Ux Uy θ : ℂ)) =
          ((Ux : ℂ) - Complex.I * (Uy : ℂ)) * Complex.exp (Complex.I * (θ : ℂ))) ∧
      (∀ m₀ : ℕ, 2 ≤ m₀ → ∀ k : ℤ,
        (∫ θ in (0 : ℝ)..2 * Real.pi, transUr Ux Uy θ * Real.cos (((k * (m₀ : ℤ) : ℤ) : ℝ) * θ)) = 0 ∧
        (∫ θ in (0 : ℝ)..2 * Real.pi, transUr Ux Uy θ * Real.sin (((k * (m₀ : ℤ) : ℤ) : ℝ) * θ)) = 0 ∧
        (∫ θ in (0 : ℝ)..2 * Real.pi, transUt Ux Uy θ * Real.cos (((k * (m₀ : ℤ) : ℤ) : ℝ) * θ)) = 0 ∧
        (∫ θ in (0 : ℝ)..2 * Real.pi, transUt Ux Uy θ * Real.sin (((k * (m₀ : ℤ) : ℤ) : ℝ) * θ)) = 0) ∧
      (∫ θ in (0 : ℝ)..2 * Real.pi, ((transUr Ux Uy θ) ^ 2 + (transUt Ux Uy θ) ^ 2)) =
        2 * Real.pi * (Ux ^ 2 + Uy ^ 2) ∧
      -- (b3) Exact zero cylindrical angular-Laplacian penalty at m = 1 (physical & Fourier)
      (∀ θ : ℝ,
        HasDerivAt (transUr Ux Uy) (transUt Ux Uy θ) θ ∧
        HasDerivAt (transUt Ux Uy) (-transUr Ux Uy θ) θ ∧
        cylAngDissIntegrand (transUr Ux Uy) (transUt Ux Uy) (fun _ => 0)
          (transUt Ux Uy) (fun s => -transUr Ux Uy s) (fun _ => 0) θ = 0) ∧
      cylModeAngForm 1
        ((1 / 2 : ℂ) * ((Ux : ℂ) - Complex.I * (Uy : ℂ)))
        ((Complex.I / 2 : ℂ) * ((Ux : ℂ) - Complex.I * (Uy : ℂ))) 0 = 0) ∧
    -- (b4) Exact Berry connection & winding number +1
    ((∀ θ : ℝ,
        (∀ i : Fin 3, HasDerivAt (fun s => polarEr s i) (polarEt θ i) θ) ∧
        vecDot (polarEt θ) (polarEt θ) = 1) ∧
      (1 / (2 * Real.pi)) * (∫ θ in (0 : ℝ)..2 * Real.pi, vecDot (polarEt θ) (polarEt θ)) = 1) := by
  have hpi : 0 < Real.pi := Real.pi_pos
  have hpine : Real.pi ≠ 0 := Real.pi_ne_zero
  refine ⟨?_, ⟨?_, ?_⟩⟩
  · intro Ux Uy
    have hnorm_sq : ∀ θ : ℝ, (transUr Ux Uy θ) ^ 2 + (transUt Ux Uy θ) ^ 2 = Ux ^ 2 + Uy ^ 2 := by
      intro θ
      unfold transUr transUt
      linear_combination (Ux ^ 2 + Uy ^ 2) * Real.sin_sq_add_cos_sq θ
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro θ
      have h1 : transUr Ux Uy (θ + Real.pi) = -transUr Ux Uy θ := by
        unfold transUr; rw [Real.cos_add_pi, Real.sin_add_pi]; ring
      have h2 : transUt Ux Uy (θ + Real.pi) = -transUt Ux Uy θ := by
        unfold transUt; rw [Real.cos_add_pi, Real.sin_add_pi]; ring
      refine ⟨h1, h2, ?_⟩
      rw [h1, h2]
      linear_combination 4 * hnorm_sq θ
    · intro θ
      have hexp_pos : Complex.exp (Complex.I * (θ : ℂ)) =
          Complex.cos (θ : ℂ) + Complex.I * Complex.sin (θ : ℂ) := by
        rw [mul_comm, Complex.exp_mul_I]; ring
      have hexp_neg : Complex.exp (-Complex.I * (θ : ℂ)) =
          Complex.cos (θ : ℂ) - Complex.I * Complex.sin (θ : ℂ) := by
        rw [show -Complex.I * (θ : ℂ) = (-(θ : ℂ)) * Complex.I by ring, Complex.exp_mul_I,
          Complex.cos_neg, Complex.sin_neg]
        ring
      unfold transUr transUt
      push_cast
      constructor
      · rw [hexp_neg]
        linear_combination (Uy : ℂ) * Complex.sin (θ : ℂ) * Complex.I_sq
      · rw [hexp_pos]
        linear_combination (Uy : ℂ) * Complex.sin (θ : ℂ) * Complex.I_sq
    · intro m₀ hm₀ k
      set n : ℤ := k * (m₀ : ℤ)
      have hn_ne_one : n ≠ 1 := by
        intro h
        have hdvd : (m₀ : ℤ) ∣ (1 : ℤ) := ⟨k, by linarith⟩
        have hle : m₀ ≤ 1 := by
          have := Int.le_of_dvd (by norm_num) hdvd
          exact_mod_cast this
        omega
      have hn_ne_neg_one : n ≠ -1 := by
        intro h
        have hdvd : (m₀ : ℤ) ∣ (1 : ℤ) := ⟨-k, by linarith⟩
        have hle : m₀ ≤ 1 := by
          have := Int.le_of_dvd (by norm_num) hdvd
          exact_mod_cast this
        omega
      have hp_ne : n + 1 ≠ 0 := by omega
      have hm_ne : n - 1 ≠ 0 := by omega
      have hcc : (∫ θ in (0 : ℝ)..2 * Real.pi, Real.cos θ * Real.cos ((n : ℝ) * θ)) = 0 := by
        have heq : (fun θ : ℝ => Real.cos θ * Real.cos ((n : ℝ) * θ)) =
            fun θ => (1 / 2 : ℝ) * Real.cos (((n + 1 : ℤ) : ℝ) * θ) +
              (1 / 2 : ℝ) * Real.cos (((n - 1 : ℤ) : ℝ) * θ) := by
          funext θ
          have h1 := Real.cos_add ((n : ℝ) * θ) θ
          have h2 := Real.cos_sub ((n : ℝ) * θ) θ
          have ha : ((n + 1 : ℤ) : ℝ) * θ = (n : ℝ) * θ + θ := by push_cast; ring
          have hs : ((n - 1 : ℤ) : ℝ) * θ = (n : ℝ) * θ - θ := by push_cast; ring
          rw [ha, hs, h1, h2]; ring
        rw [heq, intervalIntegral.integral_add
          ((by fun_prop : Continuous fun θ : ℝ => (1 / 2 : ℝ) * Real.cos (((n + 1 : ℤ) : ℝ) * θ)).intervalIntegrable _ _)
          ((by fun_prop : Continuous fun θ : ℝ => (1 / 2 : ℝ) * Real.cos (((n - 1 : ℤ) : ℝ) * θ)).intervalIntegrable _ _),
          intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
          integral_cos_int_two_pi (n + 1) hp_ne, integral_cos_int_two_pi (n - 1) hm_ne]
        ring
      have hsc : (∫ θ in (0 : ℝ)..2 * Real.pi, Real.sin θ * Real.cos ((n : ℝ) * θ)) = 0 := by
        have heq : (fun θ : ℝ => Real.sin θ * Real.cos ((n : ℝ) * θ)) =
            fun θ => (1 / 2 : ℝ) * Real.sin (((n + 1 : ℤ) : ℝ) * θ) -
              (1 / 2 : ℝ) * Real.sin (((n - 1 : ℤ) : ℝ) * θ) := by
          funext θ
          have h1 := Real.sin_add ((n : ℝ) * θ) θ
          have h2 := Real.sin_sub ((n : ℝ) * θ) θ
          have ha : ((n + 1 : ℤ) : ℝ) * θ = (n : ℝ) * θ + θ := by push_cast; ring
          have hs : ((n - 1 : ℤ) : ℝ) * θ = (n : ℝ) * θ - θ := by push_cast; ring
          rw [ha, hs, h1, h2]; ring
        rw [heq, intervalIntegral.integral_sub
          ((by fun_prop : Continuous fun θ : ℝ => (1 / 2 : ℝ) * Real.sin (((n + 1 : ℤ) : ℝ) * θ)).intervalIntegrable _ _)
          ((by fun_prop : Continuous fun θ : ℝ => (1 / 2 : ℝ) * Real.sin (((n - 1 : ℤ) : ℝ) * θ)).intervalIntegrable _ _),
          intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
          integral_sin_int_two_pi (n + 1) hp_ne, integral_sin_int_two_pi (n - 1) hm_ne]
        ring
      have hcs : (∫ θ in (0 : ℝ)..2 * Real.pi, Real.cos θ * Real.sin ((n : ℝ) * θ)) = 0 := by
        have heq : (fun θ : ℝ => Real.cos θ * Real.sin ((n : ℝ) * θ)) =
            fun θ => (1 / 2 : ℝ) * Real.sin (((n + 1 : ℤ) : ℝ) * θ) +
              (1 / 2 : ℝ) * Real.sin (((n - 1 : ℤ) : ℝ) * θ) := by
          funext θ
          have h1 := Real.sin_add ((n : ℝ) * θ) θ
          have h2 := Real.sin_sub ((n : ℝ) * θ) θ
          have ha : ((n + 1 : ℤ) : ℝ) * θ = (n : ℝ) * θ + θ := by push_cast; ring
          have hs : ((n - 1 : ℤ) : ℝ) * θ = (n : ℝ) * θ - θ := by push_cast; ring
          rw [ha, hs, h1, h2]; ring
        rw [heq, intervalIntegral.integral_add
          ((by fun_prop : Continuous fun θ : ℝ => (1 / 2 : ℝ) * Real.sin (((n + 1 : ℤ) : ℝ) * θ)).intervalIntegrable _ _)
          ((by fun_prop : Continuous fun θ : ℝ => (1 / 2 : ℝ) * Real.sin (((n - 1 : ℤ) : ℝ) * θ)).intervalIntegrable _ _),
          intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
          integral_sin_int_two_pi (n + 1) hp_ne, integral_sin_int_two_pi (n - 1) hm_ne]
        ring
      have hss : (∫ θ in (0 : ℝ)..2 * Real.pi, Real.sin θ * Real.sin ((n : ℝ) * θ)) = 0 := by
        have heq : (fun θ : ℝ => Real.sin θ * Real.sin ((n : ℝ) * θ)) =
            fun θ => (1 / 2 : ℝ) * Real.cos (((n - 1 : ℤ) : ℝ) * θ) -
              (1 / 2 : ℝ) * Real.cos (((n + 1 : ℤ) : ℝ) * θ) := by
          funext θ
          have h1 := Real.cos_add ((n : ℝ) * θ) θ
          have h2 := Real.cos_sub ((n : ℝ) * θ) θ
          have ha : ((n + 1 : ℤ) : ℝ) * θ = (n : ℝ) * θ + θ := by push_cast; ring
          have hs : ((n - 1 : ℤ) : ℝ) * θ = (n : ℝ) * θ - θ := by push_cast; ring
          rw [ha, hs, h1, h2]; ring
        rw [heq, intervalIntegral.integral_sub
          ((by fun_prop : Continuous fun θ : ℝ => (1 / 2 : ℝ) * Real.cos (((n - 1 : ℤ) : ℝ) * θ)).intervalIntegrable _ _)
          ((by fun_prop : Continuous fun θ : ℝ => (1 / 2 : ℝ) * Real.cos (((n + 1 : ℤ) : ℝ) * θ)).intervalIntegrable _ _),
          intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
          integral_cos_int_two_pi (n - 1) hm_ne, integral_cos_int_two_pi (n + 1) hp_ne]
        ring
      refine ⟨?_, ?_, ?_, ?_⟩
      · have heq : (fun θ : ℝ => transUr Ux Uy θ * Real.cos ((n : ℝ) * θ)) =
            fun θ => Ux * (Real.cos θ * Real.cos ((n : ℝ) * θ)) +
              Uy * (Real.sin θ * Real.cos ((n : ℝ) * θ)) := by funext θ; unfold transUr; ring
        rw [heq, intervalIntegral.integral_add
          ((by fun_prop : Continuous fun θ : ℝ => Ux * (Real.cos θ * Real.cos ((n : ℝ) * θ))).intervalIntegrable _ _)
          ((by fun_prop : Continuous fun θ : ℝ => Uy * (Real.sin θ * Real.cos ((n : ℝ) * θ))).intervalIntegrable _ _),
          intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul, hcc, hsc]
        ring
      · have heq : (fun θ : ℝ => transUr Ux Uy θ * Real.sin ((n : ℝ) * θ)) =
            fun θ => Ux * (Real.cos θ * Real.sin ((n : ℝ) * θ)) +
              Uy * (Real.sin θ * Real.sin ((n : ℝ) * θ)) := by funext θ; unfold transUr; ring
        rw [heq, intervalIntegral.integral_add
          ((by fun_prop : Continuous fun θ : ℝ => Ux * (Real.cos θ * Real.sin ((n : ℝ) * θ))).intervalIntegrable _ _)
          ((by fun_prop : Continuous fun θ : ℝ => Uy * (Real.sin θ * Real.sin ((n : ℝ) * θ))).intervalIntegrable _ _),
          intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul, hcs, hss]
        ring
      · have heq : (fun θ : ℝ => transUt Ux Uy θ * Real.cos ((n : ℝ) * θ)) =
            fun θ => (-Ux) * (Real.sin θ * Real.cos ((n : ℝ) * θ)) +
              Uy * (Real.cos θ * Real.cos ((n : ℝ) * θ)) := by funext θ; unfold transUt; ring
        rw [heq, intervalIntegral.integral_add
          ((by fun_prop : Continuous fun θ : ℝ => (-Ux) * (Real.sin θ * Real.cos ((n : ℝ) * θ))).intervalIntegrable _ _)
          ((by fun_prop : Continuous fun θ : ℝ => Uy * (Real.cos θ * Real.cos ((n : ℝ) * θ))).intervalIntegrable _ _),
          intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul, hsc, hcc]
        ring
      · have heq : (fun θ : ℝ => transUt Ux Uy θ * Real.sin ((n : ℝ) * θ)) =
            fun θ => (-Ux) * (Real.sin θ * Real.sin ((n : ℝ) * θ)) +
              Uy * (Real.cos θ * Real.sin ((n : ℝ) * θ)) := by funext θ; unfold transUt; ring
        rw [heq, intervalIntegral.integral_add
          ((by fun_prop : Continuous fun θ : ℝ => (-Ux) * (Real.sin θ * Real.sin ((n : ℝ) * θ))).intervalIntegrable _ _)
          ((by fun_prop : Continuous fun θ : ℝ => Uy * (Real.cos θ * Real.sin ((n : ℝ) * θ))).intervalIntegrable _ _),
          intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul, hss, hcs]
        ring
    · simp_rw [hnorm_sq]
      rw [intervalIntegral.integral_const, smul_eq_mul]; ring
    · intro θ
      refine ⟨?_, ?_, by simp [cylAngDissIntegrand]⟩
      · unfold transUr
        refine (((Real.hasDerivAt_cos θ).const_mul Ux).add
          ((Real.hasDerivAt_sin θ).const_mul Uy)).congr_deriv ?_
        unfold transUt; ring
      · unfold transUt
        refine (((Real.hasDerivAt_sin θ).const_mul (-Ux)).add
          ((Real.hasDerivAt_cos θ).const_mul Uy)).congr_deriv ?_
        unfold transUr; ring
    · unfold cylModeAngForm
      set z : ℂ := (Ux : ℂ) - Complex.I * (Uy : ℂ)
      have ht1 : Complex.I * ((1 : ℤ) : ℂ) * ((1 / 2 : ℂ) * z) - (Complex.I / 2 : ℂ) * z = 0 := by
        push_cast; ring
      have ht2 : Complex.I * ((1 : ℤ) : ℂ) * ((Complex.I / 2 : ℂ) * z) + (1 / 2 : ℂ) * z = 0 := by
        push_cast
        linear_combination ((1 / 2 : ℂ) * z) * Complex.I_sq
      rw [ht1, ht2]
      simp
  · intro θ
    refine ⟨?_, ?_⟩
    · intro i
      fin_cases i
      · change HasDerivAt (fun s : ℝ => Real.cos s) (-Real.sin θ) θ
        exact Real.hasDerivAt_cos θ
      · change HasDerivAt (fun s : ℝ => Real.sin s) (Real.cos θ) θ
        exact Real.hasDerivAt_sin θ
      · change HasDerivAt (fun _s : ℝ => (0 : ℝ)) 0 θ
        exact hasDerivAt_const θ (0 : ℝ)
    · simp only [vecDot, polarEt, Fin.sum_univ_three, Matrix.cons_val_zero,
        Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
      linear_combination Real.sin_sq_add_cos_sq θ
  · have h1 : ∀ θ : ℝ, vecDot (polarEt θ) (polarEt θ) = 1 := fun θ => by
      simp only [vecDot, polarEt, Fin.sum_univ_three, Matrix.cons_val_zero,
        Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
      linear_combination Real.sin_sq_add_cos_sq θ
    simp_rw [h1]
    rw [intervalIntegral.integral_const, smul_eq_mul]
    field_simp [hpine]; ring

private lemma thm89_part_c :
    -- (c1) sSymMat3 ∈ SO(3)
    (sSymMat3ᵀ * sSymMat3 = 1 ∧ sSymMat3 * sSymMat3 = 1 ∧ sSymMat3.det = 1) ∧
    -- (c2) Exact vorticity covariance & helicity-density preservation
    (∀ (A : Mat3) (u : Vec3),
      vortVec (sSymMat3 * A * sSymMat3) = sSymMat3 *ᵥ vortVec A ∧
      vecDot (sSymMat3 *ᵥ u) (vortVec (sSymMat3 * A * sSymMat3)) = vecDot u (vortVec A)) ∧
    -- (c3) Translation projection onto e_x
    (∀ v : Vec3, (1 / 2 : ℝ) • (v + sSymMat3 *ᵥ v) = ![v 0, 0, 0]) ∧
    -- (c4) Cross-product covariance & (S, R_{2π/m₀}) annihilation of P and L for m₀ ≥ 2
    ((∀ x u : Vec3, vecCross (sSymMat3 *ᵥ x) (sSymMat3 *ᵥ u) = sSymMat3 *ᵥ vecCross x u) ∧
      (∀ (φ : ℝ) (x u : Vec3),
        vecCross (rotZMat3 φ *ᵥ x) (rotZMat3 φ *ᵥ u) = rotZMat3 φ *ᵥ vecCross x u) ∧
      (∀ m₀ : ℕ, 2 ≤ m₀ → ∀ v : Vec3,
        sSymMat3 *ᵥ v = v → rotZMat3 (2 * Real.pi / (m₀ : ℝ)) *ᵥ v = v → v = 0) ∧
      (let v₁ : Vec3 := ![1, 0, 0]
       v₁ ≠ 0 ∧ sSymMat3 *ᵥ v₁ = v₁ ∧ rotZMat3 (2 * Real.pi / (1 : ℕ)) *ᵥ v₁ = v₁)) ∧
    -- (c5) Standing-wave projection of traveling waves
    (∀ m θ ωt : ℝ,
      (1 / 2 : ℝ) * (Real.cos (m * θ - ωt) + Real.cos (-m * θ - ωt)) =
        Real.cos ωt * Real.cos (m * θ) ∧
      (1 / 2 : ℝ) * (Real.cos (m * θ - ωt) - Real.cos (-m * θ - ωt)) =
        Real.sin ωt * Real.sin (m * θ)) := by
  have hS_orth : sSymMat3ᵀ * sSymMat3 = 1 := by
    apply mat3_ext' <;>
      simp [sSymMat3, Matrix.mul_apply, Fin.sum_univ_three]
  have hS_inv : sSymMat3 * sSymMat3 = 1 := by
    apply mat3_ext' <;>
      simp [sSymMat3, Matrix.mul_apply, Fin.sum_univ_three]
  have hS_det : sSymMat3.det = 1 := by
    simp [sSymMat3, Matrix.det_diagonal, Fin.prod_univ_three]
  refine ⟨⟨hS_orth, hS_inv, hS_det⟩, ?_, ?_, ⟨?_, ?_, ?_, ?_⟩, ?_⟩
  · intro A u
    have hvort : vortVec (sSymMat3 * A * sSymMat3) = sSymMat3 *ᵥ vortVec A := by
      apply vec3_ext' <;>
        (simp only [vortVec, sSymMat3, Matrix.mul_apply, Matrix.mulVec_diagonal,
          Matrix.diagonal_apply, Fin.sum_univ_three, Fin.isValue, Matrix.cons_val_zero,
          Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons];
         norm_num; try ring)
    refine ⟨hvort, ?_⟩
    rw [hvort]
    simp only [vecDot, sSymMat3, Matrix.mulVec_diagonal, Fin.sum_univ_three,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
      Matrix.tail_cons]
    ring
  · intro v
    apply vec3_ext' <;>
      (simp only [sSymMat3, Pi.smul_apply, Pi.add_apply, Matrix.mulVec_diagonal, smul_eq_mul,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
        Matrix.tail_cons];
       ring)
  · intro x u
    apply vec3_ext' <;>
      (simp only [vecCross, sSymMat3, Matrix.mulVec_diagonal, Matrix.cons_val_zero,
        Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons];
       ring)
  · intro φ x u
    have hsc := Real.sin_sq_add_cos_sq φ
    apply vec3_ext'
    · simp only [vecCross, rotZMat3, Matrix.mulVec, dotProduct, Fin.sum_univ_three,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons]
      ring
    · simp only [vecCross, rotZMat3, Matrix.mulVec, dotProduct, Fin.sum_univ_three,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons]
      ring
    · simp only [vecCross, rotZMat3, Matrix.mulVec, dotProduct, Fin.sum_univ_three,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons]
      linear_combination (x 0 * u 1 - x 1 * u 0) * hsc
  · intro m₀ hm₀ v hSv hRv
    have hs1 := congr_fun hSv 1
    have hs2 := congr_fun hSv 2
    simp only [sSymMat3, Matrix.mulVec_diagonal, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons] at hs1 hs2
    have hv1 : v 1 = 0 := by linarith
    have hv2 : v 2 = 0 := by linarith
    have hr0 := congr_fun hRv 0
    simp only [rotZMat3, Matrix.mulVec, dotProduct, Fin.sum_univ_three, Matrix.of_apply,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
      Matrix.tail_cons] at hr0
    rw [hv1, hv2] at hr0
    have hφ_pos : 0 < 2 * Real.pi / (m₀ : ℝ) := by
      have hm_pos : (0 : ℝ) < (m₀ : ℝ) := by exact_mod_cast (by omega : 0 < m₀)
      positivity
    have hφ_le_pi : 2 * Real.pi / (m₀ : ℝ) ≤ Real.pi := by
      have hm_ge2 : (2 : ℝ) ≤ (m₀ : ℝ) := by exact_mod_cast hm₀
      have hm_pos : (0 : ℝ) < (m₀ : ℝ) := by linarith
      rw [div_le_iff₀ hm_pos]
      nlinarith [Real.pi_pos]
    have hcos_lt : Real.cos (2 * Real.pi / (m₀ : ℝ)) < 1 := by
      rw [← Real.cos_zero]
      exact Real.strictAntiOn_cos ⟨le_refl 0, by linarith [Real.pi_pos]⟩
        ⟨le_of_lt hφ_pos, hφ_le_pi⟩ hφ_pos
    have hv0 : v 0 = 0 := by nlinarith
    exact vec3_ext' hv0 hv1 hv2
  · dsimp only
    refine ⟨?_, ?_, ?_⟩
    · intro h
      have := congr_fun h 0
      norm_num at this
    · apply vec3_ext' <;> simp [sSymMat3, Matrix.mulVec_diagonal]
    · apply vec3_ext' <;>
        (simp only [rotZMat3, Matrix.mulVec, dotProduct, Fin.sum_univ_three, Matrix.of_apply,
          Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
          Matrix.tail_cons, Nat.cast_one, div_one, Real.cos_two_pi, Real.sin_two_pi];
         ring)
  · intro m θ ωt
    have h1 := Real.cos_sub (m * θ) ωt
    have h2 : Real.cos (-m * θ - ωt) = Real.cos (m * θ + ωt) := by
      rw [show -m * θ - ωt = -(m * θ + ωt) by ring, Real.cos_neg]
    rw [h2, h1, Real.cos_add]
    exact ⟨by ring, by ring⟩

private lemma thm89_part_d :
    (∀ r₀ δ : ℝ, 0 < r₀ → 0 < δ →
      let α := δ / r₀
      α < Real.pi →
      -- (d1) C¹ endpoint vanishing & exact derivative
      (offAxisCoreBump α α = 0 ∧
        offAxisCoreBump α (-α) = 0 ∧
        offAxisCoreBumpDeriv α α = 0 ∧
        offAxisCoreBumpDeriv α (-α) = 0 ∧
        (∀ θ : ℝ, HasDerivAt (offAxisCoreBump α) (offAxisCoreBumpDeriv α θ) θ)) ∧
      -- (d2) Exact L² and angular H¹ integrals
      (∫ θ in (-α)..α, (offAxisCoreBump α θ) ^ 2) = (3 / 4 : ℝ) * α ∧
      (∫ θ in (-α)..α, (offAxisCoreBumpDeriv α θ) ^ 2) = Real.pi ^ 2 / (4 * α) ∧
      -- (d3) r₀-invariant physical gradient scale & collapsing cylindrical sector floor
      (let mEffSq := (Real.pi ^ 2 / (4 * α)) / ((3 / 4 : ℝ) * α)
       mEffSq = (Real.pi ^ 2 / 3) * (r₀ / δ) ^ 2 ∧
       mEffSq / r₀ ^ 2 = Real.pi ^ 2 / (3 * δ ^ 2) ∧
       ∀ m : ℕ,
         ((m : ℝ) ^ 2 / r₀ ^ 2) / (Real.pi ^ 2 / (3 * δ ^ 2)) =
           (3 * (m : ℝ) ^ 2 * δ ^ 2 / Real.pi ^ 2) * r₀⁻¹ ^ 2) ∧
      -- (d4) Exact broadband Fourier spectrum (with m α = π removable-singularity guard)
      (∀ m : ℕ, 1 ≤ m →
        let cm := ∫ θ in (-α)..α, offAxisCoreBump α θ * Real.cos ((m : ℝ) * θ)
        ((m : ℝ) * α ≠ Real.pi →
          cm = Real.pi ^ 2 * Real.sin ((m : ℝ) * α) /
            ((m : ℝ) * (Real.pi ^ 2 - (m : ℝ) ^ 2 * α ^ 2))) ∧
        ((m : ℝ) * α = Real.pi → cm = α / 2) ∧
        ((m : ℝ) * α ≤ Real.pi / 2 → 2 * α / Real.pi ≤ cm) ∧
        |cm| ≤ α ∧
        (cm ^ 2 / Real.pi) / ((3 / 4 : ℝ) * α) ≤ 4 * δ / (3 * Real.pi * r₀))) ∧
    -- (d5) Asymptotic r₀ → +∞ collapse of fixed-mode floor and single-mode energy fraction
    (∀ (δ : ℝ) (m : ℕ), 0 < δ →
      Tendsto (fun r : ℝ => ((m : ℝ) ^ 2 / r ^ 2) / (Real.pi ^ 2 / (3 * δ ^ 2))) atTop (nhds 0) ∧
      Tendsto (fun r : ℝ => 4 * δ / (3 * Real.pi * r)) atTop (nhds 0)) := by
  have hpi : 0 < Real.pi := Real.pi_pos
  have hpine : Real.pi ≠ 0 := Real.pi_ne_zero
  refine ⟨?_, ?_⟩
  · intro r₀ δ hr₀ hδ α hαpi
    have hαpos : 0 < α := div_pos hδ hr₀
    have hαne : α ≠ 0 := ne_of_gt hαpos
    have h1 : offAxisCoreBump α α = 0 := by
      unfold offAxisCoreBump
      rw [show Real.pi * α / (2 * α) = Real.pi / 2 by field_simp [hαne], Real.cos_pi_div_two]
      norm_num
    have h2 : offAxisCoreBump α (-α) = 0 := by
      unfold offAxisCoreBump
      rw [show Real.pi * (-α) / (2 * α) = -(Real.pi / 2) by field_simp [hαne], Real.cos_neg,
        Real.cos_pi_div_two]
      norm_num
    have h3 : offAxisCoreBumpDeriv α α = 0 := by
      unfold offAxisCoreBumpDeriv
      rw [show Real.pi * α / α = Real.pi by field_simp [hαne], Real.sin_pi, mul_zero]
    have h4 : offAxisCoreBumpDeriv α (-α) = 0 := by
      unfold offAxisCoreBumpDeriv
      rw [show Real.pi * (-α) / α = -Real.pi by field_simp [hαne], Real.sin_neg, Real.sin_pi]
      ring
    have hderiv : ∀ θ : ℝ, HasDerivAt (offAxisCoreBump α) (offAxisCoreBumpDeriv α θ) θ := by
      intro θ
      unfold offAxisCoreBump
      have hlin : HasDerivAt (fun s : ℝ => Real.pi * s / (2 * α)) (Real.pi / (2 * α)) θ := by
        simpa [mul_div_assoc] using ((hasDerivAt_id' θ).const_mul Real.pi).div_const (2 * α)
      refine (hlin.cos.pow 2).congr_deriv ?_
      unfold offAxisCoreBumpDeriv
      have hsin2 := Real.sin_two_mul (Real.pi * θ / (2 * α))
      rw [show 2 * (Real.pi * θ / (2 * α)) = Real.pi * θ / α by field_simp [hαne]] at hsin2
      rw [hsin2]
      push_cast; ring
    have hL2 : (∫ θ in (-α)..α, (offAxisCoreBump α θ) ^ 2) = (3 / 4 : ℝ) * α := by
      let F : ℝ → ℝ := fun θ =>
        (3 / 8 : ℝ) * θ + (α / (2 * Real.pi)) * Real.sin (Real.pi * θ / α) +
          (α / (16 * Real.pi)) * Real.sin (2 * Real.pi * θ / α)
      have hF : ∀ θ ∈ Set.uIcc (-α) α, HasDerivAt F ((offAxisCoreBump α θ) ^ 2) θ := by
        intro θ _
        have ha1 : HasDerivAt (fun s : ℝ => (3 / 8 : ℝ) * s) (3 / 8 : ℝ) θ := by
          simpa using (hasDerivAt_id' θ).const_mul (3 / 8 : ℝ)
        have hl1 : HasDerivAt (fun s : ℝ => Real.pi * s / α) (Real.pi / α) θ := by
          simpa [mul_div_assoc] using ((hasDerivAt_id' θ).const_mul Real.pi).div_const α
        have ha2 := hl1.sin.const_mul (α / (2 * Real.pi))
        have hl2 : HasDerivAt (fun s : ℝ => 2 * Real.pi * s / α) (2 * Real.pi / α) θ := by
          simpa [mul_div_assoc] using ((hasDerivAt_id' θ).const_mul (2 * Real.pi)).div_const α
        have ha3 := hl2.sin.const_mul (α / (16 * Real.pi))
        refine ((ha1.add ha2).add ha3).congr_deriv ?_
        unfold offAxisCoreBump
        set u := Real.pi * θ / (2 * α)
        have hu1 : Real.pi * θ / α = 2 * u := by dsimp only [u]; field_simp [hαne]
        have hu2 : 2 * Real.pi * θ / α = 2 * (2 * u) := by dsimp only [u]; field_simp [hαne]
        rw [hu1, hu2, Real.cos_two_mul (2 * u), Real.cos_two_mul u]
        field_simp [hpine, hαne]; ring
      have hint : IntervalIntegrable (fun θ : ℝ => (offAxisCoreBump α θ) ^ 2) volume (-α) α := by
        unfold offAxisCoreBump
        exact (by fun_prop : Continuous fun θ : ℝ =>
          ((Real.cos (Real.pi * θ / (2 * α))) ^ 2) ^ 2).intervalIntegrable (-α) α
      rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hF hint]
      dsimp only [F]
      rw [show Real.pi * α / α = Real.pi by field_simp [hαne],
        show Real.pi * (-α) / α = -Real.pi by field_simp [hαne],
        show 2 * Real.pi * α / α = 2 * Real.pi by field_simp [hαne],
        show 2 * Real.pi * (-α) / α = -(2 * Real.pi) by field_simp [hαne]]
      simp [Real.sin_pi, Real.sin_neg, Real.sin_two_pi]; ring
    have hH1 : (∫ θ in (-α)..α, (offAxisCoreBumpDeriv α θ) ^ 2) = Real.pi ^ 2 / (4 * α) := by
      let F : ℝ → ℝ := fun θ =>
        (Real.pi ^ 2 / (4 * α ^ 2)) *
          ((1 / 2 : ℝ) * θ - (α / (4 * Real.pi)) * Real.sin (2 * Real.pi * θ / α))
      have hF : ∀ θ ∈ Set.uIcc (-α) α, HasDerivAt F ((offAxisCoreBumpDeriv α θ) ^ 2) θ := by
        intro θ _
        have ha1 : HasDerivAt (fun s : ℝ => (1 / 2 : ℝ) * s) (1 / 2 : ℝ) θ := by
          simpa using (hasDerivAt_id' θ).const_mul (1 / 2 : ℝ)
        have hl : HasDerivAt (fun s : ℝ => 2 * Real.pi * s / α) (2 * Real.pi / α) θ := by
          simpa [mul_div_assoc] using ((hasDerivAt_id' θ).const_mul (2 * Real.pi)).div_const α
        have ha2 := hl.sin.const_mul (α / (4 * Real.pi))
        refine ((ha1.sub ha2).const_mul (Real.pi ^ 2 / (4 * α ^ 2))).congr_deriv ?_
        unfold offAxisCoreBumpDeriv
        set u := Real.pi * θ / α
        have hu : 2 * Real.pi * θ / α = 2 * u := by dsimp only [u]; ring
        rw [hu, Real.cos_two_mul u]
        have hsc := Real.sin_sq_add_cos_sq u
        have htr : (1 / 2 : ℝ) - (1 / 2 : ℝ) * (2 * Real.cos u ^ 2 - 1) = Real.sin u ^ 2 := by
          linear_combination -hsc
        field_simp [hpine, hαne]
        nlinarith [htr]
      have hint : IntervalIntegrable (fun θ : ℝ => (offAxisCoreBumpDeriv α θ) ^ 2) volume (-α) α := by
        unfold offAxisCoreBumpDeriv
        exact (by fun_prop : Continuous fun θ : ℝ =>
          (-(Real.pi / (2 * α)) * Real.sin (Real.pi * θ / α)) ^ 2).intervalIntegrable (-α) α
      rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hF hint]
      dsimp only [F]
      rw [show 2 * Real.pi * α / α = 2 * Real.pi by field_simp [hαne],
        show 2 * Real.pi * (-α) / α = -(2 * Real.pi) by field_simp [hαne]]
      simp [Real.sin_neg, Real.sin_two_pi]
      field_simp [hαne]; ring
    have hL1_bump : (∫ θ in (-α)..α, offAxisCoreBump α θ) = α := by
      let F : ℝ → ℝ := fun θ =>
        (1 / 2 : ℝ) * θ + (α / (2 * Real.pi)) * Real.sin (Real.pi * θ / α)
      have hF : ∀ θ ∈ Set.uIcc (-α) α, HasDerivAt F (offAxisCoreBump α θ) θ := by
        intro θ _
        have ha1 : HasDerivAt (fun s : ℝ => (1 / 2 : ℝ) * s) (1 / 2 : ℝ) θ := by
          simpa using (hasDerivAt_id' θ).const_mul (1 / 2 : ℝ)
        have hl : HasDerivAt (fun s : ℝ => Real.pi * s / α) (Real.pi / α) θ := by
          simpa [mul_div_assoc] using ((hasDerivAt_id' θ).const_mul Real.pi).div_const α
        have ha2 := hl.sin.const_mul (α / (2 * Real.pi))
        refine (ha1.add ha2).congr_deriv ?_
        unfold offAxisCoreBump
        set u := Real.pi * θ / (2 * α)
        have hu : Real.pi * θ / α = 2 * u := by dsimp only [u]; field_simp [hαne]
        rw [hu, Real.cos_two_mul u]
        field_simp [hpine, hαne]; ring
      have hint : IntervalIntegrable (offAxisCoreBump α) volume (-α) α := by
        unfold offAxisCoreBump
        exact (by fun_prop : Continuous fun θ : ℝ =>
          (Real.cos (Real.pi * θ / (2 * α))) ^ 2).intervalIntegrable (-α) α
      rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hF hint]
      dsimp only [F]
      rw [show Real.pi * α / α = Real.pi by field_simp [hαne],
        show Real.pi * (-α) / α = -Real.pi by field_simp [hαne]]
      simp [Real.sin_pi, Real.sin_neg]; ring
    refine ⟨⟨h1, h2, h3, h4, hderiv⟩, hL2, hH1, ?_, ?_⟩
    · dsimp only
      refine ⟨?_, ?_, ?_⟩
      · dsimp only [α]; field_simp [ne_of_gt hr₀, ne_of_gt hδ]
      · dsimp only [α]; field_simp [ne_of_gt hr₀, ne_of_gt hδ]
      · intro m; field_simp [ne_of_gt hr₀, ne_of_gt hδ, hpine]
    · intro m hm
      dsimp only
      have hm_pos : (0 : ℝ) < (m : ℝ) := by exact_mod_cast (by omega : 0 < m)
      have hm_ne : (m : ℝ) ≠ 0 := ne_of_gt hm_pos
      have hspec : (m : ℝ) * α ≠ Real.pi →
          (∫ θ in (-α)..α, offAxisCoreBump α θ * Real.cos ((m : ℝ) * θ)) =
          Real.pi ^ 2 * Real.sin ((m : ℝ) * α) /
            ((m : ℝ) * (Real.pi ^ 2 - (m : ℝ) ^ 2 * α ^ 2)) := by
        intro hne
        have hp_ne : (m : ℝ) + Real.pi / α ≠ 0 := by positivity
        have hm_sub_ne : (m : ℝ) - Real.pi / α ≠ 0 := by
          intro hzero
          apply hne
          have : (m : ℝ) = Real.pi / α := sub_eq_zero.mp hzero
          rw [this, div_mul_cancel₀ _ hαne]
        let F : ℝ → ℝ := fun θ =>
          (1 / (2 * (m : ℝ))) * Real.sin ((m : ℝ) * θ) +
            (1 / (4 * ((m : ℝ) + Real.pi / α))) * Real.sin (((m : ℝ) + Real.pi / α) * θ) +
            (1 / (4 * ((m : ℝ) - Real.pi / α))) * Real.sin (((m : ℝ) - Real.pi / α) * θ)
        have hF : ∀ θ ∈ Set.uIcc (-α) α,
            HasDerivAt F (offAxisCoreBump α θ * Real.cos ((m : ℝ) * θ)) θ := by
          intro θ _
          have hl0 : HasDerivAt (fun s : ℝ => (m : ℝ) * s) (m : ℝ) θ := by
            simpa using (hasDerivAt_id' θ).const_mul (m : ℝ)
          have hl1 : HasDerivAt (fun s : ℝ => ((m : ℝ) + Real.pi / α) * s)
              ((m : ℝ) + Real.pi / α) θ := by
            simpa using (hasDerivAt_id' θ).const_mul ((m : ℝ) + Real.pi / α)
          have hl2 : HasDerivAt (fun s : ℝ => ((m : ℝ) - Real.pi / α) * s)
              ((m : ℝ) - Real.pi / α) θ := by
            simpa using (hasDerivAt_id' θ).const_mul ((m : ℝ) - Real.pi / α)
          have hd := ((hl0.sin.const_mul (1 / (2 * (m : ℝ)))).add
            (hl1.sin.const_mul (1 / (4 * ((m : ℝ) + Real.pi / α))))).add
            (hl2.sin.const_mul (1 / (4 * ((m : ℝ) - Real.pi / α))))
          refine hd.congr_deriv ?_
          unfold offAxisCoreBump
          have hcos_half : (Real.cos (Real.pi * θ / (2 * α))) ^ 2 =
              (1 / 2 : ℝ) + (1 / 2 : ℝ) * Real.cos (Real.pi * θ / α) := by
            have h := Real.cos_two_mul (Real.pi * θ / (2 * α))
            rw [show 2 * (Real.pi * θ / (2 * α)) = Real.pi * θ / α by field_simp [hαne]] at h
            linarith
          have ha1 : ((m : ℝ) + Real.pi / α) * θ = (m : ℝ) * θ + Real.pi * θ / α := by ring
          have ha2 : ((m : ℝ) - Real.pi / α) * θ = (m : ℝ) * θ - Real.pi * θ / α := by ring
          rw [hcos_half, ha1, ha2, Real.cos_add, Real.cos_sub]
          field_simp [hm_ne, hp_ne, hm_sub_ne]; ring
        have hint : IntervalIntegrable
            (fun θ : ℝ => offAxisCoreBump α θ * Real.cos ((m : ℝ) * θ)) volume (-α) α := by
          unfold offAxisCoreBump
          exact (by fun_prop : Continuous fun θ : ℝ =>
            (Real.cos (Real.pi * θ / (2 * α))) ^ 2 * Real.cos ((m : ℝ) * θ)).intervalIntegrable (-α) α
        rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hF hint]
        dsimp only [F]
        have hsp : Real.sin (((m : ℝ) + Real.pi / α) * α) = -Real.sin ((m : ℝ) * α) := by
          rw [show ((m : ℝ) + Real.pi / α) * α = (m : ℝ) * α + Real.pi by field_simp [hαne],
            Real.sin_add_pi]
        have hsm : Real.sin (((m : ℝ) - Real.pi / α) * α) = -Real.sin ((m : ℝ) * α) := by
          rw [show ((m : ℝ) - Real.pi / α) * α = (m : ℝ) * α - Real.pi by field_simp [hαne],
            Real.sin_sub_pi]
        have hneg0 : Real.sin ((m : ℝ) * (-α)) = -Real.sin ((m : ℝ) * α) := by
          rw [show (m : ℝ) * (-α) = -((m : ℝ) * α) by ring, Real.sin_neg]
        have hnegp : Real.sin (((m : ℝ) + Real.pi / α) * (-α)) = Real.sin ((m : ℝ) * α) := by
          rw [show ((m : ℝ) + Real.pi / α) * (-α) = -(((m : ℝ) + Real.pi / α) * α) by ring,
            Real.sin_neg, hsp, neg_neg]
        have hnegm : Real.sin (((m : ℝ) - Real.pi / α) * (-α)) = Real.sin ((m : ℝ) * α) := by
          rw [show ((m : ℝ) - Real.pi / α) * (-α) = -(((m : ℝ) - Real.pi / α) * α) by ring,
            Real.sin_neg, hsm, neg_neg]
        rw [hsp, hsm, hneg0, hnegp, hnegm]
        have hden_ne : Real.pi ^ 2 - (m : ℝ) ^ 2 * α ^ 2 ≠ 0 := by
          intro hz
          have hsq : ((m : ℝ) * α) ^ 2 = Real.pi ^ 2 := by nlinarith
          rcases sq_eq_sq_iff_eq_or_eq_neg.mp hsq with hpos | hneg
          · exact hne hpos
          · nlinarith [hm_pos, hαpos, hpi]
        field_simp [hm_ne, hp_ne, hm_sub_ne, hαne, hden_ne]; ring
      have habs : |∫ θ in (-α)..α, offAxisCoreBump α θ * Real.cos ((m : ℝ) * θ)| ≤ α := by
        have hle_neg : -α ≤ α := by linarith
        calc
          |∫ θ in (-α)..α, offAxisCoreBump α θ * Real.cos ((m : ℝ) * θ)|
              ≤ ∫ θ in (-α)..α, |offAxisCoreBump α θ * Real.cos ((m : ℝ) * θ)| := by
                simpa only [Real.norm_eq_abs] using
                  intervalIntegral.norm_integral_le_integral_norm
                    (f := fun θ : ℝ => offAxisCoreBump α θ * Real.cos ((m : ℝ) * θ)) hle_neg
          _ ≤ ∫ θ in (-α)..α, offAxisCoreBump α θ := by
                refine intervalIntegral.integral_mono_on hle_neg ?_ ?_ ?_
                · unfold offAxisCoreBump
                  exact (by fun_prop : Continuous fun θ : ℝ =>
                    |(Real.cos (Real.pi * θ / (2 * α))) ^ 2 * Real.cos ((m : ℝ) * θ)|).intervalIntegrable _ _
                · unfold offAxisCoreBump
                  exact (by fun_prop : Continuous fun θ : ℝ =>
                    (Real.cos (Real.pi * θ / (2 * α))) ^ 2).intervalIntegrable _ _
                · intro θ _
                  rw [abs_mul, abs_of_nonneg (sq_nonneg _)]
                  exact mul_le_of_le_one_right (sq_nonneg _) (Real.abs_cos_le_one _)
          _ = α := hL1_bump
      refine ⟨hspec, ?_, ?_, habs, ?_⟩
      · intro hma
        have hpiover : Real.pi / α = (m : ℝ) := by
          rw [div_eq_iff hαne]; linarith
        let F : ℝ → ℝ := fun θ =>
          (1 / (2 * (m : ℝ))) * Real.sin ((m : ℝ) * θ) +
            (1 / (8 * (m : ℝ))) * Real.sin (2 * (m : ℝ) * θ) + (1 / 4 : ℝ) * θ
        have hF : ∀ θ ∈ Set.uIcc (-α) α,
            HasDerivAt F (offAxisCoreBump α θ * Real.cos ((m : ℝ) * θ)) θ := by
          intro θ _
          have hl1 : HasDerivAt (fun s : ℝ => (m : ℝ) * s) (m : ℝ) θ := by
            simpa using (hasDerivAt_id' θ).const_mul (m : ℝ)
          have hl2 : HasDerivAt (fun s : ℝ => 2 * (m : ℝ) * s) (2 * (m : ℝ)) θ := by
            simpa using (hasDerivAt_id' θ).const_mul (2 * (m : ℝ))
          have hl3 : HasDerivAt (fun s : ℝ => (1 / 4 : ℝ) * s) (1 / 4 : ℝ) θ := by
            simpa using (hasDerivAt_id' θ).const_mul (1 / 4 : ℝ)
          have hd := ((hl1.sin.const_mul (1 / (2 * (m : ℝ)))).add
            (hl2.sin.const_mul (1 / (8 * (m : ℝ))))).add hl3
          refine hd.congr_deriv ?_
          unfold offAxisCoreBump
          have hcos_half : (Real.cos (Real.pi * θ / (2 * α))) ^ 2 =
              (1 / 2 : ℝ) + (1 / 2 : ℝ) * Real.cos ((m : ℝ) * θ) := by
            have h := Real.cos_two_mul (Real.pi * θ / (2 * α))
            rw [show 2 * (Real.pi * θ / (2 * α)) = (m : ℝ) * θ by
              rw [show 2 * (Real.pi * θ / (2 * α)) = (Real.pi / α) * θ by field_simp [hαne],
                hpiover]] at h
            linarith
          rw [hcos_half, show 2 * (m : ℝ) * θ = 2 * ((m : ℝ) * θ) by ring, Real.cos_two_mul]
          field_simp [hm_ne]; ring
        have hint : IntervalIntegrable
            (fun θ : ℝ => offAxisCoreBump α θ * Real.cos ((m : ℝ) * θ)) volume (-α) α := by
          unfold offAxisCoreBump
          exact (by fun_prop : Continuous fun θ : ℝ =>
            (Real.cos (Real.pi * θ / (2 * α))) ^ 2 * Real.cos ((m : ℝ) * θ)).intervalIntegrable (-α) α
        rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hF hint]
        dsimp only [F]
        rw [hma, show (m : ℝ) * (-α) = -Real.pi by linarith,
          show 2 * (m : ℝ) * α = 2 * Real.pi by linarith,
          show 2 * (m : ℝ) * (-α) = -(2 * Real.pi) by linarith]
        simp [Real.sin_pi, Real.sin_neg, Real.sin_two_pi]; ring
      · intro hle
        have hne : (m : ℝ) * α ≠ Real.pi := by linarith
        rw [hspec hne]
        have hsin : (2 / Real.pi) * ((m : ℝ) * α) ≤ Real.sin ((m : ℝ) * α) :=
          jordan_sin_ge_linear (by positivity) hle
        have hden_pos : 0 < Real.pi ^ 2 - (m : ℝ) ^ 2 * α ^ 2 := by
          have hlt : (m : ℝ) * α < Real.pi := by linarith
          have hsq : (m : ℝ) ^ 2 * α ^ 2 = ((m : ℝ) * α) ^ 2 := by ring
          rw [hsq]
          nlinarith [mul_pos hm_pos hαpos, hpi, hlt]
        have hden_le : Real.pi ^ 2 - (m : ℝ) ^ 2 * α ^ 2 ≤ Real.pi ^ 2 := by
          nlinarith [sq_nonneg ((m : ℝ) * α)]
        have hnum_le : 2 * Real.pi * ((m : ℝ) * α) ≤ Real.pi ^ 2 * Real.sin ((m : ℝ) * α) := by
          have := mul_le_mul_of_nonneg_left hsin (by positivity : (0 : ℝ) ≤ Real.pi ^ 2)
          have heq : Real.pi ^ 2 * ((2 / Real.pi) * ((m : ℝ) * α)) =
              2 * Real.pi * ((m : ℝ) * α) := by field_simp [hpine]
          linarith
        have hfrac1 : 2 * Real.pi * ((m : ℝ) * α) / ((m : ℝ) * Real.pi ^ 2) ≤
            Real.pi ^ 2 * Real.sin ((m : ℝ) * α) / ((m : ℝ) * (Real.pi ^ 2 - (m : ℝ) ^ 2 * α ^ 2)) := by
          have h1 : 2 * Real.pi * ((m : ℝ) * α) / ((m : ℝ) * Real.pi ^ 2) ≤
              2 * Real.pi * ((m : ℝ) * α) / ((m : ℝ) * (Real.pi ^ 2 - (m : ℝ) ^ 2 * α ^ 2)) :=
            div_le_div_of_nonneg_left (by positivity) (by positivity)
              (mul_le_mul_of_nonneg_left hden_le (le_of_lt hm_pos))
          have h2 : 2 * Real.pi * ((m : ℝ) * α) / ((m : ℝ) * (Real.pi ^ 2 - (m : ℝ) ^ 2 * α ^ 2)) ≤
              Real.pi ^ 2 * Real.sin ((m : ℝ) * α) / ((m : ℝ) * (Real.pi ^ 2 - (m : ℝ) ^ 2 * α ^ 2)) :=
            div_le_div_of_nonneg_right hnum_le (by positivity)
          linarith
        have hsimp : 2 * Real.pi * ((m : ℝ) * α) / ((m : ℝ) * Real.pi ^ 2) = 2 * α / Real.pi := by
          field_simp [hm_ne, hpine]
        linarith
      · have hsq : (∫ θ in (-α)..α, offAxisCoreBump α θ * Real.cos ((m : ℝ) * θ)) ^ 2 ≤ α ^ 2 := by
          rw [← sq_abs]
          exact pow_le_pow_left₀ (abs_nonneg _) habs 2
        have hdiv :
            ((∫ θ in (-α)..α, offAxisCoreBump α θ * Real.cos ((m : ℝ) * θ)) ^ 2 / Real.pi) /
              ((3 / 4 : ℝ) * α) ≤ (α ^ 2 / Real.pi) / ((3 / 4 : ℝ) * α) :=
          div_le_div_of_nonneg_right (div_le_div_of_nonneg_right hsq (le_of_lt hpi)) (by positivity)
        have heq : (α ^ 2 / Real.pi) / ((3 / 4 : ℝ) * α) = 4 * δ / (3 * Real.pi * r₀) := by
          dsimp only [α]; field_simp [ne_of_gt hr₀, ne_of_gt hδ, hpine]
        linarith
  · intro δ m hδ
    have hinv : Tendsto (fun r : ℝ => r⁻¹) atTop (nhds 0) := tendsto_inv_atTop_zero
    constructor
    · have heq : ∀ᶠ r : ℝ in atTop,
          ((m : ℝ) ^ 2 / r ^ 2) / (Real.pi ^ 2 / (3 * δ ^ 2)) =
            (3 * (m : ℝ) ^ 2 * δ ^ 2 / Real.pi ^ 2) * (r⁻¹ * r⁻¹) := by
        filter_upwards [eventually_gt_atTop (0 : ℝ)] with r hr
        have hrne : r ≠ 0 := ne_of_gt hr
        field_simp [hrne, hpine]
      rw [tendsto_congr' heq]
      simpa using (hinv.mul hinv).const_mul (3 * (m : ℝ) ^ 2 * δ ^ 2 / Real.pi ^ 2)
    · have heq : ∀ᶠ r : ℝ in atTop,
          4 * δ / (3 * Real.pi * r) = (4 * δ / (3 * Real.pi)) * r⁻¹ := by
        filter_upwards [eventually_gt_atTop (0 : ℝ)] with r hr
        field_simp [ne_of_gt hr, hpine]
      rw [tendsto_congr' heq]
      simpa using hinv.const_mul (4 * δ / (3 * Real.pi))

/-- **Theorem 89 (`cartesian_laplacian_invariance_polar_winding_artifact_and_s_symmetry`):**
Repairs GS-1 / Module 25 Fix #3 regressions in Theorems 81(c), 83, and 84:
- **(a)** Smooth Cartesian translation invariance (`HasDerivAt`) and zero-derivative constant
  horizontal translation `(U_x, U_y, 0)` across `r = 0`;
- **(b)** Exact winding-`+1` polar-frame artifact: `θ ↔ θ + π` jump `4(U_x² + U_y²)`, helical
  `e^(∓ i θ)` identity, `0%` projection onto EVERY sector `m₀ ≥ 2`, `100%` `|m| = 1` ring energy,
  zero cylindrical angular-Laplacian penalty in both physical (`cylAngDissIntegrand = 0`) and
  Fourier (`cylModeAngForm 1 = 0`) space, and Berry winding number `+1`;
- **(c)** Smooth Cartesian `S`-symmetry `sSymMat3 = diag(1, -1, -1) ∈ SO(3)`: vorticity covariance
  & helicity-density preservation, translation projection onto `e_x`, combined `(S, R_{2π/m₀})`
  annihilation of ALL translations and angular momenta for `m₀ ≥ 2` (with `m₀ = 1` witness), and
  standing-wave projection of traveling waves;
- **(d)** `C¹` off-axis vortex-core translation dilution law (`offAxisCoreBump`): exact `L²`
  (`3α/4`) & `H¹` (`π²/(4α)`) integrals, `r₀`-invariant physical gradient `π²/(3δ²)`, exact
  broadband cosine Fourier spectrum with removable-singularity guard at `m α = π`, Jordan
  broadband excitation floor `2α/π ≤ c_m` on `m α ≤ π/2`, and `O(δ / r₀) → 0` single-mode dilution. -/
theorem cartesian_laplacian_invariance_polar_winding_artifact_and_s_symmetry :
    -- Part 89(a): Smooth Cartesian diagonalization & translation invariance
    ((∀ (f f'fn : ℝ → ℝ) (x x₀ f' f'' : ℝ),
        HasDerivAt f f' (x - x₀) →
        HasDerivAt f'fn f'' (x - x₀) →
        HasDerivAt (fun s => f (s - x₀)) f' x ∧
        HasDerivAt (fun s => f'fn (s - x₀)) f'' x) ∧
      (∀ (Ux Uy x y z : ℝ),
        let u_tr : ℝ → ℝ → ℝ → Vec3 := fun _ _ _ => ![Ux, Uy, 0]
        (∀ i : Fin 3,
          HasDerivAt (fun s => u_tr s y z i) 0 x ∧
          HasDerivAt (fun s => u_tr x s z i) 0 y ∧
          HasDerivAt (fun s => u_tr x y s i) 0 z) ∧
        (0 : Mat3).trace = 0 ∧
        hsNormSq (0 : Mat3) = 0 ∧
        vortVec (0 : Mat3) = 0)) ∧
    -- Part 89(b): Exact winding-+1 polar-frame artifact & 100% |m|=1 / 0% m₀≥2 support
    ((∀ Ux Uy : ℝ,
        (∀ θ : ℝ,
          transUr Ux Uy (θ + Real.pi) = -transUr Ux Uy θ ∧
          transUt Ux Uy (θ + Real.pi) = -transUt Ux Uy θ ∧
          (transUr Ux Uy θ - transUr Ux Uy (θ + Real.pi)) ^ 2 +
            (transUt Ux Uy θ - transUt Ux Uy (θ + Real.pi)) ^ 2 = 4 * (Ux ^ 2 + Uy ^ 2)) ∧
        (∀ θ : ℝ,
          ((transUr Ux Uy θ : ℂ) + Complex.I * (transUt Ux Uy θ : ℂ)) =
            ((Ux : ℂ) + Complex.I * (Uy : ℂ)) * Complex.exp (-Complex.I * (θ : ℂ)) ∧
          ((transUr Ux Uy θ : ℂ) - Complex.I * (transUt Ux Uy θ : ℂ)) =
            ((Ux : ℂ) - Complex.I * (Uy : ℂ)) * Complex.exp (Complex.I * (θ : ℂ))) ∧
        (∀ m₀ : ℕ, 2 ≤ m₀ → ∀ k : ℤ,
          (∫ θ in (0 : ℝ)..2 * Real.pi, transUr Ux Uy θ * Real.cos (((k * (m₀ : ℤ) : ℤ) : ℝ) * θ)) = 0 ∧
          (∫ θ in (0 : ℝ)..2 * Real.pi, transUr Ux Uy θ * Real.sin (((k * (m₀ : ℤ) : ℤ) : ℝ) * θ)) = 0 ∧
          (∫ θ in (0 : ℝ)..2 * Real.pi, transUt Ux Uy θ * Real.cos (((k * (m₀ : ℤ) : ℤ) : ℝ) * θ)) = 0 ∧
          (∫ θ in (0 : ℝ)..2 * Real.pi, transUt Ux Uy θ * Real.sin (((k * (m₀ : ℤ) : ℤ) : ℝ) * θ)) = 0) ∧
        (∫ θ in (0 : ℝ)..2 * Real.pi, ((transUr Ux Uy θ) ^ 2 + (transUt Ux Uy θ) ^ 2)) =
          2 * Real.pi * (Ux ^ 2 + Uy ^ 2) ∧
        (∀ θ : ℝ,
          HasDerivAt (transUr Ux Uy) (transUt Ux Uy θ) θ ∧
          HasDerivAt (transUt Ux Uy) (-transUr Ux Uy θ) θ ∧
          cylAngDissIntegrand (transUr Ux Uy) (transUt Ux Uy) (fun _ => 0)
            (transUt Ux Uy) (fun s => -transUr Ux Uy s) (fun _ => 0) θ = 0) ∧
        cylModeAngForm 1
          ((1 / 2 : ℂ) * ((Ux : ℂ) - Complex.I * (Uy : ℂ)))
          ((Complex.I / 2 : ℂ) * ((Ux : ℂ) - Complex.I * (Uy : ℂ))) 0 = 0) ∧
      ((∀ θ : ℝ,
          (∀ i : Fin 3, HasDerivAt (fun s => polarEr s i) (polarEt θ i) θ) ∧
          vecDot (polarEt θ) (polarEt θ) = 1) ∧
        (1 / (2 * Real.pi)) * (∫ θ in (0 : ℝ)..2 * Real.pi, vecDot (polarEt θ) (polarEt θ)) = 1)) ∧
    -- Part 89(c): Smooth Cartesian S-symmetry characterization
    ((sSymMat3ᵀ * sSymMat3 = 1 ∧ sSymMat3 * sSymMat3 = 1 ∧ sSymMat3.det = 1) ∧
      (∀ (A : Mat3) (u : Vec3),
        vortVec (sSymMat3 * A * sSymMat3) = sSymMat3 *ᵥ vortVec A ∧
        vecDot (sSymMat3 *ᵥ u) (vortVec (sSymMat3 * A * sSymMat3)) = vecDot u (vortVec A)) ∧
      (∀ v : Vec3, (1 / 2 : ℝ) • (v + sSymMat3 *ᵥ v) = ![v 0, 0, 0]) ∧
      ((∀ x u : Vec3, vecCross (sSymMat3 *ᵥ x) (sSymMat3 *ᵥ u) = sSymMat3 *ᵥ vecCross x u) ∧
        (∀ (φ : ℝ) (x u : Vec3),
          vecCross (rotZMat3 φ *ᵥ x) (rotZMat3 φ *ᵥ u) = rotZMat3 φ *ᵥ vecCross x u) ∧
        (∀ m₀ : ℕ, 2 ≤ m₀ → ∀ v : Vec3,
          sSymMat3 *ᵥ v = v → rotZMat3 (2 * Real.pi / (m₀ : ℝ)) *ᵥ v = v → v = 0) ∧
        (let v₁ : Vec3 := ![1, 0, 0]
         v₁ ≠ 0 ∧ sSymMat3 *ᵥ v₁ = v₁ ∧ rotZMat3 (2 * Real.pi / (1 : ℕ)) *ᵥ v₁ = v₁)) ∧
      (∀ m θ ωt : ℝ,
        (1 / 2 : ℝ) * (Real.cos (m * θ - ωt) + Real.cos (-m * θ - ωt)) =
          Real.cos ωt * Real.cos (m * θ) ∧
        (1 / 2 : ℝ) * (Real.cos (m * θ - ωt) - Real.cos (-m * θ - ωt)) =
          Real.sin ωt * Real.sin (m * θ))) ∧
    -- Part 89(d): Off-axis core translation dilution law
    ((∀ r₀ δ : ℝ, 0 < r₀ → 0 < δ →
        let α := δ / r₀
        α < Real.pi →
        (offAxisCoreBump α α = 0 ∧
          offAxisCoreBump α (-α) = 0 ∧
          offAxisCoreBumpDeriv α α = 0 ∧
          offAxisCoreBumpDeriv α (-α) = 0 ∧
          (∀ θ : ℝ, HasDerivAt (offAxisCoreBump α) (offAxisCoreBumpDeriv α θ) θ)) ∧
        (∫ θ in (-α)..α, (offAxisCoreBump α θ) ^ 2) = (3 / 4 : ℝ) * α ∧
        (∫ θ in (-α)..α, (offAxisCoreBumpDeriv α θ) ^ 2) = Real.pi ^ 2 / (4 * α) ∧
        (let mEffSq := (Real.pi ^ 2 / (4 * α)) / ((3 / 4 : ℝ) * α)
         mEffSq = (Real.pi ^ 2 / 3) * (r₀ / δ) ^ 2 ∧
         mEffSq / r₀ ^ 2 = Real.pi ^ 2 / (3 * δ ^ 2) ∧
         ∀ m : ℕ,
           ((m : ℝ) ^ 2 / r₀ ^ 2) / (Real.pi ^ 2 / (3 * δ ^ 2)) =
             (3 * (m : ℝ) ^ 2 * δ ^ 2 / Real.pi ^ 2) * r₀⁻¹ ^ 2) ∧
        (∀ m : ℕ, 1 ≤ m →
          let cm := ∫ θ in (-α)..α, offAxisCoreBump α θ * Real.cos ((m : ℝ) * θ)
          ((m : ℝ) * α ≠ Real.pi →
            cm = Real.pi ^ 2 * Real.sin ((m : ℝ) * α) /
              ((m : ℝ) * (Real.pi ^ 2 - (m : ℝ) ^ 2 * α ^ 2))) ∧
          ((m : ℝ) * α = Real.pi → cm = α / 2) ∧
          ((m : ℝ) * α ≤ Real.pi / 2 → 2 * α / Real.pi ≤ cm) ∧
          |cm| ≤ α ∧
          (cm ^ 2 / Real.pi) / ((3 / 4 : ℝ) * α) ≤ 4 * δ / (3 * Real.pi * r₀))) ∧
      (∀ (δ : ℝ) (m : ℕ), 0 < δ →
        Tendsto (fun r : ℝ => ((m : ℝ) ^ 2 / r ^ 2) / (Real.pi ^ 2 / (3 * δ ^ 2))) atTop (nhds 0) ∧
        Tendsto (fun r : ℝ => 4 * δ / (3 * Real.pi * r)) atTop (nhds 0))) :=
  ⟨thm89_part_a, thm89_part_b, thm89_part_c, thm89_part_d⟩

-- ============================================================================
-- Section 5: Theorem 90 — Finite-Cylinder Flux Reconciliation, Unbounded
--            Tube Energy Quarantine, Local Axis-Pressure, & Harmonic Override
-- ============================================================================

private lemma continuousOn_nonneg_zero_of_integral_zero {a b : ℝ} {g : ℝ → ℝ}
    (hab : a < b) (hcont : ContinuousOn g (Set.Icc a b))
    (hnn : ∀ x ∈ Set.Icc a b, 0 ≤ g x)
    (hint0 : (∫ x in a..b, g x) = 0) :
    ∀ x ∈ Set.Icc a b, g x = 0 := by
  intro x₀ hx₀
  by_contra hne
  have hpos : 0 < g x₀ := lt_of_le_of_ne (hnn x₀ hx₀) (Ne.symm hne)
  have hcw := hcont x₀ hx₀
  rw [Metric.continuousWithinAt_iff] at hcw
  obtain ⟨δ, hδpos, hδ⟩ := hcw (g x₀ / 2) (by linarith)
  let c : ℝ := max a (x₀ - δ / 2)
  let d : ℝ := min b (x₀ + δ / 2)
  have hac : a ≤ c := le_max_left _ _
  have hdb : d ≤ b := min_le_left _ _
  have hcd : c < d := by
    dsimp only [c, d]
    rw [lt_min_iff, max_lt_iff, max_lt_iff]
    exact ⟨⟨hab, by linarith [hx₀.2]⟩, ⟨by linarith [hx₀.1], by linarith⟩⟩
  have hge_sub : ∀ x ∈ Set.Icc c d, g x₀ / 2 ≤ g x := by
    intro x hx
    have hxin : x ∈ Set.Icc a b := ⟨le_trans hac hx.1, le_trans hx.2 hdb⟩
    have hdist : dist x x₀ < δ := by
      rw [Real.dist_eq, abs_lt]
      have h1 : x₀ - δ / 2 ≤ x := le_trans (le_max_right _ _) hx.1
      have h2 : x ≤ x₀ + δ / 2 := le_trans hx.2 (min_le_right _ _)
      exact ⟨by linarith, by linarith⟩
    have hg := hδ hxin hdist
    rw [Real.dist_eq, abs_lt] at hg
    linarith
  have hi_ac : IntervalIntegrable g volume a c :=
    (hcont.mono (Set.Icc_subset_Icc_right (le_trans (le_of_lt hcd) hdb))).intervalIntegrable_of_Icc hac
  have hi_cd : IntervalIntegrable g volume c d :=
    (hcont.mono (Set.Icc_subset_Icc hac hdb)).intervalIntegrable_of_Icc (le_of_lt hcd)
  have hi_db : IntervalIntegrable g volume d b :=
    (hcont.mono (Set.Icc_subset_Icc_left (le_trans hac (le_of_lt hcd)))).intervalIntegrable_of_Icc hdb
  have hi_ad : IntervalIntegrable g volume a d := hi_ac.trans hi_cd
  have hsplit : (∫ x in a..b, g x) = (∫ x in a..c, g x) + (∫ x in c..d, g x) + (∫ x in d..b, g x) := by
    rw [← intervalIntegral.integral_add_adjacent_intervals hi_ad hi_db,
      ← intervalIntegral.integral_add_adjacent_intervals hi_ac hi_cd]
  have h1 : 0 ≤ ∫ x in a..c, g x :=
    intervalIntegral.integral_nonneg hac fun x hx =>
      hnn x ⟨hx.1, le_trans hx.2 (le_trans (le_of_lt hcd) hdb)⟩
  have h3 : 0 ≤ ∫ x in d..b, g x :=
    intervalIntegral.integral_nonneg hdb fun x hx =>
      hnn x ⟨le_trans (le_trans hac (le_of_lt hcd)) hx.1, hx.2⟩
  have h2 : (d - c) * (g x₀ / 2) ≤ ∫ x in c..d, g x := by
    have hmono := intervalIntegral.integral_mono_on (le_of_lt hcd)
      intervalIntegrable_const hi_cd hge_sub
    rwa [intervalIntegral.integral_const, smul_eq_mul] at hmono
  have hstrict : 0 < (d - c) * (g x₀ / 2) := mul_pos (sub_pos.mpr hcd) (by linarith)
  linarith

private lemma thm90_part_a :
    -- (a1) General finite-cylinder reconciliation & global no-pure-inflow corollary
    (∀ (R Z : ℝ) (u_r F_r u_z u_z_z : ℝ → ℝ → ℝ),
      0 < R → 0 < Z →
      ContinuousOn (fun r => r * ∫ z in (-Z)..Z, u_r r z) (Set.Icc (0 : ℝ) R) →
      ContinuousOn (fun ρ => ρ * (u_z ρ Z - u_z ρ (-Z))) (Set.Icc (0 : ℝ) R) →
      (∀ r ∈ Set.Ioc (0 : ℝ) R,
        HasDerivAt (fun ρ => ρ * ∫ z in (-Z)..Z, u_r ρ z) (∫ z in (-Z)..Z, F_r r z) r ∧
        (∀ z ∈ Set.uIcc (-Z) Z, F_r r z + r * u_z_z r z = 0) ∧
        (∀ z ∈ Set.uIcc (-Z) Z, HasDerivAt (u_z r) (u_z_z r z) z) ∧
        ContinuousOn (u_z_z r) (Set.Icc (-Z) Z) ∧
        ContinuousOn (u_r r) (Set.Icc (-Z) Z)) →
      (∀ r ∈ Set.Icc (0 : ℝ) R,
        (∫ z in (-Z)..Z, r * (max (u_r r z) 0 - max (-u_r r z) 0)) =
          -(∫ ρ in (0 : ℝ)..r, ρ * (u_z ρ Z - u_z ρ (-Z)))) ∧
      (∀ r ∈ Set.Icc (0 : ℝ) R,
        (∀ ρ ∈ Set.Icc (0 : ℝ) r, u_z ρ Z = u_z ρ (-Z)) →
        (∫ z in (-Z)..Z, r * max (u_r r z) 0) = (∫ z in (-Z)..Z, r * max (-u_r r z) 0) ∧
        (0 < r → (∀ z ∈ Set.Icc (-Z) Z, u_r r z ≤ 0) → ∀ z ∈ Set.Icc (-Z) Z, u_r r z = 0))) ∧
    -- (a2) Explicit smooth bounded local pure-inflow realization (localPureInflowUr / Uz)
    ((∀ r z : ℝ,
        HasDerivAt (fun ρ => ρ * localPureInflowUr ρ z)
          (-2 * r * (1 - r ^ 2) * Real.cos z * Real.exp (-(r ^ 2))) r ∧
        HasDerivAt (fun ζ => localPureInflowUz r ζ)
          (2 * (1 - r ^ 2) * Real.cos z * Real.exp (-(r ^ 2))) z ∧
        (-2 * r * (1 - r ^ 2) * Real.cos z * Real.exp (-(r ^ 2))) +
          r * (2 * (1 - r ^ 2) * Real.cos z * Real.exp (-(r ^ 2))) = 0) ∧
      (∀ r : ℝ, 0 < r →
        (∀ z ∈ Set.Icc (-(Real.pi / 2)) (Real.pi / 2), localPureInflowUr r z ≤ 0) ∧
        (∫ z in (-(Real.pi / 2))..(Real.pi / 2), r * max (localPureInflowUr r z) 0) = 0 ∧
        (∫ z in (-(Real.pi / 2))..(Real.pi / 2), r * max (-localPureInflowUr r z) 0) =
          2 * r ^ 2 * Real.exp (-(r ^ 2)) ∧
        0 < 2 * r ^ 2 * Real.exp (-(r ^ 2)) ∧
        (∫ ρ in (0 : ℝ)..r,
          ρ * (localPureInflowUz ρ (Real.pi / 2) - localPureInflowUz ρ (-(Real.pi / 2)))) =
          2 * r ^ 2 * Real.exp (-(r ^ 2))) ∧
      (∀ r : ℝ, 0 < r →
        (∀ ρ : ℝ, localPureInflowUz ρ Real.pi = 0 ∧ localPureInflowUz ρ (-Real.pi) = 0) ∧
        (∫ z in (-Real.pi)..Real.pi, r * max (localPureInflowUr r z) 0) =
          2 * r ^ 2 * Real.exp (-(r ^ 2)) ∧
        (∫ z in (-Real.pi)..Real.pi, r * max (-localPureInflowUr r z) 0) =
          2 * r ^ 2 * Real.exp (-(r ^ 2)))) := by
  refine ⟨?_, ⟨?_, ?_, ?_⟩⟩
  · intro R Z u_r F_r u_z u_z_z _hR hZ hFcont hEndCont hloc
    have hZle : -Z ≤ Z := by linarith
    have hderiv_eq : ∀ ρ ∈ Set.Ioc (0 : ℝ) R,
        (∫ z in (-Z)..Z, F_r ρ z) = -(ρ * (u_z ρ Z - u_z ρ (-Z))) := by
      intro ρ hρ
      obtain ⟨_, hdiv, hduz, hcuzz, _⟩ := hloc ρ hρ
      have hcongr : (∫ z in (-Z)..Z, F_r ρ z) = ∫ z in (-Z)..Z, -(ρ * u_z_z ρ z) :=
        intervalIntegral.integral_congr fun z hz => by linarith [hdiv z hz]
      rw [hcongr, intervalIntegral.integral_neg, intervalIntegral.integral_const_mul,
        intervalIntegral.integral_eq_sub_of_hasDerivAt hduz
          (hcuzz.intervalIntegrable_of_Icc hZle)]
    have hrec : ∀ r ∈ Set.Icc (0 : ℝ) R,
        (∫ z in (-Z)..Z, r * (max (u_r r z) 0 - max (-u_r r z) 0)) =
          -(∫ ρ in (0 : ℝ)..r, ρ * (u_z ρ Z - u_z ρ (-Z))) := by
      intro r hr
      have hpoint : ∀ z : ℝ, max (u_r r z) 0 - max (-u_r r z) 0 = u_r r z := fun z => by
        by_cases h : 0 ≤ u_r r z
        · rw [max_eq_left h, max_eq_right (by linarith)]; ring
        · rw [max_eq_right (le_of_not_ge h), max_eq_left (by linarith)]; ring
      simp_rw [hpoint, intervalIntegral.integral_const_mul]
      have hEndNeg : ContinuousOn (fun ρ => -(ρ * (u_z ρ Z - u_z ρ (-Z)))) (Set.Icc (0 : ℝ) R) :=
        hEndCont.neg
      have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le hr.1
        (hFcont.mono (Set.Icc_subset_Icc_right hr.2))
        (fun ρ hρ => by
          have hρ' : ρ ∈ Set.Ioc (0 : ℝ) R := ⟨hρ.1, le_trans (le_of_lt hρ.2) hr.2⟩
          have hd := (hloc ρ hρ').1
          rwa [hderiv_eq ρ hρ'] at hd)
        ((hEndNeg.mono (Set.Icc_subset_Icc_right hr.2)).intervalIntegrable_of_Icc hr.1)
      rw [intervalIntegral.integral_neg] at hftc
      simp only [zero_mul, sub_zero] at hftc
      exact hftc.symm
    refine ⟨hrec, ?_⟩
    intro r hr hper
    have hrec_r := hrec r hr
    have hzero_end : (∫ ρ in (0 : ℝ)..r, ρ * (u_z ρ Z - u_z ρ (-Z))) = 0 := by
      have hcongr : (∫ ρ in (0 : ℝ)..r, ρ * (u_z ρ Z - u_z ρ (-Z))) = ∫ _ρ in (0 : ℝ)..r, (0 : ℝ) :=
        intervalIntegral.integral_congr fun ρ hρ => by
          rw [Set.uIcc_of_le hr.1] at hρ
          rw [hper ρ hρ, sub_self, mul_zero]
      rw [hcongr, intervalIntegral.integral_zero]
    rw [hzero_end, neg_zero] at hrec_r
    rcases eq_or_lt_of_le hr.1 with rfl | hrpos
    · refine ⟨by simp, fun h => absurd h (lt_irrefl _)⟩
    · have hcur : ContinuousOn (u_r r) (Set.Icc (-Z) Z) := (hloc r ⟨hrpos, hr.2⟩).2.2.2.2
      have hcur_neg : ContinuousOn (fun z => -u_r r z) (Set.Icc (-Z) Z) := hcur.neg
      have hmax_pos_eq : (fun z => max (u_r r z) 0) = fun z => (u_r r z + |u_r r z|) / 2 := by
        funext z
        rcases le_total (u_r r z) 0 with h | h
        · rw [max_eq_right h, abs_of_nonpos h]; ring
        · rw [max_eq_left h, abs_of_nonneg h]; ring
      have hmax_neg_eq : (fun z => max (-u_r r z) 0) = fun z => (-u_r r z + |-u_r r z|) / 2 := by
        funext z
        rcases le_total (-u_r r z) 0 with h | h
        · rw [max_eq_right h, abs_of_nonpos h]; ring
        · rw [max_eq_left h, abs_of_nonneg h]; ring
      have hmax_pos_cont : ContinuousOn (fun z => max (u_r r z) 0) (Set.Icc (-Z) Z) := by
        rw [hmax_pos_eq]
        exact (hcur.add hcur.abs).div_const 2
      have hmax_neg_cont : ContinuousOn (fun z => max (-u_r r z) 0) (Set.Icc (-Z) Z) := by
        rw [hmax_neg_eq]
        exact (hcur_neg.add hcur_neg.abs).div_const 2
      have hip : IntervalIntegrable (fun z => r * max (u_r r z) 0) volume (-Z) Z :=
        (continuousOn_const.mul hmax_pos_cont).intervalIntegrable_of_Icc hZle
      have him : IntervalIntegrable (fun z => r * max (-u_r r z) 0) volume (-Z) Z :=
        (continuousOn_const.mul hmax_neg_cont).intervalIntegrable_of_Icc hZle
      have hsplit : (∫ z in (-Z)..Z, r * (max (u_r r z) 0 - max (-u_r r z) 0)) =
          (∫ z in (-Z)..Z, r * max (u_r r z) 0) - (∫ z in (-Z)..Z, r * max (-u_r r z) 0) := by
        have heq : (fun z => r * (max (u_r r z) 0 - max (-u_r r z) 0)) =
            fun z => r * max (u_r r z) 0 - r * max (-u_r r z) 0 := by funext z; ring
        rw [heq, intervalIntegral.integral_sub hip him]
      have hbal : (∫ z in (-Z)..Z, r * max (u_r r z) 0) =
          (∫ z in (-Z)..Z, r * max (-u_r r z) 0) := by linarith
      refine ⟨hbal, ?_⟩
      intro _ hpure z hz
      have hpos0 : (∫ w in (-Z)..Z, r * max (u_r r w) 0) = 0 := by
        have hcongr : (∫ w in (-Z)..Z, r * max (u_r r w) 0) = ∫ _w in (-Z)..Z, (0 : ℝ) :=
          intervalIntegral.integral_congr fun w hw => by
            rw [Set.uIcc_of_le hZle] at hw
            rw [max_eq_right (hpure w hw), mul_zero]
        rw [hcongr, intervalIntegral.integral_zero]
      have hneg0 : (∫ w in (-Z)..Z, -u_r r w) = 0 := by
        have h1 : (∫ w in (-Z)..Z, r * max (-u_r r w) 0) = 0 := by linarith
        have hcongr : (∫ w in (-Z)..Z, r * max (-u_r r w) 0) = r * ∫ w in (-Z)..Z, -u_r r w := by
          rw [← intervalIntegral.integral_const_mul]
          refine intervalIntegral.integral_congr fun w hw => ?_
          rw [Set.uIcc_of_le hZle] at hw
          rw [max_eq_left (by linarith [hpure w hw])]
        rw [hcongr] at h1
        exact (mul_eq_zero.mp h1).resolve_left (ne_of_gt hrpos)
      have hzero := continuousOn_nonneg_zero_of_integral_zero (by linarith : -Z < Z)
        hcur_neg (fun w hw => by linarith [hpure w hw]) hneg0 z hz
      linarith
  · intro r z
    refine ⟨?_, ?_, by ring⟩
    · have heq : (fun ρ => ρ * localPureInflowUr ρ z) =
          fun ρ => (-Real.cos z) * (ρ ^ 2 * Real.exp (-(ρ ^ 2))) := by
        funext ρ; unfold localPureInflowUr; ring
      rw [heq]
      have h1 := hasDerivAt_pow 2 r
      have h2 := h1.neg.exp
      refine ((h1.mul h2).const_mul (-Real.cos z)).congr_deriv ?_
      simp only [Pi.neg_apply]; push_cast; ring
    · unfold localPureInflowUz
      refine ((Real.hasDerivAt_sin z).const_mul (2 * (1 - r ^ 2)) |>.mul_const
        (Real.exp (-(r ^ 2)))).congr_deriv ?_
      ring
  · intro r hr
    have hcos_int : ∀ a b : ℝ, (∫ z in a..b, Real.cos z) = Real.sin b - Real.sin a := fun a b =>
      intervalIntegral.integral_eq_sub_of_hasDerivAt (fun z _ => Real.hasDerivAt_sin z)
        (Real.continuous_cos.intervalIntegrable a b)
    have hpure : ∀ z ∈ Set.Icc (-(Real.pi / 2)) (Real.pi / 2), localPureInflowUr r z ≤ 0 := by
      intro z hz
      unfold localPureInflowUr
      have hc : 0 ≤ Real.cos z := Real.cos_nonneg_of_mem_Icc hz
      have he : 0 < Real.exp (-(r ^ 2)) := Real.exp_pos _
      nlinarith [mul_nonneg (le_of_lt hr) hc]
    refine ⟨hpure, ?_, ?_, by positivity, ?_⟩
    · have hcongr : (∫ z in (-(Real.pi / 2))..(Real.pi / 2), r * max (localPureInflowUr r z) 0) =
          ∫ _z in (-(Real.pi / 2))..(Real.pi / 2), (0 : ℝ) :=
        intervalIntegral.integral_congr fun z hz => by
          rw [Set.uIcc_of_le (by linarith [Real.pi_pos])] at hz
          rw [max_eq_right (hpure z hz), mul_zero]
      rw [hcongr, intervalIntegral.integral_zero]
    · have hcongr : (∫ z in (-(Real.pi / 2))..(Real.pi / 2), r * max (-localPureInflowUr r z) 0) =
          (r ^ 2 * Real.exp (-(r ^ 2))) * ∫ z in (-(Real.pi / 2))..(Real.pi / 2), Real.cos z := by
        rw [← intervalIntegral.integral_const_mul]
        refine intervalIntegral.integral_congr fun z hz => ?_
        rw [Set.uIcc_of_le (by linarith [Real.pi_pos])] at hz
        rw [max_eq_left (by linarith [hpure z hz])]
        unfold localPureInflowUr; ring
      rw [hcongr, hcos_int]
      simp [Real.sin_neg, Real.sin_pi_div_two]; ring
    · let F : ℝ → ℝ := fun ρ => 2 * ρ ^ 2 * Real.exp (-(ρ ^ 2))
      have hF : ∀ ρ ∈ Set.uIcc (0 : ℝ) r,
          HasDerivAt F
            (ρ * (localPureInflowUz ρ (Real.pi / 2) - localPureInflowUz ρ (-(Real.pi / 2)))) ρ := by
        intro ρ _
        have h1 := (hasDerivAt_pow 2 ρ).const_mul (2 : ℝ)
        have h2 := (hasDerivAt_pow 2 ρ).neg.exp
        refine (h1.mul h2).congr_deriv ?_
        unfold localPureInflowUz
        simp [Real.sin_neg, Real.sin_pi_div_two]
        ring
      have hint : IntervalIntegrable
          (fun ρ : ℝ => ρ * (localPureInflowUz ρ (Real.pi / 2) - localPureInflowUz ρ (-(Real.pi / 2))))
          volume 0 r := by
        unfold localPureInflowUz
        exact (by fun_prop : Continuous fun ρ : ℝ =>
          ρ * (2 * (1 - ρ ^ 2) * Real.sin (Real.pi / 2) * Real.exp (-(ρ ^ 2)) -
            2 * (1 - ρ ^ 2) * Real.sin (-(Real.pi / 2)) * Real.exp (-(ρ ^ 2)))).intervalIntegrable 0 r
      rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hF hint]
      dsimp only [F]; ring
  · intro r hr
    have hcos_int : ∀ a b : ℝ, (∫ z in a..b, Real.cos z) = Real.sin b - Real.sin a := fun a b =>
      intervalIntegral.integral_eq_sub_of_hasDerivAt (fun z _ => Real.hasDerivAt_sin z)
        (Real.continuous_cos.intervalIntegrable a b)
    have hcos_neg_L : ∀ z ∈ Set.Icc (-Real.pi) (-(Real.pi / 2)), Real.cos z ≤ 0 := by
      intro z hz
      have h1 : Real.cos (-z) = Real.cos z := Real.cos_neg z
      rw [← h1]
      exact Real.cos_nonpos_of_pi_div_two_le_of_le (by linarith [hz.2])
        (by linarith [hz.1, Real.pi_pos])
    have hcos_neg_R : ∀ z ∈ Set.Icc (Real.pi / 2) Real.pi, Real.cos z ≤ 0 := fun z hz =>
      Real.cos_nonpos_of_pi_div_two_le_of_le hz.1 (by linarith [hz.2, Real.pi_pos])
    have hcos_pos_M : ∀ z ∈ Set.Icc (-(Real.pi / 2)) (Real.pi / 2), 0 ≤ Real.cos z :=
      fun z hz => Real.cos_nonneg_of_mem_Icc hz
    have hcont_pos : Continuous (fun z : ℝ => r * max (localPureInflowUr r z) 0) := by
      unfold localPureInflowUr; fun_prop
    have hcont_neg : Continuous (fun z : ℝ => r * max (-localPureInflowUr r z) 0) := by
      unfold localPureInflowUr; fun_prop
    refine ⟨fun ρ => ⟨by simp [localPureInflowUz, Real.sin_pi],
        by simp [localPureInflowUz, Real.sin_neg, Real.sin_pi]⟩, ?_, ?_⟩
    · have hsp1 := (intervalIntegral.integral_add_adjacent_intervals
        (hcont_pos.intervalIntegrable (μ := volume) (-Real.pi) (-(Real.pi / 2)))
        (hcont_pos.intervalIntegrable (μ := volume) (-(Real.pi / 2)) (Real.pi / 2))).symm
      have hsp2 := (intervalIntegral.integral_add_adjacent_intervals
        (hcont_pos.intervalIntegrable (μ := volume) (-Real.pi) (Real.pi / 2))
        (hcont_pos.intervalIntegrable (μ := volume) (Real.pi / 2) Real.pi)).symm
      rw [hsp2, hsp1]
      have hL : (∫ z in (-Real.pi)..(-(Real.pi / 2)), r * max (localPureInflowUr r z) 0) =
          r ^ 2 * Real.exp (-(r ^ 2)) := by
        have hc : (∫ z in (-Real.pi)..(-(Real.pi / 2)), r * max (localPureInflowUr r z) 0) =
            -(r ^ 2 * Real.exp (-(r ^ 2))) * ∫ z in (-Real.pi)..(-(Real.pi / 2)), Real.cos z := by
          rw [← intervalIntegral.integral_const_mul]
          refine intervalIntegral.integral_congr fun z hz => ?_
          rw [Set.uIcc_of_le (by linarith [Real.pi_pos])] at hz
          have hu : 0 ≤ localPureInflowUr r z := by
            unfold localPureInflowUr
            have he := Real.exp_pos (-(r ^ 2))
            have hcn := hcos_neg_L z hz
            nlinarith [mul_nonpos_of_nonneg_of_nonpos (le_of_lt hr) hcn]
          rw [max_eq_left hu]; unfold localPureInflowUr; ring
        rw [hc, hcos_int]; simp [Real.sin_neg, Real.sin_pi, Real.sin_pi_div_two]
      have hM : (∫ z in (-(Real.pi / 2))..(Real.pi / 2), r * max (localPureInflowUr r z) 0) = 0 := by
        have hc : (∫ z in (-(Real.pi / 2))..(Real.pi / 2), r * max (localPureInflowUr r z) 0) =
            ∫ _z in (-(Real.pi / 2))..(Real.pi / 2), (0 : ℝ) :=
          intervalIntegral.integral_congr fun z hz => by
            rw [Set.uIcc_of_le (by linarith [Real.pi_pos])] at hz
            have hu : localPureInflowUr r z ≤ 0 := by
              unfold localPureInflowUr
              have he := Real.exp_pos (-(r ^ 2))
              have hcp := hcos_pos_M z hz
              nlinarith [mul_nonneg (le_of_lt hr) hcp]
            rw [max_eq_right hu, mul_zero]
        rw [hc, intervalIntegral.integral_zero]
      have hR : (∫ z in (Real.pi / 2)..Real.pi, r * max (localPureInflowUr r z) 0) =
          r ^ 2 * Real.exp (-(r ^ 2)) := by
        have hc : (∫ z in (Real.pi / 2)..Real.pi, r * max (localPureInflowUr r z) 0) =
            -(r ^ 2 * Real.exp (-(r ^ 2))) * ∫ z in (Real.pi / 2)..Real.pi, Real.cos z := by
          rw [← intervalIntegral.integral_const_mul]
          refine intervalIntegral.integral_congr fun z hz => ?_
          rw [Set.uIcc_of_le (by linarith [Real.pi_pos])] at hz
          have hu : 0 ≤ localPureInflowUr r z := by
            unfold localPureInflowUr
            have he := Real.exp_pos (-(r ^ 2))
            have hcn := hcos_neg_R z hz
            nlinarith [mul_nonpos_of_nonneg_of_nonpos (le_of_lt hr) hcn]
          rw [max_eq_left hu]; unfold localPureInflowUr; ring
        rw [hc, hcos_int]; simp [Real.sin_pi, Real.sin_pi_div_two]
      rw [hL, hM, hR]; ring
    · have hsp1 := (intervalIntegral.integral_add_adjacent_intervals
        (hcont_neg.intervalIntegrable (μ := volume) (-Real.pi) (-(Real.pi / 2)))
        (hcont_neg.intervalIntegrable (μ := volume) (-(Real.pi / 2)) (Real.pi / 2))).symm
      have hsp2 := (intervalIntegral.integral_add_adjacent_intervals
        (hcont_neg.intervalIntegrable (μ := volume) (-Real.pi) (Real.pi / 2))
        (hcont_neg.intervalIntegrable (μ := volume) (Real.pi / 2) Real.pi)).symm
      rw [hsp2, hsp1]
      have hL : (∫ z in (-Real.pi)..(-(Real.pi / 2)), r * max (-localPureInflowUr r z) 0) = 0 := by
        have hc : (∫ z in (-Real.pi)..(-(Real.pi / 2)), r * max (-localPureInflowUr r z) 0) =
            ∫ _z in (-Real.pi)..(-(Real.pi / 2)), (0 : ℝ) :=
          intervalIntegral.integral_congr fun z hz => by
            rw [Set.uIcc_of_le (by linarith [Real.pi_pos])] at hz
            have hu : -localPureInflowUr r z ≤ 0 := by
              unfold localPureInflowUr
              have he := Real.exp_pos (-(r ^ 2))
              have hcn := hcos_neg_L z hz
              nlinarith [mul_nonpos_of_nonneg_of_nonpos (le_of_lt hr) hcn]
            rw [max_eq_right hu, mul_zero]
        rw [hc, intervalIntegral.integral_zero]
      have hM : (∫ z in (-(Real.pi / 2))..(Real.pi / 2), r * max (-localPureInflowUr r z) 0) =
          2 * r ^ 2 * Real.exp (-(r ^ 2)) := by
        have hc : (∫ z in (-(Real.pi / 2))..(Real.pi / 2), r * max (-localPureInflowUr r z) 0) =
            (r ^ 2 * Real.exp (-(r ^ 2))) * ∫ z in (-(Real.pi / 2))..(Real.pi / 2), Real.cos z := by
          rw [← intervalIntegral.integral_const_mul]
          refine intervalIntegral.integral_congr fun z hz => ?_
          rw [Set.uIcc_of_le (by linarith [Real.pi_pos])] at hz
          have hu : 0 ≤ -localPureInflowUr r z := by
            unfold localPureInflowUr
            have he := Real.exp_pos (-(r ^ 2))
            have hcp := hcos_pos_M z hz
            nlinarith [mul_nonneg (le_of_lt hr) hcp]
          rw [max_eq_left hu]; unfold localPureInflowUr; ring
        rw [hc, hcos_int]; simp [Real.sin_neg, Real.sin_pi_div_two]; ring
      have hR : (∫ z in (Real.pi / 2)..Real.pi, r * max (-localPureInflowUr r z) 0) = 0 := by
        have hc : (∫ z in (Real.pi / 2)..Real.pi, r * max (-localPureInflowUr r z) 0) =
            ∫ _z in (Real.pi / 2)..Real.pi, (0 : ℝ) :=
          intervalIntegral.integral_congr fun z hz => by
            rw [Set.uIcc_of_le (by linarith [Real.pi_pos])] at hz
            have hu : -localPureInflowUr r z ≤ 0 := by
              unfold localPureInflowUr
              have he := Real.exp_pos (-(r ^ 2))
              have hcn := hcos_neg_R z hz
              nlinarith [mul_nonpos_of_nonneg_of_nonpos (le_of_lt hr) hcn]
            rw [max_eq_right hu, mul_zero]
        rw [hc, intervalIntegral.integral_zero]
      rw [hL, hM, hR]; ring

private lemma thm90_part_b :
    -- (b1) Burgers–Lundgren linear-strain cylinder kinetic energy & viscous dissipation quarantine
    ((∀ (c ν R : ℝ), 0 < R →
        (∫ r in (0 : ℝ)..R, ∫ z in (-R)..R, blCylEnergyDensity c r z) =
          (11 * Real.pi / 6) * c ^ 2 * R ^ 5 ∧
        (∫ r in (0 : ℝ)..R, ∫ _z in (-R)..R, ν * 2 * Real.pi * r * (6 * c ^ 2)) =
          12 * Real.pi * ν * c ^ 2 * R ^ 3 ∧
        (∀ u_θ : ℝ → ℝ → ℝ,
          ContinuousOn (fun p : ℝ × ℝ => u_θ p.1 p.2) (Set.Icc (0 : ℝ) R ×ˢ Set.Icc (-R) R) →
          ContinuousOn (fun r => ∫ z in (-R)..R, Real.pi * r * (u_θ r z) ^ 2) (Set.Icc (0 : ℝ) R) →
          (11 * Real.pi / 6) * c ^ 2 * R ^ 5 ≤
            ∫ r in (0 : ℝ)..R, ∫ z in (-R)..R,
              (blCylEnergyDensity c r z + Real.pi * r * (u_θ r z) ^ 2))) ∧
      (∀ (c ν : ℝ), c ≠ 0 → 0 < ν →
        Tendsto (fun R : ℝ => (11 * Real.pi / 6) * c ^ 2 * R ^ 5) atTop atTop ∧
        Tendsto (fun R : ℝ => 12 * Real.pi * ν * c ^ 2 * R ^ 3) atTop atTop)) ∧
    -- (b2) Punctured 1/r inflow quarantine (diverges as R → +∞ AND as r₀ → 0⁺)
    ((∀ (r₀ R Pe ν : ℝ), 0 < r₀ → r₀ < R →
        (∫ r in r₀..R, Real.pi * r * (Pe * ν / r) ^ 2) =
          Real.pi * (Pe * ν) ^ 2 * Real.log (R / r₀)) ∧
      (∀ (r₀ Pe ν : ℝ), 0 < r₀ → Pe * ν ≠ 0 →
        Tendsto (fun R : ℝ => Real.pi * (Pe * ν) ^ 2 * Real.log (R / r₀)) atTop atTop) ∧
      (∀ (R Pe ν : ℝ), 0 < R → Pe * ν ≠ 0 →
        Tendsto (fun r₀ : ℝ => Real.pi * (Pe * ν) ^ 2 * Real.log (R / r₀))
          (nhdsWithin 0 (Set.Ioi 0)) atTop)) := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩
  · intro c ν R hR
    have hRle : -R ≤ R := by linarith
    have hinner_E : ∀ r : ℝ,
        (∫ z in (-R)..R, blCylEnergyDensity c r z) =
          Real.pi * c ^ 2 * (2 * R * r ^ 3 + (8 / 3 : ℝ) * R ^ 3 * r) := by
      intro r
      let F : ℝ → ℝ := fun z =>
        Real.pi * r * (c ^ 2 * r ^ 2 * z + (4 / 3 : ℝ) * c ^ 2 * z ^ 3)
      have hF : ∀ z ∈ Set.uIcc (-R) R, HasDerivAt F (blCylEnergyDensity c r z) z := by
        intro z _
        have h1 : HasDerivAt (fun s : ℝ => c ^ 2 * r ^ 2 * s) (c ^ 2 * r ^ 2) z := by
          simpa using (hasDerivAt_id' z).const_mul (c ^ 2 * r ^ 2)
        have h2 := (hasDerivAt_pow 3 z).const_mul ((4 / 3 : ℝ) * c ^ 2)
        refine ((h1.add h2).const_mul (Real.pi * r)).congr_deriv ?_
        unfold blCylEnergyDensity; push_cast; ring
      have hint : IntervalIntegrable (blCylEnergyDensity c r) volume (-R) R := by
        unfold blCylEnergyDensity
        exact (by fun_prop : Continuous fun z : ℝ =>
          Real.pi * r * (c ^ 2 * r ^ 2 + 4 * c ^ 2 * z ^ 2)).intervalIntegrable (-R) R
      rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hF hint]
      dsimp only [F]; ring
    have hE_eq : (∫ r in (0 : ℝ)..R, ∫ z in (-R)..R, blCylEnergyDensity c r z) =
        (11 * Real.pi / 6) * c ^ 2 * R ^ 5 := by
      simp_rw [hinner_E]
      let G : ℝ → ℝ := fun r =>
        Real.pi * c ^ 2 * ((1 / 2 : ℝ) * R * r ^ 4 + (4 / 3 : ℝ) * R ^ 3 * r ^ 2)
      have hG : ∀ r ∈ Set.uIcc (0 : ℝ) R,
          HasDerivAt G (Real.pi * c ^ 2 * (2 * R * r ^ 3 + (8 / 3 : ℝ) * R ^ 3 * r)) r := by
        intro r _
        have h1 := (hasDerivAt_pow 4 r).const_mul ((1 / 2 : ℝ) * R)
        have h2 := (hasDerivAt_pow 2 r).const_mul ((4 / 3 : ℝ) * R ^ 3)
        refine ((h1.add h2).const_mul (Real.pi * c ^ 2)).congr_deriv ?_
        push_cast; ring
      have hint : IntervalIntegrable
          (fun r : ℝ => Real.pi * c ^ 2 * (2 * R * r ^ 3 + (8 / 3 : ℝ) * R ^ 3 * r)) volume 0 R :=
        (by fun_prop : Continuous fun r : ℝ =>
          Real.pi * c ^ 2 * (2 * R * r ^ 3 + (8 / 3 : ℝ) * R ^ 3 * r)).intervalIntegrable 0 R
      rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hG hint]
      dsimp only [G]; ring
    have hD_eq : (∫ r in (0 : ℝ)..R, ∫ _z in (-R)..R, ν * 2 * Real.pi * r * (6 * c ^ 2)) =
        12 * Real.pi * ν * c ^ 2 * R ^ 3 := by
      have hi : ∀ r : ℝ,
          (∫ _z in (-R)..R, ν * 2 * Real.pi * r * (6 * c ^ 2)) =
            24 * Real.pi * ν * c ^ 2 * R * r := by
        intro r; rw [intervalIntegral.integral_const, smul_eq_mul]; ring
      simp_rw [hi]
      let G : ℝ → ℝ := fun r => 12 * Real.pi * ν * c ^ 2 * R * r ^ 2
      have hG : ∀ r ∈ Set.uIcc (0 : ℝ) R, HasDerivAt G (24 * Real.pi * ν * c ^ 2 * R * r) r := by
        intro r _
        refine ((hasDerivAt_pow 2 r).const_mul (12 * Real.pi * ν * c ^ 2 * R)).congr_deriv ?_
        push_cast; ring
      have hint : IntervalIntegrable (fun r : ℝ => 24 * Real.pi * ν * c ^ 2 * R * r) volume 0 R :=
        (by fun_prop : Continuous fun r : ℝ => 24 * Real.pi * ν * c ^ 2 * R * r).intervalIntegrable 0 R
      rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hG hint]
      dsimp only [G]; ring
    refine ⟨hE_eq, hD_eq, ?_⟩
    intro u_θ huθ_cont huθ_int_cont
    rw [← hE_eq]
    have hslice_le : ∀ r ∈ Set.Icc (0 : ℝ) R,
        (∫ z in (-R)..R, blCylEnergyDensity c r z) ≤
          ∫ z in (-R)..R, (blCylEnergyDensity c r z + Real.pi * r * (u_θ r z) ^ 2) := by
      intro r hr
      have huc : ContinuousOn (fun z => u_θ r z) (Set.Icc (-R) R) :=
        huθ_cont.comp (continuousOn_const.prodMk continuousOn_id) fun z hz => ⟨hr, hz⟩
      have hi1 : IntervalIntegrable (blCylEnergyDensity c r) volume (-R) R := by
        unfold blCylEnergyDensity
        exact (by fun_prop : Continuous fun z : ℝ =>
          Real.pi * r * (c ^ 2 * r ^ 2 + 4 * c ^ 2 * z ^ 2)).intervalIntegrable (-R) R
      have hi2 : IntervalIntegrable (fun z => Real.pi * r * (u_θ r z) ^ 2) volume (-R) R :=
        ((continuousOn_const.mul (huc.pow 2)).intervalIntegrable_of_Icc hRle)
      rw [intervalIntegral.integral_add hi1 hi2]
      have hnn : 0 ≤ ∫ z in (-R)..R, Real.pi * r * (u_θ r z) ^ 2 :=
        intervalIntegral.integral_nonneg hRle fun z _ => by
          have := hr.1; positivity
      linarith
    have hi_lhs : IntervalIntegrable (fun r => ∫ z in (-R)..R, blCylEnergyDensity c r z) volume 0 R := by
      simp_rw [hinner_E]
      exact (by fun_prop : Continuous fun r : ℝ =>
        Real.pi * c ^ 2 * (2 * R * r ^ 3 + (8 / 3 : ℝ) * R ^ 3 * r)).intervalIntegrable 0 R
    have hi_rhs : IntervalIntegrable
        (fun r => ∫ z in (-R)..R, (blCylEnergyDensity c r z + Real.pi * r * (u_θ r z) ^ 2))
        volume 0 R := by
      have heq : Set.EqOn
          (fun r => ∫ z in (-R)..R, (blCylEnergyDensity c r z + Real.pi * r * (u_θ r z) ^ 2))
          (fun r => (∫ z in (-R)..R, blCylEnergyDensity c r z) +
            (∫ z in (-R)..R, Real.pi * r * (u_θ r z) ^ 2)) (Set.Icc (0 : ℝ) R) := by
        intro r hr
        have huc : ContinuousOn (fun z => u_θ r z) (Set.Icc (-R) R) :=
          huθ_cont.comp (continuousOn_const.prodMk continuousOn_id) fun z hz => ⟨hr, hz⟩
        have hi1 : IntervalIntegrable (blCylEnergyDensity c r) volume (-R) R := by
          unfold blCylEnergyDensity
          exact (by fun_prop : Continuous fun z : ℝ =>
            Real.pi * r * (c ^ 2 * r ^ 2 + 4 * c ^ 2 * z ^ 2)).intervalIntegrable (-R) R
        have hi2 : IntervalIntegrable (fun z => Real.pi * r * (u_θ r z) ^ 2) volume (-R) R :=
          ((continuousOn_const.mul (huc.pow 2)).intervalIntegrable_of_Icc hRle)
        exact intervalIntegral.integral_add hi1 hi2
      have hsum_int : IntervalIntegrable
          (fun r => (∫ z in (-R)..R, blCylEnergyDensity c r z) +
            (∫ z in (-R)..R, Real.pi * r * (u_θ r z) ^ 2)) volume 0 R :=
        hi_lhs.add (huθ_int_cont.intervalIntegrable_of_Icc (le_of_lt hR))
      exact hsum_int.congr fun r hr =>
        (heq (by rw [← Set.uIcc_of_le (le_of_lt hR)]; exact Set.uIoc_subset_uIcc hr)).symm
    exact intervalIntegral.integral_mono_on (le_of_lt hR) hi_lhs hi_rhs hslice_le
  · intro c ν hc hν
    have hc2 : 0 < c ^ 2 := sq_pos_of_ne_zero hc
    constructor
    · exact Tendsto.const_mul_atTop (by positivity) (tendsto_pow_atTop (by norm_num : 5 ≠ 0))
    · exact Tendsto.const_mul_atTop (by positivity) (tendsto_pow_atTop (by norm_num : 3 ≠ 0))
  · intro r₀ R Pe ν hr₀ hlt
    have hr₀le : r₀ ≤ R := le_of_lt hlt
    let F : ℝ → ℝ := fun r => Real.pi * (Pe * ν) ^ 2 * Real.log r
    have hF : ∀ r ∈ Set.uIcc r₀ R, HasDerivAt F (Real.pi * r * (Pe * ν / r) ^ 2) r := by
      intro r hr
      rw [Set.uIcc_of_le hr₀le] at hr
      have hrpos : 0 < r := lt_of_lt_of_le hr₀ hr.1
      have hrne : r ≠ 0 := ne_of_gt hrpos
      refine ((F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_log_pos hrpos).const_mul
        (Real.pi * (Pe * ν) ^ 2)).congr_deriv ?_
      field_simp [hrne]
    have hint : IntervalIntegrable (fun r : ℝ => Real.pi * r * (Pe * ν / r) ^ 2) volume r₀ R := by
      refine ContinuousOn.intervalIntegrable_of_Icc hr₀le ?_
      have h1 : ContinuousOn (fun r : ℝ => Real.pi * r) (Set.Icc r₀ R) := by fun_prop
      have h2 : ContinuousOn (fun r : ℝ => (Pe * ν / r) ^ 2) (Set.Icc r₀ R) :=
        (continuousOn_const.div continuousOn_id fun r hr => ne_of_gt (lt_of_lt_of_le hr₀ hr.1)).pow 2
      exact h1.mul h2
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hF hint]
    dsimp only [F]
    rw [Real.log_div (ne_of_gt (lt_trans hr₀ hlt)) (ne_of_gt hr₀)]
    ring
  · intro r₀ Pe ν hr₀ hne
    have hcpos : 0 < Real.pi * (Pe * ν) ^ 2 := mul_pos Real.pi_pos (sq_pos_of_ne_zero hne)
    have hdiv : Tendsto (fun R : ℝ => R / r₀) atTop atTop := by
      simpa [div_eq_mul_inv] using
        Tendsto.atTop_mul_const (inv_pos.mpr hr₀) tendsto_id
    exact Tendsto.const_mul_atTop hcpos (Real.tendsto_log_atTop.comp hdiv)
  · intro R Pe ν hR hne
    have hcpos : 0 < Real.pi * (Pe * ν) ^ 2 := mul_pos Real.pi_pos (sq_pos_of_ne_zero hne)
    have hdiv : Tendsto (fun r₀ : ℝ => R / r₀) (nhdsWithin 0 (Set.Ioi 0)) atTop := by
      simpa [div_eq_mul_inv] using Tendsto.const_mul_atTop hR tendsto_inv_nhdsGT_zero
    exact Tendsto.const_mul_atTop hcpos (Real.tendsto_log_atTop.comp hdiv)

private lemma thm90_part_c :
    -- (c1) Pointwise derivation from axisymmetric radial momentum + incompressibility
    (∀ (r u_r u_r_r u_r_z u_z u_z_z u_θ p_r u_r_t visc_r : ℝ),
      0 < r →
      u_r + r * u_r_r + r * u_z_z = 0 →
      u_r_t + u_r * u_r_r + u_z * u_r_z - u_θ ^ 2 / r + p_r = visc_r →
      p_r + 2 * u_r * u_r_r =
        (u_θ ^ 2 - u_r ^ 2) / r - u_r_t - (u_r_z * u_z + u_r * u_z_z) + visc_r) ∧
    -- (c2) Exact FTC finite-cylinder axis-pressure identity retaining all 4 dropped terms
    (∀ (r₀ R ν : ℝ) (P U_r2 U_θ2 M_z M_z' M_z'' M_zt flux_rz flux_dzr : ℝ → ℝ),
      0 < r₀ → r₀ ≤ R →
      (∀ r ∈ Set.Icc r₀ R,
        HasDerivAt (fun ρ => P ρ + U_r2 ρ)
          ((U_θ2 r - U_r2 r) / r - M_zt r - flux_rz r +
            ν * (M_z'' r + M_z' r / r - M_z r / r ^ 2 + flux_dzr r)) r) →
      ContinuousOn (fun r => (U_r2 r - U_θ2 r) / r) (Set.Icc r₀ R) →
      ContinuousOn (fun r => M_zt r + flux_rz r -
        ν * (M_z'' r + M_z' r / r - M_z r / r ^ 2 + flux_dzr r)) (Set.Icc r₀ R) →
      ((P r₀ + U_r2 r₀) - (P R + U_r2 R) =
        (∫ r in r₀..R, (U_r2 r - U_θ2 r) / r) +
          (∫ r in r₀..R, (M_zt r + flux_rz r -
            ν * (M_z'' r + M_z' r / r - M_z r / r ^ 2 + flux_dzr r)))) ∧
      -- (c3) Explicit recovery of Thm 80(b1) when all 4 dropped terms vanish
      ((∀ r ∈ Set.Icc r₀ R,
          M_zt r = 0 ∧ flux_rz r = 0 ∧ M_z r = 0 ∧ M_z' r = 0 ∧ M_z'' r = 0 ∧ flux_dzr r = 0) →
        (P r₀ + U_r2 r₀) - (P R + U_r2 R) = ∫ r in r₀..R, (U_r2 r - U_θ2 r) / r)) ∧
    -- (c3b) Limit recovery of Thm 80(b1) when P(R) + U_r2(R) → 0 at R → +∞
    (∀ (r₀ : ℝ) (P U_r2 U_θ2 : ℝ → ℝ),
      0 < r₀ →
      (∀ R : ℝ, r₀ ≤ R →
        (P r₀ + U_r2 r₀) - (P R + U_r2 R) = ∫ r in r₀..R, (U_r2 r - U_θ2 r) / r) →
      Tendsto (fun R : ℝ => P R + U_r2 R) atTop (nhds 0) →
      Tendsto (fun R : ℝ => ∫ r in r₀..R, (U_r2 r - U_θ2 r) / r)
        atTop (nhds (P r₀ + U_r2 r₀))) ∧
    -- (c4) Explicit Burgers–Lundgren + harmonic-pressure violation witness
    (∀ (c Z r₀ R : ℝ), 0 < Z → 0 < r₀ → r₀ < R →
      (∀ a r : ℝ, 0 < r →
        let P_a : ℝ → ℝ := fun ρ => Z * (a - c ^ 2) * ρ ^ 2 - (2 / 3 : ℝ) * Z ^ 3 * (2 * c ^ 2 + a)
        let U_r2 : ℝ → ℝ := fun ρ => 2 * Z * c ^ 2 * ρ ^ 2
        let flux_rz : ℝ → ℝ := fun ρ => -4 * c ^ 2 * Z * ρ
        let M_zt : ℝ → ℝ := fun ρ => -2 * Z * a * ρ
        (∫ z in (-Z)..Z, (-(1 / 2 : ℝ) * c ^ 2 * r ^ 2 - 2 * c ^ 2 * z ^ 2 +
          a * (r ^ 2 - 2 * z ^ 2) / 2)) = P_a r ∧
        HasDerivAt (fun ρ => P_a ρ + U_r2 ρ)
          ((0 - U_r2 r) / r - M_zt r - flux_rz r) r ∧
        P_a r₀ - P_a R = Z * (c ^ 2 - a) * (R ^ 2 - r₀ ^ 2)) ∧
      (∀ T : ℝ, ∃ a : ℝ,
        let P_a : ℝ → ℝ := fun ρ => Z * (a - c ^ 2) * ρ ^ 2 - (2 / 3 : ℝ) * Z ^ 3 * (2 * c ^ 2 + a)
        P_a r₀ - P_a R = T)) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro r u_r u_r_r u_r_z u_z u_z_z u_θ p_r u_r_t visc_r hr hdiv hmom
    have hrne : r ≠ 0 := ne_of_gt hr
    field_simp [hrne] at hmom ⊢
    linear_combination hmom + u_r * hdiv
  · intro r₀ R ν P U_r2 U_θ2 M_z M_z' M_z'' M_zt flux_rz flux_dzr _hr₀ hle hderiv hc1 hc2
    have hc12 : ContinuousOn
        (fun r => (U_r2 r - U_θ2 r) / r +
          (M_zt r + flux_rz r - ν * (M_z'' r + M_z' r / r - M_z r / r ^ 2 + flux_dzr r)))
        (Set.Icc r₀ R) := hc1.add hc2
    have hftc : (∫ r in r₀..R,
        ((U_r2 r - U_θ2 r) / r +
          (M_zt r + flux_rz r - ν * (M_z'' r + M_z' r / r - M_z r / r ^ 2 + flux_dzr r)))) =
        (-(P R + U_r2 R)) - (-(P r₀ + U_r2 r₀)) := by
      refine intervalIntegral.integral_eq_sub_of_hasDerivAt
        (f := fun ρ => -(P ρ + U_r2 ρ)) ?_ (hc12.intervalIntegrable_of_Icc hle)
      intro r hr
      rw [Set.uIcc_of_le hle] at hr
      refine (hderiv r hr).neg.congr_deriv ?_; ring
    rw [intervalIntegral.integral_add (hc1.intervalIntegrable_of_Icc hle)
      (hc2.intervalIntegrable_of_Icc hle)] at hftc
    have hmain : (P r₀ + U_r2 r₀) - (P R + U_r2 R) =
        (∫ r in r₀..R, (U_r2 r - U_θ2 r) / r) +
          (∫ r in r₀..R, (M_zt r + flux_rz r -
            ν * (M_z'' r + M_z' r / r - M_z r / r ^ 2 + flux_dzr r))) := by linarith
    refine ⟨hmain, ?_⟩
    intro hvan
    have hzero : (∫ r in r₀..R, (M_zt r + flux_rz r -
        ν * (M_z'' r + M_z' r / r - M_z r / r ^ 2 + flux_dzr r))) = 0 := by
      have hc : (∫ r in r₀..R, (M_zt r + flux_rz r -
          ν * (M_z'' r + M_z' r / r - M_z r / r ^ 2 + flux_dzr r))) =
          ∫ _r in r₀..R, (0 : ℝ) :=
        intervalIntegral.integral_congr fun r hr => by
          rw [Set.uIcc_of_le hle] at hr
          obtain ⟨h1, h2, h3, h4, h5, h6⟩ := hvan r hr
          rw [h1, h2, h3, h4, h5, h6]; ring
      rw [hc, intervalIntegral.integral_zero]
    linarith
  · intro r₀ P U_r2 U_θ2 _hr₀ hid hlim
    have heq : ∀ᶠ R : ℝ in atTop,
        (∫ r in r₀..R, (U_r2 r - U_θ2 r) / r) = (P r₀ + U_r2 r₀) - (P R + U_r2 R) := by
      filter_upwards [eventually_ge_atTop r₀] with R hR
      exact (hid R hR).symm
    rw [tendsto_congr' heq]
    simpa using tendsto_const_nhds.sub hlim
  · intro c Z r₀ R hZ hr₀ hlt
    refine ⟨?_, ?_⟩
    · intro a r hr
      dsimp only
      have hrne : r ≠ 0 := ne_of_gt hr
      refine ⟨?_, ?_, by ring⟩
      · let F : ℝ → ℝ := fun z =>
          (-(1 / 2 : ℝ) * c ^ 2 * r ^ 2 + a * r ^ 2 / 2) * z -
            ((2 / 3 : ℝ) * c ^ 2 + a / 3) * z ^ 3
        have hF : ∀ z ∈ Set.uIcc (-Z) Z,
            HasDerivAt F
              (-(1 / 2 : ℝ) * c ^ 2 * r ^ 2 - 2 * c ^ 2 * z ^ 2 +
                a * (r ^ 2 - 2 * z ^ 2) / 2) z := by
          intro z _
          have h1 : HasDerivAt (fun s : ℝ => (-(1 / 2 : ℝ) * c ^ 2 * r ^ 2 + a * r ^ 2 / 2) * s)
              (-(1 / 2 : ℝ) * c ^ 2 * r ^ 2 + a * r ^ 2 / 2) z :=
            ((hasDerivAt_id' z).const_mul (-(1 / 2 : ℝ) * c ^ 2 * r ^ 2 + a * r ^ 2 / 2)).congr_deriv
              (by ring)
          have h2 := (hasDerivAt_pow 3 z).const_mul ((2 / 3 : ℝ) * c ^ 2 + a / 3)
          refine (h1.sub h2).congr_deriv ?_; push_cast; ring
        have hint : IntervalIntegrable
            (fun z : ℝ => -(1 / 2 : ℝ) * c ^ 2 * r ^ 2 - 2 * c ^ 2 * z ^ 2 +
              a * (r ^ 2 - 2 * z ^ 2) / 2) volume (-Z) Z :=
          (by fun_prop : Continuous fun z : ℝ =>
            -(1 / 2 : ℝ) * c ^ 2 * r ^ 2 - 2 * c ^ 2 * z ^ 2 +
              a * (r ^ 2 - 2 * z ^ 2) / 2).intervalIntegrable (-Z) Z
        rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hF hint]
        dsimp only [F]; ring
      · have h1 := ((hasDerivAt_pow 2 r).const_mul (Z * (a - c ^ 2))).sub_const
          ((2 / 3 : ℝ) * Z ^ 3 * (2 * c ^ 2 + a))
        have h2 := (hasDerivAt_pow 2 r).const_mul (2 * Z * c ^ 2)
        refine (h1.add h2).congr_deriv ?_
        push_cast; field_simp [hrne]; ring
    · intro T
      have hden_pos : 0 < Z * (R ^ 2 - r₀ ^ 2) := by
        have : 0 < R ^ 2 - r₀ ^ 2 := by nlinarith
        exact mul_pos hZ this
      refine ⟨c ^ 2 - T / (Z * (R ^ 2 - r₀ ^ 2)), ?_⟩
      dsimp only
      have hne : Z * (R ^ 2 - r₀ ^ 2) ≠ 0 := ne_of_gt hden_pos
      have hdiff : Z * (c ^ 2 - T / (Z * (R ^ 2 - r₀ ^ 2)) - c ^ 2) * r₀ ^ 2 -
          (2 / 3 : ℝ) * Z ^ 3 * (2 * c ^ 2 + (c ^ 2 - T / (Z * (R ^ 2 - r₀ ^ 2)))) -
          (Z * (c ^ 2 - T / (Z * (R ^ 2 - r₀ ^ 2)) - c ^ 2) * R ^ 2 -
            (2 / 3 : ℝ) * Z ^ 3 * (2 * c ^ 2 + (c ^ 2 - T / (Z * (R ^ 2 - r₀ ^ 2))))) =
          (T / (Z * (R ^ 2 - r₀ ^ 2))) * (Z * (R ^ 2 - r₀ ^ 2)) := by ring
      rw [hdiff, div_mul_cancel₀ _ hne]

private lemma ode_variance_stays_pos {ν δ₀sq T : ℝ} {lam v : ℝ → ℝ}
    (hν : 0 < ν) (hδ : 0 < δ₀sq) (_hT : 0 < T) (hv0 : v 0 = δ₀sq)
    (hdv : ∀ s ∈ Set.Icc (0 : ℝ) T, HasDerivAt v (4 * ν - lam s * v s) s) :
    ∀ t ∈ Set.Icc (0 : ℝ) T, 0 < v t := by
  by_contra hnot
  push Not at hnot
  obtain ⟨t₁, ht₁, hvt₁⟩ := hnot
  let S : Set ℝ := {s ∈ Set.Icc (0 : ℝ) T | v s ≤ 0}
  have hS_ne : S.Nonempty := ⟨t₁, ht₁, hvt₁⟩
  have hS_bdd : BddBelow S := ⟨0, fun s hs => hs.1.1⟩
  have hv_cont : ContinuousOn v (Set.Icc (0 : ℝ) T) := fun s hs =>
    (hdv s hs).continuousAt.continuousWithinAt
  have hS_closed : IsClosed S := by
    have heq : S = Set.Icc (0 : ℝ) T ∩ v ⁻¹' Set.Iic (0 : ℝ) := rfl
    rw [heq]
    exact hv_cont.preimage_isClosed_of_isClosed isClosed_Icc isClosed_Iic
  let tstar : ℝ := sInf S
  have hts_mem : tstar ∈ S := hS_closed.csInf_mem hS_ne hS_bdd
  have hts_pos : 0 < tstar := by
    rcases eq_or_lt_of_le hts_mem.1.1 with h0 | hpos
    · have hts0 : tstar = 0 := h0.symm
      have : v 0 ≤ 0 := hts0 ▸ hts_mem.2
      linarith
    · exact hpos
  have hlt_pos : ∀ s ∈ Set.Ico (0 : ℝ) tstar, 0 < v s := by
    intro s hs
    by_contra hle
    have hle' : v s ≤ 0 := le_of_not_gt hle
    have hmem : s ∈ S := ⟨⟨hs.1, le_trans (le_of_lt hs.2) hts_mem.1.2⟩, hle'⟩
    have := csInf_le hS_bdd hmem
    linarith [hs.2]
  have hts_zero : v tstar = 0 := by
    refine le_antisymm hts_mem.2 ?_
    have hlim : Tendsto v (nhdsWithin tstar (Set.Iio tstar)) (nhds (v tstar)) :=
      ((hdv tstar hts_mem.1).continuousAt).tendsto.mono_left nhdsWithin_le_nhds
    refine ge_of_tendsto hlim ?_
    filter_upwards [Ioo_mem_nhdsLT hts_pos] with s hs
    exact le_of_lt (hlt_pos s ⟨le_of_lt hs.1, hs.2⟩)
  have hd_ts : HasDerivAt v (4 * ν) tstar := by
    have h := hdv tstar hts_mem.1
    rw [hts_zero, mul_zero, sub_zero] at h
    exact h
  have hslope := hd_ts.tendsto_slope_zero_left
  have hev := (hslope.eventually (Ioi_mem_nhds (by linarith : (0 : ℝ) < 4 * ν))).and
    (Ioo_mem_nhdsLT (neg_lt_zero.mpr hts_pos))
  obtain ⟨h, hh_slope, hh_mem⟩ := hev.exists
  have hneg : h < 0 := hh_mem.2
  have hs_in : tstar + h ∈ Set.Ico (0 : ℝ) tstar := ⟨by linarith [hh_mem.1], by linarith⟩
  have hvs_pos : 0 < v (tstar + h) := hlt_pos (tstar + h) hs_in
  rw [smul_eq_mul, hts_zero, sub_zero] at hh_slope
  have : h⁻¹ * v (tstar + h) < 0 := mul_neg_of_neg_of_pos (inv_lt_zero.mpr hneg) hvs_pos
  linarith

private lemma thm90_part_d :
    -- (d1) Exact localized stretched-tube enstrophy flux identity (HasDerivAt + algebra)
    ((∀ (ρ ν χ χ_ρ χ_s u_ρ u_ρ_ρ u_s u_s_s ω ω_t ω_ρ ω_ρρ ω_ax ω_ss lam_loc lam_harm : ℝ),
        0 < ρ →
        u_ρ + ρ * u_ρ_ρ + ρ * u_s_s = 0 →
        ω_t + u_ρ * ω_ρ + u_s * ω_ax =
          (lam_loc + lam_harm) * ω + ν * (ω_ρρ + ω_ρ / ρ + ω_ss) →
        let dF_ρ : ℝ :=
          ν * (χ * ω * ω_ρ + ρ * χ_ρ * ω * ω_ρ + ρ * χ * ω_ρ ^ 2 + ρ * χ * ω * ω_ρρ) -
            (1 / 2 : ℝ) * ((u_ρ + ρ * u_ρ_ρ) * χ * ω ^ 2 + ρ * χ_ρ * u_ρ * ω ^ 2 +
              2 * ρ * χ * u_ρ * ω * ω_ρ)
        let dF_s : ℝ :=
          ν * (ρ * χ_s * ω * ω_ax + ρ * χ * ω_ax ^ 2 + ρ * χ * ω * ω_ss) -
            (1 / 2 : ℝ) * (ρ * u_s_s * χ * ω ^ 2 + ρ * χ_s * u_s * ω ^ 2 +
              2 * ρ * χ * u_s * ω * ω_ax)
        ρ * χ * ω * ω_t + ν * ρ * χ * (ω_ρ ^ 2 + ω_ax ^ 2) =
          ρ * χ * (lam_loc + lam_harm) * ω ^ 2 + dF_ρ + dF_s +
            (1 / 2 : ℝ) * ρ * (u_ρ * χ_ρ + u_s * χ_s) * ω ^ 2 -
            ν * ρ * ω * (χ_ρ * ω_ρ + χ_s * ω_ax)) ∧
      (∀ (ρ s ν χ_ρ χ_s u_ρ_ρ u_s_s ω_ρ ω_ρρ ω_ax ω_ss : ℝ)
        (χ_r χ_a u_r u_a ω_r ω_r' ω_a ω_a' : ℝ → ℝ),
        HasDerivAt χ_r χ_ρ ρ → HasDerivAt u_r u_ρ_ρ ρ →
        HasDerivAt ω_r ω_ρ ρ → ω_r' ρ = ω_ρ → HasDerivAt ω_r' ω_ρρ ρ →
        HasDerivAt χ_a χ_s s → HasDerivAt u_a u_s_s s →
        HasDerivAt ω_a ω_ax s → ω_a' s = ω_ax → HasDerivAt ω_a' ω_ss s →
        HasDerivAt
          (fun t => ν * t * χ_r t * ω_r t * ω_r' t - (1 / 2 : ℝ) * t * χ_r t * u_r t * (ω_r t) ^ 2)
          (ν * (χ_r ρ * ω_r ρ * ω_ρ + ρ * χ_ρ * ω_r ρ * ω_ρ + ρ * χ_r ρ * ω_ρ ^ 2 +
              ρ * χ_r ρ * ω_r ρ * ω_ρρ) -
            (1 / 2 : ℝ) * ((u_r ρ + ρ * u_ρ_ρ) * χ_r ρ * (ω_r ρ) ^ 2 +
              ρ * χ_ρ * u_r ρ * (ω_r ρ) ^ 2 + 2 * ρ * χ_r ρ * u_r ρ * ω_r ρ * ω_ρ)) ρ ∧
        HasDerivAt
          (fun t => ν * ρ * χ_a t * ω_a t * ω_a' t - (1 / 2 : ℝ) * ρ * χ_a t * u_a t * (ω_a t) ^ 2)
          (ν * (ρ * χ_s * ω_a s * ω_ax + ρ * χ_a s * ω_ax ^ 2 + ρ * χ_a s * ω_a s * ω_ss) -
            (1 / 2 : ℝ) * (ρ * u_s_s * χ_a s * (ω_a s) ^ 2 +
              ρ * χ_s * u_a s * (ω_a s) ^ 2 + 2 * ρ * χ_a s * u_a s * ω_a s * ω_ax)) s)) ∧
    -- (d2) Serrin harmonic pressure driving arbitrary λ_s^{harm}(t)
    (∀ (lam : ℝ → ℝ) (t lam' x y z : ℝ),
      HasDerivAt lam lam' t →
      let p : ℝ → ℝ → ℝ → ℝ := fun x' y' z' =>
        (1 / 4 : ℝ) * (lam' - (1 / 2 : ℝ) * (lam t) ^ 2) * (x' ^ 2 + y' ^ 2) -
          (1 / 2 : ℝ) * (lam' + (lam t) ^ 2) * z' ^ 2
      let A_h : Mat3 := Matrix.diagonal ![-(1 / 2 : ℝ) * lam t, -(1 / 2 : ℝ) * lam t, lam t]
      A_h.trace = 0 ∧
      vortVec A_h = 0 ∧
      HasDerivAt (fun τ => -(1 / 2 : ℝ) * lam τ * x) (-(1 / 2 : ℝ) * lam' * x) t ∧
      HasDerivAt (fun τ => -(1 / 2 : ℝ) * lam τ * y) (-(1 / 2 : ℝ) * lam' * y) t ∧
      HasDerivAt (fun τ => lam τ * z) (lam' * z) t ∧
      HasDerivAt (fun s => p s y z) ((1 / 2 : ℝ) * (lam' - (1 / 2 : ℝ) * (lam t) ^ 2) * x) x ∧
      HasDerivAt (fun s => p x s z) ((1 / 2 : ℝ) * (lam' - (1 / 2 : ℝ) * (lam t) ^ 2) * y) y ∧
      HasDerivAt (fun s => p x y s) (-(lam' + (lam t) ^ 2) * z) z ∧
      (-(1 / 2 : ℝ) * lam' * x + (-(1 / 2 : ℝ) * lam t * x) * (-(1 / 2 : ℝ) * lam t) +
        (1 / 2 : ℝ) * (lam' - (1 / 2 : ℝ) * (lam t) ^ 2) * x = 0) ∧
      (lam' * z + (lam t * z) * lam t + (-(lam' + (lam t) ^ 2) * z) = 0) ∧
      ((1 / 2 : ℝ) * (lam' - (1 / 2 : ℝ) * (lam t) ^ 2) +
        (1 / 2 : ℝ) * (lam' - (1 / 2 : ℝ) * (lam t) ^ 2) - (lam' + (lam t) ^ 2) = 2 * invQ A_h) ∧
      p x y z = (-(1 / 8 : ℝ) * (lam t) ^ 2 * (x ^ 2 + y ^ 2) - (1 / 2 : ℝ) * (lam t) ^ 2 * z ^ 2) +
        (1 / 2 : ℝ) * lam' * serrinH2 x y z) ∧
    -- (d3) Constant harmonic-stretching override of Thm 85(a)'s Viscous Memory Quenching
    (∀ (Γ₀ ν δ₀sq T M c₀ : ℝ) (lam_loc v : ℝ → ℝ),
      0 < Γ₀ → 0 < ν → 0 < δ₀sq → 0 < T → 4 * ν / δ₀sq < c₀ →
      (∀ s ∈ Set.Icc (0 : ℝ) T, -M ≤ lam_loc s) →
      v 0 = δ₀sq →
      (∀ s ∈ Set.Icc (0 : ℝ) T, HasDerivAt v (4 * ν - (lam_loc s + (M + c₀)) * v s) s) →
      (∀ t ∈ Set.Icc (0 : ℝ) T,
        0 < v t ∧
        v t ≤ δ₀sq * Real.exp (-c₀ * t) + (4 * ν / c₀) * (1 - Real.exp (-c₀ * t))) ∧
      (∀ t ∈ Set.Ioc (0 : ℝ) T,
        v t < δ₀sq ∧ δ₀sq < δ₀sq + 4 * ν * t ∧
        Γ₀ / (Real.pi * (δ₀sq + 4 * ν * t)) < Γ₀ / (Real.pi * δ₀sq) ∧
        Γ₀ / (Real.pi * δ₀sq) < Γ₀ / (Real.pi * v t))) ∧
    -- (d4) Exact quadratic-polynomial finite-time blowup override (harmOverrideVar)
    (∀ (Γ₀ ν δ₀sq T : ℝ), 0 < Γ₀ → 0 < ν → 0 < δ₀sq → 0 < T →
      harmOverrideVar ν δ₀sq T 0 = δ₀sq ∧
      (∀ t ∈ Set.Ico (0 : ℝ) T,
        HasDerivAt (harmOverrideVar ν δ₀sq T)
          (4 * ν - (2 / (T - t)) * harmOverrideVar ν δ₀sq T t) t ∧
        0 < harmOverrideVar ν δ₀sq T t) ∧
      Tendsto (harmOverrideVar ν δ₀sq T) (nhdsWithin T (Set.Iio T)) (nhds 0) ∧
      Tendsto (fun t => Γ₀ / (Real.pi * harmOverrideVar ν δ₀sq T t))
        (nhdsWithin T (Set.Iio T)) atTop) := by
  refine ⟨⟨?_, ?_⟩, ?_, ?_, ?_⟩
  · intro ρ ν χ χ_ρ χ_s u_ρ u_ρ_ρ u_s u_s_s ω ω_t ω_ρ ω_ρρ ω_ax ω_ss lam_loc lam_harm
      hρ hdiv hpde
    dsimp only
    have hρne : ρ ≠ 0 := ne_of_gt hρ
    field_simp [hρne] at hpde
    linear_combination χ * ω * hpde + (1 / 2 : ℝ) * χ * ω ^ 2 * hdiv
  · intro ρ s ν χ_ρ χ_s u_ρ_ρ u_s_s ω_ρ ω_ρρ ω_ax ω_ss χ_r χ_a u_r u_a ω_r ω_r' ω_a ω_a'
      hχr hur hωr hωr'_eq hωr' hχa hua hωa hωa'_eq hωa'
    constructor
    · have h1 := ((((hasDerivAt_id' ρ).const_mul ν).mul hχr).mul hωr).mul hωr'
      have h2 := ((((hasDerivAt_id' ρ).const_mul (1 / 2 : ℝ)).mul hχr).mul hur).mul (hωr.pow 2)
      refine (h1.sub h2).congr_deriv ?_
      simp only [Pi.mul_apply, Pi.pow_apply]
      rw [hωr'_eq]; push_cast; ring
    · have h1 := ((hχa.const_mul (ν * ρ)).mul hωa).mul hωa'
      have h2 := ((hχa.const_mul ((1 / 2 : ℝ) * ρ)).mul hua).mul (hωa.pow 2)
      refine (h1.sub h2).congr_deriv ?_
      simp only [Pi.mul_apply, Pi.pow_apply]
      rw [hωa'_eq]; push_cast; ring
  · intro lam t lam' x y z hdlam
    dsimp only
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, by ring, by ring, ?_, ?_⟩
    · simp [Matrix.trace, Matrix.diag, Fin.sum_univ_three]; ring
    · apply vec3_ext' <;> simp [vortVec]
    · refine ((hdlam.const_mul (-(1 / 2 : ℝ))).mul_const x).congr_deriv ?_; ring
    · refine ((hdlam.const_mul (-(1 / 2 : ℝ))).mul_const y).congr_deriv ?_; ring
    · refine (hdlam.mul_const z).congr_deriv ?_; ring
    · have h1 := (((hasDerivAt_pow 2 x).add_const (y ^ 2)).const_mul
        ((1 / 4 : ℝ) * (lam' - (1 / 2 : ℝ) * (lam t) ^ 2))).sub_const
        ((1 / 2 : ℝ) * (lam' + (lam t) ^ 2) * z ^ 2)
      refine h1.congr_deriv ?_; push_cast; ring
    · have h1 := (((hasDerivAt_pow 2 y).const_add (x ^ 2)).const_mul
        ((1 / 4 : ℝ) * (lam' - (1 / 2 : ℝ) * (lam t) ^ 2))).sub_const
        ((1 / 2 : ℝ) * (lam' + (lam t) ^ 2) * z ^ 2)
      refine h1.congr_deriv ?_; push_cast; ring
    · have h1 := (hasDerivAt_const z
        ((1 / 4 : ℝ) * (lam' - (1 / 2 : ℝ) * (lam t) ^ 2) * (x ^ 2 + y ^ 2))).sub
        ((hasDerivAt_pow 2 z).const_mul ((1 / 2 : ℝ) * (lam' + (lam t) ^ 2)))
      refine h1.congr_deriv ?_; push_cast; ring
    · simp [invQ, Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.diagonal_apply,
        Fin.sum_univ_three]
      ring
    · unfold serrinH2; ring
  · intro Γ₀ ν δ₀sq T M c₀ lam_loc v hΓ hν hδ hT hc₀ hM hv0 hdv
    have hc₀_pos : 0 < c₀ := lt_trans (by positivity) hc₀
    have hv_pos : ∀ t ∈ Set.Icc (0 : ℝ) T, 0 < v t :=
      ode_variance_stays_pos hν hδ hT hv0 hdv
    let g : ℝ → ℝ := fun s => Real.exp (c₀ * s) * (v s - 4 * ν / c₀)
    have hg_deriv : ∀ s ∈ Set.Icc (0 : ℝ) T,
        HasDerivAt g (Real.exp (c₀ * s) * (-(lam_loc s + M)) * v s) s := by
      intro s hs
      have h1 : HasDerivAt (fun τ : ℝ => Real.exp (c₀ * τ)) (Real.exp (c₀ * s) * c₀) s := by
        have hl : HasDerivAt (fun τ : ℝ => c₀ * τ) c₀ s := by
          simpa using (hasDerivAt_id' s).const_mul c₀
        exact hl.exp
      have h2 := (hdv s hs).sub_const (4 * ν / c₀)
      refine (h1.mul h2).congr_deriv ?_
      field_simp [ne_of_gt hc₀_pos]; ring
    have hg_cont : ContinuousOn g (Set.Icc (0 : ℝ) T) := fun s hs =>
      (hg_deriv s hs).continuousAt.continuousWithinAt
    have hg_le : ∀ t ∈ Set.Icc (0 : ℝ) T, g t ≤ g 0 := by
      have hbound := image_le_of_deriv_right_le_deriv_boundary
        (f := g) (f' := fun s => Real.exp (c₀ * s) * (-(lam_loc s + M)) * v s)
        (a := 0) (b := T) hg_cont
        (fun s hs => (hg_deriv s ⟨hs.1, le_of_lt hs.2⟩).hasDerivWithinAt)
        (B := fun _ => g 0) (B' := fun _ => 0) le_rfl continuousOn_const
        (fun s _ => hasDerivWithinAt_const s (Set.Ici s) (g 0))
        (fun s hs => by
          have hs' : s ∈ Set.Icc (0 : ℝ) T := ⟨hs.1, le_of_lt hs.2⟩
          have hlam_ge : 0 ≤ lam_loc s + M := by linarith [hM s hs']
          have hexp := Real.exp_pos (c₀ * s)
          have hvp := hv_pos s hs'
          nlinarith [mul_nonneg (le_of_lt hexp) hlam_ge])
      exact hbound
    have hv_le : ∀ t ∈ Set.Icc (0 : ℝ) T,
        v t ≤ δ₀sq * Real.exp (-c₀ * t) + (4 * ν / c₀) * (1 - Real.exp (-c₀ * t)) := by
      intro t ht
      have hgt := hg_le t ht
      dsimp only [g] at hgt
      rw [mul_zero, Real.exp_zero, one_mul, hv0] at hgt
      have hexp_neg_pos : 0 < Real.exp (-c₀ * t) := Real.exp_pos _
      have hmul := mul_le_mul_of_nonneg_left hgt (le_of_lt hexp_neg_pos)
      have hcancel : Real.exp (-c₀ * t) * (Real.exp (c₀ * t) * (v t - 4 * ν / c₀)) =
          v t - 4 * ν / c₀ := by
        rw [← mul_assoc, ← Real.exp_add, show -c₀ * t + c₀ * t = 0 by ring, Real.exp_zero, one_mul]
      rw [hcancel] at hmul
      linarith
    refine ⟨fun t ht => ⟨hv_pos t ht, hv_le t ht⟩, ?_⟩
    intro t ht
    have ht_icc : t ∈ Set.Icc (0 : ℝ) T := ⟨le_of_lt ht.1, ht.2⟩
    have h4ν_lt : 4 * ν / c₀ < δ₀sq := by
      rw [div_lt_iff₀ hc₀_pos]
      have h1 := mul_lt_mul_of_pos_right hc₀ hδ
      rw [div_mul_cancel₀ _ (ne_of_gt hδ)] at h1
      linarith
    have hexp_lt1 : Real.exp (-c₀ * t) < 1 := by
      rw [← Real.exp_zero]
      exact Real.exp_lt_exp.mpr (by nlinarith [hc₀_pos, ht.1])
    have hvt_lt : v t < δ₀sq := by
      have h1 := hv_le t ht_icc
      nlinarith
    have hδ_lt : δ₀sq < δ₀sq + 4 * ν * t := by nlinarith [hν, ht.1]
    have hvt_pos : 0 < v t := hv_pos t ht_icc
    refine ⟨hvt_lt, hδ_lt, ?_, ?_⟩
    · exact div_lt_div_of_pos_left hΓ (by positivity) (by nlinarith [Real.pi_pos])
    · exact div_lt_div_of_pos_left hΓ (by positivity) (by nlinarith [Real.pi_pos])
  · intro Γ₀ ν δ₀sq T hΓ hν hδ hT
    have hTne : T ≠ 0 := ne_of_gt hT
    refine ⟨by unfold harmOverrideVar; simp, ?_, ?_, ?_⟩
    · intro t ht
      have hTsub_pos : 0 < T - t := sub_pos.mpr ht.2
      have hTsub_ne : T - t ≠ 0 := ne_of_gt hTsub_pos
      constructor
      · unfold harmOverrideVar
        have h1 : HasDerivAt (fun s : ℝ => δ₀sq * (1 - s / T) ^ 2)
            (δ₀sq * ((2 : ℕ) * (1 - t / T) ^ 1 * (-(1 / T)))) t := by
          have hl : HasDerivAt (fun s : ℝ => 1 - s / T) (-(1 / T)) t := by
            have := (hasDerivAt_const t (1 : ℝ)).sub ((hasDerivAt_id' t).div_const T)
            exact this.congr_deriv (by ring)
          exact (hl.pow 2).const_mul δ₀sq
        have h2 : HasDerivAt (fun s : ℝ => 4 * ν * s * (T - s) / T)
            ((4 * ν * (T - t) + 4 * ν * t * (-1)) / T) t := by
          have ha : HasDerivAt (fun s : ℝ => 4 * ν * s) (4 * ν) t := by
            simpa using (hasDerivAt_id' t).const_mul (4 * ν)
          have hb : HasDerivAt (fun s : ℝ => T - s) (-1) t := by
            simpa [sub_eq_add_neg] using (hasDerivAt_id' t).neg.const_add T
          exact (ha.mul hb).div_const T
        refine (h1.add h2).congr_deriv ?_
        push_cast; field_simp [hTne, hTsub_ne]; ring
      · unfold harmOverrideVar
        have h1 : 0 < δ₀sq * (1 - t / T) ^ 2 := by
          have h1m : 0 < 1 - t / T := by rw [sub_pos, div_lt_one hT]; exact ht.2
          positivity
        have h2 : 0 ≤ 4 * ν * t * (T - t) / T := by
          have := ht.1; positivity
        linarith
    · have hcont : Continuous (harmOverrideVar ν δ₀sq T) := by
        unfold harmOverrideVar; fun_prop
      have hval : harmOverrideVar ν δ₀sq T T = 0 := by
        unfold harmOverrideVar; rw [div_self hTne]; ring
      rw [← hval]
      exact hcont.continuousAt.tendsto.mono_left nhdsWithin_le_nhds
    · have hv_lim : Tendsto (harmOverrideVar ν δ₀sq T)
          (nhdsWithin T (Set.Iio T)) (nhdsWithin 0 (Set.Ioi 0)) := by
        refine tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within _ ?_ ?_
        · have hcont : Continuous (harmOverrideVar ν δ₀sq T) := by
            unfold harmOverrideVar; fun_prop
          have hval : harmOverrideVar ν δ₀sq T T = 0 := by
            unfold harmOverrideVar; rw [div_self hTne]; ring
          rw [← hval]
          exact hcont.continuousAt.tendsto.mono_left nhdsWithin_le_nhds
        · filter_upwards [Ioo_mem_nhdsLT hT] with t ht
          show 0 < harmOverrideVar ν δ₀sq T t
          unfold harmOverrideVar
          have h1 : 0 < δ₀sq * (1 - t / T) ^ 2 := by
            have h1m : 0 < 1 - t / T := by rw [sub_pos, div_lt_one hT]; exact ht.2
            positivity
          have h2 : 0 ≤ 4 * ν * t * (T - t) / T := by
            have h1' : 0 ≤ t := le_of_lt ht.1
            have h2' : 0 ≤ T - t := le_of_lt (sub_pos.mpr ht.2)
            positivity
          linarith
      have hinv : Tendsto (fun t => (harmOverrideVar ν δ₀sq T t)⁻¹)
          (nhdsWithin T (Set.Iio T)) atTop :=
        tendsto_inv_nhdsGT_zero.comp hv_lim
      have heq : (fun t => Γ₀ / (Real.pi * harmOverrideVar ν δ₀sq T t)) =
          fun t => (Γ₀ / Real.pi) * (harmOverrideVar ν δ₀sq T t)⁻¹ := by
        funext t; field_simp [Real.pi_ne_zero]
      rw [heq]
      exact Tendsto.const_mul_atTop (by positivity) hinv

/-- **Theorem 90 (`finite_cylinder_flux_reconciliation_unbounded_tube_energy_and_local_axis_pressure`):**
Resolves the Theorem 78(b)/(c) contradiction, repairs Theorem 80(b), and quarantines GS-6
unbounded-domain regressions across Theorems 47, 64, 65, 72, 74, 78(b), and 85(a):
- **(a)** General finite-cylinder radial–axial flux reconciliation on `[0, R] × [-Z, Z]`, global
  no-pure-inflow corollary for periodic/vanishing axial end-caps, and explicit smooth bounded
  divergence-free realization (`localPureInflowUr`, `localPureInflowUz`) achieving 100% pure
  inflow on `[-π/2, π/2]` balanced by axial end-cap flux `2 r² exp(-r²)`, and exact global
  balance on `[-π, π]`;
- **(b)** Exact infinite global energy (`(11π/6) c² R⁵ → ∞`) and dissipation (`12π ν c² R³ → ∞`)
  quarantine for Burgers–Lundgren linear-strain tubes (including arbitrary added swirl), plus
  punctured `1/r` inflow `π (Pe ν)² log(R/r₀) → ∞` diverging BOTH as `R → +∞` AND as `r₀ → 0⁺`;
- **(c)** Exact finite-cylinder axis-pressure identity retaining all four dropped terms
  (`M_{z,t}`, `flux_{rz}`, viscous terms, and `P(R) + U_{r2}(R)`) with exact sign
  `∫ (U_r2 - U_θ2) / r`, explicit recovery of Thm 80(b1), and exact Burgers–Lundgren + harmonic-
  pressure violation witness reversing `P_a(r₀) - P_a(R)` to any target `T ∈ ℝ`;
- **(d)** Exact localized stretched-tube enstrophy flux identity (`HasDerivAt` + algebra), Serrin
  harmonic pressure driving arbitrary `λ_s^{harm}(t)`, unconditional constant-harmonic-strain
  override of Thm 85(a)'s Viscous Memory Quenching, and exact quadratic-polynomial finite-time
  blowup override (`harmOverrideVar`). -/
theorem finite_cylinder_flux_reconciliation_unbounded_tube_energy_and_local_axis_pressure :
    -- Part 90(a): Finite-cylinder radial–axial flux reconciliation & smooth pure-inflow witness
    ((∀ (R Z : ℝ) (u_r F_r u_z u_z_z : ℝ → ℝ → ℝ),
        0 < R → 0 < Z →
        ContinuousOn (fun r => r * ∫ z in (-Z)..Z, u_r r z) (Set.Icc (0 : ℝ) R) →
        ContinuousOn (fun ρ => ρ * (u_z ρ Z - u_z ρ (-Z))) (Set.Icc (0 : ℝ) R) →
        (∀ r ∈ Set.Ioc (0 : ℝ) R,
          HasDerivAt (fun ρ => ρ * ∫ z in (-Z)..Z, u_r ρ z) (∫ z in (-Z)..Z, F_r r z) r ∧
          (∀ z ∈ Set.uIcc (-Z) Z, F_r r z + r * u_z_z r z = 0) ∧
          (∀ z ∈ Set.uIcc (-Z) Z, HasDerivAt (u_z r) (u_z_z r z) z) ∧
          ContinuousOn (u_z_z r) (Set.Icc (-Z) Z) ∧
          ContinuousOn (u_r r) (Set.Icc (-Z) Z)) →
        (∀ r ∈ Set.Icc (0 : ℝ) R,
          (∫ z in (-Z)..Z, r * (max (u_r r z) 0 - max (-u_r r z) 0)) =
            -(∫ ρ in (0 : ℝ)..r, ρ * (u_z ρ Z - u_z ρ (-Z)))) ∧
        (∀ r ∈ Set.Icc (0 : ℝ) R,
          (∀ ρ ∈ Set.Icc (0 : ℝ) r, u_z ρ Z = u_z ρ (-Z)) →
          (∫ z in (-Z)..Z, r * max (u_r r z) 0) = (∫ z in (-Z)..Z, r * max (-u_r r z) 0) ∧
          (0 < r → (∀ z ∈ Set.Icc (-Z) Z, u_r r z ≤ 0) → ∀ z ∈ Set.Icc (-Z) Z, u_r r z = 0))) ∧
      ((∀ r z : ℝ,
          HasDerivAt (fun ρ => ρ * localPureInflowUr ρ z)
            (-2 * r * (1 - r ^ 2) * Real.cos z * Real.exp (-(r ^ 2))) r ∧
          HasDerivAt (fun ζ => localPureInflowUz r ζ)
            (2 * (1 - r ^ 2) * Real.cos z * Real.exp (-(r ^ 2))) z ∧
          (-2 * r * (1 - r ^ 2) * Real.cos z * Real.exp (-(r ^ 2))) +
            r * (2 * (1 - r ^ 2) * Real.cos z * Real.exp (-(r ^ 2))) = 0) ∧
        (∀ r : ℝ, 0 < r →
          (∀ z ∈ Set.Icc (-(Real.pi / 2)) (Real.pi / 2), localPureInflowUr r z ≤ 0) ∧
          (∫ z in (-(Real.pi / 2))..(Real.pi / 2), r * max (localPureInflowUr r z) 0) = 0 ∧
          (∫ z in (-(Real.pi / 2))..(Real.pi / 2), r * max (-localPureInflowUr r z) 0) =
            2 * r ^ 2 * Real.exp (-(r ^ 2)) ∧
          0 < 2 * r ^ 2 * Real.exp (-(r ^ 2)) ∧
          (∫ ρ in (0 : ℝ)..r,
            ρ * (localPureInflowUz ρ (Real.pi / 2) - localPureInflowUz ρ (-(Real.pi / 2)))) =
            2 * r ^ 2 * Real.exp (-(r ^ 2))) ∧
        (∀ r : ℝ, 0 < r →
          (∀ ρ : ℝ, localPureInflowUz ρ Real.pi = 0 ∧ localPureInflowUz ρ (-Real.pi) = 0) ∧
          (∫ z in (-Real.pi)..Real.pi, r * max (localPureInflowUr r z) 0) =
            2 * r ^ 2 * Real.exp (-(r ^ 2)) ∧
          (∫ z in (-Real.pi)..Real.pi, r * max (-localPureInflowUr r z) 0) =
            2 * r ^ 2 * Real.exp (-(r ^ 2))))) ∧
    -- Part 90(b): Infinite global energy & dissipation quarantine
    (((∀ (c ν R : ℝ), 0 < R →
          (∫ r in (0 : ℝ)..R, ∫ z in (-R)..R, blCylEnergyDensity c r z) =
            (11 * Real.pi / 6) * c ^ 2 * R ^ 5 ∧
          (∫ r in (0 : ℝ)..R, ∫ _z in (-R)..R, ν * 2 * Real.pi * r * (6 * c ^ 2)) =
            12 * Real.pi * ν * c ^ 2 * R ^ 3 ∧
          (∀ u_θ : ℝ → ℝ → ℝ,
            ContinuousOn (fun p : ℝ × ℝ => u_θ p.1 p.2) (Set.Icc (0 : ℝ) R ×ˢ Set.Icc (-R) R) →
            ContinuousOn (fun r => ∫ z in (-R)..R, Real.pi * r * (u_θ r z) ^ 2) (Set.Icc (0 : ℝ) R) →
            (11 * Real.pi / 6) * c ^ 2 * R ^ 5 ≤
              ∫ r in (0 : ℝ)..R, ∫ z in (-R)..R,
                (blCylEnergyDensity c r z + Real.pi * r * (u_θ r z) ^ 2))) ∧
        (∀ (c ν : ℝ), c ≠ 0 → 0 < ν →
          Tendsto (fun R : ℝ => (11 * Real.pi / 6) * c ^ 2 * R ^ 5) atTop atTop ∧
          Tendsto (fun R : ℝ => 12 * Real.pi * ν * c ^ 2 * R ^ 3) atTop atTop)) ∧
      ((∀ (r₀ R Pe ν : ℝ), 0 < r₀ → r₀ < R →
          (∫ r in r₀..R, Real.pi * r * (Pe * ν / r) ^ 2) =
            Real.pi * (Pe * ν) ^ 2 * Real.log (R / r₀)) ∧
        (∀ (r₀ Pe ν : ℝ), 0 < r₀ → Pe * ν ≠ 0 →
          Tendsto (fun R : ℝ => Real.pi * (Pe * ν) ^ 2 * Real.log (R / r₀)) atTop atTop) ∧
        (∀ (R Pe ν : ℝ), 0 < R → Pe * ν ≠ 0 →
          Tendsto (fun r₀ : ℝ => Real.pi * (Pe * ν) ^ 2 * Real.log (R / r₀))
            (nhdsWithin 0 (Set.Ioi 0)) atTop))) ∧
    -- Part 90(c): Exact finite-cylinder axis-pressure identity & Burgers–Lundgren violation witness
    ((∀ (r u_r u_r_r u_r_z u_z u_z_z u_θ p_r u_r_t visc_r : ℝ),
        0 < r →
        u_r + r * u_r_r + r * u_z_z = 0 →
        u_r_t + u_r * u_r_r + u_z * u_r_z - u_θ ^ 2 / r + p_r = visc_r →
        p_r + 2 * u_r * u_r_r =
          (u_θ ^ 2 - u_r ^ 2) / r - u_r_t - (u_r_z * u_z + u_r * u_z_z) + visc_r) ∧
      (∀ (r₀ R ν : ℝ) (P U_r2 U_θ2 M_z M_z' M_z'' M_zt flux_rz flux_dzr : ℝ → ℝ),
        0 < r₀ → r₀ ≤ R →
        (∀ r ∈ Set.Icc r₀ R,
          HasDerivAt (fun ρ => P ρ + U_r2 ρ)
            ((U_θ2 r - U_r2 r) / r - M_zt r - flux_rz r +
              ν * (M_z'' r + M_z' r / r - M_z r / r ^ 2 + flux_dzr r)) r) →
        ContinuousOn (fun r => (U_r2 r - U_θ2 r) / r) (Set.Icc r₀ R) →
        ContinuousOn (fun r => M_zt r + flux_rz r -
          ν * (M_z'' r + M_z' r / r - M_z r / r ^ 2 + flux_dzr r)) (Set.Icc r₀ R) →
        ((P r₀ + U_r2 r₀) - (P R + U_r2 R) =
          (∫ r in r₀..R, (U_r2 r - U_θ2 r) / r) +
            (∫ r in r₀..R, (M_zt r + flux_rz r -
              ν * (M_z'' r + M_z' r / r - M_z r / r ^ 2 + flux_dzr r)))) ∧
        ((∀ r ∈ Set.Icc r₀ R,
            M_zt r = 0 ∧ flux_rz r = 0 ∧ M_z r = 0 ∧ M_z' r = 0 ∧ M_z'' r = 0 ∧ flux_dzr r = 0) →
          (P r₀ + U_r2 r₀) - (P R + U_r2 R) = ∫ r in r₀..R, (U_r2 r - U_θ2 r) / r)) ∧
      (∀ (r₀ : ℝ) (P U_r2 U_θ2 : ℝ → ℝ),
        0 < r₀ →
        (∀ R : ℝ, r₀ ≤ R →
          (P r₀ + U_r2 r₀) - (P R + U_r2 R) = ∫ r in r₀..R, (U_r2 r - U_θ2 r) / r) →
        Tendsto (fun R : ℝ => P R + U_r2 R) atTop (nhds 0) →
        Tendsto (fun R : ℝ => ∫ r in r₀..R, (U_r2 r - U_θ2 r) / r)
          atTop (nhds (P r₀ + U_r2 r₀))) ∧
      (∀ (c Z r₀ R : ℝ), 0 < Z → 0 < r₀ → r₀ < R →
        (∀ a r : ℝ, 0 < r →
          let P_a : ℝ → ℝ := fun ρ => Z * (a - c ^ 2) * ρ ^ 2 - (2 / 3 : ℝ) * Z ^ 3 * (2 * c ^ 2 + a)
          let U_r2 : ℝ → ℝ := fun ρ => 2 * Z * c ^ 2 * ρ ^ 2
          let flux_rz : ℝ → ℝ := fun ρ => -4 * c ^ 2 * Z * ρ
          let M_zt : ℝ → ℝ := fun ρ => -2 * Z * a * ρ
          (∫ z in (-Z)..Z, (-(1 / 2 : ℝ) * c ^ 2 * r ^ 2 - 2 * c ^ 2 * z ^ 2 +
            a * (r ^ 2 - 2 * z ^ 2) / 2)) = P_a r ∧
          HasDerivAt (fun ρ => P_a ρ + U_r2 ρ)
            ((0 - U_r2 r) / r - M_zt r - flux_rz r) r ∧
          P_a r₀ - P_a R = Z * (c ^ 2 - a) * (R ^ 2 - r₀ ^ 2)) ∧
        (∀ T : ℝ, ∃ a : ℝ,
          let P_a : ℝ → ℝ := fun ρ => Z * (a - c ^ 2) * ρ ^ 2 - (2 / 3 : ℝ) * Z ^ 3 * (2 * c ^ 2 + a)
          P_a r₀ - P_a R = T))) ∧
    -- Part 90(d): Localized stretched-tube enstrophy identity & harmonic quenching override
    (((∀ (ρ ν χ χ_ρ χ_s u_ρ u_ρ_ρ u_s u_s_s ω ω_t ω_ρ ω_ρρ ω_ax ω_ss lam_loc lam_harm : ℝ),
          0 < ρ →
          u_ρ + ρ * u_ρ_ρ + ρ * u_s_s = 0 →
          ω_t + u_ρ * ω_ρ + u_s * ω_ax =
            (lam_loc + lam_harm) * ω + ν * (ω_ρρ + ω_ρ / ρ + ω_ss) →
          let dF_ρ : ℝ :=
            ν * (χ * ω * ω_ρ + ρ * χ_ρ * ω * ω_ρ + ρ * χ * ω_ρ ^ 2 + ρ * χ * ω * ω_ρρ) -
              (1 / 2 : ℝ) * ((u_ρ + ρ * u_ρ_ρ) * χ * ω ^ 2 + ρ * χ_ρ * u_ρ * ω ^ 2 +
                2 * ρ * χ * u_ρ * ω * ω_ρ)
          let dF_s : ℝ :=
            ν * (ρ * χ_s * ω * ω_ax + ρ * χ * ω_ax ^ 2 + ρ * χ * ω * ω_ss) -
              (1 / 2 : ℝ) * (ρ * u_s_s * χ * ω ^ 2 + ρ * χ_s * u_s * ω ^ 2 +
                2 * ρ * χ * u_s * ω * ω_ax)
          ρ * χ * ω * ω_t + ν * ρ * χ * (ω_ρ ^ 2 + ω_ax ^ 2) =
            ρ * χ * (lam_loc + lam_harm) * ω ^ 2 + dF_ρ + dF_s +
              (1 / 2 : ℝ) * ρ * (u_ρ * χ_ρ + u_s * χ_s) * ω ^ 2 -
              ν * ρ * ω * (χ_ρ * ω_ρ + χ_s * ω_ax)) ∧
        (∀ (ρ s ν χ_ρ χ_s u_ρ_ρ u_s_s ω_ρ ω_ρρ ω_ax ω_ss : ℝ)
          (χ_r χ_a u_r u_a ω_r ω_r' ω_a ω_a' : ℝ → ℝ),
          HasDerivAt χ_r χ_ρ ρ → HasDerivAt u_r u_ρ_ρ ρ →
          HasDerivAt ω_r ω_ρ ρ → ω_r' ρ = ω_ρ → HasDerivAt ω_r' ω_ρρ ρ →
          HasDerivAt χ_a χ_s s → HasDerivAt u_a u_s_s s →
          HasDerivAt ω_a ω_ax s → ω_a' s = ω_ax → HasDerivAt ω_a' ω_ss s →
          HasDerivAt
            (fun t => ν * t * χ_r t * ω_r t * ω_r' t - (1 / 2 : ℝ) * t * χ_r t * u_r t * (ω_r t) ^ 2)
            (ν * (χ_r ρ * ω_r ρ * ω_ρ + ρ * χ_ρ * ω_r ρ * ω_ρ + ρ * χ_r ρ * ω_ρ ^ 2 +
                ρ * χ_r ρ * ω_r ρ * ω_ρρ) -
              (1 / 2 : ℝ) * ((u_r ρ + ρ * u_ρ_ρ) * χ_r ρ * (ω_r ρ) ^ 2 +
                ρ * χ_ρ * u_r ρ * (ω_r ρ) ^ 2 + 2 * ρ * χ_r ρ * u_r ρ * ω_r ρ * ω_ρ)) ρ ∧
          HasDerivAt
            (fun t => ν * ρ * χ_a t * ω_a t * ω_a' t - (1 / 2 : ℝ) * ρ * χ_a t * u_a t * (ω_a t) ^ 2)
            (ν * (ρ * χ_s * ω_a s * ω_ax + ρ * χ_a s * ω_ax ^ 2 + ρ * χ_a s * ω_a s * ω_ss) -
              (1 / 2 : ℝ) * (ρ * u_s_s * χ_a s * (ω_a s) ^ 2 +
                ρ * χ_s * u_a s * (ω_a s) ^ 2 + 2 * ρ * χ_a s * u_a s * ω_a s * ω_ax)) s)) ∧
      (∀ (lam : ℝ → ℝ) (t lam' x y z : ℝ),
        HasDerivAt lam lam' t →
        let p : ℝ → ℝ → ℝ → ℝ := fun x' y' z' =>
          (1 / 4 : ℝ) * (lam' - (1 / 2 : ℝ) * (lam t) ^ 2) * (x' ^ 2 + y' ^ 2) -
            (1 / 2 : ℝ) * (lam' + (lam t) ^ 2) * z' ^ 2
        let A_h : Mat3 := Matrix.diagonal ![-(1 / 2 : ℝ) * lam t, -(1 / 2 : ℝ) * lam t, lam t]
        A_h.trace = 0 ∧
        vortVec A_h = 0 ∧
        HasDerivAt (fun τ => -(1 / 2 : ℝ) * lam τ * x) (-(1 / 2 : ℝ) * lam' * x) t ∧
        HasDerivAt (fun τ => -(1 / 2 : ℝ) * lam τ * y) (-(1 / 2 : ℝ) * lam' * y) t ∧
        HasDerivAt (fun τ => lam τ * z) (lam' * z) t ∧
        HasDerivAt (fun s => p s y z) ((1 / 2 : ℝ) * (lam' - (1 / 2 : ℝ) * (lam t) ^ 2) * x) x ∧
        HasDerivAt (fun s => p x s z) ((1 / 2 : ℝ) * (lam' - (1 / 2 : ℝ) * (lam t) ^ 2) * y) y ∧
        HasDerivAt (fun s => p x y s) (-(lam' + (lam t) ^ 2) * z) z ∧
        (-(1 / 2 : ℝ) * lam' * x + (-(1 / 2 : ℝ) * lam t * x) * (-(1 / 2 : ℝ) * lam t) +
          (1 / 2 : ℝ) * (lam' - (1 / 2 : ℝ) * (lam t) ^ 2) * x = 0) ∧
        (lam' * z + (lam t * z) * lam t + (-(lam' + (lam t) ^ 2) * z) = 0) ∧
        ((1 / 2 : ℝ) * (lam' - (1 / 2 : ℝ) * (lam t) ^ 2) +
          (1 / 2 : ℝ) * (lam' - (1 / 2 : ℝ) * (lam t) ^ 2) - (lam' + (lam t) ^ 2) = 2 * invQ A_h) ∧
        p x y z = (-(1 / 8 : ℝ) * (lam t) ^ 2 * (x ^ 2 + y ^ 2) - (1 / 2 : ℝ) * (lam t) ^ 2 * z ^ 2) +
          (1 / 2 : ℝ) * lam' * serrinH2 x y z) ∧
      (∀ (Γ₀ ν δ₀sq T M c₀ : ℝ) (lam_loc v : ℝ → ℝ),
        0 < Γ₀ → 0 < ν → 0 < δ₀sq → 0 < T → 4 * ν / δ₀sq < c₀ →
        (∀ s ∈ Set.Icc (0 : ℝ) T, -M ≤ lam_loc s) →
        v 0 = δ₀sq →
        (∀ s ∈ Set.Icc (0 : ℝ) T, HasDerivAt v (4 * ν - (lam_loc s + (M + c₀)) * v s) s) →
        (∀ t ∈ Set.Icc (0 : ℝ) T,
          0 < v t ∧
          v t ≤ δ₀sq * Real.exp (-c₀ * t) + (4 * ν / c₀) * (1 - Real.exp (-c₀ * t))) ∧
        (∀ t ∈ Set.Ioc (0 : ℝ) T,
          v t < δ₀sq ∧ δ₀sq < δ₀sq + 4 * ν * t ∧
          Γ₀ / (Real.pi * (δ₀sq + 4 * ν * t)) < Γ₀ / (Real.pi * δ₀sq) ∧
          Γ₀ / (Real.pi * δ₀sq) < Γ₀ / (Real.pi * v t))) ∧
      (∀ (Γ₀ ν δ₀sq T : ℝ), 0 < Γ₀ → 0 < ν → 0 < δ₀sq → 0 < T →
        harmOverrideVar ν δ₀sq T 0 = δ₀sq ∧
        (∀ t ∈ Set.Ico (0 : ℝ) T,
          HasDerivAt (harmOverrideVar ν δ₀sq T)
            (4 * ν - (2 / (T - t)) * harmOverrideVar ν δ₀sq T t) t ∧
          0 < harmOverrideVar ν δ₀sq T t) ∧
        Tendsto (harmOverrideVar ν δ₀sq T) (nhdsWithin T (Set.Iio T)) (nhds 0) ∧
        Tendsto (fun t => Γ₀ / (Real.pi * harmOverrideVar ν δ₀sq T t))
          (nhdsWithin T (Set.Iio T)) atTop)) :=
  ⟨thm90_part_a, thm90_part_b, thm90_part_c, thm90_part_d⟩

end

end F02NavierStokes.ChartSafeLocalBarriersAndGlobalSectionAudit
