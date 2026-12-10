import LinkedTower.CircleTransport

/-!
# Actual connection-integral change across a circle gauge overlap

The Tower right-action convention is A_b=g⁻¹ A_a g+g⁻¹ dg. For a
restricted circle gauge g=phase(n,chi), this gives a_b=a_a+chi'.
The integral change below is proved by FTC from an actual derivative,
not supplied as an assumed area/holonomy congruence. Endpoint branch
integers are explicit and may be retained in the separate record.
-/
namespace LinkedTower.GaugeEdges
open LinkedTower.Hopf LinkedTower.CircleTransport
open scoped Interval
noncomputable section

def gaugedCoefficient (a χ' : ℝ → ℝ) : ℝ → ℝ := fun t => a t + χ' t

def northCoefficient (x y dx dy : ℝ) : ℝ :=
  (x * dy - y * dx) / (1 + x ^ 2 + y ^ 2)

def southCoefficient (x y dx dy : ℝ) : ℝ :=
  -(x * dy - y * dx) / ((x ^ 2 + y ^ 2) * (1 + x ^ 2 + y ^ 2))

def angularCoefficient (x y dx dy : ℝ) : ℝ :=
  (x * dy - y * dx) / (x ^ 2 + y ^ 2)

/-- The actual normalized Hopf overlap has the source polar sign, with r>0. -/
theorem normalized_hopf_overlap_polar (n : Q) (hpure : n.re = 0)
    (hunit : Quaternion.normSq n = 1) (r φ : ℝ) (hr : 0 < r) :
    (1 / Real.sqrt (Quaternion.normSq (r • phase n (-φ)))) •
      (r • phase n (-φ)) = phase n (-φ) := by
  rw [Quaternion.normSq_smul, phase_normSq n hpure hunit, mul_one,
    Real.sqrt_sq (le_of_lt hr), smul_smul]
  have hc : (1 / r : ℝ) * r = 1 := by field_simp
  rw [hc, one_smul]

/-- Actual north/south coefficient difference on the admitted punctured-plane overlap. -/
theorem actual_overlap_coefficients (x y dx dy : ℝ) (h : x ^ 2 + y ^ 2 ≠ 0) :
    southCoefficient x y dx dy = northCoefficient x y dx dy - angularCoefficient x y dx dy := by
  have hd : 1 + x ^ 2 + y ^ 2 ≠ 0 := by nlinarith [sq_nonneg x, sq_nonneg y]
  unfold southCoefficient northCoefficient angularCoefficient
  field_simp
  ring

/-- Polar local-lift data derive the angular coefficient rather than assume it. -/
theorem angularCoefficient_polar (r r' φ φ' : ℝ) (hr : r ≠ 0) :
    angularCoefficient (r * Real.cos φ) (r * Real.sin φ)
      (r' * Real.cos φ - r * Real.sin φ * φ')
      (r' * Real.sin φ + r * Real.cos φ * φ') = φ' := by
  have hden : (r * Real.cos φ) ^ 2 + (r * Real.sin φ) ^ 2 = r ^ 2 := by
    calc
      _ = r ^ 2 * (Real.cos φ ^ 2 + Real.sin φ ^ 2) := by ring
      _ = r ^ 2 := by rw [Real.cos_sq_add_sin_sq, mul_one]
  unfold angularCoefficient
  rw [hden]
  apply (div_eq_iff (pow_ne_zero 2 hr)).2
  calc
    _ = r ^ 2 * (Real.cos φ ^ 2 + Real.sin φ ^ 2) * φ' := by ring
    _ = φ' * r ^ 2 := by rw [Real.cos_sq_add_sin_sq]; ring

/-- The actual coordinate derivatives used by the polar overlap certificate. -/
theorem polar_coordinate_derivatives (r φ : ℝ → ℝ) (r' φ' t : ℝ)
    (hr : HasDerivAt r r' t) (hφ : HasDerivAt φ φ' t) :
    HasDerivAt (fun s => r s * Real.cos (φ s))
      (r' * Real.cos (φ t) - r t * Real.sin (φ t) * φ') t ∧
    HasDerivAt (fun s => r s * Real.sin (φ s))
      (r' * Real.sin (φ t) + r t * Real.cos (φ t) * φ') t := by
  constructor
  · convert hr.mul hφ.cos using 1; ring
  · convert hr.mul hφ.sin using 1; ring

theorem gauged_integral (a χ χ' : ℝ → ℝ) (start finish : ℝ)
    (ha : IntervalIntegrable a MeasureTheory.volume start finish)
    (hχ : ∀ t ∈ Set.uIcc start finish, HasDerivAt χ (χ' t) t)
    (hi : IntervalIntegrable χ' MeasureTheory.volume start finish) :
    (∫ t in start..finish, gaugedCoefficient a χ' t) =
      (∫ t in start..finish, a t) + χ finish - χ start := by
  change (∫ t in start..finish, a t + χ' t) = _
  rw [intervalIntegral.integral_add ha hi,
    intervalIntegral.integral_eq_sub_of_hasDerivAt hχ hi]
  ring

/-- Exact endpoint conjugation law derived from actual connection integrals. -/
theorem integralTransport_gauge (n : Q) (hn : n * n = -1)
    (a χ χ' : ℝ → ℝ) (start finish : ℝ)
    (ha : IntervalIntegrable a MeasureTheory.volume start finish)
    (hχ : ∀ t ∈ Set.uIcc start finish, HasDerivAt χ (χ' t) t)
    (hi : IntervalIntegrable χ' MeasureTheory.volume start finish) :
    integralTransport n (gaugedCoefficient a χ') start finish =
      phase n (-χ finish) * integralTransport n a start finish * phase n (χ start) := by
  unfold integralTransport
  rw [gauged_integral a χ χ' start finish ha hχ hi, ← phase_add n hn, ← phase_add n hn]
  congr 1
  ring

/-- Actual differential gauge law for a retained state, not just its endpoint. -/
theorem gauged_solution_hasDerivAt (n : Q) (hn : n * n = -1)
    (χ : ℝ → ℝ) (g : ℝ → Q) (a χ' t : ℝ)
    (hχ : HasDerivAt χ χ' t) (hg : HasDerivAt g (-(a • n) * g t) t) :
    HasDerivAt (fun s => phase n (-χ s) * g s)
      (-((a + χ') • n) * (phase n (-χ t) * g t)) t := by
  have h := (phase_comp_hasDerivAt n hn _ _ t hχ.neg).mul hg
  convert h using 1
  simp only [Pi.neg_apply, neg_smul, neg_mul, mul_neg, mul_smul_comm,
    smul_mul_assoc, add_smul]
  have hc : phase n (-χ t) * (n * g t) = n * (phase n (-χ t) * g t) := by
    rw [← mul_assoc, phase_commutes_axis, mul_assoc]
  rw [hc]
  simp only [add_mul, smul_mul_assoc, mul_assoc, neg_add]
  abel

theorem phase_negative_integer_branch (n : Q) (angle : ℝ) (k : ℤ) :
    phase n (-(angle + k * (2 * Real.pi))) = phase n (-angle) := by
  rw [show -(angle + k * (2 * Real.pi)) = -angle + (-k : ℤ) * (2 * Real.pi) by
    push_cast; ring]
  exact phase_add_integer_period n (-angle) (-k)

/-- Both endpoint branches are explicit; their integer periods do not change the transport. -/
theorem gauge_endpoint_branch_independent (n U : Q) (χstart χfinish : ℝ)
    (kstart kfinish : ℤ) :
    phase n (-(χfinish + kfinish * (2 * Real.pi))) * U *
        phase n (χstart + kstart * (2 * Real.pi)) =
      phase n (-χfinish) * U * phase n χstart := by
  rw [phase_negative_integer_branch, phase_add_integer_period]

theorem integer_branch_hasDerivAt (χ : ℝ → ℝ) (χ' t : ℝ)
    (hχ : HasDerivAt χ χ' t) (k : ℤ) :
    HasDerivAt (fun s => χ s + k * (2 * Real.pi)) χ' t :=
  hχ.add_const _

/-- The source north/south convention chi=-phi gives a_S=a_N-phi'. -/
theorem north_south_coefficient (a φ' : ℝ → ℝ) (t : ℝ) :
    gaugedCoefficient a (fun s => -φ' s) t = a t - φ' t := by
  simp [gaugedCoefficient, sub_eq_add_neg]

/-- The source g_NS=phase(n,-phi) fixes the corresponding endpoint signs. -/
theorem north_south_transport (n : Q) (hn : n * n = -1)
    (a φ φ' : ℝ → ℝ) (start finish : ℝ)
    (ha : IntervalIntegrable a MeasureTheory.volume start finish)
    (hφ : ∀ t ∈ Set.uIcc start finish, HasDerivAt φ (φ' t) t)
    (hi : IntervalIntegrable φ' MeasureTheory.volume start finish) :
    integralTransport n (fun t => a t - φ' t) start finish =
      phase n (φ finish) * integralTransport n a start finish * phase n (-φ start) := by
  have h := integralTransport_gauge n hn a (fun t => -φ t) (fun t => -φ' t)
    start finish ha (fun t ht => (hφ t ht).neg) hi.neg
  change integralTransport n (gaugedCoefficient a (fun t => -φ' t)) start finish = _
  simpa only [neg_neg] using h

end
end LinkedTower.GaugeEdges
