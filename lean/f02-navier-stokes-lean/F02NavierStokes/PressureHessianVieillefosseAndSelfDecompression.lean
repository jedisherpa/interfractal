import F02NavierStokes.ContinuumLambQuadrupoleAndScaleCriticalDepletion
import Mathlib.MeasureTheory.Integral.Prod

/-!
# Module 27: Pressure-Hessian Self-Decompression, Vieillefosse Manifold Geometry, and Axisymmetric Swirling-Tube Cap

Machine-checked Lean 4.35.0 formalization of **Theorems 43–47**, certifying all five
rigorous physical-space velocity-gradient / pressure-Hessian identities that strictly
cross Tao's 2016 averaged Navier–Stokes barrier:

1. **Theorem 43 (`velocity_gradient_QRD_and_restricted_euler_cancellation`):**
   - Exact symmetric/skew split `A = S + Ω`, `Ω = skewOfOmega ω`, `Ω² = ¼(ω⊗ω - |ω|² I)`,
     `Q = ¼|ω|² - ½‖S‖_F²`, `R = -det A = -det S - ¼ ωᵀ S ω`, and exact Cayley–Hamilton
     `A³ + Q A + R I = 0`.
   - Exact `(Q, R, D)` evolution and `HasDerivAt` bridge:
     `Q̇ = -3R + tr(S Π°) - tr(A V)`, `Ṙ = ⅔ Q² + tr(S² Π°) + ¼ ωᵀ Π° ω - tr(A² V)`,
     and exact Restricted-Euler cancellation `Ḋ|_{Π°=0, V=0} = 0` for the Vieillefosse
     discriminant `D = (27/4) R² + Q³`, plus the exact strain-energy law
     `d(½‖S‖_F²)/dt = -3 det S - ¼ ωᵀ S ω - tr(S Π°) + tr(S sym(V))`.
2. **Theorem 44 (`inviscid_ohkitani_gibbon_second_order_vorticity_law`):**
   - Exact inviscid Ohkitani–Gibbon second-order vorticity identity `ω̈ = -Π ω` certified via
     `HasDerivAt`, yielding the exact vorticity-magnitude acceleration law
     `d²|ω|/dt² = |ω| [(|S ξ|² - σ²) - ξᵀ Π ξ]` (`|S ξ|² - σ² = |S ξ - σ ξ|² ≥ 0`),
     the exact vortex-stretching rate law `σ̇ = |S ξ|² - 2 σ² - ξᵀ Π ξ`, and the
     isotropic/traceless split `-ξᵀ Π ξ = -(tr Π / 3) - ξᵀ Π° ξ`.
3. **Theorem 45 (`vieillefosse_manifold_degeneracy_second_order_escape_and_strain_threshold`):**
   - Exact basis-free traceless strain cubic inequality `(3 det S)² ≤ (1/6) ‖S‖_F⁶`
     (`|3 det S| ≤ (1/√6) ‖S‖_F³`) proved via the exact 19-square weighted Cauchy–Binet
     Gram determinant of `(I, S, S²)`, with sharp attainment at `diag(1, 1, -2)` and sharp
     global strain-aligned brake threshold `c > 1/√6`.
   - Exact diagonalizable Vieillefosse manifold (`A² + μ A = 2 μ² I`): `Q = -3 μ²`,
     `R = 2 μ³`, `D = 0`, exact first-order degeneracy `Ḋ ≡ 0` for every symmetric
     traceless `Π°`, exact shared turnaround threshold `tr(S Π°) ≥ 6 μ³ = 3 R`, and the
     exact second-order escape quadratic form (independent of `Π̇°`):
     `D̈ = -27 μ² [(1/6)(tr(S Π°))² + μ tr((μ I + 2 S) (Π°)²)]`.
   - Exact 3-square diagonalization on the `e₂`-locked Vieillefosse family
     `S = diag((-½+s)μ, μ, (-½-s)μ)`, `ω = (0, w₀ μ, 0)` (`4 s² - w₀² = 9`):
     `D̈ = -27 μ⁴ [(1/6)(s(p₁₁ - p₃₃) - (9/2) p₂₂)² + (2 s + 3) p₁₂²] + 54 (s - 3/2) μ⁴ p₂₃²`,
     proving negative semidefiniteness for irrotational sheets (`s = 3/2`) and proving
     `p₂₃ = Π°₁₂` is the unique positive escape eigen-direction into `D > 0` (`s > 3/2`).
4. **Theorem 46 (`global_zero_mean_strain_pressure_hessian_torus`):**
   - Exact pointwise divergence representation `tr(S Π°) = div(Π u - (Δp) u)` for every
     divergence-free field with Schwarz-symmetric third pressure partials.
   - Genuine 3D box Lebesgue integral identity `∫₀ᴸ ∫₀ᴸ ∫₀ᴸ tr(S Π°) = 0` for every
     `L`-periodic `C³` flow on `[0, L]³` (including `L = 2π`), plus the continuous two-sign
     corollary proving any nontrivial `tr(S Π°)` takes both strictly positive and strictly
     negative values (ruling out any globally one-signed `-tr(S Π°)` brake).
5. **Theorem 47 (`axisymmetric_swirl_decoupling_and_self_decompression_cap`):**
   - `HasDerivAt`-certified axisymmetric swirling-tube zero-cross-term decoupling: for
     `u_swirl(x,y,z) = (-y f(x²+y², z), x f(x²+y², z), 0)` and `S_ext = diag(-α, -α, 2α)`,
     `div u_swirl = 0`, `tr(A_swirl S_ext) = 0`, `(∂_z f)²` cancels identically between
     `½|ω|²` and `‖S‖_F²`, and `Δp = -6 α² + 2(f² + 2(x²+y²) f f_u) = -6 α² + (1/r) ∂_r(u_θ²)`.
   - Exact integrable self-decompression ODE `ω̇ = λ_z ω`, `λ̇_z = -½ G ω²` (`G, ω₀, α > 0`):
     universal invariant conservation `λ_z(t)² + ½ G ω(t)² = E₀ = 4 α² + ½ G ω₀²`,
     universal global caps `|ω(t)| ≤ ω_max = √(ω₀² + 8 α²/G)` and `|λ_z(t)| ≤ √E₀`, and
     exact closed-form `sech/tanh` solution proving finite-time reversal from stretching
     (`+2α > 0`) into axial compression (`λ_z(t) < 0`) for all `t > t_flip`.
-/

namespace F02NavierStokes.PressureHessianVieillefosseAndSelfDecompression

open scoped BigOperators
open Matrix
open MeasureTheory
open F02NavierStokes.LinearAlgebra3D
open F02NavierStokes.ContinuumLambQuadrupoleAndScaleCriticalDepletion

noncomputable section

-- ============================================================================
-- Section 0: Core 3×3 Velocity-Gradient Definitions & Helpers
-- ============================================================================

/-- Symmetric part `S = ½(A + Aᵀ)` of a `3×3` matrix. -/
def symPart (A : Mat3) : Mat3 := (1 / 2 : ℝ) • (A + Aᵀ)

/-- Skew-symmetric part `Ω = ½(A - Aᵀ)` of a `3×3` matrix. -/
def skewPart (A : Mat3) : Mat3 := (1 / 2 : ℝ) • (A - Aᵀ)

/-- Vorticity vector `ω = (A₂₁ - A₁₂, A₀₂ - A₂₀, A₁₀ - A₀₁)` associated to `A_{ij} = ∂_j u_i`. -/
def vortVec (A : Mat3) : Vec3 := ![A 2 1 - A 1 2, A 0 2 - A 2 0, A 1 0 - A 0 1]

/-- 3D vector cross product `u × v`. -/
def vecCross (u v : Vec3) : Vec3 :=
  ![u 1 * v 2 - u 2 * v 1, u 2 * v 0 - u 0 * v 2, u 0 * v 1 - u 1 * v 0]

/-- Skew-symmetric matrix `Ω(ω)` satisfying `Ω(ω) v = ½ (ω × v)`. -/
def skewOfOmega (ω : Vec3) : Mat3 :=
  Matrix.of
    ![![0, -ω 2 / 2, ω 1 / 2],
      ![ω 2 / 2, 0, -ω 0 / 2],
      ![-ω 1 / 2, ω 0 / 2, 0]]

/-- Outer product `(u ⊗ v)_{ij} = u_i v_j`. -/
def outerProd (u v : Vec3) : Mat3 := Matrix.of fun i j => u i * v j

/-- Quadratic form `vᵀ M v = ∑ i j, v_i M_{ij} v_j`. -/
def quadForm (v : Vec3) (M : Mat3) : ℝ :=
  ∑ i : Fin 3, ∑ j : Fin 3, v i * M i j * v j

/-- Second principal invariant `Q(A) = -½ tr(A²)`. -/
def invQ (A : Mat3) : ℝ := -(1 / 2 : ℝ) * (A * A).trace

/-- Third principal invariant `R(A) = -⅓ tr(A³)`. -/
def invR (A : Mat3) : ℝ := -(1 / 3 : ℝ) * (A * A * A).trace

/-- Vieillefosse discriminant `D(A) = (27/4) R(A)² + Q(A)³`. -/
def vieillefosseD (A : Mat3) : ℝ := (27 / 4 : ℝ) * (invR A) ^ 2 + (invQ A) ^ 3

/-- Helper extensionality for `Vec3`. -/
private lemma vec3_ext' {u v : Vec3} (h0 : u 0 = v 0) (h1 : u 1 = v 1) (h2 : u 2 = v 2) :
    u = v := by
  funext i
  fin_cases i
  · exact h0
  · exact h1
  · exact h2

/-- Helper extensionality for `Mat3`. -/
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

private lemma trace_one_mat3 : (1 : Mat3).trace = 3 := by
  simp only [Matrix.trace, Matrix.diag, Matrix.one_apply_eq, Fin.sum_univ_three]
  norm_num

-- ============================================================================
-- Section 1: Theorem 43 — Velocity-Gradient (Q, R, D) System & RE Cancellation
-- ============================================================================

private lemma hasDerivAt_invQ_curve (A : ℝ → Mat3) (Adot : Mat3) (t : ℝ)
    (hA : ∀ i j : Fin 3, HasDerivAt (fun s => A s i j) (Adot i j) t) :
    HasDerivAt (fun s => invQ (A s)) (-(A t * Adot).trace) t := by
  have hterm : ∀ i j : Fin 3,
      HasDerivAt (fun s => A s i j * A s j i)
        (Adot i j * A t j i + A t i j * Adot j i) t := fun i j =>
    (hA i j).mul (hA j i)
  have htr : HasDerivAt (fun s => (A s * A s).trace)
      (∑ i : Fin 3, ∑ j : Fin 3, (Adot i j * A t j i + A t i j * Adot j i)) t := by
    have heq : (fun s => (A s * A s).trace) =
        fun s => ∑ i : Fin 3, ∑ j : Fin 3, A s i j * A s j i := by
      funext s
      simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply]
    rw [heq]
    exact HasDerivAt.fun_sum fun i _ => HasDerivAt.fun_sum fun j _ => hterm i j
  have hscaled := htr.const_mul (-(1 / 2 : ℝ))
  have hval : -(1 / 2 : ℝ) *
      (∑ i : Fin 3, ∑ j : Fin 3, (Adot i j * A t j i + A t i j * Adot j i)) =
      -(A t * Adot).trace := by
    simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three, Fin.isValue]
    ring
  simpa only [invQ, hval] using hscaled

private lemma hasDerivAt_invR_curve (A : ℝ → Mat3) (Adot : Mat3) (t : ℝ)
    (hA : ∀ i j : Fin 3, HasDerivAt (fun s => A s i j) (Adot i j) t) :
    HasDerivAt (fun s => invR (A s)) (-(A t * A t * Adot).trace) t := by
  have hterm : ∀ i k j : Fin 3,
      HasDerivAt (fun s => A s i k * A s k j * A s j i)
        ((Adot i k * A t k j + A t i k * Adot k j) * A t j i +
          (A t i k * A t k j) * Adot j i) t := fun i k j =>
    ((hA i k).mul (hA k j)).mul (hA j i)
  have htr : HasDerivAt (fun s => (A s * A s * A s).trace)
      (∑ i : Fin 3, ∑ j : Fin 3, ∑ k : Fin 3,
        ((Adot i k * A t k j + A t i k * Adot k j) * A t j i +
          (A t i k * A t k j) * Adot j i)) t := by
    have heq : (fun s => (A s * A s * A s).trace) =
        fun s => ∑ i : Fin 3, ∑ j : Fin 3, ∑ k : Fin 3, A s i k * A s k j * A s j i := by
      funext s
      simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply, Finset.sum_mul]
    rw [heq]
    exact HasDerivAt.fun_sum fun i _ =>
      HasDerivAt.fun_sum fun j _ =>
        HasDerivAt.fun_sum fun k _ => hterm i k j
  have hscaled := htr.const_mul (-(1 / 3 : ℝ))
  have hval : -(1 / 3 : ℝ) *
      (∑ i : Fin 3, ∑ j : Fin 3, ∑ k : Fin 3,
        ((Adot i k * A t k j + A t i k * Adot k j) * A t j i +
          (A t i k * A t k j) * Adot j i)) =
      -(A t * A t * Adot).trace := by
    simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three, Fin.isValue]
    ring
  simpa only [invR, hval] using hscaled

/-- **Theorem 43 (Exact Velocity-Gradient `(Q, R, D)` System & Restricted-Euler Cancellation):**
For every traceless velocity-gradient matrix `A : Mat3` (`A.trace = 0`) with symmetric strain
`S = symPart A`, skew vorticity `Ω = skewPart A`, vorticity vector `ω = vortVec A`, symmetric
traceless nonlocal pressure Hessian `Π₀`, and traceless viscous term `V`:
1. Exact decomposition `A = S + Ω`, `Ω = skewOfOmega ω`, `Ω v = ½ (ω × v)`,
   `Ω² = ¼ (ω ⊗ ω - |ω|² I)`, and `S.trace = 0`.
2. Exact invariants `Q = ¼|ω|² - ½‖S‖_F²`, `R = -det A = -det S - ¼ ωᵀ S ω`, and exact
   Cayley–Hamilton `A³ + Q A + R I = 0`.
3. Under the Lagrangian evolution `Adot = -A² - (2Q/3) I - Π₀ + V`:
   - `dQ := -tr(A Adot) = -3R + tr(S Π₀) - tr(A V)`,
   - `dR := -tr(A² Adot) = (2/3) Q² + tr(S² Π₀) + ¼ ωᵀ Π₀ ω - tr(A² V)`,
   - `dD := (27/2) R dR + 3 Q² dQ` cancels the Restricted-Euler part identically (`dD = 0`
     when `Π₀ = 0, V = 0`), leaving purely nonlocal pressure-Hessian and viscous driving,
   - `tr(S symPart Adot) = -3 det S - ¼ ωᵀ S ω - tr(S Π₀) + tr(S symPart V)`.
4. Exact `HasDerivAt` bridge certifying `dQ, dR, dD` as the true time derivatives of
   `Q(A(t)), R(A(t)), D(A(t))` along any `C¹` curve `A(t)`. -/
