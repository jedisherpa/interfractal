import LinkedTower.FrameConnection

/-!
# Constructive C¹ chart-loop admission using actual radial cones

Only first derivatives and continuous velocity on [0,1] are inputs. No global
coordinate extension, spanning certificate, or area/phase equality is required.
The signed sphere area is defined geometrically from the cone's actual tangents,
then evaluated by a radial fundamental-theorem-of-calculus calculation.
-/
namespace LinkedTower.IntervalConeAdmission
open LinkedTower.Hopf LinkedTower.CircleTransport LinkedTower.GlobalAreaHolonomy
open LinkedTower.GeometricChains LinkedTower.AreaStokes
open scoped Interval BigOperators
noncomputable section

def parameterInterval : Set ℝ := Set.Icc 0 1

structure Segment where
  coordinates : ℝ → Plane
  velocity : ℝ → Plane
  derivative : ∀ t ∈ parameterInterval,
    HasDerivWithinAt coordinates (velocity t) parameterInterval t
  velocityContinuous : ContinuousOn velocity parameterInterval

theorem Segment.coordinatesContinuous (γ : Segment) :
    ContinuousOn γ.coordinates parameterInterval :=
  fun t ht => (γ.derivative t ht).continuousWithinAt

def Segment.cone (γ : Segment) (r t : ℝ) : Plane := r • γ.coordinates t
def Segment.radialTangent (γ : Segment) (t : ℝ) : Plane := γ.coordinates t
def Segment.timeTangent (γ : Segment) (r t : ℝ) : Plane := r • γ.velocity t

theorem Segment.cone_radial_derivative (γ : Segment) (r t : ℝ) :
    HasDerivAt (fun s => γ.cone s t) (γ.radialTangent t) r := by
  simpa [Segment.cone, Segment.radialTangent] using
    (hasDerivAt_id r).smul_const (γ.coordinates t)

theorem Segment.cone_time_derivative (γ : Segment) (r t : ℝ) (ht : t ∈ parameterInterval) :
    HasDerivWithinAt (γ.cone r) (γ.timeTangent r t) parameterInterval t :=
  (γ.derivative t ht).const_smul r

def determinant (u v : Plane) : ℝ := u.1*v.2-u.2*v.1

/-- Actual unit-sphere metric density times the signed determinant of the cone tangents. -/
def Segment.signedDensity (γ : Segment) (r t : ℝ) : ℝ :=
  areaDensity (γ.cone r t) * determinant (γ.radialTangent t) (γ.timeTangent r t)

/-- Orientation is (radial,time); integration is time-outer, radial-inner. -/
def Segment.area (γ : Segment) : ℝ := ∫ t in (0:ℝ)..1, ∫ r in (0:ℝ)..1, γ.signedDensity r t

def Segment.coefficient (γ : Segment) (t : ℝ) : ℝ :=
  EdgeParametrization.connection (γ.coordinates t) (γ.velocity t)

def radialDensity (z v : Plane) (r : ℝ) : ℝ :=
  4*r*determinant z v / (1+r^2*(z.1^2+z.2^2))^2
def radialPrimitive (z v : Plane) (r : ℝ) : ℝ :=
  2*r^2*determinant z v / (1+r^2*(z.1^2+z.2^2))

theorem radial_denominator_positive (z : Plane) (r : ℝ) :
    0 < 1+r^2*(z.1^2+z.2^2) := by positivity

theorem Segment.signedDensity_eq (γ : Segment) (r t : ℝ) :
    γ.signedDensity r t = radialDensity (γ.coordinates t) (γ.velocity t) r := by
  unfold Segment.signedDensity areaDensity denominator Segment.cone Segment.radialTangent
    Segment.timeTangent radialDensity determinant
  simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
  ring

