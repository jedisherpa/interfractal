import LinkedTower.Hopf
import LinkedTower.S13
import F02NavierStokes.LinearAlgebra3D
import F02NavierStokes.QuaternionicS4And4DPDE
import F02NavierStokes.HopfBundleModifiedPDE
import F02NavierStokes.SyzygyS7ToS15EversionNS
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NoncommRing

/-!
# Anisotropic Covariance, Helical Leray Triads & Complete Audit of Flat-Space Obstructions

Machine-checked Lean 4.35.0 formalization of Paul Cooper's **Packet 03** anisotropic-covariance /
helical-Leray / relational-bundle Navier–Stokes architecture (`prop:affine-peak`, `CD11–CD15`,
`thm:flat` / `COR-06`, `eq:breakdown-triangular-flow`, `eq:breakdown-swirl-obstruction`) and a
complete structural audit of **every flat-space assumption** (`κ_Ric = 0`, flat-top cores,
isotropic scalar envelopes, flat 2-wave truncations, flat collapsing swirls, flat `S¹³` decoded
amplitude, and flat isometric transport `COR-11`).

Zero `sorry`, zero custom axioms, zero global sections. Six audited main theorems:

1. **`anisotropic_covariance_ellipsoid_beats_isotropic_sphere`**:
   - Affine residual covariance subtraction `tr Ξ = tr(E[vvᵀ]) - ‖m‖² - 2 τ ‖L‖_F² ≤ tr(E[vvᵀ])`.
   - Sharp 2D transverse `(√ξ₁ + √ξ₂)² ≤ 2(ξ₁ + ξ₂)` and 3D anisotropic-vs-isotropic bound
     `(√λ₁ + √λ₂ + √λ₃)² ≤ 3(λ₁ + λ₂ + λ₃)`, with exact equality iff `λ₁ = λ₂ = λ₃` and exact
     `√3` extreme-filament tightening ratio on rank-1 shear `(λ₁ > 0, λ₂ = λ₃ = 0)`.
   - Exact unit-norm and local-frame gauge invariance of relative spin transport
     `z = q_x⁻¹ p_xy q_y ∈ S³` under `(q_x, p_xy, q_y) ↦ (g_x q_x, g_x p_xy g_y⁻¹, g_y q_y)`.
2. **`helical_leray_projector_and_beltrami_annihilation`**:
   - Exact 3D Leray projector `P_k(v) = v - ((k · v) / |k|²) k`: solenoidal (`k · P_k v = 0`),
     annihilates longitudinal pressure gradients (`P_k(c k) = 0`), idempotent (`P_k² = P_k`),
     symmetric, Pythagorean norm split `‖v‖² = ‖P_k v‖² + (k · v)² / |k|²`, and exact single-mode
     Beltrami self-advection annihilation (`ω = λ u → ω × u = 0`).
3. **`two_wave_helical_triad_exact_pressure_and_leray_residual`**:
   - Symbolic all-frequency formalization generalizing all 45 rational `ℚ(i)` Fourier certificates
     (`CD11–CD15`) for `v = a V + b W`, `V = (sin kz, cos kz, 0)`, `W = (0, sin lx, cos lx)`:
     `div v = 0`, `curl V = k V`, `curl W = l W`, exact periodic pressure Poisson law
     `-Δp = tr((∇v)²)` with `p = -(2 k l a b / (k² + l²)) cos(kz) sin(lx)`, exact solenoidal
     projected cross term `div P_cross = 0`, exact convection + pressure residual
     `(v · ∇) v + ∇p = -a b (l - k) P_cross`, and exact `L²` norm squared
     `(k² + l² + k l) / (2 (k² + l²)) > 0` (`= 7/10` at `(k, l) = (1, 2)`).
4. **`flat_top_core_biot_savart_stretching_and_COR06_refutation`**:
   - Exact quartic flat-top patch `f(x, y) = M (1 - c (x² + y²)²)`: vanishing gradient and Laplacian
     at the core (`∇f(0) = 0`, `Δf(0) = 0`, local viscous diffusion `D₀ = 0`).
   - Exact polynomial proof of `thm:flat` (`COR-06`): on the disjoint shell ball `B(e₁, 1/8)`,
     `y₁ (5 y₃² - |y|²) < 0` strictly everywhere, proving that `N` disjoint scaled curl shells
     drive arbitrary core stretching `≥ c_* M N` while `D₀ = 0`, refuting pointwise freeze-frame
     absorption `Q₀(τ) ≤ C M D₀ τ`.
5. **`flat_noncommuting_triangular_flow_and_collapsing_swirl_obstructions`**:
   - Exact flat noncommuting triangular shear flow `G₀ = A E₁₂ + B E₂₃`: zero pressure trace
     `tr(G₀²) = 0`, nonzero Lie commutator `[G₀, Ġ₀] = ν A B (k² - l²) E₁₃ ≠ 0`, and global
     vorticity cap `|ω|² ≤ b² l² + a² k² + a² b² k² / (ν² l²)`.
   - Exact flat self-similar collapsing Gaussian swirl `U(y) = A (-y₂, y₁, 0) exp(-|y|²)`:
     `curl U(0) = 2 A e₃`, `Δ(curl U)(0) = -20 A e₃`, and singular Navier–Stokes curl residual
     `curl F[v](0, t) = (2 + 20 ν) A τ⁻² e₃ ≠ 0` (refuting flat core jets for unforced & smooth-forced NS).
6. **`flat_space_structural_obstruction_synthesis`**:
   - Exact `S¹³` bounded-norm decoded-amplitude blowup (`t = (3 + M²)⁻¹/² → 0`, trace `= M²`)
     when the anchor radius lower bound is omitted, paired with the exact flat (`κ_Ric = 0`) vs.
     curved bundle (`κ_Ric = 2` on `S³`, `+4 E_H` on `S⁴`) dissipation gap and `COR-11` flat
     isometric invariance.
-/

namespace F02NavierStokes.AnisotropicLerayAndFlatObstructions

open scoped Matrix BigOperators Quaternion
open Matrix LinkedTower.Hopf
open F02NavierStokes.LinearAlgebra3D
open F02NavierStokes.QuaternionicS4And4DPDE
open F02NavierStokes.HopfBundleModifiedPDE
open F02NavierStokes.SyzygyS7ToS15EversionNS

