/-
  SingleSphereObservability.lean
  Interfractal · Formalization of the Single-Sphere Hollow Center Universe Proposition
  Target: Lean 4.35.0 + Mathlib (0 sorry, 0 custom axioms).

  PROPOSITION:
  Our experienced physical universe is modeled as a single causal sphere U₀
  inside a minimal 4-sphere Hollow Center Leray atlas {U₀, U₁, U₂, U₃} whose
  quadruple intersection is empty (⋂_{i : Fin 4} Uᵢ = ∅).

  ZERO-GLOBAL-SECTION INVARIANT:
  No global scalar Λ, no global vacuum density ρ_vac, and no global spacetime
  4-volume integral appear anywhere in this file. All observable quantities
  inside U₀ are strictly chart-local (on U₀) or seam-local (on U₀ ∩ Uⱼ and
  U₀ ∩ Uⱼ ∩ Uₖ).

  THEOREMS (9 theorems, 0 sorry, 0 custom axioms):
    1. hollow_center_no_global_anchor           (empty quadruple meet rules out a global anchor)
    2. single_sphere_vacuum_decoupling          (Λ_eff,0 cancels ρ₀ and ignores ρ₁, ρ₂, ρ₃)
    3. other_spheres_heterogeneity_invariance   (U₁, U₂, U₃ may have arbitrary matter/vacuum histories)
    4. three_neighbor_seam_balance              ((J₀₁ + J₀₂ + J₀₃) + (J₁₀ + J₂₀ + J₃₀) = 0 and J₀₀ = 0)
    5. three_triple_overlap_cocycle_closure     (3 faces touching U₀ force far-face closure τ₁₂+τ₂₃+τ₃₁=0)
    6. zero_wall_seam_invisibility              ([Λ_eff]₀ⱼ = 0 on all 3 seams bordering U₀)
    7. single_sphere_horizon_imprint            (Δ₀ = B₀ / V₀ = c · M_Pl² / L₀² on U₀ alone)
    8. tetrahedral_multipole_screening_hierarchy (1/16 < 1/4 < 1 across k = 2, 1, 0)
    9. single_sphere_proposition_bundled        (Master bundled proposition theorem)
-/

import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

namespace Interfractal.SingleSphereProposition

/-- A minimal 4-sphere Hollow Center Leray atlas over a base space `α`.
    Our experienced causal universe is designated as sphere `0 : Fin 4` (`U₀`),
    held open by three neighboring causal spheres `U₁, U₂, U₃` with an empty
    quadruple intersection (`hollow_center`). Zero global sections are assumed. -/
structure FourSphereHollowAtlas (α : Type*) where
  /-- Membership predicate for each of the four causal spheres U₀, U₁, U₂, U₃. -/
  inSphere : Fin 4 → α → Prop
  /-- Hollow Center Axiom: no point belongs to all four spheres simultaneously. -/
  hollow_center : ∀ x : α, ¬ (∀ i : Fin 4, inSphere i x)
  /-- Local 4-volume Vᵢ > 0 of each individual causal sphere Uᵢ. -/
  sphereVol : Fin 4 → ℝ
  sphereVol_pos : ∀ i, 0 < sphereVol i
  /-- Pairwise Cellular Stokes seam flux Jᵢⱼ across overlap Uᵢ ∩ Uⱼ. -/
  seamFlux : Fin 4 → Fin 4 → ℝ
  seam_antisymm : ∀ i j, seamFlux i j = -seamFlux j i
  /-- Local IR boundary holonomy Bᵢ on the causal horizon boundary ∂Uᵢ. -/
  boundaryHolonomy : Fin 4 → ℝ

variable {α : Type*}

/-- Local residual cosmological term on sphere Uᵢ alone: Δᵢ = Bᵢ / Vᵢ. -/
noncomputable def FourSphereHollowAtlas.deltaRes (A : FourSphereHollowAtlas α) (i : Fin 4) : ℝ :=
  A.boundaryHolonomy i / A.sphereVol i

/-- Local total stress-energy trace on sphere Uᵢ under local w = -1 vacuum energy ρᵢ. -/
def localTrace (T_mat rho_vac : Fin 4 → ℝ) (i : Fin 4) : ℝ :=
  T_mat i - 4 * rho_vac i

