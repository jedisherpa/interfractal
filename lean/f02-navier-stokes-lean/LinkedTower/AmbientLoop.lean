import LinkedTower.SphereLoopData
import LinkedTower.GreatSphereFrame

/-!
# Actual ambient great-sphere curves admit the coordinate-loop interface

Input paths take values in the five-dimensional real Hopf base. The only
geometric input is unit length and membership in the specified great-sphere
three-plane on the parameter interval. Coordinates, their actual derivatives,
and the unit-sphere loop record are derived by a continuous real-linear map.
No stereographic chart, omitted point, area identity, or derivative extension
outside the interval is an input.
-/
namespace LinkedTower.AmbientLoop
open LinkedTower.Sp2Transfer LinkedTower.GreatSphereFrame LinkedTower.SphereBasis
open LinkedTower.IntervalConeAdmission
noncomputable section

def coordinates (F : OrientedFrame) (p : Base) : Vec3 :=
  fun j => baseInner (F.frame j) p

def coordinateLinear (F : OrientedFrame) : Base →ₗ[ℝ] Vec3 where
  toFun := coordinates F
  map_add' := by
    intro p q
    funext j
    exact baseInner_add_right (F.frame j) p q
  map_smul' := by
    intro r p
    funext j
    exact baseInner_smul_right (F.frame j) p r

def coordinateContinuous (F : OrientedFrame) : Base →L[ℝ] Vec3 :=
  (coordinateLinear F).toContinuousLinearMap

theorem coordinates_continuous (F : OrientedFrame) : Continuous (coordinates F) :=
  (coordinateContinuous F).continuous

theorem coordinates_hasDerivWithinAt (F : OrientedFrame) (p : ℝ → Base)
    (v : Base) (S : Set ℝ) (t : ℝ) (hp : HasDerivWithinAt p v S t) :
    HasDerivWithinAt (fun s => coordinates F (p s)) (coordinates F v) S t :=
  (coordinateContinuous F).hasFDerivAt.comp_hasDerivWithinAt t hp

theorem coordinates_embed (F : OrientedFrame) (c : Vec3) : coordinates F (F.embed c) = c := by
  funext j
  exact F.embed_coordinates c j

theorem reconstruct (F : OrientedFrame) (p : Base) (hp : p ∈ Set.range F.embed) :
    F.embed (coordinates F p) = p := by
  rcases hp with ⟨c,rfl⟩
  rw [coordinates_embed]

theorem coordinates_unit (F : OrientedFrame) (p : Base)
    (hunit : baseNormSq p = 1) (hspan : p ∈ Set.range F.embed) :
    dot (coordinates F p) (coordinates F p) = 1 := by
  rw [← F.embed_norm, reconstruct F p hspan, hunit]

/-- An actual ambient C1 segment, with all hypotheses restricted to Icc 0 1. -/
structure Segment (F : OrientedFrame) where
  point : ℝ → Base
  velocity : ℝ → Base
  derivative : ∀ t ∈ parameterInterval,
    HasDerivWithinAt point (velocity t) parameterInterval t
  velocityContinuous : ContinuousOn velocity parameterInterval
  unit : ∀ t ∈ parameterInterval, baseNormSq (point t) = 1
  inPlane : ∀ t ∈ parameterInterval, point t ∈ Set.range F.embed

theorem Segment.pointContinuous {F : OrientedFrame} (γ : Segment F) :
    ContinuousOn γ.point parameterInterval :=
  fun t ht => (γ.derivative t ht).continuousWithinAt

def encodedSegment {F : OrientedFrame} (γ : Segment F) : SphereLoopData.Segment where
  point := fun t => coordinates F (γ.point t)
  velocity := fun t => coordinates F (γ.velocity t)
  derivative := fun t ht => coordinates_hasDerivWithinAt F γ.point (γ.velocity t)
    parameterInterval t (γ.derivative t ht)
  velocityContinuous := (coordinates_continuous F).comp_continuousOn γ.velocityContinuous
  unit := fun t ht => coordinates_unit F (γ.point t) (γ.unit t ht) (γ.inPlane t ht)

theorem encodedSegment_point {F : OrientedFrame} (γ : Segment F) (t : ℝ) :
    (encodedSegment γ).point t = coordinates F (γ.point t) := rfl

theorem encodedSegment_velocity {F : OrientedFrame} (γ : Segment F) (t : ℝ) :
    (encodedSegment γ).velocity t = coordinates F (γ.velocity t) := rfl

theorem encodedSegment_reconstruction {F : OrientedFrame} (γ : Segment F)
    (t : ℝ) (ht : t ∈ parameterInterval) :
    F.embed ((encodedSegment γ).point t) = γ.point t :=
  reconstruct F (γ.point t) (γ.inPlane t ht)

/-- Original ambient pieces are retained in order, including the last-first join. -/
structure Loop (F : OrientedFrame) (m : ℕ) where
  pieces : Fin (m+1) → Segment F
  closed : ∀ i, (pieces i).point 1 = (pieces (i+1)).point 0

def encodedLoop {F : OrientedFrame} {m : ℕ} (γ : Loop F m) : SphereLoopData.Loop m where
  pieces := fun i => encodedSegment (γ.pieces i)
  closed := fun i => congrArg (coordinates F) (γ.closed i)

theorem encodedLoop_reconstruction {F : OrientedFrame} {m : ℕ} (γ : Loop F m)
    (i : Fin (m+1)) (t : ℝ) (ht : t ∈ parameterInterval) :
    F.embed (((encodedLoop γ).pieces i).point t) = (γ.pieces i).point t :=
  encodedSegment_reconstruction (γ.pieces i) t ht

theorem encodedLoop_velocity {F : OrientedFrame} {m : ℕ} (γ : Loop F m)
    (i : Fin (m+1)) (t : ℝ) :
    ((encodedLoop γ).pieces i).velocity t = coordinates F ((γ.pieces i).velocity t) := rfl

end
end LinkedTower.AmbientLoop