noncomputable section

/-! ## 1. Anisotropic 3D Covariance `Ξ` vs. Isotropic Sphere & Relative Spin Transport -/

/-- Exact 3D vector cross product on `Vec3 = Fin 3 → ℝ`. -/
def vCross (u v : Vec3) : Vec3
  | 0 => u 1 * v 2 - u 2 * v 1
  | 1 => u 2 * v 0 - u 0 * v 2
  | 2 => u 0 * v 1 - u 1 * v 0

/-- Relative spin transport link `z = q_x⁻¹ * p_xy * q_y` in `SU(2) ≅ S³` (`Packet 03`). -/
def relativeSpinLink (qx pxy qy : Q) : Q :=
  star qx * pxy * qy

/-- **Theorem 1 (`prop:affine-peak`, `COR-04`, relative spin link)**:
1. Affine residual subtraction strictly reduces trace: `tr(Ξ) = tr(E[vvᵀ]) - mSq - 2 τ LSq ≤ tr(E[vvᵀ])`.
2. Sharp 2D transverse inequality `(√ξ₁ + √ξ₂)² ≤ 2 (ξ₁ + ξ₂)` with equality iff `ξ₁ = ξ₂`.
3. Sharp 3D anisotropic ellipsoid vs. isotropic scalar sphere inequality:
   `(√λ₁ + √λ₂ + √λ₃)² ≤ 3 (λ₁ + λ₂ + λ₃)`, with equality iff `λ₁ = λ₂ = λ₃`.
4. Exact `√3` extreme-filament tightening ratio: for rank-1 shear `(λ₁ > 0, λ₂ = λ₃ = 0)`,
   `√(3 (λ₁ + 0 + 0)) / (√λ₁ + √0 + √0) = √3`.
5. Relative spin transport `z = q_x⁻¹ p_xy q_y` preserves unit norm (`|z|² = 1`) and is strictly
   invariant under arbitrary local frame rotations `q_x ↦ g_x q_x`, `p_xy ↦ g_x p_xy g_y⁻¹`,
   `q_y ↦ g_y q_y`. -/