theorem velocity_gradient_QRD_and_restricted_euler_cancellation :
    (∀ (A : Mat3) (v : Vec3), A.trace = 0 →
      let S := symPart A
      let Ω := skewPart A
      let ω := vortVec A
      A = S + Ω ∧
      Ω = skewOfOmega ω ∧
      Ω *ᵥ v = (1 / 2 : ℝ) • vecCross ω v ∧
      Ω * Ω = (1 / 4 : ℝ) • (outerProd ω ω - vecSqNorm ω • (1 : Mat3)) ∧
      S.trace = 0) ∧
    (∀ A : Mat3, A.trace = 0 →
      let S := symPart A
      let ω := vortVec A
      invQ A = (1 / 4 : ℝ) * vecSqNorm ω - (1 / 2 : ℝ) * hsNormSq S ∧
      invR A = -A.det ∧
      invR A = -S.det - (1 / 4 : ℝ) * quadForm ω S ∧
      A * A * A + invQ A • A + invR A • (1 : Mat3) = 0) ∧
    (∀ (A P₀ V : Mat3), A.trace = 0 → P₀ᵀ = P₀ → P₀.trace = 0 → V.trace = 0 →
      let S := symPart A
      let ω := vortVec A
      let Adot := -(A * A) - ((2 * invQ A / 3) • (1 : Mat3)) - P₀ + V
      let dQ := -(A * Adot).trace
      let dR := -(A * A * Adot).trace
      let dD := (27 / 2 : ℝ) * invR A * dR + 3 * (invQ A) ^ 2 * dQ
      dQ = -3 * invR A + (S * P₀).trace - (A * V).trace ∧
      dR = (2 / 3 : ℝ) * (invQ A) ^ 2 + (S * S * P₀).trace +
            (1 / 4 : ℝ) * quadForm ω P₀ - (A * A * V).trace ∧
      dD = 3 * (invQ A) ^ 2 * (S * P₀).trace +
            (27 / 2 : ℝ) * invR A * ((S * S * P₀).trace + (1 / 4 : ℝ) * quadForm ω P₀) -
            (3 * (invQ A) ^ 2 * (A * V).trace + (27 / 2 : ℝ) * invR A * (A * A * V).trace) ∧
      (P₀ = 0 → V = 0 → dD = 0) ∧
      (S * symPart Adot).trace =
        -3 * S.det - (1 / 4 : ℝ) * quadForm ω S - (S * P₀).trace + (S * symPart V).trace) ∧
    (∀ (A : ℝ → Mat3) (Adot : Mat3) (t : ℝ),
      (∀ i j : Fin 3, HasDerivAt (fun s => A s i j) (Adot i j) t) →
      let dQ := -(A t * Adot).trace
      let dR := -(A t * A t * Adot).trace
      HasDerivAt (fun s => invQ (A s)) dQ t ∧
      HasDerivAt (fun s => invR (A s)) dR t ∧
      HasDerivAt (fun s => vieillefosseD (A s))
        ((27 / 2 : ℝ) * invR (A t) * dR + 3 * (invQ (A t)) ^ 2 * dQ) t) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro A v hAtr
    dsimp only
    have htr : A 0 0 + A 1 1 + A 2 2 = 0 := by rwa [m3_sum_expand] at hAtr
    refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · apply mat3_ext' <;>
        simp only [symPart, skewPart, Matrix.add_apply, Matrix.sub_apply, Matrix.smul_apply,
          Matrix.transpose_apply, smul_eq_mul, Fin.isValue] <;> ring
    · apply mat3_ext' <;>
        simp only [skewPart, skewOfOmega, vortVec, Matrix.sub_apply, Matrix.smul_apply,
          Matrix.transpose_apply, Matrix.of_apply, smul_eq_mul, Matrix.cons_val_zero,
          Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons,
          Fin.isValue] <;> ring
    · apply vec3_ext' <;>
        simp only [skewPart, vortVec, vecCross, Matrix.mulVec, dotProduct, Matrix.sub_apply,
          Matrix.smul_apply, Matrix.transpose_apply, Pi.smul_apply, smul_eq_mul,
          Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.head_cons, Matrix.tail_cons, Fin.isValue] <;> ring
    · apply mat3_ext' <;>
        simp only [skewPart, vortVec, outerProd, vecSqNorm, Matrix.mul_apply, Matrix.sub_apply,
          Matrix.smul_apply, Matrix.transpose_apply, Matrix.of_apply, Matrix.one_apply,
          smul_eq_mul, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one,
          Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, Fin.isValue] <;>
        norm_num <;> ring
    · rw [m3_sum_expand]
      simp only [symPart, Matrix.add_apply, Matrix.smul_apply, Matrix.transpose_apply,
        smul_eq_mul, Fin.isValue]
      linarith only [htr]
  · intro A hAtr
    dsimp only
    have htr : A 0 0 + A 1 1 + A 2 2 = 0 := by rwa [m3_sum_expand] at hAtr
    have hA22 : A 2 2 = -(A 0 0 + A 1 1) := by linarith only [htr]
    refine ⟨?_, ?_, ?_, ?_⟩
    · rw [hsNormSq_expand]
      simp only [invQ, symPart, vortVec, vecSqNorm, Matrix.trace, Matrix.diag, Matrix.mul_apply,
        Matrix.add_apply, Matrix.smul_apply, Matrix.transpose_apply, smul_eq_mul,
        Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons, Fin.isValue]
      ring
    · simp only [invR, Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.det_fin_three,
        Fin.sum_univ_three, Fin.isValue, hA22]
      ring
    · simp only [invR, symPart, vortVec, quadForm, Matrix.trace, Matrix.diag, Matrix.mul_apply,
        Matrix.det_fin_three, Matrix.add_apply, Matrix.smul_apply, Matrix.transpose_apply,
        smul_eq_mul, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, Fin.isValue, hA22]
      ring
    · apply mat3_ext' <;>
        simp only [invQ, invR, Matrix.add_apply, Matrix.smul_apply, Matrix.mul_apply,
          Matrix.trace, Matrix.diag, Matrix.one_apply, Matrix.zero_apply, smul_eq_mul,
          Fin.sum_univ_three, Fin.isValue, hA22] <;>
        norm_num <;> ring
  · intro A P₀ V hAtr hPsym hPtr hVtr
    dsimp only
    have htrA : A 0 0 + A 1 1 + A 2 2 = 0 := by rwa [m3_sum_expand] at hAtr
    have htrP : P₀ 0 0 + P₀ 1 1 + P₀ 2 2 = 0 := by rwa [m3_sum_expand] at hPtr
    have htrV : V 0 0 + V 1 1 + V 2 2 = 0 := by rwa [m3_sum_expand] at hVtr
    obtain ⟨hP10, hP20, hP21⟩ := mat3_sym_entries hPsym
    have hA22 : A 2 2 = -(A 0 0 + A 1 1) := by linarith only [htrA]
    have hP22 : P₀ 2 2 = -(P₀ 0 0 + P₀ 1 1) := by linarith only [htrP]
    have hV22 : V 2 2 = -(V 0 0 + V 1 1) := by linarith only [htrV]
    have hdQ : -((A * (-(A * A) - (2 * invQ A / 3) • (1 : Mat3) - P₀ + V)).trace) =
        -3 * invR A + (symPart A * P₀).trace - (A * V).trace := by
      simp only [invQ, invR, symPart, Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.add_apply,
        Matrix.sub_apply, Matrix.neg_apply, Matrix.smul_apply, Matrix.one_apply,
        Matrix.transpose_apply, smul_eq_mul, Fin.sum_univ_three, Fin.isValue,
        hA22, hP10, hP20, hP21, hP22, hV22]
      norm_num
      ring
    have hdR : -((A * A * (-(A * A) - (2 * invQ A / 3) • (1 : Mat3) - P₀ + V)).trace) =
        (2 / 3 : ℝ) * (invQ A) ^ 2 + (symPart A * symPart A * P₀).trace +
          (1 / 4 : ℝ) * quadForm (vortVec A) P₀ - (A * A * V).trace := by
      simp only [invQ, symPart, vortVec, quadForm, Matrix.trace, Matrix.diag, Matrix.mul_apply,
        Matrix.add_apply, Matrix.sub_apply, Matrix.neg_apply, Matrix.smul_apply, Matrix.one_apply,
        Matrix.transpose_apply, smul_eq_mul, Fin.sum_univ_three, Matrix.cons_val_zero,
        Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, Fin.isValue,
        hA22, hP10, hP20, hP21, hP22, hV22]
      norm_num
      ring
    have hdD : (27 / 2 : ℝ) * invR A *
          (-((A * A * (-(A * A) - (2 * invQ A / 3) • (1 : Mat3) - P₀ + V)).trace)) +
        3 * (invQ A) ^ 2 *
          (-((A * (-(A * A) - (2 * invQ A / 3) • (1 : Mat3) - P₀ + V)).trace)) =
        3 * (invQ A) ^ 2 * (symPart A * P₀).trace +
        (27 / 2 : ℝ) * invR A *
          ((symPart A * symPart A * P₀).trace + (1 / 4 : ℝ) * quadForm (vortVec A) P₀) -
        (3 * (invQ A) ^ 2 * (A * V).trace + (27 / 2 : ℝ) * invR A * (A * A * V).trace) := by
      rw [hdQ, hdR]
      ring
    refine ⟨hdQ, hdR, hdD, ?_, ?_⟩
    · intro hP0 hV0
      rw [hdD, hP0, hV0]
      simp only [Matrix.trace_zero, quadForm, Matrix.zero_apply,
        mul_zero, zero_mul, Finset.sum_const_zero]
      ring
    · simp only [invQ, symPart, vortVec, quadForm, Matrix.trace, Matrix.diag, Matrix.mul_apply,
        Matrix.add_apply, Matrix.sub_apply, Matrix.neg_apply, Matrix.smul_apply, Matrix.one_apply,
        Matrix.transpose_apply, Matrix.det_fin_three, smul_eq_mul, Fin.sum_univ_three,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
        Matrix.tail_cons, Fin.isValue, hA22, hP10, hP20, hP21, hP22, hV22]
      norm_num
      ring
  · intro A Adot t hA
    dsimp only
    have hQ := hasDerivAt_invQ_curve A Adot t hA
    have hR := hasDerivAt_invR_curve A Adot t hA
    have hRsq : HasDerivAt (fun s => (invR (A s)) ^ 2)
        (2 * invR (A t) * (-(A t * A t * Adot).trace)) t := by
      convert hR.mul hR using 1
      · funext s; simp only [Pi.mul_apply]; ring
      · ring
    have hQcube : HasDerivAt (fun s => (invQ (A s)) ^ 3)
        (3 * (invQ (A t)) ^ 2 * (-(A t * Adot).trace)) t := by
      convert (hQ.mul hQ).mul hQ using 1
      · funext s; simp only [Pi.mul_apply]; ring
      · simp only [Pi.mul_apply]; ring
    have hD : HasDerivAt (fun s => vieillefosseD (A s))
        ((27 / 4 : ℝ) * (2 * invR (A t) * (-(A t * A t * Adot).trace)) +
          3 * (invQ (A t)) ^ 2 * (-(A t * Adot).trace)) t :=
      (hRsq.const_mul (27 / 4 : ℝ)).add hQcube
    refine ⟨hQ, hR, ?_⟩
    convert hD using 1
    ring

-- ============================================================================
-- Section 2: Theorem 44 — Inviscid Ohkitani–Gibbon Second-Order Vorticity Law
-- ============================================================================

private lemma hasDerivAt_sqrt_pos {x : ℝ} (hx : 0 < x) :
    HasDerivAt Real.sqrt (1 / (2 * Real.sqrt x)) x := by
  rw [hasDerivAt_iff_tendsto_slope_zero]
  have hcont : Filter.Tendsto (fun t : ℝ => 1 / (Real.sqrt (x + t) + Real.sqrt x))
      (nhdsWithin 0 {(0 : ℝ)}ᶜ) (nhds (1 / (2 * Real.sqrt x))) := by
    have h1 : Filter.Tendsto (fun t : ℝ => Real.sqrt (x + t) + Real.sqrt x)
        (nhds (0 : ℝ)) (nhds (2 * Real.sqrt x)) := by
      have hlin : Filter.Tendsto (fun t : ℝ => x + t) (nhds (0 : ℝ)) (nhds x) := by
        have h0 : Filter.Tendsto (fun t : ℝ => x + t) (nhds (0 : ℝ)) (nhds (x + 0)) :=
          (tendsto_const_nhds (x := x)).add Filter.tendsto_id
        simpa only [add_zero] using h0
      have ha : Filter.Tendsto (fun t : ℝ => Real.sqrt (x + t))
          (nhds (0 : ℝ)) (nhds (Real.sqrt x)) :=
        (Real.continuous_sqrt.tendsto x).comp hlin
      convert ha.add tendsto_const_nhds using 2
      ring
    exact (tendsto_const_nhds.div h1 (ne_of_gt (mul_pos two_pos (Real.sqrt_pos.mpr hx)))).mono_left
      nhdsWithin_le_nhds
  refine hcont.congr' ?_
  have hmem : Set.Ioi (-x) ∈ nhds (0 : ℝ) := Ioi_mem_nhds (by linarith only [hx])
  filter_upwards [nhdsWithin_le_nhds hmem, self_mem_nhdsWithin] with t ht hne
  have ht_ne : t ≠ 0 := hne
  have hxt : 0 < x + t := by linarith only [Set.mem_Ioi.mp ht]
  have hden_ne : Real.sqrt (x + t) + Real.sqrt x ≠ 0 :=
    ne_of_gt (add_pos (Real.sqrt_pos.mpr hxt) (Real.sqrt_pos.mpr hx))
  have hsq1 : Real.sqrt (x + t) ^ 2 = x + t := Real.sq_sqrt (le_of_lt hxt)
  have hsq2 : Real.sqrt x ^ 2 = x := Real.sq_sqrt (le_of_lt hx)
  rw [smul_eq_mul, inv_mul_eq_div, div_eq_div_iff hden_ne ht_ne]
  linear_combination -hsq1 + hsq2

private lemma hasDerivAt_mulVec_comp (S : ℝ → Mat3) (Sdot : Mat3) (ω : ℝ → Vec3) (ωdot : Vec3)
    (t : ℝ)
    (hS : ∀ i j : Fin 3, HasDerivAt (fun s => S s i j) (Sdot i j) t)
    (hω : ∀ i : Fin 3, HasDerivAt (fun s => ω s i) (ωdot i) t) (i : Fin 3) :
    HasDerivAt (fun s => (S s *ᵥ ω s) i) ((Sdot *ᵥ ω t + S t *ᵥ ωdot) i) t := by
  have heq : (fun s => (S s *ᵥ ω s) i) = fun s => ∑ j : Fin 3, S s i j * ω s j := by
    funext s; simp only [Matrix.mulVec, dotProduct]
  rw [heq]
  have hsum : HasDerivAt (fun s => ∑ j : Fin 3, S s i j * ω s j)
      (∑ j : Fin 3, (Sdot i j * ω t j + S t i j * ωdot j)) t :=
    HasDerivAt.fun_sum fun j _ => (hS i j).mul (hω j)
  convert hsum using 1
  simp only [Pi.add_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_three, Fin.isValue]
  ring

private lemma hasDerivAt_vecDot_comp (u v : ℝ → Vec3) (udot vdot : Vec3) (t : ℝ)
    (hu : ∀ i : Fin 3, HasDerivAt (fun s => u s i) (udot i) t)
    (hv : ∀ i : Fin 3, HasDerivAt (fun s => v s i) (vdot i) t) :
    HasDerivAt (fun s => vecDot (u s) (v s)) (vecDot udot (v t) + vecDot (u t) vdot) t := by
  have heq : (fun s => vecDot (u s) (v s)) = fun s => ∑ i : Fin 3, u s i * v s i := rfl
  rw [heq]
  have hsum : HasDerivAt (fun s => ∑ i : Fin 3, u s i * v s i)
      (∑ i : Fin 3, (udot i * v t i + u t i * vdot i)) t :=
    HasDerivAt.fun_sum fun i _ => (hu i).mul (hv i)
  convert hsum using 1
  simp only [vecDot, Fin.sum_univ_three, Fin.isValue]
  ring

/-- **Theorem 44 (Inviscid Ohkitani–Gibbon Second-Order Vorticity Identity):**
1. Pure algebraic cancellation: for every symmetric `S : Mat3`, `ω : Vec3`, and `Π : Mat3`,
   `Ω(ω) ω = 0`, `Ω(ω)² ω = 0`, and `(-S² - Ω(ω)² - Π) ω + S(S ω) = -Π ω`.
2. Exact misalignment nonnegativity and pressure-Hessian isotropic/traceless split:
   for unit `ξ` (`|ξ|² = 1`) and `σ = ξᵀ S ξ`, `|S ξ|² - σ² = |S ξ - σ ξ|² ≥ 0` and
   `-ξᵀ Π ξ = -(tr Π / 3) - ξᵀ (Π - (tr Π / 3) I) ξ`.
3. Full `HasDerivAt` second-order curve certification: if `S, Π : ℝ → Mat3` (`(S t)ᵀ = S t`),
   `ω : ℝ → Vec3` (`|ω(t)|² > 0`), and `ω'(s) = S(s) ω(s)` satisfy the inviscid Euler
   velocity-gradient laws `ω̇ = S ω` and `Ṡ = -S² - Ω(ω)² - Π` at `t`, then:
   - `HasDerivAt (fun s => ω' s i) (-(Π t *ᵥ ω t) i) t` (`ω̈ = -Π ω`),
   - `HasDerivAt (fun s => |ω(s)|) (σ |ω(t)|) t`,
   - `HasDerivAt (fun s => (ω(s) · ω'(s)) / |ω(s)|) (|ω(t)| [(|S ξ|² - σ²) - ξᵀ Π ξ]) t`,
   - `HasDerivAt (fun s => (ω(s) · S(s) ω(s)) / |ω(s)|²) (|S ξ|² - 2 σ² - ξᵀ Π ξ) t`. -/