theorem radialPrimitive_hasDerivAt (z v : Plane) (r : ℝ) :
    HasDerivAt (radialPrimitive z v) (radialDensity z v r) r := by
  have hr := (hasDerivAt_id r).pow 2
  have hnum := (hr.const_mul 2).mul_const (determinant z v)
  have hden := (hr.mul_const (z.1^2+z.2^2)).const_add 1
  have hd := ne_of_gt (radial_denominator_positive z r)
  convert! hnum.div hden hd using 1
  simp only [radialDensity, Pi.pow_apply, id_eq, Nat.reduceSub, pow_one, mul_one,
    Nat.cast_ofNat]
  field_simp
  ring

theorem radialDensity_continuous (z v : Plane) : Continuous (radialDensity z v) := by
  unfold radialDensity
  exact ((continuous_const.mul continuous_id).mul continuous_const).div
    ((continuous_const.add ((continuous_id.pow 2).mul continuous_const)).pow 2)
    (fun r => pow_ne_zero 2 (ne_of_gt (radial_denominator_positive z r)))

/-- Radial FTC, with the density already identified by actual cone geometry. -/
theorem radial_integral (z v : Plane) :
    (∫ r in (0:ℝ)..1, radialDensity z v r) =
      2 * EdgeParametrization.connection z v := by
  have h := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (fun r _ => radialPrimitive_hasDerivAt z v r)
    ((radialDensity_continuous z v).intervalIntegrable 0 1)
  rw [h]
  simp [radialPrimitive, EdgeParametrization.connection, determinant]
  ring

theorem Segment.radial_integral (γ : Segment) (t : ℝ) :
    (∫ r in (0:ℝ)..1, γ.signedDensity r t) = 2 * γ.coefficient t := by
  simp_rw [γ.signedDensity_eq]
  exact IntervalConeAdmission.radial_integral (γ.coordinates t) (γ.velocity t)

theorem Segment.integral_eq_half_area (γ : Segment) :
    (∫ t in (0:ℝ)..1, γ.coefficient t) = γ.area / 2 := by
  unfold Segment.area
  simp_rw [γ.radial_integral]
  rw [intervalIntegral.integral_const_mul]
  ring

theorem Segment.radial_connection_zero (γ : Segment) (r t : ℝ) :
    EdgeParametrization.connection (γ.cone r t) (γ.radialTangent t) = 0 := by
  unfold EdgeParametrization.connection Segment.cone Segment.radialTangent
  simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
  have h : r*(γ.coordinates t).1*(γ.coordinates t).2 -
      r*(γ.coordinates t).2*(γ.coordinates t).1 = 0 := by ring
  rw [h, zero_div]

theorem Segment.cone_outer (γ : Segment) (t : ℝ) : γ.cone 1 t = γ.coordinates t := by
  simp [Segment.cone]

theorem Segment.cone_center (γ : Segment) (t : ℝ) : γ.cone 0 t = 0 := by
  simp [Segment.cone]

theorem Segment.coefficientContinuous (γ : Segment) : ContinuousOn γ.coefficient parameterInterval := by
  have hc := γ.coordinatesContinuous
  have hv := γ.velocityContinuous
  exact ((hc.fst.mul hv.snd).sub (hc.snd.mul hv.fst)).div
    ((continuousOn_const.add (hc.fst.pow 2)).add (hc.snd.pow 2))
    (fun t _ => ne_of_gt (by positivity))

def clamp (t : ℝ) : ℝ := max 0 (min 1 t)

theorem clamp_mem (t : ℝ) : clamp t ∈ parameterInterval := by
  constructor
  · exact le_max_left _ _
  · exact max_le (by norm_num) (min_le_left _ _)

theorem clamp_eq (t : ℝ) (ht : t ∈ parameterInterval) : clamp t = t := by
  rw [clamp, min_eq_right ht.2, max_eq_right ht.1]

theorem clamp_continuous : Continuous clamp :=
  continuous_const.max (continuous_const.min continuous_id)

/-- Auxiliary scalar continuation only; it is identical on the physical interval. -/
def Segment.extendedCoefficient (γ : Segment) (t : ℝ) : ℝ := γ.coefficient (clamp t)

theorem Segment.extendedCoefficientContinuous (γ : Segment) : Continuous γ.extendedCoefficient :=
  γ.coefficientContinuous.comp_continuous clamp_continuous clamp_mem

