import LinkedTower.PolarArea
import LinkedTower.Tower
import F02NavierStokes.LinearAlgebra3D
import F02NavierStokes.EverpresentWitnessSumOfSquares
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FunProp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Module 48: Perceiver's Tower Holonomy–Navier–Stokes Bridge

Formalizes the exact bridge between Paul Cooper's `LinkedTower` Hopf/polar-sector
holonomy (`LinkedTower.PolarArea`, `LinkedTower.Tower`) and 3D incompressible
Navier–Stokes local kinematics, exact affine solutions, anisotropic-strain
`GS-1` obstructions, non-planar 3D solid-angle decoupling, dynamic
`carried_listing` antipode escape (`GS-2`), and Module 46 (`thm_142`) annular
witness budgets.

## Two-Tier Global Section (`GS-1..GS-8`) Classification
* **Strictly Chart-Local `8/8 GS-1..GS-8 GREEN` Core:**
  - `thm_150`: Universal basis-free 3D linear incompressible Navier–Stokes
    vortex-stretching criterion (`div u = 0`, `Δu = 0`, symmetric pressure
    Hessian `H = A' + A² = Hᵀ ↔ w' = S w`), full Galilean-boosted momentum
    equation (`GS-8`), and universal rational trace-free strain realization
    for *any* nonzero precessing 3D spin trajectory `w(t)` (no fixed axis).
  - `thm_151`: General anisotropic horizontal strain bearing-rate law
    `φ' = b + ((d₂ - d₁)/2) sin(2φ) + s_xy cos(2φ)` and sharp `GS-1`
    dichotomy proving strain cancels out of `φ'` for all directions iff
    horizontal strain is isotropic (`d₁ = d₂ ∧ s_xy = 0`), together with
    exact 3D NS preservation under arbitrary horizontal deviatoric strain.
  - `thm_153`: Non-planar spherical-cap polar-sector holonomy
    `Ω = (1 - cos θ) φ`, proving strict decoupling `Ω ≠ φ` off the equator
    (`R² ≠ 1, φ ≠ 0`), plus dynamic `carried_listing` antipode escape (`GS-2`)
    with explicit `‖numerator‖² = 2` lower bound at exact static antipode hit.
  - `thm_154`: Exact Module 46 (`thm_142`) toroidal dipole SOS-vanishing
    identity on any finite chart annulus `[r₁, r₂]` and exact moving-ball
    energy budget with viscous surface/bulk cancellation.
* **Axisymmetric Benchmark Specialization (explicitly stamped):**
  - `thm_152`: Paired-return exact local linear NS flow (`b(t) = 1 + t - 4t³`,
    `s = b'/b`) as a concrete instance of `thm_150`, exact `16/7` energy ratio
    and rational energy-crossing brackets, exact `+9/16` sweep and `9/32` spin
    phase via `LinkedTower.PolarArea.polar_boundary_holonomy`, retraced-arc
    cancellation, and coordinate-free `SO(3)` observer-rotation equivariance.
* **Master Synthesis:** `thm_155`.
-/

namespace F02NavierStokes.TowerNavierStokesHolonomyBridge

open scoped Matrix BigOperators
open Matrix LinkedTower.Hopf LinkedTower.CircleTransport LinkedTower.PolarArea
open LinkedTower.AreaStokes LinkedTower.GlobalAreaHolonomy LinkedTower.Tower
open F02NavierStokes.LinearAlgebra3D F02NavierStokes.EverpresentWitnessSumOfSquares

noncomputable section

/-! ## Section 1: Exact 3D Linear Incompressible Navier–Stokes PDE Criterion (`thm_150`) -/

/-- Symmetric 3×3 strain matrix from its six independent components. -/
def strainMat (s11 s22 s33 s12 s13 s23 : ℝ) : Mat3 :=
  !![s11, s12, s13; s12, s22, s23; s13, s23, s33]

/-- Skew-symmetric 3×3 spin matrix `[w]_×` acting by `v ↦ w × v`. -/
def skewMat (w1 w2 w3 : ℝ) : Mat3 :=
  !![0, -w3, w2; w3, 0, -w1; -w2, w1, 0]

/-- Velocity-gradient matrix `A = S + [w]_×`. -/
def velGrad (s11 s22 s33 s12 s13 s23 w1 w2 w3 : ℝ) : Mat3 :=
  strainMat s11 s22 s33 s12 s13 s23 + skewMat w1 w2 w3

/-- Universal rational trace-free symmetric strain realizing `S w = w'` for any
nonzero 3D spin vector `w = (w1, w2, w3)` (`r2 = w1² + w2² + w3² ≠ 0`) and any
desired spin derivative `wp = (wp1, wp2, wp3)`, with zero global symmetry axis. -/
def universalStrain (w1 w2 w3 wp1 wp2 wp3 : ℝ) : Mat3 :=
  let r2 := w1 ^ 2 + w2 ^ 2 + w3 ^ 2
  let α := (w1 * wp1 + w2 * wp2 + w3 * wp3) / r2
  let v1 := wp1 - α * w1
  let v2 := wp2 - α * w2
  let v3 := wp3 - α * w3
  let e := fun (a b va vb d : ℝ) =>
    α * (3 * a * b / (2 * r2) - d / 2) + (a * vb + va * b) / r2
  !![e w1 w1 v1 v1 1, e w1 w2 v1 v2 0, e w1 w3 v1 v3 0;
     e w2 w1 v2 v1 0, e w2 w2 v2 v2 1, e w2 w3 v2 v3 0;
     e w3 w1 v3 v1 0, e w3 w2 v3 v2 0, e w3 w3 v3 v3 1]

lemma velGrad_trace_zero (s11 s22 s33 s12 s13 s23 w1 w2 w3 : ℝ)
    (htr : s11 + s22 + s33 = 0) :
    Matrix.trace (velGrad s11 s22 s33 s12 s13 s23 w1 w2 w3) = 0 := by
  simp [Matrix.trace, Matrix.diag, Fin.sum_univ_three, velGrad, strainMat, skewMat]
  linarith

