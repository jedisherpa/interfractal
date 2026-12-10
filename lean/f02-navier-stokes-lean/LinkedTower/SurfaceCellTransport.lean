import LinkedTower.SurfaceData
import LinkedTower.TraceTransport

/-! Actual locally smooth surface cells admit the physical trace character.
The resulting area formula is derived from local Stokes and endpoint-gauge cancellation. -/
namespace LinkedTower.SurfaceCellTransport
open Set LinkedTower.AreaStokes LinkedTower.SurfaceData
open LinkedTower.LocalSurfaceStokes LinkedTower.TraceTransport LinkedTower.CircleScalars
open scoped Interval Topology
noncomputable section

def hPath (a b y t : ℝ) : Plane := (a+(b-a)*t,y)
def vPath (x c d t : ℝ) : Plane := (x,c+(d-c)*t)
def hTrace (S : Surface) (a b y : ℝ) : Trace := fun t => S.point (hPath a b y t)
def vTrace (S : Surface) (x c d : ℝ) : Trace := fun t => S.point (vPath x c d t)

theorem hPath_derivative (a b y t : ℝ) : HasDerivAt (hPath a b y) (b-a,0) t := by
  convert! ((hasDerivAt_id t).const_mul (b-a) |>.const_add a).prodMk
    (hasDerivAt_const t y) using 1
  simp

theorem vPath_derivative (x c d t : ℝ) : HasDerivAt (vPath x c d) (0,d-c) t := by
  convert! (hasDerivAt_const t x).prodMk
    ((hasDerivAt_id t).const_mul (d-c) |>.const_add c) using 1
  simp

theorem affine_mem (a b t : ℝ) (ht : t ∈ Icc (0:ℝ) 1) :
    a+(b-a)*t ∈ uIcc a b := by
  rcases le_total a b with hab | hba
  · rw [uIcc_of_le hab]
    constructor
    · nlinarith [mul_nonneg (sub_nonneg.mpr hab) ht.1]
    · nlinarith [mul_nonneg (sub_nonneg.mpr hab) (sub_nonneg.mpr ht.2)]
  · rw [uIcc_of_ge hba]
    constructor
    · nlinarith [mul_nonneg (sub_nonneg.mpr hba) (sub_nonneg.mpr ht.2)]
    · nlinarith [mul_nonneg (sub_nonneg.mpr hba) ht.1]

def chartSegment (S : Surface) (south : Bool) (path : ℝ → Plane) (v : Plane)
    (hp : ∀ t, HasDerivAt path v t)
    (hm : MapsTo path (Icc (0:ℝ) 1) S.domain)
    (hc : ∀ t ∈ Icc (0:ℝ) 1, 0 < 1+chartFlip south (S.point (path t)) 0) :
    IntervalConeAdmission.Segment where
  coordinates := fun t => chartCoordinates south (S.point (path t))
  velocity := fun t => fderiv ℝ (fun z => chartCoordinates south (S.point z)) (path t) v
  derivative := by
    intro t ht
    have hregion := isOpen_chartRegion south S.point S.domain S.domain_open S.smooth
    have hct := chartCoordinates_contDiffOn south S.point S.domain S.smooth
    have hd := ((hct (path t) ⟨hm ht,hc t ht⟩).contDiffAt
      (hregion.mem_nhds ⟨hm ht,hc t ht⟩)).differentiableAt (by norm_num)
    exact (hd.hasFDerivAt.comp_hasDerivAt t (hp t)).hasDerivWithinAt
  velocityContinuous := by
    have hregion := isOpen_chartRegion south S.point S.domain S.domain_open S.smooth
    have hct := chartCoordinates_contDiffOn south S.point S.domain S.smooth
    have hd := hct.continuousOn_fderiv_of_isOpen hregion (by norm_num)
    have hpcont : ContinuousOn path (Icc (0:ℝ) 1) := fun t _ => (hp t).continuousAt.continuousWithinAt
    exact (hd.comp hpcont (fun t ht => ⟨hm ht,hc t ht⟩)).clm_apply continuousOn_const

def chartWitness (S : Surface) (south : Bool) (path : ℝ → Plane) (v : Plane)
    (hp : ∀ t, HasDerivAt path v t)
    (hm : MapsTo path (Icc (0:ℝ) 1) S.domain)
    (hc : ∀ t ∈ Icc (0:ℝ) 1, 0 < 1+chartFlip south (S.point (path t)) 0) :
    Witness (fun t => S.point (path t)) where
  chart := south
  segment := chartSegment S south path v hp hm hc
  represents := fun t => chartCoordinates_inverse south (S.point (path t))
    (S.unit (path t) (hm t.property)) (hc t t.property)

theorem chartSegment_coefficient (S : Surface) (south : Bool) (path : ℝ → Plane) (v : Plane)
    (hp : ∀ t, HasDerivAt path v t)
    (hm : MapsTo path (Icc (0:ℝ) 1) S.domain)
    (hc : ∀ t ∈ Icc (0:ℝ) 1, 0 < 1+chartFlip south (S.point (path t)) 0) (t : ℝ) :
    (chartSegment S south path v hp hm hc).coefficient t =
      pulled (fun z => chartCoordinates south (S.point z)) v (path t) :=
  (pulled_eq_connection (fun z => chartCoordinates south (S.point z)) v (path t)).symm