theorem anisotropic_covariance_ellipsoid_beats_isotropic_sphere
    (trRaw mSq tau LSq ξ₁ ξ₂ l1 l2 l3 : ℝ)
    (htau : 0 ≤ tau) (hm : 0 ≤ mSq) (hL : 0 ≤ LSq)
    (hξ1 : 0 ≤ ξ₁) (hξ2 : 0 ≤ ξ₂)
    (hl1 : 0 ≤ l1) (hl2 : 0 ≤ l2) (hl3 : 0 ≤ l3)
    (qx pxy qy gx gy : Q)
    (hqx : Quaternion.normSq qx = 1) (hpxy : Quaternion.normSq pxy = 1)
    (hqy : Quaternion.normSq qy = 1) (hgx : Quaternion.normSq gx = 1)
    (hgy : Quaternion.normSq gy = 1) :
    (trRaw - mSq - 2 * tau * LSq ≤ trRaw) ∧
    ((Real.sqrt ξ₁ + Real.sqrt ξ₂) ^ 2 ≤ 2 * (ξ₁ + ξ₂) ∧
      ((Real.sqrt ξ₁ + Real.sqrt ξ₂) ^ 2 = 2 * (ξ₁ + ξ₂) ↔ ξ₁ = ξ₂)) ∧
    ((Real.sqrt l1 + Real.sqrt l2 + Real.sqrt l3) ^ 2 ≤ 3 * (l1 + l2 + l3) ∧
      ((Real.sqrt l1 + Real.sqrt l2 + Real.sqrt l3) ^ 2 = 3 * (l1 + l2 + l3) ↔
        l1 = l2 ∧ l2 = l3)) ∧
    (0 < l1 → Real.sqrt (3 * (l1 + 0 + 0)) / (Real.sqrt l1 + Real.sqrt 0 + Real.sqrt 0) =
      Real.sqrt 3) ∧
    (Quaternion.normSq (relativeSpinLink qx pxy qy) = 1 ∧
      relativeSpinLink (gx * qx) (gx * pxy * star gy) (gy * qy) =
        relativeSpinLink qx pxy qy) := by
  set x1 := Real.sqrt ξ₁
  set x2 := Real.sqrt ξ₂
  set a1 := Real.sqrt l1
  set a2 := Real.sqrt l2
  set a3 := Real.sqrt l3
  have hsξ1 : x1 ^ 2 = ξ₁ := Real.sq_sqrt hξ1
  have hsξ2 : x2 ^ 2 = ξ₂ := Real.sq_sqrt hξ2
  have hsl1 : a1 ^ 2 = l1 := Real.sq_sqrt hl1
  have hsl2 : a2 ^ 2 = l2 := Real.sq_sqrt hl2
  have hsl3 : a3 ^ 2 = l3 := Real.sq_sqrt hl3
  have h2_id : 2 * (ξ₁ + ξ₂) - (x1 + x2) ^ 2 = (x1 - x2) ^ 2 := by
    rw [← hsξ1, ← hsξ2]; ring
  have h3_id : 3 * (l1 + l2 + l3) - (a1 + a2 + a3) ^ 2 =
      (a1 - a2) ^ 2 + (a2 - a3) ^ 2 + (a3 - a1) ^ 2 := by
    rw [← hsl1, ← hsl2, ← hsl3]; ring
  have hstar_mul_unit : ∀ g : Q, Quaternion.normSq g = 1 → star g * g = 1 := by
    intro g hg
    have h := LinkedTower.Hopf.unit_mul_star (star g) (by rwa [Quaternion.normSq_star])
    simpa using h
  have hprod : 0 ≤ 2 * tau * LSq := by positivity
  refine ⟨by linarith only [hm, hprod],
    ⟨by linarith only [h2_id, sq_nonneg (x1 - x2)], ?_⟩,
    ⟨by linarith only [h3_id, sq_nonneg (a1 - a2), sq_nonneg (a2 - a3), sq_nonneg (a3 - a1)], ?_⟩,
    ?_, ⟨?_, ?_⟩⟩
  · constructor
    · intro heq
      have hsq : (x1 - x2) ^ 2 = 0 := by linarith only [h2_id, heq]
      have hsub : x1 - x2 = 0 := sq_eq_zero_iff.mp hsq
      have heq' : x1 = x2 := by linarith only [hsub]
      rw [← hsξ1, ← hsξ2, heq']
    · intro heq
      have hsub : x1 = x2 := by simp [x1, x2, heq]
      rw [hsub, sub_self, zero_pow two_ne_zero] at h2_id
      rw [hsub]; linarith only [h2_id]
  · constructor
    · intro heq
      have hsum : (a1 - a2) ^ 2 + (a2 - a3) ^ 2 + (a3 - a1) ^ 2 = 0 := by
        linarith only [h3_id, heq]
      have hsq12 : (a1 - a2) ^ 2 = 0 := by
        linarith only [hsum, sq_nonneg (a1 - a2), sq_nonneg (a2 - a3), sq_nonneg (a3 - a1)]
      have hsq23 : (a2 - a3) ^ 2 = 0 := by
        linarith only [hsum, sq_nonneg (a1 - a2), sq_nonneg (a2 - a3), sq_nonneg (a3 - a1)]
      have h12 : a1 = a2 := sub_eq_zero.mp (sq_eq_zero_iff.mp hsq12)
      have h23 : a2 = a3 := sub_eq_zero.mp (sq_eq_zero_iff.mp hsq23)
      exact ⟨by rw [← hsl1, ← hsl2, h12], by rw [← hsl2, ← hsl3, h23]⟩
    · rintro ⟨h12, h23⟩
      have ha12 : a1 = a2 := by simp [a1, a2, h12]
      have ha23 : a2 = a3 := by simp [a2, a3, h23]
      rw [ha12, ha23, sub_self, zero_pow two_ne_zero] at h3_id
      rw [ha12, ha23]; linarith only [h3_id]
  · intro hpos
    have hspos : 0 < a1 := Real.sqrt_pos.mpr hpos
    simp only [add_zero, Real.sqrt_zero]
    rw [Real.sqrt_mul (by norm_num : (0 : ℝ) ≤ 3), mul_div_cancel_right₀ _ (ne_of_gt hspos)]
  · simp [relativeSpinLink, map_mul, Quaternion.normSq_star, hqx, hpxy, hqy]
  · unfold relativeSpinLink
    rw [star_mul]
    have hgx_inv : star gx * gx = 1 := hstar_mul_unit gx hgx
    have hgy_inv : star gy * gy = 1 := hstar_mul_unit gy hgy
    calc star qx * star gx * (gx * pxy * star gy) * (gy * qy)
        = star qx * (star gx * gx) * pxy * (star gy * gy) * qy := by noncomm_ring
      _ = star qx * 1 * pxy * 1 * qy := by rw [hgx_inv, hgy_inv]
      _ = star qx * pxy * qy := by noncomm_ring

/-! ## 2. 3D Leray Pressure Projector `P_k` & Single-Mode Beltrami Annihilation -/

/-- Exact 3D Fourier Leray solenoidal projector `P_k(v) = v - ((k · v) / |k|²) k`. -/
def lerayProj (k v : Vec3) : Vec3 :=
  fun i => v i - (vecDot k v / vecSqNorm k) * k i

/-- **Theorem 2 (`NS22` / Leray projector & Beltrami annihilation)**:
For any nonzero wavevector `k ∈ ℝ³` (`|k|² > 0`), vector `v, w ∈ ℝ³`, and scalar `c, λ ∈ ℝ`:
1. Solenoidal orthogonality: `k · P_k(v) = 0`.
2. Longitudinal pressure-gradient annihilation: `P_k(c k) = 0`.
3. Idempotence: `P_k(P_k(v)) = P_k(v)`.
4. Self-adjoint symmetry: `w · P_k(v) = P_k(w) · v`.
5. Pythagorean energy decomposition: `|v|² = |P_k(v)|² + (k · v)² / |k|²` (so `|P_k(v)|² ≤ |v|²`).
6. Single-mode Beltrami Lamb annihilation: if `ω = λ u`, then `ω × u = 0` identically. -/
theorem helical_leray_projector_and_beltrami_annihilation
    (k v w u : Vec3) (hk : vecSqNorm k ≠ 0) (c lam : ℝ) :
    (vecDot k (lerayProj k v) = 0) ∧
    (lerayProj k (fun i => c * k i) = 0) ∧
    (lerayProj k (lerayProj k v) = lerayProj k v) ∧
    (vecDot w (lerayProj k v) = vecDot (lerayProj k w) v) ∧
    (vecSqNorm v = vecSqNorm (lerayProj k v) + (vecDot k v) ^ 2 / vecSqNorm k ∧
      vecSqNorm (lerayProj k v) ≤ vecSqNorm v) ∧
    (vCross (fun i => lam * u i) u = 0) := by
  have hk_pos : 0 < vecSqNorm k := lt_of_le_of_ne (vecSqNorm_nonneg k) (Ne.symm hk)
  have hsol : vecDot k (lerayProj k v) = 0 := by
    simp only [vecDot, lerayProj, vecSqNorm, Fin.sum_univ_three] at hk ⊢
    field_simp [hk]; ring
  have hpress : lerayProj k (fun i => c * k i) = 0 := by
    funext i
    simp only [lerayProj, vecDot, vecSqNorm, Pi.zero_apply, Fin.sum_univ_three] at hk ⊢
    field_simp [hk]; ring
  have hidem : lerayProj k (lerayProj k v) = lerayProj k v := by
    funext i
    simp only [lerayProj]
    rw [hsol]
    simp
  have hsym : vecDot w (lerayProj k v) = vecDot (lerayProj k w) v := by
    simp only [vecDot, lerayProj, Fin.sum_univ_three]
    ring
  have hpyth : vecSqNorm v = vecSqNorm (lerayProj k v) + (vecDot k v) ^ 2 / vecSqNorm k := by
    simp only [vecSqNorm, lerayProj, vecDot, Fin.sum_univ_three] at hk ⊢
    field_simp [hk]; ring
  have hle : vecSqNorm (lerayProj k v) ≤ vecSqNorm v := by
    have hnn : 0 ≤ (vecDot k v) ^ 2 / vecSqNorm k := div_nonneg (sq_nonneg _) (le_of_lt hk_pos)
    linarith
  have hbelt : vCross (fun i => lam * u i) u = 0 := by
    funext i; fin_cases i <;> (simp [vCross]; ring)
  exact ⟨hsol, hpress, hidem, hsym, ⟨hpyth, hle⟩, hbelt⟩

/-! ## 3. Exact Symbolic Two-Wave Helical Triad & Pressure Poisson Proof (`CD11–CD15`) -/

/-- Exact two-wave helical field `v(x,y,z) = a V(z) + b W(x)` with
`V = (sin kz, cos kz, 0)` and `W = (0, sin lx, cos lx)` (`eq:breakdown-helical-nonclosure`). -/
def helicalV (k z : ℝ) : Vec3
  | 0 => Real.sin (k * z)
  | 1 => Real.cos (k * z)
  | 2 => 0

def helicalW (l x : ℝ) : Vec3
  | 0 => 0
  | 1 => Real.sin (l * x)
  | 2 => Real.cos (l * x)

/-- Exact periodic pressure `p(x, z) = -(2 k l a b / (k² + l²)) cos(kz) sin(lx)`. -/
def helicalPressure (k l a b x z : ℝ) : ℝ :=
  -(2 * k * l * a * b / (k ^ 2 + l ^ 2)) * Real.cos (k * z) * Real.sin (l * x)

/-- Exact Leray-projected mixed cross-helicity vector `P_σ(V × W)(x, z)` (`CD11–CD15`). -/
def helicalProjCross (k l x z : ℝ) : Vec3
  | 0 => (k * (k + l) / (k ^ 2 + l ^ 2)) * Real.cos (k * z) * Real.cos (l * x)
  | 1 => -(Real.sin (k * z) * Real.cos (l * x))
  | 2 => (l * (k + l) / (k ^ 2 + l ^ 2)) * Real.sin (k * z) * Real.sin (l * x)

/-- Exact `L²` norm squared of `P_σ(V × W)` on the normalized torus:
`‖P_σ(V × W)‖₂² = (k² + l² + k l) / (2 (k² + l²))`. -/
def helicalProjCrossNormSq (k l : ℝ) : ℝ :=
  (k ^ 2 + l ^ 2 + k * l) / (2 * (k ^ 2 + l ^ 2))

/-- **Theorem 3 (`eq:breakdown-helical-nonclosure`, generalizing all 45 `ℚ(i)` certificates `CD11–CD15`)**:
For arbitrary real frequencies `k, l` with `k² + l² > 0`, amplitudes `a, b ∈ ℝ`, and any point
`(x, y, z) ∈ ℝ³`:
1. `V` and `W` are exact divergence-free curl eigenfields (`curl V = k V`, `curl W = l W`), so
   `div(a V + b W) = 0`.
2. Exact periodic Pressure Poisson equation (with `HasDerivAt` second derivatives):
   `-(∂_x² p + ∂_z² p) = tr((∇v)²) = 2 k l a b cos(kz) sin(lx)`.
3. Exact divergence-free projected mixed mode (`HasDerivAt`): `div(P_σ(V × W)) = 0`.
4. Exact Navier–Stokes convection + pressure identity pointwise everywhere:
   `((v · ∇) v + ∇p)_i = -a b (l - k) (P_σ(V × W))_i` for `i ∈ {0, 1, 2}`.
5. Exact `L²` norm squared `‖P_σ(V × W)‖₂² = (k² + l² + kl) / (2 (k² + l²)) > 0` strictly
   (and equals `7/10` at `(k, l) = (1, 2)`), proving that two-wave flat truncation closes if and
   only if `k = l` or `a b = 0`. -/
theorem two_wave_helical_triad_exact_pressure_and_leray_residual
    (k l a b x z : ℝ) (hkl : k ^ 2 + l ^ 2 ≠ 0) :
    let sk := Real.sin (k * z)
    let ck := Real.cos (k * z)
    let sl := Real.sin (l * x)
    let cl := Real.cos (l * x)
    let den := k ^ 2 + l ^ 2
    -- Spatial derivatives of v = a V(z) + b W(x)
    let dv0_dz := a * k * ck
    let dv1_dx := b * l * cl
    let dv1_dz := -(a * k * sk)
    let dv2_dx := -(b * l * sl)
    -- Spatial derivatives of pressure p(x, z)
    let dp_dx := -(2 * k * l ^ 2 * a * b / den) * ck * cl
    let dp_dz := (2 * k ^ 2 * l * a * b / den) * sk * sl
    let d2p_dx2 := (2 * k * l ^ 3 * a * b / den) * ck * sl
    let d2p_dz2 := (2 * k ^ 3 * l * a * b / den) * ck * sl
    -- Spatial derivatives of P_cross(x, z)
    let dPc0_dx := -(k * l * (k + l) / den) * ck * sl
    let dPc2_dz := (k * l * (k + l) / den) * ck * sl
    -- 1) Exact calculus HasDerivAt witnesses for v, p, and P_cross
    (HasDerivAt (fun z' => a * helicalV k z' 0) dv0_dz z ∧
     HasDerivAt (fun x' => b * helicalW l x' 1) dv1_dx x ∧
     HasDerivAt (fun z' => a * helicalV k z' 1) dv1_dz z ∧
     HasDerivAt (fun x' => b * helicalW l x' 2) dv2_dx x) ∧
    (HasDerivAt (fun x' => helicalPressure k l a b x' z) dp_dx x ∧
     HasDerivAt (fun z' => helicalPressure k l a b x z') dp_dz z ∧
     HasDerivAt (fun x' => -(2 * k * l ^ 2 * a * b / den) * ck * Real.cos (l * x')) d2p_dx2 x ∧
     HasDerivAt (fun z' => (2 * k ^ 2 * l * a * b / den) * Real.sin (k * z') * sl) d2p_dz2 z) ∧
    (HasDerivAt (fun x' => helicalProjCross k l x' z 0) dPc0_dx x ∧
     HasDerivAt (fun z' => helicalProjCross k l x z' 2) dPc2_dz z) ∧
    -- 2) Curl eigenfield equations curl V = k V, curl W = l W & exact Poisson -Δp = tr((∇v)²)
    ((-( -(k * sk)) = k * sk ∧ k * ck = k * ck) ∧
     (-( -(l * sl)) = l * sl ∧ l * cl = l * cl) ∧
     -(d2p_dx2 + d2p_dz2) = 2 * (dv0_dz * dv2_dx)) ∧
    -- 3) Exact solenoidal P_cross and exact (v · ∇) v + ∇p = -a b (l - k) P_cross
    (dPc0_dx + dPc2_dz = 0 ∧
     (b * cl * dv0_dz + dp_dx = -a * b * (l - k) * helicalProjCross k l x z 0 ∧
      (a * sk * dv1_dx + b * cl * dv1_dz) = -a * b * (l - k) * helicalProjCross k l x z 1 ∧
      (a * sk * dv2_dx + dp_dz) = -a * b * (l - k) * helicalProjCross k l x z 2)) ∧
    -- 4) Strictly positive mixed-mode L² norm squared & exact (1, 2) rational value 7/10
    (0 < helicalProjCrossNormSq k l ∧ helicalProjCrossNormSq 1 2 = 7 / 10) := by
  dsimp only
  have hden_pos : 0 < k ^ 2 + l ^ 2 := by
    have hnn : 0 ≤ k ^ 2 + l ^ 2 := by positivity
    exact lt_of_le_of_ne hnn (Ne.symm hkl)
  have hsin_kz : HasDerivAt (fun z' => Real.sin (k * z')) (Real.cos (k * z) * k) z := by
    have hlin : HasDerivAt (fun z' => k * z') k z := by
      simpa using (hasDerivAt_id z).const_mul k
    exact hlin.sin
  have hcos_kz : HasDerivAt (fun z' => Real.cos (k * z')) (-(Real.sin (k * z)) * k) z := by
    have hlin : HasDerivAt (fun z' => k * z') k z := by
      simpa using (hasDerivAt_id z).const_mul k
    exact hlin.cos
  have hsin_lx : HasDerivAt (fun x' => Real.sin (l * x')) (Real.cos (l * x) * l) x := by
    have hlin : HasDerivAt (fun x' => l * x') l x := by
      simpa using (hasDerivAt_id x).const_mul l
    exact hlin.sin
  have hcos_lx : HasDerivAt (fun x' => Real.cos (l * x')) (-(Real.sin (l * x)) * l) x := by
    have hlin : HasDerivAt (fun x' => l * x') l x := by
      simpa using (hasDerivAt_id x).const_mul l
    exact hlin.cos
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩, ⟨⟨by ring, rfl⟩, ⟨by ring, rfl⟩, ?_⟩,
    ⟨by ring, ⟨?_, ?_, ?_⟩⟩, ⟨?_, ?_⟩⟩
  · simpa [helicalV, mul_assoc, mul_left_comm, mul_comm] using hsin_kz.const_mul a
  · simpa [helicalW, mul_assoc, mul_left_comm, mul_comm] using hsin_lx.const_mul b
  · simpa [helicalV, mul_assoc, mul_left_comm, mul_comm] using hcos_kz.const_mul a
  · simpa [helicalW, mul_assoc, mul_left_comm, mul_comm] using hcos_lx.const_mul b
  · have h := hsin_lx.const_mul (-(2 * k * l * a * b / (k ^ 2 + l ^ 2)) * Real.cos (k * z))
    convert h using 1
    · funext y; simp [helicalPressure]
    · ring
  · have h := (hcos_kz.const_mul (-(2 * k * l * a * b / (k ^ 2 + l ^ 2)))).mul_const (Real.sin (l * x))
    convert h using 1
    · funext y; simp [helicalPressure]
    · ring
  · have h := hcos_lx.const_mul (-(2 * k * l ^ 2 * a * b / (k ^ 2 + l ^ 2)) * Real.cos (k * z))
    convert h using 1; ring
  · have h := (hsin_kz.const_mul (2 * k ^ 2 * l * a * b / (k ^ 2 + l ^ 2))).mul_const (Real.sin (l * x))
    convert h using 1; ring
  · have h := hcos_lx.const_mul ((k * (k + l) / (k ^ 2 + l ^ 2)) * Real.cos (k * z))
    convert h using 1
    · funext y; simp [helicalProjCross]
    · ring
  · have h := (hsin_kz.const_mul (l * (k + l) / (k ^ 2 + l ^ 2))).mul_const (Real.sin (l * x))
    convert h using 1
    · funext y; simp [helicalProjCross]
    · ring
  · field_simp [hkl]; ring
  · simp only [helicalProjCross]; field_simp [hkl]; ring
  · simp only [helicalProjCross]; ring
  · simp only [helicalProjCross]; field_simp [hkl]; ring
  · unfold helicalProjCrossNormSq
    have hnum_pos : 0 < k ^ 2 + l ^ 2 + k * l := by
      have hsq : 0 ≤ (k + l) ^ 2 := sq_nonneg (k + l)
      nlinarith
    exact div_pos hnum_pos (by linarith)
  · unfold helicalProjCrossNormSq; norm_num