/-- Local sequestered bare term Λᵢ on sphere Uᵢ alone (no global scalar Λ). -/
noncomputable def FourSphereHollowAtlas.bareLambda
    (A : FourSphereHollowAtlas α) (T_mat rho_vac : Fin 4 → ℝ) (i : Fin 4) : ℝ :=
  (1 / 4 : ℝ) * localTrace T_mat rho_vac i - A.deltaRes i

/-- Effective cosmological constant governing Einstein's equation inside sphere Uᵢ. -/
noncomputable def FourSphereHollowAtlas.effectiveLambda
    (A : FourSphereHollowAtlas α) (T_mat rho_vac : Fin 4 → ℝ) (i : Fin 4) : ℝ :=
  A.bareLambda T_mat rho_vac i + rho_vac i

/-- Pairwise overlap Čech transition τᵢⱼ = Λ_eff,j - Λ_eff,i on Uᵢ ∩ Uⱼ. -/
noncomputable def FourSphereHollowAtlas.cechTransition
    (A : FourSphereHollowAtlas α) (T_mat rho_vac : Fin 4 → ℝ) (i j : Fin 4) : ℝ :=
  A.effectiveLambda T_mat rho_vac j - A.effectiveLambda T_mat rho_vac i

/-- Theorem 1 (Topological Necessity — No Global Quadruple-Meet Anchor):
    No point x ∈ α lies in all four spheres simultaneously, so no global section
    can be anchored at a common center of the 4-sphere cover. -/
theorem hollow_center_no_global_anchor (A : FourSphereHollowAtlas α) :
    ¬ ∃ x : α, ∀ i : Fin 4, A.inSphere i x := by
  intro ⟨x, hx⟩
  exact A.hollow_center x hx

/-- Theorem 2 (Single-Sphere Vacuum Decoupling on U₀):
    Inside our experienced causal sphere U₀ (`i = 0`), the effective cosmological
    constant Λ_eff,0 cancels our own vacuum energy ρ₀ identically and has zero
    dependence on the vacuum energies ρ₁, ρ₂, ρ₃ of the other three spheres. -/
theorem single_sphere_vacuum_decoupling
    (A : FourSphereHollowAtlas α) (T_mat rho_vac : Fin 4 → ℝ) :
    A.effectiveLambda T_mat rho_vac 0 =
    (1 / 4 : ℝ) * T_mat 0 - A.deltaRes 0 := by
  unfold FourSphereHollowAtlas.effectiveLambda FourSphereHollowAtlas.bareLambda localTrace
  ring

/-- Theorem 3 (Heterogeneity Invariance Under Arbitrary U₁, U₂, U₃ Histories):
    If the other three spheres U₁, U₂, U₃ have completely different matter traces
    and vacuum phase histories (T_mat', rho_vac') while our sphere U₀ keeps its
    local matter trace T_mat' 0 = T_mat 0, then Λ_eff,0 inside U₀ is strictly invariant. -/
