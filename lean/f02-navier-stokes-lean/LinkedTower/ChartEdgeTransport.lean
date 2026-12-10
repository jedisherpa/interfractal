import LinkedTower.Sp2Plane
import LinkedTower.FrameConnection
import LinkedTower.IntervalConeAdmission
import Mathlib.Analysis.Calculus.Deriv.Star

/-! Actual circle-valued chart changes on a shared physical edge.
No real angle lift or winding value is an input. -/
namespace LinkedTower.ChartEdgeTransport
open LinkedTower.Hopf LinkedTower.CircleTransport LinkedTower.PhaseFrameConnection
open LinkedTower.GeometricChains LinkedTower.Sp2Transfer
open scoped BigOperators
noncomputable section

local instance : StarModule ℝ Q where
  star_smul r q := by simp

def transition (p q : Q × Q) : Q := pairing p q

theorem projector_eq (p q : Q × Q) (hp : pairNormSq p = 1)
    (hq : pairNormSq q = 1) (hpoint : projection p = projection q) :
    column p * (column p).conjTranspose = column q * (column q).conjTranspose := by
  have h := congrArg hermitian hpoint
  rw [projection_matrix, projection_matrix, hp, hq] at h
  have hh := sub_left_inj.mp h
  exact (smul_right_injective _ (by norm_num : (2:ℝ) ≠ 0)) hh

theorem frame_transition (p q : Q × Q) (hp : pairNormSq p = 1)
    (hq : pairNormSq q = 1) (hpoint : projection p = projection q) :
    frameRight p (transition p q) = q := by
  have h := projector_eq p q hp hq hpoint
  have h00 := congrArg (fun A : Mat => A 0 0) h
  have h01 := congrArg (fun A : Mat => A 0 1) h
  have h10 := congrArg (fun A : Mat => A 1 0) h
  have h11 := congrArg (fun A : Mat => A 1 1) h
  simp only [Matrix.mul_apply, column, Matrix.conjTranspose_apply,
    Fin.sum_univ_one, Matrix.cons_val_zero, Matrix.cons_val_one] at h00 h01 h10 h11
  have hnorm : star q.1*q.1 + star q.2*q.2 = (1:Q) := by
    rw [Quaternion.star_mul_self, Quaternion.star_mul_self, ← Quaternion.coe_add]
    change (pairNormSq q : Q) = 1
    rw [hq, Quaternion.coe_one]
  apply Prod.ext
  · change p.1*(star p.1*q.1+star p.2*q.2)=q.1
    calc
      _ = (p.1*star p.1)*q.1+(p.1*star p.2)*q.2 := by noncomm_ring
      _ = (q.1*star q.1)*q.1+(q.1*star q.2)*q.2 := by rw [h00,h01]
      _ = q.1*(star q.1*q.1+star q.2*q.2) := by noncomm_ring
      _ = q.1 := by rw [hnorm,mul_one]
  · change p.2*(star p.1*q.1+star p.2*q.2)=q.2
    calc
      _ = (p.2*star p.1)*q.1+(p.2*star p.2)*q.2 := by noncomm_ring
      _ = (q.2*star q.1)*q.1+(q.2*star q.2)*q.2 := by rw [h10,h11]
      _ = q.2*(star q.1*q.1+star q.2*q.2) := by noncomm_ring
      _ = q.2 := by rw [hnorm,mul_one]

theorem transition_unit (p q : Q × Q) (hp : pairNormSq p = 1)
    (hq : pairNormSq q = 1) (hpoint : projection p = projection q) :
    Quaternion.normSq (transition p q) = 1 := by
  have h := congrArg pairNormSq (frame_transition p q hp hq hpoint)
  simp only [pairNormSq, frameRight, map_mul] at h
  rw [← add_mul] at h
  change pairNormSq p * Quaternion.normSq (transition p q) = pairNormSq q at h
  simpa [hp,hq] using h

theorem localFrame_commutes (n : Q) (chart : Bool) (z : AreaStokes.Plane) :
    (localFrame n chart z).1*n = n*(localFrame n chart z).1 ∧
    (localFrame n chart z).2*n = n*(localFrame n chart z).2 := by
  cases chart <;> simp [localFrame, add_mul, mul_add]