theorem Segment.extendedCoefficient_eq (γ : Segment) (t : ℝ) (ht : t ∈ parameterInterval) :
    γ.extendedCoefficient t = γ.coefficient t := by rw [Segment.extendedCoefficient, clamp_eq t ht]

theorem Segment.extended_integral (γ : Segment) :
    (∫ t in (0:ℝ)..1, γ.extendedCoefficient t) = (∫ t in (0:ℝ)..1, γ.coefficient t) := by
  apply intervalIntegral.integral_congr
  intro t ht
  exact γ.extendedCoefficient_eq t (by simpa [parameterInterval] using ht)

def Segment.transport (γ : Segment) (n : Q) (t : ℝ) : Q :=
  integralTransport n γ.extendedCoefficient 0 t

/-- On the actual interval this solves the original connection ODE, with no continuation term. -/
theorem Segment.transport_hasDerivAt (γ : Segment) (n : Q) (hn : n*n = -1)
    (t : ℝ) (ht : t ∈ parameterInterval) :
    HasDerivAt (γ.transport n) (-(γ.coefficient t • n)*γ.transport n t) t := by
  have h := integralTransport_hasDerivAt n hn γ.extendedCoefficient
    γ.extendedCoefficientContinuous 0 t
  unfold Segment.transport
  rw [γ.extendedCoefficient_eq t ht] at h
  exact h

theorem Segment.transport_endpoint (γ : Segment) (n : Q) :
    γ.transport n 1 = phase n (-(∫ t in (0:ℝ)..1, γ.coefficient t)) := by
  unfold Segment.transport integralTransport
  rw [γ.extended_integral]

/-- The actual local canonical frame has exactly this coefficient on the curve interior. -/
theorem Segment.frame_connection (γ : Segment) (n : Q) (hpure : n.re = 0)
    (hunit : Quaternion.normSq n = 1) (t : ℝ) (ht : t ∈ Set.Ioo (0:ℝ) 1) :
    PhaseFrameConnection.pairing (localFrame n false (γ.coordinates t))
      (deriv (fun s => localFrame n false (γ.coordinates s)) t) = γ.coefficient t • n := by
  have hd := (γ.derivative t ⟨ht.1.le,ht.2.le⟩).hasDerivAt (Icc_mem_nhds ht.1 ht.2)
  exact FrameConnection.localFrame_connection n hpure hunit false γ.coordinates (γ.velocity t) t hd

/-- Adjacent cones have the same radial edge, with reversal of boundary direction. -/
theorem Segment.shared_radial_edge (γ δ : Segment)
    (h : γ.coordinates 1 = δ.coordinates 0) (r : ℝ) :
    γ.cone (1-r) 1 = δ.cone (1-r) 0 := by
  unfold Segment.cone
  rw [h]

def consecutiveWith {α : Type*} (f : Plane → α) : List Segment → Prop
  | [] => True
  | [_] => True
  | γ::δ::rest => f (γ.coordinates 1) = f (δ.coordinates 0) ∧ consecutiveWith f (δ::rest)

def closedWith {α : Type*} (f : Plane → α) (segments : List Segment) : Prop :=
  consecutiveWith f segments ∧
    segments.head?.map (fun γ => f (γ.coordinates 0)) =
      segments.getLast?.map (fun γ => f (γ.coordinates 1))

theorem consecutiveWith_map {α : Type*} (f : Plane → α) (segments : List Segment) :
    consecutiveWith id segments → consecutiveWith f segments := by
  induction segments with
  | nil => simp [consecutiveWith]
  | cons γ rest ih =>
    cases rest with
    | nil => simp [consecutiveWith]
    | cons δ rest =>
      intro h
      exact ⟨congrArg f h.1, ih h.2⟩

theorem closedWith_map {α : Type*} (f : Plane → α) (segments : List Segment)
    (h : closedWith id segments) : closedWith f segments := by
  refine ⟨consecutiveWith_map f segments h.1, ?_⟩
  have he := congrArg (Option.map f) h.2
  simpa only [Option.map_map, Function.comp_def, id_eq] using he

