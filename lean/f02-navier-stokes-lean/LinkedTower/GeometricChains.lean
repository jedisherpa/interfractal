import LinkedTower.GlobalAreaHolonomy
import LinkedTower.EdgeParametrization
import LinkedTower.GaugeEdges
import LinkedTower.GreatSphere

/-!
# Geometric and differential admission of linked spanning-chain certificates

The inputs contain actual sphere paths, signed/reversed edge parametrizations,
closed chronological outer paths, and differentiable gauge changes. Integrated
overlap equations are derived using FTC, never supplied as area/phase premises.
The existence of such finite data for an arbitrary abstract loop is a separate
triangulation/covering obligation; this file proves the law for supplied data.
-/
namespace LinkedTower.GeometricChains
open LinkedTower.Hopf LinkedTower.CircleTransport LinkedTower.GlobalAreaHolonomy
open LinkedTower.AreaStokes
open scoped BigOperators Interval
noncomputable section

def sphereChart (south : Bool) (z : Plane) : Fin 3 → ℝ :=
  if south then ![-sphere0 z, sphere1 z, -sphere2 z]
  else ![sphere0 z, sphere1 z, sphere2 z]

theorem sphereChart_unit (south : Bool) (z : Plane) :
    ∑ j, (sphereChart south z j)^2 = 1 := by
  cases south <;> simpa [sphereChart, Fin.sum_univ_succ, add_assoc] using
    stereographic_on_unit_sphere z

def localFrame (n : Q) (south : Bool) (z : Plane) : Q × Q :=
  let q := z.1 • (1:Q) + z.2 • n
  let r := 1 / Real.sqrt (1+z.1^2+z.2^2)
  if south then (r • q, r • (1:Q)) else (r • (1:Q), r • q)

def frameRight (p : Q × Q) (g : Q) : Q × Q := (p.1*g,p.2*g)

theorem localFrame_unit (n : Q) (hpure : n.re = 0)
    (hunit : Quaternion.normSq n = 1) (south : Bool) (z : Plane) :
    Quaternion.normSq (localFrame n south z).1 +
      Quaternion.normSq (localFrame n south z).2 = 1 := by
  have ho : LinkedTower.Curvature.inner (1:Q) n = 0 := by
    simpa [LinkedTower.Curvature.inner] using hpure
  have hq := GreatSphere.plane_norm (1:Q) n z.1 z.2 (by simp) hunit ho
  have hd : 0 < 1+z.1^2+z.2^2 := by positivity
  have hs := Real.sq_sqrt (le_of_lt hd)
  have hz : Real.sqrt (1+z.1^2+z.2^2) ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hd)
  cases south <;>
    simp only [localFrame, Bool.false_eq_true, ite_false, ite_true,
      Quaternion.normSq_smul, map_one]
  all_goals rw [show Quaternion.normSq (z.1 • (1:Q) + z.2 • n) = z.1^2+z.2^2 from hq]
  all_goals field_simp; nlinarith

structure GeometricEdge where
  chart : Bool
  coordinates : ℝ → Plane
  velocity : ℝ → Plane
  derivative : ∀ t, HasDerivAt coordinates (velocity t) t
  velocityContinuous : Continuous velocity
  frameAngle : ℝ → ℝ
  angularVelocity : ℝ → ℝ
  angleDerivative : ∀ t, HasDerivAt frameAngle (angularVelocity t) t
  angularContinuous : Continuous angularVelocity

def GeometricEdge.coefficient (e : GeometricEdge) (t : ℝ) : ℝ :=
  EdgeParametrization.connection (e.coordinates t) (e.velocity t) + e.angularVelocity t

theorem coefficient_continuous (e : GeometricEdge) : Continuous e.coefficient := by
  have hc : Continuous e.coordinates := continuous_iff_continuousAt.mpr
    (fun t => (e.derivative t).continuousAt)
  have hd : ∀ t, 1 + (e.coordinates t).1^2 + (e.coordinates t).2^2 ≠ 0 := by
    intro t
    exact ne_of_gt (by positivity)
  exact (((hc.fst.mul e.velocityContinuous.snd).sub
    (hc.snd.mul e.velocityContinuous.fst)).div
    ((continuous_const.add (hc.fst.pow 2)).add (hc.snd.pow 2)) hd).add e.angularContinuous

def GeometricEdge.connectionEdge (e : GeometricEdge) : ConnectionEdge where
  coefficient := e.coefficient
  continuous_coefficient := coefficient_continuous e
  start := 0
  finish := 1

def GeometricEdge.point (e : GeometricEdge) (t : ℝ) : Fin 3 → ℝ :=
  sphereChart e.chart (e.coordinates t)