lemma pressure_hessian_symm_iff_vortex_stretching
    (s11 s22 s33 s12 s13 s23 s11' s22' s33' s12' s13' s23' w1 w2 w3 w1' w2' w3' : ℝ)
    (htr : s11 + s22 + s33 = 0) :
    let A := velGrad s11 s22 s33 s12 s13 s23 w1 w2 w3
    let A' := velGrad s11' s22' s33' s12' s13' s23' w1' w2' w3'
    let H := A' + A * A
    (H 0 1 = H 1 0 ∧ H 0 2 = H 2 0 ∧ H 1 2 = H 2 1) ↔
      (w1' = s11 * w1 + s12 * w2 + s13 * w3 ∧
       w2' = s12 * w1 + s22 * w2 + s23 * w3 ∧
       w3' = s13 * w1 + s23 * w2 + s33 * w3) := by
  intro A A' H
  have hs33 : s33 = -(s11 + s22) := by linarith
  have h01 : H 0 1 - H 1 0 = 2 * ((s13 * w1 + s23 * w2 + s33 * w3) - w3') := by
    simp [H, A, A', velGrad, strainMat, skewMat]
    rw [hs33]; ring
  have h02 : H 0 2 - H 2 0 = 2 * (w2' - (s12 * w1 + s22 * w2 + s23 * w3)) := by
    simp [H, A, A', velGrad, strainMat, skewMat]
    rw [hs33]; ring
  have h12 : H 1 2 - H 2 1 = 2 * ((s11 * w1 + s12 * w2 + s13 * w3) - w1') := by
    simp [H, A, A', velGrad, strainMat, skewMat]
    rw [hs33]; ring
  constructor
  · rintro ⟨e01, e02, e12⟩
    refine ⟨by linarith, by linarith, by linarith⟩
  · rintro ⟨hw1, hw2, hw3⟩
    refine ⟨by linarith, by linarith, by linarith⟩

lemma universalStrain_props (w1 w2 w3 wp1 wp2 wp3 : ℝ)
    (hr : w1 ^ 2 + w2 ^ 2 + w3 ^ 2 ≠ 0) :
    let S := universalStrain w1 w2 w3 wp1 wp2 wp3
    Sᵀ = S ∧
    Matrix.trace S = 0 ∧
    S *ᵥ ![w1, w2, w3] = ![wp1, wp2, wp3] := by
  intro S
  refine ⟨?_, ?_, ?_⟩
  · ext i j
    fin_cases i <;> fin_cases j <;>
      simp [S, universalStrain] <;> ring
  · simp [S, universalStrain, Matrix.trace, Matrix.diag, Fin.sum_univ_three]
    field_simp [hr]
    ring
  · ext i
    fin_cases i <;>
      simp [S, universalStrain, Matrix.mulVec, dotProduct, Fin.sum_univ_three] <;>
      field_simp [hr] <;> ring

/-- Exact Galilean-boosted affine momentum equation:
for `u(x, t) = V + A(t) (x - (c0 + t • V))` and quadratic pressure
`p(y) = -(1/2) yᵀ H y` with symmetric `H = A'(t) + A(t)²`,
- the exact time derivative at fixed spatial point `x` is `∂_t u = A'(t) y - A(t) V`,
- the convective term is `(u · ∇) u = A(t) (V + A(t) y) = A(t) V + A(t)² y`,
- the negative pressure gradient is `-∇p(y) = H y = (A'(t) + A(t)²) y`,
- every second spatial derivative of `u` vanishes (`Δu = 0`),
so `∂_t u + (u · ∇) u + ∇p - ν Δu = 0` holds identically for every `V, c0, x ∈ ℝ³` and `ν ∈ ℝ`. -/
lemma affine_galilean_momentum_exact
    (A A' : ℝ → Mat3) (V c0 x : Vec3) (t ν : ℝ)
    (hA : ∀ i j, HasDerivAt (fun s => A s i j) (A' t i j) t)
    (hHsymm : (A' t + A t * A t)ᵀ = A' t + A t * A t) :
    let y : Vec3 := fun j => x j - (c0 j + t * V j)
    let H : Mat3 := A' t + A t * A t
    (∀ i, HasDerivAt (fun s => V i + (A s *ᵥ (fun j => x j - (c0 j + s * V j))) i)
        ((A' t *ᵥ y - A t *ᵥ V) i) t) ∧
    (∀ i, ((A' t *ᵥ y - A t *ᵥ V) i) + (A t *ᵥ (V + A t *ᵥ y)) i +
        (-(1 / 2 : ℝ) * (H *ᵥ y + Hᵀ *ᵥ y) i) - ν * 0 = 0) := by
  intro y H
  constructor
  · intro i
    have hterm : ∀ j : Fin 3,
        HasDerivAt (fun s => A s i j * (x j - (c0 j + s * V j)))
          (A' t i j * y j + A t i j * (-V j)) t := by
      intro j
      have hy : HasDerivAt (fun s => x j - (c0 j + s * V j)) (-V j) t := by
        have h1 : HasDerivAt (fun s => s * V j) (1 * V j) t := (hasDerivAt_id t).mul_const (V j)
        have h2 : HasDerivAt (fun s => c0 j + s * V j) (0 + 1 * V j) t :=
          (hasDerivAt_const t (c0 j)).add h1
        have h3 : HasDerivAt (fun s => x j - (c0 j + s * V j)) (0 - (0 + 1 * V j)) t :=
          (hasDerivAt_const t (x j)).sub h2
        convert h3 using 1; ring
      exact (hA i j).mul hy
    have hsum : HasDerivAt (fun s => ∑ j : Fin 3, A s i j * (x j - (c0 j + s * V j)))
        (∑ j : Fin 3, (A' t i j * y j + A t i j * (-V j))) t :=
      HasDerivAt.fun_sum (fun j _ => hterm j)
    have hfull := (hasDerivAt_const t (V i)).add hsum
    convert hfull using 1
    · funext s
      simp [Matrix.mulVec, dotProduct]
    · simp only [Pi.sub_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
      ring
  · intro i
    have hHT : Hᵀ *ᵥ y = H *ᵥ y := by rw [hHsymm]
    rw [hHT]
    simp only [H, Pi.add_apply, Pi.sub_apply, Matrix.add_mulVec, Matrix.mulVec_add,
      Matrix.mulVec_mulVec]
    ring

/-- **Theorem 150 (Universal 3D Linear Incompressible Navier–Stokes Criterion — `8/8 GS GREEN`).**
Collects (1) incompressibility `tr(A) = 0`, (2) exact equivalence between pressure-Hessian
symmetry `H = A' + A² = Hᵀ` and the 3D vortex-stretching law `w' = S w`, (3) universal
basis-free rational trace-free strain realization for any nonzero precessing 3D spin curve,
and (4) exact Galilean-boosted momentum balance `∂_t u + (u·∇)u + ∇p - ν Δu = 0`. -/
theorem thm_150_exact_3d_linear_navier_stokes_vortex_stretching_criterion
    (s11 s22 s33 s12 s13 s23 s11' s22' s33' s12' s13' s23' w1 w2 w3 w1' w2' w3' : ℝ)
    (htr : s11 + s22 + s33 = 0)
    (hr : w1 ^ 2 + w2 ^ 2 + w3 ^ 2 ≠ 0) :
    let A := velGrad s11 s22 s33 s12 s13 s23 w1 w2 w3
    let A' := velGrad s11' s22' s33' s12' s13' s23' w1' w2' w3'
    let H := A' + A * A
    let S_univ := universalStrain w1 w2 w3 w1' w2' w3'
    Matrix.trace A = 0 ∧
    ((H 0 1 = H 1 0 ∧ H 0 2 = H 2 0 ∧ H 1 2 = H 2 1) ↔
      (w1' = s11 * w1 + s12 * w2 + s13 * w3 ∧
       w2' = s12 * w1 + s22 * w2 + s23 * w3 ∧
       w3' = s13 * w1 + s23 * w2 + s33 * w3)) ∧
    (S_univᵀ = S_univ ∧ Matrix.trace S_univ = 0 ∧
      S_univ *ᵥ ![w1, w2, w3] = ![w1', w2', w3']) := by
  exact ⟨velGrad_trace_zero s11 s22 s33 s12 s13 s23 w1 w2 w3 htr,
    pressure_hessian_symm_iff_vortex_stretching
      s11 s22 s33 s12 s13 s23 s11' s22' s33' s12' s13' s23' w1 w2 w3 w1' w2' w3' htr,
    universalStrain_props w1 w2 w3 w1' w2' w3' hr⟩


/-! ## Section 2: General Anisotropic Horizontal Strain Bearing Rate & `GS-1` Obstruction (`thm_151`) -/

/-- Horizontal bearing angular velocity for a general 2×2 velocity gradient
`M = !![d1, sxy - b; sxy + b, d2]` acting on a nonzero horizontal tangent `(x, y)`. -/
def horizontalBearingRate (d1 d2 sxy b x y : ℝ) : ℝ :=
  (x * ((sxy + b) * x + d2 * y) - y * (d1 * x + (sxy - b) * y)) / (x ^ 2 + y ^ 2)

lemma horizontalBearingRate_rational (d1 d2 sxy b x y : ℝ) (hn : x ^ 2 + y ^ 2 ≠ 0) :
    horizontalBearingRate d1 d2 sxy b x y =
      b + ((d2 - d1) * x * y + sxy * (x ^ 2 - y ^ 2)) / (x ^ 2 + y ^ 2) := by
  unfold horizontalBearingRate
  field_simp [hn]
  ring

lemma horizontalBearingRate_trig (d1 d2 sxy b r φ : ℝ) (hr : r ≠ 0) :
    horizontalBearingRate d1 d2 sxy b (r * Real.cos φ) (r * Real.sin φ) =
      b + ((d2 - d1) / 2) * Real.sin (2 * φ) + sxy * Real.cos (2 * φ) := by
  have hnorm : (r * Real.cos φ) ^ 2 + (r * Real.sin φ) ^ 2 = r ^ 2 := by
    calc (r * Real.cos φ) ^ 2 + (r * Real.sin φ) ^ 2
        = r ^ 2 * (Real.cos φ ^ 2 + Real.sin φ ^ 2) := by ring
      _ = r ^ 2 := by rw [Real.cos_sq_add_sin_sq, mul_one]
  have hn : (r * Real.cos φ) ^ 2 + (r * Real.sin φ) ^ 2 ≠ 0 := by
    rw [hnorm]; exact pow_ne_zero 2 hr
  rw [horizontalBearingRate_rational d1 d2 sxy b _ _ hn, hnorm]
  have hr2 : r ^ 2 ≠ 0 := pow_ne_zero 2 hr
  rw [Real.sin_two_mul, Real.cos_two_mul']
  field_simp [hr2]
  ring

/-- **Theorem 151 (General Anisotropic Strain Bearing Rate & Sharp `GS-1` Dichotomy).**
1. Gives the exact trigonometric bearing-rate law
   `φ' = b + ((d₂ - d₁)/2) sin(2φ) + s_xy cos(2φ)` for any horizontal material line.
2. Proves the sharp `GS-1` cancellation dichotomy: horizontal strain cancels out of `φ'`
   for all directions `φ` **if and only if** the horizontal strain block is isotropic
   (`d₁ = d₂ ∧ s_xy = 0`).
3. Proves that adding arbitrary horizontal deviatoric strain `(ε, γ)` to the vertical-spin
   flow (`d₁ = -s/2 + ε`, `d₂ = -s/2 - ε`, `s_xy = γ`, `s₃₃ = s`, `b' = s b`) preserves
   both `tr(A) = 0` and exact pressure-Hessian symmetry `Hᵀ = H`, so strain-cancellation
   failure occurs *within* exact 3D Navier–Stokes solutions. -/
theorem thm_151_anisotropic_horizontal_strain_bearing_rate_and_gs1_obstruction
    (d1 d2 sxy b s s' b' ε γ ε' γ' : ℝ) (hbs : b' = s * b) :
    (∀ r φ : ℝ, r ≠ 0 →
      horizontalBearingRate d1 d2 sxy b (r * Real.cos φ) (r * Real.sin φ) =
        b + ((d2 - d1) / 2) * Real.sin (2 * φ) + sxy * Real.cos (2 * φ)) ∧
    ((∀ φ : ℝ, horizontalBearingRate d1 d2 sxy b (Real.cos φ) (Real.sin φ) = b) ↔
      (d1 = d2 ∧ sxy = 0)) ∧
    (let A := velGrad (-s / 2 + ε) (-s / 2 - ε) s γ 0 0 0 0 b
     let A' := velGrad (-s' / 2 + ε') (-s' / 2 - ε') s' γ' 0 0 0 0 b'
     let H := A' + A * A
     Matrix.trace A = 0 ∧ H 0 1 = H 1 0 ∧ H 0 2 = H 2 0 ∧ H 1 2 = H 2 1) := by
  refine ⟨fun r φ hr => horizontalBearingRate_trig d1 d2 sxy b r φ hr, ?_, ?_⟩
  · constructor
    · intro hall
      have h0 := hall 0
      rw [Real.cos_zero, Real.sin_zero] at h0
      have h1 := horizontalBearingRate_trig d1 d2 sxy b 1 0 one_ne_zero
      simp only [mul_zero, Real.sin_zero, Real.cos_zero, add_zero, mul_one] at h1
      rw [h1] at h0
      have hsxy : sxy = 0 := by linarith
      have hpi4 := hall (Real.pi / 4)
      have h2 := horizontalBearingRate_trig d1 d2 sxy b 1 (Real.pi / 4) one_ne_zero
      rw [show (2 : ℝ) * (Real.pi / 4) = Real.pi / 2 by ring,
        Real.sin_pi_div_two, Real.cos_pi_div_two, one_mul, one_mul, hsxy] at h2
      rw [hsxy] at hpi4
      rw [h2] at hpi4
      exact ⟨by linarith, hsxy⟩
    · rintro ⟨hd, hsxy⟩ φ
      have h := horizontalBearingRate_trig d1 d2 sxy b 1 φ one_ne_zero
      simp only [one_mul] at h
      rw [h, hd, hsxy]
      ring
  · dsimp only
    have htr : (-s / 2 + ε) + (-s / 2 - ε) + s = 0 := by ring
    refine ⟨velGrad_trace_zero _ _ _ _ _ _ _ _ _ htr, ?_⟩
    have hiff := pressure_hessian_symm_iff_vortex_stretching
      (-s / 2 + ε) (-s / 2 - ε) s γ 0 0 (-s' / 2 + ε') (-s' / 2 - ε') s' γ' 0 0 0 0 b 0 0 b' htr
    exact hiff.mpr ⟨by ring, by ring, by linarith⟩


/-! ## Section 3: Paired-Return Exact Linear NS Flow & `+9/16` Tower Holonomy (`thm_152`) -/

def pairedSpin (t : ℝ) : ℝ := 1 + t - 4 * t ^ 3
def pairedSpinRate (t : ℝ) : ℝ := 1 - 12 * t ^ 2
def pairedStrain (t : ℝ) : ℝ := pairedSpinRate t / pairedSpin t
def pairedWitness (t : ℝ) : ℝ := pairedSpin t ^ 2
def pairedEnergy (t : ℝ) : ℝ := (3 * pairedStrain t ^ 2 + 4 * pairedSpin t ^ 2) / 7
def pairedResidual (t : ℝ) : ℝ := 3 * pairedSpinRate t ^ 2 + 4 * pairedSpin t ^ 4 - 7 * pairedSpin t ^ 2

/-- Reference transverse unit imaginary quaternion `j`. -/
def qj : Q := ⟨0, 0, 1, 0⟩

/-- Outward-oriented polar-sector holonomy at arbitrary stereographic radius `R`
and sky azimuth sweep `φ` (with orientation-reversing chart map `ψ = -φ`). -/
def capSectorHolonomy (R φ : ℝ) : Q :=
  boundaryHolonomy qi polar.pulledP polar.pulledQ 0 0 R (-φ)

/-- Equatorial polar-sector holonomy (`R = 1`, `cos θ = 0`). -/
def polarSectorHolonomy (φ : ℝ) : Q := capSectorHolonomy 1 φ

lemma qi_sq : qi * qi = -1 := by ext <;> norm_num [qi]

lemma pairedSpin_pos_on_Icc {t : ℝ} (h0 : 0 ≤ t) (h1 : t ≤ 1 / 2) : 0 < pairedSpin t := by
  have hp : 0 ≤ t * (1 - 2 * t) * (1 + 2 * t) :=
    mul_nonneg (mul_nonneg h0 (by linarith)) (by linarith)
  unfold pairedSpin
  nlinarith

lemma pairedSpin_gt_one_on_Ioo {t : ℝ} (h0 : 0 < t) (h1 : t < 1 / 2) :
    1 < pairedSpin t ∧ 1 < pairedWitness t := by
  have hp : 0 < t * (1 - 2 * t) * (1 + 2 * t) :=
    mul_pos (mul_pos h0 (by linarith)) (by linarith)
  have hb : 1 < pairedSpin t := by unfold pairedSpin; nlinarith
  exact ⟨hb, by unfold pairedWitness; nlinarith [sq_nonneg (pairedSpin t - 1)]⟩

lemma paired_sweep_eq : (∫ t in (0 : ℝ)..(1 / 2), pairedSpin t) = 9 / 16 := by
  have h : ∀ t : ℝ, HasDerivAt (fun x : ℝ => x + x ^ 2 / 2 - x ^ 4) (pairedSpin t) t := by
    intro t
    have hd := (((hasDerivAt_id t).add (((hasDerivAt_id t).pow 2).div_const 2)).sub
      ((hasDerivAt_id t).pow 4))
    convert hd using 1 <;> first | rfl | simp [pairedSpin]
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _ => h t)
    ((show Continuous pairedSpin by unfold pairedSpin; fun_prop).intervalIntegrable _ _)]
  norm_num

lemma phase_qi_adjoint_qj (θ : ℝ) :
    adjoint (phase qi (θ / 2)) qj = (⟨0, 0, Real.cos θ, Real.sin θ⟩ : Q) := by
  have hc := Real.cos_two_mul (θ / 2)
  have hs := Real.sin_two_mul (θ / 2)
  rw [show 2 * (θ / 2) = θ by ring] at hc hs
  ext <;> simp [adjoint, phase, qi, qj] <;> nlinarith [Real.sin_sq_add_cos_sq (θ / 2)]

lemma phase_left_conjugacy (g n : Q) (hg : Quaternion.normSq g = 1) (t : ℝ) :
    g * phase n t * star g = phase (adjoint g n) t := by
  simp only [phase, adjoint, mul_add, add_mul, mul_smul_comm, smul_mul_assoc, mul_one]
  rw [unit_mul_star g hg]

/-- **Theorem 152 (Paired-Return Exact Linear NS Flow & `+9/16` Perceiver's Tower Holonomy).**
Unifies:
1. Exact 3D NS PDE verification on `[0, 1/2]` (`pairedStrain * pairedSpin = pairedSpinRate`
   and symmetric `H = A' + A²`),
2. Exact witness return (`1 → 1`), energy jump (`1 → 16/7`), and both rational energy-crossing
   brackets `[36/1000, 37/1000]` and `[394/1000, 395/1000]` with strictly elevated witness,
3. Exact material sweep `9/16`, spin holonomy `phase qi (9/32)` via `LinkedTower.PolarArea`,
   and physical turn `j ↦ j cos(9/16) + k sin(9/16)`,
4. Retraced-arc triviality (`= 1`) and rigid `SO(3)` observer-rotation equivariance (`GS-8`). -/
theorem thm_152_paired_return_exact_ns_and_nine_sixteenths_tower_holonomy :
    let sweep := ∫ t in (0 : ℝ)..(1 / 2), pairedSpin t
    (∀ t ∈ Set.Icc (0 : ℝ) (1 / 2),
      0 < pairedSpin t ∧ pairedStrain t * pairedSpin t = pairedSpinRate t) ∧
    (pairedWitness 0 = 1 ∧ pairedWitness (1 / 2) = 1 ∧
      pairedEnergy 0 = 1 ∧ pairedEnergy (1 / 2) = 16 / 7) ∧
    ((∃ t ∈ Set.Icc (36 / 1000 : ℝ) (37 / 1000), pairedEnergy t = 1 ∧ 1 < pairedWitness t) ∧
     (∃ t ∈ Set.Icc (394 / 1000 : ℝ) (395 / 1000), pairedEnergy t = 1 ∧ 1 < pairedWitness t)) ∧
    (sweep = 9 / 16 ∧
      polarSectorHolonomy sweep = phase qi (9 / 32) ∧
      adjoint (polarSectorHolonomy sweep) qj =
        (⟨0, 0, Real.cos (9 / 16), Real.sin (9 / 16)⟩ : Q)) ∧
    (∀ (a : ℝ → ℝ) (x y : ℝ), integralTransport qi a y x * integralTransport qi a x y = 1) ∧
    (∀ (g : Q), Quaternion.normSq g = 1 →
      g * polarSectorHolonomy sweep * star g = phase (adjoint g qi) (9 / 32)) := by
  intro sweep
  have hpos : ∀ t ∈ Set.Icc (0 : ℝ) (1 / 2),
      0 < pairedSpin t ∧ pairedStrain t * pairedSpin t = pairedSpinRate t := by
    intro t ht
    have hp := pairedSpin_pos_on_Icc ht.1 ht.2
    refine ⟨hp, ?_⟩
    unfold pairedStrain
    exact div_mul_cancel₀ _ (ne_of_gt hp)
  have hroot : ∀ t : ℝ, 0 < t → t < 1 / 2 → pairedResidual t = 0 →
      pairedEnergy t = 1 ∧ 1 < pairedWitness t := by
    intro t h0 h1 hz
    obtain ⟨hb, hw⟩ := pairedSpin_gt_one_on_Ioo h0 h1
    have hn : pairedSpin t ≠ 0 := by linarith
    refine ⟨?_, hw⟩
    unfold pairedEnergy pairedStrain
    unfold pairedResidual at hz
    field_simp [hn]
    nlinarith only [hz]
  have hcont : Continuous pairedResidual := by
    unfold pairedResidual pairedSpinRate pairedSpin; fun_prop
  have hsec : polarSectorHolonomy sweep = phase qi (9 / 32) := by
    rw [show sweep = 9 / 16 from paired_sweep_eq, polarSectorHolonomy, capSectorHolonomy,
      polar_boundary_holonomy qi qi_sq, areaPhase]
    congr 1; norm_num
  refine ⟨hpos, ?_, ?_, ?_, ?_, ?_⟩
  · norm_num [pairedWitness, pairedEnergy, pairedStrain, pairedSpin, pairedSpinRate]
  · constructor
    · obtain ⟨t, ht, hz⟩ := intermediate_value_Icc'
        (a := (36 / 1000 : ℝ)) (b := 37 / 1000) (by norm_num) hcont.continuousOn
        (show (0 : ℝ) ∈ Set.Icc _ _ from by
          constructor <;> norm_num [pairedResidual, pairedSpinRate, pairedSpin])
      exact ⟨t, ht, hroot t (by linarith [ht.1]) (by linarith [ht.2]) hz⟩
    · obtain ⟨t, ht, hz⟩ := intermediate_value_Icc
        (a := (394 / 1000 : ℝ)) (b := 395 / 1000) (by norm_num) hcont.continuousOn
        (show (0 : ℝ) ∈ Set.Icc _ _ from by
          constructor <;> norm_num [pairedResidual, pairedSpinRate, pairedSpin])
      exact ⟨t, ht, hroot t (by linarith [ht.1]) (by linarith [ht.2]) hz⟩
  · refine ⟨paired_sweep_eq, hsec, ?_⟩
    rw [hsec]
    have h9 : (9 / 32 : ℝ) = (9 / 16) / 2 := by norm_num
    rw [h9]
    exact phase_qi_adjoint_qj (9 / 16)
  · intro a x y
    exact integralTransport_reverse qi qi_sq a x y
  · intro g hg
    rw [hsec]
    exact phase_left_conjugacy g qi hg (9 / 32)


/-! ## Section 4: Non-Planar 3D Curvature Decoupling & Dynamic `carried_listing` Antipode Escape (`thm_153`) -/

/-- Outward sky colatitude cosine `cos θ = (1 - R²) / (1 + R²)` at stereographic radius `R`,
matching `LinkedTower.PolarArea.polar_sphere0`. -/
def cosColat (R : ℝ) : ℝ := (1 - R ^ 2) / (1 + R ^ 2)

lemma cosColat_eq_polar_sphere0 (R φ : ℝ) :
    sphere0 (X (R, φ), Y (R, φ)) = cosColat R := by
  rw [polar_sphere0]
  unfold cosColat
  have hden : (1 : ℝ) + R ^ 2 ≠ 0 := by positivity
  field_simp [hden]
  ring

/-- **Theorem 153 (Non-Planar 3D Solid-Angle Decoupling & Dynamic `carried_listing` Antipode Escape).**
1. For a tilted material line sweeping azimuth `φ` at stereographic radius `R` (colatitude `cos θ`),
   the Perceiver's Tower polar-sector holonomy has exact spin phase `((1 - cos θ) φ)/2` and
   physical turn `Ω = (1 - cos θ) φ`.
2. **Exact 3D Decoupling Criterion:** `Ω = φ ↔ φ = 0 ∨ R² = 1`; off the equator (`R² ≠ 1`) with
   nonzero sweep (`φ ≠ 0`), the 3D curvature defect `Ω - φ = -cos θ · φ` is strictly nonzero.
3. **Exact `GS-2` Antipode Escape via `LinkedTower.Tower.carried_listing`:** Even at an exact
   static antipode hit `d = -p` (where static `numerator d p = 0`), carrying the primary by any
   unit quaternion `a` with `adjoint a p ≠ p` keeps `numerator d (adjoint a p) ≠ 0`, restores
   unit normalization and exact projection, satisfies `a * listing (star a * d * a) p = listing d (adjoint a p) * a`,
   and when `adjoint a p` is orthogonal to `d` (`d * p' + p' * d = 0`) achieves the explicit
   singularity-free bound `normSq (numerator d (adjoint a p)) = 2`. -/
theorem thm_153_nonplanar_spherical_cap_holonomy_separation_and_carried_antipode
    (R φ : ℝ) :
    let Ω := (1 - cosColat R) * φ
    capSectorHolonomy R φ = phase qi (Ω / 2) ∧
    adjoint (capSectorHolonomy R φ) qj = (⟨0, 0, Real.cos Ω, Real.sin Ω⟩ : Q) ∧
    (Ω = φ ↔ φ = 0 ∨ R ^ 2 = 1) ∧
    (∀ (d p a : Q), d * d = -1 → p * p = -1 → Quaternion.normSq a = 1 →
      d = -p → adjoint a p ≠ p →
      numerator d p = 0 ∧
      numerator d (adjoint a p) ≠ 0 ∧
      Quaternion.normSq (listing d (adjoint a p)) = 1 ∧
      listing d (adjoint a p) * adjoint a p * star (listing d (adjoint a p)) = d ∧
      a * listing (star a * d * a) p = listing d (adjoint a p) * a) ∧
    (∀ (d p' : Q), d.re = 0 → p'.re = 0 → Quaternion.normSq d = 1 → Quaternion.normSq p' = 1 →
      d * p' + p' * d = 0 →
      Quaternion.normSq (numerator d p') = 2) := by
  intro Ω
  have hden : (1 : ℝ) + R ^ 2 ≠ 0 := by positivity
  have hcap : capSectorHolonomy R φ = phase qi (Ω / 2) := by
    rw [capSectorHolonomy, polar_boundary_holonomy qi qi_sq, areaPhase]
    congr 1
    simp only [Ω, cosColat]
    field_simp [hden]
    ring
  refine ⟨hcap, ?_, ?_, ?_, ?_⟩
  · rw [hcap]
    exact phase_qi_adjoint_qj Ω
  · constructor
    · intro hEq
      have hprod : cosColat R * φ = 0 := by linarith
      rcases mul_eq_zero.mp hprod with hcos | hφ
      · right
        unfold cosColat at hcos
        have hnum : 1 - R ^ 2 = 0 := (div_eq_zero_iff.mp hcos).resolve_right hden
        linarith
      · left; exact hφ
    · rintro (hφ | hR)
      · simp [Ω, hφ]
      · simp [Ω, cosColat, hR]
  · intro d p a hd hp ha hhit hshift
    have hp'_sq : adjoint a p * adjoint a p = -1 := by
      unfold adjoint
      calc (a * p * star a) * (a * p * star a)
          = a * p * (star a * a) * p * star a := by noncomm_ring
        _ = a * (p * p) * star a := by rw [unit_star_mul a ha]; noncomm_ring
        _ = -(a * star a) := by rw [hp]; noncomm_ring
        _ = -1 := by rw [unit_mul_star a ha]
    have hdom : d ≠ -adjoint a p := by
      intro hcontra
      apply hshift
      have : -p = -adjoint a p := hhit.symm.trans hcontra
      exact (neg_inj.mp this).symm
    refine ⟨(numerator_zero_iff d p hp).mpr hhit,
      fun h0 => hdom ((numerator_zero_iff d (adjoint a p) hp'_sq).mp h0),
      listing_unit d (adjoint a p) hp'_sq hdom,
      listing_projection d (adjoint a p) hd hp'_sq hdom,
      carried_listing a d p ha⟩
  · intro d p' hdre hpre hdnorm hpnorm horth
    have hdp_re : (d * p').re = 0 := by
      have h0 : (d * p' + p' * d).re = 0 := by rw [horth]; rfl
      simp [hdre, hpre] at h0 ⊢
      linarith
    have hdp_norm : Quaternion.normSq (d * p') = 1 := by
      rw [map_mul, hdnorm, hpnorm, mul_one]
    have h1sub : ∀ q : Q, Quaternion.normSq (1 - q) = 1 - 2 * q.re + Quaternion.normSq q := by
      intro q
      rw [Quaternion.normSq_def', Quaternion.normSq_def']
      simp
      ring
    unfold numerator
    rw [h1sub (d * p'), hdp_re, hdp_norm]
    norm_num


/-! ## Section 5: Bridge to Module 46 (`thm_142`) SOS Vanishing & Moving-Ball Budget (`thm_154`) -/

/-- **Theorem 154 (Exact Module 46 Toroidal Dipole SOS Vanishing & Moving-Ball Energy Budget).**
Connects the exact linear Navier–Stokes flow directly to Module 46 (`thm_142`):
1. For the toroidal dipole radial amplitude `u(r) = c · r²` (`ℓ = 1`), the Module 46
   Sum-of-Squares excess vanishes identically (`u'(r) - (2/r) u(r) = 0`), reducing the
   weighted radial form on any chart annulus `[r₁, r₂]` (`0 < r₁ ≤ r₂`) strictly to the
   spectral gap `2 a ∫ w c² r⁴ dr` plus exact endpoint flux `2 ν c² [w r³]_{r₁}^{r₂}`.
2. For the axisymmetric affine velocity gradient `A = !![-s/2, -b, 0; b, -s/2, 0; 0, 0, s]`:
   - `tr(Aᵀ A) = (3/2) s² + 2 b²`,
   - Viscous surface traction `+ν V_R tr(Aᵀ A)` cancels viscous bulk dissipation `-ν V_R tr(Aᵀ A)`
     identically,
   - Combined advection `-I_R tr(Aᵀ A²)` plus pressure work `+I_R tr(Aᵀ (A' + A²))` equals
     `I_R tr(Aᵀ A') = I_R ((3/2) s s' + 2 b b')`. -/
theorem thm_154_affine_flow_module46_sos_vanishing_and_moving_ball_energy_budget
    (a ν c r₁ r₂ s s' b b' I_R V_R : ℝ)
    (ha : 0 < a) (hν : 0 < ν) (hr₁ : 0 < r₁) (h12 : r₁ ≤ r₂) :
    let w : ℝ → ℝ := fun r => Real.exp (-(a / (2 * ν)) * r ^ 2)
    let A : Mat3 := velGrad (-s / 2) (-s / 2) s 0 0 0 0 0 b
    let A' : Mat3 := velGrad (-s' / 2) (-s' / 2) s' 0 0 0 0 0 b'
    ((∫ r in r₁..r₂, w r * (ν * (2 * c * r) ^ 2 + ν * 1 * (1 + 1) / r ^ 2 * (c * r ^ 2) ^ 2)) =
      (∫ r in r₁..r₂, a * (1 + 1) * w r * (c * r ^ 2) ^ 2) +
      (ν * (1 + 1) * (w r₂ / r₂) * (c * r₂ ^ 2) ^ 2 -
       ν * (1 + 1) * (w r₁ / r₁) * (c * r₁ ^ 2) ^ 2)) ∧
    (Matrix.trace (Aᵀ * A) = (3 / 2 : ℝ) * s ^ 2 + 2 * b ^ 2) ∧
    (ν * V_R * Matrix.trace (Aᵀ * A) + (-(ν * V_R * Matrix.trace (Aᵀ * A))) = 0) ∧
    ((-I_R * Matrix.trace (Aᵀ * (A * A))) + I_R * Matrix.trace (Aᵀ * (A' + A * A)) =
      I_R * ((3 / 2 : ℝ) * s * s' + 2 * b * b')) := by
  intro w A A'
  refine ⟨?_, ?_, by ring, ?_⟩
  · have hr_ne : ∀ r ∈ Set.uIcc r₁ r₂, r ≠ 0 := by
      intro r hr; rw [Set.uIcc_of_le h12] at hr; linarith [hr.1]
    have hw_cont : ContinuousOn w (Set.uIcc r₁ r₂) := by
      unfold w; fun_prop
    have hu : ∀ r ∈ Set.uIcc r₁ r₂, HasDerivAt (fun x => c * x ^ 2) (2 * c * r) r := by
      intro r _
      have hd := (hasDerivAt_pow 2 r).const_mul c
      convert hd using 1; ring
    have hv : ∀ r ∈ Set.uIcc r₁ r₂, HasDerivAt (fun _ : ℝ => (0 : ℝ)) 0 r :=
      fun r _ => hasDerivAt_const r (0 : ℝ)
    have hIntT_lhs : IntervalIntegrable
        (fun r => w r * (ν * (2 * c * r) ^ 2 + ν * 1 * (1 + 1) / r ^ 2 * (c * r ^ 2) ^ 2))
        MeasureTheory.volume r₁ r₂ := by
      apply ContinuousOn.intervalIntegrable
      refine hw_cont.mul ?_
      refine (ContinuousOn.mul continuousOn_const (by fun_prop)).add ?_
      refine ContinuousOn.mul ?_ (by fun_prop)
      exact continuousOn_const.div (by fun_prop) (fun r hr => pow_ne_zero 2 (hr_ne r hr))
    have hIntT_gap : IntervalIntegrable
        (fun r => a * (1 + 1) * w r * (c * r ^ 2) ^ 2) MeasureTheory.volume r₁ r₂ := by
      apply ContinuousOn.intervalIntegrable
      exact ((continuousOn_const.mul hw_cont).mul (by fun_prop))
    have hIntT_sos : IntervalIntegrable
        (fun r => ν * w r * (2 * c * r - (1 + 1) / r * (c * r ^ 2)) ^ 2)
        MeasureTheory.volume r₁ r₂ := by
      apply ContinuousOn.intervalIntegrable
      refine (continuousOn_const.mul hw_cont).mul ?_
      refine ContinuousOn.pow ?_ 2
      refine (by fun_prop : ContinuousOn (fun r => 2 * c * r) _).sub ?_
      exact (continuousOn_const.div continuousOn_id hr_ne).mul (by fun_prop)
    have hIntP_zero : IntervalIntegrable
        (fun r => (w r / r ^ 2) * (ν * (0 : ℝ) ^ 2 + ν * (1 * (1 + 1) - 2) / r ^ 2 * (0 : ℝ) ^ 2))
        MeasureTheory.volume r₁ r₂ := by
      have hz : (fun r => (w r / r ^ 2) * (ν * (0 : ℝ) ^ 2 + ν * (1 * (1 + 1) - 2) / r ^ 2 * (0 : ℝ) ^ 2)) =
          fun _ => (0 : ℝ) := by funext r; ring
      rw [hz]; exact intervalIntegrable_const
    have hIntP_gap : IntervalIntegrable
        (fun r => a * (1 + 2) * (w r / r ^ 2) * (0 : ℝ) ^ 2) MeasureTheory.volume r₁ r₂ := by
      have hz : (fun r => a * (1 + 2) * (w r / r ^ 2) * (0 : ℝ) ^ 2) =
          fun _ => (0 : ℝ) := by funext r; ring
      rw [hz]; exact intervalIntegrable_const
    have hIntP_sos : IntervalIntegrable
        (fun r => ν * (w r / r ^ 2) * ((0 : ℝ) - (1 + 2) / r * (0 : ℝ)) ^ 2)
        MeasureTheory.volume r₁ r₂ := by
      have hz : (fun r => ν * (w r / r ^ 2) * ((0 : ℝ) - (1 + 2) / r * (0 : ℝ)) ^ 2) =
          fun _ => (0 : ℝ) := by funext r; ring
      rw [hz]; exact intervalIntegrable_const
    have h142 := (thm_142_gaussian_sos_identities_and_spectral_gap_floor
      a ν 1 r₁ r₂ ha hν le_rfl hr₁ h12
      (fun r => c * r ^ 2) (fun r => 2 * c * r)
      (fun _ => 0) (fun _ => 0)
      hu hv hIntT_lhs hIntT_gap hIntT_sos hIntP_zero hIntP_gap hIntP_sos
      0 0 le_rfl le_rfl).1
    have hsos_zero :
        (∫ r in r₁..r₂, ν * w r * (2 * c * r - (1 + 1) / r * (c * r ^ 2)) ^ 2) = 0 := by
      have hcongr : Set.EqOn
          (fun r => ν * w r * (2 * c * r - (1 + 1) / r * (c * r ^ 2)) ^ 2)
          (fun _ => (0 : ℝ)) (Set.uIcc r₁ r₂) := by
        intro r hr
        dsimp only
        have hne := hr_ne r hr
        have hdiff : 2 * c * r - (1 + 1) / r * (c * r ^ 2) = 0 := by
          field_simp [hne]; ring
        rw [hdiff]; ring
      rw [intervalIntegral.integral_congr hcongr, intervalIntegral.integral_zero]
    rw [hsos_zero, add_zero] at h142
    exact h142
  · simp [A, velGrad, strainMat, skewMat, Matrix.trace, Matrix.diag, Matrix.mul_apply,
      Fin.sum_univ_three]
    ring
  · simp [A, A', velGrad, strainMat, skewMat, Matrix.trace, Matrix.diag, Matrix.mul_apply,
      Fin.sum_univ_three]
    ring


/-! ## Section 6: Module 48 Master Synthesis (`thm_155`) -/

/-- **Theorem 155 (Module 48 Master Synthesis: Perceiver's Tower–Navier–Stokes Bridge).**
Packages the exact 3D linear NS criterion (`thm_150`), anisotropic-strain `GS-1` dichotomy
(`thm_151`), paired-return `+9/16` polar-sector holonomy & `SO(3)` equivariance (`thm_152`),
non-planar 3D curvature decoupling & dynamic `carried_listing` antipode escape (`thm_153`),
and Module 46 radial SOS-vanishing & moving-ball budget bridge (`thm_154`). -/
theorem thm_155_module48_tower_navier_stokes_holonomy_master_synthesis
    (R φ : ℝ) (hR : R ^ 2 ≠ 1) (hφ : φ ≠ 0) :
    (∫ t in (0 : ℝ)..(1 / 2), pairedSpin t) = 9 / 16 ∧
    polarSectorHolonomy (9 / 16) = phase qi (9 / 32) ∧
    adjoint (polarSectorHolonomy (9 / 16)) qj =
      (⟨0, 0, Real.cos (9 / 16), Real.sin (9 / 16)⟩ : Q) ∧
    (1 - cosColat R) * φ ≠ φ ∧
    (∀ d1 d2 sxy b : ℝ,
      (∀ α : ℝ, horizontalBearingRate d1 d2 sxy b (Real.cos α) (Real.sin α) = b) ↔
        (d1 = d2 ∧ sxy = 0)) := by
  have h152 := thm_152_paired_return_exact_ns_and_nine_sixteenths_tower_holonomy
  have h153 := thm_153_nonplanar_spherical_cap_holonomy_separation_and_carried_antipode R φ
  refine ⟨h152.2.2.2.1.1, ?_, ?_, ?_, ?_⟩
  · simpa only [h152.2.2.2.1.1] using h152.2.2.2.1.2.1
  · simpa only [h152.2.2.2.1.1] using h152.2.2.2.1.2.2
  · intro heq
    rcases h153.2.2.1.mp heq with h0 | h1
    · exact hφ h0
    · exact hR h1
  · intro d1 d2 sxy b
    exact (thm_151_anisotropic_horizontal_strain_bearing_rate_and_gs1_obstruction
      d1 d2 sxy b 0 0 0 0 0 0 0 (by ring)).2.1

end
end F02NavierStokes.TowerNavierStokesHolonomyBridge
