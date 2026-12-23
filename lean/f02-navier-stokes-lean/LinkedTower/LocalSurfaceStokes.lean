import LinkedTower.Sp2Area
import LinkedTower.SphereChart
import Mathlib.Analysis.Calculus.FDeriv.Symmetric

/-!
# Stokes for actual locally C² parametrized spherical cells

All regularity is required only on an open neighborhood of the parameter
rectangle. The pullback uses actual first derivatives; Schwarz symmetry is
derived from C² regularity, rather than included in the caller's data.
-/
namespace LinkedTower.LocalSurfaceStokes
open Set MeasureTheory
open LinkedTower.AreaStokes LinkedTower.Sp2Transfer
open scoped Interval Topology
noncomputable section

def pulled (f : Plane → Plane) (v z : Plane) : ℝ :=
  P (f z) * (fderiv ℝ f z v).1 + Q (f z) * (fderiv ℝ f z v).2

/-- This is the existing quaternion-plane connection evaluated on the actual tangent. -/
theorem pulled_eq_connection (f : Plane → Plane) (v z : Plane) :
    pulled f v z = EdgeParametrization.connection (f z) (fderiv ℝ f z v) := by
  simp only [pulled, P, Q, EdgeParametrization.connection, denominator, div_eq_mul_inv]
  ring

def dPulled (f : Plane → Plane) (v z : Plane) : Covector :=
  P (f z) • (dx.comp ((fderiv ℝ (fderiv ℝ f) z).flip v)) +
    (fderiv ℝ f z v).1 • ((dP (f z)).comp (fderiv ℝ f z)) +
  (Q (f z) • (dy.comp ((fderiv ℝ (fderiv ℝ f) z).flip v)) +
    (fderiv ℝ f z v).2 • ((dQ (f z)).comp (fderiv ℝ f z)))

def signedDensity (f : Plane → Plane) (z : Plane) : ℝ :=
  areaDensity (f z) *
    ((fderiv ℝ f z (1,0)).1 * (fderiv ℝ f z (0,1)).2 -
      (fderiv ℝ f z (1,0)).2 * (fderiv ℝ f z (0,1)).1)

def signedArea (f : Plane → Plane) (a c b d : ℝ) : ℝ :=
  ∫ s in a..b, ∫ t in c..d, signedDensity f (s,t)

theorem hasFDerivAt_pulled (f : Plane → Plane) (v z : Plane)
    (hf : ContDiffAt ℝ 2 f z) :
    HasFDerivAt (pulled f v) (dPulled f v z) z := by
  have hd := (hf.differentiableAt (by norm_num)).hasFDerivAt
  have hdd := ((hf.fderiv_right (m := 1) (by norm_num)).differentiableAt
    (by norm_num)).hasFDerivAt
  have he : HasFDerivAt (fun w => fderiv ℝ f w v)
      ((fderiv ℝ (fderiv ℝ f) z).flip v) z := by
    simpa using hdd.clm_apply (hasFDerivAt_const v z)
  exact (((hasFDerivAt_P (f z)).comp z hd).mul he.fst).add
    (((hasFDerivAt_Q (f z)).comp z hd).mul he.snd)

theorem covector_coordinates (l : Covector) (v : Plane) :
    l v = v.1*l (1,0) + v.2*l (0,1) := by
  have h : v = v.1 • ((1,0) : Plane) + v.2 • ((0,1) : Plane) := by
    ext <;> simp
  rw [h, map_add, map_smul, map_smul]
  simp

theorem pulled_curl (f : Plane → Plane) (z : Plane)
    (hf : ContDiffAt ℝ 2 f z) :
    dPulled f (0,1) z (1,0) - dPulled f (1,0) z (0,1) =
      signedDensity f z / 2 := by
  have hsym := hf.isSymmSndFDerivAt (by norm_num)
  have hm := hsym ((1,0) : Plane) ((0,1) : Plane)
  simp only [dPulled, add_apply, smul_apply, smul_eq_mul,
    ContinuousLinearMap.comp_apply, ContinuousLinearMap.flip_apply, dx, dy,
    hm]
  rw [covector_coordinates (dP (f z)) (fderiv ℝ f z (1,0)),
    covector_coordinates (dP (f z)) (fderiv ℝ f z (0,1)),
    covector_coordinates (dQ (f z)) (fderiv ℝ f z (1,0)),
    covector_coordinates (dQ (f z)) (fderiv ℝ f z (0,1))]
  have hc := scalar_curl (f z)
  dsimp [signedDensity]
  linear_combination
    ((fderiv ℝ f z (1,0)).1*(fderiv ℝ f z (0,1)).2 -
      (fderiv ℝ f z (1,0)).2*(fderiv ℝ f z (0,1)).1) * hc