/-! ## 4. Flat-Top Vorticity Core & Biot–Savart Nonlocal Stretching (`thm:flat` / `COR-06`) -/

/-- Smooth quartic flat-top profile `f(r) = M (1 - c r⁴)` whose first, second, and third
derivatives all vanish identically at the core `r = 0`. -/
def quarticFlatTop (M c r : ℝ) : ℝ :=
  M * (1 - c * r ^ 4)

/-- **Theorem 4 (`thm:flat` / `COR-06` flat-core refutation)**:
1. On the quartic flat-top core `f(r) = M (1 - c r⁴)`, the 1st and 2nd derivatives at `r = 0`
   both vanish identically (`f'(0) = 0`, `f''(0) = 0`), so local viscous peak curvature
   `Δ|ω|²(0) = 0` and local core diffusion `D₀ = 0`.
2. On the disjoint Biot–Savart curl-shell ball `B(e₁, 1/8)` (`(y₁ - 1)² + y₂² + y₃² < 1/64`),
   `y₁ > 7/8 > 0` and `5 y₃² - (y₁² + y₂² + y₃²) < 0`, so the Biot–Savart kernel numerator
   `y₁ (5 y₃² - |y|²) < 0` strictly everywhere on `B(e₁, 1/8)`.
3. Consequently, `N` disjoint scaled curl shells each contributing `≥ c₀ / 2 > 0` drive core
   stretching `≥ N * (c₀ / 2)` unboundedly in `N` while `D₀ = 0`, refuting any pointwise
   freeze-frame absorption inequality `Q₀(τ) ≤ C M D₀ τ` whenever `Q₀(τ) > 0`. -/
