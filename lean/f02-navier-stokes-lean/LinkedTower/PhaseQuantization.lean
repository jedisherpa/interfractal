import LinkedTower.GlobalAreaHolonomy

/-!
# Exact signed phase kernel and integer area quantization

The converse of the 4*pi period is derived from the actual quaternion phase
and the real cosine kernel. Equality of signed area phases is not supplied as
an area congruence. Integer chain coefficients are retained in a chronological
product of actual quaternion units; its scalar evaluation is proved.
-/
namespace LinkedTower.PhaseQuantization
open LinkedTower.Hopf LinkedTower.CircleTransport LinkedTower.GlobalAreaHolonomy
noncomputable section

theorem phase_eq_one_iff (n : Q) (hpure : n.re = 0) (t : ℝ) :
    phase n t = 1 ↔ ∃ k : ℤ, t = k * (2 * Real.pi) := by
  constructor
  · intro h
    have hc : Real.cos t = 1 := by
      simpa [phase, hpure] using congrArg (fun q : Q => q.re) h
    obtain ⟨k,hk⟩ := (Real.cos_eq_one_iff t).mp hc
    exact ⟨k,hk.symm⟩
  · rintro ⟨k,hk⟩
    rw [hk]
    have h := phase_add_integer_period n 0 k
    simpa [phase_zero] using h

theorem phase_eq_iff (n : Q) (hpure : n.re = 0) (hunit : Quaternion.normSq n = 1)
    (s t : ℝ) : phase n s = phase n t ↔ ∃ k : ℤ, s-t = k*(2*Real.pi) := by
  have hn := unit_axis_square n hpure hunit
  constructor
  · intro h
    apply (phase_eq_one_iff n hpure (s-t)).mp
    rw [sub_eq_add_neg, phase_add n hn, h, phase_mul_neg n hn]
  · rintro ⟨k,hk⟩
    have hs : s = t+k*(2*Real.pi) := by linarith
    rw [hs, phase_add_integer_period]

theorem areaPhase_eq_one_iff (n : Q) (hpure : n.re = 0) (A : ℝ) :
    areaPhase n A = 1 ↔ ∃ k : ℤ, A = 4 * Real.pi * k := by
  constructor
  · intro h
    obtain ⟨k,hk⟩ := (phase_eq_one_iff n hpure (-A/2)).mp h
    refine ⟨-k, ?_⟩
    push_cast
    linarith
  · rintro ⟨k,rfl⟩
    have h := areaPhase_mod_four_pi n 0 k
    simpa [areaPhase, phase_zero] using h

theorem areaPhase_mul_neg (n : Q) (hn : n*n = -1) (A : ℝ) :
    areaPhase n A * areaPhase n (-A) = 1 := by
  rw [← areaPhase_add n hn, add_neg_cancel]
  simp [areaPhase, phase_zero]

theorem areaPhase_neg_mul (n : Q) (hn : n*n = -1) (A : ℝ) :
    areaPhase n (-A) * areaPhase n A = 1 := by
  rw [← areaPhase_add n hn, neg_add_cancel]
  simp [areaPhase, phase_zero]

/-- Equal actual signed phases are equivalent to an integer 4*pi area difference. -/
theorem areaPhase_eq_iff (n : Q) (hpure : n.re = 0) (hunit : Quaternion.normSq n = 1)
    (A B : ℝ) :
    areaPhase n A = areaPhase n B ↔ ∃ k : ℤ, A-B = 4*Real.pi*k := by
  have hn := unit_axis_square n hpure hunit
  constructor
  · intro h
    apply (areaPhase_eq_one_iff n hpure (A-B)).mp
    rw [sub_eq_add_neg, areaPhase_add n hn, h, areaPhase_mul_neg n hn]
  · rintro ⟨k,hk⟩
    have hA : A = B+4*Real.pi*k := by linarith
    rw [hA, areaPhase_mod_four_pi]