theorem continuousOn_pulled (f : Plane → Plane) (U : Set Plane)
    (hU : IsOpen U) (hf : ContDiffOn ℝ 2 f U) (v : Plane) :
    ContinuousOn (pulled f v) U := by
  have hp : Continuous P := continuous_iff_continuousAt.mpr
    (fun z => (hasFDerivAt_P z).continuousAt)
  have hq : Continuous Q := continuous_iff_continuousAt.mpr
    (fun z => (hasFDerivAt_Q z).continuousAt)
  have hd := hf.continuousOn_fderiv_of_isOpen hU (by norm_num)
  have he : ContinuousOn (fun z => fderiv ℝ f z v) U :=
    hd.clm_apply continuousOn_const
  exact ((hp.comp_continuousOn hf.continuousOn).mul he.fst).add
    ((hq.comp_continuousOn hf.continuousOn).mul he.snd)

theorem continuousOn_signedDensity (f : Plane → Plane) (U : Set Plane)
    (hU : IsOpen U) (hf : ContDiffOn ℝ 2 f U) :
    ContinuousOn (signedDensity f) U := by
  have hd := hf.continuousOn_fderiv_of_isOpen hU (by norm_num)
  have he (v : Plane) : ContinuousOn (fun z => fderiv ℝ f z v) U :=
    hd.clm_apply continuousOn_const
  exact (continuous_areaDensity.comp_continuousOn hf.continuousOn).mul
    (((he (1,0)).fst.mul (he (0,1)).snd).sub
      ((he (1,0)).snd.mul (he (0,1)).fst))

/-- Local smoothness automatically supplies all analytic Green hypotheses. -/
theorem local_area_stokes (f : Plane → Plane) (U : Set Plane)
    (hU : IsOpen U) (hf : ContDiffOn ℝ 2 f U) (a c b d : ℝ)
    (hrect : uIcc a b ×ˢ uIcc c d ⊆ U) :
    boundary (pulled f (1,0)) (pulled f (0,1)) a c b d =
      signedArea f a c b d / 2 := by
  have hpoint (z : Plane) (hz : z ∈ U) : ContDiffAt ℝ 2 f z :=
    (hf z hz).contDiffAt (hU.mem_nhds hz)
  have hinner : Ioo (min a b) (max a b) ×ˢ Ioo (min c d) (max c d) ⊆ U := by
    intro z hz
    exact hrect ⟨⟨hz.1.1.le, hz.1.2.le⟩, ⟨hz.2.1.le, hz.2.2.le⟩⟩
  have hi : IntegrableOn
      (fun z => dPulled f (0,1) z (1,0) - dPulled f (1,0) z (0,1))
      (uIcc a b ×ˢ uIcc c d) := by
    have hc : ContinuousOn
        (fun z => dPulled f (0,1) z (1,0) - dPulled f (1,0) z (0,1))
        (uIcc a b ×ˢ uIcc c d) := by
      apply (((continuousOn_signedDensity f U hU hf).mono hrect).div_const 2).congr
      intro z hz
      exact pulled_curl f z (hpoint z (hrect hz))
    exact hc.integrableOn_compact (isCompact_uIcc.prod isCompact_uIcc)
  rw [green (pulled f (1,0)) (pulled f (0,1))
    (dPulled f (1,0)) (dPulled f (0,1)) a c b d
    ((continuousOn_pulled f U hU hf (1,0)).mono hrect)
    ((continuousOn_pulled f U hU hf (0,1)).mono hrect)
    (fun z hz => hasFDerivAt_pulled f (1,0) z (hpoint z (hinner hz)))
    (fun z hz => hasFDerivAt_pulled f (0,1) z (hpoint z (hinner hz))) hi]
  calc
    _ = ∫ s in a..b, ∫ t in c..d, signedDensity f (s,t) / 2 := by
      apply intervalIntegral.integral_congr
      intro s hs
      apply intervalIntegral.integral_congr
      intro t ht
      exact pulled_curl f (s,t) (hpoint (s,t) (hrect ⟨hs,ht⟩))
    _ = signedArea f a c b d / 2 := by
      simp only [intervalIntegral.integral_div, signedArea]

