import LinkedTower.CircleTransport
import LinkedTower.AreaStokes
import LinkedTower.Links
import Mathlib.Tactic.FinCases

/-!
# Signed transport and geometric area, with retained boundary order

Transport is the solution constructed from the actual connection coefficient.
Area is independently the integral of the unit-sphere metric density. The local
bridge is the proved Green theorem. Global finite-chain cancellation is added
below; no global section and no assumed total area/phase equality are used.
-/
namespace LinkedTower.GlobalAreaHolonomy
open LinkedTower.Hopf LinkedTower.CircleTransport LinkedTower.AreaStokes
noncomputable section
open scoped BigOperators

/-- Four actual edge transports, in chronological left-action order. -/
def boundaryHolonomy (n : Q) (P Qc : Plane → ℝ) (a c b d : ℝ) : Q :=
  integralTransport n (fun t => Qc (a,t)) d c *
  (integralTransport n (fun s => P (s,d)) b a *
  (integralTransport n (fun t => Qc (b,t)) c d *
   integralTransport n (fun s => P (s,c)) a b))

theorem boundaryHolonomy_phase (n : Q) (hn : n*n = -1)
    (P Qc : Plane → ℝ) (a c b d : ℝ) :
    boundaryHolonomy n P Qc a c b d = phase n (-boundary P Qc a c b d) := by
  unfold boundaryHolonomy integralTransport
  rw [← phase_add n hn, ← phase_add n hn, ← phase_add n hn]
  congr 1
  rw [intervalIntegral.integral_symm c d, intervalIntegral.integral_symm a b]
  unfold boundary
  ring

/-- Actual connection transport equals the geometric signed area for each chart cell. -/
theorem rectangle_area_holonomy (n : Q) (hn : n*n = -1) (a c b d : ℝ) :
    boundaryHolonomy n AreaStokes.P AreaStokes.Q a c b d =
      areaPhase n (sphericalArea a c b d) := by
  rw [boundaryHolonomy_phase n hn, rectangle_area_stokes]
  unfold areaPhase
  congr 1
  ring

/-- The original chronological list remains present even when its value is evaluated. -/
def phaseUnit (n : Q) (hn : n*n = -1) (t : ℝ) : Qˣ :=
  ⟨phase n t, phase n (-t), phase_mul_neg n hn t, phase_neg_mul n hn t⟩

def linkedTransport (n : Q) (hn : n*n = -1) (connectionLogs : List ℝ) : Q :=
  ↑(LinkedTower.Links.orderedProduct (connectionLogs.map (fun a => phaseUnit n hn (-a))))

theorem linkedTransport_eq_phase (n : Q) (hn : n*n = -1) (logs : List ℝ) :
    linkedTransport n hn logs = phase n (-logs.sum) := by
  induction logs with
  | nil => simp [linkedTransport, LinkedTower.Links.orderedProduct, phase_zero]
  | cons a rest ih =>
    change linkedTransport n hn rest * phase n (-a) = phase n (-(a + rest.sum))
    rw [ih, ← phase_add n hn]
    congr 1
    ring

structure ChartCell where
  parametrization : AreaStokes.Parametrization
  a : ℝ
  c : ℝ
  b : ℝ
  d : ℝ

def ChartCell.edgeLog (f : ChartCell) : Fin 4 → ℝ :=
  ![∫ s in f.a..f.b, f.parametrization.pulledP (s,f.c),
    ∫ t in f.c..f.d, f.parametrization.pulledQ (f.b,t),
    -(∫ s in f.a..f.b, f.parametrization.pulledP (s,f.d)),
    -(∫ t in f.c..f.d, f.parametrization.pulledQ (f.a,t))]

def ChartCell.area (f : ChartCell) : ℝ :=
  f.parametrization.signedArea f.a f.c f.b f.d

theorem cell_stokes (f : ChartCell) : (∑ k, f.edgeLog k) = f.area / 2 := by
  have h := f.parametrization.area_stokes f.a f.c f.b f.d
  simpa [ChartCell.edgeLog, ChartCell.area, boundary, Fin.sum_univ_succ,
    sub_eq_add_neg, add_assoc] using h

/-- A reference edge retains its actual connection coefficient and integration limits. -/
structure ConnectionEdge where
  coefficient : ℝ → ℝ
  continuous_coefficient : Continuous coefficient
  start : ℝ
  finish : ℝ

def ConnectionEdge.log (e : ConnectionEdge) : ℝ :=
  ∫ t in e.start..e.finish, e.coefficient t

theorem reference_edge_transport (n : Q) (e : ConnectionEdge) :
    integralTransport n e.coefficient e.start e.finish = phase n (-e.log) := rfl

def nextCorner (k : Fin 4) : Fin 4 := ![1,2,3,0] k

theorem corner_cancellation (angles : Fin 4 → ℝ) :
    (∑ k, (angles (nextCorner k) - angles k)) = 0 := by
  simp [nextCorner, Fin.sum_univ_succ]
  ring

section FiniteChain
variable {F E : Type*} [Fintype F] [Fintype E] [DecidableEq E]

def boundaryCoefficient (outer : List (E × ℤ)) (e : E) : ℝ :=
  (outer.map (fun p => if p.1 = e then (p.2 : ℝ) else 0)).sum