/-- The same converse for the actual quaternion exponential. -/
theorem area_exponential_eq_iff (n : Q) (hpure : n.re = 0) (hunit : Quaternion.normSq n = 1)
    (A B : ℝ) :
    NormedSpace.exp ((-A/2) • n) = NormedSpace.exp ((-B/2) • n) ↔
      ∃ k : ℤ, A-B = 4*Real.pi*k := by
  rw [exp_axis n hpure hunit, exp_axis n hpure hunit]
  exact areaPhase_eq_iff n hpure hunit A B

def areaUnit (n : Q) (hn : n*n = -1) (A : ℝ) : Qˣ := phaseUnit n hn (-A/2)

theorem areaUnit_value (n : Q) (hn : n*n = -1) (A : ℝ) :
    (areaUnit n hn A : Q) = areaPhase n A := rfl

theorem areaUnit_zero (n : Q) (hn : n*n = -1) : areaUnit n hn 0 = 1 := by
  apply Units.ext
  change areaPhase n 0 = 1
  simp [areaPhase, phase_zero]

theorem areaUnit_add (n : Q) (hn : n*n = -1) (A B : ℝ) :
    areaUnit n hn (A+B) = areaUnit n hn A * areaUnit n hn B := by
  apply Units.ext
  exact areaPhase_add n hn A B

def areaAddHom (n : Q) (hn : n*n = -1) : ℝ →+ Additive Qˣ where
  toFun := fun A => Additive.ofMul (areaUnit n hn A)
  map_zero' := areaUnit_zero n hn
  map_add' := areaUnit_add n hn

theorem areaUnit_zpow (n : Q) (hn : n*n = -1) (A : ℝ) (k : ℤ) :
    areaUnit n hn A ^ k = areaUnit n hn ((k : ℝ)*A) := by
  have h := map_zsmul (areaAddHom n hn) k A
  change areaUnit n hn (k • A) = areaUnit n hn A ^ k at h
  simpa only [zsmul_eq_mul] using h.symm

def weightedArea (terms : List (ℤ × ℝ)) : ℝ :=
  (terms.map (fun p => (p.1 : ℝ)*p.2)).sum

/-- Signed coefficients and list order stay in the record. -/
def weightedPhaseProduct (n : Q) (hn : n*n = -1) (terms : List (ℤ × ℝ)) : Q :=
  ↑(LinkedTower.Links.orderedProduct (terms.map (fun p => areaUnit n hn p.2 ^ p.1)))

theorem weightedPhaseProduct_eq (n : Q) (hn : n*n = -1) (terms : List (ℤ × ℝ)) :
    weightedPhaseProduct n hn terms = areaPhase n (weightedArea terms) := by
  induction terms with
  | nil => simp [weightedPhaseProduct, weightedArea, LinkedTower.Links.orderedProduct,
      areaPhase, phase_zero]
  | cons p rest ih =>
    change weightedPhaseProduct n hn rest * (areaUnit n hn p.2 ^ p.1 : Qˣ) =
      areaPhase n ((p.1 : ℝ)*p.2+weightedArea rest)
    rw [areaUnit_zpow, areaUnit_value, ih, ← areaPhase_add n hn, add_comm]

/-- Quantization follows from cancellation of the actual weighted boundary phases. -/
theorem weightedPhaseProduct_eq_one_iff (n : Q) (hpure : n.re = 0)
    (hunit : Quaternion.normSq n = 1) (terms : List (ℤ × ℝ)) :
    weightedPhaseProduct n (unit_axis_square n hpure hunit) terms = 1 ↔
      ∃ k : ℤ, weightedArea terms = 4*Real.pi*k := by
  rw [weightedPhaseProduct_eq, areaPhase_eq_one_iff n hpure]

/-- Two independently derived phase identities at the same signed boundary
imply quantized area difference, without an area-period premise. -/
theorem area_difference_of_common_transport (n H : Q) (hpure : n.re = 0)
    (hunit : Quaternion.normSq n = 1) (A B : ℝ)
    (hA : H = areaPhase n A) (hB : H = areaPhase n B) :
    ∃ k : ℤ, A-B = 4*Real.pi*k :=
  (areaPhase_eq_iff n hpure hunit A B).mp (hA.symm.trans hB)

end
end LinkedTower.PhaseQuantization