/-- The pullback density is the actual oriented sphere position/tangent triple. -/
theorem physical_signedDensity (frame : Fin 3 → Base)
    (hframe : ∀ i j, baseInner (frame i) (frame j) = if i=j then 1 else 0)
    (f : Plane → Plane) (z : Plane) (hf : DifferentiableAt ℝ f z) :
    signedSphereDensity frame (sphereFrameMap frame (f z))
      (fderiv ℝ (fun w => sphereFrameMap frame (f w)) z (1,0))
      (fderiv ℝ (fun w => sphereFrameMap frame (f w)) z (0,1)) =
      signedDensity f z := by
  have hd : fderiv ℝ (fun w => sphereFrameMap frame (f w)) z =
      (sphereFrameDerivative frame (f z)).comp (fderiv ℝ f z) := by
    exact ((sphereFrame_hasFDerivAt frame (f z)).comp z hf.hasFDerivAt).fderiv
  rw [hd]
  exact sphereFrame_signed_density frame hframe (f z)
    (fderiv ℝ f z (1,0)) (fderiv ℝ f z (0,1))


abbrev Vec := Fin 3 → ℝ

/-- The south chart flips two axes and therefore preserves orientation. -/
def chartFlip (south : Bool) (q : Vec) : Vec :=
  if south then ![-q 0, q 1, -q 2] else q

def chartCoordinates (south : Bool) (q : Vec) : Plane :=
  SphereChart.stereographic (chartFlip south q)

def chartRegion (south : Bool) (q : Plane → Vec) (U : Set Plane) : Set Plane :=
  U ∩ {z | 0 < 1 + chartFlip south (q z) 0}

theorem chartFlip_involutive (south : Bool) (q : Vec) :
    chartFlip south (chartFlip south q) = q := by
  cases south <;> funext i <;> fin_cases i <;> simp [chartFlip]

theorem chartFlip_unit (south : Bool) (q : Vec) (hq : ∑ i, (q i)^2 = 1) :
    ∑ i, (chartFlip south q i)^2 = 1 := by
  cases south <;> simpa [chartFlip, Fin.sum_univ_succ] using hq

theorem chartFlip_triple (south : Bool) (p v w : Vec) :
    triple (chartFlip south p) (chartFlip south v) (chartFlip south w) =
      triple p v w := by
  cases south <;> simp [chartFlip, triple]
  ring

theorem chartCoordinates_inverse (south : Bool) (q : Vec)
    (hunit : ∑ i, (q i)^2 = 1) (hchart : 0 < 1 + chartFlip south q 0) :
    GeometricChains.sphereChart south (chartCoordinates south q) = q := by
  have h := congrArg (chartFlip south)
    (SphereChart.stereographic_inverse (chartFlip south q)
      (chartFlip_unit south q hunit) hchart)
  rw [chartFlip_involutive] at h
  convert! h using 1

theorem chartFlip_contDiffOn (south : Bool) (q : Plane → Vec) (U : Set Plane)
    (hq : ContDiffOn ℝ 2 q U) :
    ContDiffOn ℝ 2 (fun z => chartFlip south (q z)) U := by
  cases south
  · exact hq
  · apply contDiffOn_pi.mpr
    intro i
    fin_cases i
    · exact (contDiffOn_pi.mp hq 0).neg
    · exact contDiffOn_pi.mp hq 1
    · exact (contDiffOn_pi.mp hq 2).neg

theorem isOpen_chartRegion (south : Bool) (q : Plane → Vec) (U : Set Plane)
    (hU : IsOpen U) (hq : ContDiffOn ℝ 2 q U) :
    IsOpen (chartRegion south q U) := by
  have hc := (contDiffOn_pi.mp (chartFlip_contDiffOn south q U hq) 0).continuousOn
  exact (continuousOn_const.add hc).isOpen_inter_preimage hU isOpen_Ioi

/-- The actual positive-chart locus automatically supplies the needed local domain. -/
theorem chartCoordinates_contDiffOn (south : Bool) (q : Plane → Vec) (U : Set Plane)
    (hq : ContDiffOn ℝ 2 q U) :
    ContDiffOn ℝ 2 (fun z => chartCoordinates south (q z)) (chartRegion south q U) := by
  have hr : ContDiffOn ℝ 2 (fun z => chartFlip south (q z)) (chartRegion south q U) :=
    (chartFlip_contDiffOn south q U hq).mono inter_subset_left
  have hc (i : Fin 3) := contDiffOn_pi.mp hr i
  have hd : ContDiffOn ℝ 2 (fun z => 1+chartFlip south (q z) 0) (chartRegion south q U) :=
    contDiffOn_const.add (hc 0)
  have hn : ∀ z ∈ chartRegion south q U, 1+chartFlip south (q z) 0 ≠ 0 :=
    fun z hz => ne_of_gt hz.2
  exact ((hc 1).div hd hn).prodMk ((hc 2).div hd hn)

def sphereDerivative (south : Bool) (z : Plane) : Plane →L[ℝ] Vec :=
  ContinuousLinearMap.pi (fun i =>
    if south then ![-dSphere0 z, dSphere1 z, -dSphere2 z] i
    else ![dSphere0 z, dSphere1 z, dSphere2 z] i)

