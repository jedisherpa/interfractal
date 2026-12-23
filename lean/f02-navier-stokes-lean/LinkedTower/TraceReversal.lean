import LinkedTower.TraceTransport

/-! Actual reversed interval-C¹ traces and their signed circle transport. -/
namespace LinkedTower.TraceReversal
open LinkedTower.Hopf LinkedTower.GeometricChains LinkedTower.Sp2Transfer
open LinkedTower.ChartEdgeTransport LinkedTower.CircleScalars LinkedTower.TraceTransport
open scoped BigOperators
noncomputable section

def reverseTime (t : Time) : Time := ⟨1-t,by constructor <;> linarith [t.property.1,t.property.2]⟩
def reverseTrace (τ : Trace) : Trace := fun t=>τ (reverseTime t)

@[simp] theorem reverseTime_start : reverseTime startTime=endTime := by apply Subtype.ext; simp [reverseTime,startTime,endTime]
@[simp] theorem reverseTime_end : reverseTime endTime=startTime := by apply Subtype.ext; simp [reverseTime,startTime,endTime]
@[simp] theorem reverseTime_twice (t : Time) : reverseTime (reverseTime t)=t := by apply Subtype.ext; simp [reverseTime]
@[simp] theorem reverseTrace_twice (τ : Trace) : reverseTrace (reverseTrace τ)=τ := by funext t; simp [reverseTrace]

def reverseSegment (γ : IntervalConeAdmission.Segment) : IntervalConeAdmission.Segment where
  coordinates := fun t=>γ.coordinates (1-t)
  velocity := fun t=>-γ.velocity (1-t)
  derivative := by
    intro t ht
    have hm : Set.MapsTo (fun t:ℝ=>1-t) (Set.Icc (0:ℝ) 1) (Set.Icc (0:ℝ) 1) := by
      intro s hs; constructor <;> linarith [hs.1,hs.2]
    have hd : HasDerivWithinAt (fun s:ℝ=>1-s) (-1) (Set.Icc (0:ℝ) 1) t := by
      convert! ((hasDerivAt_const t (1:ℝ)).sub (hasDerivAt_id t)).hasDerivWithinAt using 1; simp
    convert! (γ.derivative (1-t) (hm ht)).scomp t hd hm using 1; simp
  velocityContinuous := by
    apply ContinuousOn.neg
    apply γ.velocityContinuous.comp (continuous_const.sub continuous_id).continuousOn
    intro t ht; change 1-t∈Set.Icc (0:ℝ) 1; constructor <;> linarith [ht.1,ht.2]

def reversedWitness {τ : Trace} (w : Witness τ) : Witness (reverseTrace τ) where
  chart := w.chart
  segment := reverseSegment w.segment
  represents := fun t=>w.represents (reverseTime t)

theorem reversed_coefficient (γ : IntervalConeAdmission.Segment) (t : ℝ) :
    (reverseSegment γ).coefficient t=-γ.coefficient (1-t) := by
  simp [reverseSegment,IntervalConeAdmission.Segment.coefficient,EdgeParametrization.connection]
  ring

theorem reversed_integral (γ : IntervalConeAdmission.Segment) :
    (∫t in (0:ℝ)..1,(reverseSegment γ).coefficient t)=-(∫t in (0:ℝ)..1,γ.coefficient t) := by
  simp_rw [reversed_coefficient]
  exact EdgeParametrization.reverse_integral γ.coefficient

theorem reversed_vertex {τ : Trace} (w : Witness τ) (t : Time) :
    (reversedWitness w).vertex t=w.vertex (reverseTime t) := by
  apply embed_injective
  rw [Witness.embed_vertex,Witness.embed_vertex]
  rfl

theorem character_reverse_of_witness {τ : Trace} (w : Witness τ) :
    character (reverseTrace τ)=(character τ)⁻¹ := by
  rw [character_witness_formula (reversedWitness w),character_witness_formula w,
    reversed_vertex,reversed_vertex,reverseTime_end,reverseTime_start]
  change w.vertex startTime * Circle.exp (-(∫t in (0:ℝ)..1,(reverseSegment w.segment).coefficient t)) *
    (w.vertex endTime)⁻¹ = _
  rw [reversed_integral,neg_neg]
  simp only [mul_inv_rev,inv_inv,Circle.exp_neg]
  group

theorem character_reverse (τ : Trace) : character (reverseTrace τ)=(character τ)⁻¹ := by
  classical
  by_cases h : Nonempty (Witness τ)
  · exact character_reverse_of_witness (Classical.choice h)
  · have hr : ¬Nonempty (Witness (reverseTrace τ)) := by
      rintro ⟨w⟩
      apply h
      have hw : Nonempty (Witness (reverseTrace (reverseTrace τ))) := ⟨reversedWitness w⟩
      simpa only [reverseTrace_twice] using hw
    simp [character,h,hr]

theorem subTime_reverse (N : ℕ) (k : Fin N) (t : Time) :
    reverseTime (subTime N k t)=subTime N k.rev (reverseTime t) := by
  cases N with
  | zero => exact Fin.elim0 k
  | succ N =>
    have hk : (k:ℝ)+(k.rev:ℝ)=(N:ℝ) := by exact_mod_cast Fin.add_rev_cast k
    apply Subtype.ext
    change 1-((k:ℝ)+(t:ℝ))/(N+1:ℕ)=((k.rev:ℝ)+(1-(t:ℝ)))/(N+1:ℕ)
    push_cast
    field_simp
    linarith

theorem subTrace_reverse (N : ℕ) (τ : Trace) (k : Fin N) :
    subTrace N (reverseTrace τ) k=reverseTrace (subTrace N τ k.rev) := by
  funext t
  exact congrArg τ (subTime_reverse N k t)

/-- Reversing all physical subedges reverses the signed transport, for every restricted trace. -/
theorem refinedCharacter_reverse (N : ℕ) (τ : Trace) :
    refinedCharacter N (reverseTrace τ)=(refinedCharacter N τ)⁻¹ := by
  simp only [refinedCharacter,subTrace_reverse,character_reverse]
  rw [Finset.prod_inv_distrib]
  congr 1
  exact Equiv.prod_comp (Fin.revPerm : Fin N ≃ Fin N) (fun k=>character (subTrace N τ k))

theorem refinedCharacter_constant (N : ℕ) (v : LocalSurfaceStokes.Vec) (hv : ∑i,(v i)^2=1) :
    refinedCharacter N (fun _=>v)=1 := by
  unfold refinedCharacter
  have hc : ∀k:Fin N,subTrace N (fun _=>v) k=fun _=>v := fun _=>rfl
  simp only [hc,character_constant v hv,Finset.prod_const_one]

end
end LinkedTower.TraceReversal
