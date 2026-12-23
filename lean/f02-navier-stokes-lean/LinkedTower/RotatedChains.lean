import LinkedTower.TriangleChains

/-!
# Proper rotation of actual smooth spanning chains

The same fixed oriented orthonormal basis acts on the physical surface,
its actual derivatives, each restricted boundary trace, and every integer
chain coefficient. Signed area is preserved using determinant +1.
-/
namespace LinkedTower.RotatedChains
open Set LinkedTower.AreaStokes LinkedTower.SphereBasis LinkedTower.GreatSphereFrame
open LinkedTower.Sp2Transfer LinkedTower.SurfaceData LinkedTower.DuffyTriangle
open LinkedTower.TraceTransport LinkedTower.TriangleChains LinkedTower.ChainQuantization
open scoped BigOperators Interval
noncomputable section

def coordinateLinear (p u : Vec3) : Vec3 →ₗ[ℝ] Vec3 where
  toFun := coordinates p u
  map_add' := by
    intro a b
    funext i
    fin_cases i <;> simp [coordinates,dot,add_mul,Finset.sum_add_distrib]
  map_smul' := by
    intro r a
    funext i
    fin_cases i <;> simp [coordinates,dot,smul_eq_mul,Finset.mul_sum,mul_assoc]

def coordinateMap (p u : Vec3) : Vec3 →L[ℝ] Vec3 :=
  (coordinateLinear p u).toContinuousLinearMap

/-- Proper orientation follows from the already proved reconstruction triple identity. -/
theorem coordinates_triple (p u a b c : Vec3) (hp : dot p p=1)
    (hu : dot u u=1) (hpu : dot p u=0) :
    triple (coordinates p u a) (coordinates p u b) (coordinates p u c) =
      triple a b c := by
  have h := recover_triple p u (coordinates p u a) (coordinates p u b)
    (coordinates p u c) hp hu hpu
  rw [recover_coordinates p u a hp hu hpu,recover_coordinates p u b hp hu hpu,
    recover_coordinates p u c hp hu hpu] at h
  simpa only [triple_eq_dot] using h.symm