theorem other_spheres_heterogeneity_invariance
    (A : FourSphereHollowAtlas α)
    (T_mat T_mat' rho_vac rho_vac' : Fin 4 → ℝ)
    (hT0 : T_mat' 0 = T_mat 0) :
    A.effectiveLambda T_mat' rho_vac' 0 = A.effectiveLambda T_mat rho_vac 0 := by
  rw [single_sphere_vacuum_decoupling, single_sphere_vacuum_decoupling, hT0]

/-- Lemma: Self-flux on any sphere vanishes identically by Cellular Stokes antisymmetry. -/
lemma self_seam_flux_zero (A : FourSphereHollowAtlas α) (i : Fin 4) :
    A.seamFlux i i = 0 := by
  have h := A.seam_antisymm i i
  linarith

/-- Theorem 4 (Tetrahedral 3-Neighbor Seam Balance Around U₀):
    Our sphere U₀ has zero self-flux (J₀₀ = 0), and the total seam flux across its
    three neighbor overlaps (U₀ ∩ U₁, U₀ ∩ U₂, U₀ ∩ U₃) cancels identically in pairs. -/
theorem three_neighbor_seam_balance (A : FourSphereHollowAtlas α) :
    A.seamFlux 0 0 = 0 ∧
    (A.seamFlux 0 1 + A.seamFlux 0 2 + A.seamFlux 0 3) +
    (A.seamFlux 1 0 + A.seamFlux 2 0 + A.seamFlux 3 0) = 0 := by
  constructor
  · exact self_seam_flux_zero A 0
  · have h1 := A.seam_antisymm 0 1
    have h2 := A.seam_antisymm 0 2
    have h3 := A.seam_antisymm 0 3
    linarith

/-- Theorem 5 (Tetrahedral 3-Edge Čech Closure Around U₀ & Induced Far-Face Closure):
    The three triple-overlap faces touching our sphere U₀ — (0,1,2), (0,2,3), (0,3,1) —
    each satisfy exact Čech 1-cocycle closure, AND algebraically force exact closure
    on the hidden far face (1,2,3) formed solely by the other three spheres. -/
theorem three_triple_overlap_cocycle_closure
    (A : FourSphereHollowAtlas α) (T_mat rho_vac : Fin 4 → ℝ) :
    (A.cechTransition T_mat rho_vac 0 1 +
     A.cechTransition T_mat rho_vac 1 2 +
     A.cechTransition T_mat rho_vac 2 0 = 0) ∧
    (A.cechTransition T_mat rho_vac 0 2 +
     A.cechTransition T_mat rho_vac 2 3 +
     A.cechTransition T_mat rho_vac 3 0 = 0) ∧
    (A.cechTransition T_mat rho_vac 0 3 +
     A.cechTransition T_mat rho_vac 3 1 +
     A.cechTransition T_mat rho_vac 1 0 = 0) ∧
    (A.cechTransition T_mat rho_vac 1 2 +
     A.cechTransition T_mat rho_vac 2 3 +
     A.cechTransition T_mat rho_vac 3 1 = 0) := by
  unfold FourSphereHollowAtlas.cechTransition
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ring

/-- Theorem 6 (Zero-Wall Seam Invisibility on All Three Seams Bordering U₀):
    Across each of the three seams U₀ ∩ Uⱼ (j = 1, 2, 3), opposite bare and vacuum
    jumps (Λⱼ - Λ₀ = -δ₀ⱼ, ρⱼ - ρ₀ = +δ₀ⱼ) produce strictly zero physical jump
    [Λ_eff]₀ⱼ = 0 — no domain walls separate U₀ from U₁, U₂, U₃. -/
theorem zero_wall_seam_invisibility
    (Lambda_0 rho_0 : ℝ)
    (Lambda_1 Lambda_2 Lambda_3 rho_1 rho_2 rho_3 : ℝ)
    (d1 d2 d3 : ℝ)
    (hL1 : Lambda_1 - Lambda_0 = -d1) (hR1 : rho_1 - rho_0 = d1)
    (hL2 : Lambda_2 - Lambda_0 = -d2) (hR2 : rho_2 - rho_0 = d2)
    (hL3 : Lambda_3 - Lambda_0 = -d3) (hR3 : rho_3 - rho_0 = d3) :
    ((Lambda_1 + rho_1) - (Lambda_0 + rho_0) = 0) ∧
    ((Lambda_2 + rho_2) - (Lambda_0 + rho_0) = 0) ∧
    ((Lambda_3 + rho_3) - (Lambda_0 + rho_0) = 0) := by
  refine ⟨?_, ?_, ?_⟩ <;> linarith

/-- Theorem 7 (Single-Sphere Horizon Imprint on U₀ Alone):
    When our causal sphere U₀ has horizon radius L₀ ≠ 0, boundary holonomy
    B₀ = c · M_Pl² · L₀², and 4-volume V₀ = L₀⁴, its observable dark-energy
    residual is strictly Δ₀ = c · M_Pl² / L₀² — independent of U₁, U₂, U₃. -/
theorem single_sphere_horizon_imprint
    (A : FourSphereHollowAtlas α) (c M_Pl L_0 : ℝ)
    (hL0 : L_0 ≠ 0)
    (hB0 : A.boundaryHolonomy 0 = c * M_Pl ^ 2 * L_0 ^ 2)
    (hV0 : A.sphereVol 0 = L_0 ^ 4) :
    A.deltaRes 0 = c * M_Pl ^ 2 / L_0 ^ 2 := by
  unfold FourSphereHollowAtlas.deltaRes
  rw [hB0, hV0]
  have h2 : L_0 ^ 2 ≠ 0 := pow_ne_zero 2 hL0
  have h4 : L_0 ^ 4 ≠ 0 := pow_ne_zero 4 hL0
  field_simp [h2, h4]

/-- Nested-ball solid-harmonic screening factor θ^(2k):
    - Scalar harmonic potential h_ℓ: k = ℓ (ℓ = 0 isotropic monopole -> 1, ℓ = 1 -> 1/4, ℓ = 2 -> 1/16).
    - Tidal/Hessian tensor ∇²h_ℓ (F02NavierStokes Thm 91): k = ℓ - 2 (ℓ = 2 -> 1, ℓ = 3 -> 1/4, ℓ = 4 -> 1/16). -/
def screeningFactor (theta : ℝ) (k : ℕ) : ℝ :=
  theta ^ (2 * k)

/-- Theorem 8 (Multipole Screening Hierarchy):
    With half-radius shell ratio θ = 1/2, the base mode (k = 0) passes unscreened (1),
    while k = 1 (1/4) and k = 2 (1/16) are strictly suppressed per shell: 1/16 < 1/4 < 1. -/
theorem tetrahedral_multipole_screening_hierarchy :
    screeningFactor (1 / 2 : ℝ) 2 < screeningFactor (1 / 2 : ℝ) 1 ∧
    screeningFactor (1 / 2 : ℝ) 1 < screeningFactor (1 / 2 : ℝ) 0 ∧
    screeningFactor (1 / 2 : ℝ) 0 = 1 := by
  unfold screeningFactor
  refine ⟨?_, ?_, ?_⟩ <;> norm_num

/-- Theorem 9 (Master Bundled Theorem — Single-Sphere Hollow Center Universe Proposition):
    In any 4-sphere Hollow Center atlas where our observable universe is sphere U₀:
      (1) No global quadruple-meet anchor exists;
      (2) Vacuum energy cancels identically inside U₀;
      (3) All three neighbor seam fluxes bordering U₀ balance to zero;
      (4) The hidden far face (U₁, U₂, U₃) obeys exact Čech 1-cocycle closure;
      (5) U₀'s dark-energy residual equals the patch-local horizon scale c · M_Pl² / L₀². -/
theorem single_sphere_proposition_bundled
    (A : FourSphereHollowAtlas α) (T_mat rho_vac : Fin 4 → ℝ)
    (c M_Pl L_0 : ℝ)
    (hL0 : L_0 ≠ 0)
    (hB0 : A.boundaryHolonomy 0 = c * M_Pl ^ 2 * L_0 ^ 2)
    (hV0 : A.sphereVol 0 = L_0 ^ 4) :
    (¬ ∃ x : α, ∀ i : Fin 4, A.inSphere i x) ∧
    (A.effectiveLambda T_mat rho_vac 0 = (1 / 4 : ℝ) * T_mat 0 - A.deltaRes 0) ∧
    ((A.seamFlux 0 1 + A.seamFlux 0 2 + A.seamFlux 0 3) +
     (A.seamFlux 1 0 + A.seamFlux 2 0 + A.seamFlux 3 0) = 0) ∧
    (A.cechTransition T_mat rho_vac 1 2 +
     A.cechTransition T_mat rho_vac 2 3 +
     A.cechTransition T_mat rho_vac 3 1 = 0) ∧
    (A.deltaRes 0 = c * M_Pl ^ 2 / L_0 ^ 2) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · exact hollow_center_no_global_anchor A
  · exact single_sphere_vacuum_decoupling A T_mat rho_vac
  · exact (three_neighbor_seam_balance A).2
  · exact (three_triple_overlap_cocycle_closure A T_mat rho_vac).2.2.2
  · exact single_sphere_horizon_imprint A c M_Pl L_0 hL0 hB0 hV0

end Interfractal.SingleSphereProposition