/-- Only the actual observed boundary pieces and ordinary endpoint matching are inputs. -/
structure Loop where
  segments : List Segment
  nonempty : segments ≠ []
  closed : closedWith id segments

/-- Direct admission of any single interval-C¹ closed curve. -/
def Loop.ofSingle (γ : Segment) (hclosed : γ.coordinates 0 = γ.coordinates 1) : Loop where
  segments := [γ]
  nonempty := by simp
  closed := by simp [closedWith, consecutiveWith, hclosed]

theorem Loop.sphere_closed (γ : Loop) : closedWith (sphereChart false) γ.segments :=
  closedWith_map _ _ γ.closed

theorem Loop.frames_closed (γ : Loop) (n : Q) : closedWith (localFrame n false) γ.segments :=
  closedWith_map _ _ γ.closed

def segmentLogs (segments : List Segment) : List ℝ :=
  segments.map (fun γ => ∫ t in (0:ℝ)..1, γ.coefficient t)

def fanArea (segments : List Segment) : ℝ := (segments.map Segment.area).sum

/-- The chronological list is retained; each unit is the true segment ODE endpoint. -/
def endpointUnit (γ : Segment) (n : Q) (hn : n*n = -1) : Qˣ :=
  phaseUnit n hn (-(∫ t in (0:ℝ)..1, γ.coefficient t))

theorem endpointUnit_is_transport (γ : Segment) (n : Q) (hn : n*n = -1) :
    (endpointUnit γ n hn : Q) = γ.transport n 1 :=
  (γ.transport_endpoint n).symm

def chronologicalTransport (segments : List Segment) (n : Q) (hn : n*n = -1) : Q :=
  ↑(LinkedTower.Links.orderedProduct (segments.map (fun γ => endpointUnit γ n hn)))

theorem chronologicalTransport_eq_linked (segments : List Segment) (n : Q) (hn : n*n = -1) :
    chronologicalTransport segments n hn = linkedTransport n hn (segmentLogs segments) := by
  simp only [chronologicalTransport, linkedTransport, segmentLogs, List.map_map, endpointUnit]
  rfl

/-- Every cone is constructed; the total area/integral relation is a theorem, never an input. -/
theorem fan_integral (segments : List Segment) : (segmentLogs segments).sum = fanArea segments / 2 := by
  induction segments with
  | nil => simp [segmentLogs, fanArea]
  | cons γ rest ih =>
    change (∫ t in (0:ℝ)..1, γ.coefficient t) + (segmentLogs rest).sum =
      (γ.area + fanArea rest) / 2
    rw [γ.integral_eq_half_area, ih]
    ring

/-- Area law for every admitted interval-C¹ chart loop, without a supplied spanning certificate. -/
theorem Loop.area_holonomy (γ : Loop) (n : Q) (hpure : n.re = 0)
    (hunit : Quaternion.normSq n = 1) :
    chronologicalTransport γ.segments n (unit_axis_square n hpure hunit) =
      NormedSpace.exp ((-fanArea γ.segments / 2) • n) := by
  rw [chronologicalTransport_eq_linked, linkedTransport_eq_phase, fan_integral]
  rw [← exp_axis n hpure hunit]
  congr 2
  ring

/-- Closed actual frames and the signed holonomy formula are both derived from raw curve data. -/
theorem Loop.constructive_admission (γ : Loop) (n : Q) (hpure : n.re = 0)
    (hunit : Quaternion.normSq n = 1) :
    closedWith (sphereChart false) γ.segments ∧
    closedWith (localFrame n false) γ.segments ∧
    chronologicalTransport γ.segments n (unit_axis_square n hpure hunit) =
      NormedSpace.exp ((-fanArea γ.segments / 2) • n) :=
  ⟨γ.sphere_closed, γ.frames_closed n, γ.area_holonomy n hpure hunit⟩

end
end LinkedTower.IntervalConeAdmission
