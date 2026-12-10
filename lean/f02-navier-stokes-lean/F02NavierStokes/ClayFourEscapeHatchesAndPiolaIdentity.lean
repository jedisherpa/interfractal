import F02NavierStokes.PressureHessianVieillefosseAndSelfDecompression
import Mathlib.Analysis.InnerProductSpace.Projection.Basic
import Mathlib.Analysis.MeanInequalities

/-!
# Module 29: Clay 3D Navier–Stokes Escape Hatches #1–#4, Piola–Pressure-Hessian Identity, and Indefiniteness Witnesses

Machine-checked Lean 4.35.0 formalization of **Theorems 54–62**, certifying all nine
adversarially verified analytical theorems across Clay 3D Navier–Stokes Escape Hatches #1–#4:

1. **Theorem 54 (`hatch1_borderline_polygon_and_seven_sixths_ceiling`):**
   - Exact Hatch #1 borderline `β = α - (m - 1)` polygon (`1 ≤ m`, `α ≤ 1/2`):
     `β ≤ α`, finite energy `4α + β - 2m ≥ 0 ↔ (3m - 1)/5 ≤ α` forces `m ≤ 7/6`,
     Leray–Hopf dissipation `2α + β - 2m > -1 ↔ m - 2/3 < α` forces strict `m < 7/6`,
     `(3m - 1)/5 > m - 2/3` on `m < 7/6` with unique triple point `(7/6, 1/2, 1/3)`,
     ESŠ `L³` exponent `6α - 4m + 1 ≤ 0` with equality iff `(1, 1/2, 1/2)`, velocity Type I
     collapses the polygon to `(1, 1/2, 1/2)`, and exact CKN `L³` dominance identity
     `(4α - 2m)/β - (4α - 3m + 1)/α = (m - 1)(5α - 3m + 1)/(α β) ≥ 0`.
2. **Theorem 55 (`isotropic_core_restricted_euler_strain_dominance`):**
   - Exact isotropic Gaussian self-decompression constant `G_A(1) = (3/2) ∫₀¹ μ²(1 - μ²) dμ = 1/5`.
   - Traceless strain bounds `(3/2) σ² ≤ s₂ ≤ 6 σ²` and Restricted Euler `c_S^RE ∈ [-1/2, 1]`.
   - Under `σ̇ = c_S σ² - (1/10) ω²`, Type I (`σ̇ ≥ σ²`) with `ω > 0` is impossible for `c_S ≤ 1`,
     forces `Q ≤ -(1/2) σ² < 0` even at the prolate jet limit `c_S = 2` (`s₂ = 6 σ²`), and mere
     Restricted-Euler non-decay universally forces `Q ≤ (1/3) s₂ - (5/2) σ² ≤ -(1/2) σ² < 0`.
3. **Theorem 56 (`biot_savart_radial_cutoff_constants_and_hatch2_closure`):**
   - Optimal `C¹` quartic radial cutoff `χ*(s) = 1 - 4s³ + 3s⁴` (`χ*(0) = 1`, `χ*(1) = 0`,
     `(χ*)'(1) = 0`, `(χ*)' ≤ 0` on `[0, 1]`, `∫₀¹ χ* = 3/5`, `∫₀¹ ((χ*)'(s))²/s² = 24/5`).
   - Exact AM–GM / `rpow` optimization bounds yielding `C_E = (15 π² / 128)^(1/5)` (with exact
     attainment) and spherical-split `C_Ω = (9/32)^(1/3)` (exact `π` cancellation).
   - Exact Hatch #2 closure arithmetic: pointwise energy closure `A_E ≤ A_sw ↔ α ≤ (2/5) m`
     (unconditional for `α ≤ 1/2, m ≥ 5/4`), unique triple point `(5/4, 1/2)` with `A = 3/4`,
     ordering between `A_E` and `A_LH`, and left-edge ceiling `m < 15/13`.
4. **Theorem 57 (`q0_sharp_ejection_bound_and_eigen_alignment`):**
   - Trig-free SOS identity `r⁶ - 54 (λ₁ λ₂ λ₃)² = 2 (λ₁ - λ₂)² (λ₁ + 2 λ₂)² (2 λ₁ + λ₂)²`,
     linear lower bound `-3R ≥ ((3/2) σ̂ - 1/√6) r³` with critical threshold `σ̂ > √6/9 ⇒ -3R > 0`.
   - Sharp cubic branch `-3R - 3 σ³ = 3 (λ₁ - σ)(λ₁² + λ₁ σ + σ² - ½ r²) ≥ 0` for `σ̂ ≥ 1/√6`,
     unified `Phi_Q` lower and symmetric `-Phi_Q(-σ̂)` upper bounds.
   - Universal eigenvector identity (all `Q ∈ ℝ`): `S ω = λ ω, ω ≠ 0 ⇒ -R = λ³ + Q λ`.
   - Zero-threshold `c₃ = 0` ejection: `c₃ = 0 ∧ σ > 0 ⇒ -3R > 0`.
5. **Theorem 58 (`q0_strain_ejection_dilemma_and_viscous_decomp`):**
   - Exact `Q = 0` strain–ejection balance `dQ + dE_S = σ̂ r³` and strict braking/ejection dilemma.
   - Exact pointwise viscous identity `-tr(A ΔA) = ΔQ + (‖∇S‖_F² - ½ ‖∇ω‖_F²)` (with `HasDerivAt`
     certification of `ΔQ`) and exact vanishing on planar shear layers `A = u E₁₂`.
6. **Theorem 59 (`axisymmetric_wall_corner_centrifugal_and_gamma_dissipation`):**
   - Exact Hou–Luo wall-corner identity `Q = -a²`, `R = 0`, `S ω = a ω`, `tr Π = 2 Q`, and
     `-tr(S Π°) = 2 a (a² + Π_zz)`.
   - Exact centrifugal swirl-energy radius law `2 E_θ / G₂ ≤ 2 E₀ / G₂` and abstract Hilbert-space
     orthogonal projection monotonicity `K₁ ≤ K₂ ⇒ ‖P_{K₁} x‖² ≤ ‖P_{K₂} x‖²`.
   - Exact cylindrical `Γ` `L^p` (`p = 2k + 2`) dissipation identity on `[0, R]` via FTC:
     `∫₀ᴿ (Γ'' - Γ'/r) Γ^(p-1) r dr = -(p - 1) ∫₀ᴿ Γ^(p-2) (Γ')² r dr ≤ 0`.
7. **Theorem 60 (`betchov_miller_eigenvalue_sharp_bound_and_gronwall`):**
   - Universal (non-traceless!) 3×3 determinant split `det A = det S + ¼ ωᵀ S ω`.
   - Exact traceless eigenvalue identity `-4 λ₁ λ₂ λ₃ = 2 λ₂ s₂ - 4 λ₂³ ≤ 2 λ₂⁺ s₂ - 4 (λ₂⁺)³`,
     lower bound `8 (λ₂⁺)³`, and sharpness of `c_* = 2` via `(1, ε, -1 - ε)`.
   - General scale-critical Young absorption (`0 < θ < 1`), concrete `θ = 1/2` (`M²/(2ν)`) and
     `θ = 1/4` (`27 M⁴/(128 ν³)`) bounds, smallness decay (`M ≤ ν ⇒ Ω' ≤ 0`), and Grönwall closure.
8. **Theorem 61 (`piola_pressure_hessian_algebraic_identity`):**
   - Classical 3×3 adjugate `adjMat3 A` satisfying `A * adjMat3 A = det A • I`,
     `adjMat3 A = A² + Q I`, `symPart (adjMat3 A) = S² + ¼ ω⊗ω - ½ ‖S‖_F² I`,
     exact quartic ring identities `4 tr(adj(A) Π) = 4 tr((S²)° Π°) + ωᵀ Π° ω + (8/3) Q²`
     and `4 tr(adj(A) Π) = 4 tr(S² Π) + ωᵀ Π ω - 4 ‖S‖_F² Q`, `‖(S²)°‖_F² = (1/6) ‖S‖_F⁴`,
     and measure-integrated Piola corollary `∫ tr(adj(A) Π) = 0 ⇒ 4 J_det + K_om = -(8/3) ∫ Q² ≤ 0`.
9. **Theorem 62 (`weighted_pressure_hessian_indefiniteness_witnesses`):**
   - Pointwise oddness `I_p(-A, P) = -I_p(A, P)` and `HasDerivAt`-certified divergence-free
     resonant triad `u_tri` with exact pressure `Δ p_tri = 2 Q_tri` achieving
     `⟨I_4(±u_tri)⟩ = ∓25/8` on `[0, 2π]³`.
   - `HasDerivAt`-certified 3-mode 2.5D flow `u_25d(ε)` with exact `p_25d = ¼(cos 2x + cos 2y)`
     (`Δ p_25d = 2 Q`) achieving `⟨ωᵀ Π ω⟩ = -ε²/4`, `⟨|S ω|²⟩ = ε²/4`, and
     `⟨|S ω|² - ωᵀ Π ω⟩ = ε²/2`.
   - `HasDerivAt`-certified 3-term perturbation `u_eps(ε)` with exact 4-term `p_eps`
     (`Δ p_eps = 2 Q_eps`) achieving exact quartic torus averages `⟨Q²⟩ = (3/4) ε² + (1/4) ε⁴`,
     `⟨J_det⟩ = -(1/24) ε - (1/6) ε² - (7/192) ε⁴`, `⟨K_om⟩ = (1/6) ε - (4/3) ε² - (25/48) ε⁴`,
     verifying Theorem 61 (`4 ⟨J_det⟩ + ⟨K_om⟩ = -(8/3) ⟨Q²⟩`), attaining both strict signs for
     both `J_det` and `K_om`, and proving unboundedness of `J_det / ⟨Q²⟩` and `K_om / ⟨Q²⟩` above
     and below as `ε → 0`.

Zero `sorry`, zero custom axioms, `-DautoImplicit=false`.
-/

namespace F02NavierStokes.ClayFourEscapeHatchesAndPiolaIdentity

open scoped BigOperators RealInnerProductSpace
open Matrix
open MeasureTheory
open F02NavierStokes.LinearAlgebra3D hiding symPart skewPart
open F02NavierStokes.ContinuumLambQuadrupoleAndScaleCriticalDepletion
open F02NavierStokes.PressureHessianVieillefosseAndSelfDecompression

noncomputable section

-- ============================================================================
-- Section 0: Core Helpers, Definitions, and Exact 3D Fourier Torus Engine
-- ============================================================================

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

private lemma m3_sum_expand (A : Mat3) :
    A.trace = A 0 0 + A 1 1 + A 2 2 := by
  simp only [Matrix.trace, Matrix.diag, Fin.sum_univ_three, add_assoc]

private lemma hsNormSq_expand (M : Mat3) :
    hsNormSq M =
      M 0 0 ^ 2 + M 0 1 ^ 2 + M 0 2 ^ 2 +
      M 1 0 ^ 2 + M 1 1 ^ 2 + M 1 2 ^ 2 +
      M 2 0 ^ 2 + M 2 1 ^ 2 + M 2 2 ^ 2 := by
  rw [hsNormSq_eq_sum]
  simp only [Fin.sum_univ_three, Fin.isValue]
  ring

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

/-- Optimal `C¹` quartic radial Biot–Savart cutoff `χ*(s) = 1 - 4 s³ + 3 s⁴`. -/
def chiStar (s : ℝ) : ℝ := 1 - 4 * s ^ 3 + 3 * s ^ 4

/-- Exact derivative `(χ*)'(s) = -12 s² + 12 s³`. -/
def chiStarDeriv (s : ℝ) : ℝ := -12 * s ^ 2 + 12 * s ^ 3

/-- Sharp `C¹`-smooth convex lower bound `Φ_Q(σ̂)` for `-3R / ‖S‖_F³` on the `Q = 0` manifold. -/
def phiQ (sh : ℝ) : ℝ :=
  if sh ≤ 1 / Real.sqrt 6 then (3 / 2 : ℝ) * sh - 1 / Real.sqrt 6 else 3 * sh ^ 3

/-- Classical `3×3` adjugate (cofactor-transpose) matrix `adjMat3 A` satisfying
`A * adjMat3 A = det A • I`. -/
def adjMat3 (A : Mat3) : Mat3 :=
  Matrix.of
    ![![A 1 1 * A 2 2 - A 1 2 * A 2 1,
        -(A 0 1 * A 2 2 - A 0 2 * A 2 1),
        A 0 1 * A 1 2 - A 0 2 * A 1 1],
      ![-(A 1 0 * A 2 2 - A 1 2 * A 2 0),
        A 0 0 * A 2 2 - A 0 2 * A 2 0,
        -(A 0 0 * A 1 2 - A 0 2 * A 1 0)],
      ![A 1 0 * A 2 1 - A 1 1 * A 2 0,
        -(A 0 0 * A 2 1 - A 0 1 * A 2 0),
        A 0 0 * A 1 1 - A 0 1 * A 1 0]]

/-- Normalized `[0, 2π]³` iterated Lebesgue torus average `⟨f⟩_{𝕋³}`. -/
def torusAvg (f : ℝ → ℝ → ℝ → ℝ) : ℝ :=
  (1 / (2 * Real.pi) ^ 3) *
    (∫ x in (0 : ℝ)..2 * Real.pi,
      ∫ y in (0 : ℝ)..2 * Real.pi,
        ∫ z in (0 : ℝ)..2 * Real.pi, f x y z)

-- ============================================================================
-- Section 0.1: Certified Integer-Coefficient 3D Fourier Polynomial Engine
-- ============================================================================

/-- A single 3D real Fourier mode `a cos(kx·x + ky·y + kz·z) + b sin(kx·x + ky·y + kz·z)`. -/
structure IntTrigMode where
  kx : ℤ
  ky : ℤ
  kz : ℤ
  a : ℤ
  b : ℤ
  deriving DecidableEq, Repr

/-- Finite sum of 3D integer-coefficient Fourier modes. -/
abbrev IntTrig := List IntTrigMode

/-- Real-valued evaluation of a single Fourier mode at `(x, y, z)`. -/
def evalMode (m : IntTrigMode) (x y z : ℝ) : ℝ :=
  (m.a : ℝ) * Real.cos ((m.kx : ℝ) * x + (m.ky : ℝ) * y + (m.kz : ℝ) * z) +
  (m.b : ℝ) * Real.sin ((m.kx : ℝ) * x + (m.ky : ℝ) * y + (m.kz : ℝ) * z)

/-- Real-valued evaluation of a finite 3D Fourier polynomial at `(x, y, z)`. -/
def evalIntTrig (L : IntTrig) (x y z : ℝ) : ℝ :=
  (L.map fun m => evalMode m x y z).sum

/-- Scale all Fourier mode coefficients by an integer `c`. -/
def intTrigScale (c : ℤ) (L : IntTrig) : IntTrig :=
  L.map fun m => { m with a := c * m.a, b := c * m.b }

/-- Exact partial derivative operators `∂_x, ∂_y, ∂_z` on Fourier modes. -/
def diffModeX (m : IntTrigMode) : IntTrigMode :=
  { m with a := m.kx * m.b, b := -(m.kx * m.a) }

def diffModeY (m : IntTrigMode) : IntTrigMode :=
  { m with a := m.ky * m.b, b := -(m.ky * m.a) }

def diffModeZ (m : IntTrigMode) : IntTrigMode :=
  { m with a := m.kz * m.b, b := -(m.kz * m.a) }

def intTrigDiffX (L : IntTrig) : IntTrig := L.map diffModeX
def intTrigDiffY (L : IntTrig) : IntTrig := L.map diffModeY
def intTrigDiffZ (L : IntTrig) : IntTrig := L.map diffModeZ

/-- Exact factor-2 product of two Fourier modes, keeping all coefficients in `ℤ`. -/
def mulMode2 (m₁ m₂ : IntTrigMode) : IntTrig :=
  [{ kx := m₁.kx + m₂.kx, ky := m₁.ky + m₂.ky, kz := m₁.kz + m₂.kz,
     a := m₁.a * m₂.a - m₁.b * m₂.b, b := m₁.a * m₂.b + m₁.b * m₂.a },
   { kx := m₁.kx - m₂.kx, ky := m₁.ky - m₂.ky, kz := m₁.kz - m₂.kz,
     a := m₁.a * m₂.a + m₁.b * m₂.b, b := m₁.b * m₂.a - m₁.a * m₂.b }]

/-- Exact factor-2 product of two 3D Fourier polynomials (`eval = 2 * eval₁ * eval₂`). -/
def intTrigMul2 (L₁ L₂ : IntTrig) : IntTrig :=
  L₁.flatMap fun m₁ => L₂.flatMap fun m₂ => mulMode2 m₁ m₂

/-- Canonicalize mode frequency sign so the first nonzero wavenumber is positive. -/
def canonMode (m : IntTrigMode) : IntTrigMode :=
  if m.kx < 0 ∨ (m.kx = 0 ∧ m.ky < 0) ∨ (m.kx = 0 ∧ m.ky = 0 ∧ m.kz < 0) then
    { kx := -m.kx, ky := -m.ky, kz := -m.kz, a := m.a, b := -m.b }
  else if m.kx = 0 ∧ m.ky = 0 ∧ m.kz = 0 then
    { kx := 0, ky := 0, kz := 0, a := m.a, b := 0 }
  else m

/-- Insert and combine a mode into a normalized mode list. -/
def insertMode (m : IntTrigMode) : IntTrig → IntTrig
  | [] => if m.a = 0 ∧ m.b = 0 then [] else [m]
  | h :: t =>
    if m.kx = h.kx ∧ m.ky = h.ky ∧ m.kz = h.kz then
      let a' := m.a + h.a
      let b' := m.b + h.b
      if a' = 0 ∧ b' = 0 then t else { h with a := a', b := b' } :: t
    else h :: insertMode m t

/-- Combine like frequencies and drop vanishing modes. -/
def intTrigNorm (L : IntTrig) : IntTrig :=
  L.foldr (fun m acc => insertMode (canonMode m) acc) []

/-- Exact constant (zero-frequency) mode sum `⟨evalIntTrig L⟩_{𝕋³}`. -/
def intTrigConst (L : IntTrig) : ℤ :=
  L.foldr (fun m acc => if m.kx = 0 ∧ m.ky = 0 ∧ m.kz = 0 then m.a + acc else acc) 0

/-- Exact factor-2 row inner product of a single mode against a Fourier polynomial. -/
def intTrigInnerRow (m₁ : IntTrigMode) (L₂ : IntTrig) : ℤ :=
  L₂.foldr (fun m₂ acc2 =>
    (if m₁.kx + m₂.kx = 0 ∧ m₁.ky + m₂.ky = 0 ∧ m₁.kz + m₂.kz = 0 then
      m₁.a * m₂.a - m₁.b * m₂.b else 0) +
    (if m₁.kx - m₂.kx = 0 ∧ m₁.ky - m₂.ky = 0 ∧ m₁.kz - m₂.kz = 0 then
      m₁.a * m₂.a + m₁.b * m₂.b else 0) + acc2) 0

/-- Exact factor-2 `L²(𝕋³)` inner product `2 * ⟨evalIntTrig L₁ * evalIntTrig L₂⟩_{𝕋³}`. -/
def intTrigInner2 (L₁ L₂ : IntTrig) : ℤ :=
  L₁.foldr (fun m₁ acc1 => intTrigInnerRow m₁ L₂ + acc1) 0

private lemma evalIntTrig_nil (x y z : ℝ) : evalIntTrig [] x y z = 0 := rfl

private lemma evalIntTrig_cons (m : IntTrigMode) (L : IntTrig) (x y z : ℝ) :
    evalIntTrig (m :: L) x y z = evalMode m x y z + evalIntTrig L x y z := rfl

private lemma evalIntTrig_append (L₁ L₂ : IntTrig) (x y z : ℝ) :
    evalIntTrig (L₁ ++ L₂) x y z = evalIntTrig L₁ x y z + evalIntTrig L₂ x y z := by
  simp only [evalIntTrig, List.map_append, List.sum_append]

private lemma evalIntTrig_scale (c : ℤ) (L : IntTrig) (x y z : ℝ) :
    evalIntTrig (intTrigScale c L) x y z = (c : ℝ) * evalIntTrig L x y z := by
  induction L with
  | nil => simp only [intTrigScale, List.map_nil, evalIntTrig_nil, mul_zero]
  | cons m t ih =>
    simp only [intTrigScale, List.map_cons, evalIntTrig_cons]
    have hm : evalMode { m with a := c * m.a, b := c * m.b } x y z =
        (c : ℝ) * evalMode m x y z := by
      simp only [evalMode, Int.cast_mul]
      ring
    rw [hm, ← intTrigScale, ih]
    ring