theorem pulled_smul (f : Plane → Plane) (v z : Plane) (r : ℝ) :
    pulled f (r • v) z = r * pulled f v z := by
  simp only [pulled,map_smul,Prod.smul_fst,Prod.smul_snd,smul_eq_mul]
  ring

theorem horizontal_integral (f : Plane → Plane) (a b y : ℝ) :
    (∫ t in (0:ℝ)..1, pulled f (b-a,0) (hPath a b y t)) =
      ∫ s in a..b, pulled f (1,0) (s,y) := by
  have hv : ((b-a,0) : Plane) = (b-a) • ((1,0) : Plane) := by simp
  simp only [hv,pulled_smul,hPath]
  exact EdgeParametrization.affine_integral (fun s => pulled f (1,0) (s,y)) a b

theorem vertical_integral (f : Plane → Plane) (x c d : ℝ) :
    (∫ t in (0:ℝ)..1, pulled f (0,d-c) (vPath x c d t)) =
      ∫ s in c..d, pulled f (0,1) (x,s) := by
  have hv : ((0,d-c) : Plane) = (d-c) • ((0,1) : Plane) := by simp
  simp only [hv,pulled_smul,vPath]
  exact EdgeParametrization.affine_integral (fun s => pulled f (0,1) (x,s)) c d


/-- A horizontal physical edge receives a genuine chart witness from local smoothness. -/
def hWitness (S : Surface) (south : Bool) (a b y : ℝ)
    (hm : ∀ s ∈ uIcc a b, (s,y) ∈ S.domain)
    (hc : ∀ s ∈ uIcc a b, 0 < 1+chartFlip south (S.point (s,y)) 0) :
    Witness (hTrace S a b y) :=
  chartWitness S south (hPath a b y) (b-a,0) (hPath_derivative a b y)
    (fun t ht => hm _ (affine_mem a b t ht))
    (fun t ht => hc _ (affine_mem a b t ht))

/-- A vertical physical edge receives the same construction. -/
def vWitness (S : Surface) (south : Bool) (x c d : ℝ)
    (hm : ∀ t ∈ uIcc c d, (x,t) ∈ S.domain)
    (hc : ∀ t ∈ uIcc c d, 0 < 1+chartFlip south (S.point (x,t)) 0) :
    Witness (vTrace S x c d) :=
  chartWitness S south (vPath x c d) (0,d-c) (vPath_derivative x c d)
    (fun t ht => hm _ (affine_mem c d t ht))
    (fun t ht => hc _ (affine_mem c d t ht))

theorem hWitness_integral (S : Surface) (south : Bool) (a b y : ℝ)
    (hm : ∀ s ∈ uIcc a b, (s,y) ∈ S.domain)
    (hc : ∀ s ∈ uIcc a b, 0 < 1+chartFlip south (S.point (s,y)) 0) :
    (∫ t in (0:ℝ)..1, (hWitness S south a b y hm hc).segment.coefficient t) =
      ∫ s in a..b, pulled (fun z => chartCoordinates south (S.point z)) (1,0) (s,y) := by
  calc
    _ = ∫ t in (0:ℝ)..1, pulled (fun z => chartCoordinates south (S.point z))
        (b-a,0) (hPath a b y t) := by
      apply intervalIntegral.integral_congr
      intro t _
      exact (pulled_eq_connection (fun z => chartCoordinates south (S.point z))
        (b-a,0) (hPath a b y t)).symm
    _ = _ := horizontal_integral _ a b y

theorem vWitness_integral (S : Surface) (south : Bool) (x c d : ℝ)
    (hm : ∀ t ∈ uIcc c d, (x,t) ∈ S.domain)
    (hc : ∀ t ∈ uIcc c d, 0 < 1+chartFlip south (S.point (x,t)) 0) :
    (∫ t in (0:ℝ)..1, (vWitness S south x c d hm hc).segment.coefficient t) =
      ∫ t in c..d, pulled (fun z => chartCoordinates south (S.point z)) (0,1) (x,t) := by
  calc
    _ = ∫ t in (0:ℝ)..1, pulled (fun z => chartCoordinates south (S.point z))
        (0,d-c) (vPath x c d t) := by
      apply intervalIntegral.integral_congr
      intro t _
      exact (pulled_eq_connection (fun z => chartCoordinates south (S.point z))
        (0,d-c) (vPath x c d t)).symm
    _ = _ := vertical_integral _ x c d