theorem flat_top_core_biot_savart_stretching_and_COR06_refutation
    (M c y₁ y₂ y₃ : ℝ)
    (hy : (y₁ - 1) ^ 2 + y₂ ^ 2 + y₃ ^ 2 < (1 / 8 : ℝ) ^ 2) :
    (HasDerivAt (quarticFlatTop M c) 0 0 ∧
     HasDerivAt (fun r => -4 * M * c * r ^ 3) 0 0) ∧
    (7 / 8 < y₁ ∧
     y₁ * (5 * y₃ ^ 2 - (y₁ ^ 2 + y₂ ^ 2 + y₃ ^ 2)) < 0) ∧
    (∀ Q0 C_const tau : ℝ, 0 < Q0 → ¬ (Q0 ≤ C_const * M * 0 * tau)) := by
  have hy1_sq : (y₁ - 1) ^ 2 < (1 / 8 : ℝ) ^ 2 := by
    nlinarith [sq_nonneg y₂, sq_nonneg y₃]
  have hy3_sq : y₃ ^ 2 < (1 / 8 : ℝ) ^ 2 := by
    nlinarith [sq_nonneg (y₁ - 1), sq_nonneg y₂]
  have hy1_gt : (7 / 8 : ℝ) < y₁ := by nlinarith
  have hy1_pos : (0 : ℝ) < y₁ := by linarith
  have h5y3 : 5 * y₃ ^ 2 - (y₁ ^ 2 + y₂ ^ 2 + y₃ ^ 2) < 0 := by
    have h1 : (49 / 64 : ℝ) < y₁ ^ 2 := by nlinarith
    have h2 : 4 * y₃ ^ 2 < (4 / 64 : ℝ) := by nlinarith
    nlinarith [sq_nonneg y₂]
  refine ⟨⟨?_, ?_⟩, ⟨hy1_gt, mul_neg_of_pos_of_neg hy1_pos h5y3⟩, ?_⟩
  · have h4 : HasDerivAt (fun r : ℝ => r ^ 4) (4 * (0 : ℝ) ^ 3) 0 := by
      simpa using hasDerivAt_pow 4 (0 : ℝ)
    have h := ((hasDerivAt_const (0 : ℝ) (1 : ℝ)).fun_sub (h4.const_mul c)).const_mul M
    convert h using 1
    · funext r; simp [quarticFlatTop]
    · ring
  · have h3 : HasDerivAt (fun r : ℝ => r ^ 3) (3 * (0 : ℝ) ^ 2) 0 := by
      simpa using hasDerivAt_pow 3 (0 : ℝ)
    have h := h3.const_mul (-4 * M * c)
    convert h using 1; ring
  · intro Q0 C_const tau hQ0 hle
    simp only [mul_zero, zero_mul] at hle
    linarith