private lemma hasDerivAt_evalMode_x (m : IntTrigMode) (x y z : ℝ) :
    HasDerivAt (fun x' => evalMode m x' y z) (evalMode (diffModeX m) x y z) x := by
  have hθ : HasDerivAt (fun x' => (m.kx : ℝ) * x' + (m.ky : ℝ) * y + (m.kz : ℝ) * z)
      (m.kx : ℝ) x := by
    have h1 : HasDerivAt (fun x' => (m.kx : ℝ) * x') (m.kx : ℝ) x :=
      ((hasDerivAt_id' x).const_mul (m.kx : ℝ)).congr_deriv (mul_one _)
    exact ((h1.add_const ((m.ky : ℝ) * y)).add_const ((m.kz : ℝ) * z))
  have hc := (hθ.cos).const_mul (m.a : ℝ)
  have hs := (hθ.sin).const_mul (m.b : ℝ)
  refine (hc.fun_add hs).congr_deriv ?_
  simp only [evalMode, diffModeX, Int.cast_neg, Int.cast_mul]
  ring

private lemma hasDerivAt_evalMode_y (m : IntTrigMode) (x y z : ℝ) :
    HasDerivAt (fun y' => evalMode m x y' z) (evalMode (diffModeY m) x y z) y := by
  have hθ : HasDerivAt (fun y' => (m.kx : ℝ) * x + (m.ky : ℝ) * y' + (m.kz : ℝ) * z)
      (m.ky : ℝ) y := by
    have h1 : HasDerivAt (fun y' => (m.ky : ℝ) * y') (m.ky : ℝ) y :=
      ((hasDerivAt_id' y).const_mul (m.ky : ℝ)).congr_deriv (mul_one _)
    exact ((h1.const_add ((m.kx : ℝ) * x)).add_const ((m.kz : ℝ) * z))
  have hc := (hθ.cos).const_mul (m.a : ℝ)
  have hs := (hθ.sin).const_mul (m.b : ℝ)
  refine (hc.fun_add hs).congr_deriv ?_
  simp only [evalMode, diffModeY, Int.cast_neg, Int.cast_mul]
  ring

private lemma hasDerivAt_evalMode_z (m : IntTrigMode) (x y z : ℝ) :
    HasDerivAt (fun z' => evalMode m x y z') (evalMode (diffModeZ m) x y z) z := by
  have hθ : HasDerivAt (fun z' => (m.kx : ℝ) * x + (m.ky : ℝ) * y + (m.kz : ℝ) * z')
      (m.kz : ℝ) z := by
    have h1 : HasDerivAt (fun z' => (m.kz : ℝ) * z') (m.kz : ℝ) z :=
      ((hasDerivAt_id' z).const_mul (m.kz : ℝ)).congr_deriv (mul_one _)
    exact (h1.const_add ((m.kx : ℝ) * x + (m.ky : ℝ) * y))
  have hc := (hθ.cos).const_mul (m.a : ℝ)
  have hs := (hθ.sin).const_mul (m.b : ℝ)
  refine (hc.fun_add hs).congr_deriv ?_
  simp only [evalMode, diffModeZ, Int.cast_neg, Int.cast_mul]
  ring

private lemma hasDerivAt_evalIntTrig_x (L : IntTrig) (x y z : ℝ) :
    HasDerivAt (fun x' => evalIntTrig L x' y z) (evalIntTrig (intTrigDiffX L) x y z) x := by
  induction L with
  | nil => exact hasDerivAt_const x (0 : ℝ)
  | cons m t ih => exact (hasDerivAt_evalMode_x m x y z).fun_add ih

private lemma hasDerivAt_evalIntTrig_y (L : IntTrig) (x y z : ℝ) :
    HasDerivAt (fun y' => evalIntTrig L x y' z) (evalIntTrig (intTrigDiffY L) x y z) y := by
  induction L with
  | nil => exact hasDerivAt_const y (0 : ℝ)
  | cons m t ih => exact (hasDerivAt_evalMode_y m x y z).fun_add ih

private lemma hasDerivAt_evalIntTrig_z (L : IntTrig) (x y z : ℝ) :
    HasDerivAt (fun z' => evalIntTrig L x y z') (evalIntTrig (intTrigDiffZ L) x y z) z := by
  induction L with
  | nil => exact hasDerivAt_const z (0 : ℝ)
  | cons m t ih => exact (hasDerivAt_evalMode_z m x y z).fun_add ih

private lemma evalIntTrig_mulMode2 (m₁ m₂ : IntTrigMode) (x y z : ℝ) :
    evalIntTrig (mulMode2 m₁ m₂) x y z = 2 * evalMode m₁ x y z * evalMode m₂ x y z := by
  set θ₁ : ℝ := (m₁.kx : ℝ) * x + (m₁.ky : ℝ) * y + (m₁.kz : ℝ) * z
  set θ₂ : ℝ := (m₂.kx : ℝ) * x + (m₂.ky : ℝ) * y + (m₂.kz : ℝ) * z
  have hadd : ((m₁.kx + m₂.kx : ℤ) : ℝ) * x + ((m₁.ky + m₂.ky : ℤ) : ℝ) * y +
      ((m₁.kz + m₂.kz : ℤ) : ℝ) * z = θ₁ + θ₂ := by
    simp only [θ₁, θ₂, Int.cast_add]; ring
  have hsub : ((m₁.kx - m₂.kx : ℤ) : ℝ) * x + ((m₁.ky - m₂.ky : ℤ) : ℝ) * y +
      ((m₁.kz - m₂.kz : ℤ) : ℝ) * z = θ₁ - θ₂ := by
    simp only [θ₁, θ₂, Int.cast_sub]; ring
  simp only [mulMode2, evalIntTrig, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil,
    add_zero, evalMode]
  rw [hadd, hsub]
  simp only [Real.cos_add, Real.cos_sub, Real.sin_add, Real.sin_sub,
    Int.cast_add, Int.cast_sub, Int.cast_mul, θ₁, θ₂]
  ring

private lemma evalIntTrig_mul2 (L₁ L₂ : IntTrig) (x y z : ℝ) :
    evalIntTrig (intTrigMul2 L₁ L₂) x y z = 2 * evalIntTrig L₁ x y z * evalIntTrig L₂ x y z := by
  have hinner : ∀ m₁ : IntTrigMode,
      evalIntTrig (L₂.flatMap fun m₂ => mulMode2 m₁ m₂) x y z =
        2 * evalMode m₁ x y z * evalIntTrig L₂ x y z := by
    intro m₁
    induction L₂ with
    | nil => simp only [List.flatMap_nil, evalIntTrig_nil, mul_zero]
    | cons m₂ t₂ ih₂ =>
      simp only [List.flatMap_cons, evalIntTrig_append, evalIntTrig_mulMode2, evalIntTrig_cons, ih₂]
      ring
  induction L₁ with
  | nil => simp only [intTrigMul2, List.flatMap_nil, evalIntTrig_nil, mul_zero, zero_mul]
  | cons m₁ t₁ ih₁ =>
    simp only [intTrigMul2, List.flatMap_cons, evalIntTrig_append, evalIntTrig_cons]
    rw [hinner m₁, ← intTrigMul2, ih₁]
    ring

private lemma evalMode_canonMode (m : IntTrigMode) (x y z : ℝ) :
    evalMode (canonMode m) x y z = evalMode m x y z := by
  dsimp only [canonMode]
  split_ifs with hneg hzero
  · have hθ : ((-m.kx : ℤ) : ℝ) * x + ((-m.ky : ℤ) : ℝ) * y + ((-m.kz : ℤ) : ℝ) * z =
        -((m.kx : ℝ) * x + (m.ky : ℝ) * y + (m.kz : ℝ) * z) := by
      simp only [Int.cast_neg]; ring
    simp only [evalMode]
    rw [hθ]
    simp only [Real.cos_neg, Real.sin_neg, Int.cast_neg]
    ring
  · rcases hzero with ⟨hx, hy, hz⟩
    simp only [evalMode, hx, hy, hz, Int.cast_zero, zero_mul, add_zero, Real.sin_zero, mul_zero]
  · rfl

private lemma evalIntTrig_insertMode (m : IntTrigMode) (L : IntTrig) (x y z : ℝ) :
    evalIntTrig (insertMode m L) x y z = evalMode m x y z + evalIntTrig L x y z := by
  induction L with
  | nil =>
    dsimp only [insertMode]
    split_ifs with h0
    · simp only [evalIntTrig_nil, add_zero, evalMode, h0.1, h0.2, Int.cast_zero, zero_mul, add_zero]
    · simp only [evalIntTrig_cons, evalIntTrig_nil]
  | cons h t ih =>
    dsimp only [insertMode]
    split_ifs with hk h0
    · rcases hk with ⟨hx, hy, hz⟩
      simp only [evalIntTrig_cons]
      have hsum : evalMode m x y z + evalMode h x y z = 0 := by
        simp only [evalMode, hx, hy, hz]
        have ha : (m.a : ℝ) + (h.a : ℝ) = 0 := by exact_mod_cast h0.1
        have hb : (m.b : ℝ) + (h.b : ℝ) = 0 := by exact_mod_cast h0.2
        linear_combination
          ha * Real.cos ((h.kx : ℝ) * x + (h.ky : ℝ) * y + (h.kz : ℝ) * z) +
          hb * Real.sin ((h.kx : ℝ) * x + (h.ky : ℝ) * y + (h.kz : ℝ) * z)
      linarith only [hsum]
    · rcases hk with ⟨hx, hy, hz⟩
      simp only [evalIntTrig_cons, evalMode, hx, hy, hz, Int.cast_add]
      ring
    · simp only [evalIntTrig_cons, ih]
      ring

private lemma evalIntTrig_norm (L : IntTrig) (x y z : ℝ) :
    evalIntTrig (intTrigNorm L) x y z = evalIntTrig L x y z := by
  induction L with
  | nil => rfl
  | cons m t ih =>
    simp only [intTrigNorm, List.foldr_cons]
    rw [evalIntTrig_insertMode, evalMode_canonMode, ← intTrigNorm, ih]
    rfl

private lemma evalIntTrig_eq_zero_of_norm_nil {L : IntTrig} (h : intTrigNorm L = [])
    (x y z : ℝ) : evalIntTrig L x y z = 0 := by
  rw [← evalIntTrig_norm, h]
  rfl

private lemma int_cos_shift_2pi (k : ℤ) (φ : ℝ) :
    (∫ t in (0 : ℝ)..2 * Real.pi, Real.cos ((k : ℝ) * t + φ)) =
      if k = 0 then 2 * Real.pi * Real.cos φ else 0 := by
  by_cases hk : k = 0
  · subst hk
    simp only [↓reduceIte, Int.cast_zero, zero_mul, zero_add, intervalIntegral.integral_const,
      sub_zero, smul_eq_mul]
  · simp only [hk, ↓reduceIte]
    have hkne : (k : ℝ) ≠ 0 := Int.cast_ne_zero.mpr hk
    let F : ℝ → ℝ := fun t => Real.sin ((k : ℝ) * t + φ) / (k : ℝ)
    have hF : ∀ t ∈ Set.uIcc (0 : ℝ) (2 * Real.pi),
        HasDerivAt F (Real.cos ((k : ℝ) * t + φ)) t := by
      intro t _
      have hlin : HasDerivAt (fun s => (k : ℝ) * s + φ) (k : ℝ) t := by
        simpa only [mul_one, add_zero] using ((hasDerivAt_id' t).const_mul (k : ℝ)).add_const φ
      have hd := (hlin.sin).div_const (k : ℝ)
      convert hd using 1
      field_simp [hkne]
    have hcont : Continuous (fun t : ℝ => Real.cos ((k : ℝ) * t + φ)) :=
      Real.continuous_cos.comp ((continuous_const.mul continuous_id).add continuous_const)
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hF (hcont.intervalIntegrable _ _)]
    dsimp only [F]
    have hper : Real.sin ((k : ℝ) * (2 * Real.pi) + φ) = Real.sin φ := by
      have hp := Real.sin_periodic.int_mul k φ
      simpa only [add_comm, mul_comm] using hp
    simp only [hper, mul_zero, zero_add, sub_self]

private lemma int_sin_shift_2pi (k : ℤ) (φ : ℝ) :
    (∫ t in (0 : ℝ)..2 * Real.pi, Real.sin ((k : ℝ) * t + φ)) =
      if k = 0 then 2 * Real.pi * Real.sin φ else 0 := by
  by_cases hk : k = 0
  · subst hk
    simp only [↓reduceIte, Int.cast_zero, zero_mul, zero_add, intervalIntegral.integral_const,
      sub_zero, smul_eq_mul]
  · simp only [hk, ↓reduceIte]
    have hkne : (k : ℝ) ≠ 0 := Int.cast_ne_zero.mpr hk
    let F : ℝ → ℝ := fun t => -Real.cos ((k : ℝ) * t + φ) / (k : ℝ)
    have hF : ∀ t ∈ Set.uIcc (0 : ℝ) (2 * Real.pi),
        HasDerivAt F (Real.sin ((k : ℝ) * t + φ)) t := by
      intro t _
      have hlin : HasDerivAt (fun s => (k : ℝ) * s + φ) (k : ℝ) t := by
        simpa only [mul_one, add_zero] using ((hasDerivAt_id' t).const_mul (k : ℝ)).add_const φ
      have hd := ((hlin.cos).neg).div_const (k : ℝ)
      convert hd using 1
      field_simp [hkne]
    have hcont : Continuous (fun t : ℝ => Real.sin ((k : ℝ) * t + φ)) :=
      Real.continuous_sin.comp ((continuous_const.mul continuous_id).add continuous_const)
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hF (hcont.intervalIntegrable _ _)]
    dsimp only [F]
    have hper : Real.cos ((k : ℝ) * (2 * Real.pi) + φ) = Real.cos φ := by
      have hp := Real.cos_periodic.int_mul k φ
      simpa only [add_comm, mul_comm] using hp
    simp only [hper, mul_zero, zero_add, sub_self]

private def evalModeXY (m : IntTrigMode) (x y : ℝ) : ℝ :=
  if m.kz = 0 then
    (2 * Real.pi) *
      ((m.a : ℝ) * Real.cos ((m.kx : ℝ) * x + (m.ky : ℝ) * y) +
       (m.b : ℝ) * Real.sin ((m.kx : ℝ) * x + (m.ky : ℝ) * y))
  else 0

private def evalModeX (m : IntTrigMode) (x : ℝ) : ℝ :=
  if m.ky = 0 ∧ m.kz = 0 then
    (2 * Real.pi) ^ 2 *
      ((m.a : ℝ) * Real.cos ((m.kx : ℝ) * x) + (m.b : ℝ) * Real.sin ((m.kx : ℝ) * x))
  else 0

private lemma cont_evalMode_z (m : IntTrigMode) (x y : ℝ) :
    Continuous (fun z => evalMode m x y z) := by
  have hθ : Continuous (fun z : ℝ => (m.kx : ℝ) * x + (m.ky : ℝ) * y + (m.kz : ℝ) * z) :=
    continuous_const.add (continuous_const.mul continuous_id)
  exact (continuous_const.mul (Real.continuous_cos.comp hθ)).add
    (continuous_const.mul (Real.continuous_sin.comp hθ))

private lemma cont_evalIntTrig_z (L : IntTrig) (x y : ℝ) :
    Continuous (fun z => evalIntTrig L x y z) := by
  induction L with
  | nil => exact continuous_const
  | cons m t ih => exact (cont_evalMode_z m x y).add ih

private lemma cont_evalModeXY_y (m : IntTrigMode) (x : ℝ) :
    Continuous (fun y => evalModeXY m x y) := by
  dsimp only [evalModeXY]
  split_ifs
  · have hθ : Continuous (fun y : ℝ => (m.kx : ℝ) * x + (m.ky : ℝ) * y) :=
      continuous_const.add (continuous_const.mul continuous_id)
    exact continuous_const.mul ((continuous_const.mul (Real.continuous_cos.comp hθ)).add
      (continuous_const.mul (Real.continuous_sin.comp hθ)))
  · exact continuous_const

private lemma cont_sum_evalModeXY_y (L : IntTrig) (x : ℝ) :
    Continuous (fun y => (L.map fun m => evalModeXY m x y).sum) := by
  induction L with
  | nil => exact continuous_const
  | cons m t ih => exact (cont_evalModeXY_y m x).add ih

private lemma cont_evalModeX_x (m : IntTrigMode) :
    Continuous (fun x => evalModeX m x) := by
  dsimp only [evalModeX]
  split_ifs
  · have hθ : Continuous (fun x : ℝ => (m.kx : ℝ) * x) := continuous_const.mul continuous_id
    exact continuous_const.mul ((continuous_const.mul (Real.continuous_cos.comp hθ)).add
      (continuous_const.mul (Real.continuous_sin.comp hθ)))
  · exact continuous_const

private lemma cont_sum_evalModeX_x (L : IntTrig) :
    Continuous (fun x => (L.map fun m => evalModeX m x).sum) := by
  induction L with
  | nil => exact continuous_const
  | cons m t ih => exact (cont_evalModeX_x m).add ih

private lemma int_evalMode_z (m : IntTrigMode) (x y : ℝ) :
    (∫ z in (0 : ℝ)..2 * Real.pi, evalMode m x y z) = evalModeXY m x y := by
  set φ := (m.kx : ℝ) * x + (m.ky : ℝ) * y
  have hrew : (fun z => evalMode m x y z) = fun z =>
      (m.a : ℝ) * Real.cos ((m.kz : ℝ) * z + φ) + (m.b : ℝ) * Real.sin ((m.kz : ℝ) * z + φ) := by
    funext z; simp only [evalMode, φ, add_comm]
  rw [hrew]
  have hc : Continuous (fun z : ℝ => (m.a : ℝ) * Real.cos ((m.kz : ℝ) * z + φ)) :=
    continuous_const.mul (Real.continuous_cos.comp ((continuous_const.mul continuous_id).add continuous_const))
  have hs : Continuous (fun z : ℝ => (m.b : ℝ) * Real.sin ((m.kz : ℝ) * z + φ)) :=
    continuous_const.mul (Real.continuous_sin.comp ((continuous_const.mul continuous_id).add continuous_const))
  rw [intervalIntegral.integral_add (hc.intervalIntegrable _ _) (hs.intervalIntegrable _ _),
    intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
    int_cos_shift_2pi, int_sin_shift_2pi]
  dsimp only [evalModeXY, φ]
  split_ifs <;> ring

private lemma int_evalModeXY_y (m : IntTrigMode) (x : ℝ) :
    (∫ y in (0 : ℝ)..2 * Real.pi, evalModeXY m x y) = evalModeX m x := by
  by_cases hkz : m.kz = 0
  · set φ := (m.kx : ℝ) * x
    have hrew : (fun y => evalModeXY m x y) = fun y =>
        (2 * Real.pi * (m.a : ℝ)) * Real.cos ((m.ky : ℝ) * y + φ) +
        (2 * Real.pi * (m.b : ℝ)) * Real.sin ((m.ky : ℝ) * y + φ) := by
      funext y
      simp only [evalModeXY, hkz, ↓reduceIte, φ]
      rw [add_comm ((m.ky : ℝ) * y) φ]
      ring
    rw [hrew]
    have hc : Continuous (fun y : ℝ => (2 * Real.pi * (m.a : ℝ)) * Real.cos ((m.ky : ℝ) * y + φ)) :=
      continuous_const.mul (Real.continuous_cos.comp ((continuous_const.mul continuous_id).add continuous_const))
    have hs : Continuous (fun y : ℝ => (2 * Real.pi * (m.b : ℝ)) * Real.sin ((m.ky : ℝ) * y + φ)) :=
      continuous_const.mul (Real.continuous_sin.comp ((continuous_const.mul continuous_id).add continuous_const))
    rw [intervalIntegral.integral_add (hc.intervalIntegrable _ _) (hs.intervalIntegrable _ _),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
      int_cos_shift_2pi, int_sin_shift_2pi]
    dsimp only [evalModeX, φ]
    by_cases hky : m.ky = 0
    · simp only [hky, hkz, and_self, ↓reduceIte]; ring
    · simp only [hky, false_and, ↓reduceIte]; ring
  · simp only [evalModeXY, evalModeX, hkz, and_false, ↓reduceIte, intervalIntegral.integral_zero]

private lemma int_evalModeX_x (m : IntTrigMode) :
    (∫ x in (0 : ℝ)..2 * Real.pi, evalModeX m x) =
      (2 * Real.pi) ^ 3 * (if m.kx = 0 ∧ m.ky = 0 ∧ m.kz = 0 then (m.a : ℝ) else 0) := by
  by_cases hyz : m.ky = 0 ∧ m.kz = 0
  · have hrew : (fun x => evalModeX m x) = fun x =>
        ((2 * Real.pi) ^ 2 * (m.a : ℝ)) * Real.cos ((m.kx : ℝ) * x + 0) +
        ((2 * Real.pi) ^ 2 * (m.b : ℝ)) * Real.sin ((m.kx : ℝ) * x + 0) := by
      funext x
      simp only [evalModeX, hyz.1, hyz.2, and_self, ↓reduceIte, add_zero]
      ring
    rw [hrew]
    have hc : Continuous (fun x : ℝ => ((2 * Real.pi) ^ 2 * (m.a : ℝ)) * Real.cos ((m.kx : ℝ) * x + 0)) :=
      continuous_const.mul (Real.continuous_cos.comp ((continuous_const.mul continuous_id).add continuous_const))
    have hs : Continuous (fun x : ℝ => ((2 * Real.pi) ^ 2 * (m.b : ℝ)) * Real.sin ((m.kx : ℝ) * x + 0)) :=
      continuous_const.mul (Real.continuous_sin.comp ((continuous_const.mul continuous_id).add continuous_const))
    rw [intervalIntegral.integral_add (hc.intervalIntegrable _ _) (hs.intervalIntegrable _ _),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
      int_cos_shift_2pi, int_sin_shift_2pi]
    by_cases hkx : m.kx = 0
    · simp only [hkx, hyz.1, hyz.2, and_self, ↓reduceIte, Real.cos_zero, Real.sin_zero]; ring
    · simp only [hkx, false_and, ↓reduceIte]; ring
  · have hnot : ¬(m.kx = 0 ∧ m.ky = 0 ∧ m.kz = 0) := fun h => hyz ⟨h.2.1, h.2.2⟩
    have hzero : (fun x => evalModeX m x) = fun _ => 0 := by
      funext x; simp only [evalModeX, hyz, ↓reduceIte]
    rw [hzero, ite_eq_right_iff.mpr fun h => absurd h hnot, intervalIntegral.integral_zero, mul_zero]

private lemma int_evalIntTrig_z (L : IntTrig) (x y : ℝ) :
    (∫ z in (0 : ℝ)..2 * Real.pi, evalIntTrig L x y z) =
      (L.map fun m => evalModeXY m x y).sum := by
  induction L with
  | nil => simp only [evalIntTrig_nil, intervalIntegral.integral_zero, List.map_nil, List.sum_nil]
  | cons m t ih =>
    simp only [evalIntTrig_cons, List.map_cons, List.sum_cons]
    rw [intervalIntegral.integral_add ((cont_evalMode_z m x y).intervalIntegrable _ _)
      ((cont_evalIntTrig_z t x y).intervalIntegrable _ _), int_evalMode_z, ih]

private lemma int_evalIntTrig_y (L : IntTrig) (x : ℝ) :
    (∫ y in (0 : ℝ)..2 * Real.pi, (L.map fun m => evalModeXY m x y).sum) =
      (L.map fun m => evalModeX m x).sum := by
  induction L with
  | nil => simp only [List.map_nil, List.sum_nil, intervalIntegral.integral_zero]
  | cons m t ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [intervalIntegral.integral_add ((cont_evalModeXY_y m x).intervalIntegrable _ _)
      ((cont_sum_evalModeXY_y t x).intervalIntegrable _ _), int_evalModeXY_y, ih]

private lemma int_evalIntTrig_x (L : IntTrig) :
    (∫ x in (0 : ℝ)..2 * Real.pi, (L.map fun m => evalModeX m x).sum) =
      (2 * Real.pi) ^ 3 * (intTrigConst L : ℝ) := by
  induction L with
  | nil =>
    simp only [List.map_nil, List.sum_nil, intervalIntegral.integral_zero, intTrigConst,
      List.foldr_nil, Int.cast_zero, mul_zero]
  | cons m t ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [intervalIntegral.integral_add ((cont_evalModeX_x m).intervalIntegrable _ _)
      ((cont_sum_evalModeX_x t).intervalIntegrable _ _), int_evalModeX_x, ih]
    change (2 * Real.pi) ^ 3 * (if m.kx = 0 ∧ m.ky = 0 ∧ m.kz = 0 then (m.a : ℝ) else 0) +
        (2 * Real.pi) ^ 3 * (intTrigConst t : ℝ) =
      (2 * Real.pi) ^ 3 * ((if m.kx = 0 ∧ m.ky = 0 ∧ m.kz = 0 then m.a + intTrigConst t else intTrigConst t : ℤ) : ℝ)
    split_ifs <;> push_cast <;> ring

private lemma torusAvg_evalIntTrig (L : IntTrig) :
    torusAvg (evalIntTrig L) = (intTrigConst L : ℝ) := by
  dsimp only [torusAvg]
  simp_rw [int_evalIntTrig_z, int_evalIntTrig_y]
  rw [int_evalIntTrig_x]
  have hpi : (2 * Real.pi) ^ 3 ≠ 0 := pow_ne_zero 3 (mul_ne_zero two_ne_zero Real.pi_ne_zero)
  field_simp [hpi]

private lemma intTrigConst_append (L₁ L₂ : IntTrig) :
    intTrigConst (L₁ ++ L₂) = intTrigConst L₁ + intTrigConst L₂ := by
  induction L₁ with
  | nil => simp only [List.nil_append, intTrigConst, List.foldr_nil, zero_add]
  | cons m t ih =>
    change (if m.kx = 0 ∧ m.ky = 0 ∧ m.kz = 0 then m.a + intTrigConst (t ++ L₂)
        else intTrigConst (t ++ L₂)) =
      (if m.kx = 0 ∧ m.ky = 0 ∧ m.kz = 0 then m.a + intTrigConst t else intTrigConst t) +
        intTrigConst L₂
    rw [ih]
    split_ifs <;> ring

private lemma intTrigConst_mul2 (L₁ L₂ : IntTrig) :
    intTrigConst (intTrigMul2 L₁ L₂) = intTrigInner2 L₁ L₂ := by
  have hrow : ∀ (m₁ : IntTrigMode) (L : IntTrig),
      intTrigConst (L.flatMap fun m₂ => mulMode2 m₁ m₂) = intTrigInnerRow m₁ L := by
    intro m₁ L
    induction L with
    | nil => rfl
    | cons m₂ t₂ ih =>
      simp only [List.flatMap_cons, intTrigConst_append, ih, intTrigInnerRow, List.foldr_cons]
      have hm : intTrigConst (mulMode2 m₁ m₂) =
          (if m₁.kx + m₂.kx = 0 ∧ m₁.ky + m₂.ky = 0 ∧ m₁.kz + m₂.kz = 0 then
            m₁.a * m₂.a - m₁.b * m₂.b else 0) +
          (if m₁.kx - m₂.kx = 0 ∧ m₁.ky - m₂.ky = 0 ∧ m₁.kz - m₂.kz = 0 then
            m₁.a * m₂.a + m₁.b * m₂.b else 0) := by
        simp only [intTrigConst, mulMode2, List.foldr_cons, List.foldr_nil]
        split_ifs <;> ring
      rw [hm]
  induction L₁ with
  | nil => rfl
  | cons m₁ t₁ ih =>
    change intTrigConst (List.flatMap (fun m₂ => mulMode2 m₁ m₂) L₂ ++ intTrigMul2 t₁ L₂) =
      intTrigInnerRow m₁ L₂ + intTrigInner2 t₁ L₂
    rw [intTrigConst_append, hrow, ih]

private lemma torusAvg_mul_evalIntTrig (L₁ L₂ : IntTrig) :
    torusAvg (fun x y z => evalIntTrig L₁ x y z * evalIntTrig L₂ x y z) =
      (intTrigInner2 L₁ L₂ : ℝ) / 2 := by
  have hrew : (fun x y z => evalIntTrig L₁ x y z * evalIntTrig L₂ x y z) =
      fun x y z => (1 / 2 : ℝ) * evalIntTrig (intTrigMul2 L₁ L₂) x y z := by
    funext x y z
    rw [evalIntTrig_mul2]
    ring
  rw [hrew]
  have hsc : torusAvg (fun x y z => (1 / 2 : ℝ) * evalIntTrig (intTrigMul2 L₁ L₂) x y z) =
      (1 / 2 : ℝ) * torusAvg (evalIntTrig (intTrigMul2 L₁ L₂)) := by
    dsimp only [torusAvg]
    simp only [intervalIntegral.integral_const_mul]
    ring
  rw [hsc, torusAvg_evalIntTrig, intTrigConst_mul2]
  ring

private lemma torusAvg_const_mul (c : ℝ) (f : ℝ → ℝ → ℝ → ℝ) :
    torusAvg (fun x y z => c * f x y z) = c * torusAvg f := by
  dsimp only [torusAvg]
  simp only [intervalIntegral.integral_const_mul]
  ring

private lemma torusAvg_add_evalIntTrig (f g : ℝ → ℝ → ℝ → ℝ)
    (hf : ∃ L, ∀ x y z, f x y z = evalIntTrig L x y z)
    (hg : ∃ L, ∀ x y z, g x y z = evalIntTrig L x y z) :
    torusAvg (fun x y z => f x y z + g x y z) = torusAvg f + torusAvg g := by
  rcases hf with ⟨L₁, hL₁⟩
  rcases hg with ⟨L₂, hL₂⟩
  have h1 : f = evalIntTrig L₁ := by funext x y z; exact hL₁ x y z
  have h2 : g = evalIntTrig L₂ := by funext x y z; exact hL₂ x y z
  have hsum : (fun x y z => f x y z + g x y z) = evalIntTrig (L₁ ++ L₂) := by
    funext x y z; rw [h1, h2, evalIntTrig_append]
  rw [hsum, h1, h2, torusAvg_evalIntTrig, torusAvg_evalIntTrig, torusAvg_evalIntTrig,
    intTrigConst_append, Int.cast_add]

-- ============================================================================
-- Section 1: Theorem 54 — Hatch #1 Borderline Polygon & Strict 7/6 Ceiling
-- ============================================================================

/-- **Theorem 54 (Escape Hatch #1 Borderline Polygon & Strict `7/6` Ceiling):**
Along the zero-gap borderline `β = α - (m - 1)` with BKM (`1 ≤ m`) and viscous survival
(`α ≤ 1/2`):
1. `β ≤ α` identically (so `L ≥ δ`, isotropic at `m = 1` and slender for Type II `m > 1`).
2. Finite core kinetic energy (`4α + β - 2m ≥ 0 ↔ (3m - 1)/5 ≤ α`) forces `m ≤ 7/6`.
3. Leray–Hopf dissipation (`2α + β - 2m > -1 ↔ m - 2/3 < α`) strictly forces **`m < 7/6`**.
4. On `m < 7/6`, energy strictly dominates dissipation:
   `(3m - 1)/5 - (m - 2/3) = (7 - 6m)/15 > 0`, with unique triple-point equality
   `((3m - 1)/5 = m - 2/3 ∧ α = 1/2) ↔ (m = 7/6 ∧ α = 1/2 ∧ β = 1/3)`.
5. The ESŠ `L³` exponent satisfies `6α - 4m + 1 ≤ 0`, with equality iff `(m, α, β) = (1, 1/2, 1/2)`.
6. Velocity Type I (`m - α ≤ 1/2`) collapses the entire polygon to `(m, α, β) = (1, 1/2, 1/2)`.
7. Whenever `0 < α`, `0 < β`, and `0 ≤ 5α - 3m + 1`, the CKN `L³` Piece-I/III dominance identity
   holds: `(4α - 2m)/β - (4α - 3m + 1)/α = (m - 1)(5α - 3m + 1)/(α β) ≥ 0`. -/
theorem hatch1_borderline_polygon_and_seven_sixths_ceiling
    (m α β : ℝ) (hm : 1 ≤ m) (hα : α ≤ 1 / 2) (hβ : β = α - (m - 1)) :
    β ≤ α ∧
    ((0 ≤ 4 * α + β - 2 * m ↔ (3 * m - 1) / 5 ≤ α) ∧
      (0 ≤ 4 * α + β - 2 * m → m ≤ 7 / 6)) ∧
    ((-1 < 2 * α + β - 2 * m ↔ m - 2 / 3 < α) ∧
      (-1 < 2 * α + β - 2 * m → m < 7 / 6)) ∧
    ((3 * m - 1) / 5 - (m - 2 / 3) = (7 - 6 * m) / 15 ∧
      (m < 7 / 6 → m - 2 / 3 < (3 * m - 1) / 5) ∧
      (((3 * m - 1) / 5 = m - 2 / 3 ∧ α = 1 / 2) ↔ (m = 7 / 6 ∧ α = 1 / 2 ∧ β = 1 / 3))) ∧
    (6 * α - 4 * m + 1 ≤ 0 ∧
      (6 * α - 4 * m + 1 = 0 ↔ m = 1 ∧ α = 1 / 2 ∧ β = 1 / 2)) ∧
    (m - α ≤ 1 / 2 → m = 1 ∧ α = 1 / 2 ∧ β = 1 / 2) ∧
    (0 < α → 0 < β → 0 ≤ 5 * α - 3 * m + 1 →
      (4 * α - 2 * m) / β - (4 * α - 3 * m + 1) / α =
        (m - 1) * (5 * α - 3 * m + 1) / (α * β) ∧
      0 ≤ (4 * α - 2 * m) / β - (4 * α - 3 * m + 1) / α) := by
  refine ⟨?_, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩, ?_, ?_⟩
  · linarith only [hm, hβ]
  · constructor <;> intro h <;> linarith only [h, hβ]
  · intro h; linarith only [h, hα, hβ]
  · constructor <;> intro h <;> linarith only [h, hβ]
  · intro h; linarith only [h, hα, hβ]
  · ring
  · intro hlt; linarith only [hlt]
  · constructor
    · rintro ⟨heq, ha⟩
      refine ⟨by linarith only [heq], ha, by linarith only [heq, ha, hβ]⟩
    · rintro ⟨rfl, rfl, _⟩
      norm_num
  · linarith only [hm, hα]
  · constructor
    · intro heq
      have hm1 : m = 1 := by linarith only [hm, hα, heq]
      have ha1 : α = 1 / 2 := by linarith only [hm1, heq]
      exact ⟨hm1, ha1, by linarith only [hm1, ha1, hβ]⟩
    · rintro ⟨rfl, rfl, _⟩
      norm_num
  · intro hvel
    have hm1 : m = 1 := by linarith only [hm, hα, hvel]
    have ha1 : α = 1 / 2 := by linarith only [hm1, hα, hvel]
    exact ⟨hm1, ha1, by linarith only [hm1, ha1, hβ]⟩
  · intro hαp hβp hE
    have hαne : α ≠ 0 := ne_of_gt hαp
    have hβne : β ≠ 0 := ne_of_gt hβp
    have hid : (4 * α - 2 * m) / β - (4 * α - 3 * m + 1) / α =
        (m - 1) * (5 * α - 3 * m + 1) / (α * β) := by
      field_simp [hαne, hβne]
      rw [hβ]
      ring
    refine ⟨hid, ?_⟩
    rw [hid]
    exact div_nonneg (mul_nonneg (by linarith only [hm]) hE) (mul_nonneg (le_of_lt hαp) (le_of_lt hβp))

-- ============================================================================
-- Section 2: Theorem 55 — Isotropic O(1) Core Self-Decompression & Q < 0
-- ============================================================================

/-- **Theorem 55 (Isotropic Core Self-Decompression `G_A(1) = 1/5` & Forced `Q < 0`):**
1. Exact isotropic Gaussian self-decompression factor:
   `G_A(1) := (3/2) ∫₀¹ μ² (1 - μ²) dμ = 1/5`.
2. For any ordered traceless strain eigenvalues `λ₁ ≥ λ₂ ≥ λ₃`, `λ₁ + λ₂ + λ₃ = 0`, `σ = λ₁ > 0`,
   with `s₂ := λ₁² + λ₂² + λ₃²` and `c_S^RE := -1 + s₂ / (3 σ²)`:
   `(3/2) σ² ≤ s₂ ≤ 6 σ²` and `-1/2 ≤ c_S^RE ≤ 1`.
3. Under `σ̇ := c_S σ² - (1/2)(1/5) ω²`:
   - Type I (`σ̇ ≥ σ²`) with `ω > 0` is impossible for every `c_S ≤ 1`;
   - Even at the prolate jet limit `c_S = 2` (biaxial `s₂ = 6 σ²`), Type I (`σ̇ ≥ σ²`) forces
     `Q = (1/4) ω² - (1/2) s₂ ≤ -(1/2) σ² < 0`;
   - Even mere Restricted-Euler non-decay (`c_S^RE σ² - (1/10) ω² ≥ 0`) universally forces
     `Q = (1/4) ω² - (1/2) s₂ ≤ (1/3) s₂ - (5/2) σ² ≤ -(1/2) σ² < 0`. -/
theorem isotropic_core_restricted_euler_strain_dominance :
    ((3 / 2 : ℝ) * ∫ μ in (0 : ℝ)..1, μ ^ 2 * (1 - μ ^ 2)) = 1 / 5 ∧
    (∀ l₁ l₂ l₃ : ℝ, l₂ ≤ l₁ → l₃ ≤ l₂ → l₁ + l₂ + l₃ = 0 → 0 < l₁ →
      let σ := l₁
      let s2 := l₁ ^ 2 + l₂ ^ 2 + l₃ ^ 2
      let cSRE := -1 + s2 / (3 * σ ^ 2)
      ((3 / 2 : ℝ) * σ ^ 2 ≤ s2 ∧ s2 ≤ 6 * σ ^ 2) ∧
      (-(1 / 2 : ℝ) ≤ cSRE ∧ cSRE ≤ 1) ∧
      (∀ c_S ω : ℝ,
        let σ_dot := c_S * σ ^ 2 - (1 / 2 : ℝ) * (1 / 5 : ℝ) * ω ^ 2
        let Q := (1 / 4 : ℝ) * ω ^ 2 - (1 / 2 : ℝ) * s2
        (c_S ≤ 1 → 0 < ω → ¬(σ ^ 2 ≤ σ_dot)) ∧
        (c_S = 2 → s2 = 6 * σ ^ 2 → σ ^ 2 ≤ σ_dot → Q ≤ -(1 / 2 : ℝ) * σ ^ 2 ∧ Q < 0) ∧
        (0 ≤ cSRE * σ ^ 2 - (1 / 10 : ℝ) * ω ^ 2 →
          Q ≤ (1 / 3 : ℝ) * s2 - (5 / 2 : ℝ) * σ ^ 2 ∧
          (1 / 3 : ℝ) * s2 - (5 / 2 : ℝ) * σ ^ 2 ≤ -(1 / 2 : ℝ) * σ ^ 2 ∧
          Q < 0))) := by
  constructor
  · let F : ℝ → ℝ := fun μ => μ ^ 3 / 3 - μ ^ 5 / 5
    have hF : ∀ μ ∈ Set.uIcc (0 : ℝ) 1, HasDerivAt F (μ ^ 2 * (1 - μ ^ 2)) μ := by
      intro μ _
      have h3 : HasDerivAt (fun x : ℝ => x ^ 3 / 3) ((3 : ℕ) * μ ^ 2 / 3) μ :=
        (hasDerivAt_pow 3 μ).div_const 3
      have h5 : HasDerivAt (fun x : ℝ => x ^ 5 / 5) ((5 : ℕ) * μ ^ 4 / 5) μ :=
        (hasDerivAt_pow 5 μ).div_const 5
      refine (h3.fun_sub h5).congr_deriv ?_
      push_cast; ring
    have hcont : Continuous (fun μ : ℝ => μ ^ 2 * (1 - μ ^ 2)) :=
      (continuous_pow 2).mul (continuous_const.sub (continuous_pow 2))
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hF (hcont.intervalIntegrable _ _)]
    dsimp only [F]
    norm_num
  · intro l₁ l₂ l₃ h12 h23 hsum hσ
    dsimp only
    have hl3 : l₃ = -(l₁ + l₂) := by linarith only [hsum]
    have hσ2 : 0 < l₁ ^ 2 := sq_pos_of_pos hσ
    have hlow : (3 / 2 : ℝ) * l₁ ^ 2 ≤ l₁ ^ 2 + l₂ ^ 2 + l₃ ^ 2 := by
      have hid : l₁ ^ 2 + l₂ ^ 2 + l₃ ^ 2 - (3 / 2 : ℝ) * l₁ ^ 2 = (1 / 2 : ℝ) * (l₁ + 2 * l₂) ^ 2 := by
        rw [hl3]; ring
      nlinarith only [hid, sq_nonneg (l₁ + 2 * l₂)]
    have hhigh : l₁ ^ 2 + l₂ ^ 2 + l₃ ^ 2 ≤ 6 * l₁ ^ 2 := by
      have h2l : 0 ≤ 2 * l₁ + l₂ := by linarith only [h23, hl3, hσ]
      have hid : 6 * l₁ ^ 2 - (l₁ ^ 2 + l₂ ^ 2 + l₃ ^ 2) = 2 * (l₁ - l₂) * (2 * l₁ + l₂) := by
        rw [hl3]; ring
      nlinarith only [hid, h12, h2l]
    have hc_lo : -(1 / 2 : ℝ) ≤ -1 + (l₁ ^ 2 + l₂ ^ 2 + l₃ ^ 2) / (3 * l₁ ^ 2) := by
      have hdiv : 1 / 2 ≤ (l₁ ^ 2 + l₂ ^ 2 + l₃ ^ 2) / (3 * l₁ ^ 2) := by
        rw [le_div_iff₀ (by linarith only [hσ2])]
        linarith only [hlow]
      linarith only [hdiv]
    have hc_hi : -1 + (l₁ ^ 2 + l₂ ^ 2 + l₃ ^ 2) / (3 * l₁ ^ 2) ≤ 1 := by
      have hdiv : (l₁ ^ 2 + l₂ ^ 2 + l₃ ^ 2) / (3 * l₁ ^ 2) ≤ 2 := by
        rw [div_le_iff₀ (by linarith only [hσ2])]
        linarith only [hhigh]
      linarith only [hdiv]
    refine ⟨⟨hlow, hhigh⟩, ⟨hc_lo, hc_hi⟩, ?_⟩
    intro c_S ω
    refine ⟨?_, ?_, ?_⟩
    · intro hcS hω hge
      have hω2 : 0 < ω ^ 2 := sq_pos_of_pos hω
      nlinarith only [hcS, hσ2, hω2, hge]
    · intro hc2 hs6 hge
      subst hc2
      have hQle : (1 / 4 : ℝ) * ω ^ 2 - (1 / 2 : ℝ) * (l₁ ^ 2 + l₂ ^ 2 + l₃ ^ 2) ≤
          -(1 / 2 : ℝ) * l₁ ^ 2 := by
        linarith only [hs6, hge]
      exact ⟨hQle, by linarith only [hQle, hσ2]⟩
    · intro hnd
      have hmul : (-1 + (l₁ ^ 2 + l₂ ^ 2 + l₃ ^ 2) / (3 * l₁ ^ 2)) * l₁ ^ 2 =
          (1 / 3 : ℝ) * (l₁ ^ 2 + l₂ ^ 2 + l₃ ^ 2) - l₁ ^ 2 := by
        have hne : l₁ ^ 2 ≠ 0 := ne_of_gt hσ2
        field_simp [hne]
        ring
      rw [hmul] at hnd
      have hQ1 : (1 / 4 : ℝ) * ω ^ 2 - (1 / 2 : ℝ) * (l₁ ^ 2 + l₂ ^ 2 + l₃ ^ 2) ≤
          (1 / 3 : ℝ) * (l₁ ^ 2 + l₂ ^ 2 + l₃ ^ 2) - (5 / 2 : ℝ) * l₁ ^ 2 := by
        linarith only [hnd]
      have hQ2 : (1 / 3 : ℝ) * (l₁ ^ 2 + l₂ ^ 2 + l₃ ^ 2) - (5 / 2 : ℝ) * l₁ ^ 2 ≤
          -(1 / 2 : ℝ) * l₁ ^ 2 := by
        linarith only [hhigh]
      exact ⟨hQ1, hQ2, by linarith only [hQ1, hQ2, hσ2]⟩

-- ============================================================================
-- Section 3: Theorem 56 — Biot–Savart Radial Cutoff & Hatch #2 Closure
-- ============================================================================

/-- **Theorem 56 (Biot–Savart Radial-Cutoff Constants & Hatch #2 Closure):**
1. Optimal `C¹` quartic cutoff `χ*(s) = 1 - 4s³ + 3s⁴`:
   `χ*(0) = 1`, `χ*(1) = 0`, `(χ*)'(1) = 0`, `∀ s, HasDerivAt χ* ((χ*)' s) s`,
   `∀ s ∈ [0, 1], (χ*)'(s) ≤ 0`.
2. Exact radial integrals:
   `∫₀¹ χ*(s) ds = 3/5` and `∫₀¹ ((χ*)'(s))² / s² ds = 24/5`.
3. Exact AM–GM / `rpow` optimization bounds:
   - Energy–vorticity 5th-power and `rpow` inequality with `C_E = (15 π² / 128)^(1/5)`
     and exact attainment at `R_opt = (120 / π³)^(1/5) (E₂ / M)^(2/5)`.
   - Spherical-split enstrophy–vorticity 3rd-power and `rpow` inequality with exact `π`
     cancellation `C_Ω = (9/32)^(1/3)` and exact attainment at `R_opt = (2 / (3 π³))^(1/3) (W / M)^(2/3)`.
4. Exact Escape Hatch #2 closure arithmetic (`A_sw = m - α`, `A_E = (3/5) m`, `A_LH = (1 + m)/3`):
   `A_E ≤ A_sw ↔ α ≤ (2/5) m`, unconditional pointwise energy closure for `α ≤ 1/2, m ≥ 5/4`,
   unique triple point `(m, α) = (5/4, 1/2)` with `A_E = A_LH = A_sw = 3/4`, ordering
   `A_E < A_LH` on `[1, 5/4)` and `A_LH < A_E` on `(5/4, ∞)`, and left-edge ceiling `m < 15/13`. -/
theorem biot_savart_radial_cutoff_constants_and_hatch2_closure :
    (chiStar 0 = 1 ∧ chiStar 1 = 0 ∧ chiStarDeriv 1 = 0 ∧
      (∀ s : ℝ, HasDerivAt chiStar (chiStarDeriv s) s) ∧
      (∀ s ∈ Set.Icc (0 : ℝ) 1, chiStarDeriv s ≤ 0)) ∧
    ((∫ s in (0 : ℝ)..1, chiStar s) = 3 / 5 ∧
      (∫ s in (0 : ℝ)..1, (chiStarDeriv s) ^ 2 / s ^ 2) = 24 / 5) ∧
    ((∀ R E2 M : ℝ, 0 < R → 0 < E2 → 0 < M →
        let rhs := (3 * Real.pi / 20) * R * M +
          Real.sqrt (6 / (5 * Real.pi)) * R ^ (-(3 / 2 : ℝ)) * E2
        (15 * Real.pi ^ 2 / 128) * E2 ^ 2 * M ^ 3 ≤ rhs ^ 5 ∧
        ((15 * Real.pi ^ 2 / 128) ^ (1 / 5 : ℝ)) * E2 ^ (2 / 5 : ℝ) * M ^ (3 / 5 : ℝ) ≤ rhs) ∧
      (∀ E2 M : ℝ, 0 < E2 → 0 < M →
        let Ropt := ((120 / Real.pi ^ 3) ^ (1 / 5 : ℝ)) * (E2 / M) ^ (2 / 5 : ℝ)
        0 < Ropt ∧
        ((15 * Real.pi ^ 2 / 128) ^ (1 / 5 : ℝ)) * E2 ^ (2 / 5 : ℝ) * M ^ (3 / 5 : ℝ) =
          (3 * Real.pi / 20) * Ropt * M +
            Real.sqrt (6 / (5 * Real.pi)) * Ropt ^ (-(3 / 2 : ℝ)) * E2) ∧
      (∀ R W M : ℝ, 0 < R → 0 < W → 0 < M →
        let rhs := (Real.pi / 4) * R * M + (6 * Real.pi * R) ^ (-(1 / 2 : ℝ)) * W
        (9 / 32 : ℝ) * W ^ 2 * M ≤ rhs ^ 3 ∧
        ((9 / 32 : ℝ) ^ (1 / 3 : ℝ)) * W ^ (2 / 3 : ℝ) * M ^ (1 / 3 : ℝ) ≤ rhs) ∧
      (∀ W M : ℝ, 0 < W → 0 < M →
        let Ropt := ((2 / (3 * Real.pi ^ 3)) ^ (1 / 3 : ℝ)) * (W / M) ^ (2 / 3 : ℝ)
        0 < Ropt ∧
        ((9 / 32 : ℝ) ^ (1 / 3 : ℝ)) * W ^ (2 / 3 : ℝ) * M ^ (1 / 3 : ℝ) =
          (Real.pi / 4) * Ropt * M + (6 * Real.pi * Ropt) ^ (-(1 / 2 : ℝ)) * W)) ∧
    (∀ m α : ℝ,
      let A_sw := m - α
      let A_E := (3 / 5 : ℝ) * m
      let A_LH := (1 + m) / 3
      (A_E ≤ A_sw ↔ α ≤ (2 / 5 : ℝ) * m) ∧
      (α ≤ 1 / 2 → 5 / 4 ≤ m → A_E ≤ A_sw) ∧
      ((A_E = A_LH ∧ A_E = A_sw) ↔ (m = 5 / 4 ∧ α = 1 / 2)) ∧
      (m = 5 / 4 → α = 1 / 2 → A_E = 3 / 4 ∧ A_LH = 3 / 4 ∧ A_sw = 3 / 4) ∧
      (1 ≤ m → m < 5 / 4 → A_E < A_LH) ∧
      (5 / 4 < m → A_LH < A_E) ∧
      (α = 1 / 2 →
        let β := 1 - (3 / 5 : ℝ) * m
        (0 ≤ 4 * α + β - 2 * m ↔ m ≤ 15 / 13) ∧
        (-1 < 2 * α + β - 2 * m ↔ m < 15 / 13))) := by
  have hpi : 0 < Real.pi := Real.pi_pos
  have hpine : Real.pi ≠ 0 := Real.pi_ne_zero
  refine ⟨?_, ?_, ?_, ?_⟩
  · -- Part (a): cutoff boundary values, HasDerivAt, and nonpositivity
    refine ⟨by norm_num [chiStar], by norm_num [chiStar], by norm_num [chiStarDeriv], ?_, ?_⟩
    · intro s
      have h3 : HasDerivAt (fun x : ℝ => 4 * x ^ 3) (4 * ((3 : ℕ) * s ^ 2)) s :=
        (hasDerivAt_pow 3 s).const_mul 4
      have h4 : HasDerivAt (fun x : ℝ => 3 * x ^ 4) (3 * ((4 : ℕ) * s ^ 3)) s :=
        (hasDerivAt_pow 4 s).const_mul 3
      refine (((hasDerivAt_const s (1 : ℝ)).fun_sub h3).fun_add h4).congr_deriv ?_
      dsimp only [chiStarDeriv]
      push_cast; ring
    · intro s hs
      have hfac : chiStarDeriv s = -12 * s ^ 2 * (1 - s) := by dsimp only [chiStarDeriv]; ring
      rw [hfac]
      have h1s : 0 ≤ 1 - s := by linarith only [hs.2]
      nlinarith only [sq_nonneg s, h1s]
  · -- Part (b): exact integrals 3/5 and 24/5
    constructor
    · let F : ℝ → ℝ := fun s => s - s ^ 4 + (3 / 5 : ℝ) * s ^ 5
      have hF : ∀ s ∈ Set.uIcc (0 : ℝ) 1, HasDerivAt F (chiStar s) s := by
        intro s _
        have h1 : HasDerivAt (fun x : ℝ => x) 1 s := hasDerivAt_id' s
        have h4 : HasDerivAt (fun x : ℝ => x ^ 4) ((4 : ℕ) * s ^ 3) s := hasDerivAt_pow 4 s
        have h5 : HasDerivAt (fun x : ℝ => (3 / 5 : ℝ) * x ^ 5)
            ((3 / 5 : ℝ) * ((5 : ℕ) * s ^ 4)) s := (hasDerivAt_pow 5 s).const_mul (3 / 5 : ℝ)
        refine ((h1.fun_sub h4).fun_add h5).congr_deriv ?_
        dsimp only [chiStar]
        push_cast; ring
      have hcont : Continuous chiStar :=
        (continuous_const.sub (continuous_const.mul (continuous_pow 3))).add
          (continuous_const.mul (continuous_pow 4))
      rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hF (hcont.intervalIntegrable _ _)]
      dsimp only [F]; norm_num
    · have hrew : (fun s : ℝ => (chiStarDeriv s) ^ 2 / s ^ 2) =
          fun s => 144 * s ^ 2 - 288 * s ^ 3 + 144 * s ^ 4 := by
        funext s
        by_cases hs : s = 0
        · subst hs; norm_num [chiStarDeriv]
        · have hs2 : s ^ 2 ≠ 0 := pow_ne_zero 2 hs
          dsimp only [chiStarDeriv]
          field_simp [hs2]
          ring
      rw [hrew]
      let G : ℝ → ℝ := fun s => 48 * s ^ 3 - 72 * s ^ 4 + (144 / 5 : ℝ) * s ^ 5
      have hG : ∀ s ∈ Set.uIcc (0 : ℝ) 1,
          HasDerivAt G (144 * s ^ 2 - 288 * s ^ 3 + 144 * s ^ 4) s := by
        intro s _
        have h3 := (hasDerivAt_pow 3 s).const_mul (48 : ℝ)
        have h4 := (hasDerivAt_pow 4 s).const_mul (72 : ℝ)
        have h5 := (hasDerivAt_pow 5 s).const_mul (144 / 5 : ℝ)
        refine ((h3.fun_sub h4).fun_add h5).congr_deriv ?_
        push_cast; ring
      have hcont : Continuous (fun s : ℝ => 144 * s ^ 2 - 288 * s ^ 3 + 144 * s ^ 4) :=
        ((continuous_const.mul (continuous_pow 2)).sub
          (continuous_const.mul (continuous_pow 3))).add
          (continuous_const.mul (continuous_pow 4))
      rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hG (hcont.intervalIntegrable _ _)]
      dsimp only [G]; norm_num
  · -- Part (c): AM-GM / rpow bounds and exact attainment
    have amgm5 : ∀ X Y : ℝ, 0 ≤ X → 0 ≤ Y → (3125 / 108 : ℝ) * X ^ 3 * Y ^ 2 ≤ (X + Y) ^ 5 := by
      intro X Y hX hY
      have hid : 108 * (X + Y) ^ 5 - 3125 * X ^ 3 * Y ^ 2 =
          (2 * X - 3 * Y) ^ 2 * (27 * X ^ 3 + 216 * X ^ 2 * Y + 76 * X * Y ^ 2 + 12 * Y ^ 3) := by
        ring
      have hpoly : 0 ≤ 27 * X ^ 3 + 216 * X ^ 2 * Y + 76 * X * Y ^ 2 + 12 * Y ^ 3 := by
        positivity
      have hnonneg : 0 ≤ 108 * (X + Y) ^ 5 - 3125 * X ^ 3 * Y ^ 2 := by
        rw [hid]
        exact mul_nonneg (sq_nonneg _) hpoly
      linarith only [hnonneg]
    have amgm3 : ∀ X Y : ℝ, 0 ≤ X → 0 ≤ Y → (27 / 4 : ℝ) * X * Y ^ 2 ≤ (X + Y) ^ 3 := by
      intro X Y hX hY
      have hid : 4 * (X + Y) ^ 3 - 27 * X * Y ^ 2 = (2 * X - Y) ^ 2 * (X + 4 * Y) := by ring
      have hnonneg : 0 ≤ 4 * (X + Y) ^ 3 - 27 * X * Y ^ 2 := by
        rw [hid]; exact mul_nonneg (sq_nonneg _) (by linarith only [hX, hY])
      linarith only [hnonneg]
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro R E2 M hR hE2 hM
      dsimp only
      set X : ℝ := (3 * Real.pi / 20) * R * M
      set Y : ℝ := Real.sqrt (6 / (5 * Real.pi)) * R ^ (-(3 / 2 : ℝ)) * E2
      have hX : 0 < X := by positivity
      have hY : 0 < Y := by positivity
      have hR_cancel : R ^ 3 * (R ^ (-(3 / 2 : ℝ))) ^ 2 = 1 := by
        rw [← Real.rpow_natCast R 3, ← Real.rpow_natCast (R ^ (-(3 / 2 : ℝ))) 2,
          ← Real.rpow_mul (le_of_lt hR), ← Real.rpow_add hR]
        norm_num
      have hsq : Real.sqrt (6 / (5 * Real.pi)) ^ 2 = 6 / (5 * Real.pi) :=
        Real.sq_sqrt (by positivity)
      have hprod : (3125 / 108 : ℝ) * X ^ 3 * Y ^ 2 =
          (15 * Real.pi ^ 2 / 128) * E2 ^ 2 * M ^ 3 := by
        dsimp only [X, Y]
        have hexp :
            (3125 / 108 : ℝ) * ((3 * Real.pi / 20) * R * M) ^ 3 *
              (Real.sqrt (6 / (5 * Real.pi)) * R ^ (-(3 / 2 : ℝ)) * E2) ^ 2 =
            (3125 / 108 : ℝ) * (27 * Real.pi ^ 3 / 8000) * Real.sqrt (6 / (5 * Real.pi)) ^ 2 *
              (R ^ 3 * (R ^ (-(3 / 2 : ℝ))) ^ 2) * E2 ^ 2 * M ^ 3 := by
          ring
        rw [hexp, hsq, hR_cancel]
        field_simp [hpine]
        ring
      have h5 : (15 * Real.pi ^ 2 / 128) * E2 ^ 2 * M ^ 3 ≤ (X + Y) ^ 5 := by
        rw [← hprod]; exact amgm5 X Y (le_of_lt hX) (le_of_lt hY)
      refine ⟨h5, ?_⟩
      have h5r := Real.rpow_le_rpow (by positivity) h5 (by norm_num : (0 : ℝ) ≤ 1 / 5)
      have hlhs : ((15 * Real.pi ^ 2 / 128) * E2 ^ 2 * M ^ 3) ^ (1 / 5 : ℝ) =
          ((15 * Real.pi ^ 2 / 128) ^ (1 / 5 : ℝ)) * E2 ^ (2 / 5 : ℝ) * M ^ (3 / 5 : ℝ) := by
        rw [Real.mul_rpow (by positivity) (by positivity),
          Real.mul_rpow (by positivity) (by positivity),
          ← Real.rpow_natCast E2 2, ← Real.rpow_mul (le_of_lt hE2),
          ← Real.rpow_natCast M 3, ← Real.rpow_mul (le_of_lt hM)]
        norm_num
      have hrhs : ((X + Y) ^ 5) ^ (1 / 5 : ℝ) = X + Y := by
        rw [← Real.rpow_natCast (X + Y) 5, ← Real.rpow_mul (by linarith only [hX, hY])]
        norm_num
      rwa [hlhs, hrhs] at h5r
    · intro E2 M hE2 hM
      dsimp only
      set Ropt : ℝ := ((120 / Real.pi ^ 3) ^ (1 / 5 : ℝ)) * (E2 / M) ^ (2 / 5 : ℝ)
      have hRopt : 0 < Ropt := by positivity
      refine ⟨hRopt, ?_⟩
      set X : ℝ := (3 * Real.pi / 20) * Ropt * M
      set Y : ℝ := Real.sqrt (6 / (5 * Real.pi)) * Ropt ^ (-(3 / 2 : ℝ)) * E2
      have hX : 0 < X := by positivity
      have hY : 0 < Y := by positivity
      -- Check 2 * X = 3 * Y by squaring (both positive)
      have hR52 : Ropt ^ (5 / 2 : ℝ) =
          ((120 / Real.pi ^ 3) ^ (1 / 2 : ℝ)) * (E2 / M) := by
        dsimp only [Ropt]
        rw [Real.mul_rpow (by positivity) (by positivity),
          ← Real.rpow_mul (by positivity), ← Real.rpow_mul (by positivity)]
        norm_num
      have hR_split : Ropt * Ropt ^ (3 / 2 : ℝ) = Ropt ^ (5 / 2 : ℝ) := by
        conv_lhs => arg 1; rw [← Real.rpow_one Ropt]
        rw [← Real.rpow_add hRopt]
        norm_num
      have hR_inv : Ropt ^ (-(3 / 2 : ℝ)) = (Ropt ^ (3 / 2 : ℝ))⁻¹ :=
        Real.rpow_neg (le_of_lt hRopt) (3 / 2 : ℝ)
      have h2X3Y : 2 * X = 3 * Y := by
        have hsq_eq : (2 * X) ^ 2 = (3 * Y) ^ 2 := by
          have h1 : (2 * X * Ropt ^ (3 / 2 : ℝ)) ^ 2 = (3 * Y * Ropt ^ (3 / 2 : ℝ)) ^ 2 := by
            have hL : 2 * X * Ropt ^ (3 / 2 : ℝ) = (3 * Real.pi / 10) * M * Ropt ^ (5 / 2 : ℝ) := by
              dsimp only [X]; rw [← hR_split]; ring
            have hR_rhs : 3 * Y * Ropt ^ (3 / 2 : ℝ) =
                3 * Real.sqrt (6 / (5 * Real.pi)) * E2 := by
              dsimp only [Y]
              rw [hR_inv]
              have hne : Ropt ^ (3 / 2 : ℝ) ≠ 0 := ne_of_gt (Real.rpow_pos_of_pos hRopt _)
              field_simp [hne]
            rw [hL, hR_rhs, hR52]
            have hpow_half : ((120 / Real.pi ^ 3) ^ (1 / 2 : ℝ)) ^ 2 = 120 / Real.pi ^ 3 := by
              rw [← Real.rpow_natCast ((120 / Real.pi ^ 3) ^ (1 / 2 : ℝ)) 2,
                ← Real.rpow_mul (by positivity)]
              norm_num
            simp only [mul_pow, hpow_half, Real.sq_sqrt (by positivity : (0 : ℝ) ≤ 6 / (5 * Real.pi))]
            have hMne : M ≠ 0 := ne_of_gt hM
            field_simp [hpine, hMne]
            ring
          have hpos : (Ropt ^ (3 / 2 : ℝ)) ^ 2 ≠ 0 :=
            pow_ne_zero 2 (ne_of_gt (Real.rpow_pos_of_pos hRopt _))
          have h2 : (2 * X) ^ 2 * (Ropt ^ (3 / 2 : ℝ)) ^ 2 =
              (3 * Y) ^ 2 * (Ropt ^ (3 / 2 : ℝ)) ^ 2 := by
            linarith only [h1, show (2 * X * Ropt ^ (3 / 2 : ℝ)) ^ 2 =
                (2 * X) ^ 2 * (Ropt ^ (3 / 2 : ℝ)) ^ 2 by ring,
              show (3 * Y * Ropt ^ (3 / 2 : ℝ)) ^ 2 =
                (3 * Y) ^ 2 * (Ropt ^ (3 / 2 : ℝ)) ^ 2 by ring]
          exact mul_right_cancel₀ hpos h2
        nlinarith only [hsq_eq, hX, hY]
      have hpow5 : (X + Y) ^ 5 = (3125 / 108 : ℝ) * X ^ 3 * Y ^ 2 := by
        have hYeq : Y = (2 / 3 : ℝ) * X := by linarith only [h2X3Y]
        rw [hYeq]; ring
      have hR_cancel : Ropt ^ 3 * (Ropt ^ (-(3 / 2 : ℝ))) ^ 2 = 1 := by
        rw [← Real.rpow_natCast Ropt 3, ← Real.rpow_natCast (Ropt ^ (-(3 / 2 : ℝ))) 2,
          ← Real.rpow_mul (le_of_lt hRopt), ← Real.rpow_add hRopt]
        norm_num
      have hprod : (3125 / 108 : ℝ) * X ^ 3 * Y ^ 2 =
          (15 * Real.pi ^ 2 / 128) * E2 ^ 2 * M ^ 3 := by
        dsimp only [X, Y]
        have hexp :
            (3125 / 108 : ℝ) * ((3 * Real.pi / 20) * Ropt * M) ^ 3 *
              (Real.sqrt (6 / (5 * Real.pi)) * Ropt ^ (-(3 / 2 : ℝ)) * E2) ^ 2 =
            (3125 / 108 : ℝ) * (27 * Real.pi ^ 3 / 8000) * Real.sqrt (6 / (5 * Real.pi)) ^ 2 *
              (Ropt ^ 3 * (Ropt ^ (-(3 / 2 : ℝ))) ^ 2) * E2 ^ 2 * M ^ 3 := by
          ring
        rw [hexp, Real.sq_sqrt (by positivity), hR_cancel]
        field_simp [hpine]
        ring
      have heq5 : ((15 * Real.pi ^ 2 / 128) * E2 ^ 2 * M ^ 3) ^ (1 / 5 : ℝ) =
          ((X + Y) ^ 5) ^ (1 / 5 : ℝ) := by
        rw [← hprod, ← hpow5]
      have hlhs : ((15 * Real.pi ^ 2 / 128) * E2 ^ 2 * M ^ 3) ^ (1 / 5 : ℝ) =
          ((15 * Real.pi ^ 2 / 128) ^ (1 / 5 : ℝ)) * E2 ^ (2 / 5 : ℝ) * M ^ (3 / 5 : ℝ) := by
        rw [Real.mul_rpow (by positivity) (by positivity),
          Real.mul_rpow (by positivity) (by positivity),
          ← Real.rpow_natCast E2 2, ← Real.rpow_mul (le_of_lt hE2),
          ← Real.rpow_natCast M 3, ← Real.rpow_mul (le_of_lt hM)]
        norm_num
      have hrhs : ((X + Y) ^ 5) ^ (1 / 5 : ℝ) = X + Y := by
        rw [← Real.rpow_natCast (X + Y) 5, ← Real.rpow_mul (by linarith only [hX, hY])]
        norm_num
      rwa [hlhs, hrhs] at heq5
    · intro R W M hR hW hM
      dsimp only
      set X : ℝ := (Real.pi / 4) * R * M
      set Y : ℝ := (6 * Real.pi * R) ^ (-(1 / 2 : ℝ)) * W
      have hX : 0 < X := by positivity
      have hY : 0 < Y := by positivity
      have h6pR : 0 < 6 * Real.pi * R := by positivity
      have hY2 : ((6 * Real.pi * R) ^ (-(1 / 2 : ℝ))) ^ 2 = (6 * Real.pi * R)⁻¹ := by
        rw [← Real.rpow_natCast ((6 * Real.pi * R) ^ (-(1 / 2 : ℝ))) 2,
          ← Real.rpow_mul (le_of_lt h6pR)]
        have hexp : -(1 / 2 : ℝ) * (2 : ℕ) = -1 := by norm_num
        rw [hexp, Real.rpow_neg_one]
      have hprod : (27 / 4 : ℝ) * X * Y ^ 2 = (9 / 32 : ℝ) * W ^ 2 * M := by
        dsimp only [X, Y]
        rw [mul_pow, hY2]
        have hRne : R ≠ 0 := ne_of_gt hR
        field_simp [hpine, hRne]
        ring
      have h3 : (9 / 32 : ℝ) * W ^ 2 * M ≤ (X + Y) ^ 3 := by
        rw [← hprod]; exact amgm3 X Y (le_of_lt hX) (le_of_lt hY)
      refine ⟨h3, ?_⟩
      have h3r := Real.rpow_le_rpow (by positivity) h3 (by norm_num : (0 : ℝ) ≤ 1 / 3)
      have hlhs : ((9 / 32 : ℝ) * W ^ 2 * M) ^ (1 / 3 : ℝ) =
          ((9 / 32 : ℝ) ^ (1 / 3 : ℝ)) * W ^ (2 / 3 : ℝ) * M ^ (1 / 3 : ℝ) := by
        rw [Real.mul_rpow (by positivity) (by positivity),
          Real.mul_rpow (by positivity) (by positivity),
          ← Real.rpow_natCast W 2, ← Real.rpow_mul (le_of_lt hW)]
        norm_num
      have hrhs : ((X + Y) ^ 3) ^ (1 / 3 : ℝ) = X + Y := by
        rw [← Real.rpow_natCast (X + Y) 3, ← Real.rpow_mul (by linarith only [hX, hY])]
        norm_num
      rwa [hlhs, hrhs] at h3r
    · intro W M hW hM
      dsimp only
      set Ropt : ℝ := ((2 / (3 * Real.pi ^ 3)) ^ (1 / 3 : ℝ)) * (W / M) ^ (2 / 3 : ℝ)
      have hRopt : 0 < Ropt := by positivity
      refine ⟨hRopt, ?_⟩
      set X : ℝ := (Real.pi / 4) * Ropt * M
      set Y : ℝ := (6 * Real.pi * Ropt) ^ (-(1 / 2 : ℝ)) * W
      have hX : 0 < X := by positivity
      have hY : 0 < Y := by positivity
      have h6pR : 0 < 6 * Real.pi * Ropt := by positivity
      have hR3 : Ropt ^ 3 = (2 / (3 * Real.pi ^ 3)) * (W / M) ^ 2 := by
        dsimp only [Ropt]
        rw [mul_pow, ← Real.rpow_natCast ((2 / (3 * Real.pi ^ 3)) ^ (1 / 3 : ℝ)) 3,
          ← Real.rpow_mul (by positivity),
          ← Real.rpow_natCast ((W / M) ^ (2 / 3 : ℝ)) 3, ← Real.rpow_mul (by positivity)]
        norm_num
      have hY2 : ((6 * Real.pi * Ropt) ^ (-(1 / 2 : ℝ))) ^ 2 = (6 * Real.pi * Ropt)⁻¹ := by
        rw [← Real.rpow_natCast ((6 * Real.pi * Ropt) ^ (-(1 / 2 : ℝ))) 2,
          ← Real.rpow_mul (le_of_lt h6pR)]
        have hexp : -(1 / 2 : ℝ) * (2 : ℕ) = -1 := by norm_num
        rw [hexp, Real.rpow_neg_one]
      have h2XY : 2 * X = Y := by
        have hsq : (2 * X) ^ 2 = Y ^ 2 := by
          have hmul : (2 * X) ^ 2 * (6 * Real.pi * Ropt) = Y ^ 2 * (6 * Real.pi * Ropt) := by
            have hL : (2 * X) ^ 2 * (6 * Real.pi * Ropt) =
                (3 / 2 : ℝ) * Real.pi ^ 3 * M ^ 2 * Ropt ^ 3 := by
              dsimp only [X]; ring
            have hR_rhs : Y ^ 2 * (6 * Real.pi * Ropt) = W ^ 2 := by
              dsimp only [Y]
              rw [mul_pow, hY2]
              have hne : 6 * Real.pi * Ropt ≠ 0 := ne_of_gt h6pR
              field_simp [hne]
            rw [hL, hR_rhs, hR3]
            have hMne : M ≠ 0 := ne_of_gt hM
            field_simp [hpine, hMne]
          exact mul_right_cancel₀ (ne_of_gt h6pR) hmul
        nlinarith only [hsq, hX, hY]
      have hpow3 : (X + Y) ^ 3 = (27 / 4 : ℝ) * X * Y ^ 2 := by
        rw [← h2XY]; ring
      have hprod : (27 / 4 : ℝ) * X * Y ^ 2 = (9 / 32 : ℝ) * W ^ 2 * M := by
        dsimp only [X, Y]
        rw [mul_pow, hY2]
        have hRne : Ropt ≠ 0 := ne_of_gt hRopt
        field_simp [hpine, hRne]
        ring
      have heq3 : ((9 / 32 : ℝ) * W ^ 2 * M) ^ (1 / 3 : ℝ) = ((X + Y) ^ 3) ^ (1 / 3 : ℝ) := by
        rw [← hprod, ← hpow3]
      have hlhs : ((9 / 32 : ℝ) * W ^ 2 * M) ^ (1 / 3 : ℝ) =
          ((9 / 32 : ℝ) ^ (1 / 3 : ℝ)) * W ^ (2 / 3 : ℝ) * M ^ (1 / 3 : ℝ) := by
        rw [Real.mul_rpow (by positivity) (by positivity),
          Real.mul_rpow (by positivity) (by positivity),
          ← Real.rpow_natCast W 2, ← Real.rpow_mul (le_of_lt hW)]
        norm_num
      have hrhs : ((X + Y) ^ 3) ^ (1 / 3 : ℝ) = X + Y := by
        rw [← Real.rpow_natCast (X + Y) 3, ← Real.rpow_mul (by linarith only [hX, hY])]
        norm_num
      rwa [hlhs, hrhs] at heq3
  · -- Part (d): Hatch #2 closure arithmetic
    intro m α
    dsimp only
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · constructor <;> intro h <;> linarith only [h]
    · intro hα hm; linarith only [hα, hm]
    · constructor
      · rintro ⟨h1, h2⟩
        exact ⟨by linarith only [h1], by linarith only [h1, h2]⟩
      · rintro ⟨rfl, rfl⟩
        norm_num
    · rintro rfl rfl; norm_num
    · intro _ hlt; linarith only [hlt]
    · intro hgt; linarith only [hgt]
    · rintro rfl
      exact ⟨⟨fun h => by linarith only [h], fun h => by linarith only [h]⟩,
        ⟨fun h => by linarith only [h], fun h => by linarith only [h]⟩⟩

-- ============================================================================
-- Section 4: Theorem 57 — Q = 0 Sharp Ejection Bound & Eigenvector Identity
-- ============================================================================

private lemma q0_lower_bound_core
    (l₁ l₂ l₃ r c₁ c₂ c₃ : ℝ)
    (h12 : l₂ ≤ l₁) (h23 : l₃ ≤ l₂) (hsum : l₁ + l₂ + l₃ = 0)
    (hr : 0 < r) (hr2 : r ^ 2 = l₁ ^ 2 + l₂ ^ 2 + l₃ ^ 2)
    (hc : c₁ ^ 2 + c₂ ^ 2 + c₃ ^ 2 = 1) :
    let σ := c₁ ^ 2 * l₁ + c₂ ^ 2 * l₂ + c₃ ^ 2 * l₃
    let σhat := σ / r
    let neg3R := 3 * l₁ * l₂ * l₃ + (3 / 2 : ℝ) * r ^ 2 * σ
    (r ^ 6 - 54 * (l₁ * l₂ * l₃) ^ 2 =
      2 * (l₁ - l₂) ^ 2 * (l₁ + 2 * l₂) ^ 2 * (2 * l₁ + l₂) ^ 2) ∧
    (-(1 / Real.sqrt 6) * r ^ 3 ≤ 3 * l₁ * l₂ * l₃) ∧
    (((3 / 2 : ℝ) * σhat - 1 / Real.sqrt 6) * r ^ 3 ≤ neg3R) ∧
    (neg3R - 3 * σ ^ 3 = 3 * (l₁ - σ) * (l₁ ^ 2 + l₁ * σ + σ ^ 2 - (1 / 2 : ℝ) * r ^ 2)) ∧
    (r / Real.sqrt 6 ≤ σ → 3 * σhat ^ 3 * r ^ 3 ≤ neg3R) ∧
    (phiQ σhat * r ^ 3 ≤ neg3R) := by
  dsimp only
  set σ : ℝ := c₁ ^ 2 * l₁ + c₂ ^ 2 * l₂ + c₃ ^ 2 * l₃
  set σhat : ℝ := σ / r
  set neg3R : ℝ := 3 * l₁ * l₂ * l₃ + (3 / 2 : ℝ) * r ^ 2 * σ
  have hl3 : l₃ = -(l₁ + l₂) := by linarith only [hsum]
  have hsos : r ^ 6 - 54 * (l₁ * l₂ * l₃) ^ 2 =
      2 * (l₁ - l₂) ^ 2 * (l₁ + 2 * l₂) ^ 2 * (2 * l₁ + l₂) ^ 2 := by
    have hr6 : r ^ 6 = (r ^ 2) ^ 3 := by ring
    rw [hr6, hr2, hl3]
    ring
  have hsq6 : (Real.sqrt 6) ^ 2 = 6 := Real.sq_sqrt (by norm_num)
  have hsqrt6_pos : 0 < Real.sqrt 6 := Real.sqrt_pos.mpr (by norm_num)
  have hdet_le : -(1 / Real.sqrt 6) * r ^ 3 ≤ 3 * l₁ * l₂ * l₃ := by
    have hge : 0 ≤ r ^ 6 - 54 * (l₁ * l₂ * l₃) ^ 2 := by
      rw [hsos]; positivity
    have hrhs_sq : ((1 / Real.sqrt 6) * r ^ 3) ^ 2 = (1 / 6 : ℝ) * r ^ 6 := by
      rw [mul_pow, div_pow, one_pow, hsq6]; ring
    have hsq_bound : (3 * l₁ * l₂ * l₃) ^ 2 ≤ ((1 / Real.sqrt 6) * r ^ 3) ^ 2 := by
      rw [hrhs_sq]
      linarith only [hge]
    have habs := abs_le_of_sq_le_sq hsq_bound (by positivity)
    linarith only [(abs_le.mp habs).1]
  have hlin : ((3 / 2 : ℝ) * σhat - 1 / Real.sqrt 6) * r ^ 3 ≤ neg3R := by
    have hrne : r ≠ 0 := ne_of_gt hr
    have hrew : ((3 / 2 : ℝ) * σhat - 1 / Real.sqrt 6) * r ^ 3 =
        -(1 / Real.sqrt 6) * r ^ 3 + (3 / 2 : ℝ) * r ^ 2 * σ := by
      dsimp only [σhat]
      field_simp [hrne]
      ring
    rw [hrew]
    dsimp only [neg3R]
    linarith only [hdet_le]
  have hfac : neg3R - 3 * σ ^ 3 =
      3 * (l₁ - σ) * (l₁ ^ 2 + l₁ * σ + σ ^ 2 - (1 / 2 : ℝ) * r ^ 2) := by
    have hdet1 : 3 * l₁ * l₂ * l₃ = 3 * l₁ ^ 3 - (3 / 2 : ℝ) * r ^ 2 * l₁ := by
      rw [hr2, hl3]; ring
    dsimp only [neg3R]
    rw [hdet1]
    ring
  have hcub : r / Real.sqrt 6 ≤ σ → 3 * σhat ^ 3 * r ^ 3 ≤ neg3R := by
    intro hσ_lo
    have hσ_le : σ ≤ l₁ := by
      have hid : l₁ - σ = c₂ ^ 2 * (l₁ - l₂) + c₃ ^ 2 * (l₁ - l₃) := by
        dsimp only [σ]
        linear_combination -l₁ * hc
      nlinarith only [hid, h12, h23, sq_nonneg c₂, sq_nonneg c₃]
    have hl1_lo : r / Real.sqrt 6 ≤ l₁ := le_trans hσ_lo hσ_le
    have hσ2 : r ^ 2 / 6 ≤ σ ^ 2 := by
      have h := mul_self_le_mul_self (le_of_lt (div_pos hr hsqrt6_pos)) hσ_lo
      have hq : (r / Real.sqrt 6) * (r / Real.sqrt 6) = r ^ 2 / 6 := by
        rw [← sq, div_pow, hsq6]
      linarith only [h, hq]
    have hl12 : r ^ 2 / 6 ≤ l₁ ^ 2 := by
      have h := mul_self_le_mul_self (le_of_lt (div_pos hr hsqrt6_pos)) hl1_lo
      have hq : (r / Real.sqrt 6) * (r / Real.sqrt 6) = r ^ 2 / 6 := by
        rw [← sq, div_pow, hsq6]
      linarith only [h, hq]
    have hprod : r ^ 2 / 6 ≤ l₁ * σ := by
      have h := mul_le_mul hl1_lo hσ_lo (le_of_lt (div_pos hr hsqrt6_pos)) (le_trans (le_of_lt (div_pos hr hsqrt6_pos)) hl1_lo)
      have hq : (r / Real.sqrt 6) * (r / Real.sqrt 6) = r ^ 2 / 6 := by
        rw [← sq, div_pow, hsq6]
      linarith only [h, hq]
    have hge0 : 0 ≤ neg3R - 3 * σ ^ 3 := by
      rw [hfac]
      exact mul_nonneg (by linarith only [hσ_le]) (by linarith only [hσ2, hl12, hprod])
    have hrne : r ≠ 0 := ne_of_gt hr
    have hσhat3 : 3 * σhat ^ 3 * r ^ 3 = 3 * σ ^ 3 := by
      dsimp only [σhat]; field_simp [hrne]
    linarith only [hge0, hσhat3]
  have hphi : phiQ σhat * r ^ 3 ≤ neg3R := by
    dsimp only [phiQ]
    split_ifs with hle
    · exact hlin
    · push Not at hle
      have hσ_lo : r / Real.sqrt 6 ≤ σ := by
        have h1 : 1 / Real.sqrt 6 ≤ σ / r := le_of_lt hle
        rw [le_div_iff₀ hr] at h1
        linarith only [h1, show (1 / Real.sqrt 6) * r = r / Real.sqrt 6 by ring]
      exact hcub hσ_lo
  exact ⟨hsos, hdet_le, hlin, hfac, hcub, hphi⟩

/-- **Theorem 57 (Sharp `Q = 0` Ejection Bound, Universal Eigenvector Law & `c₃ = 0` Ejection):**
1. For any ordered traceless eigenvalues `λ₁ ≥ λ₂ ≥ λ₃`, `λ₁ + λ₂ + λ₃ = 0`, `r > 0` with
   `r² = λ₁² + λ₂² + λ₃²`, unit direction `c₁² + c₂² + c₃² = 1`, `σ = ∑ cᵢ² λᵢ`, `σ̂ = σ/r`,
   and `neg3R = 3 λ₁ λ₂ λ₃ + (3/2) r² σ`:
   - Exact SOS polynomial identity
     `r⁶ - 54 (λ₁ λ₂ λ₃)² = 2 (λ₁ - λ₂)² (λ₁ + 2 λ₂)² (2 λ₁ + λ₂)²`,
     giving `-(1/√6) r³ ≤ 3 λ₁ λ₂ λ₃`, `neg3R ≥ ((3/2) σ̂ - 1/√6) r³`, and
     `σ̂ > √6 / 9 ⇒ 0 < neg3R`;
   - Exact sharp cubic factorization
     `neg3R - 3 σ³ = 3 (λ₁ - σ)(λ₁² + λ₁ σ + σ² - ½ r²)`,
     giving `σ ≥ r / √6 ⇒ neg3R ≥ 3 σ̂³ r³`, together with the sharp two-sided bounds
     `phiQ σ̂ * r³ ≤ neg3R ≤ -phiQ (-σ̂) * r³`;
   - Zero-threshold `c₃ = 0` ejection: `c₃ = 0 ∧ 0 < σ ⇒ 0 < neg3R`.
2. Universal eigenvector identity (valid for ALL `Q ∈ ℝ`!): for any traceless `A : Mat3`
   with `ω = vortVec A`, `ω ≠ 0`, and `symPart A *ᵥ ω = λ • ω`,
   `-invR A = λ³ + invQ A * λ` (and hence `invQ A = 0 ⇒ -3 * invR A = 3 * λ³`). -/
theorem q0_sharp_ejection_bound_and_eigen_alignment :
    (∀ l₁ l₂ l₃ r c₁ c₂ c₃ : ℝ,
      l₂ ≤ l₁ → l₃ ≤ l₂ → l₁ + l₂ + l₃ = 0 →
      0 < r → r ^ 2 = l₁ ^ 2 + l₂ ^ 2 + l₃ ^ 2 →
      c₁ ^ 2 + c₂ ^ 2 + c₃ ^ 2 = 1 →
      let σ := c₁ ^ 2 * l₁ + c₂ ^ 2 * l₂ + c₃ ^ 2 * l₃
      let σhat := σ / r
      let neg3R := 3 * l₁ * l₂ * l₃ + (3 / 2 : ℝ) * r ^ 2 * σ
      (r ^ 6 - 54 * (l₁ * l₂ * l₃) ^ 2 =
        2 * (l₁ - l₂) ^ 2 * (l₁ + 2 * l₂) ^ 2 * (2 * l₁ + l₂) ^ 2) ∧
      (-(1 / Real.sqrt 6) * r ^ 3 ≤ 3 * l₁ * l₂ * l₃) ∧
      (((3 / 2 : ℝ) * σhat - 1 / Real.sqrt 6) * r ^ 3 ≤ neg3R) ∧
      (Real.sqrt 6 / 9 < σhat → 0 < neg3R) ∧
      (neg3R - 3 * σ ^ 3 = 3 * (l₁ - σ) * (l₁ ^ 2 + l₁ * σ + σ ^ 2 - (1 / 2 : ℝ) * r ^ 2)) ∧
      (r / Real.sqrt 6 ≤ σ → 3 * σhat ^ 3 * r ^ 3 ≤ neg3R) ∧
      (phiQ σhat * r ^ 3 ≤ neg3R ∧ neg3R ≤ -phiQ (-σhat) * r ^ 3) ∧
      (c₃ = 0 → 0 < σ → 0 < neg3R)) ∧
    (∀ (A : Mat3) (ω : Vec3) (lam : ℝ),
      A.trace = 0 → ω = vortVec A → ω ≠ 0 → symPart A *ᵥ ω = lam • ω →
      -invR A = lam ^ 3 + invQ A * lam ∧
      (invQ A = 0 → -3 * invR A = 3 * lam ^ 3)) := by
  constructor
  · intro l₁ l₂ l₃ r c₁ c₂ c₃ h12 h23 hsum hr hr2 hc
    dsimp only
    obtain ⟨hsos, hdet_le, hlin, hfac, hcub, hphi_lo⟩ :=
      q0_lower_bound_core l₁ l₂ l₃ r c₁ c₂ c₃ h12 h23 hsum hr hr2 hc
    have hsqrt6_pos : 0 < Real.sqrt 6 := Real.sqrt_pos.mpr (by norm_num)
    have hsq6 : (Real.sqrt 6) ^ 2 = 6 := Real.sq_sqrt (by norm_num)
    have hcrit : Real.sqrt 6 / 9 < (c₁ ^ 2 * l₁ + c₂ ^ 2 * l₂ + c₃ ^ 2 * l₃) / r →
        0 < 3 * l₁ * l₂ * l₃ + (3 / 2 : ℝ) * r ^ 2 * (c₁ ^ 2 * l₁ + c₂ ^ 2 * l₂ + c₃ ^ 2 * l₃) := by
      intro hgt
      have h1 : 1 / Real.sqrt 6 = (3 / 2 : ℝ) * (Real.sqrt 6 / 9) := by
        field_simp [ne_of_gt hsqrt6_pos]
        linarith only [hsq6]
      have hpos : 0 < ((3 / 2 : ℝ) * ((c₁ ^ 2 * l₁ + c₂ ^ 2 * l₂ + c₃ ^ 2 * l₃) / r) -
          1 / Real.sqrt 6) * r ^ 3 :=
        mul_pos (by linarith only [hgt, h1]) (pow_pos hr 3)
      linarith only [hpos, hlin]
    have hphi_hi : 3 * l₁ * l₂ * l₃ + (3 / 2 : ℝ) * r ^ 2 * (c₁ ^ 2 * l₁ + c₂ ^ 2 * l₂ + c₃ ^ 2 * l₃) ≤
        -phiQ (-((c₁ ^ 2 * l₁ + c₂ ^ 2 * l₂ + c₃ ^ 2 * l₃) / r)) * r ^ 3 := by
      have hrev := (q0_lower_bound_core (-l₃) (-l₂) (-l₁) r c₃ c₂ c₁
        (by linarith only [h23]) (by linarith only [h12]) (by linarith only [hsum])
        hr (by linarith only [hr2]) (by linarith only [hc])).2.2.2.2.2
      have hσ_rev : (c₃ ^ 2 * -l₃ + c₂ ^ 2 * -l₂ + c₁ ^ 2 * -l₁) / r =
          -((c₁ ^ 2 * l₁ + c₂ ^ 2 * l₂ + c₃ ^ 2 * l₃) / r) := by ring
      have hR_rev : 3 * -l₃ * -l₂ * -l₁ + (3 / 2 : ℝ) * r ^ 2 *
          (c₃ ^ 2 * -l₃ + c₂ ^ 2 * -l₂ + c₁ ^ 2 * -l₁) =
          -(3 * l₁ * l₂ * l₃ + (3 / 2 : ℝ) * r ^ 2 * (c₁ ^ 2 * l₁ + c₂ ^ 2 * l₂ + c₃ ^ 2 * l₃)) := by
        ring
      rw [hσ_rev, hR_rev] at hrev
      linarith only [hrev]
    have hc3_eject : c₃ = 0 → 0 < c₁ ^ 2 * l₁ + c₂ ^ 2 * l₂ + c₃ ^ 2 * l₃ →
        0 < 3 * l₁ * l₂ * l₃ + (3 / 2 : ℝ) * r ^ 2 * (c₁ ^ 2 * l₁ + c₂ ^ 2 * l₂ + c₃ ^ 2 * l₃) := by
      intro hc3 hσp
      subst hc3
      have hc12 : c₁ ^ 2 + c₂ ^ 2 = 1 := by linarith only [hc]
      have hσ_eq : c₁ ^ 2 * l₁ + c₂ ^ 2 * l₂ + 0 ^ 2 * l₃ = c₁ ^ 2 * l₁ + c₂ ^ 2 * l₂ := by ring
      rw [hσ_eq] at hσp ⊢
      rcases le_or_gt l₂ 0 with hl2_le | hl2_pos
      · have hl1_ge : 0 ≤ l₁ := by linarith only [h12, h23, hsum]
        have hl3_le : l₃ ≤ 0 := le_trans h23 hl2_le
        have hdet_nn : 0 ≤ 3 * l₁ * l₂ * l₃ := by
          have : 3 * l₁ * l₂ * l₃ = 3 * l₁ * (-l₂) * (-l₃) := by ring
          rw [this]
          have h2n : 0 ≤ -l₂ := by linarith only [hl2_le]
          have h3n : 0 ≤ -l₃ := by linarith only [hl3_le]
          positivity
        nlinarith only [hdet_nn, hσp, sq_pos_of_pos hr]
      · have hl3 : l₃ = -(l₁ + l₂) := by linarith only [hsum]
        have hid : 3 * l₁ * l₂ * l₃ + (3 / 2 : ℝ) * r ^ 2 * (c₁ ^ 2 * l₁ + c₂ ^ 2 * l₂) =
            3 * l₂ ^ 3 + (3 / 2 : ℝ) * r ^ 2 * (c₁ ^ 2 * (l₁ - l₂)) := by
          have hdet2 : 3 * l₁ * l₂ * l₃ = 3 * l₂ ^ 3 - (3 / 2 : ℝ) * r ^ 2 * l₂ := by
            rw [hr2, hl3]; ring
          rw [hdet2]
          linear_combination (3 / 2 : ℝ) * r ^ 2 * l₂ * hc12
        rw [hid]
        have h1 : 0 < 3 * l₂ ^ 3 := by positivity
        have h2 : 0 ≤ (3 / 2 : ℝ) * r ^ 2 * (c₁ ^ 2 * (l₁ - l₂)) := by
          have : 0 ≤ l₁ - l₂ := by linarith only [h12]
          positivity
        linarith only [h1, h2]
    exact ⟨hsos, hdet_le, hlin, hcrit, hfac, hcub, ⟨hphi_lo, hphi_hi⟩, hc3_eject⟩
  · -- Part (c): Universal eigenvector identity -R = λ³ + Q λ for ALL Q ∈ ℝ
    intro A ω lam hAtr hω hωne hSω
    obtain ⟨hsplit, _, hΩv, _, _⟩ :=
      (velocity_gradient_QRD_and_restricted_euler_cancellation).1 A ω hAtr
    obtain ⟨_, _, _, hCH⟩ :=
      (velocity_gradient_QRD_and_restricted_euler_cancellation).2.1 A hAtr
    have hcross0 : vecCross ω ω = 0 := by
      apply vec3_ext' <;>
        simp only [vecCross, Pi.zero_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
          Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, Fin.isValue] <;> ring
    have hAω : A *ᵥ ω = lam • ω := by
      have h1 : A *ᵥ ω = symPart A *ᵥ ω + skewPart A *ᵥ ω := by
        conv_lhs => rw [hsplit]
        rw [Matrix.add_mulVec]
      rw [h1, hSω, hΩv, ← hω, hcross0, smul_zero, add_zero]
    have hA2ω : (A * A) *ᵥ ω = (lam ^ 2) • ω := by
      rw [← Matrix.mulVec_mulVec, hAω, Matrix.mulVec_smul, hAω, smul_smul, sq]
    have hA3ω : (A * A * A) *ᵥ ω = (lam ^ 3) • ω := by
      rw [← Matrix.mulVec_mulVec, hAω, Matrix.mulVec_smul, hA2ω, smul_smul]
      congr 1; ring
    have hCHω : (lam ^ 3 + invQ A * lam + invR A) • ω = 0 := by
      have h0 : (A * A * A + invQ A • A + invR A • (1 : Mat3)) *ᵥ ω = 0 := by
        rw [hCH, Matrix.zero_mulVec]
      rw [Matrix.add_mulVec, Matrix.add_mulVec, Matrix.smul_mulVec, Matrix.smul_mulVec,
        hA3ω, hAω, Matrix.one_mulVec, smul_smul, ← add_smul, ← add_smul] at h0
      exact h0
    have hcoeff : lam ^ 3 + invQ A * lam + invR A = 0 := by
      by_contra hne
      apply hωne
      have h1 := congr_arg (fun v : Vec3 => (lam ^ 3 + invQ A * lam + invR A)⁻¹ • v) hCHω
      simp only [smul_smul, inv_mul_cancel₀ hne, one_smul, smul_zero] at h1
      exact h1
    refine ⟨by linarith only [hcoeff], ?_⟩
    intro hQ0
    rw [hQ0] at hcoeff
    linarith only [hcoeff]

-- ============================================================================
-- Section 5: Theorem 58 — Q = 0 Strain-Ejection Dilemma & Viscous Identity
-- ============================================================================

/-- Planar shear-layer velocity-gradient matrix `u E₁₂`. -/
def shearLayerMat (u : ℝ) : Mat3 :=
  Matrix.of ![![0, u, 0], ![0, 0, 0], ![0, 0, 0]]

/-- **Theorem 58 (`Q = 0` Strain–Ejection Dilemma & Exact Pointwise Viscous Decomposition):**
1. Exact `Q = 0` strain–ejection dichotomy: given `dQ = -3R + tr(S Π°)`,
   `dE_S = -3 det S - (1/4) ωᵀ S ω - tr(S Π°)`, `R = -det S - (1/4) ωᵀ S ω`, and
   `ωᵀ S ω = 2 σ̂ r³`,
   - `dQ + dE_S = σ̂ r³`;
   - Whenever `0 < Φ r³ ≤ -3R`, staying on `Q = 0` (`dQ = 0`) forces an actively accelerating
     pressure Hessian `-tr(S Π°) ≥ Φ r³ > 0`, whereas any braking pressure Hessian
     (`0 ≤ tr(S Π°)`) strictly ejects into `Q > 0` (`dQ ≥ Φ r³ > 0`).
2. Exact pointwise viscous algebraic identity (certified with `HasDerivAt` for `ΔQ`):
   for every `A, lapA : Mat3`, `dA : Fin 3 → Mat3`, setting
   `lapQ := -((A * lapA).trace + ∑ k, (dA k * dA k).trace)`,
   - `-(A * lapA).trace = lapQ + ((∑ k, ‖symPart (dA k)‖_F²) - (1/2) (∑ k, |vortVec (dA k)|²))`;
   - For any `C²` 1D slice `A(x)` with `HasDerivAt A A'` and `HasDerivAt A' A''`,
     `HasDerivAt (fun s => invQ (A s)) (-(A x * A' x).trace) x` and
     `HasDerivAt (fun s => -(A s * A' s).trace) (-((A x * A'' x).trace + (A' x * A' x).trace)) x`;
   - On every planar shear layer `A = shearLayerMat u`, `A.trace = 0`, `invQ A = 0`, `invR A = 0`,
     `(A * lapA).trace = 0`, and `∑ k, ‖symPart (dA k)‖_F² - (1/2) ∑ k, |vortVec (dA k)|² = 0`. -/
theorem q0_strain_ejection_dilemma_and_viscous_decomp :
    (∀ dQ dES R detS ωSω trSP0 σhat r Φ : ℝ,
      dQ = -3 * R + trSP0 →
      dES = -3 * detS - (1 / 4 : ℝ) * ωSω - trSP0 →
      R = -detS - (1 / 4 : ℝ) * ωSω →
      ωSω = 2 * σhat * r ^ 3 →
      dQ + dES = σhat * r ^ 3 ∧
      (0 < Φ * r ^ 3 → Φ * r ^ 3 ≤ -3 * R →
        (dQ = 0 → Φ * r ^ 3 ≤ -trSP0 ∧ 0 < -trSP0) ∧
        (0 ≤ trSP0 → Φ * r ^ 3 ≤ dQ ∧ 0 < dQ))) ∧
    (∀ (A lapA : Mat3) (dA : Fin 3 → Mat3),
      let lapQ := -((A * lapA).trace + ∑ k : Fin 3, (dA k * dA k).trace);
      -(A * lapA).trace =
        lapQ + ((∑ k : Fin 3, hsNormSq (symPart (dA k))) -
          (1 / 2 : ℝ) * (∑ k : Fin 3, vecSqNorm (vortVec (dA k))))) ∧
    (∀ (A A' A'' : ℝ → Mat3) (x : ℝ),
      (∀ (s : ℝ) (i j : Fin 3), HasDerivAt (fun t => A t i j) (A' s i j) s) →
      (∀ i j : Fin 3, HasDerivAt (fun t => A' t i j) (A'' x i j) x) →
      HasDerivAt (fun t => invQ (A t)) (-(A x * A' x).trace) x ∧
      HasDerivAt (fun t => -(A t * A' t).trace)
        (-((A x * A'' x).trace + (A' x * A' x).trace)) x) ∧
    (∀ (u lapu : ℝ) (du : Fin 3 → ℝ),
      let A := shearLayerMat u
      let lapA := shearLayerMat lapu
      let dA := fun k : Fin 3 => shearLayerMat (du k)
      A.trace = 0 ∧ invQ A = 0 ∧ invR A = 0 ∧
      (A * lapA).trace = 0 ∧
      (∑ k : Fin 3, hsNormSq (symPart (dA k))) -
        (1 / 2 : ℝ) * (∑ k : Fin 3, vecSqNorm (vortVec (dA k))) = 0) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro dQ dES R detS ωSω trSP0 σhat r Φ hdQ hdES hR hω
    refine ⟨by linarith only [hdQ, hdES, hR, hω], ?_⟩
    intro hΦpos h3R
    exact ⟨fun h0 => ⟨by linarith only [hdQ, h3R, h0], by linarith only [hdQ, h3R, h0, hΦpos]⟩,
      fun htr => ⟨by linarith only [hdQ, h3R, htr], by linarith only [hdQ, h3R, htr, hΦpos]⟩⟩
  · intro A lapA dA
    dsimp only
    have htrB : ∀ B : Mat3, (B * B).trace = hsNormSq (symPart B) - (1 / 2 : ℝ) * vecSqNorm (vortVec B) := by
      intro B
      rw [hsNormSq_expand]
      simp only [symPart, vortVec, vecSqNorm, Matrix.trace, Matrix.diag, Matrix.mul_apply,
        Matrix.add_apply, Matrix.smul_apply, Matrix.transpose_apply, smul_eq_mul,
        Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons, Fin.isValue]
      ring
    simp_rw [htrB]
    simp only [Fin.sum_univ_three]
    ring
  · intro A A' A'' x hA hA'
    refine ⟨((velocity_gradient_QRD_and_restricted_euler_cancellation).2.2.2 A (A' x) x (hA x)).1, ?_⟩
    have hterm : ∀ i j : Fin 3,
        HasDerivAt (fun t => A t i j * A' t j i)
          (A' x i j * A' x j i + A x i j * A'' x j i) x := fun i j =>
      (hA x i j).mul (hA' j i)
    have htr : HasDerivAt (fun t => (A t * A' t).trace)
        (∑ i : Fin 3, ∑ j : Fin 3, (A' x i j * A' x j i + A x i j * A'' x j i)) x := by
      have heq : (fun t => (A t * A' t).trace) =
          fun t => ∑ i : Fin 3, ∑ j : Fin 3, A t i j * A' t j i := by
        funext t
        simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply]
      rw [heq]
      exact HasDerivAt.fun_sum fun i _ => HasDerivAt.fun_sum fun j _ => hterm i j
    refine htr.fun_neg.congr_deriv ?_
    simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three, Fin.isValue]
    ring
  · intro u lapu du
    dsimp only
    refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · simp only [shearLayerMat, m3_sum_expand, Matrix.of_apply, Matrix.cons_val_zero,
        Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, Fin.isValue]
      ring
    · simp only [invQ, shearLayerMat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.of_apply,
        Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons, Fin.isValue]
      ring
    · simp only [invR, shearLayerMat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.of_apply,
        Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons, Fin.isValue]
      ring
    · simp only [shearLayerMat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.of_apply,
        Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons, Fin.isValue]
      ring
    · have hpt : ∀ c : ℝ, hsNormSq (symPart (shearLayerMat c)) -
          (1 / 2 : ℝ) * vecSqNorm (vortVec (shearLayerMat c)) = 0 := by
        intro c
        rw [hsNormSq_expand]
        simp only [symPart, vortVec, shearLayerMat, vecSqNorm, Matrix.add_apply, Matrix.smul_apply,
          Matrix.transpose_apply, Matrix.of_apply, smul_eq_mul, Fin.sum_univ_three,
          Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
          Matrix.tail_cons, Fin.isValue]
        ring
      simp only [Fin.sum_univ_three]
      linarith only [hpt (du 0), hpt (du 1), hpt (du 2)]

-- ============================================================================
-- Section 6: Theorem 59 — Axisymmetric Wall Corner, Centrifugal Monotonicity & Γ L^p
-- ============================================================================

/-- **Theorem 59 (Hou–Luo Wall-Corner Identity, Centrifugal/Projection Monotonicity & `Γ` `L^p` Dissipation):**
1. Exact Hou–Luo wall-corner identity: for `A = Matrix.of ![![a, 0, 0], ![0, 0, g], ![0, 0, -a]]`
   and `P = Matrix.of ![![-2a² - Pzz, 0, 0], ![0, 0, 0], ![0, 0, Pzz]]`:
   `A.trace = 0`, `invQ A = -a²`, `invR A = 0`, `symPart A *ᵥ vortVec A = a • vortVec A`,
   `P.trace = -2a² = 2 * invQ A`, and `-(symPart A * (P - (P.trace / 3) • I)).trace = 2 a (a² + Pzz)`.
2. Exact centrifugal swirl-energy radius law (`2 E_θ / G₂ = 2 E₀ / G₂ - 2 E_pol / G₂ ≤ 2 E₀ / G₂`)
   and abstract Hilbert-space orthogonal projection monotonicity:
   for any real inner product space `H` and subspaces `K₁ ≤ K₂` admitting orthogonal projections,
   `‖K₁.orthogonalProjection x‖² ≤ ‖K₂.orthogonalProjection x‖²`.
3. Exact cylindrical `Γ` `L^p` dissipation (`p = 2k + 2` even) on `[0, R]` (`0 ≤ R`) for `C²` `Γ`
   with `Γ 0 = 0`, `Γ R = 0`:
   `∫₀ᴿ (Γ'' r - Γ' r / r) (Γ r)^(p-1) r dr = ∫₀ᴿ (r Γ'' r - Γ' r) (Γ r)^(p-1) dr`
   `= -((p - 1 : ℕ) : ℝ) ∫₀ᴿ (Γ r)^(p-2) (Γ' r)² r dr ≤ 0`. -/
theorem axisymmetric_wall_corner_centrifugal_and_gamma_dissipation :
    (∀ a g Pzz : ℝ,
      let A : Mat3 := Matrix.of ![![a, 0, 0], ![0, 0, g], ![0, 0, -a]]
      let P : Mat3 := Matrix.of ![![-2 * a ^ 2 - Pzz, 0, 0], ![0, 0, 0], ![0, 0, Pzz]]
      A.trace = 0 ∧
      invQ A = -a ^ 2 ∧
      invR A = 0 ∧
      symPart A *ᵥ vortVec A = a • vortVec A ∧
      P.trace = -2 * a ^ 2 ∧
      P.trace = 2 * invQ A ∧
      -(symPart A * (P - (P.trace / 3) • (1 : Mat3))).trace = 2 * a * (a ^ 2 + Pzz)) ∧
    (∀ E_pol E_theta E0 G2 : ℝ,
      E_pol + E_theta = E0 → 0 ≤ E_pol → 0 < E_theta → 0 < G2 →
      2 * E_theta / G2 = 2 * E0 / G2 - 2 * E_pol / G2 ∧
      2 * E_theta / G2 ≤ 2 * E0 / G2) ∧
    (∀ {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
      (K₁ K₂ : Submodule ℝ H) [K₁.HasOrthogonalProjection] [K₂.HasOrthogonalProjection],
      K₁ ≤ K₂ → ∀ x : H,
      ‖(K₁.orthogonalProjectionOnto x : H)‖ ^ 2 ≤ ‖(K₂.orthogonalProjectionOnto x : H)‖ ^ 2) ∧
    (∀ (R : ℝ) (k : ℕ) (Γ Γ' Γ'' : ℝ → ℝ),
      0 ≤ R →
      (∀ r ∈ Set.Icc (0 : ℝ) R, HasDerivAt Γ (Γ' r) r) →
      (∀ r ∈ Set.Icc (0 : ℝ) R, HasDerivAt Γ' (Γ'' r) r) →
      ContinuousOn Γ'' (Set.Icc (0 : ℝ) R) →
      Γ 0 = 0 → Γ R = 0 →
      let p : ℕ := 2 * k + 2
      (∫ r in (0 : ℝ)..R, (Γ'' r - Γ' r / r) * (Γ r) ^ (p - 1) * r) =
        -((p - 1 : ℕ) : ℝ) * (∫ r in (0 : ℝ)..R, (Γ r) ^ (p - 2) * (Γ' r) ^ 2 * r) ∧
      (∫ r in (0 : ℝ)..R, (Γ'' r - Γ' r / r) * (Γ r) ^ (p - 1) * r) ≤ 0) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · -- Part (a): Hou-Luo wall corner
    intro a g Pzz
    dsimp only
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · simp only [m3_sum_expand, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, Fin.isValue]; ring
    · simp only [invQ, Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.of_apply,
        Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons, Fin.isValue]; ring
    · simp only [invR, Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.of_apply,
        Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons, Fin.isValue]; ring
    · apply vec3_ext' <;>
        simp only [symPart, vortVec, Matrix.mulVec, dotProduct, Matrix.add_apply,
          Matrix.smul_apply, Matrix.transpose_apply, Matrix.of_apply, Pi.smul_apply,
          smul_eq_mul, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one,
          Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, Fin.isValue] <;> ring
    · simp only [m3_sum_expand, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, Fin.isValue]; ring
    · simp only [invQ, Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.of_apply,
        Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons, Fin.isValue]; ring
    · simp only [symPart, Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.sub_apply,
        Matrix.add_apply, Matrix.smul_apply, Matrix.transpose_apply, Matrix.of_apply,
        Matrix.one_apply, smul_eq_mul, Fin.sum_univ_three, Matrix.cons_val_zero,
        Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons,
        Fin.isValue]
      norm_num; ring
  · -- Part (b1): centrifugal swirl-energy radius law
    intro E_pol E_theta E0 G2 hsum hpol _ hG2
    have hG2ne : G2 ≠ 0 := ne_of_gt hG2
    have hid : 2 * E_theta / G2 = 2 * E0 / G2 - 2 * E_pol / G2 := by
      field_simp [hG2ne]; linarith only [hsum]
    refine ⟨hid, ?_⟩
    rw [hid]
    have hnn : 0 ≤ 2 * E_pol / G2 := div_nonneg (by linarith only [hpol]) (le_of_lt hG2)
    linarith only [hnn]
  · -- Part (b2): Hilbert-space subspace monotonicity of orthogonal projections
    intro H _ _ K₁ K₂ _ _ hle x
    set p₁ : H := (K₁.orthogonalProjectionOnto x : H)
    set p₂ : H := (K₂.orthogonalProjectionOnto x : H)
    have hp₁_K₁ : p₁ ∈ K₁ := (K₁.orthogonalProjectionOnto x).property
    have hp₁_K₂ : p₁ ∈ K₂ := hle hp₁_K₁
    have h1_orth : ⟪p₁, x - p₁⟫ = 0 := by
      have hmem : x - p₁ ∈ K₁ᗮ := Submodule.sub_starProjection_mem_orthogonal x
      exact (Submodule.mem_orthogonal K₁ (x - p₁)).mp hmem p₁ hp₁_K₁
    have h2_orth : ⟪p₁, x - p₂⟫ = 0 := by
      have hmem : x - p₂ ∈ K₂ᗮ := Submodule.sub_starProjection_mem_orthogonal x
      exact (Submodule.mem_orthogonal K₂ (x - p₂)).mp hmem p₁ hp₁_K₂
    have hdiff_orth : ⟪p₁, p₂ - p₁⟫ = 0 := by
      have hrew : p₂ - p₁ = (x - p₁) - (x - p₂) := by abel
      rw [hrew, inner_sub_right, h1_orth, h2_orth, sub_zero]
    have hpyth : ‖p₂‖ ^ 2 = ‖p₁‖ ^ 2 + ‖p₂ - p₁‖ ^ 2 := by
      have hrew : p₂ = p₁ + (p₂ - p₁) := by abel
      conv_lhs => rw [hrew]
      rw [norm_add_sq_real, hdiff_orth]
      ring
    nlinarith only [hpyth, sq_nonneg ‖p₂ - p₁‖]
  · -- Part (c): exact cylindrical Γ L^p dissipation via FTC
    intro R k Γ Γ' Γ'' hR hΓ hΓ' hΓ'' h0 hR0
    dsimp only
    have hp1 : 2 * k + 2 - 1 = 2 * k + 1 := by omega
    have hp2 : 2 * k + 2 - 2 = 2 * k := by omega
    rw [hp1, hp2]
    have hrew : (fun r : ℝ => (Γ'' r - Γ' r / r) * (Γ r) ^ (2 * k + 1) * r) =
        fun r => (r * Γ'' r - Γ' r) * (Γ r) ^ (2 * k + 1) := by
      funext r
      by_cases hr : r = 0
      · subst hr
        simp only [h0, zero_pow (Nat.succ_ne_zero (2 * k)), mul_zero]
      · field_simp [hr]
    rw [hrew]
    have hΓ_cont : ContinuousOn Γ (Set.Icc 0 R) :=
      fun r hr => (hΓ r hr).continuousAt.continuousWithinAt
    have hΓ'_cont : ContinuousOn Γ' (Set.Icc 0 R) :=
      fun r hr => (hΓ' r hr).continuousAt.continuousWithinAt
    have hint1 : IntervalIntegrable (fun r => (r * Γ'' r - Γ' r) * (Γ r) ^ (2 * k + 1))
        volume 0 R := by
      have hc : ContinuousOn (fun r => (r * Γ'' r - Γ' r) * (Γ r) ^ (2 * k + 1)) (Set.Icc 0 R) :=
        ((continuousOn_id.mul hΓ'').sub hΓ'_cont).mul (hΓ_cont.pow (2 * k + 1))
      exact hc.intervalIntegrable_of_Icc hR
    have hint2 : IntervalIntegrable (fun r => (Γ r) ^ (2 * k) * (Γ' r) ^ 2 * r) volume 0 R := by
      have hc : ContinuousOn (fun r => (Γ r) ^ (2 * k) * (Γ' r) ^ 2 * r) (Set.Icc 0 R) :=
        ((hΓ_cont.pow (2 * k)).mul (hΓ'_cont.pow 2)).mul continuousOn_id
      exact hc.intervalIntegrable_of_Icc hR
    let F : ℝ → ℝ := fun r =>
      r * Γ' r * (Γ r) ^ (2 * k + 1) - (2 / ((2 * k + 2 : ℕ) : ℝ)) * (Γ r) ^ (2 * k + 2)
    have hF : ∀ r ∈ Set.uIcc (0 : ℝ) R,
        HasDerivAt F ((r * Γ'' r - Γ' r) * (Γ r) ^ (2 * k + 1) +
          ((2 * k + 1 : ℕ) : ℝ) * ((Γ r) ^ (2 * k) * (Γ' r) ^ 2 * r)) r := by
      intro r hr
      rw [Set.uIcc_of_le hR] at hr
      have hd1 : HasDerivAt (fun s => s * Γ' s) (1 * Γ' r + r * Γ'' r) r :=
        (hasDerivAt_id' r).fun_mul (hΓ' r hr)
      have hd2 : HasDerivAt (fun s => (Γ s) ^ (2 * k + 1))
          (((2 * k + 1 : ℕ) : ℝ) * (Γ r) ^ (2 * k) * Γ' r) r := by
        have hp := (hΓ r hr).fun_pow (2 * k + 1)
        exact hp.congr_deriv (by rw [Nat.add_sub_cancel])
      have hd3 : HasDerivAt (fun s => (2 / ((2 * k + 2 : ℕ) : ℝ)) * (Γ s) ^ (2 * k + 2))
          ((2 / ((2 * k + 2 : ℕ) : ℝ)) * (((2 * k + 2 : ℕ) : ℝ) * (Γ r) ^ (2 * k + 1) * Γ' r)) r := by
        have hpow := (hΓ r hr).fun_pow (2 * k + 2)
        have hsub : 2 * k + 2 - 1 = 2 * k + 1 := by omega
        exact (hpow.congr_deriv (by rw [hsub])).const_mul _
      refine ((hd1.fun_mul hd2).fun_sub hd3).congr_deriv ?_
      have hne : ((2 * k + 2 : ℕ) : ℝ) ≠ 0 := by positivity
      field_simp [hne]
      ring
    have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt hF
      (hint1.add (hint2.const_mul ((2 * k + 1 : ℕ) : ℝ)))
    have hFR : F R = 0 := by
      dsimp only [F]
      simp only [hR0, zero_pow (Nat.succ_ne_zero (2 * k)),
        zero_pow (Nat.succ_ne_zero (2 * k + 1)), mul_zero, sub_self]
    have hF0 : F 0 = 0 := by
      dsimp only [F]
      simp only [h0, zero_pow (Nat.succ_ne_zero (2 * k)),
        zero_pow (Nat.succ_ne_zero (2 * k + 1)), mul_zero, sub_self]
    rw [hFR, hF0, sub_self,
      intervalIntegral.integral_add hint1 (hint2.const_mul ((2 * k + 1 : ℕ) : ℝ)),
      intervalIntegral.integral_const_mul] at hftc
    have heq : (∫ r in (0 : ℝ)..R, (r * Γ'' r - Γ' r) * (Γ r) ^ (2 * k + 1)) =
        -((2 * k + 1 : ℕ) : ℝ) * (∫ r in (0 : ℝ)..R, (Γ r) ^ (2 * k) * (Γ' r) ^ 2 * r) := by
      linarith only [hftc]
    refine ⟨heq, ?_⟩
    rw [heq]
    have hint_nn : 0 ≤ ∫ r in (0 : ℝ)..R, (Γ r) ^ (2 * k) * (Γ' r) ^ 2 * r := by
      apply intervalIntegral.integral_nonneg hR
      intro r hr
      have heven : (Γ r) ^ (2 * k) = ((Γ r) ^ 2) ^ k := by rw [← pow_mul]
      rw [heven]
      have h1 : 0 ≤ ((Γ r) ^ 2) ^ k := pow_nonneg (sq_nonneg _) k
      have h2 : 0 ≤ (Γ' r) ^ 2 := sq_nonneg _
      have h3 : 0 ≤ r := hr.1
      positivity
    have hc_pos : (0 : ℝ) ≤ ((2 * k + 1 : ℕ) : ℝ) := by positivity
    nlinarith only [hint_nn, hc_pos]

-- ============================================================================
-- Section 7: Theorem 60 — Betchov–Miller Eigenvalue Bound & Grönwall Closure
-- ============================================================================

/-- **Theorem 60 (Betchov–Miller Determinant Split, Sharp Eigenvalue Bound & Scale-Critical Grönwall):**
1. Universal `3×3` determinant identity (NO tracelessness assumption required!):
   `∀ A : Mat3, A.det = (symPart A).det + (1/4) * quadForm (vortVec A) (symPart A)`.
2. Exact traceless eigenvalue identities (`λ₁ ≥ λ₂ ≥ λ₃`, `λ₁ + λ₂ + λ₃ = 0`, `s₂ = ∑ λᵢ²`):
   - `-4 λ₁ λ₂ λ₃ = 2 λ₂ s₂ - 4 λ₂³`,
   - `6 λ₂² ≤ s₂`,
   - `-4 λ₁ λ₂ λ₃ ≤ 2 max λ₂ 0 * s₂ - 4 (max λ₂ 0)³ ≤ 2 max λ₂ 0 * s₂`,
   - `0 ≤ λ₂ ⇒ 8 λ₂³ ≤ -4 λ₁ λ₂ λ₃`,
   - Sharpness of `c_* = 2` via `λ = (1, ε, -1 - ε)` (`ε > 0`):
     `-4 λ₁ λ₂ λ₃ / (λ₂ s₂) = 2 - 4 ε² / (2 + 2 ε + 2 ε²)`, approaching `2` arbitrarily closely.
3. Exact scale-critical Young–Grönwall enstrophy closure:
   - General Young absorption (`0 < θ < 1`, `ν > 0`, `M, Ω, D ≥ 0`):
     `2 M Ω^θ D^(1 - θ) ≤ 2 ν D + (2 θ ((1 - θ)/ν)^((1 - θ)/θ)) M^(1/θ) Ω`;
   - Concrete `θ = 1/2` (`2 M √Ω √D ≤ 2 ν D + (M²/(2ν)) Ω`) and `θ = 1/4`
     (`2 M Ω^(1/4) D^(3/4) ≤ 2 ν D + (27 M⁴/(128 ν³)) Ω`) absorption bounds;
   - Endpoint `θ = 0` smallness (`M ≤ ν`, `0 ≤ D`, `Ω' + 2 ν D ≤ 2 M D ⇒ Ω' ≤ 0`);
   - Full exponential Grönwall closure:
     `Ω(T) ≤ Ω(0) * exp(∫₀ᵀ (2 θ ((1 - θ)/ν)^((1 - θ)/θ)) (M t)^(1/θ) dt)`. -/
theorem betchov_miller_eigenvalue_sharp_bound_and_gronwall :
    (∀ A : Mat3, A.det = (symPart A).det + (1 / 4 : ℝ) * quadForm (vortVec A) (symPart A)) ∧
    (∀ l₁ l₂ l₃ : ℝ, l₂ ≤ l₁ → l₃ ≤ l₂ → l₁ + l₂ + l₃ = 0 →
      let s2 := l₁ ^ 2 + l₂ ^ 2 + l₃ ^ 2;
      -4 * (l₁ * l₂ * l₃) = 2 * l₂ * s2 - 4 * l₂ ^ 3 ∧
      6 * l₂ ^ 2 ≤ s2 ∧
      -4 * (l₁ * l₂ * l₃) ≤ 2 * max l₂ 0 * s2 - 4 * (max l₂ 0) ^ 3 ∧
      -4 * (l₁ * l₂ * l₃) ≤ 2 * max l₂ 0 * s2 ∧
      (0 ≤ l₂ → 8 * l₂ ^ 3 ≤ -4 * (l₁ * l₂ * l₃))) ∧
    ((∀ ε : ℝ, 0 < ε →
        let l₁ : ℝ := 1
        let l₂ : ℝ := ε
        let l₃ : ℝ := -(1 + ε)
        let s2 := l₁ ^ 2 + l₂ ^ 2 + l₃ ^ 2
        (l₂ ≤ l₁ → l₃ ≤ l₂ ∧ l₁ + l₂ + l₃ = 0) ∧
        -4 * (l₁ * l₂ * l₃) / (l₂ * s2) = 2 - 4 * ε ^ 2 / (2 + 2 * ε + 2 * ε ^ 2)) ∧
      (∀ δ : ℝ, 0 < δ → ∃ ε : ℝ, 0 < ε ∧ ε ≤ 1 ∧
        2 - δ < -4 * (1 * ε * (-(1 + ε))) / (ε * (1 ^ 2 + ε ^ 2 + (-(1 + ε)) ^ 2)))) ∧
    ((∀ θ ν M Ω D : ℝ, 0 < θ → θ < 1 → 0 < ν → 0 ≤ M → 0 ≤ Ω → 0 ≤ D →
        2 * M * Ω ^ θ * D ^ (1 - θ) ≤
          2 * ν * D + (2 * θ * ((1 - θ) / ν) ^ ((1 - θ) / θ)) * M ^ (1 / θ) * Ω) ∧
      (∀ ν M Ω D : ℝ, 0 < ν → 0 ≤ M → 0 ≤ Ω → 0 ≤ D →
        2 * M * Real.sqrt Ω * Real.sqrt D ≤ 2 * ν * D + (M ^ 2 / (2 * ν)) * Ω) ∧
      (∀ ν M Ω D : ℝ, 0 < ν → 0 ≤ M → 0 ≤ Ω → 0 ≤ D →
        2 * M * Ω ^ (1 / 4 : ℝ) * D ^ (3 / 4 : ℝ) ≤
          2 * ν * D + (27 * M ^ 4 / (128 * ν ^ 3)) * Ω) ∧
      (∀ ν M Ω' D : ℝ, M ≤ ν → 0 ≤ D → Ω' + 2 * ν * D ≤ 2 * M * D → Ω' ≤ 0) ∧
      (∀ (θ ν T : ℝ) (Ω Ω' D M : ℝ → ℝ),
        0 < θ → θ < 1 → 0 < ν → 0 ≤ T →
        ContinuousOn Ω (Set.Icc 0 T) →
        ContinuousOn M (Set.Icc 0 T) →
        (∀ t ∈ Set.Icc 0 T, 0 ≤ M t) →
        (∀ t ∈ Set.Ioo 0 T, HasDerivAt Ω (Ω' t) t) →
        (∀ t ∈ Set.Ioo 0 T, 0 ≤ Ω t ∧ 0 ≤ D t ∧
          Ω' t + 2 * ν * D t ≤ 2 * M t * (Ω t) ^ θ * (D t) ^ (1 - θ)) →
        Ω T ≤ Ω 0 * Real.exp (∫ t in (0 : ℝ)..T,
          (2 * θ * ((1 - θ) / ν) ^ ((1 - θ) / θ)) * (M t) ^ (1 / θ)))) := by
  have hyoung_gen : ∀ θ ν M Ω D : ℝ, 0 < θ → θ < 1 → 0 < ν → 0 ≤ M → 0 ≤ Ω → 0 ≤ D →
      2 * M * Ω ^ θ * D ^ (1 - θ) ≤
        2 * ν * D + (2 * θ * ((1 - θ) / ν) ^ ((1 - θ) / θ)) * M ^ (1 / θ) * Ω := by
    intro θ ν M Ω D hθ0 hθ1 hν hM hΩ hD
    have h1θ : 0 < 1 - θ := by linarith only [hθ1]
    set A : ℝ := 2 * ((1 - θ) / ν) ^ ((1 - θ) / θ) * M ^ (1 / θ) * Ω
    set B : ℝ := (2 * ν / (1 - θ)) * D
    have hA : 0 ≤ A := by positivity
    have hB : 0 ≤ B := by positivity
    have hgm := Real.geom_mean_le_arith_mean2_weighted (le_of_lt hθ0) (le_of_lt h1θ) hA hB
      (by ring)
    have hrhs : θ * A + (1 - θ) * B =
        2 * ν * D + (2 * θ * ((1 - θ) / ν) ^ ((1 - θ) / θ)) * M ^ (1 / θ) * Ω := by
      dsimp only [A, B]
      have hne : 1 - θ ≠ 0 := ne_of_gt h1θ
      field_simp [hne]
      ring
    have hlhs : A ^ θ * B ^ (1 - θ) = 2 * M * Ω ^ θ * D ^ (1 - θ) := by
      dsimp only [A, B]
      have hdiv_rw : 2 * ν / (1 - θ) = 2 * (ν / (1 - θ)) := by ring
      rw [hdiv_rw,
        Real.mul_rpow (by positivity) hΩ,
        Real.mul_rpow (by positivity) (by positivity),
        Real.mul_rpow (by norm_num) (by positivity),
        Real.mul_rpow (by positivity) hD,
        Real.mul_rpow (by norm_num) (by positivity),
        ← Real.rpow_mul (by positivity),
        ← Real.rpow_mul hM]
      have hθne : θ ≠ 0 := ne_of_gt hθ0
      have h1 : (1 - θ) / θ * θ = 1 - θ := div_mul_cancel₀ (1 - θ) hθne
      have h2 : 1 / θ * θ = 1 := one_div_mul_cancel hθne
      rw [h1, h2, Real.rpow_one]
      have h2pow : (2 : ℝ) ^ θ * (2 : ℝ) ^ (1 - θ) = 2 := by
        rw [← Real.rpow_add (by norm_num : (0 : ℝ) < 2)]
        norm_num
      have hfac : ((1 - θ) / ν) ^ (1 - θ) * (ν / (1 - θ)) ^ (1 - θ) = 1 := by
        rw [← Real.mul_rpow (by positivity) (by positivity)]
        have hinv : (1 - θ) / ν * (ν / (1 - θ)) = 1 := by
          field_simp [ne_of_gt hν, ne_of_gt h1θ]
        rw [hinv, Real.one_rpow]
      have hre :
          (2 : ℝ) ^ θ * ((1 - θ) / ν) ^ (1 - θ) * M * Ω ^ θ *
            ((2 : ℝ) ^ (1 - θ) * (ν / (1 - θ)) ^ (1 - θ) * D ^ (1 - θ)) =
          ((2 : ℝ) ^ θ * (2 : ℝ) ^ (1 - θ)) *
            (((1 - θ) / ν) ^ (1 - θ) * (ν / (1 - θ)) ^ (1 - θ)) *
            M * Ω ^ θ * D ^ (1 - θ) := by
        ring
      calc (2 : ℝ) ^ θ * ((1 - θ) / ν) ^ (1 - θ) * M * Ω ^ θ *
            ((2 : ℝ) ^ (1 - θ) * (ν / (1 - θ)) ^ (1 - θ) * D ^ (1 - θ))
          = ((2 : ℝ) ^ θ * (2 : ℝ) ^ (1 - θ)) *
              (((1 - θ) / ν) ^ (1 - θ) * (ν / (1 - θ)) ^ (1 - θ)) *
              M * Ω ^ θ * D ^ (1 - θ) := hre
        _ = 2 * M * Ω ^ θ * D ^ (1 - θ) := by rw [h2pow, hfac]; ring
    linarith only [hgm, hlhs, hrhs]
  refine ⟨?_, ?_, ⟨?_, ?_⟩, ⟨hyoung_gen, ?_, ?_, ?_, ?_⟩⟩
  · -- Part (a): universal 3x3 determinant identity (no traceless assumption)
    intro A
    simp only [Matrix.det_fin_three, symPart, vortVec, quadForm, Matrix.add_apply,
      Matrix.smul_apply, Matrix.transpose_apply, smul_eq_mul, Fin.sum_univ_three,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
      Matrix.tail_cons, Fin.isValue]
    ring
  · -- Part (b): exact traceless eigenvalue identities
    intro l₁ l₂ l₃ h12 h23 hsum
    dsimp only
    have hl3 : l₃ = -(l₁ + l₂) := by linarith only [hsum]
    have hid : -4 * (l₁ * l₂ * l₃) = 2 * l₂ * (l₁ ^ 2 + l₂ ^ 2 + l₃ ^ 2) - 4 * l₂ ^ 3 := by
      rw [hl3]; ring
    have h6 : 6 * l₂ ^ 2 ≤ l₁ ^ 2 + l₂ ^ 2 + l₃ ^ 2 := by
      have hdiff : (l₁ ^ 2 + l₂ ^ 2 + l₃ ^ 2) - 6 * l₂ ^ 2 = 2 * (l₁ - l₂) * (l₂ - l₃) := by
        rw [hl3]; ring
      nlinarith only [hdiff, h12, h23]
    have hmax1 : -4 * (l₁ * l₂ * l₃) ≤
        2 * max l₂ 0 * (l₁ ^ 2 + l₂ ^ 2 + l₃ ^ 2) - 4 * (max l₂ 0) ^ 3 := by
      rcases le_total 0 l₂ with hpos | hneg
      · rw [max_eq_left hpos]; linarith only [hid]
      · rw [max_eq_right hneg]
        have hfac : -4 * (l₁ * l₂ * l₃) = 2 * l₂ * ((l₁ ^ 2 + l₂ ^ 2 + l₃ ^ 2) - 2 * l₂ ^ 2) := by
          linarith only [hid]
        have hnn : 0 ≤ (l₁ ^ 2 + l₂ ^ 2 + l₃ ^ 2) - 2 * l₂ ^ 2 := by
          nlinarith only [h6, sq_nonneg l₂]
        nlinarith only [hfac, hneg, hnn]
    have hmax2 : -4 * (l₁ * l₂ * l₃) ≤ 2 * max l₂ 0 * (l₁ ^ 2 + l₂ ^ 2 + l₃ ^ 2) := by
      have h3 : 0 ≤ (max l₂ 0) ^ 3 := pow_nonneg (le_max_right l₂ 0) 3
      linarith only [hmax1, h3]
    have h8 : 0 ≤ l₂ → 8 * l₂ ^ 3 ≤ -4 * (l₁ * l₂ * l₃) := by
      intro hpos
      have hdiff : -4 * (l₁ * l₂ * l₃) - 8 * l₂ ^ 3 =
          2 * l₂ * ((l₁ ^ 2 + l₂ ^ 2 + l₃ ^ 2) - 6 * l₂ ^ 2) := by
        linarith only [hid]
      nlinarith only [hdiff, hpos, h6]
    exact ⟨hid, h6, hmax1, hmax2, h8⟩
  · -- Part (b'): sharpness formula
    intro ε hε
    dsimp only
    refine ⟨fun _ => ⟨by linarith only [hε], by ring⟩, ?_⟩
    have hden1 : ε * (1 ^ 2 + ε ^ 2 + (-(1 + ε)) ^ 2) ≠ 0 := by positivity
    have hden2 : 2 + 2 * ε + 2 * ε ^ 2 ≠ 0 := by positivity
    field_simp [hden1, hden2]
    ring
  · -- Part (b''): sharpness limit c_* = 2
    intro δ hδ
    refine ⟨min (1 / 2) (δ / 4), lt_min (by norm_num) (by linarith only [hδ]),
      le_trans (min_le_left _ _) (by norm_num), ?_⟩
    set ε : ℝ := min (1 / 2) (δ / 4)
    have hε : 0 < ε := lt_min (by norm_num) (by linarith only [hδ])
    have hε1 : ε ≤ 1 / 2 := min_le_left _ _
    have hε2 : ε ≤ δ / 4 := min_le_right _ _
    have hid : -4 * (1 * ε * (-(1 + ε))) / (ε * (1 ^ 2 + ε ^ 2 + (-(1 + ε)) ^ 2)) =
        2 - 4 * ε ^ 2 / (2 + 2 * ε + 2 * ε ^ 2) := by
      have hd1 : ε * (1 ^ 2 + ε ^ 2 + (-(1 + ε)) ^ 2) ≠ 0 := by positivity
      have hd2 : 2 + 2 * ε + 2 * ε ^ 2 ≠ 0 := by positivity
      field_simp [hd1, hd2]; ring
    rw [hid]
    have hlt : 4 * ε ^ 2 / (2 + 2 * ε + 2 * ε ^ 2) < δ := by
      rw [div_lt_iff₀ (by positivity)]
      nlinarith only [hε, hε1, hε2, hδ]
    linarith only [hlt]
  · -- Part (c2): concrete θ = 1/2
    intro ν M Ω D hν hM hΩ hD
    have hsq : 0 ≤ (Real.sqrt (2 * ν * D) - M * Real.sqrt Ω / Real.sqrt (2 * ν)) ^ 2 :=
      sq_nonneg _
    have h2ν : 0 < 2 * ν := by linarith only [hν]
    have hs1 : Real.sqrt (2 * ν * D) ^ 2 = 2 * ν * D := Real.sq_sqrt (by positivity)
    have hs2 : Real.sqrt (2 * ν) ^ 2 = 2 * ν := Real.sq_sqrt (le_of_lt h2ν)
    have hs3 : Real.sqrt Ω ^ 2 = Ω := Real.sq_sqrt hΩ
    have hs4 : Real.sqrt (2 * ν * D) = Real.sqrt (2 * ν) * Real.sqrt D :=
      Real.sqrt_mul (le_of_lt h2ν) D
    have hne : Real.sqrt (2 * ν) ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr h2ν)
    have hexp : (Real.sqrt (2 * ν * D) - M * Real.sqrt Ω / Real.sqrt (2 * ν)) ^ 2 =
        2 * ν * D + M ^ 2 / (2 * ν) * Ω - 2 * M * Real.sqrt Ω * Real.sqrt D := by
      calc (Real.sqrt (2 * ν * D) - M * Real.sqrt Ω / Real.sqrt (2 * ν)) ^ 2
          = Real.sqrt (2 * ν * D) ^ 2 +
              M ^ 2 * Real.sqrt Ω ^ 2 / Real.sqrt (2 * ν) ^ 2 -
              2 * Real.sqrt (2 * ν * D) * (M * Real.sqrt Ω / Real.sqrt (2 * ν)) := by ring
        _ = 2 * ν * D + M ^ 2 * Ω / (2 * ν) -
              2 * (Real.sqrt (2 * ν) * Real.sqrt D) * (M * Real.sqrt Ω / Real.sqrt (2 * ν)) := by
            rw [hs1, hs2, hs3, hs4]
        _ = 2 * ν * D + M ^ 2 / (2 * ν) * Ω - 2 * M * Real.sqrt Ω * Real.sqrt D := by
            field_simp [hne]
    linarith only [hsq, hexp]
  · -- Part (c3): concrete θ = 1/4
    intro ν M Ω D hν hM hΩ hD
    have h := hyoung_gen (1 / 4 : ℝ) ν M Ω D (by norm_num) (by norm_num) hν hM hΩ hD
    have h1 : (1 - (1 / 4 : ℝ)) = 3 / 4 := by norm_num
    have h2 : (3 / 4 : ℝ) / (1 / 4 : ℝ) = (3 : ℕ) := by norm_num
    have h3 : (1 : ℝ) / (1 / 4 : ℝ) = (4 : ℕ) := by norm_num
    rw [h1, h2, h3, Real.rpow_natCast, Real.rpow_natCast] at h
    convert h using 1
    field_simp [ne_of_gt hν]
    ring
  · -- Part (c4): smallness M ≤ ν ⇒ Ω' ≤ 0
    intro ν M Ω' D hMν hD hineq
    nlinarith only [hMν, hD, hineq]
  · -- Part (c5): exponential Grönwall closure via Theorem 42
    intro θ ν T Ω Ω' D M hθ0 hθ1 hν hT hΩcont hMcont hMnn hΩderiv hineq
    set C_Y : ℝ := 2 * θ * ((1 - θ) / ν) ^ ((1 - θ) / θ)
    set g : ℝ → ℝ := fun t => C_Y * (M t) ^ (1 / θ)
    have hgcont : ContinuousOn g (Set.Icc 0 T) := by
      have hpow : ContinuousOn (fun t => (M t) ^ (1 / θ)) (Set.Icc 0 T) :=
        hMcont.rpow_const fun t _ => Or.inr (by positivity)
      exact continuousOn_const.mul hpow
    have hgron : ∀ t ∈ Set.Ioo 0 T, Ω' t ≤ g t * Ω t := by
      intro t ht
      obtain ⟨hΩt, hDt, hdt⟩ := hineq t ht
      have hMt : 0 ≤ M t := hMnn t ⟨le_of_lt ht.1, le_of_lt ht.2⟩
      have hy := hyoung_gen θ ν (M t) (Ω t) (D t) hθ0 hθ1 hν hMt hΩt hDt
      dsimp only [g, C_Y]
      linarith only [hdt, hy]
    exact (scale_critical_fourier_cone_regularity_ode_and_scaling_invariance).2.1
      Ω Ω' g T hT hΩcont hgcont hΩderiv hgron

-- ============================================================================
-- Section 8: Theorem 61 — Exact Piola–Pressure-Hessian Algebraic Identity
-- ============================================================================

/-- **Theorem 61 (Exact Piola–Pressure-Hessian Algebraic Identity & Integrated Corollary):**
For every traceless `A : Mat3` (`A.trace = 0`) and symmetric `P : Mat3` (`Pᵀ = P`) satisfying
`P.trace = 2 * invQ A`, setting `S := symPart A`, `ω := vortVec A`,
`P₀ := P - (P.trace / 3) • I`, and `S2₀ := S * S - (hsNormSq S / 3) • I`:
1. Classical adjugate & Cayley–Hamilton: `A * adjMat3 A = A.det • I` and
   `adjMat3 A = A * A + invQ A • I`.
2. Cofactor symmetry decomposition:
   `symPart (adjMat3 A) = S * S + (1/4) • outerProd ω ω - ((1/2) * hsNormSq S) • I`.
3. Exact quartic ring identities:
   - `4 * (adjMat3 A * P).trace = 4 * (S2₀ * P₀).trace + quadForm ω P₀ + (8/3) * (invQ A)²`,
   - `4 * (adjMat3 A * P).trace = 4 * (S * S * P).trace + quadForm ω P - 4 * hsNormSq S * invQ A`.
4. Exact squared-deviatoric identity: `hsNormSq S2₀ = (1/6) * (hsNormSq S)²`.
5. Measure-integrated Piola–Pressure-Hessian corollary: on any measure space `(X, μ)`, whenever
   `∫ x, (adjMat3 (A x) * P x).trace ∂μ = 0` (Piola null-Lagrangian on `𝕋³`),
   `4 J_det + K_om = -(8/3) ∫ Q² ∂μ ≤ 0`. -/
theorem piola_pressure_hessian_algebraic_identity :
    (∀ A P : Mat3, A.trace = 0 → Pᵀ = P → P.trace = 2 * invQ A →
      let S := symPart A
      let ω := vortVec A
      let P₀ := P - (P.trace / 3) • (1 : Mat3)
      let S2₀ := S * S - ((hsNormSq S / 3) • (1 : Mat3))
      A * adjMat3 A = A.det • (1 : Mat3) ∧
      adjMat3 A = A * A + invQ A • (1 : Mat3) ∧
      symPart (adjMat3 A) =
        S * S + (1 / 4 : ℝ) • outerProd ω ω - ((1 / 2 : ℝ) * hsNormSq S) • (1 : Mat3) ∧
      4 * (adjMat3 A * P).trace =
        4 * (S2₀ * P₀).trace + quadForm ω P₀ + (8 / 3 : ℝ) * (invQ A) ^ 2 ∧
      4 * (adjMat3 A * P).trace =
        4 * (S * S * P).trace + quadForm ω P - 4 * hsNormSq S * invQ A ∧
      hsNormSq S2₀ = (1 / 6 : ℝ) * (hsNormSq S) ^ 2) ∧
    (∀ {X : Type*} [MeasurableSpace X] (μ : Measure X) (A P : X → Mat3),
      (∀ x, (A x).trace = 0 ∧ (P x)ᵀ = P x ∧ (P x).trace = 2 * invQ (A x)) →
      let S := fun x => symPart (A x)
      let ω := fun x => vortVec (A x)
      let P₀ := fun x => P x - ((P x).trace / 3) • (1 : Mat3)
      let S2₀ := fun x => S x * S x - ((hsNormSq (S x) / 3) • (1 : Mat3))
      Integrable (fun x => (S2₀ x * P₀ x).trace) μ →
      Integrable (fun x => quadForm (ω x) (P₀ x)) μ →
      Integrable (fun x => (invQ (A x)) ^ 2) μ →
      (∫ x, (adjMat3 (A x) * P x).trace ∂μ) = 0 →
      4 * (∫ x, (S2₀ x * P₀ x).trace ∂μ) + (∫ x, quadForm (ω x) (P₀ x) ∂μ) =
        -(8 / 3 : ℝ) * (∫ x, (invQ (A x)) ^ 2 ∂μ) ∧
      4 * (∫ x, (S2₀ x * P₀ x).trace ∂μ) + (∫ x, quadForm (ω x) (P₀ x) ∂μ) ≤ 0) := by
  have hpoint : ∀ A P : Mat3, A.trace = 0 → Pᵀ = P → P.trace = 2 * invQ A →
      let S := symPart A
      let ω := vortVec A
      let P₀ := P - (P.trace / 3) • (1 : Mat3)
      let S2₀ := S * S - ((hsNormSq S / 3) • (1 : Mat3))
      A * adjMat3 A = A.det • (1 : Mat3) ∧
      adjMat3 A = A * A + invQ A • (1 : Mat3) ∧
      symPart (adjMat3 A) =
        S * S + (1 / 4 : ℝ) • outerProd ω ω - ((1 / 2 : ℝ) * hsNormSq S) • (1 : Mat3) ∧
      4 * (adjMat3 A * P).trace =
        4 * (S2₀ * P₀).trace + quadForm ω P₀ + (8 / 3 : ℝ) * (invQ A) ^ 2 ∧
      4 * (adjMat3 A * P).trace =
        4 * (S * S * P).trace + quadForm ω P - 4 * hsNormSq S * invQ A ∧
      hsNormSq S2₀ = (1 / 6 : ℝ) * (hsNormSq S) ^ 2 := by
    intro A P hAtr hPsym hPtr
    dsimp only
    have htr : A 0 0 + A 1 1 + A 2 2 = 0 := by rwa [m3_sum_expand] at hAtr
    have hA22 : A 2 2 = -(A 0 0 + A 1 1) := by linarith only [htr]
    obtain ⟨hP10, hP20, hP21⟩ := mat3_sym_entries hPsym
    have hP22 : P 2 2 = 2 * invQ A - P 0 0 - P 1 1 := by
      rw [m3_sum_expand] at hPtr
      linarith only [hPtr]
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · apply mat3_ext' <;>
        simp only [adjMat3, Matrix.mul_apply, Matrix.smul_apply, Matrix.det_fin_three,
          Matrix.of_apply, Matrix.one_apply, smul_eq_mul, Fin.sum_univ_three,
          Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
          Matrix.tail_cons, Fin.isValue] <;> norm_num <;> ring
    · apply mat3_ext' <;>
        (simp only [adjMat3, invQ, Matrix.add_apply, Matrix.mul_apply, Matrix.smul_apply,
          Matrix.trace, Matrix.diag, Matrix.of_apply, Matrix.one_apply, smul_eq_mul,
          Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.head_cons, Matrix.tail_cons, Fin.isValue]
         rw [hA22]; norm_num; ring)
    · apply mat3_ext' <;>
        (rw [hsNormSq_expand]
         simp only [adjMat3, symPart, vortVec, outerProd, Matrix.add_apply, Matrix.sub_apply,
           Matrix.mul_apply, Matrix.smul_apply, Matrix.transpose_apply, Matrix.of_apply,
           Matrix.one_apply, smul_eq_mul, Fin.sum_univ_three, Matrix.cons_val_zero,
           Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons,
           Fin.isValue]
         rw [hA22]; norm_num; ring)
    · rw [hPtr]
      simp only [adjMat3, symPart, vortVec, quadForm, hsNormSq_expand, invQ,
        Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.sub_apply, Matrix.add_apply,
        Matrix.smul_apply, Matrix.transpose_apply, Matrix.of_apply, Matrix.one_apply,
        smul_eq_mul, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, Fin.isValue]
      rw [hP10, hP20, hP21, hP22]
      simp only [invQ, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three, Fin.isValue]
      rw [hA22]
      norm_num; ring
    · simp only [adjMat3, symPart, vortVec, quadForm, hsNormSq_expand, invQ,
        Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.add_apply, Matrix.smul_apply,
        Matrix.transpose_apply, Matrix.of_apply, smul_eq_mul, Fin.sum_univ_three,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
        Matrix.tail_cons, Fin.isValue]
      rw [hP10, hP20, hP21, hP22]
      simp only [invQ, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three, Fin.isValue]
      rw [hA22]
      ring
    · simp only [hsNormSq_expand, symPart, Matrix.sub_apply, Matrix.mul_apply, Matrix.add_apply,
        Matrix.smul_apply, Matrix.transpose_apply, Matrix.one_apply, smul_eq_mul,
        Fin.sum_univ_three, Fin.isValue]
      rw [hA22]
      norm_num; ring
  refine ⟨hpoint, ?_⟩
  intro X _ μ A P hAP
  dsimp only
  intro hIntJ hIntK hIntQ2 hPiola0
  have hpw : ∀ x, 4 * (adjMat3 (A x) * P x).trace =
      4 * ((symPart (A x) * symPart (A x) - (hsNormSq (symPart (A x)) / 3) • (1 : Mat3)) *
        (P x - ((P x).trace / 3) • (1 : Mat3))).trace +
      quadForm (vortVec (A x)) (P x - ((P x).trace / 3) • (1 : Mat3)) +
      (8 / 3 : ℝ) * (invQ (A x)) ^ 2 := fun x =>
    (hpoint (A x) (P x) (hAP x).1 (hAP x).2.1 (hAP x).2.2).2.2.2.1
  have hLHS : (∫ x, 4 * (adjMat3 (A x) * P x).trace ∂μ) = 0 := by
    rw [integral_const_mul, hPiola0, mul_zero]
  have hRHS : (∫ x, 4 * (adjMat3 (A x) * P x).trace ∂μ) =
      4 * (∫ x, ((symPart (A x) * symPart (A x) - (hsNormSq (symPart (A x)) / 3) • (1 : Mat3)) *
        (P x - ((P x).trace / 3) • (1 : Mat3))).trace ∂μ) +
      (∫ x, quadForm (vortVec (A x)) (P x - ((P x).trace / 3) • (1 : Mat3)) ∂μ) +
      (8 / 3 : ℝ) * (∫ x, (invQ (A x)) ^ 2 ∂μ) := by
    simp_rw [hpw]
    have h12 : Integrable (fun x =>
        4 * ((symPart (A x) * symPart (A x) - (hsNormSq (symPart (A x)) / 3) • (1 : Mat3)) *
          (P x - ((P x).trace / 3) • (1 : Mat3))).trace +
        quadForm (vortVec (A x)) (P x - ((P x).trace / 3) • (1 : Mat3))) μ :=
      (hIntJ.const_mul 4).add hIntK
    rw [integral_add h12 (hIntQ2.const_mul (8 / 3 : ℝ)),
      integral_add (hIntJ.const_mul 4) hIntK,
      integral_const_mul, integral_const_mul]
  have heq : 4 * (∫ x, ((symPart (A x) * symPart (A x) - (hsNormSq (symPart (A x)) / 3) • (1 : Mat3)) *
        (P x - ((P x).trace / 3) • (1 : Mat3))).trace ∂μ) +
      (∫ x, quadForm (vortVec (A x)) (P x - ((P x).trace / 3) • (1 : Mat3)) ∂μ) =
      -(8 / 3 : ℝ) * (∫ x, (invQ (A x)) ^ 2 ∂μ) := by
    linarith only [hLHS, hRHS]
  refine ⟨heq, ?_⟩
  rw [heq]
  have hQ2nn : 0 ≤ ∫ x, (invQ (A x)) ^ 2 ∂μ :=
    integral_nonneg fun x => sq_nonneg _
  linarith only [hQ2nn]

-- ============================================================================
-- Section 9: Theorem 62 — Exact Closed-Form Indefiniteness Witnesses on 𝕋³
-- ============================================================================

-- ---- Witness (i): Divergence-Free Resonant Triad u_tri ----

/-- Exact 3-mode resonant triad velocity field `u_tri(x,y,z)` (`div u_tri = 0`). -/
def uTri (x y z : ℝ) : Vec3 :=
  ![Real.sin y + Real.cos z + Real.cos (y + z),
    Real.sin z + Real.cos x + Real.cos (z + x),
    Real.sin x + Real.cos y + Real.cos (x + y)]

/-- Exact Jacobian `A_tri(x,y,z)_{ij} = ∂_j (uTri)_i`. -/
def ATri (x y z : ℝ) : Mat3 :=
  Matrix.of
    ![![0, Real.cos y - Real.sin (y + z), -Real.sin z - Real.sin (y + z)],
      ![-Real.sin x - Real.sin (z + x), 0, Real.cos z - Real.sin (z + x)],
      ![Real.cos x - Real.sin (x + y), -Real.sin y - Real.sin (x + y), 0]]

private def uTri0L : IntTrig := [⟨0, 1, 0, 0, 1⟩, ⟨0, 0, 1, 1, 0⟩, ⟨0, 1, 1, 1, 0⟩]
private def uTri1L : IntTrig := [⟨0, 0, 1, 0, 1⟩, ⟨1, 0, 0, 1, 0⟩, ⟨1, 0, 1, 1, 0⟩]
private def uTri2L : IntTrig := [⟨1, 0, 0, 0, 1⟩, ⟨0, 1, 0, 1, 0⟩, ⟨1, 1, 0, 1, 0⟩]

private def pTri6L : IntTrig :=
  [⟨2, 1, 1, -1, 0⟩, ⟨1, 2, 1, -1, 0⟩, ⟨1, 1, 2, -1, 0⟩,
   ⟨1, 1, 1, -6, -6⟩,
   ⟨1, 1, 0, 0, -3⟩, ⟨1, 0, 1, 0, -3⟩, ⟨0, 1, 1, 0, -3⟩,
   ⟨1, 1, -1, 2, -2⟩, ⟨1, -1, 1, 2, -2⟩, ⟨1, -1, -1, 2, 2⟩,
   ⟨1, 0, -1, 3, 3⟩, ⟨1, -1, 0, 3, -3⟩, ⟨0, 1, -1, 3, -3⟩]

/-- Exact closed-form pressure `p_tri(x,y,z)` satisfying `Δ p_tri = 2 Q(u_tri)`. -/
def pTri (x y z : ℝ) : ℝ := (1 / 6 : ℝ) * evalIntTrig pTri6L x y z

private def pTriGradL (j : Fin 3) : IntTrig :=
  match j with
  | 0 => intTrigDiffX pTri6L
  | 1 => intTrigDiffY pTri6L
  | 2 => intTrigDiffZ pTri6L

private def pTriHessL (i j : Fin 3) : IntTrig :=
  match i with
  | 0 => intTrigDiffX (pTriGradL j)
  | 1 => intTrigDiffY (pTriGradL j)
  | 2 => intTrigDiffZ (pTriGradL j)

/-- Exact pressure gradient `∇p_tri`. -/
def gradPTri (x y z : ℝ) : Vec3 :=
  fun j => (1 / 6 : ℝ) * evalIntTrig (pTriGradL j) x y z

/-- Exact pressure Hessian `Π_tri = ∇² p_tri`. -/
def PTri (x y z : ℝ) : Mat3 :=
  Matrix.of fun i j => (1 / 6 : ℝ) * evalIntTrig (pTriHessL i j) x y z

-- ---- Witness (ii): 3-Mode 2.5D Flow u_25d ----

/-- Exact 3-mode 2.5D velocity field `u_25d(ε)(x,y,z)` (`div = 0`). -/
def u25d (ε x y _z : ℝ) : Vec3 :=
  ![Real.sin x * Real.cos y, -Real.cos x * Real.sin y, ε * Real.cos x * Real.cos y]

/-- Exact Jacobian `A_25d(ε)(x,y,z)`. -/
def A25d (ε x y _z : ℝ) : Mat3 :=
  Matrix.of
    ![![Real.cos x * Real.cos y, -Real.sin x * Real.sin y, 0],
      ![Real.sin x * Real.sin y, -Real.cos x * Real.cos y, 0],
      ![-ε * Real.sin x * Real.cos y, -ε * Real.cos x * Real.sin y, 0]]

/-- Exact pressure `p_25d(x,y,z) = (1/4)(cos(2x) + cos(2y))` obeying `Δ p_25d = 2 Q(u_25d)`. -/
def p25d (x y _z : ℝ) : ℝ := (1 / 4 : ℝ) * (Real.cos (2 * x) + Real.cos (2 * y))

/-- Exact pressure gradient `∇p_25d`. -/
def gradP25d (x y _z : ℝ) : Vec3 :=
  ![-(1 / 2 : ℝ) * Real.sin (2 * x), -(1 / 2 : ℝ) * Real.sin (2 * y), 0]

/-- Exact pressure Hessian `Π_25d = diag(-cos(2x), -cos(2y), 0)`. -/
def P25d (x y _z : ℝ) : Mat3 :=
  Matrix.of ![![-Real.cos (2 * x), 0, 0], ![0, -Real.cos (2 * y), 0], ![0, 0, 0]]

-- ---- Witness (iii): 3-Term Q₀ = 0 Perturbation u_eps ----

/-- Exact 3-term divergence-free flow `u_ε(x,y,z)` with `Q₀ ≡ 0`. -/
def uEps (ε _x y z : ℝ) : Vec3 :=
  ![Real.cos z,
    ε * Real.sin y * Real.sin (2 * z),
    Real.cos y + (1 / 2 : ℝ) * ε * Real.cos y * Real.cos (2 * z)]

/-- Exact Jacobian `A_ε(x,y,z)`. -/
def AEps (ε _x y z : ℝ) : Mat3 :=
  Matrix.of
    ![![0, 0, -Real.sin z],
      ![0, ε * Real.cos y * Real.sin (2 * z), 2 * ε * Real.sin y * Real.cos (2 * z)],
      ![0, -Real.sin y - (1 / 2 : ℝ) * ε * Real.sin y * Real.cos (2 * z),
        -ε * Real.cos y * Real.sin (2 * z)]]

/-- Exact 4-term pressure `p_ε(x,y,z)` obeying `Δ p_ε = 2 Q(u_ε)`. -/
def pEps (ε _x y z : ℝ) : ℝ :=
  -(1 / 2 : ℝ) * ε * Real.cos (2 * z) +
  (1 / 4 : ℝ) * ε * Real.cos (2 * y) * Real.cos (2 * z) -
  (1 / 16 : ℝ) * ε ^ 2 * Real.cos (4 * z) +
  (1 / 4 : ℝ) * ε ^ 2 * Real.cos (2 * y)

/-- Exact pressure gradient `∇p_ε`. -/
def gradPEps (ε _x y z : ℝ) : Vec3 :=
  ![0,
    -(1 / 2 : ℝ) * ε * Real.sin (2 * y) * Real.cos (2 * z) - (1 / 2 : ℝ) * ε ^ 2 * Real.sin (2 * y),
    ε * Real.sin (2 * z) - (1 / 2 : ℝ) * ε * Real.cos (2 * y) * Real.sin (2 * z) +
      (1 / 4 : ℝ) * ε ^ 2 * Real.sin (4 * z)]

/-- Exact pressure Hessian `Π_ε = ∇² p_ε`. -/
def PEps (ε _x y z : ℝ) : Mat3 :=
  Matrix.of
    ![![0, 0, 0],
      ![0,
        -ε * Real.cos (2 * y) * Real.cos (2 * z) - ε ^ 2 * Real.cos (2 * y),
        ε * Real.sin (2 * y) * Real.sin (2 * z)],
      ![0,
        ε * Real.sin (2 * y) * Real.sin (2 * z),
        2 * ε * Real.cos (2 * z) - ε * Real.cos (2 * y) * Real.cos (2 * z) +
          ε ^ 2 * Real.cos (4 * z)]]

private lemma fin3_cases : ∀ k : Fin 3, k = 0 ∨ k = 1 ∨ k = 2 := by decide

-- Private IntTrig representations & kernel-verified equalities for Witness (i)
private def ATriL : Fin 3 → Fin 3 → IntTrig
  | 0, 0 => intTrigDiffX uTri0L
  | 0, 1 => intTrigDiffY uTri0L
  | 0, 2 => intTrigDiffZ uTri0L
  | 1, 0 => intTrigDiffX uTri1L
  | 1, 1 => intTrigDiffY uTri1L
  | 1, 2 => intTrigDiffZ uTri1L
  | 2, 0 => intTrigDiffX uTri2L
  | 2, 1 => intTrigDiffY uTri2L
  | 2, 2 => intTrigDiffZ uTri2L

private def triM01L : IntTrig := intTrigNorm (intTrigMul2 (ATriL 0 1) (ATriL 1 0))
private def triM12L : IntTrig := intTrigNorm (intTrigMul2 (ATriL 1 2) (ATriL 2 1))
private def triM20L : IntTrig := intTrigNorm (intTrigMul2 (ATriL 2 0) (ATriL 0 2))
private def triLap6L : IntTrig :=
  intTrigNorm (intTrigNorm (intTrigDiffX (intTrigDiffX pTri6L)) ++
    intTrigNorm (intTrigDiffY (intTrigDiffY pTri6L)) ++
    intTrigNorm (intTrigDiffZ (intTrigDiffZ pTri6L)))

private def triLapCheckL : IntTrig :=
  intTrigNorm (triLap6L ++ intTrigScale 6 (intTrigNorm (triM01L ++ triM12L ++ triM20L)))

private theorem triLapCheckL_nil : triLapCheckL = [] := by rfl

private def triS01_2L : IntTrig := intTrigNorm (ATriL 0 1 ++ ATriL 1 0)
private def triS12_2L : IntTrig := intTrigNorm (ATriL 1 2 ++ ATriL 2 1)
private def triS20_2L : IntTrig := intTrigNorm (ATriL 2 0 ++ ATriL 0 2)

private def triSq01L : IntTrig := intTrigNorm (intTrigMul2 triS01_2L triS01_2L)
private def triSq12L : IntTrig := intTrigNorm (intTrigMul2 triS12_2L triS12_2L)
private def triSq20L : IntTrig := intTrigNorm (intTrigMul2 triS20_2L triS20_2L)
private def triSnorm2_4L : IntTrig := triSq01L ++ triSq12L ++ triSq20L

private def triP01_6L : IntTrig := intTrigNorm (pTriHessL 0 1)
private def triP12_6L : IntTrig := intTrigNorm (pTriHessL 1 2)
private def triP20_6L : IntTrig := intTrigNorm (pTriHessL 2 0)

private def triSP01L : IntTrig := intTrigMul2 triS01_2L triP01_6L
private def triSP12L : IntTrig := intTrigMul2 triS12_2L triP12_6L
private def triSP20L : IntTrig := intTrigMul2 triS20_2L triP20_6L

private lemma intTrigInnerRow_append (m : IntTrigMode) (L₂ L₃ : IntTrig) :
    intTrigInnerRow m (L₂ ++ L₃) = intTrigInnerRow m L₂ + intTrigInnerRow m L₃ := by
  induction L₂ with
  | nil => simp only [List.nil_append, intTrigInnerRow, List.foldr_nil, zero_add]
  | cons h t ih =>
    change _ + intTrigInnerRow m (t ++ L₃) = (_ + intTrigInnerRow m t) + intTrigInnerRow m L₃
    rw [ih]; ring

private lemma intTrigInner2_append_left (L₁ L₂ R : IntTrig) :
    intTrigInner2 (L₁ ++ L₂) R = intTrigInner2 L₁ R + intTrigInner2 L₂ R := by
  induction L₁ with
  | nil => simp only [List.nil_append, intTrigInner2, List.foldr_nil, zero_add]
  | cons m t ih =>
    change intTrigInnerRow m R + intTrigInner2 (t ++ L₂) R =
      (intTrigInnerRow m R + intTrigInner2 t R) + intTrigInner2 L₂ R
    rw [ih]; ring

private lemma intTrigInner2_append_right (L R₁ R₂ : IntTrig) :
    intTrigInner2 L (R₁ ++ R₂) = intTrigInner2 L R₁ + intTrigInner2 L R₂ := by
  induction L with
  | nil => rfl
  | cons m t ih =>
    change intTrigInnerRow m (R₁ ++ R₂) + intTrigInner2 t (R₁ ++ R₂) =
      (intTrigInnerRow m R₁ + intTrigInner2 t R₁) +
      (intTrigInnerRow m R₂ + intTrigInner2 t R₂)
    rw [intTrigInnerRow_append, ih]; ring

private lemma intTrigInner2_mul2_append_right (L A B₁ B₂ : IntTrig) :
    intTrigInner2 L (intTrigMul2 A (B₁ ++ B₂)) =
      intTrigInner2 L (intTrigMul2 A B₁) + intTrigInner2 L (intTrigMul2 A B₂) := by
  have h1 : ∀ (m : IntTrigMode),
      intTrigInnerRow m (intTrigMul2 A (B₁ ++ B₂)) =
        intTrigInnerRow m (intTrigMul2 A B₁) + intTrigInnerRow m (intTrigMul2 A B₂) := by
    intro m
    induction A with
    | nil => rfl
    | cons a t ih =>
      change intTrigInnerRow m (List.flatMap (fun m₂ => mulMode2 a m₂) (B₁ ++ B₂) ++ intTrigMul2 t (B₁ ++ B₂)) =
        intTrigInnerRow m (List.flatMap (fun m₂ => mulMode2 a m₂) B₁ ++ intTrigMul2 t B₁) +
        intTrigInnerRow m (List.flatMap (fun m₂ => mulMode2 a m₂) B₂ ++ intTrigMul2 t B₂)
      rw [List.flatMap_append, intTrigInnerRow_append, intTrigInnerRow_append,
        intTrigInnerRow_append, intTrigInnerRow_append, ih]
      ring
  induction L with
  | nil => rfl
  | cons m t ih =>
    change intTrigInnerRow m (intTrigMul2 A (B₁ ++ B₂)) + intTrigInner2 t (intTrigMul2 A (B₁ ++ B₂)) =
      (intTrigInnerRow m (intTrigMul2 A B₁) + intTrigInner2 t (intTrigMul2 A B₁)) +
      (intTrigInnerRow m (intTrigMul2 A B₂) + intTrigInner2 t (intTrigMul2 A B₂))
    rw [h1 m, ih]; ring

private lemma triI4_split_calc (S P : IntTrig) (c0a c0b c0c c1a c1b c1c c2a c2b c2c : ℤ)
    (h0a : intTrigInner2 triSq01L (intTrigMul2 S (P.take 3)) = c0a)
    (h0b : intTrigInner2 triSq01L (intTrigMul2 S ((P.drop 3).take 3)) = c0b)
    (h0c : intTrigInner2 triSq01L (intTrigMul2 S (P.drop 6)) = c0c)
    (h1a : intTrigInner2 triSq12L (intTrigMul2 S (P.take 3)) = c1a)
    (h1b : intTrigInner2 triSq12L (intTrigMul2 S ((P.drop 3).take 3)) = c1b)
    (h1c : intTrigInner2 triSq12L (intTrigMul2 S (P.drop 6)) = c1c)
    (h2a : intTrigInner2 triSq20L (intTrigMul2 S (P.take 3)) = c2a)
    (h2b : intTrigInner2 triSq20L (intTrigMul2 S ((P.drop 3).take 3)) = c2b)
    (h2c : intTrigInner2 triSq20L (intTrigMul2 S (P.drop 6)) = c2c) :
    intTrigInner2 triSnorm2_4L (intTrigMul2 S P) =
      c0a + c0b + c0c + c1a + c1b + c1c + c2a + c2b + c2c := by
  have hP : P = P.take 3 ++ ((P.drop 3).take 3 ++ P.drop 6) := by
    have h1 := (List.take_append_drop 3 P).symm
    have h2 := (List.take_append_drop 3 (P.drop 3)).symm
    rw [List.drop_drop] at h2
    rw [← h2, ← h1]
  conv_lhs => rw [hP]
  dsimp only [triSnorm2_4L]
  simp only [intTrigInner2_append_left, intTrigInner2_mul2_append_right,
    h0a, h0b, h0c, h1a, h1b, h1c, h2a, h2b, h2c]
  ring

private theorem triI4_inner01 : intTrigInner2 triSnorm2_4L triSP01L = -100 := by
  dsimp only [triSP01L]
  rw [triI4_split_calc triS01_2L triP01_6L 0 0 (-24) 42 (-70) (-10) 42 (-70) (-10)
    rfl rfl rfl rfl rfl rfl rfl rfl rfl]
  rfl

private theorem triI4_inner12 : intTrigInner2 triSnorm2_4L triSP12L = -100 := by
  dsimp only [triSP12L]
  rw [triI4_split_calc triS12_2L triP12_6L 26 (-54) (-10) 0 0 (-24) 26 (-54) (-10)
    rfl rfl rfl rfl rfl rfl rfl rfl rfl]
  rfl

private theorem triI4_inner20 : intTrigInner2 triSnorm2_4L triSP20L = -100 := by
  dsimp only [triSP20L]
  rw [triI4_split_calc triS20_2L triP20_6L 26 (-54) (-10) 26 (-54) (-10) 0 0 (-24)
    rfl rfl rfl rfl rfl rfl rfl rfl rfl]
  rfl

private lemma uTri_eq_evalIntTrig (x y z : ℝ) :
    uTri x y z 0 = evalIntTrig uTri0L x y z ∧
    uTri x y z 1 = evalIntTrig uTri1L x y z ∧
    uTri x y z 2 = evalIntTrig uTri2L x y z := by
  refine ⟨?_, ?_, ?_⟩ <;>
    simp only [uTri, uTri0L, uTri1L, uTri2L, evalIntTrig, evalMode, List.map_cons, List.map_nil,
      List.sum_cons, List.sum_nil, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons, Int.cast_zero, Int.cast_one, zero_mul, one_mul,
      zero_add, add_zero, Fin.isValue, add_assoc]
  rw [add_comm z x]

private lemma ATri_eq_evalIntTrig (x y z : ℝ) (i j : Fin 3) :
    ATri x y z i j = evalIntTrig (ATriL i j) x y z := by
  rcases fin3_cases i with rfl | rfl | rfl <;> rcases fin3_cases j with rfl | rfl | rfl <;>
    simp only [ATri, ATriL, uTri0L, uTri1L, uTri2L, intTrigDiffX, intTrigDiffY, intTrigDiffZ,
      diffModeX, diffModeY, diffModeZ, evalIntTrig, evalMode, List.map_cons, List.map_nil,
      List.sum_cons, List.sum_nil, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, Int.cast_zero, Int.cast_one,
      Int.cast_neg, zero_mul, one_mul, neg_mul, mul_zero, mul_one, neg_zero, zero_add, add_zero,
      sub_eq_add_neg]
  · rw [add_comm z x]
  · rw [add_comm z x]

private lemma pTriHessL_sym (i j : Fin 3) (x y z : ℝ) :
    evalIntTrig (pTriHessL i j) x y z = evalIntTrig (pTriHessL j i) x y z := by
  rcases fin3_cases i with rfl | rfl | rfl <;> rcases fin3_cases j with rfl | rfl | rfl
  · rfl
  · have h : intTrigNorm (pTriHessL 0 1 ++ intTrigScale (-1) (pTriHessL 1 0)) = [] := by rfl
    have h0 := evalIntTrig_eq_zero_of_norm_nil h x y z
    rw [evalIntTrig_append, evalIntTrig_scale] at h0
    push_cast at h0; linarith only [h0]
  · have h : intTrigNorm (pTriHessL 0 2 ++ intTrigScale (-1) (pTriHessL 2 0)) = [] := by rfl
    have h0 := evalIntTrig_eq_zero_of_norm_nil h x y z
    rw [evalIntTrig_append, evalIntTrig_scale] at h0
    push_cast at h0; linarith only [h0]
  · have h : intTrigNorm (pTriHessL 1 0 ++ intTrigScale (-1) (pTriHessL 0 1)) = [] := by rfl
    have h0 := evalIntTrig_eq_zero_of_norm_nil h x y z
    rw [evalIntTrig_append, evalIntTrig_scale] at h0
    push_cast at h0; linarith only [h0]
  · rfl
  · have h : intTrigNorm (pTriHessL 1 2 ++ intTrigScale (-1) (pTriHessL 2 1)) = [] := by rfl
    have h0 := evalIntTrig_eq_zero_of_norm_nil h x y z
    rw [evalIntTrig_append, evalIntTrig_scale] at h0
    push_cast at h0; linarith only [h0]
  · have h : intTrigNorm (pTriHessL 2 0 ++ intTrigScale (-1) (pTriHessL 0 2)) = [] := by rfl
    have h0 := evalIntTrig_eq_zero_of_norm_nil h x y z
    rw [evalIntTrig_append, evalIntTrig_scale] at h0
    push_cast at h0; linarith only [h0]
  · have h : intTrigNorm (pTriHessL 2 1 ++ intTrigScale (-1) (pTriHessL 1 2)) = [] := by rfl
    have h0 := evalIntTrig_eq_zero_of_norm_nil h x y z
    rw [evalIntTrig_append, evalIntTrig_scale] at h0
    push_cast at h0; linarith only [h0]
  · rfl

private lemma witness1_uTri_props :
    (∀ x y z : ℝ,
      (∀ i : Fin 3,
        HasDerivAt (fun x' => uTri x' y z i) (ATri x y z i 0) x ∧
        HasDerivAt (fun y' => uTri x y' z i) (ATri x y z i 1) y ∧
        HasDerivAt (fun z' => uTri x y z' i) (ATri x y z i 2) z) ∧
      (ATri x y z).trace = 0 ∧
      HasDerivAt (fun x' => pTri x' y z) (gradPTri x y z 0) x ∧
      HasDerivAt (fun y' => pTri x y' z) (gradPTri x y z 1) y ∧
      HasDerivAt (fun z' => pTri x y z') (gradPTri x y z 2) z ∧
      (∀ j : Fin 3,
        HasDerivAt (fun x' => gradPTri x' y z j) (PTri x y z 0 j) x ∧
        HasDerivAt (fun y' => gradPTri x y' z j) (PTri x y z 1 j) y ∧
        HasDerivAt (fun z' => gradPTri x y z' j) (PTri x y z 2 j) z) ∧
      (PTri x y z)ᵀ = PTri x y z ∧
      (PTri x y z).trace = 2 * invQ (ATri x y z)) ∧
    torusAvg (fun x y z =>
      hsNormSq (symPart (ATri x y z)) *
        (symPart (ATri x y z) * (PTri x y z - ((PTri x y z).trace / 3) • (1 : Mat3))).trace) =
      -(25 / 8 : ℝ) ∧
    torusAvg (fun x y z =>
      hsNormSq (symPart (-ATri x y z)) *
        (symPart (-ATri x y z) * (PTri x y z - ((PTri x y z).trace / 3) • (1 : Mat3))).trace) =
      25 / 8 := by
  have h1 : ∀ x y z : ℝ,
      (∀ i : Fin 3,
        HasDerivAt (fun x' => uTri x' y z i) (ATri x y z i 0) x ∧
        HasDerivAt (fun y' => uTri x y' z i) (ATri x y z i 1) y ∧
        HasDerivAt (fun z' => uTri x y z' i) (ATri x y z i 2) z) ∧
      (ATri x y z).trace = 0 ∧
      HasDerivAt (fun x' => pTri x' y z) (gradPTri x y z 0) x ∧
      HasDerivAt (fun y' => pTri x y' z) (gradPTri x y z 1) y ∧
      HasDerivAt (fun z' => pTri x y z') (gradPTri x y z 2) z ∧
      (∀ j : Fin 3,
        HasDerivAt (fun x' => gradPTri x' y z j) (PTri x y z 0 j) x ∧
        HasDerivAt (fun y' => gradPTri x y' z j) (PTri x y z 1 j) y ∧
        HasDerivAt (fun z' => gradPTri x y z' j) (PTri x y z 2 j) z) ∧
      (PTri x y z)ᵀ = PTri x y z ∧
      (PTri x y z).trace = 2 * invQ (ATri x y z) := by
    intro x y z
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro i
      rcases fin3_cases i with rfl | rfl | rfl
      · refine ⟨?_, ?_, ?_⟩
        · have hx : (fun x' => uTri x' y z 0) = fun x' => evalIntTrig uTri0L x' y z :=
            funext fun x' => (uTri_eq_evalIntTrig x' y z).1
          rw [hx, ATri_eq_evalIntTrig]; exact hasDerivAt_evalIntTrig_x uTri0L x y z
        · have hy : (fun y' => uTri x y' z 0) = fun y' => evalIntTrig uTri0L x y' z :=
            funext fun y' => (uTri_eq_evalIntTrig x y' z).1
          rw [hy, ATri_eq_evalIntTrig]; exact hasDerivAt_evalIntTrig_y uTri0L x y z
        · have hz : (fun z' => uTri x y z' 0) = fun z' => evalIntTrig uTri0L x y z' :=
            funext fun z' => (uTri_eq_evalIntTrig x y z').1
          rw [hz, ATri_eq_evalIntTrig]; exact hasDerivAt_evalIntTrig_z uTri0L x y z
      · refine ⟨?_, ?_, ?_⟩
        · have hx : (fun x' => uTri x' y z 1) = fun x' => evalIntTrig uTri1L x' y z :=
            funext fun x' => (uTri_eq_evalIntTrig x' y z).2.1
          rw [hx, ATri_eq_evalIntTrig]; exact hasDerivAt_evalIntTrig_x uTri1L x y z
        · have hy : (fun y' => uTri x y' z 1) = fun y' => evalIntTrig uTri1L x y' z :=
            funext fun y' => (uTri_eq_evalIntTrig x y' z).2.1
          rw [hy, ATri_eq_evalIntTrig]; exact hasDerivAt_evalIntTrig_y uTri1L x y z
        · have hz : (fun z' => uTri x y z' 1) = fun z' => evalIntTrig uTri1L x y z' :=
            funext fun z' => (uTri_eq_evalIntTrig x y z').2.1
          rw [hz, ATri_eq_evalIntTrig]; exact hasDerivAt_evalIntTrig_z uTri1L x y z
      · refine ⟨?_, ?_, ?_⟩
        · have hx : (fun x' => uTri x' y z 2) = fun x' => evalIntTrig uTri2L x' y z :=
            funext fun x' => (uTri_eq_evalIntTrig x' y z).2.2
          rw [hx, ATri_eq_evalIntTrig]; exact hasDerivAt_evalIntTrig_x uTri2L x y z
        · have hy : (fun y' => uTri x y' z 2) = fun y' => evalIntTrig uTri2L x y' z :=
            funext fun y' => (uTri_eq_evalIntTrig x y' z).2.2
          rw [hy, ATri_eq_evalIntTrig]; exact hasDerivAt_evalIntTrig_y uTri2L x y z
        · have hz : (fun z' => uTri x y z' 2) = fun z' => evalIntTrig uTri2L x y z' :=
            funext fun z' => (uTri_eq_evalIntTrig x y z').2.2
          rw [hz, ATri_eq_evalIntTrig]; exact hasDerivAt_evalIntTrig_z uTri2L x y z
    · simp only [ATri, m3_sum_expand, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, Fin.isValue]; ring
    · exact (hasDerivAt_evalIntTrig_x pTri6L x y z).const_mul (1 / 6 : ℝ)
    · exact (hasDerivAt_evalIntTrig_y pTri6L x y z).const_mul (1 / 6 : ℝ)
    · exact (hasDerivAt_evalIntTrig_z pTri6L x y z).const_mul (1 / 6 : ℝ)
    · intro j
      exact ⟨(hasDerivAt_evalIntTrig_x (pTriGradL j) x y z).const_mul (1 / 6 : ℝ),
        (hasDerivAt_evalIntTrig_y (pTriGradL j) x y z).const_mul (1 / 6 : ℝ),
        (hasDerivAt_evalIntTrig_z (pTriGradL j) x y z).const_mul (1 / 6 : ℝ)⟩
    · ext i j
      simp only [PTri, Matrix.transpose_apply, Matrix.of_apply]
      rw [pTriHessL_sym j i]
    · have h0 := evalIntTrig_eq_zero_of_norm_nil triLapCheckL_nil x y z
      simp only [triLap6L, triM01L, triM12L, triM20L, evalIntTrig_norm,
        evalIntTrig_append, evalIntTrig_scale, evalIntTrig_mul2] at h0
      have htrP : (PTri x y z).trace = (1 / 6 : ℝ) *
          (evalIntTrig (intTrigDiffX (intTrigDiffX pTri6L)) x y z +
           evalIntTrig (intTrigDiffY (intTrigDiffY pTri6L)) x y z +
           evalIntTrig (intTrigDiffZ (intTrigDiffZ pTri6L)) x y z) := by
        simp only [PTri, pTriHessL, pTriGradL, m3_sum_expand, Matrix.of_apply]; ring
      have h2Q : 2 * invQ (ATri x y z) =
          -(2 * evalIntTrig (ATriL 0 1) x y z * evalIntTrig (ATriL 1 0) x y z +
            2 * evalIntTrig (ATriL 1 2) x y z * evalIntTrig (ATriL 2 1) x y z +
            2 * evalIntTrig (ATriL 2 0) x y z * evalIntTrig (ATriL 0 2) x y z) := by
        simp only [invQ, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three]
        have h00 : ATri x y z 0 0 = 0 := rfl
        have h11 : ATri x y z 1 1 = 0 := rfl
        have h22 : ATri x y z 2 2 = 0 := rfl
        rw [h00, h11, h22]
        simp_rw [ATri_eq_evalIntTrig]
        ring
      rw [htrP, h2Q]
      push_cast at h0
      linarith only [h0]
  have hI4_neg : torusAvg (fun x y z =>
      hsNormSq (symPart (ATri x y z)) *
        (symPart (ATri x y z) * (PTri x y z - ((PTri x y z).trace / 3) • (1 : Mat3))).trace) =
      -(25 / 8 : ℝ) := by
    have hpt : ∀ x y z : ℝ,
        hsNormSq (symPart (ATri x y z)) *
          (symPart (ATri x y z) * (PTri x y z - ((PTri x y z).trace / 3) • (1 : Mat3))).trace =
        (1 / 48 : ℝ) *
          (evalIntTrig triSnorm2_4L x y z * evalIntTrig triSP01L x y z +
           evalIntTrig triSnorm2_4L x y z * evalIntTrig triSP12L x y z +
           evalIntTrig triSnorm2_4L x y z * evalIntTrig triSP20L x y z) := by
      intro x y z
      have hS01 : 2 * symPart (ATri x y z) 0 1 = evalIntTrig triS01_2L x y z := by
        simp only [triS01_2L, evalIntTrig_norm, evalIntTrig_append, ← ATri_eq_evalIntTrig,
          symPart, Matrix.add_apply, Matrix.smul_apply, Matrix.transpose_apply, smul_eq_mul]; ring
      have hS12 : 2 * symPart (ATri x y z) 1 2 = evalIntTrig triS12_2L x y z := by
        simp only [triS12_2L, evalIntTrig_norm, evalIntTrig_append, ← ATri_eq_evalIntTrig,
          symPart, Matrix.add_apply, Matrix.smul_apply, Matrix.transpose_apply, smul_eq_mul]; ring
      have hS20 : 2 * symPart (ATri x y z) 2 0 = evalIntTrig triS20_2L x y z := by
        simp only [triS20_2L, evalIntTrig_norm, evalIntTrig_append, ← ATri_eq_evalIntTrig,
          symPart, Matrix.add_apply, Matrix.smul_apply, Matrix.transpose_apply, smul_eq_mul]; ring
      have hSnorm : 4 * hsNormSq (symPart (ATri x y z)) = evalIntTrig triSnorm2_4L x y z := by
        simp only [triSnorm2_4L, triSq01L, triSq12L, triSq20L, evalIntTrig_append, evalIntTrig_norm,
          evalIntTrig_mul2, ← hS01, ← hS12, ← hS20]
        rw [hsNormSq_expand]
        have h00 : ATri x y z 0 0 = 0 := rfl
        have h11 : ATri x y z 1 1 = 0 := rfl
        have h22 : ATri x y z 2 2 = 0 := rfl
        simp only [symPart, Matrix.add_apply, Matrix.smul_apply, Matrix.transpose_apply,
          smul_eq_mul, h00, h11, h22]
        ring
      have hP01 : 6 * PTri x y z 0 1 = evalIntTrig triP01_6L x y z := by
        simp only [triP01_6L, evalIntTrig_norm, PTri, Matrix.of_apply]; ring
      have hP12 : 6 * PTri x y z 1 2 = evalIntTrig triP12_6L x y z := by
        simp only [triP12_6L, evalIntTrig_norm, PTri, Matrix.of_apply]; ring
      have hP20 : 6 * PTri x y z 2 0 = evalIntTrig triP20_6L x y z := by
        simp only [triP20_6L, evalIntTrig_norm, PTri, Matrix.of_apply]; ring
      have hPsym := (h1 x y z).2.2.2.2.2.2.1
      obtain ⟨hP10, hP20s, hP21⟩ := mat3_sym_entries hPsym
      have htrSP0 : (symPart (ATri x y z) * (PTri x y z - ((PTri x y z).trace / 3) • (1 : Mat3))).trace =
          2 * (symPart (ATri x y z) 0 1 * PTri x y z 0 1 +
               symPart (ATri x y z) 1 2 * PTri x y z 1 2 +
               symPart (ATri x y z) 2 0 * PTri x y z 2 0) := by
        have h00 : ATri x y z 0 0 = 0 := rfl
        have h11 : ATri x y z 1 1 = 0 := rfl
        have h22 : ATri x y z 2 2 = 0 := rfl
        simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.sub_apply, Matrix.smul_apply,
          Matrix.one_apply, smul_eq_mul, Fin.sum_univ_three, Fin.isValue]
        rw [hP10, hP20s, hP21]
        simp only [symPart, Matrix.add_apply, Matrix.smul_apply, Matrix.transpose_apply,
          smul_eq_mul, h00, h11, h22]
        norm_num; ring
      have hSP01 : evalIntTrig triSP01L x y z = 24 * symPart (ATri x y z) 0 1 * PTri x y z 0 1 := by
        simp only [triSP01L, evalIntTrig_mul2, ← hS01, ← hP01]; ring
      have hSP12 : evalIntTrig triSP12L x y z = 24 * symPart (ATri x y z) 1 2 * PTri x y z 1 2 := by
        simp only [triSP12L, evalIntTrig_mul2, ← hS12, ← hP12]; ring
      have hSP20 : evalIntTrig triSP20L x y z = 24 * symPart (ATri x y z) 2 0 * PTri x y z 2 0 := by
        simp only [triSP20L, evalIntTrig_mul2, ← hS20, ← hP20]; ring
      rw [htrSP0, hSP01, hSP12, hSP20, ← hSnorm]
      ring
    simp_rw [hpt]
    rw [torusAvg_const_mul]
    have hrew : (fun x y z =>
        evalIntTrig triSnorm2_4L x y z * evalIntTrig triSP01L x y z +
        evalIntTrig triSnorm2_4L x y z * evalIntTrig triSP12L x y z +
        evalIntTrig triSnorm2_4L x y z * evalIntTrig triSP20L x y z) =
        fun x y z => evalIntTrig triSnorm2_4L x y z *
          evalIntTrig (triSP01L ++ triSP12L ++ triSP20L) x y z := by
      funext x y z
      simp only [evalIntTrig_append]
      ring
    rw [hrew, torusAvg_mul_evalIntTrig]
    have hsum_in : intTrigInner2 triSnorm2_4L (triSP01L ++ triSP12L ++ triSP20L) = -300 := by
      rw [intTrigInner2_append_right, intTrigInner2_append_right,
        triI4_inner01, triI4_inner12, triI4_inner20]
      norm_num
    rw [hsum_in]
    norm_num
  have hI4_pos : torusAvg (fun x y z =>
      hsNormSq (symPart (-ATri x y z)) *
        (symPart (-ATri x y z) * (PTri x y z - ((PTri x y z).trace / 3) • (1 : Mat3))).trace) =
      25 / 8 := by
    have hneg : ∀ x y z : ℝ,
        hsNormSq (symPart (-ATri x y z)) *
          (symPart (-ATri x y z) * (PTri x y z - ((PTri x y z).trace / 3) • (1 : Mat3))).trace =
        (-1 : ℝ) * (hsNormSq (symPart (ATri x y z)) *
          (symPart (ATri x y z) * (PTri x y z - ((PTri x y z).trace / 3) • (1 : Mat3))).trace) := by
      intro x y z
      have hsym : symPart (-ATri x y z) = -(symPart (ATri x y z)) := by
        apply mat3_ext' <;>
          simp only [symPart, Matrix.neg_apply, Matrix.add_apply, Matrix.smul_apply,
            Matrix.transpose_apply, smul_eq_mul, Fin.isValue] <;> ring
      have hhs : hsNormSq (-(symPart (ATri x y z))) = hsNormSq (symPart (ATri x y z)) := by
        simp only [hsNormSq_expand, Matrix.neg_apply, neg_sq]
      rw [hsym, hhs, Matrix.neg_mul, Matrix.trace_neg]
      ring
    simp_rw [hneg]
    rw [torusAvg_const_mul, hI4_neg]
    ring
  exact ⟨h1, hI4_neg, hI4_pos⟩

-- Private IntTrig representations & verification for Witness (ii): 2.5D flow
private def w25d_omPomL : IntTrig :=
  -- 8 * (ωᵀ P ω / ε²) = -8 cos(2x) cos²x sin²y - 8 cos(2y) sin²x cos²y
  -- Note: 2 cos²x = 1 + cos 2x, 2 sin²y = 1 - cos 2y
  -- So 8 cos(2x) cos²x sin²y = 2 cos(2x)(1 + cos 2x)(1 - cos 2y)
  intTrigNorm (
    intTrigScale (-1) (intTrigMul2
      (intTrigMul2 [⟨2, 0, 0, 1, 0⟩] [⟨0, 0, 0, 1, 0⟩, ⟨2, 0, 0, 1, 0⟩])
      [⟨0, 0, 0, 1, 0⟩, ⟨0, 2, 0, -1, 0⟩]) ++
    intTrigScale (-1) (intTrigMul2
      (intTrigMul2 [⟨0, 2, 0, 1, 0⟩] [⟨0, 0, 0, 1, 0⟩, ⟨2, 0, 0, -1, 0⟩])
      [⟨0, 0, 0, 1, 0⟩, ⟨0, 2, 0, 1, 0⟩]))

private theorem w25d_omPomL_const : intTrigConst w25d_omPomL = -4 := by rfl

private def w25d_Som2L : IntTrig :=
  -- 16 * (|S ω|² / ε²) = 16*(cos²x sin²y (cos²x cos²y + sin²x sin²y) + ...)
  -- Even simpler: direct product!
  -- Let's check S*ω for A25d:
  -- S_00 = cos x cos y, S_11 = -cos x cos y, S_01 = 0, S_02 = -(1/2) ε sin x cos y,
  -- S_12 = -(1/2) ε cos x sin y, S_22 = 0.
  -- ω = (-ε cos x sin y, ε sin x cos y, 2 sin x sin y).
  -- (S ω)_0 = -ε cos²x cos y sin y - ε sin²x sin y cos y = -ε sin y cos y = -(1/2) ε sin(2y)!
  -- (S ω)_1 = -ε cos x sin x cos²y - ε cos x sin x sin²y = -ε sin x cos x = -(1/2) ε sin(2x)!
  -- (S ω)_2 = (1/2) ε² sin x cos x cos y sin y - (1/2) ε² cos x sin x sin y cos y = 0!!
  -- WHOA!! |S ω|² = (1/4) ε² (sin²(2y) + sin²(2x)) = (1/8) ε² (2 - cos(4y) - cos(4x))!!
  [⟨0, 0, 0, 2, 0⟩, ⟨4, 0, 0, -1, 0⟩, ⟨0, 4, 0, -1, 0⟩]

private theorem w25d_Som2L_const : intTrigConst w25d_Som2L = 2 := by rfl

private lemma witness2_u25d_props (ε : ℝ) :
    (∀ x y z : ℝ,
      (∀ i : Fin 3,
        HasDerivAt (fun x' => u25d ε x' y z i) (A25d ε x y z i 0) x ∧
        HasDerivAt (fun y' => u25d ε x y' z i) (A25d ε x y z i 1) y ∧
        HasDerivAt (fun z' => u25d ε x y z' i) (A25d ε x y z i 2) z) ∧
      (A25d ε x y z).trace = 0 ∧
      HasDerivAt (fun x' => p25d x' y z) (gradP25d x y z 0) x ∧
      HasDerivAt (fun y' => p25d x y' z) (gradP25d x y z 1) y ∧
      HasDerivAt (fun z' => p25d x y z') (gradP25d x y z 2) z ∧
      (∀ j : Fin 3,
        HasDerivAt (fun x' => gradP25d x' y z j) (P25d x y z 0 j) x ∧
        HasDerivAt (fun y' => gradP25d x y' z j) (P25d x y z 1 j) y ∧
        HasDerivAt (fun z' => gradP25d x y z' j) (P25d x y z 2 j) z) ∧
      (P25d x y z)ᵀ = P25d x y z ∧
      (P25d x y z).trace = 2 * invQ (A25d ε x y z)) ∧
    torusAvg (fun x y z => quadForm (vortVec (A25d ε x y z)) (P25d x y z)) = -(ε ^ 2) / 4 ∧
    torusAvg (fun x y z => vecSqNorm (symPart (A25d ε x y z) *ᵥ vortVec (A25d ε x y z))) = ε ^ 2 / 4 ∧
    torusAvg (fun x y z =>
      vecSqNorm (symPart (A25d ε x y z) *ᵥ vortVec (A25d ε x y z)) -
        quadForm (vortVec (A25d ε x y z)) (P25d x y z)) = ε ^ 2 / 2 := by
  have h1_omPom : ∀ x y z : ℝ,
      quadForm (vortVec (A25d ε x y z)) (P25d x y z) =
        (ε ^ 2 / 16 : ℝ) * evalIntTrig w25d_omPomL x y z := by
    intro x y z
    rw [w25d_omPomL, evalIntTrig_norm, evalIntTrig_append, evalIntTrig_scale, evalIntTrig_scale,
      evalIntTrig_mul2, evalIntTrig_mul2, evalIntTrig_mul2, evalIntTrig_mul2]
    simp only [evalIntTrig, evalMode, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil,
      Int.cast_zero, Int.cast_one, Int.cast_neg, Int.cast_ofNat, zero_mul, one_mul, neg_mul,
      zero_add, add_zero, Real.cos_zero, Real.sin_zero, mul_zero,
      quadForm, vortVec, A25d, P25d, Matrix.of_apply, Fin.sum_univ_three,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
      Matrix.tail_cons, Fin.isValue]
    have hx := Real.cos_two_mul x
    have hy := Real.cos_two_mul y
    have hsx : Real.sin x ^ 2 = 1 - Real.cos x ^ 2 := by linarith only [Real.sin_sq_add_cos_sq x]
    have hsy : Real.sin y ^ 2 = 1 - Real.cos y ^ 2 := by linarith only [Real.sin_sq_add_cos_sq y]
    rw [hx, hy]
    linear_combination
      -(ε ^ 2 * (2 * Real.cos x ^ 2 - 1) * Real.cos x ^ 2) * hsy -
      (ε ^ 2 * (2 * Real.cos y ^ 2 - 1) * Real.cos y ^ 2) * hsx
  have h1_Som2 : ∀ x y z : ℝ,
      vecSqNorm (symPart (A25d ε x y z) *ᵥ vortVec (A25d ε x y z)) =
        (ε ^ 2 / 8 : ℝ) * evalIntTrig w25d_Som2L x y z := by
    intro x y z
    simp only [w25d_Som2L, evalIntTrig, evalMode, List.map_cons, List.map_nil, List.sum_cons,
      List.sum_nil, Int.cast_zero, Int.cast_one, Int.cast_neg, Int.cast_ofNat, zero_mul,
      one_mul, neg_mul, zero_add, add_zero, Real.cos_zero, Real.sin_zero, mul_zero,
      vecSqNorm, symPart, vortVec, A25d, Matrix.mulVec, dotProduct, Matrix.add_apply,
      Matrix.smul_apply, Matrix.transpose_apply, Matrix.of_apply, smul_eq_mul,
      Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons, Fin.isValue]
    have h4x : Real.cos (4 * x) = Real.cos (2 * (2 * x)) := by ring_nf
    have h4y : Real.cos (4 * y) = Real.cos (2 * (2 * y)) := by ring_nf
    rw [h4x, h4y, Real.cos_two_mul (2 * x), Real.cos_two_mul (2 * y),
      Real.cos_two_mul x, Real.cos_two_mul y]
    have hsx : Real.sin x ^ 2 = 1 - Real.cos x ^ 2 := by linarith only [Real.sin_sq_add_cos_sq x]
    have hsy : Real.sin y ^ 2 = 1 - Real.cos y ^ 2 := by linarith only [Real.sin_sq_add_cos_sq y]
    have hpow4 : ∀ a : ℝ, a ^ 4 = (a ^ 2) ^ 2 := fun a => by ring
    ring_nf
    simp only [hpow4, hsx, hsy]
    ring
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro x y z
    have h2x : HasDerivAt (fun x' : ℝ => 2 * x') 2 x :=
      ((hasDerivAt_id' x).const_mul (2 : ℝ)).congr_deriv (mul_one _)
    have h2y : HasDerivAt (fun y' : ℝ => 2 * y') 2 y :=
      ((hasDerivAt_id' y).const_mul (2 : ℝ)).congr_deriv (mul_one _)
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro i
      rcases fin3_cases i with rfl | rfl | rfl
      · refine ⟨?_, ?_, ?_⟩
        · exact (Real.hasDerivAt_sin x).mul_const (Real.cos y)
        · exact ((Real.hasDerivAt_cos y).const_mul (Real.sin x)).congr_deriv (by
            simp only [A25d, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one]; ring)
        · exact hasDerivAt_const z (Real.sin x * Real.cos y)
      · refine ⟨?_, ?_, ?_⟩
        · exact ((Real.hasDerivAt_cos x).fun_neg.mul_const (Real.sin y)).congr_deriv (by
            simp only [A25d, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one]; ring)
        · exact ((Real.hasDerivAt_sin y).const_mul (-Real.cos x)).congr_deriv (by
            simp only [A25d, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one])
        · exact hasDerivAt_const z (-Real.cos x * Real.sin y)
      · refine ⟨?_, ?_, ?_⟩
        · exact (((Real.hasDerivAt_cos x).const_mul ε).mul_const (Real.cos y)).congr_deriv (by
            simp only [A25d, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_two,
              Matrix.head_cons, Matrix.tail_cons]; ring)
        · exact ((Real.hasDerivAt_cos y).const_mul (ε * Real.cos x)).congr_deriv (by
            simp only [A25d, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
              Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]; ring)
        · exact hasDerivAt_const z (ε * Real.cos x * Real.cos y)
    · simp only [A25d, m3_sum_expand, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, Fin.isValue]; ring
    · exact (((h2x.cos).add_const (Real.cos (2 * y))).const_mul (1 / 4 : ℝ)).congr_deriv (by
        simp only [gradP25d, Matrix.cons_val_zero]; ring)
    · exact (((h2y.cos).const_add (Real.cos (2 * x))).const_mul (1 / 4 : ℝ)).congr_deriv (by
        simp only [gradP25d, Matrix.cons_val_zero, Matrix.cons_val_one]; ring)
    · exact hasDerivAt_const z ((1 / 4 : ℝ) * (Real.cos (2 * x) + Real.cos (2 * y)))
    · intro j
      rcases fin3_cases j with rfl | rfl | rfl
      · refine ⟨?_, ?_, ?_⟩
        · exact ((h2x.sin).const_mul (-(1 / 2 : ℝ))).congr_deriv (by
            simp only [P25d, Matrix.of_apply, Matrix.cons_val_zero]; ring)
        · exact hasDerivAt_const y (-(1 / 2 : ℝ) * Real.sin (2 * x))
        · exact hasDerivAt_const z (-(1 / 2 : ℝ) * Real.sin (2 * x))
      · refine ⟨?_, ?_, ?_⟩
        · exact hasDerivAt_const x (-(1 / 2 : ℝ) * Real.sin (2 * y))
        · exact ((h2y.sin).const_mul (-(1 / 2 : ℝ))).congr_deriv (by
            simp only [P25d, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one]; ring)
        · exact hasDerivAt_const z (-(1 / 2 : ℝ) * Real.sin (2 * y))
      · exact ⟨hasDerivAt_const x (0 : ℝ), hasDerivAt_const y (0 : ℝ), hasDerivAt_const z (0 : ℝ)⟩
    · apply mat3_ext' <;>
        simp only [P25d, Matrix.transpose_apply, Matrix.of_apply, Matrix.cons_val_zero,
          Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, Fin.isValue]
    · simp only [P25d, A25d, invQ, Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.of_apply,
        Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons, Fin.isValue]
      have hx := Real.cos_two_mul x
      have hy := Real.cos_two_mul y
      have hsx : Real.sin x ^ 2 = 1 - Real.cos x ^ 2 := by linarith only [Real.sin_sq_add_cos_sq x]
      have hsy : Real.sin y ^ 2 = 1 - Real.cos y ^ 2 := by linarith only [Real.sin_sq_add_cos_sq y]
      rw [hx, hy]
      ring_nf
      simp only [hsx, hsy]
      ring
  · simp_rw [h1_omPom]
    rw [torusAvg_const_mul, torusAvg_evalIntTrig, w25d_omPomL_const]
    norm_num; ring
  · simp_rw [h1_Som2]
    rw [torusAvg_const_mul, torusAvg_evalIntTrig, w25d_Som2L_const]
    norm_num; ring
  · have hpt : ∀ x y z : ℝ,
        vecSqNorm (symPart (A25d ε x y z) *ᵥ vortVec (A25d ε x y z)) -
          quadForm (vortVec (A25d ε x y z)) (P25d x y z) =
        (ε ^ 2 / 16 : ℝ) * evalIntTrig (intTrigScale 2 w25d_Som2L ++ intTrigScale (-1) w25d_omPomL) x y z := by
      intro x y z
      rw [evalIntTrig_append, evalIntTrig_scale, evalIntTrig_scale, h1_omPom, h1_Som2]
      push_cast; ring
    simp_rw [hpt]
    rw [torusAvg_const_mul, torusAvg_evalIntTrig]
    have hc : intTrigConst (intTrigScale 2 w25d_Som2L ++ intTrigScale (-1) w25d_omPomL) = 8 := by rfl
    rw [hc]; norm_num; ring

-- Private IntTrig representations & verification for Witness (iii): u_eps
private def epsU0L : Fin 3 → IntTrig
  | 0 => [⟨0, 0, 1, 1, 0⟩]
  | 1 => []
  | 2 => [⟨0, 1, 0, 1, 0⟩]

private def epsV4L : Fin 3 → IntTrig
  | 0 => []
  | 1 => [⟨0, 1, -2, 2, 0⟩, ⟨0, 1, 2, -2, 0⟩]
  | 2 => [⟨0, 1, 2, 1, 0⟩, ⟨0, 1, -2, 1, 0⟩]

private def epsDiff (j : Fin 3) (L : IntTrig) : IntTrig :=
  match j with
  | 0 => intTrigDiffX L
  | 1 => intTrigDiffY L
  | 2 => intTrigDiffZ L

private def epsA0L (i j : Fin 3) : IntTrig := intTrigNorm (epsDiff j (epsU0L i))
private def epsAv4L (i j : Fin 3) : IntTrig := intTrigNorm (epsDiff j (epsV4L i))

private def epsP1_16L : IntTrig := [⟨0, 0, 2, -8, 0⟩, ⟨0, 2, 2, 2, 0⟩, ⟨0, 2, -2, 2, 0⟩]
private def epsP2_16L : IntTrig := [⟨0, 0, 4, -1, 0⟩, ⟨0, 2, 0, 4, 0⟩]

private def epsQ1_64L : IntTrig :=
  intTrigNorm (intTrigScale (-8) (
    intTrigMul2 (epsA0L 0 0) (epsAv4L 0 0) ++ intTrigMul2 (epsA0L 0 1) (epsAv4L 1 0) ++
    intTrigMul2 (epsA0L 0 2) (epsAv4L 2 0) ++ intTrigMul2 (epsA0L 1 0) (epsAv4L 0 1) ++
    intTrigMul2 (epsA0L 1 1) (epsAv4L 1 1) ++ intTrigMul2 (epsA0L 1 2) (epsAv4L 2 1) ++
    intTrigMul2 (epsA0L 2 0) (epsAv4L 0 2) ++ intTrigMul2 (epsA0L 2 1) (epsAv4L 1 2) ++
    intTrigMul2 (epsA0L 2 2) (epsAv4L 2 2)))

private def epsQ2_64L : IntTrig :=
  intTrigNorm (intTrigScale (-1) (
    intTrigMul2 (epsAv4L 0 0) (epsAv4L 0 0) ++ intTrigMul2 (epsAv4L 0 1) (epsAv4L 1 0) ++
    intTrigMul2 (epsAv4L 0 2) (epsAv4L 2 0) ++ intTrigMul2 (epsAv4L 1 0) (epsAv4L 0 1) ++
    intTrigMul2 (epsAv4L 1 1) (epsAv4L 1 1) ++ intTrigMul2 (epsAv4L 1 2) (epsAv4L 2 1) ++
    intTrigMul2 (epsAv4L 2 0) (epsAv4L 0 2) ++ intTrigMul2 (epsAv4L 2 1) (epsAv4L 1 2) ++
    intTrigMul2 (epsAv4L 2 2) (epsAv4L 2 2)))

private def epsS0_8L (i j : Fin 3) : IntTrig := intTrigNorm (intTrigScale 4 (epsA0L i j ++ epsA0L j i))
private def epsSv_8L (i j : Fin 3) : IntTrig := intTrigNorm (epsAv4L i j ++ epsAv4L j i)

private def matMul2L (M N : Fin 3 → Fin 3 → IntTrig) (i j : Fin 3) : IntTrig :=
  intTrigNorm (intTrigMul2 (M i 0) (N 0 j) ++ intTrigMul2 (M i 1) (N 1 j) ++ intTrigMul2 (M i 2) (N 2 j))

private def epsS2_0L : Fin 3 → Fin 3 → IntTrig := matMul2L epsS0_8L epsS0_8L
private def epsS2_1L (i j : Fin 3) : IntTrig :=
  intTrigNorm (matMul2L epsS0_8L epsSv_8L i j ++ matMul2L epsSv_8L epsS0_8L i j)
private def epsS2_2L : Fin 3 → Fin 3 → IntTrig := matMul2L epsSv_8L epsSv_8L

private def dev3L (M : Fin 3 → Fin 3 → IntTrig) (i j : Fin 3) : IntTrig :=
  let tr := intTrigNorm (M 0 0 ++ M 1 1 ++ M 2 2)
  intTrigNorm (intTrigScale 3 (M i j) ++ if i = j then intTrigScale (-1) tr else [])

private def epsD0L : Fin 3 → Fin 3 → IntTrig := dev3L epsS2_0L
private def epsD1L : Fin 3 → Fin 3 → IntTrig := dev3L epsS2_1L
private def epsD2L : Fin 3 → Fin 3 → IntTrig := dev3L epsS2_2L

private def hessL (pL : IntTrig) (i j : Fin 3) : IntTrig :=
  intTrigNorm (epsDiff i (epsDiff j pL))

private def epsH1L : Fin 3 → Fin 3 → IntTrig := dev3L (hessL epsP1_16L)
private def epsH2L : Fin 3 → Fin 3 → IntTrig := dev3L (hessL epsP2_16L)

private def epsOm0_4L : Fin 3 → IntTrig
  | 0 => intTrigNorm (intTrigScale 4 (epsA0L 2 1 ++ intTrigScale (-1) (epsA0L 1 2)))
  | 1 => intTrigNorm (intTrigScale 4 (epsA0L 0 2 ++ intTrigScale (-1) (epsA0L 2 0)))
  | 2 => intTrigNorm (intTrigScale 4 (epsA0L 1 0 ++ intTrigScale (-1) (epsA0L 0 1)))

private def epsOmv_4L : Fin 3 → IntTrig
  | 0 => intTrigNorm (epsAv4L 2 1 ++ intTrigScale (-1) (epsAv4L 1 2))
  | 1 => intTrigNorm (epsAv4L 0 2 ++ intTrigScale (-1) (epsAv4L 2 0))
  | 2 => intTrigNorm (epsAv4L 1 0 ++ intTrigScale (-1) (epsAv4L 0 1))

private def epsW0L (i j : Fin 3) : IntTrig := intTrigNorm (intTrigMul2 (epsOm0_4L i) (epsOm0_4L j))
private def epsW1L (i j : Fin 3) : IntTrig :=
  intTrigNorm (intTrigMul2 (epsOm0_4L i) (epsOmv_4L j) ++ intTrigMul2 (epsOmv_4L i) (epsOm0_4L j))
private def epsW2L (i j : Fin 3) : IntTrig := intTrigNorm (intTrigMul2 (epsOmv_4L i) (epsOmv_4L j))

private def matInner2L (M N : Fin 3 → Fin 3 → IntTrig) : ℤ :=
  intTrigInner2 (M 0 0) (N 0 0) + intTrigInner2 (M 0 1) (N 0 1) + intTrigInner2 (M 0 2) (N 0 2) +
  intTrigInner2 (M 1 0) (N 1 0) + intTrigInner2 (M 1 1) (N 1 1) + intTrigInner2 (M 1 2) (N 1 2) +
  intTrigInner2 (M 2 0) (N 2 0) + intTrigInner2 (M 2 1) (N 2 1) + intTrigInner2 (M 2 2) (N 2 2)

private theorem eps_Q2_c11 : intTrigInner2 epsQ1_64L epsQ1_64L = 6144 := by rfl
private theorem eps_Q2_c12 : intTrigInner2 epsQ1_64L epsQ2_64L = 0 := by rfl
private theorem eps_Q2_c22 : intTrigInner2 epsQ2_64L epsQ2_64L = 2048 := by rfl

private def epsJ1L : IntTrig :=
  intTrigNorm (
    intTrigMul2 (epsD0L 0 0) (epsH1L 0 0) ++ intTrigMul2 (epsD0L 0 1) (epsH1L 0 1) ++
    intTrigMul2 (epsD0L 0 2) (epsH1L 0 2) ++ intTrigMul2 (epsD0L 1 0) (epsH1L 1 0) ++
    intTrigMul2 (epsD0L 1 1) (epsH1L 1 1) ++ intTrigMul2 (epsD0L 1 2) (epsH1L 1 2) ++
    intTrigMul2 (epsD0L 2 0) (epsH1L 2 0) ++ intTrigMul2 (epsD0L 2 1) (epsH1L 2 1) ++
    intTrigMul2 (epsD0L 2 2) (epsH1L 2 2))

private def epsJ2L : IntTrig :=
  intTrigNorm (
    intTrigMul2 (epsD0L 0 0) (epsH2L 0 0) ++ intTrigMul2 (epsD0L 0 1) (epsH2L 0 1) ++
    intTrigMul2 (epsD0L 0 2) (epsH2L 0 2) ++ intTrigMul2 (epsD0L 1 0) (epsH2L 1 0) ++
    intTrigMul2 (epsD0L 1 1) (epsH2L 1 1) ++ intTrigMul2 (epsD0L 1 2) (epsH2L 1 2) ++
    intTrigMul2 (epsD0L 2 0) (epsH2L 2 0) ++ intTrigMul2 (epsD0L 2 1) (epsH2L 2 1) ++
    intTrigMul2 (epsD0L 2 2) (epsH2L 2 2) ++
    intTrigMul2 (epsD1L 0 0) (epsH1L 0 0) ++ intTrigMul2 (epsD1L 0 1) (epsH1L 0 1) ++
    intTrigMul2 (epsD1L 0 2) (epsH1L 0 2) ++ intTrigMul2 (epsD1L 1 0) (epsH1L 1 0) ++
    intTrigMul2 (epsD1L 1 1) (epsH1L 1 1) ++ intTrigMul2 (epsD1L 1 2) (epsH1L 1 2) ++
    intTrigMul2 (epsD1L 2 0) (epsH1L 2 0) ++ intTrigMul2 (epsD1L 2 1) (epsH1L 2 1) ++
    intTrigMul2 (epsD1L 2 2) (epsH1L 2 2))

private def epsJ3L : IntTrig :=
  intTrigNorm (
    intTrigMul2 (epsD1L 0 0) (epsH2L 0 0) ++ intTrigMul2 (epsD1L 0 1) (epsH2L 0 1) ++
    intTrigMul2 (epsD1L 0 2) (epsH2L 0 2) ++ intTrigMul2 (epsD1L 1 0) (epsH2L 1 0) ++
    intTrigMul2 (epsD1L 1 1) (epsH2L 1 1) ++ intTrigMul2 (epsD1L 1 2) (epsH2L 1 2) ++
    intTrigMul2 (epsD1L 2 0) (epsH2L 2 0) ++ intTrigMul2 (epsD1L 2 1) (epsH2L 2 1) ++
    intTrigMul2 (epsD1L 2 2) (epsH2L 2 2) ++
    intTrigMul2 (epsD2L 0 0) (epsH1L 0 0) ++ intTrigMul2 (epsD2L 0 1) (epsH1L 0 1) ++
    intTrigMul2 (epsD2L 0 2) (epsH1L 0 2) ++ intTrigMul2 (epsD2L 1 0) (epsH1L 1 0) ++
    intTrigMul2 (epsD2L 1 1) (epsH1L 1 1) ++ intTrigMul2 (epsD2L 1 2) (epsH1L 1 2) ++
    intTrigMul2 (epsD2L 2 0) (epsH1L 2 0) ++ intTrigMul2 (epsD2L 2 1) (epsH1L 2 1) ++
    intTrigMul2 (epsD2L 2 2) (epsH1L 2 2))

private def epsJ4L : IntTrig :=
  intTrigNorm (
    intTrigMul2 (epsD2L 0 0) (epsH2L 0 0) ++ intTrigMul2 (epsD2L 0 1) (epsH2L 0 1) ++
    intTrigMul2 (epsD2L 0 2) (epsH2L 0 2) ++ intTrigMul2 (epsD2L 1 0) (epsH2L 1 0) ++
    intTrigMul2 (epsD2L 1 1) (epsH2L 1 1) ++ intTrigMul2 (epsD2L 1 2) (epsH2L 1 2) ++
    intTrigMul2 (epsD2L 2 0) (epsH2L 2 0) ++ intTrigMul2 (epsD2L 2 1) (epsH2L 2 1) ++
    intTrigMul2 (epsD2L 2 2) (epsH2L 2 2))

private def epsK1L : IntTrig :=
  intTrigNorm (
    intTrigMul2 (epsW0L 0 0) (epsH1L 0 0) ++ intTrigMul2 (epsW0L 0 1) (epsH1L 0 1) ++
    intTrigMul2 (epsW0L 0 2) (epsH1L 0 2) ++ intTrigMul2 (epsW0L 1 0) (epsH1L 1 0) ++
    intTrigMul2 (epsW0L 1 1) (epsH1L 1 1) ++ intTrigMul2 (epsW0L 1 2) (epsH1L 1 2) ++
    intTrigMul2 (epsW0L 2 0) (epsH1L 2 0) ++ intTrigMul2 (epsW0L 2 1) (epsH1L 2 1) ++
    intTrigMul2 (epsW0L 2 2) (epsH1L 2 2))

private def epsK2L : IntTrig :=
  intTrigNorm (
    intTrigMul2 (epsW0L 0 0) (epsH2L 0 0) ++ intTrigMul2 (epsW0L 0 1) (epsH2L 0 1) ++
    intTrigMul2 (epsW0L 0 2) (epsH2L 0 2) ++ intTrigMul2 (epsW0L 1 0) (epsH2L 1 0) ++
    intTrigMul2 (epsW0L 1 1) (epsH2L 1 1) ++ intTrigMul2 (epsW0L 1 2) (epsH2L 1 2) ++
    intTrigMul2 (epsW0L 2 0) (epsH2L 2 0) ++ intTrigMul2 (epsW0L 2 1) (epsH2L 2 1) ++
    intTrigMul2 (epsW0L 2 2) (epsH2L 2 2) ++
    intTrigMul2 (epsW1L 0 0) (epsH1L 0 0) ++ intTrigMul2 (epsW1L 0 1) (epsH1L 0 1) ++
    intTrigMul2 (epsW1L 0 2) (epsH1L 0 2) ++ intTrigMul2 (epsW1L 1 0) (epsH1L 1 0) ++
    intTrigMul2 (epsW1L 1 1) (epsH1L 1 1) ++ intTrigMul2 (epsW1L 1 2) (epsH1L 1 2) ++
    intTrigMul2 (epsW1L 2 0) (epsH1L 2 0) ++ intTrigMul2 (epsW1L 2 1) (epsH1L 2 1) ++
    intTrigMul2 (epsW1L 2 2) (epsH1L 2 2))

private def epsK3L : IntTrig :=
  intTrigNorm (
    intTrigMul2 (epsW1L 0 0) (epsH2L 0 0) ++ intTrigMul2 (epsW1L 0 1) (epsH2L 0 1) ++
    intTrigMul2 (epsW1L 0 2) (epsH2L 0 2) ++ intTrigMul2 (epsW1L 1 0) (epsH2L 1 0) ++
    intTrigMul2 (epsW1L 1 1) (epsH2L 1 1) ++ intTrigMul2 (epsW1L 1 2) (epsH2L 1 2) ++
    intTrigMul2 (epsW1L 2 0) (epsH2L 2 0) ++ intTrigMul2 (epsW1L 2 1) (epsH2L 2 1) ++
    intTrigMul2 (epsW1L 2 2) (epsH2L 2 2) ++
    intTrigMul2 (epsW2L 0 0) (epsH1L 0 0) ++ intTrigMul2 (epsW2L 0 1) (epsH1L 0 1) ++
    intTrigMul2 (epsW2L 0 2) (epsH1L 0 2) ++ intTrigMul2 (epsW2L 1 0) (epsH1L 1 0) ++
    intTrigMul2 (epsW2L 1 1) (epsH1L 1 1) ++ intTrigMul2 (epsW2L 1 2) (epsH1L 1 2) ++
    intTrigMul2 (epsW2L 2 0) (epsH1L 2 0) ++ intTrigMul2 (epsW2L 2 1) (epsH1L 2 1) ++
    intTrigMul2 (epsW2L 2 2) (epsH1L 2 2))

private def epsK4L : IntTrig :=
  intTrigNorm (
    intTrigMul2 (epsW2L 0 0) (epsH2L 0 0) ++ intTrigMul2 (epsW2L 0 1) (epsH2L 0 1) ++
    intTrigMul2 (epsW2L 0 2) (epsH2L 0 2) ++ intTrigMul2 (epsW2L 1 0) (epsH2L 1 0) ++
    intTrigMul2 (epsW2L 1 1) (epsH2L 1 1) ++ intTrigMul2 (epsW2L 1 2) (epsH2L 1 2) ++
    intTrigMul2 (epsW2L 2 0) (epsH2L 2 0) ++ intTrigMul2 (epsW2L 2 1) (epsH2L 2 1) ++
    intTrigMul2 (epsW2L 2 2) (epsH2L 2 2))

private theorem epsJ1L_const : intTrigConst epsJ1L = -1536 := by rfl
private theorem epsJ2L_const : intTrigConst epsJ2L = -6144 := by rfl
private theorem epsJ3L_const : intTrigConst epsJ3L = 0 := by rfl
private theorem epsJ4L_const : intTrigConst epsJ4L = -1344 := by rfl

private theorem epsK1L_const : intTrigConst epsK1L = 512 := by rfl
private theorem epsK2L_const : intTrigConst epsK2L = -4096 := by rfl
private theorem epsK3L_const : intTrigConst epsK3L = 0 := by rfl
private theorem epsK4L_const : intTrigConst epsK4L = -1600 := by rfl

private lemma torusAvg_lin4 (c1 c2 c3 c4 : ℝ) (L1 L2 L3 L4 : IntTrig) :
    torusAvg (fun x y z =>
      c1 * evalIntTrig L1 x y z + c2 * evalIntTrig L2 x y z +
      c3 * evalIntTrig L3 x y z + c4 * evalIntTrig L4 x y z) =
    c1 * (intTrigConst L1 : ℝ) + c2 * (intTrigConst L2 : ℝ) +
    c3 * (intTrigConst L3 : ℝ) + c4 * (intTrigConst L4 : ℝ) := by
  have h1 : ∀ x y : ℝ,
      (∫ z in (0 : ℝ)..2 * Real.pi,
        c1 * evalIntTrig L1 x y z + c2 * evalIntTrig L2 x y z +
        c3 * evalIntTrig L3 x y z + c4 * evalIntTrig L4 x y z) =
      c1 * (L1.map fun m => evalModeXY m x y).sum +
      c2 * (L2.map fun m => evalModeXY m x y).sum +
      c3 * (L3.map fun m => evalModeXY m x y).sum +
      c4 * (L4.map fun m => evalModeXY m x y).sum := by
    intro x y
    have hc1 : IntervalIntegrable (fun z => c1 * evalIntTrig L1 x y z) volume 0 (2 * Real.pi) :=
      (continuous_const.mul (cont_evalIntTrig_z L1 x y)).intervalIntegrable _ _
    have hc2 : IntervalIntegrable (fun z => c2 * evalIntTrig L2 x y z) volume 0 (2 * Real.pi) :=
      (continuous_const.mul (cont_evalIntTrig_z L2 x y)).intervalIntegrable _ _
    have hc3 : IntervalIntegrable (fun z => c3 * evalIntTrig L3 x y z) volume 0 (2 * Real.pi) :=
      (continuous_const.mul (cont_evalIntTrig_z L3 x y)).intervalIntegrable _ _
    have hc4 : IntervalIntegrable (fun z => c4 * evalIntTrig L4 x y z) volume 0 (2 * Real.pi) :=
      (continuous_const.mul (cont_evalIntTrig_z L4 x y)).intervalIntegrable _ _
    rw [intervalIntegral.integral_add ((hc1.add hc2).add hc3) hc4,
      intervalIntegral.integral_add (hc1.add hc2) hc3,
      intervalIntegral.integral_add hc1 hc2,
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
      int_evalIntTrig_z L1, int_evalIntTrig_z L2, int_evalIntTrig_z L3, int_evalIntTrig_z L4]
  have h2 : ∀ x : ℝ,
      (∫ y in (0 : ℝ)..2 * Real.pi,
        c1 * (L1.map fun m => evalModeXY m x y).sum +
        c2 * (L2.map fun m => evalModeXY m x y).sum +
        c3 * (L3.map fun m => evalModeXY m x y).sum +
        c4 * (L4.map fun m => evalModeXY m x y).sum) =
      c1 * (L1.map fun m => evalModeX m x).sum +
      c2 * (L2.map fun m => evalModeX m x).sum +
      c3 * (L3.map fun m => evalModeX m x).sum +
      c4 * (L4.map fun m => evalModeX m x).sum := by
    intro x
    have hc1 : IntervalIntegrable (fun y => c1 * (L1.map fun m => evalModeXY m x y).sum) volume 0 (2 * Real.pi) :=
      (continuous_const.mul (cont_sum_evalModeXY_y L1 x)).intervalIntegrable _ _
    have hc2 : IntervalIntegrable (fun y => c2 * (L2.map fun m => evalModeXY m x y).sum) volume 0 (2 * Real.pi) :=
      (continuous_const.mul (cont_sum_evalModeXY_y L2 x)).intervalIntegrable _ _
    have hc3 : IntervalIntegrable (fun y => c3 * (L3.map fun m => evalModeXY m x y).sum) volume 0 (2 * Real.pi) :=
      (continuous_const.mul (cont_sum_evalModeXY_y L3 x)).intervalIntegrable _ _
    have hc4 : IntervalIntegrable (fun y => c4 * (L4.map fun m => evalModeXY m x y).sum) volume 0 (2 * Real.pi) :=
      (continuous_const.mul (cont_sum_evalModeXY_y L4 x)).intervalIntegrable _ _
    rw [intervalIntegral.integral_add ((hc1.add hc2).add hc3) hc4,
      intervalIntegral.integral_add (hc1.add hc2) hc3,
      intervalIntegral.integral_add hc1 hc2,
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
      int_evalIntTrig_y L1, int_evalIntTrig_y L2, int_evalIntTrig_y L3, int_evalIntTrig_y L4]
  have h3 :
      (∫ x in (0 : ℝ)..2 * Real.pi,
        c1 * (L1.map fun m => evalModeX m x).sum +
        c2 * (L2.map fun m => evalModeX m x).sum +
        c3 * (L3.map fun m => evalModeX m x).sum +
        c4 * (L4.map fun m => evalModeX m x).sum) =
      (2 * Real.pi) ^ 3 *
        (c1 * (intTrigConst L1 : ℝ) + c2 * (intTrigConst L2 : ℝ) +
         c3 * (intTrigConst L3 : ℝ) + c4 * (intTrigConst L4 : ℝ)) := by
    have hc1 : IntervalIntegrable (fun x => c1 * (L1.map fun m => evalModeX m x).sum) volume 0 (2 * Real.pi) :=
      (continuous_const.mul (cont_sum_evalModeX_x L1)).intervalIntegrable _ _
    have hc2 : IntervalIntegrable (fun x => c2 * (L2.map fun m => evalModeX m x).sum) volume 0 (2 * Real.pi) :=
      (continuous_const.mul (cont_sum_evalModeX_x L2)).intervalIntegrable _ _
    have hc3 : IntervalIntegrable (fun x => c3 * (L3.map fun m => evalModeX m x).sum) volume 0 (2 * Real.pi) :=
      (continuous_const.mul (cont_sum_evalModeX_x L3)).intervalIntegrable _ _
    have hc4 : IntervalIntegrable (fun x => c4 * (L4.map fun m => evalModeX m x).sum) volume 0 (2 * Real.pi) :=
      (continuous_const.mul (cont_sum_evalModeX_x L4)).intervalIntegrable _ _
    rw [intervalIntegral.integral_add ((hc1.add hc2).add hc3) hc4,
      intervalIntegral.integral_add (hc1.add hc2) hc3,
      intervalIntegral.integral_add hc1 hc2,
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
      int_evalIntTrig_x L1, int_evalIntTrig_x L2, int_evalIntTrig_x L3, int_evalIntTrig_x L4]
    ring
  dsimp only [torusAvg]
  simp_rw [h1, h2]
  rw [h3]
  have hpi : (2 * Real.pi) ^ 3 ≠ 0 := pow_ne_zero 3 (mul_ne_zero two_ne_zero Real.pi_ne_zero)
  field_simp [hpi]

private lemma AEps_eq_evalIntTrig (ε x y z : ℝ) (i j : Fin 3) :
    AEps ε x y z i j =
      evalIntTrig (epsA0L i j) x y z + (ε / 4) * evalIntTrig (epsAv4L i j) x y z := by
  rcases fin3_cases i with rfl | rfl | rfl <;> rcases fin3_cases j with rfl | rfl | rfl
  · rw [show epsA0L 0 0 = [] by rfl, show epsAv4L 0 0 = [] by rfl]
    simp only [AEps, evalIntTrig_nil, Matrix.of_apply, Matrix.cons_val_zero]; ring
  · rw [show epsA0L 0 1 = [] by rfl, show epsAv4L 0 1 = [] by rfl]
    simp only [AEps, evalIntTrig_nil, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one]; ring
  · rw [show epsA0L 0 2 = [⟨0, 0, 1, 0, -1⟩] by rfl, show epsAv4L 0 2 = [] by rfl]
    simp only [AEps, evalIntTrig, evalMode, List.map_cons, List.map_nil, List.sum_cons,
      List.sum_nil, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_two, Matrix.head_cons,
      Matrix.tail_cons, Int.cast_zero, Int.cast_one, Int.cast_neg, zero_mul, one_mul, zero_add,
      add_zero]; ring
  · rw [show epsA0L 1 0 = [] by rfl, show epsAv4L 1 0 = [] by rfl]
    simp only [AEps, evalIntTrig_nil, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one]; ring
  · rw [show epsA0L 1 1 = [] by rfl,
      show epsAv4L 1 1 = [⟨0, 1, 2, 0, 2⟩, ⟨0, 1, -2, 0, -2⟩] by rfl]
    simp only [AEps, evalIntTrig, evalMode, List.map_cons, List.map_nil, List.sum_cons,
      List.sum_nil, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
      Int.cast_zero, Int.cast_one, Int.cast_neg, Int.cast_ofNat, zero_mul, one_mul, zero_add,
      add_zero]
    rw [show y + -(2 : ℝ) * z = y - 2 * z by ring, Real.sin_add, Real.sin_sub]
    ring
  · rw [show epsA0L 1 2 = [] by rfl,
      show epsAv4L 1 2 = [⟨0, 1, 2, 0, 4⟩, ⟨0, 1, -2, 0, 4⟩] by rfl]
    simp only [AEps, evalIntTrig, evalMode, List.map_cons, List.map_nil, List.sum_cons,
      List.sum_nil, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons, Int.cast_zero, Int.cast_one, Int.cast_neg, Int.cast_ofNat,
      zero_mul, one_mul, zero_add, add_zero]
    rw [show y + -(2 : ℝ) * z = y - 2 * z by ring, Real.sin_add, Real.sin_sub]
    ring
  · rw [show epsA0L 2 0 = [] by rfl, show epsAv4L 2 0 = [] by rfl]
    simp only [AEps, evalIntTrig_nil, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons]; ring
  · rw [show epsA0L 2 1 = [⟨0, 1, 0, 0, -1⟩] by rfl,
      show epsAv4L 2 1 = [⟨0, 1, -2, 0, -1⟩, ⟨0, 1, 2, 0, -1⟩] by rfl]
    simp only [AEps, evalIntTrig, evalMode, List.map_cons, List.map_nil, List.sum_cons,
      List.sum_nil, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons, Int.cast_zero, Int.cast_one, Int.cast_neg, Int.cast_ofNat,
      zero_mul, one_mul, zero_add, add_zero]
    rw [show y + -(2 : ℝ) * z = y - 2 * z by ring, Real.sin_add, Real.sin_sub]
    ring
  · rw [show epsA0L 2 2 = [] by rfl,
      show epsAv4L 2 2 = [⟨0, 1, -2, 0, 2⟩, ⟨0, 1, 2, 0, -2⟩] by rfl]
    simp only [AEps, evalIntTrig, evalMode, List.map_cons, List.map_nil, List.sum_cons,
      List.sum_nil, Matrix.of_apply, Matrix.cons_val_two, Matrix.head_cons,
      Matrix.tail_cons, Int.cast_zero, Int.cast_one, Int.cast_neg, Int.cast_ofNat, zero_mul,
      one_mul, zero_add, add_zero]
    rw [show y + -(2 : ℝ) * z = y - 2 * z by ring, Real.sin_add, Real.sin_sub]
    ring

private lemma PEps_eq_evalIntTrig (ε x y z : ℝ) (i j : Fin 3) :
    PEps ε x y z i j =
      (ε / 16) * evalIntTrig (hessL epsP1_16L i j) x y z +
      (ε ^ 2 / 16) * evalIntTrig (hessL epsP2_16L i j) x y z := by
  rcases fin3_cases i with rfl | rfl | rfl <;> rcases fin3_cases j with rfl | rfl | rfl
  · rw [show hessL epsP1_16L 0 0 = [] by rfl, show hessL epsP2_16L 0 0 = [] by rfl]
    simp only [PEps, evalIntTrig_nil, Matrix.of_apply, Matrix.cons_val_zero]; ring
  · rw [show hessL epsP1_16L 0 1 = [] by rfl, show hessL epsP2_16L 0 1 = [] by rfl]
    simp only [PEps, evalIntTrig_nil, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one]; ring
  · rw [show hessL epsP1_16L 0 2 = [] by rfl, show hessL epsP2_16L 0 2 = [] by rfl]
    simp only [PEps, evalIntTrig_nil, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons]; ring
  · rw [show hessL epsP1_16L 1 0 = [] by rfl, show hessL epsP2_16L 1 0 = [] by rfl]
    simp only [PEps, evalIntTrig_nil, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one]; ring
  · rw [show hessL epsP1_16L 1 1 = [⟨0, 2, -2, -8, 0⟩, ⟨0, 2, 2, -8, 0⟩] by rfl,
      show hessL epsP2_16L 1 1 = [⟨0, 2, 0, -16, 0⟩] by rfl]
    simp only [PEps, evalIntTrig, evalMode, List.map_cons, List.map_nil, List.sum_cons,
      List.sum_nil, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
      Int.cast_zero, Int.cast_neg, Int.cast_ofNat, zero_mul, zero_add, add_zero]
    rw [show 2 * y + -(2 : ℝ) * z = 2 * y - 2 * z by ring, Real.cos_add, Real.cos_sub]
    ring
  · rw [show hessL epsP1_16L 1 2 = [⟨0, 2, -2, 8, 0⟩, ⟨0, 2, 2, -8, 0⟩] by rfl,
      show hessL epsP2_16L 1 2 = [] by rfl]
    simp only [PEps, evalIntTrig, evalMode, List.map_cons, List.map_nil, List.sum_cons,
      List.sum_nil, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons, Int.cast_zero, Int.cast_neg, Int.cast_ofNat, zero_mul,
      zero_add, add_zero]
    rw [show 2 * y + -(2 : ℝ) * z = 2 * y - 2 * z by ring, Real.cos_add, Real.cos_sub]
    ring
  · rw [show hessL epsP1_16L 2 0 = [] by rfl, show hessL epsP2_16L 2 0 = [] by rfl]
    simp only [PEps, evalIntTrig_nil, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons]; ring
  · rw [show hessL epsP1_16L 2 1 = [⟨0, 2, -2, 8, 0⟩, ⟨0, 2, 2, -8, 0⟩] by rfl,
      show hessL epsP2_16L 2 1 = [] by rfl]
    simp only [PEps, evalIntTrig, evalMode, List.map_cons, List.map_nil, List.sum_cons,
      List.sum_nil, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons, Int.cast_zero, Int.cast_neg, Int.cast_ofNat, zero_mul,
      zero_add, add_zero]
    rw [show 2 * y + -(2 : ℝ) * z = 2 * y - 2 * z by ring, Real.cos_add, Real.cos_sub]
    ring
  · rw [show hessL epsP1_16L 2 2 = [⟨0, 2, -2, -8, 0⟩, ⟨0, 2, 2, -8, 0⟩, ⟨0, 0, 2, 32, 0⟩] by rfl,
      show hessL epsP2_16L 2 2 = [⟨0, 0, 4, 16, 0⟩] by rfl]
    simp only [PEps, evalIntTrig, evalMode, List.map_cons, List.map_nil, List.sum_cons,
      List.sum_nil, Matrix.of_apply, Matrix.cons_val_two, Matrix.head_cons,
      Matrix.tail_cons, Int.cast_zero, Int.cast_neg, Int.cast_ofNat, zero_mul, zero_add, add_zero]
    rw [show 2 * y + -(2 : ℝ) * z = 2 * y - 2 * z by ring, Real.cos_add, Real.cos_sub]
    ring

private lemma PEps0_eq_evalIntTrig (ε x y z : ℝ) (i j : Fin 3) :
    (PEps ε x y z - ((PEps ε x y z).trace / 3) • (1 : Mat3)) i j =
      (ε / 48) * evalIntTrig (epsH1L i j) x y z +
      (ε ^ 2 / 48) * evalIntTrig (epsH2L i j) x y z := by
  have htr : (PEps ε x y z).trace =
      (ε / 16) * (evalIntTrig (hessL epsP1_16L 0 0) x y z +
        evalIntTrig (hessL epsP1_16L 1 1) x y z + evalIntTrig (hessL epsP1_16L 2 2) x y z) +
      (ε ^ 2 / 16) * (evalIntTrig (hessL epsP2_16L 0 0) x y z +
        evalIntTrig (hessL epsP2_16L 1 1) x y z + evalIntTrig (hessL epsP2_16L 2 2) x y z) := by
    rw [m3_sum_expand, PEps_eq_evalIntTrig, PEps_eq_evalIntTrig, PEps_eq_evalIntTrig]
    ring
  simp only [Matrix.sub_apply, Matrix.smul_apply, Matrix.one_apply, smul_eq_mul, htr,
    PEps_eq_evalIntTrig]
  simp only [epsH1L, epsH2L, dev3L, evalIntTrig_norm, evalIntTrig_append, evalIntTrig_scale]
  split_ifs <;> simp only [evalIntTrig_nil, evalIntTrig_norm, evalIntTrig_append,
    evalIntTrig_scale] <;> push_cast <;> ring

private lemma witness3_uEps_props :
    (∀ ε x y z : ℝ,
      (∀ i : Fin 3,
        HasDerivAt (fun x' => uEps ε x' y z i) (AEps ε x y z i 0) x ∧
        HasDerivAt (fun y' => uEps ε x y' z i) (AEps ε x y z i 1) y ∧
        HasDerivAt (fun z' => uEps ε x y z' i) (AEps ε x y z i 2) z) ∧
      (AEps ε x y z).trace = 0 ∧
      HasDerivAt (fun x' => pEps ε x' y z) (gradPEps ε x y z 0) x ∧
      HasDerivAt (fun y' => pEps ε x y' z) (gradPEps ε x y z 1) y ∧
      HasDerivAt (fun z' => pEps ε x y z') (gradPEps ε x y z 2) z ∧
      (∀ j : Fin 3,
        HasDerivAt (fun x' => gradPEps ε x' y z j) (PEps ε x y z 0 j) x ∧
        HasDerivAt (fun y' => gradPEps ε x y' z j) (PEps ε x y z 1 j) y ∧
        HasDerivAt (fun z' => gradPEps ε x y z' j) (PEps ε x y z 2 j) z) ∧
      (PEps ε x y z)ᵀ = PEps ε x y z ∧
      (PEps ε x y z).trace = 2 * invQ (AEps ε x y z)) ∧
    (∀ ε : ℝ,
      let Q2_avg := torusAvg (fun x y z => (invQ (AEps ε x y z)) ^ 2)
      let Jdet_avg := torusAvg (fun x y z =>
        ((symPart (AEps ε x y z) * symPart (AEps ε x y z) -
            (hsNormSq (symPart (AEps ε x y z)) / 3) • (1 : Mat3)) *
          (PEps ε x y z - ((PEps ε x y z).trace / 3) • (1 : Mat3))).trace)
      let Kom_avg := torusAvg (fun x y z =>
        quadForm (vortVec (AEps ε x y z))
          (PEps ε x y z - ((PEps ε x y z).trace / 3) • (1 : Mat3)))
      Q2_avg = (3 / 4 : ℝ) * ε ^ 2 + (1 / 4 : ℝ) * ε ^ 4 ∧
      Jdet_avg = -(1 / 24 : ℝ) * ε - (1 / 6 : ℝ) * ε ^ 2 - (7 / 192 : ℝ) * ε ^ 4 ∧
      Kom_avg = (1 / 6 : ℝ) * ε - (4 / 3 : ℝ) * ε ^ 2 - (25 / 48 : ℝ) * ε ^ 4 ∧
      4 * Jdet_avg + Kom_avg = -(8 / 3 : ℝ) * Q2_avg) := by
  have h1 : ∀ ε x y z : ℝ,
      (∀ i : Fin 3,
        HasDerivAt (fun x' => uEps ε x' y z i) (AEps ε x y z i 0) x ∧
        HasDerivAt (fun y' => uEps ε x y' z i) (AEps ε x y z i 1) y ∧
        HasDerivAt (fun z' => uEps ε x y z' i) (AEps ε x y z i 2) z) ∧
      (AEps ε x y z).trace = 0 ∧
      HasDerivAt (fun x' => pEps ε x' y z) (gradPEps ε x y z 0) x ∧
      HasDerivAt (fun y' => pEps ε x y' z) (gradPEps ε x y z 1) y ∧
      HasDerivAt (fun z' => pEps ε x y z') (gradPEps ε x y z 2) z ∧
      (∀ j : Fin 3,
        HasDerivAt (fun x' => gradPEps ε x' y z j) (PEps ε x y z 0 j) x ∧
        HasDerivAt (fun y' => gradPEps ε x y' z j) (PEps ε x y z 1 j) y ∧
        HasDerivAt (fun z' => gradPEps ε x y z' j) (PEps ε x y z 2 j) z) ∧
      (PEps ε x y z)ᵀ = PEps ε x y z ∧
      (PEps ε x y z).trace = 2 * invQ (AEps ε x y z) := by
    intro ε x y z
    have h2y : HasDerivAt (fun y' : ℝ => 2 * y') 2 y :=
      ((hasDerivAt_id' y).const_mul (2 : ℝ)).congr_deriv (mul_one _)
    have h2z : HasDerivAt (fun z' : ℝ => 2 * z') 2 z :=
      ((hasDerivAt_id' z).const_mul (2 : ℝ)).congr_deriv (mul_one _)
    have h4z : HasDerivAt (fun z' : ℝ => 4 * z') 4 z :=
      ((hasDerivAt_id' z).const_mul (4 : ℝ)).congr_deriv (mul_one _)
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro i
      rcases fin3_cases i with rfl | rfl | rfl
      · exact ⟨hasDerivAt_const x (Real.cos z), hasDerivAt_const y (Real.cos z), Real.hasDerivAt_cos z⟩
      · refine ⟨hasDerivAt_const x (ε * Real.sin y * Real.sin (2 * z)), ?_, ?_⟩
        · exact (((Real.hasDerivAt_sin y).const_mul ε).mul_const (Real.sin (2 * z))).congr_deriv (by
            simp only [AEps, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one])
        · exact ((h2z.sin).const_mul (ε * Real.sin y)).congr_deriv (by
            simp only [AEps, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
              Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]; ring)
      · refine ⟨hasDerivAt_const x (Real.cos y + (1 / 2 : ℝ) * ε * Real.cos y * Real.cos (2 * z)), ?_, ?_⟩
        · exact ((Real.hasDerivAt_cos y).fun_add
            (((Real.hasDerivAt_cos y).const_mul ((1 / 2 : ℝ) * ε)).mul_const (Real.cos (2 * z)))).congr_deriv (by
            simp only [AEps, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
              Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]; ring)
        · exact ((hasDerivAt_const z (Real.cos y)).fun_add
            ((h2z.cos).const_mul ((1 / 2 : ℝ) * ε * Real.cos y))).congr_deriv (by
            simp only [AEps, Matrix.of_apply, Matrix.cons_val_two,
              Matrix.head_cons, Matrix.tail_cons]; ring)
    · simp only [AEps, m3_sum_expand, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, Fin.isValue]; ring
    · exact hasDerivAt_const x (pEps ε x y z)
    · exact ((((hasDerivAt_const y (-(1 / 2 : ℝ) * ε * Real.cos (2 * z))).fun_add
          (((h2y.cos).const_mul ((1 / 4 : ℝ) * ε)).mul_const (Real.cos (2 * z)))).fun_sub
          (hasDerivAt_const y ((1 / 16 : ℝ) * ε ^ 2 * Real.cos (4 * z)))).fun_add
          ((h2y.cos).const_mul ((1 / 4 : ℝ) * ε ^ 2))).congr_deriv (by
        simp only [gradPEps, Matrix.cons_val_zero, Matrix.cons_val_one]; ring)
    · exact ((((h2z.cos.const_mul (-(1 / 2 : ℝ) * ε)).fun_add
          ((h2z.cos).const_mul ((1 / 4 : ℝ) * ε * Real.cos (2 * y)))).fun_sub
          ((h4z.cos).const_mul ((1 / 16 : ℝ) * ε ^ 2))).fun_add
          (hasDerivAt_const z ((1 / 4 : ℝ) * ε ^ 2 * Real.cos (2 * y)))).congr_deriv (by
        simp only [gradPEps, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]; ring)
    · intro j
      rcases fin3_cases j with rfl | rfl | rfl
      · exact ⟨hasDerivAt_const x (0 : ℝ), hasDerivAt_const y (0 : ℝ), hasDerivAt_const z (0 : ℝ)⟩
      · refine ⟨hasDerivAt_const x (gradPEps ε x y z 1), ?_, ?_⟩
        · exact ((((h2y.sin).const_mul (-(1 / 2 : ℝ) * ε)).mul_const (Real.cos (2 * z))).fun_sub
              ((h2y.sin).const_mul ((1 / 2 : ℝ) * ε ^ 2))).congr_deriv (by
            simp only [PEps, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one]; ring)
        · exact (((h2z.cos).const_mul (-(1 / 2 : ℝ) * ε * Real.sin (2 * y))).fun_sub
              (hasDerivAt_const z ((1 / 2 : ℝ) * ε ^ 2 * Real.sin (2 * y)))).congr_deriv (by
            simp only [PEps, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
              Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]; ring)
      · refine ⟨hasDerivAt_const x (gradPEps ε x y z 2), ?_, ?_⟩
        · exact (((hasDerivAt_const y (ε * Real.sin (2 * z))).fun_sub
              (((h2y.cos).const_mul ((1 / 2 : ℝ) * ε)).mul_const (Real.sin (2 * z)))).fun_add
              (hasDerivAt_const y ((1 / 4 : ℝ) * ε ^ 2 * Real.sin (4 * z)))).congr_deriv (by
            simp only [PEps, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
              Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]; ring)
        · exact ((((h2z.sin).const_mul ε).fun_sub
              ((h2z.sin).const_mul ((1 / 2 : ℝ) * ε * Real.cos (2 * y)))).fun_add
              ((h4z.sin).const_mul ((1 / 4 : ℝ) * ε ^ 2))).congr_deriv (by
            simp only [PEps, Matrix.of_apply, Matrix.cons_val_two,
              Matrix.head_cons, Matrix.tail_cons]; ring)
    · apply mat3_ext' <;>
        simp only [PEps, Matrix.transpose_apply, Matrix.of_apply, Matrix.cons_val_zero,
          Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, Fin.isValue]
    · simp only [PEps, AEps, invQ, Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.of_apply,
        Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons, Fin.isValue]
      have h4z_eq : Real.cos (4 * z) = Real.cos (2 * (2 * z)) := by ring_nf
      rw [h4z_eq, Real.cos_two_mul (2 * z), Real.cos_two_mul y]
      have hsy : Real.sin y ^ 2 = 1 - Real.cos y ^ 2 := by linarith only [Real.sin_sq_add_cos_sq y]
      have hs2z : Real.sin (z * 2) ^ 2 = 1 - Real.cos (z * 2) ^ 2 := by
        linarith only [Real.sin_sq_add_cos_sq (z * 2)]
      ring_nf
      simp only [hsy, hs2z]
      ring
  refine ⟨h1, ?_⟩
  intro ε
  dsimp only
  -- 1. Q2_avg = (3/4)*ε² + (1/4)*ε⁴
  have hQ_pt : ∀ x y z : ℝ, invQ (AEps ε x y z) =
      (ε / 64) * evalIntTrig epsQ1_64L x y z + (ε ^ 2 / 64) * evalIntTrig epsQ2_64L x y z := by
    intro x y z
    have hA0sq : ∑ i : Fin 3, ∑ j : Fin 3,
        evalIntTrig (epsA0L i j) x y z * evalIntTrig (epsA0L j i) x y z = 0 := by
      have h0 : intTrigNorm (
        intTrigMul2 (epsA0L 0 0) (epsA0L 0 0) ++ intTrigMul2 (epsA0L 0 1) (epsA0L 1 0) ++
        intTrigMul2 (epsA0L 0 2) (epsA0L 2 0) ++ intTrigMul2 (epsA0L 1 0) (epsA0L 0 1) ++
        intTrigMul2 (epsA0L 1 1) (epsA0L 1 1) ++ intTrigMul2 (epsA0L 1 2) (epsA0L 2 1) ++
        intTrigMul2 (epsA0L 2 0) (epsA0L 0 2) ++ intTrigMul2 (epsA0L 2 1) (epsA0L 1 2) ++
        intTrigMul2 (epsA0L 2 2) (epsA0L 2 2)) = [] := by rfl
      have hz0 := evalIntTrig_eq_zero_of_norm_nil h0 x y z
      simp only [evalIntTrig_append, evalIntTrig_mul2] at hz0
      simp only [Fin.sum_univ_three]
      linarith only [hz0]
    have hQdef : invQ (AEps ε x y z) =
        -(1 / 2 : ℝ) * ∑ i : Fin 3, ∑ j : Fin 3, AEps ε x y z i j * AEps ε x y z j i := by
      simp only [invQ, Matrix.trace, Matrix.diag, Matrix.mul_apply]
    rw [hQdef]
    simp_rw [AEps_eq_evalIntTrig]
    simp only [epsQ1_64L, epsQ2_64L, evalIntTrig_norm, evalIntTrig_scale, evalIntTrig_append,
      evalIntTrig_mul2, Fin.sum_univ_three] at hA0sq ⊢
    push_cast
    linarith only [hA0sq]
  have hQ2_avg : torusAvg (fun x y z => (invQ (AEps ε x y z)) ^ 2) =
      (3 / 4 : ℝ) * ε ^ 2 + (1 / 4 : ℝ) * ε ^ 4 := by
    have hpt : ∀ x y z : ℝ, (invQ (AEps ε x y z)) ^ 2 =
        (ε ^ 2 / 8192) * evalIntTrig (intTrigMul2 epsQ1_64L epsQ1_64L) x y z +
        (ε ^ 3 / 4096) * evalIntTrig (intTrigMul2 epsQ1_64L epsQ2_64L) x y z +
        (ε ^ 4 / 8192) * evalIntTrig (intTrigMul2 epsQ2_64L epsQ2_64L) x y z +
        0 * evalIntTrig [] x y z := by
      intro x y z
      rw [hQ_pt, evalIntTrig_mul2, evalIntTrig_mul2, evalIntTrig_mul2, evalIntTrig_nil]
      ring
    simp_rw [hpt]
    rw [torusAvg_lin4, intTrigConst_mul2, intTrigConst_mul2, intTrigConst_mul2,
      eps_Q2_c11, eps_Q2_c12, eps_Q2_c22]
    norm_num; ring
  -- 2. Jdet_avg = -(1/24)*ε - (1/6)*ε² - (7/192)*ε⁴
  have hS_pt : ∀ x y z : ℝ, ∀ i j : Fin 3,
      symPart (AEps ε x y z) i j =
        (1 / 8 : ℝ) * evalIntTrig (epsS0_8L i j) x y z +
        (ε / 8) * evalIntTrig (epsSv_8L i j) x y z := by
    intro x y z i j
    simp only [symPart, Matrix.add_apply, Matrix.smul_apply, Matrix.transpose_apply, smul_eq_mul,
      AEps_eq_evalIntTrig, epsS0_8L, epsSv_8L, evalIntTrig_norm, evalIntTrig_scale,
      evalIntTrig_append]
    push_cast; ring
  have hS2_pt : ∀ x y z : ℝ, ∀ i j : Fin 3,
      (symPart (AEps ε x y z) * symPart (AEps ε x y z)) i j =
        (1 / 128 : ℝ) * evalIntTrig (epsS2_0L i j) x y z +
        (ε / 128) * evalIntTrig (epsS2_1L i j) x y z +
        (ε ^ 2 / 128) * evalIntTrig (epsS2_2L i j) x y z := by
    intro x y z i j
    simp only [Matrix.mul_apply, Fin.sum_univ_three, hS_pt, epsS2_0L, epsS2_1L, epsS2_2L,
      matMul2L, evalIntTrig_norm, evalIntTrig_append, evalIntTrig_mul2]
    ring
  have hS20_pt : ∀ x y z : ℝ, ∀ i j : Fin 3,
      (symPart (AEps ε x y z) * symPart (AEps ε x y z) -
          (hsNormSq (symPart (AEps ε x y z)) / 3) • (1 : Mat3)) i j =
        (1 / 384 : ℝ) * evalIntTrig (epsD0L i j) x y z +
        (ε / 384) * evalIntTrig (epsD1L i j) x y z +
        (ε ^ 2 / 384) * evalIntTrig (epsD2L i j) x y z := by
    intro x y z i j
    have hhs_eq : hsNormSq (symPart (AEps ε x y z)) =
        (symPart (AEps ε x y z) * symPart (AEps ε x y z)).trace := by
      rw [hsNormSq_expand]
      simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply, symPart, Matrix.add_apply,
        Matrix.smul_apply, Matrix.transpose_apply, smul_eq_mul, Fin.sum_univ_three, Fin.isValue]
      ring
    rw [hhs_eq, m3_sum_expand]
    simp only [Matrix.sub_apply, Matrix.smul_apply, Matrix.one_apply, smul_eq_mul, hS2_pt,
      epsD0L, epsD1L, epsD2L, dev3L, evalIntTrig_norm, evalIntTrig_append, evalIntTrig_scale]
    split_ifs <;> simp only [evalIntTrig_nil, evalIntTrig_norm, evalIntTrig_append,
      evalIntTrig_scale] <;> push_cast <;> ring
  have hJdet_avg : torusAvg (fun x y z =>
      ((symPart (AEps ε x y z) * symPart (AEps ε x y z) -
          (hsNormSq (symPart (AEps ε x y z)) / 3) • (1 : Mat3)) *
        (PEps ε x y z - ((PEps ε x y z).trace / 3) • (1 : Mat3))).trace) =
      -(1 / 24 : ℝ) * ε - (1 / 6 : ℝ) * ε ^ 2 - (7 / 192 : ℝ) * ε ^ 4 := by
    have hpt : ∀ x y z : ℝ,
        ((symPart (AEps ε x y z) * symPart (AEps ε x y z) -
            (hsNormSq (symPart (AEps ε x y z)) / 3) • (1 : Mat3)) *
          (PEps ε x y z - ((PEps ε x y z).trace / 3) • (1 : Mat3))).trace =
        (ε / 36864) * evalIntTrig epsJ1L x y z +
        (ε ^ 2 / 36864) * evalIntTrig epsJ2L x y z +
        (ε ^ 3 / 36864) * evalIntTrig epsJ3L x y z +
        (ε ^ 4 / 36864) * evalIntTrig epsJ4L x y z := by
      intro x y z
      set S2₀ : Mat3 := symPart (AEps ε x y z) * symPart (AEps ε x y z) -
          (hsNormSq (symPart (AEps ε x y z)) / 3) • (1 : Mat3)
      set P₀ : Mat3 := PEps ε x y z - ((PEps ε x y z).trace / 3) • (1 : Mat3)
      have hP0sym : ∀ i j : Fin 3, P₀ j i = P₀ i j := by
        intro i j
        have hs := (h1 ε x y z).2.2.2.2.2.2.1
        have he := congr_fun (congr_fun hs i) j
        simp only [Matrix.transpose_apply] at he
        dsimp only [P₀]
        simp only [Matrix.sub_apply, Matrix.smul_apply, Matrix.one_apply, smul_eq_mul, he, eq_comm]
      have htr_sym : (S2₀ * P₀).trace = ∑ i : Fin 3, ∑ j : Fin 3, S2₀ i j * P₀ i j := by
        simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply]
        congr 1; funext i; congr 1; funext j; rw [hP0sym i j]
      rw [htr_sym]
      dsimp only [S2₀, P₀]
      simp_rw [hS20_pt, PEps0_eq_evalIntTrig]
      simp only [Fin.sum_univ_three, epsJ1L, epsJ2L, epsJ3L, epsJ4L, evalIntTrig_norm,
        evalIntTrig_append, evalIntTrig_mul2]
      ring
    simp_rw [hpt]
    rw [torusAvg_lin4, epsJ1L_const, epsJ2L_const, epsJ3L_const, epsJ4L_const]
    norm_num; ring
  -- 3. Kom_avg = (1/6)*ε - (4/3)*ε² - (25/48)*ε⁴
  have hOm_pt : ∀ x y z : ℝ, ∀ i : Fin 3,
      vortVec (AEps ε x y z) i =
        (1 / 4 : ℝ) * evalIntTrig (epsOm0_4L i) x y z +
        (ε / 4) * evalIntTrig (epsOmv_4L i) x y z := by
    intro x y z i
    rcases fin3_cases i with rfl | rfl | rfl <;>
      (simp only [vortVec, AEps_eq_evalIntTrig, epsOm0_4L, epsOmv_4L, evalIntTrig_norm,
        evalIntTrig_scale, evalIntTrig_append, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
       push_cast; ring)
  have hKom_avg : torusAvg (fun x y z =>
      quadForm (vortVec (AEps ε x y z))
        (PEps ε x y z - ((PEps ε x y z).trace / 3) • (1 : Mat3))) =
      (1 / 6 : ℝ) * ε - (4 / 3 : ℝ) * ε ^ 2 - (25 / 48 : ℝ) * ε ^ 4 := by
    have hpt : ∀ x y z : ℝ,
        quadForm (vortVec (AEps ε x y z))
          (PEps ε x y z - ((PEps ε x y z).trace / 3) • (1 : Mat3)) =
        (ε / 3072) * evalIntTrig epsK1L x y z +
        (ε ^ 2 / 3072) * evalIntTrig epsK2L x y z +
        (ε ^ 3 / 3072) * evalIntTrig epsK3L x y z +
        (ε ^ 4 / 3072) * evalIntTrig epsK4L x y z := by
      intro x y z
      have hWW : ∀ i j : Fin 3,
          vortVec (AEps ε x y z) i * vortVec (AEps ε x y z) j =
            (1 / 32 : ℝ) * evalIntTrig (epsW0L i j) x y z +
            (ε / 32) * evalIntTrig (epsW1L i j) x y z +
            (ε ^ 2 / 32) * evalIntTrig (epsW2L i j) x y z := by
        intro i j
        rw [hOm_pt, hOm_pt]
        simp only [epsW0L, epsW1L, epsW2L, evalIntTrig_norm, evalIntTrig_append, evalIntTrig_mul2]
        ring
      have hq : quadForm (vortVec (AEps ε x y z))
            (PEps ε x y z - ((PEps ε x y z).trace / 3) • (1 : Mat3)) =
          ∑ i : Fin 3, ∑ j : Fin 3,
            (vortVec (AEps ε x y z) i * vortVec (AEps ε x y z) j) *
              (PEps ε x y z - ((PEps ε x y z).trace / 3) • (1 : Mat3)) i j := by
        simp only [quadForm]
        congr 1; funext i; congr 1; funext j; ring
      rw [hq]
      simp only [Fin.sum_univ_three]
      simp_rw [hWW, PEps0_eq_evalIntTrig]
      simp only [epsK1L, epsK2L, epsK3L, epsK4L, evalIntTrig_norm, evalIntTrig_append,
        evalIntTrig_mul2]
      ring
    simp_rw [hpt]
    rw [torusAvg_lin4, epsK1L_const, epsK2L_const, epsK3L_const, epsK4L_const]
    norm_num; ring
  refine ⟨hQ2_avg, hJdet_avg, hKom_avg, ?_⟩
  rw [hQ2_avg, hJdet_avg, hKom_avg]
  ring

/-- **Theorem 62 (Exact Closed-Form Indefiniteness Witnesses for All Weighted Pressure-Hessian Integrals):**
1. **(i) Oddness & Resonant Triad Witness (`I_p`, `I_4`):**
   - For every `p : ℝ` and `A, P : Mat3`, `invQ (-A) = invQ A` and
     `I_p(-A, P) = -I_p(A, P)` (exact velocity-reversal oddness).
   - The `HasDerivAt`-certified divergence-free 3-mode resonant triad `uTri` with exact pressure
     `pTri` (`Δ pTri = 2 Q(uTri)`) attains exact torus averages `⟨I_4(uTri)⟩ = -25/8 < 0` and
     `⟨I_4(-uTri)⟩ = +25/8 > 0`.
2. **(ii) Exact Negative `⟨ωᵀ Π ω⟩ < 0` Witness (3-Mode 2.5D Flow `u25d`):**
   - For every `ε : ℝ`, `u25d ε` is `HasDerivAt`-certified divergence-free with exact pressure
     `p25d = (1/4)(cos(2x) + cos(2y))` (`Δ p25d = 2 Q(u25d ε)`) and attains exact torus averages
     `⟨ωᵀ Π ω⟩ = -ε² / 4`, `⟨|S ω|²⟩ = ε² / 4`, and `⟨|S ω|² - ωᵀ Π ω⟩ = ε² / 2`
     (strictly accelerating `Ω̈_Euler = 2 ∫ |S ω|² > 0` for every `ε ≠ 0`).
3. **(iii) Exact Sign-Changing & Unbounded `J_det / ⟨Q²⟩` and `K_om / ⟨Q²⟩` Witness (`uEps`):**
   - For every `ε : ℝ`, `uEps ε` is `HasDerivAt`-certified divergence-free with exact 4-term
     pressure `pEps ε` (`Δ pEps = 2 Q(uEps ε)`), attaining exact torus averages
     `⟨Q²⟩ = (3/4) ε² + (1/4) ε⁴`,
     `⟨J_det⟩ = -(1/24) ε - (1/6) ε² - (7/192) ε⁴`,
     `⟨K_om⟩ = (1/6) ε - (4/3) ε² - (25/48) ε⁴`,
     directly confirming Theorem 61 (`4 ⟨J_det⟩ + ⟨K_om⟩ = -(8/3) ⟨Q²⟩`).
   - Both `⟨J_det⟩` and `⟨K_om⟩` attain both strict signs (`⟨J_det⟩(-1/10) > 0 > ⟨J_det⟩(1)` and
     `⟨K_om⟩(1/20) > 0 > ⟨K_om⟩(1)`), and both normalized ratios `⟨J_det⟩ / ⟨Q²⟩` and
     `⟨K_om⟩ / ⟨Q²⟩` are unbounded above and below as `ε → 0`. -/
theorem weighted_pressure_hessian_indefiniteness_witnesses :
    -- (i) Pointwise oddness & resonant triad witness
    ((∀ (p : ℝ) (A P : Mat3),
        let P₀ := P - (P.trace / 3) • (1 : Mat3)
        invQ (-A) = invQ A ∧
        (hsNormSq (symPart (-A))) ^ ((p - 2) / 2) * (symPart (-A) * P₀).trace =
          -((hsNormSq (symPart A)) ^ ((p - 2) / 2) * (symPart A * P₀).trace)) ∧
      (∀ x y z : ℝ,
        (∀ i : Fin 3,
          HasDerivAt (fun x' => uTri x' y z i) (ATri x y z i 0) x ∧
          HasDerivAt (fun y' => uTri x y' z i) (ATri x y z i 1) y ∧
          HasDerivAt (fun z' => uTri x y z' i) (ATri x y z i 2) z) ∧
        (ATri x y z).trace = 0 ∧
        HasDerivAt (fun x' => pTri x' y z) (gradPTri x y z 0) x ∧
        HasDerivAt (fun y' => pTri x y' z) (gradPTri x y z 1) y ∧
        HasDerivAt (fun z' => pTri x y z') (gradPTri x y z 2) z ∧
        (∀ j : Fin 3,
          HasDerivAt (fun x' => gradPTri x' y z j) (PTri x y z 0 j) x ∧
          HasDerivAt (fun y' => gradPTri x y' z j) (PTri x y z 1 j) y ∧
          HasDerivAt (fun z' => gradPTri x y z' j) (PTri x y z 2 j) z) ∧
        (PTri x y z)ᵀ = PTri x y z ∧
        (PTri x y z).trace = 2 * invQ (ATri x y z)) ∧
      torusAvg (fun x y z =>
        hsNormSq (symPart (ATri x y z)) *
          (symPart (ATri x y z) * (PTri x y z - ((PTri x y z).trace / 3) • (1 : Mat3))).trace) =
        -(25 / 8 : ℝ) ∧
      torusAvg (fun x y z =>
        hsNormSq (symPart (-ATri x y z)) *
          (symPart (-ATri x y z) * (PTri x y z - ((PTri x y z).trace / 3) • (1 : Mat3))).trace) =
        25 / 8) ∧
    -- (ii) 3-mode 2.5D negative ⟨ωᵀ Π ω⟩ witness
    (∀ ε : ℝ,
      (∀ x y z : ℝ,
        (∀ i : Fin 3,
          HasDerivAt (fun x' => u25d ε x' y z i) (A25d ε x y z i 0) x ∧
          HasDerivAt (fun y' => u25d ε x y' z i) (A25d ε x y z i 1) y ∧
          HasDerivAt (fun z' => u25d ε x y z' i) (A25d ε x y z i 2) z) ∧
        (A25d ε x y z).trace = 0 ∧
        HasDerivAt (fun x' => p25d x' y z) (gradP25d x y z 0) x ∧
        HasDerivAt (fun y' => p25d x y' z) (gradP25d x y z 1) y ∧
        HasDerivAt (fun z' => p25d x y z') (gradP25d x y z 2) z ∧
        (∀ j : Fin 3,
          HasDerivAt (fun x' => gradP25d x' y z j) (P25d x y z 0 j) x ∧
          HasDerivAt (fun y' => gradP25d x y' z j) (P25d x y z 1 j) y ∧
          HasDerivAt (fun z' => gradP25d x y z' j) (P25d x y z 2 j) z) ∧
        (P25d x y z)ᵀ = P25d x y z ∧
        (P25d x y z).trace = 2 * invQ (A25d ε x y z)) ∧
      torusAvg (fun x y z => quadForm (vortVec (A25d ε x y z)) (P25d x y z)) = -(ε ^ 2) / 4 ∧
      torusAvg (fun x y z => vecSqNorm (symPart (A25d ε x y z) *ᵥ vortVec (A25d ε x y z))) = ε ^ 2 / 4 ∧
      torusAvg (fun x y z =>
        vecSqNorm (symPart (A25d ε x y z) *ᵥ vortVec (A25d ε x y z)) -
          quadForm (vortVec (A25d ε x y z)) (P25d x y z)) = ε ^ 2 / 2) ∧
    -- (iii) Sign-changing & unbounded J_det / ⟨Q²⟩ and K_om / ⟨Q²⟩ witness
    ((∀ ε x y z : ℝ,
        (∀ i : Fin 3,
          HasDerivAt (fun x' => uEps ε x' y z i) (AEps ε x y z i 0) x ∧
          HasDerivAt (fun y' => uEps ε x y' z i) (AEps ε x y z i 1) y ∧
          HasDerivAt (fun z' => uEps ε x y z' i) (AEps ε x y z i 2) z) ∧
        (AEps ε x y z).trace = 0 ∧
        HasDerivAt (fun x' => pEps ε x' y z) (gradPEps ε x y z 0) x ∧
        HasDerivAt (fun y' => pEps ε x y' z) (gradPEps ε x y z 1) y ∧
        HasDerivAt (fun z' => pEps ε x y z') (gradPEps ε x y z 2) z ∧
        (∀ j : Fin 3,
          HasDerivAt (fun x' => gradPEps ε x' y z j) (PEps ε x y z 0 j) x ∧
          HasDerivAt (fun y' => gradPEps ε x y' z j) (PEps ε x y z 1 j) y ∧
          HasDerivAt (fun z' => gradPEps ε x y z' j) (PEps ε x y z 2 j) z) ∧
        (PEps ε x y z)ᵀ = PEps ε x y z ∧
        (PEps ε x y z).trace = 2 * invQ (AEps ε x y z)) ∧
      let Q2_avg := fun ε => torusAvg (fun x y z => (invQ (AEps ε x y z)) ^ 2)
      let Jdet_avg := fun ε => torusAvg (fun x y z =>
        ((symPart (AEps ε x y z) * symPart (AEps ε x y z) -
            (hsNormSq (symPart (AEps ε x y z)) / 3) • (1 : Mat3)) *
          (PEps ε x y z - ((PEps ε x y z).trace / 3) • (1 : Mat3))).trace)
      let Kom_avg := fun ε => torusAvg (fun x y z =>
        quadForm (vortVec (AEps ε x y z))
          (PEps ε x y z - ((PEps ε x y z).trace / 3) • (1 : Mat3)))
      (∀ ε : ℝ,
        Q2_avg ε = (3 / 4 : ℝ) * ε ^ 2 + (1 / 4 : ℝ) * ε ^ 4 ∧
        Jdet_avg ε = -(1 / 24 : ℝ) * ε - (1 / 6 : ℝ) * ε ^ 2 - (7 / 192 : ℝ) * ε ^ 4 ∧
        Kom_avg ε = (1 / 6 : ℝ) * ε - (4 / 3 : ℝ) * ε ^ 2 - (25 / 48 : ℝ) * ε ^ 4 ∧
        4 * Jdet_avg ε + Kom_avg ε = -(8 / 3 : ℝ) * Q2_avg ε) ∧
      (0 < Jdet_avg (-(1 / 10 : ℝ)) ∧ Jdet_avg 1 < 0) ∧
      (0 < Kom_avg (1 / 20 : ℝ) ∧ Kom_avg 1 < 0) ∧
      (∀ B : ℝ,
        (∃ ε : ℝ, ε ≠ 0 ∧ B < Jdet_avg ε / Q2_avg ε) ∧
        (∃ ε : ℝ, ε ≠ 0 ∧ Jdet_avg ε / Q2_avg ε < -B) ∧
        (∃ ε : ℝ, ε ≠ 0 ∧ B < Kom_avg ε / Q2_avg ε) ∧
        (∃ ε : ℝ, ε ≠ 0 ∧ Kom_avg ε / Q2_avg ε < -B))) := by
  refine ⟨⟨?_, witness1_uTri_props.1, witness1_uTri_props.2.1, witness1_uTri_props.2.2⟩,
    witness2_u25d_props, ⟨witness3_uEps_props.1, witness3_uEps_props.2, ?_, ?_, ?_⟩⟩
  · -- Part (i) pointwise oddness
    intro p A P
    dsimp only
    have hQ : invQ (-A) = invQ A := by
      simp only [invQ, Matrix.neg_mul, Matrix.mul_neg, neg_neg]
    have hS : symPart (-A) = -(symPart A) := by
      apply mat3_ext' <;>
        simp only [symPart, Matrix.neg_apply, Matrix.add_apply, Matrix.smul_apply,
          Matrix.transpose_apply, smul_eq_mul, Fin.isValue] <;> ring
    have hhs : hsNormSq (-(symPart A)) = hsNormSq (symPart A) := by
      simp only [hsNormSq_expand, Matrix.neg_apply, neg_sq]
    refine ⟨hQ, ?_⟩
    rw [hS, hhs, Matrix.neg_mul, Matrix.trace_neg]
    ring
  · -- Part (iii) strict signs of Jdet_avg
    have hneg := (witness3_uEps_props.2 (-(1 / 10 : ℝ))).2.1
    have hpos := (witness3_uEps_props.2 1).2.1
    dsimp only
    rw [hneg, hpos]
    constructor <;> norm_num
  · -- Part (iii) strict signs of Kom_avg
    have hpos := (witness3_uEps_props.2 (1 / 20 : ℝ)).2.2.1
    have hneg := (witness3_uEps_props.2 1).2.2.1
    dsimp only
    rw [hpos, hneg]
    constructor <;> norm_num
  · -- Part (iii) unboundedness of Jdet_avg / Q2_avg and Kom_avg / Q2_avg
    intro B
    dsimp only
    set M : ℝ := max B 0 + 1
    have hM1 : 1 ≤ M := by dsimp only [M]; linarith only [le_max_right B 0]
    have hMB : B < M := by dsimp only [M]; linarith only [le_max_left B 0]
    have hMp : 0 < M := by linarith only [hM1]
    refine ⟨?_, ?_, ?_, ?_⟩
    · -- Jdet / Q2 > B at ε = -1 / (40 * M)
      set ε : ℝ := -(1 / (40 * M))
      have hε_neg : ε < 0 := neg_lt_zero.mpr (by positivity)
      have hε_ne : ε ≠ 0 := ne_of_lt hε_neg
      have hε_abs : -ε ≤ 1 / 40 := by
        dsimp only [ε]
        have h1 : 1 / (40 * M) ≤ 1 / 40 := by
          rw [div_le_div_iff₀ (by positivity) (by norm_num)]
          linarith only [hM1]
        linarith only [h1]
      have hQ := (witness3_uEps_props.2 ε).1
      have hJ := (witness3_uEps_props.2 ε).2.1
      refine ⟨ε, hε_ne, ?_⟩
      rw [hQ, hJ]
      have hQpos : 0 < (3 / 4 : ℝ) * ε ^ 2 + (1 / 4 : ℝ) * ε ^ 4 := by positivity
      rw [lt_div_iff₀ hQpos]
      have hε2 : ε ^ 2 ≤ 1 / 1600 := by nlinarith only [hε_neg, hε_abs]
      have hQle : (3 / 4 : ℝ) * ε ^ 2 + (1 / 4 : ℝ) * ε ^ 4 ≤ ε ^ 2 := by nlinarith only [hε2, sq_nonneg ε]
      have hJge : (1 / 40 : ℝ) * (-ε) ≤ -(1 / 24 : ℝ) * ε - (1 / 6 : ℝ) * ε ^ 2 - (7 / 192 : ℝ) * ε ^ 4 := by
        have h3 : ε ^ 4 ≤ (1 / 1600 : ℝ) * ε ^ 2 := by nlinarith only [hε2, sq_nonneg ε]
        nlinarith only [hε_neg, hε_abs, h3]
      have hMeps : M * ε ^ 2 = (1 / 40 : ℝ) * (-ε) := by
        dsimp only [ε]; field_simp [ne_of_gt hMp]
      nlinarith only [hMB, hQpos, hQle, hJge, hMeps, hMp]
    · -- Jdet / Q2 < -B at ε = +1 / (40 * M)
      set ε : ℝ := 1 / (40 * M)
      have hε_pos : 0 < ε := by positivity
      have hε_ne : ε ≠ 0 := ne_of_gt hε_pos
      have hε_le : ε ≤ 1 / 40 := by
        dsimp only [ε]
        rw [div_le_div_iff₀ (by positivity) (by norm_num)]
        linarith only [hM1]
      have hQ := (witness3_uEps_props.2 ε).1
      have hJ := (witness3_uEps_props.2 ε).2.1
      refine ⟨ε, hε_ne, ?_⟩
      rw [hQ, hJ]
      have hQpos : 0 < (3 / 4 : ℝ) * ε ^ 2 + (1 / 4 : ℝ) * ε ^ 4 := by positivity
      rw [div_lt_iff₀ hQpos]
      have hε2 : ε ^ 2 ≤ 1 / 1600 := by nlinarith only [hε_pos, hε_le]
      have hQle : (3 / 4 : ℝ) * ε ^ 2 + (1 / 4 : ℝ) * ε ^ 4 ≤ ε ^ 2 := by nlinarith only [hε2, sq_nonneg ε]
      have hJle : -(1 / 24 : ℝ) * ε - (1 / 6 : ℝ) * ε ^ 2 - (7 / 192 : ℝ) * ε ^ 4 ≤ -(1 / 40 : ℝ) * ε := by
        have h4 : 0 ≤ ε ^ 4 := by positivity
        nlinarith only [hε_pos, sq_nonneg ε, h4]
      have hMeps : M * ε ^ 2 = (1 / 40 : ℝ) * ε := by
        dsimp only [ε]; field_simp [ne_of_gt hMp]
      nlinarith only [hMB, hQpos, hQle, hJle, hMeps, hMp]
    · -- Kom / Q2 > B at ε = +1 / (16 * M)
      set ε : ℝ := 1 / (16 * M)
      have hε_pos : 0 < ε := by positivity
      have hε_ne : ε ≠ 0 := ne_of_gt hε_pos
      have hε_le : ε ≤ 1 / 16 := by
        dsimp only [ε]
        rw [div_le_div_iff₀ (by positivity) (by norm_num)]
        linarith only [hM1]
      have hQ := (witness3_uEps_props.2 ε).1
      have hK := (witness3_uEps_props.2 ε).2.2.1
      refine ⟨ε, hε_ne, ?_⟩
      rw [hQ, hK]
      have hQpos : 0 < (3 / 4 : ℝ) * ε ^ 2 + (1 / 4 : ℝ) * ε ^ 4 := by positivity
      rw [lt_div_iff₀ hQpos]
      have hε2 : ε ^ 2 ≤ 1 / 256 := by nlinarith only [hε_pos, hε_le]
      have hQle : (3 / 4 : ℝ) * ε ^ 2 + (1 / 4 : ℝ) * ε ^ 4 ≤ ε ^ 2 := by nlinarith only [hε2, sq_nonneg ε]
      have hKge : (1 / 16 : ℝ) * ε ≤ (1 / 6 : ℝ) * ε - (4 / 3 : ℝ) * ε ^ 2 - (25 / 48 : ℝ) * ε ^ 4 := by
        have h4 : ε ^ 4 ≤ (1 / 256 : ℝ) * ε ^ 2 := by nlinarith only [hε2, sq_nonneg ε]
        nlinarith only [hε_pos, hε_le, h4]
      have hMeps : M * ε ^ 2 = (1 / 16 : ℝ) * ε := by
        dsimp only [ε]; field_simp [ne_of_gt hMp]
      nlinarith only [hMB, hQpos, hQle, hKge, hMeps, hMp]
    · -- Kom / Q2 < -B at ε = -1 / (16 * M)
      set ε : ℝ := -(1 / (16 * M))
      have hε_neg : ε < 0 := neg_lt_zero.mpr (by positivity)
      have hε_ne : ε ≠ 0 := ne_of_lt hε_neg
      have hε_abs : -ε ≤ 1 / 16 := by
        dsimp only [ε]
        have h1 : 1 / (16 * M) ≤ 1 / 16 := by
          rw [div_le_div_iff₀ (by positivity) (by norm_num)]
          linarith only [hM1]
        linarith only [h1]
      have hQ := (witness3_uEps_props.2 ε).1
      have hK := (witness3_uEps_props.2 ε).2.2.1
      refine ⟨ε, hε_ne, ?_⟩
      rw [hQ, hK]
      have hQpos : 0 < (3 / 4 : ℝ) * ε ^ 2 + (1 / 4 : ℝ) * ε ^ 4 := by positivity
      rw [div_lt_iff₀ hQpos]
      have hε2 : ε ^ 2 ≤ 1 / 256 := by nlinarith only [hε_neg, hε_abs]
      have hQle : (3 / 4 : ℝ) * ε ^ 2 + (1 / 4 : ℝ) * ε ^ 4 ≤ ε ^ 2 := by nlinarith only [hε2, sq_nonneg ε]
      have hKle : (1 / 6 : ℝ) * ε - (4 / 3 : ℝ) * ε ^ 2 - (25 / 48 : ℝ) * ε ^ 4 ≤ (1 / 16 : ℝ) * ε := by
        have h4 : 0 ≤ ε ^ 4 := by positivity
        nlinarith only [hε_neg, sq_nonneg ε, h4]
      have hMeps : M * ε ^ 2 = (1 / 16 : ℝ) * (-ε) := by
        dsimp only [ε]; field_simp [ne_of_gt hMp]
      nlinarith only [hMB, hQpos, hQle, hKle, hMeps, hMp]

end

end F02NavierStokes.ClayFourEscapeHatchesAndPiolaIdentity
