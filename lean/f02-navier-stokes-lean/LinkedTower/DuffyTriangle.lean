import LinkedTower.SurfaceData

/-! A genuine smooth triangle-to-square adapter with actual Jacobian and boundary traces. -/
namespace LinkedTower.DuffyTriangle
open Set LinkedTower.AreaStokes LinkedTower.Sp2Transfer
open scoped Interval Topology
noncomputable section

abbrev Vec := Fin 3 → ℝ

def triangle : Set Plane := {z | 0 ≤ z.1 ∧ 0 ≤ z.2 ∧ z.1+z.2 ≤ 1}

def duffy (z : Plane) : Plane := (z.1,(1-z.1)*z.2)

def dDuffy (z : Plane) : Plane →L[ℝ] Plane :=
  dx.prod ((1-z.1) • dy + z.2 • (-dx))

theorem duffy_hasFDerivAt (z : Plane) : HasFDerivAt duffy (dDuffy z) z := by
  have hx : HasFDerivAt (fun w : Plane => w.1) dx z := hasFDerivAt_fst
  have hy : HasFDerivAt (fun w : Plane => w.2) dy z := hasFDerivAt_snd
  convert! hx.prodMk (((hasFDerivAt_const (1 : ℝ) z).sub hx).mul hy) using 1
  simp [dDuffy]

theorem duffy_contDiff : ContDiff ℝ 2 duffy :=
  contDiff_fst.prodMk ((contDiff_const.sub contDiff_fst).mul contDiff_snd)

theorem duffy_det (z : Plane) :
    (dDuffy z (1,0)).1*(dDuffy z (0,1)).2 -
      (dDuffy z (1,0)).2*(dDuffy z (0,1)).1 = 1-z.1 := by
  simp [dDuffy, dx, dy]

theorem duffy_maps_square : MapsTo duffy GridAdmission.square triangle := by
  intro z hz
  refine ⟨hz.1.1,mul_nonneg (sub_nonneg.mpr hz.1.2) hz.2.1,?_⟩
  dsimp [duffy]
  nlinarith [hz.1.2,hz.2.2]

theorem linear_coordinates (L : Plane →L[ℝ] Vec) (v : Plane) :
    L v = v.1 • L (1,0) + v.2 • L (0,1) := by
  have h : v = v.1 • ((1,0) : Plane) + v.2 • ((0,1) : Plane) := by
    ext <;> simp
  rw [h, map_add, map_smul, map_smul]
  simp