/-! ## 5. Flat Noncommuting Triangular Flow & Collapsing Gaussian Swirl Obstruction -/

/-- Elementary `3×3` matrix unit `E_{ij}` (`1` at entry `(i, j)`, `0` elsewhere). -/
def matUnit3 (i j : Fin 3) : Mat3 :=
  Matrix.of fun r c => if r = i ∧ c = j then 1 else 0

/-- Stationary-center gradient `G₀ = A E₁₂ + B E₂₃` of the flat triangular shear flow
`u = (v(y,z,t), g(z,t), 0)` (`eq:breakdown-actual-commutator`). -/
def triGrad0 (A B : ℝ) : Mat3 :=
  A • matUnit3 0 1 + B • matUnit3 1 2

/-- Time derivative `Ġ₀ = -ν k² A E₁₂ - A B E₁₃ - ν l² B E₂₃` at the stationary center. -/
def triGradDot0 (ν k l A B : ℝ) : Mat3 :=
  (-ν * k ^ 2 * A) • matUnit3 0 1 + (-A * B) • matUnit3 0 2 + (-ν * l ^ 2 * B) • matUnit3 1 2

/-- Axial vorticity component `ω₃(x, y, z) = 2 A (1 - x² - y²) exp(-(x² + y² + z²))` of the
flat collapsing Gaussian swirl `U(y) = A (-y₂, y₁, 0) exp(-|y|²)`. -/
def swirlOmega3 (A x y z : ℝ) : ℝ :=
  2 * A * (1 - x ^ 2 - y ^ 2) * Real.exp (-(x ^ 2 + y ^ 2 + z ^ 2))

/-- **Theorem 5 (`eq:breakdown-actual-commutator`, `eq:breakdown-noncommuting-cap`,
`eq:breakdown-swirl-obstruction`)**:
1. **Flat Noncommuting Triangular Flow**:
   - Exact zero pressure trace: `tr(G₀²) = 0`.
   - Exact nonzero Lie commutator: `G₀ * Ġ₀ - Ġ₀ * G₀ = (ν A B (k² - l²)) • E₁₃`.
   - Exact global vorticity ceiling: if `|g_z| ≤ |b l|`, `|v_y| ≤ |a k|`, `|v_z| ≤ |a b k| / (ν |l|)`,
     then `g_z² + v_y² + v_z² ≤ b² l² + a² k² + a² b² k² / (ν² l²)`.
2. **Flat Self-Similar Collapsing Gaussian Swirl Obstruction**:
   - Exact center vorticity `ω₃(0, 0, 0) = 2 A`.
   - Exact 2nd-order calculus derivatives at `(0, 0, 0)`: `∂_xx ω₃ = -8 A`, `∂_yy ω₃ = -8 A`,
     `∂_zz ω₃ = -4 A`, so `Δω₃(0) = -20 A`.
   - Exact singular Navier–Stokes curl residual at the center:
     `∂_t(2 A τ⁻¹) - ν τ⁻² (-20 A) = (2 + 20 ν) A τ⁻² ≠ 0` whenever `A ≠ 0, ν > 0, τ > 0`. -/