theorem inviscid_ohkitani_gibbon_second_order_vorticity_law :
    (∀ (S P : Mat3) (ω : Vec3),
      skewOfOmega ω *ᵥ ω = 0 ∧
      (skewOfOmega ω * skewOfOmega ω) *ᵥ ω = 0 ∧
      (-(S * S) - skewOfOmega ω * skewOfOmega ω - P) *ᵥ ω + S *ᵥ (S *ᵥ ω) = -(P *ᵥ ω)) ∧
    (∀ (S P : Mat3) (ξ : Vec3), Sᵀ = S → vecSqNorm ξ = 1 →
      let σ := quadForm ξ S
      vecSqNorm (S *ᵥ ξ) - σ ^ 2 = vecSqNorm (S *ᵥ ξ - σ • ξ) ∧
      0 ≤ vecSqNorm (S *ᵥ ξ) - σ ^ 2 ∧
      -quadForm ξ P = -(P.trace / 3) - quadForm ξ (P - (P.trace / 3) • (1 : Mat3))) ∧
    (∀ (S P : ℝ → Mat3) (ω : ℝ → Vec3) (t : ℝ),
      (S t)ᵀ = S t →
      0 < vecSqNorm (ω t) →
      (∀ i : Fin 3, HasDerivAt (fun s => ω s i) ((S t *ᵥ ω t) i) t) →
      (∀ i j : Fin 3,
        HasDerivAt (fun s => S s i j)
          ((-(S t * S t) - skewOfOmega (ω t) * skewOfOmega (ω t) - P t) i j) t) →
      let m := fun s => Real.sqrt (vecSqNorm (ω s))
      let ξ := (m t)⁻¹ • ω t
      let σ := quadForm ξ (S t)
      (∀ i : Fin 3, HasDerivAt (fun s => (S s *ᵥ ω s) i) (-(P t *ᵥ ω t) i) t) ∧
      HasDerivAt m (σ * m t) t ∧
      HasDerivAt (fun s => vecDot (ω s) (S s *ᵥ ω s) / m s)
        (m t * ((vecSqNorm (S t *ᵥ ξ) - σ ^ 2) - quadForm ξ (P t))) t ∧
      HasDerivAt (fun s => vecDot (ω s) (S s *ᵥ ω s) / vecSqNorm (ω s))
        (vecSqNorm (S t *ᵥ ξ) - 2 * σ ^ 2 - quadForm ξ (P t)) t) := by
  refine ⟨?_, ?_, ?_⟩
  · intro S P ω
    refine ⟨?_, ?_, ?_⟩
    · apply vec3_ext' <;>
        simp only [skewOfOmega, Matrix.mulVec, dotProduct, Matrix.of_apply, Pi.zero_apply,
          Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.head_cons, Matrix.tail_cons, Fin.isValue] <;> ring
    · apply vec3_ext' <;>
        simp only [skewOfOmega, Matrix.mul_apply, Matrix.mulVec, dotProduct, Matrix.of_apply,
          Pi.zero_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one,
          Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, Fin.isValue] <;> ring
    · apply vec3_ext' <;>
        simp only [skewOfOmega, Matrix.mul_apply, Matrix.sub_apply, Matrix.neg_apply,
          Matrix.mulVec, dotProduct, Matrix.of_apply, Pi.add_apply, Pi.neg_apply,
          Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.head_cons, Matrix.tail_cons, Fin.isValue] <;> ring
  · intro S P ξ hSsym hξ
    dsimp only
    obtain ⟨hS10, hS20, hS21⟩ := mat3_sym_entries hSsym
    have hξ' : ξ 0 ^ 2 + ξ 1 ^ 2 + ξ 2 ^ 2 = 1 := by
      simpa only [vecSqNorm, Fin.sum_univ_three, Fin.isValue, add_assoc] using hξ
    have hid' : vecSqNorm (S *ᵥ ξ) - (quadForm ξ S) ^ 2 =
        vecSqNorm (S *ᵥ ξ - quadForm ξ S • ξ) := by
      set σ := quadForm ξ S
      have hdot : vecDot (S *ᵥ ξ) ξ = σ := by
        simp only [σ, vecDot, quadForm, Matrix.mulVec, dotProduct, Fin.sum_univ_three, Fin.isValue,
          hS10, hS20, hS21]
        ring
      have hexp : vecSqNorm (S *ᵥ ξ - σ • ξ) =
          vecSqNorm (S *ᵥ ξ) - 2 * σ * vecDot (S *ᵥ ξ) ξ + σ ^ 2 * vecSqNorm ξ := by
        simp only [vecSqNorm, vecDot, Pi.sub_apply, Pi.smul_apply, smul_eq_mul,
          Fin.sum_univ_three, Fin.isValue]
        ring
      rw [hexp, hdot, hξ]
      ring
    refine ⟨hid', ?_, ?_⟩
    · rw [hid']
      simp only [vecSqNorm, Fin.sum_univ_three]
      positivity
    · simp only [quadForm, Matrix.sub_apply, Matrix.smul_apply, Matrix.one_apply, Matrix.trace,
        Matrix.diag, smul_eq_mul, Fin.sum_univ_three, Fin.isValue]
      norm_num
      linear_combination -(P 0 0 + P 1 1 + P 2 2) / 3 * hξ'
  · intro S P ω t hSsym hωpos hω hS
    dsimp only
    set Sdot : Mat3 := -(S t * S t) - skewOfOmega (ω t) * skewOfOmega (ω t) - P t
    have hω''_vec : Sdot *ᵥ ω t + S t *ᵥ (S t *ᵥ ω t) = -(P t *ᵥ ω t) := by
      apply vec3_ext' <;>
        simp only [Sdot, skewOfOmega, Matrix.mul_apply, Matrix.sub_apply, Matrix.neg_apply,
          Matrix.mulVec, dotProduct, Matrix.of_apply, Pi.add_apply, Pi.neg_apply,
          Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.head_cons, Matrix.tail_cons, Fin.isValue] <;> ring
    have hω' : ∀ i : Fin 3, HasDerivAt (fun s => (S s *ᵥ ω s) i) (-(P t *ᵥ ω t) i) t := by
      intro i
      have h1 := hasDerivAt_mulVec_comp S Sdot ω (S t *ᵥ ω t) t hS hω i
      rw [hω''_vec] at h1
      exact h1
    set N : ℝ := vecSqNorm (ω t)
    set mt : ℝ := Real.sqrt N
    have hmt_pos : 0 < mt := Real.sqrt_pos.mpr hωpos
    have hmt_ne : mt ≠ 0 := ne_of_gt hmt_pos
    have hN_ne : N ≠ 0 := ne_of_gt hωpos
    have hmt_sq : mt ^ 2 = N := Real.sq_sqrt (le_of_lt hωpos)
    have hN_deriv : HasDerivAt (fun s => vecSqNorm (ω s)) (2 * vecDot (ω t) (S t *ᵥ ω t)) t := by
      have h1 := hasDerivAt_vecDot_comp ω ω (S t *ᵥ ω t) (S t *ᵥ ω t) t hω hω
      have heq : (fun s => vecSqNorm (ω s)) = fun s => vecDot (ω s) (ω s) := by
        funext s; simp only [vecSqNorm, vecDot, Fin.sum_univ_three]; ring
      rw [heq]
      convert h1 using 1
      simp only [vecDot, Fin.sum_univ_three]; ring
    have hm_deriv : HasDerivAt (fun s => Real.sqrt (vecSqNorm (ω s)))
        (vecDot (ω t) (S t *ᵥ ω t) / mt) t := by
      have hsq : HasDerivAt (fun s => Real.sqrt (vecSqNorm (ω s)))
          ((1 / (2 * Real.sqrt N)) * (2 * vecDot (ω t) (S t *ᵥ ω t))) t := by
        simpa only [Function.comp_def] using (hasDerivAt_sqrt_pos hωpos).comp t hN_deriv
      convert hsq using 1
      change vecDot (ω t) (S t *ᵥ ω t) / mt = (1 / (2 * mt)) * (2 * vecDot (ω t) (S t *ᵥ ω t))
      field_simp [hmt_ne]
    set ξ : Vec3 := mt⁻¹ • ω t
    set σ : ℝ := quadForm ξ (S t)
    have hdot_S : vecDot (ω t) (S t *ᵥ ω t) = σ * N := by
      have h1 : quadForm (ω t) (S t) = N * σ := by
        simp only [σ, ξ, quadForm, Pi.smul_apply, smul_eq_mul, Fin.sum_univ_three, Fin.isValue]
        rw [← hmt_sq]
        field_simp [hmt_ne]
      have h2 : vecDot (ω t) (S t *ᵥ ω t) = quadForm (ω t) (S t) := by
        simp only [vecDot, quadForm, Matrix.mulVec, dotProduct, Fin.sum_univ_three, Fin.isValue]
        ring
      linarith only [h1, h2]
    have hSw_sq : vecSqNorm (S t *ᵥ ω t) = N * vecSqNorm (S t *ᵥ ξ) := by
      simp only [ξ, vecSqNorm, Matrix.mulVec, dotProduct, Pi.smul_apply, smul_eq_mul,
        Fin.sum_univ_three, Fin.isValue]
      rw [← hmt_sq]
      field_simp [hmt_ne]
    have hP_w : vecDot (ω t) (P t *ᵥ ω t) = N * quadForm ξ (P t) := by
      simp only [ξ, vecDot, quadForm, Matrix.mulVec, dotProduct, Pi.smul_apply, smul_eq_mul,
        Fin.sum_univ_three, Fin.isValue]
      rw [← hmt_sq]
      field_simp [hmt_ne]
    have hnum_deriv : HasDerivAt (fun s => vecDot (ω s) (S s *ᵥ ω s))
        (vecSqNorm (S t *ᵥ ω t) - vecDot (ω t) (P t *ᵥ ω t)) t := by
      have h1 := hasDerivAt_vecDot_comp ω (fun s => S s *ᵥ ω s) (S t *ᵥ ω t) (-(P t *ᵥ ω t)) t hω hω'
      convert h1 using 1
      simp only [vecDot, vecSqNorm, Pi.neg_apply, Fin.sum_univ_three]
      ring
    refine ⟨hω', ?_, ?_, ?_⟩
    · convert hm_deriv using 1
      rw [hdot_S, ← hmt_sq]
      field_simp [hmt_ne]
    · have hq := hnum_deriv.div hm_deriv hmt_ne
      convert hq using 1
      change mt * (vecSqNorm (S t *ᵥ ξ) - σ ^ 2 - quadForm ξ (P t)) =
        ((vecSqNorm (S t *ᵥ ω t) - vecDot (ω t) (P t *ᵥ ω t)) * mt -
          vecDot (ω t) (S t *ᵥ ω t) * (vecDot (ω t) (S t *ᵥ ω t) / mt)) / mt ^ 2
      rw [hSw_sq, hP_w, hdot_S, ← hmt_sq]
      field_simp [hmt_ne]
      ring
    · have hq := hnum_deriv.div hN_deriv hN_ne
      convert hq using 1
      change vecSqNorm (S t *ᵥ ξ) - 2 * σ ^ 2 - quadForm ξ (P t) =
        ((vecSqNorm (S t *ᵥ ω t) - vecDot (ω t) (P t *ᵥ ω t)) * N -
          vecDot (ω t) (S t *ᵥ ω t) * (2 * vecDot (ω t) (S t *ᵥ ω t))) / N ^ 2
      rw [hSw_sq, hP_w, hdot_S]
      field_simp [hN_ne]
      ring

-- ============================================================================
-- Section 3: Theorem 45 — Vieillefosse Manifold Degeneracy, Second-Order Escape
--            & Sharp Traceless Strain Bound (19-Square Cauchy–Binet Proof)
-- ============================================================================

/-- Six-component vector of a symmetric `3×3` matrix `(M₀₀, M₁₁, M₂₂, M₀₁, M₀₂, M₁₂)`
with Frobenius weights `w = (1, 1, 1, 2, 2, 2)`. -/
private def symVec6 (M : Mat3) : Fin 6 → ℝ
  | 0 => M 0 0
  | 1 => M 1 1
  | 2 => M 2 2
  | 3 => M 0 1
  | 4 => M 0 2
  | 5 => M 1 2

/-- Weight vector `(1, 1, 1, 2, 2, 2)` for Frobenius inner product on symmetric `3×3` matrices. -/
private def symW6 : Fin 6 → ℝ
  | 0 => 1
  | 1 => 1
  | 2 => 1
  | 3 => 2
  | 4 => 2
  | 5 => 2

/-- Weighted inner product on `ℝ⁶` corresponding to `tr(A B)` for symmetric `A, B : Mat3`. -/
private def wdot6 (u v : Fin 6 → ℝ) : ℝ :=
  ∑ i : Fin 6, symW6 i * u i * v i

/-- `3×3` determinant of columns `(i, j, k)` of the `3×6` matrix with rows `(r0, r1, r2)`. -/
private def minor3x6 (r0 r1 r2 : Fin 6 → ℝ) (i j k : Fin 6) : ℝ :=
  r0 i * (r1 j * r2 k - r1 k * r2 j) -
  r0 j * (r1 i * r2 k - r1 k * r2 i) +
  r0 k * (r1 i * r2 j - r1 j * r2 i)

/-- Exact weighted `3×6` Cauchy–Binet identity: the Gram determinant of three vectors in
`(ℝ⁶, wdot6)` equals the sum of weighted squared `3×3` minors (hence is `≥ 0`). -/
private lemma gram3x6_det_nonneg (r0 r1 r2 : Fin 6 → ℝ) :
    0 ≤ wdot6 r0 r0 * (wdot6 r1 r1 * wdot6 r2 r2 - wdot6 r1 r2 * wdot6 r1 r2) -
        wdot6 r0 r1 * (wdot6 r0 r1 * wdot6 r2 r2 - wdot6 r1 r2 * wdot6 r0 r2) +
        wdot6 r0 r2 * (wdot6 r0 r1 * wdot6 r1 r2 - wdot6 r1 r1 * wdot6 r0 r2) := by
  have hid :
      wdot6 r0 r0 * (wdot6 r1 r1 * wdot6 r2 r2 - wdot6 r1 r2 * wdot6 r1 r2) -
      wdot6 r0 r1 * (wdot6 r0 r1 * wdot6 r2 r2 - wdot6 r1 r2 * wdot6 r0 r2) +
      wdot6 r0 r2 * (wdot6 r0 r1 * wdot6 r1 r2 - wdot6 r1 r1 * wdot6 r0 r2) =
      (1 / 6 : ℝ) * ∑ i : Fin 6, ∑ j : Fin 6, ∑ k : Fin 6,
        symW6 i * symW6 j * symW6 k * (minor3x6 r0 r1 r2 i j k) ^ 2 := by
    simp only [wdot6, symW6, minor3x6, Fin.sum_univ_six, Fin.isValue]
    ring
  rw [hid]
  apply mul_nonneg (by norm_num)
  refine Finset.sum_nonneg fun i _ => Finset.sum_nonneg fun j _ => Finset.sum_nonneg fun k _ => ?_
  have hw : ∀ m : Fin 6, 0 ≤ symW6 m := by
    intro m; fin_cases m <;> norm_num [symW6]
  exact mul_nonneg (mul_nonneg (mul_nonneg (hw i) (hw j)) (hw k)) (sq_nonneg _)

/-- Exact basis-free cubic strain inequality `(3 det S)² ≤ (1/6) ‖S‖_F⁶` for every symmetric
traceless `3×3` matrix `S`. -/
private lemma traceless_sym_det_sq_bound (S : Mat3) (hSym : Sᵀ = S) (hTr : S.trace = 0) :
    (3 * S.det) ^ 2 ≤ (1 / 6 : ℝ) * (hsNormSq S) ^ 3 := by
  obtain ⟨h10, h20, h21⟩ := mat3_sym_entries hSym
  have htr : S 0 0 + S 1 1 + S 2 2 = 0 := by rwa [m3_sum_expand] at hTr
  have h22 : S 2 2 = -(S 0 0 + S 1 1) := by linarith only [htr]
  have hgram := gram3x6_det_nonneg (symVec6 (1 : Mat3)) (symVec6 S) (symVec6 (S * S))
  have heq :
      wdot6 (symVec6 (1 : Mat3)) (symVec6 (1 : Mat3)) *
        (wdot6 (symVec6 S) (symVec6 S) * wdot6 (symVec6 (S * S)) (symVec6 (S * S)) -
          wdot6 (symVec6 S) (symVec6 (S * S)) * wdot6 (symVec6 S) (symVec6 (S * S))) -
      wdot6 (symVec6 (1 : Mat3)) (symVec6 S) *
        (wdot6 (symVec6 (1 : Mat3)) (symVec6 S) * wdot6 (symVec6 (S * S)) (symVec6 (S * S)) -
          wdot6 (symVec6 S) (symVec6 (S * S)) * wdot6 (symVec6 (1 : Mat3)) (symVec6 (S * S))) +
      wdot6 (symVec6 (1 : Mat3)) (symVec6 (S * S)) *
        (wdot6 (symVec6 (1 : Mat3)) (symVec6 S) * wdot6 (symVec6 S) (symVec6 (S * S)) -
          wdot6 (symVec6 S) (symVec6 S) * wdot6 (symVec6 (1 : Mat3)) (symVec6 (S * S))) =
      (1 / 2 : ℝ) * ((hsNormSq S) ^ 3 - 54 * (S.det) ^ 2) := by
    rw [hsNormSq_expand]
    simp only [wdot6, symVec6, symW6, Matrix.mul_apply, Matrix.one_apply, Matrix.det_fin_three,
      Fin.sum_univ_six, Fin.sum_univ_three, Fin.isValue, h10, h20, h21, h22]
    norm_num
    ring
  rw [heq] at hgram
  linarith only [hgram]

/-- **Theorem 45 (Vieillefosse Manifold Degeneracy, Second-Order `Π°₂₃` Escape, & Sharp `1/√6` Strain Threshold):**
1. **Sharp cubic strain bound & global brake threshold:** for every symmetric traceless `S : Mat3`,
   `(3 det S)² ≤ (1/6) ‖S‖_F⁶` and `|3 det S| ≤ (1/√6) ‖S‖_F³`, sharply attained at
   `S₀ = diag(1, 1, -2)`; consequently, the strain-aligned brake `Π₀ = c ‖S‖_F S` satisfies
   `-3 det S - tr(S Π₀) ≤ (1/√6 - c) ‖S‖_F³` (strictly arresting for `c > 1/√6`, sharp at `S₀`).
2. **Exact diagonalizable Vieillefosse manifold (`A² + μ A = 2 μ² I`):**
   - `Q(A) = -3 μ²`, `R(A) = 2 μ³`, `D(A) = 0`,
   - For EVERY symmetric traceless `Π₀`: `tr(S² Π₀) + ¼ ωᵀ Π₀ ω = -μ tr(S Π₀)`,
     `dQ = -6 μ³ + tr(S Π₀)`, `dR = 6 μ⁴ - μ tr(S Π₀)` (shared turnaround `tr(S Π₀) ≥ 3 R`),
     and **exact first-order degeneracy `dD = 0` identically!**
   - For EVERY symmetric traceless `Π₀` and `Π₀dot`, the second-order crossing rate `ddD` is
     **independent of `Π₀dot`** and equals:
     `ddD = -27 μ² [(1/6)(tr(S Π₀))² + μ tr((μ I + 2 S) (Π₀)²)]`.
3. **Exact 3-square diagonalization on the `e₂`-locked Vieillefosse family**
   `S = diag((-½+s)μ, μ, (-½-s)μ)`, `ω = (0, w₀ μ, 0)` (`4 s² - w₀² = 9`):
   - `A = S + skewOfOmega ω` lies on `A² + μ A = 2 μ² I`,
   - `ddD = -27 μ⁴ [(1/6)(s(p₁₁ - p₃₃) - (9/2) p₂₂)² + (2 s + 3) p₁₂²] + 54 (s - 3/2) μ⁴ p₂₃²`,
   - For pure irrotational sheets (`s = 3/2`), `ddD ≤ 0` for EVERY symmetric traceless `Π₀`,
   - For vortical states (`s > 3/2`, `μ ≠ 0`), `p₂₃ = Π₀ 1 2` is the unique positive escape
     eigen-direction (`ddD > 0 ⇒ Π₀ 1 2 ≠ 0`, and pure `Π₀ 1 2` gives `ddD = 54(s - 3/2) μ⁴ p₂₃² > 0`). -/
theorem vieillefosse_manifold_degeneracy_second_order_escape_and_strain_threshold :
    (∀ S : Mat3, Sᵀ = S → S.trace = 0 →
      (3 * S.det) ^ 2 ≤ (1 / 6 : ℝ) * (hsNormSq S) ^ 3 ∧
      |3 * S.det| ≤ (1 / Real.sqrt 6) * (Real.sqrt (hsNormSq S)) ^ 3 ∧
      ∀ c : ℝ, -3 * S.det - (S * ((c * Real.sqrt (hsNormSq S)) • S)).trace ≤
        (1 / Real.sqrt 6 - c) * (Real.sqrt (hsNormSq S)) ^ 3) ∧
    (let S0 : Mat3 := Matrix.diagonal ![1, 1, -2]
     S0ᵀ = S0 ∧ S0.trace = 0 ∧ hsNormSq S0 = 6 ∧ S0.det = -2 ∧
     (3 * S0.det) ^ 2 = (1 / 6 : ℝ) * (hsNormSq S0) ^ 3) ∧
    (∀ (A P₀ P₀dot : Mat3) (μ : ℝ),
      A.trace = 0 → A * A + μ • A = (2 * μ ^ 2) • (1 : Mat3) →
      P₀ᵀ = P₀ → P₀.trace = 0 → P₀dotᵀ = P₀dot → P₀dot.trace = 0 →
      let S := symPart A
      let ω := vortVec A
      let Adot := -(A * A) - ((2 * invQ A / 3) • (1 : Mat3)) - P₀
      let dQ := -(A * Adot).trace
      let dR := -(A * A * Adot).trace
      let dD := (27 / 2 : ℝ) * invR A * dR + 3 * (invQ A) ^ 2 * dQ
      let Addot := -(Adot * A + A * Adot) - ((2 * dQ / 3) • (1 : Mat3)) - P₀dot
      let ddQ := -(Adot * Adot + A * Addot).trace
      let ddR := -((Adot * A + A * Adot) * Adot + A * A * Addot).trace
      let ddD := (27 / 2 : ℝ) * (dR ^ 2 + invR A * ddR) +
                  6 * invQ A * dQ ^ 2 + 3 * (invQ A) ^ 2 * ddQ
      invQ A = -3 * μ ^ 2 ∧ invR A = 2 * μ ^ 3 ∧ vieillefosseD A = 0 ∧
      (S * S * P₀).trace + (1 / 4 : ℝ) * quadForm ω P₀ = -μ * (S * P₀).trace ∧
      dQ = -6 * μ ^ 3 + (S * P₀).trace ∧
      dR = 6 * μ ^ 4 - μ * (S * P₀).trace ∧
      dD = 0 ∧
      ddD = -27 * μ ^ 2 *
        ((1 / 6 : ℝ) * ((S * P₀).trace) ^ 2 +
          μ * ((μ • (1 : Mat3) + (2 : ℝ) • S) * (P₀ * P₀)).trace)) ∧
    (∀ (μ s w0 : ℝ) (P₀ : Mat3),
      4 * s ^ 2 - w0 ^ 2 = 9 → P₀ᵀ = P₀ → P₀.trace = 0 →
      let S : Mat3 := Matrix.diagonal ![(-1 / 2 + s) * μ, μ, (-1 / 2 - s) * μ]
      let ω : Vec3 := ![0, w0 * μ, 0]
      let A : Mat3 := S + skewOfOmega ω
      let ddD_expr : ℝ := -27 * μ ^ 2 *
        ((1 / 6 : ℝ) * ((S * P₀).trace) ^ 2 +
          μ * ((μ • (1 : Mat3) + (2 : ℝ) • S) * (P₀ * P₀)).trace)
      A.trace = 0 ∧
      A * A + μ • A = (2 * μ ^ 2) • (1 : Mat3) ∧
      ddD_expr =
        -27 * μ ^ 4 *
          ((1 / 6 : ℝ) * (s * (P₀ 0 0 - P₀ 2 2) - (9 / 2 : ℝ) * P₀ 1 1) ^ 2 +
            (2 * s + 3) * (P₀ 0 1) ^ 2) +
        54 * (s - 3 / 2 : ℝ) * μ ^ 4 * (P₀ 1 2) ^ 2 ∧
      (s = 3 / 2 → ddD_expr ≤ 0) ∧
      (3 / 2 < s → 0 < ddD_expr → P₀ 1 2 ≠ 0)) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro S hSym hTr
    have hsq := traceless_sym_det_sq_bound S hSym hTr
    have hP0 : 0 ≤ hsNormSq S := by rw [hsNormSq_expand]; positivity
    have habs : |3 * S.det| ≤ (1 / Real.sqrt 6) * (Real.sqrt (hsNormSq S)) ^ 3 := by
      rw [← Real.sqrt_sq_eq_abs]
      have h1 : Real.sqrt ((3 * S.det) ^ 2) ≤ Real.sqrt ((1 / 6 : ℝ) * (hsNormSq S) ^ 3) :=
        Real.sqrt_le_sqrt hsq
      have h2 : Real.sqrt ((1 / 6 : ℝ) * (hsNormSq S) ^ 3) =
          (1 / Real.sqrt 6) * (Real.sqrt (hsNormSq S)) ^ 3 := by
        rw [Real.sqrt_mul (by norm_num), Real.sqrt_div (by norm_num), Real.sqrt_one]
        have h3 : Real.sqrt ((hsNormSq S) ^ 3) = (Real.sqrt (hsNormSq S)) ^ 3 := by
          rw [show (hsNormSq S) ^ 3 = hsNormSq S * (hsNormSq S * hsNormSq S) by ring,
            Real.sqrt_mul hP0, Real.sqrt_mul hP0]
          ring
        rw [h3]
      linarith only [h1, h2]
    refine ⟨hsq, habs, ?_⟩
    intro c
    have htrS2 : (S * S).trace = hsNormSq S := by
      obtain ⟨h10, h20, h21⟩ := mat3_sym_entries hSym
      rw [hsNormSq_expand]
      simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three, Fin.isValue,
        h10, h20, h21]
      ring
    have htrC : (S * ((c * Real.sqrt (hsNormSq S)) • S)).trace =
        c * (Real.sqrt (hsNormSq S)) ^ 3 := by
      rw [Matrix.mul_smul, Matrix.trace_smul, smul_eq_mul, htrS2]
      have hcube : Real.sqrt (hsNormSq S) * hsNormSq S = (Real.sqrt (hsNormSq S)) ^ 3 := by
        rw [pow_three, Real.mul_self_sqrt hP0]
      calc c * Real.sqrt (hsNormSq S) * hsNormSq S
          = c * (Real.sqrt (hsNormSq S) * hsNormSq S) := by ring
        _ = c * (Real.sqrt (hsNormSq S)) ^ 3 := by rw [hcube]
    have hneg : -3 * S.det ≤ |3 * S.det| := by
      have := neg_le_abs (3 * S.det)
      linarith only [this]
    rw [htrC]
    nlinarith only [hneg, habs]
  · dsimp only
    refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · apply mat3_ext' <;> simp [Matrix.transpose_apply]
    · simp [Matrix.trace, Matrix.diag, Fin.sum_univ_three]; norm_num
    · rw [hsNormSq_expand]
      simp; norm_num
    · simp [Fin.prod_univ_three]
    · rw [hsNormSq_expand]
      simp [Fin.prod_univ_three]; norm_num
  · intro A P₀ P₀dot μ hAtr hV hPsym hPtr _hPdsym hPdtr
    dsimp only
    have hA2 : A * A = (2 * μ ^ 2) • (1 : Mat3) - μ • A := eq_sub_of_add_eq hV
    have hQ : invQ A = -3 * μ ^ 2 := by
      simp only [invQ, hA2, Matrix.trace_sub, Matrix.trace_smul, trace_one_mat3, smul_eq_mul, hAtr]
      ring
    have hA3 : A * A * A = (3 * μ ^ 2) • A - (2 * μ ^ 3) • (1 : Mat3) := by
      calc A * A * A = ((2 * μ ^ 2) • (1 : Mat3) - μ • A) * A := by rw [hA2]
        _ = (2 * μ ^ 2) • A - μ • (A * A) := by
            simp only [sub_mul, smul_mul_assoc, one_mul]
        _ = (2 * μ ^ 2) • A - μ • ((2 * μ ^ 2) • (1 : Mat3) - μ • A) := by rw [hA2]
        _ = (3 * μ ^ 2) • A - (2 * μ ^ 3) • (1 : Mat3) := by
            apply mat3_ext' <;>
              simp only [Matrix.sub_apply, Matrix.smul_apply, Matrix.one_apply, smul_eq_mul,
                Fin.isValue] <;> ring
    have hR : invR A = 2 * μ ^ 3 := by
      simp only [invR, hA3, Matrix.trace_sub, Matrix.trace_smul, trace_one_mat3, smul_eq_mul, hAtr]
      ring
    have hD : vieillefosseD A = 0 := by
      simp only [vieillefosseD, hQ, hR]
      ring
    have hsym_id : (symPart A * symPart A * P₀).trace + (1 / 4 : ℝ) * quadForm (vortVec A) P₀ =
        -μ * (symPart A * P₀).trace := by
      have hA2_mat : (A * A + μ • A) * P₀ = ((2 * μ ^ 2) • (1 : Mat3)) * P₀ := by rw [hV]
      have htr_eq : ((A * A + μ • A) * P₀).trace = 0 := by
        rw [hA2_mat, smul_mul_assoc, one_mul, Matrix.trace_smul, hPtr, smul_zero]
      obtain ⟨hP10, hP20, hP21⟩ := mat3_sym_entries hPsym
      have hP22 : P₀ 2 2 = -(P₀ 0 0 + P₀ 1 1) := by
        have := hPtr; rw [m3_sum_expand] at this; linarith only [this]
      have hdecomp : ((A * A + μ • A) * P₀).trace =
          (symPart A * symPart A * P₀).trace + (1 / 4 : ℝ) * quadForm (vortVec A) P₀ +
          μ * (symPart A * P₀).trace := by
        simp only [symPart, vortVec, quadForm, Matrix.trace, Matrix.diag, Matrix.mul_apply,
          Matrix.add_apply, Matrix.smul_apply, Matrix.transpose_apply, smul_eq_mul,
          Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.head_cons, Matrix.tail_cons, Fin.isValue, hP10, hP20, hP21, hP22]
        ring
      linarith only [htr_eq, hdecomp]
    have hAdot : -(A * A) - (2 * invQ A / 3) • (1 : Mat3) - P₀ = μ • A - P₀ := by
      rw [hA2, hQ]
      apply mat3_ext' <;>
        simp only [Matrix.sub_apply, Matrix.neg_apply, Matrix.smul_apply, Matrix.one_apply,
          smul_eq_mul, Fin.isValue] <;> ring
    have hAPi : (A * P₀).trace = (symPart A * P₀).trace := by
      obtain ⟨hP10, hP20, hP21⟩ := mat3_sym_entries hPsym
      simp only [symPart, Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.add_apply,
        Matrix.smul_apply, Matrix.transpose_apply, smul_eq_mul, Fin.sum_univ_three, Fin.isValue,
        hP10, hP20, hP21]
      ring
    have hA2Pi : (A * A * P₀).trace = -μ * (symPart A * P₀).trace := by
      rw [hA2, sub_mul, Matrix.trace_sub, smul_mul_assoc, one_mul, Matrix.trace_smul, hPtr,
        smul_zero, zero_sub, smul_mul_assoc, Matrix.trace_smul, smul_eq_mul, hAPi]
      ring
    have hdQ : -(A * (-(A * A) - (2 * invQ A / 3) • (1 : Mat3) - P₀)).trace =
        -6 * μ ^ 3 + (symPart A * P₀).trace := by
      rw [hAdot]
      simp only [mul_sub, Matrix.trace_sub, Matrix.mul_smul, Matrix.trace_smul,
        hA2, trace_one_mat3, smul_eq_mul, hAtr, hAPi]
      ring
    have hdR : -(A * A * (-(A * A) - (2 * invQ A / 3) • (1 : Mat3) - P₀)).trace =
        6 * μ ^ 4 - μ * (symPart A * P₀).trace := by
      rw [hAdot]
      simp only [mul_sub, Matrix.trace_sub, Matrix.mul_smul, Matrix.trace_smul,
        hA3, trace_one_mat3, smul_eq_mul, hAtr, hA2Pi]
      ring
    have hdD : (27 / 2 : ℝ) * invR A *
        (-(A * A * (-(A * A) - (2 * invQ A / 3) • (1 : Mat3) - P₀)).trace) +
        3 * (invQ A) ^ 2 *
        (-(A * (-(A * A) - (2 * invQ A / 3) • (1 : Mat3) - P₀)).trace) = 0 := by
      rw [hdQ, hdR, hQ, hR]
      ring
    refine ⟨hQ, hR, hD, hsym_id, hdQ, hdR, hdD, ?_⟩
    set Adot : Mat3 := -(A * A) - (2 * invQ A / 3) • (1 : Mat3) - P₀
    set dQ : ℝ := -(A * Adot).trace
    set dR : ℝ := -(A * A * Adot).trace
    set Addot : Mat3 := -(Adot * A + A * Adot) - (2 * dQ / 3) • (1 : Mat3) - P₀dot
    have htr_AP2 : (A * (P₀ * P₀)).trace = (symPart A * (P₀ * P₀)).trace := by
      obtain ⟨hP10, hP20, hP21⟩ := mat3_sym_entries hPsym
      simp only [symPart, Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.add_apply,
        Matrix.smul_apply, Matrix.transpose_apply, smul_eq_mul, Fin.sum_univ_three, Fin.isValue,
        hP10, hP20, hP21]
      ring
    have htr_A2 : (A * A).trace = 6 * μ ^ 2 := by
      simp only [hA2, Matrix.trace_sub, Matrix.trace_smul, trace_one_mat3, smul_eq_mul, hAtr]; ring
    have htr_A3 : (A * A * A).trace = -6 * μ ^ 3 := by
      simp only [hA3, Matrix.trace_sub, Matrix.trace_smul, trace_one_mat3, smul_eq_mul, hAtr]; ring
    have hcomb_Addot : ((A * A + μ • A) * Addot).trace =
        2 * μ ^ 2 * (Addot.trace) := by
      rw [hV, smul_mul_assoc, one_mul, Matrix.trace_smul, smul_eq_mul]
    have hAddot_tr : Addot.trace = -2 * (A * Adot).trace - 2 * dQ := by
      have h1 : (Adot * A + A * Adot).trace = 2 * (A * Adot).trace := by
        rw [Matrix.trace_add, Matrix.trace_mul_comm Adot A]; ring
      simp only [Addot, Matrix.trace_sub, Matrix.trace_neg, Matrix.trace_smul, trace_one_mat3,
        smul_eq_mul, hPdtr, h1]
      ring
    have hAddot_tr0 : Addot.trace = 0 := by
      rw [hAddot_tr]
      dsimp only [dQ]
      ring
    have hAddot_cancel : (A * A * Addot).trace + μ * (A * Addot).trace = 0 := by
      have h1 : ((A * A + μ • A) * Addot).trace =
          (A * A * Addot).trace + μ * (A * Addot).trace := by
        rw [add_mul, Matrix.trace_add, smul_mul_assoc, Matrix.trace_smul, smul_eq_mul]
      rw [← h1, hcomb_Addot, hAddot_tr0, mul_zero]
    have hAdot_quad :
        ((Adot * A + A * Adot) * Adot).trace + μ * (Adot * Adot).trace =
        ((2 : ℝ) • A * (Adot * Adot)).trace + μ * (Adot * Adot).trace := by
      have h1 : (Adot * A * Adot).trace = (A * (Adot * Adot)).trace := by
        rw [Matrix.mul_assoc Adot A Adot, Matrix.trace_mul_comm Adot (A * Adot), Matrix.mul_assoc]
      have h2 : (A * Adot * Adot).trace = (A * (Adot * Adot)).trace := by
        rw [Matrix.mul_assoc]
      rw [add_mul, Matrix.trace_add, h1, h2, smul_mul_assoc, Matrix.trace_smul, smul_eq_mul]
      ring
    have hAdot2_expand : Adot * Adot = μ ^ 2 • (A * A) - μ • (A * P₀ + P₀ * A) + P₀ * P₀ := by
      have hA_eq : Adot = μ • A - P₀ := hAdot
      rw [hA_eq]
      apply mat3_ext' <;>
        simp only [Matrix.mul_apply, Matrix.sub_apply, Matrix.add_apply, Matrix.smul_apply,
          smul_eq_mul, Fin.sum_univ_three, Fin.isValue] <;> ring
    have htr_Adot2 : (Adot * Adot).trace =
        6 * μ ^ 4 - 2 * μ * (symPart A * P₀).trace + (P₀ * P₀).trace := by
      rw [hAdot2_expand, Matrix.trace_add, Matrix.trace_sub, Matrix.trace_smul, Matrix.trace_smul,
        Matrix.trace_add, Matrix.trace_mul_comm P₀ A, smul_eq_mul, smul_eq_mul, htr_A2, hAPi]
      ring
    have htr_A_Adot2 : (A * (Adot * Adot)).trace =
        -6 * μ ^ 5 + 2 * μ ^ 2 * (symPart A * P₀).trace + (symPart A * (P₀ * P₀)).trace := by
      have h1 : A * (Adot * Adot) =
          μ ^ 2 • (A * A * A) - μ • (A * A * P₀ + A * P₀ * A) + A * (P₀ * P₀) := by
        rw [hAdot2_expand]
        simp only [mul_add, mul_sub, Matrix.mul_smul, Matrix.mul_assoc]
      have h2 : (A * P₀ * A).trace = (A * A * P₀).trace := by
        rw [Matrix.trace_mul_comm (A * P₀) A, Matrix.mul_assoc]
      rw [h1, Matrix.trace_add, Matrix.trace_sub, Matrix.trace_smul, Matrix.trace_smul,
        Matrix.trace_add, h2, smul_eq_mul, smul_eq_mul, htr_A3, hA2Pi, htr_AP2]
      ring
    have hdd_comb :
        -((Adot * A + A * Adot) * Adot + A * A * Addot).trace +
        μ * (-(Adot * Adot + A * Addot).trace) =
        6 * μ ^ 5 - 2 * μ ^ 2 * (symPart A * P₀).trace -
          ((μ • (1 : Mat3) + (2 : ℝ) • symPart A) * (P₀ * P₀)).trace := by
      rw [Matrix.trace_add, Matrix.trace_add]
      have hlin : -(((Adot * A + A * Adot) * Adot).trace + (A * A * Addot).trace) +
          μ * -((Adot * Adot).trace + (A * Addot).trace) =
          -(((Adot * A + A * Adot) * Adot).trace + μ * (Adot * Adot).trace) -
          ((A * A * Addot).trace + μ * (A * Addot).trace) := by ring
      rw [hlin, hAddot_cancel, sub_zero, hAdot_quad, smul_mul_assoc, Matrix.trace_smul,
        smul_eq_mul, htr_A_Adot2, htr_Adot2]
      have hrhs : ((μ • (1 : Mat3) + (2 : ℝ) • symPart A) * (P₀ * P₀)).trace =
          μ * (P₀ * P₀).trace + 2 * (symPart A * (P₀ * P₀)).trace := by
        rw [add_mul, Matrix.trace_add, smul_mul_assoc, one_mul, Matrix.trace_smul,
          smul_mul_assoc, Matrix.trace_smul, smul_eq_mul, smul_eq_mul]
      rw [hrhs]
      ring
    have hddD_eq :
        (27 / 2 : ℝ) * (dR ^ 2 + invR A * (-((Adot * A + A * Adot) * Adot + A * A * Addot).trace)) +
        6 * invQ A * dQ ^ 2 + 3 * (invQ A) ^ 2 * (-(Adot * Adot + A * Addot).trace) =
        27 * μ ^ 3 * (-((Adot * A + A * Adot) * Adot + A * A * Addot).trace +
          μ * (-(Adot * Adot + A * Addot).trace)) +
        (27 / 2 : ℝ) * dR ^ 2 - 18 * μ ^ 2 * dQ ^ 2 := by
      rw [hQ, hR]
      ring
    rw [hddD_eq, hdd_comb]
    have hdQ' : dQ = -6 * μ ^ 3 + (symPart A * P₀).trace := hdQ
    have hdR' : dR = 6 * μ ^ 4 - μ * (symPart A * P₀).trace := hdR
    rw [hdQ', hdR']
    ring
  · intro μ s w0 P₀ hw0 hPsym hPtr
    dsimp only
    obtain ⟨hP10, hP20, hP21⟩ := mat3_sym_entries hPsym
    have hPtr' : P₀ 0 0 + P₀ 1 1 + P₀ 2 2 = 0 := by rwa [m3_sum_expand] at hPtr
    have hP22 : P₀ 2 2 = -(P₀ 0 0 + P₀ 1 1) := by linarith only [hPtr']
    have hw0sq : w0 ^ 2 = 4 * s ^ 2 - 9 := by linarith only [hw0]
    have htrA : (Matrix.diagonal ![(-1 / 2 + s) * μ, μ, (-1 / 2 - s) * μ] +
        skewOfOmega ![0, w0 * μ, 0]).trace = 0 := by
      rw [m3_sum_expand]
      simp only [skewOfOmega, Matrix.add_apply, Matrix.diagonal_apply, Matrix.of_apply,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
        Matrix.tail_cons, Fin.isValue]
      norm_num
      ring
    have hdd_diag :
        -27 * μ ^ 2 *
          ((1 / 6 : ℝ) * ((Matrix.diagonal ![(-1 / 2 + s) * μ, μ, (-1 / 2 - s) * μ] * P₀).trace) ^ 2 +
            μ * ((μ • (1 : Mat3) + (2 : ℝ) • Matrix.diagonal ![(-1 / 2 + s) * μ, μ, (-1 / 2 - s) * μ]) *
              (P₀ * P₀)).trace) =
        -27 * μ ^ 4 *
          ((1 / 6 : ℝ) * (s * (P₀ 0 0 - P₀ 2 2) - (9 / 2 : ℝ) * P₀ 1 1) ^ 2 +
            (2 * s + 3) * (P₀ 0 1) ^ 2) +
        54 * (s - 3 / 2 : ℝ) * μ ^ 4 * (P₀ 1 2) ^ 2 := by
      simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.add_apply, Matrix.smul_apply,
        Matrix.diagonal_apply, Matrix.one_apply, smul_eq_mul, Fin.sum_univ_three,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
        Matrix.tail_cons, Fin.isValue, hP10, hP20, hP21, hP22]
      norm_num
      ring
    refine ⟨htrA, ?_, hdd_diag, ?_, ?_⟩
    · apply mat3_ext' <;>
        simp only [skewOfOmega, Matrix.mul_apply, Matrix.add_apply, Matrix.smul_apply,
          Matrix.diagonal_apply, Matrix.one_apply, Matrix.of_apply, smul_eq_mul, Fin.sum_univ_three,
          Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
          Matrix.tail_cons, Fin.isValue] <;>
        norm_num <;>
        (ring_nf; try rw [hw0sq]; ring)
    · intro hs
      rw [hdd_diag, hs]
      have hsq1 : 0 ≤ ((3 / 2 : ℝ) * (P₀ 0 0 - P₀ 2 2) - (9 / 2 : ℝ) * P₀ 1 1) ^ 2 := sq_nonneg _
      have hsq2 : 0 ≤ (P₀ 0 1) ^ 2 := sq_nonneg _
      have hμ4 : 0 ≤ μ ^ 4 := by positivity
      nlinarith only [hsq1, hsq2, hμ4]
    · intro hs hpos hzero
      rw [hdd_diag, hzero] at hpos
      have hsq1 : 0 ≤ (s * (P₀ 0 0 - P₀ 2 2) - (9 / 2 : ℝ) * P₀ 1 1) ^ 2 := sq_nonneg _
      have hsq2 : 0 ≤ (P₀ 0 1) ^ 2 := sq_nonneg _
      have hμ4 : 0 ≤ μ ^ 4 := by positivity
      have h2s3 : 0 < 2 * s + 3 := by linarith only [hs]
      have hinner : 0 ≤ (1 / 6 : ℝ) * (s * (P₀ 0 0 - P₀ 2 2) - (9 / 2 : ℝ) * P₀ 1 1) ^ 2 +
          (2 * s + 3) * (P₀ 0 1) ^ 2 := by nlinarith only [hsq1, hsq2, h2s3]
      nlinarith only [hpos, hμ4, hinner]

