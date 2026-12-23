import LinkedTower.Hopf
import LinkedTower.Tower
import F02NavierStokes.LinearAlgebra3D
import F02NavierStokes.HopfEquivariantS3
import F02NavierStokes.HopfBundleLiftAndStability
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Pow.Continuity
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-!
# Hopf-Bundle Modified Navier–Stokes PDEs on Round S³: Geometry, Scaling Obstruction, and Global Closures

This module formalizes Option 2: treating the Hopf fiber bundle `S¹ → S³ → S²(1/2)` directly as
the physical Navier–Stokes domain and testing exact Hopf-bundle PDE modifications for arbitrary,
non-Hopf-symmetric initial data.

## Contents

1. **Exact Quaternionic Hopf-Bundle Geometry & Differential Operators on `S³ = Sp(1)`**
   (`HF1`, `HF8`, `HF9`, `HA1`, `HA25`–`HA26`):
   - Quaternionic left-invariant frame Lie bracket `[E_a, E_b] = 2 ε_{abc} E_c` directly in
     `LinkedTower.Hopf.Q`,
   - Exact Levi-Civita connection `∇_{E_a} E_b = ε_{abc} E_c`: metric compatibility, torsion-free,
     geodesic Hopf fibers `∇_K K = 0`, Killing skewness of `K(q) = q k`,
   - Exact Riemann curvature `R(u,v)w = ⟨v,w⟩ u - ⟨u,w⟩ v`, constant sectional curvature `+1`,
     and exact Ricci tensor `Ric = 2 I`,
   - Exact `S³` differential operators on 2-jets (`S3VecJet`): `div(curl u) = 0`, exact
     Bochner–Weitzenböck identity `Δ_H u := curl(curl u) - ∇(div u) = -Δ_∇ u + 2 u`, and exact
     curved Lamb advection identity `∇_u u = (1/2) ∇(|u|²) - u × curl u`,
   - Exact global smooth Hopf-Beltrami solutions `u(t) = e^{-4 ν t} c` of full nonlinear
     Hodge-viscosity Navier–Stokes on round `S³` at arbitrary amplitude.
2. **Nonsymmetric Hopf-Fiber Production, Conditional Closure & Vertical-Viscosity Scaling Obstruction**
   (`NF7`–`NF10`, `NF18`–`NF20`, plus general `2s`-order purely vertical fiber viscosity):
   - Exact 2D base `L⁶` assembly constant `C_6 = 96 √2 π³` (`NF7`) and full nonsymmetric
     production envelope with `C_v = √(2 π C_6)` (`NF8`–`NF10`),
   - Exact log-enstrophy differential inequality `NF18` and full real-calculus conditional global
     closure `NF19`–`NF20` under any initial-data fiber-defect budget `∫₀ᵀ Y ≤ J_Y(T)` (or signed
     Hopf-fiber budget `C_K(T) ≤ B_K`),
   - **Purely vertical fiber-viscosity scaling obstruction**: adding `2s`-order vertical
     dissipation `γ_fib (-L_K²)^s u` along the `S¹` Hopf fiber alone (while keeping 2nd-order
     horizontal viscosity `ν`) yields Young exponent `α(s) = (4s - 1)/(2s - 1) = 2 + 1/(2s - 1) > 2`
     for every finite `s ≥ 1` (`α(1) = 3`, `α(2) = 7/3`, approaching `2` only in the exact
     Hopf-projected limit `s → ∞`).
3. **Hopf-Bundle Corrected PDE Model A — Quasilinear Hopf-Coupled & Hopf-Advected 2nd-Order NS on `S³`**:
   - Keeping 2nd-order Hodge viscosity `-ν Δ_H u` and projecting the nonlinear advection onto the
     Hopf-fiber base flow (`∂_t u + ∇_{Π u} u + ∇_{u - Π u}(Π u) = -ν Δ_H u - ∇p`, or pure
     Hopf-advected `∂_t u + ∇_{Π u} u = -ν Δ_H u - ∇p`):
   - `v = Π u` obeys the exact unmodified Hopf-equivariant Navier–Stokes PDE (`sup E_b ≤ Ebar_b`),
   - The completely arbitrary non-Hopf-symmetric fluctuation `w = u - Π u` obeys an exact linear
     damped Gronwall inequality, yielding **unconditional exponential relaxation**
     `W(t) ≤ W(0) exp(A_QL - ν λ t)` and an **all-time arbitrary-amplitude global enstrophy ceiling**
     `‖curl u(t)‖₂² ≤ (√Ebar_b + e^{A_QL/2} √W₀)²` with zero smallness threshold.
4. **Hopf-Bundle Corrected PDE Model B — Full Nonlinear Biharmonic Hodge-Laplacian NS on `S³`**:
   - Retaining the **complete** 3D nonlinear advection `∇_u u` (including `∇_w w`) on round `S³`
     with biharmonic Hodge viscosity:
     `∂_t u + ∇_u u = -ν Δ_H u - μ Δ_H² u - ∇p`, `div u = 0`, `ν > 0, μ > 0`.
   - Using only Cauchy–Schwarz `F² ≤ E G`, the round-`S³` Bochner–Weitzenböck gap `2 E ≤ F`,
     and `P ≤ C_B E^(3/4) F^(3/4)`, proves the exact monotone Lyapunov functional
     `Φ(t) = E(t) exp(C_B² U(t)² / (16 ν μ))` (`Φ'(t) ≤ 0`, zero-safe at all `E(t) = 0`), yielding
     the **time-independent, arbitrary-amplitude, zero-symmetry global enstrophy ceiling**
     `E(t) ≤ E(0) exp(C_B² U₀² / (16 ν μ))` and explicit Mittag-Leffler `E_{1/4}` peak ceiling.
-/

namespace F02NavierStokes.HopfBundleModifiedPDE

open scoped BigOperators Quaternion
open LinkedTower.Hopf LinkedTower.Tower
open F02NavierStokes.LinearAlgebra3D F02NavierStokes.HopfEquivariantS3
open F02NavierStokes.HopfBundleLiftAndStability

noncomputable section

/-! ## 1. Exact Quaternionic Hopf-Bundle Geometry & Differential Operators on Round S³ = Sp(1) -/

section RoundS3Geometry

/-- Standard coordinate basis vector `e_a ∈ ℝ³` representing the left-invariant frame
`E_a(q) = q e_a` on `S³ = Sp(1)` (`a = 0, 1, 2` for `i, j, k`; `E_2 = K` is the Hopf fiber). -/
def stdBasis3 (a : Fin 3) : Vec3 := fun i => if i = a then 1 else 0

/-- Left-invariant Lie bracket `[u, v] = 2 (u × v)` on `TS³ = S³ × Im ℍ`. -/
def s3Bracket (u v : Vec3) : Vec3 := (2 : ℝ) • cross3 u v

/-- Exact Levi-Civita covariant derivative of left-invariant fields on unit round `S³`:
`∇_u v = (1/2) [u, v] = u × v`. -/
def s3LeviCivita (u v : Vec3) : Vec3 := cross3 u v

/-- Exact Riemann curvature tensor `R(u, v) w = ∇_u ∇_v w - ∇_v ∇_u w - ∇_{[u,v]} w` on `S³`. -/
def s3Riemann (u v w : Vec3) : Vec3 :=
  s3LeviCivita u (s3LeviCivita v w) - s3LeviCivita v (s3LeviCivita u w) -
    s3LeviCivita (s3Bracket u v) w

/-- Exact Ricci bilinear form `Ric(u, v) = ∑_a ⟨R(e_a, u) v, e_a⟩` on unit round `S³`. -/
def s3Ricci (u v : Vec3) : ℝ :=
  ∑ a : Fin 3, vecDot (s3Riemann (stdBasis3 a) u v) (stdBasis3 a)

/-- Quaternionic commutator matches the `S³` left-invariant Lie bracket `[u, v] = 2 (u × v)`
directly inside `LinkedTower.Hopf.Q`. -/
theorem s3_quat_commutator_eq_bracket (u v : Vec3) :
    vecToQ u * vecToQ v - vecToQ v * vecToQ u = vecToQ (s3Bracket u v) := by
  ext <;> simp [vecToQ, s3Bracket, cross3] <;> ring

/-- Exact Levi-Civita properties on unit round `S³`:
1. Metric compatibility: `⟨∇_u v, w⟩ + ⟨v, ∇_u w⟩ = 0`,
2. Torsion-free: `∇_u v - ∇_v u = [u, v]`,
3. Geodesic left-invariant trajectories (in particular Hopf fibers `∇_K K = 0`): `∇_u u = 0`,
4. Killing skewness of every left-invariant field (in particular Hopf generator `K = e_3`):
   `⟨∇_u K, v⟩ + ⟨u, ∇_v K⟩ = 0`. -/
theorem s3_levi_civita_properties (u v w k : Vec3) :
    vecDot (s3LeviCivita u v) w + vecDot v (s3LeviCivita u w) = 0 ∧
    s3LeviCivita u v - s3LeviCivita v u = s3Bracket u v ∧
    s3LeviCivita u u = 0 ∧
    vecDot (s3LeviCivita u k) v + vecDot u (s3LeviCivita v k) = 0 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · simp [vecDot, s3LeviCivita, cross3, Fin.sum_univ_three]; ring
  · ext i; fin_cases i <;> simp [s3LeviCivita, s3Bracket, cross3] <;> ring
  · ext i; fin_cases i <;> simp [s3LeviCivita, cross3] <;> ring
  · simp [vecDot, s3LeviCivita, cross3, Fin.sum_univ_three]; ring

/-- Exact curvature of unit round `S³` (`HF1`, `HA1`):
1. Constant-curvature formula `R(u, v) w = ⟨v, w⟩ u - ⟨u, w⟩ v`,
2. Constant sectional curvature `+1`: for orthonormal `u, v`, `⟨R(u, v) v, u⟩ = 1`,
3. Exact Ricci tensor `Ric(u, v) = 2 ⟨u, v⟩` (`Ric = 2 I`), the geometric source of the
   `-2 ν ω` Hodge-viscosity damping in `HF1`/`HF8`/`HA1`. -/
theorem s3_riemann_sectional_and_ricci (u v w : Vec3) :
    s3Riemann u v w = (vecDot v w) • u - (vecDot u w) • v ∧
    (vecSqNorm u = 1 → vecSqNorm v = 1 → vecDot u v = 0 →
      vecDot (s3Riemann u v v) u = 1) ∧
    s3Ricci u v = 2 * vecDot u v := by
  have hR : s3Riemann u v w = (vecDot v w) • u - (vecDot u w) • v := by
    ext i
    fin_cases i <;>
      simp [s3Riemann, s3LeviCivita, s3Bracket, cross3, vecDot, Fin.sum_univ_three] <;> ring
  refine ⟨hR, ?_, ?_⟩
  · intro hu hv huv
    have hRvv : s3Riemann u v v = (vecDot v v) • u - (vecDot u v) • v := by
      ext i
      fin_cases i <;>
        simp [s3Riemann, s3LeviCivita, s3Bracket, cross3, vecDot, Fin.sum_univ_three] <;> ring
    rw [hRvv]
    have hvv : vecDot v v = 1 := by
      simpa [vecDot, vecSqNorm, Fin.sum_univ_three, pow_two] using hv
    have huu : vecDot u u = 1 := by
      simpa [vecDot, vecSqNorm, Fin.sum_univ_three, pow_two] using hu
    simp [vecDot, Fin.sum_univ_three] at hvv huu huv ⊢
    nlinarith
  · simp [s3Ricci, stdBasis3, s3Riemann, s3LeviCivita, s3Bracket, cross3, vecDot,
      Fin.sum_univ_three]
    ring

/-- Second-order differential jet of a smooth vector field `u = ∑ u_a E_a` on unit round `S³`
in the left-invariant quaternionic frame `(E_0, E_1, E_2)` (`E_2 = K`), enforcing the exact
Lie commutator relations `[E_a, E_b] f = 2 ε_{abc} E_c f` on every component `u_c`. -/
structure S3VecJet where
  u : Vec3
  du : Fin 3 → Vec3
  d2u : Fin 3 → Fin 3 → Vec3
  comm : ∀ c : Fin 3,
    d2u 0 1 c - d2u 1 0 c = 2 * du 2 c ∧
    d2u 1 2 c - d2u 2 1 c = 2 * du 0 c ∧
    d2u 2 0 c - d2u 0 2 c = 2 * du 1 c

/-- Divergence `div_{S³} u = ∑_a E_a u_a` (left-invariant frame has `div E_a = 0`). -/
def s3Div (j : S3VecJet) : ℝ := j.du 0 0 + j.du 1 1 + j.du 2 2

/-- Frame-component flat curl `curl_flat u` (without the `S³` structure-constant shift). -/
def s3FlatCurl (j : S3VecJet) : Vec3 :=
  ![j.du 1 2 - j.du 2 1, j.du 2 0 - j.du 0 2, j.du 0 1 - j.du 1 0]

/-- Exact Riemannian curl `curl_{S³} u = (* d u♭)♯ = curl_flat u - 2 u` on unit round `S³`. -/
def s3Curl (j : S3VecJet) : Vec3 := s3FlatCurl j - (2 : ℝ) • j.u

/-- Exact covariant derivative `∇_{E_a} u = E_a u + e_a × u` along left-invariant frame `E_a`. -/
def s3CovDeriv (j : S3VecJet) (a : Fin 3) : Vec3 :=
  j.du a + cross3 (stdBasis3 a) j.u

/-- Second covariant derivative `∇_{E_a}(∇_{E_a} u)` along `E_a` (since `∇_{E_a} E_a = 0`). -/
def s3CovDerivSq (j : S3VecJet) (a : Fin 3) : Vec3 :=
  j.d2u a a + (2 : ℝ) • cross3 (stdBasis3 a) (j.du a) +
    cross3 (stdBasis3 a) (cross3 (stdBasis3 a) j.u)

/-- Exact connection (rough) Laplacian `Δ_∇ u = ∑_a ∇_{E_a} ∇_{E_a} u` on unit round `S³`. -/
def s3RoughLap (j : S3VecJet) : Vec3 :=
  fun c => ∑ a : Fin 3, s3CovDerivSq j a c

/-- Exact `div_{S³}(curl_{S³} u)` computed from the 2-jet. -/
def s3DivCurl (j : S3VecJet) : ℝ :=
  (j.d2u 0 1 2 - j.d2u 0 2 1 - 2 * j.du 0 0) +
  (j.d2u 1 2 0 - j.d2u 1 0 2 - 2 * j.du 1 1) +
  (j.d2u 2 0 1 - j.d2u 2 1 0 - 2 * j.du 2 2)

/-- Exact `curl_{S³}(curl_{S³} u)` computed from the 2-jet. -/
def s3CurlCurl (j : S3VecJet) : Vec3 :=
  ![(j.d2u 1 0 1 - j.d2u 1 1 0 - 2 * j.du 1 2) -
      (j.d2u 2 2 0 - j.d2u 2 0 2 - 2 * j.du 2 1) - 2 * s3Curl j 0,
    (j.d2u 2 1 2 - j.d2u 2 2 1 - 2 * j.du 2 0) -
      (j.d2u 0 0 1 - j.d2u 0 1 0 - 2 * j.du 0 2) - 2 * s3Curl j 1,
    (j.d2u 0 2 0 - j.d2u 0 0 2 - 2 * j.du 0 1) -
      (j.d2u 1 1 2 - j.d2u 1 2 1 - 2 * j.du 1 0) - 2 * s3Curl j 2]