theorem triple_linear_transform (p : Vec) (L : Plane →L[ℝ] Vec)
    (v w : Plane) :
    triple p (L v) (L w) =
      (v.1*w.2-v.2*w.1) * triple p (L (1,0)) (L (0,1)) := by
  rw [linear_coordinates L v,linear_coordinates L w]
  simp only [triple, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  ring

theorem pullback_density (q : Plane → Vec) (z : Plane)
    (hq : DifferentiableAt ℝ q (duffy z)) :
    triple (q (duffy z))
      (fderiv ℝ (fun w => q (duffy w)) z (1,0))
      (fderiv ℝ (fun w => q (duffy w)) z (0,1)) =
      (1-z.1) * triple (q (duffy z))
        (fderiv ℝ q (duffy z) (1,0)) (fderiv ℝ q (duffy z) (0,1)) := by
  have hd : fderiv ℝ (fun w => q (duffy w)) z =
      (fderiv ℝ q (duffy z)).comp (dDuffy z) :=
    (hq.hasFDerivAt.comp z (duffy_hasFDerivAt z)).fderiv
  rw [hd]
  exact (triple_linear_transform (q (duffy z)) (fderiv ℝ q (duffy z))
    (dDuffy z (1,0)) (dDuffy z (0,1))).trans (by rw [duffy_det])

/-- Exact one-dimensional substitution; includes the collapsed fiber at `u=1`. -/
theorem fiber_substitution (g : Plane → ℝ) (u : ℝ) :
    (∫ v in (0:ℝ)..1, (1-u)*g (duffy (u,v))) =
      ∫ w in (0:ℝ)..(1-u), g (u,w) := by
  rw [intervalIntegral.integral_const_mul]
  simpa only [duffy, smul_eq_mul, mul_zero, mul_one] using
    intervalIntegral.smul_integral_comp_mul_left (fun w => g (u,w)) (a := 0) (b := 1) (1-u)

def e01 (t : ℝ) : Plane := (t,0)
def e12 (t : ℝ) : Plane := (1-t,t)
def e02 (t : ℝ) : Plane := (0,t)

theorem bottom_trace (t : ℝ) : duffy (t,0) = e01 t := by simp [duffy,e01]
theorem right_trace (t : ℝ) : duffy (1,t) = (1,0) := by simp [duffy]
theorem top_trace (t : ℝ) : duffy (t,1) = e12 (1-t) := by simp [duffy,e12]
theorem left_trace (t : ℝ) : duffy (0,t) = e02 t := by simp [duffy,e02]

/-- The normalized square boundary retains its actual orientation. -/
theorem oriented_boundary_trace (k : Fin 4) (t : ℝ) :
    duffy (EdgeParametrization.edgePoint 0 0 1 1 k t) =
      ![e01 t,(1,0),e12 t,e02 (1-t)] k := by
  fin_cases k <;> simp [EdgeParametrization.edgePoint,duffy,e01,e12,e02,sub_eq_add_neg]


/-- Pullback regularity is local on the actual open preimage. -/
def pullback (S : SurfaceData.Surface) : SurfaceData.Surface where
  domain := duffy ⁻¹' S.domain
  domain_open := S.domain_open.preimage duffy_contDiff.continuous
  point := fun z => S.point (duffy z)
  smooth := S.smooth.comp duffy_contDiff.contDiffOn (fun _ hz => hz)
  unit := fun z hz => S.unit (duffy z) hz

theorem pullback_actual_density (S : SurfaceData.Surface) (z : Plane)
    (hz : z ∈ (pullback S).domain) :
    (pullback S).density z = (1-z.1) * S.density (duffy z) := by
  exact pullback_density S.point z
    (((S.smooth (duffy z) hz).contDiffAt (S.domain_open.mem_nhds hz)).differentiableAt
      (by norm_num))

structure Triangle where
  surface : SurfaceData.Surface
  contains_triangle : triangle ⊆ surface.domain

/-- An arbitrary smooth spherical triangle gives ordinary smooth square data. -/
def Triangle.toSquare (T : Triangle) : SurfaceData.Square where
  surface := pullback T.surface
  contains_square := fun _ hz => T.contains_triangle (duffy_maps_square hz)

def Triangle.area (T : Triangle) : ℝ :=
  ∫ u in (0:ℝ)..1, ∫ w in (0:ℝ)..(1-u), T.surface.density (u,w)

/-- The square's independently geometric area equals the usual triangle integral. -/
theorem Triangle.area_eq_square (T : Triangle) : T.toSquare.area = T.area := by
  unfold SurfaceData.Square.area SurfaceData.Surface.area Triangle.area
  apply intervalIntegral.integral_congr
  intro u hu
  calc
    _ = ∫ v in (0:ℝ)..1, (1-u)*T.surface.density (duffy (u,v)) := by
      apply intervalIntegral.integral_congr
      intro v hv
      apply pullback_actual_density
      exact T.toSquare.contains_square ⟨by simpa using hu,by simpa using hv⟩
    _ = _ := fiber_substitution T.surface.density u

/-- All four adapted boundary paths are the exact original physical traces. -/
theorem Triangle.boundary_trace (T : Triangle) (k : Fin 4) (t : ℝ) :
    T.toSquare.surface.point (EdgeParametrization.edgePoint 0 0 1 1 k t) =
      ![T.surface.point (e01 t),T.surface.point (1,0),
        T.surface.point (e12 t),T.surface.point (e02 (1-t))] k := by
  change T.surface.point (duffy (EdgeParametrization.edgePoint 0 0 1 1 k t)) = _
  rw [oriented_boundary_trace]
  fin_cases k <;> rfl

end
end LinkedTower.DuffyTriangle