def GeometricEdge.frame (e : GeometricEdge) (n : Q) (t : ℝ) : Q × Q :=
  frameRight (localFrame n e.chart (e.coordinates t)) (phase n (e.frameAngle t))

def directionSign (reverse : Bool) : ℤ := if reverse then -1 else 1
def parameter (reverse : Bool) (t : ℝ) : ℝ := if reverse then 1-t else t
def orientedCoefficient (e : GeometricEdge) (reverse : Bool) (t : ℝ) : ℝ :=
  if reverse then -e.coefficient (1-t) else e.coefficient t

theorem orientedCoefficient_continuous (e : GeometricEdge) (reverse : Bool) :
    Continuous (orientedCoefficient e reverse) := by
  cases reverse
  · exact coefficient_continuous e
  · exact ((coefficient_continuous e).comp (continuous_const.sub continuous_id)).neg

theorem orientedCoefficient_integral (e : GeometricEdge) (reverse : Bool) :
    (∫ t in (0:ℝ)..1, orientedCoefficient e reverse t) =
      (directionSign reverse : ℝ) * e.connectionEdge.log := by
  cases reverse
  · simp [orientedCoefficient, directionSign, GeometricEdge.connectionEdge, ConnectionEdge.log]
  · simp [orientedCoefficient, directionSign, GeometricEdge.connectionEdge, ConnectionEdge.log]

def orientedStart {E : Type*} (edges : E → GeometricEdge) (p : E × Bool) : Fin 3 → ℝ :=
  (edges p.1).point (parameter p.2 0)
def orientedFinish {E : Type*} (edges : E → GeometricEdge) (p : E × Bool) : Fin 3 → ℝ :=
  (edges p.1).point (parameter p.2 1)

def consecutive {E : Type*} (edges : E → GeometricEdge) : List (E × Bool) → Prop
  | [] => True
  | [_] => True
  | p::q::rest => orientedFinish edges p = orientedStart edges q ∧ consecutive edges (q::rest)

def closedPath {E : Type*} (edges : E → GeometricEdge) (outer : List (E × Bool)) : Prop :=
  consecutive edges outer ∧
    outer.head?.map (orientedStart edges) = outer.getLast?.map (orientedFinish edges)

def orientedList {E : Type*} (outer : List (E × Bool)) : List (E × ℤ) :=
  outer.map (fun p => (p.1,directionSign p.2))

def frameStart {E : Type*} (n : Q) (edges : E → GeometricEdge) (p : E × Bool) : Q × Q :=
  (edges p.1).frame n (parameter p.2 0)
def frameFinish {E : Type*} (n : Q) (edges : E → GeometricEdge) (p : E × Bool) : Q × Q :=
  (edges p.1).frame n (parameter p.2 1)

def consecutiveFrames {E : Type*} (n : Q) (edges : E → GeometricEdge) : List (E × Bool) → Prop
  | [] => True
  | [_] => True
  | p::q::rest => frameFinish n edges p = frameStart n edges q ∧ consecutiveFrames n edges (q::rest)

def closedFrames {E : Type*} (n : Q) (edges : E → GeometricEdge) (outer : List (E × Bool)) : Prop :=
  consecutiveFrames n edges outer ∧
    outer.head?.map (frameStart n edges) = outer.getLast?.map (frameFinish n edges)

/-- Ordered segment transports, each obtained from its actual ODE coefficient. -/
def geometricTransport {E : Type*} (n : Q) (hn : n*n = -1)
    (edges : E → GeometricEdge) (outer : List (E × Bool)) : Q :=
  ↑(LinkedTower.Links.orderedProduct (outer.map (fun p => phaseUnit n hn
    (-(∫ t in (0:ℝ)..1, orientedCoefficient (edges p.1) p.2 t)))))

section Chain
variable {F E : Type*} [Fintype F] [Fintype E] [DecidableEq E]