/-- Equal physical parameter points in the retained chart have equal endpoint gauges. -/
theorem chartWitness_vertex_eq (S : Surface) (south : Bool)
    (p q : ℝ → Plane) (v w : Plane)
    (hp : ∀ t, HasDerivAt p v t) (hq : ∀ t, HasDerivAt q w t)
    (hpm : MapsTo p (Icc (0:ℝ) 1) S.domain) (hqm : MapsTo q (Icc (0:ℝ) 1) S.domain)
    (hpc : ∀ t ∈ Icc (0:ℝ) 1, 0 < 1+chartFlip south (S.point (p t)) 0)
    (hqc : ∀ t ∈ Icc (0:ℝ) 1, 0 < 1+chartFlip south (S.point (q t)) 0)
    (t s : Time) (heq : p t=q s) :
    (chartWitness S south p v hp hpm hpc).vertex t =
      (chartWitness S south q w hq hqm hqc).vertex s := by
  apply embed_injective
  rw [Witness.embed_vertex,Witness.embed_vertex]
  simp only [Witness.frame,chartWitness,chartSegment]
  rw [heq]

theorem gauge_rectangle {G : Type*} [CommGroup G]
    (a b c d B R T L : G) :
    (b*B*a⁻¹)*(d*R*b⁻¹)/(d*T*c⁻¹)/(c*L*a⁻¹) = B*R/T/L := by
  change ((Additive.ofMul b + Additive.ofMul B + -Additive.ofMul a) +
    (Additive.ofMul d + Additive.ofMul R + -Additive.ofMul b) -
    (Additive.ofMul d + Additive.ofMul T + -Additive.ofMul c) -
    (Additive.ofMul c + Additive.ofMul L + -Additive.ofMul a) : Additive G) =
    Additive.ofMul B + Additive.ofMul R - Additive.ofMul T - Additive.ofMul L
  abel

theorem exponential_rectangle (B R T L : ℝ) :
    Circle.exp (-B)*Circle.exp (-R)/Circle.exp (-T)/Circle.exp (-L) =
      Circle.exp (-(B+R-T-L)) := by
  simp only [div_eq_mul_inv,← Circle.exp_neg,← Circle.exp_add]
  congr 1
  ring

/-- Every actual smooth rectangular cell derives its character from its geometric area. -/
theorem rectangle_character (S : Surface) (a c b d : ℝ)
    (hrect : uIcc a b ×ˢ uIcc c d ⊆ S.domain) (south : Bool)
    (hchart : ∀ z ∈ uIcc a b ×ˢ uIcc c d, 0 < 1+chartFlip south (S.point z) 0) :
    character (hTrace S a b c) * character (vTrace S b c d) /
      character (hTrace S a b d) / character (vTrace S a c d) =
      areaCircle (S.area a c b d) := by
  let B := hWitness S south a b c (fun s hs => hrect ⟨hs,left_mem_uIcc⟩)
    (fun s hs => hchart (s,c) ⟨hs,left_mem_uIcc⟩)
  let R := vWitness S south b c d (fun t ht => hrect ⟨right_mem_uIcc,ht⟩)
    (fun t ht => hchart (b,t) ⟨right_mem_uIcc,ht⟩)
  let T := hWitness S south a b d (fun s hs => hrect ⟨hs,right_mem_uIcc⟩)
    (fun s hs => hchart (s,d) ⟨hs,right_mem_uIcc⟩)
  let L := vWitness S south a c d (fun t ht => hrect ⟨left_mem_uIcc,ht⟩)
    (fun t ht => hchart (a,t) ⟨left_mem_uIcc,ht⟩)
  have hBR : B.vertex endTime = R.vertex startTime := by
    apply chartWitness_vertex_eq
    simp [hPath,vPath,startTime,endTime]
  have hRT : R.vertex endTime = T.vertex endTime := by
    apply chartWitness_vertex_eq
    simp [hPath,vPath,endTime]
  have hTL : T.vertex startTime = L.vertex endTime := by
    apply chartWitness_vertex_eq
    simp [hPath,vPath,startTime,endTime]
  have hBL : B.vertex startTime = L.vertex startTime := by
    apply chartWitness_vertex_eq
    simp [hPath,vPath,startTime]
  have hstokes := raw_surface_area_stokes south S.point S.domain S.domain_open S.smooth
    S.unit a c b d hrect hchart
  rw [character_witness_formula B,character_witness_formula R,
    character_witness_formula T,character_witness_formula L,hBR,hRT,hTL,hBL]
  rw [gauge_rectangle,exponential_rectangle]
  change Circle.exp (-((∫ t in (0:ℝ)..1,B.segment.coefficient t) +
    (∫ t in (0:ℝ)..1,R.segment.coefficient t) -
    (∫ t in (0:ℝ)..1,T.segment.coefficient t) -
    (∫ t in (0:ℝ)..1,L.segment.coefficient t))) = _
  dsimp only [B,R,T,L]
  rw [hWitness_integral,vWitness_integral,hWitness_integral,vWitness_integral]
  change Circle.exp (-boundary _ _ a c b d) = areaCircle (S.area a c b d)
  rw [hstokes]
  simp only [areaCircle,Surface.area,Surface.density,neg_div]

end
end LinkedTower.SurfaceCellTransport