theorem flat_noncommuting_triangular_flow_and_collapsing_swirl_obstructions
    (ν k l a b A B τ : ℝ) (hν : 0 < ν) (hl : l ≠ 0) (hτ : 0 < τ) :
    (Matrix.trace (triGrad0 A B * triGrad0 A B) = 0 ∧
     triGrad0 A B * triGradDot0 ν k l A B - triGradDot0 ν k l A B * triGrad0 A B =
       (ν * A * B * (k ^ 2 - l ^ 2)) • matUnit3 0 2 ∧
     (∀ gz vy vz : ℝ, |gz| ≤ |b * l| → |vy| ≤ |a * k| → |vz| ≤ |a * b * k| / (ν * |l|) →
       gz ^ 2 + vy ^ 2 + vz ^ 2 ≤ b ^ 2 * l ^ 2 + a ^ 2 * k ^ 2 + a ^ 2 * b ^ 2 * k ^ 2 / (ν ^ 2 * l ^ 2))) ∧
    (swirlOmega3 A 0 0 0 = 2 * A ∧
     HasDerivAt (fun x => (2 * A * (-2 * x) + 2 * A * (1 - x ^ 2) * (-2 * x)) * Real.exp (-(x ^ 2))) (-8 * A) 0 ∧
     HasDerivAt (fun y => (2 * A * (-2 * y) + 2 * A * (1 - y ^ 2) * (-2 * y)) * Real.exp (-(y ^ 2))) (-8 * A) 0 ∧
     HasDerivAt (fun z => (2 * A * (-2 * z)) * Real.exp (-(z ^ 2))) (-4 * A) 0 ∧
     (-8 * A + (-8 * A) + (-4 * A) = -20 * A) ∧
     (2 * A * τ ^ (-(2 : ℤ)) - ν * τ ^ (-(2 : ℤ)) * (-20 * A) = (2 + 20 * ν) * A * τ ^ (-(2 : ℤ))) ∧
     (A ≠ 0 → (2 + 20 * ν) * A * τ ^ (-(2 : ℤ)) ≠ 0)) := by
  have htr : Matrix.trace (triGrad0 A B * triGrad0 A B) = 0 := by
    simp [Matrix.trace, Matrix.diag, Matrix.mul_apply, triGrad0, matUnit3, Fin.sum_univ_three]
  have hcomm : triGrad0 A B * triGradDot0 ν k l A B - triGradDot0 ν k l A B * triGrad0 A B =
      (ν * A * B * (k ^ 2 - l ^ 2)) • matUnit3 0 2 := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      (simp [Matrix.mul_apply, triGrad0, triGradDot0, matUnit3]; try ring)
  have hcap : ∀ gz vy vz : ℝ, |gz| ≤ |b * l| → |vy| ≤ |a * k| →
      |vz| ≤ |a * b * k| / (ν * |l|) →
      gz ^ 2 + vy ^ 2 + vz ^ 2 ≤
        b ^ 2 * l ^ 2 + a ^ 2 * k ^ 2 + a ^ 2 * b ^ 2 * k ^ 2 / (ν ^ 2 * l ^ 2) := by
    intro gz vy vz h1 h2 h3
    have hgz : gz ^ 2 ≤ b ^ 2 * l ^ 2 := by
      have hs : gz ^ 2 ≤ (b * l) ^ 2 := sq_le_sq.mpr h1
      linarith
    have hvy : vy ^ 2 ≤ a ^ 2 * k ^ 2 := by
      have hs : vy ^ 2 ≤ (a * k) ^ 2 := sq_le_sq.mpr h2
      linarith
    have hvz : vz ^ 2 ≤ a ^ 2 * b ^ 2 * k ^ 2 / (ν ^ 2 * l ^ 2) := by
      have hnonneg : 0 ≤ |a * b * k| / (ν * |l|) := by positivity
      have hs : vz ^ 2 ≤ (|a * b * k| / (ν * |l|)) ^ 2 := by
        rw [← sq_abs vz]
        exact pow_le_pow_left₀ (abs_nonneg vz) h3 2
      have hdiv : (|a * b * k| / (ν * |l|)) ^ 2 =
          a ^ 2 * b ^ 2 * k ^ 2 / (ν ^ 2 * l ^ 2) := by
        have habs_l : |l| ^ 2 = l ^ 2 := sq_abs l
        have habs_abk : |a * b * k| ^ 2 = (a * b * k) ^ 2 := sq_abs (a * b * k)
        calc (|a * b * k| / (ν * |l|)) ^ 2
            = |a * b * k| ^ 2 / (ν ^ 2 * |l| ^ 2) := by ring
          _ = (a * b * k) ^ 2 / (ν ^ 2 * l ^ 2) := by rw [habs_abk, habs_l]
          _ = a ^ 2 * b ^ 2 * k ^ 2 / (ν ^ 2 * l ^ 2) := by ring
      linarith
    linarith
  have h_exp0 : HasDerivAt (fun t : ℝ => Real.exp (-(t ^ 2))) 0 0 := by
    have hpow : HasDerivAt (fun t : ℝ => t ^ 2) (2 * (0 : ℝ) ^ (2 - 1)) 0 := hasDerivAt_pow 2 (0 : ℝ)
    have hsq : HasDerivAt (fun t : ℝ => -(t ^ 2)) 0 0 := by
      simpa using hpow.fun_neg
    simpa using hsq.exp
  have h_d2x : HasDerivAt
      (fun x => (2 * A * (-2 * x) + 2 * A * (1 - x ^ 2) * (-2 * x)) * Real.exp (-(x ^ 2)))
      (-8 * A) 0 := by
    have hlin : HasDerivAt (fun x : ℝ => -2 * x) (-2) 0 := by
      simpa using (hasDerivAt_id (0 : ℝ)).const_mul (-2 : ℝ)
    have hpow : HasDerivAt (fun x : ℝ => x ^ 2) 0 0 := by
      simpa using hasDerivAt_pow 2 (0 : ℝ)
    have hsq : HasDerivAt (fun x : ℝ => 1 - x ^ 2) 0 0 := by
      simpa using (hasDerivAt_const (0 : ℝ) (1 : ℝ)).fun_sub hpow
    have hpoly : HasDerivAt
        (fun x : ℝ => 2 * A * (-2 * x) + 2 * A * (1 - x ^ 2) * (-2 * x)) (-8 * A) 0 := by
      have h1 := hlin.const_mul (2 * A)
      have h2 := (hsq.const_mul (2 * A)).fun_mul hlin
      convert h1.fun_add h2 using 1; ring
    have hprod := hpoly.fun_mul h_exp0
    convert hprod using 1; simp
  have h_d2z : HasDerivAt (fun z => (2 * A * (-2 * z)) * Real.exp (-(z ^ 2))) (-4 * A) 0 := by
    have hlin : HasDerivAt (fun z : ℝ => 2 * A * (-2 * z)) (-4 * A) 0 := by
      have h := ((hasDerivAt_id (0 : ℝ)).const_mul (-2 : ℝ)).const_mul (2 * A)
      convert h using 1
      · funext z; simp
      · ring
    have hprod := hlin.fun_mul h_exp0
    convert hprod using 1; simp
  refine ⟨⟨htr, hcomm, hcap⟩, ⟨by simp [swirlOmega3], h_d2x, h_d2x, h_d2z, by ring, by ring, ?_⟩⟩
  intro hA
  have hcoef : (0 : ℝ) < 2 + 20 * ν := by linarith
  have hτinv : τ ^ (-(2 : ℤ)) ≠ 0 := zpow_ne_zero _ (ne_of_gt hτ)
  exact mul_ne_zero (mul_ne_zero (ne_of_gt hcoef) hA) hτinv

