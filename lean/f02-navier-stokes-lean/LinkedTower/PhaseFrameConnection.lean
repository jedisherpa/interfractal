import LinkedTower.GeometricChains
import Mathlib.Analysis.Calculus.Deriv.Prod

/-!
# The actual connection of a phase-gauged quaternionic frame

This module proves the product derivative for a genuine differentiable path of
quaternion pairs and then computes its Hopf connection pairing. For a normalized
frame p with p†p'=a*n and g=phase(n,chi), the actual derivative of p*g has pairing
(a+chi')*n. The phase and signed frame are retained; the law does not choose a
global section or postulate an ODE connection coefficient by definition.
-/
namespace LinkedTower.PhaseFrameConnection
open LinkedTower.Hopf LinkedTower.CircleTransport LinkedTower.GeometricChains
noncomputable section

def pairing (p v : Q × Q) : Q := star p.1 * v.1 + star p.2 * v.2

def rightVelocity (p p' : Q × Q) (g g' : Q) : Q × Q :=
  (p'.1 * g + p.1 * g', p'.2 * g + p.2 * g')

/-- A real product derivative for both frame components. -/
theorem frameRight_hasDerivAt (p : ℝ → Q × Q) (g : ℝ → Q)
    (p' : Q × Q) (g' : Q) (t : ℝ)
    (hp : HasDerivAt p p' t) (hg : HasDerivAt g g' t) :
    HasDerivAt (fun s => frameRight (p s) (g s))
      (rightVelocity (p t) p' (g t) g') t := by
  have hf : HasFDerivAt (fun z : Q × Q => z.1) (ContinuousLinearMap.fst ℝ Q Q) (p t) :=
    hasFDerivAt_fst
  have hs : HasFDerivAt (fun z : Q × Q => z.2) (ContinuousLinearMap.snd ℝ Q Q) (p t) :=
    hasFDerivAt_snd
  have hp₁ : HasDerivAt (fun s => (p s).1) p'.1 t := hf.comp_hasDerivAt t hp
  have hp₂ : HasDerivAt (fun s => (p s).2) p'.2 t := hs.comp_hasDerivAt t hp
  exact (hp₁.mul hg).prodMk (hp₂.mul hg)

/-- Actual derivative for the existing signed phase path. -/
theorem phaseFrame_hasDerivAt (n : Q) (hn : n * n = -1)
    (p : ℝ → Q × Q) (χ : ℝ → ℝ) (p' : Q × Q) (v t : ℝ)
    (hp : HasDerivAt p p' t) (hχ : HasDerivAt χ v t) :
    HasDerivAt (fun s => frameRight (p s) (phase n (χ s)))
      (rightVelocity (p t) p' (phase n (χ t)) (v • (n * phase n (χ t)))) t := by
  exact frameRight_hasDerivAt p _ p' _ t hp (phase_comp_hasDerivAt n hn χ v t hχ)

/-- Noncommutative product rule for the quaternionic connection pairing. -/
theorem right_pairing (p p' : Q × Q) (g g' : Q)
    (hunit : Quaternion.normSq p.1 + Quaternion.normSq p.2 = 1) :
    pairing (frameRight p g) (rightVelocity p p' g g') =
      star g * pairing p p' * g + star g * g' := by
  have hs : star p.1 * p.1 + star p.2 * p.2 = (1 : Q) := by
    rw [Quaternion.star_mul_self, Quaternion.star_mul_self, ← Quaternion.coe_add,
      hunit, Quaternion.coe_one]
  unfold pairing frameRight rightVelocity
  simp only [star_mul]
  calc
    _ = star g * (star p.1 * p'.1 + star p.2 * p'.2) * g +
        star g * (star p.1 * p.1 + star p.2 * p.2) * g' := by noncomm_ring
    _ = _ := by rw [hs, mul_one]

theorem phase_axis_pairing (n : Q) (hpure : n.re = 0) (hunit : Quaternion.normSq n = 1)
    (θ : ℝ) : star (phase n θ) * n * phase n θ = n := by
  have hn := unit_axis_square n hpure hunit
  rw [phase_star n hpure, mul_assoc, ← phase_commutes_axis, ← mul_assoc,
    phase_neg_mul n hn, one_mul]

/-- The connection coefficient is identified by the actual frame derivative,
including the gauge derivative; it is not only a formal scalar overlap law. -/
theorem phaseFrame_pairing (n : Q) (hpure : n.re = 0) (hunit : Quaternion.normSq n = 1)
    (p p' : Q × Q) (θ v a : ℝ)
    (hpunit : Quaternion.normSq p.1 + Quaternion.normSq p.2 = 1)
    (hconnection : pairing p p' = a • n) :
    pairing (frameRight p (phase n θ))
      (rightVelocity p p' (phase n θ) (v • (n * phase n θ))) = (a + v) • n := by
  rw [right_pairing p p' _ _ hpunit, hconnection]
  simp only [mul_smul_comm, smul_mul_assoc]
  rw [phase_axis_pairing n hpure hunit θ,
    ← mul_assoc (star (phase n θ)) n (phase n θ), phase_axis_pairing n hpure hunit θ]
  rw [add_smul]

/-- Direct statement using Lean's actual derivative of the complete phase-gauged frame. -/
theorem phaseFrame_connection (n : Q) (hpure : n.re = 0) (hunit : Quaternion.normSq n = 1)
    (p : ℝ → Q × Q) (χ : ℝ → ℝ) (p' : Q × Q) (v a t : ℝ)
    (hp : HasDerivAt p p' t) (hχ : HasDerivAt χ v t)
    (hpunit : Quaternion.normSq (p t).1 + Quaternion.normSq (p t).2 = 1)
    (hconnection : pairing (p t) p' = a • n) :
    pairing (frameRight (p t) (phase n (χ t)))
      (deriv (fun s => frameRight (p s) (phase n (χ s))) t) = (a + v) • n := by
  rw [(phaseFrame_hasDerivAt n (unit_axis_square n hpure hunit) p χ p' v t hp hχ).deriv]
  exact phaseFrame_pairing n hpure hunit (p t) p' (χ t) v a hpunit hconnection

end
end LinkedTower.PhaseFrameConnection