theorem coordinates_unit (p u a : Vec3) (hp : dot p p=1)
    (hu : dot u u=1) (hpu : dot p u=0) (ha : ∑ i,(a i)^2=1) :
    ∑ i,(coordinates p u a i)^2=1 := by
  have h := coordinates_norm p u a hp hu hpu
  have ha' : dot a a=1 := by simpa [dot,pow_two] using ha
  rw [ha'] at h
  simpa [dot,pow_two] using h

def rotatedSurface (p u : Vec3) (hp : dot p p=1)
    (hu : dot u u=1) (hpu : dot p u=0) (S : Surface) : Surface where
  domain := S.domain
  domain_open := S.domain_open
  point := fun z => coordinates p u (S.point z)
  smooth := (coordinateMap p u).contDiff.comp_contDiffOn S.smooth
  unit := fun z hz => coordinates_unit p u (S.point z) hp hu hpu (S.unit z hz)

/-- Actual derivative of the rotated physical surface, on its unchanged local domain. -/
theorem rotatedSurface_hasFDerivAt (p u : Vec3) (hp : dot p p=1)
    (hu : dot u u=1) (hpu : dot p u=0) (S : Surface) (z : Plane)
    (hz : z ∈ S.domain) :
    HasFDerivAt (rotatedSurface p u hp hu hpu S).point
      ((coordinateMap p u).comp (fderiv ℝ S.point z)) z := by
  have hd := ((S.smooth z hz).contDiffAt (S.domain_open.mem_nhds hz)).differentiableAt
    (by norm_num)
  exact (coordinateMap p u).hasFDerivAt.comp z hd.hasFDerivAt

theorem rotatedSurface_density (p u : Vec3) (hp : dot p p=1)
    (hu : dot u u=1) (hpu : dot p u=0) (S : Surface) (z : Plane)
    (hz : z ∈ S.domain) :
    (rotatedSurface p u hp hu hpu S).density z = S.density z := by
  unfold Surface.density
  rw [(rotatedSurface_hasFDerivAt p u hp hu hpu S z hz).fderiv]
  exact coordinates_triple p u (S.point z)
    (fderiv ℝ S.point z (1,0)) (fderiv ℝ S.point z (0,1)) hp hu hpu

theorem rotatedSurface_area (p u : Vec3) (hp : dot p p=1)
    (hu : dot u u=1) (hpu : dot p u=0) (S : Surface) (a c b d : ℝ)
    (hrect : uIcc a b ×ˢ uIcc c d ⊆ S.domain) :
    (rotatedSurface p u hp hu hpu S).area a c b d = S.area a c b d := by
  apply GridIntegration.rectangle_integral_congr
  intro z hz
  exact rotatedSurface_density p u hp hu hpu S z (hrect hz)

def rotatedTriangle (p u : Vec3) (hp : dot p p=1)
    (hu : dot u u=1) (hpu : dot p u=0) (T : Triangle) : Triangle where
  surface := rotatedSurface p u hp hu hpu T.surface
  contains_triangle := T.contains_triangle

theorem rotatedTriangle_area (p u : Vec3) (hp : dot p p=1)
    (hu : dot u u=1) (hpu : dot p u=0) (T : Triangle) :
    (rotatedTriangle p u hp hu hpu T).area = T.area := by
  unfold Triangle.area
  apply intervalIntegral.integral_congr
  intro s hs
  have hs' : s ∈ Icc (0:ℝ) 1 := by simpa using hs
  apply intervalIntegral.integral_congr
  intro t ht
  have ht' : t ∈ Icc (0:ℝ) (1-s) := by
    simpa only [uIcc_of_le (sub_nonneg.mpr hs'.2)] using ht
  exact rotatedSurface_density p u hp hu hpu T.surface (s,t)
    (T.contains_triangle ⟨hs'.1,ht'.1,by linarith [ht'.2]⟩)

def rotationTrace (p u : Vec3) (τ : Trace) : Trace :=
  fun t => coordinates p u (τ t)

theorem rotationTrace_recovery (p u : Vec3) (hp : dot p p=1)
    (hu : dot u u=1) (hpu : dot p u=0) (τ : Trace) :
    (fun t => recover p u (rotationTrace p u τ t)) = τ := by
  funext t
  exact recover_coordinates p u (τ t) hp hu hpu

theorem rotatedTriangle_trace01 (p u : Vec3) (hp : dot p p=1)
    (hu : dot u u=1) (hpu : dot p u=0) (T : Triangle) :
    trace01 (rotatedTriangle p u hp hu hpu T) = rotationTrace p u (trace01 T) := rfl

theorem rotatedTriangle_trace12 (p u : Vec3) (hp : dot p p=1)
    (hu : dot u u=1) (hpu : dot p u=0) (T : Triangle) :
    trace12 (rotatedTriangle p u hp hu hpu T) = rotationTrace p u (trace12 T) := rfl

theorem rotatedTriangle_trace02 (p u : Vec3) (hp : dot p p=1)
    (hu : dot u u=1) (hpu : dot p u=0) (T : Triangle) :
    trace02 (rotatedTriangle p u hp hu hpu T) = rotationTrace p u (trace02 T) := rfl

theorem rotatedTriangle_boundary (p u : Vec3) (hp : dot p p=1)
    (hu : dot u u=1) (hpu : dot p u=0) (T : Triangle) :
    triangleBoundary (rotatedTriangle p u hp hu hpu T) =
      FreeAbelianGroup.map (rotationTrace p u) (triangleBoundary T) := by
  simp only [triangleBoundary,rotatedTriangle_trace01,rotatedTriangle_trace12,
    rotatedTriangle_trace02,map_add,map_sub,FreeAbelianGroup.map_of_apply]

def rotatedChain (p u : Vec3) (hp : dot p p=1)
    (hu : dot u u=1) (hpu : dot p u=0) :
    FreeAbelianGroup Triangle →+ FreeAbelianGroup Triangle :=
  FreeAbelianGroup.map (rotatedTriangle p u hp hu hpu)

/-- The complete formal boundary rotates, preserving every restricted trace and coefficient. -/
theorem boundary_rotated_chain (p u : Vec3) (hp : dot p p=1)
    (hu : dot u u=1) (hpu : dot p u=0) (c : FreeAbelianGroup Triangle) :
    boundary (rotatedChain p u hp hu hpu c) =
      FreeAbelianGroup.map (rotationTrace p u) (boundary c) := by
  have hh : boundary.comp (rotatedChain p u hp hu hpu) =
      (FreeAbelianGroup.map (rotationTrace p u)).comp boundary := by
    apply FreeAbelianGroup.lift_ext
    intro T
    simpa [rotatedChain,TriangleChains.boundary,CellularCancellation.chainBoundary] using
      rotatedTriangle_boundary p u hp hu hpu T
  exact congrArg (fun h : FreeAbelianGroup Triangle →+ FreeAbelianGroup Trace => h c) hh

/-- The area equality respects arbitrary finite integer chains. -/
theorem chain_area (p u : Vec3) (hp : dot p p=1)
    (hu : dot u u=1) (hpu : dot p u=0) (c : FreeAbelianGroup Triangle) :
    chainArea Triangle.area (rotatedChain p u hp hu hpu c) = chainArea Triangle.area c := by
  have hh : (chainArea Triangle.area).comp (rotatedChain p u hp hu hpu) =
      chainArea Triangle.area := by
    apply FreeAbelianGroup.lift_ext
    intro T
    simpa [rotatedChain,chainArea] using rotatedTriangle_area p u hp hu hpu T
  exact congrArg (fun h : FreeAbelianGroup Triangle →+ ℝ => h c) hh

end
end LinkedTower.RotatedChains
