import LinkedTower.PolarArea
import LinkedTower.GaugeEdges

/-!
# Concrete two-patch signed linked-chain certificate

Both cells use the genuine polar parametrization already evaluated in PolarArea.
They represent the north patch and its proper-rotation south patch; their physical
equators agree with opposite parametrization by hemisphere_boundaries_match.
This is a lower-level LinkedChainCertificate, not a GeometricCertificate or a
surjectivity certificate for the sphere. Its pole edge is collapsed and has
orientation zero. The two radial seams cancel separately in each patch. The
south equator retains winding one, with its actual scalar gauge correction
derived by FTC for chi(t)=2*pi*t rather than assuming a total-area identity.
-/
namespace LinkedTower.PolarChain
open LinkedTower.Hopf LinkedTower.AreaStokes LinkedTower.CircleTransport
open LinkedTower.GlobalAreaHolonomy LinkedTower.PolarArea LinkedTower.GaugeEdges
open scoped BigOperators
noncomputable section

def hemisphereCell : ChartCell where
  parametrization := polar
  a := 0
  c := 0
  b := 1
  d := 2 * Real.pi

def cells : Fin 2 → ChartCell := fun _ => hemisphereCell

/-- Reference circle in its actual angle coordinate, with connection 1/2. -/
def circleEdge : ConnectionEdge where
  coefficient := fun _ => 1 / 2
  continuous_coefficient := continuous_const
  start := 0
  finish := 2 * Real.pi

/-- A radial seam has identically zero pulled-back connection. -/
def radialEdge : ConnectionEdge where
  coefficient := fun _ => 0
  continuous_coefficient := continuous_const
  start := 0
  finish := 1

/-- Labels 0,1,2 retain the common equator, north radial seam, south radial seam. -/
def edges : Fin 3 → ConnectionEdge := ![circleEdge, radialEdge, radialEdge]

def edgeIndex : Fin 2 → Fin 4 → Fin 3 := ![![1,0,1,1], ![2,0,2,2]]
def edgeOrientation : Fin 2 → Fin 4 → ℤ := ![![1,1,-1,0], ![1,-1,-1,0]]
def cornerAngle : Fin 2 → Fin 4 → ℝ := fun _ _ => 0
def edgeWinding : Fin 2 → Fin 4 → ℤ := ![![0,0,0,0], ![0,1,0,0]]

theorem hemisphere_edgeLog (k : Fin 4) :
    hemisphereCell.edgeLog k = ![0,Real.pi,0,0] k := by
  fin_cases k <;>
    simp [hemisphereCell, ChartCell.edgeLog, polar_pulledP, polar_pulledQ]
  ring

theorem circle_log : circleEdge.log = Real.pi := by
  simp [ConnectionEdge.log, circleEdge]
  ring

theorem radial_log : radialEdge.log = 0 := by
  simp [ConnectionEdge.log, radialEdge]

def equatorAngle (t : ℝ) : ℝ := 2 * Real.pi * t

theorem equatorAngle_hasDerivAt (t : ℝ) :
    HasDerivAt equatorAngle (2 * Real.pi) t := by
  convert (hasDerivAt_id t).const_mul (2 * Real.pi) using 1
  · rfl
  · simp

/-- Actual FTC correction on the normalized equator interval, with winding one. -/
theorem equator_gauge_integral :
    (∫ t in (0 : ℝ)..1, gaugedCoefficient (fun _ => -Real.pi)
      (fun _ => 2 * Real.pi) t) = -Real.pi + 2 * Real.pi := by
  have h := gauged_integral (fun _ => -Real.pi) equatorAngle
    (fun _ => 2 * Real.pi) 0 1
    (intervalIntegrable_const) (fun t _ => equatorAngle_hasDerivAt t)
    (intervalIntegrable_const)
  simpa [equatorAngle] using h

/-- The southern +pi circulation is the reversed reference -pi plus the
actual 2*pi gauge increment. The integer increment remains in edgeWinding. -/
theorem south_right_overlap_from_gauge :
    hemisphereCell.edgeLog 1 = -(circleEdge.log) + 2 * Real.pi := by
  have h := equator_gauge_integral
  have hi : (∫ t in (0 : ℝ)..1,
      gaugedCoefficient (fun _ => -Real.pi) (fun _ => 2 * Real.pi) t) =
      hemisphereCell.edgeLog 1 := by
    rw [hemisphere_edgeLog]
    simp [gaugedCoefficient]
    ring
  rw [hi] at h
  simpa only [circle_log] using h