-- ============================================================================
-- Section 4: Theorem 46 — Global Zero-Mean Strain–Pressure-Hessian Identity
-- ============================================================================

/-- 1D continuous positivity helper: a continuous nonnegative function on `[0, L]` with a
strictly positive value at some point in `[0, L]` has strictly positive integral over `[0, L]`. -/
private lemma intervalIntegral_pos_of_nonneg_of_pos {L : ℝ} (hL : 0 < L)
    {f : ℝ → ℝ} (hcont : ContinuousOn f (Set.Icc 0 L))
    (hnn : ∀ x ∈ Set.Icc 0 L, 0 ≤ f x)
    {x0 : ℝ} (hx0 : x0 ∈ Set.Icc 0 L) (hpos : 0 < f x0) :
    0 < ∫ x in (0 : ℝ)..L, f x := by
  have hcont' := Metric.continuousOn_iff.mp hcont
  obtain ⟨δ, hδpos, hball⟩ := hcont' x0 hx0 (f x0 / 2) (by linarith only [hpos])
  set a := max 0 (x0 - δ / 2)
  set b := min L (x0 + δ / 2)
  have hab : a < b := by
    simp only [a, b, lt_min_iff, max_lt_iff]
    refine ⟨⟨hL, ?_⟩, ⟨?_, ?_⟩⟩
    · linarith only [hx0.2, hδpos]
    · linarith only [hx0.1, hδpos]
    · linarith only [hδpos]
  have ha0 : 0 ≤ a := le_max_left _ _
  have hbL : b ≤ L := min_le_left _ _
  have hsub_ge : ∀ x ∈ Set.Icc a b, f x0 / 2 ≤ f x := by
    intro x hx
    have hxIcc : x ∈ Set.Icc 0 L := ⟨le_trans ha0 hx.1, le_trans hx.2 hbL⟩
    have hdist : dist x x0 < δ := by
      rw [Real.dist_eq, abs_lt]
      have h1 : x0 - δ / 2 ≤ x := le_trans (le_max_right _ _) hx.1
      have h2 : x ≤ x0 + δ / 2 := le_trans hx.2 (min_le_right _ _)
      constructor <;> linarith only [h1, h2, hδpos]
    have hlt := hball x hxIcc hdist
    rw [Real.dist_eq, abs_lt] at hlt
    linarith only [hlt.1]
  have hint_all : IntervalIntegrable f volume 0 L :=
    hcont.intervalIntegrable_of_Icc (le_of_lt hL)
  have hint_0a : IntervalIntegrable f volume 0 a :=
    (hcont.mono (Set.Icc_subset_Icc_right (le_trans (le_of_lt hab) hbL))).intervalIntegrable_of_Icc ha0
  have hint_ab : IntervalIntegrable f volume a b :=
    (hcont.mono (Set.Icc_subset_Icc ha0 hbL)).intervalIntegrable_of_Icc (le_of_lt hab)
  have hint_bL : IntervalIntegrable f volume b L :=
    (hcont.mono (Set.Icc_subset_Icc_left (le_trans ha0 (le_of_lt hab)))).intervalIntegrable_of_Icc hbL
  have hsplit : ∫ x in (0 : ℝ)..L, f x =
      (∫ x in (0 : ℝ)..a, f x) + (∫ x in a..b, f x) + (∫ x in b..L, f x) := by
    have h1 := (intervalIntegral.integral_add_adjacent_intervals hint_0a hint_ab).symm
    have hint_0b : IntervalIntegrable f volume 0 b :=
      (hcont.mono (Set.Icc_subset_Icc_right hbL)).intervalIntegrable_of_Icc (le_trans ha0 (le_of_lt hab))
    have h2 := (intervalIntegral.integral_add_adjacent_intervals hint_0b hint_bL).symm
    linarith only [h1, h2]
  have hI0a : 0 ≤ ∫ x in (0 : ℝ)..a, f x :=
    intervalIntegral.integral_nonneg ha0 fun x hx =>
      hnn x ⟨hx.1, le_trans hx.2 (le_trans (le_of_lt hab) hbL)⟩
  have hIbL : 0 ≤ ∫ x in b..L, f x :=
    intervalIntegral.integral_nonneg hbL fun x hx =>
      hnn x ⟨le_trans (le_trans ha0 (le_of_lt hab)) hx.1, hx.2⟩
  have hIab : (f x0 / 2) * (b - a) ≤ ∫ x in a..b, f x := by
    have hconst : ∫ _x in a..b, (f x0 / 2) = (f x0 / 2) * (b - a) := by
      rw [intervalIntegral.integral_const, smul_eq_mul]; ring
    rw [← hconst]
    exact intervalIntegral.integral_mono_on (le_of_lt hab) intervalIntegrable_const hint_ab hsub_ge
  have hpos_ab : 0 < (f x0 / 2) * (b - a) := by nlinarith only [hpos, hab]
  linarith only [hsplit, hI0a, hIbL, hIab, hpos_ab]