theorem sphereChart_hasFDerivAt (south : Bool) (z : Plane) :
    HasFDerivAt (GeometricChains.sphereChart south) (sphereDerivative south z) z := by
  apply hasFDerivAt_pi.mpr
  intro i
  cases south <;> fin_cases i
  · exact hasFDerivAt_sphere0 z
  · exact hasFDerivAt_sphere1 z
  · exact hasFDerivAt_sphere2 z
  · exact (hasFDerivAt_sphere0 z).neg
  · exact hasFDerivAt_sphere1 z
  · exact (hasFDerivAt_sphere2 z).neg

theorem sphereChart_signedDensity (south : Bool) (z v w : Plane) :
    triple (GeometricChains.sphereChart south z)
      (sphereDerivative south z v) (sphereDerivative south z w) =
      areaDensity z * (v.1*w.2-v.2*w.1) := by
  have h := chartFlip_triple south ![sphere0 z,sphere1 z,sphere2 z]
    ![dSphere0 z v,dSphere1 z v,dSphere2 z v]
    ![dSphere0 z w,dSphere1 z w,dSphere2 z w]
  rw [stereographic_signed_density] at h
  convert! h using 1
  cases south <;> rfl

/-- The independently specified raw spherical surface has this actual oriented density. -/
theorem raw_signedDensity (south : Bool) (q : Plane → Vec) (U : Set Plane)
    (hU : IsOpen U) (hq : ContDiffOn ℝ 2 q U)
    (hunit : ∀ z ∈ U, ∑ i, (q z i)^2 = 1)
    (z : Plane) (hz : z ∈ chartRegion south q U) :
    triple (q z) (fderiv ℝ q z (1,0)) (fderiv ℝ q z (0,1)) =
      signedDensity (fun w => chartCoordinates south (q w)) z := by
  let f := fun w => chartCoordinates south (q w)
  have hregion := isOpen_chartRegion south q U hU hq
  have hchart := chartCoordinates_contDiffOn south q U hq
  have hf : DifferentiableAt ℝ f z :=
    ((hchart z hz).contDiffAt (hregion.mem_nhds hz)).differentiableAt (by norm_num)
  have heq : (fun w => GeometricChains.sphereChart south (f w)) =ᶠ[𝓝 z] q := by
    filter_upwards [hregion.mem_nhds hz] with w hw
    exact chartCoordinates_inverse south (q w) (hunit w hw.1) hw.2
  have hd : fderiv ℝ q z = (sphereDerivative south (f z)).comp (fderiv ℝ f z) := by
    rw [← heq.fderiv_eq]
    exact ((sphereChart_hasFDerivAt south (f z)).comp z hf.hasFDerivAt).fderiv
  rw [hd, ← chartCoordinates_inverse south (q z) (hunit z hz.1) hz.2]
  exact sphereChart_signedDensity south (f z) (fderiv ℝ f z (1,0)) (fderiv ℝ f z (0,1))

/-- Raw locally C² sphere data, with chart positivity only on the closed rectangle,
admit genuine signed-area Stokes without derivative or mixed-jet inputs. -/
theorem raw_surface_area_stokes (south : Bool) (q : Plane → Vec) (U : Set Plane)
    (hU : IsOpen U) (hq : ContDiffOn ℝ 2 q U)
    (hunit : ∀ z ∈ U, ∑ i, (q z i)^2 = 1) (a c b d : ℝ)
    (hrect : uIcc a b ×ˢ uIcc c d ⊆ U)
    (hchart : ∀ z ∈ uIcc a b ×ˢ uIcc c d, 0 < 1+chartFlip south (q z) 0) :
    boundary (pulled (fun z => chartCoordinates south (q z)) (1,0))
      (pulled (fun z => chartCoordinates south (q z)) (0,1)) a c b d =
      (∫ s in a..b, ∫ t in c..d,
        triple (q (s,t)) (fderiv ℝ q (s,t) (1,0)) (fderiv ℝ q (s,t) (0,1))) / 2 := by
  have hr : uIcc a b ×ˢ uIcc c d ⊆ chartRegion south q U :=
    fun z hz => ⟨hrect hz,hchart z hz⟩
  rw [local_area_stokes _ _ (isOpen_chartRegion south q U hU hq)
    (chartCoordinates_contDiffOn south q U hq) a c b d hr]
  congr 1
  apply intervalIntegral.integral_congr
  intro s hs
  apply intervalIntegral.integral_congr
  intro t ht
  exact (raw_signedDensity south q U hU hq hunit (s,t) (hr ⟨hs,ht⟩)).symm

end
end LinkedTower.LocalSurfaceStokes
