import LinkedTower.Curvature
import Mathlib.MeasureTheory.Integral.DivergenceTheorem
import Mathlib.Analysis.Calculus.FDeriv.Pow
import Mathlib.Analysis.Calculus.FDeriv.Prod
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-!
# The actual connection's scalar Stokes / spherical-area bridge

Source: the Tower proof note Theorem A(ii), equations (potential), (stereo).
The generic Green theorem below is derived from mathlib's divergence theorem;
no boundary-integral/area equality is supplied as a hypothesis.
Signed bounds are retained, with the boundary oriented bottom/right/top/left.
-/
namespace LinkedTower.AreaStokes

open Set MeasureTheory
open scoped Interval
noncomputable section

abbrev Plane := ℝ × ℝ
abbrev Covector := Plane →L[ℝ] ℝ

def boundary (P Q : Plane → ℝ) (a c b d : ℝ) : ℝ :=
  (∫ s in a..b, P (s,c)) + (∫ t in c..d, Q (b,t)) -
    (∫ s in a..b, P (s,d)) - (∫ t in c..d, Q (a,t))

/-- Genuine Green/Stokes theorem for a general pulled-back scalar one-form. -/
theorem green (P Q : Plane → ℝ) (P' Q' : Plane → Covector) (a c b d : ℝ)
    (hP : ContinuousOn P (uIcc a b ×ˢ uIcc c d))
    (hQ : ContinuousOn Q (uIcc a b ×ˢ uIcc c d))
    (hdP : ∀ z ∈ Ioo (min a b) (max a b) ×ˢ Ioo (min c d) (max c d),
      HasFDerivAt P (P' z) z)
    (hdQ : ∀ z ∈ Ioo (min a b) (max a b) ×ˢ Ioo (min c d) (max c d),
      HasFDerivAt Q (Q' z) z)
    (hi : IntegrableOn (fun z => Q' z (1,0) - P' z (0,1))
      (uIcc a b ×ˢ uIcc c d)) :
    boundary P Q a c b d =
      ∫ s in a..b, ∫ t in c..d, Q' (s,t) (1,0) - P' (s,t) (0,1) := by
  have h := MeasureTheory.integral2_divergence_prod_of_hasFDerivAt
    Q (fun z => -P z) Q' (fun z => -P' z) a c b d
    hQ hP.neg hdQ (fun z hz => (hdP z hz).neg) (by simpa [sub_eq_add_neg] using hi)
  simp only [neg_apply, intervalIntegral.integral_neg] at h
  unfold boundary
  linear_combination -h

def denominator (z : Plane) : ℝ := 1 + z.1 ^ 2 + z.2 ^ 2
def P (z : Plane) : ℝ := -z.2 / denominator z
def Q (z : Plane) : ℝ := z.1 / denominator z
def areaDensity (z : Plane) : ℝ := 4 / denominator z ^ 2
def sphericalArea (a c b d : ℝ) : ℝ :=
  ∫ s in a..b, ∫ t in c..d, areaDensity (s,t)

def dx : Covector := ContinuousLinearMap.fst ℝ ℝ ℝ
def dy : Covector := ContinuousLinearMap.snd ℝ ℝ ℝ
def dDenominator (z : Plane) : Covector := (2*z.1) • dx + (2*z.2) • dy
def dP (z : Plane) : Covector :=
  (-1 / denominator z) • dy + (z.2 / denominator z ^ 2) • dDenominator z
def dQ (z : Plane) : Covector :=
  (1 / denominator z) • dx - (z.1 / denominator z ^ 2) • dDenominator z

theorem denominator_positive (z : Plane) : 0 < denominator z := by
  unfold denominator
  nlinarith [sq_nonneg z.1, sq_nonneg z.2]

theorem denominator_nonzero (z : Plane) : denominator z ≠ 0 :=
  ne_of_gt (denominator_positive z)

theorem hasFDerivAt_denominator (z : Plane) :
    HasFDerivAt denominator (dDenominator z) z := by
  have hx : HasFDerivAt (fun z : Plane => z.1) dx z := hasFDerivAt_fst
  have hy : HasFDerivAt (fun z : Plane => z.2) dy z := hasFDerivAt_snd
  change HasFDerivAt (fun w : Plane => 1 + w.1 ^ 2 + w.2 ^ 2)
    ((2*z.1) • dx + (2*z.2) • dy) z
  convert! ((hasFDerivAt_const (1 : ℝ) z).add (hx.pow 2)).add (hy.pow 2) using 1; simp

theorem hasFDerivAt_P (z : Plane) : HasFDerivAt P (dP z) z := by
  have hy : HasFDerivAt (fun z : Plane => z.2) dy z := hasFDerivAt_snd
  have hinv := (hasDerivAt_inv (denominator_nonzero z)).comp_hasFDerivAt z
    (hasFDerivAt_denominator z)
  convert hy.neg.mul hinv using 1
  · ext w
    simp [P, div_eq_mul_inv, Function.comp_def]
  · apply ContinuousLinearMap.ext
    intro w
    simp [dP, smul_eq_mul]
    field_simp
    ring

theorem hasFDerivAt_Q (z : Plane) : HasFDerivAt Q (dQ z) z := by
  have hx : HasFDerivAt (fun z : Plane => z.1) dx z := hasFDerivAt_fst
  have hinv := (hasDerivAt_inv (denominator_nonzero z)).comp_hasFDerivAt z
    (hasFDerivAt_denominator z)
  convert hx.mul hinv using 1
  · ext w
    simp [Q, div_eq_mul_inv, Function.comp_def]
  · apply ContinuousLinearMap.ext
    intro w
    simp [dQ, smul_eq_mul]
    field_simp
    ring

theorem scalar_curl (z : Plane) :
    dQ z (1,0) - dP z (0,1) = areaDensity z / 2 := by
  have hn := denominator_nonzero z
  simp [dQ, dP, dDenominator, dx, dy, areaDensity]
  field_simp
  dsimp [denominator]
  ring

theorem continuous_areaDensity : Continuous areaDensity := by
  unfold areaDensity
  apply continuous_const.div
  · exact ((continuous_const.add (continuous_fst.pow 2)).add (continuous_snd.pow 2)).pow 2
  · intro z
    exact pow_ne_zero 2 (denominator_nonzero z)

/-- The scalar circulation is one half of independently defined unit-sphere area. -/
theorem rectangle_area_stokes (a c b d : ℝ) :
    boundary P Q a c b d = sphericalArea a c b d / 2 := by
  have hP : Continuous P := continuous_iff_continuousAt.mpr
    (fun z => (hasFDerivAt_P z).continuousAt)
  have hQ : Continuous Q := continuous_iff_continuousAt.mpr
    (fun z => (hasFDerivAt_Q z).continuousAt)
  have hi : IntegrableOn (fun z => dQ z (1,0) - dP z (0,1))
      (uIcc a b ×ˢ uIcc c d) := by
    simp only [scalar_curl]
    exact (continuous_areaDensity.div_const 2).continuousOn.integrableOn_compact
      (isCompact_uIcc.prod isCompact_uIcc)
  rw [green P Q dP dQ a c b d hP.continuousOn hQ.continuousOn
    (fun z _ => hasFDerivAt_P z) (fun z _ => hasFDerivAt_Q z) hi]
  simp only [scalar_curl, intervalIntegral.integral_div, sphericalArea]

/-! The density is derived from the actual stereographic map into the unit sphere. -/

def sphere0 (z : Plane) : ℝ := 2 / denominator z - 1
def sphere1 (z : Plane) : ℝ := 2 * Q z
def sphere2 (z : Plane) : ℝ := -2 * P z
def dSphere0 (z : Plane) : Covector := (-2 / denominator z ^ 2) • dDenominator z
def dSphere1 (z : Plane) : Covector := (2 : ℝ) • dQ z
def dSphere2 (z : Plane) : Covector := (-2 : ℝ) • dP z

theorem stereographic_on_unit_sphere (z : Plane) :
    sphere0 z ^ 2 + sphere1 z ^ 2 + sphere2 z ^ 2 = 1 := by
  have hn := denominator_nonzero z
  simp only [sphere0, sphere1, sphere2, P, Q]
  field_simp
  dsimp [denominator]
  ring

theorem hasFDerivAt_sphere0 (z : Plane) : HasFDerivAt sphere0 (dSphere0 z) z := by
  have hi := (hasDerivAt_inv (denominator_nonzero z)).comp_hasFDerivAt z
    (hasFDerivAt_denominator z)
  convert! (hi.const_mul 2).sub (hasFDerivAt_const (1 : ℝ) z) using 1
  apply ContinuousLinearMap.ext
  intro w
  simp [dSphere0, smul_eq_mul]
  ring

theorem hasFDerivAt_sphere1 (z : Plane) : HasFDerivAt sphere1 (dSphere1 z) z :=
  (hasFDerivAt_Q z).const_mul 2

theorem hasFDerivAt_sphere2 (z : Plane) : HasFDerivAt sphere2 (dSphere2 z) z :=
  (hasFDerivAt_P z).const_mul (-2)

def metricGram (z u v : Plane) : ℝ :=
  dSphere0 z u * dSphere0 z v + dSphere1 z u * dSphere1 z v +
    dSphere2 z u * dSphere2 z v

/-- Exact first fundamental form of the actual unit-sphere stereographic map. -/
theorem stereographic_metric (z u v : Plane) :
    metricGram z u v = areaDensity z * (u.1 * v.1 + u.2 * v.2) := by
  have hn := denominator_nonzero z
  simp [metricGram, dSphere0, dSphere1, dSphere2, dP, dQ, dDenominator, dx, dy,
    areaDensity]
  field_simp
  dsimp [denominator]
  ring

/-- The declared area density is exactly the positive square-root Gram density. -/
theorem spherical_area_density (z : Plane) :
    Real.sqrt (metricGram z (1,0) (1,0) * metricGram z (0,1) (0,1) -
      metricGram z (1,0) (0,1) ^ 2) = areaDensity z := by
  have hp : 0 ≤ areaDensity z := div_nonneg (by norm_num) (sq_nonneg _)
  simp only [stereographic_metric]
  norm_num
  rw [← pow_two, Real.sqrt_sq hp]

/-- A regular parametrized chart has actual first/second derivatives, with compatible
mixed partials. These are analytic admissibility data, not an area/holonomy equality. -/
structure Parametrization where
  x : Plane → ℝ
  y : Plane → ℝ
  xs : Plane → ℝ
  xt : Plane → ℝ
  ys : Plane → ℝ
  yt : Plane → ℝ
  Dx : Plane → Covector
  Dy : Plane → Covector
  Dxs : Plane → Covector
  Dxt : Plane → Covector
  Dys : Plane → Covector
  Dyt : Plane → Covector
  hx : ∀ z, HasFDerivAt x (Dx z) z
  hy : ∀ z, HasFDerivAt y (Dy z) z
  hxs : ∀ z, HasFDerivAt xs (Dxs z) z
  hxt : ∀ z, HasFDerivAt xt (Dxt z) z
  hys : ∀ z, HasFDerivAt ys (Dys z) z
  hyt : ∀ z, HasFDerivAt yt (Dyt z) z
  x_s : ∀ z, Dx z (1,0) = xs z
  x_t : ∀ z, Dx z (0,1) = xt z
  y_s : ∀ z, Dy z (1,0) = ys z
  y_t : ∀ z, Dy z (0,1) = yt z
  mixed_x : ∀ z, Dxt z (1,0) = Dxs z (0,1)
  mixed_y : ∀ z, Dyt z (1,0) = Dys z (0,1)

namespace Parametrization

def D (f : Parametrization) (z : Plane) : ℝ := 1 + f.x z ^ 2 + f.y z ^ 2
def dD (f : Parametrization) (z : Plane) : Covector :=
  (2*f.x z) • f.Dx z + (2*f.y z) • f.Dy z
def Ns (f : Parametrization) (z : Plane) : ℝ := f.x z * f.ys z - f.y z * f.xs z
def Nt (f : Parametrization) (z : Plane) : ℝ := f.x z * f.yt z - f.y z * f.xt z
def dNs (f : Parametrization) (z : Plane) : Covector :=
  (f.x z • f.Dys z + f.ys z • f.Dx z) - (f.y z • f.Dxs z + f.xs z • f.Dy z)
def dNt (f : Parametrization) (z : Plane) : Covector :=
  (f.x z • f.Dyt z + f.yt z • f.Dx z) - (f.y z • f.Dxt z + f.xt z • f.Dy z)
def pulledP (f : Parametrization) (z : Plane) : ℝ := f.Ns z / f.D z
def pulledQ (f : Parametrization) (z : Plane) : ℝ := f.Nt z / f.D z
def dPulledP (f : Parametrization) (z : Plane) : Covector :=
  f.Ns z • (-(f.D z ^ 2)⁻¹ • f.dD z) + (f.D z)⁻¹ • f.dNs z
def dPulledQ (f : Parametrization) (z : Plane) : Covector :=
  f.Nt z • (-(f.D z ^ 2)⁻¹ • f.dD z) + (f.D z)⁻¹ • f.dNt z
def jacobian (f : Parametrization) (z : Plane) : ℝ := f.xs z * f.yt z - f.xt z * f.ys z
def signedAreaDensity (f : Parametrization) (z : Plane) : ℝ := 4 * f.jacobian z / f.D z ^ 2
def signedArea (f : Parametrization) (a c b d : ℝ) : ℝ :=
  ∫ s in a..b, ∫ t in c..d, f.signedAreaDensity (s,t)

theorem D_positive (f : Parametrization) (z : Plane) : 0 < f.D z := by
  unfold D
  nlinarith [sq_nonneg (f.x z), sq_nonneg (f.y z)]

theorem hasFDerivAt_D (f : Parametrization) (z : Plane) :
    HasFDerivAt f.D (f.dD z) z := by
  change HasFDerivAt (fun w : Plane => 1 + f.x w ^ 2 + f.y w ^ 2)
    ((2*f.x z) • f.Dx z + (2*f.y z) • f.Dy z) z
  convert! ((hasFDerivAt_const (1 : ℝ) z).add ((f.hx z).pow 2)).add ((f.hy z).pow 2)
    using 1; simp

theorem hasFDerivAt_Ns (f : Parametrization) (z : Plane) :
    HasFDerivAt f.Ns (f.dNs z) z :=
  ((f.hx z).mul (f.hys z)).sub ((f.hy z).mul (f.hxs z))

theorem hasFDerivAt_Nt (f : Parametrization) (z : Plane) :
    HasFDerivAt f.Nt (f.dNt z) z :=
  ((f.hx z).mul (f.hyt z)).sub ((f.hy z).mul (f.hxt z))

theorem hasFDerivAt_pulledP (f : Parametrization) (z : Plane) :
    HasFDerivAt f.pulledP (f.dPulledP z) z := by
  have hi := (hasDerivAt_inv (ne_of_gt (f.D_positive z))).comp_hasFDerivAt z (f.hasFDerivAt_D z)
  unfold pulledP dPulledP
  convert! (f.hasFDerivAt_Ns z).mul hi using 1

theorem hasFDerivAt_pulledQ (f : Parametrization) (z : Plane) :
    HasFDerivAt f.pulledQ (f.dPulledQ z) z := by
  have hi := (hasDerivAt_inv (ne_of_gt (f.D_positive z))).comp_hasFDerivAt z (f.hasFDerivAt_D z)
  unfold pulledQ dPulledQ
  convert! (f.hasFDerivAt_Nt z).mul hi using 1

/-- The pullback's actual derivative yields its Jacobian-weighted spherical area. -/
theorem pulled_curl (f : Parametrization) (z : Plane) :
    f.dPulledQ z (1,0) - f.dPulledP z (0,1) = f.signedAreaDensity z / 2 := by
  have hn := ne_of_gt (f.D_positive z)
  simp only [dPulledQ, dPulledP, dD, dNt, dNs, add_apply,
    sub_apply, smul_apply, smul_eq_mul,
    f.x_s, f.x_t, f.y_s, f.y_t, f.mixed_x, f.mixed_y]
  dsimp [signedAreaDensity, jacobian, Ns, Nt]
  field_simp
  dsimp [D]
  ring

theorem continuous_signedAreaDensity (f : Parametrization) : Continuous f.signedAreaDensity := by
  have hx : Continuous f.x := continuous_iff_continuousAt.mpr (fun z => (f.hx z).continuousAt)
  have hy : Continuous f.y := continuous_iff_continuousAt.mpr (fun z => (f.hy z).continuousAt)
  have hxs : Continuous f.xs := continuous_iff_continuousAt.mpr (fun z => (f.hxs z).continuousAt)
  have hxt : Continuous f.xt := continuous_iff_continuousAt.mpr (fun z => (f.hxt z).continuousAt)
  have hys : Continuous f.ys := continuous_iff_continuousAt.mpr (fun z => (f.hys z).continuousAt)
  have hyt : Continuous f.yt := continuous_iff_continuousAt.mpr (fun z => (f.hyt z).continuousAt)
  unfold signedAreaDensity jacobian D
  exact (continuous_const.mul ((hxs.mul hyt).sub (hxt.mul hys))).div
    (((continuous_const.add (hx.pow 2)).add (hy.pow 2)).pow 2)
    (fun z => pow_ne_zero 2 (ne_of_gt (f.D_positive z)))

/-- Stokes for a genuinely parametrized patch, including winding and orientation
through the signed Jacobian. No equality of area and circulation is assumed. -/
theorem area_stokes (f : Parametrization) (a c b d : ℝ) :
    boundary f.pulledP f.pulledQ a c b d = f.signedArea a c b d / 2 := by
  have hp : Continuous f.pulledP := continuous_iff_continuousAt.mpr
    (fun z => (f.hasFDerivAt_pulledP z).continuousAt)
  have hq : Continuous f.pulledQ := continuous_iff_continuousAt.mpr
    (fun z => (f.hasFDerivAt_pulledQ z).continuousAt)
  have hi : IntegrableOn (fun z => f.dPulledQ z (1,0) - f.dPulledP z (0,1))
      (uIcc a b ×ˢ uIcc c d) := by
    simp only [f.pulled_curl]
    exact (f.continuous_signedAreaDensity.div_const 2).continuousOn.integrableOn_compact
      (isCompact_uIcc.prod isCompact_uIcc)
  rw [green _ _ _ _ a c b d hp.continuousOn hq.continuousOn
    (fun z _ => f.hasFDerivAt_pulledP z) (fun z _ => f.hasFDerivAt_pulledQ z) hi]
  simp only [f.pulled_curl, intervalIntegral.integral_div, signedArea]

end Parametrization

end
end LinkedTower.AreaStokes
