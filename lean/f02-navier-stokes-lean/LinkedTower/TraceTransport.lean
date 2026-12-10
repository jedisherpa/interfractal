import LinkedTower.ChartEdgeTransport
import LinkedTower.LocalSurfaceStokes
import LinkedTower.GridAdmission
import LinkedTower.CircleScalars

/-! A circle-valued transport character on restricted physical traces.
An admitted chart witness is used to evaluate transport. Independence of that
witness is derived from the actual differential gauge law. The total definition
uses one only outside the admitted domain; later geometric subdivision proves
admission for each edge on which the character is evaluated. -/
namespace LinkedTower.TraceTransport
open LinkedTower.Hopf LinkedTower.GeometricChains LinkedTower.Sp2Transfer
open LinkedTower.ChartEdgeTransport LinkedTower.CircleScalars
open LinkedTower.LocalSurfaceStokes
open scoped BigOperators
noncomputable section

abbrev Time := Set.Icc (0:ℝ) 1
abbrev Trace := Time → Vec

def startTime : Time := ⟨0,by norm_num⟩
def endTime : Time := ⟨1,by norm_num⟩

def vertexFrame (v : Vec) : Q × Q :=
  localFrame axis (GridAdmission.southChoice (v 0))
    (chartCoordinates (GridAdmission.southChoice (v 0)) v)

theorem vertexFrame_unit (v : Vec) : pairNormSq (vertexFrame v)=1 :=
  localFrame_unit axis axis_pure axis_unit _ _

theorem vertexFrame_commutes (v : Vec) :
    (vertexFrame v).1*axis=axis*(vertexFrame v).1 ∧
    (vertexFrame v).2*axis=axis*(vertexFrame v).2 := localFrame_commutes axis _ _

theorem vertexFrame_projection (v : Vec) (hv : ∑i,(v i)^2=1) :
    projection (vertexFrame v)=sphereEmbedding axis v := by
  unfold vertexFrame
  rw [localFrame_projection axis axis_pure axis_unit]
  rw [chartCoordinates_inverse _ v hv]
  have h := GridAdmission.choice_margin (v 0) (v 0) (by norm_num : |v 0-v 0| < 1/2)
  have hh : 0 < GridAdmission.chartDenominator (GridAdmission.southChoice (v 0)) (v 0) := by linarith
  cases hc : GridAdmission.southChoice (v 0) <;>
    simpa [chartFlip,GridAdmission.chartDenominator,hc,sub_eq_add_neg] using hh

structure Witness (τ : Trace) where
  chart : Bool
  segment : IntervalConeAdmission.Segment
  represents : ∀t : Time,sphereChart chart (segment.coordinates t)=τ t

def Witness.frame {τ : Trace} (w : Witness τ) (t : ℝ) : Q × Q :=
  localFrame axis w.chart (w.segment.coordinates t)

def Witness.value {τ : Trace} (w : Witness τ) : Q :=
  canonicalTransport axis (vertexFrame (τ startTime)) (vertexFrame (τ endTime))
    w.frame w.segment.coefficient

theorem Witness.point_unit {τ : Trace} (w : Witness τ) (t : Time) : ∑i,(τ t i)^2=1 := by
  rw [← w.represents t]
  exact sphereChart_unit _ _

theorem Witness.frame_unit {τ : Trace} (w : Witness τ) (t : ℝ) : pairNormSq (w.frame t)=1 :=
  localFrame_unit axis axis_pure axis_unit _ _

theorem Witness.endpoint_projection {τ : Trace} (w : Witness τ) (t : Time) :
    projection (vertexFrame (τ t))=projection (w.frame t) := by
  rw [vertexFrame_projection _ (w.point_unit t)]
  unfold Witness.frame
  rw [localFrame_projection axis axis_pure axis_unit,w.represents t]

theorem Witness.value_eq {τ : Trace} (w v : Witness τ) : w.value=v.value := by
  apply chart_canonicalTransport_eq axis axis_pure axis_unit
  intro t ht
  exact (w.represents ⟨t,ht⟩).trans (v.represents ⟨t,ht⟩).symm

theorem multiply_commutes (n a b : Q) (ha : a*n=n*a) (hb : b*n=n*b) :
    (a*b)*n=n*(a*b) := by rw [mul_assoc,hb,← mul_assoc,ha,mul_assoc]

theorem Witness.vertex_unit {τ : Trace} (w : Witness τ) (t : Time) :
    Quaternion.normSq (transition (vertexFrame (τ t)) (w.frame t))=1 :=
  transition_unit _ _ (vertexFrame_unit _) (w.frame_unit t) (w.endpoint_projection t)

theorem Witness.vertex_commutes {τ : Trace} (w : Witness τ) (t : Time) :
    transition (vertexFrame (τ t)) (w.frame t)*axis=axis*transition (vertexFrame (τ t)) (w.frame t) :=
  transition_commutes axis axis_pure _ _ (vertexFrame_commutes _) (localFrame_commutes axis _ _)

theorem Witness.value_unit {τ : Trace} (w : Witness τ) : Quaternion.normSq w.value=1 := by
  unfold Witness.value canonicalTransport
  have h1 := w.vertex_unit endTime
  have h0 := w.vertex_unit startTime
  change Quaternion.normSq (transition (vertexFrame (τ endTime)) (w.frame 1))=1 at h1
  change Quaternion.normSq (transition (vertexFrame (τ startTime)) (w.frame 0))=1 at h0
  rw [map_mul,map_mul,Quaternion.normSq_star,h1,h0]
  simp only [one_mul,mul_one]
  exact CircleTransport.phase_normSq axis axis_pure axis_unit _