/-- Swap of two `intervalIntegral`s for a continuous function on `[0, L] × [0, L]`. -/
private lemma intervalIntegral_swap_cont {L : ℝ} (hL : 0 ≤ L) {g : ℝ → ℝ → ℝ}
    (hg : ContinuousOn (fun p : ℝ × ℝ => g p.1 p.2) (Set.Icc 0 L ×ˢ Set.Icc 0 L)) :
    (∫ x in (0 : ℝ)..L, ∫ y in (0 : ℝ)..L, g x y) =
    (∫ y in (0 : ℝ)..L, ∫ x in (0 : ℝ)..L, g x y) := by
  have hIoc_sub : Set.Ioc (0 : ℝ) L ×ˢ Set.Ioc (0 : ℝ) L ⊆ Set.Icc (0 : ℝ) L ×ˢ Set.Icc (0 : ℝ) L :=
    Set.prod_mono Set.Ioc_subset_Icc_self Set.Ioc_subset_Icc_self
  have hcomp : IsCompact (Set.Icc (0 : ℝ) L ×ˢ Set.Icc (0 : ℝ) L) :=
    isCompact_Icc.prod isCompact_Icc
  have hint_prod : Integrable (fun p : ℝ × ℝ => g p.1 p.2)
      ((volume.restrict (Set.Ioc (0 : ℝ) L)).prod (volume.restrict (Set.Ioc (0 : ℝ) L))) := by
    have h1 : IntegrableOn (fun p : ℝ × ℝ => g p.1 p.2)
        (Set.Icc (0 : ℝ) L ×ˢ Set.Icc (0 : ℝ) L) (volume.prod volume) :=
      hg.integrableOn_compact hcomp
    have h2 := h1.mono_set hIoc_sub
    simpa only [IntegrableOn, ← Measure.prod_restrict] using h2
  simp only [intervalIntegral.integral_of_le hL]
  exact MeasureTheory.integral_integral_swap hint_prod

/-- **Theorem 46 (Global Zero-Mean Spatial Redistribution Identity `∫ tr(S Π°) = 0` & Two-Sign Law):**
1. **Exact pointwise divergence form:** for any `u : Vec3`, `A : Mat3` (`A.trace = 0`), symmetric
   `Π : Mat3`, and Schwarz-symmetric third pressure partials (`∑_j ∂_j Π_{ji} = ∂_i Δp`),
   the traceless strain–pressure-Hessian coupling equals the exact spatial divergence of
   `G_j = (Π u)_j - (Δp) u_j`:
   `tr(symPart A * (Π - (Δp/3) I)) = ∑_j (∑_i (∂_j Π_{ji} u_i + Π_{ji} A_{ij}) - ∂_j(Δp) u_j - Δp A_{jj})`.
2. **Exact 3D periodic box integral `∫₀ᴸ ∫₀ᴸ ∫₀ᴸ tr(S Π°) = 0`:** for any `L > 0` and any
   `L`-periodic continuous vector field `G = (G_x, G_y, G_z)` on `[0, L]³` with continuous
   partial derivatives `dGx, dGy, dGz` obeying `tr(S Π°) = dGx + dGy + dGz`, the 3D Lebesgue
   box integral vanishes identically:
   `∫ x in 0..L, ∫ y in 0..L, ∫ z in 0..L, (dGx x y z + dGy x y z + dGz x y z) = 0`.
3. **Two-Sign Spatial Redistribution Corollary:** any continuous scalar field `f` on `[0, L]³`
   (`L > 0`) with zero 3D integral and `f(x₀, y₀, z₀) ≠ 0` must attain BOTH a strictly positive
   value `f(p₊) > 0` AND a strictly negative value `f(p₋) < 0` on `[0, L]³` — ruling out any
   globally one-signed `-tr(S Π°)` brake. -/