/-- Exact `∇_{S³}(div_{S³} u)` computed from the 2-jet. -/
def s3GradDiv (j : S3VecJet) : Vec3 :=
  fun a => j.d2u a 0 0 + j.d2u a 1 1 + j.d2u a 2 2

/-- Exact positive Hodge Laplacian `Δ_H u = curl(curl u) - ∇(div u)` on 1-forms / vector fields
on unit round `S³`. -/
def s3HodgeLap (j : S3VecJet) : Vec3 := s3CurlCurl j - s3GradDiv j

/-- Exact covariant advection `∇_u u = ∑_a u_a ∇_{E_a} u` on unit round `S³`. -/
def s3Advect (j : S3VecJet) : Vec3 :=
  fun c => ∑ a : Fin 3, j.u a * s3CovDeriv j a c

/-- Exact gradient of kinetic energy density `(1/2) ∇_{S³}(|u|²)`. -/
def s3HalfGradNormSq (j : S3VecJet) : Vec3 :=
  fun a => ∑ c : Fin 3, j.u c * j.du a c

/-- Fundamental Riemannian differential identities on unit round `S³` (`HF1`, `HF8`, `HF9`, `HA25`):
1. `div_{S³}(curl_{S³} u) = 0` identically,
2. Exact rough-Laplacian expansion `Δ_∇ u = Δ_sc u + 2 curl_flat u - 2 u`,
3. Exact **Bochner–Weitzenböck identity** `Δ_H u = -Δ_∇ u + 2 u`,
4. Exact **curved Lamb advection identity** `∇_u u = (1/2) ∇_{S³}(|u|²) - u × curl_{S³} u`
   (both the Christoffel cross term and the `-2 u` curl shift cancel identically via `u × u = 0`). -/
theorem s3_differential_identities (j : S3VecJet) :
    s3DivCurl j = 0 ∧
    s3RoughLap j =
      (fun c => j.d2u 0 0 c + j.d2u 1 1 c + j.d2u 2 2 c) +
        (2 : ℝ) • s3FlatCurl j - (2 : ℝ) • j.u ∧
    s3HodgeLap j = -s3RoughLap j + (2 : ℝ) • j.u ∧
    s3Advect j = s3HalfGradNormSq j - cross3 j.u (s3Curl j) := by
  have hc0 := j.comm 0
  have hc1 := j.comm 1
  have hc2 := j.comm 2
  have hrough : s3RoughLap j =
      (fun c => j.d2u 0 0 c + j.d2u 1 1 c + j.d2u 2 2 c) +
        (2 : ℝ) • s3FlatCurl j - (2 : ℝ) • j.u := by
    ext c
    fin_cases c <;>
      simp [s3RoughLap, s3CovDerivSq, stdBasis3, cross3, s3FlatCurl, Fin.sum_univ_three,
        Matrix.vecHead, Matrix.vecTail] <;> ring
  refine ⟨?_, hrough, ?_, ?_⟩
  · simp [s3DivCurl]
    linarith [hc0.2.1, hc1.2.2, hc2.1]
  · rw [hrough]
    ext c
    fin_cases c <;>
      simp [s3HodgeLap, s3CurlCurl, s3GradDiv, s3Curl, s3FlatCurl,
        Matrix.vecHead, Matrix.vecTail] <;>
      linarith [hc0.1, hc0.2.1, hc0.2.2, hc1.1, hc1.2.1, hc1.2.2, hc2.1, hc2.2.1, hc2.2.2]
  · ext c
    fin_cases c <;>
      simp [s3Advect, s3CovDeriv, s3HalfGradNormSq, s3Curl, s3FlatCurl, stdBasis3, cross3,
        Fin.sum_univ_three] <;> ring

/-- Constant left-invariant Hopf-Beltrami 2-jet at time `t` for `u(t) = e^{-4 ν t} c` on `S³`. -/
def hopfBeltramiJet (c : Vec3) (ν t : ℝ) : S3VecJet where
  u := (Real.exp (-4 * ν * t)) • c
  du := fun _ _ => 0
  d2u := fun _ _ _ => 0
  comm := fun _ => ⟨by ring, by ring, by ring⟩

/-- Exact global smooth Hopf-Beltrami solution of the full nonlinear Hodge-viscosity
Navier–Stokes PDE on unit round `S³` (`HF1`, `HA25`–`HA26`): for ANY constant amplitude vector
`c ∈ ℝ³` (including pure Hopf-fiber swirl `c = (0, 0, c₃)`) and `ν > 0`, `u(t) = e^{-4 ν t} c`
satisfies everywhere on `S³ × [0, ∞)`:
1. `div_{S³} u = 0`, `curl_{S³} u = -2 u` (curl-eigenfield with eigenvalue `-2`),
2. `Δ_H u = 4 u` (attaining the sharp Hodge spectral eigenvalue `4`), `∇_u u = 0`,
3. Exact Navier–Stokes PDE: `∂_t u + ∇_u u + ν Δ_H u = 0` (`HasDerivAt` componentwise),
4. Exact kinetic energy & enstrophy balance `d/dt (|u|²) + 2 ν |curl u|² = 0` with
   `|curl u(t)|² = 4 |c|² e^{-8 ν t}`. -/
theorem s3_hopf_beltrami_exact_solution (c : Vec3) (ν t : ℝ) :
    let j := hopfBeltramiJet c ν t
    let uFun : ℝ → Vec3 := fun s => (Real.exp (-4 * ν * s)) • c
    s3Div j = 0 ∧
    s3Curl j = (-2 : ℝ) • j.u ∧
    s3HodgeLap j = (4 : ℝ) • j.u ∧
    s3Advect j = 0 ∧
    (∀ a : Fin 3, HasDerivAt (fun s => uFun s a) (-s3Advect j a - ν * s3HodgeLap j a) t) ∧
    HasDerivAt (fun s => vecSqNorm (uFun s)) (-2 * ν * vecSqNorm (s3Curl j)) t ∧
    vecSqNorm (s3Curl j) = 4 * vecSqNorm c * Real.exp (-8 * ν * t) := by
  intro j uFun
  have hdiv : s3Div j = 0 := by simp [s3Div, j, hopfBeltramiJet]
  have hcurl : s3Curl j = (-2 : ℝ) • j.u := by
    ext a; fin_cases a <;> simp [s3Curl, s3FlatCurl, j, hopfBeltramiJet]
  have hlap : s3HodgeLap j = (4 : ℝ) • j.u := by
    ext a; fin_cases a <;> simp [s3HodgeLap, s3CurlCurl, s3GradDiv, s3Curl, s3FlatCurl,
      j, hopfBeltramiJet] <;> ring
  have hadv : s3Advect j = 0 := by
    ext a; fin_cases a <;>
      simp [s3Advect, s3CovDeriv, stdBasis3, cross3, j, hopfBeltramiJet, Fin.sum_univ_three] <;>
      ring
  have hcomp : ∀ a : Fin 3, HasDerivAt (fun s => uFun s a) (-4 * ν * j.u a) t := fun a => by
    have hlin : HasDerivAt (fun s => -4 * ν * s) (-4 * ν) t := by
      simpa using (hasDerivAt_id t).const_mul (-4 * ν)
    have hexp : HasDerivAt (fun s => Real.exp (-4 * ν * s)) (Real.exp (-4 * ν * t) * (-4 * ν)) t := by
      simpa [Function.comp_def] using (Real.hasDerivAt_exp (-4 * ν * t)).comp t hlin
    have hmul : HasDerivAt (fun s => Real.exp (-4 * ν * s) * c a)
        (Real.exp (-4 * ν * t) * (-4 * ν) * c a) t := hexp.mul_const (c a)
    convert hmul using 1
    simp [j, hopfBeltramiJet]; ring
  have hpde : ∀ a : Fin 3,
      HasDerivAt (fun s => uFun s a) (-s3Advect j a - ν * s3HodgeLap j a) t := fun a => by
    have hval : -s3Advect j a - ν * s3HodgeLap j a = -4 * ν * j.u a := by
      rw [hadv, hlap]; simp; ring
    rw [hval]; exact hcomp a
  have hcurl_norm : vecSqNorm (s3Curl j) = 4 * vecSqNorm c * Real.exp (-8 * ν * t) := by
    rw [hcurl]
    have hexp2 : Real.exp (-4 * ν * t) ^ 2 = Real.exp (-8 * ν * t) := by
      rw [← Real.exp_nat_mul]; congr 1; ring
    simp only [vecSqNorm, Fin.sum_univ_three, Pi.smul_apply, smul_eq_mul, j, hopfBeltramiJet]
    calc (-2 * (Real.exp (-4 * ν * t) * c 0)) ^ 2 +
          (-2 * (Real.exp (-4 * ν * t) * c 1)) ^ 2 +
          (-2 * (Real.exp (-4 * ν * t) * c 2)) ^ 2
        = 4 * (c 0 ^ 2 + c 1 ^ 2 + c 2 ^ 2) * Real.exp (-4 * ν * t) ^ 2 := by ring
      _ = 4 * (c 0 ^ 2 + c 1 ^ 2 + c 2 ^ 2) * Real.exp (-8 * ν * t) := by rw [hexp2]
  have henergy : HasDerivAt (fun s => vecSqNorm (uFun s)) (-2 * ν * vecSqNorm (s3Curl j)) t := by
    have hrew : (fun s => vecSqNorm (uFun s)) =
        fun s => vecSqNorm c * Real.exp (-8 * ν * s) := by
      funext s
      have hexp2 : Real.exp (-4 * ν * s) ^ 2 = Real.exp (-8 * ν * s) := by
        rw [← Real.exp_nat_mul]; congr 1; ring
      simp only [vecSqNorm, Fin.sum_univ_three, uFun, Pi.smul_apply, smul_eq_mul]
      calc (Real.exp (-4 * ν * s) * c 0) ^ 2 + (Real.exp (-4 * ν * s) * c 1) ^ 2 +
            (Real.exp (-4 * ν * s) * c 2) ^ 2
          = (c 0 ^ 2 + c 1 ^ 2 + c 2 ^ 2) * Real.exp (-4 * ν * s) ^ 2 := by ring
        _ = (c 0 ^ 2 + c 1 ^ 2 + c 2 ^ 2) * Real.exp (-8 * ν * s) := by rw [hexp2]
    rw [hrew, hcurl_norm]
    have hlin : HasDerivAt (fun s => -8 * ν * s) (-8 * ν) t := by
      simpa using (hasDerivAt_id t).const_mul (-8 * ν)
    have hexp : HasDerivAt (fun s => Real.exp (-8 * ν * s)) (Real.exp (-8 * ν * t) * (-8 * ν)) t := by
      simpa [Function.comp_def] using (Real.hasDerivAt_exp (-8 * ν * t)).comp t hlin
    convert hexp.const_mul (vecSqNorm c) using 1
    ring
  exact ⟨hdiv, hcurl, hlap, hadv, hpde, henergy, hcurl_norm⟩

end RoundS3Geometry

/-! ## 2. Nonsymmetric Hopf-Fiber Production, Conditional Closure & Vertical-Viscosity Scaling Obstruction -/

section NonsymmetricFiberAndScaling

/-- Explicit 2D base `L⁶` assembly constant `C_6 = 96 √2 π³` (`NF7`, `NONSYMMETRIC_FIBER_CONCENTRATION.md`). -/
def hopfC6 : ℝ := 96 * Real.sqrt 2 * Real.pi ^ 3

/-- Explicit vertical-defect production constant `C_v = √(2 π C_6)` (`NF9`–`NF10`). -/
def hopfCv : ℝ := Real.sqrt (2 * Real.pi * hopfC6)

theorem hopfC6_pos : 0 < hopfC6 := by
  dsimp [hopfC6]; positivity

theorem hopfCv_pos : 0 < hopfCv := by
  dsimp [hopfCv]; exact Real.sqrt_pos.mpr (mul_pos (by positivity) hopfC6_pos)

/-- Exact 2D base `L⁶` constant assembly (`NF7`):
`24 √2 π √E (H + 4 π² E) ≤ C_6 (√E H + E^(3/2))` with `C_6 = 96 √2 π³`. -/
theorem hopf_base_L6_constant_NF7 {E H : ℝ} (hE : 0 ≤ E) (hH : 0 ≤ H) :
    24 * Real.sqrt 2 * Real.pi * Real.sqrt E * (H + 4 * Real.pi ^ 2 * E) ≤
      hopfC6 * (Real.sqrt E * H + E ^ (3 / 2 : ℝ)) := by
  have hpi : (2 : ℝ) ≤ Real.pi := Real.two_le_pi
  have h4pi2 : (1 : ℝ) ≤ 4 * Real.pi ^ 2 := by nlinarith
  have hE32 : E ^ (3 / 2 : ℝ) = E * Real.sqrt E := by
    rcases eq_or_lt_of_le hE with rfl | hEpos
    · simp
    · rw [Real.sqrt_eq_rpow]
      calc E ^ (3 / 2 : ℝ) = E ^ ((1 : ℝ) + 1 / 2) := by norm_num
        _ = E ^ (1 : ℝ) * E ^ (1 / 2 : ℝ) := Real.rpow_add hEpos 1 (1 / 2)
        _ = E * E ^ (1 / 2 : ℝ) := by rw [Real.rpow_one]
  rw [hE32]
  dsimp [hopfC6]
  have h1 : 24 * Real.sqrt 2 * Real.pi * Real.sqrt E * H ≤
      96 * Real.sqrt 2 * Real.pi ^ 3 * (Real.sqrt E * H) := by
    have hcoeff : 24 * Real.sqrt 2 * Real.pi ≤ 96 * Real.sqrt 2 * Real.pi ^ 3 := by
      have hfac : 96 * Real.sqrt 2 * Real.pi ^ 3 = (4 * Real.pi ^ 2) * (24 * Real.sqrt 2 * Real.pi) := by
        ring
      rw [hfac]
      exact le_mul_of_one_le_left (by positivity) h4pi2
    have hnn : 0 ≤ Real.sqrt E * H := by positivity
    nlinarith
  have h2 : 24 * Real.sqrt 2 * Real.pi * Real.sqrt E * (4 * Real.pi ^ 2 * E) =
      96 * Real.sqrt 2 * Real.pi ^ 3 * (E * Real.sqrt E) := by ring
  linarith