theorem star_commutes (n p : Q) (hpure : n.re = 0) (h : p*n=n*p) :
    star p*n=n*star p := by
  have hn : star n = -n := by ext <;> simp [hpure]
  have hh := congrArg star h
  simpa only [star_mul, hn, neg_mul, mul_neg, neg_inj] using hh.symm

theorem transition_commutes (n : Q) (hpure : n.re = 0) (p q : Q × Q)
    (hp : p.1*n=n*p.1 ∧ p.2*n=n*p.2)
    (hq : q.1*n=n*q.1 ∧ q.2*n=n*q.2) :
    transition p q*n=n*transition p q := by
  have hp1 := star_commutes n p.1 hpure hp.1
  have hp2 := star_commutes n p.2 hpure hp.2
  unfold transition pairing
  calc
    _ = star p.1*(q.1*n)+star p.2*(q.2*n) := by noncomm_ring
    _ = star p.1*(n*q.1)+star p.2*(n*q.2) := by rw [hq.1,hq.2]
    _ = (star p.1*n)*q.1+(star p.2*n)*q.2 := by noncomm_ring
    _ = (n*star p.1)*q.1+(n*star p.2)*q.2 := by rw [hp1,hp2]
    _ = _ := by noncomm_ring

def transitionVelocity (p p' q q' : Q × Q) : Q :=
  star p'.1*q.1 + star p.1*q'.1 + (star p'.2*q.2 + star p.2*q'.2)

theorem transition_hasDerivAt (p q : ℝ → Q × Q) (p' q' : Q × Q) (t : ℝ)
    (hp : HasDerivAt p p' t) (hq : HasDerivAt q q' t) :
    HasDerivAt (fun s => transition (p s) (q s))
      (transitionVelocity (p t) p' (q t) q') t := by
  have fp : HasFDerivAt (fun z : Q × Q => z.1) (ContinuousLinearMap.fst ℝ Q Q) (p t) := hasFDerivAt_fst
  have sp : HasFDerivAt (fun z : Q × Q => z.2) (ContinuousLinearMap.snd ℝ Q Q) (p t) := hasFDerivAt_snd
  have fq : HasFDerivAt (fun z : Q × Q => z.1) (ContinuousLinearMap.fst ℝ Q Q) (q t) := hasFDerivAt_fst
  have sq : HasFDerivAt (fun z : Q × Q => z.2) (ContinuousLinearMap.snd ℝ Q Q) (q t) := hasFDerivAt_snd
  have hp1 : HasDerivAt (fun s => (p s).1) p'.1 t := fp.comp_hasDerivAt t hp
  have hp2 : HasDerivAt (fun s => (p s).2) p'.2 t := sp.comp_hasDerivAt t hp
  have hq1 : HasDerivAt (fun s => (q s).1) q'.1 t := fq.comp_hasDerivAt t hq
  have hq2 : HasDerivAt (fun s => (q s).2) q'.2 t := sq.comp_hasDerivAt t hq
  exact (hp1.star.mul hq1).add (hp2.star.mul hq2)

