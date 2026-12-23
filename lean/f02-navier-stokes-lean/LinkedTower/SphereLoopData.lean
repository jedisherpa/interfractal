import LinkedTower.OmittedPoint
import LinkedTower.SphereBasis
import LinkedTower.IntervalConeAdmission

/-!
# Arbitrary finite piecewise-C¹ sphere loops and their derived proper chart

Inputs are actual interval curves, velocities, unit-sphere membership and cyclic
endpoint matching. The omitted point and oriented chart basis are conclusions.
All original pieces and their order remain in the loop record.
-/
namespace LinkedTower.SphereLoopData
open LinkedTower.SphereBasis
open LinkedTower.IntervalConeAdmission
noncomputable section

structure Segment where
  point : ℝ → Vec3
  velocity : ℝ → Vec3
  derivative : ∀ t ∈ parameterInterval,
    HasDerivWithinAt point (velocity t) parameterInterval t
  velocityContinuous : ContinuousOn velocity parameterInterval
  unit : ∀ t ∈ parameterInterval, dot (point t) (point t) = 1

theorem Segment.pointContinuous (γ : Segment) : ContinuousOn γ.point parameterInterval :=
  fun t ht => (γ.derivative t ht).continuousWithinAt

/-- Nonempty finite ordered pieces with all joins, including the last-to-first join. -/
structure Loop (m : ℕ) where
  pieces : Fin (m+1) → Segment
  closed : ∀ i, (pieces i).point 1 = (pieces (i+1)).point 0

/-- Derived chart data; it does not contain an area identity or transport premise. -/
structure FrameChoice {m : ℕ} (γ : Loop m) where
  center : Vec3
  tangent : Vec3
  centerUnit : dot center center = 1
  tangentUnit : dot tangent tangent = 1
  orthogonal : dot center tangent = 0
  avoidsAntipode : ∀ i t, t ∈ parameterInterval → (γ.pieces i).point t ≠ -center

theorem exists_frameChoice {m : ℕ} (γ : Loop m) : Nonempty (FrameChoice γ) := by
  have hd : ∀ i, DifferentiableOn ℝ (γ.pieces i).point OmittedPoint.interval := by
    intro i t ht
    exact ((γ.pieces i).derivative t ht).differentiableWithinAt
  obtain ⟨p, hp, ha⟩ := OmittedPoint.exists_omitted_point (fun i => (γ.pieces i).point) hd
  have hp' : dot p p = 1 := by simpa [OmittedPoint.unitSphere, dot, pow_two] using hp
  have hc : dot (-p) (-p) = 1 := (dot_neg_self p).trans hp'
  obtain ⟨u, ho, hu⟩ := exists_perpendicular_unit (-p) hc
  exact ⟨⟨-p,u,hc,hu,ho,fun i t ht => by simpa using ha i t ht⟩⟩

def chooseFrame {m : ℕ} (γ : Loop m) : FrameChoice γ :=
  Classical.choice (exists_frameChoice γ)

def FrameChoice.rotatedPoint {m : ℕ} {γ : Loop m} (C : FrameChoice γ)
    (i : Fin (m+1)) (t : ℝ) : Vec3 := coordinates C.center C.tangent ((γ.pieces i).point t)

def FrameChoice.rotatedVelocity {m : ℕ} {γ : Loop m} (C : FrameChoice γ)
    (i : Fin (m+1)) (t : ℝ) : Vec3 := coordinates C.center C.tangent ((γ.pieces i).velocity t)

theorem FrameChoice.orientation {m : ℕ} {γ : Loop m} (C : FrameChoice γ) :
    dot C.center (cross C.tangent (cross C.center C.tangent)) = 1 := by
  rw [oriented_volume, C.centerUnit, C.tangentUnit, C.orthogonal]
  norm_num

theorem FrameChoice.rotated_derivative {m : ℕ} {γ : Loop m} (C : FrameChoice γ)
    (i : Fin (m+1)) (t : ℝ) (ht : t ∈ parameterInterval) :
    HasDerivWithinAt (C.rotatedPoint i) (C.rotatedVelocity i t) parameterInterval t :=
  coordinates_hasDerivWithinAt C.center C.tangent (γ.pieces i).point _ _ t
    ((γ.pieces i).derivative t ht)

theorem FrameChoice.rotated_velocityContinuous {m : ℕ} {γ : Loop m}
    (C : FrameChoice γ) (i : Fin (m+1)) : ContinuousOn (C.rotatedVelocity i) parameterInterval :=
  (coordinates_continuous C.center C.tangent).comp_continuousOn
    (γ.pieces i).velocityContinuous

theorem FrameChoice.rotated_unit {m : ℕ} {γ : Loop m} (C : FrameChoice γ)
    (i : Fin (m+1)) (t : ℝ) (ht : t ∈ parameterInterval) :
    ∑ j, (C.rotatedPoint i t j)^2 = 1 := by
  have h := coordinates_norm C.center C.tangent ((γ.pieces i).point t)
    C.centerUnit C.tangentUnit C.orthogonal
  rw [(γ.pieces i).unit t ht] at h
  simpa [FrameChoice.rotatedPoint, dot, pow_two] using h

theorem FrameChoice.chart_positive {m : ℕ} {γ : Loop m} (C : FrameChoice γ)
    (i : Fin (m+1)) (t : ℝ) (ht : t ∈ parameterInterval) :
    0 < 1+C.rotatedPoint i t 0 :=
  north_denominator_positive C.center C.tangent ((γ.pieces i).point t)
    C.centerUnit C.tangentUnit C.orthogonal ((γ.pieces i).unit t ht) (C.avoidsAntipode i t ht)

theorem FrameChoice.reconstruction {m : ℕ} {γ : Loop m} (C : FrameChoice γ)
    (i : Fin (m+1)) (t : ℝ) :
    recover C.center C.tangent (C.rotatedPoint i t) = (γ.pieces i).point t :=
  recover_coordinates C.center C.tangent _ C.centerUnit C.tangentUnit C.orthogonal

theorem FrameChoice.rotated_closed {m : ℕ} {γ : Loop m} (C : FrameChoice γ)
    (i : Fin (m+1)) : C.rotatedPoint i 1 = C.rotatedPoint (i+1) 0 :=
  congrArg (coordinates C.center C.tangent) (γ.closed i)

end
end LinkedTower.SphereLoopData
