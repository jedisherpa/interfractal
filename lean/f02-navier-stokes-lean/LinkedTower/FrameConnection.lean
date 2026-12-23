import LinkedTower.GeometricChains
import LinkedTower.PhaseFrameConnection
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# The scalar connection is the actual normalized quaternionic frame pairing

This module differentiates the existing normalized local sections, including
their radius factor, and identifies p†dp with the scalar one-form used by Stokes.
-/
namespace LinkedTower.FrameConnection
open LinkedTower.Hopf LinkedTower.CircleTransport LinkedTower.GeometricChains
open LinkedTower.AreaStokes
noncomputable section

def radius (z : Plane) : ℝ := 1 / Real.sqrt (denominator z)
def dot (z v : Plane) : ℝ := z.1*v.1 + z.2*v.2
def cross (z v : Plane) : ℝ := z.1*v.2 - z.2*v.1
def radialVelocity (z v : Plane) : ℝ := -dot z v * radius z / denominator z
def planeQuaternion (n : Q) (z : Plane) : Q := z.1 • (1:Q) + z.2 • n

def localFrameVelocity (n : Q) (south : Bool) (z v : Plane) : Q × Q :=
  let dq := radialVelocity z v • planeQuaternion n z + radius z • planeQuaternion n v
  let dr := radialVelocity z v • (1:Q)
  if south then (dq,dr) else (dr,dq)

theorem radius_squared (z : Plane) : (radius z)^2 = 1 / denominator z := by
  have hs := Real.sq_sqrt (le_of_lt (denominator_positive z))
  unfold radius
  rw [div_pow, one_pow, hs]

theorem radial_cancellation (z v : Plane) :
    radius z * radialVelocity z v * denominator z + (radius z)^2 * dot z v = 0 := by
  have hd := denominator_nonzero z
  unfold radialVelocity
  field_simp
  ring

theorem radius_hasDerivAt (z : ℝ → Plane) (v : Plane) (t : ℝ)
    (hz : HasDerivAt z v t) :
    HasDerivAt (fun s => radius (z s)) (radialVelocity (z t) v) t := by
  have hx : HasDerivAt (fun s => (z s).1) v.1 t :=
    (hasFDerivAt_fst : HasFDerivAt Prod.fst dx (z t)).comp_hasDerivAt t hz
  have hy : HasDerivAt (fun s => (z s).2) v.2 t :=
    (hasFDerivAt_snd : HasFDerivAt Prod.snd dy (z t)).comp_hasDerivAt t hz
  have hd : HasDerivAt (fun s => denominator (z s)) (2 * dot (z t) v) t := by
    convert! ((hasDerivAt_const t (1:ℝ)).add (hx.pow 2)).add (hy.pow 2) using 1
    simp only [dot]
    ring
  have hn := denominator_nonzero (z t)
  have hs := Real.sq_sqrt (le_of_lt (denominator_positive (z t)))
  have hsn : Real.sqrt (denominator (z t)) ≠ 0 :=
    ne_of_gt (Real.sqrt_pos.mpr (denominator_positive (z t)))
  have hi := (hd.sqrt hn).inv hsn
  convert! hi using 1
  · funext s
    simp only [radius, one_div, Pi.inv_apply]
  · simp only [radialVelocity, radius]
    rw [hs]
    field_simp

theorem planeQuaternion_hasDerivAt (n : Q) (z : ℝ → Plane) (v : Plane) (t : ℝ)
    (hz : HasDerivAt z v t) :
    HasDerivAt (fun s => planeQuaternion n (z s)) (planeQuaternion n v) t := by
  have hx : HasDerivAt (fun s => (z s).1) v.1 t :=
    (hasFDerivAt_fst : HasFDerivAt Prod.fst dx (z t)).comp_hasDerivAt t hz
  have hy : HasDerivAt (fun s => (z s).2) v.2 t :=
    (hasFDerivAt_snd : HasFDerivAt Prod.snd dy (z t)).comp_hasDerivAt t hz
  exact (hx.smul_const (1:Q)).add (hy.smul_const n)

/-- Actual derivative of both normalized local sections, including the radius term. -/
theorem localFrame_hasDerivAt (n : Q) (south : Bool) (z : ℝ → Plane) (v : Plane) (t : ℝ)
    (hz : HasDerivAt z v t) :
    HasDerivAt (fun s => localFrame n south (z s)) (localFrameVelocity n south (z t) v) t := by
  have hr := radius_hasDerivAt z v t hz
  have hq := planeQuaternion_hasDerivAt n z v t hz
  have hrq : HasDerivAt (fun s => radius (z s) • planeQuaternion n (z s))
      (radialVelocity (z t) v • planeQuaternion n (z t) + radius (z t) • planeQuaternion n v) t := by
    convert! hr.smul hq using 1
    simp only [add_comm]
  cases south
  · exact (hr.smul_const (1:Q)).prodMk hrq
  · exact hrq.prodMk (hr.smul_const (1:Q))

theorem planeQuaternion_pairing (n : Q) (hpure : n.re = 0)
    (hunit : Quaternion.normSq n = 1) (z v : Plane) :
    star (planeQuaternion n z) * planeQuaternion n v =
      dot z v • (1:Q) + cross z v • n := by
  have hn := unit_axis_square n hpure hunit
  simp only [planeQuaternion, star_add, Quaternion.star_smul, star_one,
    axis_star n hpure, add_mul, mul_add, smul_mul_assoc, mul_smul_comm,
    one_mul, mul_one, neg_mul, hn]
  ext <;> simp [dot, cross] <;> ring