/-- Actual path matching, frame matching and differential gauge data. Only finite
corner frame angles are retained; no continuous global section is selected. -/
structure GeometricCertificate (n : Q) (cells : F → ChartCell)
    (edges : E → GeometricEdge) (outer : List (E × Bool)) where
  edge : F → Fin 4 → E
  reverse : F → Fin 4 → Bool
  chart : F → Bool
  vertexAngle : F → Fin 4 → ℝ
  gaugeAngle : F → Fin 4 → ℝ → ℝ
  gaugeDerivative : F → Fin 4 → ℝ → ℝ
  startBranch : F → Fin 4 → ℤ
  endBranch : F → Fin 4 → ℤ
  gauge_hasDerivAt : ∀ f k t, HasDerivAt (gaugeAngle f k) (gaugeDerivative f k t) t
  gauge_continuous : ∀ f k, Continuous (gaugeDerivative f k)
  differential_overlap : ∀ f k t,
    EdgeParametrization.localCoefficient (cells f).parametrization
      (cells f).a (cells f).c (cells f).b (cells f).d k t =
    orientedCoefficient (edges (edge f k)) (reverse f k) t + gaugeDerivative f k t
  start_angle : ∀ f k, gaugeAngle f k 0 = vertexAngle f k + 2*Real.pi*startBranch f k
  end_angle : ∀ f k, gaugeAngle f k 1 =
    vertexAngle f (nextCorner k) + 2*Real.pi*endBranch f k
  path_matching : ∀ f k t, t ∈ Set.Icc (0:ℝ) 1 →
    sphereChart (chart f) (EdgeParametrization.curve (cells f).parametrization
      (cells f).a (cells f).c (cells f).b (cells f).d k t) =
    (edges (edge f k)).point (parameter (reverse f k) t)
  frame_matching : ∀ f k t, t ∈ Set.Icc (0:ℝ) 1 →
    localFrame n (chart f) (EdgeParametrization.curve (cells f).parametrization
      (cells f).a (cells f).c (cells f).b (cells f).d k t) =
    frameRight ((edges (edge f k)).frame n (parameter (reverse f k) t))
      (phase n (gaugeAngle f k t))
  outer_closed : closedPath edges outer
  outer_frames_closed : closedFrames n edges outer
  incidence : ∀ e, boundaryCoefficient (orientedList outer) e =
    ∑ f, ∑ k, if edge f k = e then (directionSign (reverse f k) : ℝ) else 0

/-- The integrated overlap certificate is derived from the actual gauge derivatives. -/
def GeometricCertificate.toLinked {n : Q} {cells : F → ChartCell}
    {edges : E → GeometricEdge} {outer : List (E × Bool)}
    (C : GeometricCertificate n cells edges outer) :
    LinkedChainCertificate cells (fun e => (edges e).connectionEdge) (orientedList outer) where
  edge := C.edge
  orientation := fun f k => directionSign (C.reverse f k)
  vertexAngle := C.vertexAngle
  winding := fun f k => C.endBranch f k - C.startBranch f k
  incidence := C.incidence
  overlap := by
    intro f k
    have hi : IntervalIntegrable
        (orientedCoefficient (edges (C.edge f k)) (C.reverse f k)) MeasureTheory.volume (0:ℝ) 1 :=
      (orientedCoefficient_continuous (edges (C.edge f k)) (C.reverse f k)).intervalIntegrable 0 1
    have hg := GaugeEdges.gauged_integral
      (orientedCoefficient (edges (C.edge f k)) (C.reverse f k))
      (C.gaugeAngle f k) (C.gaugeDerivative f k) 0 1 hi
      (fun t _ => C.gauge_hasDerivAt f k t) ((C.gauge_continuous f k).intervalIntegrable 0 1)
    dsimp [GaugeEdges.gaugedCoefficient] at hg
    have hl := EdgeParametrization.localCoefficient_integral (cells f).parametrization
      (cells f).a (cells f).c (cells f).b (cells f).d k
    change (∫ t in (0:ℝ)..1, _) = (cells f).edgeLog k at hl
    rw [← hl]
    simp_rw [C.differential_overlap]
    rw [hg, orientedCoefficient_integral, C.start_angle, C.end_angle]
    push_cast
    ring

omit [Fintype E] [DecidableEq E] in
theorem geometricTransport_eq (n : Q) (hn : n*n = -1)
    (edges : E → GeometricEdge) (outer : List (E × Bool)) :
    geometricTransport n hn edges outer = linkedTransport n hn
      (outerLogs (fun e => (edges e).connectionEdge) (orientedList outer)) := by
  simp only [geometricTransport, linkedTransport, outerLogs, orientedList, List.map_map,
    orientedCoefficient_integral]
  rfl

/-- Global signed area law for supplied, geometrically matched closed chart chains. -/
theorem geometric_area_holonomy (n : Q) (hpure : n.re = 0)
    (hunit : Quaternion.normSq n = 1) (cells : F → ChartCell)
    (edges : E → GeometricEdge) (outer : List (E × Bool))
    (C : GeometricCertificate n cells edges outer) :
    geometricTransport n (unit_axis_square n hpure hunit) edges outer =
      NormedSpace.exp ((-totalArea cells / 2) • n) := by
  rw [geometricTransport_eq, global_area_holonomy n (unit_axis_square n hpure hunit) cells
      (fun e => (edges e).connectionEdge) (orientedList outer) C.toLinked,
    areaPhase_eq_exp n hpure hunit]

end Chain
end
end LinkedTower.GeometricChains
