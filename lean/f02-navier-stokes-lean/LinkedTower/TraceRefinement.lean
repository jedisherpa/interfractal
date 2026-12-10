import LinkedTower.TraceTransport
import LinkedTower.GridIntegration
import LinkedTower.CellularCancellation

/-! Positive finite refinement preserves the actual interval-C¹ trace character.
Subsegment derivatives, integral scaling and endpoint-gauge cancellation are proved. -/
namespace LinkedTower.TraceRefinement
open Set LinkedTower.AreaStokes LinkedTower.GeometricChains
open LinkedTower.TraceTransport LinkedTower.CircleScalars LinkedTower.GridAdmission
open LinkedTower.IntervalConeAdmission LinkedTower.CellularCancellation
open scoped BigOperators Interval
noncomputable section

def subParameter (N : ℕ) (k : Fin N) (t : ℝ) : ℝ := ((k:ℝ)+t)/(N:ℝ)

theorem subParameter_mem (N : ℕ) (k : Fin N) (t : ℝ) (ht : t∈parameterInterval) :
    subParameter N k t∈parameterInterval := (subTime N k ⟨t,ht⟩).property

theorem subParameter_derivative (N : ℕ) (k : Fin N) (t : ℝ) :
    HasDerivAt (subParameter N k) (1/(N:ℝ)) t := by
  convert! ((hasDerivAt_id t).const_add (k:ℝ)).div_const (N:ℝ) using 1

def subSegment (γ : Segment) (N : ℕ) (k : Fin N) : Segment where
  coordinates := fun t=>γ.coordinates (subParameter N k t)
  velocity := fun t=>(1/(N:ℝ)) • γ.velocity (subParameter N k t)
  derivative := by
    intro t ht
    exact (γ.derivative _ (subParameter_mem N k t ht)).scomp t
      (subParameter_derivative N k t).hasDerivWithinAt (fun s hs=>subParameter_mem N k s hs)
  velocityContinuous := by
    convert! (γ.velocityContinuous.comp
      (fun t _=>(subParameter_derivative N k t).continuousAt.continuousWithinAt)
      (fun t ht=>subParameter_mem N k t ht)).const_smul (1/(N:ℝ)) using 1

def subWitness {τ : Trace} (w : Witness τ) (N : ℕ) (k : Fin N) :
    Witness (subTrace N τ k) where
  chart := w.chart
  segment := subSegment w.segment N k
  represents := fun t=>w.represents (subTime N k t)

theorem subWitness_vertex {τ : Trace} (w : Witness τ) (N : ℕ) (k : Fin N) (t : Time) :
    (subWitness w N k).vertex t=w.vertex (subTime N k t) := by
  apply embed_injective
  rw [Witness.embed_vertex,Witness.embed_vertex]
  rfl

theorem subSegment_coefficient (γ : Segment) (N : ℕ) (k : Fin N) (t : ℝ) :
    (subSegment γ N k).coefficient t=(1/(N:ℝ))*γ.coefficient (subParameter N k t) := by
  simp only [subSegment,Segment.coefficient,EdgeParametrization.connection,
    Prod.smul_fst,Prod.smul_snd,smul_eq_mul]
  ring

theorem subSegment_integral (γ : Segment) (N : ℕ) (k : Fin N) :
    (∫t in (0:ℝ)..1,(subSegment γ N k).coefficient t)=
      ∫s in knot N k..knot N (k+1),γ.coefficient s := by
  rw [← EdgeParametrization.affine_integral γ.coefficient (knot N k) (knot N (k+1))]
  apply intervalIntegral.integral_congr
  intro t _
  rw [subSegment_coefficient,knot_step]
  apply congrArg (fun s : ℝ=>(1/(N:ℝ))*γ.coefficient s)
  unfold subParameter knot
  ring