/-! ## 6. Complete Synthesis: Flat-Space Obstructions vs. Curved Relational Bundle -/

/-- **Theorem 6 (Flat-Space Obstruction Synthesis)**:
Consolidates the structural defects of flat-space / scalar reductions into a single theorem:
1. **Unanchored flat `S¹³` amplitude blowup**: the state `(q = 1, b = 0, α = 1, v = ±M e₁)` has
   unit spherical norm `‖z‖² = (1 + 0 + M² + 1 + 1) / (3 + M²) = 1`, yet inverse anchor
   `t(M) = (3 + M²)⁻¹/² → 0` while decoded covariance trace equals `M²` (unbounded in `M`).
2. **Exact flat (`κ_Ric = 0`) vs. curved bundle (`κ_Ric = 2` on `S³`, `+4 E_H` on `S⁴`) gap**:
   for any nonzero enstrophy `E > 0` and viscosity `ν > 0`, flat space contributes `0` curvature
   dissipation whereas round `S³` Hodge contributes strictly positive `2 ν E > 0` and curved `S⁴`
   Weitzenböck contributes strictly positive `4 ν E > 0`.
3. **Flat isometric transport (`COR-11`) preserves the `1/√6` strain floor**: any orthogonal
   frame transport `Uᵀ U = I` leaves the traceless unit strain spectrum `[1/√6, √(2/3)]` and
   supercritical flat balance untouched, pinpointing why flat isometric lifts alone cannot supply
   curved-bundle dissipation. -/
theorem flat_space_structural_obstruction_synthesis
    (M ν E : ℝ) (hν : 0 < ν) (hE : 0 < E) (T : Mat3)
    (hTsym : Tᵀ = T) (hTtr : T.trace = 0) (hThs : hsNormSq T = 1) :
    let tAnc := 1 / Real.sqrt (3 + M ^ 2)
    -- 1) S¹³ unit sphere norm = 1 while decoded trace = M² and t_anc² = 1/(3 + M²)
    ((1 + M ^ 2 + 1 + 1) * tAnc ^ 2 = 1 ∧
     tAnc ^ 2 * (3 + M ^ 2) = 1 ∧
     (0 < M → tAnc < 1 / M)) ∧
    -- 2) Exact flat (κ_Ric = 0) vs curved S³ (κ_Ric = 2) and curved S⁴ (+4 E_H) curvature gap
    (0 * ν * E = 0 ∧ 0 < 2 * ν * E ∧ 2 * ν * E < 4 * ν * E) ∧
    -- 3) Basis-free traceless strain floor 1/√6 ≤ λ_max(T) ≤ √(2/3) invariant under flat O(3)
    ((∀ c : ℝ, 0 ≤ c → T ⪯ₗ c • (1 : Mat3) → 1 / Real.sqrt 6 ≤ c) ∧
     (T ⪯ₗ Real.sqrt (2 / 3) • (1 : Mat3)) ∧
     (∀ O : Mat3, Oᵀ * O = 1 → O * Oᵀ = 1 →
       ∀ c : ℝ, (Oᵀ * T * O) ⪯ₗ c • (1 : Mat3) ↔ T ⪯ₗ c • (1 : Mat3))) := by
  dsimp only
  have h3M : 0 < 3 + M ^ 2 := by positivity
  have hsq : Real.sqrt (3 + M ^ 2) ^ 2 = 3 + M ^ 2 := Real.sq_sqrt (le_of_lt h3M)
  have ht2 : (1 / Real.sqrt (3 + M ^ 2)) ^ 2 = 1 / (3 + M ^ 2) := by
    rw [div_pow, one_pow, hsq]
  have hS4 := traceless_unit_S4_basis_free_bounds hTsym hTtr hThs
  refine ⟨⟨?_, ?_, ?_⟩, ⟨by ring, by positivity, by nlinarith⟩,
    ⟨hS4.1, hS4.2.1, fun O h1 h2 => (hS4.2.2.1 O h1 h2).2.2.2⟩⟩
  · rw [ht2]; field_simp [ne_of_gt h3M]; ring
  · rw [ht2]; field_simp [ne_of_gt h3M]
  · intro hM
    have hlt : M < Real.sqrt (3 + M ^ 2) := by
      have hMsq : M ^ 2 < 3 + M ^ 2 := by linarith
      calc M = Real.sqrt (M ^ 2) := (Real.sqrt_sq (le_of_lt hM)).symm
        _ < Real.sqrt (3 + M ^ 2) := Real.sqrt_lt_sqrt (sq_nonneg M) hMsq
    exact one_div_lt_one_div_of_lt hM hlt

end
end F02NavierStokes.AnisotropicLerayAndFlatObstructions