theorem normalization_pairing (q dq : Q) (r dr : ℝ) :
    star (r • (1:Q)) * (dr • (1:Q)) +
      star (r • q) * (dr • q + r • dq) =
    (r*dr) • ((1:Q) + star q*q) + r^2 • (star q*dq) := by
  simp only [Quaternion.star_smul, star_one, mul_add, smul_mul_assoc,
    mul_smul_comm, one_mul, smul_smul]
  ext <;> simp <;> ring

/-- The full quaternionic p†dp equals the scalar connection times its fixed axis. -/
theorem localFrame_pairing (n : Q) (hpure : n.re = 0)
    (hunit : Quaternion.normSq n = 1) (south : Bool) (z v : Plane) :
    star (localFrame n south z).1 * (localFrameVelocity n south z v).1 +
      star (localFrame n south z).2 * (localFrameVelocity n south z v).2 =
    EdgeParametrization.connection z v • n := by
  have hbase :
      star (radius z • (1:Q)) * (radialVelocity z v • (1:Q)) +
        star (radius z • planeQuaternion n z) *
          (radialVelocity z v • planeQuaternion n z + radius z • planeQuaternion n v) =
      EdgeParametrization.connection z v • n := by
    rw [normalization_pairing, planeQuaternion_pairing n hpure hunit z z,
      planeQuaternion_pairing n hpure hunit z v]
    have hz : cross z z = 0 := by unfold cross; ring
    rw [hz, zero_smul, add_zero]
    have hrearr :
        (radius z * radialVelocity z v) • ((1:Q) + dot z z • (1:Q)) +
          (radius z)^2 • (dot z v • (1:Q) + cross z v • n) =
        (radius z * radialVelocity z v * denominator z + (radius z)^2 * dot z v) • (1:Q) +
          ((radius z)^2 * cross z v) • n := by
      ext <;> simp [denominator, dot] <;> ring
    rw [hrearr, radial_cancellation, zero_smul, zero_add, radius_squared]
    congr 1
    simp [EdgeParametrization.connection, cross, denominator, div_eq_mul_inv, mul_comm]
  cases south
  · exact hbase
  · change _ + _ = _
    rw [add_comm]
    exact hbase

/-- Direct identification with Lean's derivative of the original normalized frame. -/
theorem localFrame_connection (n : Q) (hpure : n.re = 0)
    (hunit : Quaternion.normSq n = 1) (south : Bool)
    (z : ℝ → Plane) (v : Plane) (t : ℝ) (hz : HasDerivAt z v t) :
    PhaseFrameConnection.pairing (localFrame n south (z t))
      (deriv (fun s => localFrame n south (z s)) t) =
    EdgeParametrization.connection (z t) v • n := by
  rw [(localFrame_hasDerivAt n south z v t hz).deriv]
  exact localFrame_pairing n hpure hunit south (z t) v

def geometricFrameVelocity (e : GeometricEdge) (n : Q) (t : ℝ) : Q × Q :=
  PhaseFrameConnection.rightVelocity (localFrame n e.chart (e.coordinates t))
    (localFrameVelocity n e.chart (e.coordinates t) (e.velocity t))
    (phase n (e.frameAngle t)) (e.angularVelocity t • (n * phase n (e.frameAngle t)))

/-- Actual derivative of the complete stored frame, including its signed phase. -/
theorem geometricFrame_hasDerivAt (e : GeometricEdge) (n : Q) (hn : n*n = -1) (t : ℝ) :
    HasDerivAt (e.frame n) (geometricFrameVelocity e n t) t := by
  exact PhaseFrameConnection.phaseFrame_hasDerivAt n hn
    (fun s => localFrame n e.chart (e.coordinates s)) e.frameAngle
    (localFrameVelocity n e.chart (e.coordinates t) (e.velocity t))
    (e.angularVelocity t) t
    (localFrame_hasDerivAt n e.chart e.coordinates (e.velocity t) t (e.derivative t))
    (e.angleDerivative t)

/-- The exact coefficient used by geometric transport is the actual full-frame p†dp. -/
theorem geometricFrame_connection (e : GeometricEdge) (n : Q) (hpure : n.re = 0)
    (hunit : Quaternion.normSq n = 1) (t : ℝ) :
    PhaseFrameConnection.pairing (e.frame n t) (deriv (e.frame n) t) =
      e.coefficient t • n := by
  exact PhaseFrameConnection.phaseFrame_connection n hpure hunit
    (fun s => localFrame n e.chart (e.coordinates s)) e.frameAngle
    (localFrameVelocity n e.chart (e.coordinates t) (e.velocity t))
    (e.angularVelocity t) (EdgeParametrization.connection (e.coordinates t) (e.velocity t)) t
    (localFrame_hasDerivAt n e.chart e.coordinates (e.velocity t) t (e.derivative t))
    (e.angleDerivative t) (localFrame_unit n hpure hunit e.chart (e.coordinates t))
    (localFrame_pairing n hpure hunit e.chart (e.coordinates t) (e.velocity t))

end
end LinkedTower.FrameConnection