theorem segment_grid_integral (γ : Segment) (N : ℕ) (hN : 0<N) :
    (∑k:Fin N,∫t in (0:ℝ)..1,(subSegment γ N k).coefficient t)=
      ∫t in (0:ℝ)..1,γ.coefficient t := by
  simp_rw [subSegment_integral]
  have he (k : Fin N) : (∫t in knot N k..knot N (k+1),γ.coefficient t)=
      ∫t in knot N k..knot N (k+1),γ.extendedCoefficient t := by
    apply intervalIntegral.integral_congr
    intro t ht
    rw [uIcc_of_le (knot_mono N (Nat.le_succ _))] at ht
    have hm : t∈parameterInterval :=
      ⟨(knot_bounds N hN k k.isLt.le).1.trans ht.1,
       ht.2.trans (knot_bounds N hN (k+1) k.isLt).2⟩
    exact (γ.extendedCoefficient_eq t hm).symm
  simp_rw [he]
  rw [GridIntegration.sum_grid_integrals _ γ.extendedCoefficientContinuous N hN,
    γ.extended_integral]

def knotTime (N : ℕ) (hN : 0<N) (k : Fin (N+1)) : Time :=
  ⟨knot N k,knot_bounds N hN k (Nat.le_of_lt_succ k.isLt)⟩

theorem subTime_start (N : ℕ) (hN : 0<N) (k : Fin N) :
    subTime N k startTime=knotTime N hN k.castSucc := by
  apply Subtype.ext
  simp [subTime,startTime,knotTime,knot]

theorem subTime_end (N : ℕ) (hN : 0<N) (k : Fin N) :
    subTime N k endTime=knotTime N hN k.succ := by
  apply Subtype.ext
  simp [subTime,endTime,knotTime,knot]

theorem knotTime_start (N : ℕ) (hN : 0<N) : knotTime N hN 0=startTime := by
  apply Subtype.ext
  simp [knotTime,startTime,knot]

theorem knotTime_end (N : ℕ) (hN : 0<N) : knotTime N hN (Fin.last N)=endTime := by
  apply Subtype.ext
  exact knot_self N hN

theorem exp_sum {ι : Type*} [Fintype ι] (f : ι → ℝ) :
    Circle.exp (∑i,f i)=∏i,Circle.exp (f i) := map_sum Circle.expHom f Finset.univ

theorem vertex_product (N : ℕ) (v : Fin (N+1) → Circle) (z : Fin N → Circle) :
    (∏k:Fin N,v k.succ*z k*(v k.castSucc)⁻¹)=
      v (Fin.last N)*(∏k:Fin N,z k)*(v 0)⁻¹ := by
  have he (k : Fin N) : v k.succ*z k*(v k.castSucc)⁻¹=
      (v k.succ/v k.castSucc)*z k := by simp [div_eq_mul_inv,mul_comm,mul_assoc]
  simp_rw [he]
  rw [Finset.prod_mul_distrib]
  have hv : (∏k:Fin N,v k.succ/v k.castSucc)=v (Fin.last N)/v 0 := by
    simpa only [inv_div_inv] using telescoping N (fun k=>(v k)⁻¹)
  rw [hv]
  simp [div_eq_mul_inv,mul_comm,mul_left_comm,mul_assoc]

theorem refinedCharacter_eq {τ : Trace} (w : Witness τ) (N : ℕ) (hN : 0<N) :
    refinedCharacter N τ=character τ := by
  have he (k : Fin N) := character_witness_formula (subWitness w N k)
  simp only [subWitness_vertex,subTime_start N hN,subTime_end N hN] at he
  simp only [subWitness] at he
  unfold refinedCharacter
  simp_rw [he]
  rw [vertex_product N (fun j=>w.vertex (knotTime N hN j)),← exp_sum,Finset.sum_neg_distrib,
    segment_grid_integral w.segment N hN,knotTime_start,knotTime_end]
  exact (character_witness_formula w).symm

end
end LinkedTower.TraceRefinement
