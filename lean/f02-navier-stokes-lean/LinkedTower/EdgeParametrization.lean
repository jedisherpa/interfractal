import LinkedTower.AreaStokes
import Mathlib.Analysis.Calculus.Deriv.Prod
import Mathlib.Tactic.FinCases

/-!
# Actual normalized boundary paths and their connection integrals

Four affine paths traverse each parametrized cell bottom/right/top/left.
The local coefficient is the pullback of the actual connection along that path.
The integral identities include zero-length edges and reversed bounds.
-/
namespace LinkedTower.EdgeParametrization
open LinkedTower.AreaStokes
open scoped Interval
noncomputable section

def next (k : Fin 4) : Fin 4 := ![1,2,3,0] k
def corner (a c b d : ℝ) : Fin 4 → Plane := ![(a,c),(b,c),(b,d),(a,d)]
def edgePoint (a c b d : ℝ) (k : Fin 4) (t : ℝ) : Plane :=
  ![(a+(b-a)*t,c), (b,c+(d-c)*t), (b+(a-b)*t,d), (a,d+(c-d)*t)] k
def velocity (a c b d : ℝ) : Fin 4 → Plane := ![(b-a,0),(0,d-c),(a-b,0),(0,c-d)]

theorem edgePoint_start (a c b d : ℝ) (k : Fin 4) :
    edgePoint a c b d k 0 = corner a c b d k := by
  fin_cases k <;> simp [edgePoint, corner]

theorem edgePoint_finish (a c b d : ℝ) (k : Fin 4) :
    edgePoint a c b d k 1 = corner a c b d (next k) := by
  fin_cases k <;> simp [edgePoint, corner, next]

theorem edgePoint_hasDerivAt (a c b d : ℝ) (k : Fin 4) (t : ℝ) :
    HasDerivAt (edgePoint a c b d k) (velocity a c b d k) t := by
  have affine (offset slope : ℝ) :
      HasDerivAt (fun s : ℝ => offset+slope*s) slope t := by
    simpa using (hasDerivAt_id t).const_mul slope |>.const_add offset
  fin_cases k
  · exact (affine a (b-a)).prodMk (hasDerivAt_const t c)
  · exact (hasDerivAt_const t b).prodMk (affine c (d-c))
  · exact (affine b (a-b)).prodMk (hasDerivAt_const t d)
  · exact (hasDerivAt_const t a).prodMk (affine d (c-d))

def localCoefficient (f : Parametrization) (a c b d : ℝ) (k : Fin 4) (t : ℝ) : ℝ :=
  (velocity a c b d k).1 * f.pulledP (edgePoint a c b d k t) +
  (velocity a c b d k).2 * f.pulledQ (edgePoint a c b d k t)

def edgeIntegral (f : Parametrization) (a c b d : ℝ) : Fin 4 → ℝ :=
  ![∫ s in a..b, f.pulledP (s,c), ∫ t in c..d, f.pulledQ (b,t),
    -(∫ s in a..b, f.pulledP (s,d)), -(∫ t in c..d, f.pulledQ (a,t))]

/-- Change of variables with its derivative factor, including a zero slope. -/
theorem affine_integral (h : ℝ → ℝ) (start finish : ℝ) :
    (∫ t in (0 : ℝ)..1, (finish-start)*h (start+(finish-start)*t)) =
      ∫ s in start..finish, h s := by
  rw [intervalIntegral.integral_const_mul]
  have hc := intervalIntegral.smul_integral_comp_add_mul (a := (0:ℝ)) (b := 1)
    h (finish-start) start
  simpa only [smul_eq_mul, mul_zero, add_zero, mul_one,
    show start+(finish-start)=finish by ring] using hc

theorem reverse_integral (h : ℝ → ℝ) :
    (∫ t in (0 : ℝ)..1, -h (1-t)) = -(∫ t in (0 : ℝ)..1, h t) := by
  simpa [sub_eq_add_neg, intervalIntegral.integral_symm (1 : ℝ) 0] using
    affine_integral h 1 0

