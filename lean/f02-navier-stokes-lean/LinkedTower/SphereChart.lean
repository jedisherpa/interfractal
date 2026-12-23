import LinkedTower.IntervalConeAdmission

/-!
# Exact stereographic inversion and interval-only C¹ chart admission

The chart denominator is required positive only on the physical parameter
interval. Nothing requires the curve to avoid the omitted point outside it.
-/
namespace LinkedTower.SphereChart
open LinkedTower.AreaStokes LinkedTower.GeometricChains
open LinkedTower.IntervalConeAdmission
open scoped BigOperators
noncomputable section

abbrev SphereCoordinates := Fin 3 → ℝ

def stereographic (q : SphereCoordinates) : Plane :=
  (q 1 / (1+q 0), q 2 / (1+q 0))

def stereographicVelocity (q w : SphereCoordinates) : Plane :=
  ((w 1*(1+q 0)-q 1*w 0)/(1+q 0)^2,
   (w 2*(1+q 0)-q 2*w 0)/(1+q 0)^2)

theorem stereographic_denominator (q : SphereCoordinates)
    (hunit : ∑ i, (q i)^2 = 1) (hchart : 0 < 1+q 0) :
    denominator (stereographic q) = 2 / (1+q 0) := by
  have hd : 1+q 0 ≠ 0 := ne_of_gt hchart
  have hnorm : (q 0)^2+(q 1)^2+(q 2)^2 = 1 := by
    simpa [Fin.sum_univ_succ, add_assoc] using hunit
  unfold denominator stereographic
  field_simp
  nlinarith

/-- The chart inverse returns exactly the original unit-sphere point. -/
theorem stereographic_inverse (q : SphereCoordinates)
    (hunit : ∑ i, (q i)^2 = 1) (hchart : 0 < 1+q 0) :
    sphereChart false (stereographic q) = q := by
  have hd : 1+q 0 ≠ 0 := ne_of_gt hchart
  have hD := stereographic_denominator q hunit hchart
  funext i
  fin_cases i
  · change sphere0 (stereographic q) = q 0
    unfold sphere0
    rw [hD]
    field_simp
    ring
  · change sphere1 (stereographic q) = q 1
    unfold sphere1 AreaStokes.Q
    rw [hD]
    simp only [stereographic]
    field_simp
  · change sphere2 (stereographic q) = q 2
    unfold sphere2 AreaStokes.P
    rw [hD]
    simp only [stereographic]
    field_simp

theorem stereographic_hasDerivWithinAt (q w : ℝ → SphereCoordinates)
    (t : ℝ) (hq : HasDerivWithinAt q (w t) parameterInterval t)
    (hchart : 0 < 1+q t 0) :
    HasDerivWithinAt (fun s => stereographic (q s))
      (stereographicVelocity (q t) (w t)) parameterInterval t := by
  have h0 := (hasDerivWithinAt_pi.mp hq) 0
  have h1 := (hasDerivWithinAt_pi.mp hq) 1
  have h2 := (hasDerivWithinAt_pi.mp hq) 2
  exact (h1.div (h0.const_add 1) (ne_of_gt hchart)).prodMk
    (h2.div (h0.const_add 1) (ne_of_gt hchart))

theorem stereographicVelocity_continuousOn (q w : ℝ → SphereCoordinates)
    (hq : ContinuousOn q parameterInterval) (hw : ContinuousOn w parameterInterval)
    (hchart : ∀ t ∈ parameterInterval, 0 < 1+q t 0) :
    ContinuousOn (fun t => stereographicVelocity (q t) (w t)) parameterInterval := by
  have hc (i : Fin 3) : ContinuousOn (fun t => q t i) parameterInterval :=
    (continuous_apply i).comp_continuousOn hq
  have hv (i : Fin 3) : ContinuousOn (fun t => w t i) parameterInterval :=
    (continuous_apply i).comp_continuousOn hw
  have hden : ContinuousOn (fun t => (1:ℝ)+q t 0) parameterInterval :=
    continuousOn_const.add (hc 0)
  have component (i : Fin 3) :
      ContinuousOn (fun t => (w t i*(1+q t 0)-q t i*w t 0)/(1+q t 0)^2) parameterInterval :=
    (((hv i).mul hden).sub ((hc i).mul (hv 0))).div (hden.pow 2)
      (fun t ht => pow_ne_zero 2 (ne_of_gt (hchart t ht)))
  exact (component 1).prodMk (component 2)

/-- Raw interval-C¹ sphere data automatically produce the planar admission input. -/
def segment (q w : ℝ → SphereCoordinates)
    (hq : ∀ t ∈ parameterInterval, HasDerivWithinAt q (w t) parameterInterval t)
    (hw : ContinuousOn w parameterInterval)
    (hchart : ∀ t ∈ parameterInterval, 0 < 1+q t 0) : Segment where
  coordinates := fun t => stereographic (q t)
  velocity := fun t => stereographicVelocity (q t) (w t)
  derivative := fun t ht => stereographic_hasDerivWithinAt q w t (hq t ht) (hchart t ht)
  velocityContinuous := stereographicVelocity_continuousOn q w
    (fun t ht => (hq t ht).continuousWithinAt) hw hchart

theorem segment_represents (q w : ℝ → SphereCoordinates)
    (hq : ∀ t ∈ parameterInterval, HasDerivWithinAt q (w t) parameterInterval t)
    (hw : ContinuousOn w parameterInterval)
    (hchart : ∀ t ∈ parameterInterval, 0 < 1+q t 0)
    (hunit : ∀ t ∈ parameterInterval, ∑ i, (q t i)^2 = 1)
    (t : ℝ) (ht : t ∈ parameterInterval) :
    sphereChart false ((segment q w hq hw hchart).coordinates t) = q t :=
  stereographic_inverse (q t) (hunit t ht) (hchart t ht)

end
end LinkedTower.SphereChart