/-- The normalized-coordinate overlap also obeys the actual ODE transport law. -/
theorem equator_gauge_transport (n : Q) (hn : n * n = -1) :
    integralTransport n (fun _ => Real.pi) 0 1 =
      phase n (-(2 * Real.pi)) * integralTransport n (fun _ => -Real.pi) 0 1 *
      phase n 0 := by
  have h := integralTransport_gauge n hn (fun _ => -Real.pi) equatorAngle
    (fun _ => 2 * Real.pi) 0 1
    (intervalIntegrable_const) (fun t _ => equatorAngle_hasDerivAt t)
    (intervalIntegrable_const)
  have hc : gaugedCoefficient (fun _ => -Real.pi) (fun _ => 2 * Real.pi) =
      (fun _ => Real.pi) := by funext t; simp [gaugedCoefficient]; ring
  rw [hc] at h
  simpa [equatorAngle] using h

theorem local_overlap (f : Fin 2) (k : Fin 4) :
    (cells f).edgeLog k =
      (edgeOrientation f k : ℝ) * (edges (edgeIndex f k)).log +
      (cornerAngle f (nextCorner k) - cornerAngle f k) +
      (2 * Real.pi) * edgeWinding f k := by
  fin_cases f
  · fin_cases k <;>
      simp [cells, edgeOrientation, edgeIndex, cornerAngle, edgeWinding, edges,
        hemisphere_edgeLog, circle_log, radial_log]
  · fin_cases k
    · simp [cells, edgeOrientation, edgeIndex, cornerAngle, edgeWinding, edges,
        hemisphere_edgeLog, radial_log]
    · simpa [cells, edgeOrientation, edgeIndex, cornerAngle, edgeWinding, edges] using
        south_right_overlap_from_gauge
    · simp [cells, edgeOrientation, edgeIndex, cornerAngle, edgeWinding, edges,
        hemisphere_edgeLog, radial_log]
    · simp [cells, edgeOrientation, edgeIndex, cornerAngle, edgeWinding, edges,
        hemisphere_edgeLog, radial_log]

theorem empty_boundary_incidence (e : Fin 3) :
    boundaryCoefficient ([] : List (Fin 3 × ℤ)) e =
      ∑ f, ∑ k, if edgeIndex f k = e then (edgeOrientation f k : ℝ) else 0 := by
  fin_cases e <;>
    norm_num [boundaryCoefficient, edgeIndex, edgeOrientation, Fin.sum_univ_succ]

/-- Fully instantiated finite local-overlap/incidence certificate. -/
def certificate : LinkedChainCertificate cells edges [] where
  edge := edgeIndex
  orientation := edgeOrientation
  vertexAngle := cornerAngle
  winding := edgeWinding
  overlap := local_overlap
  incidence := empty_boundary_incidence

theorem retained_south_winding : certificate.winding 1 1 = 1 := by rfl

theorem retained_total_winding : totalWinding certificate = 1 := by
  norm_num [totalWinding, certificate, edgeWinding, Fin.sum_univ_succ]

/-- Global Stokes derives the actual two-cell integrated area from the
retained overlap winding, with no outer boundary. -/
theorem certified_total_area : totalArea cells = 4 * Real.pi := by
  have h := global_stokes cells edges [] certificate
  rw [retained_total_winding] at h
  simp [outerLogs] at h
  linarith

/-- Cross-check against the independently evaluated polar area integrals. -/
theorem certified_area_matches_integrals :
    totalArea cells = polar.signedArea 0 0 1 (2 * Real.pi) +
      polar.signedArea 0 0 1 (2 * Real.pi) := by
  simp [totalArea, cells, ChartCell.area, hemisphereCell]
  ring

theorem certified_area_holonomy (n : Q) (hn : n * n = -1) :
    linkedTransport n hn (outerLogs edges ([] : List (Fin 3 × ℤ))) =
      areaPhase n (4 * Real.pi) := by
  have h := global_area_holonomy n hn cells edges [] certificate
  rw [certified_total_area] at h
  exact h

theorem certified_full_sphere_sign (n : Q) (hn : n * n = -1) :
    linkedTransport n hn (outerLogs edges ([] : List (Fin 3 × ℤ))) = 1 := by
  rw [certified_area_holonomy n hn, full_sphere_signed]

end
end LinkedTower.PolarChain