/-- Every normalized edge integral is its exact original oriented cell-edge integral. -/
theorem localCoefficient_integral (f : Parametrization) (a c b d : ℝ) (k : Fin 4) :
    (∫ t in (0 : ℝ)..1, localCoefficient f a c b d k t) = edgeIntegral f a c b d k := by
  fin_cases k
  · simpa [localCoefficient, velocity, edgePoint, edgeIntegral] using
      affine_integral (fun s => f.pulledP (s,c)) a b
  · simpa [localCoefficient, velocity, edgePoint, edgeIntegral] using
      affine_integral (fun t => f.pulledQ (b,t)) c d
  · simpa [localCoefficient, velocity, edgePoint, edgeIntegral,
      intervalIntegral.integral_symm b a] using
      affine_integral (fun s => f.pulledP (s,d)) b a
  · simpa [localCoefficient, velocity, edgePoint, edgeIntegral,
      intervalIntegral.integral_symm d c] using
      affine_integral (fun t => f.pulledQ (a,t)) d c

def curve (f : Parametrization) (a c b d : ℝ) (k : Fin 4) (t : ℝ) : Plane :=
  (f.x (edgePoint a c b d k t), f.y (edgePoint a c b d k t))

def curveVelocity (f : Parametrization) (a c b d : ℝ) (k : Fin 4) (t : ℝ) : Plane :=
  (f.Dx (edgePoint a c b d k t) (velocity a c b d k),
   f.Dy (edgePoint a c b d k t) (velocity a c b d k))

/-- The coordinate curve's derivative is proved by the actual chain rule. -/
theorem curve_hasDerivAt (f : Parametrization) (a c b d : ℝ) (k : Fin 4) (t : ℝ) :
    HasDerivAt (curve f a c b d k) (curveVelocity f a c b d k t) t := by
  exact ((f.hx _).comp_hasDerivAt t (edgePoint_hasDerivAt a c b d k t)).prodMk
    ((f.hy _).comp_hasDerivAt t (edgePoint_hasDerivAt a c b d k t))

theorem curve_start (f : Parametrization) (a c b d : ℝ) (k : Fin 4) :
    curve f a c b d k 0 = (f.x (corner a c b d k), f.y (corner a c b d k)) := by
  simp [curve, edgePoint_start]

theorem curve_finish (f : Parametrization) (a c b d : ℝ) (k : Fin 4) :
    curve f a c b d k 1 =
      (f.x (corner a c b d (next k)), f.y (corner a c b d (next k))) := by
  simp [curve, edgePoint_finish]

theorem derivative_components_x (f : Parametrization) (z v : Plane) :
    f.Dx z v = v.1*f.xs z + v.2*f.xt z := by
  have hv : v = v.1 • ((1,0) : Plane) + v.2 • ((0,1) : Plane) := by
    ext <;> simp
  conv_lhs => rw [hv, map_add, map_smul, map_smul, f.x_s, f.x_t]
  simp only [smul_eq_mul]

theorem derivative_components_y (f : Parametrization) (z v : Plane) :
    f.Dy z v = v.1*f.ys z + v.2*f.yt z := by
  have hv : v = v.1 • ((1,0) : Plane) + v.2 • ((0,1) : Plane) := by
    ext <;> simp
  conv_lhs => rw [hv, map_add, map_smul, map_smul, f.y_s, f.y_t]
  simp only [smul_eq_mul]

def connection (z v : Plane) : ℝ := (z.1*v.2-z.2*v.1)/(1+z.1^2+z.2^2)

/-- The normalized coefficient is exactly the original connection on its actual
coordinate curve and proved velocity, rather than an unrelated scalar assignment. -/
theorem localCoefficient_actual_connection (f : Parametrization) (a c b d : ℝ)
    (k : Fin 4) (t : ℝ) :
    localCoefficient f a c b d k t =
      connection (curve f a c b d k t) (curveVelocity f a c b d k t) := by
  simp only [localCoefficient, curve, curveVelocity, connection,
    derivative_components_x, derivative_components_y, Parametrization.pulledP,
    Parametrization.pulledQ, Parametrization.Ns, Parametrization.Nt, Parametrization.D]
  ring

theorem localCoefficient_continuous (f : Parametrization) (a c b d : ℝ) (k : Fin 4) :
    Continuous (localCoefficient f a c b d k) := by
  have hp : Continuous f.pulledP := continuous_iff_continuousAt.mpr
    (fun z => (f.hasFDerivAt_pulledP z).continuousAt)
  have hq : Continuous f.pulledQ := continuous_iff_continuousAt.mpr
    (fun z => (f.hasFDerivAt_pulledQ z).continuousAt)
  have he : Continuous (edgePoint a c b d k) := continuous_iff_continuousAt.mpr
    (fun t => (edgePoint_hasDerivAt a c b d k t).continuousAt)
  exact (continuous_const.mul (hp.comp he)).add (continuous_const.mul (hq.comp he))

end
end LinkedTower.EdgeParametrization