def outerLogs (edges : E → ConnectionEdge) (outer : List (E × ℤ)) : List ℝ :=
  outer.map (fun p => (p.2 : ℝ) * (edges p.1).log)

theorem outer_sum_by_incidence (edges : E → ConnectionEdge) (outer : List (E × ℤ)) :
    (outerLogs edges outer).sum = ∑ e, boundaryCoefficient outer e * (edges e).log := by
  induction outer with
  | nil => simp [outerLogs, boundaryCoefficient]
  | cons p rest ih =>
    simp only [outerLogs, List.map_cons, List.sum_cons] at ih ⊢
    simp only [boundaryCoefficient, List.map_cons, List.sum_cons, add_mul,
      Finset.sum_add_distrib]
    rw [ih]
    congr 1
    simp

/-- Local overlap and signed incidence are independently supplied certificates.
No total circulation/area equality is a field. Vertex angles exist only at the
finitely many cell corners; this is not a section of the sphere bundle. -/
structure LinkedChainCertificate (cells : F → ChartCell) (edges : E → ConnectionEdge)
    (outer : List (E × ℤ)) where
  edge : F → Fin 4 → E
  orientation : F → Fin 4 → ℤ
  vertexAngle : F → Fin 4 → ℝ
  winding : F → Fin 4 → ℤ
  overlap : ∀ f k, (cells f).edgeLog k =
    (orientation f k : ℝ) * (edges (edge f k)).log +
    (vertexAngle f (nextCorner k) - vertexAngle f k) +
    (2 * Real.pi) * winding f k
  incidence : ∀ e, boundaryCoefficient outer e =
    ∑ f, ∑ k, if edge f k = e then (orientation f k : ℝ) else 0

def totalArea (cells : F → ChartCell) : ℝ := ∑ f, (cells f).area
def totalWinding {cells : F → ChartCell} {edges : E → ConnectionEdge}
    {outer : List (E × ℤ)} (C : LinkedChainCertificate cells edges outer) : ℤ :=
  ∑ f, ∑ k, C.winding f k

theorem incidence_cancellation (cells : F → ChartCell) (edges : E → ConnectionEdge)
    (outer : List (E × ℤ)) (C : LinkedChainCertificate cells edges outer) :
    (outerLogs edges outer).sum =
      ∑ f, ∑ k, (C.orientation f k : ℝ) * (edges (C.edge f k)).log := by
  rw [outer_sum_by_incidence]
  simp only [C.incidence, Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro f _
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro k _
  simp

/-- Stokes and local overlap/incidence data derive the global area relation. -/
theorem global_stokes (cells : F → ChartCell) (edges : E → ConnectionEdge)
    (outer : List (E × ℤ)) (C : LinkedChainCertificate cells edges outer) :
    totalArea cells / 2 = (outerLogs edges outer).sum +
      (2 * Real.pi) * totalWinding C := by
  have hf : ∀ f, (cells f).area / 2 =
      (∑ k, (C.orientation f k : ℝ) * (edges (C.edge f k)).log) +
      (2 * Real.pi) * (∑ k, (C.winding f k : ℝ)) := by
    intro f
    rw [← cell_stokes]
    simp_rw [C.overlap]
    rw [Finset.sum_add_distrib, Finset.sum_add_distrib, corner_cancellation]
    simp [Finset.mul_sum]
  rw [totalArea, Finset.sum_div]
  simp_rw [hf]
  rw [Finset.sum_add_distrib, ← incidence_cancellation cells edges outer C]
  congr 1
  simp [totalWinding, Finset.mul_sum]

/-- Global signed area–holonomy law for the admitted finite linked-chart chain. -/
theorem global_area_holonomy (n : Q) (hn : n*n = -1)
    (cells : F → ChartCell) (edges : E → ConnectionEdge) (outer : List (E × ℤ))
    (C : LinkedChainCertificate cells edges outer) :
    linkedTransport n hn (outerLogs edges outer) = areaPhase n (totalArea cells) := by
  rw [linkedTransport_eq_phase n hn]
  have h := global_stokes cells edges outer C
  unfold areaPhase
  have ha : -(totalArea cells) / 2 =
      -(outerLogs edges outer).sum + (-totalWinding C : ℤ) * (2 * Real.pi) := by
    push_cast
    linarith
  rw [ha, phase_add_integer_period]

/-- The signed area ambiguity is derived for two admitted spanning chains. -/
theorem spanning_chain_area_difference {F₂ : Type*} [Fintype F₂]
    (cells : F → ChartCell) (cells₂ : F₂ → ChartCell)
    (edges : E → ConnectionEdge) (outer : List (E × ℤ))
    (C : LinkedChainCertificate cells edges outer)
    (C₂ : LinkedChainCertificate cells₂ edges outer) :
    totalArea cells - totalArea cells₂ =
      (4 * Real.pi) * (totalWinding C - totalWinding C₂ : ℤ) := by
  have h := global_stokes cells edges outer C
  have h₂ := global_stokes cells₂ edges outer C₂
  push_cast
  nlinarith

end FiniteChain

end
end LinkedTower.GlobalAreaHolonomy