theorem global_zero_mean_strain_pressure_hessian_torus :
    (∀ (u dΔp : Vec3) (A P : Mat3) (dP : Fin 3 → Mat3),
      A.trace = 0 → Pᵀ = P →
      (∀ i : Fin 3, ∑ j : Fin 3, dP j j i = dΔp i) →
      let P₀ := P - (P.trace / 3) • (1 : Mat3)
      (symPart A * P₀).trace =
        ∑ j : Fin 3,
          ((∑ i : Fin 3, (dP j j i * u i + P j i * A i j)) -
            (dΔp j * u j + P.trace * A j j))) ∧
    (∀ (L : ℝ) (Gx Gy Gz dGx dGy dGz : ℝ → ℝ → ℝ → ℝ),
      0 < L →
      (∀ y z, ∀ x ∈ Set.Icc 0 L, HasDerivAt (fun t => Gx t y z) (dGx x y z) x) →
      (∀ x z, ∀ y ∈ Set.Icc 0 L, HasDerivAt (fun t => Gy x t z) (dGy x y z) y) →
      (∀ x y, ∀ z ∈ Set.Icc 0 L, HasDerivAt (fun t => Gz x y t) (dGz x y z) z) →
      (∀ y z, Gx L y z = Gx 0 y z) →
      (∀ x z, Gy x L z = Gy x 0 z) →
      (∀ x y, Gz x y L = Gz x y 0) →
      ContinuousOn (fun p : ℝ × ℝ × ℝ => dGx p.1 p.2.1 p.2.2)
        (Set.Icc 0 L ×ˢ (Set.Icc 0 L ×ˢ Set.Icc 0 L)) →
      ContinuousOn (fun p : ℝ × ℝ × ℝ => dGy p.1 p.2.1 p.2.2)
        (Set.Icc 0 L ×ˢ (Set.Icc 0 L ×ˢ Set.Icc 0 L)) →
      ContinuousOn (fun p : ℝ × ℝ × ℝ => dGz p.1 p.2.1 p.2.2)
        (Set.Icc 0 L ×ˢ (Set.Icc 0 L ×ˢ Set.Icc 0 L)) →
      ∫ x in (0 : ℝ)..L, ∫ y in (0 : ℝ)..L, ∫ z in (0 : ℝ)..L,
        (dGx x y z + dGy x y z + dGz x y z) = 0) ∧
    (∀ (L : ℝ) (f : ℝ → ℝ → ℝ → ℝ),
      0 < L →
      ContinuousOn (fun p : ℝ × ℝ × ℝ => f p.1 p.2.1 p.2.2)
        (Set.Icc 0 L ×ˢ (Set.Icc 0 L ×ˢ Set.Icc 0 L)) →
      (∫ x in (0 : ℝ)..L, ∫ y in (0 : ℝ)..L, ∫ z in (0 : ℝ)..L, f x y z) = 0 →
      (∃ x0 ∈ Set.Icc 0 L, ∃ y0 ∈ Set.Icc 0 L, ∃ z0 ∈ Set.Icc 0 L, f x0 y0 z0 ≠ 0) →
      (∃ x1 ∈ Set.Icc 0 L, ∃ y1 ∈ Set.Icc 0 L, ∃ z1 ∈ Set.Icc 0 L, 0 < f x1 y1 z1) ∧
      (∃ x2 ∈ Set.Icc 0 L, ∃ y2 ∈ Set.Icc 0 L, ∃ z2 ∈ Set.Icc 0 L, f x2 y2 z2 < 0)) := by
  refine ⟨?_, ?_, ?_⟩
  · intro u dΔp A P dP hAtr hPsym hSchwarz
    dsimp only
    obtain ⟨hP10, hP20, hP21⟩ := mat3_sym_entries hPsym
    have htr : A 0 0 + A 1 1 + A 2 2 = 0 := by rwa [m3_sum_expand] at hAtr
    have hS0 : dP 0 0 0 + dP 1 1 0 + dP 2 2 0 = dΔp 0 := by
      simpa only [Fin.sum_univ_three, Fin.isValue, add_assoc] using hSchwarz 0
    have hS1 : dP 0 0 1 + dP 1 1 1 + dP 2 2 1 = dΔp 1 := by
      simpa only [Fin.sum_univ_three, Fin.isValue, add_assoc] using hSchwarz 1
    have hS2 : dP 0 0 2 + dP 1 1 2 + dP 2 2 2 = dΔp 2 := by
      simpa only [Fin.sum_univ_three, Fin.isValue, add_assoc] using hSchwarz 2
    simp only [symPart, Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.add_apply,
      Matrix.sub_apply, Matrix.smul_apply, Matrix.transpose_apply, Matrix.one_apply, smul_eq_mul,
      Fin.sum_univ_three, Fin.isValue, hP10, hP20, hP21]
    norm_num
    linear_combination
      (P 0 0 + P 1 1 + P 2 2) * (2 / 3 : ℝ) * htr - u 0 * hS0 - u 1 * hS1 - u 2 * hS2
  · intro L Gx Gy Gz dGx dGy dGz hL hdGx hdGy hdGz hperX hperY hperZ hcX hcY hcZ
    have hL0 : 0 ≤ L := le_of_lt hL
    have hcont_z : ∀ (h : ℝ → ℝ → ℝ → ℝ),
        ContinuousOn (fun p : ℝ × ℝ × ℝ => h p.1 p.2.1 p.2.2)
          (Set.Icc 0 L ×ˢ (Set.Icc 0 L ×ˢ Set.Icc 0 L)) →
        ∀ x ∈ Set.Icc 0 L, ∀ y ∈ Set.Icc 0 L,
          IntervalIntegrable (fun z => h x y z) volume 0 L := by
      intro h hc x hx y hy
      have h1 : ContinuousOn (fun z => h x y z) (Set.Icc 0 L) :=
        hc.comp (continuous_const.prodMk (continuous_const.prodMk continuous_id)).continuousOn
          fun z hz => ⟨hx, hy, hz⟩
      exact h1.intervalIntegrable_of_Icc hL0
    have hcont_intz : ∀ (h : ℝ → ℝ → ℝ → ℝ),
        ContinuousOn (fun p : ℝ × ℝ × ℝ => h p.1 p.2.1 p.2.2)
          (Set.Icc 0 L ×ˢ (Set.Icc 0 L ×ˢ Set.Icc 0 L)) →
        ContinuousOn (fun q : ℝ × ℝ => ∫ z in (0 : ℝ)..L, h q.1 q.2 z)
          (Set.Icc 0 L ×ˢ Set.Icc 0 L) := by
      intro h hc
      have hcomp3 : IsCompact (Set.Icc (0 : ℝ) L ×ˢ (Set.Icc (0 : ℝ) L ×ˢ Set.Icc (0 : ℝ) L)) :=
        isCompact_Icc.prod (isCompact_Icc.prod isCompact_Icc)
      have hunif := hcomp3.uniformContinuousOn_of_continuous hc
      rw [Metric.continuousOn_iff]
      intro q hq ε hε
      rw [Metric.uniformContinuousOn_iff] at hunif
      obtain ⟨δ, hδpos, hδ⟩ := hunif (ε / (2 * L)) (by positivity)
      refine ⟨δ, hδpos, fun q' hq' hdist => ?_⟩
      have hsub : ∀ z ∈ Set.Icc 0 L, |h q'.1 q'.2 z - h q.1 q.2 z| ≤ ε / (2 * L) := by
        intro z hz
        have hd3 : dist (q'.1, (q'.2, z)) (q.1, (q.2, z)) < δ := by
          simpa only [Prod.dist_eq, dist_self, max_eq_left dist_nonneg] using hdist
        exact le_of_lt (hδ (q'.1, (q'.2, z)) ⟨hq'.1, hq'.2, hz⟩ (q.1, (q.2, z)) ⟨hq.1, hq.2, hz⟩ hd3)
      have hiz1 := hcont_z h hc q'.1 hq'.1 q'.2 hq'.2
      have hiz2 := hcont_z h hc q.1 hq.1 q.2 hq.2
      rw [Real.dist_eq, ← intervalIntegral.integral_sub hiz1 hiz2]
      have habs : |∫ z in (0 : ℝ)..L, (h q'.1 q'.2 z - h q.1 q.2 z)| ≤
          ∫ z in (0 : ℝ)..L, |h q'.1 q'.2 z - h q.1 q.2 z| :=
        intervalIntegral.abs_integral_le_integral_abs hL0
      have hle : ∫ z in (0 : ℝ)..L, |h q'.1 q'.2 z - h q.1 q.2 z| ≤
          ∫ _z in (0 : ℝ)..L, (ε / (2 * L)) :=
        intervalIntegral.integral_mono_on hL0 (hiz1.sub hiz2).abs intervalIntegrable_const hsub
      have hcval : ∫ _z in (0 : ℝ)..L, (ε / (2 * L)) = ε / 2 := by
        rw [intervalIntegral.integral_const, smul_eq_mul]
        field_simp [ne_of_gt hL]
        ring
      linarith only [habs, hle, hcval, hε]
    -- Split the 3D integral linearly into X, Y, Z pieces
    have hsplit_z : ∀ x ∈ Set.Icc 0 L, ∀ y ∈ Set.Icc 0 L,
        (∫ z in (0 : ℝ)..L, (dGx x y z + dGy x y z + dGz x y z)) =
        (∫ z in (0 : ℝ)..L, dGx x y z) + (∫ z in (0 : ℝ)..L, dGy x y z) +
          (∫ z in (0 : ℝ)..L, dGz x y z) := by
      intro x hx y hy
      have i1 := hcont_z dGx hcX x hx y hy
      have i2 := hcont_z dGy hcY x hx y hy
      have i3 := hcont_z dGz hcZ x hx y hy
      rw [intervalIntegral.integral_add (i1.add i2) i3, intervalIntegral.integral_add i1 i2]
    have hIz_zero : ∀ x ∈ Set.Icc 0 L, ∀ y ∈ Set.Icc 0 L,
        (∫ z in (0 : ℝ)..L, dGz x y z) = 0 := by
      intro x hx y hy
      have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
        (fun z hz => hdGz x y z (by simpa only [Set.uIcc_of_le hL0] using hz))
        (hcont_z dGz hcZ x hx y hy)
      rw [hftc, hperZ x y, sub_self]
    have hcX2 := hcont_intz dGx hcX
    have hcY2 := hcont_intz dGy hcY
    have hsplit_y : ∀ x ∈ Set.Icc 0 L,
        (∫ y in (0 : ℝ)..L, ∫ z in (0 : ℝ)..L, (dGx x y z + dGy x y z + dGz x y z)) =
        (∫ y in (0 : ℝ)..L, ∫ z in (0 : ℝ)..L, dGx x y z) +
        (∫ y in (0 : ℝ)..L, ∫ z in (0 : ℝ)..L, dGy x y z) := by
      intro x hx
      have hcongr : (∫ y in (0 : ℝ)..L, ∫ z in (0 : ℝ)..L, (dGx x y z + dGy x y z + dGz x y z)) =
          ∫ y in (0 : ℝ)..L, ((∫ z in (0 : ℝ)..L, dGx x y z) + (∫ z in (0 : ℝ)..L, dGy x y z)) := by
        apply intervalIntegral.integral_congr
        intro y hy
        dsimp only
        have hy' : y ∈ Set.Icc 0 L := by simpa only [Set.uIcc_of_le hL0] using hy
        rw [hsplit_z x hx y hy', hIz_zero x hx y hy', add_zero]
      rw [hcongr]
      have iy1 : IntervalIntegrable (fun y => ∫ z in (0 : ℝ)..L, dGx x y z) volume 0 L :=
        (hcX2.comp (continuous_const.prodMk continuous_id).continuousOn fun y hy => ⟨hx, hy⟩).intervalIntegrable_of_Icc hL0
      have iy2 : IntervalIntegrable (fun y => ∫ z in (0 : ℝ)..L, dGy x y z) volume 0 L :=
        (hcY2.comp (continuous_const.prodMk continuous_id).continuousOn fun y hy => ⟨hx, hy⟩).intervalIntegrable_of_Icc hL0
      exact intervalIntegral.integral_add iy1 iy2
    have hIy_zero : ∀ x ∈ Set.Icc 0 L,
        (∫ y in (0 : ℝ)..L, ∫ z in (0 : ℝ)..L, dGy x y z) = 0 := by
      intro x hx
      have hcyz : ContinuousOn (fun p : ℝ × ℝ => dGy x p.1 p.2) (Set.Icc 0 L ×ˢ Set.Icc 0 L) :=
        hcY.comp (continuous_const.prodMk continuous_id).continuousOn fun p hp => ⟨hx, hp.1, hp.2⟩
      rw [intervalIntegral_swap_cont hL0 hcyz]
      have hinner : ∀ z ∈ Set.Icc 0 L, (∫ y in (0 : ℝ)..L, dGy x y z) = 0 := by
        intro z hz
        have hyc : IntervalIntegrable (fun y => dGy x y z) volume 0 L :=
          (hcyz.comp (continuous_id.prodMk continuous_const).continuousOn
            fun y hy => ⟨hy, hz⟩).intervalIntegrable_of_Icc hL0
        have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
          (fun y hy => hdGy x z y (by simpa only [Set.uIcc_of_le hL0] using hy)) hyc
        rw [hftc, hperY x z, sub_self]
      have hcongr : (∫ z in (0 : ℝ)..L, ∫ y in (0 : ℝ)..L, dGy x y z) = ∫ _z in (0 : ℝ)..L, (0 : ℝ) := by
        apply intervalIntegral.integral_congr
        intro z hz
        exact hinner z (by simpa only [Set.uIcc_of_le hL0] using hz)
      rw [hcongr, intervalIntegral.integral_zero]
    -- Reduce the entire 3D integral to ∫ x, ∫ y, ∫ z, dGx x y z, then swap x inside!
    have hred : (∫ x in (0 : ℝ)..L, ∫ y in (0 : ℝ)..L, ∫ z in (0 : ℝ)..L,
          (dGx x y z + dGy x y z + dGz x y z)) =
        ∫ x in (0 : ℝ)..L, ∫ y in (0 : ℝ)..L, ∫ z in (0 : ℝ)..L, dGx x y z := by
      apply intervalIntegral.integral_congr
      intro x hx
      dsimp only
      have hx' : x ∈ Set.Icc 0 L := by simpa only [Set.uIcc_of_le hL0] using hx
      rw [hsplit_y x hx', hIy_zero x hx', add_zero]
    rw [hred, intervalIntegral_swap_cont hL0 hcX2]
    have hIx_zero : ∀ y ∈ Set.Icc 0 L,
        (∫ x in (0 : ℝ)..L, ∫ z in (0 : ℝ)..L, dGx x y z) = 0 := by
      intro y hy
      have hcxz : ContinuousOn (fun p : ℝ × ℝ => dGx p.1 y p.2) (Set.Icc 0 L ×ˢ Set.Icc 0 L) :=
        hcX.comp (continuous_fst.prodMk (continuous_const.prodMk continuous_snd)).continuousOn
          fun p hp => ⟨hp.1, hy, hp.2⟩
      rw [intervalIntegral_swap_cont hL0 hcxz]
      have hinner : ∀ z ∈ Set.Icc 0 L, (∫ x in (0 : ℝ)..L, dGx x y z) = 0 := by
        intro z hz
        have hxc : IntervalIntegrable (fun x => dGx x y z) volume 0 L :=
          (hcxz.comp (continuous_id.prodMk continuous_const).continuousOn
            fun x hx => ⟨hx, hz⟩).intervalIntegrable_of_Icc hL0
        have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
          (fun x hx => hdGx y z x (by simpa only [Set.uIcc_of_le hL0] using hx)) hxc
        rw [hftc, hperX y z, sub_self]
      have hcongr : (∫ z in (0 : ℝ)..L, ∫ x in (0 : ℝ)..L, dGx x y z) = ∫ _z in (0 : ℝ)..L, (0 : ℝ) := by
        apply intervalIntegral.integral_congr
        intro z hz
        exact hinner z (by simpa only [Set.uIcc_of_le hL0] using hz)
      rw [hcongr, intervalIntegral.integral_zero]
    have hfinal : (∫ y in (0 : ℝ)..L, ∫ x in (0 : ℝ)..L, ∫ z in (0 : ℝ)..L, dGx x y z) =
        ∫ _y in (0 : ℝ)..L, (0 : ℝ) := by
      apply intervalIntegral.integral_congr
      intro y hy
      exact hIx_zero y (by simpa only [Set.uIcc_of_le hL0] using hy)
    rw [hfinal, intervalIntegral.integral_zero]
  · -- Two-Sign Spatial Redistribution Corollary
    intro L f hL hc hzero ⟨x0, hx0, y0, hy0, z0, hz0, hne⟩
    have hL0 : 0 ≤ L := le_of_lt hL
    -- Helper: if g ≥ 0 on [0, L]^3, continuous, and g(x0,y0,z0) > 0, then ∭ g > 0
    have h3pos : ∀ g : ℝ → ℝ → ℝ → ℝ,
        ContinuousOn (fun p : ℝ × ℝ × ℝ => g p.1 p.2.1 p.2.2)
          (Set.Icc 0 L ×ˢ (Set.Icc 0 L ×ˢ Set.Icc 0 L)) →
        (∀ x ∈ Set.Icc 0 L, ∀ y ∈ Set.Icc 0 L, ∀ z ∈ Set.Icc 0 L, 0 ≤ g x y z) →
        0 < g x0 y0 z0 →
        0 < ∫ x in (0 : ℝ)..L, ∫ y in (0 : ℝ)..L, ∫ z in (0 : ℝ)..L, g x y z := by
      intro g hgc hgnn hgpos
      -- Continuity of 1st and 2nd partial integrals
      have hgz_cont : ContinuousOn (fun q : ℝ × ℝ => ∫ z in (0 : ℝ)..L, g q.1 q.2 z)
          (Set.Icc 0 L ×ˢ Set.Icc 0 L) := by
        have hcomp3 : IsCompact (Set.Icc (0 : ℝ) L ×ˢ (Set.Icc (0 : ℝ) L ×ˢ Set.Icc (0 : ℝ) L)) :=
          isCompact_Icc.prod (isCompact_Icc.prod isCompact_Icc)
        have hunif := hcomp3.uniformContinuousOn_of_continuous hgc
        rw [Metric.continuousOn_iff]
        intro q hq ε hε
        rw [Metric.uniformContinuousOn_iff] at hunif
        obtain ⟨δ, hδpos, hδ⟩ := hunif (ε / (2 * L)) (by positivity)
        refine ⟨δ, hδpos, fun q' hq' hdist => ?_⟩
        have hsub : ∀ z ∈ Set.Icc 0 L, |g q'.1 q'.2 z - g q.1 q.2 z| ≤ ε / (2 * L) := by
          intro z hz
          have hd3 : dist (q'.1, (q'.2, z)) (q.1, (q.2, z)) < δ := by
            simpa only [Prod.dist_eq, dist_self, max_eq_left dist_nonneg] using hdist
          exact le_of_lt (hδ (q'.1, (q'.2, z)) ⟨hq'.1, hq'.2, hz⟩ (q.1, (q.2, z)) ⟨hq.1, hq.2, hz⟩ hd3)
        have hiz1 : IntervalIntegrable (fun z => g q'.1 q'.2 z) volume 0 L :=
          (hgc.comp (continuous_const.prodMk (continuous_const.prodMk continuous_id)).continuousOn
            fun z hz => ⟨hq'.1, hq'.2, hz⟩).intervalIntegrable_of_Icc hL0
        have hiz2 : IntervalIntegrable (fun z => g q.1 q.2 z) volume 0 L :=
          (hgc.comp (continuous_const.prodMk (continuous_const.prodMk continuous_id)).continuousOn
            fun z hz => ⟨hq.1, hq.2, hz⟩).intervalIntegrable_of_Icc hL0
        rw [Real.dist_eq, ← intervalIntegral.integral_sub hiz1 hiz2]
        have habs : |∫ z in (0 : ℝ)..L, (g q'.1 q'.2 z - g q.1 q.2 z)| ≤
            ∫ z in (0 : ℝ)..L, |g q'.1 q'.2 z - g q.1 q.2 z| :=
          intervalIntegral.abs_integral_le_integral_abs hL0
        have hle := intervalIntegral.integral_mono_on hL0 (hiz1.sub hiz2).abs intervalIntegrable_const hsub
        have hcval : ∫ _z in (0 : ℝ)..L, (ε / (2 * L)) = ε / 2 := by
          rw [intervalIntegral.integral_const, smul_eq_mul]; field_simp [ne_of_gt hL]; ring
        linarith only [habs, hle, hcval, hε]
      have hgy_cont : ContinuousOn (fun x => ∫ y in (0 : ℝ)..L, ∫ z in (0 : ℝ)..L, g x y z)
          (Set.Icc 0 L) := by
        have hcomp2 : IsCompact (Set.Icc (0 : ℝ) L ×ˢ Set.Icc (0 : ℝ) L) :=
          isCompact_Icc.prod isCompact_Icc
        have hunif := hcomp2.uniformContinuousOn_of_continuous hgz_cont
        rw [Metric.continuousOn_iff]
        intro x hx ε hε
        rw [Metric.uniformContinuousOn_iff] at hunif
        obtain ⟨δ, hδpos, hδ⟩ := hunif (ε / (2 * L)) (by positivity)
        refine ⟨δ, hδpos, fun x' hx' hdist => ?_⟩
        have hsub : ∀ y ∈ Set.Icc 0 L,
            |(∫ z in (0 : ℝ)..L, g x' y z) - (∫ z in (0 : ℝ)..L, g x y z)| ≤ ε / (2 * L) := by
          intro y hy
          have hd2 : dist (x', y) (x, y) < δ := by
            simpa only [Prod.dist_eq, dist_self, max_eq_left dist_nonneg] using hdist
          exact le_of_lt (hδ (x', y) ⟨hx', hy⟩ (x, y) ⟨hx, hy⟩ hd2)
        have hiy1 : IntervalIntegrable (fun y => ∫ z in (0 : ℝ)..L, g x' y z) volume 0 L :=
          (hgz_cont.comp (continuous_const.prodMk continuous_id).continuousOn fun y hy => ⟨hx', hy⟩).intervalIntegrable_of_Icc hL0
        have hiy2 : IntervalIntegrable (fun y => ∫ z in (0 : ℝ)..L, g x y z) volume 0 L :=
          (hgz_cont.comp (continuous_const.prodMk continuous_id).continuousOn fun y hy => ⟨hx, hy⟩).intervalIntegrable_of_Icc hL0
        rw [Real.dist_eq, ← intervalIntegral.integral_sub hiy1 hiy2]
        have habs : |∫ y in (0 : ℝ)..L, ((∫ z in (0 : ℝ)..L, g x' y z) - (∫ z in (0 : ℝ)..L, g x y z))| ≤
            ∫ y in (0 : ℝ)..L, |(∫ z in (0 : ℝ)..L, g x' y z) - (∫ z in (0 : ℝ)..L, g x y z)| :=
          intervalIntegral.abs_integral_le_integral_abs hL0
        have hle := intervalIntegral.integral_mono_on hL0 (hiy1.sub hiy2).abs intervalIntegrable_const hsub
        have hcval : ∫ _y in (0 : ℝ)..L, (ε / (2 * L)) = ε / 2 := by
          rw [intervalIntegral.integral_const, smul_eq_mul]; field_simp [ne_of_gt hL]; ring
        linarith only [habs, hle, hcval, hε]
      have hz_pos : 0 < ∫ z in (0 : ℝ)..L, g x0 y0 z :=
        intervalIntegral_pos_of_nonneg_of_pos hL
          (hgc.comp (continuous_const.prodMk (continuous_const.prodMk continuous_id)).continuousOn
            fun z hz => ⟨hx0, hy0, hz⟩)
          (fun z hz => hgnn x0 hx0 y0 hy0 z hz) hz0 hgpos
      have hy_pos : 0 < ∫ y in (0 : ℝ)..L, ∫ z in (0 : ℝ)..L, g x0 y z :=
        intervalIntegral_pos_of_nonneg_of_pos hL
          (hgz_cont.comp (continuous_const.prodMk continuous_id).continuousOn fun y hy => ⟨hx0, hy⟩)
          (fun y hy => intervalIntegral.integral_nonneg hL0 fun z hz => hgnn x0 hx0 y hy z hz)
          hy0 hz_pos
      exact intervalIntegral_pos_of_nonneg_of_pos hL hgy_cont
        (fun x hx => intervalIntegral.integral_nonneg hL0 fun y hy =>
          intervalIntegral.integral_nonneg hL0 fun z hz => hgnn x hx y hy z hz)
        hx0 hy_pos
    rcases lt_or_gt_of_ne hne with hneg0 | hpos0
    · refine ⟨?_, ⟨x0, hx0, y0, hy0, z0, hz0, hneg0⟩⟩
      by_contra hno
      push Not at hno
      have hneg_pos := h3pos (fun x y z => -f x y z) hc.neg
        (fun x hx y hy z hz => by linarith only [hno x hx y hy z hz])
        (by linarith only [hneg0])
      have hneg_zero : (∫ x in (0 : ℝ)..L, ∫ y in (0 : ℝ)..L, ∫ z in (0 : ℝ)..L, -f x y z) = 0 := by
        simp only [intervalIntegral.integral_neg, hzero, neg_zero]
      linarith only [hneg_pos, hneg_zero]
    · refine ⟨⟨x0, hx0, y0, hy0, z0, hz0, hpos0⟩, ?_⟩
      by_contra hno
      push Not at hno
      have hpos_int := h3pos f hc
        (fun x hx y hy z hz => hno x hx y hy z hz) hpos0
      linarith only [hpos_int, hzero]

-- ============================================================================
-- Section 5: Theorem 47 — Axisymmetric Swirling-Tube Decoupling & Integrable
--            sech/tanh Self-Decompression Cap
-- ============================================================================

/-- Smooth axisymmetric swirling-tube velocity field `u_swirl(x,y,z) = (-y f(x²+y², z), x f(x²+y², z), 0)`. -/
def swirlVel (f : ℝ → ℝ → ℝ) (x : Vec3) : Vec3 :=
  ![-x 1 * f (x 0 ^ 2 + x 1 ^ 2) (x 2),
     x 0 * f (x 0 ^ 2 + x 1 ^ 2) (x 2),
     0]

/-- Exact analytical Jacobian of `swirlVel f` given `f_u = ∂f/∂(r²)` and `f_z = ∂f/∂z`. -/
def swirlJac (f fu fz : ℝ) (x : Vec3) : Mat3 :=
  Matrix.of
    ![![-2 * x 0 * x 1 * fu, -(f + 2 * x 1 ^ 2 * fu), -x 1 * fz],
      ![f + 2 * x 0 ^ 2 * fu, 2 * x 0 * x 1 * fu, x 0 * fz],
      ![0, 0, 0]]

private lemma swirlVel_hasDerivAt (f : ℝ → ℝ → ℝ) (x : Vec3) (fu fz : ℝ)
    (hfu : HasDerivAt (fun u => f u (x 2)) fu (x 0 ^ 2 + x 1 ^ 2))
    (hfz : HasDerivAt (fun z => f (x 0 ^ 2 + x 1 ^ 2) z) fz (x 2)) :
    ∀ i j : Fin 3,
      HasDerivAt (fun t : ℝ => swirlVel f (Function.update x j (x j + t)) i)
        (swirlJac (f (x 0 ^ 2 + x 1 ^ 2) (x 2)) fu fz x i j) 0 := by
  intro i j
  have hx0 : HasDerivAt (fun t : ℝ => (x 0 + t) ^ 2 + x 1 ^ 2) (2 * x 0) (0 : ℝ) := by
    have h1 : HasDerivAt (fun t : ℝ => x 0 + t) 1 (0 : ℝ) := (hasDerivAt_id' (0 : ℝ)).const_add (x 0)
    have h2 : HasDerivAt (fun t : ℝ => (x 0 + t) ^ 2 + x 1 ^ 2)
        ((1 * (x 0 + 0) + (x 0 + 0) * 1)) (0 : ℝ) := by
      convert (h1.mul h1).add_const (x 1 ^ 2) using 1
      funext t; simp only [Pi.mul_apply]; ring
    convert h2 using 1; ring
  have hx1 : HasDerivAt (fun t : ℝ => x 0 ^ 2 + (x 1 + t) ^ 2) (2 * x 1) (0 : ℝ) := by
    have h1 : HasDerivAt (fun t : ℝ => x 1 + t) 1 (0 : ℝ) := (hasDerivAt_id' (0 : ℝ)).const_add (x 1)
    have h2 : HasDerivAt (fun t : ℝ => x 0 ^ 2 + (x 1 + t) ^ 2)
        ((1 * (x 1 + 0) + (x 1 + 0) * 1)) (0 : ℝ) := by
      convert (h1.mul h1).const_add (x 0 ^ 2) using 1
      funext t; simp only [Pi.mul_apply]; ring
    convert h2 using 1; ring
  have hfx0 : HasDerivAt (fun t : ℝ => f ((x 0 + t) ^ 2 + x 1 ^ 2) (x 2)) (fu * (2 * x 0)) (0 : ℝ) := by
    have hfu' : HasDerivAt (fun u => f u (x 2)) fu ((x 0 + 0) ^ 2 + x 1 ^ 2) := by
      simpa only [add_zero] using hfu
    simpa only [Function.comp_def] using hfu'.comp (0 : ℝ) hx0
  have hfx1 : HasDerivAt (fun t : ℝ => f (x 0 ^ 2 + (x 1 + t) ^ 2) (x 2)) (fu * (2 * x 1)) (0 : ℝ) := by
    have hfu' : HasDerivAt (fun u => f u (x 2)) fu (x 0 ^ 2 + (x 1 + 0) ^ 2) := by
      simpa only [add_zero] using hfu
    simpa only [Function.comp_def] using hfu'.comp (0 : ℝ) hx1
  have hfx2 : HasDerivAt (fun t : ℝ => f (x 0 ^ 2 + x 1 ^ 2) (x 2 + t)) fz (0 : ℝ) := by
    have h1 : HasDerivAt (fun t : ℝ => x 2 + t) 1 (0 : ℝ) := (hasDerivAt_id' (0 : ℝ)).const_add (x 2)
    have hfz' : HasDerivAt (fun z => f (x 0 ^ 2 + x 1 ^ 2) z) fz (x 2 + 0) := by
      simpa only [add_zero] using hfz
    simpa only [Function.comp_def, mul_one] using hfz'.comp (0 : ℝ) h1
  match i, j with
  | 0, 0 =>
    have heq : (fun t : ℝ => swirlVel f (Function.update x 0 (x 0 + t)) 0) =
        fun t => -x 1 * f ((x 0 + t) ^ 2 + x 1 ^ 2) (x 2) := by
      funext t; simp [swirlVel, Function.update]
    rw [heq]
    simp only [swirlJac, Matrix.of_apply, Matrix.cons_val_zero, Fin.isValue]
    convert hfx0.const_mul (-x 1) using 1; ring
  | 0, 1 =>
    have heq : (fun t : ℝ => swirlVel f (Function.update x 1 (x 1 + t)) 0) =
        fun t => -(x 1 + t) * f (x 0 ^ 2 + (x 1 + t) ^ 2) (x 2) := by
      funext t; simp [swirlVel, Function.update]
    rw [heq]
    simp only [swirlJac, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Fin.isValue]
    have h1 : HasDerivAt (fun t : ℝ => -(x 1 + t)) (-1) (0 : ℝ) :=
      ((hasDerivAt_id' (0 : ℝ)).const_add (x 1)).neg
    have h2 := h1.mul hfx1
    convert h2 using 1
    simp only [add_zero]; ring
  | 0, 2 =>
    have heq : (fun t : ℝ => swirlVel f (Function.update x 2 (x 2 + t)) 0) =
        fun t => -x 1 * f (x 0 ^ 2 + x 1 ^ 2) (x 2 + t) := by
      funext t; simp [swirlVel, Function.update]
    rw [heq]
    simp only [swirlJac, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_two,
      Matrix.tail_cons, Matrix.head_cons, Fin.isValue]
    exact hfx2.const_mul (-x 1)
  | 1, 0 =>
    have heq : (fun t : ℝ => swirlVel f (Function.update x 0 (x 0 + t)) 1) =
        fun t => (x 0 + t) * f ((x 0 + t) ^ 2 + x 1 ^ 2) (x 2) := by
      funext t; simp [swirlVel, Function.update]
    rw [heq]
    simp only [swirlJac, Matrix.of_apply, Matrix.cons_val_one, Matrix.cons_val_zero, Fin.isValue]
    have h1 : HasDerivAt (fun t : ℝ => x 0 + t) 1 (0 : ℝ) := (hasDerivAt_id' (0 : ℝ)).const_add (x 0)
    have h2 := h1.mul hfx0
    convert h2 using 1
    simp only [add_zero]; ring
  | 1, 1 =>
    have heq : (fun t : ℝ => swirlVel f (Function.update x 1 (x 1 + t)) 1) =
        fun t => x 0 * f (x 0 ^ 2 + (x 1 + t) ^ 2) (x 2) := by
      funext t; simp [swirlVel, Function.update]
    rw [heq]
    simp only [swirlJac, Matrix.of_apply, Matrix.cons_val_one, Matrix.cons_val_zero, Fin.isValue]
    convert hfx1.const_mul (x 0) using 1; ring
  | 1, 2 =>
    have heq : (fun t : ℝ => swirlVel f (Function.update x 2 (x 2 + t)) 1) =
        fun t => x 0 * f (x 0 ^ 2 + x 1 ^ 2) (x 2 + t) := by
      funext t; simp [swirlVel, Function.update]
    rw [heq]
    simp only [swirlJac, Matrix.of_apply, Matrix.cons_val_one, Matrix.cons_val_zero,
      Matrix.cons_val_two, Matrix.tail_cons, Matrix.head_cons, Fin.isValue]
    exact hfx2.const_mul (x 0)
  | 2, 0 =>
    simp only [swirlVel, swirlJac, Matrix.of_apply, Matrix.cons_val_two, Matrix.cons_val_zero,
      Matrix.tail_cons, Matrix.head_cons, Fin.isValue]
    exact hasDerivAt_const (0 : ℝ) (0 : ℝ)
  | 2, 1 =>
    simp only [swirlVel, swirlJac, Matrix.of_apply, Matrix.cons_val_two, Matrix.cons_val_one,
      Matrix.cons_val_zero, Matrix.tail_cons, Matrix.head_cons, Fin.isValue]
    exact hasDerivAt_const (0 : ℝ) (0 : ℝ)
  | 2, 2 =>
    simp only [swirlVel, swirlJac, Matrix.of_apply, Matrix.cons_val_two, Matrix.tail_cons,
      Matrix.head_cons, Fin.isValue]
    exact hasDerivAt_const (0 : ℝ) (0 : ℝ)

/-- **Theorem 47 (Axisymmetric Swirling-Tube Decoupling & Integrable `sech/tanh` Self-Decompression Cap):**
1. **Exact zero-cross-term decoupling (`HasDerivAt`-certified):** for any smooth axisymmetric
   swirl `u_swirl(x,y,z) = (-y f(x²+y², z), x f(x²+y², z), 0)` (`u_θ = r f(r², z)`) superposed
   with external uniaxial strain `S_ext = diag(-α, -α, 2α)`:
   - `A_swirl = swirlJac` is the exact Jacobian of `swirlVel f`,
   - `div u_swirl = A_swirl.trace = 0` identically,
   - `tr(A_swirl S_ext) = 0` and `tr(S_ext A_swirl) = 0` identically,
   - `(∂_z f)²` cancels identically between `½|ω_swirl|²` and `‖S_swirl‖_F²`, yielding the
     exact decoupled pressure Poisson source
     `Δp = -tr((A_swirl + S_ext)²) = -6 α² + 2(f² + 2(x²+y²) f f_u)`.
2. **Universal invariant conservation & global caps for the self-decompression ODE:**
   for ANY `G, ω₀, α > 0` and ANY `C¹` solution `(ω, λ_z)` of `ω̇ = λ_z ω`, `λ̇_z = -½ G ω²`
   on `ℝ` with `ω(0) = ω₀, λ_z(0) = 2α`:
   - `λ_z(t)² + ½ G ω(t)² = E₀ := 4 α² + ½ G ω₀²` for all `t : ℝ`,
   - `|ω(t)| ≤ ω_max := √(ω₀² + 8 α² / G)` and `|λ_z(t)| ≤ √E₀` for all `t : ℝ`.
3. **Exact closed-form `sech/tanh` solution & finite-time compression flip:**
   with `E = √E₀` and `t_flip = (1/E) log((E + 2α) / √(½ G ω₀²)) > 0`, the explicit functions
   `ω_sol(t) = 2 ω_max / (e^{E(t - t_flip)} + e^{-E(t - t_flip)})`,
   `λ_sol(t) = -E (e^{E(t - t_flip)} - e^{-E(t - t_flip)}) / (e^{E(t - t_flip)} + e^{-E(t - t_flip)})`
   solve the IVP exactly with `HasDerivAt`, attain `ω_sol(t_flip) = ω_max`, `λ_sol(t_flip) = 0`,
   and satisfy `λ_sol(t) < 0` (axial compression) for ALL `t > t_flip`. -/
theorem axisymmetric_swirl_decoupling_and_self_decompression_cap :
    (∀ (f : ℝ → ℝ → ℝ) (x : Vec3) (fu fz α : ℝ),
      HasDerivAt (fun u => f u (x 2)) fu (x 0 ^ 2 + x 1 ^ 2) →
      HasDerivAt (fun z => f (x 0 ^ 2 + x 1 ^ 2) z) fz (x 2) →
      let fv := f (x 0 ^ 2 + x 1 ^ 2) (x 2)
      let A := swirlJac fv fu fz x
      let Sext : Mat3 := Matrix.diagonal ![-α, -α, 2 * α]
      (∀ i j : Fin 3,
        HasDerivAt (fun t : ℝ => swirlVel f (Function.update x j (x j + t)) i) (A i j) 0) ∧
      A.trace = 0 ∧
      (A * Sext).trace = 0 ∧
      (Sext * A).trace = 0 ∧
      (1 / 2 : ℝ) * vecSqNorm (vortVec A) - hsNormSq (symPart A) =
        2 * (fv ^ 2 + 2 * (x 0 ^ 2 + x 1 ^ 2) * fv * fu) ∧
      -((A + Sext) * (A + Sext)).trace =
        -6 * α ^ 2 + 2 * (fv ^ 2 + 2 * (x 0 ^ 2 + x 1 ^ 2) * fv * fu)) ∧
    (∀ (G ω0 α : ℝ) (ω lam : ℝ → ℝ),
      0 < G → 0 < ω0 → 0 < α →
      ω 0 = ω0 → lam 0 = 2 * α →
      (∀ t, HasDerivAt ω (lam t * ω t) t) →
      (∀ t, HasDerivAt lam (-(1 / 2 : ℝ) * G * (ω t) ^ 2) t) →
      let E0 := 4 * α ^ 2 + (1 / 2 : ℝ) * G * ω0 ^ 2
      let ωmax := Real.sqrt (ω0 ^ 2 + 8 * α ^ 2 / G)
      ∀ t : ℝ,
        (lam t) ^ 2 + (1 / 2 : ℝ) * G * (ω t) ^ 2 = E0 ∧
        |ω t| ≤ ωmax ∧
        |lam t| ≤ Real.sqrt E0) ∧
    (∀ (G ω0 α : ℝ), 0 < G → 0 < ω0 → 0 < α →
      let E0 := 4 * α ^ 2 + (1 / 2 : ℝ) * G * ω0 ^ 2
      let E := Real.sqrt E0
      let ωmax := Real.sqrt (ω0 ^ 2 + 8 * α ^ 2 / G)
      let t_flip := (1 / E) * Real.log ((E + 2 * α) / Real.sqrt ((1 / 2 : ℝ) * G * ω0 ^ 2))
      let ω_sol : ℝ → ℝ := fun t =>
        2 * ωmax / (Real.exp (E * (t - t_flip)) + Real.exp (-(E * (t - t_flip))))
      let lam_sol : ℝ → ℝ := fun t =>
        -E * (Real.exp (E * (t - t_flip)) - Real.exp (-(E * (t - t_flip)))) /
          (Real.exp (E * (t - t_flip)) + Real.exp (-(E * (t - t_flip))))
      0 < t_flip ∧
      ω_sol 0 = ω0 ∧ lam_sol 0 = 2 * α ∧
      ω_sol t_flip = ωmax ∧ lam_sol t_flip = 0 ∧
      (∀ t, HasDerivAt ω_sol (lam_sol t * ω_sol t) t) ∧
      (∀ t, HasDerivAt lam_sol (-(1 / 2 : ℝ) * G * (ω_sol t) ^ 2) t) ∧
      (∀ t, 0 < ω_sol t ∧ ω_sol t ≤ ωmax) ∧
      (∀ t, t_flip < t → lam_sol t < 0)) := by
  refine ⟨?_, ?_, ?_⟩
  · intro f x fu fz α hfu hfz
    dsimp only
    refine ⟨swirlVel_hasDerivAt f x fu fz hfu hfz, ?_, ?_, ?_, ?_, ?_⟩
    · rw [m3_sum_expand]
      simp only [swirlJac, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, Fin.isValue]
      ring
    · simp only [swirlJac, Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.diagonal_apply,
        Matrix.of_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, Fin.isValue]
      norm_num
    · simp only [swirlJac, Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.diagonal_apply,
        Matrix.of_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, Fin.isValue]
      norm_num
    · rw [hsNormSq_expand]
      simp only [swirlJac, vortVec, symPart, vecSqNorm, Matrix.add_apply, Matrix.smul_apply,
        Matrix.transpose_apply, Matrix.of_apply, smul_eq_mul, Fin.sum_univ_three,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
        Matrix.tail_cons, Fin.isValue]
      ring
    · simp only [swirlJac, Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.add_apply,
        Matrix.diagonal_apply, Matrix.of_apply, Fin.sum_univ_three, Matrix.cons_val_zero,
        Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, Fin.isValue]
      norm_num
      ring
  · intro G ω0 α ω lam hG hω0 hα hω_init hlam_init hω_ode hlam_ode
    dsimp only
    intro t
    set E0 : ℝ := 4 * α ^ 2 + (1 / 2 : ℝ) * G * ω0 ^ 2
    set Φ : ℝ → ℝ := fun s => (lam s) ^ 2 + (1 / 2 : ℝ) * G * (ω s) ^ 2
    have hΦ_deriv : ∀ s : ℝ, HasDerivAt Φ 0 s := by
      intro s
      have h1 : HasDerivAt (fun u => (lam u) ^ 2) (2 * lam s * (-(1 / 2 : ℝ) * G * (ω s) ^ 2)) s := by
        convert (hlam_ode s).mul (hlam_ode s) using 1
        · funext u; simp only [Pi.mul_apply]; ring
        · ring
      have h2 : HasDerivAt (fun u => (1 / 2 : ℝ) * G * (ω u) ^ 2)
          ((1 / 2 : ℝ) * G * (2 * ω s * (lam s * ω s))) s := by
        convert ((hω_ode s).mul (hω_ode s)).const_mul ((1 / 2 : ℝ) * G) using 1
        · funext u; simp only [Pi.mul_apply]; ring
        · ring
      convert h1.add h2 using 1
      ring
    have hΦ_const : Φ t = Φ 0 := by
      have hzero : ∀ s : ℝ, deriv Φ s = 0 := fun s => (hΦ_deriv s).deriv
      exact is_const_of_deriv_eq_zero (fun s => (hΦ_deriv s).differentiableAt) hzero t 0
    have hΦ0 : Φ 0 = E0 := by
      simp only [Φ, E0, hω_init, hlam_init]
      ring
    have hcons : (lam t) ^ 2 + (1 / 2 : ℝ) * G * (ω t) ^ 2 = E0 := by
      simpa only [Φ, hΦ0] using hΦ_const
    have hωsq : (ω t) ^ 2 ≤ ω0 ^ 2 + 8 * α ^ 2 / G := by
      have h1 : (1 / 2 : ℝ) * G * (ω t) ^ 2 ≤ E0 := by nlinarith only [hcons, sq_nonneg (lam t)]
      have h2 : (1 / 2 : ℝ) * G * (ω0 ^ 2 + 8 * α ^ 2 / G) = E0 := by
        dsimp only [E0]; field_simp [ne_of_gt hG]; ring
      nlinarith only [h1, h2, hG]
    have hlamsq : (lam t) ^ 2 ≤ E0 := by
      nlinarith only [hcons, hG, sq_nonneg (ω t)]
    refine ⟨hcons, ?_, ?_⟩
    · rw [← Real.sqrt_sq_eq_abs]
      exact Real.sqrt_le_sqrt hωsq
    · rw [← Real.sqrt_sq_eq_abs]
      exact Real.sqrt_le_sqrt hlamsq
  · intro G ω0 α hG hω0 hα
    dsimp only
    set E0 : ℝ := 4 * α ^ 2 + (1 / 2 : ℝ) * G * ω0 ^ 2
    set E : ℝ := Real.sqrt E0
    set ωmax : ℝ := Real.sqrt (ω0 ^ 2 + 8 * α ^ 2 / G)
    set s0 : ℝ := Real.sqrt ((1 / 2 : ℝ) * G * ω0 ^ 2)
    have hE0_pos : 0 < E0 := by positivity
    have hE_pos : 0 < E := Real.sqrt_pos.mpr hE0_pos
    have hE_ne : E ≠ 0 := ne_of_gt hE_pos
    have hE_sq : E ^ 2 = E0 := Real.sq_sqrt (le_of_lt hE0_pos)
    have hs0_pos : 0 < s0 := Real.sqrt_pos.mpr (by positivity)
    have hs0_ne : s0 ≠ 0 := ne_of_gt hs0_pos
    have hs0_sq : s0 ^ 2 = (1 / 2 : ℝ) * G * ω0 ^ 2 := Real.sq_sqrt (by positivity)
    have hωmax_pos : 0 < ωmax := Real.sqrt_pos.mpr (by positivity)
    have hωmax_sq : ωmax ^ 2 = ω0 ^ 2 + 8 * α ^ 2 / G := Real.sq_sqrt (by positivity)
    have hGωmax_sq : (1 / 2 : ℝ) * G * ωmax ^ 2 = E ^ 2 := by
      rw [hωmax_sq, hE_sq]
      dsimp only [E0]
      field_simp [ne_of_gt hG]
      ring
    have hωmax_s0 : ωmax * s0 = E * ω0 := by
      have h1 : (ωmax * s0) ^ 2 = (E * ω0) ^ 2 := by
        calc (ωmax * s0) ^ 2 = ωmax ^ 2 * s0 ^ 2 := by ring
          _ = ((1 / 2 : ℝ) * G * ωmax ^ 2) * ω0 ^ 2 := by rw [hs0_sq]; ring
          _ = E ^ 2 * ω0 ^ 2 := by rw [hGωmax_sq]
          _ = (E * ω0) ^ 2 := by ring
      have hp1 : 0 < ωmax * s0 := mul_pos hωmax_pos hs0_pos
      have hp2 : 0 < E * ω0 := mul_pos hE_pos hω0
      nlinarith only [h1, hp1, hp2]
    have hE_gt_2α : 2 * α < E := by
      have hposG : 0 < (1 / 2 : ℝ) * G * ω0 ^ 2 := by positivity
      have h1 : (2 * α) ^ 2 < E ^ 2 := by
        rw [hE_sq]; dsimp only [E0]; linarith only [hposG]
      nlinarith only [h1, hα, hE_pos]
    have hE_gt_s0 : s0 < E := by
      have h1 : s0 ^ 2 < E ^ 2 := by
        rw [hs0_sq, hE_sq]; dsimp only [E0]; nlinarith only [hα]
      nlinarith only [h1, hs0_pos, hE_pos]
    set ratio : ℝ := (E + 2 * α) / s0
    have hratio_gt1 : 1 < ratio := by
      dsimp only [ratio]
      rw [one_lt_div hs0_pos]
      linarith only [hE_gt_s0, hα]
    have hratio_pos : 0 < ratio := by linarith only [hratio_gt1]
    have hratio_inv : ratio⁻¹ = (E - 2 * α) / s0 := by
      dsimp only [ratio]
      rw [inv_div]
      have hdiff : (E + 2 * α) * (E - 2 * α) = s0 ^ 2 := by
        have : E ^ 2 - 4 * α ^ 2 = s0 ^ 2 := by rw [hE_sq, hs0_sq]; dsimp only [E0]; ring
        linarith only [this]
      field_simp [hs0_ne, show E + 2 * α ≠ 0 by linarith only [hE_pos, hα]]
      linarith only [hdiff]
    set t_flip : ℝ := (1 / E) * Real.log ratio
    have ht_flip_pos : 0 < t_flip :=
      mul_pos (div_pos one_pos hE_pos) (Real.log_pos hratio_gt1)
    set ω_sol : ℝ → ℝ := fun t =>
      2 * ωmax / (Real.exp (E * (t - t_flip)) + Real.exp (-(E * (t - t_flip))))
    set lam_sol : ℝ → ℝ := fun t =>
      -E * (Real.exp (E * (t - t_flip)) - Real.exp (-(E * (t - t_flip)))) /
        (Real.exp (E * (t - t_flip)) + Real.exp (-(E * (t - t_flip))))
    have hEt0 : E * (0 - t_flip) = -Real.log ratio := by
      dsimp only [t_flip]; field_simp [hE_ne]; ring
    have hexp_neg : Real.exp (E * (0 - t_flip)) = (E - 2 * α) / s0 := by
      rw [hEt0, Real.exp_neg, Real.exp_log hratio_pos, hratio_inv]
    have hexp_pos : Real.exp (-(E * (0 - t_flip))) = (E + 2 * α) / s0 := by
      rw [hEt0, neg_neg, Real.exp_log hratio_pos]
    have hω_at0 : ω_sol 0 = ω0 := by
      dsimp only [ω_sol]
      rw [hexp_neg, hexp_pos]
      have hsum : (E - 2 * α) / s0 + (E + 2 * α) / s0 = 2 * E / s0 := by
        field_simp [hs0_ne]; ring
      rw [hsum]
      field_simp [hs0_ne, hE_ne]
      linarith only [hωmax_s0]
    have hlam_at0 : lam_sol 0 = 2 * α := by
      dsimp only [lam_sol]
      rw [hexp_neg, hexp_pos]
      have hsum : (E - 2 * α) / s0 + (E + 2 * α) / s0 = 2 * E / s0 := by
        field_simp [hs0_ne]; ring
      have hdif : (E - 2 * α) / s0 - (E + 2 * α) / s0 = -(4 * α) / s0 := by
        field_simp [hs0_ne]; ring
      rw [hsum, hdif]
      field_simp [hs0_ne, hE_ne]
      ring
    have hω_at_flip : ω_sol t_flip = ωmax := by
      dsimp only [ω_sol]
      simp only [sub_self, mul_zero, neg_zero, Real.exp_zero]
      ring
    have hlam_at_flip : lam_sol t_flip = 0 := by
      dsimp only [lam_sol]
      simp only [sub_self, mul_zero, neg_zero, Real.exp_zero, sub_self, mul_zero, zero_div]
    have hderiv_pair : ∀ t : ℝ,
        HasDerivAt (fun s => Real.exp (E * (s - t_flip)) + Real.exp (-(E * (s - t_flip))))
          (E * (Real.exp (E * (t - t_flip)) - Real.exp (-(E * (t - t_flip))))) t ∧
        HasDerivAt (fun s => Real.exp (E * (s - t_flip)) - Real.exp (-(E * (s - t_flip))))
          (E * (Real.exp (E * (t - t_flip)) + Real.exp (-(E * (t - t_flip))))) t := by
      intro t
      have hu : HasDerivAt (fun s => E * (s - t_flip)) E t := by
        simpa only [mul_one] using ((hasDerivAt_id' t).sub_const t_flip).const_mul E
      have hp : HasDerivAt (fun s => Real.exp (E * (s - t_flip)))
          (Real.exp (E * (t - t_flip)) * E) t := hu.exp
      have hm : HasDerivAt (fun s => Real.exp (-(E * (s - t_flip))))
          (Real.exp (-(E * (t - t_flip))) * (-E)) t := hu.neg.exp
      constructor
      · convert hp.add hm using 1; ring
      · convert hp.sub hm using 1; ring
    have hden_pos : ∀ t : ℝ,
        0 < Real.exp (E * (t - t_flip)) + Real.exp (-(E * (t - t_flip))) := fun t =>
      add_pos (Real.exp_pos _) (Real.exp_pos _)
    have hω_ode : ∀ t, HasDerivAt ω_sol (lam_sol t * ω_sol t) t := by
      intro t
      have hd := (hderiv_pair t).1
      have hne : Real.exp (E * (t - t_flip)) + Real.exp (-(E * (t - t_flip))) ≠ 0 :=
        ne_of_gt (hden_pos t)
      have hq := (hasDerivAt_const t (2 * ωmax)).div hd hne
      convert hq using 1
      dsimp only [ω_sol, lam_sol]
      field_simp [hne]
      ring
    have hlam_ode : ∀ t, HasDerivAt lam_sol (-(1 / 2 : ℝ) * G * (ω_sol t) ^ 2) t := by
      intro t
      obtain ⟨hd_add, hd_sub⟩ := hderiv_pair t
      have hne : Real.exp (E * (t - t_flip)) + Real.exp (-(E * (t - t_flip))) ≠ 0 :=
        ne_of_gt (hden_pos t)
      have hnum : HasDerivAt
          (fun s => -E * (Real.exp (E * (s - t_flip)) - Real.exp (-(E * (s - t_flip)))))
          (-E * (E * (Real.exp (E * (t - t_flip)) + Real.exp (-(E * (t - t_flip)))))) t :=
        hd_sub.const_mul (-E)
      have hq := hnum.div hd_add hne
      convert hq using 1
      dsimp only [ω_sol]
      have hexp_prod : Real.exp (E * (t - t_flip)) * Real.exp (-(E * (t - t_flip))) = 1 := by
        rw [← Real.exp_add, add_neg_cancel, Real.exp_zero]
      have hnum_simp :
          -E * (E * (Real.exp (E * (t - t_flip)) + Real.exp (-(E * (t - t_flip))))) *
              (Real.exp (E * (t - t_flip)) + Real.exp (-(E * (t - t_flip)))) -
            -E * (Real.exp (E * (t - t_flip)) - Real.exp (-(E * (t - t_flip)))) *
              (E * (Real.exp (E * (t - t_flip)) - Real.exp (-(E * (t - t_flip))))) =
          -4 * E ^ 2 := by
        linear_combination -4 * E ^ 2 * hexp_prod
      rw [hnum_simp]
      have h2G : G * ωmax ^ 2 = 2 * E ^ 2 := by linarith only [hGωmax_sq]
      rw [div_pow]
      have hrewrite :
          -(1 / 2 : ℝ) * G *
              ((2 * ωmax) ^ 2 / (Real.exp (E * (t - t_flip)) + Real.exp (-(E * (t - t_flip)))) ^ 2) =
            (-2 * (G * ωmax ^ 2)) /
              (Real.exp (E * (t - t_flip)) + Real.exp (-(E * (t - t_flip)))) ^ 2 := by
        ring
      rw [hrewrite, h2G]
      ring
    refine ⟨ht_flip_pos, hω_at0, hlam_at0, hω_at_flip, hlam_at_flip, hω_ode, hlam_ode, ?_, ?_⟩
    · intro t
      have hdpos := hden_pos t
      refine ⟨div_pos (by linarith only [hωmax_pos]) hdpos, ?_⟩
      rw [div_le_iff₀ hdpos]
      have hge2 : 2 ≤ Real.exp (E * (t - t_flip)) + Real.exp (-(E * (t - t_flip))) := by
        have h1 : Real.exp (E * (t - t_flip)) * Real.exp (-(E * (t - t_flip))) = 1 := by
          rw [← Real.exp_add, add_neg_cancel, Real.exp_zero]
        have hsq : 0 ≤ (Real.exp (E * (t - t_flip)) - 1) ^ 2 := sq_nonneg _
        have hpos : 0 < Real.exp (E * (t - t_flip)) := Real.exp_pos _
        nlinarith only [h1, hsq, hpos]
      nlinarith only [hge2, hωmax_pos]
    · intro t ht
      have hdpos := hden_pos t
      have harg : 0 < E * (t - t_flip) := mul_pos hE_pos (sub_pos.mpr ht)
      have hlt : Real.exp (-(E * (t - t_flip))) < Real.exp (E * (t - t_flip)) :=
        Real.exp_lt_exp.mpr (by linarith only [harg])
      have hnum_neg : -E * (Real.exp (E * (t - t_flip)) - Real.exp (-(E * (t - t_flip)))) < 0 := by
        nlinarith only [hE_pos, hlt]
      exact div_neg_of_neg_of_pos hnum_neg hdpos

end

end F02NavierStokes.PressureHessianVieillefosseAndSelfDecompression
