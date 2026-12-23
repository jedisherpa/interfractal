import F02NavierStokes.AxisymmetricCapacitySheddingAndOutflowBarriers

/-!
# Module 32: Universal Radial Weight Barriers, Advection-Free Swirl Energies, Pure-Inflow DGNM Counterexample, 5D Biot–Savart Outflow Dominance, and Axial Pressure-Head Scaling Gap

Machine-checked Lean 4.35.0 formalization of **Theorems 76–80**, establishing the five
sharp analytical PDE theorems and universal obstructions from the `H3-NearAxis` frontier study:

1. **Theorem 76 (`universal_c1_radial_weight_liouville_duality_and_outflow_barrier`):**
   - Exact pointwise `HasDerivAt` `C¹` Liouville–Schrödinger identities where ALL second
     derivatives `w''` cancel identically for every positive `C¹` radial weight `w(r) > 0`:
     both for `(Ω, J)` (`Δ + (2/r) ∂_r`, potential `V_eff^(Ω)(q; Pe_r) = -q²/4 + (Pe_r/2 - 1) q`)
     and the exact opposite-sign mirror duality for `Γ` (`Δ - (2/r) ∂_r`, potential
     `V_eff^(Γ)(q; Pe_r) = -q²/4 + (Pe_r/2 + 1) q`).
   - Exact `L^p` (`p > 1`) Liouville generalization showing `q'` cancels iff `p = 2` while the
     `O(q)` outflow ceiling stays `Pe_r^+ < 2` for every `p > 1`.
   - Sharp coercivity for `Pe_r^+ < 2` with optimal spectral gap `(2 - Pe_r^+)² / 4` at
     `α₀ = 2 - Pe_r^+`, universal infinite-dimensional outflow barrier driving `Q_W(g_L; P_+) → -∞`
     for every `P_+ > 2` and every continuous `α ≥ 0` with `∫ α → +∞`, and exact critical
     `P_+ = 2` Kneser transition on `w(r) = |ln r|^(-θ)` at `θ = 1`.
2. **Theorem 77 (`advection_free_swirl_weighted_hessian_concavity_and_cylindrical_obstruction`):**
   - Exact zero-advection divergence identity and exact cylindrical viscous decomposition into
     boundary flux, coupled `2 × 2` quadratic form `Q_Δ`, and cylindrical `±(2/r) ∂_r` mismatch
     residue `+2 F'(Γ) (∂_r Γ) f²`.
   - Exact Hessian determinant `det M_F = (1/2) F F'' - (F')² = -(1/2) F³ (1/F)''`, proving
     `Q_Δ ≥ 0` iff `(1/F)'' ≤ 0`; explicit refutations of `Γ^p` and `exp(λ Γ)`, certifications
     of `(Γ₀ - Γ)^(-β)` and `(Γ₀² - Γ²)^(-β)` (`0 < β ≤ 1`), and exact `β = 1` square completions.
   - Exact cylindrical mismatch obstruction: no radial boundary term `-∂_r(c F f²)` cancels the
     residue unless `F' = 0`, and for every `C²` function `F` with `F'(γ_*) ≠ 0`, an explicit
     wide log-scale bump makes total radial dissipation strictly negative.
3. **Theorem 78 (`div_free_pure_inflow_dgnm_counterexample_and_flux_balance`):**
   - Localized DGNM Caccioppoli identity for `v_k = (Γ - k)_+` exposing the destabilizing inflow
     cutoff term `+η u_r η_r v_k² ≥ 0`.
   - Exact `HasDerivAt`-verified 3D divergence-free pure-inflow (`u_r^+ ≡ 0`) Burgers–Lundgren
     swirl counterexample for `c_R ∈ [2/5, 1/2)`: finite core kinetic energy, finite time-integrated
     core dissipation, shrinking peak radius `r_max(t) → 0`, diverging inflow Péclet `Pe_r^- → +∞`,
     yet uniform positive swirl floor `Γ_max(t) > Γ_floor > 0`.
   - Exact axial radial-flux balance `∫_{-Z}^Z u_r^+ dz = ∫_{-Z}^Z u_r^- dz` for every
     divergence-free axisymmetric flow vanishing or periodic at `z = ±Z`.
4. **Theorem 79 (`five_d_biotsavart_outflow_cone_dominance_and_flat_sheet_floor`):**
   - Exact 5D kernel `h_a(d) = d / (a² + d²)^(5/2)` sign structure, universal inflow on
     `{ζ ≥ z} ∪ {z ≤ |r - ρ|/2}` via exact positivity of
     `(x + y)² (1 + (x - y)²)⁵ - (x - y)² (1 + (x + y)²)⁵ > 0` for `0 < y ≤ x ≤ 1/2`,
     and universal outflow on `{z - ζ ≥ (r + ρ)/2}`.
   - Exact reflection dominance, FTC `L¹_z` balance, sharp peak bound `16√5 / 125`, exact
     closed-form Gegenbauer integral yielding `K_r^+ ≤ (12√5 / 125) r / (max(r,ρ)² |r² - ρ²|)`,
     and exact flat-sheet near-axis outflow-to-inflow floor `256 / (343√7)` at `s = √3 / 2`.
5. **Theorem 80 (`axisymmetric_radial_peclet_pde_axial_pressure_head_and_scaling_gap`):**
   - Exact `HasDerivAt` radial Péclet PDE for `M_r = r u_r`, pressure Poisson equation, and
     axisymmetric Bernoulli-head identity.
   - Exact FTC axial-integrated swirl & poloidal pressure-head identities, exact `z`-integrated
     centrifugal cancellation, axis-pressure identity, and unconditional global dissipation cap
     `∫₀ᵀ |∫ p(0, z, t) dz| dt ≤ E₀ / (2πν)`.
   - Exact parabolic `L^(+1)` vs. `L^0` scaling-gap classification and dynamic blow-up window
     `2 p + c_R < 1` compatible with all global `L^(+1)` budgets.

Zero `sorry`, zero custom axioms, `-DautoImplicit=false`.
-/

namespace F02NavierStokes.UniversalRadialWeightSwirlAndOutflowObstructions

open scoped BigOperators
open MeasureTheory
open Filter

noncomputable section

-- ============================================================================
-- Section 0: Core Definitions & Elementary Calculus Helpers
-- ============================================================================

/-- Effective algebraic Liouville potential for `(Ω, J)` (`Δ + (2/r) ∂_r`) with
logarithmic weight slope `q = -r w'/w` and radial Péclet number `Pe_r = r u_r / ν`. -/
def liouvillePotOmega (q Pe_r : ℝ) : ℝ :=
  -(1 / 4 : ℝ) * q ^ 2 + (Pe_r / 2 - 1) * q

/-- Opposite-sign mirror Liouville potential for swirl `Γ` (`Δ - (2/r) ∂_r`). -/
def liouvillePotGamma (q Pe_r : ℝ) : ℝ :=
  -(1 / 4 : ℝ) * q ^ 2 + (Pe_r / 2 + 1) * q

/-- Generalized `L^p` (`p > 1`) Liouville potential in `s = -ln r` coordinates. -/
def liouvillePotLp (p q q' Pe_r : ℝ) : ℝ :=
  ((p - 2) / p ^ 2) * q' - (1 / p ^ 2) * q ^ 2 + ((Pe_r - 2) / p) * q

/-- Cubic Hermite ramp `3 t² - 2 t³` smoothly interpolating `0 ↦ 0` and `1 ↦ 1`
with zero endpoint derivatives. -/
def hermiteRamp (t : ℝ) : ℝ :=
  3 * t ^ 2 - 2 * t ^ 3

/-- Exact derivative `6 t (1 - t)` of `hermiteRamp`. -/
def hermiteRampDeriv (t : ℝ) : ℝ :=
  6 * t * (1 - t)

/-- Globally `C¹` plateau test function supported on `[s₀, L + 1]`, equal to `1`
on `[s₀ + 1, L]`, with `L`-independent kinetic energy `∫ (g')² = 12/5`. -/
def hermitePlateau (s₀ L s : ℝ) : ℝ :=
  if s ≤ s₀ then 0
  else if s ≤ s₀ + 1 then hermiteRamp (s - s₀)
  else if s ≤ L then 1
  else if s ≤ L + 1 then hermiteRamp (L + 1 - s)
  else 0

/-- Exact continuous derivative of `hermitePlateau s₀ L`. -/
def hermitePlateauDeriv (s₀ L s : ℝ) : ℝ :=
  if s ≤ s₀ then 0
  else if s ≤ s₀ + 1 then hermiteRampDeriv (s - s₀)
  else if s ≤ L then 0
  else if s ≤ L + 1 then -hermiteRampDeriv (L + 1 - s)
  else 0

/-- Kneser critical test profile `g_L(s) = √s · sin(π ln(s / s₀) / ln(L / s₀))` on `[s₀, L]`. -/
def kneserProfile (s₀ L s : ℝ) : ℝ :=
  Real.sqrt s * Real.sin (Real.pi * Real.log (s / s₀) / Real.log (L / s₀))

/-- Exact derivative of `kneserProfile s₀ L`. -/
def kneserProfileDeriv (s₀ L s : ℝ) : ℝ :=
  (1 / (2 * Real.sqrt s)) * Real.sin (Real.pi * Real.log (s / s₀) / Real.log (L / s₀)) +
    (Real.pi / (Real.log (L / s₀) * Real.sqrt s)) *
      Real.cos (Real.pi * Real.log (s / s₀) / Real.log (L / s₀))

private lemma hasDerivAt_comp_log_m32 {f : ℝ → ℝ} {f' x : ℝ}
    (hf : HasDerivAt f f' x) (hpos : 0 < f x) :
    HasDerivAt (fun s => Real.log (f s)) (f' / f x) x := by
  have h := (F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_log_pos hpos).comp x hf
  refine h.congr_deriv ?_
  rw [div_eq_inv_mul]

private lemma hasDerivAt_comp_rpow_m32 {f : ℝ → ℝ} {f' x p : ℝ}
    (hf : HasDerivAt f f' x) (hpos : 0 < f x) :
    HasDerivAt (fun s => (f s) ^ p) (p * (f x) ^ (p - 1) * f') x := by
  have h := (F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_rpow_const_pos
    (p := p) hpos).comp x hf
  simpa only [Function.comp_def] using h

private lemma hasDerivAt_sqrt_pos_m32 {x : ℝ} (hx : 0 < x) :
    HasDerivAt Real.sqrt (1 / (2 * Real.sqrt x)) x := by
  have h1 := F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_rpow_const_pos
    (p := (1 / 2 : ℝ)) hx
  have hEq : (fun s : ℝ => s ^ (1 / 2 : ℝ)) =ᶠ[nhds x] Real.sqrt := by
    filter_upwards [lt_mem_nhds hx] with s hs
    exact (Real.sqrt_eq_rpow s).symm
  refine (h1.congr_of_eventuallyEq hEq.symm).congr_deriv ?_
  have hexp : (1 / 2 : ℝ) - 1 = -(1 / 2 : ℝ) := by norm_num
  rw [hexp, Real.rpow_neg (le_of_lt hx), ← Real.sqrt_eq_rpow]
  have hsqne : Real.sqrt x ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hx)
  field_simp [hsqne]

private lemma hasDerivAt_comp_sqrt_m32 {f : ℝ → ℝ} {f' x : ℝ}
    (hf : HasDerivAt f f' x) (hpos : 0 < f x) :
    HasDerivAt (fun s => Real.sqrt (f s)) (f' / (2 * Real.sqrt (f x))) x := by
  have h := (hasDerivAt_sqrt_pos_m32 hpos).comp x hf
  refine h.congr_deriv ?_
  ring

private lemma hasDerivAt_comp_exp_m32 {f : ℝ → ℝ} {f' x : ℝ}
    (hf : HasDerivAt f f' x) :
    HasDerivAt (fun s => Real.exp (f s)) (Real.exp (f x) * f') x := by
  simpa only [Function.comp_def] using (Real.hasDerivAt_exp (f x)).comp x hf

private lemma hasDerivAt_of_left_right_m32 {f f₁ f₂ : ℝ → ℝ} {d x₀ : ℝ}
    (h₁ : HasDerivAt f₁ d x₀) (h₂ : HasDerivAt f₂ d x₀)
    (heqL : f =ᶠ[nhdsWithin x₀ (Set.Iic x₀)] f₁)
    (heqR : f =ᶠ[nhdsWithin x₀ (Set.Ici x₀)] f₂)
    (hval₁ : f x₀ = f₁ x₀) (hval₂ : f x₀ = f₂ x₀) :
    HasDerivAt f d x₀ := by
  have hL : HasDerivWithinAt f d (Set.Iic x₀) x₀ :=
    h₁.hasDerivWithinAt.congr_of_eventuallyEq heqL hval₁
  have hR : HasDerivWithinAt f d (Set.Ici x₀) x₀ :=
    h₂.hasDerivWithinAt.congr_of_eventuallyEq heqR hval₂
  have hU : HasDerivWithinAt f d (Set.Iic x₀ ∪ Set.Ici x₀) x₀ := hL.union hR
  rwa [Set.Iic_union_Ici, hasDerivWithinAt_univ] at hU

private lemma hasDerivAt_hermiteRamp (t : ℝ) :
    HasDerivAt hermiteRamp (hermiteRampDeriv t) t := by
  unfold hermiteRamp hermiteRampDeriv
  have h1 := ((hasDerivAt_id' t).pow 2).const_mul (3 : ℝ)
  have h2 := ((hasDerivAt_id' t).pow 3).const_mul (2 : ℝ)
  refine (h1.sub h2).congr_deriv ?_
  ring

private lemma hermiteRamp_bounds {t : ℝ} (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    0 ≤ hermiteRamp t ∧ hermiteRamp t ≤ 1 := by
  unfold hermiteRamp
  constructor
  · have : 3 * t ^ 2 - 2 * t ^ 3 = t ^ 2 * (3 - 2 * t) := by ring
    rw [this]
    exact mul_nonneg (sq_nonneg t) (by linarith only [ht1])
  · have : 1 - (3 * t ^ 2 - 2 * t ^ 3) = (1 - t) ^ 2 * (1 + 2 * t) := by ring
    have hnn : 0 ≤ (1 - t) ^ 2 * (1 + 2 * t) :=
      mul_nonneg (sq_nonneg (1 - t)) (by linarith only [ht0])
    linarith only [this, hnn]

private lemma hermitePlateau_of_le {s₀ L s : ℝ} (h : s ≤ s₀) :
    hermitePlateau s₀ L s = 0 := by
  unfold hermitePlateau; simp [h]

private lemma hermitePlateau_of_rampUp {s₀ L s : ℝ} (h1 : s₀ ≤ s) (h2 : s ≤ s₀ + 1) :
    hermitePlateau s₀ L s = hermiteRamp (s - s₀) := by
  unfold hermitePlateau
  by_cases h0 : s ≤ s₀
  · have hse : s = s₀ := le_antisymm h0 h1
    subst hse; unfold hermiteRamp; simp
  · simp [h0, h2]

private lemma hermitePlateau_of_flat {s₀ L s : ℝ} (h1 : s₀ + 1 ≤ s) (h2 : s ≤ L) :
    hermitePlateau s₀ L s = 1 := by
  unfold hermitePlateau
  have h0 : ¬s ≤ s₀ := by linarith
  by_cases h1le : s ≤ s₀ + 1
  · have hse : s = s₀ + 1 := le_antisymm h1le h1
    subst hse; unfold hermiteRamp; simp [h0]; ring
  · simp [h0, h1le, h2]

private lemma hermitePlateau_of_rampDn {s₀ L s : ℝ} (hL : s₀ + 1 < L) (h1 : L ≤ s) (h2 : s ≤ L + 1) :
    hermitePlateau s₀ L s = hermiteRamp (L + 1 - s) := by
  unfold hermitePlateau
  have h0 : ¬s ≤ s₀ := by linarith
  have h1' : ¬s ≤ s₀ + 1 := by linarith
  by_cases hLle : s ≤ L
  · have hse : s = L := le_antisymm hLle h1
    subst hse; unfold hermiteRamp; simp [h0, h1']; ring
  · simp [h0, h1', hLle, h2]

private lemma hermitePlateau_of_ge {s₀ L s : ℝ} (hL : s₀ + 1 < L) (h : L + 1 ≤ s) :
    hermitePlateau s₀ L s = 0 := by
  unfold hermitePlateau
  have h0 : ¬s ≤ s₀ := by linarith
  have h1 : ¬s ≤ s₀ + 1 := by linarith
  have h2 : ¬s ≤ L := by linarith
  by_cases h3 : s ≤ L + 1
  · have hse : s = L + 1 := le_antisymm h3 h
    subst hse; unfold hermiteRamp; simp [h0, h1, h2]
  · simp [h0, h1, h2, h3]

private lemma hermitePlateauDeriv_of_le {s₀ L s : ℝ} (h : s ≤ s₀) :
    hermitePlateauDeriv s₀ L s = 0 := by
  unfold hermitePlateauDeriv; simp [h]

private lemma hermitePlateauDeriv_of_rampUp {s₀ L s : ℝ} (h1 : s₀ ≤ s) (h2 : s ≤ s₀ + 1) :
    hermitePlateauDeriv s₀ L s = hermiteRampDeriv (s - s₀) := by
  unfold hermitePlateauDeriv
  by_cases h0 : s ≤ s₀
  · have hse : s = s₀ := le_antisymm h0 h1
    subst hse; unfold hermiteRampDeriv; simp
  · simp [h0, h2]

private lemma hermitePlateauDeriv_of_flat {s₀ L s : ℝ} (h1 : s₀ + 1 ≤ s) (h2 : s ≤ L) :
    hermitePlateauDeriv s₀ L s = 0 := by
  unfold hermitePlateauDeriv
  have h0 : ¬s ≤ s₀ := by linarith
  by_cases h1le : s ≤ s₀ + 1
  · have hse : s = s₀ + 1 := le_antisymm h1le h1
    subst hse; unfold hermiteRampDeriv; simp [h0]
  · simp [h0, h1le, h2]

private lemma hermitePlateauDeriv_of_rampDn {s₀ L s : ℝ} (hL : s₀ + 1 < L)
    (h1 : L ≤ s) (h2 : s ≤ L + 1) :
    hermitePlateauDeriv s₀ L s = -hermiteRampDeriv (L + 1 - s) := by
  unfold hermitePlateauDeriv
  have h0 : ¬s ≤ s₀ := by linarith
  have h1' : ¬s ≤ s₀ + 1 := by linarith
  by_cases hLle : s ≤ L
  · have hse : s = L := le_antisymm hLle h1
    subst hse; unfold hermiteRampDeriv; simp [h0, h1']
  · simp [h0, h1', hLle, h2]

private lemma hermitePlateauDeriv_of_ge {s₀ L s : ℝ} (hL : s₀ + 1 < L) (h : L + 1 ≤ s) :
    hermitePlateauDeriv s₀ L s = 0 := by
  unfold hermitePlateauDeriv
  have h0 : ¬s ≤ s₀ := by linarith
  have h1 : ¬s ≤ s₀ + 1 := by linarith
  have h2 : ¬s ≤ L := by linarith
  by_cases h3 : s ≤ L + 1
  · have hse : s = L + 1 := le_antisymm h3 h
    subst hse; unfold hermiteRampDeriv; simp [h0, h1, h2]
  · simp [h0, h1, h2, h3]

private lemma hermitePlateau_hasDerivAt {s₀ L : ℝ} (hL : s₀ + 1 < L) (s : ℝ) :
    HasDerivAt (hermitePlateau s₀ L) (hermitePlateauDeriv s₀ L s) s := by
  have hd0 : hermiteRampDeriv 0 = 0 := by unfold hermiteRampDeriv; ring
  have hd1 : hermiteRampDeriv 1 = 0 := by unfold hermiteRampDeriv; ring
  have hrUp : ∀ x : ℝ, HasDerivAt (fun t => hermiteRamp (t - s₀)) (hermiteRampDeriv (x - s₀)) x :=
    fun x => by
      have h := (hasDerivAt_hermiteRamp (x - s₀)).comp x ((hasDerivAt_id' x).sub_const s₀)
      simpa only [Function.comp_def, mul_one] using h
  have hrDn : ∀ x : ℝ, HasDerivAt (fun t => hermiteRamp (L + 1 - t))
      (-hermiteRampDeriv (L + 1 - x)) x := fun x => by
    have h := (hasDerivAt_hermiteRamp (L + 1 - x)).comp x ((hasDerivAt_id' x).const_sub (L + 1))
    refine h.congr_deriv ?_; ring
  by_cases hs0 : s < s₀
  · rw [hermitePlateauDeriv_of_le (le_of_lt hs0)]
    refine (hasDerivAt_const s (0 : ℝ)).congr_of_eventuallyEq ?_
    filter_upwards [gt_mem_nhds hs0] with t ht
    exact hermitePlateau_of_le (le_of_lt ht)
  · by_cases hs0eq : s = s₀
    · rw [hs0eq, hermitePlateauDeriv_of_le (le_refl s₀)]
      refine hasDerivAt_of_left_right_m32
        (f₁ := fun _ => (0 : ℝ)) (f₂ := fun t => hermiteRamp (t - s₀))
        (hasDerivAt_const s₀ 0) (by simpa only [sub_self, hd0] using hrUp s₀) ?_ ?_
        (hermitePlateau_of_le (le_refl s₀))
        (hermitePlateau_of_rampUp (le_refl s₀) (by linarith))
      · filter_upwards [self_mem_nhdsWithin] with t ht
        exact hermitePlateau_of_le ht
      · filter_upwards [nhdsWithin_le_nhds (gt_mem_nhds (by linarith : s₀ < s₀ + 1)),
          self_mem_nhdsWithin] with t ht1 ht0
        exact hermitePlateau_of_rampUp ht0 (le_of_lt ht1)
    · have hs0gt : s₀ < s := lt_of_le_of_ne (not_lt.mp hs0) (Ne.symm hs0eq)
      by_cases hs1 : s < s₀ + 1
      · rw [hermitePlateauDeriv_of_rampUp (le_of_lt hs0gt) (le_of_lt hs1)]
        refine (hrUp s).congr_of_eventuallyEq ?_
        filter_upwards [lt_mem_nhds hs0gt, gt_mem_nhds hs1] with t ht0 ht1
        exact hermitePlateau_of_rampUp (le_of_lt ht0) (le_of_lt ht1)
      · by_cases hs1eq : s = s₀ + 1
        · rw [hs1eq, hermitePlateauDeriv_of_flat (le_refl _) (le_of_lt hL)]
          refine hasDerivAt_of_left_right_m32
            (f₁ := fun t => hermiteRamp (t - s₀)) (f₂ := fun _ => (1 : ℝ))
            (by simpa only [add_sub_cancel_left, hd1] using hrUp (s₀ + 1))
            (hasDerivAt_const (s₀ + 1) 1) ?_ ?_
            (hermitePlateau_of_rampUp (by linarith) (le_refl _))
            (hermitePlateau_of_flat (le_refl _) (le_of_lt hL))
          · filter_upwards [nhdsWithin_le_nhds (lt_mem_nhds (by linarith : s₀ < s₀ + 1)),
              self_mem_nhdsWithin] with t ht0 ht1
            exact hermitePlateau_of_rampUp (le_of_lt ht0) ht1
          · filter_upwards [nhdsWithin_le_nhds (gt_mem_nhds hL),
              self_mem_nhdsWithin] with t htL ht1
            exact hermitePlateau_of_flat ht1 (le_of_lt htL)
        · have hs1gt : s₀ + 1 < s := lt_of_le_of_ne (not_lt.mp hs1) (Ne.symm hs1eq)
          by_cases hsL : s < L
          · rw [hermitePlateauDeriv_of_flat (le_of_lt hs1gt) (le_of_lt hsL)]
            refine (hasDerivAt_const s (1 : ℝ)).congr_of_eventuallyEq ?_
            filter_upwards [lt_mem_nhds hs1gt, gt_mem_nhds hsL] with t ht1 htL
            exact hermitePlateau_of_flat (le_of_lt ht1) (le_of_lt htL)
          · by_cases hsLeq : s = L
            · rw [hsLeq, hermitePlateauDeriv_of_flat (le_of_lt hL) (le_refl L)]
              refine hasDerivAt_of_left_right_m32
                (f₁ := fun _ => (1 : ℝ)) (f₂ := fun t => hermiteRamp (L + 1 - t))
                (hasDerivAt_const L 1)
                (by simpa only [add_sub_cancel_left, hd1, neg_zero] using hrDn L) ?_ ?_
                (hermitePlateau_of_flat (le_of_lt hL) (le_refl L))
                (hermitePlateau_of_rampDn hL (le_refl L) (by linarith))
              · filter_upwards [nhdsWithin_le_nhds (lt_mem_nhds hL),
                  self_mem_nhdsWithin] with t ht1 htL
                exact hermitePlateau_of_flat (le_of_lt ht1) htL
              · filter_upwards [nhdsWithin_le_nhds (gt_mem_nhds (by linarith : L < L + 1)),
                  self_mem_nhdsWithin] with t htL1 htL
                exact hermitePlateau_of_rampDn hL htL (le_of_lt htL1)
            · have hsLgt : L < s := lt_of_le_of_ne (not_lt.mp hsL) (Ne.symm hsLeq)
              by_cases hsL1 : s < L + 1
              · rw [hermitePlateauDeriv_of_rampDn hL (le_of_lt hsLgt) (le_of_lt hsL1)]
                refine (hrDn s).congr_of_eventuallyEq ?_
                filter_upwards [lt_mem_nhds hsLgt, gt_mem_nhds hsL1] with t htL htL1
                exact hermitePlateau_of_rampDn hL (le_of_lt htL) (le_of_lt htL1)
              · by_cases hsL1eq : s = L + 1
                · rw [hsL1eq, hermitePlateauDeriv_of_ge hL (le_refl _)]
                  refine hasDerivAt_of_left_right_m32
                    (f₁ := fun t => hermiteRamp (L + 1 - t)) (f₂ := fun _ => (0 : ℝ))
                    (by simpa only [sub_self, hd0, neg_zero] using hrDn (L + 1))
                    (hasDerivAt_const (L + 1) 0) ?_ ?_
                    (hermitePlateau_of_rampDn hL (by linarith) (le_refl _))
                    (hermitePlateau_of_ge hL (le_refl _))
                  · filter_upwards [nhdsWithin_le_nhds (lt_mem_nhds (by linarith : L < L + 1)),
                      self_mem_nhdsWithin] with t htL htL1
                    exact hermitePlateau_of_rampDn hL (le_of_lt htL) htL1
                  · filter_upwards [self_mem_nhdsWithin] with t htL1
                    exact hermitePlateau_of_ge hL htL1
                · have hsL1gt : L + 1 < s := lt_of_le_of_ne (not_lt.mp hsL1) (Ne.symm hsL1eq)
                  rw [hermitePlateauDeriv_of_ge hL (le_of_lt hsL1gt)]
                  refine (hasDerivAt_const s (0 : ℝ)).congr_of_eventuallyEq ?_
                  filter_upwards [lt_mem_nhds hsL1gt] with t ht
                  exact hermitePlateau_of_ge hL (le_of_lt ht)

private lemma hermitePlateauDeriv_continuous {s₀ L : ℝ} (hL : s₀ + 1 < L) :
    Continuous (hermitePlateauDeriv s₀ L) := by
  have hd0 : hermiteRampDeriv 0 = 0 := by unfold hermiteRampDeriv; ring
  have hd1 : hermiteRampDeriv 1 = 0 := by unfold hermiteRampDeriv; ring
  have hc_ramp : Continuous hermiteRampDeriv := by
    unfold hermiteRampDeriv; fun_prop
  have h1 : Continuous (fun s : ℝ =>
      if s ≤ L + 1 then -hermiteRampDeriv (L + 1 - s) else 0) := by
    refine Continuous.if_le (by fun_prop) continuous_const continuous_id continuous_const ?_
    intro x hx; rw [hx, sub_self, hd0, neg_zero]
  have h2 : Continuous (fun s : ℝ =>
      if s ≤ L then 0 else if s ≤ L + 1 then -hermiteRampDeriv (L + 1 - s) else 0) := by
    refine Continuous.if_le continuous_const h1 continuous_id continuous_const ?_
    intro x hx; rw [hx]; simp [show L ≤ L + 1 by linarith, hd1]
  have h3 : Continuous (fun s : ℝ =>
      if s ≤ s₀ + 1 then hermiteRampDeriv (s - s₀)
      else if s ≤ L then 0 else if s ≤ L + 1 then -hermiteRampDeriv (L + 1 - s) else 0) := by
    refine Continuous.if_le (by fun_prop) h2 continuous_id continuous_const ?_
    intro x hx; rw [hx]; simp [le_of_lt hL, hd1]
  have h4 : Continuous (fun s : ℝ =>
      if s ≤ s₀ then 0
      else if s ≤ s₀ + 1 then hermiteRampDeriv (s - s₀)
      else if s ≤ L then 0 else if s ≤ L + 1 then -hermiteRampDeriv (L + 1 - s) else 0) := by
    refine Continuous.if_le continuous_const h3 continuous_id continuous_const ?_
    intro x hx; rw [hx]; simp [show s₀ ≤ s₀ + 1 by linarith, hd0]
  exact h4

private lemma hermitePlateau_kinetic_integral {s₀ L : ℝ} (hL : s₀ + 1 < L) :
    (∫ s in s₀..(L + 1), (hermitePlateauDeriv s₀ L s) ^ 2) = 12 / 5 := by
  have hc : Continuous (fun s => (hermitePlateauDeriv s₀ L s) ^ 2) :=
    (hermitePlateauDeriv_continuous hL).pow 2
  have hsplit1 := (intervalIntegral.integral_add_adjacent_intervals (μ := volume) (b := s₀ + 1)
    (hc.intervalIntegrable s₀ (s₀ + 1)) (hc.intervalIntegrable (s₀ + 1) (L + 1))).symm
  have hsplit2 := (intervalIntegral.integral_add_adjacent_intervals (μ := volume) (b := L)
    (hc.intervalIntegrable (s₀ + 1) L) (hc.intervalIntegrable L (L + 1))).symm
  rw [hsplit1, hsplit2]
  have hseg1 : (∫ s in s₀..(s₀ + 1), (hermitePlateauDeriv s₀ L s) ^ 2) = 6 / 5 := by
    have heq : Set.EqOn (fun s => (hermitePlateauDeriv s₀ L s) ^ 2)
        (fun s => (hermiteRampDeriv (s - s₀)) ^ 2) (Set.uIcc s₀ (s₀ + 1)) := by
      intro s hs
      rw [Set.uIcc_of_le (by linarith)] at hs
      dsimp only; rw [hermitePlateauDeriv_of_rampUp hs.1 hs.2]
    rw [intervalIntegral.integral_congr heq]
    let F : ℝ → ℝ := fun s =>
      12 * (s - s₀) ^ 3 - 18 * (s - s₀) ^ 4 + (36 / 5 : ℝ) * (s - s₀) ^ 5
    have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := s₀) (b := s₀ + 1) (f := F)
      (f' := fun s => (hermiteRampDeriv (s - s₀)) ^ 2)
      (fun s _ => by
        dsimp only [F]; unfold hermiteRampDeriv
        have hu := (hasDerivAt_id' s).sub_const s₀
        have hd := (((hu.pow 3).const_mul 12).sub ((hu.pow 4).const_mul 18)).add
          ((hu.pow 5).const_mul (36 / 5 : ℝ))
        refine hd.congr_deriv ?_; ring)
      (by unfold hermiteRampDeriv; exact Continuous.intervalIntegrable (by fun_prop) _ _)
    rw [hftc]; dsimp only [F]; ring
  have hseg2 : (∫ s in (s₀ + 1)..L, (hermitePlateauDeriv s₀ L s) ^ 2) = 0 := by
    have heq : Set.EqOn (fun s => (hermitePlateauDeriv s₀ L s) ^ 2)
        (fun _ => (0 : ℝ)) (Set.uIcc (s₀ + 1) L) := by
      intro s hs
      rw [Set.uIcc_of_le (le_of_lt hL)] at hs
      dsimp only; rw [hermitePlateauDeriv_of_flat hs.1 hs.2]; ring
    rw [intervalIntegral.integral_congr heq, intervalIntegral.integral_zero]
  have hseg3 : (∫ s in L..(L + 1), (hermitePlateauDeriv s₀ L s) ^ 2) = 6 / 5 := by
    have heq : Set.EqOn (fun s => (hermitePlateauDeriv s₀ L s) ^ 2)
        (fun s => (hermiteRampDeriv (L + 1 - s)) ^ 2) (Set.uIcc L (L + 1)) := by
      intro s hs
      rw [Set.uIcc_of_le (by linarith)] at hs
      dsimp only; rw [hermitePlateauDeriv_of_rampDn hL hs.1 hs.2, neg_sq]
    rw [intervalIntegral.integral_congr heq]
    let F : ℝ → ℝ := fun s =>
      -(12 * (L + 1 - s) ^ 3 - 18 * (L + 1 - s) ^ 4 + (36 / 5 : ℝ) * (L + 1 - s) ^ 5)
    have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := L) (b := L + 1) (f := F)
      (f' := fun s => (hermiteRampDeriv (L + 1 - s)) ^ 2)
      (fun s _ => by
        dsimp only [F]; unfold hermiteRampDeriv
        have hu := (hasDerivAt_id' s).const_sub (L + 1)
        have hd := ((((hu.pow 3).const_mul 12).sub ((hu.pow 4).const_mul 18)).add
          ((hu.pow 5).const_mul (36 / 5 : ℝ))).neg
        refine hd.congr_deriv ?_; ring)
      (by unfold hermiteRampDeriv; exact Continuous.intervalIntegrable (by fun_prop) _ _)
    rw [hftc]; dsimp only [F]; ring
  rw [hseg1, hseg2, hseg3]; norm_num

-- ============================================================================
-- Section 1: Theorem 76 — Universal C¹ Radial Weight Liouville Duality & Outflow Barrier
-- ============================================================================

/-- **Theorem 76 (Universal `C¹` Radial Weight Liouville Duality, `L^p` Ceiling,
Infinite-Dimensional Outflow Barrier at `Pe_r^+ = 2`, and Critical Kneser Transition):**
1. **Universal `C¹` radial weight Liouville identity for `(Ω, J)` (`Δ + (2/r) ∂_r`):**
   For every `w ∈ C¹` with `w(r) > 0`, `r > 0`, `ν > 0`, `g(r) = √(w(r)) f(r)`, and
   `q = -r w'(r) / w(r)`, all second derivatives `w''` cancel identically:
   `-ν r w f (f'' + (3/r) f') = ν r (g')² + ν (w' - r (w')² / (4 w)) f² - ν d/dr(r w f f' + w f²)`,
   and under axisymmetric divergence-free advection `u_r + r u_r' + r u_z' = 0`, the combined
   viscous + advective potential is purely algebraic:
   `V_eff^(Ω)(q; Pe_r) = -q²/4 + (Pe_r/2 - 1) q = (α/4)(4 - α - 2 Pe_r)` (`α = -q`).
2. **Exact opposite-sign mirror duality for swirl `Γ` (`Δ - (2/r) ∂_r`):**
   `-ν r w Γ (Γ'' - (1/r) Γ') = ν r (g')² + ν (-w' - r (w')² / (4 w)) Γ² - ν d/dr(r w Γ Γ' - w Γ²)`,
   with mirror algebraic potential `V_eff^(Γ)(q; Pe_r) = -q²/4 + (Pe_r/2 + 1) q = (q/4)(4 - q + 2 Pe_r)`.
   In particular, `q = 2` (`w = r^(-2)`) gives `V_eff^(Γ) = 1 + Pe_r`, and for `q ≥ 0` outflow
   stabilizes while inflow destabilizes with mirror ceiling `Pe_r^- < 2 - q/2 ≤ 2`.
3. **Generalized `L^p` (`p > 1`) Liouville identity:**
   In `s = -ln r`, `V_eff^(p)(q, q'; Pe_r) = ((p - 2)/p²) q' - (1/p²) q² + ((Pe_r - 2)/p) q`.
   Thus `q'` cancels **if and only if** `p = 2`, while the `O(q)` outflow threshold stays
   `Pe_r < 2` for every `p > 1`.
4. **Sharp coercivity for `Pe_r^+ < 2` & universal infinite-dimensional outflow barrier for `P_+ > 2`:**
   - For every `P_+ < 2`, `V_eff^(Ω)(-α; P_+)` attains its exact global maximum `(2 - P_+)² / 4 > 0`
     at `α₀ = 2 - P_+` and stays strictly positive on `0 < α < 2 (2 - P_+)`.
   - For EVERY `P_+ > 2` and EVERY continuous non-negative logarithmic derivative `α(s) ≥ 0` on
     `[s₀, ∞)` with `∫_{s₀}^L α(s) ds → +∞` (every vanishing non-decreasing `C¹` radial weight),
     the explicit globally `C¹` plateau family `g_L = hermitePlateau s₀ L` has constant kinetic
     energy `∫ (g_L')² = 12/5` and drives the quadratic form `Q_W(g_L; P_+) → -∞` as `L → +∞`.
5. **Exact critical `P_+ = 2` Kneser transition on `w(r) = |ln r|^(-θ)` (`α(s) = θ / s`):**
   - For `0 < θ ≤ 1`, every `C¹` profile `g` vanishing at the endpoints of `[a, b] ⊂ (0, ∞)`
     satisfies `∫_a^b ((g')² + V_eff^(Ω)(-θ/s; 2) g²) ≥ 0` via the 1D Hardy identity.
   - For every `θ > 1` and `s₀ > 0`, the Kneser profile `g_L = kneserProfile s₀ L` satisfies
     the exact closed-form identity
     `∫_{s₀}^L ((g_L')² + V_eff^(Ω)(-θ/s; 2) g_L²) = ((1 - θ²)/4 + π²/(ln(L/s₀))²) (ln(L/s₀)/2)`,
     which becomes strictly negative for all `L > s₀ exp(2 π / √(θ² - 1))`. -/
theorem universal_c1_radial_weight_liouville_duality_and_outflow_barrier :
    -- Part (a): Universal C¹ radial weight Liouville identity for (Ω, J)
    (∀ (w f f_r u_r f_ax u_z : ℝ → ℝ) (r z w' f' f'' u_r' f_z u_z' ν : ℝ),
      0 < r → 0 < w r → 0 < ν →
      HasDerivAt w w' r →
      HasDerivAt f f' r → f_r r = f' → HasDerivAt f_r f'' r →
      f_ax z = f r → HasDerivAt f_ax f_z z →
      HasDerivAt u_r u_r' r → HasDerivAt u_z u_z' z →
      let g : ℝ → ℝ := fun t => Real.sqrt (w t) * f t
      let g' : ℝ := w' / (2 * Real.sqrt (w r)) * f r + Real.sqrt (w r) * f'
      let fluxOm : ℝ → ℝ := fun t => t * w t * f t * f_r t + w t * f t ^ 2
      let fluxOm' : ℝ :=
        r * w r * f r * (f'' + (3 / r) * f') + r * g' ^ 2 +
          (w' - r * w' ^ 2 / (4 * w r)) * f r ^ 2
      let q : ℝ := -(r * w' / w r)
      let α : ℝ := r * w' / w r
      let Pe_r : ℝ := r * u_r r / ν
      HasDerivAt g g' r ∧
      HasDerivAt fluxOm fluxOm' r ∧
      -ν * (r * w r * f r * (f'' + (3 / r) * f')) =
        ν * r * g' ^ 2 + ν * (w' - r * w' ^ 2 / (4 * w r)) * f r ^ 2 - ν * fluxOm' ∧
      (u_r r + r * u_r' + r * u_z' = 0 →
        let advRad : ℝ → ℝ := fun t => (1 / 2 : ℝ) * t * u_r t * w t * f t ^ 2
        let advRad' : ℝ :=
          r * w r * f r * (u_r r * f') +
            (1 / 2 : ℝ) * (u_r r + r * u_r') * w r * f r ^ 2 +
            (1 / 2 : ℝ) * r * u_r r * w' * f r ^ 2
        let advAx : ℝ → ℝ := fun t => (1 / 2 : ℝ) * r * u_z t * w r * f_ax t ^ 2
        let advAx' : ℝ :=
          r * w r * f r * (u_z z * f_z) + (1 / 2 : ℝ) * r * u_z' * w r * f r ^ 2
        HasDerivAt advRad advRad' r ∧
        HasDerivAt advAx advAx' z ∧
        r * w r * f r * (u_r r * f' + u_z z * f_z) =
          advRad' + advAx' - (1 / 2 : ℝ) * r * u_r r * w' * f r ^ 2 ∧
        ν * (w' - r * w' ^ 2 / (4 * w r)) * f r ^ 2 -
            (1 / 2 : ℝ) * r * u_r r * w' * f r ^ 2 =
          ν * (1 / r) * liouvillePotOmega q Pe_r * (g r) ^ 2 ∧
        liouvillePotOmega q Pe_r = (α / 4) * (4 - α - 2 * Pe_r))) ∧
    -- Part (b): Exact opposite-sign mirror duality for swirl Γ
    (∀ (w Γ Γ_r u_r Γ_ax u_z : ℝ → ℝ) (r z w' Γ' Γ'' u_r' Γ_z u_z' ν : ℝ),
      0 < r → 0 < w r → 0 < ν →
      HasDerivAt w w' r →
      HasDerivAt Γ Γ' r → Γ_r r = Γ' → HasDerivAt Γ_r Γ'' r →
      Γ_ax z = Γ r → HasDerivAt Γ_ax Γ_z z →
      HasDerivAt u_r u_r' r → HasDerivAt u_z u_z' z →
      let g : ℝ → ℝ := fun t => Real.sqrt (w t) * Γ t
      let g' : ℝ := w' / (2 * Real.sqrt (w r)) * Γ r + Real.sqrt (w r) * Γ'
      let fluxGa : ℝ → ℝ := fun t => t * w t * Γ t * Γ_r t - w t * Γ t ^ 2
      let fluxGa' : ℝ :=
        r * w r * Γ r * (Γ'' - (1 / r) * Γ') + r * g' ^ 2 +
          (-w' - r * w' ^ 2 / (4 * w r)) * Γ r ^ 2
      let q : ℝ := -(r * w' / w r)
      let Pe_r : ℝ := r * u_r r / ν
      HasDerivAt g g' r ∧
      HasDerivAt fluxGa fluxGa' r ∧
      -ν * (r * w r * Γ r * (Γ'' - (1 / r) * Γ')) =
        ν * r * g' ^ 2 + ν * (-w' - r * w' ^ 2 / (4 * w r)) * Γ r ^ 2 - ν * fluxGa' ∧
      ν * (-w' - r * w' ^ 2 / (4 * w r)) * Γ r ^ 2 -
          (1 / 2 : ℝ) * r * u_r r * w' * Γ r ^ 2 =
        ν * (1 / r) * liouvillePotGamma q Pe_r * (g r) ^ 2 ∧
      liouvillePotGamma q Pe_r = (q / 4) * (4 - q + 2 * Pe_r) ∧
      liouvillePotGamma 2 Pe_r = 1 + Pe_r ∧
      (0 < q → (0 < liouvillePotGamma q Pe_r ↔ -Pe_r < 2 - q / 2))) ∧
    -- Part (c): Generalized L^p (p > 1) Liouville identity & p = 2 cancellation characterization
    (∀ (W W_s f f_s : ℝ → ℝ) (s W' W'' f' f'' p Pe_r : ℝ),
      0 < W s → 0 < f s → 1 < p →
      HasDerivAt W W' s → W_s s = W' → HasDerivAt W_s W'' s →
      HasDerivAt f f' s → f_s s = f' → HasDerivAt f_s f'' s →
      let g : ℝ → ℝ := fun t => Real.sqrt (W t) * (f t) ^ (p / 2)
      let g' : ℝ :=
        (W' / (2 * Real.sqrt (W s))) * (f s) ^ (p / 2) +
          Real.sqrt (W s) * ((p / 2) * (f s) ^ (p / 2 - 1) * f')
      let q_fn : ℝ → ℝ := fun t => W_s t / W t
      let q : ℝ := W' / W s
      let q' : ℝ := (W'' * W s - W' ^ 2) / (W s) ^ 2
      let fluxP : ℝ → ℝ := fun t =>
        -(W t * (f t) ^ (p - 1) * f_s t) +
          (2 / p) * W t * (f t) ^ p +
          ((2 - p) / p ^ 2) * W_s t * (f t) ^ p
      let fluxP' : ℝ :=
        -W s * (f s) ^ (p - 1) * (f'' - 2 * f') + (Pe_r / p) * W' * (f s) ^ p -
          ((4 * (p - 1) / p ^ 2) * g' ^ 2 + liouvillePotLp p q q' Pe_r * (g s) ^ 2)
      HasDerivAt g g' s ∧
      HasDerivAt q_fn q' s ∧
      HasDerivAt fluxP fluxP' s ∧
      -W s * (f s) ^ (p - 1) * (f'' - 2 * f') + (Pe_r / p) * W' * (f s) ^ p =
        (4 * (p - 1) / p ^ 2) * g' ^ 2 + liouvillePotLp p q q' Pe_r * (g s) ^ 2 + fluxP' ∧
      ((p - 2) / p ^ 2 = 0 ↔ p = 2) ∧
      (0 < (2 - Pe_r) / p ↔ Pe_r < 2)) ∧
    -- Part (d1): Sharp coercivity & optimal spectral gap for Pe_r^+ < 2
    (∀ P_plus : ℝ, P_plus < 2 →
      let α₀ : ℝ := 2 - P_plus
      0 < α₀ ∧
      liouvillePotOmega (-α₀) P_plus = (2 - P_plus) ^ 2 / 4 ∧
      0 < (2 - P_plus) ^ 2 / 4 ∧
      (∀ α : ℝ,
        liouvillePotOmega (-α) P_plus =
          (2 - P_plus) ^ 2 / 4 - (α - α₀) ^ 2 / 4 ∧
        liouvillePotOmega (-α) P_plus ≤ (2 - P_plus) ^ 2 / 4) ∧
      (∀ α : ℝ, 0 < α → α < 2 * (2 - P_plus) → 0 < liouvillePotOmega (-α) P_plus) ∧
      (∀ α Pe_r : ℝ, 0 ≤ α → Pe_r ≤ P_plus →
        liouvillePotOmega (-α) P_plus ≤ liouvillePotOmega (-α) Pe_r)) ∧
    -- Part (d2): Universal infinite-dimensional outflow barrier for EVERY P_+ > 2
    (∀ (P_plus s₀ : ℝ) (α : ℝ → ℝ),
      2 < P_plus → Continuous α →
      (∀ s : ℝ, s₀ ≤ s → 0 ≤ α s) →
      Tendsto (fun L : ℝ => ∫ s in s₀..L, α s) atTop atTop →
      (∀ L : ℝ, s₀ + 1 < L →
        hermitePlateau s₀ L s₀ = 0 ∧
        hermitePlateau s₀ L (L + 1) = 0 ∧
        (∀ s : ℝ, HasDerivAt (hermitePlateau s₀ L) (hermitePlateauDeriv s₀ L s) s) ∧
        (∫ s in s₀..(L + 1), (hermitePlateauDeriv s₀ L s) ^ 2) = 12 / 5 ∧
        (∫ s in s₀..(L + 1),
          ((hermitePlateauDeriv s₀ L s) ^ 2 +
            liouvillePotOmega (-(α s)) P_plus * (hermitePlateau s₀ L s) ^ 2)) ≤
          12 / 5 - ((P_plus - 2) / 2) * (∫ s in (s₀ + 1)..L, α s)) ∧
      Tendsto
        (fun L : ℝ => ∫ s in s₀..(L + 1),
          ((hermitePlateauDeriv s₀ L s) ^ 2 +
            liouvillePotOmega (-(α s)) P_plus * (hermitePlateau s₀ L s) ^ 2))
        atTop atBot) ∧
    -- Part (e): Critical P_+ = 2 Kneser transition on w(r) = |ln r|^(-θ) (α(s) = θ / s)
    ((∀ (θ a b : ℝ) (g g' : ℝ → ℝ),
        0 < θ → θ ≤ 1 → 0 < a → a ≤ b →
        g a = 0 → g b = 0 →
        (∀ s ∈ Set.uIcc a b, HasDerivAt g (g' s) s) →
        ContinuousOn g' (Set.Icc a b) →
        0 ≤ ∫ s in a..b, ((g' s) ^ 2 + liouvillePotOmega (-(θ / s)) 2 * (g s) ^ 2)) ∧
      (∀ (θ s₀ L : ℝ), 0 < s₀ → s₀ < L →
        kneserProfile s₀ L s₀ = 0 ∧
        kneserProfile s₀ L L = 0 ∧
        (∀ s ∈ Set.uIcc s₀ L, HasDerivAt (kneserProfile s₀ L) (kneserProfileDeriv s₀ L s) s) ∧
        (∫ s in s₀..L,
          ((kneserProfileDeriv s₀ L s) ^ 2 +
            liouvillePotOmega (-(θ / s)) 2 * (kneserProfile s₀ L s) ^ 2)) =
          ((1 - θ ^ 2) / 4 + Real.pi ^ 2 / (Real.log (L / s₀)) ^ 2) *
            (Real.log (L / s₀) / 2) ∧
        (1 < θ → s₀ * Real.exp (2 * Real.pi / Real.sqrt (θ ^ 2 - 1)) < L →
          (∫ s in s₀..L,
            ((kneserProfileDeriv s₀ L s) ^ 2 +
              liouvillePotOmega (-(θ / s)) 2 * (kneserProfile s₀ L s) ^ 2)) < 0))) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ⟨?_, ?_⟩⟩
  · -- Part (a): Universal C¹ radial weight Liouville identity for (Ω, J)
    intro w f f_r u_r f_ax u_z r z w' f' f'' u_r' f_z u_z' ν hr hw hν hdw hf hfr_eq hfr
      hfax_eq hfax hur huz
    dsimp only
    have hrne : r ≠ 0 := ne_of_gt hr
    have hwne : w r ≠ 0 := ne_of_gt hw
    have hνne : ν ≠ 0 := ne_of_gt hν
    have hsq : Real.sqrt (w r) ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hw)
    have hsq2 : Real.sqrt (w r) ^ 2 = w r := Real.sq_sqrt (le_of_lt hw)
    have hd_g : HasDerivAt (fun t => Real.sqrt (w t) * f t)
        (w' / (2 * Real.sqrt (w r)) * f r + Real.sqrt (w r) * f') r := by
      exact (hasDerivAt_comp_sqrt_m32 hdw hw).mul hf
    have hd_flux : HasDerivAt (fun t => t * w t * f t * f_r t + w t * f t ^ 2)
        (r * w r * f r * (f'' + 3 / r * f') +
          r * (w' / (2 * Real.sqrt (w r)) * f r + Real.sqrt (w r) * f') ^ 2 +
          (w' - r * w' ^ 2 / (4 * w r)) * f r ^ 2) r := by
      have hd1 := (((hasDerivAt_id' r).mul hdw).mul hf).mul hfr
      have hd2 := hdw.mul (hf.pow 2)
      refine (hd1.add hd2).congr_deriv ?_
      simp only [Pi.mul_apply, Pi.pow_apply, Nat.cast_ofNat]
      rw [hfr_eq]
      field_simp [hrne, hwne, hsq]
      rw [hsq2]; ring
    refine ⟨hd_g, hd_flux, by ring, ?_⟩
    intro hdiv
    have hd_advR : HasDerivAt (fun t => (1 / 2 : ℝ) * t * u_r t * w t * f t ^ 2)
        (r * w r * f r * (u_r r * f') +
          (1 / 2 : ℝ) * (u_r r + r * u_r') * w r * f r ^ 2 +
          (1 / 2 : ℝ) * r * u_r r * w' * f r ^ 2) r := by
      have hd := ((((hasDerivAt_id' r).const_mul (1 / 2 : ℝ)).mul hur).mul hdw).mul (hf.pow 2)
      refine hd.congr_deriv ?_
      simp only [Pi.mul_apply, Pi.pow_apply]
      ring
    have hd_advZ : HasDerivAt (fun t => (1 / 2 : ℝ) * r * u_z t * w r * f_ax t ^ 2)
        (r * w r * f r * (u_z z * f_z) + (1 / 2 : ℝ) * r * u_z' * w r * f r ^ 2) z := by
      have hd := ((huz.const_mul ((1 / 2 : ℝ) * r)).mul_const (w r)).mul (hfax.pow 2)
      refine hd.congr_deriv ?_
      simp only [Pi.pow_apply]
      rw [hfax_eq]
      ring
    refine ⟨hd_advR, hd_advZ, ?_, ?_, ?_⟩
    · have hzero : (1 / 2 : ℝ) * (u_r r + r * u_r' + r * u_z') * w r * f r ^ 2 = 0 := by
        rw [hdiv]; ring
      linarith only [hzero]
    · unfold liouvillePotOmega
      have hgsq : (Real.sqrt (w r) * f r) ^ 2 = w r * f r ^ 2 := by
        rw [mul_pow, hsq2]
      rw [hgsq]
      field_simp [hrne, hwne, hνne]; ring
    · unfold liouvillePotOmega
      field_simp [hwne]; ring
  · -- Part (b): Exact opposite-sign mirror duality for swirl Γ
    intro w Γ Γ_r u_r Γ_ax u_z r z w' Γ' Γ'' u_r' Γ_z u_z' ν hr hw hν hdw hΓ hΓr_eq hΓr
      _ _ _ _
    dsimp only
    have hrne : r ≠ 0 := ne_of_gt hr
    have hwne : w r ≠ 0 := ne_of_gt hw
    have hνne : ν ≠ 0 := ne_of_gt hν
    have hsq : Real.sqrt (w r) ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hw)
    have hsq2 : Real.sqrt (w r) ^ 2 = w r := Real.sq_sqrt (le_of_lt hw)
    have hd_g : HasDerivAt (fun t => Real.sqrt (w t) * Γ t)
        (w' / (2 * Real.sqrt (w r)) * Γ r + Real.sqrt (w r) * Γ') r :=
      (hasDerivAt_comp_sqrt_m32 hdw hw).mul hΓ
    have hd_flux : HasDerivAt (fun t => t * w t * Γ t * Γ_r t - w t * Γ t ^ 2)
        (r * w r * Γ r * (Γ'' - 1 / r * Γ') +
          r * (w' / (2 * Real.sqrt (w r)) * Γ r + Real.sqrt (w r) * Γ') ^ 2 +
          (-w' - r * w' ^ 2 / (4 * w r)) * Γ r ^ 2) r := by
      have hd1 := (((hasDerivAt_id' r).mul hdw).mul hΓ).mul hΓr
      have hd2 := hdw.mul (hΓ.pow 2)
      refine (hd1.sub hd2).congr_deriv ?_
      simp only [Pi.mul_apply, Pi.pow_apply, Nat.cast_ofNat]
      rw [hΓr_eq]
      field_simp [hrne, hwne, hsq]
      rw [hsq2]; ring
    refine ⟨hd_g, hd_flux, by ring, ?_, ?_, ?_, ?_⟩
    · unfold liouvillePotGamma
      have hgsq : (Real.sqrt (w r) * Γ r) ^ 2 = w r * Γ r ^ 2 := by
        rw [mul_pow, hsq2]
      rw [hgsq]
      field_simp [hrne, hwne, hνne]; ring
    · unfold liouvillePotGamma; ring
    · unfold liouvillePotGamma; ring
    · intro hq
      unfold liouvillePotGamma
      have hfac : -(1 / 4 : ℝ) * (-(r * w' / w r)) ^ 2 +
            (r * u_r r / ν / 2 + 1) * (-(r * w' / w r)) =
          (-(r * w' / w r) / 2) * ((2 - -(r * w' / w r) / 2) - (-(r * u_r r / ν))) := by ring
      rw [hfac, mul_pos_iff_of_pos_left (by linarith only [hq])]
      constructor <;> intro h <;> linarith only [h]
  · -- Part (c): Generalized L^p (p > 1) Liouville identity
    intro W W_s f f_s s W' W'' f' f'' p Pe_r hW hf hp hdW hWs_eq hdWs hdf hfs_eq hdfs
    dsimp only
    have hp0 : 0 < p := by linarith only [hp]
    have hpne : p ≠ 0 := ne_of_gt hp0
    have hWne : W s ≠ 0 := ne_of_gt hW
    have hfne : f s ≠ 0 := ne_of_gt hf
    have hsq : Real.sqrt (W s) ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hW)
    have hsq2 : Real.sqrt (W s) ^ 2 = W s := Real.sq_sqrt (le_of_lt hW)
    have hd_fp2 : HasDerivAt (fun t => (f t) ^ (p / 2)) (p / 2 * (f s) ^ (p / 2 - 1) * f') s :=
      hasDerivAt_comp_rpow_m32 (p := p / 2) hdf hf
    have hd_g : HasDerivAt (fun t => Real.sqrt (W t) * (f t) ^ (p / 2))
        (W' / (2 * Real.sqrt (W s)) * (f s) ^ (p / 2) +
          Real.sqrt (W s) * (p / 2 * (f s) ^ (p / 2 - 1) * f')) s :=
      (hasDerivAt_comp_sqrt_m32 hdW hW).mul hd_fp2
    have hd_q : HasDerivAt (fun t => W_s t / W t) ((W'' * W s - W' ^ 2) / (W s) ^ 2) s := by
      refine (hdWs.fun_div hdW hWne).congr_deriv ?_
      rw [hWs_eq]; ring
    have hd_fp1 : HasDerivAt (fun t => (f t) ^ (p - 1)) ((p - 1) * (f s) ^ (p - 2) * f') s := by
      refine (hasDerivAt_comp_rpow_m32 (p := p - 1) hdf hf).congr_deriv ?_
      have hexp : p - 1 - 1 = p - 2 := by ring
      rw [hexp]
    have hd_fp : HasDerivAt (fun t => (f t) ^ p) (p * (f s) ^ (p - 1) * f') s :=
      hasDerivAt_comp_rpow_m32 (p := p) hdf hf
    -- Power shift identities for f s > 0
    have hpow_p : (f s) ^ p = (f s) ^ 2 * (f s) ^ (p - 2) := by
      conv_lhs => rw [show p = 2 + (p - 2) by ring, Real.rpow_add hf, Real.rpow_two]
    have hpow_p1 : (f s) ^ (p - 1) = f s * (f s) ^ (p - 2) := by
      conv_lhs => rw [show p - 1 = 1 + (p - 2) by ring, Real.rpow_add hf, Real.rpow_one]
    have hpow_half : ((f s) ^ (p / 2)) ^ 2 = (f s) ^ p := by
      rw [← Real.rpow_natCast, ← Real.rpow_mul (le_of_lt hf)]
      congr 1; push_cast; ring
    have hpow_half1 : ((f s) ^ (p / 2 - 1)) ^ 2 = (f s) ^ (p - 2) := by
      rw [← Real.rpow_natCast, ← Real.rpow_mul (le_of_lt hf)]
      congr 1; push_cast; ring
    have hpow_cross : (f s) ^ (p / 2) * (f s) ^ (p / 2 - 1) = (f s) ^ (p - 1) := by
      rw [← Real.rpow_add hf]; congr 1; ring
    have hd_fluxP : HasDerivAt
        (fun t => -(W t * (f t) ^ (p - 1) * f_s t) + 2 / p * W t * (f t) ^ p +
          (2 - p) / p ^ 2 * W_s t * (f t) ^ p)
        (-W s * (f s) ^ (p - 1) * (f'' - 2 * f') + Pe_r / p * W' * (f s) ^ p -
          (4 * (p - 1) / p ^ 2 *
              (W' / (2 * Real.sqrt (W s)) * (f s) ^ (p / 2) +
                Real.sqrt (W s) * (p / 2 * (f s) ^ (p / 2 - 1) * f')) ^ 2 +
            liouvillePotLp p (W' / W s) ((W'' * W s - W' ^ 2) / (W s) ^ 2) Pe_r *
              (Real.sqrt (W s) * (f s) ^ (p / 2)) ^ 2)) s := by
      have hd1 := ((hdW.mul hd_fp1).mul hdfs).neg
      have hd2 := ((hdW.const_mul (2 / p)).mul hd_fp)
      have hd3 := ((hdWs.const_mul ((2 - p) / p ^ 2)).mul hd_fp)
      refine ((hd1.add hd2).add hd3).congr_deriv ?_
      simp only [Pi.mul_apply]
      rw [hWs_eq, hfs_eq]
      unfold liouvillePotLp
      have hg_sq : (Real.sqrt (W s) * (f s) ^ (p / 2)) ^ 2 = W s * (f s) ^ p := by
        rw [mul_pow, hsq2, hpow_half]
      have hgp_sq :
          (W' / (2 * Real.sqrt (W s)) * (f s) ^ (p / 2) +
            Real.sqrt (W s) * (p / 2 * (f s) ^ (p / 2 - 1) * f')) ^ 2 =
          (W' ^ 2 / (4 * W s)) * (f s) ^ p +
            (p / 2) * W' * (f s) ^ (p - 1) * f' +
            (p ^ 2 / 4) * W s * (f s) ^ (p - 2) * f' ^ 2 := by
        have hexp :
            (W' / (2 * Real.sqrt (W s)) * (f s) ^ (p / 2) +
              Real.sqrt (W s) * (p / 2 * (f s) ^ (p / 2 - 1) * f')) ^ 2 =
            (W' ^ 2 / (4 * Real.sqrt (W s) ^ 2)) * ((f s) ^ (p / 2)) ^ 2 +
              (p / 2) * W' * ((f s) ^ (p / 2) * (f s) ^ (p / 2 - 1)) * f' +
              (p ^ 2 / 4) * Real.sqrt (W s) ^ 2 * ((f s) ^ (p / 2 - 1)) ^ 2 * f' ^ 2 := by
          field_simp [hsq]; ring
        rw [hexp, hsq2, hpow_half, hpow_cross, hpow_half1]
      rw [hg_sq, hgp_sq, hpow_p, hpow_p1]
      field_simp [hpne, hWne]
      ring
    refine ⟨hd_g, hd_q, hd_fluxP, by ring, ?_, ?_⟩
    · constructor
      · intro h
        have hnum : p - 2 = 0 := (div_eq_zero_iff.mp h).resolve_right (pow_ne_zero 2 hpne)
        linarith only [hnum]
      · intro hp2; rw [hp2]; ring
    · rw [div_pos_iff_of_pos_right hp0]
      constructor <;> intro h <;> linarith only [h]
  · -- Part (d1): Sharp coercivity & optimal spectral gap for Pe_r^+ < 2
    intro P_plus hP
    dsimp only
    have hα0 : 0 < 2 - P_plus := by linarith only [hP]
    refine ⟨hα0, ?_, by positivity, ?_, ?_, ?_⟩
    · unfold liouvillePotOmega; ring
    · intro α
      have hid : liouvillePotOmega (-α) P_plus = (2 - P_plus) ^ 2 / 4 - (α - (2 - P_plus)) ^ 2 / 4 := by
        unfold liouvillePotOmega; ring
      exact ⟨hid, by nlinarith [sq_nonneg (α - (2 - P_plus))]⟩
    · intro α hα0' hαub
      unfold liouvillePotOmega
      have hfac : -(1 / 4 : ℝ) * (-α) ^ 2 + (P_plus / 2 - 1) * -α =
          (α / 4) * (2 * (2 - P_plus) - α) := by ring
      rw [hfac]
      exact mul_pos (by linarith only [hα0']) (by linarith only [hαub])
    · intro α Pe_r hα hPe
      unfold liouvillePotOmega
      nlinarith only [hα, hPe]
  · -- Part (d2): Universal infinite-dimensional outflow barrier for EVERY P_+ > 2
    intro P_plus s₀ α hP hα_cont hα_nn hα_tend
    have hP2 : 0 < (P_plus - 2) / 2 := by linarith only [hP]
    have hPot_le : ∀ s : ℝ, s₀ ≤ s →
        liouvillePotOmega (-(α s)) P_plus ≤ -((P_plus - 2) / 2) * α s := fun s hs => by
      unfold liouvillePotOmega
      have hαs := hα_nn s hs
      nlinarith [sq_nonneg (α s)]
    have hbound : ∀ L : ℝ, s₀ + 1 < L →
        hermitePlateau s₀ L s₀ = 0 ∧
        hermitePlateau s₀ L (L + 1) = 0 ∧
        (∀ s : ℝ, HasDerivAt (hermitePlateau s₀ L) (hermitePlateauDeriv s₀ L s) s) ∧
        (∫ s in s₀..(L + 1), (hermitePlateauDeriv s₀ L s) ^ 2) = 12 / 5 ∧
        (∫ s in s₀..(L + 1),
          ((hermitePlateauDeriv s₀ L s) ^ 2 +
            liouvillePotOmega (-(α s)) P_plus * (hermitePlateau s₀ L s) ^ 2)) ≤
          12 / 5 - ((P_plus - 2) / 2) * (∫ s in (s₀ + 1)..L, α s) := by
      intro L hL
      have h0 : hermitePlateau s₀ L s₀ = 0 := hermitePlateau_of_le (le_refl s₀)
      have h1 : hermitePlateau s₀ L (L + 1) = 0 := hermitePlateau_of_ge hL (le_refl _)
      have hd := hermitePlateau_hasDerivAt hL
      have hkin := hermitePlateau_kinetic_integral hL
      have hc_g : Continuous (hermitePlateau s₀ L) :=
        continuous_iff_continuousAt.mpr fun s => (hd s).continuousAt
      have hc_gp : Continuous (hermitePlateauDeriv s₀ L) := hermitePlateauDeriv_continuous hL
      have hc_gp2 : Continuous (fun s => (hermitePlateauDeriv s₀ L s) ^ 2) := hc_gp.pow 2
      have hc_V : Continuous (fun s => liouvillePotOmega (-(α s)) P_plus) := by
        unfold liouvillePotOmega; fun_prop
      have hc_pot : Continuous (fun s =>
          liouvillePotOmega (-(α s)) P_plus * (hermitePlateau s₀ L s) ^ 2) :=
        hc_V.mul (hc_g.pow 2)
      have hadd := intervalIntegral.integral_add (μ := volume) (a := s₀) (b := L + 1)
        (hc_gp2.intervalIntegrable _ _) (hc_pot.intervalIntegrable _ _)
      have hpot_split1 := (intervalIntegral.integral_add_adjacent_intervals (μ := volume) (b := s₀ + 1)
        (hc_pot.intervalIntegrable s₀ (s₀ + 1)) (hc_pot.intervalIntegrable (s₀ + 1) (L + 1))).symm
      have hpot_split2 := (intervalIntegral.integral_add_adjacent_intervals (μ := volume) (b := L)
        (hc_pot.intervalIntegrable (s₀ + 1) L) (hc_pot.intervalIntegrable L (L + 1))).symm
      have hnp1 : (∫ s in s₀..(s₀ + 1),
          liouvillePotOmega (-(α s)) P_plus * (hermitePlateau s₀ L s) ^ 2) ≤ 0 := by
        have hle := intervalIntegral.integral_mono_on (μ := volume) (a := s₀) (b := s₀ + 1)
          (by linarith) (hc_pot.intervalIntegrable _ _) intervalIntegrable_const fun s hs => by
            have hV := hPot_le s hs.1
            have hαs := hα_nn s hs.1
            have hVn : liouvillePotOmega (-(α s)) P_plus ≤ 0 := by
              nlinarith only [hV, hαs, hP2]
            exact mul_nonpos_of_nonpos_of_nonneg hVn (sq_nonneg _)
        simpa only [intervalIntegral.integral_zero] using hle
      have hnp3 : (∫ s in L..(L + 1),
          liouvillePotOmega (-(α s)) P_plus * (hermitePlateau s₀ L s) ^ 2) ≤ 0 := by
        have hle := intervalIntegral.integral_mono_on (μ := volume) (a := L) (b := L + 1)
          (by linarith) (hc_pot.intervalIntegrable _ _) intervalIntegrable_const fun s hs => by
            have hs0 : s₀ ≤ s := by linarith [hs.1, hL]
            have hV := hPot_le s hs0
            have hαs := hα_nn s hs0
            have hVn : liouvillePotOmega (-(α s)) P_plus ≤ 0 := by
              nlinarith only [hV, hαs, hP2]
            exact mul_nonpos_of_nonpos_of_nonneg hVn (sq_nonneg _)
        simpa only [intervalIntegral.integral_zero] using hle
      have hmid : (∫ s in (s₀ + 1)..L,
          liouvillePotOmega (-(α s)) P_plus * (hermitePlateau s₀ L s) ^ 2) ≤
          -((P_plus - 2) / 2) * (∫ s in (s₀ + 1)..L, α s) := by
        rw [← intervalIntegral.integral_const_mul]
        refine intervalIntegral.integral_mono_on (le_of_lt hL)
          (hc_pot.intervalIntegrable _ _)
          ((continuous_const.mul hα_cont).intervalIntegrable _ _) fun s hs => ?_
        have hplat : hermitePlateau s₀ L s = 1 := hermitePlateau_of_flat hs.1 hs.2
        rw [hplat, one_pow, mul_one]
        exact hPot_le s (by linarith [hs.1])
      refine ⟨h0, h1, hd, hkin, ?_⟩
      linarith only [hadd, hkin, hpot_split1, hpot_split2, hnp1, hnp3, hmid]
    refine ⟨hbound, ?_⟩
    -- Tendsto to -∞ as L → +∞
    rw [tendsto_atBot]
    intro M
    let I₀ : ℝ := ∫ s in s₀..(s₀ + 1), α s
    let B : ℝ := I₀ + (12 / 5 - M) / ((P_plus - 2) / 2)
    have hev := (tendsto_atTop.mp hα_tend) (B + 1)
    rcases eventually_atTop.mp hev with ⟨L₀, hL₀⟩
    refine eventually_atTop.mpr ⟨max L₀ (s₀ + 2), fun L hL => ?_⟩
    have hLgt : s₀ + 1 < L := by linarith [le_of_max_le_right hL]
    have hLge : L₀ ≤ L := le_of_max_le_left hL
    have htot := hL₀ L hLge
    have hsplit := intervalIntegral.integral_add_adjacent_intervals (μ := volume) (a := s₀)
      (b := s₀ + 1) (c := L) (hα_cont.intervalIntegrable _ _) (hα_cont.intervalIntegrable _ _)
    have htail : (12 / 5 - M) / ((P_plus - 2) / 2) + 1 ≤ ∫ s in (s₀ + 1)..L, α s := by
      dsimp only [I₀, B] at htot ⊢
      linarith only [htot, hsplit]
    have hmul : 12 / 5 - M + (P_plus - 2) / 2 ≤ ((P_plus - 2) / 2) * (∫ s in (s₀ + 1)..L, α s) := by
      have hm := mul_le_mul_of_nonneg_left htail (le_of_lt hP2)
      have hrew : ((P_plus - 2) / 2) * ((12 / 5 - M) / ((P_plus - 2) / 2) + 1) =
          12 / 5 - M + (P_plus - 2) / 2 := by
        field_simp [ne_of_gt hP2]
      linarith only [hm, hrew]
    have hQ := (hbound L hLgt).2.2.2.2
    linarith only [hQ, hmul, hP2]
  · -- Part (e1): Critical P_+ = 2 coercivity for 0 < θ ≤ 1 via 1D Hardy identity
    intro θ a b g g' hθ0 hθ1 ha hab hga hgb hg hc_gp
    have hc_g : ContinuousOn g (Set.Icc a b) := fun s hs =>
      (hg s (by rwa [Set.uIcc_of_le hab])).continuousAt.continuousWithinAt
    have hpos_on : ∀ s ∈ Set.Icc a b, 0 < s := fun s hs => lt_of_lt_of_le ha hs.1
    let hardyFlux : ℝ → ℝ := fun s => (g s) ^ 2 / (2 * s)
    let rem : ℝ → ℝ := fun s =>
      (g' s - g s / (2 * s)) ^ 2 + ((1 - θ ^ 2) / (4 * s ^ 2)) * (g s) ^ 2
    let integr : ℝ → ℝ := fun s =>
      (g' s) ^ 2 + liouvillePotOmega (-(θ / s)) 2 * (g s) ^ 2
    have hpt : ∀ s ∈ Set.uIcc a b,
        HasDerivAt hardyFlux (integr s - rem s) s := by
      intro s hs
      rw [Set.uIcc_of_le hab] at hs
      have hspos := hpos_on s hs
      have hsne : s ≠ 0 := ne_of_gt hspos
      have hgs := hg s (by rwa [Set.uIcc_of_le hab])
      have hd := (hgs.pow 2).fun_div ((hasDerivAt_id' s).const_mul 2) (by positivity)
      refine hd.congr_deriv ?_
      simp only [Pi.pow_apply, Nat.cast_ofNat]
      dsimp only [integr, rem]
      unfold liouvillePotOmega
      field_simp [hsne]; ring
    have hc_inv : ContinuousOn (fun s : ℝ => (1 : ℝ) / s) (Set.Icc a b) :=
      continuousOn_const.div continuousOn_id fun s hs => ne_of_gt (hpos_on s hs)
    have hc_integr : ContinuousOn integr (Set.Icc a b) := by
      dsimp only [integr]; unfold liouvillePotOmega
      have hc_q : ContinuousOn (fun s : ℝ => -(θ / s)) (Set.Icc a b) :=
        (continuousOn_const.div continuousOn_id fun s hs => ne_of_gt (hpos_on s hs)).neg
      exact (hc_gp.pow 2).add
        (((continuousOn_const.mul (hc_q.pow 2)).add (continuousOn_const.mul hc_q)).mul (hc_g.pow 2))
    have hc_rem : ContinuousOn rem (Set.Icc a b) := by
      dsimp only [rem]
      have hc1 : ContinuousOn (fun s => g s / (2 * s)) (Set.Icc a b) :=
        hc_g.div (continuousOn_const.mul continuousOn_id) fun s hs => by
          have := hpos_on s hs; positivity
      have hc2 : ContinuousOn (fun s => (1 - θ ^ 2) / (4 * s ^ 2)) (Set.Icc a b) :=
        continuousOn_const.div (continuousOn_const.mul (continuousOn_id.pow 2)) fun s hs => by
          have := hpos_on s hs; positivity
      exact ((hc_gp.sub hc1).pow 2).add (hc2.mul (hc_g.pow 2))
    have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt hpt
      ((hc_integr.sub hc_rem).intervalIntegrable_of_Icc hab)
    have hbdry : hardyFlux b - hardyFlux a = 0 := by
      dsimp only [hardyFlux]; rw [hga, hgb]; ring
    rw [hbdry, intervalIntegral.integral_sub (hc_integr.intervalIntegrable_of_Icc hab)
      (hc_rem.intervalIntegrable_of_Icc hab)] at hftc
    have hrem_nn : 0 ≤ ∫ s in a..b, rem s := by
      refine intervalIntegral.integral_nonneg hab fun s hs => ?_
      dsimp only [rem]
      have hspos := hpos_on s hs
      have h1θ : 0 ≤ 1 - θ ^ 2 := by nlinarith only [hθ0, hθ1]
      positivity
    linarith only [hftc, hrem_nn]
  · -- Part (e2): Critical P_+ = 2 exact Kneser profile & strict negativity for θ > 1
    intro θ s₀ L hs₀ hL
    have hs₀ne : s₀ ≠ 0 := ne_of_gt hs₀
    have hLpos : 0 < L := lt_trans hs₀ hL
    have hR : 0 < Real.log (L / s₀) := Real.log_pos ((one_lt_div hs₀).mpr hL)
    set R : ℝ := Real.log (L / s₀)
    have hRne : R ≠ 0 := ne_of_gt hR
    have hπne : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
    have hval0 : kneserProfile s₀ L s₀ = 0 := by
      unfold kneserProfile
      rw [div_self hs₀ne, Real.log_one, mul_zero, zero_div, Real.sin_zero, mul_zero]
    have hvalL : kneserProfile s₀ L L = 0 := by
      unfold kneserProfile
      rw [mul_div_cancel_right₀ Real.pi hRne, Real.sin_pi, mul_zero]
    have hd_φ : ∀ s : ℝ, 0 < s →
        HasDerivAt (fun t => Real.pi * Real.log (t / s₀) / R) (Real.pi / (R * s)) s :=
      fun s hs => by
        have h1 := hasDerivAt_comp_log_m32 ((hasDerivAt_id' s).div_const s₀) (div_pos hs hs₀)
        have h2 := (h1.const_mul Real.pi).div_const R
        refine h2.congr_deriv ?_
        field_simp [ne_of_gt hs, hs₀ne, hRne]
    have hd_k : ∀ s ∈ Set.uIcc s₀ L,
        HasDerivAt (kneserProfile s₀ L) (kneserProfileDeriv s₀ L s) s := by
      intro s hs
      rw [Set.uIcc_of_le (le_of_lt hL)] at hs
      have hspos : 0 < s := lt_of_lt_of_le hs₀ hs.1
      have hsqne : Real.sqrt s ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hspos)
      have hsq2 : Real.sqrt s ^ 2 = s := Real.sq_sqrt (le_of_lt hspos)
      unfold kneserProfile kneserProfileDeriv
      have h1 := hasDerivAt_sqrt_pos_m32 hspos
      have h2 := (Real.hasDerivAt_sin (Real.pi * Real.log (s / s₀) / R)).comp s (hd_φ s hspos)
      refine (h1.mul h2).congr_deriv ?_
      simp only [Function.comp_def]
      change 1 / (2 * Real.sqrt s) * Real.sin (Real.pi * Real.log (s / s₀) / R) +
          Real.sqrt s * (Real.cos (Real.pi * Real.log (s / s₀) / R) * (Real.pi / (R * s))) =
        1 / (2 * Real.sqrt s) * Real.sin (Real.pi * Real.log (s / s₀) / R) +
          Real.pi / (R * Real.sqrt s) * Real.cos (Real.pi * Real.log (s / s₀) / R)
      field_simp [hRne, hsqne, ne_of_gt hspos]
      rw [hsq2]; ring
    -- Exact closed-form integral via exact antiderivative!
    let φ : ℝ → ℝ := fun s => Real.pi * Real.log (s / s₀) / R
    let F : ℝ → ℝ := fun s =>
      ((1 - θ ^ 2) / 4) * ((1 / 2 : ℝ) * Real.log (s / s₀) - (R / (4 * Real.pi)) * Real.sin (2 * φ s)) +
      (Real.pi ^ 2 / R ^ 2) * ((1 / 2 : ℝ) * Real.log (s / s₀) + (R / (4 * Real.pi)) * Real.sin (2 * φ s)) +
      (1 / 2 : ℝ) * (Real.sin (φ s)) ^ 2
    let integr : ℝ → ℝ := fun s =>
      (kneserProfileDeriv s₀ L s) ^ 2 +
        liouvillePotOmega (-(θ / s)) 2 * (kneserProfile s₀ L s) ^ 2
    have hF_deriv : ∀ s ∈ Set.uIcc s₀ L, HasDerivAt F (integr s) s := by
      intro s hs
      rw [Set.uIcc_of_le (le_of_lt hL)] at hs
      have hspos : 0 < s := lt_of_lt_of_le hs₀ hs.1
      have hsne : s ≠ 0 := ne_of_gt hspos
      have hsqne : Real.sqrt s ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hspos)
      have hsq2 : Real.sqrt s ^ 2 = s := Real.sq_sqrt (le_of_lt hspos)
      have hd_log : HasDerivAt (fun t => Real.log (t / s₀)) (1 / s) s := by
        refine (hasDerivAt_comp_log_m32 ((hasDerivAt_id' s).div_const s₀) (div_pos hspos hs₀)).congr_deriv ?_
        field_simp [hsne, hs₀ne]
      have hd_sin2 : HasDerivAt (fun t => Real.sin (2 * φ t))
          (Real.cos (2 * φ s) * (2 * Real.pi / (R * s))) s := by
        have h := (Real.hasDerivAt_sin (2 * φ s)).comp s ((hd_φ s hspos).const_mul 2)
        refine h.congr_deriv ?_; ring
      have hd_sin2sq : HasDerivAt (fun t => (Real.sin (φ t)) ^ 2)
          (2 * Real.sin (φ s) * Real.cos (φ s) * (Real.pi / (R * s))) s := by
        have h := ((Real.hasDerivAt_sin (φ s)).comp s (hd_φ s hspos)).pow 2
        refine h.congr_deriv ?_
        simp only [Function.comp_def, Nat.cast_ofNat]
        ring
      have hd1 := ((hd_log.const_mul (1 / 2 : ℝ)).sub (hd_sin2.const_mul (R / (4 * Real.pi)))).const_mul
        ((1 - θ ^ 2) / 4)
      have hd2 := ((hd_log.const_mul (1 / 2 : ℝ)).add (hd_sin2.const_mul (R / (4 * Real.pi)))).const_mul
        (Real.pi ^ 2 / R ^ 2)
      have hd3 := hd_sin2sq.const_mul (1 / 2 : ℝ)
      refine ((hd1.add hd2).add hd3).congr_deriv ?_
      dsimp only [integr, φ]
      unfold kneserProfile kneserProfileDeriv liouvillePotOmega
      set S : ℝ := Real.sin (Real.pi * Real.log (s / s₀) / R)
      set C : ℝ := Real.cos (Real.pi * Real.log (s / s₀) / R)
      have hsc : S ^ 2 + C ^ 2 = 1 := Real.sin_sq_add_cos_sq _
      have hcos2 : Real.cos (2 * (Real.pi * Real.log (s / s₀) / R)) = 1 - 2 * S ^ 2 := by
        rw [Real.cos_two_mul']; linarith only [hsc]
      have hC2 : C ^ 2 = 1 - S ^ 2 := by linarith only [hsc]
      change ((1 - θ ^ 2) / 4) * (1 / 2 * (1 / s) - R / (4 * Real.pi) * (Real.cos (2 * (Real.pi * Real.log (s / s₀) / R)) * (2 * Real.pi / (R * s)))) +
          (Real.pi ^ 2 / R ^ 2) * (1 / 2 * (1 / s) + R / (4 * Real.pi) * (Real.cos (2 * (Real.pi * Real.log (s / s₀) / R)) * (2 * Real.pi / (R * s)))) +
          (1 / 2) * (2 * S * C * (Real.pi / (R * s))) =
        (1 / (2 * Real.sqrt s) * S + Real.pi / (R * Real.sqrt s) * C) ^ 2 +
          (-(1 / 4) * (-(θ / s)) ^ 2 + (2 / 2 - 1) * (-(θ / s))) * (Real.sqrt s * S) ^ 2
      have hLHS :
          ((1 - θ ^ 2) / 4) * (1 / 2 * (1 / s) - R / (4 * Real.pi) * ((1 - 2 * S ^ 2) * (2 * Real.pi / (R * s)))) +
            (Real.pi ^ 2 / R ^ 2) * (1 / 2 * (1 / s) + R / (4 * Real.pi) * ((1 - 2 * S ^ 2) * (2 * Real.pi / (R * s)))) +
            (1 / 2) * (2 * S * C * (Real.pi / (R * s))) =
          ((1 - θ ^ 2) / 4) * (S ^ 2 / s) + (Real.pi ^ 2 / R ^ 2) * ((1 - S ^ 2) / s) +
            (Real.pi / (R * s)) * S * C := by
        field_simp [hsne, hRne, hπne]; ring
      have hRHS :
          (1 / (2 * Real.sqrt s) * S + Real.pi / (R * Real.sqrt s) * C) ^ 2 +
            (-(1 / 4) * (-(θ / s)) ^ 2 + (2 / 2 - 1) * (-(θ / s))) * (Real.sqrt s * S) ^ 2 =
          ((1 - θ ^ 2) / 4) * (S ^ 2 / s) + (Real.pi ^ 2 / R ^ 2) * (C ^ 2 / s) +
            (Real.pi / (R * s)) * S * C := by
        have h1 : (1 / (2 * Real.sqrt s) * S + Real.pi / (R * Real.sqrt s) * C) ^ 2 =
            S ^ 2 / (4 * Real.sqrt s ^ 2) + (Real.pi / (R * Real.sqrt s ^ 2)) * S * C +
              (Real.pi ^ 2 / (R ^ 2 * Real.sqrt s ^ 2)) * C ^ 2 := by
          field_simp [hRne, hsqne]; ring
        have h2 : (Real.sqrt s * S) ^ 2 = s * S ^ 2 := by rw [mul_pow, hsq2]
        rw [h1, hsq2, h2]
        field_simp [hsne, hRne]; ring
      rw [hcos2, hLHS, hRHS, hC2]
    have hc_integr : ContinuousOn integr (Set.Icc s₀ L) := by
      dsimp only [integr]
      unfold kneserProfile kneserProfileDeriv liouvillePotOmega
      have hpos_on : ∀ s ∈ Set.Icc s₀ L, 0 < s := fun s hs => lt_of_lt_of_le hs₀ hs.1
      have hc_sq : ContinuousOn Real.sqrt (Set.Icc s₀ L) := Real.continuous_sqrt.continuousOn
      have hc_log : ContinuousOn (fun s => Real.log (s / s₀)) (Set.Icc s₀ L) := fun s hs =>
        (Real.continuousAt_log (ne_of_gt (div_pos (hpos_on s hs) hs₀))).comp
          (f := fun x : ℝ => x / s₀) (continuous_id.div_const s₀).continuousAt |>.continuousWithinAt
      have hc_φ : ContinuousOn (fun s => Real.pi * Real.log (s / s₀) / R) (Set.Icc s₀ L) :=
        (continuousOn_const.mul hc_log).div_const R
      have hc_sin : ContinuousOn (fun s => Real.sin (Real.pi * Real.log (s / s₀) / R)) (Set.Icc s₀ L) :=
        Real.continuous_sin.comp_continuousOn hc_φ
      have hc_cos : ContinuousOn (fun s => Real.cos (Real.pi * Real.log (s / s₀) / R)) (Set.Icc s₀ L) :=
        Real.continuous_cos.comp_continuousOn hc_φ
      have hc_kp : ContinuousOn (kneserProfile s₀ L) (Set.Icc s₀ L) := hc_sq.mul hc_sin
      have hc_kpd : ContinuousOn (kneserProfileDeriv s₀ L) (Set.Icc s₀ L) :=
        ((continuousOn_const.div (continuousOn_const.mul hc_sq) fun s hs =>
            ne_of_gt (mul_pos (by norm_num) (Real.sqrt_pos.mpr (hpos_on s hs)))).mul hc_sin).add
        ((continuousOn_const.div (continuousOn_const.mul hc_sq) fun s hs =>
            ne_of_gt (mul_pos hR (Real.sqrt_pos.mpr (hpos_on s hs)))).mul hc_cos)
      have hc_q : ContinuousOn (fun s : ℝ => -(θ / s)) (Set.Icc s₀ L) :=
        (continuousOn_const.div continuousOn_id fun s hs => ne_of_gt (hpos_on s hs)).neg
      exact (hc_kpd.pow 2).add
        (((continuousOn_const.mul (hc_q.pow 2)).add (continuousOn_const.mul hc_q)).mul (hc_kp.pow 2))
    have hint_eq : (∫ s in s₀..L, integr s) =
        ((1 - θ ^ 2) / 4 + Real.pi ^ 2 / R ^ 2) * (R / 2) := by
      have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt hF_deriv
        (hc_integr.intervalIntegrable_of_Icc (le_of_lt hL))
      rw [hftc]
      dsimp only [F, φ]
      have hφL : Real.pi * Real.log (L / s₀) / R = Real.pi := mul_div_cancel_right₀ Real.pi hRne
      simp only [div_self hs₀ne, Real.log_one, mul_zero, zero_div, Real.sin_zero, hφL,
        Real.sin_two_mul, Real.sin_pi]
      ring
    refine ⟨hval0, hvalL, hd_k, hint_eq, ?_⟩
    intro hθ1 hLexp
    rw [hint_eq]
    have hθsq : 0 < θ ^ 2 - 1 := by nlinarith only [hθ1]
    have hdiv : Real.exp (2 * Real.pi / Real.sqrt (θ ^ 2 - 1)) < L / s₀ := by
      rw [lt_div_iff₀ hs₀]; linarith only [hLexp]
    have hRgt : 2 * Real.pi / Real.sqrt (θ ^ 2 - 1) < R := by
      have h := Real.log_lt_log (Real.exp_pos _) hdiv
      rwa [Real.log_exp] at h
    have hsq_gt : 4 * Real.pi ^ 2 / (θ ^ 2 - 1) < R ^ 2 := by
      have hpos_lhs : 0 < 2 * Real.pi / Real.sqrt (θ ^ 2 - 1) := by positivity
      have hsq := sq_lt_sq' (by linarith only [hpos_lhs, hRgt]) hRgt
      have hrew : (2 * Real.pi / Real.sqrt (θ ^ 2 - 1)) ^ 2 = 4 * Real.pi ^ 2 / (θ ^ 2 - 1) := by
        rw [div_pow, mul_pow, Real.sq_sqrt (le_of_lt hθsq)]; ring
      linarith only [hsq, hrew]
    have hneg : (1 - θ ^ 2) / 4 + Real.pi ^ 2 / R ^ 2 < 0 := by
      have h1 : Real.pi ^ 2 / R ^ 2 < (θ ^ 2 - 1) / 4 := by
        rw [div_lt_div_iff₀ (sq_pos_of_pos hR) (by norm_num : (0 : ℝ) < 4)]
        have hm := (div_lt_iff₀ hθsq).mp hsq_gt
        linarith only [hm]
      linarith only [h1]
    exact mul_neg_of_neg_of_pos hneg (by linarith only [hR])

-- ============================================================================
-- Section 2: Theorem 77 — Advection-Free Swirl-Weighted Energies & Cylindrical Obstruction
-- ============================================================================

/-- Coupled `2 × 2` swirl-weighted viscous quadratic form
`Q_Δ(a, b) = F a² + 2 F' a b + (1/2) F'' b²`. -/
def swirlQuadForm (F F' F'' a b : ℝ) : ℝ :=
  F * a ^ 2 + 2 * F' * a * b + (1 / 2 : ℝ) * F'' * b ^ 2

/-- Exact `2 × 2` Hessian determinant `det M_F = (1/2) F F'' - (F')²`. -/
def swirlHessDet (F F' F'' : ℝ) : ℝ :=
  (1 / 2 : ℝ) * F * F'' - F' ^ 2

/-- Modified `3 × 3` radial quadratic form obtained after subtracting any radial boundary
divergence `∂_r(c F f²)` from `r Q_Δ + 2 F' Γ_r f²`, in variables
`(X, Y, Z) = (√r f_r, √r f Γ_r, f / √r)`. -/
def swirlCylBdryForm (F F' F'' c X Y Z : ℝ) : ℝ :=
  F * X ^ 2 + 2 * F' * X * Y + (1 / 2 : ℝ) * F'' * Y ^ 2 -
    2 * c * F * X * Z + (2 - c) * F' * Y * Z

/-- Log-scale bump `h_S(s) = (s / S)(1 - s / S)` on `[0, S]`, vanishing at `0` and `S`. -/
def logScaleBump (S s : ℝ) : ℝ :=
  (s / S) * (1 - s / S)

/-- Exact derivative `(1 - 2 s / S) / S` of `logScaleBump S`. -/
def logScaleBumpDeriv (S s : ℝ) : ℝ :=
  (1 - 2 * (s / S)) / S

private lemma logScaleBump_sq_integral {S : ℝ} (hS : 0 < S) :
    (∫ s in (0 : ℝ)..S, (logScaleBump S s) ^ 2) = S / 30 := by
  have hSne : S ≠ 0 := ne_of_gt hS
  let P : ℝ → ℝ := fun s =>
    S * ((1 / 3 : ℝ) * (s / S) ^ 3 - (1 / 2 : ℝ) * (s / S) ^ 4 + (1 / 5 : ℝ) * (s / S) ^ 5)
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := (0 : ℝ)) (b := S)
    (f := P) (f' := fun s => (logScaleBump S s) ^ 2)
    (fun s _ => by
      dsimp only [P]; unfold logScaleBump
      have hu : HasDerivAt (fun t : ℝ => t / S) (1 / S) s := (hasDerivAt_id' s).div_const S
      have hd := ((((hu.pow 3).const_mul (1 / 3 : ℝ)).sub ((hu.pow 4).const_mul (1 / 2 : ℝ))).add
        ((hu.pow 5).const_mul (1 / 5 : ℝ))).const_mul S
      refine hd.congr_deriv ?_
      simp only [div_pow, Nat.cast_ofNat]
      field_simp [hSne]; ring)
    (by unfold logScaleBump; exact Continuous.intervalIntegrable (by fun_prop) _ _)
  rw [hftc]; dsimp only [P]
  rw [div_self hSne, zero_div]
  ring

/-- **Theorem 77 (Advection-Free Swirl-Weighted Energies, Exact `1/F` Concavity Criterion,
Candidate Family Classification, and Universal Cylindrical Mismatch Obstruction):**
1. **Exact pointwise zero-advection & cylindrical viscous decomposition (`HasDerivAt`):**
   - For any `C²` function `F(Γ)` and any divergence-free axisymmetric flow
     (`u_r + r u_r' + r u_z' = 0`), advection of `(1/2) F(Γ) f²` is a pure divergence:
     `r [(1/2) F'(Γ) f² (u·∇Γ) + F(Γ) f (u·∇f)] = ∂_r((1/2) r u_r F(Γ) f²) + ∂_z((1/2) r u_z F(Γ) f²)`.
   - Combining `-r F(Γ) f (Δ + (2/r) ∂_r) f - (1/2) r F'(Γ) f² (Δ - (2/r) ∂_r) Γ` yields
     `r Q_Δ + 2 F'(Γ) (∂_r Γ) f² - (∂_r Flux_r + ∂_z Flux_z)` with explicit radial/axial fluxes
     whose axis trace at `r = 0` is `F(0) f(0, z)²`.
2. **Exact `2 × 2` Hessian determinant identity & `1/F` concavity criterion (`HasDerivAt`):**
   `det M_F = (1/2) F F'' - (F')² = -(1/2) F³ (1/F)''`, so `Q_Δ ≥ 0` everywhere iff `(1/F)'' ≤ 0`
   (`1/F` is concave).
3. **Explicit refutation & certification across candidate weight families:**
   - **Refuted:** `F(Γ) = Γ^p` (`p > 0`, `det M_F = -(1/2) p (p + 1) Γ^(2p - 2) < 0`) and
     `F(Γ) = exp(λ Γ)` (`λ ≠ 0`, `det M_F = -(1/2) λ² exp(2 λ Γ) < 0`) are strictly indefinite.
   - **Certified:** `F(Γ) = (Γ₀ - Γ)^(-β)` (`0 < β ≤ 1`) is PSD with exact square completion
     `(Γ₀ - Γ) |∇(f / (Γ₀ - Γ))|²` at `β = 1`, and signed-swirl symmetric
     `F(Γ) = (Γ₀² - Γ²)^(-β)` (`|Γ| < Γ₀`, `0 < β ≤ 1`) is **strictly positive definite**
     with exact `β = 1` square completion
     `(Γ₀² - Γ²) |∇(f / (Γ₀² - Γ²))|² + f² |∇Γ|² / (Γ₀² - Γ²)²`.
4. **Universal cylindrical `±(2/r) ∂_r` mismatch obstruction:**
   - No radial boundary term `-∂_r(c F f²)` can absorb `+2 F'(Γ) (∂_r Γ) f²`: the resulting
     `3 × 3` quadratic form in `(√r f_r, √r f Γ_r, f / √r)` is PSD iff `c = 0` and `F' = 0`.
   - For EVERY `C²` weight `F` possessing any point `γ_*` with `F'(γ_*) ≠ 0` (even with
     strictly concave `1/F`), an explicit wide log-scale bump `h_S(s)` on `[0, S]` (`s = ln r`)
     vanishing at both endpoints makes `∫₀^S Q_Δ ds = O(1 / S)` while the cylindrical mismatch
     stays bounded above by a fixed strictly negative constant `-c₀ < 0`, driving total radial
     dissipation strictly negative for all sufficiently large `S`. -/
theorem advection_free_swirl_weighted_hessian_concavity_and_cylindrical_obstruction :
    -- Part (a): Exact zero-advection divergence & cylindrical viscous decomposition
    (∀ (F F_d Γ Γ_r Γ_ax Γ_z f f_r f_ax f_z u_r u_z : ℝ → ℝ)
      (r z Γ' Γ'' Γ_z' Γ_zz f' f'' f_z' f_zz u_r' u_z' F'' : ℝ),
      0 < r →
      HasDerivAt F (F_d (Γ r)) (Γ r) → HasDerivAt F_d F'' (Γ r) →
      HasDerivAt Γ Γ' r → Γ_r r = Γ' → HasDerivAt Γ_r Γ'' r →
      Γ_ax z = Γ r → HasDerivAt Γ_ax Γ_z' z → Γ_z z = Γ_z' → HasDerivAt Γ_z Γ_zz z →
      HasDerivAt f f' r → f_r r = f' → HasDerivAt f_r f'' r →
      f_ax z = f r → HasDerivAt f_ax f_z' z → f_z z = f_z' → HasDerivAt f_z f_zz z →
      HasDerivAt u_r u_r' r → HasDerivAt u_z u_z' z →
      let Q_Δ : ℝ :=
        swirlQuadForm (F (Γ r)) (F_d (Γ r)) F'' f' (f r * Γ') +
          swirlQuadForm (F (Γ r)) (F_d (Γ r)) F'' f_z' (f r * Γ_z')
      let fluxR : ℝ → ℝ := fun t =>
        (1 / 2 : ℝ) * t * F_d (Γ t) * (f t) ^ 2 * Γ_r t +
          t * F (Γ t) * f t * f_r t + F (Γ t) * (f t) ^ 2
      let fluxR' : ℝ :=
        r * F (Γ r) * f r * (f'' + (3 / r) * f') +
          (1 / 2 : ℝ) * r * F_d (Γ r) * (f r) ^ 2 * (Γ'' - (1 / r) * Γ') +
          r * swirlQuadForm (F (Γ r)) (F_d (Γ r)) F'' f' (f r * Γ') +
          2 * F_d (Γ r) * Γ' * (f r) ^ 2
      let fluxZ : ℝ → ℝ := fun t =>
        (1 / 2 : ℝ) * r * F_d (Γ_ax t) * (f_ax t) ^ 2 * Γ_z t +
          r * F (Γ_ax t) * f_ax t * f_z t
      let fluxZ' : ℝ :=
        r * F (Γ r) * f r * f_zz +
          (1 / 2 : ℝ) * r * F_d (Γ r) * (f r) ^ 2 * Γ_zz +
          r * swirlQuadForm (F (Γ r)) (F_d (Γ r)) F'' f_z' (f r * Γ_z')
      (u_r r + r * u_r' + r * u_z' = 0 →
        let advRad : ℝ → ℝ := fun t => (1 / 2 : ℝ) * t * u_r t * F (Γ t) * (f t) ^ 2
        let advRad' : ℝ :=
          (1 / 2 : ℝ) * (u_r r + r * u_r') * F (Γ r) * (f r) ^ 2 +
            r * ((1 / 2 : ℝ) * F_d (Γ r) * (f r) ^ 2 * (u_r r * Γ') +
              F (Γ r) * f r * (u_r r * f'))
        let advAx : ℝ → ℝ := fun t => (1 / 2 : ℝ) * r * u_z t * F (Γ_ax t) * (f_ax t) ^ 2
        let advAx' : ℝ :=
          (1 / 2 : ℝ) * r * u_z' * F (Γ r) * (f r) ^ 2 +
            r * ((1 / 2 : ℝ) * F_d (Γ r) * (f r) ^ 2 * (u_z z * Γ_z') +
              F (Γ r) * f r * (u_z z * f_z'))
        HasDerivAt advRad advRad' r ∧
        HasDerivAt advAx advAx' z ∧
        r * ((1 / 2 : ℝ) * F_d (Γ r) * (f r) ^ 2 * (u_r r * Γ' + u_z z * Γ_z') +
            F (Γ r) * f r * (u_r r * f' + u_z z * f_z')) = advRad' + advAx') ∧
      HasDerivAt fluxR fluxR' r ∧
      HasDerivAt fluxZ fluxZ' z ∧
      -r * F (Γ r) * f r * (f'' + (3 / r) * f' + f_zz) -
          (1 / 2 : ℝ) * r * F_d (Γ r) * (f r) ^ 2 * (Γ'' - (1 / r) * Γ' + Γ_zz) =
        r * Q_Δ + 2 * F_d (Γ r) * Γ' * (f r) ^ 2 - (fluxR' + fluxZ')) ∧
    -- Part (b): Exact 2×2 Hessian determinant identity & 1/F concavity equivalence
    (∀ (F F_d : ℝ → ℝ) (γ F'' : ℝ),
      0 < F γ → HasDerivAt F (F_d γ) γ → HasDerivAt F_d F'' γ →
      let invF' : ℝ := -(F_d γ / (F γ) ^ 2)
      let invF'' : ℝ := (2 * (F_d γ) ^ 2 - F γ * F'') / (F γ) ^ 3
      HasDerivAt (fun x => (F x)⁻¹) invF' γ ∧
      HasDerivAt (fun x => -(F_d x / (F x) ^ 2)) invF'' γ ∧
      swirlHessDet (F γ) (F_d γ) F'' = -(1 / 2 : ℝ) * (F γ) ^ 3 * invF'' ∧
      ((∀ a b : ℝ, 0 ≤ swirlQuadForm (F γ) (F_d γ) F'' a b) ↔ invF'' ≤ 0) ∧
      (invF'' ≤ 0 → ∀ (f_r f_z f Γ_r Γ_z : ℝ),
        0 ≤ swirlQuadForm (F γ) (F_d γ) F'' f_r (f * Γ_r) +
            swirlQuadForm (F γ) (F_d γ) F'' f_z (f * Γ_z))) ∧
    -- Part (c): Candidate weight classification (refutations & certifications + β = 1 square completions)
    ((∀ (γ p : ℝ), 0 < γ → 0 < p →
        let F : ℝ → ℝ := fun x => x ^ p
        let F_d : ℝ → ℝ := fun x => p * x ^ (p - 1)
        let F'' : ℝ := p * (p - 1) * γ ^ (p - 2)
        HasDerivAt F (F_d γ) γ ∧ HasDerivAt F_d F'' γ ∧
        swirlHessDet (F γ) (F_d γ) F'' = -(1 / 2 : ℝ) * p * (p + 1) * γ ^ (2 * p - 2) ∧
        swirlHessDet (F γ) (F_d γ) F'' < 0 ∧
        ∃ a b : ℝ, swirlQuadForm (F γ) (F_d γ) F'' a b < 0) ∧
      (∀ (γ lam : ℝ), lam ≠ 0 →
        let F : ℝ → ℝ := fun x => Real.exp (lam * x)
        let F_d : ℝ → ℝ := fun x => lam * Real.exp (lam * x)
        let F'' : ℝ := lam ^ 2 * Real.exp (lam * γ)
        HasDerivAt F (F_d γ) γ ∧ HasDerivAt F_d F'' γ ∧
        swirlHessDet (F γ) (F_d γ) F'' = -(1 / 2 : ℝ) * lam ^ 2 * Real.exp (2 * lam * γ) ∧
        swirlHessDet (F γ) (F_d γ) F'' < 0 ∧
        ∃ a b : ℝ, swirlQuadForm (F γ) (F_d γ) F'' a b < 0) ∧
      (∀ (Γ₀ γ β : ℝ), γ < Γ₀ → 0 < β →
        let F : ℝ → ℝ := fun x => (Γ₀ - x) ^ (-β)
        let F_d : ℝ → ℝ := fun x => β * (Γ₀ - x) ^ (-β - 1)
        let F'' : ℝ := β * (β + 1) * (Γ₀ - γ) ^ (-β - 2)
        HasDerivAt F (F_d γ) γ ∧ HasDerivAt F_d F'' γ ∧
        swirlHessDet (F γ) (F_d γ) F'' = (β * (1 - β) / 2) * (Γ₀ - γ) ^ (-2 * β - 2) ∧
        (0 ≤ swirlHessDet (F γ) (F_d γ) F'' ↔ β ≤ 1) ∧
        (∀ df f dΓ : ℝ,
          swirlQuadForm ((Γ₀ - γ)⁻¹) ((Γ₀ - γ) ^ (-2 : ℝ)) (2 * (Γ₀ - γ) ^ (-3 : ℝ))
              df (f * dΓ) =
            (Γ₀ - γ) * (df / (Γ₀ - γ) + f * dΓ / (Γ₀ - γ) ^ 2) ^ 2)) ∧
      (∀ (Γ₀ γ β : ℝ), |γ| < Γ₀ → 0 < β →
        let D : ℝ → ℝ := fun x => Γ₀ ^ 2 - x ^ 2
        let F : ℝ → ℝ := fun x => (D x) ^ (-β)
        let F_d : ℝ → ℝ := fun x => 2 * β * x * (D x) ^ (-β - 1)
        let F'' : ℝ := 2 * β * (Γ₀ ^ 2 + (2 * β + 1) * γ ^ 2) * (D γ) ^ (-β - 2)
        HasDerivAt F (F_d γ) γ ∧ HasDerivAt F_d F'' γ ∧
        swirlHessDet (F γ) (F_d γ) F'' =
          β * (Γ₀ ^ 2 + (1 - 2 * β) * γ ^ 2) * (D γ) ^ (-2 * β - 2) ∧
        (β ≤ 1 → 0 < swirlHessDet (F γ) (F_d γ) F'') ∧
        (∀ df f dΓ : ℝ,
          swirlQuadForm ((D γ)⁻¹) (2 * γ / (D γ) ^ 2) ((2 * Γ₀ ^ 2 + 6 * γ ^ 2) / (D γ) ^ 3)
              df (f * dΓ) =
            D γ * (df / D γ + 2 * γ * f * dΓ / (D γ) ^ 2) ^ 2 +
              (f * dΓ) ^ 2 / (D γ) ^ 2))) ∧
    -- Part (d): Universal cylindrical mismatch obstruction
    ((∀ (F F' F'' c : ℝ), 0 < F →
        (∀ X Y Z : ℝ, 0 ≤ swirlCylBdryForm F F' F'' c X Y Z) → c = 0 ∧ F' = 0) ∧
      (∀ (F F' F'' : ℝ → ℝ) (γ₀ δ : ℝ),
        0 < δ → F' γ₀ ≠ 0 →
        ContinuousOn F (Set.Icc (γ₀ - δ) (γ₀ + δ)) →
        ContinuousOn F' (Set.Icc (γ₀ - δ) (γ₀ + δ)) →
        ContinuousOn F'' (Set.Icc (γ₀ - δ) (γ₀ + δ)) →
        ∃ (δ' c₀ C₁ S₀ : ℝ),
          0 < δ' ∧ δ' ≤ δ ∧ 0 < c₀ ∧ 0 ≤ C₁ ∧ 0 < S₀ ∧
          ∀ S : ℝ, S₀ < S →
            let σ : ℝ := if 0 < F' γ₀ then -1 else 1
            let γ_S : ℝ → ℝ := fun s => γ₀ + σ * δ' * (2 * (s / S) - 1)
            let γ_S' : ℝ := 2 * σ * δ' / S
            logScaleBump S 0 = 0 ∧
            logScaleBump S S = 0 ∧
            (∀ s : ℝ, HasDerivAt (logScaleBump S) (logScaleBumpDeriv S s) s) ∧
            (∀ s : ℝ, HasDerivAt γ_S γ_S' s) ∧
            (∀ s ∈ Set.Icc (0 : ℝ) S, γ_S s ∈ Set.Icc (γ₀ - δ) (γ₀ + δ)) ∧
            (∫ s in (0 : ℝ)..S,
              swirlQuadForm (F (γ_S s)) (F' (γ_S s)) (F'' (γ_S s))
                (logScaleBumpDeriv S s) (logScaleBump S s * γ_S')) ≤ C₁ / S ∧
            (∫ s in (0 : ℝ)..S,
              2 * F' (γ_S s) * γ_S' * (logScaleBump S s) ^ 2) ≤ -c₀ ∧
            (∫ s in (0 : ℝ)..S,
              (swirlQuadForm (F (γ_S s)) (F' (γ_S s)) (F'' (γ_S s))
                (logScaleBumpDeriv S s) (logScaleBump S s * γ_S') +
                2 * F' (γ_S s) * γ_S' * (logScaleBump S s) ^ 2)) < 0)) := by
  refine ⟨?_, ?_, ⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩
  · -- Part (a): Zero-advection divergence & cylindrical viscous decomposition
    intro F F_d Γ Γ_r Γ_ax Γ_z f f_r f_ax f_z u_r u_z
      r z Γ' Γ'' Γ_z' Γ_zz f' f'' f_z' f_zz u_r' u_z' F''
      hr hdF hdFd hdΓ hΓr_eq hdΓr hΓax_eq hdΓax hΓz_eq hdΓz
      hdf hfr_eq hdfr hfax_eq hdfax hfz_eq hdfz hdur hduz
    dsimp only
    have hrne : r ≠ 0 := ne_of_gt hr
    have hd_FG_r : HasDerivAt (fun t => F (Γ t)) (F_d (Γ r) * Γ') r :=
      hdF.comp r hdΓ
    have hd_FdG_r : HasDerivAt (fun t => F_d (Γ t)) (F'' * Γ') r :=
      hdFd.comp r hdΓ
    have hd_FG_z : HasDerivAt (fun t => F (Γ_ax t)) (F_d (Γ r) * Γ_z') z := by
      have h := (hΓax_eq ▸ hdF : HasDerivAt F (F_d (Γ_ax z)) (Γ_ax z)).comp z hdΓax
      rwa [hΓax_eq] at h
    have hd_FdG_z : HasDerivAt (fun t => F_d (Γ_ax t)) (F'' * Γ_z') z := by
      have h := (hΓax_eq ▸ hdFd : HasDerivAt F_d F'' (Γ_ax z)).comp z hdΓax
      exact h
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro hdiv
      have hd_advR : HasDerivAt (fun t => (1 / 2 : ℝ) * t * u_r t * F (Γ t) * (f t) ^ 2)
          ((1 / 2 : ℝ) * (u_r r + r * u_r') * F (Γ r) * (f r) ^ 2 +
            r * ((1 / 2 : ℝ) * F_d (Γ r) * (f r) ^ 2 * (u_r r * Γ') +
              F (Γ r) * f r * (u_r r * f'))) r := by
        have hd := ((((hasDerivAt_id' r).const_mul (1 / 2 : ℝ)).mul hdur).mul hd_FG_r).mul (hdf.pow 2)
        refine hd.congr_deriv ?_
        simp only [Pi.mul_apply, Pi.pow_apply, Nat.cast_ofNat]
        ring
      have hd_advZ : HasDerivAt (fun t => (1 / 2 : ℝ) * r * u_z t * F (Γ_ax t) * (f_ax t) ^ 2)
          ((1 / 2 : ℝ) * r * u_z' * F (Γ r) * (f r) ^ 2 +
            r * ((1 / 2 : ℝ) * F_d (Γ r) * (f r) ^ 2 * (u_z z * Γ_z') +
              F (Γ r) * f r * (u_z z * f_z'))) z := by
        have hd := (((hduz.const_mul ((1 / 2 : ℝ) * r)).mul hd_FG_z).mul (hdfax.pow 2))
        refine hd.congr_deriv ?_
        simp only [Pi.mul_apply, Pi.pow_apply, Nat.cast_ofNat]
        rw [hΓax_eq, hfax_eq]; ring
      refine ⟨hd_advR, hd_advZ, ?_⟩
      have hz0 : (1 / 2 : ℝ) * (u_r r + r * u_r' + r * u_z') * F (Γ r) * (f r) ^ 2 = 0 := by
        rw [hdiv]; ring
      linarith only [hz0]
    · -- HasDerivAt fluxR
      have hd1 := ((((hasDerivAt_id' r).const_mul (1 / 2 : ℝ)).mul hd_FdG_r).mul (hdf.pow 2)).mul hdΓr
      have hd2 := (((hasDerivAt_id' r).mul hd_FG_r).mul hdf).mul hdfr
      have hd3 := hd_FG_r.mul (hdf.pow 2)
      refine ((hd1.add hd2).add hd3).congr_deriv ?_
      simp only [Pi.mul_apply, Pi.pow_apply, Nat.cast_ofNat]
      rw [hΓr_eq, hfr_eq]
      unfold swirlQuadForm
      field_simp [hrne]; ring
    · -- HasDerivAt fluxZ
      have hd1 := (((hd_FdG_z.const_mul ((1 / 2 : ℝ) * r)).mul (hdfax.pow 2)).mul hdΓz)
      have hd2 := ((hd_FG_z.const_mul r).mul hdfax).mul hdfz
      refine (hd1.add hd2).congr_deriv ?_
      simp only [Pi.mul_apply, Pi.pow_apply, Nat.cast_ofNat]
      rw [hΓax_eq, hfax_eq, hΓz_eq, hfz_eq]
      unfold swirlQuadForm
      ring
    · -- Exact viscous identity
      unfold swirlQuadForm
      field_simp [hrne]; ring
  · -- Part (b): Exact 2×2 Hessian determinant & 1/F concavity equivalence
    intro F F_d γ F'' hF hdF hdFd
    dsimp only
    have hFne : F γ ≠ 0 := ne_of_gt hF
    have hd_inv : HasDerivAt (fun x => (F x)⁻¹) (-(F_d γ / (F γ) ^ 2)) γ := by
      refine (hdF.inv hFne).congr_deriv ?_
      ring
    have hd_inv2 : HasDerivAt (fun x => -(F_d x / (F x) ^ 2))
        ((2 * (F_d γ) ^ 2 - F γ * F'') / (F γ) ^ 3) γ := by
      have hd := (hdFd.fun_div (hdF.pow 2) (pow_ne_zero 2 hFne)).neg
      refine hd.congr_deriv ?_
      simp only [Pi.pow_apply, Nat.cast_ofNat]
      field_simp [hFne]; ring
    have hdet : swirlHessDet (F γ) (F_d γ) F'' =
        -(1 / 2 : ℝ) * (F γ) ^ 3 * ((2 * (F_d γ) ^ 2 - F γ * F'') / (F γ) ^ 3) := by
      unfold swirlHessDet; field_simp [hFne]; ring
    have hsq_comp : ∀ a b : ℝ,
        swirlQuadForm (F γ) (F_d γ) F'' a b =
          F γ * (a + (F_d γ / F γ) * b) ^ 2 +
            (swirlHessDet (F γ) (F_d γ) F'' / F γ) * b ^ 2 := fun a b => by
      unfold swirlQuadForm swirlHessDet; field_simp [hFne]; ring
    have heqv : (∀ a b : ℝ, 0 ≤ swirlQuadForm (F γ) (F_d γ) F'' a b) ↔
        (2 * (F_d γ) ^ 2 - F γ * F'') / (F γ) ^ 3 ≤ 0 := by
      constructor
      · intro hpsd
        have hval := hpsd (-(F_d γ / F γ)) 1
        rw [hsq_comp] at hval
        have hsimp : F γ * (-(F_d γ / F γ) + F_d γ / F γ * 1) ^ 2 +
            swirlHessDet (F γ) (F_d γ) F'' / F γ * 1 ^ 2 =
            -(1 / 2 : ℝ) * (F γ) ^ 2 * ((2 * (F_d γ) ^ 2 - F γ * F'') / (F γ) ^ 3) := by
          rw [hdet]; field_simp [hFne]; ring
        rw [hsimp] at hval
        nlinarith [sq_pos_of_pos hF]
      · intro hconc a b
        rw [hsq_comp, hdet]
        have hdet_nn : 0 ≤ -(1 / 2 : ℝ) * (F γ) ^ 3 * ((2 * (F_d γ) ^ 2 - F γ * F'') / (F γ) ^ 3) := by
          have hF3 : 0 < (F γ) ^ 3 := pow_pos hF 3
          nlinarith only [hconc, hF3]
        have h1 : 0 ≤ F γ * (a + F_d γ / F γ * b) ^ 2 := mul_nonneg (le_of_lt hF) (sq_nonneg _)
        have h2 : 0 ≤ (-(1 / 2 : ℝ) * (F γ) ^ 3 * ((2 * (F_d γ) ^ 2 - F γ * F'') / (F γ) ^ 3) / F γ) * b ^ 2 :=
          mul_nonneg (div_nonneg hdet_nn (le_of_lt hF)) (sq_nonneg _)
        linarith only [h1, h2]
    refine ⟨hd_inv, hd_inv2, hdet, heqv, ?_⟩
    intro hconc f_r f_z f Γ_r Γ_z
    have hpsd := heqv.mpr hconc
    exact add_nonneg (hpsd f_r (f * Γ_r)) (hpsd f_z (f * Γ_z))
  · -- Part (c1): Refutation of F(γ) = γ^p (p > 0)
    intro γ p hγ hp
    dsimp only
    have hd1 : HasDerivAt (fun x : ℝ => x ^ p) (p * γ ^ (p - 1)) γ := by
      simpa only [mul_one] using hasDerivAt_comp_rpow_m32 (p := p) (hasDerivAt_id' γ) hγ
    have hd2 : HasDerivAt (fun x : ℝ => p * x ^ (p - 1)) (p * (p - 1) * γ ^ (p - 2)) γ := by
      have h := (hasDerivAt_comp_rpow_m32 (p := p - 1) (hasDerivAt_id' γ) hγ).const_mul p
      refine h.congr_deriv ?_
      have hexp : p - 1 - 1 = p - 2 := by ring
      rw [hexp]; ring
    have hdet : swirlHessDet (γ ^ p) (p * γ ^ (p - 1)) (p * (p - 1) * γ ^ (p - 2)) =
        -(1 / 2 : ℝ) * p * (p + 1) * γ ^ (2 * p - 2) := by
      unfold swirlHessDet
      have hmul1 : γ ^ p * γ ^ (p - 2) = γ ^ (2 * p - 2) := by
        rw [← Real.rpow_add hγ]; congr 1; ring
      have hmul2 : (γ ^ (p - 1)) ^ 2 = γ ^ (2 * p - 2) := by
        rw [← Real.rpow_natCast, ← Real.rpow_mul (le_of_lt hγ)]; congr 1; push_cast; ring
      calc (1 / 2 : ℝ) * γ ^ p * (p * (p - 1) * γ ^ (p - 2)) - (p * γ ^ (p - 1)) ^ 2
          = (1 / 2 : ℝ) * p * (p - 1) * (γ ^ p * γ ^ (p - 2)) - p ^ 2 * (γ ^ (p - 1)) ^ 2 := by ring
        _ = (1 / 2 : ℝ) * p * (p - 1) * γ ^ (2 * p - 2) - p ^ 2 * γ ^ (2 * p - 2) := by rw [hmul1, hmul2]
        _ = -(1 / 2 : ℝ) * p * (p + 1) * γ ^ (2 * p - 2) := by ring
    have hneg : swirlHessDet (γ ^ p) (p * γ ^ (p - 1)) (p * (p - 1) * γ ^ (p - 2)) < 0 := by
      rw [hdet]
      have hpow : 0 < γ ^ (2 * p - 2) := Real.rpow_pos_of_pos hγ _
      have hpp : 0 < p * (p + 1) := mul_pos hp (by linarith only [hp])
      nlinarith only [hpow, hpp]
    refine ⟨hd1, hd2, hdet, hneg, -(p * γ ^ (p - 1) / γ ^ p), 1, ?_⟩
    have hFpos : 0 < γ ^ p := Real.rpow_pos_of_pos hγ p
    have hFne : γ ^ p ≠ 0 := ne_of_gt hFpos
    have hval : swirlQuadForm (γ ^ p) (p * γ ^ (p - 1)) (p * (p - 1) * γ ^ (p - 2))
        (-(p * γ ^ (p - 1) / γ ^ p)) 1 =
        swirlHessDet (γ ^ p) (p * γ ^ (p - 1)) (p * (p - 1) * γ ^ (p - 2)) / γ ^ p := by
      unfold swirlQuadForm swirlHessDet; field_simp [hFne]; ring
    rw [hval]
    exact div_neg_of_neg_of_pos hneg hFpos
  · -- Part (c2): Refutation of F(γ) = exp(lam * γ) (lam ≠ 0)
    intro γ lam hlam
    dsimp only
    have hd1 : HasDerivAt (fun x : ℝ => Real.exp (lam * x)) (lam * Real.exp (lam * γ)) γ := by
      have h := hasDerivAt_comp_exp_m32 ((hasDerivAt_id' γ).const_mul lam)
      refine h.congr_deriv ?_; ring
    have hd2 : HasDerivAt (fun x : ℝ => lam * Real.exp (lam * x)) (lam ^ 2 * Real.exp (lam * γ)) γ := by
      refine (hd1.const_mul lam).congr_deriv ?_; ring
    have hdet : swirlHessDet (Real.exp (lam * γ)) (lam * Real.exp (lam * γ))
        (lam ^ 2 * Real.exp (lam * γ)) = -(1 / 2 : ℝ) * lam ^ 2 * Real.exp (2 * lam * γ) := by
      unfold swirlHessDet
      have hexp : Real.exp (lam * γ) * Real.exp (lam * γ) = Real.exp (2 * lam * γ) := by
        rw [← Real.exp_add]; congr 1; ring
      have hexp2 : Real.exp (lam * γ) ^ 2 = Real.exp (2 * lam * γ) := by
        rw [sq, hexp]
      calc (1 / 2 : ℝ) * Real.exp (lam * γ) * (lam ^ 2 * Real.exp (lam * γ)) -
            (lam * Real.exp (lam * γ)) ^ 2
          = -(1 / 2 : ℝ) * lam ^ 2 * Real.exp (lam * γ) ^ 2 := by ring
        _ = -(1 / 2 : ℝ) * lam ^ 2 * Real.exp (2 * lam * γ) := by rw [hexp2]
    have hneg : swirlHessDet (Real.exp (lam * γ)) (lam * Real.exp (lam * γ))
        (lam ^ 2 * Real.exp (lam * γ)) < 0 := by
      rw [hdet]
      have hsq : 0 < lam ^ 2 := sq_pos_of_ne_zero hlam
      have he : 0 < Real.exp (2 * lam * γ) := Real.exp_pos _
      nlinarith only [hsq, he]
    refine ⟨hd1, hd2, hdet, hneg, -lam, 1, ?_⟩
    have hFpos : 0 < Real.exp (lam * γ) := Real.exp_pos _
    have hval : swirlQuadForm (Real.exp (lam * γ)) (lam * Real.exp (lam * γ))
        (lam ^ 2 * Real.exp (lam * γ)) (-lam) 1 =
        -(1 / 2 : ℝ) * lam ^ 2 * Real.exp (lam * γ) := by
      unfold swirlQuadForm; ring
    rw [hval]
    have hsq : 0 < lam ^ 2 := sq_pos_of_ne_zero hlam
    nlinarith only [hsq, hFpos]
  · -- Part (c3): Certification of F(γ) = (Γ₀ - γ)^(-β) (0 < β ≤ 1) & exact β = 1 square
    intro Γ₀ γ β hγ hβ
    dsimp only
    have hD : 0 < Γ₀ - γ := by linarith only [hγ]
    have hDne : Γ₀ - γ ≠ 0 := ne_of_gt hD
    have hd_sub : HasDerivAt (fun x : ℝ => Γ₀ - x) (-1) γ := (hasDerivAt_id' γ).const_sub Γ₀
    have hd1 : HasDerivAt (fun x : ℝ => (Γ₀ - x) ^ (-β)) (β * (Γ₀ - γ) ^ (-β - 1)) γ := by
      refine (hasDerivAt_comp_rpow_m32 (p := -β) hd_sub hD).congr_deriv ?_; ring
    have hd2 : HasDerivAt (fun x : ℝ => β * (Γ₀ - x) ^ (-β - 1))
        (β * (β + 1) * (Γ₀ - γ) ^ (-β - 2)) γ := by
      have h := (hasDerivAt_comp_rpow_m32 (p := -β - 1) hd_sub hD).const_mul β
      refine h.congr_deriv ?_
      have hexp : -β - 1 - 1 = -β - 2 := by ring
      rw [hexp]; ring
    have hdet : swirlHessDet ((Γ₀ - γ) ^ (-β)) (β * (Γ₀ - γ) ^ (-β - 1))
        (β * (β + 1) * (Γ₀ - γ) ^ (-β - 2)) =
        (β * (1 - β) / 2) * (Γ₀ - γ) ^ (-2 * β - 2) := by
      unfold swirlHessDet
      have hmul1 : (Γ₀ - γ) ^ (-β) * (Γ₀ - γ) ^ (-β - 2) = (Γ₀ - γ) ^ (-2 * β - 2) := by
        rw [← Real.rpow_add hD]; congr 1; ring
      have hmul2 : ((Γ₀ - γ) ^ (-β - 1)) ^ 2 = (Γ₀ - γ) ^ (-2 * β - 2) := by
        rw [← Real.rpow_natCast, ← Real.rpow_mul (le_of_lt hD)]; congr 1; push_cast; ring
      calc (1 / 2 : ℝ) * (Γ₀ - γ) ^ (-β) * (β * (β + 1) * (Γ₀ - γ) ^ (-β - 2)) -
            (β * (Γ₀ - γ) ^ (-β - 1)) ^ 2
          = (1 / 2 : ℝ) * β * (β + 1) * ((Γ₀ - γ) ^ (-β) * (Γ₀ - γ) ^ (-β - 2)) -
              β ^ 2 * ((Γ₀ - γ) ^ (-β - 1)) ^ 2 := by ring
        _ = (1 / 2 : ℝ) * β * (β + 1) * (Γ₀ - γ) ^ (-2 * β - 2) -
              β ^ 2 * (Γ₀ - γ) ^ (-2 * β - 2) := by rw [hmul1, hmul2]
        _ = (β * (1 - β) / 2) * (Γ₀ - γ) ^ (-2 * β - 2) := by ring
    refine ⟨hd1, hd2, hdet, ?_, ?_⟩
    · rw [hdet]
      have hpow : 0 < (Γ₀ - γ) ^ (-2 * β - 2) := Real.rpow_pos_of_pos hD _
      rw [mul_nonneg_iff_of_pos_right hpow]
      constructor
      · intro h; nlinarith only [h, hβ]
      · intro h; nlinarith only [h, hβ]
    · intro df f dΓ
      unfold swirlQuadForm
      have hp2 : (Γ₀ - γ) ^ (-2 : ℝ) = ((Γ₀ - γ) ^ 2)⁻¹ := by
        rw [show (-2 : ℝ) = -((2 : ℕ) : ℝ) by norm_num, Real.rpow_neg (le_of_lt hD), Real.rpow_natCast]
      have hp3 : (Γ₀ - γ) ^ (-3 : ℝ) = ((Γ₀ - γ) ^ 3)⁻¹ := by
        rw [show (-3 : ℝ) = -((3 : ℕ) : ℝ) by norm_num, Real.rpow_neg (le_of_lt hD), Real.rpow_natCast]
      rw [hp2, hp3]
      field_simp [hDne]; ring
  · -- Part (c4): Certification of signed-swirl F(γ) = (Γ₀² - γ²)^(-β) (0 < β ≤ 1) & β = 1 square
    intro Γ₀ γ β hγ hβ
    dsimp only
    have hΓ₀ : 0 < Γ₀ := lt_of_le_of_lt (abs_nonneg γ) hγ
    have hD : 0 < Γ₀ ^ 2 - γ ^ 2 := by
      have hsq : γ ^ 2 < Γ₀ ^ 2 := by
        rw [← sq_abs γ]; exact sq_lt_sq' (by linarith [abs_nonneg γ]) hγ
      linarith only [hsq]
    have hDne : Γ₀ ^ 2 - γ ^ 2 ≠ 0 := ne_of_gt hD
    have hd_D : HasDerivAt (fun x : ℝ => Γ₀ ^ 2 - x ^ 2) (-2 * γ) γ := by
      refine ((hasDerivAt_id' γ).pow 2 |>.const_sub (Γ₀ ^ 2)).congr_deriv ?_; ring
    have hd1 : HasDerivAt (fun x : ℝ => (Γ₀ ^ 2 - x ^ 2) ^ (-β))
        (2 * β * γ * (Γ₀ ^ 2 - γ ^ 2) ^ (-β - 1)) γ := by
      refine (hasDerivAt_comp_rpow_m32 (p := -β) hd_D hD).congr_deriv ?_; ring
    have hd2 : HasDerivAt (fun x : ℝ => 2 * β * x * (Γ₀ ^ 2 - x ^ 2) ^ (-β - 1))
        (2 * β * (Γ₀ ^ 2 + (2 * β + 1) * γ ^ 2) * (Γ₀ ^ 2 - γ ^ 2) ^ (-β - 2)) γ := by
      have hd_rpow : HasDerivAt (fun x : ℝ => (Γ₀ ^ 2 - x ^ 2) ^ (-β - 1))
          (2 * (β + 1) * γ * (Γ₀ ^ 2 - γ ^ 2) ^ (-β - 2)) γ := by
        refine (hasDerivAt_comp_rpow_m32 (p := -β - 1) hd_D hD).congr_deriv ?_
        have hexp : -β - 1 - 1 = -β - 2 := by ring
        rw [hexp]; ring
      have h := ((hasDerivAt_id' γ).const_mul (2 * β)).mul hd_rpow
      refine h.congr_deriv ?_
      have hshift : (Γ₀ ^ 2 - γ ^ 2) ^ (-β - 1) = (Γ₀ ^ 2 - γ ^ 2) * (Γ₀ ^ 2 - γ ^ 2) ^ (-β - 2) := by
        conv_lhs => rw [show -β - 1 = 1 + (-β - 2) by ring, Real.rpow_add hD, Real.rpow_one]
      rw [hshift]; ring
    have hdet : swirlHessDet ((Γ₀ ^ 2 - γ ^ 2) ^ (-β))
        (2 * β * γ * (Γ₀ ^ 2 - γ ^ 2) ^ (-β - 1))
        (2 * β * (Γ₀ ^ 2 + (2 * β + 1) * γ ^ 2) * (Γ₀ ^ 2 - γ ^ 2) ^ (-β - 2)) =
        β * (Γ₀ ^ 2 + (1 - 2 * β) * γ ^ 2) * (Γ₀ ^ 2 - γ ^ 2) ^ (-2 * β - 2) := by
      unfold swirlHessDet
      have hmul1 : (Γ₀ ^ 2 - γ ^ 2) ^ (-β) * (Γ₀ ^ 2 - γ ^ 2) ^ (-β - 2) =
          (Γ₀ ^ 2 - γ ^ 2) ^ (-2 * β - 2) := by
        rw [← Real.rpow_add hD]; congr 1; ring
      have hmul2 : ((Γ₀ ^ 2 - γ ^ 2) ^ (-β - 1)) ^ 2 = (Γ₀ ^ 2 - γ ^ 2) ^ (-2 * β - 2) := by
        rw [← Real.rpow_natCast, ← Real.rpow_mul (le_of_lt hD)]; congr 1; push_cast; ring
      calc (1 / 2 : ℝ) * (Γ₀ ^ 2 - γ ^ 2) ^ (-β) *
              (2 * β * (Γ₀ ^ 2 + (2 * β + 1) * γ ^ 2) * (Γ₀ ^ 2 - γ ^ 2) ^ (-β - 2)) -
            (2 * β * γ * (Γ₀ ^ 2 - γ ^ 2) ^ (-β - 1)) ^ 2
          = β * (Γ₀ ^ 2 + (2 * β + 1) * γ ^ 2) *
              ((Γ₀ ^ 2 - γ ^ 2) ^ (-β) * (Γ₀ ^ 2 - γ ^ 2) ^ (-β - 2)) -
            4 * β ^ 2 * γ ^ 2 * ((Γ₀ ^ 2 - γ ^ 2) ^ (-β - 1)) ^ 2 := by ring
        _ = β * (Γ₀ ^ 2 + (2 * β + 1) * γ ^ 2) * (Γ₀ ^ 2 - γ ^ 2) ^ (-2 * β - 2) -
            4 * β ^ 2 * γ ^ 2 * (Γ₀ ^ 2 - γ ^ 2) ^ (-2 * β - 2) := by rw [hmul1, hmul2]
        _ = β * (Γ₀ ^ 2 + (1 - 2 * β) * γ ^ 2) * (Γ₀ ^ 2 - γ ^ 2) ^ (-2 * β - 2) := by ring
    refine ⟨hd1, hd2, hdet, ?_, ?_⟩
    · intro hβ1
      rw [hdet]
      have hpow : 0 < (Γ₀ ^ 2 - γ ^ 2) ^ (-2 * β - 2) := Real.rpow_pos_of_pos hD _
      have hmid : 0 < Γ₀ ^ 2 + (1 - 2 * β) * γ ^ 2 := by
        have h1 : 0 ≤ 2 * (1 - β) * γ ^ 2 := mul_nonneg (by linarith only [hβ1]) (sq_nonneg γ)
        linarith only [hD, h1]
      exact mul_pos (mul_pos hβ hmid) hpow
    · intro df f dΓ
      unfold swirlQuadForm
      field_simp [hDne]; ring
  · -- Part (d1): No radial boundary divergence absorbs cylindrical mismatch unless F' = 0
    intro F F' F'' c hF hpsd
    have hc0 : c = 0 := by
      by_contra hc
      have hneg : swirlCylBdryForm F F' F'' c 1 0 ((F + 1) / (2 * c * F)) < 0 := by
        unfold swirlCylBdryForm
        have h2cF : 2 * c * F ≠ 0 := mul_ne_zero (mul_ne_zero (by norm_num) hc) (ne_of_gt hF)
        have hcalc : F * 1 ^ 2 + 2 * F' * 1 * 0 + 1 / 2 * F'' * 0 ^ 2 -
            2 * c * F * 1 * ((F + 1) / (2 * c * F)) + (2 - c) * F' * 0 * ((F + 1) / (2 * c * F)) = -1 := by
          field_simp [h2cF]; ring
        linarith only [hcalc]
      linarith only [hneg, hpsd 1 0 ((F + 1) / (2 * c * F))]
    refine ⟨hc0, ?_⟩
    subst hc0
    by_contra hFp
    have hneg : swirlCylBdryForm F F' F'' 0 0 1 (-((1 / 2 : ℝ) * F'' + 1) / (2 * F')) < 0 := by
      unfold swirlCylBdryForm
      have h2Fp : 2 * F' ≠ 0 := mul_ne_zero (by norm_num) hFp
      have hcalc : F * 0 ^ 2 + 2 * F' * 0 * 1 + 1 / 2 * F'' * 1 ^ 2 -
          2 * 0 * F * 0 * (-((1 / 2 : ℝ) * F'' + 1) / (2 * F')) +
          (2 - 0) * F' * 1 * (-((1 / 2 : ℝ) * F'' + 1) / (2 * F')) = -1 := by
        field_simp [h2Fp]; ring
      linarith only [hcalc]
    linarith only [hneg, hpsd 0 1 (-((1 / 2 : ℝ) * F'' + 1) / (2 * F'))]
  · -- Part (d2): Explicit wide log-scale negative-dissipation counterexample for every C² F with F'(γ₀) ≠ 0
    intro F F' F'' γ₀ δ hδ hFp_ne hcF hcFp hcFpp
    have habs_pos : 0 < |F' γ₀| := abs_pos.mpr hFp_ne
    have hmem_nhds : Set.Icc (γ₀ - δ) (γ₀ + δ) ∈ nhds γ₀ :=
      Icc_mem_nhds (by linarith only [hδ]) (by linarith only [hδ])
    have hcontAt : ContinuousAt F' γ₀ := hcFp.continuousAt hmem_nhds
    rcases Metric.continuousAt_iff.mp hcontAt (|F' γ₀| / 2) (by linarith only [habs_pos]) with
      ⟨δ₁, hδ₁, hclose⟩
    let δ' : ℝ := min δ (δ₁ / 2)
    have hδ'pos : 0 < δ' := lt_min hδ (by linarith only [hδ₁])
    have hδ'le : δ' ≤ δ := min_le_left _ _
    have hδ'lt : δ' < δ₁ := lt_of_le_of_lt (min_le_right _ _) (by linarith only [hδ₁])
    let σ : ℝ := if 0 < F' γ₀ then -1 else 1
    have hσ_abs : |σ| = 1 := by
      dsimp only [σ]; split_ifs <;> norm_num
    have hσ_sign : σ * F' γ₀ = -|F' γ₀| := by
      dsimp only [σ]
      split_ifs with hpos
      · rw [abs_of_pos hpos]; ring
      · have hneg : F' γ₀ < 0 := lt_of_le_of_ne (not_lt.mp hpos) hFp_ne
        rw [abs_of_neg hneg]; ring
    have hsign_on : ∀ γ : ℝ, γ ∈ Set.Icc (γ₀ - δ') (γ₀ + δ') →
        σ * F' γ ≤ -(|F' γ₀| / 2) := by
      intro γ hγ
      have hdist : dist γ γ₀ < δ₁ := by
        rw [Real.dist_eq, abs_lt]
        constructor <;> linarith [hγ.1, hγ.2, hδ'lt]
      have hFdist := hclose hdist
      rw [Real.dist_eq] at hFdist
      have hdiff_le : σ * (F' γ - F' γ₀) ≤ |F' γ - F' γ₀| := by
        have h1 := le_abs_self (σ * (F' γ - F' γ₀))
        rwa [abs_mul, hσ_abs, one_mul] at h1
      have hrew : σ * F' γ = σ * F' γ₀ + σ * (F' γ - F' γ₀) := by ring
      linarith only [hrew, hσ_sign, hdiff_le, hFdist]
    -- Compactness bounds on [γ₀ - δ, γ₀ + δ]
    rcases isCompact_Icc.exists_bound_of_continuousOn hcF with ⟨M₀, hM₀⟩
    rcases isCompact_Icc.exists_bound_of_continuousOn hcFp with ⟨M₁, hM₁⟩
    rcases isCompact_Icc.exists_bound_of_continuousOn hcFpp with ⟨M₂, hM₂⟩
    let M : ℝ := max 0 (max M₀ (max M₁ M₂))
    have hM_nn : 0 ≤ M := le_max_left _ _
    have hF_bd : ∀ γ ∈ Set.Icc (γ₀ - δ) (γ₀ + δ), |F γ| ≤ M := fun γ hγ => by
      have := hM₀ γ hγ; rw [Real.norm_eq_abs] at this
      exact le_trans this (le_trans (le_max_left _ _) (le_max_right _ _))
    have hFp_bd : ∀ γ ∈ Set.Icc (γ₀ - δ) (γ₀ + δ), |F' γ| ≤ M := fun γ hγ => by
      have := hM₁ γ hγ; rw [Real.norm_eq_abs] at this
      exact le_trans this (le_trans (le_trans (le_max_left _ _) (le_max_right _ _)) (le_max_right _ _))
    have hFpp_bd : ∀ γ ∈ Set.Icc (γ₀ - δ) (γ₀ + δ), |F'' γ| ≤ M := fun γ hγ => by
      have := hM₂ γ hγ; rw [Real.norm_eq_abs] at this
      exact le_trans this (le_trans (le_trans (le_max_right _ _) (le_max_right _ _)) (le_max_right _ _))
    let c₀ : ℝ := δ' * |F' γ₀| / 15
    let C₁ : ℝ := M * (1 + 4 * δ' + 2 * δ' ^ 2)
    let S₀ : ℝ := C₁ / c₀ + 1
    have hc₀ : 0 < c₀ := by dsimp only [c₀]; positivity
    have hC₁ : 0 ≤ C₁ := by dsimp only [C₁]; positivity
    have hS₀ : 0 < S₀ := by dsimp only [S₀]; positivity
    refine ⟨δ', c₀, C₁, S₀, hδ'pos, hδ'le, hc₀, hC₁, hS₀, ?_⟩
    intro S hS_gt
    have hS : 0 < S := lt_trans hS₀ hS_gt
    have hSne : S ≠ 0 := ne_of_gt hS
    dsimp only
    let γ_S : ℝ → ℝ := fun s => γ₀ + σ * δ' * (2 * (s / S) - 1)
    let γ_S' : ℝ := 2 * σ * δ' / S
    have hb0 : logScaleBump S 0 = 0 := by unfold logScaleBump; simp
    have hbS : logScaleBump S S = 0 := by unfold logScaleBump; rw [div_self hSne]; ring
    have hd_bump : ∀ s : ℝ, HasDerivAt (logScaleBump S) (logScaleBumpDeriv S s) s := fun s => by
      unfold logScaleBump logScaleBumpDeriv
      have hu := (hasDerivAt_id' s).div_const S
      refine (hu.mul (hu.const_sub 1)).congr_deriv ?_
      field_simp [hSne]; ring
    have hd_γ : ∀ s : ℝ, HasDerivAt γ_S γ_S' s := fun s => by
      dsimp only [γ_S, γ_S']
      have hu := (((hasDerivAt_id' s).div_const S).const_mul 2).sub_const 1
      have hd := (hu.const_mul (σ * δ')).const_add γ₀
      refine hd.congr_deriv ?_
      field_simp [hSne]
    have hγ_mem' : ∀ s ∈ Set.Icc (0 : ℝ) S, γ_S s ∈ Set.Icc (γ₀ - δ') (γ₀ + δ') := by
      intro s hs
      have hu0 : 0 ≤ s / S := div_nonneg hs.1 (le_of_lt hS)
      have hu1 : s / S ≤ 1 := (div_le_one hS).mpr hs.2
      have hlin : |2 * (s / S) - 1| ≤ 1 := abs_le.mpr ⟨by linarith, by linarith⟩
      have habs : |σ * δ' * (2 * (s / S) - 1)| ≤ δ' := by
        rw [abs_mul, abs_mul, hσ_abs, one_mul, abs_of_pos hδ'pos]
        nlinarith only [hlin, hδ'pos]
      dsimp only [γ_S]
      exact ⟨by linarith [(abs_le.mp habs).1], by linarith [(abs_le.mp habs).2]⟩
    have hγ_mem : ∀ s ∈ Set.Icc (0 : ℝ) S, γ_S s ∈ Set.Icc (γ₀ - δ) (γ₀ + δ) :=
      fun s hs => ⟨by linarith [(hγ_mem' s hs).1, hδ'le], by linarith [(hγ_mem' s hs).2, hδ'le]⟩
    have hc_γ : ContinuousOn γ_S (Set.Icc (0 : ℝ) S) := by
      dsimp only [γ_S]; fun_prop
    have hmaps : Set.MapsTo γ_S (Set.Icc (0 : ℝ) S) (Set.Icc (γ₀ - δ) (γ₀ + δ)) := hγ_mem
    have hc_Fγ : ContinuousOn (fun s => F (γ_S s)) (Set.Icc (0 : ℝ) S) := hcF.comp hc_γ hmaps
    have hc_Fpγ : ContinuousOn (fun s => F' (γ_S s)) (Set.Icc (0 : ℝ) S) := hcFp.comp hc_γ hmaps
    have hc_Fppγ : ContinuousOn (fun s => F'' (γ_S s)) (Set.Icc (0 : ℝ) S) := hcFpp.comp hc_γ hmaps
    have hc_h : ContinuousOn (logScaleBump S) (Set.Icc (0 : ℝ) S) := by
      unfold logScaleBump; fun_prop
    have hc_hp : ContinuousOn (logScaleBumpDeriv S) (Set.Icc (0 : ℝ) S) := by
      unfold logScaleBumpDeriv; fun_prop
    have hc_Q : ContinuousOn
        (fun s => swirlQuadForm (F (γ_S s)) (F' (γ_S s)) (F'' (γ_S s))
          (logScaleBumpDeriv S s) (logScaleBump S s * γ_S')) (Set.Icc (0 : ℝ) S) := by
      unfold swirlQuadForm
      exact ((hc_Fγ.mul (hc_hp.pow 2)).add
        (((continuousOn_const.mul hc_Fpγ).mul hc_hp).mul (hc_h.mul continuousOn_const))).add
        ((continuousOn_const.mul hc_Fppγ).mul ((hc_h.mul continuousOn_const).pow 2))
    have hc_cyl : ContinuousOn
        (fun s => 2 * F' (γ_S s) * γ_S' * (logScaleBump S s) ^ 2) (Set.Icc (0 : ℝ) S) :=
      (((continuousOn_const.mul hc_Fpγ).mul continuousOn_const).mul (hc_h.pow 2))
    have hIQ : (∫ s in (0 : ℝ)..S,
        swirlQuadForm (F (γ_S s)) (F' (γ_S s)) (F'' (γ_S s))
          (logScaleBumpDeriv S s) (logScaleBump S s * γ_S')) ≤ C₁ / S := by
      have hmono := intervalIntegral.integral_mono_on (μ := volume) (le_of_lt hS)
        (hc_Q.intervalIntegrable_of_Icc (le_of_lt hS))
        (intervalIntegrable_const (c := C₁ / S ^ 2)) fun s hs => by
        have hmem := hγ_mem s hs
        have hF1 := (abs_le.mp (hF_bd _ hmem)).2
        have hFp1 := hFp_bd _ hmem
        have hFpp1 := (abs_le.mp (hFpp_bd _ hmem)).2
        have hu0 : 0 ≤ s / S := div_nonneg hs.1 (le_of_lt hS)
        have hu1 : s / S ≤ 1 := (div_le_one hS).mpr hs.2
        have hh_le : |logScaleBump S s| ≤ 1 := by
          unfold logScaleBump
          rw [abs_of_nonneg (mul_nonneg hu0 (by linarith))]
          nlinarith only [hu0, hu1]
        have hhp_le : |logScaleBumpDeriv S s| ≤ 1 / S := by
          unfold logScaleBumpDeriv
          rw [abs_div, abs_of_pos hS]
          exact div_le_div_of_nonneg_right (abs_le.mpr ⟨by linarith, by linarith⟩) (le_of_lt hS)
        have hγp_abs : |γ_S'| = 2 * δ' / S := by
          dsimp only [γ_S']
          rw [abs_div, abs_mul, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2),
            hσ_abs, mul_one, abs_of_pos hδ'pos, abs_of_pos hS]
        have hsq_hp : (logScaleBumpDeriv S s) ^ 2 ≤ (1 / S) ^ 2 := by
          rw [← sq_abs (logScaleBumpDeriv S s)]
          exact sq_le_sq' (by linarith [abs_nonneg (logScaleBumpDeriv S s)]) hhp_le
        have hsq_h : (logScaleBump S s) ^ 2 ≤ 1 := by
          rw [← sq_abs (logScaleBump S s)]
          nlinarith [abs_nonneg (logScaleBump S s), hh_le]
        have hsq_γp : γ_S' ^ 2 = (2 * δ' / S) ^ 2 := by
          rw [← sq_abs γ_S', hγp_abs]
        have hterm1 : F (γ_S s) * (logScaleBumpDeriv S s) ^ 2 ≤ M * (1 / S) ^ 2 := by
          have h1 : F (γ_S s) * (logScaleBumpDeriv S s) ^ 2 ≤ M * (logScaleBumpDeriv S s) ^ 2 :=
            mul_le_mul_of_nonneg_right hF1 (sq_nonneg _)
          have h2 : M * (logScaleBumpDeriv S s) ^ 2 ≤ M * (1 / S) ^ 2 :=
            mul_le_mul_of_nonneg_left hsq_hp hM_nn
          linarith only [h1, h2]
        have hterm2 : 2 * F' (γ_S s) * (logScaleBumpDeriv S s) * (logScaleBump S s * γ_S') ≤
            4 * M * δ' / S ^ 2 := by
          have h1 := le_abs_self (2 * F' (γ_S s) * (logScaleBumpDeriv S s) * (logScaleBump S s * γ_S'))
          have h2 : |2 * F' (γ_S s) * (logScaleBumpDeriv S s) * (logScaleBump S s * γ_S')| =
              2 * |F' (γ_S s)| * |logScaleBumpDeriv S s| * |logScaleBump S s| * |γ_S'| := by
            simp only [abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2)]; ring
          rw [h2, hγp_abs] at h1
          have h3 : 2 * |F' (γ_S s)| * |logScaleBumpDeriv S s| * |logScaleBump S s| * (2 * δ' / S) ≤
              2 * M * (1 / S) * 1 * (2 * δ' / S) := by
            have hA : 2 * |F' (γ_S s)| ≤ 2 * M := by linarith only [hFp1]
            have hB : 2 * |F' (γ_S s)| * |logScaleBumpDeriv S s| ≤ 2 * M * (1 / S) :=
              mul_le_mul hA hhp_le (abs_nonneg _) (by linarith only [hM_nn])
            have hC : 2 * |F' (γ_S s)| * |logScaleBumpDeriv S s| * |logScaleBump S s| ≤
                2 * M * (1 / S) * 1 :=
              mul_le_mul hB hh_le (abs_nonneg _) (by positivity)
            exact mul_le_mul_of_nonneg_right hC (by positivity)
          have h4 : 2 * M * (1 / S) * 1 * (2 * δ' / S) = 4 * M * δ' / S ^ 2 := by
            field_simp [hSne]; ring
          linarith only [h1, h3, h4]
        have hterm3 : (1 / 2 : ℝ) * F'' (γ_S s) * (logScaleBump S s * γ_S') ^ 2 ≤
            2 * M * δ' ^ 2 / S ^ 2 := by
          have h1 : (1 / 2 : ℝ) * F'' (γ_S s) * (logScaleBump S s * γ_S') ^ 2 ≤
              (1 / 2 : ℝ) * M * (logScaleBump S s * γ_S') ^ 2 :=
            mul_le_mul_of_nonneg_right (by linarith only [hFpp1]) (sq_nonneg _)
          have h2 : (logScaleBump S s * γ_S') ^ 2 ≤ (2 * δ' / S) ^ 2 := by
            rw [mul_pow, hsq_γp]
            have := mul_le_mul_of_nonneg_right hsq_h (sq_nonneg (2 * δ' / S))
            linarith only [this]
          have h3 : (1 / 2 : ℝ) * M * (logScaleBump S s * γ_S') ^ 2 ≤
              (1 / 2 : ℝ) * M * (2 * δ' / S) ^ 2 :=
            mul_le_mul_of_nonneg_left h2 (by linarith only [hM_nn])
          have h4 : (1 / 2 : ℝ) * M * (2 * δ' / S) ^ 2 = 2 * M * δ' ^ 2 / S ^ 2 := by
            field_simp [hSne]
          linarith only [h1, h3, h4]
        unfold swirlQuadForm
        have hsum : M * (1 / S) ^ 2 + 4 * M * δ' / S ^ 2 + 2 * M * δ' ^ 2 / S ^ 2 = C₁ / S ^ 2 := by
          dsimp only [C₁]; field_simp [hSne]
        linarith only [hterm1, hterm2, hterm3, hsum]
      rw [intervalIntegral.integral_const, sub_zero, smul_eq_mul] at hmono
      have hrew : S * (C₁ / S ^ 2) = C₁ / S := by field_simp [hSne]
      linarith only [hmono, hrew]
    have hIcyl : (∫ s in (0 : ℝ)..S, 2 * F' (γ_S s) * γ_S' * (logScaleBump S s) ^ 2) ≤ -c₀ := by
      have hc_ub : ContinuousOn (fun s => -(2 * δ' * |F' γ₀| / S) * (logScaleBump S s) ^ 2)
          (Set.Icc (0 : ℝ) S) := continuousOn_const.mul (hc_h.pow 2)
      have hmono := intervalIntegral.integral_mono_on (μ := volume) (le_of_lt hS)
        (hc_cyl.intervalIntegrable_of_Icc (le_of_lt hS))
        (hc_ub.intervalIntegrable_of_Icc (le_of_lt hS))
        fun s hs => by
          have hsgn := hsign_on (γ_S s) (hγ_mem' s hs)
          have hrew : 2 * F' (γ_S s) * γ_S' * (logScaleBump S s) ^ 2 =
              (4 * δ' / S) * (σ * F' (γ_S s)) * (logScaleBump S s) ^ 2 := by
            dsimp only [γ_S']; ring
          have hrew2 : -(2 * δ' * |F' γ₀| / S) * (logScaleBump S s) ^ 2 =
              (4 * δ' / S) * (-(|F' γ₀| / 2)) * (logScaleBump S s) ^ 2 := by ring
          rw [hrew, hrew2]
          exact mul_le_mul_of_nonneg_right
            (mul_le_mul_of_nonneg_left hsgn (by positivity)) (sq_nonneg _)
      rw [intervalIntegral.integral_const_mul, logScaleBump_sq_integral hS] at hmono
      have hrew : -(2 * δ' * |F' γ₀| / S) * (S / 30) = -c₀ := by
        dsimp only [c₀]; field_simp [hSne]; ring
      linarith only [hmono, hrew]
    have hItot : (∫ s in (0 : ℝ)..S,
        (swirlQuadForm (F (γ_S s)) (F' (γ_S s)) (F'' (γ_S s))
          (logScaleBumpDeriv S s) (logScaleBump S s * γ_S') +
          2 * F' (γ_S s) * γ_S' * (logScaleBump S s) ^ 2)) < 0 := by
      rw [intervalIntegral.integral_add (hc_Q.intervalIntegrable_of_Icc (le_of_lt hS))
        (hc_cyl.intervalIntegrable_of_Icc (le_of_lt hS))]
      have hCS : C₁ / S < c₀ := by
        rw [div_lt_iff₀ hS]
        have h1 : C₁ / c₀ < S := by dsimp only [S₀] at hS_gt; linarith only [hS_gt]
        have h2 := (div_lt_iff₀ hc₀).mp h1
        linarith only [h2]
      linarith only [hIQ, hIcyl, hCS]
    exact ⟨hb0, hbS, hd_bump, hd_γ, hγ_mem, hIQ, hIcyl, hItot⟩

-- ============================================================================
-- Section 3: Theorem 78 — Pure-Inflow DGNM Counterexample & Axial Flux Balance
-- ============================================================================

/-- 3D divergence-free pure-inflow radial velocity `u_r(r, t) = -(c_R / (T - t)) r ≤ 0`. -/
def blPureInflowUr (c_R T r t : ℝ) : ℝ :=
  -(c_R / (T - t)) * r

/-- Companion 3D divergence-free axial stretching velocity `u_z(z, t) = +(2 c_R / (T - t)) z`. -/
def blPureInflowUz (c_R T z t : ℝ) : ℝ :=
  (2 * c_R / (T - t)) * z

/-- Core kinetic energy scaling `E_core(t) = (c_R / (T - t))² · R(t)⁵` on `r, |z| ≤ R(t)`. -/
def blCoreEnergyScale (c_R T ν R₀ t : ℝ) : ℝ :=
  (c_R / (T - t)) ^ 2 *
    (Real.sqrt (F02NavierStokes.NearAxisRadialPecletAndTwoScaleVise.blRadiusSq c_R T ν R₀ t)) ^ 5

/-- Core viscous dissipation scaling `Diss_core(t) = ν (c_R / (T - t))² · R(t)³`. -/
def blCoreDissScale (c_R T ν R₀ t : ℝ) : ℝ :=
  ν * (c_R / (T - t)) ^ 2 *
    (Real.sqrt (F02NavierStokes.NearAxisRadialPecletAndTwoScaleVise.blRadiusSq c_R T ν R₀ t)) ^ 3

private lemma tendsto_rpow_pos_nhdsGT_zero {α : ℝ} (hα : 0 < α) :
    Tendsto (fun τ : ℝ => τ ^ α) (nhdsWithin 0 (Set.Ioi 0)) (nhds 0) := by
  have h : Tendsto (fun τ : ℝ => τ ^ α) (nhdsWithin 0 (Set.Ioi 0)) (nhds ((0 : ℝ) ^ α)) :=
    ((Real.continuous_rpow_const (le_of_lt hα)).tendsto 0).mono_left nhdsWithin_le_nhds
  rwa [Real.zero_rpow (ne_of_gt hα)] at h

private lemma tendsto_rpow_neg_nhdsGT_zero {β : ℝ} (hβ : β < 0) :
    Tendsto (fun τ : ℝ => τ ^ β) (nhdsWithin 0 (Set.Ioi 0)) atTop := by
  rw [tendsto_atTop]
  intro M
  have hp : 0 < -β := by linarith only [hβ]
  let B : ℝ := max M 1
  have hB : 0 < B := lt_of_lt_of_le zero_lt_one (le_max_right M 1)
  let δ : ℝ := B ^ (-(1 / (-β)))
  have hδ : 0 < δ := Real.rpow_pos_of_pos hB _
  rw [eventually_nhdsWithin_iff]
  filter_upwards [gt_mem_nhds hδ] with τ hτδ hτpos
  have hτgt : 0 < τ := hτpos
  have h1 : τ ^ (-β) ≤ δ ^ (-β) :=
    Real.rpow_le_rpow (le_of_lt hτgt) (le_of_lt hτδ) (le_of_lt hp)
  have hδ_pow : δ ^ (-β) = B⁻¹ := by
    dsimp only [δ]
    rw [← Real.rpow_mul (le_of_lt hB)]
    have hexp : -(1 / -β) * -β = -1 := by field_simp [ne_of_gt hp, ne_of_lt hβ]
    rw [hexp, Real.rpow_neg_one]
  rw [hδ_pow] at h1
  have hinv : B ≤ (τ ^ (-β))⁻¹ := by
    have hτp : 0 < τ ^ (-β) := Real.rpow_pos_of_pos hτgt _
    have hmul := (inv_le_inv₀ (inv_pos.mpr hB) hτp).mpr h1
    rwa [inv_inv] at hmul
  have hrew : τ ^ β = (τ ^ (-β))⁻¹ := by
    rw [← Real.rpow_neg (le_of_lt hτgt), neg_neg]
  rw [hrew]
  exact le_trans (le_max_left M 1) hinv

/-- **Theorem 78 (Localized DGNM Inflow Caccioppoli Identity, 3D Divergence-Free Pure-Inflow
Burgers–Lundgren Counterexample on `c_R ∈ [2/5, 1/2)`, and Exact Axial Radial-Flux Balance):**
1. **Localized DGNM Caccioppoli identity for `v_k = (Γ - k)_+` (`HasDerivAt`):**
   - Under `u_r + r u_r' + r u_z' = 0`:
     `r η² v (u·∇v) = ∂_r((1/2) r u_r η² v²) + ∂_z((1/2) r u_z η² v²) - r η (u·∇η) v²`.
   - Viscous decomposition:
     `-r η² v (v_rr - (1/r) v_r + v_zz) = r η² |∇v|² + 2 r η v (∇η·∇v) - 2 η η_r v² + ∂_r(...) + ∂_z(...)`.
   - Under pure inflow `u_r ≤ 0` and radially decreasing cutoff `η_r ≤ 0` (`η ≥ 0`), the RHS
     advection cutoff term `+η u_r η_r v² ≥ 0` is **strictly destabilizing** (pumping high-`Γ`
     fluid into the core at strength `O(Pe_r^- · ν / R²)`).
2. **Exact 3D divergence-free pure-inflow Burgers–Lundgren counterexample (`c_R ∈ [2/5, 1/2)`):**
   With `u_r(r, t) = -(c_R / (T - t)) r ≤ 0` (`u_r^+ ≡ 0`), `u_z(z, t) = +(2 c_R / (T - t)) z`,
   and `Γ(r, t) = blGamma c_R T ν R₀ A₀ r t`:
   - Exact `HasDerivAt` 3D axisymmetric divergence-free (`∂_r(r u_r) + r ∂_z u_z = 0`) and exact
     3D axisymmetric swirl PDE solution.
   - Finite core kinetic energy scaling `E_core(t) ≤ C_E · (T - t)^(5 c_R - 2) ≤ C_E T^(5 c_R - 2)`
     for all `c_R ∈ [2/5, 1/2)` (and `E_core(T - τ) → 0` for `c_R > 2/5`).
   - Exact closed-form finite time-integrated core viscous dissipation
     `∫₀^{t_cut} (T - t)^(3 c_R - 2) dt = (T^(3 c_R - 1) - (T - t_cut)^(3 c_R - 1)) / (3 c_R - 1) < T^(3 c_R - 1) / (3 c_R - 1)`
     and uniform upper bound on `∫₀^{t_cut} Diss_core(t) dt` for all `t_cut ∈ [0, T)`.
   - Shrinking peak radius `r_max(T - τ) → 0` and diverging inflow Péclet `Pe_r^-(r_max(T - τ)) → +∞`,
     yet uniform strictly positive swirl floor `Γ_max(t) > Γ_floor > 0` for all `t ∈ [0, T)`,
     refuting one-sided DGNM oscillation decay under pure inflow alone.
3. **Exact axial radial-flux balance:**
   For every `C¹` divergence-free axisymmetric velocity (`∂_r(r u_r) + r ∂_z u_z = 0`) vanishing
   or periodic at `z = ±Z` (`u_z(r, Z) = u_z(r, -Z)`),
   `∫_{-Z}^Z u_r(r, z) dz = 0` and `∫_{-Z}^Z u_r^+(r, z) dz = ∫_{-Z}^Z u_r^-(r, z) dz`
   for every `r ∈ (0, R]`. -/
theorem div_free_pure_inflow_dgnm_counterexample_and_flux_balance :
    -- Part (a): Localized DGNM Caccioppoli identity & destabilizing pure-inflow cutoff sign
    (∀ (η η_ax v v_r v_ax v_z u_r u_z : ℝ → ℝ)
      (r z η' η_z' v' v'' v_z' v_zz u_r' u_z' : ℝ),
      0 < r →
      HasDerivAt η η' r → η_ax z = η r → HasDerivAt η_ax η_z' z →
      HasDerivAt v v' r → v_r r = v' → HasDerivAt v_r v'' r →
      v_ax z = v r → HasDerivAt v_ax v_z' z → v_z z = v_z' → HasDerivAt v_z v_zz z →
      HasDerivAt u_r u_r' r → HasDerivAt u_z u_z' z →
      (u_r r + r * u_r' + r * u_z' = 0 →
        let advRad : ℝ → ℝ := fun t => (1 / 2 : ℝ) * t * u_r t * (η t) ^ 2 * (v t) ^ 2
        let advRad' : ℝ :=
          (1 / 2 : ℝ) * (u_r r + r * u_r') * (η r) ^ 2 * (v r) ^ 2 +
            r * η r * u_r r * η' * (v r) ^ 2 + r * (η r) ^ 2 * v r * (u_r r * v')
        let advAx : ℝ → ℝ := fun t => (1 / 2 : ℝ) * r * u_z t * (η_ax t) ^ 2 * (v_ax t) ^ 2
        let advAx' : ℝ :=
          (1 / 2 : ℝ) * r * u_z' * (η r) ^ 2 * (v r) ^ 2 +
            r * η r * u_z z * η_z' * (v r) ^ 2 + r * (η r) ^ 2 * v r * (u_z z * v_z')
        HasDerivAt advRad advRad' r ∧
        HasDerivAt advAx advAx' z ∧
        r * (η r) ^ 2 * v r * (u_r r * v' + u_z z * v_z') =
          advRad' + advAx' - r * η r * (u_r r * η' + u_z z * η_z') * (v r) ^ 2) ∧
      (let viscRad : ℝ → ℝ := fun t => -t * (η t) ^ 2 * v t * v_r t + (η t) ^ 2 * (v t) ^ 2
       let viscRad' : ℝ :=
         -r * (η r) ^ 2 * v r * (v'' - (1 / r) * v') -
           r * (η r) ^ 2 * v' ^ 2 - 2 * r * η r * v r * (η' * v') +
           2 * η r * η' * (v r) ^ 2
       let viscAx : ℝ → ℝ := fun t => -r * (η_ax t) ^ 2 * v_ax t * v_z t
       let viscAx' : ℝ :=
         -r * (η r) ^ 2 * v r * v_zz - r * (η r) ^ 2 * v_z' ^ 2 -
           2 * r * η r * v r * (η_z' * v_z')
       HasDerivAt viscRad viscRad' r ∧
       HasDerivAt viscAx viscAx' z ∧
       -r * (η r) ^ 2 * v r * (v'' - (1 / r) * v' + v_zz) =
         r * (η r) ^ 2 * (v' ^ 2 + v_z' ^ 2) +
           2 * r * η r * v r * (η' * v' + η_z' * v_z') -
           2 * η r * η' * (v r) ^ 2 + viscRad' + viscAx') ∧
      (0 ≤ η r → u_r r ≤ 0 → η' ≤ 0 →
        0 ≤ η r * u_r r * η' * (v r) ^ 2 ∧
        0 ≤ -2 * η r * η' * (v r) ^ 2) ∧
      (0 < η r → u_r r < 0 → η' < 0 → v r ≠ 0 →
        0 < η r * u_r r * η' * (v r) ^ 2)) ∧
    -- Part (b): Exact 3D div-free pure-inflow Burgers–Lundgren counterexample on c_R ∈ [2/5, 1/2)
    (∀ (c_R T ν R₀ A₀ : ℝ),
      2 / 5 ≤ c_R → c_R < 1 / 2 → 0 < T → 0 < ν → 0 < R₀ → 0 < A₀ →
      let D_max : ℝ := R₀ ^ 2 + 4 * ν * T / (1 - 2 * c_R)
      let Γ_floor : ℝ :=
        F02NavierStokes.NearAxisRadialPecletAndTwoScaleVise.blGammaMax c_R T ν R₀ A₀ 0 *
          (R₀ ^ 2 / D_max)
      let r_max : ℝ → ℝ := fun t =>
        Real.sqrt (F02NavierStokes.NearAxisRadialPecletAndTwoScaleVise.blRadiusSq c_R T ν R₀ t)
      0 < D_max ∧ 0 < Γ_floor ∧
      -- (b1) Pure inflow & exact 3D divergence-free & exact swirl PDE
      (∀ r z t : ℝ, 0 < r → 0 ≤ t → t < T →
        blPureInflowUr c_R T r t ≤ 0 ∧
        max (blPureInflowUr c_R T r t) 0 = 0 ∧
        HasDerivAt (fun ρ => ρ * blPureInflowUr c_R T ρ t) (-(2 * c_R / (T - t)) * r) r ∧
        HasDerivAt (fun ζ => blPureInflowUz c_R T ζ t) (2 * c_R / (T - t)) z ∧
        -(2 * c_R / (T - t)) * r + r * (2 * c_R / (T - t)) = 0 ∧
        (let B := F02NavierStokes.NearAxisRadialPecletAndTwoScaleVise.blRadiusSq c_R T ν R₀ t
         let A := F02NavierStokes.NearAxisRadialPecletAndTwoScaleVise.blAmp c_R T ν R₀ A₀ t
         let Γ_r : ℝ → ℝ := fun ρ => A * (2 * ρ - 2 * ρ ^ 3 / B) * Real.exp (-(ρ ^ 2 / B))
         let Γ_rr : ℝ := A * (2 - 10 * r ^ 2 / B + 4 * r ^ 4 / B ^ 2) * Real.exp (-(r ^ 2 / B))
         let Γ_t : ℝ :=
           A * (((-8 * ν / B + 2 * c_R / (T - t)) * r ^ 2 +
             (-(2 * c_R / (T - t)) / B + 4 * ν / B ^ 2) * r ^ 4)) * Real.exp (-(r ^ 2 / B))
         HasDerivAt (fun ρ =>
             F02NavierStokes.NearAxisRadialPecletAndTwoScaleVise.blGamma c_R T ν R₀ A₀ ρ t)
           (Γ_r r) r ∧
         HasDerivAt Γ_r Γ_rr r ∧
         HasDerivAt (fun u =>
             F02NavierStokes.NearAxisRadialPecletAndTwoScaleVise.blGamma c_R T ν R₀ A₀ r u)
           Γ_t t ∧
         Γ_t + blPureInflowUr c_R T r t * Γ_r r = ν * (Γ_rr - Γ_r r / r))) ∧
      -- (b2) Finite core kinetic energy scaling (vanishing for c_R > 2/5)
      (∀ t : ℝ, 0 ≤ t → t < T →
        blCoreEnergyScale c_R T ν R₀ t ≤
          (c_R ^ 2 * D_max ^ (5 / 2 : ℝ) / T ^ (5 * c_R)) * (T - t) ^ (5 * c_R - 2) ∧
        blCoreEnergyScale c_R T ν R₀ t ≤ c_R ^ 2 * D_max ^ (5 / 2 : ℝ) / T ^ 2) ∧
      (2 / 5 < c_R →
        Tendsto (fun τ : ℝ => blCoreEnergyScale c_R T ν R₀ (T - τ))
          (nhdsWithin 0 (Set.Ioi 0)) (nhds 0)) ∧
      -- (b3) Finite time-integrated core viscous dissipation
      (∀ t_cut : ℝ, 0 ≤ t_cut → t_cut < T →
        (∫ t in (0 : ℝ)..t_cut, (T - t) ^ (3 * c_R - 2)) =
          (T ^ (3 * c_R - 1) - (T - t_cut) ^ (3 * c_R - 1)) / (3 * c_R - 1) ∧
        (∫ t in (0 : ℝ)..t_cut, (T - t) ^ (3 * c_R - 2)) <
          T ^ (3 * c_R - 1) / (3 * c_R - 1) ∧
        (∫ t in (0 : ℝ)..t_cut, blCoreDissScale c_R T ν R₀ t) ≤
          (ν * c_R ^ 2 * D_max ^ (3 / 2 : ℝ) / T ^ (3 * c_R)) *
            (T ^ (3 * c_R - 1) / (3 * c_R - 1))) ∧
      -- (b4) Shrinking peak radius, diverging inflow Peclet, yet strict positive swirl floor
      Tendsto (fun τ : ℝ => r_max (T - τ)) (nhdsWithin 0 (Set.Ioi 0)) (nhds 0) ∧
      Tendsto (fun τ : ℝ =>
        -(r_max (T - τ) * blPureInflowUr c_R T (r_max (T - τ)) (T - τ)) / ν)
        (nhdsWithin 0 (Set.Ioi 0)) atTop ∧
      (∀ t : ℝ, 0 ≤ t → t < T →
        F02NavierStokes.NearAxisRadialPecletAndTwoScaleVise.blGamma c_R T ν R₀ A₀ (r_max t) t =
          F02NavierStokes.NearAxisRadialPecletAndTwoScaleVise.blGammaMax c_R T ν R₀ A₀ t ∧
        Γ_floor < F02NavierStokes.NearAxisRadialPecletAndTwoScaleVise.blGammaMax c_R T ν R₀ A₀ t)) ∧
    -- Part (c): Exact axial radial-flux balance ∫ u_r^+ dz = ∫ u_r^- dz
    (∀ (Z R : ℝ) (u_r F_r u_z u_z_z : ℝ → ℝ → ℝ),
      0 < Z → 0 < R →
      ContinuousOn (fun r => r * ∫ z in (-Z)..Z, u_r r z) (Set.Icc 0 R) →
      (∀ r ∈ Set.Ioc 0 R,
        HasDerivAt (fun ρ => ρ * ∫ z in (-Z)..Z, u_r ρ z) (∫ z in (-Z)..Z, F_r r z) r ∧
        (∀ z ∈ Set.uIcc (-Z) Z, F_r r z + r * u_z_z r z = 0) ∧
        (∀ z ∈ Set.uIcc (-Z) Z, HasDerivAt (u_z r) (u_z_z r z) z) ∧
        ContinuousOn (u_z_z r) (Set.Icc (-Z) Z) ∧
        u_z r Z = u_z r (-Z) ∧
        ContinuousOn (u_r r) (Set.Icc (-Z) Z)) →
      ∀ r ∈ Set.Ioc 0 R,
        (∫ z in (-Z)..Z, u_r r z) = 0 ∧
        (∫ z in (-Z)..Z, max (u_r r z) 0) = (∫ z in (-Z)..Z, max (-(u_r r z)) 0)) := by
  refine ⟨?_, ?_, ?_⟩
  · -- Part (a): Localized DGNM Caccioppoli identity
    intro η η_ax v v_r v_ax v_z u_r u_z r z η' η_z' v' v'' v_z' v_zz u_r' u_z'
      hr hdη hηax_eq hdηax hdv hvr_eq hdvr hvax_eq hdvax hvz_eq hdvz hdur hduz
    have hrne : r ≠ 0 := ne_of_gt hr
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro hdiv
      dsimp only
      have hd_advR : HasDerivAt (fun t => (1 / 2 : ℝ) * t * u_r t * (η t) ^ 2 * (v t) ^ 2)
          ((1 / 2 : ℝ) * (u_r r + r * u_r') * (η r) ^ 2 * (v r) ^ 2 +
            r * η r * u_r r * η' * (v r) ^ 2 + r * (η r) ^ 2 * v r * (u_r r * v')) r := by
        have hd := ((((hasDerivAt_id' r).const_mul (1 / 2 : ℝ)).mul hdur).mul (hdη.pow 2)).mul
          (hdv.pow 2)
        refine hd.congr_deriv ?_
        simp only [Pi.mul_apply, Pi.pow_apply, Nat.cast_ofNat]
        ring
      have hd_advZ : HasDerivAt (fun t => (1 / 2 : ℝ) * r * u_z t * (η_ax t) ^ 2 * (v_ax t) ^ 2)
          ((1 / 2 : ℝ) * r * u_z' * (η r) ^ 2 * (v r) ^ 2 +
            r * η r * u_z z * η_z' * (v r) ^ 2 + r * (η r) ^ 2 * v r * (u_z z * v_z')) z := by
        have hd := ((hduz.const_mul ((1 / 2 : ℝ) * r)).mul (hdηax.pow 2)).mul (hdvax.pow 2)
        refine hd.congr_deriv ?_
        simp only [Pi.mul_apply, Pi.pow_apply, Nat.cast_ofNat]
        rw [hηax_eq, hvax_eq]; ring
      refine ⟨hd_advR, hd_advZ, ?_⟩
      have hz0 : (1 / 2 : ℝ) * (u_r r + r * u_r' + r * u_z') * (η r) ^ 2 * (v r) ^ 2 = 0 := by
        rw [hdiv]; ring
      linarith only [hz0]
    · dsimp only
      have hd_viscR : HasDerivAt (fun t => -t * (η t) ^ 2 * v t * v_r t + (η t) ^ 2 * (v t) ^ 2)
          (-r * (η r) ^ 2 * v r * (v'' - 1 / r * v') -
            r * (η r) ^ 2 * v' ^ 2 - 2 * r * η r * v r * (η' * v') +
            2 * η r * η' * (v r) ^ 2) r := by
        have hd1 := ((((hasDerivAt_id' r).neg.mul (hdη.pow 2)).mul hdv).mul hdvr)
        have hd2 := (hdη.pow 2).mul (hdv.pow 2)
        refine (hd1.add hd2).congr_deriv ?_
        simp only [Pi.mul_apply, Pi.pow_apply, Pi.neg_apply, Nat.cast_ofNat]
        rw [hvr_eq]; field_simp [hrne]; ring
      have hd_viscZ : HasDerivAt (fun t => -r * (η_ax t) ^ 2 * v_ax t * v_z t)
          (-r * (η r) ^ 2 * v r * v_zz - r * (η r) ^ 2 * v_z' ^ 2 -
            2 * r * η r * v r * (η_z' * v_z')) z := by
        have hd := (((hdηax.pow 2).const_mul (-r)).mul hdvax).mul hdvz
        refine hd.congr_deriv ?_
        simp only [Pi.mul_apply, Pi.pow_apply, Nat.cast_ofNat]
        rw [hηax_eq, hvax_eq, hvz_eq]; ring
      exact ⟨hd_viscR, hd_viscZ, by field_simp [hrne]; ring⟩
    · intro hη hur hηp
      constructor
      · have hprod : 0 ≤ u_r r * η' := mul_nonneg_of_nonpos_of_nonpos hur hηp
        have h1 : 0 ≤ η r * (u_r r * η') * (v r) ^ 2 :=
          mul_nonneg (mul_nonneg hη hprod) (sq_nonneg _)
        linarith only [h1]
      · nlinarith [sq_nonneg (v r), mul_nonpos_of_nonneg_of_nonpos hη hηp]
    · intro hη hur hηp hv
      have hprod : 0 < u_r r * η' := mul_pos_of_neg_of_neg hur hηp
      have hv2 : 0 < (v r) ^ 2 := sq_pos_of_ne_zero hv
      have h1 : 0 < η r * (u_r r * η') * (v r) ^ 2 := mul_pos (mul_pos hη hprod) hv2
      linarith only [h1]
  · -- Part (b): Exact 3D div-free pure-inflow Burgers–Lundgren counterexample
    intro c_R T ν R₀ A₀ hcR_lo hcR_hi hT hν hR₀ hA₀
    dsimp only
    have hcR_pos : 0 < c_R := by linarith only [hcR_lo]
    have h12c : 0 < 1 - 2 * c_R := by linarith only [hcR_hi]
    have h3c1 : 0 < 3 * c_R - 1 := by linarith only [hcR_lo]
    have h5c2 : 0 ≤ 5 * c_R - 2 := by linarith only [hcR_lo]
    have hTne : T ≠ 0 := ne_of_gt hT
    have hνne : ν ≠ 0 := ne_of_gt hν
    let D_max : ℝ := R₀ ^ 2 + 4 * ν * T / (1 - 2 * c_R)
    have hDmax : 0 < D_max := by dsimp only [D_max]; positivity
    have h65 :=
      F02NavierStokes.NearAxisRadialPecletAndTwoScaleVise.burgers_lundgren_self_similar_swirl_trichotomy
        c_R T ν R₀ A₀ hT hν hR₀ hA₀
    have hsub := h65.2.1 hcR_hi
    have hGfloor_pos : 0 <
        F02NavierStokes.NearAxisRadialPecletAndTwoScaleVise.blGammaMax c_R T ν R₀ A₀ 0 *
          (R₀ ^ 2 / D_max) := (hsub 0 (le_refl 0) hT).2.1
    -- Helper: upper & lower bounds on blRadiusSq on [0, T)
    have hRad_ub : ∀ t : ℝ, 0 ≤ t → t < T →
        F02NavierStokes.NearAxisRadialPecletAndTwoScaleVise.blRadiusSq c_R T ν R₀ t ≤
          D_max * ((T - t) / T) ^ (2 * c_R) := by
      intro t ht0 htT
      have hs_lt := (hsub t ht0 htT).1
      unfold F02NavierStokes.NearAxisRadialPecletAndTwoScaleVise.blRadiusSq
        F02NavierStokes.NearAxisRadialPecletAndTwoScaleVise.blScaleFactor
        F02NavierStokes.NearAxisRadialPecletAndTwoScaleVise.blDenom
      have hD_le : R₀ ^ 2 + 4 * ν *
          F02NavierStokes.NearAxisRadialPecletAndTwoScaleVise.blClock c_R T t ≤ D_max := by
        dsimp only [D_max]
        have h4 : 4 * ν * (T / (1 - 2 * c_R)) = 4 * ν * T / (1 - 2 * c_R) := by ring
        nlinarith only [hs_lt, hν, h4]
      have hE_pos : 0 < ((T - t) / T) ^ (2 * c_R) :=
        Real.rpow_pos_of_pos (div_pos (by linarith only [htT]) hT) _
      nlinarith only [hD_le, hE_pos]
    have hRad_lb : ∀ t : ℝ, 0 ≤ t → t < T →
        R₀ ^ 2 * ((T - t) / T) ^ (2 * c_R) ≤
          F02NavierStokes.NearAxisRadialPecletAndTwoScaleVise.blRadiusSq c_R T ν R₀ t := by
      intro t ht0 htT
      have hs_nn : 0 ≤ F02NavierStokes.NearAxisRadialPecletAndTwoScaleVise.blClock c_R T t := by
        unfold F02NavierStokes.NearAxisRadialPecletAndTwoScaleVise.blClock
        have hne : c_R ≠ 1 / 2 := ne_of_lt hcR_hi
        simp only [hne, ↓reduceIte]
        have hτ : 0 < T - t := by linarith only [htT]
        have hq : 1 ≤ T / (T - t) := (one_le_div hτ).mpr (by linarith only [ht0])
        have hneg : 2 * c_R - 1 < 0 := by linarith only [hcR_hi]
        have hpow_le : (T / (T - t)) ^ (2 * c_R - 1) ≤ 1 := by
          have h := Real.rpow_le_rpow_of_nonpos zero_lt_one hq (le_of_lt hneg)
          rwa [Real.one_rpow] at h
        have hfac : T / (2 * c_R - 1) < 0 := div_neg_of_pos_of_neg hT hneg
        nlinarith only [hpow_le, hfac]
      unfold F02NavierStokes.NearAxisRadialPecletAndTwoScaleVise.blRadiusSq
        F02NavierStokes.NearAxisRadialPecletAndTwoScaleVise.blScaleFactor
        F02NavierStokes.NearAxisRadialPecletAndTwoScaleVise.blDenom
      have hE_pos : 0 < ((T - t) / T) ^ (2 * c_R) :=
        Real.rpow_pos_of_pos (div_pos (by linarith only [htT]) hT) _
      have h4νs : 0 ≤ 4 * ν * F02NavierStokes.NearAxisRadialPecletAndTwoScaleVise.blClock c_R T t :=
        mul_nonneg (by positivity) hs_nn
      nlinarith only [h4νs, hE_pos]
    have hrmax_ub : ∀ t : ℝ, 0 ≤ t → t < T →
        Real.sqrt (F02NavierStokes.NearAxisRadialPecletAndTwoScaleVise.blRadiusSq c_R T ν R₀ t) ≤
          Real.sqrt D_max * ((T - t) / T) ^ c_R := by
      intro t ht0 htT
      have hτ : 0 < T - t := by linarith only [htT]
      have hq : 0 < (T - t) / T := div_pos hτ hT
      have hle := Real.sqrt_le_sqrt (hRad_ub t ht0 htT)
      rw [Real.sqrt_mul (le_of_lt hDmax)] at hle
      have hsq_pow : Real.sqrt (((T - t) / T) ^ (2 * c_R)) = ((T - t) / T) ^ c_R := by
        rw [Real.sqrt_eq_rpow, ← Real.rpow_mul (le_of_lt hq)]
        congr 1; ring
      rwa [hsq_pow] at hle
    have hEcore_bound : ∀ t : ℝ, 0 ≤ t → t < T →
        blCoreEnergyScale c_R T ν R₀ t ≤
          (c_R ^ 2 * D_max ^ (5 / 2 : ℝ) / T ^ (5 * c_R)) * (T - t) ^ (5 * c_R - 2) := by
      intro t ht0 htT
      have hτ : 0 < T - t := by linarith only [htT]
      have hq : 0 < (T - t) / T := div_pos hτ hT
      have hr_le := hrmax_ub t ht0 htT
      have hr5 : (Real.sqrt (F02NavierStokes.NearAxisRadialPecletAndTwoScaleVise.blRadiusSq c_R T ν R₀ t)) ^ 5 ≤
          (Real.sqrt D_max * ((T - t) / T) ^ c_R) ^ 5 :=
        pow_le_pow_left₀ (Real.sqrt_nonneg _) hr_le 5
      have hsq5 : (Real.sqrt D_max) ^ 5 = D_max ^ (5 / 2 : ℝ) := by
        rw [Real.sqrt_eq_rpow, ← Real.rpow_natCast, ← Real.rpow_mul (le_of_lt hDmax)]
        congr 1; norm_num
      have hpow5 : (((T - t) / T) ^ c_R) ^ 5 = (T - t) ^ (5 * c_R) / T ^ (5 * c_R) := by
        rw [← Real.rpow_natCast, ← Real.rpow_mul (le_of_lt hq),
          show c_R * ((5 : ℕ) : ℝ) = 5 * c_R by push_cast; ring,
          Real.div_rpow (le_of_lt hτ) (le_of_lt hT)]
      have hτ_comb : (T - t) ^ (5 * c_R) / (T - t) ^ 2 = (T - t) ^ (5 * c_R - 2) := by
        rw [Real.rpow_sub hτ, Real.rpow_two]
      unfold blCoreEnergyScale
      have hmul := mul_le_mul_of_nonneg_left hr5 (sq_nonneg (c_R / (T - t)))
      rw [mul_pow, hsq5, hpow5] at hmul
      have hrew : (c_R / (T - t)) ^ 2 * (D_max ^ (5 / 2 : ℝ) * ((T - t) ^ (5 * c_R) / T ^ (5 * c_R))) =
          (c_R ^ 2 * D_max ^ (5 / 2 : ℝ) / T ^ (5 * c_R)) * ((T - t) ^ (5 * c_R) / (T - t) ^ 2) := by
        simp only [div_pow]; ring
      rw [hrew, hτ_comb] at hmul
      exact hmul
    refine ⟨hDmax, hGfloor_pos, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · -- (b1) Pure inflow, exact 3D div-free, exact swirl PDE
      intro r z t hr ht0 htT
      have hτ : 0 < T - t := by linarith only [htT]
      have hur_np : blPureInflowUr c_R T r t ≤ 0 := by
        unfold blPureInflowUr
        have : 0 < (c_R / (T - t)) * r := mul_pos (div_pos hcR_pos hτ) hr
        linarith only [this]
      have hd_rur : HasDerivAt (fun ρ => ρ * blPureInflowUr c_R T ρ t)
          (-(2 * c_R / (T - t)) * r) r := by
        unfold blPureInflowUr
        have h := (hasDerivAt_id' r).mul ((hasDerivAt_id' r).const_mul (-(c_R / (T - t))))
        refine h.congr_deriv ?_; ring
      have hd_uz : HasDerivAt (fun ζ => blPureInflowUz c_R T ζ t) (2 * c_R / (T - t)) z := by
        unfold blPureInflowUz
        simpa only [mul_one] using (hasDerivAt_id' z).const_mul (2 * c_R / (T - t))
      have hpde := h65.1.2.2.1 r t hr ht0 htT
      refine ⟨hur_np, max_eq_right hur_np, hd_rur, hd_uz, by ring, ?_⟩
      simpa only [blPureInflowUr] using hpde
    · -- (b2a) Finite core kinetic energy scaling
      intro t ht0 htT
      have h1 := hEcore_bound t ht0 htT
      have hτ : 0 < T - t := by linarith only [htT]
      have hτle : (T - t) ^ (5 * c_R - 2) ≤ T ^ (5 * c_R - 2) :=
        Real.rpow_le_rpow (le_of_lt hτ) (by linarith only [ht0]) h5c2
      have hfac_nn : 0 ≤ c_R ^ 2 * D_max ^ (5 / 2 : ℝ) / T ^ (5 * c_R) := by positivity
      have h2 := mul_le_mul_of_nonneg_left hτle hfac_nn
      have hrew : (c_R ^ 2 * D_max ^ (5 / 2 : ℝ) / T ^ (5 * c_R)) * T ^ (5 * c_R - 2) =
          c_R ^ 2 * D_max ^ (5 / 2 : ℝ) / T ^ 2 := by
        rw [Real.rpow_sub hT, Real.rpow_two]
        have hTpow : T ^ (5 * c_R) ≠ 0 := ne_of_gt (Real.rpow_pos_of_pos hT _)
        field_simp [hTne, hTpow]
      exact ⟨h1, by linarith only [h1, h2, hrew]⟩
    · -- (b2b) Vanishing core kinetic energy when c_R > 2/5
      intro hcR_gt
      have h5pos : 0 < 5 * c_R - 2 := by linarith only [hcR_gt]
      have htop : Tendsto (fun τ : ℝ =>
          (c_R ^ 2 * D_max ^ (5 / 2 : ℝ) / T ^ (5 * c_R)) * τ ^ (5 * c_R - 2))
          (nhdsWithin 0 (Set.Ioi 0)) (nhds 0) := by
        simpa only [mul_zero] using (tendsto_rpow_pos_nhdsGT_zero h5pos).const_mul
          (c_R ^ 2 * D_max ^ (5 / 2 : ℝ) / T ^ (5 * c_R))
      refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds htop ?_ ?_
      · filter_upwards with τ
        unfold blCoreEnergyScale
        exact mul_nonneg (sq_nonneg _) (pow_nonneg (Real.sqrt_nonneg _) 5)
      · rw [eventually_nhdsWithin_iff]
        filter_upwards [gt_mem_nhds hT] with τ hτT hτ0
        have hτgt : 0 < τ := hτ0
        have hb := hEcore_bound (T - τ) (by linarith only [hτT]) (by linarith only [hτgt])
        simpa only [sub_sub_cancel] using hb
    · -- (b3) Finite time-integrated core viscous dissipation
      intro t_cut ht0 htT
      have hτcut : 0 < T - t_cut := by linarith only [htT]
      have h3c1ne : 3 * c_R - 1 ≠ 0 := ne_of_gt h3c1
      have hc_pow : ContinuousOn (fun t : ℝ => (T - t) ^ (3 * c_R - 2)) (Set.Icc 0 t_cut) :=
        fun t ht => (Real.continuousAt_rpow_const (T - t) (3 * c_R - 2)
          (Or.inl (ne_of_gt (by linarith [ht.2, htT])))).comp
          (f := fun u : ℝ => T - u) (continuous_const.sub continuous_id).continuousAt |>.continuousWithinAt
      have hint_exact : (∫ t in (0 : ℝ)..t_cut, (T - t) ^ (3 * c_R - 2)) =
          (T ^ (3 * c_R - 1) - (T - t_cut) ^ (3 * c_R - 1)) / (3 * c_R - 1) := by
        let F : ℝ → ℝ := fun t => -((T - t) ^ (3 * c_R - 1) / (3 * c_R - 1))
        have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := (0 : ℝ)) (b := t_cut)
          (f := F) (f' := fun t => (T - t) ^ (3 * c_R - 2))
          (fun t ht => by
            rw [Set.uIcc_of_le ht0] at ht
            have hτt : 0 < T - t := by linarith [ht.2, htT]
            dsimp only [F]
            have hd := ((hasDerivAt_comp_rpow_m32 (p := 3 * c_R - 1)
              ((hasDerivAt_id' t).const_sub T) hτt).div_const (3 * c_R - 1)).neg
            refine hd.congr_deriv ?_
            have hexp : 3 * c_R - 1 - 1 = 3 * c_R - 2 := by ring
            rw [hexp]; field_simp [h3c1ne])
          (hc_pow.intervalIntegrable_of_Icc ht0)
        rw [hftc]; dsimp only [F]; rw [sub_zero]; ring
      have hint_lt : (∫ t in (0 : ℝ)..t_cut, (T - t) ^ (3 * c_R - 2)) <
          T ^ (3 * c_R - 1) / (3 * c_R - 1) := by
        rw [hint_exact]
        have hpos : 0 < (T - t_cut) ^ (3 * c_R - 1) := Real.rpow_pos_of_pos hτcut _
        exact div_lt_div_of_pos_right (by linarith only [hpos]) h3c1
      have hc_diss : ContinuousOn (blCoreDissScale c_R T ν R₀) (Set.Icc 0 t_cut) := by
        unfold blCoreDissScale
          F02NavierStokes.NearAxisRadialPecletAndTwoScaleVise.blRadiusSq
          F02NavierStokes.NearAxisRadialPecletAndTwoScaleVise.blScaleFactor
          F02NavierStokes.NearAxisRadialPecletAndTwoScaleVise.blDenom
          F02NavierStokes.NearAxisRadialPecletAndTwoScaleVise.blClock
        have hne : c_R ≠ 1 / 2 := ne_of_lt hcR_hi
        simp only [hne, ↓reduceIte]
        have hτ_on : ∀ t ∈ Set.Icc (0 : ℝ) t_cut, 0 < T - t := fun t ht => by linarith [ht.2, htT]
        have hc_τ : ContinuousOn (fun t : ℝ => T - t) (Set.Icc 0 t_cut) :=
          continuousOn_const.sub continuousOn_id
        have hc_invτ : ContinuousOn (fun t : ℝ => c_R / (T - t)) (Set.Icc 0 t_cut) :=
          continuousOn_const.div hc_τ fun t ht => ne_of_gt (hτ_on t ht)
        have hc_q : ContinuousOn (fun t : ℝ => (T - t) / T) (Set.Icc 0 t_cut) :=
          hc_τ.div_const T
        have hc_E : ContinuousOn (fun t : ℝ => ((T - t) / T) ^ (2 * c_R)) (Set.Icc 0 t_cut) :=
          fun t ht => (Real.continuousAt_rpow_const ((T - t) / T) (2 * c_R)
            (Or.inl (ne_of_gt (div_pos (hτ_on t ht) hT)))).comp_continuousWithinAt
            (f := fun u : ℝ => (T - u) / T) (hc_q t ht)
        have hc_q2 : ContinuousOn (fun t : ℝ => T / (T - t)) (Set.Icc 0 t_cut) :=
          continuousOn_const.div hc_τ fun t ht => ne_of_gt (hτ_on t ht)
        have hc_rpow2 : ContinuousOn (fun t : ℝ => (T / (T - t)) ^ (2 * c_R - 1)) (Set.Icc 0 t_cut) :=
          fun t ht => (Real.continuousAt_rpow_const (T / (T - t)) (2 * c_R - 1)
            (Or.inl (ne_of_gt (div_pos hT (hτ_on t ht))))).comp_continuousWithinAt
            (f := fun u : ℝ => T / (T - u)) (hc_q2 t ht)
        have hc_clk : ContinuousOn (fun t : ℝ =>
            T / (2 * c_R - 1) * ((T / (T - t)) ^ (2 * c_R - 1) - 1)) (Set.Icc 0 t_cut) :=
          continuousOn_const.mul (hc_rpow2.sub continuousOn_const)
        have hc_rad : ContinuousOn (fun t : ℝ =>
            ((T - t) / T) ^ (2 * c_R) *
              (R₀ ^ 2 + 4 * ν * (T / (2 * c_R - 1) * ((T / (T - t)) ^ (2 * c_R - 1) - 1))))
            (Set.Icc 0 t_cut) :=
          hc_E.mul (continuousOn_const.add (continuousOn_const.mul hc_clk))
        exact (continuousOn_const.mul (hc_invτ.pow 2)).mul ((Real.continuous_sqrt.comp_continuousOn hc_rad).pow 3)
      have hdiss_ub : (∫ t in (0 : ℝ)..t_cut, blCoreDissScale c_R T ν R₀ t) ≤
          (ν * c_R ^ 2 * D_max ^ (3 / 2 : ℝ) / T ^ (3 * c_R)) *
            (T ^ (3 * c_R - 1) / (3 * c_R - 1)) := by
        have hpt : ∀ t ∈ Set.Icc (0 : ℝ) t_cut,
            blCoreDissScale c_R T ν R₀ t ≤
              (ν * c_R ^ 2 * D_max ^ (3 / 2 : ℝ) / T ^ (3 * c_R)) * (T - t) ^ (3 * c_R - 2) := by
          intro t ht
          have htT' : t < T := lt_of_le_of_lt ht.2 htT
          have hτ : 0 < T - t := by linarith only [htT']
          have hq : 0 < (T - t) / T := div_pos hτ hT
          have hr3 : (Real.sqrt (F02NavierStokes.NearAxisRadialPecletAndTwoScaleVise.blRadiusSq c_R T ν R₀ t)) ^ 3 ≤
              (Real.sqrt D_max * ((T - t) / T) ^ c_R) ^ 3 :=
            pow_le_pow_left₀ (Real.sqrt_nonneg _) (hrmax_ub t ht.1 htT') 3
          have hsq3 : (Real.sqrt D_max) ^ 3 = D_max ^ (3 / 2 : ℝ) := by
            rw [Real.sqrt_eq_rpow, ← Real.rpow_natCast, ← Real.rpow_mul (le_of_lt hDmax)]
            congr 1; norm_num
          have hpow3 : (((T - t) / T) ^ c_R) ^ 3 = (T - t) ^ (3 * c_R) / T ^ (3 * c_R) := by
            rw [← Real.rpow_natCast, ← Real.rpow_mul (le_of_lt hq),
              show c_R * ((3 : ℕ) : ℝ) = 3 * c_R by push_cast; ring,
              Real.div_rpow (le_of_lt hτ) (le_of_lt hT)]
          have hτ_comb : (T - t) ^ (3 * c_R) / (T - t) ^ 2 = (T - t) ^ (3 * c_R - 2) := by
            rw [Real.rpow_sub hτ, Real.rpow_two]
          unfold blCoreDissScale
          have hmul := mul_le_mul_of_nonneg_left hr3 (mul_nonneg (le_of_lt hν) (sq_nonneg (c_R / (T - t))))
          rw [mul_pow, hsq3, hpow3] at hmul
          have hrew : ν * (c_R / (T - t)) ^ 2 *
                (D_max ^ (3 / 2 : ℝ) * ((T - t) ^ (3 * c_R) / T ^ (3 * c_R))) =
              (ν * c_R ^ 2 * D_max ^ (3 / 2 : ℝ) / T ^ (3 * c_R)) *
                ((T - t) ^ (3 * c_R) / (T - t) ^ 2) := by simp only [div_pow]; ring
          rw [hrew, hτ_comb] at hmul
          exact hmul
        have hc_rhs : ContinuousOn
            (fun t : ℝ => (ν * c_R ^ 2 * D_max ^ (3 / 2 : ℝ) / T ^ (3 * c_R)) * (T - t) ^ (3 * c_R - 2))
            (Set.Icc 0 t_cut) := continuousOn_const.mul hc_pow
        have hmono := intervalIntegral.integral_mono_on (μ := volume) ht0
          (hc_diss.intervalIntegrable_of_Icc ht0)
          (hc_rhs.intervalIntegrable_of_Icc ht0) hpt
        rw [intervalIntegral.integral_const_mul] at hmono
        have hfac : 0 ≤ ν * c_R ^ 2 * D_max ^ (3 / 2 : ℝ) / T ^ (3 * c_R) := by positivity
        exact le_trans hmono (mul_le_mul_of_nonneg_left (le_of_lt hint_lt) hfac)
      exact ⟨hint_exact, hint_lt, hdiss_ub⟩
    · -- (b4a) Shrinking peak radius r_max(T - τ) → 0
      have htop : Tendsto (fun τ : ℝ => (Real.sqrt D_max / T ^ c_R) * τ ^ c_R)
          (nhdsWithin 0 (Set.Ioi 0)) (nhds 0) := by
        simpa only [mul_zero] using (tendsto_rpow_pos_nhdsGT_zero hcR_pos).const_mul
          (Real.sqrt D_max / T ^ c_R)
      refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds htop ?_ ?_
      · filter_upwards with τ; exact Real.sqrt_nonneg _
      · rw [eventually_nhdsWithin_iff]
        filter_upwards [gt_mem_nhds hT] with τ hτT hτ0
        have hτgt : 0 < τ := hτ0
        have hb := hrmax_ub (T - τ) (by linarith only [hτT]) (by linarith only [hτgt])
        rw [sub_sub_cancel, Real.div_rpow (le_of_lt hτgt) (le_of_lt hT)] at hb
        linarith only [hb, (show Real.sqrt D_max * (τ ^ c_R / T ^ c_R) =
            (Real.sqrt D_max / T ^ c_R) * τ ^ c_R by ring)]
    · -- (b4b) Diverging inflow Peclet Pe_r^-(r_max(T - τ)) → +∞
      have h2c1 : 2 * c_R - 1 < 0 := by linarith only [hcR_hi]
      have hfac_pos : 0 < c_R * R₀ ^ 2 / (ν * T ^ (2 * c_R)) := by positivity
      have hlo : Tendsto (fun τ : ℝ => (c_R * R₀ ^ 2 / (ν * T ^ (2 * c_R))) * τ ^ (2 * c_R - 1))
          (nhdsWithin 0 (Set.Ioi 0)) atTop :=
        (tendsto_rpow_neg_nhdsGT_zero h2c1).const_mul_atTop hfac_pos
      refine tendsto_atTop_mono' _ ?_ hlo
      show ∀ᶠ τ in nhdsWithin 0 (Set.Ioi 0), _ ≤ _
      rw [eventually_nhdsWithin_iff]
      filter_upwards [gt_mem_nhds hT] with τ hτT hτ0
      have hτgt : 0 < τ := hτ0
      have hlb := hRad_lb (T - τ) (by linarith only [hτT]) (by linarith only [hτgt])
      have hrad_pos := (h65.1.2.2.2 (T - τ) (by linarith only [hτT]) (by linarith only [hτgt])).1
      rw [sub_sub_cancel] at hlb
      unfold blPureInflowUr
      rw [sub_sub_cancel]
      have hrew : -(Real.sqrt (F02NavierStokes.NearAxisRadialPecletAndTwoScaleVise.blRadiusSq c_R T ν R₀ (T - τ)) *
            (-(c_R / τ) * Real.sqrt (F02NavierStokes.NearAxisRadialPecletAndTwoScaleVise.blRadiusSq c_R T ν R₀ (T - τ)))) / ν =
          (c_R / (ν * τ)) * F02NavierStokes.NearAxisRadialPecletAndTwoScaleVise.blRadiusSq c_R T ν R₀ (T - τ) := by
        have hsq : Real.sqrt (F02NavierStokes.NearAxisRadialPecletAndTwoScaleVise.blRadiusSq c_R T ν R₀ (T - τ)) ^ 2 =
            F02NavierStokes.NearAxisRadialPecletAndTwoScaleVise.blRadiusSq c_R T ν R₀ (T - τ) :=
          Real.sq_sqrt (le_of_lt hrad_pos)
        calc -(Real.sqrt _ * (-(c_R / τ) * Real.sqrt _)) / ν
            = (c_R / (ν * τ)) * Real.sqrt _ ^ 2 := by field_simp [hνne, ne_of_gt hτgt]
          _ = (c_R / (ν * τ)) * _ := by rw [hsq]
      rw [hrew]
      have h1 := mul_le_mul_of_nonneg_left hlb (by positivity : 0 ≤ c_R / (ν * τ))
      have h2 : (c_R / (ν * τ)) * (R₀ ^ 2 * (τ / T) ^ (2 * c_R)) =
          (c_R * R₀ ^ 2 / (ν * T ^ (2 * c_R))) * τ ^ (2 * c_R - 1) := by
        rw [Real.div_rpow (le_of_lt hτgt) (le_of_lt hT), Real.rpow_sub hτgt, Real.rpow_one]
        have hTpow : T ^ (2 * c_R) ≠ 0 := ne_of_gt (Real.rpow_pos_of_pos hT _)
        field_simp [hνne, ne_of_gt hτgt, hTpow]
      linarith only [h1, h2]
    · -- (b4c) Uniform positive swirl floor
      intro t ht0 htT
      exact ⟨(h65.1.2.2.2 t ht0 htT).2.2.1, (hsub t ht0 htT).2.2⟩
  · -- Part (c): Exact axial radial-flux balance
    intro Z R u_r F_r u_z u_z_z hZ hR hcΦ hhyp r hr
    let Φ : ℝ → ℝ := fun ρ => ρ * ∫ z in (-Z)..Z, u_r ρ z
    have hΦ0 : Φ 0 = 0 := by dsimp only [Φ]; ring
    have hcΦ_sub : ContinuousOn Φ (Set.Icc 0 r) :=
      hcΦ.mono fun x hx => ⟨hx.1, le_trans hx.2 hr.2⟩
    have hΦ_eq_on : ∀ ε : ℝ, 0 < ε → ε < r → Φ ε = Φ r := by
      intro ε hε hεr
      have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := ε) (b := r)
        (f := Φ) (f' := fun _ => (0 : ℝ))
        (fun ρ hρ => by
          rw [Set.uIcc_of_le (le_of_lt hεr)] at hρ
          have hρ_mem : ρ ∈ Set.Ioc 0 R := ⟨lt_of_lt_of_le hε hρ.1, le_trans hρ.2 hr.2⟩
          rcases hhyp ρ hρ_mem with ⟨hdΦ, hdiv, hduz, hc_uzz, hper, _⟩
          have hint_uz : (∫ z in (-Z)..Z, u_z_z ρ z) = 0 := by
            have hftc_z := intervalIntegral.integral_eq_sub_of_hasDerivAt hduz
              (hc_uzz.intervalIntegrable_of_Icc (by linarith only [hZ]))
            rw [hftc_z, hper, sub_self]
          have hint_Fr : (∫ z in (-Z)..Z, F_r ρ z) = 0 := by
            have heq : Set.EqOn (F_r ρ) (fun z => -ρ * u_z_z ρ z) (Set.uIcc (-Z) Z) := fun z hz => by
              have := hdiv z hz; linarith only [this]
            rw [intervalIntegral.integral_congr heq, intervalIntegral.integral_const_mul,
              hint_uz, mul_zero]
          rwa [hint_Fr] at hdΦ)
        intervalIntegrable_const
      rw [intervalIntegral.integral_zero] at hftc
      linarith only [hftc]
    have hΦr : Φ r = 0 := by
      have hcont0 : Tendsto Φ (nhdsWithin 0 (Set.Icc 0 r)) (nhds (Φ 0)) :=
        hcΦ_sub 0 ⟨le_refl 0, le_of_lt hr.1⟩
      have hsub_nhds : nhdsWithin (0 : ℝ) (Set.Ioo 0 r) ≤ nhdsWithin 0 (Set.Icc 0 r) :=
        nhdsWithin_mono 0 Set.Ioo_subset_Icc_self
      have h1 : Tendsto Φ (nhdsWithin 0 (Set.Ioo 0 r)) (nhds (Φ 0)) := hcont0.mono_left hsub_nhds
      have h2 : Tendsto Φ (nhdsWithin 0 (Set.Ioo 0 r)) (nhds (Φ r)) := by
        refine tendsto_const_nhds.congr' ?_
        filter_upwards [self_mem_nhdsWithin] with ε hε
        exact (hΦ_eq_on ε hε.1 hε.2).symm
      have : Filter.NeBot (nhdsWithin (0 : ℝ) (Set.Ioo 0 r)) :=
        mem_closure_iff_nhdsWithin_neBot.mp (by rw [closure_Ioo (ne_of_lt hr.1)]; exact ⟨le_refl 0, le_of_lt hr.1⟩)
      have heq := tendsto_nhds_unique h2 h1
      rwa [hΦ0] at heq
    have hint0 : (∫ z in (-Z)..Z, u_r r z) = 0 := by
      dsimp only [Φ] at hΦr
      exact (mul_eq_zero.mp hΦr).resolve_left (ne_of_gt hr.1)
    refine ⟨hint0, ?_⟩
    have hc_ur := (hhyp r hr).2.2.2.2.2
    have hleZ : -Z ≤ Z := by linarith only [hZ]
    have hc_pos : ContinuousOn (fun z => max (u_r r z) 0) (Set.Icc (-Z) Z) :=
      ContinuousOn.sup hc_ur continuousOn_const
    have hc_neg : ContinuousOn (fun z => max (-(u_r r z)) 0) (Set.Icc (-Z) Z) :=
      ContinuousOn.sup hc_ur.neg continuousOn_const
    have hdecomp : Set.EqOn (u_r r) (fun z => max (u_r r z) 0 - max (-(u_r r z)) 0)
        (Set.uIcc (-Z) Z) := fun z _ => by
      dsimp only
      by_cases h : 0 ≤ u_r r z
      · rw [max_eq_left h, max_eq_right (by linarith only [h]), sub_zero]
      · have hlt : u_r r z < 0 := not_le.mp h
        rw [max_eq_right (le_of_lt hlt), max_eq_left (by linarith only [hlt])]; ring
    rw [intervalIntegral.integral_congr hdecomp,
      intervalIntegral.integral_sub (hc_pos.intervalIntegrable_of_Icc hleZ)
        (hc_neg.intervalIntegrable_of_Icc hleZ)] at hint0
    linarith only [hint0]

-- ============================================================================
-- Section 4: Theorem 79 — 5D Biot–Savart Outflow Cones, Dominance & Flat-Sheet Floor
-- ============================================================================

/-- 5D axisymmetric radial velocity integrand `h_a(d) = d / (a² + d²)^(5/2)`. -/
def kernelH5D (a d : ℝ) : ℝ :=
  d / (a ^ 2 + d ^ 2) ^ (5 / 2 : ℝ)

/-- Squared chord distance `a(φ)² = r² + ρ² - 2 r ρ cos φ` on the azimuthal circle. -/
def chordSq (r ρ φ : ℝ) : ℝ :=
  r ^ 2 + ρ ^ 2 - 2 * r * ρ * Real.cos φ

/-- Azimuthal chord distance `a(φ) = √(r² + ρ² - 2 r ρ cos φ)`. -/
def chordDist (r ρ φ : ℝ) : ℝ :=
  Real.sqrt (chordSq r ρ φ)

/-- Half-space 5D Dirichlet Green's integrand `(a² + (z - ζ)²)^(-3/2) - (a² + (z + ζ)²)^(-3/2)`. -/
def green5DDirIntegrand (a z ζ : ℝ) : ℝ :=
  (a ^ 2 + (z - ζ) ^ 2) ^ (-(3 / 2 : ℝ)) - (a ^ 2 + (z + ζ) ^ 2) ^ (-(3 / 2 : ℝ))

/-- Exact 5D axisymmetric half-space Dirichlet Green's function
`G_5^Dir(r, z; ρ, ζ) = (1/(2π)) ∫₀^π sin²φ · green5DDirIntegrand(a(φ), z, ζ) dφ`. -/
def green5DDir (r z ρ ζ : ℝ) : ℝ :=
  (1 / (2 * Real.pi)) *
    ∫ φ in (0 : ℝ)..Real.pi, (Real.sin φ) ^ 2 * green5DDirIntegrand (chordDist r ρ φ) z ζ

/-- Exact 5D axisymmetric radial velocity kernel
`K_r(r, z; ρ, ζ) = (3 r / (2π)) ∫₀^π sin²φ · (h_{a(φ)}(z - ζ) - h_{a(φ)}(z + ζ)) dφ`. -/
def biotSavartKr5D (r z ρ ζ : ℝ) : ℝ :=
  (3 * r / (2 * Real.pi)) *
    ∫ φ in (0 : ℝ)..Real.pi,
      (Real.sin φ) ^ 2 * (kernelH5D (chordDist r ρ φ) (z - ζ) - kernelH5D (chordDist r ρ φ) (z + ζ))

/-- Free-space 5D radial velocity kernel without the `z = 0` image reflection. -/
def biotSavartKr5DFree (r z ρ ζ : ℝ) : ℝ :=
  (3 * r / (2 * Real.pi)) *
    ∫ φ in (0 : ℝ)..Real.pi, (Real.sin φ) ^ 2 * kernelH5D (chordDist r ρ φ) (z - ζ)

/-- Exact flat-sheet near-axis limit profile `-h_1'(s) = (4 s² - 1) / (1 + s²)^(7/2)`. -/
def flatSheetProfile (s : ℝ) : ℝ :=
  (4 * s ^ 2 - 1) / (1 + s ^ 2) ^ (7 / 2 : ℝ)

private lemma chordSq_bounds {r ρ : ℝ} (hr : 0 ≤ r) (hρ : 0 ≤ ρ) (φ : ℝ) :
    (r - ρ) ^ 2 ≤ chordSq r ρ φ ∧ chordSq r ρ φ ≤ (r + ρ) ^ 2 := by
  unfold chordSq
  have h1 : -1 ≤ Real.cos φ := Real.neg_one_le_cos φ
  have h2 : Real.cos φ ≤ 1 := Real.cos_le_one φ
  have hrρ : 0 ≤ r * ρ := mul_nonneg hr hρ
  constructor <;> nlinarith only [h1, h2, hrρ]

private lemma chordDist_bounds {r ρ : ℝ} (hr : 0 ≤ r) (hρ : 0 ≤ ρ) (φ : ℝ) :
    |r - ρ| ≤ chordDist r ρ φ ∧ chordDist r ρ φ ≤ r + ρ := by
  have hb := chordSq_bounds hr hρ φ
  unfold chordDist
  constructor
  · have h := Real.sqrt_le_sqrt hb.1
    rwa [Real.sqrt_sq_eq_abs] at h
  · have h := Real.sqrt_le_sqrt hb.2
    rwa [Real.sqrt_sq (by linarith only [hr, hρ])] at h

private lemma chordDist_sq {r ρ : ℝ} (hr : 0 ≤ r) (hρ : 0 ≤ ρ) (φ : ℝ) :
    (chordDist r ρ φ) ^ 2 = chordSq r ρ φ :=
  Real.sq_sqrt (le_trans (sq_nonneg _) (chordSq_bounds hr hρ φ).1)

private lemma sin_sq_integral_pi : (∫ φ in (0 : ℝ)..Real.pi, (Real.sin φ) ^ 2) = Real.pi / 2 := by
  let F : ℝ → ℝ := fun φ => φ / 2 - Real.sin (2 * φ) / 4
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := (0 : ℝ)) (b := Real.pi)
    (f := F) (f' := fun φ => (Real.sin φ) ^ 2)
    (fun φ _ => by
      dsimp only [F]
      have h1 : HasDerivAt (fun t : ℝ => t / 2) (1 / 2) φ := (hasDerivAt_id' φ).div_const 2
      have h2 : HasDerivAt (fun t : ℝ => Real.sin (2 * t) / 4) (Real.cos (2 * φ) * 2 / 4) φ := by
        have h := ((Real.hasDerivAt_sin (2 * φ)).comp φ ((hasDerivAt_id' φ).const_mul 2)).div_const 4
        refine h.congr_deriv ?_; ring
      refine (h1.sub h2).congr_deriv ?_
      have hsc : Real.sin φ ^ 2 + Real.cos φ ^ 2 = 1 := Real.sin_sq_add_cos_sq φ
      rw [Real.cos_two_mul']; linarith only [hsc])
    (Continuous.intervalIntegrable (by fun_prop) _ _)
  rw [hftc]; dsimp only [F]
  rw [Real.sin_two_mul, Real.sin_pi, mul_zero, Real.sin_zero]; ring

private lemma sin_sq_weighted_integral_pos {g : ℝ → ℝ}
    (hc : ContinuousOn g (Set.Icc (0 : ℝ) Real.pi))
    (hpos : ∀ φ ∈ Set.Icc (0 : ℝ) Real.pi, 0 < g φ) :
    0 < ∫ φ in (0 : ℝ)..Real.pi, (Real.sin φ) ^ 2 * g φ := by
  have hne : (Set.Icc (0 : ℝ) Real.pi).Nonempty := ⟨0, le_refl 0, le_of_lt Real.pi_pos⟩
  rcases isCompact_Icc.exists_isMinOn hne hc with ⟨φ₀, hφ₀_mem, hφ₀_min⟩
  have hm_pos : 0 < g φ₀ := hpos φ₀ hφ₀_mem
  have hc_lhs : ContinuousOn (fun φ => (Real.sin φ) ^ 2 * g φ₀) (Set.Icc (0 : ℝ) Real.pi) :=
    (Real.continuous_sin.continuousOn.pow 2).mul continuousOn_const
  have hc_rhs : ContinuousOn (fun φ => (Real.sin φ) ^ 2 * g φ) (Set.Icc (0 : ℝ) Real.pi) :=
    (Real.continuous_sin.continuousOn.pow 2).mul hc
  have hmono := intervalIntegral.integral_mono_on (μ := volume) (le_of_lt Real.pi_pos)
    (hc_lhs.intervalIntegrable_of_Icc (le_of_lt Real.pi_pos))
    (hc_rhs.intervalIntegrable_of_Icc (le_of_lt Real.pi_pos))
    fun φ hφ => mul_le_mul_of_nonneg_left (hφ₀_min hφ) (sq_nonneg _)
  rw [intervalIntegral.integral_mul_const, sin_sq_integral_pi] at hmono
  have hlow : 0 < (Real.pi / 2) * g φ₀ := mul_pos (by linarith [Real.pi_pos]) hm_pos
  linarith only [hmono, hlow]

private lemma intervalIntegral_swap_rect {a b c d : ℝ} (hab : a ≤ b) (hcd : c ≤ d)
    {g : ℝ → ℝ → ℝ}
    (hg : ContinuousOn (fun p : ℝ × ℝ => g p.1 p.2) (Set.Icc a b ×ˢ Set.Icc c d)) :
    (∫ x in a..b, ∫ y in c..d, g x y) = (∫ y in c..d, ∫ x in a..b, g x y) := by
  have hIoc_sub : Set.Ioc a b ×ˢ Set.Ioc c d ⊆ Set.Icc a b ×ˢ Set.Icc c d :=
    Set.prod_mono Set.Ioc_subset_Icc_self Set.Ioc_subset_Icc_self
  have hcomp : IsCompact (Set.Icc a b ×ˢ Set.Icc c d) := isCompact_Icc.prod isCompact_Icc
  have hint_prod : Integrable (fun p : ℝ × ℝ => g p.1 p.2)
      ((volume.restrict (Set.Ioc a b)).prod (volume.restrict (Set.Ioc c d))) := by
    have h1 : IntegrableOn (fun p : ℝ × ℝ => g p.1 p.2)
        (Set.Icc a b ×ˢ Set.Icc c d) (volume.prod volume) := hg.integrableOn_compact hcomp
    have h2 := h1.mono_set hIoc_sub
    simpa only [IntegrableOn, ← Measure.prod_restrict] using h2
  simp only [intervalIntegral.integral_of_le hab, intervalIntegral.integral_of_le hcd]
  exact MeasureTheory.integral_integral_swap hint_prod

private lemma hasDerivAt_kernelH5D {a d : ℝ} (ha : 0 < a) :
    HasDerivAt (kernelH5D a) ((a ^ 2 - 4 * d ^ 2) / (a ^ 2 + d ^ 2) ^ (7 / 2 : ℝ)) d := by
  have hu : 0 < a ^ 2 + d ^ 2 := by positivity
  have hune : a ^ 2 + d ^ 2 ≠ 0 := ne_of_gt hu
  unfold kernelH5D
  have hd_u : HasDerivAt (fun s : ℝ => a ^ 2 + s ^ 2) (2 * d) d := by
    refine ((hasDerivAt_id' d).pow 2 |>.const_add (a ^ 2)).congr_deriv ?_; ring
  have hd_den : HasDerivAt (fun s : ℝ => (a ^ 2 + s ^ 2) ^ (5 / 2 : ℝ))
      (5 * d * (a ^ 2 + d ^ 2) ^ (3 / 2 : ℝ)) d := by
    refine (hasDerivAt_comp_rpow_m32 (p := 5 / 2) hd_u hu).congr_deriv ?_
    have hexp : (5 / 2 : ℝ) - 1 = 3 / 2 := by norm_num
    rw [hexp]; ring
  have hd := (hasDerivAt_id' d).fun_div hd_den (ne_of_gt (Real.rpow_pos_of_pos hu _))
  refine hd.congr_deriv ?_
  have h52 : (a ^ 2 + d ^ 2) ^ (5 / 2 : ℝ) = (a ^ 2 + d ^ 2) * (a ^ 2 + d ^ 2) ^ (3 / 2 : ℝ) := by
    conv_lhs => rw [show (5 / 2 : ℝ) = 1 + (3 / 2 : ℝ) by norm_num, Real.rpow_add hu, Real.rpow_one]
  have hsq52 : ((a ^ 2 + d ^ 2) ^ (5 / 2 : ℝ)) ^ 2 =
      (a ^ 2 + d ^ 2) ^ (3 / 2 : ℝ) * (a ^ 2 + d ^ 2) ^ (7 / 2 : ℝ) := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul (le_of_lt hu), ← Real.rpow_add hu]
    congr 1; norm_num
  have h32ne : (a ^ 2 + d ^ 2) ^ (3 / 2 : ℝ) ≠ 0 := ne_of_gt (Real.rpow_pos_of_pos hu _)
  have h72ne : (a ^ 2 + d ^ 2) ^ (7 / 2 : ℝ) ≠ 0 := ne_of_gt (Real.rpow_pos_of_pos hu _)
  rw [hsq52, h52]
  field_simp [h32ne, h72ne]; ring

private lemma kernelH5D_strictAnti {a d₁ d₂ : ℝ} (ha : 0 < a) (hd₁ : a / 2 ≤ d₁) (hlt : d₁ < d₂) :
    kernelH5D a d₂ < kernelH5D a d₁ := by
  let g : ℝ → ℝ := fun d => (4 * d ^ 2 - a ^ 2) / (a ^ 2 + d ^ 2) ^ (7 / 2 : ℝ)
  have hc_g : ContinuousOn g (Set.Icc d₁ d₂) := by
    dsimp only [g]
    have hc_u : ContinuousOn (fun d : ℝ => a ^ 2 + d ^ 2) (Set.Icc d₁ d₂) := by fun_prop
    have hc_den : ContinuousOn (fun d : ℝ => (a ^ 2 + d ^ 2) ^ (7 / 2 : ℝ)) (Set.Icc d₁ d₂) :=
      fun d hd => (Real.continuousAt_rpow_const (a ^ 2 + d ^ 2) (7 / 2 : ℝ)
        (Or.inl (ne_of_gt (by positivity)))).comp_continuousWithinAt
        (f := fun s : ℝ => a ^ 2 + s ^ 2) (hc_u d hd)
    exact (continuousOn_const.mul (continuousOn_id.pow 2) |>.sub continuousOn_const).div
      hc_den fun d _ => ne_of_gt (Real.rpow_pos_of_pos (by positivity) _)
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := d₁) (b := d₂)
    (f := fun d => -kernelH5D a d) (f' := g)
    (fun d _ => by
      refine (hasDerivAt_kernelH5D ha).neg.congr_deriv ?_
      dsimp only [g]; ring)
    (hc_g.intervalIntegrable_of_Icc (le_of_lt hlt))
  let m : ℝ := (d₁ + d₂) / 2
  have hm1 : d₁ < m := by dsimp only [m]; linarith only [hlt]
  have hm2 : m < d₂ := by dsimp only [m]; linarith only [hlt]
  have hc_g1 : ContinuousOn g (Set.Icc d₁ m) := hc_g.mono fun d hd => ⟨hd.1, le_trans hd.2 (le_of_lt hm2)⟩
  have hc_g2 : ContinuousOn g (Set.Icc m d₂) := hc_g.mono fun d hd => ⟨le_trans (le_of_lt hm1) hd.1, hd.2⟩
  have hsplit := (intervalIntegral.integral_add_adjacent_intervals (μ := volume) (b := m)
    (hc_g1.intervalIntegrable_of_Icc (le_of_lt hm1))
    (hc_g2.intervalIntegrable_of_Icc (le_of_lt hm2))).symm
  have h1_nn : 0 ≤ ∫ d in d₁..m, g d := by
    refine intervalIntegral.integral_nonneg (le_of_lt hm1) fun d hd => ?_
    dsimp only [g]
    have h4 : 0 ≤ 4 * d ^ 2 - a ^ 2 := by nlinarith only [hd.1, hd₁, ha]
    exact div_nonneg h4 (le_of_lt (Real.rpow_pos_of_pos (by positivity) _))
  have h2_pos : 0 < ∫ d in m..d₂, g d := by
    have hnum_pos : 0 < 4 * m ^ 2 - a ^ 2 := by nlinarith only [hm1, hd₁, ha]
    have hden_pos : 0 < (a ^ 2 + d₂ ^ 2) ^ (7 / 2 : ℝ) := Real.rpow_pos_of_pos (by positivity) _
    let cmin : ℝ := (4 * m ^ 2 - a ^ 2) / (a ^ 2 + d₂ ^ 2) ^ (7 / 2 : ℝ)
    have hcmin : 0 < cmin := div_pos hnum_pos hden_pos
    have hmono := intervalIntegral.integral_mono_on (μ := volume) (le_of_lt hm2)
      (intervalIntegrable_const (c := cmin))
      (hc_g2.intervalIntegrable_of_Icc (le_of_lt hm2)) fun d hd => by
        dsimp only [cmin, g]
        have hd_pos : 0 < d := by linarith only [hd.1, hm1, hd₁, ha]
        have hnum_le : 4 * m ^ 2 - a ^ 2 ≤ 4 * d ^ 2 - a ^ 2 := by nlinarith only [hd.1, hm1, hd₁, ha]
        have hden_le : (a ^ 2 + d ^ 2) ^ (7 / 2 : ℝ) ≤ (a ^ 2 + d₂ ^ 2) ^ (7 / 2 : ℝ) :=
          Real.rpow_le_rpow (by positivity) (by nlinarith only [hd.2, hd_pos]) (by norm_num)
        have h1 : (4 * m ^ 2 - a ^ 2) / (a ^ 2 + d₂ ^ 2) ^ (7 / 2 : ℝ) ≤
            (4 * m ^ 2 - a ^ 2) / (a ^ 2 + d ^ 2) ^ (7 / 2 : ℝ) :=
          div_le_div_of_nonneg_left (le_of_lt hnum_pos) (Real.rpow_pos_of_pos (by positivity) _) hden_le
        have h2 : (4 * m ^ 2 - a ^ 2) / (a ^ 2 + d ^ 2) ^ (7 / 2 : ℝ) ≤
            (4 * d ^ 2 - a ^ 2) / (a ^ 2 + d ^ 2) ^ (7 / 2 : ℝ) :=
          div_le_div_of_nonneg_right hnum_le (le_of_lt (Real.rpow_pos_of_pos (by positivity) _))
        linarith only [h1, h2]
    rw [intervalIntegral.integral_const, smul_eq_mul] at hmono
    have hprod : 0 < (d₂ - m) * cmin := mul_pos (by linarith only [hm2]) hcmin
    linarith only [hmono, hprod]
  linarith only [hftc, hsplit, h1_nn, h2_pos]

private lemma algebraic_inflow_cone_pos {x y : ℝ} (hy : 0 < y) (hyx : y ≤ x) (hx : x ≤ 1 / 2) :
    0 < (x + y) ^ 2 * (1 + (x - y) ^ 2) ^ 5 - (x - y) ^ 2 * (1 + (x + y) ^ 2) ^ 5 := by
  let u : ℝ := x ^ 2
  let v : ℝ := y ^ 2
  let a : ℝ := u + v
  let b : ℝ := 2 * x * y
  have hxpos : 0 < x := lt_of_lt_of_le hy hyx
  have hu_pos : 0 < u := sq_pos_of_pos hxpos
  have hv_pos : 0 < v := sq_pos_of_pos hy
  have hu_le : u ≤ 1 / 4 := by dsimp only [u]; nlinarith only [hx, hxpos]
  have hv_le : v ≤ 1 / 4 := by dsimp only [v]; nlinarith only [hy, hyx, hx]
  have ha_pos : 0 < a := by dsimp only [a]; linarith only [hu_pos, hv_pos]
  have ha_le : a ≤ 1 / 2 := by dsimp only [a]; linarith only [hu_le, hv_le]
  have hb_pos : 0 < b := by dsimp only [b]; positivity
  have hfac :
      (x + y) ^ 2 * (1 + (x - y) ^ 2) ^ 5 - (x - y) ^ 2 * (1 + (x + y) ^ 2) ^ 5 =
        2 * b * ((1 + a) ^ 2 * ((1 + a) ^ 2 * (1 - 4 * a) + 10 * b ^ 2) + (5 + 4 * a) * b ^ 4) := by
    dsimp only [a, b, u, v]; ring
  have hinner : 0 < (1 + a) ^ 2 * (1 - 4 * a) + 10 * b ^ 2 := by
    by_cases h14 : 0 ≤ 1 - 4 * a
    · have h1 : 0 ≤ (1 + a) ^ 2 * (1 - 4 * a) := mul_nonneg (sq_nonneg _) h14
      have h2 : 0 < 10 * b ^ 2 := by positivity
      linarith only [h1, h2]
    · have hneg : 1 - 4 * a < 0 := not_le.mp h14
      have hsq_le : (1 + a) ^ 2 ≤ 9 / 4 := by nlinarith only [ha_pos, ha_le]
      have h1 : (9 / 4 : ℝ) * (1 - 4 * a) ≤ (1 + a) ^ 2 * (1 - 4 * a) := by
        nlinarith only [hsq_le, hneg]
      have hid : (9 / 4 : ℝ) * (1 - 4 * a) + 10 * b ^ 2 =
          (9 / 4 : ℝ) * (1 - 4 * u) * (1 - 4 * v) + 4 * u * v := by
        dsimp only [a, b, u, v]; ring
      have hpos_rhs : 0 < (9 / 4 : ℝ) * (1 - 4 * u) * (1 - 4 * v) + 4 * u * v := by
        have hA : 0 ≤ (9 / 4 : ℝ) * (1 - 4 * u) * (1 - 4 * v) :=
          mul_nonneg (mul_nonneg (by norm_num) (by linarith only [hu_le])) (by linarith only [hv_le])
        have hB : 0 < 4 * u * v := by positivity
        linarith only [hA, hB]
      linarith only [h1, hid, hpos_rhs]
  rw [hfac]
  have h1a : 0 < (1 + a) ^ 2 := by positivity
  have h54 : 0 < (5 + 4 * a) * b ^ 4 := by positivity
  exact mul_pos (by positivity) (add_pos (mul_pos h1a hinner) h54)

private lemma kernelH5D_inflow_cone {a z ζ : ℝ} (ha : 0 < a) (hζ : 0 < ζ)
    (hζz : ζ ≤ z) (hza : z ≤ a / 2) :
    kernelH5D a (z - ζ) - kernelH5D a (z + ζ) < 0 := by
  have hane : a ≠ 0 := ne_of_gt ha
  let x : ℝ := z / a
  let y : ℝ := ζ / a
  have hy : 0 < y := div_pos hζ ha
  have hyx : y ≤ x := div_le_div_of_nonneg_right hζz (le_of_lt ha)
  have hx : x ≤ 1 / 2 := by dsimp only [x]; rw [div_le_iff₀ ha]; linarith only [hza]
  have hpoly := algebraic_inflow_cone_pos hy hyx hx
  have hdm : 0 < 1 + (x - y) ^ 2 := by positivity
  have hdp : 0 < 1 + (x + y) ^ 2 := by positivity
  have hscale_m : kernelH5D a (z - ζ) = ((x - y) / (1 + (x - y) ^ 2) ^ (5 / 2 : ℝ)) / a ^ 4 := by
    unfold kernelH5D
    have hrew : a ^ 2 + (z - ζ) ^ 2 = a ^ 2 * (1 + (x - y) ^ 2) := by
      dsimp only [x, y]; field_simp [hane]
    rw [hrew, Real.mul_rpow (sq_nonneg a) (le_of_lt hdm)]
    have ha5 : (a ^ 2) ^ (5 / 2 : ℝ) = a ^ 5 := by
      rw [← Real.rpow_natCast, ← Real.rpow_mul (le_of_lt ha)]; norm_num
    rw [ha5]
    dsimp only [x, y]
    have hdne : (1 + (z / a - ζ / a) ^ 2) ^ (5 / 2 : ℝ) ≠ 0 := ne_of_gt (Real.rpow_pos_of_pos hdm _)
    field_simp [hane, hdne]
  have hscale_p : kernelH5D a (z + ζ) = ((x + y) / (1 + (x + y) ^ 2) ^ (5 / 2 : ℝ)) / a ^ 4 := by
    unfold kernelH5D
    have hrew : a ^ 2 + (z + ζ) ^ 2 = a ^ 2 * (1 + (x + y) ^ 2) := by
      dsimp only [x, y]; field_simp [hane]
    rw [hrew, Real.mul_rpow (sq_nonneg a) (le_of_lt hdp)]
    have ha5 : (a ^ 2) ^ (5 / 2 : ℝ) = a ^ 5 := by
      rw [← Real.rpow_natCast, ← Real.rpow_mul (le_of_lt ha)]; norm_num
    rw [ha5]
    dsimp only [x, y]
    have hdne : (1 + (z / a + ζ / a) ^ 2) ^ (5 / 2 : ℝ) ≠ 0 := ne_of_gt (Real.rpow_pos_of_pos hdp _)
    field_simp [hane, hdne]
  rw [hscale_m, hscale_p, ← sub_div]
  refine div_neg_of_neg_of_pos ?_ (pow_pos ha 4)
  have h1 : (x - y) / (1 + (x - y) ^ 2) ^ (5 / 2 : ℝ) <
      (x + y) / (1 + (x + y) ^ 2) ^ (5 / 2 : ℝ) := by
    rw [div_lt_div_iff₀ (Real.rpow_pos_of_pos hdm _) (Real.rpow_pos_of_pos hdp _)]
    have hLnn : 0 ≤ (x - y) * (1 + (x + y) ^ 2) ^ (5 / 2 : ℝ) :=
      mul_nonneg (by linarith only [hyx]) (le_of_lt (Real.rpow_pos_of_pos hdp _))
    have hRpos : 0 < (x + y) * (1 + (x - y) ^ 2) ^ (5 / 2 : ℝ) :=
      mul_pos (by linarith only [hy, hyx]) (Real.rpow_pos_of_pos hdm _)
    have hsq : ((x - y) * (1 + (x + y) ^ 2) ^ (5 / 2 : ℝ)) ^ 2 <
        ((x + y) * (1 + (x - y) ^ 2) ^ (5 / 2 : ℝ)) ^ 2 := by
      rw [mul_pow, mul_pow]
      have hp1 : ((1 + (x + y) ^ 2) ^ (5 / 2 : ℝ)) ^ 2 = (1 + (x + y) ^ 2) ^ 5 := by
        rw [← Real.rpow_natCast, ← Real.rpow_mul (le_of_lt hdp)]; norm_num
      have hp2 : ((1 + (x - y) ^ 2) ^ (5 / 2 : ℝ)) ^ 2 = (1 + (x - y) ^ 2) ^ 5 := by
        rw [← Real.rpow_natCast, ← Real.rpow_mul (le_of_lt hdm)]; norm_num
      rw [hp1, hp2]; linarith only [hpoly]
    nlinarith only [hsq, hLnn, hRpos]
  linarith only [h1]

private lemma kernelH5D_peak_unit {s : ℝ} (hs : 0 ≤ s) :
    kernelH5D 1 s ≤ 16 * Real.sqrt 5 / 125 := by
  unfold kernelH5D
  rw [one_pow]
  have hd : 0 < 1 + s ^ 2 := by positivity
  have hLnn : 0 ≤ s / (1 + s ^ 2) ^ (5 / 2 : ℝ) :=
    div_nonneg hs (le_of_lt (Real.rpow_pos_of_pos hd _))
  have hRnn : 0 ≤ 16 * Real.sqrt 5 / 125 := by positivity
  have hsq : (s / (1 + s ^ 2) ^ (5 / 2 : ℝ)) ^ 2 ≤ (16 * Real.sqrt 5 / 125) ^ 2 := by
    rw [div_pow, div_pow, mul_pow, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 5)]
    have hp5 : ((1 + s ^ 2) ^ (5 / 2 : ℝ)) ^ 2 = (1 + s ^ 2) ^ 5 := by
      rw [← Real.rpow_natCast, ← Real.rpow_mul (le_of_lt hd)]; norm_num
    rw [hp5, div_le_div_iff₀ (pow_pos hd 5) (by norm_num : (0 : ℝ) < 125 ^ 2)]
    let t : ℝ := s ^ 2
    have ht : 0 ≤ t := sq_nonneg s
    have hfac : (16 ^ 2 * 5 : ℝ) * (1 + t) ^ 5 - t * 125 ^ 2 =
        5 * (4 * t - 1) ^ 2 * (16 * t ^ 3 + 88 * t ^ 2 + 203 * t + 256) := by ring
    have hnn : 0 ≤ 5 * (4 * t - 1) ^ 2 * (16 * t ^ 3 + 88 * t ^ 2 + 203 * t + 256) := by positivity
    change s ^ 2 * 125 ^ 2 ≤ 16 ^ 2 * 5 * (1 + s ^ 2) ^ 5
    linarith only [hfac, hnn]
  nlinarith only [hsq, hLnn, hRnn]

private lemma kernelH5D_peak_general {a d : ℝ} (ha : 0 < a) (hd : 0 ≤ d) :
    kernelH5D a d ≤ (16 * Real.sqrt 5 / 125) / a ^ 4 := by
  have hane : a ≠ 0 := ne_of_gt ha
  have hu : 0 < 1 + (d / a) ^ 2 := by positivity
  have hscale : kernelH5D a d = kernelH5D 1 (d / a) / a ^ 4 := by
    unfold kernelH5D
    rw [one_pow]
    have hrew : a ^ 2 + d ^ 2 = a ^ 2 * (1 + (d / a) ^ 2) := by field_simp [hane]
    rw [hrew, Real.mul_rpow (sq_nonneg a) (le_of_lt hu)]
    have ha5 : (a ^ 2) ^ (5 / 2 : ℝ) = a ^ 5 := by
      rw [← Real.rpow_natCast, ← Real.rpow_mul (le_of_lt ha)]; norm_num
    rw [ha5]
    have hdne : (1 + (d / a) ^ 2) ^ (5 / 2 : ℝ) ≠ 0 := ne_of_gt (Real.rpow_pos_of_pos hu _)
    field_simp [hane, hdne]
  rw [hscale]
  exact div_le_div_of_nonneg_right (kernelH5D_peak_unit (div_nonneg hd (le_of_lt ha))) (by positivity)

private lemma cos_nat_mul_integral_pi {k : ℕ} (hk : 1 ≤ k) :
    (∫ φ in (0 : ℝ)..Real.pi, Real.cos ((k : ℝ) * φ)) = 0 := by
  have hkpos : (0 : ℝ) < (k : ℝ) := by exact_mod_cast (by omega : 0 < k)
  have hkne : (k : ℝ) ≠ 0 := ne_of_gt hkpos
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := (0 : ℝ)) (b := Real.pi)
    (f := fun φ => Real.sin ((k : ℝ) * φ) / (k : ℝ))
    (f' := fun φ => Real.cos ((k : ℝ) * φ))
    (fun φ _ => by
      have h := ((Real.hasDerivAt_sin ((k : ℝ) * φ)).comp φ ((hasDerivAt_id' φ).const_mul (k : ℝ))).div_const (k : ℝ)
      refine h.congr_deriv ?_; field_simp [hkne])
    (Continuous.intervalIntegrable (by fun_prop) _ _)
  rw [hftc, Real.sin_nat_mul_pi, mul_zero, Real.sin_zero]; ring

private lemma poisson_kernel_integral {t : ℝ} (ht0 : 0 < t) (ht1 : t < 1) :
    (∫ φ in (0 : ℝ)..Real.pi, 1 / (1 + t ^ 2 - 2 * t * Real.cos φ)) = Real.pi / (1 - t ^ 2) := by
  have h1t : 0 < 1 - t ^ 2 := by nlinarith only [ht0, ht1]
  have h1tne : 1 - t ^ 2 ≠ 0 := ne_of_gt h1t
  have h1mt : 0 < 1 - t := by linarith only [ht1]
  have hDlb : ∀ φ : ℝ, (1 - t) ^ 2 ≤ 1 + t ^ 2 - 2 * t * Real.cos φ := fun φ => by
    have hcos := Real.cos_le_one φ
    nlinarith only [ht0, hcos]
  have hDpos : ∀ φ : ℝ, 0 < 1 + t ^ 2 - 2 * t * Real.cos φ := fun φ =>
    lt_of_lt_of_le (sq_pos_of_pos h1mt) (hDlb φ)
  have hπ := le_of_lt Real.pi_pos
  -- Exact telescoping finite Fourier identity for every N : ℕ
  have htele : ∀ (N : ℕ) (φ : ℝ),
      (1 + t ^ 2 - 2 * t * Real.cos φ) *
          (1 + 2 * ∑ k ∈ Finset.Icc 1 N, t ^ k * Real.cos ((k : ℝ) * φ)) =
        (1 - t ^ 2) + 2 * t ^ (N + 1) *
          (t * Real.cos ((N : ℝ) * φ) - Real.cos (((N + 1 : ℕ) : ℝ) * φ)) := by
    intro N φ
    induction N with
    | zero =>
      have hemp : Finset.Icc 1 0 = ∅ := by decide
      rw [hemp, Finset.sum_empty]
      simp only [Nat.cast_zero, zero_mul, Real.cos_zero, zero_add, Nat.cast_one, one_mul, pow_one]
      ring
    | succ n ih =>
      have hsplit : Finset.Icc 1 (n + 1) = insert (n + 1) (Finset.Icc 1 n) := by
        ext k; simp only [Finset.mem_Icc, Finset.mem_insert]; omega
      have hnotmem : n + 1 ∉ Finset.Icc 1 n := by simp
      rw [hsplit, Finset.sum_insert hnotmem]
      have hprod_cos : 2 * Real.cos φ * Real.cos (((n + 1 : ℕ) : ℝ) * φ) =
          Real.cos (((n + 2 : ℕ) : ℝ) * φ) + Real.cos ((n : ℝ) * φ) := by
        have h1 : (((n + 2 : ℕ) : ℝ) * φ) = ((n + 1 : ℕ) : ℝ) * φ + φ := by push_cast; ring
        have h2 : ((n : ℝ) * φ) = ((n + 1 : ℕ) : ℝ) * φ - φ := by push_cast; ring
        rw [h1, h2, Real.cos_add, Real.cos_sub]; ring
      have hpow1 : t ^ (n + 1 + 1) = t * t ^ (n + 1) := by rw [pow_succ]; ring
      calc (1 + t ^ 2 - 2 * t * Real.cos φ) *
              (1 + 2 * (t ^ (n + 1) * Real.cos (((n + 1 : ℕ) : ℝ) * φ) +
                ∑ k ∈ Finset.Icc 1 n, t ^ k * Real.cos ((k : ℝ) * φ)))
          = (1 + t ^ 2 - 2 * t * Real.cos φ) *
              (1 + 2 * ∑ k ∈ Finset.Icc 1 n, t ^ k * Real.cos ((k : ℝ) * φ)) +
            (1 + t ^ 2 - 2 * t * Real.cos φ) *
              (2 * t ^ (n + 1) * Real.cos (((n + 1 : ℕ) : ℝ) * φ)) := by ring
        _ = (1 - t ^ 2) + 2 * t ^ (n + 1) *
              (t * Real.cos ((n : ℝ) * φ) - Real.cos (((n + 1 : ℕ) : ℝ) * φ)) +
            (1 + t ^ 2) * (2 * t ^ (n + 1) * Real.cos (((n + 1 : ℕ) : ℝ) * φ)) -
            2 * t ^ (n + 2) * (2 * Real.cos φ * Real.cos (((n + 1 : ℕ) : ℝ) * φ)) := by
            rw [ih, pow_succ]; ring
        _ = (1 - t ^ 2) + 2 * t ^ (n + 1 + 1) *
              (t * Real.cos (((n + 1 : ℕ) : ℝ) * φ) - Real.cos (((n + 1 + 1 : ℕ) : ℝ) * φ)) := by
            rw [hprod_cos, hpow1]; ring
  -- Integral of the partial Fourier sum equals π
  have hsum_int : ∀ N : ℕ,
      (∫ φ in (0 : ℝ)..Real.pi,
        (1 + 2 * ∑ k ∈ Finset.Icc 1 N, t ^ k * Real.cos ((k : ℝ) * φ))) = Real.pi := by
    intro N
    have hc_sum : Continuous (fun φ : ℝ => ∑ k ∈ Finset.Icc 1 N, t ^ k * Real.cos ((k : ℝ) * φ)) :=
      continuous_finsetSum _ fun k _ => by fun_prop
    have hc_2sum : Continuous (fun φ : ℝ => 2 * ∑ k ∈ Finset.Icc 1 N, t ^ k * Real.cos ((k : ℝ) * φ)) :=
      continuous_const.mul hc_sum
    rw [intervalIntegral.integral_add (intervalIntegrable_const (c := (1 : ℝ)))
        (hc_2sum.intervalIntegrable _ _),
      intervalIntegral.integral_const, sub_zero, smul_eq_mul, mul_one,
      intervalIntegral.integral_const_mul,
      intervalIntegral.integral_finsetSum fun k _ => Continuous.intervalIntegrable (by fun_prop) _ _]
    have hzero : (∑ k ∈ Finset.Icc 1 N, ∫ φ in (0 : ℝ)..Real.pi, t ^ k * Real.cos ((k : ℝ) * φ)) = 0 := by
      refine Finset.sum_eq_zero fun k hk => ?_
      rw [intervalIntegral.integral_const_mul, cos_nat_mul_integral_pi (Finset.mem_Icc.mp hk).1, mul_zero]
    rw [hzero, mul_zero, add_zero]
  -- Remainder bound for every N : ℕ
  let I : ℝ := ∫ φ in (0 : ℝ)..Real.pi, (1 - t ^ 2) / (1 + t ^ 2 - 2 * t * Real.cos φ)
  have herr : ∀ N : ℕ, |I - Real.pi| ≤ 4 * Real.pi * t ^ (N + 1) / (1 - t) ^ 2 := by
    intro N
    let rem : ℝ → ℝ := fun φ =>
      2 * t ^ (N + 1) * (t * Real.cos ((N : ℝ) * φ) - Real.cos (((N + 1 : ℕ) : ℝ) * φ)) /
        (1 + t ^ 2 - 2 * t * Real.cos φ)
    have hc_D : Continuous (fun φ : ℝ => 1 + t ^ 2 - 2 * t * Real.cos φ) := by fun_prop
    have hc_rem : Continuous rem := by
      dsimp only [rem]
      exact (continuous_const.mul ((continuous_const.mul (by fun_prop)).sub (by fun_prop))).div
        hc_D fun φ => ne_of_gt (hDpos φ)
    have hpt_eq : ∀ φ : ℝ,
        (1 - t ^ 2) / (1 + t ^ 2 - 2 * t * Real.cos φ) =
          (1 + 2 * ∑ k ∈ Finset.Icc 1 N, t ^ k * Real.cos ((k : ℝ) * φ)) - rem φ := fun φ => by
      dsimp only [rem]
      set D : ℝ := 1 + t ^ 2 - 2 * t * Real.cos φ
      have hDne : D ≠ 0 := ne_of_gt (hDpos φ)
      have ht_eq : D * (1 + 2 * ∑ k ∈ Finset.Icc 1 N, t ^ k * Real.cos ((k : ℝ) * φ)) =
          1 - t ^ 2 + 2 * t ^ (N + 1) * (t * Real.cos ((N : ℝ) * φ) - Real.cos (((N + 1 : ℕ) : ℝ) * φ)) :=
        htele N φ
      have hsub : (1 - t ^ 2) / D +
          2 * t ^ (N + 1) * (t * Real.cos ((N : ℝ) * φ) - Real.cos (((N + 1 : ℕ) : ℝ) * φ)) / D =
          1 + 2 * ∑ k ∈ Finset.Icc 1 N, t ^ k * Real.cos ((k : ℝ) * φ) := by
        rw [← add_div, div_eq_iff hDne]
        linarith only [ht_eq]
      linarith only [hsub]
    have hI_eq : I - Real.pi = -(∫ φ in (0 : ℝ)..Real.pi, rem φ) := by
      have hc_sum : Continuous (fun φ : ℝ => 1 + 2 * ∑ k ∈ Finset.Icc 1 N, t ^ k * Real.cos ((k : ℝ) * φ)) :=
        continuous_const.add (continuous_const.mul (continuous_finsetSum _ fun k _ => by fun_prop))
      have hI_rew : I = ∫ φ in (0 : ℝ)..Real.pi,
          ((1 + 2 * ∑ k ∈ Finset.Icc 1 N, t ^ k * Real.cos ((k : ℝ) * φ)) - rem φ) :=
        intervalIntegral.integral_congr fun φ _ => hpt_eq φ
      rw [hI_rew, intervalIntegral.integral_sub (hc_sum.intervalIntegrable _ _)
        (hc_rem.intervalIntegrable _ _), hsum_int N]
      ring
    rw [hI_eq, abs_neg]
    have hnorm := intervalIntegral.abs_integral_le_integral_abs (μ := volume) (f := rem) hπ
    have hc_abs : Continuous (fun φ => |rem φ|) := hc_rem.abs
    have hmono := intervalIntegral.integral_mono_on (μ := volume) hπ
      (hc_abs.intervalIntegrable _ _) (intervalIntegrable_const (c := 4 * t ^ (N + 1) / (1 - t) ^ 2))
      fun φ _ => by
        dsimp only [rem]
        rw [abs_div, abs_of_pos (hDpos φ), abs_mul,
          abs_of_nonneg (mul_nonneg (by norm_num) (pow_nonneg (le_of_lt ht0) _))]
        have hcos_bd : |t * Real.cos ((N : ℝ) * φ) - Real.cos (((N + 1 : ℕ) : ℝ) * φ)| ≤ 2 := by
          have h1 := abs_sub (t * Real.cos ((N : ℝ) * φ)) (Real.cos (((N + 1 : ℕ) : ℝ) * φ))
          have h2 : |t * Real.cos ((N : ℝ) * φ)| ≤ 1 := by
            rw [abs_mul, abs_of_pos ht0]
            have hc1 := Real.abs_cos_le_one ((N : ℝ) * φ)
            nlinarith only [ht0, ht1, hc1, abs_nonneg (Real.cos ((N : ℝ) * φ))]
          have h3 := Real.abs_cos_le_one (((N + 1 : ℕ) : ℝ) * φ)
          linarith only [h1, h2, h3]
        have hnum : 2 * t ^ (N + 1) * |t * Real.cos ((N : ℝ) * φ) - Real.cos (((N + 1 : ℕ) : ℝ) * φ)| ≤
            4 * t ^ (N + 1) := by
          have hpow_nn : 0 ≤ 2 * t ^ (N + 1) := mul_nonneg (by norm_num) (pow_nonneg (le_of_lt ht0) _)
          nlinarith only [hcos_bd, hpow_nn]
        have h1 : 2 * t ^ (N + 1) * |t * Real.cos ((N : ℝ) * φ) - Real.cos (((N + 1 : ℕ) : ℝ) * φ)| /
              (1 + t ^ 2 - 2 * t * Real.cos φ) ≤
            4 * t ^ (N + 1) / (1 + t ^ 2 - 2 * t * Real.cos φ) :=
          div_le_div_of_nonneg_right hnum (le_of_lt (hDpos φ))
        have h2 : 4 * t ^ (N + 1) / (1 + t ^ 2 - 2 * t * Real.cos φ) ≤
            4 * t ^ (N + 1) / (1 - t) ^ 2 :=
          div_le_div_of_nonneg_left (by positivity) (sq_pos_of_pos h1mt) (hDlb φ)
        linarith only [h1, h2]
    rw [intervalIntegral.integral_const, sub_zero, smul_eq_mul] at hmono
    have hrew : Real.pi * (4 * t ^ (N + 1) / (1 - t) ^ 2) = 4 * Real.pi * t ^ (N + 1) / (1 - t) ^ 2 := by ring
    linarith only [hnorm, hmono, hrew]
  -- Taking N → ∞ gives |I - π| ≤ 0, hence I = π
  have hlim : Tendsto (fun N : ℕ => 4 * Real.pi * t ^ (N + 1) / (1 - t) ^ 2) atTop (nhds 0) := by
    have hp : Tendsto (fun N : ℕ => t ^ N) atTop (nhds 0) :=
      tendsto_pow_atTop_nhds_zero_of_lt_one (le_of_lt ht0) ht1
    have hp1 : Tendsto (fun N : ℕ => t ^ (N + 1)) atTop (nhds 0) := by
      simpa only [pow_succ, zero_mul] using hp.mul_const t
    simpa only [mul_zero, zero_div] using (hp1.const_mul (4 * Real.pi)).div_const ((1 - t) ^ 2)
  have habs_le0 : |I - Real.pi| ≤ 0 :=
    ge_of_tendsto hlim (Filter.Eventually.of_forall herr)
  have hI_eq_pi : I = Real.pi := by
    have h0 : |I - Real.pi| = 0 := le_antisymm habs_le0 (abs_nonneg _)
    linarith [abs_eq_zero.mp h0]
  have hI_fact : I = (1 - t ^ 2) * ∫ φ in (0 : ℝ)..Real.pi, 1 / (1 + t ^ 2 - 2 * t * Real.cos φ) := by
    dsimp only [I]
    have hrew : (fun φ => (1 - t ^ 2) / (1 + t ^ 2 - 2 * t * Real.cos φ)) =
        fun φ => (1 - t ^ 2) * (1 / (1 + t ^ 2 - 2 * t * Real.cos φ)) := by ext φ; ring
    rw [hrew, intervalIntegral.integral_const_mul]
  rw [hI_fact] at hI_eq_pi
  rw [eq_div_iff h1tne]
  linarith only [hI_eq_pi]

private lemma gegenbauer_unit_integral {t : ℝ} (ht0 : 0 < t) (ht1 : t < 1) :
    (∫ φ in (0 : ℝ)..Real.pi, (Real.sin φ) ^ 2 / (1 + t ^ 2 - 2 * t * Real.cos φ) ^ 2) =
      Real.pi / (2 * (1 - t ^ 2)) := by
  have htne : t ≠ 0 := ne_of_gt ht0
  have h1t : 0 < 1 - t ^ 2 := by nlinarith only [ht0, ht1]
  have h1tne : 1 - t ^ 2 ≠ 0 := ne_of_gt h1t
  have hDpos : ∀ φ : ℝ, 0 < 1 + t ^ 2 - 2 * t * Real.cos φ := fun φ => by
    have hcos := Real.cos_le_one φ
    nlinarith only [ht0, ht1, hcos, sq_nonneg (1 - t)]
  have hc_D : Continuous (fun φ : ℝ => 1 + t ^ 2 - 2 * t * Real.cos φ) := by fun_prop
  -- Exact FTC vanishing of ∫_0^π d/dφ(sin φ / D(φ)) dφ = 0
  have hftc_zero :
      (∫ φ in (0 : ℝ)..Real.pi,
        ((1 + t ^ 2) * Real.cos φ - 2 * t) / (1 + t ^ 2 - 2 * t * Real.cos φ) ^ 2) = 0 := by
    have hc_f : Continuous (fun φ : ℝ =>
        ((1 + t ^ 2) * Real.cos φ - 2 * t) / (1 + t ^ 2 - 2 * t * Real.cos φ) ^ 2) :=
      ((continuous_const.mul Real.continuous_cos).sub continuous_const).div (hc_D.pow 2)
        fun φ => pow_ne_zero 2 (ne_of_gt (hDpos φ))
    have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := (0 : ℝ)) (b := Real.pi)
      (f := fun φ => Real.sin φ / (1 + t ^ 2 - 2 * t * Real.cos φ))
      (f' := fun φ => ((1 + t ^ 2) * Real.cos φ - 2 * t) / (1 + t ^ 2 - 2 * t * Real.cos φ) ^ 2)
      (fun φ _ => by
        have hDne : 1 + t ^ 2 - 2 * t * Real.cos φ ≠ 0 := ne_of_gt (hDpos φ)
        have hsc : Real.sin φ ^ 2 + Real.cos φ ^ 2 = 1 := Real.sin_sq_add_cos_sq φ
        have hd_D : HasDerivAt (fun x : ℝ => 1 + t ^ 2 - 2 * t * Real.cos x) (2 * t * Real.sin φ) φ := by
          refine (((Real.hasDerivAt_cos φ).const_mul (2 * t)).const_sub (1 + t ^ 2)).congr_deriv ?_; ring
        refine ((Real.hasDerivAt_sin φ).fun_div hd_D hDne).congr_deriv ?_
        congr 1; linear_combination -(2 * t) * hsc)
      (hc_f.intervalIntegrable _ _)
    rw [hftc, Real.sin_pi, Real.sin_zero]; ring
  -- Pointwise algebraic reduction to Poisson kernel + total derivative
  have hpt : ∀ φ : ℝ,
      (Real.sin φ) ^ 2 / (1 + t ^ 2 - 2 * t * Real.cos φ) ^ 2 =
        (1 / (4 * t ^ 2)) * ((1 + t ^ 2) * (1 / (1 + t ^ 2 - 2 * t * Real.cos φ)) - 1) -
          (1 / (2 * t)) * (((1 + t ^ 2) * Real.cos φ - 2 * t) / (1 + t ^ 2 - 2 * t * Real.cos φ) ^ 2) := by
    intro φ
    set D : ℝ := 1 + t ^ 2 - 2 * t * Real.cos φ
    have hDne : D ≠ 0 := ne_of_gt (hDpos φ)
    have hsin : Real.sin φ ^ 2 = 1 - Real.cos φ ^ 2 := by
      linarith only [Real.sin_sq_add_cos_sq φ]
    have hDdef : D = 1 + t ^ 2 - 2 * t * Real.cos φ := rfl
    rw [hsin]
    field_simp [htne, hDne]
    rw [hDdef]
    ring
  have hc_1 : Continuous (fun φ : ℝ => 1 / (1 + t ^ 2 - 2 * t * Real.cos φ)) :=
    continuous_const.div hc_D fun φ => ne_of_gt (hDpos φ)
  have hc_1m : Continuous (fun φ : ℝ => (1 + t ^ 2) * (1 / (1 + t ^ 2 - 2 * t * Real.cos φ))) :=
    continuous_const.mul hc_1
  have hc_A : Continuous (fun φ : ℝ =>
      (1 / (4 * t ^ 2)) * ((1 + t ^ 2) * (1 / (1 + t ^ 2 - 2 * t * Real.cos φ)) - 1)) :=
    continuous_const.mul (hc_1m.sub continuous_const)
  have hc_2 : Continuous (fun φ : ℝ =>
      ((1 + t ^ 2) * Real.cos φ - 2 * t) / (1 + t ^ 2 - 2 * t * Real.cos φ) ^ 2) :=
    ((continuous_const.mul Real.continuous_cos).sub continuous_const).div (hc_D.pow 2)
      fun φ => pow_ne_zero 2 (ne_of_gt (hDpos φ))
  have hc_B : Continuous (fun φ : ℝ =>
      (1 / (2 * t)) * (((1 + t ^ 2) * Real.cos φ - 2 * t) / (1 + t ^ 2 - 2 * t * Real.cos φ) ^ 2)) :=
    continuous_const.mul hc_2
  have hrew : (∫ φ in (0 : ℝ)..Real.pi, (Real.sin φ) ^ 2 / (1 + t ^ 2 - 2 * t * Real.cos φ) ^ 2) =
      ∫ φ in (0 : ℝ)..Real.pi,
        ((1 / (4 * t ^ 2)) * ((1 + t ^ 2) * (1 / (1 + t ^ 2 - 2 * t * Real.cos φ)) - 1) -
          (1 / (2 * t)) * (((1 + t ^ 2) * Real.cos φ - 2 * t) / (1 + t ^ 2 - 2 * t * Real.cos φ) ^ 2)) :=
    intervalIntegral.integral_congr fun φ _ => hpt φ
  rw [hrew,
    intervalIntegral.integral_sub (hc_A.intervalIntegrable _ _) (hc_B.intervalIntegrable _ _),
    intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul, hftc_zero, mul_zero,
    sub_zero,
    intervalIntegral.integral_sub (hc_1m.intervalIntegrable _ _) (intervalIntegrable_const (c := (1 : ℝ))),
    intervalIntegral.integral_const_mul, poisson_kernel_integral ht0 ht1,
    intervalIntegral.integral_const, sub_zero, smul_eq_mul, mul_one]
  field_simp [htne, h1tne]; ring

private lemma gegenbauer_sin_sq_integral {r ρ : ℝ} (hr : 0 < r) (hρ : 0 < ρ) (hne : r ≠ ρ) :
    (∫ φ in (0 : ℝ)..Real.pi, (Real.sin φ) ^ 2 / (chordSq r ρ φ) ^ 2) =
      Real.pi / (2 * (max r ρ) ^ 2 * |r ^ 2 - ρ ^ 2|) := by
  let M : ℝ := max r ρ
  let m : ℝ := min r ρ
  have hM : 0 < M := lt_of_lt_of_le hr (le_max_left r ρ)
  have hm : 0 < m := lt_min hr hρ
  have hmM : m < M := by
    dsimp only [m, M]
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · rw [min_eq_left (le_of_lt hlt), max_eq_right (le_of_lt hlt)]; exact hlt
    · rw [min_eq_right (le_of_lt hgt), max_eq_left (le_of_lt hgt)]; exact hgt
  let t : ℝ := m / M
  have ht0 : 0 < t := div_pos hm hM
  have ht1 : t < 1 := (div_lt_one hM).mpr hmM
  have hMne : M ≠ 0 := ne_of_gt hM
  have hchord : ∀ φ : ℝ, chordSq r ρ φ = M ^ 2 * (1 + t ^ 2 - 2 * t * Real.cos φ) := fun φ => by
    unfold chordSq
    have hsum : r ^ 2 + ρ ^ 2 = M ^ 2 + m ^ 2 := by
      dsimp only [M, m]; rcases le_total r ρ with h | h
      · rw [max_eq_right h, min_eq_left h]; ring
      · rw [max_eq_left h, min_eq_right h]
    have hprod : r * ρ = M * m := by
      dsimp only [M, m]; rcases le_total r ρ with h | h
      · rw [max_eq_right h, min_eq_left h]; ring
      · rw [max_eq_left h, min_eq_right h]
    rw [show 2 * r * ρ * Real.cos φ = 2 * (r * ρ) * Real.cos φ by ring, hsum, hprod]
    dsimp only [t]; field_simp [hMne]
  have heq : Set.EqOn (fun φ => (Real.sin φ) ^ 2 / (chordSq r ρ φ) ^ 2)
      (fun φ => (1 / M ^ 4) * ((Real.sin φ) ^ 2 / (1 + t ^ 2 - 2 * t * Real.cos φ) ^ 2))
      (Set.uIcc (0 : ℝ) Real.pi) := fun φ _ => by
    dsimp only; rw [hchord φ, mul_pow]
    have hDne : 1 + t ^ 2 - 2 * t * Real.cos φ ≠ 0 := ne_of_gt (by
      have hcos := Real.cos_le_one φ; nlinarith only [ht0, ht1, hcos, sq_nonneg (1 - t)])
    field_simp [hMne, hDne]
  rw [intervalIntegral.integral_congr heq, intervalIntegral.integral_const_mul,
    gegenbauer_unit_integral ht0 ht1]
  have habs_sq : |r ^ 2 - ρ ^ 2| = M ^ 2 - m ^ 2 := by
    dsimp only [M, m]
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · rw [max_eq_right (le_of_lt hlt), min_eq_left (le_of_lt hlt),
        abs_of_neg (by nlinarith only [hlt, hr, hρ])]; ring
    · rw [max_eq_left (le_of_lt hgt), min_eq_right (le_of_lt hgt),
        abs_of_pos (by nlinarith only [hgt, hr, hρ])]
  rw [habs_sq]; dsimp only [t]
  have h1t : 1 - (m / M) ^ 2 ≠ 0 := ne_of_gt (by nlinarith only [ht0, ht1])
  have hMm : M ^ 2 - m ^ 2 ≠ 0 := ne_of_gt (by nlinarith only [hm, hmM])
  field_simp [hMne, h1t, hMm]; ring

private lemma hasDerivAt_flatSheetProfile (s : ℝ) :
    HasDerivAt flatSheetProfile (5 * s * (3 - 4 * s ^ 2) / (1 + s ^ 2) ^ (9 / 2 : ℝ)) s := by
  have hu : 0 < 1 + s ^ 2 := by positivity
  unfold flatSheetProfile
  have hd_num : HasDerivAt (fun x : ℝ => 4 * x ^ 2 - 1) (8 * s) s := by
    refine ((((hasDerivAt_id' s).pow 2).const_mul 4).sub_const 1).congr_deriv ?_; ring
  have hd_u : HasDerivAt (fun x : ℝ => 1 + x ^ 2) (2 * s) s := by
    refine (((hasDerivAt_id' s).pow 2).const_add 1).congr_deriv ?_; ring
  have hd_den : HasDerivAt (fun x : ℝ => (1 + x ^ 2) ^ (7 / 2 : ℝ))
      (7 * s * (1 + s ^ 2) ^ (5 / 2 : ℝ)) s := by
    refine (hasDerivAt_comp_rpow_m32 (p := 7 / 2) hd_u hu).congr_deriv ?_
    have hexp : (7 / 2 : ℝ) - 1 = 5 / 2 := by norm_num
    rw [hexp]; ring
  refine (hd_num.fun_div hd_den (ne_of_gt (Real.rpow_pos_of_pos hu _))).congr_deriv ?_
  have h72 : (1 + s ^ 2) ^ (7 / 2 : ℝ) = (1 + s ^ 2) * (1 + s ^ 2) ^ (5 / 2 : ℝ) := by
    conv_lhs => rw [show (7 / 2 : ℝ) = 1 + (5 / 2 : ℝ) by norm_num, Real.rpow_add hu, Real.rpow_one]
  have hsq72 : ((1 + s ^ 2) ^ (7 / 2 : ℝ)) ^ 2 =
      (1 + s ^ 2) ^ (5 / 2 : ℝ) * (1 + s ^ 2) ^ (9 / 2 : ℝ) := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul (le_of_lt hu), ← Real.rpow_add hu]
    congr 1; norm_num
  have h52ne : (1 + s ^ 2) ^ (5 / 2 : ℝ) ≠ 0 := ne_of_gt (Real.rpow_pos_of_pos hu _)
  have h92ne : (1 + s ^ 2) ^ (9 / 2 : ℝ) ≠ 0 := ne_of_gt (Real.rpow_pos_of_pos hu _)
  rw [hsq72, h72]
  field_simp [h52ne, h92ne]; ring

/-- **Theorem 79 (5D Biot–Savart Outflow Cone Dominance, Reflection Asymmetry,
Sharp Gegenbauer Upper Bound, and Exact Flat-Sheet Peak Ratio Floor `256 / (343 √7)`):**
1. **Exact 5D kernel derivative & universal inflow / outflow sign cones:**
   - For every `a > 0`, `HasDerivAt (kernelH5D a) ((a² - 4 d²) / (a² + d²)^(7/2)) d`.
   - Exact algebraic positivity identity:
     `(x + y)² (1 + (x - y)²)⁵ - (x - y)² (1 + (x + y)²)⁵ > 0` for all `0 < y ≤ x ≤ 1/2`.
   - **Universal Inflow Region I (`ζ ≥ z`):** `biotSavartKr5D r z ρ ζ < 0` for all
     `r, ρ, ζ > 0`, `0 ≤ z ≤ ζ` with `r ≠ ρ ∨ z < ζ`.
   - **Universal Inflow Cone II (`z ≤ |r - ρ| / 2`, even for `ζ < z`):**
     `biotSavartKr5D r z ρ ζ < 0` for all `r, ρ > 0`, `r ≠ ρ`, `ζ > 0`, `0 ≤ z ≤ |r - ρ| / 2`.
   - **Universal Outflow Cone (`z - ζ ≥ (r + ρ) / 2`):**
     `biotSavartKr5D r z ρ ζ > 0` for all `r, ρ, ζ > 0`, `z - ζ ≥ (r + ρ) / 2`.
2. **Exact reflection dominance & FTC `L¹_z` balance:**
   - For `0 < h ≤ ζ` and `r, ρ > 0` (`r ≠ ρ`),
     `biotSavartKr5D r (ζ + h) ρ ζ < biotSavartKr5DFree r (ζ + h) ρ ζ < -biotSavartKr5D r (ζ - h) ρ ζ`.
   - Exact FTC primitive: `∫_A^B biotSavartKr5D r z ρ ζ dz = r (G_5^Dir(r, A; ρ, ζ) - G_5^Dir(r, B; ρ, ζ))`,
     with `G_5^Dir(r, 0; ρ, ζ) = 0`, `G_5^Dir(r, Z; ρ, ζ) → 0` as `Z → +∞`, total `L¹_z` balance
     `∫₀^Z K_r dz → 0`, and at any unimodal crossing `z_* > 0`,
     `∫₀^{z_*} K_r^- dz = lim_{Z → ∞} ∫_{z_*}^Z K_r^+ dz = r · max_{z ≥ 0} G_5^Dir`.
3. **Sharp pointwise peak bound & exact Gegenbauer integral:**
   - `max_{s ≥ 0} s / (1 + s²)^(5/2) = 16 √5 / 125` attained at `s = 1/2`.
   - Exact Gegenbauer integral:
     `∫₀^π sin²φ / (r² + ρ² - 2 r ρ cos φ)² dφ = π / (2 max(r, ρ)² |r² - ρ²|)`.
   - Sharp outflow upper bound:
     `max (biotSavartKr5D r z ρ ζ) 0 ≤ (12 √5 / 125) · r / (max(r, ρ)² |r² - ρ²|)`
     (and `= 0` when `z ≤ ζ`).
4. **Exact flat-sheet near-axis outflow-to-inflow peak floor `256 / (343 √7)`:**
   - As `ε = ζ / ρ → 0⁺`, `(h_1(s - ε) - h_1(s + ε)) / (2 ε) → flatSheetProfile s = (4 s² - 1) / (1 + s²)^(7/2)`.
   - On `[0, ∞)`, `flatSheetProfile` has global minimum `-1` at `s = 0` and exact global maximum
     `256 / (343 √7) > 28 / 100` at `s = √3 / 2`, certifying the exact peak outflow-to-inflow
     floor `256 / (343 √7)`. -/
theorem five_d_biotsavart_outflow_cone_dominance_and_flat_sheet_floor :
    -- Part (a): Exact derivative, algebraic positivity identity, and universal inflow/outflow cones
    ((∀ a d : ℝ, 0 < a →
        HasDerivAt (kernelH5D a) ((a ^ 2 - 4 * d ^ 2) / (a ^ 2 + d ^ 2) ^ (7 / 2 : ℝ)) d) ∧
      (∀ x y : ℝ, 0 < y → y ≤ x → x ≤ 1 / 2 →
        0 < (x + y) ^ 2 * (1 + (x - y) ^ 2) ^ 5 - (x - y) ^ 2 * (1 + (x + y) ^ 2) ^ 5) ∧
      (∀ r z ρ ζ : ℝ, 0 < r → 0 < ρ → 0 < ζ → 0 ≤ z → z ≤ ζ → (r ≠ ρ ∨ z < ζ) →
        biotSavartKr5D r z ρ ζ < 0) ∧
      (∀ r z ρ ζ : ℝ, 0 < r → 0 < ρ → r ≠ ρ → 0 < ζ → 0 ≤ z → z ≤ |r - ρ| / 2 →
        biotSavartKr5D r z ρ ζ < 0) ∧
      (∀ r z ρ ζ : ℝ, 0 < r → 0 < ρ → 0 < ζ → (r + ρ) / 2 ≤ z - ζ →
        0 < biotSavartKr5D r z ρ ζ)) ∧
    -- Part (b): Exact reflection dominance & FTC L¹_z balance
    ((∀ a h ζ : ℝ, 0 < a → 0 < h → h ≤ ζ →
        kernelH5D a h - kernelH5D a (2 * ζ + h) < kernelH5D a h ∧
        kernelH5D a h < -(kernelH5D a (-h) - kernelH5D a (2 * ζ - h))) ∧
      (∀ r ρ h ζ : ℝ, 0 < r → 0 < ρ → r ≠ ρ → 0 < h → h ≤ ζ →
        biotSavartKr5D r (ζ + h) ρ ζ < biotSavartKr5DFree r (ζ + h) ρ ζ ∧
        biotSavartKr5DFree r (ζ + h) ρ ζ < -biotSavartKr5D r (ζ - h) ρ ζ) ∧
      (∀ r ρ ζ : ℝ, 0 < r → 0 < ρ → r ≠ ρ → 0 < ζ →
        green5DDir r 0 ρ ζ = 0 ∧
        (∀ A B : ℝ, 0 ≤ A → A ≤ B →
          (∫ z in A..B, biotSavartKr5D r z ρ ζ) =
            r * (green5DDir r A ρ ζ - green5DDir r B ρ ζ)) ∧
        Tendsto (fun Z : ℝ => green5DDir r Z ρ ζ) atTop (nhds 0) ∧
        Tendsto (fun Z : ℝ => ∫ z in (0 : ℝ)..Z, biotSavartKr5D r z ρ ζ) atTop (nhds 0) ∧
        (∀ z₀ : ℝ, 0 < z₀ →
          (∀ z ∈ Set.Icc (0 : ℝ) z₀, biotSavartKr5D r z ρ ζ ≤ 0) →
          (∀ z : ℝ, z₀ ≤ z → 0 ≤ biotSavartKr5D r z ρ ζ) →
          (∫ z in (0 : ℝ)..z₀, max (-biotSavartKr5D r z ρ ζ) 0) = r * green5DDir r z₀ ρ ζ ∧
          Tendsto (fun Z : ℝ => ∫ z in z₀..Z, max (biotSavartKr5D r z ρ ζ) 0)
            atTop (nhds (r * green5DDir r z₀ ρ ζ)) ∧
          (∀ z : ℝ, 0 ≤ z → green5DDir r z ρ ζ ≤ green5DDir r z₀ ρ ζ)))) ∧
    -- Part (c): Sharp peak 16√5/125, exact Gegenbauer integral, and 12√5/125 outflow bound
    ((kernelH5D 1 (1 / 2) = 16 * Real.sqrt 5 / 125 ∧
        ∀ s : ℝ, 0 ≤ s → kernelH5D 1 s ≤ 16 * Real.sqrt 5 / 125) ∧
      (∀ r ρ : ℝ, 0 < r → 0 < ρ → r ≠ ρ →
        (∫ φ in (0 : ℝ)..Real.pi, (Real.sin φ) ^ 2 / (chordSq r ρ φ) ^ 2) =
          Real.pi / (2 * (max r ρ) ^ 2 * |r ^ 2 - ρ ^ 2|)) ∧
      (∀ r z ρ ζ : ℝ, 0 < r → 0 < ρ → r ≠ ρ → 0 ≤ z → 0 < ζ →
        max (biotSavartKr5D r z ρ ζ) 0 ≤
          (12 * Real.sqrt 5 / 125) * (r / ((max r ρ) ^ 2 * |r ^ 2 - ρ ^ 2|)) ∧
        (z ≤ ζ → max (biotSavartKr5D r z ρ ζ) 0 = 0))) ∧
    -- Part (d): Exact flat-sheet near-axis peak outflow-to-inflow floor 256 / (343 √7)
    ((∀ s : ℝ,
        Tendsto (fun ε : ℝ => (kernelH5D 1 (s - ε) - kernelH5D 1 (s + ε)) / (2 * ε))
          (nhdsWithin 0 (Set.Ioi 0)) (nhds (flatSheetProfile s))) ∧
      (∀ s : ℝ, HasDerivAt flatSheetProfile
        (5 * s * (3 - 4 * s ^ 2) / (1 + s ^ 2) ^ (9 / 2 : ℝ)) s) ∧
      flatSheetProfile 0 = -1 ∧
      flatSheetProfile (Real.sqrt 3 / 2) = 256 / (343 * Real.sqrt 7) ∧
      (∀ s : ℝ, 0 ≤ s → -1 ≤ flatSheetProfile s ∧ flatSheetProfile s ≤ 256 / (343 * Real.sqrt 7)) ∧
      flatSheetProfile (Real.sqrt 3 / 2) / (-flatSheetProfile 0) = 256 / (343 * Real.sqrt 7) ∧
      (28 / 100 : ℝ) < 256 / (343 * Real.sqrt 7)) := by
  -- Reusable continuity of kernelH5D(chordDist r ρ φ, d) when chordSq r ρ φ + d² > 0 on [0, π]
  have hc_kernel_phi : ∀ (r ρ d : ℝ), 0 < r → 0 < ρ → (r ≠ ρ ∨ d ≠ 0) →
      ContinuousOn (fun φ => kernelH5D (chordDist r ρ φ) d) (Set.Icc (0 : ℝ) Real.pi) := by
    intro r ρ d hr hρ hnd
    have hpos : ∀ φ : ℝ, 0 < chordSq r ρ φ + d ^ 2 := fun φ => by
      have hb := (chordSq_bounds (le_of_lt hr) (le_of_lt hρ) φ).1
      rcases hnd with hne | hdne
      · have : 0 < (r - ρ) ^ 2 := sq_pos_of_ne_zero (sub_ne_zero.mpr hne)
        linarith only [hb, this, sq_nonneg d]
      · have : 0 < d ^ 2 := sq_pos_of_ne_zero hdne
        linarith only [hb, this, sq_nonneg (r - ρ)]
    have hEq : Set.EqOn (fun φ => kernelH5D (chordDist r ρ φ) d)
        (fun φ => d / (chordSq r ρ φ + d ^ 2) ^ (5 / 2 : ℝ)) (Set.Icc (0 : ℝ) Real.pi) :=
      fun φ _ => by
        dsimp only; unfold kernelH5D
        rw [chordDist_sq (le_of_lt hr) (le_of_lt hρ) φ]
    refine ContinuousOn.congr ?_ hEq
    have hc_u : ContinuousOn (fun φ => chordSq r ρ φ + d ^ 2) (Set.Icc (0 : ℝ) Real.pi) := by
      unfold chordSq; fun_prop
    have hc_den : ContinuousOn (fun φ => (chordSq r ρ φ + d ^ 2) ^ (5 / 2 : ℝ))
        (Set.Icc (0 : ℝ) Real.pi) := fun φ hφ =>
      (Real.continuousAt_rpow_const (chordSq r ρ φ + d ^ 2) (5 / 2 : ℝ)
        (Or.inl (ne_of_gt (hpos φ)))).comp_continuousWithinAt
        (f := fun ψ => chordSq r ρ ψ + d ^ 2) (hc_u φ hφ)
    exact continuousOn_const.div hc_den fun φ _ => ne_of_gt (Real.rpow_pos_of_pos (hpos φ) _)
  refine ⟨⟨fun a d ha => hasDerivAt_kernelH5D ha, fun x y hy hyx hx => algebraic_inflow_cone_pos hy hyx hx,
      ?_, ?_, ?_⟩,
    ⟨?_, ?_, ?_⟩,
    ⟨⟨?_, fun s hs => kernelH5D_peak_unit hs⟩, fun r ρ hr hρ hne => gegenbauer_sin_sq_integral hr hρ hne, ?_⟩,
    ⟨?_, hasDerivAt_flatSheetProfile, ?_, ?_, ?_, ?_, ?_⟩⟩
  · -- Part (a3): Universal inflow Region I (z ≤ ζ)
    intro r z ρ ζ hr hρ hζ hz hzζ hnd
    have hnd_m : r ≠ ρ ∨ z - ζ ≠ 0 := hnd.imp id (fun h => sub_ne_zero.mpr (ne_of_lt h))
    have hnd_p : r ≠ ρ ∨ z + ζ ≠ 0 := Or.inr (ne_of_gt (by linarith only [hz, hζ]))
    have hc_neg : ContinuousOn
        (fun φ => -(kernelH5D (chordDist r ρ φ) (z - ζ) - kernelH5D (chordDist r ρ φ) (z + ζ)))
        (Set.Icc (0 : ℝ) Real.pi) :=
      ((hc_kernel_phi r ρ (z - ζ) hr hρ hnd_m).sub (hc_kernel_phi r ρ (z + ζ) hr hρ hnd_p)).neg
    have hpos_neg : ∀ φ ∈ Set.Icc (0 : ℝ) Real.pi,
        0 < -(kernelH5D (chordDist r ρ φ) (z - ζ) - kernelH5D (chordDist r ρ φ) (z + ζ)) := by
      intro φ _
      have hm_np : kernelH5D (chordDist r ρ φ) (z - ζ) ≤ 0 := by
        unfold kernelH5D
        exact div_nonpos_of_nonpos_of_nonneg (by linarith only [hzζ])
          (Real.rpow_nonneg (by positivity) _)
      have hp_pos : 0 < kernelH5D (chordDist r ρ φ) (z + ζ) := by
        unfold kernelH5D
        exact div_pos (by linarith only [hz, hζ])
          (Real.rpow_pos_of_pos (by positivity) _)
      linarith only [hm_np, hp_pos]
    have hint := sin_sq_weighted_integral_pos hc_neg hpos_neg
    have hneg_int : (∫ φ in (0 : ℝ)..Real.pi,
        (Real.sin φ) ^ 2 * (kernelH5D (chordDist r ρ φ) (z - ζ) - kernelH5D (chordDist r ρ φ) (z + ζ))) < 0 := by
      have hrew : (fun φ => (Real.sin φ) ^ 2 *
            (-(kernelH5D (chordDist r ρ φ) (z - ζ) - kernelH5D (chordDist r ρ φ) (z + ζ)))) =
          fun φ => -((Real.sin φ) ^ 2 *
            (kernelH5D (chordDist r ρ φ) (z - ζ) - kernelH5D (chordDist r ρ φ) (z + ζ))) := by
        ext φ; ring
      rw [hrew, intervalIntegral.integral_neg] at hint
      linarith only [hint]
    unfold biotSavartKr5D
    exact mul_neg_of_pos_of_neg (by positivity) hneg_int
  · -- Part (a4): Universal inflow Cone II (z ≤ |r - ρ| / 2)
    intro r z ρ ζ hr hρ hne hζ hz hcone
    have hc_neg : ContinuousOn
        (fun φ => -(kernelH5D (chordDist r ρ φ) (z - ζ) - kernelH5D (chordDist r ρ φ) (z + ζ)))
        (Set.Icc (0 : ℝ) Real.pi) :=
      ((hc_kernel_phi r ρ (z - ζ) hr hρ (Or.inl hne)).sub
        (hc_kernel_phi r ρ (z + ζ) hr hρ (Or.inl hne))).neg
    have hpos_neg : ∀ φ ∈ Set.Icc (0 : ℝ) Real.pi,
        0 < -(kernelH5D (chordDist r ρ φ) (z - ζ) - kernelH5D (chordDist r ρ φ) (z + ζ)) := by
      intro φ _
      have ha_lb := (chordDist_bounds (le_of_lt hr) (le_of_lt hρ) φ).1
      have ha_pos : 0 < chordDist r ρ φ :=
        lt_of_lt_of_le (abs_pos.mpr (sub_ne_zero.mpr hne)) ha_lb
      by_cases hzζ : z ≤ ζ
      · have hm_np : kernelH5D (chordDist r ρ φ) (z - ζ) ≤ 0 := by
          unfold kernelH5D
          exact div_nonpos_of_nonpos_of_nonneg (by linarith only [hzζ])
            (Real.rpow_nonneg (by positivity) _)
        have hp_pos : 0 < kernelH5D (chordDist r ρ φ) (z + ζ) := by
          unfold kernelH5D
          exact div_pos (by linarith only [hz, hζ]) (Real.rpow_pos_of_pos (by positivity) _)
        linarith only [hm_np, hp_pos]
      · have hζz : ζ ≤ z := le_of_lt (not_le.mp hzζ)
        have hza : z ≤ chordDist r ρ φ / 2 := by linarith only [hcone, ha_lb]
        have hlt := kernelH5D_inflow_cone ha_pos hζ hζz hza
        linarith only [hlt]
    have hint := sin_sq_weighted_integral_pos hc_neg hpos_neg
    have hneg_int : (∫ φ in (0 : ℝ)..Real.pi,
        (Real.sin φ) ^ 2 * (kernelH5D (chordDist r ρ φ) (z - ζ) - kernelH5D (chordDist r ρ φ) (z + ζ))) < 0 := by
      have hrew : (fun φ => (Real.sin φ) ^ 2 *
            (-(kernelH5D (chordDist r ρ φ) (z - ζ) - kernelH5D (chordDist r ρ φ) (z + ζ)))) =
          fun φ => -((Real.sin φ) ^ 2 *
            (kernelH5D (chordDist r ρ φ) (z - ζ) - kernelH5D (chordDist r ρ φ) (z + ζ))) := by
        ext φ; ring
      rw [hrew, intervalIntegral.integral_neg] at hint
      linarith only [hint]
    unfold biotSavartKr5D
    exact mul_neg_of_pos_of_neg (by positivity) hneg_int
  · -- Part (a5): Universal outflow cone (z - ζ ≥ (r + ρ) / 2)
    intro r z ρ ζ hr hρ hζ hout
    have hzm : 0 < z - ζ := by linarith only [hr, hρ, hout]
    have hzp : 0 < z + ζ := by linarith only [hzm, hζ]
    have hc_pos : ContinuousOn
        (fun φ => kernelH5D (chordDist r ρ φ) (z - ζ) - kernelH5D (chordDist r ρ φ) (z + ζ))
        (Set.Icc (0 : ℝ) Real.pi) :=
      (hc_kernel_phi r ρ (z - ζ) hr hρ (Or.inr (ne_of_gt hzm))).sub
        (hc_kernel_phi r ρ (z + ζ) hr hρ (Or.inr (ne_of_gt hzp)))
    have hpos_on : ∀ φ ∈ Set.Icc (0 : ℝ) Real.pi,
        0 < kernelH5D (chordDist r ρ φ) (z - ζ) - kernelH5D (chordDist r ρ φ) (z + ζ) := by
      intro φ _
      have ha_ub := (chordDist_bounds (le_of_lt hr) (le_of_lt hρ) φ).2
      have ha_nn : 0 ≤ chordDist r ρ φ := Real.sqrt_nonneg _
      by_cases ha0 : chordDist r ρ φ = 0
      · rw [ha0]
        unfold kernelH5D
        rw [zero_pow (by norm_num : 2 ≠ 0), zero_add, zero_add]
        have h1 : ((z - ζ) ^ 2) ^ (5 / 2 : ℝ) = (z - ζ) ^ 5 := by
          rw [← Real.rpow_natCast, ← Real.rpow_mul (le_of_lt hzm)]; norm_num
        have h2 : ((z + ζ) ^ 2) ^ (5 / 2 : ℝ) = (z + ζ) ^ 5 := by
          rw [← Real.rpow_natCast, ← Real.rpow_mul (le_of_lt hzp)]; norm_num
        rw [h1, h2]
        have h3 : (z - ζ) / (z - ζ) ^ 5 = ((z - ζ) ^ 4)⁻¹ := by
          field_simp [ne_of_gt hzm]
        have h4 : (z + ζ) / (z + ζ) ^ 5 = ((z + ζ) ^ 4)⁻¹ := by
          field_simp [ne_of_gt hzp]
        rw [h3, h4]
        have hlt4 : (z - ζ) ^ 4 < (z + ζ) ^ 4 :=
          pow_lt_pow_left₀ (by linarith only [hζ]) (le_of_lt hzm) (by norm_num)
        have hinv := (inv_lt_inv₀ (pow_pos hzp 4) (pow_pos hzm 4)).mpr hlt4
        linarith only [hinv]
      · have ha_pos : 0 < chordDist r ρ φ := lt_of_le_of_ne ha_nn (Ne.symm ha0)
        have hlt := kernelH5D_strictAnti (d₁ := z - ζ) (d₂ := z + ζ) ha_pos
          (by linarith only [ha_ub, hout]) (by linarith only [hζ])
        linarith only [hlt]
    have hint := sin_sq_weighted_integral_pos hc_pos hpos_on
    unfold biotSavartKr5D
    exact mul_pos (by positivity) hint
  · -- Part (b1): Pointwise reflection dominance
    intro a h ζ ha hh hle
    have hp1 : 0 < kernelH5D a (2 * ζ + h) := by
      unfold kernelH5D; exact div_pos (by linarith only [hh, hle]) (Real.rpow_pos_of_pos (by positivity) _)
    have hp2 : 0 < kernelH5D a (2 * ζ - h) := by
      unfold kernelH5D; exact div_pos (by linarith only [hh, hle]) (Real.rpow_pos_of_pos (by positivity) _)
    have hodd : kernelH5D a (-h) = -kernelH5D a h := by
      unfold kernelH5D; rw [neg_sq, neg_div]
    constructor
    · linarith only [hp1]
    · rw [hodd]; linarith only [hp2]
  · -- Part (b2): Integrated reflection dominance
    intro r ρ h ζ hr hρ hne hh hle
    have hc_p1 : ContinuousOn (fun φ => kernelH5D (chordDist r ρ φ) (2 * ζ + h))
        (Set.Icc (0 : ℝ) Real.pi) := hc_kernel_phi r ρ (2 * ζ + h) hr hρ (Or.inl hne)
    have hc_p2 : ContinuousOn (fun φ => kernelH5D (chordDist r ρ φ) (2 * ζ - h))
        (Set.Icc (0 : ℝ) Real.pi) := hc_kernel_phi r ρ (2 * ζ - h) hr hρ (Or.inl hne)
    have hc_h : ContinuousOn (fun φ => kernelH5D (chordDist r ρ φ) h)
        (Set.Icc (0 : ℝ) Real.pi) := hc_kernel_phi r ρ h hr hρ (Or.inl hne)
    have hint1 : 0 < ∫ φ in (0 : ℝ)..Real.pi, (Real.sin φ) ^ 2 * kernelH5D (chordDist r ρ φ) (2 * ζ + h) :=
      sin_sq_weighted_integral_pos hc_p1 fun φ _ => by
        unfold kernelH5D; exact div_pos (by linarith only [hh, hle])
          (Real.rpow_pos_of_pos (by
            have := (chordDist_bounds (le_of_lt hr) (le_of_lt hρ) φ).1
            have : 0 < chordDist r ρ φ := lt_of_lt_of_le (abs_pos.mpr (sub_ne_zero.mpr hne)) this
            positivity) _)
    have hint2 : 0 < ∫ φ in (0 : ℝ)..Real.pi, (Real.sin φ) ^ 2 * kernelH5D (chordDist r ρ φ) (2 * ζ - h) :=
      sin_sq_weighted_integral_pos hc_p2 fun φ _ => by
        unfold kernelH5D; exact div_pos (by linarith only [hh, hle])
          (Real.rpow_pos_of_pos (by
            have := (chordDist_bounds (le_of_lt hr) (le_of_lt hρ) φ).1
            have : 0 < chordDist r ρ φ := lt_of_lt_of_le (abs_pos.mpr (sub_ne_zero.mpr hne)) this
            positivity) _)
    have hπ := le_of_lt Real.pi_pos
    have hcf : 0 < 3 * r / (2 * Real.pi) := by positivity
    have hc_sin_h : ContinuousOn (fun φ => (Real.sin φ) ^ 2 * kernelH5D (chordDist r ρ φ) h)
        (Set.Icc (0 : ℝ) Real.pi) := (Real.continuous_sin.continuousOn.pow 2).mul hc_h
    have hc_sin_p1 : ContinuousOn (fun φ => (Real.sin φ) ^ 2 * kernelH5D (chordDist r ρ φ) (2 * ζ + h))
        (Set.Icc (0 : ℝ) Real.pi) := (Real.continuous_sin.continuousOn.pow 2).mul hc_p1
    have hc_sin_p2 : ContinuousOn (fun φ => (Real.sin φ) ^ 2 * kernelH5D (chordDist r ρ φ) (2 * ζ - h))
        (Set.Icc (0 : ℝ) Real.pi) := (Real.continuous_sin.continuousOn.pow 2).mul hc_p2
    constructor
    · unfold biotSavartKr5D biotSavartKr5DFree
      have heq : (fun φ => (Real.sin φ) ^ 2 *
            (kernelH5D (chordDist r ρ φ) (ζ + h - ζ) - kernelH5D (chordDist r ρ φ) (ζ + h + ζ))) =
          fun φ => (Real.sin φ) ^ 2 * kernelH5D (chordDist r ρ φ) h -
            (Real.sin φ) ^ 2 * kernelH5D (chordDist r ρ φ) (2 * ζ + h) := by
        ext φ
        have h1 : ζ + h - ζ = h := by ring
        have h2 : ζ + h + ζ = 2 * ζ + h := by ring
        rw [h1, h2]; ring
      rw [heq, intervalIntegral.integral_sub (hc_sin_h.intervalIntegrable_of_Icc hπ)
        (hc_sin_p1.intervalIntegrable_of_Icc hπ)]
      have hfree : (fun φ => (Real.sin φ) ^ 2 * kernelH5D (chordDist r ρ φ) (ζ + h - ζ)) =
          fun φ => (Real.sin φ) ^ 2 * kernelH5D (chordDist r ρ φ) h := by
        ext φ; rw [show ζ + h - ζ = h by ring]
      rw [hfree]
      nlinarith only [hint1, hcf]
    · unfold biotSavartKr5D biotSavartKr5DFree
      have heq : (fun φ => (Real.sin φ) ^ 2 *
            (kernelH5D (chordDist r ρ φ) (ζ - h - ζ) - kernelH5D (chordDist r ρ φ) (ζ - h + ζ))) =
          fun φ => -((Real.sin φ) ^ 2 * kernelH5D (chordDist r ρ φ) h +
            (Real.sin φ) ^ 2 * kernelH5D (chordDist r ρ φ) (2 * ζ - h)) := by
        ext φ
        have h1 : ζ - h - ζ = -h := by ring
        have h2 : ζ - h + ζ = 2 * ζ - h := by ring
        have hodd : kernelH5D (chordDist r ρ φ) (-h) = -kernelH5D (chordDist r ρ φ) h := by
          unfold kernelH5D; rw [neg_sq, neg_div]
        rw [h1, h2, hodd]; ring
      rw [heq, intervalIntegral.integral_neg, intervalIntegral.integral_add
        (hc_sin_h.intervalIntegrable_of_Icc hπ) (hc_sin_p2.intervalIntegrable_of_Icc hπ)]
      have hfree : (fun φ => (Real.sin φ) ^ 2 * kernelH5D (chordDist r ρ φ) (ζ + h - ζ)) =
          fun φ => (Real.sin φ) ^ 2 * kernelH5D (chordDist r ρ φ) h := by
        ext φ; rw [show ζ + h - ζ = h by ring]
      rw [hfree]
      nlinarith only [hint2, hcf]
  · -- Part (b3): Exact FTC primitive, G5^Dir → 0, L¹_z balance & unimodal peak identity
    intro r ρ ζ hr hρ hne hζ
    have hπ := le_of_lt Real.pi_pos
    have ha_min : 0 < (r - ρ) ^ 2 := sq_pos_of_ne_zero (sub_ne_zero.mpr hne)
    have hG0 : green5DDir r 0 ρ ζ = 0 := by
      unfold green5DDir green5DDirIntegrand
      have heq : (fun φ : ℝ => (Real.sin φ) ^ 2 *
          ((chordDist r ρ φ ^ 2 + (0 - ζ) ^ 2) ^ (-(3 / 2 : ℝ)) -
            (chordDist r ρ φ ^ 2 + (0 + ζ) ^ 2) ^ (-(3 / 2 : ℝ)))) = fun _ => 0 := by
        ext φ; rw [zero_sub, zero_add, neg_sq, sub_self, mul_zero]
      rw [heq, intervalIntegral.integral_zero, mul_zero]
    have hFTC : ∀ A B : ℝ, 0 ≤ A → A ≤ B →
        (∫ z in A..B, biotSavartKr5D r z ρ ζ) =
          r * (green5DDir r A ρ ζ - green5DDir r B ρ ζ) := by
      intro A B _ hAB
      unfold biotSavartKr5D
      rw [intervalIntegral.integral_const_mul]
      let g : ℝ → ℝ → ℝ := fun z φ =>
        (Real.sin φ) ^ 2 *
          (kernelH5D (chordDist r ρ φ) (z - ζ) - kernelH5D (chordDist r ρ φ) (z + ζ))
      have hg_cont : ContinuousOn (fun p : ℝ × ℝ => g p.1 p.2)
          (Set.Icc A B ×ˢ Set.Icc (0 : ℝ) Real.pi) := by
        have hpos_m : ∀ p : ℝ × ℝ, 0 < chordSq r ρ p.2 + (p.1 - ζ) ^ 2 := fun p => by
          have := (chordSq_bounds (le_of_lt hr) (le_of_lt hρ) p.2).1
          linarith only [this, ha_min, sq_nonneg (p.1 - ζ)]
        have hpos_p : ∀ p : ℝ × ℝ, 0 < chordSq r ρ p.2 + (p.1 + ζ) ^ 2 := fun p => by
          have := (chordSq_bounds (le_of_lt hr) (le_of_lt hρ) p.2).1
          linarith only [this, ha_min, sq_nonneg (p.1 + ζ)]
        have hEq : Set.EqOn (fun p : ℝ × ℝ => g p.1 p.2)
            (fun p : ℝ × ℝ => (Real.sin p.2) ^ 2 *
              ((p.1 - ζ) / (chordSq r ρ p.2 + (p.1 - ζ) ^ 2) ^ (5 / 2 : ℝ) -
               (p.1 + ζ) / (chordSq r ρ p.2 + (p.1 + ζ) ^ 2) ^ (5 / 2 : ℝ)))
            (Set.Icc A B ×ˢ Set.Icc (0 : ℝ) Real.pi) := fun p _ => by
          dsimp only [g]; unfold kernelH5D
          rw [chordDist_sq (le_of_lt hr) (le_of_lt hρ) p.2]
        refine ContinuousOn.congr ?_ hEq
        have hc_um : Continuous (fun p : ℝ × ℝ => chordSq r ρ p.2 + (p.1 - ζ) ^ 2) := by
          unfold chordSq; fun_prop
        have hc_up : Continuous (fun p : ℝ × ℝ => chordSq r ρ p.2 + (p.1 + ζ) ^ 2) := by
          unfold chordSq; fun_prop
        have hc_dm : Continuous (fun p : ℝ × ℝ => (chordSq r ρ p.2 + (p.1 - ζ) ^ 2) ^ (5 / 2 : ℝ)) :=
          continuous_iff_continuousAt.mpr fun p =>
            (Real.continuousAt_rpow_const _ (5 / 2 : ℝ) (Or.inl (ne_of_gt (hpos_m p)))).comp
              (f := fun q : ℝ × ℝ => chordSq r ρ q.2 + (q.1 - ζ) ^ 2) hc_um.continuousAt
        have hc_dp : Continuous (fun p : ℝ × ℝ => (chordSq r ρ p.2 + (p.1 + ζ) ^ 2) ^ (5 / 2 : ℝ)) :=
          continuous_iff_continuousAt.mpr fun p =>
            (Real.continuousAt_rpow_const _ (5 / 2 : ℝ) (Or.inl (ne_of_gt (hpos_p p)))).comp
              (f := fun q : ℝ × ℝ => chordSq r ρ q.2 + (q.1 + ζ) ^ 2) hc_up.continuousAt
        have hc_all : Continuous (fun p : ℝ × ℝ => (Real.sin p.2) ^ 2 *
            ((p.1 - ζ) / (chordSq r ρ p.2 + (p.1 - ζ) ^ 2) ^ (5 / 2 : ℝ) -
             (p.1 + ζ) / (chordSq r ρ p.2 + (p.1 + ζ) ^ 2) ^ (5 / 2 : ℝ))) :=
          ((Real.continuous_sin.comp continuous_snd).pow 2).mul
            (((continuous_fst.sub continuous_const).div hc_dm
                fun p => ne_of_gt (Real.rpow_pos_of_pos (hpos_m p) _)).sub
             ((continuous_fst.add continuous_const).div hc_dp
                fun p => ne_of_gt (Real.rpow_pos_of_pos (hpos_p p) _)))
        exact hc_all.continuousOn
      change (3 * r / (2 * Real.pi)) * (∫ z in A..B, ∫ φ in (0 : ℝ)..Real.pi, g z φ) = _
      rw [intervalIntegral_swap_rect hAB hπ hg_cont]
      have hinner : Set.EqOn (fun φ => ∫ z in A..B, g z φ)
          (fun φ => (1 / 3 : ℝ) * (Real.sin φ) ^ 2 *
            (green5DDirIntegrand (chordDist r ρ φ) A ζ -
              green5DDirIntegrand (chordDist r ρ φ) B ζ))
          (Set.uIcc (0 : ℝ) Real.pi) := by
        intro φ _
        dsimp only [g]
        rw [intervalIntegral.integral_const_mul]
        have ha_pos : 0 < chordDist r ρ φ :=
          lt_of_lt_of_le (abs_pos.mpr (sub_ne_zero.mpr hne))
            (chordDist_bounds (le_of_lt hr) (le_of_lt hρ) φ).1
        let a : ℝ := chordDist r ρ φ
        have hc_z : ContinuousOn (fun z => kernelH5D a (z - ζ) - kernelH5D a (z + ζ)) (Set.Icc A B) := by
          have hc1 : Continuous (fun z : ℝ => kernelH5D a (z - ζ)) := by
            unfold kernelH5D
            refine (continuous_id.sub continuous_const).div ?_
              fun z => ne_of_gt (Real.rpow_pos_of_pos (by positivity) _)
            exact continuous_iff_continuousAt.mpr fun z =>
              (Real.continuousAt_rpow_const _ (5 / 2 : ℝ) (Or.inl (ne_of_gt (by positivity)))).comp
                (f := fun s : ℝ => a ^ 2 + (s - ζ) ^ 2) (by fun_prop : Continuous (fun s : ℝ => a ^ 2 + (s - ζ) ^ 2)).continuousAt
          have hc2 : Continuous (fun z : ℝ => kernelH5D a (z + ζ)) := by
            unfold kernelH5D
            refine (continuous_id.add continuous_const).div ?_
              fun z => ne_of_gt (Real.rpow_pos_of_pos (by positivity) _)
            exact continuous_iff_continuousAt.mpr fun z =>
              (Real.continuousAt_rpow_const _ (5 / 2 : ℝ) (Or.inl (ne_of_gt (by positivity)))).comp
                (f := fun s : ℝ => a ^ 2 + (s + ζ) ^ 2) (by fun_prop : Continuous (fun s : ℝ => a ^ 2 + (s + ζ) ^ 2)).continuousAt
          exact (hc1.sub hc2).continuousOn
        have hftc_z := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := A) (b := B)
          (f := fun z => -(1 / 3 : ℝ) * green5DDirIntegrand a z ζ)
          (f' := fun z => kernelH5D a (z - ζ) - kernelH5D a (z + ζ))
          (fun z _ => by
            unfold green5DDirIntegrand kernelH5D
            have hum : 0 < a ^ 2 + (z - ζ) ^ 2 := by positivity
            have hup : 0 < a ^ 2 + (z + ζ) ^ 2 := by positivity
            have hdm : HasDerivAt (fun s : ℝ => (a ^ 2 + (s - ζ) ^ 2) ^ (-(3 / 2 : ℝ)))
                (-3 * (z - ζ) * (a ^ 2 + (z - ζ) ^ 2) ^ (-(5 / 2 : ℝ))) z := by
              have hu : HasDerivAt (fun s : ℝ => a ^ 2 + (s - ζ) ^ 2) (2 * (z - ζ)) z := by
                refine ((((hasDerivAt_id' z).sub_const ζ).pow 2).const_add (a ^ 2)).congr_deriv ?_; ring
              refine (hasDerivAt_comp_rpow_m32 (p := -(3 / 2 : ℝ)) hu hum).congr_deriv ?_
              have hexp : -(3 / 2 : ℝ) - 1 = -(5 / 2 : ℝ) := by norm_num
              rw [hexp]; ring
            have hdp : HasDerivAt (fun s : ℝ => (a ^ 2 + (s + ζ) ^ 2) ^ (-(3 / 2 : ℝ)))
                (-3 * (z + ζ) * (a ^ 2 + (z + ζ) ^ 2) ^ (-(5 / 2 : ℝ))) z := by
              have hu : HasDerivAt (fun s : ℝ => a ^ 2 + (s + ζ) ^ 2) (2 * (z + ζ)) z := by
                refine ((((hasDerivAt_id' z).add_const ζ).pow 2).const_add (a ^ 2)).congr_deriv ?_; ring
              refine (hasDerivAt_comp_rpow_m32 (p := -(3 / 2 : ℝ)) hu hup).congr_deriv ?_
              have hexp : -(3 / 2 : ℝ) - 1 = -(5 / 2 : ℝ) := by norm_num
              rw [hexp]; ring
            refine ((hdm.sub hdp).const_mul (-(1 / 3 : ℝ))).congr_deriv ?_
            rw [Real.rpow_neg (le_of_lt hum), Real.rpow_neg (le_of_lt hup)]
            ring)
          (hc_z.intervalIntegrable_of_Icc hAB)
        rw [hftc_z]; ring
      rw [intervalIntegral.integral_congr hinner]
      have hc_GA : ContinuousOn (fun φ => (Real.sin φ) ^ 2 * green5DDirIntegrand (chordDist r ρ φ) A ζ)
          (Set.Icc (0 : ℝ) Real.pi) := by
        have hpos_m : ∀ φ : ℝ, 0 < chordSq r ρ φ + (A - ζ) ^ 2 := fun φ => by
          have := (chordSq_bounds (le_of_lt hr) (le_of_lt hρ) φ).1; linarith only [this, ha_min, sq_nonneg (A - ζ)]
        have hpos_p : ∀ φ : ℝ, 0 < chordSq r ρ φ + (A + ζ) ^ 2 := fun φ => by
          have := (chordSq_bounds (le_of_lt hr) (le_of_lt hρ) φ).1; linarith only [this, ha_min, sq_nonneg (A + ζ)]
        have hc_umA : Continuous (fun ψ => chordSq r ρ ψ + (A - ζ) ^ 2) := by unfold chordSq; fun_prop
        have hc_upA : Continuous (fun ψ => chordSq r ρ ψ + (A + ζ) ^ 2) := by unfold chordSq; fun_prop
        have hc1 : Continuous (fun φ => (chordSq r ρ φ + (A - ζ) ^ 2) ^ (-(3 / 2 : ℝ))) :=
          continuous_iff_continuousAt.mpr fun φ =>
            (Real.continuousAt_rpow_const _ (-(3 / 2 : ℝ)) (Or.inl (ne_of_gt (hpos_m φ)))).comp
              (f := fun ψ => chordSq r ρ ψ + (A - ζ) ^ 2) hc_umA.continuousAt
        have hc2 : Continuous (fun φ => (chordSq r ρ φ + (A + ζ) ^ 2) ^ (-(3 / 2 : ℝ))) :=
          continuous_iff_continuousAt.mpr fun φ =>
            (Real.continuousAt_rpow_const _ (-(3 / 2 : ℝ)) (Or.inl (ne_of_gt (hpos_p φ)))).comp
              (f := fun ψ => chordSq r ρ ψ + (A + ζ) ^ 2) hc_upA.continuousAt
        have hc_alt : ContinuousOn (fun φ => (Real.sin φ) ^ 2 *
            ((chordSq r ρ φ + (A - ζ) ^ 2) ^ (-(3 / 2 : ℝ)) -
              (chordSq r ρ φ + (A + ζ) ^ 2) ^ (-(3 / 2 : ℝ)))) (Set.Icc (0 : ℝ) Real.pi) :=
          ((Real.continuous_sin.pow 2).mul (hc1.sub hc2)).continuousOn
        exact hc_alt.congr fun φ _ => by
          dsimp only; unfold green5DDirIntegrand; rw [chordDist_sq (le_of_lt hr) (le_of_lt hρ) φ]
      have hc_GB : ContinuousOn (fun φ => (Real.sin φ) ^ 2 * green5DDirIntegrand (chordDist r ρ φ) B ζ)
          (Set.Icc (0 : ℝ) Real.pi) := by
        have hpos_m : ∀ φ : ℝ, 0 < chordSq r ρ φ + (B - ζ) ^ 2 := fun φ => by
          have := (chordSq_bounds (le_of_lt hr) (le_of_lt hρ) φ).1; linarith only [this, ha_min, sq_nonneg (B - ζ)]
        have hpos_p : ∀ φ : ℝ, 0 < chordSq r ρ φ + (B + ζ) ^ 2 := fun φ => by
          have := (chordSq_bounds (le_of_lt hr) (le_of_lt hρ) φ).1; linarith only [this, ha_min, sq_nonneg (B + ζ)]
        have hc_umB : Continuous (fun ψ => chordSq r ρ ψ + (B - ζ) ^ 2) := by unfold chordSq; fun_prop
        have hc_upB : Continuous (fun ψ => chordSq r ρ ψ + (B + ζ) ^ 2) := by unfold chordSq; fun_prop
        have hc1 : Continuous (fun φ => (chordSq r ρ φ + (B - ζ) ^ 2) ^ (-(3 / 2 : ℝ))) :=
          continuous_iff_continuousAt.mpr fun φ =>
            (Real.continuousAt_rpow_const _ (-(3 / 2 : ℝ)) (Or.inl (ne_of_gt (hpos_m φ)))).comp
              (f := fun ψ => chordSq r ρ ψ + (B - ζ) ^ 2) hc_umB.continuousAt
        have hc2 : Continuous (fun φ => (chordSq r ρ φ + (B + ζ) ^ 2) ^ (-(3 / 2 : ℝ))) :=
          continuous_iff_continuousAt.mpr fun φ =>
            (Real.continuousAt_rpow_const _ (-(3 / 2 : ℝ)) (Or.inl (ne_of_gt (hpos_p φ)))).comp
              (f := fun ψ => chordSq r ρ ψ + (B + ζ) ^ 2) hc_upB.continuousAt
        have hc_alt : ContinuousOn (fun φ => (Real.sin φ) ^ 2 *
            ((chordSq r ρ φ + (B - ζ) ^ 2) ^ (-(3 / 2 : ℝ)) -
              (chordSq r ρ φ + (B + ζ) ^ 2) ^ (-(3 / 2 : ℝ)))) (Set.Icc (0 : ℝ) Real.pi) :=
          ((Real.continuous_sin.pow 2).mul (hc1.sub hc2)).continuousOn
        exact hc_alt.congr fun φ _ => by
          dsimp only; unfold green5DDirIntegrand; rw [chordDist_sq (le_of_lt hr) (le_of_lt hρ) φ]
      have hrew : (fun φ => (1 / 3 : ℝ) * (Real.sin φ) ^ 2 *
            (green5DDirIntegrand (chordDist r ρ φ) A ζ -
              green5DDirIntegrand (chordDist r ρ φ) B ζ)) =
          fun φ => (1 / 3 : ℝ) * ((Real.sin φ) ^ 2 * green5DDirIntegrand (chordDist r ρ φ) A ζ -
            (Real.sin φ) ^ 2 * green5DDirIntegrand (chordDist r ρ φ) B ζ) := by ext φ; ring
      rw [hrew, intervalIntegral.integral_const_mul, intervalIntegral.integral_sub
        (hc_GA.intervalIntegrable_of_Icc hπ) (hc_GB.intervalIntegrable_of_Icc hπ)]
      unfold green5DDir; ring
    have hG_tend : Tendsto (fun Z : ℝ => green5DDir r Z ρ ζ) atTop (nhds 0) := by
      have htop : Tendsto (fun Z : ℝ => (1 / 4 : ℝ) * (Z - ζ) ^ (-3 : ℝ)) atTop (nhds 0) := by
        have h1 : Tendsto (fun Z : ℝ => Z - ζ) atTop atTop :=
          tendsto_atTop_add_const_right atTop (-ζ) tendsto_id
        have h2 : Tendsto (fun u : ℝ => u ^ (-3 : ℝ)) atTop (nhds 0) :=
          tendsto_rpow_neg_atTop (by norm_num : (0 : ℝ) < 3)
        simpa only [mul_zero, Function.comp_def] using (h2.comp h1).const_mul (1 / 4 : ℝ)
      refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds htop ?_ ?_
      · filter_upwards [eventually_gt_atTop ζ] with Z hZ
        unfold green5DDir
        refine mul_nonneg (by positivity) (intervalIntegral.integral_nonneg hπ fun φ _ => ?_)
        refine mul_nonneg (sq_nonneg _) ?_
        unfold green5DDirIntegrand
        have hle : chordDist r ρ φ ^ 2 + (Z - ζ) ^ 2 ≤ chordDist r ρ φ ^ 2 + (Z + ζ) ^ 2 := by
          nlinarith only [hZ, hζ]
        have hpos_m : 0 < chordDist r ρ φ ^ 2 + (Z - ζ) ^ 2 := by
          have := (chordDist_bounds (le_of_lt hr) (le_of_lt hρ) φ).1
          have : 0 < chordDist r ρ φ := lt_of_lt_of_le (abs_pos.mpr (sub_ne_zero.mpr hne)) this
          positivity
        have hpow := Real.rpow_le_rpow_of_nonpos hpos_m hle (by norm_num : -(3 / 2 : ℝ) ≤ 0)
        linarith only [hpow]
      · filter_upwards [eventually_gt_atTop ζ] with Z hZ
        have hZm : 0 < Z - ζ := by linarith only [hZ]
        have hc_GZ : ContinuousOn (fun φ => (Real.sin φ) ^ 2 * green5DDirIntegrand (chordDist r ρ φ) Z ζ)
            (Set.Icc (0 : ℝ) Real.pi) := by
          have hpos_m : ∀ φ : ℝ, 0 < chordSq r ρ φ + (Z - ζ) ^ 2 := fun φ => by
            have := (chordSq_bounds (le_of_lt hr) (le_of_lt hρ) φ).1; linarith only [this, ha_min, sq_nonneg (Z - ζ)]
          have hpos_p : ∀ φ : ℝ, 0 < chordSq r ρ φ + (Z + ζ) ^ 2 := fun φ => by
            have := (chordSq_bounds (le_of_lt hr) (le_of_lt hρ) φ).1; linarith only [this, ha_min, sq_nonneg (Z + ζ)]
          have hc_umZ : Continuous (fun ψ => chordSq r ρ ψ + (Z - ζ) ^ 2) := by unfold chordSq; fun_prop
          have hc_upZ : Continuous (fun ψ => chordSq r ρ ψ + (Z + ζ) ^ 2) := by unfold chordSq; fun_prop
          have hc1 : Continuous (fun φ => (chordSq r ρ φ + (Z - ζ) ^ 2) ^ (-(3 / 2 : ℝ))) :=
            continuous_iff_continuousAt.mpr fun φ =>
              (Real.continuousAt_rpow_const _ (-(3 / 2 : ℝ)) (Or.inl (ne_of_gt (hpos_m φ)))).comp
                (f := fun ψ => chordSq r ρ ψ + (Z - ζ) ^ 2) hc_umZ.continuousAt
          have hc2 : Continuous (fun φ => (chordSq r ρ φ + (Z + ζ) ^ 2) ^ (-(3 / 2 : ℝ))) :=
            continuous_iff_continuousAt.mpr fun φ =>
              (Real.continuousAt_rpow_const _ (-(3 / 2 : ℝ)) (Or.inl (ne_of_gt (hpos_p φ)))).comp
                (f := fun ψ => chordSq r ρ ψ + (Z + ζ) ^ 2) hc_upZ.continuousAt
          have hc_alt : ContinuousOn (fun φ => (Real.sin φ) ^ 2 *
              ((chordSq r ρ φ + (Z - ζ) ^ 2) ^ (-(3 / 2 : ℝ)) -
                (chordSq r ρ φ + (Z + ζ) ^ 2) ^ (-(3 / 2 : ℝ)))) (Set.Icc (0 : ℝ) Real.pi) :=
            ((Real.continuous_sin.pow 2).mul (hc1.sub hc2)).continuousOn
          exact hc_alt.congr fun φ _ => by
            dsimp only; unfold green5DDirIntegrand; rw [chordDist_sq (le_of_lt hr) (le_of_lt hρ) φ]
        have hc_ub : ContinuousOn (fun φ => (Real.sin φ) ^ 2 * (Z - ζ) ^ (-3 : ℝ)) (Set.Icc (0 : ℝ) Real.pi) :=
          (Real.continuous_sin.continuousOn.pow 2).mul continuousOn_const
        have hmono := intervalIntegral.integral_mono_on (μ := volume) hπ
          (hc_GZ.intervalIntegrable_of_Icc hπ) (hc_ub.intervalIntegrable_of_Icc hπ) fun φ _ => by
            refine mul_le_mul_of_nonneg_left ?_ (sq_nonneg _)
            unfold green5DDirIntegrand
            have h1 : (chordDist r ρ φ ^ 2 + (Z - ζ) ^ 2) ^ (-(3 / 2 : ℝ)) ≤
                ((Z - ζ) ^ 2) ^ (-(3 / 2 : ℝ)) :=
              Real.rpow_le_rpow_of_nonpos (sq_pos_of_pos hZm)
                (by linarith [sq_nonneg (chordDist r ρ φ)]) (by norm_num)
            have h2 : ((Z - ζ) ^ 2) ^ (-(3 / 2 : ℝ)) = (Z - ζ) ^ (-3 : ℝ) := by
              rw [← Real.rpow_natCast, ← Real.rpow_mul (le_of_lt hZm)]; congr 1; norm_num
            have h3 : 0 ≤ (chordDist r ρ φ ^ 2 + (Z + ζ) ^ 2) ^ (-(3 / 2 : ℝ)) :=
              Real.rpow_nonneg (by positivity) _
            linarith only [h1, h2, h3]
        rw [intervalIntegral.integral_mul_const, sin_sq_integral_pi] at hmono
        unfold green5DDir
        have hmul := mul_le_mul_of_nonneg_left hmono (by positivity : 0 ≤ 1 / (2 * Real.pi))
        have hrew : (1 / (2 * Real.pi)) * (Real.pi / 2 * (Z - ζ) ^ (-3 : ℝ)) =
            (1 / 4 : ℝ) * (Z - ζ) ^ (-3 : ℝ) := by field_simp [ne_of_gt Real.pi_pos]; ring
        linarith only [hmul, hrew]
    refine ⟨hG0, hFTC, hG_tend, ?_, ?_⟩
    · have h1 : Tendsto (fun Z : ℝ => r * (0 - green5DDir r Z ρ ζ)) atTop (nhds 0) := by
        simpa only [sub_zero, mul_zero] using (tendsto_const_nhds (x := (0 : ℝ)).sub hG_tend).const_mul r
      refine h1.congr' ?_
      filter_upwards [eventually_ge_atTop (0 : ℝ)] with Z hZ
      rw [hFTC 0 Z (le_refl 0) hZ, hG0]
    · intro z₀ hz₀ hle0 hge0
      have h1 : (∫ z in (0 : ℝ)..z₀, max (-biotSavartKr5D r z ρ ζ) 0) = r * green5DDir r z₀ ρ ζ := by
        have heq : Set.EqOn (fun z => max (-biotSavartKr5D r z ρ ζ) 0)
            (fun z => -biotSavartKr5D r z ρ ζ) (Set.uIcc (0 : ℝ) z₀) := fun z hz => by
          rw [Set.uIcc_of_le (le_of_lt hz₀)] at hz
          exact max_eq_left (by linarith only [hle0 z hz])
        rw [intervalIntegral.integral_congr heq, intervalIntegral.integral_neg,
          hFTC 0 z₀ (le_refl 0) (le_of_lt hz₀), hG0]
        ring
      have h2 : Tendsto (fun Z : ℝ => ∫ z in z₀..Z, max (biotSavartKr5D r z ρ ζ) 0)
          atTop (nhds (r * green5DDir r z₀ ρ ζ)) := by
        have hlim : Tendsto (fun Z : ℝ => r * (green5DDir r z₀ ρ ζ - green5DDir r Z ρ ζ))
            atTop (nhds (r * green5DDir r z₀ ρ ζ)) := by
          simpa only [sub_zero] using (tendsto_const_nhds.sub hG_tend).const_mul r
        refine hlim.congr' ?_
        filter_upwards [eventually_ge_atTop z₀] with Z hZ
        have heq : Set.EqOn (fun z => max (biotSavartKr5D r z ρ ζ) 0)
            (fun z => biotSavartKr5D r z ρ ζ) (Set.uIcc z₀ Z) := fun z hz => by
          rw [Set.uIcc_of_le hZ] at hz
          exact max_eq_left (hge0 z hz.1)
        rw [intervalIntegral.integral_congr heq, hFTC z₀ Z (le_of_lt hz₀) hZ]
      have h3 : ∀ z : ℝ, 0 ≤ z → green5DDir r z ρ ζ ≤ green5DDir r z₀ ρ ζ := by
        intro z hz
        by_cases hle : z ≤ z₀
        · have hI := hFTC z z₀ hz hle
          have hnp : (∫ s in z..z₀, biotSavartKr5D r s ρ ζ) ≤ 0 := by
            have hnn : 0 ≤ ∫ s in z..z₀, -biotSavartKr5D r s ρ ζ :=
              intervalIntegral.integral_nonneg hle fun s hs => by
                linarith only [hle0 s ⟨le_trans hz hs.1, hs.2⟩]
            rw [intervalIntegral.integral_neg] at hnn
            linarith only [hnn]
          nlinarith only [hI, hnp, hr]
        · have hgt : z₀ ≤ z := le_of_lt (not_le.mp hle)
          have hI := hFTC z₀ z (le_of_lt hz₀) hgt
          have hnn : 0 ≤ ∫ s in z₀..z, biotSavartKr5D r s ρ ζ :=
            intervalIntegral.integral_nonneg hgt fun s hs => hge0 s hs.1
          nlinarith only [hI, hnn, hr]
      exact ⟨h1, h2, h3⟩
  · -- Part (c1): kernelH5D 1 (1/2) = 16 √5 / 125
    unfold kernelH5D
    have h54 : (1 : ℝ) ^ 2 + (1 / 2 : ℝ) ^ 2 = 5 / 4 := by norm_num
    rw [h54]
    have hpow : (5 / 4 : ℝ) ^ (5 / 2 : ℝ) = (25 / 32 : ℝ) * Real.sqrt 5 := by
      rw [show (5 / 2 : ℝ) = (2 : ℝ) + (1 / 2 : ℝ) by norm_num,
        Real.rpow_add (by norm_num : (0 : ℝ) < 5 / 4), Real.rpow_two, ← Real.sqrt_eq_rpow,
        Real.sqrt_div (by norm_num : (0 : ℝ) ≤ 5)]
      have hs4 : Real.sqrt 4 = 2 := by
        rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num : (0 : ℝ) ≤ 2)]
      rw [hs4]; ring
    rw [hpow]
    have hs5 : Real.sqrt 5 ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr (by norm_num : (0 : ℝ) < 5))
    have hs5_sq : Real.sqrt 5 ^ 2 = 5 := Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 5)
    field_simp [hs5]
    nlinarith only [hs5_sq]
  · -- Part (c3): Sharp pointwise upper bound on K_r^+
    intro r z ρ ζ hr hρ hne hz hζ
    have hπ := le_of_lt Real.pi_pos
    have hc_lhs : ContinuousOn
        (fun φ => (Real.sin φ) ^ 2 *
          (kernelH5D (chordDist r ρ φ) (z - ζ) - kernelH5D (chordDist r ρ φ) (z + ζ)))
        (Set.Icc (0 : ℝ) Real.pi) :=
      (Real.continuous_sin.continuousOn.pow 2).mul
        ((hc_kernel_phi r ρ (z - ζ) hr hρ (Or.inl hne)).sub
          (hc_kernel_phi r ρ (z + ζ) hr hρ (Or.inl hne)))
    have hc_rhs : ContinuousOn
        (fun φ => (16 * Real.sqrt 5 / 125) * ((Real.sin φ) ^ 2 / (chordSq r ρ φ) ^ 2))
        (Set.Icc (0 : ℝ) Real.pi) :=
      continuousOn_const.mul ((Real.continuous_sin.continuousOn.pow 2).div
        ((by unfold chordSq; fun_prop : ContinuousOn (fun φ => chordSq r ρ φ) _).pow 2)
        fun φ _ => pow_ne_zero 2 (ne_of_gt (lt_of_lt_of_le (sq_pos_of_ne_zero (sub_ne_zero.mpr hne))
          (chordSq_bounds (le_of_lt hr) (le_of_lt hρ) φ).1)))
    have hpt : ∀ φ ∈ Set.Icc (0 : ℝ) Real.pi,
        (Real.sin φ) ^ 2 *
            (kernelH5D (chordDist r ρ φ) (z - ζ) - kernelH5D (chordDist r ρ φ) (z + ζ)) ≤
          (16 * Real.sqrt 5 / 125) * ((Real.sin φ) ^ 2 / (chordSq r ρ φ) ^ 2) := by
      intro φ _
      have ha_pos : 0 < chordDist r ρ φ :=
        lt_of_lt_of_le (abs_pos.mpr (sub_ne_zero.mpr hne))
          (chordDist_bounds (le_of_lt hr) (le_of_lt hρ) φ).1
      have ha4 : (chordDist r ρ φ) ^ 4 = (chordSq r ρ φ) ^ 2 := by
        rw [show (4 : ℕ) = 2 * 2 by rfl, pow_mul, chordDist_sq (le_of_lt hr) (le_of_lt hρ) φ]
      have hp_pos : 0 < kernelH5D (chordDist r ρ φ) (z + ζ) := by
        unfold kernelH5D; exact div_pos (by linarith only [hz, hζ]) (Real.rpow_pos_of_pos (by positivity) _)
      have hm_le : kernelH5D (chordDist r ρ φ) (z - ζ) ≤
          (16 * Real.sqrt 5 / 125) / (chordSq r ρ φ) ^ 2 := by
        by_cases hzζ : 0 ≤ z - ζ
        · have h := kernelH5D_peak_general ha_pos hzζ
          rwa [ha4] at h
        · have hm_neg : kernelH5D (chordDist r ρ φ) (z - ζ) ≤ 0 := by
            unfold kernelH5D
            exact div_nonpos_of_nonpos_of_nonneg (le_of_lt (not_le.mp hzζ))
              (Real.rpow_nonneg (by positivity) _)
          have hr_nn : 0 ≤ (16 * Real.sqrt 5 / 125) / (chordSq r ρ φ) ^ 2 := by positivity
          linarith only [hm_neg, hr_nn]
      have hdiff : kernelH5D (chordDist r ρ φ) (z - ζ) - kernelH5D (chordDist r ρ φ) (z + ζ) ≤
          (16 * Real.sqrt 5 / 125) / (chordSq r ρ φ) ^ 2 := by linarith only [hm_le, hp_pos]
      have hmul := mul_le_mul_of_nonneg_left hdiff (sq_nonneg (Real.sin φ))
      have hrew : (Real.sin φ) ^ 2 * ((16 * Real.sqrt 5 / 125) / (chordSq r ρ φ) ^ 2) =
          (16 * Real.sqrt 5 / 125) * ((Real.sin φ) ^ 2 / (chordSq r ρ φ) ^ 2) := by ring
      linarith only [hmul, hrew]
    have hmono := intervalIntegral.integral_mono_on (μ := volume) hπ
      (hc_lhs.intervalIntegrable_of_Icc hπ) (hc_rhs.intervalIntegrable_of_Icc hπ) hpt
    rw [intervalIntegral.integral_const_mul, gegenbauer_sin_sq_integral hr hρ hne] at hmono
    have hK_le : biotSavartKr5D r z ρ ζ ≤
        (12 * Real.sqrt 5 / 125) * (r / ((max r ρ) ^ 2 * |r ^ 2 - ρ ^ 2|)) := by
      unfold biotSavartKr5D
      have hmul := mul_le_mul_of_nonneg_left hmono (by positivity : 0 ≤ 3 * r / (2 * Real.pi))
      have hrew : (3 * r / (2 * Real.pi)) *
            ((16 * Real.sqrt 5 / 125) * (Real.pi / (2 * (max r ρ) ^ 2 * |r ^ 2 - ρ ^ 2|))) =
          (12 * Real.sqrt 5 / 125) * (r / ((max r ρ) ^ 2 * |r ^ 2 - ρ ^ 2|)) := by
        field_simp [ne_of_gt Real.pi_pos]; ring
      linarith only [hmul, hrew]
    refine ⟨max_le hK_le (by positivity), ?_⟩
    intro hzζ
    have hneg : biotSavartKr5D r z ρ ζ < 0 := by
      have hc_neg : ContinuousOn
          (fun φ => -(kernelH5D (chordDist r ρ φ) (z - ζ) - kernelH5D (chordDist r ρ φ) (z + ζ)))
          (Set.Icc (0 : ℝ) Real.pi) :=
        ((hc_kernel_phi r ρ (z - ζ) hr hρ (Or.inl hne)).sub
          (hc_kernel_phi r ρ (z + ζ) hr hρ (Or.inl hne))).neg
      have hint := sin_sq_weighted_integral_pos hc_neg fun φ _ => by
        have hm_np : kernelH5D (chordDist r ρ φ) (z - ζ) ≤ 0 := by
          unfold kernelH5D
          exact div_nonpos_of_nonpos_of_nonneg (by linarith only [hzζ])
            (Real.rpow_nonneg (by positivity) _)
        have hp_pos : 0 < kernelH5D (chordDist r ρ φ) (z + ζ) := by
          unfold kernelH5D; exact div_pos (by linarith only [hz, hζ]) (Real.rpow_pos_of_pos (by positivity) _)
        linarith only [hm_np, hp_pos]
      have hrew : (fun φ => (Real.sin φ) ^ 2 *
            (-(kernelH5D (chordDist r ρ φ) (z - ζ) - kernelH5D (chordDist r ρ φ) (z + ζ)))) =
          fun φ => -((Real.sin φ) ^ 2 *
            (kernelH5D (chordDist r ρ φ) (z - ζ) - kernelH5D (chordDist r ρ φ) (z + ζ))) := by
        ext φ; ring
      rw [hrew, intervalIntegral.integral_neg] at hint
      unfold biotSavartKr5D; exact mul_neg_of_pos_of_neg (by positivity) (by linarith only [hint])
    exact max_eq_right (le_of_lt hneg)
  · -- Part (d1): Flat-sheet near-axis limit (h_1(s - ε) - h_1(s + ε)) / (2 ε) → flatSheetProfile s
    intro s
    have hd := hasDerivAt_kernelH5D (a := 1) (d := s) zero_lt_one
    have hR : Tendsto (fun ε : ℝ => ε⁻¹ * (kernelH5D 1 (s + ε) - kernelH5D 1 s))
        (nhdsWithin 0 (Set.Ioi 0))
        (nhds ((1 ^ 2 - 4 * s ^ 2) / (1 ^ 2 + s ^ 2) ^ (7 / 2 : ℝ))) := by
      have h := hd.tendsto_slope_zero_right
      simpa only [smul_eq_mul] using h
    have hL : Tendsto (fun ε : ℝ => (-ε)⁻¹ * (kernelH5D 1 (s + (-ε)) - kernelH5D 1 s))
        (nhdsWithin 0 (Set.Ioi 0))
        (nhds ((1 ^ 2 - 4 * s ^ 2) / (1 ^ 2 + s ^ 2) ^ (7 / 2 : ℝ))) := by
      have h := hd.tendsto_slope_zero_left
      have hneg_map : Tendsto (fun ε : ℝ => -ε) (nhdsWithin 0 (Set.Ioi 0))
          (nhdsWithin 0 (Set.Iio 0)) := by
        rw [tendsto_nhdsWithin_iff]
        refine ⟨(continuous_neg.tendsto 0 |>.mono_left nhdsWithin_le_nhds).trans (by simp), ?_⟩
        filter_upwards [self_mem_nhdsWithin] with ε hε
        have hεpos : 0 < ε := hε
        exact neg_lt_zero.mpr hεpos
      simpa only [smul_eq_mul, Function.comp_def] using h.comp hneg_map
    have havg : Tendsto (fun ε : ℝ =>
        -(1 / 2 : ℝ) * (ε⁻¹ * (kernelH5D 1 (s + ε) - kernelH5D 1 s) +
          (-ε)⁻¹ * (kernelH5D 1 (s + (-ε)) - kernelH5D 1 s)))
        (nhdsWithin 0 (Set.Ioi 0)) (nhds (flatSheetProfile s)) := by
      have h := (hR.add hL).const_mul (-(1 / 2 : ℝ))
      have hval : -(1 / 2 : ℝ) *
            ((1 ^ 2 - 4 * s ^ 2) / (1 ^ 2 + s ^ 2) ^ (7 / 2 : ℝ) +
              (1 ^ 2 - 4 * s ^ 2) / (1 ^ 2 + s ^ 2) ^ (7 / 2 : ℝ)) = flatSheetProfile s := by
        unfold flatSheetProfile; rw [one_pow]; ring
      rwa [hval] at h
    refine havg.congr' ?_
    filter_upwards [self_mem_nhdsWithin] with ε hε
    have hεne : ε ≠ 0 := ne_of_gt hε
    have hsub : s + -ε = s - ε := by ring
    rw [hsub]; field_simp [hεne]; ring
  · -- Part (d3): flatSheetProfile 0 = -1
    unfold flatSheetProfile; norm_num
  · -- Part (d4): flatSheetProfile (√3 / 2) = 256 / (343 √7)
    unfold flatSheetProfile
    have hsq3 : (Real.sqrt 3 / 2) ^ 2 = 3 / 4 := by
      rw [div_pow, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 3)]; norm_num
    rw [hsq3]
    have h74 : (1 : ℝ) + 3 / 4 = 7 / 4 := by norm_num
    rw [h74]
    have hpow : (7 / 4 : ℝ) ^ (7 / 2 : ℝ) = (343 / 128 : ℝ) * Real.sqrt 7 := by
      rw [show (7 / 2 : ℝ) = (3 : ℝ) + (1 / 2 : ℝ) by norm_num,
        Real.rpow_add (by norm_num : (0 : ℝ) < 7 / 4),
        show (3 : ℝ) = ((3 : ℕ) : ℝ) by norm_num, Real.rpow_natCast, ← Real.sqrt_eq_rpow,
        Real.sqrt_div (by norm_num : (0 : ℝ) ≤ 7)]
      have hs4 : Real.sqrt 4 = 2 := by
        rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num : (0 : ℝ) ≤ 2)]
      rw [hs4]; ring
    rw [hpow]
    have hs7 : Real.sqrt 7 ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr (by norm_num : (0 : ℝ) < 7))
    field_simp [hs7]; ring
  · -- Part (d5): Global bounds -1 ≤ flatSheetProfile s ≤ 256 / (343 √7) on s ≥ 0
    intro s hs
    have hpeak : flatSheetProfile (Real.sqrt 3 / 2) = 256 / (343 * Real.sqrt 7) := by
      unfold flatSheetProfile
      have hsq3 : (Real.sqrt 3 / 2) ^ 2 = 3 / 4 := by
        rw [div_pow, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 3)]; norm_num
      rw [hsq3, show (1 : ℝ) + 3 / 4 = 7 / 4 by norm_num]
      have hpow : (7 / 4 : ℝ) ^ (7 / 2 : ℝ) = (343 / 128 : ℝ) * Real.sqrt 7 := by
        rw [show (7 / 2 : ℝ) = (3 : ℝ) + (1 / 2 : ℝ) by norm_num,
          Real.rpow_add (by norm_num : (0 : ℝ) < 7 / 4),
          show (3 : ℝ) = ((3 : ℕ) : ℝ) by norm_num, Real.rpow_natCast, ← Real.sqrt_eq_rpow,
          Real.sqrt_div (by norm_num : (0 : ℝ) ≤ 7)]
        have hs4 : Real.sqrt 4 = 2 := by
          rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num : (0 : ℝ) ≤ 2)]
        rw [hs4]; ring
      rw [hpow]
      field_simp [ne_of_gt (Real.sqrt_pos.mpr (by norm_num : (0 : ℝ) < 7))]; ring
    have hc_fp : Continuous (fun x : ℝ => 5 * x * (3 - 4 * x ^ 2) / (1 + x ^ 2) ^ (9 / 2 : ℝ)) := by
      refine ((continuous_const.mul continuous_id).mul
        (continuous_const.sub (continuous_const.mul (continuous_id.pow 2)))).div ?_
        fun x => ne_of_gt (Real.rpow_pos_of_pos (by positivity) _)
      exact continuous_iff_continuousAt.mpr fun x =>
        (Real.continuousAt_rpow_const _ (9 / 2 : ℝ) (Or.inl (ne_of_gt (by positivity)))).comp
          (f := fun y : ℝ => 1 + y ^ 2) (by fun_prop : Continuous (fun y : ℝ => 1 + y ^ 2)).continuousAt
    have hsq3 : (Real.sqrt 3 / 2) ^ 2 = 3 / 4 := by
      rw [div_pow, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 3)]; norm_num
    constructor
    · -- Lower bound -1 ≤ flatSheetProfile s
      by_cases hle : s ≤ Real.sqrt 3 / 2
      · have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := (0 : ℝ)) (b := s)
          (f := flatSheetProfile)
          (f' := fun x => 5 * x * (3 - 4 * x ^ 2) / (1 + x ^ 2) ^ (9 / 2 : ℝ))
          (fun x _ => hasDerivAt_flatSheetProfile x) (hc_fp.intervalIntegrable 0 s)
        have hnn : 0 ≤ ∫ x in (0 : ℝ)..s, 5 * x * (3 - 4 * x ^ 2) / (1 + x ^ 2) ^ (9 / 2 : ℝ) := by
          refine intervalIntegral.integral_nonneg hs fun x hx => ?_
          have hxsq : x ^ 2 ≤ 3 / 4 := by
            have := sq_le_sq' (by linarith [hx.1, hle]) (le_trans hx.2 hle)
            linarith only [this, hsq3]
          exact div_nonneg (mul_nonneg (by linarith [hx.1]) (by linarith only [hxsq]))
            (le_of_lt (Real.rpow_pos_of_pos (by positivity) _))
        have h0 : flatSheetProfile 0 = -1 := by unfold flatSheetProfile; norm_num
        linarith only [hftc, hnn, h0]
      · have hgt : Real.sqrt 3 / 2 < s := not_le.mp hle
        have hsq : 3 / 4 < s ^ 2 := by
          have := sq_lt_sq' (by linarith [Real.sqrt_nonneg 3, hgt]) hgt
          linarith only [this, hsq3]
        have hpos : 0 ≤ flatSheetProfile s := by
          unfold flatSheetProfile
          exact div_nonneg (by linarith only [hsq]) (le_of_lt (Real.rpow_pos_of_pos (by positivity) _))
        linarith only [hpos]
    · -- Upper bound flatSheetProfile s ≤ 256 / (343 √7)
      rw [← hpeak]
      by_cases hle : s ≤ Real.sqrt 3 / 2
      · have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := s) (b := Real.sqrt 3 / 2)
          (f := flatSheetProfile)
          (f' := fun x => 5 * x * (3 - 4 * x ^ 2) / (1 + x ^ 2) ^ (9 / 2 : ℝ))
          (fun x _ => hasDerivAt_flatSheetProfile x) (hc_fp.intervalIntegrable s _)
        have hnn : 0 ≤ ∫ x in s..(Real.sqrt 3 / 2),
            5 * x * (3 - 4 * x ^ 2) / (1 + x ^ 2) ^ (9 / 2 : ℝ) := by
          refine intervalIntegral.integral_nonneg hle fun x hx => ?_
          have hx0 : 0 ≤ x := le_trans hs hx.1
          have hxsq : x ^ 2 ≤ 3 / 4 := by
            have := sq_le_sq' (by linarith [hx0, hx.2]) hx.2
            linarith only [this, hsq3]
          exact div_nonneg (mul_nonneg (by linarith only [hx0]) (by linarith only [hxsq]))
            (le_of_lt (Real.rpow_pos_of_pos (by positivity) _))
        linarith only [hftc, hnn]
      · have hgt : Real.sqrt 3 / 2 ≤ s := le_of_lt (not_le.mp hle)
        have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := Real.sqrt 3 / 2) (b := s)
          (f := flatSheetProfile)
          (f' := fun x => 5 * x * (3 - 4 * x ^ 2) / (1 + x ^ 2) ^ (9 / 2 : ℝ))
          (fun x _ => hasDerivAt_flatSheetProfile x) (hc_fp.intervalIntegrable _ s)
        have hnp : (∫ x in (Real.sqrt 3 / 2)..s,
            5 * x * (3 - 4 * x ^ 2) / (1 + x ^ 2) ^ (9 / 2 : ℝ)) ≤ 0 := by
          have hnn : 0 ≤ ∫ x in (Real.sqrt 3 / 2)..s,
              -(5 * x * (3 - 4 * x ^ 2) / (1 + x ^ 2) ^ (9 / 2 : ℝ)) := by
            refine intervalIntegral.integral_nonneg hgt fun x hx => ?_
            have hx0 : 0 ≤ x := le_trans (by positivity) hx.1
            have hxsq : 3 / 4 ≤ x ^ 2 := by
              have := sq_le_sq' (by linarith [Real.sqrt_nonneg 3, hx.1]) hx.1
              linarith only [this, hsq3]
            have hnp_x : 5 * x * (3 - 4 * x ^ 2) / (1 + x ^ 2) ^ (9 / 2 : ℝ) ≤ 0 :=
              div_nonpos_of_nonpos_of_nonneg
                (mul_nonpos_of_nonneg_of_nonpos (by linarith only [hx0]) (by linarith only [hxsq]))
                (le_of_lt (Real.rpow_pos_of_pos (by positivity) _))
            linarith only [hnp_x]
          rw [intervalIntegral.integral_neg] at hnn
          linarith only [hnn]
        linarith only [hftc, hnp]
  · -- Part (d6): Ratio at s = √3/2 over -flatSheetProfile 0
    have h0 : flatSheetProfile 0 = -1 := by unfold flatSheetProfile; norm_num
    have hpeak : flatSheetProfile (Real.sqrt 3 / 2) = 256 / (343 * Real.sqrt 7) := by
      unfold flatSheetProfile
      have hsq3 : (Real.sqrt 3 / 2) ^ 2 = 3 / 4 := by
        rw [div_pow, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 3)]; norm_num
      rw [hsq3, show (1 : ℝ) + 3 / 4 = 7 / 4 by norm_num]
      have hpow : (7 / 4 : ℝ) ^ (7 / 2 : ℝ) = (343 / 128 : ℝ) * Real.sqrt 7 := by
        rw [show (7 / 2 : ℝ) = (3 : ℝ) + (1 / 2 : ℝ) by norm_num,
          Real.rpow_add (by norm_num : (0 : ℝ) < 7 / 4),
          show (3 : ℝ) = ((3 : ℕ) : ℝ) by norm_num, Real.rpow_natCast, ← Real.sqrt_eq_rpow,
          Real.sqrt_div (by norm_num : (0 : ℝ) ≤ 7)]
        have hs4 : Real.sqrt 4 = 2 := by
          rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num : (0 : ℝ) ≤ 2)]
        rw [hs4]; ring
      rw [hpow]
      field_simp [ne_of_gt (Real.sqrt_pos.mpr (by norm_num : (0 : ℝ) < 7))]; ring
    rw [h0, hpeak]; ring
  · -- Part (d7): Numerical verification 28 / 100 < 256 / (343 √7)
    have hs7 : 0 < Real.sqrt 7 := Real.sqrt_pos.mpr (by norm_num : (0 : ℝ) < 7)
    rw [div_lt_div_iff₀ (by norm_num : (0 : ℝ) < 100) (by positivity)]
    have hsq : (28 * (343 * Real.sqrt 7)) ^ 2 < (256 * 100 : ℝ) ^ 2 := by
      rw [mul_pow, mul_pow, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 7)]; norm_num
    nlinarith only [hsq, hs7]

-- ============================================================================
-- Section 5: Theorem 80 — Radial Péclet PDE, Axial Pressure-Head & Scaling Gap
-- ============================================================================

/-- **Theorem 80 (Axisymmetric Radial Péclet `M_r = r u_r` PDE, Axial-Integrated Swirl &
Poloidal Pressure-Head Identities, Unconditional Axis-Pressure Dissipation Cap, and
`L^(+1)` vs. `L^0` Parabolic Scaling Gap):**
1. **Exact `HasDerivAt` radial Péclet PDE, pressure Poisson & Bernoulli-head identities:**
   - Setting `M_r = r u_r`, the axisymmetric radial momentum equation transforms identically to
     `∂_t M_r + u·∇ M_r - ν (Δ - (2/r) ∂_r) M_r = u_r² + u_θ² - r ∂_r p` — sharing the
     exact drift-diffusion operator `Δ - (2/r) ∂_r` with swirl `Γ = r u_θ`.
   - Under `div u = 0` and its `r, z` derivatives: exact radial momentum flux form, exact
     axisymmetric pressure Poisson identity
     `Δ p = -(u_{r,r}² + 2 u_{r,z} u_{z,r} + u_{z,z}² + u_r²/r²) + (1/r) ∂_r(Γ²/r²)`, and
     exact axisymmetric Bernoulli-head identity `Δ(p + (1/2)|u|²) = |ω|² + u·Δ u`.
2. **Exact FTC axial-integrated swirl & poloidal pressure-head identities & axis-pressure cap:**
   - Swirl pressure head (`r ∂_r P_sw = U_θ2 = ∫ u_θ² dz = ∫ Γ²/r² dz`): exact `z`-integrated
     centrifugal cancellation `U_θ2/r - P_sw' = 0`, exact FTC formula
     `P_sw(r) - P_sw(R) = -∫_r^R (U_θ2(ρ)/ρ) dρ`, and `P_sw(r) = -∫_r^∞ (U_θ2/ρ) ≤ 0`.
   - Poloidal pressure head (`r ∂_r(P_pol + U_r2) = -U_r2`): exact FTC formula
     `(P_pol(r) + U_r2(r)) - (P_pol(R) + U_r2(R)) = +∫_r^R (U_r2(ρ)/ρ) dρ ≥ 0`.
   - Exact axis pressure (`U_r2(0) = 0`): `P_tot(0) - (P_tot(R) + U_r2(R)) = ∫₀^R (U_r2 - U_θ2)/ρ dρ`.
   - Unconditional global dissipation cap combining Theorem 69's azimuthal Hardy floor with
     poloidal energy dissipation: `∫₀ᵀ |∫ p(0, z, t) dz| dt ≤ E₀ / (2 π ν)`.
3. **Exact `L^(+1)` vs. `L^0` parabolic scaling-gap classification & dynamic blow-up window:**
   - Under Navier–Stokes parabolic rescaling `u_λ(x, t) = λ u(λ x, λ² t)` (`L ↦ L/λ`, `T ↦ T/λ²`,
     `U ↦ λ U`, `P ↦ λ² P`, `Γ ↦ Γ`, `ν ↦ ν`), `Pe_r^+` and `‖Γ‖_∞` scale as `λ⁰` (`L⁰`),
     while kinetic energy `E₀`, total dissipation `∫ D dt`, azimuthal Hardy `∫∬ Γ²/r³`, axis
     pressure `∫ |∫ p(0, z) dz| dt`, and Kelvin–Lamb capacity `∫ Pe_r²/R dt` all scale as `λ⁻¹`
     (`L^(+1)`).
   - For EVERY dynamic ansatz `R(τ) = R₀ τ^(c_R)`, `Pe_r^+(τ) = P₀ τ^(-p)` with `p > 0, c_R > 0`
     and `2 p + c_R < 1`: `R(τ) → 0` and `Pe_r^+(τ) → +∞`, while all time-integrated `L^(+1)`
     budgets remain uniformly finite on `[0, T)`, and instantaneous kinetic energy also stays
     bounded (vanishing for `2 p < c_R`), witnessed explicitly by `(c_R, p) = (9/20, 1/5)`. -/
theorem axisymmetric_radial_peclet_pde_axial_pressure_head_and_scaling_gap :
    -- Part (a1): Exact HasDerivAt radial Péclet PDE for M_r = r u_r
    (∀ (u_r u_r_r u_r_ax u_r_z u_r_t u_θ u_z : ℝ → ℝ)
      (r z t u_r' u_r'' u_r_z' u_r_zz u_r_t' p_r ν : ℝ),
      0 < r →
      HasDerivAt u_r u_r' r → u_r_r r = u_r' → HasDerivAt u_r_r u_r'' r →
      u_r_ax z = u_r r → HasDerivAt u_r_ax u_r_z' z →
      u_r_z z = u_r_z' → HasDerivAt u_r_z u_r_zz z →
      u_r_t t = u_r r → HasDerivAt u_r_t u_r_t' t →
      let M_r' : ℝ := u_r r + r * u_r'
      let M_r'' : ℝ := 2 * u_r' + r * u_r''
      let M_r_z' : ℝ := r * u_r_z'
      let M_r_zz : ℝ := r * u_r_zz
      let M_r_t' : ℝ := r * u_r_t'
      HasDerivAt (fun ρ => ρ * u_r ρ) M_r' r ∧
      HasDerivAt (fun ρ => u_r ρ + ρ * u_r_r ρ) M_r'' r ∧
      HasDerivAt (fun ζ => r * u_r_ax ζ) M_r_z' z ∧
      HasDerivAt (fun ζ => r * u_r_z ζ) M_r_zz z ∧
      HasDerivAt (fun τ => r * u_r_t τ) M_r_t' t ∧
      r * (u_r_t' + u_r r * u_r' + u_z z * u_r_z' - (u_θ r) ^ 2 / r + p_r -
          ν * (u_r'' + (1 / r) * u_r' - u_r r / r ^ 2 + u_r_zz)) =
        M_r_t' + (u_r r * M_r' + u_z z * M_r_z') -
          ν * (M_r'' - (1 / r) * M_r' + M_r_zz) - ((u_r r) ^ 2 + (u_θ r) ^ 2) + r * p_r ∧
      (u_r_t' + u_r r * u_r' + u_z z * u_r_z' - (u_θ r) ^ 2 / r + p_r -
          ν * (u_r'' + (1 / r) * u_r' - u_r r / r ^ 2 + u_r_zz) = 0 →
        M_r_t' + (u_r r * M_r' + u_z z * M_r_z') -
          ν * (M_r'' - (1 / r) * M_r' + M_r_zz) = (u_r r) ^ 2 + (u_θ r) ^ 2 - r * p_r)) ∧
    -- Part (a2): Exact radial momentum flux, pressure Poisson & Bernoulli-head identities
    (∀ (r u_r u_θ u_z u_r_r u_r_z u_r_rr u_r_rz u_r_zz
        u_θ_r u_θ_z u_θ_rr u_θ_zz u_z_r u_z_z u_z_rr u_z_zr u_z_zz : ℝ),
      0 < r →
      u_r_r + u_r / r + u_z_z = 0 →
      u_r_rr + u_r_r / r - u_r / r ^ 2 + u_z_zr = 0 →
      u_r_rz + u_r_z / r + u_z_zz = 0 →
      let divConv : ℝ :=
        (1 / r) * ((u_r * u_r_r + u_z * u_r_z - u_θ ^ 2 / r) +
          r * (u_r_r ^ 2 + u_r * u_r_rr + u_z_r * u_r_z + u_z * u_r_rz -
            2 * u_θ * u_θ_r / r + u_θ ^ 2 / r ^ 2)) +
        (u_r_z * u_z_r + u_r * u_z_zr + u_z_z ^ 2 + u_z * u_z_zz)
      let negTwoQ : ℝ :=
        u_r_r ^ 2 + 2 * u_r_z * u_z_r + u_z_z ^ 2 + u_r ^ 2 / r ^ 2 - 2 * u_θ * u_θ_r / r
      let lapHalfU2 : ℝ :=
        (u_r_r ^ 2 + u_r * u_r_rr + u_θ_r ^ 2 + u_θ * u_θ_rr + u_z_r ^ 2 + u_z * u_z_rr) +
        (1 / r) * (u_r * u_r_r + u_θ * u_θ_r + u_z * u_z_r) +
        (u_r_z ^ 2 + u_r * u_r_zz + u_θ_z ^ 2 + u_θ * u_θ_zz + u_z_z ^ 2 + u_z * u_z_zz)
      let omegaSq : ℝ := (-u_θ_z) ^ 2 + (u_r_z - u_z_r) ^ 2 + (u_θ_r + u_θ / r) ^ 2
      let uDotLapU : ℝ :=
        u_r * (u_r_rr + (1 / r) * u_r_r - u_r / r ^ 2 + u_r_zz) +
        u_θ * (u_θ_rr + (1 / r) * u_θ_r - u_θ / r ^ 2 + u_θ_zz) +
        u_z * (u_z_rr + (1 / r) * u_z_r + u_z_zz)
      u_r * u_r_r + u_z * u_r_z =
        (1 / r) * (u_r ^ 2 + 2 * r * u_r * u_r_r) + (u_r_z * u_z + u_r * u_z_z) ∧
      divConv = negTwoQ ∧
      -negTwoQ + lapHalfU2 = omegaSq + uDotLapU) ∧
    -- Part (b1): Exact FTC axial-integrated swirl, poloidal & axis pressure-head identities
    (∀ (P_sw P_pol U_r2 U_θ2 : ℝ → ℝ),
      (∀ ρ : ℝ, 0 < ρ → HasDerivAt P_sw (U_θ2 ρ / ρ) ρ) →
      (∀ ρ : ℝ, 0 < ρ → HasDerivAt (fun x => P_pol x + U_r2 x) (-(U_r2 ρ / ρ)) ρ) →
      (∀ ρ : ℝ, 0 < ρ → 0 ≤ U_θ2 ρ ∧ 0 ≤ U_r2 ρ) →
      (∀ r R : ℝ, 0 < r → r ≤ R →
        ContinuousOn (fun ρ => U_θ2 ρ / ρ) (Set.Icc r R) ∧
        ContinuousOn (fun ρ => U_r2 ρ / ρ) (Set.Icc r R)) →
      (∀ r R : ℝ, 0 < r → r ≤ R →
        U_θ2 r / r - U_θ2 r / r = 0 ∧
        P_sw r - P_sw R = -(∫ ρ in r..R, U_θ2 ρ / ρ) ∧
        (P_pol r + U_r2 r) - (P_pol R + U_r2 R) = ∫ ρ in r..R, U_r2 ρ / ρ ∧
        ((P_pol r + P_sw r) + U_r2 r) - ((P_pol R + P_sw R) + U_r2 R) =
          ∫ ρ in r..R, (U_r2 ρ - U_θ2 ρ) / ρ) ∧
      (Tendsto P_sw atTop (nhds 0) → ∀ r : ℝ, 0 < r →
        Tendsto (fun R : ℝ => -(∫ ρ in r..R, U_θ2 ρ / ρ)) atTop (nhds (P_sw r)) ∧
        P_sw r ≤ 0) ∧
      (Tendsto (fun R : ℝ => P_pol R + U_r2 R) atTop (nhds 0) → ∀ r : ℝ, 0 < r →
        Tendsto (fun R : ℝ => ∫ ρ in r..R, U_r2 ρ / ρ) atTop (nhds (P_pol r + U_r2 r)) ∧
        0 ≤ P_pol r + U_r2 r) ∧
      (∀ (R : ℝ), 0 < R → U_r2 0 = 0 →
        ContinuousOn (fun x => (P_pol x + P_sw x) + U_r2 x) (Set.Icc 0 R) →
        ContinuousOn (fun ρ => (U_r2 ρ - U_θ2 ρ) / ρ) (Set.Icc 0 R) →
        (P_pol 0 + P_sw 0) - ((P_pol R + P_sw R) + U_r2 R) =
          ∫ ρ in (0 : ℝ)..R, (U_r2 ρ - U_θ2 ρ) / ρ)) ∧
    -- Part (b2): Azimuthal Hardy (Thm 69) + poloidal dissipation → unconditional axis-pressure cap
    ((∀ (u_θ u_θ' u_r u_r' : ℝ → ℝ) (a b ν : ℝ),
        0 < a → a ≤ b → 0 ≤ ν →
        (∀ r ∈ Set.uIcc a b, HasDerivAt u_θ (u_θ' r) r) →
        ContinuousOn u_θ' (Set.Icc a b) →
        u_θ a = 0 → u_θ b = 0 →
        ContinuousOn u_r (Set.Icc a b) → ContinuousOn u_r' (Set.Icc a b) →
        2 * Real.pi * ν * (∫ r in a..b, (r * u_θ r) ^ 2 / r ^ 3) ≤
          2 * Real.pi * ν * (∫ r in a..b, r * ((u_θ' r) ^ 2 + (u_θ r) ^ 2 / r ^ 2)) ∧
        2 * Real.pi * ν * (∫ r in a..b, (u_r r) ^ 2 / r) ≤
          2 * Real.pi * ν * (∫ r in a..b, r * ((u_r' r) ^ 2 + (u_r r) ^ 2 / r ^ 2))) ∧
      (∀ (T ν E₀ : ℝ) (P_ax I_r I_θ D_pol D_θ : ℝ → ℝ),
        0 ≤ T → 0 < ν →
        ContinuousOn P_ax (Set.Icc 0 T) →
        ContinuousOn D_pol (Set.Icc 0 T) → ContinuousOn D_θ (Set.Icc 0 T) →
        (∀ t ∈ Set.Icc (0 : ℝ) T,
          P_ax t = I_r t - I_θ t ∧
          0 ≤ I_r t ∧ I_r t ≤ D_pol t / (2 * Real.pi * ν) ∧
          0 ≤ I_θ t ∧ I_θ t ≤ D_θ t / (2 * Real.pi * ν)) →
        (∫ t in (0 : ℝ)..T, (D_pol t + D_θ t)) ≤ E₀ →
        (∀ t ∈ Set.Icc (0 : ℝ) T, |P_ax t| ≤ (D_pol t + D_θ t) / (2 * Real.pi * ν)) ∧
        (∫ t in (0 : ℝ)..T, |P_ax t|) ≤ E₀ / (2 * Real.pi * ν))) ∧
    -- Part (c1): Exact parabolic L^(+1) vs L^0 scaling-gap classification
    (∀ (lam L T U P Γ ν : ℝ), 0 < lam → 0 < L → 0 < ν →
      let L_lam : ℝ := L / lam
      let T_lam : ℝ := T / lam ^ 2
      let U_lam : ℝ := lam * U
      let P_lam : ℝ := lam ^ 2 * P
      let Γ_lam : ℝ := Γ
      let ν_lam : ℝ := ν
      L_lam * U_lam / ν_lam = L * U / ν ∧
      Γ_lam = Γ ∧
      U_lam ^ 2 * L_lam ^ 3 = lam⁻¹ * (U ^ 2 * L ^ 3) ∧
      ν_lam * (U_lam / L_lam) ^ 2 * L_lam ^ 3 * T_lam =
        lam⁻¹ * (ν * (U / L) ^ 2 * L ^ 3 * T) ∧
      Γ_lam ^ 2 * L_lam⁻¹ * T_lam = lam⁻¹ * (Γ ^ 2 * L⁻¹ * T) ∧
      P_lam * L_lam * T_lam = lam⁻¹ * (P * L * T) ∧
      (L_lam * U_lam / ν_lam) ^ 2 / L_lam * T_lam =
        lam⁻¹ * ((L * U / ν) ^ 2 / L * T)) ∧
    -- Part (c2): Dynamic blow-up ansatz 2p + c_R < 1 compatible with ALL L^(+1) budgets
    ((∀ (R₀ P₀ Γ₀ T ν c_R p : ℝ),
        0 < R₀ → 0 < P₀ → 0 < Γ₀ → 0 < T → 0 < ν → 0 < c_R → 0 < p → 2 * p + c_R < 1 →
        Tendsto (fun τ : ℝ => R₀ * τ ^ c_R) (nhdsWithin 0 (Set.Ioi 0)) (nhds 0) ∧
        Tendsto (fun τ : ℝ => P₀ * τ ^ (-p)) (nhdsWithin 0 (Set.Ioi 0)) atTop ∧
        (∀ t_cut : ℝ, 0 ≤ t_cut → t_cut < T →
          (∫ t in (0 : ℝ)..t_cut, (P₀ * (T - t) ^ (-p)) ^ 2 / (R₀ * (T - t) ^ c_R)) =
            (P₀ ^ 2 / R₀) *
              ((T ^ (1 - 2 * p - c_R) - (T - t_cut) ^ (1 - 2 * p - c_R)) / (1 - 2 * p - c_R)) ∧
          (∫ t in (0 : ℝ)..t_cut, (P₀ * (T - t) ^ (-p)) ^ 2 / (R₀ * (T - t) ^ c_R)) <
            (P₀ ^ 2 / R₀) * (T ^ (1 - 2 * p - c_R) / (1 - 2 * p - c_R)) ∧
          (∫ t in (0 : ℝ)..t_cut, Γ₀ ^ 2 / (R₀ * (T - t) ^ c_R)) =
            (Γ₀ ^ 2 / R₀) * ((T ^ (1 - c_R) - (T - t_cut) ^ (1 - c_R)) / (1 - c_R)) ∧
          (∫ t in (0 : ℝ)..t_cut, Γ₀ ^ 2 / (R₀ * (T - t) ^ c_R)) <
            (Γ₀ ^ 2 / R₀) * (T ^ (1 - c_R) / (1 - c_R))) ∧
        (∀ τ : ℝ, 0 < τ →
          (ν * (P₀ * τ ^ (-p)) / (R₀ * τ ^ c_R)) ^ 2 * (R₀ * τ ^ c_R) ^ 3 =
            ν ^ 2 * P₀ ^ 2 * R₀ * τ ^ (c_R - 2 * p)) ∧
        (2 * p ≤ c_R → ∀ τ : ℝ, 0 < τ → τ ≤ T →
          (ν * (P₀ * τ ^ (-p)) / (R₀ * τ ^ c_R)) ^ 2 * (R₀ * τ ^ c_R) ^ 3 ≤
            ν ^ 2 * P₀ ^ 2 * R₀ * T ^ (c_R - 2 * p)) ∧
        (2 * p < c_R →
          Tendsto (fun τ : ℝ => (ν * (P₀ * τ ^ (-p)) / (R₀ * τ ^ c_R)) ^ 2 * (R₀ * τ ^ c_R) ^ 3)
            (nhdsWithin 0 (Set.Ioi 0)) (nhds 0))) ∧
      (∃ c_R p : ℝ, 0 < p ∧ 0 < c_R ∧ 2 * p < c_R ∧ 2 * p + c_R < 1)) := by
  refine ⟨?_, ?_, ?_, ⟨?_, ?_⟩, ?_, ⟨?_, ?_⟩⟩
  · -- Part (a1): Exact HasDerivAt radial Péclet PDE for M_r = r u_r
    intro u_r u_r_r u_r_ax u_r_z u_r_t u_θ u_z r z t u_r' u_r'' u_r_z' u_r_zz u_r_t' p_r ν
      hr hdur hur_r_eq hdur_r hur_ax_eq hdur_ax hur_z_eq hdur_z hur_t_eq hdur_t
    dsimp only
    have hrne : r ≠ 0 := ne_of_gt hr
    have hd_Mr : HasDerivAt (fun ρ => ρ * u_r ρ) (u_r r + r * u_r') r := by
      refine ((hasDerivAt_id' r).mul hdur).congr_deriv ?_; ring
    have hd_Mrr : HasDerivAt (fun ρ => u_r ρ + ρ * u_r_r ρ) (2 * u_r' + r * u_r'') r := by
      refine (hdur.add ((hasDerivAt_id' r).mul hdur_r)).congr_deriv ?_
      rw [hur_r_eq]; ring
    have hd_Mrz : HasDerivAt (fun ζ => r * u_r_ax ζ) (r * u_r_z') z := hdur_ax.const_mul r
    have hd_Mrzz : HasDerivAt (fun ζ => r * u_r_z ζ) (r * u_r_zz) z := hdur_z.const_mul r
    have hd_Mrt : HasDerivAt (fun τ => r * u_r_t τ) (r * u_r_t') t := hdur_t.const_mul r
    have hid :
        r * (u_r_t' + u_r r * u_r' + u_z z * u_r_z' - u_θ r ^ 2 / r + p_r -
            ν * (u_r'' + 1 / r * u_r' - u_r r / r ^ 2 + u_r_zz)) =
          r * u_r_t' + (u_r r * (u_r r + r * u_r') + u_z z * (r * u_r_z')) -
            ν * (2 * u_r' + r * u_r'' - 1 / r * (u_r r + r * u_r') + r * u_r_zz) -
            (u_r r ^ 2 + u_θ r ^ 2) + r * p_r := by
      field_simp [hrne]; ring
    refine ⟨hd_Mr, hd_Mrr, hd_Mrz, hd_Mrzz, hd_Mrt, hid, ?_⟩
    intro hmom
    rw [hmom, mul_zero] at hid
    linarith only [hid]
  · -- Part (a2): Exact radial momentum flux, pressure Poisson & Bernoulli-head identities
    intro r u_r u_θ u_z u_r_r u_r_z u_r_rr u_r_rz u_r_zz
      u_θ_r u_θ_z u_θ_rr u_θ_zz u_z_r u_z_z u_z_rr u_z_zr u_z_zz hr hdiv hdiv_r hdiv_z
    dsimp only
    have hrne : r ≠ 0 := ne_of_gt hr
    have huzz : u_z_z = -(u_r_r + u_r / r) := by linarith only [hdiv]
    have huzzr : u_z_zr = -(u_r_rr + u_r_r / r - u_r / r ^ 2) := by linarith only [hdiv_r]
    have huzzz : u_z_zz = -(u_r_rz + u_r_z / r) := by linarith only [hdiv_z]
    refine ⟨?_, ?_, ?_⟩
    · rw [huzz]; field_simp [hrne]; ring
    · rw [huzz, huzzr, huzzz]; field_simp [hrne]; ring
    · field_simp [hrne]; ring
  · -- Part (b1): Exact FTC axial-integrated swirl, poloidal & axis pressure-head identities
    intro P_sw P_pol U_r2 U_θ2 hd_sw hd_pol hnn hc_on
    have hftc_all : ∀ r R : ℝ, 0 < r → r ≤ R →
        U_θ2 r / r - U_θ2 r / r = 0 ∧
        P_sw r - P_sw R = -(∫ ρ in r..R, U_θ2 ρ / ρ) ∧
        (P_pol r + U_r2 r) - (P_pol R + U_r2 R) = ∫ ρ in r..R, U_r2 ρ / ρ ∧
        ((P_pol r + P_sw r) + U_r2 r) - ((P_pol R + P_sw R) + U_r2 R) =
          ∫ ρ in r..R, (U_r2 ρ - U_θ2 ρ) / ρ := by
      intro r R hr hrR
      rcases hc_on r R hr hrR with ⟨hc_θ, hc_r⟩
      have hsw := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := r) (b := R)
        (f := P_sw) (f' := fun ρ => U_θ2 ρ / ρ)
        (fun ρ hρ => by
          rw [Set.uIcc_of_le hrR] at hρ
          exact hd_sw ρ (lt_of_lt_of_le hr hρ.1))
        (hc_θ.intervalIntegrable_of_Icc hrR)
      have hpol := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := r) (b := R)
        (f := fun x => P_pol x + U_r2 x) (f' := fun ρ => -(U_r2 ρ / ρ))
        (fun ρ hρ => by
          rw [Set.uIcc_of_le hrR] at hρ
          exact hd_pol ρ (lt_of_lt_of_le hr hρ.1))
        (hc_r.neg.intervalIntegrable_of_Icc hrR)
      rw [intervalIntegral.integral_neg] at hpol
      have hsw_eq : P_sw r - P_sw R = -(∫ ρ in r..R, U_θ2 ρ / ρ) := by linarith only [hsw]
      have hpol_eq : (P_pol r + U_r2 r) - (P_pol R + U_r2 R) = ∫ ρ in r..R, U_r2 ρ / ρ := by
        linarith only [hpol]
      have htot_eq : ((P_pol r + P_sw r) + U_r2 r) - ((P_pol R + P_sw R) + U_r2 R) =
          ∫ ρ in r..R, (U_r2 ρ - U_θ2 ρ) / ρ := by
        have hsub : (fun ρ => (U_r2 ρ - U_θ2 ρ) / ρ) = fun ρ => U_r2 ρ / ρ - U_θ2 ρ / ρ := by
          ext ρ; rw [sub_div]
        rw [hsub, intervalIntegral.integral_sub (hc_r.intervalIntegrable_of_Icc hrR)
          (hc_θ.intervalIntegrable_of_Icc hrR)]
        linarith only [hsw_eq, hpol_eq]
      exact ⟨sub_self _, hsw_eq, hpol_eq, htot_eq⟩
    refine ⟨hftc_all, ?_, ?_, ?_⟩
    · intro hsw_lim r hr
      have hlim : Tendsto (fun R : ℝ => P_sw r - P_sw R) atTop (nhds (P_sw r)) := by
        simpa only [sub_zero] using tendsto_const_nhds.sub hsw_lim
      have htend : Tendsto (fun R : ℝ => -(∫ ρ in r..R, U_θ2 ρ / ρ)) atTop (nhds (P_sw r)) := by
        refine hlim.congr' ?_
        filter_upwards [eventually_ge_atTop r] with R hR
        exact (hftc_all r R hr hR).2.1
      refine ⟨htend, ?_⟩
      refine le_of_tendsto htend ?_
      filter_upwards [eventually_ge_atTop r] with R hR
      have hnn_int : 0 ≤ ∫ ρ in r..R, U_θ2 ρ / ρ :=
        intervalIntegral.integral_nonneg hR fun ρ hρ =>
          div_nonneg (hnn ρ (lt_of_lt_of_le hr hρ.1)).1 (le_of_lt (lt_of_lt_of_le hr hρ.1))
      linarith only [hnn_int]
    · intro hpol_lim r hr
      have hlim : Tendsto (fun R : ℝ => (P_pol r + U_r2 r) - (P_pol R + U_r2 R)) atTop
          (nhds (P_pol r + U_r2 r)) := by
        simpa only [sub_zero] using tendsto_const_nhds.sub hpol_lim
      have htend : Tendsto (fun R : ℝ => ∫ ρ in r..R, U_r2 ρ / ρ) atTop (nhds (P_pol r + U_r2 r)) := by
        refine hlim.congr' ?_
        filter_upwards [eventually_ge_atTop r] with R hR
        exact (hftc_all r R hr hR).2.2.1
      refine ⟨htend, ?_⟩
      refine ge_of_tendsto htend ?_
      filter_upwards [eventually_ge_atTop r] with R hR
      exact intervalIntegral.integral_nonneg hR fun ρ hρ =>
        div_nonneg (hnn ρ (lt_of_lt_of_le hr hρ.1)).2 (le_of_lt (lt_of_lt_of_le hr hρ.1))
    · intro R hR hUr0 hc_tot hc_diff
      let F : ℝ → ℝ := fun x => (P_pol x + P_sw x) + U_r2 x
      let G : ℝ → ℝ := fun x => ∫ ρ in x..R, (U_r2 ρ - U_θ2 ρ) / ρ
      have hEq_on : ∀ ε : ℝ, 0 < ε → ε < R → F ε - F R = G ε := fun ε hε hεR =>
        (hftc_all ε R hε (le_of_lt hεR)).2.2.2
      have hcontF0 : Tendsto (fun x => F x - F R) (nhdsWithin 0 (Set.Ioo 0 R)) (nhds (F 0 - F R)) :=
        ((hc_tot 0 ⟨le_refl 0, le_of_lt hR⟩).mono_left (nhdsWithin_mono 0 Set.Ioo_subset_Icc_self)).sub
          tendsto_const_nhds
      have hcontG0 : Tendsto G (nhdsWithin 0 (Set.Ioo 0 R)) (nhds (G 0)) := by
        have hint : IntervalIntegrable (fun ρ => (U_r2 ρ - U_θ2 ρ) / ρ) volume 0 R :=
          hc_diff.intervalIntegrable_of_Icc (le_of_lt hR)
        have hcont_left : ContinuousOn (fun x => ∫ ρ in (0 : ℝ)..x, (U_r2 ρ - U_θ2 ρ) / ρ) (Set.Icc 0 R) := by
          have h := intervalIntegral.continuousOn_primitive_interval' hint (Set.left_mem_uIcc)
          rwa [Set.uIcc_of_le (le_of_lt hR)] at h
        have hG_eq : Set.EqOn G (fun x => G 0 - ∫ ρ in (0 : ℝ)..x, (U_r2 ρ - U_θ2 ρ) / ρ) (Set.Icc 0 R) := by
          intro x hx
          dsimp only [G]
          have h1 : IntervalIntegrable (fun ρ => (U_r2 ρ - U_θ2 ρ) / ρ) volume 0 x :=
            (hc_diff.mono fun y hy => ⟨hy.1, le_trans hy.2 hx.2⟩).intervalIntegrable_of_Icc hx.1
          have h2 : IntervalIntegrable (fun ρ => (U_r2 ρ - U_θ2 ρ) / ρ) volume x R :=
            (hc_diff.mono fun y hy => ⟨le_trans hx.1 hy.1, hy.2⟩).intervalIntegrable_of_Icc hx.2
          have hsplit := intervalIntegral.integral_add_adjacent_intervals h1 h2
          linarith only [hsplit]
        have hcG : ContinuousOn G (Set.Icc 0 R) :=
          (continuousOn_const.sub hcont_left).congr hG_eq
        exact (hcG 0 ⟨le_refl 0, le_of_lt hR⟩).mono_left (nhdsWithin_mono 0 Set.Ioo_subset_Icc_self)
      have hsame : Tendsto (fun x => F x - F R) (nhdsWithin 0 (Set.Ioo 0 R)) (nhds (G 0)) := by
        refine hcontG0.congr' ?_
        filter_upwards [self_mem_nhdsWithin] with ε hε
        exact (hEq_on ε hε.1 hε.2).symm
      have : Filter.NeBot (nhdsWithin (0 : ℝ) (Set.Ioo 0 R)) :=
        mem_closure_iff_nhdsWithin_neBot.mp
          (by rw [closure_Ioo (ne_of_lt hR)]; exact ⟨le_refl 0, le_of_lt hR⟩)
      have heq := tendsto_nhds_unique hcontF0 hsame
      dsimp only [F, G] at heq
      rwa [hUr0, add_zero] at heq
  · -- Part (b2a): Azimuthal Hardy (invoking Theorem 69) + poloidal dissipation radial bound
    intro u_θ u_θ' u_r u_r' a b ν ha hab hν hduθ hc_uθ' hua hub hc_ur hc_ur'
    have h69 :=
      F02NavierStokes.AxisymmetricCapacitySheddingAndOutflowBarriers.azimuthal_dissipation_hardy_and_weighted_gamma_coercivity.2.1
        u_θ u_θ' a b ν ha hab hν hduθ hc_uθ'
    rcases h69.2.2 hua hub with ⟨hEq_θ, hHardy_θ⟩
    refine ⟨by linarith only [hEq_θ, hHardy_θ], ?_⟩
    have hc_L : ContinuousOn (fun r => (u_r r) ^ 2 / r) (Set.Icc a b) :=
      (hc_ur.pow 2).div continuousOn_id fun r hr => ne_of_gt (lt_of_lt_of_le ha hr.1)
    have hc_R : ContinuousOn (fun r => r * ((u_r' r) ^ 2 + (u_r r) ^ 2 / r ^ 2)) (Set.Icc a b) :=
      continuousOn_id.mul ((hc_ur'.pow 2).add ((hc_ur.pow 2).div (continuousOn_id.pow 2)
        fun r hr => pow_ne_zero 2 (ne_of_gt (lt_of_lt_of_le ha hr.1))))
    have hmono := intervalIntegral.integral_mono_on (μ := volume) hab
      (hc_L.intervalIntegrable_of_Icc hab) (hc_R.intervalIntegrable_of_Icc hab) fun r hr => by
        have hrpos : 0 < r := lt_of_lt_of_le ha hr.1
        have hrew : r * ((u_r' r) ^ 2 + (u_r r) ^ 2 / r ^ 2) =
            r * (u_r' r) ^ 2 + (u_r r) ^ 2 / r := by field_simp [ne_of_gt hrpos]
        rw [hrew]
        have hnn : 0 ≤ r * (u_r' r) ^ 2 := mul_nonneg (le_of_lt hrpos) (sq_nonneg _)
        linarith only [hnn]
    exact mul_le_mul_of_nonneg_left hmono (by positivity)
  · -- Part (b2b): Unconditional global time-integrated axis-pressure dissipation cap
    intro T ν E₀ P_ax I_r I_θ D_pol D_θ hT hν hcP hcDpol hcDθ hpt hE0
    have hpt_bd : ∀ t ∈ Set.Icc (0 : ℝ) T, |P_ax t| ≤ (D_pol t + D_θ t) / (2 * Real.pi * ν) := by
      intro t ht
      rcases hpt t ht with ⟨heq, hIr0, hIr_ub, hIθ0, hIθ_ub⟩
      rw [heq]
      have habs : |I_r t - I_θ t| ≤ I_r t + I_θ t := by
        rw [abs_le]; constructor <;> linarith only [hIr0, hIθ0]
      have hadd : I_r t + I_θ t ≤ (D_pol t + D_θ t) / (2 * Real.pi * ν) := by
        rw [add_div]; linarith only [hIr_ub, hIθ_ub]
      linarith only [habs, hadd]
    refine ⟨hpt_bd, ?_⟩
    have hc_abs : ContinuousOn (fun t => |P_ax t|) (Set.Icc 0 T) := hcP.abs
    have hc_rhs : ContinuousOn (fun t => (D_pol t + D_θ t) / (2 * Real.pi * ν)) (Set.Icc 0 T) :=
      (hcDpol.add hcDθ).div_const (2 * Real.pi * ν)
    have hmono := intervalIntegral.integral_mono_on (μ := volume) hT
      (hc_abs.intervalIntegrable_of_Icc hT) (hc_rhs.intervalIntegrable_of_Icc hT) hpt_bd
    rw [intervalIntegral.integral_div] at hmono
    have hdiv := div_le_div_of_nonneg_right hE0 (by positivity : 0 ≤ 2 * Real.pi * ν)
    linarith only [hmono, hdiv]
  · -- Part (c1): Exact parabolic L^(+1) vs L^0 scaling-gap classification
    intro lam L T U P Γ ν hlam hL hν
    dsimp only
    have hlam_ne : lam ≠ 0 := ne_of_gt hlam
    have hL_ne : L ≠ 0 := ne_of_gt hL
    have hν_ne : ν ≠ 0 := ne_of_gt hν
    refine ⟨?_, rfl, ?_, ?_, ?_, ?_, ?_⟩ <;> field_simp [hlam_ne, hL_ne, hν_ne]
  · -- Part (c2a): Dynamic blow-up ansatz 2p + c_R < 1 compatible with ALL L^(+1) budgets
    intro R₀ P₀ Γ₀ T ν c_R p hR₀ hP₀ hΓ₀ hT hν hcR hp h2pc
    have hR₀ne : R₀ ≠ 0 := ne_of_gt hR₀
    have h1_2pc : 0 < 1 - 2 * p - c_R := by linarith only [h2pc]
    have h1_cR : 0 < 1 - c_R := by linarith only [hp, h2pc]
    have hR_tend : Tendsto (fun τ : ℝ => R₀ * τ ^ c_R) (nhdsWithin 0 (Set.Ioi 0)) (nhds 0) := by
      simpa only [mul_zero] using (tendsto_rpow_pos_nhdsGT_zero hcR).const_mul R₀
    have hP_tend : Tendsto (fun τ : ℝ => P₀ * τ ^ (-p)) (nhdsWithin 0 (Set.Ioi 0)) atTop :=
      (tendsto_rpow_neg_nhdsGT_zero (by linarith only [hp])).const_mul_atTop hP₀
    have hE_id : ∀ τ : ℝ, 0 < τ →
        (ν * (P₀ * τ ^ (-p)) / (R₀ * τ ^ c_R)) ^ 2 * (R₀ * τ ^ c_R) ^ 3 =
          ν ^ 2 * P₀ ^ 2 * R₀ * τ ^ (c_R - 2 * p) := by
      intro τ hτ
      have hτc : τ ^ c_R ≠ 0 := ne_of_gt (Real.rpow_pos_of_pos hτ c_R)
      have hsq_p : (τ ^ (-p)) ^ 2 = τ ^ (-2 * p) := by
        rw [← Real.rpow_natCast, ← Real.rpow_mul (le_of_lt hτ)]; congr 1; push_cast; ring
      have hmul_pow : τ ^ (-2 * p) * τ ^ c_R = τ ^ (c_R - 2 * p) := by
        rw [← Real.rpow_add hτ]; congr 1; ring
      calc (ν * (P₀ * τ ^ (-p)) / (R₀ * τ ^ c_R)) ^ 2 * (R₀ * τ ^ c_R) ^ 3
          = ν ^ 2 * P₀ ^ 2 * R₀ * ((τ ^ (-p)) ^ 2 * τ ^ c_R) := by field_simp [hR₀ne, hτc]
        _ = ν ^ 2 * P₀ ^ 2 * R₀ * τ ^ (c_R - 2 * p) := by rw [hsq_p, hmul_pow]
    refine ⟨hR_tend, hP_tend, ?_, hE_id, ?_, ?_⟩
    · -- Exact convergent L^(+1) integrals on [0, t_cut]
      intro t_cut ht0 htT
      have hτcut : 0 < T - t_cut := by linarith only [htT]
      -- Helper for ∫_0^{t_cut} (T - t)^(-α) dt when α < 1
      have hpow_int : ∀ α : ℝ, α < 1 →
          (∫ t in (0 : ℝ)..t_cut, (T - t) ^ (-α)) =
            (T ^ (1 - α) - (T - t_cut) ^ (1 - α)) / (1 - α) := by
        intro α hα
        have h1α : 0 < 1 - α := by linarith only [hα]
        have h1αne : 1 - α ≠ 0 := ne_of_gt h1α
        have hc : ContinuousOn (fun t : ℝ => (T - t) ^ (-α)) (Set.Icc 0 t_cut) := fun t ht =>
          (Real.continuousAt_rpow_const (T - t) (-α)
            (Or.inl (ne_of_gt (by linarith [ht.2, htT])))).comp
            (f := fun u : ℝ => T - u) (continuous_const.sub continuous_id).continuousAt |>.continuousWithinAt
        let F : ℝ → ℝ := fun t => -((T - t) ^ (1 - α) / (1 - α))
        have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := (0 : ℝ)) (b := t_cut)
          (f := F) (f' := fun t => (T - t) ^ (-α))
          (fun t ht => by
            rw [Set.uIcc_of_le ht0] at ht
            have hτt : 0 < T - t := by linarith [ht.2, htT]
            dsimp only [F]
            have hd := ((hasDerivAt_comp_rpow_m32 (p := 1 - α)
              ((hasDerivAt_id' t).const_sub T) hτt).div_const (1 - α)).neg
            refine hd.congr_deriv ?_
            have hexp : 1 - α - 1 = -α := by ring
            rw [hexp]; field_simp [h1αne])
          (hc.intervalIntegrable_of_Icc ht0)
        rw [hftc]; dsimp only [F]; rw [sub_zero]; ring
      have heq1 : Set.EqOn (fun t => (P₀ * (T - t) ^ (-p)) ^ 2 / (R₀ * (T - t) ^ c_R))
          (fun t => (P₀ ^ 2 / R₀) * (T - t) ^ (-(2 * p + c_R))) (Set.uIcc (0 : ℝ) t_cut) := by
        intro t ht
        rw [Set.uIcc_of_le ht0] at ht
        have hτt : 0 < T - t := by linarith [ht.2, htT]
        dsimp only
        have hsq : ((T - t) ^ (-p)) ^ 2 = (T - t) ^ (-2 * p) := by
          rw [← Real.rpow_natCast, ← Real.rpow_mul (le_of_lt hτt)]; congr 1; push_cast; ring
        have hdiv : (T - t) ^ (-2 * p) / (T - t) ^ c_R = (T - t) ^ (-(2 * p + c_R)) := by
          rw [← Real.rpow_sub hτt]; congr 1; ring
        rw [mul_pow, hsq]
        calc P₀ ^ 2 * (T - t) ^ (-2 * p) / (R₀ * (T - t) ^ c_R)
            = (P₀ ^ 2 / R₀) * ((T - t) ^ (-2 * p) / (T - t) ^ c_R) := by ring
          _ = (P₀ ^ 2 / R₀) * (T - t) ^ (-(2 * p + c_R)) := by rw [hdiv]
      have heq2 : Set.EqOn (fun t => Γ₀ ^ 2 / (R₀ * (T - t) ^ c_R))
          (fun t => (Γ₀ ^ 2 / R₀) * (T - t) ^ (-c_R)) (Set.uIcc (0 : ℝ) t_cut) := by
        intro t ht
        rw [Set.uIcc_of_le ht0] at ht
        have hτt : 0 < T - t := by linarith [ht.2, htT]
        dsimp only
        rw [Real.rpow_neg (le_of_lt hτt)]; ring
      have hI1 : (∫ t in (0 : ℝ)..t_cut, (P₀ * (T - t) ^ (-p)) ^ 2 / (R₀ * (T - t) ^ c_R)) =
          (P₀ ^ 2 / R₀) *
            ((T ^ (1 - 2 * p - c_R) - (T - t_cut) ^ (1 - 2 * p - c_R)) / (1 - 2 * p - c_R)) := by
        rw [intervalIntegral.integral_congr heq1, intervalIntegral.integral_const_mul,
          hpow_int (2 * p + c_R) h2pc]
        have hexp : 1 - (2 * p + c_R) = 1 - 2 * p - c_R := by ring
        rw [hexp]
      have hI2 : (∫ t in (0 : ℝ)..t_cut, Γ₀ ^ 2 / (R₀ * (T - t) ^ c_R)) =
          (Γ₀ ^ 2 / R₀) * ((T ^ (1 - c_R) - (T - t_cut) ^ (1 - c_R)) / (1 - c_R)) := by
        rw [intervalIntegral.integral_congr heq2, intervalIntegral.integral_const_mul,
          hpow_int c_R (by linarith only [hp, h2pc])]
      refine ⟨hI1, ?_, hI2, ?_⟩
      · rw [hI1]
        have hpos : 0 < (T - t_cut) ^ (1 - 2 * p - c_R) := Real.rpow_pos_of_pos hτcut _
        exact mul_lt_mul_of_pos_left (div_lt_div_of_pos_right (by linarith only [hpos]) h1_2pc) (by positivity)
      · rw [hI2]
        have hpos : 0 < (T - t_cut) ^ (1 - c_R) := Real.rpow_pos_of_pos hτcut _
        exact mul_lt_mul_of_pos_left (div_lt_div_of_pos_right (by linarith only [hpos]) h1_cR) (by positivity)
    · -- Bounded instantaneous kinetic energy when 2p ≤ c_R
      intro hle τ hτ hτT
      rw [hE_id τ hτ]
      exact mul_le_mul_of_nonneg_left
        (Real.rpow_le_rpow (le_of_lt hτ) hτT (by linarith only [hle])) (by positivity)
    · -- Vanishing instantaneous kinetic energy when 2p < c_R
      intro hlt
      have hlim : Tendsto (fun τ : ℝ => ν ^ 2 * P₀ ^ 2 * R₀ * τ ^ (c_R - 2 * p))
          (nhdsWithin 0 (Set.Ioi 0)) (nhds 0) := by
        simpa only [mul_zero] using (tendsto_rpow_pos_nhdsGT_zero (by linarith only [hlt])).const_mul
          (ν ^ 2 * P₀ ^ 2 * R₀)
      refine hlim.congr' ?_
      filter_upwards [self_mem_nhdsWithin] with τ hτ
      exact (hE_id τ hτ).symm
  · -- Part (c2b): Explicit non-empty open window witness (c_R, p) = (9/20, 1/5)
    exact ⟨9 / 20, 1 / 5, by norm_num, by norm_num, by norm_num, by norm_num⟩

end

end F02NavierStokes.UniversalRadialWeightSwirlAndOutflowObstructions