theorem gauge_derivative_algebra (n g g' : Q) (p p' : Q × Q) (a b : ℝ)
    (hp : pairNormSq p = 1) (hg : Quaternion.normSq g = 1)
    (hcomm : g*n=n*g) (ha : pairing p p' = a • n)
    (hb : pairing (frameRight p g) (rightVelocity p p' g g') = b • n) :
    g' = (b-a) • (n*g) := by
  rw [right_pairing p p' g g' hp, ha] at hb
  have hh := congrArg (fun x : Q => g*x) hb
  simp only [mul_add, mul_smul_comm, smul_mul_assoc] at hh
  have hs := unit_mul_star g hg
  have hc : g*(star g*n*g) = n*g := by rw [← mul_assoc, ← mul_assoc, hs, one_mul]
  have hd : g*(star g*g') = g' := by rw [← mul_assoc, hs, one_mul]
  rw [hc,hd,hcomm] at hh
  rw [sub_smul]
  exact eq_sub_of_add_eq' hh

/-- Continuous at the endpoints and zero derivative on the open physical interval suffice. -/
theorem constant_on_closed_interval (f : ℝ → Q)
    (hc : ContinuousOn f (Set.Icc (0:ℝ) 1))
    (hd : ∀ t ∈ Set.Ioo (0:ℝ) 1, HasDerivAt f 0 t) : f 1=f 0 := by
  obtain ⟨c,hc'⟩ := isOpen_Ioo.exists_is_const_of_deriv_eq_zero
    (convex_Ioo (0:ℝ) 1).isPreconnected
    (fun t ht => (hd t ht).differentiableAt.differentiableWithinAt)
    (fun t ht => (hd t ht).deriv)
  have he : ∀t∈Set.Icc (0:ℝ) 1, f t=c := by
    intro t ht
    apply (hc t ht).mono Set.Ioo_subset_Icc_self |>.eq_const_of_mem_closure
    · simpa only [closure_Ioo (by norm_num : (0:ℝ) ≠ 1)] using ht
    · exact hc'
  rw [he 1 (by norm_num),he 0 (by norm_num)]

/-- Endpoint uniqueness needs no differentiability beyond the physical interval. -/
theorem integralTransport_unique_interior (n : Q) (hn : n*n = -1)
    (a : ℝ → ℝ) (ha : Continuous a) (g : ℝ → Q)
    (hc : ContinuousOn g (Set.Icc (0:ℝ) 1))
    (hg : ∀t∈Set.Ioo (0:ℝ) 1, HasDerivAt g (-(a t • n)*g t) t) :
    g 1 = integralTransport n a 0 1 * g 0 := by
  let θ := fun t => ∫s in (0:ℝ)..t, a s
  have hdθ : ∀t, HasDerivAt θ (a t) t := fun t =>
    intervalIntegral.integral_hasDerivAt_right (ha.intervalIntegrable _ _)
      ha.aestronglyMeasurable.stronglyMeasurableAtFilter ha.continuousAt
  have hphase : Continuous (fun t => phase n (θ t)) :=
    continuous_iff_continuousAt.mpr (fun t =>
      (phase_comp_hasDerivAt n hn θ (a t) t (hdθ t)).continuousAt)
  have heq := constant_on_closed_interval (fun t => phase n (θ t)*g t)
    (hphase.continuousOn.mul hc)
    (fun t ht => integrating_factor_hasDerivAt_zero n hn θ g (a t) t (hdθ t) (hg t ht))
  have hθ0 : θ 0=0 := by simp [θ]
  rw [hθ0,phase_zero,one_mul] at heq
  have hh := congrArg (fun q : Q => phase n (-θ 1)*q) heq
  simpa only [← mul_assoc,phase_neg_mul n hn,one_mul,integralTransport,θ] using hh

def extendCoefficient (a : ℝ → ℝ) (t : ℝ) : ℝ := a (IntervalConeAdmission.clamp t)

def edgeTransport (n : Q) (a : ℝ → ℝ) (t : ℝ) : Q :=
  integralTransport n (extendCoefficient a) 0 t

theorem extendCoefficient_continuous (a : ℝ → ℝ)
    (ha : ContinuousOn a (Set.Icc (0:ℝ) 1)) : Continuous (extendCoefficient a) :=
  ha.comp_continuous IntervalConeAdmission.clamp_continuous IntervalConeAdmission.clamp_mem

theorem extendCoefficient_eq (a : ℝ → ℝ) (t : ℝ) (ht : t∈Set.Icc (0:ℝ) 1) :
    extendCoefficient a t = a t := by
  rw [extendCoefficient,IntervalConeAdmission.clamp_eq t ht]

theorem edgeTransport_endpoint (n : Q) (a : ℝ → ℝ) :
    edgeTransport n a 1 = phase n (-(∫t in (0:ℝ)..1,a t)) := by
  unfold edgeTransport integralTransport
  congr 2
  apply intervalIntegral.integral_congr
  intro t ht
  exact extendCoefficient_eq a t (by simpa using ht)

theorem edgeTransport_hasDerivAt (n : Q) (hn : n*n = -1) (a : ℝ → ℝ)
    (ha : ContinuousOn a (Set.Icc (0:ℝ) 1)) (t : ℝ) (ht : t∈Set.Icc (0:ℝ) 1) :
    HasDerivAt (edgeTransport n a) (-(a t • n)*edgeTransport n a t) t := by
  have h := integralTransport_hasDerivAt n hn (extendCoefficient a)
    (extendCoefficient_continuous a ha) 0 t
  rw [extendCoefficient_eq a t ht] at h
  exact h

theorem edgeTransport_continuous (n : Q) (hn : n*n = -1) (a : ℝ → ℝ)
    (ha : ContinuousOn a (Set.Icc (0:ℝ) 1)) : Continuous (edgeTransport n a) :=
  continuous_iff_continuousAt.mpr (fun t =>
    (integralTransport_hasDerivAt n hn _ (extendCoefficient_continuous a ha) 0 t).continuousAt)

/-- The transition derivative is obtained from equal actual fibres only on [0,1]. -/
theorem transition_ode (n : Q) (p q : ℝ → Q × Q) (p' q' : Q × Q)
    (a b t : ℝ) (ht : t∈Set.Ioo (0:ℝ) 1)
    (hp : HasDerivAt p p' t) (hq : HasDerivAt q q' t)
    (hpunit : ∀s∈Set.Icc (0:ℝ) 1,pairNormSq (p s)=1)
    (hqunit : ∀s∈Set.Icc (0:ℝ) 1,pairNormSq (q s)=1)
    (hpoint : ∀s∈Set.Icc (0:ℝ) 1,projection (p s)=projection (q s))
    (hcomm : transition (p t) (q t)*n=n*transition (p t) (q t))
    (ha : pairing (p t) p'=a • n) (hb : pairing (q t) q'=b • n) :
    HasDerivAt (fun s => transition (p s) (q s))
      ((b-a) • (n*transition (p t) (q t))) t := by
  have ht' : t∈Set.Icc (0:ℝ) 1 := ⟨ht.1.le,ht.2.le⟩
  have hg := transition_hasDerivAt p q p' q' t hp hq
  have hframe := frameRight_hasDerivAt p (fun s=>transition (p s) (q s))
    p' (transitionVelocity (p t) p' (q t) q') t hp hg
  have hevent : (fun s=>frameRight (p s) (transition (p s) (q s))) =ᶠ[nhds t] q := by
    filter_upwards [Icc_mem_nhds ht.1 ht.2] with s hs
    exact frame_transition (p s) (q s) (hpunit s hs) (hqunit s hs) (hpoint s hs)
  have hvel := (hframe.congr_of_eventuallyEq hevent.symm).unique hq
  have hpair : pairing (frameRight (p t) (transition (p t) (q t)))
      (rightVelocity (p t) p' (transition (p t) (q t))
        (transitionVelocity (p t) p' (q t) q'))=b • n := by
    rw [hvel,frame_transition (p t) (q t) (hpunit t ht') (hqunit t ht') (hpoint t ht')]
    exact hb
  rw [gauge_derivative_algebra n _ _ (p t) p' a b (hpunit t ht')
    (transition_unit (p t) (q t) (hpunit t ht') (hqunit t ht') (hpoint t ht'))
    hcomm ha hpair] at hg
  exact hg

theorem gauge_endpoint_of_ode (n : Q) (hn : n*n = -1)
    (a b : ℝ → ℝ) (ha : ContinuousOn a (Set.Icc (0:ℝ) 1))
    (hb : ContinuousOn b (Set.Icc (0:ℝ) 1)) (g : ℝ → Q)
    (hc : ContinuousOn g (Set.Icc (0:ℝ) 1))
    (hg : ∀t∈Set.Ioo (0:ℝ) 1,HasDerivAt g ((b t-a t) • (n*g t)) t)
    (hcomm : ∀t∈Set.Ioo (0:ℝ) 1,g t*n=n*g t)
    (hunit : Quaternion.normSq (g 1)=1) :
    edgeTransport n b 1 = star (g 1)*edgeTransport n a 1*g 0 := by
  have hd : ∀t∈Set.Ioo (0:ℝ) 1,
      HasDerivAt (fun s=>g s*edgeTransport n b s)
        (-(extendCoefficient a t • n)*(g t*edgeTransport n b t)) t := by
    intro t ht
    have ht' : t∈Set.Icc (0:ℝ) 1 := ⟨ht.1.le,ht.2.le⟩
    have h := (hg t ht).mul (edgeTransport_hasDerivAt n hn b hb t ht')
    convert h using 1
    rw [extendCoefficient_eq a t ht']
    simp only [sub_smul,sub_mul,smul_mul_assoc,mul_neg,neg_mul,mul_smul_comm]
    rw [← mul_assoc (g t) n, hcomm t ht,mul_assoc n (g t)]
    abel
  have heq := integralTransport_unique_interior n hn (extendCoefficient a)
    (extendCoefficient_continuous a ha) (fun t=>g t*edgeTransport n b t)
    (hc.mul (edgeTransport_continuous n hn b hb).continuousOn) hd
  change g 1*edgeTransport n b 1 = edgeTransport n a 1*(g 0*edgeTransport n b 0) at heq
  rw [show edgeTransport n b 0=1 from integralTransport_initial n _ 0,mul_one] at heq
  have hh := congrArg (fun x : Q=>star (g 1)*x) heq
  rw [← mul_assoc,unit_star_mul (g 1) hunit,one_mul] at hh
  simpa only [mul_assoc] using hh

/-- Full gauge law, derived from actual frames agreeing over the same restricted trace. -/
theorem actual_frame_endpoint (n : Q) (hn : n*n = -1)
    (p q : ℝ → Q × Q) (p' q' : ℝ → Q × Q) (a b : ℝ → ℝ)
    (hcP : ContinuousOn p (Set.Icc (0:ℝ) 1))
    (hcQ : ContinuousOn q (Set.Icc (0:ℝ) 1))
    (hp : ∀t∈Set.Ioo (0:ℝ) 1, HasDerivAt p (p' t) t)
    (hq : ∀t∈Set.Ioo (0:ℝ) 1, HasDerivAt q (q' t) t)
    (hpunit : ∀t∈Set.Icc (0:ℝ) 1,pairNormSq (p t)=1)
    (hqunit : ∀t∈Set.Icc (0:ℝ) 1,pairNormSq (q t)=1)
    (hpoint : ∀t∈Set.Icc (0:ℝ) 1,projection (p t)=projection (q t))
    (hcomm : ∀t∈Set.Ioo (0:ℝ) 1,transition (p t) (q t)*n=n*transition (p t) (q t))
    (ha : ∀t∈Set.Ioo (0:ℝ) 1,pairing (p t) (p' t)=a t • n)
    (hb : ∀t∈Set.Ioo (0:ℝ) 1,pairing (q t) (q' t)=b t • n)
    (hca : ContinuousOn a (Set.Icc (0:ℝ) 1))
    (hcb : ContinuousOn b (Set.Icc (0:ℝ) 1)) :
    edgeTransport n b 1 = star (transition (p 1) (q 1))*edgeTransport n a 1*
      transition (p 0) (q 0) := by
  apply gauge_endpoint_of_ode n hn a b hca hcb (fun t=>transition (p t) (q t))
  · exact (hcP.fst.star.mul hcQ.fst).add (hcP.snd.star.mul hcQ.snd)
  · intro t ht
    exact transition_ode n p q (p' t) (q' t) (a t) (b t) t ht (hp t ht) (hq t ht)
      hpunit hqunit hpoint (hcomm t ht) (ha t ht) (hb t ht)
  · exact hcomm
  · exact transition_unit (p 1) (q 1) (hpunit 1 (by norm_num))
      (hqunit 1 (by norm_num)) (hpoint 1 (by norm_num))

theorem transition_comp (r p q : Q × Q) (hp : pairNormSq p=1)
    (hq : pairNormSq q=1) (hpoint : projection p=projection q) :
    transition r q=transition r p*transition p q := by
  have h := frame_transition p q hp hq hpoint
  calc
    transition r q = transition r (frameRight p (transition p q)) := congrArg (transition r) h.symm
    _ = _ := by simp only [transition,pairing,frameRight]; noncomm_ring

def canonicalTransport (n : Q) (r0 r1 : Q × Q) (p : ℝ → Q × Q) (a : ℝ → ℝ) : Q :=
  transition r1 (p 1)*edgeTransport n a 1*star (transition r0 (p 0))

/-- Endpoint reference frames remove the chart-dependent endpoint gauges. -/
theorem canonicalTransport_eq (n : Q) (r0 r1 : Q × Q)
    (p q : ℝ → Q × Q) (a b : ℝ → ℝ)
    (hp : ∀t∈Set.Icc (0:ℝ) 1,pairNormSq (p t)=1)
    (hq : ∀t∈Set.Icc (0:ℝ) 1,pairNormSq (q t)=1)
    (hpoint : ∀t∈Set.Icc (0:ℝ) 1,projection (p t)=projection (q t))
    (htransport : edgeTransport n b 1 = star (transition (p 1) (q 1))*edgeTransport n a 1*
      transition (p 0) (q 0)) :
    canonicalTransport n r0 r1 p a=canonicalTransport n r0 r1 q b := by
  have h0 : (0:ℝ)∈Set.Icc (0:ℝ) 1 := by norm_num
  have h1 : (1:ℝ)∈Set.Icc (0:ℝ) 1 := by norm_num
  have hU0 := unit_mul_star _ (transition_unit (p 0) (q 0) (hp 0 h0) (hq 0 h0) (hpoint 0 h0))
  have hU1 := unit_mul_star _ (transition_unit (p 1) (q 1) (hp 1 h1) (hq 1 h1) (hpoint 1 h1))
  unfold canonicalTransport
  rw [transition_comp r0 (p 0) (q 0) (hp 0 h0) (hq 0 h0) (hpoint 0 h0),
    transition_comp r1 (p 1) (q 1) (hp 1 h1) (hq 1 h1) (hpoint 1 h1),htransport,star_mul]
  calc
    _ = transition r1 (p 1)*
        (transition (p 1) (q 1)*star (transition (p 1) (q 1)))*edgeTransport n a 1*
        (transition (p 0) (q 0)*star (transition (p 0) (q 0)))*star (transition r0 (p 0)) := by
      rw [hU0,hU1]; simp
    _ = _ := by noncomm_ring

def sphereEmbedding (n : Q) (v : Fin 3 → ℝ) : Base := (v 1 • (1:Q)-v 2 • n,v 0)

/-- The fixed-axis local frame projects to the actual north/south sphere chart. -/
theorem localFrame_projection (n : Q) (hpure : n.re=0) (hunit : Quaternion.normSq n=1)
    (chart : Bool) (z : AreaStokes.Plane) :
    projection (localFrame n chart z)=sphereEmbedding n (sphereChart chart z) := by
  have hn : star n = -n := by ext <;> simp [hpure]
  have ho : Curvature.inner (1:Q) n=0 := by simpa [Curvature.inner] using hpure
  have h := affinePlaneFrame_projection (1:Q) n (by simp) hunit ho z
  have heq : affinePlaneFrame (1:Q) n z=localFrame n false z := rfl
  rw [heq] at h
  cases chart
  · simpa [sphereEmbedding,sphereChart,hn,sub_eq_add_neg] using h
  · have hx := congrArg Prod.fst h
    have hz := congrArg Prod.snd h
    simp only [projection] at hx hz
    apply Prod.ext
    · change Hopf.x _ _ = _
      have hswap : Hopf.x (localFrame n true z).1 (localFrame n true z).2 =
          star (Hopf.x (localFrame n false z).1 (localFrame n false z).2) := by
        simp [Hopf.x,localFrame]
      rw [hswap,hx]
      simp [sphereEmbedding,sphereChart,hn,sub_eq_add_neg]
    · change Hopf.z _ _ = _
      have hswap : Hopf.z (localFrame n true z).1 (localFrame n true z).2 =
          -Hopf.z (localFrame n false z).1 (localFrame n false z).2 := by
        simp [Hopf.z,localFrame]
      rw [hswap,hz]
      rfl

theorem localFrame_continuous (n : Q) (chart : Bool) : Continuous (localFrame n chart) := by
  have hd : Continuous (fun z : AreaStokes.Plane => 1+z.1^2+z.2^2) :=
    (continuous_const.add (continuous_fst.pow 2)).add (continuous_snd.pow 2)
  have hr : Continuous (fun z : AreaStokes.Plane => 1/Real.sqrt (1+z.1^2+z.2^2)) :=
    continuous_const.div hd.sqrt (fun z=>ne_of_gt (Real.sqrt_pos.mpr (by positivity)))
  have hq : Continuous (fun z : AreaStokes.Plane => z.1 • (1:Q)+z.2 • n) :=
    (continuous_fst.smul continuous_const).add (continuous_snd.smul continuous_const)
  cases chart
  · exact (hr.smul continuous_const).prodMk (hr.smul hq)
  · exact (hr.smul hq).prodMk (hr.smul continuous_const)

/-- A concrete N/S chart law for raw interval-C¹ coordinate segments with the same sphere trace. -/
theorem chart_endpoint (n : Q) (hpure : n.re=0) (hunit : Quaternion.normSq n=1)
    (c d : Bool) (γ δ : IntervalConeAdmission.Segment)
    (htrace : ∀t∈Set.Icc (0:ℝ) 1,sphereChart c (γ.coordinates t)=sphereChart d (δ.coordinates t)) :
    edgeTransport n δ.coefficient 1 =
      star (transition (localFrame n c (γ.coordinates 1)) (localFrame n d (δ.coordinates 1)))*
      edgeTransport n γ.coefficient 1*
      transition (localFrame n c (γ.coordinates 0)) (localFrame n d (δ.coordinates 0)) := by
  apply actual_frame_endpoint n (unit_axis_square n hpure hunit)
    (fun t=>localFrame n c (γ.coordinates t)) (fun t=>localFrame n d (δ.coordinates t))
    (fun t=>FrameConnection.localFrameVelocity n c (γ.coordinates t) (γ.velocity t))
    (fun t=>FrameConnection.localFrameVelocity n d (δ.coordinates t) (δ.velocity t))
    γ.coefficient δ.coefficient
  · exact (localFrame_continuous n c).comp_continuousOn γ.coordinatesContinuous
  · exact (localFrame_continuous n d).comp_continuousOn δ.coordinatesContinuous
  · intro t ht
    exact FrameConnection.localFrame_hasDerivAt n c γ.coordinates (γ.velocity t) t
      ((γ.derivative t ⟨ht.1.le,ht.2.le⟩).hasDerivAt (Icc_mem_nhds ht.1 ht.2))
  · intro t ht
    exact FrameConnection.localFrame_hasDerivAt n d δ.coordinates (δ.velocity t) t
      ((δ.derivative t ⟨ht.1.le,ht.2.le⟩).hasDerivAt (Icc_mem_nhds ht.1 ht.2))
  · intro t _; exact localFrame_unit n hpure hunit c (γ.coordinates t)
  · intro t _; exact localFrame_unit n hpure hunit d (δ.coordinates t)
  · intro t ht
    rw [localFrame_projection n hpure hunit,localFrame_projection n hpure hunit,htrace t ht]
  · intro t _
    exact transition_commutes n hpure _ _ (localFrame_commutes n c (γ.coordinates t))
      (localFrame_commutes n d (δ.coordinates t))
  · intro t _; exact FrameConnection.localFrame_pairing n hpure hunit c (γ.coordinates t) (γ.velocity t)
  · intro t _; exact FrameConnection.localFrame_pairing n hpure hunit d (δ.coordinates t) (δ.velocity t)
  · exact γ.coefficientContinuous
  · exact δ.coefficientContinuous

theorem chart_canonicalTransport_eq (n : Q) (hpure : n.re=0) (hunit : Quaternion.normSq n=1)
    (r0 r1 : Q × Q) (c d : Bool) (γ δ : IntervalConeAdmission.Segment)
    (htrace : ∀t∈Set.Icc (0:ℝ) 1,sphereChart c (γ.coordinates t)=sphereChart d (δ.coordinates t)) :
    canonicalTransport n r0 r1 (fun t=>localFrame n c (γ.coordinates t)) γ.coefficient =
      canonicalTransport n r0 r1 (fun t=>localFrame n d (δ.coordinates t)) δ.coefficient := by
  apply canonicalTransport_eq
  · intro t _; exact localFrame_unit n hpure hunit c (γ.coordinates t)
  · intro t _; exact localFrame_unit n hpure hunit d (δ.coordinates t)
  · intro t ht
    rw [localFrame_projection n hpure hunit,localFrame_projection n hpure hunit,htrace t ht]
  · exact chart_endpoint n hpure hunit c d γ δ htrace

end
end LinkedTower.ChartEdgeTransport