theorem Witness.value_commutes {τ : Trace} (w : Witness τ) : w.value*axis=axis*w.value := by
  unfold Witness.value canonicalTransport
  apply multiply_commutes
  · apply multiply_commutes
    · exact w.vertex_commutes endTime
    · exact CircleTransport.phase_commutes_axis axis _
  · exact star_commutes axis _ axis_pure (w.vertex_commutes startTime)

def Witness.circle {τ : Trace} (w : Witness τ) : Circle := recover w.value w.value_unit w.value_commutes

theorem Witness.embed_circle {τ : Trace} (w : Witness τ) : embed w.circle=w.value :=
  embed_recover w.value w.value_unit w.value_commutes

theorem Witness.circle_eq {τ : Trace} (w v : Witness τ) : w.circle=v.circle := by
  apply embed_injective
  rw [w.embed_circle,v.embed_circle,w.value_eq v]

def character (τ : Trace) : Circle := by
  classical
  exact if h : Nonempty (Witness τ) then (Classical.choice h).circle else 1

theorem character_eq {τ : Trace} (w : Witness τ) : character τ=w.circle := by
  rw [character,dite_eq_left (show Nonempty (Witness τ) from ⟨w⟩)]
  exact Witness.circle_eq _ w

theorem character_embedding {τ : Trace} (w : Witness τ) : embed (character τ)=w.value := by
  rw [character_eq w,w.embed_circle]

def Witness.vertex {τ : Trace} (w : Witness τ) (t : Time) : Circle :=
  recover (transition (vertexFrame (τ t)) (w.frame t)) (w.vertex_unit t) (w.vertex_commutes t)

theorem Witness.embed_vertex {τ : Trace} (w : Witness τ) (t : Time) :
    embed (w.vertex t)=transition (vertexFrame (τ t)) (w.frame t) :=
  embed_recover _ _ _

/-- Any admitted chart computes the same trace character with its retained endpoint gauges. -/
theorem character_witness_formula {τ : Trace} (w : Witness τ) :
    character τ = w.vertex endTime *
      Circle.exp (-(∫t in (0:ℝ)..1,w.segment.coefficient t)) * (w.vertex startTime)⁻¹ := by
  apply embed_injective
  rw [character_embedding w,embed_mul,embed_mul,embed_inv,w.embed_vertex,w.embed_vertex,embed_exp]
  exact congrArg (fun q : Q=>transition (vertexFrame (τ endTime)) (w.frame 1)*q*
    star (transition (vertexFrame (τ startTime)) (w.frame 0)))
    (edgeTransport_endpoint axis w.segment.coefficient)

/-- A common finite partition of the original restricted trace, with all endpoints retained. -/
def subTime (N : ℕ) (k : Fin N) (t : Time) : Time := by
  refine ⟨((k:ℝ)+(t:ℝ))/(N:ℝ),?_,?_⟩
  · exact div_nonneg (add_nonneg (Nat.cast_nonneg _) t.property.1) (Nat.cast_nonneg _)
  · have hN : (0:ℝ)<N := Nat.cast_pos.mpr (Nat.zero_lt_of_lt k.isLt)
    apply (div_le_one hN).mpr
    have hk : (k:ℝ)+1≤N := by exact_mod_cast k.isLt
    linarith [t.property.2]

def subTrace (N : ℕ) (τ : Trace) (k : Fin N) : Trace := fun t=>τ (subTime N k t)

def refinedCharacter (N : ℕ) (τ : Trace) : Circle := ∏k:Fin N,character (subTrace N τ k)

theorem refinedCharacter_congr (N : ℕ) (τ σ : Trace) (h : τ=σ) :
    refinedCharacter N τ=refinedCharacter N σ := congrArg (refinedCharacter N) h

/-- Actual admissions evaluate every subedge; no unadmitted branch enters this product. -/
theorem refinedCharacter_embedding (N : ℕ) (τ : Trace)
    (w : ∀k:Fin N,Witness (subTrace N τ k)) :
    refinedCharacter N τ=∏k:Fin N,(w k).circle := by
  apply Finset.prod_congr rfl
  intro k _
  exact character_eq (w k)

/-- A collapsed edge contributes the identity, derived from a constant coordinate witness. -/
theorem character_constant (v : Vec) (hv : ∑i,(v i)^2=1) : character (fun _=>v)=1 := by
  let c := GridAdmission.southChoice (v 0)
  let z := chartCoordinates c v
  let γ : IntervalConeAdmission.Segment := {
    coordinates := fun _=>z
    velocity := fun _=>0
    derivative := fun t _=>(hasDerivAt_const t z).hasDerivWithinAt
    velocityContinuous := continuousOn_const }
  have hrep : sphereChart c z=v := by
    apply chartCoordinates_inverse c v hv
    have h := GridAdmission.choice_margin (v 0) (v 0) (by norm_num : |v 0-v 0|<1/2)
    have hh : 0<GridAdmission.chartDenominator c (v 0) := by dsimp [c]; linarith
    cases hc : c <;> simpa [chartFlip,GridAdmission.chartDenominator,hc,sub_eq_add_neg] using hh
  let w : Witness (fun _=>v) := ⟨c,γ,fun _=>hrep⟩
  have hcoef : γ.coefficient=fun _=>0 := by
    funext t
    simp [γ,IntervalConeAdmission.Segment.coefficient,EdgeParametrization.connection]
  have hend : w.vertex endTime=w.vertex startTime := rfl
  rw [character_witness_formula w,hend]
  change w.vertex startTime * Circle.exp (-(∫t in (0:ℝ)..1,γ.coefficient t)) *
    (w.vertex startTime)⁻¹=1
  rw [hcoef]
  simp

end
end LinkedTower.TraceTransport