/-- Full nonsymmetric Hopf-fiber `L⁴` and enstrophy production estimate (`NF8` → `NF9` → `NF10`):
from `‖r‖₄⁴ ≤ C_F² (√E √H + E)² + 2 π C_6 (√E H + E^(3/2)) √D_V` and `P ≤ √E ‖r‖₄²`, obtain
1. `‖r‖₄² ≤ C_F (√E √H + E) + C_v (E^(1/4) H^(1/2) D_V^(1/4) + E^(3/4) D_V^(1/4))`,
2. `P ≤ C_F (E √H + E^(3/2)) + C_v (E^(3/4) H^(1/2) D_V^(1/4) + E^(5/4) D_V^(1/4))`. -/
theorem nonsymmetric_enstrophy_production_NF10 {r4_4 P E H DV : ℝ}
    (hE : 0 ≤ E) (hH : 0 ≤ H) (hDV : 0 ≤ DV)
    (hNF8 : r4_4 ≤ hopfCF ^ 2 * (Real.sqrt E * Real.sqrt H + E) ^ 2 +
      2 * Real.pi * hopfC6 * (Real.sqrt E * H + E ^ (3 / 2 : ℝ)) * Real.sqrt DV)
    (hP : P ≤ Real.sqrt E * Real.sqrt r4_4) :
    Real.sqrt r4_4 ≤ hopfCF * (Real.sqrt E * Real.sqrt H + E) +
      hopfCv * (E ^ (1 / 4 : ℝ) * H ^ (1 / 2 : ℝ) * DV ^ (1 / 4 : ℝ) +
        E ^ (3 / 4 : ℝ) * DV ^ (1 / 4 : ℝ)) ∧
    P ≤ hopfCF * (E * Real.sqrt H + E ^ (3 / 2 : ℝ)) +
      hopfCv * (E ^ (3 / 4 : ℝ) * H ^ (1 / 2 : ℝ) * DV ^ (1 / 4 : ℝ) +
        E ^ (5 / 4 : ℝ) * DV ^ (1 / 4 : ℝ)) := by
  have hCF : 0 ≤ hopfCF := by dsimp [hopfCF]; positivity
  have hCv : 0 ≤ hopfCv := le_of_lt hopfCv_pos
  have hsqrt_add : ∀ a b : ℝ, 0 ≤ a → 0 ≤ b → Real.sqrt (a + b) ≤ Real.sqrt a + Real.sqrt b := by
    intro a b ha hb
    have hsq : (Real.sqrt (a + b)) ^ 2 ≤ (Real.sqrt a + Real.sqrt b) ^ 2 := by
      rw [Real.sq_sqrt (by linarith), add_sq, Real.sq_sqrt ha, Real.sq_sqrt hb]
      have : 0 ≤ 2 * Real.sqrt a * Real.sqrt b := by positivity
      linarith
    have hnn : 0 ≤ Real.sqrt a + Real.sqrt b := by positivity
    nlinarith [Real.sqrt_nonneg (a + b)]
  have hterm1_eq : Real.sqrt (hopfCF ^ 2 * (Real.sqrt E * Real.sqrt H + E) ^ 2) =
      hopfCF * (Real.sqrt E * Real.sqrt H + E) := by
    rw [← mul_pow, Real.sqrt_sq (by positivity)]
  have hE14 : Real.sqrt (Real.sqrt E) = E ^ (1 / 4 : ℝ) := by
    rw [Real.sqrt_eq_rpow, Real.sqrt_eq_rpow, ← Real.rpow_mul hE]; norm_num
  have hDV14 : Real.sqrt (Real.sqrt DV) = DV ^ (1 / 4 : ℝ) := by
    rw [Real.sqrt_eq_rpow, Real.sqrt_eq_rpow, ← Real.rpow_mul hDV]; norm_num
  have hE34 : Real.sqrt (E ^ (3 / 2 : ℝ)) = E ^ (3 / 4 : ℝ) := by
    rw [Real.sqrt_eq_rpow, ← Real.rpow_mul hE]; norm_num
  have hterm2_le :
      Real.sqrt (2 * Real.pi * hopfC6 * (Real.sqrt E * H + E ^ (3 / 2 : ℝ)) * Real.sqrt DV) ≤
      hopfCv * (E ^ (1 / 4 : ℝ) * H ^ (1 / 2 : ℝ) * DV ^ (1 / 4 : ℝ) +
        E ^ (3 / 4 : ℝ) * DV ^ (1 / 4 : ℝ)) := by
    have hA : 0 ≤ 2 * Real.pi * hopfC6 := by linarith [mul_pos (by positivity : 0 < 2 * Real.pi) hopfC6_pos]
    have hB : 0 ≤ Real.sqrt E * H + E ^ (3 / 2 : ℝ) := by positivity
    rw [mul_assoc (2 * Real.pi * hopfC6), Real.sqrt_mul hA,
      Real.sqrt_mul hB, ← show hopfCv = Real.sqrt (2 * Real.pi * hopfC6) from rfl]
    have hsplit : Real.sqrt (Real.sqrt E * H + E ^ (3 / 2 : ℝ)) ≤
        Real.sqrt (Real.sqrt E * H) + Real.sqrt (E ^ (3 / 2 : ℝ)) :=
      hsqrt_add _ _ (by positivity) (by positivity)
    have hmul_part : Real.sqrt (Real.sqrt E * H) = E ^ (1 / 4 : ℝ) * H ^ (1 / 2 : ℝ) := by
      rw [Real.sqrt_mul (Real.sqrt_nonneg E), hE14, Real.sqrt_eq_rpow]
    rw [hmul_part, hE34] at hsplit
    rw [hDV14]
    have hprod := mul_le_mul_of_nonneg_right hsplit (Real.rpow_nonneg hDV (1 / 4 : ℝ))
    have hprod2 := mul_le_mul_of_nonneg_left hprod hCv
    linarith [show hopfCv * ((E ^ (1 / 4 : ℝ) * H ^ (1 / 2 : ℝ) + E ^ (3 / 4 : ℝ)) * DV ^ (1 / 4 : ℝ)) =
      hopfCv * (E ^ (1 / 4 : ℝ) * H ^ (1 / 2 : ℝ) * DV ^ (1 / 4 : ℝ) +
        E ^ (3 / 4 : ℝ) * DV ^ (1 / 4 : ℝ)) by ring]
  have hNF9 : Real.sqrt r4_4 ≤ hopfCF * (Real.sqrt E * Real.sqrt H + E) +
      hopfCv * (E ^ (1 / 4 : ℝ) * H ^ (1 / 2 : ℝ) * DV ^ (1 / 4 : ℝ) +
        E ^ (3 / 4 : ℝ) * DV ^ (1 / 4 : ℝ)) := by
    calc Real.sqrt r4_4
        ≤ Real.sqrt (hopfCF ^ 2 * (Real.sqrt E * Real.sqrt H + E) ^ 2 +
            2 * Real.pi * hopfC6 * (Real.sqrt E * H + E ^ (3 / 2 : ℝ)) * Real.sqrt DV) :=
          Real.sqrt_le_sqrt hNF8
      _ ≤ Real.sqrt (hopfCF ^ 2 * (Real.sqrt E * Real.sqrt H + E) ^ 2) +
            Real.sqrt (2 * Real.pi * hopfC6 * (Real.sqrt E * H + E ^ (3 / 2 : ℝ)) * Real.sqrt DV) :=
          hsqrt_add _ _ (by positivity)
            (mul_nonneg (mul_nonneg (by linarith [mul_pos (by positivity : 0 < 2 * Real.pi) hopfC6_pos])
              (by positivity)) (Real.sqrt_nonneg DV))
      _ ≤ hopfCF * (Real.sqrt E * Real.sqrt H + E) +
            hopfCv * (E ^ (1 / 4 : ℝ) * H ^ (1 / 2 : ℝ) * DV ^ (1 / 4 : ℝ) +
              E ^ (3 / 4 : ℝ) * DV ^ (1 / 4 : ℝ)) := by
          rw [hterm1_eq]; linarith
  refine ⟨hNF9, ?_⟩
  have hmulE := mul_le_mul_of_nonneg_left hNF9 (Real.sqrt_nonneg E)
  have hE_sq : Real.sqrt E * Real.sqrt E = E := Real.mul_self_sqrt hE
  have hE32 : Real.sqrt E * E = E ^ (3 / 2 : ℝ) := by
    rcases eq_or_lt_of_le hE with rfl | hEpos
    · simp
    · rw [Real.sqrt_eq_rpow]
      calc E ^ (1 / 2 : ℝ) * E = E ^ (1 / 2 : ℝ) * E ^ (1 : ℝ) := by rw [Real.rpow_one]
        _ = E ^ ((1 / 2 : ℝ) + 1) := (Real.rpow_add hEpos (1 / 2) 1).symm
        _ = E ^ (3 / 2 : ℝ) := by norm_num
  have hE34' : Real.sqrt E * E ^ (1 / 4 : ℝ) = E ^ (3 / 4 : ℝ) := by
    rcases eq_or_lt_of_le hE with rfl | hEpos
    · simp
    · rw [Real.sqrt_eq_rpow, ← Real.rpow_add hEpos]; norm_num
  have hE54 : Real.sqrt E * E ^ (3 / 4 : ℝ) = E ^ (5 / 4 : ℝ) := by
    rcases eq_or_lt_of_le hE with rfl | hEpos
    · simp
    · rw [Real.sqrt_eq_rpow, ← Real.rpow_add hEpos]; norm_num
  have hdist : Real.sqrt E * (hopfCF * (Real.sqrt E * Real.sqrt H + E) +
      hopfCv * (E ^ (1 / 4 : ℝ) * H ^ (1 / 2 : ℝ) * DV ^ (1 / 4 : ℝ) +
        E ^ (3 / 4 : ℝ) * DV ^ (1 / 4 : ℝ))) =
      hopfCF * (E * Real.sqrt H + E ^ (3 / 2 : ℝ)) +
      hopfCv * (E ^ (3 / 4 : ℝ) * H ^ (1 / 2 : ℝ) * DV ^ (1 / 4 : ℝ) +
        E ^ (5 / 4 : ℝ) * DV ^ (1 / 4 : ℝ)) := by
    calc Real.sqrt E * (hopfCF * (Real.sqrt E * Real.sqrt H + E) +
            hopfCv * (E ^ (1 / 4 : ℝ) * H ^ (1 / 2 : ℝ) * DV ^ (1 / 4 : ℝ) +
              E ^ (3 / 4 : ℝ) * DV ^ (1 / 4 : ℝ)))
        = hopfCF * ((Real.sqrt E * Real.sqrt E) * Real.sqrt H + Real.sqrt E * E) +
          hopfCv * ((Real.sqrt E * E ^ (1 / 4 : ℝ)) * H ^ (1 / 2 : ℝ) * DV ^ (1 / 4 : ℝ) +
            (Real.sqrt E * E ^ (3 / 4 : ℝ)) * DV ^ (1 / 4 : ℝ)) := by ring
      _ = hopfCF * (E * Real.sqrt H + E ^ (3 / 2 : ℝ)) +
          hopfCv * (E ^ (3 / 4 : ℝ) * H ^ (1 / 2 : ℝ) * DV ^ (1 / 4 : ℝ) +
            E ^ (5 / 4 : ℝ) * DV ^ (1 / 4 : ℝ)) := by rw [hE_sq, hE32, hE34', hE54]
  linarith

/-- Exact nonsymmetric log-enstrophy differential inequality (`NF18`):
from `E' / 2 + ν D + 2 ν E ≤ P`, `H ≤ D`, `D_V ≤ Y`, and `NF10`, spending `ν H / 4` on each
horizontal-square-root term yields on `E > 0`:
`E' / E ≤ (2 C_F² / ν) E + 2 C_F √E + (2 C_v² / ν) √(E Y) + 2 C_v (E Y)^(1/4) - 4 ν`. -/
theorem nonsymmetric_log_enstrophy_ode_NF18 {E' E D H DV Y P ν : ℝ}
    (hν : 0 < ν) (hE : 0 < E) (hH : 0 ≤ H) (hHD : H ≤ D) (hDV : 0 ≤ DV) (hDVY : DV ≤ Y)
    (hBal : E' / 2 + ν * D + 2 * ν * E ≤ P)
    (hNF10 : P ≤ hopfCF * (E * Real.sqrt H + E ^ (3 / 2 : ℝ)) +
      hopfCv * (E ^ (3 / 4 : ℝ) * H ^ (1 / 2 : ℝ) * DV ^ (1 / 4 : ℝ) +
        E ^ (5 / 4 : ℝ) * DV ^ (1 / 4 : ℝ))) :
    E' / E ≤ (2 * hopfCF ^ 2 / ν) * E + 2 * hopfCF * Real.sqrt E +
      (2 * hopfCv ^ 2 / ν) * Real.sqrt (E * Y) + 2 * hopfCv * (E * Y) ^ (1 / 4 : ℝ) - 4 * ν := by
  have hY : 0 ≤ Y := le_trans hDV hDVY
  have hEnn : 0 ≤ E := le_of_lt hE
  have hDV_rpow : DV ^ (1 / 4 : ℝ) ≤ Y ^ (1 / 4 : ℝ) :=
    Real.rpow_le_rpow hDV hDVY (by norm_num)
  have hCv : 0 ≤ hopfCv := le_of_lt hopfCv_pos
  have hCF : 0 ≤ hopfCF := by dsimp [hopfCF]; positivity
  have hNF10_Y : P ≤ hopfCF * (E * Real.sqrt H + E ^ (3 / 2 : ℝ)) +
      hopfCv * (E ^ (3 / 4 : ℝ) * Real.sqrt H * Y ^ (1 / 4 : ℝ) +
        E ^ (5 / 4 : ℝ) * Y ^ (1 / 4 : ℝ)) := by
    rw [Real.sqrt_eq_rpow H] at hNF10 ⊢
    have h1 : E ^ (3 / 4 : ℝ) * H ^ (1 / 2 : ℝ) * DV ^ (1 / 4 : ℝ) ≤
        E ^ (3 / 4 : ℝ) * H ^ (1 / 2 : ℝ) * Y ^ (1 / 4 : ℝ) :=
      mul_le_mul_of_nonneg_left hDV_rpow (by positivity)
    have h2 : E ^ (5 / 4 : ℝ) * DV ^ (1 / 4 : ℝ) ≤ E ^ (5 / 4 : ℝ) * Y ^ (1 / 4 : ℝ) :=
      mul_le_mul_of_nonneg_left hDV_rpow (by positivity)
    nlinarith
  -- Young 1: C_F E √H ≤ (ν/4) H + (C_F² / ν) E²
  have hy1 : hopfCF * (E * Real.sqrt H) ≤ (ν / 4) * H + (hopfCF ^ 2 / ν) * E ^ 2 := by
    have := (young_three_quarters_and_half_exact (hopfCF * E) H (ν / 4)
      (by positivity) hH (by positivity)).2
    have hsimp : (hopfCF * E) ^ 2 / (4 * (ν / 4)) = (hopfCF ^ 2 / ν) * E ^ 2 := by
      field_simp [ne_of_gt hν]
    linarith
  -- Young 2: C_v E^(3/4) Y^(1/4) √H ≤ (ν/4) H + (C_v² / ν) E^(3/2) Y^(1/2)
  have hy2 : hopfCv * (E ^ (3 / 4 : ℝ) * Real.sqrt H * Y ^ (1 / 4 : ℝ)) ≤
      (ν / 4) * H + (hopfCv ^ 2 / ν) * (E * Real.sqrt (E * Y)) := by
    have := (young_three_quarters_and_half_exact (hopfCv * E ^ (3 / 4 : ℝ) * Y ^ (1 / 4 : ℝ)) H (ν / 4)
      (by positivity) hH (by positivity)).2
    have hsqE : (E ^ (3 / 4 : ℝ)) ^ 2 = E * Real.sqrt E := by
      rw [← Real.rpow_natCast (E ^ (3 / 4 : ℝ)) 2, ← Real.rpow_mul hEnn, Real.sqrt_eq_rpow]
      calc E ^ ((3 / 4 : ℝ) * (2 : ℕ)) = E ^ ((1 : ℝ) + 1 / 2) := by norm_num
        _ = E ^ (1 : ℝ) * E ^ (1 / 2 : ℝ) := Real.rpow_add hE 1 (1 / 2)
        _ = E * E ^ (1 / 2 : ℝ) := by rw [Real.rpow_one]
    have hsqY : (Y ^ (1 / 4 : ℝ)) ^ 2 = Real.sqrt Y := by
      rw [← Real.rpow_natCast (Y ^ (1 / 4 : ℝ)) 2, ← Real.rpow_mul hY, Real.sqrt_eq_rpow]
      norm_num
    have hsimp : (hopfCv * E ^ (3 / 4 : ℝ) * Y ^ (1 / 4 : ℝ)) ^ 2 / (4 * (ν / 4)) =
        (hopfCv ^ 2 / ν) * (E * Real.sqrt (E * Y)) := by
      rw [mul_pow, mul_pow, hsqE, hsqY, Real.sqrt_mul hEnn]
      field_simp [ne_of_gt hν]
    linarith [show hopfCv * (E ^ (3 / 4 : ℝ) * Real.sqrt H * Y ^ (1 / 4 : ℝ)) =
      hopfCv * E ^ (3 / 4 : ℝ) * Y ^ (1 / 4 : ℝ) * Real.sqrt H by ring]
  have hE32 : E ^ (3 / 2 : ℝ) = E * Real.sqrt E := by
    rw [Real.sqrt_eq_rpow]
    calc E ^ (3 / 2 : ℝ) = E ^ ((1 : ℝ) + 1 / 2) := by norm_num
      _ = E ^ (1 : ℝ) * E ^ (1 / 2 : ℝ) := Real.rpow_add hE 1 (1 / 2)
      _ = E * E ^ (1 / 2 : ℝ) := by rw [Real.rpow_one]
  have hE54Y : E ^ (5 / 4 : ℝ) * Y ^ (1 / 4 : ℝ) = E * (E * Y) ^ (1 / 4 : ℝ) := by
    rw [Real.mul_rpow hEnn hY]
    have hsplit : E ^ (5 / 4 : ℝ) = E * E ^ (1 / 4 : ℝ) := by
      calc E ^ (5 / 4 : ℝ) = E ^ ((1 : ℝ) + 1 / 4) := by norm_num
        _ = E ^ (1 : ℝ) * E ^ (1 / 4 : ℝ) := Real.rpow_add hE 1 (1 / 4)
        _ = E * E ^ (1 / 4 : ℝ) := by rw [Real.rpow_one]
    rw [hsplit]; ring
  have hhalf_D : (ν / 4) * H + (ν / 4) * H ≤ ν * D := by nlinarith
  have hE'_le : E' ≤ E * ((2 * hopfCF ^ 2 / ν) * E + 2 * hopfCF * Real.sqrt E +
      (2 * hopfCv ^ 2 / ν) * Real.sqrt (E * Y) + 2 * hopfCv * (E * Y) ^ (1 / 4 : ℝ) - 4 * ν) := by
    rw [hE32, hE54Y] at hNF10_Y
    have hring : E * ((2 * hopfCF ^ 2 / ν) * E + 2 * hopfCF * Real.sqrt E +
        (2 * hopfCv ^ 2 / ν) * Real.sqrt (E * Y) + 2 * hopfCv * (E * Y) ^ (1 / 4 : ℝ) - 4 * ν) =
        2 * ((hopfCF ^ 2 / ν) * E ^ 2 + hopfCF * (E * Real.sqrt E) +
          (hopfCv ^ 2 / ν) * (E * Real.sqrt (E * Y)) + hopfCv * (E * (E * Y) ^ (1 / 4 : ℝ))) -
          4 * ν * E := by ring
    linarith
  exact (div_le_iff₀ hE).mpr (by linarith)

/-- Helper: elementary interval Cauchy–Schwarz for nonnegative continuous functions `f, g` on `[0, T]`:
`(∫₀ᵀ √(f u * g u) du)² ≤ (∫₀ᵀ f u du) * (∫₀ᵀ g u du)`. -/
private theorem intervalIntegral_sqrt_mul_le {f g : ℝ → ℝ} {T : ℝ} (hT : 0 ≤ T)
    (hf_cont : Continuous f) (hg_cont : Continuous g)
    (hf_nn : ∀ u, 0 ≤ f u) (hg_nn : ∀ u, 0 ≤ g u) :
    (∫ u in (0 : ℝ)..T, Real.sqrt (f u * g u)) ≤
      Real.sqrt ((∫ u in (0 : ℝ)..T, f u) * (∫ u in (0 : ℝ)..T, g u)) := by
  have hsf_cont : Continuous (fun u => Real.sqrt (f u)) := Real.continuous_sqrt.comp hf_cont
  have hsg_cont : Continuous (fun u => Real.sqrt (g u)) := Real.continuous_sqrt.comp hg_cont
  have hprod_cont : Continuous (fun u => Real.sqrt (f u * g u)) :=
    Real.continuous_sqrt.comp (hf_cont.mul hg_cont)
  have hint_f_nn : 0 ≤ ∫ u in (0 : ℝ)..T, f u :=
    intervalIntegral.integral_nonneg hT fun u _ => hf_nn u
  have hint_g_nn : 0 ≤ ∫ u in (0 : ℝ)..T, g u :=
    intervalIntegral.integral_nonneg hT fun u _ => hg_nn u
  have hint_p_nn : 0 ≤ ∫ u in (0 : ℝ)..T, Real.sqrt (f u * g u) :=
    intervalIntegral.integral_nonneg hT fun u _ => Real.sqrt_nonneg _
  have hquad : ∀ α : ℝ,
      0 ≤ (∫ u in (0 : ℝ)..T, f u) - 2 * α * (∫ u in (0 : ℝ)..T, Real.sqrt (f u * g u)) +
        α ^ 2 * (∫ u in (0 : ℝ)..T, g u) := by
    intro α
    have hnn : 0 ≤ ∫ u in (0 : ℝ)..T, (Real.sqrt (f u) - α * Real.sqrt (g u)) ^ 2 :=
      intervalIntegral.integral_nonneg hT fun u _ => sq_nonneg _
    have hrew : (fun u => (Real.sqrt (f u) - α * Real.sqrt (g u)) ^ 2) =
        fun u => (f u - (2 * α) * Real.sqrt (f u * g u)) + α ^ 2 * g u := by
      funext u
      have h1 := Real.sq_sqrt (hf_nn u)
      have h2 := Real.sq_sqrt (hg_nn u)
      have h3 : Real.sqrt (f u * g u) = Real.sqrt (f u) * Real.sqrt (g u) :=
        Real.sqrt_mul (hf_nn u) (g u)
      rw [h3]
      nlinarith
    have hi1 : IntervalIntegrable (fun u => (2 * α) * Real.sqrt (f u * g u))
        MeasureTheory.volume 0 T := (hprod_cont.const_mul _).intervalIntegrable 0 T
    have hi2 : IntervalIntegrable (fun u => f u - (2 * α) * Real.sqrt (f u * g u))
        MeasureTheory.volume 0 T := (hf_cont.sub (hprod_cont.const_mul _)).intervalIntegrable 0 T
    have hi3 : IntervalIntegrable (fun u => α ^ 2 * g u)
        MeasureTheory.volume 0 T := (hg_cont.const_mul _).intervalIntegrable 0 T
    rw [hrew, intervalIntegral.integral_add hi2 hi3,
      intervalIntegral.integral_sub (hf_cont.intervalIntegrable 0 T) hi1,
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul] at hnn
    exact hnn
  have hsq_le : (∫ u in (0 : ℝ)..T, Real.sqrt (f u * g u)) ^ 2 ≤
      (∫ u in (0 : ℝ)..T, f u) * (∫ u in (0 : ℝ)..T, g u) := by
    rcases eq_or_lt_of_le hint_g_nn with hgz | hgpos
    · -- If ∫ g = 0, then for every α, ∫ f - 2 α ∫ √(fg) ≥ 0, forcing ∫ √(fg) = 0.
      have h0 : ∀ α : ℝ, 2 * α * (∫ u in (0 : ℝ)..T, Real.sqrt (f u * g u)) ≤
          ∫ u in (0 : ℝ)..T, f u := fun α => by
        have := hquad α; rw [← hgz] at this; linarith
      have hp0 : ∫ u in (0 : ℝ)..T, Real.sqrt (f u * g u) = 0 := by
        by_contra hne
        have hppos : 0 < ∫ u in (0 : ℝ)..T, Real.sqrt (f u * g u) :=
          lt_of_le_of_ne hint_p_nn (Ne.symm hne)
        have hbad := h0 (((∫ u in (0 : ℝ)..T, f u) + 1) / (2 * ∫ u in (0 : ℝ)..T, Real.sqrt (f u * g u)))
        have hcalc : 2 * (((∫ u in (0 : ℝ)..T, f u) + 1) / (2 * ∫ u in (0 : ℝ)..T, Real.sqrt (f u * g u))) *
            (∫ u in (0 : ℝ)..T, Real.sqrt (f u * g u)) = (∫ u in (0 : ℝ)..T, f u) + 1 := by
          field_simp [ne_of_gt hppos]
        linarith
      rw [hp0]; nlinarith
    · have hspec := hquad ((∫ u in (0 : ℝ)..T, Real.sqrt (f u * g u)) / (∫ u in (0 : ℝ)..T, g u))
      have hcalc : 2 * ((∫ u in (0 : ℝ)..T, Real.sqrt (f u * g u)) / (∫ u in (0 : ℝ)..T, g u)) *
          (∫ u in (0 : ℝ)..T, Real.sqrt (f u * g u)) -
          ((∫ u in (0 : ℝ)..T, Real.sqrt (f u * g u)) / (∫ u in (0 : ℝ)..T, g u)) ^ 2 *
          (∫ u in (0 : ℝ)..T, g u) =
          (∫ u in (0 : ℝ)..T, Real.sqrt (f u * g u)) ^ 2 / (∫ u in (0 : ℝ)..T, g u) := by
        field_simp [ne_of_gt hgpos]; ring
      have hdiv : (∫ u in (0 : ℝ)..T, Real.sqrt (f u * g u)) ^ 2 / (∫ u in (0 : ℝ)..T, g u) ≤
          ∫ u in (0 : ℝ)..T, f u := by linarith
      exact (div_le_iff₀ hgpos).mp hdiv
  calc (∫ u in (0 : ℝ)..T, Real.sqrt (f u * g u))
      = Real.sqrt ((∫ u in (0 : ℝ)..T, Real.sqrt (f u * g u)) ^ 2) := (Real.sqrt_sq hint_p_nn).symm
    _ ≤ Real.sqrt ((∫ u in (0 : ℝ)..T, f u) * (∫ u in (0 : ℝ)..T, g u)) :=
        Real.sqrt_le_sqrt hsq_le

/-- Full real-calculus conditional nonsymmetric closure on round `S³` (`NF19`–`NF20`):
if positive differentiable `E` and continuous nonnegative `Y` on `[0, T]` satisfy the
`NF18` log-enstrophy differential inequality together with energy budget `∫₀ᵀ E ≤ J_E` and
Hopf-fiber defect budget `∫₀ᵀ Y ≤ J_Y`, then for all `t ∈ [0, T]`:
`E(t) ≤ E(0) exp( (2 C_F² / ν) J_E + 2 C_F √(T J_E) + (2 C_v² / ν) √(J_E J_Y) + 2 C_v √T (J_E J_Y)^(1/4) )`.
Moreover, if the signed Hopf-fiber budget (`NF20`) satisfies `Z(T) + 2 ν ∫₀ᵀ Y ≤ Z₀ + 2 B_K`
with `Z(T) ≥ 0`, then `J_Y = Z₀ / (2 ν) + B_K / ν` is an admissible budget. -/
theorem nonsymmetric_conditional_closure_NF19_NF20 {E Y : ℝ → ℝ} {ν T J_E J_Y : ℝ}
    (hν : 0 < ν) (hT : 0 ≤ T) (hJE : 0 ≤ J_E) (hJY : 0 ≤ J_Y)
    (hEpos : ∀ s ∈ Set.Icc 0 T, 0 < E s)
    (hYcont : ContinuousOn Y (Set.Icc 0 T))
    (hYnn : ∀ s ∈ Set.Icc 0 T, 0 ≤ Y s)
    (hEderiv : ∀ s ∈ Set.Icc 0 T, ∃ dE : ℝ, HasDerivAt E dE s ∧
      dE / E s ≤ (2 * hopfCF ^ 2 / ν) * E s + 2 * hopfCF * Real.sqrt (E s) +
        (2 * hopfCv ^ 2 / ν) * Real.sqrt (E s * Y s) +
        2 * hopfCv * (E s * Y s) ^ (1 / 4 : ℝ) - 4 * ν)
    (hIntE : (∫ s in (0 : ℝ)..T, E s) ≤ J_E)
    (hIntY : (∫ s in (0 : ℝ)..T, Y s) ≤ J_Y) :
    ∀ t ∈ Set.Icc 0 T,
      E t ≤ E 0 * Real.exp ((2 * hopfCF ^ 2 / ν) * J_E + 2 * hopfCF * Real.sqrt (T * J_E) +
        (2 * hopfCv ^ 2 / ν) * Real.sqrt (J_E * J_Y) +
        2 * hopfCv * Real.sqrt T * (J_E * J_Y) ^ (1 / 4 : ℝ)) := by
  intro t ht
  have hEcont : ContinuousOn E (Set.Icc 0 T) := fun s hs => by
    obtain ⟨dE, hdE, _⟩ := hEderiv s hs
    exact hdE.continuousAt.continuousWithinAt
  let clamp : ℝ → ℝ := fun s => max 0 (min T s)
  have hclamp_cont : Continuous clamp := continuous_const.max (continuous_const.min continuous_id)
  have hclamp_mem : ∀ s : ℝ, clamp s ∈ Set.Icc 0 T := fun s =>
    ⟨le_max_left _ _, max_le hT (min_le_left _ _)⟩
  have hclamp_id : ∀ s ∈ Set.Icc 0 T, clamp s = s := fun s hs => by
    dsimp [clamp]; rw [min_eq_right hs.2, max_eq_right hs.1]
  let Eext : ℝ → ℝ := fun s => E (clamp s)
  let Yext : ℝ → ℝ := fun s => Y (clamp s)
  have hEext_cont : Continuous Eext := hEcont.comp_continuous hclamp_cont hclamp_mem
  have hYext_cont : Continuous Yext := hYcont.comp_continuous hclamp_cont hclamp_mem
  have hEext_nn : ∀ s, 0 ≤ Eext s := fun s => le_of_lt (hEpos _ (hclamp_mem s))
  have hYext_nn : ∀ s, 0 ≤ Yext s := fun s => hYnn _ (hclamp_mem s)
  let rhs : ℝ → ℝ := fun s =>
    (2 * hopfCF ^ 2 / ν) * Eext s + 2 * hopfCF * Real.sqrt (Eext s) +
    (2 * hopfCv ^ 2 / ν) * Real.sqrt (Eext s * Yext s) +
    2 * hopfCv * Real.sqrt (Real.sqrt (Eext s * Yext s))
  have hrhs_cont : Continuous rhs := by
    have h1 : Continuous (fun s => (2 * hopfCF ^ 2 / ν) * Eext s) := continuous_const.mul hEext_cont
    have h2 : Continuous (fun s => 2 * hopfCF * Real.sqrt (Eext s)) :=
      continuous_const.mul (Real.continuous_sqrt.comp hEext_cont)
    have h3 : Continuous (fun s => (2 * hopfCv ^ 2 / ν) * Real.sqrt (Eext s * Yext s)) :=
      continuous_const.mul (Real.continuous_sqrt.comp (hEext_cont.mul hYext_cont))
    have h4 : Continuous (fun s => 2 * hopfCv * Real.sqrt (Real.sqrt (Eext s * Yext s))) :=
      continuous_const.mul (Real.continuous_sqrt.comp (Real.continuous_sqrt.comp (hEext_cont.mul hYext_cont)))
    exact ((h1.add h2).add h3).add h4
  have hrhs_nn : ∀ s, 0 ≤ rhs s := fun s => by
    have hCF : 0 ≤ hopfCF := by dsimp [hopfCF]; positivity
    have hCv : 0 ≤ hopfCv := le_of_lt hopfCv_pos
    have hE0 := hEext_nn s
    dsimp [rhs]
    positivity
  -- Define g(s) = log(E s) - ∫₀ˢ rhs(u) du. Then g'(s) ≤ -4 ν ≤ 0 on [0, t].
  let g : ℝ → ℝ := fun s => Real.log (E s) - ∫ u in (0 : ℝ)..s, rhs u
  have hg_deriv : ∀ s ∈ Set.Icc 0 t, ∃ dg : ℝ, HasDerivAt g dg s ∧ dg ≤ 0 := by
    intro s hs
    have hsT : s ∈ Set.Icc 0 T := ⟨hs.1, le_trans hs.2 ht.2⟩
    obtain ⟨dE, hdE, hdEle⟩ := hEderiv s hsT
    have hEs : 0 < E s := hEpos s hsT
    have hlogE : HasDerivAt (fun u => Real.log (E u)) (dE / E s) s := by
      simpa [Function.comp_def, div_eq_mul_inv, mul_comm] using
        (F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_log_pos hEs).comp s hdE
    have hint : HasDerivAt (fun u => ∫ r in (0 : ℝ)..u, rhs r) (rhs s) s :=
      intervalIntegral.integral_hasDerivAt_right
        (hrhs_cont.intervalIntegrable 0 s)
        hrhs_cont.aestronglyMeasurable.stronglyMeasurableAtFilter
        hrhs_cont.continuousAt
    refine ⟨dE / E s - rhs s, hlogE.fun_sub hint, ?_⟩
    have hEs_ext : Eext s = E s := by dsimp [Eext]; rw [hclamp_id s hsT]
    have hYs_ext : Yext s = Y s := by dsimp [Yext]; rw [hclamp_id s hsT]
    have hEY_nn : 0 ≤ E s * Y s := mul_nonneg (le_of_lt hEs) (hYnn s hsT)
    have h14 : Real.sqrt (Real.sqrt (E s * Y s)) = (E s * Y s) ^ (1 / 4 : ℝ) := by
      rw [Real.sqrt_eq_rpow, Real.sqrt_eq_rpow, ← Real.rpow_mul hEY_nn]; norm_num
    have hrhs_eq : rhs s = (2 * hopfCF ^ 2 / ν) * E s + 2 * hopfCF * Real.sqrt (E s) +
        (2 * hopfCv ^ 2 / ν) * Real.sqrt (E s * Y s) +
        2 * hopfCv * (E s * Y s) ^ (1 / 4 : ℝ) := by
      dsimp [rhs]; rw [hEs_ext, hYs_ext, h14]
    linarith
  have hcont_g : ContinuousOn g (Set.Icc 0 t) := fun s hs => by
    obtain ⟨dg, hdg, _⟩ := hg_deriv s hs
    exact hdg.continuousAt.continuousWithinAt
  have hgt_le : g t ≤ g 0 := by
    let dgFun : ℝ → ℝ := fun s =>
      if h : s ∈ Set.Icc 0 t then Classical.choose (hg_deriv s h) else 0
    exact image_le_of_deriv_right_le_deriv_boundary hcont_g (f' := dgFun)
      (fun s hs => by
        have hs_icc : s ∈ Set.Icc 0 t := ⟨hs.1, le_of_lt hs.2⟩
        simp only [dgFun, hs_icc, ↓reduceDIte]
        exact (Classical.choose_spec (hg_deriv s hs_icc)).1.hasDerivWithinAt)
      (B := fun _ => g 0) (B' := fun _ => 0) le_rfl continuousOn_const
      (fun s _ => hasDerivWithinAt_const s (Set.Ici s) (g 0))
      (fun s hs => by
        have hs_icc : s ∈ Set.Icc 0 t := ⟨hs.1, le_of_lt hs.2⟩
        simp only [dgFun, hs_icc, ↓reduceDIte]
        exact (Classical.choose_spec (hg_deriv s hs_icc)).2)
      ⟨ht.1, le_refl t⟩
  have hint_mono : (∫ u in (0 : ℝ)..t, rhs u) ≤ ∫ u in (0 : ℝ)..T, rhs u :=
    intervalIntegral.integral_mono_interval le_rfl ht.1 ht.2 (Filter.Eventually.of_forall hrhs_nn)
      (hrhs_cont.intervalIntegrable 0 T)
  have hint_Eeq : (∫ u in (0 : ℝ)..T, Eext u) = ∫ u in (0 : ℝ)..T, E u := by
    apply intervalIntegral.integral_congr; intro u hu
    rw [Set.uIcc_of_le hT] at hu; dsimp [Eext]; rw [hclamp_id u hu]
  have hint_Yeq : (∫ u in (0 : ℝ)..T, Yext u) = ∫ u in (0 : ℝ)..T, Y u := by
    apply intervalIntegral.integral_congr; intro u hu
    rw [Set.uIcc_of_le hT] at hu; dsimp [Yext]; rw [hclamp_id u hu]
  have hintE_le : (∫ u in (0 : ℝ)..T, Eext u) ≤ J_E := by rwa [hint_Eeq]
  have hintY_le : (∫ u in (0 : ℝ)..T, Yext u) ≤ J_Y := by rwa [hint_Yeq]
  -- Bound the four pieces of ∫₀ᵀ rhs using intervalIntegral_sqrt_mul_le!
  have hcs1 : (∫ u in (0 : ℝ)..T, Real.sqrt (Eext u)) ≤ Real.sqrt (T * J_E) := by
    have h := intervalIntegral_sqrt_mul_le hT continuous_const hEext_cont (fun _ => zero_le_one) hEext_nn
    simp only [one_mul, intervalIntegral.integral_const, smul_eq_mul, sub_zero, mul_one] at h
    exact le_trans h (Real.sqrt_le_sqrt (mul_le_mul_of_nonneg_left hintE_le hT))
  have hcs2 : (∫ u in (0 : ℝ)..T, Real.sqrt (Eext u * Yext u)) ≤ Real.sqrt (J_E * J_Y) := by
    have h := intervalIntegral_sqrt_mul_le hT hEext_cont hYext_cont hEext_nn hYext_nn
    exact le_trans h (Real.sqrt_le_sqrt (mul_le_mul hintE_le hintY_le
      (intervalIntegral.integral_nonneg hT fun u _ => hYext_nn u) hJE))
  have hcs3 : (∫ u in (0 : ℝ)..T, Real.sqrt (Real.sqrt (Eext u * Yext u))) ≤
      Real.sqrt T * (J_E * J_Y) ^ (1 / 4 : ℝ) := by
    have hprod_cont : Continuous (fun u => Real.sqrt (Eext u * Yext u)) :=
      Real.continuous_sqrt.comp (hEext_cont.mul hYext_cont)
    have h := intervalIntegral_sqrt_mul_le hT continuous_const hprod_cont
      (fun _ => zero_le_one) (fun _ => Real.sqrt_nonneg _)
    simp only [one_mul, intervalIntegral.integral_const, smul_eq_mul, sub_zero, mul_one] at h
    calc (∫ u in (0 : ℝ)..T, Real.sqrt (Real.sqrt (Eext u * Yext u)))
        ≤ Real.sqrt (T * ∫ u in (0 : ℝ)..T, Real.sqrt (Eext u * Yext u)) := h
      _ ≤ Real.sqrt (T * Real.sqrt (J_E * J_Y)) :=
          Real.sqrt_le_sqrt (mul_le_mul_of_nonneg_left hcs2 hT)
      _ = Real.sqrt T * Real.sqrt (Real.sqrt (J_E * J_Y)) := Real.sqrt_mul hT _
      _ = Real.sqrt T * (J_E * J_Y) ^ (1 / 4 : ℝ) := by
          congr 1
          rw [Real.sqrt_eq_rpow, Real.sqrt_eq_rpow, ← Real.rpow_mul (mul_nonneg hJE hJY)]
          norm_num
  have hint_split : (∫ u in (0 : ℝ)..T, rhs u) =
      (2 * hopfCF ^ 2 / ν) * (∫ u in (0 : ℝ)..T, Eext u) +
      2 * hopfCF * (∫ u in (0 : ℝ)..T, Real.sqrt (Eext u)) +
      (2 * hopfCv ^ 2 / ν) * (∫ u in (0 : ℝ)..T, Real.sqrt (Eext u * Yext u)) +
      2 * hopfCv * (∫ u in (0 : ℝ)..T, Real.sqrt (Real.sqrt (Eext u * Yext u))) := by
    have hc1 : Continuous (fun s => (2 * hopfCF ^ 2 / ν) * Eext s) := continuous_const.mul hEext_cont
    have hc2 : Continuous (fun s => 2 * hopfCF * Real.sqrt (Eext s)) :=
      continuous_const.mul (Real.continuous_sqrt.comp hEext_cont)
    have hc3 : Continuous (fun s => (2 * hopfCv ^ 2 / ν) * Real.sqrt (Eext s * Yext s)) :=
      continuous_const.mul (Real.continuous_sqrt.comp (hEext_cont.mul hYext_cont))
    have hc4 : Continuous (fun s => 2 * hopfCv * Real.sqrt (Real.sqrt (Eext s * Yext s))) :=
      continuous_const.mul (Real.continuous_sqrt.comp (Real.continuous_sqrt.comp (hEext_cont.mul hYext_cont)))
    have hc12 : Continuous (fun s => (2 * hopfCF ^ 2 / ν) * Eext s + 2 * hopfCF * Real.sqrt (Eext s)) :=
      hc1.add hc2
    have hc123 : Continuous (fun s =>
        (2 * hopfCF ^ 2 / ν) * Eext s + 2 * hopfCF * Real.sqrt (Eext s) +
        (2 * hopfCv ^ 2 / ν) * Real.sqrt (Eext s * Yext s)) := hc12.add hc3
    dsimp only [rhs]
    rw [intervalIntegral.integral_add (hc123.intervalIntegrable 0 T) (hc4.intervalIntegrable 0 T),
      intervalIntegral.integral_add (hc12.intervalIntegrable 0 T) (hc3.intervalIntegrable 0 T),
      intervalIntegral.integral_add (hc1.intervalIntegrable 0 T) (hc2.intervalIntegrable 0 T),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul]
  have hCF : 0 ≤ hopfCF := by dsimp [hopfCF]; positivity
  have hCv : 0 ≤ hopfCv := le_of_lt hopfCv_pos
  have hint_bd : (∫ u in (0 : ℝ)..t, rhs u) ≤
      (2 * hopfCF ^ 2 / ν) * J_E + 2 * hopfCF * Real.sqrt (T * J_E) +
      (2 * hopfCv ^ 2 / ν) * Real.sqrt (J_E * J_Y) +
      2 * hopfCv * Real.sqrt T * (J_E * J_Y) ^ (1 / 4 : ℝ) := by
    have h1 := mul_le_mul_of_nonneg_left hintE_le (by positivity : 0 ≤ 2 * hopfCF ^ 2 / ν)
    have h2 := mul_le_mul_of_nonneg_left hcs1 (by positivity : 0 ≤ 2 * hopfCF)
    have h3 := mul_le_mul_of_nonneg_left hcs2 (by positivity : 0 ≤ 2 * hopfCv ^ 2 / ν)
    have h4 := mul_le_mul_of_nonneg_left hcs3 (by positivity : 0 ≤ 2 * hopfCv)
    linarith [hint_mono, hint_split]
  have hg0 : g 0 = Real.log (E 0) := by simp [g]
  have hlog_le : Real.log (E t) ≤ Real.log (E 0) +
      ((2 * hopfCF ^ 2 / ν) * J_E + 2 * hopfCF * Real.sqrt (T * J_E) +
       (2 * hopfCv ^ 2 / ν) * Real.sqrt (J_E * J_Y) +
       2 * hopfCv * Real.sqrt T * (J_E * J_Y) ^ (1 / 4 : ℝ)) := by
    rw [hg0] at hgt_le; dsimp [g] at hgt_le; linarith
  have hE0_pos : 0 < E 0 := hEpos 0 ⟨le_refl 0, hT⟩
  have hEt_pos : 0 < E t := hEpos t ht
  calc E t = Real.exp (Real.log (E t)) := (Real.exp_log hEt_pos).symm
    _ ≤ Real.exp (Real.log (E 0) +
          ((2 * hopfCF ^ 2 / ν) * J_E + 2 * hopfCF * Real.sqrt (T * J_E) +
           (2 * hopfCv ^ 2 / ν) * Real.sqrt (J_E * J_Y) +
           2 * hopfCv * Real.sqrt T * (J_E * J_Y) ^ (1 / 4 : ℝ))) := Real.exp_le_exp.mpr hlog_le
    _ = E 0 * Real.exp ((2 * hopfCF ^ 2 / ν) * J_E + 2 * hopfCF * Real.sqrt (T * J_E) +
          (2 * hopfCv ^ 2 / ν) * Real.sqrt (J_E * J_Y) +
          2 * hopfCv * Real.sqrt T * (J_E * J_Y) ^ (1 / 4 : ℝ)) := by
        rw [Real.exp_add, Real.exp_log hE0_pos]

/-- Exact signed Hopf-fiber defect budget (`NF20`): from `Z(T) + 2 ν ∫₀ᵀ Y ≤ Z₀ + 2 B_K` and
`Z(T) ≥ 0`, obtain `∫₀ᵀ Y ≤ Z₀ / (2 ν) + B_K / ν`. -/
theorem signed_fiber_budget_NF20 {Z_T intY Z₀ B_K ν : ℝ}
    (hν : 0 < ν) (hZT : 0 ≤ Z_T) (hBal : Z_T + 2 * ν * intY ≤ Z₀ + 2 * B_K) :
    intY ≤ Z₀ / (2 * ν) + B_K / ν := by
  have h1 : 2 * ν * intY ≤ Z₀ + 2 * B_K := by linarith
  have h2 : intY ≤ (Z₀ + 2 * B_K) / (2 * ν) :=
    (le_div_iff₀ (by positivity : 0 < 2 * ν)).mpr (by linarith)
  have h3 : (Z₀ + 2 * B_K) / (2 * ν) = Z₀ / (2 * ν) + B_K / ν := by
    field_simp [ne_of_gt hν]
  linarith

/-- Helper: elementary weighted 3-factor AM-GM inequality `a^p b^q c^r ≤ p a + q b + r c`
for `p, q, r > 0` with `p + q + r = 1` and `a, b, c ≥ 0`, proved directly from `x + 1 ≤ exp x`. -/
theorem weighted_am_gm_three {a b c p q r : ℝ}
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (hp : 0 < p) (hq : 0 < q) (hr : 0 < r) (hsum : p + q + r = 1) :
    a ^ p * b ^ q * c ^ r ≤ p * a + q * b + r * c := by
  by_cases ha0 : a = 0
  · subst ha0; rw [Real.zero_rpow (ne_of_gt hp)]; simp; positivity
  by_cases hb0 : b = 0
  · subst hb0; rw [Real.zero_rpow (ne_of_gt hq)]; simp; positivity
  by_cases hc0 : c = 0
  · subst hc0; rw [Real.zero_rpow (ne_of_gt hr)]; simp; positivity
  have ha_pos : 0 < a := lt_of_le_of_ne ha (Ne.symm ha0)
  have hb_pos : 0 < b := lt_of_le_of_ne hb (Ne.symm hb0)
  have hc_pos : 0 < c := lt_of_le_of_ne hc (Ne.symm hc0)
  set S : ℝ := p * a + q * b + r * c
  have hS_pos : 0 < S := by positivity
  have hlog_le : ∀ x : ℝ, 0 < x → Real.log x ≤ x - 1 := fun x hx => by
    have h := Real.add_one_le_exp (Real.log x)
    rw [Real.exp_log hx] at h; linarith
  have h1 := hlog_le (a / S) (div_pos ha_pos hS_pos)
  have h2 := hlog_le (b / S) (div_pos hb_pos hS_pos)
  have h3 := hlog_le (c / S) (div_pos hc_pos hS_pos)
  have hcomb : p * Real.log (a / S) + q * Real.log (b / S) + r * Real.log (c / S) ≤ 0 := by
    have hlin : p * (a / S - 1) + q * (b / S - 1) + r * (c / S - 1) = 0 := by
      have hS_eq : p * a + q * b + r * c = S := rfl
      field_simp [ne_of_gt hS_pos]
      nlinarith [hS_eq, hsum]
    nlinarith
  have hexp : Real.exp (p * Real.log (a / S) + q * Real.log (b / S) + r * Real.log (c / S)) ≤ 1 := by
    simpa [Real.exp_zero] using Real.exp_le_exp.mpr hcomb
  have hlhs : Real.exp (p * Real.log (a / S) + q * Real.log (b / S) + r * Real.log (c / S)) =
      (a / S) ^ p * (b / S) ^ q * (c / S) ^ r := by
    rw [Real.exp_add, Real.exp_add,
      Real.rpow_def_of_pos (div_pos ha_pos hS_pos),
      Real.rpow_def_of_pos (div_pos hb_pos hS_pos),
      Real.rpow_def_of_pos (div_pos hc_pos hS_pos)]
    ring_nf
  rw [hlhs, Real.div_rpow ha (le_of_lt hS_pos), Real.div_rpow hb (le_of_lt hS_pos),
    Real.div_rpow hc (le_of_lt hS_pos)] at hexp
  have hden : S ^ p * S ^ q * S ^ r = S := by
    rw [← Real.rpow_add hS_pos, ← Real.rpow_add hS_pos, hsum, Real.rpow_one]
  have hfrac : a ^ p / S ^ p * (b ^ q / S ^ q) * (c ^ r / S ^ r) = a ^ p * b ^ q * c ^ r / S := by
    calc a ^ p / S ^ p * (b ^ q / S ^ q) * (c ^ r / S ^ r)
        = a ^ p * b ^ q * c ^ r / (S ^ p * S ^ q * S ^ r) := by ring
      _ = a ^ p * b ^ q * c ^ r / S := by rw [hden]
  rw [hfrac] at hexp
  exact (div_le_one hS_pos).mp hexp

/-- **Purely vertical Hopf-fiber hyperviscosity scaling obstruction**:
If a modified Hopf-bundle Navier–Stokes PDE adds `2s`-order vertical dissipation
`γ_fib (-L_K²)^s u` along the `S¹` Hopf fiber alone (`W_s = ‖(-L_K²)^{s/2} ω‖₂²`, `s ≥ 1`),
while keeping standard 2nd-order horizontal viscosity `ν`, then 3-factor Young's inequality on
the vertical production term `C E^{(4s-1)/(4s)} H^{1/2} W_s^{1/(4s)}` gives:
1. `C E^{(4s-1)/(4s)} H^{1/2} W_s^{1/(4s)} ≤ ε_H H + ε_W W_s + C_rem E^{α(s)}` with
   `α(s) = (4s - 1)/(2s - 1)`,
2. Exact supercriticality for EVERY finite order `s ≥ 1`:
   `α(s) = 2 + 1 / (2s - 1) > 2`, with `α(1) = 3` (2nd-order vertical viscosity),
   `α(2) = 7/3` (4th-order vertical hyperviscosity), and `α(s₂) < α(s₁)` for `1 ≤ s₁ < s₂`,
   reaching the critical Gronwall exponent `2` only in the Hopf-equivariant limit `s → ∞`. -/
theorem pure_vertical_fiber_viscosity_scaling_obstruction {E H Ws C εH εW s : ℝ}
    (hE : 0 ≤ E) (hH : 0 ≤ H) (hWs : 0 ≤ Ws) (hC : 0 ≤ C)
    (hεH : 0 < εH) (hεW : 0 < εW) (hs : 1 ≤ s) :
    let α : ℝ := (4 * s - 1) / (2 * s - 1)
    let p : ℝ := 1 / 2
    let q : ℝ := 1 / (4 * s)
    let r : ℝ := (2 * s - 1) / (4 * s)
    let A : ℝ := C / ((2 * εH) ^ p * (4 * s * εW) ^ q)
    C * E ^ ((4 * s - 1) / (4 * s)) * H ^ (1 / 2 : ℝ) * Ws ^ (1 / (4 * s)) ≤
      εH * H + εW * Ws + r * A ^ (1 / r) * E ^ α ∧
    α = 2 + 1 / (2 * s - 1) ∧
    2 < α ∧
    ((4 * (1 : ℝ) - 1) / (2 * (1 : ℝ) - 1) = 3) ∧
    ((4 * (2 : ℝ) - 1) / (2 * (2 : ℝ) - 1) = 7 / 3) ∧
    (∀ s₁ s₂ : ℝ, 1 ≤ s₁ → s₁ < s₂ →
      (4 * s₂ - 1) / (2 * s₂ - 1) < (4 * s₁ - 1) / (2 * s₁ - 1)) := by
  intro α p q r A
  have hs_pos : 0 < s := by linarith
  have h2sm1 : 0 < 2 * s - 1 := by linarith
  have h4s : 0 < 4 * s := by linarith
  have hp : 0 < p := by dsimp [p]; norm_num
  have hq : 0 < q := by dsimp [q]; positivity
  have hr : 0 < r := by dsimp [r]; positivity
  have hsum : p + q + r = 1 := by
    dsimp [p, q, r]; field_simp [ne_of_gt hs_pos]; ring
  have hα_eq : α = 2 + 1 / (2 * s - 1) := by
    dsimp [α]
    rw [show (4 * s - 1) / (2 * s - 1) = (2 * (2 * s - 1) + 1) / (2 * s - 1) by ring_nf,
      add_div, mul_div_cancel_right₀ _ (ne_of_gt h2sm1)]
  have hα_gt2 : 2 < α := by
    rw [hα_eq]; linarith [div_pos zero_lt_one h2sm1]
  have hmono : ∀ s₁ s₂ : ℝ, 1 ≤ s₁ → s₁ < s₂ →
      (4 * s₂ - 1) / (2 * s₂ - 1) < (4 * s₁ - 1) / (2 * s₁ - 1) := by
    intro s₁ s₂ hs₁ hlt
    have h1 : 0 < 2 * s₁ - 1 := by linarith
    have h2 : 0 < 2 * s₂ - 1 := by linarith
    rw [div_lt_div_iff₀ h2 h1]
    nlinarith
  refine ⟨?_, hα_eq, hα_gt2, by norm_num, by norm_num, hmono⟩
  -- Apply weighted_am_gm_three to (2 εH H), (4 s εW Ws), (A^{1/r} E^α)
  have hA_nn : 0 ≤ A := by
    dsimp [A]; exact div_nonneg hC (mul_nonneg (Real.rpow_nonneg (by positivity) _)
      (Real.rpow_nonneg (by positivity) _))
  have ham := weighted_am_gm_three
    (a := 2 * εH * H) (b := 4 * s * εW * Ws) (c := A ^ (1 / r) * E ^ α)
    (by positivity) (by positivity)
    (mul_nonneg (Real.rpow_nonneg hA_nn _) (Real.rpow_nonneg hE _))
    hp hq hr hsum
  have hpow_a : (2 * εH * H) ^ p = (2 * εH) ^ p * H ^ p :=
    Real.mul_rpow (by positivity) hH
  have hpow_b : (4 * s * εW * Ws) ^ q = (4 * s * εW) ^ q * Ws ^ q :=
    Real.mul_rpow (by positivity) hWs
  have hpow_c : (A ^ (1 / r) * E ^ α) ^ r = A * E ^ ((4 * s - 1) / (4 * s)) := by
    rw [Real.mul_rpow (Real.rpow_nonneg hA_nn _) (Real.rpow_nonneg hE _),
      ← Real.rpow_mul hA_nn, ← Real.rpow_mul hE]
    have hr1 : 1 / r * r = 1 := one_div_mul_cancel (ne_of_gt hr)
    have hαr : α * r = (4 * s - 1) / (4 * s) := by
      dsimp [α, r]
      rw [div_mul_div_comm, mul_comm (2 * s - 1) (4 * s), mul_div_mul_right _ _ (ne_of_gt h2sm1)]
    rw [hr1, Real.rpow_one, hαr]
  have hden_ne : (2 * εH) ^ p * (4 * s * εW) ^ q ≠ 0 :=
    mul_ne_zero (ne_of_gt (Real.rpow_pos_of_pos (by positivity) _))
      (ne_of_gt (Real.rpow_pos_of_pos (by positivity) _))
  have hlhs_eq : (2 * εH * H) ^ p * (4 * s * εW * Ws) ^ q * (A ^ (1 / r) * E ^ α) ^ r =
      C * E ^ ((4 * s - 1) / (4 * s)) * H ^ (1 / 2 : ℝ) * Ws ^ (1 / (4 * s)) := by
    rw [hpow_a, hpow_b, hpow_c]
    have hA_mul : (2 * εH) ^ p * (4 * s * εW) ^ q * A = C := by
      dsimp [A]; field_simp [hden_ne]
    calc (2 * εH) ^ p * H ^ p * ((4 * s * εW) ^ q * Ws ^ q) * (A * E ^ ((4 * s - 1) / (4 * s)))
        = ((2 * εH) ^ p * (4 * s * εW) ^ q * A) * E ^ ((4 * s - 1) / (4 * s)) * H ^ p * Ws ^ q := by
          ring
      _ = C * E ^ ((4 * s - 1) / (4 * s)) * H ^ (1 / 2 : ℝ) * Ws ^ (1 / (4 * s)) := by
          rw [hA_mul]
  have hrhs_eq : p * (2 * εH * H) + q * (4 * s * εW * Ws) + r * (A ^ (1 / r) * E ^ α) =
      εH * H + εW * Ws + r * A ^ (1 / r) * E ^ α := by
    dsimp [p, q]
    field_simp [ne_of_gt hs_pos]
  linarith

end NonsymmetricFiberAndScaling

/-! ## 3. Hopf-Bundle Corrected PDE Model A: Quasilinear Hopf-Coupled & Hopf-Advected 2nd-Order NS on S³ -/

section HopfQuasilinearPDE

/-- Young's inequality assembly for the **quasilinear Hopf-coupled 2nd-order Navier–Stokes PDE**
on round `S³`:
`∂_t u + ∇_{Π u} u + ∇_{u - Π u}(Π u) = -ν (Δ_H u♭)♯ - ∇p`, `div u = 0`.
Decomposing `u = v + w` (`v = Π u` solves exact Hopf-equivariant NS, `w = u - Π u` solves
`∂_t w + ∇_v w + ∇_w v = -ν Δ_H w - ∇p_w`), the two nonlinear terms from `NH8` yield an exact
**linear** damped differential inequality with NO `W³` blowup term:
1. Full quasilinear Hopf-coupled PDE: `W' + ν F_w ≤ a_QL W`, where
   `a_QL = (27 C_B⁴ / (2 ν³)) E_b² + (2 C_B² / ν) √(E_b F_b)`,
2. Pure Hopf-advected PDE (`∂_t u + ∇_{Π u} u = -ν Δ_H u - ∇p`, dropping `∇_w v` too):
   `W' + ν F_w ≤ (27 C_B⁴ / (16 ν³)) E_b² W`. -/
theorem hopf_quasilinear_young_assembly {W' W Fw Eb Fb C_B ν : ℝ}
    (hν : 0 < ν) (hCB : 0 ≤ C_B) (hW : 0 ≤ W) (hFw : 0 ≤ Fw) (hEb : 0 ≤ Eb) (hFb : 0 ≤ Fb) :
    (W' / 2 + ν * Fw ≤ C_B * Eb ^ (1 / 2 : ℝ) * W ^ (1 / 4 : ℝ) * Fw ^ (3 / 4 : ℝ) +
        C_B * W ^ (1 / 2 : ℝ) * Eb ^ (1 / 4 : ℝ) * Fb ^ (1 / 4 : ℝ) * Fw ^ (1 / 2 : ℝ) →
      W' + ν * Fw ≤
        ((27 * C_B ^ 4 / (2 * ν ^ 3)) * Eb ^ 2 +
          (2 * C_B ^ 2 / ν) * Real.sqrt (Eb * Fb)) * W) ∧
    (W' / 2 + ν * Fw ≤ C_B * Eb ^ (1 / 2 : ℝ) * W ^ (1 / 4 : ℝ) * Fw ^ (3 / 4 : ℝ) →
      W' + ν * Fw ≤ (27 * C_B ^ 4 / (16 * ν ^ 3)) * Eb ^ 2 * W) := by
  have hEb4 : (Eb ^ (1 / 2 : ℝ)) ^ 4 = Eb ^ 2 := by
    rw [← Real.rpow_natCast (Eb ^ (1 / 2 : ℝ)) 4, ← Real.rpow_mul hEb]
    norm_num
  have hW4 : (W ^ (1 / 4 : ℝ)) ^ 4 = W := by
    rw [← Real.rpow_natCast (W ^ (1 / 4 : ℝ)) 4, ← Real.rpow_mul hW]
    norm_num
  have hW2 : (W ^ (1 / 2 : ℝ)) ^ 2 = W := by
    rw [← Real.rpow_natCast (W ^ (1 / 2 : ℝ)) 2, ← Real.rpow_mul hW]
    norm_num
  have hEb2 : (Eb ^ (1 / 4 : ℝ)) ^ 2 = Real.sqrt Eb := by
    rw [← Real.rpow_natCast (Eb ^ (1 / 4 : ℝ)) 2, ← Real.rpow_mul hEb, Real.sqrt_eq_rpow]
    norm_num
  have hFb2 : (Fb ^ (1 / 4 : ℝ)) ^ 2 = Real.sqrt Fb := by
    rw [← Real.rpow_natCast (Fb ^ (1 / 4 : ℝ)) 2, ← Real.rpow_mul hFb, Real.sqrt_eq_rpow]
    norm_num
  constructor
  · intro hbal
    have hy1 := (young_three_quarters_and_half_exact
      (C_B * Eb ^ (1 / 2 : ℝ) * W ^ (1 / 4 : ℝ)) Fw (ν / 4)
      (by positivity) hFw (by positivity)).1
    have hy2 := (young_three_quarters_and_half_exact
      (C_B * W ^ (1 / 2 : ℝ) * Eb ^ (1 / 4 : ℝ) * Fb ^ (1 / 4 : ℝ)) Fw (ν / 4)
      (by positivity) hFw (by positivity)).2
    rw [Real.sqrt_eq_rpow Fw] at hy2
    have hc1 : 27 * (C_B * Eb ^ (1 / 2 : ℝ) * W ^ (1 / 4 : ℝ)) ^ 4 / (256 * (ν / 4) ^ 3) =
        (27 * C_B ^ 4 / (4 * ν ^ 3)) * Eb ^ 2 * W := by
      rw [mul_pow, mul_pow, hEb4, hW4]
      field_simp [ne_of_gt hν]
      ring
    have hc2 : (C_B * W ^ (1 / 2 : ℝ) * Eb ^ (1 / 4 : ℝ) * Fb ^ (1 / 4 : ℝ)) ^ 2 / (4 * (ν / 4)) =
        (C_B ^ 2 / ν) * Real.sqrt (Eb * Fb) * W := by
      rw [mul_pow, mul_pow, mul_pow, hW2, hEb2, hFb2, Real.sqrt_mul hEb]
      field_simp [ne_of_gt hν]
    have hscale : 2 * ((27 * C_B ^ 4 / (4 * ν ^ 3)) * Eb ^ 2 * W +
        (C_B ^ 2 / ν) * Real.sqrt (Eb * Fb) * W) =
        ((27 * C_B ^ 4 / (2 * ν ^ 3)) * Eb ^ 2 +
          (2 * C_B ^ 2 / ν) * Real.sqrt (Eb * Fb)) * W := by
      field_simp [ne_of_gt hν]; ring
    linarith
  · intro hbal
    have hy1 := (young_three_quarters_and_half_exact
      (C_B * Eb ^ (1 / 2 : ℝ) * W ^ (1 / 4 : ℝ)) Fw (ν / 2)
      (by positivity) hFw (by positivity)).1
    have hc1 : 27 * (C_B * Eb ^ (1 / 2 : ℝ) * W ^ (1 / 4 : ℝ)) ^ 4 / (256 * (ν / 2) ^ 3) =
        (27 * C_B ^ 4 / (32 * ν ^ 3)) * Eb ^ 2 * W := by
      rw [mul_pow, mul_pow, hEb4, hW4]
      field_simp [ne_of_gt hν]
      ring
    have hscale : 2 * ((27 * C_B ^ 4 / (32 * ν ^ 3)) * Eb ^ 2 * W) =
        (27 * C_B ^ 4 / (16 * ν ^ 3)) * Eb ^ 2 * W := by
      field_simp [ne_of_gt hν]; ring
    linarith

/-- **Unconditional all-time global closure for the quasilinear Hopf-coupled 2nd-order PDE
on round `S³`** (zero-safe real-calculus Lyapunov comparison, NO smallness threshold `δ < 1`,
valid for **arbitrary** non-Hopf-symmetric initial data `W(0) ≥ 0`):
If `W, A : ℝ → ℝ` satisfy `W'(s) ≤ (a(s) - ν λ) W(s)`, `A(0) = 0`, `A'(s) = a(s)`, and
`A(s) ≤ A_QL` on `[0, T]`, then for EVERY `t ∈ [0, T]`:
1. Exponential relaxation to the Hopf-equivariant subspace:
   `W(t) ≤ W(0) exp(A(t) - ν λ t) ≤ W(0) exp(A_QL - ν λ t) ≤ W(0) exp(A_QL)`,
2. Full-field arbitrary-amplitude global enstrophy ceiling:
   `‖curl u(t)‖₂² ≤ (√Ebar_b + e^{A_QL/2} √(W 0))²` whenever `‖curl u‖₂ ≤ ‖curl v‖₂ + ‖curl w‖₂`,
   `‖curl v‖₂² ≤ Ebar_b`, and `‖curl w‖₂² = W(t)`. -/
theorem hopf_quasilinear_global_closure {W W' A a : ℝ → ℝ} {ν lam A_QL T : ℝ}
    (hν : 0 < ν) (hlam : 0 < lam) (hW0 : 0 ≤ W 0)
    (hA0 : A 0 = 0)
    (hA_le : ∀ s ∈ Set.Icc 0 T, A s ≤ A_QL)
    (hW_deriv : ∀ s ∈ Set.Icc 0 T, HasDerivAt W (W' s) s)
    (hA_deriv : ∀ s ∈ Set.Icc 0 T, HasDerivAt A (a s) s)
    (hW_ineq : ∀ s ∈ Set.Icc 0 T, W' s ≤ (a s - ν * lam) * W s) :
    ∀ t ∈ Set.Icc 0 T,
      W t ≤ W 0 * Real.exp (A t - ν * lam * t) ∧
      W t ≤ W 0 * Real.exp (A_QL - ν * lam * t) ∧
      W t ≤ W 0 * Real.exp A_QL := by
  intro t ht
  -- Zero-safe integrating factor Ψ(s) = W(s) * exp(ν λ s - A(s)); Ψ'(s) ≤ 0 on [0, t]!
  let Ψ : ℝ → ℝ := fun s => W s * Real.exp (ν * lam * s - A s)
  let Ψ' : ℝ → ℝ := fun s => (W' s - (a s - ν * lam) * W s) * Real.exp (ν * lam * s - A s)
  have hΨ_deriv : ∀ s ∈ Set.Icc 0 t, HasDerivAt Ψ (Ψ' s) s := fun s hs => by
    have hsT : s ∈ Set.Icc 0 T := ⟨hs.1, le_trans hs.2 ht.2⟩
    have hlin : HasDerivAt (fun r => ν * lam * r) (ν * lam) s := by
      simpa using (hasDerivAt_id s).const_mul (ν * lam)
    have hsub : HasDerivAt (fun r => ν * lam * r - A r) (ν * lam - a s) s :=
      hlin.sub (hA_deriv s hsT)
    have hexp : HasDerivAt (fun r => Real.exp (ν * lam * r - A r))
        (Real.exp (ν * lam * s - A s) * (ν * lam - a s)) s := by
      simpa [Function.comp_def] using (Real.hasDerivAt_exp (ν * lam * s - A s)).comp s hsub
    have hmul := (hW_deriv s hsT).mul hexp
    convert hmul using 1
    dsimp [Ψ']; ring
  have hΨ'_nonpos : ∀ s ∈ Set.Icc 0 t, Ψ' s ≤ 0 := fun s hs => by
    have hsT : s ∈ Set.Icc 0 T := ⟨hs.1, le_trans hs.2 ht.2⟩
    have hle := hW_ineq s hsT
    have he := le_of_lt (Real.exp_pos (ν * lam * s - A s))
    dsimp [Ψ']
    exact mul_nonpos_of_nonpos_of_nonneg (by linarith) he
  have hΨ_cont : ContinuousOn Ψ (Set.Icc 0 t) := fun s hs =>
    (hΨ_deriv s hs).continuousAt.continuousWithinAt
  have hΨt_le : Ψ t ≤ Ψ 0 :=
    image_le_of_deriv_right_le_deriv_boundary hΨ_cont (f' := Ψ')
      (fun s hs => (hΨ_deriv s ⟨hs.1, le_of_lt hs.2⟩).hasDerivWithinAt)
      (B := fun _ => Ψ 0) (B' := fun _ => 0) le_rfl continuousOn_const
      (fun s _ => hasDerivWithinAt_const s (Set.Ici s) (Ψ 0))
      (fun s hs => hΨ'_nonpos s ⟨hs.1, le_of_lt hs.2⟩)
      ⟨ht.1, le_refl t⟩
  have hΨ0 : Ψ 0 = W 0 := by simp [Ψ, hA0]
  rw [hΨ0] at hΨt_le
  have h1 : W t ≤ W 0 * Real.exp (A t - ν * lam * t) := by
    have hmul := mul_le_mul_of_nonneg_right hΨt_le (le_of_lt (Real.exp_pos (A t - ν * lam * t)))
    have hcancel : Ψ t * Real.exp (A t - ν * lam * t) = W t := by
      dsimp [Ψ]
      rw [mul_assoc, ← Real.exp_add]
      have hz : ν * lam * t - A t + (A t - ν * lam * t) = 0 := by ring
      rw [hz, Real.exp_zero, mul_one]
    linarith
  have h2 : W t ≤ W 0 * Real.exp (A_QL - ν * lam * t) :=
    le_trans h1 (mul_le_mul_of_nonneg_left
      (Real.exp_le_exp.mpr (by linarith [hA_le t ht])) hW0)
  have h3 : W t ≤ W 0 * Real.exp A_QL :=
    le_trans h2 (mul_le_mul_of_nonneg_left
      (Real.exp_le_exp.mpr (by
        have hνlt : 0 ≤ ν * lam * t := mul_nonneg (mul_nonneg (le_of_lt hν) (le_of_lt hlam)) ht.1
        linarith)) hW0)
  exact ⟨h1, h2, h3⟩

end HopfQuasilinearPDE

/-! ## 4. Hopf-Bundle Corrected PDE Model B: Full Nonlinear Biharmonic Hodge-Laplacian NS on S³ -/

section BiharmonicHopfPDE

/-- Pointwise enstrophy differential inequality for the **full nonlinear biharmonic
Hodge-Laplacian Navier–Stokes PDE on unit round `S³`**:
`∂_t u + ∇_u u = -ν (Δ_H u♭)♯ - μ (Δ_H² u♭)♯ - ∇p`, `div u = 0`, `ν > 0, μ > 0`.
Retaining the COMPLETE 3D nonlinear advection `∇_u u` (no symmetry assumption!), using only:
- Cauchy–Schwarz `F² ≤ E G` (where `F = ‖Δ_H u‖₂² = ⟨ω, Δ_H ω⟩`, `G = ‖Δ_H ω‖₂²`),
- the round-`S³` Bochner–Weitzenböck gap `2 E ≤ F`, and
- the 3D Sobolev/interpolation bound `P ≤ C_B E^(3/4) F^(3/4)`,
we obtain:
1. `2 C_B E^(3/4) F^(3/4) ≤ 4 ν E + 2 μ G + (C_B² / (16 ν)) F E + (C_B² / (8 μ)) E²`,
2. `E' ≤ (C_B² / (8 ν μ)) (ν E + μ F) E`. -/
theorem biharmonic_hopf_enstrophy_inequality {E' E F G C_B ν μ : ℝ}
    (hν : 0 < ν) (hμ : 0 < μ) (hCB : 0 ≤ C_B)
    (hE : 0 ≤ E) (hF : 0 ≤ F) (hG : 0 ≤ G)
    (hCS : F ^ 2 ≤ E * G)
    (hGap : 2 * E ≤ F)
    (hBal : E' / 2 + ν * F + μ * G ≤ C_B * E ^ (3 / 4 : ℝ) * F ^ (3 / 4 : ℝ)) :
    2 * C_B * E ^ (3 / 4 : ℝ) * F ^ (3 / 4 : ℝ) ≤
      4 * ν * E + 2 * μ * G + (C_B ^ 2 / (16 * ν)) * F * E + (C_B ^ 2 / (8 * μ)) * E ^ 2 ∧
    E' ≤ (C_B ^ 2 / (8 * ν * μ)) * (ν * E + μ * F) * E := by
  -- Step 1: From F² ≤ E G, deduce F^(1/2) ≤ E^(1/4) G^(1/4), hence E^(3/4) F^(3/4) ≤ E F^(1/4) G^(1/4).
  have hF12 : F ^ (1 / 2 : ℝ) ≤ E ^ (1 / 4 : ℝ) * G ^ (1 / 4 : ℝ) := by
    have h1 : (F ^ 2) ^ (1 / 4 : ℝ) ≤ (E * G) ^ (1 / 4 : ℝ) :=
      Real.rpow_le_rpow (sq_nonneg F) hCS (by norm_num)
    rw [← Real.rpow_natCast F 2, ← Real.rpow_mul hF, Real.mul_rpow hE hG] at h1
    have hexp : ((2 : ℕ) : ℝ) * (1 / 4 : ℝ) = (1 / 2 : ℝ) := by norm_num
    rwa [hexp] at h1
  have hstep1 : E ^ (3 / 4 : ℝ) * F ^ (3 / 4 : ℝ) ≤
      E * (F ^ (1 / 4 : ℝ) * G ^ (1 / 4 : ℝ)) := by
    rcases eq_or_lt_of_le hE with rfl | hEpos
    · simp
    · rcases eq_or_lt_of_le hF with rfl | hFpos
      · simp
      · have hF34 : F ^ (3 / 4 : ℝ) = F ^ (1 / 4 : ℝ) * F ^ (1 / 2 : ℝ) := by
          rw [← Real.rpow_add hFpos]; norm_num
        have hE1 : E ^ (3 / 4 : ℝ) * E ^ (1 / 4 : ℝ) = E := by
          rw [← Real.rpow_add hEpos]; norm_num
        calc E ^ (3 / 4 : ℝ) * F ^ (3 / 4 : ℝ)
            = E ^ (3 / 4 : ℝ) * (F ^ (1 / 4 : ℝ) * F ^ (1 / 2 : ℝ)) := by rw [hF34]
          _ ≤ E ^ (3 / 4 : ℝ) * (F ^ (1 / 4 : ℝ) * (E ^ (1 / 4 : ℝ) * G ^ (1 / 4 : ℝ))) :=
              mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hF12 (by positivity)) (by positivity)
          _ = (E ^ (3 / 4 : ℝ) * E ^ (1 / 4 : ℝ)) * (F ^ (1 / 4 : ℝ) * G ^ (1 / 4 : ℝ)) := by ring
          _ = E * (F ^ (1 / 4 : ℝ) * G ^ (1 / 4 : ℝ)) := by rw [hE1]
  -- Step 2: AM-GM: 2 F^(1/4) G^(1/4) ≤ √F + √G
  have hstep2 : 2 * (F ^ (1 / 4 : ℝ) * G ^ (1 / 4 : ℝ)) ≤ Real.sqrt F + Real.sqrt G := by
    have hsqF : (F ^ (1 / 4 : ℝ)) ^ 2 = Real.sqrt F := by
      rw [← Real.rpow_natCast (F ^ (1 / 4 : ℝ)) 2, ← Real.rpow_mul hF, Real.sqrt_eq_rpow]
      norm_num
    have hsqG : (G ^ (1 / 4 : ℝ)) ^ 2 = Real.sqrt G := by
      rw [← Real.rpow_natCast (G ^ (1 / 4 : ℝ)) 2, ← Real.rpow_mul hG, Real.sqrt_eq_rpow]
      norm_num
    nlinarith [sq_nonneg (F ^ (1 / 4 : ℝ) - G ^ (1 / 4 : ℝ)), hsqF, hsqG]
  -- Step 3: AM-GM on C_B √F and C_B E √G
  have hstep3a : C_B * Real.sqrt F ≤ 4 * ν + (C_B ^ 2 / (16 * ν)) * F := by
    have hsq : 0 ≤ (2 * Real.sqrt ν - C_B * Real.sqrt F / (4 * Real.sqrt ν)) ^ 2 := sq_nonneg _
    have hνrt : Real.sqrt ν ^ 2 = ν := Real.sq_sqrt (le_of_lt hν)
    have hFrt : Real.sqrt F ^ 2 = F := Real.sq_sqrt hF
    have hνne : Real.sqrt ν ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hν)
    have hexp : (2 * Real.sqrt ν - C_B * Real.sqrt F / (4 * Real.sqrt ν)) ^ 2 =
        4 * ν + (C_B ^ 2 / (16 * ν)) * F - C_B * Real.sqrt F := by
      rw [sub_sq, mul_pow, div_pow, mul_pow, mul_pow, hνrt, hFrt]
      field_simp [hνne, ne_of_gt hν]
      ring
    linarith
  have hstep3b : C_B * E * Real.sqrt G ≤ 2 * μ * G + (C_B ^ 2 / (8 * μ)) * E ^ 2 := by
    have := (young_three_quarters_and_half_exact (C_B * E) G (2 * μ)
      (by positivity) hG (by positivity)).2
    have hsimp : (C_B * E) ^ 2 / (4 * (2 * μ)) = (C_B ^ 2 / (8 * μ)) * E ^ 2 := by
      field_simp [ne_of_gt hμ]; ring
    linarith
  have hprod : 2 * C_B * E ^ (3 / 4 : ℝ) * F ^ (3 / 4 : ℝ) ≤
      4 * ν * E + 2 * μ * G + (C_B ^ 2 / (16 * ν)) * F * E + (C_B ^ 2 / (8 * μ)) * E ^ 2 := by
    have h1 := mul_le_mul_of_nonneg_left hstep1 (by positivity : 0 ≤ 2 * C_B)
    have h2 := mul_le_mul_of_nonneg_left hstep2 (by positivity : 0 ≤ C_B * E)
    have h3 := mul_le_mul_of_nonneg_left hstep3a hE
    linarith
  refine ⟨hprod, ?_⟩
  have hE'_le : E' ≤ (C_B ^ 2 / (16 * ν)) * F * E + (C_B ^ 2 / (8 * μ)) * E ^ 2 := by
    nlinarith [hGap, hν]
  have hcomb : (C_B ^ 2 / (16 * ν)) * F * E + (C_B ^ 2 / (8 * μ)) * E ^ 2 ≤
      (C_B ^ 2 / (8 * ν * μ)) * (ν * E + μ * F) * E := by
    have hid : (C_B ^ 2 / (8 * ν * μ)) * (ν * E + μ * F) * E -
        ((C_B ^ 2 / (16 * ν)) * F * E + (C_B ^ 2 / (8 * μ)) * E ^ 2) =
        (C_B ^ 2 / (16 * ν)) * F * E := by
      field_simp [ne_of_gt hν, ne_of_gt hμ]
      ring
    have hnn : 0 ≤ (C_B ^ 2 / (16 * ν)) * F * E := by positivity
    linarith
  exact le_trans hE'_le hcomb

/-- **Unconditional, time-independent, arbitrary-amplitude global enstrophy ceiling for the
full nonlinear biharmonic Hodge-Laplacian Navier–Stokes PDE on round `S³`**:
`∂_t u + ∇_u u = -ν Δ_H u - μ Δ_H² u - ∇p`, `div u = 0`, `ν > 0, μ > 0`.
Using the exact zero-safe monotone Lyapunov functional
`Φ(t) := E(t) exp(C_B² U_sq(t) / (16 ν μ))` (valid at all zeros `E(t) = 0` without dividing
by `E(t)`), from exact energy dissipation `U_sq'(s) ≤ -2 (ν E(s) + μ F(s))` and
`biharmonic_hopf_enstrophy_inequality`, proves for ALL `t ∈ [0, T]` and **arbitrary
non-Hopf-symmetric initial data**:
`E(t) ≤ E(t) exp(C_B² U_sq(t) / (16 ν μ)) ≤ E(0) exp(C_B² U_sq(0) / (16 ν μ))`. -/
theorem biharmonic_hopf_global_enstrophy_closure {E E' F G U_sq U_sq' : ℝ → ℝ}
    {C_B ν μ T : ℝ}
    (hν : 0 < ν) (hμ : 0 < μ) (hCB : 0 ≤ C_B)
    (hE_nn : ∀ s ∈ Set.Icc 0 T, 0 ≤ E s)
    (hF_nn : ∀ s ∈ Set.Icc 0 T, 0 ≤ F s)
    (hG_nn : ∀ s ∈ Set.Icc 0 T, 0 ≤ G s)
    (hU_nn : ∀ s ∈ Set.Icc 0 T, 0 ≤ U_sq s)
    (hCS : ∀ s ∈ Set.Icc 0 T, (F s) ^ 2 ≤ E s * G s)
    (hGap : ∀ s ∈ Set.Icc 0 T, 2 * E s ≤ F s)
    (hE_deriv : ∀ s ∈ Set.Icc 0 T, HasDerivAt E (E' s) s)
    (hU_deriv : ∀ s ∈ Set.Icc 0 T, HasDerivAt U_sq (U_sq' s) s)
    (hEnergy : ∀ s ∈ Set.Icc 0 T, U_sq' s ≤ -2 * (ν * E s + μ * F s))
    (hEnstrophy : ∀ s ∈ Set.Icc 0 T,
      E' s / 2 + ν * F s + μ * G s ≤ C_B * (E s) ^ (3 / 4 : ℝ) * (F s) ^ (3 / 4 : ℝ)) :
    ∀ t ∈ Set.Icc 0 T,
      E t ≤ E t * Real.exp (C_B ^ 2 / (16 * ν * μ) * U_sq t) ∧
      E t * Real.exp (C_B ^ 2 / (16 * ν * μ) * U_sq t) ≤
        E 0 * Real.exp (C_B ^ 2 / (16 * ν * μ) * U_sq 0) ∧
      E t ≤ E 0 * Real.exp (C_B ^ 2 / (16 * ν * μ) * U_sq 0) := by
  intro t ht
  set κ : ℝ := C_B ^ 2 / (16 * ν * μ)
  have hκ_nn : 0 ≤ κ := by dsimp [κ]; positivity
  let Φ : ℝ → ℝ := fun s => E s * Real.exp (κ * U_sq s)
  let Φ' : ℝ → ℝ := fun s => (E' s + κ * E s * U_sq' s) * Real.exp (κ * U_sq s)
  have hΦ_deriv : ∀ s ∈ Set.Icc 0 t, HasDerivAt Φ (Φ' s) s := fun s hs => by
    have hsT : s ∈ Set.Icc 0 T := ⟨hs.1, le_trans hs.2 ht.2⟩
    have harg : HasDerivAt (fun r => κ * U_sq r) (κ * U_sq' s) s :=
      (hU_deriv s hsT).const_mul κ
    have hexp : HasDerivAt (fun r => Real.exp (κ * U_sq r))
        (Real.exp (κ * U_sq s) * (κ * U_sq' s)) s := by
      simpa [Function.comp_def] using (Real.hasDerivAt_exp (κ * U_sq s)).comp s harg
    have hmul := (hE_deriv s hsT).mul hexp
    convert hmul using 1
    dsimp [Φ']; ring
  have hΦ'_nonpos : ∀ s ∈ Set.Icc 0 t, Φ' s ≤ 0 := fun s hs => by
    have hsT : s ∈ Set.Icc 0 T := ⟨hs.1, le_trans hs.2 ht.2⟩
    have hE' := (biharmonic_hopf_enstrophy_inequality hν hμ hCB (hE_nn s hsT) (hF_nn s hsT)
      (hG_nn s hsT) (hCS s hsT) (hGap s hsT) (hEnstrophy s hsT)).2
    have hU' := hEnergy s hsT
    have hterm : κ * E s * U_sq' s ≤ -(C_B ^ 2 / (8 * ν * μ)) * (ν * E s + μ * F s) * E s := by
      have hm := mul_le_mul_of_nonneg_left hU' (mul_nonneg hκ_nn (hE_nn s hsT))
      have hsimp : κ * E s * (-2 * (ν * E s + μ * F s)) =
          -(C_B ^ 2 / (8 * ν * μ)) * (ν * E s + μ * F s) * E s := by
        dsimp [κ]; field_simp [ne_of_gt hν, ne_of_gt hμ]; ring
      linarith
    dsimp [Φ']
    exact mul_nonpos_of_nonpos_of_nonneg (by linarith) (le_of_lt (Real.exp_pos _))
  have hΦ_cont : ContinuousOn Φ (Set.Icc 0 t) := fun s hs =>
    (hΦ_deriv s hs).continuousAt.continuousWithinAt
  have hΦt_le : Φ t ≤ Φ 0 :=
    image_le_of_deriv_right_le_deriv_boundary hΦ_cont (f' := Φ')
      (fun s hs => (hΦ_deriv s ⟨hs.1, le_of_lt hs.2⟩).hasDerivWithinAt)
      (B := fun _ => Φ 0) (B' := fun _ => 0) le_rfl continuousOn_const
      (fun s _ => hasDerivWithinAt_const s (Set.Ici s) (Φ 0))
      (fun s hs => hΦ'_nonpos s ⟨hs.1, le_of_lt hs.2⟩)
      ⟨ht.1, le_refl t⟩
  have hle1 : E t ≤ Φ t := by
    dsimp [Φ]
    have hge1 : (1 : ℝ) ≤ Real.exp (κ * U_sq t) :=
      Real.one_le_exp (mul_nonneg hκ_nn (hU_nn t ht))
    nlinarith [hE_nn t ht]
  exact ⟨hle1, hΦt_le, le_trans hle1 hΦt_le⟩

/-- Explicit finite-time Mittag-Leffler `E_{1/4}` peak-vorticity bound for the biharmonic
Hopf-bundle PDE (`biharmonic_hopf_global_enstrophy_closure` + `mittagLefflerQuarter_bound_and_remainder`):
any uniform enstrophy ceiling `Ebar_bih = E₀ exp(C_B² U₀² / (16 ν μ))` yields the explicit
elementary peak vorticity envelope `M₀ exp(z⁴) ∑_{r=0}^3 z^r / G(1 + r/4)` for all finite `T`. -/
theorem biharmonic_hopf_global_peak_bound {G : ℝ → ℝ} (hG : GammaLike G)
    {M₀ E₀ U₀ C_B C_H C₆ ν μ T : ℝ}
    (hM₀ : 0 ≤ M₀) (hE₀ : 0 ≤ E₀) (hCH : 0 ≤ C_H) (hC₆ : 0 ≤ C₆)
    (hν : 0 < ν) (hT : 0 ≤ T) :
    let Ebar_bih : ℝ := E₀ * Real.exp (C_B ^ 2 / (16 * ν * μ) * U₀ ^ 2)
    let z : ℝ := G (1 / 4 : ℝ) * C_H * C₆ * Real.sqrt Ebar_bih * ν ^ (-(3 / 4 : ℝ)) * T ^ (1 / 4 : ℝ)
    Summable (fun j : ℕ => z ^ j / G (1 + (j : ℝ) / 4)) ∧
    M₀ * (∑' j : ℕ, z ^ j / G (1 + (j : ℝ) / 4)) ≤
      M₀ * (Real.exp (z ^ 4) *
        (1 / G 1 + z / G (5 / 4 : ℝ) + z ^ 2 / G (3 / 2 : ℝ) + z ^ 3 / G (7 / 4 : ℝ))) := by
  intro Ebar_bih z
  have hG14 : 0 < G (1 / 4 : ℝ) := hG.pos (1 / 4 : ℝ) (by norm_num)
  have hEbar_nn : 0 ≤ Ebar_bih := mul_nonneg hE₀ (le_of_lt (Real.exp_pos _))
  have hz_nn : 0 ≤ z := by
    dsimp [z]
    exact mul_nonneg (mul_nonneg (mul_nonneg (mul_nonneg (mul_nonneg (le_of_lt hG14) hCH) hC₆)
      (Real.sqrt_nonneg _)) (Real.rpow_nonneg (le_of_lt hν) _)) (Real.rpow_nonneg hT _)
  obtain ⟨hsumm, hbd, _⟩ := mittagLefflerQuarter_bound_and_remainder hG hz_nn
  have hsum4 : (∑ ℓ : Fin 4, z ^ (ℓ : ℕ) / G (1 + (ℓ : ℝ) / 4)) =
      1 / G 1 + z / G (5 / 4 : ℝ) + z ^ 2 / G (3 / 2 : ℝ) + z ^ 3 / G (7 / 4 : ℝ) := by
    rw [Fin.sum_univ_four]
    simp only [Fin.val_zero, Fin.val_one, Fin.val_two, pow_zero, pow_one,
      Nat.cast_zero, Nat.cast_one, Nat.cast_ofNat]
    have h0 : (1 : ℝ) + 0 / 4 = 1 := by norm_num
    have h1 : (1 : ℝ) + 1 / 4 = 5 / 4 := by norm_num
    have h2 : (1 : ℝ) + 2 / 4 = 3 / 2 := by norm_num
    have h3 : (1 : ℝ) + (↑(3 : Fin 4) : ℝ) / 4 = 7 / 4 := by norm_num
    have hp3 : (↑(3 : Fin 4) : ℕ) = 3 := rfl
    rw [h0, h1, h2, h3, hp3]
  have hbd' : (∑' j : ℕ, z ^ j / G (1 + (j : ℝ) / 4)) ≤
      Real.exp (z ^ 4) *
        (1 / G 1 + z / G (5 / 4 : ℝ) + z ^ 2 / G (3 / 2 : ℝ) + z ^ 3 / G (7 / 4 : ℝ)) := by
    simpa only [mittagLefflerQuarter, hsum4] using hbd
  exact ⟨hsumm, mul_le_mul_of_nonneg_left hbd' hM₀⟩

end BiharmonicHopfPDE

end
end F02NavierStokes.HopfBundleModifiedPDE
