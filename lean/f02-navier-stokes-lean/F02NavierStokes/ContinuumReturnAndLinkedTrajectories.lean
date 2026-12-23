import LinkedTower.Hopf
import LinkedTower.Tower
import F02NavierStokes.LinearAlgebra3D
import Mathlib.Analysis.Calculus.FDeriv.Add
import Mathlib.Analysis.Calculus.FDeriv.Bilinear
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Analysis.InnerProductSpace.Continuous
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FunProp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Module 49: Continuum Annular-Witness Return, Schur–LP Dissipation Barriers & Linked Material Trajectories

Formalizes the continuum return-deadline and linked-trajectory bridge for the
144-seed no-slip Navier–Stokes unit-ball problem and its general chart-local
operator inequalities, strictly adhering to the F02 two-tier `GS-1..GS-8`
discipline:

## Tier 1 — Strictly Chart-Local `8/8 GS-1..GS-8 GREEN` Core
* `thm_156`: Local linked material-ODE trajectory uniqueness and velocity-gradient
  readout equality under purely local inversion equivariance on the visited
  neighborhoods (right-derivative Grönwall uniqueness; zero global section).
* `thm_157`: Local transported-ray determinant factorization
  `4 det(p, x) = z (b n_i + c n_j)` via `LinkedTower.Tower.adjoint`, seed
  calibration (`align_tower_primary_seed`), carried-pole axial decoupling, local
  overlap gauge invariance, rigid 2D frame invariance, and simultaneous two-ray
  overlap / determinant / angle-line perturbation stability (no closing meridian
  or global section).
* `thm_158`: General Hilbert-space Schur-complement weighted-dissipation lower
  bound (`⟪g, M_w g⟫ ≤ (1+δ)‖g_h‖² + yᵀ Q_{δ,A} y` for *any* matrix `A`), exact
  2-variable LP spectral+Schur duality lower bound and optimal-weight
  feasibility, exact 3×3 symmetric arrow-matrix Sylvester PSD criterion,
  Kantorovich convex-inverse chord bound, and no-slip complement-energy
  skew-cancellation identity.

## Tier 2 — Axisymmetric Odd-Inversion No-Slip Unit-Ball `144-Seed` Tier (`GS-1` Stamped)
* `thm_159`: Exact launch-core kinematics (`u₀ = A₀ x`, `div u₀ = 0`,
  `tr(A₀²) = -1/2`), exact Neumann core pressure harmonic decomposition
  `p₀ = r²/12 + h₂ r² P₂ + h₄ r⁴ P₄` (`Δ p₀ = 1/2`), azimuthal second time
  derivative `∂_tt u_φ = -ρ/2 + 2 ∂_ρ p₀`, exact `ℓ = 1` vs `ℓ = 3` angular
  orthogonality `∫_{-1}^1 (1 - μ²)(1 - 5μ²) dμ = 0`, exact ratios
  `W'(0)/W(0) = 2` and `W''(0)/W(0) = 5/3 - 4 h₂`, and rational curvature
  enclosure `2.56548 < W''(0)/W(0) < 2.56581`.
* `thm_160`: Conditional continuum annular-witness return via IVT from both
  total-energy and complement-energy contradictions — instantiating both the
  original restarted deadline (`0 < t_* < 0.347867499`) and our newly certified
  LP-dual Schur-complement deadline (`0 < t_* < 0.248867499`, cutting the
  post-`0.166054999` window by `54.45%`) — together with the stored 7,040-mode
  affine segment uniqueness criterion and dyadic ray angle verification
  (`-0.0382075° < θ < -0.0382065°`, explicitly stamped as numerical-reconstruction
  verification, not continuum PDE).
* `thm_161`: Module 49 Master Synthesis.
-/

namespace F02NavierStokes.ContinuumReturnAndLinkedTrajectories

open scoped Matrix BigOperators NNReal RealInnerProductSpace
open Matrix Set MeasureTheory LinkedTower.Hopf LinkedTower.Tower F02NavierStokes.LinearAlgebra3D

noncomputable section

/-! ## Section 1: Local Linked Material-ODE Trajectory & Readout Equality (`thm_156`, 8/8 GREEN) -/

/-- Purely local inversion equivariance in a neighborhood of one fluid mark
suffices to identify the Fréchet velocity gradient at the opposite mark. -/
lemma opposite_gradient_local {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] (u : E → F) (x : E)
    (A B : E →L[ℝ] F) (atPlus : HasFDerivAt u A x) (atMinus : HasFDerivAt u B (-x))
    (odd : ∀ᶠ y in nhds x, u (-y) = -u y) : B = A := by
  have comp := atMinus.comp x (hasFDerivAt_id x).neg
  have eq : (fun y => -u y) =ᶠ[nhds x] u ∘ (Neg.neg : E → E) := odd.mono (fun _ hy => hy.symm)
  have same := (comp.congr_of_eventuallyEq eq).unique atPlus.neg
  ext y
  simpa using DFunLike.congr_fun same y

/-- Self-contained right-derivative Grönwall uniqueness for paired material ODEs
in any real inner product space (using only local Lipschitz continuity on the
moving visited region and purely local inversion equivariance). -/
lemma paired_ode_uniqueness_inner
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    {T : ℝ} {K : ℝ≥0} {region : ℝ → Set E} {u : ℝ → E → E}
    {plus minus : ℝ → E}
    (lip : ∀ t ∈ Ico 0 T, LipschitzOnWith K (u t) (region t))
    (pcont : ContinuousOn plus (Icc 0 T)) (mcont : ContinuousOn minus (Icc 0 T))
    (pd : ∀ t ∈ Ico 0 T, HasDerivWithinAt plus (u t (plus t)) (Ici t) t)
    (md : ∀ t ∈ Ico 0 T, HasDerivWithinAt minus (u t (minus t)) (Ici t) t)
    (inside : ∀ t ∈ Ico 0 T, minus t ∈ region t ∧ -plus t ∈ region t)
    (seed : minus 0 = -plus 0)
    (odd : ∀ t ∈ Icc 0 T, ∀ᶠ x in nhds (plus t), u t (-x) = -u t x) :
    ∀ t ∈ Icc 0 T, minus t = -plus t := by
  let d : ℝ → E := fun t => minus t + plus t
  let φ : ℝ → ℝ := fun t => Real.exp (-2 * (K : ℝ) * t) * ⟪d t, d t⟫
  have hd_cont : ContinuousOn d (Icc 0 T) := mcont.add pcont
  have hφ_cont : ContinuousOn φ (Icc 0 T) :=
    (Continuous.continuousOn (by fun_prop)).mul (hd_cont.inner hd_cont)
  have hφ_deriv : ∀ t ∈ Ico 0 T,
      HasDerivWithinAt φ
        (Real.exp (-2 * (K : ℝ) * t) *
          (2 * ⟪d t, u t (minus t) - u t (-plus t)⟫ - 2 * (K : ℝ) * ⟪d t, d t⟫))
        (Ici t) t := by
    intro t ht
    have hodd : u t (-plus t) = -u t (plus t) := (odd t ⟨ht.1, ht.2.le⟩).self_of_nhds
    have hdd : HasDerivWithinAt d (u t (minus t) - u t (-plus t)) (Ici t) t := by
      have h := (md t ht).add (pd t ht)
      rwa [show u t (minus t) + u t (plus t) = u t (minus t) - u t (-plus t) by
        rw [hodd, sub_neg_eq_add]] at h
    have hinner : HasDerivWithinAt (fun s => ⟪d s, d s⟫)
        (2 * ⟪d t, u t (minus t) - u t (-plus t)⟫) (Ici t) t := by
      have hbilin := ContinuousLinearMap.hasFDerivWithinAt_of_bilinear (innerSL ℝ)
        (hdd.hasFDerivWithinAt) (hdd.hasFDerivWithinAt)
      have hd1 := hbilin.hasDerivWithinAt
      convert hd1 using 1
      · funext s; rfl
      · simp only [_root_.add_apply, ContinuousLinearMap.precompR_apply,
          ContinuousLinearMap.precompL_apply, ContinuousLinearMap.compL_apply,
          ContinuousLinearMap.comp_apply, ContinuousLinearMap.toSpanSingleton_apply,
          one_smul]
        change 2 * ⟪d t, u t (minus t) - u t (-plus t)⟫ =
          ⟪d t, u t (minus t) - u t (-plus t)⟫ + ⟪u t (minus t) - u t (-plus t), d t⟫
        rw [real_inner_comm (u t (minus t) - u t (-plus t)) (d t)]
        ring
    have hexp : HasDerivWithinAt (fun s => Real.exp (-2 * (K : ℝ) * s))
        (Real.exp (-2 * (K : ℝ) * t) * (-2 * (K : ℝ))) (Ici t) t := by
      have hlin : HasDerivAt (fun s => (-2 * (K : ℝ)) * s) (-2 * (K : ℝ)) t := by
        simpa using (hasDerivAt_id t).const_mul (-2 * (K : ℝ))
      simpa [mul_comm] using (hlin.exp).hasDerivWithinAt
    convert hexp.mul hinner using 1
    ring
  have hφ_nonpos : ∀ t ∈ Ico 0 T,
      Real.exp (-2 * (K : ℝ) * t) *
        (2 * ⟪d t, u t (minus t) - u t (-plus t)⟫ - 2 * (K : ℝ) * ⟪d t, d t⟫) ≤ 0 := by
    intro t ht
    have hlip := (lip t ht).dist_le_mul (minus t) (inside t ht).1 (-plus t) (inside t ht).2
    rw [dist_eq_norm, dist_eq_norm, sub_neg_eq_add] at hlip
    have hcs : ⟪d t, u t (minus t) - u t (-plus t)⟫ ≤
        ‖d t‖ * ‖u t (minus t) - u t (-plus t)‖ := real_inner_le_norm _ _
    have hbound : ⟪d t, u t (minus t) - u t (-plus t)⟫ ≤ (K : ℝ) * ⟪d t, d t⟫ := by
      calc ⟪d t, u t (minus t) - u t (-plus t)⟫
          ≤ ‖d t‖ * ‖u t (minus t) - u t (-plus t)‖ := hcs
        _ ≤ ‖d t‖ * ((K : ℝ) * ‖d t‖) :=
            mul_le_mul_of_nonneg_left hlip (norm_nonneg _)
        _ = (K : ℝ) * (‖d t‖ * ‖d t‖) := by ring
        _ = (K : ℝ) * ⟪d t, d t⟫ := by rw [real_inner_self_eq_norm_mul_norm]
    exact mul_nonpos_of_nonneg_of_nonpos (Real.exp_pos _).le (by linarith)
  have hφ0 : φ 0 ≤ 0 := by
    simp [φ, d, seed]
  intro t ht
  have hle : φ t ≤ 0 :=
    image_le_of_deriv_right_le_deriv_boundary hφ_cont hφ_deriv hφ0
      continuousOn_const (fun s _ => hasDerivWithinAt_const s (Ici s) (0 : ℝ))
      hφ_nonpos ht
  have hnn : 0 ≤ ⟪d t, d t⟫ := real_inner_self_nonneg
  have hzero : ⟪d t, d t⟫ = 0 := by
    have hle0 : ⟪d t, d t⟫ ≤ 0 := by
      nlinarith [Real.exp_pos (-2 * (K : ℝ) * t), hle]
    linarith
  have hd0 : d t = 0 := inner_self_eq_zero.mp hzero
  exact eq_neg_of_add_eq_zero_left hd0

