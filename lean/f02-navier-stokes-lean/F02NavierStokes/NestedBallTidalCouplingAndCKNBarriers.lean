import F02NavierStokes.ChartSafeLocalBarriersAndGlobalSectionAudit

/-!
# Module 35: Nested-Ball Tidal Coupling, Dyadic Annulus Screening, and CKN Scale-Synchronization Barriers

Machine-checked Lean 4.35.0 formalization of **Theorems 91–95**, advancing Module 34's
chart-safe foundation (`ChartSafeLocalBarriersAndGlobalSectionAudit`) onto finite concentric
ball/cylinder towers `B_r ⊂ B_{2r} ⊂ ... ⊂ B_{2^K r} = B_{R₀}` under the Zero-Global-Section
Gate (5/5 GREEN — zero `p(∞) = 0`, zero global `E₀`, zero eigenframes):

1. **Theorem 91 (`solid_harmonic_hessian_screening_and_concentric_ball_bounds`):**
   - Universal degree-`2m` radial homogeneity scaling `ballAvg3D (θ R) g = θ^(2m) ballAvg3D R g`
     separating `ℓ = 2` zero-screening (`1`) from `ℓ ≥ 3` geometric screening (`θ^(2(ℓ-2))`),
     with `HasDerivAt` + exact closed-form `ballAvg3D` certification for `harmH2`, `harmH3`, and
     `serrinH4`.
   - Exact general non-axisymmetric orthogonal expansion on `B_R` (`1`, `R²/5`, `R⁴/70`,
     `(4/21) R⁶`, `(64/33) R⁸`), sharp chart-local `L²`-to-gradient (`5`) and `L²`-to-Hessian
     (`70`) ceilings with arbitrary orthogonal continuous harmonic remainder `r_{≥ 3}`, and exact
     non-harmonic counter-witness `f(x,y,z) = x² + y² + z²` (`175 > 70`).
   - Exact parabolic scaling criticality (`λ⁴` strain residual, `λ⁰` dimensionless tidal-to-strain
     ratios, `λ⁰` CKN `cknD` invariance via Thm 88(c), and `λ⁸` Hessian ceiling covariance) plus
     sharp `ℓ = 2` attainment witness `h_{2,a}`.
2. **Theorem 92 (`dyadic_annulus_tidal_screening_and_neighbor_shell_dominance`):**
   - Exact `HasDerivAt` derivation of Newtonian quadrupole `K(y) = ∇²(1/(4π|y|))` (`√6/(4π|y|³)`,
     `O(3)`-equivariant) and 4th-order velocity-quadratic dipolar kernel
     `H(y):(u⊗u) = (u·∇)² K(y)` with exact degree-4 polynomial Frobenius norm, both exact SOS
     gaps (`864 - (...) = 90(...)(...) ≥ 0` and `(...) - 224 = 10(9(y·u)² - |y|²|u|²)² ≥ 0`),
     sharp two-sided envelope `[√14/(π|y|⁵), 3√6/(π|y|⁵)] |u|²`, and explicit upper/lower
     attainment witnesses.
   - Pointwise `|2 Q| ≤ ‖A‖_F²`, exact finite geometric sums & neighbor-shell `A₀` dominance
     fractions (`> 3/4`, `> 7/8`, `> 15/16`), matrix Frobenius triangle inequality, and exact
     dyadic tower screening bounds (`4⁻ᵏ` `Q`-Morrey, `8⁻ᵏ` fixed-`L¹`, `16⁻ᵏ` scale-critical
     velocity-Morrey & spatial `N_Q`).
   - Explicit `C¹` compactly supported neighbor-shell witness `f_r` on `A₀ = [r, 2r]` with exact
     closed-form 3D annular tidal integral `-(1/(75 r⁴)) diag(-1, -1, 2)`, exact `L¹`-Morrey
     norm `22π/(35√3)`, efficiency `14√3/165 ∈ (0, 1)`, and raw `4 log 2 - 11/4 > 0` witness.
   - Exact finite-tower boundary-vs-annulus split & far-field `4⁻ᴷ` / `16⁻ᴷ` decoupling limits
     (zero `p(∞) = 0`).
3. **Theorem 93 (`ckn_local_cocycle_and_campanato_morrey_regularity_dichotomy`):**
   - Explicit `C²` quintic Hermite cutoff `cknCutoffStep` (`|η₁'| ≤ 15/8`, `|η₁''| ≤ 6`), exact
     pointwise time-dependent CKN energy-flux cocycle identity with explicit `p_loc + p_harm`
     split (`HasDerivAt`), Young `(3, 3/2)`, concentric `Q_{2r}` Hölder constant `16`, and
     chart-local CKN algebraic energy-flux inequality (`16`, `14/3`, `8/3`).
   - Exact degree-6 SOS convexity of `rpow32`, pure degree-`ℓ` harmonic contraction (`θ^(5/2)`
     for `ℓ = 1`, `θ⁴` for `ℓ = 2`), exact constant-`1` contraction `θ^(5/2)` for every mixed
     `ℓ = 1 + ℓ = 2` field with arbitrary non-smooth time dependence, and non-trivial sharpness
     attainment witnesses.
   - Sub-threshold geometric contraction (`Y(0) ≤ ε_* ⇒ Y(n) ≤ (1/2)^n Y(0) → 0`) vs. exact
     super-threshold scale-invariant fixed point `Y_* > 4 ε_*` and blowup branch `Y_sup(n) → ∞`.
4. **Theorem 94 (`tidal_collapse_ckn_flux_cost_and_multiscale_synchronization_barrier`):**
   - Exact Ohkitani–Gibbon axial tidal cost `-Π_ss = α(α+1)/(T-t)²`,
     `-Π°_{harm,ss} = α(α+2)/(2(T-t)²)`, `‖Π°_harm‖_F = √(3/2) α(α+2)/(2(T-t)²)`, `α = 2`
     values (`6`, `4`, `2√6`), divergence as `t → T⁻`, and bridge to `harmOverrideVar` (Thm 90(d)).
   - Fixed-outer-shell collapse impossibility via first-crossing Riccati barriers: strain cap
     `λ_s(t) ≤ Λ_max`, strict positive variance arrest floor `0 < v_min ≤ v(t)`, peak vorticity
     cap `Γ₀/(π v_min)`, and exact `tanh` Riccati saturation witness.
   - Exact simplification `√(2/3) dipolarTowerConst = 32/(5π)`, necessary radius-collapse law
     `R_n⁴ ≤ (32/(5π c₀)) A_n (T - t_n)²`, viscous core floor `3 ν (T - t_n) ≤ v(t_n)` (`n ≥ 1`),
     uniform viscosity-quantized CKN flux tax `(45π/8) ν² ≤ A_n`, diverging cumulative sum, and
     summable-flux finite-generation arrest corollary.
   - Constructive finite-time, finite-energy, scale-critical synchronized cascade witness
     (`δ₀² = 4νT`, `R₀ = 2√(νT)`, `A_* = 10πν²`, `∑ R_n A_* < 2 R₀ A_* < ∞`).
5. **Theorem 95 (`basis_free_tidal_alignment_and_o3_invariant_energy_barrier`):**
   - Exact `HasDerivAt` local/harmonic Ohkitani–Gibbon splitting valid everywhere including
     `|ω| = 0` (via Thm 86(c)) and full `O(3)` invariance under rotations, reflections, and
     axial sign `σ = ±1`.
   - Sharp `√(2/3)` basis-free traceless tidal envelope and exact attainment witness
     `axisymTidalMat a`.
   - Basis-free quartic trace `tr(S⁴) = ½ S₂²`, `‖S²_∘‖_F² = ⅙ S₂²`, sharp `I₂ ≤ (2/3) S₂ W₂`,
     general basis-free trapping ceiling `W₂'' < 0` with Lagrange stretching envelope, and pure
     `S₂/W₂` isotropic-local corollary (`β ∈ [0, 1/6)`).
   - Pure-integer basis-free sign-reversal witness on the `λ₁ = λ₂ = -1` degeneracy locus:
     all 4 local braking diagnostics (`+6, +50, +625/6, -25/3`), exact rational tidal share
     `3/4 ∈ (0.44, 0.85)` and sum-ratio `∈ (0.44, 0.85)`, and simultaneous sign flip of all 4
     diagnostics (`-12, -100, -275/6, +875/3`).

Zero `sorry`, zero custom axioms, `-DautoImplicit=false`.
-/

namespace F02NavierStokes.NestedBallTidalCouplingAndCKNBarriers

open scoped BigOperators
open MeasureTheory
open Filter
open Matrix
open F02NavierStokes.LinearAlgebra3D
open F02NavierStokes.PressureHessianVieillefosseAndSelfDecompression
open F02NavierStokes.ChartSafeLocalBarriersAndGlobalSectionAudit

noncomputable section

-- ============================================================================
-- Public Definitions for Theorems 91–95
-- ============================================================================

/-- Exact 3D partial-derivative gradient `∇f(x, y, z) = (gx, gy, gz)` certified via `HasDerivAt`. -/
def HasGrad3D (f : ℝ → ℝ → ℝ → ℝ) (gx gy gz x y z : ℝ) : Prop :=
  HasDerivAt (fun s => f s y z) gx x ∧
  HasDerivAt (fun s => f x s z) gy y ∧
  HasDerivAt (fun s => f x y s) gz z

/-- Exact 3D solid-ball average `(1 / |B_R|) ∫_{B_R} f(x, y, z) dx dy dz` written in spherical
coordinates `(r, μ = cos ϑ, φ) ∈ [0, R] × [-1, 1] × [0, 2π]` via iterated `intervalIntegral`. -/
def ballAvg3D (R : ℝ) (f : ℝ → ℝ → ℝ → ℝ) : ℝ :=
  (3 / (4 * Real.pi * R ^ 3)) *
    ∫ r in (0 : ℝ)..R, ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
      r ^ 2 * f (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ)
                (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ)
                (r * μ)

/-- Canonical degree-2 solid harmonic `h₂(x, y, z) = 2 z² - x² - y² = -2 · serrinH2 x y z`. -/
def harmH2 (x y z : ℝ) : ℝ := 2 * z ^ 2 - x ^ 2 - y ^ 2

/-- Canonical degree-3 solid harmonic `h₃(x, y, z) = z (2 z² - 3 x² - 3 y²)`. -/
def harmH3 (x y z : ℝ) : ℝ := z * (2 * z ^ 2 - 3 * x ^ 2 - 3 * y ^ 2)

/-- Squared gradient norm `|∇h₂|²` of `harmH2`. -/
def harmH2GradSq (x y z : ℝ) : ℝ := (-2 * x) ^ 2 + (-2 * y) ^ 2 + (4 * z) ^ 2

/-- Squared gradient norm `|∇h₃|²` of `harmH3`. -/
def harmH3GradSq (x y z : ℝ) : ℝ :=
  (-6 * x * z) ^ 2 + (-6 * y * z) ^ 2 + (6 * z ^ 2 - 3 * x ^ 2 - 3 * y ^ 2) ^ 2

/-- Squared Frobenius Hessian norm `‖∇²h₃‖_F² = 72(x² + y² + 3 z²)` of `harmH3`. -/
def harmH3HessSq (x y z : ℝ) : ℝ := 72 * (x ^ 2 + y ^ 2 + 3 * z ^ 2)

/-- Exact partial derivatives of `serrinH4`. -/
def serrinH4GradX (x y z : ℝ) : ℝ := 12 * x * (x ^ 2 + y ^ 2 - 4 * z ^ 2)
def serrinH4GradY (x y z : ℝ) : ℝ := 12 * y * (x ^ 2 + y ^ 2 - 4 * z ^ 2)
def serrinH4GradZ (x y z : ℝ) : ℝ := 16 * z * (2 * z ^ 2 - 3 * x ^ 2 - 3 * y ^ 2)

/-- Squared gradient norm `|∇h₄|²` of `serrinH4`. -/
def serrinH4GradSq (x y z : ℝ) : ℝ :=
  (serrinH4GradX x y z) ^ 2 + (serrinH4GradY x y z) ^ 2 + (serrinH4GradZ x y z) ^ 2

/-- Squared Frobenius Hessian norm `‖∇²h₄‖_F²` of `serrinH4`. -/
def serrinH4HessSq (x y z : ℝ) : ℝ :=
  288 * (48 * z ^ 4 + 16 * z ^ 2 * (x ^ 2 + y ^ 2) + 13 * (x ^ 2 + y ^ 2) ^ 2)

/-- General degree-≤2 harmonic polynomial `c₀ + g·x + (1/2) xᵀ H x` for any `c₀ : ℝ`, `g : Vec3`,
and symmetric traceless `H : Mat3`. -/
def quadHarmPoly (c₀ : ℝ) (g : Vec3) (H : Mat3) (x y z : ℝ) : ℝ :=
  let v : Vec3 := ![x, y, z]
  c₀ + vecDot g v + (1 / 2 : ℝ) * quadForm v H

/-- Pointwise symmetric strain-equation residual
`S_t + S² + (1/4)(ω ⊗ ω - |ω|² I) + P_loc + P_harm - ν ΔS`. -/
def strainEqResidual (ν : ℝ) (S S_t lapS P_loc P_harm : Mat3) (ω : Vec3) : Mat3 :=
  S_t + S * S + (1 / 4 : ℝ) • (outerProd ω ω - vecSqNorm ω • (1 : Mat3)) +
    P_loc + P_harm - ν • lapS

/-- Exact Newtonian quadrupole tidal kernel `K_{ij}(y) = (3 y_i y_j - |y|² δ_{ij}) / (4π |y|⁵)`. -/
def newtonQuadKernel (y : Vec3) : Mat3 :=
  let r2 := vecSqNorm y
  let r := Real.sqrt r2
  Matrix.of fun i j =>
    (3 * y i * y j - r2 * (if i = j then (1 : ℝ) else 0)) / (4 * Real.pi * r ^ 5)

/-- Exact first directional derivative `(u · ∇) K(y)` of the Newtonian quadrupole kernel. -/
def dipolarFirstDeriv (y u : Vec3) : Mat3 :=
  let r2 := vecSqNorm y
  let r := Real.sqrt r2
  let yu := vecDot y u
  Matrix.of fun i j =>
    (-15 * yu * y i * y j + 3 * r2 * (y i * u j + u i * y j) +
      3 * r2 * yu * (if i = j then (1 : ℝ) else 0)) / (4 * Real.pi * r ^ 7)

/-- Exact 4th-order velocity-quadratic dipolar kernel contraction
`H(y) : (u ⊗ u) = (u · ∇)² K(y)` arising from double-IBP on `2Q = -∂_m ∂_n (u_m u_n)`. -/
def dipolarVelKernel (y u : Vec3) : Mat3 :=
  let r2 := vecSqNorm y
  let r := Real.sqrt r2
  let yu := vecDot y u
  let u2 := vecSqNorm u
  Matrix.of fun i j =>
    ((105 * yu ^ 2 - 15 * r2 * u2) * y i * y j
      - 30 * r2 * yu * (y i * u j + u i * y j)
      + 6 * r2 ^ 2 * u i * u j
      + (3 * r2 ^ 2 * u2 - 15 * r2 * yu ^ 2) * (if i = j then (1 : ℝ) else 0)) /
      (4 * Real.pi * r ^ 9)

/-- Smooth `C¹` scale-critical radial bump on neighbor annulus `A₀ = [r, 2r]`:
`g(r, ρ) = ρ (ρ - r)² (2r - ρ)² / r⁹` (vanishes to 2nd order at `ρ = r, 2r`). -/
def neighborShellRadial (r ρ : ℝ) : ℝ :=
  ρ * (ρ - r) ^ 2 * (2 * r - ρ) ^ 2 / r ^ 9

/-- Exact unnormalized `C¹` radial bump `g₁(r, ρ) = (ρ - r)² (2r - ρ)²` on `[r, 2r]`. -/
def neighborShellRadialRaw (r ρ : ℝ) : ℝ :=
  (ρ - r) ^ 2 * (2 * r - ρ) ^ 2

/-- Elementary `3/2`-power `rpow32 x = x * √x` (zero `Real.rpow` friction for `x ≥ 0`). -/
def rpow32 (x : ℝ) : ℝ := x * Real.sqrt x

/-- Explicit `C²` quintic Hermite step cutoff on `[1, 2]`:
`η₁(s) = 1 - 10(s - 1)³ + 15(s - 1)⁴ - 6(s - 1)⁵` (`η₁(1)=1, η₁(2)=0, η₁'(1)=η₁'(2)=η₁''(1)=η₁''(2)=0`). -/
def cknCutoffStep (s : ℝ) : ℝ :=
  1 - 10 * (s - 1) ^ 3 + 15 * (s - 1) ^ 4 - 6 * (s - 1) ^ 5

/-- Exact first derivative `η₁'(s) = -30(s - 1)²(2 - s)²` of `cknCutoffStep`. -/
def cknCutoffStepDeriv (s : ℝ) : ℝ := -30 * (s - 1) ^ 2 * (2 - s) ^ 2

/-- Exact second derivative `η₁''(s) = 60(s - 1)(2 - s)(2s - 3)` of `cknCutoffStep`. -/
def cknCutoffStepDeriv2 (s : ℝ) : ℝ := 60 * (s - 1) * (2 - s) * (2 * s - 3)

/-- CKN `L^{3/2}` functional directly on a scalar field `h(x, y, z, t)` via `rpow32 |h|`,
reusing Module 34's `cknD`. -/
def cknDField (h : ℝ → ℝ → ℝ → ℝ → ℝ) (r : ℝ) : ℝ :=
  cknD (fun x y z t => rpow32 |h x y z t|) r

/-- Exact Campanato–Morrey CKN iteration map `F(y) = ρ y + κ y √y`. -/
def campanatoStep (ρ κ y : ℝ) : ℝ := ρ * y + κ * rpow32 y

/-- Exact Riccati strain ceiling `Λ_max = max (lam₀) (√(√(2/3) * M₀))` under fixed-shell tidal bound `M₀`. -/
def fixedShellStrainCap (lam₀ M₀ : ℝ) : ℝ :=
  max lam₀ (Real.sqrt (Real.sqrt (2 / 3 : ℝ) * M₀))

/-- Exact positive stretched-tube variance arrest floor `v_min = min δ₀² (4 ν / Λ_max)`. -/
def fixedShellVarFloor (ν δ₀sq lam₀ M₀ : ℝ) : ℝ :=
  min δ₀sq (4 * ν / fixedShellStrainCap lam₀ M₀)

/-- Dyadic collapse times `t_n = T (1 - (1/4)^n)` (`T - t_n = T · (1/4)^n`). -/
def dyadicCollapseTime (T : ℝ) (n : ℕ) : ℝ := T * (1 - (1 / 4 : ℝ) ^ n)

/-- Full-tower `16⁻ᵏ` dipolar screening constant `C_scr = 16 √6 / (5 π)`. -/
def dipolarTowerConst : ℝ := 16 * Real.sqrt 6 / (5 * Real.pi)

/-- Axisymmetric traceless tidal stretching matrix `a · diag(-1, -1, 2)`. -/
def axisymTidalMat (a : ℝ) : Mat3 := Matrix.diagonal ![-a, -a, 2 * a]

/-- Pure-integer basis-free tidal sign-reversal witness matching DNS Exp 4 (`tidal_share = 3/4 = 0.75`):
`S = diag(-1, -1, 2)`, `ω = (0, 0, 5)`, `Π_loc° = diag(5, -7, 2)`, `Π_harm° = diag(3, 3, -6)`. -/
def reversalWitnessS : Mat3 := Matrix.diagonal ![-1, -1, 2]
def reversalWitnessOmega : Vec3 := ![0, 0, 5]
def reversalWitnessPloc0 : Mat3 := Matrix.diagonal ![5, -7, 2]
def reversalWitnessPharm0 : Mat3 := Matrix.diagonal ![3, 3, -6]

-- ============================================================================
-- Private Shared Algebraic, Calculus, and Spherical-Integral Helpers
-- ============================================================================

private lemma mat3_sym_entries' {M : Mat3} (hM : Mᵀ = M) :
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

private lemma trace_expand3 (A : Mat3) :
    A.trace = A 0 0 + A 1 1 + A 2 2 := by
  simp only [Matrix.trace, Matrix.diag, Fin.sum_univ_three]

private lemma hsNormSq_expand3 (A : Mat3) :
    hsNormSq A =
      A 0 0 ^ 2 + A 0 1 ^ 2 + A 0 2 ^ 2 +
      A 1 0 ^ 2 + A 1 1 ^ 2 + A 1 2 ^ 2 +
      A 2 0 ^ 2 + A 2 1 ^ 2 + A 2 2 ^ 2 := by
  simp only [hsNormSq, hsInner, Matrix.trace, Matrix.diag, Matrix.mul_apply,
    Matrix.transpose_apply, Fin.sum_univ_three]
  ring

private lemma hsNormSq_smul3 (c : ℝ) (A : Mat3) :
    hsNormSq (c • A) = c ^ 2 * hsNormSq A := by
  rw [hsNormSq_expand3, hsNormSq_expand3]
  simp only [Matrix.smul_apply, smul_eq_mul]
  ring

private lemma hasDerivAt_sqrt_pos_m35 {x : ℝ} (hx : 0 < x) :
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

private lemma hasDerivAt_comp_sqrt_m35 {f : ℝ → ℝ} {f' x : ℝ}
    (hf : HasDerivAt f f' x) (hpos : 0 < f x) :
    HasDerivAt (fun s => Real.sqrt (f s)) (f' / (2 * Real.sqrt (f x))) x := by
  have h := (hasDerivAt_sqrt_pos_m35 hpos).comp x hf
  refine h.congr_deriv ?_
  ring

private lemma sqrt_hsNormSq_add_le (A B : Mat3) :
    Real.sqrt (hsNormSq (A + B)) ≤ Real.sqrt (hsNormSq A) + Real.sqrt (hsNormSq B) := by
  have hA : 0 ≤ hsNormSq A := hsNormSq_nonneg A
  have hB : 0 ≤ hsNormSq B := hsNormSq_nonneg B
  have hexp : hsNormSq (A + B) = hsNormSq A + 2 * hsInner A B + hsNormSq B := by
    simp only [hsNormSq, hsInner, Matrix.transpose_add, Matrix.add_mul, Matrix.mul_add,
      Matrix.trace_add]
    have hcomm : (Bᵀ * A).trace = (Aᵀ * B).trace := by
      rw [← Matrix.trace_transpose, Matrix.transpose_mul, Matrix.transpose_transpose]
    linarith
  have hcs : hsInner A B ≤ Real.sqrt (hsNormSq A) * Real.sqrt (hsNormSq B) := by
    have hsq := hsInner_sq_le A B
    have hrhs_nn : 0 ≤ Real.sqrt (hsNormSq A) * Real.sqrt (hsNormSq B) := by positivity
    have hrhs_sq : (Real.sqrt (hsNormSq A) * Real.sqrt (hsNormSq B)) ^ 2 =
        hsNormSq A * hsNormSq B := by
      rw [mul_pow, Real.sq_sqrt hA, Real.sq_sqrt hB]
    nlinarith
  have hle : hsNormSq (A + B) ≤ (Real.sqrt (hsNormSq A) + Real.sqrt (hsNormSq B)) ^ 2 := by
    have hr : (Real.sqrt (hsNormSq A) + Real.sqrt (hsNormSq B)) ^ 2 =
        hsNormSq A + 2 * (Real.sqrt (hsNormSq A) * Real.sqrt (hsNormSq B)) + hsNormSq B := by
      rw [add_sq, Real.sq_sqrt hA, Real.sq_sqrt hB]
      ring
    linarith
  have hnn : 0 ≤ Real.sqrt (hsNormSq A) + Real.sqrt (hsNormSq B) := by positivity
  calc Real.sqrt (hsNormSq (A + B))
      ≤ Real.sqrt ((Real.sqrt (hsNormSq A) + Real.sqrt (hsNormSq B)) ^ 2) :=
        Real.sqrt_le_sqrt hle
    _ = Real.sqrt (hsNormSq A) + Real.sqrt (hsNormSq B) := Real.sqrt_sq hnn

private lemma sqrt_hsNormSq_sum_range_le (K : ℕ) (M : ℕ → Mat3) :
    Real.sqrt (hsNormSq (∑ k ∈ Finset.range K, M k)) ≤
      ∑ k ∈ Finset.range K, Real.sqrt (hsNormSq (M k)) := by
  induction K with
  | zero =>
    simp [hsNormSq_expand3]
  | succ K ih =>
    rw [Finset.sum_range_succ, Finset.sum_range_succ]
    linarith [sqrt_hsNormSq_add_le (∑ k ∈ Finset.range K, M k) (M K), ih]

-- Elementary polynomial & trig integrals via FTC

private lemma int_pow_ab (a b : ℝ) (n : ℕ) :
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

private lemma int_cos_2pi : ∫ φ in (0 : ℝ)..(2 * Real.pi), Real.cos φ = 0 := by
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := Real.sin) (f' := Real.cos) (a := 0) (b := 2 * Real.pi)
    (fun φ _ => Real.hasDerivAt_sin φ)
    (Continuous.intervalIntegrable (by fun_prop) _ _)
  rw [hftc]; simp [Real.sin_two_pi]

private lemma int_sin_2pi : ∫ φ in (0 : ℝ)..(2 * Real.pi), Real.sin φ = 0 := by
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := -Real.cos) (f' := Real.sin) (a := 0) (b := 2 * Real.pi)
    (fun φ _ => by simpa using (Real.hasDerivAt_cos φ).neg)
    (Continuous.intervalIntegrable Real.continuous_sin _ _)
  rw [hftc]; simp [Real.cos_two_pi]

private lemma int_cos_sq_2pi : ∫ φ in (0 : ℝ)..(2 * Real.pi), (Real.cos φ) ^ 2 = Real.pi := by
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
        refine (h2a.div_const 4).congr_deriv ?_
        ring
      refine (h1.add h2).congr_deriv ?_
      rw [Real.cos_two_mul]
      ring)
    (Continuous.intervalIntegrable (by fun_prop) _ _)
  rw [hftc]
  have hs : Real.sin (2 * (2 * Real.pi)) = 0 := by
    rw [show 2 * (2 * Real.pi) = (4 : ℕ) * Real.pi by ring]
    exact Real.sin_nat_mul_pi 4
  rw [hs]
  simp

private lemma int_sin_sq_2pi : ∫ φ in (0 : ℝ)..(2 * Real.pi), (Real.sin φ) ^ 2 = Real.pi := by
  have h1 : ∫ φ in (0 : ℝ)..(2 * Real.pi), ((Real.sin φ) ^ 2 + (Real.cos φ) ^ 2) = 2 * Real.pi := by
    have heq : (fun φ : ℝ => (Real.sin φ) ^ 2 + (Real.cos φ) ^ 2) = fun _ => (1 : ℝ) := by
      funext φ; exact Real.sin_sq_add_cos_sq φ
    rw [heq, intervalIntegral.integral_const, smul_eq_mul]
    ring
  rw [intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
    (Continuous.intervalIntegrable (by fun_prop) _ _), int_cos_sq_2pi] at h1
  linarith

private lemma int_cos_sin_2pi :
    ∫ φ in (0 : ℝ)..(2 * Real.pi), Real.cos φ * Real.sin φ = 0 := by
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := fun φ => (Real.sin φ) ^ 2 / 2)
    (f' := fun φ => Real.cos φ * Real.sin φ)
    (a := 0) (b := 2 * Real.pi)
    (fun φ _ => by
      have h := ((Real.hasDerivAt_sin φ).pow 2).div_const 2
      refine h.congr_deriv ?_
      ring)
    (Continuous.intervalIntegrable (by fun_prop) _ _)
  rw [hftc]
  simp [Real.sin_two_pi]

private lemma int_cos_cube_2pi :
    ∫ φ in (0 : ℝ)..(2 * Real.pi), (Real.cos φ) ^ 3 = 0 := by
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := fun φ => Real.sin φ - (Real.sin φ) ^ 3 / 3)
    (f' := fun φ => (Real.cos φ) ^ 3)
    (a := 0) (b := 2 * Real.pi)
    (fun φ _ => by
      have h := (Real.hasDerivAt_sin φ).sub (((Real.hasDerivAt_sin φ).pow 3).div_const 3)
      refine h.congr_deriv ?_
      have hsc := Real.sin_sq_add_cos_sq φ
      norm_num
      linear_combination -Real.cos φ * hsc)
    (Continuous.intervalIntegrable (by fun_prop) _ _)
  rw [hftc]
  simp [Real.sin_two_pi]

private lemma int_sin_cube_2pi :
    ∫ φ in (0 : ℝ)..(2 * Real.pi), (Real.sin φ) ^ 3 = 0 := by
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := fun φ => -Real.cos φ + (Real.cos φ) ^ 3 / 3)
    (f' := fun φ => (Real.sin φ) ^ 3)
    (a := 0) (b := 2 * Real.pi)
    (fun φ _ => by
      have h := (Real.hasDerivAt_cos φ).neg.add (((Real.hasDerivAt_cos φ).pow 3).div_const 3)
      refine h.congr_deriv ?_
      have hsc := Real.sin_sq_add_cos_sq φ
      norm_num
      linear_combination -Real.sin φ * hsc)
    (Continuous.intervalIntegrable (by fun_prop) _ _)
  rw [hftc]
  simp [Real.cos_two_pi]

private lemma int_cos_sq_sin_2pi :
    ∫ φ in (0 : ℝ)..(2 * Real.pi), (Real.cos φ) ^ 2 * Real.sin φ = 0 := by
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := fun φ => -((Real.cos φ) ^ 3 / 3))
    (f' := fun φ => (Real.cos φ) ^ 2 * Real.sin φ)
    (a := 0) (b := 2 * Real.pi)
    (fun φ _ => by
      have h := (((Real.hasDerivAt_cos φ).pow 3).div_const 3).neg
      refine h.congr_deriv ?_
      norm_num; ring)
    (Continuous.intervalIntegrable (by fun_prop) _ _)
  rw [hftc]
  simp [Real.cos_two_pi]

private lemma int_cos_sin_sq_2pi :
    ∫ φ in (0 : ℝ)..(2 * Real.pi), Real.cos φ * (Real.sin φ) ^ 2 = 0 := by
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := fun φ => (Real.sin φ) ^ 3 / 3)
    (f' := fun φ => Real.cos φ * (Real.sin φ) ^ 2)
    (a := 0) (b := 2 * Real.pi)
    (fun φ _ => by
      have h := ((Real.hasDerivAt_sin φ).pow 3).div_const 3
      refine h.congr_deriv ?_
      norm_num; ring)
    (Continuous.intervalIntegrable (by fun_prop) _ _)
  rw [hftc]
  simp [Real.sin_two_pi]

private lemma int_cos_pow4_2pi :
    ∫ φ in (0 : ℝ)..(2 * Real.pi), (Real.cos φ) ^ 4 = 3 * Real.pi / 4 := by
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := fun φ => (3 / 8 : ℝ) * φ + Real.sin (2 * φ) / 4 + Real.sin (4 * φ) / 32)
    (f' := fun φ => (Real.cos φ) ^ 4)
    (a := 0) (b := 2 * Real.pi)
    (fun φ _ => by
      have h1 : HasDerivAt (fun x : ℝ => (3 / 8 : ℝ) * x) (3 / 8) φ := by
        simpa using (hasDerivAt_id φ).const_mul (3 / 8 : ℝ)
      have h2 : HasDerivAt (fun x : ℝ => Real.sin (2 * x) / 4) (Real.cos (2 * φ) / 2) φ := by
        have ha := (Real.hasDerivAt_sin (2 * φ)).comp φ
          (by simpa using (hasDerivAt_id φ).const_mul (2 : ℝ))
        refine (ha.div_const 4).congr_deriv ?_; ring
      have h3 : HasDerivAt (fun x : ℝ => Real.sin (4 * x) / 32) (Real.cos (4 * φ) / 8) φ := by
        have ha := (Real.hasDerivAt_sin (4 * φ)).comp φ
          (by simpa using (hasDerivAt_id φ).const_mul (4 : ℝ))
        refine (ha.div_const 32).congr_deriv ?_; ring
      refine ((h1.add h2).add h3).congr_deriv ?_
      have hc4 : Real.cos (4 * φ) = 2 * (Real.cos (2 * φ)) ^ 2 - 1 := by
        rw [show 4 * φ = 2 * (2 * φ) by ring, Real.cos_two_mul]
      rw [hc4, Real.cos_two_mul]
      ring)
    (Continuous.intervalIntegrable (by fun_prop) _ _)
  rw [hftc]
  have hs2 : Real.sin (2 * (2 * Real.pi)) = 0 := by
    rw [show 2 * (2 * Real.pi) = (4 : ℕ) * Real.pi by ring]; exact Real.sin_nat_mul_pi 4
  have hs4 : Real.sin (4 * (2 * Real.pi)) = 0 := by
    rw [show 4 * (2 * Real.pi) = (8 : ℕ) * Real.pi by ring]; exact Real.sin_nat_mul_pi 8
  rw [hs2, hs4]
  simp
  ring

private lemma int_cos_sq_sin_sq_2pi :
    ∫ φ in (0 : ℝ)..(2 * Real.pi), (Real.cos φ) ^ 2 * (Real.sin φ) ^ 2 = Real.pi / 4 := by
  have h : (fun φ : ℝ => (Real.cos φ) ^ 2 * (Real.sin φ) ^ 2) =
      fun φ => (Real.cos φ) ^ 2 - (Real.cos φ) ^ 4 := by
    funext φ
    have hsc := Real.sin_sq_add_cos_sq φ
    nlinarith
  rw [h, intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
    (Continuous.intervalIntegrable (by fun_prop) _ _),
    int_cos_sq_2pi, int_cos_pow4_2pi]
  ring

private lemma int_sin_pow4_2pi :
    ∫ φ in (0 : ℝ)..(2 * Real.pi), (Real.sin φ) ^ 4 = 3 * Real.pi / 4 := by
  have h : (fun φ : ℝ => (Real.sin φ) ^ 4) =
      fun φ => (Real.sin φ) ^ 2 - (Real.cos φ) ^ 2 * (Real.sin φ) ^ 2 := by
    funext φ
    have hsc := Real.sin_sq_add_cos_sq φ
    nlinarith
  rw [h, intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
    (Continuous.intervalIntegrable (by fun_prop) _ _),
    int_sin_sq_2pi, int_cos_sq_sin_sq_2pi]
  ring

private lemma int_cos_cube_sin_2pi :
    ∫ φ in (0 : ℝ)..(2 * Real.pi), (Real.cos φ) ^ 3 * Real.sin φ = 0 := by
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := fun φ => -((Real.cos φ) ^ 4 / 4))
    (f' := fun φ => (Real.cos φ) ^ 3 * Real.sin φ)
    (a := 0) (b := 2 * Real.pi)
    (fun φ _ => by
      have h := (((Real.hasDerivAt_cos φ).pow 4).div_const 4).neg
      refine h.congr_deriv ?_; norm_num; ring)
    (Continuous.intervalIntegrable (by fun_prop) _ _)
  rw [hftc]
  simp [Real.cos_two_pi]

private lemma int_cos_sin_cube_2pi :
    ∫ φ in (0 : ℝ)..(2 * Real.pi), Real.cos φ * (Real.sin φ) ^ 3 = 0 := by
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := fun φ => (Real.sin φ) ^ 4 / 4)
    (f' := fun φ => Real.cos φ * (Real.sin φ) ^ 3)
    (a := 0) (b := 2 * Real.pi)
    (fun φ _ => by
      have h := ((Real.hasDerivAt_sin φ).pow 4).div_const 4
      refine h.congr_deriv ?_; norm_num; ring)
    (Continuous.intervalIntegrable (by fun_prop) _ _)
  rw [hftc]
  simp [Real.sin_two_pi]

-- Continuous spherical pullback and `ballAvg3D` linearity / nonnegativity

private lemma ballAvg3D_nonneg {R : ℝ} (hR : 0 < R) (f : ℝ → ℝ → ℝ → ℝ)
    (hf : ∀ x y z, 0 ≤ f x y z) :
    0 ≤ ballAvg3D R f := by
  unfold ballAvg3D
  have hpre : 0 ≤ 3 / (4 * Real.pi * R ^ 3) := by positivity
  refine mul_nonneg hpre ?_
  refine intervalIntegral.integral_nonneg (le_of_lt hR) (fun r _ => ?_)
  refine intervalIntegral.integral_nonneg (by norm_num : (-1 : ℝ) ≤ 1) (fun μ _ => ?_)
  refine intervalIntegral.integral_nonneg (by positivity : (0 : ℝ) ≤ 2 * Real.pi) (fun φ _ => ?_)
  exact mul_nonneg (sq_nonneg r) (hf _ _ _)

private lemma ballAvg3D_const_mul (R c : ℝ) (f : ℝ → ℝ → ℝ → ℝ) :
    ballAvg3D R (fun x y z => c * f x y z) = c * ballAvg3D R f := by
  unfold ballAvg3D
  have h1 : ∀ r μ : ℝ,
      (∫ φ in (0 : ℝ)..(2 * Real.pi),
        r ^ 2 * (c * f (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ)
          (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) (r * μ))) =
      c * (∫ φ in (0 : ℝ)..(2 * Real.pi),
        r ^ 2 * f (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ)
          (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) (r * μ)) := by
    intro r μ
    rw [← intervalIntegral.integral_const_mul]
    congr 1; funext φ; ring
  simp_rw [h1, intervalIntegral.integral_const_mul]
  ring

private lemma ballAvg3D_continuous_inner (f : ℝ → ℝ → ℝ → ℝ)
    (hf : Continuous (fun p : ℝ × ℝ × ℝ => f p.1 p.2.1 p.2.2)) :
    (∀ r μ : ℝ, Continuous (fun φ : ℝ =>
      r ^ 2 * f (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ)
        (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) (r * μ))) ∧
    (∀ r : ℝ, Continuous (fun μ : ℝ =>
      ∫ φ in (0 : ℝ)..(2 * Real.pi),
        r ^ 2 * f (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ)
          (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) (r * μ))) ∧
    Continuous (fun r : ℝ =>
      ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
        r ^ 2 * f (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ)
          (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) (r * μ)) := by
  have hF : Continuous (fun q : (ℝ × ℝ) × ℝ =>
      q.1.1 ^ 2 * f (q.1.1 * Real.sqrt (1 - q.1.2 ^ 2) * Real.cos q.2)
        (q.1.1 * Real.sqrt (1 - q.1.2 ^ 2) * Real.sin q.2) (q.1.1 * q.1.2)) := by
    have hmap : Continuous (fun q : (ℝ × ℝ) × ℝ =>
        (q.1.1 * Real.sqrt (1 - q.1.2 ^ 2) * Real.cos q.2,
         (q.1.1 * Real.sqrt (1 - q.1.2 ^ 2) * Real.sin q.2,
          q.1.1 * q.1.2))) := by
      fun_prop
    exact (by fun_prop : Continuous (fun q : (ℝ × ℝ) × ℝ => q.1.1 ^ 2)).mul (hf.comp hmap)
  have hG : Continuous (fun p : ℝ × ℝ =>
      ∫ φ in (0 : ℝ)..(2 * Real.pi),
        p.1 ^ 2 * f (p.1 * Real.sqrt (1 - p.2 ^ 2) * Real.cos φ)
          (p.1 * Real.sqrt (1 - p.2 ^ 2) * Real.sin φ) (p.1 * p.2)) :=
    intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' hF 0 (2 * Real.pi)
  have hH : Continuous (fun r : ℝ =>
      ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
        r ^ 2 * f (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ)
          (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) (r * μ)) :=
    intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' hG (-1) 1
  refine ⟨fun r μ => hF.comp (Continuous.prodMk (continuous_const (y := (r, μ))) continuous_id),
    fun r => hG.comp (Continuous.prodMk (continuous_const (y := r)) continuous_id), hH⟩

private lemma ballAvg3D_add (R : ℝ) (f g : ℝ → ℝ → ℝ → ℝ)
    (hf : Continuous (fun p : ℝ × ℝ × ℝ => f p.1 p.2.1 p.2.2))
    (hg : Continuous (fun p : ℝ × ℝ × ℝ => g p.1 p.2.1 p.2.2)) :
    ballAvg3D R (fun x y z => f x y z + g x y z) = ballAvg3D R f + ballAvg3D R g := by
  obtain ⟨hf1, hf2, hf3⟩ := ballAvg3D_continuous_inner f hf
  obtain ⟨hg1, hg2, hg3⟩ := ballAvg3D_continuous_inner g hg
  unfold ballAvg3D
  have h1 : ∀ r μ : ℝ,
      (∫ φ in (0 : ℝ)..(2 * Real.pi),
        r ^ 2 * (f (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ)
            (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) (r * μ) +
          g (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ)
            (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) (r * μ))) =
      (∫ φ in (0 : ℝ)..(2 * Real.pi),
        r ^ 2 * f (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ)
          (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) (r * μ)) +
      (∫ φ in (0 : ℝ)..(2 * Real.pi),
        r ^ 2 * g (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ)
          (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) (r * μ)) := by
    intro r μ
    have hmul : ∀ φ : ℝ,
        r ^ 2 * (f (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ)
            (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) (r * μ) +
          g (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ)
            (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) (r * μ)) =
        r ^ 2 * f (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ)
          (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) (r * μ) +
        r ^ 2 * g (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ)
          (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) (r * μ) := fun φ => by ring
    simp_rw [hmul]
    exact intervalIntegral.integral_add ((hf1 r μ).intervalIntegrable _ _)
      ((hg1 r μ).intervalIntegrable _ _)
  simp_rw [h1]
  have h2 : ∀ r : ℝ,
      (∫ μ in (-1 : ℝ)..1,
        ((∫ φ in (0 : ℝ)..(2 * Real.pi),
            r ^ 2 * f (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ)
              (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) (r * μ)) +
          (∫ φ in (0 : ℝ)..(2 * Real.pi),
            r ^ 2 * g (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ)
              (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) (r * μ)))) =
      (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
        r ^ 2 * f (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ)
          (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) (r * μ)) +
      (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
        r ^ 2 * g (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ)
          (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) (r * μ)) := by
    intro r
    exact intervalIntegral.integral_add ((hf2 r).intervalIntegrable _ _)
      ((hg2 r).intervalIntegrable _ _)
  simp_rw [h2]
  rw [intervalIntegral.integral_add (hf3.intervalIntegrable _ _) (hg3.intervalIntegrable _ _)]
  ring

/-- Helper evaluating `ballAvg3D R` for any axisymmetric radial-legendre integrand
`f(x, y, z) = r^d P(μ)` (independent of `φ`). -/
private lemma ballAvg3D_radial_mu (R : ℝ) (hR : 0 < R) (d : ℕ) (P : ℝ → ℝ)
    (f : ℝ → ℝ → ℝ → ℝ)
    (hf : ∀ r ∈ Set.uIcc (0 : ℝ) R, ∀ μ ∈ Set.uIcc (-1 : ℝ) 1, ∀ φ : ℝ,
      f (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ)
        (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) (r * μ) = r ^ d * P μ) :
    ballAvg3D R f =
      (3 / (2 * ((d : ℝ) + 3))) * R ^ d * (∫ μ in (-1 : ℝ)..1, P μ) := by
  unfold ballAvg3D
  have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
  have hRne : R ≠ 0 := ne_of_gt hR
  have hden : ((d : ℝ) + 3) ≠ 0 := by positivity
  have hr_eq :
      (∫ r in (0 : ℝ)..R, ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
        r ^ 2 * f (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ)
          (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) (r * μ)) =
      (∫ r in (0 : ℝ)..R, r ^ (d + 2) * ((2 * Real.pi) * (∫ μ in (-1 : ℝ)..1, P μ))) := by
    refine intervalIntegral.integral_congr fun r hr => ?_
    have hμ_eq :
        (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          r ^ 2 * f (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ)
            (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) (r * μ)) =
        (∫ μ in (-1 : ℝ)..1, (r ^ (d + 2) * (2 * Real.pi)) * P μ) := by
      refine intervalIntegral.integral_congr fun μ hμ => ?_
      have hφ_eq :
          (fun φ : ℝ => r ^ 2 * f (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ)
            (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) (r * μ)) =
          fun _ => r ^ (d + 2) * P μ := by
        funext φ
        rw [hf r hr μ hμ φ]
        ring
      rw [hφ_eq, intervalIntegral.integral_const, smul_eq_mul]
      ring
    rw [hμ_eq, intervalIntegral.integral_const_mul]
    ring
  rw [hr_eq, intervalIntegral.integral_mul_const, int_pow_ab]
  have hpow : (0 : ℝ) ^ (d + 2 + 1) = 0 := zero_pow (by omega)
  rw [hpow, sub_zero]
  have hcast : ((d + 2 : ℕ) : ℝ) + 1 = (d : ℝ) + 3 := by push_cast; ring
  rw [hcast]
  have hRpow : R ^ (d + 2 + 1) = R ^ 3 * R ^ d := by
    rw [← pow_add]; congr 1; omega
  rw [hRpow]
  field_simp [hpi, hRne, hden]
  ring

private lemma sph_xy_sq (r μ φ : ℝ) (hμ : μ ∈ Set.uIcc (-1 : ℝ) 1) :
    (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ) ^ 2 +
      (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) ^ 2 = r ^ 2 * (1 - μ ^ 2) := by
  have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by
    simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
  have h1m : 0 ≤ 1 - μ ^ 2 := by nlinarith
  have hsq : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt h1m
  have hsc := Real.sin_sq_add_cos_sq φ
  calc (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ) ^ 2 +
        (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) ^ 2
      = r ^ 2 * (Real.sqrt (1 - μ ^ 2)) ^ 2 * ((Real.sin φ) ^ 2 + (Real.cos φ) ^ 2) := by ring
    _ = r ^ 2 * (1 - μ ^ 2) := by rw [hsq, hsc, mul_one]

-- Fast closed-form helpers for polynomial and trig interval integrals

private lemma cont_add_pt {f g : ℝ → ℝ} (hf : Continuous f) (hg : Continuous g) :
    Continuous (fun x => f x + g x) := hf.add hg

private lemma int_add_c {a b : ℝ} {f g : ℝ → ℝ} (hf : Continuous f) (hg : Continuous g) :
    ∫ x in a..b, (f x + g x) = (∫ x in a..b, f x) + ∫ x in a..b, g x :=
  intervalIntegral.integral_add (hf.intervalIntegrable _ _) (hg.intervalIntegrable _ _)

private lemma int_sub_c {a b : ℝ} {f g : ℝ → ℝ} (hf : Continuous f) (hg : Continuous g) :
    ∫ x in a..b, (f x - g x) = (∫ x in a..b, f x) - ∫ x in a..b, g x :=
  intervalIntegral.integral_sub (hf.intervalIntegrable _ _) (hg.intervalIntegrable _ _)

private lemma int_mu_pow (n : ℕ) :
    ∫ μ in (-1 : ℝ)..1, μ ^ n = (1 - (-1 : ℝ) ^ (n + 1)) / ((n : ℝ) + 1) := by
  rw [int_pow_ab]; simp

private lemma int_mu_id : ∫ μ in (-1 : ℝ)..1, μ = 0 := by
  have h := int_mu_pow 1
  simp only [pow_one] at h
  rw [h]; norm_num

private lemma int_mul_mu (c : ℝ) : ∫ μ in (-1 : ℝ)..1, c * μ = 0 := by
  rw [intervalIntegral.integral_const_mul, int_mu_id, mul_zero]

private lemma int_trig15_2pi (c0 c1 c2 c3 c4 c5 c6 c7 c8 c9 c10 c11 c12 c13 c14 : ℝ) :
    ∫ φ in (0 : ℝ)..(2 * Real.pi),
      (c0 * (1 : ℝ) + c1 * Real.cos φ + c2 * Real.sin φ +
       c3 * (Real.cos φ) ^ 2 + c4 * (Real.sin φ) ^ 2 + c5 * (Real.cos φ * Real.sin φ) +
       c6 * (Real.cos φ) ^ 3 + c7 * (Real.sin φ) ^ 3 +
       c8 * ((Real.cos φ) ^ 2 * Real.sin φ) + c9 * (Real.cos φ * (Real.sin φ) ^ 2) +
       c10 * (Real.cos φ) ^ 4 + c11 * (Real.sin φ) ^ 4 +
       c12 * ((Real.cos φ) ^ 2 * (Real.sin φ) ^ 2) +
       c13 * ((Real.cos φ) ^ 3 * Real.sin φ) + c14 * (Real.cos φ * (Real.sin φ) ^ 3)) =
    2 * Real.pi * c0 + Real.pi * (c3 + c4) +
      (3 * Real.pi / 4) * (c10 + c11) + (Real.pi / 4) * c12 := by
  have hc : Continuous Real.cos := Real.continuous_cos
  have hs : Continuous Real.sin := Real.continuous_sin
  have h0 : Continuous (fun _ : ℝ => c0 * (1 : ℝ)) := continuous_const
  have h1 : Continuous (fun φ => c1 * Real.cos φ) := continuous_const.mul hc
  have h2 : Continuous (fun φ => c2 * Real.sin φ) := continuous_const.mul hs
  have h3 : Continuous (fun φ => c3 * (Real.cos φ) ^ 2) := continuous_const.mul (hc.pow 2)
  have h4 : Continuous (fun φ => c4 * (Real.sin φ) ^ 2) := continuous_const.mul (hs.pow 2)
  have h5 : Continuous (fun φ => c5 * (Real.cos φ * Real.sin φ)) := continuous_const.mul (hc.mul hs)
  have h6 : Continuous (fun φ => c6 * (Real.cos φ) ^ 3) := continuous_const.mul (hc.pow 3)
  have h7 : Continuous (fun φ => c7 * (Real.sin φ) ^ 3) := continuous_const.mul (hs.pow 3)
  have h8 : Continuous (fun φ => c8 * ((Real.cos φ) ^ 2 * Real.sin φ)) :=
    continuous_const.mul ((hc.pow 2).mul hs)
  have h9 : Continuous (fun φ => c9 * (Real.cos φ * (Real.sin φ) ^ 2)) :=
    continuous_const.mul (hc.mul (hs.pow 2))
  have h10 : Continuous (fun φ => c10 * (Real.cos φ) ^ 4) := continuous_const.mul (hc.pow 4)
  have h11 : Continuous (fun φ => c11 * (Real.sin φ) ^ 4) := continuous_const.mul (hs.pow 4)
  have h12 : Continuous (fun φ => c12 * ((Real.cos φ) ^ 2 * (Real.sin φ) ^ 2)) :=
    continuous_const.mul ((hc.pow 2).mul (hs.pow 2))
  have h13 : Continuous (fun φ => c13 * ((Real.cos φ) ^ 3 * Real.sin φ)) :=
    continuous_const.mul ((hc.pow 3).mul hs)
  have h14 : Continuous (fun φ => c14 * (Real.cos φ * (Real.sin φ) ^ 3)) :=
    continuous_const.mul (hc.mul (hs.pow 3))
  have s1 := cont_add_pt h0 h1
  have s2 := cont_add_pt s1 h2
  have s3 := cont_add_pt s2 h3
  have s4 := cont_add_pt s3 h4
  have s5 := cont_add_pt s4 h5
  have s6 := cont_add_pt s5 h6
  have s7 := cont_add_pt s6 h7
  have s8 := cont_add_pt s7 h8
  have s9 := cont_add_pt s8 h9
  have s10 := cont_add_pt s9 h10
  have s11 := cont_add_pt s10 h11
  have s12 := cont_add_pt s11 h12
  have s13 := cont_add_pt s12 h13
  rw [int_add_c s13 h14, int_add_c s12 h13, int_add_c s11 h12, int_add_c s10 h11,
    int_add_c s9 h10, int_add_c s8 h9, int_add_c s7 h8, int_add_c s6 h7,
    int_add_c s5 h6, int_add_c s4 h5, int_add_c s3 h4, int_add_c s2 h3,
    int_add_c s1 h2, int_add_c h0 h1]
  simp_rw [intervalIntegral.integral_const_mul]
  rw [intervalIntegral.integral_const, smul_eq_mul, int_cos_2pi, int_sin_2pi,
    int_cos_sq_2pi, int_sin_sq_2pi, int_cos_sin_2pi, int_cos_cube_2pi, int_sin_cube_2pi,
    int_cos_sq_sin_2pi, int_cos_sin_sq_2pi, int_cos_pow4_2pi, int_sin_pow4_2pi,
    int_cos_sq_sin_sq_2pi, int_cos_cube_sin_2pi, int_cos_sin_cube_2pi]
  ring

private lemma int_trig6_2pi (c0 c1 c2 c3 c4 c5 : ℝ) :
    ∫ φ in (0 : ℝ)..(2 * Real.pi),
      (c0 * (1 : ℝ) + c1 * Real.cos φ + c2 * Real.sin φ +
       c3 * (Real.cos φ) ^ 2 + c4 * (Real.sin φ) ^ 2 + c5 * (Real.cos φ * Real.sin φ)) =
    2 * Real.pi * c0 + Real.pi * (c3 + c4) := by
  have hc : Continuous Real.cos := Real.continuous_cos
  have hs : Continuous Real.sin := Real.continuous_sin
  have h0 : Continuous (fun _ : ℝ => c0 * (1 : ℝ)) := continuous_const
  have h1 : Continuous (fun φ => c1 * Real.cos φ) := continuous_const.mul hc
  have h2 : Continuous (fun φ => c2 * Real.sin φ) := continuous_const.mul hs
  have h3 : Continuous (fun φ => c3 * (Real.cos φ) ^ 2) := continuous_const.mul (hc.pow 2)
  have h4 : Continuous (fun φ => c4 * (Real.sin φ) ^ 2) := continuous_const.mul (hs.pow 2)
  have h5 : Continuous (fun φ => c5 * (Real.cos φ * Real.sin φ)) := continuous_const.mul (hc.mul hs)
  have s1 := cont_add_pt h0 h1
  have s2 := cont_add_pt s1 h2
  have s3 := cont_add_pt s2 h3
  have s4 := cont_add_pt s3 h4
  rw [int_add_c s4 h5, int_add_c s3 h4, int_add_c s2 h3, int_add_c s1 h2, int_add_c h0 h1]
  simp_rw [intervalIntegral.integral_const_mul]
  rw [intervalIntegral.integral_const, smul_eq_mul, int_cos_2pi, int_sin_2pi,
    int_cos_sq_2pi, int_sin_sq_2pi, int_cos_sin_2pi]
  ring

private lemma int_poly4_mu (a0 a1 a2 a3 a4 : ℝ) :
    ∫ μ in (-1 : ℝ)..1, (a0 * (1 : ℝ) + a1 * μ + a2 * μ ^ 2 + a3 * μ ^ 3 + a4 * μ ^ 4) =
      2 * a0 + (2 / 3 : ℝ) * a2 + (2 / 5 : ℝ) * a4 := by
  have h0 : Continuous (fun _ : ℝ => a0 * (1 : ℝ)) := continuous_const
  have h1 : Continuous (fun μ : ℝ => a1 * μ) := continuous_const.mul continuous_id
  have h2 : Continuous (fun μ : ℝ => a2 * μ ^ 2) := continuous_const.mul (continuous_id.pow 2)
  have h3 : Continuous (fun μ : ℝ => a3 * μ ^ 3) := continuous_const.mul (continuous_id.pow 3)
  have h4 : Continuous (fun μ : ℝ => a4 * μ ^ 4) := continuous_const.mul (continuous_id.pow 4)
  have s1 := cont_add_pt h0 h1
  have s2 := cont_add_pt s1 h2
  have s3 := cont_add_pt s2 h3
  rw [int_add_c s3 h4, int_add_c s2 h3, int_add_c s1 h2, int_add_c h0 h1, int_mul_mu]
  simp_rw [intervalIntegral.integral_const_mul]
  rw [intervalIntegral.integral_const, smul_eq_mul,
    int_mu_pow 2, int_mu_pow 3, int_mu_pow 4]
  norm_num; ring

-- ============================================================================
-- Section 1: Theorem 91 — Solid-Harmonic Hessian Screening & Concentric Ball Bounds
-- ============================================================================

private lemma thm91_part_a1 :
    (∀ (m : ℕ) (R θ : ℝ) (g : ℝ → ℝ → ℝ → ℝ),
      0 < R → 0 < θ → θ ≤ 1 →
      (∀ r : ℝ, 0 ≤ r → ∀ x y z : ℝ, g (r * x) (r * y) (r * z) = r ^ (2 * m) * g x y z) →
      ballAvg3D (θ * R) g = θ ^ (2 * m) * ballAvg3D R g) ∧
    (∀ (l : ℕ) (θ : ℝ), 2 ≤ l → 0 < θ → θ ≤ 1 →
      (l = 2 → θ ^ (2 * (l - 2)) = 1) ∧
      (θ < 1 → 3 ≤ l → θ ^ (2 * (l - 2)) ≤ θ ^ 2 ∧ θ ^ 2 < 1)) ∧
    ((1 / 2 : ℝ) ^ (2 * (2 - 2)) = 1 ∧
     (1 / 2 : ℝ) ^ (2 * (3 - 2)) = 1 / 4 ∧
     (1 / 2 : ℝ) ^ (2 * (4 - 2)) = 1 / 16) := by
  refine ⟨?_, ?_, by norm_num⟩
  · intro m R θ g hR hθ _hθ1 hhom
    have hθR : 0 < θ * R := mul_pos hθ hR
    have heval : ∀ S : ℝ, 0 < S →
        ballAvg3D S g =
          (3 / (4 * Real.pi * (2 * (m : ℝ) + 3))) * S ^ (2 * m) *
            (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
              g (Real.sqrt (1 - μ ^ 2) * Real.cos φ) (Real.sqrt (1 - μ ^ 2) * Real.sin φ) μ) := by
      intro S hS
      unfold ballAvg3D
      have hSne : S ≠ 0 := ne_of_gt hS
      have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
      have hden : (2 * (m : ℝ) + 3) ≠ 0 := by positivity
      have hr :
          (∫ r in (0 : ℝ)..S, ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
            r ^ 2 * g (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ)
              (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) (r * μ)) =
          (∫ r in (0 : ℝ)..S, r ^ (2 * m + 2) *
            (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
              g (Real.sqrt (1 - μ ^ 2) * Real.cos φ) (Real.sqrt (1 - μ ^ 2) * Real.sin φ) μ)) := by
        refine intervalIntegral.integral_congr fun r hr => ?_
        have hr0 : 0 ≤ r := by
          rw [Set.uIcc_of_le (le_of_lt hS)] at hr
          exact hr.1
        have hstep : ∀ μ φ : ℝ,
            r ^ 2 * g (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ)
              (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) (r * μ) =
            r ^ (2 * m + 2) *
              g (Real.sqrt (1 - μ ^ 2) * Real.cos φ) (Real.sqrt (1 - μ ^ 2) * Real.sin φ) μ := by
          intro μ φ
          have h1 : r * Real.sqrt (1 - μ ^ 2) * Real.cos φ =
              r * (Real.sqrt (1 - μ ^ 2) * Real.cos φ) := by ring
          have h2 : r * Real.sqrt (1 - μ ^ 2) * Real.sin φ =
              r * (Real.sqrt (1 - μ ^ 2) * Real.sin φ) := by ring
          rw [h1, h2, hhom r hr0]
          ring
        simp_rw [hstep, intervalIntegral.integral_const_mul]
      rw [hr, intervalIntegral.integral_mul_const, int_pow_ab]
      have h0 : (0 : ℝ) ^ (2 * m + 2 + 1) = 0 := zero_pow (by omega)
      rw [h0, sub_zero]
      have hcast : ((2 * m + 2 : ℕ) : ℝ) + 1 = 2 * (m : ℝ) + 3 := by push_cast; ring
      have hSpow : S ^ (2 * m + 2 + 1) = S ^ 3 * S ^ (2 * m) := by
        rw [← pow_add]; congr 1; omega
      rw [hcast, hSpow]
      field_simp [hSne, hpi, hden]
    rw [heval (θ * R) hθR, heval R hR, mul_pow]
    ring
  · intro l θ _hl hθ hθ1
    refine ⟨fun hl2 => by subst hl2; norm_num, fun hθlt hl3 => ?_⟩
    have hexp : 2 ≤ 2 * (l - 2) := by omega
    refine ⟨pow_le_pow_of_le_one (le_of_lt hθ) hθ1 hexp, ?_⟩
    nlinarith

private lemma harmH2_derivs (x y z : ℝ) :
    HasGrad3D harmH2 (-2 * x) (-2 * y) (4 * z) x y z ∧
    HasGrad3D (fun x' _ _ => -2 * x') (-2) 0 0 x y z ∧
    HasGrad3D (fun _ y' _ => -2 * y') 0 (-2) 0 x y z ∧
    HasGrad3D (fun _ _ z' => 4 * z') 0 0 4 x y z ∧
    ((-2 : ℝ) + (-2) + 4 = 0) ∧
    ((-2 : ℝ) ^ 2 + (-2) ^ 2 + 4 ^ 2 = 24) := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, hasDerivAt_const y _, hasDerivAt_const z _⟩,
    ⟨hasDerivAt_const x _, ?_, hasDerivAt_const z _⟩,
    ⟨hasDerivAt_const x _, hasDerivAt_const y _, ?_⟩, by norm_num, by norm_num⟩
  · unfold harmH2
    have h := (((hasDerivAt_const x (2 * z ^ 2)).sub ((hasDerivAt_id x).pow 2)).sub
      (hasDerivAt_const x (y ^ 2)))
    refine h.congr_deriv ?_; simp only [id_eq]; norm_num
  · unfold harmH2
    have h := (((hasDerivAt_const y (2 * z ^ 2)).sub (hasDerivAt_const y (x ^ 2))).sub
      ((hasDerivAt_id y).pow 2))
    refine h.congr_deriv ?_; simp only [id_eq]; norm_num
  · unfold harmH2
    have h := ((((hasDerivAt_id z).pow 2).const_mul 2).sub
      (hasDerivAt_const z (x ^ 2))).sub (hasDerivAt_const z (y ^ 2))
    refine h.congr_deriv ?_; simp only [id_eq]; norm_num; ring
  · simpa using (hasDerivAt_id x).const_mul (-2 : ℝ)
  · simpa using (hasDerivAt_id y).const_mul (-2 : ℝ)
  · simpa using (hasDerivAt_id z).const_mul (4 : ℝ)

private lemma harmH3_derivs (x y z : ℝ) :
    HasGrad3D harmH3 (-6 * x * z) (-6 * y * z) (6 * z ^ 2 - 3 * x ^ 2 - 3 * y ^ 2) x y z ∧
    HasGrad3D (fun x' _ z' => -6 * x' * z') (-6 * z) 0 (-6 * x) x y z ∧
    HasGrad3D (fun _ y' z' => -6 * y' * z') 0 (-6 * z) (-6 * y) x y z ∧
    HasGrad3D (fun x' y' z' => 6 * z' ^ 2 - 3 * x' ^ 2 - 3 * y' ^ 2)
      (-6 * x) (-6 * y) (12 * z) x y z ∧
    ((-6 * z) + (-6 * z) + (12 * z) = 0) ∧
    ((-6 * z) ^ 2 + (-6 * z) ^ 2 + (12 * z) ^ 2 + 2 * (-6 * x) ^ 2 + 2 * (-6 * y) ^ 2 =
      72 * (x ^ 2 + y ^ 2 + 3 * z ^ 2)) := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, hasDerivAt_const y _, ?_⟩, ⟨hasDerivAt_const x _, ?_, ?_⟩,
    ⟨?_, ?_, ?_⟩, by ring, by ring⟩
  · unfold harmH3
    have h := (hasDerivAt_const x z).mul
      (((hasDerivAt_const x (2 * z ^ 2)).sub (((hasDerivAt_id x).pow 2).const_mul 3)).sub
        (hasDerivAt_const x (3 * y ^ 2)))
    refine h.congr_deriv ?_; simp only [id_eq]; norm_num; ring
  · unfold harmH3
    have h := (hasDerivAt_const y z).mul
      (((hasDerivAt_const y (2 * z ^ 2)).sub (hasDerivAt_const y (3 * x ^ 2))).sub
        (((hasDerivAt_id y).pow 2).const_mul 3))
    refine h.congr_deriv ?_; simp only [id_eq]; norm_num; ring
  · unfold harmH3
    have h := (hasDerivAt_id z).mul
      (((((hasDerivAt_id z).pow 2).const_mul 2).sub (hasDerivAt_const z (3 * x ^ 2))).sub
        (hasDerivAt_const z (3 * y ^ 2)))
    refine h.congr_deriv ?_; simp only [id_eq]; norm_num; ring
  · have h := ((hasDerivAt_id x).const_mul (-6 : ℝ)).mul (hasDerivAt_const x z)
    refine h.congr_deriv ?_; simp only [id_eq]; ring
  · have h := (hasDerivAt_const z (-6 * x)).mul (hasDerivAt_id z)
    refine h.congr_deriv ?_; simp only [id_eq]; ring
  · have h := ((hasDerivAt_id y).const_mul (-6 : ℝ)).mul (hasDerivAt_const y z)
    refine h.congr_deriv ?_; simp only [id_eq]; ring
  · have h := (hasDerivAt_const z (-6 * y)).mul (hasDerivAt_id z)
    refine h.congr_deriv ?_; simp only [id_eq]; ring
  · have h := ((hasDerivAt_const x (6 * z ^ 2)).sub
      (((hasDerivAt_id x).pow 2).const_mul 3)).sub (hasDerivAt_const x (3 * y ^ 2))
    refine h.congr_deriv ?_; simp only [id_eq]; norm_num; ring
  · have h := ((hasDerivAt_const y (6 * z ^ 2)).sub
      (hasDerivAt_const y (3 * x ^ 2))).sub (((hasDerivAt_id y).pow 2).const_mul 3)
    refine h.congr_deriv ?_; simp only [id_eq]; norm_num; ring
  · have h := ((((hasDerivAt_id z).pow 2).const_mul 6).sub
      (hasDerivAt_const z (3 * x ^ 2))).sub (hasDerivAt_const z (3 * y ^ 2))
    refine h.congr_deriv ?_; simp only [id_eq]; norm_num; ring

private lemma serrinH4_derivs (x y z : ℝ) :
    HasGrad3D serrinH4
      (12 * x * (x ^ 2 + y ^ 2 - 4 * z ^ 2))
      (12 * y * (x ^ 2 + y ^ 2 - 4 * z ^ 2))
      (16 * z * (2 * z ^ 2 - 3 * x ^ 2 - 3 * y ^ 2)) x y z ∧
    HasGrad3D (fun x' y' z' => 12 * x' * (x' ^ 2 + y' ^ 2 - 4 * z' ^ 2))
      (12 * (3 * x ^ 2 + y ^ 2 - 4 * z ^ 2)) (24 * x * y) (-96 * x * z) x y z ∧
    HasGrad3D (fun x' y' z' => 12 * y' * (x' ^ 2 + y' ^ 2 - 4 * z' ^ 2))
      (24 * x * y) (12 * (x ^ 2 + 3 * y ^ 2 - 4 * z ^ 2)) (-96 * y * z) x y z ∧
    HasGrad3D (fun x' y' z' => 16 * z' * (2 * z' ^ 2 - 3 * x' ^ 2 - 3 * y' ^ 2))
      (-96 * x * z) (-96 * y * z) (48 * (2 * z ^ 2 - x ^ 2 - y ^ 2)) x y z ∧
    (12 * (3 * x ^ 2 + y ^ 2 - 4 * z ^ 2) + 12 * (x ^ 2 + 3 * y ^ 2 - 4 * z ^ 2) +
      48 * (2 * z ^ 2 - x ^ 2 - y ^ 2) = 0) ∧
    ((12 * (3 * x ^ 2 + y ^ 2 - 4 * z ^ 2)) ^ 2 +
      (12 * (x ^ 2 + 3 * y ^ 2 - 4 * z ^ 2)) ^ 2 +
      (48 * (2 * z ^ 2 - x ^ 2 - y ^ 2)) ^ 2 +
      2 * (24 * x * y) ^ 2 + 2 * (-96 * x * z) ^ 2 + 2 * (-96 * y * z) ^ 2 =
      288 * (48 * z ^ 4 + 16 * z ^ 2 * (x ^ 2 + y ^ 2) + 13 * (x ^ 2 + y ^ 2) ^ 2)) := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩, by ring, by ring⟩
  · unfold serrinH4
    have hxy : HasDerivAt (fun s : ℝ => s ^ 2 + y ^ 2) (2 * x) x := by
      have := ((hasDerivAt_id x).pow 2).add (hasDerivAt_const x (y ^ 2))
      refine this.congr_deriv ?_; simp only [id_eq]; norm_num
    have h := ((hasDerivAt_const x (8 * z ^ 4)).sub (hxy.const_mul (24 * z ^ 2))).add
      ((hxy.pow 2).const_mul 3)
    refine h.congr_deriv ?_; norm_num; ring
  · unfold serrinH4
    have hxy : HasDerivAt (fun s : ℝ => x ^ 2 + s ^ 2) (2 * y) y := by
      have := (hasDerivAt_const y (x ^ 2)).add ((hasDerivAt_id y).pow 2)
      refine this.congr_deriv ?_; simp only [id_eq]; norm_num
    have h := ((hasDerivAt_const y (8 * z ^ 4)).sub (hxy.const_mul (24 * z ^ 2))).add
      ((hxy.pow 2).const_mul 3)
    refine h.congr_deriv ?_; norm_num; ring
  · unfold serrinH4
    have h := ((((hasDerivAt_id z).pow 4).const_mul 8).sub
      ((((hasDerivAt_id z).pow 2).const_mul 24).mul
        (hasDerivAt_const z (x ^ 2 + y ^ 2)))).add
      (hasDerivAt_const z (3 * (x ^ 2 + y ^ 2) ^ 2))
    refine h.congr_deriv ?_; simp only [id_eq]; norm_num; ring
  · have h := ((hasDerivAt_id x).const_mul (12 : ℝ)).mul
      ((((hasDerivAt_id x).pow 2).add (hasDerivAt_const x (y ^ 2))).sub
        (hasDerivAt_const x (4 * z ^ 2)))
    refine h.congr_deriv ?_; simp only [id_eq]; norm_num; ring
  · have h := (hasDerivAt_const y (12 * x)).mul
      (((hasDerivAt_const y (x ^ 2)).add ((hasDerivAt_id y).pow 2)).sub
        (hasDerivAt_const y (4 * z ^ 2)))
    refine h.congr_deriv ?_; simp only [id_eq]; norm_num; ring
  · have h := (hasDerivAt_const z (12 * x)).mul
      ((hasDerivAt_const z (x ^ 2 + y ^ 2)).sub (((hasDerivAt_id z).pow 2).const_mul 4))
    refine h.congr_deriv ?_; simp only [id_eq]; norm_num; ring
  · have h := (hasDerivAt_const x (12 * y)).mul
      ((((hasDerivAt_id x).pow 2).add (hasDerivAt_const x (y ^ 2))).sub
        (hasDerivAt_const x (4 * z ^ 2)))
    refine h.congr_deriv ?_; simp only [id_eq]; norm_num; ring
  · have h := ((hasDerivAt_id y).const_mul (12 : ℝ)).mul
      (((hasDerivAt_const y (x ^ 2)).add ((hasDerivAt_id y).pow 2)).sub
        (hasDerivAt_const y (4 * z ^ 2)))
    refine h.congr_deriv ?_; simp only [id_eq]; norm_num; ring
  · have h := (hasDerivAt_const z (12 * y)).mul
      ((hasDerivAt_const z (x ^ 2 + y ^ 2)).sub (((hasDerivAt_id z).pow 2).const_mul 4))
    refine h.congr_deriv ?_; simp only [id_eq]; norm_num; ring
  · have h := (hasDerivAt_const x (16 * z)).mul
      (((hasDerivAt_const x (2 * z ^ 2)).sub (((hasDerivAt_id x).pow 2).const_mul 3)).sub
        (hasDerivAt_const x (3 * y ^ 2)))
    refine h.congr_deriv ?_; simp only [id_eq]; norm_num; ring
  · have h := (hasDerivAt_const y (16 * z)).mul
      (((hasDerivAt_const y (2 * z ^ 2)).sub (hasDerivAt_const y (3 * x ^ 2))).sub
        (((hasDerivAt_id y).pow 2).const_mul 3))
    refine h.congr_deriv ?_; simp only [id_eq]; norm_num; ring
  · have h := ((hasDerivAt_id z).const_mul (16 : ℝ)).mul
      (((((hasDerivAt_id z).pow 2).const_mul 2).sub (hasDerivAt_const z (3 * x ^ 2))).sub
        (hasDerivAt_const z (3 * y ^ 2)))
    refine h.congr_deriv ?_; simp only [id_eq]; norm_num; ring

private lemma thm91_part_a2_avg (R : ℝ) (hR : 0 < R) :
    ballAvg3D R (fun x y z => (harmH2 x y z) ^ 2) = (12 / 35 : ℝ) * R ^ 4 ∧
    ballAvg3D R (fun x y z => (-2 * x) ^ 2 + (-2 * y) ^ 2 + (4 * z) ^ 2) =
      (24 / 5 : ℝ) * R ^ 2 ∧
    ballAvg3D R (fun _ _ _ => (24 : ℝ)) = 24 ∧
    ballAvg3D R (fun x y z => (harmH3 x y z) ^ 2) = (4 / 21 : ℝ) * R ^ 6 ∧
    ballAvg3D R (fun x y z =>
      (-6 * x * z) ^ 2 + (-6 * y * z) ^ 2 + (6 * z ^ 2 - 3 * x ^ 2 - 3 * y ^ 2) ^ 2) =
      (36 / 7 : ℝ) * R ^ 4 ∧
    ballAvg3D R (fun x y z => 72 * (x ^ 2 + y ^ 2 + 3 * z ^ 2)) = 72 * R ^ 2 ∧
    ballAvg3D R (fun x y z => (serrinH4 x y z) ^ 2) = (64 / 33 : ℝ) * R ^ 8 ∧
    ballAvg3D R (fun x y z =>
      (12 * x * (x ^ 2 + y ^ 2 - 4 * z ^ 2)) ^ 2 +
      (12 * y * (x ^ 2 + y ^ 2 - 4 * z ^ 2)) ^ 2 +
      (16 * z * (2 * z ^ 2 - 3 * x ^ 2 - 3 * y ^ 2)) ^ 2) = (256 / 3 : ℝ) * R ^ 6 ∧
    ballAvg3D R (fun x y z =>
      288 * (48 * z ^ 4 + 16 * z ^ 2 * (x ^ 2 + y ^ 2) + 13 * (x ^ 2 + y ^ 2) ^ 2)) =
      2304 * R ^ 4 ∧
    ballAvg3D ((1 / 2 : ℝ) * R) (fun _ _ _ => (24 : ℝ)) /
      ballAvg3D R (fun _ _ _ => (24 : ℝ)) = 1 ∧
    ballAvg3D ((1 / 2 : ℝ) * R) (fun x y z => 72 * (x ^ 2 + y ^ 2 + 3 * z ^ 2)) /
      ballAvg3D R (fun x y z => 72 * (x ^ 2 + y ^ 2 + 3 * z ^ 2)) = 1 / 4 ∧
    ballAvg3D ((1 / 2 : ℝ) * R) (fun x y z =>
      288 * (48 * z ^ 4 + 16 * z ^ 2 * (x ^ 2 + y ^ 2) + 13 * (x ^ 2 + y ^ 2) ^ 2)) /
      ballAvg3D R (fun x y z =>
        288 * (48 * z ^ 4 + 16 * z ^ 2 * (x ^ 2 + y ^ 2) + 13 * (x ^ 2 + y ^ 2) ^ 2)) =
      1 / 16 := by
  have hRne : R ≠ 0 := ne_of_gt hR
  have hH2_sq : ballAvg3D R (fun x y z => (harmH2 x y z) ^ 2) = (12 / 35 : ℝ) * R ^ 4 := by
    rw [ballAvg3D_radial_mu R hR 4 (fun μ => 9 * μ ^ 4 - 6 * μ ^ 2 + 1) _ (fun r _ μ hμ φ => by
      have hxy := sph_xy_sq r μ φ hμ
      unfold harmH2
      have : 2 * (r * μ) ^ 2 - (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ) ^ 2 -
          (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) ^ 2 = r ^ 2 * (3 * μ ^ 2 - 1) := by linarith
      rw [this]; ring)]
    have hint : ∫ μ in (-1 : ℝ)..1, (9 * μ ^ 4 - 6 * μ ^ 2 + 1) = 8 / 5 := by
      rw [int_add_c (by fun_prop) (by fun_prop),
        int_sub_c (by fun_prop) (by fun_prop),
        intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
        intervalIntegral.integral_const, smul_eq_mul, int_mu_pow 4, int_mu_pow 2]
      norm_num
    rw [hint]; norm_num; ring
  have hH2_grad : ballAvg3D R (fun x y z => (-2 * x) ^ 2 + (-2 * y) ^ 2 + (4 * z) ^ 2) =
      (24 / 5 : ℝ) * R ^ 2 := by
    rw [ballAvg3D_radial_mu R hR 2 (fun μ => 4 + 12 * μ ^ 2) _ (fun r _ μ hμ φ => by
      have hxy := sph_xy_sq r μ φ hμ
      linarith)]
    have hint : ∫ μ in (-1 : ℝ)..1, (4 + 12 * μ ^ 2) = 16 := by
      rw [int_add_c (by fun_prop) (by fun_prop),
        intervalIntegral.integral_const, intervalIntegral.integral_const_mul,
        smul_eq_mul, int_mu_pow 2]
      norm_num
    rw [hint]; norm_num; ring
  have hH2_hess : ∀ S : ℝ, 0 < S → ballAvg3D S (fun _ _ _ => (24 : ℝ)) = 24 := by
    intro S hS
    rw [ballAvg3D_radial_mu S hS 0 (fun _ => (24 : ℝ)) _ (fun _ _ _ _ _ => by ring)]
    rw [intervalIntegral.integral_const, smul_eq_mul]
    norm_num
  have hH3_sq : ballAvg3D R (fun x y z => (harmH3 x y z) ^ 2) = (4 / 21 : ℝ) * R ^ 6 := by
    rw [ballAvg3D_radial_mu R hR 6 (fun μ => 25 * μ ^ 6 - 30 * μ ^ 4 + 9 * μ ^ 2) _
      (fun r _ μ hμ φ => by
        have hxy := sph_xy_sq r μ φ hμ
        unfold harmH3
        have h1 : 2 * (r * μ) ^ 2 - 3 * (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ) ^ 2 -
            3 * (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) ^ 2 = r ^ 2 * (5 * μ ^ 2 - 3) := by
          linarith
        rw [h1]; ring)]
    have hint : ∫ μ in (-1 : ℝ)..1, (25 * μ ^ 6 - 30 * μ ^ 4 + 9 * μ ^ 2) = 8 / 7 := by
      rw [int_add_c (by fun_prop) (by fun_prop),
        int_sub_c (by fun_prop) (by fun_prop),
        intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
        intervalIntegral.integral_const_mul, int_mu_pow 6, int_mu_pow 4, int_mu_pow 2]
      norm_num
    rw [hint]; norm_num; ring
  have hH3_grad : ballAvg3D R (fun x y z =>
      (-6 * x * z) ^ 2 + (-6 * y * z) ^ 2 + (6 * z ^ 2 - 3 * x ^ 2 - 3 * y ^ 2) ^ 2) =
      (36 / 7 : ℝ) * R ^ 4 := by
    rw [ballAvg3D_radial_mu R hR 4 (fun μ => 45 * μ ^ 4 - 18 * μ ^ 2 + 9) _
      (fun r _ μ hμ φ => by
        have hxy := sph_xy_sq r μ φ hμ
        have h1 : 6 * (r * μ) ^ 2 - 3 * (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ) ^ 2 -
            3 * (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) ^ 2 = r ^ 2 * (9 * μ ^ 2 - 3) := by
          linarith
        rw [h1]
        have h2 : (-6 * (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ) * (r * μ)) ^ 2 +
            (-6 * (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) * (r * μ)) ^ 2 =
            36 * (r * μ) ^ 2 * ((r * Real.sqrt (1 - μ ^ 2) * Real.cos φ) ^ 2 +
              (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) ^ 2) := by ring
        rw [h2, hxy]; ring)]
    have hint : ∫ μ in (-1 : ℝ)..1, (45 * μ ^ 4 - 18 * μ ^ 2 + 9) = 24 := by
      rw [int_add_c (by fun_prop) (by fun_prop),
        int_sub_c (by fun_prop) (by fun_prop),
        intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
        intervalIntegral.integral_const, smul_eq_mul, int_mu_pow 4, int_mu_pow 2]
      norm_num
    rw [hint]; norm_num; ring
  have hH3_hess : ∀ S : ℝ, 0 < S →
      ballAvg3D S (fun x y z => 72 * (x ^ 2 + y ^ 2 + 3 * z ^ 2)) = 72 * S ^ 2 := by
    intro S hS
    rw [ballAvg3D_radial_mu S hS 2 (fun μ => 72 + 144 * μ ^ 2) _ (fun r _ μ hμ φ => by
      have hxy := sph_xy_sq r μ φ hμ
      linarith)]
    have hint : ∫ μ in (-1 : ℝ)..1, (72 + 144 * μ ^ 2) = 240 := by
      rw [int_add_c (by fun_prop) (by fun_prop),
        intervalIntegral.integral_const, intervalIntegral.integral_const_mul,
        smul_eq_mul, int_mu_pow 2]
      norm_num
    rw [hint]; norm_num; ring
  have hH4_sq : ballAvg3D R (fun x y z => (serrinH4 x y z) ^ 2) = (64 / 33 : ℝ) * R ^ 8 := by
    rw [ballAvg3D_radial_mu R hR 8
      (fun μ => 1225 * μ ^ 8 - 2100 * μ ^ 6 + 1110 * μ ^ 4 - 180 * μ ^ 2 + 9) _
      (fun r _ μ hμ φ => by
        have hxy := sph_xy_sq r μ φ hμ
        unfold serrinH4
        rw [hxy]; ring)]
    have hint : ∫ μ in (-1 : ℝ)..1,
        (1225 * μ ^ 8 - 2100 * μ ^ 6 + 1110 * μ ^ 4 - 180 * μ ^ 2 + 9) = 128 / 9 := by
      rw [int_add_c (by fun_prop) (by fun_prop),
        int_sub_c (by fun_prop) (by fun_prop),
        int_add_c (by fun_prop) (by fun_prop),
        int_sub_c (by fun_prop) (by fun_prop),
        intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
        intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
        intervalIntegral.integral_const, smul_eq_mul,
        int_mu_pow 8, int_mu_pow 6, int_mu_pow 4, int_mu_pow 2]
      norm_num
    rw [hint]; norm_num; ring
  have hH4_grad : ballAvg3D R (fun x y z =>
      (12 * x * (x ^ 2 + y ^ 2 - 4 * z ^ 2)) ^ 2 +
      (12 * y * (x ^ 2 + y ^ 2 - 4 * z ^ 2)) ^ 2 +
      (16 * z * (2 * z ^ 2 - 3 * x ^ 2 - 3 * y ^ 2)) ^ 2) = (256 / 3 : ℝ) * R ^ 6 := by
    rw [ballAvg3D_radial_mu R hR 6
      (fun μ => 2800 * μ ^ 6 - 2640 * μ ^ 4 + 720 * μ ^ 2 + 144) _
      (fun r _ μ hμ φ => by
        have hxy := sph_xy_sq r μ φ hμ
        have h1 : 2 * (r * μ) ^ 2 - 3 * (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ) ^ 2 -
            3 * (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) ^ 2 = r ^ 2 * (5 * μ ^ 2 - 3) := by
          linarith
        rw [hxy, h1]
        have h2 : (12 * (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ) *
              (r ^ 2 * (1 - μ ^ 2) - 4 * (r * μ) ^ 2)) ^ 2 +
            (12 * (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) *
              (r ^ 2 * (1 - μ ^ 2) - 4 * (r * μ) ^ 2)) ^ 2 =
            144 * ((r * Real.sqrt (1 - μ ^ 2) * Real.cos φ) ^ 2 +
              (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) ^ 2) *
              (r ^ 2 * (1 - μ ^ 2) - 4 * (r * μ) ^ 2) ^ 2 := by ring
        rw [h2, hxy]; ring)]
    have hint : ∫ μ in (-1 : ℝ)..1,
        (2800 * μ ^ 6 - 2640 * μ ^ 4 + 720 * μ ^ 2 + 144) = 512 := by
      rw [int_add_c (by fun_prop) (by fun_prop),
        int_add_c (by fun_prop) (by fun_prop),
        int_sub_c (by fun_prop) (by fun_prop),
        intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
        intervalIntegral.integral_const_mul, intervalIntegral.integral_const, smul_eq_mul,
        int_mu_pow 6, int_mu_pow 4, int_mu_pow 2]
      norm_num
    rw [hint]; norm_num; ring
  have hH4_hess : ∀ S : ℝ, 0 < S →
      ballAvg3D S (fun x y z =>
        288 * (48 * z ^ 4 + 16 * z ^ 2 * (x ^ 2 + y ^ 2) + 13 * (x ^ 2 + y ^ 2) ^ 2)) =
      2304 * S ^ 4 := by
    intro S hS
    rw [ballAvg3D_radial_mu S hS 4
      (fun μ => 12960 * μ ^ 4 - 2880 * μ ^ 2 + 3744) _
      (fun r _ μ hμ φ => by
        have hxy := sph_xy_sq r μ φ hμ
        rw [hxy]; ring)]
    have hint : ∫ μ in (-1 : ℝ)..1, (12960 * μ ^ 4 - 2880 * μ ^ 2 + 3744) = 10752 := by
      rw [int_add_c (by fun_prop) (by fun_prop),
        int_sub_c (by fun_prop) (by fun_prop),
        intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
        intervalIntegral.integral_const, smul_eq_mul, int_mu_pow 4, int_mu_pow 2]
      norm_num
    rw [hint]; norm_num; ring
  have hRhalf : 0 < (1 / 2 : ℝ) * R := by linarith
  refine ⟨hH2_sq, hH2_grad, hH2_hess R hR, hH3_sq, hH3_grad, hH3_hess R hR,
    hH4_sq, hH4_grad, hH4_hess R hR, ?_, ?_, ?_⟩
  · rw [hH2_hess _ hRhalf, hH2_hess _ hR]; norm_num
  · rw [hH3_hess _ hRhalf, hH3_hess _ hR]; field_simp [hRne]; norm_num
  · rw [hH4_hess _ hRhalf, hH4_hess _ hR]; field_simp [hRne]; norm_num

-- Exact spherical ball averages of degree-≤2 harmonic components & cross terms

private lemma ballAvg3D_const_val (R c : ℝ) (hR : 0 < R) :
    ballAvg3D R (fun _ _ _ => c) = c := by
  rw [ballAvg3D_radial_mu R hR 0 (fun _ => c) _ (fun _ _ _ _ _ => by ring),
    intervalIntegral.integral_const, smul_eq_mul]
  ring

private lemma ballAvg3D_lin_zero (R : ℝ) (g : Vec3) :
    ballAvg3D R (fun x y z => vecDot g ![x, y, z]) = 0 := by
  unfold ballAvg3D
  have hinner : ∀ r : ℝ,
      (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
        r ^ 2 * vecDot g ![r * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
          r * Real.sqrt (1 - μ ^ 2) * Real.sin φ, r * μ]) = 0 := by
    intro r
    have hμ : (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
        r ^ 2 * vecDot g ![r * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
          r * Real.sqrt (1 - μ ^ 2) * Real.sin φ, r * μ]) =
        ∫ μ in (-1 : ℝ)..1, (2 * Real.pi * g 2 * r ^ 3) * μ := by
      refine intervalIntegral.integral_congr fun μ _ => ?_
      have hpt : ∀ φ : ℝ,
          r ^ 2 * vecDot g ![r * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
            r * Real.sqrt (1 - μ ^ 2) * Real.sin φ, r * μ] =
          (r ^ 2 * (g 2 * r * μ)) * (1 : ℝ) +
          (r ^ 2 * (g 0 * r * Real.sqrt (1 - μ ^ 2))) * Real.cos φ +
          (r ^ 2 * (g 1 * r * Real.sqrt (1 - μ ^ 2))) * Real.sin φ +
          0 * (Real.cos φ) ^ 2 + 0 * (Real.sin φ) ^ 2 + 0 * (Real.cos φ * Real.sin φ) := by
        intro φ; simp [vecDot, Fin.sum_univ_three]; ring
      simp_rw [hpt]; rw [int_trig6_2pi]; ring
    rw [hμ, intervalIntegral.integral_const_mul, int_mu_id, mul_zero]
  simp_rw [hinner]; simp

private lemma ballAvg3D_quad_zero (R : ℝ) (H : Mat3) (hSym : Hᵀ = H) (hTr : H.trace = 0) :
    ballAvg3D R (fun x y z => (1 / 2 : ℝ) * quadForm ![x, y, z] H) = 0 := by
  obtain ⟨h10, h20, h21⟩ := mat3_sym_entries' hSym
  have htr : H 0 0 + H 1 1 + H 2 2 = 0 := by rw [← trace_expand3]; exact hTr
  unfold ballAvg3D
  have hinner : ∀ r : ℝ,
      (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
        r ^ 2 * ((1 / 2 : ℝ) * quadForm ![r * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
          r * Real.sqrt (1 - μ ^ 2) * Real.sin φ, r * μ] H)) = 0 := by
    intro r
    have hμ : (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
        r ^ 2 * ((1 / 2 : ℝ) * quadForm ![r * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
          r * Real.sqrt (1 - μ ^ 2) * Real.sin φ, r * μ] H)) =
        ∫ μ in (-1 : ℝ)..1,
          ((-(1 / 2 : ℝ) * Real.pi * H 2 2 * r ^ 4) * (1 : ℝ) +
            0 * μ + ((3 / 2 : ℝ) * Real.pi * H 2 2 * r ^ 4) * μ ^ 2 +
            0 * μ ^ 3 + 0 * μ ^ 4) := by
      refine intervalIntegral.integral_congr fun μ hμ => ?_
      have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by
        simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
      have hs2 : (r * Real.sqrt (1 - μ ^ 2)) ^ 2 = r ^ 2 * (1 - μ ^ 2) := by
        rw [mul_pow, Real.sq_sqrt (by nlinarith)]
      set s := r * Real.sqrt (1 - μ ^ 2)
      have hpt : ∀ φ : ℝ,
          r ^ 2 * ((1 / 2 : ℝ) * quadForm ![s * Real.cos φ, s * Real.sin φ, r * μ] H) =
          (r ^ 2 * ((1 / 2 : ℝ) * H 2 2 * (r * μ) ^ 2)) * (1 : ℝ) +
          (r ^ 2 * (H 0 2 * s * (r * μ))) * Real.cos φ +
          (r ^ 2 * (H 1 2 * s * (r * μ))) * Real.sin φ +
          (r ^ 2 * ((1 / 2 : ℝ) * H 0 0 * s ^ 2)) * (Real.cos φ) ^ 2 +
          (r ^ 2 * ((1 / 2 : ℝ) * H 1 1 * s ^ 2)) * (Real.sin φ) ^ 2 +
          (r ^ 2 * (H 0 1 * s ^ 2)) * (Real.cos φ * Real.sin φ) := by
        intro φ
        simp only [quadForm, Fin.sum_univ_three,
          Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
          Matrix.tail_cons, Fin.isValue, h10, h20, h21]
        ring
      change (∫ φ in (0 : ℝ)..(2 * Real.pi),
          r ^ 2 * ((1 / 2 : ℝ) * quadForm ![s * Real.cos φ, s * Real.sin φ, r * μ] H)) = _
      simp_rw [hpt]; rw [int_trig6_2pi, hs2]
      linear_combination (1 / 2 : ℝ) * Real.pi * r ^ 4 * (1 - μ ^ 2) * htr
    rw [hμ, int_poly4_mu]; ring
  simp_rw [hinner]; simp

private lemma ballAvg3D_lin_quad_zero (R : ℝ) (g : Vec3) (H : Mat3) (hSym : Hᵀ = H) :
    ballAvg3D R (fun x y z => vecDot g ![x, y, z] * ((1 / 2 : ℝ) * quadForm ![x, y, z] H)) = 0 := by
  obtain ⟨h10, h20, h21⟩ := mat3_sym_entries' hSym
  unfold ballAvg3D
  have hinner : ∀ r : ℝ,
      (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
        r ^ 2 * (vecDot g ![r * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
            r * Real.sqrt (1 - μ ^ 2) * Real.sin φ, r * μ] *
          ((1 / 2 : ℝ) * quadForm ![r * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
            r * Real.sqrt (1 - μ ^ 2) * Real.sin φ, r * μ] H))) = 0 := by
    intro r
    have hμ : (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
        r ^ 2 * (vecDot g ![r * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
            r * Real.sqrt (1 - μ ^ 2) * Real.sin φ, r * μ] *
          ((1 / 2 : ℝ) * quadForm ![r * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
            r * Real.sqrt (1 - μ ^ 2) * Real.sin φ, r * μ] H))) =
        ∫ μ in (-1 : ℝ)..1,
          (0 * (1 : ℝ) +
            (Real.pi * r ^ 5 * ((1 / 2 : ℝ) * g 2 * (H 0 0 + H 1 1) +
              g 0 * H 0 2 + g 1 * H 1 2)) * μ +
            0 * μ ^ 2 +
            (Real.pi * r ^ 5 * (g 2 * H 2 2 - (1 / 2 : ℝ) * g 2 * (H 0 0 + H 1 1) -
              g 0 * H 0 2 - g 1 * H 1 2)) * μ ^ 3 +
            0 * μ ^ 4) := by
      refine intervalIntegral.integral_congr fun μ hμ => ?_
      have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by
        simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
      have hs2 : (r * Real.sqrt (1 - μ ^ 2)) ^ 2 = r ^ 2 * (1 - μ ^ 2) := by
        rw [mul_pow, Real.sq_sqrt (by nlinarith)]
      set s := r * Real.sqrt (1 - μ ^ 2)
      set z := r * μ
      have hpt : ∀ φ : ℝ,
          r ^ 2 * (vecDot g ![s * Real.cos φ, s * Real.sin φ, z] *
            ((1 / 2 : ℝ) * quadForm ![s * Real.cos φ, s * Real.sin φ, z] H)) =
          (r ^ 2 * ((1 / 2 : ℝ) * g 2 * H 2 2 * z ^ 3)) * (1 : ℝ) +
          (r ^ 2 * ((1 / 2 : ℝ) * g 0 * H 2 2 * s * z ^ 2 + g 2 * H 0 2 * s * z ^ 2)) * Real.cos φ +
          (r ^ 2 * ((1 / 2 : ℝ) * g 1 * H 2 2 * s * z ^ 2 + g 2 * H 1 2 * s * z ^ 2)) * Real.sin φ +
          (r ^ 2 * ((1 / 2 : ℝ) * g 2 * H 0 0 * s ^ 2 * z + g 0 * H 0 2 * s ^ 2 * z)) * (Real.cos φ) ^ 2 +
          (r ^ 2 * ((1 / 2 : ℝ) * g 2 * H 1 1 * s ^ 2 * z + g 1 * H 1 2 * s ^ 2 * z)) * (Real.sin φ) ^ 2 +
          (r ^ 2 * (g 2 * H 0 1 * s ^ 2 * z + (g 0 * H 1 2 + g 1 * H 0 2) * s ^ 2 * z)) * (Real.cos φ * Real.sin φ) +
          (r ^ 2 * ((1 / 2 : ℝ) * g 0 * H 0 0 * s ^ 3)) * (Real.cos φ) ^ 3 +
          (r ^ 2 * ((1 / 2 : ℝ) * g 1 * H 1 1 * s ^ 3)) * (Real.sin φ) ^ 3 +
          (r ^ 2 * (((1 / 2 : ℝ) * g 1 * H 0 0 + g 0 * H 0 1) * s ^ 3)) * ((Real.cos φ) ^ 2 * Real.sin φ) +
          (r ^ 2 * (((1 / 2 : ℝ) * g 0 * H 1 1 + g 1 * H 0 1) * s ^ 3)) * (Real.cos φ * (Real.sin φ) ^ 2) +
          0 * (Real.cos φ) ^ 4 + 0 * (Real.sin φ) ^ 4 + 0 * ((Real.cos φ) ^ 2 * (Real.sin φ) ^ 2) +
          0 * ((Real.cos φ) ^ 3 * Real.sin φ) + 0 * (Real.cos φ * (Real.sin φ) ^ 3) := by
        intro φ
        simp only [vecDot, quadForm, Fin.sum_univ_three,
          Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
          Matrix.tail_cons, Fin.isValue, h10, h20, h21]
        ring
      change (∫ φ in (0 : ℝ)..(2 * Real.pi),
          r ^ 2 * (vecDot g ![s * Real.cos φ, s * Real.sin φ, z] *
            ((1 / 2 : ℝ) * quadForm ![s * Real.cos φ, s * Real.sin φ, z] H))) = _
      simp_rw [hpt]; rw [int_trig15_2pi, hs2]; dsimp [z]; ring
    rw [hμ, int_poly4_mu]; ring
  simp_rw [hinner]; simp

private lemma ballAvg3D_lin_sq (R : ℝ) (g : Vec3) (hR : 0 < R) :
    ballAvg3D R (fun x y z => (vecDot g ![x, y, z]) ^ 2) = (R ^ 2 / 5) * vecSqNorm g := by
  unfold ballAvg3D
  have hr : (∫ r in (0 : ℝ)..R, ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
      r ^ 2 * (vecDot g ![r * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
        r * Real.sqrt (1 - μ ^ 2) * Real.sin φ, r * μ]) ^ 2) =
      ∫ r in (0 : ℝ)..R, ((4 * Real.pi / 3) * (g 0 ^ 2 + g 1 ^ 2 + g 2 ^ 2)) * r ^ 4 := by
    refine intervalIntegral.integral_congr fun r _ => ?_
    have hμ : (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
        r ^ 2 * (vecDot g ![r * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
          r * Real.sqrt (1 - μ ^ 2) * Real.sin φ, r * μ]) ^ 2) =
        ∫ μ in (-1 : ℝ)..1,
          ((Real.pi * r ^ 4 * (g 0 ^ 2 + g 1 ^ 2)) * (1 : ℝ) +
            0 * μ +
            (Real.pi * r ^ 4 * (2 * g 2 ^ 2 - g 0 ^ 2 - g 1 ^ 2)) * μ ^ 2 +
            0 * μ ^ 3 + 0 * μ ^ 4) := by
      refine intervalIntegral.integral_congr fun μ hμ => ?_
      have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by
        simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
      have hs2 : (r * Real.sqrt (1 - μ ^ 2)) ^ 2 = r ^ 2 * (1 - μ ^ 2) := by
        rw [mul_pow, Real.sq_sqrt (by nlinarith)]
      set s := r * Real.sqrt (1 - μ ^ 2)
      have hpt : ∀ φ : ℝ,
          r ^ 2 * (vecDot g ![s * Real.cos φ, s * Real.sin φ, r * μ]) ^ 2 =
          (r ^ 2 * (g 2 ^ 2 * (r * μ) ^ 2)) * (1 : ℝ) +
          (r ^ 2 * (2 * g 0 * g 2 * s * (r * μ))) * Real.cos φ +
          (r ^ 2 * (2 * g 1 * g 2 * s * (r * μ))) * Real.sin φ +
          (r ^ 2 * (g 0 ^ 2 * s ^ 2)) * (Real.cos φ) ^ 2 +
          (r ^ 2 * (g 1 ^ 2 * s ^ 2)) * (Real.sin φ) ^ 2 +
          (r ^ 2 * (2 * g 0 * g 1 * s ^ 2)) * (Real.cos φ * Real.sin φ) := by
        intro φ; simp [vecDot, Fin.sum_univ_three]; ring
      change (∫ φ in (0 : ℝ)..(2 * Real.pi),
          r ^ 2 * (vecDot g ![s * Real.cos φ, s * Real.sin φ, r * μ]) ^ 2) = _
      simp_rw [hpt]; rw [int_trig6_2pi, hs2]; ring
    rw [hμ, int_poly4_mu]; ring
  rw [hr, intervalIntegral.integral_const_mul, int_pow_ab]
  have hRne : R ≠ 0 := ne_of_gt hR
  have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
  have hgv : vecSqNorm g = g 0 ^ 2 + g 1 ^ 2 + g 2 ^ 2 := by
    simp [vecSqNorm, Fin.sum_univ_three]
  rw [hgv]; field_simp [hRne, hpi]; ring

private lemma ballAvg3D_quad_sq (R : ℝ) (H : Mat3) (hR : 0 < R) (hSym : Hᵀ = H) (hTr : H.trace = 0) :
    ballAvg3D R (fun x y z => ((1 / 2 : ℝ) * quadForm ![x, y, z] H) ^ 2) =
      (R ^ 4 / 70) * hsNormSq H := by
  obtain ⟨h10, h20, h21⟩ := mat3_sym_entries' hSym
  have htr : H 0 0 + H 1 1 + H 2 2 = 0 := by rw [← trace_expand3]; exact hTr
  unfold ballAvg3D
  have hr : (∫ r in (0 : ℝ)..R, ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
      r ^ 2 * ((1 / 2 : ℝ) * quadForm ![r * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
        r * Real.sqrt (1 - μ ^ 2) * Real.sin φ, r * μ] H) ^ 2) =
      ∫ r in (0 : ℝ)..R,
        ((2 * Real.pi / 15) * (H 0 0 ^ 2 + H 1 1 ^ 2 + H 2 2 ^ 2 +
          2 * H 0 1 ^ 2 + 2 * H 0 2 ^ 2 + 2 * H 1 2 ^ 2)) * r ^ 6 := by
    refine intervalIntegral.integral_congr fun r _ => ?_
    set P0 := (3 / 16 : ℝ) * (H 0 0 ^ 2 + H 1 1 ^ 2) + (1 / 8 : ℝ) * H 0 0 * H 1 1 +
      (1 / 4 : ℝ) * H 0 1 ^ 2
    set P2 := H 0 2 ^ 2 + H 1 2 ^ 2 + (1 / 2 : ℝ) * H 2 2 * (H 0 0 + H 1 1)
    have hμ : (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
        r ^ 2 * ((1 / 2 : ℝ) * quadForm ![r * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
          r * Real.sqrt (1 - μ ^ 2) * Real.sin φ, r * μ] H) ^ 2) =
        ∫ μ in (-1 : ℝ)..1,
          ((Real.pi * r ^ 6 * P0) * (1 : ℝ) +
            0 * μ +
            (Real.pi * r ^ 6 * (P2 - 2 * P0)) * μ ^ 2 +
            0 * μ ^ 3 +
            (Real.pi * r ^ 6 * ((1 / 2 : ℝ) * H 2 2 ^ 2 - P2 + P0)) * μ ^ 4) := by
      refine intervalIntegral.integral_congr fun μ hμ => ?_
      have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by
        simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
      have hs2 : (r * Real.sqrt (1 - μ ^ 2)) ^ 2 = r ^ 2 * (1 - μ ^ 2) := by
        rw [mul_pow, Real.sq_sqrt (by nlinarith)]
      set s := r * Real.sqrt (1 - μ ^ 2)
      set z := r * μ
      set B0 := (1 / 2 : ℝ) * H 2 2 * z ^ 2
      set B1 := H 0 2 * s * z
      set B2 := H 1 2 * s * z
      set B3 := (1 / 2 : ℝ) * H 0 0 * s ^ 2
      set B4 := (1 / 2 : ℝ) * H 1 1 * s ^ 2
      set B5 := H 0 1 * s ^ 2
      have hpt : ∀ φ : ℝ,
          r ^ 2 * ((1 / 2 : ℝ) * quadForm ![s * Real.cos φ, s * Real.sin φ, z] H) ^ 2 =
          (r ^ 2 * B0 ^ 2) * (1 : ℝ) +
          (r ^ 2 * (2 * B0 * B1)) * Real.cos φ +
          (r ^ 2 * (2 * B0 * B2)) * Real.sin φ +
          (r ^ 2 * (B1 ^ 2 + 2 * B0 * B3)) * (Real.cos φ) ^ 2 +
          (r ^ 2 * (B2 ^ 2 + 2 * B0 * B4)) * (Real.sin φ) ^ 2 +
          (r ^ 2 * (2 * B1 * B2 + 2 * B0 * B5)) * (Real.cos φ * Real.sin φ) +
          (r ^ 2 * (2 * B1 * B3)) * (Real.cos φ) ^ 3 +
          (r ^ 2 * (2 * B2 * B4)) * (Real.sin φ) ^ 3 +
          (r ^ 2 * (2 * B2 * B3 + 2 * B1 * B5)) * ((Real.cos φ) ^ 2 * Real.sin φ) +
          (r ^ 2 * (2 * B1 * B4 + 2 * B2 * B5)) * (Real.cos φ * (Real.sin φ) ^ 2) +
          (r ^ 2 * B3 ^ 2) * (Real.cos φ) ^ 4 +
          (r ^ 2 * B4 ^ 2) * (Real.sin φ) ^ 4 +
          (r ^ 2 * (2 * B3 * B4 + B5 ^ 2)) * ((Real.cos φ) ^ 2 * (Real.sin φ) ^ 2) +
          (r ^ 2 * (2 * B3 * B5)) * ((Real.cos φ) ^ 3 * Real.sin φ) +
          (r ^ 2 * (2 * B4 * B5)) * (Real.cos φ * (Real.sin φ) ^ 3) := by
        intro φ
        have hl : (1 / 2 : ℝ) * quadForm ![s * Real.cos φ, s * Real.sin φ, z] H =
            B0 + B1 * Real.cos φ + B2 * Real.sin φ + B3 * (Real.cos φ) ^ 2 +
            B4 * (Real.sin φ) ^ 2 + B5 * (Real.cos φ * Real.sin φ) := by
          simp only [quadForm, Fin.sum_univ_three,
            Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
            Matrix.tail_cons, Fin.isValue, h10, h20, h21, B0, B1, B2, B3, B4, B5]
          ring
        rw [hl]; ring
      change (∫ φ in (0 : ℝ)..(2 * Real.pi),
          r ^ 2 * ((1 / 2 : ℝ) * quadForm ![s * Real.cos φ, s * Real.sin φ, z] H) ^ 2) = _
      simp_rw [hpt]; rw [int_trig15_2pi]
      simp only [B0, B1, B2, B3, B4, B5, P0, P2, z]
      have hs_eq : (H 0 2 * s * (r * μ)) ^ 2 = H 0 2 ^ 2 * s ^ 2 * (r * μ) ^ 2 := by ring
      have hs_eq2 : (H 1 2 * s * (r * μ)) ^ 2 = H 1 2 ^ 2 * s ^ 2 * (r * μ) ^ 2 := by ring
      rw [hs_eq, hs_eq2, hs2]; ring
    rw [hμ, int_poly4_mu]
    simp only [P0, P2]
    have hsqtr : (H 0 0 + H 1 1 + H 2 2) ^ 2 = 0 := by rw [htr]; norm_num
    linear_combination (Real.pi / 15) * r ^ 6 * hsqtr
  rw [hr, intervalIntegral.integral_const_mul, int_pow_ab]
  have hRne : R ≠ 0 := ne_of_gt hR
  have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
  have hHnorm : hsNormSq H = H 0 0 ^ 2 + H 1 1 ^ 2 + H 2 2 ^ 2 +
      2 * H 0 1 ^ 2 + 2 * H 0 2 ^ 2 + 2 * H 1 2 ^ 2 := by
    rw [hsNormSq_expand3, h10, h20, h21]; ring
  rw [hHnorm]; field_simp [hRne, hpi]; ring

private lemma cont_quadHarmPoly (c₀ : ℝ) (g : Vec3) (H : Mat3) :
    Continuous (fun p : ℝ × ℝ × ℝ => quadHarmPoly c₀ g H p.1 p.2.1 p.2.2) := by
  have heq : (fun p : ℝ × ℝ × ℝ => quadHarmPoly c₀ g H p.1 p.2.1 p.2.2) =
      fun p => c₀ + (g 0 * p.1 + g 1 * p.2.1 + g 2 * p.2.2) +
        (1 / 2 : ℝ) * (p.1 * (H 0 0 * p.1 + H 0 1 * p.2.1 + H 0 2 * p.2.2) +
          p.2.1 * (H 1 0 * p.1 + H 1 1 * p.2.1 + H 1 2 * p.2.2) +
          p.2.2 * (H 2 0 * p.1 + H 2 1 * p.2.1 + H 2 2 * p.2.2)) := by
    funext p
    simp [quadHarmPoly, vecDot, quadForm, Fin.sum_univ_three]
    ring
  rw [heq]; fun_prop

private lemma ballAvg3D_quadHarmPoly_sq (R c₀ : ℝ) (g : Vec3) (H : Mat3)
    (hR : 0 < R) (hSym : Hᵀ = H) (hTr : H.trace = 0) :
    ballAvg3D R (fun x y z => (quadHarmPoly c₀ g H x y z) ^ 2) =
      c₀ ^ 2 + (R ^ 2 / 5) * vecSqNorm g + (R ^ 4 / 70) * hsNormSq H ∧
    ballAvg3D R (fun x y z => (vecDot g ![x, y, z] + (1 / 2 : ℝ) * quadForm ![x, y, z] H) ^ 2) =
      (R ^ 2 / 5) * vecSqNorm g + (R ^ 4 / 70) * hsNormSq H ∧
    ballAvg3D R (fun x y z => ((1 / 2 : ℝ) * quadForm ![x, y, z] H) ^ 2) =
      (R ^ 4 / 70) * hsNormSq H := by
  have hQ2 := ballAvg3D_quad_sq R H hR hSym hTr
  have hL2 := ballAvg3D_lin_sq R g hR
  have hL0 := ballAvg3D_lin_zero R g
  have hQ0 := ballAvg3D_quad_zero R H hSym hTr
  have hLQ := ballAvg3D_lin_quad_zero R g H hSym
  have hg_cont : Continuous (fun p : ℝ × ℝ × ℝ => vecDot g ![p.1, p.2.1, p.2.2]) := by
    have := cont_quadHarmPoly 0 g 0; simpa [quadHarmPoly, quadForm] using this
  have hq_cont : Continuous (fun p : ℝ × ℝ × ℝ => (1 / 2 : ℝ) * quadForm ![p.1, p.2.1, p.2.2] H) := by
    have := cont_quadHarmPoly 0 0 H; simpa [quadHarmPoly, vecDot] using this
  have h1 : ballAvg3D R (fun x y z =>
      (vecDot g ![x, y, z] + (1 / 2 : ℝ) * quadForm ![x, y, z] H) ^ 2) =
      (R ^ 2 / 5) * vecSqNorm g + (R ^ 4 / 70) * hsNormSq H := by
    have heq : (fun x y z => (vecDot g ![x, y, z] + (1 / 2 : ℝ) * quadForm ![x, y, z] H) ^ 2) =
        fun x y z => (vecDot g ![x, y, z]) ^ 2 +
          (2 * (vecDot g ![x, y, z] * ((1 / 2 : ℝ) * quadForm ![x, y, z] H)) +
            ((1 / 2 : ℝ) * quadForm ![x, y, z] H) ^ 2) := by funext x y z; ring
    rw [heq,
      ballAvg3D_add R _ _ (hg_cont.pow 2) ((continuous_const.mul (hg_cont.mul hq_cont)).add (hq_cont.pow 2)),
      ballAvg3D_add R _ _ (continuous_const.mul (hg_cont.mul hq_cont)) (hq_cont.pow 2),
      ballAvg3D_const_mul, hL2, hLQ, hQ2]
    ring
  have h0 : ballAvg3D R (fun x y z => (quadHarmPoly c₀ g H x y z) ^ 2) =
      c₀ ^ 2 + (R ^ 2 / 5) * vecSqNorm g + (R ^ 4 / 70) * hsNormSq H := by
    have heq : (fun x y z => (quadHarmPoly c₀ g H x y z) ^ 2) =
        fun x y z => c₀ ^ 2 +
          ((2 * c₀) * vecDot g ![x, y, z] +
            ((2 * c₀) * ((1 / 2 : ℝ) * quadForm ![x, y, z] H) +
              (vecDot g ![x, y, z] + (1 / 2 : ℝ) * quadForm ![x, y, z] H) ^ 2)) := by
      funext x y z; simp only [quadHarmPoly]; ring
    rw [heq,
      ballAvg3D_add R _ _ continuous_const
        ((continuous_const.mul hg_cont).add
          ((continuous_const.mul hq_cont).add ((hg_cont.add hq_cont).pow 2))),
      ballAvg3D_add R _ _ (continuous_const.mul hg_cont)
        ((continuous_const.mul hq_cont).add ((hg_cont.add hq_cont).pow 2)),
      ballAvg3D_add R _ _ (continuous_const.mul hq_cont) ((hg_cont.add hq_cont).pow 2),
      ballAvg3D_const_val R (c₀ ^ 2) hR, ballAvg3D_const_mul, ballAvg3D_const_mul,
      hL0, hQ0, h1]
    ring
  exact ⟨h0, h1, hQ2⟩

private lemma ballAvg3D_orthog_h3_h4 (R c₀ c₃ c₄ : ℝ) (g : Vec3) (H : Mat3)
    (hR : 0 < R) (hSym : Hᵀ = H) (hTr : H.trace = 0) :
    ballAvg3D R (fun x y z =>
      quadHarmPoly c₀ g H x y z * (c₃ * harmH3 x y z + c₄ * serrinH4 x y z)) = 0 ∧
    ballAvg3D R (fun x y z => harmH3 x y z * serrinH4 x y z) = 0 := by
  obtain ⟨h10, h20, h21⟩ := mat3_sym_entries' hSym
  have htr : H 0 0 + H 1 1 + H 2 2 = 0 := by rw [← trace_expand3]; exact hTr
  constructor
  · unfold ballAvg3D
    have hzero :
        (∫ r in (0 : ℝ)..R, ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          r ^ 2 * (quadHarmPoly c₀ g H
              (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ)
              (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) (r * μ) *
            (c₃ * harmH3 (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ)
                (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) (r * μ) +
              c₄ * serrinH4 (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ)
                (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) (r * μ)))) = 0 := by
      have hinner : ∀ r : ℝ,
          (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
            r ^ 2 * (quadHarmPoly c₀ g H
                (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ)
                (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) (r * μ) *
              (c₃ * harmH3 (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ)
                  (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) (r * μ) +
                c₄ * serrinH4 (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ)
                  (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) (r * μ)))) = 0 := by
        intro r
        have hμ_step :
            (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
              r ^ 2 * (quadHarmPoly c₀ g H
                  (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ)
                  (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) (r * μ) *
                (c₃ * harmH3 (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ)
                    (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) (r * μ) +
                  c₄ * serrinH4 (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ)
                    (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) (r * μ)))) =
            ∫ μ in (-1 : ℝ)..1,
              (r ^ 2 * (c₃ * r ^ 3 * μ * (5 * μ ^ 2 - 3) +
                  c₄ * r ^ 4 * (35 * μ ^ 4 - 30 * μ ^ 2 + 3)) *
                (2 * Real.pi * c₀ + 2 * Real.pi * g 2 * r * μ +
                  (1 / 2 : ℝ) * Real.pi * H 2 2 * r ^ 2 * (3 * μ ^ 2 - 1))) := by
          refine intervalIntegral.integral_congr fun μ hμ => ?_
          have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by
            simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
          have h1m : 0 ≤ 1 - μ ^ 2 := by nlinarith
          set s : ℝ := r * Real.sqrt (1 - μ ^ 2)
          have hs2 : s ^ 2 = r ^ 2 * (1 - μ ^ 2) := by
            dsimp [s]; rw [mul_pow, Real.sq_sqrt h1m]
          set z : ℝ := r * μ
          set W : ℝ := c₃ * r ^ 3 * μ * (5 * μ ^ 2 - 3) +
            c₄ * r ^ 4 * (35 * μ ^ 4 - 30 * μ ^ 2 + 3)
          have hW_eq : ∀ φ : ℝ,
              c₃ * harmH3 (s * Real.cos φ) (s * Real.sin φ) z +
                c₄ * serrinH4 (s * Real.cos φ) (s * Real.sin φ) z = W := by
            intro φ
            have hxy := sph_xy_sq r μ φ hμ
            dsimp [harmH3, serrinH4, W, s, z]
            have h3 : 2 * (r * μ) ^ 2 - 3 * (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ) ^ 2 -
                3 * (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) ^ 2 = r ^ 2 * (5 * μ ^ 2 - 3) := by
              linarith
            rw [h3, hxy]; ring
          have hpt : ∀ φ : ℝ,
              r ^ 2 * (quadHarmPoly c₀ g H (s * Real.cos φ) (s * Real.sin φ) z *
                (c₃ * harmH3 (s * Real.cos φ) (s * Real.sin φ) z +
                  c₄ * serrinH4 (s * Real.cos φ) (s * Real.sin φ) z)) =
              (r ^ 2 * W * (c₀ + g 2 * z + (1 / 2 : ℝ) * H 2 2 * z ^ 2)) * (1 : ℝ) +
              (r ^ 2 * W * (g 0 * s + H 0 2 * s * z)) * Real.cos φ +
              (r ^ 2 * W * (g 1 * s + H 1 2 * s * z)) * Real.sin φ +
              (r ^ 2 * W * ((1 / 2 : ℝ) * H 0 0 * s ^ 2)) * (Real.cos φ) ^ 2 +
              (r ^ 2 * W * ((1 / 2 : ℝ) * H 1 1 * s ^ 2)) * (Real.sin φ) ^ 2 +
              (r ^ 2 * W * (H 0 1 * s ^ 2)) * (Real.cos φ * Real.sin φ) := by
            intro φ
            rw [hW_eq φ]
            simp only [quadHarmPoly, vecDot, quadForm, Fin.sum_univ_three,
              Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
              Matrix.tail_cons, Fin.isValue, h10, h20, h21]
            ring
          change (∫ φ in (0 : ℝ)..(2 * Real.pi),
              r ^ 2 * (quadHarmPoly c₀ g H (s * Real.cos φ) (s * Real.sin φ) z *
                (c₃ * harmH3 (s * Real.cos φ) (s * Real.sin φ) z +
                  c₄ * serrinH4 (s * Real.cos φ) (s * Real.sin φ) z))) = _
          simp_rw [hpt]
          rw [int_trig6_2pi, hs2]
          dsimp [z, W]
          have hH01 : H 0 0 + H 1 1 = -H 2 2 := by linarith
          linear_combination (1 / 2 : ℝ) * Real.pi * r ^ 4 * (1 - μ ^ 2) *
            (c₃ * r ^ 3 * μ * (5 * μ ^ 2 - 3) + c₄ * r ^ 4 * (35 * μ ^ 4 - 30 * μ ^ 2 + 3)) * hH01
        rw [hμ_step]
        have hpoly : (fun μ : ℝ =>
            r ^ 2 * (c₃ * r ^ 3 * μ * (5 * μ ^ 2 - 3) +
                c₄ * r ^ 4 * (35 * μ ^ 4 - 30 * μ ^ 2 + 3)) *
              (2 * Real.pi * c₀ + 2 * Real.pi * g 2 * r * μ +
                (1 / 2 : ℝ) * Real.pi * H 2 2 * r ^ 2 * (3 * μ ^ 2 - 1))) =
            fun μ =>
              (2 * Real.pi * c₀ * c₃ * r ^ 5) * (5 * μ ^ 3 - 3 * μ) +
              (2 * Real.pi * c₀ * c₄ * r ^ 6) * (35 * μ ^ 4 - 30 * μ ^ 2 + 3) +
              (2 * Real.pi * g 2 * c₃ * r ^ 6) * (5 * μ ^ 4 - 3 * μ ^ 2) +
              (2 * Real.pi * g 2 * c₄ * r ^ 7) * (35 * μ ^ 5 - 30 * μ ^ 3 + 3 * μ) +
              ((1 / 2 : ℝ) * Real.pi * H 2 2 * c₃ * r ^ 7) * (15 * μ ^ 5 - 14 * μ ^ 3 + 3 * μ) +
              ((1 / 2 : ℝ) * Real.pi * H 2 2 * c₄ * r ^ 8) *
                (105 * μ ^ 6 - 125 * μ ^ 4 + 39 * μ ^ 2 - 3) := by
          funext μ; ring
        rw [hpoly]
        have hp1 : Continuous (fun μ : ℝ => (2 * Real.pi * c₀ * c₃ * r ^ 5) * (5 * μ ^ 3 - 3 * μ)) :=
          by fun_prop
        have hp2 : Continuous (fun μ : ℝ =>
            (2 * Real.pi * c₀ * c₄ * r ^ 6) * (35 * μ ^ 4 - 30 * μ ^ 2 + 3)) := by fun_prop
        have hp3 : Continuous (fun μ : ℝ => (2 * Real.pi * g 2 * c₃ * r ^ 6) * (5 * μ ^ 4 - 3 * μ ^ 2)) :=
          by fun_prop
        have hp4 : Continuous (fun μ : ℝ =>
            (2 * Real.pi * g 2 * c₄ * r ^ 7) * (35 * μ ^ 5 - 30 * μ ^ 3 + 3 * μ)) := by fun_prop
        have hp5 : Continuous (fun μ : ℝ =>
            ((1 / 2 : ℝ) * Real.pi * H 2 2 * c₃ * r ^ 7) * (15 * μ ^ 5 - 14 * μ ^ 3 + 3 * μ)) :=
          by fun_prop
        have hp6 : Continuous (fun μ : ℝ =>
            ((1 / 2 : ℝ) * Real.pi * H 2 2 * c₄ * r ^ 8) *
              (105 * μ ^ 6 - 125 * μ ^ 4 + 39 * μ ^ 2 - 3)) := by fun_prop
        have s1 := cont_add_pt hp1 hp2
        have s2 := cont_add_pt s1 hp3
        have s3 := cont_add_pt s2 hp4
        have s4 := cont_add_pt s3 hp5
        rw [int_add_c s4 hp6, int_add_c s3 hp5, int_add_c s2 hp4, int_add_c s1 hp3,
          int_add_c hp1 hp2]
        simp_rw [intervalIntegral.integral_const_mul]
        have hI1 : ∫ μ in (-1 : ℝ)..1, (5 * μ ^ 3 - 3 * μ) = 0 := by
          rw [int_sub_c (by fun_prop) (by fun_prop),
            intervalIntegral.integral_const_mul, int_mul_mu, int_mu_pow 3]; norm_num
        have hI2 : ∫ μ in (-1 : ℝ)..1, (35 * μ ^ 4 - 30 * μ ^ 2 + 3) = 0 := by
          rw [int_add_c (by fun_prop) (by fun_prop),
            int_sub_c (by fun_prop) (by fun_prop),
            intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
            intervalIntegral.integral_const, smul_eq_mul, int_mu_pow 4, int_mu_pow 2]; norm_num
        have hI3 : ∫ μ in (-1 : ℝ)..1, (5 * μ ^ 4 - 3 * μ ^ 2) = 0 := by
          rw [int_sub_c (by fun_prop) (by fun_prop),
            intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
            int_mu_pow 4, int_mu_pow 2]; norm_num
        have hI4 : ∫ μ in (-1 : ℝ)..1, (35 * μ ^ 5 - 30 * μ ^ 3 + 3 * μ) = 0 := by
          rw [int_add_c (by fun_prop) (by fun_prop),
            int_sub_c (by fun_prop) (by fun_prop),
            intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
            int_mul_mu, int_mu_pow 5, int_mu_pow 3]
          norm_num
        have hI5 : ∫ μ in (-1 : ℝ)..1, (15 * μ ^ 5 - 14 * μ ^ 3 + 3 * μ) = 0 := by
          rw [int_add_c (by fun_prop) (by fun_prop),
            int_sub_c (by fun_prop) (by fun_prop),
            intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
            int_mul_mu, int_mu_pow 5, int_mu_pow 3]
          norm_num
        have hI6 : ∫ μ in (-1 : ℝ)..1, (105 * μ ^ 6 - 125 * μ ^ 4 + 39 * μ ^ 2 - 3) = 0 := by
          rw [int_sub_c (by fun_prop) (by fun_prop),
            int_add_c (by fun_prop) (by fun_prop),
            int_sub_c (by fun_prop) (by fun_prop),
            intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
            intervalIntegral.integral_const_mul, intervalIntegral.integral_const, smul_eq_mul,
            int_mu_pow 6, int_mu_pow 4, int_mu_pow 2]
          norm_num
        rw [hI1, hI2, hI3, hI4, hI5, hI6]; ring
      simp_rw [hinner]
      simp
    rw [hzero, mul_zero]
  · rw [ballAvg3D_radial_mu R hR 7 (fun μ => μ * (5 * μ ^ 2 - 3) * (35 * μ ^ 4 - 30 * μ ^ 2 + 3)) _
      (fun r _ μ hμ φ => by
        have hxy := sph_xy_sq r μ φ hμ
        unfold harmH3 serrinH4
        have h1 : 2 * (r * μ) ^ 2 - 3 * (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ) ^ 2 -
            3 * (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) ^ 2 = r ^ 2 * (5 * μ ^ 2 - 3) := by
          linarith
        rw [h1, hxy]; ring)]
    have hint : ∫ μ in (-1 : ℝ)..1, μ * (5 * μ ^ 2 - 3) * (35 * μ ^ 4 - 30 * μ ^ 2 + 3) = 0 := by
      have heq : (fun μ : ℝ => μ * (5 * μ ^ 2 - 3) * (35 * μ ^ 4 - 30 * μ ^ 2 + 3)) =
          fun μ => 175 * μ ^ 7 - 255 * μ ^ 5 + 105 * μ ^ 3 - 9 * μ := by funext μ; ring
      rw [heq]
      rw [int_sub_c (by fun_prop) (by fun_prop),
        int_add_c (by fun_prop) (by fun_prop),
        int_sub_c (by fun_prop) (by fun_prop), int_mul_mu]
      simp_rw [intervalIntegral.integral_const_mul]
      rw [int_mu_pow 7, int_mu_pow 5, int_mu_pow 3]
      norm_num
    rw [hint, mul_zero]

private lemma thm91_part_b :
    -- (b1) Exact general non-axisymmetric orthogonal expansion on B_R
    ((∀ (R c₀ c₃ c₄ : ℝ) (g : Vec3) (H : Mat3),
        0 < R → Hᵀ = H → H.trace = 0 →
        ballAvg3D R (fun x y z =>
          (quadHarmPoly c₀ g H x y z + c₃ * harmH3 x y z + c₄ * serrinH4 x y z) ^ 2) =
        c₀ ^ 2 + (R ^ 2 / 5) * vecSqNorm g + (R ^ 4 / 70) * hsNormSq H +
          (4 / 21 : ℝ) * c₃ ^ 2 * R ^ 6 + (64 / 33 : ℝ) * c₄ ^ 2 * R ^ 8) ∧
      -- (b2) General chart-local L²-to-gradient (5) and L²-to-Hessian (70) ceilings
      (∀ (R c₀ : ℝ) (g : Vec3) (H : Mat3) (r_ge3 : ℝ → ℝ → ℝ → ℝ),
        0 < R → Hᵀ = H → H.trace = 0 →
        Continuous (fun p : ℝ × ℝ × ℝ => r_ge3 p.1 p.2.1 p.2.2) →
        ballAvg3D R r_ge3 = 0 →
        ballAvg3D R (fun x y z => vecDot g ![x, y, z] * r_ge3 x y z) = 0 →
        ballAvg3D R (fun x y z => (1 / 2 : ℝ) * quadForm ![x, y, z] H * r_ge3 x y z) = 0 →
        let h : ℝ → ℝ → ℝ → ℝ := fun x y z => quadHarmPoly c₀ g H x y z + r_ge3 x y z
        vecSqNorm g ≤ (5 / R ^ 2) * ballAvg3D R (fun x y z => (h x y z - c₀) ^ 2) ∧
        hsNormSq H ≤
          (70 / R ^ 4) * ballAvg3D R (fun x y z => (h x y z - c₀ - vecDot g ![x, y, z]) ^ 2) ∧
        (70 / R ^ 4) * ballAvg3D R (fun x y z => (h x y z - c₀ - vecDot g ![x, y, z]) ^ 2) ≤
          (70 / R ^ 4) * ballAvg3D R (fun x y z => (h x y z - c₀) ^ 2) ∧
        (70 / R ^ 4) * ballAvg3D R (fun x y z => (h x y z - c₀) ^ 2) ≤
          (70 / R ^ 4) * ballAvg3D R (fun x y z => (h x y z) ^ 2) ∧
        (hsNormSq H =
            (70 / R ^ 4) * ballAvg3D R (fun x y z => (h x y z - c₀ - vecDot g ![x, y, z]) ^ 2) ↔
          ballAvg3D R (fun x y z => (r_ge3 x y z) ^ 2) = 0)) ∧
      -- (b3) Necessity of harmonicity (Δh = 0) counter-witness: f(x,y,z) = x² + y² + z² (175 > 70)
      (let f : ℝ → ℝ → ℝ → ℝ := fun x y z => x ^ 2 + y ^ 2 + z ^ 2
       (∀ x y z : ℝ,
         HasGrad3D f (2 * x) (2 * y) (2 * z) x y z ∧
         HasGrad3D (fun x' _ _ => 2 * x') 2 0 0 x y z ∧
         HasGrad3D (fun _ y' _ => 2 * y') 0 2 0 x y z ∧
         HasGrad3D (fun _ _ z' => 2 * z') 0 0 2 x y z) ∧
       ((2 : ℝ) • (1 : Mat3)).trace = 6 ∧
       ((2 : ℝ) • (1 : Mat3)).trace ≠ 0 ∧
       hsNormSq ((2 : ℝ) • (1 : Mat3)) = 12 ∧
       (∀ R : ℝ, 0 < R →
         ballAvg3D R f = (3 / 5 : ℝ) * R ^ 2 ∧
         ballAvg3D R (fun x y z => (f x y z - (3 / 5 : ℝ) * R ^ 2) ^ 2) = (12 / 175 : ℝ) * R ^ 4 ∧
         (175 / R ^ 4) * ballAvg3D R (fun x y z => (f x y z - (3 / 5 : ℝ) * R ^ 2) ^ 2) =
           hsNormSq ((2 : ℝ) • (1 : Mat3)) ∧
         (70 / R ^ 4) * ballAvg3D R (fun x y z => (f x y z - (3 / 5 : ℝ) * R ^ 2) ^ 2) <
           hsNormSq ((2 : ℝ) • (1 : Mat3))))) := by
  refine ⟨?_, ?_, ?_⟩
  · -- (b1) Orthogonal expansion
    intro R c₀ c₃ c₄ g H hR hSym hTr
    have hq_cont : Continuous (fun p : ℝ × ℝ × ℝ => quadHarmPoly c₀ g H p.1 p.2.1 p.2.2) :=
      cont_quadHarmPoly c₀ g H
    have hr_cont : Continuous (fun p : ℝ × ℝ × ℝ =>
        c₃ * harmH3 p.1 p.2.1 p.2.2 + c₄ * serrinH4 p.1 p.2.1 p.2.2) := by
      unfold harmH3 serrinH4; fun_prop
    have h3_cont : Continuous (fun p : ℝ × ℝ × ℝ => harmH3 p.1 p.2.1 p.2.2) := by
      unfold harmH3; fun_prop
    have h4_cont : Continuous (fun p : ℝ × ℝ × ℝ => serrinH4 p.1 p.2.1 p.2.2) := by
      unfold serrinH4; fun_prop
    have hexp : (fun x y z => (quadHarmPoly c₀ g H x y z + c₃ * harmH3 x y z + c₄ * serrinH4 x y z) ^ 2) =
        fun x y z => (quadHarmPoly c₀ g H x y z) ^ 2 +
          (2 * (quadHarmPoly c₀ g H x y z * (c₃ * harmH3 x y z + c₄ * serrinH4 x y z)) +
            (c₃ ^ 2 * (harmH3 x y z) ^ 2 +
              (2 * (c₃ * c₄) * (harmH3 x y z * serrinH4 x y z) +
                c₄ ^ 2 * (serrinH4 x y z) ^ 2))) := by
      funext x y z; ring
    rw [hexp,
      ballAvg3D_add R _ _ (hq_cont.pow 2)
        ((continuous_const.mul (hq_cont.mul hr_cont)).add
          ((continuous_const.mul (h3_cont.pow 2)).add
            ((continuous_const.mul (h3_cont.mul h4_cont)).add
              (continuous_const.mul (h4_cont.pow 2))))),
      ballAvg3D_add R _ _ (continuous_const.mul (hq_cont.mul hr_cont))
        ((continuous_const.mul (h3_cont.pow 2)).add
          ((continuous_const.mul (h3_cont.mul h4_cont)).add
            (continuous_const.mul (h4_cont.pow 2)))),
      ballAvg3D_add R _ _ (continuous_const.mul (h3_cont.pow 2))
        ((continuous_const.mul (h3_cont.mul h4_cont)).add
          (continuous_const.mul (h4_cont.pow 2))),
      ballAvg3D_add R _ _ (continuous_const.mul (h3_cont.mul h4_cont))
        (continuous_const.mul (h4_cont.pow 2)),
      ballAvg3D_const_mul, ballAvg3D_const_mul, ballAvg3D_const_mul, ballAvg3D_const_mul]
    have hq := (ballAvg3D_quadHarmPoly_sq R c₀ g H hR hSym hTr).1
    obtain ⟨ho1, ho2⟩ := ballAvg3D_orthog_h3_h4 R c₀ c₃ c₄ g H hR hSym hTr
    have ha := thm91_part_a2_avg R hR
    rw [hq, ho1, ho2, ha.2.2.2.1, ha.2.2.2.2.2.2.1]
    ring
  · -- (b2) Abstract orthogonal remainder ceilings (constants 5 and 70)
    intro R c₀ g H r_ge3 hR hSym hTr hr_cont hor0 horg horH
    dsimp only
    have hRne : R ≠ 0 := ne_of_gt hR
    have hR2 : 0 < R ^ 2 := pow_pos hR 2
    have hR4 : 0 < R ^ 4 := pow_pos hR 4
    have hq_cont := cont_quadHarmPoly c₀ g H
    have hq1_cont : Continuous (fun p : ℝ × ℝ × ℝ =>
        vecDot g ![p.1, p.2.1, p.2.2] + (1 / 2 : ℝ) * quadForm ![p.1, p.2.1, p.2.2] H) := by
      have := cont_quadHarmPoly 0 g H
      simpa [quadHarmPoly] using this
    have hq2_cont : Continuous (fun p : ℝ × ℝ × ℝ =>
        (1 / 2 : ℝ) * quadForm ![p.1, p.2.1, p.2.2] H) := by
      have := cont_quadHarmPoly 0 0 H
      simpa [quadHarmPoly, vecDot] using this
    have hor_q1 : ballAvg3D R (fun x y z =>
        (vecDot g ![x, y, z] + (1 / 2 : ℝ) * quadForm ![x, y, z] H) * r_ge3 x y z) = 0 := by
      have heq : (fun x y z =>
          (vecDot g ![x, y, z] + (1 / 2 : ℝ) * quadForm ![x, y, z] H) * r_ge3 x y z) =
          fun x y z => vecDot g ![x, y, z] * r_ge3 x y z +
            (1 / 2 : ℝ) * quadForm ![x, y, z] H * r_ge3 x y z := by funext x y z; ring
      have hg_cont : Continuous (fun p : ℝ × ℝ × ℝ => vecDot g ![p.1, p.2.1, p.2.2]) := by
        have := cont_quadHarmPoly 0 g 0
        simpa [quadHarmPoly, quadForm] using this
      rw [heq, ballAvg3D_add R _ _ (hg_cont.mul hr_cont) (hq2_cont.mul hr_cont), horg, horH, add_zero]
    have hor_q0 : ballAvg3D R (fun x y z => quadHarmPoly c₀ g H x y z * r_ge3 x y z) = 0 := by
      have heq : (fun x y z => quadHarmPoly c₀ g H x y z * r_ge3 x y z) =
          fun x y z => c₀ * r_ge3 x y z +
            (vecDot g ![x, y, z] + (1 / 2 : ℝ) * quadForm ![x, y, z] H) * r_ge3 x y z := by
        funext x y z; simp only [quadHarmPoly]; ring
      rw [heq, ballAvg3D_add R _ _ (continuous_const.mul hr_cont) (hq1_cont.mul hr_cont),
        ballAvg3D_const_mul, hor0, hor_q1]
      ring
    obtain ⟨hQ0, hQ1, hQ2⟩ := ballAvg3D_quadHarmPoly_sq R c₀ g H hR hSym hTr
    have hr_nn : 0 ≤ ballAvg3D R (fun x y z => (r_ge3 x y z) ^ 2) :=
      ballAvg3D_nonneg hR _ (fun _ _ _ => sq_nonneg _)
    have hE2 : ballAvg3D R (fun x y z =>
          (quadHarmPoly c₀ g H x y z + r_ge3 x y z - c₀ - vecDot g ![x, y, z]) ^ 2) =
        (R ^ 4 / 70) * hsNormSq H + ballAvg3D R (fun x y z => (r_ge3 x y z) ^ 2) := by
      have heq : (fun x y z =>
          (quadHarmPoly c₀ g H x y z + r_ge3 x y z - c₀ - vecDot g ![x, y, z]) ^ 2) =
          fun x y z => ((1 / 2 : ℝ) * quadForm ![x, y, z] H) ^ 2 +
            (2 * ((1 / 2 : ℝ) * quadForm ![x, y, z] H * r_ge3 x y z) + (r_ge3 x y z) ^ 2) := by
        funext x y z; simp only [quadHarmPoly]; ring
      rw [heq,
        ballAvg3D_add R _ _ (hq2_cont.pow 2)
          ((continuous_const.mul (hq2_cont.mul hr_cont)).add (hr_cont.pow 2)),
        ballAvg3D_add R _ _ (continuous_const.mul (hq2_cont.mul hr_cont)) (hr_cont.pow 2),
        ballAvg3D_const_mul, hQ2, horH]
      ring
    have hE1 : ballAvg3D R (fun x y z => (quadHarmPoly c₀ g H x y z + r_ge3 x y z - c₀) ^ 2) =
        (R ^ 2 / 5) * vecSqNorm g + (R ^ 4 / 70) * hsNormSq H +
          ballAvg3D R (fun x y z => (r_ge3 x y z) ^ 2) := by
      have heq : (fun x y z => (quadHarmPoly c₀ g H x y z + r_ge3 x y z - c₀) ^ 2) =
          fun x y z => (vecDot g ![x, y, z] + (1 / 2 : ℝ) * quadForm ![x, y, z] H) ^ 2 +
            (2 * ((vecDot g ![x, y, z] + (1 / 2 : ℝ) * quadForm ![x, y, z] H) * r_ge3 x y z) +
              (r_ge3 x y z) ^ 2) := by
        funext x y z; simp only [quadHarmPoly]; ring
      rw [heq,
        ballAvg3D_add R _ _ (hq1_cont.pow 2)
          ((continuous_const.mul (hq1_cont.mul hr_cont)).add (hr_cont.pow 2)),
        ballAvg3D_add R _ _ (continuous_const.mul (hq1_cont.mul hr_cont)) (hr_cont.pow 2),
        ballAvg3D_const_mul, hQ1, hor_q1]
      ring
    have hE0 : ballAvg3D R (fun x y z => (quadHarmPoly c₀ g H x y z + r_ge3 x y z) ^ 2) =
        c₀ ^ 2 + (R ^ 2 / 5) * vecSqNorm g + (R ^ 4 / 70) * hsNormSq H +
          ballAvg3D R (fun x y z => (r_ge3 x y z) ^ 2) := by
      have heq : (fun x y z => (quadHarmPoly c₀ g H x y z + r_ge3 x y z) ^ 2) =
          fun x y z => (quadHarmPoly c₀ g H x y z) ^ 2 +
            (2 * (quadHarmPoly c₀ g H x y z * r_ge3 x y z) + (r_ge3 x y z) ^ 2) := by
        funext x y z; ring
      rw [heq,
        ballAvg3D_add R _ _ (hq_cont.pow 2)
          ((continuous_const.mul (hq_cont.mul hr_cont)).add (hr_cont.pow 2)),
        ballAvg3D_add R _ _ (continuous_const.mul (hq_cont.mul hr_cont)) (hr_cont.pow 2),
        ballAvg3D_const_mul, hQ0, hor_q0]
      ring
    rw [hE2, hE1, hE0]
    have hHnn : 0 ≤ hsNormSq H := hsNormSq_nonneg H
    have hgnn : 0 ≤ vecSqNorm g := vecSqNorm_nonneg g
    have h70pos : 0 < 70 / R ^ 4 := by positivity
    refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · have h1 : (5 / R ^ 2) * ((R ^ 2 / 5) * vecSqNorm g) = vecSqNorm g := by
        field_simp [hRne]
      have h2 : (R ^ 2 / 5) * vecSqNorm g ≤
          (R ^ 2 / 5) * vecSqNorm g + (R ^ 4 / 70) * hsNormSq H +
            ballAvg3D R (fun x y z => (r_ge3 x y z) ^ 2) := by nlinarith
      calc vecSqNorm g = (5 / R ^ 2) * ((R ^ 2 / 5) * vecSqNorm g) := h1.symm
        _ ≤ _ := mul_le_mul_of_nonneg_left h2 (by positivity)
    · have h1 : (70 / R ^ 4) * ((R ^ 4 / 70) * hsNormSq H) = hsNormSq H := by
        field_simp [hRne]
      calc hsNormSq H = (70 / R ^ 4) * ((R ^ 4 / 70) * hsNormSq H) := h1.symm
        _ ≤ _ := mul_le_mul_of_nonneg_left (by linarith) (le_of_lt h70pos)
    · exact mul_le_mul_of_nonneg_left (by nlinarith) (le_of_lt h70pos)
    · exact mul_le_mul_of_nonneg_left (by nlinarith [sq_nonneg c₀]) (le_of_lt h70pos)
    · have hexp70 : (70 / R ^ 4) * ((R ^ 4 / 70) * hsNormSq H +
          ballAvg3D R (fun x y z => (r_ge3 x y z) ^ 2)) =
          hsNormSq H + (70 / R ^ 4) * ballAvg3D R (fun x y z => (r_ge3 x y z) ^ 2) := by
        field_simp [hRne]
      rw [hexp70]
      constructor
      · intro heq
        have hmul0 : (70 / R ^ 4) * ballAvg3D R (fun x y z => (r_ge3 x y z) ^ 2) = 0 := by linarith
        exact (mul_eq_zero.mp hmul0).resolve_left (ne_of_gt h70pos)
      · intro h0; rw [h0]; ring
  · -- (b3) Non-harmonic counter-witness f(x,y,z) = x² + y² + z² (175 > 70)
    dsimp only
    have htr : ((2 : ℝ) • (1 : Mat3)).trace = 6 := by
      rw [trace_expand3]; simp; norm_num
    have hhs : hsNormSq ((2 : ℝ) • (1 : Mat3)) = 12 := by
      rw [hsNormSq_expand3]; simp; norm_num
    refine ⟨fun x y z => ⟨⟨?_, ?_, ?_⟩,
      ⟨?_, hasDerivAt_const y _, hasDerivAt_const z _⟩,
      ⟨hasDerivAt_const x _, ?_, hasDerivAt_const z _⟩,
      ⟨hasDerivAt_const x _, hasDerivAt_const y _, ?_⟩⟩,
      htr, by rw [htr]; norm_num, hhs, ?_⟩
    · have h := (((hasDerivAt_id x).pow 2).add (hasDerivAt_const x (y ^ 2))).add
        (hasDerivAt_const x (z ^ 2))
      refine h.congr_deriv ?_; simp only [id_eq]; norm_num
    · have h := ((hasDerivAt_const y (x ^ 2)).add ((hasDerivAt_id y).pow 2)).add
        (hasDerivAt_const y (z ^ 2))
      refine h.congr_deriv ?_; simp only [id_eq]; norm_num
    · have h := (hasDerivAt_const z (x ^ 2 + y ^ 2)).add ((hasDerivAt_id z).pow 2)
      refine h.congr_deriv ?_; simp only [id_eq]; norm_num
    · simpa using (hasDerivAt_id x).const_mul (2 : ℝ)
    · simpa using (hasDerivAt_id y).const_mul (2 : ℝ)
    · simpa using (hasDerivAt_id z).const_mul (2 : ℝ)
    · intro R hR
      have hRne : R ≠ 0 := ne_of_gt hR
      have hf_avg : ballAvg3D R (fun x y z => x ^ 2 + y ^ 2 + z ^ 2) = (3 / 5 : ℝ) * R ^ 2 := by
        rw [ballAvg3D_radial_mu R hR 2 (fun _ => (1 : ℝ)) _ (fun r _ μ hμ φ => by
          have hxy := sph_xy_sq r μ φ hμ; rw [hxy]; ring)]
        rw [intervalIntegral.integral_const, smul_eq_mul]; norm_num; ring
      have hf_var : ballAvg3D R (fun x y z => (x ^ 2 + y ^ 2 + z ^ 2 - (3 / 5 : ℝ) * R ^ 2) ^ 2) =
          (12 / 175 : ℝ) * R ^ 4 := by
        unfold ballAvg3D
        have hr_eq :
            (∫ r in (0 : ℝ)..R, ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
              r ^ 2 * ((r * Real.sqrt (1 - μ ^ 2) * Real.cos φ) ^ 2 +
                (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) ^ 2 + (r * μ) ^ 2 -
                (3 / 5 : ℝ) * R ^ 2) ^ 2) =
            ∫ r in (0 : ℝ)..R, (4 * Real.pi) *
              (r ^ 6 - (6 / 5 : ℝ) * R ^ 2 * r ^ 4 + (9 / 25 : ℝ) * R ^ 4 * r ^ 2) := by
          refine intervalIntegral.integral_congr fun r _ => ?_
          have hμ_eq :
              (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
                r ^ 2 * ((r * Real.sqrt (1 - μ ^ 2) * Real.cos φ) ^ 2 +
                  (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) ^ 2 + (r * μ) ^ 2 -
                  (3 / 5 : ℝ) * R ^ 2) ^ 2) =
              ∫ _μ in (-1 : ℝ)..1, (2 * Real.pi) * (r ^ 2 * (r ^ 2 - (3 / 5 : ℝ) * R ^ 2) ^ 2) := by
            refine intervalIntegral.integral_congr fun μ hμ => ?_
            have hφ_eq :
                (fun φ : ℝ => r ^ 2 * ((r * Real.sqrt (1 - μ ^ 2) * Real.cos φ) ^ 2 +
                  (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) ^ 2 + (r * μ) ^ 2 -
                  (3 / 5 : ℝ) * R ^ 2) ^ 2) =
                fun _ => r ^ 2 * (r ^ 2 - (3 / 5 : ℝ) * R ^ 2) ^ 2 := by
              funext φ; have hxy := sph_xy_sq r μ φ hμ; rw [hxy]; ring
            rw [hφ_eq, intervalIntegral.integral_const, smul_eq_mul]; ring
          rw [hμ_eq, intervalIntegral.integral_const, smul_eq_mul]; ring
        rw [hr_eq, intervalIntegral.integral_const_mul,
          int_add_c (by fun_prop) (by fun_prop),
          int_sub_c (by fun_prop) (by fun_prop),
          intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
          int_pow_ab, int_pow_ab, int_pow_ab]
        have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
        field_simp [hRne, hpi]
        ring
      refine ⟨hf_avg, hf_var, ?_, ?_⟩
      · rw [hf_var, hhs]; field_simp [hRne]
      · rw [hf_var, hhs]
        have hval : (70 / R ^ 4) * ((12 / 175 : ℝ) * R ^ 4) = 24 / 5 := by
          field_simp [hRne]; norm_num
        linarith

private lemma thm91_part_c :
    -- (c1) Strain-evolution λ⁴ covariance & λ⁰ dimensionless tidal-to-strain invariants
    ((∀ (lam ν : ℝ) (S S_t lapS P_loc P_harm : Mat3) (ω : Vec3),
        0 < lam →
        strainEqResidual ν (lam ^ 2 • S) (lam ^ 4 • S_t) (lam ^ 4 • lapS)
            (lam ^ 4 • P_loc) (lam ^ 4 • P_harm) (lam ^ 2 • ω) =
          lam ^ 4 • strainEqResidual ν S S_t lapS P_loc P_harm ω) ∧
      (∀ (lam : ℝ) (S P_h : Mat3), 0 < lam →
        (hsNormSq S ≠ 0 →
          Real.sqrt (hsNormSq (lam ^ 4 • P_h)) / hsNormSq (lam ^ 2 • S) =
            Real.sqrt (hsNormSq P_h) / hsNormSq S) ∧
        (invS2 S ≠ 0 →
          hsNormSq (lam ^ 4 • P_h) / (invS2 (lam ^ 2 • S)) ^ 2 =
            hsNormSq P_h / (invS2 S) ^ 2))) ∧
    -- (c2) Direct reuse of Module 34 Thm 88(c): exact λ⁰ invariance of cknD
    (∀ (R lam : ℝ) (pHarm32 : ℝ → ℝ → ℝ → ℝ → ℝ),
      0 < R → 0 < lam →
      cknD (paraScale3D 3 lam pHarm32) (R / lam) = cknD pHarm32 R) ∧
    -- (c3) Exact λ⁴ / λ⁸ solid-ball Hessian ceiling parabolic covariance
    (∀ (R lam : ℝ) (p : ℝ → ℝ → ℝ → ℝ) (H : Mat3),
      0 < R → 0 < lam →
      let p_l : ℝ → ℝ → ℝ → ℝ := fun x y z => lam ^ 2 * p (lam * x) (lam * y) (lam * z)
      ballAvg3D (R / lam) (fun x y z => (p_l x y z) ^ 2) =
        lam ^ 4 * ballAvg3D R (fun x y z => (p x y z) ^ 2) ∧
      (70 / (R / lam) ^ 4) * ballAvg3D (R / lam) (fun x y z => (p_l x y z) ^ 2) =
        lam ^ 8 * ((70 / R ^ 4) * ballAvg3D R (fun x y z => (p x y z) ^ 2)) ∧
      hsNormSq (lam ^ 4 • H) = lam ^ 8 * hsNormSq H) := by
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩
  · intro lam ν S S_t lapS P_loc P_harm ω _hlam
    ext i j
    simp only [strainEqResidual, Matrix.add_apply, Matrix.sub_apply, Matrix.smul_apply,
      Matrix.mul_apply, outerProd, Matrix.of_apply, vecSqNorm, Pi.smul_apply, smul_eq_mul,
      Fin.sum_univ_three]
    ring
  · intro lam S P_h hlam
    have hlam_ne : lam ≠ 0 := ne_of_gt hlam
    have hlam4_nn : 0 ≤ lam ^ 4 := by positivity
    refine ⟨fun hS => ?_, fun hS2 => ?_⟩
    · rw [hsNormSq_smul3, hsNormSq_smul3, Real.sqrt_mul (sq_nonneg _), Real.sqrt_sq hlam4_nn]
      field_simp [hlam_ne, hS]
    · have hinv : invS2 (lam ^ 2 • S) = lam ^ 4 * invS2 S := by
        simp only [invS2, Matrix.smul_mul, Matrix.mul_smul, Matrix.trace_smul, smul_eq_mul]
        ring
      rw [hsNormSq_smul3, hinv]
      field_simp [hlam_ne, hS2]
  · intro R lam pHarm32 hR hlam
    exact (local_vs_global_energy_cocycle_reservoir_dilution_and_ckn_invariance.2.2.1
      R lam 0 (fun _ _ _ _ => 0) (fun _ _ _ _ => 0) (fun _ _ _ _ => 0) pHarm32 hR hlam).2.2.2.1
  · intro R lam p H hR hlam
    dsimp only
    have hlam_ne : lam ≠ 0 := ne_of_gt hlam
    have hRne : R ≠ 0 := ne_of_gt hR
    have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
    have hcov : ballAvg3D (R / lam) (fun x y z => (lam ^ 2 * p (lam * x) (lam * y) (lam * z)) ^ 2) =
        lam ^ 4 * ballAvg3D R (fun x y z => (p x y z) ^ 2) := by
      unfold ballAvg3D
      have h1 : ∀ r μ φ : ℝ,
          r ^ 2 * (lam ^ 2 * p (lam * (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ))
              (lam * (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ)) (lam * (r * μ))) ^ 2 =
          lam ^ 2 * ((lam * r) ^ 2 * p ((lam * r) * Real.sqrt (1 - μ ^ 2) * Real.cos φ)
              ((lam * r) * Real.sqrt (1 - μ ^ 2) * Real.sin φ) ((lam * r) * μ) ^ 2) := by
        intro r μ φ
        have ha : lam * (r * Real.sqrt (1 - μ ^ 2) * Real.cos φ) =
            (lam * r) * Real.sqrt (1 - μ ^ 2) * Real.cos φ := by ring
        have hb : lam * (r * Real.sqrt (1 - μ ^ 2) * Real.sin φ) =
            (lam * r) * Real.sqrt (1 - μ ^ 2) * Real.sin φ := by ring
        have hc : lam * (r * μ) = (lam * r) * μ := by ring
        rw [ha, hb, hc]; ring
      simp_rw [h1, intervalIntegral.integral_const_mul]
      rw [intervalIntegral.integral_comp_mul_left
        (f := fun u => u ^ 2 * ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          p (u * Real.sqrt (1 - μ ^ 2) * Real.cos φ)
            (u * Real.sqrt (1 - μ ^ 2) * Real.sin φ) (u * μ) ^ 2) hlam_ne,
        smul_eq_mul, mul_zero, mul_div_cancel₀ R hlam_ne]
      field_simp [hlam_ne, hRne, hpi]
    refine ⟨hcov, ?_, ?_⟩
    · rw [hcov]; field_simp [hlam_ne, hRne]
    · rw [hsNormSq_smul3]; ring

private lemma thm91_part_d :
    ∀ (a R θ : ℝ), 0 < R → 0 < θ → θ ≤ 1 →
      let h2a : ℝ → ℝ → ℝ → ℝ := fun x y z => (a / 2) * harmH2 x y z
      (∀ x y z : ℝ,
        h2a x y z = -a * serrinH2 x y z ∧
        HasGrad3D h2a (-a * x) (-a * y) (2 * a * z) x y z ∧
        HasGrad3D (fun x' _ _ => -a * x') (-a) 0 0 x y z ∧
        HasGrad3D (fun _ y' _ => -a * y') 0 (-a) 0 x y z ∧
        HasGrad3D (fun _ _ z' => 2 * a * z') 0 0 (2 * a) x y z ∧
        ((-a) + (-a) + 2 * a = 0)) ∧
      (axisymTidalMat a)ᵀ = axisymTidalMat a ∧
      (axisymTidalMat a).trace = 0 ∧
      hsNormSq (axisymTidalMat a) = 6 * a ^ 2 ∧
      ballAvg3D (θ * R) (fun _ _ _ => hsNormSq (axisymTidalMat a)) = 6 * a ^ 2 ∧
      ballAvg3D R (fun x y z => (h2a x y z) ^ 2) = (3 / 35 : ℝ) * a ^ 2 * R ^ 4 ∧
      (70 / R ^ 4) * ballAvg3D R (fun x y z => (h2a x y z) ^ 2) = hsNormSq (axisymTidalMat a) := by
  intro a R θ hR hθ _hθ1
  dsimp only
  have hRne : R ≠ 0 := ne_of_gt hR
  have hθR : 0 < θ * R := mul_pos hθ hR
  have hsym : (axisymTidalMat a)ᵀ = axisymTidalMat a := by
    simp [axisymTidalMat]
  have htr : (axisymTidalMat a).trace = 0 := by
    rw [trace_expand3]; simp [axisymTidalMat]; ring
  have hhs : hsNormSq (axisymTidalMat a) = 6 * a ^ 2 := by
    rw [hsNormSq_expand3]; simp [axisymTidalMat]; ring
  have hball_hess : ballAvg3D (θ * R) (fun _ _ _ => hsNormSq (axisymTidalMat a)) = 6 * a ^ 2 := by
    rw [hhs, ballAvg3D_const_val (θ * R) (6 * a ^ 2) hθR]
  have hball_sq : ballAvg3D R (fun x y z => ((a / 2) * harmH2 x y z) ^ 2) =
      (3 / 35 : ℝ) * a ^ 2 * R ^ 4 := by
    have heq : (fun x y z => ((a / 2) * harmH2 x y z) ^ 2) =
        fun x y z => (a ^ 2 / 4) * (harmH2 x y z) ^ 2 := by funext x y z; ring
    rw [heq, ballAvg3D_const_mul, (thm91_part_a2_avg R hR).1]
    ring
  refine ⟨fun x y z => ⟨?_, ⟨?_, ?_, ?_⟩,
    ⟨?_, hasDerivAt_const y _, hasDerivAt_const z _⟩,
    ⟨hasDerivAt_const x _, ?_, hasDerivAt_const z _⟩,
    ⟨hasDerivAt_const x _, hasDerivAt_const y _, ?_⟩, by ring⟩,
    hsym, htr, hhs, hball_hess, hball_sq, ?_⟩
  · unfold harmH2 serrinH2; ring
  · have h := (harmH2_derivs x y z).1.1.const_mul (a / 2)
    refine h.congr_deriv ?_; ring
  · have h := (harmH2_derivs x y z).1.2.1.const_mul (a / 2)
    refine h.congr_deriv ?_; ring
  · have h := (harmH2_derivs x y z).1.2.2.const_mul (a / 2)
    refine h.congr_deriv ?_; ring
  · simpa using (hasDerivAt_id x).const_mul (-a)
  · simpa using (hasDerivAt_id y).const_mul (-a)
  · simpa using (hasDerivAt_id z).const_mul (2 * a)
  · rw [hball_sq, hhs]; field_simp [hRne]; ring

/-- **Theorem 91 (`solid_harmonic_hessian_screening_and_concentric_ball_bounds`):**
Chart-local solid-harmonic multipole screening and exact solid-ball Hessian bounds on
concentric balls `B_{θ R} ⊂ B_R` (zero `p(∞) = 0`, zero global `E₀`, zero eigenframes):
- **(a)** Universal radial homogeneity scaling `ballAvg3D (θ R) g = θ^(2m) ballAvg3D R g`
  separating `ℓ = 2` zero-screening (`1`) from `ℓ ≥ 3` geometric screening (`θ^(2(ℓ-2))`),
  with `HasDerivAt` and exact `ballAvg3D` certification for `harmH2`, `harmH3`, and `serrinH4`;
- **(b)** Exact non-axisymmetric orthogonal expansion on `B_R`, sharp chart-local `L²`-to-gradient
  (`5`) and `L²`-to-Hessian (`70`) ceilings with arbitrary orthogonal continuous remainder
  `r_{≥ 3}`, and exact non-harmonic counter-witness `x² + y² + z²` (`175 > 70`);
- **(c)** Exact parabolic scaling criticality (`λ⁴` strain residual, `λ⁰` dimensionless ratios,
  `λ⁰` `cknD` invariance via Thm 88(c), and `λ⁸` Hessian ceiling covariance);
- **(d)** Explicit `ℓ = 2` sharpness & non-screening attainment witness `h_{2,a}`. -/
theorem solid_harmonic_hessian_screening_and_concentric_ball_bounds :
    -- Part 91(a): Universal radial scaling, ℓ=2 vs ℓ≥3 screening, & explicit multipoles
    (((∀ (m : ℕ) (R θ : ℝ) (g : ℝ → ℝ → ℝ → ℝ),
        0 < R → 0 < θ → θ ≤ 1 →
        (∀ r : ℝ, 0 ≤ r → ∀ x y z : ℝ, g (r * x) (r * y) (r * z) = r ^ (2 * m) * g x y z) →
        ballAvg3D (θ * R) g = θ ^ (2 * m) * ballAvg3D R g) ∧
      (∀ (l : ℕ) (θ : ℝ), 2 ≤ l → 0 < θ → θ ≤ 1 →
        (l = 2 → θ ^ (2 * (l - 2)) = 1) ∧
        (θ < 1 → 3 ≤ l → θ ^ (2 * (l - 2)) ≤ θ ^ 2 ∧ θ ^ 2 < 1)) ∧
      ((1 / 2 : ℝ) ^ (2 * (2 - 2)) = 1 ∧
       (1 / 2 : ℝ) ^ (2 * (3 - 2)) = 1 / 4 ∧
       (1 / 2 : ℝ) ^ (2 * (4 - 2)) = 1 / 16)) ∧
      (∀ x y z : ℝ,
        (HasGrad3D harmH2 (-2 * x) (-2 * y) (4 * z) x y z ∧
         HasGrad3D (fun x' _ _ => -2 * x') (-2) 0 0 x y z ∧
         HasGrad3D (fun _ y' _ => -2 * y') 0 (-2) 0 x y z ∧
         HasGrad3D (fun _ _ z' => 4 * z') 0 0 4 x y z ∧
         ((-2 : ℝ) + (-2) + 4 = 0) ∧
         ((-2 : ℝ) ^ 2 + (-2) ^ 2 + 4 ^ 2 = 24)) ∧
        (HasGrad3D harmH3 (-6 * x * z) (-6 * y * z) (6 * z ^ 2 - 3 * x ^ 2 - 3 * y ^ 2) x y z ∧
         HasGrad3D (fun x' _ z' => -6 * x' * z') (-6 * z) 0 (-6 * x) x y z ∧
         HasGrad3D (fun _ y' z' => -6 * y' * z') 0 (-6 * z) (-6 * y) x y z ∧
         HasGrad3D (fun x' y' z' => 6 * z' ^ 2 - 3 * x' ^ 2 - 3 * y' ^ 2)
           (-6 * x) (-6 * y) (12 * z) x y z ∧
         ((-6 * z) + (-6 * z) + (12 * z) = 0) ∧
         ((-6 * z) ^ 2 + (-6 * z) ^ 2 + (12 * z) ^ 2 + 2 * (-6 * x) ^ 2 + 2 * (-6 * y) ^ 2 =
           72 * (x ^ 2 + y ^ 2 + 3 * z ^ 2))) ∧
        (let hxx : ℝ := 12 * (3 * x ^ 2 + y ^ 2 - 4 * z ^ 2)
         let hyy : ℝ := 12 * (x ^ 2 + 3 * y ^ 2 - 4 * z ^ 2)
         let hzz : ℝ := 48 * (2 * z ^ 2 - x ^ 2 - y ^ 2)
         HasGrad3D serrinH4 (serrinH4GradX x y z) (serrinH4GradY x y z) (serrinH4GradZ x y z) x y z ∧
         HasGrad3D serrinH4GradX hxx (24 * x * y) (-96 * x * z) x y z ∧
         HasGrad3D serrinH4GradY (24 * x * y) hyy (-96 * y * z) x y z ∧
         HasGrad3D serrinH4GradZ (-96 * x * z) (-96 * y * z) hzz x y z ∧
         (hxx + hyy + hzz = 0) ∧
         (hxx ^ 2 + hyy ^ 2 + hzz ^ 2 +
           2 * (24 * x * y) ^ 2 + 2 * (-96 * x * z) ^ 2 + 2 * (-96 * y * z) ^ 2 =
           serrinH4HessSq x y z))) ∧
      (∀ R : ℝ, 0 < R →
        ballAvg3D R (fun x y z => (harmH2 x y z) ^ 2) = (12 / 35 : ℝ) * R ^ 4 ∧
        ballAvg3D R harmH2GradSq = (24 / 5 : ℝ) * R ^ 2 ∧
        ballAvg3D R (fun _ _ _ => (24 : ℝ)) = 24 ∧
        ballAvg3D R (fun x y z => (harmH3 x y z) ^ 2) = (4 / 21 : ℝ) * R ^ 6 ∧
        ballAvg3D R harmH3GradSq = (36 / 7 : ℝ) * R ^ 4 ∧
        ballAvg3D R harmH3HessSq = 72 * R ^ 2 ∧
        ballAvg3D R (fun x y z => (serrinH4 x y z) ^ 2) = (64 / 33 : ℝ) * R ^ 8 ∧
        ballAvg3D R serrinH4GradSq = (256 / 3 : ℝ) * R ^ 6 ∧
        ballAvg3D R serrinH4HessSq = 2304 * R ^ 4 ∧
        ballAvg3D ((1 / 2 : ℝ) * R) (fun _ _ _ => (24 : ℝ)) /
          ballAvg3D R (fun _ _ _ => (24 : ℝ)) = 1 ∧
        ballAvg3D ((1 / 2 : ℝ) * R) harmH3HessSq / ballAvg3D R harmH3HessSq = 1 / 4 ∧
        ballAvg3D ((1 / 2 : ℝ) * R) serrinH4HessSq / ballAvg3D R serrinH4HessSq = 1 / 16)) ∧
    -- Part 91(b): Orthogonal solid-ball expansion, sharp 5 & 70 ceilings, & non-harmonic witness
    ((∀ (R c₀ c₃ c₄ : ℝ) (g : Vec3) (H : Mat3),
        0 < R → Hᵀ = H → H.trace = 0 →
        ballAvg3D R (fun x y z =>
          (quadHarmPoly c₀ g H x y z + c₃ * harmH3 x y z + c₄ * serrinH4 x y z) ^ 2) =
        c₀ ^ 2 + (R ^ 2 / 5) * vecSqNorm g + (R ^ 4 / 70) * hsNormSq H +
          (4 / 21 : ℝ) * c₃ ^ 2 * R ^ 6 + (64 / 33 : ℝ) * c₄ ^ 2 * R ^ 8) ∧
      (∀ (R c₀ : ℝ) (g : Vec3) (H : Mat3) (r_ge3 : ℝ → ℝ → ℝ → ℝ),
        0 < R → Hᵀ = H → H.trace = 0 →
        Continuous (fun p : ℝ × ℝ × ℝ => r_ge3 p.1 p.2.1 p.2.2) →
        ballAvg3D R r_ge3 = 0 →
        ballAvg3D R (fun x y z => vecDot g ![x, y, z] * r_ge3 x y z) = 0 →
        ballAvg3D R (fun x y z => (1 / 2 : ℝ) * quadForm ![x, y, z] H * r_ge3 x y z) = 0 →
        let h : ℝ → ℝ → ℝ → ℝ := fun x y z => quadHarmPoly c₀ g H x y z + r_ge3 x y z
        let v0 := ballAvg3D R (fun x y z => (h x y z) ^ 2)
        let v1 := ballAvg3D R (fun x y z => (h x y z - c₀) ^ 2)
        let v2 := ballAvg3D R (fun x y z => (h x y z - c₀ - vecDot g ![x, y, z]) ^ 2)
        vecSqNorm g ≤ (5 / R ^ 2) * v1 ∧
        hsNormSq H ≤ (70 / R ^ 4) * v2 ∧
        (70 / R ^ 4) * v2 ≤ (70 / R ^ 4) * v1 ∧
        (70 / R ^ 4) * v1 ≤ (70 / R ^ 4) * v0 ∧
        (hsNormSq H = (70 / R ^ 4) * v2 ↔
          ballAvg3D R (fun x y z => (r_ge3 x y z) ^ 2) = 0)) ∧
      (let f : ℝ → ℝ → ℝ → ℝ := fun x y z => x ^ 2 + y ^ 2 + z ^ 2
       let Hf : Mat3 := (2 : ℝ) • (1 : Mat3)
       (∀ x y z : ℝ,
         HasGrad3D f (2 * x) (2 * y) (2 * z) x y z ∧
         HasGrad3D (fun x' _ _ => 2 * x') 2 0 0 x y z ∧
         HasGrad3D (fun _ y' _ => 2 * y') 0 2 0 x y z ∧
         HasGrad3D (fun _ _ z' => 2 * z') 0 0 2 x y z) ∧
       Hf.trace = 6 ∧
       Hf.trace ≠ 0 ∧
       hsNormSq Hf = 12 ∧
       (∀ R : ℝ, 0 < R →
         let vf := ballAvg3D R (fun x y z => (f x y z - (3 / 5 : ℝ) * R ^ 2) ^ 2)
         ballAvg3D R f = (3 / 5 : ℝ) * R ^ 2 ∧
         vf = (12 / 175 : ℝ) * R ^ 4 ∧
         (175 / R ^ 4) * vf = hsNormSq Hf ∧
         (70 / R ^ 4) * vf < hsNormSq Hf))) ∧
    -- Part 91(c): Parabolic scaling criticality of Π_harm°
    (((∀ (lam ν : ℝ) (S S_t lapS P_loc P_harm : Mat3) (ω : Vec3),
        0 < lam →
        strainEqResidual ν (lam ^ 2 • S) (lam ^ 4 • S_t) (lam ^ 4 • lapS)
            (lam ^ 4 • P_loc) (lam ^ 4 • P_harm) (lam ^ 2 • ω) =
          lam ^ 4 • strainEqResidual ν S S_t lapS P_loc P_harm ω) ∧
      (∀ (lam : ℝ) (S P_h : Mat3), 0 < lam →
        (hsNormSq S ≠ 0 →
          Real.sqrt (hsNormSq (lam ^ 4 • P_h)) / hsNormSq (lam ^ 2 • S) =
            Real.sqrt (hsNormSq P_h) / hsNormSq S) ∧
        (invS2 S ≠ 0 →
          hsNormSq (lam ^ 4 • P_h) / (invS2 (lam ^ 2 • S)) ^ 2 =
            hsNormSq P_h / (invS2 S) ^ 2))) ∧
      (∀ (R lam : ℝ) (pHarm32 : ℝ → ℝ → ℝ → ℝ → ℝ),
        0 < R → 0 < lam →
        cknD (paraScale3D 3 lam pHarm32) (R / lam) = cknD pHarm32 R) ∧
      (∀ (R lam : ℝ) (p : ℝ → ℝ → ℝ → ℝ) (H : Mat3),
        0 < R → 0 < lam →
        let p_l : ℝ → ℝ → ℝ → ℝ := fun x y z => lam ^ 2 * p (lam * x) (lam * y) (lam * z)
        ballAvg3D (R / lam) (fun x y z => (p_l x y z) ^ 2) =
          lam ^ 4 * ballAvg3D R (fun x y z => (p x y z) ^ 2) ∧
        (70 / (R / lam) ^ 4) * ballAvg3D (R / lam) (fun x y z => (p_l x y z) ^ 2) =
          lam ^ 8 * ((70 / R ^ 4) * ballAvg3D R (fun x y z => (p x y z) ^ 2)) ∧
        hsNormSq (lam ^ 4 • H) = lam ^ 8 * hsNormSq H)) ∧
    -- Part 91(d): Explicit ℓ = 2 sharpness & non-screening attainment witness
    (∀ (a R θ : ℝ), 0 < R → 0 < θ → θ ≤ 1 →
      let h2a : ℝ → ℝ → ℝ → ℝ := fun x y z => (a / 2) * harmH2 x y z
      let Hm : Mat3 := axisymTidalMat a
      (∀ x y z : ℝ,
        h2a x y z = -a * serrinH2 x y z ∧
        HasGrad3D h2a (-a * x) (-a * y) (2 * a * z) x y z ∧
        HasGrad3D (fun x' _ _ => -a * x') (-a) 0 0 x y z ∧
        HasGrad3D (fun _ y' _ => -a * y') 0 (-a) 0 x y z ∧
        HasGrad3D (fun _ _ z' => 2 * a * z') 0 0 (2 * a) x y z ∧
        ((-a) + (-a) + 2 * a = 0)) ∧
      Hmᵀ = Hm ∧
      Hm.trace = 0 ∧
      hsNormSq Hm = 6 * a ^ 2 ∧
      ballAvg3D (θ * R) (fun _ _ _ => hsNormSq Hm) = 6 * a ^ 2 ∧
      ballAvg3D R (fun x y z => (h2a x y z) ^ 2) = (3 / 35 : ℝ) * a ^ 2 * R ^ 4 ∧
      (70 / R ^ 4) * ballAvg3D R (fun x y z => (h2a x y z) ^ 2) = hsNormSq Hm) :=
  ⟨⟨thm91_part_a1, fun x y z => ⟨harmH2_derivs x y z, harmH3_derivs x y z, serrinH4_derivs x y z⟩,
    thm91_part_a2_avg⟩, thm91_part_b, thm91_part_c, thm91_part_d⟩

-- ============================================================================
-- Section 2: Theorem 92 — Dyadic Annulus Tidal Screening & Neighbor-Shell Dominance
-- ============================================================================

private def stdBasis3 (k : Fin 3) : Vec3 := fun m => if m = k then (1 : ℝ) else 0

private lemma vecSqNorm_add_smul (y u : Vec3) (τ : ℝ) :
    vecSqNorm (y + τ • u) = vecSqNorm y + 2 * vecDot y u * τ + vecSqNorm u * τ ^ 2 := by
  simp only [vecSqNorm, vecDot, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Fin.sum_univ_three]
  ring

private lemma vecDot_add_smul_right (y u : Vec3) (τ : ℝ) :
    vecDot (y + τ • u) u = vecDot y u + vecSqNorm u * τ := by
  simp only [vecSqNorm, vecDot, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Fin.sum_univ_three]
  ring

private lemma vecSqNorm_add_smul_basis (y : Vec3) (k : Fin 3) (s : ℝ) :
    vecSqNorm (y + s • stdBasis3 k) = vecSqNorm y + 2 * y k * s + s ^ 2 := by
  rw [vecSqNorm_add_smul]
  have hd : vecDot y (stdBasis3 k) = y k := by
    fin_cases k <;> simp [vecDot, stdBasis3]
  have hn : vecSqNorm (stdBasis3 k) = 1 := by
    fin_cases k <;> simp [vecSqNorm, stdBasis3]
  rw [hd, hn]; ring

private lemma hsNormSq_rank2_sym (A B C D : ℝ) (y u : Vec3) :
    hsNormSq (Matrix.of fun i j : Fin 3 =>
        A * y i * y j + B * (y i * u j + u i * y j) + C * u i * u j +
        D * (if i = j then (1 : ℝ) else 0)) =
      A ^ 2 * (vecSqNorm y) ^ 2 +
      2 * B ^ 2 * (vecSqNorm y * vecSqNorm u + (vecDot y u) ^ 2) +
      C ^ 2 * (vecSqNorm u) ^ 2 +
      3 * D ^ 2 +
      4 * A * B * vecSqNorm y * vecDot y u +
      2 * A * C * (vecDot y u) ^ 2 +
      2 * A * D * vecSqNorm y +
      4 * B * C * vecSqNorm u * vecDot y u +
      4 * B * D * vecDot y u +
      2 * C * D * vecSqNorm u := by
  rw [hsNormSq_expand3]
  simp only [Matrix.of_apply, vecSqNorm, vecDot, Fin.sum_univ_three, Fin.reduceEq, ↓reduceIte]
  ring

private lemma vecDot_sq_le_mul (y u : Vec3) :
    (vecDot y u) ^ 2 ≤ vecSqNorm y * vecSqNorm u := by
  simp only [vecSqNorm, vecDot, Fin.sum_univ_three]
  nlinarith [sq_nonneg (y 0 * u 1 - y 1 * u 0),
    sq_nonneg (y 0 * u 2 - y 2 * u 0), sq_nonneg (y 1 * u 2 - y 2 * u 1)]

private lemma thm92_part_a1 (y : Vec3) (hy : 0 < vecSqNorm y) (i j : Fin 3) :
    let r := Real.sqrt (vecSqNorm y)
    HasDerivAt (fun s : ℝ => (4 * Real.pi * Real.sqrt (vecSqNorm (y + s • stdBasis3 i)))⁻¹)
      (-y i / (4 * Real.pi * r ^ 3)) (0 : ℝ) ∧
    HasDerivAt
      (fun s : ℝ => -((y + s • stdBasis3 j) i) /
        (4 * Real.pi * (Real.sqrt (vecSqNorm (y + s • stdBasis3 j))) ^ 3))
      (newtonQuadKernel y i j) (0 : ℝ) := by
  dsimp only
  set r := Real.sqrt (vecSqNorm y)
  have hr_pos : 0 < r := Real.sqrt_pos.mpr hy
  have hr_ne : r ≠ 0 := ne_of_gt hr_pos
  have hr2 : r ^ 2 = vecSqNorm y := Real.sq_sqrt (le_of_lt hy)
  have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
  have hsqrt_d : ∀ k : Fin 3,
      HasDerivAt (fun s : ℝ => Real.sqrt (vecSqNorm (y + s • stdBasis3 k))) (y k / r) (0 : ℝ) := by
    intro k
    have hp : HasDerivAt (fun s : ℝ => vecSqNorm (y + s • stdBasis3 k)) (2 * y k) (0 : ℝ) := by
      have heq : (fun s : ℝ => vecSqNorm (y + s • stdBasis3 k)) =
          fun s : ℝ => vecSqNorm y + 2 * y k * s + s ^ 2 := by
        funext s; exact vecSqNorm_add_smul_basis y k s
      rw [heq]
      have h := ((hasDerivAt_const (0 : ℝ) (vecSqNorm y)).add
        ((hasDerivAt_id (0 : ℝ)).const_mul (2 * y k))).add ((hasDerivAt_id (0 : ℝ)).pow 2)
      refine h.congr_deriv ?_; simp only [id_eq]; norm_num
    have h0 : 0 < vecSqNorm (y + (0 : ℝ) • stdBasis3 k) := by simpa using hy
    have hs := hasDerivAt_comp_sqrt_m35 hp h0
    refine hs.congr_deriv ?_
    have heq0 : Real.sqrt (vecSqNorm (y + (0 : ℝ) • stdBasis3 k)) = r := by simp [r]
    rw [heq0]; field_simp [hr_ne]
  constructor
  · have hden : HasDerivAt (fun s : ℝ => 4 * Real.pi * Real.sqrt (vecSqNorm (y + s • stdBasis3 i)))
        (4 * Real.pi * (y i / r)) (0 : ℝ) := (hsqrt_d i).const_mul (4 * Real.pi)
    have hne : 4 * Real.pi * Real.sqrt (vecSqNorm (y + (0 : ℝ) • stdBasis3 i)) ≠ 0 := by
      simpa [r] using mul_ne_zero (mul_ne_zero (by norm_num : (4 : ℝ) ≠ 0) hpi) hr_ne
    have hinv := hden.inv hne
    refine hinv.congr_deriv ?_
    have heq0 : Real.sqrt (vecSqNorm (y + (0 : ℝ) • stdBasis3 i)) = r := by simp [r]
    rw [heq0]; field_simp [hpi, hr_ne]
  · have hnum : HasDerivAt (fun s : ℝ => -((y + s • stdBasis3 j) i))
        (-(if i = j then (1 : ℝ) else 0)) (0 : ℝ) := by
      have heq : (fun s : ℝ => -((y + s • stdBasis3 j) i)) =
          fun s : ℝ => -y i - (if i = j then (1 : ℝ) else 0) * s := by
        funext s; simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, stdBasis3]; ring
      rw [heq]
      have h := (hasDerivAt_const (0 : ℝ) (-y i)).sub
        ((hasDerivAt_id (0 : ℝ)).const_mul (if i = j then (1 : ℝ) else 0))
      refine h.congr_deriv ?_; simp
    have hden : HasDerivAt (fun s : ℝ => 4 * Real.pi * (Real.sqrt (vecSqNorm (y + s • stdBasis3 j))) ^ 3)
        (12 * Real.pi * r * y j) (0 : ℝ) := by
      have h3 := ((hsqrt_d j).pow 3).const_mul (4 * Real.pi)
      refine h3.congr_deriv ?_
      have heq0 : Real.sqrt (vecSqNorm (y + (0 : ℝ) • stdBasis3 j)) = r := by simp [r]
      rw [heq0]; norm_num; field_simp [hpi, hr_ne]; ring
    have hne : 4 * Real.pi * (Real.sqrt (vecSqNorm (y + (0 : ℝ) • stdBasis3 j))) ^ 3 ≠ 0 := by
      have heq0 : Real.sqrt (vecSqNorm (y + (0 : ℝ) • stdBasis3 j)) = r := by simp [r]
      rw [heq0]; positivity
    have hq := hnum.div hden hne
    refine hq.congr_deriv ?_
    have heq0 : Real.sqrt (vecSqNorm (y + (0 : ℝ) • stdBasis3 j)) = r := by simp [r]
    have hy0 : (y + (0 : ℝ) • stdBasis3 j) i = y i := by simp
    rw [heq0, hy0]
    unfold newtonQuadKernel
    simp only [Matrix.of_apply]
    change _ = (3 * y i * y j - vecSqNorm y * if i = j then (1 : ℝ) else 0) / (4 * Real.pi * r ^ 5)
    rw [← hr2]
    by_cases hij : i = j <;> simp [hij] <;> field_simp [hpi, hr_ne] <;> ring

private lemma thm92_part_a2 (y : Vec3) (hy : 0 < vecSqNorm y) :
    let r := Real.sqrt (vecSqNorm y)
    (newtonQuadKernel y)ᵀ = newtonQuadKernel y ∧
    (newtonQuadKernel y).trace = 0 ∧
    hsNormSq (newtonQuadKernel y) = 6 / (16 * Real.pi ^ 2 * r ^ 6) ∧
    Real.sqrt (hsNormSq (newtonQuadKernel y)) = Real.sqrt 6 / (4 * Real.pi * r ^ 3) ∧
    (∀ R : Mat3, Rᵀ * R = 1 → newtonQuadKernel (R *ᵥ y) = R * newtonQuadKernel y * Rᵀ) := by
  dsimp only
  set r := Real.sqrt (vecSqNorm y)
  have hr_pos : 0 < r := Real.sqrt_pos.mpr hy
  have hr_ne : r ≠ 0 := ne_of_gt hr_pos
  have hr2 : r ^ 2 = vecSqNorm y := Real.sq_sqrt (le_of_lt hy)
  have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
  have hsym : (newtonQuadKernel y)ᵀ = newtonQuadKernel y := by
    ext i j
    simp only [Matrix.transpose_apply, newtonQuadKernel, Matrix.of_apply]
    by_cases h : j = i
    · subst h; simp
    · have h' : i ≠ j := Ne.symm h
      simp [h, h']; ring
  have htr : (newtonQuadKernel y).trace = 0 := by
    rw [trace_expand3]
    simp only [newtonQuadKernel, Matrix.of_apply, vecSqNorm, Fin.sum_univ_three, ↓reduceIte]
    ring
  have hhs : hsNormSq (newtonQuadKernel y) = 6 / (16 * Real.pi ^ 2 * r ^ 6) := by
    have hK_eq : newtonQuadKernel y =
        (4 * Real.pi * r ^ 5)⁻¹ •
          Matrix.of (fun i j : Fin 3 =>
            3 * y i * y j + 0 * (y i * y j + y i * y j) + 0 * y i * y j +
            (-vecSqNorm y) * (if i = j then (1 : ℝ) else 0)) := by
      ext i j
      simp only [newtonQuadKernel, Matrix.of_apply, Matrix.smul_apply, smul_eq_mul, r]
      ring
    rw [hK_eq, hsNormSq_smul3, hsNormSq_rank2_sym, ← hr2]
    field_simp [hpi, hr_ne]
    ring
  have hsqrt : Real.sqrt (hsNormSq (newtonQuadKernel y)) = Real.sqrt 6 / (4 * Real.pi * r ^ 3) := by
    rw [hhs, Real.sqrt_div (by norm_num : (0 : ℝ) ≤ 6)]
    have hden : Real.sqrt (16 * Real.pi ^ 2 * r ^ 6) = 4 * Real.pi * r ^ 3 := by
      have hsq : 16 * Real.pi ^ 2 * r ^ 6 = (4 * Real.pi * r ^ 3) ^ 2 := by ring
      rw [hsq, Real.sqrt_sq (by positivity)]
    rw [hden]
  refine ⟨hsym, htr, hhs, hsqrt, ?_⟩
  intro R hR
  have hRRt : R * Rᵀ = 1 := mul_eq_one_comm.mp hR
  have hnorm : vecSqNorm (R *ᵥ y) = vecSqNorm y := by
    calc vecSqNorm (R *ᵥ y) = (R *ᵥ y) ⬝ᵥ (R *ᵥ y) := vecSqNorm_eq_dotProduct _
      _ = (Rᵀ *ᵥ (R *ᵥ y)) ⬝ᵥ y := by
          rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose]
      _ = ((Rᵀ * R) *ᵥ y) ⬝ᵥ y := by rw [Matrix.mulVec_mulVec]
      _ = y ⬝ᵥ y := by rw [hR, Matrix.one_mulVec]
      _ = vecSqNorm y := (vecSqNorm_eq_dotProduct _).symm
  ext i j
  simp only [newtonQuadKernel, hnorm, Matrix.of_apply, Matrix.mul_apply, Matrix.transpose_apply,
    Matrix.mulVec, dotProduct, Fin.sum_univ_three, Fin.reduceEq, ↓reduceIte]
  have hRRij : R i 0 * R j 0 + R i 1 * R j 1 + R i 2 * R j 2 = if i = j then (1 : ℝ) else 0 := by
    have h := congr_fun (congr_fun hRRt i) j
    simpa [Matrix.mul_apply, Matrix.transpose_apply, Matrix.one_apply, Fin.sum_univ_three] using h
  rw [← hRRij]
  ring

private lemma dipolar_derivs_at_zero (y u : Vec3) (hy : 0 < vecSqNorm y) (i j : Fin 3) :
    HasDerivAt (fun τ : ℝ => newtonQuadKernel (y + τ • u) i j) (dipolarFirstDeriv y u i j) (0 : ℝ) ∧
    HasDerivAt (fun τ : ℝ => dipolarFirstDeriv (y + τ • u) u i j) (dipolarVelKernel y u i j) (0 : ℝ) := by
  set r2 := vecSqNorm y
  set r := Real.sqrt r2
  set yu := vecDot y u
  set u2 := vecSqNorm u
  have hr_pos : 0 < r := Real.sqrt_pos.mpr hy
  have hr_ne : r ≠ 0 := ne_of_gt hr_pos
  have hr2 : r ^ 2 = r2 := Real.sq_sqrt (le_of_lt hy)
  have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
  have hg : HasDerivAt (fun τ : ℝ => vecSqNorm (y + τ • u)) (2 * yu) (0 : ℝ) := by
    have heq : (fun τ : ℝ => vecSqNorm (y + τ • u)) = fun τ : ℝ => r2 + 2 * yu * τ + u2 * τ ^ 2 := by
      funext τ; exact vecSqNorm_add_smul y u τ
    rw [heq]
    have h := ((hasDerivAt_const (0 : ℝ) r2).add ((hasDerivAt_id (0 : ℝ)).const_mul (2 * yu))).add
      (((hasDerivAt_id (0 : ℝ)).pow 2).const_mul u2)
    refine h.congr_deriv ?_; simp only [id_eq]; norm_num
  have hsqrt : HasDerivAt (fun τ : ℝ => Real.sqrt (vecSqNorm (y + τ • u))) (yu / r) (0 : ℝ) := by
    have h0 : 0 < vecSqNorm (y + (0 : ℝ) • u) := by simpa using hy
    have hs := hasDerivAt_comp_sqrt_m35 hg h0
    refine hs.congr_deriv ?_
    have heq0 : Real.sqrt (vecSqNorm (y + (0 : ℝ) • u)) = r := by simp [r, r2]
    rw [heq0]; field_simp [hr_ne]
  have hyi : ∀ k : Fin 3, HasDerivAt (fun τ : ℝ => (y + τ • u) k) (u k) (0 : ℝ) := by
    intro k
    have heq : (fun τ : ℝ => (y + τ • u) k) = fun τ : ℝ => y k + u k * τ := by
      funext τ; simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
    rw [heq]
    have h := (hasDerivAt_const (0 : ℝ) (y k)).add ((hasDerivAt_id (0 : ℝ)).const_mul (u k))
    refine h.congr_deriv ?_; simp
  have hyu : HasDerivAt (fun τ : ℝ => vecDot (y + τ • u) u) u2 (0 : ℝ) := by
    have heq : (fun τ : ℝ => vecDot (y + τ • u) u) = fun τ : ℝ => yu + u2 * τ := by
      funext τ; exact vecDot_add_smul_right y u τ
    rw [heq]
    have h := (hasDerivAt_const (0 : ℝ) yu).add ((hasDerivAt_id (0 : ℝ)).const_mul u2)
    refine h.congr_deriv ?_; simp
  constructor
  · -- First directional derivative: `(u · ∇) K(y)`
    have hnum : HasDerivAt
        (fun τ : ℝ => 3 * (y + τ • u) i * (y + τ • u) j -
          vecSqNorm (y + τ • u) * (if i = j then (1 : ℝ) else 0))
        (3 * (u i * y j + y i * u j) - 2 * yu * (if i = j then (1 : ℝ) else 0)) (0 : ℝ) := by
      have h1 := (((hyi i).const_mul 3).mul (hyi j)).sub
        (hg.mul_const (if i = j then (1 : ℝ) else 0))
      refine h1.congr_deriv ?_; simp; ring
    have hden : HasDerivAt (fun τ : ℝ => 4 * Real.pi * (Real.sqrt (vecSqNorm (y + τ • u))) ^ 5)
        (20 * Real.pi * r ^ 3 * yu) (0 : ℝ) := by
      have h5 := ((hsqrt.pow 5).const_mul (4 * Real.pi))
      refine h5.congr_deriv ?_
      have heq0 : Real.sqrt (vecSqNorm (y + (0 : ℝ) • u)) = r := by simp [r, r2]
      rw [heq0]; norm_num; field_simp [hpi, hr_ne]; ring
    have hne : 4 * Real.pi * (Real.sqrt (vecSqNorm (y + (0 : ℝ) • u))) ^ 5 ≠ 0 := by
      have heq0 : Real.sqrt (vecSqNorm (y + (0 : ℝ) • u)) = r := by simp [r, r2]
      rw [heq0]; positivity
    have hq := hnum.div hden hne
    refine hq.congr_deriv ?_
    have heq0 : Real.sqrt (vecSqNorm (y + (0 : ℝ) • u)) = r := by simp [r, r2]
    have hg0 : vecSqNorm (y + (0 : ℝ) • u) = r2 := by simp [r2]
    have hy0i : (y + (0 : ℝ) • u) i = y i := by simp
    have hy0j : (y + (0 : ℝ) • u) j = y j := by simp
    rw [heq0, hg0, hy0i, hy0j]
    unfold dipolarFirstDeriv
    simp only [Matrix.of_apply]
    change _ = (-15 * yu * y i * y j + 3 * r2 * (y i * u j + u i * y j) +
      3 * r2 * yu * (if i = j then (1 : ℝ) else 0)) / (4 * Real.pi * r ^ 7)
    rw [← hr2]
    by_cases hij : i = j <;> simp [hij] <;> field_simp [hpi, hr_ne] <;> ring
  · -- Second directional derivative: `(u · ∇)² K(y)`
    have hnum : HasDerivAt
        (fun τ : ℝ => -15 * vecDot (y + τ • u) u * (y + τ • u) i * (y + τ • u) j +
          3 * vecSqNorm (y + τ • u) * ((y + τ • u) i * u j + u i * (y + τ • u) j) +
          3 * vecSqNorm (y + τ • u) * vecDot (y + τ • u) u * (if i = j then (1 : ℝ) else 0))
        (-15 * u2 * y i * y j - 9 * yu * (y i * u j + u i * y j) + 6 * r2 * u i * u j +
          (6 * yu ^ 2 + 3 * r2 * u2) * (if i = j then (1 : ℝ) else 0)) (0 : ℝ) := by
      have ht1 := ((hyu.const_mul (-15 : ℝ)).mul (hyi i)).mul (hyi j)
      have ht2 := (hg.const_mul (3 : ℝ)).mul (((hyi i).mul_const (u j)).add ((hyi j).const_mul (u i)))
      have ht3 := ((hg.const_mul (3 : ℝ)).mul hyu).mul_const (if i = j then (1 : ℝ) else 0)
      refine ((ht1.add ht2).add ht3).congr_deriv ?_
      simp only [Pi.mul_apply, Pi.add_apply, zero_smul, add_zero]
      dsimp [r2, yu, u2]; ring
    have hden : HasDerivAt (fun τ : ℝ => 4 * Real.pi * (Real.sqrt (vecSqNorm (y + τ • u))) ^ 7)
        (28 * Real.pi * r ^ 5 * yu) (0 : ℝ) := by
      have h7 := (hsqrt.pow 7).const_mul (4 * Real.pi)
      refine h7.congr_deriv ?_
      have heq0 : Real.sqrt (vecSqNorm (y + (0 : ℝ) • u)) = r := by simp [r, r2]
      rw [heq0]; norm_num; field_simp [hpi, hr_ne]; ring
    have hne : 4 * Real.pi * (Real.sqrt (vecSqNorm (y + (0 : ℝ) • u))) ^ 7 ≠ 0 := by
      have heq0 : Real.sqrt (vecSqNorm (y + (0 : ℝ) • u)) = r := by simp [r, r2]
      rw [heq0]; positivity
    have hq := hnum.div hden hne
    refine hq.congr_deriv ?_
    have heq0 : Real.sqrt (vecSqNorm (y + (0 : ℝ) • u)) = r := by simp [r, r2]
    have hg0 : vecSqNorm (y + (0 : ℝ) • u) = r2 := by simp [r2]
    have hyu0 : vecDot (y + (0 : ℝ) • u) u = yu := by simp [yu]
    have hy0i : (y + (0 : ℝ) • u) i = y i := by simp
    have hy0j : (y + (0 : ℝ) • u) j = y j := by simp
    rw [heq0, hg0, hyu0, hy0i, hy0j]
    unfold dipolarVelKernel
    simp only [Matrix.of_apply]
    change _ = ((105 * yu ^ 2 - 15 * r2 * u2) * y i * y j -
      30 * r2 * yu * (y i * u j + u i * y j) + 6 * r2 ^ 2 * u i * u j +
      (3 * r2 ^ 2 * u2 - 15 * r2 * yu ^ 2) * (if i = j then (1 : ℝ) else 0)) /
      (4 * Real.pi * r ^ 9)
    rw [← hr2]
    by_cases hij : i = j <;> simp [hij] <;> field_simp [hpi, hr_ne] <;> ring

private lemma thm92_part_a3 :
    (∀ (y u : Vec3), 0 < vecSqNorm y →
      let r2 := vecSqNorm y
      let r := Real.sqrt r2
      let yu := vecDot y u
      let u2 := vecSqNorm u
      (∀ i j : Fin 3,
        HasDerivAt (fun τ : ℝ => newtonQuadKernel (y + τ • u) i j) (dipolarFirstDeriv y u i j) (0 : ℝ) ∧
        HasDerivAt (fun τ : ℝ => dipolarFirstDeriv (y + τ • u) u i j) (dipolarVelKernel y u i j) (0 : ℝ) ∧
        (∀ τ : ℝ, 0 < vecSqNorm (y + τ • u) →
          HasDerivAt (fun s : ℝ => newtonQuadKernel (y + s • u) i j)
            (dipolarFirstDeriv (y + τ • u) u i j) τ)) ∧
      (dipolarVelKernel y u)ᵀ = dipolarVelKernel y u ∧
      (dipolarVelKernel y u).trace = 0 ∧
      hsNormSq (dipolarVelKernel y u) =
        (810 * yu ^ 4 - 180 * r2 * u2 * yu ^ 2 + 234 * r2 ^ 2 * u2 ^ 2) /
          (16 * Real.pi ^ 2 * r ^ 14) ∧
      864 * u2 ^ 2 / (16 * Real.pi ^ 2 * r ^ 10) - hsNormSq (dipolarVelKernel y u) =
        90 * (r2 * u2 - yu ^ 2) * (7 * r2 * u2 + 9 * yu ^ 2) / (16 * Real.pi ^ 2 * r ^ 14) ∧
      hsNormSq (dipolarVelKernel y u) - 224 * u2 ^ 2 / (16 * Real.pi ^ 2 * r ^ 10) =
        10 * (9 * yu ^ 2 - r2 * u2) ^ 2 / (16 * Real.pi ^ 2 * r ^ 14) ∧
      Real.sqrt 14 / (Real.pi * r ^ 5) * u2 ≤ Real.sqrt (hsNormSq (dipolarVelKernel y u)) ∧
      Real.sqrt (hsNormSq (dipolarVelKernel y u)) ≤ 3 * Real.sqrt 6 / (Real.pi * r ^ 5) * u2) ∧
    (∀ (r U : ℝ), 0 < r →
      let y : Vec3 := ![0, 0, r]
      let u_up : Vec3 := ![0, 0, U]
      let u_lo : Vec3 := ![Real.sqrt 8 * U, 0, U]
      dipolarVelKernel y u_up = (3 * U ^ 2 / (Real.pi * r ^ 5)) • axisymTidalMat 1 ∧
      Real.sqrt (hsNormSq (dipolarVelKernel y u_up)) =
        3 * Real.sqrt 6 / (Real.pi * r ^ 5) * vecSqNorm u_up ∧
      Real.sqrt (hsNormSq (dipolarVelKernel y u_lo)) =
        Real.sqrt 14 / (Real.pi * r ^ 5) * vecSqNorm u_lo) := by
  constructor
  · intro y u hy
    dsimp only
    set r2 := vecSqNorm y
    set r := Real.sqrt r2
    set yu := vecDot y u
    set u2 := vecSqNorm u
    have hr_pos : 0 < r := Real.sqrt_pos.mpr hy
    have hr_ne : r ≠ 0 := ne_of_gt hr_pos
    have hr2 : r ^ 2 = r2 := Real.sq_sqrt (le_of_lt hy)
    have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
    have hderivs : ∀ i j : Fin 3,
        HasDerivAt (fun τ : ℝ => newtonQuadKernel (y + τ • u) i j) (dipolarFirstDeriv y u i j) (0 : ℝ) ∧
        HasDerivAt (fun τ : ℝ => dipolarFirstDeriv (y + τ • u) u i j) (dipolarVelKernel y u i j) (0 : ℝ) ∧
        (∀ τ : ℝ, 0 < vecSqNorm (y + τ • u) →
          HasDerivAt (fun s : ℝ => newtonQuadKernel (y + s • u) i j)
            (dipolarFirstDeriv (y + τ • u) u i j) τ) := by
      intro i j
      obtain ⟨hd1, hd2⟩ := dipolar_derivs_at_zero y u hy i j
      refine ⟨hd1, hd2, fun τ hτ => ?_⟩
      have hshift := (dipolar_derivs_at_zero (y + τ • u) u hτ i j).1
      have hsub : HasDerivAt (fun s : ℝ => s - τ) 1 τ := (hasDerivAt_id' τ).sub_const τ
      have hshift' : HasDerivAt (fun τ₁ : ℝ => newtonQuadKernel ((y + τ • u) + τ₁ • u) i j)
          (dipolarFirstDeriv (y + τ • u) u i j) (τ - τ) := by
        simpa [sub_self] using hshift
      have hcomp := HasDerivAt.comp (h := fun s : ℝ => s - τ) τ hshift' hsub
      have heq : (fun s : ℝ => newtonQuadKernel ((y + τ • u) + (s - τ) • u) i j) =
          fun s : ℝ => newtonQuadKernel (y + s • u) i j := by
        funext s; congr 1; ext k; simp; ring
      simpa [Function.comp_def, heq] using hcomp
    have hsym : (dipolarVelKernel y u)ᵀ = dipolarVelKernel y u := by
      ext i j
      simp only [Matrix.transpose_apply, dipolarVelKernel, Matrix.of_apply]
      by_cases h : j = i
      · subst h; simp
      · have h' : i ≠ j := Ne.symm h
        simp [h, h']; ring
    have htr : (dipolarVelKernel y u).trace = 0 := by
      rw [trace_expand3]
      simp only [dipolarVelKernel, Matrix.of_apply, vecSqNorm, vecDot, Fin.sum_univ_three, ↓reduceIte]
      ring
    have hhs : hsNormSq (dipolarVelKernel y u) =
        (810 * yu ^ 4 - 180 * r2 * u2 * yu ^ 2 + 234 * r2 ^ 2 * u2 ^ 2) /
          (16 * Real.pi ^ 2 * r ^ 14) := by
      have hH_eq : dipolarVelKernel y u =
          (4 * Real.pi * r ^ 9)⁻¹ •
            Matrix.of (fun i j : Fin 3 =>
              (105 * yu ^ 2 - 15 * r2 * u2) * y i * y j +
              (-30 * r2 * yu) * (y i * u j + u i * y j) +
              (6 * r2 ^ 2) * u i * u j +
              (3 * r2 ^ 2 * u2 - 15 * r2 * yu ^ 2) * (if i = j then (1 : ℝ) else 0)) := by
        ext i j
        simp only [dipolarVelKernel, Matrix.of_apply, Matrix.smul_apply, smul_eq_mul, r, r2, yu, u2]
        ring
      rw [hH_eq, hsNormSq_smul3, hsNormSq_rank2_sym]
      change (4 * Real.pi * r ^ 9)⁻¹ ^ 2 * _ = _
      have hr4 : r ^ 4 = r2 ^ 2 := by rw [show r ^ 4 = (r ^ 2) ^ 2 by ring, hr2]
      field_simp [hpi, hr_ne]
      rw [hr4]; ring
    have hgap_hi : 864 * u2 ^ 2 / (16 * Real.pi ^ 2 * r ^ 10) - hsNormSq (dipolarVelKernel y u) =
        90 * (r2 * u2 - yu ^ 2) * (7 * r2 * u2 + 9 * yu ^ 2) / (16 * Real.pi ^ 2 * r ^ 14) := by
      rw [hhs]
      have hr4 : r ^ 4 = r2 ^ 2 := by rw [show r ^ 4 = (r ^ 2) ^ 2 by ring, hr2]
      field_simp [hpi, hr_ne]
      rw [hr4]; ring
    have hgap_lo : hsNormSq (dipolarVelKernel y u) - 224 * u2 ^ 2 / (16 * Real.pi ^ 2 * r ^ 10) =
        10 * (9 * yu ^ 2 - r2 * u2) ^ 2 / (16 * Real.pi ^ 2 * r ^ 14) := by
      rw [hhs]
      have hr4 : r ^ 4 = r2 ^ 2 := by rw [show r ^ 4 = (r ^ 2) ^ 2 by ring, hr2]
      field_simp [hpi, hr_ne]
      rw [hr4]; ring
    have hcs : yu ^ 2 ≤ r2 * u2 := vecDot_sq_le_mul y u
    have hu2_nn : 0 ≤ u2 := vecSqNorm_nonneg u
    have hle_hi : hsNormSq (dipolarVelKernel y u) ≤ 864 * u2 ^ 2 / (16 * Real.pi ^ 2 * r ^ 10) := by
      have hnn : 0 ≤ 90 * (r2 * u2 - yu ^ 2) * (7 * r2 * u2 + 9 * yu ^ 2) /
          (16 * Real.pi ^ 2 * r ^ 14) := by
        have h1 : 0 ≤ r2 * u2 - yu ^ 2 := sub_nonneg.mpr hcs
        have h2 : 0 ≤ 7 * r2 * u2 + 9 * yu ^ 2 := by nlinarith [le_of_lt hy, hu2_nn, sq_nonneg yu]
        positivity
      linarith
    have hge_lo : 224 * u2 ^ 2 / (16 * Real.pi ^ 2 * r ^ 10) ≤ hsNormSq (dipolarVelKernel y u) := by
      have hnn : 0 ≤ 10 * (9 * yu ^ 2 - r2 * u2) ^ 2 / (16 * Real.pi ^ 2 * r ^ 14) := by positivity
      linarith
    have hlo_sq : (Real.sqrt 14 / (Real.pi * r ^ 5) * u2) ^ 2 =
        224 * u2 ^ 2 / (16 * Real.pi ^ 2 * r ^ 10) := by
      have h14 : Real.sqrt 14 ^ 2 = 14 := Real.sq_sqrt (by norm_num)
      field_simp [hpi, hr_ne]
      rw [h14]; ring
    have hhi_sq : (3 * Real.sqrt 6 / (Real.pi * r ^ 5) * u2) ^ 2 =
        864 * u2 ^ 2 / (16 * Real.pi ^ 2 * r ^ 10) := by
      have h6 : Real.sqrt 6 ^ 2 = 6 := Real.sq_sqrt (by norm_num)
      field_simp [hpi, hr_ne]
      rw [h6]; ring
    have hlo : Real.sqrt 14 / (Real.pi * r ^ 5) * u2 ≤ Real.sqrt (hsNormSq (dipolarVelKernel y u)) := by
      rw [← Real.sqrt_sq (by positivity : 0 ≤ Real.sqrt 14 / (Real.pi * r ^ 5) * u2), hlo_sq]
      exact Real.sqrt_le_sqrt hge_lo
    have hhi : Real.sqrt (hsNormSq (dipolarVelKernel y u)) ≤ 3 * Real.sqrt 6 / (Real.pi * r ^ 5) * u2 := by
      rw [← Real.sqrt_sq (by positivity : 0 ≤ 3 * Real.sqrt 6 / (Real.pi * r ^ 5) * u2), hhi_sq]
      exact Real.sqrt_le_sqrt hle_hi
    exact ⟨hderivs, hsym, htr, hhs, hgap_hi, hgap_lo, hlo, hhi⟩
  · -- Explicit upper & lower attainment witnesses
    intro r U hr
    dsimp only
    have hr_ne : r ≠ 0 := ne_of_gt hr
    have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
    have hy_norm : vecSqNorm (![0, 0, r] : Vec3) = r ^ 2 := by
      simp [vecSqNorm, Fin.sum_univ_three]
    have hsqrt_r2 : Real.sqrt (r ^ 2) = r := Real.sqrt_sq (le_of_lt hr)
    have hu_up_norm : vecSqNorm (![0, 0, U] : Vec3) = U ^ 2 := by
      simp [vecSqNorm, Fin.sum_univ_three]
    have hu_lo_norm : vecSqNorm (![Real.sqrt 8 * U, 0, U] : Vec3) = 9 * U ^ 2 := by
      simp only [vecSqNorm, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, Fin.isValue]
      rw [mul_pow, Real.sq_sqrt (by norm_num)]; ring
    have hmat_up : dipolarVelKernel ![0, 0, r] ![0, 0, U] =
        (3 * U ^ 2 / (Real.pi * r ^ 5)) • axisymTidalMat 1 := by
      ext i j
      simp only [dipolarVelKernel, axisymTidalMat, Matrix.of_apply, Matrix.smul_apply,
        Matrix.diagonal_apply, smul_eq_mul, hy_norm, hsqrt_r2, hu_up_norm]
      have hdot : vecDot (![0, 0, r] : Vec3) ![0, 0, U] = r * U := by
        simp [vecDot, Fin.sum_univ_three]
      rw [hdot]
      fin_cases i <;> fin_cases j <;> simp <;> field_simp [hpi, hr_ne] <;> ring
    have hhs_up : Real.sqrt (hsNormSq (dipolarVelKernel ![0, 0, r] ![0, 0, U])) =
        3 * Real.sqrt 6 / (Real.pi * r ^ 5) * vecSqNorm (![0, 0, U] : Vec3) := by
      rw [hmat_up, hsNormSq_smul3, (thm91_part_d 1 r 1 hr zero_lt_one le_rfl).2.2.2.1,
        hu_up_norm, Real.sqrt_mul (sq_nonneg _), Real.sqrt_sq (by positivity)]
      simp only [one_pow, mul_one]; ring
    have hhs_lo : Real.sqrt (hsNormSq (dipolarVelKernel ![0, 0, r] ![Real.sqrt 8 * U, 0, U])) =
        Real.sqrt 14 / (Real.pi * r ^ 5) * vecSqNorm (![Real.sqrt 8 * U, 0, U] : Vec3) := by
      have hypos : 0 < vecSqNorm (![0, 0, r] : Vec3) := by rw [hy_norm]; positivity
      have hdot : vecDot (![0, 0, r] : Vec3) ![Real.sqrt 8 * U, 0, U] = r * U := by
        simp [vecDot, Fin.sum_univ_three]
      have hhs_eq : hsNormSq (dipolarVelKernel ![0, 0, r] ![Real.sqrt 8 * U, 0, U]) =
          (Real.sqrt 14 / (Real.pi * r ^ 5) * (9 * U ^ 2)) ^ 2 := by
        rw [thm92_part_a3_hs ![0, 0, r] ![Real.sqrt 8 * U, 0, U] hypos,
          hdot, hy_norm, hu_lo_norm, hsqrt_r2]
        have h14 : Real.sqrt 14 ^ 2 = 14 := Real.sq_sqrt (by norm_num)
        field_simp [hpi, hr_ne]
        rw [h14]; ring
      rw [hu_lo_norm, hhs_eq, Real.sqrt_sq (by positivity)]
    exact ⟨hmat_up, hhs_up, hhs_lo⟩
where
  thm92_part_a3_hs (y u : Vec3) (hy : 0 < vecSqNorm y) :
      hsNormSq (dipolarVelKernel y u) =
        (810 * (vecDot y u) ^ 4 - 180 * vecSqNorm y * vecSqNorm u * (vecDot y u) ^ 2 +
          234 * (vecSqNorm y) ^ 2 * (vecSqNorm u) ^ 2) /
          (16 * Real.pi ^ 2 * (Real.sqrt (vecSqNorm y)) ^ 14) := by
    set r2 := vecSqNorm y
    set r := Real.sqrt r2
    set yu := vecDot y u
    set u2 := vecSqNorm u
    have hr_ne : r ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hy)
    have hr2 : r ^ 2 = r2 := Real.sq_sqrt (le_of_lt hy)
    have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
    have hH_eq : dipolarVelKernel y u =
        (4 * Real.pi * r ^ 9)⁻¹ •
          Matrix.of (fun i j : Fin 3 =>
            (105 * yu ^ 2 - 15 * r2 * u2) * y i * y j +
            (-30 * r2 * yu) * (y i * u j + u i * y j) +
            (6 * r2 ^ 2) * u i * u j +
            (3 * r2 ^ 2 * u2 - 15 * r2 * yu ^ 2) * (if i = j then (1 : ℝ) else 0)) := by
      ext i j
      simp only [dipolarVelKernel, Matrix.of_apply, Matrix.smul_apply, smul_eq_mul, r, r2, yu, u2]
      ring
    rw [hH_eq, hsNormSq_smul3, hsNormSq_rank2_sym]
    change (4 * Real.pi * r ^ 9)⁻¹ ^ 2 * _ = _
    have hr4 : r ^ 4 = r2 ^ 2 := by rw [show r ^ 4 = (r ^ 2) ^ 2 by ring, hr2]
    field_simp [hpi, hr_ne]
    rw [hr4]; ring

private lemma thm92_part_b :
    -- (b1) Pointwise |2 Q| ≤ ‖A‖_F² control
    (∀ A : Mat3, A.trace = 0 → |2 * invQ A| ≤ hsNormSq A) ∧
    -- (b2) Exact finite geometric sums & neighbor-shell A₀ dominance fractions
    (∀ K : ℕ, 1 ≤ K →
      let S4 := ∑ k ∈ Finset.range K, (1 / 4 : ℝ) ^ k
      let S8 := ∑ k ∈ Finset.range K, (1 / 8 : ℝ) ^ k
      let S16 := ∑ k ∈ Finset.range K, (1 / 16 : ℝ) ^ k
      S4 = (4 / 3 : ℝ) * (1 - (1 / 4 : ℝ) ^ K) ∧ S4 < 4 / 3 ∧ 3 / 4 < 1 / S4 ∧
      S8 = (8 / 7 : ℝ) * (1 - (1 / 8 : ℝ) ^ K) ∧ S8 < 8 / 7 ∧ 7 / 8 < 1 / S8 ∧
      S16 = (16 / 15 : ℝ) * (1 - (1 / 16 : ℝ) ^ K) ∧ S16 < 16 / 15 ∧ 15 / 16 < 1 / S16) ∧
    -- (b3) Exact dyadic tower screening bounds across all 4 shell norms
    (∀ (r : ℝ) (K : ℕ) (Pi_ann : ℕ → Mat3), 0 < r → 1 ≤ K →
      let Rk : ℕ → ℝ := fun k => (2 : ℝ) ^ k * r
      Real.sqrt (hsNormSq (∑ k ∈ Finset.range K, Pi_ann k)) ≤
        ∑ k ∈ Finset.range K, Real.sqrt (hsNormSq (Pi_ann k)) ∧
      (∀ M_Q : ℝ, 0 < M_Q →
        (∀ k < K, Real.sqrt (hsNormSq (Pi_ann k)) ≤
          (Real.sqrt 6 / (4 * Real.pi * (Rk k) ^ 3)) * (Rk k * M_Q)) →
        (∀ k < K, Real.sqrt (hsNormSq (Pi_ann k)) ≤
          (Real.sqrt 6 / (4 * Real.pi)) * (M_Q / r ^ 2) * (1 / 4 : ℝ) ^ k) ∧
        Real.sqrt (hsNormSq (∑ k ∈ Finset.range K, Pi_ann k)) ≤
          (Real.sqrt 6 / (3 * Real.pi)) * (M_Q / r ^ 2) * (1 - (1 / 4 : ℝ) ^ K) ∧
        Real.sqrt (hsNormSq (∑ k ∈ Finset.range K, Pi_ann k)) <
          (Real.sqrt 6 / (3 * Real.pi)) * (M_Q / r ^ 2)) ∧
      (∀ E_Q : ℝ, 0 < E_Q →
        (∀ k < K, Real.sqrt (hsNormSq (Pi_ann k)) ≤
          (Real.sqrt 6 / (4 * Real.pi * (Rk k) ^ 3)) * E_Q) →
        (∀ k < K, Real.sqrt (hsNormSq (Pi_ann k)) ≤
          (Real.sqrt 6 / (4 * Real.pi)) * (E_Q / r ^ 3) * (1 / 8 : ℝ) ^ k) ∧
        Real.sqrt (hsNormSq (∑ k ∈ Finset.range K, Pi_ann k)) ≤
          (2 * Real.sqrt 6 / (7 * Real.pi)) * (E_Q / r ^ 3) * (1 - (1 / 8 : ℝ) ^ K) ∧
        Real.sqrt (hsNormSq (∑ k ∈ Finset.range K, Pi_ann k)) <
          (2 * Real.sqrt 6 / (7 * Real.pi)) * (E_Q / r ^ 3)) ∧
      (∀ A₀ : ℝ, 0 < A₀ →
        (∀ k < K, Real.sqrt (hsNormSq (Pi_ann k)) ≤
          (3 * Real.sqrt 6 / (Real.pi * (Rk k) ^ 5)) * (Rk k * A₀)) →
        (∀ k < K, Real.sqrt (hsNormSq (Pi_ann k)) ≤
          (3 * Real.sqrt 6 / Real.pi) * (A₀ / r ^ 4) * (1 / 16 : ℝ) ^ k) ∧
        Real.sqrt (hsNormSq (∑ k ∈ Finset.range K, Pi_ann k)) ≤
          dipolarTowerConst * (A₀ / r ^ 4) * (1 - (1 / 16 : ℝ) ^ K) ∧
        Real.sqrt (hsNormSq (∑ k ∈ Finset.range K, Pi_ann k)) <
          dipolarTowerConst * (A₀ / r ^ 4)) ∧
      (∀ N_Q : ℝ, 0 < N_Q →
        (∀ k < K, Real.sqrt (hsNormSq (Pi_ann k)) ≤
          (Real.sqrt 6 / (4 * Real.pi * (Rk k) ^ 3)) * (N_Q / Rk k)) →
        (∀ k < K, Real.sqrt (hsNormSq (Pi_ann k)) ≤
          (Real.sqrt 6 / (4 * Real.pi)) * (N_Q / r ^ 4) * (1 / 16 : ℝ) ^ k) ∧
        Real.sqrt (hsNormSq (∑ k ∈ Finset.range K, Pi_ann k)) ≤
          (4 * Real.sqrt 6 / (15 * Real.pi)) * (N_Q / r ^ 4) * (1 - (1 / 16 : ℝ) ^ K) ∧
        Real.sqrt (hsNormSq (∑ k ∈ Finset.range K, Pi_ann k)) <
          (4 * Real.sqrt 6 / (15 * Real.pi)) * (N_Q / r ^ 4))) := by
  have hgeom : ∀ (q : ℝ) (K : ℕ), 0 < q → q < 1 → 1 ≤ K →
      (∑ k ∈ Finset.range K, q ^ k) = (1 - q ^ K) / (1 - q) ∧
      (∑ k ∈ Finset.range K, q ^ k) < 1 / (1 - q) ∧
      1 - q < 1 / (∑ k ∈ Finset.range K, q ^ k) := by
    intro q K hq0 hq1 hK
    have hqne : q ≠ 1 := ne_of_lt hq1
    have hsum : ∑ k ∈ Finset.range K, q ^ k = (1 - q ^ K) / (1 - q) := by
      rw [geom_sum_eq hqne]
      have h1 : q - 1 ≠ 0 := sub_ne_zero.mpr hqne
      have h2 : 1 - q ≠ 0 := sub_ne_zero.mpr hqne.symm
      field_simp [h1, h2]; ring
    have hpow_pos : 0 < q ^ K := pow_pos hq0 K
    have h1q_pos : 0 < 1 - q := sub_pos.mpr hq1
    have hS_lt : ∑ k ∈ Finset.range K, q ^ k < 1 / (1 - q) := by
      rw [hsum]
      exact div_lt_div_of_pos_right (by linarith) h1q_pos
    have hS_pos : 0 < ∑ k ∈ Finset.range K, q ^ k := by
      have hpow_lt1 : q ^ K < 1 := pow_lt_one₀ (le_of_lt hq0) hq1 (by omega)
      rw [hsum]; exact div_pos (by linarith) h1q_pos
    have hfrac : 1 - q < 1 / (∑ k ∈ Finset.range K, q ^ k) := by
      rw [lt_div_iff₀ hS_pos]
      have hmul : (1 - q) * (∑ k ∈ Finset.range K, q ^ k) < (1 - q) * (1 / (1 - q)) :=
        mul_lt_mul_of_pos_left hS_lt h1q_pos
      have h1 : (1 - q) * (1 / (1 - q)) = 1 := by field_simp [ne_of_gt h1q_pos]
      linarith
    exact ⟨hsum, hS_lt, hfrac⟩
  refine ⟨?_, ?_, ?_⟩
  · -- (b1) |2 invQ A| ≤ hsNormSq A
    intro A _hTr
    rw [invQ, hsNormSq_expand3, abs_le]
    simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three]
    constructor <;> nlinarith [
      sq_nonneg (A 0 1 + A 1 0), sq_nonneg (A 0 1 - A 1 0),
      sq_nonneg (A 0 2 + A 2 0), sq_nonneg (A 0 2 - A 2 0),
      sq_nonneg (A 1 2 + A 2 1), sq_nonneg (A 1 2 - A 2 1),
      sq_nonneg (A 0 0), sq_nonneg (A 1 1), sq_nonneg (A 2 2)]
  · -- (b2) Geometric sums
    intro K hK
    dsimp only
    obtain ⟨h4s, h4lt, h4f⟩ := hgeom (1 / 4) K (by norm_num) (by norm_num) hK
    obtain ⟨h8s, h8lt, h8f⟩ := hgeom (1 / 8) K (by norm_num) (by norm_num) hK
    obtain ⟨h16s, h16lt, h16f⟩ := hgeom (1 / 16) K (by norm_num) (by norm_num) hK
    refine ⟨by rw [h4s]; ring, by linarith, by linarith,
      by rw [h8s]; ring, by linarith, by linarith,
      by rw [h16s]; ring, by linarith, by linarith⟩
  · -- (b3) Dyadic tower bounds
    intro r K Pi_ann hr hK
    dsimp only
    have hr_ne : r ≠ 0 := ne_of_gt hr
    have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
    have htri := sqrt_hsNormSq_sum_range_le K Pi_ann
    obtain ⟨h4s, _, _⟩ := hgeom (1 / 4) K (by norm_num) (by norm_num) hK
    obtain ⟨h8s, _, _⟩ := hgeom (1 / 8) K (by norm_num) (by norm_num) hK
    obtain ⟨h16s, _, _⟩ := hgeom (1 / 16) K (by norm_num) (by norm_num) hK
    refine ⟨htri, ?_, ?_, ?_, ?_⟩
    · -- M_Q (4^{-k})
      intro M_Q hM hbd
      have hshell : ∀ k < K, Real.sqrt (hsNormSq (Pi_ann k)) ≤
          (Real.sqrt 6 / (4 * Real.pi)) * (M_Q / r ^ 2) * (1 / 4 : ℝ) ^ k := by
        intro k hk
        have h1 := hbd k hk
        have heq : (Real.sqrt 6 / (4 * Real.pi * ((2 : ℝ) ^ k * r) ^ 3)) * (((2 : ℝ) ^ k * r) * M_Q) =
            (Real.sqrt 6 / (4 * Real.pi)) * (M_Q / r ^ 2) * (1 / 4 : ℝ) ^ k := by
          have h2k : (2 : ℝ) ^ k ≠ 0 := by positivity
          have h4k : (1 / 4 : ℝ) ^ k = ((2 : ℝ) ^ k)⁻¹ ^ 2 := by
            calc (1 / 4 : ℝ) ^ k = ((2 : ℝ)⁻¹ ^ 2) ^ k := by norm_num
              _ = ((2 : ℝ)⁻¹ ^ k) ^ 2 := by rw [← pow_mul, mul_comm, pow_mul]
              _ = ((2 : ℝ) ^ k)⁻¹ ^ 2 := by rw [inv_pow]
          rw [h4k]; field_simp [hpi, hr_ne, h2k]
        linarith
      have hsum_le : Real.sqrt (hsNormSq (∑ k ∈ Finset.range K, Pi_ann k)) ≤
          (Real.sqrt 6 / (3 * Real.pi)) * (M_Q / r ^ 2) * (1 - (1 / 4 : ℝ) ^ K) := by
        calc Real.sqrt (hsNormSq (∑ k ∈ Finset.range K, Pi_ann k))
            ≤ ∑ k ∈ Finset.range K, Real.sqrt (hsNormSq (Pi_ann k)) := htri
          _ ≤ ∑ k ∈ Finset.range K, ((Real.sqrt 6 / (4 * Real.pi)) * (M_Q / r ^ 2) * (1 / 4 : ℝ) ^ k) :=
              Finset.sum_le_sum (fun k hk => hshell k (Finset.mem_range.mp hk))
          _ = (Real.sqrt 6 / (4 * Real.pi)) * (M_Q / r ^ 2) * ∑ k ∈ Finset.range K, (1 / 4 : ℝ) ^ k := by
              rw [← Finset.mul_sum]
          _ = (Real.sqrt 6 / (3 * Real.pi)) * (M_Q / r ^ 2) * (1 - (1 / 4 : ℝ) ^ K) := by
              rw [h4s]; ring
      have hlt : (Real.sqrt 6 / (3 * Real.pi)) * (M_Q / r ^ 2) * (1 - (1 / 4 : ℝ) ^ K) <
          (Real.sqrt 6 / (3 * Real.pi)) * (M_Q / r ^ 2) := by
        have hc : 0 < (Real.sqrt 6 / (3 * Real.pi)) * (M_Q / r ^ 2) := by positivity
        have hp : 0 < (1 / 4 : ℝ) ^ K := by positivity
        nlinarith
      exact ⟨hshell, hsum_le, lt_of_le_of_lt hsum_le hlt⟩
    · -- E_Q (8^{-k})
      intro E_Q hE hbd
      have hshell : ∀ k < K, Real.sqrt (hsNormSq (Pi_ann k)) ≤
          (Real.sqrt 6 / (4 * Real.pi)) * (E_Q / r ^ 3) * (1 / 8 : ℝ) ^ k := by
        intro k hk
        have h1 := hbd k hk
        have heq : (Real.sqrt 6 / (4 * Real.pi * ((2 : ℝ) ^ k * r) ^ 3)) * E_Q =
            (Real.sqrt 6 / (4 * Real.pi)) * (E_Q / r ^ 3) * (1 / 8 : ℝ) ^ k := by
          have h2k : (2 : ℝ) ^ k ≠ 0 := by positivity
          have h8k : (1 / 8 : ℝ) ^ k = ((2 : ℝ) ^ k)⁻¹ ^ 3 := by
            calc (1 / 8 : ℝ) ^ k = ((2 : ℝ)⁻¹ ^ 3) ^ k := by norm_num
              _ = ((2 : ℝ)⁻¹ ^ k) ^ 3 := by rw [← pow_mul, mul_comm, pow_mul]
              _ = ((2 : ℝ) ^ k)⁻¹ ^ 3 := by rw [inv_pow]
          rw [h8k]; field_simp [hpi, hr_ne, h2k]
        linarith
      have hsum_le : Real.sqrt (hsNormSq (∑ k ∈ Finset.range K, Pi_ann k)) ≤
          (2 * Real.sqrt 6 / (7 * Real.pi)) * (E_Q / r ^ 3) * (1 - (1 / 8 : ℝ) ^ K) := by
        calc Real.sqrt (hsNormSq (∑ k ∈ Finset.range K, Pi_ann k))
            ≤ ∑ k ∈ Finset.range K, Real.sqrt (hsNormSq (Pi_ann k)) := htri
          _ ≤ ∑ k ∈ Finset.range K, ((Real.sqrt 6 / (4 * Real.pi)) * (E_Q / r ^ 3) * (1 / 8 : ℝ) ^ k) :=
              Finset.sum_le_sum (fun k hk => hshell k (Finset.mem_range.mp hk))
          _ = (Real.sqrt 6 / (4 * Real.pi)) * (E_Q / r ^ 3) * ∑ k ∈ Finset.range K, (1 / 8 : ℝ) ^ k := by
              rw [← Finset.mul_sum]
          _ = (2 * Real.sqrt 6 / (7 * Real.pi)) * (E_Q / r ^ 3) * (1 - (1 / 8 : ℝ) ^ K) := by
              rw [h8s]; ring
      have hlt : (2 * Real.sqrt 6 / (7 * Real.pi)) * (E_Q / r ^ 3) * (1 - (1 / 8 : ℝ) ^ K) <
          (2 * Real.sqrt 6 / (7 * Real.pi)) * (E_Q / r ^ 3) := by
        have hc : 0 < (2 * Real.sqrt 6 / (7 * Real.pi)) * (E_Q / r ^ 3) := by positivity
        have hp : 0 < (1 / 8 : ℝ) ^ K := by positivity
        nlinarith
      exact ⟨hshell, hsum_le, lt_of_le_of_lt hsum_le hlt⟩
    · -- A₀ (16^{-k})
      intro A₀ hA hbd
      have hshell : ∀ k < K, Real.sqrt (hsNormSq (Pi_ann k)) ≤
          (3 * Real.sqrt 6 / Real.pi) * (A₀ / r ^ 4) * (1 / 16 : ℝ) ^ k := by
        intro k hk
        have h1 := hbd k hk
        have heq : (3 * Real.sqrt 6 / (Real.pi * ((2 : ℝ) ^ k * r) ^ 5)) * (((2 : ℝ) ^ k * r) * A₀) =
            (3 * Real.sqrt 6 / Real.pi) * (A₀ / r ^ 4) * (1 / 16 : ℝ) ^ k := by
          have h2k : (2 : ℝ) ^ k ≠ 0 := by positivity
          have h16k : (1 / 16 : ℝ) ^ k = ((2 : ℝ) ^ k)⁻¹ ^ 4 := by
            calc (1 / 16 : ℝ) ^ k = ((2 : ℝ)⁻¹ ^ 4) ^ k := by norm_num
              _ = ((2 : ℝ)⁻¹ ^ k) ^ 4 := by rw [← pow_mul, mul_comm, pow_mul]
              _ = ((2 : ℝ) ^ k)⁻¹ ^ 4 := by rw [inv_pow]
          rw [h16k]; field_simp [hpi, hr_ne, h2k]
        linarith
      have hsum_le : Real.sqrt (hsNormSq (∑ k ∈ Finset.range K, Pi_ann k)) ≤
          dipolarTowerConst * (A₀ / r ^ 4) * (1 - (1 / 16 : ℝ) ^ K) := by
        calc Real.sqrt (hsNormSq (∑ k ∈ Finset.range K, Pi_ann k))
            ≤ ∑ k ∈ Finset.range K, Real.sqrt (hsNormSq (Pi_ann k)) := htri
          _ ≤ ∑ k ∈ Finset.range K, ((3 * Real.sqrt 6 / Real.pi) * (A₀ / r ^ 4) * (1 / 16 : ℝ) ^ k) :=
              Finset.sum_le_sum (fun k hk => hshell k (Finset.mem_range.mp hk))
          _ = (3 * Real.sqrt 6 / Real.pi) * (A₀ / r ^ 4) * ∑ k ∈ Finset.range K, (1 / 16 : ℝ) ^ k := by
              rw [← Finset.mul_sum]
          _ = dipolarTowerConst * (A₀ / r ^ 4) * (1 - (1 / 16 : ℝ) ^ K) := by
              rw [h16s, dipolarTowerConst]; ring
      have hlt : dipolarTowerConst * (A₀ / r ^ 4) * (1 - (1 / 16 : ℝ) ^ K) <
          dipolarTowerConst * (A₀ / r ^ 4) := by
        have hc : 0 < dipolarTowerConst * (A₀ / r ^ 4) := by unfold dipolarTowerConst; positivity
        have hp : 0 < (1 / 16 : ℝ) ^ K := by positivity
        nlinarith
      exact ⟨hshell, hsum_le, lt_of_le_of_lt hsum_le hlt⟩
    · -- N_Q (16^{-k})
      intro N_Q hN hbd
      have hshell : ∀ k < K, Real.sqrt (hsNormSq (Pi_ann k)) ≤
          (Real.sqrt 6 / (4 * Real.pi)) * (N_Q / r ^ 4) * (1 / 16 : ℝ) ^ k := by
        intro k hk
        have h1 := hbd k hk
        have heq : (Real.sqrt 6 / (4 * Real.pi * ((2 : ℝ) ^ k * r) ^ 3)) * (N_Q / ((2 : ℝ) ^ k * r)) =
            (Real.sqrt 6 / (4 * Real.pi)) * (N_Q / r ^ 4) * (1 / 16 : ℝ) ^ k := by
          have h2k : (2 : ℝ) ^ k ≠ 0 := by positivity
          have h16k : (1 / 16 : ℝ) ^ k = ((2 : ℝ) ^ k)⁻¹ ^ 4 := by
            calc (1 / 16 : ℝ) ^ k = ((2 : ℝ)⁻¹ ^ 4) ^ k := by norm_num
              _ = ((2 : ℝ)⁻¹ ^ k) ^ 4 := by rw [← pow_mul, mul_comm, pow_mul]
              _ = ((2 : ℝ) ^ k)⁻¹ ^ 4 := by rw [inv_pow]
          rw [h16k]; field_simp [hpi, hr_ne, h2k]
        linarith
      have hsum_le : Real.sqrt (hsNormSq (∑ k ∈ Finset.range K, Pi_ann k)) ≤
          (4 * Real.sqrt 6 / (15 * Real.pi)) * (N_Q / r ^ 4) * (1 - (1 / 16 : ℝ) ^ K) := by
        calc Real.sqrt (hsNormSq (∑ k ∈ Finset.range K, Pi_ann k))
            ≤ ∑ k ∈ Finset.range K, Real.sqrt (hsNormSq (Pi_ann k)) := htri
          _ ≤ ∑ k ∈ Finset.range K, ((Real.sqrt 6 / (4 * Real.pi)) * (N_Q / r ^ 4) * (1 / 16 : ℝ) ^ k) :=
              Finset.sum_le_sum (fun k hk => hshell k (Finset.mem_range.mp hk))
          _ = (Real.sqrt 6 / (4 * Real.pi)) * (N_Q / r ^ 4) * ∑ k ∈ Finset.range K, (1 / 16 : ℝ) ^ k := by
              rw [← Finset.mul_sum]
          _ = (4 * Real.sqrt 6 / (15 * Real.pi)) * (N_Q / r ^ 4) * (1 - (1 / 16 : ℝ) ^ K) := by
              rw [h16s]; ring
      have hlt : (4 * Real.sqrt 6 / (15 * Real.pi)) * (N_Q / r ^ 4) * (1 - (1 / 16 : ℝ) ^ K) <
          (4 * Real.sqrt 6 / (15 * Real.pi)) * (N_Q / r ^ 4) := by
        have hc : 0 < (4 * Real.sqrt 6 / (15 * Real.pi)) * (N_Q / r ^ 4) := by positivity
        have hp : 0 < (1 / 16 : ℝ) ^ K := by positivity
        nlinarith
      exact ⟨hshell, hsum_le, lt_of_le_of_lt hsum_le hlt⟩

-- Elementary lower bound `11 / 16 < log 2` via 3-subinterval tangent inequality on `∫_1^2 x⁻¹ dx`
private lemma log_two_gt_eleven_sixteenths : (11 / 16 : ℝ) < Real.log 2 := by
  have hlog : Real.log 2 = ∫ x in (1 : ℝ)..2, x⁻¹ := by
    have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
      (f := Real.log) (f' := fun x : ℝ => x⁻¹) (a := 1) (b := 2)
      (fun x hx => by
        rw [Set.uIcc_of_le (by norm_num : (1 : ℝ) ≤ 2)] at hx
        exact F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_log_pos (by linarith [hx.1]))
      (ContinuousOn.intervalIntegrable (fun x hx => by
        rw [Set.uIcc_of_le (by norm_num : (1 : ℝ) ≤ 2)] at hx
        exact (continuousAt_inv₀ (by linarith [hx.1])).continuousWithinAt))
    rw [hftc, Real.log_one, sub_zero]
  have hseg : ∀ a b : ℝ, 0 < a → a ≤ b →
      (b - a) / ((a + b) / 2) ≤ ∫ x in a..b, x⁻¹ := by
    intro a b ha hab
    set c := (a + b) / 2
    have hc : 0 < c := by dsimp [c]; linarith
    have hcne : c ≠ 0 := ne_of_gt hc
    have htan : ∀ x ∈ Set.Icc a b, 1 / c - (x - c) / c ^ 2 ≤ x⁻¹ := by
      intro x hx
      have hxpos : 0 < x := by linarith [hx.1]
      have hdiff : x⁻¹ - (1 / c - (x - c) / c ^ 2) = (x - c) ^ 2 / (c ^ 2 * x) := by
        field_simp [ne_of_gt hxpos, hcne]; ring
      have hnn : 0 ≤ (x - c) ^ 2 / (c ^ 2 * x) := by positivity
      linarith
    have hint_lin : ∫ x in a..b, (1 / c - (x - c) / c ^ 2) = (b - a) / c := by
      have heq : (fun x : ℝ => 1 / c - (x - c) / c ^ 2) =
          fun x => (2 / c) - (1 / c ^ 2) * x := by
        funext x; field_simp [hcne]; ring
      rw [heq, int_sub_c continuous_const (by fun_prop : Continuous (fun x : ℝ => (1 / c ^ 2) * x)),
        intervalIntegral.integral_const, intervalIntegral.integral_const_mul, smul_eq_mul]
      have hx : ∫ x in a..b, x = (b ^ 2 - a ^ 2) / 2 := by
        have h := int_pow_ab a b 1
        norm_num at h
        exact h
      have hab_ne : a + b ≠ 0 := by linarith
      rw [hx]; dsimp [c]; field_simp [hcne, hab_ne]; ring
    have hint_inv : IntervalIntegrable (fun x : ℝ => x⁻¹) volume a b :=
      ContinuousOn.intervalIntegrable (fun x hx => by
        rw [Set.uIcc_of_le hab] at hx
        exact (continuousAt_inv₀ (by linarith [hx.1])).continuousWithinAt)
    have hmono := intervalIntegral.integral_mono_on hab
      (Continuous.intervalIntegrable (by fun_prop) _ _) hint_inv htan
    linarith
  have hi1 : IntervalIntegrable (fun x : ℝ => x⁻¹) volume (1 : ℝ) (4 / 3) :=
    ContinuousOn.intervalIntegrable (fun x hx => by
      rw [Set.uIcc_of_le (by norm_num : (1 : ℝ) ≤ 4 / 3)] at hx
      exact (continuousAt_inv₀ (by linarith [hx.1])).continuousWithinAt)
  have hi2 : IntervalIntegrable (fun x : ℝ => x⁻¹) volume (4 / 3 : ℝ) (5 / 3) :=
    ContinuousOn.intervalIntegrable (fun x hx => by
      rw [Set.uIcc_of_le (by norm_num : (4 / 3 : ℝ) ≤ 5 / 3)] at hx
      exact (continuousAt_inv₀ (by linarith [hx.1])).continuousWithinAt)
  have hi3 : IntervalIntegrable (fun x : ℝ => x⁻¹) volume (5 / 3 : ℝ) 2 :=
    ContinuousOn.intervalIntegrable (fun x hx => by
      rw [Set.uIcc_of_le (by norm_num : (5 / 3 : ℝ) ≤ 2)] at hx
      exact (continuousAt_inv₀ (by linarith [hx.1])).continuousWithinAt)
  have hsplit : ∫ x in (1 : ℝ)..2, x⁻¹ =
      (∫ x in (1 : ℝ)..(4 / 3), x⁻¹) + (∫ x in (4 / 3 : ℝ)..(5 / 3), x⁻¹) +
        ∫ x in (5 / 3 : ℝ)..2, x⁻¹ := by
    rw [intervalIntegral.integral_add_adjacent_intervals hi1 hi2,
      intervalIntegral.integral_add_adjacent_intervals (hi1.trans hi2) hi3]
  have hb1 := hseg 1 (4 / 3) (by norm_num) (by norm_num)
  have hb2 := hseg (4 / 3) (5 / 3) (by norm_num) (by norm_num)
  have hb3 := hseg (5 / 3) 2 (by norm_num) (by norm_num)
  rw [hlog, hsplit]
  norm_num at hb1 hb2 hb3
  linarith

private lemma thm92_part_c_int (r : ℝ) (hr : 0 < r) :
    ∀ i j : Fin 3,
      -(∫ ρ in r..(2 * r), ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          newtonQuadKernel ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
            ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ] i j *
            (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2) =
        (-(1 / (75 * r ^ 4)) • axisymTidalMat 1) i j := by
  have hr_ne : r ≠ 0 := ne_of_gt hr
  have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
  have hint_rad_bump : ∫ ρ in r..(2 * r), (ρ - r) ^ 2 * (2 * r - ρ) ^ 2 = r ^ 5 / 30 := by
    have heq : (fun ρ : ℝ => (ρ - r) ^ 2 * (2 * r - ρ) ^ 2) =
        fun ρ => (1 : ℝ) * ρ ^ 4 + (-6 * r) * ρ ^ 3 + (13 * r ^ 2) * ρ ^ 2 +
          (-12 * r ^ 3) * ρ + (4 * r ^ 4) * (1 : ℝ) := by funext ρ; ring
    rw [heq]
    have h4 : Continuous (fun ρ : ℝ => (1 : ℝ) * ρ ^ 4) := by fun_prop
    have h3 : Continuous (fun ρ : ℝ => (-6 * r) * ρ ^ 3) := by fun_prop
    have h2 : Continuous (fun ρ : ℝ => (13 * r ^ 2) * ρ ^ 2) := by fun_prop
    have h1 : Continuous (fun ρ : ℝ => (-12 * r ^ 3) * ρ) := by fun_prop
    have h0 : Continuous (fun _ : ℝ => (4 * r ^ 4) * (1 : ℝ)) := continuous_const
    have s1 := cont_add_pt h4 h3
    have s2 := cont_add_pt s1 h2
    have s3 := cont_add_pt s2 h1
    rw [int_add_c s3 h0, int_add_c s2 h1, int_add_c s1 h2, int_add_c h4 h3]
    have hx1 : ∫ ρ in r..(2 * r), (-12 * r ^ 3) * ρ = (-12 * r ^ 3) * ((3 / 2 : ℝ) * r ^ 2) := by
      rw [intervalIntegral.integral_const_mul]
      have h := int_pow_ab r (2 * r) 1
      norm_num at h
      rw [h]; ring
    simp_rw [intervalIntegral.integral_const_mul]
    rw [intervalIntegral.integral_const, smul_eq_mul, int_pow_ab, int_pow_ab, int_pow_ab, hx1]
    ring
  have hint_leg2_sq : ∫ μ in (-1 : ℝ)..1, (3 * μ ^ 2 - 1) ^ 2 = 8 / 5 := by
    have heq : (fun μ : ℝ => (3 * μ ^ 2 - 1) ^ 2) =
        fun μ => (1 : ℝ) * 1 + 0 * μ + (-6 : ℝ) * μ ^ 2 + 0 * μ ^ 3 + (9 : ℝ) * μ ^ 4 := by
      funext μ; ring
    rw [heq, int_poly4_mu]; norm_num
  have hnorm_y : ∀ ρ μ φ : ℝ, 0 < ρ → μ ∈ Set.uIcc (-1 : ℝ) 1 →
      vecSqNorm ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
        ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ] = ρ ^ 2 ∧
      Real.sqrt (vecSqNorm ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
        ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ]) = ρ := by
    intro ρ μ φ hρ hμ
    have hxy := sph_xy_sq ρ μ φ hμ
    have hsq : vecSqNorm ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
        ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ] = ρ ^ 2 := by
      simp only [vecSqNorm, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, Fin.isValue]
      linarith
    exact ⟨hsq, by rw [hsq, Real.sqrt_sq (le_of_lt hρ)]⟩
  · intro i j
    fin_cases i <;> fin_cases j <;> dsimp only
    · -- (0, 0)
      change -(∫ ρ in r..(2 * r), ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          newtonQuadKernel ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
            ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ] 0 0 *
            (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2) =
        (-(1 / (75 * r ^ 4)) • axisymTidalMat 1) 0 0
      have hρ_eq :
          (∫ ρ in r..(2 * r), ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
            newtonQuadKernel ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
              ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ] 0 0 *
              (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2) =
          (-(2 / (5 * r ^ 9))) * ∫ ρ in r..(2 * r), (ρ - r) ^ 2 * (2 * r - ρ) ^ 2 := by
        rw [← intervalIntegral.integral_const_mul]
        refine intervalIntegral.integral_congr fun ρ hρ => ?_
        have hρpos : 0 < ρ := by
          rw [Set.uIcc_of_le (by linarith : r ≤ 2 * r)] at hρ; linarith [hρ.1]
        have hρne : ρ ≠ 0 := ne_of_gt hρpos
        have hμ_eq :
            (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
              newtonQuadKernel ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
                ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ] 0 0 *
                (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2) =
            (-(1 / (4 * r ^ 9)) * (ρ - r) ^ 2 * (2 * r - ρ) ^ 2) *
              ∫ μ in (-1 : ℝ)..1, (3 * μ ^ 2 - 1) ^ 2 := by
          rw [← intervalIntegral.integral_const_mul]
          refine intervalIntegral.integral_congr fun μ hμ => ?_
          have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by
            simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
          have hsq1m : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith)
          have hpt : ∀ φ : ℝ,
              newtonQuadKernel ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
                ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ] 0 0 *
                (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2 =
              (-(ρ ^ 2 / (4 * Real.pi * ρ ^ 5)) * neighborShellRadial r ρ * (3 * μ ^ 2 - 1) * ρ ^ 2) * (1 : ℝ) +
              0 * Real.cos φ + 0 * Real.sin φ +
              (3 * ρ ^ 2 * (1 - μ ^ 2) / (4 * Real.pi * ρ ^ 5) * neighborShellRadial r ρ * (3 * μ ^ 2 - 1) * ρ ^ 2) * (Real.cos φ) ^ 2 +
              0 * (Real.sin φ) ^ 2 + 0 * (Real.cos φ * Real.sin φ) := by
            intro φ
            obtain ⟨hn2, _⟩ := hnorm_y ρ μ φ hρpos hμ
            simp only [newtonQuadKernel, Matrix.of_apply, hn2, Real.sqrt_sq (le_of_lt hρpos),
              Matrix.cons_val_zero, ↓reduceIte, mul_one]
            have hc2 : (ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ) ^ 2 =
                ρ ^ 2 * (1 - μ ^ 2) * (Real.cos φ) ^ 2 := by
              rw [mul_pow, mul_pow, hsq1m]
            have h3 : 3 * (ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ) *
                (ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ) =
                3 * ρ ^ 2 * (1 - μ ^ 2) * (Real.cos φ) ^ 2 := by
              calc 3 * (ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ) *
                    (ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ)
                  = 3 * (ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ) ^ 2 := by ring
                _ = 3 * (ρ ^ 2 * (1 - μ ^ 2) * (Real.cos φ) ^ 2) := by rw [hc2]
                _ = 3 * ρ ^ 2 * (1 - μ ^ 2) * (Real.cos φ) ^ 2 := by ring
            rw [h3]; ring
          simp_rw [hpt]; rw [int_trig6_2pi]
          unfold neighborShellRadial
          field_simp [hpi, hr_ne, hρne]; ring
        rw [hμ_eq, hint_leg2_sq]; ring
      rw [hρ_eq, hint_rad_bump]
      simp only [Matrix.smul_apply, axisymTidalMat, Matrix.diagonal_apply, ↓reduceIte,
        Matrix.cons_val_zero, smul_eq_mul]
      field_simp [hr_ne]; ring
    · -- (0, 1)
      change -(∫ ρ in r..(2 * r), ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          newtonQuadKernel ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
            ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ] 0 1 *
            (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2) =
        (-(1 / (75 * r ^ 4)) • axisymTidalMat 1) 0 1
      have hzero :
          (∫ ρ in r..(2 * r), ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
            newtonQuadKernel ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
              ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ] 0 1 *
              (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2) = 0 := by
        have h1 : ∀ ρ ∈ Set.uIcc r (2 * r), ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
            (∫ φ in (0 : ℝ)..(2 * Real.pi),
              newtonQuadKernel ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
                ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ] 0 1 *
                (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2) = 0 := by
          intro ρ hρ μ hμ
          have hρpos : 0 < ρ := by
            rw [Set.uIcc_of_le (by linarith : r ≤ 2 * r)] at hρ; linarith [hρ.1]
          have hpt : ∀ φ : ℝ,
              newtonQuadKernel ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
                ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ] 0 1 *
                (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2 =
              0 * (1 : ℝ) + 0 * Real.cos φ + 0 * Real.sin φ +
              0 * (Real.cos φ) ^ 2 + 0 * (Real.sin φ) ^ 2 +
              (3 * (ρ * Real.sqrt (1 - μ ^ 2)) ^ 2 / (4 * Real.pi * ρ ^ 5) *
                (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2) * (Real.cos φ * Real.sin φ) := by
            intro φ
            obtain ⟨hn2, _⟩ := hnorm_y ρ μ φ hρpos hμ
            simp only [newtonQuadKernel, Matrix.of_apply, hn2, Real.sqrt_sq (le_of_lt hρpos),
              Fin.reduceEq, ↓reduceIte, Matrix.cons_val_zero, Matrix.cons_val_one, mul_zero,
              sub_zero]
            ring
          simp_rw [hpt]; rw [int_trig6_2pi]; ring
        have h2 : ∀ ρ ∈ Set.uIcc r (2 * r),
            (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
              newtonQuadKernel ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
                ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ] 0 1 *
                (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2) = 0 := fun ρ hρ => by
          rw [intervalIntegral.integral_congr (fun μ hμ => h1 ρ hρ μ hμ), intervalIntegral.integral_zero]
        rw [intervalIntegral.integral_congr h2, intervalIntegral.integral_zero]
      rw [hzero]; simp [axisymTidalMat]
    · -- (0, 2)
      change -(∫ ρ in r..(2 * r), ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          newtonQuadKernel ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
            ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ] 0 2 *
            (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2) =
        (-(1 / (75 * r ^ 4)) • axisymTidalMat 1) 0 2
      have hzero :
          (∫ ρ in r..(2 * r), ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
            newtonQuadKernel ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
              ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ] 0 2 *
              (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2) = 0 := by
        have h1 : ∀ ρ ∈ Set.uIcc r (2 * r), ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
            (∫ φ in (0 : ℝ)..(2 * Real.pi),
              newtonQuadKernel ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
                ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ] 0 2 *
                (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2) = 0 := by
          intro ρ hρ μ hμ
          have hρpos : 0 < ρ := by
            rw [Set.uIcc_of_le (by linarith : r ≤ 2 * r)] at hρ; linarith [hρ.1]
          have hpt : ∀ φ : ℝ,
              newtonQuadKernel ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
                ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ] 0 2 *
                (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2 =
              0 * (1 : ℝ) +
              (3 * (ρ * Real.sqrt (1 - μ ^ 2)) * (ρ * μ) / (4 * Real.pi * ρ ^ 5) *
                (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2) * Real.cos φ +
              0 * Real.sin φ + 0 * (Real.cos φ) ^ 2 + 0 * (Real.sin φ) ^ 2 +
              0 * (Real.cos φ * Real.sin φ) := by
            intro φ
            obtain ⟨hn2, _⟩ := hnorm_y ρ μ φ hρpos hμ
            simp only [newtonQuadKernel, Matrix.of_apply, hn2, Real.sqrt_sq (le_of_lt hρpos),
              Fin.reduceEq, ↓reduceIte, Matrix.cons_val_zero, Matrix.cons_val_two,
              Matrix.tail_cons, Matrix.head_cons, mul_zero, sub_zero]
            ring
          simp_rw [hpt]; rw [int_trig6_2pi]; ring
        have h2 : ∀ ρ ∈ Set.uIcc r (2 * r),
            (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
              newtonQuadKernel ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
                ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ] 0 2 *
                (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2) = 0 := fun ρ hρ => by
          rw [intervalIntegral.integral_congr (fun μ hμ => h1 ρ hρ μ hμ), intervalIntegral.integral_zero]
        rw [intervalIntegral.integral_congr h2, intervalIntegral.integral_zero]
      rw [hzero]; simp [axisymTidalMat]
    · -- (1, 0)
      change -(∫ ρ in r..(2 * r), ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          newtonQuadKernel ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
            ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ] 1 0 *
            (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2) =
        (-(1 / (75 * r ^ 4)) • axisymTidalMat 1) 1 0
      have hzero :
          (∫ ρ in r..(2 * r), ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
            newtonQuadKernel ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
              ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ] 1 0 *
              (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2) = 0 := by
        have h1 : ∀ ρ ∈ Set.uIcc r (2 * r), ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
            (∫ φ in (0 : ℝ)..(2 * Real.pi),
              newtonQuadKernel ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
                ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ] 1 0 *
                (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2) = 0 := by
          intro ρ hρ μ hμ
          have hρpos : 0 < ρ := by
            rw [Set.uIcc_of_le (by linarith : r ≤ 2 * r)] at hρ; linarith [hρ.1]
          have hpt : ∀ φ : ℝ,
              newtonQuadKernel ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
                ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ] 1 0 *
                (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2 =
              0 * (1 : ℝ) + 0 * Real.cos φ + 0 * Real.sin φ +
              0 * (Real.cos φ) ^ 2 + 0 * (Real.sin φ) ^ 2 +
              (3 * (ρ * Real.sqrt (1 - μ ^ 2)) ^ 2 / (4 * Real.pi * ρ ^ 5) *
                (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2) * (Real.cos φ * Real.sin φ) := by
            intro φ
            obtain ⟨hn2, _⟩ := hnorm_y ρ μ φ hρpos hμ
            simp only [newtonQuadKernel, Matrix.of_apply, hn2, Real.sqrt_sq (le_of_lt hρpos),
              Fin.reduceEq, ↓reduceIte, Matrix.cons_val_zero, Matrix.cons_val_one, mul_zero,
              sub_zero]
            ring
          simp_rw [hpt]; rw [int_trig6_2pi]; ring
        have h2 : ∀ ρ ∈ Set.uIcc r (2 * r),
            (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
              newtonQuadKernel ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
                ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ] 1 0 *
                (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2) = 0 := fun ρ hρ => by
          rw [intervalIntegral.integral_congr (fun μ hμ => h1 ρ hρ μ hμ), intervalIntegral.integral_zero]
        rw [intervalIntegral.integral_congr h2, intervalIntegral.integral_zero]
      rw [hzero]; simp [axisymTidalMat]
    · -- (1, 1)
      change -(∫ ρ in r..(2 * r), ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          newtonQuadKernel ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
            ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ] 1 1 *
            (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2) =
        (-(1 / (75 * r ^ 4)) • axisymTidalMat 1) 1 1
      have hρ_eq :
          (∫ ρ in r..(2 * r), ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
            newtonQuadKernel ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
              ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ] 1 1 *
              (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2) =
          (-(2 / (5 * r ^ 9))) * ∫ ρ in r..(2 * r), (ρ - r) ^ 2 * (2 * r - ρ) ^ 2 := by
        rw [← intervalIntegral.integral_const_mul]
        refine intervalIntegral.integral_congr fun ρ hρ => ?_
        have hρpos : 0 < ρ := by
          rw [Set.uIcc_of_le (by linarith : r ≤ 2 * r)] at hρ; linarith [hρ.1]
        have hρne : ρ ≠ 0 := ne_of_gt hρpos
        have hμ_eq :
            (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
              newtonQuadKernel ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
                ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ] 1 1 *
                (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2) =
            (-(1 / (4 * r ^ 9)) * (ρ - r) ^ 2 * (2 * r - ρ) ^ 2) *
              ∫ μ in (-1 : ℝ)..1, (3 * μ ^ 2 - 1) ^ 2 := by
          rw [← intervalIntegral.integral_const_mul]
          refine intervalIntegral.integral_congr fun μ hμ => ?_
          have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by
            simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
          have hsq1m : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith)
          have hpt : ∀ φ : ℝ,
              newtonQuadKernel ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
                ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ] 1 1 *
                (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2 =
              (-(ρ ^ 2 / (4 * Real.pi * ρ ^ 5)) * neighborShellRadial r ρ * (3 * μ ^ 2 - 1) * ρ ^ 2) * (1 : ℝ) +
              0 * Real.cos φ + 0 * Real.sin φ + 0 * (Real.cos φ) ^ 2 +
              (3 * ρ ^ 2 * (1 - μ ^ 2) / (4 * Real.pi * ρ ^ 5) * neighborShellRadial r ρ * (3 * μ ^ 2 - 1) * ρ ^ 2) * (Real.sin φ) ^ 2 +
              0 * (Real.cos φ * Real.sin φ) := by
            intro φ
            obtain ⟨hn2, _⟩ := hnorm_y ρ μ φ hρpos hμ
            simp only [newtonQuadKernel, Matrix.of_apply, hn2, Real.sqrt_sq (le_of_lt hρpos),
              Matrix.cons_val_one, Matrix.cons_val_zero, ↓reduceIte, mul_one]
            have hs2 : (ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ) ^ 2 =
                ρ ^ 2 * (1 - μ ^ 2) * (Real.sin φ) ^ 2 := by
              rw [mul_pow, mul_pow, hsq1m]
            have h3 : 3 * (ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ) *
                (ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ) =
                3 * ρ ^ 2 * (1 - μ ^ 2) * (Real.sin φ) ^ 2 := by
              calc 3 * (ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ) *
                    (ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ)
                  = 3 * (ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ) ^ 2 := by ring
                _ = 3 * (ρ ^ 2 * (1 - μ ^ 2) * (Real.sin φ) ^ 2) := by rw [hs2]
                _ = 3 * ρ ^ 2 * (1 - μ ^ 2) * (Real.sin φ) ^ 2 := by ring
            rw [h3]; ring
          simp_rw [hpt]; rw [int_trig6_2pi]
          unfold neighborShellRadial
          field_simp [hpi, hr_ne, hρne]; ring
        rw [hμ_eq, hint_leg2_sq]; ring
      rw [hρ_eq, hint_rad_bump]
      simp only [Matrix.smul_apply, axisymTidalMat, Matrix.diagonal_apply, ↓reduceIte,
        Matrix.cons_val_one, Matrix.cons_val_zero, smul_eq_mul]
      field_simp [hr_ne]; ring
    · -- (1, 2)
      change -(∫ ρ in r..(2 * r), ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          newtonQuadKernel ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
            ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ] 1 2 *
            (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2) =
        (-(1 / (75 * r ^ 4)) • axisymTidalMat 1) 1 2
      have hzero :
          (∫ ρ in r..(2 * r), ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
            newtonQuadKernel ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
              ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ] 1 2 *
              (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2) = 0 := by
        have h1 : ∀ ρ ∈ Set.uIcc r (2 * r), ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
            (∫ φ in (0 : ℝ)..(2 * Real.pi),
              newtonQuadKernel ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
                ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ] 1 2 *
                (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2) = 0 := by
          intro ρ hρ μ hμ
          have hρpos : 0 < ρ := by
            rw [Set.uIcc_of_le (by linarith : r ≤ 2 * r)] at hρ; linarith [hρ.1]
          have hpt : ∀ φ : ℝ,
              newtonQuadKernel ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
                ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ] 1 2 *
                (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2 =
              0 * (1 : ℝ) + 0 * Real.cos φ +
              (3 * (ρ * Real.sqrt (1 - μ ^ 2)) * (ρ * μ) / (4 * Real.pi * ρ ^ 5) *
                (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2) * Real.sin φ +
              0 * (Real.cos φ) ^ 2 + 0 * (Real.sin φ) ^ 2 +
              0 * (Real.cos φ * Real.sin φ) := by
            intro φ
            obtain ⟨hn2, _⟩ := hnorm_y ρ μ φ hρpos hμ
            simp only [newtonQuadKernel, Matrix.of_apply, hn2, Real.sqrt_sq (le_of_lt hρpos),
              Fin.reduceEq, ↓reduceIte, Matrix.cons_val_one, Matrix.cons_val_two,
              Matrix.cons_val_zero, Matrix.tail_cons, Matrix.head_cons, mul_zero, sub_zero]
            ring
          simp_rw [hpt]; rw [int_trig6_2pi]; ring
        have h2 : ∀ ρ ∈ Set.uIcc r (2 * r),
            (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
              newtonQuadKernel ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
                ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ] 1 2 *
                (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2) = 0 := fun ρ hρ => by
          rw [intervalIntegral.integral_congr (fun μ hμ => h1 ρ hρ μ hμ), intervalIntegral.integral_zero]
        rw [intervalIntegral.integral_congr h2, intervalIntegral.integral_zero]
      rw [hzero]; simp [axisymTidalMat]
    · -- (2, 0)
      change -(∫ ρ in r..(2 * r), ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          newtonQuadKernel ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
            ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ] 2 0 *
            (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2) =
        (-(1 / (75 * r ^ 4)) • axisymTidalMat 1) 2 0
      have hzero :
          (∫ ρ in r..(2 * r), ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
            newtonQuadKernel ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
              ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ] 2 0 *
              (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2) = 0 := by
        have h1 : ∀ ρ ∈ Set.uIcc r (2 * r), ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
            (∫ φ in (0 : ℝ)..(2 * Real.pi),
              newtonQuadKernel ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
                ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ] 2 0 *
                (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2) = 0 := by
          intro ρ hρ μ hμ
          have hρpos : 0 < ρ := by
            rw [Set.uIcc_of_le (by linarith : r ≤ 2 * r)] at hρ; linarith [hρ.1]
          have hpt : ∀ φ : ℝ,
              newtonQuadKernel ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
                ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ] 2 0 *
                (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2 =
              0 * (1 : ℝ) +
              (3 * (ρ * μ) * (ρ * Real.sqrt (1 - μ ^ 2)) / (4 * Real.pi * ρ ^ 5) *
                (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2) * Real.cos φ +
              0 * Real.sin φ + 0 * (Real.cos φ) ^ 2 + 0 * (Real.sin φ) ^ 2 +
              0 * (Real.cos φ * Real.sin φ) := by
            intro φ
            obtain ⟨hn2, _⟩ := hnorm_y ρ μ φ hρpos hμ
            simp only [newtonQuadKernel, Matrix.of_apply, hn2, Real.sqrt_sq (le_of_lt hρpos),
              Fin.reduceEq, ↓reduceIte, Matrix.cons_val_zero, Matrix.cons_val_two,
              Matrix.tail_cons, Matrix.head_cons, mul_zero, sub_zero]
            ring
          simp_rw [hpt]; rw [int_trig6_2pi]; ring
        have h2 : ∀ ρ ∈ Set.uIcc r (2 * r),
            (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
              newtonQuadKernel ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
                ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ] 2 0 *
                (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2) = 0 := fun ρ hρ => by
          rw [intervalIntegral.integral_congr (fun μ hμ => h1 ρ hρ μ hμ), intervalIntegral.integral_zero]
        rw [intervalIntegral.integral_congr h2, intervalIntegral.integral_zero]
      rw [hzero]; simp [axisymTidalMat]
    · -- (2, 1)
      change -(∫ ρ in r..(2 * r), ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          newtonQuadKernel ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
            ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ] 2 1 *
            (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2) =
        (-(1 / (75 * r ^ 4)) • axisymTidalMat 1) 2 1
      have hzero :
          (∫ ρ in r..(2 * r), ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
            newtonQuadKernel ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
              ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ] 2 1 *
              (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2) = 0 := by
        have h1 : ∀ ρ ∈ Set.uIcc r (2 * r), ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
            (∫ φ in (0 : ℝ)..(2 * Real.pi),
              newtonQuadKernel ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
                ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ] 2 1 *
                (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2) = 0 := by
          intro ρ hρ μ hμ
          have hρpos : 0 < ρ := by
            rw [Set.uIcc_of_le (by linarith : r ≤ 2 * r)] at hρ; linarith [hρ.1]
          have hpt : ∀ φ : ℝ,
              newtonQuadKernel ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
                ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ] 2 1 *
                (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2 =
              0 * (1 : ℝ) + 0 * Real.cos φ +
              (3 * (ρ * μ) * (ρ * Real.sqrt (1 - μ ^ 2)) / (4 * Real.pi * ρ ^ 5) *
                (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2) * Real.sin φ +
              0 * (Real.cos φ) ^ 2 + 0 * (Real.sin φ) ^ 2 +
              0 * (Real.cos φ * Real.sin φ) := by
            intro φ
            obtain ⟨hn2, _⟩ := hnorm_y ρ μ φ hρpos hμ
            simp only [newtonQuadKernel, Matrix.of_apply, hn2, Real.sqrt_sq (le_of_lt hρpos),
              Fin.reduceEq, ↓reduceIte, Matrix.cons_val_one, Matrix.cons_val_two,
              Matrix.cons_val_zero, Matrix.tail_cons, Matrix.head_cons, mul_zero, sub_zero]
            ring
          simp_rw [hpt]; rw [int_trig6_2pi]; ring
        have h2 : ∀ ρ ∈ Set.uIcc r (2 * r),
            (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
              newtonQuadKernel ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
                ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ] 2 1 *
                (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2) = 0 := fun ρ hρ => by
          rw [intervalIntegral.integral_congr (fun μ hμ => h1 ρ hρ μ hμ), intervalIntegral.integral_zero]
        rw [intervalIntegral.integral_congr h2, intervalIntegral.integral_zero]
      rw [hzero]; simp [axisymTidalMat]
    · -- (2, 2)
      change -(∫ ρ in r..(2 * r), ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          newtonQuadKernel ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
            ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ] 2 2 *
            (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2) =
        (-(1 / (75 * r ^ 4)) • axisymTidalMat 1) 2 2
      have hρ_eq :
          (∫ ρ in r..(2 * r), ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
            newtonQuadKernel ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
              ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ] 2 2 *
              (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2) =
          (4 / (5 * r ^ 9)) * ∫ ρ in r..(2 * r), (ρ - r) ^ 2 * (2 * r - ρ) ^ 2 := by
        rw [← intervalIntegral.integral_const_mul]
        refine intervalIntegral.integral_congr fun ρ hρ => ?_
        have hρpos : 0 < ρ := by
          rw [Set.uIcc_of_le (by linarith : r ≤ 2 * r)] at hρ; linarith [hρ.1]
        have hρne : ρ ≠ 0 := ne_of_gt hρpos
        have hμ_eq :
            (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
              newtonQuadKernel ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
                ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ] 2 2 *
                (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2) =
            ((1 / (2 * r ^ 9)) * (ρ - r) ^ 2 * (2 * r - ρ) ^ 2) *
              ∫ μ in (-1 : ℝ)..1, (3 * μ ^ 2 - 1) ^ 2 := by
          rw [← intervalIntegral.integral_const_mul]
          refine intervalIntegral.integral_congr fun μ hμ => ?_
          have hpt : ∀ φ : ℝ,
              newtonQuadKernel ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
                ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ] 2 2 *
                (neighborShellRadial r ρ * (3 * μ ^ 2 - 1)) * ρ ^ 2 =
              ((3 * μ ^ 2 - 1) ^ 2 * (ρ - r) ^ 2 * (2 * r - ρ) ^ 2 / (4 * Real.pi * r ^ 9)) := by
            intro φ
            obtain ⟨hn2, _⟩ := hnorm_y ρ μ φ hρpos hμ
            simp only [newtonQuadKernel, Matrix.of_apply, hn2, Real.sqrt_sq (le_of_lt hρpos),
              Matrix.cons_val_two, Matrix.tail_cons, Matrix.head_cons, ↓reduceIte, mul_one]
            unfold neighborShellRadial
            field_simp [hpi, hr_ne, hρne]
          simp_rw [hpt]; rw [intervalIntegral.integral_const, smul_eq_mul]
          field_simp [hpi, hr_ne]; ring
        rw [hμ_eq, hint_leg2_sq]; ring
      rw [hρ_eq, hint_rad_bump]
      simp only [Matrix.smul_apply, axisymTidalMat, Matrix.diagonal_apply, ↓reduceIte,
        Matrix.cons_val_two, Matrix.tail_cons, Matrix.head_cons, smul_eq_mul]
      field_simp [hr_ne]; ring

private lemma thm92_part_c (r : ℝ) (hr : 0 < r) :
    let y : ℝ → ℝ → ℝ → Vec3 := fun ρ μ φ =>
      ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
        ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ,
        ρ * μ]
    let f_r : ℝ → ℝ → ℝ := fun ρ μ => neighborShellRadial r ρ * (3 * μ ^ 2 - 1)
    let Pi_w : Mat3 := -(1 / (75 * r ^ 4)) • axisymTidalMat 1
    -- (c1) C¹ boundary vanishing & interior positivity
    (neighborShellRadial r r = 0 ∧
     neighborShellRadial r (2 * r) = 0 ∧
     HasDerivAt (neighborShellRadial r) 0 r ∧
     HasDerivAt (neighborShellRadial r) 0 (2 * r) ∧
     (∀ ρ : ℝ, r < ρ → ρ < 2 * r → 0 < neighborShellRadial r ρ)) ∧
    -- (c2) Exact closed-form 3D annular tidal integral & nonzero Frobenius norm
    ((∀ i j : Fin 3,
      -(∫ ρ in r..(2 * r), ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          newtonQuadKernel (y ρ μ φ) i j * f_r ρ μ * ρ ^ 2) = Pi_w i j) ∧
     Real.sqrt (hsNormSq Pi_w) = Real.sqrt 6 / (75 * r ^ 4) ∧
     0 < Real.sqrt (hsNormSq Pi_w)) ∧
    -- (c3) Exact radial/angular L¹ norms, scale-critical N_Q(0), & O(1) efficiency ratio
    ((∫ ρ in r..(2 * r), neighborShellRadial r ρ * ρ ^ 2) = 33 / (280 * r) ∧
     (∫ μ in (-1 : ℝ)..1, |3 * μ ^ 2 - 1|) = 8 / (3 * Real.sqrt 3) ∧
     (r * ∫ ρ in r..(2 * r), ∫ μ in (-1 : ℝ)..1, ∫ _φ in (0 : ℝ)..(2 * Real.pi),
        |f_r ρ μ| * ρ ^ 2) = 22 * Real.pi / (35 * Real.sqrt 3) ∧
     Real.sqrt (hsNormSq Pi_w) /
        ((Real.sqrt 6 / (4 * Real.pi * r ^ 4)) * (22 * Real.pi / (35 * Real.sqrt 3))) =
        14 * Real.sqrt 3 / 165 ∧
     0 < 14 * Real.sqrt 3 / 165 ∧ 14 * Real.sqrt 3 / 165 < 1) ∧
    -- (c4) Unnormalized raw witness `4 log 2 - 11/4 > 0`
    ((∫ ρ in r..(2 * r), neighborShellRadialRaw r ρ / ρ) = r ^ 4 * (4 * Real.log 2 - 11 / 4) ∧
     0 < r ^ 4 * (4 * Real.log 2 - 11 / 4)) := by
  dsimp only
  have hr_ne : r ≠ 0 := ne_of_gt hr
  have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
  -- (c1)
  have hc1 : neighborShellRadial r r = 0 ∧ neighborShellRadial r (2 * r) = 0 ∧
      HasDerivAt (neighborShellRadial r) 0 r ∧ HasDerivAt (neighborShellRadial r) 0 (2 * r) ∧
      (∀ ρ : ℝ, r < ρ → ρ < 2 * r → 0 < neighborShellRadial r ρ) := by
    have hd : ∀ ρ : ℝ, HasDerivAt (neighborShellRadial r)
        (((ρ - r) ^ 2 * (2 * r - ρ) ^ 2 +
          2 * ρ * (ρ - r) * (2 * r - ρ) ^ 2 -
          2 * ρ * (ρ - r) ^ 2 * (2 * r - ρ)) / r ^ 9) ρ := by
      intro ρ
      unfold neighborShellRadial
      have h1 : HasDerivAt (fun x : ℝ => (x - r) ^ 2) (2 * (ρ - r)) ρ := by
        have := ((hasDerivAt_id ρ).sub_const r).pow 2
        refine this.congr_deriv ?_; simp only [id_eq]; norm_num
      have h2 : HasDerivAt (fun x : ℝ => (2 * r - x) ^ 2) (-2 * (2 * r - ρ)) ρ := by
        have := ((hasDerivAt_const ρ (2 * r)).sub (hasDerivAt_id ρ)).pow 2
        refine this.congr_deriv ?_; norm_num
      have h3 := (((hasDerivAt_id ρ).mul h1).mul h2).div_const (r ^ 9)
      refine h3.congr_deriv ?_; simp only [Pi.mul_apply, id_eq]; ring
    refine ⟨by simp [neighborShellRadial], by simp [neighborShellRadial],
      by simpa using hd r, by simpa using hd (2 * r), fun ρ h1 h2 => ?_⟩
    unfold neighborShellRadial
    have hρ : 0 < ρ := by linarith
    have ha : 0 < (ρ - r) ^ 2 := by nlinarith
    have hb : 0 < (2 * r - ρ) ^ 2 := by nlinarith
    positivity
  have hc2_int := thm92_part_c_int r hr
  have hnorm_w : Real.sqrt (hsNormSq (-(1 / (75 * r ^ 4)) • axisymTidalMat 1)) =
      Real.sqrt 6 / (75 * r ^ 4) := by
    rw [hsNormSq_smul3, (thm91_part_d 1 r 1 hr zero_lt_one le_rfl).2.2.2.1,
      show (-(1 / (75 * r ^ 4))) ^ 2 = (1 / (75 * r ^ 4)) ^ 2 by ring,
      Real.sqrt_mul (sq_nonneg _), Real.sqrt_sq (by positivity)]
    simp only [one_pow, mul_one]; ring
  -- (c3) Radial & angular L¹ integrals
  have hrad_L1 : (∫ ρ in r..(2 * r), neighborShellRadial r ρ * ρ ^ 2) = 33 / (280 * r) := by
    have heq : (fun ρ : ℝ => neighborShellRadial r ρ * ρ ^ 2) =
        fun ρ => (1 / r ^ 9) * (ρ ^ 7 + (-6 * r) * ρ ^ 6 + (13 * r ^ 2) * ρ ^ 5 +
          (-12 * r ^ 3) * ρ ^ 4 + (4 * r ^ 4) * ρ ^ 3) := by
      funext ρ; unfold neighborShellRadial; field_simp [hr_ne]; ring
    rw [heq, intervalIntegral.integral_const_mul]
    have h7 : Continuous (fun ρ : ℝ => ρ ^ 7) := by fun_prop
    have h6 : Continuous (fun ρ : ℝ => (-6 * r) * ρ ^ 6) := by fun_prop
    have h5 : Continuous (fun ρ : ℝ => (13 * r ^ 2) * ρ ^ 5) := by fun_prop
    have h4 : Continuous (fun ρ : ℝ => (-12 * r ^ 3) * ρ ^ 4) := by fun_prop
    have h3 : Continuous (fun ρ : ℝ => (4 * r ^ 4) * ρ ^ 3) := by fun_prop
    have s1 := cont_add_pt h7 h6
    have s2 := cont_add_pt s1 h5
    have s3 := cont_add_pt s2 h4
    rw [int_add_c s3 h3, int_add_c s2 h4, int_add_c s1 h5, int_add_c h7 h6]
    simp_rw [intervalIntegral.integral_const_mul]
    rw [int_pow_ab, int_pow_ab, int_pow_ab, int_pow_ab, int_pow_ab]
    norm_num
    field_simp [hr_ne]; ring
  have hang_L1 : (∫ μ in (-1 : ℝ)..1, |3 * μ ^ 2 - 1|) = 8 / (3 * Real.sqrt 3) := by
    set a := (1 : ℝ) / Real.sqrt 3
    have h3_pos : 0 < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
    have h3_sq : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
    have ha_pos : 0 < a := by positivity
    have ha_lt1 : a < 1 := by
      dsimp [a]; rw [div_lt_one h3_pos]
      have : (1 : ℝ) ^ 2 < Real.sqrt 3 ^ 2 := by rw [h3_sq]; norm_num
      nlinarith
    have ha_sq : a ^ 2 = 1 / 3 := by dsimp [a]; rw [div_pow, one_pow, h3_sq]
    have hi1 : IntervalIntegrable (fun μ : ℝ => |3 * μ ^ 2 - 1|) volume (-1) (-a) :=
      Continuous.intervalIntegrable (by fun_prop) _ _
    have hi2 : IntervalIntegrable (fun μ : ℝ => |3 * μ ^ 2 - 1|) volume (-a) a :=
      Continuous.intervalIntegrable (by fun_prop) _ _
    have hi3 : IntervalIntegrable (fun μ : ℝ => |3 * μ ^ 2 - 1|) volume a 1 :=
      Continuous.intervalIntegrable (by fun_prop) _ _
    rw [← intervalIntegral.integral_add_adjacent_intervals (hi1.trans hi2) hi3,
      ← intervalIntegral.integral_add_adjacent_intervals hi1 hi2]
    have hp_ab : ∀ u v : ℝ, ∫ μ in u..v, (3 * μ ^ 2 - 1) = (v ^ 3 - v) - (u ^ 3 - u) := by
      intro u v
      rw [int_sub_c (by fun_prop) continuous_const, intervalIntegral.integral_const_mul,
        int_pow_ab, intervalIntegral.integral_const, smul_eq_mul]
      norm_num; ring
    have hseg1 : ∫ μ in (-1 : ℝ)..(-a), |3 * μ ^ 2 - 1| = (2 / 3 : ℝ) * a := by
      have h1 : (∫ μ in (-1 : ℝ)..(-a), |3 * μ ^ 2 - 1|) = ∫ μ in (-1 : ℝ)..(-a), (3 * μ ^ 2 - 1) :=
        intervalIntegral.integral_congr (fun μ hμ => by
          rw [Set.uIcc_of_le (by linarith : (-1 : ℝ) ≤ -a)] at hμ
          have hnn : 0 ≤ 3 * μ ^ 2 - 1 := by nlinarith [hμ.2, ha_sq]
          exact abs_of_nonneg hnn)
      rw [h1, hp_ab]
      have ha3 : a ^ 3 = a / 3 := by rw [show a ^ 3 = a ^ 2 * a by ring, ha_sq]; ring
      linarith
    have hseg2 : ∫ μ in (-a)..a, |3 * μ ^ 2 - 1| = (4 / 3 : ℝ) * a := by
      have h1 : (∫ μ in (-a)..a, |3 * μ ^ 2 - 1|) = ∫ μ in (-a)..a, -(3 * μ ^ 2 - 1) :=
        intervalIntegral.integral_congr (fun μ hμ => by
          rw [Set.uIcc_of_le (by linarith : -a ≤ a)] at hμ
          have hnp : 3 * μ ^ 2 - 1 ≤ 0 := by nlinarith [hμ.1, hμ.2, ha_sq]
          exact abs_of_nonpos hnp)
      rw [h1, intervalIntegral.integral_neg, hp_ab]
      have ha3 : a ^ 3 = a / 3 := by rw [show a ^ 3 = a ^ 2 * a by ring, ha_sq]; ring
      linarith
    have hseg3 : ∫ μ in a..1, |3 * μ ^ 2 - 1| = (2 / 3 : ℝ) * a := by
      have h1 : (∫ μ in a..1, |3 * μ ^ 2 - 1|) = ∫ μ in a..1, (3 * μ ^ 2 - 1) :=
        intervalIntegral.integral_congr (fun μ hμ => by
          rw [Set.uIcc_of_le (by linarith : a ≤ 1)] at hμ
          have hnn : 0 ≤ 3 * μ ^ 2 - 1 := by nlinarith [hμ.1, ha_sq]
          exact abs_of_nonneg hnn)
      rw [h1, hp_ab]
      have ha3 : a ^ 3 = a / 3 := by rw [show a ^ 3 = a ^ 2 * a by ring, ha_sq]; ring
      linarith
    rw [hseg1, hseg2, hseg3]; dsimp [a]; ring
  have hNQ : (r * ∫ ρ in r..(2 * r), ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
      |neighborShellRadial r ρ * (3 * μ ^ 2 - 1)| * ρ ^ 2) = 22 * Real.pi / (35 * Real.sqrt 3) := by
    have hstep :
        (∫ ρ in r..(2 * r), ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          |neighborShellRadial r ρ * (3 * μ ^ 2 - 1)| * ρ ^ 2) =
        (∫ ρ in r..(2 * r), neighborShellRadial r ρ * ρ ^ 2) *
          ((∫ μ in (-1 : ℝ)..1, |3 * μ ^ 2 - 1|) * (2 * Real.pi)) := by
      rw [← intervalIntegral.integral_mul_const]
      refine intervalIntegral.integral_congr fun ρ hρ => ?_
      have hρnn : 0 ≤ neighborShellRadial r ρ := by
        rw [Set.uIcc_of_le (by linarith : r ≤ 2 * r)] at hρ
        unfold neighborShellRadial
        have hρ0 : 0 ≤ ρ := by linarith [hρ.1]
        positivity
      have hμ_eq :
          (∫ μ in (-1 : ℝ)..1, ∫ _φ in (0 : ℝ)..(2 * Real.pi),
            |neighborShellRadial r ρ * (3 * μ ^ 2 - 1)| * ρ ^ 2) =
          (neighborShellRadial r ρ * ρ ^ 2 * (2 * Real.pi)) *
            ∫ μ in (-1 : ℝ)..1, |3 * μ ^ 2 - 1| := by
        rw [← intervalIntegral.integral_const_mul]
        refine intervalIntegral.integral_congr fun μ _ => ?_
        rw [intervalIntegral.integral_const, smul_eq_mul, abs_mul, abs_of_nonneg hρnn]
        ring
      rw [hμ_eq]; ring
    rw [hstep, hrad_L1, hang_L1]
    have h3ne : Real.sqrt 3 ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr (by norm_num))
    field_simp [hr_ne, h3ne]; ring
  have heff : Real.sqrt (hsNormSq (-(1 / (75 * r ^ 4)) • axisymTidalMat 1)) /
      ((Real.sqrt 6 / (4 * Real.pi * r ^ 4)) * (22 * Real.pi / (35 * Real.sqrt 3))) =
      14 * Real.sqrt 3 / 165 := by
    rw [hnorm_w]
    have h6ne : Real.sqrt 6 ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr (by norm_num))
    have h3ne : Real.sqrt 3 ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr (by norm_num))
    field_simp [hpi, hr_ne, h6ne, h3ne]; ring
  have heff_lt : 14 * Real.sqrt 3 / 165 < 1 := by
    have h3_lt : Real.sqrt 3 < 2 := by
      have : Real.sqrt 3 ^ 2 < 2 ^ 2 := by rw [Real.sq_sqrt (by norm_num)]; norm_num
      nlinarith [Real.sqrt_nonneg 3]
    linarith
  -- (c4) Unnormalized raw witness
  have hraw : (∫ ρ in r..(2 * r), neighborShellRadialRaw r ρ / ρ) =
      r ^ 4 * (4 * Real.log 2 - 11 / 4) := by
    have hcongr : ∀ ρ ∈ Set.uIcc r (2 * r),
        neighborShellRadialRaw r ρ / ρ =
        (ρ ^ 3 + (-6 * r) * ρ ^ 2 + (13 * r ^ 2) * ρ + (-12 * r ^ 3) * (1 : ℝ)) +
          (4 * r ^ 4) * ρ⁻¹ := by
      intro ρ hρ
      have hρpos : 0 < ρ := by
        rw [Set.uIcc_of_le (by linarith : r ≤ 2 * r)] at hρ; linarith [hρ.1]
      unfold neighborShellRadialRaw
      field_simp [ne_of_gt hρpos]; ring
    rw [intervalIntegral.integral_congr hcongr]
    have hinv_int : IntervalIntegrable (fun ρ : ℝ => (4 * r ^ 4) * ρ⁻¹) volume r (2 * r) :=
      ContinuousOn.intervalIntegrable (fun ρ hρ => by
        rw [Set.uIcc_of_le (by linarith : r ≤ 2 * r)] at hρ
        exact continuousWithinAt_const.mul (continuousAt_inv₀ (by linarith [hρ.1])).continuousWithinAt)
    have hpoly_int : IntervalIntegrable
        (fun ρ : ℝ => ρ ^ 3 + (-6 * r) * ρ ^ 2 + (13 * r ^ 2) * ρ + (-12 * r ^ 3) * (1 : ℝ))
        volume r (2 * r) := Continuous.intervalIntegrable (by fun_prop) _ _
    rw [intervalIntegral.integral_add hpoly_int hinv_int, intervalIntegral.integral_const_mul]
    have hlog_eq : ∫ ρ in r..(2 * r), ρ⁻¹ = Real.log 2 := by
      have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
        (f := Real.log) (f' := fun ρ : ℝ => ρ⁻¹) (a := r) (b := 2 * r)
        (fun ρ hρ => by
          rw [Set.uIcc_of_le (by linarith : r ≤ 2 * r)] at hρ
          exact F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_log_pos (by linarith [hρ.1]))
        (ContinuousOn.intervalIntegrable (fun ρ hρ => by
          rw [Set.uIcc_of_le (by linarith : r ≤ 2 * r)] at hρ
          exact (continuousAt_inv₀ (by linarith [hρ.1])).continuousWithinAt))
      rw [hftc, Real.log_mul (by norm_num) hr_ne]; ring
    have h3 : Continuous (fun ρ : ℝ => ρ ^ 3) := by fun_prop
    have h2 : Continuous (fun ρ : ℝ => (-6 * r) * ρ ^ 2) := by fun_prop
    have h1 : Continuous (fun ρ : ℝ => (13 * r ^ 2) * ρ) := by fun_prop
    have h0 : Continuous (fun _ : ℝ => (-12 * r ^ 3) * (1 : ℝ)) := continuous_const
    have s1 := cont_add_pt h3 h2
    have s2 := cont_add_pt s1 h1
    rw [int_add_c s2 h0, int_add_c s1 h1, int_add_c h3 h2, hlog_eq]
    have hx1 : ∫ ρ in r..(2 * r), (13 * r ^ 2) * ρ = (13 * r ^ 2) * ((3 / 2 : ℝ) * r ^ 2) := by
      rw [intervalIntegral.integral_const_mul]
      have h := int_pow_ab r (2 * r) 1
      norm_num at h
      rw [h]; ring
    simp_rw [intervalIntegral.integral_const_mul]
    rw [intervalIntegral.integral_const, smul_eq_mul, int_pow_ab, int_pow_ab, hx1]
    ring
  have hraw_pos : 0 < r ^ 4 * (4 * Real.log 2 - 11 / 4) := by
    have hlog := log_two_gt_eleven_sixteenths
    have hr4 : 0 < r ^ 4 := pow_pos hr 4
    nlinarith
  refine ⟨hc1, ⟨hc2_int, hnorm_w, by rw [hnorm_w]; positivity⟩,
    ⟨hrad_L1, hang_L1, hNQ, heff, by positivity, heff_lt⟩, ⟨hraw, hraw_pos⟩⟩

private lemma thm92_part_d :
    (∀ (K : ℕ) (r P_ext : ℝ) (Pi_tot Pi_core Pi_ext : Mat3) (Pi_ann : ℕ → Mat3),
      0 < r → 0 ≤ P_ext →
      let R_out := (2 : ℝ) ^ K * r
      Pi_tot = Pi_core + (∑ k ∈ Finset.range K, Pi_ann k) + Pi_ext →
      hsNormSq Pi_ext ≤ (70 / R_out ^ 4) * P_ext ^ 2 →
      Real.sqrt (hsNormSq Pi_ext) ≤ (Real.sqrt 70 * P_ext / r ^ 2) * (1 / 4 : ℝ) ^ K ∧
      Real.sqrt (hsNormSq (Pi_tot - Pi_core)) ≤
        (∑ k ∈ Finset.range K, Real.sqrt (hsNormSq (Pi_ann k))) +
          (Real.sqrt 70 * P_ext / r ^ 2) * (1 / 4 : ℝ) ^ K) ∧
    (∀ (r P_ext P₀ : ℝ), 0 < r → 0 ≤ P_ext → 0 ≤ P₀ →
      Tendsto (fun K : ℕ => (Real.sqrt 70 * P_ext / r ^ 2) * (1 / 4 : ℝ) ^ K) atTop (nhds 0) ∧
      (∀ (K : ℕ) (Pi_ext : Mat3),
        let R_out := (2 : ℝ) ^ K * r
        hsNormSq Pi_ext ≤ (70 / R_out ^ 4) * (P₀ / R_out ^ 2) ^ 2 →
        Real.sqrt (hsNormSq Pi_ext) ≤ (Real.sqrt 70 * P₀ / r ^ 4) * (1 / 16 : ℝ) ^ K) ∧
      Tendsto (fun K : ℕ => (Real.sqrt 70 * P₀ / r ^ 4) * (1 / 16 : ℝ) ^ K) atTop (nhds 0)) := by
  constructor
  · intro K r P_ext Pi_tot Pi_core Pi_ext Pi_ann hr hP
    dsimp only
    intro htot hbd
    have hr_ne : r ≠ 0 := ne_of_gt hr
    have h2k : (2 : ℝ) ^ K ≠ 0 := by positivity
    have hrhs_eq : (70 / ((2 : ℝ) ^ K * r) ^ 4) * P_ext ^ 2 =
        ((Real.sqrt 70 * P_ext / r ^ 2) * (1 / 4 : ℝ) ^ K) ^ 2 := by
      have h70 : Real.sqrt 70 ^ 2 = 70 := Real.sq_sqrt (by norm_num)
      have h4k : ((1 / 4 : ℝ) ^ K) ^ 2 = ((2 : ℝ) ^ K)⁻¹ ^ 4 := by
        calc ((1 / 4 : ℝ) ^ K) ^ 2 = ((2 : ℝ)⁻¹ ^ 2) ^ (K * 2) := by rw [← pow_mul]; norm_num
          _ = ((2 : ℝ)⁻¹ ^ K) ^ 4 := by rw [← pow_mul, show 2 * (K * 2) = K * 4 by ring, pow_mul]
          _ = ((2 : ℝ) ^ K)⁻¹ ^ 4 := by rw [inv_pow]
      symm
      rw [mul_pow, div_pow, mul_pow, h70, h4k]
      field_simp [hr_ne, h2k]
    have hext : Real.sqrt (hsNormSq Pi_ext) ≤ (Real.sqrt 70 * P_ext / r ^ 2) * (1 / 4 : ℝ) ^ K := by
      rw [← Real.sqrt_sq (by positivity : 0 ≤ (Real.sqrt 70 * P_ext / r ^ 2) * (1 / 4 : ℝ) ^ K),
        ← hrhs_eq]
      exact Real.sqrt_le_sqrt hbd
    have hdiff : Pi_tot - Pi_core = (∑ k ∈ Finset.range K, Pi_ann k) + Pi_ext := by
      rw [htot]; abel
    have htri : Real.sqrt (hsNormSq (Pi_tot - Pi_core)) ≤
        (∑ k ∈ Finset.range K, Real.sqrt (hsNormSq (Pi_ann k))) +
          (Real.sqrt 70 * P_ext / r ^ 2) * (1 / 4 : ℝ) ^ K := by
      rw [hdiff]
      linarith [sqrt_hsNormSq_add_le (∑ k ∈ Finset.range K, Pi_ann k) Pi_ext,
        sqrt_hsNormSq_sum_range_le K Pi_ann, hext]
    exact ⟨hext, htri⟩
  · intro r P_ext P₀ hr hP hP₀
    have hr_ne : r ≠ 0 := ne_of_gt hr
    have ht4 : Tendsto (fun K : ℕ => (Real.sqrt 70 * P_ext / r ^ 2) * (1 / 4 : ℝ) ^ K)
        atTop (nhds 0) := by
      simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 4)
        (by norm_num : (1 / 4 : ℝ) < 1)).const_mul (Real.sqrt 70 * P_ext / r ^ 2)
    have ht16 : Tendsto (fun K : ℕ => (Real.sqrt 70 * P₀ / r ^ 4) * (1 / 16 : ℝ) ^ K)
        atTop (nhds 0) := by
      simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 16)
        (by norm_num : (1 / 16 : ℝ) < 1)).const_mul (Real.sqrt 70 * P₀ / r ^ 4)
    refine ⟨ht4, fun K Pi_ext hbd => ?_, ht16⟩
    have h2k : (2 : ℝ) ^ K ≠ 0 := by positivity
    have hrhs_eq : (70 / ((2 : ℝ) ^ K * r) ^ 4) * (P₀ / ((2 : ℝ) ^ K * r) ^ 2) ^ 2 =
        ((Real.sqrt 70 * P₀ / r ^ 4) * (1 / 16 : ℝ) ^ K) ^ 2 := by
      have h70 : Real.sqrt 70 ^ 2 = 70 := Real.sq_sqrt (by norm_num)
      have h16k : ((1 / 16 : ℝ) ^ K) ^ 2 = ((2 : ℝ) ^ K)⁻¹ ^ 8 := by
        calc ((1 / 16 : ℝ) ^ K) ^ 2 = ((2 : ℝ)⁻¹ ^ 4) ^ (K * 2) := by rw [← pow_mul]; norm_num
          _ = ((2 : ℝ)⁻¹ ^ K) ^ 8 := by rw [← pow_mul, show 4 * (K * 2) = K * 8 by ring, pow_mul]
          _ = ((2 : ℝ) ^ K)⁻¹ ^ 8 := by rw [inv_pow]
      symm
      rw [mul_pow, div_pow, mul_pow, h70, h16k]
      field_simp [hr_ne, h2k]
    rw [← Real.sqrt_sq (by positivity : 0 ≤ (Real.sqrt 70 * P₀ / r ^ 4) * (1 / 16 : ℝ) ^ K),
      ← hrhs_eq]
    exact Real.sqrt_le_sqrt hbd

/-- **Theorem 92 (`dyadic_annulus_tidal_screening_and_neighbor_shell_dominance`):**
Exact Newtonian quadrupole and 4th-order velocity-quadratic dipolar tidal kernels, finite
dyadic-tower geometric screening (`4⁻ᵏ`, `8⁻ᵏ`, `16⁻ᵏ`), neighbor-shell `A₀` dominance and
explicit attainment witness, and chart-local far-field decoupling (zero `p(∞) = 0`):
- **(a)** Exact `HasDerivAt` derivation of `K(y) = ∇²(1/(4π|y|))` (`√6/(4π|y|³)`, `O(3)`-equivariant)
  and `H(y):(u⊗u) = (u·∇)² K(y)` with exact degree-4 polynomial Frobenius norm, both SOS gaps,
  sharp two-sided envelope `[√14/(π|y|⁵), 3√6/(π|y|⁵)] |u|²`, and explicit attainment witnesses;
- **(b)** Pointwise `|2 Q| ≤ ‖A‖_F²`, finite geometric sums & neighbor-shell dominance (`> 3/4`,
  `> 7/8`, `> 15/16`), Frobenius triangle inequality, and exact dyadic tower screening bounds;
- **(c)** Explicit `C¹` compactly supported neighbor-shell witness on `A₀ = [r, 2r]` with exact
  3D annular tidal integral `-(1/(75 r⁴)) diag(-1, -1, 2)`, `N_Q(0) = 22π/(35√3)`, efficiency
  `14√3/165 ∈ (0, 1)`, and raw `4 log 2 - 11/4 > 0` witness;
- **(d)** Finite-tower boundary-vs-annulus split and `4⁻ᴷ` / `16⁻ᴷ` far-field decoupling limits. -/
theorem dyadic_annulus_tidal_screening_and_neighbor_shell_dominance :
    -- Part 92(a): Newtonian quadrupole & 4th-order dipolar kernels (HasDerivAt + sharp SOS bounds)
    ((∀ (y : Vec3), 0 < vecSqNorm y →
        let r := Real.sqrt (vecSqNorm y)
        (∀ i j : Fin 3,
          HasDerivAt (fun s : ℝ => (4 * Real.pi * Real.sqrt (vecSqNorm (y + s • stdBasis3 i)))⁻¹)
            (-y i / (4 * Real.pi * r ^ 3)) (0 : ℝ) ∧
          HasDerivAt
            (fun s : ℝ => -((y + s • stdBasis3 j) i) /
              (4 * Real.pi * (Real.sqrt (vecSqNorm (y + s • stdBasis3 j))) ^ 3))
            (newtonQuadKernel y i j) (0 : ℝ)) ∧
        (newtonQuadKernel y)ᵀ = newtonQuadKernel y ∧
        (newtonQuadKernel y).trace = 0 ∧
        hsNormSq (newtonQuadKernel y) = 6 / (16 * Real.pi ^ 2 * r ^ 6) ∧
        Real.sqrt (hsNormSq (newtonQuadKernel y)) = Real.sqrt 6 / (4 * Real.pi * r ^ 3) ∧
        (∀ R : Mat3, Rᵀ * R = 1 → newtonQuadKernel (R *ᵥ y) = R * newtonQuadKernel y * Rᵀ)) ∧
      ((∀ (y u : Vec3), 0 < vecSqNorm y →
          let r2 := vecSqNorm y
          let r := Real.sqrt r2
          let yu := vecDot y u
          let u2 := vecSqNorm u
          (∀ i j : Fin 3,
            HasDerivAt (fun τ : ℝ => newtonQuadKernel (y + τ • u) i j) (dipolarFirstDeriv y u i j) (0 : ℝ) ∧
            HasDerivAt (fun τ : ℝ => dipolarFirstDeriv (y + τ • u) u i j) (dipolarVelKernel y u i j) (0 : ℝ) ∧
            (∀ τ : ℝ, 0 < vecSqNorm (y + τ • u) →
              HasDerivAt (fun s : ℝ => newtonQuadKernel (y + s • u) i j)
                (dipolarFirstDeriv (y + τ • u) u i j) τ)) ∧
          (dipolarVelKernel y u)ᵀ = dipolarVelKernel y u ∧
          (dipolarVelKernel y u).trace = 0 ∧
          hsNormSq (dipolarVelKernel y u) =
            (810 * yu ^ 4 - 180 * r2 * u2 * yu ^ 2 + 234 * r2 ^ 2 * u2 ^ 2) /
              (16 * Real.pi ^ 2 * r ^ 14) ∧
          864 * u2 ^ 2 / (16 * Real.pi ^ 2 * r ^ 10) - hsNormSq (dipolarVelKernel y u) =
            90 * (r2 * u2 - yu ^ 2) * (7 * r2 * u2 + 9 * yu ^ 2) / (16 * Real.pi ^ 2 * r ^ 14) ∧
          hsNormSq (dipolarVelKernel y u) - 224 * u2 ^ 2 / (16 * Real.pi ^ 2 * r ^ 10) =
            10 * (9 * yu ^ 2 - r2 * u2) ^ 2 / (16 * Real.pi ^ 2 * r ^ 14) ∧
          Real.sqrt 14 / (Real.pi * r ^ 5) * u2 ≤ Real.sqrt (hsNormSq (dipolarVelKernel y u)) ∧
          Real.sqrt (hsNormSq (dipolarVelKernel y u)) ≤ 3 * Real.sqrt 6 / (Real.pi * r ^ 5) * u2) ∧
        (∀ (r U : ℝ), 0 < r →
          let y : Vec3 := ![0, 0, r]
          let u_up : Vec3 := ![0, 0, U]
          let u_lo : Vec3 := ![Real.sqrt 8 * U, 0, U]
          dipolarVelKernel y u_up = (3 * U ^ 2 / (Real.pi * r ^ 5)) • axisymTidalMat 1 ∧
          Real.sqrt (hsNormSq (dipolarVelKernel y u_up)) =
            3 * Real.sqrt 6 / (Real.pi * r ^ 5) * vecSqNorm u_up ∧
          Real.sqrt (hsNormSq (dipolarVelKernel y u_lo)) =
            Real.sqrt 14 / (Real.pi * r ^ 5) * vecSqNorm u_lo))) ∧
    -- Part 92(b): Dyadic geometric screening (4⁻ᵏ, 8⁻ᵏ, 16⁻ᵏ) & neighbor-shell A₀ dominance
    ((∀ A : Mat3, A.trace = 0 → |2 * invQ A| ≤ hsNormSq A) ∧
      (∀ K : ℕ, 1 ≤ K →
        let S4 := ∑ k ∈ Finset.range K, (1 / 4 : ℝ) ^ k
        let S8 := ∑ k ∈ Finset.range K, (1 / 8 : ℝ) ^ k
        let S16 := ∑ k ∈ Finset.range K, (1 / 16 : ℝ) ^ k
        S4 = (4 / 3 : ℝ) * (1 - (1 / 4 : ℝ) ^ K) ∧ S4 < 4 / 3 ∧ 3 / 4 < 1 / S4 ∧
        S8 = (8 / 7 : ℝ) * (1 - (1 / 8 : ℝ) ^ K) ∧ S8 < 8 / 7 ∧ 7 / 8 < 1 / S8 ∧
        S16 = (16 / 15 : ℝ) * (1 - (1 / 16 : ℝ) ^ K) ∧ S16 < 16 / 15 ∧ 15 / 16 < 1 / S16) ∧
      (∀ (r : ℝ) (K : ℕ) (Pi_ann : ℕ → Mat3), 0 < r → 1 ≤ K →
        let Rk : ℕ → ℝ := fun k => (2 : ℝ) ^ k * r
        Real.sqrt (hsNormSq (∑ k ∈ Finset.range K, Pi_ann k)) ≤
          ∑ k ∈ Finset.range K, Real.sqrt (hsNormSq (Pi_ann k)) ∧
        (∀ M_Q : ℝ, 0 < M_Q →
          (∀ k < K, Real.sqrt (hsNormSq (Pi_ann k)) ≤
            (Real.sqrt 6 / (4 * Real.pi * (Rk k) ^ 3)) * (Rk k * M_Q)) →
          (∀ k < K, Real.sqrt (hsNormSq (Pi_ann k)) ≤
            (Real.sqrt 6 / (4 * Real.pi)) * (M_Q / r ^ 2) * (1 / 4 : ℝ) ^ k) ∧
          Real.sqrt (hsNormSq (∑ k ∈ Finset.range K, Pi_ann k)) ≤
            (Real.sqrt 6 / (3 * Real.pi)) * (M_Q / r ^ 2) * (1 - (1 / 4 : ℝ) ^ K) ∧
          Real.sqrt (hsNormSq (∑ k ∈ Finset.range K, Pi_ann k)) <
            (Real.sqrt 6 / (3 * Real.pi)) * (M_Q / r ^ 2)) ∧
        (∀ E_Q : ℝ, 0 < E_Q →
          (∀ k < K, Real.sqrt (hsNormSq (Pi_ann k)) ≤
            (Real.sqrt 6 / (4 * Real.pi * (Rk k) ^ 3)) * E_Q) →
          (∀ k < K, Real.sqrt (hsNormSq (Pi_ann k)) ≤
            (Real.sqrt 6 / (4 * Real.pi)) * (E_Q / r ^ 3) * (1 / 8 : ℝ) ^ k) ∧
          Real.sqrt (hsNormSq (∑ k ∈ Finset.range K, Pi_ann k)) ≤
            (2 * Real.sqrt 6 / (7 * Real.pi)) * (E_Q / r ^ 3) * (1 - (1 / 8 : ℝ) ^ K) ∧
          Real.sqrt (hsNormSq (∑ k ∈ Finset.range K, Pi_ann k)) <
            (2 * Real.sqrt 6 / (7 * Real.pi)) * (E_Q / r ^ 3)) ∧
        (∀ A₀ : ℝ, 0 < A₀ →
          (∀ k < K, Real.sqrt (hsNormSq (Pi_ann k)) ≤
            (3 * Real.sqrt 6 / (Real.pi * (Rk k) ^ 5)) * (Rk k * A₀)) →
          (∀ k < K, Real.sqrt (hsNormSq (Pi_ann k)) ≤
            (3 * Real.sqrt 6 / Real.pi) * (A₀ / r ^ 4) * (1 / 16 : ℝ) ^ k) ∧
          Real.sqrt (hsNormSq (∑ k ∈ Finset.range K, Pi_ann k)) ≤
            dipolarTowerConst * (A₀ / r ^ 4) * (1 - (1 / 16 : ℝ) ^ K) ∧
          Real.sqrt (hsNormSq (∑ k ∈ Finset.range K, Pi_ann k)) <
            dipolarTowerConst * (A₀ / r ^ 4)) ∧
        (∀ N_Q : ℝ, 0 < N_Q →
          (∀ k < K, Real.sqrt (hsNormSq (Pi_ann k)) ≤
            (Real.sqrt 6 / (4 * Real.pi * (Rk k) ^ 3)) * (N_Q / Rk k)) →
          (∀ k < K, Real.sqrt (hsNormSq (Pi_ann k)) ≤
            (Real.sqrt 6 / (4 * Real.pi)) * (N_Q / r ^ 4) * (1 / 16 : ℝ) ^ k) ∧
          Real.sqrt (hsNormSq (∑ k ∈ Finset.range K, Pi_ann k)) ≤
            (4 * Real.sqrt 6 / (15 * Real.pi)) * (N_Q / r ^ 4) * (1 - (1 / 16 : ℝ) ^ K) ∧
          Real.sqrt (hsNormSq (∑ k ∈ Finset.range K, Pi_ann k)) <
            (4 * Real.sqrt 6 / (15 * Real.pi)) * (N_Q / r ^ 4)))) ∧
    -- Part 92(c): Explicit compactly supported neighbor-shell A₀ witness
    (∀ r : ℝ, 0 < r →
      let y : ℝ → ℝ → ℝ → Vec3 := fun ρ μ φ =>
        ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ,
          ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ,
          ρ * μ]
      let f_r : ℝ → ℝ → ℝ := fun ρ μ => neighborShellRadial r ρ * (3 * μ ^ 2 - 1)
      let Pi_w : Mat3 := -(1 / (75 * r ^ 4)) • axisymTidalMat 1
      (neighborShellRadial r r = 0 ∧
       neighborShellRadial r (2 * r) = 0 ∧
       HasDerivAt (neighborShellRadial r) 0 r ∧
       HasDerivAt (neighborShellRadial r) 0 (2 * r) ∧
       (∀ ρ : ℝ, r < ρ → ρ < 2 * r → 0 < neighborShellRadial r ρ)) ∧
      ((∀ i j : Fin 3,
        -(∫ ρ in r..(2 * r), ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
            newtonQuadKernel (y ρ μ φ) i j * f_r ρ μ * ρ ^ 2) = Pi_w i j) ∧
       Real.sqrt (hsNormSq Pi_w) = Real.sqrt 6 / (75 * r ^ 4) ∧
       0 < Real.sqrt (hsNormSq Pi_w)) ∧
      ((∫ ρ in r..(2 * r), neighborShellRadial r ρ * ρ ^ 2) = 33 / (280 * r) ∧
       (∫ μ in (-1 : ℝ)..1, |3 * μ ^ 2 - 1|) = 8 / (3 * Real.sqrt 3) ∧
       (r * ∫ ρ in r..(2 * r), ∫ μ in (-1 : ℝ)..1, ∫ _φ in (0 : ℝ)..(2 * Real.pi),
          |f_r ρ μ| * ρ ^ 2) = 22 * Real.pi / (35 * Real.sqrt 3) ∧
       Real.sqrt (hsNormSq Pi_w) /
          ((Real.sqrt 6 / (4 * Real.pi * r ^ 4)) * (22 * Real.pi / (35 * Real.sqrt 3))) =
          14 * Real.sqrt 3 / 165 ∧
       0 < 14 * Real.sqrt 3 / 165 ∧ 14 * Real.sqrt 3 / 165 < 1) ∧
      ((∫ ρ in r..(2 * r), neighborShellRadialRaw r ρ / ρ) = r ^ 4 * (4 * Real.log 2 - 11 / 4) ∧
       0 < r ^ 4 * (4 * Real.log 2 - 11 / 4))) ∧
    -- Part 92(d): Exact boundary-vs-annulus split & far-field decoupling (zero p(∞) = 0)
    ((∀ (K : ℕ) (r P_ext : ℝ) (Pi_tot Pi_core Pi_ext : Mat3) (Pi_ann : ℕ → Mat3),
        0 < r → 0 ≤ P_ext →
        let R_out := (2 : ℝ) ^ K * r
        Pi_tot = Pi_core + (∑ k ∈ Finset.range K, Pi_ann k) + Pi_ext →
        hsNormSq Pi_ext ≤ (70 / R_out ^ 4) * P_ext ^ 2 →
        Real.sqrt (hsNormSq Pi_ext) ≤ (Real.sqrt 70 * P_ext / r ^ 2) * (1 / 4 : ℝ) ^ K ∧
        Real.sqrt (hsNormSq (Pi_tot - Pi_core)) ≤
          (∑ k ∈ Finset.range K, Real.sqrt (hsNormSq (Pi_ann k))) +
            (Real.sqrt 70 * P_ext / r ^ 2) * (1 / 4 : ℝ) ^ K) ∧
      (∀ (r P_ext P₀ : ℝ), 0 < r → 0 ≤ P_ext → 0 ≤ P₀ →
        Tendsto (fun K : ℕ => (Real.sqrt 70 * P_ext / r ^ 2) * (1 / 4 : ℝ) ^ K) atTop (nhds 0) ∧
        (∀ (K : ℕ) (Pi_ext : Mat3),
          let R_out := (2 : ℝ) ^ K * r
          hsNormSq Pi_ext ≤ (70 / R_out ^ 4) * (P₀ / R_out ^ 2) ^ 2 →
          Real.sqrt (hsNormSq Pi_ext) ≤ (Real.sqrt 70 * P₀ / r ^ 4) * (1 / 16 : ℝ) ^ K) ∧
        Tendsto (fun K : ℕ => (Real.sqrt 70 * P₀ / r ^ 4) * (1 / 16 : ℝ) ^ K) atTop (nhds 0))) :=
  ⟨⟨fun y hy => ⟨fun i j => thm92_part_a1 y hy i j, thm92_part_a2 y hy⟩, thm92_part_a3⟩,
    thm92_part_b, thm92_part_c, thm92_part_d⟩

-- ============================================================================
-- Section 3: Theorem 93 — CKN Local Cocycle & Campanato–Morrey Regularity Dichotomy
-- ============================================================================

private lemma rpow32_nonneg {x : ℝ} (hx : 0 ≤ x) : 0 ≤ rpow32 x :=
  mul_nonneg hx (Real.sqrt_nonneg x)

private lemma rpow32_mono {x y : ℝ} (hx : 0 ≤ x) (hxy : x ≤ y) : rpow32 x ≤ rpow32 y :=
  mul_le_mul hxy (Real.sqrt_le_sqrt hxy) (Real.sqrt_nonneg x) (le_trans hx hxy)

private lemma rpow32_mul {a b : ℝ} (ha : 0 ≤ a) (_hb : 0 ≤ b) :
    rpow32 (a * b) = rpow32 a * rpow32 b := by
  unfold rpow32
  rw [Real.sqrt_mul ha]; ring

private lemma sqrt_pow_nonneg {x : ℝ} (hx : 0 ≤ x) (n : ℕ) :
    Real.sqrt (x ^ n) = (Real.sqrt x) ^ n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, pow_succ, Real.sqrt_mul (pow_nonneg hx n), ih]

private lemma rpow32_convex {w a b : ℝ} (hw0 : 0 ≤ w) (hw1 : w ≤ 1) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    rpow32 (w * a + (1 - w) * b) ≤ w * rpow32 a + (1 - w) * rpow32 b := by
  set x := Real.sqrt a
  set y := Real.sqrt b
  have hx : 0 ≤ x := Real.sqrt_nonneg a
  have hy : 0 ≤ y := Real.sqrt_nonneg b
  have ha_eq : a = x ^ 2 := (Real.sq_sqrt ha).symm
  have hb_eq : b = y ^ 2 := (Real.sq_sqrt hb).symm
  have hwa : 0 ≤ w * a + (1 - w) * b := by nlinarith
  have hLHS_nn : 0 ≤ rpow32 (w * a + (1 - w) * b) := rpow32_nonneg hwa
  have hRHS_nn : 0 ≤ w * rpow32 a + (1 - w) * rpow32 b := by
    have h1 := rpow32_nonneg ha
    have h2 := rpow32_nonneg hb
    nlinarith
  have hLHS_sq : (rpow32 (w * a + (1 - w) * b)) ^ 2 = (w * x ^ 2 + (1 - w) * y ^ 2) ^ 3 := by
    unfold rpow32
    rw [mul_pow, Real.sq_sqrt hwa, ha_eq, hb_eq]; ring
  have hRHS_eq : w * rpow32 a + (1 - w) * rpow32 b = w * x ^ 3 + (1 - w) * y ^ 3 := by
    unfold rpow32
    change w * (a * x) + (1 - w) * (b * y) = _
    rw [ha_eq, hb_eq]; ring
  have hdiff : (w * x ^ 3 + (1 - w) * y ^ 3) ^ 2 - (w * x ^ 2 + (1 - w) * y ^ 2) ^ 3 =
      w * (1 - w) * (x - y) ^ 2 *
        (w * x ^ 2 * (x ^ 2 + 2 * x * y) + (1 - w) * y ^ 2 * (y ^ 2 + 2 * x * y)) := by ring
  have hgap_nn : 0 ≤ (w * x ^ 3 + (1 - w) * y ^ 3) ^ 2 - (w * x ^ 2 + (1 - w) * y ^ 2) ^ 3 := by
    rw [hdiff]
    have h1 : 0 ≤ 1 - w := by linarith
    have h2 : 0 ≤ w * x ^ 2 * (x ^ 2 + 2 * x * y) := by positivity
    have h3 : 0 ≤ (1 - w) * y ^ 2 * (y ^ 2 + 2 * x * y) := by positivity
    positivity
  have hsq : (rpow32 (w * a + (1 - w) * b)) ^ 2 ≤ (w * rpow32 a + (1 - w) * rpow32 b) ^ 2 := by
    rw [hLHS_sq, hRHS_eq]; linarith
  nlinarith

private lemma thm93_part_a :
    -- (a1) Explicit C² quintic Hermite cutoff bounds on [1, 2]
    ((∀ s : ℝ,
        HasDerivAt cknCutoffStep (cknCutoffStepDeriv s) s ∧
        HasDerivAt cknCutoffStepDeriv (cknCutoffStepDeriv2 s) s) ∧
      cknCutoffStep 1 = 1 ∧ cknCutoffStep 2 = 0 ∧
      cknCutoffStepDeriv 1 = 0 ∧ cknCutoffStepDeriv 2 = 0 ∧
      cknCutoffStepDeriv2 1 = 0 ∧ cknCutoffStepDeriv2 2 = 0 ∧
      (∀ s ∈ Set.Icc (1 : ℝ) 2,
        0 ≤ cknCutoffStep s ∧ cknCutoffStep s ≤ 1 ∧
        |cknCutoffStepDeriv s| ≤ 15 / 8 ∧
        |cknCutoffStepDeriv2 s| ≤ 6) ∧
      |cknCutoffStepDeriv (3 / 2)| = 15 / 8) ∧
    -- (a2) Exact pointwise time-dependent CKN energy-flux cocycle PDE identity (p_loc + p_harm split)
    ((∀ (ν φ φ_t lapφ p_loc p_harm : ℝ) (u u_t gradφ gradP lapU : Vec3) (A : Mat3),
        A.trace = 0 →
        (∀ i : Fin 3, u_t i + (A *ᵥ u) i + gradP i = ν * lapU i) →
        let E := (1 / 2 : ℝ) * vecSqNorm u
        let gradE := Aᵀ *ᵥ u
        let lapE := vecDot u lapU + hsNormSq A
        let div_flux := φ * (vecDot u gradE + vecDot u gradP) +
          (E + p_loc + p_harm) * vecDot u gradφ + ν * (E * lapφ - φ * lapE)
        (φ_t * E + φ * vecDot u u_t) + ν * φ * hsNormSq A + div_flux =
          E * (φ_t + ν * lapφ) + (E + p_loc + p_harm) * vecDot u gradφ) ∧
      (∀ (φ : ℝ → ℝ) (u : ℝ → Vec3) (t φ_t : ℝ) (u_t : Vec3),
        HasDerivAt φ φ_t t →
        (∀ i : Fin 3, HasDerivAt (fun τ => u τ i) (u_t i) t) →
        HasDerivAt (fun τ => φ τ * ((1 / 2 : ℝ) * vecSqNorm (u τ)))
          (φ_t * ((1 / 2 : ℝ) * vecSqNorm (u t)) + φ t * vecDot (u t) u_t) t)) ∧
    -- (a3) Young (3, 3/2), concentric Q_{2r} Hölder constant 16, & chart-local CKN energy inequality
    ((∀ a b : ℝ, 0 ≤ a → 0 ≤ b → a * b ≤ (1 / 3 : ℝ) * a ^ 3 + (2 / 3 : ℝ) * rpow32 b) ∧
      (∀ (r I_2 I_3 : ℝ), 0 < r → 0 ≤ I_2 → 0 ≤ I_3 →
        I_2 ^ 3 ≤ (256 * r ^ 5) * I_3 ^ 2 →
        let C_2r := ((2 * r)⁻¹) ^ 2 * I_3
        (I_2 / r ^ 3) ^ 3 ≤ 16 ^ 3 * C_2r ^ 2 ∧
        I_2 / r ^ 3 ≤ 16 * C_2r ^ (2 / 3 : ℝ)) ∧
      (∀ (r ν c_φ C_1 A_r E_r I_2 I_3 I_wloc I_wharm I_ploc I_pharm : ℝ),
        0 < r → 0 ≤ ν → 0 ≤ c_φ → 0 ≤ C_1 →
        0 ≤ I_2 → 0 ≤ I_3 → 0 ≤ I_ploc → 0 ≤ I_pharm →
        I_2 ^ 3 ≤ (256 * r ^ 5) * I_3 ^ 2 →
        I_wloc ≤ (1 / 3 : ℝ) * I_3 + (2 / 3 : ℝ) * I_ploc →
        I_wharm ≤ (1 / 3 : ℝ) * I_3 + (2 / 3 : ℝ) * I_pharm →
        let C_2r := ((2 * r)⁻¹) ^ 2 * I_3
        let D_loc2r := ((2 * r)⁻¹) ^ 2 * I_ploc
        let D_harm2r := ((2 * r)⁻¹) ^ 2 * I_pharm
        (1 / 2 : ℝ) * A_r + ν * E_r ≤
          c_φ * (I_2 / r ^ 3) + 2 * C_1 * C_2r + (C_1 / r ^ 2) * (I_wloc + I_wharm) →
        (1 / 2 : ℝ) * A_r + ν * E_r ≤
          16 * c_φ * C_2r ^ (2 / 3 : ℝ) + (14 / 3 : ℝ) * C_1 * C_2r +
            (8 / 3 : ℝ) * C_1 * (D_loc2r + D_harm2r))) := by
  refine ⟨?_, ?_, ?_⟩
  · -- (a1) Quintic Hermite cutoff
    refine ⟨fun s => ⟨?_, ?_⟩,
      by norm_num [cknCutoffStep], by norm_num [cknCutoffStep],
      by norm_num [cknCutoffStepDeriv], by norm_num [cknCutoffStepDeriv],
      by norm_num [cknCutoffStepDeriv2], by norm_num [cknCutoffStepDeriv2],
      fun s hs => ?_, by norm_num [cknCutoffStepDeriv]⟩
    · unfold cknCutoffStep cknCutoffStepDeriv
      have h1 : HasDerivAt (fun x : ℝ => x - 1) 1 s := (hasDerivAt_id s).sub_const 1
      have h := (((hasDerivAt_const s (1 : ℝ)).sub ((h1.pow 3).const_mul 10)).add
        ((h1.pow 4).const_mul 15)).sub ((h1.pow 5).const_mul 6)
      refine h.congr_deriv ?_; norm_num; ring
    · unfold cknCutoffStepDeriv cknCutoffStepDeriv2
      have h1 : HasDerivAt (fun x : ℝ => (x - 1) ^ 2) (2 * (s - 1)) s := by
        have := ((hasDerivAt_id s).sub_const 1).pow 2
        refine this.congr_deriv ?_; simp only [id_eq]; norm_num
      have h2 : HasDerivAt (fun x : ℝ => (2 - x) ^ 2) (-2 * (2 - s)) s := by
        have := ((hasDerivAt_const s (2 : ℝ)).sub (hasDerivAt_id s)).pow 2
        refine this.congr_deriv ?_; norm_num
      have h := (h1.const_mul (-30 : ℝ)).mul h2
      refine h.congr_deriv ?_; ring
    · have hs1 : 0 ≤ s - 1 := by linarith [hs.1]
      have hs2 : 0 ≤ 2 - s := by linarith [hs.2]
      set t := s - 1
      set u := t * (1 - t)
      have ht0 : 0 ≤ t := hs1
      have ht1 : 0 ≤ 1 - t := by dsimp [t]; linarith [hs.2]
      have hu0 : 0 ≤ u := mul_nonneg ht0 ht1
      have hu1 : u ≤ 1 / 4 := by dsimp [u]; nlinarith [sq_nonneg (t - 1 / 2)]
      have hfac0 : cknCutoffStep s = (1 - t) ^ 3 * (1 + 3 * t + 6 * t ^ 2) := by
        unfold cknCutoffStep; dsimp [t]; ring
      have hfac1 : 1 - cknCutoffStep s = t ^ 3 * (1 + 3 * (1 - t) + 6 * (1 - t) ^ 2) := by
        unfold cknCutoffStep; dsimp [t]; ring
      have hd1 : cknCutoffStepDeriv s = -30 * u ^ 2 := by
        unfold cknCutoffStepDeriv; dsimp [u, t]; ring
      have hd2_sq : 36 - (cknCutoffStepDeriv2 s) ^ 2 =
          (8 / 3 : ℝ) + (100 / 3 : ℝ) * (6 * u - 1) ^ 2 * (12 * u + 1) := by
        unfold cknCutoffStepDeriv2; dsimp [u, t]; ring
      refine ⟨by rw [hfac0]; positivity,
        by have : 0 ≤ 1 - cknCutoffStep s := by rw [hfac1]; positivity
           linarith,
        by rw [hd1, abs_le]; constructor <;> nlinarith,
        by rw [abs_le]
           have hpos : 0 ≤ 36 - (cknCutoffStepDeriv2 s) ^ 2 := by rw [hd2_sq]; positivity
           constructor <;> nlinarith⟩
  · -- (a2) CKN energy-flux cocycle identity & HasDerivAt
    constructor
    · intro ν φ φ_t lapφ p_loc p_harm u u_t gradφ gradP lapU A _hTr hNS
      dsimp only
      have hdot_sym : vecDot u (Aᵀ *ᵥ u) = vecDot u (A *ᵥ u) := by
        simp only [vecDot, Matrix.mulVec, dotProduct, Matrix.transpose_apply, Fin.sum_univ_three]
        ring
      have hns_dot : vecDot u u_t + vecDot u (A *ᵥ u) + vecDot u gradP = ν * vecDot u lapU := by
        simp only [vecDot, Fin.sum_univ_three]
        linear_combination u 0 * hNS 0 + u 1 * hNS 1 + u 2 * hNS 2
      linear_combination φ * hns_dot + φ * hdot_sym
    · intro φ u t φ_t u_t hφ hu
      have hnorm : HasDerivAt (fun τ => (1 / 2 : ℝ) * vecSqNorm (u τ)) (vecDot (u t) u_t) t := by
        have heq : (fun τ => (1 / 2 : ℝ) * vecSqNorm (u τ)) =
            fun τ => (1 / 2 : ℝ) * ((u τ 0) ^ 2 + (u τ 1) ^ 2 + (u τ 2) ^ 2) := by
          funext τ; simp [vecSqNorm, Fin.sum_univ_three]
        rw [heq]
        have h := ((((hu 0).pow 2).add ((hu 1).pow 2)).add ((hu 2).pow 2)).const_mul (1 / 2 : ℝ)
        refine h.congr_deriv ?_
        simp only [vecDot, Fin.sum_univ_three]; norm_num; ring
      exact hφ.mul hnorm
  · -- (a3) Young (3, 3/2), concentric Hölder 16, & CKN energy inequality
    have hholder : ∀ (r I_2 I_3 : ℝ), 0 < r → 0 ≤ I_2 → 0 ≤ I_3 →
        I_2 ^ 3 ≤ (256 * r ^ 5) * I_3 ^ 2 →
        let C_2r := ((2 * r)⁻¹) ^ 2 * I_3
        (I_2 / r ^ 3) ^ 3 ≤ 16 ^ 3 * C_2r ^ 2 ∧
        I_2 / r ^ 3 ≤ 16 * C_2r ^ (2 / 3 : ℝ) := by
      intro r I_2 I_3 hr hI2 hI3 hbd
      dsimp only
      have hr_ne : r ≠ 0 := ne_of_gt hr
      have hC_nn : 0 ≤ ((2 * r)⁻¹) ^ 2 * I_3 := by positivity
      have hcube : (I_2 / r ^ 3) ^ 3 ≤ 16 ^ 3 * (((2 * r)⁻¹) ^ 2 * I_3) ^ 2 := by
        have hrhs : 16 ^ 3 * (((2 * r)⁻¹) ^ 2 * I_3) ^ 2 = (256 * r ^ 5) * I_3 ^ 2 / r ^ 9 := by
          field_simp [hr_ne]; ring
        rw [div_pow, show (r ^ 3) ^ 3 = r ^ 9 by ring, hrhs]
        exact div_le_div_of_nonneg_right hbd (by positivity)
      have hlin : I_2 / r ^ 3 ≤ 16 * (((2 * r)⁻¹) ^ 2 * I_3) ^ (2 / 3 : ℝ) := by
        have hlhs_nn : 0 ≤ I_2 / r ^ 3 := by positivity
        have h1 := Real.rpow_le_rpow (pow_nonneg hlhs_nn 3) hcube (by norm_num : (0 : ℝ) ≤ 1 / 3)
        have hL : ((I_2 / r ^ 3) ^ 3) ^ (1 / 3 : ℝ) = I_2 / r ^ 3 := by
          rw [← Real.rpow_natCast, ← Real.rpow_mul hlhs_nn]; norm_num
        have hR : (16 ^ 3 * (((2 * r)⁻¹) ^ 2 * I_3) ^ 2) ^ (1 / 3 : ℝ) =
            16 * (((2 * r)⁻¹) ^ 2 * I_3) ^ (2 / 3 : ℝ) := by
          rw [Real.mul_rpow (by norm_num) (sq_nonneg _),
            ← Real.rpow_natCast (16 : ℝ) 3, ← Real.rpow_mul (by norm_num : (0 : ℝ) ≤ 16),
            ← Real.rpow_natCast (((2 * r)⁻¹) ^ 2 * I_3) 2, ← Real.rpow_mul hC_nn]
          norm_num
        rw [hL, hR] at h1
        exact h1
      exact ⟨hcube, hlin⟩
    refine ⟨?_, hholder, ?_⟩
    · -- Young (3, 3/2)
      intro a b ha hb
      set y := Real.sqrt b
      have hy : 0 ≤ y := Real.sqrt_nonneg b
      have hb_eq : b = y ^ 2 := (Real.sq_sqrt hb).symm
      have hrp : rpow32 b = y ^ 3 := by unfold rpow32; change b * y = y ^ 3; rw [hb_eq]; ring
      rw [hrp, hb_eq]
      have hgap : (1 / 3 : ℝ) * a ^ 3 + (2 / 3 : ℝ) * y ^ 3 - a * y ^ 2 =
          (1 / 3 : ℝ) * (a - y) ^ 2 * (a + 2 * y) := by ring
      have hnn : 0 ≤ (1 / 3 : ℝ) * (a - y) ^ 2 * (a + 2 * y) := by positivity
      linarith
    · -- Chart-local CKN energy inequality
      intro r ν c_φ C_1 A_r E_r I_2 I_3 I_wloc I_wharm I_ploc I_pharm
        hr _hν hcφ hC1 hI2 hI3 _hIpl _hIph hI23 hwl hwh
      dsimp only
      intro hbal
      have hr_ne : r ≠ 0 := ne_of_gt hr
      have hI2_le := (hholder r I_2 I_3 hr hI2 hI3 hI23).2
      have h1 : c_φ * (I_2 / r ^ 3) ≤ 16 * c_φ * (((2 * r)⁻¹) ^ 2 * I_3) ^ (2 / 3 : ℝ) := by
        have := mul_le_mul_of_nonneg_left hI2_le hcφ; linarith
      have h2 : (C_1 / r ^ 2) * (I_wloc + I_wharm) ≤
          (8 / 3 : ℝ) * C_1 * (((2 * r)⁻¹) ^ 2 * I_3) +
            (8 / 3 : ℝ) * C_1 * ((((2 * r)⁻¹) ^ 2 * I_ploc) + (((2 * r)⁻¹) ^ 2 * I_pharm)) := by
        have hsum : I_wloc + I_wharm ≤ (2 / 3 : ℝ) * I_3 + (2 / 3 : ℝ) * (I_ploc + I_pharm) := by
          linarith
        have hmul := mul_le_mul_of_nonneg_left hsum (by positivity : 0 ≤ C_1 / r ^ 2)
        have heq : (C_1 / r ^ 2) * ((2 / 3 : ℝ) * I_3 + (2 / 3 : ℝ) * (I_ploc + I_pharm)) =
            (8 / 3 : ℝ) * C_1 * (((2 * r)⁻¹) ^ 2 * I_3) +
              (8 / 3 : ℝ) * C_1 * ((((2 * r)⁻¹) ^ 2 * I_ploc) + (((2 * r)⁻¹) ^ 2 * I_pharm)) := by
          field_simp [hr_ne]; ring
        linarith
      linarith

-- Continuous 3D box integration helpers for Theorem 93(b)

private lemma box3_continuous_inner (f : ℝ → ℝ → ℝ → ℝ)
    (hf : Continuous (fun p : ℝ × ℝ × ℝ => f p.1 p.2.1 p.2.2)) (R : ℝ) :
    (∀ x y : ℝ, Continuous (fun z => f x y z)) ∧
    (∀ x : ℝ, Continuous (fun y => ∫ z in (-R)..R, f x y z)) ∧
    Continuous (fun x => ∫ y in (-R)..R, ∫ z in (-R)..R, f x y z) := by
  have hF : Continuous (fun q : (ℝ × ℝ) × ℝ => f q.1.1 q.1.2 q.2) :=
    hf.comp (by fun_prop : Continuous (fun q : (ℝ × ℝ) × ℝ => (q.1.1, (q.1.2, q.2))))
  have hG : Continuous (fun p : ℝ × ℝ => ∫ z in (-R)..R, f p.1 p.2 z) :=
    intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' hF (-R) R
  have hH : Continuous (fun x : ℝ => ∫ y in (-R)..R, ∫ z in (-R)..R, f x y z) :=
    intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' hG (-R) R
  exact ⟨fun x y => hF.comp (Continuous.prodMk (continuous_const (y := (x, y))) continuous_id),
    fun x => hG.comp (Continuous.prodMk (continuous_const (y := x)) continuous_id), hH⟩

private lemma box3_mono {R : ℝ} (hR : 0 < R) (f g : ℝ → ℝ → ℝ → ℝ)
    (hf : Continuous (fun p : ℝ × ℝ × ℝ => f p.1 p.2.1 p.2.2))
    (hg : Continuous (fun p : ℝ × ℝ × ℝ => g p.1 p.2.1 p.2.2))
    (hle : ∀ x y z : ℝ, f x y z ≤ g x y z) :
    (∫ x in (-R)..R, ∫ y in (-R)..R, ∫ z in (-R)..R, f x y z) ≤
      (∫ x in (-R)..R, ∫ y in (-R)..R, ∫ z in (-R)..R, g x y z) := by
  obtain ⟨hf1, hf2, hf3⟩ := box3_continuous_inner f hf R
  obtain ⟨hg1, hg2, hg3⟩ := box3_continuous_inner g hg R
  have hRR : -R ≤ R := by linarith
  refine intervalIntegral.integral_mono_on hRR (hf3.intervalIntegrable _ _) (hg3.intervalIntegrable _ _)
    (fun x _ => ?_)
  refine intervalIntegral.integral_mono_on hRR ((hf2 x).intervalIntegrable _ _)
    ((hg2 x).intervalIntegrable _ _) (fun y _ => ?_)
  exact intervalIntegral.integral_mono_on hRR ((hf1 x y).intervalIntegrable _ _)
    ((hg1 x y).intervalIntegrable _ _) (fun z _ => hle x y z)

private lemma box3_add (R : ℝ) (f g : ℝ → ℝ → ℝ → ℝ)
    (hf : Continuous (fun p : ℝ × ℝ × ℝ => f p.1 p.2.1 p.2.2))
    (hg : Continuous (fun p : ℝ × ℝ × ℝ => g p.1 p.2.1 p.2.2)) :
    (∫ x in (-R)..R, ∫ y in (-R)..R, ∫ z in (-R)..R, (f x y z + g x y z)) =
      (∫ x in (-R)..R, ∫ y in (-R)..R, ∫ z in (-R)..R, f x y z) +
      (∫ x in (-R)..R, ∫ y in (-R)..R, ∫ z in (-R)..R, g x y z) := by
  obtain ⟨hf1, hf2, hf3⟩ := box3_continuous_inner f hf R
  obtain ⟨hg1, hg2, hg3⟩ := box3_continuous_inner g hg R
  have h1 : ∀ x y : ℝ, (∫ z in (-R)..R, (f x y z + g x y z)) =
      (∫ z in (-R)..R, f x y z) + ∫ z in (-R)..R, g x y z := fun x y =>
    intervalIntegral.integral_add ((hf1 x y).intervalIntegrable _ _) ((hg1 x y).intervalIntegrable _ _)
  simp_rw [h1]
  have h2 : ∀ x : ℝ, (∫ y in (-R)..R, ((∫ z in (-R)..R, f x y z) + ∫ z in (-R)..R, g x y z)) =
      (∫ y in (-R)..R, ∫ z in (-R)..R, f x y z) + ∫ y in (-R)..R, ∫ z in (-R)..R, g x y z := fun x =>
    intervalIntegral.integral_add ((hf2 x).intervalIntegrable _ _) ((hg2 x).intervalIntegrable _ _)
  simp_rw [h2]
  exact intervalIntegral.integral_add (hf3.intervalIntegrable _ _) (hg3.intervalIntegrable _ _)

private lemma box3_scale (θ R : ℝ) (hθ : θ ≠ 0) (f : ℝ → ℝ → ℝ → ℝ) :
    (∫ x in (-(θ * R))..(θ * R), ∫ y in (-(θ * R))..(θ * R), ∫ z in (-(θ * R))..(θ * R), f x y z) =
      θ ^ 3 * (∫ x in (-R)..R, ∫ y in (-R)..R, ∫ z in (-R)..R, f (θ * x) (θ * y) (θ * z)) := by
  have ha : θ * (-R) = -(θ * R) := by ring
  have hz : ∀ x y : ℝ,
      (∫ z in (-R)..R, f x y (θ * z)) = θ⁻¹ * (∫ z in (-(θ * R))..(θ * R), f x y z) := by
    intro x y
    rw [intervalIntegral.integral_comp_mul_left (f := fun z => f x y z) hθ, smul_eq_mul, ha]
  have hz' : ∀ x y : ℝ,
      (∫ z in (-(θ * R))..(θ * R), f x y z) = θ * (∫ z in (-R)..R, f x y (θ * z)) := by
    intro x y; rw [hz x y]; field_simp [hθ]
  simp_rw [hz', intervalIntegral.integral_const_mul]
  have hy : ∀ x : ℝ,
      (∫ y in (-(θ * R))..(θ * R), ∫ z in (-R)..R, f x y (θ * z)) =
        θ * (∫ y in (-R)..R, ∫ z in (-R)..R, f x (θ * y) (θ * z)) := by
    intro x
    have h := intervalIntegral.integral_comp_mul_left
      (f := fun y => ∫ z in (-R)..R, f x y (θ * z)) (a := -R) (b := R) hθ
    rw [smul_eq_mul, ha] at h
    rw [h]; field_simp [hθ]
  simp_rw [hy, intervalIntegral.integral_const_mul]
  have hx := intervalIntegral.integral_comp_mul_left
    (f := fun x => ∫ y in (-R)..R, ∫ z in (-R)..R, f x (θ * y) (θ * z)) (a := -R) (b := R) hθ
  rw [smul_eq_mul, ha] at hx
  rw [hx]; field_simp [hθ]

private lemma box3_neg (R : ℝ) (f : ℝ → ℝ → ℝ → ℝ) :
    (∫ x in (-R)..R, ∫ y in (-R)..R, ∫ z in (-R)..R, f (-x) (-y) (-z)) =
      (∫ x in (-R)..R, ∫ y in (-R)..R, ∫ z in (-R)..R, f x y z) := by
  have hz : ∀ x y : ℝ, (∫ z in (-R)..R, f x y (-z)) = ∫ z in (-R)..R, f x y z := by
    intro x y; rw [intervalIntegral.integral_comp_neg]; simp
  simp_rw [hz]
  have hy : ∀ x : ℝ, (∫ y in (-R)..R, ∫ z in (-R)..R, f x (-y) z) =
      ∫ y in (-R)..R, ∫ z in (-R)..R, f x y z := by
    intro x
    rw [intervalIntegral.integral_comp_neg (f := fun y => ∫ z in (-R)..R, f x y z)]; simp
  simp_rw [hy]
  rw [intervalIntegral.integral_comp_neg
    (f := fun x => ∫ y in (-R)..R, ∫ z in (-R)..R, f x y z)]
  simp

private lemma thm93_part_b :
    -- (b1) Exact degree-6 SOS convexity of rpow32
    (∀ w a b : ℝ, 0 ≤ w → w ≤ 1 → 0 ≤ a → 0 ≤ b →
      rpow32 (w * a + (1 - w) * b) ≤ w * rpow32 a + (1 - w) * rpow32 b) ∧
    -- (b2) Pure degree-ℓ (ℓ ≥ 1) harmonic contraction (arbitrary time dependence!)
    (∀ (l : ℕ) (R θ : ℝ) (h : ℝ → ℝ → ℝ → ℝ → ℝ),
      1 ≤ l → 0 < R → 0 < θ → θ ≤ 1 →
      (∀ x y z t : ℝ, h (θ * x) (θ * y) (θ * z) t = θ ^ l * h x y z t) →
      IntervalIntegrable
        (fun t => ∫ x in (-R)..R, ∫ y in (-R)..R, ∫ z in (-R)..R, rpow32 |h x y z t|)
        volume (-(R ^ 2)) 0 →
      cknDField h (θ * R) ≤ θ ^ (l + 1) * (Real.sqrt θ) ^ l * cknDField h R ∧
      (l = 1 → cknDField h (θ * R) ≤ θ ^ 2 * Real.sqrt θ * cknDField h R) ∧
      (l = 2 → cknDField h (θ * R) ≤ θ ^ 4 * cknDField h R)) ∧
    -- (b3) Exact constant-1 θ^(5/2) contraction for EVERY mixed ℓ=1 + ℓ=2 harmonic field
    (∀ (R θ : ℝ) (h₁ h₂ : ℝ → ℝ → ℝ → ℝ → ℝ),
      0 < R → 0 < θ → θ ≤ 1 →
      (∀ c x y z t : ℝ, h₁ (c * x) (c * y) (c * z) t = c * h₁ x y z t) →
      (∀ c x y z t : ℝ, h₂ (c * x) (c * y) (c * z) t = c ^ 2 * h₂ x y z t) →
      (∀ t : ℝ, Continuous (fun p : ℝ × ℝ × ℝ => h₁ p.1 p.2.1 p.2.2 t)) →
      (∀ t : ℝ, Continuous (fun p : ℝ × ℝ × ℝ => h₂ p.1 p.2.1 p.2.2 t)) →
      let h : ℝ → ℝ → ℝ → ℝ → ℝ := fun x y z t => h₁ x y z t + h₂ x y z t
      IntervalIntegrable
        (fun t => ∫ x in (-R)..R, ∫ y in (-R)..R, ∫ z in (-R)..R, rpow32 |h x y z t|)
        volume (-(R ^ 2)) 0 →
      IntervalIntegrable
        (fun t => ∫ x in (-R)..R, ∫ y in (-R)..R, ∫ z in (-R)..R,
          rpow32 |h (θ * x) (θ * y) (θ * z) t|)
        volume (-((θ * R) ^ 2)) 0 →
      cknDField h (θ * R) ≤ θ ^ 2 * Real.sqrt θ * cknDField h R) ∧
    -- (b4) Non-trivial sharpness attainment witnesses for ℓ = 1 (θ^(5/2)) and ℓ = 2 (θ⁴)
    (∀ (R θ : ℝ), 0 < R → 0 < θ → θ ≤ 1 →
      let w : ℝ → ℝ := fun t => max 0 (t + (θ * R) ^ 2)
      let h₁ : ℝ → ℝ → ℝ → ℝ → ℝ := fun x _ _ t => w t * x
      let h₂ : ℝ → ℝ → ℝ → ℝ → ℝ := fun x y z t => w t * harmH2 x y z
      0 < cknDField h₁ R ∧
      cknDField h₁ (θ * R) = θ ^ 2 * Real.sqrt θ * cknDField h₁ R ∧
      0 < cknDField h₂ R ∧
      cknDField h₂ (θ * R) = θ ^ 4 * cknDField h₂ R) := by
  refine ⟨fun w a b hw0 hw1 ha hb => rpow32_convex hw0 hw1 ha hb, ?_, ?_, ?_⟩
  · -- (b2) Pure degree-ℓ contraction
    intro l R θ h _hl hR hθ hθ1 hhom hint
    have hθ_ne : θ ≠ 0 := ne_of_gt hθ
    have hR_ne : R ≠ 0 := ne_of_gt hR
    have hpow_rpow : ∀ t x y z : ℝ,
        rpow32 |h (θ * x) (θ * y) (θ * z) t| =
          (θ ^ l * (Real.sqrt θ) ^ l) * rpow32 |h x y z t| := by
      intro t x y z
      rw [hhom, abs_mul, abs_of_pos (pow_pos hθ l), rpow32_mul (by positivity) (abs_nonneg _)]
      unfold rpow32
      rw [sqrt_pow_nonneg (le_of_lt hθ) l]
    have hstep : cknDField h (θ * R) ≤ θ ^ (l + 1) * (Real.sqrt θ) ^ l * cknDField h R := by
      unfold cknDField cknD
      have hsp : ∀ t : ℝ,
          (∫ x in (-(θ * R))..(θ * R), ∫ y in (-(θ * R))..(θ * R), ∫ z in (-(θ * R))..(θ * R),
            rpow32 |h x y z t|) =
          (θ ^ 3 * (θ ^ l * (Real.sqrt θ) ^ l)) *
            (∫ x in (-R)..R, ∫ y in (-R)..R, ∫ z in (-R)..R, rpow32 |h x y z t|) := by
        intro t
        rw [box3_scale θ R hθ_ne (fun x y z => rpow32 |h x y z t|)]
        simp_rw [hpow_rpow t, intervalIntegral.integral_const_mul]
        ring
      simp_rw [hsp, intervalIntegral.integral_const_mul]
      have hmono_t :
          (∫ t in (-((θ * R) ^ 2))..(0 : ℝ),
            ∫ x in (-R)..R, ∫ y in (-R)..R, ∫ z in (-R)..R, rpow32 |h x y z t|) ≤
          (∫ t in (-(R ^ 2))..(0 : ℝ),
            ∫ x in (-R)..R, ∫ y in (-R)..R, ∫ z in (-R)..R, rpow32 |h x y z t|) := by
        have hθ2 : θ ^ 2 ≤ 1 := by nlinarith
        have hle1 : -(R ^ 2) ≤ -((θ * R) ^ 2) := by
          have : (θ * R) ^ 2 = θ ^ 2 * R ^ 2 := by ring
          nlinarith [sq_nonneg R]
        have hle2 : -((θ * R) ^ 2) ≤ (0 : ℝ) := by nlinarith [sq_nonneg (θ * R)]
        refine intervalIntegral.integral_mono_interval hle1 hle2 le_rfl
          (Filter.Eventually.of_forall fun t => ?_) hint
        refine intervalIntegral.integral_nonneg (by linarith) (fun x _ => ?_)
        refine intervalIntegral.integral_nonneg (by linarith) (fun y _ => ?_)
        refine intervalIntegral.integral_nonneg (by linarith) (fun z _ => rpow32_nonneg (abs_nonneg _))
      have hfac : ((θ * R)⁻¹) ^ 2 * (θ ^ 3 * (θ ^ l * (Real.sqrt θ) ^ l)) =
          θ ^ (l + 1) * (Real.sqrt θ) ^ l * (R⁻¹) ^ 2 := by
        rw [pow_succ]; field_simp [hθ_ne, hR_ne]; ring
      calc ((θ * R)⁻¹) ^ 2 *
            ((θ ^ 3 * (θ ^ l * (Real.sqrt θ) ^ l)) *
              ∫ t in (-((θ * R) ^ 2))..(0 : ℝ),
                ∫ x in (-R)..R, ∫ y in (-R)..R, ∫ z in (-R)..R, rpow32 |h x y z t|)
          = (θ ^ (l + 1) * (Real.sqrt θ) ^ l * (R⁻¹) ^ 2) *
              ∫ t in (-((θ * R) ^ 2))..(0 : ℝ),
                ∫ x in (-R)..R, ∫ y in (-R)..R, ∫ z in (-R)..R, rpow32 |h x y z t| := by
            rw [← mul_assoc, hfac]
        _ ≤ (θ ^ (l + 1) * (Real.sqrt θ) ^ l * (R⁻¹) ^ 2) *
              ∫ t in (-(R ^ 2))..(0 : ℝ),
                ∫ x in (-R)..R, ∫ y in (-R)..R, ∫ z in (-R)..R, rpow32 |h x y z t| :=
            mul_le_mul_of_nonneg_left hmono_t (by positivity)
        _ = θ ^ (l + 1) * (Real.sqrt θ) ^ l *
              ((R⁻¹) ^ 2 * ∫ t in (-(R ^ 2))..(0 : ℝ),
                ∫ x in (-R)..R, ∫ y in (-R)..R, ∫ z in (-R)..R, rpow32 |h x y z t|) := by ring
    refine ⟨hstep, fun hl1 => by subst hl1; simpa using hstep, fun hl2 => ?_⟩
    subst hl2
    have hsq : Real.sqrt θ ^ 2 = θ := Real.sq_sqrt (le_of_lt hθ)
    have hpow4 : θ ^ (2 + 1) * Real.sqrt θ ^ 2 = θ ^ 4 := by rw [hsq]; ring
    rwa [hpow4] at hstep
  · -- (b3) Mixed ℓ = 1 + ℓ = 2 constant-1 θ^(5/2) contraction
    intro R θ h₁ h₂ hR hθ hθ1 hh₁ hh₂ hc₁ hc₂
    dsimp only
    intro hintR hintθ
    have hθ_ne : θ ≠ 0 := ne_of_gt hθ
    have hR_ne : R ≠ 0 := ne_of_gt hR
    set h : ℝ → ℝ → ℝ → ℝ → ℝ := fun x y z t => h₁ x y z t + h₂ x y z t
    have hpt_le : ∀ t x y z : ℝ,
        rpow32 |h (θ * x) (θ * y) (θ * z) t| ≤
          (θ * Real.sqrt θ) *
            (((1 + θ) / 2) * rpow32 |h x y z t| + ((1 - θ) / 2) * rpow32 |h (-x) (-y) (-z) t|) := by
      intro t x y z
      have hneg : h (-x) (-y) (-z) t = -h₁ x y z t + h₂ x y z t := by
        dsimp [h]
        have h1 := hh₁ (-1) x y z t
        have h2 := hh₂ (-1) x y z t
        simp only [neg_one_mul, neg_sq, one_pow, one_mul] at h1 h2
        rw [h1, h2]
      have hcomb : h (θ * x) (θ * y) (θ * z) t =
          θ * (((1 + θ) / 2) * h x y z t - ((1 - θ) / 2) * h (-x) (-y) (-z) t) := by
        dsimp [h] at hneg ⊢
        rw [hh₁ θ x y z t, hh₂ θ x y z t, hneg]; ring
      have habs : |h (θ * x) (θ * y) (θ * z) t| ≤
          θ * (((1 + θ) / 2) * |h x y z t| + ((1 - θ) / 2) * |h (-x) (-y) (-z) t|) := by
        rw [hcomb, abs_mul, abs_of_pos hθ]
        refine mul_le_mul_of_nonneg_left ?_ (le_of_lt hθ)
        calc |((1 + θ) / 2) * h x y z t - ((1 - θ) / 2) * h (-x) (-y) (-z) t|
            ≤ |((1 + θ) / 2) * h x y z t| + |((1 - θ) / 2) * h (-x) (-y) (-z) t| := abs_sub _ _
          _ = ((1 + θ) / 2) * |h x y z t| + ((1 - θ) / 2) * |h (-x) (-y) (-z) t| := by
              rw [abs_mul, abs_mul,
                abs_of_nonneg (by linarith : (0 : ℝ) ≤ (1 + θ) / 2),
                abs_of_nonneg (by linarith : (0 : ℝ) ≤ (1 - θ) / 2)]
      have hconv := rpow32_convex (w := (1 + θ) / 2) (by linarith) (by linarith)
        (abs_nonneg (h x y z t)) (abs_nonneg (h (-x) (-y) (-z) t))
      have h1mw : 1 - (1 + θ) / 2 = (1 - θ) / 2 := by ring
      rw [h1mw] at hconv
      calc rpow32 |h (θ * x) (θ * y) (θ * z) t|
          ≤ rpow32 (θ * (((1 + θ) / 2) * |h x y z t| + ((1 - θ) / 2) * |h (-x) (-y) (-z) t|)) :=
            rpow32_mono (abs_nonneg _) habs
        _ = (θ * Real.sqrt θ) *
              rpow32 (((1 + θ) / 2) * |h x y z t| + ((1 - θ) / 2) * |h (-x) (-y) (-z) t|) :=
            rpow32_mul (le_of_lt hθ) (by positivity)
        _ ≤ (θ * Real.sqrt θ) *
              (((1 + θ) / 2) * rpow32 |h x y z t| + ((1 - θ) / 2) * rpow32 |h (-x) (-y) (-z) t|) :=
            mul_le_mul_of_nonneg_left hconv (by positivity)
    have hslice : ∀ t : ℝ,
        (∫ x in (-R)..R, ∫ y in (-R)..R, ∫ z in (-R)..R, rpow32 |h (θ * x) (θ * y) (θ * z) t|) ≤
          (θ * Real.sqrt θ) *
            (∫ x in (-R)..R, ∫ y in (-R)..R, ∫ z in (-R)..R, rpow32 |h x y z t|) := by
      intro t
      have hcr : Continuous rpow32 := continuous_id.mul Real.continuous_sqrt
      have hch : Continuous (fun p : ℝ × ℝ × ℝ => h p.1 p.2.1 p.2.2 t) := (hc₁ t).add (hc₂ t)
      have hcf : Continuous (fun p : ℝ × ℝ × ℝ => rpow32 |h p.1 p.2.1 p.2.2 t|) :=
        hcr.comp (continuous_abs.comp hch)
      have hcf_θ : Continuous (fun p : ℝ × ℝ × ℝ => rpow32 |h (θ * p.1) (θ * p.2.1) (θ * p.2.2) t|) :=
        hcf.comp (by fun_prop : Continuous (fun p : ℝ × ℝ × ℝ => (θ * p.1, (θ * p.2.1, θ * p.2.2))))
      have hcf_neg : Continuous (fun p : ℝ × ℝ × ℝ => rpow32 |h (-p.1) (-p.2.1) (-p.2.2) t|) :=
        hcf.comp (by fun_prop : Continuous (fun p : ℝ × ℝ × ℝ => (-p.1, (-p.2.1, -p.2.2))))
      have hcg : Continuous (fun p : ℝ × ℝ × ℝ =>
          (θ * Real.sqrt θ) *
            (((1 + θ) / 2) * rpow32 |h p.1 p.2.1 p.2.2 t| +
              ((1 - θ) / 2) * rpow32 |h (-p.1) (-p.2.1) (-p.2.2) t|)) :=
        continuous_const.mul ((continuous_const.mul hcf).add (continuous_const.mul hcf_neg))
      have hmono := box3_mono hR _ _ hcf_θ hcg (hpt_le t)
      have hrhs :
          (∫ x in (-R)..R, ∫ y in (-R)..R, ∫ z in (-R)..R,
            (θ * Real.sqrt θ) *
              (((1 + θ) / 2) * rpow32 |h x y z t| +
                ((1 - θ) / 2) * rpow32 |h (-x) (-y) (-z) t|)) =
          (θ * Real.sqrt θ) *
            (∫ x in (-R)..R, ∫ y in (-R)..R, ∫ z in (-R)..R, rpow32 |h x y z t|) := by
        simp_rw [intervalIntegral.integral_const_mul]
        rw [box3_add R _ _ (continuous_const.mul hcf) (continuous_const.mul hcf_neg)]
        simp_rw [intervalIntegral.integral_const_mul]
        rw [box3_neg R (fun x y z => rpow32 |h x y z t|)]
        ring
      linarith
    unfold cknDField cknD
    have hsp : ∀ t : ℝ,
        (∫ x in (-(θ * R))..(θ * R), ∫ y in (-(θ * R))..(θ * R), ∫ z in (-(θ * R))..(θ * R),
          rpow32 |h x y z t|) =
        θ ^ 3 * (∫ x in (-R)..R, ∫ y in (-R)..R, ∫ z in (-R)..R,
          rpow32 |h (θ * x) (θ * y) (θ * z) t|) := fun t =>
      box3_scale θ R hθ_ne (fun x y z => rpow32 |h x y z t|)
    simp_rw [hsp, intervalIntegral.integral_const_mul]
    have hθ2 : θ ^ 2 ≤ 1 := by nlinarith
    have hle1 : -(R ^ 2) ≤ -((θ * R) ^ 2) := by
      have : (θ * R) ^ 2 = θ ^ 2 * R ^ 2 := by ring
      nlinarith [sq_nonneg R]
    have hle2 : -((θ * R) ^ 2) ≤ (0 : ℝ) := by nlinarith [sq_nonneg (θ * R)]
    have hintR_sub : IntervalIntegrable
        (fun t => ∫ x in (-R)..R, ∫ y in (-R)..R, ∫ z in (-R)..R, rpow32 |h x y z t|)
        volume (-((θ * R) ^ 2)) 0 :=
      hintR.mono_set (by
        rw [Set.uIcc_of_le hle2, Set.uIcc_of_le (by linarith)]
        exact Set.Icc_subset_Icc hle1 le_rfl)
    have htime1 :
        (∫ t in (-((θ * R) ^ 2))..(0 : ℝ),
          ∫ x in (-R)..R, ∫ y in (-R)..R, ∫ z in (-R)..R,
            rpow32 |h (θ * x) (θ * y) (θ * z) t|) ≤
        (θ * Real.sqrt θ) *
          (∫ t in (-((θ * R) ^ 2))..(0 : ℝ),
            ∫ x in (-R)..R, ∫ y in (-R)..R, ∫ z in (-R)..R, rpow32 |h x y z t|) := by
      rw [← intervalIntegral.integral_const_mul]
      exact intervalIntegral.integral_mono_on hle2 hintθ (hintR_sub.const_mul _) (fun t _ => hslice t)
    have htime2 :
        (∫ t in (-((θ * R) ^ 2))..(0 : ℝ),
          ∫ x in (-R)..R, ∫ y in (-R)..R, ∫ z in (-R)..R, rpow32 |h x y z t|) ≤
        (∫ t in (-(R ^ 2))..(0 : ℝ),
          ∫ x in (-R)..R, ∫ y in (-R)..R, ∫ z in (-R)..R, rpow32 |h x y z t|) := by
      refine intervalIntegral.integral_mono_interval hle1 hle2 le_rfl
        (Filter.Eventually.of_forall fun t => ?_) hintR
      refine intervalIntegral.integral_nonneg (by linarith) (fun x _ => ?_)
      refine intervalIntegral.integral_nonneg (by linarith) (fun y _ => ?_)
      refine intervalIntegral.integral_nonneg (by linarith) (fun z _ => rpow32_nonneg (abs_nonneg _))
    have hfac : ((θ * R)⁻¹) ^ 2 * θ ^ 3 * (θ * Real.sqrt θ) = θ ^ 2 * Real.sqrt θ * (R⁻¹) ^ 2 := by
      field_simp [hθ_ne, hR_ne]
    calc ((θ * R)⁻¹) ^ 2 *
          (θ ^ 3 * ∫ t in (-((θ * R) ^ 2))..(0 : ℝ),
            ∫ x in (-R)..R, ∫ y in (-R)..R, ∫ z in (-R)..R,
              rpow32 |h (θ * x) (θ * y) (θ * z) t|)
        ≤ ((θ * R)⁻¹) ^ 2 *
          (θ ^ 3 * ((θ * Real.sqrt θ) * ∫ t in (-((θ * R) ^ 2))..(0 : ℝ),
            ∫ x in (-R)..R, ∫ y in (-R)..R, ∫ z in (-R)..R, rpow32 |h x y z t|)) :=
          mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left htime1 (by positivity)) (by positivity)
      _ = (θ ^ 2 * Real.sqrt θ * (R⁻¹) ^ 2) *
            ∫ t in (-((θ * R) ^ 2))..(0 : ℝ),
              ∫ x in (-R)..R, ∫ y in (-R)..R, ∫ z in (-R)..R, rpow32 |h x y z t| := by
          rw [← mul_assoc, ← mul_assoc, hfac]
      _ ≤ (θ ^ 2 * Real.sqrt θ * (R⁻¹) ^ 2) *
            ∫ t in (-(R ^ 2))..(0 : ℝ),
              ∫ x in (-R)..R, ∫ y in (-R)..R, ∫ z in (-R)..R, rpow32 |h x y z t| :=
          mul_le_mul_of_nonneg_left htime2 (by positivity)
      _ = θ ^ 2 * Real.sqrt θ *
            ((R⁻¹) ^ 2 * ∫ t in (-(R ^ 2))..(0 : ℝ),
              ∫ x in (-R)..R, ∫ y in (-R)..R, ∫ z in (-R)..R, rpow32 |h x y z t|) := by ring
  · -- (b4) Non-trivial sharpness attainment witnesses for ℓ = 1 and ℓ = 2
    intro R θ hR hθ hθ1
    dsimp only
    have hθ_ne : θ ≠ 0 := ne_of_gt hθ
    have hR_ne : R ≠ 0 := ne_of_gt hR
    set w : ℝ → ℝ := fun t => max 0 (t + (θ * R) ^ 2)
    have hw_cont : Continuous w := continuous_const.max (continuous_id.add continuous_const)
    have hcr : Continuous rpow32 := continuous_id.mul Real.continuous_sqrt
    have hw_int_pos : 0 < ∫ t in (-((θ * R) ^ 2))..(0 : ℝ), rpow32 (w t) := by
      have hlt : -((θ * R) ^ 2) < (0 : ℝ) := by nlinarith [mul_pos hθ hR]
      refine intervalIntegral.integral_pos hlt (hcr.comp hw_cont).continuousOn
        (fun t _ => rpow32_nonneg (le_max_left 0 _)) ⟨0, Set.right_mem_Icc.mpr (le_of_lt hlt), ?_⟩
      have h0 : w 0 = (θ * R) ^ 2 := by
        dsimp [w]; rw [zero_add]; exact max_eq_right (by positivity)
      rw [h0]; unfold rpow32; positivity
    have hw_split : (∫ t in (-(R ^ 2))..(0 : ℝ), rpow32 (w t)) =
        ∫ t in (-((θ * R) ^ 2))..(0 : ℝ), rpow32 (w t) := by
      have h1 : IntervalIntegrable (fun t => rpow32 (w t)) volume (-(R ^ 2)) (-((θ * R) ^ 2)) :=
        (hcr.comp hw_cont).intervalIntegrable _ _
      have h2 : IntervalIntegrable (fun t => rpow32 (w t)) volume (-((θ * R) ^ 2)) 0 :=
        (hcr.comp hw_cont).intervalIntegrable _ _
      rw [← intervalIntegral.integral_add_adjacent_intervals h1 h2]
      have hzero : ∫ t in (-(R ^ 2))..(-((θ * R) ^ 2)), rpow32 (w t) = 0 := by
        have hθ2 : θ ^ 2 ≤ 1 := by nlinarith
        have hle : -(R ^ 2) ≤ -((θ * R) ^ 2) := by
          have : (θ * R) ^ 2 = θ ^ 2 * R ^ 2 := by ring
          nlinarith [sq_nonneg R]
        have hcongr : ∫ t in (-(R ^ 2))..(-((θ * R) ^ 2)), rpow32 (w t) =
            ∫ _t in (-(R ^ 2))..(-((θ * R) ^ 2)), (0 : ℝ) := by
          refine intervalIntegral.integral_congr (fun t ht => ?_)
          rw [Set.uIcc_of_le hle] at ht
          have hw0 : w t = 0 := by dsimp [w]; exact max_eq_left (by linarith [ht.2])
          rw [hw0]; simp [rpow32]
        rw [hcongr, intervalIntegral.integral_zero]
      rw [hzero, zero_add]
    have hfactor : ∀ (g : ℝ → ℝ → ℝ → ℝ),
        ∀ r : ℝ, cknDField (fun x y z t => w t * g x y z) r =
          (r⁻¹) ^ 2 * (∫ t in (-(r ^ 2))..(0 : ℝ), rpow32 (w t)) *
            (∫ x in (-r)..r, ∫ y in (-r)..r, ∫ z in (-r)..r, rpow32 |g x y z|) := by
      intro g r
      unfold cknDField cknD
      have hpt : ∀ t x y z : ℝ,
          rpow32 |w t * g x y z| = rpow32 (w t) * rpow32 |g x y z| := by
        intro t x y z
        rw [abs_mul, abs_of_nonneg (le_max_left 0 _), rpow32_mul (le_max_left 0 _) (abs_nonneg _)]
      simp_rw [hpt, intervalIntegral.integral_const_mul, intervalIntegral.integral_mul_const]
      ring
    -- ℓ = 1 witness: g₁(x, y, z) = x
    have hg1_pos : 0 < ∫ x in (-R)..R, ∫ _y in (-R)..R, ∫ _z in (-R)..R, rpow32 |x| := by
      have h1 : 0 < ∫ x in (-R)..R, rpow32 |x| := by
        refine intervalIntegral.integral_pos (by linarith : -R < R)
          (hcr.comp continuous_abs).continuousOn
          (fun x _ => rpow32_nonneg (abs_nonneg x)) ⟨R, Set.right_mem_Icc.mpr (by linarith), ?_⟩
        rw [abs_of_pos hR]; unfold rpow32; positivity
      simp_rw [intervalIntegral.integral_const, smul_eq_mul, intervalIntegral.integral_const_mul]
      have h2R : 0 < R - -R := by linarith
      positivity
    have hg1_eq : cknDField (fun x _ _ t => w t * x) (θ * R) =
        θ ^ 2 * Real.sqrt θ * cknDField (fun x _ _ t => w t * x) R := by
      rw [hfactor (fun x _ _ => x) (θ * R), hfactor (fun x _ _ => x) R, hw_split,
        box3_scale θ R hθ_ne (fun x _ _ => rpow32 |x|)]
      have hsc : ∀ x : ℝ, rpow32 |θ * x| = (θ * Real.sqrt θ) * rpow32 |x| := fun x => by
        rw [abs_mul, abs_of_pos hθ, rpow32_mul (le_of_lt hθ) (abs_nonneg x)]; rfl
      simp_rw [hsc, intervalIntegral.integral_const_mul]
      field_simp [hθ_ne, hR_ne]
    -- ℓ = 2 witness: g₂(x, y, z) = harmH2 x y z
    have hg2_pos : 0 < ∫ x in (-R)..R, ∫ y in (-R)..R, ∫ z in (-R)..R, rpow32 |harmH2 x y z| := by
      have hcont : Continuous (fun p : ℝ × ℝ × ℝ => rpow32 |harmH2 p.1 p.2.1 p.2.2|) := by
        unfold harmH2; exact hcr.comp (continuous_abs.comp (by fun_prop))
      obtain ⟨h1, h2, h3⟩ := box3_continuous_inner (fun x y z => rpow32 |harmH2 x y z|) hcont R
      refine intervalIntegral.integral_pos (by linarith : -R < R) h3.continuousOn
        (fun x _ => intervalIntegral.integral_nonneg (by linarith) (fun y _ =>
          intervalIntegral.integral_nonneg (by linarith) (fun z _ => rpow32_nonneg (abs_nonneg _))))
        ⟨0, ⟨by linarith, by linarith⟩, ?_⟩
      refine intervalIntegral.integral_pos (by linarith : -R < R) (h2 0).continuousOn
        (fun y _ => intervalIntegral.integral_nonneg (by linarith) (fun z _ =>
          rpow32_nonneg (abs_nonneg _)))
        ⟨0, ⟨by linarith, by linarith⟩, ?_⟩
      refine intervalIntegral.integral_pos (by linarith : -R < R) (h1 0 0).continuousOn
        (fun z _ => rpow32_nonneg (abs_nonneg _))
        ⟨R, Set.right_mem_Icc.mpr (by linarith), ?_⟩
      unfold harmH2 rpow32
      have hv : 0 < 2 * R ^ 2 - 0 ^ 2 - 0 ^ 2 := by nlinarith [sq_pos_of_pos hR]
      rw [abs_of_pos hv]; positivity
    have hg2_eq : cknDField (fun x y z t => w t * harmH2 x y z) (θ * R) =
        θ ^ 4 * cknDField (fun x y z t => w t * harmH2 x y z) R := by
      rw [hfactor harmH2 (θ * R), hfactor harmH2 R, hw_split,
        box3_scale θ R hθ_ne (fun x y z => rpow32 |harmH2 x y z|)]
      have hsc : ∀ x y z : ℝ, rpow32 |harmH2 (θ * x) (θ * y) (θ * z)| =
          θ ^ 3 * rpow32 |harmH2 x y z| := fun x y z => by
        have hhom : harmH2 (θ * x) (θ * y) (θ * z) = θ ^ 2 * harmH2 x y z := by
          unfold harmH2; ring
        rw [hhom, abs_mul, abs_of_pos (pow_pos hθ 2), rpow32_mul (by positivity) (abs_nonneg _)]
        unfold rpow32; rw [Real.sqrt_sq (le_of_lt hθ)]; ring
      simp_rw [hsc, intervalIntegral.integral_const_mul]
      field_simp [hθ_ne, hR_ne]
    refine ⟨?_, hg1_eq, ?_, hg2_eq⟩
    · rw [hfactor (fun x _ _ => x) R, hw_split]; positivity
    · rw [hfactor harmH2 R, hw_split]; positivity

private lemma thm93_part_c :
    ∀ (ρ κ : ℝ), 0 < ρ → ρ < 1 / 2 → 0 < κ →
      let ε_star := ((1 / 2 - ρ) / κ) ^ 2
      0 < ε_star ∧
      (∀ Y : ℕ → ℝ,
        (∀ n : ℕ, 0 ≤ Y n ∧ Y (n + 1) ≤ campanatoStep ρ κ (Y n)) →
        Y 0 ≤ ε_star →
        (∀ n : ℕ, Y n ≤ (1 / 2 : ℝ) ^ n * Y 0) ∧
        Tendsto Y atTop (nhds 0)) := by
  intro ρ κ _hρ hρhalf hκ
  dsimp only
  set ε_star := ((1 / 2 - ρ) / κ) ^ 2
  have hε_pos : 0 < ε_star := by
    have hnum : 0 < (1 / 2 - ρ) / κ := div_pos (by linarith) hκ
    exact sq_pos_of_pos hnum
  refine ⟨hε_pos, fun Y hY hY0 => ?_⟩
  have hgeom : ∀ n : ℕ, Y n ≤ (1 / 2 : ℝ) ^ n * Y 0 := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      have hYn_nn : 0 ≤ Y n := (hY n).1
      have hY0_nn : 0 ≤ Y 0 := (hY 0).1
      have hpow_le : (1 / 2 : ℝ) ^ n ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
      have hYn_le_ε : Y n ≤ ε_star := by
        calc Y n ≤ (1 / 2 : ℝ) ^ n * Y 0 := ih
          _ ≤ 1 * Y 0 := mul_le_mul_of_nonneg_right hpow_le hY0_nn
          _ = Y 0 := one_mul _
          _ ≤ ε_star := hY0
      have hsqrt_le : Real.sqrt (Y n) ≤ (1 / 2 - ρ) / κ := by
        calc Real.sqrt (Y n) ≤ Real.sqrt ε_star := Real.sqrt_le_sqrt hYn_le_ε
          _ = (1 / 2 - ρ) / κ := Real.sqrt_sq (le_of_lt (div_pos (by linarith) hκ))
      have hfac : ρ + κ * Real.sqrt (Y n) ≤ 1 / 2 := by
        have hmul := mul_le_mul_of_nonneg_left hsqrt_le (le_of_lt hκ)
        have hcancel : κ * ((1 / 2 - ρ) / κ) = 1 / 2 - ρ := mul_div_cancel₀ _ (ne_of_gt hκ)
        linarith
      have hstep : campanatoStep ρ κ (Y n) ≤ (1 / 2 : ℝ) * Y n := by
        unfold campanatoStep rpow32
        have heq : ρ * Y n + κ * (Y n * Real.sqrt (Y n)) = (ρ + κ * Real.sqrt (Y n)) * Y n := by
          ring
        rw [heq]
        exact mul_le_mul_of_nonneg_right hfac hYn_nn
      calc Y (n + 1) ≤ campanatoStep ρ κ (Y n) := (hY n).2
        _ ≤ (1 / 2 : ℝ) * Y n := hstep
        _ ≤ (1 / 2 : ℝ) * ((1 / 2 : ℝ) ^ n * Y 0) :=
            mul_le_mul_of_nonneg_left ih (by norm_num)
        _ = (1 / 2 : ℝ) ^ (n + 1) * Y 0 := by rw [pow_succ']; ring
  refine ⟨hgeom, ?_⟩
  have ht : Tendsto (fun n : ℕ => (1 / 2 : ℝ) ^ n * Y 0) atTop (nhds 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 2)
      (by norm_num : (1 / 2 : ℝ) < 1)).mul_const (Y 0)
  exact squeeze_zero (fun n => (hY n).1) hgeom ht

private lemma thm93_part_d :
    ∀ (ρ κ : ℝ), 0 < ρ → ρ < 1 → 0 < κ →
      let Y_star := ((1 - ρ) / κ) ^ 2
      0 < Y_star ∧
      campanatoStep ρ κ Y_star = Y_star ∧
      (∀ n : ℕ, (fun _ : ℕ => Y_star) (n + 1) = campanatoStep ρ κ ((fun _ : ℕ => Y_star) n)) ∧
      ¬ Tendsto (fun _ : ℕ => Y_star) atTop (nhds 0) ∧
      (ρ < 1 / 2 → 4 * ((1 / 2 - ρ) / κ) ^ 2 < Y_star) ∧
      (∀ Y₀ : ℝ, Y_star < Y₀ →
        let Y_sup : ℕ → ℝ := Nat.rec Y₀ (fun _ y => campanatoStep ρ κ y)
        let q := ρ + κ * Real.sqrt Y₀
        1 < q ∧
        (∀ n : ℕ, q ^ n * Y₀ ≤ Y_sup n) ∧
        Tendsto Y_sup atTop atTop) := by
  intro ρ κ hρ hρ1 hκ
  dsimp only
  set Y_star := ((1 - ρ) / κ) ^ 2
  have hκ_ne : κ ≠ 0 := ne_of_gt hκ
  have hratio_pos : 0 < (1 - ρ) / κ := div_pos (by linarith) hκ
  have hY_pos : 0 < Y_star := sq_pos_of_pos hratio_pos
  have hfix : campanatoStep ρ κ Y_star = Y_star := by
    unfold campanatoStep rpow32
    rw [Real.sqrt_sq (le_of_lt hratio_pos)]
    field_simp [hκ_ne]; ring
  have hnot0 : ¬ Tendsto (fun _ : ℕ => Y_star) atTop (nhds 0) := by
    intro h
    have heq : Y_star = 0 := tendsto_nhds_unique tendsto_const_nhds h
    linarith
  have hsep : ρ < 1 / 2 → 4 * ((1 / 2 - ρ) / κ) ^ 2 < Y_star := by
    intro hρhalf
    dsimp [Y_star]
    have hdiff : ((1 - ρ) / κ) ^ 2 - 4 * ((1 / 2 - ρ) / κ) ^ 2 =
        ρ * (2 - 3 * ρ) / κ ^ 2 := by field_simp [hκ_ne]; ring
    have hpos : 0 < ρ * (2 - 3 * ρ) / κ ^ 2 := by
      have : 0 < 2 - 3 * ρ := by linarith
      positivity
    linarith
  refine ⟨hY_pos, hfix, fun _ => hfix.symm, hnot0, hsep, fun Y₀ hY₀ => ?_⟩
  set Y_sup : ℕ → ℝ := Nat.rec Y₀ (fun _ y => campanatoStep ρ κ y)
  set q := ρ + κ * Real.sqrt Y₀
  have hY₀_pos : 0 < Y₀ := lt_trans hY_pos hY₀
  have hq_gt1 : 1 < q := by
    have hsqrt_gt : (1 - ρ) / κ < Real.sqrt Y₀ := by
      rw [← Real.sqrt_sq (le_of_lt hratio_pos)]
      exact Real.sqrt_lt_sqrt (le_of_lt hY_pos) hY₀
    have hmul : 1 - ρ < κ * Real.sqrt Y₀ := by
      have := mul_lt_mul_of_pos_left hsqrt_gt hκ
      rwa [mul_div_cancel₀ _ hκ_ne] at this
    dsimp [q]; linarith
  have hlb : ∀ n : ℕ, q ^ n * Y₀ ≤ Y_sup n := by
    intro n
    induction n with
    | zero => simp [Y_sup]
    | succ n ih =>
      have hpow_ge1 : 1 ≤ q ^ n := one_le_pow₀ (le_of_lt hq_gt1)
      have hY_ge : Y₀ ≤ Y_sup n := by nlinarith
      have hsqrt_ge : Real.sqrt Y₀ ≤ Real.sqrt (Y_sup n) := Real.sqrt_le_sqrt hY_ge
      have hfac_ge : q ≤ ρ + κ * Real.sqrt (Y_sup n) := by
        dsimp [q]; nlinarith
      have hstep : Y_sup (n + 1) = (ρ + κ * Real.sqrt (Y_sup n)) * Y_sup n := by
        change campanatoStep ρ κ (Y_sup n) = _
        unfold campanatoStep rpow32; ring
      rw [hstep, pow_succ', mul_assoc]
      have hYn_nn : 0 ≤ Y_sup n := by linarith
      calc q * (q ^ n * Y₀) ≤ q * Y_sup n := mul_le_mul_of_nonneg_left ih (by linarith)
        _ ≤ (ρ + κ * Real.sqrt (Y_sup n)) * Y_sup n := mul_le_mul_of_nonneg_right hfac_ge hYn_nn
  have hdiv : Tendsto Y_sup atTop atTop := by
    have h1 : Tendsto (fun n : ℕ => q ^ n * Y₀) atTop atTop :=
      (tendsto_pow_atTop_atTop_of_one_lt hq_gt1).atTop_mul_const hY₀_pos
    exact tendsto_atTop_mono hlb h1
  exact ⟨hq_gt1, hlb, hdiv⟩

/-- **Theorem 93 (`ckn_local_cocycle_and_campanato_morrey_regularity_dichotomy`):**
Chart-local CKN concentric-cylinder energy-flux cocycle, exact constant-`1` harmonic
pressure contraction (`θ^(5/2)` and `θ⁴`), and the small-data vs. large-data Campanato–Morrey
dichotomy (zero global `E₀`, zero time-regularity assumptions on harmonic pressure):
- **(a)** Explicit `C²` quintic Hermite cutoff (`|η₁'| ≤ 15/8`, `|η₁''| ≤ 6`), pointwise
  time-dependent CKN energy-flux cocycle identity with explicit `p_loc + p_harm` split
  (`HasDerivAt`), Young `(3, 3/2)`, concentric `Q_{2r}` Hölder constant `16`, and chart-local
  CKN algebraic energy inequality (`16`, `14/3`, `8/3`);
- **(b)** Exact degree-6 SOS convexity of `rpow32`, pure degree-`ℓ` harmonic contraction
  (`θ^(5/2)` for `ℓ = 1`, `θ⁴` for `ℓ = 2`), exact constant-`1` `θ^(5/2)` contraction for every
  mixed `ℓ = 1 + ℓ = 2` field with arbitrary non-smooth time dependence, and non-trivial
  sharpness attainment witnesses;
- **(c)** Sub-threshold geometric contraction (`Y(0) ≤ ε_* ⇒ Y(n) ≤ (1/2)^n Y(0) → 0`);
- **(d)** Super-threshold scale-invariant fixed-point barrier (`Y_* = ((1-ρ)/κ)² > 4 ε_*`) and
  super-threshold blowup branch (`Y_sup(n) ≥ q^n Y₀ → ∞`). -/
theorem ckn_local_cocycle_and_campanato_morrey_regularity_dichotomy :
    -- Part 93(a): Chart-local C² cutoff, CKN energy-flux cocycle, & algebraic CKN bound
    (((∀ s : ℝ,
          HasDerivAt cknCutoffStep (cknCutoffStepDeriv s) s ∧
          HasDerivAt cknCutoffStepDeriv (cknCutoffStepDeriv2 s) s) ∧
        cknCutoffStep 1 = 1 ∧ cknCutoffStep 2 = 0 ∧
        cknCutoffStepDeriv 1 = 0 ∧ cknCutoffStepDeriv 2 = 0 ∧
        cknCutoffStepDeriv2 1 = 0 ∧ cknCutoffStepDeriv2 2 = 0 ∧
        (∀ s ∈ Set.Icc (1 : ℝ) 2,
          0 ≤ cknCutoffStep s ∧ cknCutoffStep s ≤ 1 ∧
          |cknCutoffStepDeriv s| ≤ 15 / 8 ∧
          |cknCutoffStepDeriv2 s| ≤ 6) ∧
        |cknCutoffStepDeriv (3 / 2)| = 15 / 8) ∧
      ((∀ (ν φ φ_t lapφ p_loc p_harm : ℝ) (u u_t gradφ gradP lapU : Vec3) (A : Mat3),
          A.trace = 0 →
          (∀ i : Fin 3, u_t i + (A *ᵥ u) i + gradP i = ν * lapU i) →
          let E := (1 / 2 : ℝ) * vecSqNorm u
          let gradE := Aᵀ *ᵥ u
          let lapE := vecDot u lapU + hsNormSq A
          let div_flux := φ * (vecDot u gradE + vecDot u gradP) +
            (E + p_loc + p_harm) * vecDot u gradφ + ν * (E * lapφ - φ * lapE)
          (φ_t * E + φ * vecDot u u_t) + ν * φ * hsNormSq A + div_flux =
            E * (φ_t + ν * lapφ) + (E + p_loc + p_harm) * vecDot u gradφ) ∧
        (∀ (φ : ℝ → ℝ) (u : ℝ → Vec3) (t φ_t : ℝ) (u_t : Vec3),
          HasDerivAt φ φ_t t →
          (∀ i : Fin 3, HasDerivAt (fun τ => u τ i) (u_t i) t) →
          HasDerivAt (fun τ => φ τ * ((1 / 2 : ℝ) * vecSqNorm (u τ)))
            (φ_t * ((1 / 2 : ℝ) * vecSqNorm (u t)) + φ t * vecDot (u t) u_t) t)) ∧
      ((∀ a b : ℝ, 0 ≤ a → 0 ≤ b → a * b ≤ (1 / 3 : ℝ) * a ^ 3 + (2 / 3 : ℝ) * rpow32 b) ∧
        (∀ (r I_2 I_3 : ℝ), 0 < r → 0 ≤ I_2 → 0 ≤ I_3 →
          I_2 ^ 3 ≤ (256 * r ^ 5) * I_3 ^ 2 →
          let C_2r := ((2 * r)⁻¹) ^ 2 * I_3
          (I_2 / r ^ 3) ^ 3 ≤ 16 ^ 3 * C_2r ^ 2 ∧
          I_2 / r ^ 3 ≤ 16 * C_2r ^ (2 / 3 : ℝ)) ∧
        (∀ (r ν c_φ C_1 A_r E_r I_2 I_3 I_wloc I_wharm I_ploc I_pharm : ℝ),
          0 < r → 0 ≤ ν → 0 ≤ c_φ → 0 ≤ C_1 →
          0 ≤ I_2 → 0 ≤ I_3 → 0 ≤ I_ploc → 0 ≤ I_pharm →
          I_2 ^ 3 ≤ (256 * r ^ 5) * I_3 ^ 2 →
          I_wloc ≤ (1 / 3 : ℝ) * I_3 + (2 / 3 : ℝ) * I_ploc →
          I_wharm ≤ (1 / 3 : ℝ) * I_3 + (2 / 3 : ℝ) * I_pharm →
          let C_2r := ((2 * r)⁻¹) ^ 2 * I_3
          let D_loc2r := ((2 * r)⁻¹) ^ 2 * I_ploc
          let D_harm2r := ((2 * r)⁻¹) ^ 2 * I_pharm
          (1 / 2 : ℝ) * A_r + ν * E_r ≤
            c_φ * (I_2 / r ^ 3) + 2 * C_1 * C_2r + (C_1 / r ^ 2) * (I_wloc + I_wharm) →
          (1 / 2 : ℝ) * A_r + ν * E_r ≤
            16 * c_φ * C_2r ^ (2 / 3 : ℝ) + (14 / 3 : ℝ) * C_1 * C_2r +
              (8 / 3 : ℝ) * C_1 * (D_loc2r + D_harm2r)))) ∧
    -- Part 93(b): Exact one-step concentric contraction of harmonic pressure (θ^(5/2) & θ⁴)
    ((∀ w a b : ℝ, 0 ≤ w → w ≤ 1 → 0 ≤ a → 0 ≤ b →
        rpow32 (w * a + (1 - w) * b) ≤ w * rpow32 a + (1 - w) * rpow32 b) ∧
      (∀ (l : ℕ) (R θ : ℝ) (h : ℝ → ℝ → ℝ → ℝ → ℝ),
        1 ≤ l → 0 < R → 0 < θ → θ ≤ 1 →
        (∀ x y z t : ℝ, h (θ * x) (θ * y) (θ * z) t = θ ^ l * h x y z t) →
        IntervalIntegrable
          (fun t => ∫ x in (-R)..R, ∫ y in (-R)..R, ∫ z in (-R)..R, rpow32 |h x y z t|)
          volume (-(R ^ 2)) 0 →
        cknDField h (θ * R) ≤ θ ^ (l + 1) * (Real.sqrt θ) ^ l * cknDField h R ∧
        (l = 1 → cknDField h (θ * R) ≤ θ ^ 2 * Real.sqrt θ * cknDField h R) ∧
        (l = 2 → cknDField h (θ * R) ≤ θ ^ 4 * cknDField h R)) ∧
      (∀ (R θ : ℝ) (h₁ h₂ : ℝ → ℝ → ℝ → ℝ → ℝ),
        0 < R → 0 < θ → θ ≤ 1 →
        (∀ c x y z t : ℝ, h₁ (c * x) (c * y) (c * z) t = c * h₁ x y z t) →
        (∀ c x y z t : ℝ, h₂ (c * x) (c * y) (c * z) t = c ^ 2 * h₂ x y z t) →
        (∀ t : ℝ, Continuous (fun p : ℝ × ℝ × ℝ => h₁ p.1 p.2.1 p.2.2 t)) →
        (∀ t : ℝ, Continuous (fun p : ℝ × ℝ × ℝ => h₂ p.1 p.2.1 p.2.2 t)) →
        let h : ℝ → ℝ → ℝ → ℝ → ℝ := fun x y z t => h₁ x y z t + h₂ x y z t
        IntervalIntegrable
          (fun t => ∫ x in (-R)..R, ∫ y in (-R)..R, ∫ z in (-R)..R, rpow32 |h x y z t|)
          volume (-(R ^ 2)) 0 →
        IntervalIntegrable
          (fun t => ∫ x in (-R)..R, ∫ y in (-R)..R, ∫ z in (-R)..R,
            rpow32 |h (θ * x) (θ * y) (θ * z) t|)
          volume (-((θ * R) ^ 2)) 0 →
        cknDField h (θ * R) ≤ θ ^ 2 * Real.sqrt θ * cknDField h R) ∧
      (∀ (R θ : ℝ), 0 < R → 0 < θ → θ ≤ 1 →
        let w : ℝ → ℝ := fun t => max 0 (t + (θ * R) ^ 2)
        let h₁ : ℝ → ℝ → ℝ → ℝ → ℝ := fun x _ _ t => w t * x
        let h₂ : ℝ → ℝ → ℝ → ℝ → ℝ := fun x y z t => w t * harmH2 x y z
        0 < cknDField h₁ R ∧
        cknDField h₁ (θ * R) = θ ^ 2 * Real.sqrt θ * cknDField h₁ R ∧
        0 < cknDField h₂ R ∧
        cknDField h₂ (θ * R) = θ ^ 4 * cknDField h₂ R)) ∧
    -- Part 93(c): Sub-threshold geometric contraction
    (∀ (ρ κ : ℝ), 0 < ρ → ρ < 1 / 2 → 0 < κ →
      let ε_star := ((1 / 2 - ρ) / κ) ^ 2
      0 < ε_star ∧
      (∀ Y : ℕ → ℝ,
        (∀ n : ℕ, 0 ≤ Y n ∧ Y (n + 1) ≤ campanatoStep ρ κ (Y n)) →
        Y 0 ≤ ε_star →
        (∀ n : ℕ, Y n ≤ (1 / 2 : ℝ) ^ n * Y 0) ∧
        Tendsto Y atTop (nhds 0))) ∧
    -- Part 93(d): Super-threshold scale-invariant fixed-point barrier & blowup branch
    (∀ (ρ κ : ℝ), 0 < ρ → ρ < 1 → 0 < κ →
      let Y_star := ((1 - ρ) / κ) ^ 2
      0 < Y_star ∧
      campanatoStep ρ κ Y_star = Y_star ∧
      (∀ n : ℕ, (fun _ : ℕ => Y_star) (n + 1) = campanatoStep ρ κ ((fun _ : ℕ => Y_star) n)) ∧
      ¬ Tendsto (fun _ : ℕ => Y_star) atTop (nhds 0) ∧
      (ρ < 1 / 2 → 4 * ((1 / 2 - ρ) / κ) ^ 2 < Y_star) ∧
      (∀ Y₀ : ℝ, Y_star < Y₀ →
        let Y_sup : ℕ → ℝ := Nat.rec Y₀ (fun _ y => campanatoStep ρ κ y)
        let q := ρ + κ * Real.sqrt Y₀
        1 < q ∧
        (∀ n : ℕ, q ^ n * Y₀ ≤ Y_sup n) ∧
        Tendsto Y_sup atTop atTop)) :=
  ⟨thm93_part_a, thm93_part_b, thm93_part_c, thm93_part_d⟩

-- ============================================================================
-- Section 4: Theorem 94 — Tidal Collapse CKN Flux Cost & Multiscale
--            Synchronization Barrier
-- ============================================================================

private lemma tendsto_const_div_sub_sq_atTop {T c : ℝ} (hc : 0 < c) :
    Tendsto (fun t : ℝ => c / (T - t) ^ 2) (nhdsWithin T (Set.Iio T)) atTop := by
  have hsq : Tendsto (fun t : ℝ => (T - t) ^ 2) (nhdsWithin T (Set.Iio T))
      (nhdsWithin 0 (Set.Ioi 0)) := by
    refine tendsto_nhdsWithin_iff.mpr ⟨?_, ?_⟩
    · have hcont : Continuous (fun t : ℝ => (T - t) ^ 2) :=
        (continuous_const.sub continuous_id).pow 2
      have hT := (hcont.continuousAt (x := T)).tendsto.mono_left (nhdsWithin_le_nhds (s := Set.Iio T))
      simpa [sub_self] using hT
    · filter_upwards [self_mem_nhdsWithin] with t ht
      have hsub : (0 : ℝ) < T - t := sub_pos.mpr ht
      exact sq_pos_of_pos hsub
  have hinv : Tendsto (fun t : ℝ => ((T - t) ^ 2)⁻¹) (nhdsWithin T (Set.Iio T)) atTop :=
    tendsto_inv_nhdsGT_zero.comp hsq
  simpa [div_eq_mul_inv] using hinv.const_mul_atTop hc

private lemma first_crossing_upper_barrier {f f' : ℝ → ℝ} {T B : ℝ}
    (_hT : 0 ≤ T) (hf0 : f 0 ≤ B)
    (hd : ∀ t ∈ Set.Icc (0 : ℝ) T, HasDerivAt f (f' t) t)
    (hneg : ∀ t ∈ Set.Icc (0 : ℝ) T, B < f t → f' t < 0) :
    ∀ t ∈ Set.Icc (0 : ℝ) T, f t ≤ B := by
  intro t₁ ht₁
  by_contra hnot
  push Not at hnot
  let L : ℝ := (B + f t₁) / 2
  have hB_lt_L : B < L := by dsimp [L]; linarith
  have hL_lt_ft1 : L < f t₁ := by dsimp [L]; linarith
  let S : Set ℝ := {s ∈ Set.Icc (0 : ℝ) T | L ≤ f s}
  have hS_ne : S.Nonempty := ⟨t₁, ht₁, le_of_lt hL_lt_ft1⟩
  have hS_bdd : BddBelow S := ⟨0, fun s hs => hs.1.1⟩
  have hf_cont : ContinuousOn f (Set.Icc (0 : ℝ) T) := fun s hs =>
    (hd s hs).continuousAt.continuousWithinAt
  have hS_closed : IsClosed S := by
    have heq : S = Set.Icc (0 : ℝ) T ∩ f ⁻¹' Set.Ici L := rfl
    rw [heq]
    exact hf_cont.preimage_isClosed_of_isClosed isClosed_Icc isClosed_Ici
  let tstar : ℝ := sInf S
  have hts_mem : tstar ∈ S := hS_closed.csInf_mem hS_ne hS_bdd
  have hts_pos : 0 < tstar := by
    rcases eq_or_lt_of_le hts_mem.1.1 with h0 | hpos
    · have hts0 : tstar = 0 := h0.symm
      have : L ≤ f 0 := hts0 ▸ hts_mem.2
      linarith
    · exact hpos
  have hlt_L : ∀ s ∈ Set.Ico (0 : ℝ) tstar, f s < L := by
    intro s hs
    by_contra hge
    have hge' : L ≤ f s := le_of_not_gt hge
    have hmem : s ∈ S := ⟨⟨hs.1, le_trans (le_of_lt hs.2) hts_mem.1.2⟩, hge'⟩
    have := csInf_le hS_bdd hmem
    linarith [hs.2]
  have hts_eq : f tstar = L := by
    refine le_antisymm ?_ hts_mem.2
    have hlim : Tendsto f (nhdsWithin tstar (Set.Iio tstar)) (nhds (f tstar)) :=
      ((hd tstar hts_mem.1).continuousAt).tendsto.mono_left nhdsWithin_le_nhds
    refine le_of_tendsto hlim ?_
    filter_upwards [Ioo_mem_nhdsLT hts_pos] with s hs
    exact le_of_lt (hlt_L s ⟨le_of_lt hs.1, hs.2⟩)
  have hf'_neg : f' tstar < 0 := hneg tstar hts_mem.1 (by linarith)
  have hslope := (hd tstar hts_mem.1).tendsto_slope_zero_left
  have hev := (hslope.eventually (Iio_mem_nhds hf'_neg)).and
    (Ioo_mem_nhdsLT (neg_lt_zero.mpr hts_pos))
  obtain ⟨h, hh_slope, hh_mem⟩ := hev.exists
  have hneg_h : h < 0 := hh_mem.2
  have hs_in : tstar + h ∈ Set.Ico (0 : ℝ) tstar := ⟨by linarith [hh_mem.1], by linarith⟩
  have hfs_lt : f (tstar + h) < f tstar := by rw [hts_eq]; exact hlt_L (tstar + h) hs_in
  rw [smul_eq_mul] at hh_slope
  have hpos_slope : 0 < h⁻¹ * (f (tstar + h) - f tstar) :=
    mul_pos_of_neg_of_neg (inv_lt_zero.mpr hneg_h) (sub_neg.mpr hfs_lt)
  linarith

private lemma first_crossing_lower_barrier_pos {f f' : ℝ → ℝ} {T B : ℝ}
    (_hT : 0 ≤ T) (hB : 0 < B) (hf0 : B ≤ f 0)
    (hd : ∀ t ∈ Set.Icc (0 : ℝ) T, HasDerivAt f (f' t) t)
    (hpos : ∀ t ∈ Set.Icc (0 : ℝ) T, 0 < f t → f t < B → 0 < f' t) :
    ∀ t ∈ Set.Icc (0 : ℝ) T, B ≤ f t := by
  intro t₁ ht₁
  by_contra hnot
  push Not at hnot
  let L : ℝ := (max 0 (f t₁) + B) / 2
  have hL_pos : 0 < L := by dsimp [L]; linarith [le_max_left (0 : ℝ) (f t₁)]
  have hL_lt_B : L < B := by
    have hm : max 0 (f t₁) < B := max_lt hB hnot
    dsimp [L]; linarith
  have hft1_lt_L : f t₁ < L := by
    have hm : f t₁ ≤ max 0 (f t₁) := le_max_right 0 (f t₁)
    have hlt : max 0 (f t₁) < B := max_lt hB hnot
    dsimp [L]; linarith
  let S : Set ℝ := {s ∈ Set.Icc (0 : ℝ) T | f s ≤ L}
  have hS_ne : S.Nonempty := ⟨t₁, ht₁, le_of_lt hft1_lt_L⟩
  have hS_bdd : BddBelow S := ⟨0, fun s hs => hs.1.1⟩
  have hf_cont : ContinuousOn f (Set.Icc (0 : ℝ) T) := fun s hs =>
    (hd s hs).continuousAt.continuousWithinAt
  have hS_closed : IsClosed S := by
    have heq : S = Set.Icc (0 : ℝ) T ∩ f ⁻¹' Set.Iic L := rfl
    rw [heq]
    exact hf_cont.preimage_isClosed_of_isClosed isClosed_Icc isClosed_Iic
  let tstar : ℝ := sInf S
  have hts_mem : tstar ∈ S := hS_closed.csInf_mem hS_ne hS_bdd
  have hts_pos : 0 < tstar := by
    rcases eq_or_lt_of_le hts_mem.1.1 with h0 | hpos'
    · have hts0 : tstar = 0 := h0.symm
      have : f 0 ≤ L := hts0 ▸ hts_mem.2
      linarith
    · exact hpos'
  have hgt_L : ∀ s ∈ Set.Ico (0 : ℝ) tstar, L < f s := by
    intro s hs
    by_contra hle
    have hle' : f s ≤ L := le_of_not_gt hle
    have hmem : s ∈ S := ⟨⟨hs.1, le_trans (le_of_lt hs.2) hts_mem.1.2⟩, hle'⟩
    have := csInf_le hS_bdd hmem
    linarith [hs.2]
  have hts_eq : f tstar = L := by
    refine le_antisymm hts_mem.2 ?_
    have hlim : Tendsto f (nhdsWithin tstar (Set.Iio tstar)) (nhds (f tstar)) :=
      ((hd tstar hts_mem.1).continuousAt).tendsto.mono_left nhdsWithin_le_nhds
    refine ge_of_tendsto hlim ?_
    filter_upwards [Ioo_mem_nhdsLT hts_pos] with s hs
    exact le_of_lt (hgt_L s ⟨le_of_lt hs.1, hs.2⟩)
  have hf'_pos : 0 < f' tstar := hpos tstar hts_mem.1 (by linarith) (by linarith)
  have hslope := (hd tstar hts_mem.1).tendsto_slope_zero_left
  have hev := (hslope.eventually (Ioi_mem_nhds hf'_pos)).and
    (Ioo_mem_nhdsLT (neg_lt_zero.mpr hts_pos))
  obtain ⟨h, hh_slope, hh_mem⟩ := hev.exists
  have hneg_h : h < 0 := hh_mem.2
  have hs_in : tstar + h ∈ Set.Ico (0 : ℝ) tstar := ⟨by linarith [hh_mem.1], by linarith⟩
  have hfs_gt : f tstar < f (tstar + h) := by rw [hts_eq]; exact hgt_L (tstar + h) hs_in
  rw [smul_eq_mul] at hh_slope
  have hneg_slope : h⁻¹ * (f (tstar + h) - f tstar) < 0 :=
    mul_neg_of_neg_of_pos (inv_lt_zero.mpr hneg_h) (sub_pos.mpr hfs_gt)
  linarith

private lemma hasDerivAt_tanh_m35 (x : ℝ) :
    HasDerivAt Real.tanh (1 - (Real.tanh x) ^ 2) x := by
  have hsh : HasDerivAt Real.sinh (Real.cosh x) x := by
    have heq : Real.sinh = fun t => (Real.exp t - Real.exp (-t)) / 2 := by
      funext t; exact Real.sinh_eq t
    rw [heq]
    have h1 := (Real.hasDerivAt_exp x).sub ((Real.hasDerivAt_exp (-x)).comp x (hasDerivAt_neg x))
    refine (h1.div_const 2).congr_deriv ?_
    rw [Real.cosh_eq]; ring
  have hch : HasDerivAt Real.cosh (Real.sinh x) x := by
    have heq : Real.cosh = fun t => (Real.exp t + Real.exp (-t)) / 2 := by
      funext t; exact Real.cosh_eq t
    rw [heq]
    have h1 := (Real.hasDerivAt_exp x).add ((Real.hasDerivAt_exp (-x)).comp x (hasDerivAt_neg x))
    refine (h1.div_const 2).congr_deriv ?_
    rw [Real.sinh_eq]; ring
  have hch_pos : 0 < Real.cosh x := by
    rw [Real.cosh_eq]
    have := Real.exp_pos x
    have := Real.exp_pos (-x)
    linarith
  have hch_ne : Real.cosh x ≠ 0 := ne_of_gt hch_pos
  have heq : Real.tanh = fun t => Real.sinh t / Real.cosh t := by
    funext t; exact Real.tanh_eq_sinh_div_cosh t
  rw [heq]
  refine (hsh.div hch hch_ne).congr_deriv ?_
  dsimp only
  field_simp [hch_ne]

private lemma tanh_nonneg_of_nonneg {x : ℝ} (hx : 0 ≤ x) : 0 ≤ Real.tanh x := by
  rw [Real.tanh_eq_sinh_div_cosh, Real.sinh_eq, Real.cosh_eq]
  have h1 : Real.exp (-x) ≤ Real.exp x := Real.exp_le_exp.mpr (by linarith)
  have h2 : 0 < Real.exp x + Real.exp (-x) := add_pos (Real.exp_pos x) (Real.exp_pos (-x))
  exact div_nonneg (by linarith) (by linarith)

private lemma tendsto_tanh_mul_atTop {c : ℝ} (hc : 0 < c) :
    Tendsto (fun t : ℝ => Real.tanh (c * t)) atTop (nhds 1) := by
  have heq : (fun t : ℝ => Real.tanh (c * t)) =
      fun t => (1 - Real.exp (-((2 * c) * t))) / (1 + Real.exp (-((2 * c) * t))) := by
    funext t
    rw [Real.tanh_eq_sinh_div_cosh, Real.sinh_eq, Real.cosh_eq]
    have hpos : 0 < Real.exp (c * t) := Real.exp_pos (c * t)
    have hne : Real.exp (c * t) ≠ 0 := ne_of_gt hpos
    have hmul : Real.exp (-(c * t)) = Real.exp (c * t) * Real.exp (-((2 * c) * t)) := by
      rw [← Real.exp_add]; congr 1; ring
    have hden1 : Real.exp (c * t) + Real.exp (-(c * t)) ≠ 0 :=
      ne_of_gt (add_pos hpos (Real.exp_pos _))
    have hden2 : 1 + Real.exp (-((2 * c) * t)) ≠ 0 :=
      ne_of_gt (add_pos zero_lt_one (Real.exp_pos _))
    rw [hmul]
    field_simp [hne, hden1, hden2]
  rw [heq]
  have hexp : Tendsto (fun t : ℝ => Real.exp (-((2 * c) * t))) atTop (nhds 0) :=
    Real.tendsto_exp_atBot.comp
      (Filter.tendsto_neg_atTop_atBot.comp (Filter.tendsto_id.const_mul_atTop (by positivity : (0 : ℝ) < 2 * c)))
  have hnum : Tendsto (fun t : ℝ => 1 - Real.exp (-((2 * c) * t))) atTop (nhds (1 - 0)) :=
    tendsto_const_nhds.sub hexp
  have hden : Tendsto (fun t : ℝ => 1 + Real.exp (-((2 * c) * t))) atTop (nhds (1 + 0)) :=
    tendsto_const_nhds.add hexp
  have hq : Tendsto (fun t : ℝ => (1 - Real.exp (-((2 * c) * t))) / (1 + Real.exp (-((2 * c) * t))))
      atTop (nhds ((1 - 0) / (1 + 0))) := hnum.div hden (by norm_num)
  simpa using hq

private lemma thm94_part_a :
    (∀ (T α : ℝ), 0 < T → 0 < α →
      ∀ t ∈ Set.Ico (0 : ℝ) T,
        let lam_s : ℝ → ℝ := fun τ => α / (T - τ)
        let lam' : ℝ := α / (T - t) ^ 2
        let A_h : Mat3 := Matrix.diagonal ![-(1 / 2 : ℝ) * lam_s t, -(1 / 2 : ℝ) * lam_s t, lam_s t]
        let Pi_ss : ℝ := -(lam' + (lam_s t) ^ 2)
        let Pi_harm_ss : ℝ := Pi_ss - (2 / 3 : ℝ) * invQ A_h
        let Pi_harm : Mat3 := (-(α * (α + 2) / (4 * (T - t) ^ 2))) • axisymTidalMat 1
        HasDerivAt lam_s lam' t ∧
        (∀ ω_s : ℝ,
          let ω : Vec3 := ![0, 0, ω_s]
          (outerProd ω ω - vecSqNorm ω • (1 : Mat3)) 2 2 = 0) ∧
        (2 / 3 : ℝ) * invQ A_h = -(1 / 2 : ℝ) * (lam_s t) ^ 2 ∧
        -Pi_ss = α * (α + 1) / (T - t) ^ 2 ∧
        -Pi_harm_ss = lam' + (1 / 2 : ℝ) * (lam_s t) ^ 2 ∧
        -Pi_harm_ss = α * (α + 2) / (2 * (T - t) ^ 2) ∧
        Pi_harmᵀ = Pi_harm ∧
        Pi_harm.trace = 0 ∧
        Pi_harm 2 2 = Pi_harm_ss ∧
        Real.sqrt (hsNormSq Pi_harm) = Real.sqrt (3 / 2 : ℝ) * (α * (α + 2) / (2 * (T - t) ^ 2))) ∧
    (∀ (Γ₀ ν δ₀sq T : ℝ), 0 < Γ₀ → 0 < ν → 0 < δ₀sq → 0 < T →
      (∀ t ∈ Set.Ico (0 : ℝ) T,
        let lam_s : ℝ → ℝ := fun τ => 2 / (T - τ)
        let lam' : ℝ := 2 / (T - t) ^ 2
        let Pi_harm : Mat3 := (-(2 / (T - t) ^ 2)) • axisymTidalMat 1
        HasDerivAt lam_s lam' t ∧
        lam' + (lam_s t) ^ 2 = 6 / (T - t) ^ 2 ∧
        lam' + (1 / 2 : ℝ) * (lam_s t) ^ 2 = 4 / (T - t) ^ 2 ∧
        -(Pi_harm 2 2) = 4 / (T - t) ^ 2 ∧
        Real.sqrt (hsNormSq Pi_harm) = 2 * Real.sqrt 6 / (T - t) ^ 2) ∧
      Tendsto (fun t : ℝ => 6 / (T - t) ^ 2) (nhdsWithin T (Set.Iio T)) atTop ∧
      Tendsto (fun t : ℝ => 4 / (T - t) ^ 2) (nhdsWithin T (Set.Iio T)) atTop ∧
      Tendsto (fun t : ℝ => 2 * Real.sqrt 6 / (T - t) ^ 2) (nhdsWithin T (Set.Iio T)) atTop ∧
      harmOverrideVar ν δ₀sq T 0 = δ₀sq ∧
      (∀ t ∈ Set.Ico (0 : ℝ) T,
        HasDerivAt (harmOverrideVar ν δ₀sq T)
          (4 * ν - (2 / (T - t)) * harmOverrideVar ν δ₀sq T t) t ∧
        0 < harmOverrideVar ν δ₀sq T t) ∧
      Tendsto (harmOverrideVar ν δ₀sq T) (nhdsWithin T (Set.Iio T)) (nhds 0) ∧
      Tendsto (fun t => Γ₀ / (Real.pi * harmOverrideVar ν δ₀sq T t))
        (nhdsWithin T (Set.Iio T)) atTop) := by
  have hd_inv : ∀ (T α t : ℝ), t < T →
      HasDerivAt (fun τ : ℝ => α / (T - τ)) (α / (T - t) ^ 2) t := by
    intro T α t ht
    have hne : T - t ≠ 0 := ne_of_gt (sub_pos.mpr ht)
    have hd : HasDerivAt (fun τ : ℝ => T - τ) (-1) t := by
      simpa using (hasDerivAt_id' t).const_sub T
    have hq := (hasDerivAt_const t α).div hd hne
    refine hq.congr_deriv ?_; field_simp [hne]; ring
  constructor
  · intro T α _hT hα t ht
    dsimp only
    have hpos : 0 < T - t := sub_pos.mpr ht.2
    have hne : T - t ≠ 0 := ne_of_gt hpos
    have hQ : (2 / 3 : ℝ) * invQ
        (Matrix.diagonal ![-(1 / 2 : ℝ) * (α / (T - t)), -(1 / 2 : ℝ) * (α / (T - t)), α / (T - t)]) =
        -(1 / 2 : ℝ) * (α / (T - t)) ^ 2 := by
      simp only [invQ, Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.diagonal_apply,
        Fin.sum_univ_three, Fin.reduceEq, ↓reduceIte, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.tail_cons, Matrix.head_cons]
      ring
    have hcent : ∀ ω_s : ℝ,
        (outerProd (![0, 0, ω_s] : Vec3) ![0, 0, ω_s] -
          vecSqNorm (![0, 0, ω_s] : Vec3) • (1 : Mat3)) 2 2 = 0 := by
      intro ω_s
      simp only [outerProd, vecSqNorm, Matrix.sub_apply, Matrix.of_apply, Matrix.smul_apply,
        Matrix.one_apply, ↓reduceIte, smul_eq_mul, Fin.sum_univ_three,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.tail_cons, Matrix.head_cons]
      ring
    have hPss : -(-(α / (T - t) ^ 2 + (α / (T - t)) ^ 2)) = α * (α + 1) / (T - t) ^ 2 := by
      field_simp [hne]; ring
    have hPh1 : -(-(α / (T - t) ^ 2 + (α / (T - t)) ^ 2) - (2 / 3 : ℝ) * invQ
        (Matrix.diagonal ![-(1 / 2 : ℝ) * (α / (T - t)), -(1 / 2 : ℝ) * (α / (T - t)), α / (T - t)])) =
        α / (T - t) ^ 2 + (1 / 2 : ℝ) * (α / (T - t)) ^ 2 := by
      rw [hQ]; ring
    have hPh2 : α / (T - t) ^ 2 + (1 / 2 : ℝ) * (α / (T - t)) ^ 2 =
        α * (α + 2) / (2 * (T - t) ^ 2) := by
      field_simp [hne]; ring
    have hsym : ((-(α * (α + 2) / (4 * (T - t) ^ 2))) • axisymTidalMat 1)ᵀ =
        (-(α * (α + 2) / (4 * (T - t) ^ 2))) • axisymTidalMat 1 := by
      rw [Matrix.transpose_smul, (thm91_part_d 1 1 1 zero_lt_one zero_lt_one le_rfl).2.1]
    have htr : ((-(α * (α + 2) / (4 * (T - t) ^ 2))) • axisymTidalMat 1).trace = 0 := by
      rw [Matrix.trace_smul, (thm91_part_d 1 1 1 zero_lt_one zero_lt_one le_rfl).2.2.1, smul_zero]
    have h22 : ((-(α * (α + 2) / (4 * (T - t) ^ 2))) • axisymTidalMat 1) 2 2 =
        -(α / (T - t) ^ 2 + (α / (T - t)) ^ 2) - (2 / 3 : ℝ) * invQ
          (Matrix.diagonal ![-(1 / 2 : ℝ) * (α / (T - t)), -(1 / 2 : ℝ) * (α / (T - t)), α / (T - t)]) := by
      rw [hQ]
      simp only [Matrix.smul_apply, axisymTidalMat, Matrix.diagonal_apply, ↓reduceIte,
        Matrix.cons_val_two, Matrix.tail_cons, Matrix.head_cons, smul_eq_mul]
      field_simp [hne]; ring
    have hnorm : Real.sqrt (hsNormSq ((-(α * (α + 2) / (4 * (T - t) ^ 2))) • axisymTidalMat 1)) =
        Real.sqrt (3 / 2 : ℝ) * (α * (α + 2) / (2 * (T - t) ^ 2)) := by
      rw [hsNormSq_smul3, (thm91_part_d 1 1 1 zero_lt_one zero_lt_one le_rfl).2.2.2.1]
      have hLHS : (-(α * (α + 2) / (4 * (T - t) ^ 2))) ^ 2 * (6 * 1 ^ 2) =
          (Real.sqrt (3 / 2 : ℝ) * (α * (α + 2) / (2 * (T - t) ^ 2))) ^ 2 := by
        rw [mul_pow, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 3 / 2)]
        field_simp [hne]; ring
      rw [hLHS, Real.sqrt_sq (by positivity)]
    exact ⟨hd_inv T α t ht.2, hcent, hQ, hPss, hPh1, by rw [hPh1, hPh2], hsym, htr, h22, hnorm⟩
  · intro Γ₀ ν δ₀sq T hΓ hν hδ hT
    have h90 := finite_cylinder_flux_reconciliation_unbounded_tube_energy_and_local_axis_pressure.2.2.2.2.2.2
      Γ₀ ν δ₀sq T hΓ hν hδ hT
    refine ⟨fun t ht => ?_,
      tendsto_const_div_sub_sq_atTop (by norm_num : (0 : ℝ) < 6),
      tendsto_const_div_sub_sq_atTop (by norm_num : (0 : ℝ) < 4),
      tendsto_const_div_sub_sq_atTop (by positivity : (0 : ℝ) < 2 * Real.sqrt 6),
      h90.1, h90.2.1, h90.2.2.1, h90.2.2.2⟩
    dsimp only
    have hpos : 0 < T - t := sub_pos.mpr ht.2
    have hne : T - t ≠ 0 := ne_of_gt hpos
    refine ⟨hd_inv T 2 t ht.2, by field_simp [hne]; ring, by field_simp [hne]; ring, ?_, ?_⟩
    · simp only [Matrix.smul_apply, axisymTidalMat, Matrix.diagonal_apply, ↓reduceIte,
        Matrix.cons_val_two, Matrix.tail_cons, Matrix.head_cons, smul_eq_mul]
      field_simp [hne]; norm_num
    · rw [hsNormSq_smul3, (thm91_part_d 1 1 1 zero_lt_one zero_lt_one le_rfl).2.2.2.1]
      have hLHS : (-(2 / (T - t) ^ 2)) ^ 2 * (6 * 1 ^ 2) = (2 * Real.sqrt 6 / (T - t) ^ 2) ^ 2 := by
        rw [div_pow, mul_pow, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 6)]
        field_simp [hne]
      rw [hLHS, Real.sqrt_sq (by positivity)]

private lemma thm94_part_b :
    (∀ (ν δ₀sq M₀ : ℝ) (lam_s v Pi_loc_ss : ℝ → ℝ) (Pi_harm : ℝ → Mat3),
      0 < ν → 0 < δ₀sq → 0 ≤ M₀ → (0 < M₀ ∨ 0 < lam_s 0) →
      v 0 = δ₀sq →
      (∀ t : ℝ, 0 ≤ t →
        HasDerivAt lam_s (-(lam_s t) ^ 2 - Pi_loc_ss t - (Pi_harm t) 2 2) t ∧
        HasDerivAt v (4 * ν - lam_s t * v t) t ∧
        0 ≤ Pi_loc_ss t ∧
        (Pi_harm t)ᵀ = Pi_harm t ∧
        (Pi_harm t).trace = 0 ∧
        hsNormSq (Pi_harm t) ≤ M₀ ^ 2) →
      let Lam_max := fixedShellStrainCap (lam_s 0) M₀
      let v_min := fixedShellVarFloor ν δ₀sq (lam_s 0) M₀
      0 < Lam_max ∧ 0 < v_min ∧
      (∀ t : ℝ, 0 ≤ t → lam_s t ≤ Lam_max) ∧
      (∀ t : ℝ, 0 ≤ t → v_min ≤ v t) ∧
      (∀ Γ₀ : ℝ, 0 < Γ₀ → ∀ t : ℝ, 0 ≤ t →
        Γ₀ / (Real.pi * v t) ≤ Γ₀ / (Real.pi * v_min))) ∧
    (∀ (M₀ lam₀ : ℝ), 0 < M₀ → 0 ≤ lam₀ →
      let c := Real.sqrt (Real.sqrt (2 / 3 : ℝ) * M₀)
      let lam_sat : ℝ → ℝ := fun t =>
        c * (lam₀ + c * Real.tanh (c * t)) / (c + lam₀ * Real.tanh (c * t))
      let Pi_sat : Mat3 := (-(M₀ / Real.sqrt 6)) • axisymTidalMat 1
      0 < c ∧
      Pi_satᵀ = Pi_sat ∧
      Pi_sat.trace = 0 ∧
      hsNormSq Pi_sat = M₀ ^ 2 ∧
      -(Pi_sat 2 2) = c ^ 2 ∧
      lam_sat 0 = lam₀ ∧
      (∀ t : ℝ, 0 ≤ t →
        HasDerivAt lam_sat (-(lam_sat t) ^ 2 - 0 - Pi_sat 2 2) t ∧
        HasDerivAt lam_sat (c ^ 2 - (lam_sat t) ^ 2) t) ∧
      Tendsto lam_sat atTop (nhds c) ∧
      (lam₀ ≤ c → Tendsto lam_sat atTop (nhds (fixedShellStrainCap lam₀ M₀)))) := by
  constructor
  · intro ν δ₀sq M₀ lam_s v Pi_loc_ss Pi_harm hν hδ hM0 hpos0 hv0 hode
    dsimp only
    set Lam_max := fixedShellStrainCap (lam_s 0) M₀
    set v_min := fixedShellVarFloor ν δ₀sq (lam_s 0) M₀
    have hc_le : Real.sqrt (Real.sqrt (2 / 3 : ℝ) * M₀) ≤ Lam_max := le_max_right _ _
    have hlam0_le : lam_s 0 ≤ Lam_max := le_max_left _ _
    have hLam_pos : 0 < Lam_max := by
      rcases hpos0 with hMpos | hlpos
      · have hc_pos : 0 < Real.sqrt (Real.sqrt (2 / 3 : ℝ) * M₀) := by
          have : 0 < Real.sqrt (2 / 3 : ℝ) * M₀ := by positivity
          exact Real.sqrt_pos.mpr this
        exact lt_of_lt_of_le hc_pos hc_le
      · exact lt_of_lt_of_le hlpos hlam0_le
    have hvmin_pos : 0 < v_min := lt_min hδ (by positivity)
    have hP22_bound : ∀ t : ℝ, 0 ≤ t → -(Pi_harm t 2 2) ≤ Real.sqrt (2 / 3 : ℝ) * M₀ := by
      intro t ht
      have hsym := (hode t ht).2.2.2.1
      have htr := (hode t ht).2.2.2.2.1
      have hhs := (hode t ht).2.2.2.2.2
      have hneg_sym : (-Pi_harm t)ᵀ = -Pi_harm t := by rw [Matrix.transpose_neg, hsym]
      have hneg_tr : (-Pi_harm t).trace = 0 := by rw [Matrix.trace_neg, htr, neg_zero]
      have hbd := traceless_sym_quadratic_bound (-Pi_harm t) hneg_sym hneg_tr (![0, 0, 1] : Vec3)
      have hquad : (![0, 0, 1] : Vec3) ⬝ᵥ ((-Pi_harm t) *ᵥ (![0, 0, 1] : Vec3)) = -(Pi_harm t 2 2) := by
        simp [dotProduct, Matrix.mulVec, Fin.sum_univ_three]
      have henorm : vecSqNorm (![0, 0, 1] : Vec3) = 1 := by simp [vecSqNorm, Fin.sum_univ_three]
      have hhs_neg : hsNormSq (-Pi_harm t) = hsNormSq (Pi_harm t) := by
        rw [hsNormSq_expand3, hsNormSq_expand3]; simp only [Matrix.neg_apply]; ring
      have hsqrt_le : Real.sqrt (hsNormSq (Pi_harm t)) ≤ M₀ := by
        calc Real.sqrt (hsNormSq (Pi_harm t)) ≤ Real.sqrt (M₀ ^ 2) := Real.sqrt_le_sqrt hhs
          _ = M₀ := Real.sqrt_sq hM0
      rw [hquad, henorm, mul_one, hhs_neg] at hbd
      calc -(Pi_harm t 2 2) ≤ Real.sqrt (2 / 3 : ℝ) * Real.sqrt (hsNormSq (Pi_harm t)) := hbd
        _ ≤ Real.sqrt (2 / 3 : ℝ) * M₀ := mul_le_mul_of_nonneg_left hsqrt_le (Real.sqrt_nonneg _)
    have hlam_cap : ∀ t : ℝ, 0 ≤ t → lam_s t ≤ Lam_max := by
      intro t ht
      have hbar := first_crossing_upper_barrier (f := lam_s)
        (f' := fun s => -(lam_s s) ^ 2 - Pi_loc_ss s - (Pi_harm s) 2 2)
        ht hlam0_le (fun s hs => (hode s hs.1).1) (fun s hs hgt => ?_)
      · exact hbar t ⟨ht, le_rfl⟩
      · have hsq_le : Real.sqrt (2 / 3 : ℝ) * M₀ ≤ Lam_max ^ 2 := by
          have hnn : 0 ≤ Real.sqrt (2 / 3 : ℝ) * M₀ := by positivity
          calc Real.sqrt (2 / 3 : ℝ) * M₀
              = (Real.sqrt (Real.sqrt (2 / 3 : ℝ) * M₀)) ^ 2 := (Real.sq_sqrt hnn).symm
            _ ≤ Lam_max ^ 2 := by nlinarith [Real.sqrt_nonneg (Real.sqrt (2 / 3 : ℝ) * M₀)]
        have hp22 := hP22_bound s hs.1
        have hloc := (hode s hs.1).2.2.1
        nlinarith
    have hv_floor : ∀ t : ℝ, 0 ≤ t → v_min ≤ v t := by
      intro t ht
      have hv0_ge : v_min ≤ v 0 := by rw [hv0]; exact min_le_left _ _
      have hbar := first_crossing_lower_barrier_pos (f := v)
        (f' := fun s => 4 * ν - lam_s s * v s)
        ht hvmin_pos hv0_ge (fun s hs => (hode s hs.1).2.1) (fun s hs hvs_pos hvs_lt => ?_)
      · exact hbar t ⟨ht, le_rfl⟩
      · have hlam_le := hlam_cap s hs.1
        have hvmin_le : v_min ≤ 4 * ν / Lam_max := min_le_right _ _
        have hmul_lt : Lam_max * v s < 4 * ν := by
          have h1 : Lam_max * v s < Lam_max * v_min := mul_lt_mul_of_pos_left hvs_lt hLam_pos
          have h2 : Lam_max * v_min ≤ Lam_max * (4 * ν / Lam_max) :=
            mul_le_mul_of_nonneg_left hvmin_le (le_of_lt hLam_pos)
          have h3 : Lam_max * (4 * ν / Lam_max) = 4 * ν := mul_div_cancel₀ _ (ne_of_gt hLam_pos)
          linarith
        have h4 : lam_s s * v s ≤ Lam_max * v s := mul_le_mul_of_nonneg_right hlam_le (le_of_lt hvs_pos)
        linarith
    refine ⟨hLam_pos, hvmin_pos, hlam_cap, hv_floor, fun Γ₀ hΓ t ht => ?_⟩
    have hv_pos : 0 < Real.pi * v_min := mul_pos Real.pi_pos hvmin_pos
    exact div_le_div_of_nonneg_left (le_of_lt hΓ) hv_pos
      (mul_le_mul_of_nonneg_left (hv_floor t ht) (le_of_lt Real.pi_pos))
  · -- Explicit tanh Riccati saturation witness
    intro M₀ lam₀ hM₀ hlam₀
    dsimp only
    set c := Real.sqrt (Real.sqrt (2 / 3 : ℝ) * M₀)
    set Pi_sat : Mat3 := (-(M₀ / Real.sqrt 6)) • axisymTidalMat 1
    have hc_pos : 0 < c := Real.sqrt_pos.mpr (by positivity)
    have hc_ne : c ≠ 0 := ne_of_gt hc_pos
    have hc_sq : c ^ 2 = Real.sqrt (2 / 3 : ℝ) * M₀ := Real.sq_sqrt (by positivity)
    have h6_pos : 0 < Real.sqrt 6 := Real.sqrt_pos.mpr (by norm_num)
    have h6_ne : Real.sqrt 6 ≠ 0 := ne_of_gt h6_pos
    have hsym : Pi_satᵀ = Pi_sat := by
      dsimp [Pi_sat]; rw [(thm91_part_d 1 1 1 zero_lt_one zero_lt_one le_rfl).2.1]
    have htr : Pi_sat.trace = 0 := by
      dsimp [Pi_sat]
      rw [Matrix.trace_smul, (thm91_part_d 1 1 1 zero_lt_one zero_lt_one le_rfl).2.2.1, smul_zero]
    have hhs : hsNormSq Pi_sat = M₀ ^ 2 := by
      dsimp [Pi_sat]
      rw [hsNormSq_smul3, (thm91_part_d 1 1 1 zero_lt_one zero_lt_one le_rfl).2.2.2.1]
      have h6 : Real.sqrt 6 ^ 2 = 6 := Real.sq_sqrt (by norm_num)
      field_simp [h6_ne]
      rw [h6]
    have hP22 : -(Pi_sat 2 2) = c ^ 2 := by
      dsimp [Pi_sat]
      simp only [axisymTidalMat, Matrix.diagonal_apply, ↓reduceIte,
        Matrix.cons_val_two, Matrix.tail_cons, Matrix.head_cons]
      rw [hc_sq]
      have h23 : 2 / Real.sqrt 6 = Real.sqrt (2 / 3 : ℝ) := by
        have hsq : (2 / Real.sqrt 6) ^ 2 = 2 / 3 := by
          rw [div_pow, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 6)]; norm_num
        rw [← Real.sqrt_sq (by positivity : (0 : ℝ) ≤ 2 / Real.sqrt 6), hsq]
      calc -( -(M₀ / Real.sqrt 6) * (2 * 1) ) = (2 / Real.sqrt 6) * M₀ := by ring
        _ = Real.sqrt (2 / 3 : ℝ) * M₀ := by rw [h23]
    have h0 : c * (lam₀ + c * Real.tanh (c * 0)) / (c + lam₀ * Real.tanh (c * 0)) = lam₀ := by
      have ht0 : Real.tanh 0 = 0 := by rw [Real.tanh_eq_sinh_div_cosh, Real.sinh_zero, zero_div]
      rw [mul_zero, ht0]; field_simp [hc_ne]; ring
    have hderiv : ∀ t : ℝ, 0 ≤ t →
        HasDerivAt (fun τ => c * (lam₀ + c * Real.tanh (c * τ)) / (c + lam₀ * Real.tanh (c * τ)))
          (c ^ 2 - (c * (lam₀ + c * Real.tanh (c * t)) / (c + lam₀ * Real.tanh (c * t))) ^ 2) t := by
      intro t ht
      have hth_nn : 0 ≤ Real.tanh (c * t) := tanh_nonneg_of_nonneg (mul_nonneg (le_of_lt hc_pos) ht)
      have hden_pos : 0 < c + lam₀ * Real.tanh (c * t) := by nlinarith
      have hden_ne : c + lam₀ * Real.tanh (c * t) ≠ 0 := ne_of_gt hden_pos
      have hdth : HasDerivAt (fun τ => Real.tanh (c * τ)) (c * (1 - (Real.tanh (c * t)) ^ 2)) t := by
        have h1 := (hasDerivAt_tanh_m35 (c * t)).comp t ((hasDerivAt_id' t).const_mul c)
        refine h1.congr_deriv ?_; ring
      have hnum : HasDerivAt (fun τ => c * (lam₀ + c * Real.tanh (c * τ)))
          (c * (c * (c * (1 - (Real.tanh (c * t)) ^ 2)))) t := by
        have h1 := ((hdth.const_mul c).const_add lam₀).const_mul c
        refine h1.congr_deriv ?_; ring
      have hden : HasDerivAt (fun τ => c + lam₀ * Real.tanh (c * τ))
          (lam₀ * (c * (1 - (Real.tanh (c * t)) ^ 2))) t := by
        have h1 := (hdth.const_mul lam₀).const_add c
        refine h1.congr_deriv ?_; ring
      refine (hnum.div hden hden_ne).congr_deriv ?_
      field_simp [hden_ne]; ring
    have hlim : Tendsto (fun t : ℝ =>
        c * (lam₀ + c * Real.tanh (c * t)) / (c + lam₀ * Real.tanh (c * t))) atTop (nhds c) := by
      have hth := tendsto_tanh_mul_atTop hc_pos
      have hnum : Tendsto (fun t : ℝ => c * (lam₀ + c * Real.tanh (c * t))) atTop
          (nhds (c * (lam₀ + c * 1))) :=
        ((hth.const_mul c).const_add lam₀).const_mul c
      have hden : Tendsto (fun t : ℝ => c + lam₀ * Real.tanh (c * t)) atTop
          (nhds (c + lam₀ * 1)) :=
        (hth.const_mul lam₀).const_add c
      have hcl_ne : c + lam₀ * 1 ≠ 0 := by linarith
      have hdiv := hnum.div hden hcl_ne
      have heq : c * (lam₀ + c * 1) / (c + lam₀ * 1) = c := by field_simp [hcl_ne]; ring
      rwa [heq] at hdiv
    refine ⟨hc_pos, hsym, htr, hhs, hP22, h0, fun t ht => ⟨?_, hderiv t ht⟩, hlim, fun hle => ?_⟩
    · refine (hderiv t ht).congr_deriv ?_; linarith [hP22]
    · have hcap : fixedShellStrainCap lam₀ M₀ = c := max_eq_right hle
      rwa [hcap]

private lemma thm94_part_c :
    Real.sqrt (2 / 3 : ℝ) * dipolarTowerConst = 32 / (5 * Real.pi) ∧
    (∀ (T c₀ R_n A_n : ℝ) (n : ℕ) (Pi_harm : Mat3),
      0 < T → 0 < c₀ → 0 < R_n → 0 < A_n →
      Pi_harmᵀ = Pi_harm → Pi_harm.trace = 0 →
      let t_n := dyadicCollapseTime T n
      c₀ / (T - t_n) ^ 2 ≤ -(Pi_harm 2 2) →
      Real.sqrt (hsNormSq Pi_harm) ≤ dipolarTowerConst * (A_n / R_n ^ 4) →
      T - t_n = T * (1 / 4 : ℝ) ^ n ∧
      R_n ^ 4 ≤ (32 / (5 * Real.pi * c₀)) * A_n * (T - t_n) ^ 2 ∧
      R_n ^ 4 ≤ (32 / (5 * Real.pi * c₀)) * A_n * T ^ 2 * (1 / 16 : ℝ) ^ n) ∧
    (∀ (ν δ₀sq T : ℝ), 0 < ν → 0 < δ₀sq → 0 < T →
      (∀ n : ℕ, 1 ≤ n →
        3 * ν * (T - dyadicCollapseTime T n) ≤
          harmOverrideVar ν δ₀sq T (dyadicCollapseTime T n)) ∧
      (∀ (n : ℕ) (R_n A_n : ℝ) (Pi_harm : Mat3),
        1 ≤ n → 0 < R_n → 0 < A_n →
        Pi_harmᵀ = Pi_harm → Pi_harm.trace = 0 →
        let t_n := dyadicCollapseTime T n
        4 / (T - t_n) ^ 2 ≤ -(Pi_harm 2 2) →
        Real.sqrt (hsNormSq Pi_harm) ≤ dipolarTowerConst * (A_n / R_n ^ 4) →
        harmOverrideVar ν δ₀sq T t_n ≤ R_n ^ 2 →
        (45 * Real.pi / 8) * ν ^ 2 ≤ A_n)) ∧
    (∀ (ν : ℝ) (A : ℕ → ℝ), 0 < ν →
      ((∀ n : ℕ, 1 ≤ n → (45 * Real.pi / 8) * ν ^ 2 ≤ A n) →
        (∀ N : ℕ, ((45 * Real.pi / 8) * ν ^ 2) * (N : ℝ) ≤ ∑ k ∈ Finset.range N, A (k + 1)) ∧
        Tendsto (fun N : ℕ => ∑ k ∈ Finset.range N, A (k + 1)) atTop atTop) ∧
      (∀ S_tot : ℝ, 0 ≤ S_tot →
        (∀ N : ℕ, ∑ k ∈ Finset.range N, A (k + 1) ≤ S_tot) →
        ∃ n : ℕ, 1 ≤ n ∧ n ≤ Nat.floor (8 * S_tot / (45 * Real.pi * ν ^ 2)) + 1 ∧
          A n < (45 * Real.pi / 8) * ν ^ 2)) := by
  have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
  have hconst : Real.sqrt (2 / 3 : ℝ) * dipolarTowerConst = 32 / (5 * Real.pi) := by
    unfold dipolarTowerConst
    have hmul : Real.sqrt (2 / 3 : ℝ) * Real.sqrt 6 = 2 := by
      rw [← Real.sqrt_mul (by norm_num : (0 : ℝ) ≤ 2 / 3)]
      have : (2 / 3 : ℝ) * 6 = 2 ^ 2 := by norm_num
      rw [this, Real.sqrt_sq (by norm_num)]
    calc Real.sqrt (2 / 3 : ℝ) * (16 * Real.sqrt 6 / (5 * Real.pi))
        = (16 * (Real.sqrt (2 / 3 : ℝ) * Real.sqrt 6)) / (5 * Real.pi) := by ring
      _ = (16 * 2) / (5 * Real.pi) := by rw [hmul]
      _ = 32 / (5 * Real.pi) := by ring
  have hrad_law : ∀ (T c₀ R_n A_n : ℝ) (n : ℕ) (Pi_harm : Mat3),
      0 < T → 0 < c₀ → 0 < R_n → 0 < A_n →
      Pi_harmᵀ = Pi_harm → Pi_harm.trace = 0 →
      c₀ / (T - dyadicCollapseTime T n) ^ 2 ≤ -(Pi_harm 2 2) →
      Real.sqrt (hsNormSq Pi_harm) ≤ dipolarTowerConst * (A_n / R_n ^ 4) →
      T - dyadicCollapseTime T n = T * (1 / 4 : ℝ) ^ n ∧
      R_n ^ 4 ≤ (32 / (5 * Real.pi * c₀)) * A_n * (T - dyadicCollapseTime T n) ^ 2 ∧
      R_n ^ 4 ≤ (32 / (5 * Real.pi * c₀)) * A_n * T ^ 2 * (1 / 16 : ℝ) ^ n := by
    intro T c₀ R_n A_n n Pi_harm hT hc₀ hRn hAn hsym htr hdem hscr
    have hTsub : T - dyadicCollapseTime T n = T * (1 / 4 : ℝ) ^ n := by
      unfold dyadicCollapseTime; ring
    have hdt_pos : 0 < T - dyadicCollapseTime T n := by rw [hTsub]; positivity
    have hneg_sym : (-Pi_harm)ᵀ = -Pi_harm := by rw [Matrix.transpose_neg, hsym]
    have hneg_tr : (-Pi_harm).trace = 0 := by rw [Matrix.trace_neg, htr, neg_zero]
    have hbd := traceless_sym_quadratic_bound (-Pi_harm) hneg_sym hneg_tr (![0, 0, 1] : Vec3)
    have hquad : (![0, 0, 1] : Vec3) ⬝ᵥ ((-Pi_harm) *ᵥ (![0, 0, 1] : Vec3)) = -(Pi_harm 2 2) := by
      simp [dotProduct, Matrix.mulVec, Fin.sum_univ_three]
    have henorm : vecSqNorm (![0, 0, 1] : Vec3) = 1 := by simp [vecSqNorm, Fin.sum_univ_three]
    have hhs_neg : hsNormSq (-Pi_harm) = hsNormSq Pi_harm := by
      rw [hsNormSq_expand3, hsNormSq_expand3]; simp only [Matrix.neg_apply]; ring
    rw [hquad, henorm, mul_one, hhs_neg] at hbd
    have hchain : c₀ / (T - dyadicCollapseTime T n) ^ 2 ≤ (32 / (5 * Real.pi)) * (A_n / R_n ^ 4) := by
      calc c₀ / (T - dyadicCollapseTime T n) ^ 2
          ≤ -(Pi_harm 2 2) := hdem
        _ ≤ Real.sqrt (2 / 3 : ℝ) * Real.sqrt (hsNormSq Pi_harm) := hbd
        _ ≤ Real.sqrt (2 / 3 : ℝ) * (dipolarTowerConst * (A_n / R_n ^ 4)) :=
            mul_le_mul_of_nonneg_left hscr (Real.sqrt_nonneg _)
        _ = (Real.sqrt (2 / 3 : ℝ) * dipolarTowerConst) * (A_n / R_n ^ 4) := by ring
        _ = (32 / (5 * Real.pi)) * (A_n / R_n ^ 4) := by rw [hconst]
    have hRn4 : R_n ^ 4 ≤ (32 / (5 * Real.pi * c₀)) * A_n * (T - dyadicCollapseTime T n) ^ 2 := by
      have hfac_pos : 0 < (T - dyadicCollapseTime T n) ^ 2 * R_n ^ 4 / c₀ := by positivity
      have hmul := mul_le_mul_of_nonneg_right hchain (le_of_lt hfac_pos)
      have hL : c₀ / (T - dyadicCollapseTime T n) ^ 2 *
          ((T - dyadicCollapseTime T n) ^ 2 * R_n ^ 4 / c₀) = R_n ^ 4 := by
        field_simp [ne_of_gt hdt_pos, ne_of_gt hc₀]
      have hR : 32 / (5 * Real.pi) * (A_n / R_n ^ 4) *
          ((T - dyadicCollapseTime T n) ^ 2 * R_n ^ 4 / c₀) =
          32 / (5 * Real.pi * c₀) * A_n * (T - dyadicCollapseTime T n) ^ 2 := by
        field_simp [hpi, ne_of_gt hc₀, ne_of_gt hRn]
      linarith
    have h16 : (T - dyadicCollapseTime T n) ^ 2 = T ^ 2 * (1 / 16 : ℝ) ^ n := by
      rw [hTsub, mul_pow]
      have hp : ((1 / 4 : ℝ) ^ n) ^ 2 = (1 / 16 : ℝ) ^ n := by
        rw [← pow_mul, mul_comm, pow_mul]; norm_num
      rw [hp]
    refine ⟨hTsub, hRn4, ?_⟩
    rw [h16] at hRn4
    linarith
  refine ⟨hconst, fun T c₀ R_n A_n n Pi_harm hT hc₀ hRn hAn hsym htr =>
      hrad_law T c₀ R_n A_n n Pi_harm hT hc₀ hRn hAn hsym htr, ?_, ?_⟩
  · intro ν δ₀sq T hν hδ hT
    have hv_floor : ∀ n : ℕ, 1 ≤ n →
        3 * ν * (T - dyadicCollapseTime T n) ≤
          harmOverrideVar ν δ₀sq T (dyadicCollapseTime T n) := by
      intro n hn
      have hTsub : T - dyadicCollapseTime T n = T * (1 / 4 : ℝ) ^ n := by
        unfold dyadicCollapseTime; ring
      have hpow_le : (1 / 4 : ℝ) ^ n ≤ 1 / 4 := by
        calc (1 / 4 : ℝ) ^ n ≤ (1 / 4 : ℝ) ^ 1 :=
              pow_le_pow_of_le_one (by norm_num) (by norm_num) hn
          _ = 1 / 4 := pow_one _
      have htn_ge : (3 / 4 : ℝ) * T ≤ dyadicCollapseTime T n := by
        unfold dyadicCollapseTime; nlinarith
      unfold harmOverrideVar
      have h1_nn : 0 ≤ δ₀sq * (1 - dyadicCollapseTime T n / T) ^ 2 := by positivity
      have hdt_nn : 0 ≤ T - dyadicCollapseTime T n := by rw [hTsub]; positivity
      have h2_ge : 3 * ν * (T - dyadicCollapseTime T n) ≤
          4 * ν * dyadicCollapseTime T n * (T - dyadicCollapseTime T n) / T := by
        have hTne : T ≠ 0 := ne_of_gt hT
        have hmul : 4 * ν * ((3 / 4 : ℝ) * T) * (T - dyadicCollapseTime T n) ≤
            4 * ν * dyadicCollapseTime T n * (T - dyadicCollapseTime T n) := by
          have : 0 ≤ 4 * ν * (T - dyadicCollapseTime T n) := by positivity
          nlinarith
        have hdiv := div_le_div_of_nonneg_right hmul (le_of_lt hT)
        have hL : 4 * ν * (3 / 4 * T) * (T - dyadicCollapseTime T n) / T =
            3 * ν * (T - dyadicCollapseTime T n) := by
          field_simp [hTne]
        linarith
      linarith
    refine ⟨hv_floor, fun n R_n A_n Pi_harm hn hRn hAn hsym htr => ?_⟩
    dsimp only
    intro hdem hscr hcore
    obtain ⟨hTsub, hRn4, _⟩ := hrad_law T 4 R_n A_n n Pi_harm hT (by norm_num) hRn hAn hsym htr hdem hscr
    have hdt_pos : 0 < T - dyadicCollapseTime T n := by rw [hTsub]; positivity
    have h3_le : 3 * ν * (T - dyadicCollapseTime T n) ≤ R_n ^ 2 :=
      le_trans (hv_floor n hn) hcore
    have hsq_le : 9 * ν ^ 2 * (T - dyadicCollapseTime T n) ^ 2 ≤ R_n ^ 4 := by
      have h1 : (3 * ν * (T - dyadicCollapseTime T n)) ^ 2 ≤ (R_n ^ 2) ^ 2 :=
        pow_le_pow_left₀ (by positivity) h3_le 2
      linarith [show (3 * ν * (T - dyadicCollapseTime T n)) ^ 2 =
          9 * ν ^ 2 * (T - dyadicCollapseTime T n) ^ 2 by ring,
        show (R_n ^ 2) ^ 2 = R_n ^ 4 by ring]
    have hcomb : 9 * ν ^ 2 * (T - dyadicCollapseTime T n) ^ 2 ≤
        (32 / (5 * Real.pi * 4)) * A_n * (T - dyadicCollapseTime T n) ^ 2 :=
      le_trans hsq_le hRn4
    have hcancel : 9 * ν ^ 2 ≤ (32 / (5 * Real.pi * 4)) * A_n := by
      have hdt2 : 0 < (T - dyadicCollapseTime T n) ^ 2 := sq_pos_of_pos hdt_pos
      nlinarith
    have hmul := mul_le_mul_of_nonneg_left hcancel (by positivity : 0 ≤ 5 * Real.pi / 8)
    have hR : (5 * Real.pi / 8) * ((32 / (5 * Real.pi * 4)) * A_n) = A_n := by
      field_simp [hpi]; ring
    linarith
  · intro ν A hν
    have hc_pos : 0 < (45 * Real.pi / 8) * ν ^ 2 := by positivity
    constructor
    · intro hfloor
      have hsum : ∀ N : ℕ, ((45 * Real.pi / 8) * ν ^ 2) * (N : ℝ) ≤
          ∑ k ∈ Finset.range N, A (k + 1) := by
        intro N
        calc ((45 * Real.pi / 8) * ν ^ 2) * (N : ℝ)
            = ∑ _k ∈ Finset.range N, (45 * Real.pi / 8) * ν ^ 2 := by
              rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul]; ring
          _ ≤ ∑ k ∈ Finset.range N, A (k + 1) :=
              Finset.sum_le_sum (fun k _ => hfloor (k + 1) (Nat.succ_le_succ (Nat.zero_le k)))
      refine ⟨hsum, ?_⟩
      have hlin : Tendsto (fun N : ℕ => ((45 * Real.pi / 8) * ν ^ 2) * (N : ℝ)) atTop atTop :=
        tendsto_natCast_atTop_atTop.const_mul_atTop hc_pos
      exact tendsto_atTop_mono hsum hlin
    · intro S_tot _hS hbdd
      set N_star := Nat.floor (8 * S_tot / (45 * Real.pi * ν ^ 2))
      by_contra hno
      push Not at hno
      have hsum_ge : ((45 * Real.pi / 8) * ν ^ 2) * ((N_star + 1 : ℕ) : ℝ) ≤
          ∑ k ∈ Finset.range (N_star + 1), A (k + 1) := by
        calc ((45 * Real.pi / 8) * ν ^ 2) * ((N_star + 1 : ℕ) : ℝ)
            = ∑ _k ∈ Finset.range (N_star + 1), (45 * Real.pi / 8) * ν ^ 2 := by
              rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul]; ring
          _ ≤ ∑ k ∈ Finset.range (N_star + 1), A (k + 1) := by
              refine Finset.sum_le_sum (fun k hk => ?_)
              have hk' : k < N_star + 1 := Finset.mem_range.mp hk
              exact hno (k + 1) (Nat.succ_le_succ (Nat.zero_le k)) (by omega)
      have hle_S : ((45 * Real.pi / 8) * ν ^ 2) * ((N_star : ℝ) + 1) ≤ S_tot := by
        have hcast : ((N_star + 1 : ℕ) : ℝ) = (N_star : ℝ) + 1 := by push_cast; ring
        rw [hcast] at hsum_ge
        exact le_trans hsum_ge (hbdd (N_star + 1))
      have hlt_floor : 8 * S_tot / (45 * Real.pi * ν ^ 2) < (N_star : ℝ) + 1 :=
        Nat.lt_floor_add_one (8 * S_tot / (45 * Real.pi * ν ^ 2))
      have hmul_lt := mul_lt_mul_of_pos_left hlt_floor hc_pos
      have hL : (45 * Real.pi / 8) * ν ^ 2 * (8 * S_tot / (45 * Real.pi * ν ^ 2)) = S_tot := by
        field_simp [hpi, ne_of_gt hν]
      linarith

private lemma thm94_part_d :
    ∀ (ν T : ℝ), 0 < ν → 0 < T →
      let δ₀sq := 4 * ν * T
      let R₀ := 2 * Real.sqrt (ν * T)
      let A_star := 10 * Real.pi * ν ^ 2
      let R : ℕ → ℝ := fun n => R₀ * (1 / 2 : ℝ) ^ n
      let dt : ℕ → ℝ := fun n => (3 / 4 : ℝ) * T * (1 / 4 : ℝ) ^ n
      let v : ℕ → ℝ := fun n => harmOverrideVar ν δ₀sq T (dyadicCollapseTime T n)
      (∀ n : ℕ, v n = 4 * ν * T * (1 / 4 : ℝ) ^ n ∧ v n = (R n) ^ 2) ∧
      Tendsto v atTop (nhds 0) ∧
      (∀ N : ℕ, (∑ k ∈ Finset.range N, dt k) = T * (1 - (1 / 4 : ℝ) ^ N) ∧
        (∑ k ∈ Finset.range N, dt k) < T) ∧
      Tendsto (fun N : ℕ => ∑ k ∈ Finset.range N, dt k) atTop (nhds T) ∧
      (∀ n : ℕ, dipolarTowerConst * (A_star / (R n) ^ 4) =
        2 * Real.sqrt 6 / (T - dyadicCollapseTime T n) ^ 2) ∧
      (45 * Real.pi / 8) * ν ^ 2 < A_star ∧
      (∀ N : ℕ, (∑ _k ∈ Finset.range N, A_star) = (N : ℝ) * A_star) ∧
      Tendsto (fun N : ℕ => ∑ _k ∈ Finset.range N, A_star) atTop atTop ∧
      (∀ N : ℕ, (∑ k ∈ Finset.range N, R k * A_star) = 2 * R₀ * A_star * (1 - (1 / 2 : ℝ) ^ N) ∧
        (∑ k ∈ Finset.range N, R k * A_star) < 2 * R₀ * A_star) ∧
      Tendsto (fun N : ℕ => ∑ k ∈ Finset.range N, R k * A_star) atTop (nhds (2 * R₀ * A_star)) := by
  intro ν T hν hT
  dsimp only
  have hν_ne : ν ≠ 0 := ne_of_gt hν
  have hT_ne : T ≠ 0 := ne_of_gt hT
  have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
  have hsq_νT : (Real.sqrt (ν * T)) ^ 2 = ν * T := Real.sq_sqrt (by positivity)
  have hv_eq : ∀ n : ℕ,
      harmOverrideVar ν (4 * ν * T) T (dyadicCollapseTime T n) = 4 * ν * T * (1 / 4 : ℝ) ^ n ∧
      harmOverrideVar ν (4 * ν * T) T (dyadicCollapseTime T n) =
        (2 * Real.sqrt (ν * T) * (1 / 2 : ℝ) ^ n) ^ 2 := by
    intro n
    have h1 : harmOverrideVar ν (4 * ν * T) T (dyadicCollapseTime T n) =
        4 * ν * T * (1 / 4 : ℝ) ^ n := by
      unfold harmOverrideVar dyadicCollapseTime
      field_simp [hT_ne]; ring
    have h2 : (2 * Real.sqrt (ν * T) * (1 / 2 : ℝ) ^ n) ^ 2 = 4 * ν * T * (1 / 4 : ℝ) ^ n := by
      have hp : ((1 / 2 : ℝ) ^ n) ^ 2 = (1 / 4 : ℝ) ^ n := by
        rw [← pow_mul, mul_comm, pow_mul]; norm_num
      rw [mul_pow, mul_pow, hsq_νT, hp]; ring
    exact ⟨h1, by rw [h1, h2]⟩
  have hv_lim : Tendsto (fun n : ℕ => harmOverrideVar ν (4 * ν * T) T (dyadicCollapseTime T n))
      atTop (nhds 0) := by
    have heq : (fun n : ℕ => harmOverrideVar ν (4 * ν * T) T (dyadicCollapseTime T n)) =
        fun n => (4 * ν * T) * (1 / 4 : ℝ) ^ n := funext (fun n => (hv_eq n).1)
    rw [heq]
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 4)
      (by norm_num : (1 / 4 : ℝ) < 1)).const_mul (4 * ν * T)
  have hdt_sum : ∀ N : ℕ,
      (∑ k ∈ Finset.range N, (3 / 4 : ℝ) * T * (1 / 4 : ℝ) ^ k) = T * (1 - (1 / 4 : ℝ) ^ N) ∧
      (∑ k ∈ Finset.range N, (3 / 4 : ℝ) * T * (1 / 4 : ℝ) ^ k) < T := by
    intro N
    have h1 : (∑ k ∈ Finset.range N, (3 / 4 : ℝ) * T * (1 / 4 : ℝ) ^ k) =
        T * (1 - (1 / 4 : ℝ) ^ N) := by
      rw [← Finset.mul_sum, geom_sum_eq (by norm_num : (1 / 4 : ℝ) ≠ 1)]; ring
    refine ⟨h1, ?_⟩
    rw [h1]
    have hp : 0 < (1 / 4 : ℝ) ^ N := by positivity
    nlinarith
  have hdt_lim : Tendsto (fun N : ℕ => ∑ k ∈ Finset.range N, (3 / 4 : ℝ) * T * (1 / 4 : ℝ) ^ k)
      atTop (nhds T) := by
    have heq : (fun N : ℕ => ∑ k ∈ Finset.range N, (3 / 4 : ℝ) * T * (1 / 4 : ℝ) ^ k) =
        fun N => T * (1 - (1 / 4 : ℝ) ^ N) := funext (fun N => (hdt_sum N).1)
    rw [heq]
    have h0 := tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 4)
      (by norm_num : (1 / 4 : ℝ) < 1)
    simpa using ((tendsto_const_nhds (x := (1 : ℝ))).sub h0).const_mul T
  have htower : ∀ n : ℕ,
      dipolarTowerConst * (10 * Real.pi * ν ^ 2 / (2 * Real.sqrt (ν * T) * (1 / 2 : ℝ) ^ n) ^ 4) =
      2 * Real.sqrt 6 / (T - dyadicCollapseTime T n) ^ 2 := by
    intro n
    have hR4 : (2 * Real.sqrt (ν * T) * (1 / 2 : ℝ) ^ n) ^ 4 =
        16 * ν ^ 2 * T ^ 2 * ((1 / 4 : ℝ) ^ n) ^ 2 := by
      have h2 := (hv_eq n).2
      have h1 := (hv_eq n).1
      have hsq : (2 * Real.sqrt (ν * T) * (1 / 2 : ℝ) ^ n) ^ 2 = 4 * ν * T * (1 / 4 : ℝ) ^ n := by
        linarith
      calc (2 * Real.sqrt (ν * T) * (1 / 2 : ℝ) ^ n) ^ 4
          = ((2 * Real.sqrt (ν * T) * (1 / 2 : ℝ) ^ n) ^ 2) ^ 2 := by ring
        _ = (4 * ν * T * (1 / 4 : ℝ) ^ n) ^ 2 := by rw [hsq]
        _ = 16 * ν ^ 2 * T ^ 2 * ((1 / 4 : ℝ) ^ n) ^ 2 := by ring
    have hTsub : T - dyadicCollapseTime T n = T * (1 / 4 : ℝ) ^ n := by
      unfold dyadicCollapseTime; ring
    have h4n : (1 / 4 : ℝ) ^ n ≠ 0 := by positivity
    rw [hR4, hTsub]
    unfold dipolarTowerConst
    field_simp [hpi, hν_ne, hT_ne, h4n]; ring
  have hA_gt : (45 * Real.pi / 8) * ν ^ 2 < 10 * Real.pi * ν ^ 2 := by
    have : 0 < Real.pi * ν ^ 2 := by positivity
    nlinarith
  have hA_sum : ∀ N : ℕ, (∑ _k ∈ Finset.range N, (10 * Real.pi * ν ^ 2)) =
      (N : ℝ) * (10 * Real.pi * ν ^ 2) := fun N => by
    rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul]
  have hA_lim : Tendsto (fun N : ℕ => ∑ _k ∈ Finset.range N, (10 * Real.pi * ν ^ 2)) atTop atTop := by
    have heq : (fun N : ℕ => ∑ _k ∈ Finset.range N, (10 * Real.pi * ν ^ 2)) =
        fun N : ℕ => (10 * Real.pi * ν ^ 2) * (N : ℝ) := funext (fun N => by rw [hA_sum N]; ring)
    rw [heq]
    exact tendsto_natCast_atTop_atTop.const_mul_atTop (by positivity : (0 : ℝ) < 10 * Real.pi * ν ^ 2)
  have hE_sum : ∀ N : ℕ,
      (∑ k ∈ Finset.range N, (2 * Real.sqrt (ν * T) * (1 / 2 : ℝ) ^ k) * (10 * Real.pi * ν ^ 2)) =
        2 * (2 * Real.sqrt (ν * T)) * (10 * Real.pi * ν ^ 2) * (1 - (1 / 2 : ℝ) ^ N) ∧
      (∑ k ∈ Finset.range N, (2 * Real.sqrt (ν * T) * (1 / 2 : ℝ) ^ k) * (10 * Real.pi * ν ^ 2)) <
        2 * (2 * Real.sqrt (ν * T)) * (10 * Real.pi * ν ^ 2) := by
    intro N
    have h1 : (∑ k ∈ Finset.range N,
          (2 * Real.sqrt (ν * T) * (1 / 2 : ℝ) ^ k) * (10 * Real.pi * ν ^ 2)) =
        2 * (2 * Real.sqrt (ν * T)) * (10 * Real.pi * ν ^ 2) * (1 - (1 / 2 : ℝ) ^ N) := by
      have hfac : ∀ k : ℕ,
          (2 * Real.sqrt (ν * T) * (1 / 2 : ℝ) ^ k) * (10 * Real.pi * ν ^ 2) =
          ((2 * Real.sqrt (ν * T)) * (10 * Real.pi * ν ^ 2)) * (1 / 2 : ℝ) ^ k := fun k => by ring
      simp_rw [hfac, ← Finset.mul_sum, geom_sum_eq (by norm_num : (1 / 2 : ℝ) ≠ 1)]
      ring
    refine ⟨h1, ?_⟩
    rw [h1]
    have hC : 0 < 2 * (2 * Real.sqrt (ν * T)) * (10 * Real.pi * ν ^ 2) := by positivity
    have hp : 0 < (1 / 2 : ℝ) ^ N := by positivity
    nlinarith
  have hE_lim : Tendsto (fun N : ℕ =>
      ∑ k ∈ Finset.range N, (2 * Real.sqrt (ν * T) * (1 / 2 : ℝ) ^ k) * (10 * Real.pi * ν ^ 2))
      atTop (nhds (2 * (2 * Real.sqrt (ν * T)) * (10 * Real.pi * ν ^ 2))) := by
    have heq : (fun N : ℕ =>
          ∑ k ∈ Finset.range N, (2 * Real.sqrt (ν * T) * (1 / 2 : ℝ) ^ k) * (10 * Real.pi * ν ^ 2)) =
        fun N => 2 * (2 * Real.sqrt (ν * T)) * (10 * Real.pi * ν ^ 2) * (1 - (1 / 2 : ℝ) ^ N) :=
      funext (fun N => (hE_sum N).1)
    rw [heq]
    have h0 := tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 2)
      (by norm_num : (1 / 2 : ℝ) < 1)
    simpa using ((tendsto_const_nhds (x := (1 : ℝ))).sub h0).const_mul
      (2 * (2 * Real.sqrt (ν * T)) * (10 * Real.pi * ν ^ 2))
  exact ⟨hv_eq, hv_lim, hdt_sum, hdt_lim, htower, hA_gt, hA_sum, hA_lim, hE_sum, hE_lim⟩

/-- **Theorem 94 (`tidal_collapse_ckn_flux_cost_and_multiscale_synchronization_barrier`):**
Ohkitani–Gibbon axial tidal cost for stretched-tube collapse, fixed-outer-shell collapse
impossibility via first-crossing Riccati barriers, viscosity-quantized CKN flux tax across
dyadic collapse generations, and a constructive finite-time, finite-energy synchronized cascade
witness (zero global `E₀` smuggling):
- **(a)** Exact axial tidal cost `-Π_ss = α(α+1)/(T-t)²`, `-Π°_{harm,ss} = α(α+2)/(2(T-t)²)`,
  `‖Π°_harm‖_F = √(3/2) α(α+2)/(2(T-t)²)`, `α = 2` values (`6`, `4`, `2√6`) diverging to `+∞`
  as `t → T⁻`, and direct bridge to `harmOverrideVar` (Module 34 Thm 90(d4));
- **(b)** Fixed-outer-shell Riccati strain cap `λ_s(t) ≤ Λ_max`, strict positive variance arrest
  floor `0 < v_min ≤ v(t)`, peak vorticity cap `Γ₀/(π v_min)`, and exact `tanh` Riccati saturation
  witness;
- **(c)** Exact constant `√(2/3) dipolarTowerConst = 32/(5π)`, necessary radius-collapse law
  `R_n⁴ ≤ (32/(5π c₀)) A_n (T - t_n)²`, viscous core floor `3 ν (T - t_n) ≤ v(t_n)` (`n ≥ 1`),
  uniform viscosity-quantized CKN flux floor `(45π/8) ν² ≤ A_n`, diverging cumulative sum, and
  summable-flux finite-generation arrest corollary;
- **(d)** Constructive scale-critical synchronized witness (`δ₀² = 4νT`, `R₀ = 2√(νT)`,
  `A_* = 10πν²`) achieving exact collapse in finite time `T` with finite total kinetic energy
  `∑ R_n A_* < 2 R₀ A_* < ∞`. -/
theorem tidal_collapse_ckn_flux_cost_and_multiscale_synchronization_barrier :
    -- Part 94(a): Exact Ohkitani–Gibbon axial tidal cost for stretched-tube collapse
    ((∀ (T α : ℝ), 0 < T → 0 < α →
        ∀ t ∈ Set.Ico (0 : ℝ) T,
          let lam_s : ℝ → ℝ := fun τ => α / (T - τ)
          let lam' : ℝ := α / (T - t) ^ 2
          let A_h : Mat3 := Matrix.diagonal ![-(1 / 2 : ℝ) * lam_s t, -(1 / 2 : ℝ) * lam_s t, lam_s t]
          let Pi_ss : ℝ := -(lam' + (lam_s t) ^ 2)
          let Pi_harm_ss : ℝ := Pi_ss - (2 / 3 : ℝ) * invQ A_h
          let Pi_harm : Mat3 := (-(α * (α + 2) / (4 * (T - t) ^ 2))) • axisymTidalMat 1
          HasDerivAt lam_s lam' t ∧
          (∀ ω_s : ℝ,
            let ω : Vec3 := ![0, 0, ω_s]
            (outerProd ω ω - vecSqNorm ω • (1 : Mat3)) 2 2 = 0) ∧
          (2 / 3 : ℝ) * invQ A_h = -(1 / 2 : ℝ) * (lam_s t) ^ 2 ∧
          -Pi_ss = α * (α + 1) / (T - t) ^ 2 ∧
          -Pi_harm_ss = lam' + (1 / 2 : ℝ) * (lam_s t) ^ 2 ∧
          -Pi_harm_ss = α * (α + 2) / (2 * (T - t) ^ 2) ∧
          Pi_harmᵀ = Pi_harm ∧
          Pi_harm.trace = 0 ∧
          Pi_harm 2 2 = Pi_harm_ss ∧
          Real.sqrt (hsNormSq Pi_harm) = Real.sqrt (3 / 2 : ℝ) * (α * (α + 2) / (2 * (T - t) ^ 2))) ∧
      (∀ (Γ₀ ν δ₀sq T : ℝ), 0 < Γ₀ → 0 < ν → 0 < δ₀sq → 0 < T →
        (∀ t ∈ Set.Ico (0 : ℝ) T,
          let lam_s : ℝ → ℝ := fun τ => 2 / (T - τ)
          let lam' : ℝ := 2 / (T - t) ^ 2
          let Pi_harm : Mat3 := (-(2 / (T - t) ^ 2)) • axisymTidalMat 1
          HasDerivAt lam_s lam' t ∧
          lam' + (lam_s t) ^ 2 = 6 / (T - t) ^ 2 ∧
          lam' + (1 / 2 : ℝ) * (lam_s t) ^ 2 = 4 / (T - t) ^ 2 ∧
          -(Pi_harm 2 2) = 4 / (T - t) ^ 2 ∧
          Real.sqrt (hsNormSq Pi_harm) = 2 * Real.sqrt 6 / (T - t) ^ 2) ∧
        Tendsto (fun t : ℝ => 6 / (T - t) ^ 2) (nhdsWithin T (Set.Iio T)) atTop ∧
        Tendsto (fun t : ℝ => 4 / (T - t) ^ 2) (nhdsWithin T (Set.Iio T)) atTop ∧
        Tendsto (fun t : ℝ => 2 * Real.sqrt 6 / (T - t) ^ 2) (nhdsWithin T (Set.Iio T)) atTop ∧
        harmOverrideVar ν δ₀sq T 0 = δ₀sq ∧
        (∀ t ∈ Set.Ico (0 : ℝ) T,
          HasDerivAt (harmOverrideVar ν δ₀sq T)
            (4 * ν - (2 / (T - t)) * harmOverrideVar ν δ₀sq T t) t ∧
          0 < harmOverrideVar ν δ₀sq T t) ∧
        Tendsto (harmOverrideVar ν δ₀sq T) (nhdsWithin T (Set.Iio T)) (nhds 0) ∧
        Tendsto (fun t => Γ₀ / (Real.pi * harmOverrideVar ν δ₀sq T t))
          (nhdsWithin T (Set.Iio T)) atTop)) ∧
    -- Part 94(b): Fixed-outer-shell collapse impossibility & exact tanh Riccati witness
    ((∀ (ν δ₀sq M₀ : ℝ) (lam_s v Pi_loc_ss : ℝ → ℝ) (Pi_harm : ℝ → Mat3),
        0 < ν → 0 < δ₀sq → 0 ≤ M₀ → (0 < M₀ ∨ 0 < lam_s 0) →
        v 0 = δ₀sq →
        (∀ t : ℝ, 0 ≤ t →
          HasDerivAt lam_s (-(lam_s t) ^ 2 - Pi_loc_ss t - (Pi_harm t) 2 2) t ∧
          HasDerivAt v (4 * ν - lam_s t * v t) t ∧
          0 ≤ Pi_loc_ss t ∧
          (Pi_harm t)ᵀ = Pi_harm t ∧
          (Pi_harm t).trace = 0 ∧
          hsNormSq (Pi_harm t) ≤ M₀ ^ 2) →
        let Lam_max := fixedShellStrainCap (lam_s 0) M₀
        let v_min := fixedShellVarFloor ν δ₀sq (lam_s 0) M₀
        0 < Lam_max ∧ 0 < v_min ∧
        (∀ t : ℝ, 0 ≤ t → lam_s t ≤ Lam_max) ∧
        (∀ t : ℝ, 0 ≤ t → v_min ≤ v t) ∧
        (∀ Γ₀ : ℝ, 0 < Γ₀ → ∀ t : ℝ, 0 ≤ t →
          Γ₀ / (Real.pi * v t) ≤ Γ₀ / (Real.pi * v_min))) ∧
      (∀ (M₀ lam₀ : ℝ), 0 < M₀ → 0 ≤ lam₀ →
        let c := Real.sqrt (Real.sqrt (2 / 3 : ℝ) * M₀)
        let lam_sat : ℝ → ℝ := fun t =>
          c * (lam₀ + c * Real.tanh (c * t)) / (c + lam₀ * Real.tanh (c * t))
        let Pi_sat : Mat3 := (-(M₀ / Real.sqrt 6)) • axisymTidalMat 1
        0 < c ∧
        Pi_satᵀ = Pi_sat ∧
        Pi_sat.trace = 0 ∧
        hsNormSq Pi_sat = M₀ ^ 2 ∧
        -(Pi_sat 2 2) = c ^ 2 ∧
        lam_sat 0 = lam₀ ∧
        (∀ t : ℝ, 0 ≤ t →
          HasDerivAt lam_sat (-(lam_sat t) ^ 2 - 0 - Pi_sat 2 2) t ∧
          HasDerivAt lam_sat (c ^ 2 - (lam_sat t) ^ 2) t) ∧
        Tendsto lam_sat atTop (nhds c) ∧
        (lam₀ ≤ c → Tendsto lam_sat atTop (nhds (fixedShellStrainCap lam₀ M₀))))) ∧
    -- Part 94(c): Necessary scale-synchronization & quantized cumulative CKN flux tax
    (Real.sqrt (2 / 3 : ℝ) * dipolarTowerConst = 32 / (5 * Real.pi) ∧
      (∀ (T c₀ R_n A_n : ℝ) (n : ℕ) (Pi_harm : Mat3),
        0 < T → 0 < c₀ → 0 < R_n → 0 < A_n →
        Pi_harmᵀ = Pi_harm → Pi_harm.trace = 0 →
        let t_n := dyadicCollapseTime T n
        c₀ / (T - t_n) ^ 2 ≤ -(Pi_harm 2 2) →
        Real.sqrt (hsNormSq Pi_harm) ≤ dipolarTowerConst * (A_n / R_n ^ 4) →
        T - t_n = T * (1 / 4 : ℝ) ^ n ∧
        R_n ^ 4 ≤ (32 / (5 * Real.pi * c₀)) * A_n * (T - t_n) ^ 2 ∧
        R_n ^ 4 ≤ (32 / (5 * Real.pi * c₀)) * A_n * T ^ 2 * (1 / 16 : ℝ) ^ n) ∧
      (∀ (ν δ₀sq T : ℝ), 0 < ν → 0 < δ₀sq → 0 < T →
        (∀ n : ℕ, 1 ≤ n →
          3 * ν * (T - dyadicCollapseTime T n) ≤
            harmOverrideVar ν δ₀sq T (dyadicCollapseTime T n)) ∧
        (∀ (n : ℕ) (R_n A_n : ℝ) (Pi_harm : Mat3),
          1 ≤ n → 0 < R_n → 0 < A_n →
          Pi_harmᵀ = Pi_harm → Pi_harm.trace = 0 →
          let t_n := dyadicCollapseTime T n
          4 / (T - t_n) ^ 2 ≤ -(Pi_harm 2 2) →
          Real.sqrt (hsNormSq Pi_harm) ≤ dipolarTowerConst * (A_n / R_n ^ 4) →
          harmOverrideVar ν δ₀sq T t_n ≤ R_n ^ 2 →
          (45 * Real.pi / 8) * ν ^ 2 ≤ A_n)) ∧
      (∀ (ν : ℝ) (A : ℕ → ℝ), 0 < ν →
        ((∀ n : ℕ, 1 ≤ n → (45 * Real.pi / 8) * ν ^ 2 ≤ A n) →
          (∀ N : ℕ, ((45 * Real.pi / 8) * ν ^ 2) * (N : ℝ) ≤ ∑ k ∈ Finset.range N, A (k + 1)) ∧
          Tendsto (fun N : ℕ => ∑ k ∈ Finset.range N, A (k + 1)) atTop atTop) ∧
        (∀ S_tot : ℝ, 0 ≤ S_tot →
          (∀ N : ℕ, ∑ k ∈ Finset.range N, A (k + 1) ≤ S_tot) →
          ∃ n : ℕ, 1 ≤ n ∧ n ≤ Nat.floor (8 * S_tot / (45 * Real.pi * ν ^ 2)) + 1 ∧
            A n < (45 * Real.pi / 8) * ν ^ 2))) ∧
    -- Part 94(d): Constructive finite-time, finite-energy scale-critical synchronized witness
    (∀ (ν T : ℝ), 0 < ν → 0 < T →
      let δ₀sq := 4 * ν * T
      let R₀ := 2 * Real.sqrt (ν * T)
      let A_star := 10 * Real.pi * ν ^ 2
      let R : ℕ → ℝ := fun n => R₀ * (1 / 2 : ℝ) ^ n
      let dt : ℕ → ℝ := fun n => (3 / 4 : ℝ) * T * (1 / 4 : ℝ) ^ n
      let v : ℕ → ℝ := fun n => harmOverrideVar ν δ₀sq T (dyadicCollapseTime T n)
      (∀ n : ℕ, v n = 4 * ν * T * (1 / 4 : ℝ) ^ n ∧ v n = (R n) ^ 2) ∧
      Tendsto v atTop (nhds 0) ∧
      (∀ N : ℕ, (∑ k ∈ Finset.range N, dt k) = T * (1 - (1 / 4 : ℝ) ^ N) ∧
        (∑ k ∈ Finset.range N, dt k) < T) ∧
      Tendsto (fun N : ℕ => ∑ k ∈ Finset.range N, dt k) atTop (nhds T) ∧
      (∀ n : ℕ, dipolarTowerConst * (A_star / (R n) ^ 4) =
        2 * Real.sqrt 6 / (T - dyadicCollapseTime T n) ^ 2) ∧
      (45 * Real.pi / 8) * ν ^ 2 < A_star ∧
      (∀ N : ℕ, (∑ _k ∈ Finset.range N, A_star) = (N : ℝ) * A_star) ∧
      Tendsto (fun N : ℕ => ∑ _k ∈ Finset.range N, A_star) atTop atTop ∧
      (∀ N : ℕ, (∑ k ∈ Finset.range N, R k * A_star) = 2 * R₀ * A_star * (1 - (1 / 2 : ℝ) ^ N) ∧
        (∑ k ∈ Finset.range N, R k * A_star) < 2 * R₀ * A_star) ∧
      Tendsto (fun N : ℕ => ∑ k ∈ Finset.range N, R k * A_star) atTop (nhds (2 * R₀ * A_star))) :=
  ⟨thm94_part_a, thm94_part_b, thm94_part_c, thm94_part_d⟩

-- ============================================================================
-- Section 5: Theorem 95 — Basis-Free Tidal Alignment & O(3)-Invariant
--            Energy Barrier
-- ============================================================================

private lemma quadForm_eq_dotProduct_mulVec (v : Vec3) (M : Mat3) :
    quadForm v M = v ⬝ᵥ (M *ᵥ v) := by
  simp only [quadForm, dotProduct, Matrix.mulVec, Fin.sum_univ_three]
  ring

private lemma quadForm_decomp (ω : Vec3) (c : ℝ) (A B : Mat3) :
    quadForm ω (c • (1 : Mat3) + A + B) =
      c * invW2 ω + quadForm ω A + quadForm ω B := by
  simp only [quadForm, invW2, vecSqNorm, Matrix.add_apply, Matrix.smul_apply, Matrix.one_apply,
    smul_eq_mul, Fin.sum_univ_three, Fin.reduceEq, ↓reduceIte]
  ring

private lemma quadForm_conj_orth (R M : Mat3) (ω : Vec3) (σ : ℝ)
    (hR : Rᵀ * R = 1) (hσ : σ ^ 2 = 1) :
    quadForm (σ • (R *ᵥ ω)) (R * M * Rᵀ) = quadForm ω M := by
  rw [quadForm_eq_dotProduct_mulVec, quadForm_eq_dotProduct_mulVec]
  have h1 : (R * M * Rᵀ) *ᵥ (σ • (R *ᵥ ω)) = σ • (R *ᵥ (M *ᵥ ω)) := by
    calc (R * M * Rᵀ) *ᵥ (σ • (R *ᵥ ω))
        = σ • ((R * M * Rᵀ) *ᵥ (R *ᵥ ω)) := Matrix.mulVec_smul _ _ _
      _ = σ • (((R * M * Rᵀ) * R) *ᵥ ω) := by rw [Matrix.mulVec_mulVec]
      _ = σ • ((R * M * (Rᵀ * R)) *ᵥ ω) := by simp only [Matrix.mul_assoc]
      _ = σ • ((R * M) *ᵥ ω) := by rw [hR, Matrix.mul_one]
      _ = σ • (R *ᵥ (M *ᵥ ω)) := by rw [Matrix.mulVec_mulVec]
  rw [h1, smul_dotProduct, dotProduct_smul, smul_eq_mul, smul_eq_mul,
    Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, Matrix.mulVec_mulVec, hR, Matrix.one_mulVec]
  calc σ * (σ * (ω ⬝ᵥ (M *ᵥ ω))) = σ ^ 2 * (ω ⬝ᵥ (M *ᵥ ω)) := by ring
    _ = ω ⬝ᵥ (M *ᵥ ω) := by rw [hσ, one_mul]

private lemma hsInner_conj_orth (R A B : Mat3) (hR : Rᵀ * R = 1) :
    hsInner (R * A * Rᵀ) (R * B * Rᵀ) = hsInner A B := by
  unfold hsInner
  have hT : (R * A * Rᵀ)ᵀ = R * Aᵀ * Rᵀ := by
    rw [Matrix.transpose_mul, Matrix.transpose_mul, Matrix.transpose_transpose, Matrix.mul_assoc]
  rw [hT]
  have hmul : (R * Aᵀ * Rᵀ) * (R * B * Rᵀ) = (R * (Aᵀ * B)) * Rᵀ := by
    calc (R * Aᵀ * Rᵀ) * (R * B * Rᵀ)
        = R * Aᵀ * (Rᵀ * R) * B * Rᵀ := by simp only [Matrix.mul_assoc]
      _ = R * Aᵀ * 1 * B * Rᵀ := by rw [hR]
      _ = (R * (Aᵀ * B)) * Rᵀ := by simp only [Matrix.mul_one, Matrix.mul_assoc]
  rw [hmul, Matrix.trace_mul_comm, ← Matrix.mul_assoc, hR, Matrix.one_mul]

private lemma thm95_part_a :
    (∀ (S P_loc0 P_harm0 : ℝ → Mat3) (ω : ℝ → Vec3) (t : ℝ),
      (S t)ᵀ = S t → (S t).trace = 0 →
      (P_loc0 t)ᵀ = P_loc0 t → (P_loc0 t).trace = 0 →
      (P_harm0 t)ᵀ = P_harm0 t → (P_harm0 t).trace = 0 →
      let Q : ℝ → ℝ := fun τ => invQ (S τ + skewOfOmega (ω τ))
      let P : ℝ → Mat3 := fun τ => ((2 / 3 : ℝ) * Q τ) • (1 : Mat3) + P_loc0 τ + P_harm0 τ
      (∀ i : Fin 3, HasDerivAt (fun τ => ω τ i) ((S t *ᵥ ω t) i) t) →
      (∀ i j : Fin 3,
        HasDerivAt (fun τ => S τ i j)
          (-(S t * S t) i j -
            (1 / 4 : ℝ) * (outerProd (ω t) (ω t) i j - vecSqNorm (ω t) * (1 : Mat3) i j) -
            P t i j) t) →
      (P t)ᵀ = P t ∧
      (P t).trace = 2 * Q t ∧
      HasDerivAt (fun τ => invW2 (ω τ)) (2 * invI1 (S t) (ω t)) t ∧
      HasDerivAt (fun τ => invI1 (S τ) (ω τ))
        (invI2 (S t) (ω t) - (2 / 3 : ℝ) * Q t * invW2 (ω t) -
          quadForm (ω t) (P_loc0 t) - quadForm (ω t) (P_harm0 t)) t ∧
      HasDerivAt (fun τ => 2 * invI1 (S τ) (ω τ))
        (2 * invI2 (S t) (ω t) - (4 / 3 : ℝ) * Q t * invW2 (ω t) -
          2 * quadForm (ω t) (P_loc0 t) - 2 * quadForm (ω t) (P_harm0 t)) t) ∧
    (∀ (R S P_loc0 P_harm0 : Mat3) (ω : Vec3) (σ : ℝ),
      Rᵀ * R = 1 → σ ^ 2 = 1 →
      let S' := R * S * Rᵀ
      let P_loc' := R * P_loc0 * Rᵀ
      let P_harm' := R * P_harm0 * Rᵀ
      let ω' := σ • (R *ᵥ ω)
      quadForm ω' P_loc' = quadForm ω P_loc0 ∧
      quadForm ω' P_harm' = quadForm ω P_harm0 ∧
      hsInner S' P_loc' = hsInner S P_loc0 ∧
      hsInner S' P_harm' = hsInner S P_harm0 ∧
      hsNormSq P_harm' = hsNormSq P_harm0) := by
  constructor
  · intro S P_loc0 P_harm0 ω t hS_sym _hS_tr hPl_sym hPl_tr hPh_sym hPh_tr
    dsimp only
    intro hdω hdS
    set Q : ℝ → ℝ := fun τ => invQ (S τ + skewOfOmega (ω τ))
    set P : ℝ → Mat3 := fun τ => ((2 / 3 : ℝ) * Q τ) • (1 : Mat3) + P_loc0 τ + P_harm0 τ
    have hP_sym : (P t)ᵀ = P t := by
      dsimp [P]
      rw [Matrix.transpose_add, Matrix.transpose_add, Matrix.transpose_smul,
        Matrix.transpose_one, hPl_sym, hPh_sym]
    have hP_tr : (P t).trace = 2 * Q t := by
      dsimp [P]
      rw [Matrix.trace_add, Matrix.trace_add, Matrix.trace_smul, Matrix.trace_one,
        Fintype.card_fin, hPl_tr, hPh_tr]
      simp only [smul_eq_mul, Nat.cast_ofNat]; ring
    have h86 := so3_invariant_ring_s4_berry_monodromy_and_basis_free_flip.2.2.1.2.2
      S P ω t hS_sym hP_sym hdω hdS
    have hqP : quadForm (ω t) (P t) =
        (2 / 3 : ℝ) * Q t * invW2 (ω t) + quadForm (ω t) (P_loc0 t) + quadForm (ω t) (P_harm0 t) :=
      quadForm_decomp (ω t) ((2 / 3 : ℝ) * Q t) (P_loc0 t) (P_harm0 t)
    refine ⟨hP_sym, hP_tr, h86.2.1, ?_, ?_⟩
    · refine h86.2.2.1.congr_deriv ?_; rw [hqP]; ring
    · refine h86.2.2.2.congr_deriv ?_; rw [hqP]; ring
  · intro R S P_loc0 P_harm0 ω σ hR hσ
    dsimp only
    exact ⟨quadForm_conj_orth R P_loc0 ω σ hR hσ,
      quadForm_conj_orth R P_harm0 ω σ hR hσ,
      hsInner_conj_orth R S P_loc0 hR,
      hsInner_conj_orth R S P_harm0 hR,
      hsInner_conj_orth R P_harm0 P_harm0 hR⟩

private lemma thm95_part_b :
    (∀ (P : Mat3) (ω : Vec3), Pᵀ = P → P.trace = 0 →
      (quadForm ω P) ^ 2 ≤ (2 / 3 : ℝ) * hsNormSq P * (invW2 ω) ^ 2 ∧
      |quadForm ω P| ≤ Real.sqrt (2 / 3 : ℝ) * Real.sqrt (hsNormSq P) * invW2 ω) ∧
    (∀ (a ω₃ : ℝ),
      let P := axisymTidalMat a
      let ω : Vec3 := ![0, 0, ω₃]
      Pᵀ = P ∧ P.trace = 0 ∧ hsNormSq P = 6 * a ^ 2 ∧
      quadForm ω P = 2 * a * ω₃ ^ 2 ∧
      (quadForm ω P) ^ 2 = (2 / 3 : ℝ) * hsNormSq P * (invW2 ω) ^ 2) := by
  constructor
  · intro P ω hSym hTr
    have hq : quadForm ω P = ω ⬝ᵥ (P *ᵥ ω) := quadForm_eq_dotProduct_mulVec ω P
    have hw : invW2 ω = vecSqNorm ω := rfl
    have hsq : (quadForm ω P) ^ 2 ≤ (2 / 3 : ℝ) * hsNormSq P * (invW2 ω) ^ 2 := by
      rw [hq, hw]; exact traceless_sym_quadratic_sq_le P hSym hTr ω
    have hpos := traceless_sym_quadratic_bound P hSym hTr ω
    have hneg_sym : (-P)ᵀ = -P := by rw [Matrix.transpose_neg, hSym]
    have hneg_tr : (-P).trace = 0 := by rw [Matrix.trace_neg, hTr, neg_zero]
    have hneg := traceless_sym_quadratic_bound (-P) hneg_sym hneg_tr ω
    have hneg_q : ω ⬝ᵥ ((-P) *ᵥ ω) = -(ω ⬝ᵥ (P *ᵥ ω)) := by
      rw [Matrix.neg_mulVec, dotProduct_neg]
    have hneg_hs : hsNormSq (-P) = hsNormSq P := by
      rw [hsNormSq_expand3, hsNormSq_expand3]; simp only [Matrix.neg_apply]; ring
    rw [hneg_q, hneg_hs] at hneg
    refine ⟨hsq, ?_⟩
    rw [hq, hw, abs_le]
    exact ⟨by linarith, hpos⟩
  · intro a ω₃
    dsimp only
    have hsym : (axisymTidalMat a)ᵀ = axisymTidalMat a :=
      (thm91_part_d a 1 1 zero_lt_one zero_lt_one le_rfl).2.1
    have htr : (axisymTidalMat a).trace = 0 :=
      (thm91_part_d a 1 1 zero_lt_one zero_lt_one le_rfl).2.2.1
    have hhs : hsNormSq (axisymTidalMat a) = 6 * a ^ 2 :=
      (thm91_part_d a 1 1 zero_lt_one zero_lt_one le_rfl).2.2.2.1
    have hq : quadForm (![0, 0, ω₃] : Vec3) (axisymTidalMat a) = 2 * a * ω₃ ^ 2 := by
      simp only [quadForm, axisymTidalMat, Matrix.diagonal_apply, Fin.sum_univ_three,
        Fin.reduceEq, ↓reduceIte, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.tail_cons, Matrix.head_cons]
      ring
    have hw : invW2 (![0, 0, ω₃] : Vec3) = ω₃ ^ 2 := by
      simp [invW2, vecSqNorm, Fin.sum_univ_three]
    refine ⟨hsym, htr, hhs, hq, ?_⟩
    rw [hq, hhs, hw]; ring

private lemma thm95_part_c :
    -- (c1) Basis-free quartic trace & sharp I₂ ≤ (2/3) S₂ W₂
    ((∀ (S : Mat3) (ω : Vec3), Sᵀ = S → S.trace = 0 →
        let S2_0 : Mat3 := S * S - ((1 / 3 : ℝ) * invS2 S) • (1 : Mat3)
        (S * S * S * S).trace = (1 / 2 : ℝ) * (invS2 S) ^ 2 ∧
        S2_0ᵀ = S2_0 ∧
        S2_0.trace = 0 ∧
        hsNormSq S2_0 = (1 / 6 : ℝ) * (invS2 S) ^ 2 ∧
        invI2 S ω ≤ (2 / 3 : ℝ) * invS2 S * invW2 ω) ∧
      invI2 (axisymTidalMat 1) (![0, 0, 1] : Vec3) =
        (2 / 3 : ℝ) * invS2 (axisymTidalMat 1) * invW2 (![0, 0, 1] : Vec3)) ∧
    -- (c2) General basis-free trapping ceiling (W₂'' < 0) & Lagrange stretching envelope
    (∀ (S P_loc0 P_harm0 : Mat3) (ω : Vec3) (γ_loc μ M_harm : ℝ),
      Sᵀ = S → S.trace = 0 →
      P_loc0ᵀ = P_loc0 → P_loc0.trace = 0 →
      P_harm0ᵀ = P_harm0 → P_harm0.trace = 0 →
      0 < γ_loc → μ < γ_loc → 0 ≤ M_harm →
      let A := S + skewOfOmega ω
      let P_loc := ((2 / 3 : ℝ) * invQ A) • (1 : Mat3) + P_loc0
      γ_loc * (invW2 ω) ^ 2 ≤ quadForm ω P_loc →
      invI2 S ω ≤ μ * (invW2 ω) ^ 2 →
      hsNormSq P_harm0 ≤ M_harm ^ 2 →
      Real.sqrt (2 / 3 : ℝ) * M_harm / (γ_loc - μ) < invW2 ω →
      2 * invI2 S ω - (4 / 3 : ℝ) * invQ A * invW2 ω -
          2 * quadForm ω P_loc0 - 2 * quadForm ω P_harm0 < 0 ∧
      (0 ≤ μ → (invI1 S ω) ^ 2 ≤ μ * (invW2 ω) ^ 3)) ∧
    -- (c3) Pure S₂/W₂ isotropic-local corollary (P_loc° = 0)
    (∀ (S P_harm0 : Mat3) (ω : Vec3) (β M_harm : ℝ),
      Sᵀ = S → S.trace = 0 →
      P_harm0ᵀ = P_harm0 → P_harm0.trace = 0 →
      0 ≤ β → β < 1 / 6 → 0 ≤ M_harm →
      invS2 S ≤ β * invW2 ω →
      hsNormSq P_harm0 ≤ M_harm ^ 2 →
      Real.sqrt (2 / 3 : ℝ) * M_harm / (1 / 6 - β) < invW2 ω →
      let A := S + skewOfOmega ω
      2 * invI2 S ω - (4 / 3 : ℝ) * invQ A * invW2 ω - 2 * quadForm ω P_harm0 < 0) := by
  have hc1_main : ∀ (S : Mat3) (ω : Vec3), Sᵀ = S → S.trace = 0 →
      let S2_0 : Mat3 := S * S - ((1 / 3 : ℝ) * invS2 S) • (1 : Mat3)
      (S * S * S * S).trace = (1 / 2 : ℝ) * (invS2 S) ^ 2 ∧
      S2_0ᵀ = S2_0 ∧
      S2_0.trace = 0 ∧
      hsNormSq S2_0 = (1 / 6 : ℝ) * (invS2 S) ^ 2 ∧
      invI2 S ω ≤ (2 / 3 : ℝ) * invS2 S * invW2 ω := by
    intro S ω hSym hTr
    dsimp only
    have h86 := so3_invariant_ring_s4_berry_monodromy_and_basis_free_flip.2.2.1.2.1 S ω hSym hTr
    have hS2_eq : invS2 S = hsNormSq S := h86.1
    have hS2_nn : 0 ≤ invS2 S := by rw [hS2_eq]; exact hsNormSq_nonneg S
    have hI2_eq : invI2 S ω = quadForm ω (S * S) := h86.2.2.1
    have hCH : S * S * S = ((1 / 2 : ℝ) * invS2 S) • S + ((1 / 3 : ℝ) * invS3 S) • (1 : Mat3) :=
      h86.2.2.2.2.2.1
    have htrS2 : (S * S).trace = invS2 S := rfl
    have hS4_tr : (S * S * S * S).trace = (1 / 2 : ℝ) * (invS2 S) ^ 2 := by
      have hmul : S * S * S * S =
          (((1 / 2 : ℝ) * invS2 S) • S + ((1 / 3 : ℝ) * invS3 S) • (1 : Mat3)) * S :=
        congr_arg (· * S) hCH
      rw [hmul, Matrix.add_mul, Matrix.smul_mul, Matrix.smul_mul, Matrix.one_mul,
        Matrix.trace_add, Matrix.trace_smul, Matrix.trace_smul, htrS2, hTr]
      simp only [smul_eq_mul]; ring
    set S2_0 : Mat3 := S * S - ((1 / 3 : ℝ) * invS2 S) • (1 : Mat3)
    have hS20_sym : S2_0ᵀ = S2_0 := by
      dsimp [S2_0]
      rw [Matrix.transpose_sub, Matrix.transpose_mul, Matrix.transpose_smul,
        Matrix.transpose_one, hSym]
    have hS20_tr : S2_0.trace = 0 := by
      dsimp [S2_0]
      rw [Matrix.trace_sub, Matrix.trace_smul, Matrix.trace_one, Fintype.card_fin, htrS2]
      simp only [smul_eq_mul, Nat.cast_ofNat]; ring
    have hS20_hs : hsNormSq S2_0 = (1 / 6 : ℝ) * (invS2 S) ^ 2 := by
      have hsq : hsNormSq S2_0 = (S2_0 * S2_0).trace := by
        unfold hsNormSq hsInner; rw [hS20_sym]
      rw [hsq]
      have hexp : S2_0 * S2_0 =
          S * S * S * S - ((2 / 3 : ℝ) * invS2 S) • (S * S) +
            ((1 / 9 : ℝ) * (invS2 S) ^ 2) • (1 : Mat3) := by
        dsimp [S2_0]
        ext i j
        simp only [Matrix.sub_mul, Matrix.mul_sub, Matrix.smul_mul, Matrix.mul_smul,
          Matrix.one_mul, Matrix.mul_one, Matrix.add_apply, Matrix.sub_apply, Matrix.smul_apply,
          smul_eq_mul, Matrix.mul_assoc]
        ring
      rw [hexp, Matrix.trace_add, Matrix.trace_sub, Matrix.trace_smul, Matrix.trace_smul,
        hS4_tr, htrS2, Matrix.trace_one, Fintype.card_fin]
      simp only [smul_eq_mul, Nat.cast_ofNat]; ring
    have hI2_le : invI2 S ω ≤ (2 / 3 : ℝ) * invS2 S * invW2 ω := by
      have hbd := (thm95_part_b.1 S2_0 ω hS20_sym hS20_tr).2
      have hle_abs : quadForm ω S2_0 ≤ Real.sqrt (2 / 3 : ℝ) * Real.sqrt (hsNormSq S2_0) * invW2 ω :=
        le_trans (le_abs_self _) hbd
      have hconst_eq : Real.sqrt (2 / 3 : ℝ) * Real.sqrt (hsNormSq S2_0) = (1 / 3 : ℝ) * invS2 S := by
        rw [hS20_hs, Real.sqrt_mul (by norm_num : (0 : ℝ) ≤ 1 / 6), Real.sqrt_sq hS2_nn]
        have h13 : Real.sqrt (2 / 3 : ℝ) * Real.sqrt (1 / 6 : ℝ) = 1 / 3 := by
          rw [← Real.sqrt_mul (by norm_num : (0 : ℝ) ≤ 2 / 3)]
          have : (2 / 3 : ℝ) * (1 / 6) = (1 / 3) ^ 2 := by norm_num
          rw [this, Real.sqrt_sq (by norm_num)]
        calc Real.sqrt (2 / 3 : ℝ) * (Real.sqrt (1 / 6 : ℝ) * invS2 S)
            = (Real.sqrt (2 / 3 : ℝ) * Real.sqrt (1 / 6 : ℝ)) * invS2 S := by ring
          _ = (1 / 3 : ℝ) * invS2 S := by rw [h13]
      have hsplit : quadForm ω (S * S) = quadForm ω S2_0 + (1 / 3 : ℝ) * invS2 S * invW2 ω := by
        have hS2_split : S * S = ((1 / 3 : ℝ) * invS2 S) • (1 : Mat3) + S2_0 + 0 := by
          dsimp [S2_0]; abel
        have hdec := quadForm_decomp ω ((1 / 3 : ℝ) * invS2 S) S2_0 0
        have hq0 : quadForm ω (0 : Mat3) = 0 := by simp [quadForm]
        rw [hS2_split, hdec, hq0]; ring
      rw [hI2_eq, hsplit]
      rw [hconst_eq] at hle_abs
      linarith
    exact ⟨hS4_tr, hS20_sym, hS20_tr, hS20_hs, hI2_le⟩
  have hc2_main : ∀ (S P_loc0 P_harm0 : Mat3) (ω : Vec3) (γ_loc μ M_harm : ℝ),
      Sᵀ = S → S.trace = 0 →
      P_loc0ᵀ = P_loc0 → P_loc0.trace = 0 →
      P_harm0ᵀ = P_harm0 → P_harm0.trace = 0 →
      0 < γ_loc → μ < γ_loc → 0 ≤ M_harm →
      γ_loc * (invW2 ω) ^ 2 ≤
        quadForm ω (((2 / 3 : ℝ) * invQ (S + skewOfOmega ω)) • (1 : Mat3) + P_loc0) →
      invI2 S ω ≤ μ * (invW2 ω) ^ 2 →
      hsNormSq P_harm0 ≤ M_harm ^ 2 →
      Real.sqrt (2 / 3 : ℝ) * M_harm / (γ_loc - μ) < invW2 ω →
      2 * invI2 S ω - (4 / 3 : ℝ) * invQ (S + skewOfOmega ω) * invW2 ω -
          2 * quadForm ω P_loc0 - 2 * quadForm ω P_harm0 < 0 ∧
      (0 ≤ μ → (invI1 S ω) ^ 2 ≤ μ * (invW2 ω) ^ 3) := by
    intro S P_loc0 P_harm0 ω γ_loc μ M_harm hS_sym hS_tr _hPl_sym _hPl_tr hPh_sym hPh_tr
      _hγ hμ hM hloc hI2 hPh_hs hW2_gt
    have hgap : 0 < γ_loc - μ := sub_pos.mpr hμ
    have hW2_pos : 0 < invW2 ω := lt_of_le_of_lt (by positivity) hW2_gt
    have hq_loc : quadForm ω (((2 / 3 : ℝ) * invQ (S + skewOfOmega ω)) • (1 : Mat3) + P_loc0) =
        (2 / 3 : ℝ) * invQ (S + skewOfOmega ω) * invW2 ω + quadForm ω P_loc0 := by
      have h := quadForm_decomp ω ((2 / 3 : ℝ) * invQ (S + skewOfOmega ω)) P_loc0 0
      have h0 : quadForm ω (0 : Mat3) = 0 := by simp [quadForm]
      simpa [h0] using h
    rw [hq_loc] at hloc
    have hPh_bd : -quadForm ω P_harm0 ≤ Real.sqrt (2 / 3 : ℝ) * M_harm * invW2 ω := by
      have h1 := (thm95_part_b.1 P_harm0 ω hPh_sym hPh_tr).2
      have h2 : -quadForm ω P_harm0 ≤ |quadForm ω P_harm0| := neg_le_abs _
      have h3 : Real.sqrt (hsNormSq P_harm0) ≤ M_harm := by
        calc Real.sqrt (hsNormSq P_harm0) ≤ Real.sqrt (M_harm ^ 2) := Real.sqrt_le_sqrt hPh_hs
          _ = M_harm := Real.sqrt_sq hM
      have h4 : Real.sqrt (2 / 3 : ℝ) * Real.sqrt (hsNormSq P_harm0) * invW2 ω ≤
          Real.sqrt (2 / 3 : ℝ) * M_harm * invW2 ω := by
        exact mul_le_mul_of_nonneg_right
          (mul_le_mul_of_nonneg_left h3 (Real.sqrt_nonneg _)) (le_of_lt hW2_pos)
      linarith
    have hstrict : Real.sqrt (2 / 3 : ℝ) * M_harm < (γ_loc - μ) * invW2 ω := by
      have hmul := mul_lt_mul_of_pos_left hW2_gt hgap
      rwa [mul_div_cancel₀ _ (ne_of_gt hgap)] at hmul
    have hneg_W2'' : 2 * invI2 S ω - (4 / 3 : ℝ) * invQ (S + skewOfOmega ω) * invW2 ω -
        2 * quadForm ω P_loc0 - 2 * quadForm ω P_harm0 < 0 := by
      have hmul_W2 : Real.sqrt (2 / 3 : ℝ) * M_harm * invW2 ω < (γ_loc - μ) * (invW2 ω) ^ 2 := by
        have := mul_lt_mul_of_pos_right hstrict hW2_pos
        linarith [show (γ_loc - μ) * invW2 ω * invW2 ω = (γ_loc - μ) * (invW2 ω) ^ 2 by ring]
      linarith
    refine ⟨hneg_W2'', fun _hμ_nn => ?_⟩
    have h86 := so3_invariant_ring_s4_berry_monodromy_and_basis_free_flip.2.2.1.2.1 S ω hS_sym hS_tr
    have hlag : (invI1 S ω) ^ 2 ≤ invW2 ω * invI2 S ω := h86.2.2.2.2.2.2.2.2
    calc (invI1 S ω) ^ 2 ≤ invW2 ω * invI2 S ω := hlag
      _ ≤ invW2 ω * (μ * (invW2 ω) ^ 2) := mul_le_mul_of_nonneg_left hI2 (le_of_lt hW2_pos)
      _ = μ * (invW2 ω) ^ 3 := by ring
  refine ⟨⟨hc1_main, ?_⟩,
    fun S P_loc0 P_harm0 ω γ_loc μ M_harm h1 h2 h3 h4 h5 h6 h7 h8 h9 =>
      hc2_main S P_loc0 P_harm0 ω γ_loc μ M_harm h1 h2 h3 h4 h5 h6 h7 h8 h9, ?_⟩
  · -- Sharp attainment of I₂ = (2/3) S₂ W₂
    simp only [invI2, invS2, invW2, vecSqNorm, axisymTidalMat, Matrix.trace, Matrix.diag,
      Matrix.mul_apply, Matrix.mulVec, dotProduct, Matrix.diagonal_apply, Fin.sum_univ_three,
      Fin.reduceEq, ↓reduceIte, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.tail_cons, Matrix.head_cons]
    norm_num
  · -- (c3) Pure S₂/W₂ isotropic-local corollary
    intro S P_harm0 ω β M_harm hS_sym hS_tr hPh_sym hPh_tr hβ0 hβ6 hM hS2_le hPh_hs hW2_gt
    dsimp only
    have h86 := so3_invariant_ring_s4_berry_monodromy_and_basis_free_flip.2.2.1.2.1 S ω hS_sym hS_tr
    have hQ : invQ (S + skewOfOmega ω) = (1 / 4 : ℝ) * invW2 ω - (1 / 2 : ℝ) * invS2 S :=
      h86.2.2.2.1
    have hI2_le := (hc1_main S ω hS_sym hS_tr).2.2.2.2
    have hW2_nn : 0 ≤ invW2 ω := vecSqNorm_nonneg ω
    have hloc : (1 / 6 - (1 / 3 : ℝ) * β) * (invW2 ω) ^ 2 ≤
        quadForm ω (((2 / 3 : ℝ) * invQ (S + skewOfOmega ω)) • (1 : Mat3) + (0 : Mat3)) := by
      have hdec := quadForm_decomp ω ((2 / 3 : ℝ) * invQ (S + skewOfOmega ω)) 0 0
      have hq0 : quadForm ω (0 : Mat3) = 0 := by simp [quadForm]
      have hadd0 : ((2 / 3 : ℝ) * invQ (S + skewOfOmega ω)) • (1 : Mat3) + (0 : Mat3) =
          ((2 / 3 : ℝ) * invQ (S + skewOfOmega ω)) • (1 : Mat3) + (0 : Mat3) + (0 : Mat3) := by abel
      rw [hadd0, hdec, hq0, add_zero, add_zero, hQ]
      nlinarith
    have hI2_bd : invI2 S ω ≤ ((2 / 3 : ℝ) * β) * (invW2 ω) ^ 2 := by nlinarith
    have hgap_eq : (1 / 6 - (1 / 3 : ℝ) * β) - (2 / 3 : ℝ) * β = 1 / 6 - β := by ring
    have hres := (hc2_main S 0 P_harm0 ω (1 / 6 - (1 / 3 : ℝ) * β) ((2 / 3 : ℝ) * β) M_harm
      hS_sym hS_tr Matrix.transpose_zero (Matrix.trace_zero (Fin 3) ℝ) hPh_sym hPh_tr
      (by linarith) (by linarith) hM hloc hI2_bd hPh_hs (by rwa [hgap_eq])).1
    have hq0 : quadForm ω (0 : Mat3) = 0 := by simp [quadForm]
    rw [hq0, mul_zero, sub_zero] at hres
    exact hres

private lemma thm95_part_d :
    let S := reversalWitnessS
    let ω := reversalWitnessOmega
    let P_loc0 := reversalWitnessPloc0
    let P_harm0 := reversalWitnessPharm0
    let P0 := P_loc0 + P_harm0
    let A := S + skewOfOmega ω
    Sᵀ = S ∧ S.trace = 0 ∧
    P_loc0ᵀ = P_loc0 ∧ P_loc0.trace = 0 ∧
    P_harm0ᵀ = P_harm0 ∧ P_harm0.trace = 0 ∧
    invQ A = 13 / 4 ∧
    -- Local-only braking/self-decompression (all 4 diagnostics)
    hsInner S P_loc0 = 6 ∧ 0 < hsInner S P_loc0 ∧
    quadForm ω P_loc0 = 50 ∧ 0 < quadForm ω P_loc0 ∧
    quadForm ω (((2 / 3 : ℝ) * invQ A) • (1 : Mat3) + P_loc0) = 625 / 6 ∧
    0 < quadForm ω (((2 / 3 : ℝ) * invQ A) • (1 : Mat3) + P_loc0) ∧
    2 * invI2 S ω - (4 / 3 : ℝ) * invQ A * invW2 ω - 2 * quadForm ω P_loc0 = -(25 / 3 : ℝ) ∧
    2 * invI2 S ω - (4 / 3 : ℝ) * invQ A * invW2 ω - 2 * quadForm ω P_loc0 < 0 ∧
    -- Exact rational tidal share inside the DNS 43.7%–84.3% band
    hsNormSq P_loc0 = 78 ∧
    hsNormSq P_harm0 = 54 ∧
    hsNormSq P0 = 96 ∧
    Real.sqrt (hsNormSq P_harm0) / Real.sqrt (hsNormSq P0) = 3 / 4 ∧
    (44 / 100 : ℝ) < Real.sqrt (hsNormSq P_harm0) / Real.sqrt (hsNormSq P0) ∧
    Real.sqrt (hsNormSq P_harm0) / Real.sqrt (hsNormSq P0) < 85 / 100 ∧
    (44 / 100 : ℝ) <
      Real.sqrt (hsNormSq P_harm0) / (Real.sqrt (hsNormSq P_loc0) + Real.sqrt (hsNormSq P_harm0)) ∧
    Real.sqrt (hsNormSq P_harm0) / (Real.sqrt (hsNormSq P_loc0) + Real.sqrt (hsNormSq P_harm0)) <
      85 / 100 ∧
    -- Simultaneous sign flip of ALL FOUR diagnostics under tidal coupling
    hsInner S P0 = -12 ∧ hsInner S P0 < 0 ∧
    quadForm ω P0 = -100 ∧ quadForm ω P0 < 0 ∧
    quadForm ω (((2 / 3 : ℝ) * invQ A) • (1 : Mat3) + P0) = -(275 / 6 : ℝ) ∧
    quadForm ω (((2 / 3 : ℝ) * invQ A) • (1 : Mat3) + P0) < 0 ∧
    2 * invI2 S ω - (4 / 3 : ℝ) * invQ A * invW2 ω - 2 * quadForm ω P0 = 875 / 3 ∧
    0 < 2 * invI2 S ω - (4 / 3 : ℝ) * invQ A * invW2 ω - 2 * quadForm ω P0 := by
  dsimp only
  set S := reversalWitnessS
  set ω := reversalWitnessOmega
  set P_loc0 := reversalWitnessPloc0
  set P_harm0 := reversalWitnessPharm0
  set P0 := P_loc0 + P_harm0
  set A := S + skewOfOmega ω
  have hS_sym : Sᵀ = S := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [S, reversalWitnessS]
  have hS_tr : S.trace = 0 := by
    simp [S, reversalWitnessS, Matrix.trace, Matrix.diag, Fin.sum_univ_three]; norm_num
  have hPl_sym : P_loc0ᵀ = P_loc0 := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [P_loc0, reversalWitnessPloc0]
  have hPl_tr : P_loc0.trace = 0 := by
    simp [P_loc0, reversalWitnessPloc0, Matrix.trace, Matrix.diag, Fin.sum_univ_three]; norm_num
  have hPh_sym : P_harm0ᵀ = P_harm0 := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [P_harm0, reversalWitnessPharm0]
  have hPh_tr : P_harm0.trace = 0 := by
    simp [P_harm0, reversalWitnessPharm0, Matrix.trace, Matrix.diag, Fin.sum_univ_three]; norm_num
  have hS2 : invS2 S = 6 := by
    simp [S, reversalWitnessS, invS2, Matrix.trace, Matrix.diag, Matrix.mul_apply,
      Matrix.diagonal_apply, Fin.sum_univ_three]; norm_num
  have hW2 : invW2 ω = 25 := by
    simp [ω, reversalWitnessOmega, invW2, vecSqNorm, Fin.sum_univ_three]; norm_num
  have hI2 : invI2 S ω = 100 := by
    simp [S, ω, reversalWitnessS, reversalWitnessOmega, invI2, vecSqNorm, Matrix.mulVec,
      dotProduct, Matrix.diagonal_apply, Fin.sum_univ_three]; norm_num
  have hQ : invQ A = 13 / 4 := by
    have h86 := so3_invariant_ring_s4_berry_monodromy_and_basis_free_flip.2.2.1.2.1 S ω hS_sym hS_tr
    rw [h86.2.2.2.1, hW2, hS2]; norm_num
  have hSP_loc : hsInner S P_loc0 = 6 := by
    simp [S, P_loc0, reversalWitnessS, reversalWitnessPloc0, hsInner, Matrix.trace, Matrix.diag,
      Matrix.mul_apply, Matrix.diagonal_apply, Fin.sum_univ_three]; norm_num
  have hqP_loc : quadForm ω P_loc0 = 50 := by
    simp [ω, P_loc0, reversalWitnessOmega, reversalWitnessPloc0, quadForm,
      Matrix.diagonal_apply, Fin.sum_univ_three]; norm_num
  have hqLoc_tot : quadForm ω (((2 / 3 : ℝ) * invQ A) • (1 : Mat3) + P_loc0) = 625 / 6 := by
    have hdec := quadForm_decomp ω ((2 / 3 : ℝ) * invQ A) P_loc0 0
    have hq0 : quadForm ω (0 : Mat3) = 0 := by simp [quadForm]
    have hadd : ((2 / 3 : ℝ) * invQ A) • (1 : Mat3) + P_loc0 =
        ((2 / 3 : ℝ) * invQ A) • (1 : Mat3) + P_loc0 + 0 := by abel
    rw [hadd, hdec, hq0, add_zero, hQ, hW2, hqP_loc]; norm_num
  have hW2loc : 2 * invI2 S ω - (4 / 3 : ℝ) * invQ A * invW2 ω - 2 * quadForm ω P_loc0 =
      -(25 / 3 : ℝ) := by
    rw [hI2, hQ, hW2, hqP_loc]; norm_num
  have hhs_loc : hsNormSq P_loc0 = 78 := by
    rw [hsNormSq_expand3]
    simp [P_loc0, reversalWitnessPloc0]; norm_num
  have hhs_harm : hsNormSq P_harm0 = 54 := by
    rw [hsNormSq_expand3]
    simp [P_harm0, reversalWitnessPharm0]; norm_num
  have hhs_tot : hsNormSq P0 = 96 := by
    rw [hsNormSq_expand3]
    simp [P0, P_loc0, P_harm0, reversalWitnessPloc0, reversalWitnessPharm0]; norm_num
  have h6_pos : 0 < Real.sqrt 6 := Real.sqrt_pos.mpr (by norm_num)
  have h6_ne : Real.sqrt 6 ≠ 0 := ne_of_gt h6_pos
  have hsq54 : Real.sqrt 54 = 3 * Real.sqrt 6 := by
    have : (54 : ℝ) = 3 ^ 2 * 6 := by norm_num
    rw [this, Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]
  have hsq96 : Real.sqrt 96 = 4 * Real.sqrt 6 := by
    have : (96 : ℝ) = 4 ^ 2 * 6 := by norm_num
    rw [this, Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]
  have hsq78 : Real.sqrt 78 = Real.sqrt 13 * Real.sqrt 6 := by
    have : (78 : ℝ) = 13 * 6 := by norm_num
    rw [this, Real.sqrt_mul (by norm_num)]
  have hshare : Real.sqrt (hsNormSq P_harm0) / Real.sqrt (hsNormSq P0) = 3 / 4 := by
    rw [hhs_harm, hhs_tot, hsq54, hsq96]
    field_simp [h6_ne]
  have hsum_ratio :
      (44 / 100 : ℝ) <
        Real.sqrt (hsNormSq P_harm0) / (Real.sqrt (hsNormSq P_loc0) + Real.sqrt (hsNormSq P_harm0)) ∧
      Real.sqrt (hsNormSq P_harm0) / (Real.sqrt (hsNormSq P_loc0) + Real.sqrt (hsNormSq P_harm0)) <
        85 / 100 := by
    rw [hhs_harm, hhs_loc, hsq54, hsq78]
    have h13_pos : 0 < Real.sqrt 13 := Real.sqrt_pos.mpr (by norm_num)
    have h13_lo : (36 / 10 : ℝ) < Real.sqrt 13 := by
      have hsq : (36 / 10 : ℝ) ^ 2 < 13 := by norm_num
      have : (36 / 10 : ℝ) ^ 2 < Real.sqrt 13 ^ 2 := by rw [Real.sq_sqrt (by norm_num)]; exact hsq
      nlinarith
    have h13_hi : Real.sqrt 13 < 361 / 100 := by
      have hsq : (13 : ℝ) < (361 / 100 : ℝ) ^ 2 := by norm_num
      have : Real.sqrt 13 ^ 2 < (361 / 100 : ℝ) ^ 2 := by rw [Real.sq_sqrt (by norm_num)]; exact hsq
      nlinarith
    have hsimp : 3 * Real.sqrt 6 / (Real.sqrt 13 * Real.sqrt 6 + 3 * Real.sqrt 6) =
        3 / (Real.sqrt 13 + 3) := by
      have hden : Real.sqrt 13 + 3 ≠ 0 := by linarith
      field_simp [h6_ne, hden]
    rw [hsimp]
    have hden_pos : 0 < Real.sqrt 13 + 3 := by linarith
    constructor
    · rw [lt_div_iff₀ hden_pos]; linarith
    · rw [div_lt_iff₀ hden_pos]; linarith
  have hSP_tot : hsInner S P0 = -12 := by
    simp [S, P0, P_loc0, P_harm0, reversalWitnessS, reversalWitnessPloc0, reversalWitnessPharm0,
      hsInner, Matrix.trace, Matrix.diag, Matrix.mul_apply,
      Matrix.diagonal_apply, Fin.sum_univ_three]; norm_num
  have hqP_tot : quadForm ω P0 = -100 := by
    simp [ω, P0, P_loc0, P_harm0, reversalWitnessOmega, reversalWitnessPloc0, reversalWitnessPharm0,
      quadForm, Matrix.diagonal_apply, Fin.sum_univ_three]; norm_num
  have hqTot_all : quadForm ω (((2 / 3 : ℝ) * invQ A) • (1 : Mat3) + P0) = -(275 / 6 : ℝ) := by
    have hdec := quadForm_decomp ω ((2 / 3 : ℝ) * invQ A) P0 0
    have hq0 : quadForm ω (0 : Mat3) = 0 := by simp [quadForm]
    have hadd : ((2 / 3 : ℝ) * invQ A) • (1 : Mat3) + P0 =
        ((2 / 3 : ℝ) * invQ A) • (1 : Mat3) + P0 + 0 := by abel
    rw [hadd, hdec, hq0, add_zero, hQ, hW2, hqP_tot]; norm_num
  have hW2tot : 2 * invI2 S ω - (4 / 3 : ℝ) * invQ A * invW2 ω - 2 * quadForm ω P0 = 875 / 3 := by
    rw [hI2, hQ, hW2, hqP_tot]; norm_num
  refine ⟨hS_sym, hS_tr, hPl_sym, hPl_tr, hPh_sym, hPh_tr, hQ,
    hSP_loc, by linarith, hqP_loc, by linarith, hqLoc_tot, by linarith, hW2loc, by linarith,
    hhs_loc, hhs_harm, hhs_tot, hshare, by rw [hshare]; norm_num, by rw [hshare]; norm_num,
    hsum_ratio.1, hsum_ratio.2,
    hSP_tot, by linarith, hqP_tot, by linarith, hqTot_all, by linarith, hW2tot, by linarith⟩

/-- **Theorem 95 (`basis_free_tidal_alignment_and_o3_invariant_energy_barrier`):**
100% eigenframe-free, smooth `O(3)`-invariant local/harmonic Ohkitani–Gibbon splitting,
sharp `√(2/3)` traceless tidal envelope, basis-free trapping ceiling (`W₂'' < 0`), and
pure-integer simultaneous sign-reversal witness on the `λ₁ = λ₂ = -1` degeneracy locus:
- **(a)** Exact `HasDerivAt` local/harmonic Ohkitani–Gibbon splitting valid everywhere including
  `|ω| = 0` (reusing Module 34 Thm 86(c)) and full `O(3)` invariance under rotations, reflections,
  and axial sign `σ = ±1`;
- **(b)** Sharp `√(2/3)` traceless tidal envelope `(ωᵀ P ω)² ≤ (2/3) ‖P‖_F² |ω|⁴` and
  `|ωᵀ P ω| ≤ √(2/3) ‖P‖_F |ω|²` with exact attainment on `axisymTidalMat a`, `![0, 0, ω₃]`;
- **(c)** Basis-free quartic trace `tr(S⁴) = ½ S₂²`, `‖S²_∘‖_F² = ⅙ S₂²`, sharp `I₂ ≤ (2/3) S₂ W₂`,
  general basis-free trapping ceiling `W₂'' < 0` with Lagrange stretching envelope, and pure
  `S₂/W₂` isotropic-local corollary (`β ∈ [0, 1/6)`);
- **(d)** Pure-integer basis-free sign-reversal witness matching Cartesian DNS Exp 4's
  `43.7%–84.3%` tidal-share band (`3/4 = 0.75`, sum-ratio `∈ (0.44, 0.85)`) with simultaneous
  sign reversal of all 4 diagnostics (`+6 → -12`, `+50 → -100`, `+625/6 → -275/6`,
  `-25/3 → +875/3`). -/
theorem basis_free_tidal_alignment_and_o3_invariant_energy_barrier :
    -- Part 95(a): Basis-free HasDerivAt Ohkitani–Gibbon splitting & full O(3) invariance
    ((∀ (S P_loc0 P_harm0 : ℝ → Mat3) (ω : ℝ → Vec3) (t : ℝ),
        (S t)ᵀ = S t → (S t).trace = 0 →
        (P_loc0 t)ᵀ = P_loc0 t → (P_loc0 t).trace = 0 →
        (P_harm0 t)ᵀ = P_harm0 t → (P_harm0 t).trace = 0 →
        let Q : ℝ → ℝ := fun τ => invQ (S τ + skewOfOmega (ω τ))
        let P : ℝ → Mat3 := fun τ => ((2 / 3 : ℝ) * Q τ) • (1 : Mat3) + P_loc0 τ + P_harm0 τ
        (∀ i : Fin 3, HasDerivAt (fun τ => ω τ i) ((S t *ᵥ ω t) i) t) →
        (∀ i j : Fin 3,
          HasDerivAt (fun τ => S τ i j)
            (-(S t * S t) i j -
              (1 / 4 : ℝ) * (outerProd (ω t) (ω t) i j - vecSqNorm (ω t) * (1 : Mat3) i j) -
              P t i j) t) →
        (P t)ᵀ = P t ∧
        (P t).trace = 2 * Q t ∧
        HasDerivAt (fun τ => invW2 (ω τ)) (2 * invI1 (S t) (ω t)) t ∧
        HasDerivAt (fun τ => invI1 (S τ) (ω τ))
          (invI2 (S t) (ω t) - (2 / 3 : ℝ) * Q t * invW2 (ω t) -
            quadForm (ω t) (P_loc0 t) - quadForm (ω t) (P_harm0 t)) t ∧
        HasDerivAt (fun τ => 2 * invI1 (S τ) (ω τ))
          (2 * invI2 (S t) (ω t) - (4 / 3 : ℝ) * Q t * invW2 (ω t) -
            2 * quadForm (ω t) (P_loc0 t) - 2 * quadForm (ω t) (P_harm0 t)) t) ∧
      (∀ (R S P_loc0 P_harm0 : Mat3) (ω : Vec3) (σ : ℝ),
        Rᵀ * R = 1 → σ ^ 2 = 1 →
        let S' := R * S * Rᵀ
        let P_loc' := R * P_loc0 * Rᵀ
        let P_harm' := R * P_harm0 * Rᵀ
        let ω' := σ • (R *ᵥ ω)
        quadForm ω' P_loc' = quadForm ω P_loc0 ∧
        quadForm ω' P_harm' = quadForm ω P_harm0 ∧
        hsInner S' P_loc' = hsInner S P_loc0 ∧
        hsInner S' P_harm' = hsInner S P_harm0 ∧
        hsNormSq P_harm' = hsNormSq P_harm0)) ∧
    -- Part 95(b): Sharp √(2/3) basis-free traceless tidal envelope & attainment witness
    ((∀ (P : Mat3) (ω : Vec3), Pᵀ = P → P.trace = 0 →
        (quadForm ω P) ^ 2 ≤ (2 / 3 : ℝ) * hsNormSq P * (invW2 ω) ^ 2 ∧
        |quadForm ω P| ≤ Real.sqrt (2 / 3 : ℝ) * Real.sqrt (hsNormSq P) * invW2 ω) ∧
      (∀ (a ω₃ : ℝ),
        let P := axisymTidalMat a
        let ω : Vec3 := ![0, 0, ω₃]
        Pᵀ = P ∧ P.trace = 0 ∧ hsNormSq P = 6 * a ^ 2 ∧
        quadForm ω P = 2 * a * ω₃ ^ 2 ∧
        (quadForm ω P) ^ 2 = (2 / 3 : ℝ) * hsNormSq P * (invW2 ω) ^ 2)) ∧
    -- Part 95(c): Basis-free quartic trace, I₂ ≤ (2/3) S₂ W₂, trapping ceiling & corollary
    (((∀ (S : Mat3) (ω : Vec3), Sᵀ = S → S.trace = 0 →
          let S2_0 : Mat3 := S * S - ((1 / 3 : ℝ) * invS2 S) • (1 : Mat3)
          (S * S * S * S).trace = (1 / 2 : ℝ) * (invS2 S) ^ 2 ∧
          S2_0ᵀ = S2_0 ∧
          S2_0.trace = 0 ∧
          hsNormSq S2_0 = (1 / 6 : ℝ) * (invS2 S) ^ 2 ∧
          invI2 S ω ≤ (2 / 3 : ℝ) * invS2 S * invW2 ω) ∧
        invI2 (axisymTidalMat 1) (![0, 0, 1] : Vec3) =
          (2 / 3 : ℝ) * invS2 (axisymTidalMat 1) * invW2 (![0, 0, 1] : Vec3)) ∧
      (∀ (S P_loc0 P_harm0 : Mat3) (ω : Vec3) (γ_loc μ M_harm : ℝ),
        Sᵀ = S → S.trace = 0 →
        P_loc0ᵀ = P_loc0 → P_loc0.trace = 0 →
        P_harm0ᵀ = P_harm0 → P_harm0.trace = 0 →
        0 < γ_loc → μ < γ_loc → 0 ≤ M_harm →
        let A := S + skewOfOmega ω
        let P_loc := ((2 / 3 : ℝ) * invQ A) • (1 : Mat3) + P_loc0
        γ_loc * (invW2 ω) ^ 2 ≤ quadForm ω P_loc →
        invI2 S ω ≤ μ * (invW2 ω) ^ 2 →
        hsNormSq P_harm0 ≤ M_harm ^ 2 →
        Real.sqrt (2 / 3 : ℝ) * M_harm / (γ_loc - μ) < invW2 ω →
        2 * invI2 S ω - (4 / 3 : ℝ) * invQ A * invW2 ω -
            2 * quadForm ω P_loc0 - 2 * quadForm ω P_harm0 < 0 ∧
        (0 ≤ μ → (invI1 S ω) ^ 2 ≤ μ * (invW2 ω) ^ 3)) ∧
      (∀ (S P_harm0 : Mat3) (ω : Vec3) (β M_harm : ℝ),
        Sᵀ = S → S.trace = 0 →
        P_harm0ᵀ = P_harm0 → P_harm0.trace = 0 →
        0 ≤ β → β < 1 / 6 → 0 ≤ M_harm →
        invS2 S ≤ β * invW2 ω →
        hsNormSq P_harm0 ≤ M_harm ^ 2 →
        Real.sqrt (2 / 3 : ℝ) * M_harm / (1 / 6 - β) < invW2 ω →
        let A := S + skewOfOmega ω
        2 * invI2 S ω - (4 / 3 : ℝ) * invQ A * invW2 ω - 2 * quadForm ω P_harm0 < 0)) ∧
    -- Part 95(d): Pure-integer basis-free tidal sign-reversal witness (DNS Exp 4 band)
    (let S := reversalWitnessS
     let ω := reversalWitnessOmega
     let P_loc0 := reversalWitnessPloc0
     let P_harm0 := reversalWitnessPharm0
     let P0 := P_loc0 + P_harm0
     let A := S + skewOfOmega ω
     Sᵀ = S ∧ S.trace = 0 ∧
     P_loc0ᵀ = P_loc0 ∧ P_loc0.trace = 0 ∧
     P_harm0ᵀ = P_harm0 ∧ P_harm0.trace = 0 ∧
     invQ A = 13 / 4 ∧
     hsInner S P_loc0 = 6 ∧ 0 < hsInner S P_loc0 ∧
     quadForm ω P_loc0 = 50 ∧ 0 < quadForm ω P_loc0 ∧
     quadForm ω (((2 / 3 : ℝ) * invQ A) • (1 : Mat3) + P_loc0) = 625 / 6 ∧
     0 < quadForm ω (((2 / 3 : ℝ) * invQ A) • (1 : Mat3) + P_loc0) ∧
     2 * invI2 S ω - (4 / 3 : ℝ) * invQ A * invW2 ω - 2 * quadForm ω P_loc0 = -(25 / 3 : ℝ) ∧
     2 * invI2 S ω - (4 / 3 : ℝ) * invQ A * invW2 ω - 2 * quadForm ω P_loc0 < 0 ∧
     hsNormSq P_loc0 = 78 ∧
     hsNormSq P_harm0 = 54 ∧
     hsNormSq P0 = 96 ∧
     Real.sqrt (hsNormSq P_harm0) / Real.sqrt (hsNormSq P0) = 3 / 4 ∧
     (44 / 100 : ℝ) < Real.sqrt (hsNormSq P_harm0) / Real.sqrt (hsNormSq P0) ∧
     Real.sqrt (hsNormSq P_harm0) / Real.sqrt (hsNormSq P0) < 85 / 100 ∧
     (44 / 100 : ℝ) <
       Real.sqrt (hsNormSq P_harm0) / (Real.sqrt (hsNormSq P_loc0) + Real.sqrt (hsNormSq P_harm0)) ∧
     Real.sqrt (hsNormSq P_harm0) / (Real.sqrt (hsNormSq P_loc0) + Real.sqrt (hsNormSq P_harm0)) <
       85 / 100 ∧
     hsInner S P0 = -12 ∧ hsInner S P0 < 0 ∧
     quadForm ω P0 = -100 ∧ quadForm ω P0 < 0 ∧
     quadForm ω (((2 / 3 : ℝ) * invQ A) • (1 : Mat3) + P0) = -(275 / 6 : ℝ) ∧
     quadForm ω (((2 / 3 : ℝ) * invQ A) • (1 : Mat3) + P0) < 0 ∧
     2 * invI2 S ω - (4 / 3 : ℝ) * invQ A * invW2 ω - 2 * quadForm ω P0 = 875 / 3 ∧
     0 < 2 * invI2 S ω - (4 / 3 : ℝ) * invQ A * invW2 ω - 2 * quadForm ω P0) :=
  ⟨thm95_part_a, thm95_part_b, thm95_part_c, thm95_part_d⟩

end

end F02NavierStokes.NestedBallTidalCouplingAndCKNBarriers
