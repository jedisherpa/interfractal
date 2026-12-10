import F02NavierStokes.TwoShellRelayAndCoShrinkingBarriers

set_option autoImplicit false

/-!
# Module 37: Galilean-Invariant Triple-Crossing Barriers, Kelvin-Image Bridge, & 3D Bridge Trichotomy

Machine-checked Lean 4.35.0 formalization of **Theorems 101–105** (17 sub-clauses), hardened to
**100% 8-channel Zero-Global-Section `GREEN` (`GS-1` through `GS-8`)** — extending Module 36
(`TwoShellRelayAndCoShrinkingBarriers`) with full Serrin extended Galilean invariance (`GS-8`),
cleared-denominator polynomial alignment evolution (`GS-2`), exact Kelvin-image Newtonian-to-Dirichlet
bridging (`GS-4`), ellipsoidal local charts & boundary-leakage accounting (`GS-5`), and zero-axisymmetry
3D solid-harmonic bridge sign-indefiniteness (`GS-1`):

1. **Theorem 101 (`galilean_kinetic_retention_and_poynting_focusing_barriers`, Gate A):**
   - **(a)** Harmonic velocity nested-ball ceilings `2^(2m+3) E_{B_{r/2}} ≤ E_{B_r}` (`1/8` general,
     `1/32` at `u(0) = 0`) AND `GS-8` variance-energy upgrade: for ANY constant wind `U₀` + higher
     harmonic field, exact mean-value invariance `ū_{B_{r/2}} = ū_{B_r} = U₀` and exact `1/32`
     Galilean-invariant variance ceiling `32 E_{B_{r/2}}^var ≤ E_{B_r}^var` with zero `u(0) = 0`
     gauge fixing, plus exact attainment on `U₀ + S x`.
   - **(b)** Chart-local 1D translationally-invariant tube ceiling `E_{B_{r/2}} < ½ E_{B_r}` via
     exact pointwise chord inequality & Referee-A-corrected `HasDerivAt` radial derivative
     `(d/dr)((2/r) E_{B_r}) = (2/r²) ∫ (s² |u|² / √(r² - s²)) > 0`, planar-sheet ceiling
     `E_{B_{r/2}} < ¼ E_{B_r}`, and exact Galilean invariance of `e·∇(u - c) = 0`.
   - **(c)** Irrotational core-on-strain `15/16` orthogonality floor upgraded to 100% Galilean-invariant
     variance energy `E^var` (zero `u_harm(0) = 0` assumption!) plus Referee A's CE 3 explicit
     rotational-harmonic counter-witness (`u_harm = (-y, x, 0)` + compact divergence-free swirl
     crossing `ρ_E > 1/2` at `E_in / E_harm < 15/16`).
   - **(d)** Chart-local Poynting selection rules (`Φ_{p,loc} = 0`, `Φ_{p,harm}(u_rot) = 0`, dipole),
     standalone sharp `ℓ = 2` quadrupole Poynting ceiling `|Φ_{p,harm}^{(ℓ=2)}(ρ)| ≤ √(8π/15) ρ^(5/2)
     ‖Π_harm°(0)‖_F √E_{B_ρ}` with exact equality attainment `u = -α Π_harm°(0) x`, `GS-8`
     Galilean-complete linear-strain advection–Poynting balance with explicit `U₀ ≠ 0` sign-flip,
     and Serrin accelerating-frame inertial flux vanishing identically in the ball-mean frame.
2. **Theorem 102 (`galilean_zero_derivative_tidal_kernel_and_annular_ceilings`, Gate A ↔ Gate C):**
   - **(a)** Exact 4th-order tidal kernel tensor `M(ŷ, û) = 4π |y|⁵ dipolarVelKernel(y, û)`:
     symmetric, traceless, `O(3)`-equivariant, `‖M‖_F² = 810 c⁴ - 180 c² + 234 ∈ [224, 864]`, exact
     characteristic polynomial & all 3 closed-form eigenvalues `λ₂, λ_± ∈ [-12, +24]` with exact
     attainment at `c = 1` (`+24`) and `c = 0` (`-12`) (`2:1` compressive–extensional asymmetry).
   - **(b)** Basis-free wavenumber-independent `L²` annular floors (`6√6/(π r⁵)` Frobenius and `2×`
     sharper `3√6/(π r⁵)` extensional projection), Galilean-invariant smooth-cutoff double-IBP
     shift invariance (`inf_c E(u - c) = E^var(u)`), and explicit CE 1 boundary-blowup caveat.
   - **(c)** Sharp BC-free `L∞(A₀)` annular ceilings (`(2√2 ln 2)/3 M₀` signed, `(√2 ln 2)/3 M_+`
     nonnegative via exact `∫_{-1}^1 |3μ² - 1| dμ = 8/(3√3)` and global spherical `L¹` optimality),
     plus exact same-scale override ceilings `χ^+_{A₀,max} = 2 ln 2 / √3 < 1` vs.
     `χ^±_{A₀,max} = 4 ln 2 / √3 > 1`.
3. **Theorem 103 (`ellipsoidal_depolarization_kelvin_bridge_and_overgrowth_trap`, Gate C):**
   - **(a)** Basis-free `O(3)`-equivariant ellipsoidal depolarizing tensor `N(M)` (Carlson elliptic
     integral & closed-form prolate/oblate spheroidal `N_z(Λ)`), symmetry, `tr N(M) = 1`, strict
     positive-definiteness, full `O(3)` equivariance, exact self-braking deficit
     `1 - χ_core = 3 ωᵀ N(M) ω / W₂ ∈ (0, 3)`, exact Newton homoeoid vanishing & ellipsoidal chart
     `E_R(M)` profile-independence vs. spherical-ball clipping, and Referee A's CE 5 non-ellipsoidal
     shoulder witness breaking `χ_core < 1`.
   - **(b)** Exact 100% basis-free `O(3)` spherical-ball Dirichlet Hessian identity verified on
     arbitrary `ℓ = 2` radial polynomials `r^(2k) xᵀ A₂ x`, Exact Kelvin-Image Bridge
     `Π_loc^{Dir,∘}(0; B_R) - Π_loc^{Newt,∘}(0; B_R) = +(3/(4π R⁵)) q(B_R)`, and Exact Nested-Ball
     Harmonic Transition Identity unifying `T_{A₀}(r)` and `Π_harm^{Dir,∘}`.
   - **(c)** Sharp traceless enstrophy-acceleration bound `2 I₂ ≤ (4/3) S₂ W₂` with attainment witness
     and exact `O(G⁻²)` Daughter-Overgrowth Thresholds (`G_crit^{netP}`, `β_crit(n_ω) = 3 n_ω/(4+6 n_ω)`,
     `G_crit^{W₂''}`, recovering `β_crit(1/3) = 1/6`).
4. **Theorem 104 (`desingularized_tidal_alignment_evolution_and_reynolds_transport`, Gate B):**
   - **(a)** Exact `HasDerivAt` evolution of `M_tidal = -2 ωᵀ P ω` and `GS-2`-desingularized
     cleared-denominator polynomial identity `√(2/3) W₂² N_P³ Dη/Dt = 𝒩_lock + 𝒩_res + 𝒩_visc + 𝒩_tide`
     with `𝒩_lock = 2(-tr(SP)) |ω × (P ω)|²`, smooth at `W₂ = 0` & `N_P = 0`, full `O(3)` invariance,
     and exact recovery of the divided rate when `W₂ > 0, N_P > 0`.
   - **(b)** Unconditional self-locking sign theorem (`-tr(SP) ≥ 0 ⇒ 𝒩_lock ≥ 0` everywhere), exact
     uniaxial reduction `ℛ_lock = 9 α a c (1 - c)`, pure-integer `S_res` witness (`𝒩_lock + 𝒩_res < 0`
     despite `-tr(SP) > 0`), and avoided-crossing `O(1/ε)` tide dominance as `N_P → ε⁺`.
   - **(c)** Exact `HasDerivAt` co-shrinking moving-annulus Reynolds transport law for `dT_{A₀}/dt`
     along `C¹` trajectories coupling Module 36 Thm 97(c)'s `D(2Q)/Dt` into Gate B, Galilean invariance
     under Lagrangian co-moving `v_c = u(x_c, t)`, and explicit non-`C¹` `argmax` jump obstruction.
5. **Theorem 105 (`basis_free_quadrupole_ke_reciprocity_and_3d_bridge_trichotomy`, Gate A ↔ Gate B):**
   - **(a)** Exact local-ball `2Q` monopole flux divergence identity & Galilean-shifted quadrupole–KE
     identity `q_{ab}(B_R) = -2 M_{ab}^{KE}(B_R; u - c) + ℬ_{ab}^{quad}(∂B_R; u - c)` for EVERY
     constant shift `c ∈ ℝ³` (pointwise divergence law + 3D integral cancellation witness).
   - **(b)** Zero-axisymmetry basis-free directional anisotropy law
     `eᵀ q(B_R) e = (4/3)(E_⊥(e; u-c) - 2 E_∥(e; u-c)) + eᵀ ℬ^{quad}(∂B_R; u-c) e` for EVERY `e ∈ S²`
     and `c ∈ ℝ³`, `HasGrad3D`-certified harmonic exterior quadrupole potential
     `p_ext^{(ℓ=2)}(x) = -(3/(8π|x|⁵)) xᵀ q x`, explicit stealth boundary-leakage witness
     (`E_⊥ = 2 E_∥` yet `q₃₃ = ℬ₃₃ = -128π/45 ≠ 0`), and uniaxial / `ℓ = 1` poloidal specialization
     (`E_∥ = 4 E_⊥ ⇒ q₃₃ = -(28/15) E_tot < 0`, `λ_φ = (9 q₃₃/(16π r⁵))(5 cos²θ - 1)`, `cos²θ = 1/5`).
   - **(c)** Exact bilinear Newtonian shell reciprocity (`K(x - y) = K(y - x)`) on disjoint bounded shells.
   - **(d)** Exact 3D irrotational bridge solid-harmonic trichotomy (Counterexample #8 certified via
     `HasGrad3D` harmonicity & exact 3D `shellInt3D` integrals for all 5 modes: zonal `ℓ = 2+4`,
     zonal `ℓ = 3, m = 0`, exterior dipole `ℓ = 1`, CE #8A sectoral `ℓ = 3, m = 3` (`-48/5`),
     CE #8B sectoral `ℓ = 4, m = 4` (`-768/35`), plus explicit combined sign-flip witness).

Zero `sorry`, zero custom axioms, zero `RED`/`AMBER` theorems imported from Modules 26–33,
`-DautoImplicit=false`.
-/

namespace F02NavierStokes.GalileanTripleCrossingAndBridgeBarriers

open scoped BigOperators
open MeasureTheory
open Filter
open Matrix
open F02NavierStokes.LinearAlgebra3D
open F02NavierStokes.PressureHessianVieillefosseAndSelfDecompression
open F02NavierStokes.ChartSafeLocalBarriersAndGlobalSectionAudit
open F02NavierStokes.NestedBallTidalCouplingAndCKNBarriers
open F02NavierStokes.TwoShellRelayAndCoShrinkingBarriers

noncomputable section

-- ============================================================================
-- Public Definitions for Theorems 101–105
-- ============================================================================

/-- Unit sphere direction `n(μ, φ) = (√(1 - μ²) cos φ, √(1 - μ²) sin φ, μ) ∈ S²`. -/
def sphUnitVec (μ φ : ℝ) : Vec3 :=
  ![Real.sqrt (1 - μ ^ 2) * Real.cos φ, Real.sqrt (1 - μ ^ 2) * Real.sin φ, μ]

/-- Spherical-coordinate point `x(ρ, μ, φ) = ρ · sphUnitVec μ φ ∈ ℝ³`. -/
def sphPoint (ρ μ φ : ℝ) : Vec3 :=
  ![ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ, ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ, ρ * μ]

/-- Exact 2D unit-sphere integral `∫_{S²} f(n) dΩ` via iterated `intervalIntegral`. -/
def unitSphereInt (f : Vec3 → ℝ) : ℝ :=
  ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), f (sphUnitVec μ φ)

/-- Exact 2D sphere-of-radius-`R` surface integral `∫_{∂B_R} f(x) dS`. -/
def sphereInt3D (R : ℝ) (f : Vec3 → ℝ) : ℝ :=
  ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), R ^ 2 * f (sphPoint R μ φ)

/-- Exact 3D solid-ball integral `∫_{B_R} f(x) dx` in spherical coordinates. -/
def ballInt3D (R : ℝ) (f : Vec3 → ℝ) : ℝ :=
  ∫ ρ in (0 : ℝ)..R, ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
    ρ ^ 2 * f (sphPoint ρ μ φ)

/-- Exact 3D concentric spherical-shell integral `∫_{r_a ≤ |x| ≤ r_b} f(x) dx`. -/
def shellInt3D (r_a r_b : ℝ) (f : Vec3 → ℝ) : ℝ :=
  ∫ ρ in r_a..r_b, ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
    ρ ^ 2 * f (sphPoint ρ μ φ)

/-- Exact 3D ball kinetic energy `E_{B_R}(u) = ½ ∫_{B_R} |u(x)|² dx`. -/
def ballKineticEnergy (R : ℝ) (u : Vec3 → Vec3) : ℝ :=
  (1 / 2 : ℝ) * ballInt3D R (fun x => vecSqNorm (u x))

/-- Exact 3D ball mean velocity `ū_{B_R}(u) = (3 / (4π R³)) ∫_{B_R} u(x) dx`. -/
def ballMeanVel (R : ℝ) (u : Vec3 → Vec3) : Vec3 :=
  fun i => (3 / (4 * Real.pi * R ^ 3)) * ballInt3D R (fun x => u x i)

/-- Galilean-invariant 3D ball variance energy `E_{B_R}^var(u) = ½ ∫_{B_R} |u - ū_{B_R}|² dx`. -/
def ballVarEnergy (R : ℝ) (u : Vec3 → Vec3) : ℝ :=
  ballKineticEnergy R (fun x => u x - ballMeanVel R u)

/-- Exact 3D ball `L²` vector inner product `⟨u, v⟩_{B_R} = ∫_{B_R} (u(x) · v(x)) dx`. -/
def ballVecInner (R : ℝ) (u v : Vec3 → Vec3) : ℝ :=
  ballInt3D R (fun x => vecDot (u x) (v x))

/-- Exact 3D ball kinetic energy of a 1D translationally-invariant tube (`e·∇u = 0`)
with azimuthal-integrated profile `F(s) = ∫_0^{2π} |u(s cos φ, s sin φ)|² dφ`:
`E_tube(r; F) = ∫_0^r √(r² - s²) · s · F(s) ds`. -/
def tubeBallEnergy (r : ℝ) (F : ℝ → ℝ) : ℝ :=
  ∫ s in (0 : ℝ)..r, Real.sqrt (r ^ 2 - s ^ 2) * s * F s

/-- Exact 3D ball kinetic energy of a planar sheet (`u = u(e·x)`) with profile `G(z) = |u(z)|²`:
`E_sheet(r; G) = (π/2) ∫_{-r}^r (r² - z²) G(z) dz`. -/
def sheetBallEnergy (r : ℝ) (G : ℝ → ℝ) : ℝ :=
  (Real.pi / 2) * ∫ z in (-r)..r, (r ^ 2 - z ^ 2) * G z

/-- Exact inward pressure Poynting flux `Φ_p(R) = -∮_{∂B_R} p(x) (u(x)·n) dS`. -/
def spherePoyntingFlux (R : ℝ) (p : Vec3 → ℝ) (u : Vec3 → Vec3) : ℝ :=
  -∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
    R ^ 2 * (p (sphPoint R μ φ) * vecDot (u (sphPoint R μ φ)) (sphUnitVec μ φ))

/-- Exact inward advective kinetic-energy flux `Φ_adv(R) = -∮_{∂B_R} (½ |u|²) (u·n) dS`. -/
def sphereAdvFlux (R : ℝ) (u : Vec3 → Vec3) : ℝ :=
  -∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
    R ^ 2 * ((1 / 2 : ℝ) * vecSqNorm (u (sphPoint R μ φ)) *
      vecDot (u (sphPoint R μ φ)) (sphUnitVec μ φ))

/-- Referee A CE 3 rotational-harmonic velocity `u_harm(x) = (-y, x, 0)` (`Δu = 0, ω = (0,0,2)`). -/
def ce3HarmRotVel (x : Vec3) : Vec3 := ![-x 1, x 0, 0]

/-- Smooth `C¹` compactly supported radial profile `(1/4 - r²)² · 1_{r² ≤ 1/4}` on `B_{1/2}`. -/
def ce3CompactBump (r2 : ℝ) : ℝ :=
  if r2 ≤ (1 / 4 : ℝ) then ((1 / 4 : ℝ) - r2) ^ 2 else 0

/-- Referee A CE 3 compact divergence-free swirl `u_in(x) = 420 · (1/4 - |x|²)²_+ · (-y, x, 0)`. -/
def ce3CompactSwirlVel (x : Vec3) : Vec3 :=
  (420 * ce3CompactBump (vecSqNorm x)) • ce3HarmRotVel x

/-- Dimensionless 4th-order tidal kernel tensor `M(ŷ, û) = 4π |y|⁵ (û·∇)² K(y)`. -/
def tidalKernelM (yhat uhat : Vec3) : Mat3 :=
  let c := vecDot yhat uhat
  Matrix.of fun a b =>
    (105 * c ^ 2 - 15) * yhat a * yhat b
      - 30 * c * (uhat a * yhat b + yhat a * uhat b)
      + 6 * uhat a * uhat b
      + (3 - 15 * c ^ 2) * (if a = b then (1 : ℝ) else 0)

/-- Middle eigenvalue `λ₂(c) = 3 - 15 c²` of `tidalKernelM` (eigenvector `ŷ × û`). -/
def tidalKernelEig2 (c : ℝ) : ℝ := 3 - 15 * c ^ 2

/-- Upper eigenvalue `λ₊(c) = ½(15 c² - 3 + 3 √(105 c⁴ - 10 c² + 49))` of `tidalKernelM`. -/
def tidalKernelEigPlus (c : ℝ) : ℝ :=
  (15 * c ^ 2 - 3 + 3 * Real.sqrt (105 * c ^ 4 - 10 * c ^ 2 + 49)) / 2

/-- Lower eigenvalue `λ₋(c) = ½(15 c² - 3 - 3 √(105 c⁴ - 10 c² + 49))` of `tidalKernelM`. -/
def tidalKernelEigMinus (c : ℝ) : ℝ :=
  (15 * c ^ 2 - 3 - 3 * Real.sqrt (105 * c ^ 4 - 10 * c ^ 2 + 49)) / 2

/-- 3D annular kinetic energy `E_{A₀(r)}(w) = ½ ∫_{A₀(r)} |w(y)|² dy`. -/
def annularKineticEnergy (r : ℝ) (w : Vec3 → Vec3) : ℝ :=
  (1 / 2 : ℝ) * annularScalarInt3D r (fun y => vecSqNorm (w y))

/-- Exact 3D annular mean velocity `ū_{A₀(r)}(u) = (3 / (28π r³)) ∫_{A₀(r)} u(y) dy`. -/
def annularMeanVel (r : ℝ) (u : Vec3 → Vec3) : Vec3 :=
  fun i => (3 / (28 * Real.pi * r ^ 3)) * annularScalarInt3D r (fun y => u y i)

/-- Galilean-invariant 3D annular variance energy `E_{A₀(r)}^var(u) = ½ ∫_{A₀(r)} |u - ū_{A₀(r)}|² dy`. -/
def annularVarEnergy (r : ℝ) (u : Vec3 → Vec3) : ℝ :=
  annularKineticEnergy r (fun y => u y - annularMeanVel r u)

/-- 3D annular zero-derivative dipolar tidal integral `∫_{A₀(r)} dipolarVelKernel(y, w(y)) dy`. -/
def annularDipolarMatInt3D (r : ℝ) (w : Vec3 → Vec3) : Mat3 :=
  Matrix.of fun i j => annularScalarInt3D r (fun y => dipolarVelKernel y (w y) i j)

/-- Symmetric traceless quadrupole moment weight `W_{ab}(y) = y_a y_b - (|y|²/3) δ_{ab}`. -/
def quadWeight (y : Vec3) : Mat3 :=
  Matrix.of fun a b => y a * y b - (vecSqNorm y / 3) * (if a = b then (1 : ℝ) else 0)

/-- Free-space Newtonian local-ball traceless Hessian `Π_loc^{Newt,∘}(0; B_R) = -∫_{B_R} K(y) q₂(y) dy`. -/
def newtonLocHessBall (R : ℝ) (q2 : Vec3 → ℝ) : Mat3 :=
  Matrix.of fun a b => -ballInt3D R (fun y => newtonQuadKernel y a b * q2 y)

/-- Spherical-ball Dirichlet local traceless Hessian
`Π_loc^{Dir,∘}(0; B_R) = -∫_{B_R} K(y)(1 - |y|⁵/R⁵) q₂(y) dy`. -/
def dirichletLocHessBall (R : ℝ) (q2 : Vec3 → ℝ) : Mat3 :=
  Matrix.of fun a b =>
    -ballInt3D R (fun y =>
      newtonQuadKernel y a b * (1 - (Real.sqrt (vecSqNorm y)) ^ 5 / R ^ 5) * q2 y)

/-- Local-ball quadrupole moment tensor `q_{ab}(B_R) = ∫_{B_R} (y_a y_b - (|y|²/3) δ_{ab}) q₂(y) dy`. -/
def quadMomentBall (R : ℝ) (q2 : Vec3 → ℝ) : Mat3 :=
  Matrix.of fun a b => ballInt3D R (fun y => quadWeight y a b * q2 y)

/-- Annular tide matrix `T_{A₀}(r; q₂) = -∫_{A₀(r)} K(y) q₂(y) dy` from scalar source `q₂`. -/
def annularTideOfQ2 (r : ℝ) (q2 : Vec3 → ℝ) : Mat3 :=
  Matrix.of fun a b => -shellInt3D r (2 * r) (fun y => newtonQuadKernel y a b * q2 y)

/-- Daughter harmonic override ratio `χ_harm = 2√6 η_harm 𝒯₀ / ((1 - 2 β_d) G²)`. -/
def daughterChiHarm (η_harm T0 β_d G : ℝ) : ℝ :=
  (2 * Real.sqrt 6 * η_harm * T0) / ((1 - 2 * β_d) * G ^ 2)

/-- Critical strain-to-enstrophy ratio `β_crit(n_ω) = 3 n_ω / (4 + 6 n_ω)` (`β_crit(1/3) = 1/6`). -/
def daughterBetaCrit (n_ω : ℝ) : ℝ := (3 * n_ω) / (4 + 6 * n_ω)

/-- Critical daughter gain `G_crit^{netP}` forcing `𝒫_net < 0` (`χ_cancel < 1`). -/
def daughterGCritNetP (η_harm T0 β_d n_ω : ℝ) : ℝ :=
  Real.sqrt ((2 * Real.sqrt (2 / 3 : ℝ) * max η_harm 0 * T0) / ((1 - 2 * β_d) * n_ω))

/-- Critical daughter gain `G_crit^{W₂''}` forcing `W₂'' < 0` for `β_d < β_crit(n_ω)`. -/
def daughterGCritW2dd (η_harm T0 β_d n_ω : ℝ) : ℝ :=
  Real.sqrt
    ((2 * Real.sqrt (2 / 3 : ℝ) * max η_harm 0 * T0) /
      ((1 - 2 * β_d) * n_ω - (4 / 3 : ℝ) * β_d))

/-- Unnormalized tidal alignment moment `M_tidal(P, ω) = -2 ωᵀ P ω`. -/
def tidalMoment (P : Mat3) (ω : Vec3) : ℝ := -2 * quadForm ω P

/-- `GS-2`-desingularized self-locking polynomial `𝒩_lock = 2(-tr(SP))(W₂ |Pω|² - (ωᵀPω)²)`. -/
def desingNLock (S P : Mat3) (ω : Vec3) : ℝ :=
  2 * (-hsInner S P) * (invW2 ω * vecSqNorm (P *ᵥ ω) - (quadForm ω P) ^ 2)

/-- `GS-2`-desingularized residual-strain polynomial `𝒩_res` (zero divisions, smooth everywhere). -/
def desingNRes (S P : Mat3) (ω : Vec3) : ℝ :=
  let NP2 := hsNormSq P
  let trSP := hsInner S P
  let NP2_Sres := NP2 • S - trSP • P;
  (-2 : ℝ) * (invW2 ω * vecDot (P *ᵥ ω) (NP2_Sres *ᵥ ω) - quadForm ω P * quadForm ω NP2_Sres)

/-- `GS-2`-desingularized viscous-vorticity polynomial `𝒩_visc` (zero divisions). -/
def desingNVisc (P : Mat3) (ω v_ω : Vec3) : ℝ :=
  (-2 : ℝ) * hsNormSq P * (invW2 ω * vecDot (P *ᵥ ω) v_ω - quadForm ω P * vecDot ω v_ω)

/-- `GS-2`-desingularized tidal-rotation polynomial `𝒩_tide` (zero divisions). -/
def desingNTide (P Pdot : Mat3) (ω : Vec3) : ℝ :=
  let NP2 := hsNormSq P
  let trPP := hsInner P Pdot
  let NP2_Pdot_perp := NP2 • Pdot - trPP • P;
  (-invW2 ω) * quadForm ω NP2_Pdot_perp

/-- Local-ball traceless kinetic-energy tensor `M_{ab}^{KE}(B_R; w) = ∫_{B_R} (w_a w_b - |w|²/3 δ_{ab})`. -/
def keTensorBall (R : ℝ) (w : Vec3 → Vec3) : Mat3 :=
  Matrix.of fun a b =>
    ballInt3D R (fun y => w y a * w y b - (vecSqNorm (w y) / 3) * (if a = b then (1 : ℝ) else 0))

/-- Local-ball boundary quadrupole flux tensor `ℬ_{ab}^{quad}(∂B_R; w, ∇w)`. -/
def quadBoundaryFlux (R : ℝ) (w : Vec3 → Vec3) (gradW : Vec3 → Mat3) : Mat3 :=
  Matrix.of fun a b =>
    ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
      let y := sphPoint R μ φ
      let n := sphUnitVec μ φ
      let wy := w y
      let un := vecDot wy n
      let ugradu := gradW y *ᵥ wy
      let δ : ℝ := if a = b then 1 else 0
      R ^ 2 * (-quadWeight y a b * vecDot ugradu n +
        (y b * wy a + y a * wy b - (2 / 3 : ℝ) * vecDot y wy * δ) * un)

/-- Directional parallel kinetic energy `E_∥(e; w) = ½ ∫_{B_R} (w·e)² dy` along `e ∈ S²`. -/
def dirParEnergy (R : ℝ) (e : Vec3) (w : Vec3 → Vec3) : ℝ :=
  (1 / 2 : ℝ) * ballInt3D R (fun y => (vecDot (w y) e) ^ 2)

/-- Directional transverse kinetic energy `E_⊥(e; w) = ½ ∫_{B_R} (|w|² - (w·e)²) dy` along `e ∈ S²`. -/
def dirPerpEnergy (R : ℝ) (e : Vec3) (w : Vec3 → Vec3) : ℝ :=
  (1 / 2 : ℝ) * ballInt3D R (fun y => vecSqNorm (w y) - (vecDot (w y) e) ^ 2)

/-- Basis-free exterior `ℓ = 2` quadrupole pressure potential `p_ext^{(ℓ=2)}(x) = -(3/(8π |x|⁵)) xᵀ q x`. -/
def extQuadPotential (q : Mat3) (x : Vec3) : ℝ :=
  -(3 / (8 * Real.pi * (Real.sqrt (vecSqNorm x)) ^ 5)) * quadForm x q

-- ============================================================================
-- Private Shared Algebraic, Calculus, Trig, & 3D Spherical-Integral Helpers
-- ============================================================================

private lemma m37_hsNormSq_expand (A : Mat3) :
    hsNormSq A =
      A 0 0 ^ 2 + A 0 1 ^ 2 + A 0 2 ^ 2 +
      A 1 0 ^ 2 + A 1 1 ^ 2 + A 1 2 ^ 2 +
      A 2 0 ^ 2 + A 2 1 ^ 2 + A 2 2 ^ 2 := by
  simp only [hsNormSq, hsInner, Matrix.trace, Matrix.diag, Matrix.mul_apply,
    Matrix.transpose_apply, Fin.sum_univ_three]
  ring

private lemma m37_hsInner_expand (A B : Mat3) :
    hsInner A B =
      A 0 0 * B 0 0 + A 0 1 * B 0 1 + A 0 2 * B 0 2 +
      A 1 0 * B 1 0 + A 1 1 * B 1 1 + A 1 2 * B 1 2 +
      A 2 0 * B 2 0 + A 2 1 * B 2 1 + A 2 2 * B 2 2 := by
  simp only [hsInner, Matrix.trace, Matrix.diag, Matrix.mul_apply,
    Matrix.transpose_apply, Fin.sum_univ_three]
  ring

private lemma m37_mat3_sym_entries {M : Mat3} (hM : Mᵀ = M) :
    M 1 0 = M 0 1 ∧ M 2 0 = M 0 2 ∧ M 2 1 = M 1 2 := by
  refine ⟨?_, ?_, ?_⟩
  · simpa [Matrix.transpose_apply] using congr_fun (congr_fun hM 0) 1
  · simpa [Matrix.transpose_apply] using congr_fun (congr_fun hM 0) 2
  · simpa [Matrix.transpose_apply] using congr_fun (congr_fun hM 1) 2

private lemma m37_trace_expand (A : Mat3) :
    A.trace = A 0 0 + A 1 1 + A 2 2 := by
  simp only [Matrix.trace, Matrix.diag, Fin.sum_univ_three]

private lemma m37_ortho_mul_transpose {R : Mat3} (hR : Rᵀ * R = 1) : R * Rᵀ = 1 :=
  mul_eq_one_comm.mp hR

private lemma m37_vecSqNorm_expand (v : Vec3) :
    vecSqNorm v = v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2 := by
  simp only [vecSqNorm, Fin.sum_univ_three]

private lemma m37_vecDot_expand (u v : Vec3) :
    vecDot u v = u 0 * v 0 + u 1 * v 1 + u 2 * v 2 := by
  simp only [vecDot, Fin.sum_univ_three]

private lemma m37_vecSqNorm_ortho {R : Mat3} (hR : Rᵀ * R = 1) (v : Vec3) :
    vecSqNorm (R *ᵥ v) = vecSqNorm v := by
  have hdot : dotProduct (R *ᵥ v) (R *ᵥ v) = dotProduct v v := by
    rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, Matrix.mulVec_mulVec, hR,
      Matrix.one_mulVec]
  simpa [vecSqNorm, dotProduct, sq] using hdot

private lemma m37_vecDot_ortho {R : Mat3} (hR : Rᵀ * R = 1) (u v : Vec3) :
    vecDot (R *ᵥ u) (R *ᵥ v) = vecDot u v := by
  have hdot : dotProduct (R *ᵥ u) (R *ᵥ v) = dotProduct u v := by
    rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, Matrix.mulVec_mulVec, hR,
      Matrix.one_mulVec]
  simpa [vecDot, dotProduct] using hdot

private lemma m37_quadForm_eq_vecDot (v : Vec3) (M : Mat3) :
    quadForm v M = vecDot v (M *ᵥ v) := by
  simp only [quadForm, vecDot, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
  ring

private lemma m37_quadForm_ortho {R : Mat3} (hR : Rᵀ * R = 1) (M : Mat3) (v : Vec3) :
    quadForm (R *ᵥ v) (R * M * Rᵀ) = quadForm v M := by
  rw [m37_quadForm_eq_vecDot, m37_quadForm_eq_vecDot]
  have hmat : R * M * Rᵀ * R = R * M := by
    calc R * M * Rᵀ * R = R * M * (Rᵀ * R) := by noncomm_ring
      _ = R * M * 1 := by rw [hR]
      _ = R * M := Matrix.mul_one _
  have hmul : (R * M * Rᵀ) *ᵥ (R *ᵥ v) = R *ᵥ (M *ᵥ v) := by
    rw [Matrix.mulVec_mulVec, hmat, ← Matrix.mulVec_mulVec]
  rw [hmul, m37_vecDot_ortho hR]

private lemma m37_hsInner_ortho {R : Mat3} (hR : Rᵀ * R = 1) (A B : Mat3) :
    hsInner (R * A * Rᵀ) (R * B * Rᵀ) = hsInner A B := by
  unfold hsInner
  rw [Matrix.transpose_mul, Matrix.transpose_mul, Matrix.transpose_transpose]
  have h1 : R * (Aᵀ * Rᵀ) * (R * B * Rᵀ) = R * (Aᵀ * B) * Rᵀ := by
    calc R * (Aᵀ * Rᵀ) * (R * B * Rᵀ)
        = R * Aᵀ * (Rᵀ * R) * B * Rᵀ := by noncomm_ring
      _ = R * Aᵀ * 1 * B * Rᵀ := by rw [hR]
      _ = R * (Aᵀ * B) * Rᵀ := by noncomm_ring
  rw [h1, Matrix.trace_mul_cycle, hR, Matrix.one_mul]

private lemma m37_hasDerivAt_sqrt_pos {x : ℝ} (hx : 0 < x) :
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

private lemma m37_hsNormSq_ortho {R : Mat3} (hR : Rᵀ * R = 1) (A : Mat3) :
    hsNormSq (R * A * Rᵀ) = hsNormSq A :=
  m37_hsInner_ortho hR A A

private lemma m37_int_pow_ab (a b : ℝ) (n : ℕ) :
    ∫ x in a..b, x ^ n = (b ^ (n + 1) - a ^ (n + 1)) / ((n : ℝ) + 1) := by
  have hden : ((n : ℝ) + 1) ≠ 0 := by positivity
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := fun x : ℝ => x ^ (n + 1) / ((n : ℝ) + 1))
    (f' := fun x : ℝ => x ^ n)
    (a := a) (b := b)
    (fun x _ => by
      have h := ((hasDerivAt_id x).pow (n + 1)).div_const ((n : ℝ) + 1)
      refine h.congr_deriv ?_
      simp only [Nat.add_sub_cancel, Nat.cast_add, Nat.cast_one, id_eq, mul_one]
      field_simp [hden])
    (Continuous.intervalIntegrable (by fun_prop) _ _)
  rw [hftc]; ring

private lemma m37_int_mu_pow (n : ℕ) :
    ∫ μ in (-1 : ℝ)..1, μ ^ n = (1 - (-1 : ℝ) ^ (n + 1)) / ((n : ℝ) + 1) := by
  rw [m37_int_pow_ab, one_pow]

private lemma m37_int_cos_2pi : ∫ φ in (0 : ℝ)..(2 * Real.pi), Real.cos φ = 0 := by
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := Real.sin) (f' := Real.cos) (a := 0) (b := 2 * Real.pi)
    (fun φ _ => Real.hasDerivAt_sin φ)
    (Continuous.intervalIntegrable (by fun_prop) _ _)
  rw [hftc]; simp [Real.sin_two_pi]

private lemma m37_int_sin_2pi : ∫ φ in (0 : ℝ)..(2 * Real.pi), Real.sin φ = 0 := by
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := -Real.cos) (f' := Real.sin) (a := 0) (b := 2 * Real.pi)
    (fun φ _ => by simpa using (Real.hasDerivAt_cos φ).neg)
    (Continuous.intervalIntegrable Real.continuous_sin _ _)
  rw [hftc]; simp [Real.cos_two_pi]

private lemma m37_int_cos_sq_2pi : ∫ φ in (0 : ℝ)..(2 * Real.pi), (Real.cos φ) ^ 2 = Real.pi := by
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := fun φ => φ / 2 + Real.sin (2 * φ) / 4)
    (f' := fun φ => (Real.cos φ) ^ 2)
    (a := 0) (b := 2 * Real.pi)
    (fun φ _ => by
      have h1 : HasDerivAt (fun x : ℝ => x / 2) (1 / 2) φ := by
        simpa using (hasDerivAt_id φ).div_const (2 : ℝ)
      have h2 : HasDerivAt (fun x : ℝ => Real.sin (2 * x) / 4) (Real.cos (2 * φ) / 2) φ := by
        have h2a := (Real.hasDerivAt_sin (2 * φ)).comp φ
          (by simpa using (hasDerivAt_id φ).const_mul (2 : ℝ))
        refine (h2a.div_const 4).congr_deriv ?_; ring
      refine (h1.add h2).congr_deriv ?_
      rw [Real.cos_two_mul]; ring)
    (Continuous.intervalIntegrable (by fun_prop) _ _)
  rw [hftc]
  have hs : Real.sin (2 * (2 * Real.pi)) = 0 := by
    rw [show 2 * (2 * Real.pi) = (4 : ℕ) * Real.pi by ring]
    exact Real.sin_nat_mul_pi 4
  rw [hs]; simp

private lemma m37_int_sin_sq_2pi : ∫ φ in (0 : ℝ)..(2 * Real.pi), (Real.sin φ) ^ 2 = Real.pi := by
  have h1 : ∫ φ in (0 : ℝ)..(2 * Real.pi), ((Real.sin φ) ^ 2 + (Real.cos φ) ^ 2) = 2 * Real.pi := by
    have heq : (fun φ : ℝ => (Real.sin φ) ^ 2 + (Real.cos φ) ^ 2) = fun _ => (1 : ℝ) := by
      funext φ; exact Real.sin_sq_add_cos_sq φ
    rw [heq, intervalIntegral.integral_const, smul_eq_mul]; ring
  rw [intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
    (Continuous.intervalIntegrable (by fun_prop) _ _), m37_int_cos_sq_2pi] at h1
  linarith

private lemma m37_int_cos_sin_2pi :
    ∫ φ in (0 : ℝ)..(2 * Real.pi), Real.cos φ * Real.sin φ = 0 := by
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := fun φ => (Real.sin φ) ^ 2 / 2)
    (f' := fun φ => Real.cos φ * Real.sin φ)
    (a := 0) (b := 2 * Real.pi)
    (fun φ _ => by
      have h := (((Real.hasDerivAt_sin φ).pow 2).div_const 2)
      refine h.congr_deriv ?_; ring)
    (Continuous.intervalIntegrable (by fun_prop) _ _)
  rw [hftc]; simp [Real.sin_two_pi]

private lemma m37_int_cos_cube_2pi : ∫ φ in (0 : ℝ)..(2 * Real.pi), (Real.cos φ) ^ 3 = 0 := by
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := fun φ => Real.sin φ - (Real.sin φ) ^ 3 / 3)
    (f' := fun φ => (Real.cos φ) ^ 3)
    (a := 0) (b := 2 * Real.pi)
    (fun φ _ => by
      have h1 := Real.hasDerivAt_sin φ
      have h2 := (((Real.hasDerivAt_sin φ).pow 3).div_const 3)
      refine (h1.sub h2).congr_deriv ?_
      simp only [Nat.cast_ofNat, Nat.reduceSub]
      have hs := Real.sin_sq_add_cos_sq φ
      linear_combination -Real.cos φ * hs)
    (Continuous.intervalIntegrable (by fun_prop) _ _)
  rw [hftc]; simp [Real.sin_two_pi]

private lemma m37_int_sin_cube_2pi : ∫ φ in (0 : ℝ)..(2 * Real.pi), (Real.sin φ) ^ 3 = 0 := by
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := fun φ => -Real.cos φ + (Real.cos φ) ^ 3 / 3)
    (f' := fun φ => (Real.sin φ) ^ 3)
    (a := 0) (b := 2 * Real.pi)
    (fun φ _ => by
      have h1 := (Real.hasDerivAt_cos φ).neg
      have h2 := (((Real.hasDerivAt_cos φ).pow 3).div_const 3)
      refine (h1.add h2).congr_deriv ?_
      simp only [Nat.cast_ofNat, Nat.reduceSub]
      have hs := Real.sin_sq_add_cos_sq φ
      linear_combination -Real.sin φ * hs)
    (Continuous.intervalIntegrable (by fun_prop) _ _)
  rw [hftc]; simp [Real.cos_two_pi]

private lemma m37_int_cos_sq_sin_2pi :
    ∫ φ in (0 : ℝ)..(2 * Real.pi), (Real.cos φ) ^ 2 * Real.sin φ = 0 := by
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := fun φ => -(Real.cos φ) ^ 3 / 3)
    (f' := fun φ => (Real.cos φ) ^ 2 * Real.sin φ)
    (a := 0) (b := 2 * Real.pi)
    (fun φ _ => by
      have h := (((Real.hasDerivAt_cos φ).pow 3).neg).div_const 3
      refine h.congr_deriv ?_; ring)
    (Continuous.intervalIntegrable (by fun_prop) _ _)
  rw [hftc]; simp [Real.cos_two_pi]

private lemma m37_int_cos_sin_sq_2pi :
    ∫ φ in (0 : ℝ)..(2 * Real.pi), Real.cos φ * (Real.sin φ) ^ 2 = 0 := by
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := fun φ => (Real.sin φ) ^ 3 / 3)
    (f' := fun φ => Real.cos φ * (Real.sin φ) ^ 2)
    (a := 0) (b := 2 * Real.pi)
    (fun φ _ => by
      have h := ((Real.hasDerivAt_sin φ).pow 3).div_const 3
      refine h.congr_deriv ?_; ring)
    (Continuous.intervalIntegrable (by fun_prop) _ _)
  rw [hftc]; simp [Real.sin_two_pi]

private lemma m37_int_cos_pow4_2pi :
    ∫ φ in (0 : ℝ)..(2 * Real.pi), (Real.cos φ) ^ 4 = (3 / 4 : ℝ) * Real.pi := by
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := fun φ => (3 / 8 : ℝ) * φ + (1 / 4 : ℝ) * Real.sin (2 * φ) + (1 / 32 : ℝ) * Real.sin (4 * φ))
    (f' := fun φ => (Real.cos φ) ^ 4)
    (a := 0) (b := 2 * Real.pi)
    (fun φ _ => by
      have h1 : HasDerivAt (fun x : ℝ => (3 / 8 : ℝ) * x) (3 / 8 : ℝ) φ := by
        simpa using (hasDerivAt_id φ).const_mul (3 / 8 : ℝ)
      have h2 : HasDerivAt (fun x : ℝ => (1 / 4 : ℝ) * Real.sin (2 * x))
          ((1 / 2 : ℝ) * Real.cos (2 * φ)) φ := by
        have ha := (Real.hasDerivAt_sin (2 * φ)).comp φ
          (by simpa using (hasDerivAt_id φ).const_mul (2 : ℝ))
        refine (ha.const_mul (1 / 4 : ℝ)).congr_deriv ?_; ring
      have h3 : HasDerivAt (fun x : ℝ => (1 / 32 : ℝ) * Real.sin (4 * x))
          ((1 / 8 : ℝ) * Real.cos (4 * φ)) φ := by
        have ha := (Real.hasDerivAt_sin (4 * φ)).comp φ
          (by simpa using (hasDerivAt_id φ).const_mul (4 : ℝ))
        refine (ha.const_mul (1 / 32 : ℝ)).congr_deriv ?_; ring
      refine ((h1.add h2).add h3).congr_deriv ?_
      have hc4 : Real.cos (4 * φ) = 2 * (Real.cos (2 * φ)) ^ 2 - 1 := by
        rw [show 4 * φ = 2 * (2 * φ) by ring, Real.cos_two_mul]
      rw [hc4, Real.cos_two_mul]; ring)
    (Continuous.intervalIntegrable (by fun_prop) _ _)
  rw [hftc]
  have hs2 : Real.sin (2 * (2 * Real.pi)) = 0 := by
    rw [show 2 * (2 * Real.pi) = (4 : ℕ) * Real.pi by ring]; exact Real.sin_nat_mul_pi 4
  have hs4 : Real.sin (4 * (2 * Real.pi)) = 0 := by
    rw [show 4 * (2 * Real.pi) = (8 : ℕ) * Real.pi by ring]; exact Real.sin_nat_mul_pi 8
  rw [hs2, hs4]; simp; ring

private lemma m37_int_cos_sq_sin_sq_2pi :
    ∫ φ in (0 : ℝ)..(2 * Real.pi), (Real.cos φ) ^ 2 * (Real.sin φ) ^ 2 = (1 / 4 : ℝ) * Real.pi := by
  have heq : (fun φ : ℝ => (Real.cos φ) ^ 2 * (Real.sin φ) ^ 2) =
      fun φ => (Real.cos φ) ^ 2 - (Real.cos φ) ^ 4 := by
    funext φ; have hs := Real.sin_sq_add_cos_sq φ; nlinarith
  rw [heq, intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
    (Continuous.intervalIntegrable (by fun_prop) _ _), m37_int_cos_sq_2pi, m37_int_cos_pow4_2pi]
  ring

private lemma m37_int_sin_pow4_2pi :
    ∫ φ in (0 : ℝ)..(2 * Real.pi), (Real.sin φ) ^ 4 = (3 / 4 : ℝ) * Real.pi := by
  have heq : (fun φ : ℝ => (Real.sin φ) ^ 4) =
      fun φ => (Real.sin φ) ^ 2 - (Real.cos φ) ^ 2 * (Real.sin φ) ^ 2 := by
    funext φ; have hs := Real.sin_sq_add_cos_sq φ; nlinarith
  rw [heq, intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
    (Continuous.intervalIntegrable (by fun_prop) _ _), m37_int_sin_sq_2pi, m37_int_cos_sq_sin_sq_2pi]
  ring

private lemma m37_int_cos_cube_sin_2pi :
    ∫ φ in (0 : ℝ)..(2 * Real.pi), (Real.cos φ) ^ 3 * Real.sin φ = 0 := by
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := fun φ => -(Real.cos φ) ^ 4 / 4)
    (f' := fun φ => (Real.cos φ) ^ 3 * Real.sin φ)
    (a := 0) (b := 2 * Real.pi)
    (fun φ _ => by
      have h := (((Real.hasDerivAt_cos φ).pow 4).neg).div_const 4
      refine h.congr_deriv ?_; ring)
    (Continuous.intervalIntegrable (by fun_prop) _ _)
  rw [hftc]; simp [Real.cos_two_pi]

private lemma m37_int_cos_sin_cube_2pi :
    ∫ φ in (0 : ℝ)..(2 * Real.pi), Real.cos φ * (Real.sin φ) ^ 3 = 0 := by
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := fun φ => (Real.sin φ) ^ 4 / 4)
    (f' := fun φ => Real.cos φ * (Real.sin φ) ^ 3)
    (a := 0) (b := 2 * Real.pi)
    (fun φ _ => by
      have h := ((Real.hasDerivAt_sin φ).pow 4).div_const 4
      refine h.congr_deriv ?_; ring)
    (Continuous.intervalIntegrable (by fun_prop) _ _)
  rw [hftc]; simp [Real.sin_two_pi]

private lemma m37_int_trig15_2pi (c0 c1 c2 c3 c4 c5 c6 c7 c8 c9 c10 c11 c12 c13 c14 : ℝ) :
    ∫ φ in (0 : ℝ)..(2 * Real.pi),
      (c0 * (1 : ℝ) + c1 * Real.cos φ + c2 * Real.sin φ +
       c3 * (Real.cos φ) ^ 2 + c4 * (Real.sin φ) ^ 2 + c5 * (Real.cos φ * Real.sin φ) +
       c6 * (Real.cos φ) ^ 3 + c7 * (Real.sin φ) ^ 3 +
       c8 * ((Real.cos φ) ^ 2 * Real.sin φ) + c9 * (Real.cos φ * (Real.sin φ) ^ 2) +
       c10 * (Real.cos φ) ^ 4 + c11 * (Real.sin φ) ^ 4 +
       c12 * ((Real.cos φ) ^ 2 * (Real.sin φ) ^ 2) +
       c13 * ((Real.cos φ) ^ 3 * Real.sin φ) + c14 * (Real.cos φ * (Real.sin φ) ^ 3)) =
    Real.pi * (2 * c0 + c3 + c4 + (3 / 4 : ℝ) * c10 + (3 / 4 : ℝ) * c11 + (1 / 4 : ℝ) * c12) := by
  repeat rw [intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
    (Continuous.intervalIntegrable (by fun_prop) _ _)]
  simp_rw [intervalIntegral.integral_const_mul]
  rw [intervalIntegral.integral_const, smul_eq_mul,
    m37_int_cos_2pi, m37_int_sin_2pi, m37_int_cos_sq_2pi, m37_int_sin_sq_2pi,
    m37_int_cos_sin_2pi, m37_int_cos_cube_2pi, m37_int_sin_cube_2pi,
    m37_int_cos_sq_sin_2pi, m37_int_cos_sin_sq_2pi, m37_int_cos_pow4_2pi,
    m37_int_sin_pow4_2pi, m37_int_cos_sq_sin_sq_2pi, m37_int_cos_cube_sin_2pi,
    m37_int_cos_sin_cube_2pi]
  ring

private lemma m37_int_poly4_mu (a0 a1 a2 a3 a4 : ℝ) :
    ∫ μ in (-1 : ℝ)..1, (a0 + a1 * μ + a2 * μ ^ 2 + a3 * μ ^ 3 + a4 * μ ^ 4) =
      2 * a0 + (2 / 3 : ℝ) * a2 + (2 / 5 : ℝ) * a4 := by
  repeat rw [intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
    (Continuous.intervalIntegrable (by fun_prop) _ _)]
  rw [intervalIntegral.integral_const_mul (r := a1),
    intervalIntegral.integral_const_mul (r := a2),
    intervalIntegral.integral_const_mul (r := a3),
    intervalIntegral.integral_const_mul (r := a4),
    intervalIntegral.integral_const, smul_eq_mul]
  have h1 : ∫ μ in (-1 : ℝ)..1, μ = 0 := by
    have := m37_int_mu_pow 1; simpa using this
  have h2 := m37_int_mu_pow 2
  have h3 := m37_int_mu_pow 3
  have h4 := m37_int_mu_pow 4
  rw [h1, h2, h3, h4]; norm_num; ring

private lemma m37_sphUnitVec_sqNorm {μ : ℝ} (hμ : μ ∈ Set.uIcc (-1 : ℝ) 1) (φ : ℝ) :
    vecSqNorm (sphUnitVec μ φ) = 1 := by
  have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by
    simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
  have h1m : 0 ≤ 1 - μ ^ 2 := by nlinarith
  simp only [vecSqNorm, sphUnitVec, Fin.sum_univ_three, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
  have hcs := Real.sin_sq_add_cos_sq φ
  have hsq : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt h1m
  nlinarith [mul_pow (Real.sqrt (1 - μ ^ 2)) (Real.cos φ) 2,
    mul_pow (Real.sqrt (1 - μ ^ 2)) (Real.sin φ) 2]

private lemma m37_sphPoint_eq_smul (ρ μ φ : ℝ) :
    sphPoint ρ μ φ = ρ • sphUnitVec μ φ := by
  ext i; fin_cases i <;> simp [sphPoint, sphUnitVec] <;> ring

private lemma m37_sphPoint_sqNorm (ρ : ℝ) {μ : ℝ} (hμ : μ ∈ Set.uIcc (-1 : ℝ) 1) (φ : ℝ) :
    vecSqNorm (sphPoint ρ μ φ) = ρ ^ 2 := by
  rw [m37_sphPoint_eq_smul]
  have h1 := m37_sphUnitVec_sqNorm hμ φ
  simp only [vecSqNorm, Pi.smul_apply, smul_eq_mul, Fin.sum_univ_three] at h1 ⊢
  nlinarith

private lemma m37_cont_sphUnitVec :
    Continuous (fun p : ℝ × ℝ => sphUnitVec p.1 p.2) := by
  refine continuous_pi fun i => ?_
  fin_cases i
  · change Continuous (fun p : ℝ × ℝ => Real.sqrt (1 - p.1 ^ 2) * Real.cos p.2)
    fun_prop
  · change Continuous (fun p : ℝ × ℝ => Real.sqrt (1 - p.1 ^ 2) * Real.sin p.2)
    fun_prop
  · change Continuous (fun p : ℝ × ℝ => p.1)
    fun_prop

private lemma m37_cont_sphPoint :
    Continuous (fun p : ℝ × ℝ × ℝ => sphPoint p.1 p.2.1 p.2.2) := by
  refine continuous_pi fun i => ?_
  fin_cases i
  · change Continuous (fun p : ℝ × ℝ × ℝ => p.1 * Real.sqrt (1 - p.2.1 ^ 2) * Real.cos p.2.2)
    fun_prop
  · change Continuous (fun p : ℝ × ℝ × ℝ => p.1 * Real.sqrt (1 - p.2.1 ^ 2) * Real.sin p.2.2)
    fun_prop
  · change Continuous (fun p : ℝ × ℝ × ℝ => p.1 * p.2.1)
    fun_prop

private lemma m37_cont_sph_inner {f : Vec3 → ℝ} (hf : Continuous f) (ρ : ℝ) :
    Continuous (fun μ : ℝ => ∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * f (sphPoint ρ μ φ)) := by
  have hjoint : Continuous (fun p : ℝ × ℝ => ρ ^ 2 * f (sphPoint ρ p.1 p.2)) := by
    have hcomp : Continuous (fun p : ℝ × ℝ => sphPoint ρ p.1 p.2) :=
      m37_cont_sphPoint.comp (continuous_const.prodMk (continuous_fst.prodMk continuous_snd))
    exact continuous_const.mul (hf.comp hcomp)
  exact intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' hjoint 0 (2 * Real.pi)

private lemma m37_cont_sph_outer {f : Vec3 → ℝ} (hf : Continuous f) :
    Continuous (fun ρ : ℝ => ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
      ρ ^ 2 * f (sphPoint ρ μ φ)) := by
  have hjoint : Continuous (fun p : ℝ × ℝ =>
      ∫ φ in (0 : ℝ)..(2 * Real.pi), p.1 ^ 2 * f (sphPoint p.1 p.2 φ)) := by
    have h3 : Continuous (fun q : (ℝ × ℝ) × ℝ =>
        q.1.1 ^ 2 * f (sphPoint q.1.1 q.1.2 q.2)) := by
      have hcomp : Continuous (fun q : (ℝ × ℝ) × ℝ => sphPoint q.1.1 q.1.2 q.2) :=
        m37_cont_sphPoint.comp ((continuous_fst.comp continuous_fst).prodMk
          ((continuous_snd.comp continuous_fst).prodMk continuous_snd))
      exact ((continuous_fst.comp continuous_fst).pow 2).mul (hf.comp hcomp)
    exact intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' h3 0 (2 * Real.pi)
  exact intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' hjoint (-1) 1

private lemma m37_ballInt3D_add (R : ℝ) {f g : Vec3 → ℝ} (hf : Continuous f) (hg : Continuous g) :
    ballInt3D R (fun x => f x + g x) = ballInt3D R f + ballInt3D R g := by
  unfold ballInt3D
  have h1 : ∀ ρ μ : ℝ,
      (∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * (f (sphPoint ρ μ φ) + g (sphPoint ρ μ φ))) =
      (∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * f (sphPoint ρ μ φ)) +
      (∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * g (sphPoint ρ μ φ)) := by
    intro ρ μ
    have hpt : (fun φ => ρ ^ 2 * (f (sphPoint ρ μ φ) + g (sphPoint ρ μ φ))) =
        fun φ => ρ ^ 2 * f (sphPoint ρ μ φ) + ρ ^ 2 * g (sphPoint ρ μ φ) := by funext φ; ring
    rw [hpt]
    have hcf : Continuous (fun φ : ℝ => ρ ^ 2 * f (sphPoint ρ μ φ)) :=
      continuous_const.mul (hf.comp (m37_cont_sphPoint.comp
        (continuous_const.prodMk (continuous_const.prodMk continuous_id))))
    have hcg : Continuous (fun φ : ℝ => ρ ^ 2 * g (sphPoint ρ μ φ)) :=
      continuous_const.mul (hg.comp (m37_cont_sphPoint.comp
        (continuous_const.prodMk (continuous_const.prodMk continuous_id))))
    exact intervalIntegral.integral_add (hcf.intervalIntegrable _ _) (hcg.intervalIntegrable _ _)
  simp_rw [h1]
  have h2 : ∀ ρ : ℝ,
      (∫ μ in (-1 : ℝ)..1,
        ((∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * f (sphPoint ρ μ φ)) +
         (∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * g (sphPoint ρ μ φ)))) =
      (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * f (sphPoint ρ μ φ)) +
      (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * g (sphPoint ρ μ φ)) := by
    intro ρ
    exact intervalIntegral.integral_add ((m37_cont_sph_inner hf ρ).intervalIntegrable _ _)
      ((m37_cont_sph_inner hg ρ).intervalIntegrable _ _)
  simp_rw [h2]
  exact intervalIntegral.integral_add ((m37_cont_sph_outer hf).intervalIntegrable _ _)
    ((m37_cont_sph_outer hg).intervalIntegrable _ _)

private lemma m37_ballInt3D_const_mul (R c : ℝ) (f : Vec3 → ℝ) :
    ballInt3D R (fun x => c * f x) = c * ballInt3D R f := by
  unfold ballInt3D
  have h1 : ∀ ρ μ φ : ℝ, ρ ^ 2 * (c * f (sphPoint ρ μ φ)) = c * (ρ ^ 2 * f (sphPoint ρ μ φ)) := by
    intro ρ μ φ; ring
  simp_rw [h1, intervalIntegral.integral_const_mul]

private lemma m37_ballInt3D_const (R c : ℝ) :
    ballInt3D R (fun _ => c) = (4 * Real.pi / 3) * R ^ 3 * c := by
  unfold ballInt3D
  dsimp only
  have h1 : ∀ ρ : ℝ, (∫ _φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * c) = 2 * Real.pi * c * ρ ^ 2 := by
    intro ρ; rw [intervalIntegral.integral_const, smul_eq_mul]; ring
  simp_rw [h1]
  have h2 : ∀ ρ : ℝ, (∫ _μ in (-1 : ℝ)..1, 2 * Real.pi * c * ρ ^ 2) = 4 * Real.pi * c * ρ ^ 2 := by
    intro ρ; rw [intervalIntegral.integral_const, smul_eq_mul]; ring
  simp_rw [h2]
  rw [intervalIntegral.integral_const_mul, m37_int_pow_ab]
  norm_num; ring

private lemma m37_ballInt3D_nonneg {R : ℝ} (hR : 0 ≤ R) {f : Vec3 → ℝ}
    (hf : ∀ x, 0 ≤ f x) : 0 ≤ ballInt3D R f := by
  unfold ballInt3D
  refine intervalIntegral.integral_nonneg hR fun ρ _ => ?_
  refine intervalIntegral.integral_nonneg (by norm_num) fun μ _ => ?_
  refine intervalIntegral.integral_nonneg (by positivity) fun φ _ => ?_
  exact mul_nonneg (sq_nonneg ρ) (hf _)

private lemma m37_ballInt3D_mono {R : ℝ} (hR : 0 ≤ R) {f g : Vec3 → ℝ}
    (hf : Continuous f) (hg : Continuous g) (hle : ∀ x, f x ≤ g x) :
    ballInt3D R f ≤ ballInt3D R g := by
  unfold ballInt3D
  refine intervalIntegral.integral_mono_on hR
    ((m37_cont_sph_outer hf).intervalIntegrable _ _)
    ((m37_cont_sph_outer hg).intervalIntegrable _ _) fun ρ _ => ?_
  refine intervalIntegral.integral_mono_on (by norm_num)
    ((m37_cont_sph_inner hf ρ).intervalIntegrable _ _)
    ((m37_cont_sph_inner hg ρ).intervalIntegrable _ _) fun μ _ => ?_
  have hcf : Continuous (fun φ : ℝ => ρ ^ 2 * f (sphPoint ρ μ φ)) :=
    continuous_const.mul (hf.comp (m37_cont_sphPoint.comp
      (continuous_const.prodMk (continuous_const.prodMk continuous_id))))
  have hcg : Continuous (fun φ : ℝ => ρ ^ 2 * g (sphPoint ρ μ φ)) :=
    continuous_const.mul (hg.comp (m37_cont_sphPoint.comp
      (continuous_const.prodMk (continuous_const.prodMk continuous_id))))
  refine intervalIntegral.integral_mono_on (by positivity)
    (hcf.intervalIntegrable _ _) (hcg.intervalIntegrable _ _) fun φ _ => ?_
  exact mul_le_mul_of_nonneg_left (hle _) (sq_nonneg ρ)

private lemma m37_ballInt3D_homog (R : ℝ) (hR : 0 ≤ R) (k : ℕ) {f : Vec3 → ℝ}
    (h_hom : ∀ (ρ : ℝ), 0 ≤ ρ → ∀ n : Vec3, f (ρ • n) = ρ ^ k * f n) :
    ballInt3D R f = (R ^ (k + 3) / ((k : ℝ) + 3)) * unitSphereInt f := by
  unfold ballInt3D unitSphereInt
  have hcongr : ∀ ρ ∈ Set.uIcc (0 : ℝ) R,
      (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * f (sphPoint ρ μ φ)) =
      ρ ^ (k + 2) * (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), f (sphUnitVec μ φ)) := by
    intro ρ hρ
    have hρ0 : 0 ≤ ρ := (Set.uIcc_of_le hR ▸ hρ).1
    have hpt : ∀ μ φ : ℝ, ρ ^ 2 * f (sphPoint ρ μ φ) = ρ ^ (k + 2) * f (sphUnitVec μ φ) := by
      intro μ φ
      rw [m37_sphPoint_eq_smul, h_hom ρ hρ0 (sphUnitVec μ φ)]
      ring
    simp_rw [hpt, intervalIntegral.integral_const_mul]
  rw [intervalIntegral.integral_congr hcongr, intervalIntegral.integral_mul_const, m37_int_pow_ab]
  have hpow : (0 : ℝ) ^ (k + 2 + 1) = 0 := zero_pow (by omega)
  rw [hpow, sub_zero]
  have hcast : ((k + 2 : ℕ) : ℝ) + 1 = (k : ℝ) + 3 := by push_cast; ring
  rw [hcast]

private lemma m37_unitSphereInt_const (c : ℝ) : unitSphereInt (fun _ => c) = 4 * Real.pi * c := by
  unfold unitSphereInt
  simp_rw [intervalIntegral.integral_const, smul_eq_mul]
  ring

private lemma m37_unitSphereInt_const_mul (c : ℝ) (f : Vec3 → ℝ) :
    unitSphereInt (fun n => c * f n) = c * unitSphereInt f := by
  unfold unitSphereInt
  simp_rw [intervalIntegral.integral_const_mul]

private lemma m37_unitSphereInt_add {f g : Vec3 → ℝ} (hf : Continuous f) (hg : Continuous g) :
    unitSphereInt (fun n => f n + g n) = unitSphereInt f + unitSphereInt g := by
  unfold unitSphereInt
  have hφ : ∀ μ : ℝ,
      (∫ φ in (0 : ℝ)..(2 * Real.pi), (f (sphUnitVec μ φ) + g (sphUnitVec μ φ))) =
      (∫ φ in (0 : ℝ)..(2 * Real.pi), f (sphUnitVec μ φ)) +
      (∫ φ in (0 : ℝ)..(2 * Real.pi), g (sphUnitVec μ φ)) := by
    intro μ
    have hcf : Continuous (fun φ : ℝ => f (sphUnitVec μ φ)) :=
      hf.comp (m37_cont_sphUnitVec.comp (continuous_const.prodMk continuous_id))
    have hcg : Continuous (fun φ : ℝ => g (sphUnitVec μ φ)) :=
      hg.comp (m37_cont_sphUnitVec.comp (continuous_const.prodMk continuous_id))
    exact intervalIntegral.integral_add (hcf.intervalIntegrable _ _) (hcg.intervalIntegrable _ _)
  simp_rw [hφ]
  have hm_f : Continuous (fun μ : ℝ => ∫ φ in (0 : ℝ)..(2 * Real.pi), f (sphUnitVec μ φ)) :=
    intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
      (show Continuous (Function.uncurry fun μ φ => f (sphUnitVec μ φ)) from
        hf.comp m37_cont_sphUnitVec) 0 (2 * Real.pi)
  have hm_g : Continuous (fun μ : ℝ => ∫ φ in (0 : ℝ)..(2 * Real.pi), g (sphUnitVec μ φ)) :=
    intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
      (show Continuous (Function.uncurry fun μ φ => g (sphUnitVec μ φ)) from
        hg.comp m37_cont_sphUnitVec) 0 (2 * Real.pi)
  exact intervalIntegral.integral_add (hm_f.intervalIntegrable _ _) (hm_g.intervalIntegrable _ _)

private lemma m37_cont_vecDot (a : Vec3) : Continuous (fun x : Vec3 => vecDot a x) := by
  have : (fun x : Vec3 => vecDot a x) = fun x => a 0 * x 0 + a 1 * x 1 + a 2 * x 2 := by
    funext x; exact m37_vecDot_expand a x
  rw [this]; fun_prop

private lemma m37_cont_quadForm (M : Mat3) : Continuous (fun x : Vec3 => quadForm x M) := by
  have : (fun x : Vec3 => quadForm x M) =
      fun x =>
        x 0 * M 0 0 * x 0 + x 0 * M 0 1 * x 1 + x 0 * M 0 2 * x 2 +
        (x 1 * M 1 0 * x 0 + x 1 * M 1 1 * x 1 + x 1 * M 1 2 * x 2) +
        (x 2 * M 2 0 * x 0 + x 2 * M 2 1 * x 1 + x 2 * M 2 2 * x 2) := by
    funext x; simp only [quadForm, Fin.sum_univ_three]
  rw [this]; fun_prop

private lemma m37_cont_add {X : Type*} [TopologicalSpace X] {f g : X → ℝ}
    (hf : Continuous f) (hg : Continuous g) : Continuous (fun x => f x + g x) :=
  hf.add hg

private lemma m37_cont_const_mul {X : Type*} [TopologicalSpace X] (c : ℝ) {f : X → ℝ}
    (hf : Continuous f) : Continuous (fun x => c * f x) :=
  continuous_const.mul hf

private lemma m37_vecSqNorm_mulVec_sym {S : Mat3} (hS : Sᵀ = S) (v : Vec3) :
    vecSqNorm (S *ᵥ v) = quadForm v (S * S) := by
  have hdot : dotProduct (S *ᵥ v) (S *ᵥ v) = dotProduct v ((S * S) *ᵥ v) := by
    rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, hS, Matrix.mulVec_mulVec, dotProduct_comm]
  rw [m37_quadForm_eq_vecDot]
  simpa [vecSqNorm, vecDot, dotProduct, sq] using hdot

private lemma m37_vecDot_mulVec_sym {S : Mat3} (hS : Sᵀ = S) (u v : Vec3) :
    vecDot u (S *ᵥ v) = vecDot (S *ᵥ u) v := by
  have hdot : dotProduct u (S *ᵥ v) = dotProduct (S *ᵥ u) v := by
    rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, hS]
  simpa [vecDot, dotProduct] using hdot

private lemma m37_unitSphereInt_coord (i : Fin 3) :
    unitSphereInt (fun n => n i) = 0 := by
  unfold unitSphereInt
  fin_cases i
  · change ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
      Real.sqrt (1 - μ ^ 2) * Real.cos φ = 0
    simp_rw [intervalIntegral.integral_const_mul, m37_int_cos_2pi, mul_zero]
    simp
  · change ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
      Real.sqrt (1 - μ ^ 2) * Real.sin φ = 0
    simp_rw [intervalIntegral.integral_const_mul, m37_int_sin_2pi, mul_zero]
    simp
  · change ∫ μ in (-1 : ℝ)..1, ∫ _φ in (0 : ℝ)..(2 * Real.pi), μ = 0
    simp_rw [intervalIntegral.integral_const, smul_eq_mul]
    rw [intervalIntegral.integral_const_mul]
    have h1 : ∫ μ in (-1 : ℝ)..1, μ = 0 := by simpa using m37_int_mu_pow 1
    rw [h1, mul_zero]

private lemma m37_unitSphereInt_vecDot (v : Vec3) :
    unitSphereInt (fun n => vecDot v n) = 0 := by
  unfold unitSphereInt
  have hpt : ∀ μ φ : ℝ, vecDot v (sphUnitVec μ φ) =
      (v 2 * μ) * (1 : ℝ) + (v 0 * Real.sqrt (1 - μ ^ 2)) * Real.cos φ +
      (v 1 * Real.sqrt (1 - μ ^ 2)) * Real.sin φ := by
    intro μ φ
    simp only [vecDot, sphUnitVec, Fin.sum_univ_three, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
    ring
  simp_rw [hpt]
  have hφ : ∀ μ : ℝ,
      (∫ φ in (0 : ℝ)..(2 * Real.pi),
        ((v 2 * μ) * (1 : ℝ) + (v 0 * Real.sqrt (1 - μ ^ 2)) * Real.cos φ +
          (v 1 * Real.sqrt (1 - μ ^ 2)) * Real.sin φ)) = 2 * Real.pi * v 2 * μ := by
    intro μ
    rw [intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _)]
    simp_rw [intervalIntegral.integral_const_mul]
    rw [intervalIntegral.integral_const, smul_eq_mul, m37_int_cos_2pi, m37_int_sin_2pi]
    ring
  simp_rw [hφ]
  rw [intervalIntegral.integral_const_mul]
  have h1 : ∫ μ in (-1 : ℝ)..1, μ = 0 := by simpa using m37_int_mu_pow 1
  rw [h1, mul_zero]

/-- Exact 2nd-moment unit-sphere integral `∫_{S²} (nᵀ M n) dΩ = (4π/3) tr(M)` for ANY `M : Mat3`. -/
private lemma m37_unitSphereInt_quadForm (M : Mat3) :
    unitSphereInt (fun n => quadForm n M) = (4 * Real.pi / 3) * M.trace := by
  unfold unitSphereInt
  have hcongr : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
      (∫ φ in (0 : ℝ)..(2 * Real.pi), quadForm (sphUnitVec μ φ) M) =
      Real.pi * (M 0 0 + M 1 1) + Real.pi * (2 * M 2 2 - M 0 0 - M 1 1) * μ ^ 2 := by
    intro μ hμ
    have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by
      simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
    have hsq : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith)
    set s := Real.sqrt (1 - μ ^ 2)
    have hpt : ∀ φ : ℝ, quadForm (sphUnitVec μ φ) M =
        (M 2 2 * μ ^ 2) * (1 : ℝ) +
        ((M 0 2 + M 2 0) * s * μ) * Real.cos φ +
        ((M 1 2 + M 2 1) * s * μ) * Real.sin φ +
        (M 0 0 * s ^ 2) * (Real.cos φ) ^ 2 +
        (M 1 1 * s ^ 2) * (Real.sin φ) ^ 2 +
        ((M 0 1 + M 1 0) * s ^ 2) * (Real.cos φ * Real.sin φ) +
        (0 : ℝ) * (Real.cos φ) ^ 3 + (0 : ℝ) * (Real.sin φ) ^ 3 +
        (0 : ℝ) * ((Real.cos φ) ^ 2 * Real.sin φ) + (0 : ℝ) * (Real.cos φ * (Real.sin φ) ^ 2) +
        (0 : ℝ) * (Real.cos φ) ^ 4 + (0 : ℝ) * (Real.sin φ) ^ 4 +
        (0 : ℝ) * ((Real.cos φ) ^ 2 * (Real.sin φ) ^ 2) +
        (0 : ℝ) * ((Real.cos φ) ^ 3 * Real.sin φ) + (0 : ℝ) * (Real.cos φ * (Real.sin φ) ^ 3) := by
      intro φ
      simp only [quadForm, sphUnitVec, Fin.sum_univ_three, Matrix.cons_val_zero,
        Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, s]
      ring
    simp_rw [hpt]
    rw [m37_int_trig15_2pi]
    dsimp [s]; rw [hsq]; ring
  rw [intervalIntegral.integral_congr hcongr]
  have hpoly : (fun μ : ℝ =>
      Real.pi * (M 0 0 + M 1 1) + Real.pi * (2 * M 2 2 - M 0 0 - M 1 1) * μ ^ 2) =
      fun μ => (Real.pi * (M 0 0 + M 1 1)) + 0 * μ +
        (Real.pi * (2 * M 2 2 - M 0 0 - M 1 1)) * μ ^ 2 + 0 * μ ^ 3 + 0 * μ ^ 4 := by
    funext μ; ring
  rw [hpoly, m37_int_poly4_mu, m37_trace_expand]
  ring

/-- Exact 2nd-moment dot-product integral `∫_{S²} (a·n)(b·n) dΩ = (4π/3) (a·b)`. -/
private lemma m37_unitSphereInt_dot_mul_dot (a b : Vec3) :
    unitSphereInt (fun n => vecDot a n * vecDot b n) = (4 * Real.pi / 3) * vecDot a b := by
  have heq : (fun n => vecDot a n * vecDot b n) = fun n => quadForm n (outerProd a b) := by
    funext n
    simp only [vecDot, quadForm, outerProd, Matrix.of_apply, Fin.sum_univ_three]
    ring
  rw [heq, m37_unitSphereInt_quadForm]
  congr 1

/-- Exact 4th-moment unit-sphere integral
`∫_{S²} (nᵀ A n)(nᵀ B n) dΩ = (4π/15) (tr(A) tr(B) + 2 tr(A B))` for symmetric `A, B : Mat3`. -/
private lemma m37_unitSphereInt_quadForm_mul {A B : Mat3} (hA : Aᵀ = A) (hB : Bᵀ = B) :
    unitSphereInt (fun n => quadForm n A * quadForm n B) =
      (4 * Real.pi / 15) * (A.trace * B.trace + 2 * hsInner A B) := by
  obtain ⟨hA10, hA20, hA21⟩ := m37_mat3_sym_entries hA
  obtain ⟨hB10, hB20, hB21⟩ := m37_mat3_sym_entries hB
  unfold unitSphereInt
  have hcongr : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
      (∫ φ in (0 : ℝ)..(2 * Real.pi), quadForm (sphUnitVec μ φ) A * quadForm (sphUnitVec μ φ) B) =
      Real.pi * (
        (3 / 4 : ℝ) * (A 0 0 * B 0 0 + A 1 1 * B 1 1) +
        (1 / 4 : ℝ) * (A 0 0 * B 1 1 + A 1 1 * B 0 0 + 4 * A 0 1 * B 0 1)) +
      0 * μ +
      Real.pi * (
        A 2 2 * (B 0 0 + B 1 1) + B 2 2 * (A 0 0 + A 1 1) +
        4 * (A 0 2 * B 0 2 + A 1 2 * B 1 2) -
        (3 / 2 : ℝ) * (A 0 0 * B 0 0 + A 1 1 * B 1 1) -
        (1 / 2 : ℝ) * (A 0 0 * B 1 1 + A 1 1 * B 0 0 + 4 * A 0 1 * B 0 1)) * μ ^ 2 +
      0 * μ ^ 3 +
      Real.pi * (
        2 * A 2 2 * B 2 2 -
        A 2 2 * (B 0 0 + B 1 1) - B 2 2 * (A 0 0 + A 1 1) -
        4 * (A 0 2 * B 0 2 + A 1 2 * B 1 2) +
        (3 / 4 : ℝ) * (A 0 0 * B 0 0 + A 1 1 * B 1 1) +
        (1 / 4 : ℝ) * (A 0 0 * B 1 1 + A 1 1 * B 0 0 + 4 * A 0 1 * B 0 1)) * μ ^ 4 := by
    intro μ hμ
    have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by
      simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
    have hsq : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith)
    set s := Real.sqrt (1 - μ ^ 2)
    set a0 := A 2 2 * μ ^ 2
    set a1 := 2 * A 0 2 * s * μ
    set a2 := 2 * A 1 2 * s * μ
    set a3 := A 0 0 * s ^ 2
    set a4 := A 1 1 * s ^ 2
    set a5 := 2 * A 0 1 * s ^ 2
    set b0 := B 2 2 * μ ^ 2
    set b1 := 2 * B 0 2 * s * μ
    set b2 := 2 * B 1 2 * s * μ
    set b3 := B 0 0 * s ^ 2
    set b4 := B 1 1 * s ^ 2
    set b5 := 2 * B 0 1 * s ^ 2
    have hpt : ∀ φ : ℝ, quadForm (sphUnitVec μ φ) A * quadForm (sphUnitVec μ φ) B =
        (a0 * b0) * (1 : ℝ) +
        (a0 * b1 + a1 * b0) * Real.cos φ +
        (a0 * b2 + a2 * b0) * Real.sin φ +
        (a0 * b3 + a3 * b0 + a1 * b1) * (Real.cos φ) ^ 2 +
        (a0 * b4 + a4 * b0 + a2 * b2) * (Real.sin φ) ^ 2 +
        (a0 * b5 + a5 * b0 + a1 * b2 + a2 * b1) * (Real.cos φ * Real.sin φ) +
        (a1 * b3 + a3 * b1) * (Real.cos φ) ^ 3 +
        (a2 * b4 + a4 * b2) * (Real.sin φ) ^ 3 +
        (a1 * b5 + a5 * b1 + a2 * b3 + a3 * b2) * ((Real.cos φ) ^ 2 * Real.sin φ) +
        (a1 * b4 + a4 * b1 + a2 * b5 + a5 * b2) * (Real.cos φ * (Real.sin φ) ^ 2) +
        (a3 * b3) * (Real.cos φ) ^ 4 +
        (a4 * b4) * (Real.sin φ) ^ 4 +
        (a3 * b4 + a4 * b3 + a5 * b5) * ((Real.cos φ) ^ 2 * (Real.sin φ) ^ 2) +
        (a3 * b5 + a5 * b3) * ((Real.cos φ) ^ 3 * Real.sin φ) +
        (a4 * b5 + a5 * b4) * (Real.cos φ * (Real.sin φ) ^ 3) := by
      intro φ
      have hqa : quadForm (sphUnitVec μ φ) A =
          a0 + a1 * Real.cos φ + a2 * Real.sin φ + a3 * (Real.cos φ) ^ 2 +
          a4 * (Real.sin φ) ^ 2 + a5 * (Real.cos φ * Real.sin φ) := by
        simp only [quadForm, sphUnitVec, Fin.sum_univ_three, Matrix.cons_val_zero,
          Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons,
          hA10, hA20, hA21, a0, a1, a2, a3, a4, a5, s]
        ring
      have hqb : quadForm (sphUnitVec μ φ) B =
          b0 + b1 * Real.cos φ + b2 * Real.sin φ + b3 * (Real.cos φ) ^ 2 +
          b4 * (Real.sin φ) ^ 2 + b5 * (Real.cos φ * Real.sin φ) := by
        simp only [quadForm, sphUnitVec, Fin.sum_univ_three, Matrix.cons_val_zero,
          Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons,
          hB10, hB20, hB21, b0, b1, b2, b3, b4, b5, s]
        ring
      rw [hqa, hqb]; ring
    simp_rw [hpt]
    rw [m37_int_trig15_2pi]
    simp only [a0, a1, a2, a3, a4, a5, b0, b1, b2, b3, b4, b5]
    have hs4 : s ^ 4 = (1 - μ ^ 2) ^ 2 := by
      calc s ^ 4 = (s ^ 2) ^ 2 := by ring
        _ = (1 - μ ^ 2) ^ 2 := by rw [hsq]
    have hmul : s * μ * (s * μ) = s ^ 2 * μ ^ 2 := by ring
    have hs2' : (s ^ 2) * (s ^ 2) = s ^ 4 := by ring
    linear_combination
      (Real.pi * (4 * A 0 2 * B 0 2 + 4 * A 1 2 * B 1 2) * μ ^ 2 +
        Real.pi * (A 2 2 * (B 0 0 + B 1 1) + B 2 2 * (A 0 0 + A 1 1)) * μ ^ 2) * hsq +
      Real.pi * ((3 / 4 : ℝ) * (A 0 0 * B 0 0 + A 1 1 * B 1 1) +
        (1 / 4 : ℝ) * (A 0 0 * B 1 1 + A 1 1 * B 0 0 + 4 * A 0 1 * B 0 1)) * (hs2'.trans hs4)
  rw [intervalIntegral.integral_congr hcongr, m37_int_poly4_mu, m37_trace_expand, m37_trace_expand,
    m37_hsInner_expand, hA10, hA20, hA21, hB10, hB20, hB21]
  ring

/-- Exact 3D odd-moment integral `∫_{S²} (a·n)(nᵀ M n) dΩ = 0` for ANY `a : Vec3`, `M : Mat3`. -/
private lemma m37_unitSphereInt_dot_mul_quadForm (a : Vec3) (M : Mat3) :
    unitSphereInt (fun n => vecDot a n * quadForm n M) = 0 := by
  unfold unitSphereInt
  have hcongr : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
      (∫ φ in (0 : ℝ)..(2 * Real.pi), vecDot a (sphUnitVec μ φ) * quadForm (sphUnitVec μ φ) M) =
      Real.pi * (a 2 * (M 0 0 + M 1 1) + a 0 * (M 0 2 + M 2 0) + a 1 * (M 1 2 + M 2 1)) * μ +
      Real.pi * (2 * a 2 * M 2 2 - a 2 * (M 0 0 + M 1 1) -
        a 0 * (M 0 2 + M 2 0) - a 1 * (M 1 2 + M 2 1)) * μ ^ 3 := by
    intro μ hμ
    have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by
      simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
    have hsq : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith)
    set s := Real.sqrt (1 - μ ^ 2)
    set c0 := a 2 * μ
    set c1 := a 0 * s
    set c2 := a 1 * s
    set q0 := M 2 2 * μ ^ 2
    set q1 := (M 0 2 + M 2 0) * s * μ
    set q2 := (M 1 2 + M 2 1) * s * μ
    set q3 := M 0 0 * s ^ 2
    set q4 := M 1 1 * s ^ 2
    set q5 := (M 0 1 + M 1 0) * s ^ 2
    have hpt : ∀ φ : ℝ, vecDot a (sphUnitVec μ φ) * quadForm (sphUnitVec μ φ) M =
        (c0 * q0) * (1 : ℝ) +
        (c0 * q1 + c1 * q0) * Real.cos φ +
        (c0 * q2 + c2 * q0) * Real.sin φ +
        (c0 * q3 + c1 * q1) * (Real.cos φ) ^ 2 +
        (c0 * q4 + c2 * q2) * (Real.sin φ) ^ 2 +
        (c0 * q5 + c1 * q2 + c2 * q1) * (Real.cos φ * Real.sin φ) +
        (c1 * q3) * (Real.cos φ) ^ 3 +
        (c2 * q4) * (Real.sin φ) ^ 3 +
        (c1 * q5 + c2 * q3) * ((Real.cos φ) ^ 2 * Real.sin φ) +
        (c1 * q4 + c2 * q5) * (Real.cos φ * (Real.sin φ) ^ 2) +
        (0 : ℝ) * (Real.cos φ) ^ 4 + (0 : ℝ) * (Real.sin φ) ^ 4 +
        (0 : ℝ) * ((Real.cos φ) ^ 2 * (Real.sin φ) ^ 2) +
        (0 : ℝ) * ((Real.cos φ) ^ 3 * Real.sin φ) + (0 : ℝ) * (Real.cos φ * (Real.sin φ) ^ 3) := by
      intro φ
      have hd : vecDot a (sphUnitVec μ φ) = c0 + c1 * Real.cos φ + c2 * Real.sin φ := by
        simp only [vecDot, sphUnitVec, Fin.sum_univ_three, Matrix.cons_val_zero,
          Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons,
          c0, c1, c2, s]; ring
      have hq : quadForm (sphUnitVec μ φ) M =
          q0 + q1 * Real.cos φ + q2 * Real.sin φ + q3 * (Real.cos φ) ^ 2 +
          q4 * (Real.sin φ) ^ 2 + q5 * (Real.cos φ * Real.sin φ) := by
        simp only [quadForm, sphUnitVec, Fin.sum_univ_three, Matrix.cons_val_zero,
          Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons,
          q0, q1, q2, q3, q4, q5, s]; ring
      rw [hd, hq]; ring
    simp_rw [hpt]
    rw [m37_int_trig15_2pi]
    simp only [c0, c1, c2, q0, q1, q2, q3, q4]
    linear_combination
      Real.pi * (a 2 * (M 0 0 + M 1 1) + a 0 * (M 0 2 + M 2 0) + a 1 * (M 1 2 + M 2 1)) * μ * hsq
  rw [intervalIntegral.integral_congr hcongr]
  have hpoly : (fun μ : ℝ =>
      Real.pi * (a 2 * (M 0 0 + M 1 1) + a 0 * (M 0 2 + M 2 0) + a 1 * (M 1 2 + M 2 1)) * μ +
      Real.pi * (2 * a 2 * M 2 2 - a 2 * (M 0 0 + M 1 1) -
        a 0 * (M 0 2 + M 2 0) - a 1 * (M 1 2 + M 2 1)) * μ ^ 3) =
      fun μ => 0 +
        (Real.pi * (a 2 * (M 0 0 + M 1 1) + a 0 * (M 0 2 + M 2 0) + a 1 * (M 1 2 + M 2 1))) * μ +
        0 * μ ^ 2 +
        (Real.pi * (2 * a 2 * M 2 2 - a 2 * (M 0 0 + M 1 1) -
          a 0 * (M 0 2 + M 2 0) - a 1 * (M 1 2 + M 2 1))) * μ ^ 3 +
        0 * μ ^ 4 := by funext μ; ring
  rw [hpoly, m37_int_poly4_mu]
  ring

/-- 3D ball Cauchy–Schwarz inequality `(∫_{B_R} u·v)² ≤ (∫_{B_R} |u|²)(∫_{B_R} |v|²)`. -/
private lemma m37_ballVecInner_sq_le {R : ℝ} (hR : 0 ≤ R) {u v : Vec3 → Vec3}
    (hu : Continuous u) (hv : Continuous v) :
    (ballVecInner R u v) ^ 2 ≤
      ballInt3D R (fun x => vecSqNorm (u x)) * ballInt3D R (fun x => vecSqNorm (v x)) := by
  set a := ballInt3D R (fun x => vecSqNorm (u x))
  set b := ballVecInner R u v
  set c := ballInt3D R (fun x => vecSqNorm (v x))
  have ha : 0 ≤ a := m37_ballInt3D_nonneg hR fun x => by
    rw [m37_vecSqNorm_expand]; positivity
  have hc : 0 ≤ c := m37_ballInt3D_nonneg hR fun x => by
    rw [m37_vecSqNorm_expand]; positivity
  have hcu : Continuous (fun x => vecSqNorm (u x)) := by
    have : (fun x => vecSqNorm (u x)) = fun x => (u x 0) ^ 2 + (u x 1) ^ 2 + (u x 2) ^ 2 := by
      funext x; exact m37_vecSqNorm_expand (u x)
    rw [this]; fun_prop
  have hcv : Continuous (fun x => vecSqNorm (v x)) := by
    have : (fun x => vecSqNorm (v x)) = fun x => (v x 0) ^ 2 + (v x 1) ^ 2 + (v x 2) ^ 2 := by
      funext x; exact m37_vecSqNorm_expand (v x)
    rw [this]; fun_prop
  have hcuv : Continuous (fun x => vecDot (u x) (v x)) := by
    have : (fun x => vecDot (u x) (v x)) =
        fun x => u x 0 * v x 0 + u x 1 * v x 1 + u x 2 * v x 2 := by
      funext x; exact m37_vecDot_expand (u x) (v x)
    rw [this]; fun_prop
  have hquad : ∀ t : ℝ, 0 ≤ t ^ 2 * a + 2 * t * b + c := by
    intro t
    have hnn : 0 ≤ ballInt3D R (fun x => vecSqNorm (t • u x + v x)) :=
      m37_ballInt3D_nonneg hR fun x => by rw [m37_vecSqNorm_expand]; positivity
    have hexp : (fun x => vecSqNorm (t • u x + v x)) =
        fun x => t ^ 2 * vecSqNorm (u x) + ((2 * t) * vecDot (u x) (v x) + vecSqNorm (v x)) := by
      funext x
      simp only [m37_vecSqNorm_expand, m37_vecDot_expand, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
      ring
    rw [hexp, m37_ballInt3D_add R (by fun_prop : Continuous fun x => t ^ 2 * vecSqNorm (u x))
        (by fun_prop : Continuous fun x => (2 * t) * vecDot (u x) (v x) + vecSqNorm (v x)),
      m37_ballInt3D_add R (by fun_prop : Continuous fun x => (2 * t) * vecDot (u x) (v x)) hcv,
      m37_ballInt3D_const_mul, m37_ballInt3D_const_mul] at hnn
    dsimp only [a, b, c, ballVecInner]; linarith
  by_cases ha0 : a = 0
  · have hlin : ∀ t : ℝ, 0 ≤ 2 * t * b + c := fun t => by
      have := hquad t; rw [ha0, mul_zero, zero_add] at this; exact this
    have hb0 : b = 0 := by
      by_contra hne
      have := hlin (-(c + 1) / (2 * b))
      have hsimp : 2 * (-(c + 1) / (2 * b)) * b + c = -1 := by field_simp [hne]; ring
      linarith
    rw [hb0, ha0]; norm_num
  · have hapos : 0 < a := lt_of_le_of_ne ha (Ne.symm ha0)
    have hmin := hquad (-b / a)
    have hcalc : (-b / a) ^ 2 * a + 2 * (-b / a) * b + c = (a * c - b ^ 2) / a := by
      field_simp [ha0]; ring
    rw [hcalc] at hmin
    have hnum : 0 ≤ a * c - b ^ 2 := by
      by_contra hlt
      push Not at hlt
      have : (a * c - b ^ 2) / a < 0 := div_neg_of_neg_of_pos hlt hapos
      linarith
    linarith

-- ============================================================================
-- Theorem 101: Galilean Kinetic-Energy Retention & Poynting-Focusing Barriers
-- ============================================================================

private lemma m37_ballVarEnergy_parallel_axis {R : ℝ} (hR : 0 < R) {u : Vec3 → Vec3}
    (hu : Continuous u) (c : Vec3) :
    ballKineticEnergy R (fun x => u x - c) =
      ballVarEnergy R u + (2 * Real.pi / 3) * R ^ 3 * vecSqNorm (ballMeanVel R u - c) := by
  set m := ballMeanVel R u
  have hcm : Continuous (fun x => u x - m) := hu.sub continuous_const
  have hsq_u : Continuous (fun x => vecSqNorm (u x - m)) := by
    have : (fun x => vecSqNorm (u x - m)) =
        fun x => (u x 0 - m 0) ^ 2 + (u x 1 - m 1) ^ 2 + (u x 2 - m 2) ^ 2 := by
      funext x; exact m37_vecSqNorm_expand (u x - m)
    rw [this]; fun_prop
  have hdot_c : Continuous (fun x => vecDot (u x - m) (m - c)) := by
    have : (fun x => vecDot (u x - m) (m - c)) =
        fun x => (u x 0 - m 0) * (m 0 - c 0) + (u x 1 - m 1) * (m 1 - c 1) +
          (u x 2 - m 2) * (m 2 - c 2) := by
      funext x; exact m37_vecDot_expand (u x - m) (m - c)
    rw [this]; fun_prop
  have hexp : (fun x => vecSqNorm (u x - c)) =
      fun x => vecSqNorm (u x - m) + (2 * vecDot (u x - m) (m - c) + vecSqNorm (m - c)) := by
    funext x
    simp only [m37_vecSqNorm_expand, m37_vecDot_expand, Pi.sub_apply]
    ring
  have hzero_mean : ∀ i : Fin 3, ballInt3D R (fun x => u x i - m i) = 0 := by
    intro i
    have hci : Continuous (fun x => u x i) := (continuous_apply i).comp hu
    have hsub : (fun x => u x i - m i) = fun x => u x i + (-m i) := by funext x; ring
    rw [hsub, m37_ballInt3D_add R hci continuous_const, m37_ballInt3D_const]
    have hRne : R ≠ 0 := ne_of_gt hR
    have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
    dsimp [m, ballMeanVel]
    field_simp [hRne, hpi]; ring
  have hcross : ballInt3D R (fun x => vecDot (u x - m) (m - c)) = 0 := by
    have heq : (fun x => vecDot (u x - m) (m - c)) =
        fun x => (m 0 - c 0) * (u x 0 - m 0) +
          ((m 1 - c 1) * (u x 1 - m 1) + (m 2 - c 2) * (u x 2 - m 2)) := by
      funext x; simp only [m37_vecDot_expand, Pi.sub_apply]; ring
    have hc0 : Continuous (fun x => u x 0 - m 0) := ((continuous_apply 0).comp hu).sub continuous_const
    have hc1 : Continuous (fun x => u x 1 - m 1) := ((continuous_apply 1).comp hu).sub continuous_const
    have hc2 : Continuous (fun x => u x 2 - m 2) := ((continuous_apply 2).comp hu).sub continuous_const
    rw [heq, m37_ballInt3D_add R (by fun_prop : Continuous fun x => (m 0 - c 0) * (u x 0 - m 0))
        (by fun_prop : Continuous fun x =>
          (m 1 - c 1) * (u x 1 - m 1) + (m 2 - c 2) * (u x 2 - m 2)),
      m37_ballInt3D_add R (by fun_prop : Continuous fun x => (m 1 - c 1) * (u x 1 - m 1))
        (by fun_prop : Continuous fun x => (m 2 - c 2) * (u x 2 - m 2)),
      m37_ballInt3D_const_mul, m37_ballInt3D_const_mul, m37_ballInt3D_const_mul,
      hzero_mean 0, hzero_mean 1, hzero_mean 2]
    ring
  unfold ballVarEnergy ballKineticEnergy
  rw [hexp, m37_ballInt3D_add R hsq_u
      (by fun_prop : Continuous fun x => 2 * vecDot (u x - m) (m - c) + vecSqNorm (m - c)),
    m37_ballInt3D_add R (by fun_prop : Continuous fun x => 2 * vecDot (u x - m) (m - c))
      continuous_const,
    m37_ballInt3D_const_mul, hcross, m37_ballInt3D_const]
  ring

private lemma m37_ballMeanVel_add_const {R : ℝ} (hR : 0 < R) {u : Vec3 → Vec3}
    (hu : Continuous u) (c : Vec3) :
    ballMeanVel R (fun x => u x + c) = ballMeanVel R u + c := by
  ext i
  simp only [ballMeanVel, Pi.add_apply]
  have hci : Continuous (fun x => u x i) := (continuous_apply i).comp hu
  rw [m37_ballInt3D_add R hci continuous_const, m37_ballInt3D_const]
  have hRne : R ≠ 0 := ne_of_gt hR
  have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
  field_simp [hRne, hpi]

private lemma m37_ballVarEnergy_galilean_invariant {R : ℝ} (hR : 0 < R) {u : Vec3 → Vec3}
    (hu : Continuous u) (c : Vec3) :
    ballVarEnergy R (fun x => u x + c) = ballVarEnergy R u := by
  unfold ballVarEnergy
  rw [m37_ballMeanVel_add_const hR hu c]
  have heq : (fun x => u x + c - (ballMeanVel R u + c)) = fun x => u x - ballMeanVel R u := by
    funext x; ext i; simp only [Pi.add_apply, Pi.sub_apply]; ring
  rw [heq]

private lemma m37_ballInt3D_lin_sq (R : ℝ) (hR : 0 ≤ R) (S : Mat3) (_hSym : Sᵀ = S) :
    ballInt3D R (fun x => vecSqNorm (S *ᵥ x)) = (4 * Real.pi / 15) * R ^ 5 * hsNormSq S := by
  have hhom : ∀ ρ : ℝ, 0 ≤ ρ → ∀ n : Vec3,
      vecSqNorm (S *ᵥ (ρ • n)) = ρ ^ 2 * vecSqNorm (S *ᵥ n) := by
    intro ρ _ n
    rw [Matrix.mulVec_smul]
    simp only [m37_vecSqNorm_expand, Pi.smul_apply, smul_eq_mul]; ring
  rw [m37_ballInt3D_homog R hR 2 hhom]
  have hquad : (fun n : Vec3 => vecSqNorm (S *ᵥ n)) = fun n => quadForm n (Sᵀ * S) := by
    funext n
    rw [m37_quadForm_eq_vecDot, ← Matrix.mulVec_mulVec]
    have hdot : dotProduct (S *ᵥ n) (S *ᵥ n) = dotProduct n (Sᵀ *ᵥ (S *ᵥ n)) := by
      rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, dotProduct_comm]
    simpa [vecSqNorm, vecDot, dotProduct, sq] using hdot
  rw [hquad, m37_unitSphereInt_quadForm]
  change (R ^ (2 + 3) / ((2 : ℝ) + 3)) * ((4 * Real.pi / 3) * hsNormSq S) = _
  ring

private lemma m37_ballInt3D_lin_vec_zero (R : ℝ) (hR : 0 ≤ R) (S : Mat3) (i : Fin 3) :
    ballInt3D R (fun x => (S *ᵥ x) i) = 0 := by
  have hhom : ∀ ρ : ℝ, 0 ≤ ρ → ∀ n : Vec3, (S *ᵥ (ρ • n)) i = ρ ^ 1 * (S *ᵥ n) i := by
    intro ρ _ n; rw [Matrix.mulVec_smul]; simp
  rw [m37_ballInt3D_homog R hR 1 hhom]
  have hdot : (fun n : Vec3 => (S *ᵥ n) i) = fun n => vecDot (fun j => S i j) n := by
    funext n; simp [Matrix.mulVec, dotProduct, vecDot]
  rw [hdot, m37_unitSphereInt_vecDot, mul_zero]

private lemma thm101_part_a :
    -- (a1) Homogeneous degree-m harmonic velocity exact scaling 2^(2m+3) E_{B_{r/2}} = E_{B_r}
    ((∀ (r : ℝ) (m : ℕ) (u : Vec3 → Vec3), 0 < r →
        (∀ (ρ : ℝ), 0 ≤ ρ → ∀ n : Vec3, u (ρ • n) = (ρ ^ m) • u n) →
        ballKineticEnergy r u =
          (r ^ (2 * m + 3) / (2 * ((2 * m : ℝ) + 3))) * unitSphereInt (fun n => vecSqNorm (u n)) ∧
        (2 : ℝ) ^ (2 * m + 3) * ballKineticEnergy (r / 2) u = ballKineticEnergy r u) ∧
      -- (a2) Orthogonal finite harmonic expansion ceiling: 2^(2m+3) E_{B_{r/2}} ≤ E_{B_r}
      --      (m = 0 gives 1/8 general; m = 1 gives 1/32 at u(0) = 0)
      (∀ (r : ℝ) (m M : ℕ) (modes : ℕ → Vec3 → Vec3), 0 < r →
        (∀ k, Continuous (modes k)) →
        (∀ k (ρ : ℝ), 0 ≤ ρ → ∀ n : Vec3, modes k (ρ • n) = (ρ ^ k) • modes k n) →
        (∀ j k, j ≠ k → unitSphereInt (fun n => vecDot (modes j n) (modes k n)) = 0) →
        let u_harm : Vec3 → Vec3 := fun x => ∑ k ∈ Finset.Icc m M, modes k x
        (2 : ℝ) ^ (2 * m + 3) * ballKineticEnergy (r / 2) u_harm ≤ ballKineticEnergy r u_harm ∧
        (m = 0 → 8 * ballKineticEnergy (r / 2) u_harm ≤ ballKineticEnergy r u_harm) ∧
        (m = 1 → 32 * ballKineticEnergy (r / 2) u_harm ≤ ballKineticEnergy r u_harm)) ∧
      -- (a3) GS-8 Galilean-invariant variance-energy upgrade (ZERO u_harm(0) = 0 gauge fixing!)
      --      Exact mean-value invariance ū_{B_{r/2}} = ū_{B_r} = U₀, exact Galilean invariance
      --      of E^var, exact 1/32 variance ceiling for ALL constant winds U₀, + linear attainment
      (∀ (r : ℝ) (M : ℕ) (U₀ : Vec3) (modes : ℕ → Vec3 → Vec3), 0 < r →
        (∀ k, Continuous (modes k)) →
        (∀ k (ρ : ℝ), 0 ≤ ρ → ∀ n : Vec3, modes k (ρ • n) = (ρ ^ k) • modes k n) →
        (∀ k, 1 ≤ k → ∀ i : Fin 3, unitSphereInt (fun n => modes k n i) = 0) →
        (∀ j k, j ≠ k → unitSphereInt (fun n => vecDot (modes j n) (modes k n)) = 0) →
        let u_tilde : Vec3 → Vec3 := fun x => ∑ k ∈ Finset.Icc 1 M, modes k x
        let u_harm : Vec3 → Vec3 := fun x => U₀ + u_tilde x
        ballMeanVel (r / 2) u_harm = U₀ ∧
        ballMeanVel r u_harm = U₀ ∧
        (∀ c : Vec3, ballVarEnergy r (fun x => u_harm x + c) = ballVarEnergy r u_harm) ∧
        ballKineticEnergy r u_harm = ballVarEnergy r u_harm + (2 * Real.pi / 3) * r ^ 3 * vecSqNorm U₀ ∧
        32 * ballVarEnergy (r / 2) u_harm ≤ ballVarEnergy r u_harm) ∧
      -- (a4) Exact attainment on boosted linear harmonic strain u_harm(x) = U₀ + S x
      (∀ (r : ℝ) (U₀ : Vec3) (S : Mat3), 0 < r → Sᵀ = S →
        let u_lin : Vec3 → Vec3 := fun x => U₀ + S *ᵥ x
        ballMeanVel (r / 2) u_lin = U₀ ∧
        ballMeanVel r u_lin = U₀ ∧
        ballVarEnergy r u_lin = (2 * Real.pi / 15) * r ^ 5 * hsNormSq S ∧
        32 * ballVarEnergy (r / 2) u_lin = ballVarEnergy r u_lin ∧
        (U₀ ≠ 0 → ballVarEnergy r u_lin < ballKineticEnergy r u_lin ∧
          ballKineticEnergy r u_lin < 32 * ballKineticEnergy (r / 2) u_lin))) := by
  have h_hom_sq : ∀ (m : ℕ) (u : Vec3 → Vec3),
      (∀ (ρ : ℝ), 0 ≤ ρ → ∀ n : Vec3, u (ρ • n) = (ρ ^ m) • u n) →
      (∀ (ρ : ℝ), 0 ≤ ρ → ∀ n : Vec3, vecSqNorm (u (ρ • n)) = ρ ^ (2 * m) * vecSqNorm (u n)) := by
    intro m u hu ρ hρ n
    rw [hu ρ hρ n]
    simp only [m37_vecSqNorm_expand, Pi.smul_apply, smul_eq_mul]
    ring
  have h_a1 : ∀ (r : ℝ) (m : ℕ) (u : Vec3 → Vec3), 0 < r →
      (∀ (ρ : ℝ), 0 ≤ ρ → ∀ n : Vec3, u (ρ • n) = (ρ ^ m) • u n) →
      ballKineticEnergy r u =
        (r ^ (2 * m + 3) / (2 * ((2 * m : ℝ) + 3))) * unitSphereInt (fun n => vecSqNorm (u n)) ∧
      (2 : ℝ) ^ (2 * m + 3) * ballKineticEnergy (r / 2) u = ballKineticEnergy r u := by
    intro r m u hr hu
    have hsq := h_hom_sq m u hu
    have hE_r : ballKineticEnergy r u =
        (r ^ (2 * m + 3) / (2 * ((2 * m : ℝ) + 3))) * unitSphereInt (fun n => vecSqNorm (u n)) := by
      unfold ballKineticEnergy
      rw [m37_ballInt3D_homog r (le_of_lt hr) (2 * m) hsq]
      push_cast
      have hden : (2 * (m : ℝ) + 3) ≠ 0 := by positivity
      field_simp [hden]
    have hE_half : ballKineticEnergy (r / 2) u =
        ((r / 2) ^ (2 * m + 3) / (2 * ((2 * m : ℝ) + 3))) *
          unitSphereInt (fun n => vecSqNorm (u n)) := by
      unfold ballKineticEnergy
      rw [m37_ballInt3D_homog (r / 2) (by linarith) (2 * m) hsq]
      push_cast
      have hden : (2 * (m : ℝ) + 3) ≠ 0 := by positivity
      field_simp [hden]
    refine ⟨hE_r, ?_⟩
    rw [hE_r, hE_half, div_pow]
    have h2ne : (2 : ℝ) ^ (2 * m + 3) ≠ 0 := by positivity
    field_simp [h2ne]
  -- Helper: orthogonal finite sum of homogeneous modes
  have h_orth_sum : ∀ (r : ℝ) (S_idx : Finset ℕ) (modes : ℕ → Vec3 → Vec3), 0 < r →
      (∀ k, Continuous (modes k)) →
      (∀ k (ρ : ℝ), 0 ≤ ρ → ∀ n : Vec3, modes k (ρ • n) = (ρ ^ k) • modes k n) →
      (∀ j k, j ≠ k → unitSphereInt (fun n => vecDot (modes j n) (modes k n)) = 0) →
      ballKineticEnergy r (fun x => ∑ k ∈ S_idx, modes k x) =
        ∑ k ∈ S_idx, ballKineticEnergy r (modes k) := by
    intro r S_idx modes hr hcont hhom horth
    induction S_idx using Finset.induction_on with
    | empty =>
      simp only [Finset.sum_empty, ballKineticEnergy]
      have h0 : (fun _ : Vec3 => vecSqNorm (0 : Vec3)) = fun _ => (0 : ℝ) := by
        funext _; simp [m37_vecSqNorm_expand]
      rw [h0, m37_ballInt3D_const]; ring
    | @insert a s ha ih =>
      simp only [Finset.sum_insert ha]
      set g : Vec3 → Vec3 := fun x => ∑ k ∈ s, modes k x
      have hcg : Continuous g := continuous_finsetSum s fun k _ => hcont k
      have hca : Continuous (modes a) := hcont a
      have hsq_a : Continuous (fun x => vecSqNorm (modes a x)) := by
        have : (fun x => vecSqNorm (modes a x)) =
            fun x => (modes a x 0) ^ 2 + (modes a x 1) ^ 2 + (modes a x 2) ^ 2 := by
          funext x; exact m37_vecSqNorm_expand _
        rw [this]; fun_prop
      have hsq_g : Continuous (fun x => vecSqNorm (g x)) := by
        have : (fun x => vecSqNorm (g x)) =
            fun x => (g x 0) ^ 2 + (g x 1) ^ 2 + (g x 2) ^ 2 := by
          funext x; exact m37_vecSqNorm_expand _
        rw [this]; fun_prop
      have hdot_ag : Continuous (fun x => vecDot (modes a x) (g x)) := by
        have : (fun x => vecDot (modes a x) (g x)) =
            fun x => modes a x 0 * g x 0 + modes a x 1 * g x 1 + modes a x 2 * g x 2 := by
          funext x; exact m37_vecDot_expand _ _
        rw [this]; fun_prop
      have hcross : ballInt3D r (fun x => vecDot (modes a x) (g x)) = 0 := by
        have hexp : (fun x => vecDot (modes a x) (g x)) =
            fun x => ∑ k ∈ s, vecDot (modes a x) (modes k x) := by
          funext x
          simp only [g, vecDot, Finset.sum_apply, Finset.mul_sum]
          exact Finset.sum_comm
        rw [hexp]
        have hsum_int : ∀ (t : Finset ℕ), (∀ k ∈ t, k ≠ a) →
            ballInt3D r (fun x => ∑ k ∈ t, vecDot (modes a x) (modes k x)) = 0 := by
          intro t ht
          induction t using Finset.induction_on with
          | empty =>
            simp only [Finset.sum_empty]
            rw [m37_ballInt3D_const]; ring
          | @insert b t' hb iht' =>
            simp only [Finset.sum_insert hb]
            have hcb : Continuous (fun x => vecDot (modes a x) (modes b x)) := by
              have : (fun x => vecDot (modes a x) (modes b x)) =
                  fun x => modes a x 0 * modes b x 0 + modes a x 1 * modes b x 1 +
                    modes a x 2 * modes b x 2 := by
                funext x; exact m37_vecDot_expand _ _
              rw [this]; fun_prop
            have hct' : Continuous (fun x => ∑ k ∈ t', vecDot (modes a x) (modes k x)) :=
              continuous_finsetSum t' fun k _ => by
                have : (fun x => vecDot (modes a x) (modes k x)) =
                    fun x => modes a x 0 * modes k x 0 + modes a x 1 * modes k x 1 +
                      modes a x 2 * modes k x 2 := by
                  funext x; exact m37_vecDot_expand _ _
                rw [this]; fun_prop
            rw [m37_ballInt3D_add r hcb hct',
              iht' (fun k hk => ht k (Finset.mem_insert_of_mem hk)), add_zero]
            have hhom_ab : ∀ (ρ : ℝ), 0 ≤ ρ → ∀ n : Vec3,
                vecDot (modes a (ρ • n)) (modes b (ρ • n)) =
                  ρ ^ (a + b) * vecDot (modes a n) (modes b n) := by
              intro ρ hρ n
              rw [hhom a ρ hρ n, hhom b ρ hρ n]
              simp only [m37_vecDot_expand, Pi.smul_apply, smul_eq_mul, pow_add]; ring
            rw [m37_ballInt3D_homog r (le_of_lt hr) (a + b) hhom_ab,
              horth a b (Ne.symm (ht b (Finset.mem_insert_self b t'))), mul_zero]
        exact hsum_int s fun k hk hka => ha (hka ▸ hk)
      have hexp : (fun x => vecSqNorm (modes a x + g x)) =
          fun x => vecSqNorm (modes a x) + (2 * vecDot (modes a x) (g x) + vecSqNorm (g x)) := by
        funext x
        simp only [m37_vecSqNorm_expand, m37_vecDot_expand, Pi.add_apply]; ring
      change ballKineticEnergy r (fun x => modes a x + g x) = _
      unfold ballKineticEnergy
      rw [hexp, m37_ballInt3D_add r hsq_a
          (by fun_prop : Continuous fun x => 2 * vecDot (modes a x) (g x) + vecSqNorm (g x)),
        m37_ballInt3D_add r (by fun_prop : Continuous fun x => 2 * vecDot (modes a x) (g x)) hsq_g,
        m37_ballInt3D_const_mul, hcross]
      change (1 / 2 : ℝ) * (ballInt3D r (fun x => vecSqNorm (modes a x)) +
        (2 * 0 + ballInt3D r (fun x => vecSqNorm (g x)))) =
        ballKineticEnergy r (modes a) + ∑ k ∈ s, ballKineticEnergy r (modes k)
      rw [← ih]; unfold ballKineticEnergy; ring
  have h_a2 : ∀ (r : ℝ) (m M : ℕ) (modes : ℕ → Vec3 → Vec3), 0 < r →
      (∀ k, Continuous (modes k)) →
      (∀ k (ρ : ℝ), 0 ≤ ρ → ∀ n : Vec3, modes k (ρ • n) = (ρ ^ k) • modes k n) →
      (∀ j k, j ≠ k → unitSphereInt (fun n => vecDot (modes j n) (modes k n)) = 0) →
      let u_harm : Vec3 → Vec3 := fun x => ∑ k ∈ Finset.Icc m M, modes k x
      (2 : ℝ) ^ (2 * m + 3) * ballKineticEnergy (r / 2) u_harm ≤ ballKineticEnergy r u_harm ∧
      (m = 0 → 8 * ballKineticEnergy (r / 2) u_harm ≤ ballKineticEnergy r u_harm) ∧
      (m = 1 → 32 * ballKineticEnergy (r / 2) u_harm ≤ ballKineticEnergy r u_harm) := by
    intro r m M modes hr hcont hhom horth
    dsimp only
    have hmain : (2 : ℝ) ^ (2 * m + 3) *
        ballKineticEnergy (r / 2) (fun x => ∑ k ∈ Finset.Icc m M, modes k x) ≤
        ballKineticEnergy r (fun x => ∑ k ∈ Finset.Icc m M, modes k x) := by
      rw [h_orth_sum (r / 2) _ modes (by linarith) hcont hhom horth,
        h_orth_sum r _ modes hr hcont hhom horth, Finset.mul_sum]
      refine Finset.sum_le_sum fun k hk => ?_
      have hmk : m ≤ k := (Finset.mem_Icc.mp hk).1
      have hEk : (2 : ℝ) ^ (2 * k + 3) * ballKineticEnergy (r / 2) (modes k) =
          ballKineticEnergy r (modes k) := (h_a1 r k (modes k) hr (hhom k)).2
      have hnn : 0 ≤ ballKineticEnergy (r / 2) (modes k) := by
        unfold ballKineticEnergy
        have := m37_ballInt3D_nonneg (R := r / 2) (f := fun x => vecSqNorm (modes k x))
          (by linarith) (fun x => by rw [m37_vecSqNorm_expand]; positivity)
        linarith
      have hpow : (2 : ℝ) ^ (2 * m + 3) ≤ (2 : ℝ) ^ (2 * k + 3) :=
        pow_le_pow_right₀ (by norm_num) (by omega)
      rw [← hEk]
      exact mul_le_mul_of_nonneg_right hpow hnn
    refine ⟨hmain, ?_, ?_⟩
    · intro hm; subst hm; norm_num at hmain; exact hmain
    · intro hm; subst hm; norm_num at hmain; exact hmain
  refine ⟨h_a1, h_a2, ?_, ?_⟩
  · -- (a3) GS-8 Galilean-invariant variance-energy upgrade
    intro r M U₀ modes hr hcont hhom hmean0 horth
    dsimp only
    set u_tilde : Vec3 → Vec3 := fun x => ∑ k ∈ Finset.Icc 1 M, modes k x
    have hct : Continuous u_tilde := continuous_finsetSum _ fun k _ => hcont k
    have hmean_tilde : ∀ R : ℝ, 0 < R → ballMeanVel R u_tilde = 0 := by
      intro R hR
      ext i
      simp only [ballMeanVel, Pi.zero_apply]
      have hsum : ∀ (t : Finset ℕ), (∀ k ∈ t, 1 ≤ k) →
          ballInt3D R (fun x => ∑ k ∈ t, modes k x i) = 0 := by
        intro t ht
        induction t using Finset.induction_on with
        | empty => simp only [Finset.sum_empty]; rw [m37_ballInt3D_const]; ring
        | @insert a s ha ihs =>
          simp only [Finset.sum_insert ha]
          have hca : Continuous (fun x => modes a x i) := (continuous_apply i).comp (hcont a)
          have hcs : Continuous (fun x => ∑ k ∈ s, modes k x i) :=
            continuous_finsetSum s fun k _ => (continuous_apply i).comp (hcont k)
          rw [m37_ballInt3D_add R hca hcs,
            ihs (fun k hk => ht k (Finset.mem_insert_of_mem hk)), add_zero]
          have hhom_i : ∀ (ρ : ℝ), 0 ≤ ρ → ∀ n : Vec3, modes a (ρ • n) i = ρ ^ a * modes a n i := by
            intro ρ hρ n; rw [hhom a ρ hρ n]; simp
          rw [m37_ballInt3D_homog R (le_of_lt hR) a hhom_i,
            hmean0 a (ht a (Finset.mem_insert_self a s)) i, mul_zero]
      have heq : (fun x => u_tilde x i) = fun x => ∑ k ∈ Finset.Icc 1 M, modes k x i := by
        funext x; simp [u_tilde]
      rw [heq, hsum (Finset.Icc 1 M) (fun k hk => (Finset.mem_Icc.mp hk).1), mul_zero]
    have hm_half : ballMeanVel (r / 2) (fun x => U₀ + u_tilde x) = U₀ := by
      have hcomm : (fun x => U₀ + u_tilde x) = fun x => u_tilde x + U₀ := by
        funext x; exact add_comm _ _
      rw [hcomm, m37_ballMeanVel_add_const (by linarith) hct U₀, hmean_tilde (r / 2) (by linarith),
        zero_add]
    have hm_full : ballMeanVel r (fun x => U₀ + u_tilde x) = U₀ := by
      have hcomm : (fun x => U₀ + u_tilde x) = fun x => u_tilde x + U₀ := by
        funext x; exact add_comm _ _
      rw [hcomm, m37_ballMeanVel_add_const hr hct U₀, hmean_tilde r hr, zero_add]
    have hvar_eq : ∀ R : ℝ, 0 < R → ballMeanVel R (fun x => U₀ + u_tilde x) = U₀ →
        ballVarEnergy R (fun x => U₀ + u_tilde x) = ballKineticEnergy R u_tilde := by
      intro R _ hme
      unfold ballVarEnergy
      rw [hme]
      have : (fun x => U₀ + u_tilde x - U₀) = u_tilde := by
        funext x; ext i; simp
      rw [this]
    have hcu : Continuous (fun x => U₀ + u_tilde x) := continuous_const.add hct
    refine ⟨hm_half, hm_full, fun c => m37_ballVarEnergy_galilean_invariant hr hcu c, ?_, ?_⟩
    · have hpa := m37_ballVarEnergy_parallel_axis hr hcu (0 : Vec3)
      simp only [sub_zero] at hpa
      rw [hm_full] at hpa
      exact hpa
    · rw [hvar_eq (r / 2) (by linarith) hm_half, hvar_eq r hr hm_full]
      exact (h_a2 r 1 M modes hr hcont hhom horth).2.2 rfl
  · -- (a4) Exact attainment on boosted linear harmonic strain u_lin(x) = U₀ + S x
    intro r U₀ S hr hSym
    dsimp only
    have hcS : Continuous (fun x : Vec3 => S *ᵥ x) := by
      refine continuous_pi fun i => ?_
      have heq : (fun x : Vec3 => (S *ᵥ x) i) =
          fun x => S i 0 * x 0 + S i 1 * x 1 + S i 2 * x 2 := by
        funext x; simp [Matrix.mulVec, dotProduct, Fin.sum_univ_three]
      rw [heq]; fun_prop
    have hmS : ∀ R : ℝ, 0 < R → ballMeanVel R (fun x => S *ᵥ x) = 0 := by
      intro R hR; ext i
      simp only [ballMeanVel, Pi.zero_apply]
      rw [m37_ballInt3D_lin_vec_zero R (le_of_lt hR) S i, mul_zero]
    have hm_half : ballMeanVel (r / 2) (fun x => U₀ + S *ᵥ x) = U₀ := by
      have hc : (fun x => U₀ + S *ᵥ x) = fun x => S *ᵥ x + U₀ := by funext x; exact add_comm _ _
      rw [hc, m37_ballMeanVel_add_const (by linarith) hcS U₀, hmS (r / 2) (by linarith), zero_add]
    have hm_full : ballMeanVel r (fun x => U₀ + S *ᵥ x) = U₀ := by
      have hc : (fun x => U₀ + S *ᵥ x) = fun x => S *ᵥ x + U₀ := by funext x; exact add_comm _ _
      rw [hc, m37_ballMeanVel_add_const hr hcS U₀, hmS r hr, zero_add]
    have hvar_R : ∀ R : ℝ, 0 < R → ballMeanVel R (fun x => U₀ + S *ᵥ x) = U₀ →
        ballVarEnergy R (fun x => U₀ + S *ᵥ x) = (2 * Real.pi / 15) * R ^ 5 * hsNormSq S := by
      intro R hR hme
      unfold ballVarEnergy ballKineticEnergy
      rw [hme]
      have : (fun x => U₀ + S *ᵥ x - U₀) = fun x => S *ᵥ x := by funext x; ext i; simp
      rw [this, m37_ballInt3D_lin_sq R (le_of_lt hR) S hSym]
      ring
    have hvar_r := hvar_R r hr hm_full
    have hvar_h := hvar_R (r / 2) (by linarith) hm_half
    refine ⟨hm_half, hm_full, hvar_r, ?_, ?_⟩
    · rw [hvar_r, hvar_h]; ring
    · intro hU0
      have hU2 : 0 < vecSqNorm U₀ := by
        have hnn : 0 ≤ vecSqNorm U₀ := by rw [m37_vecSqNorm_expand]; positivity
        rcases lt_or_eq_of_le hnn with hpos | h0
        · exact hpos
        · exfalso; apply hU0
          rw [m37_vecSqNorm_expand] at h0
          have h00 : U₀ 0 = 0 := by nlinarith [sq_nonneg (U₀ 0), sq_nonneg (U₀ 1), sq_nonneg (U₀ 2)]
          have h01 : U₀ 1 = 0 := by nlinarith [sq_nonneg (U₀ 0), sq_nonneg (U₀ 1), sq_nonneg (U₀ 2)]
          have h02 : U₀ 2 = 0 := by nlinarith [sq_nonneg (U₀ 0), sq_nonneg (U₀ 1), sq_nonneg (U₀ 2)]
          ext i; fin_cases i <;> simp [h00, h01, h02]
      have hcu : Continuous (fun x => U₀ + S *ᵥ x) := continuous_const.add hcS
      have hpa_r := m37_ballVarEnergy_parallel_axis hr hcu 0
      have hpa_h := m37_ballVarEnergy_parallel_axis (by linarith : 0 < r / 2) hcu 0
      simp only [sub_zero] at hpa_r hpa_h
      rw [hm_full] at hpa_r
      rw [hm_half] at hpa_h
      have hterm : 0 < (2 * Real.pi / 3) * r ^ 3 * vecSqNorm U₀ := by positivity
      constructor
      · linarith
      · have h32 : 32 * ballVarEnergy (r / 2) (fun x => U₀ + S *ᵥ x) =
            ballVarEnergy r (fun x => U₀ + S *ᵥ x) := by rw [hvar_r, hvar_h]; ring
        have hwind : 32 * ((2 * Real.pi / 3) * (r / 2) ^ 3 * vecSqNorm U₀) =
            4 * ((2 * Real.pi / 3) * r ^ 3 * vecSqNorm U₀) := by ring
        nlinarith

/-- Elementary FTC change of variables `∫_a^b g(f(x)) f'(x) dx = ∫_{f(a)}^{f(b)} g(u) du`. -/
private lemma m37_integral_comp_mul_deriv {a b : ℝ} {f f' g : ℝ → ℝ}
    (hf : ∀ x ∈ Set.uIcc a b, HasDerivAt f (f' x) x)
    (hf' : ContinuousOn f' (Set.uIcc a b)) (hg : Continuous g) :
    (∫ x in a..b, g (f x) * f' x) = ∫ u in f a..f b, g u := by
  let G : ℝ → ℝ := fun u => ∫ t in f a..u, g t
  have hG : ∀ u, HasDerivAt G (g u) u := fun u =>
    intervalIntegral.integral_hasDerivAt_right (hg.intervalIntegrable _ _)
      (hg.stronglyMeasurableAtFilter _ _) hg.continuousAt
  have hcomp : ∀ x ∈ Set.uIcc a b, HasDerivAt (fun s => G (f s)) (g (f x) * f' x) x :=
    fun x hx => (hG (f x)).comp x (hf x hx)
  have hf_cont : ContinuousOn f (Set.uIcc a b) := fun x hx => (hf x hx).continuousAt.continuousWithinAt
  have hint : IntervalIntegrable (fun x => g (f x) * f' x) MeasureTheory.volume a b :=
    ((hg.comp_continuousOn hf_cont).mul hf').intervalIntegrable
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt hcomp hint
  rw [hftc]
  simp only [G, intervalIntegral.integral_same, sub_zero]

/-- Elementary Leibniz rule (differentiation under a fixed-limit interval integral)
via uniform continuity of the partial derivative on a compact rectangle + MVT. -/
private lemma m37_hasDerivAt_intervalIntegral {a b r : ℝ} (hab : a ≤ b)
    {F F' : ℝ → ℝ → ℝ}
    (hF_cont : ∀ x, Continuous (fun t => F x t))
    (hF'_cont : Continuous (fun p : ℝ × ℝ => F' p.1 p.2))
    (hdiff : ∀ x t, HasDerivAt (fun s => F s t) (F' x t) x) :
    HasDerivAt (fun x => ∫ t in a..b, F x t) (∫ t in a..b, F' r t) r := by
  rw [hasDerivAt_iff_tendsto_slope_zero, Metric.tendsto_nhdsWithin_nhds]
  intro ε hε
  have hcp : IsCompact ((Set.Icc (r - 1) (r + 1)) ×ˢ (Set.Icc a b)) :=
    isCompact_Icc.prod isCompact_Icc
  have huc : UniformContinuousOn (fun p : ℝ × ℝ => F' p.1 p.2)
      ((Set.Icc (r - 1) (r + 1)) ×ˢ (Set.Icc a b)) :=
    hcp.uniformContinuousOn_of_continuous hF'_cont.continuousOn
  rw [Metric.uniformContinuousOn_iff] at huc
  have hε' : 0 < ε / (b - a + 1) := div_pos hε (by linarith)
  obtain ⟨δ, hδpos, hδ⟩ := huc (ε / (b - a + 1)) hε'
  refine ⟨min 1 δ, lt_min zero_lt_one hδpos, fun h hh hdist => ?_⟩
  have hhne : h ≠ 0 := hh
  have habs_h : |h| < min 1 δ := by simpa [Real.dist_eq] using hdist
  have h1 : |h| < 1 := lt_of_lt_of_le habs_h (min_le_left _ _)
  have h2 : |h| < δ := lt_of_lt_of_le habs_h (min_le_right _ _)
  have hpt_bd : ∀ t ∈ Set.Icc a b,
      |h⁻¹ * (F (r + h) t - F r t) - F' r t| ≤ ε / (b - a + 1) := by
    intro t ht
    have hF'_s : Continuous (fun s : ℝ => F' s t) :=
      hF'_cont.comp (continuous_id.prodMk continuous_const)
    have hftc : ∫ s in r..(r + h), F' s t = F (r + h) t - F r t :=
      intervalIntegral.integral_eq_sub_of_hasDerivAt (fun s _ => hdiff s t)
        (hF'_s.intervalIntegrable _ _)
    have hconst : ∫ _ in r..(r + h), F' r t = h * F' r t := by
      rw [intervalIntegral.integral_const, smul_eq_mul]; ring
    have hsub_int : h⁻¹ * (F (r + h) t - F r t) - F' r t =
        h⁻¹ * ∫ s in r..(r + h), (F' s t - F' r t) := by
      rw [intervalIntegral.integral_sub (hF'_s.intervalIntegrable _ _) intervalIntegrable_const,
        hftc, hconst]
      field_simp [hhne]
    rw [hsub_int, abs_mul, abs_inv]
    have hnorm_s := intervalIntegral.norm_integral_le_of_norm_le_const (a := r) (b := r + h)
      (C := ε / (b - a + 1)) (f := fun s => F' s t - F' r t) (fun s hs => by
        have hs_mem : s ∈ Set.uIcc r (r + h) := Set.uIoc_subset_uIcc hs
        rw [Set.mem_uIcc] at hs_mem
        have hs_dist : |s - r| ≤ |h| := by
          rcases hs_mem with ⟨hlo, hhi⟩ | ⟨hlo, hhi⟩
          · rw [abs_of_nonneg (by linarith)]
            exact le_trans (by linarith) (le_abs_self h)
          · rw [abs_of_nonpos (by linarith)]
            exact le_trans (by linarith) (neg_le_abs h)
        have hs_in : s ∈ Set.Icc (r - 1) (r + 1) := by
          have hlt1 : |s - r| < 1 := lt_of_le_of_lt hs_dist h1
          exact ⟨by linarith [(abs_lt.mp hlt1).1], by linarith [(abs_lt.mp hlt1).2]⟩
        have hdist_p : dist (s, t) (r, t) < δ := by
          rw [Prod.dist_eq, dist_self, Real.dist_eq]
          exact max_lt (lt_of_le_of_lt hs_dist h2) hδpos
        have hclose := hδ (s, t) ⟨hs_in, ht⟩ (r, t) ⟨⟨by linarith, by linarith⟩, ht⟩ hdist_p
        simpa [Real.norm_eq_abs, Real.dist_eq] using le_of_lt hclose)
    rw [Real.norm_eq_abs, show r + h - r = h by ring] at hnorm_s
    have hmul_le := mul_le_mul_of_nonneg_left hnorm_s (inv_nonneg.mpr (abs_nonneg h))
    have hcancel : |h|⁻¹ * (ε / (b - a + 1) * |h|) = ε / (b - a + 1) := by
      have habs_ne : |h| ≠ 0 := abs_ne_zero.mpr hhne
      field_simp [habs_ne]
    linarith
  have hF'_t : Continuous (fun t : ℝ => F' r t) :=
    hF'_cont.comp (continuous_const.prodMk continuous_id)
  have heq : h⁻¹ • ((∫ t in a..b, F (r + h) t) - ∫ t in a..b, F r t) - ∫ t in a..b, F' r t =
      ∫ t in a..b, (h⁻¹ * (F (r + h) t - F r t) - F' r t) := by
    rw [smul_eq_mul, ← intervalIntegral.integral_sub ((hF_cont (r + h)).intervalIntegrable _ _)
        ((hF_cont r).intervalIntegrable _ _),
      ← intervalIntegral.integral_const_mul,
      ← intervalIntegral.integral_sub
        ((by have := hF_cont (r + h); have := hF_cont r; fun_prop :
            Continuous fun t => h⁻¹ * (F (r + h) t - F r t)).intervalIntegrable _ _)
        (hF'_t.intervalIntegrable _ _)]
  rw [Real.dist_eq, heq]
  have hnorm := intervalIntegral.norm_integral_le_of_norm_le_const (a := a) (b := b)
    (C := ε / (b - a + 1))
    (f := fun t => h⁻¹ * (F (r + h) t - F r t) - F' r t)
    (fun t ht => by
      have ht' : t ∈ Set.Icc a b := by
        rw [Set.uIoc_of_le hab] at ht; exact ⟨le_of_lt ht.1, ht.2⟩
      simpa [Real.norm_eq_abs] using hpt_bd t ht')
  rw [Real.norm_eq_abs, abs_of_nonneg (by linarith : 0 ≤ b - a)] at hnorm
  have hlt_eps : (ε / (b - a + 1)) * (b - a) < ε := by
    have hden : 0 < b - a + 1 := by linarith
    rw [div_mul_eq_mul_div, div_lt_iff₀ hden]
    nlinarith
  exact lt_of_le_of_lt hnorm hlt_eps

-- Helper for Theorem 101(b): trig substitution E_tube(r; F) = r³ ∫_0^{π/2} cos²θ sin θ F(r sin θ) dθ
private lemma m37_tubeBallEnergy_eq_trig {r : ℝ} (hr : 0 < r) {F : ℝ → ℝ} (hF : Continuous F) :
    tubeBallEnergy r F =
      r ^ 3 * ∫ θ in (0 : ℝ)..(Real.pi / 2),
        (Real.cos θ) ^ 2 * Real.sin θ * F (r * Real.sin θ) := by
  unfold tubeBallEnergy
  have hsub := m37_integral_comp_mul_deriv
    (a := (0 : ℝ)) (b := Real.pi / 2)
    (f := fun θ => r * Real.sin θ)
    (f' := fun θ => r * Real.cos θ)
    (g := fun s => Real.sqrt (r ^ 2 - s ^ 2) * s * F s)
    (fun θ _ => by simpa using (Real.hasDerivAt_sin θ).const_mul r)
    (Continuous.continuousOn (by fun_prop))
    (by fun_prop)
  simp only [Real.sin_zero, mul_zero, Real.sin_pi_div_two, mul_one] at hsub
  rw [← hsub, ← intervalIntegral.integral_const_mul]
  refine intervalIntegral.integral_congr fun θ hθ => ?_
  have hθ' : 0 ≤ θ ∧ θ ≤ Real.pi / 2 := by
    simpa [Set.uIcc_of_le (le_of_lt Real.pi_div_two_pos)] using hθ
  have hcos_nn : 0 ≤ Real.cos θ := Real.cos_nonneg_of_mem_Icc ⟨by linarith [Real.pi_pos], hθ'.2⟩
  have hsq : r ^ 2 - (r * Real.sin θ) ^ 2 = (r * Real.cos θ) ^ 2 := by
    have hs := Real.sin_sq_add_cos_sq θ; nlinarith
  rw [hsq, Real.sqrt_sq (mul_nonneg (le_of_lt hr) hcos_nn)]
  ring

private lemma thm101_part_b :
    -- (b1) Exact pointwise chord inequality & strict 1D tube ceiling E_tube(r/2) < (1/2) E_tube(r)
    ((∀ (r s : ℝ), 0 < r → 0 < s → s ≤ r / 2 →
        Real.sqrt ((r / 2) ^ 2 - s ^ 2) < (1 / 2 : ℝ) * Real.sqrt (r ^ 2 - s ^ 2)) ∧
      (∀ (r : ℝ) (F : ℝ → ℝ), 0 < r → Continuous F → (∀ s, 0 ≤ F s) →
        0 < tubeBallEnergy r F →
        tubeBallEnergy (r / 2) F < (1 / 2 : ℝ) * tubeBallEnergy r F) ∧
      -- (b2) Referee-A-corrected HasDerivAt radial derivative:
      --      pointwise d/dr (2 √(r² - s²) / r) = 2 s² / (r² √(r² - s²))  AND
      --      global HasDerivAt (fun ρ => (2/ρ) E_tube(ρ; F)) (2 r ∫_0^{π/2} sin³θ F(r sin θ) dθ) r > 0
      (∀ (r s : ℝ), 0 ≤ s → s < r →
        HasDerivAt (fun ρ : ℝ => 2 * Real.sqrt (ρ ^ 2 - s ^ 2) / ρ)
          (2 * s ^ 2 / (r ^ 2 * Real.sqrt (r ^ 2 - s ^ 2))) r) ∧
      (∀ (r : ℝ) (F F' : ℝ → ℝ), 0 < r → Continuous F → Continuous F' →
        (∀ x, HasDerivAt F (F' x) x) → (∀ s, 0 ≤ F s) → 0 < tubeBallEnergy r F →
        HasDerivAt (fun ρ : ℝ => (2 / ρ) * tubeBallEnergy ρ F)
          (2 * r * ∫ θ in (0 : ℝ)..(Real.pi / 2), (Real.sin θ) ^ 3 * F (r * Real.sin θ)) r ∧
        0 < 2 * r * ∫ θ in (0 : ℝ)..(Real.pi / 2), (Real.sin θ) ^ 3 * F (r * Real.sin θ)) ∧
      -- (b3) Strict planar-sheet ceiling E_sheet(r/2; G) < (1/4) E_sheet(r; G)
      (∀ (r : ℝ) (G : ℝ → ℝ), 0 < r → Continuous G → (∀ z, 0 ≤ G z) →
        0 < sheetBallEnergy r G →
        sheetBallEnergy (r / 2) G < (1 / 4 : ℝ) * sheetBallEnergy r G) ∧
      -- (b4) GS-8 exact Galilean invariance of e·∇u = 0 under u ↦ u - c
      (∀ (u : Vec3 → Vec3) (e c x : Vec3),
        (∀ i : Fin 3, HasDerivAt (fun t : ℝ => u (x + t • e) i) 0 0) →
        (∀ i : Fin 3, HasDerivAt (fun t : ℝ => (u (x + t • e) - c) i) 0 0))) := by
  have h_chord : ∀ (r s : ℝ), 0 < r → 0 < s → s ≤ r / 2 →
      Real.sqrt ((r / 2) ^ 2 - s ^ 2) < (1 / 2 : ℝ) * Real.sqrt (r ^ 2 - s ^ 2) := by
    intro r s hr hs hle
    have h1 : (r / 2) ^ 2 - s ^ 2 < (r ^ 2 - s ^ 2) / 4 := by nlinarith
    have hnn1 : 0 ≤ (r / 2) ^ 2 - s ^ 2 := by nlinarith
    have hsq := Real.sqrt_lt_sqrt hnn1 h1
    rw [Real.sqrt_div (by nlinarith), show (4 : ℝ) = 2 ^ 2 by norm_num,
      Real.sqrt_sq (by norm_num)] at hsq
    linarith
  refine ⟨h_chord, ?_, ?_, ?_, ?_, ?_⟩
  · -- (b1) Strict tube ceiling E_tube(r/2; F) < (1/2) E_tube(r; F)
    intro r F hr hF hFnn hEpos
    unfold tubeBallEnergy at hEpos ⊢
    have hsplit := intervalIntegral.integral_add_adjacent_intervals
      (μ := MeasureTheory.volume)
      (a := (0 : ℝ)) (b := r / 2) (c := r)
      (f := fun s => Real.sqrt (r ^ 2 - s ^ 2) * s * F s)
      (Continuous.intervalIntegrable (by fun_prop) _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _)
    rw [← hsplit]
    have h_inner_le :
        (∫ s in (0 : ℝ)..(r / 2), Real.sqrt ((r / 2) ^ 2 - s ^ 2) * s * F s) ≤
        ∫ s in (0 : ℝ)..(r / 2), ((1 / 2 : ℝ) * Real.sqrt (r ^ 2 - s ^ 2) * s * F s) := by
      refine intervalIntegral.integral_mono_on (by linarith)
        (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _) fun s hs => ?_
      have hle_sqrt : Real.sqrt ((r / 2) ^ 2 - s ^ 2) ≤ (1 / 2 : ℝ) * Real.sqrt (r ^ 2 - s ^ 2) := by
        have h1 : (r / 2) ^ 2 - s ^ 2 ≤ (r ^ 2 - s ^ 2) / 4 := by nlinarith [hs.1, hs.2]
        have hsq := Real.sqrt_le_sqrt h1
        rw [Real.sqrt_div (by nlinarith [hs.1, hs.2]), show (4 : ℝ) = 2 ^ 2 by norm_num,
          Real.sqrt_sq (by norm_num)] at hsq
        linarith
      have hsf : 0 ≤ s * F s := mul_nonneg hs.1 (hFnn s)
      nlinarith
    have h_outer_nn : 0 ≤ ∫ s in (r / 2)..r, Real.sqrt (r ^ 2 - s ^ 2) * s * F s := by
      refine intervalIntegral.integral_nonneg (by linarith) fun s hs => ?_
      exact mul_nonneg (mul_nonneg (Real.sqrt_nonneg _) (by linarith [hs.1])) (hFnn s)
    -- Strict positivity of E(r) yields some s₀ ∈ (0, r) with F(s₀) > 0
    have hex : ∃ s₀ ∈ Set.Ioo (0 : ℝ) r, 0 < F s₀ := by
      by_contra hall
      push Not at hall
      have hzero : ∫ s in (0 : ℝ)..r, Real.sqrt (r ^ 2 - s ^ 2) * s * F s = 0 := by
        have hpt : ∀ s ∈ Set.Icc (0 : ℝ) r, Real.sqrt (r ^ 2 - s ^ 2) * s * F s = 0 := by
          intro s hs
          by_cases h0 : s = 0
          · subst h0; ring
          · by_cases hr' : s = r
            · subst hr'; simp
            · have hs_in : s ∈ Set.Ioo (0 : ℝ) r :=
                ⟨lt_of_le_of_ne hs.1 (Ne.symm h0), lt_of_le_of_ne hs.2 hr'⟩
              have hle0 := hall s hs_in
              have hge0 := hFnn s
              have hF0 : F s = 0 := le_antisymm hle0 hge0
              rw [hF0]; ring
        have hcongr : ∀ s ∈ Set.uIcc (0 : ℝ) r, Real.sqrt (r ^ 2 - s ^ 2) * s * F s = 0 := by
          intro s hs; exact hpt s (Set.uIcc_of_le (le_of_lt hr) ▸ hs)
        rw [intervalIntegral.integral_congr hcongr, intervalIntegral.integral_zero]
      linarith
    obtain ⟨s₀, ⟨hs0_pos, hs0_lt⟩, hFs0⟩ := hex
    by_cases hmid : s₀ < r / 2
    · -- Strict drop on [0, r/2]
      have hdiff_pos : 0 < ∫ s in (0 : ℝ)..(r / 2),
          (((1 / 2 : ℝ) * Real.sqrt (r ^ 2 - s ^ 2) - Real.sqrt ((r / 2) ^ 2 - s ^ 2)) * s * F s) := by
        refine intervalIntegral.integral_pos (by linarith)
          (Continuous.continuousOn (by fun_prop))
          (fun s hs => by
            have hle_sq : Real.sqrt ((r / 2) ^ 2 - s ^ 2) ≤
                (1 / 2 : ℝ) * Real.sqrt (r ^ 2 - s ^ 2) := by
              have h1 : (r / 2) ^ 2 - s ^ 2 ≤ (r ^ 2 - s ^ 2) / 4 := by nlinarith [hs.1, hs.2]
              have hsq := Real.sqrt_le_sqrt h1
              rw [Real.sqrt_div (by nlinarith [hs.1, hs.2]), show (4 : ℝ) = 2 ^ 2 by norm_num,
                Real.sqrt_sq (by norm_num)] at hsq
              linarith
            exact mul_nonneg (mul_nonneg (by linarith) (le_of_lt hs.1)) (hFnn s))
          ⟨s₀, ⟨le_of_lt hs0_pos, le_of_lt hmid⟩, by
            have hstrict := h_chord r s₀ hr hs0_pos (le_of_lt hmid)
            exact mul_pos (mul_pos (by linarith) hs0_pos) hFs0⟩
      have hsub : (∫ s in (0 : ℝ)..(r / 2),
          (((1 / 2 : ℝ) * Real.sqrt (r ^ 2 - s ^ 2) - Real.sqrt ((r / 2) ^ 2 - s ^ 2)) * s * F s)) =
          (1 / 2 : ℝ) * (∫ s in (0 : ℝ)..(r / 2), Real.sqrt (r ^ 2 - s ^ 2) * s * F s) -
          (∫ s in (0 : ℝ)..(r / 2), Real.sqrt ((r / 2) ^ 2 - s ^ 2) * s * F s) := by
        have hpt : (fun s => (((1 / 2 : ℝ) * Real.sqrt (r ^ 2 - s ^ 2) -
            Real.sqrt ((r / 2) ^ 2 - s ^ 2)) * s * F s)) =
            fun s => (1 / 2 : ℝ) * (Real.sqrt (r ^ 2 - s ^ 2) * s * F s) -
              (Real.sqrt ((r / 2) ^ 2 - s ^ 2) * s * F s) := by funext s; ring
        rw [hpt, intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _), intervalIntegral.integral_const_mul]
      linarith
    · -- Strict positive tail on [r/2, r]
      push Not at hmid
      have h_outer_pos : 0 < ∫ s in (r / 2)..r, Real.sqrt (r ^ 2 - s ^ 2) * s * F s := by
        refine intervalIntegral.integral_pos (by linarith)
          (Continuous.continuousOn (by fun_prop))
          (fun s hs => mul_nonneg (mul_nonneg (Real.sqrt_nonneg _) (by linarith [hs.1])) (hFnn s))
          ⟨s₀, ⟨hmid, le_of_lt hs0_lt⟩, by
            have hsq : 0 < Real.sqrt (r ^ 2 - s₀ ^ 2) := Real.sqrt_pos.mpr (by nlinarith)
            exact mul_pos (mul_pos hsq hs0_pos) hFs0⟩
      have h_inner_eq : (∫ s in (0 : ℝ)..(r / 2), (1 / 2 : ℝ) * Real.sqrt (r ^ 2 - s ^ 2) * s * F s) =
          (1 / 2 : ℝ) * ∫ s in (0 : ℝ)..(r / 2), Real.sqrt (r ^ 2 - s ^ 2) * s * F s := by
        rw [← intervalIntegral.integral_const_mul]
        refine intervalIntegral.integral_congr fun s _ => by ring
      linarith
  · -- (b2a) Exact pointwise chord derivative d/dr (2 √(r² - s²) / r) = 2 s² / (r² √(r² - s²))
    intro r s hs hsr
    have hpos : 0 < r ^ 2 - s ^ 2 := by nlinarith
    have hrpos : 0 < r := by linarith
    have hrne : r ≠ 0 := ne_of_gt hrpos
    have hsqne : Real.sqrt (r ^ 2 - s ^ 2) ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hpos)
    have h1 : HasDerivAt (fun ρ : ℝ => ρ ^ 2 - s ^ 2) (2 * r) r := by
      simpa using ((hasDerivAt_id r).pow 2).sub_const (s ^ 2)
    have h2 : HasDerivAt (fun ρ : ℝ => Real.sqrt (ρ ^ 2 - s ^ 2))
        ((2 * r) / (2 * Real.sqrt (r ^ 2 - s ^ 2))) r := by
      have hs' := (m37_hasDerivAt_sqrt_pos hpos).comp r h1
      refine hs'.congr_deriv ?_; ring
    have h3 := (h2.const_mul (2 : ℝ)).div (hasDerivAt_id r) hrne
    refine h3.congr_deriv ?_
    simp only [id_eq]
    have hsq2 : Real.sqrt (r ^ 2 - s ^ 2) ^ 2 = r ^ 2 - s ^ 2 := Real.sq_sqrt (le_of_lt hpos)
    field_simp [hrne, hsqne]
    nlinarith [hsq2]
  · -- (b2b) Global HasDerivAt of (2/r) E_tube(r; F) via smooth trig integral + IBP in θ
    intro r F F' hr hF hF' hdF hFnn hEpos
    have hE_trig : ∀ ρ : ℝ, 0 < ρ →
        (2 / ρ) * tubeBallEnergy ρ F =
          2 * ρ ^ 2 * ∫ θ in (0 : ℝ)..(Real.pi / 2),
            (Real.cos θ) ^ 2 * Real.sin θ * F (ρ * Real.sin θ) := by
      intro ρ hρ
      rw [m37_tubeBallEnergy_eq_trig hρ hF]
      have hρne : ρ ≠ 0 := ne_of_gt hρ
      field_simp [hρne]
    have h_ev : (fun ρ : ℝ => (2 / ρ) * tubeBallEnergy ρ F) =ᶠ[nhds r]
        (fun ρ : ℝ => 2 * ρ ^ 2 * ∫ θ in (0 : ℝ)..(Real.pi / 2),
          (Real.cos θ) ^ 2 * Real.sin θ * F (ρ * Real.sin θ)) := by
      filter_upwards [lt_mem_nhds hr] with ρ hρ
      exact hE_trig ρ hρ
    -- Differentiate I(ρ) = ∫_0^{π/2} cos²θ sin θ F(ρ sin θ) dθ under the integral sign
    set I : ℝ → ℝ := fun ρ =>
      ∫ θ in (0 : ℝ)..(Real.pi / 2), (Real.cos θ) ^ 2 * Real.sin θ * F (ρ * Real.sin θ)
    set I' : ℝ :=
      ∫ θ in (0 : ℝ)..(Real.pi / 2), (Real.cos θ) ^ 2 * (Real.sin θ) ^ 2 * F' (r * Real.sin θ)
    have hI_deriv : HasDerivAt I I' r :=
      m37_hasDerivAt_intervalIntegral
        (F := fun ρ θ => (Real.cos θ) ^ 2 * Real.sin θ * F (ρ * Real.sin θ))
        (F' := fun ρ θ => (Real.cos θ) ^ 2 * (Real.sin θ) ^ 2 * F' (ρ * Real.sin θ))
        (le_of_lt Real.pi_div_two_pos)
        (fun ρ => by fun_prop) (by fun_prop) fun ρ θ => by
          have hd1 : HasDerivAt (fun x : ℝ => x * Real.sin θ) (Real.sin θ) ρ := by
            simpa using (hasDerivAt_id ρ).mul_const (Real.sin θ)
          have hd2 := (hdF (ρ * Real.sin θ)).comp ρ hd1
          refine (hd2.const_mul ((Real.cos θ) ^ 2 * Real.sin θ)).congr_deriv ?_; ring
    -- Product rule on 2 ρ² * I(ρ)
    have hprod : HasDerivAt (fun ρ => 2 * ρ ^ 2 * I ρ)
        (4 * r * I r + 2 * r ^ 2 * I') r := by
      have h1 : HasDerivAt (fun ρ : ℝ => 2 * ρ ^ 2) (4 * r) r := by
        have := ((hasDerivAt_id r).pow 2).const_mul (2 : ℝ)
        refine this.congr_deriv ?_; simp only [id_eq, Nat.cast_ofNat, Nat.reduceSub]; ring
      exact h1.mul hI_deriv
    -- Exact IBP in θ on [0, π/2]: d/dθ [cos θ sin²θ F(r sin θ)]
    have hibp : 2 * r ^ 2 * I' =
        2 * r * (∫ θ in (0 : ℝ)..(Real.pi / 2), (Real.sin θ) ^ 3 * F (r * Real.sin θ)) -
        4 * r * I r := by
      have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
        (f := fun θ => Real.cos θ * (Real.sin θ) ^ 2 * F (r * Real.sin θ))
        (f' := fun θ =>
          (-(Real.sin θ) ^ 3 + 2 * (Real.cos θ) ^ 2 * Real.sin θ) * F (r * Real.sin θ) +
          r * (Real.cos θ) ^ 2 * (Real.sin θ) ^ 2 * F' (r * Real.sin θ))
        (a := (0 : ℝ)) (b := Real.pi / 2)
        (fun θ _ => by
          have ha : HasDerivAt (fun t => Real.cos t * (Real.sin t) ^ 2)
              (-(Real.sin θ) ^ 3 + 2 * (Real.cos θ) ^ 2 * Real.sin θ) θ := by
            have h := (Real.hasDerivAt_cos θ).mul ((Real.hasDerivAt_sin θ).pow 2)
            refine h.congr_deriv ?_; simp only [Pi.pow_apply, Nat.cast_ofNat, Nat.reduceSub]; ring
          have hb : HasDerivAt (fun t => F (r * Real.sin t))
              (F' (r * Real.sin θ) * (r * Real.cos θ)) θ := by
            have h := (hdF (r * Real.sin θ)).comp θ ((Real.hasDerivAt_sin θ).const_mul r)
            exact h
          refine (ha.mul hb).congr_deriv ?_; ring)
        (Continuous.intervalIntegrable (by fun_prop) _ _)
      have hftc0 : (∫ θ in (0 : ℝ)..(Real.pi / 2),
          ((-(Real.sin θ) ^ 3 + 2 * (Real.cos θ) ^ 2 * Real.sin θ) * F (r * Real.sin θ) +
            r * (Real.cos θ) ^ 2 * (Real.sin θ) ^ 2 * F' (r * Real.sin θ))) = 0 := by
        rw [hftc]; simp [Real.cos_pi_div_two, Real.sin_zero]
      have hsplit : (∫ θ in (0 : ℝ)..(Real.pi / 2),
          ((-(Real.sin θ) ^ 3 + 2 * (Real.cos θ) ^ 2 * Real.sin θ) * F (r * Real.sin θ) +
            r * (Real.cos θ) ^ 2 * (Real.sin θ) ^ 2 * F' (r * Real.sin θ))) =
          -(∫ θ in (0 : ℝ)..(Real.pi / 2), (Real.sin θ) ^ 3 * F (r * Real.sin θ)) +
          2 * I r + r * I' := by
        rw [intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _)]
        have h1 : (fun θ => (-(Real.sin θ) ^ 3 + 2 * (Real.cos θ) ^ 2 * Real.sin θ) *
              F (r * Real.sin θ)) =
            fun θ => -((Real.sin θ) ^ 3 * F (r * Real.sin θ)) +
              2 * ((Real.cos θ) ^ 2 * Real.sin θ * F (r * Real.sin θ)) := by funext θ; ring
        have h2 : (fun θ => r * (Real.cos θ) ^ 2 * (Real.sin θ) ^ 2 * F' (r * Real.sin θ)) =
            fun θ => r * ((Real.cos θ) ^ 2 * (Real.sin θ) ^ 2 * F' (r * Real.sin θ)) := by
          funext θ; ring
        rw [h1, h2, intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
            (Continuous.intervalIntegrable (by fun_prop) _ _),
          intervalIntegral.integral_neg, intervalIntegral.integral_const_mul,
          intervalIntegral.integral_const_mul]
      rw [hsplit] at hftc0
      nlinarith
    have hderiv_final : HasDerivAt (fun ρ : ℝ => (2 / ρ) * tubeBallEnergy ρ F)
        (2 * r * ∫ θ in (0 : ℝ)..(Real.pi / 2), (Real.sin θ) ^ 3 * F (r * Real.sin θ)) r := by
      refine (hprod.congr_of_eventuallyEq h_ev).congr_deriv ?_
      linarith
    -- Strict positivity of the derivative
    have hpos_int : 0 < ∫ θ in (0 : ℝ)..(Real.pi / 2), (Real.sin θ) ^ 3 * F (r * Real.sin θ) := by
      have hE_eq := m37_tubeBallEnergy_eq_trig hr hF
      rw [hE_eq] at hEpos
      have hex : ∃ θ₀ ∈ Set.Ioo (0 : ℝ) (Real.pi / 2), 0 < F (r * Real.sin θ₀) := by
        by_contra hall
        push Not at hall
        have hzero : ∫ θ in (0 : ℝ)..(Real.pi / 2),
            (Real.cos θ) ^ 2 * Real.sin θ * F (r * Real.sin θ) = 0 := by
          have hcongr : ∀ θ ∈ Set.uIcc (0 : ℝ) (Real.pi / 2),
              (Real.cos θ) ^ 2 * Real.sin θ * F (r * Real.sin θ) = 0 := by
            intro θ hθ
            have hθ' : 0 ≤ θ ∧ θ ≤ Real.pi / 2 := by
              simpa [Set.uIcc_of_le (le_of_lt Real.pi_div_two_pos)] using hθ
            by_cases h0 : θ = 0
            · subst h0; simp
            · by_cases hp : θ = Real.pi / 2
              · subst hp; simp
              · have hF0 : F (r * Real.sin θ) = 0 := le_antisymm
                  (hall θ ⟨lt_of_le_of_ne hθ'.1 (Ne.symm h0), lt_of_le_of_ne hθ'.2 hp⟩)
                  (hFnn _)
                rw [hF0]; ring
          rw [intervalIntegral.integral_congr hcongr, intervalIntegral.integral_zero]
        rw [hzero, mul_zero] at hEpos; linarith
      obtain ⟨θ₀, ⟨h0, hp⟩, hFθ0⟩ := hex
      refine intervalIntegral.integral_pos Real.pi_div_two_pos
        (Continuous.continuousOn (by fun_prop))
        (fun θ hθ => mul_nonneg (pow_nonneg
          (Real.sin_nonneg_of_mem_Icc ⟨le_of_lt hθ.1, by linarith [hθ.2, Real.pi_pos]⟩) 3) (hFnn _))
        ⟨θ₀, ⟨le_of_lt h0, le_of_lt hp⟩, mul_pos (pow_pos (Real.sin_pos_of_pos_of_lt_pi h0
          (by linarith [Real.pi_pos])) 3) hFθ0⟩
    exact ⟨hderiv_final, mul_pos (by linarith) hpos_int⟩
  · -- (b3) Strict planar-sheet ceiling E_sheet(r/2; G) < (1/4) E_sheet(r; G)
    intro r G hr hG hGnn hEpos
    unfold sheetBallEnergy at hEpos ⊢
    have hpi : 0 < Real.pi / 2 := by positivity
    have hIpos : 0 < ∫ z in (-r)..r, (r ^ 2 - z ^ 2) * G z := by nlinarith
    have hsp1 := intervalIntegral.integral_add_adjacent_intervals
      (μ := MeasureTheory.volume)
      (a := -r) (b := -(r / 2)) (c := r / 2)
      (f := fun z => (r ^ 2 - z ^ 2) * G z)
      (Continuous.intervalIntegrable (by fun_prop) _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _)
    have hsp2 := intervalIntegral.integral_add_adjacent_intervals
      (μ := MeasureTheory.volume)
      (a := -r) (b := r / 2) (c := r)
      (f := fun z => (r ^ 2 - z ^ 2) * G z)
      (Continuous.intervalIntegrable (by fun_prop) _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _)
    have hleft_nn : 0 ≤ ∫ z in (-r)..(-(r / 2)), (r ^ 2 - z ^ 2) * G z :=
      intervalIntegral.integral_nonneg (by linarith) fun z hz =>
        mul_nonneg (by nlinarith [hz.1, hz.2]) (hGnn z)
    have hright_nn : 0 ≤ ∫ z in (r / 2)..r, (r ^ 2 - z ^ 2) * G z :=
      intervalIntegral.integral_nonneg (by linarith) fun z hz =>
        mul_nonneg (by nlinarith [hz.1, hz.2]) (hGnn z)
    have hmid_le : (∫ z in (-(r / 2))..(r / 2), ((r / 2) ^ 2 - z ^ 2) * G z) ≤
        (1 / 4 : ℝ) * ∫ z in (-(r / 2))..(r / 2), (r ^ 2 - z ^ 2) * G z := by
      rw [← intervalIntegral.integral_const_mul]
      refine intervalIntegral.integral_mono_on (by linarith)
        (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _) fun z _ => by
          have h1 : (r / 2) ^ 2 - z ^ 2 ≤ (1 / 4 : ℝ) * (r ^ 2 - z ^ 2) := by
            nlinarith [sq_nonneg z]
          nlinarith [hGnn z]
    -- Find z₀ ∈ (-r, r) with G(z₀) > 0; by continuity, find z₁ ≠ 0 in (-r, r) with G(z₁) > 0
    have hex : ∃ z₁ ∈ Set.Ioo (-r) r, z₁ ≠ 0 ∧ 0 < G z₁ := by
      have hex0 : ∃ z₀ ∈ Set.Ioo (-r) r, 0 < G z₀ := by
        by_contra hall; push Not at hall
        have hzero : ∫ z in (-r)..r, (r ^ 2 - z ^ 2) * G z = 0 := by
          have hcongr : ∀ z ∈ Set.uIcc (-r) r, (r ^ 2 - z ^ 2) * G z = 0 := by
            intro z hz
            have hz' : -r ≤ z ∧ z ≤ r := by
              simpa [Set.uIcc_of_le (by linarith : -r ≤ r)] using hz
            by_cases h1 : z = -r
            · subst h1; ring
            · by_cases h2 : z = r
              · subst h2; ring
              · have hG0 : G z = 0 := le_antisymm
                  (hall z ⟨lt_of_le_of_ne hz'.1 (Ne.symm h1), lt_of_le_of_ne hz'.2 h2⟩)
                  (hGnn z)
                rw [hG0]; ring
          rw [intervalIntegral.integral_congr hcongr, intervalIntegral.integral_zero]
        linarith
      obtain ⟨z₀, ⟨h1, h2⟩, hGz0⟩ := hex0
      by_cases hz0 : z₀ = 0
      · subst hz0
        have hnhds : ∀ᶠ z in nhds (0 : ℝ), 0 < G z :=
          hG.continuousAt.eventually (lt_mem_nhds hGz0)
        rw [Metric.eventually_nhds_iff] at hnhds
        obtain ⟨δ, hδ, hGδ⟩ := hnhds
        set z₁ := min (r / 2) (δ / 2)
        have hz1_pos : 0 < z₁ := lt_min (by linarith) (by linarith)
        have hz1_lt : z₁ < r := lt_of_le_of_lt (min_le_left _ _) (by linarith)
        have hz1_dist : dist z₁ 0 < δ := by
          rw [Real.dist_eq, sub_zero, abs_of_pos hz1_pos]
          exact lt_of_le_of_lt (min_le_right _ _) (by linarith)
        exact ⟨z₁, ⟨by linarith, hz1_lt⟩, ne_of_gt hz1_pos, hGδ hz1_dist⟩
      · exact ⟨z₀, ⟨h1, h2⟩, hz0, hGz0⟩
    obtain ⟨z₁, ⟨hz1_gt, hz1_lt⟩, hz1_ne, hGz1⟩ := hex
    have hstrict_int : (∫ z in (-(r / 2))..(r / 2), ((r / 2) ^ 2 - z ^ 2) * G z) <
        (1 / 4 : ℝ) * ∫ z in (-r)..r, (r ^ 2 - z ^ 2) * G z := by
      by_cases hL : z₁ ≤ -(r / 2)
      · have hLpos : 0 < ∫ z in (-r)..(-(r / 2)), (r ^ 2 - z ^ 2) * G z :=
          intervalIntegral.integral_pos (by linarith)
            (Continuous.continuousOn (by fun_prop))
            (fun z hz => mul_nonneg (by nlinarith [hz.1, hz.2]) (hGnn z))
            ⟨z₁, ⟨le_of_lt hz1_gt, hL⟩, mul_pos (by nlinarith) hGz1⟩
        linarith
      · push Not at hL
        by_cases hR : r / 2 < z₁
        · have hRpos : 0 < ∫ z in (r / 2)..r, (r ^ 2 - z ^ 2) * G z :=
            intervalIntegral.integral_pos (by linarith)
              (Continuous.continuousOn (by fun_prop))
              (fun z hz => mul_nonneg (by nlinarith [hz.1, hz.2]) (hGnn z))
              ⟨z₁, ⟨le_of_lt hR, le_of_lt hz1_lt⟩, mul_pos (by nlinarith) hGz1⟩
          linarith
        · push Not at hR
          have hdiff_pos : 0 < ∫ z in (-(r / 2))..(r / 2), ((3 / 4 : ℝ) * z ^ 2 * G z) :=
            intervalIntegral.integral_pos (by linarith)
              (Continuous.continuousOn (by fun_prop))
              (fun z _ => mul_nonneg (by positivity) (hGnn z))
              ⟨z₁, ⟨le_of_lt hL, hR⟩, mul_pos (mul_pos (by norm_num) (sq_pos_of_ne_zero hz1_ne)) hGz1⟩
          have hgap : (∫ z in (-(r / 2))..(r / 2), ((3 / 4 : ℝ) * z ^ 2 * G z)) =
              (1 / 4 : ℝ) * (∫ z in (-(r / 2))..(r / 2), (r ^ 2 - z ^ 2) * G z) -
              (∫ z in (-(r / 2))..(r / 2), ((r / 2) ^ 2 - z ^ 2) * G z) := by
            have hpt : (fun z => (3 / 4 : ℝ) * z ^ 2 * G z) =
                fun z => (1 / 4 : ℝ) * ((r ^ 2 - z ^ 2) * G z) - ((r / 2) ^ 2 - z ^ 2) * G z := by
              funext z; ring
            rw [hpt, intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
              (Continuous.intervalIntegrable (by fun_prop) _ _), intervalIntegral.integral_const_mul]
          linarith
    nlinarith
  · -- (b4) Galilean invariance of e·∇u = 0
    intro u e c x hd i
    simpa using (hd i).sub_const (c i)

private lemma m37_ce3CompactBump_cont : Continuous ce3CompactBump := by
  unfold ce3CompactBump
  refine Continuous.if_le (by fun_prop) continuous_const continuous_id continuous_const ?_
  intro x hx; rw [hx]; ring

private lemma m37_ce3CompactBump_hasDeriv (r2 : ℝ) :
    HasDerivAt ce3CompactBump (if r2 ≤ (1 / 4 : ℝ) then -2 * ((1 / 4 : ℝ) - r2) else 0) r2 := by
  by_cases hlt : r2 < 1 / 4
  · have hev : ce3CompactBump =ᶠ[nhds r2] fun s => ((1 / 4 : ℝ) - s) ^ 2 := by
      filter_upwards [gt_mem_nhds hlt] with s hs
      have hle_s : s ≤ 1 / 4 := le_of_lt hs
      simp only [ce3CompactBump, hle_s, ↓reduceIte]
    have h1 : HasDerivAt (fun s : ℝ => ((1 / 4 : ℝ) - s) ^ 2) (-2 * ((1 / 4 : ℝ) - r2)) r2 := by
      have ha : HasDerivAt (fun s : ℝ => (1 / 4 : ℝ) - s) (-1) r2 := by
        have h := (hasDerivAt_const r2 (1 / 4 : ℝ)).sub (hasDerivAt_id r2)
        refine h.congr_deriv ?_; norm_num
      refine (ha.pow 2).congr_deriv ?_; simp only [Nat.cast_ofNat, Nat.reduceSub]; ring
    have hle : r2 ≤ 1 / 4 := le_of_lt hlt
    simp only [hle, ↓reduceIte]
    exact h1.congr_of_eventuallyEq hev
  · push Not at hlt
    by_cases hgt : 1 / 4 < r2
    · have hev : ce3CompactBump =ᶠ[nhds r2] fun _ => (0 : ℝ) := by
        filter_upwards [lt_mem_nhds hgt] with s hs
        have hnot : ¬ s ≤ 1 / 4 := not_le.mpr hs
        simp only [ce3CompactBump, hnot, ↓reduceIte]
      have hnot : ¬ r2 ≤ 1 / 4 := not_le.mpr hgt
      simp only [hnot, ↓reduceIte]
      exact (hasDerivAt_const r2 (0 : ℝ)).congr_of_eventuallyEq hev
    · have heq : r2 = 1 / 4 := le_antisymm (not_lt.mp hgt) hlt
      subst heq
      have hderiv0 : (if (1 / 4 : ℝ) ≤ 1 / 4 then -2 * ((1 / 4 : ℝ) - 1 / 4) else 0) = 0 := by
        norm_num
      rw [hderiv0, hasDerivAt_iff_tendsto_slope_zero]
      have hbd : ∀ t : ℝ, t ≠ 0 →
          ‖t⁻¹ • (ce3CompactBump (1 / 4 + t) - ce3CompactBump (1 / 4))‖ ≤ |t| := by
        intro t ht
        rw [smul_eq_mul, Real.norm_eq_abs, abs_mul, abs_inv]
        have h0 : ce3CompactBump (1 / 4) = 0 := by simp [ce3CompactBump]
        rw [h0, sub_zero]
        by_cases hle : 1 / 4 + t ≤ 1 / 4
        · simp only [ce3CompactBump, hle, ↓reduceIte]
          have hsub : (1 / 4 : ℝ) - (1 / 4 + t) = -t := by ring
          rw [hsub, neg_sq, abs_of_nonneg (sq_nonneg t), ← sq_abs t, sq, ← mul_assoc,
            inv_mul_cancel₀ (abs_ne_zero.mpr ht), one_mul]
        · simp only [ce3CompactBump, hle, ↓reduceIte, abs_zero, mul_zero]
          exact abs_nonneg t
      have htend : Tendsto (fun t : ℝ => |t|) (nhdsWithin 0 {0}ᶜ) (nhds 0) := by
        have h0 : Tendsto (fun t : ℝ => |t|) (nhds (0 : ℝ)) (nhds |(0 : ℝ)|) :=
          continuous_abs.continuousAt.tendsto
        rw [abs_zero] at h0
        exact h0.mono_left nhdsWithin_le_nhds
      refine squeeze_zero_norm' ?_ htend
      filter_upwards [self_mem_nhdsWithin] with t ht
      exact hbd t ht

private lemma m37_ballInt3D_zero_outer {r : ℝ} (hr : 0 < r) {f : Vec3 → ℝ}
    (hf : Continuous f) (hsupp : ∀ x : Vec3, (r / 2) ^ 2 ≤ vecSqNorm x → f x = 0) :
    ballInt3D r f = ballInt3D (r / 2) f := by
  unfold ballInt3D
  have hsplit := intervalIntegral.integral_add_adjacent_intervals
    (μ := MeasureTheory.volume)
    (a := (0 : ℝ)) (b := r / 2) (c := r)
    (f := fun ρ => ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * f (sphPoint ρ μ φ))
    ((m37_cont_sph_outer hf).intervalIntegrable _ _)
    ((m37_cont_sph_outer hf).intervalIntegrable _ _)
  rw [← hsplit]
  have hout : (∫ ρ in (r / 2)..r, ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
      ρ ^ 2 * f (sphPoint ρ μ φ)) = 0 := by
    have hcongr : ∀ ρ ∈ Set.uIcc (r / 2) r,
        (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * f (sphPoint ρ μ φ)) = 0 := by
      intro ρ hρ
      have hρ' : r / 2 ≤ ρ ∧ ρ ≤ r := by simpa [Set.uIcc_of_le (by linarith : r / 2 ≤ r)] using hρ
      have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
          (∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * f (sphPoint ρ μ φ)) = 0 := by
        intro μ hμ
        have hpt : ∀ φ : ℝ, ρ ^ 2 * f (sphPoint ρ μ φ) = 0 := by
          intro φ
          have hsq := m37_sphPoint_sqNorm ρ hμ φ
          have hge : (r / 2) ^ 2 ≤ vecSqNorm (sphPoint ρ μ φ) := by rw [hsq]; nlinarith
          rw [hsupp _ hge, mul_zero]
        simp_rw [hpt, intervalIntegral.integral_zero]
      rw [intervalIntegral.integral_congr hμ, intervalIntegral.integral_zero]
    rw [intervalIntegral.integral_congr hcongr, intervalIntegral.integral_zero]
  rw [hout, add_zero]

private lemma thm101_part_c :
    -- (c1) GS-8 Galilean-invariant 15/16 variance-energy orthogonality floor
    --      (ZERO u_harm(0) = 0 assumption!)
    ((∀ (r : ℝ) (U₀ : Vec3) (u_in u_harm : Vec3 → Vec3), 0 < r →
        Continuous u_in → Continuous u_harm →
        (∀ x : Vec3, (r / 2) ^ 2 ≤ vecSqNorm x → u_in x = 0) →
        (∀ i : Fin 3, ballInt3D (r / 2) (fun x => u_in x i) = 0) →
        ballMeanVel (r / 2) u_harm = U₀ →
        ballMeanVel r u_harm = U₀ →
        32 * ballVarEnergy (r / 2) u_harm ≤ ballVarEnergy r u_harm →
        ballVecInner (r / 2) u_in (fun x => u_harm x - U₀) = 0 →
        let u : Vec3 → Vec3 := fun x => u_in x + u_harm x
        ballMeanVel (r / 2) u = U₀ ∧
        ballMeanVel r u = U₀ ∧
        ballVarEnergy (r / 2) u = ballKineticEnergy (r / 2) u_in + ballVarEnergy (r / 2) u_harm ∧
        ballVarEnergy r u = ballKineticEnergy (r / 2) u_in + ballVarEnergy r u_harm ∧
        (∀ W₀ : Vec3,
          ballVarEnergy (r / 2) (fun x => u x + W₀) = ballVarEnergy (r / 2) u ∧
          ballVarEnergy r (fun x => u x + W₀) = ballVarEnergy r u) ∧
        (ballVarEnergy (r / 2) u ≥ (1 / 2 : ℝ) * ballVarEnergy r u ↔
          ballKineticEnergy (r / 2) u_in ≥
            ballVarEnergy r u_harm - 2 * ballVarEnergy (r / 2) u_harm) ∧
        (ballVarEnergy (r / 2) u ≥ (1 / 2 : ℝ) * ballVarEnergy r u →
          ballKineticEnergy (r / 2) u_in ≥ (15 / 16 : ℝ) * ballVarEnergy r u_harm)) ∧
      -- (c2) Referee A CE 3 rotational-harmonic counter-witness:
      --      u_harm(x) = (-y, x, 0) (harmonic Δu = 0, div-free, mean 0, ω = (0,0,2) ≠ 0) +
      --      C¹ compact div-free swirl u_in in B_{1/2}: crosses E^var_{B_{1/2}} > (1/2) E^var_{B_1}
      --      at E_{B_{1/2}}(u_in) < (15/16) E^var_{B_1}(u_harm)!
      (let u_h := ce3HarmRotVel
       let u_in := ce3CompactSwirlVel
       let u : Vec3 → Vec3 := fun x => u_in x + u_h x
       -- Exact div-free verification via HasDerivAt everywhere on ℝ³
       (∀ x y z : ℝ,
         let bp := if x ^ 2 + y ^ 2 + z ^ 2 ≤ (1 / 4 : ℝ) then -2 * ((1 / 4 : ℝ) - (x ^ 2 + y ^ 2 + z ^ 2)) else 0
         HasDerivAt (fun s => u_in ![s, y, z] 0) (420 * (-y) * bp * (2 * x)) x ∧
         HasDerivAt (fun s => u_in ![x, s, z] 1) (420 * x * bp * (2 * y)) y ∧
         HasDerivAt (fun s => u_in ![x, y, s] 2) 0 z ∧
         420 * (-y) * bp * (2 * x) + 420 * x * bp * (2 * y) + 0 = 0) ∧
       (∀ x : Vec3, (1 / 2 : ℝ) ^ 2 ≤ vecSqNorm x → u_in x = 0) ∧
       ballMeanVel (1 / 2) u_h = 0 ∧ ballMeanVel 1 u_h = 0 ∧
       ballMeanVel (1 / 2) u = 0 ∧ ballMeanVel 1 u = 0 ∧
       ballKineticEnergy 1 u_h = (4 * Real.pi / 15) ∧
       ballKineticEnergy (1 / 2) u_h = (Real.pi / 120) ∧
       ballKineticEnergy (1 / 2) u_in = (35 * Real.pi / 143) ∧
       ballVecInner (1 / 2) u_in u_h = (Real.pi / 18) ∧
       (1 / 2 : ℝ) * ballVarEnergy 1 u < ballVarEnergy (1 / 2) u ∧
       ballKineticEnergy (1 / 2) u_in < (15 / 16 : ℝ) * ballVarEnergy 1 u_h)) := by
  constructor
  · -- (c1) GS-8 variance-energy 15/16 orthogonality floor
    intro r U₀ u_in u_harm hr hc_in hc_h hsupp hmean_in hm_h_half hm_h_full h32 horth
    dsimp only
    have hmean_in_full : ∀ i : Fin 3, ballInt3D r (fun x => u_in x i) = 0 := by
      intro i
      have hci : Continuous (fun x => u_in x i) := (continuous_apply i).comp hc_in
      rw [m37_ballInt3D_zero_outer hr hci (fun x hx => by rw [hsupp x hx]; simp)]
      exact hmean_in i
    have hm_u_half : ballMeanVel (r / 2) (fun x => u_in x + u_harm x) = U₀ := by
      ext i
      have h1 : (fun x => (u_in x + u_harm x) i) = fun x => u_in x i + u_harm x i := by
        funext x; simp
      have hci : Continuous (fun x => u_in x i) := (continuous_apply i).comp hc_in
      have hch : Continuous (fun x => u_harm x i) := (continuous_apply i).comp hc_h
      simp only [ballMeanVel, h1]
      rw [m37_ballInt3D_add (r / 2) hci hch, hmean_in i, zero_add]
      exact congr_fun hm_h_half i
    have hm_u_full : ballMeanVel r (fun x => u_in x + u_harm x) = U₀ := by
      ext i
      have h1 : (fun x => (u_in x + u_harm x) i) = fun x => u_in x i + u_harm x i := by
        funext x; simp
      have hci : Continuous (fun x => u_in x i) := (continuous_apply i).comp hc_in
      have hch : Continuous (fun x => u_harm x i) := (continuous_apply i).comp hc_h
      simp only [ballMeanVel, h1]
      rw [m37_ballInt3D_add r hci hch, hmean_in_full i, zero_add]
      exact congr_fun hm_h_full i
    have hc_in_sq : Continuous (fun x => vecSqNorm (u_in x)) := by
      have : (fun x => vecSqNorm (u_in x)) =
          fun x => (u_in x 0) ^ 2 + (u_in x 1) ^ 2 + (u_in x 2) ^ 2 := by
        funext x; exact m37_vecSqNorm_expand _
      rw [this]; fun_prop
    have hc_ht : Continuous (fun x => u_harm x - U₀) := hc_h.sub continuous_const
    have hc_ht_sq : Continuous (fun x => vecSqNorm (u_harm x - U₀)) := by
      have : (fun x => vecSqNorm (u_harm x - U₀)) =
          fun x => (u_harm x 0 - U₀ 0) ^ 2 + (u_harm x 1 - U₀ 1) ^ 2 + (u_harm x 2 - U₀ 2) ^ 2 := by
        funext x; exact m37_vecSqNorm_expand _
      rw [this]; fun_prop
    have hc_dot : Continuous (fun x => vecDot (u_in x) (u_harm x - U₀)) := by
      have : (fun x => vecDot (u_in x) (u_harm x - U₀)) =
          fun x => u_in x 0 * (u_harm x 0 - U₀ 0) + u_in x 1 * (u_harm x 1 - U₀ 1) +
            u_in x 2 * (u_harm x 2 - U₀ 2) := by
        funext x; exact m37_vecDot_expand _ _
      rw [this]; fun_prop
    have hE_in_full : ballKineticEnergy r u_in = ballKineticEnergy (r / 2) u_in := by
      unfold ballKineticEnergy
      rw [m37_ballInt3D_zero_outer hr hc_in_sq (fun x hx => by rw [hsupp x hx]; simp [m37_vecSqNorm_expand])]
    have horth_full : ballVecInner r u_in (fun x => u_harm x - U₀) = 0 := by
      unfold ballVecInner
      rw [m37_ballInt3D_zero_outer hr hc_dot (fun x hx => by rw [hsupp x hx]; simp [m37_vecDot_expand])]
      exact horth
    have hvar_half : ballVarEnergy (r / 2) (fun x => u_in x + u_harm x) =
        ballKineticEnergy (r / 2) u_in + ballVarEnergy (r / 2) u_harm := by
      unfold ballVarEnergy
      rw [hm_u_half, hm_h_half]
      unfold ballKineticEnergy
      have hexp : (fun x => vecSqNorm (u_in x + u_harm x - U₀)) =
          fun x => vecSqNorm (u_in x) +
            (2 * vecDot (u_in x) (u_harm x - U₀) + vecSqNorm (u_harm x - U₀)) := by
        funext x; simp only [m37_vecSqNorm_expand, m37_vecDot_expand, Pi.add_apply, Pi.sub_apply]; ring
      rw [hexp, m37_ballInt3D_add (r / 2) hc_in_sq
          (by fun_prop : Continuous fun x =>
            2 * vecDot (u_in x) (u_harm x - U₀) + vecSqNorm (u_harm x - U₀)),
        m37_ballInt3D_add (r / 2)
          (by fun_prop : Continuous fun x => 2 * vecDot (u_in x) (u_harm x - U₀)) hc_ht_sq,
        m37_ballInt3D_const_mul]
      change (1 / 2 : ℝ) * (ballInt3D (r / 2) (fun x => vecSqNorm (u_in x)) +
        (2 * ballVecInner (r / 2) u_in (fun x => u_harm x - U₀) +
          ballInt3D (r / 2) (fun x => vecSqNorm (u_harm x - U₀)))) = _
      rw [horth]; ring
    have hvar_full : ballVarEnergy r (fun x => u_in x + u_harm x) =
        ballKineticEnergy (r / 2) u_in + ballVarEnergy r u_harm := by
      unfold ballVarEnergy
      rw [hm_u_full, hm_h_full]
      have h1 : ballKineticEnergy r (fun x => u_in x + u_harm x - U₀) =
          ballKineticEnergy r u_in + ballKineticEnergy r (fun x => u_harm x - U₀) := by
        unfold ballKineticEnergy
        have hexp : (fun x => vecSqNorm (u_in x + u_harm x - U₀)) =
            fun x => vecSqNorm (u_in x) +
              (2 * vecDot (u_in x) (u_harm x - U₀) + vecSqNorm (u_harm x - U₀)) := by
          funext x; simp only [m37_vecSqNorm_expand, m37_vecDot_expand, Pi.add_apply, Pi.sub_apply]; ring
        rw [hexp, m37_ballInt3D_add r hc_in_sq
            (by fun_prop : Continuous fun x =>
              2 * vecDot (u_in x) (u_harm x - U₀) + vecSqNorm (u_harm x - U₀)),
          m37_ballInt3D_add r
            (by fun_prop : Continuous fun x => 2 * vecDot (u_in x) (u_harm x - U₀)) hc_ht_sq,
          m37_ballInt3D_const_mul]
        change (1 / 2 : ℝ) * (ballInt3D r (fun x => vecSqNorm (u_in x)) +
          (2 * ballVecInner r u_in (fun x => u_harm x - U₀) +
            ballInt3D r (fun x => vecSqNorm (u_harm x - U₀)))) = _
        rw [horth_full]; ring
      rw [h1, hE_in_full]
    have hc_u : Continuous (fun x => u_in x + u_harm x) := hc_in.add hc_h
    refine ⟨hm_u_half, hm_u_full, hvar_half, hvar_full,
      fun W₀ => ⟨m37_ballVarEnergy_galilean_invariant (by linarith) hc_u W₀,
                 m37_ballVarEnergy_galilean_invariant hr hc_u W₀⟩,
      ?_, ?_⟩
    · rw [hvar_half, hvar_full]; constructor <;> intro h <;> linarith
    · intro hge
      rw [hvar_half, hvar_full] at hge
      linarith
  · -- (c2) Referee A CE 3 rotational-harmonic counter-witness
    dsimp only
    have hc_h : Continuous ce3HarmRotVel := by
      refine continuous_pi fun i => ?_
      fin_cases i
      · change Continuous (fun x : Vec3 => -x 1); fun_prop
      · change Continuous (fun x : Vec3 => x 0); fun_prop
      · change Continuous (fun _ : Vec3 => (0 : ℝ)); fun_prop
    have hc_in : Continuous ce3CompactSwirlVel := by
      refine continuous_pi fun i => ?_
      have hsq : Continuous (fun x : Vec3 => vecSqNorm x) := by
        have : (fun x : Vec3 => vecSqNorm x) = fun x => x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2 := by
          funext x; exact m37_vecSqNorm_expand x
        rw [this]; fun_prop
      exact (continuous_const.mul (m37_ce3CompactBump_cont.comp hsq)).mul
        ((continuous_apply i).comp hc_h)
    have hsupp : ∀ x : Vec3, (1 / 2 : ℝ) ^ 2 ≤ vecSqNorm x → ce3CompactSwirlVel x = 0 := by
      intro x hx
      have hb0 : ce3CompactBump (vecSqNorm x) = 0 := by
        unfold ce3CompactBump
        by_cases hle : vecSqNorm x ≤ 1 / 4
        · have heq : vecSqNorm x = 1 / 4 := le_antisymm hle (by linarith)
          simp only [hle, ↓reduceIte]; rw [heq]; ring
        · simp only [hle, ↓reduceIte]
      simp [ce3CompactSwirlVel, hb0]
    -- Zero means on B_{1/2} and B_1 for u_h and u_in (azimuthal symmetry in φ)
    have hmean_rad_rot : ∀ (R : ℝ) (g : ℝ → ℝ),
        (∀ i : Fin 3, ballInt3D R (fun x => (g (vecSqNorm x) • ce3HarmRotVel x) i) = 0) := by
      intro R g i
      unfold ballInt3D
      fin_cases i
      · change (∫ ρ in (0 : ℝ)..R, ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
            ρ ^ 2 * (g (vecSqNorm (sphPoint ρ μ φ)) • ce3HarmRotVel (sphPoint ρ μ φ)) 0) = 0
        have hμ_zero : ∀ ρ : ℝ,
            (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
              ρ ^ 2 * (g (vecSqNorm (sphPoint ρ μ φ)) • ce3HarmRotVel (sphPoint ρ μ φ)) 0) = 0 := by
          intro ρ
          have hcongr : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
              (∫ φ in (0 : ℝ)..(2 * Real.pi),
                ρ ^ 2 * (g (vecSqNorm (sphPoint ρ μ φ)) • ce3HarmRotVel (sphPoint ρ μ φ)) 0) = 0 := by
            intro μ hμ
            have hpt : ∀ φ : ℝ,
                ρ ^ 2 * (g (vecSqNorm (sphPoint ρ μ φ)) • ce3HarmRotVel (sphPoint ρ μ φ)) 0 =
                (-(ρ ^ 3 * g (ρ ^ 2) * Real.sqrt (1 - μ ^ 2))) * Real.sin φ := by
              intro φ
              rw [m37_sphPoint_sqNorm ρ hμ φ]
              simp only [ce3HarmRotVel, sphPoint, Pi.smul_apply, smul_eq_mul,
                Matrix.cons_val_zero, Matrix.cons_val_one]
              ring
            simp_rw [hpt]
            rw [intervalIntegral.integral_const_mul, m37_int_sin_2pi, mul_zero]
          rw [intervalIntegral.integral_congr hcongr, intervalIntegral.integral_zero]
        simp_rw [hμ_zero]
        exact intervalIntegral.integral_zero
      · change (∫ ρ in (0 : ℝ)..R, ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
            ρ ^ 2 * (g (vecSqNorm (sphPoint ρ μ φ)) • ce3HarmRotVel (sphPoint ρ μ φ)) 1) = 0
        have hμ_zero : ∀ ρ : ℝ,
            (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
              ρ ^ 2 * (g (vecSqNorm (sphPoint ρ μ φ)) • ce3HarmRotVel (sphPoint ρ μ φ)) 1) = 0 := by
          intro ρ
          have hcongr : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
              (∫ φ in (0 : ℝ)..(2 * Real.pi),
                ρ ^ 2 * (g (vecSqNorm (sphPoint ρ μ φ)) • ce3HarmRotVel (sphPoint ρ μ φ)) 1) = 0 := by
            intro μ hμ
            have hpt : ∀ φ : ℝ,
                ρ ^ 2 * (g (vecSqNorm (sphPoint ρ μ φ)) • ce3HarmRotVel (sphPoint ρ μ φ)) 1 =
                (ρ ^ 3 * g (ρ ^ 2) * Real.sqrt (1 - μ ^ 2)) * Real.cos φ := by
              intro φ
              rw [m37_sphPoint_sqNorm ρ hμ φ]
              simp only [ce3HarmRotVel, sphPoint, Pi.smul_apply, smul_eq_mul,
                Matrix.cons_val_zero, Matrix.cons_val_one]
              ring
            simp_rw [hpt]
            rw [intervalIntegral.integral_const_mul, m37_int_cos_2pi, mul_zero]
          rw [intervalIntegral.integral_congr hcongr, intervalIntegral.integral_zero]
        simp_rw [hμ_zero]
        exact intervalIntegral.integral_zero
      · change (∫ ρ in (0 : ℝ)..R, ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
            ρ ^ 2 * (g (vecSqNorm (sphPoint ρ μ φ)) • ce3HarmRotVel (sphPoint ρ μ φ)) 2) = 0
        have hpt : ∀ ρ μ φ : ℝ,
            ρ ^ 2 * (g (vecSqNorm (sphPoint ρ μ φ)) • ce3HarmRotVel (sphPoint ρ μ φ)) 2 = 0 := by
          intro ρ μ φ
          simp [ce3HarmRotVel, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
        simp_rw [hpt, intervalIntegral.integral_zero]
    have hm_h_half : ballMeanVel (1 / 2) ce3HarmRotVel = 0 := by
      ext i; simp only [ballMeanVel, Pi.zero_apply]
      have h := hmean_rad_rot (1 / 2) (fun _ => 1) i
      simp only [one_smul] at h
      rw [h, mul_zero]
    have hm_h_full : ballMeanVel 1 ce3HarmRotVel = 0 := by
      ext i; simp only [ballMeanVel, Pi.zero_apply]
      have h := hmean_rad_rot 1 (fun _ => 1) i
      simp only [one_smul] at h
      rw [h, mul_zero]
    have hm_u_half : ballMeanVel (1 / 2) (fun x => ce3CompactSwirlVel x + ce3HarmRotVel x) = 0 := by
      ext i; simp only [ballMeanVel, Pi.zero_apply]
      have h1 : (fun x => (ce3CompactSwirlVel x + ce3HarmRotVel x) i) =
          fun x => ce3CompactSwirlVel x i + ce3HarmRotVel x i := by funext x; simp
      have hci : Continuous (fun x => ce3CompactSwirlVel x i) := (continuous_apply i).comp hc_in
      have hch : Continuous (fun x => ce3HarmRotVel x i) := (continuous_apply i).comp hc_h
      rw [h1, m37_ballInt3D_add (1 / 2) hci hch]
      have h2 := hmean_rad_rot (1 / 2) (fun r2 => 420 * ce3CompactBump r2) i
      have h3 := hmean_rad_rot (1 / 2) (fun _ => 1) i
      simp only [one_smul] at h3
      change (3 / (4 * Real.pi * (1 / 2 : ℝ) ^ 3)) *
        (ballInt3D (1 / 2) (fun x => ((420 * ce3CompactBump (vecSqNorm x)) • ce3HarmRotVel x) i) +
          ballInt3D (1 / 2) (fun x => ce3HarmRotVel x i)) = 0
      rw [h2, h3]; ring
    have hm_u_full : ballMeanVel 1 (fun x => ce3CompactSwirlVel x + ce3HarmRotVel x) = 0 := by
      ext i; simp only [ballMeanVel, Pi.zero_apply]
      have h1 : (fun x => (ce3CompactSwirlVel x + ce3HarmRotVel x) i) =
          fun x => ce3CompactSwirlVel x i + ce3HarmRotVel x i := by funext x; simp
      have hci : Continuous (fun x => ce3CompactSwirlVel x i) := (continuous_apply i).comp hc_in
      have hch : Continuous (fun x => ce3HarmRotVel x i) := (continuous_apply i).comp hc_h
      rw [h1, m37_ballInt3D_add 1 hci hch]
      have h2 := hmean_rad_rot 1 (fun r2 => 420 * ce3CompactBump r2) i
      have h3 := hmean_rad_rot 1 (fun _ => 1) i
      simp only [one_smul] at h3
      change (3 / (4 * Real.pi * (1 : ℝ) ^ 3)) *
        (ballInt3D 1 (fun x => ((420 * ce3CompactBump (vecSqNorm x)) • ce3HarmRotVel x) i) +
          ballInt3D 1 (fun x => ce3HarmRotVel x i)) = 0
      rw [h2, h3]; ring
    -- Exact angular reduction for radial * (x² + y²) ball integrals
    have hrad_xy : ∀ (R : ℝ) (_hR : 0 ≤ R) (g : ℝ → ℝ),
        ballInt3D R (fun x => g (vecSqNorm x) * vecSqNorm (ce3HarmRotVel x)) =
          (8 * Real.pi / 3) * ∫ ρ in (0 : ℝ)..R, ρ ^ 4 * g (ρ ^ 2) := by
      intro R _hR g
      unfold ballInt3D
      have hρ_step : ∀ ρ : ℝ,
          (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
            ρ ^ 2 * (g (vecSqNorm (sphPoint ρ μ φ)) * vecSqNorm (ce3HarmRotVel (sphPoint ρ μ φ)))) =
          (8 * Real.pi / 3) * (ρ ^ 4 * g (ρ ^ 2)) := by
        intro ρ
        have hμ_step : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
            (∫ φ in (0 : ℝ)..(2 * Real.pi),
              ρ ^ 2 * (g (vecSqNorm (sphPoint ρ μ φ)) * vecSqNorm (ce3HarmRotVel (sphPoint ρ μ φ)))) =
            (2 * Real.pi * ρ ^ 4 * g (ρ ^ 2)) * (1 - μ ^ 2) := by
          intro μ hμ
          have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by
            simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
          have hsq : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith)
          have hpt : ∀ φ : ℝ,
              ρ ^ 2 * (g (vecSqNorm (sphPoint ρ μ φ)) * vecSqNorm (ce3HarmRotVel (sphPoint ρ μ φ))) =
              (ρ ^ 4 * g (ρ ^ 2) * (1 - μ ^ 2)) := by
            intro φ
            rw [m37_sphPoint_sqNorm ρ hμ φ]
            simp only [m37_vecSqNorm_expand, ce3HarmRotVel, sphPoint,
              Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
              Matrix.head_cons, Matrix.tail_cons]
            have hcs := Real.sin_sq_add_cos_sq φ
            have hxy : (-(ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ)) ^ 2 +
                (ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ) ^ 2 + 0 ^ 2 =
                ρ ^ 2 * (1 - μ ^ 2) := by
              calc (-(ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ)) ^ 2 +
                    (ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ) ^ 2 + 0 ^ 2
                  = ρ ^ 2 * Real.sqrt (1 - μ ^ 2) ^ 2 * (Real.sin φ ^ 2 + Real.cos φ ^ 2) := by ring
                _ = ρ ^ 2 * (1 - μ ^ 2) * 1 := by rw [hsq, hcs]
                _ = ρ ^ 2 * (1 - μ ^ 2) := by ring
            rw [hxy]; ring
          simp_rw [hpt, intervalIntegral.integral_const, smul_eq_mul]; ring
        rw [intervalIntegral.integral_congr hμ_step, intervalIntegral.integral_const_mul]
        have h1m : ∫ μ in (-1 : ℝ)..1, (1 - μ ^ 2) = 4 / 3 := by
          rw [intervalIntegral.integral_sub intervalIntegrable_const
            (Continuous.intervalIntegrable (by fun_prop) _ _),
            intervalIntegral.integral_const, smul_eq_mul, m37_int_mu_pow 2]
          norm_num
        rw [h1m]; ring
      simp_rw [hρ_step]
      rw [intervalIntegral.integral_const_mul]
    have hEh_1 : ballKineticEnergy 1 ce3HarmRotVel = 4 * Real.pi / 15 := by
      unfold ballKineticEnergy
      have h := hrad_xy 1 (by norm_num) (fun _ => 1)
      simp only [one_mul, mul_one] at h
      rw [h, m37_int_pow_ab]; norm_num; ring
    have hEh_half : ballKineticEnergy (1 / 2) ce3HarmRotVel = Real.pi / 120 := by
      unfold ballKineticEnergy
      have h := hrad_xy (1 / 2) (by norm_num) (fun _ => 1)
      simp only [one_mul, mul_one] at h
      rw [h, m37_int_pow_ab]; norm_num; ring
    have hEin : ballKineticEnergy (1 / 2) ce3CompactSwirlVel = 35 * Real.pi / 143 := by
      unfold ballKineticEnergy
      have heq : (fun x => vecSqNorm (ce3CompactSwirlVel x)) =
          fun x => (420 ^ 2 * (ce3CompactBump (vecSqNorm x)) ^ 2) * vecSqNorm (ce3HarmRotVel x) := by
        funext x; simp only [ce3CompactSwirlVel, m37_vecSqNorm_expand, Pi.smul_apply, smul_eq_mul]; ring
      rw [heq, hrad_xy (1 / 2) (by norm_num) (fun r2 => 420 ^ 2 * (ce3CompactBump r2) ^ 2)]
      have hcongr : ∀ ρ ∈ Set.uIcc (0 : ℝ) (1 / 2),
          ρ ^ 4 * (420 ^ 2 * (ce3CompactBump (ρ ^ 2)) ^ 2) =
          420 ^ 2 * ((1 / 256 : ℝ) * ρ ^ 4 - (1 / 16 : ℝ) * ρ ^ 6 +
            (3 / 8 : ℝ) * ρ ^ 8 - ρ ^ 10 + ρ ^ 12) := by
        intro ρ hρ
        have hρ' : 0 ≤ ρ ∧ ρ ≤ 1 / 2 := by simpa [Set.uIcc_of_le (by norm_num : (0 : ℝ) ≤ 1 / 2)] using hρ
        have hle : ρ ^ 2 ≤ 1 / 4 := by nlinarith
        simp only [ce3CompactBump, hle, ↓reduceIte]; ring
      rw [intervalIntegral.integral_congr hcongr, intervalIntegral.integral_const_mul,
        intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _)]
      rw [intervalIntegral.integral_const_mul (r := (1 / 256 : ℝ)),
        intervalIntegral.integral_const_mul (r := (1 / 16 : ℝ)),
        intervalIntegral.integral_const_mul (r := (3 / 8 : ℝ)),
        m37_int_pow_ab 0 (1 / 2) 4, m37_int_pow_ab 0 (1 / 2) 6, m37_int_pow_ab 0 (1 / 2) 8,
        m37_int_pow_ab 0 (1 / 2) 10, m37_int_pow_ab 0 (1 / 2) 12]
      norm_num; ring
    have hI : ballVecInner (1 / 2) ce3CompactSwirlVel ce3HarmRotVel = Real.pi / 18 := by
      unfold ballVecInner
      have heq : (fun x => vecDot (ce3CompactSwirlVel x) (ce3HarmRotVel x)) =
          fun x => (420 * ce3CompactBump (vecSqNorm x)) * vecSqNorm (ce3HarmRotVel x) := by
        funext x
        simp only [ce3CompactSwirlVel, m37_vecDot_expand, m37_vecSqNorm_expand,
          Pi.smul_apply, smul_eq_mul]; ring
      rw [heq, hrad_xy (1 / 2) (by norm_num) (fun r2 => 420 * ce3CompactBump r2)]
      have hcongr : ∀ ρ ∈ Set.uIcc (0 : ℝ) (1 / 2),
          ρ ^ 4 * (420 * ce3CompactBump (ρ ^ 2)) =
          420 * ((1 / 16 : ℝ) * ρ ^ 4 - (1 / 2 : ℝ) * ρ ^ 6 + ρ ^ 8) := by
        intro ρ hρ
        have hρ' : 0 ≤ ρ ∧ ρ ≤ 1 / 2 := by simpa [Set.uIcc_of_le (by norm_num : (0 : ℝ) ≤ 1 / 2)] using hρ
        have hle : ρ ^ 2 ≤ 1 / 4 := by nlinarith
        simp only [ce3CompactBump, hle, ↓reduceIte]; ring
      rw [intervalIntegral.integral_congr hcongr, intervalIntegral.integral_const_mul,
        intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
        m37_int_pow_ab 0 (1 / 2) 4, m37_int_pow_ab 0 (1 / 2) 6, m37_int_pow_ab 0 (1 / 2) 8]
      norm_num; ring
    have hE_u_exp : ∀ R : ℝ,
        ballKineticEnergy R (fun x => ce3CompactSwirlVel x + ce3HarmRotVel x) =
          ballKineticEnergy R ce3CompactSwirlVel +
          ballVecInner R ce3CompactSwirlVel ce3HarmRotVel +
          ballKineticEnergy R ce3HarmRotVel := by
      intro R
      unfold ballKineticEnergy ballVecInner
      have hc1 : Continuous (fun x => vecSqNorm (ce3CompactSwirlVel x)) := by
        have : (fun x => vecSqNorm (ce3CompactSwirlVel x)) =
            fun x => (ce3CompactSwirlVel x 0) ^ 2 + (ce3CompactSwirlVel x 1) ^ 2 +
              (ce3CompactSwirlVel x 2) ^ 2 := by funext x; exact m37_vecSqNorm_expand _
        rw [this]; fun_prop
      have hc2 : Continuous (fun x => vecSqNorm (ce3HarmRotVel x)) := by
        have : (fun x => vecSqNorm (ce3HarmRotVel x)) =
            fun x => (ce3HarmRotVel x 0) ^ 2 + (ce3HarmRotVel x 1) ^ 2 +
              (ce3HarmRotVel x 2) ^ 2 := by funext x; exact m37_vecSqNorm_expand _
        rw [this]; fun_prop
      have hc3 : Continuous (fun x => vecDot (ce3CompactSwirlVel x) (ce3HarmRotVel x)) := by
        have : (fun x => vecDot (ce3CompactSwirlVel x) (ce3HarmRotVel x)) =
            fun x => ce3CompactSwirlVel x 0 * ce3HarmRotVel x 0 +
              ce3CompactSwirlVel x 1 * ce3HarmRotVel x 1 +
              ce3CompactSwirlVel x 2 * ce3HarmRotVel x 2 := by funext x; exact m37_vecDot_expand _ _
        rw [this]; fun_prop
      have hexp : (fun x => vecSqNorm (ce3CompactSwirlVel x + ce3HarmRotVel x)) =
          fun x => vecSqNorm (ce3CompactSwirlVel x) +
            (2 * vecDot (ce3CompactSwirlVel x) (ce3HarmRotVel x) +
              vecSqNorm (ce3HarmRotVel x)) := by
        funext x; simp only [m37_vecSqNorm_expand, m37_vecDot_expand, Pi.add_apply]; ring
      rw [hexp, m37_ballInt3D_add R hc1
          (by fun_prop : Continuous fun x =>
            2 * vecDot (ce3CompactSwirlVel x) (ce3HarmRotVel x) + vecSqNorm (ce3HarmRotVel x)),
        m37_ballInt3D_add R
          (by fun_prop : Continuous fun x =>
            2 * vecDot (ce3CompactSwirlVel x) (ce3HarmRotVel x)) hc2,
        m37_ballInt3D_const_mul]
      ring
    have hEin_1 : ballKineticEnergy 1 ce3CompactSwirlVel = ballKineticEnergy (1 / 2) ce3CompactSwirlVel := by
      unfold ballKineticEnergy
      have hc1 : Continuous (fun x => vecSqNorm (ce3CompactSwirlVel x)) := by
        have : (fun x => vecSqNorm (ce3CompactSwirlVel x)) =
            fun x => (ce3CompactSwirlVel x 0) ^ 2 + (ce3CompactSwirlVel x 1) ^ 2 +
              (ce3CompactSwirlVel x 2) ^ 2 := by funext x; exact m37_vecSqNorm_expand _
        rw [this]; fun_prop
      rw [m37_ballInt3D_zero_outer (r := 1) (by norm_num) hc1
        (fun x hx => by rw [hsupp x (by linarith)]; simp [m37_vecSqNorm_expand])]
    have hI_1 : ballVecInner 1 ce3CompactSwirlVel ce3HarmRotVel =
        ballVecInner (1 / 2) ce3CompactSwirlVel ce3HarmRotVel := by
      unfold ballVecInner
      have hc3 : Continuous (fun x => vecDot (ce3CompactSwirlVel x) (ce3HarmRotVel x)) := by
        have : (fun x => vecDot (ce3CompactSwirlVel x) (ce3HarmRotVel x)) =
            fun x => ce3CompactSwirlVel x 0 * ce3HarmRotVel x 0 +
              ce3CompactSwirlVel x 1 * ce3HarmRotVel x 1 +
              ce3CompactSwirlVel x 2 * ce3HarmRotVel x 2 := by funext x; exact m37_vecDot_expand _ _
        rw [this]; fun_prop
      rw [m37_ballInt3D_zero_outer (r := 1) (by norm_num) hc3
        (fun x hx => by rw [hsupp x (by linarith)]; simp [m37_vecDot_expand])]
    refine ⟨?_, hsupp, hm_h_half, hm_h_full, hm_u_half, hm_u_full,
      hEh_1, hEh_half, hEin, hI, ?_, ?_⟩
    · intro x y z
      have hsq_eq : ∀ a b c : ℝ, vecSqNorm ![a, b, c] = a ^ 2 + b ^ 2 + c ^ 2 := by
        intro a b c; simp [m37_vecSqNorm_expand]
      have hd_x : HasDerivAt (fun s => ce3CompactSwirlVel ![s, y, z] 0)
          (420 * (-y) * (if x ^ 2 + y ^ 2 + z ^ 2 ≤ (1 / 4 : ℝ)
            then -2 * ((1 / 4 : ℝ) - (x ^ 2 + y ^ 2 + z ^ 2)) else 0) * (2 * x)) x := by
        have hfn : (fun s => ce3CompactSwirlVel ![s, y, z] 0) =
            fun s => (420 * (-y)) * ce3CompactBump (s ^ 2 + y ^ 2 + z ^ 2) := by
          funext s; simp only [ce3CompactSwirlVel, ce3HarmRotVel, hsq_eq,
            Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_one]; ring
        rw [hfn]
        have hinner : HasDerivAt (fun s : ℝ => s ^ 2 + y ^ 2 + z ^ 2) (2 * x) x := by
          have := (((hasDerivAt_id x).pow 2).add_const (y ^ 2)).add_const (z ^ 2)
          refine this.congr_deriv ?_; simp only [id_eq, Nat.cast_ofNat, Nat.reduceSub]; ring
        have hcomp := (m37_ce3CompactBump_hasDeriv (x ^ 2 + y ^ 2 + z ^ 2)).comp x hinner
        refine (hcomp.const_mul (420 * (-y))).congr_deriv ?_; ring
      have hd_y : HasDerivAt (fun s => ce3CompactSwirlVel ![x, s, z] 1)
          (420 * x * (if x ^ 2 + y ^ 2 + z ^ 2 ≤ (1 / 4 : ℝ)
            then -2 * ((1 / 4 : ℝ) - (x ^ 2 + y ^ 2 + z ^ 2)) else 0) * (2 * y)) y := by
        have hfn : (fun s => ce3CompactSwirlVel ![x, s, z] 1) =
            fun s => (420 * x) * ce3CompactBump (x ^ 2 + s ^ 2 + z ^ 2) := by
          funext s; simp only [ce3CompactSwirlVel, ce3HarmRotVel, hsq_eq,
            Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_one]; ring
        rw [hfn]
        have hinner : HasDerivAt (fun s : ℝ => x ^ 2 + s ^ 2 + z ^ 2) (2 * y) y := by
          have := (((hasDerivAt_const y (x ^ 2)).add ((hasDerivAt_id y).pow 2)).add_const (z ^ 2))
          refine this.congr_deriv ?_; simp only [id_eq, Nat.cast_ofNat, Nat.reduceSub]; ring
        have hcomp := (m37_ce3CompactBump_hasDeriv (x ^ 2 + y ^ 2 + z ^ 2)).comp y hinner
        refine (hcomp.const_mul (420 * x)).congr_deriv ?_; ring
      have hd_z : HasDerivAt (fun s => ce3CompactSwirlVel ![x, y, s] 2) 0 z := by
        have hfn : (fun s => ce3CompactSwirlVel ![x, y, s] 2) = fun _ => (0 : ℝ) := by
          funext s; simp [ce3CompactSwirlVel, ce3HarmRotVel]
        rw [hfn]; exact hasDerivAt_const z 0
      exact ⟨hd_x, hd_y, hd_z, by ring⟩
    · unfold ballVarEnergy
      rw [hm_u_half, hm_u_full]
      simp only [sub_zero, hE_u_exp, hEin_1, hI_1, hEin, hI, hEh_1, hEh_half]
      nlinarith [Real.pi_pos]
    · unfold ballVarEnergy
      rw [hm_h_full]
      simp only [sub_zero, hEin, hEh_1]
      nlinarith [Real.pi_pos]

private lemma thm101_part_d :
    -- (d1) Chart-local Poynting selection rules (p_loc|_∂B = 0, u_rot·n|_∂B = 0, dipole,
    --      & GS-8 Serrin accelerating-frame inertial flux vanishing in ball-mean frame!)
    ((∀ (ρ : ℝ) (p_loc : Vec3 → ℝ) (u : Vec3 → Vec3),
        (∀ μ ∈ Set.uIcc (-1 : ℝ) 1, ∀ φ, p_loc (sphPoint ρ μ φ) = 0) →
        spherePoyntingFlux ρ p_loc u = 0) ∧
      (∀ (ρ : ℝ) (p_harm : Vec3 → ℝ) (u_rot : Vec3 → Vec3),
        (∀ μ ∈ Set.uIcc (-1 : ℝ) 1, ∀ φ,
          vecDot (u_rot (sphPoint ρ μ φ)) (sphUnitVec μ φ) = 0) →
        spherePoyntingFlux ρ p_harm u_rot = 0) ∧
      -- Exact Gauss-frame Serrin inertial flux identity for linear + quadratic asymmetric div-free
      -- flow w(x) = u(x) - c: ∮_{∂B_ρ} (a_c · x)(w · n) dS = a_c · ∫_{B_ρ} w dx,
      -- vanishing identically in the ball-mean frame c = ū_{B_ρ}!
      (∀ (ρ : ℝ) (a_c c : Vec3) (S : Mat3), 0 < ρ → Sᵀ = S → S.trace = 0 →
        let u : Vec3 → Vec3 := fun x =>
          ![(1 / 2 : ℝ) * x 0 * x 2 + x 0 ^ 2 - (2 / 5 : ℝ) * x 1,
            (3 / 2 : ℝ) * x 1 * x 2 - (2 / 5 : ℝ) * x 0,
            -2 * x 0 * x 2 - x 2 ^ 2 - (3 / 10 : ℝ) * x 0] + S *ᵥ x;
        let w : Vec3 → Vec3 := fun x => u x - c;
        (-spherePoyntingFlux ρ (fun x => vecDot a_c x) w) =
          vecDot a_c (fun i => ballInt3D ρ (fun x => w x i)) ∧
        (c = ballMeanVel ρ u → spherePoyntingFlux ρ (fun x => vecDot a_c x) w = 0)) ∧
      -- (d2) Standalone sharp ℓ = 2 quadrupole Poynting ceiling on B_ρ with exact equality attainment
      --      ∫_{B_ρ} |P x|² dx = (4π ρ⁵ / 15) ‖P‖_F²,
      --      |Φ_{p,harm}^{(ℓ=2)}(ρ)| ≤ √(8π / 15) ρ^(5/2) ‖P‖_F √E_{B_ρ},
      --      exact equality attained at u(x) = -α P x (α ≥ 0)!
      (∀ (ρ : ℝ) (P : Mat3), 0 < ρ → Pᵀ = P → P.trace = 0 →
        ballInt3D ρ (fun x => vecSqNorm (P *ᵥ x)) = (4 * Real.pi / 15) * ρ ^ 5 * hsNormSq P ∧
        (∀ (u : Vec3 → Vec3), Continuous u →
          let Φ_vol := -ballVecInner ρ (fun x => P *ᵥ x) u;
          |Φ_vol| ≤ Real.sqrt (8 * Real.pi / 15) * (ρ ^ 2 * Real.sqrt ρ) *
            Real.sqrt (hsNormSq P) * Real.sqrt (ballKineticEnergy ρ u)) ∧
        (∀ α : ℝ, 0 ≤ α →
          let u_opt : Vec3 → Vec3 := fun x => (-α) • (P *ᵥ x)
          let p2 : Vec3 → ℝ := fun x => (1 / 2 : ℝ) * quadForm x P
          spherePoyntingFlux ρ p2 u_opt = -ballVecInner ρ (fun x => P *ᵥ x) u_opt ∧
          spherePoyntingFlux ρ p2 u_opt = α * (4 * Real.pi / 15) * ρ ^ 5 * hsNormSq P ∧
          spherePoyntingFlux ρ p2 u_opt =
            Real.sqrt (8 * Real.pi / 15) * (ρ ^ 2 * Real.sqrt ρ) *
              Real.sqrt (hsNormSq P) * Real.sqrt (ballKineticEnergy ρ u_opt))) ∧
      -- (d3) GS-8 Galilean-complete linear-strain advection–Poynting balance on B_ρ + sign-flip witness
      (∀ (ρ : ℝ) (U₀ g : Vec3) (S P : Mat3), 0 < ρ →
        Sᵀ = S → S.trace = 0 → Pᵀ = P → P.trace = 0 →
        let u : Vec3 → Vec3 := fun x => U₀ + S *ᵥ x
        let p_harm : Vec3 → ℝ := fun x => vecDot g x + (1 / 2 : ℝ) * quadForm x P
        sphereAdvFlux ρ u =
          -(4 * Real.pi * ρ ^ 5 / 15) * invS3 S - (4 * Real.pi * ρ ^ 3 / 3) * quadForm U₀ S ∧
        spherePoyntingFlux ρ p_harm u =
          -(4 * Real.pi * ρ ^ 5 / 15) * hsInner S P - (4 * Real.pi * ρ ^ 3 / 3) * vecDot g U₀ ∧
        sphereAdvFlux ρ u + spherePoyntingFlux ρ p_harm u =
          -(4 * Real.pi * ρ ^ 5 / 15) * (invS3 S + hsInner S P) -
          (4 * Real.pi * ρ ^ 3 / 3) * (quadForm U₀ S + vecDot g U₀)) ∧
      -- Explicit U₀ ≠ 0 sign-flip witness (biaxial S = diag(1, 1, -2): inward +8π/5 at U₀ = 0,
      -- violently outward -56π/15 at U₀ = (2, 0, 0)!)
      (let S_bi : Mat3 := Matrix.diagonal ![1, 1, -2]
       let p0 : Vec3 → ℝ := fun _ => 0
       0 < sphereAdvFlux 1 (fun x => S_bi *ᵥ x) + spherePoyntingFlux 1 p0 (fun x => S_bi *ᵥ x) ∧
       sphereAdvFlux 1 (fun x => ![2, 0, 0] + S_bi *ᵥ x) +
         spherePoyntingFlux 1 p0 (fun x => ![2, 0, 0] + S_bi *ᵥ x) < 0)) := by
  have h_p_loc : ∀ (ρ : ℝ) (p_loc : Vec3 → ℝ) (u : Vec3 → Vec3),
      (∀ μ ∈ Set.uIcc (-1 : ℝ) 1, ∀ φ, p_loc (sphPoint ρ μ φ) = 0) →
      spherePoyntingFlux ρ p_loc u = 0 := by
    intro ρ p_loc u h0
    unfold spherePoyntingFlux
    have hcongr : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
        (∫ φ in (0 : ℝ)..(2 * Real.pi),
          ρ ^ 2 * (p_loc (sphPoint ρ μ φ) * vecDot (u (sphPoint ρ μ φ)) (sphUnitVec μ φ))) = 0 := by
      intro μ hμ
      have hpt : ∀ φ : ℝ,
          ρ ^ 2 * (p_loc (sphPoint ρ μ φ) * vecDot (u (sphPoint ρ μ φ)) (sphUnitVec μ φ)) = 0 := by
        intro φ; rw [h0 μ hμ φ]; ring
      simp_rw [hpt, intervalIntegral.integral_zero]
    rw [intervalIntegral.integral_congr hcongr, intervalIntegral.integral_zero, neg_zero]
  have h_u_rot : ∀ (ρ : ℝ) (p_harm : Vec3 → ℝ) (u_rot : Vec3 → Vec3),
      (∀ μ ∈ Set.uIcc (-1 : ℝ) 1, ∀ φ,
        vecDot (u_rot (sphPoint ρ μ φ)) (sphUnitVec μ φ) = 0) →
      spherePoyntingFlux ρ p_harm u_rot = 0 := by
    intro ρ p_harm u_rot h0
    unfold spherePoyntingFlux
    have hcongr : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
        (∫ φ in (0 : ℝ)..(2 * Real.pi),
          ρ ^ 2 * (p_harm (sphPoint ρ μ φ) * vecDot (u_rot (sphPoint ρ μ φ)) (sphUnitVec μ φ))) = 0 := by
      intro μ hμ
      have hpt : ∀ φ : ℝ,
          ρ ^ 2 * (p_harm (sphPoint ρ μ φ) * vecDot (u_rot (sphPoint ρ μ φ)) (sphUnitVec μ φ)) = 0 := by
        intro φ; rw [h0 μ hμ φ]; ring
      simp_rw [hpt, intervalIntegral.integral_zero]
    rw [intervalIntegral.integral_congr hcongr, intervalIntegral.integral_zero, neg_zero]
  -- Helper: exact dipole Poynting flux for the asymmetric quadratic + linear + shift field
  have h_serrin : ∀ (ρ : ℝ) (a_c c : Vec3) (S : Mat3), 0 < ρ → Sᵀ = S → S.trace = 0 →
      let u : Vec3 → Vec3 := fun x =>
        ![(1 / 2 : ℝ) * x 0 * x 2 + x 0 ^ 2 - (2 / 5 : ℝ) * x 1,
          (3 / 2 : ℝ) * x 1 * x 2 - (2 / 5 : ℝ) * x 0,
          -2 * x 0 * x 2 - x 2 ^ 2 - (3 / 10 : ℝ) * x 0] + S *ᵥ x;
      let w : Vec3 → Vec3 := fun x => u x - c;
      (-spherePoyntingFlux ρ (fun x => vecDot a_c x) w) =
        vecDot a_c (fun i => ballInt3D ρ (fun x => w x i)) ∧
      (c = ballMeanVel ρ u → spherePoyntingFlux ρ (fun x => vecDot a_c x) w = 0) := by
    intro ρ a_c c S hρ hSym hTr
    dsimp only
    set u_q : Vec3 → Vec3 := fun x =>
      ![(1 / 2 : ℝ) * x 0 * x 2 + x 0 ^ 2 - (2 / 5 : ℝ) * x 1,
        (3 / 2 : ℝ) * x 1 * x 2 - (2 / 5 : ℝ) * x 0,
        -2 * x 0 * x 2 - x 2 ^ 2 - (3 / 10 : ℝ) * x 0]
    set u : Vec3 → Vec3 := fun x => u_q x + S *ᵥ x
    set w : Vec3 → Vec3 := fun x => u x - c
    -- Compute ball integral of u_q explicitly: only x₀² in comp 0 and -x₂² in comp 2 survive!
    have hball_uq0 : ballInt3D ρ (fun x => u_q x 0) = (4 * Real.pi / 15) * ρ ^ 5 := by
      have hsplit : (fun x : Vec3 => u_q x 0) =
          fun x => (quadForm x (Matrix.of ![![1, 0, (1 / 2 : ℝ)], ![0, 0, 0], ![0, 0, 0]])) +
            vecDot ![0, -(2 / 5 : ℝ), 0] x := by
        funext x
        simp only [u_q, quadForm, vecDot, Matrix.of_apply, Fin.sum_univ_three,
          Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.head_cons, Matrix.tail_cons]; ring
      rw [hsplit, m37_ballInt3D_add ρ
        (m37_cont_quadForm (Matrix.of ![![1, 0, (1 / 2 : ℝ)], ![0, 0, 0], ![0, 0, 0]]))
        (m37_cont_vecDot ![0, -(2 / 5 : ℝ), 0])]
      have hq : ballInt3D ρ (fun x => quadForm x (Matrix.of ![![1, 0, (1 / 2 : ℝ)], ![0, 0, 0], ![0, 0, 0]])) =
          (4 * Real.pi / 15) * ρ ^ 5 := by
        rw [m37_ballInt3D_homog ρ (le_of_lt hρ) 2 (fun r _ n => by
              simp only [quadForm, Pi.smul_apply, smul_eq_mul, Fin.sum_univ_three]; ring),
          m37_unitSphereInt_quadForm]
        simp; ring
      have hl : ballInt3D ρ (fun x => vecDot ![0, -(2 / 5 : ℝ), 0] x) = 0 := by
        rw [m37_ballInt3D_homog ρ (le_of_lt hρ) 1 (fun r _ n => by
              simp only [m37_vecDot_expand, Pi.smul_apply, smul_eq_mul]; ring),
          m37_unitSphereInt_vecDot, mul_zero]
      rw [hq, hl, add_zero]
    have hball_uq1 : ballInt3D ρ (fun x => u_q x 1) = 0 := by
      have hsplit : (fun x : Vec3 => u_q x 1) =
          fun x => (quadForm x (Matrix.of ![![0, 0, 0], ![0, 0, (3 / 2 : ℝ)], ![0, 0, 0]])) +
            vecDot ![-(2 / 5 : ℝ), 0, 0] x := by
        funext x
        simp only [u_q, quadForm, vecDot, Matrix.of_apply, Fin.sum_univ_three,
          Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.head_cons, Matrix.tail_cons]; ring
      rw [hsplit, m37_ballInt3D_add ρ
        (m37_cont_quadForm (Matrix.of ![![0, 0, 0], ![0, 0, (3 / 2 : ℝ)], ![0, 0, 0]]))
        (m37_cont_vecDot ![-(2 / 5 : ℝ), 0, 0])]
      have hq : ballInt3D ρ (fun x => quadForm x (Matrix.of ![![0, 0, 0], ![0, 0, (3 / 2 : ℝ)], ![0, 0, 0]])) = 0 := by
        rw [m37_ballInt3D_homog ρ (le_of_lt hρ) 2 (fun r _ n => by
              simp only [quadForm, Pi.smul_apply, smul_eq_mul, Fin.sum_univ_three]; ring),
          m37_unitSphereInt_quadForm]
        simp
      have hl : ballInt3D ρ (fun x => vecDot ![-(2 / 5 : ℝ), 0, 0] x) = 0 := by
        rw [m37_ballInt3D_homog ρ (le_of_lt hρ) 1 (fun r _ n => by
              simp only [m37_vecDot_expand, Pi.smul_apply, smul_eq_mul]; ring),
          m37_unitSphereInt_vecDot, mul_zero]
      rw [hq, hl, add_zero]
    have hball_uq2 : ballInt3D ρ (fun x => u_q x 2) = -(4 * Real.pi / 15) * ρ ^ 5 := by
      have hsplit : (fun x : Vec3 => u_q x 2) =
          fun x => (quadForm x (Matrix.of ![![0, 0, -2], ![0, 0, 0], ![0, 0, -1]])) +
            vecDot ![-(3 / 10 : ℝ), 0, 0] x := by
        funext x
        simp only [u_q, quadForm, vecDot, Matrix.of_apply, Fin.sum_univ_three,
          Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.head_cons, Matrix.tail_cons]; ring
      rw [hsplit, m37_ballInt3D_add ρ
        (m37_cont_quadForm (Matrix.of ![![0, 0, -2], ![0, 0, 0], ![0, 0, -1]]))
        (m37_cont_vecDot ![-(3 / 10 : ℝ), 0, 0])]
      have hq : ballInt3D ρ (fun x => quadForm x (Matrix.of ![![0, 0, -2], ![0, 0, 0], ![0, 0, -1]])) =
          -(4 * Real.pi / 15) * ρ ^ 5 := by
        rw [m37_ballInt3D_homog ρ (le_of_lt hρ) 2 (fun r _ n => by
              simp only [quadForm, Pi.smul_apply, smul_eq_mul, Fin.sum_univ_three]; ring),
          m37_unitSphereInt_quadForm]
        simp; ring
      have hl : ballInt3D ρ (fun x => vecDot ![-(3 / 10 : ℝ), 0, 0] x) = 0 := by
        rw [m37_ballInt3D_homog ρ (le_of_lt hρ) 1 (fun r _ n => by
              simp only [m37_vecDot_expand, Pi.smul_apply, smul_eq_mul]; ring),
          m37_unitSphereInt_vecDot, mul_zero]
      rw [hq, hl, add_zero]
    have hcuq : ∀ i : Fin 3, Continuous (fun x : Vec3 => u_q x i) := by
      intro i; fin_cases i
      · change Continuous (fun x : Vec3 => (1 / 2 : ℝ) * x 0 * x 2 + x 0 ^ 2 - (2 / 5 : ℝ) * x 1); fun_prop
      · change Continuous (fun x : Vec3 => (3 / 2 : ℝ) * x 1 * x 2 - (2 / 5 : ℝ) * x 0); fun_prop
      · change Continuous (fun x : Vec3 => -2 * x 0 * x 2 - x 2 ^ 2 - (3 / 10 : ℝ) * x 0); fun_prop
    have hcS : ∀ i : Fin 3, Continuous (fun x : Vec3 => (S *ᵥ x) i) := by
      intro i
      have : (fun x : Vec3 => (S *ᵥ x) i) = fun x => S i 0 * x 0 + S i 1 * x 1 + S i 2 * x 2 := by
        funext x; simp only [Matrix.mulVec, dotProduct, Fin.sum_univ_three]
      rw [this]; fun_prop
    have hball_w : ∀ i : Fin 3,
        ballInt3D ρ (fun x => w x i) =
          ballInt3D ρ (fun x => u_q x i) - (4 * Real.pi / 3) * ρ ^ 3 * c i := by
      intro i
      have h1 : (fun x : Vec3 => w x i) = fun x => (u_q x i + (S *ᵥ x) i) + (-c i) := by
        funext x; simp only [w, u, Pi.sub_apply, Pi.add_apply]; ring
      rw [h1, m37_ballInt3D_add ρ (m37_cont_add (hcuq i) (hcS i)) continuous_const,
        m37_ballInt3D_add ρ (hcuq i) (hcS i), m37_ballInt3D_lin_vec_zero ρ (le_of_lt hρ) S i,
        m37_ballInt3D_const]
      ring
    have hrhs : vecDot a_c (fun i => ballInt3D ρ (fun x => w x i)) =
        (4 * Real.pi / 15) * ρ ^ 5 * (a_c 0 - a_c 2) - (4 * Real.pi / 3) * ρ ^ 3 * vecDot a_c c := by
      rw [m37_vecDot_expand, m37_vecDot_expand, hball_w 0, hball_w 1, hball_w 2,
        hball_uq0, hball_uq1, hball_uq2]
      ring
    -- Compute the surface integral -spherePoyntingFlux ρ (a_c · x) w directly on S²!
    -- On ∂B_ρ: (a_c · ρ n)(w(ρ n) · n) ρ² = ρ³ (a_c · n)(u_q(ρ n) · n + ρ nᵀ S n - c · n)
    -- Terms:
    -- 1. -(c · n)(a_c · n) ρ³ -> -(4π/3) ρ³ (a_c · c)
    -- 2. (a_c · n)(ρ nᵀ S n) ρ³ -> 0 (odd!)
    -- 3. (a_c · n)(u_q_lin(ρ n) · n) ρ³ -> 0 (odd!)
    -- 4. (a_c · n)(u_q_quad(ρ n) · n) ρ³ = ρ⁵ (a_c · n) (n₀³ + (1/2) n₀² n₂ + (3/2) n₁² n₂ - 2 n₀ n₂² - n₂³)
    -- Wait: let's express u_q_quad(n) · n cleanly as (n₀ - n₂) * (...) or integrate via trig15 + poly4!
    -- Check! u_q_quad(n) · n = (n₀² + 1/2 n₀ n₂) n₀ + (3/2 n₁ n₂) n₁ + (-2 n₀ n₂ - n₂²) n₂
    --       = n₀³ - (3/2) n₀ n₂² + (3/2) n₁² n₂ - n₂³ !!
    -- Wait: check! n₀² n₂ / 2 - 2 n₀ n₂² -> NOT combining! Wait: (1/2) n₀ n₂ * n₀ = (1/2) n₀² n₂!
    -- So u_q_quad(n) · n = n₀³ + (1/2) n₀² n₂ + (3/2) n₁² n₂ - 2 n₀ n₂² - n₂³!
    -- Multiply by (a₀ n₀ + a₁ n₁ + a₂ n₂):
    -- Only even powers in n₀, n₁, n₂ survive!
    --   a₀ * (n₀⁴ - 2 n₀² n₂²) -> int_{S²} n₀⁴ = 4π/5, int n₀² n₂² = 4π/15 => a₀ (4π/5 - 8π/15) = (4π/15) a₀ !!
    --   a₁ * (0) = 0 !!
    --   a₂ * ((1/2) n₀² n₂² + (3/2) n₁² n₂² - n₂⁴) -> a₂ ((1/2 + 3/2)(4π/15) - 4π/5) = a₂ (8π/15 - 12π/15) = -(4π/15) a₂ !!
    -- TOTAL = (4π/15) ρ⁵ (a₀ - a₂) - (4π/3) ρ³ (a_c · c)!! EXACT MATCH!!
    have h_lhs : -spherePoyntingFlux ρ (fun x => vecDot a_c x) w =
        (4 * Real.pi / 15) * ρ ^ 5 * (a_c 0 - a_c 2) - (4 * Real.pi / 3) * ρ ^ 3 * vecDot a_c c := by
      unfold spherePoyntingFlux
      rw [neg_neg]
      set M_lin : Mat3 :=
        S + Matrix.of ![![0, -(2 / 5 : ℝ), 0], ![-(2 / 5 : ℝ), 0, 0], ![-(3 / 10 : ℝ), 0, 0]]
      set fA : Vec3 → ℝ := fun n => vecDot a_c n *
        (n 0 ^ 3 + (1 / 2 : ℝ) * n 0 ^ 2 * n 2 + (3 / 2 : ℝ) * n 1 ^ 2 * n 2 -
          2 * n 0 * n 2 ^ 2 - n 2 ^ 3)
      set fB : Vec3 → ℝ := fun n => vecDot a_c n * quadForm n M_lin
      set fC : Vec3 → ℝ := fun n => vecDot a_c n * vecDot c n
      have hcfA : Continuous fA := (m37_cont_vecDot a_c).mul (by fun_prop)
      have hcfB : Continuous fB := (m37_cont_vecDot a_c).mul (m37_cont_quadForm M_lin)
      have hcfC : Continuous fC := (m37_cont_vecDot a_c).mul (m37_cont_vecDot c)
      have hpt : ∀ μ φ : ℝ,
          ρ ^ 2 * (vecDot a_c (sphPoint ρ μ φ) * vecDot (w (sphPoint ρ μ φ)) (sphUnitVec μ φ)) =
          ρ ^ 5 * fA (sphUnitVec μ φ) + (ρ ^ 4 * fB (sphUnitVec μ φ) + (-ρ ^ 3) * fC (sphUnitVec μ φ)) := by
        intro μ φ
        simp only [w, u, u_q, fA, fB, fC, M_lin, sphPoint, sphUnitVec, vecDot, quadForm,
          Matrix.mulVec, dotProduct, Matrix.add_apply, Matrix.of_apply, Pi.add_apply, Pi.sub_apply,
          Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.head_cons, Matrix.tail_cons]
        ring
      simp_rw [hpt]
      have hcA : Continuous (fun n => ρ ^ 5 * fA n) := m37_cont_const_mul _ hcfA
      have hcB : Continuous (fun n => ρ ^ 4 * fB n) := m37_cont_const_mul _ hcfB
      have hcC : Continuous (fun n => (-ρ ^ 3) * fC n) := m37_cont_const_mul _ hcfC
      change unitSphereInt (fun n => ρ ^ 5 * fA n + (ρ ^ 4 * fB n + (-ρ ^ 3) * fC n)) = _
      rw [m37_unitSphereInt_add hcA (m37_cont_add hcB hcC), m37_unitSphereInt_add hcB hcC,
        m37_unitSphereInt_const_mul, m37_unitSphereInt_const_mul, m37_unitSphereInt_const_mul]
      have hB0 : unitSphereInt fB = 0 := m37_unitSphereInt_dot_mul_quadForm a_c M_lin
      have hC_val : unitSphereInt fC = (4 * Real.pi / 3) * vecDot a_c c :=
        m37_unitSphereInt_dot_mul_dot a_c c
      have hA_val : unitSphereInt fA = (4 * Real.pi / 15) * (a_c 0 - a_c 2) := by
        unfold unitSphereInt
        have hμ_eval : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
            (∫ φ in (0 : ℝ)..(2 * Real.pi), fA (sphUnitVec μ φ)) =
            Real.pi * ((3 / 4 : ℝ) * a_c 0) + 0 * μ +
            Real.pi * (-(7 / 2 : ℝ) * a_c 0 + 2 * a_c 2) * μ ^ 2 + 0 * μ ^ 3 +
            Real.pi * ((11 / 4 : ℝ) * a_c 0 - 4 * a_c 2) * μ ^ 4 := by
          intro μ hμ
          have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by
            simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
          have hsq : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith)
          set s := Real.sqrt (1 - μ ^ 2)
          have hptA : ∀ φ : ℝ, fA (sphUnitVec μ φ) =
              (-a_c 2 * μ ^ 4) * (1 : ℝ) +
              (-a_c 0 * s * μ ^ 3 - 2 * a_c 2 * s * μ ^ 3) * Real.cos φ +
              (-a_c 1 * s * μ ^ 3) * Real.sin φ +
              (-2 * a_c 0 * s ^ 2 * μ ^ 2 + (1 / 2 : ℝ) * a_c 2 * s ^ 2 * μ ^ 2) * (Real.cos φ) ^ 2 +
              ((3 / 2 : ℝ) * a_c 2 * s ^ 2 * μ ^ 2) * (Real.sin φ) ^ 2 +
              (-2 * a_c 1 * s ^ 2 * μ ^ 2) * (Real.cos φ * Real.sin φ) +
              ((1 / 2 : ℝ) * a_c 0 * s ^ 3 * μ + a_c 2 * s ^ 3 * μ) * (Real.cos φ) ^ 3 +
              ((3 / 2 : ℝ) * a_c 1 * s ^ 3 * μ) * (Real.sin φ) ^ 3 +
              ((1 / 2 : ℝ) * a_c 1 * s ^ 3 * μ) * ((Real.cos φ) ^ 2 * Real.sin φ) +
              ((3 / 2 : ℝ) * a_c 0 * s ^ 3 * μ) * (Real.cos φ * (Real.sin φ) ^ 2) +
              (a_c 0 * s ^ 4) * (Real.cos φ) ^ 4 +
              (0 : ℝ) * (Real.sin φ) ^ 4 +
              (0 : ℝ) * ((Real.cos φ) ^ 2 * (Real.sin φ) ^ 2) +
              (a_c 1 * s ^ 4) * ((Real.cos φ) ^ 3 * Real.sin φ) +
              (0 : ℝ) * (Real.cos φ * (Real.sin φ) ^ 3) := by
            intro φ
            simp only [fA, vecDot, sphUnitVec, Fin.sum_univ_three, Matrix.cons_val_zero,
              Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, s]
            ring
          simp_rw [hptA]
          rw [m37_int_trig15_2pi]
          have hs4 : s ^ 4 = (1 - μ ^ 2) ^ 2 := by
            calc s ^ 4 = (s ^ 2) ^ 2 := by ring
              _ = (1 - μ ^ 2) ^ 2 := by rw [hsq]
          linear_combination
            Real.pi * (-2 * a_c 0 * μ ^ 2 + 2 * a_c 2 * μ ^ 2) * hsq +
            Real.pi * ((3 / 4 : ℝ) * a_c 0) * hs4
        rw [intervalIntegral.integral_congr hμ_eval, m37_int_poly4_mu]
        ring
      rw [hA_val, hB0, hC_val]; ring
    refine ⟨by rw [h_lhs, hrhs], ?_⟩
    intro hc
    have hzero : ∀ i : Fin 3, ballInt3D ρ (fun x => w x i) = 0 := by
      intro i
      dsimp only [w]
      rw [hc]
      have h1 : (fun x : Vec3 => u x i - ballMeanVel ρ u i) =
          fun x => u x i + (-ballMeanVel ρ u i) := by funext x; ring
      have hcui : Continuous (fun x : Vec3 => u x i) := m37_cont_add (hcuq i) (hcS i)
      rw [show (fun x => (u x - ballMeanVel ρ u) i) = fun x => u x i - ballMeanVel ρ u i by rfl,
        h1, m37_ballInt3D_add ρ hcui continuous_const, m37_ballInt3D_const]
      simp only [ballMeanVel]
      have hρne : ρ ≠ 0 := ne_of_gt hρ
      have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
      field_simp [hρne, hpi]; ring
    have hdot0 : vecDot a_c (fun i => ballInt3D ρ (fun x => w x i)) = 0 := by
      rw [m37_vecDot_expand, hzero 0, hzero 1, hzero 2]; ring
    linarith [h_lhs, hrhs, hdot0]
  -- (d3) Exact Galilean-complete linear-strain advection–Poynting balance
  have h_lin_balance : ∀ (ρ : ℝ) (U₀ g : Vec3) (S P : Mat3), 0 < ρ →
      Sᵀ = S → S.trace = 0 → Pᵀ = P → P.trace = 0 →
      let u : Vec3 → Vec3 := fun x => U₀ + S *ᵥ x
      let p_harm : Vec3 → ℝ := fun x => vecDot g x + (1 / 2 : ℝ) * quadForm x P
      sphereAdvFlux ρ u =
        -(4 * Real.pi * ρ ^ 5 / 15) * invS3 S - (4 * Real.pi * ρ ^ 3 / 3) * quadForm U₀ S ∧
      spherePoyntingFlux ρ p_harm u =
        -(4 * Real.pi * ρ ^ 5 / 15) * hsInner S P - (4 * Real.pi * ρ ^ 3 / 3) * vecDot g U₀ ∧
      sphereAdvFlux ρ u + spherePoyntingFlux ρ p_harm u =
        -(4 * Real.pi * ρ ^ 5 / 15) * (invS3 S + hsInner S P) -
        (4 * Real.pi * ρ ^ 3 / 3) * (quadForm U₀ S + vecDot g U₀) := by
    intro ρ U₀ g S P hρ hSsym hStr hPsym hPtr
    dsimp only
    have hS2_sym : (S * S)ᵀ = S * S := by rw [Matrix.transpose_mul, hSsym]
    have h_adv : sphereAdvFlux ρ (fun x => U₀ + S *ᵥ x) =
        -(4 * Real.pi * ρ ^ 5 / 15) * invS3 S - (4 * Real.pi * ρ ^ 3 / 3) * quadForm U₀ S := by
      unfold sphereAdvFlux
      set f1 : Vec3 → ℝ := fun n => vecDot U₀ n
      set f2 : Vec3 → ℝ := fun n => quadForm n S
      set f3 : Vec3 → ℝ := fun n => vecDot (S *ᵥ U₀) n * vecDot U₀ n
      set f4 : Vec3 → ℝ := fun n => vecDot (S *ᵥ U₀) n * quadForm n S
      set f5 : Vec3 → ℝ := fun n => vecDot U₀ n * quadForm n (S * S)
      set f6 : Vec3 → ℝ := fun n => quadForm n (S * S) * quadForm n S
      have hcf1 : Continuous f1 := m37_cont_vecDot U₀
      have hcf2 : Continuous f2 := m37_cont_quadForm S
      have hcf3 : Continuous f3 := (m37_cont_vecDot (S *ᵥ U₀)).mul (m37_cont_vecDot U₀)
      have hcf4 : Continuous f4 := (m37_cont_vecDot (S *ᵥ U₀)).mul (m37_cont_quadForm S)
      have hcf5 : Continuous f5 := (m37_cont_vecDot U₀).mul (m37_cont_quadForm (S * S))
      have hcf6 : Continuous f6 := (m37_cont_quadForm (S * S)).mul (m37_cont_quadForm S)
      have hpt : ∀ μ φ : ℝ,
          let n := sphUnitVec μ φ
          ρ ^ 2 * ((1 / 2 : ℝ) * vecSqNorm (U₀ + S *ᵥ sphPoint ρ μ φ) *
            vecDot (U₀ + S *ᵥ sphPoint ρ μ φ) n) =
          ((1 / 2 : ℝ) * ρ ^ 2 * vecSqNorm U₀) * f1 n +
          (((1 / 2 : ℝ) * ρ ^ 3 * vecSqNorm U₀) * f2 n +
          (ρ ^ 3 * f3 n + (ρ ^ 4 * f4 n +
          (((1 / 2 : ℝ) * ρ ^ 4) * f5 n + ((1 / 2 : ℝ) * ρ ^ 5) * f6 n)))) := by
        intro μ φ; dsimp only [f1, f2, f3, f4, f5, f6]
        rw [m37_sphPoint_eq_smul, Matrix.mulVec_smul]
        set n := sphUnitVec μ φ
        have hdot1 : vecDot U₀ (S *ᵥ n) = vecDot (S *ᵥ U₀) n := m37_vecDot_mulVec_sym hSsym U₀ n
        have hsqS : vecSqNorm (S *ᵥ n) = quadForm n (S * S) := m37_vecSqNorm_mulVec_sym hSsym n
        have hqS : vecDot (S *ᵥ n) n = quadForm n S := by
          rw [← m37_vecDot_mulVec_sym hSsym n n, ← m37_quadForm_eq_vecDot]
        have hexp_sq : vecSqNorm (U₀ + ρ • (S *ᵥ n)) =
            vecSqNorm U₀ + 2 * ρ * vecDot (S *ᵥ U₀) n + ρ ^ 2 * quadForm n (S * S) := by
          rw [← hdot1, ← hsqS]
          simp only [m37_vecSqNorm_expand, m37_vecDot_expand, Pi.add_apply, Pi.smul_apply,
            smul_eq_mul]; ring
        have hexp_dot : vecDot (U₀ + ρ • (S *ᵥ n)) n = vecDot U₀ n + ρ * quadForm n S := by
          rw [← hqS]
          simp only [m37_vecDot_expand, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
        rw [hexp_sq, hexp_dot]; ring
      simp_rw [hpt]
      have hc1 : Continuous (fun n => ((1 / 2 : ℝ) * ρ ^ 2 * vecSqNorm U₀) * f1 n) :=
        m37_cont_const_mul _ hcf1
      have hc2 : Continuous (fun n => ((1 / 2 : ℝ) * ρ ^ 3 * vecSqNorm U₀) * f2 n) :=
        m37_cont_const_mul _ hcf2
      have hc3 : Continuous (fun n => ρ ^ 3 * f3 n) := m37_cont_const_mul _ hcf3
      have hc4 : Continuous (fun n => ρ ^ 4 * f4 n) := m37_cont_const_mul _ hcf4
      have hc5 : Continuous (fun n => ((1 / 2 : ℝ) * ρ ^ 4) * f5 n) := m37_cont_const_mul _ hcf5
      have hc6 : Continuous (fun n => ((1 / 2 : ℝ) * ρ ^ 5) * f6 n) := m37_cont_const_mul _ hcf6
      change -(unitSphereInt (fun n =>
        ((1 / 2 : ℝ) * ρ ^ 2 * vecSqNorm U₀) * f1 n +
        (((1 / 2 : ℝ) * ρ ^ 3 * vecSqNorm U₀) * f2 n +
        (ρ ^ 3 * f3 n + (ρ ^ 4 * f4 n +
        (((1 / 2 : ℝ) * ρ ^ 4) * f5 n + ((1 / 2 : ℝ) * ρ ^ 5) * f6 n)))))) = _
      rw [m37_unitSphereInt_add hc1
            (m37_cont_add hc2 (m37_cont_add hc3 (m37_cont_add hc4 (m37_cont_add hc5 hc6)))),
        m37_unitSphereInt_add hc2 (m37_cont_add hc3 (m37_cont_add hc4 (m37_cont_add hc5 hc6))),
        m37_unitSphereInt_add hc3 (m37_cont_add hc4 (m37_cont_add hc5 hc6)),
        m37_unitSphereInt_add hc4 (m37_cont_add hc5 hc6),
        m37_unitSphereInt_add hc5 hc6,
        m37_unitSphereInt_const_mul, m37_unitSphereInt_const_mul, m37_unitSphereInt_const_mul,
        m37_unitSphereInt_const_mul, m37_unitSphereInt_const_mul, m37_unitSphereInt_const_mul]
      dsimp only [f1, f2, f3, f4, f5, f6]
      rw [m37_unitSphereInt_vecDot, m37_unitSphereInt_quadForm, m37_unitSphereInt_dot_mul_dot,
        m37_unitSphereInt_dot_mul_quadForm, m37_unitSphereInt_dot_mul_quadForm,
        m37_unitSphereInt_quadForm_mul hS2_sym hSsym, hStr]
      have hdotS : vecDot (S *ᵥ U₀) U₀ = quadForm U₀ S := by
        rw [← m37_vecDot_mulVec_sym hSsym U₀ U₀, ← m37_quadForm_eq_vecDot]
      have hhsS3 : hsInner (S * S) S = invS3 S := by
        unfold hsInner invS3; rw [hS2_sym]
      rw [hdotS, hhsS3]; ring
    have h_poynt : spherePoyntingFlux ρ (fun x => vecDot g x + (1 / 2 : ℝ) * quadForm x P)
        (fun x => U₀ + S *ᵥ x) =
        -(4 * Real.pi * ρ ^ 5 / 15) * hsInner S P - (4 * Real.pi * ρ ^ 3 / 3) * vecDot g U₀ := by
      unfold spherePoyntingFlux
      set g1 : Vec3 → ℝ := fun n => vecDot g n * vecDot U₀ n
      set g2 : Vec3 → ℝ := fun n => vecDot g n * quadForm n S
      set g3 : Vec3 → ℝ := fun n => vecDot U₀ n * quadForm n P
      set g4 : Vec3 → ℝ := fun n => quadForm n P * quadForm n S
      have hcg1 : Continuous g1 := (m37_cont_vecDot g).mul (m37_cont_vecDot U₀)
      have hcg2 : Continuous g2 := (m37_cont_vecDot g).mul (m37_cont_quadForm S)
      have hcg3 : Continuous g3 := (m37_cont_vecDot U₀).mul (m37_cont_quadForm P)
      have hcg4 : Continuous g4 := (m37_cont_quadForm P).mul (m37_cont_quadForm S)
      have hpt : ∀ μ φ : ℝ,
          let n := sphUnitVec μ φ
          ρ ^ 2 * ((vecDot g (sphPoint ρ μ φ) + (1 / 2 : ℝ) * quadForm (sphPoint ρ μ φ) P) *
            vecDot (U₀ + S *ᵥ sphPoint ρ μ φ) n) =
          ρ ^ 3 * g1 n + (ρ ^ 4 * g2 n +
            (((1 / 2 : ℝ) * ρ ^ 4) * g3 n + ((1 / 2 : ℝ) * ρ ^ 5) * g4 n)) := by
        intro μ φ; dsimp only [g1, g2, g3, g4]
        rw [m37_sphPoint_eq_smul, Matrix.mulVec_smul]
        set n := sphUnitVec μ φ
        have hqS : vecDot (S *ᵥ n) n = quadForm n S := by
          rw [← m37_vecDot_mulVec_sym hSsym n n, ← m37_quadForm_eq_vecDot]
        have h1 : vecDot g (ρ • n) = ρ * vecDot g n := by
          simp only [m37_vecDot_expand, Pi.smul_apply, smul_eq_mul]; ring
        have h2 : quadForm (ρ • n) P = ρ ^ 2 * quadForm n P := by
          simp only [quadForm, Pi.smul_apply, smul_eq_mul, Fin.sum_univ_three]; ring
        have h3 : vecDot (U₀ + ρ • (S *ᵥ n)) n = vecDot U₀ n + ρ * quadForm n S := by
          rw [← hqS]; simp only [m37_vecDot_expand, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
        rw [h1, h2, h3]; ring
      simp_rw [hpt]
      have hc1 : Continuous (fun n => ρ ^ 3 * g1 n) := m37_cont_const_mul _ hcg1
      have hc2 : Continuous (fun n => ρ ^ 4 * g2 n) := m37_cont_const_mul _ hcg2
      have hc3 : Continuous (fun n => ((1 / 2 : ℝ) * ρ ^ 4) * g3 n) := m37_cont_const_mul _ hcg3
      have hc4 : Continuous (fun n => ((1 / 2 : ℝ) * ρ ^ 5) * g4 n) := m37_cont_const_mul _ hcg4
      change -(unitSphereInt (fun n =>
        ρ ^ 3 * g1 n + (ρ ^ 4 * g2 n +
          (((1 / 2 : ℝ) * ρ ^ 4) * g3 n + ((1 / 2 : ℝ) * ρ ^ 5) * g4 n)))) = _
      rw [m37_unitSphereInt_add hc1 (m37_cont_add hc2 (m37_cont_add hc3 hc4)),
        m37_unitSphereInt_add hc2 (m37_cont_add hc3 hc4),
        m37_unitSphereInt_add hc3 hc4,
        m37_unitSphereInt_const_mul, m37_unitSphereInt_const_mul,
        m37_unitSphereInt_const_mul, m37_unitSphereInt_const_mul]
      dsimp only [g1, g2, g3, g4]
      rw [m37_unitSphereInt_dot_mul_dot, m37_unitSphereInt_dot_mul_quadForm,
        m37_unitSphereInt_dot_mul_quadForm, m37_unitSphereInt_quadForm_mul hPsym hSsym, hPtr]
      have hcomm : hsInner P S = hsInner S P := by
        rw [m37_hsInner_expand, m37_hsInner_expand]; ring
      rw [hcomm]; ring
    exact ⟨h_adv, h_poynt, by rw [h_adv, h_poynt]; ring⟩
  refine ⟨h_p_loc, h_u_rot, h_serrin, ?_, h_lin_balance, ?_⟩
  · -- (d2) Standalone sharp ℓ = 2 quadrupole Poynting ceiling + exact equality attainment
    intro ρ P hρ hSym hTr
    have hPx_sq := m37_ballInt3D_lin_sq ρ (le_of_lt hρ) P hSym
    have hcP : Continuous (fun x : Vec3 => P *ᵥ x) := by
      refine continuous_pi fun i => ?_
      have : (fun x : Vec3 => (P *ᵥ x) i) = fun x => P i 0 * x 0 + P i 1 * x 1 + P i 2 * x 2 := by
        funext x; simp only [Matrix.mulVec, dotProduct, Fin.sum_univ_three]
      rw [this]; fun_prop
    refine ⟨hPx_sq, ?_, ?_⟩
    · intro u hcu
      dsimp only
      have hcs := m37_ballVecInner_sq_le (le_of_lt hρ) hcP hcu
      rw [hPx_sq] at hcs
      have hE_eq : ballInt3D ρ (fun x => vecSqNorm (u x)) = 2 * ballKineticEnergy ρ u := by
        unfold ballKineticEnergy; ring
      rw [hE_eq] at hcs
      have hEnn : 0 ≤ ballKineticEnergy ρ u := by
        unfold ballKineticEnergy
        have := m37_ballInt3D_nonneg (f := fun x => vecSqNorm (u x)) (le_of_lt hρ)
          (fun x => by rw [m37_vecSqNorm_expand]; positivity)
        linarith
      have hPnn : 0 ≤ hsNormSq P := hsNormSq_nonneg P
      set Rhs := Real.sqrt (8 * Real.pi / 15) * (ρ ^ 2 * Real.sqrt ρ) *
        Real.sqrt (hsNormSq P) * Real.sqrt (ballKineticEnergy ρ u)
      have hRhs_nn : 0 ≤ Rhs := by positivity
      have hRhs_sq : Rhs ^ 2 = (4 * Real.pi / 15) * ρ ^ 5 * hsNormSq P * (2 * ballKineticEnergy ρ u) := by
        dsimp [Rhs]
        rw [mul_pow, mul_pow, mul_pow, mul_pow, Real.sq_sqrt (by positivity),
          Real.sq_sqrt (le_of_lt hρ), Real.sq_sqrt hPnn, Real.sq_sqrt hEnn]
        ring
      rw [abs_neg]
      have habs_sq : |ballVecInner ρ (fun x => P *ᵥ x) u| ^ 2 ≤ Rhs ^ 2 := by
        rw [sq_abs, hRhs_sq]; exact hcs
      nlinarith [abs_nonneg (ballVecInner ρ (fun x => P *ᵥ x) u)]
    · intro α hα
      dsimp only
      have hlin := (h_lin_balance ρ 0 0 ((-α) • P) P hρ
        (by rw [Matrix.transpose_smul, hSym])
        (by rw [Matrix.trace_smul, hTr, smul_zero]) hSym hTr).2.1
      have hu_eq : (fun x : Vec3 => (0 : Vec3) + ((-α) • P) *ᵥ x) = fun x => (-α) • (P *ᵥ x) := by
        funext x; ext i
        simp only [zero_add, Matrix.mulVec, dotProduct, Matrix.smul_apply, Pi.smul_apply,
          smul_eq_mul, Fin.sum_univ_three]; ring
      have hp_eq : (fun x : Vec3 => vecDot (0 : Vec3) x + (1 / 2 : ℝ) * quadForm x P) =
          fun x => (1 / 2 : ℝ) * quadForm x P := by
        funext x; simp [m37_vecDot_expand]
      rw [hu_eq, hp_eq] at hlin
      have hhs_smul : hsInner ((-α) • P) P = (-α) * hsNormSq P := by
        simp only [m37_hsInner_expand, m37_hsNormSq_expand, Matrix.smul_apply, smul_eq_mul]; ring
      have hdot0 : vecDot (0 : Vec3) (0 : Vec3) = 0 := by simp [m37_vecDot_expand]
      rw [hhs_smul, hdot0] at hlin
      have hsurf : spherePoyntingFlux ρ (fun x => (1 / 2 : ℝ) * quadForm x P)
          (fun x => (-α) • (P *ᵥ x)) = α * (4 * Real.pi / 15) * ρ ^ 5 * hsNormSq P := by
        linarith
      have hvol : -ballVecInner ρ (fun x => P *ᵥ x) (fun x => (-α) • (P *ᵥ x)) =
          α * (4 * Real.pi / 15) * ρ ^ 5 * hsNormSq P := by
        unfold ballVecInner
        have hpt : (fun x => vecDot (P *ᵥ x) ((-α) • (P *ᵥ x))) =
            fun x => (-α) * vecSqNorm (P *ᵥ x) := by
          funext x; simp only [m37_vecDot_expand, m37_vecSqNorm_expand, Pi.smul_apply, smul_eq_mul]; ring
        rw [hpt, m37_ballInt3D_const_mul, hPx_sq]; ring
      have hE_opt : ballKineticEnergy ρ (fun x => (-α) • (P *ᵥ x)) =
          α ^ 2 * (2 * Real.pi / 15) * ρ ^ 5 * hsNormSq P := by
        unfold ballKineticEnergy
        have hpt : (fun x => vecSqNorm ((-α) • (P *ᵥ x))) = fun x => α ^ 2 * vecSqNorm (P *ᵥ x) := by
          funext x; simp only [m37_vecSqNorm_expand, Pi.smul_apply, smul_eq_mul]; ring
        rw [hpt, m37_ballInt3D_const_mul, hPx_sq]; ring
      refine ⟨by rw [hsurf, hvol], hsurf, ?_⟩
      rw [hsurf, hE_opt]
      have hPnn : 0 ≤ hsNormSq P := hsNormSq_nonneg P
      have hL_nn : 0 ≤ α * (4 * Real.pi / 15) * ρ ^ 5 * hsNormSq P := by positivity
      have hR_nn : 0 ≤ Real.sqrt (8 * Real.pi / 15) * (ρ ^ 2 * Real.sqrt ρ) *
          Real.sqrt (hsNormSq P) * Real.sqrt (α ^ 2 * (2 * Real.pi / 15) * ρ ^ 5 * hsNormSq P) := by
        positivity
      have hsq_eq : (α * (4 * Real.pi / 15) * ρ ^ 5 * hsNormSq P) ^ 2 =
          (Real.sqrt (8 * Real.pi / 15) * (ρ ^ 2 * Real.sqrt ρ) *
            Real.sqrt (hsNormSq P) * Real.sqrt (α ^ 2 * (2 * Real.pi / 15) * ρ ^ 5 * hsNormSq P)) ^ 2 := by
        simp only [mul_pow, Real.sq_sqrt (by positivity : (0 : ℝ) ≤ 8 * Real.pi / 15),
          Real.sq_sqrt (le_of_lt hρ), Real.sq_sqrt hPnn,
          Real.sq_sqrt (by positivity : (0 : ℝ) ≤ α ^ 2 * (2 * Real.pi / 15) * ρ ^ 5 * hsNormSq P)]
        ring
      nlinarith
  · -- Explicit U₀ ≠ 0 sign-flip witness on biaxial S_bi = diag(1, 1, -2)
    let S_bi : Mat3 := Matrix.diagonal ![1, 1, -2]
    have hSsym : S_biᵀ = S_bi := by ext i j; fin_cases i <;> fin_cases j <;> simp [S_bi]
    have hStr : S_bi.trace = 0 := by simp [S_bi, Fin.sum_univ_three]; norm_num
    have hS3 : invS3 S_bi = -6 := by
      simp [invS3, S_bi, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three]; norm_num
    have h0 := (h_lin_balance 1 0 0 S_bi 0 (by norm_num) hSsym hStr (by simp) (by simp)).2.2
    have hU := (h_lin_balance 1 ![2, 0, 0] 0 S_bi 0 (by norm_num) hSsym hStr (by simp) (by simp)).2.2
    have hp0 : (fun x : Vec3 => vecDot (0 : Vec3) x + (1 / 2 : ℝ) * quadForm x (0 : Mat3)) =
        fun _ => (0 : ℝ) := by funext x; simp [m37_vecDot_expand, quadForm]
    have hu0 : (fun x : Vec3 => (0 : Vec3) + S_bi *ᵥ x) = fun x => S_bi *ᵥ x := by funext x; simp
    have hhs0 : hsInner S_bi 0 = 0 := by simp [m37_hsInner_expand]
    have hq0 : quadForm (0 : Vec3) S_bi = 0 := by simp [quadForm]
    have hqU : quadForm ![2, 0, 0] S_bi = 4 := by simp [quadForm, S_bi, Fin.sum_univ_three]; norm_num
    have hd0 : vecDot (0 : Vec3) (0 : Vec3) = 0 := by simp [m37_vecDot_expand]
    have hdU : vecDot (0 : Vec3) ![2, 0, 0] = 0 := by simp [m37_vecDot_expand]
    rw [hp0, hu0, hS3, hhs0, hq0, hd0] at h0
    rw [hp0, hS3, hhs0, hqU, hdU] at hU
    exact ⟨by linarith [Real.pi_pos], by linarith [Real.pi_pos]⟩

/-- **Theorem 101 (`galilean_kinetic_retention_and_poynting_focusing_barriers`).**
*Gate A, `GS-8` hardened:* Harmonic velocity nested-ball ceilings (`1/8`, `1/32`, general `2^{-(2m+3)}`)
upgraded to Galilean-invariant variance energy `E^var` with zero `u_harm(0) = 0` gauge fixing;
chart-local 1D tube (`< 1/2`) & planar-sheet (`< 1/4`) ceilings with Referee-A-corrected `HasDerivAt`
radial derivative `(d/dr)((2/r) E_{B_r}) > 0` and Galilean invariance; `GS-8` variance-energy `15/16`
irrotational orthogonality floor + Referee A CE 3 rotational-harmonic counter-witness; and chart-local
Poynting selection rules, standalone sharp `ℓ = 2` quadrupole ceiling with exact attainment,
`GS-8` Galilean-complete linear-strain advection–Poynting balance with sign-flip witness, and
Serrin accelerating-frame inertial flux vanishing in the ball-mean frame. -/
theorem galilean_kinetic_retention_and_poynting_focusing_barriers :
    -- Part 101(a)
    ((∀ (r : ℝ) (m : ℕ) (u : Vec3 → Vec3), 0 < r →
        (∀ (ρ : ℝ), 0 ≤ ρ → ∀ n : Vec3, u (ρ • n) = (ρ ^ m) • u n) →
        ballKineticEnergy r u =
          (r ^ (2 * m + 3) / (2 * ((2 * m : ℝ) + 3))) * unitSphereInt (fun n => vecSqNorm (u n)) ∧
        (2 : ℝ) ^ (2 * m + 3) * ballKineticEnergy (r / 2) u = ballKineticEnergy r u) ∧
      (∀ (r : ℝ) (m M : ℕ) (modes : ℕ → Vec3 → Vec3), 0 < r →
        (∀ k, Continuous (modes k)) →
        (∀ k (ρ : ℝ), 0 ≤ ρ → ∀ n : Vec3, modes k (ρ • n) = (ρ ^ k) • modes k n) →
        (∀ j k, j ≠ k → unitSphereInt (fun n => vecDot (modes j n) (modes k n)) = 0) →
        let u_harm : Vec3 → Vec3 := fun x => ∑ k ∈ Finset.Icc m M, modes k x
        (2 : ℝ) ^ (2 * m + 3) * ballKineticEnergy (r / 2) u_harm ≤ ballKineticEnergy r u_harm ∧
        (m = 0 → 8 * ballKineticEnergy (r / 2) u_harm ≤ ballKineticEnergy r u_harm) ∧
        (m = 1 → 32 * ballKineticEnergy (r / 2) u_harm ≤ ballKineticEnergy r u_harm)) ∧
      (∀ (r : ℝ) (M : ℕ) (U₀ : Vec3) (modes : ℕ → Vec3 → Vec3), 0 < r →
        (∀ k, Continuous (modes k)) →
        (∀ k (ρ : ℝ), 0 ≤ ρ → ∀ n : Vec3, modes k (ρ • n) = (ρ ^ k) • modes k n) →
        (∀ k, 1 ≤ k → ∀ i : Fin 3, unitSphereInt (fun n => modes k n i) = 0) →
        (∀ j k, j ≠ k → unitSphereInt (fun n => vecDot (modes j n) (modes k n)) = 0) →
        let u_tilde : Vec3 → Vec3 := fun x => ∑ k ∈ Finset.Icc 1 M, modes k x
        let u_harm : Vec3 → Vec3 := fun x => U₀ + u_tilde x
        ballMeanVel (r / 2) u_harm = U₀ ∧
        ballMeanVel r u_harm = U₀ ∧
        (∀ c : Vec3, ballVarEnergy r (fun x => u_harm x + c) = ballVarEnergy r u_harm) ∧
        ballKineticEnergy r u_harm = ballVarEnergy r u_harm + (2 * Real.pi / 3) * r ^ 3 * vecSqNorm U₀ ∧
        32 * ballVarEnergy (r / 2) u_harm ≤ ballVarEnergy r u_harm) ∧
      (∀ (r : ℝ) (U₀ : Vec3) (S : Mat3), 0 < r → Sᵀ = S →
        let u_lin : Vec3 → Vec3 := fun x => U₀ + S *ᵥ x
        ballMeanVel (r / 2) u_lin = U₀ ∧
        ballMeanVel r u_lin = U₀ ∧
        ballVarEnergy r u_lin = (2 * Real.pi / 15) * r ^ 5 * hsNormSq S ∧
        32 * ballVarEnergy (r / 2) u_lin = ballVarEnergy r u_lin ∧
        (U₀ ≠ 0 → ballVarEnergy r u_lin < ballKineticEnergy r u_lin ∧
          ballKineticEnergy r u_lin < 32 * ballKineticEnergy (r / 2) u_lin))) ∧
    -- Part 101(b)
    ((∀ (r s : ℝ), 0 < r → 0 < s → s ≤ r / 2 →
        Real.sqrt ((r / 2) ^ 2 - s ^ 2) < (1 / 2 : ℝ) * Real.sqrt (r ^ 2 - s ^ 2)) ∧
      (∀ (r : ℝ) (F : ℝ → ℝ), 0 < r → Continuous F → (∀ s, 0 ≤ F s) →
        0 < tubeBallEnergy r F →
        tubeBallEnergy (r / 2) F < (1 / 2 : ℝ) * tubeBallEnergy r F) ∧
      (∀ (r s : ℝ), 0 ≤ s → s < r →
        HasDerivAt (fun ρ : ℝ => 2 * Real.sqrt (ρ ^ 2 - s ^ 2) / ρ)
          (2 * s ^ 2 / (r ^ 2 * Real.sqrt (r ^ 2 - s ^ 2))) r) ∧
      (∀ (r : ℝ) (F F' : ℝ → ℝ), 0 < r → Continuous F → Continuous F' →
        (∀ x, HasDerivAt F (F' x) x) → (∀ s, 0 ≤ F s) → 0 < tubeBallEnergy r F →
        HasDerivAt (fun ρ : ℝ => (2 / ρ) * tubeBallEnergy ρ F)
          (2 * r * ∫ θ in (0 : ℝ)..(Real.pi / 2), (Real.sin θ) ^ 3 * F (r * Real.sin θ)) r ∧
        0 < 2 * r * ∫ θ in (0 : ℝ)..(Real.pi / 2), (Real.sin θ) ^ 3 * F (r * Real.sin θ)) ∧
      (∀ (r : ℝ) (G : ℝ → ℝ), 0 < r → Continuous G → (∀ z, 0 ≤ G z) →
        0 < sheetBallEnergy r G →
        sheetBallEnergy (r / 2) G < (1 / 4 : ℝ) * sheetBallEnergy r G) ∧
      (∀ (u : Vec3 → Vec3) (e c x : Vec3),
        (∀ i : Fin 3, HasDerivAt (fun t : ℝ => u (x + t • e) i) 0 0) →
        (∀ i : Fin 3, HasDerivAt (fun t : ℝ => (u (x + t • e) - c) i) 0 0))) ∧
    -- Part 101(c)
    ((∀ (r : ℝ) (U₀ : Vec3) (u_in u_harm : Vec3 → Vec3), 0 < r →
        Continuous u_in → Continuous u_harm →
        (∀ x : Vec3, (r / 2) ^ 2 ≤ vecSqNorm x → u_in x = 0) →
        (∀ i : Fin 3, ballInt3D (r / 2) (fun x => u_in x i) = 0) →
        ballMeanVel (r / 2) u_harm = U₀ →
        ballMeanVel r u_harm = U₀ →
        32 * ballVarEnergy (r / 2) u_harm ≤ ballVarEnergy r u_harm →
        ballVecInner (r / 2) u_in (fun x => u_harm x - U₀) = 0 →
        let u : Vec3 → Vec3 := fun x => u_in x + u_harm x
        ballMeanVel (r / 2) u = U₀ ∧
        ballMeanVel r u = U₀ ∧
        ballVarEnergy (r / 2) u = ballKineticEnergy (r / 2) u_in + ballVarEnergy (r / 2) u_harm ∧
        ballVarEnergy r u = ballKineticEnergy (r / 2) u_in + ballVarEnergy r u_harm ∧
        (∀ W₀ : Vec3,
          ballVarEnergy (r / 2) (fun x => u x + W₀) = ballVarEnergy (r / 2) u ∧
          ballVarEnergy r (fun x => u x + W₀) = ballVarEnergy r u) ∧
        (ballVarEnergy (r / 2) u ≥ (1 / 2 : ℝ) * ballVarEnergy r u ↔
          ballKineticEnergy (r / 2) u_in ≥
            ballVarEnergy r u_harm - 2 * ballVarEnergy (r / 2) u_harm) ∧
        (ballVarEnergy (r / 2) u ≥ (1 / 2 : ℝ) * ballVarEnergy r u →
          ballKineticEnergy (r / 2) u_in ≥ (15 / 16 : ℝ) * ballVarEnergy r u_harm)) ∧
      (let u_h := ce3HarmRotVel
       let u_in := ce3CompactSwirlVel
       let u : Vec3 → Vec3 := fun x => u_in x + u_h x
       (∀ x y z : ℝ,
         let bp := if x ^ 2 + y ^ 2 + z ^ 2 ≤ (1 / 4 : ℝ) then -2 * ((1 / 4 : ℝ) - (x ^ 2 + y ^ 2 + z ^ 2)) else 0
         HasDerivAt (fun s => u_in ![s, y, z] 0) (420 * (-y) * bp * (2 * x)) x ∧
         HasDerivAt (fun s => u_in ![x, s, z] 1) (420 * x * bp * (2 * y)) y ∧
         HasDerivAt (fun s => u_in ![x, y, s] 2) 0 z ∧
         420 * (-y) * bp * (2 * x) + 420 * x * bp * (2 * y) + 0 = 0) ∧
       (∀ x : Vec3, (1 / 2 : ℝ) ^ 2 ≤ vecSqNorm x → u_in x = 0) ∧
       ballMeanVel (1 / 2) u_h = 0 ∧ ballMeanVel 1 u_h = 0 ∧
       ballMeanVel (1 / 2) u = 0 ∧ ballMeanVel 1 u = 0 ∧
       ballKineticEnergy 1 u_h = (4 * Real.pi / 15) ∧
       ballKineticEnergy (1 / 2) u_h = (Real.pi / 120) ∧
       ballKineticEnergy (1 / 2) u_in = (35 * Real.pi / 143) ∧
       ballVecInner (1 / 2) u_in u_h = (Real.pi / 18) ∧
       (1 / 2 : ℝ) * ballVarEnergy 1 u < ballVarEnergy (1 / 2) u ∧
       ballKineticEnergy (1 / 2) u_in < (15 / 16 : ℝ) * ballVarEnergy 1 u_h)) ∧
    -- Part 101(d)
    ((∀ (ρ : ℝ) (p_loc : Vec3 → ℝ) (u : Vec3 → Vec3),
        (∀ μ ∈ Set.uIcc (-1 : ℝ) 1, ∀ φ, p_loc (sphPoint ρ μ φ) = 0) →
        spherePoyntingFlux ρ p_loc u = 0) ∧
      (∀ (ρ : ℝ) (p_harm : Vec3 → ℝ) (u_rot : Vec3 → Vec3),
        (∀ μ ∈ Set.uIcc (-1 : ℝ) 1, ∀ φ,
          vecDot (u_rot (sphPoint ρ μ φ)) (sphUnitVec μ φ) = 0) →
        spherePoyntingFlux ρ p_harm u_rot = 0) ∧
      (∀ (ρ : ℝ) (a_c c : Vec3) (S : Mat3), 0 < ρ → Sᵀ = S → S.trace = 0 →
        let u : Vec3 → Vec3 := fun x =>
          ![(1 / 2 : ℝ) * x 0 * x 2 + x 0 ^ 2 - (2 / 5 : ℝ) * x 1,
            (3 / 2 : ℝ) * x 1 * x 2 - (2 / 5 : ℝ) * x 0,
            -2 * x 0 * x 2 - x 2 ^ 2 - (3 / 10 : ℝ) * x 0] + S *ᵥ x;
        let w : Vec3 → Vec3 := fun x => u x - c;
        (-spherePoyntingFlux ρ (fun x => vecDot a_c x) w) =
          vecDot a_c (fun i => ballInt3D ρ (fun x => w x i)) ∧
        (c = ballMeanVel ρ u → spherePoyntingFlux ρ (fun x => vecDot a_c x) w = 0)) ∧
      (∀ (ρ : ℝ) (P : Mat3), 0 < ρ → Pᵀ = P → P.trace = 0 →
        ballInt3D ρ (fun x => vecSqNorm (P *ᵥ x)) = (4 * Real.pi / 15) * ρ ^ 5 * hsNormSq P ∧
        (∀ (u : Vec3 → Vec3), Continuous u →
          let Φ_vol := -ballVecInner ρ (fun x => P *ᵥ x) u;
          |Φ_vol| ≤ Real.sqrt (8 * Real.pi / 15) * (ρ ^ 2 * Real.sqrt ρ) *
            Real.sqrt (hsNormSq P) * Real.sqrt (ballKineticEnergy ρ u)) ∧
        (∀ α : ℝ, 0 ≤ α →
          let u_opt : Vec3 → Vec3 := fun x => (-α) • (P *ᵥ x)
          let p2 : Vec3 → ℝ := fun x => (1 / 2 : ℝ) * quadForm x P
          spherePoyntingFlux ρ p2 u_opt = -ballVecInner ρ (fun x => P *ᵥ x) u_opt ∧
          spherePoyntingFlux ρ p2 u_opt = α * (4 * Real.pi / 15) * ρ ^ 5 * hsNormSq P ∧
          spherePoyntingFlux ρ p2 u_opt =
            Real.sqrt (8 * Real.pi / 15) * (ρ ^ 2 * Real.sqrt ρ) *
              Real.sqrt (hsNormSq P) * Real.sqrt (ballKineticEnergy ρ u_opt))) ∧
      (∀ (ρ : ℝ) (U₀ g : Vec3) (S P : Mat3), 0 < ρ →
        Sᵀ = S → S.trace = 0 → Pᵀ = P → P.trace = 0 →
        let u : Vec3 → Vec3 := fun x => U₀ + S *ᵥ x
        let p_harm : Vec3 → ℝ := fun x => vecDot g x + (1 / 2 : ℝ) * quadForm x P
        sphereAdvFlux ρ u =
          -(4 * Real.pi * ρ ^ 5 / 15) * invS3 S - (4 * Real.pi * ρ ^ 3 / 3) * quadForm U₀ S ∧
        spherePoyntingFlux ρ p_harm u =
          -(4 * Real.pi * ρ ^ 5 / 15) * hsInner S P - (4 * Real.pi * ρ ^ 3 / 3) * vecDot g U₀ ∧
        sphereAdvFlux ρ u + spherePoyntingFlux ρ p_harm u =
          -(4 * Real.pi * ρ ^ 5 / 15) * (invS3 S + hsInner S P) -
          (4 * Real.pi * ρ ^ 3 / 3) * (quadForm U₀ S + vecDot g U₀)) ∧
      (let S_bi : Mat3 := Matrix.diagonal ![1, 1, -2]
       let p0 : Vec3 → ℝ := fun _ => 0
       0 < sphereAdvFlux 1 (fun x => S_bi *ᵥ x) + spherePoyntingFlux 1 p0 (fun x => S_bi *ᵥ x) ∧
       sphereAdvFlux 1 (fun x => ![2, 0, 0] + S_bi *ᵥ x) +
         spherePoyntingFlux 1 p0 (fun x => ![2, 0, 0] + S_bi *ᵥ x) < 0)) :=
  ⟨thm101_part_a, thm101_part_b, thm101_part_c, thm101_part_d⟩

-- ============================================================================
-- Shared Fubini & Annular Integral Helpers for Theorems 102–105
-- ============================================================================

private lemma m37_intervalIntegral_swap_cont {a b c d : ℝ} (hab : a ≤ b) (hcd : c ≤ d)
    {g : ℝ → ℝ → ℝ}
    (hg : ContinuousOn (fun p : ℝ × ℝ => g p.1 p.2) (Set.Icc a b ×ˢ Set.Icc c d)) :
    (∫ x in a..b, ∫ y in c..d, g x y) = (∫ y in c..d, ∫ x in a..b, g x y) := by
  have hIoc_sub : Set.Ioc a b ×ˢ Set.Ioc c d ⊆ Set.Icc a b ×ˢ Set.Icc c d :=
    Set.prod_mono Set.Ioc_subset_Icc_self Set.Ioc_subset_Icc_self
  have hcomp : IsCompact (Set.Icc a b ×ˢ Set.Icc c d) := isCompact_Icc.prod isCompact_Icc
  have hint_prod : Integrable (fun p : ℝ × ℝ => g p.1 p.2)
      ((volume.restrict (Set.Ioc a b)).prod (volume.restrict (Set.Ioc c d))) := by
    have h1 : IntegrableOn (fun p : ℝ × ℝ => g p.1 p.2)
        (Set.Icc a b ×ˢ Set.Icc c d) (volume.prod volume) :=
      hg.integrableOn_compact hcomp
    have h2 := h1.mono_set hIoc_sub
    simpa only [IntegrableOn, ← Measure.prod_restrict] using h2
  simp only [intervalIntegral.integral_of_le hab, intervalIntegral.integral_of_le hcd]
  exact MeasureTheory.integral_integral_swap hint_prod

private def m37_clampIcc (a b x : ℝ) : ℝ := max a (min b x)

private lemma m37_clampIcc_cont (a b : ℝ) : Continuous (m37_clampIcc a b) := by
  unfold m37_clampIcc; fun_prop

private lemma m37_clampIcc_mem {a b : ℝ} (hab : a ≤ b) (x : ℝ) :
    m37_clampIcc a b x ∈ Set.Icc a b := by
  unfold m37_clampIcc
  exact ⟨le_max_left _ _, max_le hab (min_le_left _ _)⟩

private lemma m37_clampIcc_eq_self {a b x : ℝ} (hx : x ∈ Set.Icc a b) :
    m37_clampIcc a b x = x := by
  unfold m37_clampIcc
  rw [min_eq_right hx.2, max_eq_right hx.1]

private lemma m37_contOn_intervalIntegral {a b c d : ℝ} (hab : a ≤ b) (hcd : c ≤ d)
    {F : ℝ → ℝ → ℝ}
    (hF : ContinuousOn (fun p : ℝ × ℝ => F p.1 p.2) (Set.Icc a b ×ˢ Set.Icc c d)) :
    ContinuousOn (fun x : ℝ => ∫ t in c..d, F x t) (Set.Icc a b) := by
  set F_ext : ℝ → ℝ → ℝ := fun x t => F (m37_clampIcc a b x) (m37_clampIcc c d t)
  have hF_ext_cont : Continuous (Function.uncurry F_ext) := by
    have hmap : Continuous (fun p : ℝ × ℝ => (m37_clampIcc a b p.1, m37_clampIcc c d p.2)) :=
      (m37_clampIcc_cont a b |>.comp continuous_fst).prodMk
        (m37_clampIcc_cont c d |>.comp continuous_snd)
    exact hF.comp_continuous hmap fun p => ⟨m37_clampIcc_mem hab p.1, m37_clampIcc_mem hcd p.2⟩
  have hcont_ext : Continuous (fun x : ℝ => ∫ t in c..d, F_ext x t) :=
    intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' hF_ext_cont c d
  refine hcont_ext.continuousOn.congr fun x hx => ?_
  refine intervalIntegral.integral_congr fun t ht => ?_
  have ht' : t ∈ Set.Icc c d := by simpa [Set.uIcc_of_le hcd] using ht
  simp only [F_ext, m37_clampIcc_eq_self hx, m37_clampIcc_eq_self ht']

private lemma m37_contOn_intervalIntegral_prod {a₁ b₁ a₂ b₂ c d : ℝ}
    (h₁ : a₁ ≤ b₁) (h₂ : a₂ ≤ b₂) (hcd : c ≤ d) {F : ℝ × ℝ → ℝ → ℝ}
    (hF : ContinuousOn (fun p : (ℝ × ℝ) × ℝ => F p.1 p.2)
      ((Set.Icc a₁ b₁ ×ˢ Set.Icc a₂ b₂) ×ˢ Set.Icc c d)) :
    ContinuousOn (fun x : ℝ × ℝ => ∫ t in c..d, F x t) (Set.Icc a₁ b₁ ×ˢ Set.Icc a₂ b₂) := by
  set F_ext : ℝ × ℝ → ℝ → ℝ :=
    fun x t => F (m37_clampIcc a₁ b₁ x.1, m37_clampIcc a₂ b₂ x.2) (m37_clampIcc c d t)
  have hF_ext_cont : Continuous (Function.uncurry F_ext) := by
    have hmap : Continuous (fun p : (ℝ × ℝ) × ℝ =>
        ((m37_clampIcc a₁ b₁ p.1.1, m37_clampIcc a₂ b₂ p.1.2), m37_clampIcc c d p.2)) :=
      (((m37_clampIcc_cont a₁ b₁ |>.comp (continuous_fst.comp continuous_fst)).prodMk
        (m37_clampIcc_cont a₂ b₂ |>.comp (continuous_snd.comp continuous_fst))).prodMk
        (m37_clampIcc_cont c d |>.comp continuous_snd))
    exact hF.comp_continuous hmap fun p =>
      ⟨⟨m37_clampIcc_mem h₁ p.1.1, m37_clampIcc_mem h₂ p.1.2⟩, m37_clampIcc_mem hcd p.2⟩
  have hcont_ext : Continuous (fun x : ℝ × ℝ => ∫ t in c..d, F_ext x t) :=
    intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' hF_ext_cont c d
  refine hcont_ext.continuousOn.congr fun x hx => ?_
  refine intervalIntegral.integral_congr fun t ht => ?_
  have ht' : t ∈ Set.Icc c d := by simpa [Set.uIcc_of_le hcd] using ht
  simp only [F_ext, m37_clampIcc_eq_self hx.1, m37_clampIcc_eq_self hx.2, m37_clampIcc_eq_self ht']

private lemma m37_cont_sph_ann {r : ℝ} (hr : 0 ≤ r) {f : Vec3 → ℝ}
    (hf : ContinuousOn (fun p : (ℝ × ℝ) × ℝ => f (sphPoint p.1.1 p.1.2 p.2))
      ((Set.Icc r (2 * r) ×ˢ Set.Icc (-1 : ℝ) 1) ×ˢ Set.Icc (0 : ℝ) (2 * Real.pi))) :
    (∀ ρ ∈ Set.Icc r (2 * r), ∀ μ ∈ Set.Icc (-1 : ℝ) 1,
      ContinuousOn (fun φ => ρ ^ 2 * f (sphPoint ρ μ φ)) (Set.Icc 0 (2 * Real.pi))) ∧
    ContinuousOn (fun p : ℝ × ℝ =>
      ∫ φ in (0 : ℝ)..(2 * Real.pi), p.1 ^ 2 * f (sphPoint p.1 p.2 φ))
      (Set.Icc r (2 * r) ×ˢ Set.Icc (-1 : ℝ) 1) ∧
    ContinuousOn (fun ρ : ℝ =>
      ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * f (sphPoint ρ μ φ))
      (Set.Icc r (2 * r)) := by
  have hprod : ContinuousOn (fun p : (ℝ × ℝ) × ℝ => p.1.1 ^ 2 * f (sphPoint p.1.1 p.1.2 p.2))
      ((Set.Icc r (2 * r) ×ˢ Set.Icc (-1 : ℝ) 1) ×ˢ Set.Icc (0 : ℝ) (2 * Real.pi)) :=
    ((by fun_prop : Continuous fun p : (ℝ × ℝ) × ℝ => p.1.1 ^ 2).continuousOn).mul hf
  have hφ : ∀ ρ ∈ Set.Icc r (2 * r), ∀ μ ∈ Set.Icc (-1 : ℝ) 1,
      ContinuousOn (fun φ => ρ ^ 2 * f (sphPoint ρ μ φ)) (Set.Icc 0 (2 * Real.pi)) := by
    intro ρ hρ μ hμ
    exact hprod.comp (by fun_prop : Continuous fun φ : ℝ => ((ρ, μ), φ)).continuousOn
      (fun φ hφ => ⟨⟨hρ, hμ⟩, hφ⟩)
  have hμ : ContinuousOn (fun p : ℝ × ℝ =>
      ∫ φ in (0 : ℝ)..(2 * Real.pi), p.1 ^ 2 * f (sphPoint p.1 p.2 φ))
      (Set.Icc r (2 * r) ×ˢ Set.Icc (-1 : ℝ) 1) :=
    m37_contOn_intervalIntegral_prod (by linarith) (by norm_num) (le_of_lt Real.two_pi_pos) hprod
  have hρ : ContinuousOn (fun ρ : ℝ =>
      ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * f (sphPoint ρ μ φ))
      (Set.Icc r (2 * r)) :=
    m37_contOn_intervalIntegral (by linarith) (by norm_num) hμ
  exact ⟨hφ, hμ, hρ⟩

private lemma m37_annularScalarInt3D_eq_shell (r : ℝ) (f : Vec3 → ℝ) :
    annularScalarInt3D r f = shellInt3D r (2 * r) f := rfl

private lemma m37_annularScalarInt3D_add {r : ℝ} (hr : 0 ≤ r) {f g : Vec3 → ℝ}
    (hf : ContinuousOn (fun p : (ℝ × ℝ) × ℝ => f (sphPoint p.1.1 p.1.2 p.2))
      ((Set.Icc r (2 * r) ×ˢ Set.Icc (-1 : ℝ) 1) ×ˢ Set.Icc (0 : ℝ) (2 * Real.pi)))
    (hg : ContinuousOn (fun p : (ℝ × ℝ) × ℝ => g (sphPoint p.1.1 p.1.2 p.2))
      ((Set.Icc r (2 * r) ×ˢ Set.Icc (-1 : ℝ) 1) ×ˢ Set.Icc (0 : ℝ) (2 * Real.pi))) :
    annularScalarInt3D r (fun y => f y + g y) =
      annularScalarInt3D r f + annularScalarInt3D r g := by
  obtain ⟨hfφ, hfμ, hfρ⟩ := m37_cont_sph_ann hr hf
  obtain ⟨hgφ, hgμ, hgρ⟩ := m37_cont_sph_ann hr hg
  rw [m37_annularScalarInt3D_eq_shell, m37_annularScalarInt3D_eq_shell, m37_annularScalarInt3D_eq_shell]
  unfold shellInt3D
  have h1 : ∀ ρ ∈ Set.uIcc r (2 * r),
      (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
        ρ ^ 2 * (f (sphPoint ρ μ φ) + g (sphPoint ρ μ φ))) =
      (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * f (sphPoint ρ μ φ)) +
      (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * g (sphPoint ρ μ φ)) := by
    intro ρ hρ
    have hρ' : ρ ∈ Set.Icc r (2 * r) := by simpa [Set.uIcc_of_le (by linarith : r ≤ 2 * r)] using hρ
    have h2 : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
        (∫ φ in (0 : ℝ)..(2 * Real.pi),
          ρ ^ 2 * (f (sphPoint ρ μ φ) + g (sphPoint ρ μ φ))) =
        (∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * f (sphPoint ρ μ φ)) +
        (∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * g (sphPoint ρ μ φ)) := by
      intro μ hμ
      have hμ' : μ ∈ Set.Icc (-1 : ℝ) 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
      have hpt : (fun φ => ρ ^ 2 * (f (sphPoint ρ μ φ) + g (sphPoint ρ μ φ))) =
          fun φ => ρ ^ 2 * f (sphPoint ρ μ φ) + ρ ^ 2 * g (sphPoint ρ μ φ) := by funext φ; ring
      rw [hpt]
      exact intervalIntegral.integral_add
        ((hfφ ρ hρ' μ hμ').intervalIntegrable_of_Icc (le_of_lt Real.two_pi_pos))
        ((hgφ ρ hρ' μ hμ').intervalIntegrable_of_Icc (le_of_lt Real.two_pi_pos))
    rw [intervalIntegral.integral_congr h2]
    have hfμ' : ContinuousOn (fun μ => ∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * f (sphPoint ρ μ φ))
        (Set.Icc (-1 : ℝ) 1) :=
      hfμ.comp (continuous_const.prodMk continuous_id).continuousOn (fun μ hμ => ⟨hρ', hμ⟩)
    have hgμ' : ContinuousOn (fun μ => ∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * g (sphPoint ρ μ φ))
        (Set.Icc (-1 : ℝ) 1) :=
      hgμ.comp (continuous_const.prodMk continuous_id).continuousOn (fun μ hμ => ⟨hρ', hμ⟩)
    exact intervalIntegral.integral_add
      (hfμ'.intervalIntegrable_of_Icc (by norm_num))
      (hgμ'.intervalIntegrable_of_Icc (by norm_num))
  rw [intervalIntegral.integral_congr h1]
  exact intervalIntegral.integral_add
    (hfρ.intervalIntegrable_of_Icc (by linarith))
    (hgρ.intervalIntegrable_of_Icc (by linarith))

private lemma m37_annularScalarInt3D_const_mul (r c : ℝ) (f : Vec3 → ℝ) :
    annularScalarInt3D r (fun y => c * f y) = c * annularScalarInt3D r f := by
  rw [m37_annularScalarInt3D_eq_shell, m37_annularScalarInt3D_eq_shell]
  unfold shellInt3D
  have h1 : ∀ ρ μ φ : ℝ, ρ ^ 2 * (c * f (sphPoint ρ μ φ)) = c * (ρ ^ 2 * f (sphPoint ρ μ φ)) := by
    intro ρ μ φ; ring
  simp_rw [h1, intervalIntegral.integral_const_mul]

private lemma m37_annularScalarInt3D_const (r c : ℝ) :
    annularScalarInt3D r (fun _ => c) = (28 * Real.pi / 3) * r ^ 3 * c := by
  unfold annularScalarInt3D
  simp_rw [intervalIntegral.integral_const, smul_eq_mul]
  have h1 : ∀ ρ : ℝ,
      (1 - (-1 : ℝ)) * ((2 * Real.pi - 0) * (ρ ^ 2 * c)) = (4 * Real.pi * c) * ρ ^ 2 := by
    intro ρ; ring
  simp_rw [h1]
  rw [intervalIntegral.integral_const_mul, m37_int_pow_ab]
  ring

private lemma m37_annularScalarInt3D_mono {r : ℝ} (hr : 0 ≤ r) {f g : Vec3 → ℝ}
    (hf : ContinuousOn (fun p : (ℝ × ℝ) × ℝ => f (sphPoint p.1.1 p.1.2 p.2))
      ((Set.Icc r (2 * r) ×ˢ Set.Icc (-1 : ℝ) 1) ×ˢ Set.Icc (0 : ℝ) (2 * Real.pi)))
    (hg : ContinuousOn (fun p : (ℝ × ℝ) × ℝ => g (sphPoint p.1.1 p.1.2 p.2))
      ((Set.Icc r (2 * r) ×ˢ Set.Icc (-1 : ℝ) 1) ×ˢ Set.Icc (0 : ℝ) (2 * Real.pi)))
    (hle : ∀ ρ ∈ Set.Icc r (2 * r), ∀ μ ∈ Set.Icc (-1 : ℝ) 1, ∀ φ ∈ Set.Icc (0 : ℝ) (2 * Real.pi),
      f (sphPoint ρ μ φ) ≤ g (sphPoint ρ μ φ)) :
    annularScalarInt3D r f ≤ annularScalarInt3D r g := by
  obtain ⟨hfφ, hfμ, hfρ⟩ := m37_cont_sph_ann hr hf
  obtain ⟨hgφ, hgμ, hgρ⟩ := m37_cont_sph_ann hr hg
  unfold annularScalarInt3D
  refine intervalIntegral.integral_mono_on (by linarith)
    (hfρ.intervalIntegrable_of_Icc (by linarith))
    (hgρ.intervalIntegrable_of_Icc (by linarith)) fun ρ hρ => ?_
  have hfμ' : ContinuousOn (fun μ => ∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * f (sphPoint ρ μ φ))
      (Set.Icc (-1 : ℝ) 1) :=
    hfμ.comp (continuous_const.prodMk continuous_id).continuousOn (fun μ hμ => ⟨hρ, hμ⟩)
  have hgμ' : ContinuousOn (fun μ => ∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * g (sphPoint ρ μ φ))
      (Set.Icc (-1 : ℝ) 1) :=
    hgμ.comp (continuous_const.prodMk continuous_id).continuousOn (fun μ hμ => ⟨hρ, hμ⟩)
  refine intervalIntegral.integral_mono_on (by norm_num)
    (hfμ'.intervalIntegrable_of_Icc (by norm_num))
    (hgμ'.intervalIntegrable_of_Icc (by norm_num)) fun μ hμ => ?_
  refine intervalIntegral.integral_mono_on (le_of_lt Real.two_pi_pos)
    ((hfφ ρ hρ μ hμ).intervalIntegrable_of_Icc (le_of_lt Real.two_pi_pos))
    ((hgφ ρ hρ μ hμ).intervalIntegrable_of_Icc (le_of_lt Real.two_pi_pos)) fun φ hφ => ?_
  exact mul_le_mul_of_nonneg_left (hle ρ hρ μ hμ φ hφ) (sq_nonneg ρ)

private lemma m37_contOn_add {X : Type*} [TopologicalSpace X] {s : Set X} {f g : X → ℝ}
    (hf : ContinuousOn f s) (hg : ContinuousOn g s) :
    ContinuousOn (fun x => f x + g x) s :=
  hf.add hg

private lemma m37_contOn_const_mul {X : Type*} [TopologicalSpace X] {s : Set X} (c : ℝ) {f : X → ℝ}
    (hf : ContinuousOn f s) : ContinuousOn (fun x => c * f x) s :=
  continuousOn_const.mul hf

private lemma m37_cont_sph_ann_of_cont {r : ℝ} {f : Vec3 → ℝ} (hf : Continuous f) :
    ContinuousOn (fun p : (ℝ × ℝ) × ℝ => f (sphPoint p.1.1 p.1.2 p.2))
      ((Set.Icc r (2 * r) ×ˢ Set.Icc (-1 : ℝ) 1) ×ˢ Set.Icc (0 : ℝ) (2 * Real.pi)) := by
  have hmap : Continuous (fun p : (ℝ × ℝ) × ℝ => sphPoint p.1.1 p.1.2 p.2) := by
    refine continuous_pi fun i => ?_
    fin_cases i
    · change Continuous (fun p : (ℝ × ℝ) × ℝ => p.1.1 * Real.sqrt (1 - p.1.2 ^ 2) * Real.cos p.2)
      fun_prop
    · change Continuous (fun p : (ℝ × ℝ) × ℝ => p.1.1 * Real.sqrt (1 - p.1.2 ^ 2) * Real.sin p.2)
      fun_prop
    · change Continuous (fun p : (ℝ × ℝ) × ℝ => p.1.1 * p.1.2)
      fun_prop
  exact (hf.comp hmap).continuousOn

-- ============================================================================
-- Theorem 102: Zero-Derivative L² Tidal Kernel Tensor, Smooth-Cutoff Double-IBP,
-- & Sharp BC-Free L∞ Annular Ceilings (Gate A ↔ Gate C, GS-4/GS-8 Hardened)
-- ============================================================================

private lemma m37_outerProd_mul (a b p q : Vec3) :
    outerProd a b * outerProd p q = (vecDot b p) • outerProd a q := by
  ext i j
  simp only [outerProd, vecDot, Matrix.mul_apply, Matrix.smul_apply, Matrix.of_apply,
    smul_eq_mul, Fin.sum_univ_three]
  ring

private lemma m37_outerProd_trace (a b : Vec3) :
    (outerProd a b).trace = vecDot a b := by
  simp only [outerProd, vecDot, Matrix.trace, Matrix.diag, Matrix.of_apply, Fin.sum_univ_three]

private lemma m37_outerProd_ortho (R : Mat3) (a b : Vec3) :
    outerProd (R *ᵥ a) (R *ᵥ b) = R * outerProd a b * Rᵀ := by
  ext i j
  simp only [outerProd, Matrix.mulVec, dotProduct, Matrix.mul_apply, Matrix.transpose_apply,
    Matrix.of_apply, Fin.sum_univ_three]
  ring

private lemma m37_det_sub_traceless (M : Mat3) (hTr : M.trace = 0) (lam : ℝ) :
    Matrix.det (lam • (1 : Mat3) - M) =
      lam ^ 3 - (1 / 2 : ℝ) * (M * M).trace * lam - (1 / 3 : ℝ) * (M * M * M).trace := by
  have h22 : M 2 2 = -(M 0 0 + M 1 1) := by
    rw [m37_trace_expand] at hTr; linarith
  simp only [Matrix.det_fin_three, Matrix.sub_apply, Matrix.smul_apply, Matrix.one_apply,
    smul_eq_mul, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three,
    Fin.isValue, Fin.reduceEq, ↓reduceIte, mul_one, mul_zero, h22]
  ring

private lemma m37_vecDot_sq_le (u v : Vec3) :
    (vecDot u v) ^ 2 ≤ vecSqNorm u * vecSqNorm v := by
  rw [m37_vecDot_expand, m37_vecSqNorm_expand, m37_vecSqNorm_expand]
  have h : vecSqNorm u * vecSqNorm v - (vecDot u v) ^ 2 =
      (u 0 * v 1 - u 1 * v 0) ^ 2 + (u 0 * v 2 - u 2 * v 0) ^ 2 + (u 1 * v 2 - u 2 * v 1) ^ 2 := by
    rw [m37_vecDot_expand, m37_vecSqNorm_expand, m37_vecSqNorm_expand]; ring
  rw [m37_vecDot_expand, m37_vecSqNorm_expand, m37_vecSqNorm_expand] at h
  nlinarith [sq_nonneg (u 0 * v 1 - u 1 * v 0), sq_nonneg (u 0 * v 2 - u 2 * v 0),
    sq_nonneg (u 1 * v 2 - u 2 * v 1)]

private lemma m37_hsInner_sq_le (A B : Mat3) :
    (hsInner A B) ^ 2 ≤ hsNormSq A * hsNormSq B := by
  have h : ∀ t : ℝ, 0 ≤ hsNormSq A * t ^ 2 + 2 * hsInner A B * t + hsNormSq B := by
    intro t
    have hnn := hsNormSq_nonneg (t • A + B)
    have hexp : hsNormSq (t • A + B) =
        hsNormSq A * t ^ 2 + 2 * hsInner A B * t + hsNormSq B := by
      simp only [m37_hsNormSq_expand, m37_hsInner_expand, Matrix.add_apply, Matrix.smul_apply,
        smul_eq_mul]; ring
    linarith
  by_cases hA : hsNormSq A = 0
  · have hA0 : ∀ i j, A i j = 0 := by
      rw [m37_hsNormSq_expand] at hA
      have h00 : A 0 0 = 0 := by nlinarith
      have h01 : A 0 1 = 0 := by nlinarith
      have h02 : A 0 2 = 0 := by nlinarith
      have h10 : A 1 0 = 0 := by nlinarith
      have h11 : A 1 1 = 0 := by nlinarith
      have h12 : A 1 2 = 0 := by nlinarith
      have h20 : A 2 0 = 0 := by nlinarith
      have h21 : A 2 1 = 0 := by nlinarith
      have h22 : A 2 2 = 0 := by nlinarith
      intro i j; fin_cases i <;> fin_cases j <;> assumption
    have hAB : hsInner A B = 0 := by
      rw [m37_hsInner_expand, hA0 0 0, hA0 0 1, hA0 0 2, hA0 1 0, hA0 1 1, hA0 1 2,
        hA0 2 0, hA0 2 1, hA0 2 2]; ring
    rw [hA, hAB]; norm_num
  · have hApos : 0 < hsNormSq A := lt_of_le_of_ne (hsNormSq_nonneg A) (Ne.symm hA)
    have hmin := h (-hsInner A B / hsNormSq A)
    have hcalc : hsNormSq A * (-hsInner A B / hsNormSq A) ^ 2 +
        2 * hsInner A B * (-hsInner A B / hsNormSq A) + hsNormSq B =
        (hsNormSq A * hsNormSq B - (hsInner A B) ^ 2) / hsNormSq A := by
      field_simp [hA]; ring
    rw [hcalc] at hmin
    have hnum : 0 ≤ hsNormSq A * hsNormSq B - (hsInner A B) ^ 2 := by
      by_contra hlt
      push Not at hlt
      have : (hsNormSq A * hsNormSq B - (hsInner A B) ^ 2) / hsNormSq A < 0 :=
        div_neg_of_neg_of_pos hlt hApos
      linarith
    linarith

private lemma m37_gram3_unit {y u v : Vec3}
    (hy : vecSqNorm y = 1) (hu : vecSqNorm u = 1) (hv : vecSqNorm v = 1) :
    1 - (vecDot y u) ^ 2 =
      (vecDot v y) ^ 2 + (vecDot v u) ^ 2 - 2 * vecDot v y * vecDot v u * vecDot y u +
      (vecDot v (vecCross y u)) ^ 2 := by
  have hid : (vecSqNorm y * vecSqNorm u - (vecDot y u) ^ 2) * vecSqNorm v =
      vecSqNorm u * (vecDot v y) ^ 2 + vecSqNorm y * (vecDot v u) ^ 2 -
      2 * vecDot v y * vecDot v u * vecDot y u + (vecDot v (vecCross y u)) ^ 2 := by
    simp only [m37_vecSqNorm_expand, m37_vecDot_expand, vecCross, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
    ring
  rw [hy, hu, hv] at hid
  linarith

private lemma m37_tidalKernelM_eq_outer (y u : Vec3) :
    let c := vecDot y u
    tidalKernelM y u =
      outerProd y ((105 * c ^ 2 - 15) • y + (-30 * c) • u) +
      outerProd u ((-30 * c) • y + (6 : ℝ) • u) +
      (3 - 15 * c ^ 2) • (1 : Mat3) := by
  intro c
  ext i j
  simp only [tidalKernelM, outerProd, Matrix.add_apply, Matrix.smul_apply, Matrix.of_apply,
    Matrix.one_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  by_cases hij : i = j <;> simp [hij] <;> ring

private lemma m37_tidalKernelM_sym (y u : Vec3) :
    (tidalKernelM y u)ᵀ = tidalKernelM y u := by
  ext i j
  simp only [tidalKernelM, Matrix.transpose_apply, Matrix.of_apply]
  by_cases hij : i = j
  · subst hij; simp
  · have hji : j ≠ i := Ne.symm hij
    simp only [hij, hji, ↓reduceIte]; ring

private lemma m37_tidalKernelM_trace {y u : Vec3} (hy : vecSqNorm y = 1) (hu : vecSqNorm u = 1) :
    (tidalKernelM y u).trace = 0 := by
  rw [m37_tidalKernelM_eq_outer]
  simp only [Matrix.trace_add, Matrix.trace_smul, m37_outerProd_trace, smul_eq_mul,
    Matrix.trace_one, Fintype.card_fin]
  have h1 : vecDot y ((105 * vecDot y u ^ 2 - 15) • y + (-30 * vecDot y u) • u) =
      (105 * vecDot y u ^ 2 - 15) * vecSqNorm y - 30 * vecDot y u ^ 2 := by
    simp only [m37_vecDot_expand, m37_vecSqNorm_expand, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    ring
  have h2 : vecDot u ((-30 * vecDot y u) • y + (6 : ℝ) • u) =
      -30 * vecDot y u ^ 2 + 6 * vecSqNorm u := by
    simp only [m37_vecDot_expand, m37_vecSqNorm_expand, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    ring
  rw [h1, h2, hy, hu]
  norm_num; ring

private lemma m37_tidalKernelM_ortho {R : Mat3} (hR : Rᵀ * R = 1) (y u : Vec3) :
    tidalKernelM (R *ᵥ y) (R *ᵥ u) = R * tidalKernelM y u * Rᵀ := by
  have hc : vecDot (R *ᵥ y) (R *ᵥ u) = vecDot y u := m37_vecDot_ortho hR y u
  rw [m37_tidalKernelM_eq_outer, m37_tidalKernelM_eq_outer, hc]
  have hlin1 : (105 * vecDot y u ^ 2 - 15) • (R *ᵥ y) + (-30 * vecDot y u) • (R *ᵥ u) =
      R *ᵥ ((105 * vecDot y u ^ 2 - 15) • y + (-30 * vecDot y u) • u) := by
    rw [Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_smul]
  have hlin2 : (-30 * vecDot y u) • (R *ᵥ y) + (6 : ℝ) • (R *ᵥ u) =
      R *ᵥ ((-30 * vecDot y u) • y + (6 : ℝ) • u) := by
    rw [Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_smul]
  rw [hlin1, hlin2, m37_outerProd_ortho, m37_outerProd_ortho]
  have hI : R * ((3 - 15 * vecDot y u ^ 2) • (1 : Mat3)) * Rᵀ =
      (3 - 15 * vecDot y u ^ 2) • (1 : Mat3) := by
    rw [Matrix.mul_smul, Matrix.smul_mul, Matrix.mul_one, m37_ortho_mul_transpose hR]
  rw [Matrix.mul_add, Matrix.mul_add, Matrix.add_mul, Matrix.add_mul, hI]

private lemma m37_tidalKernelM_hsNormSq_and_trCube {y u : Vec3}
    (hy : vecSqNorm y = 1) (hu : vecSqNorm u = 1) :
    let c := vecDot y u
    hsNormSq (tidalKernelM y u) = 810 * c ^ 4 - 180 * c ^ 2 + 234 ∧
    (tidalKernelM y u * tidalKernelM y u * tidalKernelM y u).trace =
      -3 * (3 - 15 * c ^ 2) * (180 * c ^ 4 + 108) := by
  intro c
  set P : Vec3 := (105 * c ^ 2 - 15) • y + (-30 * c) • u
  set Q : Vec3 := (-30 * c) • y + (6 : ℝ) • u
  set A : Mat3 := outerProd y P + outerProd u Q
  set μ : ℝ := 3 - 15 * c ^ 2
  have hM : tidalKernelM y u = A + μ • (1 : Mat3) := m37_tidalKernelM_eq_outer y u
  have hp1 : vecDot P y = 75 * c ^ 2 - 15 := by
    have : vecDot P y = (105 * c ^ 2 - 15) * vecSqNorm y - 30 * c * vecDot y u := by
      simp only [P, m37_vecDot_expand, m37_vecSqNorm_expand, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
      ring
    rw [this, hy]; ring
  have hp2 : vecDot P u = 105 * c ^ 3 - 45 * c := by
    have : vecDot P u = (105 * c ^ 2 - 15) * vecDot y u - 30 * c * vecSqNorm u := by
      simp only [P, m37_vecDot_expand, m37_vecSqNorm_expand, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
      ring
    rw [this, hu]; ring
  have hq1 : vecDot Q y = -24 * c := by
    have : vecDot Q y = -30 * c * vecSqNorm y + 6 * vecDot y u := by
      simp only [Q, m37_vecDot_expand, m37_vecSqNorm_expand, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
      ring
    rw [this, hy]; ring
  have hq2 : vecDot Q u = -30 * c ^ 2 + 6 := by
    have : vecDot Q u = -30 * c * vecDot y u + 6 * vecSqNorm u := by
      simp only [Q, m37_vecDot_expand, m37_vecSqNorm_expand, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
      ring
    rw [this, hu]; ring
  have hdot_sym : ∀ a b : Vec3, vecDot a b = vecDot b a := by
    intro a b; simp only [m37_vecDot_expand]; ring
  have hA_tr : A.trace = 45 * c ^ 2 - 9 := by
    simp only [A, Matrix.trace_add, m37_outerProd_trace, hdot_sym y P, hdot_sym u Q, hp1, hq2]
    ring
  have hA2 : A * A =
      (vecDot P y) • outerProd y P + (vecDot P u) • outerProd y Q +
      (vecDot Q y) • outerProd u P + (vecDot Q u) • outerProd u Q := by
    dsimp only [A]
    rw [Matrix.add_mul, Matrix.mul_add, Matrix.mul_add,
      m37_outerProd_mul, m37_outerProd_mul, m37_outerProd_mul, m37_outerProd_mul]
    abel
  have hA2_tr : (A * A).trace = 1485 * c ^ 4 - 450 * c ^ 2 + 261 := by
    rw [hA2]
    simp only [Matrix.trace_add, Matrix.trace_smul, m37_outerProd_trace, smul_eq_mul,
      hdot_sym y P, hdot_sym y Q, hdot_sym u P, hdot_sym u Q, hp1, hp2, hq1, hq2]
    ring
  have hA3_tr : (A * A * A).trace =
      (vecDot P y) ^ 3 + 3 * (vecDot P y) * (vecDot P u) * (vecDot Q y) +
      3 * (vecDot Q u) * (vecDot P u) * (vecDot Q y) + (vecDot Q u) ^ 3 := by
    rw [hA2]
    dsimp only [A]
    simp only [Matrix.add_mul, Matrix.mul_add, Matrix.smul_mul,
      m37_outerProd_mul, Matrix.trace_add, Matrix.trace_smul, m37_outerProd_trace, smul_eq_mul,
      hdot_sym y P, hdot_sym y Q, hdot_sym u P, hdot_sym u Q]
    ring
  have hM2_tr : (tidalKernelM y u * tidalKernelM y u).trace = 810 * c ^ 4 - 180 * c ^ 2 + 234 := by
    rw [hM]
    have hexp : (A + μ • (1 : Mat3)) * (A + μ • (1 : Mat3)) =
        A * A + (2 * μ) • A + (μ ^ 2) • (1 : Mat3) := by
      simp only [Matrix.add_mul, Matrix.mul_add, Matrix.smul_mul, Matrix.mul_smul,
        Matrix.mul_one, Matrix.one_mul, smul_add, smul_smul]
      rw [← add_assoc, add_assoc (A * A), ← add_smul, show μ + μ = 2 * μ by ring,
        show μ * μ = μ ^ 2 by ring]
    rw [hexp]
    simp only [Matrix.trace_add, Matrix.trace_smul, Matrix.trace_one, Fintype.card_fin, smul_eq_mul,
      hA2_tr, hA_tr, μ]
    norm_num; ring
  have hhs : hsNormSq (tidalKernelM y u) = (tidalKernelM y u * tidalKernelM y u).trace := by
    unfold hsNormSq hsInner
    rw [m37_tidalKernelM_sym]
  have hM3_tr : (tidalKernelM y u * tidalKernelM y u * tidalKernelM y u).trace =
      -3 * (3 - 15 * c ^ 2) * (180 * c ^ 4 + 108) := by
    rw [hM]
    have hexp : (A + μ • (1 : Mat3)) * (A + μ • (1 : Mat3)) * (A + μ • (1 : Mat3)) =
        A * A * A + (3 * μ) • (A * A) + (3 * μ ^ 2) • A + (μ ^ 3) • (1 : Mat3) := by
      simp only [Matrix.add_mul, Matrix.mul_add, Matrix.smul_mul, Matrix.mul_smul,
        Matrix.mul_one, Matrix.one_mul, smul_add, smul_smul]
      have h2 : μ • (A * A) + (μ • (A * A) + μ • (A * A)) = (3 * μ) • (A * A) := by
        rw [← add_smul, ← add_smul]; congr 1; ring
      have h3 : (μ * μ) • A + ((μ * μ) • A + (μ * μ) • A) = (3 * μ ^ 2) • A := by
        rw [← add_smul, ← add_smul]; congr 1; ring
      have h4 : (μ * (μ * μ)) • (1 : Mat3) = (μ ^ 3) • (1 : Mat3) := by congr 1; ring
      calc A * A * A + μ • (A * A) + (μ • (A * A) + (μ * μ) • A) +
            (μ • (A * A) + (μ * μ) • A + ((μ * μ) • A + (μ * (μ * μ)) • (1 : Mat3)))
          = A * A * A + (μ • (A * A) + (μ • (A * A) + μ • (A * A))) +
            ((μ * μ) • A + ((μ * μ) • A + (μ * μ) • A)) + (μ * (μ * μ)) • (1 : Mat3) := by abel
        _ = A * A * A + (3 * μ) • (A * A) + (3 * μ ^ 2) • A + (μ ^ 3) • (1 : Mat3) := by
            rw [h2, h3, h4]
    rw [hexp]
    simp only [Matrix.trace_add, Matrix.trace_smul, Matrix.trace_one, Fintype.card_fin, smul_eq_mul,
      hA3_tr, hA2_tr, hA_tr, hp1, hp2, hq1, hq2, μ]
    norm_num; ring
  exact ⟨by rw [hhs, hM2_tr], hM3_tr⟩

private lemma m37_tidalKernelEig_bounds {c : ℝ} (hc : c ^ 2 ≤ 1) :
    -12 ≤ tidalKernelEigMinus c ∧
    tidalKernelEigMinus c ≤ tidalKernelEig2 c ∧
    tidalKernelEig2 c ≤ tidalKernelEigPlus c ∧
    tidalKernelEigPlus c ≤ 24 := by
  set D : ℝ := 105 * c ^ 4 - 10 * c ^ 2 + 49
  have hD_nn : 0 ≤ D := by
    dsimp only [D]; nlinarith [sq_nonneg (10 * c ^ 2 - 1), sq_nonneg c]
  have hR_nn : 0 ≤ Real.sqrt D := Real.sqrt_nonneg D
  have hR_sq : Real.sqrt D ^ 2 = D := Real.sq_sqrt hD_nn
  unfold tidalKernelEigMinus tidalKernelEig2 tidalKernelEigPlus
  have h1 : 3 * Real.sqrt D ≤ 15 * c ^ 2 + 21 := by
    have hnn : 0 ≤ 15 * c ^ 2 + 21 := by nlinarith [sq_nonneg c]
    have hsq : (3 * Real.sqrt D) ^ 2 ≤ (15 * c ^ 2 + 21) ^ 2 := by
      have : (15 * c ^ 2 + 21) ^ 2 - (3 * Real.sqrt D) ^ 2 = 720 * c ^ 2 * (1 - c ^ 2) := by
        rw [mul_pow, hR_sq]; dsimp only [D]; ring
      nlinarith [sq_nonneg c]
    nlinarith
  have h2 : |45 * c ^ 2 - 9| ≤ 3 * Real.sqrt D := by
    have hsq : (45 * c ^ 2 - 9) ^ 2 ≤ (3 * Real.sqrt D) ^ 2 := by
      have : (3 * Real.sqrt D) ^ 2 - (45 * c ^ 2 - 9) ^ 2 =
          360 * (1 - c ^ 2) * (3 * c ^ 2 + 1) := by
        rw [mul_pow, hR_sq]; dsimp only [D]; ring
      nlinarith [sq_nonneg c]
    have habs : |45 * c ^ 2 - 9| ^ 2 ≤ (3 * Real.sqrt D) ^ 2 := by rw [sq_abs]; exact hsq
    nlinarith [abs_nonneg (45 * c ^ 2 - 9)]
  have h2' := abs_le.mp h2
  have h3 : 3 * Real.sqrt D ≤ 51 - 15 * c ^ 2 := by
    have hnn : 0 ≤ 51 - 15 * c ^ 2 := by nlinarith
    have hsq : (3 * Real.sqrt D) ^ 2 ≤ (51 - 15 * c ^ 2) ^ 2 := by
      have : (51 - 15 * c ^ 2) ^ 2 - (3 * Real.sqrt D) ^ 2 =
          720 * (1 - c ^ 2) * (c ^ 2 + 3) := by
        rw [mul_pow, hR_sq]; dsimp only [D]; ring
      nlinarith [sq_nonneg c]
    nlinarith
  exact ⟨by linarith, by linarith [h2'.1], by linarith [h2'.2], by linarith⟩

private lemma m37_tidalKernelM_rayleigh {y u v : Vec3}
    (hy : vecSqNorm y = 1) (hu : vecSqNorm u = 1) (hv : vecSqNorm v = 1) :
    tidalKernelEigMinus (vecDot y u) ≤ quadForm v (tidalKernelM y u) ∧
    quadForm v (tidalKernelM y u) ≤ tidalKernelEigPlus (vecDot y u) := by
  set c := vecDot y u
  set a := vecDot v y
  set b := vecDot v u
  set d := vecDot v (vecCross y u)
  have hc2 : c ^ 2 ≤ 1 := by
    have := m37_vecDot_sq_le y u; rw [hy, hu] at this; linarith
  have hgram := m37_gram3_unit hy hu hv
  have hq : quadForm v (tidalKernelM y u) =
      (105 * c ^ 2 - 15) * a ^ 2 - 60 * c * a * b + 6 * b ^ 2 + (3 - 15 * c ^ 2) := by
    have h1 : quadForm v (tidalKernelM y u) =
        (105 * c ^ 2 - 15) * (vecDot v y) ^ 2 - 60 * c * vecDot v y * vecDot v u +
        6 * (vecDot v u) ^ 2 + (3 - 15 * c ^ 2) * vecSqNorm v := by
      rw [m37_tidalKernelM_eq_outer]
      have hq_outer : ∀ p q : Vec3, quadForm v (outerProd p q) = vecDot v p * vecDot v q := by
        intro p q; simp only [quadForm, outerProd, m37_vecDot_expand, Matrix.of_apply,
          Fin.sum_univ_three]; ring
      have hq_add : ∀ M₁ M₂ : Mat3, quadForm v (M₁ + M₂) = quadForm v M₁ + quadForm v M₂ := by
        intro M₁ M₂; simp only [quadForm, Matrix.add_apply, Fin.sum_univ_three]; ring
      have hq_smul : ∀ (s : ℝ) (M : Mat3), quadForm v (s • M) = s * quadForm v M := by
        intro s M; simp only [quadForm, Matrix.smul_apply, smul_eq_mul, Fin.sum_univ_three]; ring
      have hq_one : quadForm v (1 : Mat3) = vecSqNorm v := by
        simp only [quadForm, m37_vecSqNorm_expand, Matrix.one_apply, Fin.sum_univ_three,
          Fin.isValue, Fin.reduceEq, ↓reduceIte, mul_one, mul_zero]; ring
      rw [hq_add, hq_add, hq_outer, hq_outer, hq_smul, hq_one]
      have hd1 : vecDot v ((105 * c ^ 2 - 15) • y + (-30 * c) • u) =
          (105 * c ^ 2 - 15) * vecDot v y - 30 * c * vecDot v u := by
        simp only [m37_vecDot_expand, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
      have hd2 : vecDot v ((-30 * c) • y + (6 : ℝ) • u) =
          -30 * c * vecDot v y + 6 * vecDot v u := by
        simp only [m37_vecDot_expand, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
      dsimp only [c] at hd1 hd2 ⊢
      rw [hd1, hd2]; ring
    rw [h1, hv]; ring
  by_cases h1c : c ^ 2 = 1
  · -- Collinear case u = ±y: b = c * a, M v·v = 36 a² - 12 ∈ [-12, +24] = [λ₋, λ₊]
    have hd0 : a ^ 2 + b ^ 2 - 2 * a * b * c + d ^ 2 = 0 := by linarith
    have hba : (b - c * a) ^ 2 = 0 := by
      have : (b - c * a) ^ 2 + d ^ 2 = a ^ 2 + b ^ 2 - 2 * a * b * c + d ^ 2 := by
        linear_combination a ^ 2 * h1c
      nlinarith [sq_nonneg (b - c * a), sq_nonneg d]
    have hb_eq : b = c * a := by nlinarith [sq_nonneg (b - c * a)]
    have ha2 : a ^ 2 ≤ 1 := by
      have := m37_vecDot_sq_le v y; rw [hv, hy] at this; linarith
    have hq_val : quadForm v (tidalKernelM y u) = 36 * a ^ 2 - 12 := by
      rw [hq, hb_eq]
      linear_combination (51 * a ^ 2 - 15) * h1c
    have hD : 105 * c ^ 4 - 10 * c ^ 2 + 49 = 144 := by
      linear_combination (105 * c ^ 2 + 95) * h1c
    have hR : Real.sqrt (105 * c ^ 4 - 10 * c ^ 2 + 49) = 12 := by
      rw [hD, show (144 : ℝ) = 12 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
    unfold tidalKernelEigMinus tidalKernelEigPlus
    rw [hR, hq_val, h1c]
    constructor <;> nlinarith [sq_nonneg a]
  · have hs_pos : 0 < 1 - c ^ 2 := lt_of_le_of_ne (by linarith) (fun h => h1c (by linarith))
    set D : ℝ := 105 * c ^ 4 - 10 * c ^ 2 + 49
    have hD_nn : 0 ≤ D := by dsimp only [D]; nlinarith [sq_nonneg (10 * c ^ 2 - 1), sq_nonneg c]
    set R := Real.sqrt D
    have hR_sq : R ^ 2 = D := Real.sq_sqrt hD_nn
    have hR_ge6 : 6 ≤ R := by
      have h36 : (36 : ℝ) ≤ D := by dsimp only [D]; nlinarith [sq_nonneg (10 * c ^ 2 - 1), sq_nonneg c]
      nlinarith [Real.sqrt_nonneg D]
    have hEig := m37_tidalKernelEig_bounds hc2
    -- Lower bound: C * (1 - c²) * (quadForm v M - λ₋) = C * d² * (λ₂ - λ₋) + (B a + C b)² ≥ 0
    have hlow : tidalKernelEigMinus c ≤ quadForm v (tidalKernelM y u) := by
      set Δ := tidalKernelEig2 c - tidalKernelEigMinus c
      have hΔ_nn : 0 ≤ Δ := by linarith [hEig.2.1]
      set A := (1 - c ^ 2) * (105 * c ^ 2 - 15) + Δ
      set B := -c * (30 * (1 - c ^ 2) + Δ)
      set C := 6 * (1 - c ^ 2) + Δ
      have hC_pos : 0 < C := by linarith
      have hdet0 : A * C - B ^ 2 = 0 := by
        have hΔ_eq : Δ = (3 / 2 : ℝ) * (3 - 15 * c ^ 2 + R) := by
          dsimp only [Δ, tidalKernelEig2, tidalKernelEigMinus, R]; ring
        dsimp only [A, B, C]
        rw [hΔ_eq]
        linear_combination (9 / 4 : ℝ) * (1 - c ^ 2) * hR_sq
      have hid : C * (1 - c ^ 2) * (quadForm v (tidalKernelM y u) - tidalKernelEigMinus c) =
          C * d ^ 2 * Δ + (B * a + C * b) ^ 2 := by
        have hstep1 : (1 - c ^ 2) * (quadForm v (tidalKernelM y u) - tidalKernelEigMinus c) =
            d ^ 2 * Δ + (A * a ^ 2 + 2 * B * a * b + C * b ^ 2) := by
          have hsub : 3 - 15 * c ^ 2 = Δ + tidalKernelEigMinus c := by
            dsimp only [Δ, tidalKernelEig2]; ring
          rw [hq, hsub]
          dsimp only [A, B, C]
          linear_combination Δ * hgram
        rw [mul_assoc, hstep1]
        linear_combination a ^ 2 * hdet0
      have hprod_nn : 0 ≤ C * (1 - c ^ 2) * (quadForm v (tidalKernelM y u) - tidalKernelEigMinus c) := by
        have h1 : 0 ≤ C * d ^ 2 * Δ := by positivity
        have h2 : 0 ≤ (B * a + C * b) ^ 2 := sq_nonneg _
        linarith only [hid, h1, h2]
      have hfac_pos : 0 < C * (1 - c ^ 2) := mul_pos hC_pos hs_pos
      by_contra hlt
      push Not at hlt
      have hneg : C * (1 - c ^ 2) * (quadForm v (tidalKernelM y u) - tidalKernelEigMinus c) < 0 :=
        mul_neg_of_pos_of_neg hfac_pos (by linarith only [hlt])
      linarith only [hprod_nn, hneg]
    -- Upper bound: (A₊ + C₊) * (1 - c²) * (λ₊ - quadForm v M) =
    --   (A₊ + C₊) * d² * (λ₊ - λ₂) + (A₊ a + B₊ b)² + (B₊ a + C₊ b)² ≥ 0
    have hhi : quadForm v (tidalKernelM y u) ≤ tidalKernelEigPlus c := by
      set Δ := tidalKernelEigPlus c - tidalKernelEig2 c
      have hΔ_nn : 0 ≤ Δ := by linarith [hEig.2.2.1]
      set A := Δ - (1 - c ^ 2) * (105 * c ^ 2 - 15)
      set B := c * (30 * (1 - c ^ 2) - Δ)
      set C := Δ - 6 * (1 - c ^ 2)
      have hΔ_eq : Δ = (3 / 2 : ℝ) * (15 * c ^ 2 - 3 + R) := by
        dsimp only [Δ, tidalKernelEigPlus, tidalKernelEig2, R]; ring
      have hAC_pos : 0 < A + C := by
        have heq : A + C = 3 * R + 105 * c ^ 4 - 69 * c ^ 2 := by
          dsimp only [A, C]; rw [hΔ_eq]; ring
        rw [heq]
        have hsq_p : 0 ≤ (10 * c ^ 2 - 3.5) ^ 2 := sq_nonneg _
        have hsq_c : 0 ≤ c ^ 4 := by positivity
        linarith only [hR_ge6, hsq_p, hsq_c]
      have hdet0 : A * C - B ^ 2 = 0 := by
        dsimp only [A, B, C]
        rw [hΔ_eq]
        linear_combination (9 / 4 : ℝ) * (1 - c ^ 2) * hR_sq
      have hid : (A + C) * (1 - c ^ 2) * (tidalKernelEigPlus c - quadForm v (tidalKernelM y u)) =
          (A + C) * d ^ 2 * Δ + (A * a + B * b) ^ 2 + (B * a + C * b) ^ 2 := by
        have hstep1 : (1 - c ^ 2) * (tidalKernelEigPlus c - quadForm v (tidalKernelM y u)) =
            d ^ 2 * Δ + (A * a ^ 2 + 2 * B * a * b + C * b ^ 2) := by
          have hsub : 3 - 15 * c ^ 2 = tidalKernelEigPlus c - Δ := by
            dsimp only [Δ, tidalKernelEig2]; ring
          rw [hq, hsub]
          dsimp only [A, B, C]
          linear_combination Δ * hgram
        rw [mul_assoc, hstep1]
        linear_combination (a ^ 2 + b ^ 2) * hdet0
      have hprod_nn : 0 ≤ (A + C) * (1 - c ^ 2) *
          (tidalKernelEigPlus c - quadForm v (tidalKernelM y u)) := by
        have h1 : 0 ≤ (A + C) * d ^ 2 * Δ := by positivity
        have h2 : 0 ≤ (A * a + B * b) ^ 2 := sq_nonneg _
        have h3 : 0 ≤ (B * a + C * b) ^ 2 := sq_nonneg _
        linarith only [hid, h1, h2, h3]
      have hfac_pos : 0 < (A + C) * (1 - c ^ 2) := mul_pos hAC_pos hs_pos
      by_contra hlt
      push Not at hlt
      have hneg : (A + C) * (1 - c ^ 2) * (tidalKernelEigPlus c - quadForm v (tidalKernelM y u)) < 0 :=
        mul_neg_of_pos_of_neg hfac_pos (by linarith only [hlt])
      linarith only [hprod_nn, hneg]
    exact ⟨hlow, hhi⟩

private lemma thm102_part_a :
    -- (a1) Exact scaling identity 4π |y|⁵ dipolarVelKernel(y, u) = |u|² M(ŷ, û)
    ((∀ (y u : Vec3), 0 < vecSqNorm y → 0 < vecSqNorm u →
        let ry := Real.sqrt (vecSqNorm y)
        let ru := Real.sqrt (vecSqNorm u)
        let yhat : Vec3 := ry⁻¹ • y
        let uhat : Vec3 := ru⁻¹ • u
        vecSqNorm yhat = 1 ∧ vecSqNorm uhat = 1 ∧
        (4 * Real.pi * ry ^ 5) • dipolarVelKernel y u = vecSqNorm u • tidalKernelM yhat uhat) ∧
      -- (a2) Symmetry, tracelessness, full O(3) equivariance, Frobenius norm [224, 864],
      --      exact characteristic polynomial, eigenvalues ∈ [-12, +24], & Rayleigh bounds
      (∀ (y u : Vec3), vecSqNorm y = 1 → vecSqNorm u = 1 →
        let M := tidalKernelM y u
        let c := vecDot y u
        Mᵀ = M ∧
        M.trace = 0 ∧
        (∀ R : Mat3, Rᵀ * R = 1 → tidalKernelM (R *ᵥ y) (R *ᵥ u) = R * M * Rᵀ) ∧
        hsNormSq M = 810 * c ^ 4 - 180 * c ^ 2 + 234 ∧
        224 ≤ hsNormSq M ∧ hsNormSq M ≤ 864 ∧
        (∀ lam : ℝ, Matrix.det (lam • (1 : Mat3) - M) =
          (lam - tidalKernelEig2 c) * (lam - tidalKernelEigPlus c) * (lam - tidalKernelEigMinus c)) ∧
        (-12 ≤ tidalKernelEigMinus c ∧ tidalKernelEigMinus c ≤ tidalKernelEig2 c ∧
          tidalKernelEig2 c ≤ tidalKernelEigPlus c ∧ tidalKernelEigPlus c ≤ 24) ∧
        (∀ v : Vec3, vecSqNorm v = 1 →
          tidalKernelEigMinus c ≤ quadForm v M ∧ quadForm v M ≤ tidalKernelEigPlus c ∧
          -12 ≤ quadForm v M ∧ quadForm v M ≤ 24)) ∧
      -- (a3) Exact attainment of [-12, +24] (2:1 asymmetry) & [224, 864] Frobenius range
      (quadForm ![0, 0, 1] (tidalKernelM ![0, 0, 1] ![0, 0, 1]) = 24 ∧
        quadForm ![0, 0, 1] (tidalKernelM ![0, 0, 1] ![1, 0, 0]) = -12 ∧
        hsNormSq (tidalKernelM ![0, 0, 1] ![0, 0, 1]) = 864 ∧
        hsNormSq (tidalKernelM ![0, 0, 1] ![2 * Real.sqrt 2 / 3, 0, 1 / 3]) = 224)) := by
  refine ⟨?_, ?_, ?_⟩
  · -- (a1) Scaling identity
    intro y u hy hu
    dsimp only
    set ry := Real.sqrt (vecSqNorm y)
    set ru := Real.sqrt (vecSqNorm u)
    have hry_pos : 0 < ry := Real.sqrt_pos.mpr hy
    have hru_pos : 0 < ru := Real.sqrt_pos.mpr hu
    have hry_ne : ry ≠ 0 := ne_of_gt hry_pos
    have hru_ne : ru ≠ 0 := ne_of_gt hru_pos
    have hry2 : ry ^ 2 = vecSqNorm y := Real.sq_sqrt (le_of_lt hy)
    have hru2 : ru ^ 2 = vecSqNorm u := Real.sq_sqrt (le_of_lt hu)
    have hyhat : vecSqNorm (ry⁻¹ • y) = 1 := by
      have : vecSqNorm (ry⁻¹ • y) = (ry ^ 2)⁻¹ * vecSqNorm y := by
        simp only [m37_vecSqNorm_expand, Pi.smul_apply, smul_eq_mul]; ring
      rw [this, hry2, inv_mul_cancel₀ (ne_of_gt hy)]
    have huhat : vecSqNorm (ru⁻¹ • u) = 1 := by
      have : vecSqNorm (ru⁻¹ • u) = (ru ^ 2)⁻¹ * vecSqNorm u := by
        simp only [m37_vecSqNorm_expand, Pi.smul_apply, smul_eq_mul]; ring
      rw [this, hru2, inv_mul_cancel₀ (ne_of_gt hu)]
    refine ⟨hyhat, huhat, ?_⟩
    ext i j
    simp only [dipolarVelKernel, tidalKernelM, Matrix.smul_apply, Matrix.of_apply, smul_eq_mul,
      Pi.smul_apply]
    have hdot : vecDot (ry⁻¹ • y) (ru⁻¹ • u) = ry⁻¹ * ru⁻¹ * vecDot y u := by
      simp only [m37_vecDot_expand, Pi.smul_apply, smul_eq_mul]; ring
    rw [hdot]
    have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
    by_cases hij : i = j <;> simp only [hij, ↓reduceIte, mul_one, mul_zero] <;>
    · rw [← hry2, ← hru2, Real.sqrt_sq (le_of_lt hry_pos)]
      field_simp [hpi, hry_ne, hru_ne]
      try ring
  · -- (a2) Algebraic, equivariance, spectral, and Rayleigh properties
    intro y u hy hu
    dsimp only
    set c := vecDot y u
    have hc2 : c ^ 2 ≤ 1 := by
      have := m37_vecDot_sq_le y u; rw [hy, hu] at this; linarith
    have hsym := m37_tidalKernelM_sym y u
    have htr := m37_tidalKernelM_trace hy hu
    obtain ⟨hhs, htr3⟩ := m37_tidalKernelM_hsNormSq_and_trCube hy hu
    have heig := m37_tidalKernelEig_bounds hc2
    refine ⟨hsym, htr, fun R hR => m37_tidalKernelM_ortho hR y u, hhs, ?_, ?_, ?_, heig, ?_⟩
    · -- 224 ≤ 810 c⁴ - 180 c² + 234
      rw [hhs]; nlinarith [sq_nonneg (9 * c ^ 2 - 1)]
    · -- 810 c⁴ - 180 c² + 234 ≤ 864
      rw [hhs]; nlinarith [sq_nonneg c]
    · -- Characteristic polynomial
      intro lam
      rw [m37_det_sub_traceless _ htr, htr3]
      have hM2_tr : (tidalKernelM y u * tidalKernelM y u).trace = hsNormSq (tidalKernelM y u) := by
        unfold hsNormSq hsInner; rw [hsym]
      rw [hM2_tr, hhs]
      unfold tidalKernelEig2 tidalKernelEigPlus tidalKernelEigMinus
      have hD_nn : 0 ≤ 105 * c ^ 4 - 10 * c ^ 2 + 49 := by
        nlinarith [sq_nonneg (10 * c ^ 2 - 1), sq_nonneg c]
      have hR_sq := Real.sq_sqrt hD_nn
      dsimp only [c] at hR_sq ⊢
      linear_combination (9 / 4 : ℝ) * (lam - (3 - 15 * vecDot y u ^ 2)) * hR_sq
    · -- Rayleigh quotient bounds
      intro v hv
      obtain ⟨hlo, hhi⟩ := m37_tidalKernelM_rayleigh hy hu hv
      exact ⟨hlo, hhi, le_trans heig.1 hlo, le_trans hhi heig.2.2.2⟩
  · -- (a3) Exact attainment witnesses
    refine ⟨?_, ?_, ?_, ?_⟩
    · simp [quadForm, tidalKernelM, vecDot, Fin.sum_univ_three]; norm_num
    · simp [quadForm, tidalKernelM, vecDot, Fin.sum_univ_three]; norm_num
    · simp [m37_hsNormSq_expand, tidalKernelM, vecDot, Fin.sum_univ_three]; norm_num
    · have h1 : vecSqNorm (![0, 0, 1] : Vec3) = 1 := by simp [m37_vecSqNorm_expand]
      have h2 : vecSqNorm (![2 * Real.sqrt 2 / 3, 0, 1 / 3] : Vec3) = 1 := by
        simp only [m37_vecSqNorm_expand, Matrix.cons_val_zero, Matrix.cons_val_one,
          Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
        have hs : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
        nlinarith
      have hhs := (m37_tidalKernelM_hsNormSq_and_trCube h1 h2).1
      have hdot : vecDot ![0, 0, 1] ![2 * Real.sqrt 2 / 3, 0, 1 / 3] = 1 / 3 := by
        simp [m37_vecDot_expand]
      rw [hhs, hdot]; norm_num

-- Helper for Theorem 102(b): continuity of dipolarVelKernel on A₀(r) for r > 0
private lemma m37_dipolarVelKernel_sph_contOn {r : ℝ} (hr : 0 < r) {w : Vec3 → Vec3}
    (hw : Continuous w) (i j : Fin 3) :
    ContinuousOn (fun p : (ℝ × ℝ) × ℝ => dipolarVelKernel (sphPoint p.1.1 p.1.2 p.2)
      (w (sphPoint p.1.1 p.1.2 p.2)) i j)
      ((Set.Icc r (2 * r) ×ˢ Set.Icc (-1 : ℝ) 1) ×ˢ Set.Icc (0 : ℝ) (2 * Real.pi)) := by
  have hmap : Continuous (fun p : (ℝ × ℝ) × ℝ => sphPoint p.1.1 p.1.2 p.2) := by
    refine continuous_pi fun k => ?_
    fin_cases k
    · change Continuous (fun p : (ℝ × ℝ) × ℝ => p.1.1 * Real.sqrt (1 - p.1.2 ^ 2) * Real.cos p.2)
      fun_prop
    · change Continuous (fun p : (ℝ × ℝ) × ℝ => p.1.1 * Real.sqrt (1 - p.1.2 ^ 2) * Real.sin p.2)
      fun_prop
    · change Continuous (fun p : (ℝ × ℝ) × ℝ => p.1.1 * p.1.2)
      fun_prop
  have hw_comp : Continuous (fun p : (ℝ × ℝ) × ℝ => w (sphPoint p.1.1 p.1.2 p.2)) := hw.comp hmap
  have hden : ∀ p ∈ ((Set.Icc r (2 * r) ×ˢ Set.Icc (-1 : ℝ) 1) ×ˢ Set.Icc (0 : ℝ) (2 * Real.pi)),
      4 * Real.pi * (Real.sqrt (vecSqNorm (sphPoint p.1.1 p.1.2 p.2))) ^ 9 ≠ 0 := by
    intro p hp
    have hμ : p.1.2 ∈ Set.uIcc (-1 : ℝ) 1 := by
      simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hp.1.2
    rw [m37_sphPoint_sqNorm p.1.1 hμ p.2, Real.sqrt_sq (by linarith [hp.1.1.1])]
    have hρpos : 0 < p.1.1 := lt_of_lt_of_le hr hp.1.1.1
    positivity
  have hnum_cont : Continuous (fun p : (ℝ × ℝ) × ℝ =>
      let y := sphPoint p.1.1 p.1.2 p.2
      let u := w y
      let r2 := vecSqNorm y
      let yu := vecDot y u
      let u2 := vecSqNorm u
      (105 * yu ^ 2 - 15 * r2 * u2) * y i * y j
        - 30 * r2 * yu * (y i * u j + u i * y j)
        + 6 * r2 ^ 2 * u i * u j
        + (3 * r2 ^ 2 * u2 - 15 * r2 * yu ^ 2) * (if i = j then (1 : ℝ) else 0)) := by
    have hr2 : Continuous (fun p : (ℝ × ℝ) × ℝ => vecSqNorm (sphPoint p.1.1 p.1.2 p.2)) := by
      have : (fun p : (ℝ × ℝ) × ℝ => vecSqNorm (sphPoint p.1.1 p.1.2 p.2)) =
          fun p => (sphPoint p.1.1 p.1.2 p.2 0) ^ 2 + (sphPoint p.1.1 p.1.2 p.2 1) ^ 2 +
            (sphPoint p.1.1 p.1.2 p.2 2) ^ 2 := by funext p; exact m37_vecSqNorm_expand _
      rw [this]; fun_prop
    have hu2 : Continuous (fun p : (ℝ × ℝ) × ℝ => vecSqNorm (w (sphPoint p.1.1 p.1.2 p.2))) := by
      have : (fun p : (ℝ × ℝ) × ℝ => vecSqNorm (w (sphPoint p.1.1 p.1.2 p.2))) =
          fun p => (w (sphPoint p.1.1 p.1.2 p.2) 0) ^ 2 + (w (sphPoint p.1.1 p.1.2 p.2) 1) ^ 2 +
            (w (sphPoint p.1.1 p.1.2 p.2) 2) ^ 2 := by funext p; exact m37_vecSqNorm_expand _
      rw [this]; fun_prop
    have hyu : Continuous (fun p : (ℝ × ℝ) × ℝ =>
        vecDot (sphPoint p.1.1 p.1.2 p.2) (w (sphPoint p.1.1 p.1.2 p.2))) := by
      have : (fun p : (ℝ × ℝ) × ℝ =>
          vecDot (sphPoint p.1.1 p.1.2 p.2) (w (sphPoint p.1.1 p.1.2 p.2))) =
          fun p => sphPoint p.1.1 p.1.2 p.2 0 * w (sphPoint p.1.1 p.1.2 p.2) 0 +
            sphPoint p.1.1 p.1.2 p.2 1 * w (sphPoint p.1.1 p.1.2 p.2) 1 +
            sphPoint p.1.1 p.1.2 p.2 2 * w (sphPoint p.1.1 p.1.2 p.2) 2 := by
        funext p; exact m37_vecDot_expand _ _
      rw [this]; fun_prop
    have hyi : Continuous (fun p : (ℝ × ℝ) × ℝ => sphPoint p.1.1 p.1.2 p.2 i) :=
      (continuous_apply i).comp hmap
    have hyj : Continuous (fun p : (ℝ × ℝ) × ℝ => sphPoint p.1.1 p.1.2 p.2 j) :=
      (continuous_apply j).comp hmap
    have hui : Continuous (fun p : (ℝ × ℝ) × ℝ => w (sphPoint p.1.1 p.1.2 p.2) i) :=
      (continuous_apply i).comp hw_comp
    have huj : Continuous (fun p : (ℝ × ℝ) × ℝ => w (sphPoint p.1.1 p.1.2 p.2) j) :=
      (continuous_apply j).comp hw_comp
    dsimp only
    fun_prop
  have hden_cont : Continuous (fun p : (ℝ × ℝ) × ℝ =>
      4 * Real.pi * (Real.sqrt (vecSqNorm (sphPoint p.1.1 p.1.2 p.2))) ^ 9) := by
    have hr2 : Continuous (fun p : (ℝ × ℝ) × ℝ => vecSqNorm (sphPoint p.1.1 p.1.2 p.2)) := by
      have : (fun p : (ℝ × ℝ) × ℝ => vecSqNorm (sphPoint p.1.1 p.1.2 p.2)) =
          fun p => (sphPoint p.1.1 p.1.2 p.2 0) ^ 2 + (sphPoint p.1.1 p.1.2 p.2 1) ^ 2 +
            (sphPoint p.1.1 p.1.2 p.2 2) ^ 2 := by funext p; exact m37_vecSqNorm_expand _
      rw [this]; fun_prop
    fun_prop
  exact hnum_cont.continuousOn.div hden_cont.continuousOn hden

private lemma thm102_part_b :
    -- (b1) Basis-free wavenumber-independent L² annular floors on A₀(r):
    --      ‖T_{A₀}‖_F ≤ (6√6/(π r⁵)) E_{A₀}(w),
    --      2× sharper extensional projection -ωᵀ T_{A₀} ω / W₂ ≤ (6/(π r⁵)) E_{A₀}(w)
    --      and η(T_{A₀}, ω) ‖T_{A₀}‖_F ≤ (3√6/(π r⁵)) E_{A₀}(w)
    ((∀ (r : ℝ) (w : Vec3 → Vec3), 0 < r → Continuous w →
        let T := annularDipolarMatInt3D r w
        Real.sqrt (hsNormSq T) ≤
          (6 * Real.sqrt 6 / (Real.pi * r ^ 5)) * annularKineticEnergy r w ∧
        (∀ ω : Vec3, 0 < invW2 ω →
          -(quadForm ω T) / invW2 ω ≤ (6 / (Real.pi * r ^ 5)) * annularKineticEnergy r w ∧
          tidalAlignEff T ω * Real.sqrt (hsNormSq T) ≤
            (3 * Real.sqrt 6 / (Real.pi * r ^ 5)) * annularKineticEnergy r w)) ∧
      -- (b2) GS-8 exact Galilean-invariant smooth-cutoff double-IBP pointwise divergence identity
      --      holding for EVERY constant shift c ∈ ℝ³:
      --      -F · (2 Q) - ∑_{i,j} H_F_{ij} (u_i - c_i)(u_j - c_j) = div(J(u - c))
      (∀ (u c gF : Vec3) (A HF : Mat3) (D2u : Fin 3 → Fin 3 → Fin 3 → ℝ) (F : ℝ),
        A.trace = 0 →
        (∀ j : Fin 3, ∑ i : Fin 3, D2u i j i = 0) →
        let w : Vec3 := u - c
        let divJ : ℝ :=
          ∑ i : Fin 3,
            (gF i * (∑ j : Fin 3, w j * A i j) +
              F * (∑ j : Fin 3, (A j i * A i j + w j * D2u i j i)) -
              (∑ j : Fin 3, (HF i j * w j + gF j * A j i)) * w i -
              (∑ j : Fin 3, gF j * w j) * A i i);
        divJ = -F * (2 * invQ A) - ∑ i : Fin 3, ∑ j : Fin 3, HF i j * w i * w j) ∧
      -- (b3) GS-8 exact annular parallel-axis variance-energy minimum & Galilean invariance
      (∀ (r : ℝ) (u : Vec3 → Vec3) (c U₀ : Vec3), 0 < r → Continuous u →
        annularKineticEnergy r (fun y => u y - c) =
          annularVarEnergy r u + (14 * Real.pi / 3) * r ^ 3 * vecSqNorm (annularMeanVel r u - c) ∧
        annularVarEnergy r u ≤ annularKineticEnergy r (fun y => u y - c) ∧
        annularVarEnergy r (fun y => u y + U₀) = annularVarEnergy r u) ∧
      -- (b4) Explicit CE 1 sharp-indicator boundary-blowup caveat: C¹ transition of width ε
      --      has second derivative 6/ε² → +∞ as ε → 0⁺ (forbidding sharp-indicator double-IBP!)
      ((∀ ε : ℝ, 0 < ε →
        let h : ℝ → ℝ := fun t => 3 * (t / ε) ^ 2 - 2 * (t / ε) ^ 3
        let h' : ℝ → ℝ := fun t => 6 * t / ε ^ 2 - 6 * t ^ 2 / ε ^ 3
        h 0 = 0 ∧ h ε = 1 ∧ h' 0 = 0 ∧ h' ε = 0 ∧
        (∀ t : ℝ, HasDerivAt h (h' t) t) ∧
        HasDerivAt h' (6 / ε ^ 2) 0) ∧
        Tendsto (fun ε : ℝ => 6 / ε ^ 2) (nhdsWithin 0 (Set.Ioi 0)) atTop)) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · -- (b1) Basis-free L² annular floors
    intro r w hr hw
    dsimp only
    set T := annularDipolarMatInt3D r w
    have hpi_pos : 0 < Real.pi := Real.pi_pos
    have hcont_wsq : Continuous (fun y : Vec3 => vecSqNorm (w y)) := by
      have : (fun y : Vec3 => vecSqNorm (w y)) =
          fun y => (w y 0) ^ 2 + (w y 1) ^ 2 + (w y 2) ^ 2 := by funext y; exact m37_vecSqNorm_expand _
      rw [this]; fun_prop
    have hcont_dip : ∀ i j : Fin 3, ContinuousOn
        (fun p : (ℝ × ℝ) × ℝ => dipolarVelKernel (sphPoint p.1.1 p.1.2 p.2)
          (w (sphPoint p.1.1 p.1.2 p.2)) i j)
        ((Set.Icc r (2 * r) ×ˢ Set.Icc (-1 : ℝ) 1) ×ˢ Set.Icc (0 : ℝ) (2 * Real.pi)) :=
      fun i j => m37_dipolarVelKernel_sph_contOn hr hw i j
    -- Linearity of hsInner B T into a single annular integral
    have h_inner_int : ∀ B : Mat3,
        hsInner B T = annularScalarInt3D r (fun y => hsInner B (dipolarVelKernel y (w y))) := by
      intro B
      have hsum : (fun y => hsInner B (dipolarVelKernel y (w y))) =
          fun y =>
            (B 0 0 * dipolarVelKernel y (w y) 0 0 + B 0 1 * dipolarVelKernel y (w y) 0 1 +
              B 0 2 * dipolarVelKernel y (w y) 0 2) +
            ((B 1 0 * dipolarVelKernel y (w y) 1 0 + B 1 1 * dipolarVelKernel y (w y) 1 1 +
              B 1 2 * dipolarVelKernel y (w y) 1 2) +
             (B 2 0 * dipolarVelKernel y (w y) 2 0 + B 2 1 * dipolarVelKernel y (w y) 2 1 +
              B 2 2 * dipolarVelKernel y (w y) 2 2)) := by
        funext y; rw [m37_hsInner_expand]; ring
      have hc_ij : ∀ i j : Fin 3, ContinuousOn
          (fun p : (ℝ × ℝ) × ℝ => B i j * dipolarVelKernel (sphPoint p.1.1 p.1.2 p.2)
            (w (sphPoint p.1.1 p.1.2 p.2)) i j)
          ((Set.Icc r (2 * r) ×ˢ Set.Icc (-1 : ℝ) 1) ×ˢ Set.Icc (0 : ℝ) (2 * Real.pi)) :=
        fun i j => m37_contOn_const_mul (B i j) (hcont_dip i j)
      rw [hsum,
        m37_annularScalarInt3D_add (le_of_lt hr)
          (m37_contOn_add (m37_contOn_add (hc_ij 0 0) (hc_ij 0 1)) (hc_ij 0 2))
          (m37_contOn_add (m37_contOn_add (m37_contOn_add (hc_ij 1 0) (hc_ij 1 1)) (hc_ij 1 2))
            (m37_contOn_add (m37_contOn_add (hc_ij 2 0) (hc_ij 2 1)) (hc_ij 2 2))),
        m37_annularScalarInt3D_add (le_of_lt hr) (m37_contOn_add (hc_ij 0 0) (hc_ij 0 1)) (hc_ij 0 2),
        m37_annularScalarInt3D_add (le_of_lt hr) (hc_ij 0 0) (hc_ij 0 1),
        m37_annularScalarInt3D_add (le_of_lt hr)
          (m37_contOn_add (m37_contOn_add (hc_ij 1 0) (hc_ij 1 1)) (hc_ij 1 2))
          (m37_contOn_add (m37_contOn_add (hc_ij 2 0) (hc_ij 2 1)) (hc_ij 2 2)),
        m37_annularScalarInt3D_add (le_of_lt hr) (m37_contOn_add (hc_ij 1 0) (hc_ij 1 1)) (hc_ij 1 2),
        m37_annularScalarInt3D_add (le_of_lt hr) (hc_ij 1 0) (hc_ij 1 1),
        m37_annularScalarInt3D_add (le_of_lt hr) (m37_contOn_add (hc_ij 2 0) (hc_ij 2 1)) (hc_ij 2 2),
        m37_annularScalarInt3D_add (le_of_lt hr) (hc_ij 2 0) (hc_ij 2 1)]
      simp_rw [m37_annularScalarInt3D_const_mul]
      rw [m37_hsInner_expand]
      simp only [T, annularDipolarMatInt3D, Matrix.of_apply]
      ring
    -- Pointwise Frobenius norm bound on dipolarVelKernel(y, u)
    have hpt_frob : ∀ y u : Vec3, 0 < vecSqNorm y →
        hsNormSq (dipolarVelKernel y u) ≤
          (54 / (Real.pi ^ 2 * (Real.sqrt (vecSqNorm y)) ^ 10)) * (vecSqNorm u) ^ 2 := by
      intro y u hy
      set ry := Real.sqrt (vecSqNorm y)
      have hry_pos : 0 < ry := Real.sqrt_pos.mpr hy
      by_cases hu : vecSqNorm u = 0
      · have hu0 : ∀ k : Fin 3, u k = 0 := by
          rw [m37_vecSqNorm_expand] at hu
          have h0 : u 0 = 0 := by nlinarith
          have h1 : u 1 = 0 := by nlinarith
          have h2 : u 2 = 0 := by nlinarith
          intro k; fin_cases k <;> assumption
        have hd0 : dipolarVelKernel y u = 0 := by
          ext i j
          simp only [dipolarVelKernel, Matrix.of_apply, Matrix.zero_apply, vecDot, vecSqNorm,
            Fin.sum_univ_three, hu0 0, hu0 1, hu0 2, hu0 i, hu0 j]
          ring
        rw [hd0, hu]; simp [m37_hsNormSq_expand]
      · have hu_pos : 0 < vecSqNorm u := lt_of_le_of_ne (by rw [m37_vecSqNorm_expand]; positivity) (Ne.symm hu)
        obtain ⟨hyhat, huhat, hscale⟩ := thm102_part_a.1 y u hy hu_pos
        have hM_bd := (thm102_part_a.2.1 _ _ hyhat huhat).2.2.2.2.2.1
        have hhs_smul : ∀ (a : ℝ) (M : Mat3), hsNormSq (a • M) = a ^ 2 * hsNormSq M := by
          intro a M; simp only [m37_hsNormSq_expand, Matrix.smul_apply, smul_eq_mul]; ring
        have h1 : (4 * Real.pi * ry ^ 5) ^ 2 * hsNormSq (dipolarVelKernel y u) =
            (vecSqNorm u) ^ 2 * hsNormSq (tidalKernelM (ry⁻¹ • y) ((Real.sqrt (vecSqNorm u))⁻¹ • u)) := by
          rw [← hhs_smul, ← hhs_smul, hscale]
        have hden_pos : 0 < (4 * Real.pi * ry ^ 5) ^ 2 := by positivity
        have hle_num : (4 * Real.pi * ry ^ 5) ^ 2 * hsNormSq (dipolarVelKernel y u) ≤
            (vecSqNorm u) ^ 2 * 864 := by
          rw [h1]; exact mul_le_mul_of_nonneg_left hM_bd (sq_nonneg _)
        have htarget : (4 * Real.pi * ry ^ 5) ^ 2 *
            ((54 / (Real.pi ^ 2 * ry ^ 10)) * (vecSqNorm u) ^ 2) = (vecSqNorm u) ^ 2 * 864 := by
          have hpi_ne : Real.pi ≠ 0 := ne_of_gt hpi_pos
          have hry_ne : ry ≠ 0 := ne_of_gt hry_pos
          field_simp [hpi_ne, hry_ne]; ring
        nlinarith
    -- Part (b1a): Frobenius floor
    have hfrob : Real.sqrt (hsNormSq T) ≤
        (6 * Real.sqrt 6 / (Real.pi * r ^ 5)) * annularKineticEnergy r w := by
      by_cases hT0 : hsNormSq T = 0
      · rw [hT0, Real.sqrt_zero]
        have hE_nn : 0 ≤ annularKineticEnergy r w := by
          unfold annularKineticEnergy
          have h0 : annularScalarInt3D r (fun _ => (0 : ℝ)) = 0 := by
            rw [m37_annularScalarInt3D_const]; ring
          have hle := m37_annularScalarInt3D_mono (le_of_lt hr)
            (m37_cont_sph_ann_of_cont continuous_const) (m37_cont_sph_ann_of_cont hcont_wsq)
            (fun _ _ _ _ _ _ => by rw [m37_vecSqNorm_expand]; positivity)
          linarith
        positivity
      · have hTpos : 0 < hsNormSq T := lt_of_le_of_ne (hsNormSq_nonneg T) (Ne.symm hT0)
        set nT := Real.sqrt (hsNormSq T)
        have hnT_pos : 0 < nT := Real.sqrt_pos.mpr hTpos
        set B : Mat3 := nT⁻¹ • T
        have hB_norm : hsNormSq B = 1 := by
          have : hsNormSq B = (nT ^ 2)⁻¹ * hsNormSq T := by
            simp only [B, m37_hsNormSq_expand, Matrix.smul_apply, smul_eq_mul]; ring
          rw [this, Real.sq_sqrt (le_of_lt hTpos), inv_mul_cancel₀ (ne_of_gt hTpos)]
        have hBT : hsInner B T = nT := by
          have : hsInner B T = nT⁻¹ * hsNormSq T := by
            simp only [B, m37_hsInner_expand, m37_hsNormSq_expand, Matrix.smul_apply, smul_eq_mul]
            ring
          rw [this, ← Real.sq_sqrt (le_of_lt hTpos)]
          have hne : nT ≠ 0 := ne_of_gt hnT_pos
          dsimp only [nT] at hne ⊢
          field_simp [hne]
        rw [← hBT, h_inner_int B]
        have hcont_lhs : ContinuousOn
            (fun p : (ℝ × ℝ) × ℝ => hsInner B (dipolarVelKernel (sphPoint p.1.1 p.1.2 p.2)
              (w (sphPoint p.1.1 p.1.2 p.2))))
            ((Set.Icc r (2 * r) ×ˢ Set.Icc (-1 : ℝ) 1) ×ˢ Set.Icc (0 : ℝ) (2 * Real.pi)) := by
          have : (fun p : (ℝ × ℝ) × ℝ => hsInner B (dipolarVelKernel (sphPoint p.1.1 p.1.2 p.2)
              (w (sphPoint p.1.1 p.1.2 p.2)))) =
              fun p =>
                B 0 0 * dipolarVelKernel (sphPoint p.1.1 p.1.2 p.2) (w (sphPoint p.1.1 p.1.2 p.2)) 0 0 +
                B 0 1 * dipolarVelKernel (sphPoint p.1.1 p.1.2 p.2) (w (sphPoint p.1.1 p.1.2 p.2)) 0 1 +
                B 0 2 * dipolarVelKernel (sphPoint p.1.1 p.1.2 p.2) (w (sphPoint p.1.1 p.1.2 p.2)) 0 2 +
                B 1 0 * dipolarVelKernel (sphPoint p.1.1 p.1.2 p.2) (w (sphPoint p.1.1 p.1.2 p.2)) 1 0 +
                B 1 1 * dipolarVelKernel (sphPoint p.1.1 p.1.2 p.2) (w (sphPoint p.1.1 p.1.2 p.2)) 1 1 +
                B 1 2 * dipolarVelKernel (sphPoint p.1.1 p.1.2 p.2) (w (sphPoint p.1.1 p.1.2 p.2)) 1 2 +
                B 2 0 * dipolarVelKernel (sphPoint p.1.1 p.1.2 p.2) (w (sphPoint p.1.1 p.1.2 p.2)) 2 0 +
                B 2 1 * dipolarVelKernel (sphPoint p.1.1 p.1.2 p.2) (w (sphPoint p.1.1 p.1.2 p.2)) 2 1 +
                B 2 2 * dipolarVelKernel (sphPoint p.1.1 p.1.2 p.2) (w (sphPoint p.1.1 p.1.2 p.2)) 2 2 := by
            funext p; exact m37_hsInner_expand _ _
          rw [this]
          exact ((((((((continuousOn_const.mul (hcont_dip 0 0)).add
            (continuousOn_const.mul (hcont_dip 0 1))).add
            (continuousOn_const.mul (hcont_dip 0 2))).add
            (continuousOn_const.mul (hcont_dip 1 0))).add
            (continuousOn_const.mul (hcont_dip 1 1))).add
            (continuousOn_const.mul (hcont_dip 1 2))).add
            (continuousOn_const.mul (hcont_dip 2 0))).add
            (continuousOn_const.mul (hcont_dip 2 1))).add
            (continuousOn_const.mul (hcont_dip 2 2))
        have hle := m37_annularScalarInt3D_mono
          (f := fun y => hsInner B (dipolarVelKernel y (w y)))
          (g := fun y => (3 * Real.sqrt 6 / (Real.pi * r ^ 5)) * vecSqNorm (w y))
          (le_of_lt hr) hcont_lhs
          (m37_cont_sph_ann_of_cont (m37_cont_const_mul (3 * Real.sqrt 6 / (Real.pi * r ^ 5)) hcont_wsq))
          (fun ρ hρ μ hμ φ _ => by
            have hμ' : μ ∈ Set.uIcc (-1 : ℝ) 1 := by
              simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
            have hsq_y : vecSqNorm (sphPoint ρ μ φ) = ρ ^ 2 := m37_sphPoint_sqNorm ρ hμ' φ
            have hρ_pos : 0 < ρ := lt_of_lt_of_le hr hρ.1
            have hy_pos : 0 < vecSqNorm (sphPoint ρ μ φ) := by rw [hsq_y]; positivity
            have hcs := m37_hsInner_sq_le B (dipolarVelKernel (sphPoint ρ μ φ) (w (sphPoint ρ μ φ)))
            rw [hB_norm, one_mul] at hcs
            have hfb := hpt_frob (sphPoint ρ μ φ) (w (sphPoint ρ μ φ)) hy_pos
            rw [hsq_y, Real.sqrt_sq (le_of_lt hρ_pos)] at hfb
            have hr10_le : r ^ 10 ≤ ρ ^ 10 := pow_le_pow_left₀ (le_of_lt hr) hρ.1 10
            have hinv : 54 / (Real.pi ^ 2 * ρ ^ 10) ≤ 54 / (Real.pi ^ 2 * r ^ 10) :=
              div_le_div_of_nonneg_left (by norm_num) (by positivity)
                (mul_le_mul_of_nonneg_left hr10_le (sq_nonneg _))
            have hsq_rhs : ((3 * Real.sqrt 6 / (Real.pi * r ^ 5)) * vecSqNorm (w (sphPoint ρ μ φ))) ^ 2 =
                (54 / (Real.pi ^ 2 * r ^ 10)) * (vecSqNorm (w (sphPoint ρ μ φ))) ^ 2 := by
              rw [mul_pow, div_pow, mul_pow, mul_pow, Real.sq_sqrt (by norm_num)]; ring
            have hwnn : 0 ≤ vecSqNorm (w (sphPoint ρ μ φ)) := by rw [m37_vecSqNorm_expand]; positivity
            have hrhs_nn : 0 ≤ (3 * Real.sqrt 6 / (Real.pi * r ^ 5)) * vecSqNorm (w (sphPoint ρ μ φ)) := by
              positivity
            have hsq_le : (hsInner B (dipolarVelKernel (sphPoint ρ μ φ) (w (sphPoint ρ μ φ)))) ^ 2 ≤
                ((3 * Real.sqrt 6 / (Real.pi * r ^ 5)) * vecSqNorm (w (sphPoint ρ μ φ))) ^ 2 := by
              rw [hsq_rhs]
              exact le_trans hcs (le_trans hfb (mul_le_mul_of_nonneg_right hinv (sq_nonneg _)))
            nlinarith)
        rw [m37_annularScalarInt3D_const_mul] at hle
        unfold annularKineticEnergy
        have hrew : (6 * Real.sqrt 6 / (Real.pi * r ^ 5)) *
              ((1 / 2 : ℝ) * annularScalarInt3D r fun y => vecSqNorm (w y)) =
            (3 * Real.sqrt 6 / (Real.pi * r ^ 5)) * annularScalarInt3D r fun y => vecSqNorm (w y) := by ring
        linarith only [hle, hrew]
    refine ⟨hfrob, ?_⟩
    -- Part (b1b): 2× sharper extensional projection ceiling
    intro ω hW2
    set nω := Real.sqrt (invW2 ω)
    have hnω_pos : 0 < nω := Real.sqrt_pos.mpr hW2
    set v : Vec3 := nω⁻¹ • ω
    have hv : vecSqNorm v = 1 := by
      have : vecSqNorm v = (nω ^ 2)⁻¹ * invW2 ω := by
        simp only [v, invW2, m37_vecSqNorm_expand, Pi.smul_apply, smul_eq_mul]; ring
      rw [this, Real.sq_sqrt (le_of_lt hW2), inv_mul_cancel₀ (ne_of_gt hW2)]
    have hq_eq : -(quadForm ω T) / invW2 ω = hsInner (-(outerProd v v)) T := by
      have h1 : hsInner (-(outerProd v v)) T = -quadForm v T := by
        simp only [m37_hsInner_expand, quadForm, outerProd, Matrix.neg_apply, Matrix.of_apply,
          Fin.sum_univ_three]; ring
      have h2 : quadForm v T = quadForm ω T / invW2 ω := by
        have : quadForm v T = (nω ^ 2)⁻¹ * quadForm ω T := by
          simp only [v, quadForm, Pi.smul_apply, smul_eq_mul, Fin.sum_univ_three]; ring
        rw [this, Real.sq_sqrt (le_of_lt hW2), div_eq_inv_mul]
      rw [h1, h2]; ring
    have hext_bd : -(quadForm ω T) / invW2 ω ≤ (6 / (Real.pi * r ^ 5)) * annularKineticEnergy r w := by
      rw [hq_eq, h_inner_int (-(outerProd v v))]
      have hcont_lhs : ContinuousOn
          (fun p : (ℝ × ℝ) × ℝ => hsInner (-(outerProd v v))
            (dipolarVelKernel (sphPoint p.1.1 p.1.2 p.2) (w (sphPoint p.1.1 p.1.2 p.2))))
          ((Set.Icc r (2 * r) ×ˢ Set.Icc (-1 : ℝ) 1) ×ˢ Set.Icc (0 : ℝ) (2 * Real.pi)) := by
        set B := -(outerProd v v)
        have : (fun p : (ℝ × ℝ) × ℝ => hsInner B (dipolarVelKernel (sphPoint p.1.1 p.1.2 p.2)
            (w (sphPoint p.1.1 p.1.2 p.2)))) =
            fun p =>
              B 0 0 * dipolarVelKernel (sphPoint p.1.1 p.1.2 p.2) (w (sphPoint p.1.1 p.1.2 p.2)) 0 0 +
              B 0 1 * dipolarVelKernel (sphPoint p.1.1 p.1.2 p.2) (w (sphPoint p.1.1 p.1.2 p.2)) 0 1 +
              B 0 2 * dipolarVelKernel (sphPoint p.1.1 p.1.2 p.2) (w (sphPoint p.1.1 p.1.2 p.2)) 0 2 +
              B 1 0 * dipolarVelKernel (sphPoint p.1.1 p.1.2 p.2) (w (sphPoint p.1.1 p.1.2 p.2)) 1 0 +
              B 1 1 * dipolarVelKernel (sphPoint p.1.1 p.1.2 p.2) (w (sphPoint p.1.1 p.1.2 p.2)) 1 1 +
              B 1 2 * dipolarVelKernel (sphPoint p.1.1 p.1.2 p.2) (w (sphPoint p.1.1 p.1.2 p.2)) 1 2 +
              B 2 0 * dipolarVelKernel (sphPoint p.1.1 p.1.2 p.2) (w (sphPoint p.1.1 p.1.2 p.2)) 2 0 +
              B 2 1 * dipolarVelKernel (sphPoint p.1.1 p.1.2 p.2) (w (sphPoint p.1.1 p.1.2 p.2)) 2 1 +
              B 2 2 * dipolarVelKernel (sphPoint p.1.1 p.1.2 p.2) (w (sphPoint p.1.1 p.1.2 p.2)) 2 2 := by
          funext p; exact m37_hsInner_expand _ _
        rw [this]
        exact ((((((((continuousOn_const.mul (hcont_dip 0 0)).add
          (continuousOn_const.mul (hcont_dip 0 1))).add
          (continuousOn_const.mul (hcont_dip 0 2))).add
          (continuousOn_const.mul (hcont_dip 1 0))).add
          (continuousOn_const.mul (hcont_dip 1 1))).add
          (continuousOn_const.mul (hcont_dip 1 2))).add
          (continuousOn_const.mul (hcont_dip 2 0))).add
          (continuousOn_const.mul (hcont_dip 2 1))).add
          (continuousOn_const.mul (hcont_dip 2 2))
      have hle := m37_annularScalarInt3D_mono
        (f := fun y => hsInner (-(outerProd v v)) (dipolarVelKernel y (w y)))
        (g := fun y => (3 / (Real.pi * r ^ 5)) * vecSqNorm (w y))
        (le_of_lt hr) hcont_lhs
        (m37_cont_sph_ann_of_cont (m37_cont_const_mul (3 / (Real.pi * r ^ 5)) hcont_wsq))
        (fun ρ hρ μ hμ φ _ => by
          have hμ' : μ ∈ Set.uIcc (-1 : ℝ) 1 := by
            simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
          have hsq_y : vecSqNorm (sphPoint ρ μ φ) = ρ ^ 2 := m37_sphPoint_sqNorm ρ hμ' φ
          have hρ_pos : 0 < ρ := lt_of_lt_of_le hr hρ.1
          have hy_pos : 0 < vecSqNorm (sphPoint ρ μ φ) := by rw [hsq_y]; positivity
          set y := sphPoint ρ μ φ
          set u := w y
          have hq_hs : hsInner (-(outerProd v v)) (dipolarVelKernel y u) = -quadForm v (dipolarVelKernel y u) := by
            simp only [m37_hsInner_expand, quadForm, outerProd, Matrix.neg_apply, Matrix.of_apply,
              Fin.sum_univ_three]; ring
          rw [hq_hs]
          by_cases hu : vecSqNorm u = 0
          · have hu0 : ∀ k : Fin 3, u k = 0 := by
              rw [m37_vecSqNorm_expand] at hu
              have h0 : u 0 = 0 := by nlinarith
              have h1 : u 1 = 0 := by nlinarith
              have h2 : u 2 = 0 := by nlinarith
              intro k; fin_cases k <;> assumption
            have hd0 : dipolarVelKernel y u = 0 := by
              ext i j
              simp only [dipolarVelKernel, Matrix.of_apply, Matrix.zero_apply, vecDot, vecSqNorm,
                Fin.sum_univ_three, hu0 0, hu0 1, hu0 2, hu0 i, hu0 j]; ring
            rw [hd0, hu]; simp [quadForm]
          · have hu_pos : 0 < vecSqNorm u :=
              lt_of_le_of_ne (by rw [m37_vecSqNorm_expand]; positivity) (Ne.symm hu)
            obtain ⟨hyhat, huhat, hscale⟩ := thm102_part_a.1 y u hy_pos hu_pos
            have hM_lo := ((thm102_part_a.2.1 _ _ hyhat huhat).2.2.2.2.2.2.2.2 v hv).2.2.1
            have hq_smul : ∀ (a : ℝ) (M : Mat3), quadForm v (a • M) = a * quadForm v M := by
              intro a M; simp only [quadForm, Matrix.smul_apply, smul_eq_mul, Fin.sum_univ_three]; ring
            have h1 : (4 * Real.pi * ρ ^ 5) * (-quadForm v (dipolarVelKernel y u)) =
                vecSqNorm u * (-quadForm v (tidalKernelM ((Real.sqrt (vecSqNorm y))⁻¹ • y)
                  ((Real.sqrt (vecSqNorm u))⁻¹ • u))) := by
              have hry : Real.sqrt (vecSqNorm y) = ρ := by rw [hsq_y, Real.sqrt_sq (le_of_lt hρ_pos)]
              have := congr_arg (fun M => -quadForm v M) hscale
              simp only [hq_smul] at this
              rw [hry] at this ⊢
              linarith only [this]
            have hle1 : (4 * Real.pi * ρ ^ 5) * (-quadForm v (dipolarVelKernel y u)) ≤
                12 * vecSqNorm u := by
              rw [h1]; nlinarith
            have hρ5_pos : 0 < 4 * Real.pi * ρ ^ 5 := by positivity
            have hle2 : -quadForm v (dipolarVelKernel y u) ≤ (3 / (Real.pi * ρ ^ 5)) * vecSqNorm u := by
              have hpi_ne : Real.pi ≠ 0 := ne_of_gt hpi_pos
              have hρ_ne : ρ ≠ 0 := ne_of_gt hρ_pos
              have : (4 * Real.pi * ρ ^ 5) * ((3 / (Real.pi * ρ ^ 5)) * vecSqNorm u) = 12 * vecSqNorm u := by
                field_simp [hpi_ne, hρ_ne]; ring
              nlinarith
            have hr5_le : r ^ 5 ≤ ρ ^ 5 := pow_le_pow_left₀ (le_of_lt hr) hρ.1 5
            have hinv : 3 / (Real.pi * ρ ^ 5) ≤ 3 / (Real.pi * r ^ 5) :=
              div_le_div_of_nonneg_left (by norm_num) (by positivity)
                (mul_le_mul_of_nonneg_left hr5_le (le_of_lt hpi_pos))
            exact le_trans hle2 (mul_le_mul_of_nonneg_right hinv (le_of_lt hu_pos)))
      rw [m37_annularScalarInt3D_const_mul] at hle
      unfold annularKineticEnergy
      have hrew : (6 / (Real.pi * r ^ 5)) *
            ((1 / 2 : ℝ) * annularScalarInt3D r fun y => vecSqNorm (w y)) =
          (3 / (Real.pi * r ^ 5)) * annularScalarInt3D r fun y => vecSqNorm (w y) := by ring
      linarith only [hle, hrew]
    refine ⟨hext_bd, ?_⟩
    -- Convert extensional projection bound to η(T, ω) ‖T‖_F ≤ (3√6/(π r⁵)) E_{A₀}(w)
    unfold tidalAlignEff
    by_cases hT0 : Real.sqrt (hsNormSq T) = 0
    · simp only [hT0, or_true, ↓reduceIte, zero_mul]
      have hE_nn : 0 ≤ annularKineticEnergy r w := by
        unfold annularKineticEnergy
        have h0 : annularScalarInt3D r (fun _ => (0 : ℝ)) = 0 := by
          rw [m37_annularScalarInt3D_const]; ring
        have hle := m37_annularScalarInt3D_mono (le_of_lt hr)
          (m37_cont_sph_ann_of_cont continuous_const) (m37_cont_sph_ann_of_cont hcont_wsq)
          (fun _ _ _ _ _ _ => by rw [m37_vecSqNorm_expand]; positivity)
        linarith
      positivity
    · have hW2_ne : invW2 ω ≠ 0 := ne_of_gt hW2
      have hcond : ¬ (invW2 ω = 0 ∨ Real.sqrt (hsNormSq T) = 0) := by
        push Not; exact ⟨hW2_ne, hT0⟩
      simp only [hcond, ↓reduceIte]
      have hsq23 : Real.sqrt (2 / 3 : ℝ) ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr (by norm_num))
      have hident : (-2 * quadForm ω T) / (2 * Real.sqrt (2 / 3 : ℝ) * invW2 ω * Real.sqrt (hsNormSq T)) *
          Real.sqrt (hsNormSq T) =
          (Real.sqrt 6 / 2) * (-(quadForm ω T) / invW2 ω) := by
        have hmul : Real.sqrt (2 / 3 : ℝ) * Real.sqrt 6 = 2 := by
          rw [← Real.sqrt_mul (by norm_num), show (2 / 3 : ℝ) * 6 = 2 ^ 2 by norm_num,
            Real.sqrt_sq (by norm_num)]
        have hinv : 1 / Real.sqrt (2 / 3 : ℝ) = Real.sqrt 6 / 2 := by
          field_simp [hsq23]; linarith only [hmul]
        calc (-2 * quadForm ω T) / (2 * Real.sqrt (2 / 3 : ℝ) * invW2 ω * Real.sqrt (hsNormSq T)) *
              Real.sqrt (hsNormSq T)
            = (1 / Real.sqrt (2 / 3 : ℝ)) * (-(quadForm ω T) / invW2 ω) := by
                field_simp [hW2_ne, hT0, hsq23]
          _ = (Real.sqrt 6 / 2) * (-(quadForm ω T) / invW2 ω) := by rw [hinv]
      rw [hident]
      have hmul_bd := mul_le_mul_of_nonneg_left hext_bd (by positivity : (0 : ℝ) ≤ Real.sqrt 6 / 2)
      have hconst : (Real.sqrt 6 / 2) * ((6 / (Real.pi * r ^ 5)) * annularKineticEnergy r w) =
          (3 * Real.sqrt 6 / (Real.pi * r ^ 5)) * annularKineticEnergy r w := by ring
      linarith
  · -- (b2) GS-8 Galilean-invariant smooth-cutoff double-IBP pointwise divergence identity
    intro u c gF A HF D2u F hAtr hdiv2
    dsimp only
    have h2Q : 2 * invQ A = -(∑ i : Fin 3, ∑ j : Fin 3, A j i * A i j) := by
      simp only [invQ, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three]
      ring
    rw [h2Q]
    have hd0 := hdiv2 0
    have hd1 := hdiv2 1
    have hd2 := hdiv2 2
    have hA_tr : A 0 0 + A 1 1 + A 2 2 = 0 := by simpa [m37_trace_expand] using hAtr
    simp only [Fin.sum_univ_three, Pi.sub_apply] at hd0 hd1 hd2 ⊢
    linear_combination
      F * ((u 0 - c 0) * hd0 + (u 1 - c 1) * hd1 + (u 2 - c 2) * hd2) -
      (gF 0 * (u 0 - c 0) + gF 1 * (u 1 - c 1) + gF 2 * (u 2 - c 2)) * hA_tr
  · -- (b3) GS-8 annular parallel-axis variance-energy minimum & Galilean invariance
    intro r u c U₀ hr hu
    set m := annularMeanVel r u
    have hcm : Continuous (fun y => u y - m) := hu.sub continuous_const
    have hsq_u : Continuous (fun y => vecSqNorm (u y - m)) := by
      have : (fun y => vecSqNorm (u y - m)) =
          fun y => (u y 0 - m 0) ^ 2 + (u y 1 - m 1) ^ 2 + (u y 2 - m 2) ^ 2 := by
        funext y; exact m37_vecSqNorm_expand _
      rw [this]; fun_prop
    have hdot_c : Continuous (fun y => vecDot (u y - m) (m - c)) := by
      have : (fun y => vecDot (u y - m) (m - c)) =
          fun y => (u y 0 - m 0) * (m 0 - c 0) + (u y 1 - m 1) * (m 1 - c 1) +
            (u y 2 - m 2) * (m 2 - c 2) := by
        funext y; exact m37_vecDot_expand _ _
      rw [this]; fun_prop
    have hzero_mean : ∀ i : Fin 3, annularScalarInt3D r (fun y => u y i - m i) = 0 := by
      intro i
      have hci : Continuous (fun y => u y i) := (continuous_apply i).comp hu
      have hsub : (fun y => u y i - m i) = fun y => u y i + (-m i) := by funext y; ring
      rw [hsub, m37_annularScalarInt3D_add (le_of_lt hr) (m37_cont_sph_ann_of_cont hci)
          (m37_cont_sph_ann_of_cont continuous_const), m37_annularScalarInt3D_const]
      have hrne : r ≠ 0 := ne_of_gt hr
      have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
      dsimp [m, annularMeanVel]
      field_simp [hrne, hpi]; ring
    have hcross : annularScalarInt3D r (fun y => vecDot (u y - m) (m - c)) = 0 := by
      have heq : (fun y => vecDot (u y - m) (m - c)) =
          fun y => (m 0 - c 0) * (u y 0 - m 0) +
            ((m 1 - c 1) * (u y 1 - m 1) + (m 2 - c 2) * (u y 2 - m 2)) := by
        funext y; simp only [m37_vecDot_expand, Pi.sub_apply]; ring
      have hc0 : Continuous (fun y => u y 0 - m 0) := ((continuous_apply 0).comp hu).sub continuous_const
      have hc1 : Continuous (fun y => u y 1 - m 1) := ((continuous_apply 1).comp hu).sub continuous_const
      have hc2 : Continuous (fun y => u y 2 - m 2) := ((continuous_apply 2).comp hu).sub continuous_const
      rw [heq,
        m37_annularScalarInt3D_add (le_of_lt hr)
          (m37_cont_sph_ann_of_cont (m37_cont_const_mul _ hc0))
          (m37_cont_sph_ann_of_cont (m37_cont_add (m37_cont_const_mul _ hc1) (m37_cont_const_mul _ hc2))),
        m37_annularScalarInt3D_add (le_of_lt hr)
          (m37_cont_sph_ann_of_cont (m37_cont_const_mul _ hc1))
          (m37_cont_sph_ann_of_cont (m37_cont_const_mul _ hc2)),
        m37_annularScalarInt3D_const_mul, m37_annularScalarInt3D_const_mul,
        m37_annularScalarInt3D_const_mul, hzero_mean 0, hzero_mean 1, hzero_mean 2]
      ring
    have hpar : annularKineticEnergy r (fun y => u y - c) =
        annularVarEnergy r u + (14 * Real.pi / 3) * r ^ 3 * vecSqNorm (m - c) := by
      have hexp : (fun y => vecSqNorm (u y - c)) =
          fun y => vecSqNorm (u y - m) + (2 * vecDot (u y - m) (m - c) + vecSqNorm (m - c)) := by
        funext y; simp only [m37_vecSqNorm_expand, m37_vecDot_expand, Pi.sub_apply]; ring
      unfold annularVarEnergy annularKineticEnergy
      rw [hexp,
        m37_annularScalarInt3D_add (le_of_lt hr) (m37_cont_sph_ann_of_cont hsq_u)
          (m37_cont_sph_ann_of_cont (m37_cont_add (m37_cont_const_mul 2 hdot_c) continuous_const)),
        m37_annularScalarInt3D_add (le_of_lt hr)
          (m37_cont_sph_ann_of_cont (m37_cont_const_mul 2 hdot_c))
          (m37_cont_sph_ann_of_cont continuous_const),
        m37_annularScalarInt3D_const_mul, hcross, m37_annularScalarInt3D_const]
      ring
    have hmean_shift : annularMeanVel r (fun y => u y + U₀) = m + U₀ := by
      ext i
      simp only [annularMeanVel, m, Pi.add_apply]
      have hci : Continuous (fun y => u y i) := (continuous_apply i).comp hu
      rw [m37_annularScalarInt3D_add (le_of_lt hr) (m37_cont_sph_ann_of_cont hci)
          (m37_cont_sph_ann_of_cont continuous_const), m37_annularScalarInt3D_const]
      have hrne : r ≠ 0 := ne_of_gt hr
      have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
      field_simp [hrne, hpi]
    have hvar_inv : annularVarEnergy r (fun y => u y + U₀) = annularVarEnergy r u := by
      unfold annularVarEnergy
      rw [hmean_shift]
      have heq : (fun y => u y + U₀ - (m + U₀)) = fun y => u y - m := by
        funext y; ext i; simp only [Pi.add_apply, Pi.sub_apply]; ring
      rw [heq]
    have hnn_shift : 0 ≤ (14 * Real.pi / 3) * r ^ 3 * vecSqNorm (m - c) := by
      have h1 : 0 ≤ vecSqNorm (m - c) := by rw [m37_vecSqNorm_expand]; positivity
      have hpi := Real.pi_pos
      positivity
    exact ⟨hpar, by linarith, hvar_inv⟩
  · -- (b4) Explicit CE 1 sharp-indicator boundary-blowup caveat
    constructor
    · intro ε hε
      have hεne : ε ≠ 0 := ne_of_gt hε
      refine ⟨by ring, by field_simp [hεne]; ring, by ring, by field_simp [hεne]; ring, ?_, ?_⟩
      · intro t
        have h1 : HasDerivAt (fun s : ℝ => 3 * (s / ε) ^ 2) (6 * t / ε ^ 2) t := by
          have ha := ((hasDerivAt_id t).div_const ε).pow 2
          refine (ha.const_mul 3).congr_deriv ?_
          simp only [id_eq, Nat.cast_ofNat, Nat.reduceSub]; field_simp [hεne]; ring
        have h2 : HasDerivAt (fun s : ℝ => 2 * (s / ε) ^ 3) (6 * t ^ 2 / ε ^ 3) t := by
          have ha := ((hasDerivAt_id t).div_const ε).pow 3
          refine (ha.const_mul 2).congr_deriv ?_
          simp only [id_eq, Nat.cast_ofNat, Nat.reduceSub]; field_simp [hεne]; ring
        exact h1.sub h2
      · have h1 : HasDerivAt (fun s : ℝ => 6 * s / ε ^ 2) (6 / ε ^ 2) 0 := by
          have ha := ((hasDerivAt_id (0 : ℝ)).const_mul 6).div_const (ε ^ 2)
          refine ha.congr_deriv ?_; ring
        have h2 : HasDerivAt (fun s : ℝ => 6 * s ^ 2 / ε ^ 3) 0 0 := by
          have ha := (((hasDerivAt_id (0 : ℝ)).pow 2).const_mul 6).div_const (ε ^ 3)
          refine ha.congr_deriv ?_; simp
        refine (h1.sub h2).congr_deriv ?_; ring
    · rw [Filter.tendsto_atTop]
      intro M
      rw [eventually_nhdsWithin_iff, Metric.eventually_nhds_iff]
      set δ := min 1 (1 / (max M 0 + 1))
      have hδpos : 0 < δ := lt_min zero_lt_one (by positivity)
      refine ⟨δ, hδpos, fun ε hε_dist hε_pos => ?_⟩
      have hε : 0 < ε := hε_pos
      have hε_lt : ε < δ := by
        have : |ε| < δ := by simpa [Real.dist_eq] using hε_dist
        rwa [abs_of_pos hε] at this
      have hε_lt1 : ε < 1 := lt_of_lt_of_le hε_lt (min_le_left _ _)
      have hε_ltM : ε < 1 / (max M 0 + 1) := lt_of_lt_of_le hε_lt (min_le_right _ _)
      have hε2_lt : ε ^ 2 < 1 / (max M 0 + 1) := by nlinarith
      have hden_pos : 0 < max M 0 + 1 := by positivity
      have hmul : ε ^ 2 * (max M 0 + 1) < 1 := by
        have := (lt_div_iff₀ hden_pos).mp hε2_lt; linarith
      have hge : M ≤ 6 / ε ^ 2 := by
        rw [le_div_iff₀ (sq_pos_of_pos hε)]
        have hM_le : M ≤ max M 0 := le_max_left M 0
        nlinarith [sq_nonneg ε]
      exact hge

-- ============================================================================
-- Helpers & Proof for Theorem 102(c): Sharp BC-Free L∞ Annular Ceilings
-- ============================================================================

private lemma m37_int_abs_3mu2_sub_1 :
    ∫ μ in (-1 : ℝ)..1, |3 * μ ^ 2 - 1| = 8 / (3 * Real.sqrt 3) := by
  set a := 1 / Real.sqrt 3
  have hs3_pos : 0 < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
  have hs3_ne : Real.sqrt 3 ≠ 0 := ne_of_gt hs3_pos
  have hs3_sq : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have ha_sq : a ^ 2 = 1 / 3 := by dsimp only [a]; rw [div_pow, one_pow, hs3_sq]
  have ha_pos : 0 < a := by positivity
  have ha_lt1 : a < 1 := by
    dsimp only [a]; rw [div_lt_one hs3_pos]
    nlinarith [hs3_sq]
  have hsp1 := intervalIntegral.integral_add_adjacent_intervals
    (μ := MeasureTheory.volume) (a := (-1 : ℝ)) (b := -a) (c := a)
    (f := fun μ => |3 * μ ^ 2 - 1|)
    (Continuous.intervalIntegrable (by fun_prop) _ _)
    (Continuous.intervalIntegrable (by fun_prop) _ _)
  have hsp2 := intervalIntegral.integral_add_adjacent_intervals
    (μ := MeasureTheory.volume) (a := (-1 : ℝ)) (b := a) (c := 1)
    (f := fun μ => |3 * μ ^ 2 - 1|)
    (Continuous.intervalIntegrable (by fun_prop) _ _)
    (Continuous.intervalIntegrable (by fun_prop) _ _)
  have hL : ∫ μ in (-1 : ℝ)..(-a), |3 * μ ^ 2 - 1| = 2 / (3 * Real.sqrt 3) := by
    have hcongr : ∀ μ ∈ Set.uIcc (-1 : ℝ) (-a), |3 * μ ^ 2 - 1| = 3 * μ ^ 2 - 1 := by
      intro μ hμ
      have hμ' : -1 ≤ μ ∧ μ ≤ -a := by simpa [Set.uIcc_of_le (by linarith : (-1 : ℝ) ≤ -a)] using hμ
      exact abs_of_nonneg (by nlinarith [ha_sq, hμ'.2])
    rw [intervalIntegral.integral_congr hcongr,
      intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _) intervalIntegrable_const,
      intervalIntegral.integral_const_mul, m37_int_pow_ab, intervalIntegral.integral_const, smul_eq_mul]
    have ha3 : a ^ 3 = 1 / (3 * Real.sqrt 3) := by
      calc a ^ 3 = a ^ 2 * a := by ring
        _ = (1 / 3) * (1 / Real.sqrt 3) := by rw [ha_sq]
        _ = 1 / (3 * Real.sqrt 3) := by ring
    have ha_eq : a = 3 / (3 * Real.sqrt 3) := by dsimp only [a]; field_simp [hs3_ne]
    calc 3 * (((-a) ^ 3 - (-1 : ℝ) ^ 3) / (2 + 1)) - (-a - -1) * 1
        = a - a ^ 3 := by ring
      _ = 3 / (3 * Real.sqrt 3) - 1 / (3 * Real.sqrt 3) := by rw [ha3, ha_eq]
      _ = 2 / (3 * Real.sqrt 3) := by ring
  have hR : ∫ μ in a..1, |3 * μ ^ 2 - 1| = 2 / (3 * Real.sqrt 3) := by
    have hcongr : ∀ μ ∈ Set.uIcc a 1, |3 * μ ^ 2 - 1| = 3 * μ ^ 2 - 1 := by
      intro μ hμ
      have hμ' : a ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (le_of_lt ha_lt1)] using hμ
      exact abs_of_nonneg (by nlinarith [ha_sq, hμ'.1])
    rw [intervalIntegral.integral_congr hcongr,
      intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _) intervalIntegrable_const,
      intervalIntegral.integral_const_mul, m37_int_pow_ab, intervalIntegral.integral_const, smul_eq_mul]
    have ha3 : a ^ 3 = 1 / (3 * Real.sqrt 3) := by
      calc a ^ 3 = a ^ 2 * a := by ring
        _ = (1 / 3) * (1 / Real.sqrt 3) := by rw [ha_sq]
        _ = 1 / (3 * Real.sqrt 3) := by ring
    have ha_eq : a = 3 / (3 * Real.sqrt 3) := by dsimp only [a]; field_simp [hs3_ne]
    calc 3 * (((1 : ℝ) ^ 3 - a ^ 3) / (2 + 1)) - (1 - a) * 1
        = a - a ^ 3 := by ring
      _ = 3 / (3 * Real.sqrt 3) - 1 / (3 * Real.sqrt 3) := by rw [ha3, ha_eq]
      _ = 2 / (3 * Real.sqrt 3) := by ring
  have hM : ∫ μ in (-a)..a, |3 * μ ^ 2 - 1| = 4 / (3 * Real.sqrt 3) := by
    have hcongr : ∀ μ ∈ Set.uIcc (-a) a, |3 * μ ^ 2 - 1| = 1 - 3 * μ ^ 2 := by
      intro μ hμ
      have hμ' : -a ≤ μ ∧ μ ≤ a := by simpa [Set.uIcc_of_le (by linarith : -a ≤ a)] using hμ
      rw [abs_of_nonpos (by nlinarith [ha_sq, hμ'.1, hμ'.2])]; ring
    rw [intervalIntegral.integral_congr hcongr,
      intervalIntegral.integral_sub intervalIntegrable_const (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_const, smul_eq_mul, intervalIntegral.integral_const_mul, m37_int_pow_ab]
    have ha3 : a ^ 3 = 1 / (3 * Real.sqrt 3) := by
      calc a ^ 3 = a ^ 2 * a := by ring
        _ = (1 / 3) * (1 / Real.sqrt 3) := by rw [ha_sq]
        _ = 1 / (3 * Real.sqrt 3) := by ring
    have ha_eq : a = 3 / (3 * Real.sqrt 3) := by dsimp only [a]; field_simp [hs3_ne]
    calc (a - -a) * 1 - 3 * ((a ^ 3 - (-a) ^ 3) / (2 + 1))
        = 2 * a - 2 * a ^ 3 := by ring
      _ = 2 * (3 / (3 * Real.sqrt 3)) - 2 * (1 / (3 * Real.sqrt 3)) := by rw [ha3, ha_eq]
      _ = 4 / (3 * Real.sqrt 3) := by ring
  rw [← hsp2, ← hsp1, hL, hM, hR]; ring

private lemma m37_int_inv_r_2r {r : ℝ} (hr : 0 < r) :
    ∫ ρ in r..(2 * r), ρ⁻¹ = Real.log 2 := by
  have hcont : ContinuousOn (fun ρ : ℝ => ρ⁻¹) (Set.Icc r (2 * r)) :=
    continuousOn_inv₀.mono fun ρ hρ => ne_of_gt (lt_of_lt_of_le hr hρ.1)
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := Real.log) (f' := fun ρ => ρ⁻¹) (a := r) (b := 2 * r)
    (fun ρ hρ => by
      have hρ' : r ≤ ρ ∧ ρ ≤ 2 * r := by simpa [Set.uIcc_of_le (by linarith : r ≤ 2 * r)] using hρ
      exact F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_log_pos (lt_of_lt_of_le hr hρ'.1))
    (hcont.intervalIntegrable_of_Icc (by linarith))
  rw [hftc, Real.log_mul (by norm_num) (ne_of_gt hr)]
  ring

private lemma m37_log2_bounds :
    (56 / 81 : ℝ) ≤ Real.log 2 ∧ Real.log 2 ≤ 5 / 6 := by
  constructor
  · -- Lower bound: log 2 = ∫_0^{1/3} 2/(1 - u²) du ≥ ∫_0^{1/3} 2(1 + u²) du = 56/81
    have hcont_rhs : ContinuousOn (fun u : ℝ => 2 / (1 - u ^ 2)) (Set.Icc (0 : ℝ) (1 / 3)) :=
      continuousOn_const.div (by fun_prop : Continuous fun u : ℝ => 1 - u ^ 2).continuousOn
        (fun u hu => ne_of_gt (by nlinarith [hu.1, hu.2]))
    have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
      (f := fun u : ℝ => Real.log ((1 + u) / (1 - u)))
      (f' := fun u : ℝ => 2 / (1 - u ^ 2))
      (a := (0 : ℝ)) (b := 1 / 3)
      (fun u hu => by
        have hu' : 0 ≤ u ∧ u ≤ 1 / 3 := by
          simpa [Set.uIcc_of_le (by norm_num : (0 : ℝ) ≤ 1 / 3)] using hu
        have h1m : 1 - u ≠ 0 := ne_of_gt (by linarith)
        have h1p : 1 + u ≠ 0 := ne_of_gt (by linarith)
        have hquot_pos : 0 < (1 + u) / (1 - u) := div_pos (by linarith) (by linarith)
        have hd_num : HasDerivAt (fun s : ℝ => 1 + s) 1 u := (hasDerivAt_id u).const_add (1 : ℝ)
        have hd_den : HasDerivAt (fun s : ℝ => 1 - s) (-1) u := (hasDerivAt_id u).const_sub (1 : ℝ)
        have hd_q : HasDerivAt (fun s : ℝ => (1 + s) / (1 - s))
            ((1 * (1 - u) - (1 + u) * -1) / (1 - u) ^ 2) u := hd_num.div hd_den h1m
        have hd_log := (F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_log_pos hquot_pos).comp u hd_q
        refine hd_log.congr_deriv ?_
        have h1mu2 : 1 - u ^ 2 ≠ 0 := ne_of_gt (by nlinarith [hu'.1, hu'.2])
        field_simp [h1m, h1p, h1mu2]; ring)
      (hcont_rhs.intervalIntegrable_of_Icc (by norm_num))
    have hlog2 : Real.log 2 = ∫ u in (0 : ℝ)..(1 / 3), 2 / (1 - u ^ 2) := by
      rw [hftc]
      have h1 : (1 + (1 / 3 : ℝ)) / (1 - 1 / 3) = 2 := by norm_num
      have h0 : (1 + (0 : ℝ)) / (1 - 0) = 1 := by norm_num
      rw [h1, h0, Real.log_one, sub_zero]
    have hpoly : ∫ u in (0 : ℝ)..(1 / 3), 2 * (1 + u ^ 2) = 56 / 81 := by
      rw [intervalIntegral.integral_const_mul,
        intervalIntegral.integral_add intervalIntegrable_const
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_const, smul_eq_mul, m37_int_pow_ab]
      norm_num
    rw [hlog2, ← hpoly]
    refine intervalIntegral.integral_mono_on (by norm_num)
      (Continuous.intervalIntegrable (by fun_prop) _ _)
      (hcont_rhs.intervalIntegrable_of_Icc (by norm_num)) fun u hu => ?_
    have hden_pos : 0 < 1 - u ^ 2 := by nlinarith [hu.1, hu.2]
    rw [le_div_iff₀ hden_pos]
    nlinarith [sq_nonneg (u ^ 2)]
  · -- Upper bound: log 2 = ∫_1^{3/2} t⁻¹ + ∫_{3/2}^2 t⁻¹ ≤ 1/2 + 1/3 = 5/6
    have hlog2 : Real.log 2 = ∫ t in (1 : ℝ)..2, t⁻¹ := by
      simpa using (m37_int_inv_r_2r (r := 1) zero_lt_one).symm
    have hc1 : ContinuousOn (fun t : ℝ => t⁻¹) (Set.Icc (1 : ℝ) (3 / 2)) :=
      continuousOn_inv₀.mono fun t ht => ne_of_gt (by linarith [ht.1])
    have hc2 : ContinuousOn (fun t : ℝ => t⁻¹) (Set.Icc (3 / 2 : ℝ) 2) :=
      continuousOn_inv₀.mono fun t ht => ne_of_gt (by linarith [ht.1])
    have hsp := intervalIntegral.integral_add_adjacent_intervals
      (μ := MeasureTheory.volume) (a := (1 : ℝ)) (b := 3 / 2) (c := 2)
      (f := fun t : ℝ => t⁻¹)
      (hc1.intervalIntegrable_of_Icc (by norm_num))
      (hc2.intervalIntegrable_of_Icc (by norm_num))
    have h1 : (∫ t in (1 : ℝ)..(3 / 2), t⁻¹) ≤ 1 / 2 := by
      have hc : ∫ _t in (1 : ℝ)..(3 / 2), (1 : ℝ) = 1 / 2 := by
        rw [intervalIntegral.integral_const, smul_eq_mul]; norm_num
      rw [← hc]
      refine intervalIntegral.integral_mono_on (by norm_num)
        (hc1.intervalIntegrable_of_Icc (by norm_num)) intervalIntegrable_const fun t ht => ?_
      exact inv_le_one_of_one_le₀ ht.1
    have h2 : (∫ t in (3 / 2 : ℝ)..2, t⁻¹) ≤ 1 / 3 := by
      have hc : ∫ _t in (3 / 2 : ℝ)..2, (2 / 3 : ℝ) = 1 / 3 := by
        rw [intervalIntegral.integral_const, smul_eq_mul]; norm_num
      rw [← hc]
      refine intervalIntegral.integral_mono_on (by norm_num)
        (hc2.intervalIntegrable_of_Icc (by norm_num)) intervalIntegrable_const fun t ht => ?_
      rw [inv_le_iff_one_le_mul₀ (by linarith [ht.1])]
      linarith [ht.1]
    linarith

private lemma m37_unitSphereInt_even_octant {G : ℝ → ℝ → ℝ → ℝ}
    (hG : Continuous (fun p : ℝ × ℝ × ℝ => G p.1 p.2.1 p.2.2)) :
    unitSphereInt (fun n => G (n 0 ^ 2) (n 1 ^ 2) (n 2 ^ 2)) =
      8 * ∫ z in (0 : ℝ)..1, ∫ θ in (0 : ℝ)..(Real.pi / 2),
        G ((1 - z ^ 2) * (Real.sin θ) ^ 2) ((1 - z ^ 2) * (Real.cos θ) ^ 2) (z ^ 2) := by
  unfold unitSphereInt
  have hφ_quad : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
      (∫ φ in (0 : ℝ)..(2 * Real.pi),
        G (sphUnitVec μ φ 0 ^ 2) (sphUnitVec μ φ 1 ^ 2) (sphUnitVec μ φ 2 ^ 2)) =
      4 * ∫ θ in (0 : ℝ)..(Real.pi / 2),
        G ((1 - μ ^ 2) * (Real.sin θ) ^ 2) ((1 - μ ^ 2) * (Real.cos θ) ^ 2) (μ ^ 2) := by
    intro μ hμ
    have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
    have hsq : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith)
    set F : ℝ → ℝ := fun φ =>
      G ((1 - μ ^ 2) * (Real.cos φ) ^ 2) ((1 - μ ^ 2) * (Real.sin φ) ^ 2) (μ ^ 2)
    have hF_cont : Continuous F := by
      have hmap : Continuous (fun φ : ℝ =>
          ((1 - μ ^ 2) * (Real.cos φ) ^ 2, ((1 - μ ^ 2) * (Real.sin φ) ^ 2, μ ^ 2))) := by
        fun_prop
      exact hG.comp hmap
    have hpt : ∀ φ : ℝ,
        G (sphUnitVec μ φ 0 ^ 2) (sphUnitVec μ φ 1 ^ 2) (sphUnitVec μ φ 2 ^ 2) = F φ := by
      intro φ
      simp only [sphUnitVec, F, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons, mul_pow, hsq]
    simp_rw [hpt]
    have hs1 := intervalIntegral.integral_add_adjacent_intervals
      (μ := MeasureTheory.volume) (a := (0 : ℝ)) (b := Real.pi / 2) (c := Real.pi)
      (hF_cont.intervalIntegrable _ _) (hF_cont.intervalIntegrable _ _)
    have hs2 := intervalIntegral.integral_add_adjacent_intervals
      (μ := MeasureTheory.volume) (a := (0 : ℝ)) (b := Real.pi) (c := 3 * Real.pi / 2)
      (hF_cont.intervalIntegrable _ _) (hF_cont.intervalIntegrable _ _)
    have hs3 := intervalIntegral.integral_add_adjacent_intervals
      (μ := MeasureTheory.volume) (a := (0 : ℝ)) (b := 3 * Real.pi / 2) (c := 2 * Real.pi)
      (hF_cont.intervalIntegrable _ _) (hF_cont.intervalIntegrable _ _)
    set T := ∫ θ in (0 : ℝ)..(Real.pi / 2),
      G ((1 - μ ^ 2) * (Real.sin θ) ^ 2) ((1 - μ ^ 2) * (Real.cos θ) ^ 2) (μ ^ 2)
    have hq1 : ∫ φ in (0 : ℝ)..(Real.pi / 2), F φ = T := by
      have hsub := m37_integral_comp_mul_deriv (a := (0 : ℝ)) (b := Real.pi / 2)
        (f := fun θ => Real.pi / 2 - θ) (f' := fun _ => (-1 : ℝ)) (g := F)
        (fun θ _ => (hasDerivAt_id θ).const_sub (Real.pi / 2))
        continuousOn_const hF_cont
      simp only [sub_zero, sub_self, mul_neg_one] at hsub
      rw [intervalIntegral.integral_symm (0 : ℝ) (Real.pi / 2),
        intervalIntegral.integral_neg] at hsub
      have hcongr : ∀ θ : ℝ, F (Real.pi / 2 - θ) =
          G ((1 - μ ^ 2) * (Real.sin θ) ^ 2) ((1 - μ ^ 2) * (Real.cos θ) ^ 2) (μ ^ 2) := by
        intro θ; simp only [F, Real.cos_pi_div_two_sub, Real.sin_pi_div_two_sub]
      simp_rw [hcongr] at hsub
      linarith
    have hq2 : ∫ φ in (Real.pi / 2)..Real.pi, F φ = T := by
      have hsub := m37_integral_comp_mul_deriv (a := (0 : ℝ)) (b := Real.pi / 2)
        (f := fun θ => Real.pi / 2 + θ) (f' := fun _ => (1 : ℝ)) (g := F)
        (fun θ _ => (hasDerivAt_id θ).const_add (Real.pi / 2))
        continuousOn_const hF_cont
      simp only [add_zero, show Real.pi / 2 + Real.pi / 2 = Real.pi by ring, mul_one] at hsub
      have hcongr : ∀ θ : ℝ, F (Real.pi / 2 + θ) =
          G ((1 - μ ^ 2) * (Real.sin θ) ^ 2) ((1 - μ ^ 2) * (Real.cos θ) ^ 2) (μ ^ 2) := by
        intro θ
        have hc : Real.cos (Real.pi / 2 + θ) = -Real.sin θ := by
          rw [Real.cos_add, Real.cos_pi_div_two, Real.sin_pi_div_two]; ring
        have hs : Real.sin (Real.pi / 2 + θ) = Real.cos θ := by
          rw [Real.sin_add, Real.cos_pi_div_two, Real.sin_pi_div_two]; ring
        simp only [F, hc, hs, neg_sq]
      simp_rw [hcongr] at hsub
      exact hsub.symm
    have hq3 : ∫ φ in Real.pi..(3 * Real.pi / 2), F φ = T := by
      have hsub := m37_integral_comp_mul_deriv (a := (0 : ℝ)) (b := Real.pi / 2)
        (f := fun θ => 3 * Real.pi / 2 - θ) (f' := fun _ => (-1 : ℝ)) (g := F)
        (fun θ _ => (hasDerivAt_id θ).const_sub (3 * Real.pi / 2))
        continuousOn_const hF_cont
      simp only [sub_zero, show 3 * Real.pi / 2 - Real.pi / 2 = Real.pi by ring, mul_neg_one] at hsub
      rw [intervalIntegral.integral_symm Real.pi (3 * Real.pi / 2),
        intervalIntegral.integral_neg] at hsub
      have hcongr : ∀ θ : ℝ, F (3 * Real.pi / 2 - θ) =
          G ((1 - μ ^ 2) * (Real.sin θ) ^ 2) ((1 - μ ^ 2) * (Real.cos θ) ^ 2) (μ ^ 2) := by
        intro θ
        have hc : Real.cos (3 * Real.pi / 2 - θ) = -Real.sin θ := by
          rw [show 3 * Real.pi / 2 - θ = Real.pi + (Real.pi / 2 - θ) by ring,
            Real.cos_add, Real.cos_pi, Real.sin_pi, Real.cos_pi_div_two_sub]; ring
        have hs : Real.sin (3 * Real.pi / 2 - θ) = -Real.cos θ := by
          rw [show 3 * Real.pi / 2 - θ = Real.pi + (Real.pi / 2 - θ) by ring,
            Real.sin_add, Real.cos_pi, Real.sin_pi, Real.sin_pi_div_two_sub]; ring
        simp only [F, hc, hs, neg_sq]
      simp_rw [hcongr] at hsub
      linarith
    have hq4 : ∫ φ in (3 * Real.pi / 2)..(2 * Real.pi), F φ = T := by
      have hsub := m37_integral_comp_mul_deriv (a := (0 : ℝ)) (b := Real.pi / 2)
        (f := fun θ => 3 * Real.pi / 2 + θ) (f' := fun _ => (1 : ℝ)) (g := F)
        (fun θ _ => (hasDerivAt_id θ).const_add (3 * Real.pi / 2))
        continuousOn_const hF_cont
      simp only [add_zero, show 3 * Real.pi / 2 + Real.pi / 2 = 2 * Real.pi by ring, mul_one] at hsub
      have hcongr : ∀ θ : ℝ, F (3 * Real.pi / 2 + θ) =
          G ((1 - μ ^ 2) * (Real.sin θ) ^ 2) ((1 - μ ^ 2) * (Real.cos θ) ^ 2) (μ ^ 2) := by
        intro θ
        have hc : Real.cos (3 * Real.pi / 2 + θ) = Real.sin θ := by
          rw [show 3 * Real.pi / 2 + θ = Real.pi + (Real.pi / 2 + θ) by ring,
            Real.cos_add, Real.cos_pi, Real.sin_pi, Real.cos_add, Real.cos_pi_div_two,
            Real.sin_pi_div_two]; ring
        have hs : Real.sin (3 * Real.pi / 2 + θ) = -Real.cos θ := by
          rw [show 3 * Real.pi / 2 + θ = Real.pi + (Real.pi / 2 + θ) by ring,
            Real.sin_add, Real.cos_pi, Real.sin_pi, Real.sin_add, Real.cos_pi_div_two,
            Real.sin_pi_div_two]; ring
        simp only [F, hc, hs, neg_sq]
      simp_rw [hcongr] at hsub
      exact hsub.symm
    linarith
  rw [intervalIntegral.integral_congr hφ_quad, intervalIntegral.integral_const_mul]
  set H : ℝ → ℝ := fun z => ∫ θ in (0 : ℝ)..(Real.pi / 2),
    G ((1 - z ^ 2) * (Real.sin θ) ^ 2) ((1 - z ^ 2) * (Real.cos θ) ^ 2) (z ^ 2)
  have hH_cont : Continuous H := by
    have hmap : Continuous (fun p : ℝ × ℝ =>
        ((1 - p.1 ^ 2) * (Real.sin p.2) ^ 2, ((1 - p.1 ^ 2) * (Real.cos p.2) ^ 2, p.1 ^ 2))) := by
      fun_prop
    exact intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
      (show Continuous (Function.uncurry fun z θ =>
          G ((1 - z ^ 2) * (Real.sin θ) ^ 2) ((1 - z ^ 2) * (Real.cos θ) ^ 2) (z ^ 2)) from
        hG.comp hmap) 0 (Real.pi / 2)
  have hH_even : ∀ z : ℝ, H (-z) = H z := by
    intro z; simp only [H, neg_sq]
  have hsp := intervalIntegral.integral_add_adjacent_intervals
    (μ := MeasureTheory.volume) (a := (-1 : ℝ)) (b := 0) (c := 1)
    (hH_cont.intervalIntegrable _ _) (hH_cont.intervalIntegrable _ _)
  have hneg : ∫ z in (-1 : ℝ)..0, H z = ∫ z in (0 : ℝ)..1, H z := by
    have hsub := m37_integral_comp_mul_deriv (a := (0 : ℝ)) (b := 1)
      (f := fun z => -z) (f' := fun _ => (-1 : ℝ)) (g := H)
      (fun z _ => hasDerivAt_neg z)
      continuousOn_const hH_cont
    simp only [neg_zero, mul_neg_one] at hsub
    rw [intervalIntegral.integral_symm (-1 : ℝ) 0, intervalIntegral.integral_neg] at hsub
    simp_rw [hH_even] at hsub
    linarith
  linarith

private lemma m37_unitSphereInt_swap01 {G : ℝ → ℝ → ℝ → ℝ}
    (hG : Continuous (fun p : ℝ × ℝ × ℝ => G p.1 p.2.1 p.2.2)) :
    unitSphereInt (fun n => G (n 1 ^ 2) (n 0 ^ 2) (n 2 ^ 2)) =
      unitSphereInt (fun n => G (n 0 ^ 2) (n 1 ^ 2) (n 2 ^ 2)) := by
  have hG' : Continuous (fun p : ℝ × ℝ × ℝ => G p.2.1 p.1 p.2.2) :=
    hG.comp (by fun_prop : Continuous fun p : ℝ × ℝ × ℝ => (p.2.1, (p.1, p.2.2)))
  rw [m37_unitSphereInt_even_octant (G := fun a b c => G b a c) hG',
    m37_unitSphereInt_even_octant hG]
  congr 1
  refine intervalIntegral.integral_congr fun z _ => ?_
  set F : ℝ → ℝ := fun θ =>
    G ((1 - z ^ 2) * (Real.sin θ) ^ 2) ((1 - z ^ 2) * (Real.cos θ) ^ 2) (z ^ 2)
  have hF_cont : Continuous F :=
    hG.comp (by fun_prop : Continuous fun θ : ℝ =>
      ((1 - z ^ 2) * (Real.sin θ) ^ 2, ((1 - z ^ 2) * (Real.cos θ) ^ 2, z ^ 2)))
  have hsub := m37_integral_comp_mul_deriv (a := (0 : ℝ)) (b := Real.pi / 2)
    (f := fun θ => Real.pi / 2 - θ) (f' := fun _ => (-1 : ℝ)) (g := F)
    (fun θ _ => (hasDerivAt_id θ).const_sub (Real.pi / 2))
    continuousOn_const hF_cont
  simp only [sub_zero, sub_self, mul_neg_one] at hsub
  rw [intervalIntegral.integral_symm (0 : ℝ) (Real.pi / 2), intervalIntegral.integral_neg] at hsub
  have hcongr : ∀ θ : ℝ, F (Real.pi / 2 - θ) =
      G ((1 - z ^ 2) * (Real.cos θ) ^ 2) ((1 - z ^ 2) * (Real.sin θ) ^ 2) (z ^ 2) := by
    intro θ; simp only [F, Real.sin_pi_div_two_sub, Real.cos_pi_div_two_sub]
  simp_rw [hcongr] at hsub
  linarith

private lemma m37_quarterDisk_swap_le {H : ℝ → ℝ → ℝ → ℝ}
    (hH : Continuous (fun p : ℝ × ℝ × ℝ => H p.1 p.2.1 p.2.2))
    (hHnn : ∀ a b c : ℝ, 0 ≤ H a b c)
    {R : ℝ} (hR0 : 0 < R) (hR1 : R < 1) :
    (∫ z in (0 : ℝ)..R, ∫ θ in (0 : ℝ)..(Real.arcsin (Real.sqrt ((R ^ 2 - z ^ 2) / (1 - z ^ 2)))),
      H ((1 - z ^ 2) * (Real.sin θ) ^ 2) ((1 - z ^ 2) * (Real.cos θ) ^ 2) (z ^ 2)) ≤
    (∫ z in (0 : ℝ)..1, ∫ θ in (0 : ℝ)..(Real.pi / 2),
      H (z ^ 2) ((1 - z ^ 2) * (Real.cos θ) ^ 2) ((1 - z ^ 2) * (Real.sin θ) ^ 2)) := by
      have h1mR2 : 0 < 1 - R ^ 2 := by nlinarith
      -- Define globally continuous regularized integrand F_reg(z, x)
      set F_reg : ℝ → ℝ → ℝ := fun z x =>
        H (x ^ 2) (max (1 - R ^ 2) (1 - x ^ 2 - z ^ 2)) (z ^ 2) /
          Real.sqrt (max (1 - R ^ 2) (1 - x ^ 2 - z ^ 2))
      have hF_reg_cont : Continuous (fun p : ℝ × ℝ => F_reg p.1 p.2) := by
        have hden_pos : ∀ p : ℝ × ℝ, Real.sqrt (max (1 - R ^ 2) (1 - p.2 ^ 2 - p.1 ^ 2)) ≠ 0 := by
          intro p; exact ne_of_gt (Real.sqrt_pos.mpr (lt_of_lt_of_le h1mR2 (le_max_left _ _)))
        have hnum : Continuous (fun p : ℝ × ℝ =>
            H (p.2 ^ 2) (max (1 - R ^ 2) (1 - p.2 ^ 2 - p.1 ^ 2)) (p.1 ^ 2)) :=
          hH.comp (by fun_prop : Continuous fun p : ℝ × ℝ =>
            (p.2 ^ 2, (max (1 - R ^ 2) (1 - p.2 ^ 2 - p.1 ^ 2), p.1 ^ 2)))
        have hden : Continuous (fun p : ℝ × ℝ =>
            Real.sqrt (max (1 - R ^ 2) (1 - p.2 ^ 2 - p.1 ^ 2))) := by fun_prop
        exact hnum.div hden hden_pos
      set D : Set (ℝ × ℝ) := {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 < R ^ 2}
      have hD_meas : MeasurableSet D :=
        (isOpen_lt (by fun_prop : Continuous fun p : ℝ × ℝ => p.1 ^ 2 + p.2 ^ 2)
          continuous_const).measurableSet
      -- Fubini on [0, R] × [0, R] for D.indicator F_reg
      have hswap : (∫ z in (0 : ℝ)..R, ∫ x in (0 : ℝ)..R,
          if z ^ 2 + x ^ 2 < R ^ 2 then F_reg z x else 0) =
          (∫ x in (0 : ℝ)..R, ∫ z in (0 : ℝ)..R,
            if z ^ 2 + x ^ 2 < R ^ 2 then F_reg z x else 0) := by
        have hIoc : Set.Ioc (0 : ℝ) R ×ˢ Set.Ioc (0 : ℝ) R ⊆ Set.Icc (0 : ℝ) R ×ˢ Set.Icc (0 : ℝ) R :=
          Set.prod_mono Set.Ioc_subset_Icc_self Set.Ioc_subset_Icc_self
        have hint : Integrable (fun p : ℝ × ℝ => D.indicator (fun q => F_reg q.1 q.2) p)
            ((volume.restrict (Set.Ioc (0 : ℝ) R)).prod (volume.restrict (Set.Ioc (0 : ℝ) R))) := by
          have h1 : IntegrableOn (fun p : ℝ × ℝ => F_reg p.1 p.2)
              (Set.Icc (0 : ℝ) R ×ˢ Set.Icc (0 : ℝ) R) (volume.prod volume) :=
            hF_reg_cont.continuousOn.integrableOn_compact (isCompact_Icc.prod isCompact_Icc)
          have h2 : Integrable (fun p : ℝ × ℝ => F_reg p.1 p.2)
              ((volume.restrict (Set.Ioc (0 : ℝ) R)).prod (volume.restrict (Set.Ioc (0 : ℝ) R))) := by
            simpa only [IntegrableOn, ← Measure.prod_restrict] using h1.mono_set hIoc
          exact h2.indicator hD_meas
        have hint' : Integrable
            (Function.uncurry fun z x : ℝ => if z ^ 2 + x ^ 2 < R ^ 2 then F_reg z x else 0)
            ((volume.restrict (Set.Ioc (0 : ℝ) R)).prod (volume.restrict (Set.Ioc (0 : ℝ) R))) := by
          simpa only [Function.uncurry_def, Set.indicator_apply, Set.mem_ofPred_eq, D] using hint
        have hsw := MeasureTheory.integral_integral_swap hint'
        simp only [intervalIntegral.integral_of_le (le_of_lt hR0)]
        exact hsw
      -- Identify each fixed-z inner integral with the θ-integral via x = √(1 - z²) sin θ
      have hinner_eq : ∀ (K : ℝ → ℝ → ℝ → ℝ),
          Continuous (fun p : ℝ × ℝ × ℝ => K p.1 p.2.1 p.2.2) →
          ∀ z ∈ Set.Icc (0 : ℝ) R,
          (∫ x in (0 : ℝ)..R,
            if z ^ 2 + x ^ 2 < R ^ 2 then
              K (x ^ 2) (max (1 - R ^ 2) (1 - x ^ 2 - z ^ 2)) (z ^ 2) /
                Real.sqrt (max (1 - R ^ 2) (1 - x ^ 2 - z ^ 2))
            else 0) =
          ∫ θ in (0 : ℝ)..(Real.arcsin (Real.sqrt ((R ^ 2 - z ^ 2) / (1 - z ^ 2)))),
            K ((1 - z ^ 2) * (Real.sin θ) ^ 2) ((1 - z ^ 2) * (Real.cos θ) ^ 2) (z ^ 2) := by
        intro K hK z hz
        set s := Real.sqrt (R ^ 2 - z ^ 2)
        have hR2z : 0 ≤ R ^ 2 - z ^ 2 := by nlinarith [hz.1, hz.2]
        have hs_nn : 0 ≤ s := Real.sqrt_nonneg _
        have hs_le_R : s ≤ R := by
          have : R ^ 2 - z ^ 2 ≤ R ^ 2 := by nlinarith
          have := Real.sqrt_le_sqrt this
          rwa [Real.sqrt_sq (le_of_lt hR0)] at this
        set g_reg : ℝ → ℝ := fun x =>
          K (x ^ 2) (max (1 - R ^ 2) (1 - x ^ 2 - z ^ 2)) (z ^ 2) /
            Real.sqrt (max (1 - R ^ 2) (1 - x ^ 2 - z ^ 2))
        have hg_cont : Continuous g_reg := by
          have hden_pos : ∀ x : ℝ, Real.sqrt (max (1 - R ^ 2) (1 - x ^ 2 - z ^ 2)) ≠ 0 :=
            fun x => ne_of_gt (Real.sqrt_pos.mpr (lt_of_lt_of_le h1mR2 (le_max_left _ _)))
          exact (hK.comp (by fun_prop : Continuous fun x : ℝ =>
            (x ^ 2, (max (1 - R ^ 2) (1 - x ^ 2 - z ^ 2), z ^ 2)))).div (by fun_prop) hden_pos
        have hstep1 : (∫ x in (0 : ℝ)..R, if z ^ 2 + x ^ 2 < R ^ 2 then g_reg x else 0) =
            ∫ x in (0 : ℝ)..s, g_reg x := by
          have hopen : MeasurableSet {x : ℝ | z ^ 2 + x ^ 2 < R ^ 2} :=
            (isOpen_lt (by fun_prop : Continuous fun x : ℝ => z ^ 2 + x ^ 2) continuous_const).measurableSet
          have hint_ind : ∀ a b : ℝ, IntervalIntegrable (fun x => if z ^ 2 + x ^ 2 < R ^ 2 then g_reg x else 0)
              MeasureTheory.volume a b := by
            intro a b
            have : (fun x => if z ^ 2 + x ^ 2 < R ^ 2 then g_reg x else 0) =
                ({x : ℝ | z ^ 2 + x ^ 2 < R ^ 2}).indicator g_reg := by
              funext x; simp [Set.indicator_apply]
            rw [this]
            exact ⟨(hg_cont.intervalIntegrable a b).1.indicator hopen,
              (hg_cont.intervalIntegrable a b).2.indicator hopen⟩
          have hsp := intervalIntegral.integral_add_adjacent_intervals
            (μ := MeasureTheory.volume) (a := (0 : ℝ)) (b := s) (c := R)
            (hint_ind 0 s) (hint_ind s R)
          have htail : (∫ x in s..R, if z ^ 2 + x ^ 2 < R ^ 2 then g_reg x else 0) = 0 := by
            have hpt : ∀ x ∈ Set.uIcc s R, (if z ^ 2 + x ^ 2 < R ^ 2 then g_reg x else 0) = 0 := by
              intro x hx
              have hx' : s ≤ x ∧ x ≤ R := by simpa [Set.uIcc_of_le hs_le_R] using hx
              have hnot : ¬ (z ^ 2 + x ^ 2 < R ^ 2) := by
                have hsq : s ^ 2 = R ^ 2 - z ^ 2 := Real.sq_sqrt hR2z
                nlinarith [hs_nn, hx'.1]
              simp only [hnot, ↓reduceIte]
            rw [intervalIntegral.integral_congr hpt, intervalIntegral.integral_zero]
          have hhead : (∫ x in (0 : ℝ)..s, if z ^ 2 + x ^ 2 < R ^ 2 then g_reg x else 0) =
              ∫ x in (0 : ℝ)..s, g_reg x := by
            rw [intervalIntegral.integral_of_le hs_nn, intervalIntegral.integral_of_le hs_nn]
            have hdiff : ∀ x ∈ Set.Ioo (0 : ℝ) s,
                (if z ^ 2 + x ^ 2 < R ^ 2 then g_reg x else 0) = g_reg x := by
              intro x hx
              have hsq : s ^ 2 = R ^ 2 - z ^ 2 := Real.sq_sqrt hR2z
              have hlt : z ^ 2 + x ^ 2 < R ^ 2 := by nlinarith [hx.1, hx.2]
              simp only [hlt, ↓reduceIte]
            have hae : (fun x => if z ^ 2 + x ^ 2 < R ^ 2 then g_reg x else 0) =ᵐ[volume.restrict (Set.Ioc 0 s)]
                g_reg := by
              have hs_null : volume ({s} : Set ℝ) = 0 := MeasureTheory.measure_singleton s
              have hsub : {x | x ∈ Set.Ioc (0 : ℝ) s ∧
                  (if z ^ 2 + x ^ 2 < R ^ 2 then g_reg x else 0) ≠ g_reg x} ⊆ {s} := by
                intro x ⟨hx_ioc, hne⟩
                by_contra hx_ns
                have hx_lt : x < s := lt_of_le_of_ne hx_ioc.2 hx_ns
                exact hne (hdiff x ⟨hx_ioc.1, hx_lt⟩)
              rw [Filter.EventuallyEq, ae_restrict_iff' measurableSet_Ioc]
              rw [ae_iff]
              refine measure_mono_null (fun x hx => ?_) hs_null
              push Not at hx
              exact hsub hx
            exact MeasureTheory.integral_congr_ae hae
          linarith
        rw [hstep1]
        -- Substitute x(θ) = √(1 - z²) sin θ
        set ρz := Real.sqrt (1 - z ^ 2)
        have h1mz2 : 0 < 1 - z ^ 2 := by nlinarith [hz.1, hz.2]
        have hρz_pos : 0 < ρz := Real.sqrt_pos.mpr h1mz2
        have hρz_sq : ρz ^ 2 = 1 - z ^ 2 := Real.sq_sqrt (le_of_lt h1mz2)
        set q := Real.sqrt ((R ^ 2 - z ^ 2) / (1 - z ^ 2))
        have hq_nn : 0 ≤ q := Real.sqrt_nonneg _
        have hq_le1 : q ≤ 1 := by
          have : (R ^ 2 - z ^ 2) / (1 - z ^ 2) ≤ 1 := (div_le_one h1mz2).mpr (by nlinarith)
          rw [← Real.sqrt_one]
          exact Real.sqrt_le_sqrt this
        set θm := Real.arcsin q
        have hθm_nn : 0 ≤ θm := Real.arcsin_nonneg.mpr hq_nn
        have hθm_le : θm ≤ Real.pi / 2 := Real.arcsin_le_pi_div_two q
        have hsin_θm : Real.sin θm = q := Real.sin_arcsin (by linarith) hq_le1
        have hρz_q : ρz * q = s := by
          dsimp only [ρz, q, s]
          rw [← Real.sqrt_mul (le_of_lt h1mz2), mul_div_cancel₀ _ (ne_of_gt h1mz2)]
        have hsub := m37_integral_comp_mul_deriv (a := (0 : ℝ)) (b := θm)
          (f := fun θ => ρz * Real.sin θ) (f' := fun θ => ρz * Real.cos θ) (g := g_reg)
          (fun θ _ => by simpa using (Real.hasDerivAt_sin θ).const_mul ρz)
          (Continuous.continuousOn (by fun_prop)) hg_cont
        simp only [Real.sin_zero, mul_zero, hsin_θm, hρz_q] at hsub
        rw [← hsub]
        refine intervalIntegral.integral_congr fun θ hθ => ?_
        have hθ' : 0 ≤ θ ∧ θ ≤ θm := by simpa [Set.uIcc_of_le hθm_nn] using hθ
        have hcos_nn : 0 ≤ Real.cos θ :=
          Real.cos_nonneg_of_mem_Icc ⟨by linarith [Real.pi_pos], le_trans hθ'.2 hθm_le⟩
        have hsin_le : Real.sin θ ≤ q := by
          rw [← hsin_θm]
          exact Real.sin_le_sin_of_le_of_le_pi_div_two (by linarith [Real.pi_pos]) hθm_le hθ'.2
        have hsin_nn : 0 ≤ Real.sin θ :=
          Real.sin_nonneg_of_mem_Icc ⟨hθ'.1, by linarith [hθ'.2, hθm_le, Real.pi_pos]⟩
        have hx2 : (ρz * Real.sin θ) ^ 2 = (1 - z ^ 2) * (Real.sin θ) ^ 2 := by
          rw [mul_pow, hρz_sq]
        have hy2 : 1 - (ρz * Real.sin θ) ^ 2 - z ^ 2 = (1 - z ^ 2) * (Real.cos θ) ^ 2 := by
          rw [hx2]; have hc := Real.sin_sq_add_cos_sq θ; nlinarith
        have hge_R : 1 - R ^ 2 ≤ 1 - (ρz * Real.sin θ) ^ 2 - z ^ 2 := by
          have hq2 : q ^ 2 = (R ^ 2 - z ^ 2) / (1 - z ^ 2) :=
            Real.sq_sqrt (div_nonneg hR2z (le_of_lt h1mz2))
          have hsin2 : (Real.sin θ) ^ 2 ≤ (R ^ 2 - z ^ 2) / (1 - z ^ 2) := by
            rw [← hq2]; nlinarith
          have hmul : (1 - z ^ 2) * (Real.sin θ) ^ 2 ≤ R ^ 2 - z ^ 2 := by
            have := mul_le_mul_of_nonneg_left hsin2 (le_of_lt h1mz2)
            rwa [mul_div_cancel₀ _ (ne_of_gt h1mz2)] at this
          rw [hx2]; linarith
        have hmax : max (1 - R ^ 2) (1 - (ρz * Real.sin θ) ^ 2 - z ^ 2) =
            (1 - z ^ 2) * (Real.cos θ) ^ 2 := by
          rw [max_eq_right hge_R, hy2]
        have hsqrt_y : Real.sqrt ((1 - z ^ 2) * (Real.cos θ) ^ 2) = ρz * Real.cos θ := by
          rw [← hρz_sq, ← mul_pow, Real.sqrt_sq (mul_nonneg (le_of_lt hρz_pos) hcos_nn)]
        have hden_pos : 0 < ρz * Real.cos θ := by
          have : 0 < (1 - z ^ 2) * (Real.cos θ) ^ 2 := lt_of_lt_of_le h1mR2 (by rw [← hy2]; exact hge_R)
          have hcos_pos : 0 < Real.cos θ := by
            rcases eq_or_lt_of_le hcos_nn with h0 | hpos
            · rw [← h0] at this; nlinarith
            · exact hpos
          exact mul_pos hρz_pos hcos_pos
        dsimp only [g_reg]
        rw [hmax, hx2, hsqrt_y, div_mul_cancel₀ _ (ne_of_gt hden_pos)]
      -- Apply hinner_eq on LHS (with K = H) and on RHS (with K = swap H)
      have hlhs_eq : (∫ z in (0 : ℝ)..R, ∫ x in (0 : ℝ)..R,
          if z ^ 2 + x ^ 2 < R ^ 2 then F_reg z x else 0) =
          ∫ z in (0 : ℝ)..R, ∫ θ in (0 : ℝ)..(Real.arcsin (Real.sqrt ((R ^ 2 - z ^ 2) / (1 - z ^ 2)))),
            H ((1 - z ^ 2) * (Real.sin θ) ^ 2) ((1 - z ^ 2) * (Real.cos θ) ^ 2) (z ^ 2) := by
        refine intervalIntegral.integral_congr fun z hz => ?_
        have hz' : z ∈ Set.Icc (0 : ℝ) R := by simpa [Set.uIcc_of_le (le_of_lt hR0)] using hz
        exact hinner_eq H hH z hz'
      have hHswap_cont : Continuous (fun p : ℝ × ℝ × ℝ => H p.2.2 p.2.1 p.1) :=
        hH.comp (by fun_prop : Continuous fun p : ℝ × ℝ × ℝ => (p.2.2, (p.2.1, p.1)))
      have hrhs_eq : (∫ x in (0 : ℝ)..R, ∫ z in (0 : ℝ)..R,
          if z ^ 2 + x ^ 2 < R ^ 2 then F_reg z x else 0) =
          ∫ x in (0 : ℝ)..R, ∫ θ in (0 : ℝ)..(Real.arcsin (Real.sqrt ((R ^ 2 - x ^ 2) / (1 - x ^ 2)))),
            H (x ^ 2) ((1 - x ^ 2) * (Real.cos θ) ^ 2) ((1 - x ^ 2) * (Real.sin θ) ^ 2) := by
        refine intervalIntegral.integral_congr fun x hx => ?_
        have hx' : x ∈ Set.Icc (0 : ℝ) R := by simpa [Set.uIcc_of_le (le_of_lt hR0)] using hx
        have hcongr : ∀ z : ℝ, (if z ^ 2 + x ^ 2 < R ^ 2 then F_reg z x else 0) =
            if x ^ 2 + z ^ 2 < R ^ 2 then
              H (x ^ 2) (max (1 - R ^ 2) (1 - z ^ 2 - x ^ 2)) (z ^ 2) /
                Real.sqrt (max (1 - R ^ 2) (1 - z ^ 2 - x ^ 2))
            else 0 := by
          intro z
          have h1 : (z ^ 2 + x ^ 2 < R ^ 2) ↔ (x ^ 2 + z ^ 2 < R ^ 2) := by constructor <;> intro h <;> linarith
          have h2 : 1 - x ^ 2 - z ^ 2 = 1 - z ^ 2 - x ^ 2 := by ring
          simp only [F_reg, h1, h2]
        simp_rw [hcongr]
        exact hinner_eq (fun a b c => H c b a) hHswap_cont x hx'
      rw [← hlhs_eq, hswap, hrhs_eq]
      -- Bound truncated RHS integral by full I_rhs (nonnegative integrand)
      have houter_cont : Continuous (fun z : ℝ => ∫ θ in (0 : ℝ)..(Real.pi / 2),
          H (z ^ 2) ((1 - z ^ 2) * (Real.cos θ) ^ 2) ((1 - z ^ 2) * (Real.sin θ) ^ 2)) :=
        intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
          (show Continuous (Function.uncurry fun z θ : ℝ =>
              H (z ^ 2) ((1 - z ^ 2) * (Real.cos θ) ^ 2) ((1 - z ^ 2) * (Real.sin θ) ^ 2)) from
            hH.comp (by fun_prop : Continuous fun p : ℝ × ℝ =>
              (p.1 ^ 2, ((1 - p.1 ^ 2) * (Real.cos p.2) ^ 2, (1 - p.1 ^ 2) * (Real.sin p.2) ^ 2))))
          0 (Real.pi / 2)
      have htrunc_cont : ContinuousOn (fun z : ℝ =>
          ∫ θ in (0 : ℝ)..(Real.arcsin (Real.sqrt ((R ^ 2 - z ^ 2) / (1 - z ^ 2)))),
            H (z ^ 2) ((1 - z ^ 2) * (Real.cos θ) ^ 2) ((1 - z ^ 2) * (Real.sin θ) ^ 2))
          (Set.Icc (0 : ℝ) R) := by
        -- Equal to ∫ x in 0..R, if z² + x² < R² then F_reg x z else 0, which is integrable!
        -- Even simpler: substitute θ = θm(z) * t on [0, 1]!
        have hθm_cont : ContinuousOn (fun z : ℝ => Real.arcsin (Real.sqrt ((R ^ 2 - z ^ 2) / (1 - z ^ 2))))
            (Set.Icc (0 : ℝ) R) := by
          have hdiv : ContinuousOn (fun z : ℝ => (R ^ 2 - z ^ 2) / (1 - z ^ 2)) (Set.Icc (0 : ℝ) R) :=
            (by fun_prop : Continuous fun z : ℝ => R ^ 2 - z ^ 2).continuousOn.div
              (by fun_prop : Continuous fun z : ℝ => 1 - z ^ 2).continuousOn
              (fun z hz => ne_of_gt (by nlinarith [hz.1, hz.2]))
          exact Real.continuous_arcsin.comp_continuousOn (Real.continuous_sqrt.comp_continuousOn hdiv)
        have hrew : ∀ z ∈ Set.Icc (0 : ℝ) R,
            (∫ θ in (0 : ℝ)..(Real.arcsin (Real.sqrt ((R ^ 2 - z ^ 2) / (1 - z ^ 2)))),
              H (z ^ 2) ((1 - z ^ 2) * (Real.cos θ) ^ 2) ((1 - z ^ 2) * (Real.sin θ) ^ 2)) =
            ∫ t in (0 : ℝ)..1,
              Real.arcsin (Real.sqrt ((R ^ 2 - z ^ 2) / (1 - z ^ 2))) *
                H (z ^ 2)
                  ((1 - z ^ 2) * (Real.cos (Real.arcsin (Real.sqrt ((R ^ 2 - z ^ 2) / (1 - z ^ 2))) * t)) ^ 2)
                  ((1 - z ^ 2) * (Real.sin (Real.arcsin (Real.sqrt ((R ^ 2 - z ^ 2) / (1 - z ^ 2))) * t)) ^ 2) := by
          intro z _
          set a := Real.arcsin (Real.sqrt ((R ^ 2 - z ^ 2) / (1 - z ^ 2)))
          have hsub := m37_integral_comp_mul_deriv (a := (0 : ℝ)) (b := 1)
            (f := fun t => a * t) (f' := fun _ => a)
            (g := fun θ => H (z ^ 2) ((1 - z ^ 2) * (Real.cos θ) ^ 2) ((1 - z ^ 2) * (Real.sin θ) ^ 2))
            (fun t _ => by simpa using (hasDerivAt_id t).const_mul a) continuousOn_const
            (hH.comp (by fun_prop : Continuous fun θ : ℝ =>
              (z ^ 2, ((1 - z ^ 2) * (Real.cos θ) ^ 2, (1 - z ^ 2) * (Real.sin θ) ^ 2))))
          simp only [mul_zero, mul_one] at hsub
          rw [← hsub]
          refine intervalIntegral.integral_congr fun t _ => by ring
        refine (m37_contOn_intervalIntegral (le_of_lt hR0) (by norm_num : (0 : ℝ) ≤ 1) ?_).congr hrew
        have hθp : ContinuousOn (fun p : ℝ × ℝ => Real.arcsin (Real.sqrt ((R ^ 2 - p.1 ^ 2) / (1 - p.1 ^ 2))))
            (Set.Icc (0 : ℝ) R ×ˢ Set.Icc (0 : ℝ) 1) :=
          hθm_cont.comp continuous_fst.continuousOn (fun p hp => hp.1)
        have harg : ContinuousOn (fun p : ℝ × ℝ =>
            Real.arcsin (Real.sqrt ((R ^ 2 - p.1 ^ 2) / (1 - p.1 ^ 2))) * p.2)
            (Set.Icc (0 : ℝ) R ×ˢ Set.Icc (0 : ℝ) 1) := hθp.mul continuous_snd.continuousOn
        have hHcomp : ContinuousOn (fun p : ℝ × ℝ =>
            H (p.1 ^ 2)
              ((1 - p.1 ^ 2) * (Real.cos (Real.arcsin (Real.sqrt ((R ^ 2 - p.1 ^ 2) / (1 - p.1 ^ 2))) * p.2)) ^ 2)
              ((1 - p.1 ^ 2) * (Real.sin (Real.arcsin (Real.sqrt ((R ^ 2 - p.1 ^ 2) / (1 - p.1 ^ 2))) * p.2)) ^ 2))
            (Set.Icc (0 : ℝ) R ×ˢ Set.Icc (0 : ℝ) 1) := by
          have hc1 : ContinuousOn (fun p : ℝ × ℝ => p.1 ^ 2) (Set.Icc (0 : ℝ) R ×ˢ Set.Icc (0 : ℝ) 1) :=
            (by fun_prop : Continuous fun p : ℝ × ℝ => p.1 ^ 2).continuousOn
          have hc2 : ContinuousOn (fun p : ℝ × ℝ => (1 - p.1 ^ 2) * (Real.cos (Real.arcsin (Real.sqrt ((R ^ 2 - p.1 ^ 2) / (1 - p.1 ^ 2))) * p.2)) ^ 2)
              (Set.Icc (0 : ℝ) R ×ˢ Set.Icc (0 : ℝ) 1) :=
            (by fun_prop : Continuous fun p : ℝ × ℝ => 1 - p.1 ^ 2).continuousOn.mul
              ((Real.continuous_cos.comp_continuousOn harg).pow 2)
          have hc3 : ContinuousOn (fun p : ℝ × ℝ => (1 - p.1 ^ 2) * (Real.sin (Real.arcsin (Real.sqrt ((R ^ 2 - p.1 ^ 2) / (1 - p.1 ^ 2))) * p.2)) ^ 2)
              (Set.Icc (0 : ℝ) R ×ˢ Set.Icc (0 : ℝ) 1) :=
            (by fun_prop : Continuous fun p : ℝ × ℝ => 1 - p.1 ^ 2).continuousOn.mul
              ((Real.continuous_sin.comp_continuousOn harg).pow 2)
          exact hH.comp_continuousOn (hc1.prodMk (hc2.prodMk hc3))
        exact hθp.mul hHcomp
      have hstep_le : (∫ x in (0 : ℝ)..R,
          ∫ θ in (0 : ℝ)..(Real.arcsin (Real.sqrt ((R ^ 2 - x ^ 2) / (1 - x ^ 2)))),
            H (x ^ 2) ((1 - x ^ 2) * (Real.cos θ) ^ 2) ((1 - x ^ 2) * (Real.sin θ) ^ 2)) ≤
          ∫ x in (0 : ℝ)..R, ∫ θ in (0 : ℝ)..(Real.pi / 2),
            H (x ^ 2) ((1 - x ^ 2) * (Real.cos θ) ^ 2) ((1 - x ^ 2) * (Real.sin θ) ^ 2) := by
        refine intervalIntegral.integral_mono_on (le_of_lt hR0)
          (htrunc_cont.intervalIntegrable_of_Icc (le_of_lt hR0))
          (houter_cont.intervalIntegrable _ _) fun x hx => ?_
        set θm := Real.arcsin (Real.sqrt ((R ^ 2 - x ^ 2) / (1 - x ^ 2)))
        have hθm_le : θm ≤ Real.pi / 2 := Real.arcsin_le_pi_div_two _
        have hf_cont : Continuous (fun θ =>
            H (x ^ 2) ((1 - x ^ 2) * (Real.cos θ) ^ 2) ((1 - x ^ 2) * (Real.sin θ) ^ 2)) :=
          hH.comp (by fun_prop : Continuous fun θ : ℝ =>
            (x ^ 2, ((1 - x ^ 2) * (Real.cos θ) ^ 2, (1 - x ^ 2) * (Real.sin θ) ^ 2)))
        have hsp := intervalIntegral.integral_add_adjacent_intervals
          (μ := MeasureTheory.volume) (a := (0 : ℝ)) (b := θm) (c := Real.pi / 2)
          (hf_cont.intervalIntegrable _ _) (hf_cont.intervalIntegrable _ _)
        have htail_nn : 0 ≤ ∫ θ in θm..(Real.pi / 2),
            H (x ^ 2) ((1 - x ^ 2) * (Real.cos θ) ^ 2) ((1 - x ^ 2) * (Real.sin θ) ^ 2) :=
          intervalIntegral.integral_nonneg hθm_le fun θ _ => hHnn _ _ _
        linarith
      have hsp_out := intervalIntegral.integral_add_adjacent_intervals
        (μ := MeasureTheory.volume) (a := (0 : ℝ)) (b := R) (c := 1)
        (houter_cont.intervalIntegrable _ _) (houter_cont.intervalIntegrable _ _)
      have htail_out_nn : 0 ≤ ∫ x in R..1, ∫ θ in (0 : ℝ)..(Real.pi / 2),
          H (x ^ 2) ((1 - x ^ 2) * (Real.cos θ) ^ 2) ((1 - x ^ 2) * (Real.sin θ) ^ 2) :=
        intervalIntegral.integral_nonneg (le_of_lt hR1) fun x _ =>
          intervalIntegral.integral_nonneg (le_of_lt Real.pi_div_two_pos) fun θ _ => hHnn _ _ _
      linarith

private lemma m37_unitSphereInt_swap02 {G : ℝ → ℝ → ℝ → ℝ}
    (hG : Continuous (fun p : ℝ × ℝ × ℝ => G p.1 p.2.1 p.2.2))
    (hGnn : ∀ a b c : ℝ, 0 ≤ G a b c) :
    unitSphereInt (fun n => G (n 2 ^ 2) (n 1 ^ 2) (n 0 ^ 2)) =
      unitSphereInt (fun n => G (n 0 ^ 2) (n 1 ^ 2) (n 2 ^ 2)) := by
  have hle : ∀ (H : ℝ → ℝ → ℝ → ℝ),
      Continuous (fun p : ℝ × ℝ × ℝ => H p.1 p.2.1 p.2.2) →
      (∀ a b c : ℝ, 0 ≤ H a b c) →
      (∫ z in (0 : ℝ)..1, ∫ θ in (0 : ℝ)..(Real.pi / 2),
        H ((1 - z ^ 2) * (Real.sin θ) ^ 2) ((1 - z ^ 2) * (Real.cos θ) ^ 2) (z ^ 2)) ≤
      (∫ z in (0 : ℝ)..1, ∫ θ in (0 : ℝ)..(Real.pi / 2),
        H (z ^ 2) ((1 - z ^ 2) * (Real.cos θ) ^ 2) ((1 - z ^ 2) * (Real.sin θ) ^ 2)) := by
    intro H hH hHnn
    set I_lhs := ∫ z in (0 : ℝ)..1, ∫ θ in (0 : ℝ)..(Real.pi / 2),
      H ((1 - z ^ 2) * (Real.sin θ) ^ 2) ((1 - z ^ 2) * (Real.cos θ) ^ 2) (z ^ 2)
    set I_rhs := ∫ z in (0 : ℝ)..1, ∫ θ in (0 : ℝ)..(Real.pi / 2),
      H (z ^ 2) ((1 - z ^ 2) * (Real.cos θ) ^ 2) ((1 - z ^ 2) * (Real.sin θ) ^ 2)
    have hcp : IsCompact (Set.Icc (0 : ℝ) 1 ×ˢ (Set.Icc (0 : ℝ) 1 ×ˢ Set.Icc (0 : ℝ) 1)) :=
      isCompact_Icc.prod (isCompact_Icc.prod isCompact_Icc)
    have hne_cp : (Set.Icc (0 : ℝ) 1 ×ˢ (Set.Icc (0 : ℝ) 1 ×ˢ Set.Icc (0 : ℝ) 1)).Nonempty :=
      ⟨(0, (0, 0)), ⟨by norm_num, by norm_num⟩, ⟨by norm_num, by norm_num⟩, ⟨by norm_num, by norm_num⟩⟩
    obtain ⟨pmax, _, hpmax⟩ := hcp.exists_isMaxOn hne_cp hH.continuousOn
    set M := max (H pmax.1 pmax.2.1 pmax.2.2) 1
    have hM_pos : 0 < M := lt_of_lt_of_le zero_lt_one (le_max_right _ _)
    have hH_le_M : ∀ a b c : ℝ, a ∈ Set.Icc (0 : ℝ) 1 → b ∈ Set.Icc (0 : ℝ) 1 → c ∈ Set.Icc (0 : ℝ) 1 →
        H a b c ≤ M := fun a b c ha hb hc =>
      le_trans (hpmax (show (a, (b, c)) ∈ Set.Icc (0 : ℝ) 1 ×ˢ (Set.Icc (0 : ℝ) 1 ×ˢ Set.Icc (0 : ℝ) 1) from
        ⟨ha, hb, hc⟩)) (le_max_left _ _)
    have hJ_sym : ∀ (R : ℝ), 0 < R → R < 1 →
        (∫ z in (0 : ℝ)..R, ∫ θ in (0 : ℝ)..(Real.arcsin (Real.sqrt ((R ^ 2 - z ^ 2) / (1 - z ^ 2)))),
          H ((1 - z ^ 2) * (Real.sin θ) ^ 2) ((1 - z ^ 2) * (Real.cos θ) ^ 2) (z ^ 2)) ≤ I_rhs :=
      fun R hR0 hR1 => m37_quarterDisk_swap_le hH hHnn hR0 hR1
    -- Now prove I_lhs ≤ I_rhs by contradiction using ε → 0⁺!
    by_contra hlt
    push Not at hlt
    set gap := I_lhs - I_rhs
    have hgap_pos : 0 < gap := by linarith
    -- Continuity of ε ↦ Real.arccos (Real.sqrt (1 - ε)) at 0 (value 0)
    have htend : Tendsto (fun ε : ℝ => M * (Real.pi / 2 * ε + Real.arccos (Real.sqrt (1 - ε))))
        (nhds (0 : ℝ)) (nhds 0) := by
      have hc : Continuous (fun ε : ℝ => M * (Real.pi / 2 * ε + Real.arccos (Real.sqrt (1 - ε)))) := by
        have h1 : Continuous (fun ε : ℝ => Real.arccos (Real.sqrt (1 - ε))) :=
          Real.continuous_arccos.comp (Real.continuous_sqrt.comp (by fun_prop))
        fun_prop
      have h0 : M * (Real.pi / 2 * 0 + Real.arccos (Real.sqrt (1 - 0))) = 0 := by
        simp [Real.arccos_one]
      have ht := (hc.continuousAt (x := (0 : ℝ))).tendsto
      rwa [h0] at ht
    have hev := htend.eventually (gt_mem_nhds hgap_pos)
    rw [Metric.eventually_nhds_iff] at hev
    obtain ⟨δ, hδpos, hδ⟩ := hev
    set ε := min (1 / 2 : ℝ) (δ / 2)
    have hε_pos : 0 < ε := lt_min (by norm_num) (by linarith)
    have hε_le : ε ≤ 1 / 2 := min_le_left _ _
    have hε_ltδ : dist ε 0 < δ := by
      rw [Real.dist_eq, sub_zero, abs_of_pos hε_pos]
      exact lt_of_le_of_lt (min_le_right _ _) (by linarith)
    have hsmall : M * (Real.pi / 2 * ε + Real.arccos (Real.sqrt (1 - ε))) < gap := hδ hε_ltδ
    set R := Real.sqrt (1 - ε ^ 2)
    set z₀ := Real.sqrt (1 - ε)
    have hR0 : 0 < R := Real.sqrt_pos.mpr (by nlinarith)
    have hR1 : R < 1 := by
      have : 1 - ε ^ 2 < 1 := by nlinarith
      simpa using Real.sqrt_lt_sqrt (by nlinarith) this
    have hz0_nn : 0 ≤ z₀ := Real.sqrt_nonneg _
    have hz0_le_R : z₀ ≤ R := Real.sqrt_le_sqrt (by nlinarith)
    have hz0_le1 : z₀ ≤ 1 := le_trans hz0_le_R (le_of_lt hR1)
    have h1mz0 : 1 - z₀ ≤ ε := by
      have hz0_sq : z₀ ^ 2 = 1 - ε := Real.sq_sqrt (by linarith)
      nlinarith [hz0_nn, hz0_le1]
    have hJ_le := hJ_sym R hR0 hR1
    -- Bound I_lhs - J R ≤ M * ((π/2) * ε + arccos √(1 - ε))
    have hL_cont : Continuous (fun z : ℝ => ∫ θ in (0 : ℝ)..(Real.pi / 2),
        H ((1 - z ^ 2) * (Real.sin θ) ^ 2) ((1 - z ^ 2) * (Real.cos θ) ^ 2) (z ^ 2)) :=
      intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
        (show Continuous (Function.uncurry fun z θ : ℝ =>
            H ((1 - z ^ 2) * (Real.sin θ) ^ 2) ((1 - z ^ 2) * (Real.cos θ) ^ 2) (z ^ 2)) from
          hH.comp (by fun_prop : Continuous fun p : ℝ × ℝ =>
            ((1 - p.1 ^ 2) * (Real.sin p.2) ^ 2, ((1 - p.1 ^ 2) * (Real.cos p.2) ^ 2, p.1 ^ 2))))
        0 (Real.pi / 2)
    have hJ_cont : ContinuousOn (fun z : ℝ =>
        ∫ θ in (0 : ℝ)..(Real.arcsin (Real.sqrt ((R ^ 2 - z ^ 2) / (1 - z ^ 2)))),
          H ((1 - z ^ 2) * (Real.sin θ) ^ 2) ((1 - z ^ 2) * (Real.cos θ) ^ 2) (z ^ 2))
        (Set.Icc (0 : ℝ) R) := by
      have hθm_cont : ContinuousOn (fun z : ℝ => Real.arcsin (Real.sqrt ((R ^ 2 - z ^ 2) / (1 - z ^ 2))))
          (Set.Icc (0 : ℝ) R) :=
        Real.continuous_arcsin.comp_continuousOn (Real.continuous_sqrt.comp_continuousOn
          ((by fun_prop : Continuous fun z : ℝ => R ^ 2 - z ^ 2).continuousOn.div
            (by fun_prop : Continuous fun z : ℝ => 1 - z ^ 2).continuousOn
            (fun z hz => ne_of_gt (by nlinarith [hz.1, hz.2]))))
      have hrew : ∀ z ∈ Set.Icc (0 : ℝ) R,
          (∫ θ in (0 : ℝ)..(Real.arcsin (Real.sqrt ((R ^ 2 - z ^ 2) / (1 - z ^ 2)))),
            H ((1 - z ^ 2) * (Real.sin θ) ^ 2) ((1 - z ^ 2) * (Real.cos θ) ^ 2) (z ^ 2)) =
          ∫ t in (0 : ℝ)..1,
            Real.arcsin (Real.sqrt ((R ^ 2 - z ^ 2) / (1 - z ^ 2))) *
              H ((1 - z ^ 2) * (Real.sin (Real.arcsin (Real.sqrt ((R ^ 2 - z ^ 2) / (1 - z ^ 2))) * t)) ^ 2)
                ((1 - z ^ 2) * (Real.cos (Real.arcsin (Real.sqrt ((R ^ 2 - z ^ 2) / (1 - z ^ 2))) * t)) ^ 2)
                (z ^ 2) := by
        intro z _
        set a := Real.arcsin (Real.sqrt ((R ^ 2 - z ^ 2) / (1 - z ^ 2)))
        have hsub := m37_integral_comp_mul_deriv (a := (0 : ℝ)) (b := 1)
          (f := fun t => a * t) (f' := fun _ => a)
          (g := fun θ => H ((1 - z ^ 2) * (Real.sin θ) ^ 2) ((1 - z ^ 2) * (Real.cos θ) ^ 2) (z ^ 2))
          (fun t _ => by simpa using (hasDerivAt_id t).const_mul a) continuousOn_const
          (hH.comp (by fun_prop : Continuous fun θ : ℝ =>
            ((1 - z ^ 2) * (Real.sin θ) ^ 2, ((1 - z ^ 2) * (Real.cos θ) ^ 2, z ^ 2))))
        simp only [mul_zero, mul_one] at hsub
        rw [← hsub]
        refine intervalIntegral.integral_congr fun t _ => by ring
      refine (m37_contOn_intervalIntegral (le_of_lt hR0) (by norm_num : (0 : ℝ) ≤ 1) ?_).congr hrew
      have hθp : ContinuousOn (fun p : ℝ × ℝ => Real.arcsin (Real.sqrt ((R ^ 2 - p.1 ^ 2) / (1 - p.1 ^ 2))))
          (Set.Icc (0 : ℝ) R ×ˢ Set.Icc (0 : ℝ) 1) :=
        hθm_cont.comp continuous_fst.continuousOn (fun p hp => hp.1)
      have harg : ContinuousOn (fun p : ℝ × ℝ =>
          Real.arcsin (Real.sqrt ((R ^ 2 - p.1 ^ 2) / (1 - p.1 ^ 2))) * p.2)
          (Set.Icc (0 : ℝ) R ×ˢ Set.Icc (0 : ℝ) 1) := hθp.mul continuous_snd.continuousOn
      have hc1m : ContinuousOn (fun p : ℝ × ℝ => 1 - p.1 ^ 2)
          (Set.Icc (0 : ℝ) R ×ˢ Set.Icc (0 : ℝ) 1) :=
        (continuous_const.sub (continuous_fst.pow 2)).continuousOn
      have hc1 : ContinuousOn (fun p : ℝ × ℝ =>
          (1 - p.1 ^ 2) * (Real.sin (Real.arcsin (Real.sqrt ((R ^ 2 - p.1 ^ 2) / (1 - p.1 ^ 2))) * p.2)) ^ 2)
          (Set.Icc (0 : ℝ) R ×ˢ Set.Icc (0 : ℝ) 1) :=
        hc1m.mul ((Real.continuous_sin.comp_continuousOn harg).pow 2)
      have hc2 : ContinuousOn (fun p : ℝ × ℝ =>
          (1 - p.1 ^ 2) * (Real.cos (Real.arcsin (Real.sqrt ((R ^ 2 - p.1 ^ 2) / (1 - p.1 ^ 2))) * p.2)) ^ 2)
          (Set.Icc (0 : ℝ) R ×ˢ Set.Icc (0 : ℝ) 1) :=
        hc1m.mul ((Real.continuous_cos.comp_continuousOn harg).pow 2)
      have hc3 : ContinuousOn (fun p : ℝ × ℝ => p.1 ^ 2)
          (Set.Icc (0 : ℝ) R ×ˢ Set.Icc (0 : ℝ) 1) :=
        (continuous_fst.pow 2).continuousOn
      exact hθp.mul (hH.comp_continuousOn (hc1.prodMk (hc2.prodMk hc3)))
    have hsp_L := intervalIntegral.integral_add_adjacent_intervals
      (μ := MeasureTheory.volume) (a := (0 : ℝ)) (b := z₀) (c := 1)
      (hL_cont.intervalIntegrable _ _) (hL_cont.intervalIntegrable _ _)
    have hsp_J := intervalIntegral.integral_add_adjacent_intervals
      (μ := MeasureTheory.volume) (a := (0 : ℝ)) (b := z₀) (c := R)
      ((hJ_cont.mono (Set.Icc_subset_Icc_right hz0_le_R)).intervalIntegrable_of_Icc hz0_nn)
      ((hJ_cont.mono (Set.Icc_subset_Icc_left hz0_nn)).intervalIntegrable_of_Icc hz0_le_R)
    have hJ_tail_nn : 0 ≤ ∫ z in z₀..R,
        ∫ θ in (0 : ℝ)..(Real.arcsin (Real.sqrt ((R ^ 2 - z ^ 2) / (1 - z ^ 2)))),
          H ((1 - z ^ 2) * (Real.sin θ) ^ 2) ((1 - z ^ 2) * (Real.cos θ) ^ 2) (z ^ 2) :=
      intervalIntegral.integral_nonneg hz0_le_R fun z _ =>
        intervalIntegral.integral_nonneg (Real.arcsin_nonneg.mpr (Real.sqrt_nonneg _)) fun θ _ => hHnn _ _ _
    have hL_tail_le : (∫ z in z₀..1, ∫ θ in (0 : ℝ)..(Real.pi / 2),
        H ((1 - z ^ 2) * (Real.sin θ) ^ 2) ((1 - z ^ 2) * (Real.cos θ) ^ 2) (z ^ 2)) ≤
        M * (Real.pi / 2 * ε) := by
      have hc : ∫ _z in z₀..1, (M * (Real.pi / 2)) = (1 - z₀) * (M * (Real.pi / 2)) := by
        rw [intervalIntegral.integral_const, smul_eq_mul]
      have h1 : (∫ z in z₀..1, ∫ θ in (0 : ℝ)..(Real.pi / 2),
          H ((1 - z ^ 2) * (Real.sin θ) ^ 2) ((1 - z ^ 2) * (Real.cos θ) ^ 2) (z ^ 2)) ≤
          ∫ _z in z₀..1, (M * (Real.pi / 2)) := by
        refine intervalIntegral.integral_mono_on hz0_le1
          (hL_cont.intervalIntegrable _ _) intervalIntegrable_const fun z hz => ?_
        have hcθ : ∫ _θ in (0 : ℝ)..(Real.pi / 2), M = M * (Real.pi / 2) := by
          rw [intervalIntegral.integral_const, smul_eq_mul]; ring
        rw [← hcθ]
        refine intervalIntegral.integral_mono_on (le_of_lt Real.pi_div_two_pos)
          ((hH.comp (by fun_prop : Continuous fun θ : ℝ =>
            ((1 - z ^ 2) * (Real.sin θ) ^ 2, ((1 - z ^ 2) * (Real.cos θ) ^ 2, z ^ 2)))).intervalIntegrable _ _)
          intervalIntegrable_const fun θ _ => by
          have hz0 : 0 ≤ z := le_trans hz0_nn hz.1
          have h1mz2 : 0 ≤ 1 - z ^ 2 := by nlinarith only [hz0, hz.2]
          exact hH_le_M _ _ _
            ⟨mul_nonneg h1mz2 (sq_nonneg _), by nlinarith only [h1mz2, sq_nonneg z, Real.sin_sq_le_one θ]⟩
            ⟨mul_nonneg h1mz2 (sq_nonneg _), by nlinarith only [h1mz2, sq_nonneg z, Real.cos_sq_le_one θ]⟩
            ⟨sq_nonneg z, by nlinarith only [hz0, hz.2]⟩
      rw [hc] at h1
      have hpi_nn : 0 ≤ M * (Real.pi / 2) := by positivity
      nlinarith only [h1, h1mz0, hpi_nn]
    have hhead_diff : (∫ z in (0 : ℝ)..z₀, ∫ θ in (0 : ℝ)..(Real.pi / 2),
          H ((1 - z ^ 2) * (Real.sin θ) ^ 2) ((1 - z ^ 2) * (Real.cos θ) ^ 2) (z ^ 2)) -
        (∫ z in (0 : ℝ)..z₀, ∫ θ in (0 : ℝ)..(Real.arcsin (Real.sqrt ((R ^ 2 - z ^ 2) / (1 - z ^ 2)))),
          H ((1 - z ^ 2) * (Real.sin θ) ^ 2) ((1 - z ^ 2) * (Real.cos θ) ^ 2) (z ^ 2)) ≤
        M * Real.arccos (Real.sqrt (1 - ε)) := by
      rw [← intervalIntegral.integral_sub (hL_cont.intervalIntegrable _ _)
        ((hJ_cont.mono (Set.Icc_subset_Icc_right hz0_le_R)).intervalIntegrable_of_Icc hz0_nn)]
      have hc : ∫ _z in (0 : ℝ)..z₀, (M * Real.arccos (Real.sqrt (1 - ε))) =
          z₀ * (M * Real.arccos (Real.sqrt (1 - ε))) := by
        rw [intervalIntegral.integral_const, smul_eq_mul]; ring
      have h1 : (∫ z in (0 : ℝ)..z₀,
          ((∫ θ in (0 : ℝ)..(Real.pi / 2),
              H ((1 - z ^ 2) * (Real.sin θ) ^ 2) ((1 - z ^ 2) * (Real.cos θ) ^ 2) (z ^ 2)) -
           (∫ θ in (0 : ℝ)..(Real.arcsin (Real.sqrt ((R ^ 2 - z ^ 2) / (1 - z ^ 2)))),
              H ((1 - z ^ 2) * (Real.sin θ) ^ 2) ((1 - z ^ 2) * (Real.cos θ) ^ 2) (z ^ 2)))) ≤
          ∫ _z in (0 : ℝ)..z₀, (M * Real.arccos (Real.sqrt (1 - ε))) := by
        refine intervalIntegral.integral_mono_on hz0_nn
          ((hL_cont.intervalIntegrable _ _).sub
            ((hJ_cont.mono (Set.Icc_subset_Icc_right hz0_le_R)).intervalIntegrable_of_Icc hz0_nn))
          intervalIntegrable_const fun z hz => ?_
        set θm := Real.arcsin (Real.sqrt ((R ^ 2 - z ^ 2) / (1 - z ^ 2)))
        have hθm_le : θm ≤ Real.pi / 2 := Real.arcsin_le_pi_div_two _
        have hfc : Continuous (fun θ =>
            H ((1 - z ^ 2) * (Real.sin θ) ^ 2) ((1 - z ^ 2) * (Real.cos θ) ^ 2) (z ^ 2)) :=
          hH.comp (by fun_prop : Continuous fun θ : ℝ =>
            ((1 - z ^ 2) * (Real.sin θ) ^ 2, ((1 - z ^ 2) * (Real.cos θ) ^ 2, z ^ 2)))
        have hspθ := intervalIntegral.integral_add_adjacent_intervals
          (μ := MeasureTheory.volume) (a := (0 : ℝ)) (b := θm) (c := Real.pi / 2)
          (hfc.intervalIntegrable _ _) (hfc.intervalIntegrable _ _)
        have hdiff_eq : (∫ θ in (0 : ℝ)..(Real.pi / 2),
              H ((1 - z ^ 2) * (Real.sin θ) ^ 2) ((1 - z ^ 2) * (Real.cos θ) ^ 2) (z ^ 2)) -
            (∫ θ in (0 : ℝ)..θm,
              H ((1 - z ^ 2) * (Real.sin θ) ^ 2) ((1 - z ^ 2) * (Real.cos θ) ^ 2) (z ^ 2)) =
            ∫ θ in θm..(Real.pi / 2),
              H ((1 - z ^ 2) * (Real.sin θ) ^ 2) ((1 - z ^ 2) * (Real.cos θ) ^ 2) (z ^ 2) := by
          linarith only [hspθ]
        rw [hdiff_eq]
        have hle_M : (∫ θ in θm..(Real.pi / 2),
            H ((1 - z ^ 2) * (Real.sin θ) ^ 2) ((1 - z ^ 2) * (Real.cos θ) ^ 2) (z ^ 2)) ≤
            (Real.pi / 2 - θm) * M := by
          have hcm : ∫ _θ in θm..(Real.pi / 2), M = (Real.pi / 2 - θm) * M := by
            rw [intervalIntegral.integral_const, smul_eq_mul]
          rw [← hcm]
          refine intervalIntegral.integral_mono_on hθm_le (hfc.intervalIntegrable _ _)
            intervalIntegrable_const fun θ _ => by
            have hz1 : z ≤ 1 := le_trans hz.2 hz0_le1
            have h1mz2 : 0 ≤ 1 - z ^ 2 := by nlinarith only [hz.1, hz1]
            exact hH_le_M _ _ _
              ⟨mul_nonneg h1mz2 (sq_nonneg _), by nlinarith only [h1mz2, sq_nonneg z, Real.sin_sq_le_one θ]⟩
              ⟨mul_nonneg h1mz2 (sq_nonneg _), by nlinarith only [h1mz2, sq_nonneg z, Real.cos_sq_le_one θ]⟩
              ⟨sq_nonneg z, by nlinarith only [hz.1, hz1]⟩
        have hq_ge : Real.sqrt (1 - ε) ≤ Real.sqrt ((R ^ 2 - z ^ 2) / (1 - z ^ 2)) := by
          refine Real.sqrt_le_sqrt ?_
          have hz0_sq : z₀ ^ 2 = 1 - ε := Real.sq_sqrt (by linarith only [hε_le])
          have h1mz2_ge : ε ≤ 1 - z ^ 2 := by nlinarith only [hz.1, hz.2, hz0_sq]
          have h1mz2 : 0 < 1 - z ^ 2 := lt_of_lt_of_le hε_pos h1mz2_ge
          have hR2 : R ^ 2 = 1 - ε ^ 2 := Real.sq_sqrt (by nlinarith only [hε_pos, hε_le])
          rw [le_div_iff₀ h1mz2, hR2]
          nlinarith only [hε_pos, h1mz2_ge]
        have hθm_ge : Real.arcsin (Real.sqrt (1 - ε)) ≤ θm := Real.arcsin_le_arcsin hq_ge
        have harc : Real.pi / 2 - Real.arcsin (Real.sqrt (1 - ε)) = Real.arccos (Real.sqrt (1 - ε)) := by
          rw [Real.arccos_eq_pi_div_two_sub_arcsin]
        have hgap_θ : Real.pi / 2 - θm ≤ Real.arccos (Real.sqrt (1 - ε)) := by linarith only [hθm_ge, harc]
        nlinarith only [hle_M, hgap_θ, hM_pos]
      rw [hc] at h1
      have hnn_arc : 0 ≤ M * Real.arccos (Real.sqrt (1 - ε)) :=
        mul_nonneg (le_of_lt hM_pos) (Real.arccos_nonneg _)
      nlinarith only [h1, hz0_le1, hnn_arc]
    have htotal_le : I_lhs - I_rhs ≤ M * (Real.pi / 2 * ε + Real.arccos (Real.sqrt (1 - ε))) := by
      dsimp only [I_lhs]
      linarith only [hsp_L, hsp_J, hJ_le, hJ_tail_nn, hL_tail_le, hhead_diff]
    linarith only [htotal_le, hsmall, show gap = I_lhs - I_rhs from rfl]
  have hG' : Continuous (fun p : ℝ × ℝ × ℝ => G p.2.2 p.2.1 p.1) :=
    hG.comp (by fun_prop : Continuous fun p : ℝ × ℝ × ℝ => (p.2.2, (p.2.1, p.1)))
  rw [m37_unitSphereInt_even_octant (G := fun a b c => G c b a) hG',
    m37_unitSphereInt_even_octant hG]
  congr 1
  exact le_antisymm
    (hle (fun a b c => G c b a) hG' (fun a b c => hGnn c b a))
    (hle G hG hGnn)

-- Elementary algebraic inequality for global spherical L¹ optimality:
-- h(1/2 + u) + h(1/2 - u) ≤ (1/√3)(1 + u²) for u ∈ [-1/2, 1/2], where h(t) = t √(t/(t+1))
private lemma m37_sphL1_sym_ineq {u : ℝ} (hu : |u| ≤ 1 / 2) :
    ((1 / 2 : ℝ) + u) * Real.sqrt (((1 / 2 : ℝ) + u) / ((3 / 2 : ℝ) + u)) +
    ((1 / 2 : ℝ) - u) * Real.sqrt (((1 / 2 : ℝ) - u) / ((3 / 2 : ℝ) - u)) ≤
      (1 / Real.sqrt 3) * (1 + u ^ 2) := by
  have hu' := abs_le.mp hu
  set x := u ^ 2
  have hx0 : 0 ≤ x := sq_nonneg u
  have hx1 : x ≤ 1 / 4 := by dsimp only [x]; nlinarith
  set p := ((1 / 2 : ℝ) + u) * Real.sqrt (((1 / 2 : ℝ) + u) / ((3 / 2 : ℝ) + u))
  set q := ((1 / 2 : ℝ) - u) * Real.sqrt (((1 / 2 : ℝ) - u) / ((3 / 2 : ℝ) - u))
  have hp_nn : 0 ≤ p := mul_nonneg (by linarith) (Real.sqrt_nonneg _)
  have hq_nn : 0 ≤ q := mul_nonneg (by linarith) (Real.sqrt_nonneg _)
  have hp2 : p ^ 2 = ((1 / 2 : ℝ) + u) ^ 3 / ((3 / 2 : ℝ) + u) := by
    dsimp only [p]
    rw [mul_pow, Real.sq_sqrt (div_nonneg (by linarith) (by linarith))]; ring
  have hq2 : q ^ 2 = ((1 / 2 : ℝ) - u) ^ 3 / ((3 / 2 : ℝ) - u) := by
    dsimp only [q]
    rw [mul_pow, Real.sq_sqrt (div_nonneg (by linarith) (by linarith))]; ring
  have h9m4x : 0 < 9 - 4 * x := by linarith
  have h3p : 3 / 2 + u ≠ 0 := ne_of_gt (by linarith)
  have h3m : 3 / 2 - u ≠ 0 := ne_of_gt (by linarith)
  have h3p2 : 3 + 2 * u ≠ 0 := ne_of_gt (by linarith)
  have h3m2 : 3 - 2 * u ≠ 0 := ne_of_gt (by linarith)
  have hden_ne : 9 - 4 * x ≠ 0 := ne_of_gt h9m4x
  have h9m4u : 9 - 4 * u ^ 2 ≠ 0 := by simpa [x] using hden_ne
  have hsum_sq : p ^ 2 + q ^ 2 = (3 + 24 * x - 16 * x ^ 2) / (2 * (9 - 4 * x)) := by
    rw [hp2, hq2]
    dsimp only [x]
    rw [div_add_div _ _ h3p h3m, div_eq_div_iff (mul_ne_zero h3p h3m) (mul_ne_zero (by norm_num) h9m4u)]
    ring
  have hprod_sq : p ^ 2 * q ^ 2 = (1 - 4 * x) ^ 3 / (16 * (9 - 4 * x)) := by
    rw [hp2, hq2]
    dsimp only [x]
    rw [div_mul_div_comm, div_eq_div_iff (mul_ne_zero h3p h3m) (mul_ne_zero (by norm_num) h9m4u)]
    ring
  set R := (9 - 44 * x + 50 * x ^ 2 - 8 * x ^ 3) / (6 * (9 - 4 * x))
  have hR_eq : (1 / 3 : ℝ) * (1 + x) ^ 2 - (p ^ 2 + q ^ 2) = R := by
    rw [hsum_sq]; dsimp only [R]
    have hmul : ((1 / 3 : ℝ) * (1 + x) ^ 2 - (3 + 24 * x - 16 * x ^ 2) / (2 * (9 - 4 * x))) *
        (6 * (9 - 4 * x)) = 9 - 44 * x + 50 * x ^ 2 - 8 * x ^ 3 := by
      have h1 : (3 + 24 * x - 16 * x ^ 2) / (2 * (9 - 4 * x)) * (6 * (9 - 4 * x)) =
          3 * (3 + 24 * x - 16 * x ^ 2) := by
        rw [div_mul_eq_mul_div, show (3 + 24 * x - 16 * x ^ 2) * (6 * (9 - 4 * x)) =
          3 * (3 + 24 * x - 16 * x ^ 2) * (2 * (9 - 4 * x)) by ring,
          mul_div_cancel_right₀ _ (mul_ne_zero (by norm_num) hden_ne)]
      rw [sub_mul, h1]; ring
    exact (eq_div_iff (mul_ne_zero (by norm_num) hden_ne)).mpr hmul
  have hR_nn : 0 ≤ R := by
    refine div_nonneg ?_ (by linarith)
    have hid : 9 - 44 * x + 50 * x ^ 2 - 8 * x ^ 3 =
        (3 - 8 * x) ^ 2 + x * (4 - 14 * x - 8 * x ^ 2) := by ring
    rw [hid]
    have h1 : 0 ≤ (3 - 8 * x) ^ 2 := sq_nonneg _
    have h2 : 0 ≤ 4 - 14 * x - 8 * x ^ 2 := by nlinarith only [hx0, hx1]
    have h3 : 0 ≤ x * (4 - 14 * x - 8 * x ^ 2) := mul_nonneg hx0 h2
    linarith only [h1, h3]
  have h2pq_sq : (2 * p * q) ^ 2 ≤ R ^ 2 := by
    have hlhs : (2 * p * q) ^ 2 = (1 - 4 * x) ^ 3 / (4 * (9 - 4 * x)) := by
      have : (2 * p * q) ^ 2 = 4 * (p ^ 2 * q ^ 2) := by ring
      rw [this, hprod_sq, mul_div_assoc',
        div_eq_div_iff (mul_ne_zero (by norm_num) hden_ne) (mul_ne_zero (by norm_num) hden_ne)]
      ring
    rw [hlhs]; dsimp only [R]; rw [div_pow]
    have hden_pos : 0 < 36 * (9 - 4 * x) ^ 2 := by positivity
    have hnum_nn : 0 ≤ (9 - 44 * x + 50 * x ^ 2 - 8 * x ^ 3) ^ 2 -
        9 * (9 - 4 * x) * (1 - 4 * x) ^ 3 := by
      set s := 1 / 4 - x
      have hs0 : 0 ≤ s := by dsimp only [s]; linarith only [hx1]
      have hs1 : s ≤ 1 / 4 := by dsimp only [s]; linarith only [hx0]
      have hfact : (9 - 44 * x + 50 * x ^ 2 - 8 * x ^ 3) ^ 2 - 9 * (9 - 4 * x) * (1 - 4 * x) ^ 3 =
          x * (4 + 180 * s + s ^ 2 * (2672 + 140 * (1 / 4 - s) +
            720 * (1 / 16 - s ^ 2) + 64 * (1 / 64 - s ^ 3))) := by
        dsimp only [s]; ring
      rw [hfact]
      have h1 : 0 ≤ 1 / 4 - s := by linarith only [hs1]
      have h2 : 0 ≤ 1 / 16 - s ^ 2 := by nlinarith only [hs0, hs1]
      have h3 : 0 ≤ 1 / 64 - s ^ 3 := by
        have : s ^ 2 ≤ 1 / 16 := by nlinarith only [hs0, hs1]
        nlinarith only [hs0, hs1, this]
      have h4 : 0 ≤ 4 + 180 * s + s ^ 2 * (2672 + 140 * (1 / 4 - s) +
          720 * (1 / 16 - s ^ 2) + 64 * (1 / 64 - s ^ 3)) := by positivity
      exact mul_nonneg hx0 h4
    rw [div_le_div_iff₀ (by positivity : 0 < 4 * (9 - 4 * x)) (by positivity : 0 < (6 * (9 - 4 * x)) ^ 2)]
    have hrew : (9 - 44 * x + 50 * x ^ 2 - 8 * x ^ 3) ^ 2 * (4 * (9 - 4 * x)) -
        (1 - 4 * x) ^ 3 * (6 * (9 - 4 * x)) ^ 2 =
        4 * (9 - 4 * x) * ((9 - 44 * x + 50 * x ^ 2 - 8 * x ^ 3) ^ 2 -
          9 * (9 - 4 * x) * (1 - 4 * x) ^ 3) := by ring
    have hnn := mul_nonneg (by positivity : (0 : ℝ) ≤ 4 * (9 - 4 * x)) hnum_nn
    linarith only [hrew, hnn]
  have h2pq_le : 2 * p * q ≤ R := by
    have hnn : 0 ≤ 2 * p * q := by positivity
    nlinarith only [h2pq_sq, hnn, hR_nn]
  have hsq_le : (p + q) ^ 2 ≤ ((1 / Real.sqrt 3) * (1 + x)) ^ 2 := by
    rw [mul_pow, div_pow, one_pow, Real.sq_sqrt (by norm_num)]
    linarith only [h2pq_le, hR_eq, show (p + q) ^ 2 = (p ^ 2 + q ^ 2) + 2 * p * q by ring]
  have hrhs_nn : 0 ≤ (1 / Real.sqrt 3) * (1 + x) := by positivity
  nlinarith only [hsq_le, hp_nn, hq_nn, hrhs_nn]

-- Canonical case for global spherical L¹ optimality: a ≥ 0, d ≥ 0, b = a + d > 0, a² + d² + b² = 1
private lemma m37_unitSphereInt_diag_abs_canon {a d b : ℝ}
    (ha : 0 ≤ a) (hd : 0 ≤ d) (hb : 0 < b) (hsum : a + d = b)
    (hsq : a ^ 2 + d ^ 2 + b ^ 2 = 1) :
    unitSphereInt (fun n => |a * n 0 ^ 2 + d * n 1 ^ 2 - b * n 2 ^ 2|) ≤
      8 * Real.pi * Real.sqrt 2 / 9 := by
    set γ := (a - d) / b
    have hγ_abs : |γ| ≤ 1 := by
      rw [abs_le]
      exact ⟨(le_div_iff₀ hb).mpr (by linarith), (div_le_iff₀ hb).mpr (by linarith)⟩
    have hγ2 : b ^ 2 * (3 + γ ^ 2) = 2 := by
      have hbne : b ≠ 0 := ne_of_gt hb
      dsimp only [γ]; field_simp [hbne]; nlinarith
    -- Swap μ and φ in unitSphereInt
    unfold unitSphereInt
    have hcont_p : ContinuousOn (fun p : ℝ × ℝ =>
        |a * (sphUnitVec p.1 p.2 0) ^ 2 + d * (sphUnitVec p.1 p.2 1) ^ 2 -
          b * (sphUnitVec p.1 p.2 2) ^ 2|)
        (Set.Icc (-1 : ℝ) 1 ×ˢ Set.Icc (0 : ℝ) (2 * Real.pi)) := by
      have h1 : Continuous (fun p : ℝ × ℝ =>
          |a * (Real.sqrt (1 - p.1 ^ 2) * Real.cos p.2) ^ 2 +
            d * (Real.sqrt (1 - p.1 ^ 2) * Real.sin p.2) ^ 2 - b * p.1 ^ 2|) := by fun_prop
      exact h1.continuousOn
    rw [m37_intervalIntegral_swap_cont (by norm_num : (-1 : ℝ) ≤ 1) (le_of_lt Real.two_pi_pos) hcont_p]
    -- Exact μ-integral for each φ ∈ [0, 2π]
    set t : ℝ → ℝ := fun φ => (1 + γ * Real.cos (2 * φ)) / 2
    have ht_eq : ∀ φ : ℝ, b * t φ = a * (Real.cos φ) ^ 2 + d * (Real.sin φ) ^ 2 := by
      intro φ
      have hbne : b ≠ 0 := ne_of_gt hb
      dsimp only [t, γ]
      rw [Real.cos_two_mul]
      have hsc := Real.sin_sq_add_cos_sq φ
      field_simp [hbne]
      linear_combination -hsum - 2 * d * hsc
    have ht_mem : ∀ φ : ℝ, 0 ≤ t φ ∧ t φ ≤ 1 := by
      intro φ
      have hcos := Real.abs_cos_le_one (2 * φ)
      have hmul : |γ * Real.cos (2 * φ)| ≤ 1 := by
        rw [abs_mul]
        have := mul_le_mul hγ_abs hcos (abs_nonneg _) zero_le_one
        linarith
      have hbd := abs_le.mp hmul
      dsimp only [t]; exact ⟨by linarith, by linarith⟩
    have hμ_eval : ∀ φ : ℝ,
        (∫ μ in (-1 : ℝ)..1,
          |a * (sphUnitVec μ φ 0) ^ 2 + d * (sphUnitVec μ φ 1) ^ 2 - b * (sphUnitVec μ φ 2) ^ 2|) =
        b * ((8 / 3 : ℝ) * (t φ * Real.sqrt (t φ / (t φ + 1))) - (4 / 3 : ℝ) * t φ + 2 / 3) := by
      intro φ
      have hpt : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
          |a * (sphUnitVec μ φ 0) ^ 2 + d * (sphUnitVec μ φ 1) ^ 2 - b * (sphUnitVec μ φ 2) ^ 2| =
          b * |t φ - (t φ + 1) * μ ^ 2| := by
        intro μ hμ
        have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
        have hsqμ : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith)
        simp only [sphUnitVec, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.head_cons, Matrix.tail_cons, mul_pow, hsqμ]
        have h1 : a * ((1 - μ ^ 2) * Real.cos φ ^ 2) + d * ((1 - μ ^ 2) * Real.sin φ ^ 2) - b * μ ^ 2 =
            b * (t φ - (t φ + 1) * μ ^ 2) := by
          have := ht_eq φ; nlinarith
        rw [h1, abs_mul, abs_of_pos hb]
      rw [intervalIntegral.integral_congr hpt, intervalIntegral.integral_const_mul]
      congr 1
      set s := t φ
      have hs0 : 0 ≤ s := (ht_mem φ).1
      have hs1 : s ≤ 1 := (ht_mem φ).2
      set m := Real.sqrt (s / (s + 1))
      have hm_nn : 0 ≤ m := Real.sqrt_nonneg _
      have hm_sq : m ^ 2 = s / (s + 1) := Real.sq_sqrt (div_nonneg hs0 (by linarith))
      have hm_le1 : m ≤ 1 := by
        have : s / (s + 1) ≤ 1 := (div_le_one (by linarith)).mpr (by linarith)
        rw [← Real.sqrt_one]
        exact Real.sqrt_le_sqrt this
      have hsp1 := intervalIntegral.integral_add_adjacent_intervals
        (μ := MeasureTheory.volume) (a := (-1 : ℝ)) (b := -m) (c := m)
        (f := fun μ => |s - (s + 1) * μ ^ 2|)
        (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _)
      have hsp2 := intervalIntegral.integral_add_adjacent_intervals
        (μ := MeasureTheory.volume) (a := (-1 : ℝ)) (b := m) (c := 1)
        (f := fun μ => |s - (s + 1) * μ ^ 2|)
        (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _)
      have hm_rel : (s + 1) * m ^ 2 = s := by
        rw [hm_sq, mul_div_cancel₀ _ (ne_of_gt (by linarith))]
      have hM : ∫ μ in (-m)..m, |s - (s + 1) * μ ^ 2| = (4 / 3 : ℝ) * (s * m) := by
        have hc : ∀ μ ∈ Set.uIcc (-m) m, |s - (s + 1) * μ ^ 2| = s - (s + 1) * μ ^ 2 := by
          intro μ hμ
          have hμ' : -m ≤ μ ∧ μ ≤ m := by simpa [Set.uIcc_of_le (by linarith : -m ≤ m)] using hμ
          have hμ2 : μ ^ 2 ≤ m ^ 2 := by nlinarith only [hμ'.1, hμ'.2]
          exact abs_of_nonneg (by nlinarith only [hm_rel, hs0, hμ2])
        rw [intervalIntegral.integral_congr hc,
          intervalIntegral.integral_sub intervalIntegrable_const (Continuous.intervalIntegrable (by fun_prop) _ _),
          intervalIntegral.integral_const, smul_eq_mul, intervalIntegral.integral_const_mul, m37_int_pow_ab]
        have hm3 : (s + 1) * m ^ 3 = s * m := by
          calc (s + 1) * m ^ 3 = ((s + 1) * m ^ 2) * m := by ring
            _ = s * m := by rw [hm_rel]
        linear_combination -(2 / 3 : ℝ) * hm3
      have hR : ∫ μ in m..1, |s - (s + 1) * μ ^ 2| = (2 / 3 : ℝ) * (s * m) - (2 / 3 : ℝ) * s + 1 / 3 := by
        have hc : ∀ μ ∈ Set.uIcc m 1, |s - (s + 1) * μ ^ 2| = (s + 1) * μ ^ 2 - s := by
          intro μ hμ
          have hμ' : m ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le hm_le1] using hμ
          have hμ2 : m ^ 2 ≤ μ ^ 2 := by nlinarith only [hm_nn, hμ'.1]
          rw [abs_of_nonpos (by nlinarith only [hm_rel, hs0, hμ2])]; ring
        rw [intervalIntegral.integral_congr hc,
          intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _) intervalIntegrable_const,
          intervalIntegral.integral_const_mul, m37_int_pow_ab, intervalIntegral.integral_const, smul_eq_mul]
        have hm3 : (s + 1) * m ^ 3 = s * m := by
          calc (s + 1) * m ^ 3 = ((s + 1) * m ^ 2) * m := by ring
            _ = s * m := by rw [hm_rel]
        linear_combination -(1 / 3 : ℝ) * hm3
      have hL : ∫ μ in (-1 : ℝ)..(-m), |s - (s + 1) * μ ^ 2| =
          (2 / 3 : ℝ) * (s * m) - (2 / 3 : ℝ) * s + 1 / 3 := by
        have hc : ∀ μ ∈ Set.uIcc (-1 : ℝ) (-m), |s - (s + 1) * μ ^ 2| = (s + 1) * μ ^ 2 - s := by
          intro μ hμ
          have hμ' : -1 ≤ μ ∧ μ ≤ -m := by simpa [Set.uIcc_of_le (by linarith : (-1 : ℝ) ≤ -m)] using hμ
          have hμ2 : m ^ 2 ≤ μ ^ 2 := by nlinarith only [hm_nn, hμ'.2]
          rw [abs_of_nonpos (by nlinarith only [hm_rel, hs0, hμ2])]; ring
        rw [intervalIntegral.integral_congr hc,
          intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _) intervalIntegrable_const,
          intervalIntegral.integral_const_mul, m37_int_pow_ab, intervalIntegral.integral_const, smul_eq_mul]
        have hm3 : (s + 1) * m ^ 3 = s * m := by
          calc (s + 1) * m ^ 3 = ((s + 1) * m ^ 2) * m := by ring
            _ = s * m := by rw [hm_rel]
        linear_combination -(1 / 3 : ℝ) * hm3
      linarith
    simp_rw [hμ_eval]
    rw [intervalIntegral.integral_const_mul]
    set h : ℝ → ℝ := fun φ => t φ * Real.sqrt (t φ / (t φ + 1))
    have hh_cont : Continuous h := by
      have ht_c : Continuous t := by unfold t; fun_prop
      have hden_ne : ∀ φ : ℝ, t φ + 1 ≠ 0 := fun φ => ne_of_gt (by linarith [(ht_mem φ).1])
      exact ht_c.mul (Real.continuous_sqrt.comp (ht_c.div (ht_c.add continuous_const) hden_ne))
    have hlin_zero : ∫ φ in (0 : ℝ)..(2 * Real.pi), (-(4 / 3 : ℝ) * t φ + 2 / 3) = 0 := by
      have hpt : (fun φ => -(4 / 3 : ℝ) * t φ + 2 / 3) = fun φ => -(2 / 3 : ℝ) * γ * Real.cos (2 * φ) := by
        funext φ; dsimp only [t]; ring
      rw [hpt, intervalIntegral.integral_const_mul]
      have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
        (f := fun φ => Real.sin (2 * φ) / 2) (f' := fun φ => Real.cos (2 * φ))
        (a := 0) (b := 2 * Real.pi)
        (fun φ _ => by
          have h1 := (Real.hasDerivAt_sin (2 * φ)).comp φ
            (by simpa using (hasDerivAt_id φ).const_mul (2 : ℝ))
          refine (h1.div_const 2).congr_deriv ?_; ring)
        (Continuous.intervalIntegrable (by fun_prop) _ _)
      have hs : Real.sin (2 * (2 * Real.pi)) = 0 := by
        rw [show 2 * (2 * Real.pi) = (4 : ℕ) * Real.pi by ring]; exact Real.sin_nat_mul_pi 4
      rw [hftc, hs]; simp
    have hsplit_int : ∫ φ in (0 : ℝ)..(2 * Real.pi),
        ((8 / 3 : ℝ) * h φ - (4 / 3 : ℝ) * t φ + 2 / 3) = (8 / 3 : ℝ) * ∫ φ in (0 : ℝ)..(2 * Real.pi), h φ := by
      have hpt : (fun φ => (8 / 3 : ℝ) * h φ - (4 / 3 : ℝ) * t φ + 2 / 3) =
          fun φ => (8 / 3 : ℝ) * h φ + (-(4 / 3 : ℝ) * t φ + 2 / 3) := by funext φ; ring
      have hc_lin : Continuous (fun φ => -(4 / 3 : ℝ) * t φ + 2 / 3) := by dsimp only [t]; fun_prop
      rw [hpt, intervalIntegral.integral_add
          ((m37_cont_const_mul (8 / 3 : ℝ) hh_cont).intervalIntegrable _ _)
          (hc_lin.intervalIntegrable _ _),
        intervalIntegral.integral_const_mul, hlin_zero, add_zero]
    rw [hsplit_int]
    -- Symmetrize h(φ) + h(φ + π/2) over [0, 2π] via π-periodicity of h
    have hh_per : ∀ φ : ℝ, h (φ + Real.pi) = h φ := by
      intro φ
      have hc : Real.cos (2 * (φ + Real.pi)) = Real.cos (2 * φ) := by
        rw [show 2 * (φ + Real.pi) = 2 * φ + 2 * Real.pi by ring, Real.cos_add_two_pi]
      simp only [h, t, hc]
    have hh_shift_int : ∫ φ in (0 : ℝ)..(2 * Real.pi), h (φ + Real.pi / 2) =
        ∫ φ in (0 : ℝ)..(2 * Real.pi), h φ := by
      have hsub := m37_integral_comp_mul_deriv (a := (0 : ℝ)) (b := 2 * Real.pi)
        (f := fun φ => φ + Real.pi / 2) (f' := fun _ => (1 : ℝ)) (g := h)
        (fun φ _ => by simpa using (hasDerivAt_id φ).add_const (Real.pi / 2))
        continuousOn_const hh_cont
      simp only [zero_add, mul_one] at hsub
      rw [hsub]
      have hsp1 := intervalIntegral.integral_add_adjacent_intervals
        (μ := MeasureTheory.volume) (a := (0 : ℝ)) (b := Real.pi / 2) (c := 2 * Real.pi)
        (hh_cont.intervalIntegrable _ _) (hh_cont.intervalIntegrable _ _)
      have hsp2 := intervalIntegral.integral_add_adjacent_intervals
        (μ := MeasureTheory.volume) (a := Real.pi / 2) (b := 2 * Real.pi) (c := 2 * Real.pi + Real.pi / 2)
        (hh_cont.intervalIntegrable _ _) (hh_cont.intervalIntegrable _ _)
      have htail : ∫ φ in (2 * Real.pi)..(2 * Real.pi + Real.pi / 2), h φ =
          ∫ φ in (0 : ℝ)..(Real.pi / 2), h φ := by
        have hsub2 := m37_integral_comp_mul_deriv (a := (0 : ℝ)) (b := Real.pi / 2)
          (f := fun φ => φ + 2 * Real.pi) (f' := fun _ => (1 : ℝ)) (g := h)
          (fun φ _ => by simpa using (hasDerivAt_id φ).add_const (2 * Real.pi))
          continuousOn_const hh_cont
        simp only [zero_add, mul_one, show Real.pi / 2 + 2 * Real.pi = 2 * Real.pi + Real.pi / 2 by ring] at hsub2
        have h2pi : ∀ φ : ℝ, h (φ + 2 * Real.pi) = h φ := by
          intro φ; rw [show φ + 2 * Real.pi = (φ + Real.pi) + Real.pi by ring, hh_per, hh_per]
        simp_rw [h2pi] at hsub2
        exact hsub2.symm
      linarith
    have h2h_le : 2 * ∫ φ in (0 : ℝ)..(2 * Real.pi), h φ ≤
        (1 / Real.sqrt 3) * (2 * Real.pi * (1 + γ ^ 2 / 8)) := by
      have hh_sh : Continuous (fun φ => h (φ + Real.pi / 2)) :=
        hh_cont.comp (continuous_id.add continuous_const)
      have hsum_h : 2 * ∫ φ in (0 : ℝ)..(2 * Real.pi), h φ =
          ∫ φ in (0 : ℝ)..(2 * Real.pi), (h φ + h (φ + Real.pi / 2)) := by
        rw [intervalIntegral.integral_add (hh_cont.intervalIntegrable _ _)
          (hh_sh.intervalIntegrable _ _), hh_shift_int]
        ring
      have hrhs_int : ∫ φ in (0 : ℝ)..(2 * Real.pi),
          (1 / Real.sqrt 3) * (1 + (γ / 2 * Real.cos (2 * φ)) ^ 2) =
          (1 / Real.sqrt 3) * (2 * Real.pi * (1 + γ ^ 2 / 8)) := by
        rw [intervalIntegral.integral_const_mul,
          intervalIntegral.integral_add intervalIntegrable_const
            (Continuous.intervalIntegrable (by fun_prop) _ _),
          intervalIntegral.integral_const, smul_eq_mul]
        have hcos2 : ∫ φ in (0 : ℝ)..(2 * Real.pi), (Real.cos (2 * φ)) ^ 2 = Real.pi := by
          have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
            (f := fun φ => φ / 2 + Real.sin (4 * φ) / 8) (f' := fun φ => (Real.cos (2 * φ)) ^ 2)
            (a := 0) (b := 2 * Real.pi)
            (fun φ _ => by
              have h1 : HasDerivAt (fun x : ℝ => x / 2) (1 / 2) φ := by
                simpa using (hasDerivAt_id φ).div_const (2 : ℝ)
              have h2 := ((Real.hasDerivAt_sin (4 * φ)).comp φ
                (by simpa using (hasDerivAt_id φ).const_mul (4 : ℝ))).div_const 8
              refine (h1.add h2).congr_deriv ?_
              have hc : Real.cos (4 * φ) = 2 * (Real.cos (2 * φ)) ^ 2 - 1 := by
                rw [show 4 * φ = 2 * (2 * φ) by ring, Real.cos_two_mul]
              rw [hc]; ring)
            (Continuous.intervalIntegrable (by fun_prop) _ _)
          have hs : Real.sin (4 * (2 * Real.pi)) = 0 := by
            rw [show 4 * (2 * Real.pi) = (8 : ℕ) * Real.pi by ring]; exact Real.sin_nat_mul_pi 8
          rw [hftc, hs]; simp
        have hrew : (fun φ => (γ / 2 * Real.cos (2 * φ)) ^ 2) =
            fun φ => (γ ^ 2 / 4) * (Real.cos (2 * φ)) ^ 2 := by funext φ; ring
        rw [hrew, intervalIntegral.integral_const_mul, hcos2]; ring
      rw [hsum_h, ← hrhs_int]
      refine intervalIntegral.integral_mono_on (le_of_lt Real.two_pi_pos)
        ((m37_cont_add hh_cont hh_sh).intervalIntegrable _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _) fun φ _ => ?_
      set u := γ / 2 * Real.cos (2 * φ)
      have hu_bd : |u| ≤ 1 / 2 := by
        dsimp only [u]
        rw [abs_mul, abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 2)]
        have hcos := Real.abs_cos_le_one (2 * φ)
        nlinarith [abs_nonneg γ, abs_nonneg (Real.cos (2 * φ))]
      have ht1 : t φ = 1 / 2 + u := by dsimp only [t, u]; ring
      have ht2 : t (φ + Real.pi / 2) = 1 / 2 - u := by
        dsimp only [t, u]
        rw [show 2 * (φ + Real.pi / 2) = 2 * φ + Real.pi by ring, Real.cos_add_pi]; ring
      have h1 : h φ = (1 / 2 + u) * Real.sqrt ((1 / 2 + u) / (3 / 2 + u)) := by
        dsimp only [h]; rw [ht1]; congr 2; ring
      have h2 : h (φ + Real.pi / 2) = (1 / 2 - u) * Real.sqrt ((1 / 2 - u) / (3 / 2 - u)) := by
        dsimp only [h]; rw [ht2]; congr 2; ring
      rw [h1, h2]
      exact m37_sphL1_sym_ineq hu_bd
    -- Finish: b * (8/3) * ∫ h ≤ b * (8/3) * (π/√3) * (1 + γ²/8) ≤ (8π √2)/9
    have hb_fac : b * (1 + γ ^ 2 / 8) ≤ Real.sqrt (2 / 3 : ℝ) := by
      have hsq_le : (b * (1 + γ ^ 2 / 8)) ^ 2 ≤ (2 / 3 : ℝ) := by
        have hγ2_le1 : γ ^ 2 ≤ 1 := by nlinarith only [abs_le.mp hγ_abs]
        have h3le : 3 * (1 + γ ^ 2 / 8) ^ 2 ≤ 3 + γ ^ 2 := by nlinarith only [hγ2_le1, sq_nonneg γ]
        have hmul : 3 * (b * (1 + γ ^ 2 / 8)) ^ 2 ≤ 2 := by
          calc 3 * (b * (1 + γ ^ 2 / 8)) ^ 2 = b ^ 2 * (3 * (1 + γ ^ 2 / 8) ^ 2) := by ring
            _ ≤ b ^ 2 * (3 + γ ^ 2) := mul_le_mul_of_nonneg_left h3le (sq_nonneg b)
            _ = 2 := hγ2
        linarith only [hmul]
      have hnn : 0 ≤ b * (1 + γ ^ 2 / 8) := by positivity
      have hsq2 : (b * (1 + γ ^ 2 / 8)) ^ 2 ≤ (Real.sqrt (2 / 3 : ℝ)) ^ 2 := by
        rw [Real.sq_sqrt (by norm_num)]; exact hsq_le
      nlinarith only [hnn, hsq2, Real.sqrt_nonneg (2 / 3 : ℝ)]
    have hstep1 : b * ((8 / 3 : ℝ) * ∫ φ in (0 : ℝ)..(2 * Real.pi), h φ) ≤
        (8 * Real.pi / (3 * Real.sqrt 3)) * (b * (1 + γ ^ 2 / 8)) := by
      have hmul := mul_le_mul_of_nonneg_left h2h_le (by positivity : (0 : ℝ) ≤ b * (4 / 3))
      have heqL : b * (4 / 3 : ℝ) * (2 * ∫ φ in (0 : ℝ)..(2 * Real.pi), h φ) =
          b * ((8 / 3 : ℝ) * ∫ φ in (0 : ℝ)..(2 * Real.pi), h φ) := by ring
      have heqR : b * (4 / 3 : ℝ) * ((1 / Real.sqrt 3) * (2 * Real.pi * (1 + γ ^ 2 / 8))) =
          (8 * Real.pi / (3 * Real.sqrt 3)) * (b * (1 + γ ^ 2 / 8)) := by ring
      linarith only [hmul, heqL, heqR]
    have hstep2 : (8 * Real.pi / (3 * Real.sqrt 3)) * Real.sqrt (2 / 3 : ℝ) =
        8 * Real.pi * Real.sqrt 2 / 9 := by
      rw [Real.sqrt_div (by norm_num : (0 : ℝ) ≤ 2)]
      have hs3_sq : Real.sqrt 3 * Real.sqrt 3 = 3 := Real.mul_self_sqrt (by norm_num)
      calc (8 * Real.pi / (3 * Real.sqrt 3)) * (Real.sqrt 2 / Real.sqrt 3)
          = (8 * Real.pi * Real.sqrt 2) / (3 * (Real.sqrt 3 * Real.sqrt 3)) := by ring
        _ = (8 * Real.pi * Real.sqrt 2) / (3 * 3) := by rw [hs3_sq]
        _ = 8 * Real.pi * Real.sqrt 2 / 9 := by ring
    have hcoef_nn : 0 ≤ 8 * Real.pi / (3 * Real.sqrt 3) := by positivity
    calc b * ((8 / 3 : ℝ) * ∫ φ in (0 : ℝ)..(2 * Real.pi), h φ)
        ≤ (8 * Real.pi / (3 * Real.sqrt 3)) * (b * (1 + γ ^ 2 / 8)) := hstep1
      _ ≤ (8 * Real.pi / (3 * Real.sqrt 3)) * Real.sqrt (2 / 3 : ℝ) :=
          mul_le_mul_of_nonneg_left hb_fac hcoef_nn
      _ = 8 * Real.pi * Real.sqrt 2 / 9 := hstep2

-- Global spherical L¹ optimality for ALL traceless unit-norm diagonal 3×3 matrices
private lemma m37_unitSphereInt_diag_abs_le {l0 l1 l2 : ℝ}
    (hTr : l0 + l1 + l2 = 0) (hNorm : l0 ^ 2 + l1 ^ 2 + l2 ^ 2 = 1) :
    unitSphereInt (fun n => |quadForm n (Matrix.diagonal ![l0, l1, l2])|) ≤
      8 * Real.pi * Real.sqrt 2 / 9 := by
  -- Reduce arbitrary (l0, l1, l2) to m37_unitSphereInt_diag_abs_canon via negation and coordinate swaps
  have hquad_diag : ∀ (c0 c1 c2 : ℝ) (n : Vec3),
      quadForm n (Matrix.diagonal ![c0, c1, c2]) = c0 * n 0 ^ 2 + c1 * n 1 ^ 2 + c2 * n 2 ^ 2 := by
    intro c0 c1 c2 n
    simp only [quadForm, Matrix.diagonal, Matrix.of_apply, Fin.sum_univ_three, Fin.isValue,
      Fin.reduceEq, ↓reduceIte, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons]
    ring
  simp_rw [hquad_diag]
  have hperm_neg : ∀ (c0 c1 c2 : ℝ),
      unitSphereInt (fun n => |c0 * n 0 ^ 2 + c1 * n 1 ^ 2 + c2 * n 2 ^ 2|) =
      unitSphereInt (fun n => |(-c0) * n 0 ^ 2 + (-c1) * n 1 ^ 2 + (-c2) * n 2 ^ 2|) := by
    intro c0 c1 c2; congr 1; funext n
    rw [← abs_neg]; congr 1; ring
  have hperm02 : ∀ (c0 c1 c2 : ℝ),
      unitSphereInt (fun n => |c0 * n 0 ^ 2 + c1 * n 1 ^ 2 + c2 * n 2 ^ 2|) =
      unitSphereInt (fun n => |c2 * n 0 ^ 2 + c1 * n 1 ^ 2 + c0 * n 2 ^ 2|) := by
    intro c0 c1 c2
    have h := m37_unitSphereInt_swap02 (G := fun x y z => |c2 * x + c1 * y + c0 * z|)
      (by fun_prop) (fun _ _ _ => abs_nonneg _)
    convert h using 1
    congr 1; funext n; congr 1; ring
  have hperm12 : ∀ (c0 c1 c2 : ℝ),
      unitSphereInt (fun n => |c0 * n 0 ^ 2 + c1 * n 1 ^ 2 + c2 * n 2 ^ 2|) =
      unitSphereInt (fun n => |c0 * n 0 ^ 2 + c2 * n 1 ^ 2 + c1 * n 2 ^ 2|) := by
    intro c0 c1 c2
    have h1 := m37_unitSphereInt_swap01 (G := fun x y z => |c1 * x + c0 * y + c2 * z|) (by fun_prop)
    have h2 := hperm02 c1 c0 c2
    have h3 := m37_unitSphereInt_swap01 (G := fun x y z => |c0 * x + c2 * y + c1 * z|) (by fun_prop)
    calc unitSphereInt (fun n => |c0 * n 0 ^ 2 + c1 * n 1 ^ 2 + c2 * n 2 ^ 2|)
        = unitSphereInt (fun n => |c1 * n 1 ^ 2 + c0 * n 0 ^ 2 + c2 * n 2 ^ 2|) := by
            congr 1; funext n; congr 1; ring
      _ = unitSphereInt (fun n => |c1 * n 0 ^ 2 + c0 * n 1 ^ 2 + c2 * n 2 ^ 2|) := h1
      _ = unitSphereInt (fun n => |c2 * n 0 ^ 2 + c0 * n 1 ^ 2 + c1 * n 2 ^ 2|) := h2
      _ = unitSphereInt (fun n => |c0 * n 1 ^ 2 + c2 * n 0 ^ 2 + c1 * n 2 ^ 2|) := by
            congr 1; funext n; congr 1; ring
      _ = unitSphereInt (fun n => |c0 * n 0 ^ 2 + c2 * n 1 ^ 2 + c1 * n 2 ^ 2|) := h3
  -- Case split on signs of l0, l1, l2 (since l0 + l1 + l2 = 0 and l0² + l1² + l2² = 1)
  have happly : ∀ (a d c : ℝ), 0 ≤ a → 0 ≤ d → c < 0 → a + d + c = 0 → a ^ 2 + d ^ 2 + c ^ 2 = 1 →
      unitSphereInt (fun n => |a * n 0 ^ 2 + d * n 1 ^ 2 + c * n 2 ^ 2|) ≤
        8 * Real.pi * Real.sqrt 2 / 9 := by
    intro a d c ha hd hc htr hn
    have heq : (fun n : Vec3 => |a * n 0 ^ 2 + d * n 1 ^ 2 + c * n 2 ^ 2|) =
        fun n => |a * n 0 ^ 2 + d * n 1 ^ 2 - (-c) * n 2 ^ 2| := by funext n; congr 1; ring
    rw [heq]
    exact m37_unitSphereInt_diag_abs_canon ha hd (by linarith) (by linarith) (by nlinarith)
  rcases le_or_gt 0 l0 with h0 | h0 <;> rcases le_or_gt 0 l1 with h1 | h1 <;> rcases le_or_gt 0 l2 with h2 | h2
  · exfalso; nlinarith
  · exact happly l0 l1 l2 h0 h1 h2 hTr hNorm
  · rw [hperm12]; exact happly l0 l2 l1 h0 h2 h1 (by linarith) (by nlinarith)
  · rw [hperm_neg, hperm02]
    exact happly (-l2) (-l1) (-l0) (by linarith) (by linarith) (by linarith) (by linarith) (by nlinarith)
  · rw [hperm02]; exact happly l2 l1 l0 h2 h1 h0 (by linarith) (by nlinarith)
  · rw [hperm_neg, hperm12]
    exact happly (-l0) (-l2) (-l1) (by linarith) (by linarith) (by linarith) (by linarith) (by nlinarith)
  · rw [hperm_neg]
    exact happly (-l0) (-l1) (-l2) (by linarith) (by linarith) (by linarith) (by linarith) (by nlinarith)
  · exfalso; nlinarith

-- Signed diagonal pairing bound for annularTideOfQ2
private lemma m37_annularTide_diag_pair_le {r M0 : ℝ} {q2 : Vec3 → ℝ}
    (hr : 0 < r) (hM0 : 0 ≤ M0) (hq2 : Continuous q2)
    (hbd : ∀ y : Vec3, r ^ 2 ≤ vecSqNorm y → vecSqNorm y ≤ (2 * r) ^ 2 → |q2 y| ≤ M0)
    {l0 l1 l2 : ℝ} (hTr : l0 + l1 + l2 = 0) (hNorm : l0 ^ 2 + l1 ^ 2 + l2 ^ 2 = 1) :
    |hsInner (Matrix.diagonal ![l0, l1, l2]) (annularTideOfQ2 r q2)| ≤
      (2 * Real.sqrt 2 * Real.log 2 / 3) * M0 := by
    have hlog := m37_log2_bounds
    set B : Mat3 := Matrix.diagonal ![l0, l1, l2]
    have hK_cont : ∀ i : Fin 3, ContinuousOn
        (fun p : (ℝ × ℝ) × ℝ => newtonQuadKernel (sphPoint p.1.1 p.1.2 p.2) i i *
          q2 (sphPoint p.1.1 p.1.2 p.2))
        ((Set.Icc r (2 * r) ×ˢ Set.Icc (-1 : ℝ) 1) ×ˢ Set.Icc (0 : ℝ) (2 * Real.pi)) := by
      intro i
      have hmap : Continuous (fun p : (ℝ × ℝ) × ℝ => sphPoint p.1.1 p.1.2 p.2) := by
        refine continuous_pi fun k => ?_
        fin_cases k
        · change Continuous (fun p : (ℝ × ℝ) × ℝ => p.1.1 * Real.sqrt (1 - p.1.2 ^ 2) * Real.cos p.2); fun_prop
        · change Continuous (fun p : (ℝ × ℝ) × ℝ => p.1.1 * Real.sqrt (1 - p.1.2 ^ 2) * Real.sin p.2); fun_prop
        · change Continuous (fun p : (ℝ × ℝ) × ℝ => p.1.1 * p.1.2); fun_prop
      have hnum : Continuous (fun p : (ℝ × ℝ) × ℝ =>
          3 * (sphPoint p.1.1 p.1.2 p.2 i) ^ 2 - vecSqNorm (sphPoint p.1.1 p.1.2 p.2)) := by
        have hsq : Continuous (fun p : (ℝ × ℝ) × ℝ => vecSqNorm (sphPoint p.1.1 p.1.2 p.2)) := by
          have : (fun p : (ℝ × ℝ) × ℝ => vecSqNorm (sphPoint p.1.1 p.1.2 p.2)) =
              fun p => (sphPoint p.1.1 p.1.2 p.2 0) ^ 2 + (sphPoint p.1.1 p.1.2 p.2 1) ^ 2 +
                (sphPoint p.1.1 p.1.2 p.2 2) ^ 2 := by funext p; exact m37_vecSqNorm_expand _
          rw [this]; fun_prop
        have hi : Continuous (fun p : (ℝ × ℝ) × ℝ => sphPoint p.1.1 p.1.2 p.2 i) :=
          (continuous_apply i).comp hmap
        fun_prop
      have hden : Continuous (fun p : (ℝ × ℝ) × ℝ =>
          4 * Real.pi * (Real.sqrt (vecSqNorm (sphPoint p.1.1 p.1.2 p.2))) ^ 5) := by
        have hsq : Continuous (fun p : (ℝ × ℝ) × ℝ => vecSqNorm (sphPoint p.1.1 p.1.2 p.2)) := by
          have : (fun p : (ℝ × ℝ) × ℝ => vecSqNorm (sphPoint p.1.1 p.1.2 p.2)) =
              fun p => (sphPoint p.1.1 p.1.2 p.2 0) ^ 2 + (sphPoint p.1.1 p.1.2 p.2 1) ^ 2 +
                (sphPoint p.1.1 p.1.2 p.2 2) ^ 2 := by funext p; exact m37_vecSqNorm_expand _
          rw [this]; fun_prop
        fun_prop
      have hden_ne : ∀ p ∈ ((Set.Icc r (2 * r) ×ˢ Set.Icc (-1 : ℝ) 1) ×ˢ Set.Icc (0 : ℝ) (2 * Real.pi)),
          4 * Real.pi * (Real.sqrt (vecSqNorm (sphPoint p.1.1 p.1.2 p.2))) ^ 5 ≠ 0 := by
        intro p hp
        have hμ : p.1.2 ∈ Set.uIcc (-1 : ℝ) 1 := by
          simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hp.1.2
        rw [m37_sphPoint_sqNorm p.1.1 hμ p.2, Real.sqrt_sq (by linarith [hp.1.1.1])]
        have hρpos : 0 < p.1.1 := lt_of_lt_of_le hr hp.1.1.1
        positivity
      have hK_eq : (fun p : (ℝ × ℝ) × ℝ => newtonQuadKernel (sphPoint p.1.1 p.1.2 p.2) i i) =
          fun p => (3 * (sphPoint p.1.1 p.1.2 p.2 i) ^ 2 - vecSqNorm (sphPoint p.1.1 p.1.2 p.2)) /
            (4 * Real.pi * (Real.sqrt (vecSqNorm (sphPoint p.1.1 p.1.2 p.2))) ^ 5) := by
        funext p; simp only [newtonQuadKernel, Matrix.of_apply, ↓reduceIte, mul_one]; ring
      rw [show (fun p : (ℝ × ℝ) × ℝ => newtonQuadKernel (sphPoint p.1.1 p.1.2 p.2) i i *
          q2 (sphPoint p.1.1 p.1.2 p.2)) =
        fun p => ((3 * (sphPoint p.1.1 p.1.2 p.2 i) ^ 2 - vecSqNorm (sphPoint p.1.1 p.1.2 p.2)) /
          (4 * Real.pi * (Real.sqrt (vecSqNorm (sphPoint p.1.1 p.1.2 p.2))) ^ 5)) *
          q2 (sphPoint p.1.1 p.1.2 p.2) by funext p; rw [congr_fun hK_eq p]]
      exact (hnum.continuousOn.div hden.continuousOn hden_ne).mul (hq2.comp hmap).continuousOn
    have hhs_eq : hsInner B (annularTideOfQ2 r q2) =
        annularScalarInt3D r (fun y =>
          -(l0 * (newtonQuadKernel y 0 0 * q2 y) +
            (l1 * (newtonQuadKernel y 1 1 * q2 y) + l2 * (newtonQuadKernel y 2 2 * q2 y)))) := by
      have hneg_pull : ∀ (f : Vec3 → ℝ), annularScalarInt3D r (fun y => -(f y)) = -annularScalarInt3D r f := by
        intro f
        have := m37_annularScalarInt3D_const_mul r (-1) f
        simpa using this
      rw [hneg_pull,
        m37_annularScalarInt3D_add (le_of_lt hr)
          (m37_contOn_const_mul l0 (hK_cont 0))
          (m37_contOn_add (m37_contOn_const_mul l1 (hK_cont 1)) (m37_contOn_const_mul l2 (hK_cont 2))),
        m37_annularScalarInt3D_add (le_of_lt hr)
          (m37_contOn_const_mul l1 (hK_cont 1)) (m37_contOn_const_mul l2 (hK_cont 2)),
        m37_annularScalarInt3D_const_mul, m37_annularScalarInt3D_const_mul, m37_annularScalarInt3D_const_mul]
      rw [m37_hsInner_expand]
      simp only [B, annularTideOfQ2, Matrix.diagonal, Matrix.of_apply, Fin.isValue, Fin.reduceEq,
        ↓reduceIte, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons, zero_mul, add_zero]
      change _ = -(l0 * shellInt3D r (2 * r) (fun y => newtonQuadKernel y 0 0 * q2 y) +
        (l1 * shellInt3D r (2 * r) (fun y => newtonQuadKernel y 1 1 * q2 y) +
          l2 * shellInt3D r (2 * r) (fun y => newtonQuadKernel y 2 2 * q2 y)))
      ring
    -- Evaluate integrand in spherical coordinates: ρ² * (-∑ l_i K_{ii}(ρ n) q2(ρ n)) = -(3/(4π)) ρ⁻¹ (nᵀ B n) q2(ρ n)
    have hint_eq : hsInner B (annularTideOfQ2 r q2) =
        -(3 / (4 * Real.pi)) * ∫ ρ in r..(2 * r), ρ⁻¹ *
          ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
            quadForm (sphUnitVec μ φ) B * q2 (sphPoint ρ μ φ) := by
      rw [hhs_eq, m37_annularScalarInt3D_eq_shell]
      unfold shellInt3D
      rw [← intervalIntegral.integral_const_mul]
      refine intervalIntegral.integral_congr fun ρ hρ => ?_
      have hρ' : r ≤ ρ ∧ ρ ≤ 2 * r := by simpa [Set.uIcc_of_le (by linarith : r ≤ 2 * r)] using hρ
      have hρpos : 0 < ρ := lt_of_lt_of_le hr hρ'.1
      have hρne : ρ ≠ 0 := ne_of_gt hρpos
      have hpi_ne : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
      rw [← intervalIntegral.integral_const_mul, ← intervalIntegral.integral_const_mul]
      refine intervalIntegral.integral_congr fun μ hμ => ?_
      rw [← intervalIntegral.integral_const_mul, ← intervalIntegral.integral_const_mul]
      refine intervalIntegral.integral_congr fun φ _ => ?_
      have hsq : vecSqNorm (sphPoint ρ μ φ) = ρ ^ 2 := m37_sphPoint_sqNorm ρ hμ φ
      have hcoord : sphPoint ρ μ φ 0 = ρ * sphUnitVec μ φ 0 ∧
          sphPoint ρ μ φ 1 = ρ * sphUnitVec μ φ 1 ∧
          sphPoint ρ μ φ 2 = ρ * sphUnitVec μ φ 2 := by
        simp [sphPoint, sphUnitVec]; exact ⟨by ring, by ring⟩
      simp only [newtonQuadKernel, quadForm, B, Matrix.diagonal, Matrix.of_apply, Fin.sum_univ_three,
        Fin.isValue, Fin.reduceEq, ↓reduceIte, mul_one, hsq, Real.sqrt_sq (le_of_lt hρpos),
        hcoord.1, hcoord.2.1, hcoord.2.2,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons]
      field_simp [hρne, hpi_ne]
      linear_combination q2 (sphPoint ρ μ φ) * hTr
    rw [hint_eq, abs_mul, abs_neg, abs_of_pos (by positivity : 0 < 3 / (4 * Real.pi))]
    -- Bound |∫ ρ in r..(2r), ρ⁻¹ ∫_{S²} (nᵀ B n) q2| ≤ ln 2 * M0 * unitSphereInt |nᵀ B n|
    have hcont_inner : ContinuousOn (fun p : (ℝ × ℝ) × ℝ =>
        quadForm (sphUnitVec p.1.2 p.2) B * q2 (sphPoint p.1.1 p.1.2 p.2))
        ((Set.Icc r (2 * r) ×ˢ Set.Icc (-1 : ℝ) 1) ×ˢ Set.Icc (0 : ℝ) (2 * Real.pi)) := by
      have h1 : Continuous (fun p : (ℝ × ℝ) × ℝ => quadForm (sphUnitVec p.1.2 p.2) B) :=
        (m37_cont_quadForm B).comp (m37_cont_sphUnitVec.comp
          (by fun_prop : Continuous fun p : (ℝ × ℝ) × ℝ => (p.1.2, p.2)))
      have h2 := m37_cont_sph_ann_of_cont (r := r) hq2
      exact h1.continuousOn.mul h2
    have hcont_μ := m37_contOn_intervalIntegral_prod
      (F := fun p φ => quadForm (sphUnitVec p.2 φ) B * q2 (sphPoint p.1 p.2 φ))
      (by linarith : r ≤ 2 * r) (by norm_num : (-1 : ℝ) ≤ 1)
      (le_of_lt Real.two_pi_pos) hcont_inner
    have hcont_ρ := m37_contOn_intervalIntegral
      (F := fun ρ μ => ∫ φ in (0 : ℝ)..(2 * Real.pi),
        quadForm (sphUnitVec μ φ) B * q2 (sphPoint ρ μ φ))
      (by linarith : r ≤ 2 * r) (by norm_num : (-1 : ℝ) ≤ 1) hcont_μ
    have hρ_inv_cont : ContinuousOn (fun ρ : ℝ => ρ⁻¹) (Set.Icc r (2 * r)) :=
      continuousOn_inv₀.mono fun ρ hρ => ne_of_gt (lt_of_lt_of_le hr hρ.1)
    have h_abs_ρ := intervalIntegral.abs_integral_le_integral_abs
      (μ := MeasureTheory.volume) (a := r) (b := 2 * r) (by linarith)
      (f := fun ρ => ρ⁻¹ * ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
        quadForm (sphUnitVec μ φ) B * q2 (sphPoint ρ μ φ))
    have h_mono_ρ : (∫ ρ in r..(2 * r), |ρ⁻¹ * ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
        quadForm (sphUnitVec μ φ) B * q2 (sphPoint ρ μ φ)|) ≤
        ∫ ρ in r..(2 * r), ρ⁻¹ * (M0 * unitSphereInt (fun n => |quadForm n B|)) := by
      refine intervalIntegral.integral_mono_on (by linarith)
        (((hρ_inv_cont.mul hcont_ρ).abs).intervalIntegrable_of_Icc (by linarith))
        ((hρ_inv_cont.mul continuousOn_const).intervalIntegrable_of_Icc (by linarith)) fun ρ hρ => ?_
      have hρpos : 0 < ρ := lt_of_lt_of_le hr hρ.1
      rw [abs_mul, abs_of_pos (inv_pos.mpr hρpos)]
      refine mul_le_mul_of_nonneg_left ?_ (inv_nonneg.mpr (le_of_lt hρpos))
      have h1 := intervalIntegral.abs_integral_le_integral_abs
        (μ := MeasureTheory.volume) (a := (-1 : ℝ)) (b := 1) (by norm_num)
        (f := fun μ => ∫ φ in (0 : ℝ)..(2 * Real.pi), quadForm (sphUnitVec μ φ) B * q2 (sphPoint ρ μ φ))
      have h2 : (∫ μ in (-1 : ℝ)..1, |∫ φ in (0 : ℝ)..(2 * Real.pi),
          quadForm (sphUnitVec μ φ) B * q2 (sphPoint ρ μ φ)|) ≤
          M0 * unitSphereInt (fun n => |quadForm n B|) := by
        unfold unitSphereInt
        rw [← intervalIntegral.integral_const_mul]
        have hcont_absB : Continuous (fun μ : ℝ => ∫ φ in (0 : ℝ)..(2 * Real.pi),
            |quadForm (sphUnitVec μ φ) B|) :=
          intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
            (show Continuous (Function.uncurry fun μ φ : ℝ => |quadForm (sphUnitVec μ φ) B|) from
              ((m37_cont_quadForm B).abs).comp m37_cont_sphUnitVec) 0 (2 * Real.pi)
        refine intervalIntegral.integral_mono_on (by norm_num)
          (((hcont_μ.comp (continuous_const.prodMk continuous_id).continuousOn
            (fun μ hμ => ⟨hρ, hμ⟩)).abs).intervalIntegrable_of_Icc (by norm_num))
          ((continuous_const.mul hcont_absB).intervalIntegrable _ _) fun μ hμ => ?_
        have h3 := intervalIntegral.abs_integral_le_integral_abs
          (μ := MeasureTheory.volume) (a := (0 : ℝ)) (b := 2 * Real.pi)
          (le_of_lt Real.two_pi_pos)
          (f := fun φ => quadForm (sphUnitVec μ φ) B * q2 (sphPoint ρ μ φ))
        rw [← intervalIntegral.integral_const_mul]
        refine le_trans h3 (intervalIntegral.integral_mono_on (le_of_lt Real.two_pi_pos)
          (((hcont_inner.comp (by fun_prop : Continuous fun φ : ℝ => ((ρ, μ), φ)).continuousOn
            (fun φ hφ => ⟨⟨hρ, hμ⟩, hφ⟩)).abs).intervalIntegrable_of_Icc (le_of_lt Real.two_pi_pos))
          (Continuous.intervalIntegrable (continuous_const.mul
            (((m37_cont_quadForm B).abs).comp (m37_cont_sphUnitVec.comp
              (continuous_const.prodMk continuous_id)))) _ _) fun φ _ => ?_)
        rw [abs_mul]
        have hμ' : μ ∈ Set.uIcc (-1 : ℝ) 1 := by
          simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
        have hsq := m37_sphPoint_sqNorm ρ hμ' φ
        have hq_bd : |q2 (sphPoint ρ μ φ)| ≤ M0 :=
          hbd _ (by rw [hsq]; nlinarith [hρ.1]) (by rw [hsq]; nlinarith [hρ.2])
        nlinarith [abs_nonneg (quadForm (sphUnitVec μ φ) B)]
      exact le_trans h1 h2
    have hrhs_eval : ∫ ρ in r..(2 * r), ρ⁻¹ * (M0 * unitSphereInt (fun n => |quadForm n B|)) =
        Real.log 2 * (M0 * unitSphereInt (fun n => |quadForm n B|)) := by
      rw [intervalIntegral.integral_mul_const, m37_int_inv_r_2r hr]
    have hL1 := m37_unitSphereInt_diag_abs_le hTr hNorm
    have hlog_nn : 0 ≤ Real.log 2 := by linarith [hlog.1]
    have hstep : (3 / (4 * Real.pi)) * (Real.log 2 * (M0 * unitSphereInt (fun n => |quadForm n B|))) ≤
        (3 / (4 * Real.pi)) * (Real.log 2 * (M0 * (8 * Real.pi * Real.sqrt 2 / 9))) := by
      gcongr
    have hsimp : (3 / (4 * Real.pi)) * (Real.log 2 * (M0 * (8 * Real.pi * Real.sqrt 2 / 9))) =
        (2 * Real.sqrt 2 * Real.log 2 / 3) * M0 := by
      have hpi_ne : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
      field_simp [hpi_ne]; ring
    have hcomb := mul_le_mul_of_nonneg_left (le_trans h_abs_ρ h_mono_ρ)
      (by positivity : (0 : ℝ) ≤ 3 / (4 * Real.pi))
    rw [hrhs_eval] at hcomb
    linarith

-- annularTideOfQ2 is traceless
private lemma m37_annularTide_trace {r : ℝ} {q2 : Vec3 → ℝ} (hr : 0 < r) (hq2 : Continuous q2) :
    (annularTideOfQ2 r q2).trace = 0 := by
    have hK_cont : ∀ i : Fin 3, ContinuousOn
        (fun p : (ℝ × ℝ) × ℝ => newtonQuadKernel (sphPoint p.1.1 p.1.2 p.2) i i *
          q2 (sphPoint p.1.1 p.1.2 p.2))
        ((Set.Icc r (2 * r) ×ˢ Set.Icc (-1 : ℝ) 1) ×ˢ Set.Icc (0 : ℝ) (2 * Real.pi)) := by
      intro i
      have hmap : Continuous (fun p : (ℝ × ℝ) × ℝ => sphPoint p.1.1 p.1.2 p.2) := by
        refine continuous_pi fun k => ?_
        fin_cases k
        · change Continuous (fun p : (ℝ × ℝ) × ℝ => p.1.1 * Real.sqrt (1 - p.1.2 ^ 2) * Real.cos p.2); fun_prop
        · change Continuous (fun p : (ℝ × ℝ) × ℝ => p.1.1 * Real.sqrt (1 - p.1.2 ^ 2) * Real.sin p.2); fun_prop
        · change Continuous (fun p : (ℝ × ℝ) × ℝ => p.1.1 * p.1.2); fun_prop
      have hsq : Continuous (fun p : (ℝ × ℝ) × ℝ => vecSqNorm (sphPoint p.1.1 p.1.2 p.2)) := by
        have : (fun p : (ℝ × ℝ) × ℝ => vecSqNorm (sphPoint p.1.1 p.1.2 p.2)) =
            fun p => (sphPoint p.1.1 p.1.2 p.2 0) ^ 2 + (sphPoint p.1.1 p.1.2 p.2 1) ^ 2 +
              (sphPoint p.1.1 p.1.2 p.2 2) ^ 2 := by funext p; exact m37_vecSqNorm_expand _
        rw [this]; fun_prop
      have hi : Continuous (fun p : (ℝ × ℝ) × ℝ => sphPoint p.1.1 p.1.2 p.2 i) := (continuous_apply i).comp hmap
      have hden_ne : ∀ p ∈ ((Set.Icc r (2 * r) ×ˢ Set.Icc (-1 : ℝ) 1) ×ˢ Set.Icc (0 : ℝ) (2 * Real.pi)),
          4 * Real.pi * (Real.sqrt (vecSqNorm (sphPoint p.1.1 p.1.2 p.2))) ^ 5 ≠ 0 := by
        intro p hp
        have hμ : p.1.2 ∈ Set.uIcc (-1 : ℝ) 1 := by
          simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hp.1.2
        rw [m37_sphPoint_sqNorm p.1.1 hμ p.2, Real.sqrt_sq (by linarith [hp.1.1.1])]
        have hρpos : 0 < p.1.1 := lt_of_lt_of_le hr hp.1.1.1
        positivity
      have hK_eq : (fun p : (ℝ × ℝ) × ℝ => newtonQuadKernel (sphPoint p.1.1 p.1.2 p.2) i i *
          q2 (sphPoint p.1.1 p.1.2 p.2)) =
        fun p => ((3 * (sphPoint p.1.1 p.1.2 p.2 i) ^ 2 - vecSqNorm (sphPoint p.1.1 p.1.2 p.2)) /
          (4 * Real.pi * (Real.sqrt (vecSqNorm (sphPoint p.1.1 p.1.2 p.2))) ^ 5)) *
          q2 (sphPoint p.1.1 p.1.2 p.2) := by
        funext p; simp only [newtonQuadKernel, Matrix.of_apply, ↓reduceIte, mul_one]; ring
      rw [hK_eq]
      exact ((by fun_prop : Continuous fun p : (ℝ × ℝ) × ℝ =>
          3 * (sphPoint p.1.1 p.1.2 p.2 i) ^ 2 - vecSqNorm (sphPoint p.1.1 p.1.2 p.2)).continuousOn.div
        (by fun_prop : Continuous fun p : (ℝ × ℝ) × ℝ =>
          4 * Real.pi * (Real.sqrt (vecSqNorm (sphPoint p.1.1 p.1.2 p.2))) ^ 5).continuousOn hden_ne).mul
        (hq2.comp hmap).continuousOn
    rw [m37_trace_expand]
    simp only [annularTideOfQ2, Matrix.of_apply]
    change -(annularScalarInt3D r fun y => newtonQuadKernel y 0 0 * q2 y) +
      -(annularScalarInt3D r fun y => newtonQuadKernel y 1 1 * q2 y) +
      -(annularScalarInt3D r fun y => newtonQuadKernel y 2 2 * q2 y) = 0
    have hsum : annularScalarInt3D r (fun y => newtonQuadKernel y 0 0 * q2 y) +
        (annularScalarInt3D r (fun y => newtonQuadKernel y 1 1 * q2 y) +
          annularScalarInt3D r (fun y => newtonQuadKernel y 2 2 * q2 y)) = 0 := by
      rw [← m37_annularScalarInt3D_add (le_of_lt hr) (hK_cont 1) (hK_cont 2),
        ← m37_annularScalarInt3D_add (le_of_lt hr) (hK_cont 0) (m37_contOn_add (hK_cont 1) (hK_cont 2))]
      have h0 : (fun y : Vec3 => newtonQuadKernel y 0 0 * q2 y +
          (newtonQuadKernel y 1 1 * q2 y + newtonQuadKernel y 2 2 * q2 y)) = fun _ => (0 : ℝ) := by
        funext y
        simp only [newtonQuadKernel, Matrix.of_apply, ↓reduceIte, mul_one, m37_vecSqNorm_expand]
        ring
      rw [h0, m37_annularScalarInt3D_const]; ring
    linarith

-- Subtracting a constant c from q2 leaves annularTideOfQ2 invariant
private lemma m37_annularTide_shift {r : ℝ} (c : ℝ) {q2 : Vec3 → ℝ}
    (hr : 0 < r) (hq2 : Continuous q2) :
    annularTideOfQ2 r (fun y => q2 y - c) = annularTideOfQ2 r q2 := by
    ext a b
    simp only [annularTideOfQ2, Matrix.of_apply]
    congr 1
    change annularScalarInt3D r (fun y => newtonQuadKernel y a b * (q2 y - c)) =
      annularScalarInt3D r (fun y => newtonQuadKernel y a b * q2 y)
    have hmap : Continuous (fun p : (ℝ × ℝ) × ℝ => sphPoint p.1.1 p.1.2 p.2) := by
      refine continuous_pi fun k => ?_
      fin_cases k
      · change Continuous (fun p : (ℝ × ℝ) × ℝ => p.1.1 * Real.sqrt (1 - p.1.2 ^ 2) * Real.cos p.2); fun_prop
      · change Continuous (fun p : (ℝ × ℝ) × ℝ => p.1.1 * Real.sqrt (1 - p.1.2 ^ 2) * Real.sin p.2); fun_prop
      · change Continuous (fun p : (ℝ × ℝ) × ℝ => p.1.1 * p.1.2); fun_prop
    have hK_ab_cont : ContinuousOn
        (fun p : (ℝ × ℝ) × ℝ => newtonQuadKernel (sphPoint p.1.1 p.1.2 p.2) a b)
        ((Set.Icc r (2 * r) ×ˢ Set.Icc (-1 : ℝ) 1) ×ˢ Set.Icc (0 : ℝ) (2 * Real.pi)) := by
      have hsq : Continuous (fun p : (ℝ × ℝ) × ℝ => vecSqNorm (sphPoint p.1.1 p.1.2 p.2)) := by
        have : (fun p : (ℝ × ℝ) × ℝ => vecSqNorm (sphPoint p.1.1 p.1.2 p.2)) =
            fun p => (sphPoint p.1.1 p.1.2 p.2 0) ^ 2 + (sphPoint p.1.1 p.1.2 p.2 1) ^ 2 +
              (sphPoint p.1.1 p.1.2 p.2 2) ^ 2 := by funext p; exact m37_vecSqNorm_expand _
        rw [this]; fun_prop
      have ha : Continuous (fun p : (ℝ × ℝ) × ℝ => sphPoint p.1.1 p.1.2 p.2 a) := (continuous_apply a).comp hmap
      have hb : Continuous (fun p : (ℝ × ℝ) × ℝ => sphPoint p.1.1 p.1.2 p.2 b) := (continuous_apply b).comp hmap
      have hden_ne : ∀ p ∈ ((Set.Icc r (2 * r) ×ˢ Set.Icc (-1 : ℝ) 1) ×ˢ Set.Icc (0 : ℝ) (2 * Real.pi)),
          4 * Real.pi * (Real.sqrt (vecSqNorm (sphPoint p.1.1 p.1.2 p.2))) ^ 5 ≠ 0 := by
        intro p hp
        have hμ : p.1.2 ∈ Set.uIcc (-1 : ℝ) 1 := by
          simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hp.1.2
        rw [m37_sphPoint_sqNorm p.1.1 hμ p.2, Real.sqrt_sq (by linarith [hp.1.1.1])]
        have hρpos : 0 < p.1.1 := lt_of_lt_of_le hr hp.1.1.1
        positivity
      exact ((by fun_prop : Continuous fun p : (ℝ × ℝ) × ℝ =>
          3 * sphPoint p.1.1 p.1.2 p.2 a * sphPoint p.1.1 p.1.2 p.2 b -
            vecSqNorm (sphPoint p.1.1 p.1.2 p.2) * (if a = b then (1 : ℝ) else 0)).continuousOn.div
        (by fun_prop : Continuous fun p : (ℝ × ℝ) × ℝ =>
          4 * Real.pi * (Real.sqrt (vecSqNorm (sphPoint p.1.1 p.1.2 p.2))) ^ 5).continuousOn hden_ne)
    have hsplit : (fun y => newtonQuadKernel y a b * (q2 y - c)) =
        fun y => newtonQuadKernel y a b * q2 y + (-c) * newtonQuadKernel y a b := by funext y; ring
    rw [hsplit,
      m37_annularScalarInt3D_add (le_of_lt hr) (hK_ab_cont.mul (hq2.comp hmap).continuousOn)
        (m37_contOn_const_mul (-c) hK_ab_cont),
      m37_annularScalarInt3D_const_mul]
    have hK_zero : annularScalarInt3D r (fun y => newtonQuadKernel y a b) = 0 := by
      rw [m37_annularScalarInt3D_eq_shell]
      unfold shellInt3D
      have hρ_zero : ∀ ρ ∈ Set.uIcc r (2 * r),
          (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
            ρ ^ 2 * newtonQuadKernel (sphPoint ρ μ φ) a b) = 0 := by
        intro ρ hρ
        have hρ' : r ≤ ρ ∧ ρ ≤ 2 * r := by simpa [Set.uIcc_of_le (by linarith : r ≤ 2 * r)] using hρ
        have hρpos : 0 < ρ := lt_of_lt_of_le hr hρ'.1
        have hρne : ρ ≠ 0 := ne_of_gt hρpos
        have hpi_ne : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
        set Eab : Mat3 := Matrix.of fun i j => if i = a ∧ j = b then (1 : ℝ) else 0
        have hpt : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1, ∀ φ : ℝ,
            ρ ^ 2 * newtonQuadKernel (sphPoint ρ μ φ) a b =
            (1 / (4 * Real.pi * ρ)) * (3 * quadForm (sphUnitVec μ φ) Eab -
              (if a = b then (1 : ℝ) else 0)) := by
          intro μ hμ φ
          have hsq := m37_sphPoint_sqNorm ρ hμ φ
          have hcoord : ∀ k : Fin 3, sphPoint ρ μ φ k = ρ * sphUnitVec μ φ k := by
            intro k; fin_cases k <;> simp [sphPoint, sphUnitVec] <;> ring
          have hqE : quadForm (sphUnitVec μ φ) Eab = sphUnitVec μ φ a * sphUnitVec μ φ b := by
            simp only [quadForm, Eab, Matrix.of_apply]
            fin_cases a <;> fin_cases b <;> simp [Fin.sum_univ_three]
          simp only [newtonQuadKernel, Matrix.of_apply, hsq, Real.sqrt_sq (le_of_lt hρpos),
            hcoord a, hcoord b, hqE]
          field_simp [hρne, hpi_ne]
        have hcongr : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
            (∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * newtonQuadKernel (sphPoint ρ μ φ) a b) =
            (1 / (4 * Real.pi * ρ)) * ∫ φ in (0 : ℝ)..(2 * Real.pi),
              (3 * quadForm (sphUnitVec μ φ) Eab - (if a = b then (1 : ℝ) else 0)) := by
          intro μ hμ
          rw [← intervalIntegral.integral_const_mul]
          exact intervalIntegral.integral_congr fun φ _ => hpt μ hμ φ
        rw [intervalIntegral.integral_congr hcongr, intervalIntegral.integral_const_mul]
        have hsub_sph : (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
            (3 * quadForm (sphUnitVec μ φ) Eab - (if a = b then (1 : ℝ) else 0))) =
            3 * unitSphereInt (fun n => quadForm n Eab) -
            4 * Real.pi * (if a = b then (1 : ℝ) else 0) := by
          have hsub_pt : ∀ μ : ℝ, (∫ φ in (0 : ℝ)..(2 * Real.pi),
              (3 * quadForm (sphUnitVec μ φ) Eab - (if a = b then (1 : ℝ) else 0))) =
              3 * (∫ φ in (0 : ℝ)..(2 * Real.pi), quadForm (sphUnitVec μ φ) Eab) -
              2 * Real.pi * (if a = b then (1 : ℝ) else 0) := by
            intro μ
            have hc3 : Continuous (fun φ : ℝ => 3 * quadForm (sphUnitVec μ φ) Eab) :=
              m37_cont_const_mul 3 ((m37_cont_quadForm Eab).comp
                (m37_cont_sphUnitVec.comp (continuous_const.prodMk continuous_id)))
            rw [intervalIntegral.integral_sub (hc3.intervalIntegrable _ _) intervalIntegrable_const,
              intervalIntegral.integral_const_mul, intervalIntegral.integral_const, smul_eq_mul]
            ring
          simp_rw [hsub_pt]
          have hcont_q : Continuous (fun μ => ∫ φ in (0 : ℝ)..(2 * Real.pi), quadForm (sphUnitVec μ φ) Eab) :=
            intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
              (show Continuous (Function.uncurry fun μ φ => quadForm (sphUnitVec μ φ) Eab) from
                (m37_cont_quadForm Eab).comp m37_cont_sphUnitVec) 0 (2 * Real.pi)
          rw [intervalIntegral.integral_sub ((m37_cont_const_mul 3 hcont_q).intervalIntegrable _ _)
              intervalIntegrable_const,
            intervalIntegral.integral_const_mul, intervalIntegral.integral_const, smul_eq_mul]
          unfold unitSphereInt; ring
        rw [hsub_sph, m37_unitSphereInt_quadForm]
        have htrE : Eab.trace = if a = b then (1 : ℝ) else 0 := by
          fin_cases a <;> fin_cases b <;> simp [Eab, m37_trace_expand]
        rw [htrE]; ring
      rw [intervalIntegral.integral_congr hρ_zero, intervalIntegral.integral_zero]
    rw [hK_zero]; ring

-- Diagonal Frobenius bound from diagonal pairing bound
private lemma m37_annularTide_diag_frob_le {r C : ℝ} {q2 : Vec3 → ℝ}
    (hr : 0 < r) (hC : 0 ≤ C) (hq2 : Continuous q2)
    (hpair : ∀ l0 l1 l2 : ℝ, l0 + l1 + l2 = 0 → l0 ^ 2 + l1 ^ 2 + l2 ^ 2 = 1 →
      |hsInner (Matrix.diagonal ![l0, l1, l2]) (annularTideOfQ2 r q2)| ≤ C)
    (hdiag : ∀ i j : Fin 3, i ≠ j → annularTideOfQ2 r q2 i j = 0) :
    Real.sqrt (hsNormSq (annularTideOfQ2 r q2)) ≤ C := by
    set T := annularTideOfQ2 r q2
    by_cases hT0 : hsNormSq T = 0
    · rw [hT0, Real.sqrt_zero]; exact hC
    · have hTpos : 0 < hsNormSq T := lt_of_le_of_ne (hsNormSq_nonneg T) (Ne.symm hT0)
      set nT := Real.sqrt (hsNormSq T)
      have hnT_pos : 0 < nT := Real.sqrt_pos.mpr hTpos
      have hnT_ne : nT ≠ 0 := ne_of_gt hnT_pos
      have hhs_diag : hsNormSq T = T 0 0 ^ 2 + T 1 1 ^ 2 + T 2 2 ^ 2 := by
        rw [m37_hsNormSq_expand, hdiag 0 1 (by decide), hdiag 0 2 (by decide),
          hdiag 1 0 (by decide), hdiag 1 2 (by decide), hdiag 2 0 (by decide),
          hdiag 2 1 (by decide)]
        ring
      have htrT : T 0 0 + T 1 1 + T 2 2 = 0 := by
        simpa [m37_trace_expand] using m37_annularTide_trace hr hq2
      have htrB : T 0 0 / nT + T 1 1 / nT + T 2 2 / nT = 0 := by
        field_simp [hnT_ne]; rw [htrT]; ring
      have hnormB : (T 0 0 / nT) ^ 2 + (T 1 1 / nT) ^ 2 + (T 2 2 / nT) ^ 2 = 1 := by
        have hsq : nT ^ 2 = T 0 0 ^ 2 + T 1 1 ^ 2 + T 2 2 ^ 2 := by
          rw [← hhs_diag]; exact Real.sq_sqrt (le_of_lt hTpos)
        field_simp [hnT_ne]; linarith
      have hpair_T := hpair (T 0 0 / nT) (T 1 1 / nT) (T 2 2 / nT) htrB hnormB
      have hval : hsInner (Matrix.diagonal ![T 0 0 / nT, T 1 1 / nT, T 2 2 / nT]) T = nT := by
        rw [m37_hsInner_expand]
        simp only [Matrix.diagonal, Matrix.of_apply, Fin.isValue, Fin.reduceEq, ↓reduceIte,
          Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.head_cons, Matrix.tail_cons, zero_mul, add_zero]
        have hsq : nT ^ 2 = T 0 0 ^ 2 + T 1 1 ^ 2 + T 2 2 ^ 2 := by
          rw [← hhs_diag]; exact Real.sq_sqrt (le_of_lt hTpos)
        field_simp [hnT_ne]; linarith
      rw [hval, abs_of_pos hnT_pos] at hpair_T
      exact hpair_T

private lemma thm102_part_c :
    -- (c1) Exact elementary integrals & strict override ceiling separation (χ⁺ < 1 < χ^±)
    ((∫ μ in (-1 : ℝ)..1, |3 * μ ^ 2 - 1| = 8 / (3 * Real.sqrt 3)) ∧
      (∀ r : ℝ, 0 < r → ∫ ρ in r..(2 * r), ρ⁻¹ = Real.log 2) ∧
      ((56 / 81 : ℝ) ≤ Real.log 2 ∧ Real.log 2 ≤ 5 / 6) ∧
      (2 * Real.log 2 / Real.sqrt 3 < 1 ∧ 1 < 4 * Real.log 2 / Real.sqrt 3) ∧
      -- (c2) Global spherical L¹ optimality for ALL traceless unit-norm diagonal B
      --      with exact attainment at uniaxial B = (1/√6) diag(-1, -1, 2)
      (∀ l0 l1 l2 : ℝ, l0 + l1 + l2 = 0 → l0 ^ 2 + l1 ^ 2 + l2 ^ 2 = 1 →
        unitSphereInt (fun n => |quadForm n (Matrix.diagonal ![l0, l1, l2])|) ≤
          8 * Real.pi * Real.sqrt 2 / 9) ∧
      (unitSphereInt (fun n =>
          |quadForm n (Matrix.diagonal ![-(1 / Real.sqrt 6), -(1 / Real.sqrt 6), 2 / Real.sqrt 6])|) =
        8 * Real.pi * Real.sqrt 2 / 9) ∧
      -- (c3) Sharp BC-free L∞(A₀) annular tide ceilings (signed & nonnegative)
      (∀ (r M0 : ℝ) (q2 : Vec3 → ℝ), 0 < r → 0 ≤ M0 → Continuous q2 →
        (∀ y : Vec3, r ^ 2 ≤ vecSqNorm y → vecSqNorm y ≤ (2 * r) ^ 2 → |q2 y| ≤ M0) →
        (∀ l0 l1 l2 : ℝ, l0 + l1 + l2 = 0 → l0 ^ 2 + l1 ^ 2 + l2 ^ 2 = 1 →
          |hsInner (Matrix.diagonal ![l0, l1, l2]) (annularTideOfQ2 r q2)| ≤
            (2 * Real.sqrt 2 * Real.log 2 / 3) * M0) ∧
        ((∀ i j : Fin 3, i ≠ j → annularTideOfQ2 r q2 i j = 0) →
          Real.sqrt (hsNormSq (annularTideOfQ2 r q2)) ≤
            (2 * Real.sqrt 2 * Real.log 2 / 3) * M0)) ∧
      (∀ (r Mp : ℝ) (q2 : Vec3 → ℝ), 0 < r → 0 ≤ Mp → Continuous q2 →
        (∀ y : Vec3, r ^ 2 ≤ vecSqNorm y → vecSqNorm y ≤ (2 * r) ^ 2 → 0 ≤ q2 y ∧ q2 y ≤ Mp) →
        (∀ l0 l1 l2 : ℝ, l0 + l1 + l2 = 0 → l0 ^ 2 + l1 ^ 2 + l2 ^ 2 = 1 →
          |hsInner (Matrix.diagonal ![l0, l1, l2]) (annularTideOfQ2 r q2)| ≤
            (Real.sqrt 2 * Real.log 2 / 3) * Mp) ∧
        ((∀ i j : Fin 3, i ≠ j → annularTideOfQ2 r q2 i j = 0) →
          Real.sqrt (hsNormSq (annularTideOfQ2 r q2)) ≤
            (Real.sqrt 2 * Real.log 2 / 3) * Mp)) ∧
      -- (c4) Same-scale override ceilings (positive-Q χ⁺ ≤ 2 ln 2 / √3 < 1 vs sign-changing
      --      χ^± ≤ 4 ln 2 / √3 > 1) + explicit smooth sign-changing polynomial witness breaking > 1!
      (∀ (r Q0 ω3 : ℝ) (q2 : Vec3 → ℝ), 0 < r → 0 < Q0 → ω3 ≠ 0 → Continuous q2 →
        let ω : Vec3 := ![0, 0, ω3]
        ((∀ y : Vec3, r ^ 2 ≤ vecSqNorm y → vecSqNorm y ≤ (2 * r) ^ 2 → 0 ≤ q2 y ∧ q2 y ≤ 2 * Q0) →
          (-2 * quadForm ω (annularTideOfQ2 r q2)) / ((4 / 3 : ℝ) * Q0 * invW2 ω) ≤
            2 * Real.log 2 / Real.sqrt 3) ∧
        ((∀ y : Vec3, r ^ 2 ≤ vecSqNorm y → vecSqNorm y ≤ (2 * r) ^ 2 → |q2 y| ≤ 2 * Q0) →
          (-2 * quadForm ω (annularTideOfQ2 r q2)) / ((4 / 3 : ℝ) * Q0 * invW2 ω) ≤
            4 * Real.log 2 / Real.sqrt 3)) ∧
      (∀ (r Q0 ω3 : ℝ), 0 < r → 0 < Q0 → ω3 ≠ 0 →
        let ω : Vec3 := ![0, 0, ω3]
        let q2_w : Vec3 → ℝ := fun y =>
          2 * Q0 * (-1 + 4 * (y 2 ^ 2 / vecSqNorm y) - 2 * (y 2 ^ 2 / vecSqNorm y) ^ 2)
        (∀ y : Vec3, r ^ 2 ≤ vecSqNorm y → vecSqNorm y ≤ (2 * r) ^ 2 → |q2_w y| ≤ 2 * Q0) ∧
        (-2 * quadForm ω (annularTideOfQ2 r q2_w)) / ((4 / 3 : ℝ) * Q0 * invW2 ω) =
          (64 / 35 : ℝ) * Real.log 2 ∧
        1 < (-2 * quadForm ω (annularTideOfQ2 r q2_w)) / ((4 / 3 : ℝ) * Q0 * invW2 ω))) := by
  have hlog := m37_log2_bounds
  have hsep : 2 * Real.log 2 / Real.sqrt 3 < 1 ∧ 1 < 4 * Real.log 2 / Real.sqrt 3 := by
    have hs3_pos : 0 < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
    have hs3_sq : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
    constructor
    · rw [div_lt_one hs3_pos]
      have h1 : 2 * Real.log 2 ≤ 5 / 3 := by linarith only [hlog.2]
      have h2 : (5 / 3 : ℝ) < Real.sqrt 3 := by nlinarith only [hs3_sq, hs3_pos]
      linarith only [h1, h2]
    · rw [one_lt_div hs3_pos]
      have h1 : 2 < 4 * Real.log 2 := by linarith only [hlog.1]
      have h2 : Real.sqrt 3 < 2 := by nlinarith only [hs3_sq, hs3_pos]
      linarith only [h1, h2]
  have hdiag_pair : ∀ (r M0 : ℝ) (q2 : Vec3 → ℝ), 0 < r → 0 ≤ M0 → Continuous q2 →
      (∀ y : Vec3, r ^ 2 ≤ vecSqNorm y → vecSqNorm y ≤ (2 * r) ^ 2 → |q2 y| ≤ M0) →
      ∀ l0 l1 l2 : ℝ, l0 + l1 + l2 = 0 → l0 ^ 2 + l1 ^ 2 + l2 ^ 2 = 1 →
        |hsInner (Matrix.diagonal ![l0, l1, l2]) (annularTideOfQ2 r q2)| ≤
          (2 * Real.sqrt 2 * Real.log 2 / 3) * M0 :=
    fun _ _ _ hr hM0 hq2 hbd _ _ _ hTr hNorm => m37_annularTide_diag_pair_le hr hM0 hq2 hbd hTr hNorm
  have htide_tr : ∀ (r : ℝ) (q2 : Vec3 → ℝ), 0 < r → Continuous q2 →
      (annularTideOfQ2 r q2).trace = 0 :=
    fun _ _ hr hq2 => m37_annularTide_trace hr hq2
  have htide_shift : ∀ (r c : ℝ) (q2 : Vec3 → ℝ), 0 < r → Continuous q2 →
      annularTideOfQ2 r (fun y => q2 y - c) = annularTideOfQ2 r q2 :=
    fun _ c _ hr hq2 => m37_annularTide_shift c hr hq2
  have hdiag_frob : ∀ (r C : ℝ) (q2 : Vec3 → ℝ), 0 < r → 0 ≤ C → Continuous q2 →
      (∀ l0 l1 l2 : ℝ, l0 + l1 + l2 = 0 → l0 ^ 2 + l1 ^ 2 + l2 ^ 2 = 1 →
        |hsInner (Matrix.diagonal ![l0, l1, l2]) (annularTideOfQ2 r q2)| ≤ C) →
      (∀ i j : Fin 3, i ≠ j → annularTideOfQ2 r q2 i j = 0) →
      Real.sqrt (hsNormSq (annularTideOfQ2 r q2)) ≤ C :=
    fun _ _ _ hr hC hq2 hpair hdiag => m37_annularTide_diag_frob_le hr hC hq2 hpair hdiag
  refine ⟨m37_int_abs_3mu2_sub_1, fun r hr => m37_int_inv_r_2r hr, hlog, hsep,
    fun l0 l1 l2 htr hn => m37_unitSphereInt_diag_abs_le htr hn, ?_, ?_, ?_, ?_, ?_⟩
  · -- Exact attainment at uniaxial B = (1/√6) diag(-1, -1, 2)
    unfold unitSphereInt
    have hs6_pos : 0 < Real.sqrt 6 := Real.sqrt_pos.mpr (by norm_num)
    have hpt : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1, ∀ φ : ℝ,
        |quadForm (sphUnitVec μ φ)
          (Matrix.diagonal ![-(1 / Real.sqrt 6), -(1 / Real.sqrt 6), 2 / Real.sqrt 6])| =
        (1 / Real.sqrt 6) * |3 * μ ^ 2 - 1| := by
      intro μ hμ φ
      have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
      have hsq : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith)
      have hcs := Real.sin_sq_add_cos_sq φ
      simp only [quadForm, sphUnitVec, Matrix.diagonal, Matrix.of_apply, Fin.sum_univ_three,
        Fin.isValue, Fin.reduceEq, ↓reduceIte, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add]
      have hrew : (Real.sqrt (1 - μ ^ 2) * Real.cos φ) * -(1 / Real.sqrt 6) *
            (Real.sqrt (1 - μ ^ 2) * Real.cos φ) +
          (Real.sqrt (1 - μ ^ 2) * Real.sin φ) * -(1 / Real.sqrt 6) *
            (Real.sqrt (1 - μ ^ 2) * Real.sin φ) +
          μ * (2 / Real.sqrt 6) * μ = (1 / Real.sqrt 6) * (3 * μ ^ 2 - 1) := by
        calc (Real.sqrt (1 - μ ^ 2) * Real.cos φ) * -(1 / Real.sqrt 6) *
              (Real.sqrt (1 - μ ^ 2) * Real.cos φ) +
            (Real.sqrt (1 - μ ^ 2) * Real.sin φ) * -(1 / Real.sqrt 6) *
              (Real.sqrt (1 - μ ^ 2) * Real.sin φ) +
            μ * (2 / Real.sqrt 6) * μ
            = (1 / Real.sqrt 6) * (2 * μ ^ 2 - Real.sqrt (1 - μ ^ 2) ^ 2 *
                (Real.sin φ ^ 2 + Real.cos φ ^ 2)) := by ring
          _ = (1 / Real.sqrt 6) * (2 * μ ^ 2 - (1 - μ ^ 2) * 1) := by rw [hsq, hcs]
          _ = (1 / Real.sqrt 6) * (3 * μ ^ 2 - 1) := by ring
      rw [hrew, abs_mul, abs_of_pos (by positivity : 0 < 1 / Real.sqrt 6)]
    have hcongr : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
        (∫ φ in (0 : ℝ)..(2 * Real.pi),
          |quadForm (sphUnitVec μ φ)
            (Matrix.diagonal ![-(1 / Real.sqrt 6), -(1 / Real.sqrt 6), 2 / Real.sqrt 6])|) =
        (2 * Real.pi / Real.sqrt 6) * |3 * μ ^ 2 - 1| := by
      intro μ hμ
      rw [intervalIntegral.integral_congr (fun φ _ => hpt μ hμ φ), intervalIntegral.integral_const,
        smul_eq_mul]; ring
    rw [intervalIntegral.integral_congr hcongr, intervalIntegral.integral_const_mul,
      m37_int_abs_3mu2_sub_1]
    have hmul : Real.sqrt 6 * Real.sqrt 3 = 3 * Real.sqrt 2 := by
      rw [← Real.sqrt_mul (by norm_num), show (6 : ℝ) * 3 = 3 ^ 2 * 2 by norm_num,
        Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]
    have hs2_sq : Real.sqrt 2 * Real.sqrt 2 = 2 := Real.mul_self_sqrt (by norm_num)
    have hs2_ne : Real.sqrt 2 ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr (by norm_num))
    calc (2 * Real.pi / Real.sqrt 6) * (8 / (3 * Real.sqrt 3))
        = (16 * Real.pi) / (3 * (Real.sqrt 6 * Real.sqrt 3)) := by ring
      _ = (16 * Real.pi) / (3 * (3 * Real.sqrt 2)) := by rw [hmul]
      _ = (8 * Real.pi * (Real.sqrt 2 * Real.sqrt 2)) / (9 * Real.sqrt 2) := by rw [hs2_sq]; ring
      _ = 8 * Real.pi * Real.sqrt 2 / 9 := by field_simp [hs2_ne]
  · -- (c3a) Signed L∞(A₀) ceiling
    intro r M0 q2 hr hM0 hq2 hbd
    have hlog_nn : 0 ≤ Real.log 2 := by linarith [hlog.1]
    exact ⟨hdiag_pair r M0 q2 hr hM0 hq2 hbd,
      hdiag_frob r ((2 * Real.sqrt 2 * Real.log 2 / 3) * M0) q2 hr (by positivity) hq2
        (hdiag_pair r M0 q2 hr hM0 hq2 hbd)⟩
  · -- (c3b) Nonnegative L∞(A₀) ceiling (shift q2 ↦ q2 - Mp/2!)
    intro r Mp q2 hr hMp hq2 hbd
    have hq2' : Continuous (fun y => q2 y - Mp / 2) := hq2.sub continuous_const
    have hbd' : ∀ y : Vec3, r ^ 2 ≤ vecSqNorm y → vecSqNorm y ≤ (2 * r) ^ 2 →
        |q2 y - Mp / 2| ≤ Mp / 2 := by
      intro y h1 h2
      obtain ⟨hlo, hhi⟩ := hbd y h1 h2
      rw [abs_le]; exact ⟨by linarith, by linarith⟩
    have hpair' : ∀ l0 l1 l2 : ℝ, l0 + l1 + l2 = 0 → l0 ^ 2 + l1 ^ 2 + l2 ^ 2 = 1 →
        |hsInner (Matrix.diagonal ![l0, l1, l2]) (annularTideOfQ2 r q2)| ≤
          (Real.sqrt 2 * Real.log 2 / 3) * Mp := by
      intro l0 l1 l2 htr hn
      rw [← htide_shift r (Mp / 2) q2 hr hq2]
      have h := hdiag_pair r (Mp / 2) (fun y => q2 y - Mp / 2) hr (by linarith) hq2' hbd' l0 l1 l2 htr hn
      linarith
    have hlog_nn : 0 ≤ Real.log 2 := by linarith [hlog.1]
    exact ⟨hpair', hdiag_frob r ((Real.sqrt 2 * Real.log 2 / 3) * Mp) q2 hr (by positivity) hq2 hpair'⟩
  · -- (c4a) Same-scale override ceilings
    intro r Q0 ω3 q2 hr hQ0 hω3 hq2
    dsimp only
    set ω : Vec3 := ![0, 0, ω3]
    set B0 : Mat3 := Matrix.diagonal ![-(1 / Real.sqrt 6), -(1 / Real.sqrt 6), 2 / Real.sqrt 6]
    have htrB0 : -(1 / Real.sqrt 6) + -(1 / Real.sqrt 6) + 2 / Real.sqrt 6 = 0 := by ring
    have hnB0 : (-(1 / Real.sqrt 6)) ^ 2 + (-(1 / Real.sqrt 6)) ^ 2 + (2 / Real.sqrt 6) ^ 2 = 1 := by
      have hs6 : Real.sqrt 6 ^ 2 = 6 := Real.sq_sqrt (by norm_num)
      have hs6_ne : Real.sqrt 6 ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr (by norm_num))
      field_simp [hs6_ne]; nlinarith
    have hchi_eq : (-2 * quadForm ω (annularTideOfQ2 r q2)) / ((4 / 3 : ℝ) * Q0 * invW2 ω) =
        -(Real.sqrt 6 / (2 * Q0)) * hsInner B0 (annularTideOfQ2 r q2) := by
      set T := annularTideOfQ2 r q2
      have htrT : T 0 0 + T 1 1 + T 2 2 = 0 := by
        simpa [m37_trace_expand] using htide_tr r q2 hr hq2
      have hhsB0 : hsInner B0 T = (3 / Real.sqrt 6) * T 2 2 := by
        rw [m37_hsInner_expand]
        simp only [B0, Matrix.diagonal, Matrix.of_apply, Fin.isValue, Fin.reduceEq, ↓reduceIte,
          Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.head_cons, Matrix.tail_cons, zero_mul, add_zero]
        have hs6_ne : Real.sqrt 6 ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr (by norm_num))
        field_simp [hs6_ne]; linarith
      have hqω : quadForm ω T = ω3 ^ 2 * T 2 2 := by
        simp [ω, quadForm, Fin.sum_univ_three]; ring
      have hW2 : invW2 ω = ω3 ^ 2 := by simp [ω, invW2, m37_vecSqNorm_expand]
      rw [hhsB0, hqω, hW2]
      have hω2_ne : ω3 ^ 2 ≠ 0 := pow_ne_zero 2 hω3
      have hQ0_ne : Q0 ≠ 0 := ne_of_gt hQ0
      have hs6_ne : Real.sqrt 6 ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr (by norm_num))
      field_simp [hω2_ne, hQ0_ne, hs6_ne]; ring
    have hconv : Real.sqrt 6 * Real.sqrt 2 = 2 * Real.sqrt 3 := by
      rw [← Real.sqrt_mul (by norm_num), show (6 : ℝ) * 2 = 2 ^ 2 * 3 by norm_num,
        Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]
    have hs3_sq : Real.sqrt 3 * Real.sqrt 3 = 3 := Real.mul_self_sqrt (by norm_num)
    have hs3_ne : Real.sqrt 3 ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr (by norm_num))
    have hQ0_ne : Q0 ≠ 0 := ne_of_gt hQ0
    constructor
    · intro hbd
      rw [hchi_eq]
      have hq2' : Continuous (fun y => q2 y - Q0) := hq2.sub continuous_const
      have hbd' : ∀ y : Vec3, r ^ 2 ≤ vecSqNorm y → vecSqNorm y ≤ (2 * r) ^ 2 → |q2 y - Q0| ≤ Q0 := by
        intro y h1 h2; obtain ⟨hlo, hhi⟩ := hbd y h1 h2; rw [abs_le]; exact ⟨by linarith, by linarith⟩
      have hp := hdiag_pair r Q0 (fun y => q2 y - Q0) hr (le_of_lt hQ0) hq2' hbd' _ _ _ htrB0 hnB0
      rw [htide_shift r Q0 q2 hr hq2] at hp
      have hle_abs : -(Real.sqrt 6 / (2 * Q0)) * hsInner B0 (annularTideOfQ2 r q2) ≤
          (Real.sqrt 6 / (2 * Q0)) * |hsInner B0 (annularTideOfQ2 r q2)| := by
        have h1 : -hsInner B0 (annularTideOfQ2 r q2) ≤ |hsInner B0 (annularTideOfQ2 r q2)| :=
          neg_le_abs _
        have hpos : 0 ≤ Real.sqrt 6 / (2 * Q0) := by positivity
        nlinarith
      have hmul := mul_le_mul_of_nonneg_left hp (by positivity : (0 : ℝ) ≤ Real.sqrt 6 / (2 * Q0))
      have heq_const : (Real.sqrt 6 / (2 * Q0)) * ((2 * Real.sqrt 2 * Real.log 2 / 3) * Q0) =
          2 * Real.log 2 / Real.sqrt 3 := by
        have h623 : Real.sqrt 6 * Real.sqrt 2 * Real.sqrt 3 = 6 := by
          rw [hconv]; nlinarith only [hs3_sq]
        field_simp [hQ0_ne, hs3_ne]
        linarith only [h623]
      linarith
    · intro hbd
      rw [hchi_eq]
      have hp := hdiag_pair r (2 * Q0) q2 hr (by linarith) hq2 hbd _ _ _ htrB0 hnB0
      have hle_abs : -(Real.sqrt 6 / (2 * Q0)) * hsInner B0 (annularTideOfQ2 r q2) ≤
          (Real.sqrt 6 / (2 * Q0)) * |hsInner B0 (annularTideOfQ2 r q2)| := by
        have h1 : -hsInner B0 (annularTideOfQ2 r q2) ≤ |hsInner B0 (annularTideOfQ2 r q2)| :=
          neg_le_abs _
        have hpos : 0 ≤ Real.sqrt 6 / (2 * Q0) := by positivity
        nlinarith
      have hmul := mul_le_mul_of_nonneg_left hp (by positivity : (0 : ℝ) ≤ Real.sqrt 6 / (2 * Q0))
      have heq_const : (Real.sqrt 6 / (2 * Q0)) * ((2 * Real.sqrt 2 * Real.log 2 / 3) * (2 * Q0)) =
          4 * Real.log 2 / Real.sqrt 3 := by
        have h623 : Real.sqrt 6 * Real.sqrt 2 * Real.sqrt 3 = 6 := by
          rw [hconv]; nlinarith only [hs3_sq]
        field_simp [hQ0_ne, hs3_ne]
        have hrew : Real.sqrt 6 * 2 * Real.sqrt 2 * Real.sqrt 3 =
            2 * (Real.sqrt 6 * Real.sqrt 2 * Real.sqrt 3) := by ring
        linarith only [hrew, h623]
      linarith
  · -- (c4b) Explicit smooth sign-changing polynomial witness breaking χ > 1!
    intro r Q0 ω3 hr hQ0 hω3
    dsimp only
    set ω : Vec3 := ![0, 0, ω3]
    set q2_w : Vec3 → ℝ := fun y =>
      2 * Q0 * (-1 + 4 * (y 2 ^ 2 / vecSqNorm y) - 2 * (y 2 ^ 2 / vecSqNorm y) ^ 2)
    have hbd_w : ∀ y : Vec3, r ^ 2 ≤ vecSqNorm y → vecSqNorm y ≤ (2 * r) ^ 2 → |q2_w y| ≤ 2 * Q0 := by
      intro y h1 _
      have hy_pos : 0 < vecSqNorm y := lt_of_lt_of_le (sq_pos_of_pos hr) h1
      set s := y 2 ^ 2 / vecSqNorm y
      have hs0 : 0 ≤ s := div_nonneg (sq_nonneg _) (le_of_lt hy_pos)
      have hs1 : s ≤ 1 := by
        rw [div_le_one hy_pos, m37_vecSqNorm_expand]
        nlinarith only [sq_nonneg (y 0), sq_nonneg (y 1)]
      have hp_lo : -1 ≤ -1 + 4 * s - 2 * s ^ 2 := by nlinarith only [hs0, hs1]
      have hp_hi : -1 + 4 * s - 2 * s ^ 2 ≤ 1 := by nlinarith only [sq_nonneg (s - 1)]
      dsimp only [q2_w]
      rw [abs_mul, abs_of_pos (by linarith only [hQ0] : 0 < 2 * Q0)]
      have habs : |-1 + 4 * s - 2 * s ^ 2| ≤ 1 := abs_le.mpr ⟨hp_lo, hp_hi⟩
      nlinarith only [habs, hQ0]
    have hT22 : annularTideOfQ2 r q2_w 2 2 = -(128 / 105 : ℝ) * Q0 * Real.log 2 := by
      simp only [annularTideOfQ2, Matrix.of_apply, shellInt3D]
      have hρ_eval : ∀ ρ ∈ Set.uIcc r (2 * r),
          (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
            ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) 2 2 * q2_w (sphPoint ρ μ φ))) =
          ((128 / 105 : ℝ) * Q0) * ρ⁻¹ := by
        intro ρ hρ
        have hρ' : r ≤ ρ ∧ ρ ≤ 2 * r := by simpa [Set.uIcc_of_le (by linarith : r ≤ 2 * r)] using hρ
        have hρpos : 0 < ρ := lt_of_lt_of_le hr hρ'.1
        have hρne : ρ ≠ 0 := ne_of_gt hρpos
        have hpi_ne : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
        have hμ_eval : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
            (∫ φ in (0 : ℝ)..(2 * Real.pi),
              ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) 2 2 * q2_w (sphPoint ρ μ φ))) =
            (Q0 * ρ⁻¹) * (1 - 7 * μ ^ 2 + 14 * μ ^ 4 - 6 * μ ^ 6) := by
          intro μ hμ
          have hpt : ∀ φ : ℝ,
              ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) 2 2 * q2_w (sphPoint ρ μ φ)) =
              (Q0 * ρ⁻¹ / (2 * Real.pi)) * (1 - 7 * μ ^ 2 + 14 * μ ^ 4 - 6 * μ ^ 6) := by
            intro φ
            have hsq' := m37_sphPoint_sqNorm ρ hμ φ
            have h2 : sphPoint ρ μ φ 2 = ρ * μ := by
              simp [sphPoint, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
            simp only [newtonQuadKernel, q2_w, Matrix.of_apply, ↓reduceIte, mul_one, hsq',
              Real.sqrt_sq (le_of_lt hρpos), h2]
            field_simp [hρne, hpi_ne]; ring
          simp_rw [hpt, intervalIntegral.integral_const, smul_eq_mul]
          field_simp [hpi_ne]; ring
        rw [intervalIntegral.integral_congr hμ_eval, intervalIntegral.integral_const_mul]
        have hint_poly : ∫ μ in (-1 : ℝ)..1, (1 - 7 * μ ^ 2 + 14 * μ ^ 4 - 6 * μ ^ 6) = 128 / 105 := by
          rw [intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
              (Continuous.intervalIntegrable (by fun_prop) _ _),
            intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
              (Continuous.intervalIntegrable (by fun_prop) _ _),
            intervalIntegral.integral_sub intervalIntegrable_const
              (Continuous.intervalIntegrable (by fun_prop) _ _),
            intervalIntegral.integral_const, smul_eq_mul,
            intervalIntegral.integral_const_mul (r := (7 : ℝ)),
            intervalIntegral.integral_const_mul (r := (14 : ℝ)),
            intervalIntegral.integral_const_mul (r := (6 : ℝ)),
            m37_int_mu_pow 2, m37_int_mu_pow 4, m37_int_mu_pow 6]
          norm_num
        rw [hint_poly]; ring
      rw [intervalIntegral.integral_congr hρ_eval, intervalIntegral.integral_const_mul, m37_int_inv_r_2r hr]
      ring
    have hchi_w : (-2 * quadForm ω (annularTideOfQ2 r q2_w)) / ((4 / 3 : ℝ) * Q0 * invW2 ω) =
        (64 / 35 : ℝ) * Real.log 2 := by
      have hqω : quadForm ω (annularTideOfQ2 r q2_w) = ω3 ^ 2 * annularTideOfQ2 r q2_w 2 2 := by
        simp [ω, quadForm, Fin.sum_univ_three]; ring
      have hW2 : invW2 ω = ω3 ^ 2 := by simp [ω, invW2, m37_vecSqNorm_expand]
      rw [hqω, hW2, hT22]
      have hω2_ne : ω3 ^ 2 ≠ 0 := pow_ne_zero 2 hω3
      have hQ0_ne : Q0 ≠ 0 := ne_of_gt hQ0
      field_simp [hω2_ne, hQ0_ne]; ring
    refine ⟨hbd_w, hchi_w, ?_⟩
    rw [hchi_w]
    linarith [hlog.1]

/-- **Theorem 102 (`galilean_zero_derivative_tidal_kernel_and_annular_ceilings`).**
*Gate A ↔ Gate C, `GS-4`/`GS-8` hardened:* Exact 4th-order dipolar tidal kernel tensor
`M(ŷ, û) = 4π |y|⁵ dipolarVelKernel(y, û)` (symmetric, traceless, full `O(3)`-equivariant,
`‖M‖_F² = 810 c⁴ - 180 c² + 234 ∈ [224, 864]`, exact characteristic polynomial & all 3 closed-form
eigenvalues `λ₂, λ_± ∈ [-12, +24]` with exact `2:1` compressive–extensional attainment); basis-free
wavenumber-independent `L²` annular floors (`6√6/(π r⁵)` Frobenius and `2×` sharper `3√6/(π r⁵)`
extensional projection), `GS-8` Galilean-invariant smooth-cutoff double-IBP shift invariance &
variance-energy minimum, plus explicit CE 1 sharp-indicator boundary-blowup caveat (`6/ε² → +∞`);
and sharp BC-free `L∞(A₀)` annular ceilings (`(2√2 ln 2)/3 M₀` signed, `(√2 ln 2)/3 M_+` nonnegative
via global spherical `L¹` optimality) with exact same-scale override separation
`χ⁺_{A₀,max} = 2 ln 2 / √3 < 1 < 4 ln 2 / √3 = χ^±_{A₀,max}` and explicit smooth sign-changing
override witness breaking `χ > 1`. -/
theorem galilean_zero_derivative_tidal_kernel_and_annular_ceilings :
    -- Part 102(a)
    ((∀ (y u : Vec3), 0 < vecSqNorm y → 0 < vecSqNorm u →
        let ry := Real.sqrt (vecSqNorm y)
        let ru := Real.sqrt (vecSqNorm u)
        let yhat : Vec3 := ry⁻¹ • y
        let uhat : Vec3 := ru⁻¹ • u
        vecSqNorm yhat = 1 ∧ vecSqNorm uhat = 1 ∧
        (4 * Real.pi * ry ^ 5) • dipolarVelKernel y u = vecSqNorm u • tidalKernelM yhat uhat) ∧
      (∀ (y u : Vec3), vecSqNorm y = 1 → vecSqNorm u = 1 →
        let M := tidalKernelM y u
        let c := vecDot y u
        Mᵀ = M ∧
        M.trace = 0 ∧
        (∀ R : Mat3, Rᵀ * R = 1 → tidalKernelM (R *ᵥ y) (R *ᵥ u) = R * M * Rᵀ) ∧
        hsNormSq M = 810 * c ^ 4 - 180 * c ^ 2 + 234 ∧
        224 ≤ hsNormSq M ∧ hsNormSq M ≤ 864 ∧
        (∀ lam : ℝ, Matrix.det (lam • (1 : Mat3) - M) =
          (lam - tidalKernelEig2 c) * (lam - tidalKernelEigPlus c) * (lam - tidalKernelEigMinus c)) ∧
        (-12 ≤ tidalKernelEigMinus c ∧ tidalKernelEigMinus c ≤ tidalKernelEig2 c ∧
          tidalKernelEig2 c ≤ tidalKernelEigPlus c ∧ tidalKernelEigPlus c ≤ 24) ∧
        (∀ v : Vec3, vecSqNorm v = 1 →
          tidalKernelEigMinus c ≤ quadForm v M ∧ quadForm v M ≤ tidalKernelEigPlus c ∧
          -12 ≤ quadForm v M ∧ quadForm v M ≤ 24)) ∧
      (quadForm ![0, 0, 1] (tidalKernelM ![0, 0, 1] ![0, 0, 1]) = 24 ∧
        quadForm ![0, 0, 1] (tidalKernelM ![0, 0, 1] ![1, 0, 0]) = -12 ∧
        hsNormSq (tidalKernelM ![0, 0, 1] ![0, 0, 1]) = 864 ∧
        hsNormSq (tidalKernelM ![0, 0, 1] ![2 * Real.sqrt 2 / 3, 0, 1 / 3]) = 224)) ∧
    -- Part 102(b)
    ((∀ (r : ℝ) (w : Vec3 → Vec3), 0 < r → Continuous w →
        let T := annularDipolarMatInt3D r w
        Real.sqrt (hsNormSq T) ≤
          (6 * Real.sqrt 6 / (Real.pi * r ^ 5)) * annularKineticEnergy r w ∧
        (∀ ω : Vec3, 0 < invW2 ω →
          -(quadForm ω T) / invW2 ω ≤ (6 / (Real.pi * r ^ 5)) * annularKineticEnergy r w ∧
          tidalAlignEff T ω * Real.sqrt (hsNormSq T) ≤
            (3 * Real.sqrt 6 / (Real.pi * r ^ 5)) * annularKineticEnergy r w)) ∧
      (∀ (u c gF : Vec3) (A HF : Mat3) (D2u : Fin 3 → Fin 3 → Fin 3 → ℝ) (F : ℝ),
        A.trace = 0 →
        (∀ j : Fin 3, ∑ i : Fin 3, D2u i j i = 0) →
        let w : Vec3 := u - c
        let divJ : ℝ :=
          ∑ i : Fin 3,
            (gF i * (∑ j : Fin 3, w j * A i j) +
              F * (∑ j : Fin 3, (A j i * A i j + w j * D2u i j i)) -
              (∑ j : Fin 3, (HF i j * w j + gF j * A j i)) * w i -
              (∑ j : Fin 3, gF j * w j) * A i i);
        divJ = -F * (2 * invQ A) - ∑ i : Fin 3, ∑ j : Fin 3, HF i j * w i * w j) ∧
      (∀ (r : ℝ) (u : Vec3 → Vec3) (c U₀ : Vec3), 0 < r → Continuous u →
        annularKineticEnergy r (fun y => u y - c) =
          annularVarEnergy r u + (14 * Real.pi / 3) * r ^ 3 * vecSqNorm (annularMeanVel r u - c) ∧
        annularVarEnergy r u ≤ annularKineticEnergy r (fun y => u y - c) ∧
        annularVarEnergy r (fun y => u y + U₀) = annularVarEnergy r u) ∧
      ((∀ ε : ℝ, 0 < ε →
        let h : ℝ → ℝ := fun t => 3 * (t / ε) ^ 2 - 2 * (t / ε) ^ 3
        let h' : ℝ → ℝ := fun t => 6 * t / ε ^ 2 - 6 * t ^ 2 / ε ^ 3
        h 0 = 0 ∧ h ε = 1 ∧ h' 0 = 0 ∧ h' ε = 0 ∧
        (∀ t : ℝ, HasDerivAt h (h' t) t) ∧
        HasDerivAt h' (6 / ε ^ 2) 0) ∧
        Tendsto (fun ε : ℝ => 6 / ε ^ 2) (nhdsWithin 0 (Set.Ioi 0)) atTop)) ∧
    -- Part 102(c)
    ((∫ μ in (-1 : ℝ)..1, |3 * μ ^ 2 - 1| = 8 / (3 * Real.sqrt 3)) ∧
      (∀ r : ℝ, 0 < r → ∫ ρ in r..(2 * r), ρ⁻¹ = Real.log 2) ∧
      ((56 / 81 : ℝ) ≤ Real.log 2 ∧ Real.log 2 ≤ 5 / 6) ∧
      (2 * Real.log 2 / Real.sqrt 3 < 1 ∧ 1 < 4 * Real.log 2 / Real.sqrt 3) ∧
      (∀ l0 l1 l2 : ℝ, l0 + l1 + l2 = 0 → l0 ^ 2 + l1 ^ 2 + l2 ^ 2 = 1 →
        unitSphereInt (fun n => |quadForm n (Matrix.diagonal ![l0, l1, l2])|) ≤
          8 * Real.pi * Real.sqrt 2 / 9) ∧
      (unitSphereInt (fun n =>
          |quadForm n (Matrix.diagonal ![-(1 / Real.sqrt 6), -(1 / Real.sqrt 6), 2 / Real.sqrt 6])|) =
        8 * Real.pi * Real.sqrt 2 / 9) ∧
      (∀ (r M0 : ℝ) (q2 : Vec3 → ℝ), 0 < r → 0 ≤ M0 → Continuous q2 →
        (∀ y : Vec3, r ^ 2 ≤ vecSqNorm y → vecSqNorm y ≤ (2 * r) ^ 2 → |q2 y| ≤ M0) →
        (∀ l0 l1 l2 : ℝ, l0 + l1 + l2 = 0 → l0 ^ 2 + l1 ^ 2 + l2 ^ 2 = 1 →
          |hsInner (Matrix.diagonal ![l0, l1, l2]) (annularTideOfQ2 r q2)| ≤
            (2 * Real.sqrt 2 * Real.log 2 / 3) * M0) ∧
        ((∀ i j : Fin 3, i ≠ j → annularTideOfQ2 r q2 i j = 0) →
          Real.sqrt (hsNormSq (annularTideOfQ2 r q2)) ≤
            (2 * Real.sqrt 2 * Real.log 2 / 3) * M0)) ∧
      (∀ (r Mp : ℝ) (q2 : Vec3 → ℝ), 0 < r → 0 ≤ Mp → Continuous q2 →
        (∀ y : Vec3, r ^ 2 ≤ vecSqNorm y → vecSqNorm y ≤ (2 * r) ^ 2 → 0 ≤ q2 y ∧ q2 y ≤ Mp) →
        (∀ l0 l1 l2 : ℝ, l0 + l1 + l2 = 0 → l0 ^ 2 + l1 ^ 2 + l2 ^ 2 = 1 →
          |hsInner (Matrix.diagonal ![l0, l1, l2]) (annularTideOfQ2 r q2)| ≤
            (Real.sqrt 2 * Real.log 2 / 3) * Mp) ∧
        ((∀ i j : Fin 3, i ≠ j → annularTideOfQ2 r q2 i j = 0) →
          Real.sqrt (hsNormSq (annularTideOfQ2 r q2)) ≤
            (Real.sqrt 2 * Real.log 2 / 3) * Mp)) ∧
      (∀ (r Q0 ω3 : ℝ) (q2 : Vec3 → ℝ), 0 < r → 0 < Q0 → ω3 ≠ 0 → Continuous q2 →
        let ω : Vec3 := ![0, 0, ω3]
        ((∀ y : Vec3, r ^ 2 ≤ vecSqNorm y → vecSqNorm y ≤ (2 * r) ^ 2 → 0 ≤ q2 y ∧ q2 y ≤ 2 * Q0) →
          (-2 * quadForm ω (annularTideOfQ2 r q2)) / ((4 / 3 : ℝ) * Q0 * invW2 ω) ≤
            2 * Real.log 2 / Real.sqrt 3) ∧
        ((∀ y : Vec3, r ^ 2 ≤ vecSqNorm y → vecSqNorm y ≤ (2 * r) ^ 2 → |q2 y| ≤ 2 * Q0) →
          (-2 * quadForm ω (annularTideOfQ2 r q2)) / ((4 / 3 : ℝ) * Q0 * invW2 ω) ≤
            4 * Real.log 2 / Real.sqrt 3)) ∧
      (∀ (r Q0 ω3 : ℝ), 0 < r → 0 < Q0 → ω3 ≠ 0 →
        let ω : Vec3 := ![0, 0, ω3]
        let q2_w : Vec3 → ℝ := fun y =>
          2 * Q0 * (-1 + 4 * (y 2 ^ 2 / vecSqNorm y) - 2 * (y 2 ^ 2 / vecSqNorm y) ^ 2)
        (∀ y : Vec3, r ^ 2 ≤ vecSqNorm y → vecSqNorm y ≤ (2 * r) ^ 2 → |q2_w y| ≤ 2 * Q0) ∧
        (-2 * quadForm ω (annularTideOfQ2 r q2_w)) / ((4 / 3 : ℝ) * Q0 * invW2 ω) =
          (64 / 35 : ℝ) * Real.log 2 ∧
        1 < (-2 * quadForm ω (annularTideOfQ2 r q2_w)) / ((4 / 3 : ℝ) * Q0 * invW2 ω))) :=
  ⟨thm102_part_a, thm102_part_b, thm102_part_c⟩

-- ============================================================================
-- Theorem 103: Ellipsoidal Depolarization, Kelvin-Image Bridge, & O(G⁻²) Trap
-- ============================================================================

/-- Basis-free Fourier spherical-average ellipsoidal depolarizing tensor
`N_Four(B) = (1/(4π)) ∫_{S²} ((B n)(B n)ᵀ / |B n|²) dΩ` for `B = M^{1/2}` (`M = Bᵀ B`). -/
def fourierDepolMat (B : Mat3) : Mat3 :=
  Matrix.of fun a b =>
    (1 / (4 * Real.pi)) *
      unitSphereInt (fun n => ((B *ᵥ n) a * (B *ᵥ n) b) / vecSqNorm (B *ᵥ n))

/-- Basis-free Carlson elliptic depolarizing integrand
`½ (det(s M + I))^{-1/2} (s M + I)⁻¹ M` (equivalent to `½ (det M)^{-1/2} (s I + M⁻¹)⁻¹ / √det(s I + M⁻¹)`). -/
def carlsonDepolIntegrand (M : Mat3) (s : ℝ) : Mat3 :=
  let A := s • M + (1 : Mat3)
  (1 / (2 * Real.sqrt (Matrix.det A))) • (A⁻¹ * M)

/-- Truncated Carlson elliptic depolarizing integral `N_Carl(L; M) = ∫_0^L carlsonDepolIntegrand M s ds`. -/
def carlsonDepolPartial (L : ℝ) (M : Mat3) : Mat3 :=
  Matrix.of fun a b => ∫ s in (0 : ℝ)..L, carlsonDepolIntegrand M s a b

/-- Exact closed-form spheroidal depolarizing factor `N_z(Λ)` for semi-axes `(1, 1, Λ)` (`Λ > 0`):
prolate (`Λ > 1`), spherical (`Λ = 1`, `N_z = 1/3`), and oblate (`0 < Λ < 1`). -/
def spheroidalNz (Λ : ℝ) : ℝ :=
  if Λ = 1 then (1 / 3 : ℝ)
  else if 1 < Λ then
    let e := Real.sqrt (1 - 1 / Λ ^ 2)
    (1 / (Λ ^ 2 - 1)) * (Real.log ((1 + e) / (1 - e)) / (2 * e) - 1)
  else
    (1 / (1 - Λ ^ 2)) * (1 - Λ * Real.arccos Λ / Real.sqrt (1 - Λ ^ 2))

/-- Referee A CE 5 non-ellipsoidal shoulder witness `2Q(y) = (1 - |y|²)(1 - 6(y₀² + y₁²))` on `B_1`:
strict global maximum `2Q(0) = 1`, vanishes identically on `∂B_1`, yet `χ_core = 6/5 > 1`. -/
def ce5ShoulderQ2 (y : Vec3) : ℝ :=
  (1 - vecSqNorm y) * (1 - 6 * (y 0 ^ 2 + y 1 ^ 2))

-- Elementary strict positivity of 1D intervalIntegral of a nonnegative continuous function
-- strictly positive at a single point x₀ ∈ [a, b] (a < b)
private lemma m37_intervalIntegral_pos_of_pos_at {a b x₀ : ℝ} {g : ℝ → ℝ}
    (hab : a < b) (hx₀ : x₀ ∈ Set.Icc a b) (hg : Continuous g)
    (hnn : ∀ x ∈ Set.Icc a b, 0 ≤ g x) (hpos : 0 < g x₀) :
    0 < ∫ x in a..b, g x := by
  have hhalf : 0 < g x₀ / 2 := by linarith
  have hev : ∀ᶠ x in nhds x₀, g x₀ / 2 < g x :=
    (hg.continuousAt.tendsto).eventually (lt_mem_nhds (by linarith : g x₀ / 2 < g x₀))
  rw [Metric.eventually_nhds_iff] at hev
  obtain ⟨δ, hδpos, hδ⟩ := hev
  set c := max a (x₀ - δ / 2)
  set d := min b (x₀ + δ / 2)
  have hac : a ≤ c := le_max_left _ _
  have hdb : d ≤ b := min_le_left _ _
  have hcd : c < d := by
    dsimp only [c, d]
    rw [max_lt_iff, lt_min_iff, lt_min_iff]
    exact ⟨⟨hab, by linarith [hx₀.1]⟩, ⟨by linarith [hx₀.2], by linarith⟩⟩
  have hsp1 := intervalIntegral.integral_add_adjacent_intervals
    (μ := MeasureTheory.volume) (a := a) (b := c) (c := d)
    (hg.intervalIntegrable _ _) (hg.intervalIntegrable _ _)
  have hsp2 := intervalIntegral.integral_add_adjacent_intervals
    (μ := MeasureTheory.volume) (a := a) (b := d) (c := b)
    (hg.intervalIntegrable _ _) (hg.intervalIntegrable _ _)
  have h1_nn : 0 ≤ ∫ x in a..c, g x :=
    intervalIntegral.integral_nonneg hac fun x hx => hnn x ⟨hx.1, le_trans hx.2 (le_trans (le_of_lt hcd) hdb)⟩
  have h3_nn : 0 ≤ ∫ x in d..b, g x :=
    intervalIntegral.integral_nonneg hdb fun x hx => hnn x ⟨le_trans hac (le_trans (le_of_lt hcd) hx.1), hx.2⟩
  have h2_ge : (d - c) * (g x₀ / 2) ≤ ∫ x in c..d, g x := by
    have hc_int : ∫ _x in c..d, (g x₀ / 2) = (d - c) * (g x₀ / 2) := by
      rw [intervalIntegral.integral_const, smul_eq_mul]
    rw [← hc_int]
    refine intervalIntegral.integral_mono_on (le_of_lt hcd) intervalIntegrable_const
      (hg.intervalIntegrable _ _) fun x hx => ?_
    have hdist : dist x x₀ < δ := by
      rw [Real.dist_eq, abs_lt]
      have hxlo : x₀ - δ / 2 ≤ x := le_trans (le_max_right _ _) hx.1
      have hxhi : x ≤ x₀ + δ / 2 := le_trans hx.2 (min_le_right _ _)
      exact ⟨by linarith, by linarith⟩
    exact le_of_lt (hδ hdist)
  have h2_pos : 0 < (d - c) * (g x₀ / 2) := mul_pos (by linarith) hhalf
  linarith

-- Every unit vector v ∈ S² is realized as sphUnitVec μ φ for (μ, φ) ∈ [-1, 1] × [0, 2π]
private lemma m37_exists_sphUnitVec_eq {v : Vec3} (hv : vecSqNorm v = 1) :
    ∃ μ ∈ Set.Icc (-1 : ℝ) 1, ∃ φ ∈ Set.Icc (0 : ℝ) (2 * Real.pi), sphUnitVec μ φ = v := by
  have hv_exp : v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2 = 1 := by simpa [m37_vecSqNorm_expand] using hv
  have hμ_mem : v 2 ∈ Set.Icc (-1 : ℝ) 1 := ⟨by nlinarith, by nlinarith⟩
  set r := Real.sqrt (1 - v 2 ^ 2)
  have hr2 : r ^ 2 = v 0 ^ 2 + v 1 ^ 2 := by
    have : 1 - v 2 ^ 2 = v 0 ^ 2 + v 1 ^ 2 := by linarith
    rw [show r ^ 2 = 1 - v 2 ^ 2 from Real.sq_sqrt (by nlinarith), this]
  by_cases hr0 : r = 0
  · refine ⟨v 2, hμ_mem, 0, ⟨le_refl _, le_of_lt Real.two_pi_pos⟩, ?_⟩
    have hv0 : v 0 = 0 := by nlinarith [hr2, hr0]
    have hv1 : v 1 = 0 := by nlinarith [hr2, hr0]
    have hsq0 : Real.sqrt (1 - v 2 ^ 2) = 0 := hr0
    ext i; fin_cases i <;> simp [sphUnitVec, hsq0, hv0, hv1]
  · have hr_pos : 0 < r := lt_of_le_of_ne (Real.sqrt_nonneg _) (Ne.symm hr0)
    set c := v 0 / r
    set s := v 1 / r
    have hcs : c ^ 2 + s ^ 2 = 1 := by
      dsimp only [c, s]; field_simp [hr0]; linarith [hr2]
    have hc_lo : -1 ≤ c := by nlinarith
    have hc_hi : c ≤ 1 := by nlinarith
    have harc_nn : 0 ≤ Real.arccos c := Real.arccos_nonneg c
    have harc_le : Real.arccos c ≤ Real.pi := Real.arccos_le_pi c
    have hcos_arc : Real.cos (Real.arccos c) = c := Real.cos_arccos hc_lo hc_hi
    have hsin_arc : Real.sin (Real.arccos c) = Real.sqrt (1 - c ^ 2) := Real.sin_arccos c
    by_cases hs : 0 ≤ s
    · refine ⟨v 2, hμ_mem, Real.arccos c, ⟨harc_nn, by linarith [Real.pi_pos]⟩, ?_⟩
      have hsq_s : Real.sqrt (1 - c ^ 2) = s := by
        rw [show 1 - c ^ 2 = s ^ 2 by linarith, Real.sqrt_sq hs]
      ext i; fin_cases i
      · change r * Real.cos (Real.arccos c) = v 0
        rw [hcos_arc]; dsimp only [c]; exact mul_div_cancel₀ _ hr0
      · change r * Real.sin (Real.arccos c) = v 1
        rw [hsin_arc, hsq_s]; dsimp only [s]; exact mul_div_cancel₀ _ hr0
      · rfl
    · push Not at hs
      refine ⟨v 2, hμ_mem, 2 * Real.pi - Real.arccos c, ⟨by linarith, by linarith⟩, ?_⟩
      have hsq_s : Real.sqrt (1 - c ^ 2) = -s := by
        rw [show 1 - c ^ 2 = (-s) ^ 2 by linarith, Real.sqrt_sq (by linarith)]
      have hcos2 : Real.cos (2 * Real.pi - Real.arccos c) = c := by
        rw [Real.cos_sub, Real.cos_two_pi, Real.sin_two_pi]; simp [hcos_arc]
      have hsin2 : Real.sin (2 * Real.pi - Real.arccos c) = s := by
        rw [Real.sin_sub, Real.cos_two_pi, Real.sin_two_pi]; simp [hsin_arc, hsq_s]
      ext i; fin_cases i
      · change r * Real.cos (2 * Real.pi - Real.arccos c) = v 0
        rw [hcos2]; dsimp only [c]; exact mul_div_cancel₀ _ hr0
      · change r * Real.sin (2 * Real.pi - Real.arccos c) = v 1
        rw [hsin2]; dsimp only [s]; exact mul_div_cancel₀ _ hr0
      · rfl

-- Strict positivity of unitSphereInt of a nonnegative continuous function positive at one unit vector
private lemma m37_unitSphereInt_pos_of_pos_at {f : Vec3 → ℝ} (hf : Continuous f)
    (hnn : ∀ n : Vec3, 0 ≤ f n) {n₀ : Vec3} (hn₀ : vecSqNorm n₀ = 1) (hpos : 0 < f n₀) :
    0 < unitSphereInt f := by
  obtain ⟨μ₀, hμ₀, φ₀, hφ₀, hsph⟩ := m37_exists_sphUnitVec_eq hn₀
  unfold unitSphereInt
  have hinner_cont : Continuous (fun μ : ℝ => ∫ φ in (0 : ℝ)..(2 * Real.pi), f (sphUnitVec μ φ)) :=
    intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
      (show Continuous (Function.uncurry fun μ φ : ℝ => f (sphUnitVec μ φ)) from
        hf.comp m37_cont_sphUnitVec) 0 (2 * Real.pi)
  refine m37_intervalIntegral_pos_of_pos_at (by norm_num : (-1 : ℝ) < 1) hμ₀ hinner_cont
    (fun μ _ => intervalIntegral.integral_nonneg (le_of_lt Real.two_pi_pos) fun φ _ => hnn _) ?_
  have hφ_cont : Continuous (fun φ : ℝ => f (sphUnitVec μ₀ φ)) :=
    hf.comp (m37_cont_sphUnitVec.comp (continuous_const.prodMk continuous_id))
  exact m37_intervalIntegral_pos_of_pos_at Real.two_pi_pos hφ₀ hφ_cont
    (fun φ _ => hnn _) (by rw [hsph]; exact hpos)

-- General basis-free properties of fourierDepolMat B for symmetric invertible B
private lemma m37_fourierDepol_props {B : Mat3} (hBsym : Bᵀ = B)
    (hBpos : ∀ v : Vec3, vecSqNorm v = 1 → 0 < vecSqNorm (B *ᵥ v)) :
    let N := fourierDepolMat B
    Nᵀ = N ∧ N.trace = 1 ∧
    (∀ v : Vec3, 0 < vecSqNorm v → 0 < quadForm v N ∧ quadForm v N < vecSqNorm v) := by
  dsimp only
  have hBn_pos : ∀ n : Vec3, n ∈ Set.range (fun p : ℝ × ℝ => sphUnitVec p.1 p.2) → True := fun _ _ => trivial
  have hcont_mulVec : Continuous (fun n : Vec3 => B *ᵥ n) := by
    refine continuous_pi fun i => ?_
    have : (fun n : Vec3 => (B *ᵥ n) i) =
        fun n => B i 0 * n 0 + B i 1 * n 1 + B i 2 * n 2 := by
      funext n; simp [Matrix.mulVec, dotProduct, Fin.sum_univ_three]
    rw [this]; fun_prop
  have hcont_sq : Continuous (fun n : Vec3 => vecSqNorm (B *ᵥ n)) := by
    have : (fun n : Vec3 => vecSqNorm (B *ᵥ n)) =
        fun n => (B *ᵥ n) 0 ^ 2 + (B *ᵥ n) 1 ^ 2 + (B *ᵥ n) 2 ^ 2 := by
      funext n; exact m37_vecSqNorm_expand _
    rw [this]; fun_prop
  have hden_pos_sph : ∀ p : ℝ × ℝ, p ∈ Set.Icc (-1 : ℝ) 1 ×ˢ Set.Icc (0 : ℝ) (2 * Real.pi) →
      0 < vecSqNorm (B *ᵥ sphUnitVec p.1 p.2) := by
    intro p hp
    have hμ : p.1 ∈ Set.uIcc (-1 : ℝ) 1 := by
      simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hp.1
    exact hBpos _ (m37_sphUnitVec_sqNorm hμ p.2)
  -- Uniform lower bound ε_B > 0 on |B n|² over S² so we can build globally continuous regularized integrands
  have hB_min : ∃ ε : ℝ, 0 < ε ∧ ∀ n : Vec3, vecSqNorm n = 1 → ε ≤ vecSqNorm (B *ᵥ n) := by
    have hcp : IsCompact (Set.Icc (-1 : ℝ) 1 ×ˢ Set.Icc (0 : ℝ) (2 * Real.pi)) :=
      isCompact_Icc.prod isCompact_Icc
    have hne : (Set.Icc (-1 : ℝ) 1 ×ˢ Set.Icc (0 : ℝ) (2 * Real.pi)).Nonempty :=
      ⟨(0, 0), ⟨by norm_num, by norm_num⟩, ⟨le_refl _, le_of_lt Real.two_pi_pos⟩⟩
    set f_min : ℝ × ℝ → ℝ := fun p => vecSqNorm (B *ᵥ sphUnitVec p.1 p.2)
    have hf_min_cont : Continuous f_min := hcont_sq.comp m37_cont_sphUnitVec
    obtain ⟨pmin, hpmin_mem, hpmin⟩ :=
      hcp.exists_isMinOn hne hf_min_cont.continuousOn
    refine ⟨f_min pmin, hden_pos_sph pmin hpmin_mem, fun n hn => ?_⟩
    obtain ⟨μ, hμ, φ, hφ, hsp⟩ := m37_exists_sphUnitVec_eq hn
    rw [← hsp]
    exact isMinOn_iff.mp hpmin (μ, φ) ⟨hμ, hφ⟩
  obtain ⟨εB, hεB_pos, hεB⟩ := hB_min
  -- Helper: replace denominator vecSqNorm (B *ᵥ n) with max εB (vecSqNorm (B *ᵥ n)) on unitSphereInt
  have hunit_reg : ∀ (num : Vec3 → ℝ),
      unitSphereInt (fun n => num n / vecSqNorm (B *ᵥ n)) =
      unitSphereInt (fun n => num n / max εB (vecSqNorm (B *ᵥ n))) := by
    intro num
    unfold unitSphereInt
    refine intervalIntegral.integral_congr fun μ hμ => ?_
    refine intervalIntegral.integral_congr fun φ _ => ?_
    dsimp only
    rw [max_eq_right (hεB _ (m37_sphUnitVec_sqNorm hμ φ))]
  have hcont_den_reg : Continuous (fun n : Vec3 => max εB (vecSqNorm (B *ᵥ n))) :=
    continuous_const.max hcont_sq
  have hden_reg_ne : ∀ n : Vec3, max εB (vecSqNorm (B *ᵥ n)) ≠ 0 :=
    fun n => ne_of_gt (lt_of_lt_of_le hεB_pos (le_max_left _ _))
  -- 1. Symmetry
  have hsym : (fourierDepolMat B)ᵀ = fourierDepolMat B := by
    ext a b
    simp only [fourierDepolMat, Matrix.transpose_apply, Matrix.of_apply]
    congr 2; funext n; ring
  -- 2. Unit trace
  have htr : (fourierDepolMat B).trace = 1 := by
    rw [m37_trace_expand]
    simp only [fourierDepolMat, Matrix.of_apply]
    rw [hunit_reg (fun n => (B *ᵥ n) 0 * (B *ᵥ n) 0),
      hunit_reg (fun n => (B *ᵥ n) 1 * (B *ᵥ n) 1),
      hunit_reg (fun n => (B *ᵥ n) 2 * (B *ᵥ n) 2)]
    have hc : ∀ i : Fin 3, Continuous (fun n : Vec3 =>
        ((B *ᵥ n) i * (B *ᵥ n) i) / max εB (vecSqNorm (B *ᵥ n))) := fun i =>
      (((continuous_apply i).comp hcont_mulVec).mul ((continuous_apply i).comp hcont_mulVec)).div
        hcont_den_reg hden_reg_ne
    have hsum :
        unitSphereInt (fun n => (B *ᵥ n) 0 * (B *ᵥ n) 0 / max εB (vecSqNorm (B *ᵥ n))) +
        unitSphereInt (fun n => (B *ᵥ n) 1 * (B *ᵥ n) 1 / max εB (vecSqNorm (B *ᵥ n))) +
        unitSphereInt (fun n => (B *ᵥ n) 2 * (B *ᵥ n) 2 / max εB (vecSqNorm (B *ᵥ n))) =
        4 * Real.pi := by
      rw [← m37_unitSphereInt_add (hc 0) (hc 1),
        ← m37_unitSphereInt_add (m37_cont_add (hc 0) (hc 1)) (hc 2)]
      have h1 : unitSphereInt (fun n =>
          (B *ᵥ n) 0 * (B *ᵥ n) 0 / max εB (vecSqNorm (B *ᵥ n)) +
          (B *ᵥ n) 1 * (B *ᵥ n) 1 / max εB (vecSqNorm (B *ᵥ n)) +
          (B *ᵥ n) 2 * (B *ᵥ n) 2 / max εB (vecSqNorm (B *ᵥ n))) =
          unitSphereInt (fun _ => (1 : ℝ)) := by
        unfold unitSphereInt
        refine intervalIntegral.integral_congr fun μ hμ => ?_
        refine intervalIntegral.integral_congr fun φ _ => ?_
        dsimp only
        have hsq := hεB _ (m37_sphUnitVec_sqNorm hμ φ)
        have hpos := lt_of_lt_of_le hεB_pos hsq
        rw [max_eq_right hsq]
        have hne : vecSqNorm (B *ᵥ sphUnitVec μ φ) ≠ 0 := ne_of_gt hpos
        rw [m37_vecSqNorm_expand] at hne ⊢
        field_simp [hne]
      rw [h1, m37_unitSphereInt_const]; ring
    have hpi_ne : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
    have hfac :
        1 / (4 * Real.pi) * unitSphereInt (fun n => (B *ᵥ n) 0 * (B *ᵥ n) 0 / max εB (vecSqNorm (B *ᵥ n))) +
        1 / (4 * Real.pi) * unitSphereInt (fun n => (B *ᵥ n) 1 * (B *ᵥ n) 1 / max εB (vecSqNorm (B *ᵥ n))) +
        1 / (4 * Real.pi) * unitSphereInt (fun n => (B *ᵥ n) 2 * (B *ᵥ n) 2 / max εB (vecSqNorm (B *ᵥ n))) =
        1 / (4 * Real.pi) * (
          unitSphereInt (fun n => (B *ᵥ n) 0 * (B *ᵥ n) 0 / max εB (vecSqNorm (B *ᵥ n))) +
          unitSphereInt (fun n => (B *ᵥ n) 1 * (B *ᵥ n) 1 / max εB (vecSqNorm (B *ᵥ n))) +
          unitSphereInt (fun n => (B *ᵥ n) 2 * (B *ᵥ n) 2 / max εB (vecSqNorm (B *ᵥ n)))) := by ring
    rw [hfac, hsum]; field_simp [hpi_ne]
  -- 3. Strict PD and strict upper bound < |v|²
  have hpd : ∀ v : Vec3, 0 < vecSqNorm v →
      0 < quadForm v (fourierDepolMat B) ∧ quadForm v (fourierDepolMat B) < vecSqNorm v := by
    intro v hv
    have hquad_int : quadForm v (fourierDepolMat B) =
        (1 / (4 * Real.pi)) *
          unitSphereInt (fun n => (vecDot v (B *ᵥ n)) ^ 2 / max εB (vecSqNorm (B *ᵥ n))) := by
      have hc_ab : ∀ a b : Fin 3, Continuous (fun n : Vec3 =>
          (v a * v b) * (((B *ᵥ n) a * (B *ᵥ n) b) / max εB (vecSqNorm (B *ᵥ n)))) := fun a b =>
        m37_cont_const_mul (v a * v b)
          ((((continuous_apply a).comp hcont_mulVec).mul ((continuous_apply b).comp hcont_mulVec)).div
            hcont_den_reg hden_reg_ne)
      have hc_row : ∀ a : Fin 3,
          unitSphereInt (fun n => (v a * v 0) * ((B *ᵥ n) a * (B *ᵥ n) 0 / max εB (vecSqNorm (B *ᵥ n)))) +
          unitSphereInt (fun n => (v a * v 1) * ((B *ᵥ n) a * (B *ᵥ n) 1 / max εB (vecSqNorm (B *ᵥ n)))) +
          unitSphereInt (fun n => (v a * v 2) * ((B *ᵥ n) a * (B *ᵥ n) 2 / max εB (vecSqNorm (B *ᵥ n)))) =
          unitSphereInt (fun n =>
            (v a * v 0) * ((B *ᵥ n) a * (B *ᵥ n) 0 / max εB (vecSqNorm (B *ᵥ n))) +
            (v a * v 1) * ((B *ᵥ n) a * (B *ᵥ n) 1 / max εB (vecSqNorm (B *ᵥ n))) +
            (v a * v 2) * ((B *ᵥ n) a * (B *ᵥ n) 2 / max εB (vecSqNorm (B *ᵥ n)))) := fun a => by
        rw [← m37_unitSphereInt_add (hc_ab a 0) (hc_ab a 1),
          ← m37_unitSphereInt_add (m37_cont_add (hc_ab a 0) (hc_ab a 1)) (hc_ab a 2)]
      have hcr : ∀ a : Fin 3, Continuous (fun n : Vec3 =>
          (v a * v 0) * ((B *ᵥ n) a * (B *ᵥ n) 0 / max εB (vecSqNorm (B *ᵥ n))) +
          (v a * v 1) * ((B *ᵥ n) a * (B *ᵥ n) 1 / max εB (vecSqNorm (B *ᵥ n))) +
          (v a * v 2) * ((B *ᵥ n) a * (B *ᵥ n) 2 / max εB (vecSqNorm (B *ᵥ n)))) := fun a =>
        m37_cont_add (m37_cont_add (hc_ab a 0) (hc_ab a 1)) (hc_ab a 2)
      simp only [quadForm, fourierDepolMat, Matrix.of_apply, Fin.sum_univ_three]
      simp_rw [hunit_reg]
      have hpull : ∀ a b : Fin 3,
          v a * ((1 / (4 * Real.pi)) *
            unitSphereInt (fun n => (B *ᵥ n) a * (B *ᵥ n) b / max εB (vecSqNorm (B *ᵥ n)))) * v b =
          (1 / (4 * Real.pi)) *
            unitSphereInt (fun n => (v a * v b) *
              ((B *ᵥ n) a * (B *ᵥ n) b / max εB (vecSqNorm (B *ᵥ n)))) := by
        intro a b; rw [m37_unitSphereInt_const_mul]; ring
      simp_rw [hpull]
      have hadd9 : ∀ x00 x01 x02 x10 x11 x12 x20 x21 x22 c : ℝ,
          c * x00 + c * x01 + c * x02 + (c * x10 + c * x11 + c * x12) +
            (c * x20 + c * x21 + c * x22) =
          c * ((x00 + x01 + x02) + (x10 + x11 + x12) + (x20 + x21 + x22)) := by intros; ring
      rw [hadd9]
      congr 1
      rw [hc_row 0, hc_row 1, hc_row 2,
        ← m37_unitSphereInt_add (hcr 0) (hcr 1),
        ← m37_unitSphereInt_add (m37_cont_add (hcr 0) (hcr 1)) (hcr 2)]
      congr 1; funext n; simp only [m37_vecDot_expand]; ring
    -- Lower bound: 0 < quadForm v N
    have hcont_dot : Continuous (fun n : Vec3 => vecDot v (B *ᵥ n)) :=
      (m37_cont_vecDot v).comp hcont_mulVec
    have hBv_pos : 0 < vecSqNorm (B *ᵥ v) := by
      set nv := Real.sqrt (vecSqNorm v)
      have hnv_pos : 0 < nv := Real.sqrt_pos.mpr hv
      have hunit : vecSqNorm (nv⁻¹ • v) = 1 := by
        have : vecSqNorm (nv⁻¹ • v) = (nv ^ 2)⁻¹ * vecSqNorm v := by
          simp only [m37_vecSqNorm_expand, Pi.smul_apply, smul_eq_mul]; ring
        rw [this, Real.sq_sqrt (le_of_lt hv), inv_mul_cancel₀ (ne_of_gt hv)]
      have hp := hBpos (nv⁻¹ • v) hunit
      have hsc : vecSqNorm (B *ᵥ (nv⁻¹ • v)) = (nv ^ 2)⁻¹ * vecSqNorm (B *ᵥ v) := by
        have hmv : B *ᵥ (nv⁻¹ • v) = nv⁻¹ • (B *ᵥ v) := Matrix.mulVec_smul B nv⁻¹ v
        rw [hmv]; simp only [m37_vecSqNorm_expand, Pi.smul_apply, smul_eq_mul]; ring
      rw [hsc, Real.sq_sqrt (le_of_lt hv)] at hp
      have hinv_pos : 0 < (vecSqNorm v)⁻¹ := inv_pos.mpr hv
      nlinarith
    have hlow : 0 < quadForm v (fourierDepolMat B) := by
      rw [hquad_int]
      refine mul_pos (by positivity) ?_
      set w := B *ᵥ v
      set nw := Real.sqrt (vecSqNorm w)
      have hnw_pos : 0 < nw := Real.sqrt_pos.mpr hBv_pos
      set n₀ : Vec3 := nw⁻¹ • w
      have hn₀ : vecSqNorm n₀ = 1 := by
        have : vecSqNorm n₀ = (nw ^ 2)⁻¹ * vecSqNorm w := by
          simp only [n₀, m37_vecSqNorm_expand, Pi.smul_apply, smul_eq_mul]; ring
        rw [this, Real.sq_sqrt (le_of_lt hBv_pos), inv_mul_cancel₀ (ne_of_gt hBv_pos)]
      have hpos_at : 0 < (vecDot v (B *ᵥ n₀)) ^ 2 / max εB (vecSqNorm (B *ᵥ n₀)) := by
        have hdot : vecDot v (B *ᵥ n₀) = nw := by
          rw [m37_vecDot_mulVec_sym hBsym]
          change vecDot w (nw⁻¹ • w) = nw
          have : vecDot w (nw⁻¹ • w) = nw⁻¹ * vecSqNorm w := by
            simp only [m37_vecDot_expand, m37_vecSqNorm_expand, Pi.smul_apply, smul_eq_mul]; ring
          have hsqw : vecSqNorm w = nw ^ 2 := (Real.sq_sqrt (le_of_lt hBv_pos)).symm
          rw [this, hsqw]
          have hnw_ne : nw ≠ 0 := ne_of_gt hnw_pos
          field_simp [hnw_ne]
        rw [hdot]
        exact div_pos (sq_pos_of_pos hnw_pos) (lt_of_lt_of_le hεB_pos (le_max_left _ _))
      exact m37_unitSphereInt_pos_of_pos_at
        ((hcont_dot.pow 2).div hcont_den_reg hden_reg_ne)
        (fun n => div_nonneg (sq_nonneg _) (le_trans (le_of_lt hεB_pos) (le_max_left _ _)))
        hn₀ hpos_at
    -- Upper bound: quadForm v N < vecSqNorm v
    have hhi : quadForm v (fourierDepolMat B) < vecSqNorm v := by
      have hdiff : vecSqNorm v - quadForm v (fourierDepolMat B) =
          (1 / (4 * Real.pi)) *
            unitSphereInt (fun n =>
              (vecSqNorm v * vecSqNorm (B *ᵥ n) - (vecDot v (B *ᵥ n)) ^ 2) /
                max εB (vecSqNorm (B *ᵥ n))) := by
        rw [hquad_int]
        have hconst : vecSqNorm v = (1 / (4 * Real.pi)) *
            unitSphereInt (fun n =>
              (vecSqNorm v * vecSqNorm (B *ᵥ n)) / max εB (vecSqNorm (B *ᵥ n))) := by
          have heq : unitSphereInt (fun n =>
              (vecSqNorm v * vecSqNorm (B *ᵥ n)) / max εB (vecSqNorm (B *ᵥ n))) =
              unitSphereInt (fun _ => vecSqNorm v) := by
            unfold unitSphereInt
            refine intervalIntegral.integral_congr fun μ hμ => ?_
            refine intervalIntegral.integral_congr fun φ _ => ?_
            dsimp only
            have hsq := hεB _ (m37_sphUnitVec_sqNorm hμ φ)
            have hne : vecSqNorm (B *ᵥ sphUnitVec μ φ) ≠ 0 := ne_of_gt (lt_of_lt_of_le hεB_pos hsq)
            rw [max_eq_right hsq, mul_div_cancel_right₀ _ hne]
          rw [heq, m37_unitSphereInt_const]
          have hpi_ne : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
          field_simp [hpi_ne]
        nth_rw 1 [hconst]
        rw [← mul_sub]
        congr 1
        have hc1 : Continuous (fun n : Vec3 =>
            (vecSqNorm v * vecSqNorm (B *ᵥ n)) / max εB (vecSqNorm (B *ᵥ n))) :=
          (continuous_const.mul hcont_sq).div hcont_den_reg hden_reg_ne
        have hc2 : Continuous (fun n : Vec3 =>
            -((vecDot v (B *ᵥ n)) ^ 2 / max εB (vecSqNorm (B *ᵥ n)))) :=
          ((hcont_dot.pow 2).div hcont_den_reg hden_reg_ne).neg
        have hneg : -unitSphereInt (fun n => (vecDot v (B *ᵥ n)) ^ 2 / max εB (vecSqNorm (B *ᵥ n))) =
            unitSphereInt (fun n => -((vecDot v (B *ᵥ n)) ^ 2 / max εB (vecSqNorm (B *ᵥ n)))) := by
          have := m37_unitSphereInt_const_mul (-1 : ℝ)
            (fun n => (vecDot v (B *ᵥ n)) ^ 2 / max εB (vecSqNorm (B *ᵥ n)))
          simpa using this.symm
        rw [sub_eq_add_neg, hneg, ← m37_unitSphereInt_add hc1 hc2]
        congr 1; funext n; ring
      -- Construct explicit unit vector n₁ orthogonal to w = B *ᵥ v
      set w := B *ᵥ v
      have hex_perp : ∃ u : Vec3, 0 < vecSqNorm u ∧ vecDot w u = 0 := by
        by_cases h01 : w 0 = 0 ∧ w 1 = 0
        · refine ⟨![1, 0, 0], ?_, ?_⟩
          · simp [m37_vecSqNorm_expand]
          · simp [m37_vecDot_expand, h01.1, h01.2]
        · refine ⟨![-w 1, w 0, 0], ?_, ?_⟩
          · have hpos01 : 0 < w 0 ^ 2 + w 1 ^ 2 := by
              by_contra hle; push Not at hle
              exact h01 ⟨by nlinarith, by nlinarith⟩
            simp only [m37_vecSqNorm_expand, Matrix.cons_val_zero, Matrix.cons_val_one,
              Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
            nlinarith
          · simp [m37_vecDot_expand]; ring
      obtain ⟨u, hu_pos, hwu⟩ := hex_perp
      set nu := Real.sqrt (vecSqNorm u)
      have hnu_pos : 0 < nu := Real.sqrt_pos.mpr hu_pos
      set n₁ : Vec3 := nu⁻¹ • u
      have hn₁ : vecSqNorm n₁ = 1 := by
        have : vecSqNorm n₁ = (nu ^ 2)⁻¹ * vecSqNorm u := by
          simp only [n₁, m37_vecSqNorm_expand, Pi.smul_apply, smul_eq_mul]; ring
        rw [this, Real.sq_sqrt (le_of_lt hu_pos), inv_mul_cancel₀ (ne_of_gt hu_pos)]
      have hdot0 : vecDot v (B *ᵥ n₁) = 0 := by
        rw [m37_vecDot_mulVec_sym hBsym]
        change vecDot w (nu⁻¹ • u) = 0
        have : vecDot w (nu⁻¹ • u) = nu⁻¹ * vecDot w u := by
          simp only [m37_vecDot_expand, Pi.smul_apply, smul_eq_mul]; ring
        rw [this, hwu, mul_zero]
      have hpos_diff : 0 < unitSphereInt (fun n =>
          (vecSqNorm v * vecSqNorm (B *ᵥ n) - (vecDot v (B *ᵥ n)) ^ 2) /
            max εB (vecSqNorm (B *ᵥ n))) := by
        refine m37_unitSphereInt_pos_of_pos_at
          (((continuous_const.mul hcont_sq).sub (hcont_dot.pow 2)).div hcont_den_reg hden_reg_ne)
          (fun n => div_nonneg (by have := m37_vecDot_sq_le v (B *ᵥ n); linarith)
            (le_trans (le_of_lt hεB_pos) (le_max_left _ _)))
          hn₁ ?_
        rw [hdot0, sq, mul_zero, sub_zero]
        exact div_pos (mul_pos hv (hBpos n₁ hn₁)) (lt_of_lt_of_le hεB_pos (le_max_left _ _))
      have hdiff_pos : 0 < vecSqNorm v - quadForm v (fourierDepolMat B) := by
        rw [hdiff]; exact mul_pos (by positivity) hpos_diff
      linarith
    exact ⟨hlow, hhi⟩
  exact ⟨hsym, htr, hpd⟩

-- Full O(3) equivariance of Carlson partial depolarizing tensor (including det R = -1 reflections!)
private lemma m37_carlsonDepolPartial_ortho {M R : Mat3} {L : ℝ}
    (hR : Rᵀ * R = 1) (hL : 0 ≤ L)
    (hdet : ∀ s ∈ Set.Icc (0 : ℝ) L, Matrix.det (s • M + (1 : Mat3)) ≠ 0)
    (hcont : ∀ a b : Fin 3, ContinuousOn (fun s : ℝ => carlsonDepolIntegrand M s a b) (Set.Icc 0 L)) :
    carlsonDepolPartial L (R * M * Rᵀ) = R * carlsonDepolPartial L M * Rᵀ := by
  have hRRt : R * Rᵀ = 1 := m37_ortho_mul_transpose hR
  have hdetR2 : (Matrix.det R) ^ 2 = 1 := by
    have h1 : Matrix.det (Rᵀ * R) = 1 := by rw [hR, Matrix.det_one]
    rw [Matrix.det_mul, Matrix.det_transpose] at h1
    nlinarith
  have hpt : ∀ s ∈ Set.Icc (0 : ℝ) L,
      carlsonDepolIntegrand (R * M * Rᵀ) s = R * carlsonDepolIntegrand M s * Rᵀ := by
    intro s hs
    unfold carlsonDepolIntegrand
    dsimp only
    set A := s • M + (1 : Mat3)
    have hA_conj : s • (R * M * Rᵀ) + (1 : Mat3) = R * A * Rᵀ := by
      dsimp only [A]
      rw [Matrix.mul_add, Matrix.add_mul, Matrix.mul_one, hRRt, Matrix.mul_smul, Matrix.smul_mul]
    rw [hA_conj]
    have hdet_eq : Matrix.det (R * A * Rᵀ) = Matrix.det A := by
      rw [Matrix.det_mul, Matrix.det_mul, Matrix.det_transpose]
      have : Matrix.det R * Matrix.det A * Matrix.det R = (Matrix.det R) ^ 2 * Matrix.det A := by ring
      rw [this, hdetR2, one_mul]
    have hA_inv : A * A⁻¹ = 1 := Matrix.mul_nonsing_inv A (isUnit_iff_ne_zero.mpr (hdet s hs))
    have hconj_inv : (R * A * Rᵀ)⁻¹ = R * A⁻¹ * Rᵀ := by
      refine Matrix.inv_eq_right_inv ?_
      calc (R * A * Rᵀ) * (R * A⁻¹ * Rᵀ)
          = R * A * (Rᵀ * R) * A⁻¹ * Rᵀ := by noncomm_ring
        _ = R * A * 1 * A⁻¹ * Rᵀ := by rw [hR]
        _ = R * (A * A⁻¹) * Rᵀ := by noncomm_ring
        _ = R * 1 * Rᵀ := by rw [hA_inv]
        _ = 1 := by rw [Matrix.mul_one, hRRt]
    rw [hdet_eq, hconj_inv]
    have hprod : R * A⁻¹ * Rᵀ * (R * M * Rᵀ) = R * (A⁻¹ * M) * Rᵀ := by
      calc R * A⁻¹ * Rᵀ * (R * M * Rᵀ)
          = R * A⁻¹ * (Rᵀ * R) * M * Rᵀ := by noncomm_ring
        _ = R * A⁻¹ * 1 * M * Rᵀ := by rw [hR]
        _ = R * (A⁻¹ * M) * Rᵀ := by noncomm_ring
    rw [hprod, Matrix.mul_smul, Matrix.smul_mul]
  ext a b
  simp only [carlsonDepolPartial, Matrix.of_apply, Matrix.mul_apply, Matrix.transpose_apply]
  have hcongr : ∀ s ∈ Set.uIcc (0 : ℝ) L,
      carlsonDepolIntegrand (R * M * Rᵀ) s a b =
      ∑ k : Fin 3, ∑ l : Fin 3, (R a l * R b k) * carlsonDepolIntegrand M s l k := by
    intro s hs
    have hs' : s ∈ Set.Icc (0 : ℝ) L := by simpa [Set.uIcc_of_le hL] using hs
    rw [hpt s hs']
    simp only [Matrix.mul_apply, Matrix.transpose_apply, Fin.sum_univ_three]
    ring
  rw [intervalIntegral.integral_congr hcongr]
  have hint_kl : ∀ k l : Fin 3,
      IntervalIntegrable (fun s => (R a l * R b k) * carlsonDepolIntegrand M s l k)
        MeasureTheory.volume 0 L := fun k l =>
    ((continuousOn_const.mul (hcont l k)).intervalIntegrable_of_Icc hL)
  have hint_sum : ∀ k : Fin 3,
      IntervalIntegrable (fun s => ∑ l : Fin 3, (R a l * R b k) * carlsonDepolIntegrand M s l k)
        MeasureTheory.volume 0 L := fun k => by
    have h3 : (fun s => ∑ l : Fin 3, (R a l * R b k) * carlsonDepolIntegrand M s l k) =
        fun s => (R a 0 * R b k) * carlsonDepolIntegrand M s 0 k +
          (R a 1 * R b k) * carlsonDepolIntegrand M s 1 k +
          (R a 2 * R b k) * carlsonDepolIntegrand M s 2 k := by
      funext s; simp only [Fin.sum_univ_three]
    rw [h3]
    exact (m37_contOn_add
      (m37_contOn_add (m37_contOn_const_mul _ (hcont 0 k)) (m37_contOn_const_mul _ (hcont 1 k)))
      (m37_contOn_const_mul _ (hcont 2 k))).intervalIntegrable_of_Icc hL
  rw [intervalIntegral.integral_finsetSum (f := fun k s => ∑ l : Fin 3, (R a l * R b k) * carlsonDepolIntegrand M s l k)
      (fun k _ => hint_sum k)]
  have hinner : ∀ k : Fin 3,
      (∫ s in (0 : ℝ)..L, ∑ l : Fin 3, (R a l * R b k) * carlsonDepolIntegrand M s l k) =
      (∑ l : Fin 3, R a l * ∫ s in (0 : ℝ)..L, carlsonDepolIntegrand M s l k) * R b k := by
    intro k
    rw [intervalIntegral.integral_finsetSum (f := fun l s => (R a l * R b k) * carlsonDepolIntegrand M s l k)
      (fun l _ => hint_kl k l)]
    simp_rw [intervalIntegral.integral_const_mul, Fin.sum_univ_three]
    ring
  simp_rw [hinner]

-- Diagonal Carlson trace identity via 1-line Jacobi FTC & exact limit → 1
private lemma m37_carlsonDepol_diag_trace {l0 l1 l2 : ℝ} (hl0 : 0 < l0) (hl1 : 0 < l1) (hl2 : 0 < l2) :
    let D := Matrix.diagonal ![l0, l1, l2]
    (∀ (L : ℝ), 0 ≤ L →
      (∀ s ∈ Set.Icc (0 : ℝ) L, Matrix.det (s • D + (1 : Mat3)) ≠ 0) ∧
      (∀ a b : Fin 3, ContinuousOn (fun s => carlsonDepolIntegrand D s a b) (Set.Icc 0 L)) ∧
      (carlsonDepolPartial L D).trace =
        1 - 1 / Real.sqrt ((L * l0 + 1) * (L * l1 + 1) * (L * l2 + 1))) ∧
    Tendsto (fun L : ℝ => (carlsonDepolPartial L D).trace) atTop (nhds 1) := by
  dsimp only
  set D := Matrix.diagonal ![l0, l1, l2]
  have hdiag_inv : ∀ s : ℝ, 0 ≤ s →
      let A := s • D + (1 : Mat3)
      Matrix.det A = (s * l0 + 1) * (s * l1 + 1) * (s * l2 + 1) ∧
      0 < Matrix.det A ∧
      A⁻¹ * D = Matrix.diagonal ![l0 / (s * l0 + 1), l1 / (s * l1 + 1), l2 / (s * l2 + 1)] := by
    intro s hs
    dsimp only
    have hA_diag : s • D + (1 : Mat3) = Matrix.diagonal ![s * l0 + 1, s * l1 + 1, s * l2 + 1] := by
      ext i j; fin_cases i <;> fin_cases j <;> simp [D, Matrix.diagonal]
    have hp0 : 0 < s * l0 + 1 := by nlinarith
    have hp1 : 0 < s * l1 + 1 := by nlinarith
    have hp2 : 0 < s * l2 + 1 := by nlinarith
    have hdet : Matrix.det (s • D + (1 : Mat3)) = (s * l0 + 1) * (s * l1 + 1) * (s * l2 + 1) := by
      rw [hA_diag, Matrix.det_diagonal, Fin.prod_univ_three]
      simp [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
        Matrix.tail_cons]
    have hinv : (s • D + (1 : Mat3))⁻¹ =
        Matrix.diagonal ![(s * l0 + 1)⁻¹, (s * l1 + 1)⁻¹, (s * l2 + 1)⁻¹] := by
      refine Matrix.inv_eq_right_inv ?_
      rw [hA_diag, Matrix.diagonal_mul_diagonal]
      ext i j; fin_cases i <;> fin_cases j <;>
        simp [Matrix.diagonal, mul_inv_cancel₀ (ne_of_gt hp0),
          mul_inv_cancel₀ (ne_of_gt hp1), mul_inv_cancel₀ (ne_of_gt hp2)]
    refine ⟨hdet, by rw [hdet]; positivity, ?_⟩
    rw [hinv]
    dsimp only [D]
    rw [Matrix.diagonal_mul_diagonal]
    ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.diagonal, div_eq_inv_mul]
  have hpart : ∀ L : ℝ, 0 ≤ L →
      (∀ s ∈ Set.Icc (0 : ℝ) L, Matrix.det (s • D + (1 : Mat3)) ≠ 0) ∧
      (∀ a b : Fin 3, ContinuousOn (fun s => carlsonDepolIntegrand D s a b) (Set.Icc 0 L)) ∧
      (carlsonDepolPartial L D).trace =
        1 - 1 / Real.sqrt ((L * l0 + 1) * (L * l1 + 1) * (L * l2 + 1)) := by
    intro L hL
    have hdet_ne : ∀ s ∈ Set.Icc (0 : ℝ) L, Matrix.det (s • D + (1 : Mat3)) ≠ 0 :=
      fun s hs => ne_of_gt (hdiag_inv s hs.1).2.1
    have hcont : ∀ a b : Fin 3,
        ContinuousOn (fun s => carlsonDepolIntegrand D s a b) (Set.Icc 0 L) := by
      intro a b
      have heq : Set.EqOn (fun s => carlsonDepolIntegrand D s a b)
          (fun s => (1 / (2 * Real.sqrt ((s * l0 + 1) * (s * l1 + 1) * (s * l2 + 1)))) *
            (Matrix.diagonal ![l0 / (s * l0 + 1), l1 / (s * l1 + 1), l2 / (s * l2 + 1)] a b))
          (Set.Icc 0 L) := by
        intro s hs
        obtain ⟨hdet, _, hinv⟩ := hdiag_inv s hs.1
        simp only [carlsonDepolIntegrand, Matrix.smul_apply, smul_eq_mul, hdet, hinv]
      refine ContinuousOn.congr ?_ heq
      have hsq_ne : ∀ s ∈ Set.Icc (0 : ℝ) L,
          2 * Real.sqrt ((s * l0 + 1) * (s * l1 + 1) * (s * l2 + 1)) ≠ 0 := fun s hs => by
        have hpos : 0 < (s * l0 + 1) * (s * l1 + 1) * (s * l2 + 1) := by
          have : 0 < s * l0 + 1 := by nlinarith [hs.1]
          have : 0 < s * l1 + 1 := by nlinarith [hs.1]
          have : 0 < s * l2 + 1 := by nlinarith [hs.1]
          positivity
        exact ne_of_gt (mul_pos (by norm_num) (Real.sqrt_pos.mpr hpos))
      have hfac : ContinuousOn (fun s : ℝ =>
          1 / (2 * Real.sqrt ((s * l0 + 1) * (s * l1 + 1) * (s * l2 + 1)))) (Set.Icc 0 L) :=
        continuousOn_const.div (by fun_prop : Continuous fun s : ℝ =>
          2 * Real.sqrt ((s * l0 + 1) * (s * l1 + 1) * (s * l2 + 1))).continuousOn hsq_ne
      refine hfac.mul ?_
      fin_cases a <;> fin_cases b <;> simp only [Matrix.diagonal, Matrix.of_apply, ↓reduceIte]
      · exact continuousOn_const.div (by fun_prop : Continuous fun s : ℝ => s * l0 + 1).continuousOn
          (fun s hs => ne_of_gt (by nlinarith [hs.1]))
      · exact continuousOn_const
      · exact continuousOn_const
      · exact continuousOn_const
      · exact continuousOn_const.div (by fun_prop : Continuous fun s : ℝ => s * l1 + 1).continuousOn
          (fun s hs => ne_of_gt (by nlinarith [hs.1]))
      · exact continuousOn_const
      · exact continuousOn_const
      · exact continuousOn_const
      · exact continuousOn_const.div (by fun_prop : Continuous fun s : ℝ => s * l2 + 1).continuousOn
          (fun s hs => ne_of_gt (by nlinarith [hs.1]))
    refine ⟨hdet_ne, hcont, ?_⟩
    rw [m37_trace_expand]
    simp only [carlsonDepolPartial, Matrix.of_apply]
    rw [← intervalIntegral.integral_add ((hcont 0 0).intervalIntegrable_of_Icc hL)
        ((hcont 1 1).intervalIntegrable_of_Icc hL),
      ← intervalIntegral.integral_add
        ((m37_contOn_add (hcont 0 0) (hcont 1 1)).intervalIntegrable_of_Icc hL)
        ((hcont 2 2).intervalIntegrable_of_Icc hL)]
    set P : ℝ → ℝ := fun s => (s * l0 + 1) * (s * l1 + 1) * (s * l2 + 1)
    have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
      (f := fun s => -(1 / Real.sqrt (P s)))
      (f' := fun s => carlsonDepolIntegrand D s 0 0 + carlsonDepolIntegrand D s 1 1 +
        carlsonDepolIntegrand D s 2 2)
      (a := 0) (b := L)
      (fun s hs => by
        have hs' : 0 ≤ s := (Set.uIcc_of_le hL ▸ hs).1
        have hp0 : 0 < s * l0 + 1 := by nlinarith
        have hp1 : 0 < s * l1 + 1 := by nlinarith
        have hp2 : 0 < s * l2 + 1 := by nlinarith
        have hPpos : 0 < P s := by dsimp only [P]; positivity
        have hP' : HasDerivAt P
            (l0 * (s * l1 + 1) * (s * l2 + 1) + (s * l0 + 1) * l1 * (s * l2 + 1) +
              (s * l0 + 1) * (s * l1 + 1) * l2) s := by
          have h0 : HasDerivAt (fun x : ℝ => x * l0 + 1) l0 s := by
            simpa using ((hasDerivAt_id s).mul_const l0).add_const (1 : ℝ)
          have h1 : HasDerivAt (fun x : ℝ => x * l1 + 1) l1 s := by
            simpa using ((hasDerivAt_id s).mul_const l1).add_const (1 : ℝ)
          have h2 : HasDerivAt (fun x : ℝ => x * l2 + 1) l2 s := by
            simpa using ((hasDerivAt_id s).mul_const l2).add_const (1 : ℝ)
          refine ((h0.mul h1).mul h2).congr_deriv ?_
          simp only [Pi.mul_apply]; ring
        have hsq' := (m37_hasDerivAt_sqrt_pos hPpos).comp s hP'
        have hinv' := (hsq'.inv (ne_of_gt (Real.sqrt_pos.mpr hPpos))).neg
        have hrew_f : (fun x => -(1 / Real.sqrt (P x))) = fun x => -((Real.sqrt (P x))⁻¹) := by
          funext x; simp [one_div]
        rw [hrew_f]
        refine hinv'.congr_deriv ?_
        obtain ⟨hdet, _, hinv⟩ := hdiag_inv s hs'
        simp only [carlsonDepolIntegrand, Matrix.smul_apply, smul_eq_mul, hdet, hinv,
          Matrix.diagonal, Matrix.of_apply, ↓reduceIte, Matrix.cons_val_zero, Matrix.cons_val_one,
          Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, Function.comp_apply]
        have hsqP : Real.sqrt (P s) ^ 2 = P s := Real.sq_sqrt (le_of_lt hPpos)
        have hsq_ne : Real.sqrt (P s) ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hPpos)
        have hp0_ne : s * l0 + 1 ≠ 0 := ne_of_gt hp0
        have hp1_ne : s * l1 + 1 ≠ 0 := ne_of_gt hp1
        have hp2_ne : s * l2 + 1 ≠ 0 := ne_of_gt hp2
        rw [hsqP]
        dsimp only [P] at hsq_ne ⊢
        field_simp [hsq_ne, hp0_ne, hp1_ne, hp2_ne])
      ((m37_contOn_add (m37_contOn_add (hcont 0 0) (hcont 1 1)) (hcont 2 2)).intervalIntegrable_of_Icc hL)
    rw [hftc]
    have hP0 : P 0 = 1 := by dsimp only [P]; ring
    rw [hP0, Real.sqrt_one]; dsimp only [P]; ring
  refine ⟨hpart, ?_⟩
  -- Limit as L → +∞: 1 - 1 / √((L l0 + 1)(L l1 + 1)(L l2 + 1)) → 1
  have htend_inv : Tendsto
      (fun L : ℝ => 1 / Real.sqrt ((L * l0 + 1) * (L * l1 + 1) * (L * l2 + 1))) atTop (nhds 0) := by
    rw [Metric.tendsto_atTop]
    intro ε hε
    refine ⟨max 0 (1 / (ε ^ 2 * l0)), fun L hL => ?_⟩
    have hL0 : 0 ≤ L := le_trans (le_max_left _ _) hL
    have hL1 : 1 / (ε ^ 2 * l0) ≤ L := le_trans (le_max_right _ _) hL
    have hP_ge : 1 / ε ^ 2 < (L * l0 + 1) * (L * l1 + 1) * (L * l2 + 1) := by
      have h1 : 1 / ε ^ 2 ≤ L * l0 := by
        have := mul_le_mul_of_nonneg_right hL1 (le_of_lt hl0)
        have hε_ne : ε ≠ 0 := ne_of_gt hε
        have hl0_ne : l0 ≠ 0 := ne_of_gt hl0
        have heq : 1 / (ε ^ 2 * l0) * l0 = 1 / ε ^ 2 := by field_simp [hε_ne, hl0_ne]
        linarith
      have h2 : 1 ≤ L * l1 + 1 := by nlinarith
      have h3 : 1 ≤ L * l2 + 1 := by nlinarith
      have hpos1 : 0 < L * l0 + 1 := by nlinarith
      nlinarith [mul_le_mul h2 h3 (by norm_num) (by linarith)]
    have hP_pos : 0 < (L * l0 + 1) * (L * l1 + 1) * (L * l2 + 1) :=
      lt_trans (by positivity) hP_ge
    have hsq_gt : 1 / ε < Real.sqrt ((L * l0 + 1) * (L * l1 + 1) * (L * l2 + 1)) := by
      have := Real.sqrt_lt_sqrt (by positivity : (0 : ℝ) ≤ 1 / ε ^ 2) hP_ge
      rwa [Real.sqrt_div (by norm_num), Real.sqrt_one, Real.sqrt_sq (le_of_lt hε)] at this
    rw [Real.dist_eq, sub_zero, abs_of_pos (by positivity)]
    have hsq_pos : 0 < Real.sqrt ((L * l0 + 1) * (L * l1 + 1) * (L * l2 + 1)) :=
      Real.sqrt_pos.mpr hP_pos
    rw [div_lt_iff₀ hsq_pos]
    have h1 := (div_lt_iff₀ hε).mp hsq_gt
    linarith
  have h1 := (tendsto_const_nhds (x := (1 : ℝ))).sub htend_inv
  rw [sub_zero] at h1
  refine h1.congr' ?_
  filter_upwards [eventually_ge_atTop (0 : ℝ)] with L hL
  exact (hpart L hL).2.2.symm

-- Exact closed-form spheroidal Fourier evaluation: fourierDepolMat B = Nsph & 0 < Nz < 1
private lemma m37_spheroidal_fourier {Λ : ℝ} (hΛ : 0 < Λ) :
    let B := Matrix.diagonal ![1, 1, Λ⁻¹]
    let Nsph := Matrix.diagonal ![(1 - spheroidalNz Λ) / 2, (1 - spheroidalNz Λ) / 2, spheroidalNz Λ]
    fourierDepolMat B = Nsph ∧ 0 < spheroidalNz Λ ∧ spheroidalNz Λ < 1 := by
  dsimp only
  set B := Matrix.diagonal ![1, 1, Λ⁻¹]
  set Nsph := Matrix.diagonal ![(1 - spheroidalNz Λ) / 2, (1 - spheroidalNz Λ) / 2, spheroidalNz Λ]
  have hΛ_ne : Λ ≠ 0 := ne_of_gt hΛ
  have hΛ2_pos : 0 < Λ ^ 2 := sq_pos_of_pos hΛ
  have hBsym : Bᵀ = B := by ext i j; fin_cases i <;> fin_cases j <;> simp [B, Matrix.diagonal]
  have hBpos : ∀ v : Vec3, vecSqNorm v = 1 → 0 < vecSqNorm (B *ᵥ v) := by
    intro v hv
    have hv' : v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2 = 1 := by simpa [m37_vecSqNorm_expand] using hv
    have hbv : vecSqNorm (B *ᵥ v) = v 0 ^ 2 + v 1 ^ 2 + (Λ⁻¹ * v 2) ^ 2 := by
      simp [B, m37_vecSqNorm_expand, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
    rw [hbv]
    have hinv_pos : 0 < (Λ⁻¹) ^ 2 := by positivity
    by_cases h2 : v 2 = 0
    · rw [h2] at hv' ⊢; nlinarith only [hv']
    · have : 0 < (Λ⁻¹ * v 2) ^ 2 := sq_pos_of_ne_zero (mul_ne_zero (inv_ne_zero hΛ_ne) h2)
      nlinarith only [this, sq_nonneg (v 0), sq_nonneg (v 1)]
  obtain ⟨_, htrF, hpdF⟩ := m37_fourierDepol_props hBsym hBpos
  -- Step 1: Exact evaluation of fourierDepolMat B 2 2 = spheroidalNz Λ
  have hF22 : fourierDepolMat B 2 2 = spheroidalNz Λ := by
    have hpt : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1, ∀ φ : ℝ,
        ((B *ᵥ sphUnitVec μ φ) 2 * (B *ᵥ sphUnitVec μ φ) 2) / vecSqNorm (B *ᵥ sphUnitVec μ φ) =
        μ ^ 2 / (Λ ^ 2 - (Λ ^ 2 - 1) * μ ^ 2) := by
      intro μ hμ φ
      have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
      have hsq : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith only [hμ'.1, hμ'.2])
      have hcs := Real.sin_sq_add_cos_sq φ
      have hvec : (B *ᵥ sphUnitVec μ φ) 0 = Real.sqrt (1 - μ ^ 2) * Real.cos φ ∧
          (B *ᵥ sphUnitVec μ φ) 1 = Real.sqrt (1 - μ ^ 2) * Real.sin φ ∧
          (B *ᵥ sphUnitVec μ φ) 2 = Λ⁻¹ * μ := by
        simp [B, sphUnitVec, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
      have hden_eq : vecSqNorm (B *ᵥ sphUnitVec μ φ) =
          (Λ ^ 2 - (Λ ^ 2 - 1) * μ ^ 2) / Λ ^ 2 := by
        rw [m37_vecSqNorm_expand, hvec.1, hvec.2.1, hvec.2.2]
        have h1 : (Real.sqrt (1 - μ ^ 2) * Real.cos φ) ^ 2 +
            (Real.sqrt (1 - μ ^ 2) * Real.sin φ) ^ 2 = 1 - μ ^ 2 := by
          calc (Real.sqrt (1 - μ ^ 2) * Real.cos φ) ^ 2 + (Real.sqrt (1 - μ ^ 2) * Real.sin φ) ^ 2
              = Real.sqrt (1 - μ ^ 2) ^ 2 * (Real.sin φ ^ 2 + Real.cos φ ^ 2) := by ring
            _ = (1 - μ ^ 2) * 1 := by rw [hsq, hcs]
            _ = 1 - μ ^ 2 := mul_one _
        rw [h1]; field_simp [hΛ_ne]; ring
      rw [hvec.2.2, hden_eq]
      have hden_pos : 0 < Λ ^ 2 - (Λ ^ 2 - 1) * μ ^ 2 := by
        have : Λ ^ 2 - (Λ ^ 2 - 1) * μ ^ 2 = Λ ^ 2 * (1 - μ ^ 2) + μ ^ 2 := by ring
        rw [this]
        have h1m : 0 ≤ 1 - μ ^ 2 := by nlinarith only [hμ'.1, hμ'.2]
        by_cases hm : μ = 0
        · rw [hm]; nlinarith only [hΛ2_pos]
        · nlinarith only [hΛ2_pos, h1m, sq_pos_of_ne_zero hm]
      have hden_ne : Λ ^ 2 - (Λ ^ 2 - 1) * μ ^ 2 ≠ 0 := ne_of_gt hden_pos
      field_simp [hΛ_ne, hden_ne]
    have hreduce : fourierDepolMat B 2 2 =
        (1 / 2 : ℝ) * ∫ μ in (-1 : ℝ)..1, μ ^ 2 / (Λ ^ 2 - (Λ ^ 2 - 1) * μ ^ 2) := by
      simp only [fourierDepolMat, Matrix.of_apply, unitSphereInt]
      have hcongr : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
          (∫ φ in (0 : ℝ)..(2 * Real.pi),
            ((B *ᵥ sphUnitVec μ φ) 2 * (B *ᵥ sphUnitVec μ φ) 2) / vecSqNorm (B *ᵥ sphUnitVec μ φ)) =
          (2 * Real.pi) * (μ ^ 2 / (Λ ^ 2 - (Λ ^ 2 - 1) * μ ^ 2)) := by
        intro μ hμ
        rw [intervalIntegral.integral_congr (fun φ _ => hpt μ hμ φ),
          intervalIntegral.integral_const, smul_eq_mul]; ring
      rw [intervalIntegral.integral_congr hcongr, intervalIntegral.integral_const_mul]
      have hpi_ne : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
      have hfac : (1 / (4 * Real.pi)) * (2 * Real.pi) = (1 / 2 : ℝ) := by field_simp [hpi_ne]; ring
      rw [← mul_assoc, hfac]
    rw [hreduce]
    unfold spheroidalNz
    by_cases h1 : Λ = 1
    · simp only [h1, ↓reduceIte]
      have heq : (fun μ : ℝ => μ ^ 2 / ((1 : ℝ) ^ 2 - ((1 : ℝ) ^ 2 - 1) * μ ^ 2)) = fun μ => μ ^ 2 := by
        funext μ; ring
      rw [heq, m37_int_mu_pow 2]; norm_num
    · simp only [h1, ↓reduceIte]
      by_cases hgt : 1 < Λ
      · simp only [hgt, ↓reduceIte]
        set e := Real.sqrt (1 - 1 / Λ ^ 2)
        have he2 : e ^ 2 = 1 - 1 / Λ ^ 2 := Real.sq_sqrt (by
          rw [sub_nonneg, div_le_one hΛ2_pos]; nlinarith only [hgt])
        have he_pos : 0 < e := Real.sqrt_pos.mpr (by
          rw [sub_pos, div_lt_one hΛ2_pos]; nlinarith only [hgt])
        have he_lt1 : e < 1 := by
          have : 1 - 1 / Λ ^ 2 < 1 := by linarith only [div_pos zero_lt_one hΛ2_pos]
          rw [← Real.sqrt_one]; exact Real.sqrt_lt_sqrt (by linarith only [he2, sq_nonneg e]) this
        have hΛ2m1_pos : 0 < Λ ^ 2 - 1 := by nlinarith only [hgt]
        have hΛ2m1_ne : Λ ^ 2 - 1 ≠ 0 := ne_of_gt hΛ2m1_pos
        have he_ne : e ≠ 0 := ne_of_gt he_pos
        have hcont : ContinuousOn (fun μ : ℝ => μ ^ 2 / (Λ ^ 2 - (Λ ^ 2 - 1) * μ ^ 2)) (Set.Icc (-1) 1) := by
          refine (continuous_pow 2).continuousOn.div
            (continuous_const.sub (continuous_const.mul (continuous_pow 2))).continuousOn fun μ hμ => ?_
          have : Λ ^ 2 - (Λ ^ 2 - 1) * μ ^ 2 = Λ ^ 2 * (1 - μ ^ 2) + μ ^ 2 := by ring
          rw [this]
          have h1m : 0 ≤ 1 - μ ^ 2 := by nlinarith only [hμ.1, hμ.2]
          by_cases hm : μ = 0
          · rw [hm]; exact ne_of_gt (by nlinarith only [hΛ2_pos])
          · exact ne_of_gt (by nlinarith only [hΛ2_pos, h1m, sq_pos_of_ne_zero hm])
        have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
          (f := fun μ => (1 / (Λ ^ 2 - 1)) * (Real.log ((1 + e * μ) / (1 - e * μ)) / (2 * e) - μ))
          (f' := fun μ => μ ^ 2 / (Λ ^ 2 - (Λ ^ 2 - 1) * μ ^ 2))
          (a := -1) (b := 1)
          (fun μ hμ => by
            have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
            have h1p : 0 < 1 + e * μ := by nlinarith only [he_pos, he_lt1, hμ'.1, hμ'.2]
            have h1m : 0 < 1 - e * μ := by nlinarith only [he_pos, he_lt1, hμ'.1, hμ'.2]
            have hq_pos : 0 < (1 + e * μ) / (1 - e * μ) := div_pos h1p h1m
            have hnum : HasDerivAt (fun x : ℝ => 1 + e * x) e μ := by
              simpa using ((hasDerivAt_id μ).const_mul e).const_add (1 : ℝ)
            have hden : HasDerivAt (fun x : ℝ => 1 - e * x) (-e) μ := by
              simpa using ((hasDerivAt_id μ).const_mul e).const_sub (1 : ℝ)
            have hq : HasDerivAt (fun x : ℝ => (1 + e * x) / (1 - e * x))
                (2 * e / (1 - e * μ) ^ 2) μ := by
              refine (hnum.div hden (ne_of_gt h1m)).congr_deriv ?_
              field_simp [ne_of_gt h1m]; ring
            have hlogd := (F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_log_pos hq_pos).comp μ hq
            have hsub := ((hlogd.div_const (2 * e)).sub (hasDerivAt_id μ)).const_mul (1 / (Λ ^ 2 - 1))
            refine hsub.congr_deriv ?_
            have h1p_ne : 1 + e * μ ≠ 0 := ne_of_gt h1p
            have h1m_ne : 1 - e * μ ≠ 0 := ne_of_gt h1m
            have hden_eq : Λ ^ 2 - (Λ ^ 2 - 1) * μ ^ 2 = Λ ^ 2 * (1 - e ^ 2 * μ ^ 2) := by
              rw [he2]; field_simp [hΛ_ne]
            have hden_ne : Λ ^ 2 - (Λ ^ 2 - 1) * μ ^ 2 ≠ 0 := by
              rw [hden_eq]; exact mul_ne_zero (ne_of_gt hΛ2_pos) (by
                have : 1 - e ^ 2 * μ ^ 2 = (1 - e * μ) * (1 + e * μ) := by ring
                rw [this]; exact mul_ne_zero h1m_ne h1p_ne)
            rw [hden_eq]
            have he2_mul : Λ ^ 2 * e ^ 2 = Λ ^ 2 - 1 := by rw [he2]; field_simp [hΛ_ne]
            have h1me2 : 1 - e ^ 2 * μ ^ 2 = (1 - e * μ) * (1 + e * μ) := by ring
            rw [h1me2]
            field_simp [h1p_ne, h1m_ne, he_ne, hΛ2m1_ne, hΛ_ne]
            linear_combination μ ^ 2 * he2_mul)
          (hcont.intervalIntegrable_of_Icc (by norm_num))
        rw [hftc]
        have hlog_inv : Real.log ((1 + e * (-1)) / (1 - e * (-1))) = -Real.log ((1 + e) / (1 - e)) := by
          have : (1 + e * (-1)) / (1 - e * (-1)) = ((1 + e) / (1 - e))⁻¹ := by
            rw [inv_div]; ring
          rw [this, Real.log_inv]
        rw [hlog_inv]; simp only [mul_one]; ring
      · simp only [hgt, ↓reduceIte]
        have hlt : Λ < 1 := lt_of_le_of_ne (not_lt.mp hgt) h1
        set c := Real.sqrt (1 - Λ ^ 2)
        have hc2 : c ^ 2 = 1 - Λ ^ 2 := Real.sq_sqrt (by nlinarith only [hΛ, hlt])
        have hc_pos : 0 < c := Real.sqrt_pos.mpr (by nlinarith only [hΛ, hlt])
        have hc_ne : c ≠ 0 := ne_of_gt hc_pos
        have h1mΛ2_pos : 0 < 1 - Λ ^ 2 := by nlinarith only [hΛ, hlt]
        have h1mΛ2_ne : 1 - Λ ^ 2 ≠ 0 := ne_of_gt h1mΛ2_pos
        set α := c / Λ
        have hα_pos : 0 < α := div_pos hc_pos hΛ
        have hα_ne : α ≠ 0 := ne_of_gt hα_pos
        have hrew : ∀ μ : ℝ, μ ^ 2 / (Λ ^ 2 - (Λ ^ 2 - 1) * μ ^ 2) =
            (1 / (1 - Λ ^ 2)) * (1 - 1 / (1 + (α * μ) ^ 2)) := by
          intro μ
          have hden : Λ ^ 2 - (Λ ^ 2 - 1) * μ ^ 2 = Λ ^ 2 * (1 + (α * μ) ^ 2) := by
            dsimp only [α]; rw [mul_pow, div_pow, hc2]; field_simp [hΛ_ne]; ring
          rw [hden]
          have hpos_d : 0 < 1 + (α * μ) ^ 2 := by positivity
          field_simp [hΛ_ne, h1mΛ2_ne, ne_of_gt hpos_d]
          dsimp only [α]; rw [div_pow, hc2]; field_simp [hΛ_ne]; ring
        simp_rw [hrew, intervalIntegral.integral_const_mul]
        have hc_inv : Continuous (fun μ : ℝ => 1 / (1 + (α * μ) ^ 2)) :=
          continuous_const.div (continuous_const.add ((continuous_const.mul continuous_id).pow 2))
            (fun μ => ne_of_gt (by positivity))
        rw [intervalIntegral.integral_sub intervalIntegrable_const (hc_inv.intervalIntegrable _ _),
          intervalIntegral.integral_const, smul_eq_mul]
        -- Substitute μ(θ) = (1/α) * (sin θ / cos θ) on [-arccos Λ, arccos Λ]
        set θ₀ := Real.arccos Λ
        have hθ₀_pos : 0 < θ₀ := Real.arccos_pos.mpr hlt
        have hθ₀_lt : θ₀ < Real.pi / 2 := Real.arccos_lt_pi_div_two.mpr hΛ
        have hcos_θ₀ : Real.cos θ₀ = Λ := Real.cos_arccos (by linarith only [hΛ]) (le_of_lt hlt)
        have hsin_θ₀ : Real.sin θ₀ = c := Real.sin_arccos Λ
        have hcos_pos : ∀ θ ∈ Set.uIcc (-θ₀) θ₀, 0 < Real.cos θ := by
          intro θ hθ
          have hθ' : -θ₀ ≤ θ ∧ θ ≤ θ₀ := by
            simpa [Set.uIcc_of_le (by linarith only [hθ₀_pos] : -θ₀ ≤ θ₀)] using hθ
          exact Real.cos_pos_of_mem_Ioo ⟨by linarith only [hθ'.1, hθ₀_lt], by linarith only [hθ'.2, hθ₀_lt]⟩
        have hsub := m37_integral_comp_mul_deriv (a := -θ₀) (b := θ₀)
          (f := fun θ => α⁻¹ * (Real.sin θ / Real.cos θ))
          (f' := fun θ => α⁻¹ / (Real.cos θ) ^ 2)
          (g := fun μ => 1 / (1 + (α * μ) ^ 2))
          (fun θ hθ => by
            have hcn : Real.cos θ ≠ 0 := ne_of_gt (hcos_pos θ hθ)
            have hq := (Real.hasDerivAt_sin θ).div (Real.hasDerivAt_cos θ) hcn
            refine (hq.const_mul α⁻¹).congr_deriv ?_
            have hsc := Real.sin_sq_add_cos_sq θ
            field_simp [hcn, hα_ne]
            linear_combination hsc)
          (continuousOn_const.div ((Real.continuous_cos.pow 2).continuousOn)
            (fun θ hθ => pow_ne_zero 2 (ne_of_gt (hcos_pos θ (by
              simpa [Set.uIcc_of_le (by linarith only [hθ₀_pos] : -θ₀ ≤ θ₀)] using hθ)))))
          hc_inv
        have hf_hi : α⁻¹ * (Real.sin θ₀ / Real.cos θ₀) = 1 := by
          rw [hsin_θ₀, hcos_θ₀]; dsimp only [α]; field_simp [hΛ_ne, hc_ne]
        have hf_lo : α⁻¹ * (Real.sin (-θ₀) / Real.cos (-θ₀)) = -1 := by
          rw [Real.sin_neg, Real.cos_neg, hsin_θ₀, hcos_θ₀]; dsimp only [α]; field_simp [hΛ_ne, hc_ne]
        rw [hf_lo, hf_hi] at hsub
        have hsimp_int : ∫ θ in (-θ₀)..θ₀,
            (1 / (1 + (α * (α⁻¹ * (Real.sin θ / Real.cos θ))) ^ 2)) * (α⁻¹ / (Real.cos θ) ^ 2) =
            2 * θ₀ * α⁻¹ := by
          have hpt_θ : ∀ θ ∈ Set.uIcc (-θ₀) θ₀,
              (1 / (1 + (α * (α⁻¹ * (Real.sin θ / Real.cos θ))) ^ 2)) * (α⁻¹ / (Real.cos θ) ^ 2) = α⁻¹ := by
            intro θ hθ
            have hcn : Real.cos θ ≠ 0 := ne_of_gt (hcos_pos θ hθ)
            have hsc := Real.sin_sq_add_cos_sq θ
            have h1 : α * (α⁻¹ * (Real.sin θ / Real.cos θ)) = Real.sin θ / Real.cos θ := by
              field_simp [hα_ne]
            rw [h1]
            have h2 : 1 + (Real.sin θ / Real.cos θ) ^ 2 = 1 / (Real.cos θ) ^ 2 := by
              field_simp [hcn]; linarith only [hsc]
            rw [h2]; field_simp [hcn, hα_ne]
          rw [intervalIntegral.integral_congr hpt_θ, intervalIntegral.integral_const, smul_eq_mul]; ring
        rw [← hsub, hsimp_int]
        dsimp only [α, θ₀, c]
        field_simp [hΛ_ne, hc_ne, h1mΛ2_ne]; ring
  -- Step 2: Off-diagonals and (0,0) = (1,1) of fourierDepolMat B → fourierDepolMat B = Nsph
  have hF_eq : fourierDepolMat B = Nsph := by
    have hoff : ∀ a b : Fin 3, a ≠ b → fourierDepolMat B a b = 0 := by
      intro a b hab
      simp only [fourierDepolMat, Matrix.of_apply, unitSphereInt]
      have hden_φ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1, ∀ φ : ℝ,
          vecSqNorm (B *ᵥ sphUnitVec μ φ) = (Λ ^ 2 - (Λ ^ 2 - 1) * μ ^ 2) / Λ ^ 2 := by
        intro μ hμ φ
        have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
        have hsq : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith only [hμ'.1, hμ'.2])
        have hcs := Real.sin_sq_add_cos_sq φ
        have hvec : (B *ᵥ sphUnitVec μ φ) 0 = Real.sqrt (1 - μ ^ 2) * Real.cos φ ∧
            (B *ᵥ sphUnitVec μ φ) 1 = Real.sqrt (1 - μ ^ 2) * Real.sin φ ∧
            (B *ᵥ sphUnitVec μ φ) 2 = Λ⁻¹ * μ := by
          simp [B, sphUnitVec, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
        rw [m37_vecSqNorm_expand, hvec.1, hvec.2.1, hvec.2.2]
        have h1 : (Real.sqrt (1 - μ ^ 2) * Real.cos φ) ^ 2 +
            (Real.sqrt (1 - μ ^ 2) * Real.sin φ) ^ 2 = 1 - μ ^ 2 := by
          calc (Real.sqrt (1 - μ ^ 2) * Real.cos φ) ^ 2 + (Real.sqrt (1 - μ ^ 2) * Real.sin φ) ^ 2
              = Real.sqrt (1 - μ ^ 2) ^ 2 * (Real.sin φ ^ 2 + Real.cos φ ^ 2) := by ring
            _ = (1 - μ ^ 2) * 1 := by rw [hsq, hcs]
            _ = 1 - μ ^ 2 := mul_one _
        rw [h1]; field_simp [hΛ_ne]; ring
      have hzero_μ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
          (∫ φ in (0 : ℝ)..(2 * Real.pi),
            ((B *ᵥ sphUnitVec μ φ) a * (B *ᵥ sphUnitVec μ φ) b) / vecSqNorm (B *ᵥ sphUnitVec μ φ)) = 0 := by
        intro μ hμ
        set Dμ := (Λ ^ 2 - (Λ ^ 2 - 1) * μ ^ 2) / Λ ^ 2
        have hcongr : ∀ φ ∈ Set.uIcc (0 : ℝ) (2 * Real.pi),
            ((B *ᵥ sphUnitVec μ φ) a * (B *ᵥ sphUnitVec μ φ) b) / vecSqNorm (B *ᵥ sphUnitVec μ φ) =
            ((B *ᵥ sphUnitVec μ φ) a * (B *ᵥ sphUnitVec μ φ) b) / Dμ := fun φ _ => by
          rw [hden_φ μ hμ φ]
        rw [intervalIntegral.integral_congr hcongr]
        fin_cases a <;> fin_cases b <;> (dsimp only; simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk])
        · exact absurd rfl hab
        · have hpt : ∀ φ : ℝ,
              ((B *ᵥ sphUnitVec μ φ) 0 * (B *ᵥ sphUnitVec μ φ) 1) / Dμ =
              ((1 - μ ^ 2) / Dμ) * (Real.cos φ * Real.sin φ) := by
            intro φ
            have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
            have hsq : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith only [hμ'.1, hμ'.2])
            simp only [B, sphUnitVec, Matrix.mulVec, dotProduct, Matrix.diagonal, Matrix.of_apply,
              Fin.sum_univ_three, Fin.isValue, Fin.reduceEq, ↓reduceIte, Matrix.cons_val_zero,
              Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons,
              one_mul, zero_mul, add_zero, zero_add]
            calc Real.sqrt (1 - μ ^ 2) * Real.cos φ * (Real.sqrt (1 - μ ^ 2) * Real.sin φ) / Dμ
                = Real.sqrt (1 - μ ^ 2) ^ 2 / Dμ * (Real.cos φ * Real.sin φ) := by ring
              _ = (1 - μ ^ 2) / Dμ * (Real.cos φ * Real.sin φ) := by rw [hsq]
          simp_rw [hpt, intervalIntegral.integral_const_mul, m37_int_cos_sin_2pi, mul_zero]
        · have hpt : ∀ φ : ℝ,
              ((B *ᵥ sphUnitVec μ φ) 0 * (B *ᵥ sphUnitVec μ φ) 2) / Dμ =
              (Real.sqrt (1 - μ ^ 2) * Λ⁻¹ * μ / Dμ) * Real.cos φ := by
            intro φ
            simp [B, sphUnitVec, Matrix.mulVec, dotProduct, Fin.sum_univ_three]; ring
          simp_rw [hpt, intervalIntegral.integral_const_mul, m37_int_cos_2pi, mul_zero]
        · have hpt : ∀ φ : ℝ,
              ((B *ᵥ sphUnitVec μ φ) 1 * (B *ᵥ sphUnitVec μ φ) 0) / Dμ =
              ((1 - μ ^ 2) / Dμ) * (Real.cos φ * Real.sin φ) := by
            intro φ
            have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
            have hsq : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith only [hμ'.1, hμ'.2])
            simp only [B, sphUnitVec, Matrix.mulVec, dotProduct, Matrix.diagonal, Matrix.of_apply,
              Fin.sum_univ_three, Fin.isValue, Fin.reduceEq, ↓reduceIte, Matrix.cons_val_zero,
              Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons,
              one_mul, zero_mul, add_zero, zero_add]
            calc Real.sqrt (1 - μ ^ 2) * Real.sin φ * (Real.sqrt (1 - μ ^ 2) * Real.cos φ) / Dμ
                = Real.sqrt (1 - μ ^ 2) ^ 2 / Dμ * (Real.cos φ * Real.sin φ) := by ring
              _ = (1 - μ ^ 2) / Dμ * (Real.cos φ * Real.sin φ) := by rw [hsq]
          simp_rw [hpt, intervalIntegral.integral_const_mul, m37_int_cos_sin_2pi, mul_zero]
        · exact absurd rfl hab
        · have hpt : ∀ φ : ℝ,
              ((B *ᵥ sphUnitVec μ φ) 1 * (B *ᵥ sphUnitVec μ φ) 2) / Dμ =
              (Real.sqrt (1 - μ ^ 2) * Λ⁻¹ * μ / Dμ) * Real.sin φ := by
            intro φ
            simp [B, sphUnitVec, Matrix.mulVec, dotProduct, Fin.sum_univ_three]; ring
          simp_rw [hpt, intervalIntegral.integral_const_mul, m37_int_sin_2pi, mul_zero]
        · have hpt : ∀ φ : ℝ,
              ((B *ᵥ sphUnitVec μ φ) 2 * (B *ᵥ sphUnitVec μ φ) 0) / Dμ =
              (Real.sqrt (1 - μ ^ 2) * Λ⁻¹ * μ / Dμ) * Real.cos φ := by
            intro φ
            simp [B, sphUnitVec, Matrix.mulVec, dotProduct, Fin.sum_univ_three]; ring
          simp_rw [hpt, intervalIntegral.integral_const_mul, m37_int_cos_2pi, mul_zero]
        · have hpt : ∀ φ : ℝ,
              ((B *ᵥ sphUnitVec μ φ) 2 * (B *ᵥ sphUnitVec μ φ) 1) / Dμ =
              (Real.sqrt (1 - μ ^ 2) * Λ⁻¹ * μ / Dμ) * Real.sin φ := by
            intro φ
            simp [B, sphUnitVec, Matrix.mulVec, dotProduct, Fin.sum_univ_three]; ring
          simp_rw [hpt, intervalIntegral.integral_const_mul, m37_int_sin_2pi, mul_zero]
        · exact absurd rfl hab
      rw [intervalIntegral.integral_congr hzero_μ, intervalIntegral.integral_zero, mul_zero]
    have h00_11 : fourierDepolMat B 0 0 = fourierDepolMat B 1 1 := by
      simp only [fourierDepolMat, Matrix.of_apply, unitSphereInt]
      congr 1
      refine intervalIntegral.integral_congr fun μ hμ => ?_
      have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
      have hsq : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith only [hμ'.1, hμ'.2])
      set Dμ := (Λ ^ 2 - (Λ ^ 2 - 1) * μ ^ 2) / Λ ^ 2
      have hden : ∀ φ : ℝ, vecSqNorm (B *ᵥ sphUnitVec μ φ) = Dμ := by
        intro φ
        have hcs := Real.sin_sq_add_cos_sq φ
        simp only [B, sphUnitVec, m37_vecSqNorm_expand, Matrix.mulVec, dotProduct, Matrix.diagonal,
          Matrix.of_apply, Fin.sum_univ_three, Fin.isValue, Fin.reduceEq, ↓reduceIte,
          Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
          Matrix.tail_cons, one_mul, zero_mul, add_zero, zero_add]
        have h1 : (Real.sqrt (1 - μ ^ 2) * Real.cos φ) ^ 2 +
            (Real.sqrt (1 - μ ^ 2) * Real.sin φ) ^ 2 = 1 - μ ^ 2 := by
          calc (Real.sqrt (1 - μ ^ 2) * Real.cos φ) ^ 2 + (Real.sqrt (1 - μ ^ 2) * Real.sin φ) ^ 2
              = Real.sqrt (1 - μ ^ 2) ^ 2 * (Real.sin φ ^ 2 + Real.cos φ ^ 2) := by ring
            _ = (1 - μ ^ 2) * 1 := by rw [hsq, hcs]
            _ = 1 - μ ^ 2 := mul_one _
        dsimp only [Dμ]; rw [h1]; field_simp [hΛ_ne]; ring
      have hL : (∫ φ in (0 : ℝ)..(2 * Real.pi),
          ((B *ᵥ sphUnitVec μ φ) 0 * (B *ᵥ sphUnitVec μ φ) 0) / vecSqNorm (B *ᵥ sphUnitVec μ φ)) =
          ((1 - μ ^ 2) / Dμ) * Real.pi := by
        have hpt : ∀ φ : ℝ,
            ((B *ᵥ sphUnitVec μ φ) 0 * (B *ᵥ sphUnitVec μ φ) 0) / vecSqNorm (B *ᵥ sphUnitVec μ φ) =
            ((1 - μ ^ 2) / Dμ) * (Real.cos φ) ^ 2 := by
          intro φ; rw [hden φ]
          simp only [B, sphUnitVec, Matrix.mulVec, dotProduct, Matrix.diagonal, Matrix.of_apply,
            Fin.sum_univ_three, Fin.isValue, Fin.reduceEq, ↓reduceIte, Matrix.cons_val_zero,
            Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons,
            one_mul, zero_mul, add_zero]
          calc Real.sqrt (1 - μ ^ 2) * Real.cos φ * (Real.sqrt (1 - μ ^ 2) * Real.cos φ) / Dμ
              = Real.sqrt (1 - μ ^ 2) ^ 2 / Dμ * Real.cos φ ^ 2 := by ring
            _ = (1 - μ ^ 2) / Dμ * Real.cos φ ^ 2 := by rw [hsq]
        simp_rw [hpt, intervalIntegral.integral_const_mul, m37_int_cos_sq_2pi]
      have hR : (∫ φ in (0 : ℝ)..(2 * Real.pi),
          ((B *ᵥ sphUnitVec μ φ) 1 * (B *ᵥ sphUnitVec μ φ) 1) / vecSqNorm (B *ᵥ sphUnitVec μ φ)) =
          ((1 - μ ^ 2) / Dμ) * Real.pi := by
        have hpt : ∀ φ : ℝ,
            ((B *ᵥ sphUnitVec μ φ) 1 * (B *ᵥ sphUnitVec μ φ) 1) / vecSqNorm (B *ᵥ sphUnitVec μ φ) =
            ((1 - μ ^ 2) / Dμ) * (Real.sin φ) ^ 2 := by
          intro φ; rw [hden φ]
          simp only [B, sphUnitVec, Matrix.mulVec, dotProduct, Matrix.diagonal, Matrix.of_apply,
            Fin.sum_univ_three, Fin.isValue, Fin.reduceEq, ↓reduceIte, Matrix.cons_val_zero,
            Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons,
            one_mul, zero_mul, add_zero, zero_add]
          calc Real.sqrt (1 - μ ^ 2) * Real.sin φ * (Real.sqrt (1 - μ ^ 2) * Real.sin φ) / Dμ
              = Real.sqrt (1 - μ ^ 2) ^ 2 / Dμ * Real.sin φ ^ 2 := by ring
            _ = (1 - μ ^ 2) / Dμ * Real.sin φ ^ 2 := by rw [hsq]
        simp_rw [hpt, intervalIntegral.integral_const_mul, m37_int_sin_sq_2pi]
      rw [hL, hR]
    have htr_exp : fourierDepolMat B 0 0 + fourierDepolMat B 1 1 + fourierDepolMat B 2 2 = 1 := by
      simpa [m37_trace_expand] using htrF
    ext a b
    by_cases hab : a = b
    · subst hab
      fin_cases a <;> (dsimp only; simp only [Nsph, Matrix.diagonal, Matrix.of_apply, Fin.zero_eta,
        Fin.mk_one, Fin.reduceFinMk, ↓reduceIte, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons])
      · linarith only [h00_11, htr_exp, hF22]
      · linarith only [h00_11, htr_exp, hF22]
      · exact hF22
    · rw [hoff a b hab]
      simp [Nsph, Matrix.diagonal, hab]
  -- Step 3: Strict bounds 0 < spheroidalNz Λ < 1 immediately from hpdF on e₃ = ![0, 0, 1]!
  have hNz_bds : 0 < spheroidalNz Λ ∧ spheroidalNz Λ < 1 := by
    have he3 : vecSqNorm (![0, 0, 1] : Vec3) = 1 := by simp [m37_vecSqNorm_expand]
    have hq := hpdF ![0, 0, 1] (by rw [he3]; norm_num)
    have hval : quadForm ![0, 0, 1] (fourierDepolMat B) = spheroidalNz Λ := by
      rw [hF_eq]; simp [Nsph, quadForm, Fin.sum_univ_three]
    rw [hval, he3] at hq
    exact hq
  exact ⟨hF_eq, hNz_bds.1, hNz_bds.2⟩

-- Exact closed-form spheroidal Carlson limit: carlsonDepolPartial L M → Nsph
private lemma m37_spheroidal_carlson {Λ : ℝ} (hΛ : 0 < Λ) :
    let M := Matrix.diagonal ![1, 1, Λ⁻¹ ^ 2]
    let Nsph := Matrix.diagonal ![(1 - spheroidalNz Λ) / 2, (1 - spheroidalNz Λ) / 2, spheroidalNz Λ]
    ∀ a b : Fin 3, Tendsto (fun L : ℝ => carlsonDepolPartial L M a b) atTop (nhds (Nsph a b)) := by
  dsimp only
  set M := Matrix.diagonal ![1, 1, Λ⁻¹ ^ 2]
  set Nsph := Matrix.diagonal ![(1 - spheroidalNz Λ) / 2, (1 - spheroidalNz Λ) / 2, spheroidalNz Λ]
  have hΛ_ne : Λ ≠ 0 := ne_of_gt hΛ
  have hΛ2_pos : 0 < Λ ^ 2 := sq_pos_of_pos hΛ
  have hCarl_lim : ∀ a b : Fin 3,
      Tendsto (fun L : ℝ => carlsonDepolPartial L M a b) atTop (nhds (Nsph a b)) := by
    have hM_tr := m37_carlsonDepol_diag_trace zero_lt_one zero_lt_one (by positivity : 0 < Λ⁻¹ ^ 2)
    have hC_diag : ∀ L : ℝ, 0 ≤ L →
        (∀ a b : Fin 3, a ≠ b → carlsonDepolPartial L M a b = 0) ∧
        carlsonDepolPartial L M 0 0 = carlsonDepolPartial L M 1 1 ∧
        carlsonDepolPartial L M 2 2 =
          ∫ s in (0 : ℝ)..L, Λ / (2 * (s + 1) * Real.sqrt (s + Λ ^ 2) ^ 3) := by
      intro L hL
      have hinv_s : ∀ s : ℝ, 0 ≤ s →
          let A := s • M + (1 : Mat3)
          Matrix.det A = (s + 1) ^ 2 * (s * Λ⁻¹ ^ 2 + 1) ∧
          A⁻¹ * M = Matrix.diagonal ![1 / (s + 1), 1 / (s + 1), Λ⁻¹ ^ 2 / (s * Λ⁻¹ ^ 2 + 1)] := by
        intro s hs
        dsimp only
        have hA : s • M + (1 : Mat3) = Matrix.diagonal ![s + 1, s + 1, s * Λ⁻¹ ^ 2 + 1] := by
          ext i j; fin_cases i <;> fin_cases j <;> simp [M, Matrix.diagonal]
        have hp1 : 0 < s + 1 := by linarith
        have hp2' : 0 < s * (Λ ^ 2)⁻¹ + 1 := by positivity
        have hdet : Matrix.det (s • M + (1 : Mat3)) = (s + 1) ^ 2 * (s * Λ⁻¹ ^ 2 + 1) := by
          rw [hA, Matrix.det_diagonal, Fin.prod_univ_three]
          simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
            Matrix.head_cons, Matrix.tail_cons]; ring
        have hinv : (s • M + (1 : Mat3))⁻¹ =
            Matrix.diagonal ![(s + 1)⁻¹, (s + 1)⁻¹, (s * Λ⁻¹ ^ 2 + 1)⁻¹] := by
          refine Matrix.inv_eq_right_inv ?_
          rw [hA, Matrix.diagonal_mul_diagonal]
          ext i j; fin_cases i <;> fin_cases j <;>
            simp [Matrix.diagonal, mul_inv_cancel₀ (ne_of_gt hp1), mul_inv_cancel₀ (ne_of_gt hp2')]
        refine ⟨hdet, ?_⟩
        rw [hinv]; dsimp only [M]; rw [Matrix.diagonal_mul_diagonal]
        ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.diagonal, div_eq_inv_mul]
      refine ⟨?_, ?_, ?_⟩
      · intro a b hab
        simp only [carlsonDepolPartial, Matrix.of_apply]
        have h0 : ∀ s ∈ Set.uIcc (0 : ℝ) L, carlsonDepolIntegrand M s a b = 0 := by
          intro s hs
          have hs0 : 0 ≤ s := (Set.uIcc_of_le hL ▸ hs).1
          obtain ⟨_, hinv⟩ := hinv_s s hs0
          simp [carlsonDepolIntegrand, hinv, Matrix.diagonal, hab]
        rw [intervalIntegral.integral_congr h0, intervalIntegral.integral_zero]
      · simp only [carlsonDepolPartial, Matrix.of_apply]
        refine intervalIntegral.integral_congr fun s hs => ?_
        have hs0 : 0 ≤ s := (Set.uIcc_of_le hL ▸ hs).1
        obtain ⟨_, hinv⟩ := hinv_s s hs0
        simp [carlsonDepolIntegrand, hinv, Matrix.diagonal]
      · simp only [carlsonDepolPartial, Matrix.of_apply]
        refine intervalIntegral.integral_congr fun s hs => ?_
        have hs0 : 0 ≤ s := (Set.uIcc_of_le hL ▸ hs).1
        obtain ⟨hdet, hinv⟩ := hinv_s s hs0
        simp only [carlsonDepolIntegrand, Matrix.smul_apply, smul_eq_mul, hdet, hinv,
          Matrix.diagonal, Matrix.of_apply, ↓reduceIte, Matrix.cons_val_two, Matrix.head_cons,
          Matrix.tail_cons]
        have hsΛ_pos : 0 < s + Λ ^ 2 := by positivity
        have hsq_eq : Real.sqrt ((s + 1) ^ 2 * (s * Λ⁻¹ ^ 2 + 1)) =
            (s + 1) * Real.sqrt (s + Λ ^ 2) / Λ := by
          have h1 : (s + 1) ^ 2 * (s * Λ⁻¹ ^ 2 + 1) = ((s + 1) / Λ) ^ 2 * (s + Λ ^ 2) := by
            field_simp [hΛ_ne]
          rw [h1, Real.sqrt_mul (sq_nonneg _), Real.sqrt_sq (by positivity : 0 ≤ (s + 1) / Λ)]; ring
        rw [hsq_eq]
        have hsq_ne : Real.sqrt (s + Λ ^ 2) ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hsΛ_pos)
        have hsq2 : Real.sqrt (s + Λ ^ 2) ^ 2 = s + Λ ^ 2 := Real.sq_sqrt (le_of_lt hsΛ_pos)
        have hsp1_ne : s + 1 ≠ 0 := ne_of_gt (by linarith)
        have hsp2_ne : s * Λ⁻¹ ^ 2 + 1 ≠ 0 := ne_of_gt (by positivity)
        have hrel : s * Λ⁻¹ ^ 2 + 1 = Real.sqrt (s + Λ ^ 2) ^ 2 / Λ ^ 2 := by
          rw [hsq2]; field_simp [hΛ_ne]
        rw [hrel]
        field_simp [hΛ_ne, hsq_ne, hsp1_ne]
    -- Show carlsonDepolPartial L M 2 2 → spheroidalNz Λ via substitution u = √(s + Λ²)
    have hC22_lim : Tendsto (fun L : ℝ => carlsonDepolPartial L M 2 2) atTop (nhds (spheroidalNz Λ)) := by
      have hC22_u : ∀ L : ℝ, 0 ≤ L →
          carlsonDepolPartial L M 2 2 =
            ∫ u in Λ..(Real.sqrt (L + Λ ^ 2)), Λ / (u ^ 2 * (u ^ 2 + 1 - Λ ^ 2)) := by
        intro L hL
        rw [(hC_diag L hL).2.2]
        have hsub := m37_integral_comp_mul_deriv (a := Λ) (b := Real.sqrt (L + Λ ^ 2))
          (f := fun u => u ^ 2 - Λ ^ 2) (f' := fun u => 2 * u)
          (g := fun s => Λ / (2 * (max 0 s + 1) * Real.sqrt (max 0 s + Λ ^ 2) ^ 3))
          (fun u _ => by simpa using ((hasDerivAt_id u).pow 2).sub_const (Λ ^ 2))
          (by fun_prop : Continuous fun u : ℝ => 2 * u).continuousOn
          (continuous_const.div
            ((continuous_const.mul ((continuous_const.max continuous_id).add continuous_const)).mul
              ((Real.continuous_sqrt.comp ((continuous_const.max continuous_id).add continuous_const)).pow 3))
            (fun s => by
              have h1 : 0 < max 0 s + 1 := by linarith [le_max_left (0 : ℝ) s]
              have h2 : 0 < max 0 s + Λ ^ 2 := by linarith [le_max_left (0 : ℝ) s, hΛ2_pos]
              have h3 : 0 < Real.sqrt (max 0 s + Λ ^ 2) := Real.sqrt_pos.mpr h2
              positivity))
        have hsub_lo : Λ ^ 2 - Λ ^ 2 = 0 := sub_self _
        have hsub_hi : Real.sqrt (L + Λ ^ 2) ^ 2 - Λ ^ 2 = L := by
          rw [Real.sq_sqrt (by positivity)]; ring
        rw [hsub_lo, hsub_hi] at hsub
        have hR_eq : (∫ s in (0 : ℝ)..L, Λ / (2 * (max 0 s + 1) * Real.sqrt (max 0 s + Λ ^ 2) ^ 3)) =
            ∫ s in (0 : ℝ)..L, Λ / (2 * (s + 1) * Real.sqrt (s + Λ ^ 2) ^ 3) := by
          refine intervalIntegral.integral_congr fun s hs => ?_
          have hs0 : 0 ≤ s := (Set.uIcc_of_le hL ▸ hs).1
          rw [max_eq_right hs0]
        rw [← hR_eq, ← hsub]
        refine intervalIntegral.integral_congr fun u hu => ?_
        have hΛ_le : Λ ≤ Real.sqrt (L + Λ ^ 2) :=
          calc Λ = Real.sqrt (Λ ^ 2) := (Real.sqrt_sq (le_of_lt hΛ)).symm
            _ ≤ Real.sqrt (L + Λ ^ 2) := Real.sqrt_le_sqrt (by linarith)
        have hu' : Λ ≤ u ∧ u ≤ Real.sqrt (L + Λ ^ 2) := by simpa [Set.uIcc_of_le hΛ_le] using hu
        have hu_pos : 0 < u := lt_of_lt_of_le hΛ hu'.1
        have hu2 : 0 ≤ u ^ 2 - Λ ^ 2 := by nlinarith only [hΛ, hu'.1]
        rw [max_eq_right hu2, show u ^ 2 - Λ ^ 2 + Λ ^ 2 = u ^ 2 by ring,
          Real.sqrt_sq (le_of_lt hu_pos)]
        have hu_ne : u ≠ 0 := ne_of_gt hu_pos
        have hu1_ne : u ^ 2 - Λ ^ 2 + 1 ≠ 0 := ne_of_gt (by linarith only [hu2])
        have heq1 : u ^ 2 + 1 - Λ ^ 2 = u ^ 2 - Λ ^ 2 + 1 := by ring
        rw [heq1]
        field_simp [hu_ne, hu1_ne]
      -- Helper: Tendsto √(L + Λ²) atTop atTop
      have hU_top : Tendsto (fun L : ℝ => Real.sqrt (L + Λ ^ 2)) atTop atTop := by
        rw [Filter.tendsto_atTop_atTop]
        intro b
        refine ⟨max 0 (b ^ 2), fun L hL => ?_⟩
        have hb2 : b ^ 2 ≤ L + Λ ^ 2 := by linarith [le_max_right (0 : ℝ) (b ^ 2), sq_nonneg Λ]
        by_cases hb0 : b ≤ 0
        · exact le_trans hb0 (Real.sqrt_nonneg _)
        · push Not at hb0
          exact calc b = Real.sqrt (b ^ 2) := (Real.sqrt_sq (le_of_lt hb0)).symm
            _ ≤ Real.sqrt (L + Λ ^ 2) := Real.sqrt_le_sqrt hb2
      have hinv_u : Tendsto (fun L : ℝ => (Real.sqrt (L + Λ ^ 2))⁻¹) atTop (nhds 0) :=
        tendsto_inv_atTop_zero.comp hU_top
      unfold spheroidalNz
      by_cases h1 : Λ = 1
      · simp only [h1, ↓reduceIte]
        have heval : ∀ L : ℝ, 0 ≤ L →
            carlsonDepolPartial L M 2 2 = (1 / 3 : ℝ) - (1 / 3 : ℝ) * ((Real.sqrt (L + 1))⁻¹) ^ 3 := by
          intro L hL
          rw [hC22_u L hL, h1]
          have h1_le : (1 : ℝ) ≤ Real.sqrt (L + 1 ^ 2) :=
            calc (1 : ℝ) = Real.sqrt 1 := Real.sqrt_one.symm
              _ ≤ Real.sqrt (L + 1 ^ 2) := Real.sqrt_le_sqrt (by linarith)
          have hcont1 : ContinuousOn (fun u : ℝ => (1 : ℝ) / (u ^ 2 * (u ^ 2 + 1 - 1 ^ 2)))
              (Set.Icc 1 (Real.sqrt (L + 1 ^ 2))) :=
            ((continuousOn_const (c := (1 : ℝ))).div
              (((continuous_pow 2).continuousOn).mul ((continuous_pow 2).continuousOn))
              (fun u hu => mul_ne_zero
                (pow_ne_zero 2 (ne_of_gt (by linarith only [hu.1])))
                (pow_ne_zero 2 (ne_of_gt (by linarith only [hu.1]))))).congr
              (fun u _ => by simp only [Pi.div_apply, Pi.mul_apply]; ring)
          have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
            (f := fun u : ℝ => -(1 / 3 : ℝ) * (u ^ 3)⁻¹)
            (f' := fun u : ℝ => (1 : ℝ) / (u ^ 2 * (u ^ 2 + 1 - 1 ^ 2)))
            (a := 1) (b := Real.sqrt (L + 1 ^ 2))
            (fun u hu => by
              have hu1 : 1 ≤ u := (Set.uIcc_of_le h1_le ▸ hu).1
              have hu_ne : u ≠ 0 := ne_of_gt (by linarith)
              have hd := (((hasDerivAt_id u).pow 3).inv (pow_ne_zero 3 hu_ne)).const_mul (-(1 / 3 : ℝ))
              refine hd.congr_deriv ?_
              simp only [id_eq, Pi.pow_apply]
              field_simp [hu_ne]; ring)
            (hcont1.intervalIntegrable_of_Icc h1_le)
          rw [hftc]; norm_num; ring
        have ht : Tendsto (fun L : ℝ => (1 / 3 : ℝ) - (1 / 3 : ℝ) * ((Real.sqrt (L + 1))⁻¹) ^ 3)
            atTop (nhds (1 / 3 : ℝ)) := by
          have h0 : Tendsto (fun L : ℝ => (1 / 3 : ℝ) * ((Real.sqrt (L + 1))⁻¹) ^ 3) atTop (nhds 0) := by
            have hiu : Tendsto (fun L : ℝ => (Real.sqrt (L + 1))⁻¹) atTop (nhds 0) := by
              simpa [h1] using hinv_u
            simpa using (hiu.pow 3).const_mul (1 / 3 : ℝ)
          simpa using (tendsto_const_nhds (x := (1 / 3 : ℝ))).sub h0
        refine ht.congr' ?_
        filter_upwards [eventually_ge_atTop (0 : ℝ)] with L hL
        exact (heval L hL).symm
      · simp only [h1, ↓reduceIte]
        by_cases hgt : 1 < Λ
        · simp only [hgt, ↓reduceIte]
          set c := Real.sqrt (Λ ^ 2 - 1)
          have hc2 : c ^ 2 = Λ ^ 2 - 1 := Real.sq_sqrt (by nlinarith only [hgt])
          have hc_pos : 0 < c := Real.sqrt_pos.mpr (by nlinarith only [hgt])
          have hc_ne : c ≠ 0 := ne_of_gt hc_pos
          have hc_lt_Λ : c < Λ :=
            calc c = Real.sqrt (Λ ^ 2 - 1) := rfl
              _ < Real.sqrt (Λ ^ 2) := Real.sqrt_lt_sqrt (by nlinarith only [hgt]) (by linarith)
              _ = Λ := Real.sqrt_sq (le_of_lt hΛ)
          set e := Real.sqrt (1 - 1 / Λ ^ 2)
          have he_eq : e = c / Λ := by
            dsimp only [e, c]
            rw [show 1 - 1 / Λ ^ 2 = (Λ ^ 2 - 1) / Λ ^ 2 by field_simp [hΛ_ne],
              Real.sqrt_div (by nlinarith only [hgt]), Real.sqrt_sq (le_of_lt hΛ)]
          have hval : ∀ L : ℝ, 0 ≤ L →
              carlsonDepolPartial L M 2 2 =
                (1 / (Λ ^ 2 - 1)) * (Real.log ((1 + e) / (1 - e)) / (2 * e) - 1) +
                (Λ / (Λ ^ 2 - 1)) *
                  (Real.log ((Real.sqrt (L + Λ ^ 2) - c) / (Real.sqrt (L + Λ ^ 2) + c)) / (2 * c) +
                    (Real.sqrt (L + Λ ^ 2))⁻¹) := by
            intro L hL
            rw [hC22_u L hL]
            have hΛ_le : Λ ≤ Real.sqrt (L + Λ ^ 2) :=
              calc Λ = Real.sqrt (Λ ^ 2) := (Real.sqrt_sq (le_of_lt hΛ)).symm
                _ ≤ Real.sqrt (L + Λ ^ 2) := Real.sqrt_le_sqrt (by linarith)
            have hcont : ContinuousOn (fun u : ℝ => Λ / (u ^ 2 * (u ^ 2 + 1 - Λ ^ 2)))
                (Set.Icc Λ (Real.sqrt (L + Λ ^ 2))) :=
              continuousOn_const.div
                (((continuous_pow 2).continuousOn).mul
                  (((continuous_pow 2).add continuous_const).sub continuous_const).continuousOn)
                (fun u hu => by
                  have hu1 : Λ ≤ u := hu.1
                  have h1 : 0 < u ^ 2 := by nlinarith only [hΛ, hu1]
                  have h2 : 0 < u ^ 2 + 1 - Λ ^ 2 := by nlinarith only [hΛ, hu1]
                  positivity)
            have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
              (f := fun u : ℝ => (Λ / (Λ ^ 2 - 1)) *
                (Real.log ((u - c) / (u + c)) / (2 * c) + u⁻¹))
              (f' := fun u : ℝ => Λ / (u ^ 2 * (u ^ 2 + 1 - Λ ^ 2)))
              (a := Λ) (b := Real.sqrt (L + Λ ^ 2))
              (fun u hu => by
                have hu1 : Λ ≤ u := (Set.uIcc_of_le hΛ_le ▸ hu).1
                have hu_pos : 0 < u := lt_of_lt_of_le hΛ hu1
                have humc : 0 < u - c := by linarith only [hu1, hc_lt_Λ]
                have hupc : 0 < u + c := by linarith only [hu_pos, hc_pos]
                have hq : HasDerivAt (fun x : ℝ => (x - c) / (x + c)) (2 * c / (u + c) ^ 2) u := by
                  refine (((hasDerivAt_id u).sub_const c).div ((hasDerivAt_id u).add_const c)
                    (ne_of_gt hupc)).congr_deriv ?_
                  simp only [id_eq]; field_simp [ne_of_gt hupc]; ring
                have hlogd := (F02NavierStokes.RawConcentrationAndEnvelope.hasDerivAt_log_pos
                  (div_pos humc hupc)).comp u hq
                have hinvd := (hasDerivAt_id u).inv (ne_of_gt hu_pos)
                refine (((hlogd.div_const (2 * c)).add hinvd).const_mul (Λ / (Λ ^ 2 - 1))).congr_deriv ?_
                have hΛ2m1_ne : Λ ^ 2 - 1 ≠ 0 := ne_of_gt (by nlinarith only [hgt])
                have hu_ne : u ≠ 0 := ne_of_gt hu_pos
                have humc_ne : u - c ≠ 0 := ne_of_gt humc
                have hupc_ne : u + c ≠ 0 := ne_of_gt hupc
                have hdiff : u ^ 2 + 1 - Λ ^ 2 = (u - c) * (u + c) := by
                  have : (u - c) * (u + c) = u ^ 2 - c ^ 2 := by ring
                  rw [this, hc2]; ring
                simp only [id_eq]
                rw [hdiff, show Λ ^ 2 - 1 = c ^ 2 from hc2.symm]
                field_simp [hc_ne, hu_ne, humc_ne, hupc_ne]; ring)
              (hcont.intervalIntegrable_of_Icc hΛ_le)
            rw [hftc]
            have hlog_Λ : Real.log ((Λ - c) / (Λ + c)) = -Real.log ((1 + e) / (1 - e)) := by
              have hq : (Λ - c) / (Λ + c) = ((1 + e) / (1 - e))⁻¹ := by
                rw [inv_div, he_eq]; field_simp [hΛ_ne, ne_of_gt (by linarith only [hc_lt_Λ] : 0 < Λ - c)]
              rw [hq, Real.log_inv]
            rw [hlog_Λ, he_eq]
            have hΛ2m1_ne : Λ ^ 2 - 1 ≠ 0 := ne_of_gt (by nlinarith only [hgt])
            field_simp [hΛ_ne, hc_ne, hΛ2m1_ne]; ring
          have hlog_lim : Tendsto
              (fun L : ℝ => Real.log ((Real.sqrt (L + Λ ^ 2) - c) / (Real.sqrt (L + Λ ^ 2) + c)))
              atTop (nhds 0) := by
            have hrat : Tendsto
                (fun L : ℝ => (1 - c * (Real.sqrt (L + Λ ^ 2))⁻¹) /
                  (1 + c * (Real.sqrt (L + Λ ^ 2))⁻¹)) atTop (nhds 1) := by
              have hnum : Tendsto (fun L : ℝ => 1 - c * (Real.sqrt (L + Λ ^ 2))⁻¹) atTop (nhds 1) := by
                simpa using (tendsto_const_nhds (x := (1 : ℝ))).sub (hinv_u.const_mul c)
              have hden : Tendsto (fun L : ℝ => 1 + c * (Real.sqrt (L + Λ ^ 2))⁻¹) atTop (nhds 1) := by
                simpa using (tendsto_const_nhds (x := (1 : ℝ))).add (hinv_u.const_mul c)
              have hq : Tendsto (fun L : ℝ => (1 - c * (Real.sqrt (L + Λ ^ 2))⁻¹) /
                  (1 + c * (Real.sqrt (L + Λ ^ 2))⁻¹)) atTop (nhds (1 / 1)) := hnum.div hden (by norm_num)
              simpa only [div_one] using hq
            have hrat2 : Tendsto
                (fun L : ℝ => (Real.sqrt (L + Λ ^ 2) - c) / (Real.sqrt (L + Λ ^ 2) + c))
                atTop (nhds 1) := by
              refine hrat.congr' ?_
              filter_upwards [eventually_ge_atTop (0 : ℝ)] with L hL
              have hu_pos : 0 < Real.sqrt (L + Λ ^ 2) := Real.sqrt_pos.mpr (by positivity)
              have hu_ne : Real.sqrt (L + Λ ^ 2) ≠ 0 := ne_of_gt hu_pos
              have hden_ne : Real.sqrt (L + Λ ^ 2) + c ≠ 0 := ne_of_gt (by linarith only [hu_pos, hc_pos])
              field_simp [hu_ne, hden_ne]
            have hcl : Tendsto (fun L : ℝ => Real.log ((Real.sqrt (L + Λ ^ 2) - c) / (Real.sqrt (L + Λ ^ 2) + c)))
                atTop (nhds (Real.log 1)) :=
              (Real.continuousAt_log (by norm_num : (1 : ℝ) ≠ 0)).tendsto.comp hrat2
            rwa [Real.log_one] at hcl
          have hrem : Tendsto
              (fun L : ℝ => (Λ / (Λ ^ 2 - 1)) *
                (Real.log ((Real.sqrt (L + Λ ^ 2) - c) / (Real.sqrt (L + Λ ^ 2) + c)) / (2 * c) +
                  (Real.sqrt (L + Λ ^ 2))⁻¹)) atTop (nhds 0) := by
            have h1 := ((hlog_lim.div_const (2 * c)).add hinv_u).const_mul (Λ / (Λ ^ 2 - 1))
            simpa using h1
          have ht := (tendsto_const_nhds (x := (1 / (Λ ^ 2 - 1)) * (Real.log ((1 + e) / (1 - e)) / (2 * e) - 1))).add hrem
          rw [add_zero] at ht
          refine ht.congr' ?_
          filter_upwards [eventually_ge_atTop (0 : ℝ)] with L hL
          exact (hval L hL).symm
        · simp only [hgt, ↓reduceIte]
          have hlt : Λ < 1 := lt_of_le_of_ne (not_lt.mp hgt) h1
          set c := Real.sqrt (1 - Λ ^ 2)
          have hc2 : c ^ 2 = 1 - Λ ^ 2 := Real.sq_sqrt (by nlinarith only [hΛ, hlt])
          have hc_pos : 0 < c := Real.sqrt_pos.mpr (by nlinarith only [hΛ, hlt])
          have hc_ne : c ≠ 0 := ne_of_gt hc_pos
          have h1mΛ2_pos : 0 < 1 - Λ ^ 2 := by nlinarith only [hΛ, hlt]
          have h1mΛ2_ne : 1 - Λ ^ 2 ≠ 0 := ne_of_gt h1mΛ2_pos
          have hval : ∀ L : ℝ, 0 ≤ L →
              carlsonDepolPartial L M 2 2 =
                (1 / (1 - Λ ^ 2)) * (1 - Λ * Real.arccos Λ / c) +
                (Λ / (1 - Λ ^ 2)) *
                  (Real.arccos (Real.sqrt (L + Λ ^ 2) / Real.sqrt (L + 1)) / c -
                    (Real.sqrt (L + Λ ^ 2))⁻¹) := by
            intro L hL
            rw [hC22_u L hL]
            set U := Real.sqrt (L + Λ ^ 2)
            have hΛ_le : Λ ≤ U :=
              calc Λ = Real.sqrt (Λ ^ 2) := (Real.sqrt_sq (le_of_lt hΛ)).symm
                _ ≤ Real.sqrt (L + Λ ^ 2) := Real.sqrt_le_sqrt (by linarith)
            have hU_pos : 0 < U := lt_of_lt_of_le hΛ hΛ_le
            have hrew_u : ∀ u ∈ Set.uIcc Λ U,
                Λ / (u ^ 2 * (u ^ 2 + 1 - Λ ^ 2)) =
                (Λ / (1 - Λ ^ 2)) * (1 / u ^ 2 - 1 / (u ^ 2 + c ^ 2)) := by
              intro u hu
              have hu1 : Λ ≤ u := (Set.uIcc_of_le hΛ_le ▸ hu).1
              have hu_ne : u ≠ 0 := ne_of_gt (lt_of_lt_of_le hΛ hu1)
              have hd_ne : u ^ 2 + c ^ 2 ≠ 0 := ne_of_gt (by positivity)
              rw [show u ^ 2 + 1 - Λ ^ 2 = u ^ 2 + c ^ 2 by rw [hc2]; ring]
              field_simp [hu_ne, hd_ne, h1mΛ2_ne]; rw [hc2]; ring
            rw [intervalIntegral.integral_congr hrew_u, intervalIntegral.integral_const_mul]
            have hc1 : ContinuousOn (fun u : ℝ => 1 / u ^ 2) (Set.Icc Λ U) :=
              continuousOn_const.div (continuous_pow 2).continuousOn
                (fun u hu => pow_ne_zero 2 (ne_of_gt (lt_of_lt_of_le hΛ hu.1)))
            have hc2_int : Continuous (fun u : ℝ => 1 / (u ^ 2 + c ^ 2)) :=
              continuous_const.div ((continuous_pow 2).add continuous_const)
                (fun u => ne_of_gt (by positivity))
            rw [intervalIntegral.integral_sub (hc1.intervalIntegrable_of_Icc hΛ_le)
              (hc2_int.intervalIntegrable _ _)]
            have hint1 : ∫ u in Λ..U, (1 : ℝ) / u ^ 2 = Λ⁻¹ - U⁻¹ := by
              have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
                (f := fun u : ℝ => -u⁻¹) (f' := fun u : ℝ => (1 : ℝ) / u ^ 2) (a := Λ) (b := U)
                (fun u hu => by
                  have hu_ne : u ≠ 0 := ne_of_gt (lt_of_lt_of_le hΛ (Set.uIcc_of_le hΛ_le ▸ hu).1)
                  refine ((hasDerivAt_id u).inv hu_ne).neg.congr_deriv ?_
                  simp only [id_eq]; field_simp [hu_ne])
                (hc1.intervalIntegrable_of_Icc hΛ_le)
              rw [hftc]; ring
            -- Evaluate ∫_Λ^U 1/(u² + c²) du via u(θ) = c * sin θ / cos θ on [arcsin Λ, arcsin(U/√(L+1))]
            set qU := U / Real.sqrt (L + 1)
            have hL1_pos : 0 < L + 1 := by linarith
            have hU2_c2 : U ^ 2 + c ^ 2 = L + 1 := by
              rw [Real.sq_sqrt (by positivity), hc2]; ring
            have hqU_nn : 0 ≤ qU := by positivity
            have hqU_lt1 : qU < 1 := by
              dsimp only [qU]
              rw [div_lt_one (Real.sqrt_pos.mpr hL1_pos)]
              exact Real.sqrt_lt_sqrt (by positivity) (by nlinarith only [hΛ, hlt])
            have hqU_ge_Λ : Λ ≤ qU := by
              dsimp only [qU]
              rw [le_div_iff₀ (Real.sqrt_pos.mpr hL1_pos)]
              have hsq : (Λ * Real.sqrt (L + 1)) ^ 2 ≤ U ^ 2 := by
                rw [mul_pow, Real.sq_sqrt (le_of_lt hL1_pos), Real.sq_sqrt (by positivity)]
                have hΛ2_lt1 : Λ ^ 2 < 1 := by nlinarith only [hΛ, hlt]
                nlinarith only [hL, hΛ2_lt1]
              nlinarith only [hsq, hU_pos, mul_nonneg (le_of_lt hΛ) (Real.sqrt_nonneg (L + 1))]
            set θa := Real.arcsin Λ
            set θb := Real.arcsin qU
            have hθa_le_θb : θa ≤ θb := Real.arcsin_le_arcsin hqU_ge_Λ
            have hθa_pos : 0 < θa := Real.arcsin_pos.mpr hΛ
            have hθb_lt : θb < Real.pi / 2 := Real.arcsin_lt_pi_div_two.mpr hqU_lt1
            have hcos_pos : ∀ θ ∈ Set.uIcc θa θb, 0 < Real.cos θ := by
              intro θ hθ
              have hθ' : θa ≤ θ ∧ θ ≤ θb := by simpa [Set.uIcc_of_le hθa_le_θb] using hθ
              exact Real.cos_pos_of_mem_Ioo ⟨by linarith only [hθ'.1, hθa_pos, Real.pi_pos],
                by linarith only [hθ'.2, hθb_lt]⟩
            have hsub := m37_integral_comp_mul_deriv (a := θa) (b := θb)
              (f := fun θ => c * (Real.sin θ / Real.cos θ))
              (f' := fun θ => c / (Real.cos θ) ^ 2)
              (g := fun u => 1 / (u ^ 2 + c ^ 2))
              (fun θ hθ => by
                have hcn : Real.cos θ ≠ 0 := ne_of_gt (hcos_pos θ hθ)
                refine (((Real.hasDerivAt_sin θ).div (Real.hasDerivAt_cos θ) hcn).const_mul c).congr_deriv ?_
                have hsc := Real.sin_sq_add_cos_sq θ
                field_simp [hcn]; linear_combination hsc)
              (continuousOn_const.div ((Real.continuous_cos.pow 2).continuousOn)
                (fun θ hθ => pow_ne_zero 2 (ne_of_gt (hcos_pos θ (by
                  simpa [Set.uIcc_of_le hθa_le_θb] using hθ)))))
              hc2_int
            have hfa : c * (Real.sin θa / Real.cos θa) = Λ := by
              rw [Real.sin_arcsin (by linarith only [hΛ]) (le_of_lt hlt), Real.cos_arcsin]
              have : Real.sqrt (1 - Λ ^ 2) = c := rfl
              rw [this]; field_simp [hc_ne]
            have hfb : c * (Real.sin θb / Real.cos θb) = U := by
              rw [Real.sin_arcsin (by linarith only [hqU_nn]) (le_of_lt hqU_lt1), Real.cos_arcsin]
              have hcos_qU : Real.sqrt (1 - qU ^ 2) = c / Real.sqrt (L + 1) := by
                have h1 : 1 - qU ^ 2 = c ^ 2 / (L + 1) := by
                  dsimp only [qU]
                  rw [div_pow, Real.sq_sqrt (le_of_lt hL1_pos), Real.sq_sqrt (by positivity), hc2]
                  field_simp [ne_of_gt hL1_pos]; ring
                rw [h1, Real.sqrt_div (sq_nonneg c), Real.sqrt_sq (le_of_lt hc_pos)]
              rw [hcos_qU]; dsimp only [qU]
              have hsL_ne : Real.sqrt (L + 1) ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hL1_pos)
              field_simp [hc_ne, hsL_ne]
            rw [hfa, hfb] at hsub
            have hpt_θ : ∀ θ ∈ Set.uIcc θa θb,
                (1 / ((c * (Real.sin θ / Real.cos θ)) ^ 2 + c ^ 2)) * (c / (Real.cos θ) ^ 2) = c⁻¹ := by
              intro θ hθ
              have hcn : Real.cos θ ≠ 0 := ne_of_gt (hcos_pos θ hθ)
              have hsc := Real.sin_sq_add_cos_sq θ
              have hden : (c * (Real.sin θ / Real.cos θ)) ^ 2 + c ^ 2 = c ^ 2 / (Real.cos θ) ^ 2 := by
                field_simp [hcn]; linear_combination hsc
              rw [hden]; field_simp [hcn, hc_ne]
            have hint2 : ∫ u in Λ..U, (1 : ℝ) / (u ^ 2 + c ^ 2) = (θb - θa) / c := by
              rw [← hsub, intervalIntegral.integral_congr hpt_θ, intervalIntegral.integral_const,
                smul_eq_mul]; ring
            have hθdiff : θb - θa = Real.arccos Λ - Real.arccos qU := by
              dsimp only [θa, θb]
              rw [Real.arccos_eq_pi_div_two_sub_arcsin, Real.arccos_eq_pi_div_two_sub_arcsin]; ring
            rw [hint1, hint2, hθdiff]
            dsimp only [U, qU]
            field_simp [hΛ_ne, hc_ne, h1mΛ2_ne]; ring
          -- Limit of qU = √(L + Λ²) / √(L + 1) → 1 ⇒ arccos qU → 0
          have hqU_lim : Tendsto (fun L : ℝ => Real.sqrt (L + Λ ^ 2) / Real.sqrt (L + 1)) atTop (nhds 1) := by
            have h1 : Tendsto (fun L : ℝ => Real.sqrt ((1 + Λ ^ 2 * L⁻¹) / (1 + L⁻¹))) atTop (nhds 1) := by
              have hnum : Tendsto (fun L : ℝ => 1 + Λ ^ 2 * L⁻¹) atTop (nhds 1) := by
                simpa using (tendsto_const_nhds (x := (1 : ℝ))).add (tendsto_inv_atTop_zero.const_mul (Λ ^ 2))
              have hden : Tendsto (fun L : ℝ => 1 + L⁻¹) atTop (nhds 1) := by
                simpa using (tendsto_const_nhds (x := (1 : ℝ))).add tendsto_inv_atTop_zero
              have hq : Tendsto (fun L : ℝ => (1 + Λ ^ 2 * L⁻¹) / (1 + L⁻¹)) atTop (nhds (1 / 1)) :=
                hnum.div hden (by norm_num)
              rw [div_one] at hq
              have hsq : Tendsto (fun L : ℝ => Real.sqrt ((1 + Λ ^ 2 * L⁻¹) / (1 + L⁻¹)))
                  atTop (nhds (Real.sqrt 1)) :=
                (Real.continuous_sqrt.continuousAt (x := (1 : ℝ))).tendsto.comp hq
              rwa [Real.sqrt_one] at hsq
            refine h1.congr' ?_
            filter_upwards [eventually_gt_atTop (0 : ℝ)] with L hL
            have hLne : L ≠ 0 := ne_of_gt hL
            rw [← Real.sqrt_div (by positivity : 0 ≤ L + Λ ^ 2)]
            congr 1; field_simp [hLne]
          have harc_lim : Tendsto
              (fun L : ℝ => Real.arccos (Real.sqrt (L + Λ ^ 2) / Real.sqrt (L + 1))) atTop (nhds 0) := by
            have hcomp : Tendsto
                (fun L : ℝ => Real.arccos (Real.sqrt (L + Λ ^ 2) / Real.sqrt (L + 1)))
                atTop (nhds (Real.arccos 1)) :=
              (Real.continuous_arccos.continuousAt (x := (1 : ℝ))).tendsto.comp hqU_lim
            rwa [Real.arccos_one] at hcomp
          have hrem : Tendsto
              (fun L : ℝ => (Λ / (1 - Λ ^ 2)) *
                (Real.arccos (Real.sqrt (L + Λ ^ 2) / Real.sqrt (L + 1)) / c -
                  (Real.sqrt (L + Λ ^ 2))⁻¹)) atTop (nhds 0) := by
            simpa using ((harc_lim.div_const c).sub hinv_u).const_mul (Λ / (1 - Λ ^ 2))
          have ht := (tendsto_const_nhds (x := (1 / (1 - Λ ^ 2)) * (1 - Λ * Real.arccos Λ / c))).add hrem
          rw [add_zero] at ht
          refine ht.congr' ?_
          filter_upwards [eventually_ge_atTop (0 : ℝ)] with L hL
          exact (hval L hL).symm
    -- Deduce all 9 entries from hC22_lim, trace → 1, (0,0) = (1,1), and off-diagonals = 0
    intro a b
    by_cases hab : a = b
    · subst hab
      have h00_lim : Tendsto (fun L : ℝ => carlsonDepolPartial L M 0 0) atTop
          (nhds ((1 - spheroidalNz Λ) / 2)) := by
        have htr_lim : Tendsto (fun L : ℝ => (carlsonDepolPartial L M).trace) atTop (nhds 1) := hM_tr.2
        have hsub := (htr_lim.sub hC22_lim).div_const 2
        refine hsub.congr' ?_
        filter_upwards [eventually_ge_atTop (0 : ℝ)] with L hL
        have heq := (hC_diag L hL).2.1
        rw [m37_trace_expand]; linarith only [heq]
      fin_cases a <;> (dsimp only; simp only [Nsph, Matrix.diagonal, Matrix.of_apply, Fin.zero_eta,
        Fin.mk_one, Fin.reduceFinMk, ↓reduceIte, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons])
      · exact h00_lim
      · refine h00_lim.congr' ?_
        filter_upwards [eventually_ge_atTop (0 : ℝ)] with L hL
        exact (hC_diag L hL).2.1
      · exact hC22_lim
    · simp only [Nsph, Matrix.diagonal, Matrix.of_apply, hab, ↓reduceIte]
      refine tendsto_const_nhds.congr' ?_
      filter_upwards [eventually_ge_atTop (0 : ℝ)] with L hL
      exact ((hC_diag L hL).1 a b hab).symm
  exact hCarl_lim

private lemma m37_spheroidal_fourier_and_carlson {Λ : ℝ} (hΛ : 0 < Λ) :
    let B := Matrix.diagonal ![1, 1, Λ⁻¹]
    let M := Matrix.diagonal ![1, 1, Λ⁻¹ ^ 2]
    let Nsph := Matrix.diagonal ![(1 - spheroidalNz Λ) / 2, (1 - spheroidalNz Λ) / 2, spheroidalNz Λ]
    fourierDepolMat B = Nsph ∧
    (∀ a b : Fin 3, Tendsto (fun L : ℝ => carlsonDepolPartial L M a b) atTop (nhds (Nsph a b))) ∧
    0 < spheroidalNz Λ ∧ spheroidalNz Λ < 1 := by
  obtain ⟨hF, hlo, hhi⟩ := m37_spheroidal_fourier hΛ
  exact ⟨hF, m37_spheroidal_carlson hΛ, hlo, hhi⟩

-- Exact Newton homoeoid vanishing on spheroidal shells (zero compact support needed on E_R(M)!)
private lemma m37_newton_homoeoid_vanish {Λ : ℝ} (hΛ : 0 < Λ) (a b : Fin 3) :
    ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
      newtonQuadKernel ![Real.sqrt (1 - μ ^ 2) * Real.cos φ,
        Real.sqrt (1 - μ ^ 2) * Real.sin φ, Λ * μ] a b = 0 := by
  have hΛ2_pos : 0 < Λ ^ 2 := sq_pos_of_pos hΛ
  set P : ℝ → ℝ := fun μ => 1 + (Λ ^ 2 - 1) * μ ^ 2
  have hP_pos : ∀ μ : ℝ, -1 ≤ μ → μ ≤ 1 → 0 < P μ := by
    intro μ h1 h2
    have hrew : P μ = (1 - μ ^ 2) + Λ ^ 2 * μ ^ 2 := by dsimp only [P]; ring
    rw [hrew]
    by_cases hm : μ = 0
    · rw [hm]; norm_num
    · nlinarith only [hΛ2_pos, sq_pos_of_ne_zero hm, h1, h2]
  have hsq_pt : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1, ∀ φ : ℝ,
      vecSqNorm ![Real.sqrt (1 - μ ^ 2) * Real.cos φ,
        Real.sqrt (1 - μ ^ 2) * Real.sin φ, Λ * μ] = P μ := by
    intro μ hμ φ
    have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
    have hsq : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith only [hμ'.1, hμ'.2])
    have hcs := Real.sin_sq_add_cos_sq φ
    simp only [m37_vecSqNorm_expand, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons]
    calc (Real.sqrt (1 - μ ^ 2) * Real.cos φ) ^ 2 + (Real.sqrt (1 - μ ^ 2) * Real.sin φ) ^ 2 + (Λ * μ) ^ 2
        = Real.sqrt (1 - μ ^ 2) ^ 2 * (Real.sin φ ^ 2 + Real.cos φ ^ 2) + Λ ^ 2 * μ ^ 2 := by ring
      _ = (1 - μ ^ 2) * 1 + Λ ^ 2 * μ ^ 2 := by rw [hsq, hcs]
      _ = P μ := by dsimp only [P]; ring
  -- Evaluate the (2, 2) component by 3-line FTC!
  have h22 : ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
      newtonQuadKernel ![Real.sqrt (1 - μ ^ 2) * Real.cos φ,
        Real.sqrt (1 - μ ^ 2) * Real.sin φ, Λ * μ] 2 2 = 0 := by
    have hφ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
        (∫ φ in (0 : ℝ)..(2 * Real.pi),
          newtonQuadKernel ![Real.sqrt (1 - μ ^ 2) * Real.cos φ,
            Real.sqrt (1 - μ ^ 2) * Real.sin φ, Λ * μ] 2 2) =
        ((2 * Λ ^ 2 + 1) * μ ^ 2 - 1) / (2 * Real.sqrt (P μ) ^ 5) := by
      intro μ hμ
      have hpt : ∀ φ : ℝ,
          newtonQuadKernel ![Real.sqrt (1 - μ ^ 2) * Real.cos φ,
            Real.sqrt (1 - μ ^ 2) * Real.sin φ, Λ * μ] 2 2 =
          ((2 * Λ ^ 2 + 1) * μ ^ 2 - 1) / (4 * Real.pi * Real.sqrt (P μ) ^ 5) := by
        intro φ
        simp only [newtonQuadKernel, Matrix.of_apply, ↓reduceIte, mul_one, hsq_pt μ hμ φ,
          Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
        dsimp only [P]; ring
      simp_rw [hpt, intervalIntegral.integral_const, smul_eq_mul]
      have hpi_ne : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
      field_simp [hpi_ne]; ring
    rw [intervalIntegral.integral_congr hφ]
    have hcont : ContinuousOn (fun μ : ℝ => ((2 * Λ ^ 2 + 1) * μ ^ 2 - 1) / (2 * Real.sqrt (P μ) ^ 5))
        (Set.Icc (-1) 1) :=
      ((continuous_const.mul (continuous_pow 2)).sub continuous_const).continuousOn.div
        (continuous_const.mul ((Real.continuous_sqrt.comp
          (continuous_const.add (continuous_const.mul (continuous_pow 2)))).pow 5)).continuousOn
        (fun μ hμ => by
          have := Real.sqrt_pos.mpr (hP_pos μ hμ.1 hμ.2); positivity)
    have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
      (f := fun μ : ℝ => (1 / 2 : ℝ) * (μ * (μ ^ 2 - 1)) / Real.sqrt (P μ) ^ 3)
      (f' := fun μ : ℝ => ((2 * Λ ^ 2 + 1) * μ ^ 2 - 1) / (2 * Real.sqrt (P μ) ^ 5))
      (a := -1) (b := 1)
      (fun μ hμ => by
        have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
        have hPp : 0 < P μ := hP_pos μ hμ'.1 hμ'.2
        have hsqp : 0 < Real.sqrt (P μ) := Real.sqrt_pos.mpr hPp
        have hsq_ne : Real.sqrt (P μ) ≠ 0 := ne_of_gt hsqp
        have hsq2 : Real.sqrt (P μ) ^ 2 = P μ := Real.sq_sqrt (le_of_lt hPp)
        have hnum : HasDerivAt (fun x : ℝ => (1 / 2 : ℝ) * (x * (x ^ 2 - 1)))
            ((1 / 2 : ℝ) * (3 * μ ^ 2 - 1)) μ := by
          refine (((hasDerivAt_id μ).mul (((hasDerivAt_id μ).pow 2).sub_const 1)).const_mul (1 / 2 : ℝ)).congr_deriv ?_
          simp only [id_eq, Pi.pow_apply]; ring
        have hPd : HasDerivAt P (2 * (Λ ^ 2 - 1) * μ) μ := by
          refine (((((hasDerivAt_id μ).pow 2).const_mul (Λ ^ 2 - 1)).const_add 1)).congr_deriv ?_
          simp only [id_eq]; ring
        have hsqd := (m37_hasDerivAt_sqrt_pos hPp).comp μ hPd
        have hden : HasDerivAt (fun x : ℝ => Real.sqrt (P x) ^ 3)
            (3 * Real.sqrt (P μ) ^ 2 * ((1 / (2 * Real.sqrt (P μ))) * (2 * (Λ ^ 2 - 1) * μ))) μ := by
          refine (hsqd.pow 3).congr_deriv ?_
          simp only [Function.comp_apply, Nat.cast_ofNat, Nat.reduceSub]
        refine (hnum.div hden (pow_ne_zero 3 hsq_ne)).congr_deriv ?_
        have hsq5 : Real.sqrt (P μ) ^ 5 = Real.sqrt (P μ) * (Real.sqrt (P μ) ^ 2) ^ 2 := by ring
        have hsq3 : Real.sqrt (P μ) ^ 3 = Real.sqrt (P μ) * Real.sqrt (P μ) ^ 2 := by ring
        have hsq6 : (Real.sqrt (P μ) ^ 3) ^ 2 = (Real.sqrt (P μ) ^ 2) ^ 3 := by ring
        rw [hsq5, hsq6, hsq3, hsq2]
        have hPp_ne : P μ ≠ 0 := ne_of_gt hPp
        field_simp [hsq_ne, hPp_ne]
        rw [hsq2]; dsimp only [P]; ring)
      (hcont.intervalIntegrable_of_Icc (by norm_num))
    rw [hftc]; norm_num
  -- Off-diagonals vanish by azimuthal integration; (0,0) = (1,1) = -(1/2)(2,2) = 0!
  have h00_11 :
      (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
        newtonQuadKernel ![Real.sqrt (1 - μ ^ 2) * Real.cos φ,
          Real.sqrt (1 - μ ^ 2) * Real.sin φ, Λ * μ] 0 0) =
      (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
        newtonQuadKernel ![Real.sqrt (1 - μ ^ 2) * Real.cos φ,
          Real.sqrt (1 - μ ^ 2) * Real.sin φ, Λ * μ] 1 1) := by
    refine intervalIntegral.integral_congr fun μ hμ => ?_
    have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
    have hsq : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith only [hμ'.1, hμ'.2])
    set Dμ := 4 * Real.pi * Real.sqrt (P μ) ^ 5
    have hL : (∫ φ in (0 : ℝ)..(2 * Real.pi),
        newtonQuadKernel ![Real.sqrt (1 - μ ^ 2) * Real.cos φ,
          Real.sqrt (1 - μ ^ 2) * Real.sin φ, Λ * μ] 0 0) =
        ((3 * (1 - μ ^ 2)) / Dμ) * Real.pi - (P μ / Dμ) * (2 * Real.pi) := by
      have hpt : ∀ φ : ℝ,
          newtonQuadKernel ![Real.sqrt (1 - μ ^ 2) * Real.cos φ,
            Real.sqrt (1 - μ ^ 2) * Real.sin φ, Λ * μ] 0 0 =
          ((3 * (1 - μ ^ 2)) / Dμ) * (Real.cos φ) ^ 2 - P μ / Dμ := by
        intro φ
        simp only [newtonQuadKernel, Matrix.of_apply, ↓reduceIte, mul_one, hsq_pt μ hμ φ,
          Matrix.cons_val_zero]
        have : 3 * (Real.sqrt (1 - μ ^ 2) * Real.cos φ) * (Real.sqrt (1 - μ ^ 2) * Real.cos φ) =
            3 * Real.sqrt (1 - μ ^ 2) ^ 2 * Real.cos φ ^ 2 := by ring
        rw [this, hsq]; dsimp only [Dμ]; ring
      simp_rw [hpt]
      rw [intervalIntegral.integral_sub
          (Continuous.intervalIntegrable (by fun_prop) _ _) intervalIntegrable_const,
        intervalIntegral.integral_const_mul, m37_int_cos_sq_2pi,
        intervalIntegral.integral_const, smul_eq_mul]; ring
    have hR : (∫ φ in (0 : ℝ)..(2 * Real.pi),
        newtonQuadKernel ![Real.sqrt (1 - μ ^ 2) * Real.cos φ,
          Real.sqrt (1 - μ ^ 2) * Real.sin φ, Λ * μ] 1 1) =
        ((3 * (1 - μ ^ 2)) / Dμ) * Real.pi - (P μ / Dμ) * (2 * Real.pi) := by
      have hpt : ∀ φ : ℝ,
          newtonQuadKernel ![Real.sqrt (1 - μ ^ 2) * Real.cos φ,
            Real.sqrt (1 - μ ^ 2) * Real.sin φ, Λ * μ] 1 1 =
          ((3 * (1 - μ ^ 2)) / Dμ) * (Real.sin φ) ^ 2 - P μ / Dμ := by
        intro φ
        simp only [newtonQuadKernel, Matrix.of_apply, ↓reduceIte, mul_one, hsq_pt μ hμ φ,
          Matrix.cons_val_zero, Matrix.cons_val_one]
        have : 3 * (Real.sqrt (1 - μ ^ 2) * Real.sin φ) * (Real.sqrt (1 - μ ^ 2) * Real.sin φ) =
            3 * Real.sqrt (1 - μ ^ 2) ^ 2 * Real.sin φ ^ 2 := by ring
        rw [this, hsq]; dsimp only [Dμ]; ring
      simp_rw [hpt]
      rw [intervalIntegral.integral_sub
          (Continuous.intervalIntegrable (by fun_prop) _ _) intervalIntegrable_const,
        intervalIntegral.integral_const_mul, m37_int_sin_sq_2pi,
        intervalIntegral.integral_const, smul_eq_mul]; ring
    rw [hL, hR]
  have htr0 :
      (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
        newtonQuadKernel ![Real.sqrt (1 - μ ^ 2) * Real.cos φ,
          Real.sqrt (1 - μ ^ 2) * Real.sin φ, Λ * μ] 0 0) +
      (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
        newtonQuadKernel ![Real.sqrt (1 - μ ^ 2) * Real.cos φ,
          Real.sqrt (1 - μ ^ 2) * Real.sin φ, Λ * μ] 1 1) +
      (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
        newtonQuadKernel ![Real.sqrt (1 - μ ^ 2) * Real.cos φ,
          Real.sqrt (1 - μ ^ 2) * Real.sin φ, Λ * μ] 2 2) = 0 := by
    have hcont_i : ∀ i : Fin 3, ContinuousOn (fun μ : ℝ =>
        ∫ φ in (0 : ℝ)..(2 * Real.pi),
          newtonQuadKernel ![Real.sqrt (1 - μ ^ 2) * Real.cos φ,
            Real.sqrt (1 - μ ^ 2) * Real.sin φ, Λ * μ] i i) (Set.Icc (-1) 1) := by
      intro i
      refine m37_contOn_intervalIntegral (by norm_num : (-1 : ℝ) ≤ 1) (le_of_lt Real.two_pi_pos) ?_
      have hvec : Continuous (fun p : ℝ × ℝ =>
          (![Real.sqrt (1 - p.1 ^ 2) * Real.cos p.2,
            Real.sqrt (1 - p.1 ^ 2) * Real.sin p.2, Λ * p.1] : Vec3)) := by
        refine continuous_pi fun k => ?_
        fin_cases k
        · change Continuous (fun p : ℝ × ℝ => Real.sqrt (1 - p.1 ^ 2) * Real.cos p.2); fun_prop
        · change Continuous (fun p : ℝ × ℝ => Real.sqrt (1 - p.1 ^ 2) * Real.sin p.2); fun_prop
        · change Continuous (fun p : ℝ × ℝ => Λ * p.1); fun_prop
      have hsq : Continuous (fun p : ℝ × ℝ => vecSqNorm ![Real.sqrt (1 - p.1 ^ 2) * Real.cos p.2,
          Real.sqrt (1 - p.1 ^ 2) * Real.sin p.2, Λ * p.1]) := by
        have : (fun p : ℝ × ℝ => vecSqNorm ![Real.sqrt (1 - p.1 ^ 2) * Real.cos p.2,
            Real.sqrt (1 - p.1 ^ 2) * Real.sin p.2, Λ * p.1]) =
            fun p => (Real.sqrt (1 - p.1 ^ 2) * Real.cos p.2) ^ 2 +
              (Real.sqrt (1 - p.1 ^ 2) * Real.sin p.2) ^ 2 + (Λ * p.1) ^ 2 := by
          funext p; simp [m37_vecSqNorm_expand]
        rw [this]; fun_prop
      have hi : Continuous (fun p : ℝ × ℝ => (![Real.sqrt (1 - p.1 ^ 2) * Real.cos p.2,
          Real.sqrt (1 - p.1 ^ 2) * Real.sin p.2, Λ * p.1] : Vec3) i) := (continuous_apply i).comp hvec
      have hden_ne : ∀ p ∈ Set.Icc (-1 : ℝ) 1 ×ˢ Set.Icc (0 : ℝ) (2 * Real.pi),
          4 * Real.pi * (Real.sqrt (vecSqNorm ![Real.sqrt (1 - p.1 ^ 2) * Real.cos p.2,
            Real.sqrt (1 - p.1 ^ 2) * Real.sin p.2, Λ * p.1])) ^ 5 ≠ 0 := by
        intro p hp
        have hμ' : p.1 ∈ Set.uIcc (-1 : ℝ) 1 := by
          simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hp.1
        rw [hsq_pt p.1 hμ' p.2]
        have := Real.sqrt_pos.mpr (hP_pos p.1 hp.1.1 hp.1.2); positivity
      have hrew : (fun p : ℝ × ℝ => newtonQuadKernel ![Real.sqrt (1 - p.1 ^ 2) * Real.cos p.2,
          Real.sqrt (1 - p.1 ^ 2) * Real.sin p.2, Λ * p.1] i i) =
          fun p => (3 * (![Real.sqrt (1 - p.1 ^ 2) * Real.cos p.2,
              Real.sqrt (1 - p.1 ^ 2) * Real.sin p.2, Λ * p.1] : Vec3) i ^ 2 -
            vecSqNorm ![Real.sqrt (1 - p.1 ^ 2) * Real.cos p.2,
              Real.sqrt (1 - p.1 ^ 2) * Real.sin p.2, Λ * p.1]) /
            (4 * Real.pi * (Real.sqrt (vecSqNorm ![Real.sqrt (1 - p.1 ^ 2) * Real.cos p.2,
              Real.sqrt (1 - p.1 ^ 2) * Real.sin p.2, Λ * p.1])) ^ 5) := by
        funext p; simp only [newtonQuadKernel, Matrix.of_apply, ↓reduceIte, mul_one]; ring
      rw [hrew]
      exact ((continuous_const.mul (hi.pow 2)).sub hsq).continuousOn.div
        (continuous_const.mul ((Real.continuous_sqrt.comp hsq).pow 5)).continuousOn hden_ne
    rw [← intervalIntegral.integral_add ((hcont_i 0).intervalIntegrable_of_Icc (by norm_num))
        ((hcont_i 1).intervalIntegrable_of_Icc (by norm_num)),
      ← intervalIntegral.integral_add ((m37_contOn_add (hcont_i 0) (hcont_i 1)).intervalIntegrable_of_Icc (by norm_num))
        ((hcont_i 2).intervalIntegrable_of_Icc (by norm_num))]
    have hzero : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
        ((∫ φ in (0 : ℝ)..(2 * Real.pi), newtonQuadKernel ![Real.sqrt (1 - μ ^ 2) * Real.cos φ,
            Real.sqrt (1 - μ ^ 2) * Real.sin φ, Λ * μ] 0 0) +
         (∫ φ in (0 : ℝ)..(2 * Real.pi), newtonQuadKernel ![Real.sqrt (1 - μ ^ 2) * Real.cos φ,
            Real.sqrt (1 - μ ^ 2) * Real.sin φ, Λ * μ] 1 1)) +
        (∫ φ in (0 : ℝ)..(2 * Real.pi), newtonQuadKernel ![Real.sqrt (1 - μ ^ 2) * Real.cos φ,
            Real.sqrt (1 - μ ^ 2) * Real.sin φ, Λ * μ] 2 2) = 0 := by
      intro μ hμ
      have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
      have hPne : 4 * Real.pi * Real.sqrt (P μ) ^ 5 ≠ 0 := by
        have := Real.sqrt_pos.mpr (hP_pos μ hμ'.1 hμ'.2); positivity
      have hcφ : ∀ i : Fin 3, Continuous (fun φ : ℝ =>
          newtonQuadKernel ![Real.sqrt (1 - μ ^ 2) * Real.cos φ,
            Real.sqrt (1 - μ ^ 2) * Real.sin φ, Λ * μ] i i) := by
        intro i
        have hrew : (fun φ : ℝ => newtonQuadKernel ![Real.sqrt (1 - μ ^ 2) * Real.cos φ,
            Real.sqrt (1 - μ ^ 2) * Real.sin φ, Λ * μ] i i) = fun φ =>
            (3 * (![Real.sqrt (1 - μ ^ 2) * Real.cos φ,
              Real.sqrt (1 - μ ^ 2) * Real.sin φ, Λ * μ] : Vec3) i ^ 2 - P μ) /
            (4 * Real.pi * Real.sqrt (P μ) ^ 5) := by
          funext φ; simp only [newtonQuadKernel, Matrix.of_apply, ↓reduceIte, mul_one, hsq_pt μ hμ φ]; ring
        rw [hrew]
        fin_cases i <;> (dsimp only; simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk,
          Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.head_cons, Matrix.tail_cons]) <;> fun_prop
      rw [← intervalIntegral.integral_add ((hcφ 0).intervalIntegrable _ _) ((hcφ 1).intervalIntegrable _ _),
        ← intervalIntegral.integral_add ((m37_cont_add (hcφ 0) (hcφ 1)).intervalIntegrable _ _) ((hcφ 2).intervalIntegrable _ _)]
      have hpt0 : ∀ φ : ℝ,
          newtonQuadKernel ![Real.sqrt (1 - μ ^ 2) * Real.cos φ, Real.sqrt (1 - μ ^ 2) * Real.sin φ, Λ * μ] 0 0 +
          newtonQuadKernel ![Real.sqrt (1 - μ ^ 2) * Real.cos φ, Real.sqrt (1 - μ ^ 2) * Real.sin φ, Λ * μ] 1 1 +
          newtonQuadKernel ![Real.sqrt (1 - μ ^ 2) * Real.cos φ, Real.sqrt (1 - μ ^ 2) * Real.sin φ, Λ * μ] 2 2 = 0 := by
        intro φ
        simp only [newtonQuadKernel, Matrix.of_apply, ↓reduceIte, mul_one, m37_vecSqNorm_expand]
        ring
      simp_rw [hpt0, intervalIntegral.integral_zero]
    rw [intervalIntegral.integral_congr hzero, intervalIntegral.integral_zero]
  fin_cases a <;> fin_cases b <;> (dsimp only; simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk])
  · linarith only [h22, h00_11, htr0]
  · refine (intervalIntegral.integral_congr fun μ hμ => ?_).trans intervalIntegral.integral_zero
    have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
    have hsq : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith only [hμ'.1, hμ'.2])
    have hpt : ∀ φ : ℝ,
        newtonQuadKernel ![Real.sqrt (1 - μ ^ 2) * Real.cos φ, Real.sqrt (1 - μ ^ 2) * Real.sin φ, Λ * μ] 0 1 =
        (3 * (1 - μ ^ 2) / (4 * Real.pi * Real.sqrt (P μ) ^ 5)) * (Real.cos φ * Real.sin φ) := by
      intro φ
      simp only [newtonQuadKernel, Matrix.of_apply, Fin.reduceEq, ↓reduceIte, mul_zero, sub_zero,
        hsq_pt μ hμ φ, Matrix.cons_val_zero, Matrix.cons_val_one]
      calc 3 * (Real.sqrt (1 - μ ^ 2) * Real.cos φ) * (Real.sqrt (1 - μ ^ 2) * Real.sin φ) /
            (4 * Real.pi * Real.sqrt (P μ) ^ 5)
          = 3 * Real.sqrt (1 - μ ^ 2) ^ 2 / (4 * Real.pi * Real.sqrt (P μ) ^ 5) *
              (Real.cos φ * Real.sin φ) := by ring
        _ = 3 * (1 - μ ^ 2) / (4 * Real.pi * Real.sqrt (P μ) ^ 5) * (Real.cos φ * Real.sin φ) := by rw [hsq]
    simp_rw [hpt, intervalIntegral.integral_const_mul, m37_int_cos_sin_2pi, mul_zero]
  · refine (intervalIntegral.integral_congr fun μ hμ => ?_).trans intervalIntegral.integral_zero
    have hpt : ∀ φ : ℝ,
        newtonQuadKernel ![Real.sqrt (1 - μ ^ 2) * Real.cos φ, Real.sqrt (1 - μ ^ 2) * Real.sin φ, Λ * μ] 0 2 =
        (3 * Real.sqrt (1 - μ ^ 2) * Λ * μ / (4 * Real.pi * Real.sqrt (P μ) ^ 5)) * Real.cos φ := by
      intro φ
      simp only [newtonQuadKernel, Matrix.of_apply, Fin.reduceEq, ↓reduceIte, mul_zero, sub_zero,
        hsq_pt μ hμ φ, Matrix.cons_val_zero, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
      ring
    simp_rw [hpt, intervalIntegral.integral_const_mul, m37_int_cos_2pi, mul_zero]
  · refine (intervalIntegral.integral_congr fun μ hμ => ?_).trans intervalIntegral.integral_zero
    have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
    have hsq : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith only [hμ'.1, hμ'.2])
    have hpt : ∀ φ : ℝ,
        newtonQuadKernel ![Real.sqrt (1 - μ ^ 2) * Real.cos φ, Real.sqrt (1 - μ ^ 2) * Real.sin φ, Λ * μ] 1 0 =
        (3 * (1 - μ ^ 2) / (4 * Real.pi * Real.sqrt (P μ) ^ 5)) * (Real.cos φ * Real.sin φ) := by
      intro φ
      simp only [newtonQuadKernel, Matrix.of_apply, Fin.reduceEq, ↓reduceIte, mul_zero, sub_zero,
        hsq_pt μ hμ φ, Matrix.cons_val_zero, Matrix.cons_val_one]
      calc 3 * (Real.sqrt (1 - μ ^ 2) * Real.sin φ) * (Real.sqrt (1 - μ ^ 2) * Real.cos φ) /
            (4 * Real.pi * Real.sqrt (P μ) ^ 5)
          = 3 * Real.sqrt (1 - μ ^ 2) ^ 2 / (4 * Real.pi * Real.sqrt (P μ) ^ 5) *
              (Real.cos φ * Real.sin φ) := by ring
        _ = 3 * (1 - μ ^ 2) / (4 * Real.pi * Real.sqrt (P μ) ^ 5) * (Real.cos φ * Real.sin φ) := by rw [hsq]
    simp_rw [hpt, intervalIntegral.integral_const_mul, m37_int_cos_sin_2pi, mul_zero]
  · linarith only [h22, h00_11, htr0]
  · refine (intervalIntegral.integral_congr fun μ hμ => ?_).trans intervalIntegral.integral_zero
    have hpt : ∀ φ : ℝ,
        newtonQuadKernel ![Real.sqrt (1 - μ ^ 2) * Real.cos φ, Real.sqrt (1 - μ ^ 2) * Real.sin φ, Λ * μ] 1 2 =
        (3 * Real.sqrt (1 - μ ^ 2) * Λ * μ / (4 * Real.pi * Real.sqrt (P μ) ^ 5)) * Real.sin φ := by
      intro φ
      simp only [newtonQuadKernel, Matrix.of_apply, Fin.reduceEq, ↓reduceIte, mul_zero, sub_zero,
        hsq_pt μ hμ φ, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons]
      ring
    simp_rw [hpt, intervalIntegral.integral_const_mul, m37_int_sin_2pi, mul_zero]
  · refine (intervalIntegral.integral_congr fun μ hμ => ?_).trans intervalIntegral.integral_zero
    have hpt : ∀ φ : ℝ,
        newtonQuadKernel ![Real.sqrt (1 - μ ^ 2) * Real.cos φ, Real.sqrt (1 - μ ^ 2) * Real.sin φ, Λ * μ] 2 0 =
        (3 * Real.sqrt (1 - μ ^ 2) * Λ * μ / (4 * Real.pi * Real.sqrt (P μ) ^ 5)) * Real.cos φ := by
      intro φ
      simp only [newtonQuadKernel, Matrix.of_apply, Fin.reduceEq, ↓reduceIte, mul_zero, sub_zero,
        hsq_pt μ hμ φ, Matrix.cons_val_zero, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
      ring
    simp_rw [hpt, intervalIntegral.integral_const_mul, m37_int_cos_2pi, mul_zero]
  · refine (intervalIntegral.integral_congr fun μ hμ => ?_).trans intervalIntegral.integral_zero
    have hpt : ∀ φ : ℝ,
        newtonQuadKernel ![Real.sqrt (1 - μ ^ 2) * Real.cos φ, Real.sqrt (1 - μ ^ 2) * Real.sin φ, Λ * μ] 2 1 =
        (3 * Real.sqrt (1 - μ ^ 2) * Λ * μ / (4 * Real.pi * Real.sqrt (P μ) ^ 5)) * Real.sin φ := by
      intro φ
      simp only [newtonQuadKernel, Matrix.of_apply, Fin.reduceEq, ↓reduceIte, mul_zero, sub_zero,
        hsq_pt μ hμ φ, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons]
      ring
    simp_rw [hpt, intervalIntegral.integral_const_mul, m37_int_sin_2pi, mul_zero]
  · exact h22

-- Theorem 103(a): Basis-free O(3) ellipsoidal depolarization, homoeoid invariance vs ball clipping, & CE 5
private lemma thm103_part_a :
    -- (a1) Basis-free Fourier depolarizing tensor properties & exact self-braking deficit ∈ (0, 3)
    ((∀ B : Mat3, Bᵀ = B → (∀ v : Vec3, vecSqNorm v = 1 → 0 < vecSqNorm (B *ᵥ v)) →
        let N := fourierDepolMat B
        Nᵀ = N ∧ N.trace = 1 ∧
        (∀ v : Vec3, 0 < vecSqNorm v → 0 < quadForm v N ∧ quadForm v N < vecSqNorm v) ∧
        (∀ (Q₀ : ℝ) (ω : Vec3), 0 < Q₀ → 0 < invW2 ω →
          let P_core0 := (2 * Q₀) • (N - (1 / 3 : ℝ) • (1 : Mat3))
          let χ_core := (-2 * quadForm ω P_core0) / ((4 / 3 : ℝ) * Q₀ * invW2 ω)
          1 - χ_core = 3 * quadForm ω N / invW2 ω ∧ 0 < 1 - χ_core ∧ 1 - χ_core < 3)) ∧
      -- (a2) Full O(3) equivariance (including det R = -1) & Jacobi trace limit of Carlson tensor
      (∀ (l0 l1 l2 : ℝ) (Q R : Mat3), 0 < l0 → 0 < l1 → 0 < l2 → Qᵀ * Q = 1 → Rᵀ * R = 1 →
        let M := Q * Matrix.diagonal ![l0, l1, l2] * Qᵀ
        (∀ L : ℝ, 0 ≤ L →
          carlsonDepolPartial L (R * M * Rᵀ) = R * carlsonDepolPartial L M * Rᵀ ∧
          (carlsonDepolPartial L M).trace =
            1 - 1 / Real.sqrt ((L * l0 + 1) * (L * l1 + 1) * (L * l2 + 1))) ∧
        Tendsto (fun L : ℝ => (carlsonDepolPartial L M).trace) atTop (nhds 1)) ∧
      -- (a3) Exact spheroidal equivalence Fourier = Carlson = closed-form N_z(Λ) (sphere N_z(1) = 1/3)
      (spheroidalNz 1 = 1 / 3 ∧
        ∀ Λ : ℝ, 0 < Λ →
          let B := Matrix.diagonal ![1, 1, Λ⁻¹]
          let M := Matrix.diagonal ![1, 1, Λ⁻¹ ^ 2]
          let Nsph := Matrix.diagonal ![(1 - spheroidalNz Λ) / 2, (1 - spheroidalNz Λ) / 2, spheroidalNz Λ]
          fourierDepolMat B = Nsph ∧
          (∀ a b : Fin 3, Tendsto (fun L : ℝ => carlsonDepolPartial L M a b) atTop (nhds (Nsph a b))) ∧
          0 < spheroidalNz Λ ∧ spheroidalNz Λ < 1) ∧
      -- (a4) Exact Newton homoeoid vanishing on E_R(M) vs spherical-ball clipping profile-dependence
      ((∀ (Λ r0 R : ℝ) (f : ℝ → ℝ) (a b : Fin 3), 0 < Λ → 0 < r0 → r0 ≤ R →
          ∫ s in r0..R, s ^ 2 * Λ * f s *
            (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
              newtonQuadKernel (s • ![Real.sqrt (1 - μ ^ 2) * Real.cos φ,
                Real.sqrt (1 - μ ^ 2) * Real.sin φ, Λ * μ]) a b) = 0) ∧
        (let q_clip1 : Vec3 → ℝ := fun y => 1 - (y 0 ^ 2 + y 1 ^ 2 + y 2 ^ 2 / 4)
         let q_clip2 : Vec3 → ℝ := fun y => 1 - 2 * (y 0 ^ 2 + y 1 ^ 2 + y 2 ^ 2 / 4)
         q_clip1 0 = 1 ∧ q_clip2 0 = 1 ∧
         newtonLocHessBall 1 q_clip1 2 2 = -(1 / 10 : ℝ) ∧
         newtonLocHessBall 1 q_clip2 2 2 = -(1 / 5 : ℝ) ∧
         newtonLocHessBall 1 q_clip1 2 2 ≠ newtonLocHessBall 1 q_clip2 2 2)) ∧
      -- (a5) Referee A CE 5 non-ellipsoidal shoulder witness breaking χ_core < 1
      (ce5ShoulderQ2 0 = 1 ∧
        (∀ y : Vec3, vecSqNorm y = 1 → ce5ShoulderQ2 y = 0) ∧
        (∀ y : Vec3, 0 < vecSqNorm y → vecSqNorm y ≤ 1 → ce5ShoulderQ2 y < ce5ShoulderQ2 0) ∧
        newtonLocHessBall 1 ce5ShoulderQ2 2 2 = -(2 / 5 : ℝ) ∧
        (let ω : Vec3 := ![0, 0, 1]
         (-2 * quadForm ω (newtonLocHessBall 1 ce5ShoulderQ2)) / ((4 / 3 : ℝ) * (1 / 2) * invW2 ω) = 6 / 5 ∧
         1 < (-2 * quadForm ω (newtonLocHessBall 1 ce5ShoulderQ2)) / ((4 / 3 : ℝ) * (1 / 2) * invW2 ω)))) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · -- (a1)
    intro B hBsym hBpos
    dsimp only
    obtain ⟨hsym, htr, hpd⟩ := m37_fourierDepol_props hBsym hBpos
    refine ⟨hsym, htr, hpd, ?_⟩
    intro Q₀ ω hQ₀ hW2
    have hq_id : quadForm ω ((2 * Q₀) • (fourierDepolMat B - (1 / 3 : ℝ) • (1 : Mat3))) =
        2 * Q₀ * (quadForm ω (fourierDepolMat B) - (1 / 3 : ℝ) * invW2 ω) := by
      simp only [quadForm, invW2, m37_vecSqNorm_expand, Matrix.smul_apply, Matrix.sub_apply,
        Matrix.one_apply, smul_eq_mul, Fin.sum_univ_three, Fin.isValue, Fin.reduceEq, ↓reduceIte,
        mul_one, mul_zero]; ring
    have hdef : 1 - (-2 * quadForm ω ((2 * Q₀) • (fourierDepolMat B - (1 / 3 : ℝ) • (1 : Mat3)))) /
        ((4 / 3 : ℝ) * Q₀ * invW2 ω) = 3 * quadForm ω (fourierDepolMat B) / invW2 ω := by
      rw [hq_id]
      have hQne : Q₀ ≠ 0 := ne_of_gt hQ₀
      have hWne : invW2 ω ≠ 0 := ne_of_gt hW2
      field_simp [hQne, hWne]; ring
    obtain ⟨hlo, hhi⟩ := hpd ω hW2
    rw [hdef]
    refine ⟨rfl, div_pos (by linarith only [hlo]) hW2, ?_⟩
    rw [div_lt_iff₀ hW2]; unfold invW2 at *; linarith only [hhi]
  · -- (a2)
    intro l0 l1 l2 Q R hl0 hl1 hl2 hQ hR
    dsimp only
    set D := Matrix.diagonal ![l0, l1, l2]
    set M := Q * D * Qᵀ
    obtain ⟨hDpart, hDlim⟩ := m37_carlsonDepol_diag_trace hl0 hl1 hl2
    have hRQ : (R * Q)ᵀ * (R * Q) = 1 := by
      calc (R * Q)ᵀ * (R * Q) = Qᵀ * (Rᵀ * R) * Q := by rw [Matrix.transpose_mul]; noncomm_ring
        _ = Qᵀ * 1 * Q := by rw [hR]
        _ = 1 := by rw [Matrix.mul_one, hQ]
    have hM_eq : ∀ L : ℝ, 0 ≤ L → carlsonDepolPartial L M = Q * carlsonDepolPartial L D * Qᵀ := by
      intro L hL
      obtain ⟨hdet, hcont, _⟩ := hDpart L hL
      exact m37_carlsonDepolPartial_ortho hQ hL hdet hcont
    have hM_tr : ∀ L : ℝ, 0 ≤ L → (carlsonDepolPartial L M).trace = (carlsonDepolPartial L D).trace := by
      intro L hL
      rw [hM_eq L hL, Matrix.trace_mul_cycle, hQ, Matrix.one_mul]
    refine ⟨fun L hL => ⟨?_, ?_⟩, ?_⟩
    · obtain ⟨hdet, hcont, _⟩ := hDpart L hL
      have h1 : R * M * Rᵀ = (R * Q) * D * (R * Q)ᵀ := by
        dsimp only [M]; rw [Matrix.transpose_mul]; noncomm_ring
      rw [h1, m37_carlsonDepolPartial_ortho hRQ hL hdet hcont, hM_eq L hL, Matrix.transpose_mul]
      noncomm_ring
    · rw [hM_tr L hL]; exact (hDpart L hL).2.2
    · refine hDlim.congr' ?_
      filter_upwards [eventually_ge_atTop (0 : ℝ)] with L hL
      exact (hM_tr L hL).symm
  · -- (a3)
    exact ⟨by simp [spheroidalNz], fun Λ hΛ => m37_spheroidal_fourier_and_carlson hΛ⟩
  · -- (a4) Homoeoid vanishing + spherical-ball clipping contrast
    refine ⟨?_, ?_⟩
    · intro Λ r0 R f a b hΛ hr0 hle
      have hzero : ∀ s ∈ Set.uIcc r0 R,
          s ^ 2 * Λ * f s *
            (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
              newtonQuadKernel (s • ![Real.sqrt (1 - μ ^ 2) * Real.cos φ,
                Real.sqrt (1 - μ ^ 2) * Real.sin φ, Λ * μ]) a b) = 0 := by
        intro s hs
        have hs0 : 0 < s := lt_of_lt_of_le hr0 (Set.uIcc_of_le hle ▸ hs).1
        have hhom : ∀ μ φ : ℝ,
            newtonQuadKernel (s • ![Real.sqrt (1 - μ ^ 2) * Real.cos φ,
              Real.sqrt (1 - μ ^ 2) * Real.sin φ, Λ * μ]) a b =
            s⁻¹ ^ 3 * newtonQuadKernel ![Real.sqrt (1 - μ ^ 2) * Real.cos φ,
              Real.sqrt (1 - μ ^ 2) * Real.sin φ, Λ * μ] a b := by
          intro μ φ
          set v : Vec3 := ![Real.sqrt (1 - μ ^ 2) * Real.cos φ, Real.sqrt (1 - μ ^ 2) * Real.sin φ, Λ * μ]
          have hsq : vecSqNorm (s • v) = s ^ 2 * vecSqNorm v := by
            simp only [m37_vecSqNorm_expand, Pi.smul_apply, smul_eq_mul]; ring
          have hrt : Real.sqrt (vecSqNorm (s • v)) = s * Real.sqrt (vecSqNorm v) := by
            rw [hsq, Real.sqrt_mul (sq_nonneg s), Real.sqrt_sq (le_of_lt hs0)]
          rw [newtonQuadKernel, newtonQuadKernel]
          simp only [Matrix.of_apply, Pi.smul_apply, smul_eq_mul]
          rw [hrt, hsq]
          have hs_ne : s ≠ 0 := ne_of_gt hs0
          field_simp [hs_ne]
        simp_rw [hhom, intervalIntegral.integral_const_mul, m37_newton_homoeoid_vanish hΛ a b, mul_zero]
      rw [intervalIntegral.integral_congr hzero, intervalIntegral.integral_zero]
    · dsimp only
      -- Reusable helper for radial-μ² spherical ball integrals:
      -- newtonLocHessBall 1 (fun y => 1 - α * (y₀² + y₁² + y₂²/4)) 2 2 = -(α / 10)
      have hclip : ∀ α : ℝ,
          newtonLocHessBall 1 (fun y => 1 - α * (y 0 ^ 2 + y 1 ^ 2 + y 2 ^ 2 / 4)) 2 2 = -(α / 10) := by
        intro α
        simp only [newtonLocHessBall, Matrix.of_apply, ballInt3D]
        have hρ : ∀ ρ ∈ Set.uIcc (0 : ℝ) 1,
            (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
              ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) 2 2 *
                (1 - α * (sphPoint ρ μ φ 0 ^ 2 + sphPoint ρ μ φ 1 ^ 2 + sphPoint ρ μ φ 2 ^ 2 / 4)))) =
            (α / 5 : ℝ) * ρ := by
          intro ρ hρ
          by_cases hρ0 : ρ = 0
          · subst hρ0; simp
          · have hρ_pos : 0 < ρ := lt_of_le_of_ne (Set.uIcc_of_le (by norm_num : (0 : ℝ) ≤ 1) ▸ hρ).1 (Ne.symm hρ0)
            have hpi_ne : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
            have hμ_eval : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
                (∫ φ in (0 : ℝ)..(2 * Real.pi),
                  ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) 2 2 *
                    (1 - α * (sphPoint ρ μ φ 0 ^ 2 + sphPoint ρ μ φ 1 ^ 2 + sphPoint ρ μ φ 2 ^ 2 / 4)))) =
                ((1 - α * ρ ^ 2) / (2 * ρ)) * (3 * μ ^ 2 - 1) +
                (3 * α * ρ / 8) * (3 * μ ^ 4 - μ ^ 2) := by
              intro μ hμ
              have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
              have hsqμ : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith only [hμ'.1, hμ'.2])
              have hpt : ∀ φ : ℝ,
                  ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) 2 2 *
                    (1 - α * (sphPoint ρ μ φ 0 ^ 2 + sphPoint ρ μ φ 1 ^ 2 + sphPoint ρ μ φ 2 ^ 2 / 4))) =
                  (1 / (2 * Real.pi)) * (((1 - α * ρ ^ 2) / (2 * ρ)) * (3 * μ ^ 2 - 1) +
                    (3 * α * ρ / 8) * (3 * μ ^ 4 - μ ^ 2)) := by
                intro φ
                have hsq := m37_sphPoint_sqNorm ρ hμ φ
                have hcs := Real.sin_sq_add_cos_sq φ
                have hxy : sphPoint ρ μ φ 0 ^ 2 + sphPoint ρ μ φ 1 ^ 2 = ρ ^ 2 * (1 - μ ^ 2) := by
                  simp only [sphPoint, Matrix.cons_val_zero, Matrix.cons_val_one]
                  calc (ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ) ^ 2 + (ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ) ^ 2
                      = ρ ^ 2 * Real.sqrt (1 - μ ^ 2) ^ 2 * (Real.sin φ ^ 2 + Real.cos φ ^ 2) := by ring
                    _ = ρ ^ 2 * (1 - μ ^ 2) * 1 := by rw [hsqμ, hcs]
                    _ = ρ ^ 2 * (1 - μ ^ 2) := mul_one _
                have hz : sphPoint ρ μ φ 2 = ρ * μ := by
                  simp [sphPoint, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
                rw [hxy, newtonQuadKernel]
                simp only [Matrix.of_apply, ↓reduceIte, mul_one, hsq, Real.sqrt_sq (le_of_lt hρ_pos), hz]
                field_simp [hρ0, hpi_ne]; ring
              simp_rw [hpt, intervalIntegral.integral_const, smul_eq_mul]
              field_simp [hpi_ne]; ring
            rw [intervalIntegral.integral_congr hμ_eval]
            have hpoly : ∫ μ in (-1 : ℝ)..1,
                (((1 - α * ρ ^ 2) / (2 * ρ)) * (3 * μ ^ 2 - 1) + (3 * α * ρ / 8) * (3 * μ ^ 4 - μ ^ 2)) =
                (α / 5 : ℝ) * ρ := by
              have hrew : (fun μ : ℝ =>
                  ((1 - α * ρ ^ 2) / (2 * ρ)) * (3 * μ ^ 2 - 1) + (3 * α * ρ / 8) * (3 * μ ^ 4 - μ ^ 2)) =
                  fun μ => (-((1 - α * ρ ^ 2) / (2 * ρ))) + 0 * μ +
                    (3 * ((1 - α * ρ ^ 2) / (2 * ρ)) - 3 * α * ρ / 8) * μ ^ 2 + 0 * μ ^ 3 +
                    (9 * α * ρ / 8) * μ ^ 4 := by funext μ; ring
              rw [hrew, m37_int_poly4_mu]; ring
            exact hpoly
        rw [intervalIntegral.integral_congr hρ, intervalIntegral.integral_const_mul]
        have h1 : ∫ ρ in (0 : ℝ)..1, ρ = 1 / 2 := by
          have := m37_int_pow_ab 0 1 1; norm_num at this; exact this
        rw [h1]; ring
      have hc1 : newtonLocHessBall 1 (fun y => 1 - (y 0 ^ 2 + y 1 ^ 2 + y 2 ^ 2 / 4)) 2 2 = -(1 / 10 : ℝ) := by
        simpa only [one_mul] using hclip 1
      have hc2 : newtonLocHessBall 1 (fun y => 1 - 2 * (y 0 ^ 2 + y 1 ^ 2 + y 2 ^ 2 / 4)) 2 2 = -(1 / 5 : ℝ) := by
        have := hclip 2; norm_num at this; exact this
      refine ⟨by norm_num, by norm_num, hc1, hc2, ?_⟩
      rw [hc1, hc2]; norm_num
  · -- (a5) Referee A CE 5 non-ellipsoidal shoulder witness
    have h0 : ce5ShoulderQ2 0 = 1 := by simp [ce5ShoulderQ2, m37_vecSqNorm_expand]
    have hbdry : ∀ y : Vec3, vecSqNorm y = 1 → ce5ShoulderQ2 y = 0 := by
      intro y hy; simp [ce5ShoulderQ2, hy]
    have hmax : ∀ y : Vec3, 0 < vecSqNorm y → vecSqNorm y ≤ 1 → ce5ShoulderQ2 y < ce5ShoulderQ2 0 := by
      intro y hy0 hy1
      rw [h0]; unfold ce5ShoulderQ2
      have h1 : 0 ≤ 1 - vecSqNorm y := by linarith only [hy1]
      have h2 : 1 - vecSqNorm y < 1 := by linarith only [hy0]
      have h3 : 1 - 6 * (y 0 ^ 2 + y 1 ^ 2) ≤ 1 := by nlinarith only [sq_nonneg (y 0), sq_nonneg (y 1)]
      nlinarith only [h1, h2, h3]
    have hhess : newtonLocHessBall 1 ce5ShoulderQ2 2 2 = -(2 / 5 : ℝ) := by
      simp only [newtonLocHessBall, Matrix.of_apply, ballInt3D]
      have hρ : ∀ ρ ∈ Set.uIcc (0 : ℝ) 1,
          (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
            ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) 2 2 * ce5ShoulderQ2 (sphPoint ρ μ φ))) =
          (8 / 5 : ℝ) * (ρ - ρ ^ 3) := by
        intro ρ hρ
        by_cases hρ0 : ρ = 0
        · subst hρ0; simp
        · have hρ_pos : 0 < ρ := lt_of_le_of_ne (Set.uIcc_of_le (by norm_num : (0 : ℝ) ≤ 1) ▸ hρ).1 (Ne.symm hρ0)
          have hpi_ne : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
          have hμ_eval : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
              (∫ φ in (0 : ℝ)..(2 * Real.pi),
                ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) 2 2 * ce5ShoulderQ2 (sphPoint ρ μ φ))) =
              ((1 - ρ ^ 2) * (1 - 6 * ρ ^ 2) / (2 * ρ)) * (3 * μ ^ 2 - 1) +
              (3 * ρ * (1 - ρ ^ 2)) * (3 * μ ^ 4 - μ ^ 2) := by
            intro μ hμ
            have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
            have hsqμ : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith only [hμ'.1, hμ'.2])
            have hpt : ∀ φ : ℝ,
                ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) 2 2 * ce5ShoulderQ2 (sphPoint ρ μ φ)) =
                (1 / (2 * Real.pi)) * (((1 - ρ ^ 2) * (1 - 6 * ρ ^ 2) / (2 * ρ)) * (3 * μ ^ 2 - 1) +
                  (3 * ρ * (1 - ρ ^ 2)) * (3 * μ ^ 4 - μ ^ 2)) := by
              intro φ
              have hsq := m37_sphPoint_sqNorm ρ hμ φ
              have hcs := Real.sin_sq_add_cos_sq φ
              have hxy : sphPoint ρ μ φ 0 ^ 2 + sphPoint ρ μ φ 1 ^ 2 = ρ ^ 2 * (1 - μ ^ 2) := by
                simp only [sphPoint, Matrix.cons_val_zero, Matrix.cons_val_one]
                calc (ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ) ^ 2 + (ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ) ^ 2
                    = ρ ^ 2 * Real.sqrt (1 - μ ^ 2) ^ 2 * (Real.sin φ ^ 2 + Real.cos φ ^ 2) := by ring
                  _ = ρ ^ 2 * (1 - μ ^ 2) * 1 := by rw [hsqμ, hcs]
                  _ = ρ ^ 2 * (1 - μ ^ 2) := mul_one _
              have hz : sphPoint ρ μ φ 2 = ρ * μ := by
                simp [sphPoint, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
              unfold ce5ShoulderQ2
              rw [hxy, newtonQuadKernel]
              simp only [Matrix.of_apply, ↓reduceIte, mul_one, hsq, Real.sqrt_sq (le_of_lt hρ_pos), hz]
              field_simp [hρ0, hpi_ne]; ring
            simp_rw [hpt, intervalIntegral.integral_const, smul_eq_mul]
            field_simp [hpi_ne]; ring
          rw [intervalIntegral.integral_congr hμ_eval]
          have hrew : (fun μ : ℝ =>
              ((1 - ρ ^ 2) * (1 - 6 * ρ ^ 2) / (2 * ρ)) * (3 * μ ^ 2 - 1) +
              (3 * ρ * (1 - ρ ^ 2)) * (3 * μ ^ 4 - μ ^ 2)) =
              fun μ => (-((1 - ρ ^ 2) * (1 - 6 * ρ ^ 2) / (2 * ρ))) + 0 * μ +
                (3 * ((1 - ρ ^ 2) * (1 - 6 * ρ ^ 2) / (2 * ρ)) - 3 * ρ * (1 - ρ ^ 2)) * μ ^ 2 +
                0 * μ ^ 3 + (9 * ρ * (1 - ρ ^ 2)) * μ ^ 4 := by funext μ; ring
          rw [hrew, m37_int_poly4_mu]; ring
      rw [intervalIntegral.integral_congr hρ, intervalIntegral.integral_const_mul,
        intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _)]
      have h1 : ∫ ρ in (0 : ℝ)..1, ρ = 1 / 2 := by
        have := m37_int_pow_ab 0 1 1; norm_num at this; exact this
      have h3 : ∫ ρ in (0 : ℝ)..1, ρ ^ 3 = 1 / 4 := by
        have := m37_int_pow_ab 0 1 3; norm_num at this; exact this
      rw [h1, h3]; norm_num
    refine ⟨h0, hbdry, hmax, hhess, ?_⟩
    dsimp only
    have hqω : quadForm ![0, 0, 1] (newtonLocHessBall 1 ce5ShoulderQ2) = -(2 / 5 : ℝ) := by
      simp [quadForm, Fin.sum_univ_three, hhess]
    have hW2 : invW2 ![0, 0, 1] = 1 := by simp [invW2, m37_vecSqNorm_expand]
    rw [hqω, hW2]; norm_num

-- 4th-moment unit-sphere identity: ∫_{S²} W_{ab}(n) (nᵀ A₂ n) dΩ = (8π/15) A₂ a b for symmetric traceless A₂
private lemma m37_unitSphereInt_quadWeight_quadForm {A₂ : Mat3}
    (hSym : A₂ᵀ = A₂) (hTr : A₂.trace = 0) (a b : Fin 3) :
    unitSphereInt (fun n => quadWeight n a b * quadForm n A₂) = (8 * Real.pi / 15) * A₂ a b := by
  obtain ⟨h10, h20, h21⟩ := m37_mat3_sym_entries hSym
  have htr : A₂ 0 0 + A₂ 1 1 + A₂ 2 2 = 0 := by simpa [m37_trace_expand] using hTr
  have hterm : ∀ i j : Fin 3,
      unitSphereInt (fun n => n i * n j * quadForm n A₂) =
        (8 * Real.pi / 15) * A₂ i j := by
    intro i j
    unfold unitSphereInt
    have hμ_eval : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
        (∫ φ in (0 : ℝ)..(2 * Real.pi),
          sphUnitVec μ φ i * sphUnitVec μ φ j * quadForm (sphUnitVec μ φ) A₂) =
        if i = 0 ∧ j = 0 then
          Real.pi * (1 - μ ^ 2) * ((1 - μ ^ 2) * ((3 / 4 : ℝ) * A₂ 0 0 + (1 / 4 : ℝ) * A₂ 1 1) + μ ^ 2 * A₂ 2 2)
        else if i = 1 ∧ j = 1 then
          Real.pi * (1 - μ ^ 2) * ((1 - μ ^ 2) * ((1 / 4 : ℝ) * A₂ 0 0 + (3 / 4 : ℝ) * A₂ 1 1) + μ ^ 2 * A₂ 2 2)
        else if i = 2 ∧ j = 2 then
          Real.pi * μ ^ 2 * ((1 - μ ^ 2) * (A₂ 0 0 + A₂ 1 1) + 2 * μ ^ 2 * A₂ 2 2)
        else if (i = 0 ∧ j = 1) ∨ (i = 1 ∧ j = 0) then
          (Real.pi / 2) * (1 - μ ^ 2) ^ 2 * A₂ 0 1
        else if (i = 0 ∧ j = 2) ∨ (i = 2 ∧ j = 0) then
          2 * Real.pi * μ ^ 2 * (1 - μ ^ 2) * A₂ 0 2
        else
          2 * Real.pi * μ ^ 2 * (1 - μ ^ 2) * A₂ 1 2 := by
      intro μ hμ
      have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
      set s := Real.sqrt (1 - μ ^ 2)
      have hs2 : s ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith only [hμ'.1, hμ'.2])
      have hq : ∀ φ : ℝ, quadForm (sphUnitVec μ φ) A₂ =
          A₂ 0 0 * s ^ 2 * Real.cos φ ^ 2 + A₂ 1 1 * s ^ 2 * Real.sin φ ^ 2 + A₂ 2 2 * μ ^ 2 +
          2 * A₂ 0 1 * s ^ 2 * (Real.cos φ * Real.sin φ) +
          2 * A₂ 0 2 * s * μ * Real.cos φ + 2 * A₂ 1 2 * s * μ * Real.sin φ := by
        intro φ
        simp only [quadForm, sphUnitVec, Fin.sum_univ_three, Matrix.cons_val_zero,
          Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, h10, h20, h21]
        dsimp only [s]; ring
      fin_cases i <;> fin_cases j <;> (dsimp only; simp only [Fin.zero_eta, Fin.mk_one,
        Fin.reduceFinMk, Fin.isValue, Fin.reduceEq, and_self, and_false, false_and, or_self,
        or_true, true_or, ↓reduceIte])
      · have hpt : ∀ φ : ℝ, sphUnitVec μ φ 0 * sphUnitVec μ φ 0 * quadForm (sphUnitVec μ φ) A₂ =
            (0 : ℝ) * 1 + 0 * Real.cos φ + 0 * Real.sin φ +
            (A₂ 2 2 * s ^ 2 * μ ^ 2) * Real.cos φ ^ 2 + 0 * Real.sin φ ^ 2 + 0 * (Real.cos φ * Real.sin φ) +
            (2 * A₂ 0 2 * s ^ 3 * μ) * Real.cos φ ^ 3 + 0 * Real.sin φ ^ 3 +
            (2 * A₂ 1 2 * s ^ 3 * μ) * (Real.cos φ ^ 2 * Real.sin φ) + 0 * (Real.cos φ * Real.sin φ ^ 2) +
            (A₂ 0 0 * s ^ 4) * Real.cos φ ^ 4 + 0 * Real.sin φ ^ 4 +
            (A₂ 1 1 * s ^ 4) * (Real.cos φ ^ 2 * Real.sin φ ^ 2) +
            (2 * A₂ 0 1 * s ^ 4) * (Real.cos φ ^ 3 * Real.sin φ) + 0 * (Real.cos φ * Real.sin φ ^ 3) := by
          intro φ; rw [hq φ]; simp only [sphUnitVec, Matrix.cons_val_zero]; dsimp only [s]; ring
        simp_rw [hpt]; rw [m37_int_trig15_2pi]
        have hs4 : s ^ 4 = (1 - μ ^ 2) ^ 2 := by calc s ^ 4 = (s ^ 2) ^ 2 := by ring
          _ = (1 - μ ^ 2) ^ 2 := by rw [hs2]
        rw [hs2, hs4]; ring
      · have hpt : ∀ φ : ℝ, sphUnitVec μ φ 0 * sphUnitVec μ φ 1 * quadForm (sphUnitVec μ φ) A₂ =
            (0 : ℝ) * 1 + 0 * Real.cos φ + 0 * Real.sin φ +
            0 * Real.cos φ ^ 2 + 0 * Real.sin φ ^ 2 + (A₂ 2 2 * s ^ 2 * μ ^ 2) * (Real.cos φ * Real.sin φ) +
            0 * Real.cos φ ^ 3 + 0 * Real.sin φ ^ 3 +
            (2 * A₂ 0 2 * s ^ 3 * μ) * (Real.cos φ ^ 2 * Real.sin φ) +
            (2 * A₂ 1 2 * s ^ 3 * μ) * (Real.cos φ * Real.sin φ ^ 2) +
            0 * Real.cos φ ^ 4 + 0 * Real.sin φ ^ 4 +
            (2 * A₂ 0 1 * s ^ 4) * (Real.cos φ ^ 2 * Real.sin φ ^ 2) +
            (A₂ 0 0 * s ^ 4) * (Real.cos φ ^ 3 * Real.sin φ) +
            (A₂ 1 1 * s ^ 4) * (Real.cos φ * Real.sin φ ^ 3) := by
          intro φ; rw [hq φ]; simp only [sphUnitVec, Matrix.cons_val_zero, Matrix.cons_val_one]; dsimp only [s]; ring
        simp_rw [hpt]; rw [m37_int_trig15_2pi]
        have hs4 : s ^ 4 = (1 - μ ^ 2) ^ 2 := by calc s ^ 4 = (s ^ 2) ^ 2 := by ring
          _ = (1 - μ ^ 2) ^ 2 := by rw [hs2]
        rw [hs4]; ring
      · have hpt : ∀ φ : ℝ, sphUnitVec μ φ 0 * sphUnitVec μ φ 2 * quadForm (sphUnitVec μ φ) A₂ =
            (0 : ℝ) * 1 + (A₂ 2 2 * s * μ ^ 3) * Real.cos φ + 0 * Real.sin φ +
            (2 * A₂ 0 2 * s ^ 2 * μ ^ 2) * Real.cos φ ^ 2 + 0 * Real.sin φ ^ 2 +
            (2 * A₂ 1 2 * s ^ 2 * μ ^ 2) * (Real.cos φ * Real.sin φ) +
            (A₂ 0 0 * s ^ 3 * μ) * Real.cos φ ^ 3 + 0 * Real.sin φ ^ 3 +
            (2 * A₂ 0 1 * s ^ 3 * μ) * (Real.cos φ ^ 2 * Real.sin φ) +
            (A₂ 1 1 * s ^ 3 * μ) * (Real.cos φ * Real.sin φ ^ 2) +
            0 * Real.cos φ ^ 4 + 0 * Real.sin φ ^ 4 + 0 * (Real.cos φ ^ 2 * Real.sin φ ^ 2) +
            0 * (Real.cos φ ^ 3 * Real.sin φ) + 0 * (Real.cos φ * Real.sin φ ^ 3) := by
          intro φ; rw [hq φ]; simp only [sphUnitVec, Matrix.cons_val_zero, Matrix.cons_val_two,
            Matrix.head_cons, Matrix.tail_cons]; dsimp only [s]; ring
        simp_rw [hpt]; rw [m37_int_trig15_2pi, hs2]; ring
      · have hpt : ∀ φ : ℝ, sphUnitVec μ φ 1 * sphUnitVec μ φ 0 * quadForm (sphUnitVec μ φ) A₂ =
            (0 : ℝ) * 1 + 0 * Real.cos φ + 0 * Real.sin φ +
            0 * Real.cos φ ^ 2 + 0 * Real.sin φ ^ 2 + (A₂ 2 2 * s ^ 2 * μ ^ 2) * (Real.cos φ * Real.sin φ) +
            0 * Real.cos φ ^ 3 + 0 * Real.sin φ ^ 3 +
            (2 * A₂ 0 2 * s ^ 3 * μ) * (Real.cos φ ^ 2 * Real.sin φ) +
            (2 * A₂ 1 2 * s ^ 3 * μ) * (Real.cos φ * Real.sin φ ^ 2) +
            0 * Real.cos φ ^ 4 + 0 * Real.sin φ ^ 4 +
            (2 * A₂ 0 1 * s ^ 4) * (Real.cos φ ^ 2 * Real.sin φ ^ 2) +
            (A₂ 0 0 * s ^ 4) * (Real.cos φ ^ 3 * Real.sin φ) +
            (A₂ 1 1 * s ^ 4) * (Real.cos φ * Real.sin φ ^ 3) := by
          intro φ; rw [hq φ]; simp only [sphUnitVec, Matrix.cons_val_zero, Matrix.cons_val_one]; dsimp only [s]; ring
        simp_rw [hpt]; rw [m37_int_trig15_2pi]
        have hs4 : s ^ 4 = (1 - μ ^ 2) ^ 2 := by calc s ^ 4 = (s ^ 2) ^ 2 := by ring
          _ = (1 - μ ^ 2) ^ 2 := by rw [hs2]
        rw [hs4]; ring
      · have hpt : ∀ φ : ℝ, sphUnitVec μ φ 1 * sphUnitVec μ φ 1 * quadForm (sphUnitVec μ φ) A₂ =
            (0 : ℝ) * 1 + 0 * Real.cos φ + 0 * Real.sin φ +
            0 * Real.cos φ ^ 2 + (A₂ 2 2 * s ^ 2 * μ ^ 2) * Real.sin φ ^ 2 + 0 * (Real.cos φ * Real.sin φ) +
            0 * Real.cos φ ^ 3 + (2 * A₂ 1 2 * s ^ 3 * μ) * Real.sin φ ^ 3 +
            0 * (Real.cos φ ^ 2 * Real.sin φ) + (2 * A₂ 0 2 * s ^ 3 * μ) * (Real.cos φ * Real.sin φ ^ 2) +
            0 * Real.cos φ ^ 4 + (A₂ 1 1 * s ^ 4) * Real.sin φ ^ 4 +
            (A₂ 0 0 * s ^ 4) * (Real.cos φ ^ 2 * Real.sin φ ^ 2) +
            0 * (Real.cos φ ^ 3 * Real.sin φ) + (2 * A₂ 0 1 * s ^ 4) * (Real.cos φ * Real.sin φ ^ 3) := by
          intro φ; rw [hq φ]; simp only [sphUnitVec, Matrix.cons_val_zero, Matrix.cons_val_one]; dsimp only [s]; ring
        simp_rw [hpt]; rw [m37_int_trig15_2pi]
        have hs4 : s ^ 4 = (1 - μ ^ 2) ^ 2 := by calc s ^ 4 = (s ^ 2) ^ 2 := by ring
          _ = (1 - μ ^ 2) ^ 2 := by rw [hs2]
        rw [hs2, hs4]; ring
      · have hpt : ∀ φ : ℝ, sphUnitVec μ φ 1 * sphUnitVec μ φ 2 * quadForm (sphUnitVec μ φ) A₂ =
            (0 : ℝ) * 1 + 0 * Real.cos φ + (A₂ 2 2 * s * μ ^ 3) * Real.sin φ +
            0 * Real.cos φ ^ 2 + (2 * A₂ 1 2 * s ^ 2 * μ ^ 2) * Real.sin φ ^ 2 +
            (2 * A₂ 0 2 * s ^ 2 * μ ^ 2) * (Real.cos φ * Real.sin φ) +
            0 * Real.cos φ ^ 3 + (A₂ 1 1 * s ^ 3 * μ) * Real.sin φ ^ 3 +
            (A₂ 0 0 * s ^ 3 * μ) * (Real.cos φ ^ 2 * Real.sin φ) +
            (2 * A₂ 0 1 * s ^ 3 * μ) * (Real.cos φ * Real.sin φ ^ 2) +
            0 * Real.cos φ ^ 4 + 0 * Real.sin φ ^ 4 + 0 * (Real.cos φ ^ 2 * Real.sin φ ^ 2) +
            0 * (Real.cos φ ^ 3 * Real.sin φ) + 0 * (Real.cos φ * Real.sin φ ^ 3) := by
          intro φ; rw [hq φ]; simp only [sphUnitVec, Matrix.cons_val_zero, Matrix.cons_val_one,
            Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]; dsimp only [s]; ring
        simp_rw [hpt]; rw [m37_int_trig15_2pi, hs2]; ring
      · have hpt : ∀ φ : ℝ, sphUnitVec μ φ 2 * sphUnitVec μ φ 0 * quadForm (sphUnitVec μ φ) A₂ =
            (0 : ℝ) * 1 + (A₂ 2 2 * s * μ ^ 3) * Real.cos φ + 0 * Real.sin φ +
            (2 * A₂ 0 2 * s ^ 2 * μ ^ 2) * Real.cos φ ^ 2 + 0 * Real.sin φ ^ 2 +
            (2 * A₂ 1 2 * s ^ 2 * μ ^ 2) * (Real.cos φ * Real.sin φ) +
            (A₂ 0 0 * s ^ 3 * μ) * Real.cos φ ^ 3 + 0 * Real.sin φ ^ 3 +
            (2 * A₂ 0 1 * s ^ 3 * μ) * (Real.cos φ ^ 2 * Real.sin φ) +
            (A₂ 1 1 * s ^ 3 * μ) * (Real.cos φ * Real.sin φ ^ 2) +
            0 * Real.cos φ ^ 4 + 0 * Real.sin φ ^ 4 + 0 * (Real.cos φ ^ 2 * Real.sin φ ^ 2) +
            0 * (Real.cos φ ^ 3 * Real.sin φ) + 0 * (Real.cos φ * Real.sin φ ^ 3) := by
          intro φ; rw [hq φ]; simp only [sphUnitVec, Matrix.cons_val_zero, Matrix.cons_val_two,
            Matrix.head_cons, Matrix.tail_cons]; dsimp only [s]; ring
        simp_rw [hpt]; rw [m37_int_trig15_2pi, hs2]; ring
      · have hpt : ∀ φ : ℝ, sphUnitVec μ φ 2 * sphUnitVec μ φ 1 * quadForm (sphUnitVec μ φ) A₂ =
            (0 : ℝ) * 1 + 0 * Real.cos φ + (A₂ 2 2 * s * μ ^ 3) * Real.sin φ +
            0 * Real.cos φ ^ 2 + (2 * A₂ 1 2 * s ^ 2 * μ ^ 2) * Real.sin φ ^ 2 +
            (2 * A₂ 0 2 * s ^ 2 * μ ^ 2) * (Real.cos φ * Real.sin φ) +
            0 * Real.cos φ ^ 3 + (A₂ 1 1 * s ^ 3 * μ) * Real.sin φ ^ 3 +
            (A₂ 0 0 * s ^ 3 * μ) * (Real.cos φ ^ 2 * Real.sin φ) +
            (2 * A₂ 0 1 * s ^ 3 * μ) * (Real.cos φ * Real.sin φ ^ 2) +
            0 * Real.cos φ ^ 4 + 0 * Real.sin φ ^ 4 + 0 * (Real.cos φ ^ 2 * Real.sin φ ^ 2) +
            0 * (Real.cos φ ^ 3 * Real.sin φ) + 0 * (Real.cos φ * Real.sin φ ^ 3) := by
          intro φ; rw [hq φ]; simp only [sphUnitVec, Matrix.cons_val_zero, Matrix.cons_val_one,
            Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]; dsimp only [s]; ring
        simp_rw [hpt]; rw [m37_int_trig15_2pi, hs2]; ring
      · have hpt : ∀ φ : ℝ, sphUnitVec μ φ 2 * sphUnitVec μ φ 2 * quadForm (sphUnitVec μ φ) A₂ =
            (A₂ 2 2 * μ ^ 4) * 1 + (2 * A₂ 0 2 * s * μ ^ 3) * Real.cos φ +
            (2 * A₂ 1 2 * s * μ ^ 3) * Real.sin φ +
            (A₂ 0 0 * s ^ 2 * μ ^ 2) * Real.cos φ ^ 2 + (A₂ 1 1 * s ^ 2 * μ ^ 2) * Real.sin φ ^ 2 +
            (2 * A₂ 0 1 * s ^ 2 * μ ^ 2) * (Real.cos φ * Real.sin φ) +
            0 * Real.cos φ ^ 3 + 0 * Real.sin φ ^ 3 + 0 * (Real.cos φ ^ 2 * Real.sin φ) +
            0 * (Real.cos φ * Real.sin φ ^ 2) + 0 * Real.cos φ ^ 4 + 0 * Real.sin φ ^ 4 +
            0 * (Real.cos φ ^ 2 * Real.sin φ ^ 2) + 0 * (Real.cos φ ^ 3 * Real.sin φ) +
            0 * (Real.cos φ * Real.sin φ ^ 3) := by
          intro φ; rw [hq φ]; simp only [sphUnitVec, Matrix.cons_val_two, Matrix.head_cons,
            Matrix.tail_cons]; dsimp only [s]; ring
        simp_rw [hpt]; rw [m37_int_trig15_2pi, hs2]; ring
    rw [intervalIntegral.integral_congr hμ_eval]
    fin_cases i <;> fin_cases j <;> (dsimp only; simp only [Fin.zero_eta, Fin.mk_one,
      Fin.reduceFinMk, Fin.isValue, Fin.reduceEq, and_self, and_false, false_and, or_self,
      or_true, true_or, ↓reduceIte, h10, h20, h21])
    · have hrew : (fun μ : ℝ => Real.pi * (1 - μ ^ 2) * ((1 - μ ^ 2) * ((3 / 4 : ℝ) * A₂ 0 0 +
          (1 / 4 : ℝ) * A₂ 1 1) + μ ^ 2 * A₂ 2 2)) =
          fun μ => (Real.pi * ((3 / 4 : ℝ) * A₂ 0 0 + (1 / 4 : ℝ) * A₂ 1 1)) + 0 * μ +
            (Real.pi * (A₂ 2 2 - (3 / 2 : ℝ) * A₂ 0 0 - (1 / 2 : ℝ) * A₂ 1 1)) * μ ^ 2 + 0 * μ ^ 3 +
            (Real.pi * ((3 / 4 : ℝ) * A₂ 0 0 + (1 / 4 : ℝ) * A₂ 1 1 - A₂ 2 2)) * μ ^ 4 := by funext μ; ring
      rw [hrew, m37_int_poly4_mu]; linear_combination (4 * Real.pi / 15) * htr
    · have hrew : (fun μ : ℝ => (Real.pi / 2) * (1 - μ ^ 2) ^ 2 * A₂ 0 1) =
          fun μ => (Real.pi / 2 * A₂ 0 1) + 0 * μ + (-Real.pi * A₂ 0 1) * μ ^ 2 + 0 * μ ^ 3 +
            (Real.pi / 2 * A₂ 0 1) * μ ^ 4 := by funext μ; ring
      rw [hrew, m37_int_poly4_mu]; ring
    · have hrew : (fun μ : ℝ => 2 * Real.pi * μ ^ 2 * (1 - μ ^ 2) * A₂ 0 2) =
          fun μ => 0 + 0 * μ + (2 * Real.pi * A₂ 0 2) * μ ^ 2 + 0 * μ ^ 3 +
            (-2 * Real.pi * A₂ 0 2) * μ ^ 4 := by funext μ; ring
      rw [hrew, m37_int_poly4_mu]; ring
    · have hrew : (fun μ : ℝ => (Real.pi / 2) * (1 - μ ^ 2) ^ 2 * A₂ 0 1) =
          fun μ => (Real.pi / 2 * A₂ 0 1) + 0 * μ + (-Real.pi * A₂ 0 1) * μ ^ 2 + 0 * μ ^ 3 +
            (Real.pi / 2 * A₂ 0 1) * μ ^ 4 := by funext μ; ring
      rw [hrew, m37_int_poly4_mu]; ring
    · have hrew : (fun μ : ℝ => Real.pi * (1 - μ ^ 2) * ((1 - μ ^ 2) * ((1 / 4 : ℝ) * A₂ 0 0 +
          (3 / 4 : ℝ) * A₂ 1 1) + μ ^ 2 * A₂ 2 2)) =
          fun μ => (Real.pi * ((1 / 4 : ℝ) * A₂ 0 0 + (3 / 4 : ℝ) * A₂ 1 1)) + 0 * μ +
            (Real.pi * (A₂ 2 2 - (1 / 2 : ℝ) * A₂ 0 0 - (3 / 2 : ℝ) * A₂ 1 1)) * μ ^ 2 + 0 * μ ^ 3 +
            (Real.pi * ((1 / 4 : ℝ) * A₂ 0 0 + (3 / 4 : ℝ) * A₂ 1 1 - A₂ 2 2)) * μ ^ 4 := by funext μ; ring
      rw [hrew, m37_int_poly4_mu]; linear_combination (4 * Real.pi / 15) * htr
    · have hrew : (fun μ : ℝ => 2 * Real.pi * μ ^ 2 * (1 - μ ^ 2) * A₂ 1 2) =
          fun μ => 0 + 0 * μ + (2 * Real.pi * A₂ 1 2) * μ ^ 2 + 0 * μ ^ 3 +
            (-2 * Real.pi * A₂ 1 2) * μ ^ 4 := by funext μ; ring
      rw [hrew, m37_int_poly4_mu]; ring
    · have hrew : (fun μ : ℝ => 2 * Real.pi * μ ^ 2 * (1 - μ ^ 2) * A₂ 0 2) =
          fun μ => 0 + 0 * μ + (2 * Real.pi * A₂ 0 2) * μ ^ 2 + 0 * μ ^ 3 +
            (-2 * Real.pi * A₂ 0 2) * μ ^ 4 := by funext μ; ring
      rw [hrew, m37_int_poly4_mu]; ring
    · have hrew : (fun μ : ℝ => 2 * Real.pi * μ ^ 2 * (1 - μ ^ 2) * A₂ 1 2) =
          fun μ => 0 + 0 * μ + (2 * Real.pi * A₂ 1 2) * μ ^ 2 + 0 * μ ^ 3 +
            (-2 * Real.pi * A₂ 1 2) * μ ^ 4 := by funext μ; ring
      rw [hrew, m37_int_poly4_mu]; ring
    · have hrew : (fun μ : ℝ => Real.pi * μ ^ 2 * ((1 - μ ^ 2) * (A₂ 0 0 + A₂ 1 1) +
          2 * μ ^ 2 * A₂ 2 2)) =
          fun μ => 0 + 0 * μ + (Real.pi * (A₂ 0 0 + A₂ 1 1)) * μ ^ 2 + 0 * μ ^ 3 +
            (Real.pi * (2 * A₂ 2 2 - A₂ 0 0 - A₂ 1 1)) * μ ^ 4 := by funext μ; ring
      rw [hrew, m37_int_poly4_mu]; linear_combination (4 * Real.pi / 15) * htr
  -- Now subtract the (|n|²/3) δ_{ab} term (whose unit-sphere integral is (4π/9) tr(A₂) = 0!)
  have hrew_W : unitSphereInt (fun n => quadWeight n a b * quadForm n A₂) =
      unitSphereInt (fun n => n a * n b * quadForm n A₂) -
        ((if a = b then (1 : ℝ) else 0) / 3) * unitSphereInt (fun n => quadForm n A₂) := by
    have hpt : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1, ∀ φ : ℝ,
        quadWeight (sphUnitVec μ φ) a b * quadForm (sphUnitVec μ φ) A₂ =
        sphUnitVec μ φ a * sphUnitVec μ φ b * quadForm (sphUnitVec μ φ) A₂ +
          (-((if a = b then (1 : ℝ) else 0) / 3)) * quadForm (sphUnitVec μ φ) A₂ := by
      intro μ hμ φ
      simp only [quadWeight, Matrix.of_apply, m37_sphUnitVec_sqNorm hμ φ]; ring
    have heq : unitSphereInt (fun n => quadWeight n a b * quadForm n A₂) =
        unitSphereInt (fun n => n a * n b * quadForm n A₂ +
          (-((if a = b then (1 : ℝ) else 0) / 3)) * quadForm n A₂) := by
      unfold unitSphereInt
      refine intervalIntegral.integral_congr fun μ hμ =>
        intervalIntegral.integral_congr fun φ _ => hpt μ hμ φ
    rw [heq]
    have hc1 : Continuous (fun n : Vec3 => n a * n b * quadForm n A₂) :=
      ((continuous_apply a).mul (continuous_apply b)).mul (m37_cont_quadForm A₂)
    have hc2 : Continuous (fun n : Vec3 => (-((if a = b then (1 : ℝ) else 0) / 3)) * quadForm n A₂) :=
      m37_cont_const_mul _ (m37_cont_quadForm A₂)
    rw [m37_unitSphereInt_add hc1 hc2, m37_unitSphereInt_const_mul]; ring
  rw [hrew_W, hterm a b, m37_unitSphereInt_quadForm, hTr]; ring

-- Integrability of radial Newtonian singular-kernel integral for continuous Lipschitz-at-0 sources q2
private lemma m37_newton_radial_integrable {R L : ℝ} {q2 : Vec3 → ℝ} (hR : 0 < R)
    (hq2 : Continuous q2) (hLip : ∀ y : Vec3, |q2 y - q2 0| ≤ L * Real.sqrt (vecSqNorm y))
    (a b : Fin 3) :
    IntervalIntegrable
      (fun ρ : ℝ => ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
        ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) a b * q2 (sphPoint ρ μ φ)))
      MeasureTheory.volume 0 R := by
  have hpi_ne : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
  have hW_zero : unitSphereInt (fun n => quadWeight n a b) = 0 := by
    set Eab : Mat3 := Matrix.of fun i j => if i = a ∧ j = b then (1 : ℝ) else 0
    have hpt : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1, ∀ φ : ℝ,
        quadWeight (sphUnitVec μ φ) a b =
          quadForm (sphUnitVec μ φ) Eab - (if a = b then (1 : ℝ) else 0) / 3 := by
      intro μ hμ φ
      have hqE : quadForm (sphUnitVec μ φ) Eab = sphUnitVec μ φ a * sphUnitVec μ φ b := by
        simp only [quadForm, Eab, Matrix.of_apply]
        fin_cases a <;> fin_cases b <;> simp [Fin.sum_univ_three]
      simp only [quadWeight, Matrix.of_apply, m37_sphUnitVec_sqNorm hμ φ, hqE]; ring
    have heq : unitSphereInt (fun n => quadWeight n a b) =
        unitSphereInt (fun n => quadForm n Eab + (-((if a = b then (1 : ℝ) else 0) / 3))) := by
      unfold unitSphereInt
      refine intervalIntegral.integral_congr fun μ hμ =>
        intervalIntegral.integral_congr fun φ _ => by dsimp only; rw [hpt μ hμ φ]; ring
    rw [heq, m37_unitSphereInt_add (m37_cont_quadForm Eab) continuous_const,
      m37_unitSphereInt_quadForm, m37_unitSphereInt_const]
    have htrE : Eab.trace = if a = b then (1 : ℝ) else 0 := by
      fin_cases a <;> fin_cases b <;> simp [Eab, m37_trace_expand]
    rw [htrE]; ring
  set F : ℝ → ℝ := fun ρ => ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
    ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) a b * q2 (sphPoint ρ μ φ))
  have hW_cont : Continuous (fun n : Vec3 => quadWeight n a b) := by
    have hsq : Continuous (fun n : Vec3 => vecSqNorm n) := by
      have : (fun n : Vec3 => vecSqNorm n) = fun n => n 0 ^ 2 + n 1 ^ 2 + n 2 ^ 2 := by
        funext n; exact m37_vecSqNorm_expand _
      rw [this]; fun_prop
    exact ((continuous_apply a).mul (continuous_apply b)).sub ((hsq.div_const 3).mul continuous_const)
  have hF_rew : ∀ ρ : ℝ, 0 < ρ →
      F ρ = (3 / (4 * Real.pi * ρ)) *
        unitSphereInt (fun n => quadWeight n a b * (q2 (ρ • n) - q2 0)) := by
    intro ρ hρ
    have hρne : ρ ≠ 0 := ne_of_gt hρ
    have h1 : F ρ = (3 / (4 * Real.pi * ρ)) * unitSphereInt (fun n => quadWeight n a b * q2 (ρ • n)) := by
      dsimp only [F]; unfold unitSphereInt
      rw [← intervalIntegral.integral_const_mul]
      refine intervalIntegral.integral_congr fun μ hμ => ?_
      rw [← intervalIntegral.integral_const_mul]
      refine intervalIntegral.integral_congr fun φ _ => ?_
      have hsq := m37_sphPoint_sqNorm ρ hμ φ
      have hcoord : ∀ k : Fin 3, sphPoint ρ μ φ k = ρ * sphUnitVec μ φ k := fun k => by
        fin_cases k <;> simp [sphPoint, sphUnitVec] <;> ring
      rw [m37_sphPoint_eq_smul]
      simp only [newtonQuadKernel, quadWeight, Matrix.of_apply, Pi.smul_apply, smul_eq_mul,
        m37_sphUnitVec_sqNorm hμ φ]
      have hsq_smul : vecSqNorm (ρ • sphUnitVec μ φ) = ρ ^ 2 := by
        rw [← m37_sphPoint_eq_smul]; exact hsq
      rw [hsq_smul, Real.sqrt_sq (le_of_lt hρ)]
      field_simp [hρne, hpi_ne]
    rw [h1]
    congr 1
    have hq_sc : Continuous (fun n : Vec3 => q2 (ρ • n)) :=
      hq2.comp (continuous_id.const_smul ρ)
    have hsplit : (fun n : Vec3 => quadWeight n a b * (q2 (ρ • n) - q2 0)) =
        fun n => quadWeight n a b * q2 (ρ • n) + (-q2 0) * quadWeight n a b := by funext n; ring
    have hWq_cont : Continuous (fun n : Vec3 => quadWeight n a b * q2 (ρ • n)) := hW_cont.mul hq_sc
    rw [hsplit, m37_unitSphereInt_add hWq_cont (m37_cont_const_mul _ hW_cont),
      m37_unitSphereInt_const_mul, hW_zero]; ring
  have hF_cont_pos : ContinuousOn F (Set.Ioc 0 R) := by
    have hI_cont : Continuous (fun ρ : ℝ => unitSphereInt (fun n => quadWeight n a b * (q2 (ρ • n) - q2 0))) := by
      unfold unitSphereInt
      have hjoint : Continuous (fun p : ℝ × ℝ => ∫ φ in (0 : ℝ)..(2 * Real.pi),
          quadWeight (sphUnitVec p.2 φ) a b * (q2 (p.1 • sphUnitVec p.2 φ) - q2 0)) :=
        intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
          (show Continuous (Function.uncurry fun (p : ℝ × ℝ) (φ : ℝ) =>
              quadWeight (sphUnitVec p.2 φ) a b * (q2 (p.1 • sphUnitVec p.2 φ) - q2 0)) from
            (hW_cont.comp (m37_cont_sphUnitVec.comp
              ((continuous_snd.comp continuous_fst).prodMk continuous_snd))).mul
            ((hq2.comp ((continuous_fst.comp continuous_fst).smul
              (m37_cont_sphUnitVec.comp ((continuous_snd.comp continuous_fst).prodMk continuous_snd)))).sub
              continuous_const)) 0 (2 * Real.pi)
      exact intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
        (show Continuous (Function.uncurry fun ρ μ : ℝ => ∫ φ in (0 : ℝ)..(2 * Real.pi),
            quadWeight (sphUnitVec μ φ) a b * (q2 (ρ • sphUnitVec μ φ) - q2 0)) from hjoint) (-1) 1
    have hfac : ContinuousOn (fun ρ : ℝ => 3 / (4 * Real.pi * ρ)) (Set.Ioc 0 R) :=
      continuousOn_const.div (continuous_const.mul continuous_id).continuousOn
        (fun ρ hρ => mul_ne_zero (by positivity) (ne_of_gt hρ.1))
    exact (hfac.mul hI_cont.continuousOn).congr (fun ρ hρ => hF_rew ρ hρ.1)
  have hF_bd : ∀ ρ ∈ Set.Ioc (0 : ℝ) R, ‖F ρ‖ ≤ 3 * max L 0 := by
    intro ρ hρ
    have hρ_pos : 0 < ρ := hρ.1
    rw [Real.norm_eq_abs, hF_rew ρ hρ_pos, abs_mul, abs_of_pos (by positivity : 0 < 3 / (4 * Real.pi * ρ))]
    have hW_le1 : ∀ n : Vec3, vecSqNorm n = 1 → |quadWeight n a b| ≤ 1 := by
      intro n hn
      have hn' : n 0 ^ 2 + n 1 ^ 2 + n 2 ^ 2 = 1 := by simpa [m37_vecSqNorm_expand] using hn
      have ha1 : |n a| ≤ 1 := by
        fin_cases a <;> (dsimp only; simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk]; rw [abs_le]; exact ⟨by nlinarith only [hn'], by nlinarith only [hn']⟩)
      have hb1 : |n b| ≤ 1 := by
        fin_cases b <;> (dsimp only; simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk]; rw [abs_le]; exact ⟨by nlinarith only [hn'], by nlinarith only [hn']⟩)
      have hab1 : |n a * n b| ≤ 1 := by rw [abs_mul]; nlinarith [abs_nonneg (n a), abs_nonneg (n b)]
      simp only [quadWeight, Matrix.of_apply, hn]
      by_cases hab : a = b
      · subst hab; simp only [↓reduceIte, mul_one, abs_le]
        have ha2 : 0 ≤ n a * n a := mul_self_nonneg _
        have ha2_le : n a * n a ≤ 1 := (abs_le.mp hab1).2
        exact ⟨by linarith, by linarith⟩
      · simp only [hab, ↓reduceIte, mul_zero, sub_zero]; exact hab1
    have hI_le : |unitSphereInt (fun n => quadWeight n a b * (q2 (ρ • n) - q2 0))| ≤
        4 * Real.pi * (max L 0 * ρ) := by
      unfold unitSphereInt
      have h1 := intervalIntegral.abs_integral_le_integral_abs (μ := MeasureTheory.volume)
        (a := (-1 : ℝ)) (b := 1) (by norm_num)
        (f := fun μ => ∫ φ in (0 : ℝ)..(2 * Real.pi),
          quadWeight (sphUnitVec μ φ) a b * (q2 (ρ • sphUnitVec μ φ) - q2 0))
      have hq_sc : Continuous (fun n : Vec3 => q2 (ρ • n) - q2 0) :=
        (hq2.comp (continuous_id.const_smul ρ)).sub continuous_const
      have hcont_μ : Continuous (fun μ : ℝ => ∫ φ in (0 : ℝ)..(2 * Real.pi),
          quadWeight (sphUnitVec μ φ) a b * (q2 (ρ • sphUnitVec μ φ) - q2 0)) :=
        intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
          (show Continuous (Function.uncurry fun μ φ : ℝ =>
              quadWeight (sphUnitVec μ φ) a b * (q2 (ρ • sphUnitVec μ φ) - q2 0)) from
            (hW_cont.comp m37_cont_sphUnitVec).mul (hq_sc.comp m37_cont_sphUnitVec)) 0 (2 * Real.pi)
      have hc2 : ∫ _μ in (-1 : ℝ)..1, (2 * Real.pi * (max L 0 * ρ)) = 4 * Real.pi * (max L 0 * ρ) := by
        rw [intervalIntegral.integral_const, smul_eq_mul]; ring
      refine le_trans h1 (by
        rw [← hc2]
        refine intervalIntegral.integral_mono_on (by norm_num)
          (hcont_μ.abs.intervalIntegrable _ _) intervalIntegrable_const fun μ hμ => ?_
        have hμ' : μ ∈ Set.uIcc (-1 : ℝ) 1 := by
          simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
        have h2 := intervalIntegral.abs_integral_le_integral_abs (μ := MeasureTheory.volume)
          (a := (0 : ℝ)) (b := 2 * Real.pi) (le_of_lt Real.two_pi_pos)
          (f := fun φ => quadWeight (sphUnitVec μ φ) a b * (q2 (ρ • sphUnitVec μ φ) - q2 0))
        have hcont_φ : Continuous (fun φ : ℝ =>
            quadWeight (sphUnitVec μ φ) a b * (q2 (ρ • sphUnitVec μ φ) - q2 0)) :=
          (hW_cont.comp (m37_cont_sphUnitVec.comp (continuous_const.prodMk continuous_id))).mul
            (hq_sc.comp (m37_cont_sphUnitVec.comp (continuous_const.prodMk continuous_id)))
        have hcφ : ∫ _φ in (0 : ℝ)..(2 * Real.pi), (max L 0 * ρ) = 2 * Real.pi * (max L 0 * ρ) := by
          rw [intervalIntegral.integral_const, smul_eq_mul]; ring
        refine le_trans h2 (by
          rw [← hcφ]
          refine intervalIntegral.integral_mono_on (le_of_lt Real.two_pi_pos)
            (hcont_φ.abs.intervalIntegrable _ _) intervalIntegrable_const fun φ _ => ?_
          rw [abs_mul]
          have hn1 := m37_sphUnitVec_sqNorm hμ' φ
          have hW1 := hW_le1 _ hn1
          have hlip := hLip (ρ • sphUnitVec μ φ)
          have hsq_sm : vecSqNorm (ρ • sphUnitVec μ φ) = ρ ^ 2 := by
            rw [← m37_sphPoint_eq_smul]; exact m37_sphPoint_sqNorm ρ hμ' φ
          rw [hsq_sm, Real.sqrt_sq (le_of_lt hρ_pos)] at hlip
          have hq_le : |q2 (ρ • sphUnitVec μ φ) - q2 0| ≤ max L 0 * ρ :=
            le_trans hlip (mul_le_mul_of_nonneg_right (le_max_left L 0) (le_of_lt hρ_pos))
          have hL0 : 0 ≤ max L 0 * ρ := mul_nonneg (le_max_right L 0) (le_of_lt hρ_pos)
          nlinarith [abs_nonneg (quadWeight (sphUnitVec μ φ) a b), abs_nonneg (q2 (ρ • sphUnitVec μ φ) - q2 0)]))
    have hmul := mul_le_mul_of_nonneg_left hI_le (by positivity : (0 : ℝ) ≤ 3 / (4 * Real.pi * ρ))
    have heq : (3 / (4 * Real.pi * ρ)) * (4 * Real.pi * (max L 0 * ρ)) = 3 * max L 0 := by
      have hρne : ρ ≠ 0 := ne_of_gt hρ_pos
      field_simp [hpi_ne, hρne]
    linarith only [hmul, heq]
  rw [intervalIntegrable_iff_integrableOn_Ioc_of_le (le_of_lt hR)]
  exact (integrableOn_const (C := 3 * max L 0) (hs := measure_Ioc_lt_top.ne)).mono'
    (hF_cont_pos.aestronglyMeasurable measurableSet_Ioc)
    ((ae_restrict_iff' measurableSet_Ioc).mpr (Filter.Eventually.of_forall hF_bd))

-- Theorem 103(b): Spherical-ball Dirichlet Hessian identity, Exact Kelvin-Image Bridge, & Nested-Ball Transition
private lemma thm103_part_b :
    -- (b1) Pointwise Kelvin-Image identity
    ((∀ y : Vec3, 0 < vecSqNorm y →
        (Real.sqrt (vecSqNorm y)) ^ 5 • newtonQuadKernel y = (3 / (4 * Real.pi)) • quadWeight y) ∧
      -- (b2) Integrated Exact Kelvin-Image Bridge (for ALL R > 0 and continuous Lipschitz-at-0 q2)
      (∀ (R L : ℝ) (q2 : Vec3 → ℝ), 0 < R → Continuous q2 →
        (∀ y : Vec3, |q2 y - q2 0| ≤ L * Real.sqrt (vecSqNorm y)) →
        dirichletLocHessBall R q2 - newtonLocHessBall R q2 =
          (3 / (4 * Real.pi * R ^ 5)) • quadMomentBall R q2) ∧
      -- (b3) Exact 100% basis-free O(3) spherical-ball Dirichlet Hessian identity on ALL ℓ = 2
      --      radial polynomials q2(y) = |y|^(2k) (yᵀ A₂ y) with HasGrad3D-certified Δ p_loc = q2!
      (∀ (A₂ : Mat3) (R : ℝ) (k : ℕ), A₂ᵀ = A₂ → A₂.trace = 0 → 0 < R →
        let q2 : Vec3 → ℝ := fun y => (vecSqNorm y) ^ k * quadForm y A₂
        let c_k : ℝ := 1 / (2 * ((k : ℝ) + 1) * (2 * (k : ℝ) + 7))
        let p_loc : ℝ → ℝ → ℝ → ℝ := fun x y z =>
          c_k * ((x ^ 2 + y ^ 2 + z ^ 2) ^ (k + 1) - R ^ (2 * k + 2)) * quadForm ![x, y, z] A₂
        let gx : ℝ → ℝ → ℝ → ℝ := fun x y z =>
          c_k * (2 * ((k : ℝ) + 1) * x * (x ^ 2 + y ^ 2 + z ^ 2) ^ k * quadForm ![x, y, z] A₂ +
            ((x ^ 2 + y ^ 2 + z ^ 2) ^ (k + 1) - R ^ (2 * k + 2)) * (2 * (A₂ *ᵥ ![x, y, z]) 0))
        let gy : ℝ → ℝ → ℝ → ℝ := fun x y z =>
          c_k * (2 * ((k : ℝ) + 1) * y * (x ^ 2 + y ^ 2 + z ^ 2) ^ k * quadForm ![x, y, z] A₂ +
            ((x ^ 2 + y ^ 2 + z ^ 2) ^ (k + 1) - R ^ (2 * k + 2)) * (2 * (A₂ *ᵥ ![x, y, z]) 1))
        let gz : ℝ → ℝ → ℝ → ℝ := fun x y z =>
          c_k * (2 * ((k : ℝ) + 1) * z * (x ^ 2 + y ^ 2 + z ^ 2) ^ k * quadForm ![x, y, z] A₂ +
            ((x ^ 2 + y ^ 2 + z ^ 2) ^ (k + 1) - R ^ (2 * k + 2)) * (2 * (A₂ *ᵥ ![x, y, z]) 2))
        (∀ x y z : ℝ, x ^ 2 + y ^ 2 + z ^ 2 = R ^ 2 → p_loc x y z = 0) ∧
        (∀ x y z : ℝ, HasGrad3D p_loc (gx x y z) (gy x y z) (gz x y z) x y z) ∧
        (∀ x y z : ℝ, ∃ dxx dyy dzz : ℝ,
          HasDerivAt (fun s => gx s y z) dxx x ∧
          HasDerivAt (fun s => gy x s z) dyy y ∧
          HasDerivAt (fun s => gz x y s) dzz z ∧
          dxx + dyy + dzz = q2 ![x, y, z]) ∧
        dirichletLocHessBall R q2 =
          -(R ^ (2 * k + 2) / (((k : ℝ) + 1) * (2 * (k : ℝ) + 7))) • A₂) ∧
      -- (b4) Exact Nested-Ball Harmonic Transition Identity & Nonzero Serrin-Gap Witness
      (∀ (r L : ℝ) (q2 : Vec3 → ℝ) (Pi_tot : Mat3), 0 < r → Continuous q2 →
        (∀ y : Vec3, |q2 y - q2 0| ≤ L * Real.sqrt (vecSqNorm y)) →
        let Pi_harm_Dir : ℝ → Mat3 := fun R => Pi_tot - dirichletLocHessBall R q2
        Pi_harm_Dir r =
          annularTideOfQ2 r q2 +
          (3 / (4 * Real.pi * (2 * r) ^ 5)) • quadMomentBall (2 * r) q2 -
          (3 / (4 * Real.pi * r ^ 5)) • quadMomentBall r q2 +
          Pi_harm_Dir (2 * r)) ∧
      (∀ r : ℝ, 0 < r →
        let Pi_tot := axisymTidalMat 1
        let Pi_harm_Dir : Mat3 := Pi_tot - dirichletLocHessBall r (fun _ => 0)
        annularTideOfQ2 r (fun _ => 0) = 0 ∧
        Pi_harm_Dir = axisymTidalMat 1 ∧
        Pi_harm_Dir ≠ annularTideOfQ2 r (fun _ => 0))) := by
  have hpt_kelvin : ∀ y : Vec3, 0 < vecSqNorm y →
      (Real.sqrt (vecSqNorm y)) ^ 5 • newtonQuadKernel y = (3 / (4 * Real.pi)) • quadWeight y := by
    intro y hy
    have hsq_ne : Real.sqrt (vecSqNorm y) ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hy)
    have hpi_ne : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
    ext a b
    simp only [newtonQuadKernel, quadWeight, Matrix.smul_apply, Matrix.of_apply, smul_eq_mul]
    field_simp [hsq_ne, hpi_ne]
  have hbridge : ∀ (R L : ℝ) (q2 : Vec3 → ℝ), 0 < R → Continuous q2 →
      (∀ y : Vec3, |q2 y - q2 0| ≤ L * Real.sqrt (vecSqNorm y)) →
      dirichletLocHessBall R q2 - newtonLocHessBall R q2 =
        (3 / (4 * Real.pi * R ^ 5)) • quadMomentBall R q2 := by
    intro R L q2 hR hq2 hLip
    have hpi_ne : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
    ext a b
    simp only [dirichletLocHessBall, newtonLocHessBall, quadMomentBall, Matrix.sub_apply,
      Matrix.smul_apply, Matrix.of_apply, smul_eq_mul]
    have hW_cont_x : Continuous (fun x : Vec3 =>
        (3 / (4 * Real.pi * R ^ 5)) * (quadWeight x a b * q2 x)) := by
      have hsq : Continuous (fun x : Vec3 => vecSqNorm x) := by
        have : (fun x : Vec3 => vecSqNorm x) = fun x => x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2 := by
          funext x; exact m37_vecSqNorm_expand _
        rw [this]; fun_prop
      exact continuous_const.mul ((((continuous_apply a).mul (continuous_apply b)).sub
        ((hsq.div_const 3).mul continuous_const)).mul hq2)
    have hsub_ρ : ∀ ρ ∈ Set.uIcc (0 : ℝ) R,
        (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) a b *
            (1 - (Real.sqrt (vecSqNorm (sphPoint ρ μ φ))) ^ 5 / R ^ 5) * q2 (sphPoint ρ μ φ))) =
        (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) a b * q2 (sphPoint ρ μ φ))) -
        (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          ρ ^ 2 * ((3 / (4 * Real.pi * R ^ 5)) * (quadWeight (sphPoint ρ μ φ) a b * q2 (sphPoint ρ μ φ)))) := by
      intro ρ hρ
      by_cases hρ0 : ρ = 0
      · subst hρ0; simp
      · have hρ_pos : 0 < ρ := lt_of_le_of_ne (Set.uIcc_of_le (le_of_lt hR) ▸ hρ).1 (Ne.symm hρ0)
        have hsub_μ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
            (∫ φ in (0 : ℝ)..(2 * Real.pi),
              ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) a b *
                (1 - (Real.sqrt (vecSqNorm (sphPoint ρ μ φ))) ^ 5 / R ^ 5) * q2 (sphPoint ρ μ φ))) =
            (∫ φ in (0 : ℝ)..(2 * Real.pi),
              ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) a b * q2 (sphPoint ρ μ φ))) -
            (∫ φ in (0 : ℝ)..(2 * Real.pi),
              ρ ^ 2 * ((3 / (4 * Real.pi * R ^ 5)) *
                (quadWeight (sphPoint ρ μ φ) a b * q2 (sphPoint ρ μ φ)))) := by
          intro μ hμ
          have hpt : ∀ φ : ℝ,
              ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) a b *
                (1 - (Real.sqrt (vecSqNorm (sphPoint ρ μ φ))) ^ 5 / R ^ 5) * q2 (sphPoint ρ μ φ)) =
              ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) a b * q2 (sphPoint ρ μ φ)) -
              ρ ^ 2 * ((3 / (4 * Real.pi * R ^ 5)) *
                (quadWeight (sphPoint ρ μ φ) a b * q2 (sphPoint ρ μ φ))) := by
            intro φ
            have hsq := m37_sphPoint_sqNorm ρ hμ φ
            have hy_pos : 0 < vecSqNorm (sphPoint ρ μ φ) := by rw [hsq]; positivity
            have hk := congr_fun (congr_fun (hpt_kelvin (sphPoint ρ μ φ) hy_pos) a) b
            simp only [Matrix.smul_apply, smul_eq_mul] at hk
            calc ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) a b *
                  (1 - Real.sqrt (vecSqNorm (sphPoint ρ μ φ)) ^ 5 / R ^ 5) * q2 (sphPoint ρ μ φ))
                = ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) a b * q2 (sphPoint ρ μ φ)) -
                  ρ ^ 2 * ((Real.sqrt (vecSqNorm (sphPoint ρ μ φ)) ^ 5 *
                    newtonQuadKernel (sphPoint ρ μ φ) a b) / R ^ 5 * q2 (sphPoint ρ μ φ)) := by ring
              _ = ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) a b * q2 (sphPoint ρ μ φ)) -
                  ρ ^ 2 * (((3 / (4 * Real.pi)) * quadWeight (sphPoint ρ μ φ) a b) / R ^ 5 *
                    q2 (sphPoint ρ μ φ)) := by rw [hk]
              _ = ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) a b * q2 (sphPoint ρ μ φ)) -
                  ρ ^ 2 * ((3 / (4 * Real.pi * R ^ 5)) *
                    (quadWeight (sphPoint ρ μ φ) a b * q2 (sphPoint ρ μ φ))) := by ring
          have hK_cont : Continuous (fun φ : ℝ =>
              ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) a b * q2 (sphPoint ρ μ φ))) := by
            have hrew : (fun φ : ℝ =>
                ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) a b * q2 (sphPoint ρ μ φ))) =
                fun φ => (3 / (4 * Real.pi * ρ)) *
                  (quadWeight (sphUnitVec μ φ) a b * q2 (sphPoint ρ μ φ)) := by
              funext φ
              have hsq := m37_sphPoint_sqNorm ρ hμ φ
              have hcoord : ∀ k : Fin 3, sphPoint ρ μ φ k = ρ * sphUnitVec μ φ k := fun k => by
                fin_cases k <;> simp [sphPoint, sphUnitVec] <;> ring
              simp only [newtonQuadKernel, quadWeight, Matrix.of_apply, hsq,
                Real.sqrt_sq (le_of_lt hρ_pos), hcoord a, hcoord b, m37_sphUnitVec_sqNorm hμ φ]
              field_simp [hρ0, hpi_ne]
            rw [hrew]
            have hW : Continuous (fun φ : ℝ => quadWeight (sphUnitVec μ φ) a b) := by
              have h1 : Continuous (fun φ : ℝ => sphUnitVec μ φ) :=
                m37_cont_sphUnitVec.comp (continuous_const.prodMk continuous_id)
              have h2 : Continuous (fun φ : ℝ => vecSqNorm (sphUnitVec μ φ)) := by
                have : (fun φ : ℝ => vecSqNorm (sphUnitVec μ φ)) = fun φ =>
                    sphUnitVec μ φ 0 ^ 2 + sphUnitVec μ φ 1 ^ 2 + sphUnitVec μ φ 2 ^ 2 := by
                  funext φ; exact m37_vecSqNorm_expand _
                rw [this]
                exact ((((continuous_apply 0).comp h1).pow 2).add (((continuous_apply 1).comp h1).pow 2)).add
                  (((continuous_apply 2).comp h1).pow 2)
              exact (((continuous_apply a).comp h1).mul ((continuous_apply b).comp h1)).sub
                ((h2.div_const 3).mul continuous_const)
            have hqφ : Continuous (fun φ : ℝ => q2 (sphPoint ρ μ φ)) :=
              hq2.comp (m37_cont_sphPoint.comp (continuous_const.prodMk (continuous_const.prodMk continuous_id)))
            exact continuous_const.mul (hW.mul hqφ)
          have hW_cont : Continuous (fun φ : ℝ =>
              ρ ^ 2 * ((3 / (4 * Real.pi * R ^ 5)) *
                (quadWeight (sphPoint ρ μ φ) a b * q2 (sphPoint ρ μ φ)))) :=
            continuous_const.mul (hW_cont_x.comp (m37_cont_sphPoint.comp
              (continuous_const.prodMk (continuous_const.prodMk continuous_id))))
          simp_rw [hpt]
          exact intervalIntegral.integral_sub (hK_cont.intervalIntegrable _ _) (hW_cont.intervalIntegrable _ _)
        have hK_μ : ContinuousOn (fun μ : ℝ => ∫ φ in (0 : ℝ)..(2 * Real.pi),
            ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) a b * q2 (sphPoint ρ μ φ))) (Set.Icc (-1) 1) := by
          have hcongr_μ : Set.EqOn
              (fun μ => ∫ φ in (0 : ℝ)..(2 * Real.pi),
                ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) a b * q2 (sphPoint ρ μ φ)))
              (fun μ => ∫ φ in (0 : ℝ)..(2 * Real.pi),
                (3 / (4 * Real.pi * ρ)) * (quadWeight (sphUnitVec μ φ) a b * q2 (sphPoint ρ μ φ)))
              (Set.Icc (-1) 1) := by
            intro μ hμ
            have hμ' : μ ∈ Set.uIcc (-1 : ℝ) 1 := by
              simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
            refine intervalIntegral.integral_congr fun φ _ => ?_
            have hsq := m37_sphPoint_sqNorm ρ hμ' φ
            have hcoord : ∀ k : Fin 3, sphPoint ρ μ φ k = ρ * sphUnitVec μ φ k := fun k => by
              fin_cases k <;> simp [sphPoint, sphUnitVec] <;> ring
            simp only [newtonQuadKernel, quadWeight, Matrix.of_apply, hsq,
              Real.sqrt_sq (le_of_lt hρ_pos), hcoord a, hcoord b, m37_sphUnitVec_sqNorm hμ' φ]
            field_simp [hρ0, hpi_ne]
          refine ContinuousOn.congr ?_ hcongr_μ
          have hW_joint : Continuous (fun p : ℝ × ℝ => quadWeight (sphUnitVec p.1 p.2) a b) := by
            have hsq : Continuous (fun p : ℝ × ℝ => vecSqNorm (sphUnitVec p.1 p.2)) := by
              have : (fun p : ℝ × ℝ => vecSqNorm (sphUnitVec p.1 p.2)) = fun p =>
                  sphUnitVec p.1 p.2 0 ^ 2 + sphUnitVec p.1 p.2 1 ^ 2 + sphUnitVec p.1 p.2 2 ^ 2 := by
                funext p; exact m37_vecSqNorm_expand _
              rw [this]
              exact ((((continuous_apply 0).comp m37_cont_sphUnitVec).pow 2).add
                (((continuous_apply 1).comp m37_cont_sphUnitVec).pow 2)).add
                (((continuous_apply 2).comp m37_cont_sphUnitVec).pow 2)
            exact (((continuous_apply a).comp m37_cont_sphUnitVec).mul
              ((continuous_apply b).comp m37_cont_sphUnitVec)).sub ((hsq.div_const 3).mul continuous_const)
          have hq_joint : Continuous (fun p : ℝ × ℝ => q2 (sphPoint ρ p.1 p.2)) :=
            hq2.comp (m37_cont_sphPoint.comp (continuous_const.prodMk (continuous_fst.prodMk continuous_snd)))
          exact (intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
            (show Continuous (Function.uncurry fun μ φ : ℝ =>
                (3 / (4 * Real.pi * ρ)) * (quadWeight (sphUnitVec μ φ) a b * q2 (sphPoint ρ μ φ))) from
              continuous_const.mul (hW_joint.mul hq_joint)) 0 (2 * Real.pi)).continuousOn
        rw [intervalIntegral.integral_congr hsub_μ]
        exact intervalIntegral.integral_sub (hK_μ.intervalIntegrable_of_Icc (by norm_num))
          ((m37_cont_sph_inner hW_cont_x ρ).intervalIntegrable _ _)
    have hD_eq : ballInt3D R (fun y => newtonQuadKernel y a b *
          (1 - (Real.sqrt (vecSqNorm y)) ^ 5 / R ^ 5) * q2 y) =
        ballInt3D R (fun y => newtonQuadKernel y a b * q2 y) -
        ballInt3D R (fun y => (3 / (4 * Real.pi * R ^ 5)) * (quadWeight y a b * q2 y)) := by
      unfold ballInt3D
      rw [intervalIntegral.integral_congr hsub_ρ]
      exact intervalIntegral.integral_sub
        (m37_newton_radial_integrable hR hq2 hLip a b)
        ((m37_cont_sph_outer hW_cont_x).intervalIntegrable _ _)
    rw [hD_eq, m37_ballInt3D_const_mul]; ring
  refine ⟨hpt_kelvin, hbridge, ?_, ?_, ?_⟩
  · -- (b3) Exact 100% basis-free O(3) spherical-ball Dirichlet Hessian identity on ALL ℓ = 2 radial polynomials
    intro A₂ R k hSym hTr hR
    dsimp only
    obtain ⟨h10, h20, h21⟩ := m37_mat3_sym_entries hSym
    have htr : A₂ 0 0 + A₂ 1 1 + A₂ 2 2 = 0 := by simpa [m37_trace_expand] using hTr
    have hck_den : 2 * ((k : ℝ) + 1) * (2 * (k : ℝ) + 7) ≠ 0 := by positivity
    refine ⟨?_, ?_, ?_, ?_⟩
    · -- Dirichlet BC on ∂B_R
      intro x y z hr2
      rw [hr2, show R ^ (2 * k + 2) = (R ^ 2) ^ (k + 1) by rw [← pow_mul]; ring]
      ring
    · -- HasGrad3D p_loc
      intro x y z
      have hq_exp : ∀ a b c : ℝ, quadForm ![a, b, c] A₂ =
          A₂ 0 0 * a ^ 2 + 2 * A₂ 0 1 * a * b + 2 * A₂ 0 2 * a * c +
          A₂ 1 1 * b ^ 2 + 2 * A₂ 1 2 * b * c + A₂ 2 2 * c ^ 2 := by
        intro a b c; simp only [quadForm, Fin.sum_univ_three, Matrix.cons_val_zero,
          Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons,
          h10, h20, h21]; ring
      have hmv : (A₂ *ᵥ ![x, y, z]) 0 = A₂ 0 0 * x + A₂ 0 1 * y + A₂ 0 2 * z ∧
          (A₂ *ᵥ ![x, y, z]) 1 = A₂ 0 1 * x + A₂ 1 1 * y + A₂ 1 2 * z ∧
          (A₂ *ᵥ ![x, y, z]) 2 = A₂ 0 2 * x + A₂ 1 2 * y + A₂ 2 2 * z := by
        simp [Matrix.mulVec, dotProduct, Fin.sum_univ_three, h10, h20, h21]
      refine ⟨?_, ?_, ?_⟩
      · -- ∂/∂x
        have hr : HasDerivAt (fun s : ℝ => (s ^ 2 + y ^ 2 + z ^ 2) ^ (k + 1) - R ^ (2 * k + 2))
            (2 * ((k : ℝ) + 1) * x * (x ^ 2 + y ^ 2 + z ^ 2) ^ k) x := by
          have hs := ((((hasDerivAt_id x).pow 2).add_const (y ^ 2)).add_const (z ^ 2)).pow (k + 1)
          refine (hs.sub_const (R ^ (2 * k + 2))).congr_deriv ?_
          simp only [Nat.add_sub_cancel, Nat.cast_add, Nat.cast_one, id_eq, Pi.pow_apply, mul_one]; ring
        have hqd : HasDerivAt (fun s : ℝ => quadForm ![s, y, z] A₂) (2 * (A₂ *ᵥ ![x, y, z]) 0) x := by
          have heq : (fun s : ℝ => quadForm ![s, y, z] A₂) = fun s =>
              A₂ 0 0 * s ^ 2 + (2 * A₂ 0 1 * y + 2 * A₂ 0 2 * z) * s +
              (A₂ 1 1 * y ^ 2 + 2 * A₂ 1 2 * y * z + A₂ 2 2 * z ^ 2) := by
            funext s; rw [hq_exp]; ring
          rw [heq, hmv.1]
          have h1 := ((hasDerivAt_id x).pow 2).const_mul (A₂ 0 0)
          have h2 := (hasDerivAt_id x).const_mul (2 * A₂ 0 1 * y + 2 * A₂ 0 2 * z)
          refine ((h1.add h2).add_const _).congr_deriv ?_; simp only [id_eq]; ring
        refine ((hr.const_mul (1 / (2 * ((k : ℝ) + 1) * (2 * (k : ℝ) + 7)))).mul hqd).congr_deriv ?_; ring
      · -- ∂/∂y
        have hr : HasDerivAt (fun s : ℝ => (x ^ 2 + s ^ 2 + z ^ 2) ^ (k + 1) - R ^ (2 * k + 2))
            (2 * ((k : ℝ) + 1) * y * (x ^ 2 + y ^ 2 + z ^ 2) ^ k) y := by
          have hs := ((((hasDerivAt_id y).pow 2).const_add (x ^ 2)).add_const (z ^ 2)).pow (k + 1)
          refine (hs.sub_const (R ^ (2 * k + 2))).congr_deriv ?_
          simp only [Nat.add_sub_cancel, Nat.cast_add, Nat.cast_one, id_eq, Pi.pow_apply, mul_one]; ring
        have hqd : HasDerivAt (fun s : ℝ => quadForm ![x, s, z] A₂) (2 * (A₂ *ᵥ ![x, y, z]) 1) y := by
          have heq : (fun s : ℝ => quadForm ![x, s, z] A₂) = fun s =>
              A₂ 1 1 * s ^ 2 + (2 * A₂ 0 1 * x + 2 * A₂ 1 2 * z) * s +
              (A₂ 0 0 * x ^ 2 + 2 * A₂ 0 2 * x * z + A₂ 2 2 * z ^ 2) := by
            funext s; rw [hq_exp]; ring
          rw [heq, hmv.2.1]
          have h1 := ((hasDerivAt_id y).pow 2).const_mul (A₂ 1 1)
          have h2 := (hasDerivAt_id y).const_mul (2 * A₂ 0 1 * x + 2 * A₂ 1 2 * z)
          refine ((h1.add h2).add_const _).congr_deriv ?_; simp only [id_eq]; ring
        refine ((hr.const_mul (1 / (2 * ((k : ℝ) + 1) * (2 * (k : ℝ) + 7)))).mul hqd).congr_deriv ?_; ring
      · -- ∂/∂z
        have hr : HasDerivAt (fun s : ℝ => (x ^ 2 + y ^ 2 + s ^ 2) ^ (k + 1) - R ^ (2 * k + 2))
            (2 * ((k : ℝ) + 1) * z * (x ^ 2 + y ^ 2 + z ^ 2) ^ k) z := by
          have hs := (((hasDerivAt_id z).pow 2).const_add (x ^ 2 + y ^ 2)).pow (k + 1)
          refine (hs.sub_const (R ^ (2 * k + 2))).congr_deriv ?_
          simp only [Nat.add_sub_cancel, Nat.cast_add, Nat.cast_one, id_eq, Pi.pow_apply, mul_one]; ring
        have hqd : HasDerivAt (fun s : ℝ => quadForm ![x, y, s] A₂) (2 * (A₂ *ᵥ ![x, y, z]) 2) z := by
          have heq : (fun s : ℝ => quadForm ![x, y, s] A₂) = fun s =>
              A₂ 2 2 * s ^ 2 + (2 * A₂ 0 2 * x + 2 * A₂ 1 2 * y) * s +
              (A₂ 0 0 * x ^ 2 + 2 * A₂ 0 1 * x * y + A₂ 1 1 * y ^ 2) := by
            funext s; rw [hq_exp]; ring
          rw [heq, hmv.2.2]
          have h1 := ((hasDerivAt_id z).pow 2).const_mul (A₂ 2 2)
          have h2 := (hasDerivAt_id z).const_mul (2 * A₂ 0 2 * x + 2 * A₂ 1 2 * y)
          refine ((h1.add h2).add_const _).congr_deriv ?_; simp only [id_eq]; ring
        refine ((hr.const_mul (1 / (2 * ((k : ℝ) + 1) * (2 * (k : ℝ) + 7)))).mul hqd).congr_deriv ?_; ring
    · -- HasDerivAt-certified Laplacian Δ p_loc = q2!
      intro x y z
      set r2 := x ^ 2 + y ^ 2 + z ^ 2
      set qv := quadForm ![x, y, z] A₂
      set ck := 1 / (2 * ((k : ℝ) + 1) * (2 * (k : ℝ) + 7))
      have hq_exp : ∀ a b c : ℝ, quadForm ![a, b, c] A₂ =
          A₂ 0 0 * a ^ 2 + 2 * A₂ 0 1 * a * b + 2 * A₂ 0 2 * a * c +
          A₂ 1 1 * b ^ 2 + 2 * A₂ 1 2 * b * c + A₂ 2 2 * c ^ 2 := by
        intro a b c; simp only [quadForm, Fin.sum_univ_three, Matrix.cons_val_zero,
          Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons,
          h10, h20, h21]; ring
      have hmv : ∀ a b c : ℝ,
          (A₂ *ᵥ ![a, b, c]) 0 = A₂ 0 0 * a + A₂ 0 1 * b + A₂ 0 2 * c ∧
          (A₂ *ᵥ ![a, b, c]) 1 = A₂ 0 1 * a + A₂ 1 1 * b + A₂ 1 2 * c ∧
          (A₂ *ᵥ ![a, b, c]) 2 = A₂ 0 2 * a + A₂ 1 2 * b + A₂ 2 2 * c := by
        intro a b c; simp [Matrix.mulVec, dotProduct, Fin.sum_univ_three, h10, h20, h21]
      -- Compute ∂²/∂x², ∂²/∂y², ∂²/∂z² cleanly via k = 0 / k = m + 1 cases for r2^(k-1)
      set dpow : ℝ := if k = 0 then 0 else (k : ℝ) * r2 ^ (k - 1)
      have hdpow_mul : r2 * dpow = (k : ℝ) * r2 ^ k := by
        cases k with
        | zero => simp [dpow]
        | succ m => dsimp only [dpow]; simp only [Nat.add_eq_zero_iff, one_ne_zero, and_false,
            ↓reduceIte, Nat.add_sub_cancel]; ring
      have hrk_x : HasDerivAt (fun s : ℝ => (s ^ 2 + y ^ 2 + z ^ 2) ^ k) (2 * x * dpow) x := by
        cases k with
        | zero => simp [dpow]; exact hasDerivAt_const x (1 : ℝ)
        | succ m =>
          have h := ((((hasDerivAt_id x).pow 2).add_const (y ^ 2)).add_const (z ^ 2)).pow (m + 1)
          refine h.congr_deriv ?_; dsimp only [dpow, r2]
          simp only [Nat.add_eq_zero_iff, one_ne_zero, and_false, ↓reduceIte, Nat.add_sub_cancel,
            Nat.cast_add, Nat.cast_one, id_eq, Pi.pow_apply, mul_one]; ring
      have hrk_y : HasDerivAt (fun s : ℝ => (x ^ 2 + s ^ 2 + z ^ 2) ^ k) (2 * y * dpow) y := by
        cases k with
        | zero => simp [dpow]; exact hasDerivAt_const y (1 : ℝ)
        | succ m =>
          have h := ((((hasDerivAt_id y).pow 2).const_add (x ^ 2)).add_const (z ^ 2)).pow (m + 1)
          refine h.congr_deriv ?_; dsimp only [dpow, r2]
          simp only [Nat.add_eq_zero_iff, one_ne_zero, and_false, ↓reduceIte, Nat.add_sub_cancel,
            Nat.cast_add, Nat.cast_one, id_eq, Pi.pow_apply, mul_one]; ring
      have hrk_z : HasDerivAt (fun s : ℝ => (x ^ 2 + y ^ 2 + s ^ 2) ^ k) (2 * z * dpow) z := by
        cases k with
        | zero => simp [dpow]; exact hasDerivAt_const z (1 : ℝ)
        | succ m =>
          have h := (((hasDerivAt_id z).pow 2).const_add (x ^ 2 + y ^ 2)).pow (m + 1)
          refine h.congr_deriv ?_; dsimp only [dpow, r2]
          simp only [Nat.add_eq_zero_iff, one_ne_zero, and_false, ↓reduceIte, Nat.add_sub_cancel,
            Nat.cast_add, Nat.cast_one, id_eq, Pi.pow_apply, mul_one]; ring
      refine ⟨ck * (2 * ((k : ℝ) + 1) * (r2 ^ k + 2 * x ^ 2 * dpow) * qv +
              8 * ((k : ℝ) + 1) * x * r2 ^ k * (A₂ *ᵥ ![x, y, z]) 0 +
              2 * A₂ 0 0 * (r2 ^ (k + 1) - R ^ (2 * k + 2))),
        ck * (2 * ((k : ℝ) + 1) * (r2 ^ k + 2 * y ^ 2 * dpow) * qv +
              8 * ((k : ℝ) + 1) * y * r2 ^ k * (A₂ *ᵥ ![x, y, z]) 1 +
              2 * A₂ 1 1 * (r2 ^ (k + 1) - R ^ (2 * k + 2))),
        ck * (2 * ((k : ℝ) + 1) * (r2 ^ k + 2 * z ^ 2 * dpow) * qv +
              8 * ((k : ℝ) + 1) * z * r2 ^ k * (A₂ *ᵥ ![x, y, z]) 2 +
              2 * A₂ 2 2 * (r2 ^ (k + 1) - R ^ (2 * k + 2))), ?_, ?_, ?_, ?_⟩
      · have hqd : HasDerivAt (fun s : ℝ => quadForm ![s, y, z] A₂) (2 * (A₂ *ᵥ ![x, y, z]) 0) x := by
          have heq : (fun s : ℝ => quadForm ![s, y, z] A₂) = fun s =>
              A₂ 0 0 * s ^ 2 + (2 * A₂ 0 1 * y + 2 * A₂ 0 2 * z) * s +
              (A₂ 1 1 * y ^ 2 + 2 * A₂ 1 2 * y * z + A₂ 2 2 * z ^ 2) := by funext s; rw [hq_exp]; ring
          rw [heq, (hmv x y z).1]
          refine ((((hasDerivAt_id x).pow 2).const_mul (A₂ 0 0)).add
            ((hasDerivAt_id x).const_mul _)).add_const _ |>.congr_deriv ?_; simp only [id_eq]; ring
        have hr1 : HasDerivAt (fun s : ℝ => (s ^ 2 + y ^ 2 + z ^ 2) ^ (k + 1) - R ^ (2 * k + 2))
            (2 * ((k : ℝ) + 1) * x * r2 ^ k) x := by
          have hs := ((((hasDerivAt_id x).pow 2).add_const (y ^ 2)).add_const (z ^ 2)).pow (k + 1)
          refine (hs.sub_const (R ^ (2 * k + 2))).congr_deriv ?_
          simp only [Nat.add_sub_cancel, Nat.cast_add, Nat.cast_one, id_eq, Pi.pow_apply, mul_one]
          dsimp only [r2]; ring
        have hmv0 : HasDerivAt (fun s : ℝ => 2 * (A₂ *ᵥ ![s, y, z]) 0) (2 * A₂ 0 0) x := by
          have heq : (fun s : ℝ => 2 * (A₂ *ᵥ ![s, y, z]) 0) =
              fun s => (2 * A₂ 0 0) * s + (2 * A₂ 0 1 * y + 2 * A₂ 0 2 * z) := by
            funext s; rw [(hmv s y z).1]; ring
          rw [heq]; simpa using ((hasDerivAt_id x).const_mul (2 * A₂ 0 0)).add_const (2 * A₂ 0 1 * y + 2 * A₂ 0 2 * z)
        have ht1 := ((((hasDerivAt_id x).const_mul (2 * ((k : ℝ) + 1))).mul hrk_x).mul hqd)
        have ht2 := hr1.mul hmv0
        refine ((ht1.add ht2).const_mul ck).congr_deriv ?_
        simp only [id_eq, Pi.mul_apply]; dsimp only [r2, qv]; ring
      · have hqd : HasDerivAt (fun s : ℝ => quadForm ![x, s, z] A₂) (2 * (A₂ *ᵥ ![x, y, z]) 1) y := by
          have heq : (fun s : ℝ => quadForm ![x, s, z] A₂) = fun s =>
              A₂ 1 1 * s ^ 2 + (2 * A₂ 0 1 * x + 2 * A₂ 1 2 * z) * s +
              (A₂ 0 0 * x ^ 2 + 2 * A₂ 0 2 * x * z + A₂ 2 2 * z ^ 2) := by funext s; rw [hq_exp]; ring
          rw [heq, (hmv x y z).2.1]
          refine ((((hasDerivAt_id y).pow 2).const_mul (A₂ 1 1)).add
            ((hasDerivAt_id y).const_mul _)).add_const _ |>.congr_deriv ?_; simp only [id_eq]; ring
        have hr1 : HasDerivAt (fun s : ℝ => (x ^ 2 + s ^ 2 + z ^ 2) ^ (k + 1) - R ^ (2 * k + 2))
            (2 * ((k : ℝ) + 1) * y * r2 ^ k) y := by
          have hs := ((((hasDerivAt_id y).pow 2).const_add (x ^ 2)).add_const (z ^ 2)).pow (k + 1)
          refine (hs.sub_const (R ^ (2 * k + 2))).congr_deriv ?_
          simp only [Nat.add_sub_cancel, Nat.cast_add, Nat.cast_one, id_eq, Pi.pow_apply, mul_one]
          dsimp only [r2]; ring
        have hmv1 : HasDerivAt (fun s : ℝ => 2 * (A₂ *ᵥ ![x, s, z]) 1) (2 * A₂ 1 1) y := by
          have heq : (fun s : ℝ => 2 * (A₂ *ᵥ ![x, s, z]) 1) =
              fun s => (2 * A₂ 1 1) * s + (2 * A₂ 0 1 * x + 2 * A₂ 1 2 * z) := by
            funext s; rw [(hmv x s z).2.1]; ring
          rw [heq]; simpa using ((hasDerivAt_id y).const_mul (2 * A₂ 1 1)).add_const (2 * A₂ 0 1 * x + 2 * A₂ 1 2 * z)
        have ht1 := ((((hasDerivAt_id y).const_mul (2 * ((k : ℝ) + 1))).mul hrk_y).mul hqd)
        have ht2 := hr1.mul hmv1
        refine ((ht1.add ht2).const_mul ck).congr_deriv ?_
        simp only [id_eq, Pi.mul_apply]; dsimp only [r2, qv]; ring
      · have hqd : HasDerivAt (fun s : ℝ => quadForm ![x, y, s] A₂) (2 * (A₂ *ᵥ ![x, y, z]) 2) z := by
          have heq : (fun s : ℝ => quadForm ![x, y, s] A₂) = fun s =>
              A₂ 2 2 * s ^ 2 + (2 * A₂ 0 2 * x + 2 * A₂ 1 2 * y) * s +
              (A₂ 0 0 * x ^ 2 + 2 * A₂ 0 1 * x * y + A₂ 1 1 * y ^ 2) := by funext s; rw [hq_exp]; ring
          rw [heq, (hmv x y z).2.2]
          refine ((((hasDerivAt_id z).pow 2).const_mul (A₂ 2 2)).add
            ((hasDerivAt_id z).const_mul _)).add_const _ |>.congr_deriv ?_; simp only [id_eq]; ring
        have hr1 : HasDerivAt (fun s : ℝ => (x ^ 2 + y ^ 2 + s ^ 2) ^ (k + 1) - R ^ (2 * k + 2))
            (2 * ((k : ℝ) + 1) * z * r2 ^ k) z := by
          have hs := (((hasDerivAt_id z).pow 2).const_add (x ^ 2 + y ^ 2)).pow (k + 1)
          refine (hs.sub_const (R ^ (2 * k + 2))).congr_deriv ?_
          simp only [Nat.add_sub_cancel, Nat.cast_add, Nat.cast_one, id_eq, Pi.pow_apply, mul_one]
          dsimp only [r2]; ring
        have hmv2 : HasDerivAt (fun s : ℝ => 2 * (A₂ *ᵥ ![x, y, s]) 2) (2 * A₂ 2 2) z := by
          have heq : (fun s : ℝ => 2 * (A₂ *ᵥ ![x, y, s]) 2) =
              fun s => (2 * A₂ 2 2) * s + (2 * A₂ 0 2 * x + 2 * A₂ 1 2 * y) := by
            funext s; rw [(hmv x y s).2.2]; ring
          rw [heq]; simpa using ((hasDerivAt_id z).const_mul (2 * A₂ 2 2)).add_const (2 * A₂ 0 2 * x + 2 * A₂ 1 2 * y)
        have ht1 := ((((hasDerivAt_id z).const_mul (2 * ((k : ℝ) + 1))).mul hrk_z).mul hqd)
        have ht2 := hr1.mul hmv2
        refine ((ht1.add ht2).const_mul ck).congr_deriv ?_
        simp only [id_eq, Pi.mul_apply]; dsimp only [r2, qv]; ring
      · have hdot_q : x * (A₂ *ᵥ ![x, y, z]) 0 + y * (A₂ *ᵥ ![x, y, z]) 1 + z * (A₂ *ᵥ ![x, y, z]) 2 = qv := by
          dsimp only [qv]; rw [(hmv x y z).1, (hmv x y z).2.1, (hmv x y z).2.2, hq_exp]; ring
        have hvsq : vecSqNorm (![x, y, z] : Vec3) = r2 := by
          simp [m37_vecSqNorm_expand, r2]
        rw [hvsq]
        have hsum :
            ck * (2 * ((k : ℝ) + 1) * (r2 ^ k + 2 * x ^ 2 * dpow) * qv +
                  8 * ((k : ℝ) + 1) * x * r2 ^ k * (A₂ *ᵥ ![x, y, z]) 0 +
                  2 * A₂ 0 0 * (r2 ^ (k + 1) - R ^ (2 * k + 2))) +
            ck * (2 * ((k : ℝ) + 1) * (r2 ^ k + 2 * y ^ 2 * dpow) * qv +
                  8 * ((k : ℝ) + 1) * y * r2 ^ k * (A₂ *ᵥ ![x, y, z]) 1 +
                  2 * A₂ 1 1 * (r2 ^ (k + 1) - R ^ (2 * k + 2))) +
            ck * (2 * ((k : ℝ) + 1) * (r2 ^ k + 2 * z ^ 2 * dpow) * qv +
                  8 * ((k : ℝ) + 1) * z * r2 ^ k * (A₂ *ᵥ ![x, y, z]) 2 +
                  2 * A₂ 2 2 * (r2 ^ (k + 1) - R ^ (2 * k + 2))) =
            ck * (2 * ((k : ℝ) + 1) * (3 * r2 ^ k + 2 * (r2 * dpow)) * qv +
              8 * ((k : ℝ) + 1) * r2 ^ k * (x * (A₂ *ᵥ ![x, y, z]) 0 + y * (A₂ *ᵥ ![x, y, z]) 1 +
                z * (A₂ *ᵥ ![x, y, z]) 2) +
              2 * (A₂ 0 0 + A₂ 1 1 + A₂ 2 2) * (r2 ^ (k + 1) - R ^ (2 * k + 2))) := by
          dsimp only [r2]; ring
        rw [hsum, hdpow_mul, hdot_q, htr]
        dsimp only [ck, qv]
        field_simp [hck_den]; ring
    · -- Exact evaluation of dirichletLocHessBall R q2 = -(R^(2k+2)/((k+1)(2k+7))) • A₂
      ext a b
      simp only [dirichletLocHessBall, Matrix.of_apply, Matrix.smul_apply, smul_eq_mul, ballInt3D]
      have hρ_eval : ∀ ρ ∈ Set.uIcc (0 : ℝ) R,
          (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
            ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) a b *
              (1 - (Real.sqrt (vecSqNorm (sphPoint ρ μ φ))) ^ 5 / R ^ 5) *
              (vecSqNorm (sphPoint ρ μ φ) ^ k * quadForm (sphPoint ρ μ φ) A₂))) =
          ((2 / 5 : ℝ) * A₂ a b) * (ρ ^ (2 * k + 1) - (1 / R ^ 5) * ρ ^ (2 * k + 6)) := by
        intro ρ hρ
        by_cases hρ0 : ρ = 0
        · subst hρ0; simp
        · have hρ_pos : 0 < ρ := lt_of_le_of_ne (Set.uIcc_of_le (le_of_lt hR) ▸ hρ).1 (Ne.symm hρ0)
          have hpi_ne : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
          have hR5_ne : R ^ 5 ≠ 0 := pow_ne_zero 5 (ne_of_gt hR)
          have hpt : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1, ∀ φ : ℝ,
              ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) a b *
                (1 - (Real.sqrt (vecSqNorm (sphPoint ρ μ φ))) ^ 5 / R ^ 5) *
                (vecSqNorm (sphPoint ρ μ φ) ^ k * quadForm (sphPoint ρ μ φ) A₂)) =
              ((3 / (4 * Real.pi)) * (ρ ^ (2 * k + 1) - (1 / R ^ 5) * ρ ^ (2 * k + 6))) *
                (quadWeight (sphUnitVec μ φ) a b * quadForm (sphUnitVec μ φ) A₂) := by
            intro μ hμ φ
            have hsq := m37_sphPoint_sqNorm ρ hμ φ
            have hcoord : ∀ m : Fin 3, sphPoint ρ μ φ m = ρ * sphUnitVec μ φ m := fun m => by
              fin_cases m <;> simp [sphPoint, sphUnitVec] <;> ring
            have hq_sc : quadForm (sphPoint ρ μ φ) A₂ = ρ ^ 2 * quadForm (sphUnitVec μ φ) A₂ := by
              rw [m37_sphPoint_eq_smul]
              simp only [quadForm, Pi.smul_apply, smul_eq_mul, Fin.sum_univ_three]; ring
            simp only [newtonQuadKernel, quadWeight, Matrix.of_apply, hsq,
              Real.sqrt_sq (le_of_lt hρ_pos), hcoord a, hcoord b, hq_sc,
              m37_sphUnitVec_sqNorm hμ φ]
            have hp1 : (ρ ^ 2) ^ k = ρ ^ (2 * k) := (pow_mul ρ 2 k).symm
            rw [hp1]
            have hp2 : ρ ^ (2 * k + 1) = ρ ^ (2 * k) * ρ := by rw [pow_succ]
            have hp3 : ρ ^ (2 * k + 6) = ρ ^ (2 * k) * ρ ^ 6 := by rw [pow_add]
            rw [hp2, hp3]
            field_simp [hρ0, hpi_ne, hR5_ne]
          have hcongr : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
              (∫ φ in (0 : ℝ)..(2 * Real.pi),
                ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) a b *
                  (1 - (Real.sqrt (vecSqNorm (sphPoint ρ μ φ))) ^ 5 / R ^ 5) *
                  (vecSqNorm (sphPoint ρ μ φ) ^ k * quadForm (sphPoint ρ μ φ) A₂))) =
              ((3 / (4 * Real.pi)) * (ρ ^ (2 * k + 1) - (1 / R ^ 5) * ρ ^ (2 * k + 6))) *
                ∫ φ in (0 : ℝ)..(2 * Real.pi),
                  quadWeight (sphUnitVec μ φ) a b * quadForm (sphUnitVec μ φ) A₂ := by
            intro μ hμ
            rw [← intervalIntegral.integral_const_mul]
            exact intervalIntegral.integral_congr fun φ _ => hpt μ hμ φ
          rw [intervalIntegral.integral_congr hcongr, intervalIntegral.integral_const_mul]
          have hsph : (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
              quadWeight (sphUnitVec μ φ) a b * quadForm (sphUnitVec μ φ) A₂) =
              (8 * Real.pi / 15) * A₂ a b :=
            m37_unitSphereInt_quadWeight_quadForm hSym hTr a b
          rw [hsph]
          field_simp [hpi_ne]; ring
      rw [intervalIntegral.integral_congr hρ_eval, intervalIntegral.integral_const_mul,
        intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_const_mul, m37_int_pow_ab, m37_int_pow_ab]
      have hz1 : (0 : ℝ) ^ (2 * k + 1 + 1) = 0 := zero_pow (by omega)
      have hz2 : (0 : ℝ) ^ (2 * k + 6 + 1) = 0 := zero_pow (by omega)
      rw [hz1, hz2, sub_zero, sub_zero]
      have hR5_ne : R ^ 5 ≠ 0 := pow_ne_zero 5 (ne_of_gt hR)
      have hpow_rel : R ^ (2 * k + 6 + 1) = R ^ (2 * k + 2) * R ^ 5 := by
        rw [← pow_add]
      have hpow2 : R ^ (2 * k + 1 + 1) = R ^ (2 * k + 2) := by congr 1
      rw [hpow_rel, hpow2]
      have hd1 : ((2 * k + 1 : ℕ) : ℝ) + 1 = 2 * ((k : ℝ) + 1) := by push_cast; ring
      have hd2 : ((2 * k + 6 : ℕ) : ℝ) + 1 = 2 * (k : ℝ) + 7 := by push_cast; ring
      rw [hd1, hd2]
      have hk1_ne : (k : ℝ) + 1 ≠ 0 := by positivity
      have hk7_ne : 2 * (k : ℝ) + 7 ≠ 0 := by positivity
      field_simp [hR5_ne, hk1_ne, hk7_ne]; ring
  · -- (b4a) Exact Nested-Ball Harmonic Transition Identity
    intro r L q2 Pi_tot hr hq2 hLip
    dsimp only
    have hb1 := hbridge r L q2 hr hq2 hLip
    have hb2 := hbridge (2 * r) L q2 (by linarith) hq2 hLip
    have hsplit_newt : newtonLocHessBall (2 * r) q2 = newtonLocHessBall r q2 + annularTideOfQ2 r q2 := by
      ext a b
      simp only [newtonLocHessBall, annularTideOfQ2, Matrix.add_apply, Matrix.of_apply,
        ballInt3D, shellInt3D]
      have hsp := intervalIntegral.integral_add_adjacent_intervals
        (μ := MeasureTheory.volume) (a := (0 : ℝ)) (b := r) (c := 2 * r)
        (f := fun ρ => ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) a b * q2 (sphPoint ρ μ φ)))
        (m37_newton_radial_integrable hr hq2 hLip a b)
        ((m37_newton_radial_integrable (by linarith : 0 < 2 * r) hq2 hLip a b).mono_set
          (by rw [Set.uIcc_of_le (by linarith : r ≤ 2 * r), Set.uIcc_of_le (by linarith : (0 : ℝ) ≤ 2 * r)]
              exact Set.Icc_subset_Icc_left (le_of_lt hr)))
      linarith only [hsp]
    have hD1 : dirichletLocHessBall r q2 =
        newtonLocHessBall r q2 + (3 / (4 * Real.pi * r ^ 5)) • quadMomentBall r q2 := by
      rw [← hb1]; abel
    have hD2 : dirichletLocHessBall (2 * r) q2 =
        newtonLocHessBall (2 * r) q2 + (3 / (4 * Real.pi * (2 * r) ^ 5)) • quadMomentBall (2 * r) q2 := by
      rw [← hb2]; abel
    rw [hD1, hD2, hsplit_newt]; abel
  · -- (b4b) Nonzero Serrin-Gap Witness (q2 = 0, Pi_tot = axisymTidalMat 1)
    intro r hr
    dsimp only
    have hT0 : annularTideOfQ2 r (fun _ => 0) = 0 := by
      ext a b
      simp only [annularTideOfQ2, Matrix.of_apply, Matrix.zero_apply, shellInt3D, mul_zero,
        intervalIntegral.integral_zero, neg_zero]
    have hD0 : dirichletLocHessBall r (fun _ => 0) = 0 := by
      ext a b
      simp only [dirichletLocHessBall, Matrix.of_apply, Matrix.zero_apply, ballInt3D, mul_zero,
        intervalIntegral.integral_zero, neg_zero]
    refine ⟨hT0, by rw [hD0, sub_zero], ?_⟩
    rw [hD0, hT0, sub_zero]
    intro heq
    have h22 := congr_fun (congr_fun heq 2) 2
    simp [axisymTidalMat] at h22

-- Theorem 103(c): Sharp traceless bound 2 I₂ ≤ (4/3) S₂ W₂ & O(G⁻²) Daughter-Overgrowth Thresholds
private lemma thm103_part_c :
    -- (c1) Sharp traceless enstrophy-acceleration bound 2 I₂ ≤ (4/3) S₂ W₂
    ((∀ (S : Mat3) (ω : Vec3), Sᵀ = S → S.trace = 0 →
        2 * invI2 S ω ≤ (4 / 3 : ℝ) * invS2 S * invW2 ω) ∧
      -- (c2) Exact attainment witness
      (let S := axisymTidalMat 1
       let ω : Vec3 := ![0, 0, 1]
       Sᵀ = S ∧ S.trace = 0 ∧
       2 * invI2 S ω = 8 ∧ (4 / 3 : ℝ) * invS2 S * invW2 ω = 8) ∧
      -- (c3) Exact O(G⁻²) Daughter-Overgrowth Thresholds (linking Module 36 netPressForcing / enstrophyAccelTotal)
      (daughterBetaCrit (1 / 3) = 1 / 6 ∧
        ∀ (S P_loc0 P_harm0 : Mat3) (ω : Vec3) (ω₀ G n_ω : ℝ),
          Sᵀ = S → S.trace = 0 → 0 < ω₀ → 0 < G → 0 < n_ω →
          invW2 ω = G ^ 2 * ω₀ ^ 2 →
          let β_d := invS2 S / invW2 ω
          let Q := invQ (S + skewOfOmega ω)
          let η_harm := tidalAlignEff P_harm0 ω
          let T0 := Real.sqrt (hsNormSq P_harm0) / ω₀ ^ 2
          β_d < 1 / 2 →
          -2 * quadForm ω P_loc0 = (1 - 3 * n_ω) * ((4 / 3 : ℝ) * Q * invW2 ω) →
          Q = ((1 - 2 * β_d) / 4) * G ^ 2 * ω₀ ^ 2 ∧
          (-2 * quadForm ω P_harm0) / ((4 / 3 : ℝ) * Q * invW2 ω) = daughterChiHarm η_harm T0 β_d G ∧
          (daughterGCritNetP η_harm T0 β_d n_ω < G →
            netPressForcing S P_loc0 P_harm0 ω < 0 ∧ pressCancelRatio S P_loc0 P_harm0 ω < 1) ∧
          (β_d < daughterBetaCrit n_ω → daughterGCritW2dd η_harm T0 β_d n_ω < G →
            enstrophyAccelTotal S P_loc0 P_harm0 ω < 0))) := by
  have hsharp : ∀ (S : Mat3) (ω : Vec3), Sᵀ = S → S.trace = 0 →
      2 * invI2 S ω ≤ (4 / 3 : ℝ) * invS2 S * invW2 ω := by
    intro S ω hSym hTr
    by_cases hW0 : invW2 ω = 0
    · have hω0 : ∀ i : Fin 3, ω i = 0 := by
        rw [invW2, m37_vecSqNorm_expand] at hW0
        have h0 : ω 0 = 0 := by nlinarith
        have h1 : ω 1 = 0 := by nlinarith
        have h2 : ω 2 = 0 := by nlinarith
        intro i; fin_cases i <;> assumption
      have hI20 : invI2 S ω = 0 := by
        simp [invI2, m37_vecSqNorm_expand, Matrix.mulVec, dotProduct, Fin.sum_univ_three,
          hω0 0, hω0 1, hω0 2]
      rw [hI20, hW0]; ring_nf; exact le_refl 0
    · have hWpos : 0 < invW2 ω := lt_of_le_of_ne (by rw [invW2, m37_vecSqNorm_expand]; positivity) (Ne.symm hW0)
      set nω := Real.sqrt (invW2 ω)
      have hnω_pos : 0 < nω := Real.sqrt_pos.mpr hWpos
      set v : Vec3 := nω⁻¹ • ω
      have hv : vecSqNorm v = 1 := by
        have : vecSqNorm v = (nω ^ 2)⁻¹ * invW2 ω := by
          simp only [v, invW2, m37_vecSqNorm_expand, Pi.smul_apply, smul_eq_mul]; ring
        rw [this, Real.sq_sqrt (le_of_lt hWpos), inv_mul_cancel₀ hW0]
      set a := quadForm v S
      set Sv := S *ᵥ v
      -- Exact SOS identity: invS2 S - (3/2) |Sv|² = ‖E‖_F² + (1/2) |Sv - a v|² ≥ 0
      set E : Mat3 := S + (a / 2) • (outerProd v v + (1 : Mat3)) - (outerProd Sv v + outerProd v Sv)
      have hSOS : invS2 S - (3 / 2 : ℝ) * vecSqNorm Sv =
          hsNormSq E + (1 / 2 : ℝ) * vecSqNorm (Sv - a • v) := by
        obtain ⟨h10, h20, h21⟩ := m37_mat3_sym_entries hSym
        have htr : S 0 0 + S 1 1 + S 2 2 = 0 := by simpa [m37_trace_expand] using hTr
        have hdot_Svv : vecDot Sv v = a := by
          simp only [Sv, a, quadForm, m37_vecDot_expand, Matrix.mulVec, dotProduct,
            Fin.sum_univ_three, h10, h20, h21]; ring
        have hhs_lin : ∀ (X Y Z : Mat3) (c : ℝ),
            hsNormSq (X + c • Y - Z) =
              hsNormSq X + c ^ 2 * hsNormSq Y + hsNormSq Z +
              2 * c * hsInner X Y - 2 * hsInner X Z - 2 * c * hsInner Y Z := by
          intro X Y Z c
          simp only [m37_hsNormSq_expand, m37_hsInner_expand, Matrix.add_apply, Matrix.sub_apply,
            Matrix.smul_apply, smul_eq_mul]; ring
        have hhs_add_r : ∀ X A B : Mat3, hsInner X (A + B) = hsInner X A + hsInner X B := by
          intro X A B; simp only [m37_hsInner_expand, Matrix.add_apply]; ring
        have hhs_add_l : ∀ A B Y : Mat3, hsInner (A + B) Y = hsInner A Y + hsInner B Y := by
          intro A B Y; simp only [m37_hsInner_expand, Matrix.add_apply]; ring
        have hhs_norm_add : ∀ A B : Mat3, hsNormSq (A + B) = hsNormSq A + 2 * hsInner A B + hsNormSq B := by
          intro A B; simp only [m37_hsNormSq_expand, m37_hsInner_expand, Matrix.add_apply]; ring
        have hhs_out : ∀ x y z w : Vec3,
            hsInner (outerProd x y) (outerProd z w) = vecDot x z * vecDot y w := by
          intro x y z w
          simp only [m37_hsInner_expand, outerProd, Matrix.of_apply, m37_vecDot_expand]; ring
        have hhs_one_out : ∀ x y : Vec3, hsInner (1 : Mat3) (outerProd x y) = vecDot x y := by
          intro x y
          simp only [m37_hsInner_expand, outerProd, Matrix.of_apply, Matrix.one_apply,
            m37_vecDot_expand, Fin.isValue, Fin.reduceEq, ↓reduceIte]; ring
        have hhs_out_one : ∀ x y : Vec3, hsInner (outerProd x y) (1 : Mat3) = vecDot x y := by
          intro x y
          simp only [m37_hsInner_expand, outerProd, Matrix.of_apply, Matrix.one_apply,
            m37_vecDot_expand, Fin.isValue, Fin.reduceEq, ↓reduceIte]; ring
        have hSS : hsNormSq S = invS2 S := by
          simp only [m37_hsNormSq_expand, invS2, Matrix.trace, Matrix.diag, Matrix.mul_apply,
            Fin.sum_univ_three, h10, h20, h21]; ring
        have hS1 : hsInner S (1 : Mat3) = 0 := by
          simp only [m37_hsInner_expand, Matrix.one_apply, Fin.isValue, Fin.reduceEq, ↓reduceIte,
            mul_one, mul_zero, add_zero]; exact htr
        have hSvv : hsInner S (outerProd v v) = a := by
          simp only [m37_hsInner_expand, outerProd, Matrix.of_apply, a, quadForm,
            Fin.sum_univ_three, h10, h20, h21]; ring
        have hSSvv : hsInner S (outerProd Sv v) = vecSqNorm Sv := by
          simp only [m37_hsInner_expand, outerProd, Matrix.of_apply, m37_vecSqNorm_expand, Sv,
            Matrix.mulVec, dotProduct, Fin.sum_univ_three, h10, h20, h21]; ring
        have hSvSv : hsInner S (outerProd v Sv) = vecSqNorm Sv := by
          simp only [m37_hsInner_expand, outerProd, Matrix.of_apply, m37_vecSqNorm_expand, Sv,
            Matrix.mulVec, dotProduct, Fin.sum_univ_three, h10, h20, h21]; ring
        have h11 : hsNormSq (1 : Mat3) = 3 := by
          simp only [m37_hsNormSq_expand, Matrix.one_apply, Fin.isValue, Fin.reduceEq, ↓reduceIte]
          norm_num
        have hdot_sym : vecDot v Sv = a := by
          rw [← hdot_Svv]; simp only [m37_vecDot_expand]; ring
        have hvv_dot : vecDot v v = 1 := by
          rw [← hv]; simp only [m37_vecDot_expand, m37_vecSqNorm_expand]; ring
        have hSv_dot : vecDot Sv Sv = vecSqNorm Sv := by
          simp only [m37_vecDot_expand, m37_vecSqNorm_expand]; ring
        have hE_norm : hsNormSq E = invS2 S + (1 / 2 : ℝ) * a ^ 2 - 2 * vecSqNorm Sv := by
          dsimp only [E]
          rw [hhs_lin, hhs_norm_add, hhs_norm_add, hhs_add_r, hhs_add_r, hhs_add_l,
            hhs_add_r, hhs_add_r]
          change hsNormSq S + (a / 2) ^ 2 * (hsInner (outerProd v v) (outerProd v v) +
              2 * hsInner (outerProd v v) 1 + hsNormSq 1) +
            (hsInner (outerProd Sv v) (outerProd Sv v) +
              2 * hsInner (outerProd Sv v) (outerProd v Sv) +
              hsInner (outerProd v Sv) (outerProd v Sv)) +
            2 * (a / 2) * (hsInner S (outerProd v v) + hsInner S 1) -
            2 * (hsInner S (outerProd Sv v) + hsInner S (outerProd v Sv)) -
            2 * (a / 2) * ((hsInner (outerProd v v) (outerProd Sv v) + hsInner (outerProd v v) (outerProd v Sv)) +
              (hsInner 1 (outerProd Sv v) + hsInner 1 (outerProd v Sv))) = _
          rw [hSS, hS1, hSvv, hSSvv, hSvSv, h11, hhs_out, hhs_out, hhs_out, hhs_out, hhs_out,
            hhs_out, hhs_out_one, hhs_one_out, hhs_one_out, hvv_dot, hSv_dot, hdot_Svv, hdot_sym]
          ring
        have hsub_norm : vecSqNorm (Sv - a • v) = vecSqNorm Sv - a ^ 2 := by
          have h1 : vecSqNorm (Sv - a • v) = vecSqNorm Sv - 2 * a * vecDot Sv v + a ^ 2 * vecSqNorm v := by
            simp only [m37_vecSqNorm_expand, m37_vecDot_expand, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]; ring
          rw [h1, hdot_Svv, hv]; ring
        rw [hE_norm, hsub_norm]; ring
      have hunit_bd : (3 / 2 : ℝ) * vecSqNorm Sv ≤ invS2 S := by
        have h1 : 0 ≤ hsNormSq E := hsNormSq_nonneg E
        have h2 : 0 ≤ vecSqNorm (Sv - a • v) := by rw [m37_vecSqNorm_expand]; positivity
        linarith only [hSOS, h1, h2]
      have hsc : vecSqNorm Sv = invI2 S ω / invW2 ω := by
        have hmv : Sv = nω⁻¹ • (S *ᵥ ω) := Matrix.mulVec_smul S nω⁻¹ ω
        rw [hmv]; simp only [invI2, m37_vecSqNorm_expand, Pi.smul_apply, smul_eq_mul]
        have : (nω⁻¹ * (S *ᵥ ω) 0) ^ 2 + (nω⁻¹ * (S *ᵥ ω) 1) ^ 2 + (nω⁻¹ * (S *ᵥ ω) 2) ^ 2 =
            (nω ^ 2)⁻¹ * ((S *ᵥ ω) 0 ^ 2 + (S *ᵥ ω) 1 ^ 2 + (S *ᵥ ω) 2 ^ 2) := by ring
        rw [this, Real.sq_sqrt (le_of_lt hWpos), div_eq_inv_mul]
      rw [hsc] at hunit_bd
      have hmul := mul_le_mul_of_nonneg_right hunit_bd (le_of_lt hWpos)
      rw [mul_assoc, div_mul_cancel₀ _ hW0] at hmul
      linarith only [hmul]
  refine ⟨hsharp, ?_, ?_, ?_⟩
  · -- (c2) Exact attainment witness
    dsimp only
    refine ⟨?_, ?_, ?_, ?_⟩
    · ext i j; fin_cases i <;> fin_cases j <;> simp [axisymTidalMat]
    · simp [axisymTidalMat, Fin.sum_univ_three]; norm_num
    · simp [invI2, axisymTidalMat, m37_vecSqNorm_expand, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
      norm_num
    · simp [invS2, invW2, axisymTidalMat, m37_vecSqNorm_expand, Matrix.trace, Matrix.diag,
        Matrix.mul_apply, Fin.sum_univ_three]
      norm_num
  · -- (c3a) daughterBetaCrit (1/3) = 1/6
    unfold daughterBetaCrit; norm_num
  · -- (c3b) Exact O(G⁻²) Daughter-Overgrowth Thresholds
    intro S P_loc0 P_harm0 ω ω₀ G n_ω hSym hTr hω₀ hG hnω hW2
    dsimp only
    intro hβ hloc
    set β_d := invS2 S / invW2 ω
    set Q := invQ (S + skewOfOmega ω)
    set η_harm := tidalAlignEff P_harm0 ω
    set T0 := Real.sqrt (hsNormSq P_harm0) / ω₀ ^ 2
    have hW2_pos : 0 < invW2 ω := by rw [hW2]; positivity
    have hW2_ne : invW2 ω ≠ 0 := ne_of_gt hW2_pos
    have hQ_id : Q = (invW2 ω - 2 * invS2 S) / 4 := by
      obtain ⟨h10, h20, h21⟩ := m37_mat3_sym_entries hSym
      simp only [Q, invQ, invW2, invS2, skewOfOmega, m37_vecSqNorm_expand, Matrix.trace,
        Matrix.diag, Matrix.mul_apply, Matrix.add_apply, Matrix.of_apply, Fin.sum_univ_three,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
        Matrix.tail_cons, h10, h20, h21]
      ring
    have hQ_eq : Q = ((1 - 2 * β_d) / 4) * G ^ 2 * ω₀ ^ 2 := by
      rw [hQ_id]; dsimp only [β_d]; rw [hW2]
      have hG2_ne : G ^ 2 * ω₀ ^ 2 ≠ 0 := by positivity
      field_simp [hG2_ne]
    have h1m2β_pos : 0 < 1 - 2 * β_d := by linarith only [hβ]
    have hQ_pos : 0 < Q := by rw [hQ_eq]; positivity
    have hPh_eq : -2 * quadForm ω P_harm0 =
        2 * Real.sqrt (2 / 3 : ℝ) * η_harm * T0 * G ^ 2 * ω₀ ^ 4 := by
      unfold η_harm tidalAlignEff
      by_cases hnP : Real.sqrt (hsNormSq P_harm0) = 0
      · have hP0 : hsNormSq P_harm0 = 0 := by
          have := Real.sq_sqrt (hsNormSq_nonneg P_harm0); rw [hnP] at this; linarith
        have hPzero : P_harm0 = 0 := by
          ext i j
          rw [m37_hsNormSq_expand] at hP0
          have hsq_nn : ∀ a b : Fin 3, 0 ≤ P_harm0 a b ^ 2 := fun a b => sq_nonneg _
          have hij : P_harm0 i j ^ 2 = 0 := by
            fin_cases i <;> fin_cases j <;> (dsimp only; simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk]) <;>
              linarith only [hP0, hsq_nn 0 0, hsq_nn 0 1, hsq_nn 0 2, hsq_nn 1 0, hsq_nn 1 1,
                hsq_nn 1 2, hsq_nn 2 0, hsq_nn 2 1, hsq_nn 2 2]
          exact sq_eq_zero_iff.mp hij
        simp [hPzero, quadForm]
      · have hcond : ¬(invW2 ω = 0 ∨ Real.sqrt (hsNormSq P_harm0) = 0) := by
          push Not; exact ⟨hW2_ne, hnP⟩
        simp only [hcond, ↓reduceIte]
        have hsq23_ne : Real.sqrt (2 / 3 : ℝ) ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr (by norm_num))
        have hω₀_ne : ω₀ ≠ 0 := ne_of_gt hω₀
        dsimp only [T0]; rw [hW2]
        field_simp [hsq23_ne, hnP, hω₀_ne, ne_of_gt hG]
    have hchi_harm : (-2 * quadForm ω P_harm0) / ((4 / 3 : ℝ) * Q * invW2 ω) =
        daughterChiHarm η_harm T0 β_d G := by
      rw [hPh_eq, hQ_eq, hW2]; unfold daughterChiHarm
      have h1m2β_ne : 1 - 2 * β_d ≠ 0 := ne_of_gt h1m2β_pos
      have hG_ne : G ≠ 0 := ne_of_gt hG
      have hω₀_ne : ω₀ ≠ 0 := ne_of_gt hω₀
      have hsq_rel : Real.sqrt (2 / 3 : ℝ) * 3 = Real.sqrt 6 := by
        have hsq : (Real.sqrt (2 / 3 : ℝ) * 3) ^ 2 = (Real.sqrt 6) ^ 2 := by
          rw [mul_pow, Real.sq_sqrt (by norm_num), Real.sq_sqrt (by norm_num)]; norm_num
        nlinarith [Real.sqrt_nonneg (2 / 3 : ℝ), Real.sqrt_nonneg 6, hsq]
      have hfac :
          2 * Real.sqrt (2 / 3 : ℝ) * η_harm * T0 * G ^ 2 * ω₀ ^ 4 /
            (4 / 3 * ((1 - 2 * β_d) / 4 * G ^ 2 * ω₀ ^ 2) * (G ^ 2 * ω₀ ^ 2)) =
          2 * (Real.sqrt (2 / 3 : ℝ) * 3) * η_harm * T0 / ((1 - 2 * β_d) * G ^ 2) := by
        field_simp [h1m2β_ne, hG_ne, hω₀_ne]
      rw [hfac, hsq_rel]
    have hnetP_id : netPressForcing S P_loc0 P_harm0 ω =
        G ^ 2 * ω₀ ^ 4 * (2 * Real.sqrt (2 / 3 : ℝ) * η_harm * T0 - (1 - 2 * β_d) * n_ω * G ^ 2) := by
      unfold netPressForcing
      change -(4 / 3 : ℝ) * Q * invW2 ω - 2 * quadForm ω P_loc0 - 2 * quadForm ω P_harm0 = _
      have h1 : -2 * quadForm ω P_loc0 = (1 - 3 * n_ω) * ((4 / 3 : ℝ) * Q * invW2 ω) := hloc
      have h2 : -(4 / 3 : ℝ) * Q * invW2 ω - 2 * quadForm ω P_loc0 = -4 * n_ω * Q * invW2 ω := by
        linarith only [h1]
      have h3 : -(4 / 3 : ℝ) * Q * invW2 ω - 2 * quadForm ω P_loc0 - 2 * quadForm ω P_harm0 =
          (-2 * quadForm ω P_harm0) - 4 * n_ω * Q * invW2 ω := by linarith only [h2]
      rw [h3, hPh_eq, hQ_eq, hW2]; ring
    have hT0_nn : 0 ≤ T0 := by dsimp only [T0]; positivity
    have hη_le : η_harm ≤ max η_harm 0 := le_max_left _ _
    refine ⟨hQ_eq, hchi_harm, ?_, ?_⟩
    · -- G > G_crit^{netP} ⇒ netPressForcing < 0 ∧ pressCancelRatio < 1
      intro hGgt
      unfold daughterGCritNetP at hGgt
      have hnum_nn : 0 ≤ (2 * Real.sqrt (2 / 3 : ℝ) * max η_harm 0 * T0) / ((1 - 2 * β_d) * n_ω) := by
        have : 0 < (1 - 2 * β_d) * n_ω := mul_pos h1m2β_pos hnω
        have : 0 ≤ max η_harm 0 := le_max_right _ _
        positivity
      have hG2_gt : (2 * Real.sqrt (2 / 3 : ℝ) * max η_harm 0 * T0) / ((1 - 2 * β_d) * n_ω) < G ^ 2 := by
        have hsq := sq_lt_sq' (by linarith [Real.sqrt_nonneg ((2 * Real.sqrt (2 / 3 : ℝ) * max η_harm 0 * T0) / ((1 - 2 * β_d) * n_ω))]) hGgt
        rwa [Real.sq_sqrt hnum_nn] at hsq
      have hden_pos : 0 < (1 - 2 * β_d) * n_ω := mul_pos h1m2β_pos hnω
      have hmul_gt : 2 * Real.sqrt (2 / 3 : ℝ) * max η_harm 0 * T0 < (1 - 2 * β_d) * n_ω * G ^ 2 := by
        have := (div_lt_iff₀ hden_pos).mp hG2_gt; linarith
      have hcoeff_neg : 2 * Real.sqrt (2 / 3 : ℝ) * η_harm * T0 - (1 - 2 * β_d) * n_ω * G ^ 2 < 0 := by
        have hle : 2 * Real.sqrt (2 / 3 : ℝ) * η_harm * T0 ≤ 2 * Real.sqrt (2 / 3 : ℝ) * max η_harm 0 * T0 := by
          have : 0 ≤ 2 * Real.sqrt (2 / 3 : ℝ) * T0 := by positivity
          nlinarith only [hη_le, this]
        linarith only [hle, hmul_gt]
      have hnet_neg : netPressForcing S P_loc0 P_harm0 ω < 0 := by
        rw [hnetP_id]
        exact mul_neg_of_pos_of_neg (by positivity) hcoeff_neg
      refine ⟨hnet_neg, ?_⟩
      unfold pressCancelRatio
      have hq_add : quadForm ω (P_loc0 + P_harm0) = quadForm ω P_loc0 + quadForm ω P_harm0 := by
        simp only [quadForm, Matrix.add_apply, Fin.sum_univ_three]; ring
      rw [hq_add, div_lt_one (by positivity : 0 < (4 / 3 : ℝ) * invQ (S + skewOfOmega ω) * invW2 ω)]
      unfold netPressForcing at hnet_neg
      linarith only [hnet_neg]
    · -- β_d < β_crit(n_ω) ∧ G > G_crit^{W₂''} ⇒ enstrophyAccelTotal < 0
      intro hβ_crit hGgt
      unfold daughterGCritW2dd at hGgt
      have hden_pos : 0 < (1 - 2 * β_d) * n_ω - (4 / 3 : ℝ) * β_d := by
        unfold daughterBetaCrit at hβ_crit
        have h46 : 0 < 4 + 6 * n_ω := by linarith
        have h1 := (lt_div_iff₀ h46).mp hβ_crit
        linarith
      have hnum_nn : 0 ≤ (2 * Real.sqrt (2 / 3 : ℝ) * max η_harm 0 * T0) /
          ((1 - 2 * β_d) * n_ω - (4 / 3 : ℝ) * β_d) := by
        have : 0 ≤ max η_harm 0 := le_max_right _ _
        positivity
      have hG2_gt : (2 * Real.sqrt (2 / 3 : ℝ) * max η_harm 0 * T0) /
          ((1 - 2 * β_d) * n_ω - (4 / 3 : ℝ) * β_d) < G ^ 2 := by
        have hsq := sq_lt_sq' (by linarith [Real.sqrt_nonneg ((2 * Real.sqrt (2 / 3 : ℝ) * max η_harm 0 * T0) / ((1 - 2 * β_d) * n_ω - (4 / 3 : ℝ) * β_d))]) hGgt
        rwa [Real.sq_sqrt hnum_nn] at hsq
      have hmul_gt : 2 * Real.sqrt (2 / 3 : ℝ) * max η_harm 0 * T0 <
          ((1 - 2 * β_d) * n_ω - (4 / 3 : ℝ) * β_d) * G ^ 2 := by
        have := (div_lt_iff₀ hden_pos).mp hG2_gt; linarith
      have hI2_bd : 2 * invI2 S ω ≤ (4 / 3 : ℝ) * β_d * G ^ 4 * ω₀ ^ 4 := by
        have h1 := hsharp S ω hSym hTr
        have hS2_eq : invS2 S = β_d * invW2 ω := by
          dsimp only [β_d]; exact (div_mul_cancel₀ _ hW2_ne).symm
        rw [hS2_eq, hW2] at h1
        linarith only [h1, show (4 / 3 : ℝ) * (β_d * (G ^ 2 * ω₀ ^ 2)) * (G ^ 2 * ω₀ ^ 2) =
          (4 / 3 : ℝ) * β_d * G ^ 4 * ω₀ ^ 4 by ring]
      unfold enstrophyAccelTotal
      rw [hnetP_id]
      have hle : 2 * Real.sqrt (2 / 3 : ℝ) * η_harm * T0 ≤ 2 * Real.sqrt (2 / 3 : ℝ) * max η_harm 0 * T0 := by
        have : 0 ≤ 2 * Real.sqrt (2 / 3 : ℝ) * T0 := by positivity
        nlinarith only [hη_le, this]
      have hcoeff_neg : (4 / 3 : ℝ) * β_d * G ^ 2 + 2 * Real.sqrt (2 / 3 : ℝ) * η_harm * T0 -
          (1 - 2 * β_d) * n_ω * G ^ 2 < 0 := by linarith only [hle, hmul_gt]
      have hsum_neg : (4 / 3 : ℝ) * β_d * G ^ 4 * ω₀ ^ 4 +
          G ^ 2 * ω₀ ^ 4 * (2 * Real.sqrt (2 / 3 : ℝ) * η_harm * T0 - (1 - 2 * β_d) * n_ω * G ^ 2) < 0 := by
        have hfac : (4 / 3 : ℝ) * β_d * G ^ 4 * ω₀ ^ 4 +
            G ^ 2 * ω₀ ^ 4 * (2 * Real.sqrt (2 / 3 : ℝ) * η_harm * T0 - (1 - 2 * β_d) * n_ω * G ^ 2) =
            G ^ 2 * ω₀ ^ 4 * ((4 / 3 : ℝ) * β_d * G ^ 2 + 2 * Real.sqrt (2 / 3 : ℝ) * η_harm * T0 -
              (1 - 2 * β_d) * n_ω * G ^ 2) := by ring
        rw [hfac]
        exact mul_neg_of_pos_of_neg (by positivity) hcoeff_neg
      linarith only [hI2_bd, hsum_neg]

/-- **Theorem 103 (`ellipsoidal_depolarization_kelvin_bridge_and_overgrowth_trap`, Gate C, `GS-4`/`GS-5` hardened):**
Master theorem combining:
- **103(a):** Basis-free `O(3)`-equivariant ellipsoidal depolarizing tensor `N(M)` (Fourier & Carlson),
  closed-form prolate/oblate spheroidal `N_z(Λ)`, self-braking deficit `1 - χ_core ∈ (0, 3)`, exact
  Newton homoeoid vanishing on `E_R(M)` vs. spherical-ball clipping, and Referee A CE 5 shoulder witness (`χ = 6/5 > 1`).
- **103(b):** Exact Kelvin-Image Bridge `Π_loc^{Dir,∘} - Π_loc^{Newt,∘} = +(3/(4π R⁵)) q(B_R)`,
  100% basis-free `O(3)` spherical-ball Dirichlet Hessian identity on all `ℓ = 2` radial polynomials
  with `HasGrad3D`-certified `Δ p_loc = q2`, and Exact Nested-Ball Harmonic Transition Identity.
- **103(c):** Sharp traceless enstrophy-acceleration bound `2 I₂ ≤ (4/3) S₂ W₂` with attainment witness
  and exact `O(G⁻²)` Daughter-Overgrowth Thresholds (`G_crit^{netP}`, `β_crit(n_ω)`, `G_crit^{W₂''}`). -/
theorem ellipsoidal_depolarization_kelvin_bridge_and_overgrowth_trap :
    -- Part 103(a)
    (((∀ B : Mat3, Bᵀ = B → (∀ v : Vec3, vecSqNorm v = 1 → 0 < vecSqNorm (B *ᵥ v)) →
        let N := fourierDepolMat B
        Nᵀ = N ∧ N.trace = 1 ∧
        (∀ v : Vec3, 0 < vecSqNorm v → 0 < quadForm v N ∧ quadForm v N < vecSqNorm v) ∧
        (∀ (Q₀ : ℝ) (ω : Vec3), 0 < Q₀ → 0 < invW2 ω →
          let P_core0 := (2 * Q₀) • (N - (1 / 3 : ℝ) • (1 : Mat3))
          let χ_core := (-2 * quadForm ω P_core0) / ((4 / 3 : ℝ) * Q₀ * invW2 ω)
          1 - χ_core = 3 * quadForm ω N / invW2 ω ∧ 0 < 1 - χ_core ∧ 1 - χ_core < 3)) ∧
      (∀ (l0 l1 l2 : ℝ) (Q R : Mat3), 0 < l0 → 0 < l1 → 0 < l2 → Qᵀ * Q = 1 → Rᵀ * R = 1 →
        let M := Q * Matrix.diagonal ![l0, l1, l2] * Qᵀ
        (∀ L : ℝ, 0 ≤ L →
          carlsonDepolPartial L (R * M * Rᵀ) = R * carlsonDepolPartial L M * Rᵀ ∧
          (carlsonDepolPartial L M).trace =
            1 - 1 / Real.sqrt ((L * l0 + 1) * (L * l1 + 1) * (L * l2 + 1))) ∧
        Tendsto (fun L : ℝ => (carlsonDepolPartial L M).trace) atTop (nhds 1)) ∧
      (spheroidalNz 1 = 1 / 3 ∧
        ∀ Λ : ℝ, 0 < Λ →
          let B := Matrix.diagonal ![1, 1, Λ⁻¹]
          let M := Matrix.diagonal ![1, 1, Λ⁻¹ ^ 2]
          let Nsph := Matrix.diagonal ![(1 - spheroidalNz Λ) / 2, (1 - spheroidalNz Λ) / 2, spheroidalNz Λ]
          fourierDepolMat B = Nsph ∧
          (∀ a b : Fin 3, Tendsto (fun L : ℝ => carlsonDepolPartial L M a b) atTop (nhds (Nsph a b))) ∧
          0 < spheroidalNz Λ ∧ spheroidalNz Λ < 1) ∧
      ((∀ (Λ r0 R : ℝ) (f : ℝ → ℝ) (a b : Fin 3), 0 < Λ → 0 < r0 → r0 ≤ R →
          ∫ s in r0..R, s ^ 2 * Λ * f s *
            (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
              newtonQuadKernel (s • ![Real.sqrt (1 - μ ^ 2) * Real.cos φ,
                Real.sqrt (1 - μ ^ 2) * Real.sin φ, Λ * μ]) a b) = 0) ∧
        (let q_clip1 : Vec3 → ℝ := fun y => 1 - (y 0 ^ 2 + y 1 ^ 2 + y 2 ^ 2 / 4)
         let q_clip2 : Vec3 → ℝ := fun y => 1 - 2 * (y 0 ^ 2 + y 1 ^ 2 + y 2 ^ 2 / 4)
         q_clip1 0 = 1 ∧ q_clip2 0 = 1 ∧
         newtonLocHessBall 1 q_clip1 2 2 = -(1 / 10 : ℝ) ∧
         newtonLocHessBall 1 q_clip2 2 2 = -(1 / 5 : ℝ) ∧
         newtonLocHessBall 1 q_clip1 2 2 ≠ newtonLocHessBall 1 q_clip2 2 2)) ∧
      (ce5ShoulderQ2 0 = 1 ∧
        (∀ y : Vec3, vecSqNorm y = 1 → ce5ShoulderQ2 y = 0) ∧
        (∀ y : Vec3, 0 < vecSqNorm y → vecSqNorm y ≤ 1 → ce5ShoulderQ2 y < ce5ShoulderQ2 0) ∧
        newtonLocHessBall 1 ce5ShoulderQ2 2 2 = -(2 / 5 : ℝ) ∧
        (let ω : Vec3 := ![0, 0, 1]
         (-2 * quadForm ω (newtonLocHessBall 1 ce5ShoulderQ2)) / ((4 / 3 : ℝ) * (1 / 2) * invW2 ω) = 6 / 5 ∧
         1 < (-2 * quadForm ω (newtonLocHessBall 1 ce5ShoulderQ2)) / ((4 / 3 : ℝ) * (1 / 2) * invW2 ω)))) ∧
    -- Part 103(b)
    ((∀ y : Vec3, 0 < vecSqNorm y →
        (Real.sqrt (vecSqNorm y)) ^ 5 • newtonQuadKernel y = (3 / (4 * Real.pi)) • quadWeight y) ∧
      (∀ (R L : ℝ) (q2 : Vec3 → ℝ), 0 < R → Continuous q2 →
        (∀ y : Vec3, |q2 y - q2 0| ≤ L * Real.sqrt (vecSqNorm y)) →
        dirichletLocHessBall R q2 - newtonLocHessBall R q2 =
          (3 / (4 * Real.pi * R ^ 5)) • quadMomentBall R q2) ∧
      (∀ (A₂ : Mat3) (R : ℝ) (k : ℕ), A₂ᵀ = A₂ → A₂.trace = 0 → 0 < R →
        let q2 : Vec3 → ℝ := fun y => (vecSqNorm y) ^ k * quadForm y A₂
        let c_k : ℝ := 1 / (2 * ((k : ℝ) + 1) * (2 * (k : ℝ) + 7))
        let p_loc : ℝ → ℝ → ℝ → ℝ := fun x y z =>
          c_k * ((x ^ 2 + y ^ 2 + z ^ 2) ^ (k + 1) - R ^ (2 * k + 2)) * quadForm ![x, y, z] A₂
        let gx : ℝ → ℝ → ℝ → ℝ := fun x y z =>
          c_k * (2 * ((k : ℝ) + 1) * x * (x ^ 2 + y ^ 2 + z ^ 2) ^ k * quadForm ![x, y, z] A₂ +
            ((x ^ 2 + y ^ 2 + z ^ 2) ^ (k + 1) - R ^ (2 * k + 2)) * (2 * (A₂ *ᵥ ![x, y, z]) 0))
        let gy : ℝ → ℝ → ℝ → ℝ := fun x y z =>
          c_k * (2 * ((k : ℝ) + 1) * y * (x ^ 2 + y ^ 2 + z ^ 2) ^ k * quadForm ![x, y, z] A₂ +
            ((x ^ 2 + y ^ 2 + z ^ 2) ^ (k + 1) - R ^ (2 * k + 2)) * (2 * (A₂ *ᵥ ![x, y, z]) 1))
        let gz : ℝ → ℝ → ℝ → ℝ := fun x y z =>
          c_k * (2 * ((k : ℝ) + 1) * z * (x ^ 2 + y ^ 2 + z ^ 2) ^ k * quadForm ![x, y, z] A₂ +
            ((x ^ 2 + y ^ 2 + z ^ 2) ^ (k + 1) - R ^ (2 * k + 2)) * (2 * (A₂ *ᵥ ![x, y, z]) 2))
        (∀ x y z : ℝ, x ^ 2 + y ^ 2 + z ^ 2 = R ^ 2 → p_loc x y z = 0) ∧
        (∀ x y z : ℝ, HasGrad3D p_loc (gx x y z) (gy x y z) (gz x y z) x y z) ∧
        (∀ x y z : ℝ, ∃ dxx dyy dzz : ℝ,
          HasDerivAt (fun s => gx s y z) dxx x ∧
          HasDerivAt (fun s => gy x s z) dyy y ∧
          HasDerivAt (fun s => gz x y s) dzz z ∧
          dxx + dyy + dzz = q2 ![x, y, z]) ∧
        dirichletLocHessBall R q2 =
          -(R ^ (2 * k + 2) / (((k : ℝ) + 1) * (2 * (k : ℝ) + 7))) • A₂) ∧
      (∀ (r L : ℝ) (q2 : Vec3 → ℝ) (Pi_tot : Mat3), 0 < r → Continuous q2 →
        (∀ y : Vec3, |q2 y - q2 0| ≤ L * Real.sqrt (vecSqNorm y)) →
        let Pi_harm_Dir : ℝ → Mat3 := fun R => Pi_tot - dirichletLocHessBall R q2
        Pi_harm_Dir r =
          annularTideOfQ2 r q2 +
          (3 / (4 * Real.pi * (2 * r) ^ 5)) • quadMomentBall (2 * r) q2 -
          (3 / (4 * Real.pi * r ^ 5)) • quadMomentBall r q2 +
          Pi_harm_Dir (2 * r)) ∧
      (∀ r : ℝ, 0 < r →
        let Pi_tot := axisymTidalMat 1
        let Pi_harm_Dir : Mat3 := Pi_tot - dirichletLocHessBall r (fun _ => 0)
        annularTideOfQ2 r (fun _ => 0) = 0 ∧
        Pi_harm_Dir = axisymTidalMat 1 ∧
        Pi_harm_Dir ≠ annularTideOfQ2 r (fun _ => 0))) ∧
    -- Part 103(c)
    ((∀ (S : Mat3) (ω : Vec3), Sᵀ = S → S.trace = 0 →
        2 * invI2 S ω ≤ (4 / 3 : ℝ) * invS2 S * invW2 ω) ∧
      (let S := axisymTidalMat 1
       let ω : Vec3 := ![0, 0, 1]
       Sᵀ = S ∧ S.trace = 0 ∧
       2 * invI2 S ω = 8 ∧ (4 / 3 : ℝ) * invS2 S * invW2 ω = 8) ∧
      (daughterBetaCrit (1 / 3) = 1 / 6 ∧
        ∀ (S P_loc0 P_harm0 : Mat3) (ω : Vec3) (ω₀ G n_ω : ℝ),
          Sᵀ = S → S.trace = 0 → 0 < ω₀ → 0 < G → 0 < n_ω →
          invW2 ω = G ^ 2 * ω₀ ^ 2 →
          let β_d := invS2 S / invW2 ω
          let Q := invQ (S + skewOfOmega ω)
          let η_harm := tidalAlignEff P_harm0 ω
          let T0 := Real.sqrt (hsNormSq P_harm0) / ω₀ ^ 2
          β_d < 1 / 2 →
          -2 * quadForm ω P_loc0 = (1 - 3 * n_ω) * ((4 / 3 : ℝ) * Q * invW2 ω) →
          Q = ((1 - 2 * β_d) / 4) * G ^ 2 * ω₀ ^ 2 ∧
          (-2 * quadForm ω P_harm0) / ((4 / 3 : ℝ) * Q * invW2 ω) = daughterChiHarm η_harm T0 β_d G ∧
          (daughterGCritNetP η_harm T0 β_d n_ω < G →
            netPressForcing S P_loc0 P_harm0 ω < 0 ∧ pressCancelRatio S P_loc0 P_harm0 ω < 1) ∧
          (β_d < daughterBetaCrit n_ω → daughterGCritW2dd η_harm T0 β_d n_ω < G →
            enstrophyAccelTotal S P_loc0 P_harm0 ω < 0)))) :=
  ⟨thm103_part_a, thm103_part_b, thm103_part_c⟩

-- ============================================================================
-- Theorem 104: Desingularized O(3) Tidal-Alignment Evolution, Self-Locking Sign
-- Law, Avoided-Crossing Override, & Co-Shrinking Reynolds Transport (Gate B)
-- ============================================================================

/-- Standard 3D Euclidean cross product `u × v` on `Vec3 = Fin 3 → ℝ`. -/
def vecCross (u v : Vec3) : Vec3 :=
  ![u 1 * v 2 - u 2 * v 1, u 2 * v 0 - u 0 * v 2, u 0 * v 1 - u 1 * v 0]

-- Helper: M / ε → +∞ as ε → 0⁺ for any M > 0
private lemma m37_tendsto_div_nhdsGT_zero {M : ℝ} (hM : 0 < M) :
    Tendsto (fun ε : ℝ => M / ε) (nhdsWithin 0 (Set.Ioi 0)) atTop := by
  rw [Filter.tendsto_atTop]
  intro b
  set δ := M / (max b 0 + 1)
  have hb1 : 0 < max b 0 + 1 := by linarith [le_max_right b 0]
  have hδ : 0 < δ := div_pos hM hb1
  filter_upwards [Ioo_mem_nhdsGT hδ] with ε hε
  have hε_pos : 0 < ε := hε.1
  rw [le_div_iff₀ hε_pos]
  have h1 : b ≤ max b 0 + 1 := by linarith [le_max_left b 0]
  have h2 : ε * (max b 0 + 1) < M := by
    have hmul := mul_lt_mul_of_pos_right hε.2 hb1
    dsimp only [δ] at hmul
    rwa [div_mul_cancel₀ _ (ne_of_gt hb1)] at hmul
  nlinarith only [h1, h2, hε_pos]

-- Full O(3) primitive invariance helpers (covering both det R = +1 and det R = -1)
private lemma m37_ortho_vecDot {R : Mat3} (hR : Rᵀ * R = 1) (u v : Vec3) :
    vecDot (R *ᵥ u) (R *ᵥ v) = vecDot u v := by
  change dotProduct (R *ᵥ u) (R *ᵥ v) = dotProduct u v
  symm
  calc dotProduct u v = dotProduct u ((Rᵀ * R) *ᵥ v) := by rw [hR, Matrix.one_mulVec]
    _ = (u ᵥ* Rᵀ) ⬝ᵥ (R *ᵥ v) := by rw [← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec]
    _ = (R *ᵥ u) ⬝ᵥ (R *ᵥ v) := by rw [Matrix.vecMul_transpose]

private lemma m37_ortho_vecSqNorm {R : Mat3} (hR : Rᵀ * R = 1) (u : Vec3) :
    vecSqNorm (R *ᵥ u) = vecSqNorm u := by
  have h := m37_ortho_vecDot hR u u
  have h1 : ∀ w : Vec3, vecSqNorm w = vecDot w w := fun w => by
    simp only [m37_vecSqNorm_expand, m37_vecDot_expand]; ring
  rw [h1, h1]; exact h

private lemma m37_ortho_mulVec_conj {R : Mat3} (hR : Rᵀ * R = 1) (A : Mat3) (u : Vec3) :
    (R * A * Rᵀ) *ᵥ (R *ᵥ u) = R *ᵥ (A *ᵥ u) := by
  rw [Matrix.mulVec_mulVec, Matrix.mul_assoc R A Rᵀ, Matrix.mul_assoc R (A * Rᵀ) R,
    Matrix.mul_assoc A Rᵀ R, hR, Matrix.mul_one, ← Matrix.mulVec_mulVec]

private lemma m37_ortho_quadForm {R : Mat3} (hR : Rᵀ * R = 1) (A : Mat3) (u : Vec3) :
    quadForm (R *ᵥ u) (R * A * Rᵀ) = quadForm u A := by
  have hq : ∀ (M : Mat3) (w : Vec3), quadForm w M = vecDot w (M *ᵥ w) := fun M w => by
    simp only [quadForm, m37_vecDot_expand, Matrix.mulVec, dotProduct, Fin.sum_univ_three]; ring
  rw [hq, hq, m37_ortho_mulVec_conj hR, m37_ortho_vecDot hR]

private lemma m37_ortho_hsInner {R : Mat3} (hR : Rᵀ * R = 1) (A B : Mat3) :
    hsInner (R * A * Rᵀ) (R * B * Rᵀ) = hsInner A B := by
  unfold hsInner
  have htr : (R * A * Rᵀ)ᵀ * (R * B * Rᵀ) = R * (Aᵀ * B) * Rᵀ := by
    rw [Matrix.transpose_mul, Matrix.transpose_mul, Matrix.transpose_transpose]
    calc R * (Aᵀ * Rᵀ) * (R * B * Rᵀ)
        = R * Aᵀ * (Rᵀ * R) * B * Rᵀ := by noncomm_ring
      _ = R * Aᵀ * 1 * B * Rᵀ := by rw [hR]
      _ = R * (Aᵀ * B) * Rᵀ := by noncomm_ring
  rw [htr, Matrix.trace_mul_cycle, hR, Matrix.one_mul]

private lemma m37_ortho_hsNormSq {R : Mat3} (hR : Rᵀ * R = 1) (A : Mat3) :
    hsNormSq (R * A * Rᵀ) = hsNormSq A :=
  m37_ortho_hsInner hR A A

-- Theorem 104(a): GS-2 Cleared-Denominator HasDerivAt Evolution, Lagrange Identity, Null Smoothness, & Full O(3) Invariance
private lemma thm104_part_a :
    -- (a1) Exact Lagrange cross-product identity for desingNLock
    ((∀ (S P : Mat3) (ω : Vec3),
        desingNLock S P ω = 2 * (-hsInner S P) * vecSqNorm (vecCross ω (P *ᵥ ω))) ∧
      -- (a2) Exact HasDerivAt of tidalMoment M_tidal = -2 ωᵀ P ω
      (∀ (P : ℝ → Mat3) (Pdot S : Mat3) (ω : ℝ → Vec3) (v_ω : Vec3) (t : ℝ),
        (P t)ᵀ = P t →
        (∀ i j : Fin 3, HasDerivAt (fun s => P s i j) (Pdot i j) t) →
        (∀ i : Fin 3, HasDerivAt (fun s => ω s i) ((S *ᵥ ω t + v_ω) i) t) →
        HasDerivAt (fun s => tidalMoment (P s) (ω s))
          (-4 * vecDot (ω t) (P t *ᵥ (S *ᵥ ω t)) - 4 * vecDot (ω t) (P t *ᵥ v_ω) -
            2 * quadForm (ω t) Pdot) t) ∧
      -- (a3) Exact GS-2 cleared-denominator HasDerivAt polynomial evolution of η_harm + divided rates
      (∀ (P : ℝ → Mat3) (Pdot S : Mat3) (ω : ℝ → Vec3) (v_ω : Vec3) (t : ℝ),
        (P t)ᵀ = P t →
        0 < invW2 (ω t) →
        0 < hsNormSq (P t) →
        (∀ i j : Fin 3, HasDerivAt (fun s => P s i j) (Pdot i j) t) →
        (∀ i : Fin 3, HasDerivAt (fun s => ω s i) ((S *ᵥ ω t + v_ω) i) t) →
        let W := invW2 (ω t)
        let NP := Real.sqrt (hsNormSq (P t))
        let denom := Real.sqrt (2 / 3 : ℝ) * W ^ 2 * NP ^ 3
        let N_tot := desingNLock S (P t) (ω t) + desingNRes S (P t) (ω t) +
          desingNVisc (P t) (ω t) v_ω + desingNTide (P t) Pdot (ω t)
        ∃ η' : ℝ,
          HasDerivAt (fun s => tidalAlignEff (P s) (ω s)) η' t ∧
          denom * η' = N_tot ∧
          η' = desingNLock S (P t) (ω t) / denom + desingNRes S (P t) (ω t) / denom +
            desingNVisc (P t) (ω t) v_ω / denom + desingNTide (P t) Pdot (ω t) / denom) ∧
      -- (a4) Smoothness at both singularities ω = 0 (reconnection nulls) & P = 0 (Mode-2 crossings)
      ((∀ (S P Pdot : Mat3) (v_ω : Vec3),
          desingNLock S P 0 = 0 ∧ desingNRes S P 0 = 0 ∧
          desingNVisc P 0 v_ω = 0 ∧ desingNTide P Pdot 0 = 0) ∧
        (∀ (S Pdot : Mat3) (ω v_ω : Vec3),
          desingNLock S 0 ω = 0 ∧ desingNRes S 0 ω = 0 ∧
          desingNVisc 0 ω v_ω = 0 ∧ desingNTide 0 Pdot ω = 0)) ∧
      -- (a5) Full O(3) invariance (Rᵀ * R = 1, det R = ±1, pseudovector sign σ² = 1)
      (∀ (R S P Pdot : Mat3) (ω v_ω : Vec3) (σ : ℝ),
        Rᵀ * R = 1 → σ ^ 2 = 1 →
        let S' := R * S * Rᵀ
        let P' := R * P * Rᵀ
        let Pdot' := R * Pdot * Rᵀ
        let ω' := σ • (R *ᵥ ω)
        let v' := σ • (R *ᵥ v_ω)
        tidalMoment P' ω' = tidalMoment P ω ∧
        tidalAlignEff P' ω' = tidalAlignEff P ω ∧
        desingNLock S' P' ω' = desingNLock S P ω ∧
        desingNRes S' P' ω' = desingNRes S P ω ∧
        desingNVisc P' ω' v' = desingNVisc P ω v_ω ∧
        desingNTide P' Pdot' ω' = desingNTide P Pdot ω)) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · -- (a1) Lagrange cross-product identity
    intro S P ω
    simp only [desingNLock, invW2, vecCross, quadForm, m37_vecSqNorm_expand, Matrix.mulVec,
      dotProduct, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
    ring
  · -- (a2) HasDerivAt of tidalMoment
    intro P Pdot S ω v_ω t hPsym hPd hωd
    obtain ⟨h10, h20, h21⟩ := m37_mat3_sym_entries hPsym
    have hterm : ∀ i j : Fin 3,
        HasDerivAt (fun s => ω s i * P s i j * ω s j)
          (((S *ᵥ ω t + v_ω) i) * P t i j * ω t j +
            ω t i * Pdot i j * ω t j +
            ω t i * P t i j * ((S *ᵥ ω t + v_ω) j)) t := fun i j => by
      refine (((hωd i).mul (hPd i j)).mul (hωd j)).congr_deriv ?_
      simp only [Pi.mul_apply]; ring
    have hq_d : HasDerivAt (fun s => quadForm (ω s) (P s))
        (2 * vecDot (ω t) (P t *ᵥ (S *ᵥ ω t)) + 2 * vecDot (ω t) (P t *ᵥ v_ω) +
          quadForm (ω t) Pdot) t := by
      have hrew : (fun s => quadForm (ω s) (P s)) = fun s =>
          ((ω s 0 * P s 0 0 * ω s 0 + ω s 0 * P s 0 1 * ω s 1 + ω s 0 * P s 0 2 * ω s 2) +
           (ω s 1 * P s 1 0 * ω s 0 + ω s 1 * P s 1 1 * ω s 1 + ω s 1 * P s 1 2 * ω s 2)) +
          (ω s 2 * P s 2 0 * ω s 0 + ω s 2 * P s 2 1 * ω s 1 + ω s 2 * P s 2 2 * ω s 2) := by
        funext s; simp only [quadForm, Fin.sum_univ_three]
      rw [hrew]
      have hrow : ∀ i : Fin 3,
          HasDerivAt (fun s => ω s i * P s i 0 * ω s 0 + ω s i * P s i 1 * ω s 1 + ω s i * P s i 2 * ω s 2)
            ((((S *ᵥ ω t + v_ω) i) * P t i 0 * ω t 0 + ω t i * Pdot i 0 * ω t 0 + ω t i * P t i 0 * ((S *ᵥ ω t + v_ω) 0)) +
             (((S *ᵥ ω t + v_ω) i) * P t i 1 * ω t 1 + ω t i * Pdot i 1 * ω t 1 + ω t i * P t i 1 * ((S *ᵥ ω t + v_ω) 1)) +
             (((S *ᵥ ω t + v_ω) i) * P t i 2 * ω t 2 + ω t i * Pdot i 2 * ω t 2 + ω t i * P t i 2 * ((S *ᵥ ω t + v_ω) 2))) t :=
        fun i => ((hterm i 0).add (hterm i 1)).add (hterm i 2)
      refine (((hrow 0).add (hrow 1)).add (hrow 2)).congr_deriv ?_
      simp only [m37_vecDot_expand, quadForm, Matrix.mulVec, dotProduct, Pi.add_apply,
        Fin.sum_univ_three, h10, h20, h21]
      ring
    have hM : (fun s => tidalMoment (P s) (ω s)) = fun s => (-2 : ℝ) * quadForm (ω s) (P s) := rfl
    rw [hM]
    refine (hq_d.const_mul (-2 : ℝ)).congr_deriv ?_; ring
  · -- (a3) GS-2 cleared-denominator HasDerivAt polynomial identity + divided rates
    intro P Pdot S ω v_ω t hPsym hW2_pos hNP2_pos hPd hωd
    dsimp only
    obtain ⟨h10, h20, h21⟩ := m37_mat3_sym_entries hPsym
    set W := invW2 (ω t)
    set NP2 := hsNormSq (P t)
    set NP := Real.sqrt NP2
    set M := quadForm (ω t) (P t)
    set c := Real.sqrt (2 / 3 : ℝ)
    set ωdot : Vec3 := S *ᵥ ω t + v_ω
    have hNP_pos : 0 < NP := Real.sqrt_pos.mpr hNP2_pos
    have hc_pos : 0 < c := Real.sqrt_pos.mpr (by norm_num)
    have hW_ne : W ≠ 0 := ne_of_gt hW2_pos
    have hNP_ne : NP ≠ 0 := ne_of_gt hNP_pos
    have hc_ne : c ≠ 0 := ne_of_gt hc_pos
    have hNPsq : NP ^ 2 = NP2 := Real.sq_sqrt (le_of_lt hNP2_pos)
    -- Derivatives of M(s), W(s), NP2(s), √(NP2(s))
    have hM_d : HasDerivAt (fun s => quadForm (ω s) (P s))
        (2 * vecDot (ω t) (P t *ᵥ ωdot) + quadForm (ω t) Pdot) t := by
      have hterm : ∀ i j : Fin 3,
          HasDerivAt (fun s => ω s i * P s i j * ω s j)
            (ωdot i * P t i j * ω t j + ω t i * Pdot i j * ω t j + ω t i * P t i j * ωdot j) t :=
        fun i j => (((hωd i).mul (hPd i j)).mul (hωd j)).congr_deriv (by simp only [Pi.mul_apply]; ring)
      have hrew : (fun s => quadForm (ω s) (P s)) = fun s =>
          ((ω s 0 * P s 0 0 * ω s 0 + ω s 0 * P s 0 1 * ω s 1 + ω s 0 * P s 0 2 * ω s 2) +
           (ω s 1 * P s 1 0 * ω s 0 + ω s 1 * P s 1 1 * ω s 1 + ω s 1 * P s 1 2 * ω s 2)) +
          (ω s 2 * P s 2 0 * ω s 0 + ω s 2 * P s 2 1 * ω s 1 + ω s 2 * P s 2 2 * ω s 2) := by
        funext s; simp only [quadForm, Fin.sum_univ_three]
      rw [hrew]
      have hrow : ∀ i : Fin 3,
          HasDerivAt (fun s => ω s i * P s i 0 * ω s 0 + ω s i * P s i 1 * ω s 1 + ω s i * P s i 2 * ω s 2)
            ((ωdot i * P t i 0 * ω t 0 + ω t i * Pdot i 0 * ω t 0 + ω t i * P t i 0 * ωdot 0) +
             (ωdot i * P t i 1 * ω t 1 + ω t i * Pdot i 1 * ω t 1 + ω t i * P t i 1 * ωdot 1) +
             (ωdot i * P t i 2 * ω t 2 + ω t i * Pdot i 2 * ω t 2 + ω t i * P t i 2 * ωdot 2)) t :=
        fun i => ((hterm i 0).add (hterm i 1)).add (hterm i 2)
      refine (((hrow 0).add (hrow 1)).add (hrow 2)).congr_deriv ?_
      simp only [m37_vecDot_expand, quadForm, Matrix.mulVec, dotProduct, Fin.sum_univ_three,
        h10, h20, h21]; ring
    have hW_d : HasDerivAt (fun s => invW2 (ω s)) (2 * vecDot (ω t) ωdot) t := by
      have hrew : (fun s => invW2 (ω s)) = fun s => ω s 0 ^ 2 + ω s 1 ^ 2 + ω s 2 ^ 2 := by
        funext s; exact m37_vecSqNorm_expand _
      rw [hrew]
      refine ((((hωd 0).pow 2).add ((hωd 1).pow 2)).add ((hωd 2).pow 2)).congr_deriv ?_
      simp only [m37_vecDot_expand, Nat.cast_ofNat, Nat.reduceSub, pow_one]; ring
    have hNP2_d : HasDerivAt (fun s => hsNormSq (P s)) (2 * hsInner (P t) Pdot) t := by
      have hrew : (fun s => hsNormSq (P s)) = fun s =>
          ((P s 0 0 ^ 2 + P s 0 1 ^ 2 + P s 0 2 ^ 2) +
           (P s 1 0 ^ 2 + P s 1 1 ^ 2 + P s 1 2 ^ 2)) +
          (P s 2 0 ^ 2 + P s 2 1 ^ 2 + P s 2 2 ^ 2) := by
        funext s; rw [m37_hsNormSq_expand]; ring
      rw [hrew]
      have hrow : ∀ i : Fin 3,
          HasDerivAt (fun s => P s i 0 ^ 2 + P s i 1 ^ 2 + P s i 2 ^ 2)
            (2 * P t i 0 * Pdot i 0 + 2 * P t i 1 * Pdot i 1 + 2 * P t i 2 * Pdot i 2) t := fun i => by
        refine ((((hPd i 0).pow 2).add ((hPd i 1).pow 2)).add ((hPd i 2).pow 2)).congr_deriv ?_
        simp only [Nat.cast_ofNat, Nat.reduceSub, pow_one]
      refine (((hrow 0).add (hrow 1)).add (hrow 2)).congr_deriv ?_
      rw [m37_hsInner_expand]; ring
    have hNP_d : HasDerivAt (fun s => Real.sqrt (hsNormSq (P s))) (hsInner (P t) Pdot / NP) t := by
      have hc := (m37_hasDerivAt_sqrt_pos hNP2_pos).comp t hNP2_d
      refine hc.congr_deriv ?_
      change 1 / (2 * NP) * (2 * hsInner (P t) Pdot) = hsInner (P t) Pdot / NP
      field_simp [hNP_ne]
    -- Smooth quotient derivative at t
    set M' := 2 * vecDot (ω t) (P t *ᵥ ωdot) + quadForm (ω t) Pdot
    set W' := 2 * vecDot (ω t) ωdot
    set den_d := c * (W' * NP + W * (hsInner (P t) Pdot / NP))
    have hden_d : HasDerivAt (fun s => c * invW2 (ω s) * Real.sqrt (hsNormSq (P s))) den_d t := by
      have h1 := (hW_d.const_mul c).mul hNP_d
      refine h1.congr_deriv ?_; dsimp only [den_d, W, NP, W']; ring
    have hden_ne : c * W * NP ≠ 0 := mul_ne_zero (mul_ne_zero hc_ne hW_ne) hNP_ne
    have hq_smooth := hM_d.neg.div hden_d hden_ne
    -- Transfer to tidalAlignEff via EventuallyEq near t
    have hev : (fun s => tidalAlignEff (P s) (ω s)) =ᶠ[nhds t]
        (fun s => -quadForm (ω s) (P s) / (c * invW2 (ω s) * Real.sqrt (hsNormSq (P s)))) := by
      filter_upwards [hW_d.continuousAt.eventually (lt_mem_nhds hW2_pos),
        hNP2_d.continuousAt.eventually (lt_mem_nhds hNP2_pos)] with s hsW hsP
      unfold tidalAlignEff
      have hcond : ¬(invW2 (ω s) = 0 ∨ Real.sqrt (hsNormSq (P s)) = 0) := by
        push Not; exact ⟨ne_of_gt hsW, ne_of_gt (Real.sqrt_pos.mpr hsP)⟩
      simp only [hcond, ↓reduceIte, c]; ring
    set η' := (-M' * (c * W * NP) - (-M) * den_d) / (c * W * NP) ^ 2
    have hη_deriv : HasDerivAt (fun s => tidalAlignEff (P s) (ω s)) η' t :=
      hq_smooth.congr_of_eventuallyEq hev
    -- Exact polynomial equality: (c * W² * NP³) * η' = N_lock + N_res + N_visc + N_tide
    have hN_sum :
        desingNLock S (P t) (ω t) + desingNRes S (P t) (ω t) +
          desingNVisc (P t) (ω t) v_ω + desingNTide (P t) Pdot (ω t) =
        -2 * NP2 * (W * vecDot (ω t) (P t *ᵥ ωdot) - M * vecDot (ω t) ωdot) -
          W * (NP2 * quadForm (ω t) Pdot - hsInner (P t) Pdot * M) := by
      have hLR : desingNLock S (P t) (ω t) + desingNRes S (P t) (ω t) =
          -2 * NP2 * (W * vecDot (P t *ᵥ ω t) (S *ᵥ ω t) - M * quadForm (ω t) S) := by
        unfold desingNLock desingNRes
        dsimp only
        have hmv : (hsNormSq (P t) • S - hsInner S (P t) • P t) *ᵥ ω t =
            hsNormSq (P t) • (S *ᵥ ω t) - hsInner S (P t) • (P t *ᵥ ω t) := by
          ext i; simp only [Matrix.mulVec, dotProduct, Matrix.sub_apply, Matrix.smul_apply,
            Pi.sub_apply, Pi.smul_apply, smul_eq_mul, Fin.sum_univ_three]; ring
        have hd : vecDot (P t *ᵥ ω t) ((hsNormSq (P t) • S - hsInner S (P t) • P t) *ᵥ ω t) =
            hsNormSq (P t) * vecDot (P t *ᵥ ω t) (S *ᵥ ω t) -
              hsInner S (P t) * vecSqNorm (P t *ᵥ ω t) := by
          rw [hmv]
          simp only [m37_vecDot_expand, m37_vecSqNorm_expand, Pi.sub_apply, Pi.smul_apply,
            smul_eq_mul]; ring
        have hq : quadForm (ω t) (hsNormSq (P t) • S - hsInner S (P t) • P t) =
            hsNormSq (P t) * quadForm (ω t) S - hsInner S (P t) * quadForm (ω t) (P t) := by
          simp only [quadForm, Matrix.sub_apply, Matrix.smul_apply, smul_eq_mul,
            Fin.sum_univ_three]; ring
        rw [hd, hq]; dsimp only [W, NP2, M]; ring
      have hNT : desingNTide (P t) Pdot (ω t) =
          -W * (NP2 * quadForm (ω t) Pdot - hsInner (P t) Pdot * M) := by
        unfold desingNTide; dsimp only
        have hq : quadForm (ω t) (hsNormSq (P t) • Pdot - hsInner (P t) Pdot • P t) =
            hsNormSq (P t) * quadForm (ω t) Pdot - hsInner (P t) Pdot * quadForm (ω t) (P t) := by
          simp only [quadForm, Matrix.sub_apply, Matrix.smul_apply, smul_eq_mul,
            Fin.sum_univ_three]; ring
        rw [hq]
      have hsym_dot : vecDot (ω t) (P t *ᵥ ωdot) =
          vecDot (P t *ᵥ ω t) (S *ᵥ ω t) + vecDot (P t *ᵥ ω t) v_ω := by
        have h1 : vecDot (ω t) (P t *ᵥ ωdot) = vecDot (P t *ᵥ ω t) ωdot :=
          m37_vecDot_mulVec_sym hPsym (ω t) ωdot
        rw [h1]
        simp only [ωdot, m37_vecDot_expand, Pi.add_apply]; ring
      have hω_dot : vecDot (ω t) ωdot = quadForm (ω t) S + vecDot (ω t) v_ω := by
        simp only [ωdot, quadForm, m37_vecDot_expand, Matrix.mulVec, dotProduct, Pi.add_apply,
          Fin.sum_univ_three]; ring
      rw [hLR, hNT, hsym_dot, hω_dot]
      unfold desingNVisc
      dsimp only [W, NP2, M]; ring
    have hcleared : (c * W ^ 2 * NP ^ 3) * η' =
        desingNLock S (P t) (ω t) + desingNRes S (P t) (ω t) +
          desingNVisc (P t) (ω t) v_ω + desingNTide (P t) Pdot (ω t) := by
      rw [hN_sum]
      dsimp only [η', den_d, M', W']
      have hNP3 : NP ^ 3 = NP * NP ^ 2 := by ring
      field_simp [hc_ne, hW_ne, hNP_ne]
      rw [hNPsq]; ring
    have hdenom_ne : c * W ^ 2 * NP ^ 3 ≠ 0 := by positivity
    refine ⟨η', hη_deriv, hcleared, ?_⟩
    rw [← add_div, ← add_div, ← add_div, ← hcleared, mul_div_cancel_left₀ _ hdenom_ne]
  · -- (a4) Smoothness at ω = 0 and P = 0
    refine ⟨?_, ?_⟩
    · intro S P Pdot v_ω
      have hW0 : invW2 (0 : Vec3) = 0 := by simp [invW2, m37_vecSqNorm_expand]
      have hq0 : ∀ M : Mat3, quadForm (0 : Vec3) M = 0 := fun M => by simp [quadForm]
      simp [desingNLock, desingNRes, desingNVisc, desingNTide, hW0, hq0]
    · intro S Pdot ω v_ω
      have hN0 : hsNormSq (0 : Mat3) = 0 := by simp [m37_hsNormSq_expand]
      have hi0 : ∀ A : Mat3, hsInner A (0 : Mat3) = 0 := fun A => by simp [m37_hsInner_expand]
      have hi0' : ∀ A : Mat3, hsInner (0 : Mat3) A = 0 := fun A => by simp [m37_hsInner_expand]
      have hq0 : quadForm ω (0 : Mat3) = 0 := by simp [quadForm]
      have hd0 : vecDot (0 : Vec3) (0 : Vec3) = 0 := by simp [m37_vecDot_expand]
      simp [desingNLock, desingNRes, desingNVisc, desingNTide, hN0, hi0, hi0', hq0, hd0]
  · -- (a5) Full O(3) invariance (det R = ±1, σ² = 1)
    intro R S P Pdot ω v_ω σ hR hσ
    dsimp only
    set S' := R * S * Rᵀ
    set P' := R * P * Rᵀ
    set Pdot' := R * Pdot * Rᵀ
    set ω' := σ • (R *ᵥ ω)
    set v' := σ • (R *ᵥ v_ω)
    have hsmul_sq : ∀ u : Vec3, vecSqNorm (σ • u) = vecSqNorm u := fun u => by
      have : vecSqNorm (σ • u) = σ ^ 2 * vecSqNorm u := by
        simp only [m37_vecSqNorm_expand, Pi.smul_apply, smul_eq_mul]; ring
      rw [this, hσ, one_mul]
    have hsmul_dot : ∀ u w : Vec3, vecDot (σ • u) (σ • w) = vecDot u w := fun u w => by
      have : vecDot (σ • u) (σ • w) = σ ^ 2 * vecDot u w := by
        simp only [m37_vecDot_expand, Pi.smul_apply, smul_eq_mul]; ring
      rw [this, hσ, one_mul]
    have hsmul_quad : ∀ (A : Mat3) (u : Vec3), quadForm (σ • u) A = quadForm u A := fun A u => by
      have : quadForm (σ • u) A = σ ^ 2 * quadForm u A := by
        simp only [quadForm, Pi.smul_apply, smul_eq_mul, Fin.sum_univ_three]; ring
      rw [this, hσ, one_mul]
    have hW_inv : invW2 ω' = invW2 ω := by
      unfold invW2; dsimp only [ω']; rw [hsmul_sq, m37_ortho_vecSqNorm hR]
    have hq_inv : ∀ A : Mat3, quadForm ω' (R * A * Rᵀ) = quadForm ω A := fun A => by
      dsimp only [ω']; rw [hsmul_quad, m37_ortho_quadForm hR]
    have hmv_inv : ∀ A : Mat3, (R * A * Rᵀ) *ᵥ ω' = σ • (R *ᵥ (A *ᵥ ω)) := fun A => by
      dsimp only [ω']; rw [Matrix.mulVec_smul, m37_ortho_mulVec_conj hR]
    have hNP2_inv : hsNormSq P' = hsNormSq P := m37_ortho_hsNormSq hR P
    have hSP_inv : hsInner S' P' = hsInner S P := m37_ortho_hsInner hR S P
    have hPP_inv : hsInner P' Pdot' = hsInner P Pdot := m37_ortho_hsInner hR P Pdot
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · unfold tidalMoment; rw [hq_inv P]
    · unfold tidalAlignEff; rw [hW_inv, hNP2_inv, hq_inv P]
    · unfold desingNLock
      rw [hSP_inv, hW_inv, hmv_inv P, hsmul_sq, m37_ortho_vecSqNorm hR, hq_inv P]
    · unfold desingNRes; dsimp only
      rw [hNP2_inv, hSP_inv, hW_inv, hq_inv P, hmv_inv P]
      have hcomb : hsNormSq P • S' - hsInner S P • P' = R * (hsNormSq P • S - hsInner S P • P) * Rᵀ := by
        dsimp only [S', P']
        rw [Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_smul, Matrix.smul_mul,
          Matrix.mul_smul, Matrix.smul_mul]
      rw [hcomb, hmv_inv, hsmul_dot, m37_ortho_vecDot hR, hq_inv]
    · unfold desingNVisc
      rw [hNP2_inv, hW_inv, hmv_inv P, hq_inv P]
      dsimp only [ω', v']
      rw [hsmul_dot, m37_ortho_vecDot hR, hsmul_dot, m37_ortho_vecDot hR]
    · unfold desingNTide; dsimp only
      rw [hNP2_inv, hPP_inv, hW_inv]
      have hcomb : hsNormSq P • Pdot' - hsInner P Pdot • P' =
          R * (hsNormSq P • Pdot - hsInner P Pdot • P) * Rᵀ := by
        dsimp only [P', Pdot']
        rw [Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_smul, Matrix.smul_mul,
          Matrix.mul_smul, Matrix.smul_mul]
      rw [hcomb, hq_inv]

-- Theorem 104(b): Self-Locking Sign Law, Uniaxial Reduction, S_res Counter-Witness, & Avoided-Crossing O(1/ε) Override
private lemma thm104_part_b :
    -- (b1) Unconditional self-locking sign theorem (zero divisions!)
    ((∀ (S P : Mat3) (ω : Vec3), 0 ≤ -hsInner S P → 0 ≤ desingNLock S P ω) ∧
      -- (b2) Exact uniaxial reduction: ℛ_lock = 9 α a c (1 - c)
      (∀ (a α : ℝ) (ω : Vec3), 0 < a → 0 < invW2 ω →
        let P := a • Matrix.diagonal ![1, 1, -2]
        let S := (-α) • P
        let c := ω 2 ^ 2 / invW2 ω
        desingNLock S P ω /
          (Real.sqrt (2 / 3 : ℝ) * (invW2 ω) ^ 2 * (Real.sqrt (hsNormSq P)) ^ 3) =
          9 * α * a * c * (1 - c)) ∧
      -- (b3) Pure-integer S_res counter-witness: -tr(SP) = 6 > 0, N_lock = 432 > 0, yet N_lock + N_res = -216 < 0
      (let P : Mat3 := Matrix.diagonal ![1, 1, -2]
       let S : Mat3 := Matrix.of ![![-1, 0, -3], ![0, -1, 0], ![-3, 0, 2]]
       let ω : Vec3 := ![2, 0, 1]
       Pᵀ = P ∧ P.trace = 0 ∧ Sᵀ = S ∧ S.trace = 0 ∧
       -hsInner S P = 6 ∧ desingNLock S P ω = 432 ∧
       desingNRes S P ω = -648 ∧ desingNLock S P ω + desingNRes S P ω = -216) ∧
      -- (b4) Avoided-crossing O(1/ε) tide divergence vs uniformly bounded O(‖S‖_F) strain rate
      (∀ (S P₀ Pdot : Mat3) (ω : Vec3),
        P₀ᵀ = P₀ → hsNormSq P₀ = 1 → hsInner P₀ Pdot = 0 →
        vecSqNorm ω = 1 → 0 < -quadForm ω Pdot →
        let Rtide : ℝ → ℝ := fun ε =>
          desingNTide (ε • P₀) Pdot ω /
            (Real.sqrt (2 / 3 : ℝ) * (invW2 ω) ^ 2 * (Real.sqrt (hsNormSq (ε • P₀))) ^ 3)
        let Rstrain : ℝ → ℝ := fun ε =>
          (desingNLock S (ε • P₀) ω + desingNRes S (ε • P₀) ω) /
            (Real.sqrt (2 / 3 : ℝ) * (invW2 ω) ^ 2 * (Real.sqrt (hsNormSq (ε • P₀))) ^ 3)
        (∀ ε : ℝ, 0 < ε → Rtide ε = (-quadForm ω Pdot) / (Real.sqrt (2 / 3 : ℝ) * ε)) ∧
        Tendsto Rtide (nhdsWithin 0 (Set.Ioi 0)) atTop ∧
        (∀ ε : ℝ, 0 < ε → |Rstrain ε| ≤ 2 * Real.sqrt (3 / 2 : ℝ) * Real.sqrt (hsNormSq S)))) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · -- (b1) Unconditional sign theorem
    intro S P ω hSP
    rw [thm104_part_a.1 S P ω]
    have hcr : 0 ≤ vecSqNorm (vecCross ω (P *ᵥ ω)) := by rw [m37_vecSqNorm_expand]; positivity
    positivity
  · -- (b2) Exact uniaxial reduction
    intro a α ω ha hW2
    dsimp only
    set P : Mat3 := a • Matrix.diagonal ![1, 1, -2]
    set S : Mat3 := (-α) • P
    have hW_ne : invW2 ω ≠ 0 := ne_of_gt hW2
    have ha_ne : a ≠ 0 := ne_of_gt ha
    have hNP2 : hsNormSq P = 6 * a ^ 2 := by
      simp only [P, m37_hsNormSq_expand, Matrix.smul_apply, Matrix.diagonal, Matrix.of_apply,
        smul_eq_mul, Fin.isValue, Fin.reduceEq, ↓reduceIte, Matrix.cons_val_zero,
        Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]; ring
    have hNP : Real.sqrt (hsNormSq P) = Real.sqrt 6 * a := by
      rw [hNP2, Real.sqrt_mul (by norm_num), Real.sqrt_sq (le_of_lt ha)]
    have hden_eq : Real.sqrt (2 / 3 : ℝ) * (Real.sqrt (hsNormSq P)) ^ 3 = 12 * a ^ 3 := by
      rw [hNP]
      have hsq : Real.sqrt (2 / 3 : ℝ) * Real.sqrt 6 = 2 := by
        rw [← Real.sqrt_mul (by norm_num), show (2 / 3 : ℝ) * 6 = 2 ^ 2 by norm_num,
          Real.sqrt_sq (by norm_num)]
      have hs6 : Real.sqrt 6 ^ 2 = 6 := Real.sq_sqrt (by norm_num)
      calc Real.sqrt (2 / 3 : ℝ) * (Real.sqrt 6 * a) ^ 3
          = (Real.sqrt (2 / 3 : ℝ) * Real.sqrt 6) * (Real.sqrt 6 ^ 2) * a ^ 3 := by ring
        _ = 2 * 6 * a ^ 3 := by rw [hsq, hs6]
        _ = 12 * a ^ 3 := by ring
    have hNlock : desingNLock S P ω = 108 * α * a ^ 4 * ω 2 ^ 2 * (invW2 ω - ω 2 ^ 2) := by
      simp only [desingNLock, S, P, invW2, m37_hsInner_expand, m37_vecSqNorm_expand, quadForm,
        Matrix.smul_apply, Matrix.diagonal, Matrix.of_apply, Matrix.mulVec, dotProduct,
        smul_eq_mul, Fin.sum_univ_three, Fin.isValue, Fin.reduceEq, ↓reduceIte,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
        Matrix.tail_cons]
      ring
    have hden_tot : Real.sqrt (2 / 3 : ℝ) * (invW2 ω) ^ 2 * (Real.sqrt (hsNormSq P)) ^ 3 =
        12 * a ^ 3 * (invW2 ω) ^ 2 := by
      calc Real.sqrt (2 / 3 : ℝ) * (invW2 ω) ^ 2 * (Real.sqrt (hsNormSq P)) ^ 3
          = (Real.sqrt (2 / 3 : ℝ) * (Real.sqrt (hsNormSq P)) ^ 3) * (invW2 ω) ^ 2 := by ring
        _ = 12 * a ^ 3 * (invW2 ω) ^ 2 := by rw [hden_eq]
    rw [hNlock, hden_tot]
    field_simp [ha_ne, hW_ne]; ring
  · -- (b3) Pure-integer S_res counter-witness
    dsimp only
    set P : Mat3 := Matrix.diagonal ![1, 1, -2]
    set S : Mat3 := Matrix.of ![![-1, 0, -3], ![0, -1, 0], ![-3, 0, 2]]
    set ω : Vec3 := ![2, 0, 1]
    have hW : invW2 ω = 5 := by simp [invW2, ω, m37_vecSqNorm_expand]; norm_num
    have hNP2 : hsNormSq P = 6 := by simp [P, m37_hsNormSq_expand, Matrix.diagonal]; norm_num
    have hSP : hsInner S P = -6 := by simp [S, P, m37_hsInner_expand, Matrix.diagonal]; norm_num
    have hPω : P *ᵥ ω = ![2, 0, -2] := by
      ext i; fin_cases i <;> simp [P, ω, Matrix.mulVec_diagonal]
    have hqP : quadForm ω P = 2 := by
      simp [P, ω, quadForm, Matrix.diagonal, Fin.sum_univ_three]; norm_num
    have hPω_sq : vecSqNorm (P *ᵥ ω) = 8 := by rw [hPω]; simp [m37_vecSqNorm_expand]; norm_num
    have hSres_eq : (hsNormSq P • S - hsInner S P • P) =
        Matrix.of ![![0, 0, -18], ![0, 0, 0], ![-18, 0, 0]] := by
      rw [hNP2, hSP]
      ext i j; fin_cases i <;> fin_cases j <;> simp [S, P, Matrix.diagonal] <;> norm_num
    have hSres_ω : (hsNormSq P • S - hsInner S P • P) *ᵥ ω = ![-18, 0, -36] := by
      rw [hSres_eq]
      ext i; (fin_cases i <;> simp [ω, Matrix.mulVec, dotProduct, Fin.sum_univ_three]); norm_num
    have hdot_PS : vecDot (P *ᵥ ω) ((hsNormSq P • S - hsInner S P • P) *ᵥ ω) = 36 := by
      rw [hPω, hSres_ω]; simp [m37_vecDot_expand]; norm_num
    have hq_Sres : quadForm ω (hsNormSq P • S - hsInner S P • P) = -72 := by
      rw [hSres_eq]; simp [ω, quadForm, Fin.sum_univ_three]; norm_num
    have hNlock : desingNLock S P ω = 432 := by
      unfold desingNLock; rw [hSP, hW, hPω_sq, hqP]; norm_num
    have hNres : desingNRes S P ω = -648 := by
      unfold desingNRes; dsimp only; rw [hW, hdot_PS, hqP, hq_Sres]; norm_num
    refine ⟨?_, ?_, ?_, ?_, ?_, hNlock, hNres, by rw [hNlock, hNres]; norm_num⟩
    · ext i j; fin_cases i <;> fin_cases j <;> simp [P, Matrix.diagonal]
    · simp [P, m37_trace_expand, Matrix.diagonal]; norm_num
    · ext i j; fin_cases i <;> fin_cases j <;> simp [S]
    · simp [S, Matrix.trace, Matrix.diag, Fin.sum_univ_three]; norm_num
    · rw [hSP]; norm_num
  · -- (b4) Avoided-crossing O(1/ε) tide divergence vs uniform strain bound
    intro S P₀ Pdot ω hP₀sym hP₀n hP₀perp hω1 hneg
    dsimp only
    have hW1 : invW2 ω = 1 := hω1
    have hNPε : ∀ ε : ℝ, 0 < ε → hsNormSq (ε • P₀) = ε ^ 2 ∧ Real.sqrt (hsNormSq (ε • P₀)) = ε := by
      intro ε hε
      have h1 : hsNormSq (ε • P₀) = ε ^ 2 * hsNormSq P₀ := by
        simp only [m37_hsNormSq_expand, Matrix.smul_apply, smul_eq_mul]; ring
      rw [hP₀n, mul_one] at h1
      exact ⟨h1, by rw [h1, Real.sqrt_sq (le_of_lt hε)]⟩
    have hRtide : ∀ ε : ℝ, 0 < ε →
        desingNTide (ε • P₀) Pdot ω /
          (Real.sqrt (2 / 3 : ℝ) * (invW2 ω) ^ 2 * (Real.sqrt (hsNormSq (ε • P₀))) ^ 3) =
        (-quadForm ω Pdot) / (Real.sqrt (2 / 3 : ℝ) * ε) := by
      intro ε hε
      obtain ⟨h1, h2⟩ := hNPε ε hε
      have hi0 : hsInner (ε • P₀) Pdot = 0 := by
        have : hsInner (ε • P₀) Pdot = ε * hsInner P₀ Pdot := by
          simp only [m37_hsInner_expand, Matrix.smul_apply, smul_eq_mul]; ring
        rw [this, hP₀perp, mul_zero]
      have hNT : desingNTide (ε • P₀) Pdot ω = ε ^ 2 * (-quadForm ω Pdot) := by
        unfold desingNTide; dsimp only
        rw [h1, hi0, zero_smul, sub_zero, hW1]
        have : quadForm ω (ε ^ 2 • Pdot) = ε ^ 2 * quadForm ω Pdot := by
          simp only [quadForm, Matrix.smul_apply, smul_eq_mul, Fin.sum_univ_three]; ring
        rw [this]; ring
      rw [hNT, hW1, h2]
      have hε_ne : ε ≠ 0 := ne_of_gt hε
      have hc_ne : Real.sqrt (2 / 3 : ℝ) ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr (by norm_num))
      field_simp [hε_ne, hc_ne]
    refine ⟨hRtide, ?_, ?_⟩
    · have hM_pos : 0 < (-quadForm ω Pdot) / Real.sqrt (2 / 3 : ℝ) :=
        div_pos hneg (Real.sqrt_pos.mpr (by norm_num))
      refine (m37_tendsto_div_nhdsGT_zero hM_pos).congr' ?_
      filter_upwards [self_mem_nhdsWithin] with ε hε
      rw [hRtide ε hε, div_div]
    · intro ε hε
      obtain ⟨h1, h2⟩ := hNPε ε hε
      have hε_ne : ε ≠ 0 := ne_of_gt hε
      have hc_ne : Real.sqrt (2 / 3 : ℝ) ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr (by norm_num))
      have hLR : desingNLock S (ε • P₀) ω + desingNRes S (ε • P₀) ω =
          -2 * ε ^ 3 * vecDot (P₀ *ᵥ ω - (quadForm ω P₀) • ω) (S *ᵥ ω) := by
        unfold desingNLock desingNRes; dsimp only
        have hmv : (hsNormSq (ε • P₀) • S - hsInner S (ε • P₀) • (ε • P₀)) *ᵥ ω =
            hsNormSq (ε • P₀) • (S *ᵥ ω) - hsInner S (ε • P₀) • ((ε • P₀) *ᵥ ω) := by
          ext i; simp only [Matrix.mulVec, dotProduct, Matrix.sub_apply, Matrix.smul_apply,
            Pi.sub_apply, Pi.smul_apply, smul_eq_mul, Fin.sum_univ_three]; ring
        have hd : vecDot ((ε • P₀) *ᵥ ω) ((hsNormSq (ε • P₀) • S - hsInner S (ε • P₀) • (ε • P₀)) *ᵥ ω) =
            hsNormSq (ε • P₀) * vecDot ((ε • P₀) *ᵥ ω) (S *ᵥ ω) -
              hsInner S (ε • P₀) * vecSqNorm ((ε • P₀) *ᵥ ω) := by
          rw [hmv]
          simp only [m37_vecDot_expand, m37_vecSqNorm_expand, Pi.sub_apply, Pi.smul_apply,
            smul_eq_mul]; ring
        have hq : quadForm ω (hsNormSq (ε • P₀) • S - hsInner S (ε • P₀) • (ε • P₀)) =
            hsNormSq (ε • P₀) * quadForm ω S - hsInner S (ε • P₀) * quadForm ω (ε • P₀) := by
          simp only [quadForm, Matrix.sub_apply, Matrix.smul_apply, smul_eq_mul,
            Fin.sum_univ_three]; ring
        rw [hd, hq, h1, hW1]
        have hmvP : (ε • P₀) *ᵥ ω = ε • (P₀ *ᵥ ω) := by
          ext i; simp only [Matrix.mulVec, dotProduct, Matrix.smul_apply, Pi.smul_apply,
            smul_eq_mul, Fin.sum_univ_three]; ring
        have hqP : quadForm ω (ε • P₀) = ε * quadForm ω P₀ := by
          simp only [quadForm, Matrix.smul_apply, smul_eq_mul, Fin.sum_univ_three]; ring
        rw [hmvP, hqP]
        have hdot_exp : vecDot (P₀ *ᵥ ω - quadForm ω P₀ • ω) (S *ᵥ ω) =
            vecDot (P₀ *ᵥ ω) (S *ᵥ ω) - quadForm ω P₀ * quadForm ω S := by
          simp only [m37_vecDot_expand, quadForm, Matrix.mulVec, dotProduct, Pi.sub_apply,
            Pi.smul_apply, smul_eq_mul, Fin.sum_univ_three]; ring
        have hd_sc : vecDot (ε • (P₀ *ᵥ ω)) (S *ᵥ ω) = ε * vecDot (P₀ *ᵥ ω) (S *ᵥ ω) := by
          simp only [m37_vecDot_expand, Pi.smul_apply, smul_eq_mul]; ring
        rw [hdot_exp, hd_sc]; ring
      rw [hLR, hW1, h2]
      have hsimp : (-2 * ε ^ 3 * vecDot (P₀ *ᵥ ω - quadForm ω P₀ • ω) (S *ᵥ ω)) /
          (Real.sqrt (2 / 3 : ℝ) * 1 ^ 2 * ε ^ 3) =
          -(2 / Real.sqrt (2 / 3 : ℝ)) * vecDot (P₀ *ᵥ ω - quadForm ω P₀ • ω) (S *ᵥ ω) := by
        field_simp [hε_ne, hc_ne]
      rw [hsimp, abs_mul, abs_neg, abs_of_pos (div_pos two_pos (Real.sqrt_pos.mpr (by norm_num)))]
      have hcoeff : 2 / Real.sqrt (2 / 3 : ℝ) = 2 * Real.sqrt (3 / 2 : ℝ) := by
        have hsq : (2 / Real.sqrt (2 / 3 : ℝ)) ^ 2 = (2 * Real.sqrt (3 / 2 : ℝ)) ^ 2 := by
          rw [div_pow, mul_pow, Real.sq_sqrt (by norm_num), Real.sq_sqrt (by norm_num)]; norm_num
        nlinarith [div_nonneg (by norm_num : (0 : ℝ) ≤ 2) (Real.sqrt_nonneg (2 / 3 : ℝ)),
          Real.sqrt_nonneg (3 / 2 : ℝ), hsq]
      rw [hcoeff]
      have hmat_le : ∀ A : Mat3, vecSqNorm (A *ᵥ ω) ≤ hsNormSq A := fun A => by
        have hrow : ∀ i : Fin 3, (A *ᵥ ω) i ^ 2 ≤ (A i 0 ^ 2 + A i 1 ^ 2 + A i 2 ^ 2) * vecSqNorm ω := fun i => by
          have hcs := m37_vecDot_sq_le ![A i 0, A i 1, A i 2] ω
          simpa only [Matrix.mulVec, dotProduct, m37_vecDot_expand, m37_vecSqNorm_expand,
            Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
            Matrix.head_cons, Matrix.tail_cons] using hcs
        have h0 := hrow 0; have h1' := hrow 1; have h2' := hrow 2
        rw [hω1, mul_one] at h0 h1' h2'
        rw [m37_vecSqNorm_expand, m37_hsNormSq_expand]
        linarith only [h0, h1', h2']
      have hperp_le : vecSqNorm (P₀ *ᵥ ω - quadForm ω P₀ • ω) ≤ 1 := by
        have h1' : vecSqNorm (P₀ *ᵥ ω - quadForm ω P₀ • ω) =
            vecSqNorm (P₀ *ᵥ ω) - (quadForm ω P₀) ^ 2 := by
          have hdot : vecDot (P₀ *ᵥ ω) ω = quadForm ω P₀ := by
            simp only [m37_vecDot_expand, quadForm, Matrix.mulVec, dotProduct, Fin.sum_univ_three]; ring
          have hex : vecSqNorm (P₀ *ᵥ ω - quadForm ω P₀ • ω) =
              vecSqNorm (P₀ *ᵥ ω) - 2 * quadForm ω P₀ * vecDot (P₀ *ᵥ ω) ω +
                (quadForm ω P₀) ^ 2 * vecSqNorm ω := by
            simp only [m37_vecSqNorm_expand, m37_vecDot_expand, Pi.sub_apply, Pi.smul_apply,
              smul_eq_mul]; ring
          rw [hex, hdot, hω1]; ring
        have h2' := hmat_le P₀
        rw [hP₀n] at h2'
        nlinarith only [h1', h2', sq_nonneg (quadForm ω P₀)]
      have hdot_le : |vecDot (P₀ *ᵥ ω - quadForm ω P₀ • ω) (S *ᵥ ω)| ≤ Real.sqrt (hsNormSq S) := by
        have hcs := m37_vecDot_sq_le (P₀ *ᵥ ω - quadForm ω P₀ • ω) (S *ᵥ ω)
        have hS_le := hmat_le S
        have hS_nn : 0 ≤ hsNormSq S := hsNormSq_nonneg S
        have hnn1 : 0 ≤ vecSqNorm (S *ᵥ ω) := by rw [m37_vecSqNorm_expand]; positivity
        have hsq_le : vecDot (P₀ *ᵥ ω - quadForm ω P₀ • ω) (S *ᵥ ω) ^ 2 ≤ hsNormSq S := by
          nlinarith only [hcs, hperp_le, hS_le, hnn1]
        have habs : |vecDot (P₀ *ᵥ ω - quadForm ω P₀ • ω) (S *ᵥ ω)| ^ 2 ≤ (Real.sqrt (hsNormSq S)) ^ 2 := by
          rw [sq_abs, Real.sq_sqrt hS_nn]; exact hsq_le
        nlinarith only [habs, abs_nonneg (vecDot (P₀ *ᵥ ω - quadForm ω P₀ • ω) (S *ᵥ ω)),
          Real.sqrt_nonneg (hsNormSq S)]
      exact mul_le_mul_of_nonneg_left hdot_le (by positivity)

-- Helper: rescaled co-shrinking annulus integral identity (ρ = r * s on [1, 2])
private lemma m37_shellInt3D_rescale {r : ℝ} (hr : 0 < r) (q2 : Vec3 → ℝ) (a b : Fin 3) :
    shellInt3D r (2 * r) (fun y => newtonQuadKernel y a b * q2 y) =
    ∫ s in (1 : ℝ)..2, ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
      (1 / max 1 s) * ((3 / (4 * Real.pi)) * quadWeight (sphUnitVec μ φ) a b) *
        q2 ((r * s) • sphUnitVec μ φ) := by
  unfold shellInt3D
  have hchg := intervalIntegral.integral_comp_mul_left
    (a := (1 : ℝ)) (b := 2) (c := r)
    (f := fun ρ => ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
      ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) a b * q2 (sphPoint ρ μ φ))) (ne_of_gt hr)
  rw [mul_one, smul_eq_mul] at hchg
  have hr_ne : r ≠ 0 := ne_of_gt hr
  have hchg' :
      (∫ ρ in r..(2 * r), ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
        ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) a b * q2 (sphPoint ρ μ φ))) =
      ∫ s in (1 : ℝ)..2, r * ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
        (r * s) ^ 2 * (newtonQuadKernel (sphPoint (r * s) μ φ) a b * q2 (sphPoint (r * s) μ φ)) := by
    rw [intervalIntegral.integral_const_mul, show (2 * r : ℝ) = r * 2 by ring, hchg]
    field_simp [hr_ne]
  rw [hchg']
  refine intervalIntegral.integral_congr fun s hs => ?_
  have hs1 : 1 ≤ s := (Set.uIcc_of_le (by norm_num : (1 : ℝ) ≤ 2) ▸ hs).1
  have hs_pos : 0 < s := by linarith only [hs1]
  have hrs_pos : 0 < r * s := mul_pos hr hs_pos
  have hrs_ne : r * s ≠ 0 := ne_of_gt hrs_pos
  have hpi_ne : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
  rw [← intervalIntegral.integral_const_mul]
  refine intervalIntegral.integral_congr fun μ hμ => ?_
  rw [← intervalIntegral.integral_const_mul]
  refine intervalIntegral.integral_congr fun φ _ => ?_
  have hsq := m37_sphPoint_sqNorm (r * s) hμ φ
  have hcoord : ∀ k : Fin 3, sphPoint (r * s) μ φ k = (r * s) * sphUnitVec μ φ k := fun k => by
    fin_cases k <;> simp [sphPoint, sphUnitVec] <;> ring
  rw [m37_sphPoint_eq_smul, max_eq_right hs1]
  have hsq_sm : vecSqNorm ((r * s) • sphUnitVec μ φ) = (r * s) ^ 2 := by
    rw [← m37_sphPoint_eq_smul]; exact hsq
  simp only [newtonQuadKernel, quadWeight, Matrix.of_apply, Pi.smul_apply, smul_eq_mul,
    hsq_sm, Real.sqrt_sq (le_of_lt hrs_pos), m37_sphUnitVec_sqNorm hμ φ]
  field_simp [hr_ne, ne_of_gt hs_pos, hpi_ne]

-- Theorem 104(c): Co-Shrinking Reynolds Transport dT_{A₀}/dt, Thm 97(c) Algebraic Coupling, Galilean Frame, & argmax Obstruction
-- Theorem 104(c1): Exact Module 36 Thm 97(c) algebraic bridge into Gate B
private lemma thm104_part_c1 :
    (∀ (S P_loc0 P_harm0 V_visc : Mat3) (ω : Vec3) (p_iso : ℝ),
        Sᵀ = S → S.trace = 0 → P_loc0ᵀ = P_loc0 → P_harm0ᵀ = P_harm0 →
        let A := S + skewOfOmega ω
        let P_tot := P_loc0 + P_harm0 + p_iso • (1 : Mat3);
        -6 * invR A = 2 * invS3 S + (3 / 2 : ℝ) * invI1 S ω ∧
        -2 * (A * (-(A * A) - P_tot + V_visc)).trace =
          2 * invS3 S + (3 / 2 : ℝ) * invI1 S ω +
            2 * hsInner S (P_loc0 + P_harm0) - 2 * (A * V_visc).trace) := by
  intro S P_loc0 P_harm0 V_visc ω p_iso hSsym hStr hPlsym hPhsym
  dsimp only
  obtain ⟨hS10, hS20, hS21⟩ := m37_mat3_sym_entries hSsym
  obtain ⟨hPl10, hPl20, hPl21⟩ := m37_mat3_sym_entries hPlsym
  obtain ⟨hPh10, hPh20, hPh21⟩ := m37_mat3_sym_entries hPhsym
  have htrS : S 0 0 + S 1 1 + S 2 2 = 0 := by simpa [m37_trace_expand] using hStr
  have hR_id : -6 * invR (S + skewOfOmega ω) = 2 * invS3 S + (3 / 2 : ℝ) * invI1 S ω := by
    simp only [invR, invS3, invI1, quadForm, skewOfOmega, Matrix.trace, Matrix.diag,
      Matrix.mul_apply, Matrix.add_apply, Matrix.of_apply, Fin.sum_univ_three,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
      Matrix.tail_cons, hS10, hS20, hS21]
    linear_combination (-(3 / 2 : ℝ) * (ω 0 ^ 2 + ω 1 ^ 2 + ω 2 ^ 2)) * htrS
  refine ⟨hR_id, ?_⟩
  have hA_cub : -2 * ((S + skewOfOmega ω) * (-((S + skewOfOmega ω) * (S + skewOfOmega ω)))).trace =
      -6 * invR (S + skewOfOmega ω) := by
    unfold invR
    rw [Matrix.mul_neg, Matrix.trace_neg, Matrix.mul_assoc]; ring
  have hA_P : 2 * ((S + skewOfOmega ω) * (P_loc0 + P_harm0 + p_iso • (1 : Mat3))).trace =
      2 * hsInner S (P_loc0 + P_harm0) := by
    simp only [m37_hsInner_expand, skewOfOmega, Matrix.trace, Matrix.diag, Matrix.mul_apply,
      Matrix.add_apply, Matrix.smul_apply, Matrix.one_apply, Matrix.of_apply, smul_eq_mul,
      Fin.sum_univ_three, Fin.isValue, Fin.reduceEq, ↓reduceIte, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons,
      hS10, hS20, hS21, hPl10, hPl20, hPl21, hPh10, hPh20, hPh21]
    linear_combination (2 * p_iso) * htrS
  have hsplit :
      -2 * ((S + skewOfOmega ω) *
        (-((S + skewOfOmega ω) * (S + skewOfOmega ω)) -
          (P_loc0 + P_harm0 + p_iso • (1 : Mat3)) + V_visc)).trace =
      -2 * ((S + skewOfOmega ω) * (-((S + skewOfOmega ω) * (S + skewOfOmega ω)))).trace +
      2 * ((S + skewOfOmega ω) * (P_loc0 + P_harm0 + p_iso • (1 : Mat3))).trace -
      2 * ((S + skewOfOmega ω) * V_visc).trace := by
    rw [Matrix.mul_add, Matrix.mul_sub, Matrix.trace_add, Matrix.trace_sub]; ring
  rw [hsplit, hA_cub, hR_id, hA_P]

-- Helper: differentiate a continuous parametric triple integral over [1,2] × [-1,1] × [0,2π]
private lemma m37_reynolds_triple_deriv (G G' : ℝ → ℝ → ℝ → ℝ → ℝ) (t : ℝ)
    (hG_cont : Continuous (fun p : ((ℝ × ℝ) × ℝ) × ℝ => G p.1.1.1 p.1.1.2 p.1.2 p.2))
    (hG'_cont : Continuous (fun p : ((ℝ × ℝ) × ℝ) × ℝ => G' p.1.1.1 p.1.1.2 p.1.2 p.2))
    (hdiff : ∀ τ s μ φ : ℝ, HasDerivAt (fun u => G u s μ φ) (G' τ s μ φ) τ) :
    HasDerivAt
      (fun u => ∫ s in (1 : ℝ)..2, ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), G u s μ φ)
      (∫ s in (1 : ℝ)..2, ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), G' t s μ φ) t := by
  have hd_φ : ∀ τ s μ : ℝ,
      HasDerivAt (fun u => ∫ φ in (0 : ℝ)..(2 * Real.pi), G u s μ φ)
        (∫ φ in (0 : ℝ)..(2 * Real.pi), G' τ s μ φ) τ := fun τ s μ =>
    m37_hasDerivAt_intervalIntegral (le_of_lt Real.two_pi_pos)
      (fun u => hG_cont.comp (((continuous_const.prodMk continuous_const).prodMk continuous_const).prodMk continuous_id))
      (hG'_cont.comp (((continuous_fst.prodMk continuous_const).prodMk continuous_const).prodMk continuous_snd))
      (fun u φ => hdiff u s μ φ)
  have hIφ_all : Continuous (fun p : (ℝ × ℝ) × ℝ => ∫ φ in (0 : ℝ)..(2 * Real.pi), G p.1.1 p.1.2 p.2 φ) :=
    intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
      (show Continuous (Function.uncurry fun (p : (ℝ × ℝ) × ℝ) (φ : ℝ) => G p.1.1 p.1.2 p.2 φ) from hG_cont)
      0 (2 * Real.pi)
  have hIφ'_cont : Continuous (fun p : (ℝ × ℝ) × ℝ => ∫ φ in (0 : ℝ)..(2 * Real.pi), G' p.1.1 p.1.2 p.2 φ) :=
    intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
      (show Continuous (Function.uncurry fun (p : (ℝ × ℝ) × ℝ) (φ : ℝ) => G' p.1.1 p.1.2 p.2 φ) from hG'_cont)
      0 (2 * Real.pi)
  have hd_μ : ∀ τ s : ℝ,
      HasDerivAt (fun u => ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), G u s μ φ)
        (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), G' τ s μ φ) τ := fun τ s =>
    m37_hasDerivAt_intervalIntegral (by norm_num : (-1 : ℝ) ≤ 1)
      (fun u => hIφ_all.comp ((continuous_const.prodMk continuous_const).prodMk continuous_id))
      (hIφ'_cont.comp ((continuous_fst.prodMk continuous_const).prodMk continuous_snd))
      (fun u μ => hd_φ u s μ)
  have hIμ_all : Continuous (fun p : ℝ × ℝ => ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), G p.1 p.2 μ φ) :=
    intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
      (show Continuous (Function.uncurry fun (p : ℝ × ℝ) (μ : ℝ) =>
        ∫ φ in (0 : ℝ)..(2 * Real.pi), G p.1 p.2 μ φ) from hIφ_all) (-1) 1
  have hIμ'_cont : Continuous (fun p : ℝ × ℝ =>
      ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), G' p.1 p.2 μ φ) :=
    intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
      (show Continuous (Function.uncurry fun (p : ℝ × ℝ) (μ : ℝ) =>
        ∫ φ in (0 : ℝ)..(2 * Real.pi), G' p.1 p.2 μ φ) from hIφ'_cont) (-1) 1
  exact m37_hasDerivAt_intervalIntegral (by norm_num : (1 : ℝ) ≤ 2)
    (fun u => hIμ_all.comp (continuous_const.prodMk continuous_id)) hIμ'_cont (fun u s => hd_μ u s)

-- Helper: split a continuous triple integral over [1,2] × [-1,1] × [0,2π] into a sum
private lemma m37_reynolds_triple_add (F G1 G2 : ℝ → ℝ → ℝ → ℝ)
    (hG1_cont : Continuous (fun p : (ℝ × ℝ) × ℝ => G1 p.1.1 p.1.2 p.2))
    (hG2_cont : Continuous (fun p : (ℝ × ℝ) × ℝ => G2 p.1.1 p.1.2 p.2))
    (hsplit : ∀ s ∈ Set.uIcc (1 : ℝ) 2, ∀ μ φ : ℝ, F s μ φ = G1 s μ φ + G2 s μ φ) :
    (∫ s in (1 : ℝ)..2, ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), F s μ φ) =
    (∫ s in (1 : ℝ)..2, ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), G1 s μ φ) +
    (∫ s in (1 : ℝ)..2, ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), G2 s μ φ) := by
  have hIφ1 : Continuous (fun p : ℝ × ℝ => ∫ φ in (0 : ℝ)..(2 * Real.pi), G1 p.1 p.2 φ) :=
    intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
      (show Continuous (Function.uncurry fun (p : ℝ × ℝ) (φ : ℝ) => G1 p.1 p.2 φ) from hG1_cont)
      0 (2 * Real.pi)
  have hIφ2 : Continuous (fun p : ℝ × ℝ => ∫ φ in (0 : ℝ)..(2 * Real.pi), G2 p.1 p.2 φ) :=
    intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
      (show Continuous (Function.uncurry fun (p : ℝ × ℝ) (φ : ℝ) => G2 p.1 p.2 φ) from hG2_cont)
      0 (2 * Real.pi)
  have hI1 : Continuous (fun s => ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), G1 s μ φ) :=
    intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
      (show Continuous (Function.uncurry fun s μ : ℝ => ∫ φ in (0 : ℝ)..(2 * Real.pi), G1 s μ φ) from hIφ1) (-1) 1
  have hI2 : Continuous (fun s => ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), G2 s μ φ) :=
    intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
      (show Continuous (Function.uncurry fun s μ : ℝ => ∫ φ in (0 : ℝ)..(2 * Real.pi), G2 s μ φ) from hIφ2) (-1) 1
  have hinner : ∀ s ∈ Set.uIcc (1 : ℝ) 2,
      (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), F s μ φ) =
      (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), G1 s μ φ) +
      (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), G2 s μ φ) := by
    intro s hs
    have hμ1 : Continuous (fun μ => ∫ φ in (0 : ℝ)..(2 * Real.pi), G1 s μ φ) :=
      hIφ1.comp (continuous_const.prodMk continuous_id)
    have hμ2 : Continuous (fun μ => ∫ φ in (0 : ℝ)..(2 * Real.pi), G2 s μ φ) :=
      hIφ2.comp (continuous_const.prodMk continuous_id)
    rw [← intervalIntegral.integral_add (hμ1.intervalIntegrable _ _) (hμ2.intervalIntegrable _ _)]
    refine intervalIntegral.integral_congr fun μ _ => ?_
    have hφ1 : Continuous (fun φ => G1 s μ φ) :=
      hG1_cont.comp ((continuous_const.prodMk continuous_const).prodMk continuous_id)
    have hφ2 : Continuous (fun φ => G2 s μ φ) :=
      hG2_cont.comp ((continuous_const.prodMk continuous_const).prodMk continuous_id)
    rw [← intervalIntegral.integral_add (hφ1.intervalIntegrable _ _) (hφ2.intervalIntegrable _ _)]
    exact intervalIntegral.integral_congr fun φ _ => hsplit s hs μ φ
  rw [intervalIntegral.integral_congr hinner,
    intervalIntegral.integral_add (hI1.intervalIntegrable _ _) (hI2.intervalIntegrable _ _)]

-- Theorem 104(c2): Exact HasDerivAt co-shrinking moving-annulus Reynolds transport law on C¹ (x_c, r)
private lemma thm104_part_c2 :
      (∀ (x_c v_c : ℝ → Vec3) (r rdot : ℝ → ℝ) (q2 q2_t : Vec3 → ℝ → ℝ) (grad_q2 : Vec3 → ℝ → Vec3)
         (t : ℝ) (a b : Fin 3),
        (∀ τ : ℝ, 0 < r τ) →
        Continuous x_c → Continuous v_c → Continuous r → Continuous rdot →
        Continuous (fun p : Vec3 × ℝ => q2 p.1 p.2) →
        Continuous (fun p : Vec3 × ℝ => q2_t p.1 p.2) →
        Continuous (fun p : Vec3 × ℝ => grad_q2 p.1 p.2) →
        (∀ (τ s : ℝ) (n : Vec3),
          HasDerivAt (fun u => q2 (x_c u + (r u * s) • n) u)
            (q2_t (x_c τ + (r τ * s) • n) τ +
              vecDot (grad_q2 (x_c τ + (r τ * s) • n) τ) (v_c τ + (rdot τ * s) • n)) τ) →
        (∀ (τ s : ℝ) (n : Vec3),
          HasDerivAt (fun σ => q2 (x_c τ + (r τ * σ) • n) τ)
            (r τ * vecDot (grad_q2 (x_c τ + (r τ * s) • n) τ) n) s) →
        HasDerivAt
          (fun τ => -shellInt3D (r τ) (2 * r τ) (fun y => newtonQuadKernel y a b * q2 (x_c τ + y) τ))
          (-shellInt3D (r t) (2 * r t) (fun y =>
              newtonQuadKernel y a b * (q2_t (x_c t + y) t + vecDot (grad_q2 (x_c t + y) t) (v_c t))) -
            (rdot t / r t) * unitSphereInt (fun n =>
              newtonQuadKernel n a b * (q2 (x_c t + (2 * r t) • n) t - q2 (x_c t + (r t) • n) t))) t) := by
  intro x_c v_c r rdot q2 q2_t grad_q2 t a b hr_pos hx_cont hv_cont hr_cont hrd_cont
    hq_cont hqt_cont hgq_cont hdiff_τ hdiff_s
  set K0 : ℝ → ℝ → ℝ := fun μ φ => (3 / (4 * Real.pi)) * quadWeight (sphUnitVec μ φ) a b
  have hK0_cont : Continuous (fun p : ℝ × ℝ => K0 p.1 p.2) := by
    have hsq : Continuous (fun p : ℝ × ℝ => vecSqNorm (sphUnitVec p.1 p.2)) := by
      have : (fun p : ℝ × ℝ => vecSqNorm (sphUnitVec p.1 p.2)) = fun p =>
          sphUnitVec p.1 p.2 0 ^ 2 + sphUnitVec p.1 p.2 1 ^ 2 + sphUnitVec p.1 p.2 2 ^ 2 := by
        funext p; exact m37_vecSqNorm_expand _
      rw [this]
      exact ((((continuous_apply 0).comp m37_cont_sphUnitVec).pow 2).add
        (((continuous_apply 1).comp m37_cont_sphUnitVec).pow 2)).add
        (((continuous_apply 2).comp m37_cont_sphUnitVec).pow 2)
    exact continuous_const.mul ((((continuous_apply a).comp m37_cont_sphUnitVec).mul
      ((continuous_apply b).comp m37_cont_sphUnitVec)).sub ((hsq.div_const 3).mul continuous_const))
  set winv : ℝ → ℝ := fun s => 1 / max 1 s
  have hwinv_cont : Continuous winv :=
    continuous_const.div (continuous_const.max continuous_id)
      (fun s => ne_of_gt (lt_of_lt_of_le zero_lt_one (le_max_left 1 s)))
  -- Express -shellInt3D as a fixed-limits triple integral on [1,2] × [-1,1] × [0,2π]
  set G : ℝ → ℝ → ℝ → ℝ → ℝ := fun τ s μ φ =>
    winv s * K0 μ φ * q2 (x_c τ + (r τ * s) • sphUnitVec μ φ) τ
  set G' : ℝ → ℝ → ℝ → ℝ → ℝ := fun τ s μ φ =>
    winv s * K0 μ φ *
      (q2_t (x_c τ + (r τ * s) • sphUnitVec μ φ) τ +
        vecDot (grad_q2 (x_c τ + (r τ * s) • sphUnitVec μ φ) τ)
          (v_c τ + (rdot τ * s) • sphUnitVec μ φ))
  have hpos_cont : Continuous (fun p : ((ℝ × ℝ) × ℝ) × ℝ =>
      (x_c p.1.1.1 + (r p.1.1.1 * p.1.1.2) • sphUnitVec p.1.2 p.2, p.1.1.1)) := by
    have h1 : Continuous (fun p : ((ℝ × ℝ) × ℝ) × ℝ => x_c p.1.1.1) :=
      hx_cont.comp (continuous_fst.comp (continuous_fst.comp continuous_fst))
    have h2 : Continuous (fun p : ((ℝ × ℝ) × ℝ) × ℝ => r p.1.1.1 * p.1.1.2) :=
      (hr_cont.comp (continuous_fst.comp (continuous_fst.comp continuous_fst))).mul
        (continuous_snd.comp (continuous_fst.comp continuous_fst))
    have h3 : Continuous (fun p : ((ℝ × ℝ) × ℝ) × ℝ => sphUnitVec p.1.2 p.2) :=
      m37_cont_sphUnitVec.comp ((continuous_snd.comp continuous_fst).prodMk continuous_snd)
    exact (h1.add (h2.smul h3)).prodMk (continuous_fst.comp (continuous_fst.comp continuous_fst))
  have hvel_cont : Continuous (fun p : ((ℝ × ℝ) × ℝ) × ℝ =>
      v_c p.1.1.1 + (rdot p.1.1.1 * p.1.1.2) • sphUnitVec p.1.2 p.2) := by
    have h1 : Continuous (fun p : ((ℝ × ℝ) × ℝ) × ℝ => v_c p.1.1.1) :=
      hv_cont.comp (continuous_fst.comp (continuous_fst.comp continuous_fst))
    have h2 : Continuous (fun p : ((ℝ × ℝ) × ℝ) × ℝ => rdot p.1.1.1 * p.1.1.2) :=
      (hrd_cont.comp (continuous_fst.comp (continuous_fst.comp continuous_fst))).mul
        (continuous_snd.comp (continuous_fst.comp continuous_fst))
    have h3 : Continuous (fun p : ((ℝ × ℝ) × ℝ) × ℝ => sphUnitVec p.1.2 p.2) :=
      m37_cont_sphUnitVec.comp ((continuous_snd.comp continuous_fst).prodMk continuous_snd)
    exact h1.add (h2.smul h3)
  have hdot_cont : Continuous (fun p : Vec3 × Vec3 => vecDot p.1 p.2) := by
    have : (fun p : Vec3 × Vec3 => vecDot p.1 p.2) =
        fun p => p.1 0 * p.2 0 + p.1 1 * p.2 1 + p.1 2 * p.2 2 := by
      funext p; exact m37_vecDot_expand _ _
    rw [this]; fun_prop
  have hG_cont : Continuous (fun p : ((ℝ × ℝ) × ℝ) × ℝ => G p.1.1.1 p.1.1.2 p.1.2 p.2) :=
    ((hwinv_cont.comp (continuous_snd.comp (continuous_fst.comp continuous_fst))).mul
      (hK0_cont.comp ((continuous_snd.comp continuous_fst).prodMk continuous_snd))).mul
      (hq_cont.comp hpos_cont)
  have hG'_cont : Continuous (fun p : ((ℝ × ℝ) × ℝ) × ℝ => G' p.1.1.1 p.1.1.2 p.1.2 p.2) :=
    ((hwinv_cont.comp (continuous_snd.comp (continuous_fst.comp continuous_fst))).mul
      (hK0_cont.comp ((continuous_snd.comp continuous_fst).prodMk continuous_snd))).mul
      ((hqt_cont.comp hpos_cont).add (hdot_cont.comp ((hgq_cont.comp hpos_cont).prodMk hvel_cont)))
  have hd_s := m37_reynolds_triple_deriv G G' t hG_cont hG'_cont
    (fun τ s μ φ => (hdiff_τ τ s (sphUnitVec μ φ)).const_mul (winv s * K0 μ φ))
  -- Rewrite the target function via m37_shellInt3D_rescale
  have hfun_eq : (fun τ => -shellInt3D (r τ) (2 * r τ) (fun y => newtonQuadKernel y a b * q2 (x_c τ + y) τ)) =
      fun τ => -(∫ s in (1 : ℝ)..2, ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), G τ s μ φ) := by
    funext τ
    rw [m37_shellInt3D_rescale (hr_pos τ) (fun y => q2 (x_c τ + y) τ) a b]
  rw [hfun_eq]
  refine hd_s.neg.congr_deriv ?_
  -- Split ∫ G' t into volume term + moving-boundary term (evaluated by Fubini + 1-line FTC in s!)
  set G1 : ℝ → ℝ → ℝ → ℝ := fun s μ φ =>
    winv s * K0 μ φ *
      (q2_t (x_c t + (r t * s) • sphUnitVec μ φ) t +
        vecDot (grad_q2 (x_c t + (r t * s) • sphUnitVec μ φ) t) (v_c t))
  set G2 : ℝ → ℝ → ℝ → ℝ := fun s μ φ =>
    (rdot t / r t) * K0 μ φ *
      (r t * vecDot (grad_q2 (x_c t + (r t * s) • sphUnitVec μ φ) t) (sphUnitVec μ φ))
  have hrt_ne : r t ≠ 0 := ne_of_gt (hr_pos t)
  have hsplit_pt : ∀ s ∈ Set.uIcc (1 : ℝ) 2, ∀ μ φ : ℝ, G' t s μ φ = G1 s μ φ + G2 s μ φ := by
    intro s hs μ φ
    have hs1 : 1 ≤ s := (Set.uIcc_of_le (by norm_num : (1 : ℝ) ≤ 2) ▸ hs).1
    have hs_ne : s ≠ 0 := ne_of_gt (by linarith only [hs1])
    dsimp only [G', G1, G2, winv]
    rw [max_eq_right hs1]
    have hdot_lin : vecDot (grad_q2 (x_c t + (r t * s) • sphUnitVec μ φ) t)
          (v_c t + (rdot t * s) • sphUnitVec μ φ) =
        vecDot (grad_q2 (x_c t + (r t * s) • sphUnitVec μ φ) t) (v_c t) +
          (rdot t * s) * vecDot (grad_q2 (x_c t + (r t * s) • sphUnitVec μ φ) t) (sphUnitVec μ φ) := by
      simp only [m37_vecDot_expand, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
    rw [hdot_lin]; field_simp [hs_ne, hrt_ne]; ring
  have hpos_t : Continuous (fun p : (ℝ × ℝ) × ℝ => (x_c t + (r t * p.1.1) • sphUnitVec p.1.2 p.2, t)) :=
    (continuous_const.add ((continuous_const.mul (continuous_fst.comp continuous_fst)).smul
      (m37_cont_sphUnitVec.comp ((continuous_snd.comp continuous_fst).prodMk continuous_snd)))).prodMk
      continuous_const
  have hG1_cont : Continuous (fun p : (ℝ × ℝ) × ℝ => G1 p.1.1 p.1.2 p.2) :=
    ((hwinv_cont.comp (continuous_fst.comp continuous_fst)).mul
      (hK0_cont.comp ((continuous_snd.comp continuous_fst).prodMk continuous_snd))).mul
      ((hqt_cont.comp hpos_t).add (hdot_cont.comp ((hgq_cont.comp hpos_t).prodMk continuous_const)))
  have hG2_cont : Continuous (fun p : (ℝ × ℝ) × ℝ => G2 p.1.1 p.1.2 p.2) :=
    (continuous_const.mul (hK0_cont.comp ((continuous_snd.comp continuous_fst).prodMk continuous_snd))).mul
      (continuous_const.mul (hdot_cont.comp ((hgq_cont.comp hpos_t).prodMk
        (m37_cont_sphUnitVec.comp ((continuous_snd.comp continuous_fst).prodMk continuous_snd)))))
  have hsplit_int := m37_reynolds_triple_add (G' t) G1 G2 hG1_cont hG2_cont hsplit_pt
  -- Identify I1 with shellInt3D and I2 with (rdot / r) * unitSphereInt via Fubini + FTC in s!
  have hI1_eq :
      (∫ s in (1 : ℝ)..2, ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), G1 s μ φ) =
      shellInt3D (r t) (2 * r t) (fun y =>
        newtonQuadKernel y a b * (q2_t (x_c t + y) t + vecDot (grad_q2 (x_c t + y) t) (v_c t))) :=
    (m37_shellInt3D_rescale (hr_pos t) (fun y =>
      q2_t (x_c t + y) t + vecDot (grad_q2 (x_c t + y) t) (v_c t)) a b).symm
  have hI2_eq :
      (∫ s in (1 : ℝ)..2, ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), G2 s μ φ) =
      (rdot t / r t) * unitSphereInt (fun n =>
        newtonQuadKernel n a b * (q2 (x_c t + (2 * r t) • n) t - q2 (x_c t + (r t) • n) t)) := by
    -- Swap s past μ, then s past φ
    have hswap1 :
        (∫ s in (1 : ℝ)..2, ∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), G2 s μ φ) =
        ∫ μ in (-1 : ℝ)..1, ∫ s in (1 : ℝ)..2, ∫ φ in (0 : ℝ)..(2 * Real.pi), G2 s μ φ :=
      m37_intervalIntegral_swap_cont (by norm_num : (1 : ℝ) ≤ 2) (by norm_num : (-1 : ℝ) ≤ 1)
        (intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
          (show Continuous (Function.uncurry fun (p : ℝ × ℝ) (φ : ℝ) => G2 p.1 p.2 φ) from hG2_cont)
          0 (2 * Real.pi)).continuousOn
    rw [hswap1]
    unfold unitSphereInt
    rw [← intervalIntegral.integral_const_mul]
    refine intervalIntegral.integral_congr fun μ hμ => ?_
    have hswap2 :
        (∫ s in (1 : ℝ)..2, ∫ φ in (0 : ℝ)..(2 * Real.pi), G2 s μ φ) =
        ∫ φ in (0 : ℝ)..(2 * Real.pi), ∫ s in (1 : ℝ)..2, G2 s μ φ :=
      m37_intervalIntegral_swap_cont (by norm_num : (1 : ℝ) ≤ 2) (le_of_lt Real.two_pi_pos)
        (hG2_cont.comp ((continuous_fst.prodMk continuous_const).prodMk continuous_snd)).continuousOn
    rw [hswap2, ← intervalIntegral.integral_const_mul]
    refine intervalIntegral.integral_congr fun φ _ => ?_
    have hK_eq : K0 μ φ = newtonQuadKernel (sphUnitVec μ φ) a b := by
      have hpi_ne : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
      dsimp only [K0]
      simp only [newtonQuadKernel, quadWeight, Matrix.of_apply, m37_sphUnitVec_sqNorm hμ φ,
        Real.sqrt_one, one_pow, mul_one]
      field_simp [hpi_ne]
    have hftc : ∫ s in (1 : ℝ)..2,
        (r t * vecDot (grad_q2 (x_c t + (r t * s) • sphUnitVec μ φ) t) (sphUnitVec μ φ)) =
        q2 (x_c t + (2 * r t) • sphUnitVec μ φ) t - q2 (x_c t + (r t) • sphUnitVec μ φ) t := by
      have hc : Continuous (fun s : ℝ =>
          r t * vecDot (grad_q2 (x_c t + (r t * s) • sphUnitVec μ φ) t) (sphUnitVec μ φ)) :=
        continuous_const.mul (hdot_cont.comp
          ((hgq_cont.comp ((continuous_const.add
            ((continuous_const.mul continuous_id).smul continuous_const)).prodMk continuous_const)).prodMk
            continuous_const))
      have h := intervalIntegral.integral_eq_sub_of_hasDerivAt
        (f := fun σ => q2 (x_c t + (r t * σ) • sphUnitVec μ φ) t)
        (f' := fun s => r t * vecDot (grad_q2 (x_c t + (r t * s) • sphUnitVec μ φ) t) (sphUnitVec μ φ))
        (a := 1) (b := 2) (fun s _ => hdiff_s t s (sphUnitVec μ φ)) (hc.intervalIntegrable _ _)
      rw [h, mul_one, mul_comm (r t) 2]
    dsimp only [G2]
    rw [intervalIntegral.integral_const_mul, hftc, hK_eq]; ring
  rw [hsplit_int, hI1_eq, hI2_eq]; ring

-- Theorem 104(c3): Exact divergence-free advection-IBP identity & Galilean invariance
private lemma thm104_part_c3 :
      ((∀ (k f w0 w1 w2 : ℝ → ℝ → ℝ → ℝ)
          (kx ky kz fx fy fz dw0x dw1y dw2z x y z : ℝ),
          HasGrad3D k kx ky kz x y z →
          HasGrad3D f fx fy fz x y z →
          HasDerivAt (fun s => w0 s y z) dw0x x →
          HasDerivAt (fun s => w1 x s z) dw1y y →
          HasDerivAt (fun s => w2 x y s) dw2z z →
          dw0x + dw1y + dw2z = 0 →
          ∃ d0 d1 d2 : ℝ,
            HasDerivAt (fun s => k s y z * f s y z * w0 s y z) d0 x ∧
            HasDerivAt (fun s => k x s z * f x s z * w1 x s z) d1 y ∧
            HasDerivAt (fun s => k x y s * f x y s * w2 x y s) d2 z ∧
            d0 + d1 + d2 =
              k x y z * (w0 x y z * fx + w1 x y z * fy + w2 x y z * fz) +
              (w0 x y z * kx + w1 x y z * ky + w2 x y z * kz) * f x y z) ∧
        (∀ (u : Vec3 → ℝ → Vec3) (x_c ξ ξ' : ℝ → Vec3) (y : Vec3) (t : ℝ),
          let x_c' := x_c t + ξ t
          let u' : Vec3 → ℝ → Vec3 := fun x τ => u (x - ξ τ) τ + ξ' τ
          let v_c := u (x_c t) t
          let v_c' := u' x_c' t
          u' (x_c' + y) t - v_c' = u (x_c t + y) t - v_c)) := by
  refine ⟨?_, ?_⟩
  · intro k f w0 w1 w2 kx ky kz fx fy fz dw0x dw1y dw2z x y z hk hf hw0 hw1 hw2 hdiv
    refine ⟨(kx * f x y z + k x y z * fx) * w0 x y z + k x y z * f x y z * dw0x,
      (ky * f x y z + k x y z * fy) * w1 x y z + k x y z * f x y z * dw1y,
      (kz * f x y z + k x y z * fz) * w2 x y z + k x y z * f x y z * dw2z,
      ((hk.1.mul hf.1).mul hw0), ((hk.2.1.mul hf.2.1).mul hw1), ((hk.2.2.mul hf.2.2).mul hw2), ?_⟩
    linear_combination (k x y z * f x y z) * hdiv
  · intro u x_c ξ ξ' y t
    dsimp only
    ext i
    simp only [Pi.add_apply, Pi.sub_apply]
    have h1 : x_c t + ξ t + y - ξ t = x_c t + y := by ext j; simp only [Pi.add_apply, Pi.sub_apply]; ring
    have h2 : x_c t + ξ t - ξ t = x_c t := by ext j; simp only [Pi.add_apply, Pi.sub_apply]; ring
    rw [h1, h2]; ring

-- Theorem 104(c4): Explicit non-C¹ argmax teleport jump obstruction
private lemma thm104_part_c4 :
      ((let Ω : ℝ → ℝ → ℝ := fun x t => Real.exp (-(x ^ 2)) + (1 + t) * Real.exp (-((x - 2) ^ 2))
        Ω 0 0 = Ω 2 0 ∧
        (∀ t : ℝ, t < 0 → Ω 2 t < Ω 0 t) ∧
        (∀ t : ℝ, 0 < t → Ω 0 t < Ω 2 t)) ∧
        (∀ (T₀ Δ : ℝ), 0 < Δ →
          let T_step : ℝ → ℝ := fun t => if t ≤ 0 then T₀ else T₀ + Δ
          Tendsto (fun δ : ℝ => (T_step δ - T_step 0) / δ) (nhdsWithin 0 (Set.Ioi 0)) atTop)) := by
  refine ⟨?_, ?_⟩
  · dsimp only
    refine ⟨by norm_num; ring, ?_, ?_⟩
    · intro t ht
      have he0 : 0 < Real.exp 0 := Real.exp_pos 0
      have he4 : 0 < Real.exp (-4) := Real.exp_pos (-4)
      have hlt : Real.exp (-4) < Real.exp 0 := Real.exp_lt_exp.mpr (by norm_num)
      have h0 : -((0 : ℝ) ^ 2) = 0 := by norm_num
      have h2 : -(((2 : ℝ) - 2) ^ 2) = 0 := by norm_num
      have h02 : -(((0 : ℝ) - 2) ^ 2) = -4 := by norm_num
      have h20 : -((2 : ℝ) ^ 2) = -4 := by norm_num
      rw [h0, h2, h02, h20]
      nlinarith only [ht, hlt]
    · intro t ht
      have hlt : Real.exp (-4) < Real.exp 0 := Real.exp_lt_exp.mpr (by norm_num)
      have h0 : -((0 : ℝ) ^ 2) = 0 := by norm_num
      have h2 : -(((2 : ℝ) - 2) ^ 2) = 0 := by norm_num
      have h02 : -(((0 : ℝ) - 2) ^ 2) = -4 := by norm_num
      have h20 : -((2 : ℝ) ^ 2) = -4 := by norm_num
      rw [h0, h2, h02, h20]
      nlinarith only [ht, hlt]
  · intro T₀ Δ hΔ
    dsimp only
    refine (m37_tendsto_div_nhdsGT_zero hΔ).congr' ?_
    filter_upwards [self_mem_nhdsWithin] with δ hδ
    have hδ_pos : 0 < δ := hδ
    have hnot : ¬(δ ≤ 0) := not_le.mpr hδ_pos
    simp only [le_refl, ↓reduceIte, hnot]; ring

/-- **Theorem 104 (`desingularized_tidal_alignment_evolution_and_reynolds_transport`, Gate B, `GS-2`/`GS-8` hardened):**
Master theorem combining:
- **104(a):** `GS-2` cleared-denominator `HasDerivAt` polynomial evolution
  `√(2/3) W₂² N_P³ Dη_harm/Dt = 𝒩_lock + 𝒩_res + 𝒩_visc + 𝒩_tide` with Lagrange identity
  `𝒩_lock = 2(-tr(SP))|ω × (Pω)|²`, `HasDerivAt` of `M_tidal`, smoothness at both singularities
  `ω = 0` and `P = 0`, and full `O(3)` invariance (`Rᵀ * R = 1`, `det R = ±1`, `σ² = 1`).
- **104(b):** Unconditional self-locking sign theorem (`-tr(SP) ≥ 0 ⇒ 𝒩_lock ≥ 0`, zero divisions),
  exact uniaxial reduction `ℛ_lock = 9 α a c (1 - c)`, pure-integer `S_res` counter-witness
  (`𝒩_lock = 432 > 0`, `𝒩_lock + 𝒩_res = -216 < 0`), and avoided-crossing `O(1/ε)` tide dominance
  over uniformly `O(‖S‖_F)` bounded strain.
- **104(c):** Exact Module 36 Thm 97(c) algebraic bridge `-6 R = 2 S₃ + (3/2) I₁`, `HasDerivAt`-certified
  co-shrinking moving-annulus Reynolds transport law on `C¹` trajectories `(x_c, r)`, exact divergence-free
  advection-IBP identity & Galilean invariance of `u(x_c + y) - v_c`, and explicit non-`C¹` `argmax`
  teleport jump obstruction (`O(1/δ)` finite-difference blowup). -/
theorem desingularized_tidal_alignment_evolution_and_reynolds_transport :
    -- Part 104(a)
    (((∀ (S P : Mat3) (ω : Vec3),
        desingNLock S P ω = 2 * (-hsInner S P) * vecSqNorm (vecCross ω (P *ᵥ ω))) ∧
      (∀ (P : ℝ → Mat3) (Pdot S : Mat3) (ω : ℝ → Vec3) (v_ω : Vec3) (t : ℝ),
        (P t)ᵀ = P t →
        (∀ i j : Fin 3, HasDerivAt (fun s => P s i j) (Pdot i j) t) →
        (∀ i : Fin 3, HasDerivAt (fun s => ω s i) ((S *ᵥ ω t + v_ω) i) t) →
        HasDerivAt (fun s => tidalMoment (P s) (ω s))
          (-4 * vecDot (ω t) (P t *ᵥ (S *ᵥ ω t)) - 4 * vecDot (ω t) (P t *ᵥ v_ω) -
            2 * quadForm (ω t) Pdot) t) ∧
      (∀ (P : ℝ → Mat3) (Pdot S : Mat3) (ω : ℝ → Vec3) (v_ω : Vec3) (t : ℝ),
        (P t)ᵀ = P t →
        0 < invW2 (ω t) →
        0 < hsNormSq (P t) →
        (∀ i j : Fin 3, HasDerivAt (fun s => P s i j) (Pdot i j) t) →
        (∀ i : Fin 3, HasDerivAt (fun s => ω s i) ((S *ᵥ ω t + v_ω) i) t) →
        let W := invW2 (ω t)
        let NP := Real.sqrt (hsNormSq (P t))
        let denom := Real.sqrt (2 / 3 : ℝ) * W ^ 2 * NP ^ 3
        let N_tot := desingNLock S (P t) (ω t) + desingNRes S (P t) (ω t) +
          desingNVisc (P t) (ω t) v_ω + desingNTide (P t) Pdot (ω t)
        ∃ η' : ℝ,
          HasDerivAt (fun s => tidalAlignEff (P s) (ω s)) η' t ∧
          denom * η' = N_tot ∧
          η' = desingNLock S (P t) (ω t) / denom + desingNRes S (P t) (ω t) / denom +
            desingNVisc (P t) (ω t) v_ω / denom + desingNTide (P t) Pdot (ω t) / denom) ∧
      ((∀ (S P Pdot : Mat3) (v_ω : Vec3),
          desingNLock S P 0 = 0 ∧ desingNRes S P 0 = 0 ∧
          desingNVisc P 0 v_ω = 0 ∧ desingNTide P Pdot 0 = 0) ∧
        (∀ (S Pdot : Mat3) (ω v_ω : Vec3),
          desingNLock S 0 ω = 0 ∧ desingNRes S 0 ω = 0 ∧
          desingNVisc 0 ω v_ω = 0 ∧ desingNTide 0 Pdot ω = 0)) ∧
      (∀ (R S P Pdot : Mat3) (ω v_ω : Vec3) (σ : ℝ),
        Rᵀ * R = 1 → σ ^ 2 = 1 →
        let S' := R * S * Rᵀ
        let P' := R * P * Rᵀ
        let Pdot' := R * Pdot * Rᵀ
        let ω' := σ • (R *ᵥ ω)
        let v' := σ • (R *ᵥ v_ω)
        tidalMoment P' ω' = tidalMoment P ω ∧
        tidalAlignEff P' ω' = tidalAlignEff P ω ∧
        desingNLock S' P' ω' = desingNLock S P ω ∧
        desingNRes S' P' ω' = desingNRes S P ω ∧
        desingNVisc P' ω' v' = desingNVisc P ω v_ω ∧
        desingNTide P' Pdot' ω' = desingNTide P Pdot ω)) ∧
    -- Part 104(b)
    ((∀ (S P : Mat3) (ω : Vec3), 0 ≤ -hsInner S P → 0 ≤ desingNLock S P ω) ∧
      (∀ (a α : ℝ) (ω : Vec3), 0 < a → 0 < invW2 ω →
        let P := a • Matrix.diagonal ![1, 1, -2]
        let S := (-α) • P
        let c := ω 2 ^ 2 / invW2 ω
        desingNLock S P ω /
          (Real.sqrt (2 / 3 : ℝ) * (invW2 ω) ^ 2 * (Real.sqrt (hsNormSq P)) ^ 3) =
          9 * α * a * c * (1 - c)) ∧
      (let P : Mat3 := Matrix.diagonal ![1, 1, -2]
       let S : Mat3 := Matrix.of ![![-1, 0, -3], ![0, -1, 0], ![-3, 0, 2]]
       let ω : Vec3 := ![2, 0, 1]
       Pᵀ = P ∧ P.trace = 0 ∧ Sᵀ = S ∧ S.trace = 0 ∧
       -hsInner S P = 6 ∧ desingNLock S P ω = 432 ∧
       desingNRes S P ω = -648 ∧ desingNLock S P ω + desingNRes S P ω = -216) ∧
      (∀ (S P₀ Pdot : Mat3) (ω : Vec3),
        P₀ᵀ = P₀ → hsNormSq P₀ = 1 → hsInner P₀ Pdot = 0 →
        vecSqNorm ω = 1 → 0 < -quadForm ω Pdot →
        let Rtide : ℝ → ℝ := fun ε =>
          desingNTide (ε • P₀) Pdot ω /
            (Real.sqrt (2 / 3 : ℝ) * (invW2 ω) ^ 2 * (Real.sqrt (hsNormSq (ε • P₀))) ^ 3)
        let Rstrain : ℝ → ℝ := fun ε =>
          (desingNLock S (ε • P₀) ω + desingNRes S (ε • P₀) ω) /
            (Real.sqrt (2 / 3 : ℝ) * (invW2 ω) ^ 2 * (Real.sqrt (hsNormSq (ε • P₀))) ^ 3)
        (∀ ε : ℝ, 0 < ε → Rtide ε = (-quadForm ω Pdot) / (Real.sqrt (2 / 3 : ℝ) * ε)) ∧
        Tendsto Rtide (nhdsWithin 0 (Set.Ioi 0)) atTop ∧
        (∀ ε : ℝ, 0 < ε → |Rstrain ε| ≤ 2 * Real.sqrt (3 / 2 : ℝ) * Real.sqrt (hsNormSq S)))) ∧
    -- Part 104(c)
    ((∀ (S P_loc0 P_harm0 V_visc : Mat3) (ω : Vec3) (p_iso : ℝ),
        Sᵀ = S → S.trace = 0 → P_loc0ᵀ = P_loc0 → P_harm0ᵀ = P_harm0 →
        let A := S + skewOfOmega ω
        let P_tot := P_loc0 + P_harm0 + p_iso • (1 : Mat3);
        -6 * invR A = 2 * invS3 S + (3 / 2 : ℝ) * invI1 S ω ∧
        -2 * (A * (-(A * A) - P_tot + V_visc)).trace =
          2 * invS3 S + (3 / 2 : ℝ) * invI1 S ω +
            2 * hsInner S (P_loc0 + P_harm0) - 2 * (A * V_visc).trace) ∧
      (∀ (x_c v_c : ℝ → Vec3) (r rdot : ℝ → ℝ) (q2 q2_t : Vec3 → ℝ → ℝ) (grad_q2 : Vec3 → ℝ → Vec3)
         (t : ℝ) (a b : Fin 3),
        (∀ τ : ℝ, 0 < r τ) →
        Continuous x_c → Continuous v_c → Continuous r → Continuous rdot →
        Continuous (fun p : Vec3 × ℝ => q2 p.1 p.2) →
        Continuous (fun p : Vec3 × ℝ => q2_t p.1 p.2) →
        Continuous (fun p : Vec3 × ℝ => grad_q2 p.1 p.2) →
        (∀ (τ s : ℝ) (n : Vec3),
          HasDerivAt (fun u => q2 (x_c u + (r u * s) • n) u)
            (q2_t (x_c τ + (r τ * s) • n) τ +
              vecDot (grad_q2 (x_c τ + (r τ * s) • n) τ) (v_c τ + (rdot τ * s) • n)) τ) →
        (∀ (τ s : ℝ) (n : Vec3),
          HasDerivAt (fun σ => q2 (x_c τ + (r τ * σ) • n) τ)
            (r τ * vecDot (grad_q2 (x_c τ + (r τ * s) • n) τ) n) s) →
        HasDerivAt
          (fun τ => -shellInt3D (r τ) (2 * r τ) (fun y => newtonQuadKernel y a b * q2 (x_c τ + y) τ))
          (-shellInt3D (r t) (2 * r t) (fun y =>
              newtonQuadKernel y a b * (q2_t (x_c t + y) t + vecDot (grad_q2 (x_c t + y) t) (v_c t))) -
            (rdot t / r t) * unitSphereInt (fun n =>
              newtonQuadKernel n a b * (q2 (x_c t + (2 * r t) • n) t - q2 (x_c t + (r t) • n) t))) t) ∧
      ((∀ (k f w0 w1 w2 : ℝ → ℝ → ℝ → ℝ)
          (kx ky kz fx fy fz dw0x dw1y dw2z x y z : ℝ),
          HasGrad3D k kx ky kz x y z →
          HasGrad3D f fx fy fz x y z →
          HasDerivAt (fun s => w0 s y z) dw0x x →
          HasDerivAt (fun s => w1 x s z) dw1y y →
          HasDerivAt (fun s => w2 x y s) dw2z z →
          dw0x + dw1y + dw2z = 0 →
          ∃ d0 d1 d2 : ℝ,
            HasDerivAt (fun s => k s y z * f s y z * w0 s y z) d0 x ∧
            HasDerivAt (fun s => k x s z * f x s z * w1 x s z) d1 y ∧
            HasDerivAt (fun s => k x y s * f x y s * w2 x y s) d2 z ∧
            d0 + d1 + d2 =
              k x y z * (w0 x y z * fx + w1 x y z * fy + w2 x y z * fz) +
              (w0 x y z * kx + w1 x y z * ky + w2 x y z * kz) * f x y z) ∧
        (∀ (u : Vec3 → ℝ → Vec3) (x_c ξ ξ' : ℝ → Vec3) (y : Vec3) (t : ℝ),
          let x_c' := x_c t + ξ t
          let u' : Vec3 → ℝ → Vec3 := fun x τ => u (x - ξ τ) τ + ξ' τ
          let v_c := u (x_c t) t
          let v_c' := u' x_c' t
          u' (x_c' + y) t - v_c' = u (x_c t + y) t - v_c)) ∧
      ((let Ω : ℝ → ℝ → ℝ := fun x t => Real.exp (-(x ^ 2)) + (1 + t) * Real.exp (-((x - 2) ^ 2))
        Ω 0 0 = Ω 2 0 ∧
        (∀ t : ℝ, t < 0 → Ω 2 t < Ω 0 t) ∧
        (∀ t : ℝ, 0 < t → Ω 0 t < Ω 2 t)) ∧
        (∀ (T₀ Δ : ℝ), 0 < Δ →
          let T_step : ℝ → ℝ := fun t => if t ≤ 0 then T₀ else T₀ + Δ
          Tendsto (fun δ : ℝ => (T_step δ - T_step 0) / δ) (nhdsWithin 0 (Set.Ioi 0)) atTop)))) :=
  ⟨thm104_part_a, thm104_part_b, ⟨thm104_part_c1, thm104_part_c2, thm104_part_c3, thm104_part_c4⟩⟩

-- ============================================================================
-- Theorem 105: Basis-Free Quadrupole–Kinetic-Energy Identities, Disjoint-Shell
-- Reciprocity, & Exact 3D Irrotational Bridge Trichotomy (Gate A ↔ Gate B)
-- ============================================================================

-- Helper: degree-6 polynomial integral over [-1, 1]
private lemma m37_int_poly6_mu (c0 c1 c2 c3 c4 c5 c6 : ℝ) :
    ∫ μ in (-1 : ℝ)..1,
      (c0 + c1 * μ + c2 * μ ^ 2 + c3 * μ ^ 3 + c4 * μ ^ 4 + c5 * μ ^ 5 + c6 * μ ^ 6) =
    2 * c0 + (2 / 3 : ℝ) * c2 + (2 / 5 : ℝ) * c4 + (2 / 7 : ℝ) * c6 := by
  have h1 : (fun μ : ℝ => c0 + c1 * μ + c2 * μ ^ 2 + c3 * μ ^ 3 + c4 * μ ^ 4 + c5 * μ ^ 5 + c6 * μ ^ 6) =
      fun μ => (c0 + c1 * μ + c2 * μ ^ 2 + c3 * μ ^ 3 + c4 * μ ^ 4) + (c5 * μ ^ 5 + c6 * μ ^ 6) := by
    funext μ; ring
  rw [h1, intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
    (Continuous.intervalIntegrable (by fun_prop) _ _),
    m37_int_poly4_mu,
    intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _),
    intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
    m37_int_mu_pow 5, m37_int_mu_pow 6]
  norm_num; ring

-- Symmetry helpers for quadMomentBall, keTensorBall, quadBoundaryFlux
private lemma m37_quadMomentBall_sym (R : ℝ) (q2 : Vec3 → ℝ) (a b : Fin 3) :
    quadMomentBall R q2 a b = quadMomentBall R q2 b a := by
  simp only [quadMomentBall, Matrix.of_apply, quadWeight]
  congr 1; funext y
  by_cases h : a = b
  · subst h; ring
  · have h' : b ≠ a := Ne.symm h
    simp only [h, h', ↓reduceIte]; ring

private lemma m37_keTensorBall_sym (R : ℝ) (w : Vec3 → Vec3) (a b : Fin 3) :
    keTensorBall R w a b = keTensorBall R w b a := by
  simp only [keTensorBall, Matrix.of_apply]
  congr 1; funext y
  by_cases h : a = b
  · subst h; ring
  · have h' : b ≠ a := Ne.symm h
    simp only [h, h', ↓reduceIte]; ring

private lemma m37_quadBoundaryFlux_sym (R : ℝ) (w : Vec3 → Vec3) (gradW : Vec3 → Mat3) (a b : Fin 3) :
    quadBoundaryFlux R w gradW a b = quadBoundaryFlux R w gradW b a := by
  simp only [quadBoundaryFlux, Matrix.of_apply, quadWeight]
  refine intervalIntegral.integral_congr fun μ _ => intervalIntegral.integral_congr fun φ _ => ?_
  by_cases h : a = b
  · subst h; ring
  · have h' : b ≠ a := Ne.symm h
    simp only [h, h', ↓reduceIte]; ring

-- Theorem 105(a1): Pointwise monopole & Galilean-shifted quadrupole–KE divergence identities (arbitrary shift c ∈ ℝ³)
private lemma thm105_part_a1 :
    ∀ (u0 u1 u2 : ℝ → ℝ → ℝ → ℝ) (A : ℝ → ℝ → ℝ → Mat3) (c : Vec3) (x y z : ℝ),
      let u : ℝ → ℝ → ℝ → Vec3 := fun p q r => ![u0 p q r, u1 p q r, u2 p q r]
      let w : ℝ → ℝ → ℝ → Vec3 := fun p q r => u p q r - c
      let g : ℝ → ℝ → ℝ → Vec3 := fun p q r => A p q r *ᵥ w p q r
      HasGrad3D u0 (A x y z 0 0) (A x y z 0 1) (A x y z 0 2) x y z →
      HasGrad3D u1 (A x y z 1 0) (A x y z 1 1) (A x y z 1 2) x y z →
      HasGrad3D u2 (A x y z 2 0) (A x y z 2 1) (A x y z 2 2) x y z →
      (A x y z).trace = 0 →
      (∃ dA0 dA1 dA2 : ℝ,
        HasDerivAt (fun s => A s y z 0 0) dA0 x ∧
        HasDerivAt (fun s => A x s z 1 0) dA1 y ∧
        HasDerivAt (fun s => A x y s 2 0) dA2 z ∧ dA0 + dA1 + dA2 = 0) →
      (∃ dA0 dA1 dA2 : ℝ,
        HasDerivAt (fun s => A s y z 0 1) dA0 x ∧
        HasDerivAt (fun s => A x s z 1 1) dA1 y ∧
        HasDerivAt (fun s => A x y s 2 1) dA2 z ∧ dA0 + dA1 + dA2 = 0) →
      (∃ dA0 dA1 dA2 : ℝ,
        HasDerivAt (fun s => A s y z 0 2) dA0 x ∧
        HasDerivAt (fun s => A x s z 1 2) dA1 y ∧
        HasDerivAt (fun s => A x y s 2 2) dA2 z ∧ dA0 + dA1 + dA2 = 0) →
      (∃ dg0 dg1 dg2 : ℝ,
        HasDerivAt (fun s => g s y z 0) dg0 x ∧
        HasDerivAt (fun s => g x s z 1) dg1 y ∧
        HasDerivAt (fun s => g x y s 2) dg2 z ∧
        dg0 + dg1 + dg2 = -(2 * invQ (A x y z))) ∧
      (∀ a b : Fin 3,
        let δ : ℝ := if a = b then 1 else 0
        let J : Fin 3 → ℝ → ℝ → ℝ → ℝ := fun k p q r =>
          -quadWeight ![p, q, r] a b * g p q r k +
            ((![p, q, r] : Vec3) b * w p q r a + (![p, q, r] : Vec3) a * w p q r b -
              (2 / 3 : ℝ) * vecDot ![p, q, r] (w p q r) * δ) * w p q r k
        ∃ dJ0 dJ1 dJ2 : ℝ,
          HasDerivAt (fun s => J 0 s y z) dJ0 x ∧
          HasDerivAt (fun s => J 1 x s z) dJ1 y ∧
          HasDerivAt (fun s => J 2 x y s) dJ2 z ∧
          dJ0 + dJ1 + dJ2 =
            quadWeight ![x, y, z] a b * (2 * invQ (A x y z)) +
              2 * (w x y z a * w x y z b - (vecSqNorm (w x y z) / 3) * δ)) := by
  intro u0 u1 u2 A c x y z
  dsimp only
  intro hu0 hu1 hu2 htrA hdiv0 hdiv1 hdiv2
  obtain ⟨dA00, dA10, dA20, hA00, hA10, hA20, hsum0⟩ := hdiv0
  obtain ⟨dA01, dA11, dA21, hA01, hA11, hA21, hsum1⟩ := hdiv1
  obtain ⟨dA02, dA12, dA22, hA02, hA12, hA22, hsum2⟩ := hdiv2
  set w : ℝ → ℝ → ℝ → Vec3 := fun p q r => ![u0 p q r, u1 p q r, u2 p q r] - c
  set g : ℝ → ℝ → ℝ → Vec3 := fun p q r => A p q r *ᵥ w p q r
  have hw_x : ∀ k : Fin 3, HasDerivAt (fun s => w s y z k) (A x y z k 0) x := fun k => by
    fin_cases k
    · simpa [w] using hu0.1.sub_const (c 0)
    · simpa [w] using hu1.1.sub_const (c 1)
    · simpa [w] using hu2.1.sub_const (c 2)
  have hw_y : ∀ k : Fin 3, HasDerivAt (fun s => w x s z k) (A x y z k 1) y := fun k => by
    fin_cases k
    · simpa [w] using hu0.2.1.sub_const (c 0)
    · simpa [w] using hu1.2.1.sub_const (c 1)
    · simpa [w] using hu2.2.1.sub_const (c 2)
  have hw_z : ∀ k : Fin 3, HasDerivAt (fun s => w x y s k) (A x y z k 2) z := fun k => by
    fin_cases k
    · simpa [w] using hu0.2.2.sub_const (c 0)
    · simpa [w] using hu1.2.2.sub_const (c 1)
    · simpa [w] using hu2.2.2.sub_const (c 2)
  have hg0 : HasDerivAt (fun s => g s y z 0)
      ((dA00 * w x y z 0 + A x y z 0 0 * A x y z 0 0) +
       (dA01 * w x y z 1 + A x y z 0 1 * A x y z 1 0) +
       (dA02 * w x y z 2 + A x y z 0 2 * A x y z 2 0)) x := by
    have hrew : (fun s => g s y z 0) = fun s =>
        A s y z 0 0 * w s y z 0 + A s y z 0 1 * w s y z 1 + A s y z 0 2 * w s y z 2 := by
      funext s; simp only [g, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
    rw [hrew]
    exact ((hA00.mul (hw_x 0)).add (hA01.mul (hw_x 1))).add (hA02.mul (hw_x 2))
  have hg1 : HasDerivAt (fun s => g x s z 1)
      ((dA10 * w x y z 0 + A x y z 1 0 * A x y z 0 1) +
       (dA11 * w x y z 1 + A x y z 1 1 * A x y z 1 1) +
       (dA12 * w x y z 2 + A x y z 1 2 * A x y z 2 1)) y := by
    have hrew : (fun s => g x s z 1) = fun s =>
        A x s z 1 0 * w x s z 0 + A x s z 1 1 * w x s z 1 + A x s z 1 2 * w x s z 2 := by
      funext s; simp only [g, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
    rw [hrew]
    exact ((hA10.mul (hw_y 0)).add (hA11.mul (hw_y 1))).add (hA12.mul (hw_y 2))
  have hg2 : HasDerivAt (fun s => g x y s 2)
      ((dA20 * w x y z 0 + A x y z 2 0 * A x y z 0 2) +
       (dA21 * w x y z 1 + A x y z 2 1 * A x y z 1 2) +
       (dA22 * w x y z 2 + A x y z 2 2 * A x y z 2 2)) z := by
    have hrew : (fun s => g x y s 2) = fun s =>
        A x y s 2 0 * w x y s 0 + A x y s 2 1 * w x y s 1 + A x y s 2 2 * w x y s 2 := by
      funext s; simp only [g, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
    rw [hrew]
    exact ((hA20.mul (hw_z 0)).add (hA21.mul (hw_z 1))).add (hA22.mul (hw_z 2))
  have hdiv_g :
      ((dA00 * w x y z 0 + A x y z 0 0 * A x y z 0 0) +
       (dA01 * w x y z 1 + A x y z 0 1 * A x y z 1 0) +
       (dA02 * w x y z 2 + A x y z 0 2 * A x y z 2 0)) +
      ((dA10 * w x y z 0 + A x y z 1 0 * A x y z 0 1) +
       (dA11 * w x y z 1 + A x y z 1 1 * A x y z 1 1) +
       (dA12 * w x y z 2 + A x y z 1 2 * A x y z 2 1)) +
      ((dA20 * w x y z 0 + A x y z 2 0 * A x y z 0 2) +
       (dA21 * w x y z 1 + A x y z 2 1 * A x y z 1 2) +
       (dA22 * w x y z 2 + A x y z 2 2 * A x y z 2 2)) = -(2 * invQ (A x y z)) := by
    simp only [invQ, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three]
    linear_combination w x y z 0 * hsum0 + w x y z 1 * hsum1 + w x y z 2 * hsum2
  refine ⟨⟨_, _, _, hg0, hg1, hg2, hdiv_g⟩, ?_⟩
  -- Quadrupole–KE divergence identity for all a, b ∈ Fin 3
  intro a b
  set δ : ℝ := if a = b then 1 else 0
  have htr_exp : A x y z 0 0 + A x y z 1 1 + A x y z 2 2 = 0 := by simpa [m37_trace_expand] using htrA
  have hpt_x : ∀ i : Fin 3, HasDerivAt (fun s => (![s, y, z] : Vec3) i) (if i = 0 then 1 else 0) x := fun i => by
    fin_cases i
    · simp only [Fin.zero_eta, Fin.isValue, Matrix.cons_val_zero, ↓reduceIte]
      exact (hasDerivAt_id x : HasDerivAt (fun s : ℝ => s) 1 x)
    · simpa using hasDerivAt_const x y
    · simpa using hasDerivAt_const x z
  have hpt_y : ∀ i : Fin 3, HasDerivAt (fun s => (![x, s, z] : Vec3) i) (if i = 1 then 1 else 0) y := fun i => by
    fin_cases i
    · simpa using hasDerivAt_const y x
    · simp only [Fin.mk_one, Fin.isValue, Matrix.cons_val_one, ↓reduceIte]
      exact (hasDerivAt_id y : HasDerivAt (fun s : ℝ => s) 1 y)
    · simpa using hasDerivAt_const y z
  have hpt_z : ∀ i : Fin 3, HasDerivAt (fun s => (![x, y, s] : Vec3) i) (if i = 2 then 1 else 0) z := fun i => by
    fin_cases i
    · simpa using hasDerivAt_const z x
    · simpa using hasDerivAt_const z y
    · simp only [Fin.reduceFinMk, Fin.isValue, Matrix.cons_val_two, Matrix.tail_cons,
        Matrix.head_cons, ↓reduceIte]
      exact (hasDerivAt_id z : HasDerivAt (fun s : ℝ => s) 1 z)
  have hW_x : HasDerivAt (fun s => quadWeight ![s, y, z] a b)
      ((if a = 0 then (1 : ℝ) else 0) * (![x, y, z] : Vec3) b +
       (![x, y, z] : Vec3) a * (if b = 0 then (1 : ℝ) else 0) - (2 / 3 : ℝ) * x * δ) x := by
    have hrew : (fun s => quadWeight ![s, y, z] a b) = fun s =>
        (![s, y, z] : Vec3) a * (![s, y, z] : Vec3) b - ((s ^ 2 + y ^ 2 + z ^ 2) / 3) * δ := by
      funext s; simp only [quadWeight, Matrix.of_apply, m37_vecSqNorm_expand,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
        Matrix.tail_cons, δ]
    rw [hrew]
    have hsq := ((((hasDerivAt_id x).pow 2).add_const (y ^ 2)).add_const (z ^ 2)).div_const 3 |>.mul_const δ
    refine (((hpt_x a).mul (hpt_x b)).sub hsq).congr_deriv ?_
    simp only [id_eq, Nat.cast_ofNat, Nat.reduceSub, pow_one]; ring
  have hW_y : HasDerivAt (fun s => quadWeight ![x, s, z] a b)
      ((if a = 1 then (1 : ℝ) else 0) * (![x, y, z] : Vec3) b +
       (![x, y, z] : Vec3) a * (if b = 1 then (1 : ℝ) else 0) - (2 / 3 : ℝ) * y * δ) y := by
    have hrew : (fun s => quadWeight ![x, s, z] a b) = fun s =>
        (![x, s, z] : Vec3) a * (![x, s, z] : Vec3) b - ((x ^ 2 + s ^ 2 + z ^ 2) / 3) * δ := by
      funext s; simp only [quadWeight, Matrix.of_apply, m37_vecSqNorm_expand,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
        Matrix.tail_cons, δ]
    rw [hrew]
    have hsq := ((((hasDerivAt_id y).pow 2).const_add (x ^ 2)).add_const (z ^ 2)).div_const 3 |>.mul_const δ
    refine (((hpt_y a).mul (hpt_y b)).sub hsq).congr_deriv ?_
    simp only [id_eq, Nat.cast_ofNat, Nat.reduceSub, pow_one]; ring
  have hW_z : HasDerivAt (fun s => quadWeight ![x, y, s] a b)
      ((if a = 2 then (1 : ℝ) else 0) * (![x, y, z] : Vec3) b +
       (![x, y, z] : Vec3) a * (if b = 2 then (1 : ℝ) else 0) - (2 / 3 : ℝ) * z * δ) z := by
    have hrew : (fun s => quadWeight ![x, y, s] a b) = fun s =>
        (![x, y, s] : Vec3) a * (![x, y, s] : Vec3) b - ((x ^ 2 + y ^ 2 + s ^ 2) / 3) * δ := by
      funext s; simp only [quadWeight, Matrix.of_apply, m37_vecSqNorm_expand,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
        Matrix.tail_cons, δ]
    rw [hrew]
    have hsq := (((hasDerivAt_id z).pow 2).const_add (x ^ 2 + y ^ 2)).div_const 3 |>.mul_const δ
    refine (((hpt_z a).mul (hpt_z b)).sub hsq).congr_deriv ?_
    simp only [id_eq, Nat.cast_ofNat, Nat.reduceSub, pow_one]; ring
  have hdot_x : HasDerivAt (fun s => vecDot ![s, y, z] (w s y z))
      (w x y z 0 + x * A x y z 0 0 + y * A x y z 1 0 + z * A x y z 2 0) x := by
    have hrew : (fun s => vecDot ![s, y, z] (w s y z)) = fun s =>
        s * w s y z 0 + y * w s y z 1 + z * w s y z 2 := by
      funext s; simp only [m37_vecDot_expand, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
    rw [hrew]
    refine ((((hasDerivAt_id x).mul (hw_x 0)).add ((hw_x 1).const_mul y)).add
      ((hw_x 2).const_mul z)).congr_deriv ?_; simp only [id_eq]; ring
  have hdot_y : HasDerivAt (fun s => vecDot ![x, s, z] (w x s z))
      (x * A x y z 0 1 + w x y z 1 + y * A x y z 1 1 + z * A x y z 2 1) y := by
    have hrew : (fun s => vecDot ![x, s, z] (w x s z)) = fun s =>
        x * w x s z 0 + s * w x s z 1 + z * w x s z 2 := by
      funext s; simp only [m37_vecDot_expand, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
    rw [hrew]
    refine ((((hw_y 0).const_mul x).add ((hasDerivAt_id y).mul (hw_y 1))).add
      ((hw_y 2).const_mul z)).congr_deriv ?_; simp only [id_eq]; ring
  have hdot_z : HasDerivAt (fun s => vecDot ![x, y, s] (w x y s))
      (x * A x y z 0 2 + y * A x y z 1 2 + w x y z 2 + z * A x y z 2 2) z := by
    have hrew : (fun s => vecDot ![x, y, s] (w x y s)) = fun s =>
        x * w x y s 0 + y * w x y s 1 + s * w x y s 2 := by
      funext s; simp only [m37_vecDot_expand, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
    rw [hrew]
    refine ((((hw_z 0).const_mul x).add ((hw_z 1).const_mul y)).add
      ((hasDerivAt_id z).mul (hw_z 2))).congr_deriv ?_; simp only [id_eq]; ring
  have hJ0 := (hW_x.neg.mul hg0).add
    (((((hpt_x b).mul (hw_x a)).add ((hpt_x a).mul (hw_x b))).sub
      ((hdot_x.const_mul (2 / 3 : ℝ)).mul_const δ)).mul (hw_x 0))
  have hJ1 := (hW_y.neg.mul hg1).add
    (((((hpt_y b).mul (hw_y a)).add ((hpt_y a).mul (hw_y b))).sub
      ((hdot_y.const_mul (2 / 3 : ℝ)).mul_const δ)).mul (hw_y 1))
  have hJ2 := (hW_z.neg.mul hg2).add
    (((((hpt_z b).mul (hw_z a)).add ((hpt_z a).mul (hw_z b))).sub
      ((hdot_z.const_mul (2 / 3 : ℝ)).mul_const δ)).mul (hw_z 2))
  refine ⟨_, _, _, hJ0, hJ1, hJ2, ?_⟩
  have hg_exp : ∀ k : Fin 3, g x y z k =
      A x y z k 0 * w x y z 0 + A x y z k 1 * w x y z 1 + A x y z k 2 * w x y z 2 := fun k => by
    simp only [g, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
  rw [m37_vecSqNorm_expand]
  have h1 := congrArg (fun t => (-quadWeight ![x, y, z] a b) * t) hdiv_g
  have h2 := congrArg (fun t => ((![x, y, z] : Vec3) b * w x y z a + (![x, y, z] : Vec3) a * w x y z b -
    (2 / 3 : ℝ) * vecDot ![x, y, z] (w x y z) * δ) * t) htr_exp
  fin_cases a <;> fin_cases b <;> (
    dsimp only [δ] at h2 ⊢
    simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue, Fin.reduceEq, ↓reduceIte,
      w, Pi.add_apply, Pi.sub_apply, Pi.mul_apply, Pi.neg_apply,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
      Matrix.tail_cons, hg_exp 0, hg_exp 1, hg_exp 2] at h1 h2 ⊢
    linear_combination h1 + h2)

-- Private definitions & modular lemmas for Theorem 105(a2) 3D asymmetric polynomial witness
private def m37_a2_u (p : Vec3) : Vec3 := ![p 1 * p 2, p 0 * p 2 + p 2 ^ 2, 0]

private def m37_a2_gradU (p : Vec3) : Mat3 :=
  Matrix.of ![![0, p 2, p 1], ![p 2, 0, p 0 + 2 * p 2], ![0, 0, 0]]

private def m37_a2_q2 (p : Vec3) : ℝ := 2 * invQ (m37_a2_gradU p)

private lemma m37_a2_tr_q2 (p : Vec3) :
    (m37_a2_gradU p).trace = 0 ∧ m37_a2_q2 p = -2 * p 2 ^ 2 := by
  refine ⟨?_, ?_⟩
  · simp [m37_a2_gradU, Matrix.trace, Matrix.diag, Fin.sum_univ_three]
  · simp only [m37_a2_q2, invQ, m37_a2_gradU, Matrix.trace, Matrix.diag, Matrix.mul_apply,
      Matrix.of_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]; ring

private lemma m37_a2_mono_val (R : ℝ) (_ : 0 < R) :
    ballInt3D R m37_a2_q2 = -(8 * Real.pi / 15) * R ^ 5 := by
  unfold ballInt3D
  have hρ : ∀ ρ ∈ Set.uIcc (0 : ℝ) R,
      (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * m37_a2_q2 (sphPoint ρ μ φ)) =
      -(8 * Real.pi / 3) * ρ ^ 4 := by
    intro ρ _
    have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
        (∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * m37_a2_q2 (sphPoint ρ μ φ)) =
        -(4 * Real.pi) * ρ ^ 4 * μ ^ 2 := by
      intro μ _
      have hpt : ∀ φ : ℝ, ρ ^ 2 * m37_a2_q2 (sphPoint ρ μ φ) = -2 * ρ ^ 4 * μ ^ 2 := fun φ => by
        rw [(m37_a2_tr_q2 _).2]
        simp only [sphPoint, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]; ring
      simp_rw [hpt, intervalIntegral.integral_const, smul_eq_mul]; ring
    rw [intervalIntegral.integral_congr hμ]
    have hrew : (fun μ : ℝ => -(4 * Real.pi) * ρ ^ 4 * μ ^ 2) =
        fun μ => 0 + 0 * μ + (-(4 * Real.pi) * ρ ^ 4) * μ ^ 2 + 0 * μ ^ 3 + 0 * μ ^ 4 := by
      funext μ; ring
    rw [hrew, m37_int_poly4_mu]; ring
  rw [intervalIntegral.integral_congr hρ, intervalIntegral.integral_const_mul, m37_int_pow_ab]
  norm_num; ring

private lemma m37_a2_mono_flux (R : ℝ) (c : Vec3) (hR : 0 < R) :
    -sphereInt3D R (fun y => vecDot (m37_a2_gradU y *ᵥ (m37_a2_u y - c)) (R⁻¹ • y)) =
      -(8 * Real.pi / 15) * R ^ 5 := by
  unfold sphereInt3D
  have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
      (∫ φ in (0 : ℝ)..(2 * Real.pi),
        R ^ 2 * vecDot (m37_a2_gradU (sphPoint R μ φ) *ᵥ (m37_a2_u (sphPoint R μ φ) - c))
          (R⁻¹ • sphPoint R μ φ)) =
      2 * Real.pi * R ^ 5 * μ ^ 2 - 2 * Real.pi * R ^ 5 * μ ^ 4 := by
    intro μ hμ
    have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
    set s := Real.sqrt (1 - μ ^ 2)
    have hs2 : s ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith only [hμ'.1, hμ'.2])
    have hpt : ∀ φ : ℝ,
        R ^ 2 * vecDot (m37_a2_gradU (sphPoint R μ φ) *ᵥ (m37_a2_u (sphPoint R μ φ) - c))
          (R⁻¹ • sphPoint R μ φ) =
        0 * (1 : ℝ) +
        (-R ^ 3 * s * μ * c 1 + R ^ 5 * s * μ ^ 3) * Real.cos φ +
        (-2 * R ^ 3 * s * μ * c 2 - R ^ 3 * s * μ * c 0) * Real.sin φ +
        (R ^ 5 * s ^ 2 * μ ^ 2) * Real.cos φ ^ 2 +
        (R ^ 5 * s ^ 2 * μ ^ 2) * Real.sin φ ^ 2 +
        (-2 * R ^ 3 * s ^ 2 * c 2) * (Real.cos φ * Real.sin φ) +
        0 * Real.cos φ ^ 3 + 0 * Real.sin φ ^ 3 +
        0 * (Real.cos φ ^ 2 * Real.sin φ) + 0 * (Real.cos φ * Real.sin φ ^ 2) +
        0 * Real.cos φ ^ 4 + 0 * Real.sin φ ^ 4 +
        0 * (Real.cos φ ^ 2 * Real.sin φ ^ 2) +
        0 * (Real.cos φ ^ 3 * Real.sin φ) + 0 * (Real.cos φ * Real.sin φ ^ 3) := fun φ => by
      have hRinv : R⁻¹ • sphPoint R μ φ = sphUnitVec μ φ := by
        rw [m37_sphPoint_eq_smul, smul_smul, inv_mul_cancel₀ (ne_of_gt hR), one_smul]
      rw [hRinv]
      simp only [m37_vecDot_expand, Matrix.mulVec, dotProduct, Fin.sum_univ_three,
        Pi.sub_apply, m37_a2_u, m37_a2_gradU, Matrix.of_apply, sphPoint, sphUnitVec,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons, s]
      ring
    simp_rw [hpt]; rw [m37_int_trig15_2pi, hs2]; ring
  rw [intervalIntegral.integral_congr hμ]
  have hrew : (fun μ : ℝ => 2 * Real.pi * R ^ 5 * μ ^ 2 - 2 * Real.pi * R ^ 5 * μ ^ 4) =
      fun μ => 0 + 0 * μ + (2 * Real.pi * R ^ 5) * μ ^ 2 + 0 * μ ^ 3 +
        (-2 * Real.pi * R ^ 5) * μ ^ 4 := by funext μ; ring
  rw [hrew, m37_int_poly4_mu]; ring

private lemma m37_a2_qmom_val (R : ℝ) (a b : Fin 3) (hR : 0 < R) :
    quadMomentBall R m37_a2_q2 a b =
      if a = b then (if a = 2 then -(32 * Real.pi / 315) * R ^ 7 else (16 * Real.pi / 315) * R ^ 7)
      else 0 := by
  have hupper : ∀ (R : ℝ) (a b : Fin 3), 0 < R → a ≤ b →
      quadMomentBall R m37_a2_q2 a b =
        if a = b then (if a = 2 then -(32 * Real.pi / 315) * R ^ 7 else (16 * Real.pi / 315) * R ^ 7)
        else 0 := by
    intro R a b _ hab
    simp only [quadMomentBall, Matrix.of_apply, ballInt3D]
    have hρ : ∀ ρ ∈ Set.uIcc (0 : ℝ) R,
        (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          ρ ^ 2 * (quadWeight (sphPoint ρ μ φ) a b * m37_a2_q2 (sphPoint ρ μ φ))) =
        (if a = b then (if a = 2 then -(32 * Real.pi / 45) else (16 * Real.pi / 45)) else 0) * ρ ^ 6 := by
      intro ρ _
      have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
          (∫ φ in (0 : ℝ)..(2 * Real.pi),
            ρ ^ 2 * (quadWeight (sphPoint ρ μ φ) a b * m37_a2_q2 (sphPoint ρ μ φ))) =
          (if a = b then (if a = 2 then -4 * Real.pi * (μ ^ 2 - 1 / 3) * μ ^ 2
            else 2 * Real.pi * (μ ^ 2 - 1 / 3) * μ ^ 2) else 0) * ρ ^ 6 := by
        intro μ hμ
        have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
        have hsq : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith only [hμ'.1, hμ'.2])
        have hqpt : ∀ φ : ℝ, m37_a2_q2 (sphPoint ρ μ φ) = -2 * ρ ^ 2 * μ ^ 2 := fun φ => by
          rw [(m37_a2_tr_q2 _).2]
          simp only [sphPoint, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]; ring
        fin_cases a <;> fin_cases b <;> try (exfalso; revert hab; decide)
        all_goals (dsimp only; simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk,
          Fin.isValue, Fin.reduceEq, ↓reduceIte])
        · have hpt : ∀ φ : ℝ, ρ ^ 2 * (quadWeight (sphPoint ρ μ φ) 0 0 * m37_a2_q2 (sphPoint ρ μ φ)) =
              ((2 / 3 : ℝ) * ρ ^ 6 * μ ^ 2) * 1 + 0 * Real.cos φ + 0 * Real.sin φ +
              (-2 * ρ ^ 6 * (1 - μ ^ 2) * μ ^ 2) * Real.cos φ ^ 2 + 0 * Real.sin φ ^ 2 +
              0 * (Real.cos φ * Real.sin φ) + 0 * Real.cos φ ^ 3 + 0 * Real.sin φ ^ 3 +
              0 * (Real.cos φ ^ 2 * Real.sin φ) + 0 * (Real.cos φ * Real.sin φ ^ 2) +
              0 * Real.cos φ ^ 4 + 0 * Real.sin φ ^ 4 + 0 * (Real.cos φ ^ 2 * Real.sin φ ^ 2) +
              0 * (Real.cos φ ^ 3 * Real.sin φ) + 0 * (Real.cos φ * Real.sin φ ^ 3) := fun φ => by
            rw [hqpt φ]; unfold quadWeight; dsimp only [Matrix.of_apply]
            rw [m37_sphPoint_sqNorm ρ hμ φ]
            simp only [↓reduceIte, mul_one, sphPoint, Matrix.cons_val_zero]
            calc ρ ^ 2 * ((ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ * (ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ) -
                  ρ ^ 2 / 3) * (-2 * ρ ^ 2 * μ ^ 2))
                = (2 / 3 : ℝ) * ρ ^ 6 * μ ^ 2 - 2 * ρ ^ 6 * Real.sqrt (1 - μ ^ 2) ^ 2 * μ ^ 2 * Real.cos φ ^ 2 := by ring
              _ = _ := by rw [hsq]; ring
          simp_rw [hpt]; rw [m37_int_trig15_2pi]; ring
        · have hpt : ∀ φ : ℝ, ρ ^ 2 * (quadWeight (sphPoint ρ μ φ) 0 1 * m37_a2_q2 (sphPoint ρ μ φ)) =
              (-2 * ρ ^ 6 * (1 - μ ^ 2) * μ ^ 2) * (Real.cos φ * Real.sin φ) := fun φ => by
            rw [hqpt φ]; simp only [quadWeight, Matrix.of_apply, Fin.reduceEq, ↓reduceIte,
              mul_zero, sub_zero, sphPoint, Matrix.cons_val_zero, Matrix.cons_val_one]
            calc ρ ^ 2 * (ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ * (ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ) *
                  (-2 * ρ ^ 2 * μ ^ 2))
                = -2 * ρ ^ 6 * Real.sqrt (1 - μ ^ 2) ^ 2 * μ ^ 2 * (Real.cos φ * Real.sin φ) := by ring
              _ = _ := by rw [hsq]
          simp_rw [hpt, intervalIntegral.integral_const_mul, m37_int_cos_sin_2pi, mul_zero, zero_mul]
        · have hpt : ∀ φ : ℝ, ρ ^ 2 * (quadWeight (sphPoint ρ μ φ) 0 2 * m37_a2_q2 (sphPoint ρ μ φ)) =
              (-2 * ρ ^ 6 * Real.sqrt (1 - μ ^ 2) * μ ^ 3) * Real.cos φ := fun φ => by
            rw [hqpt φ]; simp only [quadWeight, Matrix.of_apply, Fin.reduceEq, ↓reduceIte,
              mul_zero, sub_zero, sphPoint, Matrix.cons_val_zero, Matrix.cons_val_two,
              Matrix.head_cons, Matrix.tail_cons]; ring
          simp_rw [hpt, intervalIntegral.integral_const_mul, m37_int_cos_2pi, mul_zero, zero_mul]
        · have hpt : ∀ φ : ℝ, ρ ^ 2 * (quadWeight (sphPoint ρ μ φ) 1 1 * m37_a2_q2 (sphPoint ρ μ φ)) =
              ((2 / 3 : ℝ) * ρ ^ 6 * μ ^ 2) * 1 + 0 * Real.cos φ + 0 * Real.sin φ +
              0 * Real.cos φ ^ 2 + (-2 * ρ ^ 6 * (1 - μ ^ 2) * μ ^ 2) * Real.sin φ ^ 2 +
              0 * (Real.cos φ * Real.sin φ) + 0 * Real.cos φ ^ 3 + 0 * Real.sin φ ^ 3 +
              0 * (Real.cos φ ^ 2 * Real.sin φ) + 0 * (Real.cos φ * Real.sin φ ^ 2) +
              0 * Real.cos φ ^ 4 + 0 * Real.sin φ ^ 4 + 0 * (Real.cos φ ^ 2 * Real.sin φ ^ 2) +
              0 * (Real.cos φ ^ 3 * Real.sin φ) + 0 * (Real.cos φ * Real.sin φ ^ 3) := fun φ => by
            rw [hqpt φ]; unfold quadWeight; dsimp only [Matrix.of_apply]
            rw [m37_sphPoint_sqNorm ρ hμ φ]
            simp only [↓reduceIte, mul_one, sphPoint, Matrix.cons_val_zero, Matrix.cons_val_one]
            calc ρ ^ 2 * ((ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ * (ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ) -
                  ρ ^ 2 / 3) * (-2 * ρ ^ 2 * μ ^ 2))
                = (2 / 3 : ℝ) * ρ ^ 6 * μ ^ 2 - 2 * ρ ^ 6 * Real.sqrt (1 - μ ^ 2) ^ 2 * μ ^ 2 * Real.sin φ ^ 2 := by ring
              _ = _ := by rw [hsq]; ring
          simp_rw [hpt]; rw [m37_int_trig15_2pi]; ring
        · have hpt : ∀ φ : ℝ, ρ ^ 2 * (quadWeight (sphPoint ρ μ φ) 1 2 * m37_a2_q2 (sphPoint ρ μ φ)) =
              (-2 * ρ ^ 6 * Real.sqrt (1 - μ ^ 2) * μ ^ 3) * Real.sin φ := fun φ => by
            rw [hqpt φ]; simp only [quadWeight, Matrix.of_apply, Fin.reduceEq, ↓reduceIte,
              mul_zero, sub_zero, sphPoint, Matrix.cons_val_zero, Matrix.cons_val_one,
              Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]; ring
          simp_rw [hpt, intervalIntegral.integral_const_mul, m37_int_sin_2pi, mul_zero, zero_mul]
        · have hpt : ∀ φ : ℝ, ρ ^ 2 * (quadWeight (sphPoint ρ μ φ) 2 2 * m37_a2_q2 (sphPoint ρ μ φ)) =
              -2 * (μ ^ 2 - 1 / 3) * μ ^ 2 * ρ ^ 6 := fun φ => by
            rw [hqpt φ]; unfold quadWeight; dsimp only [Matrix.of_apply]
            rw [m37_sphPoint_sqNorm ρ hμ φ]
            simp only [↓reduceIte, mul_one, sphPoint, Matrix.cons_val_two, Matrix.head_cons,
              Matrix.tail_cons]; ring
          simp_rw [hpt, intervalIntegral.integral_const, smul_eq_mul]; ring
      rw [intervalIntegral.integral_congr hμ]
      fin_cases a <;> fin_cases b <;> try (exfalso; revert hab; decide)
      all_goals (dsimp only; simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk,
        Fin.isValue, Fin.reduceEq, ↓reduceIte, zero_mul, intervalIntegral.integral_zero])
      · have hrew : (fun μ : ℝ => 2 * Real.pi * (μ ^ 2 - 1 / 3) * μ ^ 2 * ρ ^ 6) =
            fun μ => 0 + 0 * μ + (-(2 / 3 : ℝ) * Real.pi * ρ ^ 6) * μ ^ 2 +
              0 * μ ^ 3 + (2 * Real.pi * ρ ^ 6) * μ ^ 4 := by funext μ; ring
        rw [hrew, m37_int_poly4_mu]; ring
      · have hrew : (fun μ : ℝ => 2 * Real.pi * (μ ^ 2 - 1 / 3) * μ ^ 2 * ρ ^ 6) =
            fun μ => 0 + 0 * μ + (-(2 / 3 : ℝ) * Real.pi * ρ ^ 6) * μ ^ 2 +
              0 * μ ^ 3 + (2 * Real.pi * ρ ^ 6) * μ ^ 4 := by funext μ; ring
        rw [hrew, m37_int_poly4_mu]; ring
      · have hrew : (fun μ : ℝ => -4 * Real.pi * (μ ^ 2 - 1 / 3) * μ ^ 2 * ρ ^ 6) =
            fun μ => 0 + 0 * μ + ((4 / 3 : ℝ) * Real.pi * ρ ^ 6) * μ ^ 2 +
              0 * μ ^ 3 + (-4 * Real.pi * ρ ^ 6) * μ ^ 4 := by funext μ; ring
        rw [hrew, m37_int_poly4_mu]; ring
    rw [intervalIntegral.integral_congr hρ, intervalIntegral.integral_const_mul, m37_int_pow_ab]
    fin_cases a <;> fin_cases b <;> try (exfalso; revert hab; decide)
    all_goals (dsimp only; simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk,
      Fin.isValue, Fin.reduceEq, ↓reduceIte]; norm_num; try ring)
  rcases le_total a b with hab | hba
  · exact hupper R a b hR hab
  · rw [m37_quadMomentBall_sym R m37_a2_q2 a b, hupper R b a hR hba]
    by_cases h : a = b
    · subst h; rfl
    · simp only [h, Ne.symm h, ↓reduceIte]

private lemma m37_a2_ke_val (R : ℝ) (c : Vec3) (a b : Fin 3) (hR : 0 < R) :
    keTensorBall R (fun p => m37_a2_u p - c) a b =
      (4 * Real.pi / 3) * R ^ 3 * (c a * c b - (vecSqNorm c / 3) * (if a = b then 1 else 0)) +
      (4 * Real.pi / 15) * R ^ 5 *
        (if a = 0 ∧ b = 0 then (2 / 3 : ℝ) * c 1
         else if a = 1 ∧ b = 1 then -(4 / 3 : ℝ) * c 1
         else if a = 2 ∧ b = 2 then (2 / 3 : ℝ) * c 1
         else if (a = 0 ∧ b = 1) ∨ (a = 1 ∧ b = 0) then -c 0
         else if (a = 1 ∧ b = 2) ∨ (a = 2 ∧ b = 1) then -c 2
         else 0) +
      (if a = b then (if a = 0 then -(8 * Real.pi / 315) * R ^ 7
         else if a = 1 then (4 * Real.pi / 45) * R ^ 7
         else -(4 * Real.pi / 63) * R ^ 7) else 0) := by
  have hupper : ∀ (R : ℝ) (c : Vec3) (a b : Fin 3), 0 < R → a ≤ b →
      keTensorBall R (fun p => m37_a2_u p - c) a b =
        (4 * Real.pi / 3) * R ^ 3 * (c a * c b - (vecSqNorm c / 3) * (if a = b then 1 else 0)) +
        (4 * Real.pi / 15) * R ^ 5 *
          (if a = 0 ∧ b = 0 then (2 / 3 : ℝ) * c 1
           else if a = 1 ∧ b = 1 then -(4 / 3 : ℝ) * c 1
           else if a = 2 ∧ b = 2 then (2 / 3 : ℝ) * c 1
           else if (a = 0 ∧ b = 1) ∨ (a = 1 ∧ b = 0) then -c 0
           else if (a = 1 ∧ b = 2) ∨ (a = 2 ∧ b = 1) then -c 2
           else 0) +
        (if a = b then (if a = 0 then -(8 * Real.pi / 315) * R ^ 7
           else if a = 1 then (4 * Real.pi / 45) * R ^ 7
           else -(4 * Real.pi / 63) * R ^ 7) else 0) := by
    intro R c a b _ hab
    simp only [keTensorBall, Matrix.of_apply, ballInt3D]
    have hρ : ∀ ρ ∈ Set.uIcc (0 : ℝ) R,
        (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          ρ ^ 2 * ((m37_a2_u (sphPoint ρ μ φ) - c) a * (m37_a2_u (sphPoint ρ μ φ) - c) b -
            vecSqNorm (m37_a2_u (sphPoint ρ μ φ) - c) / 3 * (if a = b then (1 : ℝ) else 0))) =
        (4 * Real.pi) * (c a * c b - (vecSqNorm c / 3) * (if a = b then 1 else 0)) * ρ ^ 2 +
        (4 * Real.pi / 3) *
          (if a = 0 ∧ b = 0 then (2 / 3 : ℝ) * c 1
           else if a = 1 ∧ b = 1 then -(4 / 3 : ℝ) * c 1
           else if a = 2 ∧ b = 2 then (2 / 3 : ℝ) * c 1
           else if (a = 0 ∧ b = 1) ∨ (a = 1 ∧ b = 0) then -c 0
           else if (a = 1 ∧ b = 2) ∨ (a = 2 ∧ b = 1) then -c 2
           else 0) * ρ ^ 4 +
        (if a = b then (if a = 0 then -(8 * Real.pi / 45)
           else if a = 1 then (28 * Real.pi / 45)
           else -(4 * Real.pi / 9)) else 0) * ρ ^ 6 := by
      intro ρ _
      have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
          (∫ φ in (0 : ℝ)..(2 * Real.pi),
            ρ ^ 2 * ((m37_a2_u (sphPoint ρ μ φ) - c) a * (m37_a2_u (sphPoint ρ μ φ) - c) b -
              vecSqNorm (m37_a2_u (sphPoint ρ μ φ) - c) / 3 * (if a = b then (1 : ℝ) else 0))) =
          Real.pi * (
            if a = 0 ∧ b = 0 then
              (4 / 3 : ℝ) * ρ ^ 2 * c 0 ^ 2 - (2 / 3 : ℝ) * ρ ^ 2 * c 1 ^ 2 - (2 / 3 : ℝ) * ρ ^ 2 * c 2 ^ 2 +
                (4 / 3 : ℝ) * ρ ^ 4 * μ ^ 2 * c 1 + (1 / 3 : ℝ) * ρ ^ 6 * μ ^ 2 - ρ ^ 6 * μ ^ 4
            else if a = 0 ∧ b = 1 then
              2 * ρ ^ 2 * c 0 * c 1 - 2 * ρ ^ 4 * μ ^ 2 * c 0
            else if a = 0 ∧ b = 2 then
              2 * ρ ^ 2 * c 0 * c 2
            else if a = 1 ∧ b = 1 then
              -(2 / 3 : ℝ) * ρ ^ 2 * c 0 ^ 2 + (4 / 3 : ℝ) * ρ ^ 2 * c 1 ^ 2 - (2 / 3 : ℝ) * ρ ^ 2 * c 2 ^ 2 -
                (8 / 3 : ℝ) * ρ ^ 4 * μ ^ 2 * c 1 + (1 / 3 : ℝ) * ρ ^ 6 * μ ^ 2 + ρ ^ 6 * μ ^ 4
            else if a = 1 ∧ b = 2 then
              2 * ρ ^ 2 * c 1 * c 2 - 2 * ρ ^ 4 * μ ^ 2 * c 2
            else
              -(2 / 3 : ℝ) * ρ ^ 2 * c 0 ^ 2 - (2 / 3 : ℝ) * ρ ^ 2 * c 1 ^ 2 + (4 / 3 : ℝ) * ρ ^ 2 * c 2 ^ 2 +
                (4 / 3 : ℝ) * ρ ^ 4 * μ ^ 2 * c 1 - (2 / 3 : ℝ) * ρ ^ 6 * μ ^ 2) := by
        intro μ hμ
        have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
        set s := Real.sqrt (1 - μ ^ 2)
        have hs2 : s ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith only [hμ'.1, hμ'.2])
        have hu_pt : ∀ φ : ℝ,
            m37_a2_u (sphPoint ρ μ φ) 0 = ρ ^ 2 * s * μ * Real.sin φ ∧
            m37_a2_u (sphPoint ρ μ φ) 1 = ρ ^ 2 * s * μ * Real.cos φ + ρ ^ 2 * μ ^ 2 ∧
            m37_a2_u (sphPoint ρ μ φ) 2 = 0 := fun φ => by
          simp only [m37_a2_u, sphPoint, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
            Matrix.head_cons, Matrix.tail_cons, s]; exact ⟨by ring, by ring, trivial⟩
        have hsq_u : ∀ φ : ℝ,
            vecSqNorm (m37_a2_u (sphPoint ρ μ φ) - c) =
              (ρ ^ 4 * μ ^ 4 - 2 * ρ ^ 2 * μ ^ 2 * c 1 + vecSqNorm c) +
              (2 * ρ ^ 4 * s * μ ^ 3 - 2 * ρ ^ 2 * s * μ * c 1) * Real.cos φ +
              (-2 * ρ ^ 2 * s * μ * c 0) * Real.sin φ +
              (ρ ^ 4 * s ^ 2 * μ ^ 2) * Real.cos φ ^ 2 +
              (ρ ^ 4 * s ^ 2 * μ ^ 2) * Real.sin φ ^ 2 := fun φ => by
          simp only [m37_vecSqNorm_expand, Pi.sub_apply, (hu_pt φ).1, (hu_pt φ).2.1, (hu_pt φ).2.2]
          ring
        fin_cases a <;> fin_cases b <;> try (exfalso; revert hab; decide)
        all_goals (dsimp only; simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk,
          Fin.isValue, Fin.reduceEq, and_self, and_false, false_and, ↓reduceIte])
        · have hpt : ∀ φ : ℝ,
              ρ ^ 2 * ((m37_a2_u (sphPoint ρ μ φ) - c) 0 * (m37_a2_u (sphPoint ρ μ φ) - c) 0 -
                vecSqNorm (m37_a2_u (sphPoint ρ μ φ) - c) / 3 * 1) =
              (ρ ^ 2 * (c 0 ^ 2 - vecSqNorm c / 3) + (2 / 3 : ℝ) * ρ ^ 4 * μ ^ 2 * c 1 - (1 / 3 : ℝ) * ρ ^ 6 * μ ^ 4) * 1 +
              (-(2 / 3 : ℝ) * ρ ^ 6 * s * μ ^ 3 + (2 / 3 : ℝ) * ρ ^ 4 * s * μ * c 1) * Real.cos φ +
              (-(4 / 3 : ℝ) * ρ ^ 4 * s * μ * c 0) * Real.sin φ +
              (-(1 / 3 : ℝ) * ρ ^ 6 * s ^ 2 * μ ^ 2) * Real.cos φ ^ 2 +
              ((2 / 3 : ℝ) * ρ ^ 6 * s ^ 2 * μ ^ 2) * Real.sin φ ^ 2 +
              0 * (Real.cos φ * Real.sin φ) + 0 * Real.cos φ ^ 3 + 0 * Real.sin φ ^ 3 +
              0 * (Real.cos φ ^ 2 * Real.sin φ) + 0 * (Real.cos φ * Real.sin φ ^ 2) +
              0 * Real.cos φ ^ 4 + 0 * Real.sin φ ^ 4 + 0 * (Real.cos φ ^ 2 * Real.sin φ ^ 2) +
              0 * (Real.cos φ ^ 3 * Real.sin φ) + 0 * (Real.cos φ * Real.sin φ ^ 3) := fun φ => by
            simp only [Pi.sub_apply, (hu_pt φ).1, hsq_u φ]; ring
          simp_rw [hpt]; rw [m37_int_trig15_2pi, hs2, m37_vecSqNorm_expand]; ring
        · have hpt : ∀ φ : ℝ,
              ρ ^ 2 * ((m37_a2_u (sphPoint ρ μ φ) - c) 0 * (m37_a2_u (sphPoint ρ μ φ) - c) 1 -
                vecSqNorm (m37_a2_u (sphPoint ρ μ φ) - c) / 3 * 0) =
              (ρ ^ 2 * c 0 * c 1 - ρ ^ 4 * μ ^ 2 * c 0) * 1 +
              (-ρ ^ 4 * s * μ * c 0) * Real.cos φ +
              (ρ ^ 6 * s * μ ^ 3 - ρ ^ 4 * s * μ * c 1) * Real.sin φ +
              0 * Real.cos φ ^ 2 + 0 * Real.sin φ ^ 2 +
              (ρ ^ 6 * s ^ 2 * μ ^ 2) * (Real.cos φ * Real.sin φ) +
              0 * Real.cos φ ^ 3 + 0 * Real.sin φ ^ 3 +
              0 * (Real.cos φ ^ 2 * Real.sin φ) + 0 * (Real.cos φ * Real.sin φ ^ 2) +
              0 * Real.cos φ ^ 4 + 0 * Real.sin φ ^ 4 + 0 * (Real.cos φ ^ 2 * Real.sin φ ^ 2) +
              0 * (Real.cos φ ^ 3 * Real.sin φ) + 0 * (Real.cos φ * Real.sin φ ^ 3) := fun φ => by
            simp only [Pi.sub_apply, (hu_pt φ).1, (hu_pt φ).2.1]; ring
          simp_rw [hpt]; rw [m37_int_trig15_2pi]; ring
        · have hpt : ∀ φ : ℝ,
              ρ ^ 2 * ((m37_a2_u (sphPoint ρ μ φ) - c) 0 * (m37_a2_u (sphPoint ρ μ φ) - c) 2 -
                vecSqNorm (m37_a2_u (sphPoint ρ μ φ) - c) / 3 * 0) =
              (ρ ^ 2 * c 0 * c 2) * 1 + 0 * Real.cos φ +
              (-ρ ^ 4 * s * μ * c 2) * Real.sin φ +
              0 * Real.cos φ ^ 2 + 0 * Real.sin φ ^ 2 + 0 * (Real.cos φ * Real.sin φ) +
              0 * Real.cos φ ^ 3 + 0 * Real.sin φ ^ 3 +
              0 * (Real.cos φ ^ 2 * Real.sin φ) + 0 * (Real.cos φ * Real.sin φ ^ 2) +
              0 * Real.cos φ ^ 4 + 0 * Real.sin φ ^ 4 + 0 * (Real.cos φ ^ 2 * Real.sin φ ^ 2) +
              0 * (Real.cos φ ^ 3 * Real.sin φ) + 0 * (Real.cos φ * Real.sin φ ^ 3) := fun φ => by
            simp only [Pi.sub_apply, (hu_pt φ).1, (hu_pt φ).2.2]; ring
          simp_rw [hpt]; rw [m37_int_trig15_2pi]; ring
        · have hpt : ∀ φ : ℝ,
              ρ ^ 2 * ((m37_a2_u (sphPoint ρ μ φ) - c) 1 * (m37_a2_u (sphPoint ρ μ φ) - c) 1 -
                vecSqNorm (m37_a2_u (sphPoint ρ μ φ) - c) / 3 * 1) =
              (ρ ^ 2 * (c 1 ^ 2 - vecSqNorm c / 3) - (4 / 3 : ℝ) * ρ ^ 4 * μ ^ 2 * c 1 + (2 / 3 : ℝ) * ρ ^ 6 * μ ^ 4) * 1 +
              ((4 / 3 : ℝ) * ρ ^ 6 * s * μ ^ 3 - (4 / 3 : ℝ) * ρ ^ 4 * s * μ * c 1) * Real.cos φ +
              ((2 / 3 : ℝ) * ρ ^ 4 * s * μ * c 0) * Real.sin φ +
              ((2 / 3 : ℝ) * ρ ^ 6 * s ^ 2 * μ ^ 2) * Real.cos φ ^ 2 +
              (-(1 / 3 : ℝ) * ρ ^ 6 * s ^ 2 * μ ^ 2) * Real.sin φ ^ 2 +
              0 * (Real.cos φ * Real.sin φ) + 0 * Real.cos φ ^ 3 + 0 * Real.sin φ ^ 3 +
              0 * (Real.cos φ ^ 2 * Real.sin φ) + 0 * (Real.cos φ * Real.sin φ ^ 2) +
              0 * Real.cos φ ^ 4 + 0 * Real.sin φ ^ 4 + 0 * (Real.cos φ ^ 2 * Real.sin φ ^ 2) +
              0 * (Real.cos φ ^ 3 * Real.sin φ) + 0 * (Real.cos φ * Real.sin φ ^ 3) := fun φ => by
            simp only [Pi.sub_apply, (hu_pt φ).2.1, hsq_u φ]; ring
          simp_rw [hpt]; rw [m37_int_trig15_2pi, hs2, m37_vecSqNorm_expand]; ring
        · have hpt : ∀ φ : ℝ,
              ρ ^ 2 * ((m37_a2_u (sphPoint ρ μ φ) - c) 1 * (m37_a2_u (sphPoint ρ μ φ) - c) 2 -
                vecSqNorm (m37_a2_u (sphPoint ρ μ φ) - c) / 3 * 0) =
              (ρ ^ 2 * c 1 * c 2 - ρ ^ 4 * μ ^ 2 * c 2) * 1 +
              (-ρ ^ 4 * s * μ * c 2) * Real.cos φ + 0 * Real.sin φ +
              0 * Real.cos φ ^ 2 + 0 * Real.sin φ ^ 2 + 0 * (Real.cos φ * Real.sin φ) +
              0 * Real.cos φ ^ 3 + 0 * Real.sin φ ^ 3 +
              0 * (Real.cos φ ^ 2 * Real.sin φ) + 0 * (Real.cos φ * Real.sin φ ^ 2) +
              0 * Real.cos φ ^ 4 + 0 * Real.sin φ ^ 4 + 0 * (Real.cos φ ^ 2 * Real.sin φ ^ 2) +
              0 * (Real.cos φ ^ 3 * Real.sin φ) + 0 * (Real.cos φ * Real.sin φ ^ 3) := fun φ => by
            simp only [Pi.sub_apply, (hu_pt φ).2.1, (hu_pt φ).2.2]; ring
          simp_rw [hpt]; rw [m37_int_trig15_2pi]; ring
        · have hpt : ∀ φ : ℝ,
              ρ ^ 2 * ((m37_a2_u (sphPoint ρ μ φ) - c) 2 * (m37_a2_u (sphPoint ρ μ φ) - c) 2 -
                vecSqNorm (m37_a2_u (sphPoint ρ μ φ) - c) / 3 * 1) =
              (ρ ^ 2 * (c 2 ^ 2 - vecSqNorm c / 3) + (2 / 3 : ℝ) * ρ ^ 4 * μ ^ 2 * c 1 - (1 / 3 : ℝ) * ρ ^ 6 * μ ^ 4) * 1 +
              (-(2 / 3 : ℝ) * ρ ^ 6 * s * μ ^ 3 + (2 / 3 : ℝ) * ρ ^ 4 * s * μ * c 1) * Real.cos φ +
              ((2 / 3 : ℝ) * ρ ^ 4 * s * μ * c 0) * Real.sin φ +
              (-(1 / 3 : ℝ) * ρ ^ 6 * s ^ 2 * μ ^ 2) * Real.cos φ ^ 2 +
              (-(1 / 3 : ℝ) * ρ ^ 6 * s ^ 2 * μ ^ 2) * Real.sin φ ^ 2 +
              0 * (Real.cos φ * Real.sin φ) + 0 * Real.cos φ ^ 3 + 0 * Real.sin φ ^ 3 +
              0 * (Real.cos φ ^ 2 * Real.sin φ) + 0 * (Real.cos φ * Real.sin φ ^ 2) +
              0 * Real.cos φ ^ 4 + 0 * Real.sin φ ^ 4 + 0 * (Real.cos φ ^ 2 * Real.sin φ ^ 2) +
              0 * (Real.cos φ ^ 3 * Real.sin φ) + 0 * (Real.cos φ * Real.sin φ ^ 3) := fun φ => by
            simp only [Pi.sub_apply, (hu_pt φ).2.2, hsq_u φ]; ring
          simp_rw [hpt]; rw [m37_int_trig15_2pi, hs2, m37_vecSqNorm_expand]; ring
      rw [intervalIntegral.integral_congr hμ]
      fin_cases a <;> fin_cases b <;> try (exfalso; revert hab; decide)
      all_goals (dsimp only; simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk,
        Fin.isValue, Fin.reduceEq, and_self, and_false, false_and, or_self,
        true_or, ↓reduceIte, m37_vecSqNorm_expand])
      · have hrew : (fun μ : ℝ => Real.pi * ((4 / 3 : ℝ) * ρ ^ 2 * c 0 ^ 2 -
            (2 / 3 : ℝ) * ρ ^ 2 * c 1 ^ 2 - (2 / 3 : ℝ) * ρ ^ 2 * c 2 ^ 2 +
            (4 / 3 : ℝ) * ρ ^ 4 * μ ^ 2 * c 1 + (1 / 3 : ℝ) * ρ ^ 6 * μ ^ 2 - ρ ^ 6 * μ ^ 4)) =
            fun μ => (Real.pi * ((4 / 3 : ℝ) * ρ ^ 2 * c 0 ^ 2 - (2 / 3 : ℝ) * ρ ^ 2 * c 1 ^ 2 -
              (2 / 3 : ℝ) * ρ ^ 2 * c 2 ^ 2)) + 0 * μ +
              (Real.pi * ((4 / 3 : ℝ) * ρ ^ 4 * c 1 + (1 / 3 : ℝ) * ρ ^ 6)) * μ ^ 2 +
              0 * μ ^ 3 + (-Real.pi * ρ ^ 6) * μ ^ 4 := by funext μ; ring
        rw [hrew, m37_int_poly4_mu]; ring
      · have hrew : (fun μ : ℝ => Real.pi * (2 * ρ ^ 2 * c 0 * c 1 - 2 * ρ ^ 4 * μ ^ 2 * c 0)) =
            fun μ => (2 * Real.pi * ρ ^ 2 * c 0 * c 1) + 0 * μ +
              (-2 * Real.pi * ρ ^ 4 * c 0) * μ ^ 2 + 0 * μ ^ 3 + 0 * μ ^ 4 := by funext μ; ring
        rw [hrew, m37_int_poly4_mu]; ring
      · have hrew : (fun μ : ℝ => Real.pi * (2 * ρ ^ 2 * c 0 * c 2)) =
            fun μ => (2 * Real.pi * ρ ^ 2 * c 0 * c 2) + 0 * μ + 0 * μ ^ 2 + 0 * μ ^ 3 + 0 * μ ^ 4 := by
          funext μ; ring
        rw [hrew, m37_int_poly4_mu]; ring
      · have hrew : (fun μ : ℝ => Real.pi * (-(2 / 3 : ℝ) * ρ ^ 2 * c 0 ^ 2 +
            (4 / 3 : ℝ) * ρ ^ 2 * c 1 ^ 2 - (2 / 3 : ℝ) * ρ ^ 2 * c 2 ^ 2 -
            (8 / 3 : ℝ) * ρ ^ 4 * μ ^ 2 * c 1 + (1 / 3 : ℝ) * ρ ^ 6 * μ ^ 2 + ρ ^ 6 * μ ^ 4)) =
            fun μ => (Real.pi * (-(2 / 3 : ℝ) * ρ ^ 2 * c 0 ^ 2 + (4 / 3 : ℝ) * ρ ^ 2 * c 1 ^ 2 -
              (2 / 3 : ℝ) * ρ ^ 2 * c 2 ^ 2)) + 0 * μ +
              (Real.pi * (-(8 / 3 : ℝ) * ρ ^ 4 * c 1 + (1 / 3 : ℝ) * ρ ^ 6)) * μ ^ 2 +
              0 * μ ^ 3 + (Real.pi * ρ ^ 6) * μ ^ 4 := by funext μ; ring
        rw [hrew, m37_int_poly4_mu]; ring
      · have hrew : (fun μ : ℝ => Real.pi * (2 * ρ ^ 2 * c 1 * c 2 - 2 * ρ ^ 4 * μ ^ 2 * c 2)) =
            fun μ => (2 * Real.pi * ρ ^ 2 * c 1 * c 2) + 0 * μ +
              (-2 * Real.pi * ρ ^ 4 * c 2) * μ ^ 2 + 0 * μ ^ 3 + 0 * μ ^ 4 := by funext μ; ring
        rw [hrew, m37_int_poly4_mu]; ring
      · have hrew : (fun μ : ℝ => Real.pi * (-(2 / 3 : ℝ) * ρ ^ 2 * c 0 ^ 2 -
            (2 / 3 : ℝ) * ρ ^ 2 * c 1 ^ 2 + (4 / 3 : ℝ) * ρ ^ 2 * c 2 ^ 2 +
            (4 / 3 : ℝ) * ρ ^ 4 * μ ^ 2 * c 1 - (2 / 3 : ℝ) * ρ ^ 6 * μ ^ 2)) =
            fun μ => (Real.pi * (-(2 / 3 : ℝ) * ρ ^ 2 * c 0 ^ 2 - (2 / 3 : ℝ) * ρ ^ 2 * c 1 ^ 2 +
              (4 / 3 : ℝ) * ρ ^ 2 * c 2 ^ 2)) + 0 * μ +
              (Real.pi * ((4 / 3 : ℝ) * ρ ^ 4 * c 1 - (2 / 3 : ℝ) * ρ ^ 6)) * μ ^ 2 +
              0 * μ ^ 3 + 0 * μ ^ 4 := by funext μ; ring
        rw [hrew, m37_int_poly4_mu]; ring
    rw [intervalIntegral.integral_congr hρ,
      intervalIntegral.integral_add
        ((Continuous.intervalIntegrable (by fun_prop) _ _).add
          (Continuous.intervalIntegrable (by fun_prop) _ _))
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
      intervalIntegral.integral_const_mul,
      m37_int_pow_ab 0 R 2, m37_int_pow_ab 0 R 4, m37_int_pow_ab 0 R 6]
    fin_cases a <;> fin_cases b <;> try (exfalso; revert hab; decide)
    all_goals (dsimp only; simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk,
      Fin.isValue, Fin.reduceEq, and_self, and_false, false_and, or_self,
      true_or, ↓reduceIte]; norm_num; ring)
  rcases lt_trichotomy a b with hab | rfl | hba
  · exact hupper R c a b hR (le_of_lt hab)
  · exact hupper R c a a hR le_rfl
  · rw [m37_keTensorBall_sym R _ a b, hupper R c b a hR (le_of_lt hba)]
    fin_cases a <;> fin_cases b <;> try (exfalso; revert hba; decide)
    all_goals (dsimp only; simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk,
      Fin.isValue, Fin.reduceEq, and_self, and_false, false_and, or_self, or_true,
      true_or, ↓reduceIte]; ring)

private lemma m37_a2_flux_00 (R : ℝ) (c : Vec3) (hR : 0 < R) :
    quadBoundaryFlux R (fun p => m37_a2_u p - c) m37_a2_gradU 0 0 =
      quadMomentBall R m37_a2_q2 0 0 + 2 * keTensorBall R (fun p => m37_a2_u p - c) 0 0 := by
  rw [m37_a2_qmom_val R 0 0 hR, m37_a2_ke_val R c 0 0 hR]
  simp only [quadBoundaryFlux, Matrix.of_apply, Fin.reduceEq, and_self, ↓reduceIte, m37_vecSqNorm_expand]
  have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
      (∫ φ in (0 : ℝ)..(2 * Real.pi),
        R ^ 2 * (-quadWeight (sphPoint R μ φ) 0 0 *
            vecDot (m37_a2_gradU (sphPoint R μ φ) *ᵥ (m37_a2_u (sphPoint R μ φ) - c)) (sphUnitVec μ φ) +
          (sphPoint R μ φ 0 * (m37_a2_u (sphPoint R μ φ) - c) 0 +
            sphPoint R μ φ 0 * (m37_a2_u (sphPoint R μ φ) - c) 0 -
            (2 / 3 : ℝ) * vecDot (sphPoint R μ φ) (m37_a2_u (sphPoint R μ φ) - c) * 1) *
            vecDot (m37_a2_u (sphPoint R μ φ) - c) (sphUnitVec μ φ))) =
      (Real.pi * ((-2 / 3 : ℝ) * R ^ 3 * c 1 ^ 2 + (4 / 3 : ℝ) * R ^ 3 * c 0 ^ 2)) + (Real.pi * ((-4 / 3 : ℝ) * R ^ 3 * c 2 ^ 2 + (2 / 3 : ℝ) * R ^ 3 * c 1 ^ 2 + (-4 / 3 : ℝ) * R ^ 3 * c 0 ^ 2 + (4 / 3 : ℝ) * R ^ 5 * c 1)) * μ ^ 2 + (Real.pi * ((-4 / 3 : ℝ) * R ^ 5 * c 1)) * μ ^ 4 := by
    intro μ hμ
    have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
    set s := Real.sqrt (1 - μ ^ 2)
    have hs2 : s ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith only [hμ'.1, hμ'.2])
    have hs4 : s ^ 4 = (1 - μ ^ 2) ^ 2 := by calc s ^ 4 = (s ^ 2) ^ 2 := by ring
      _ = (1 - μ ^ 2) ^ 2 := by rw [hs2]
    have hpt : ∀ φ : ℝ,
        R ^ 2 * (-quadWeight (sphPoint R μ φ) 0 0 *
            vecDot (m37_a2_gradU (sphPoint R μ φ) *ᵥ (m37_a2_u (sphPoint R μ φ) - c)) (sphUnitVec μ φ) +
          (sphPoint R μ φ 0 * (m37_a2_u (sphPoint R μ φ) - c) 0 +
            sphPoint R μ φ 0 * (m37_a2_u (sphPoint R μ φ) - c) 0 -
            (2 / 3 : ℝ) * vecDot (sphPoint R μ φ) (m37_a2_u (sphPoint R μ φ) - c) * 1) *
            vecDot (m37_a2_u (sphPoint R μ φ) - c) (sphUnitVec μ φ)) =
        ((-2 / 3 : ℝ) * R ^ 3 * μ ^ 2 * c 2 ^ 2) * 1 +
          ((2 / 3 : ℝ) * R ^ 3 * μ * s * c 0 * c 2 + (-1 / 3 : ℝ) * R ^ 5 * μ * s * c 1 + (1 / 3 : ℝ) * R ^ 7 * μ ^ 3 * s) * Real.cos φ +
          ((-4 / 3 : ℝ) * R ^ 3 * μ * s * c 1 * c 2 + (-2 / 3 : ℝ) * R ^ 5 * μ * s * c 2 + (-1 / 3 : ℝ) * R ^ 5 * μ * s * c 0 + (4 / 3 : ℝ) * R ^ 5 * μ ^ 3 * s * c 2) * Real.sin φ +
          ((4 / 3 : ℝ) * R ^ 3 * s ^ 2 * c 0 ^ 2 + (1 / 3 : ℝ) * R ^ 7 * μ ^ 2 * s ^ 2) * Real.cos φ ^ 2 +
          ((-2 / 3 : ℝ) * R ^ 3 * s ^ 2 * c 1 ^ 2 + (4 / 3 : ℝ) * R ^ 5 * μ ^ 2 * s ^ 2 * c 1 + (1 / 3 : ℝ) * R ^ 7 * μ ^ 2 * s ^ 2 + (-2 / 3 : ℝ) * R ^ 7 * μ ^ 4 * s ^ 2) * Real.sin φ ^ 2 +
          ((2 / 3 : ℝ) * R ^ 3 * s ^ 2 * c 0 * c 1 + (-2 / 3 : ℝ) * R ^ 5 * s ^ 2 * c 2 + (2 / 3 : ℝ) * R ^ 5 * μ ^ 2 * s ^ 2 * c 2 + (-2 / 3 : ℝ) * R ^ 5 * μ ^ 2 * s ^ 2 * c 0) * (Real.cos φ * Real.sin φ) +
          (R ^ 5 * μ * s ^ 3 * c 1 + -R ^ 7 * μ ^ 3 * s ^ 3) * Real.cos φ ^ 3 +
          0 * Real.sin φ ^ 3 +
          (2 * R ^ 5 * μ * s ^ 3 * c 2 + (-7 / 3 : ℝ) * R ^ 5 * μ * s ^ 3 * c 0) * (Real.cos φ ^ 2 * Real.sin φ) +
          ((2 / 3 : ℝ) * R ^ 5 * μ * s ^ 3 * c 1 + (-2 / 3 : ℝ) * R ^ 7 * μ ^ 3 * s ^ 3) * (Real.cos φ * Real.sin φ ^ 2) +
          (-R ^ 7 * μ ^ 2 * s ^ 4) * Real.cos φ ^ 4 +
          0 * Real.sin φ ^ 4 +
          ((1 / 3 : ℝ) * R ^ 7 * μ ^ 2 * s ^ 4) * (Real.cos φ ^ 2 * Real.sin φ ^ 2) +
          (2 * R ^ 5 * s ^ 4 * c 2) * (Real.cos φ ^ 3 * Real.sin φ) +
          0 * (Real.cos φ * Real.sin φ ^ 3) := fun φ => by
        unfold quadWeight; dsimp only [Matrix.of_apply]
        rw [m37_sphPoint_sqNorm R hμ φ]
        simp only [↓reduceIte, mul_one, m37_vecDot_expand, Matrix.mulVec, dotProduct,
          Fin.sum_univ_three, Pi.sub_apply, m37_a2_u, m37_a2_gradU, Matrix.of_apply,
          sphPoint, sphUnitVec, Matrix.cons_val_zero, Matrix.cons_val_one,
          Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, s]
        ring
    simp_rw [hpt]; rw [m37_int_trig15_2pi, hs2, hs4]; ring
  rw [intervalIntegral.integral_congr hμ]
  have hrew : (fun μ : ℝ => (Real.pi * ((-2 / 3 : ℝ) * R ^ 3 * c 1 ^ 2 + (4 / 3 : ℝ) * R ^ 3 * c 0 ^ 2)) + (Real.pi * ((-4 / 3 : ℝ) * R ^ 3 * c 2 ^ 2 + (2 / 3 : ℝ) * R ^ 3 * c 1 ^ 2 + (-4 / 3 : ℝ) * R ^ 3 * c 0 ^ 2 + (4 / 3 : ℝ) * R ^ 5 * c 1)) * μ ^ 2 + (Real.pi * ((-4 / 3 : ℝ) * R ^ 5 * c 1)) * μ ^ 4) =
      fun μ => (Real.pi * ((-2 / 3 : ℝ) * R ^ 3 * c 1 ^ 2 + (4 / 3 : ℝ) * R ^ 3 * c 0 ^ 2)) + 0 * μ + (Real.pi * ((-4 / 3 : ℝ) * R ^ 3 * c 2 ^ 2 + (2 / 3 : ℝ) * R ^ 3 * c 1 ^ 2 + (-4 / 3 : ℝ) * R ^ 3 * c 0 ^ 2 + (4 / 3 : ℝ) * R ^ 5 * c 1)) * μ ^ 2 + 0 * μ ^ 3 + (Real.pi * ((-4 / 3 : ℝ) * R ^ 5 * c 1)) * μ ^ 4 := by funext μ; ring
  rw [hrew, m37_int_poly4_mu]; ring

private lemma m37_a2_flux_01 (R : ℝ) (c : Vec3) (hR : 0 < R) :
    quadBoundaryFlux R (fun p => m37_a2_u p - c) m37_a2_gradU 0 1 =
      quadMomentBall R m37_a2_q2 0 1 + 2 * keTensorBall R (fun p => m37_a2_u p - c) 0 1 := by
  rw [m37_a2_qmom_val R 0 1 hR, m37_a2_ke_val R c 0 1 hR]
  simp only [quadBoundaryFlux, Matrix.of_apply, Fin.reduceEq, and_self, and_false, false_and, true_or, ↓reduceIte]
  have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
      (∫ φ in (0 : ℝ)..(2 * Real.pi),
        R ^ 2 * (-quadWeight (sphPoint R μ φ) 0 1 *
            vecDot (m37_a2_gradU (sphPoint R μ φ) *ᵥ (m37_a2_u (sphPoint R μ φ) - c)) (sphUnitVec μ φ) +
          (sphPoint R μ φ 1 * (m37_a2_u (sphPoint R μ φ) - c) 0 +
            sphPoint R μ φ 0 * (m37_a2_u (sphPoint R μ φ) - c) 1 -
            (2 / 3 : ℝ) * vecDot (sphPoint R μ φ) (m37_a2_u (sphPoint R μ φ) - c) * 0) *
            vecDot (m37_a2_u (sphPoint R μ φ) - c) (sphUnitVec μ φ))) =
      (Real.pi * (2 * R ^ 3 * c 0 * c 1 + (1 / 2 : ℝ) * R ^ 5 * c 2)) + (Real.pi * (-2 * R ^ 3 * c 0 * c 1 + -3 * R ^ 5 * c 2 + -2 * R ^ 5 * c 0)) * μ ^ 2 + (Real.pi * ((5 / 2 : ℝ) * R ^ 5 * c 2 + 2 * R ^ 5 * c 0)) * μ ^ 4 := by
    intro μ hμ
    have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
    set s := Real.sqrt (1 - μ ^ 2)
    have hs2 : s ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith only [hμ'.1, hμ'.2])
    have hs4 : s ^ 4 = (1 - μ ^ 2) ^ 2 := by calc s ^ 4 = (s ^ 2) ^ 2 := by ring
      _ = (1 - μ ^ 2) ^ 2 := by rw [hs2]
    have hpt : ∀ φ : ℝ,
        R ^ 2 * (-quadWeight (sphPoint R μ φ) 0 1 *
            vecDot (m37_a2_gradU (sphPoint R μ φ) *ᵥ (m37_a2_u (sphPoint R μ φ) - c)) (sphUnitVec μ φ) +
          (sphPoint R μ φ 1 * (m37_a2_u (sphPoint R μ φ) - c) 0 +
            sphPoint R μ φ 0 * (m37_a2_u (sphPoint R μ φ) - c) 1 -
            (2 / 3 : ℝ) * vecDot (sphPoint R μ φ) (m37_a2_u (sphPoint R μ φ) - c) * 0) *
            vecDot (m37_a2_u (sphPoint R μ φ) - c) (sphUnitVec μ φ)) =
        0 * 1 +
          (R ^ 3 * μ * s * c 1 * c 2 + -R ^ 5 * μ ^ 3 * s * c 2) * Real.cos φ +
          (R ^ 3 * μ * s * c 0 * c 2) * Real.sin φ +
          (R ^ 3 * s ^ 2 * c 0 * c 1 + -R ^ 5 * μ ^ 2 * s ^ 2 * c 2 + -R ^ 5 * μ ^ 2 * s ^ 2 * c 0) * Real.cos φ ^ 2 +
          (R ^ 3 * s ^ 2 * c 0 * c 1 + -R ^ 5 * μ ^ 2 * s ^ 2 * c 2 + -R ^ 5 * μ ^ 2 * s ^ 2 * c 0) * Real.sin φ ^ 2 +
          (R ^ 3 * s ^ 2 * c 1 ^ 2 + R ^ 3 * s ^ 2 * c 0 ^ 2 + -2 * R ^ 5 * μ ^ 2 * s ^ 2 * c 1 + R ^ 7 * μ ^ 4 * s ^ 2) * (Real.cos φ * Real.sin φ) +
          (-R ^ 5 * μ * s ^ 3 * c 0) * Real.cos φ ^ 3 +
          (-R ^ 5 * μ * s ^ 3 * c 1 + R ^ 7 * μ ^ 3 * s ^ 3) * Real.sin φ ^ 3 +
          (-2 * R ^ 5 * μ * s ^ 3 * c 1 + 2 * R ^ 7 * μ ^ 3 * s ^ 3) * (Real.cos φ ^ 2 * Real.sin φ) +
          (2 * R ^ 5 * μ * s ^ 3 * c 2 + -2 * R ^ 5 * μ * s ^ 3 * c 0) * (Real.cos φ * Real.sin φ ^ 2) +
          0 * Real.cos φ ^ 4 +
          0 * Real.sin φ ^ 4 +
          (2 * R ^ 5 * s ^ 4 * c 2) * (Real.cos φ ^ 2 * Real.sin φ ^ 2) +
          (R ^ 7 * μ ^ 2 * s ^ 4) * (Real.cos φ ^ 3 * Real.sin φ) +
          (R ^ 7 * μ ^ 2 * s ^ 4) * (Real.cos φ * Real.sin φ ^ 3) := fun φ => by
        simp only [quadWeight, Matrix.of_apply, Fin.reduceEq, ↓reduceIte, mul_zero, sub_zero,
          m37_vecDot_expand, Matrix.mulVec, dotProduct, Fin.sum_univ_three, Pi.sub_apply,
          m37_a2_u, m37_a2_gradU, sphPoint, sphUnitVec, Matrix.cons_val_zero, Matrix.cons_val_one,
          Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, s]
        ring
    simp_rw [hpt]; rw [m37_int_trig15_2pi, hs2, hs4]; ring
  rw [intervalIntegral.integral_congr hμ]
  have hrew : (fun μ : ℝ => (Real.pi * (2 * R ^ 3 * c 0 * c 1 + (1 / 2 : ℝ) * R ^ 5 * c 2)) + (Real.pi * (-2 * R ^ 3 * c 0 * c 1 + -3 * R ^ 5 * c 2 + -2 * R ^ 5 * c 0)) * μ ^ 2 + (Real.pi * ((5 / 2 : ℝ) * R ^ 5 * c 2 + 2 * R ^ 5 * c 0)) * μ ^ 4) =
      fun μ => (Real.pi * (2 * R ^ 3 * c 0 * c 1 + (1 / 2 : ℝ) * R ^ 5 * c 2)) + 0 * μ + (Real.pi * (-2 * R ^ 3 * c 0 * c 1 + -3 * R ^ 5 * c 2 + -2 * R ^ 5 * c 0)) * μ ^ 2 + 0 * μ ^ 3 + (Real.pi * ((5 / 2 : ℝ) * R ^ 5 * c 2 + 2 * R ^ 5 * c 0)) * μ ^ 4 := by funext μ; ring
  rw [hrew, m37_int_poly4_mu]; ring

private lemma m37_a2_flux_02 (R : ℝ) (c : Vec3) (hR : 0 < R) :
    quadBoundaryFlux R (fun p => m37_a2_u p - c) m37_a2_gradU 0 2 =
      quadMomentBall R m37_a2_q2 0 2 + 2 * keTensorBall R (fun p => m37_a2_u p - c) 0 2 := by
  rw [m37_a2_qmom_val R 0 2 hR, m37_a2_ke_val R c 0 2 hR]
  simp only [quadBoundaryFlux, Matrix.of_apply, Fin.reduceEq, and_false, false_and, or_self, ↓reduceIte]
  have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
      (∫ φ in (0 : ℝ)..(2 * Real.pi),
        R ^ 2 * (-quadWeight (sphPoint R μ φ) 0 2 *
            vecDot (m37_a2_gradU (sphPoint R μ φ) *ᵥ (m37_a2_u (sphPoint R μ φ) - c)) (sphUnitVec μ φ) +
          (sphPoint R μ φ 2 * (m37_a2_u (sphPoint R μ φ) - c) 0 +
            sphPoint R μ φ 0 * (m37_a2_u (sphPoint R μ φ) - c) 2 -
            (2 / 3 : ℝ) * vecDot (sphPoint R μ φ) (m37_a2_u (sphPoint R μ φ) - c) * 0) *
            vecDot (m37_a2_u (sphPoint R μ φ) - c) (sphUnitVec μ φ))) =
      (Real.pi * (R ^ 3 * c 0 * c 2)) + (Real.pi * (R ^ 3 * c 0 * c 2)) * μ ^ 2 := by
    intro μ hμ
    have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
    set s := Real.sqrt (1 - μ ^ 2)
    have hs2 : s ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith only [hμ'.1, hμ'.2])
    have hpt : ∀ φ : ℝ,
        R ^ 2 * (-quadWeight (sphPoint R μ φ) 0 2 *
            vecDot (m37_a2_gradU (sphPoint R μ φ) *ᵥ (m37_a2_u (sphPoint R μ φ) - c)) (sphUnitVec μ φ) +
          (sphPoint R μ φ 2 * (m37_a2_u (sphPoint R μ φ) - c) 0 +
            sphPoint R μ φ 0 * (m37_a2_u (sphPoint R μ φ) - c) 2 -
            (2 / 3 : ℝ) * vecDot (sphPoint R μ φ) (m37_a2_u (sphPoint R μ φ) - c) * 0) *
            vecDot (m37_a2_u (sphPoint R μ φ) - c) (sphUnitVec μ φ)) =
        (R ^ 3 * μ ^ 2 * c 0 * c 2) * 1 +
          (R ^ 3 * μ * s * c 2 ^ 2 + R ^ 3 * μ * s * c 0 ^ 2) * Real.cos φ +
          (R ^ 3 * μ * s * c 0 * c 1 + -R ^ 5 * μ ^ 3 * s * c 2 + -R ^ 5 * μ ^ 3 * s * c 0) * Real.sin φ +
          (R ^ 3 * s ^ 2 * c 0 * c 2 + R ^ 5 * μ ^ 2 * s ^ 2 * c 1 + -R ^ 7 * μ ^ 4 * s ^ 2) * Real.cos φ ^ 2 +
          (-R ^ 5 * μ ^ 2 * s ^ 2 * c 1 + R ^ 7 * μ ^ 4 * s ^ 2) * Real.sin φ ^ 2 +
          (R ^ 3 * s ^ 2 * c 1 * c 2 + R ^ 5 * μ ^ 2 * s ^ 2 * c 2 + -2 * R ^ 5 * μ ^ 2 * s ^ 2 * c 0) * (Real.cos φ * Real.sin φ) +
          (-R ^ 7 * μ ^ 3 * s ^ 3) * Real.cos φ ^ 3 +
          0 * Real.sin φ ^ 3 +
          0 * (Real.cos φ ^ 2 * Real.sin φ) +
          (R ^ 7 * μ ^ 3 * s ^ 3) * (Real.cos φ * Real.sin φ ^ 2) +
          0 * Real.cos φ ^ 4 +
          0 * Real.sin φ ^ 4 +
          0 * (Real.cos φ ^ 2 * Real.sin φ ^ 2) +
          0 * (Real.cos φ ^ 3 * Real.sin φ) +
          0 * (Real.cos φ * Real.sin φ ^ 3) := fun φ => by
        simp only [quadWeight, Matrix.of_apply, Fin.reduceEq, ↓reduceIte, mul_zero, sub_zero,
          m37_vecDot_expand, Matrix.mulVec, dotProduct, Fin.sum_univ_three, Pi.sub_apply,
          m37_a2_u, m37_a2_gradU, sphPoint, sphUnitVec, Matrix.cons_val_zero, Matrix.cons_val_one,
          Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, s]
        ring
    simp_rw [hpt]; rw [m37_int_trig15_2pi, hs2]; ring
  rw [intervalIntegral.integral_congr hμ]
  have hrew : (fun μ : ℝ => (Real.pi * (R ^ 3 * c 0 * c 2)) + (Real.pi * (R ^ 3 * c 0 * c 2)) * μ ^ 2) =
      fun μ => (Real.pi * (R ^ 3 * c 0 * c 2)) + 0 * μ + (Real.pi * (R ^ 3 * c 0 * c 2)) * μ ^ 2 + 0 * μ ^ 3 + (Real.pi * 0) * μ ^ 4 := by funext μ; ring
  rw [hrew, m37_int_poly4_mu]; ring

private lemma m37_a2_flux_11 (R : ℝ) (c : Vec3) (hR : 0 < R) :
    quadBoundaryFlux R (fun p => m37_a2_u p - c) m37_a2_gradU 1 1 =
      quadMomentBall R m37_a2_q2 1 1 + 2 * keTensorBall R (fun p => m37_a2_u p - c) 1 1 := by
  rw [m37_a2_qmom_val R 1 1 hR, m37_a2_ke_val R c 1 1 hR]
  simp only [quadBoundaryFlux, Matrix.of_apply, Fin.reduceEq, and_self, ↓reduceIte, m37_vecSqNorm_expand]
  have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
      (∫ φ in (0 : ℝ)..(2 * Real.pi),
        R ^ 2 * (-quadWeight (sphPoint R μ φ) 1 1 *
            vecDot (m37_a2_gradU (sphPoint R μ φ) *ᵥ (m37_a2_u (sphPoint R μ φ) - c)) (sphUnitVec μ φ) +
          (sphPoint R μ φ 1 * (m37_a2_u (sphPoint R μ φ) - c) 1 +
            sphPoint R μ φ 1 * (m37_a2_u (sphPoint R μ φ) - c) 1 -
            (2 / 3 : ℝ) * vecDot (sphPoint R μ φ) (m37_a2_u (sphPoint R μ φ) - c) * 1) *
            vecDot (m37_a2_u (sphPoint R μ φ) - c) (sphUnitVec μ φ))) =
      (Real.pi * ((4 / 3 : ℝ) * R ^ 3 * c 1 ^ 2 + (-2 / 3 : ℝ) * R ^ 3 * c 0 ^ 2)) + (Real.pi * ((-4 / 3 : ℝ) * R ^ 3 * c 2 ^ 2 + (-4 / 3 : ℝ) * R ^ 3 * c 1 ^ 2 + (2 / 3 : ℝ) * R ^ 3 * c 0 ^ 2 + (-8 / 3 : ℝ) * R ^ 5 * c 1)) * μ ^ 2 + (Real.pi * ((8 / 3 : ℝ) * R ^ 5 * c 1 + 2 * R ^ 7)) * μ ^ 4 + (Real.pi * (-2 * R ^ 7)) * μ ^ 6 := by
    intro μ hμ
    have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
    set s := Real.sqrt (1 - μ ^ 2)
    have hs2 : s ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith only [hμ'.1, hμ'.2])
    have hs4 : s ^ 4 = (1 - μ ^ 2) ^ 2 := by calc s ^ 4 = (s ^ 2) ^ 2 := by ring
      _ = (1 - μ ^ 2) ^ 2 := by rw [hs2]
    have hpt : ∀ φ : ℝ,
        R ^ 2 * (-quadWeight (sphPoint R μ φ) 1 1 *
            vecDot (m37_a2_gradU (sphPoint R μ φ) *ᵥ (m37_a2_u (sphPoint R μ φ) - c)) (sphUnitVec μ φ) +
          (sphPoint R μ φ 1 * (m37_a2_u (sphPoint R μ φ) - c) 1 +
            sphPoint R μ φ 1 * (m37_a2_u (sphPoint R μ φ) - c) 1 -
            (2 / 3 : ℝ) * vecDot (sphPoint R μ φ) (m37_a2_u (sphPoint R μ φ) - c) * 1) *
            vecDot (m37_a2_u (sphPoint R μ φ) - c) (sphUnitVec μ φ)) =
        ((-2 / 3 : ℝ) * R ^ 3 * μ ^ 2 * c 2 ^ 2) * 1 +
          ((-4 / 3 : ℝ) * R ^ 3 * μ * s * c 0 * c 2 + (-1 / 3 : ℝ) * R ^ 5 * μ * s * c 1 + (1 / 3 : ℝ) * R ^ 7 * μ ^ 3 * s) * Real.cos φ +
          ((2 / 3 : ℝ) * R ^ 3 * μ * s * c 1 * c 2 + (-2 / 3 : ℝ) * R ^ 5 * μ * s * c 2 + (-1 / 3 : ℝ) * R ^ 5 * μ * s * c 0 + (-2 / 3 : ℝ) * R ^ 5 * μ ^ 3 * s * c 2) * Real.sin φ +
          ((-2 / 3 : ℝ) * R ^ 3 * s ^ 2 * c 0 ^ 2 + (1 / 3 : ℝ) * R ^ 7 * μ ^ 2 * s ^ 2) * Real.cos φ ^ 2 +
          ((4 / 3 : ℝ) * R ^ 3 * s ^ 2 * c 1 ^ 2 + (-8 / 3 : ℝ) * R ^ 5 * μ ^ 2 * s ^ 2 * c 1 + (1 / 3 : ℝ) * R ^ 7 * μ ^ 2 * s ^ 2 + (4 / 3 : ℝ) * R ^ 7 * μ ^ 4 * s ^ 2) * Real.sin φ ^ 2 +
          ((2 / 3 : ℝ) * R ^ 3 * s ^ 2 * c 0 * c 1 + (-2 / 3 : ℝ) * R ^ 5 * s ^ 2 * c 2 + (2 / 3 : ℝ) * R ^ 5 * μ ^ 2 * s ^ 2 * c 2 + (-2 / 3 : ℝ) * R ^ 5 * μ ^ 2 * s ^ 2 * c 0) * (Real.cos φ * Real.sin φ) +
          0 * Real.cos φ ^ 3 +
          (2 * R ^ 5 * μ * s ^ 3 * c 2 + R ^ 5 * μ * s ^ 3 * c 0) * Real.sin φ ^ 3 +
          ((2 / 3 : ℝ) * R ^ 5 * μ * s ^ 3 * c 0) * (Real.cos φ ^ 2 * Real.sin φ) +
          ((-7 / 3 : ℝ) * R ^ 5 * μ * s ^ 3 * c 1 + (7 / 3 : ℝ) * R ^ 7 * μ ^ 3 * s ^ 3) * (Real.cos φ * Real.sin φ ^ 2) +
          0 * Real.cos φ ^ 4 +
          (-R ^ 7 * μ ^ 2 * s ^ 4) * Real.sin φ ^ 4 +
          ((1 / 3 : ℝ) * R ^ 7 * μ ^ 2 * s ^ 4) * (Real.cos φ ^ 2 * Real.sin φ ^ 2) +
          0 * (Real.cos φ ^ 3 * Real.sin φ) +
          (2 * R ^ 5 * s ^ 4 * c 2) * (Real.cos φ * Real.sin φ ^ 3) := fun φ => by
        unfold quadWeight; dsimp only [Matrix.of_apply]
        rw [m37_sphPoint_sqNorm R hμ φ]
        simp only [↓reduceIte, mul_one, m37_vecDot_expand, Matrix.mulVec, dotProduct,
          Fin.sum_univ_three, Pi.sub_apply, m37_a2_u, m37_a2_gradU, Matrix.of_apply,
          sphPoint, sphUnitVec, Matrix.cons_val_zero, Matrix.cons_val_one,
          Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, s]
        ring
    simp_rw [hpt]; rw [m37_int_trig15_2pi, hs2, hs4]; ring
  rw [intervalIntegral.integral_congr hμ]
  have hrew : (fun μ : ℝ => (Real.pi * ((4 / 3 : ℝ) * R ^ 3 * c 1 ^ 2 + (-2 / 3 : ℝ) * R ^ 3 * c 0 ^ 2)) + (Real.pi * ((-4 / 3 : ℝ) * R ^ 3 * c 2 ^ 2 + (-4 / 3 : ℝ) * R ^ 3 * c 1 ^ 2 + (2 / 3 : ℝ) * R ^ 3 * c 0 ^ 2 + (-8 / 3 : ℝ) * R ^ 5 * c 1)) * μ ^ 2 + (Real.pi * ((8 / 3 : ℝ) * R ^ 5 * c 1 + 2 * R ^ 7)) * μ ^ 4 + (Real.pi * (-2 * R ^ 7)) * μ ^ 6) =
      fun μ => (Real.pi * ((4 / 3 : ℝ) * R ^ 3 * c 1 ^ 2 + (-2 / 3 : ℝ) * R ^ 3 * c 0 ^ 2)) + 0 * μ + (Real.pi * ((-4 / 3 : ℝ) * R ^ 3 * c 2 ^ 2 + (-4 / 3 : ℝ) * R ^ 3 * c 1 ^ 2 + (2 / 3 : ℝ) * R ^ 3 * c 0 ^ 2 + (-8 / 3 : ℝ) * R ^ 5 * c 1)) * μ ^ 2 + 0 * μ ^ 3 + (Real.pi * ((8 / 3 : ℝ) * R ^ 5 * c 1 + 2 * R ^ 7)) * μ ^ 4 + 0 * μ ^ 5 + (Real.pi * (-2 * R ^ 7)) * μ ^ 6 := by funext μ; ring
  rw [hrew, m37_int_poly6_mu]; ring

private lemma m37_a2_flux_12 (R : ℝ) (c : Vec3) (hR : 0 < R) :
    quadBoundaryFlux R (fun p => m37_a2_u p - c) m37_a2_gradU 1 2 =
      quadMomentBall R m37_a2_q2 1 2 + 2 * keTensorBall R (fun p => m37_a2_u p - c) 1 2 := by
  rw [m37_a2_qmom_val R 1 2 hR, m37_a2_ke_val R c 1 2 hR]
  simp only [quadBoundaryFlux, Matrix.of_apply, Fin.reduceEq, and_self, and_false, false_and, or_self, true_or, ↓reduceIte]
  have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
      (∫ φ in (0 : ℝ)..(2 * Real.pi),
        R ^ 2 * (-quadWeight (sphPoint R μ φ) 1 2 *
            vecDot (m37_a2_gradU (sphPoint R μ φ) *ᵥ (m37_a2_u (sphPoint R μ φ) - c)) (sphUnitVec μ φ) +
          (sphPoint R μ φ 2 * (m37_a2_u (sphPoint R μ φ) - c) 1 +
            sphPoint R μ φ 1 * (m37_a2_u (sphPoint R μ φ) - c) 2 -
            (2 / 3 : ℝ) * vecDot (sphPoint R μ φ) (m37_a2_u (sphPoint R μ φ) - c) * 0) *
            vecDot (m37_a2_u (sphPoint R μ φ) - c) (sphUnitVec μ φ))) =
      (Real.pi * (R ^ 3 * c 1 * c 2)) + (Real.pi * (R ^ 3 * c 1 * c 2 + R ^ 5 * c 2)) * μ ^ 2 + (Real.pi * (-3 * R ^ 5 * c 2)) * μ ^ 4 := by
    intro μ hμ
    have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
    set s := Real.sqrt (1 - μ ^ 2)
    have hs2 : s ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith only [hμ'.1, hμ'.2])
    have hpt : ∀ φ : ℝ,
        R ^ 2 * (-quadWeight (sphPoint R μ φ) 1 2 *
            vecDot (m37_a2_gradU (sphPoint R μ φ) *ᵥ (m37_a2_u (sphPoint R μ φ) - c)) (sphUnitVec μ φ) +
          (sphPoint R μ φ 2 * (m37_a2_u (sphPoint R μ φ) - c) 1 +
            sphPoint R μ φ 1 * (m37_a2_u (sphPoint R μ φ) - c) 2 -
            (2 / 3 : ℝ) * vecDot (sphPoint R μ φ) (m37_a2_u (sphPoint R μ φ) - c) * 0) *
            vecDot (m37_a2_u (sphPoint R μ φ) - c) (sphUnitVec μ φ)) =
        (R ^ 3 * μ ^ 2 * c 1 * c 2 + -R ^ 5 * μ ^ 4 * c 2) * 1 +
          (R ^ 3 * μ * s * c 0 * c 1 + -R ^ 5 * μ ^ 3 * s * c 2 + -R ^ 5 * μ ^ 3 * s * c 0) * Real.cos φ +
          (R ^ 3 * μ * s * c 2 ^ 2 + R ^ 3 * μ * s * c 1 ^ 2 + -2 * R ^ 5 * μ ^ 3 * s * c 1 + R ^ 7 * μ ^ 5 * s) * Real.sin φ +
          (-R ^ 5 * μ ^ 2 * s ^ 2 * c 0) * Real.cos φ ^ 2 +
          (R ^ 3 * s ^ 2 * c 1 * c 2 + R ^ 5 * μ ^ 2 * s ^ 2 * c 2 + R ^ 5 * μ ^ 2 * s ^ 2 * c 0) * Real.sin φ ^ 2 +
          (R ^ 3 * s ^ 2 * c 0 * c 2 + -2 * R ^ 5 * μ ^ 2 * s ^ 2 * c 1 + 2 * R ^ 7 * μ ^ 4 * s ^ 2) * (Real.cos φ * Real.sin φ) +
          0 * Real.cos φ ^ 3 +
          (-R ^ 7 * μ ^ 3 * s ^ 3) * Real.sin φ ^ 3 +
          (R ^ 7 * μ ^ 3 * s ^ 3) * (Real.cos φ ^ 2 * Real.sin φ) +
          0 * (Real.cos φ * Real.sin φ ^ 2) +
          0 * Real.cos φ ^ 4 +
          0 * Real.sin φ ^ 4 +
          0 * (Real.cos φ ^ 2 * Real.sin φ ^ 2) +
          0 * (Real.cos φ ^ 3 * Real.sin φ) +
          0 * (Real.cos φ * Real.sin φ ^ 3) := fun φ => by
        simp only [quadWeight, Matrix.of_apply, Fin.reduceEq, ↓reduceIte, mul_zero, sub_zero,
          m37_vecDot_expand, Matrix.mulVec, dotProduct, Fin.sum_univ_three, Pi.sub_apply,
          m37_a2_u, m37_a2_gradU, sphPoint, sphUnitVec, Matrix.cons_val_zero, Matrix.cons_val_one,
          Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, s]
        ring
    simp_rw [hpt]; rw [m37_int_trig15_2pi, hs2]; ring
  rw [intervalIntegral.integral_congr hμ]
  have hrew : (fun μ : ℝ => (Real.pi * (R ^ 3 * c 1 * c 2)) + (Real.pi * (R ^ 3 * c 1 * c 2 + R ^ 5 * c 2)) * μ ^ 2 + (Real.pi * (-3 * R ^ 5 * c 2)) * μ ^ 4) =
      fun μ => (Real.pi * (R ^ 3 * c 1 * c 2)) + 0 * μ + (Real.pi * (R ^ 3 * c 1 * c 2 + R ^ 5 * c 2)) * μ ^ 2 + 0 * μ ^ 3 + (Real.pi * (-3 * R ^ 5 * c 2)) * μ ^ 4 := by funext μ; ring
  rw [hrew, m37_int_poly4_mu]; ring

private lemma m37_a2_flux_22 (R : ℝ) (c : Vec3) (hR : 0 < R) :
    quadBoundaryFlux R (fun p => m37_a2_u p - c) m37_a2_gradU 2 2 =
      quadMomentBall R m37_a2_q2 2 2 + 2 * keTensorBall R (fun p => m37_a2_u p - c) 2 2 := by
  rw [m37_a2_qmom_val R 2 2 hR, m37_a2_ke_val R c 2 2 hR]
  simp only [quadBoundaryFlux, Matrix.of_apply, Fin.reduceEq, and_self, ↓reduceIte, m37_vecSqNorm_expand]
  have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
      (∫ φ in (0 : ℝ)..(2 * Real.pi),
        R ^ 2 * (-quadWeight (sphPoint R μ φ) 2 2 *
            vecDot (m37_a2_gradU (sphPoint R μ φ) *ᵥ (m37_a2_u (sphPoint R μ φ) - c)) (sphUnitVec μ φ) +
          (sphPoint R μ φ 2 * (m37_a2_u (sphPoint R μ φ) - c) 2 +
            sphPoint R μ φ 2 * (m37_a2_u (sphPoint R μ φ) - c) 2 -
            (2 / 3 : ℝ) * vecDot (sphPoint R μ φ) (m37_a2_u (sphPoint R μ φ) - c) * 1) *
            vecDot (m37_a2_u (sphPoint R μ φ) - c) (sphUnitVec μ φ))) =
      (Real.pi * ((-2 / 3 : ℝ) * R ^ 3 * c 1 ^ 2 + (-2 / 3 : ℝ) * R ^ 3 * c 0 ^ 2)) + (Real.pi * ((8 / 3 : ℝ) * R ^ 3 * c 2 ^ 2 + (2 / 3 : ℝ) * R ^ 3 * c 1 ^ 2 + (2 / 3 : ℝ) * R ^ 3 * c 0 ^ 2 + (4 / 3 : ℝ) * R ^ 5 * c 1)) * μ ^ 2 + (Real.pi * ((-4 / 3 : ℝ) * R ^ 5 * c 1 + -2 * R ^ 7)) * μ ^ 4 + (Real.pi * (2 * R ^ 7)) * μ ^ 6 := by
    intro μ hμ
    have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
    set s := Real.sqrt (1 - μ ^ 2)
    have hs2 : s ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith only [hμ'.1, hμ'.2])
    have hs4 : s ^ 4 = (1 - μ ^ 2) ^ 2 := by calc s ^ 4 = (s ^ 2) ^ 2 := by ring
      _ = (1 - μ ^ 2) ^ 2 := by rw [hs2]
    have hpt : ∀ φ : ℝ,
        R ^ 2 * (-quadWeight (sphPoint R μ φ) 2 2 *
            vecDot (m37_a2_gradU (sphPoint R μ φ) *ᵥ (m37_a2_u (sphPoint R μ φ) - c)) (sphUnitVec μ φ) +
          (sphPoint R μ φ 2 * (m37_a2_u (sphPoint R μ φ) - c) 2 +
            sphPoint R μ φ 2 * (m37_a2_u (sphPoint R μ φ) - c) 2 -
            (2 / 3 : ℝ) * vecDot (sphPoint R μ φ) (m37_a2_u (sphPoint R μ φ) - c) * 1) *
            vecDot (m37_a2_u (sphPoint R μ φ) - c) (sphUnitVec μ φ)) =
        ((4 / 3 : ℝ) * R ^ 3 * μ ^ 2 * c 2 ^ 2) * 1 +
          ((2 / 3 : ℝ) * R ^ 3 * μ * s * c 0 * c 2 + (-1 / 3 : ℝ) * R ^ 5 * μ * s * c 1 + R ^ 5 * μ ^ 3 * s * c 1 + (1 / 3 : ℝ) * R ^ 7 * μ ^ 3 * s + -R ^ 7 * μ ^ 5 * s) * Real.cos φ +
          ((2 / 3 : ℝ) * R ^ 3 * μ * s * c 1 * c 2 + (-2 / 3 : ℝ) * R ^ 5 * μ * s * c 2 + (-1 / 3 : ℝ) * R ^ 5 * μ * s * c 0 + (4 / 3 : ℝ) * R ^ 5 * μ ^ 3 * s * c 2 + R ^ 5 * μ ^ 3 * s * c 0) * Real.sin φ +
          ((-2 / 3 : ℝ) * R ^ 3 * s ^ 2 * c 0 ^ 2 + (1 / 3 : ℝ) * R ^ 7 * μ ^ 2 * s ^ 2 + -R ^ 7 * μ ^ 4 * s ^ 2) * Real.cos φ ^ 2 +
          ((-2 / 3 : ℝ) * R ^ 3 * s ^ 2 * c 1 ^ 2 + (4 / 3 : ℝ) * R ^ 5 * μ ^ 2 * s ^ 2 * c 1 + (1 / 3 : ℝ) * R ^ 7 * μ ^ 2 * s ^ 2 + (-5 / 3 : ℝ) * R ^ 7 * μ ^ 4 * s ^ 2) * Real.sin φ ^ 2 +
          ((-4 / 3 : ℝ) * R ^ 3 * s ^ 2 * c 0 * c 1 + (-2 / 3 : ℝ) * R ^ 5 * s ^ 2 * c 2 + (2 / 3 : ℝ) * R ^ 5 * μ ^ 2 * s ^ 2 * c 2 + (4 / 3 : ℝ) * R ^ 5 * μ ^ 2 * s ^ 2 * c 0) * (Real.cos φ * Real.sin φ) +
          0 * Real.cos φ ^ 3 +
          0 * Real.sin φ ^ 3 +
          ((8 / 3 : ℝ) * R ^ 5 * μ * s ^ 3 * c 0) * (Real.cos φ ^ 2 * Real.sin φ) +
          ((8 / 3 : ℝ) * R ^ 5 * μ * s ^ 3 * c 1 + (-8 / 3 : ℝ) * R ^ 7 * μ ^ 3 * s ^ 3) * (Real.cos φ * Real.sin φ ^ 2) +
          0 * Real.cos φ ^ 4 +
          0 * Real.sin φ ^ 4 +
          ((-8 / 3 : ℝ) * R ^ 7 * μ ^ 2 * s ^ 4) * (Real.cos φ ^ 2 * Real.sin φ ^ 2) +
          0 * (Real.cos φ ^ 3 * Real.sin φ) +
          0 * (Real.cos φ * Real.sin φ ^ 3) := fun φ => by
        unfold quadWeight; dsimp only [Matrix.of_apply]
        rw [m37_sphPoint_sqNorm R hμ φ]
        simp only [↓reduceIte, mul_one, m37_vecDot_expand, Matrix.mulVec, dotProduct,
          Fin.sum_univ_three, Pi.sub_apply, m37_a2_u, m37_a2_gradU, Matrix.of_apply,
          sphPoint, sphUnitVec, Matrix.cons_val_zero, Matrix.cons_val_one,
          Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, s]
        ring
    simp_rw [hpt]; rw [m37_int_trig15_2pi, hs2, hs4]; ring
  rw [intervalIntegral.integral_congr hμ]
  have hrew : (fun μ : ℝ => (Real.pi * ((-2 / 3 : ℝ) * R ^ 3 * c 1 ^ 2 + (-2 / 3 : ℝ) * R ^ 3 * c 0 ^ 2)) + (Real.pi * ((8 / 3 : ℝ) * R ^ 3 * c 2 ^ 2 + (2 / 3 : ℝ) * R ^ 3 * c 1 ^ 2 + (2 / 3 : ℝ) * R ^ 3 * c 0 ^ 2 + (4 / 3 : ℝ) * R ^ 5 * c 1)) * μ ^ 2 + (Real.pi * ((-4 / 3 : ℝ) * R ^ 5 * c 1 + -2 * R ^ 7)) * μ ^ 4 + (Real.pi * (2 * R ^ 7)) * μ ^ 6) =
      fun μ => (Real.pi * ((-2 / 3 : ℝ) * R ^ 3 * c 1 ^ 2 + (-2 / 3 : ℝ) * R ^ 3 * c 0 ^ 2)) + 0 * μ + (Real.pi * ((8 / 3 : ℝ) * R ^ 3 * c 2 ^ 2 + (2 / 3 : ℝ) * R ^ 3 * c 1 ^ 2 + (2 / 3 : ℝ) * R ^ 3 * c 0 ^ 2 + (4 / 3 : ℝ) * R ^ 5 * c 1)) * μ ^ 2 + 0 * μ ^ 3 + (Real.pi * ((-4 / 3 : ℝ) * R ^ 5 * c 1 + -2 * R ^ 7)) * μ ^ 4 + 0 * μ ^ 5 + (Real.pi * (2 * R ^ 7)) * μ ^ 6 := by funext μ; ring
  rw [hrew, m37_int_poly6_mu]; ring

private lemma m37_a2_flux_val (R : ℝ) (c : Vec3) (a b : Fin 3) (hR : 0 < R) :
    quadBoundaryFlux R (fun p => m37_a2_u p - c) m37_a2_gradU a b =
      quadMomentBall R m37_a2_q2 a b + 2 * keTensorBall R (fun p => m37_a2_u p - c) a b := by
  have hupper : ∀ (a b : Fin 3), a ≤ b →
      quadBoundaryFlux R (fun p => m37_a2_u p - c) m37_a2_gradU a b =
        quadMomentBall R m37_a2_q2 a b + 2 * keTensorBall R (fun p => m37_a2_u p - c) a b := by
    intro a b hab
    fin_cases a <;> fin_cases b <;> try (exfalso; revert hab; decide)
    · exact m37_a2_flux_00 R c hR
    · exact m37_a2_flux_01 R c hR
    · exact m37_a2_flux_02 R c hR
    · exact m37_a2_flux_11 R c hR
    · exact m37_a2_flux_12 R c hR
    · exact m37_a2_flux_22 R c hR
  rcases le_total a b with hab | hba
  · exact hupper a b hab
  · rw [m37_quadBoundaryFlux_sym R _ m37_a2_gradU a b, m37_quadMomentBall_sym R m37_a2_q2 a b,
      m37_keTensorBall_sym R _ a b]
    exact hupper b a hba

-- Theorem 105(a2): Explicit 3D asymmetric divergence-free polynomial witness on B_R
private lemma thm105_part_a2 :
    let u : Vec3 → Vec3 := fun p => ![p 1 * p 2, p 0 * p 2 + p 2 ^ 2, 0]
    let gradU : Vec3 → Mat3 := fun p =>
      Matrix.of ![![0, p 2, p 1], ![p 2, 0, p 0 + 2 * p 2], ![0, 0, 0]]
    let q2 : Vec3 → ℝ := fun p => 2 * invQ (gradU p)
    (∀ p : Vec3, (gradU p).trace = 0 ∧ q2 p = -2 * p 2 ^ 2) ∧
    (∀ (R : ℝ) (c : Vec3), 0 < R →
      let w : Vec3 → Vec3 := fun p => u p - c
      ballInt3D R q2 = -(8 * Real.pi / 15) * R ^ 5 ∧
      ballInt3D R q2 =
        -sphereInt3D R (fun y => vecDot (gradU y *ᵥ w y) (R⁻¹ • y)) ∧
      quadMomentBall R q2 = (-2 : ℝ) • keTensorBall R w + quadBoundaryFlux R w gradU ∧
      quadMomentBall R q2 2 2 = -(32 * Real.pi / 315) * R ^ 7) ∧
    (let c1 : Vec3 := ![1, 0, 0]
     keTensorBall 1 (fun p => u p - c1) 0 0 - keTensorBall 1 u 0 0 = 8 * Real.pi / 9 ∧
     quadBoundaryFlux 1 (fun p => u p - c1) gradU 0 0 - quadBoundaryFlux 1 u gradU 0 0 =
       16 * Real.pi / 9) := by
  dsimp only
  refine ⟨m37_a2_tr_q2, ?_, ?_⟩
  · intro R c hR
    change ballInt3D R m37_a2_q2 = -(8 * Real.pi / 15) * R ^ 5 ∧
      ballInt3D R m37_a2_q2 =
        -sphereInt3D R (fun y => vecDot (m37_a2_gradU y *ᵥ (m37_a2_u y - c)) (R⁻¹ • y)) ∧
      quadMomentBall R m37_a2_q2 =
        (-2 : ℝ) • keTensorBall R (fun p => m37_a2_u p - c) +
          quadBoundaryFlux R (fun p => m37_a2_u p - c) m37_a2_gradU ∧
      quadMomentBall R m37_a2_q2 2 2 = -(32 * Real.pi / 315) * R ^ 7
    refine ⟨m37_a2_mono_val R hR, ?_, ?_, ?_⟩
    · rw [m37_a2_mono_val R hR, m37_a2_mono_flux R c hR]
    · ext a b; simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]
      have hb := m37_a2_flux_val R c a b hR
      linarith only [hb]
    · have hq := m37_a2_qmom_val R 2 2 hR
      simp only [↓reduceIte] at hq
      linarith only [hq]
  · have h1 := m37_a2_ke_val 1 ![1, 0, 0] 0 0 zero_lt_one
    have h0 := m37_a2_ke_val 1 0 0 0 zero_lt_one
    have hb1 := m37_a2_flux_val 1 ![1, 0, 0] 0 0 zero_lt_one
    have hb0 := m37_a2_flux_val 1 0 0 0 zero_lt_one
    have hsub0 : (fun p : Vec3 => m37_a2_u p - (0 : Vec3)) = m37_a2_u := by funext p; simp
    rw [hsub0] at h0 hb0
    simp only [m37_vecSqNorm_expand, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, Pi.zero_apply,
      and_self, ↓reduceIte] at h1 h0
    change keTensorBall 1 (fun p => m37_a2_u p - ![1, 0, 0]) 0 0 - keTensorBall 1 m37_a2_u 0 0 = 8 * Real.pi / 9 ∧
      quadBoundaryFlux 1 (fun p => m37_a2_u p - ![1, 0, 0]) m37_a2_gradU 0 0 -
        quadBoundaryFlux 1 m37_a2_u m37_a2_gradU 0 0 = 16 * Real.pi / 9
    rw [hb1, hb0]
    exact ⟨by linarith only [h1, h0], by linarith only [h1, h0]⟩

private lemma thm105_part_a :
    (∀ (u0 u1 u2 : ℝ → ℝ → ℝ → ℝ) (A : ℝ → ℝ → ℝ → Mat3) (c : Vec3) (x y z : ℝ),
        let u : ℝ → ℝ → ℝ → Vec3 := fun p q r => ![u0 p q r, u1 p q r, u2 p q r]
        let w : ℝ → ℝ → ℝ → Vec3 := fun p q r => u p q r - c
        let g : ℝ → ℝ → ℝ → Vec3 := fun p q r => A p q r *ᵥ w p q r
        HasGrad3D u0 (A x y z 0 0) (A x y z 0 1) (A x y z 0 2) x y z →
        HasGrad3D u1 (A x y z 1 0) (A x y z 1 1) (A x y z 1 2) x y z →
        HasGrad3D u2 (A x y z 2 0) (A x y z 2 1) (A x y z 2 2) x y z →
        (A x y z).trace = 0 →
        (∃ dA0 dA1 dA2 : ℝ,
          HasDerivAt (fun s => A s y z 0 0) dA0 x ∧
          HasDerivAt (fun s => A x s z 1 0) dA1 y ∧
          HasDerivAt (fun s => A x y s 2 0) dA2 z ∧ dA0 + dA1 + dA2 = 0) →
        (∃ dA0 dA1 dA2 : ℝ,
          HasDerivAt (fun s => A s y z 0 1) dA0 x ∧
          HasDerivAt (fun s => A x s z 1 1) dA1 y ∧
          HasDerivAt (fun s => A x y s 2 1) dA2 z ∧ dA0 + dA1 + dA2 = 0) →
        (∃ dA0 dA1 dA2 : ℝ,
          HasDerivAt (fun s => A s y z 0 2) dA0 x ∧
          HasDerivAt (fun s => A x s z 1 2) dA1 y ∧
          HasDerivAt (fun s => A x y s 2 2) dA2 z ∧ dA0 + dA1 + dA2 = 0) →
        (∃ dg0 dg1 dg2 : ℝ,
          HasDerivAt (fun s => g s y z 0) dg0 x ∧
          HasDerivAt (fun s => g x s z 1) dg1 y ∧
          HasDerivAt (fun s => g x y s 2) dg2 z ∧
          dg0 + dg1 + dg2 = -(2 * invQ (A x y z))) ∧
        (∀ a b : Fin 3,
          let δ : ℝ := if a = b then 1 else 0
          let J : Fin 3 → ℝ → ℝ → ℝ → ℝ := fun k p q r =>
            -quadWeight ![p, q, r] a b * g p q r k +
              ((![p, q, r] : Vec3) b * w p q r a + (![p, q, r] : Vec3) a * w p q r b -
                (2 / 3 : ℝ) * vecDot ![p, q, r] (w p q r) * δ) * w p q r k
          ∃ dJ0 dJ1 dJ2 : ℝ,
            HasDerivAt (fun s => J 0 s y z) dJ0 x ∧
            HasDerivAt (fun s => J 1 x s z) dJ1 y ∧
            HasDerivAt (fun s => J 2 x y s) dJ2 z ∧
            dJ0 + dJ1 + dJ2 =
              quadWeight ![x, y, z] a b * (2 * invQ (A x y z)) +
                2 * (w x y z a * w x y z b - (vecSqNorm (w x y z) / 3) * δ))) ∧
      (let u : Vec3 → Vec3 := fun p => ![p 1 * p 2, p 0 * p 2 + p 2 ^ 2, 0]
       let gradU : Vec3 → Mat3 := fun p =>
         Matrix.of ![![0, p 2, p 1], ![p 2, 0, p 0 + 2 * p 2], ![0, 0, 0]]
       let q2 : Vec3 → ℝ := fun p => 2 * invQ (gradU p)
       (∀ p : Vec3, (gradU p).trace = 0 ∧ q2 p = -2 * p 2 ^ 2) ∧
       (∀ (R : ℝ) (c : Vec3), 0 < R →
         let w : Vec3 → Vec3 := fun p => u p - c
         ballInt3D R q2 = -(8 * Real.pi / 15) * R ^ 5 ∧
         ballInt3D R q2 =
           -sphereInt3D R (fun y => vecDot (gradU y *ᵥ w y) (R⁻¹ • y)) ∧
         quadMomentBall R q2 = (-2 : ℝ) • keTensorBall R w + quadBoundaryFlux R w gradU ∧
         quadMomentBall R q2 2 2 = -(32 * Real.pi / 315) * R ^ 7) ∧
       (let c1 : Vec3 := ![1, 0, 0]
        keTensorBall 1 (fun p => u p - c1) 0 0 - keTensorBall 1 u 0 0 = 8 * Real.pi / 9 ∧
        quadBoundaryFlux 1 (fun p => u p - c1) gradU 0 0 - quadBoundaryFlux 1 u gradU 0 0 =
          16 * Real.pi / 9)) :=
  ⟨thm105_part_a1, thm105_part_a2⟩

-- Theorem 105(b): Zero-Axisymmetry Basis-Free Directional Anisotropy Law, Harmonic Exterior Quadrupole,
--                 Uniaxial Azimuthal Eigenvalue λ_φ, Stealth Boundary-Leakage Witness, & Universal ℓ=1 Poloidal Flip
-- Theorem 105(b1): Zero-axisymmetry basis-free directional anisotropy law
private lemma thm105_part_b1 :
    (∀ (e : Vec3) (R : ℝ) (w : Vec3 → Vec3) (gradW : Vec3 → Mat3),
        vecSqNorm e = 1 → 0 < R → Continuous w →
        quadForm e ((-2 : ℝ) • keTensorBall R w + quadBoundaryFlux R w gradW) =
          (4 / 3 : ℝ) * (dirPerpEnergy R e w - 2 * dirParEnergy R e w) +
            quadForm e (quadBoundaryFlux R w gradW)) := by
  intro e R w gradW he _ hw
  have hquad_add :
      quadForm e ((-2 : ℝ) • keTensorBall R w + quadBoundaryFlux R w gradW) =
        -2 * quadForm e (keTensorBall R w) + quadForm e (quadBoundaryFlux R w gradW) := by
    simp only [quadForm, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, Fin.sum_univ_three]
    ring
  rw [hquad_add]
  suffices hke : -2 * quadForm e (keTensorBall R w) =
      (4 / 3 : ℝ) * (dirPerpEnergy R e w - 2 * dirParEnergy R e w) by linarith
  have hc_entry : ∀ a b : Fin 3,
      Continuous (fun y : Vec3 =>
        e a * e b * (w y a * w y b - (vecSqNorm (w y) / 3) * (if a = b then (1 : ℝ) else 0))) := by
    intro a b
    have hw_i : ∀ i : Fin 3, Continuous (fun y : Vec3 => w y i) := fun i =>
      (continuous_apply i).comp hw
    have hsq : Continuous (fun y : Vec3 => vecSqNorm (w y)) := by
      have : (fun y : Vec3 => vecSqNorm (w y)) = fun y => w y 0 ^ 2 + w y 1 ^ 2 + w y 2 ^ 2 := by
        funext y; exact m37_vecSqNorm_expand (w y)
      rw [this]; exact (((hw_i 0).pow 2).add ((hw_i 1).pow 2)).add ((hw_i 2).pow 2)
    exact continuous_const.mul (((hw_i a).mul (hw_i b)).sub ((hsq.div_const 3).mul continuous_const))
  have hq_exp :
      quadForm e (keTensorBall R w) =
        ballInt3D R (fun y => (vecDot (w y) e) ^ 2 - vecSqNorm (w y) / 3) := by
    have hsum :
        quadForm e (keTensorBall R w) =
          ∑ a : Fin 3, ∑ b : Fin 3,
            ballInt3D R (fun y =>
              e a * e b * (w y a * w y b - (vecSqNorm (w y) / 3) * (if a = b then (1 : ℝ) else 0))) := by
      simp only [quadForm, keTensorBall, Matrix.of_apply]
      refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
      rw [mul_comm _ (e b), ← m37_ballInt3D_const_mul, ← m37_ballInt3D_const_mul]
      congr 1; funext y; ring
    have hsum3 : ∀ f : Fin 3 → Vec3 → ℝ, (∀ i, Continuous (f i)) →
        ∑ i : Fin 3, ballInt3D R (f i) = ballInt3D R (fun y => ∑ i : Fin 3, f i y) := fun f hf => by
      simp only [Fin.sum_univ_three]
      have h01 : Continuous (fun y => f 0 y + f 1 y) := (hf 0).add (hf 1)
      rw [← m37_ballInt3D_add R (hf 0) (hf 1), ← m37_ballInt3D_add R h01 (hf 2)]
    rw [hsum]
    have hinner : ∀ a : Fin 3,
        (∑ b : Fin 3, ballInt3D R (fun y =>
          e a * e b * (w y a * w y b - (vecSqNorm (w y) / 3) * (if a = b then (1 : ℝ) else 0)))) =
        ballInt3D R (fun y => ∑ b : Fin 3,
          e a * e b * (w y a * w y b - (vecSqNorm (w y) / 3) * (if a = b then (1 : ℝ) else 0))) :=
      fun a => hsum3 _ (hc_entry a)
    simp_rw [hinner]
    have hcout : ∀ a : Fin 3, Continuous (fun y => ∑ b : Fin 3,
        e a * e b * (w y a * w y b - (vecSqNorm (w y) / 3) * (if a = b then (1 : ℝ) else 0))) := fun a => by
      have hrew : (fun y => ∑ b : Fin 3,
          e a * e b * (w y a * w y b - (vecSqNorm (w y) / 3) * (if a = b then (1 : ℝ) else 0))) =
          fun y =>
            e a * e 0 * (w y a * w y 0 - (vecSqNorm (w y) / 3) * (if a = 0 then (1 : ℝ) else 0)) +
            e a * e 1 * (w y a * w y 1 - (vecSqNorm (w y) / 3) * (if a = 1 then (1 : ℝ) else 0)) +
            e a * e 2 * (w y a * w y 2 - (vecSqNorm (w y) / 3) * (if a = 2 then (1 : ℝ) else 0)) := by
        funext y; simp only [Fin.sum_univ_three]
      rw [hrew]
      exact ((hc_entry a 0).add (hc_entry a 1)).add (hc_entry a 2)
    rw [hsum3 _ hcout]
    congr 1; funext y
    have he_exp : e 0 ^ 2 + e 1 ^ 2 + e 2 ^ 2 = 1 := by simpa [m37_vecSqNorm_expand] using he
    simp only [Fin.sum_univ_three, m37_vecDot_expand, ↓reduceIte, Fin.reduceEq, mul_one, mul_zero, sub_zero]
    linear_combination -(vecSqNorm (w y) / 3) * he_exp
  have hcw_sq : Continuous (fun y : Vec3 => vecSqNorm (w y)) := by
    have : (fun y : Vec3 => vecSqNorm (w y)) = fun y => w y 0 ^ 2 + w y 1 ^ 2 + w y 2 ^ 2 := by
      funext y; exact m37_vecSqNorm_expand (w y)
    rw [this]
    exact ((((continuous_apply 0).comp hw).pow 2).add (((continuous_apply 1).comp hw).pow 2)).add
      (((continuous_apply 2).comp hw).pow 2)
  have hcw_dot : Continuous (fun y : Vec3 => (vecDot (w y) e) ^ 2) := by
    have : (fun y : Vec3 => (vecDot (w y) e) ^ 2) =
        fun y => (w y 0 * e 0 + w y 1 * e 1 + w y 2 * e 2) ^ 2 := by
      funext y; rw [m37_vecDot_expand]
    rw [this]
    exact (((((continuous_apply 0).comp hw).mul continuous_const).add
      (((continuous_apply 1).comp hw).mul continuous_const)).add
      (((continuous_apply 2).comp hw).mul continuous_const)).pow 2
  have hsub : ballInt3D R (fun y => (vecDot (w y) e) ^ 2 - vecSqNorm (w y) / 3) =
      ballInt3D R (fun y => (vecDot (w y) e) ^ 2) +
        (-(1 / 3 : ℝ)) * ballInt3D R (fun y => vecSqNorm (w y)) := by
    rw [← m37_ballInt3D_const_mul, ← m37_ballInt3D_add R hcw_dot (m37_cont_const_mul (-(1 / 3 : ℝ)) hcw_sq)]
    congr 1; funext y; ring
  have hperp : dirPerpEnergy R e w =
      (1 / 2 : ℝ) * (ballInt3D R (fun y => vecSqNorm (w y)) +
        (-1 : ℝ) * ballInt3D R (fun y => (vecDot (w y) e) ^ 2)) := by
    unfold dirPerpEnergy
    congr 1
    rw [← m37_ballInt3D_const_mul, ← m37_ballInt3D_add R hcw_sq (m37_cont_const_mul (-1 : ℝ) hcw_dot)]
    congr 1; funext y; ring
  rw [hq_exp, hsub, hperp]
  unfold dirParEnergy
  ring

-- Theorem 105(b2a): O(3) invariance of extQuadPotential
private lemma thm105_part_b2a :
      (∀ (R : Mat3) (q : Mat3) (x : Vec3), Rᵀ * R = 1 →
          extQuadPotential (R * q * Rᵀ) (R *ᵥ x) = extQuadPotential q x) := by
  intro R q x hR
  unfold extQuadPotential
  rw [m37_vecSqNorm_ortho hR, m37_quadForm_ortho hR]

-- Theorem 105(b2b): HasGrad3D-certified harmonicity of extQuadPotential on ℝ³ \ {0}
private lemma thm105_part_b2b :
       (∀ (q : Mat3) (x y z : ℝ),
          qᵀ = q → q.trace = 0 → 0 < x ^ 2 + y ^ 2 + z ^ 2 →
          let p : Vec3 := ![x, y, z]
          let r := Real.sqrt (x ^ 2 + y ^ 2 + z ^ 2)
          let P := quadForm p q
          let v := q *ᵥ p
          let gx : ℝ → ℝ → ℝ → ℝ := fun a b c =>
            -(3 / (8 * Real.pi)) *
              ((2 * (q *ᵥ ![a, b, c]) 0 * Real.sqrt (a ^ 2 + b ^ 2 + c ^ 2) ^ 2 -
                5 * a * quadForm ![a, b, c] q) / Real.sqrt (a ^ 2 + b ^ 2 + c ^ 2) ^ 7)
          let gy : ℝ → ℝ → ℝ → ℝ := fun a b c =>
            -(3 / (8 * Real.pi)) *
              ((2 * (q *ᵥ ![a, b, c]) 1 * Real.sqrt (a ^ 2 + b ^ 2 + c ^ 2) ^ 2 -
                5 * b * quadForm ![a, b, c] q) / Real.sqrt (a ^ 2 + b ^ 2 + c ^ 2) ^ 7)
          let gz : ℝ → ℝ → ℝ → ℝ := fun a b c =>
            -(3 / (8 * Real.pi)) *
              ((2 * (q *ᵥ ![a, b, c]) 2 * Real.sqrt (a ^ 2 + b ^ 2 + c ^ 2) ^ 2 -
                5 * c * quadForm ![a, b, c] q) / Real.sqrt (a ^ 2 + b ^ 2 + c ^ 2) ^ 7)
          let dxx := -(3 / (8 * Real.pi * r ^ 9)) * (2 * q 0 0 * r ^ 4 - 20 * x * v 0 * r ^ 2 - 5 * P * r ^ 2 + 35 * x ^ 2 * P)
          let dyy := -(3 / (8 * Real.pi * r ^ 9)) * (2 * q 1 1 * r ^ 4 - 20 * y * v 1 * r ^ 2 - 5 * P * r ^ 2 + 35 * y ^ 2 * P)
          let dzz := -(3 / (8 * Real.pi * r ^ 9)) * (2 * q 2 2 * r ^ 4 - 20 * z * v 2 * r ^ 2 - 5 * P * r ^ 2 + 35 * z ^ 2 * P)
          HasGrad3D (fun a b c => extQuadPotential q ![a, b, c]) (gx x y z) (gy x y z) (gz x y z) x y z ∧
          HasDerivAt (fun s => gx s y z) dxx x ∧
          HasDerivAt (fun s => gy x s z) dyy y ∧
          HasDerivAt (fun s => gz x y s) dzz z ∧
          dxx + dyy + dzz = 0) := by
  intro q x y z hqsym hqtr hpos
  dsimp only
  obtain ⟨hq10, hq20, hq21⟩ := m37_mat3_sym_entries hqsym
  have htr_exp : q 0 0 + q 1 1 + q 2 2 = 0 := by simpa [m37_trace_expand] using hqtr
  set r := Real.sqrt (x ^ 2 + y ^ 2 + z ^ 2)
  have hr_pos : 0 < r := Real.sqrt_pos.mpr hpos
  have hr_ne : r ≠ 0 := ne_of_gt hr_pos
  have hr_sq : r ^ 2 = x ^ 2 + y ^ 2 + z ^ 2 := Real.sq_sqrt (le_of_lt hpos)
  have hP_exp : ∀ a b c : ℝ,
      quadForm ![a, b, c] q =
        q 0 0 * a ^ 2 + 2 * q 0 1 * a * b + 2 * q 0 2 * a * c +
        q 1 1 * b ^ 2 + 2 * q 1 2 * b * c + q 2 2 * c ^ 2 := fun a b c => by
    simp only [quadForm, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, hq10, hq20, hq21]
    ring
  have hv_exp : ∀ a b c : ℝ,
      (q *ᵥ ![a, b, c]) 0 = q 0 0 * a + q 0 1 * b + q 0 2 * c ∧
      (q *ᵥ ![a, b, c]) 1 = q 0 1 * a + q 1 1 * b + q 1 2 * c ∧
      (q *ᵥ ![a, b, c]) 2 = q 0 2 * a + q 1 2 * b + q 2 2 * c := fun a b c => by
    simp only [Matrix.mulVec, dotProduct, Fin.sum_univ_three, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, hq10, hq20, hq21]
    exact ⟨trivial, trivial, trivial⟩
  -- Helper: derivative of (√(s² + C))^k for k = 5, 7
  have hpow_d : ∀ (C t : ℝ) (k : ℕ), 0 < t ^ 2 + C → 2 ≤ k →
      HasDerivAt (fun s : ℝ => (Real.sqrt (s ^ 2 + C)) ^ k)
        ((k : ℝ) * t * (Real.sqrt (t ^ 2 + C)) ^ (k - 2)) t := fun C t k hp hk => by
    have hsq : HasDerivAt (fun s : ℝ => s ^ 2 + C) (2 * t) t := by
      simpa using ((hasDerivAt_id t).pow 2).add_const C
    have hr' : HasDerivAt (fun s : ℝ => Real.sqrt (s ^ 2 + C)) (t / Real.sqrt (t ^ 2 + C)) t := by
      have h1 := (m37_hasDerivAt_sqrt_pos hp).comp t hsq
      refine h1.congr_deriv ?_
      have hne : Real.sqrt (t ^ 2 + C) ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hp)
      field_simp [hne]
    refine (hr'.pow k).congr_deriv ?_
    have hne : Real.sqrt (t ^ 2 + C) ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hp)
    obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hk
    have hsub : m + 2 - 1 = m + 1 := by omega
    have h1 : Real.sqrt (t ^ 2 + C) ^ (m + 1) = Real.sqrt (t ^ 2 + C) ^ m * Real.sqrt (t ^ 2 + C) := by
      rw [pow_succ]
    simp only [Nat.add_sub_cancel, hsub, h1]
    field_simp [hne]
  have hx_pos : 0 < x ^ 2 + (y ^ 2 + z ^ 2) := by linarith
  have hy_pos : 0 < y ^ 2 + (x ^ 2 + z ^ 2) := by linarith
  have hz_pos : 0 < z ^ 2 + (x ^ 2 + y ^ 2) := by linarith
  have hPx : HasDerivAt (fun s => quadForm ![s, y, z] q) (2 * (q *ᵥ ![x, y, z]) 0) x := by
    simp_rw [hP_exp]
    have h1 := (((hasDerivAt_id x).pow 2).const_mul (q 0 0)).add
      (((hasDerivAt_id x).const_mul (2 * q 0 1)).mul_const y)
    have h2 := (h1.add (((hasDerivAt_id x).const_mul (2 * q 0 2)).mul_const z)).add_const (q 1 1 * y ^ 2)
    have hd := (h2.add_const (2 * q 1 2 * y * z)).add_const (q 2 2 * z ^ 2)
    refine hd.congr_deriv ?_
    rw [(hv_exp x y z).1]; simp only [id_eq, Nat.cast_ofNat, Nat.reduceSub, pow_one]; ring
  have hPy : HasDerivAt (fun s => quadForm ![x, s, z] q) (2 * (q *ᵥ ![x, y, z]) 1) y := by
    simp_rw [hP_exp]
    have h1 := ((hasDerivAt_const y (q 0 0 * x ^ 2)).add
      ((hasDerivAt_id y).const_mul (2 * q 0 1 * x))).add_const (2 * q 0 2 * x * z)
    have h2 := h1.add (((hasDerivAt_id y).pow 2).const_mul (q 1 1))
    have hd := (h2.add (((hasDerivAt_id y).const_mul (2 * q 1 2)).mul_const z)).add_const (q 2 2 * z ^ 2)
    refine hd.congr_deriv ?_
    rw [(hv_exp x y z).2.1]; simp only [id_eq, Nat.cast_ofNat, Nat.reduceSub, pow_one]; ring
  have hPz : HasDerivAt (fun s => quadForm ![x, y, s] q) (2 * (q *ᵥ ![x, y, z]) 2) z := by
    simp_rw [hP_exp]
    have h1 := ((hasDerivAt_const z (q 0 0 * x ^ 2)).add_const (2 * q 0 1 * x * y)).add
      ((hasDerivAt_id z).const_mul (2 * q 0 2 * x))
    have h2 := (h1.add_const (q 1 1 * y ^ 2)).add ((hasDerivAt_id z).const_mul (2 * q 1 2 * y))
    have hd := h2.add (((hasDerivAt_id z).pow 2).const_mul (q 2 2))
    refine hd.congr_deriv ?_
    rw [(hv_exp x y z).2.2]; simp only [id_eq, Nat.cast_ofNat, Nat.reduceSub, pow_one]; ring
  have hrx5 : HasDerivAt (fun s => Real.sqrt (s ^ 2 + y ^ 2 + z ^ 2) ^ 5) (5 * x * r ^ 3) x := by
    have heq : (fun s : ℝ => Real.sqrt (s ^ 2 + y ^ 2 + z ^ 2) ^ 5) =
        fun s => Real.sqrt (s ^ 2 + (y ^ 2 + z ^ 2)) ^ 5 := by funext s; ring_nf
    rw [heq]; simpa [r, add_assoc] using hpow_d (y ^ 2 + z ^ 2) x 5 hx_pos (by omega)
  have hry5 : HasDerivAt (fun s => Real.sqrt (x ^ 2 + s ^ 2 + z ^ 2) ^ 5) (5 * y * r ^ 3) y := by
    have heq : (fun s : ℝ => Real.sqrt (x ^ 2 + s ^ 2 + z ^ 2) ^ 5) =
        fun s => Real.sqrt (s ^ 2 + (x ^ 2 + z ^ 2)) ^ 5 := by funext s; ring_nf
    rw [heq]
    have h1 := hpow_d (x ^ 2 + z ^ 2) y 5 hy_pos (by omega)
    refine h1.congr_deriv ?_
    have hreq : Real.sqrt (y ^ 2 + (x ^ 2 + z ^ 2)) = r := by congr 1; ring
    rw [hreq]; norm_num
  have hrz5 : HasDerivAt (fun s => Real.sqrt (x ^ 2 + y ^ 2 + s ^ 2) ^ 5) (5 * z * r ^ 3) z := by
    have heq : (fun s : ℝ => Real.sqrt (x ^ 2 + y ^ 2 + s ^ 2) ^ 5) =
        fun s => Real.sqrt (s ^ 2 + (x ^ 2 + y ^ 2)) ^ 5 := by funext s; ring_nf
    rw [heq]
    have h1 := hpow_d (x ^ 2 + y ^ 2) z 5 hz_pos (by omega)
    refine h1.congr_deriv ?_
    have hreq : Real.sqrt (z ^ 2 + (x ^ 2 + y ^ 2)) = r := by congr 1; ring
    rw [hreq]; norm_num
  have hrx7 : HasDerivAt (fun s => Real.sqrt (s ^ 2 + y ^ 2 + z ^ 2) ^ 7) (7 * x * r ^ 5) x := by
    have heq : (fun s : ℝ => Real.sqrt (s ^ 2 + y ^ 2 + z ^ 2) ^ 7) =
        fun s => Real.sqrt (s ^ 2 + (y ^ 2 + z ^ 2)) ^ 7 := by funext s; ring_nf
    rw [heq]; simpa [r, add_assoc] using hpow_d (y ^ 2 + z ^ 2) x 7 hx_pos (by omega)
  have hry7 : HasDerivAt (fun s => Real.sqrt (x ^ 2 + s ^ 2 + z ^ 2) ^ 7) (7 * y * r ^ 5) y := by
    have heq : (fun s : ℝ => Real.sqrt (x ^ 2 + s ^ 2 + z ^ 2) ^ 7) =
        fun s => Real.sqrt (s ^ 2 + (x ^ 2 + z ^ 2)) ^ 7 := by funext s; ring_nf
    rw [heq]
    have h1 := hpow_d (x ^ 2 + z ^ 2) y 7 hy_pos (by omega)
    refine h1.congr_deriv ?_
    have hreq : Real.sqrt (y ^ 2 + (x ^ 2 + z ^ 2)) = r := by congr 1; ring
    rw [hreq]; norm_num
  have hrz7 : HasDerivAt (fun s => Real.sqrt (x ^ 2 + y ^ 2 + s ^ 2) ^ 7) (7 * z * r ^ 5) z := by
    have heq : (fun s : ℝ => Real.sqrt (x ^ 2 + y ^ 2 + s ^ 2) ^ 7) =
        fun s => Real.sqrt (s ^ 2 + (x ^ 2 + y ^ 2)) ^ 7 := by funext s; ring_nf
    rw [heq]
    have h1 := hpow_d (x ^ 2 + y ^ 2) z 7 hz_pos (by omega)
    refine h1.congr_deriv ?_
    have hreq : Real.sqrt (z ^ 2 + (x ^ 2 + y ^ 2)) = r := by congr 1; ring
    rw [hreq]; norm_num
  have hext_eq : ∀ a b c : ℝ,
      extQuadPotential q ![a, b, c] =
        -(3 / (8 * Real.pi)) * (quadForm ![a, b, c] q / Real.sqrt (a ^ 2 + b ^ 2 + c ^ 2) ^ 5) := fun a b c => by
    simp only [extQuadPotential, m37_vecSqNorm_expand, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]; ring
  have hgrad : HasGrad3D (fun a b c => extQuadPotential q ![a, b, c])
      (-(3 / (8 * Real.pi)) * ((2 * (q *ᵥ ![x, y, z]) 0 * r ^ 2 - 5 * x * quadForm ![x, y, z] q) / r ^ 7))
      (-(3 / (8 * Real.pi)) * ((2 * (q *ᵥ ![x, y, z]) 1 * r ^ 2 - 5 * y * quadForm ![x, y, z] q) / r ^ 7))
      (-(3 / (8 * Real.pi)) * ((2 * (q *ᵥ ![x, y, z]) 2 * r ^ 2 - 5 * z * quadForm ![x, y, z] q) / r ^ 7))
      x y z := by
    refine ⟨?_, ?_, ?_⟩
    · simp_rw [hext_eq]
      refine ((hPx.div hrx5 (pow_ne_zero 5 hr_ne)).const_mul (-(3 / (8 * Real.pi)))).congr_deriv ?_
      field_simp [hr_ne]; ring
    · simp_rw [hext_eq]
      refine ((hPy.div hry5 (pow_ne_zero 5 hr_ne)).const_mul (-(3 / (8 * Real.pi)))).congr_deriv ?_
      field_simp [hr_ne]; ring
    · simp_rw [hext_eq]
      refine ((hPz.div hrz5 (pow_ne_zero 5 hr_ne)).const_mul (-(3 / (8 * Real.pi)))).congr_deriv ?_
      field_simp [hr_ne]; ring
  have hdxx : HasDerivAt
      (fun s => -(3 / (8 * Real.pi)) *
        ((2 * (q *ᵥ ![s, y, z]) 0 * Real.sqrt (s ^ 2 + y ^ 2 + z ^ 2) ^ 2 -
          5 * s * quadForm ![s, y, z] q) / Real.sqrt (s ^ 2 + y ^ 2 + z ^ 2) ^ 7))
      (-(3 / (8 * Real.pi * r ^ 9)) *
        (2 * q 0 0 * r ^ 4 - 20 * x * (q *ᵥ ![x, y, z]) 0 * r ^ 2 -
          5 * quadForm ![x, y, z] q * r ^ 2 + 35 * x ^ 2 * quadForm ![x, y, z] q)) x := by
    have hv0 : HasDerivAt (fun s => (q *ᵥ ![s, y, z]) 0) (q 0 0) x := by
      have : (fun s => (q *ᵥ ![s, y, z]) 0) = fun s => q 0 0 * s + q 0 1 * y + q 0 2 * z := by
        funext s; exact (hv_exp s y z).1
      rw [this]
      simpa using (((hasDerivAt_id x).const_mul (q 0 0)).add_const (q 0 1 * y)).add_const (q 0 2 * z)
    have hr2_x : HasDerivAt (fun s => Real.sqrt (s ^ 2 + y ^ 2 + z ^ 2) ^ 2) (2 * x) x := by
      have heq : (fun s : ℝ => Real.sqrt (s ^ 2 + y ^ 2 + z ^ 2) ^ 2) =
          fun s => Real.sqrt (s ^ 2 + (y ^ 2 + z ^ 2)) ^ 2 := by funext s; ring_nf
      rw [heq]; simpa using hpow_d (y ^ 2 + z ^ 2) x 2 hx_pos le_rfl
    have hnum := ((hv0.const_mul 2).mul hr2_x).sub (((hasDerivAt_id x).const_mul 5).mul hPx)
    refine ((hnum.div hrx7 (pow_ne_zero 7 hr_ne)).const_mul (-(3 / (8 * Real.pi)))).congr_deriv ?_
    have hr_def : Real.sqrt (x ^ 2 + y ^ 2 + z ^ 2) = r := rfl
    simp only [Pi.sub_apply, Pi.mul_apply, id_eq, hr_def]
    field_simp [hr_ne]; ring
  have hdyy : HasDerivAt
      (fun s => -(3 / (8 * Real.pi)) *
        ((2 * (q *ᵥ ![x, s, z]) 1 * Real.sqrt (x ^ 2 + s ^ 2 + z ^ 2) ^ 2 -
          5 * s * quadForm ![x, s, z] q) / Real.sqrt (x ^ 2 + s ^ 2 + z ^ 2) ^ 7))
      (-(3 / (8 * Real.pi * r ^ 9)) *
        (2 * q 1 1 * r ^ 4 - 20 * y * (q *ᵥ ![x, y, z]) 1 * r ^ 2 -
          5 * quadForm ![x, y, z] q * r ^ 2 + 35 * y ^ 2 * quadForm ![x, y, z] q)) y := by
    have hv1 : HasDerivAt (fun s => (q *ᵥ ![x, s, z]) 1) (q 1 1) y := by
      have : (fun s => (q *ᵥ ![x, s, z]) 1) = fun s => q 0 1 * x + q 1 1 * s + q 1 2 * z := by
        funext s; exact (hv_exp x s z).2.1
      rw [this]
      simpa using (((hasDerivAt_id y).const_mul (q 1 1)).const_add (q 0 1 * x)).add_const (q 1 2 * z)
    have hr2_y : HasDerivAt (fun s => Real.sqrt (x ^ 2 + s ^ 2 + z ^ 2) ^ 2) (2 * y) y := by
      have heq : (fun s : ℝ => Real.sqrt (x ^ 2 + s ^ 2 + z ^ 2) ^ 2) =
          fun s => Real.sqrt (s ^ 2 + (x ^ 2 + z ^ 2)) ^ 2 := by funext s; ring_nf
      rw [heq]; simpa using hpow_d (x ^ 2 + z ^ 2) y 2 hy_pos le_rfl
    have hnum := ((hv1.const_mul 2).mul hr2_y).sub (((hasDerivAt_id y).const_mul 5).mul hPy)
    refine ((hnum.div hry7 (pow_ne_zero 7 hr_ne)).const_mul (-(3 / (8 * Real.pi)))).congr_deriv ?_
    have hr_def : Real.sqrt (x ^ 2 + y ^ 2 + z ^ 2) = r := rfl
    simp only [Pi.sub_apply, Pi.mul_apply, id_eq, hr_def]
    field_simp [hr_ne]; ring
  have hdzz : HasDerivAt
      (fun s => -(3 / (8 * Real.pi)) *
        ((2 * (q *ᵥ ![x, y, s]) 2 * Real.sqrt (x ^ 2 + y ^ 2 + s ^ 2) ^ 2 -
          5 * s * quadForm ![x, y, s] q) / Real.sqrt (x ^ 2 + y ^ 2 + s ^ 2) ^ 7))
      (-(3 / (8 * Real.pi * r ^ 9)) *
        (2 * q 2 2 * r ^ 4 - 20 * z * (q *ᵥ ![x, y, z]) 2 * r ^ 2 -
          5 * quadForm ![x, y, z] q * r ^ 2 + 35 * z ^ 2 * quadForm ![x, y, z] q)) z := by
    have hv2 : HasDerivAt (fun s => (q *ᵥ ![x, y, s]) 2) (q 2 2) z := by
      have : (fun s => (q *ᵥ ![x, y, s]) 2) = fun s => q 0 2 * x + q 1 2 * y + q 2 2 * s := by
        funext s; exact (hv_exp x y s).2.2
      rw [this]
      simpa using ((hasDerivAt_id z).const_mul (q 2 2)).const_add (q 0 2 * x + q 1 2 * y)
    have hr2_z : HasDerivAt (fun s => Real.sqrt (x ^ 2 + y ^ 2 + s ^ 2) ^ 2) (2 * z) z := by
      have heq : (fun s : ℝ => Real.sqrt (x ^ 2 + y ^ 2 + s ^ 2) ^ 2) =
          fun s => Real.sqrt (s ^ 2 + (x ^ 2 + y ^ 2)) ^ 2 := by funext s; ring_nf
      rw [heq]; simpa using hpow_d (x ^ 2 + y ^ 2) z 2 hz_pos le_rfl
    have hnum := ((hv2.const_mul 2).mul hr2_z).sub (((hasDerivAt_id z).const_mul 5).mul hPz)
    refine ((hnum.div hrz7 (pow_ne_zero 7 hr_ne)).const_mul (-(3 / (8 * Real.pi)))).congr_deriv ?_
    have hr_def : Real.sqrt (x ^ 2 + y ^ 2 + z ^ 2) = r := rfl
    simp only [Pi.sub_apply, Pi.mul_apply, id_eq, hr_def]
    field_simp [hr_ne]; ring
  refine ⟨hgrad, hdxx, hdyy, hdzz, ?_⟩
  have hdotP : x * (q *ᵥ ![x, y, z]) 0 + y * (q *ᵥ ![x, y, z]) 1 + z * (q *ᵥ ![x, y, z]) 2 =
      quadForm ![x, y, z] q := by
    rw [hP_exp, (hv_exp x y z).1, (hv_exp x y z).2.1, (hv_exp x y z).2.2]; ring
  have hnum0 :
      (2 * q 0 0 * r ^ 4 - 20 * x * (q *ᵥ ![x, y, z]) 0 * r ^ 2 -
        5 * quadForm ![x, y, z] q * r ^ 2 + 35 * x ^ 2 * quadForm ![x, y, z] q) +
      (2 * q 1 1 * r ^ 4 - 20 * y * (q *ᵥ ![x, y, z]) 1 * r ^ 2 -
        5 * quadForm ![x, y, z] q * r ^ 2 + 35 * y ^ 2 * quadForm ![x, y, z] q) +
      (2 * q 2 2 * r ^ 4 - 20 * z * (q *ᵥ ![x, y, z]) 2 * r ^ 2 -
        5 * quadForm ![x, y, z] q * r ^ 2 + 35 * z ^ 2 * quadForm ![x, y, z] q) = 0 := by
    linear_combination 2 * r ^ 4 * htr_exp - 20 * r ^ 2 * hdotP -
      35 * quadForm ![x, y, z] q * hr_sq
  linear_combination -(3 / (8 * Real.pi * r ^ 9)) * hnum0

-- Theorem 105(b3): Uniaxial azimuthal Hessian eigenvalue λ_φ(r, θ)
private lemma thm105_part_b3 :
      (∀ (q33 r θ : ℝ), 0 < r →
        let q : Mat3 := Matrix.diagonal ![-q33 / 2, -q33 / 2, q33]
        let x := r * Real.sin θ
        let z := r * Real.cos θ
        let p : Vec3 := ![x, 0, z]
        let rr := Real.sqrt (x ^ 2 + 0 ^ 2 + z ^ 2)
        let P := quadForm p q
        let v := q *ᵥ p
        let dyy := -(3 / (8 * Real.pi * rr ^ 9)) * (2 * q 1 1 * rr ^ 4 - 20 * 0 * v 1 * rr ^ 2 - 5 * P * rr ^ 2 + 35 * 0 ^ 2 * P)
        dyy = (9 * q33 / (16 * Real.pi * r ^ 5)) * (5 * Real.cos θ ^ 2 - 1) ∧
        (∀ E_perp E_par : ℝ, q33 = (4 / 3 : ℝ) * (E_perp - 2 * E_par) →
          dyy = (3 * (E_perp - 2 * E_par) / (4 * Real.pi * r ^ 5)) * (5 * Real.cos θ ^ 2 - 1)) ∧
        (5 * Real.cos θ ^ 2 - 1 = 0 ↔ Real.cos θ ^ 2 = 1 / 5)) := by
  intro q33 r θ hr
  dsimp only
  have hr_ne : r ≠ 0 := ne_of_gt hr
  have hsc := Real.sin_sq_add_cos_sq θ
  have hrr : Real.sqrt ((r * Real.sin θ) ^ 2 + 0 ^ 2 + (r * Real.cos θ) ^ 2) = r := by
    have h1 : (r * Real.sin θ) ^ 2 + 0 ^ 2 + (r * Real.cos θ) ^ 2 = r ^ 2 := by
      linear_combination r ^ 2 * hsc
    rw [h1, Real.sqrt_sq (le_of_lt hr)]
  have hP : quadForm ![r * Real.sin θ, 0, r * Real.cos θ] (Matrix.diagonal ![-q33 / 2, -q33 / 2, q33]) =
      (q33 * r ^ 2 / 2) * (3 * Real.cos θ ^ 2 - 1) := by
    simp only [quadForm, Matrix.diagonal, Matrix.of_apply, Fin.sum_univ_three,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
      Matrix.tail_cons, ↓reduceIte, Fin.reduceEq]
    linear_combination -(q33 * r ^ 2 / 2) * hsc
  have hq11 : (Matrix.diagonal ![-q33 / 2, -q33 / 2, q33] : Mat3) 1 1 = -q33 / 2 := by
    simp [Matrix.diagonal]
  have hdyy :
      -(3 / (8 * Real.pi * Real.sqrt ((r * Real.sin θ) ^ 2 + 0 ^ 2 + (r * Real.cos θ) ^ 2) ^ 9)) *
        (2 * (Matrix.diagonal ![-q33 / 2, -q33 / 2, q33] : Mat3) 1 1 *
            Real.sqrt ((r * Real.sin θ) ^ 2 + 0 ^ 2 + (r * Real.cos θ) ^ 2) ^ 4 -
          20 * 0 * (Matrix.diagonal ![-q33 / 2, -q33 / 2, q33] *ᵥ ![r * Real.sin θ, 0, r * Real.cos θ]) 1 *
            Real.sqrt ((r * Real.sin θ) ^ 2 + 0 ^ 2 + (r * Real.cos θ) ^ 2) ^ 2 -
          5 * quadForm ![r * Real.sin θ, 0, r * Real.cos θ] (Matrix.diagonal ![-q33 / 2, -q33 / 2, q33]) *
            Real.sqrt ((r * Real.sin θ) ^ 2 + 0 ^ 2 + (r * Real.cos θ) ^ 2) ^ 2 +
          35 * 0 ^ 2 * quadForm ![r * Real.sin θ, 0, r * Real.cos θ] (Matrix.diagonal ![-q33 / 2, -q33 / 2, q33])) =
      (9 * q33 / (16 * Real.pi * r ^ 5)) * (5 * Real.cos θ ^ 2 - 1) := by
    rw [hrr, hq11, hP]
    have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
    field_simp [hr_ne, hpi]; ring
  refine ⟨hdyy, ?_, ?_⟩
  · intro E_perp E_par hq33
    rw [hdyy, hq33]
    have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
    field_simp [hr_ne, hpi]; ring
  · constructor <;> intro h <;> linarith

-- Theorem 105(b4): Explicit polynomial stealth boundary-leakage witness on B_1
private lemma thm105_part_b4 :
      (let u : Vec3 → Vec3 := fun p =>
          ![-2 * p 0 * p 2 - 2 * Real.sqrt 6 * p 1,
            -2 * p 1 * p 2 + 2 * Real.sqrt 6 * p 0,
            4 * (p 0 ^ 2 + p 1 ^ 2) + 2 * p 2 ^ 2]
       let gradU : Vec3 → Mat3 := fun p =>
          Matrix.of ![![-2 * p 2, -2 * Real.sqrt 6, -2 * p 0],
                      ![2 * Real.sqrt 6, -2 * p 2, -2 * p 1],
                      ![8 * p 0, 8 * p 1, 4 * p 2]]
       let q2 : Vec3 → ℝ := fun p => 2 * invQ (gradU p)
       let ez : Vec3 := ![0, 0, 1]
       (∀ x y z : ℝ,
         HasGrad3D (fun a b c => u ![a, b, c] 0) (gradU ![x, y, z] 0 0) (gradU ![x, y, z] 0 1) (gradU ![x, y, z] 0 2) x y z ∧
         HasGrad3D (fun a b c => u ![a, b, c] 1) (gradU ![x, y, z] 1 0) (gradU ![x, y, z] 1 1) (gradU ![x, y, z] 1 2) x y z ∧
         HasGrad3D (fun a b c => u ![a, b, c] 2) (gradU ![x, y, z] 2 0) (gradU ![x, y, z] 2 1) (gradU ![x, y, z] 2 2) x y z ∧
         (gradU ![x, y, z]).trace = 0) ∧
       dirPerpEnergy 1 ez u = (688 * Real.pi / 105) ∧
       dirParEnergy 1 ez u = (344 * Real.pi / 105) ∧
       dirPerpEnergy 1 ez u = 2 * dirParEnergy 1 ez u ∧
       quadMomentBall 1 q2 2 2 = -(128 * Real.pi / 45) ∧
       quadBoundaryFlux 1 u gradU 2 2 = -(128 * Real.pi / 45) ∧
       quadMomentBall 1 q2 2 2 ≠ 0) := by
  dsimp only
  set u : Vec3 → Vec3 := fun p =>
    ![-2 * p 0 * p 2 - 2 * Real.sqrt 6 * p 1,
      -2 * p 1 * p 2 + 2 * Real.sqrt 6 * p 0,
      4 * (p 0 ^ 2 + p 1 ^ 2) + 2 * p 2 ^ 2]
  set gradU : Vec3 → Mat3 := fun p =>
    Matrix.of ![![-2 * p 2, -2 * Real.sqrt 6, -2 * p 0],
                ![2 * Real.sqrt 6, -2 * p 2, -2 * p 1],
                ![8 * p 0, 8 * p 1, 4 * p 2]]
  set q2 : Vec3 → ℝ := fun p => 2 * invQ (gradU p)
  set ez : Vec3 := ![0, 0, 1]
  have h6 : Real.sqrt 6 ^ 2 = 6 := Real.sq_sqrt (by norm_num)
  have hgrad_all : ∀ x y z : ℝ,
      HasGrad3D (fun a b c => u ![a, b, c] 0) (gradU ![x, y, z] 0 0) (gradU ![x, y, z] 0 1) (gradU ![x, y, z] 0 2) x y z ∧
      HasGrad3D (fun a b c => u ![a, b, c] 1) (gradU ![x, y, z] 1 0) (gradU ![x, y, z] 1 1) (gradU ![x, y, z] 1 2) x y z ∧
      HasGrad3D (fun a b c => u ![a, b, c] 2) (gradU ![x, y, z] 2 0) (gradU ![x, y, z] 2 1) (gradU ![x, y, z] 2 2) x y z ∧
      (gradU ![x, y, z]).trace = 0 := fun x y z => by
    simp only [u, gradU, Matrix.of_apply, Matrix.trace, Matrix.diag, Fin.sum_univ_three,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
      Matrix.tail_cons]
    refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩, by ring⟩
    · simpa using (((hasDerivAt_id x).const_mul (-2)).mul_const z).sub_const (2 * Real.sqrt 6 * y)
    · refine (((hasDerivAt_const y (-2 * x * z)).sub ((hasDerivAt_id y).const_mul (2 * Real.sqrt 6)))).congr_deriv ?_; ring
    · refine (((hasDerivAt_id z).const_mul (-2 * x)).sub_const (2 * Real.sqrt 6 * y)).congr_deriv ?_; ring
    · refine (((hasDerivAt_const x (-2 * y * z)).add ((hasDerivAt_id x).const_mul (2 * Real.sqrt 6)))).congr_deriv ?_; ring
    · simpa using (((hasDerivAt_id y).const_mul (-2)).mul_const z).add_const (2 * Real.sqrt 6 * x)
    · refine (((hasDerivAt_id z).const_mul (-2 * y)).add_const (2 * Real.sqrt 6 * x)).congr_deriv ?_; ring
    · refine ((((((hasDerivAt_id x).pow 2).add_const (y ^ 2)).const_mul 4).add_const (2 * z ^ 2))).congr_deriv ?_
      simp only [id_eq, Nat.cast_ofNat, Nat.reduceSub, pow_one]; ring
    · refine ((((((hasDerivAt_id y).pow 2).const_add (x ^ 2)).const_mul 4).add_const (2 * z ^ 2))).congr_deriv ?_
      simp only [id_eq, Nat.cast_ofNat, Nat.reduceSub, pow_one]; ring
    · refine ((hasDerivAt_const z (4 * (x ^ 2 + y ^ 2))).add (((hasDerivAt_id z).pow 2).const_mul 2)).congr_deriv ?_
      simp only [id_eq, Nat.cast_ofNat, Nat.reduceSub, pow_one]; ring
  have hq2_eq : ∀ p : Vec3, q2 p = 48 + 32 * (p 0 ^ 2 + p 1 ^ 2) - 24 * p 2 ^ 2 := fun p => by
    simp only [q2, invQ, gradU, Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.of_apply,
      Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons]
    linear_combination 8 * h6
  have hE_perp : dirPerpEnergy 1 ez u = 688 * Real.pi / 105 := by
    unfold dirPerpEnergy ballInt3D
    have hρ : ∀ ρ ∈ Set.uIcc (0 : ℝ) 1,
        (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          ρ ^ 2 * (vecSqNorm (u (sphPoint ρ μ φ)) - vecDot (u (sphPoint ρ μ φ)) ez ^ 2)) =
        (32 * Real.pi / 15) * ρ ^ 6 + (64 * Real.pi) * ρ ^ 4 := by
      intro ρ _
      have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
          (∫ φ in (0 : ℝ)..(2 * Real.pi),
            ρ ^ 2 * (vecSqNorm (u (sphPoint ρ μ φ)) - vecDot (u (sphPoint ρ μ φ)) ez ^ 2)) =
          8 * Real.pi * ρ ^ 6 * (1 - μ ^ 2) * μ ^ 2 + 48 * Real.pi * ρ ^ 4 * (1 - μ ^ 2) := by
        intro μ hμ
        have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
        have hsq : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith only [hμ'.1, hμ'.2])
        have hpt : ∀ φ : ℝ,
            ρ ^ 2 * (vecSqNorm (u (sphPoint ρ μ φ)) - vecDot (u (sphPoint ρ μ φ)) ez ^ 2) =
            4 * ρ ^ 6 * (1 - μ ^ 2) * μ ^ 2 + 24 * ρ ^ 4 * (1 - μ ^ 2) := fun φ => by
          have hcs := Real.sin_sq_add_cos_sq φ
          simp only [m37_vecSqNorm_expand, m37_vecDot_expand, u, ez, sphPoint,
            Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
            Matrix.tail_cons]
          linear_combination
            (4 * ρ ^ 6 * μ ^ 2 + 4 * ρ ^ 4 * Real.sqrt 6 ^ 2) * Real.sqrt (1 - μ ^ 2) ^ 2 * hcs +
            (4 * ρ ^ 6 * μ ^ 2 + 24 * ρ ^ 4) * hsq +
            4 * ρ ^ 4 * Real.sqrt (1 - μ ^ 2) ^ 2 * h6
        simp_rw [hpt, intervalIntegral.integral_const, smul_eq_mul]; ring
      rw [intervalIntegral.integral_congr hμ]
      have hrew : (fun μ : ℝ => 8 * Real.pi * ρ ^ 6 * (1 - μ ^ 2) * μ ^ 2 + 48 * Real.pi * ρ ^ 4 * (1 - μ ^ 2)) =
          fun μ => (48 * Real.pi * ρ ^ 4) + 0 * μ + (8 * Real.pi * ρ ^ 6 - 48 * Real.pi * ρ ^ 4) * μ ^ 2 +
            0 * μ ^ 3 + (-8 * Real.pi * ρ ^ 6) * μ ^ 4 := by funext μ; ring
      rw [hrew, m37_int_poly4_mu]; ring
    rw [intervalIntegral.integral_congr hρ,
      intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
      m37_int_pow_ab 0 1 6, m37_int_pow_ab 0 1 4]
    norm_num; ring
  have hE_par : dirParEnergy 1 ez u = 344 * Real.pi / 105 := by
    unfold dirParEnergy ballInt3D
    have hρ : ∀ ρ ∈ Set.uIcc (0 : ℝ) 1,
        (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          ρ ^ 2 * vecDot (u (sphPoint ρ μ φ)) ez ^ 2) = (688 * Real.pi / 15) * ρ ^ 6 := by
      intro ρ _
      have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
          (∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * vecDot (u (sphPoint ρ μ φ)) ez ^ 2) =
          8 * Real.pi * ρ ^ 6 * (2 - μ ^ 2) ^ 2 := by
        intro μ hμ
        have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
        have hsq : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith only [hμ'.1, hμ'.2])
        have hpt : ∀ φ : ℝ,
            ρ ^ 2 * vecDot (u (sphPoint ρ μ φ)) ez ^ 2 = 4 * ρ ^ 6 * (2 - μ ^ 2) ^ 2 := fun φ => by
          have hcs := Real.sin_sq_add_cos_sq φ
          have hxy : (ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ) ^ 2 +
              (ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ) ^ 2 = ρ ^ 2 * (1 - μ ^ 2) := by
            linear_combination ρ ^ 2 * Real.sqrt (1 - μ ^ 2) ^ 2 * hcs + ρ ^ 2 * hsq
          simp only [m37_vecDot_expand, u, ez, sphPoint, Matrix.cons_val_zero, Matrix.cons_val_one,
            Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
          rw [hxy]; ring
        simp_rw [hpt, intervalIntegral.integral_const, smul_eq_mul]; ring
      rw [intervalIntegral.integral_congr hμ]
      have hrew : (fun μ : ℝ => 8 * Real.pi * ρ ^ 6 * (2 - μ ^ 2) ^ 2) =
          fun μ => (32 * Real.pi * ρ ^ 6) + 0 * μ + (-32 * Real.pi * ρ ^ 6) * μ ^ 2 +
            0 * μ ^ 3 + (8 * Real.pi * ρ ^ 6) * μ ^ 4 := by funext μ; ring
      rw [hrew, m37_int_poly4_mu]; ring
    rw [intervalIntegral.integral_congr hρ, intervalIntegral.integral_const_mul, m37_int_pow_ab 0 1 6]
    norm_num; ring
  have hq33 : quadMomentBall 1 q2 2 2 = -(128 * Real.pi / 45) := by
    simp only [quadMomentBall, Matrix.of_apply, ballInt3D]
    have hρ : ∀ ρ ∈ Set.uIcc (0 : ℝ) 1,
        (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          ρ ^ 2 * (quadWeight (sphPoint ρ μ φ) 2 2 * q2 (sphPoint ρ μ φ))) =
        -(896 * Real.pi / 45) * ρ ^ 6 := by
      intro ρ _
      have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
          (∫ φ in (0 : ℝ)..(2 * Real.pi),
            ρ ^ 2 * (quadWeight (sphPoint ρ μ φ) 2 2 * q2 (sphPoint ρ μ φ))) =
          2 * Real.pi * ρ ^ 4 * (μ ^ 2 - 1 / 3) * (48 + 32 * ρ ^ 2 - 56 * ρ ^ 2 * μ ^ 2) := by
        intro μ hμ
        have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
        have hsq : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith only [hμ'.1, hμ'.2])
        have hpt : ∀ φ : ℝ,
            ρ ^ 2 * (quadWeight (sphPoint ρ μ φ) 2 2 * q2 (sphPoint ρ μ φ)) =
            ρ ^ 4 * (μ ^ 2 - 1 / 3) * (48 + 32 * ρ ^ 2 - 56 * ρ ^ 2 * μ ^ 2) := fun φ => by
          rw [hq2_eq]
          have hcs := Real.sin_sq_add_cos_sq φ
          have hxy : (ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ) ^ 2 +
              (ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ) ^ 2 = ρ ^ 2 * (1 - μ ^ 2) := by
            linear_combination ρ ^ 2 * Real.sqrt (1 - μ ^ 2) ^ 2 * hcs + ρ ^ 2 * hsq
          unfold quadWeight; dsimp only [Matrix.of_apply]
          rw [m37_sphPoint_sqNorm ρ hμ φ]
          simp only [↓reduceIte, mul_one, sphPoint, Matrix.cons_val_zero, Matrix.cons_val_one,
            Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
          rw [hxy]; ring
        simp_rw [hpt, intervalIntegral.integral_const, smul_eq_mul]; ring
      rw [intervalIntegral.integral_congr hμ]
      have hrew : (fun μ : ℝ => 2 * Real.pi * ρ ^ 4 * (μ ^ 2 - 1 / 3) * (48 + 32 * ρ ^ 2 - 56 * ρ ^ 2 * μ ^ 2)) =
          fun μ => (-2 * Real.pi * ρ ^ 4 * (16 + (32 / 3 : ℝ) * ρ ^ 2)) + 0 * μ +
            (2 * Real.pi * ρ ^ 4 * (48 + (152 / 3 : ℝ) * ρ ^ 2)) * μ ^ 2 + 0 * μ ^ 3 +
            (-112 * Real.pi * ρ ^ 6) * μ ^ 4 := by funext μ; ring
      rw [hrew, m37_int_poly4_mu]; ring
    rw [intervalIntegral.integral_congr hρ, intervalIntegral.integral_const_mul, m37_int_pow_ab 0 1 6]
    norm_num; ring
  have hB33 : quadBoundaryFlux 1 u gradU 2 2 = -(128 * Real.pi / 45) := by
    simp only [quadBoundaryFlux, Matrix.of_apply, ↓reduceIte]
    have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
        (∫ φ in (0 : ℝ)..(2 * Real.pi),
          (1 : ℝ) ^ 2 * (-quadWeight (sphPoint 1 μ φ) 2 2 *
              vecDot (gradU (sphPoint 1 μ φ) *ᵥ u (sphPoint 1 μ φ)) (sphUnitVec μ φ) +
            (sphPoint 1 μ φ 2 * u (sphPoint 1 μ φ) 2 + sphPoint 1 μ φ 2 * u (sphPoint 1 μ φ) 2 -
              (2 / 3 : ℝ) * vecDot (sphPoint 1 μ φ) (u (sphPoint 1 μ φ)) * 1) *
              vecDot (u (sphPoint 1 μ φ)) (sphUnitVec μ φ))) =
        2 * Real.pi * (-(32 / 3 : ℝ) + (176 / 3 : ℝ) * μ ^ 2 - 48 * μ ^ 4) := by
      intro μ hμ
      have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
      have hsq : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith only [hμ'.1, hμ'.2])
      have hpt : ∀ φ : ℝ,
          (1 : ℝ) ^ 2 * (-quadWeight (sphPoint 1 μ φ) 2 2 *
              vecDot (gradU (sphPoint 1 μ φ) *ᵥ u (sphPoint 1 μ φ)) (sphUnitVec μ φ) +
            (sphPoint 1 μ φ 2 * u (sphPoint 1 μ φ) 2 + sphPoint 1 μ φ 2 * u (sphPoint 1 μ φ) 2 -
              (2 / 3 : ℝ) * vecDot (sphPoint 1 μ φ) (u (sphPoint 1 μ φ)) * 1) *
              vecDot (u (sphPoint 1 μ φ)) (sphUnitVec μ φ)) =
          -(32 / 3 : ℝ) + (176 / 3 : ℝ) * μ ^ 2 - 48 * μ ^ 4 := fun φ => by
        have hcs := Real.sin_sq_add_cos_sq φ
        have hxy : (1 * Real.sqrt (1 - μ ^ 2) * Real.cos φ) ^ 2 +
            (1 * Real.sqrt (1 - μ ^ 2) * Real.sin φ) ^ 2 = 1 - μ ^ 2 := by
          linear_combination Real.sqrt (1 - μ ^ 2) ^ 2 * hcs + hsq
        have hxy4 : ((Real.sqrt (1 - μ ^ 2) * Real.cos φ) ^ 2 +
            (Real.sqrt (1 - μ ^ 2) * Real.sin φ) ^ 2) ^ 2 = (1 - μ ^ 2) ^ 2 := by
          have hxy' : (Real.sqrt (1 - μ ^ 2) * Real.cos φ) ^ 2 +
              (Real.sqrt (1 - μ ^ 2) * Real.sin φ) ^ 2 = 1 - μ ^ 2 := by
            simpa only [one_mul] using hxy
          rw [hxy']
        have hun : vecDot (u (sphPoint 1 μ φ)) (sphUnitVec μ φ) = 2 * μ := by
          simp only [m37_vecDot_expand, u, sphPoint, sphUnitVec, Matrix.cons_val_zero,
            Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
          linear_combination 2 * μ * (Real.sqrt (1 - μ ^ 2) ^ 2 * hcs + hsq)
        have hyu : vecDot (sphPoint 1 μ φ) (u (sphPoint 1 μ φ)) = 2 * μ := by
          simp only [m37_vecDot_expand, u, sphPoint, Matrix.cons_val_zero, Matrix.cons_val_one,
            Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
          linear_combination 2 * μ * (Real.sqrt (1 - μ ^ 2) ^ 2 * hcs + hsq)
        have hgn : vecDot (gradU (sphPoint 1 μ φ) *ᵥ u (sphPoint 1 μ φ)) (sphUnitVec μ φ) =
            -24 * (1 - μ ^ 2) - 8 * (1 - μ ^ 2) ^ 2 + 8 * μ ^ 4 := by
          simp only [m37_vecDot_expand, Matrix.mulVec, dotProduct, Fin.sum_univ_three,
            gradU, u, Matrix.of_apply, sphPoint, sphUnitVec, Matrix.cons_val_zero,
            Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
          linear_combination
            -4 * Real.sqrt 6 ^ 2 * (Real.sqrt (1 - μ ^ 2) ^ 2 * hcs + hsq) -
            4 * (1 - μ ^ 2) * h6 - 8 * hxy4
        have hu2 : u (sphPoint 1 μ φ) 2 = 4 - 2 * μ ^ 2 := by
          simp only [u, sphPoint, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
            Matrix.head_cons, Matrix.tail_cons]
          rw [hxy]; ring
        rw [hun, hyu, hgn, hu2]
        unfold quadWeight; dsimp only [Matrix.of_apply]
        rw [m37_sphPoint_sqNorm 1 hμ φ]
        simp only [↓reduceIte, mul_one, sphPoint, Matrix.cons_val_two, Matrix.head_cons,
          Matrix.tail_cons]
        ring
      simp_rw [hpt, intervalIntegral.integral_const, smul_eq_mul]; ring
    rw [intervalIntegral.integral_congr hμ]
    have hrew : (fun μ : ℝ => 2 * Real.pi * (-(32 / 3 : ℝ) + (176 / 3 : ℝ) * μ ^ 2 - 48 * μ ^ 4)) =
        fun μ => (-(64 / 3 : ℝ) * Real.pi) + 0 * μ + ((352 / 3 : ℝ) * Real.pi) * μ ^ 2 +
          0 * μ ^ 3 + (-96 * Real.pi) * μ ^ 4 := by funext μ; ring
    rw [hrew, m37_int_poly4_mu]; ring
  refine ⟨hgrad_all, hE_perp, hE_par, by linarith, hq33, hB33, ?_⟩
  rw [hq33]; exact neg_ne_zero.mpr (by positivity)

-- Theorem 105(b5): Universal ℓ = 1 poloidal flip for EVERY C¹ radial profile h with h(R²) = 0
private lemma thm105_part_b5 :
      (∀ (R : ℝ) (h h' : ℝ → ℝ),
        0 < R → Continuous h' → (∀ s : ℝ, HasDerivAt h (h' s) s) → h (R ^ 2) = 0 →
        let ez : Vec3 := ![0, 0, 1]
        let u_pol : Vec3 → Vec3 := fun p =>
          ![-p 0 * p 2 * h' (vecSqNorm p),
            -p 1 * p 2 * h' (vecSqNorm p),
            h (vecSqNorm p) + (p 0 ^ 2 + p 1 ^ 2) * h' (vecSqNorm p)]
        dirParEnergy R ez u_pol = 4 * dirPerpEnergy R ez u_pol ∧
        (4 / 3 : ℝ) * (dirPerpEnergy R ez u_pol - 2 * dirParEnergy R ez u_pol) =
          -(28 / 15 : ℝ) * (dirPerpEnergy R ez u_pol + dirParEnergy R ez u_pol) ∧
        (∀ (h'' : ℝ → ℝ), (∀ s : ℝ, HasDerivAt h' (h'' s) s) → ∀ x y z : ℝ,
          ∃ d0 d1 d2 : ℝ,
            HasDerivAt (fun s => u_pol ![s, y, z] 0) d0 x ∧
            HasDerivAt (fun s => u_pol ![x, s, z] 1) d1 y ∧
            HasDerivAt (fun s => u_pol ![x, y, s] 2) d2 z ∧
            d0 + d1 + d2 = 0)) := by
  intro R h h' hR hcont_h' hderiv_h hR0
  dsimp only
  set ez : Vec3 := ![0, 0, 1]
  set u_pol : Vec3 → Vec3 := fun p =>
    ![-p 0 * p 2 * h' (vecSqNorm p),
      -p 1 * p 2 * h' (vecSqNorm p),
      h (vecSqNorm p) + (p 0 ^ 2 + p 1 ^ 2) * h' (vecSqNorm p)]
  have hcont_h : Continuous h := continuous_iff_continuousAt.mpr fun s => (hderiv_h s).continuousAt
  have hE_perp :
      dirPerpEnergy R ez u_pol =
        (4 * Real.pi / 15) * ∫ ρ in (0 : ℝ)..R, ρ ^ 6 * h' (ρ ^ 2) ^ 2 := by
    unfold dirPerpEnergy ballInt3D
    have hρ : ∀ ρ ∈ Set.uIcc (0 : ℝ) R,
        (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          ρ ^ 2 * (vecSqNorm (u_pol (sphPoint ρ μ φ)) - vecDot (u_pol (sphPoint ρ μ φ)) ez ^ 2)) =
        (8 * Real.pi / 15) * (ρ ^ 6 * h' (ρ ^ 2) ^ 2) := by
      intro ρ _
      have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
          (∫ φ in (0 : ℝ)..(2 * Real.pi),
            ρ ^ 2 * (vecSqNorm (u_pol (sphPoint ρ μ φ)) - vecDot (u_pol (sphPoint ρ μ φ)) ez ^ 2)) =
          2 * Real.pi * ρ ^ 6 * h' (ρ ^ 2) ^ 2 * (1 - μ ^ 2) * μ ^ 2 := by
        intro μ hμ
        have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
        have hsq : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith only [hμ'.1, hμ'.2])
        have hpt : ∀ φ : ℝ,
            ρ ^ 2 * (vecSqNorm (u_pol (sphPoint ρ μ φ)) - vecDot (u_pol (sphPoint ρ μ φ)) ez ^ 2) =
            ρ ^ 6 * h' (ρ ^ 2) ^ 2 * (1 - μ ^ 2) * μ ^ 2 := fun φ => by
          have hcs := Real.sin_sq_add_cos_sq φ
          dsimp only [u_pol, ez]
          rw [m37_sphPoint_sqNorm ρ hμ φ]
          simp only [m37_vecSqNorm_expand, m37_vecDot_expand, sphPoint, Matrix.cons_val_zero,
            Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
          linear_combination ρ ^ 6 * μ ^ 2 * h' (ρ ^ 2) ^ 2 * (Real.sqrt (1 - μ ^ 2) ^ 2 * hcs + hsq)
        simp_rw [hpt, intervalIntegral.integral_const, smul_eq_mul]; ring
      rw [intervalIntegral.integral_congr hμ]
      have hrew : (fun μ : ℝ => 2 * Real.pi * ρ ^ 6 * h' (ρ ^ 2) ^ 2 * (1 - μ ^ 2) * μ ^ 2) =
          fun μ => 0 + 0 * μ + (2 * Real.pi * ρ ^ 6 * h' (ρ ^ 2) ^ 2) * μ ^ 2 +
            0 * μ ^ 3 + (-2 * Real.pi * ρ ^ 6 * h' (ρ ^ 2) ^ 2) * μ ^ 4 := by funext μ; ring
      rw [hrew, m37_int_poly4_mu]; ring
    rw [intervalIntegral.integral_congr hρ, intervalIntegral.integral_const_mul]; ring
  have hE_par :
      dirParEnergy R ez u_pol =
        (16 * Real.pi / 15) * ∫ ρ in (0 : ℝ)..R, ρ ^ 6 * h' (ρ ^ 2) ^ 2 := by
    unfold dirParEnergy ballInt3D
    have hρ : ∀ ρ ∈ Set.uIcc (0 : ℝ) R,
        (∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          ρ ^ 2 * vecDot (u_pol (sphPoint ρ μ φ)) ez ^ 2) =
        (2 * Real.pi) * (2 * ρ ^ 2 * h (ρ ^ 2) ^ 2 + (8 / 3 : ℝ) * ρ ^ 4 * h (ρ ^ 2) * h' (ρ ^ 2)) +
        (32 * Real.pi / 15) * (ρ ^ 6 * h' (ρ ^ 2) ^ 2) := by
      intro ρ _
      have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
          (∫ φ in (0 : ℝ)..(2 * Real.pi), ρ ^ 2 * vecDot (u_pol (sphPoint ρ μ φ)) ez ^ 2) =
          2 * Real.pi * ρ ^ 2 * (h (ρ ^ 2) + ρ ^ 2 * (1 - μ ^ 2) * h' (ρ ^ 2)) ^ 2 := by
        intro μ hμ
        have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
        have hsq : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith only [hμ'.1, hμ'.2])
        have hpt : ∀ φ : ℝ,
            ρ ^ 2 * vecDot (u_pol (sphPoint ρ μ φ)) ez ^ 2 =
            ρ ^ 2 * (h (ρ ^ 2) + ρ ^ 2 * (1 - μ ^ 2) * h' (ρ ^ 2)) ^ 2 := fun φ => by
          have hcs := Real.sin_sq_add_cos_sq φ
          have hxy : (ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ) ^ 2 +
              (ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ) ^ 2 = ρ ^ 2 * (1 - μ ^ 2) := by
            linear_combination ρ ^ 2 * Real.sqrt (1 - μ ^ 2) ^ 2 * hcs + ρ ^ 2 * hsq
          dsimp only [u_pol, ez]
          rw [m37_sphPoint_sqNorm ρ hμ φ]
          simp only [m37_vecDot_expand, sphPoint, Matrix.cons_val_zero, Matrix.cons_val_one,
            Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
          rw [hxy]; ring
        simp_rw [hpt, intervalIntegral.integral_const, smul_eq_mul]; ring
      rw [intervalIntegral.integral_congr hμ]
      have hrew : (fun μ : ℝ => 2 * Real.pi * ρ ^ 2 * (h (ρ ^ 2) + ρ ^ 2 * (1 - μ ^ 2) * h' (ρ ^ 2)) ^ 2) =
          fun μ => (2 * Real.pi * ρ ^ 2 * (h (ρ ^ 2) + ρ ^ 2 * h' (ρ ^ 2)) ^ 2) + 0 * μ +
            (-4 * Real.pi * ρ ^ 4 * h' (ρ ^ 2) * (h (ρ ^ 2) + ρ ^ 2 * h' (ρ ^ 2))) * μ ^ 2 +
            0 * μ ^ 3 + (2 * Real.pi * ρ ^ 6 * h' (ρ ^ 2) ^ 2) * μ ^ 4 := by funext μ; ring
      rw [hrew, m37_int_poly4_mu]; ring
    have htot0 :
        ∫ ρ in (0 : ℝ)..R, (2 * ρ ^ 2 * h (ρ ^ 2) ^ 2 + (8 / 3 : ℝ) * ρ ^ 4 * h (ρ ^ 2) * h' (ρ ^ 2)) = 0 := by
      have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
        (f := fun ρ : ℝ => (2 / 3 : ℝ) * ρ ^ 3 * h (ρ ^ 2) ^ 2)
        (f' := fun ρ : ℝ => 2 * ρ ^ 2 * h (ρ ^ 2) ^ 2 + (8 / 3 : ℝ) * ρ ^ 4 * h (ρ ^ 2) * h' (ρ ^ 2))
        (a := 0) (b := R)
        (fun ρ _ => by
          have hcomp : HasDerivAt (fun s : ℝ => h (s ^ 2)) (h' (ρ ^ 2) * (2 * ρ)) ρ := by
            have hsq : HasDerivAt (fun s : ℝ => s ^ 2) (2 * ρ) ρ :=
              ((hasDerivAt_id ρ).pow 2).congr_deriv (by simp only [id_eq, Nat.cast_ofNat, Nat.reduceSub, pow_one]; ring)
            exact (hderiv_h (ρ ^ 2)).comp ρ hsq
          have hd := (((hasDerivAt_id ρ).pow 3).const_mul (2 / 3 : ℝ)).mul (hcomp.pow 2)
          refine hd.congr_deriv ?_
          simp only [Pi.pow_apply, id_eq, Nat.cast_ofNat, Nat.reduceSub, pow_one]; ring)
        (Continuous.intervalIntegrable (by
          have hc1 : Continuous (fun ρ : ℝ => h (ρ ^ 2)) := hcont_h.comp (continuous_id.pow 2)
          have hc2 : Continuous (fun ρ : ℝ => h' (ρ ^ 2)) := hcont_h'.comp (continuous_id.pow 2)
          exact ((continuous_const.mul (continuous_id.pow 2)).mul (hc1.pow 2)).add
            (((continuous_const.mul (continuous_id.pow 4)).mul hc1).mul hc2)) _ _)
      rw [hftc, hR0]; ring
    have hc_t1 : Continuous (fun ρ : ℝ =>
        2 * Real.pi * (2 * ρ ^ 2 * h (ρ ^ 2) ^ 2 + (8 / 3 : ℝ) * ρ ^ 4 * h (ρ ^ 2) * h' (ρ ^ 2))) := by
      have hc1 : Continuous (fun ρ : ℝ => h (ρ ^ 2)) := hcont_h.comp (continuous_id.pow 2)
      have hc2 : Continuous (fun ρ : ℝ => h' (ρ ^ 2)) := hcont_h'.comp (continuous_id.pow 2)
      exact continuous_const.mul (((continuous_const.mul (continuous_id.pow 2)).mul (hc1.pow 2)).add
        (((continuous_const.mul (continuous_id.pow 4)).mul hc1).mul hc2))
    have hc_t2 : Continuous (fun ρ : ℝ => (32 * Real.pi / 15) * (ρ ^ 6 * h' (ρ ^ 2) ^ 2)) :=
      continuous_const.mul ((continuous_id.pow 6).mul ((hcont_h'.comp (continuous_id.pow 2)).pow 2))
    rw [intervalIntegral.integral_congr hρ,
      intervalIntegral.integral_add (hc_t1.intervalIntegrable _ _) (hc_t2.intervalIntegrable _ _),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul, htot0]
    ring
  refine ⟨by rw [hE_par, hE_perp]; ring, by rw [hE_par, hE_perp]; ring, ?_⟩
  -- HasDerivAt-certified divergence-free div u_pol = 0 when h' is differentiable
  intro h'' hderiv_h' x y z
  have hr2_x : HasDerivAt (fun s : ℝ => vecSqNorm ![s, y, z]) (2 * x) x := by
    have : (fun s : ℝ => vecSqNorm ![s, y, z]) = fun s => s ^ 2 + y ^ 2 + z ^ 2 := by
      funext s; simp only [m37_vecSqNorm_expand, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
    rw [this]; simpa using (((hasDerivAt_id x).pow 2).add_const (y ^ 2)).add_const (z ^ 2)
  have hr2_y : HasDerivAt (fun s : ℝ => vecSqNorm ![x, s, z]) (2 * y) y := by
    have : (fun s : ℝ => vecSqNorm ![x, s, z]) = fun s => x ^ 2 + s ^ 2 + z ^ 2 := by
      funext s; simp only [m37_vecSqNorm_expand, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
    rw [this]; simpa using (((hasDerivAt_id y).pow 2).const_add (x ^ 2)).add_const (z ^ 2)
  have hr2_z : HasDerivAt (fun s : ℝ => vecSqNorm ![x, y, s]) (2 * z) z := by
    have : (fun s : ℝ => vecSqNorm ![x, y, s]) = fun s => x ^ 2 + y ^ 2 + s ^ 2 := by
      funext s; simp only [m37_vecSqNorm_expand, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
    rw [this]; simpa using ((hasDerivAt_id z).pow 2).const_add (x ^ 2 + y ^ 2)
  have hd0 : HasDerivAt (fun s => u_pol ![s, y, z] 0)
      (-z * h' (vecSqNorm ![x, y, z]) - 2 * x ^ 2 * z * h'' (vecSqNorm ![x, y, z])) x := by
    have : (fun s => u_pol ![s, y, z] 0) = fun s => (-s * z) * h' (vecSqNorm ![s, y, z]) := by
      funext s; simp only [u_pol, Matrix.cons_val_zero, Matrix.cons_val_two, Matrix.head_cons,
        Matrix.tail_cons]
    rw [this]
    refine ((((hasDerivAt_id x).neg.mul_const z).mul
      ((hderiv_h' (vecSqNorm ![x, y, z])).comp x hr2_x))).congr_deriv ?_
    simp only [Function.comp_apply, Pi.neg_apply, id_eq]; ring
  have hd1 : HasDerivAt (fun s => u_pol ![x, s, z] 1)
      (-z * h' (vecSqNorm ![x, y, z]) - 2 * y ^ 2 * z * h'' (vecSqNorm ![x, y, z])) y := by
    have : (fun s => u_pol ![x, s, z] 1) = fun s => (-s * z) * h' (vecSqNorm ![x, s, z]) := by
      funext s; simp only [u_pol, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons]
    rw [this]
    refine ((((hasDerivAt_id y).neg.mul_const z).mul
      ((hderiv_h' (vecSqNorm ![x, y, z])).comp y hr2_y))).congr_deriv ?_
    simp only [Function.comp_apply, Pi.neg_apply, id_eq]; ring
  have hd2 : HasDerivAt (fun s => u_pol ![x, y, s] 2)
      (2 * z * h' (vecSqNorm ![x, y, z]) + 2 * (x ^ 2 + y ^ 2) * z * h'' (vecSqNorm ![x, y, z])) z := by
    have : (fun s => u_pol ![x, y, s] 2) =
        fun s => h (vecSqNorm ![x, y, s]) + (x ^ 2 + y ^ 2) * h' (vecSqNorm ![x, y, s]) := by
      funext s; simp only [u_pol, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons]
    rw [this]
    refine (((hderiv_h (vecSqNorm ![x, y, z])).comp z hr2_z).add
      (((hderiv_h' (vecSqNorm ![x, y, z])).comp z hr2_z).const_mul (x ^ 2 + y ^ 2))).congr_deriv ?_
    ring
  exact ⟨_, _, _, hd0, hd1, hd2, by ring⟩

-- Helper: swap one outer intervalIntegral past three nested intervalIntegrals for globally continuous G
private lemma m37_swap_1_with_3 {a b c1 d1 c2 d2 c3 d3 : ℝ}
    (hab : a ≤ b) (h1 : c1 ≤ d1) (h2 : c2 ≤ d2) (h3 : c3 ≤ d3)
    {G : ℝ → ℝ → ℝ → ℝ → ℝ}
    (hG : Continuous (fun p : ((ℝ × ℝ) × ℝ) × ℝ => G p.1.1.1 p.1.1.2 p.1.2 p.2)) :
    (∫ t in a..b, ∫ u in c1..d1, ∫ v in c2..d2, ∫ w in c3..d3, G t u v w) =
    (∫ u in c1..d1, ∫ v in c2..d2, ∫ w in c3..d3, ∫ t in a..b, G t u v w) := by
  have hc_w : Continuous (fun p : (ℝ × ℝ) × ℝ => ∫ w in c3..d3, G p.1.1 p.1.2 p.2 w) :=
    intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' hG c3 d3
  have hc_vw : Continuous (fun p : ℝ × ℝ => ∫ v in c2..d2, ∫ w in c3..d3, G p.1 p.2 v w) :=
    intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' hc_w c2 d2
  rw [m37_intervalIntegral_swap_cont hab h1 hc_vw.continuousOn]
  refine intervalIntegral.integral_congr fun u _ => ?_
  have hc_vw_u : Continuous (fun p : ℝ × ℝ => ∫ w in c3..d3, G p.1 u p.2 w) :=
    hc_w.comp ((continuous_fst.prodMk continuous_const).prodMk continuous_snd)
  rw [m37_intervalIntegral_swap_cont hab h2 hc_vw_u.continuousOn]
  refine intervalIntegral.integral_congr fun v _ => ?_
  have hc_w_uv : Continuous (fun p : ℝ × ℝ => G p.1 u v p.2) :=
    hG.comp (((continuous_fst.prodMk continuous_const).prodMk continuous_const).prodMk continuous_snd)
  exact m37_intervalIntegral_swap_cont hab h3 hc_w_uv.continuousOn

-- Helper: 6D Fubini swap of two 3D shell integrals for globally continuous F : Vec3 → Vec3 → ℝ
private lemma m37_shellInt3D_swap {r1a r1b r2a r2b : ℝ}
    (h1 : r1a ≤ r1b) (h2 : r2a ≤ r2b) {F : Vec3 → Vec3 → ℝ}
    (hF : Continuous (fun p : Vec3 × Vec3 => F p.1 p.2)) :
    shellInt3D r1a r1b (fun x => shellInt3D r2a r2b (fun y => F x y)) =
    shellInt3D r2a r2b (fun y => shellInt3D r1a r1b (fun x => F x y)) := by
  unfold shellInt3D
  have hpi : (0 : ℝ) ≤ 2 * Real.pi := by positivity
  have hmu : (-1 : ℝ) ≤ 1 := by norm_num
  have hpull1 : ∀ ρ1 μ1 φ1 : ℝ,
      ρ1 ^ 2 * (∫ ρ2 in r2a..r2b, ∫ μ2 in (-1 : ℝ)..1, ∫ φ2 in (0 : ℝ)..(2 * Real.pi),
        ρ2 ^ 2 * F (sphPoint ρ1 μ1 φ1) (sphPoint ρ2 μ2 φ2)) =
      ∫ ρ2 in r2a..r2b, ∫ μ2 in (-1 : ℝ)..1, ∫ φ2 in (0 : ℝ)..(2 * Real.pi),
        ρ1 ^ 2 * (ρ2 ^ 2 * F (sphPoint ρ1 μ1 φ1) (sphPoint ρ2 μ2 φ2)) := by
    intro ρ1 μ1 φ1
    simp_rw [intervalIntegral.integral_const_mul]
  have hpull2 : ∀ ρ2 μ2 φ2 : ℝ,
      ρ2 ^ 2 * (∫ ρ1 in r1a..r1b, ∫ μ1 in (-1 : ℝ)..1, ∫ φ1 in (0 : ℝ)..(2 * Real.pi),
        ρ1 ^ 2 * F (sphPoint ρ1 μ1 φ1) (sphPoint ρ2 μ2 φ2)) =
      ∫ ρ1 in r1a..r1b, ∫ μ1 in (-1 : ℝ)..1, ∫ φ1 in (0 : ℝ)..(2 * Real.pi),
        ρ1 ^ 2 * (ρ2 ^ 2 * F (sphPoint ρ1 μ1 φ1) (sphPoint ρ2 μ2 φ2)) := by
    intro ρ2 μ2 φ2
    rw [← intervalIntegral.integral_const_mul]
    refine intervalIntegral.integral_congr fun ρ1 _ => ?_
    rw [← intervalIntegral.integral_const_mul]
    refine intervalIntegral.integral_congr fun μ1 _ => ?_
    rw [← intervalIntegral.integral_const_mul]
    refine intervalIntegral.integral_congr fun φ1 _ => by ring
  simp_rw [hpull1, hpull2]
  -- Continuity of the 6-variable integrand
  have hc_all : Continuous (fun q : ((ℝ × ℝ) × ℝ) × ((ℝ × ℝ) × ℝ) =>
      q.1.1.1 ^ 2 * (q.2.1.1 ^ 2 * F (sphPoint q.1.1.1 q.1.1.2 q.1.2) (sphPoint q.2.1.1 q.2.1.2 q.2.2))) := by
    have hs1 : Continuous (fun q : ((ℝ × ℝ) × ℝ) × ((ℝ × ℝ) × ℝ) => sphPoint q.1.1.1 q.1.1.2 q.1.2) :=
      m37_cont_sphPoint.comp ((continuous_fst.comp (continuous_fst.comp continuous_fst)).prodMk
        ((continuous_snd.comp (continuous_fst.comp continuous_fst)).prodMk (continuous_snd.comp continuous_fst)))
    have hs2 : Continuous (fun q : ((ℝ × ℝ) × ℝ) × ((ℝ × ℝ) × ℝ) => sphPoint q.2.1.1 q.2.1.2 q.2.2) :=
      m37_cont_sphPoint.comp ((continuous_fst.comp (continuous_fst.comp continuous_snd)).prodMk
        ((continuous_snd.comp (continuous_fst.comp continuous_snd)).prodMk (continuous_snd.comp continuous_snd)))
    exact ((continuous_fst.comp (continuous_fst.comp continuous_fst)).pow 2).mul
      (((continuous_fst.comp (continuous_fst.comp continuous_snd)).pow 2).mul (hF.comp (hs1.prodMk hs2)))
  -- Step 1: swap φ1 past (ρ2, μ2, φ2)
  have hstep1 : ∀ ρ1 μ1 : ℝ,
      (∫ φ1 in (0 : ℝ)..(2 * Real.pi), ∫ ρ2 in r2a..r2b, ∫ μ2 in (-1 : ℝ)..1, ∫ φ2 in (0 : ℝ)..(2 * Real.pi),
        ρ1 ^ 2 * (ρ2 ^ 2 * F (sphPoint ρ1 μ1 φ1) (sphPoint ρ2 μ2 φ2))) =
      (∫ ρ2 in r2a..r2b, ∫ μ2 in (-1 : ℝ)..1, ∫ φ2 in (0 : ℝ)..(2 * Real.pi), ∫ φ1 in (0 : ℝ)..(2 * Real.pi),
        ρ1 ^ 2 * (ρ2 ^ 2 * F (sphPoint ρ1 μ1 φ1) (sphPoint ρ2 μ2 φ2))) := fun ρ1 μ1 => by
    refine m37_swap_1_with_3 hpi h2 hmu hpi ?_
    exact hc_all.comp (((continuous_const.prodMk continuous_const).prodMk
      (continuous_fst.comp (continuous_fst.comp continuous_fst))).prodMk
      (((continuous_snd.comp (continuous_fst.comp continuous_fst)).prodMk
        (continuous_snd.comp continuous_fst)).prodMk continuous_snd))
  simp_rw [hstep1]
  -- Continuity of φ1-integrated function in (ρ1, μ1, ρ2, μ2, φ2)
  have hc_φ1 : Continuous (fun q : (((ℝ × ℝ) × ℝ) × ℝ) × ℝ =>
      ∫ φ1 in (0 : ℝ)..(2 * Real.pi),
        q.1.1.1.1 ^ 2 * (q.1.1.2 ^ 2 * F (sphPoint q.1.1.1.1 q.1.1.1.2 φ1) (sphPoint q.1.1.2 q.1.2 q.2))) := by
    refine intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' ?_ 0 (2 * Real.pi)
    exact hc_all.comp
      ((((continuous_fst.comp (continuous_fst.comp (continuous_fst.comp (continuous_fst.comp continuous_fst)))).prodMk
        (continuous_snd.comp (continuous_fst.comp (continuous_fst.comp (continuous_fst.comp continuous_fst))))).prodMk
        continuous_snd).prodMk
      (((continuous_snd.comp (continuous_fst.comp (continuous_fst.comp continuous_fst))).prodMk
        (continuous_snd.comp (continuous_fst.comp continuous_fst))).prodMk
        (continuous_snd.comp continuous_fst)))
  -- Step 2: swap μ1 past (ρ2, μ2, φ2)
  have hstep2 : ∀ ρ1 : ℝ,
      (∫ μ1 in (-1 : ℝ)..1, ∫ ρ2 in r2a..r2b, ∫ μ2 in (-1 : ℝ)..1, ∫ φ2 in (0 : ℝ)..(2 * Real.pi),
        ∫ φ1 in (0 : ℝ)..(2 * Real.pi),
          ρ1 ^ 2 * (ρ2 ^ 2 * F (sphPoint ρ1 μ1 φ1) (sphPoint ρ2 μ2 φ2))) =
      (∫ ρ2 in r2a..r2b, ∫ μ2 in (-1 : ℝ)..1, ∫ φ2 in (0 : ℝ)..(2 * Real.pi), ∫ μ1 in (-1 : ℝ)..1,
        ∫ φ1 in (0 : ℝ)..(2 * Real.pi),
          ρ1 ^ 2 * (ρ2 ^ 2 * F (sphPoint ρ1 μ1 φ1) (sphPoint ρ2 μ2 φ2))) := fun ρ1 => by
    refine m37_swap_1_with_3 hmu h2 hmu hpi ?_
    exact hc_φ1.comp
      ((((continuous_const.prodMk (continuous_fst.comp (continuous_fst.comp continuous_fst))).prodMk
        (continuous_snd.comp (continuous_fst.comp continuous_fst))).prodMk
        (continuous_snd.comp continuous_fst)).prodMk continuous_snd)
  simp_rw [hstep2]
  -- Step 3: swap ρ1 past (ρ2, μ2, φ2)
  have hc_μ1φ1 : Continuous (fun q : ((ℝ × ℝ) × ℝ) × ℝ =>
      ∫ μ1 in (-1 : ℝ)..1, ∫ φ1 in (0 : ℝ)..(2 * Real.pi),
        q.1.1.1 ^ 2 * (q.1.1.2 ^ 2 * F (sphPoint q.1.1.1 μ1 φ1) (sphPoint q.1.1.2 q.1.2 q.2))) := by
    refine intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' ?_ (-1) 1
    exact hc_φ1.comp
      (((((continuous_fst.comp (continuous_fst.comp (continuous_fst.comp continuous_fst))).prodMk
        continuous_snd).prodMk
        (continuous_snd.comp (continuous_fst.comp (continuous_fst.comp continuous_fst)))).prodMk
        (continuous_snd.comp (continuous_fst.comp continuous_fst))).prodMk
        (continuous_snd.comp continuous_fst))
  exact m37_swap_1_with_3 h1 h2 hmu hpi hc_μ1φ1

-- Theorem 105(c): Exact Bilinear Newtonian Shell Reciprocity (Pointwise, Discrete, & 6D Continuous Disjoint Shells)
private lemma thm105_part_c :
    -- (c1) Pointwise symmetry K(-y) = K(y) and K(x - y) = K(y - x)
    ((∀ y : Vec3, newtonQuadKernel (-y) = newtonQuadKernel y) ∧
     (∀ x y : Vec3, newtonQuadKernel (x - y) = newtonQuadKernel (y - x))) ∧
    -- (c2) Discrete finite-sum bilinear reciprocity
    (∀ {ι κ : Type*} (sU : Finset ι) (sV : Finset κ)
        (x : ι → Vec3) (y : κ → Vec3) (qU : ι → ℝ) (qV : κ → ℝ) (a b : Fin 3),
        (∑ i ∈ sU, qU i * (∑ j ∈ sV, newtonQuadKernel (x i - y j) a b * qV j)) =
        (∑ j ∈ sV, qV j * (∑ i ∈ sU, newtonQuadKernel (y j - x i) a b * qU i))) ∧
    -- (c3) Genuine 6D continuous disjoint-shell reciprocity on 0 < r1a ≤ r1b < r2a ≤ r2b
    (∀ (r1a r1b r2a r2b : ℝ) (qU qV : Vec3 → ℝ) (a b : Fin 3),
        0 < r1a → r1a ≤ r1b → r1b < r2a → r2a ≤ r2b → Continuous qU → Continuous qV →
        shellInt3D r1a r1b (fun x => qU x * shellInt3D r2a r2b (fun y => newtonQuadKernel (x - y) a b * qV y)) =
        shellInt3D r2a r2b (fun y => qV y * shellInt3D r1a r1b (fun x => newtonQuadKernel (y - x) a b * qU x))) := by
  have hsym_neg : ∀ y : Vec3, newtonQuadKernel (-y) = newtonQuadKernel y := fun y => by
    ext i j
    have hsq : vecSqNorm (-y) = vecSqNorm y := by
      simp only [m37_vecSqNorm_expand, Pi.neg_apply]; ring
    simp only [newtonQuadKernel, Matrix.of_apply, Pi.neg_apply, hsq]
    ring
  have hsym_sub : ∀ x y : Vec3, newtonQuadKernel (x - y) = newtonQuadKernel (y - x) := fun x y => by
    have hneg : x - y = -(y - x) := by ext i; simp only [Pi.sub_apply, Pi.neg_apply]; ring
    rw [hneg, hsym_neg]
  refine ⟨⟨hsym_neg, hsym_sub⟩, ?_, ?_⟩
  · -- (c2) Discrete finite-sum reciprocity
    intro ι κ sU sV x y qU qV a b
    simp_rw [Finset.mul_sum]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun i _ => ?_
    rw [hsym_sub (x i) (y j)]; ring
  · -- (c3) Continuous 6D disjoint-shell reciprocity via regularized kernel + 6D Fubini
    intro r1a r1b r2a r2b qU qV a b hr1a h1 hgap h2 hqU hqV
    set δ2 : ℝ := (r2a - r1b) ^ 2
    have hδ2_pos : 0 < δ2 := sq_pos_of_pos (sub_pos.mpr hgap)
    set Kreg : Vec3 → Vec3 → ℝ := fun x y =>
      let d := x - y
      let r2 := max δ2 (vecSqNorm d)
      (3 * d a * d b - r2 * (if a = b then (1 : ℝ) else 0)) / (4 * Real.pi * (Real.sqrt r2) ^ 5)
    set F : Vec3 → Vec3 → ℝ := fun x y => qU x * Kreg x y * qV y
    -- Continuity of F on Vec3 × Vec3
    have hc_r2 : Continuous (fun p : Vec3 × Vec3 => max δ2 (vecSqNorm (p.1 - p.2))) := by
      have hsq : Continuous (fun p : Vec3 × Vec3 => vecSqNorm (p.1 - p.2)) := by
        have : (fun p : Vec3 × Vec3 => vecSqNorm (p.1 - p.2)) =
            fun p => (p.1 0 - p.2 0) ^ 2 + (p.1 1 - p.2 1) ^ 2 + (p.1 2 - p.2 2) ^ 2 := by
          funext p; simp only [m37_vecSqNorm_expand, Pi.sub_apply]
        rw [this]
        have hc0 : Continuous (fun p : Vec3 × Vec3 => p.1 0 - p.2 0) :=
          ((continuous_apply 0).comp continuous_fst).sub ((continuous_apply 0).comp continuous_snd)
        have hc1 : Continuous (fun p : Vec3 × Vec3 => p.1 1 - p.2 1) :=
          ((continuous_apply 1).comp continuous_fst).sub ((continuous_apply 1).comp continuous_snd)
        have hc2 : Continuous (fun p : Vec3 × Vec3 => p.1 2 - p.2 2) :=
          ((continuous_apply 2).comp continuous_fst).sub ((continuous_apply 2).comp continuous_snd)
        exact ((hc0.pow 2).add (hc1.pow 2)).add (hc2.pow 2)
      exact continuous_const.max hsq
    have hc_Kreg : Continuous (fun p : Vec3 × Vec3 => Kreg p.1 p.2) := by
      have hnum : Continuous (fun p : Vec3 × Vec3 =>
          3 * (p.1 a - p.2 a) * (p.1 b - p.2 b) -
            max δ2 (vecSqNorm (p.1 - p.2)) * (if a = b then (1 : ℝ) else 0)) := by
        have hda : Continuous (fun p : Vec3 × Vec3 => p.1 a - p.2 a) :=
          ((continuous_apply a).comp continuous_fst).sub ((continuous_apply a).comp continuous_snd)
        have hdb : Continuous (fun p : Vec3 × Vec3 => p.1 b - p.2 b) :=
          ((continuous_apply b).comp continuous_fst).sub ((continuous_apply b).comp continuous_snd)
        exact ((continuous_const.mul hda).mul hdb).sub (hc_r2.mul continuous_const)
      have hden : Continuous (fun p : Vec3 × Vec3 =>
          4 * Real.pi * (Real.sqrt (max δ2 (vecSqNorm (p.1 - p.2)))) ^ 5) :=
        continuous_const.mul ((Real.continuous_sqrt.comp hc_r2).pow 5)
      have hden_ne : ∀ p : Vec3 × Vec3,
          4 * Real.pi * (Real.sqrt (max δ2 (vecSqNorm (p.1 - p.2)))) ^ 5 ≠ 0 := fun p => by
        have hpos : 0 < max δ2 (vecSqNorm (p.1 - p.2)) := lt_of_lt_of_le hδ2_pos (le_max_left _ _)
        have hsqp : 0 < Real.sqrt (max δ2 (vecSqNorm (p.1 - p.2))) := Real.sqrt_pos.mpr hpos
        positivity
      exact hnum.div hden hden_ne
    have hc_F : Continuous (fun p : Vec3 × Vec3 => F p.1 p.2) :=
      ((hqU.comp continuous_fst).mul hc_Kreg).mul (hqV.comp continuous_snd)
    -- Pointwise agreement of Kreg with newtonQuadKernel on the disjoint shells
    have hsep : ∀ {ρ1 μ1 ρ2 μ2 : ℝ} (φ1 φ2 : ℝ),
        ρ1 ∈ Set.uIcc r1a r1b → μ1 ∈ Set.uIcc (-1 : ℝ) 1 →
        ρ2 ∈ Set.uIcc r2a r2b → μ2 ∈ Set.uIcc (-1 : ℝ) 1 →
        δ2 ≤ vecSqNorm (sphPoint ρ1 μ1 φ1 - sphPoint ρ2 μ2 φ2) := by
      intro ρ1 μ1 ρ2 μ2 φ1 φ2 hρ1 hμ1 hρ2 hμ2
      have hρ1' : r1a ≤ ρ1 ∧ ρ1 ≤ r1b := by simpa [Set.uIcc_of_le h1] using hρ1
      have hρ2' : r2a ≤ ρ2 ∧ ρ2 ≤ r2b := by simpa [Set.uIcc_of_le h2] using hρ2
      set x := sphPoint ρ1 μ1 φ1
      set y := sphPoint ρ2 μ2 φ2
      have hx2 : vecSqNorm x = ρ1 ^ 2 := m37_sphPoint_sqNorm ρ1 hμ1 φ1
      have hy2 : vecSqNorm y = ρ2 ^ 2 := m37_sphPoint_sqNorm ρ2 hμ2 φ2
      have hcs : vecDot x y ^ 2 ≤ ρ1 ^ 2 * ρ2 ^ 2 := by
        simpa [hx2, hy2] using m37_vecDot_sq_le x y
      have hdot_le : vecDot x y ≤ ρ1 * ρ2 := by
        have hp : 0 ≤ ρ1 * ρ2 := by nlinarith only [hr1a, h1, hgap, hρ1'.1, hρ2'.1]
        nlinarith only [hcs, hp]
      have hsub_sq : vecSqNorm (x - y) = vecSqNorm x - 2 * vecDot x y + vecSqNorm y := by
        simp only [m37_vecSqNorm_expand, m37_vecDot_expand, Pi.sub_apply]; ring
      have hdiff : r2a - r1b ≤ ρ2 - ρ1 := by linarith only [hρ1'.2, hρ2'.1]
      have hdiff_pos : 0 ≤ r2a - r1b := le_of_lt (sub_pos.mpr hgap)
      have hsq_ge : δ2 ≤ (ρ2 - ρ1) ^ 2 := by
        dsimp only [δ2]; nlinarith only [hdiff, hdiff_pos]
      nlinarith only [hsub_sq, hx2, hy2, hdot_le, hsq_ge]
    have hK_eq_L : ∀ {ρ1 μ1 φ1 ρ2 μ2 φ2 : ℝ},
        ρ1 ∈ Set.uIcc r1a r1b → μ1 ∈ Set.uIcc (-1 : ℝ) 1 →
        ρ2 ∈ Set.uIcc r2a r2b → μ2 ∈ Set.uIcc (-1 : ℝ) 1 →
        newtonQuadKernel (sphPoint ρ1 μ1 φ1 - sphPoint ρ2 μ2 φ2) a b =
          Kreg (sphPoint ρ1 μ1 φ1) (sphPoint ρ2 μ2 φ2) := by
      intro ρ1 μ1 φ1 ρ2 μ2 φ2 hρ1 hμ1 hρ2 hμ2
      have hge := hsep φ1 φ2 hρ1 hμ1 hρ2 hμ2
      simp only [newtonQuadKernel, Matrix.of_apply, Kreg, max_eq_right hge]
    have hLHS :
        shellInt3D r1a r1b (fun x => qU x * shellInt3D r2a r2b (fun y => newtonQuadKernel (x - y) a b * qV y)) =
        shellInt3D r1a r1b (fun x => shellInt3D r2a r2b (fun y => F x y)) := by
      unfold shellInt3D
      refine intervalIntegral.integral_congr fun ρ1 hρ1 =>
        intervalIntegral.integral_congr fun μ1 hμ1 =>
          intervalIntegral.integral_congr fun φ1 _ => ?_
      congr 1
      simp_rw [← intervalIntegral.integral_const_mul]
      refine intervalIntegral.integral_congr fun ρ2 hρ2 =>
        intervalIntegral.integral_congr fun μ2 hμ2 =>
          intervalIntegral.integral_congr fun φ2 _ => ?_
      rw [hK_eq_L hρ1 hμ1 hρ2 hμ2]; dsimp only [F]; ring
    have hRHS :
        shellInt3D r2a r2b (fun y => qV y * shellInt3D r1a r1b (fun x => newtonQuadKernel (y - x) a b * qU x)) =
        shellInt3D r2a r2b (fun y => shellInt3D r1a r1b (fun x => F x y)) := by
      unfold shellInt3D
      refine intervalIntegral.integral_congr fun ρ2 hρ2 =>
        intervalIntegral.integral_congr fun μ2 hμ2 =>
          intervalIntegral.integral_congr fun φ2 _ => ?_
      congr 1
      simp_rw [← intervalIntegral.integral_const_mul]
      refine intervalIntegral.integral_congr fun ρ1 hρ1 =>
        intervalIntegral.integral_congr fun μ1 hμ1 =>
          intervalIntegral.integral_congr fun φ1 _ => ?_
      rw [hsym_sub (sphPoint ρ2 μ2 φ2) (sphPoint ρ1 μ1 φ1), hK_eq_L hρ1 hμ1 hρ2 hμ2]
      dsimp only [F]; ring
    rw [hLHS, hRHS, m37_shellInt3D_swap h1 h2 hc_F]

-- Helper: exact spherical formula for newtonQuadKernel (sphPoint ρ μ φ) 2 2 when ρ > 0
private lemma m37_newtonQuadKernel_22_sph {ρ μ : ℝ} (hρ : 0 < ρ) (hμ : μ ∈ Set.uIcc (-1 : ℝ) 1) (φ : ℝ) :
    newtonQuadKernel (sphPoint ρ μ φ) 2 2 = (3 * μ ^ 2 - 1) / (4 * Real.pi * ρ ^ 3) := by
  have hsq : vecSqNorm (sphPoint ρ μ φ) = ρ ^ 2 := m37_sphPoint_sqNorm ρ hμ φ
  unfold newtonQuadKernel
  dsimp only [Matrix.of_apply]
  rw [hsq, Real.sqrt_sq (le_of_lt hρ)]
  simp only [↓reduceIte, mul_one, sphPoint, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
  have hρne : ρ ≠ 0 := ne_of_gt hρ
  have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
  field_simp [hρne, hpi]

-- Helper: for symmetric H, -(2 * invQ H) = hsNormSq H
private lemma m37_neg_two_invQ_sym {H : Mat3} (hH : Hᵀ = H) : -(2 * invQ H) = hsNormSq H := by
  unfold invQ hsNormSq hsInner
  rw [hH]; ring

/-- Zonal `ℓ = 2 + 4` solid-harmonic potential `φ = a₂ r² P₂(μ) + a₄ r⁴ P₄(μ)` for Theorem 105(d). -/
def bridgeZonal24Phi (a₂ a₄ x y z : ℝ) : ℝ :=
  (a₂ / 2) * (2 * z ^ 2 - x ^ 2 - y ^ 2) +
  (a₄ / 8) * (8 * z ^ 4 - 24 * z ^ 2 * (x ^ 2 + y ^ 2) + 3 * (x ^ 2 + y ^ 2) ^ 2)

/-- Gradient `∇φ` of `bridgeZonal24Phi`. -/
def bridgeZonal24Grad (a₂ a₄ x y z : ℝ) : Vec3 :=
  ![-a₂ * x + (a₄ / 2) * (3 * x * (x ^ 2 + y ^ 2) - 12 * x * z ^ 2),
    -a₂ * y + (a₄ / 2) * (3 * y * (x ^ 2 + y ^ 2) - 12 * y * z ^ 2),
    2 * a₂ * z + a₄ * (4 * z ^ 3 - 6 * z * (x ^ 2 + y ^ 2))]

/-- Hessian `∇²φ` of `bridgeZonal24Phi`. -/
def bridgeZonal24Hess (a₂ a₄ : ℝ) (p : Vec3) : Mat3 :=
  Matrix.of ![![-a₂ + (a₄ / 2) * (9 * p 0 ^ 2 + 3 * p 1 ^ 2 - 12 * p 2 ^ 2), 3 * a₄ * p 0 * p 1, -12 * a₄ * p 0 * p 2],
              ![3 * a₄ * p 0 * p 1, -a₂ + (a₄ / 2) * (3 * p 0 ^ 2 + 9 * p 1 ^ 2 - 12 * p 2 ^ 2), -12 * a₄ * p 1 * p 2],
              ![-12 * a₄ * p 0 * p 2, -12 * a₄ * p 1 * p 2, 2 * a₂ + a₄ * (12 * p 2 ^ 2 - 6 * (p 0 ^ 2 + p 1 ^ 2))]]

/-- Zonal `ℓ = 3, m = 0` solid-harmonic potential `φ = a₃ r³ P₃(μ)` for Theorem 105(d). -/
def bridgeZonal30Phi (a₃ x y z : ℝ) : ℝ :=
  (a₃ / 2) * z * (2 * z ^ 2 - 3 * (x ^ 2 + y ^ 2))

/-- Gradient `∇φ` of `bridgeZonal30Phi`. -/
def bridgeZonal30Grad (a₃ x y z : ℝ) : Vec3 :=
  ![-3 * a₃ * x * z, -3 * a₃ * y * z, (3 * a₃ / 2) * (2 * z ^ 2 - x ^ 2 - y ^ 2)]

/-- Hessian `∇²φ` of `bridgeZonal30Phi`. -/
def bridgeZonal30Hess (a₃ : ℝ) (p : Vec3) : Mat3 :=
  Matrix.of ![![-3 * a₃ * p 2, 0, -3 * a₃ * p 0],
              ![0, -3 * a₃ * p 2, -3 * a₃ * p 1],
              ![-3 * a₃ * p 0, -3 * a₃ * p 1, 6 * a₃ * p 2]]

/-- Exterior dipole `ℓ = 1` harmonic potential `φ = b₁ z / r³` for Theorem 105(d). -/
def bridgeDipole10Phi (b₁ x y z : ℝ) : ℝ :=
  b₁ * z / Real.sqrt (x ^ 2 + y ^ 2 + z ^ 2) ^ 3

/-- Gradient `∇φ` of `bridgeDipole10Phi`. -/
def bridgeDipole10Grad (b₁ x y z : ℝ) : Vec3 :=
  ![-3 * b₁ * x * z / Real.sqrt (x ^ 2 + y ^ 2 + z ^ 2) ^ 5,
    -3 * b₁ * y * z / Real.sqrt (x ^ 2 + y ^ 2 + z ^ 2) ^ 5,
    b₁ * (Real.sqrt (x ^ 2 + y ^ 2 + z ^ 2) ^ 2 - 3 * z ^ 2) / Real.sqrt (x ^ 2 + y ^ 2 + z ^ 2) ^ 5]

/-- Hessian `∇²φ` of `bridgeDipole10Phi`. -/
def bridgeDipole10Hess (b₁ : ℝ) (p : Vec3) : Mat3 :=
  Matrix.of fun i j =>
    b₁ * ((-3 * p j * (if i = 2 then (1 : ℝ) else 0) -
           3 * p i * (if j = 2 then (1 : ℝ) else 0) -
           3 * p 2 * (if i = j then (1 : ℝ) else 0)) * Real.sqrt (vecSqNorm p) ^ 2 +
          15 * p 2 * p i * p j) / Real.sqrt (vecSqNorm p) ^ 7

/-- CE #8A sectoral `ℓ = 3, m = 3` solid-harmonic potential `φ = c₃₃ (x³ - 3xy²)` for Theorem 105(d). -/
def bridgeSectoral33Phi (c₃₃ x y _ : ℝ) : ℝ :=
  c₃₃ * (x ^ 3 - 3 * x * y ^ 2)

/-- Gradient `∇φ` of `bridgeSectoral33Phi`. -/
def bridgeSectoral33Grad (c₃₃ x y _ : ℝ) : Vec3 :=
  ![3 * c₃₃ * (x ^ 2 - y ^ 2), -6 * c₃₃ * x * y, 0]

/-- Hessian `∇²φ` of `bridgeSectoral33Phi`. -/
def bridgeSectoral33Hess (c₃₃ : ℝ) (p : Vec3) : Mat3 :=
  Matrix.of ![![6 * c₃₃ * p 0, -6 * c₃₃ * p 1, 0],
              ![-6 * c₃₃ * p 1, -6 * c₃₃ * p 0, 0],
              ![0, 0, 0]]

/-- CE #8B sectoral `ℓ = 4, m = 4` solid-harmonic potential `φ = c₄₄ (x⁴ - 6x²y² + y⁴)` for Theorem 105(d). -/
def bridgeSectoral44Phi (c₄₄ x y _ : ℝ) : ℝ :=
  c₄₄ * (x ^ 4 - 6 * x ^ 2 * y ^ 2 + y ^ 4)

/-- Gradient `∇φ` of `bridgeSectoral44Phi`. -/
def bridgeSectoral44Grad (c₄₄ x y _ : ℝ) : Vec3 :=
  ![4 * c₄₄ * (x ^ 3 - 3 * x * y ^ 2), 4 * c₄₄ * (y ^ 3 - 3 * x ^ 2 * y), 0]

/-- Hessian `∇²φ` of `bridgeSectoral44Phi`. -/
def bridgeSectoral44Hess (c₄₄ : ℝ) (p : Vec3) : Mat3 :=
  Matrix.of ![![12 * c₄₄ * (p 0 ^ 2 - p 1 ^ 2), -24 * c₄₄ * p 0 * p 1, 0],
              ![-24 * c₄₄ * p 0 * p 1, 12 * c₄₄ * (p 1 ^ 2 - p 0 ^ 2), 0],
              ![0, 0, 0]]

/-- Combined zonal `ℓ = 2 + 4` + sectoral `ℓ = 3, m = 3` Hessian `H_comb(c₃₃)` for Theorem 105(d) sign-flip witness. -/
def bridgeCombinedHess (c₃₃ : ℝ) (p : Vec3) : Mat3 :=
  Matrix.of ![![-1 + (1 / 2 : ℝ) * (9 * p 0 ^ 2 + 3 * p 1 ^ 2 - 12 * p 2 ^ 2) + 6 * c₃₃ * p 0,
                3 * p 0 * p 1 - 6 * c₃₃ * p 1, -12 * p 0 * p 2],
              ![3 * p 0 * p 1 - 6 * c₃₃ * p 1,
                -1 + (1 / 2 : ℝ) * (3 * p 0 ^ 2 + 9 * p 1 ^ 2 - 12 * p 2 ^ 2) - 6 * c₃₃ * p 0,
                -12 * p 1 * p 2],
              ![-12 * p 0 * p 2, -12 * p 1 * p 2, 2 + (12 * p 2 ^ 2 - 6 * (p 0 ^ 2 + p 1 ^ 2))]]

-- Theorem 105(d1): Axisymmetric zonal ℓ = 2 + 4: φ = a₂ r² P₂(μ) + a₄ r⁴ P₄(μ)
private lemma thm105_part_d1 :
    ∀ (a₂ a₄ r_a r_b : ℝ), 0 < r_a → r_a < r_b →
      (∀ x y z : ℝ,
        HasGrad3D (bridgeZonal24Phi a₂ a₄) (bridgeZonal24Grad a₂ a₄ x y z 0)
          (bridgeZonal24Grad a₂ a₄ x y z 1) (bridgeZonal24Grad a₂ a₄ x y z 2) x y z ∧
        HasGrad3D (fun a b c => bridgeZonal24Grad a₂ a₄ a b c 0)
          (bridgeZonal24Hess a₂ a₄ ![x, y, z] 0 0) (bridgeZonal24Hess a₂ a₄ ![x, y, z] 0 1)
          (bridgeZonal24Hess a₂ a₄ ![x, y, z] 0 2) x y z ∧
        HasGrad3D (fun a b c => bridgeZonal24Grad a₂ a₄ a b c 1)
          (bridgeZonal24Hess a₂ a₄ ![x, y, z] 1 0) (bridgeZonal24Hess a₂ a₄ ![x, y, z] 1 1)
          (bridgeZonal24Hess a₂ a₄ ![x, y, z] 1 2) x y z ∧
        HasGrad3D (fun a b c => bridgeZonal24Grad a₂ a₄ a b c 2)
          (bridgeZonal24Hess a₂ a₄ ![x, y, z] 2 0) (bridgeZonal24Hess a₂ a₄ ![x, y, z] 2 1)
          (bridgeZonal24Hess a₂ a₄ ![x, y, z] 2 2) x y z ∧
        (bridgeZonal24Hess a₂ a₄ ![x, y, z])ᵀ = bridgeZonal24Hess a₂ a₄ ![x, y, z] ∧
        (bridgeZonal24Hess a₂ a₄ ![x, y, z]).trace = 0) ∧
      -shellInt3D r_a r_b (fun y => newtonQuadKernel y 2 2 * (2 * invQ (bridgeZonal24Hess a₂ a₄ y))) =
        (72 / 5 : ℝ) * a₂ * a₄ * (r_b ^ 2 - r_a ^ 2) + (60 / 7 : ℝ) * a₄ ^ 2 * (r_b ^ 4 - r_a ^ 4) := by
  intro a₂ a₄ r_a r_b hra hrab
  dsimp only [bridgeZonal24Phi, bridgeZonal24Grad, bridgeZonal24Hess]
  set H : Vec3 → Mat3 := fun p =>
    Matrix.of ![![-a₂ + (a₄ / 2) * (9 * p 0 ^ 2 + 3 * p 1 ^ 2 - 12 * p 2 ^ 2), 3 * a₄ * p 0 * p 1, -12 * a₄ * p 0 * p 2],
                ![3 * a₄ * p 0 * p 1, -a₂ + (a₄ / 2) * (3 * p 0 ^ 2 + 9 * p 1 ^ 2 - 12 * p 2 ^ 2), -12 * a₄ * p 1 * p 2],
                ![-12 * a₄ * p 0 * p 2, -12 * a₄ * p 1 * p 2, 2 * a₂ + a₄ * (12 * p 2 ^ 2 - 6 * (p 0 ^ 2 + p 1 ^ 2))]]
  have hHsym : ∀ p : Vec3, (H p)ᵀ = H p := fun p => by
    ext i j; fin_cases i <;> fin_cases j <;> simp [H]
  have hHtr : ∀ p : Vec3, (H p).trace = 0 := fun p => by
    simp only [H, Matrix.trace, Matrix.diag, Matrix.of_apply, Fin.sum_univ_three,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
      Matrix.tail_cons]; ring
  refine ⟨fun x y z => ?_, ?_⟩
  · refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩, hHsym ![x, y, z], hHtr ![x, y, z]⟩
    all_goals simp only [Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
    · refine (((((hasDerivAt_const x (2 * z ^ 2)).sub ((hasDerivAt_id x).pow 2)).sub_const (y ^ 2)).const_mul (a₂ / 2)).add
        ((((hasDerivAt_const x (8 * z ^ 4)).sub ((((hasDerivAt_id x).pow 2).add_const (y ^ 2)).const_mul (24 * z ^ 2))).add
          (((((hasDerivAt_id x).pow 2).add_const (y ^ 2)).pow 2).const_mul 3)).const_mul (a₄ / 8))).congr_deriv ?_
      simp only [id_eq, Pi.pow_apply, Nat.cast_ofNat, Nat.reduceSub, pow_one]; ring
    · refine (((((hasDerivAt_const y (2 * z ^ 2 - x ^ 2)).sub ((hasDerivAt_id y).pow 2))).const_mul (a₂ / 2)).add
        ((((hasDerivAt_const y (8 * z ^ 4)).sub ((((hasDerivAt_id y).pow 2).const_add (x ^ 2)).const_mul (24 * z ^ 2))).add
          (((((hasDerivAt_id y).pow 2).const_add (x ^ 2)).pow 2).const_mul 3)).const_mul (a₄ / 8))).congr_deriv ?_
      simp only [id_eq, Pi.pow_apply, Nat.cast_ofNat, Nat.reduceSub, pow_one]; ring
    · refine (((((((hasDerivAt_id z).pow 2).const_mul 2).sub_const (x ^ 2)).sub_const (y ^ 2)).const_mul (a₂ / 2)).add
        ((((((hasDerivAt_id z).pow 4).const_mul 8).sub ((((hasDerivAt_id z).pow 2).const_mul 24).mul_const (x ^ 2 + y ^ 2))).add_const
          (3 * (x ^ 2 + y ^ 2) ^ 2)).const_mul (a₄ / 8))).congr_deriv ?_
      simp only [id_eq, Nat.cast_ofNat, Nat.reduceSub, pow_one]; ring
    · refine (((hasDerivAt_id x).const_mul (-a₂)).add
        (((((hasDerivAt_id x).const_mul 3).mul (((hasDerivAt_id x).pow 2).add_const (y ^ 2))).sub
          (((hasDerivAt_id x).const_mul 12).mul_const (z ^ 2))).const_mul (a₄ / 2))).congr_deriv ?_
      simp only [id_eq, Pi.pow_apply, Nat.cast_ofNat, Nat.reduceSub, pow_one]; ring
    · refine ((hasDerivAt_const y (-a₂ * x)).add
        ((((((hasDerivAt_id y).pow 2).const_add (x ^ 2)).const_mul (3 * x)).sub_const (12 * x * z ^ 2)).const_mul (a₄ / 2))).congr_deriv ?_
      simp only [id_eq, Nat.cast_ofNat, Nat.reduceSub, pow_one]; ring
    · refine ((hasDerivAt_const z (-a₂ * x)).add
        (((hasDerivAt_const z (3 * x * (x ^ 2 + y ^ 2))).sub (((hasDerivAt_id z).pow 2).const_mul (12 * x))).const_mul (a₄ / 2))).congr_deriv ?_
      simp only [id_eq, Nat.cast_ofNat, Nat.reduceSub, pow_one]; ring
    · refine ((hasDerivAt_const x (-a₂ * y)).add
        ((((((hasDerivAt_id x).pow 2).add_const (y ^ 2)).const_mul (3 * y)).sub_const (12 * y * z ^ 2)).const_mul (a₄ / 2))).congr_deriv ?_
      simp only [id_eq, Nat.cast_ofNat, Nat.reduceSub, pow_one]; ring
    · refine (((hasDerivAt_id y).const_mul (-a₂)).add
        (((((hasDerivAt_id y).const_mul 3).mul (((hasDerivAt_id y).pow 2).const_add (x ^ 2))).sub
          (((hasDerivAt_id y).const_mul 12).mul_const (z ^ 2))).const_mul (a₄ / 2))).congr_deriv ?_
      simp only [id_eq, Pi.pow_apply, Nat.cast_ofNat, Nat.reduceSub, pow_one]; ring
    · refine ((hasDerivAt_const z (-a₂ * y)).add
        (((hasDerivAt_const z (3 * y * (x ^ 2 + y ^ 2))).sub (((hasDerivAt_id z).pow 2).const_mul (12 * y))).const_mul (a₄ / 2))).congr_deriv ?_
      simp only [id_eq, Nat.cast_ofNat, Nat.reduceSub, pow_one]; ring
    · refine ((hasDerivAt_const x (2 * a₂ * z)).add
        (((hasDerivAt_const x (4 * z ^ 3)).sub ((((hasDerivAt_id x).pow 2).add_const (y ^ 2)).const_mul (6 * z))).const_mul a₄)).congr_deriv ?_
      simp only [id_eq, Nat.cast_ofNat, Nat.reduceSub, pow_one]; ring
    · refine ((hasDerivAt_const y (2 * a₂ * z)).add
        (((hasDerivAt_const y (4 * z ^ 3)).sub ((((hasDerivAt_id y).pow 2).const_add (x ^ 2)).const_mul (6 * z))).const_mul a₄)).congr_deriv ?_
      simp only [id_eq, Nat.cast_ofNat, Nat.reduceSub, pow_one]; ring
    · refine (((hasDerivAt_id z).const_mul (2 * a₂)).add
        (((((hasDerivAt_id z).pow 3).const_mul 4).sub (((hasDerivAt_id z).const_mul 6).mul_const (x ^ 2 + y ^ 2))).const_mul a₄)).congr_deriv ?_
      simp only [id_eq, Nat.cast_ofNat, Nat.reduceSub]; ring
  · -- Exact shellInt3D computation for ℓ = 2 + 4
    have hhs : ∀ p : Vec3, -(2 * invQ (H p)) =
        6 * a₂ ^ 2 + 36 * a₂ * a₄ * (2 * p 2 ^ 2 - (p 0 ^ 2 + p 1 ^ 2)) +
        a₄ ^ 2 * (54 * (2 * p 2 ^ 2 - (p 0 ^ 2 + p 1 ^ 2)) ^ 2 +
          (9 / 2 : ℝ) * (p 0 ^ 2 + p 1 ^ 2) ^ 2 + 288 * (p 0 ^ 2 + p 1 ^ 2) * p 2 ^ 2) := fun p => by
      rw [m37_neg_two_invQ_sym (hHsym p), m37_hsNormSq_expand]
      simp only [H, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]; ring
    unfold shellInt3D
    rw [← intervalIntegral.integral_neg]
    have hρ : ∀ ρ ∈ Set.uIcc r_a r_b,
        -(∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) 2 2 * (2 * invQ (H (sphPoint ρ μ φ))))) =
        (144 / 5 : ℝ) * a₂ * a₄ * ρ + (240 / 7 : ℝ) * a₄ ^ 2 * ρ ^ 3 := by
      intro ρ hρ
      have hρpos : 0 < ρ := lt_of_lt_of_le hra (Set.uIcc_of_le (le_of_lt hrab) ▸ hρ).1
      have hρne : ρ ≠ 0 := ne_of_gt hρpos
      have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
      rw [← intervalIntegral.integral_neg]
      have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
          -(∫ φ in (0 : ℝ)..(2 * Real.pi),
            ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) 2 2 * (2 * invQ (H (sphPoint ρ μ φ))))) =
          ((3 * μ ^ 2 - 1) / (2 * ρ)) *
            (6 * a₂ ^ 2 + 36 * a₂ * a₄ * ρ ^ 2 * (3 * μ ^ 2 - 1) +
             a₄ ^ 2 * ρ ^ 4 * ((405 / 2 : ℝ) * μ ^ 4 - 45 * μ ^ 2 + 117 / 2)) := by
        intro μ hμ
        have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
        have hsq : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith only [hμ'.1, hμ'.2])
        rw [← intervalIntegral.integral_neg]
        have hpt : ∀ φ : ℝ,
            -(ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) 2 2 * (2 * invQ (H (sphPoint ρ μ φ))))) =
            ((3 * μ ^ 2 - 1) / (4 * Real.pi * ρ)) *
              (6 * a₂ ^ 2 + 36 * a₂ * a₄ * ρ ^ 2 * (3 * μ ^ 2 - 1) +
               a₄ ^ 2 * ρ ^ 4 * ((405 / 2 : ℝ) * μ ^ 4 - 45 * μ ^ 2 + 117 / 2)) := fun φ => by
          have hneg : -(ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) 2 2 * (2 * invQ (H (sphPoint ρ μ φ))))) =
              ρ ^ 2 * newtonQuadKernel (sphPoint ρ μ φ) 2 2 * (-(2 * invQ (H (sphPoint ρ μ φ)))) := by ring
          rw [hneg, m37_newtonQuadKernel_22_sph hρpos hμ φ, hhs]
          have hcs := Real.sin_sq_add_cos_sq φ
          have hxy : (ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ) ^ 2 +
              (ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ) ^ 2 = ρ ^ 2 * (1 - μ ^ 2) := by
            linear_combination ρ ^ 2 * Real.sqrt (1 - μ ^ 2) ^ 2 * hcs + ρ ^ 2 * hsq
          simp only [sphPoint, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
            Matrix.head_cons, Matrix.tail_cons]
          rw [hxy]; field_simp [hρne, hpi]; ring
        simp_rw [hpt, intervalIntegral.integral_const, smul_eq_mul]
        field_simp [hρne, hpi]; ring
      rw [intervalIntegral.integral_congr hμ]
      have hrew : (fun μ : ℝ =>
            ((3 * μ ^ 2 - 1) / (2 * ρ)) *
              (6 * a₂ ^ 2 + 36 * a₂ * a₄ * ρ ^ 2 * (3 * μ ^ 2 - 1) +
               a₄ ^ 2 * ρ ^ 4 * ((405 / 2 : ℝ) * μ ^ 4 - 45 * μ ^ 2 + 117 / 2))) =
          fun μ =>
            ((-6 * a₂ ^ 2 + 36 * a₂ * a₄ * ρ ^ 2 - (117 / 2 : ℝ) * a₄ ^ 2 * ρ ^ 4) / (2 * ρ)) +
            0 * μ +
            ((18 * a₂ ^ 2 - 216 * a₂ * a₄ * ρ ^ 2 + (441 / 2 : ℝ) * a₄ ^ 2 * ρ ^ 4) / (2 * ρ)) * μ ^ 2 +
            0 * μ ^ 3 +
            ((324 * a₂ * a₄ * ρ ^ 2 - (675 / 2 : ℝ) * a₄ ^ 2 * ρ ^ 4) / (2 * ρ)) * μ ^ 4 +
            0 * μ ^ 5 +
            (((1215 / 2 : ℝ) * a₄ ^ 2 * ρ ^ 4) / (2 * ρ)) * μ ^ 6 := by
        funext μ; field_simp [hρne]; ring
      rw [hrew, m37_int_poly6_mu]; field_simp [hρne]; ring
    rw [intervalIntegral.integral_congr hρ,
      intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul]
    have hp1 : ∫ ρ in r_a..r_b, ρ = (r_b ^ 2 - r_a ^ 2) / 2 := by
      have h := m37_int_pow_ab r_a r_b 1
      simp only [pow_one, Nat.cast_one] at h; linarith
    rw [hp1, m37_int_pow_ab r_a r_b 3]; norm_num; ring

-- Theorem 105(d2): Zonal ℓ = 3, m = 0 (strictly compressive)
private lemma thm105_part_d2 :
    ∀ (a₃ r_a r_b : ℝ), 0 < r_a → r_a < r_b →
      (∀ x y z : ℝ,
        HasGrad3D (bridgeZonal30Phi a₃) (bridgeZonal30Grad a₃ x y z 0)
          (bridgeZonal30Grad a₃ x y z 1) (bridgeZonal30Grad a₃ x y z 2) x y z ∧
        HasGrad3D (fun a b c => bridgeZonal30Grad a₃ a b c 0)
          (bridgeZonal30Hess a₃ ![x, y, z] 0 0) (bridgeZonal30Hess a₃ ![x, y, z] 0 1)
          (bridgeZonal30Hess a₃ ![x, y, z] 0 2) x y z ∧
        HasGrad3D (fun a b c => bridgeZonal30Grad a₃ a b c 1)
          (bridgeZonal30Hess a₃ ![x, y, z] 1 0) (bridgeZonal30Hess a₃ ![x, y, z] 1 1)
          (bridgeZonal30Hess a₃ ![x, y, z] 1 2) x y z ∧
        HasGrad3D (fun a b c => bridgeZonal30Grad a₃ a b c 2)
          (bridgeZonal30Hess a₃ ![x, y, z] 2 0) (bridgeZonal30Hess a₃ ![x, y, z] 2 1)
          (bridgeZonal30Hess a₃ ![x, y, z] 2 2) x y z ∧
        (bridgeZonal30Hess a₃ ![x, y, z])ᵀ = bridgeZonal30Hess a₃ ![x, y, z] ∧
        (bridgeZonal30Hess a₃ ![x, y, z]).trace = 0) ∧
      -shellInt3D r_a r_b (fun y => newtonQuadKernel y 2 2 * (2 * invQ (bridgeZonal30Hess a₃ y))) =
        (24 / 5 : ℝ) * a₃ ^ 2 * (r_b ^ 2 - r_a ^ 2) := by
  intro a₃ r_a r_b hra hrab
  dsimp only [bridgeZonal30Phi, bridgeZonal30Grad, bridgeZonal30Hess]
  set H : Vec3 → Mat3 := fun p =>
    Matrix.of ![![-3 * a₃ * p 2, 0, -3 * a₃ * p 0],
                ![0, -3 * a₃ * p 2, -3 * a₃ * p 1],
                ![-3 * a₃ * p 0, -3 * a₃ * p 1, 6 * a₃ * p 2]]
  have hHsym : ∀ p : Vec3, (H p)ᵀ = H p := fun p => by
    ext i j; fin_cases i <;> fin_cases j <;> simp [H]
  have hHtr : ∀ p : Vec3, (H p).trace = 0 := fun p => by
    simp only [H, Matrix.trace, Matrix.diag, Matrix.of_apply, Fin.sum_univ_three,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
      Matrix.tail_cons]; ring
  refine ⟨fun x y z => ?_, ?_⟩
  · refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩, hHsym ![x, y, z], hHtr ![x, y, z]⟩
    all_goals simp only [Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
    · refine (((hasDerivAt_const x (2 * z ^ 2)).sub ((((hasDerivAt_id x).pow 2).add_const (y ^ 2)).const_mul 3)).const_mul
        ((a₃ / 2) * z)).congr_deriv ?_
      simp only [id_eq, Nat.cast_ofNat, Nat.reduceSub, pow_one]; ring
    · refine (((hasDerivAt_const y (2 * z ^ 2)).sub ((((hasDerivAt_id y).pow 2).const_add (x ^ 2)).const_mul 3)).const_mul
        ((a₃ / 2) * z)).congr_deriv ?_
      simp only [id_eq, Nat.cast_ofNat, Nat.reduceSub, pow_one]; ring
    · refine ((((hasDerivAt_id z).const_mul (a₃ / 2)).mul
        ((((hasDerivAt_id z).pow 2).const_mul 2).sub_const (3 * (x ^ 2 + y ^ 2))))).congr_deriv ?_
      simp only [id_eq, Pi.pow_apply, Nat.cast_ofNat, Nat.reduceSub, pow_one]; ring
    · simpa using ((hasDerivAt_id x).const_mul (-3 * a₃)).mul_const z
    · exact hasDerivAt_const y (-3 * a₃ * x * z)
    · refine ((hasDerivAt_id z).const_mul (-3 * a₃ * x)).congr_deriv ?_; ring
    · exact hasDerivAt_const x (-3 * a₃ * y * z)
    · simpa using ((hasDerivAt_id y).const_mul (-3 * a₃)).mul_const z
    · refine ((hasDerivAt_id z).const_mul (-3 * a₃ * y)).congr_deriv ?_; ring
    · refine ((((hasDerivAt_const x (2 * z ^ 2)).sub ((hasDerivAt_id x).pow 2)).sub_const (y ^ 2)).const_mul
        (3 * a₃ / 2)).congr_deriv ?_
      simp only [id_eq, Nat.cast_ofNat, Nat.reduceSub, pow_one]; ring
    · refine (((hasDerivAt_const y (2 * z ^ 2 - x ^ 2)).sub ((hasDerivAt_id y).pow 2)).const_mul
        (3 * a₃ / 2)).congr_deriv ?_
      simp only [id_eq, Nat.cast_ofNat, Nat.reduceSub, pow_one]; ring
    · refine ((((((hasDerivAt_id z).pow 2).const_mul 2).sub_const (x ^ 2)).sub_const (y ^ 2)).const_mul
        (3 * a₃ / 2)).congr_deriv ?_
      simp only [id_eq, Nat.cast_ofNat, Nat.reduceSub, pow_one]; ring
  · have hhs : ∀ p : Vec3, -(2 * invQ (H p)) = 18 * a₃ ^ 2 * (p 0 ^ 2 + p 1 ^ 2 + 3 * p 2 ^ 2) := fun p => by
      rw [m37_neg_two_invQ_sym (hHsym p), m37_hsNormSq_expand]
      simp only [H, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]; ring
    unfold shellInt3D
    rw [← intervalIntegral.integral_neg]
    have hρ : ∀ ρ ∈ Set.uIcc r_a r_b,
        -(∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) 2 2 * (2 * invQ (H (sphPoint ρ μ φ))))) =
        (48 / 5 : ℝ) * a₃ ^ 2 * ρ := by
      intro ρ hρ
      have hρpos : 0 < ρ := lt_of_lt_of_le hra (Set.uIcc_of_le (le_of_lt hrab) ▸ hρ).1
      have hρne : ρ ≠ 0 := ne_of_gt hρpos
      have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
      rw [← intervalIntegral.integral_neg]
      have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
          -(∫ φ in (0 : ℝ)..(2 * Real.pi),
            ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) 2 2 * (2 * invQ (H (sphPoint ρ μ φ))))) =
          9 * a₃ ^ 2 * ρ * (3 * μ ^ 2 - 1) * (1 + 2 * μ ^ 2) := by
        intro μ hμ
        have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
        have hsq : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith only [hμ'.1, hμ'.2])
        rw [← intervalIntegral.integral_neg]
        have hpt : ∀ φ : ℝ,
            -(ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) 2 2 * (2 * invQ (H (sphPoint ρ μ φ))))) =
            (9 * a₃ ^ 2 * ρ / (2 * Real.pi)) * (3 * μ ^ 2 - 1) * (1 + 2 * μ ^ 2) := fun φ => by
          have hneg : -(ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) 2 2 * (2 * invQ (H (sphPoint ρ μ φ))))) =
              ρ ^ 2 * newtonQuadKernel (sphPoint ρ μ φ) 2 2 * (-(2 * invQ (H (sphPoint ρ μ φ)))) := by ring
          rw [hneg, m37_newtonQuadKernel_22_sph hρpos hμ φ, hhs]
          have hcs := Real.sin_sq_add_cos_sq φ
          have hxy : (ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ) ^ 2 +
              (ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ) ^ 2 = ρ ^ 2 * (1 - μ ^ 2) := by
            linear_combination ρ ^ 2 * Real.sqrt (1 - μ ^ 2) ^ 2 * hcs + ρ ^ 2 * hsq
          simp only [sphPoint, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
            Matrix.head_cons, Matrix.tail_cons]
          rw [hxy]; field_simp [hρne, hpi]; ring
        simp_rw [hpt, intervalIntegral.integral_const, smul_eq_mul]
        field_simp [hpi]; ring
      rw [intervalIntegral.integral_congr hμ]
      have hrew : (fun μ : ℝ => 9 * a₃ ^ 2 * ρ * (3 * μ ^ 2 - 1) * (1 + 2 * μ ^ 2)) =
          fun μ => (-9 * a₃ ^ 2 * ρ) + 0 * μ + (9 * a₃ ^ 2 * ρ) * μ ^ 2 + 0 * μ ^ 3 +
            (54 * a₃ ^ 2 * ρ) * μ ^ 4 := by funext μ; ring
      rw [hrew, m37_int_poly4_mu]; ring
    rw [intervalIntegral.integral_congr hρ, intervalIntegral.integral_const_mul]
    have hp1 : ∫ ρ in r_a..r_b, ρ = (r_b ^ 2 - r_a ^ 2) / 2 := by
      have h := m37_int_pow_ab r_a r_b 1
      simp only [pow_one, Nat.cast_one] at h; linarith
    rw [hp1]; ring

-- Theorem 105(d3): Exterior dipole ℓ = 1 (strictly compressive)
private lemma thm105_part_d3 :
    ∀ (b₁ r_a r_b : ℝ), 0 < r_a → r_a < r_b →
      (∀ x y z : ℝ, 0 < x ^ 2 + y ^ 2 + z ^ 2 →
        HasGrad3D (bridgeDipole10Phi b₁) (bridgeDipole10Grad b₁ x y z 0)
          (bridgeDipole10Grad b₁ x y z 1) (bridgeDipole10Grad b₁ x y z 2) x y z ∧
        HasGrad3D (fun a b c => bridgeDipole10Grad b₁ a b c 0)
          (bridgeDipole10Hess b₁ ![x, y, z] 0 0) (bridgeDipole10Hess b₁ ![x, y, z] 0 1)
          (bridgeDipole10Hess b₁ ![x, y, z] 0 2) x y z ∧
        HasGrad3D (fun a b c => bridgeDipole10Grad b₁ a b c 1)
          (bridgeDipole10Hess b₁ ![x, y, z] 1 0) (bridgeDipole10Hess b₁ ![x, y, z] 1 1)
          (bridgeDipole10Hess b₁ ![x, y, z] 1 2) x y z ∧
        HasGrad3D (fun a b c => bridgeDipole10Grad b₁ a b c 2)
          (bridgeDipole10Hess b₁ ![x, y, z] 2 0) (bridgeDipole10Hess b₁ ![x, y, z] 2 1)
          (bridgeDipole10Hess b₁ ![x, y, z] 2 2) x y z ∧
        (bridgeDipole10Hess b₁ ![x, y, z])ᵀ = bridgeDipole10Hess b₁ ![x, y, z] ∧
        (bridgeDipole10Hess b₁ ![x, y, z]).trace = 0) ∧
      -shellInt3D r_a r_b (fun y => newtonQuadKernel y 2 2 * (2 * invQ (bridgeDipole10Hess b₁ y))) =
        (6 / 5 : ℝ) * b₁ ^ 2 * (r_a⁻¹ ^ 8 - r_b⁻¹ ^ 8) := by
  intro b₁ r_a r_b hra hrab
  dsimp only [bridgeDipole10Phi, bridgeDipole10Grad, bridgeDipole10Hess]
  set H : Vec3 → Mat3 := fun p =>
    Matrix.of fun i j =>
      b₁ * ((-3 * p j * (if i = 2 then (1 : ℝ) else 0) -
             3 * p i * (if j = 2 then (1 : ℝ) else 0) -
             3 * p 2 * (if i = j then (1 : ℝ) else 0)) * Real.sqrt (vecSqNorm p) ^ 2 +
            15 * p 2 * p i * p j) / Real.sqrt (vecSqNorm p) ^ 7
  have hHsym : ∀ p : Vec3, (H p)ᵀ = H p := fun p => by
    ext i j; simp only [H, Matrix.transpose_apply, Matrix.of_apply]
    by_cases h : i = j
    · subst h; ring
    · have h' : j ≠ i := Ne.symm h
      simp only [h, h', ↓reduceIte]; ring
  have hHtr : ∀ p : Vec3, 0 < vecSqNorm p → (H p).trace = 0 := fun p hp => by
    have hsq : Real.sqrt (vecSqNorm p) ^ 2 = vecSqNorm p := Real.sq_sqrt (le_of_lt hp)
    simp only [H, Matrix.trace, Matrix.diag, Matrix.of_apply, Fin.sum_univ_three,
      Fin.reduceEq, ↓reduceIte, mul_one, mul_zero, sub_zero]
    have hnum :
        b₁ * ((-3 * p 2) * Real.sqrt (vecSqNorm p) ^ 2 + 15 * p 2 * p 0 * p 0) +
        b₁ * ((-3 * p 2) * Real.sqrt (vecSqNorm p) ^ 2 + 15 * p 2 * p 1 * p 1) +
        b₁ * ((-3 * p 2 - 3 * p 2 - 3 * p 2) * Real.sqrt (vecSqNorm p) ^ 2 + 15 * p 2 * p 2 * p 2) = 0 := by
      rw [hsq, m37_vecSqNorm_expand]; ring
    linear_combination hnum / Real.sqrt (vecSqNorm p) ^ 7
  refine ⟨fun x y z hpos => ?_, ?_⟩
  · set r := Real.sqrt (x ^ 2 + y ^ 2 + z ^ 2)
    have hr_pos : 0 < r := Real.sqrt_pos.mpr hpos
    have hr_ne : r ≠ 0 := ne_of_gt hr_pos
    have hr_sq : r ^ 2 = x ^ 2 + y ^ 2 + z ^ 2 := Real.sq_sqrt (le_of_lt hpos)
    have hpow_d : ∀ (C t : ℝ) (k : ℕ), 0 < t ^ 2 + C → 2 ≤ k →
        HasDerivAt (fun s : ℝ => (Real.sqrt (s ^ 2 + C)) ^ k)
          ((k : ℝ) * t * (Real.sqrt (t ^ 2 + C)) ^ (k - 2)) t := fun C t k hp hk => by
      have hsq : HasDerivAt (fun s : ℝ => s ^ 2 + C) (2 * t) t := by
        simpa using ((hasDerivAt_id t).pow 2).add_const C
      have hr' : HasDerivAt (fun s : ℝ => Real.sqrt (s ^ 2 + C)) (t / Real.sqrt (t ^ 2 + C)) t := by
        have h1 := (m37_hasDerivAt_sqrt_pos hp).comp t hsq
        refine h1.congr_deriv ?_
        have hne : Real.sqrt (t ^ 2 + C) ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hp)
        field_simp [hne]
      refine (hr'.pow k).congr_deriv ?_
      have hne : Real.sqrt (t ^ 2 + C) ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hp)
      obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hk
      have hsub : m + 2 - 1 = m + 1 := by omega
      have h1 : Real.sqrt (t ^ 2 + C) ^ (m + 1) = Real.sqrt (t ^ 2 + C) ^ m * Real.sqrt (t ^ 2 + C) := by
        rw [pow_succ]
      simp only [Nat.add_sub_cancel, hsub, h1]
      field_simp [hne]
    have hx_pos : 0 < x ^ 2 + (y ^ 2 + z ^ 2) := by linarith
    have hy_pos : 0 < y ^ 2 + (x ^ 2 + z ^ 2) := by linarith
    have hz_pos : 0 < z ^ 2 + (x ^ 2 + y ^ 2) := by linarith
    have hrx3 : HasDerivAt (fun s => Real.sqrt (s ^ 2 + y ^ 2 + z ^ 2) ^ 3) (3 * x * r) x := by
      have heq : (fun s : ℝ => Real.sqrt (s ^ 2 + y ^ 2 + z ^ 2) ^ 3) =
          fun s => Real.sqrt (s ^ 2 + (y ^ 2 + z ^ 2)) ^ 3 := by funext s; ring_nf
      rw [heq]; simpa [r, add_assoc] using hpow_d (y ^ 2 + z ^ 2) x 3 hx_pos (by omega)
    have hry3 : HasDerivAt (fun s => Real.sqrt (x ^ 2 + s ^ 2 + z ^ 2) ^ 3) (3 * y * r) y := by
      have heq : (fun s : ℝ => Real.sqrt (x ^ 2 + s ^ 2 + z ^ 2) ^ 3) =
          fun s => Real.sqrt (s ^ 2 + (x ^ 2 + z ^ 2)) ^ 3 := by funext s; ring_nf
      rw [heq]
      refine (hpow_d (x ^ 2 + z ^ 2) y 3 hy_pos (by omega)).congr_deriv ?_
      have hreq : Real.sqrt (y ^ 2 + (x ^ 2 + z ^ 2)) = r := by congr 1; ring
      rw [hreq]; norm_num
    have hrz3 : HasDerivAt (fun s => Real.sqrt (x ^ 2 + y ^ 2 + s ^ 2) ^ 3) (3 * z * r) z := by
      have heq : (fun s : ℝ => Real.sqrt (x ^ 2 + y ^ 2 + s ^ 2) ^ 3) =
          fun s => Real.sqrt (s ^ 2 + (x ^ 2 + y ^ 2)) ^ 3 := by funext s; ring_nf
      rw [heq]
      refine (hpow_d (x ^ 2 + y ^ 2) z 3 hz_pos (by omega)).congr_deriv ?_
      have hreq : Real.sqrt (z ^ 2 + (x ^ 2 + y ^ 2)) = r := by congr 1; ring
      rw [hreq]; norm_num
    have hrx5 : HasDerivAt (fun s => Real.sqrt (s ^ 2 + y ^ 2 + z ^ 2) ^ 5) (5 * x * r ^ 3) x := by
      have heq : (fun s : ℝ => Real.sqrt (s ^ 2 + y ^ 2 + z ^ 2) ^ 5) =
          fun s => Real.sqrt (s ^ 2 + (y ^ 2 + z ^ 2)) ^ 5 := by funext s; ring_nf
      rw [heq]; simpa [r, add_assoc] using hpow_d (y ^ 2 + z ^ 2) x 5 hx_pos (by omega)
    have hry5 : HasDerivAt (fun s => Real.sqrt (x ^ 2 + s ^ 2 + z ^ 2) ^ 5) (5 * y * r ^ 3) y := by
      have heq : (fun s : ℝ => Real.sqrt (x ^ 2 + s ^ 2 + z ^ 2) ^ 5) =
          fun s => Real.sqrt (s ^ 2 + (x ^ 2 + z ^ 2)) ^ 5 := by funext s; ring_nf
      rw [heq]
      refine (hpow_d (x ^ 2 + z ^ 2) y 5 hy_pos (by omega)).congr_deriv ?_
      have hreq : Real.sqrt (y ^ 2 + (x ^ 2 + z ^ 2)) = r := by congr 1; ring
      rw [hreq]; norm_num
    have hrz5 : HasDerivAt (fun s => Real.sqrt (x ^ 2 + y ^ 2 + s ^ 2) ^ 5) (5 * z * r ^ 3) z := by
      have heq : (fun s : ℝ => Real.sqrt (x ^ 2 + y ^ 2 + s ^ 2) ^ 5) =
          fun s => Real.sqrt (s ^ 2 + (x ^ 2 + y ^ 2)) ^ 5 := by funext s; ring_nf
      rw [heq]
      refine (hpow_d (x ^ 2 + y ^ 2) z 5 hz_pos (by omega)).congr_deriv ?_
      have hreq : Real.sqrt (z ^ 2 + (x ^ 2 + y ^ 2)) = r := by congr 1; ring
      rw [hreq]; norm_num
    have hrx2 : HasDerivAt (fun s => Real.sqrt (s ^ 2 + y ^ 2 + z ^ 2) ^ 2) (2 * x) x := by
      have heq : (fun s : ℝ => Real.sqrt (s ^ 2 + y ^ 2 + z ^ 2) ^ 2) =
          fun s => Real.sqrt (s ^ 2 + (y ^ 2 + z ^ 2)) ^ 2 := by funext s; ring_nf
      rw [heq]; simpa using hpow_d (y ^ 2 + z ^ 2) x 2 hx_pos le_rfl
    have hry2 : HasDerivAt (fun s => Real.sqrt (x ^ 2 + s ^ 2 + z ^ 2) ^ 2) (2 * y) y := by
      have heq : (fun s : ℝ => Real.sqrt (x ^ 2 + s ^ 2 + z ^ 2) ^ 2) =
          fun s => Real.sqrt (s ^ 2 + (x ^ 2 + z ^ 2)) ^ 2 := by funext s; ring_nf
      rw [heq]; simpa using hpow_d (x ^ 2 + z ^ 2) y 2 hy_pos le_rfl
    have hrz2 : HasDerivAt (fun s => Real.sqrt (x ^ 2 + y ^ 2 + s ^ 2) ^ 2) (2 * z) z := by
      have heq : (fun s : ℝ => Real.sqrt (x ^ 2 + y ^ 2 + s ^ 2) ^ 2) =
          fun s => Real.sqrt (s ^ 2 + (x ^ 2 + y ^ 2)) ^ 2 := by funext s; ring_nf
      rw [heq]; simpa using hpow_d (x ^ 2 + y ^ 2) z 2 hz_pos le_rfl
    have hpt_sq : vecSqNorm ![x, y, z] = x ^ 2 + y ^ 2 + z ^ 2 := by
      simp only [m37_vecSqNorm_expand, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
    have hr_def : Real.sqrt (x ^ 2 + y ^ 2 + z ^ 2) = r := rfl
    refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩, hHsym ![x, y, z],
      hHtr ![x, y, z] (by rw [hpt_sq]; exact hpos)⟩
    · refine ((hasDerivAt_const x (b₁ * z)).div hrx3 (pow_ne_zero 3 hr_ne)).congr_deriv ?_
      simp only [Matrix.cons_val_zero, hr_def]; field_simp [hr_ne]; ring
    · refine ((hasDerivAt_const y (b₁ * z)).div hry3 (pow_ne_zero 3 hr_ne)).congr_deriv ?_
      simp only [Matrix.cons_val_one, Matrix.cons_val_zero, hr_def]; field_simp [hr_ne]; ring
    · refine (((hasDerivAt_id z).const_mul b₁).div hrz3 (pow_ne_zero 3 hr_ne)).congr_deriv ?_
      simp only [Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, id_eq, hr_def]
      field_simp [hr_ne]
    · simp only [Matrix.of_apply, hpt_sq, Matrix.cons_val_zero, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons, Fin.reduceEq, ↓reduceIte]
      refine ((((hasDerivAt_id x).const_mul (-3 * b₁)).mul_const z).div hrx5 (pow_ne_zero 5 hr_ne)).congr_deriv ?_
      simp only [id_eq, hr_def]; field_simp [hr_ne]; ring
    · simp only [Matrix.of_apply, hpt_sq, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, Fin.reduceEq, ↓reduceIte]
      refine ((hasDerivAt_const y (-3 * b₁ * x * z)).div hry5 (pow_ne_zero 5 hr_ne)).congr_deriv ?_
      simp only [hr_def]; field_simp [hr_ne]; ring
    · simp only [Matrix.of_apply, hpt_sq, Matrix.cons_val_zero, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons, Fin.reduceEq, ↓reduceIte]
      refine (((hasDerivAt_id z).const_mul (-3 * b₁ * x)).div hrz5 (pow_ne_zero 5 hr_ne)).congr_deriv ?_
      simp only [id_eq, hr_def]; field_simp [hr_ne]; ring
    · simp only [Matrix.of_apply, hpt_sq, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, Fin.reduceEq, ↓reduceIte]
      refine ((hasDerivAt_const x (-3 * b₁ * y * z)).div hrx5 (pow_ne_zero 5 hr_ne)).congr_deriv ?_
      simp only [hr_def]; field_simp [hr_ne]; ring
    · simp only [Matrix.of_apply, hpt_sq, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, Fin.reduceEq, ↓reduceIte]
      refine ((((hasDerivAt_id y).const_mul (-3 * b₁)).mul_const z).div hry5 (pow_ne_zero 5 hr_ne)).congr_deriv ?_
      simp only [id_eq, hr_def]; field_simp [hr_ne]; ring
    · simp only [Matrix.of_apply, hpt_sq, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, Fin.reduceEq, ↓reduceIte]
      refine (((hasDerivAt_id z).const_mul (-3 * b₁ * y)).div hrz5 (pow_ne_zero 5 hr_ne)).congr_deriv ?_
      simp only [id_eq, hr_def]; field_simp [hr_ne]; ring
    · simp only [Matrix.of_apply, hpt_sq, Matrix.cons_val_zero, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons, Fin.reduceEq, ↓reduceIte]
      refine ((((hrx2.sub_const (3 * z ^ 2)).const_mul b₁)).div hrx5 (pow_ne_zero 5 hr_ne)).congr_deriv ?_
      simp only [hr_def]; field_simp [hr_ne]; ring
    · simp only [Matrix.of_apply, hpt_sq, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, Fin.reduceEq, ↓reduceIte]
      refine ((((hry2.sub_const (3 * z ^ 2)).const_mul b₁)).div hry5 (pow_ne_zero 5 hr_ne)).congr_deriv ?_
      simp only [hr_def]; field_simp [hr_ne]; ring
    · simp only [Matrix.of_apply, hpt_sq, Matrix.cons_val_two, Matrix.head_cons,
        Matrix.tail_cons, ↓reduceIte]
      refine ((((hrz2.sub (((hasDerivAt_id z).pow 2).const_mul 3)).const_mul b₁)).div hrz5 (pow_ne_zero 5 hr_ne)).congr_deriv ?_
      simp only [Pi.sub_apply, Pi.pow_apply, id_eq, Nat.cast_ofNat, Nat.reduceSub,
        pow_one, hr_def]
      field_simp [hr_ne]; ring
  · -- Exact shellInt3D computation for exterior dipole ℓ = 1
    unfold shellInt3D
    rw [← intervalIntegral.integral_neg]
    have hρ : ∀ ρ ∈ Set.uIcc r_a r_b,
        -(∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) 2 2 * (2 * invQ (H (sphPoint ρ μ φ))))) =
        (48 / 5 : ℝ) * b₁ ^ 2 * (ρ ^ 9)⁻¹ := by
      intro ρ hρ
      have hρpos : 0 < ρ := lt_of_lt_of_le hra (Set.uIcc_of_le (le_of_lt hrab) ▸ hρ).1
      have hρne : ρ ≠ 0 := ne_of_gt hρpos
      have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
      rw [← intervalIntegral.integral_neg]
      have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
          -(∫ φ in (0 : ℝ)..(2 * Real.pi),
            ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) 2 2 * (2 * invQ (H (sphPoint ρ μ φ))))) =
          ((3 * μ ^ 2 - 1) / (2 * ρ ^ 9)) * (b₁ ^ 2 * (18 + 36 * μ ^ 2)) := by
        intro μ hμ
        have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
        have hsq : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith only [hμ'.1, hμ'.2])
        rw [← intervalIntegral.integral_neg]
        have hpt : ∀ φ : ℝ,
            -(ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) 2 2 * (2 * invQ (H (sphPoint ρ μ φ))))) =
            ((3 * μ ^ 2 - 1) / (4 * Real.pi * ρ ^ 9)) * (b₁ ^ 2 * (18 + 36 * μ ^ 2)) := fun φ => by
          have hneg : -(ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) 2 2 * (2 * invQ (H (sphPoint ρ μ φ))))) =
              ρ ^ 2 * newtonQuadKernel (sphPoint ρ μ φ) 2 2 * (-(2 * invQ (H (sphPoint ρ μ φ)))) := by ring
          have hsqp : vecSqNorm (sphPoint ρ μ φ) = ρ ^ 2 := m37_sphPoint_sqNorm ρ hμ φ
          have hrt : Real.sqrt (vecSqNorm (sphPoint ρ μ φ)) = ρ := by
            rw [hsqp, Real.sqrt_sq (le_of_lt hρpos)]
          have hcs := Real.sin_sq_add_cos_sq φ
          have hnorm : Real.sqrt (1 - μ ^ 2) ^ 2 * Real.cos φ ^ 2 +
              Real.sqrt (1 - μ ^ 2) ^ 2 * Real.sin φ ^ 2 = 1 - μ ^ 2 := by
            linear_combination Real.sqrt (1 - μ ^ 2) ^ 2 * hcs + hsq
          have hnorm4 : (Real.sqrt (1 - μ ^ 2) ^ 2 * Real.cos φ ^ 2 +
              Real.sqrt (1 - μ ^ 2) ^ 2 * Real.sin φ ^ 2) ^ 2 = (1 - μ ^ 2) ^ 2 := by
            rw [hnorm]
          have hhs_pt : -(2 * invQ (H (sphPoint ρ μ φ))) = b₁ ^ 2 * (18 + 36 * μ ^ 2) / ρ ^ 8 := by
            rw [m37_neg_two_invQ_sym (hHsym _), m37_hsNormSq_expand]
            dsimp only [H, Matrix.of_apply]
            rw [hrt]
            simp only [Fin.reduceEq, ↓reduceIte, mul_one, mul_zero,
              sub_zero, sphPoint, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
              Matrix.head_cons, Matrix.tail_cons]
            field_simp [hρne]
            linear_combination
              b₁ ^ 2 * ρ ^ 2 * (18 - 270 * μ ^ 2 + 450 * μ ^ 4) * hnorm +
              225 * b₁ ^ 2 * ρ ^ 2 * μ ^ 2 * hnorm4
          rw [hneg, m37_newtonQuadKernel_22_sph hρpos hμ φ, hhs_pt]
          field_simp [hρne, hpi]
        simp_rw [hpt, intervalIntegral.integral_const, smul_eq_mul]
        field_simp [hρne, hpi]; ring
      rw [intervalIntegral.integral_congr hμ]
      have hrew : (fun μ : ℝ => ((3 * μ ^ 2 - 1) / (2 * ρ ^ 9)) * (b₁ ^ 2 * (18 + 36 * μ ^ 2))) =
          fun μ => (-9 * b₁ ^ 2 / ρ ^ 9) + 0 * μ + (9 * b₁ ^ 2 / ρ ^ 9) * μ ^ 2 +
            0 * μ ^ 3 + (54 * b₁ ^ 2 / ρ ^ 9) * μ ^ 4 := by
        funext μ; field_simp [hρne]; ring
      rw [hrew, m37_int_poly4_mu]; field_simp [hρne]; ring
    rw [intervalIntegral.integral_congr hρ, intervalIntegral.integral_const_mul]
    have hrad : ∫ ρ in r_a..r_b, (ρ ^ 9)⁻¹ = (r_a⁻¹ ^ 8 - r_b⁻¹ ^ 8) / 8 := by
      have hcont : ContinuousOn (fun ρ : ℝ => (ρ ^ 9)⁻¹) (Set.uIcc r_a r_b) := by
        refine ContinuousOn.inv₀ (continuous_id.pow 9).continuousOn fun ρ hρ => ?_
        have hρpos : 0 < ρ := lt_of_lt_of_le hra (Set.uIcc_of_le (le_of_lt hrab) ▸ hρ).1
        exact pow_ne_zero 9 (ne_of_gt hρpos)
      have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
        (f := fun ρ : ℝ => -(1 / 8 : ℝ) * (ρ ^ 8)⁻¹)
        (f' := fun ρ : ℝ => (ρ ^ 9)⁻¹)
        (a := r_a) (b := r_b)
        (fun ρ hρ => by
          have hρpos : 0 < ρ := lt_of_lt_of_le hra (Set.uIcc_of_le (le_of_lt hrab) ▸ hρ).1
          have hρne : ρ ≠ 0 := ne_of_gt hρpos
          refine ((((hasDerivAt_id ρ).pow 8).inv (pow_ne_zero 8 hρne)).const_mul (-(1 / 8 : ℝ))).congr_deriv ?_
          simp only [id_eq, Pi.pow_apply, Nat.cast_ofNat, Nat.reduceSub]
          field_simp [hρne])
        hcont.intervalIntegrable
      rw [hftc, inv_pow, inv_pow]; ring
    rw [hrad]; ring

-- Theorem 105(d4): CE #8A Sectoral ℓ = 3, m = 3 (strictly extensional!)
private lemma thm105_part_d4 :
    ∀ (c₃₃ r_a r_b : ℝ), 0 < r_a → r_a < r_b →
      (∀ x y z : ℝ,
        HasGrad3D (bridgeSectoral33Phi c₃₃) (bridgeSectoral33Grad c₃₃ x y z 0)
          (bridgeSectoral33Grad c₃₃ x y z 1) (bridgeSectoral33Grad c₃₃ x y z 2) x y z ∧
        HasGrad3D (fun a b c => bridgeSectoral33Grad c₃₃ a b c 0)
          (bridgeSectoral33Hess c₃₃ ![x, y, z] 0 0) (bridgeSectoral33Hess c₃₃ ![x, y, z] 0 1)
          (bridgeSectoral33Hess c₃₃ ![x, y, z] 0 2) x y z ∧
        HasGrad3D (fun a b c => bridgeSectoral33Grad c₃₃ a b c 1)
          (bridgeSectoral33Hess c₃₃ ![x, y, z] 1 0) (bridgeSectoral33Hess c₃₃ ![x, y, z] 1 1)
          (bridgeSectoral33Hess c₃₃ ![x, y, z] 1 2) x y z ∧
        HasGrad3D (fun a b c => bridgeSectoral33Grad c₃₃ a b c 2)
          (bridgeSectoral33Hess c₃₃ ![x, y, z] 2 0) (bridgeSectoral33Hess c₃₃ ![x, y, z] 2 1)
          (bridgeSectoral33Hess c₃₃ ![x, y, z] 2 2) x y z ∧
        (bridgeSectoral33Hess c₃₃ ![x, y, z])ᵀ = bridgeSectoral33Hess c₃₃ ![x, y, z] ∧
        (bridgeSectoral33Hess c₃₃ ![x, y, z]).trace = 0) ∧
      -shellInt3D r_a r_b (fun y => newtonQuadKernel y 2 2 * (2 * invQ (bridgeSectoral33Hess c₃₃ y))) =
        -(48 / 5 : ℝ) * c₃₃ ^ 2 * (r_b ^ 2 - r_a ^ 2) := by
  intro c₃₃ r_a r_b hra hrab
  dsimp only [bridgeSectoral33Phi, bridgeSectoral33Grad, bridgeSectoral33Hess]
  set H : Vec3 → Mat3 := fun p =>
    Matrix.of ![![6 * c₃₃ * p 0, -6 * c₃₃ * p 1, 0],
                ![-6 * c₃₃ * p 1, -6 * c₃₃ * p 0, 0],
                ![0, 0, 0]]
  have hHsym : ∀ p : Vec3, (H p)ᵀ = H p := fun p => by
    ext i j; fin_cases i <;> fin_cases j <;> simp [H]
  have hHtr : ∀ p : Vec3, (H p).trace = 0 := fun p => by
    simp only [H, Matrix.trace, Matrix.diag, Matrix.of_apply, Fin.sum_univ_three,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
      Matrix.tail_cons]; ring
  refine ⟨fun x y z => ?_, ?_⟩
  · refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩, hHsym ![x, y, z], hHtr ![x, y, z]⟩
    all_goals simp only [Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
    · refine (((((hasDerivAt_id x).pow 3).sub (((hasDerivAt_id x).const_mul 3).mul_const (y ^ 2))).const_mul c₃₃)).congr_deriv ?_
      simp only [id_eq, Nat.cast_ofNat, Nat.reduceSub]; ring
    · refine ((((hasDerivAt_const y (x ^ 3)).sub (((hasDerivAt_id y).pow 2).const_mul (3 * x))).const_mul c₃₃)).congr_deriv ?_
      simp only [id_eq, Nat.cast_ofNat, Nat.reduceSub, pow_one]; ring
    · exact hasDerivAt_const z (c₃₃ * (x ^ 3 - 3 * x * y ^ 2))
    · refine (((((hasDerivAt_id x).pow 2).sub_const (y ^ 2)).const_mul (3 * c₃₃))).congr_deriv ?_
      simp only [id_eq, Nat.cast_ofNat, Nat.reduceSub, pow_one]; ring
    · refine ((((hasDerivAt_const y (x ^ 2)).sub ((hasDerivAt_id y).pow 2)).const_mul (3 * c₃₃))).congr_deriv ?_
      simp only [id_eq, Nat.cast_ofNat, Nat.reduceSub, pow_one]; ring
    · exact hasDerivAt_const z (3 * c₃₃ * (x ^ 2 - y ^ 2))
    · simpa using ((hasDerivAt_id x).const_mul (-6 * c₃₃)).mul_const y
    · refine ((hasDerivAt_id y).const_mul (-6 * c₃₃ * x)).congr_deriv ?_; ring
    · exact hasDerivAt_const z (-6 * c₃₃ * x * y)
    · exact hasDerivAt_const x 0
    · exact hasDerivAt_const y 0
    · exact hasDerivAt_const z 0
  · have hhs : ∀ p : Vec3, -(2 * invQ (H p)) = 72 * c₃₃ ^ 2 * (p 0 ^ 2 + p 1 ^ 2) := fun p => by
      rw [m37_neg_two_invQ_sym (hHsym p), m37_hsNormSq_expand]
      simp only [H, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]; ring
    unfold shellInt3D
    rw [← intervalIntegral.integral_neg]
    have hρ : ∀ ρ ∈ Set.uIcc r_a r_b,
        -(∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) 2 2 * (2 * invQ (H (sphPoint ρ μ φ))))) =
        -(96 / 5 : ℝ) * c₃₃ ^ 2 * ρ := by
      intro ρ hρ
      have hρpos : 0 < ρ := lt_of_lt_of_le hra (Set.uIcc_of_le (le_of_lt hrab) ▸ hρ).1
      have hρne : ρ ≠ 0 := ne_of_gt hρpos
      have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
      rw [← intervalIntegral.integral_neg]
      have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
          -(∫ φ in (0 : ℝ)..(2 * Real.pi),
            ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) 2 2 * (2 * invQ (H (sphPoint ρ μ φ))))) =
          36 * c₃₃ ^ 2 * ρ * (3 * μ ^ 2 - 1) * (1 - μ ^ 2) := by
        intro μ hμ
        have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
        have hsq : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith only [hμ'.1, hμ'.2])
        rw [← intervalIntegral.integral_neg]
        have hpt : ∀ φ : ℝ,
            -(ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) 2 2 * (2 * invQ (H (sphPoint ρ μ φ))))) =
            (18 * c₃₃ ^ 2 * ρ / Real.pi) * (3 * μ ^ 2 - 1) * (1 - μ ^ 2) := fun φ => by
          have hneg : -(ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) 2 2 * (2 * invQ (H (sphPoint ρ μ φ))))) =
              ρ ^ 2 * newtonQuadKernel (sphPoint ρ μ φ) 2 2 * (-(2 * invQ (H (sphPoint ρ μ φ)))) := by ring
          rw [hneg, m37_newtonQuadKernel_22_sph hρpos hμ φ, hhs]
          have hcs := Real.sin_sq_add_cos_sq φ
          have hxy : (ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ) ^ 2 +
              (ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ) ^ 2 = ρ ^ 2 * (1 - μ ^ 2) := by
            linear_combination ρ ^ 2 * Real.sqrt (1 - μ ^ 2) ^ 2 * hcs + ρ ^ 2 * hsq
          simp only [sphPoint, Matrix.cons_val_zero, Matrix.cons_val_one]
          rw [hxy]; field_simp [hρne, hpi]; ring
        simp_rw [hpt, intervalIntegral.integral_const, smul_eq_mul]
        field_simp [hpi]; ring
      rw [intervalIntegral.integral_congr hμ]
      have hrew : (fun μ : ℝ => 36 * c₃₃ ^ 2 * ρ * (3 * μ ^ 2 - 1) * (1 - μ ^ 2)) =
          fun μ => (-36 * c₃₃ ^ 2 * ρ) + 0 * μ + (144 * c₃₃ ^ 2 * ρ) * μ ^ 2 + 0 * μ ^ 3 +
            (-108 * c₃₃ ^ 2 * ρ) * μ ^ 4 := by funext μ; ring
      rw [hrew, m37_int_poly4_mu]; ring
    rw [intervalIntegral.integral_congr hρ, intervalIntegral.integral_const_mul]
    have hp1 : ∫ ρ in r_a..r_b, ρ = (r_b ^ 2 - r_a ^ 2) / 2 := by
      have h := m37_int_pow_ab r_a r_b 1
      simp only [pow_one, Nat.cast_one] at h; linarith
    rw [hp1]; ring

-- Theorem 105(d5): CE #8B Sectoral ℓ = 4, m = 4 (strictly extensional!)
private lemma thm105_part_d5 :
    ∀ (c₄₄ r_a r_b : ℝ), 0 < r_a → r_a < r_b →
      (∀ x y z : ℝ,
        HasGrad3D (bridgeSectoral44Phi c₄₄) (bridgeSectoral44Grad c₄₄ x y z 0)
          (bridgeSectoral44Grad c₄₄ x y z 1) (bridgeSectoral44Grad c₄₄ x y z 2) x y z ∧
        HasGrad3D (fun a b c => bridgeSectoral44Grad c₄₄ a b c 0)
          (bridgeSectoral44Hess c₄₄ ![x, y, z] 0 0) (bridgeSectoral44Hess c₄₄ ![x, y, z] 0 1)
          (bridgeSectoral44Hess c₄₄ ![x, y, z] 0 2) x y z ∧
        HasGrad3D (fun a b c => bridgeSectoral44Grad c₄₄ a b c 1)
          (bridgeSectoral44Hess c₄₄ ![x, y, z] 1 0) (bridgeSectoral44Hess c₄₄ ![x, y, z] 1 1)
          (bridgeSectoral44Hess c₄₄ ![x, y, z] 1 2) x y z ∧
        HasGrad3D (fun a b c => bridgeSectoral44Grad c₄₄ a b c 2)
          (bridgeSectoral44Hess c₄₄ ![x, y, z] 2 0) (bridgeSectoral44Hess c₄₄ ![x, y, z] 2 1)
          (bridgeSectoral44Hess c₄₄ ![x, y, z] 2 2) x y z ∧
        (bridgeSectoral44Hess c₄₄ ![x, y, z])ᵀ = bridgeSectoral44Hess c₄₄ ![x, y, z] ∧
        (bridgeSectoral44Hess c₄₄ ![x, y, z]).trace = 0) ∧
      -shellInt3D r_a r_b (fun y => newtonQuadKernel y 2 2 * (2 * invQ (bridgeSectoral44Hess c₄₄ y))) =
        -(768 / 35 : ℝ) * c₄₄ ^ 2 * (r_b ^ 4 - r_a ^ 4) := by
  intro c₄₄ r_a r_b hra hrab
  dsimp only [bridgeSectoral44Phi, bridgeSectoral44Grad, bridgeSectoral44Hess]
  set H : Vec3 → Mat3 := fun p =>
    Matrix.of ![![12 * c₄₄ * (p 0 ^ 2 - p 1 ^ 2), -24 * c₄₄ * p 0 * p 1, 0],
                ![-24 * c₄₄ * p 0 * p 1, 12 * c₄₄ * (p 1 ^ 2 - p 0 ^ 2), 0],
                ![0, 0, 0]]
  have hHsym : ∀ p : Vec3, (H p)ᵀ = H p := fun p => by
    ext i j; fin_cases i <;> fin_cases j <;> simp [H]
  have hHtr : ∀ p : Vec3, (H p).trace = 0 := fun p => by
    simp only [H, Matrix.trace, Matrix.diag, Matrix.of_apply, Fin.sum_univ_three,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
      Matrix.tail_cons]; ring
  refine ⟨fun x y z => ?_, ?_⟩
  · refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩, hHsym ![x, y, z], hHtr ![x, y, z]⟩
    all_goals simp only [Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
    · refine ((((((hasDerivAt_id x).pow 4).sub ((((hasDerivAt_id x).pow 2).const_mul 6).mul_const (y ^ 2))).add_const (y ^ 4)).const_mul c₄₄)).congr_deriv ?_
      simp only [id_eq, Nat.cast_ofNat, Nat.reduceSub, pow_one]; ring
    · refine (((((hasDerivAt_const y (x ^ 4)).sub (((hasDerivAt_id y).pow 2).const_mul (6 * x ^ 2))).add ((hasDerivAt_id y).pow 4)).const_mul c₄₄)).congr_deriv ?_
      simp only [id_eq, Nat.cast_ofNat, Nat.reduceSub, pow_one]; ring
    · exact hasDerivAt_const z (c₄₄ * (x ^ 4 - 6 * x ^ 2 * y ^ 2 + y ^ 4))
    · refine (((((hasDerivAt_id x).pow 3).sub (((hasDerivAt_id x).const_mul 3).mul_const (y ^ 2))).const_mul (4 * c₄₄))).congr_deriv ?_
      simp only [id_eq, Nat.cast_ofNat, Nat.reduceSub]; ring
    · refine ((((hasDerivAt_const y (x ^ 3)).sub (((hasDerivAt_id y).pow 2).const_mul (3 * x))).const_mul (4 * c₄₄))).congr_deriv ?_
      simp only [id_eq, Nat.cast_ofNat, Nat.reduceSub, pow_one]; ring
    · exact hasDerivAt_const z (4 * c₄₄ * (x ^ 3 - 3 * x * y ^ 2))
    · refine ((((hasDerivAt_const x (y ^ 3)).sub ((((hasDerivAt_id x).pow 2).const_mul 3).mul_const y)).const_mul (4 * c₄₄))).congr_deriv ?_
      simp only [id_eq, Nat.cast_ofNat, Nat.reduceSub, pow_one]; ring
    · refine (((((hasDerivAt_id y).pow 3).sub ((hasDerivAt_id y).const_mul (3 * x ^ 2))).const_mul (4 * c₄₄))).congr_deriv ?_
      simp only [id_eq, Nat.cast_ofNat, Nat.reduceSub]; ring
    · exact hasDerivAt_const z (4 * c₄₄ * (y ^ 3 - 3 * x ^ 2 * y))
    · exact hasDerivAt_const x 0
    · exact hasDerivAt_const y 0
    · exact hasDerivAt_const z 0
  · have hhs : ∀ p : Vec3, -(2 * invQ (H p)) = 288 * c₄₄ ^ 2 * (p 0 ^ 2 + p 1 ^ 2) ^ 2 := fun p => by
      rw [m37_neg_two_invQ_sym (hHsym p), m37_hsNormSq_expand]
      simp only [H, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]; ring
    unfold shellInt3D
    rw [← intervalIntegral.integral_neg]
    have hρ : ∀ ρ ∈ Set.uIcc r_a r_b,
        -(∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) 2 2 * (2 * invQ (H (sphPoint ρ μ φ))))) =
        -(3072 / 35 : ℝ) * c₄₄ ^ 2 * ρ ^ 3 := by
      intro ρ hρ
      have hρpos : 0 < ρ := lt_of_lt_of_le hra (Set.uIcc_of_le (le_of_lt hrab) ▸ hρ).1
      have hρne : ρ ≠ 0 := ne_of_gt hρpos
      have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
      rw [← intervalIntegral.integral_neg]
      have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
          -(∫ φ in (0 : ℝ)..(2 * Real.pi),
            ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) 2 2 * (2 * invQ (H (sphPoint ρ μ φ))))) =
          144 * c₄₄ ^ 2 * ρ ^ 3 * (3 * μ ^ 2 - 1) * (1 - μ ^ 2) ^ 2 := by
        intro μ hμ
        have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
        have hsq : Real.sqrt (1 - μ ^ 2) ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith only [hμ'.1, hμ'.2])
        rw [← intervalIntegral.integral_neg]
        have hpt : ∀ φ : ℝ,
            -(ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) 2 2 * (2 * invQ (H (sphPoint ρ μ φ))))) =
            (72 * c₄₄ ^ 2 * ρ ^ 3 / Real.pi) * (3 * μ ^ 2 - 1) * (1 - μ ^ 2) ^ 2 := fun φ => by
          have hneg : -(ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) 2 2 * (2 * invQ (H (sphPoint ρ μ φ))))) =
              ρ ^ 2 * newtonQuadKernel (sphPoint ρ μ φ) 2 2 * (-(2 * invQ (H (sphPoint ρ μ φ)))) := by ring
          rw [hneg, m37_newtonQuadKernel_22_sph hρpos hμ φ, hhs]
          have hcs := Real.sin_sq_add_cos_sq φ
          have hxy : (ρ * Real.sqrt (1 - μ ^ 2) * Real.cos φ) ^ 2 +
              (ρ * Real.sqrt (1 - μ ^ 2) * Real.sin φ) ^ 2 = ρ ^ 2 * (1 - μ ^ 2) := by
            linear_combination ρ ^ 2 * Real.sqrt (1 - μ ^ 2) ^ 2 * hcs + ρ ^ 2 * hsq
          simp only [sphPoint, Matrix.cons_val_zero, Matrix.cons_val_one]
          rw [hxy]; field_simp [hρne, hpi]; ring
        simp_rw [hpt, intervalIntegral.integral_const, smul_eq_mul]
        field_simp [hpi]; ring
      rw [intervalIntegral.integral_congr hμ]
      have hrew : (fun μ : ℝ => 144 * c₄₄ ^ 2 * ρ ^ 3 * (3 * μ ^ 2 - 1) * (1 - μ ^ 2) ^ 2) =
          fun μ => (-144 * c₄₄ ^ 2 * ρ ^ 3) + 0 * μ + (720 * c₄₄ ^ 2 * ρ ^ 3) * μ ^ 2 +
            0 * μ ^ 3 + (-1008 * c₄₄ ^ 2 * ρ ^ 3) * μ ^ 4 + 0 * μ ^ 5 +
            (432 * c₄₄ ^ 2 * ρ ^ 3) * μ ^ 6 := by funext μ; ring
      rw [hrew, m37_int_poly6_mu]; ring
    rw [intervalIntegral.integral_congr hρ, intervalIntegral.integral_const_mul, m37_int_pow_ab r_a r_b 3]
    norm_num; ring

-- Theorem 105(d6): Combined 3D sign-flip witness on A = B_2 \ B_1
private lemma thm105_part_d6 :
    (∀ c₃₃ : ℝ, ∀ p : Vec3, (bridgeCombinedHess c₃₃ p)ᵀ = bridgeCombinedHess c₃₃ p ∧ (bridgeCombinedHess c₃₃ p).trace = 0) ∧
    (∀ c₃₃ : ℝ,
      -shellInt3D 1 2 (fun y => newtonQuadKernel y 2 2 * (2 * invQ (bridgeCombinedHess c₃₃ y))) =
        (6012 / 35 : ℝ) - (144 / 5 : ℝ) * c₃₃ ^ 2) ∧
    (-shellInt3D 1 2 (fun y => newtonQuadKernel y 2 2 * (2 * invQ (bridgeCombinedHess 0 y))) = (6012 / 35 : ℝ) ∧
     0 < -shellInt3D 1 2 (fun y => newtonQuadKernel y 2 2 * (2 * invQ (bridgeCombinedHess 0 y)))) ∧
    (-shellInt3D 1 2 (fun y => newtonQuadKernel y 2 2 * (2 * invQ (bridgeCombinedHess 3 y))) = -(612 / 7 : ℝ) ∧
     -shellInt3D 1 2 (fun y => newtonQuadKernel y 2 2 * (2 * invQ (bridgeCombinedHess 3 y))) < 0) := by
  dsimp only [bridgeCombinedHess]
  set H_comb : ℝ → Vec3 → Mat3 := fun c₃₃ p =>
    Matrix.of ![![-1 + (1 / 2 : ℝ) * (9 * p 0 ^ 2 + 3 * p 1 ^ 2 - 12 * p 2 ^ 2) + 6 * c₃₃ * p 0,
                  3 * p 0 * p 1 - 6 * c₃₃ * p 1, -12 * p 0 * p 2],
                ![3 * p 0 * p 1 - 6 * c₃₃ * p 1,
                  -1 + (1 / 2 : ℝ) * (3 * p 0 ^ 2 + 9 * p 1 ^ 2 - 12 * p 2 ^ 2) - 6 * c₃₃ * p 0,
                  -12 * p 1 * p 2],
                ![-12 * p 0 * p 2, -12 * p 1 * p 2, 2 + (12 * p 2 ^ 2 - 6 * (p 0 ^ 2 + p 1 ^ 2))]]
  have hsym_tr : ∀ c₃₃ : ℝ, ∀ p : Vec3, (H_comb c₃₃ p)ᵀ = H_comb c₃₃ p ∧ (H_comb c₃₃ p).trace = 0 := fun c₃₃ p => by
    refine ⟨by ext i j; fin_cases i <;> fin_cases j <;> simp [H_comb], ?_⟩
    simp only [H_comb, Matrix.trace, Matrix.diag, Matrix.of_apply, Fin.sum_univ_three,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
      Matrix.tail_cons]; ring
  have hT_comb : ∀ c₃₃ : ℝ,
      -shellInt3D 1 2 (fun y => newtonQuadKernel y 2 2 * (2 * invQ (H_comb c₃₃ y))) =
        6012 / 35 - (144 / 5 : ℝ) * c₃₃ ^ 2 := fun c₃₃ => by
    have hhs : ∀ p : Vec3, -(2 * invQ (H_comb c₃₃ p)) =
        (6 + 36 * (2 * p 2 ^ 2 - (p 0 ^ 2 + p 1 ^ 2)) +
          (54 * (2 * p 2 ^ 2 - (p 0 ^ 2 + p 1 ^ 2)) ^ 2 +
            (9 / 2 : ℝ) * (p 0 ^ 2 + p 1 ^ 2) ^ 2 + 288 * (p 0 ^ 2 + p 1 ^ 2) * p 2 ^ 2) +
          72 * c₃₃ ^ 2 * (p 0 ^ 2 + p 1 ^ 2)) +
        36 * c₃₃ * (p 0 ^ 3 - 3 * p 0 * p 1 ^ 2) := fun p => by
      rw [m37_neg_two_invQ_sym (hsym_tr c₃₃ p).1, m37_hsNormSq_expand]
      simp only [H_comb, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]; ring
    unfold shellInt3D
    rw [← intervalIntegral.integral_neg]
    have hρ : ∀ ρ ∈ Set.uIcc (1 : ℝ) 2,
        -(∫ μ in (-1 : ℝ)..1, ∫ φ in (0 : ℝ)..(2 * Real.pi),
          ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) 2 2 * (2 * invQ (H_comb c₃₃ (sphPoint ρ μ φ))))) =
        ((144 / 5 : ℝ) - (96 / 5 : ℝ) * c₃₃ ^ 2) * ρ + (240 / 7 : ℝ) * ρ ^ 3 := by
      intro ρ hρ
      have hρpos : 0 < ρ := by
        have h12 : (1 : ℝ) ≤ ρ ∧ ρ ≤ 2 := by simpa [Set.uIcc_of_le (by norm_num : (1 : ℝ) ≤ 2)] using hρ
        linarith
      have hρne : ρ ≠ 0 := ne_of_gt hρpos
      have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
      rw [← intervalIntegral.integral_neg]
      have hμ : ∀ μ ∈ Set.uIcc (-1 : ℝ) 1,
          -(∫ φ in (0 : ℝ)..(2 * Real.pi),
            ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) 2 2 * (2 * invQ (H_comb c₃₃ (sphPoint ρ μ φ))))) =
          ((3 * μ ^ 2 - 1) / (2 * ρ)) *
            (6 + 36 * ρ ^ 2 * (3 * μ ^ 2 - 1) +
             ρ ^ 4 * ((405 / 2 : ℝ) * μ ^ 4 - 45 * μ ^ 2 + 117 / 2) +
             72 * c₃₃ ^ 2 * ρ ^ 2 * (1 - μ ^ 2)) := by
        intro μ hμ
        have hμ' : -1 ≤ μ ∧ μ ≤ 1 := by simpa [Set.uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)] using hμ
        set s := Real.sqrt (1 - μ ^ 2)
        have hsq : s ^ 2 = 1 - μ ^ 2 := Real.sq_sqrt (by nlinarith only [hμ'.1, hμ'.2])
        rw [← intervalIntegral.integral_neg]
        have hpt : ∀ φ : ℝ,
            -(ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) 2 2 * (2 * invQ (H_comb c₃₃ (sphPoint ρ μ φ))))) =
            (((3 * μ ^ 2 - 1) / (4 * Real.pi * ρ)) *
              (6 + 36 * ρ ^ 2 * (3 * μ ^ 2 - 1) +
               ρ ^ 4 * ((405 / 2 : ℝ) * μ ^ 4 - 45 * μ ^ 2 + 117 / 2) +
               72 * c₃₃ ^ 2 * ρ ^ 2 * (1 - μ ^ 2))) * 1 +
            0 * Real.cos φ + 0 * Real.sin φ +
            0 * Real.cos φ ^ 2 + 0 * Real.sin φ ^ 2 + 0 * (Real.cos φ * Real.sin φ) +
            (((3 * μ ^ 2 - 1) / (4 * Real.pi * ρ)) * (36 * c₃₃ * ρ ^ 3 * s ^ 3)) * Real.cos φ ^ 3 +
            0 * Real.sin φ ^ 3 + 0 * (Real.cos φ ^ 2 * Real.sin φ) +
            (((3 * μ ^ 2 - 1) / (4 * Real.pi * ρ)) * (-108 * c₃₃ * ρ ^ 3 * s ^ 3)) * (Real.cos φ * Real.sin φ ^ 2) +
            0 * Real.cos φ ^ 4 + 0 * Real.sin φ ^ 4 + 0 * (Real.cos φ ^ 2 * Real.sin φ ^ 2) +
            0 * (Real.cos φ ^ 3 * Real.sin φ) + 0 * (Real.cos φ * Real.sin φ ^ 3) := fun φ => by
          have hneg : -(ρ ^ 2 * (newtonQuadKernel (sphPoint ρ μ φ) 2 2 * (2 * invQ (H_comb c₃₃ (sphPoint ρ μ φ))))) =
              ρ ^ 2 * newtonQuadKernel (sphPoint ρ μ φ) 2 2 * (-(2 * invQ (H_comb c₃₃ (sphPoint ρ μ φ)))) := by ring
          rw [hneg, m37_newtonQuadKernel_22_sph hρpos hμ φ, hhs]
          have hcs := Real.sin_sq_add_cos_sq φ
          have hxy : (ρ * s * Real.cos φ) ^ 2 + (ρ * s * Real.sin φ) ^ 2 = ρ ^ 2 * (1 - μ ^ 2) := by
            linear_combination ρ ^ 2 * s ^ 2 * hcs + ρ ^ 2 * hsq
          simp only [sphPoint, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
            Matrix.head_cons, Matrix.tail_cons, s]
          rw [hxy]; field_simp [hρne, hpi]; ring
        simp_rw [hpt]; rw [m37_int_trig15_2pi]; field_simp [hρne, hpi]; ring
      rw [intervalIntegral.integral_congr hμ]
      have hrew : (fun μ : ℝ =>
            ((3 * μ ^ 2 - 1) / (2 * ρ)) *
              (6 + 36 * ρ ^ 2 * (3 * μ ^ 2 - 1) +
               ρ ^ 4 * ((405 / 2 : ℝ) * μ ^ 4 - 45 * μ ^ 2 + 117 / 2) +
               72 * c₃₃ ^ 2 * ρ ^ 2 * (1 - μ ^ 2))) =
          fun μ =>
            ((-6 + 36 * ρ ^ 2 - (117 / 2 : ℝ) * ρ ^ 4 - 72 * c₃₃ ^ 2 * ρ ^ 2) / (2 * ρ)) +
            0 * μ +
            ((18 - 216 * ρ ^ 2 + (441 / 2 : ℝ) * ρ ^ 4 + 288 * c₃₃ ^ 2 * ρ ^ 2) / (2 * ρ)) * μ ^ 2 +
            0 * μ ^ 3 +
            ((324 * ρ ^ 2 - (675 / 2 : ℝ) * ρ ^ 4 - 216 * c₃₃ ^ 2 * ρ ^ 2) / (2 * ρ)) * μ ^ 4 +
            0 * μ ^ 5 +
            (((1215 / 2 : ℝ) * ρ ^ 4) / (2 * ρ)) * μ ^ 6 := by
        funext μ; field_simp [hρne]; ring
      rw [hrew, m37_int_poly6_mu]; field_simp [hρne]; ring
    rw [intervalIntegral.integral_congr hρ,
      intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul]
    have hp1 : ∫ ρ in (1 : ℝ)..2, ρ = (2 ^ 2 - 1 ^ 2) / 2 := by
      have h := m37_int_pow_ab 1 2 1
      simp only [pow_one, Nat.cast_one] at h; linarith
    rw [hp1, m37_int_pow_ab 1 2 3]; norm_num; ring
  refine ⟨hsym_tr, hT_comb, ?_, ?_⟩
  · change (-shellInt3D 1 2 (fun y => newtonQuadKernel y 2 2 * (2 * invQ (H_comb 0 y)))) = 6012 / 35 ∧
      0 < -shellInt3D 1 2 (fun y => newtonQuadKernel y 2 2 * (2 * invQ (H_comb 0 y)))
    rw [hT_comb 0]; norm_num
  · change (-shellInt3D 1 2 (fun y => newtonQuadKernel y 2 2 * (2 * invQ (H_comb 3 y)))) = -(612 / 7 : ℝ) ∧
      -shellInt3D 1 2 (fun y => newtonQuadKernel y 2 2 * (2 * invQ (H_comb 3 y))) < 0
    rw [hT_comb 3]; norm_num

/-- **Theorem 105 (`basis_free_quadrupole_ke_reciprocity_and_3d_bridge_trichotomy`, Gate A ↔ Gate B):**
Hardened `GS-1`/`GS-5`/`GS-8` synthesis combining:
- **(a)** Exact pointwise & integrated local-ball `2Q` monopole flux and Galilean-shifted
  quadrupole–kinetic-energy identities `q_{ab}(B_R) = -2 M_{ab}^{KE}(B_R; u - c) + ℬ_{ab}^{quad}(∂B_R; u - c)`
  for EVERY constant shift `c ∈ ℝ³`, verified on an explicit 3D asymmetric divergence-free polynomial
  witness with nonzero canceling shift;
- **(b)** Zero-axisymmetry basis-free directional anisotropy law for EVERY `e ∈ S²`, `O(3)`-invariant
  `HasGrad3D`-certified harmonic exterior quadrupole potential `p_ext^{(ℓ=2)}(x) = -(3/(8π|x|⁵)) xᵀ q x`,
  uniaxial azimuthal Hessian eigenvalue `λ_φ(r, θ) = (9 q₃₃/(16π r⁵))(5 cos²θ - 1)` (exact crossover
  `cos²θ = 1/5`), explicit polynomial stealth boundary-leakage witness (`E_⊥ = 2 E_∥` yet
  `q₃₃ = ℬ₃₃ = -128π/45 ≠ 0`), and universal `ℓ = 1` poloidal flip (`E_∥ = 4 E_⊥ ⇒ q₃₃ = -(28/15) E_tot`)
  for EVERY `C¹` radial profile `h` with `h(R²) = 0`;
- **(c)** Exact bilinear Newtonian shell reciprocity (`K(-y) = K(y)`, `K(x - y) = K(y - x)`) both
  for arbitrary finite sums and for genuine 6D continuous disjoint-shell integrals;
- **(d)** Exact 3D irrotational bridge solid-harmonic trichotomy (Counterexample #8) certified via
  `HasGrad3D` harmonicity and exact 3D `shellInt3D` integrals across zonal `ℓ = 2 + 4`, zonal
  `ℓ = 3, m = 0` (`+24/5`), exterior dipole `ℓ = 1` (`+6/5`), CE #8A sectoral `ℓ = 3, m = 3` (`-48/5`),
  CE #8B sectoral `ℓ = 4, m = 4` (`-768/35`), and an explicit combined sign-flip witness on `B₂ \ B₁`
  (`+6012/35 > 0` at `c₃₃ = 0` vs. `-612/7 < 0` at `c₃₃ = 3`). -/
theorem basis_free_quadrupole_ke_reciprocity_and_3d_bridge_trichotomy :
    -- (a) Monopole & Galilean-shifted quadrupole–KE divergence identities + 3D asymmetric witness
    ((∀ (u0 u1 u2 : ℝ → ℝ → ℝ → ℝ) (A : ℝ → ℝ → ℝ → Mat3) (c : Vec3) (x y z : ℝ),
        let u : ℝ → ℝ → ℝ → Vec3 := fun p q r => ![u0 p q r, u1 p q r, u2 p q r]
        let w : ℝ → ℝ → ℝ → Vec3 := fun p q r => u p q r - c
        let g : ℝ → ℝ → ℝ → Vec3 := fun p q r => A p q r *ᵥ w p q r
        HasGrad3D u0 (A x y z 0 0) (A x y z 0 1) (A x y z 0 2) x y z →
        HasGrad3D u1 (A x y z 1 0) (A x y z 1 1) (A x y z 1 2) x y z →
        HasGrad3D u2 (A x y z 2 0) (A x y z 2 1) (A x y z 2 2) x y z →
        (A x y z).trace = 0 →
        (∃ dA0 dA1 dA2 : ℝ,
          HasDerivAt (fun s => A s y z 0 0) dA0 x ∧
          HasDerivAt (fun s => A x s z 1 0) dA1 y ∧
          HasDerivAt (fun s => A x y s 2 0) dA2 z ∧ dA0 + dA1 + dA2 = 0) →
        (∃ dA0 dA1 dA2 : ℝ,
          HasDerivAt (fun s => A s y z 0 1) dA0 x ∧
          HasDerivAt (fun s => A x s z 1 1) dA1 y ∧
          HasDerivAt (fun s => A x y s 2 1) dA2 z ∧ dA0 + dA1 + dA2 = 0) →
        (∃ dA0 dA1 dA2 : ℝ,
          HasDerivAt (fun s => A s y z 0 2) dA0 x ∧
          HasDerivAt (fun s => A x s z 1 2) dA1 y ∧
          HasDerivAt (fun s => A x y s 2 2) dA2 z ∧ dA0 + dA1 + dA2 = 0) →
        (∃ dg0 dg1 dg2 : ℝ,
          HasDerivAt (fun s => g s y z 0) dg0 x ∧
          HasDerivAt (fun s => g x s z 1) dg1 y ∧
          HasDerivAt (fun s => g x y s 2) dg2 z ∧
          dg0 + dg1 + dg2 = -(2 * invQ (A x y z))) ∧
        (∀ a b : Fin 3,
          let δ : ℝ := if a = b then 1 else 0
          let J : Fin 3 → ℝ → ℝ → ℝ → ℝ := fun k p q r =>
            -quadWeight ![p, q, r] a b * g p q r k +
              ((![p, q, r] : Vec3) b * w p q r a + (![p, q, r] : Vec3) a * w p q r b -
                (2 / 3 : ℝ) * vecDot ![p, q, r] (w p q r) * δ) * w p q r k
          ∃ dJ0 dJ1 dJ2 : ℝ,
            HasDerivAt (fun s => J 0 s y z) dJ0 x ∧
            HasDerivAt (fun s => J 1 x s z) dJ1 y ∧
            HasDerivAt (fun s => J 2 x y s) dJ2 z ∧
            dJ0 + dJ1 + dJ2 =
              quadWeight ![x, y, z] a b * (2 * invQ (A x y z)) +
                2 * (w x y z a * w x y z b - (vecSqNorm (w x y z) / 3) * δ))) ∧
      (let u : Vec3 → Vec3 := fun p => ![p 1 * p 2, p 0 * p 2 + p 2 ^ 2, 0]
       let gradU : Vec3 → Mat3 := fun p =>
         Matrix.of ![![0, p 2, p 1], ![p 2, 0, p 0 + 2 * p 2], ![0, 0, 0]]
       let q2 : Vec3 → ℝ := fun p => 2 * invQ (gradU p)
       (∀ p : Vec3, (gradU p).trace = 0 ∧ q2 p = -2 * p 2 ^ 2) ∧
       (∀ (R : ℝ) (c : Vec3), 0 < R →
         let w : Vec3 → Vec3 := fun p => u p - c
         ballInt3D R q2 = -(8 * Real.pi / 15) * R ^ 5 ∧
         ballInt3D R q2 =
           -sphereInt3D R (fun y => vecDot (gradU y *ᵥ w y) (R⁻¹ • y)) ∧
         quadMomentBall R q2 = (-2 : ℝ) • keTensorBall R w + quadBoundaryFlux R w gradU ∧
         quadMomentBall R q2 2 2 = -(32 * Real.pi / 315) * R ^ 7) ∧
       (let c1 : Vec3 := ![1, 0, 0]
        keTensorBall 1 (fun p => u p - c1) 0 0 - keTensorBall 1 u 0 0 = 8 * Real.pi / 9 ∧
        quadBoundaryFlux 1 (fun p => u p - c1) gradU 0 0 - quadBoundaryFlux 1 u gradU 0 0 =
          16 * Real.pi / 9))) ∧
    -- (b) Zero-axisymmetry directional anisotropy, harmonic exterior quadrupole, λ_φ, stealth & poloidal flip
    ((∀ (e : Vec3) (R : ℝ) (w : Vec3 → Vec3) (gradW : Vec3 → Mat3),
        vecSqNorm e = 1 → 0 < R → Continuous w →
        quadForm e ((-2 : ℝ) • keTensorBall R w + quadBoundaryFlux R w gradW) =
          (4 / 3 : ℝ) * (dirPerpEnergy R e w - 2 * dirParEnergy R e w) +
            quadForm e (quadBoundaryFlux R w gradW)) ∧
      ((∀ (R : Mat3) (q : Mat3) (x : Vec3), Rᵀ * R = 1 →
          extQuadPotential (R * q * Rᵀ) (R *ᵥ x) = extQuadPotential q x) ∧
       (∀ (q : Mat3) (x y z : ℝ),
          qᵀ = q → q.trace = 0 → 0 < x ^ 2 + y ^ 2 + z ^ 2 →
          let p : Vec3 := ![x, y, z]
          let r := Real.sqrt (x ^ 2 + y ^ 2 + z ^ 2)
          let P := quadForm p q
          let v := q *ᵥ p
          let gx : ℝ → ℝ → ℝ → ℝ := fun a b c =>
            -(3 / (8 * Real.pi)) *
              ((2 * (q *ᵥ ![a, b, c]) 0 * Real.sqrt (a ^ 2 + b ^ 2 + c ^ 2) ^ 2 -
                5 * a * quadForm ![a, b, c] q) / Real.sqrt (a ^ 2 + b ^ 2 + c ^ 2) ^ 7)
          let gy : ℝ → ℝ → ℝ → ℝ := fun a b c =>
            -(3 / (8 * Real.pi)) *
              ((2 * (q *ᵥ ![a, b, c]) 1 * Real.sqrt (a ^ 2 + b ^ 2 + c ^ 2) ^ 2 -
                5 * b * quadForm ![a, b, c] q) / Real.sqrt (a ^ 2 + b ^ 2 + c ^ 2) ^ 7)
          let gz : ℝ → ℝ → ℝ → ℝ := fun a b c =>
            -(3 / (8 * Real.pi)) *
              ((2 * (q *ᵥ ![a, b, c]) 2 * Real.sqrt (a ^ 2 + b ^ 2 + c ^ 2) ^ 2 -
                5 * c * quadForm ![a, b, c] q) / Real.sqrt (a ^ 2 + b ^ 2 + c ^ 2) ^ 7)
          let dxx := -(3 / (8 * Real.pi * r ^ 9)) * (2 * q 0 0 * r ^ 4 - 20 * x * v 0 * r ^ 2 - 5 * P * r ^ 2 + 35 * x ^ 2 * P)
          let dyy := -(3 / (8 * Real.pi * r ^ 9)) * (2 * q 1 1 * r ^ 4 - 20 * y * v 1 * r ^ 2 - 5 * P * r ^ 2 + 35 * y ^ 2 * P)
          let dzz := -(3 / (8 * Real.pi * r ^ 9)) * (2 * q 2 2 * r ^ 4 - 20 * z * v 2 * r ^ 2 - 5 * P * r ^ 2 + 35 * z ^ 2 * P)
          HasGrad3D (fun a b c => extQuadPotential q ![a, b, c]) (gx x y z) (gy x y z) (gz x y z) x y z ∧
          HasDerivAt (fun s => gx s y z) dxx x ∧
          HasDerivAt (fun s => gy x s z) dyy y ∧
          HasDerivAt (fun s => gz x y s) dzz z ∧
          dxx + dyy + dzz = 0)) ∧
      (∀ (q33 r θ : ℝ), 0 < r →
        let q : Mat3 := Matrix.diagonal ![-q33 / 2, -q33 / 2, q33]
        let x := r * Real.sin θ
        let z := r * Real.cos θ
        let p : Vec3 := ![x, 0, z]
        let rr := Real.sqrt (x ^ 2 + 0 ^ 2 + z ^ 2)
        let P := quadForm p q
        let v := q *ᵥ p
        let dyy := -(3 / (8 * Real.pi * rr ^ 9)) * (2 * q 1 1 * rr ^ 4 - 20 * 0 * v 1 * rr ^ 2 - 5 * P * rr ^ 2 + 35 * 0 ^ 2 * P)
        dyy = (9 * q33 / (16 * Real.pi * r ^ 5)) * (5 * Real.cos θ ^ 2 - 1) ∧
        (∀ E_perp E_par : ℝ, q33 = (4 / 3 : ℝ) * (E_perp - 2 * E_par) →
          dyy = (3 * (E_perp - 2 * E_par) / (4 * Real.pi * r ^ 5)) * (5 * Real.cos θ ^ 2 - 1)) ∧
        (5 * Real.cos θ ^ 2 - 1 = 0 ↔ Real.cos θ ^ 2 = 1 / 5)) ∧
      (let u : Vec3 → Vec3 := fun p =>
          ![-2 * p 0 * p 2 - 2 * Real.sqrt 6 * p 1,
            -2 * p 1 * p 2 + 2 * Real.sqrt 6 * p 0,
            4 * (p 0 ^ 2 + p 1 ^ 2) + 2 * p 2 ^ 2]
       let gradU : Vec3 → Mat3 := fun p =>
          Matrix.of ![![-2 * p 2, -2 * Real.sqrt 6, -2 * p 0],
                      ![2 * Real.sqrt 6, -2 * p 2, -2 * p 1],
                      ![8 * p 0, 8 * p 1, 4 * p 2]]
       let q2 : Vec3 → ℝ := fun p => 2 * invQ (gradU p)
       let ez : Vec3 := ![0, 0, 1]
       (∀ x y z : ℝ,
         HasGrad3D (fun a b c => u ![a, b, c] 0) (gradU ![x, y, z] 0 0) (gradU ![x, y, z] 0 1) (gradU ![x, y, z] 0 2) x y z ∧
         HasGrad3D (fun a b c => u ![a, b, c] 1) (gradU ![x, y, z] 1 0) (gradU ![x, y, z] 1 1) (gradU ![x, y, z] 1 2) x y z ∧
         HasGrad3D (fun a b c => u ![a, b, c] 2) (gradU ![x, y, z] 2 0) (gradU ![x, y, z] 2 1) (gradU ![x, y, z] 2 2) x y z ∧
         (gradU ![x, y, z]).trace = 0) ∧
       dirPerpEnergy 1 ez u = (688 * Real.pi / 105) ∧
       dirParEnergy 1 ez u = (344 * Real.pi / 105) ∧
       dirPerpEnergy 1 ez u = 2 * dirParEnergy 1 ez u ∧
       quadMomentBall 1 q2 2 2 = -(128 * Real.pi / 45) ∧
       quadBoundaryFlux 1 u gradU 2 2 = -(128 * Real.pi / 45) ∧
       quadMomentBall 1 q2 2 2 ≠ 0) ∧
      (∀ (R : ℝ) (h h' : ℝ → ℝ),
        0 < R → Continuous h' → (∀ s : ℝ, HasDerivAt h (h' s) s) → h (R ^ 2) = 0 →
        let ez : Vec3 := ![0, 0, 1]
        let u_pol : Vec3 → Vec3 := fun p =>
          ![-p 0 * p 2 * h' (vecSqNorm p),
            -p 1 * p 2 * h' (vecSqNorm p),
            h (vecSqNorm p) + (p 0 ^ 2 + p 1 ^ 2) * h' (vecSqNorm p)]
        dirParEnergy R ez u_pol = 4 * dirPerpEnergy R ez u_pol ∧
        (4 / 3 : ℝ) * (dirPerpEnergy R ez u_pol - 2 * dirParEnergy R ez u_pol) =
          -(28 / 15 : ℝ) * (dirPerpEnergy R ez u_pol + dirParEnergy R ez u_pol) ∧
        (∀ (h'' : ℝ → ℝ), (∀ s : ℝ, HasDerivAt h' (h'' s) s) → ∀ x y z : ℝ,
          ∃ d0 d1 d2 : ℝ,
            HasDerivAt (fun s => u_pol ![s, y, z] 0) d0 x ∧
            HasDerivAt (fun s => u_pol ![x, s, z] 1) d1 y ∧
            HasDerivAt (fun s => u_pol ![x, y, s] 2) d2 z ∧
            d0 + d1 + d2 = 0))) ∧
    -- (c) Exact bilinear Newtonian shell reciprocity
    (((∀ y : Vec3, newtonQuadKernel (-y) = newtonQuadKernel y) ∧
      (∀ x y : Vec3, newtonQuadKernel (x - y) = newtonQuadKernel (y - x))) ∧
     (∀ {ι κ : Type*} (sU : Finset ι) (sV : Finset κ)
         (x : ι → Vec3) (y : κ → Vec3) (qU : ι → ℝ) (qV : κ → ℝ) (a b : Fin 3),
         (∑ i ∈ sU, qU i * (∑ j ∈ sV, newtonQuadKernel (x i - y j) a b * qV j)) =
         (∑ j ∈ sV, qV j * (∑ i ∈ sU, newtonQuadKernel (y j - x i) a b * qU i))) ∧
     (∀ (r1a r1b r2a r2b : ℝ) (qU qV : Vec3 → ℝ) (a b : Fin 3),
         0 < r1a → r1a ≤ r1b → r1b < r2a → r2a ≤ r2b → Continuous qU → Continuous qV →
         shellInt3D r1a r1b (fun x => qU x * shellInt3D r2a r2b (fun y => newtonQuadKernel (x - y) a b * qV y)) =
         shellInt3D r2a r2b (fun y => qV y * shellInt3D r1a r1b (fun x => newtonQuadKernel (y - x) a b * qU x)))) ∧
    -- (d) Exact 3D irrotational bridge solid-harmonic trichotomy (Counterexample #8)
    ((∀ (a₂ a₄ r_a r_b : ℝ), 0 < r_a → r_a < r_b →
        (∀ x y z : ℝ,
          HasGrad3D (bridgeZonal24Phi a₂ a₄) (bridgeZonal24Grad a₂ a₄ x y z 0)
            (bridgeZonal24Grad a₂ a₄ x y z 1) (bridgeZonal24Grad a₂ a₄ x y z 2) x y z ∧
          HasGrad3D (fun a b c => bridgeZonal24Grad a₂ a₄ a b c 0)
            (bridgeZonal24Hess a₂ a₄ ![x, y, z] 0 0) (bridgeZonal24Hess a₂ a₄ ![x, y, z] 0 1)
            (bridgeZonal24Hess a₂ a₄ ![x, y, z] 0 2) x y z ∧
          HasGrad3D (fun a b c => bridgeZonal24Grad a₂ a₄ a b c 1)
            (bridgeZonal24Hess a₂ a₄ ![x, y, z] 1 0) (bridgeZonal24Hess a₂ a₄ ![x, y, z] 1 1)
            (bridgeZonal24Hess a₂ a₄ ![x, y, z] 1 2) x y z ∧
          HasGrad3D (fun a b c => bridgeZonal24Grad a₂ a₄ a b c 2)
            (bridgeZonal24Hess a₂ a₄ ![x, y, z] 2 0) (bridgeZonal24Hess a₂ a₄ ![x, y, z] 2 1)
            (bridgeZonal24Hess a₂ a₄ ![x, y, z] 2 2) x y z ∧
          (bridgeZonal24Hess a₂ a₄ ![x, y, z])ᵀ = bridgeZonal24Hess a₂ a₄ ![x, y, z] ∧
          (bridgeZonal24Hess a₂ a₄ ![x, y, z]).trace = 0) ∧
        -shellInt3D r_a r_b (fun y => newtonQuadKernel y 2 2 * (2 * invQ (bridgeZonal24Hess a₂ a₄ y))) =
          (72 / 5 : ℝ) * a₂ * a₄ * (r_b ^ 2 - r_a ^ 2) + (60 / 7 : ℝ) * a₄ ^ 2 * (r_b ^ 4 - r_a ^ 4)) ∧
      (∀ (a₃ r_a r_b : ℝ), 0 < r_a → r_a < r_b →
        (∀ x y z : ℝ,
          HasGrad3D (bridgeZonal30Phi a₃) (bridgeZonal30Grad a₃ x y z 0)
            (bridgeZonal30Grad a₃ x y z 1) (bridgeZonal30Grad a₃ x y z 2) x y z ∧
          HasGrad3D (fun a b c => bridgeZonal30Grad a₃ a b c 0)
            (bridgeZonal30Hess a₃ ![x, y, z] 0 0) (bridgeZonal30Hess a₃ ![x, y, z] 0 1)
            (bridgeZonal30Hess a₃ ![x, y, z] 0 2) x y z ∧
          HasGrad3D (fun a b c => bridgeZonal30Grad a₃ a b c 1)
            (bridgeZonal30Hess a₃ ![x, y, z] 1 0) (bridgeZonal30Hess a₃ ![x, y, z] 1 1)
            (bridgeZonal30Hess a₃ ![x, y, z] 1 2) x y z ∧
          HasGrad3D (fun a b c => bridgeZonal30Grad a₃ a b c 2)
            (bridgeZonal30Hess a₃ ![x, y, z] 2 0) (bridgeZonal30Hess a₃ ![x, y, z] 2 1)
            (bridgeZonal30Hess a₃ ![x, y, z] 2 2) x y z ∧
          (bridgeZonal30Hess a₃ ![x, y, z])ᵀ = bridgeZonal30Hess a₃ ![x, y, z] ∧
          (bridgeZonal30Hess a₃ ![x, y, z]).trace = 0) ∧
        -shellInt3D r_a r_b (fun y => newtonQuadKernel y 2 2 * (2 * invQ (bridgeZonal30Hess a₃ y))) =
          (24 / 5 : ℝ) * a₃ ^ 2 * (r_b ^ 2 - r_a ^ 2)) ∧
      (∀ (b₁ r_a r_b : ℝ), 0 < r_a → r_a < r_b →
        (∀ x y z : ℝ, 0 < x ^ 2 + y ^ 2 + z ^ 2 →
          HasGrad3D (bridgeDipole10Phi b₁) (bridgeDipole10Grad b₁ x y z 0)
            (bridgeDipole10Grad b₁ x y z 1) (bridgeDipole10Grad b₁ x y z 2) x y z ∧
          HasGrad3D (fun a b c => bridgeDipole10Grad b₁ a b c 0)
            (bridgeDipole10Hess b₁ ![x, y, z] 0 0) (bridgeDipole10Hess b₁ ![x, y, z] 0 1)
            (bridgeDipole10Hess b₁ ![x, y, z] 0 2) x y z ∧
          HasGrad3D (fun a b c => bridgeDipole10Grad b₁ a b c 1)
            (bridgeDipole10Hess b₁ ![x, y, z] 1 0) (bridgeDipole10Hess b₁ ![x, y, z] 1 1)
            (bridgeDipole10Hess b₁ ![x, y, z] 1 2) x y z ∧
          HasGrad3D (fun a b c => bridgeDipole10Grad b₁ a b c 2)
            (bridgeDipole10Hess b₁ ![x, y, z] 2 0) (bridgeDipole10Hess b₁ ![x, y, z] 2 1)
            (bridgeDipole10Hess b₁ ![x, y, z] 2 2) x y z ∧
          (bridgeDipole10Hess b₁ ![x, y, z])ᵀ = bridgeDipole10Hess b₁ ![x, y, z] ∧
          (bridgeDipole10Hess b₁ ![x, y, z]).trace = 0) ∧
        -shellInt3D r_a r_b (fun y => newtonQuadKernel y 2 2 * (2 * invQ (bridgeDipole10Hess b₁ y))) =
          (6 / 5 : ℝ) * b₁ ^ 2 * (r_a⁻¹ ^ 8 - r_b⁻¹ ^ 8)) ∧
      (∀ (c₃₃ r_a r_b : ℝ), 0 < r_a → r_a < r_b →
        (∀ x y z : ℝ,
          HasGrad3D (bridgeSectoral33Phi c₃₃) (bridgeSectoral33Grad c₃₃ x y z 0)
            (bridgeSectoral33Grad c₃₃ x y z 1) (bridgeSectoral33Grad c₃₃ x y z 2) x y z ∧
          HasGrad3D (fun a b c => bridgeSectoral33Grad c₃₃ a b c 0)
            (bridgeSectoral33Hess c₃₃ ![x, y, z] 0 0) (bridgeSectoral33Hess c₃₃ ![x, y, z] 0 1)
            (bridgeSectoral33Hess c₃₃ ![x, y, z] 0 2) x y z ∧
          HasGrad3D (fun a b c => bridgeSectoral33Grad c₃₃ a b c 1)
            (bridgeSectoral33Hess c₃₃ ![x, y, z] 1 0) (bridgeSectoral33Hess c₃₃ ![x, y, z] 1 1)
            (bridgeSectoral33Hess c₃₃ ![x, y, z] 1 2) x y z ∧
          HasGrad3D (fun a b c => bridgeSectoral33Grad c₃₃ a b c 2)
            (bridgeSectoral33Hess c₃₃ ![x, y, z] 2 0) (bridgeSectoral33Hess c₃₃ ![x, y, z] 2 1)
            (bridgeSectoral33Hess c₃₃ ![x, y, z] 2 2) x y z ∧
          (bridgeSectoral33Hess c₃₃ ![x, y, z])ᵀ = bridgeSectoral33Hess c₃₃ ![x, y, z] ∧
          (bridgeSectoral33Hess c₃₃ ![x, y, z]).trace = 0) ∧
        -shellInt3D r_a r_b (fun y => newtonQuadKernel y 2 2 * (2 * invQ (bridgeSectoral33Hess c₃₃ y))) =
          -(48 / 5 : ℝ) * c₃₃ ^ 2 * (r_b ^ 2 - r_a ^ 2)) ∧
      (∀ (c₄₄ r_a r_b : ℝ), 0 < r_a → r_a < r_b →
        (∀ x y z : ℝ,
          HasGrad3D (bridgeSectoral44Phi c₄₄) (bridgeSectoral44Grad c₄₄ x y z 0)
            (bridgeSectoral44Grad c₄₄ x y z 1) (bridgeSectoral44Grad c₄₄ x y z 2) x y z ∧
          HasGrad3D (fun a b c => bridgeSectoral44Grad c₄₄ a b c 0)
            (bridgeSectoral44Hess c₄₄ ![x, y, z] 0 0) (bridgeSectoral44Hess c₄₄ ![x, y, z] 0 1)
            (bridgeSectoral44Hess c₄₄ ![x, y, z] 0 2) x y z ∧
          HasGrad3D (fun a b c => bridgeSectoral44Grad c₄₄ a b c 1)
            (bridgeSectoral44Hess c₄₄ ![x, y, z] 1 0) (bridgeSectoral44Hess c₄₄ ![x, y, z] 1 1)
            (bridgeSectoral44Hess c₄₄ ![x, y, z] 1 2) x y z ∧
          HasGrad3D (fun a b c => bridgeSectoral44Grad c₄₄ a b c 2)
            (bridgeSectoral44Hess c₄₄ ![x, y, z] 2 0) (bridgeSectoral44Hess c₄₄ ![x, y, z] 2 1)
            (bridgeSectoral44Hess c₄₄ ![x, y, z] 2 2) x y z ∧
          (bridgeSectoral44Hess c₄₄ ![x, y, z])ᵀ = bridgeSectoral44Hess c₄₄ ![x, y, z] ∧
          (bridgeSectoral44Hess c₄₄ ![x, y, z]).trace = 0) ∧
        -shellInt3D r_a r_b (fun y => newtonQuadKernel y 2 2 * (2 * invQ (bridgeSectoral44Hess c₄₄ y))) =
          -(768 / 35 : ℝ) * c₄₄ ^ 2 * (r_b ^ 4 - r_a ^ 4)) ∧
      ((∀ c₃₃ : ℝ, ∀ p : Vec3, (bridgeCombinedHess c₃₃ p)ᵀ = bridgeCombinedHess c₃₃ p ∧ (bridgeCombinedHess c₃₃ p).trace = 0) ∧
       (∀ c₃₃ : ℝ,
         -shellInt3D 1 2 (fun y => newtonQuadKernel y 2 2 * (2 * invQ (bridgeCombinedHess c₃₃ y))) =
           (6012 / 35 : ℝ) - (144 / 5 : ℝ) * c₃₃ ^ 2) ∧
       (-shellInt3D 1 2 (fun y => newtonQuadKernel y 2 2 * (2 * invQ (bridgeCombinedHess 0 y))) = (6012 / 35 : ℝ) ∧
        0 < -shellInt3D 1 2 (fun y => newtonQuadKernel y 2 2 * (2 * invQ (bridgeCombinedHess 0 y)))) ∧
       (-shellInt3D 1 2 (fun y => newtonQuadKernel y 2 2 * (2 * invQ (bridgeCombinedHess 3 y))) = -(612 / 7 : ℝ) ∧
        -shellInt3D 1 2 (fun y => newtonQuadKernel y 2 2 * (2 * invQ (bridgeCombinedHess 3 y))) < 0))) :=
  ⟨thm105_part_a,
    ⟨thm105_part_b1, ⟨thm105_part_b2a, thm105_part_b2b⟩, thm105_part_b3, thm105_part_b4, thm105_part_b5⟩,
    thm105_part_c,
    ⟨thm105_part_d1, thm105_part_d2, thm105_part_d3, thm105_part_d4, thm105_part_d5, thm105_part_d6⟩⟩

end

end F02NavierStokes.GalileanTripleCrossingAndBridgeBarriers