/-- **Theorem 156 (`thm_156`, Chart-Local `8/8 GS-1..GS-8 GREEN`):**
Two separately evolved material trajectories starting at opposite points
`minus 0 = -plus 0` in a locally Lipschitz velocity field on any real inner
product space (e.g. `ℝ³`) satisfying purely local inversion equivariance on
neighborhoods of the visited path stay antipodal (`minus t = -plus t`), carry
identical local velocity gradients (`B t = A t`), and yield identical values
under *any* local gradient-history readout `read` (no global section). -/
theorem thm_156_local_linked_material_ode_trajectory_and_readout_equality
    {E Z : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    {T : ℝ} {K : ℝ≥0} {region : ℝ → Set E} {u : ℝ → E → E}
    {plus minus : ℝ → E} {A B : ℝ → E →L[ℝ] E}
    (lip : ∀ t ∈ Ico 0 T, LipschitzOnWith K (u t) (region t))
    (pcont : ContinuousOn plus (Icc 0 T)) (mcont : ContinuousOn minus (Icc 0 T))
    (pd : ∀ t ∈ Ico 0 T, HasDerivWithinAt plus (u t (plus t)) (Ici t) t)
    (md : ∀ t ∈ Ico 0 T, HasDerivWithinAt minus (u t (minus t)) (Ici t) t)
    (inside : ∀ t ∈ Ico 0 T, minus t ∈ region t ∧ -plus t ∈ region t)
    (seed : minus 0 = -plus 0)
    (odd : ∀ t ∈ Icc 0 T, ∀ᶠ x in nhds (plus t), u t (-x) = -u t x)
    (Ap : ∀ t ∈ Icc 0 T, HasFDerivAt (u t) (A t) (plus t))
    (Bm : ∀ t ∈ Icc 0 T, HasFDerivAt (u t) (B t) (minus t))
    (read : (Icc (0 : ℝ) T → E →L[ℝ] E) → Z) :
    (∀ t ∈ Icc 0 T, minus t = -plus t) ∧
    (∀ t ∈ Icc 0 T, B t = A t) ∧
    read (fun t => A t) = read (fun t => B t) := by
  have paired := paired_ode_uniqueness_inner lip pcont mcont pd md inside seed odd
  have grad_eq : ∀ t ∈ Icc 0 T, B t = A t := by
    intro t ht
    have bm := Bm t ht
    rw [paired t ht] at bm
    exact opposite_gradient_local (u t) (plus t) (A t) (B t) (Ap t ht) bm (odd t ht)
  refine ⟨paired, grad_eq, congrArg read ?_⟩
  funext t
  exact (grad_eq t.1 t.2).symm

/-! ## Section 2: Local Transported-Ray Determinant, Gauge & Perturbation Stability (`thm_157`, 8/8 GREEN) -/

/-- Constant seed calibration aligning Tower `(i, j)` with Cartesian `(k, i)`
without introducing any bundle section. -/
lemma align_tower_primary_seed :
    ∃ g : Q, Quaternion.normSq g = 1 ∧ adjoint g qi = qk ∧
      adjoint g qj = qi ∧
      ∀ r : Q, direction (r * g) = adjoint r qk := by
  let g : Q := ⟨1 / 2, -1 / 2, -1 / 2, -1 / 2⟩
  have haxis : adjoint g qi = qk := by
    ext <;> norm_num [g, adjoint, qi, qk]
  refine ⟨g, ?_, haxis, ?_, ?_⟩
  · norm_num [g, Quaternion.normSq_def']
  · ext <;> norm_num [g, adjoint, qj, qi]
  · intro r
    rw [← haxis]
    simp [direction, adjoint, star_mul, mul_assoc]

/-- Axial polar spin `q = w + z k` leaves the carried pole `adjoint h qk`
fixed while rotating the transverse arrow by `(w² - z², 2wz)`. -/
lemma carried_axial_decoupling (h : Q) (w z : ℝ) (hunit : w ^ 2 + z ^ 2 = 1) :
    let q : Q := ⟨w, 0, 0, z⟩
    adjoint (h * q) qk = adjoint h qk ∧
    adjoint (h * q) qi = adjoint h (⟨0, w ^ 2 - z ^ 2, 2 * w * z, 0⟩ : Q) := by
  dsimp only
  have nest (q a : Q) : adjoint (h * q) a = adjoint h (adjoint q a) := by
    simp [adjoint, star_mul, mul_assoc]
  rw [nest, nest]
  constructor <;> apply congrArg (adjoint h)
  · ext <;> simp [adjoint, qk] <;> nlinarith
  · ext <;> simp [adjoint, qi] <;> ring

/-- Exact transported-ray determinant factorization `4 det(p, x) = z (b n_i + c n_j)`. -/
lemma transported_ray_determinant_factorization (a b c w z s : ℝ) (h : Q)
    (hscale : s * s = 1 / 2) :
    let g : Q := ⟨a, b, c, 0⟩
    let q : Q := ⟨w, 0, 0, z⟩
    let n := adjoint h qk
    let p := (s * h.re, s * (star g * h).re)
    let x := (s * (h * q).re, s * (star g * (h * q)).re)
    4 * (p.1 * x.2 - p.2 * x.1) = z * (b * n.imI + c * n.imJ) := by
  rcases h with ⟨u, i, j, k⟩
  simp [adjoint, qk]
  linear_combination (4 * z * (b * (u * j + i * k) + c * (j * k - u * i))) * hscale

/-- Simultaneous perturbation bound for the stretch/carried-pole overlap `b n_i + c n_j`. -/
lemma overlap_perturbation_bound (b c i j B C I J eg en : ℝ)
    (hpole : I ^ 2 + J ^ 2 ≤ 1) (hstretch : b ^ 2 + c ^ 2 ≤ 1)
    (hdg : (B - b) ^ 2 + (C - c) ^ 2 ≤ eg ^ 2) (hdn : (I - i) ^ 2 + (J - j) ^ 2 ≤ en ^ 2)
    (hg0 : 0 ≤ eg) (hn0 : 0 ≤ en) :
    |(B * I + C * J) - (b * i + c * j)| ≤ eg + en := by
  have hdot (u v x y e : ℝ) (he : 0 ≤ e) (h : u ^ 2 + v ^ 2 ≤ e ^ 2)
      (k : x ^ 2 + y ^ 2 ≤ 1) : |u * x + v * y| ≤ e := by
    apply (sq_le_sq₀ (abs_nonneg _) he).mp
    rw [sq_abs]
    have prod := mul_le_mul_of_nonneg_left k (add_nonneg (sq_nonneg u) (sq_nonneg v))
    nlinarith [sq_nonneg (u * y - v * x)]
  rw [show B * I + C * J - (b * i + c * j) = ((B - b) * I + (C - c) * J) + ((I - i) * b + (J - j) * c) by ring]
  exact (abs_add_le _ _).trans (add_le_add (hdot _ _ _ _ _ hg0 hdg hpole)
    (hdot _ _ _ _ _ hn0 hdn hstretch))

/-- Simultaneous perturbation bound for the 2D signed determinant of two moving rays. -/
lemma relative_determinant_perturbation_bound (a b x y da db dx dy P Z ε : ℝ)
    (hp : a ^ 2 + b ^ 2 ≤ P ^ 2) (hz : x ^ 2 + y ^ 2 ≤ Z ^ 2)
    (hdp : da ^ 2 + db ^ 2 ≤ ε ^ 2) (hdz : dx ^ 2 + dy ^ 2 ≤ ε ^ 2)
    (hp0 : 0 ≤ P) (hz0 : 0 ≤ Z) (he0 : 0 ≤ ε) :
    |((a + da) * (y + dy) - (b + db) * (x + dx)) - (a * y - b * x)| ≤ ε * (P + Z) + ε ^ 2 := by
  have hdet (u1 u2 v1 v2 r1 r2 : ℝ) (hu : u1 ^ 2 + u2 ^ 2 ≤ r1 ^ 2)
      (hv : v1 ^ 2 + v2 ^ 2 ≤ r2 ^ 2) (hr1 : 0 ≤ r1) (hr2 : 0 ≤ r2) :
      |u1 * v2 - u2 * v1| ≤ r1 * r2 := by
    apply (sq_le_sq₀ (abs_nonneg _) (mul_nonneg hr1 hr2)).mp
    rw [sq_abs, mul_pow]
    have t := mul_le_mul hu hv (add_nonneg (sq_nonneg _) (sq_nonneg _)) (sq_nonneg _)
    nlinarith [sq_nonneg (u1 * v1 + u2 * v2)]
  rw [show ((a + da) * (y + dy) - (b + db) * (x + dx)) - (a * y - b * x) =
    (a * dy - b * dx) + (da * y - db * x) + (da * dy - db * dx) by ring]
  linarith [abs_add_le ((a * dy - b * dx) + (da * y - db * x)) (da * dy - db * dx),
    abs_add_le (a * dy - b * dx) (da * y - db * x),
    hdet _ _ _ _ _ _ hp hdz hp0 he0,
    hdet _ _ _ _ _ _ hdp hz he0 hz0,
    hdet _ _ _ _ _ _ hdp hdz he0 he0]

/-- Simultaneous perturbation bound for either oriented angle-boundary line of two moving rays. -/
lemma relative_angle_line_perturbation_bound (a b x y da db dx dy c s P Z ε : ℝ)
    (hunit : c ^ 2 + s ^ 2 = 1) (hp : a ^ 2 + b ^ 2 ≤ P ^ 2) (hz : x ^ 2 + y ^ 2 ≤ Z ^ 2)
    (hdp : da ^ 2 + db ^ 2 ≤ ε ^ 2) (hdz : dx ^ 2 + dy ^ 2 ≤ ε ^ 2)
    (hp0 : 0 ≤ P) (hz0 : 0 ≤ Z) (he0 : 0 ≤ ε) :
    let line := fun A B X Y : ℝ => (A * Y - B * X) * c - (A * X + B * Y) * s
    |line (a + da) (b + db) (x + dx) (y + dy) - line a b x y| ≤ ε * (P + Z) + ε ^ 2 := by
  have hrot (u v : ℝ) : (c * u + s * v) ^ 2 + (c * v - s * u) ^ 2 = u ^ 2 + v ^ 2 := by
    linear_combination (u ^ 2 + v ^ 2) * hunit
  have hb := relative_determinant_perturbation_bound a b (c * x + s * y) (c * y - s * x) da db
    (c * dx + s * dy) (c * dy - s * dx) P Z ε hp (by rwa [hrot]) hdp (by rwa [hrot]) hp0 hz0 he0
  dsimp only
  convert hb using 2
  ring

/-- **Theorem 157 (`thm_157`, Chart-Local `8/8 GS-1..GS-8 GREEN`):**
Master local transported-ray package uniting seed calibration (zero bundle
section), axial carried-pole decoupling, the exact determinant law
`4 det(p, x) = z (b n_i + c n_j)`, local overlap gauge invariance, rigid 2D
rotation invariance of `(p · x, det(p, x))`, and simultaneous perturbation
bounds for overlap, determinant, and oriented angle lines. -/
theorem thm_157_transported_ray_determinant_overlap_and_angle_stability :
    (∃ g : Q, Quaternion.normSq g = 1 ∧ adjoint g qi = qk ∧ adjoint g qj = qi ∧
      ∀ r : Q, direction (r * g) = adjoint r qk) ∧
    (∀ (h : Q) (w z : ℝ), w ^ 2 + z ^ 2 = 1 →
      let q : Q := ⟨w, 0, 0, z⟩
      adjoint (h * q) qk = adjoint h qk ∧
      adjoint (h * q) qi = adjoint h (⟨0, w ^ 2 - z ^ 2, 2 * w * z, 0⟩ : Q)) ∧
    (∀ (a b c w z s : ℝ) (h : Q), s * s = 1 / 2 →
      let g : Q := ⟨a, b, c, 0⟩
      let q : Q := ⟨w, 0, 0, z⟩
      let n := adjoint h qk
      let p := (s * h.re, s * (star g * h).re)
      let x := (s * (h * q).re, s * (star g * (h * q)).re)
      4 * (p.1 * x.2 - p.2 * x.1) = z * (b * n.imI + c * n.imJ)) ∧
    (∀ (p q g r : Q), Quaternion.normSq g = 1 →
      (((p * g) * (star g * r)).re, ((q * g) * (star g * r)).re) = ((p * r).re, (q * r).re)) ∧
    (∀ (a b x y c s : ℝ), c ^ 2 + s ^ 2 = 1 →
      let A := c * a + s * b
      let B := c * b - s * a
      let X := c * x + s * y
      let Y := c * y - s * x
      (A * X + B * Y, A * Y - B * X) = (a * x + b * y, a * y - b * x)) ∧
    (∀ (b c i j B C I J eg en : ℝ),
      I ^ 2 + J ^ 2 ≤ 1 → b ^ 2 + c ^ 2 ≤ 1 →
      (B - b) ^ 2 + (C - c) ^ 2 ≤ eg ^ 2 → (I - i) ^ 2 + (J - j) ^ 2 ≤ en ^ 2 →
      0 ≤ eg → 0 ≤ en → |(B * I + C * J) - (b * i + c * j)| ≤ eg + en) ∧
    (∀ (a b x y da db dx dy c s P Z ε : ℝ),
      c ^ 2 + s ^ 2 = 1 → a ^ 2 + b ^ 2 ≤ P ^ 2 → x ^ 2 + y ^ 2 ≤ Z ^ 2 →
      da ^ 2 + db ^ 2 ≤ ε ^ 2 → dx ^ 2 + dy ^ 2 ≤ ε ^ 2 →
      0 ≤ P → 0 ≤ Z → 0 ≤ ε →
      let line := fun A B X Y : ℝ => (A * Y - B * X) * c - (A * X + B * Y) * s
      |line (a + da) (b + db) (x + dx) (y + dy) - line a b x y| ≤ ε * (P + Z) + ε ^ 2) := by
  refine ⟨align_tower_primary_seed, carried_axial_decoupling,
    transported_ray_determinant_factorization, ?_, ?_,
    overlap_perturbation_bound, relative_angle_line_perturbation_bound⟩
  · intro p q g r hg
    have hmul : g * star g = 1 := unit_mul_star g hg
    have hcancel (u : Q) : (u * g) * (star g * r) = u * r := by
      rw [mul_assoc, ← mul_assoc g, hmul, one_mul]
    rw [hcancel, hcancel]
  · intro a b x y c s hunit
    dsimp only
    apply Prod.ext
    · linear_combination (a * x + b * y) * hunit
    · linear_combination (a * y - b * x) * hunit

/-! ## Section 3: Schur-Complement Weighted Dissipation, LP Duality & Arrow-Sylvester Barriers (`thm_158`, 8/8 GREEN) -/

/-- Abstract Hilbert-space Schur-complement lower bound: for any symmetric
positive semidefinite linear operator `T` on an inner product space `H`, any
orthonormal subspace basis `f : Fin m → H`, any `g = ∑ y_i f_i + g_h` with
`g_h ⊥ f_i`, any inverse-image family `T (inv_f j) = f j` with Gram matrix
`G i j = ⟪f i, inv_f j⟫`, and *any* coefficient vector `c : Fin m → ℝ`:
`2 ∑ c_i y_i - ∑ c_i G_{ij} c_j ≤ ⟪g, T g⟫`. -/
lemma hilbert_schur_complement_lower_bound
    {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (T : H →ₗ[ℝ] H) (hTsym : ∀ u v : H, ⟪u, T v⟫ = ⟪T u, v⟫)
    (hTpos : ∀ u : H, 0 ≤ ⟪u, T u⟫)
    {m : ℕ} (f inv_f : Fin m → H) (hinv : ∀ j, T (inv_f j) = f j)
    (horth_f : ∀ i j, ⟪f i, f j⟫ = if i = j then 1 else 0)
    (g g_p g_h : H) (y c : Fin m → ℝ)
    (hg : g = g_p + g_h) (hgp : g_p = ∑ i, y i • f i)
    (horth_h : ∀ i, ⟪f i, g_h⟫ = 0) :
    2 * (∑ i, c i * y i) - (∑ i, ∑ j, c i * ⟪f i, inv_f j⟫ * c j) ≤ ⟪g, T g⟫ := by
  let w : H := ∑ j, c j • inv_f j
  have hTw : T w = ∑ j, c j • f j := by
    simp [w, map_sum, map_smul, hinv]
  have hgp_f (j : Fin m) : ⟪g_p, f j⟫ = y j := by
    rw [hgp, sum_inner]
    simp [real_inner_smul_left, horth_f]
  have hg_f (j : Fin m) : ⟪g, f j⟫ = y j := by
    rw [hg, inner_add_left, hgp_f j, real_inner_comm (f j) g_h, horth_h j, add_zero]
  have hgTw : ⟪g, T w⟫ = ∑ j, c j * y j := by
    rw [hTw, inner_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [real_inner_smul_right, hg_f j]
  have hwTw : ⟪w, T w⟫ = ∑ i, ∑ j, c i * ⟪f i, inv_f j⟫ * c j := by
    rw [hTw, inner_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [real_inner_smul_right]
    simp only [w, sum_inner, real_inner_smul_left, Finset.mul_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [real_inner_comm (inv_f j) (f i)]
    ring
  have hnonneg : 0 ≤ ⟪g - w, T (g - w)⟫ := hTpos (g - w)
  have hexp : ⟪g - w, T (g - w)⟫ = ⟪g, T g⟫ - 2 * ⟪g, T w⟫ + ⟪w, T w⟫ := by
    rw [map_sub, inner_sub_left, inner_sub_right, inner_sub_right]
    have hsym : ⟪w, T g⟫ = ⟪g, T w⟫ := by
      rw [hTsym w g, real_inner_comm (T w) g]
    linarith
  rw [hexp, hgTw, hwTw] at hnonneg
  linarith

/-- Specialization of `hilbert_schur_complement_lower_bound` to `T = (1 + δ) I - M_w`
and `c = A *ᵥ y` for *any* matrix `A : Matrix (Fin m) (Fin m) ℝ` (not required
to be exact inverse or symmetric):
`⟪g, M_w g⟫ ≤ (1 + δ) ‖g_h‖² + ∑ (1 + δ) y_i² - 2 ∑ (A y)_i y_i + ∑ (A y)_i G_{ij} (A y)_j`. -/
lemma schur_weighted_dissipation_matrix_bound
    {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (M_w : H →ₗ[ℝ] H) (δ : ℝ)
    (hMsym : ∀ u v : H, ⟪u, M_w v⟫ = ⟪M_w u, v⟫)
    (hMle : ∀ u : H, ⟪u, M_w u⟫ ≤ (1 + δ) * ⟪u, u⟫)
    {m : ℕ} (f inv_f : Fin m → H)
    (hinv : ∀ j, (1 + δ) • inv_f j - M_w (inv_f j) = f j)
    (horth_f : ∀ i j, ⟪f i, f j⟫ = if i = j then 1 else 0)
    (g g_p g_h : H) (y : Fin m → ℝ) (A : Matrix (Fin m) (Fin m) ℝ)
    (hg : g = g_p + g_h) (hgp : g_p = ∑ i, y i • f i)
    (horth_h : ∀ i, ⟪f i, g_h⟫ = 0) :
    let c := A *ᵥ y
    ⟪g, M_w g⟫ ≤ (1 + δ) * ⟪g_h, g_h⟫ +
      ((1 + δ) * (∑ i, y i ^ 2) - 2 * (∑ i, c i * y i) +
        (∑ i, ∑ j, c i * ⟪f i, inv_f j⟫ * c j)) := by
  dsimp only
  let T : H →ₗ[ℝ] H := (1 + δ) • LinearMap.id - M_w
  have hTsym : ∀ u v : H, ⟪u, T v⟫ = ⟪T u, v⟫ := by
    intro u v
    simp [T, inner_sub_left, inner_sub_right, real_inner_smul_left, real_inner_smul_right, hMsym]
  have hTpos : ∀ u : H, 0 ≤ ⟪u, T u⟫ := by
    intro u
    simp only [T, LinearMap.sub_apply, LinearMap.smul_apply, LinearMap.id_apply,
      inner_sub_right, real_inner_smul_right]
    linarith [hMle u]
  have hinvT : ∀ j, T (inv_f j) = f j := by
    intro j
    simpa [T] using hinv j
  have hschur := hilbert_schur_complement_lower_bound T hTsym hTpos f inv_f hinvT
    horth_f g g_p g_h y (A *ᵥ y) hg hgp horth_h
  have hgp_gh : ⟪g_p, g_h⟫ = 0 := by
    rw [hgp, sum_inner]
    refine Finset.sum_eq_zero fun i _ => ?_
    rw [real_inner_smul_left, horth_h i, mul_zero]
  have hgp_sq : ⟪g_p, g_p⟫ = ∑ i, y i ^ 2 := by
    rw [hgp, sum_inner]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [real_inner_smul_left, inner_sum]
    simp [real_inner_smul_right, horth_f, sq]
  have hgh_gp : ⟪g_h, g_p⟫ = 0 := by rw [real_inner_comm, hgp_gh]
  have hg_sq : ⟪g, g⟫ = (∑ i, y i ^ 2) + ⟪g_h, g_h⟫ := by
    rw [hg, inner_add_left, inner_add_right, inner_add_right, hgp_sq, hgp_gh, hgh_gp]
    ring
  have hTg : ⟪g, T g⟫ = (1 + δ) * ⟪g, g⟫ - ⟪g, M_w g⟫ := by
    simp [T, inner_sub_right, real_inner_smul_right]
  rw [hTg, hg_sq] at hschur
  linarith

/-- Exact 2-variable LP spectral + Schur duality lower bound combining high-mode
spectral dissipation `c₁ X + Y ≥ H_gap (H₂ - Z)` and Schur witness dissipation
`(1 + δ) X + c₂ Y ≥ B - Z/2` simultaneously (strictly dominating `max`). -/
lemma lp_spectral_schur_duality_bound
    (X Y Z H₂ B H_gap lam48 δ c₁ c₂ α₁ α₂ : ℝ)
    (hX : 0 ≤ X) (hY : 0 ≤ Y) (hα₁ : 0 ≤ α₁) (hα₂ : 0 ≤ α₂)
    (hspec : H_gap * (H₂ - Z) ≤ c₁ * X + Y)
    (hschur : B - Z / 2 ≤ (1 + δ) * X + c₂ * Y)
    (hfeasX : α₁ * c₁ + α₂ * (1 + δ) ≤ 1)
    (hfeasY : α₁ + α₂ * c₂ ≤ 1) :
    α₁ * H_gap * H₂ + α₂ * B - (α₁ * H_gap + α₂ / 2 - lam48) * Z ≤
      lam48 * Z + X + Y := by
  have h1 : α₁ * (H_gap * (H₂ - Z)) ≤ α₁ * (c₁ * X + Y) :=
    mul_le_mul_of_nonneg_left hspec hα₁
  have h2 : α₂ * (B - Z / 2) ≤ α₂ * ((1 + δ) * X + c₂ * Y) :=
    mul_le_mul_of_nonneg_left hschur hα₂
  have hXle : (α₁ * c₁ + α₂ * (1 + δ)) * X ≤ X := by nlinarith
  have hYle : (α₁ + α₂ * c₂) * Y ≤ Y := by nlinarith
  nlinarith

/-- Closed-form optimal LP duality weights `(α₁, α₂)` achieve exact equality in
both primal constraints whenever `0 < c₁ < 1` and `0 < c₂ < 1 + δ`. -/
lemma lp_optimal_weights_exact (δ c₁ c₂ : ℝ)
    (_hc₁0 : 0 < c₁) (hc₁1 : c₁ < 1) (hc₂0 : 0 < c₂) (hc₂d : c₂ < 1 + δ) :
    let Δ := (1 + δ) - c₁ * c₂
    let α₁ := ((1 + δ) - c₂) / Δ
    let α₂ := (1 - c₁) / Δ
    0 < Δ ∧ 0 < α₁ ∧ 0 < α₂ ∧
    α₁ * c₁ + α₂ * (1 + δ) = 1 ∧ α₁ + α₂ * c₂ = 1 := by
  dsimp only
  have hΔ : 0 < (1 + δ) - c₁ * c₂ := by nlinarith
  refine ⟨hΔ, div_pos (by linarith) hΔ, div_pos (by linarith) hΔ, ?_, ?_⟩
  · rw [div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, div_eq_one_iff_eq hΔ.ne']
    ring
  · rw [div_mul_eq_mul_div, ← add_div, div_eq_one_iff_eq hΔ.ne']
    ring

/-- Exact 3×3 symmetric arrow-matrix Sylvester PSD criterion: for any
axisymmetric `ℓ=1` toroidal + `ℓ=2` poloidal strain tensor (where `S_{θφ} = 0`),
certifying `s + tt > 0`, `s + pp > 0`, and `off²/(s+tt) + az²/(s+pp) ≤ s + rr`
proves `-vᵀ S v ≤ s ‖v‖²` for every `v ∈ ℝ³`. -/
lemma arrow_matrix_sylvester_psd (rr tt pp off az s v₁ v₂ v₃ : ℝ)
    (ht : 0 < s + tt) (hp : 0 < s + pp)
    (hschur : off ^ 2 / (s + tt) + az ^ 2 / (s + pp) ≤ s + rr) :
    -(rr * v₁ ^ 2 + tt * v₂ ^ 2 + pp * v₃ ^ 2 + 2 * off * v₁ * v₂ + 2 * az * v₁ * v₃) ≤
      s * (v₁ ^ 2 + v₂ ^ 2 + v₃ ^ 2) := by
  have hsq1 : 0 ≤ (s + tt) * (v₂ + off / (s + tt) * v₁) ^ 2 := by positivity
  have hsq2 : 0 ≤ (s + pp) * (v₃ + az / (s + pp) * v₁) ^ 2 := by positivity
  have hsq3 : 0 ≤ (s + rr - off ^ 2 / (s + tt) - az ^ 2 / (s + pp)) * v₁ ^ 2 :=
    mul_nonneg (by linarith) (sq_nonneg v₁)
  have hid :
      (s + rr) * v₁ ^ 2 + (s + tt) * v₂ ^ 2 + (s + pp) * v₃ ^ 2 +
        2 * off * v₁ * v₂ + 2 * az * v₁ * v₃ =
      (s + tt) * (v₂ + off / (s + tt) * v₁) ^ 2 +
        (s + pp) * (v₃ + az / (s + pp) * v₁) ^ 2 +
        (s + rr - off ^ 2 / (s + tt) - az ^ 2 / (s + pp)) * v₁ ^ 2 := by
    field_simp [ht.ne', hp.ne']
    ring
  linarith

/-- Kantorovich convex-inverse chord inequality on `[m, M] ⊂ (-∞, l)` used for
signed strain projection bounds, plus exact no-slip complement-energy
skew-cancellation decomposition `⟪p + h, S (p + h)⟫ = 2 ⟪p, S h⟫ + ⟪h, S h⟫`. -/
lemma kantorovich_chord_and_skew_complement
    {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (m M l s : ℝ) (hm : m ≤ s) (hM : s ≤ M) (hl : M < l)
    (S : H →ₗ[ℝ] H) (hSsym : ∀ u v : H, ⟪u, S v⟫ = ⟪S u, v⟫)
    (p h : H) (hskew : ⟪p, S p⟫ = 0) :
    1 / (l - s) ≤ (l - m - M + s) / ((l - M) * (l - m)) ∧
    ⟪p + h, S (p + h)⟫ = 2 * ⟪p, S h⟫ + ⟪h, S h⟫ := by
  constructor
  · have hls : 0 < l - s := by linarith
    have hlM : 0 < l - M := by linarith
    have hlm : 0 < l - m := by linarith
    rw [div_le_div_iff₀ hls (mul_pos hlM hlm)]
    nlinarith [mul_nonneg (sub_nonneg.mpr hm) (sub_nonneg.mpr hM)]
  · rw [map_add, inner_add_left, inner_add_right, inner_add_right, hskew]
    have hsym : ⟪h, S p⟫ = ⟪p, S h⟫ := by
      rw [hSsym h p, real_inner_comm (S h) p]
    linarith

/-- **Theorem 158 (`thm_158`, Chart-Local `8/8 GS-1..GS-8 GREEN`):**
Master analytical barrier engine for tightened continuum return deadlines:
bundles the exact 2-variable LP spectral+Schur duality bound and optimal
weights, the exact 3×3 symmetric arrow-matrix Sylvester PSD criterion, and the
Kantorovich convex-inverse chord inequality (paired with
`schur_weighted_dissipation_matrix_bound` and `kantorovich_chord_and_skew_complement`). -/
theorem thm_158_schur_complement_lp_duality_and_arrow_sylvester_barriers :
    (∀ (X Y Z H₂ B H_gap lam48 δ c₁ c₂ α₁ α₂ : ℝ),
      0 ≤ X → 0 ≤ Y → 0 ≤ α₁ → 0 ≤ α₂ →
      H_gap * (H₂ - Z) ≤ c₁ * X + Y →
      B - Z / 2 ≤ (1 + δ) * X + c₂ * Y →
      α₁ * c₁ + α₂ * (1 + δ) ≤ 1 → α₁ + α₂ * c₂ ≤ 1 →
      α₁ * H_gap * H₂ + α₂ * B - (α₁ * H_gap + α₂ / 2 - lam48) * Z ≤
        lam48 * Z + X + Y) ∧
    (∀ (δ c₁ c₂ : ℝ), 0 < c₁ → c₁ < 1 → 0 < c₂ → c₂ < 1 + δ →
      let Δ := (1 + δ) - c₁ * c₂
      let α₁ := ((1 + δ) - c₂) / Δ
      let α₂ := (1 - c₁) / Δ
      0 < Δ ∧ 0 < α₁ ∧ 0 < α₂ ∧
      α₁ * c₁ + α₂ * (1 + δ) = 1 ∧ α₁ + α₂ * c₂ = 1) ∧
    (∀ (rr tt pp off az s v₁ v₂ v₃ : ℝ),
      0 < s + tt → 0 < s + pp →
      off ^ 2 / (s + tt) + az ^ 2 / (s + pp) ≤ s + rr →
      -(rr * v₁ ^ 2 + tt * v₂ ^ 2 + pp * v₃ ^ 2 + 2 * off * v₁ * v₂ + 2 * az * v₁ * v₃) ≤
        s * (v₁ ^ 2 + v₂ ^ 2 + v₃ ^ 2)) ∧
    (∀ (m M l s : ℝ), m ≤ s → s ≤ M → M < l →
      1 / (l - s) ≤ (l - m - M + s) / ((l - M) * (l - m))) := by
  refine ⟨lp_spectral_schur_duality_bound, lp_optimal_weights_exact,
    arrow_matrix_sylvester_psd, ?_⟩
  intro m M l s hm hM hl
  have hls : 0 < l - s := by linarith
  have hlM : 0 < l - M := by linarith
  have hlm : 0 < l - m := by linarith
  rw [div_le_div_iff₀ hls (mul_pos hlM hlm)]
  nlinarith [mul_nonneg (sub_nonneg.mpr hm) (sub_nonneg.mpr hM)]

/-! ## Section 4: Axisymmetric No-Slip 144-Seed Launch Pressure & Annular Curvature (`thm_159`, `GS-1` Tier) -/

/-- Exact affine core velocity gradient `A₀` of the 144-seed no-slip initial field
(`u₀ = A₀ x = (-x/2 - y, x - y/2, z)` on `r < 1/2`). -/
def seed144CoreMatrix : Mat3 :=
  !![-(1 / 2 : ℝ), -1, 0; 1, -(1 / 2 : ℝ), 0; 0, 0, 1]

/-- Exact Neumann launch pressure in the core `r < 1/2`:
`p₀(x, y, z) = r²/12 + h₂ (z² - (x² + y²)/2) + h₄ (z⁴ - 3 z² (x² + y²) + (3/8)(x² + y²)²)`. -/
def launchCorePressure (h₂ h₄ x y z : ℝ) : ℝ :=
  (x ^ 2 + y ^ 2 + z ^ 2) / 12 +
  h₂ * (z ^ 2 - (x ^ 2 + y ^ 2) / 2) +
  h₄ * (z ^ 4 - 3 * z ^ 2 * (x ^ 2 + y ^ 2) + (3 / 8) * (x ^ 2 + y ^ 2) ^ 2)

/-- Exact first and second partial derivatives confirm `Δ p₀ = 1/2 = -tr(A₀²)`
identically for all `h₂, h₄ ∈ ℝ` (solid harmonics `r² P₂` and `r⁴ P₄`). -/
lemma launchCorePressure_laplacian_exact (h₂ h₄ x y z : ℝ) :
    let px := fun x' => x' / 6 - h₂ * x' + h₄ * (-6 * z ^ 2 * x' + (3 / 2) * (x' ^ 2 + y ^ 2) * x')
    let py := fun y' => y' / 6 - h₂ * y' + h₄ * (-6 * z ^ 2 * y' + (3 / 2) * (x ^ 2 + y' ^ 2) * y')
    let pz := fun z' => z' / 6 + 2 * h₂ * z' + h₄ * (4 * z' ^ 3 - 6 * z' * (x ^ 2 + y ^ 2))
    let pxx := 1 / 6 - h₂ + h₄ * (-6 * z ^ 2 + (9 / 2) * x ^ 2 + (3 / 2) * y ^ 2)
    let pyy := 1 / 6 - h₂ + h₄ * (-6 * z ^ 2 + (3 / 2) * x ^ 2 + (9 / 2) * y ^ 2)
    let pzz := 1 / 6 + 2 * h₂ + h₄ * (12 * z ^ 2 - 6 * (x ^ 2 + y ^ 2))
    HasDerivAt (fun x' => launchCorePressure h₂ h₄ x' y z) (px x) x ∧
    HasDerivAt (fun y' => launchCorePressure h₂ h₄ x y' z) (py y) y ∧
    HasDerivAt (fun z' => launchCorePressure h₂ h₄ x y z') (pz z) z ∧
    HasDerivAt px pxx x ∧ HasDerivAt py pyy y ∧ HasDerivAt pz pzz z ∧
    pxx + pyy + pzz = 1 / 2 := by
  dsimp only
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, by ring⟩
  · unfold launchCorePressure
    convert ((((hasDerivAt_pow 2 x).add (hasDerivAt_const x (y ^ 2))).add
      (hasDerivAt_const x (z ^ 2))).div_const 12).add
      (((hasDerivAt_const x (z ^ 2)).sub
        (((hasDerivAt_pow 2 x).add (hasDerivAt_const x (y ^ 2))).div_const 2)).const_mul h₂)
      |>.add ((((hasDerivAt_const x (z ^ 4)).sub
        (((hasDerivAt_pow 2 x).add (hasDerivAt_const x (y ^ 2))).const_mul (3 * z ^ 2))).add
        ((((hasDerivAt_pow 2 x).add (hasDerivAt_const x (y ^ 2))).pow 2).const_mul (3 / 8))).const_mul h₄)
      using 1
    simp only [Pi.add_apply]; ring
  · unfold launchCorePressure
    convert ((((hasDerivAt_const y (x ^ 2)).add (hasDerivAt_pow 2 y)).add
      (hasDerivAt_const y (z ^ 2))).div_const 12).add
      (((hasDerivAt_const y (z ^ 2)).sub
        (((hasDerivAt_const y (x ^ 2)).add (hasDerivAt_pow 2 y)).div_const 2)).const_mul h₂)
      |>.add ((((hasDerivAt_const y (z ^ 4)).sub
        (((hasDerivAt_const y (x ^ 2)).add (hasDerivAt_pow 2 y)).const_mul (3 * z ^ 2))).add
        ((((hasDerivAt_const y (x ^ 2)).add (hasDerivAt_pow 2 y)).pow 2).const_mul (3 / 8))).const_mul h₄)
      using 1
    simp only [Pi.add_apply]; ring
  · unfold launchCorePressure
    convert (((hasDerivAt_const z (x ^ 2 + y ^ 2)).add (hasDerivAt_pow 2 z)).div_const 12).add
      (((hasDerivAt_pow 2 z).sub (hasDerivAt_const z ((x ^ 2 + y ^ 2) / 2))).const_mul h₂)
      |>.add ((((hasDerivAt_pow 4 z).sub
        (((hasDerivAt_pow 2 z).const_mul 3).mul_const (x ^ 2 + y ^ 2))).add
        (hasDerivAt_const z ((3 / 8) * (x ^ 2 + y ^ 2) ^ 2))).const_mul h₄)
      using 1
    ring
  · have hfun : (fun x' => x' / 6 - h₂ * x' + h₄ * (-6 * z ^ 2 * x' + (3 / 2) * (x' ^ 2 + y ^ 2) * x')) =
        fun x' => (1 / 6 - h₂ - 6 * h₄ * z ^ 2 + (3 / 2) * h₄ * y ^ 2) * x' + ((3 / 2) * h₄) * x' ^ 3 := by
      funext x'; ring
    rw [hfun]
    convert ((hasDerivAt_id x).const_mul (1 / 6 - h₂ - 6 * h₄ * z ^ 2 + (3 / 2) * h₄ * y ^ 2)).add
      ((hasDerivAt_pow 3 x).const_mul ((3 / 2) * h₄)) using 1
    · funext s; simp
    · norm_num; ring
  · have hfun : (fun y' => y' / 6 - h₂ * y' + h₄ * (-6 * z ^ 2 * y' + (3 / 2) * (x ^ 2 + y' ^ 2) * y')) =
        fun y' => (1 / 6 - h₂ - 6 * h₄ * z ^ 2 + (3 / 2) * h₄ * x ^ 2) * y' + ((3 / 2) * h₄) * y' ^ 3 := by
      funext y'; ring
    rw [hfun]
    convert ((hasDerivAt_id y).const_mul (1 / 6 - h₂ - 6 * h₄ * z ^ 2 + (3 / 2) * h₄ * x ^ 2)).add
      ((hasDerivAt_pow 3 y).const_mul ((3 / 2) * h₄)) using 1
    · funext s; simp
    · norm_num; ring
  · have hfun : (fun z' => z' / 6 + 2 * h₂ * z' + h₄ * (4 * z' ^ 3 - 6 * z' * (x ^ 2 + y ^ 2))) =
        fun z' => (1 / 6 + 2 * h₂ - 6 * h₄ * (x ^ 2 + y ^ 2)) * z' + (4 * h₄) * z' ^ 3 := by
      funext z'; ring
    rw [hfun]
    convert ((hasDerivAt_id z).const_mul (1 / 6 + 2 * h₂ - 6 * h₄ * (x ^ 2 + y ^ 2))).add
      ((hasDerivAt_pow 3 z).const_mul (4 * h₄)) using 1
    · funext s; simp
    · norm_num; ring

/-- Exact angular orthogonality on `[-1, 1]` proving the quartic solid-harmonic
pressure coefficient `h₄` cancels identically out of `W''(0)`. -/
lemma quartic_harmonic_annular_orthogonality :
    (∫ μ in (-1 : ℝ)..1, (1 - μ ^ 2) * (1 - 5 * μ ^ 2)) = 0 := by
  let F : ℝ → ℝ := fun μ => μ - 2 * μ ^ 3 + μ ^ 5
  have hderiv : ∀ μ ∈ uIcc (-1 : ℝ) 1, HasDerivAt F ((1 - μ ^ 2) * (1 - 5 * μ ^ 2)) μ := by
    intro μ _
    have h1 := ((hasDerivAt_id μ).sub ((hasDerivAt_pow 3 μ).const_mul 2)).add (hasDerivAt_pow 5 μ)
    convert h1 using 1
    · funext s; simp [F]
    · norm_num; ring
  have hint : IntervalIntegrable (fun μ : ℝ => (1 - μ ^ 2) * (1 - 5 * μ ^ 2)) volume (-1) 1 :=
    Continuous.intervalIntegrable (by fun_prop) _ _
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hderiv hint]
  norm_num [F]

/-- **Theorem 159 (`thm_159`, Axisymmetric No-Slip `144-Seed` Benchmark Tier — `GS-1` Stamped):**
Exact initial launch-pressure and annular-witness curvature identities for the
144-seed no-slip unit-ball flow (`tr(A₀) = 0`, `tr(A₀²) = -1/2`, `Δ p₀ = 1/2`,
`∂_tt u_φ = -ρ/2 + 2 ∂_ρ p₀`, exact `h₄` orthogonality, `W'(0)/W(0) = 2`,
`W''(0)/W(0) = 5/3 - 4 h₂`, and rational curvature enclosure `(2.56548, 2.56581)`). -/
theorem thm_159_noslip_144seed_launch_pressure_and_annular_curvature (h₂ h₄ : ℝ) :
    Matrix.trace seed144CoreMatrix = 0 ∧
    Matrix.trace (seed144CoreMatrix * seed144CoreMatrix) = -(1 / 2 : ℝ) ∧
    (∀ x y z : ℝ,
      let pxx := 1 / 6 - h₂ + h₄ * (-6 * z ^ 2 + (9 / 2) * x ^ 2 + (3 / 2) * y ^ 2)
      let pyy := 1 / 6 - h₂ + h₄ * (-6 * z ^ 2 + (3 / 2) * x ^ 2 + (9 / 2) * y ^ 2)
      let pzz := 1 / 6 + 2 * h₂ + h₄ * (12 * z ^ 2 - 6 * (x ^ 2 + y ^ 2))
      pxx + pyy + pzz = 1 / 2) ∧
    (∀ ρ z : ℝ,
      let dp_dρ := (1 / 6 - h₂) * ρ + (3 / 2) * h₄ * ρ * (ρ ^ 2 - 4 * z ^ 2)
      let uφ_tt := -(ρ / 2) + 2 * dp_dρ
      2 * ρ ^ 2 + 2 * ρ * uφ_tt =
        (5 / 3 - 4 * h₂) * ρ ^ 2 + 6 * h₄ * ρ ^ 2 * (ρ ^ 2 - 4 * z ^ 2)) ∧
    (∫ μ in (-1 : ℝ)..1, (1 - μ ^ 2) * (1 - 5 * μ ^ 2)) = 0 ∧
    (∀ r : ℝ,
      (∫ μ in (-1 : ℝ)..1, (5 / 3 - 4 * h₂) * (r ^ 2 * (1 - μ ^ 2)) +
        6 * h₄ * (r ^ 2 * (1 - μ ^ 2)) * (r ^ 2 * (1 - μ ^ 2) - 4 * (r ^ 2 * μ ^ 2))) =
      (5 / 3 - 4 * h₂) * (∫ μ in (-1 : ℝ)..1, r ^ 2 * (1 - μ ^ 2))) ∧
    ((-(22478518 / 10 ^ 8 : ℝ) < h₂ ∧ h₂ < -(22470473 / 10 ^ 8 : ℝ)) →
      (256548 / 10 ^ 5 : ℝ) < 5 / 3 - 4 * h₂ ∧ 5 / 3 - 4 * h₂ < (256581 / 10 ^ 5 : ℝ)) := by
  refine ⟨?_, ?_, ?_, ?_, quartic_harmonic_annular_orthogonality, ?_, ?_⟩
  · simp [seed144CoreMatrix, Matrix.trace, Matrix.diag, Fin.sum_univ_three]
    norm_num
  · simp [seed144CoreMatrix, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three]
    norm_num
  · intro x y z
    exact (launchCorePressure_laplacian_exact h₂ h₄ x y z).2.2.2.2.2.2
  · intro ρ z
    ring
  · intro r
    have hsplit : ∀ μ : ℝ,
        (5 / 3 - 4 * h₂) * (r ^ 2 * (1 - μ ^ 2)) +
          6 * h₄ * (r ^ 2 * (1 - μ ^ 2)) * (r ^ 2 * (1 - μ ^ 2) - 4 * (r ^ 2 * μ ^ 2)) =
        (5 / 3 - 4 * h₂) * (r ^ 2 * (1 - μ ^ 2)) +
          (6 * h₄ * r ^ 4) * ((1 - μ ^ 2) * (1 - 5 * μ ^ 2)) := by
      intro μ; ring
    simp_rw [hsplit]
    have ha : IntervalIntegrable (fun μ : ℝ => (5 / 3 - 4 * h₂) * (r ^ 2 * (1 - μ ^ 2))) volume (-1) 1 :=
      Continuous.intervalIntegrable (by fun_prop) _ _
    have hb : IntervalIntegrable (fun μ : ℝ => (6 * h₄ * r ^ 4) * ((1 - μ ^ 2) * (1 - 5 * μ ^ 2))) volume (-1) 1 :=
      Continuous.intervalIntegrable (by fun_prop) _ _
    rw [intervalIntegral.integral_add ha hb,
        intervalIntegral.integral_const_mul (5 / 3 - 4 * h₂),
        intervalIntegral.integral_const_mul (6 * h₄ * r ^ 4),
        quartic_harmonic_annular_orthogonality, mul_zero, add_zero]
  · rintro ⟨hlo, hhi⟩
    constructor <;> linarith

/-! ## Section 5: Conditional Continuum Return Deadlines & Stored 7,040-Mode Dyadic Rays (`thm_160`, `GS-1` Tier) -/

/-- General IVT annular-witness return criterion: if `W` rises strictly above
`seed` at some `s ∈ (0, b)`, is continuous on `[0, T]` (`b ≤ T`), and the
sustained-witness hypothesis `∀ t ∈ [b, T], seed ≤ W t` yields a contradiction,
then `W` must return to `seed` strictly before `T` (`∃ t_* ∈ (0, T), W t_* = seed`). -/
lemma actual_return_of_sustained_contradiction (W : ℝ → ℝ) (seed s b T : ℝ)
    (hs0 : 0 < s) (hsb : s < b) (_hbT : b ≤ T)
    (hup : seed < W s)
    (hcont : ContinuousOn W (Icc 0 T))
    (hcontra : (∀ t ∈ Icc b T, seed ≤ W t) → False) :
    ∃ t ∈ Ioo 0 T, W t = seed := by
  have hno : ¬ ∀ t ∈ Icc b T, seed ≤ W t := hcontra
  push Not at hno
  obtain ⟨z, hz, hdown⟩ := hno
  obtain ⟨t, ht, heq⟩ := intermediate_value_Icc' (hsb.le.trans hz.1)
    (hcont.mono (Icc_subset_Icc hs0.le hz.2))
    (show seed ∈ Icc (W z) (W s) from ⟨hdown.le, hup.le⟩)
  have hlt : t < z := lt_of_le_of_ne ht.2 (by rintro rfl; linarith)
  exact ⟨t, ⟨hs0.trans_le ht.1, hlt.trans_le hz.2⟩, heq⟩

/-- Quadratic excess model on a linearly interpolated modal segment `[0, 1]`. -/
def segmentExcess (left right bend s : ℝ) : ℝ :=
  (1 - s) * left + s * right - s * (1 - s) * bend

/-- Unique interior crossing criterion for `segmentExcess` on `(0, 1)`. -/
lemma segmentExcess_unique_return (a b d : ℝ) (ha : 0 < a) (hb : b < 0)
    (hd : 0 ≤ d) (hdrop : d < a - b) :
    ∃! s, s ∈ Ioo 0 1 ∧ segmentExcess a b d s = 0 := by
  have hfalls : StrictAntiOn (segmentExcess a b d) (Icc 0 1) := by
    intro x hx y hy hxy
    have h : 0 < a - b - d * (x + y - 1) := by
      nlinarith [mul_nonneg hd (show 0 ≤ 2 - x - y by linarith [hx.2, hy.2])]
    have hp := mul_pos (sub_pos.mpr hxy) h
    unfold segmentExcess
    nlinarith only [hp]
  have hcont : ContinuousOn (segmentExcess a b d) (Icc 0 1) := by
    unfold segmentExcess; fun_prop
  obtain ⟨s, hs, he⟩ := intermediate_value_Icc' (show (0 : ℝ) ≤ 1 by norm_num) hcont
    (show (0 : ℝ) ∈ Icc (segmentExcess a b d 1) (segmentExcess a b d 0) by
      simpa [segmentExcess] using And.intro hb.le ha.le)
  have hs0 : 0 < s := lt_of_le_of_ne hs.1 (by rintro rfl; simp [segmentExcess] at he; linarith)
  have hs1 : s < 1 := lt_of_le_of_ne hs.2 (by rintro rfl; simp [segmentExcess] at he; linarith)
  refine ⟨s, ⟨⟨hs0, hs1⟩, he⟩, ?_⟩
  intro t ht
  exact hfalls.injOn ⟨ht.1.1.le, ht.1.2.le⟩ hs (ht.2.trans he.symm)

/-- Self-contained Taylor inequalities for `sin` and `cos` on `[0, ∞)` up to degree 11
(zero external `Pi.Bounds` / `Arctan` dependencies). -/
lemma sin_cos_taylor_bounds (x : ℝ) (hx : 0 ≤ x) :
    (x - x ^ 3 / 6 ≤ Real.sin x ∧ Real.sin x ≤ x - x ^ 3 / 6 + x ^ 5 / 120) ∧
    (1 - x ^ 2 / 2 ≤ Real.cos x ∧ Real.cos x ≤ 1 - x ^ 2 / 2 + x ^ 4 / 24) ∧
    (1 - x ^ 2 / 2 + x ^ 4 / 24 - x ^ 6 / 720 + x ^ 8 / 40320 - x ^ 10 / 3628800 ≤ Real.cos x ∧
     Real.sin x ≤ x - x ^ 3 / 6 + x ^ 5 / 120 - x ^ 7 / 5040 + x ^ 9 / 362880) ∧
    (Real.cos x ≤ 1 - x ^ 2 / 2 + x ^ 4 / 24 - x ^ 6 / 720 + x ^ 8 / 40320 ∧
     x - x ^ 3 / 6 + x ^ 5 / 120 - x ^ 7 / 5040 + x ^ 9 / 362880 - x ^ 11 / 39916800 ≤ Real.sin x) := by
  have step (f g f' g' : ℝ → ℝ) (hf : ∀ t, HasDerivAt f (f' t) t) (hg : ∀ t, HasDerivAt g (g' t) t)
      (h0 : f 0 ≤ g 0) (hd : ∀ t, 0 ≤ t → f' t ≤ g' t) : ∀ t, 0 ≤ t → f t ≤ g t := by
    intro t ht
    have hcont : ContinuousOn (fun s => f s - g s) (Icc 0 t) :=
      fun s _ => ((hf s).sub (hg s)).continuousAt.continuousWithinAt
    have hderiv : ∀ s ∈ Ico 0 t, HasDerivWithinAt (fun s => f s - g s) (f' s - g' s) (Ici s) s :=
      fun s _ => ((hf s).sub (hg s)).hasDerivWithinAt
    have hle := image_le_of_deriv_right_le_deriv_boundary hcont hderiv (by linarith)
      continuousOn_const (fun s _ => hasDerivWithinAt_const s (Ici s) (0 : ℝ))
      (fun s hs => by linarith [hd s hs.1]) ⟨ht, le_rfl⟩
    linarith
  have h1 : ∀ t, 0 ≤ t → Real.sin t ≤ t := step Real.sin (fun t => t) Real.cos (fun _ => 1)
    Real.hasDerivAt_sin hasDerivAt_id (by norm_num) (fun t _ => Real.cos_le_one t)
  have h2 : ∀ t, 0 ≤ t → 1 - t ^ 2 / 2 ≤ Real.cos t :=
    step (fun t => 1 - t ^ 2 / 2) Real.cos (fun t => -t) (fun t => -Real.sin t)
      (fun t => by convert (hasDerivAt_const t (1 : ℝ)).sub ((hasDerivAt_pow 2 t).div_const 2) using 1; ring)
      Real.hasDerivAt_cos (by norm_num) (fun t ht => by linarith [h1 t ht])
  have h3 : ∀ t, 0 ≤ t → t - t ^ 3 / 6 ≤ Real.sin t :=
    step (fun t => t - t ^ 3 / 6) Real.sin (fun t => 1 - t ^ 2 / 2) Real.cos
      (fun t => by
        have h := (hasDerivAt_id t).sub ((hasDerivAt_pow 3 t).div_const 6)
        convert h using 1
        · funext s; simp
        · norm_num; ring)
      Real.hasDerivAt_sin (by norm_num) h2
  have h4 : ∀ t, 0 ≤ t → Real.cos t ≤ 1 - t ^ 2 / 2 + t ^ 4 / 24 :=
    step Real.cos (fun t => 1 - t ^ 2 / 2 + t ^ 4 / 24) (fun t => -Real.sin t) (fun t => -t + t ^ 3 / 6)
      Real.hasDerivAt_cos
      (fun t => by
        have h := ((hasDerivAt_const t (1 : ℝ)).sub ((hasDerivAt_pow 2 t).div_const 2)).add
          ((hasDerivAt_pow 4 t).div_const 24)
        convert h using 1; norm_num; ring)
      (by norm_num) (fun t ht => by linarith [h3 t ht])
  have h5 : ∀ t, 0 ≤ t → Real.sin t ≤ t - t ^ 3 / 6 + t ^ 5 / 120 :=
    step Real.sin (fun t => t - t ^ 3 / 6 + t ^ 5 / 120) Real.cos (fun t => 1 - t ^ 2 / 2 + t ^ 4 / 24)
      Real.hasDerivAt_sin
      (fun t => by
        have h := ((hasDerivAt_id t).sub ((hasDerivAt_pow 3 t).div_const 6)).add
          ((hasDerivAt_pow 5 t).div_const 120)
        convert h using 1
        · funext s; simp
        · norm_num; ring)
      (by norm_num) h4
  have h6 : ∀ t, 0 ≤ t → 1 - t ^ 2 / 2 + t ^ 4 / 24 - t ^ 6 / 720 ≤ Real.cos t :=
    step (fun t => 1 - t ^ 2 / 2 + t ^ 4 / 24 - t ^ 6 / 720) Real.cos
      (fun t => -t + t ^ 3 / 6 - t ^ 5 / 120) (fun t => -Real.sin t)
      (fun t => by
        have h := (((hasDerivAt_const t (1 : ℝ)).sub ((hasDerivAt_pow 2 t).div_const 2)).add
          ((hasDerivAt_pow 4 t).div_const 24)).sub ((hasDerivAt_pow 6 t).div_const 720)
        convert h using 1; norm_num; ring)
      Real.hasDerivAt_cos (by norm_num) (fun t ht => by linarith [h5 t ht])
  have h7 : ∀ t, 0 ≤ t → t - t ^ 3 / 6 + t ^ 5 / 120 - t ^ 7 / 5040 ≤ Real.sin t :=
    step (fun t => t - t ^ 3 / 6 + t ^ 5 / 120 - t ^ 7 / 5040) Real.sin
      (fun t => 1 - t ^ 2 / 2 + t ^ 4 / 24 - t ^ 6 / 720) Real.cos
      (fun t => by
        have h := (((hasDerivAt_id t).sub ((hasDerivAt_pow 3 t).div_const 6)).add
          ((hasDerivAt_pow 5 t).div_const 120)).sub ((hasDerivAt_pow 7 t).div_const 5040)
        convert h using 1
        · funext s; simp
        · norm_num; ring)
      Real.hasDerivAt_sin (by norm_num) h6
  have h8 : ∀ t, 0 ≤ t → Real.cos t ≤ 1 - t ^ 2 / 2 + t ^ 4 / 24 - t ^ 6 / 720 + t ^ 8 / 40320 :=
    step Real.cos (fun t => 1 - t ^ 2 / 2 + t ^ 4 / 24 - t ^ 6 / 720 + t ^ 8 / 40320)
      (fun t => -Real.sin t) (fun t => -t + t ^ 3 / 6 - t ^ 5 / 120 + t ^ 7 / 5040)
      Real.hasDerivAt_cos
      (fun t => by
        have h := ((((hasDerivAt_const t (1 : ℝ)).sub ((hasDerivAt_pow 2 t).div_const 2)).add
          ((hasDerivAt_pow 4 t).div_const 24)).sub ((hasDerivAt_pow 6 t).div_const 720)).add
          ((hasDerivAt_pow 8 t).div_const 40320)
        convert h using 1; norm_num; ring)
      (by norm_num) (fun t ht => by linarith [h7 t ht])
  have h9 : ∀ t, 0 ≤ t → Real.sin t ≤ t - t ^ 3 / 6 + t ^ 5 / 120 - t ^ 7 / 5040 + t ^ 9 / 362880 :=
    step Real.sin (fun t => t - t ^ 3 / 6 + t ^ 5 / 120 - t ^ 7 / 5040 + t ^ 9 / 362880)
      Real.cos (fun t => 1 - t ^ 2 / 2 + t ^ 4 / 24 - t ^ 6 / 720 + t ^ 8 / 40320)
      Real.hasDerivAt_sin
      (fun t => by
        have h := ((((hasDerivAt_id t).sub ((hasDerivAt_pow 3 t).div_const 6)).add
          ((hasDerivAt_pow 5 t).div_const 120)).sub ((hasDerivAt_pow 7 t).div_const 5040)).add
          ((hasDerivAt_pow 9 t).div_const 362880)
        convert h using 1
        · funext s; simp
        · norm_num; ring)
      (by norm_num) h8
  have h10 : ∀ t, 0 ≤ t →
      1 - t ^ 2 / 2 + t ^ 4 / 24 - t ^ 6 / 720 + t ^ 8 / 40320 - t ^ 10 / 3628800 ≤ Real.cos t :=
    step (fun t => 1 - t ^ 2 / 2 + t ^ 4 / 24 - t ^ 6 / 720 + t ^ 8 / 40320 - t ^ 10 / 3628800) Real.cos
      (fun t => -t + t ^ 3 / 6 - t ^ 5 / 120 + t ^ 7 / 5040 - t ^ 9 / 362880) (fun t => -Real.sin t)
      (fun t => by
        have h := (((((hasDerivAt_const t (1 : ℝ)).sub ((hasDerivAt_pow 2 t).div_const 2)).add
          ((hasDerivAt_pow 4 t).div_const 24)).sub ((hasDerivAt_pow 6 t).div_const 720)).add
          ((hasDerivAt_pow 8 t).div_const 40320)).sub ((hasDerivAt_pow 10 t).div_const 3628800)
        convert h using 1; norm_num; ring)
      Real.hasDerivAt_cos (by norm_num) (fun t ht => by linarith [h9 t ht])
  have h11 : ∀ t, 0 ≤ t →
      t - t ^ 3 / 6 + t ^ 5 / 120 - t ^ 7 / 5040 + t ^ 9 / 362880 - t ^ 11 / 39916800 ≤ Real.sin t :=
    step (fun t => t - t ^ 3 / 6 + t ^ 5 / 120 - t ^ 7 / 5040 + t ^ 9 / 362880 - t ^ 11 / 39916800) Real.sin
      (fun t => 1 - t ^ 2 / 2 + t ^ 4 / 24 - t ^ 6 / 720 + t ^ 8 / 40320 - t ^ 10 / 3628800) Real.cos
      (fun t => by
        have h := (((((hasDerivAt_id t).sub ((hasDerivAt_pow 3 t).div_const 6)).add
          ((hasDerivAt_pow 5 t).div_const 120)).sub ((hasDerivAt_pow 7 t).div_const 5040)).add
          ((hasDerivAt_pow 9 t).div_const 362880)).sub ((hasDerivAt_pow 11 t).div_const 39916800)
        convert h using 1
        · funext s; simp
        · norm_num; ring)
      Real.hasDerivAt_sin (by norm_num) h10
  exact ⟨⟨h3 x hx, h5 x hx⟩, ⟨h2 x hx, h4 x hx⟩, ⟨h10 x hx, h9 x hx⟩, ⟨h8 x hx, h11 x hx⟩⟩

/-- Self-contained 6-digit enclosure of `π` (`3.14159 < π < 3.14160`) from `sin_cos_taylor_bounds`
near `π/4` (`sin(π/4) = cos(π/4)`). -/
lemma pi_six_digit_bounds : (314159 / 10 ^ 5 : ℝ) < Real.pi ∧ Real.pi < (314160 / 10 ^ 5 : ℝ) := by
  have hlo_sin_lt_cos : Real.sin (314159 / 400000 : ℝ) < Real.cos (314159 / 400000 : ℝ) := by
    have hb := sin_cos_taylor_bounds (314159 / 400000 : ℝ) (by norm_num)
    have h1 := hb.2.2.1.1
    have h2 := hb.2.2.1.2
    norm_num at h1 h2 ⊢
    linarith
  have hhi_cos_lt_sin : Real.cos (314160 / 400000 : ℝ) < Real.sin (314160 / 400000 : ℝ) := by
    have hb := sin_cos_taylor_bounds (314160 / 400000 : ℝ) (by norm_num)
    have h1 := hb.2.2.2.1
    have h2 := hb.2.2.2.2
    norm_num at h1 h2 ⊢
    linarith
  have hpi2 : (2 : ℝ) ≤ Real.pi := Real.two_le_pi
  have hpi4 : Real.pi ≤ 4 := Real.pi_le_four
  have hlo : (314159 / 400000 : ℝ) < Real.pi / 4 := by
    by_contra h
    push Not at h
    have hsin : Real.sin (Real.pi / 4) ≤ Real.sin (314159 / 400000 : ℝ) :=
      Real.strictMonoOn_sin.monotoneOn ⟨by linarith, by linarith⟩ ⟨by linarith, by linarith⟩ h
    have hcos : Real.cos (314159 / 400000 : ℝ) ≤ Real.cos (Real.pi / 4) :=
      Real.strictAntiOn_cos.antitoneOn ⟨by linarith, by linarith⟩ ⟨by norm_num, by linarith⟩ h
    rw [Real.sin_pi_div_four] at hsin
    rw [Real.cos_pi_div_four] at hcos
    linarith
  have hhi : Real.pi / 4 < (314160 / 400000 : ℝ) := by
    by_contra h
    push Not at h
    have hsin : Real.sin (314160 / 400000 : ℝ) ≤ Real.sin (Real.pi / 4) :=
      Real.strictMonoOn_sin.monotoneOn ⟨by linarith, by linarith⟩ ⟨by linarith, by linarith⟩ h
    have hcos : Real.cos (Real.pi / 4) ≤ Real.cos (314160 / 400000 : ℝ) :=
      Real.strictAntiOn_cos.antitoneOn ⟨by norm_num, by linarith⟩ ⟨by linarith, by linarith⟩ h
    rw [Real.sin_pi_div_four] at hsin
    rw [Real.cos_pi_div_four] at hcos
    linarith
  constructor <;> linarith

/-- Elementary tangent-IVT theorem certifying that the unique principal signed
angle `θ ∈ (-π/2, π/2)` between rays `(a, b)` and `(x, y)` (positive dot product)
satisfies `-hi < 180 * θ / π < -lo`. -/
lemma clockwise_ray_degree_window (a b x y lo hi r_lo r_hi : ℝ)
    (_hdot : 0 < a * x + b * y) (_hdet : a * y - b * x < 0)
    (hlo0 : 0 ≤ lo) (hhi0 : 0 ≤ hi)
    (hrlo0 : 0 < r_lo) (hrlo1 : r_lo < 1) (hrhi0 : 0 < r_hi) (hrhi1 : r_hi < 1)
    (hlo_rad : lo * (314160 / 10 ^ 5 : ℝ) / 180 ≤ r_lo)
    (hhi_rad : r_hi ≤ hi * (314159 / 10 ^ 5 : ℝ) / 180)
    (hleft : (r_lo - r_lo ^ 3 / 6 + r_lo ^ 5 / 120) / (1 - r_lo ^ 2 / 2) <
      -(a * y - b * x) / (a * x + b * y))
    (hright : -(a * y - b * x) / (a * x + b * y) <
      (r_hi - r_hi ^ 3 / 6) / (1 - r_hi ^ 2 / 2 + r_hi ^ 4 / 24)) :
    ∃! θ, θ ∈ Ioo (-(Real.pi / 2)) (Real.pi / 2) ∧
      Real.tan θ = (a * y - b * x) / (a * x + b * y) ∧
      -hi < 180 * θ / Real.pi ∧ 180 * θ / Real.pi < -lo := by
  have hpi := pi_six_digit_bounds
  have htan_lo : Real.tan r_lo < -(a * y - b * x) / (a * x + b * y) := by
    have hb := sin_cos_taylor_bounds r_lo hrlo0.le
    have hcos_pos : 0 < 1 - r_lo ^ 2 / 2 := by nlinarith only [hrlo0, hrlo1]
    have hcos_gt : 0 < Real.cos r_lo := lt_of_lt_of_le hcos_pos hb.2.1.1
    rw [Real.tan_eq_sin_div_cos]
    have h1 : Real.sin r_lo / Real.cos r_lo ≤
        (r_lo - r_lo ^ 3 / 6 + r_lo ^ 5 / 120) / (1 - r_lo ^ 2 / 2) := by
      rw [div_le_div_iff₀ hcos_gt hcos_pos]
      have h3 : r_lo ^ 3 ≤ r_lo := by nlinarith only [hrlo0, hrlo1, sq_nonneg r_lo]
      have h5 : 0 ≤ r_lo ^ 5 := pow_nonneg hrlo0.le 5
      have hsn : 0 ≤ r_lo - r_lo ^ 3 / 6 + r_lo ^ 5 / 120 := by linarith
      nlinarith only [hb.1.2, hb.2.1.1, hcos_pos, hcos_gt, hsn]
    linarith only [h1, hleft]
  have htan_hi : -(a * y - b * x) / (a * x + b * y) < Real.tan r_hi := by
    have hb := sin_cos_taylor_bounds r_hi hrhi0.le
    have hcos_lo_pos : 0 < 1 - r_hi ^ 2 / 2 := by nlinarith only [hrhi0, hrhi1]
    have hcos_pos : 0 < 1 - r_hi ^ 2 / 2 + r_hi ^ 4 / 24 := by
      linarith only [hcos_lo_pos, pow_nonneg hrhi0.le 4]
    have hcos_gt : 0 < Real.cos r_hi := lt_of_lt_of_le hcos_lo_pos hb.2.1.1
    rw [Real.tan_eq_sin_div_cos]
    have h1 : (r_hi - r_hi ^ 3 / 6) / (1 - r_hi ^ 2 / 2 + r_hi ^ 4 / 24) ≤
        Real.sin r_hi / Real.cos r_hi := by
      rw [div_le_div_iff₀ hcos_pos hcos_gt]
      have h3 : r_hi ^ 3 ≤ r_hi := by nlinarith only [hrhi0, hrhi1, sq_nonneg r_hi]
      have hsn : 0 ≤ r_hi - r_hi ^ 3 / 6 := by linarith
      nlinarith only [hb.1.1, hb.2.1.2, hcos_pos, hcos_gt, hsn]
    linarith only [h1, hright]
  have hrle : r_lo ≤ r_hi := by
    by_contra h
    push Not at h
    have hmono := Real.strictMonoOn_tan.monotoneOn
      (show r_hi ∈ Ioo (-(Real.pi / 2)) (Real.pi / 2) by constructor <;> linarith only [hpi.1, hrhi0, hrhi1])
      (show r_lo ∈ Ioo (-(Real.pi / 2)) (Real.pi / 2) by constructor <;> linarith only [hpi.1, hrlo0, hrlo1])
      h.le
    linarith only [htan_lo, htan_hi, hmono]
  have hcont_tan : ContinuousOn Real.tan (Icc (-r_hi) (-r_lo)) := by
    rw [show Real.tan = fun s => Real.sin s / Real.cos s from funext Real.tan_eq_sin_div_cos]
    intro s hs
    have hcos_ne : Real.cos s ≠ 0 :=
      (Real.cos_pos_of_mem_Ioo ⟨by linarith only [hpi.1, hrhi1, hs.1],
        by linarith only [hpi.1, hrlo0, hs.2]⟩).ne'
    exact (Real.continuous_sin.continuousAt.div Real.continuous_cos.continuousAt hcos_ne).continuousWithinAt
  have ht_neg_lo : (a * y - b * x) / (a * x + b * y) < Real.tan (-r_lo) := by
    rw [Real.tan_neg]; rw [neg_div] at htan_lo; linarith only [htan_lo]
  have ht_neg_hi : Real.tan (-r_hi) < (a * y - b * x) / (a * x + b * y) := by
    rw [Real.tan_neg]; rw [neg_div] at htan_hi; linarith only [htan_hi]
  obtain ⟨θ, hθ_mem, hθ_eq⟩ := intermediate_value_Icc (by linarith only [hrle] : -r_hi ≤ -r_lo)
    hcont_tan ⟨ht_neg_hi.le, ht_neg_lo.le⟩
  have hθ_gt : -r_hi < θ := lt_of_le_of_ne hθ_mem.1 (by rintro rfl; linarith only [ht_neg_hi, hθ_eq])
  have hθ_lt : θ < -r_lo := lt_of_le_of_ne hθ_mem.2 (by rintro rfl; linarith only [ht_neg_lo, hθ_eq])
  have hθ_ioo : θ ∈ Ioo (-(Real.pi / 2)) (Real.pi / 2) :=
    ⟨by linarith only [hpi.1, hrhi1, hθ_gt], by linarith only [hpi.1, hrlo0, hθ_lt]⟩
  have hdeg_lo : -hi < 180 * θ / Real.pi := by
    apply (lt_div_iff₀ Real.pi_pos).mpr
    nlinarith only [hpi.1, hhi0, hhi_rad, hθ_gt]
  have hdeg_hi : 180 * θ / Real.pi < -lo := by
    apply (div_lt_iff₀ Real.pi_pos).mpr
    nlinarith only [hpi.2, hlo0, hlo_rad, hθ_lt]
  refine ⟨θ, ⟨hθ_ioo, hθ_eq, hdeg_lo, hdeg_hi⟩, ?_⟩
  intro θ' ⟨hθ'_ioo, hθ'_eq, _, _⟩
  exact Real.strictMonoOn_tan.injOn hθ'_ioo hθ_ioo (hθ'_eq.trans hθ_eq.symm)

/-- **Theorem 160 (`thm_160`, Axisymmetric No-Slip `144-Seed` Benchmark Tier — `GS-1` Stamped):**
Unifies the conditional continuum annular-witness return deadlines and stored
numerical ray verification with explicit scope separation:
1. **Tightened LP-dual Schur-complement continuum deadline (`0 < t_* < 0.248867499`):**
   Given external 160-bit Arb complement-energy enclosures (`0 ≤ H₂` and
   `H₂ ≤ -324/10^9` at cell `1,325` of width `1/16,000` past `0.166054999`),
   the continuum annular witness must equal its launch value strictly in
   `(0, 248867499 / 10^9)` — shaving `0.099` seconds off `0.347867499` and
   cutting the post-restart window by `> 54%` (`1325 / 2909 < 46 / 100`);
2. **Original restarted energy deadline (`0 < t_* < 0.347867499`):**
   Given external Arb energy bounds (`E ≤ 803850/10^9` and `804558/10^9 ≤ E`),
   the witness returns strictly in `(0, 347867499 / 10^9)`;
3. **Stored 7,040-mode numerical verification (NOT continuum PDE):**
   Unique interior crossing on an affine segment (`segmentExcess_unique_return`)
   and exact enclosure of the stored 7,040-mode dyadic ray pair in
   `(-0.0382075°, -0.0382065°)` (rounding to `-0.038207°`). -/
theorem thm_160_conditional_continuum_return_deadlines_and_dyadic_rays :
    ((166054999 / 10 ^ 9 : ℝ) + 1325 / 16000 = 248867499 / 10 ^ 9 ∧
     (347867499 / 10 ^ 9 : ℝ) - 248867499 / 10 ^ 9 = 99 / 1000 ∧
     (1325 : ℝ) / 2909 < 46 / 100) ∧
    (∀ (W : ℝ → ℝ) (seed s H₂ : ℝ),
      0 < s → s < 166054999 / 10 ^ 9 → seed < W s →
      ContinuousOn W (Icc 0 (248867499 / 10 ^ 9)) →
      ((∀ t ∈ Icc (166054999 / 10 ^ 9) (248867499 / 10 ^ 9), seed ≤ W t) →
        0 ≤ H₂ ∧ H₂ ≤ -(324 / 10 ^ 9 : ℝ)) →
      ∃ t ∈ Ioo 0 (248867499 / 10 ^ 9), W t = seed) ∧
    (∀ (W : ℝ → ℝ) (seed s E : ℝ),
      0 < s → s < 166054999 / 10 ^ 9 → seed < W s →
      ContinuousOn W (Icc 0 (347867499 / 10 ^ 9)) →
      ((∀ t ∈ Icc (166054999 / 10 ^ 9) (347867499 / 10 ^ 9), seed ≤ W t) →
        E ≤ 803850 / 10 ^ 9 ∧ 804558 / 10 ^ 9 ≤ E) →
      ∃ t ∈ Ioo 0 (347867499 / 10 ^ 9), W t = seed) ∧
    (∀ (a b d : ℝ), 0 < a → b < 0 → 0 ≤ d → d < a - b →
      ∃! s, s ∈ Ioo 0 1 ∧ segmentExcess a b d s = 0) ∧
    (∃! θ, θ ∈ Ioo (-(Real.pi / 2)) (Real.pi / 2) ∧
      Real.tan θ =
        ((25216621445623960 : ℝ) * 3428583339462719 - 3429897053128711 * 25333449019216680) /
        ((25216621445623960 : ℝ) * 25333449019216680 + 3429897053128711 * 3428583339462719) ∧
      -(76415 / 2000000 : ℝ) < 180 * θ / Real.pi ∧
      180 * θ / Real.pi < -(76413 / 2000000 : ℝ)) := by
  refine ⟨by norm_num, ?_, ?_, segmentExcess_unique_return, ?_⟩
  · intro W seed s H₂ hs0 hsb hup hcont hcomp
    exact actual_return_of_sustained_contradiction W seed s (166054999 / 10 ^ 9)
      (248867499 / 10 ^ 9) hs0 hsb (by norm_num) hup hcont (fun h => by
        obtain ⟨h0, hneg⟩ := hcomp h; linarith)
  · intro W seed s E hs0 hsb hup hcont henergy
    exact actual_return_of_sustained_contradiction W seed s (166054999 / 10 ^ 9)
      (347867499 / 10 ^ 9) hs0 hsb (by norm_num) hup hcont (fun h => by
        obtain ⟨hhi, hlo⟩ := henergy h; linarith)
  · exact clockwise_ray_degree_window
      25216621445623960 3429897053128711 25333449019216680 3428583339462719
      (76413 / 2000000) (76415 / 2000000) (666835 / 10 ^ 9) (666845 / 10 ^ 9)
      (by norm_num) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Section 6: Module 49 Master Synthesis (`thm_161`) -/

/-- **Theorem 161 (`thm_161`, Module 49 Master Synthesis):**
Bundles all Chart-Local `8/8 GS-1..GS-8 GREEN` theorems (`thm_156`, `thm_157`,
`thm_158`) with the explicitly `GS-1`-stamped axisymmetric no-slip `144-Seed`
continuum launch-pressure, tightened return-deadline (`0 < t_* < 0.248867499`),
and stored 7,040-mode dyadic ray verifications (`thm_159`, `thm_160`). -/
theorem thm_161_module49_continuum_return_and_linked_trajectories_master_synthesis
    (h₂ h₄ : ℝ) :
    -- Tier 1 (Chart-Local 8/8 GREEN): Transported-ray determinant & overlap stability
    (∀ (a b c w z s : ℝ) (h : Q), s * s = 1 / 2 →
      let g : Q := ⟨a, b, c, 0⟩
      let q : Q := ⟨w, 0, 0, z⟩
      let n := adjoint h qk
      let p := (s * h.re, s * (star g * h).re)
      let x := (s * (h * q).re, s * (star g * (h * q)).re)
      4 * (p.1 * x.2 - p.2 * x.1) = z * (b * n.imI + c * n.imJ)) ∧
    -- Tier 1 (Chart-Local 8/8 GREEN): LP spectral+Schur duality & arrow-Sylvester barrier
    (∀ (X Y Z H₂ B H_gap lam48 δ c₁ c₂ α₁ α₂ : ℝ),
      0 ≤ X → 0 ≤ Y → 0 ≤ α₁ → 0 ≤ α₂ →
      H_gap * (H₂ - Z) ≤ c₁ * X + Y →
      B - Z / 2 ≤ (1 + δ) * X + c₂ * Y →
      α₁ * c₁ + α₂ * (1 + δ) ≤ 1 → α₁ + α₂ * c₂ ≤ 1 →
      α₁ * H_gap * H₂ + α₂ * B - (α₁ * H_gap + α₂ / 2 - lam48) * Z ≤
        lam48 * Z + X + Y) ∧
    (∀ (rr tt pp off az s v₁ v₂ v₃ : ℝ),
      0 < s + tt → 0 < s + pp →
      off ^ 2 / (s + tt) + az ^ 2 / (s + pp) ≤ s + rr →
      -(rr * v₁ ^ 2 + tt * v₂ ^ 2 + pp * v₃ ^ 2 + 2 * off * v₁ * v₂ + 2 * az * v₁ * v₃) ≤
        s * (v₁ ^ 2 + v₂ ^ 2 + v₃ ^ 2)) ∧
    -- Tier 2 (Axisymmetric No-Slip 144-Seed, GS-1 Stamped): Launch pressure & curvature
    (Matrix.trace seed144CoreMatrix = 0 ∧
     Matrix.trace (seed144CoreMatrix * seed144CoreMatrix) = -(1 / 2 : ℝ) ∧
     (∫ μ in (-1 : ℝ)..1, (1 - μ ^ 2) * (1 - 5 * μ ^ 2)) = 0 ∧
     ((-(22478518 / 10 ^ 8 : ℝ) < h₂ ∧ h₂ < -(22470473 / 10 ^ 8 : ℝ)) →
       (256548 / 10 ^ 5 : ℝ) < 5 / 3 - 4 * h₂ ∧ 5 / 3 - 4 * h₂ < (256581 / 10 ^ 5 : ℝ))) ∧
    -- Tier 2 (Axisymmetric No-Slip 144-Seed, GS-1 Stamped): Tightened continuum deadline 0 < t_* < 0.248867499
    (∀ (W : ℝ → ℝ) (seed s H₂ : ℝ),
      0 < s → s < 166054999 / 10 ^ 9 → seed < W s →
      ContinuousOn W (Icc 0 (248867499 / 10 ^ 9)) →
      ((∀ t ∈ Icc (166054999 / 10 ^ 9) (248867499 / 10 ^ 9), seed ≤ W t) →
        0 ≤ H₂ ∧ H₂ ≤ -(324 / 10 ^ 9 : ℝ)) →
      ∃ t ∈ Ioo 0 (248867499 / 10 ^ 9), W t = seed) ∧
    -- Numerical 7,040-mode ray verification (explicitly non-continuum)
    (∃! θ, θ ∈ Ioo (-(Real.pi / 2)) (Real.pi / 2) ∧
      Real.tan θ =
        ((25216621445623960 : ℝ) * 3428583339462719 - 3429897053128711 * 25333449019216680) /
        ((25216621445623960 : ℝ) * 25333449019216680 + 3429897053128711 * 3428583339462719) ∧
      -(76415 / 2000000 : ℝ) < 180 * θ / Real.pi ∧
      180 * θ / Real.pi < -(76413 / 2000000 : ℝ)) := by
  have h157 := thm_157_transported_ray_determinant_overlap_and_angle_stability
  have h158 := thm_158_schur_complement_lp_duality_and_arrow_sylvester_barriers
  have h159 := thm_159_noslip_144seed_launch_pressure_and_annular_curvature h₂ h₄
  have h160 := thm_160_conditional_continuum_return_deadlines_and_dyadic_rays
  exact ⟨h157.2.2.1, h158.1, h158.2.2.1,
    ⟨h159.1, h159.2.1, h159.2.2.2.2.1, h159.2.2.2.2.2.2⟩,
    h160.2.1, h160.2.2.2.2⟩

end

end F02NavierStokes.ContinuumReturnAndLinkedTrajectories
