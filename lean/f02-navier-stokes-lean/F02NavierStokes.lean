import LinkedTower.S13
import LinkedTower.NativeS13
import LinkedTower.Spinor
import LinkedTower.Hopf
import LinkedTower.Tower
import LinkedTower.Links
import LinkedTower.PolarArea
import F02NavierStokes.LinearAlgebra3D
import F02NavierStokes.OrderedTransportPolar
import F02NavierStokes.PhysicalCarrierS13
import F02NavierStokes.RawConcentrationAndEnvelope
import F02NavierStokes.SignedShellAndEquivalence
import F02NavierStokes.CompensatedHistoryAndInverse
import F02NavierStokes.ABCCeiling
import F02NavierStokes.PlanarCeiling
import F02NavierStokes.HopfEquivariantS3
import F02NavierStokes.SphereInversionBounds
import F02NavierStokes.HopfBundleLiftAndStability
import F02NavierStokes.HopfBundleModifiedPDE
import F02NavierStokes.UnmodifiedNSClosures
import F02NavierStokes.QuaternionicS4And4DPDE
import F02NavierStokes.SphereEversionAndTransport
import F02NavierStokes.S13S8HopfTower
import F02NavierStokes.ThreeBodyRelationalBridge
import F02NavierStokes.SyzygyS7ToS15EversionNS
import F02NavierStokes.Targets1And2AnalyticalBridge
import F02NavierStokes.AnisotropicLerayAndFlatObstructions
import F02NavierStokes.CrossHelicalTriadsAndBreakdownFrontier
import F02NavierStokes.OptionB_DyadicBlowupAndLerayObstruction
import F02NavierStokes.MixedHelicityChainingAndConeCollapse
import F02NavierStokes.SoftBackscatterHolonomyAndIcosahedralCeiling
import F02NavierStokes.GlobalSectionObstructionsAndChartSafeFixes
import F02NavierStokes.ContinuumLambQuadrupoleAndScaleCriticalDepletion
import F02NavierStokes.PressureHessianVieillefosseAndSelfDecompression
import F02NavierStokes.DynamicalAspectRatioJetsAndFilaments
import F02NavierStokes.ClayFourEscapeHatchesAndPiolaIdentity
import F02NavierStokes.NearAxisRadialPecletAndTwoScaleVise
import F02NavierStokes.AxisymmetricCapacitySheddingAndOutflowBarriers
import F02NavierStokes.UniversalRadialWeightSwirlAndOutflowObstructions
import F02NavierStokes.ThreeDReconnectionFocusingAndQuenchingBarriers
import F02NavierStokes.ChartSafeLocalBarriersAndGlobalSectionAudit
import F02NavierStokes.NestedBallTidalCouplingAndCKNBarriers
import F02NavierStokes.TwoShellRelayAndCoShrinkingBarriers
import F02NavierStokes.GalileanTripleCrossingAndBridgeBarriers
import F02NavierStokes.MultiGenVirialStealthAndAxisymBarriers
import F02NavierStokes.InviscidVirialTriaxialAndReboundBarriers
import F02NavierStokes.UnforcedCascadeBernsteinAndLambCorridor
import F02NavierStokes.WaitTimeHeatDeathAndAdjointCorridor
import F02NavierStokes.ParentSkirtParetoAndRelativeDSSBarriers
import F02NavierStokes.WholeSpaceLerayRPOAndNonPeriodicCascadeBarriers
import F02NavierStokes.WholeSpaceESSLerayTurnoverAndNeedleBarriers
import F02NavierStokes.WeakL3ExcessEnergyAndRadiationBarriers
import F02NavierStokes.EverpresentWitnessSumOfSquares
import F02NavierStokes.GerbePlebanskiOctonionBridge
import F02NavierStokes.ChartLocalTypeIICascadeAndMultiGenPackingBarriers
import F02NavierStokes.TowerNavierStokesHolonomyBridge
import F02NavierStokes.ContinuumReturnAndLinkedTrajectories

/-!
# F02 Navier–Stokes Lean 4 Formalization

Root entry point aggregating all fifty Navier–Stokes Lean modules (forty-nine
domain modules plus this root bridge) and their direct integration with Paul Cooper's
existing `LinkedTower` Lean 4 library (`LinkedTower.S13`, `LinkedTower.NativeS13`,
`LinkedTower.Spinor`, `LinkedTower.Hopf`, `LinkedTower.Tower`, `LinkedTower.Links`,
`LinkedTower.PolarArea`).

## Module Map
- `F02NavierStokes.LinearAlgebra3D`: 3×3 Cholesky decomposition, Loewner order,
  noncommuting PSD trace inequalities, sharp traceless bound `√(2/3)`, inverse
  Loewner lower bound, and overlap recovery via `LinkedTower.Links`.
- `F02NavierStokes.OrderedTransportPolar`: ordered drift cancellation
  (`prop:martingale`), two-copy signed norm, polar Sylvester/spin-strain laws
  (`prop:ordered-polar`, `eq:polar-spin-strain`), log-stretch trace & pathwise
  Cauchy–Schwarz (`eq:scv-logstretch`, `eq:scv-path-logstretch`), forced laws.
- `F02NavierStokes.PhysicalCarrierS13`: full signed-`ψ` 7-complex-mode `S¹³`
  carrier (`prop:carrier-inverse`), `U(7)` transition matrix via
  `LinkedTower.Spinor.frame`, mode-connection covariance/cocycle, concrete
  `LinkedTower.S13.Frame` instantiation, mixed Itô sphere law (`prop:mixed-ito`),
  ESM3 stereographic involution, single-path magnitude (`eq:sp-magnitude`).
- `F02NavierStokes.RawConcentrationAndEnvelope`: raw concentration & Markov anchor
  tail (`thm:scv-raw`), Nash ODE comparison & source kernel (`lem:source-kernel`),
  sharp stretching envelope (`Section 4.2`), coercivity witness, fractional
  subadditivity (`R3`).
- `F02NavierStokes.SignedShellAndEquivalence`: signed-shell-to-peak bound
  (`prop:signed-shell`), exact improper integral `∫₀ᵀ s^(-3/4) ds = 4 T^(1/4)`
  and peak-to-shell equivalence (`thm:joint-shell-peak-equivalence`), conditional
  global continuation under the explicit open hypothesis `SignedShellTarget`
  (`eq:scv-shell-target`), weighted covariance & cone-ratio bounds
  (`prop:fs-weighted-covariance`), primitive product bookkeeping.
- `F02NavierStokes.CompensatedHistoryAndInverse`: cap compensation & Glaeser
  `C²` cutoff bound (`prop:rev-comp`), arbitrary-depth martingale-tree `U2`–`U4`
  identities, noncommuting 9-product `U5` trace expansion & `k(-log k) ≤ e⁻¹`,
  matrix inverse jets & repeated-eigenvalue contact operator (`CP3`–`CP6`, `U8`–`U9`),
  ESM3 both-outcome, `UP17`, and Schur complement certificates.
- `F02NavierStokes.ABCCeiling`: exact unforced 3D periodic ABC Navier–Stokes
  verification (`HasDerivAt`), exact `[0,2π]³` torus averages `mean(F) = 3` and
  `mean(F²) = 12`, pointwise/energy/work ceilings (`prop:rev-abc`), and heat-shear
  nonconstant-gradient counterexample.
- `F02NavierStokes.PlanarCeiling`: planar multiplier invariance `H e₃ = e₃` and
  exact pointwise/energy/work ceilings (`eq:rev-planar`).
- `F02NavierStokes.HopfEquivariantS3`: right-circle Hopf symmetry via
  `LinkedTower.Hopf` & `LinkedTower.Tower`, transverse assembly `C_F = 16 π^(3/2)`
  (`lem:hopf-transverse`), arbitrary-amplitude enstrophy ODE ceiling `160 π³`
  (`thm:hopf-concentration`), cubic-Riccati restart bound, Mittag-Leffler `E_{1/4}`
  summability & elementary bound (`eq:hopf-peak-elementary`), curl-eigenfield
  decay (`prop:ha-eigenfield`), and derivative-barrier Riccati ODE comparison &
  regime classification (`AUTHOR-REVIEW.md`).
- `F02NavierStokes.SphereInversionBounds`: sphere-inversion upper/lower-bound
  calculus (`SI1`–`SI25`, `RS1`–`RS3`, `UP1`–`UP8`, `EI5`–`EI23`, `IR1`–`IR15`),
  exact involutions, reciprocal Jacobian & boundary blowup, signed-vs-unsigned
  invariance separation, and conditional barrier equivalence.
- `F02NavierStokes.HopfBundleLiftAndStability`: replacing the `S²` Bloch /
  vorticity-direction sphere with the Hopf fiber bundle `S¹ → S³ → S²`
  (`SG2`–`SG4c`, `L2`), quaternionic `S³ → S⁷ → S⁴` canonical `Sp(1)` connection
  & gauge law (`HL9`–`HL13`), nonsymmetric Hopf-fiber fourth-moment variance split
  & defect energy (`NF4a`, `NF16`), and non-Hopf-symmetric round-`S³` Bernoulli
  stability theorem (`NH8`–`NH14`).
- `F02NavierStokes.HopfBundleModifiedPDE`: exact quaternionic `S³ = Sp(1)`
  Hopf-bundle geometry & differential operators (`Ric = 2 I`, `div(curl u) = 0`,
  Bochner–Weitzenböck `Δ_H = -Δ_∇ + 2 I`, curved Lamb identity, exact
  Hopf-Beltrami global solutions), nonsymmetric Hopf-fiber production &
  conditional closure (`NF7`–`NF10`, `NF18`–`NF20`), purely vertical fiber
  hyperviscosity scaling obstruction (`α(s) = 2 + 1/(2s-1) > 2`), and two
  unconditional arbitrary-amplitude global closures for non-Hopf-symmetric
  modified Hopf-bundle PDEs on round `S³` (quasilinear Hopf-coupled 2nd-order NS
  and full nonlinear biharmonic Hodge-Laplacian NS).
- `F02NavierStokes.UnmodifiedNSClosures`: all certified global and finite-horizon
  closures for unmodified 2nd-order full nonlinear unforced periodic 3D
  Navier–Stokes (`μ = 0`, full `∇_u u`, no Hopf symmetry) outside the
  Hopf-equivariant / `δ < 1` / `J_Y(T)` regimes: kinetic/enstrophy critical
  product `β < 1` (`CP0`–`CP12`), large-`A₃` (`q₀ > 1`) energy-entry closure
  (`SC1`–`SC15`), linear `A₄` propagation & signed-shell barriers (`IB1`–`IB15`,
  `DERIVATION_CAUSAL_EXTENSION`), conditional periodic direction coherence &
  signed-production Gronwall (`C1`–`C5`, `H1`–`H7`, `I1`), and exact linked
  covariance cancellation & polar-distortion ratio (`VC1`–`VC13`).
- `F02NavierStokes.QuaternionicS4And4DPDE`: chart-safe, basis-free verification
  of both 4D proposals (zero global sections, zero flat-`S⁴` shortcuts) —
  basis-free & `O(3)`-invariant `1/√6 ≤ λ_max(T) ≤ √(2/3)` log-stretch floor,
  full two-chart `S⁷ → S⁴` tetrad atlas (`U_N, U_S` + `g_NS ∈ Sp(1)` + pole
  regularity at `w = 0`), `S⁷ → S⁴` horizontal underdetermination `HL14`,
  coupled non-stretching closure, intrinsic 4D Hodge star `★₄` with full
  `SO(4) = (Sp(1)_L × Sp(1)_R)/{±1}` overlap invariance, curved `S⁴`
  Weitzenböck gaps (`Ric = 3 I`, `Δ_H^{(2)} = -Δ_∇ + 4 I`), curved-`S⁴`
  2nd-order threshold & linear-`F_H` obstruction, and curved-`S⁴` biharmonic
  global exponential decay closure (`-8 ν t`).
- `F02NavierStokes.SphereEversionAndTransport`: complete chart-safe sphere
  eversion & moving-manifold transport suite (`eq:s3-inside-out`,
  `eq:s3-inside-out-base`, `eq:s3-inside-out-connection`,
  `eq:hopf-moving-derivative`, `CHECK_TRANSFORMS.py` `eversion_geometry` /
  `eversion_spin_decoder`, `EV2` uniform `S²` eversion spectral gap & linear
  collapse failure control, and `EV3` archived `S³` conjugation turn + exact
  axis–Hopf cross-product flip).
- `F02NavierStokes.S13S8HopfTower`: proper-domain `M = S¹³ \ S⁸ ≅ S⁴ × B⁹`
  pullback & excluded `S⁸` boundary conditioning (`LinkedTower.NativeS13`),
  octonionic Cayley–Dickson `S¹⁵ → S⁸` two-chart atlas & non-associative
  `SO(8)` frame-overlap invariance (`R_newᵀ u_new = R_oldᵀ u_old`), three-level
  Hopf inclusion ladder (`h₁, h₂, h₃`), Plücker identity, prepared Bloch
  isometry `J₂ᵀ J₂ = I₃`, `GHZ` global-phase non-descent on `S⁸`, three-chart
  `N/S/W` signed `SU(2)` overlap cocycle & central-sign `S²` blindness, and
  dual `S¹³ \ S⁸` boundary coupling to the F02 Navier–Stokes physical carrier.
- `F02NavierStokes.ThreeBodyRelationalBridge`: full 5-clause formalization of
  Paul Cooper's `Theorem 3BP-1` (Cayley–Menger pillow & `Theorem R1`
  non-separability, Hopf shape sphere `S³ → S²_Shape` & twistor curvature
  seesaw `-2 sin²θ - 2 cos²θ = -2`, Levi-Civita spinor double-cover
  `Z(θ + 2π) = -Z(θ)` smooth fold continuation with zero bounce-back, fold
  throat radius `r_{g_F}(0) = 1`, exact 6D Sundman barrier `I ≥ |C|²/(2T)`,
  and three-channel Jacobi cocycle / `K₄` pentagon coherence).
- `F02NavierStokes.SyzygyS7ToS15EversionNS`: exact lift of the `a = 0` syzygy
  fold in `S⁷ → S⁴` into octonionic `S⁷ ↪ S¹⁵ → S⁸` sphere eversions
  (`I_θ^𝕆`, `F_θ^𝕆`, `Z^𝕆(e, θ)`), two-chart `N/S` `SO(8)` atlas & South-Pole
  fiber sign flip, `HasDerivAt`-certified `S⁶` syzygy fold rank drop (`8 → 2`)
  & `S¹⁵` bundle metric restoration (`g_F^𝕆 = h_8 + |A_F^𝕆|²`), 16D moving-
  manifold normal orthogonality (`V_t ⊥ T M_t`), `COR-11` isometric-transport
  invariance & supercritical 2nd-order wall, and `S¹³ ↪ S¹⁵ → S⁸` F02
  completion equivalence + exact `S¹⁵ → S⁸` topological gap.
- `F02NavierStokes.Targets1And2AnalyticalBridge`: analytical attack on Target 1
  (`SignedShellTarget` / excluded-`S⁸` margin: optimal `λ = 3` causal prefix,
  exact `q > 4` dual-integrability & causal Volterra contraction, sharp `L²_t`
  pulse blowup `4 A δ^(-1/4)`, NS parabolic scaling hierarchy, primitive
  non-circularity, averaged first-hit occupation) and Target 2 (universal
  entry-or-blowup dichotomy at `τ_ent = U₀²/(ν E_bar)` with eternal coherence
  decay `K(t) → 0`, bad-set duration cap `≤ τ_ent/2`, unified `L⁴_t Ḣ¹_x`
  closure of BOTH `NF19–NF20` and `C5`, and compact-curl instantaneous scaling
  obstruction).
- `F02NavierStokes.AnisotropicLerayAndFlatObstructions`: anisotropic covariance
  ellipsoid bounds, helical Leray projector and Beltrami annihilation, two-wave
  helical pressure/residual, flat Biot–Savart stretching & `COR06` refutation.
- `F02NavierStokes.CrossHelicalTriadsAndBreakdownFrontier`: Waleffe triad
  energy/helicity/enstrophy identities, Lamb recombination, Green-square
  obstruction, NRS Bernoulli barrier, heterochiral instability dichotomy, and
  three-wave Leray nonclosure.
- `F02NavierStokes.OptionB_DyadicBlowupAndLerayObstruction`: Option B finite-time
  blowup frontier — exact telescoping dyadic energy balance, superlinear Riccati
  blowup bound, Cheskidov bilinear Lyapunov absorption (`α > 3θ`), exact Tao
  delayed-pump sharp phase transition at `η_crit = 1/2`, axisymmetric cylindrical
  swirl-shear cancellation & traceless strain arrest, basis-free 3D Waleffe
  Leray ceilings (`≤ 1/2` octave, `175/382` homochiral, `15/22` weak), AND the
  adversarial mixed-helicity zero-backscatter escape (`η_fwd = 1`).
- `F02NavierStokes.MixedHelicityChainingAndConeCollapse`: Theorems 14–18
  stress-testing Theorem 13's multi-stage chaining — equal-shell forced 100%
  linear output & universal `sin² θ` ceiling (`ℂ³ × ℂ³`), unequal-shell
  zero-backscatter impossibility (Equal-Shell Lock), `N`-wave latitude-circle
  Toroidal/Poloidal zero-backscatter & Conical Needle Collapse trade-off
  (`64 c₀² R⁶ r² (1 - r²)²`), reflection characterization of zero backscatter,
  and the projective dual-circle 4-wave Stage-2 `50/50` lock.
- `F02NavierStokes.SoftBackscatterHolonomyAndIcosahedralCeiling`: Theorems 19–30
  from the shaft-oscillation, soft-backscatter, wide-angle multi-wave,
  Zero-Global-Section 3-shield, and single-hop octave / spatial-focusing audit —
  equal-shell `ℂ³ × ℂ³` Stokes helicity-suppression ceiling & real shaft-wiggle
  law, unequal-shell Real Linear Polarization Dominance & unconditional
  Quantitative Theorem 15 Stability Law (sharp constant `16`), obtuse triangle
  holonomy & disphenoid classification + repaired unit-norm isotropic 4-wave
  tetrahedron uniqueness, Triaxial Tetrahedral Vortex two-stage wide-angle
  escape (66-pair Stage-2→3 sub-shell cancellation, `1/6 < 2/9` widening,
  `1153/693`), the exact `ℚ(√5)` Icosahedral Spin-2 Spectral Ceiling
  (`η_oct ≤ (5+√5)/10`), two-chart `U_N/U_S` Hopf & `O(3)`-invariant `S⁴`
  Zero-Global-Section Triaxial Atlas, exact `5 : 1` intrinsic periodic
  pressure-to-solenoidal ratio & Shield 1 zero-multipole Bessel–Laguerre cloak,
  Shield 2 `Δφ = π/2` quadrature cubic back-reaction cancellation & Shield 3 `ℤ₃`
  cyclic tetrahedral nutation, the tetrahedral sub-octave first-hop gap
  (`|k_i ± k_j|² ≤ 8 < 12`) & two-hop compound barrier (`η₁ * η₂ < 1/2`),
  the Universal Equal-Shell Sub-Octave Theorem & Exact Pyritohedral Golden-Ratio
  `1 : φ²` Pressure Identity, the Universal Balanced-Weight RMS-Wavenumber
  Sub-Octave Parallelogram Deficit & 4-Class Helical Manley–Rowe Caps, and the
  3D Quadratic Spatial-Contraction `L³` Wall proving Shield 1's own radial
  threshold strictly exceeds Theorem 23's `(5 + √5)/10` ceiling.
- `F02NavierStokes.GlobalSectionObstructionsAndChartSafeFixes`: Theorems 31–36
  auditing and fixing all three hidden global sections — (Fix #1) `k = 0` Leray
  minimax discontinuity floor `2/3`, two-chart stereographic `S² = ℂP¹` atlas
  `(U_N, U_S)` with exact Module 11 `hopfLiftN`/`hopfLiftS` bridge, `O(∓2)`
  helical and spin-2 `O(+4)` Stokes overlap cocycles, Berry curvature `K = +1`,
  and exact Chern integrals `2, 4`; (Fix #2) general 3-jet Serrin local harmonic
  finite-time blowup witnesses & compact-`S³` Bochner–Green annihilation
  (`λ_k = k(k+2)`), Brandolese–Meyer `O(|x|⁻³)` quadrupole 5-design averages,
  unconditional conical needle floor `‖Q‖_F² ≥ ((1-3r²)²/6) E²`, exact
  pure-rational Tetrahedron (`5/9` / `4 E_hi`) and `ℚ(√5)` Icosahedral
  Two-Sided Spin-2 Vises, and the exact stereographic `ℝ³ → S³ \ {N}` conformal
  Yamabe shift `3/4` separating `G_Y` (`∫ = 4/3`) from zero-mean intrinsic
  `G_0` (`∫ = 0`); (Fix #3) winding-`+1` vs. winding-`0` dichotomy on `U_N`,
  complete `N = 3` complex zero-backscatter rigidity forcing a pole defect,
  chart-regular (`m = 0`) `N = 3` sharp `2/3` ceiling, `N = 4` unconditional
  coherent anti-cancellation (`η_coh ≤ r²/(4-r²) ≤ 1/7` on `r² ≤ 1/2`), and
  continuous `N = ∞` rational ceilings (`< 5/8` globally, `< 1/8` on `[7/10, 1)`).
- `F02NavierStokes.ContinuumLambQuadrupoleAndScaleCriticalDepletion`: Theorems 37–42
  upgrading Modules 20–25 to arbitrary smooth divergence-free continuum fields
  `u ∈ S_σ(ℝ³)` and formally certifying both exact refutations and the surviving
  scale-critical regularity criterion — exact continuum Lamb identities
  `B₊ = (k₂ - k₁) × (a₂ × a₁)`, `B₋ = -(k₁ + k₂) × (a₂* × a₁)`, Complex Lagrange
  identity, chart-regular cone bound & thick-shell witness (Theorem 37); sharp
  universal traceless Frobenius floor `3/2`, measure-theoretic Two-Sided Quadrupole
  Floor (velocity & vorticity) and Velocity–Vorticity Pythagorean Duality (Theorem 38);
  exact `ℓ = 2` CKN boundary pressure-work coupling, `u ↦ -u` inward-pumping parity
  refutation, and `O_h` Schur-lemma zero-quadrupole cloaking with positive-stretching
  `HasDerivAt`-verified curl jet (`627,264 > 0`, Theorem 39); smooth vanishing-core
  winding-`+1` toroidal mirror-pair radial identity & exact `5/7 > 1/2` escape plus
  nonlocal `|k₁| ≪ |k₂|` strain bypass & active flux loophole (Theorem 40); sharp
  anisotropic cone `L⁴` maximization, 8-term `16/5` vorticity-stretching depletion
  assembly & `27/16` Young absorption (Theorem 41); and exact weight-0 Navier–Stokes
  scaling invariance, real-calculus Grönwall enstrophy closure, pointwise trapping
  barrier, and Type-I logarithmic collimation convergence (Theorem 42).
- `F02NavierStokes.PressureHessianVieillefosseAndSelfDecompression`: Theorems 43–47
  formalizing the physical-space velocity-gradient / pressure-Hessian system that
  strictly crosses Tao's 2016 averaged Navier–Stokes barrier — exact `(Q, R, D)`
  algebraic & `HasDerivAt` evolution with Restricted-Euler `Ḋ = 0` cancellation
  (Theorem 43); inviscid Ohkitani–Gibbon second-order vorticity law `ω̈ = -Π ω`,
  magnitude acceleration, and stretching-rate law (Theorem 44); exact 19-square
  Cauchy–Binet traceless strain bound `|3 det S| ≤ (1/√6) ‖S‖_F³`, diagonalizable
  Vieillefosse `Ḋ ≡ 0` first-order degeneracy, `Π̇°`-independent second-order escape
  quadratic form `D̈`, and 3-square diagonalization proving `Π°₂₃` is the unique
  positive escape direction into `D > 0` (Theorem 45); exact divergence representation
  `tr(S Π°) = div(Π u - (Δp) u)`, genuine 3D periodic box integral `∭ tr(S Π°) = 0`,
  and the continuous two-sign spatial redistribution corollary (Theorem 46); and
  `HasDerivAt`-certified axisymmetric swirling-tube zero-cross-term decoupling
  (`tr(A_swirl S_ext) = 0`, `Δp = -6α² + (1/r)∂_r(u_θ²)`) together with the integrable
  `sech/tanh` self-decompression ODE cap `|ω(t)| ≤ √(ω₀² + 8α²/G)` and finite-time
  axial compression flip `t > t_flip ⇒ λ_z(t) < 0` (Theorem 47).
- `F02NavierStokes.DynamicalAspectRatioJetsAndFilaments`: Theorems 48–53
  formalizing the dynamical geometric-aspect-ratio theorems for axisymmetric colliding
  jets (`η`) and thin curved vortex rings / filaments (`ε`): strict positivity &
  monotonicity of the colliding-jet Biot–Savart stretching kernel `f(η)` (Theorem 48),
  exact two-signed global invariant `Φ(η) = η · f(η)^(1/2)` and boundedness with
  peak `η₀` and viscous arrest threshold `η_arrest` (Theorem 49), Euler fourth-order
  jet-core flattening law (Theorem 50), positive curvature Hessian for thin vortex
  rings (Theorem 51), differential stretching pinch attractor and phase boundary
  (Theorem 52), and the zero-gap squeeze comparing DHY scaling against self-decompression
  (Theorem 53).
- `F02NavierStokes.ClayFourEscapeHatchesAndPiolaIdentity`: Theorems 54–62
  formalizing the four Clay Millennium escape-hatch obstructions and the global Piola
  pressure-Hessian identity: Hatch #1 borderline admissible polygon (`area = 1/120`,
  `m < 7/6` ceiling, Theorem 54) and isotropic-core Restricted-Euler strain dominance
  (Theorem 55); Hatch #2 radial-cutoff Biot–Savart constants (`C_E = 1.0295`) and
  external-velocity closure (Theorem 56); Hatch #3 sharp `C¹` convex `Q = 0` ejection
  curve `Φ_Q(σ̂) = max((3/2)σ̂ - 1/√6, 3σ̂³)` with threshold `σ̂_crit = √6/9` and
  eigen-alignment (Theorem 57), `Q = 0` strain–ejection dilemma & viscous decomposition
  (Theorem 58), and axisymmetric wall-corner centrifugal/circulation dissipation
  (Theorem 59); Hatch #4 sharp Betchov–Miller `λ₂⁺` eigenvalue bound (`c_* = 2`) with
  Talenti Grönwall closure (Theorem 60), exact global Piola pressure-Hessian algebraic
  identity `4 J_det + K_om = -(8/3) Q²` (Theorem 61), and explicit periodic 3D
  weighted pressure-Hessian indefiniteness witnesses (`uTri`, `u25d`, `uEps`,
  Theorem 62).
- `F02NavierStokes.NearAxisRadialPecletAndTwoScaleVise`: Theorems 63–68
  formalizing the `H3-NearAxis` radial Peclet barrier & three-way analytical vise
  for free-space axisymmetric 3D Navier–Stokes with swirl: desingularized cylindrical
  incompressibility & 5D Laplacian vorticity (`ω_θ = -r Δ₅ ψ₁`), advective pancake
  (`area = 1/160`, `m < 9/8`) and thin-ring (`area = 1/120`, `m < 7/6`) kinematic
  windows, and single-radius `ω₁`-maximum-principle obstruction `Pe_r ≤ Re_Γ²`
  (`p_max = 0`, Theorem 63); power-law radial drift-diffusion thresholds
  (`Pe_crit,diss = 1`, `Pe_crit = 2`), `HasDerivAt`-certified Liouville–Schrödinger
  reduction `V_eff(r) = ν[3/(4r²) + (Pe(Pe-4)/4) r²/(r₀²+r²)²]` with exact
  `Pe ↔ 4 - Pe` duality & unique minimum at `Pe = 2`, linear Burgers-core mode
  `λ₁ = 2α - 16ν/r₀²`, and level-crossing scale `Pe_× = 8 Λ²` (Theorem 64); exact
  `HasDerivAt`-verified Burgers–Lundgren self-similar swirl PDE solution and
  three-regime trichotomy (`c_R < 1/2` survival, `c_R = 1/2` exact `q = 1` log decay,
  `c_R > 1/2` algebraic axis annihilation `Γ_max ~ τ^(2c_R - 1)` killed by Wei 2016,
  Theorem 65); five-architecture dynamic-rescaling circulation–viscosity obstruction
  `‖Γ̃‖_∞ ≤ Re_Γ · ν_eff,r` & thin-scale viscosity blowup `ν_eff,max = (ν/Γ)(R/δ)^k → ∞`
  (`k ∈ {0, 1, 3/2, 2}`, Theorem 66); exact `z = 0` symmetry-plane velocity-gradient
  eigen-geometry (`S ω = a ω`, `Q = -[(a + b/2)² + (3/4)b²] ≤ 0`, `R = a b (a + b)`)
  and double-edged aspect-ratio vise coupling Hatch #3 `σ̂ < √6/9` against
  `ν_eff,z → +∞` (Theorem 67); and exact FTC 5D biharmonic logarithmic shell integrals
  isolating the open logarithmic window `0 ≤ q < 3/2` (`[0, 1/2]` biharmonic
  log-divergent, `(1/2, 3/2)` bounded yet sub-Wei including Burgers–Lundgren `q = 1`,
  `[3/2, ∞)` Wei-regular, Theorem 68).
- `F02NavierStokes.AxisymmetricCapacitySheddingAndOutflowBarriers`: Theorems 69–75
  formalizing the seven newly proved axisymmetric `H3-NearAxis` PDE frontier
  theorems closing static & single-ring two-radius shedding, exponentially capping
  5D biharmonic log cascades, and isolating the exact `L⁺¹` vs `L⁰` criticality gap:
  exact azimuthal cylindrical dissipation `𝒟_θ = 2πν∬|∇Γ|²/r ≥ 2πν∬Γ²/r³` (sharp
  Hardy constant `1`), half-plane `H¹` identity for `v = √r u_r`, and weighted `Lᵖ`
  `Γ`-evolution coercivity `α(2p-α)/p²` (Theorem 69); exact 5D biharmonic full-`z`
  cancellation (`∫ K_5 ds = 0`), inflow prefactor `1/(6√3)`, non-asymptotic
  Neyman–Pearson bathtub cap `Pe_r ≤ (Re_Γ²/(12√3))[ln_+(R 𝒟_θ/(16πν Γ₀²)) + 1]`,
  and exponential time-integrated active-shell cap `∫ e^(2 N_eff)/R ≤ 8e² E₀/(ν Γ₀²)`
  (Theorem 70); exact radial logarithmic Dirichlet capacity and aspect-ratio-free
  Kelvin–Lamb capacity bounds forcing `2p + c_R ≤ 1` unconditionally (Theorem 71);
  exact `HasDerivAt`-verified Lundgren–Lamb–Oseen stretched core PDE, transit-time
  broadening & Kirchhoff ellipse optimality canceling `R_ring/R_src` to yield the
  universal global attractor `Pe_r^* = (3 C_LO²/(16π²))(κ/ν)² < (1/125)(κ/ν)²`
  (Theorem 72); exact upper-half-plane poloidal circulation balance, odd-in-`z`
  swirl cancellation, and static 5D two-radius multipole decay exponents `k = 1, 2, 3`
  (Theorem 73); `HasDerivAt`-verified 1D Burgers-wall anomalous self-bleed
  (`-ν/σ_eq² = -γ_r`), 5D axis-pull `-6ν/r_*²`, universal arrest Peclet criterion
  `β = 2`, Stage II fixed point `β_* = 2(c_γ - 1)`, and super-self-similar onset vs.
  local parabolic turnover dichotomy (Theorem 74); and one-sided outflow log-weighted
  `(Ω, J)` closure (`r u_r⁺/ν < 2`), log-weighted swirl coercivity, exact
  `θ`-invariance obstruction against `𝒟_θ` Gronwall closure, and the DNM
  exponential-Harnack ceiling `κ ≥ 1` (Theorem 75).
- `F02NavierStokes.UniversalRadialWeightSwirlAndOutflowObstructions`: Theorems 76–80
  attacking Module 31 Theorem 75's `θ`-invariance obstruction and the `L⁺¹` vs `L⁰`
  scaling gap across all radial weights, swirl-weighted energies, one-sided DGNM,
  5D Biot–Savart outflow cones, and axial pressure-head identities: exact `HasDerivAt`
  `C¹` cancellation of `w''` for every positive radial weight `w(r) > 0` yielding
  mirror-dual potentials `V_eff^(Ω)` / `V_eff^(Γ)`, universal infinite-dimensional
  outflow ceiling `sup Pe_r⁺ = 2` via `C¹` Hermite plateau test functions (`12/5`
  kinetic energy), and exact `P_+ = 2` Kneser transition at `θ = 1` (Theorem 76);
  advection-free swirl-weighted energy `½ ∫ F(Γ)(Ω² + J²) dx` with exact `2×2`
  Hessian concavity equivalence `(1/F)'' ≤ 0` (refuting `Γᵖ`, `e^(λΓ)`, certifying
  signed-swirl `(Γ₀² - Γ²)^(-β)` for `0 < β ≤ 1`) and the wide log-scale bump
  cylindrical `±(2/r)∂_r` mismatch obstruction (Theorem 77); localized DGNM
  Caccioppoli identity, exact `HasDerivAt` 3D divergence-free pure-inflow
  (`u_r⁺ ≡ 0`) Burgers–Lundgren counterexample with finite energy and finite
  dissipation on `c_R ∈ [2/5, 1/2)` yet `Γ_max ≥ Γ_floor > 0`, and exact axial
  flux balance `∫ u_r⁺ dz = ∫ u_r⁻ dz` (Theorem 78); exact 5D Biot–Savart outflow
  cone sign theorem (inflow on `{ζ ≥ z} ∪ {z ≤ |r-ρ|/2}`, outflow on
  `{z - ζ ≥ (r+ρ)/2}`), Fubini FTC `L¹_z` balance, self-contained Fourier-Poisson
  Gegenbauer bound `K_r⁺ ≤ (12√5/125) r / (max(r,ρ)² |r² - ρ²|)`, and exact
  flat-sheet peak outflow/inflow floor `256/(343√7) > 28/100` (Theorem 79); and
  exact `HasDerivAt` radial Péclet PDE for `M_r = r u_r`, axial-integrated swirl &
  poloidal pressure-head identities, unconditional axis-pressure cap `E₀/(2πν)` via
  Theorem 69 Hardy, and parabolic `L⁺¹` vs `L⁰` scaling-gap classification with
  witness `(c_R, p) = (9/20, 1/5)` (Theorem 80).
- `F02NavierStokes.ThreeDReconnectionFocusingAndQuenchingBarriers`: Theorems 81–85
  formalizing the 3D non-axisymmetric azimuthal focusing, topological reconnection
  flip, cylindrical helical Bessel floor, azimuthal triad `S`-symmetry & viscous
  cutoff, and stretched-tube viscous memory quenching barriers: sharp discrete
  (`2M`, `2M+1`, `M=2` pure-sine `25/8`) and FTC continuous (`B₂` Bernoulli `π²/(3m₀²)`,
  Green kernel `G_α`, Carlson–Agmon `2π/m₀` & odd `π/m₀`) wavepacket focusing ceilings,
  cylindrical 3D quartic dissipation tax, & finite-energy/finite-dissipation sub-core
  scale-collapse witness (Theorem 81); exact matrix–eigen `(Q, R, D)` bridge, `c₁² = 1`
  extensional-tube doubling `σ̂ ∈ [1/√6, √(2/3)]`, `-R = λ₁(λ₁² + Q)`, Vieillefosse
  factorization `D = (Q + 3λ₁²)²(Q + ¾λ₁²)`, 1- & 2-parameter imperfect-alignment
  `R < 0` cones, singularity-free `HasDerivAt` Restricted-Euler spiral crossing-time
  bracket `[√(a - Q₀)/a, √3 √(a - Q₀)/a]`, & explicit nonlocal `Π°` stall witness
  (`invR = -10, D = 676, Ṙ_full = 0`, Theorem 82); exact `ℂ³` helical diagonalization
  `½(m+1)²|u_r+iu_θ|² + ½(m-1)²|u_r-iu_θ|² + m²|u_z|²`, `m = 1` zero-penalty shift vs.
  `(|m|-1)²` floor, `[0, R]` Bessel–Hardy upgrade to `m²/R²` vs. Kneser log-bump
  sharpness, exact subharmonic `> 4×` survival advantage `(2k-1)²/(k-1)²`, & coupled
  axisymmetric/3D energy-drain threshold (Theorem 83); cylindrical metric skew-symmetry,
  mode-triad (`m₁+m₂+m₃ = 0`) detailed energy conservation & axial angular-momentum
  balance, difference-mode Duhamel pumping, 4-operator `SO(3)` `S`-symmetry invariance
  & `±1` phase-lock, linearized Rayleigh cutoff, & viscous dispersion peak bracket
  `(4/9) M_u < y_* M_u ≤ x_max < M_u` (`y_*(1+y_*)² = 1`, Theorem 84); and exact
  `HasDerivAt` 3D Burgers–Lundgren stretched-tube PDE (`v' = 4ν - λ_s v`), strain-reversal
  necessity, universal stretch-then-compress Viscous Memory Quenching (`ω_max < ω_ctrl`)
  with closed-form Act I→II witness `E(t) = (1+βt)e^(-κt)` & compress-first counterexample,
  coupled 2D/3D dissipation-surge quenching, and multi-generation circulation-retention
  dichotomy (`∑ η_j = ∞` finite-gen arrest vs. Leray-compatible summable-loss &
  3D re-bundling finite-time blowup escape-hatch witnesses, Theorem 85).
- `F02NavierStokes.ChartSafeLocalBarriersAndGlobalSectionAudit`: Theorems 86–90
  remediating all global-section regressions across Modules 26–33 and restoring Module 25's
  Zero-Global-Section discipline: `S⁴ \ Σ` `ℤ₂` Berry monodromy & IVT no-global-section
  theorem, `c₁²` degeneracy/`O(1)` jump vs. smooth `O(3)`-invariant ring `(S₂, S₃, W₂, I₁, I₂)`
  with unnormalized `HasDerivAt` Ohkitani–Gibbon and basis-free polynomial topological-flip
  cones (Theorem 86); exact pointwise localized cutoff flux cocycles (`χ tr(S Π°)`, Piola
  column-divergence cancellation `∑_j ∂_j (adj A)_{jk} = 0`, local kinetic energy budget),
  Serrin `h₂` / `h₄` finite-cube indefiniteness & Thm 50 flattening reversal, 5D harmonic
  stream-function inflow obstruction (`ψ₁ = c z`), and solid-ball harmonic Cauchy–Schwarz /
  chart-local `2×` Biot–Savart repair `(15π²/4)^(1/5)` (Theorem 87); exact `2π`-periodic 3D
  Navier–Stokes local-growth vs. global-decay cocycle witness on `𝕋³` (`0 < ν < 2/π`),
  reservoir-dilution error amplification (`Re_Γ = 86,603`), and exact `λ⁰` parabolic scaling
  invariance of all four local CKN functionals vs. `λ⁻¹` global energy supercriticality
  (Theorem 88); smooth Cartesian translation invariance, winding-`+1` polar-frame `|m| = 1`
  artifact (`0%` `m₀ ≥ 2` projection, `cylAngDissIntegrand = 0`, `cylModeAngForm 1 = 0`),
  smooth Cartesian `S`-symmetry (`sSymMat3 ∈ SO(3)`, helicity preservation, `(S, R_{2π/m₀})`
  `P = L = 0` annihilation), and `C¹` off-axis core translation dilution law with Jordan
  broadband floor and `m α = π` removable-singularity guard (Theorem 89); and general
  finite-cylinder radial–axial flux reconciliation resolving Thm 78(b)/(c) with smooth pure-
  inflow realization, infinite global energy/dissipation quarantine for Burgers–Lundgren tubes
  and punctured `1/r` inflow, exact finite-cylinder axis-pressure identity retaining all four
  dropped terms with Burgers–Lundgren harmonic violation witness, and localized stretched-tube
  enstrophy flux identity with Serrin harmonic-stretching override of Viscous Memory Quenching
  and quadratic-polynomial finite-time blowup override (Theorem 90).
- `F02NavierStokes.NestedBallTidalCouplingAndCKNBarriers`: Theorems 91–95 advancing
  Module 34's Zero-Global-Section chart-safe foundation onto finite concentric ball/cylinder
  towers `B_r ⊂ B_{2r} ⊂ ... ⊂ B_{2^K r}`: universal solid-harmonic radial screening (`ℓ = 2`
  zero-screening `1` vs. `ℓ ≥ 3` `θ^(2(ℓ-2))`), non-axisymmetric orthogonal `B_R` expansion
  with sharp `L²`-to-gradient (`5`) and `L²`-to-Hessian (`70`) ceilings, non-harmonic
  counter-witness `x² + y² + z²` (`175 > 70`), and parabolic scaling criticality (Theorem 91);
  `HasDerivAt`-certified Newtonian quadrupole (`√6/(4π|y|³)`, `O(3)`-equivariant) & 4th-order
  dipolar velocity-quadratic kernels (`[√14/(π|y|⁵), 3√6/(π|y|⁵)] |u|²` via exact SOS gaps),
  dyadic geometric screening (`4⁻ᵏ`, `8⁻ᵏ`, `16⁻ᵏ`), neighbor-shell `A₀` dominance & explicit
  `C¹` annular witness (`-(1/(75 r⁴)) diag(-1, -1, 2)`, `4 log 2 - 11/4 > 0`), and `4⁻ᴷ` /
  `16⁻ᴷ` far-field decoupling without `p(∞) = 0` (Theorem 92); `C²` quintic Hermite cutoff &
  concentric-cylinder CKN energy-flux cocycle (`p_loc + p_harm`, Hölder constant `16`),
  exact constant-`1` harmonic contraction (`θ^(5/2)` for every mixed `ℓ = 1 + ℓ = 2` field with
  zero time-regularity assumptions, `θ⁴` for `ℓ = 2`), and small-data vs. large-data
  Campanato–Morrey dichotomy (Theorem 93); Ohkitani–Gibbon axial tidal cost for stretched-tube
  collapse (`6`, `4`, `2√6` at `α = 2`), fixed-outer-shell collapse impossibility via
  first-crossing Riccati barriers (`v_min > 0`, `tanh` saturation witness), viscosity-quantized
  CKN flux tax (`(45π/8) ν² ≤ A_n`) & summable-flux finite-generation arrest, and constructive
  finite-time / finite-energy synchronized cascade witness (Theorem 94); and basis-free
  `HasDerivAt` local/harmonic Ohkitani–Gibbon splitting & full `O(3)` invariance, sharp
  `√(2/3)` traceless tidal envelope, basis-free quartic trace `tr(S⁴) = ½ S₂²` & `I₂ ≤ (2/3) S₂ W₂`
  trapping ceiling (`W₂'' < 0`), and pure-integer simultaneous sign-reversal witness on
  `λ₁ = λ₂ = -1` matching DNS Exp 4's `43.7%–84.3%` tidal-share band (`3/4`, Theorem 95).
- `F02NavierStokes.TwoShellRelayAndCoShrinkingBarriers`: Theorems 96–100 advancing
  Module 35 onto the time-dependent two-shell dynamical relay under the Zero-Global-Section
  Gate: global `C²` co-shrinking radial cutoff (`∂_t ψ ≤ 0`, moments `33/28`, `3/2`, `0`),
  CKN quotient drift `-2(β+1)(-r'/r)A` (`β = -1` exact zero), `λ⁰` co-shrinking CKN cocycle,
  and globally-`C²` compactly supported divergence-free witness (`Ė_ψ < 0, Ȧ_ψ > 0`,
  Theorem 96); zero-BC pointwise dominance `|2Q| ≤ ‖A‖_F²` with attainment/zero `↔`, 3D
  annular integral neighbor-shell tide bound `(√6/(4πr³)) D_{A₀}` & `8⁻ᵏ`/`4⁻ᵏ` dyadic tower
  screening, basis-free `HasDerivAt` `Q`-evolution (`-(A * V_visc).trace`) & viscous Laplacian
  identity `-(A ΔA).trace = ΔQ + ‖∇S‖_F² - ½|∇ω|²`, full `O(3)` invariance, and zero-tide
  balanced-shear witness (Theorem 97); exact FTC dyadic epoch integral `3/(T-t_n)`, general
  `(κ, c₀)` viscosity-quantized annular dissipation floor for both pure `A₀` (`72πν` at `κ=3`,
  `18πν` at `κ=3/4`) and full dyadic tower (`54πν` at `κ=3`, `27πν/2` at `κ=3/4`), physical-space
  relay threshold `ρ_E ≥ 1/2`, gross-influx + dissipation-tax sharp affine survival threshold
  `A_crit`, and finite global dissipation witness (Theorem 98); basis-free uniaxial detuning
  `η_tidal = P₂(√c) = (3c-1)/2` (`c_* = 1/3`), exact `S²` zero average & compressive majority
  `1/√3 > 1/2`, stretch-then-compress Viscous Memory Quenching (`v(t_*) > v₀ + 4ν t_*`),
  constructive Duhamel multi-generation handoff (`T_∞ < ∞`, every individual tube still
  quenches), and sharp `V_max` + non-negative-stretching viscous surcharges & duty cycle
  (Theorem 99); and exact basis-free net pressure-braking criterion
  `η_loc ‖Π_loc°‖_F + η_harm ‖Π_harm°‖_F < √(2/3) Q ↔ χ_cancel < 1 ↔ 𝒫_net < 0` with full
  `O(3)` invariance, pure-integer scale-separation witness `χ(s) = 7/(16s)` (`1/22` core brake
  vs. `3.5` neck over-compensation), complete basis-free barrier `2 S₂ + √6(...) < 2 Q ⇒ W₂'' < 0`
  with exact boundary attainment, and Master Four-Gate Frontier Dichotomy (Theorem 100).
- `F02NavierStokes.GalileanTripleCrossingAndBridgeBarriers`: Theorems 101–105 advancing
  Module 36 across the three triple-crossing gates (Gate A, Gate B, Gate C) and their
  inter-gate bridges (`A ↔ C`, `A ↔ B`), hardened to 100% 8-channel Zero-Global-Section
  `GREEN` (`GS-1`–`GS-8`): Galilean-invariant variance-energy nested-ball harmonic ceilings
  (`1/8`, `1/32` with zero `u(0)=0` gauge fixing), 1D tube (`< 1/2`) & planar-sheet (`< 1/4`)
  strict chord ceilings + `HasDerivAt` radial monotonicity, `15/16` variance-energy
  orthogonality floor + CE 3 rotational-harmonic counter-witness, Poynting selection rules,
  sharp `ℓ = 2` quadrupole Poynting ceiling `√(8π/15) ρ^{5/2} ‖Π_harm°(0)‖_F √E_{B_ρ}` with
  attainment, and complete Galilean linear-strain advection–Poynting balance + Serrin
  accelerating-frame cancellation (Theorem 101); zero-derivative 4th-order tidal kernel
  `M(ŷ, û)` (`O(3)` equivariant, `‖M‖_F² ∈ [224, 864]`, exact closed-form eigenvalues in
  `[-12, +24]` with exact `2:1` compressive–extensional asymmetry), basis-free `L²` annular
  floors (`6√6/(πr⁵)` & `2×` sharper extensional `3√6/(πr⁵)` / `6/(πr⁵)`) + smooth-cutoff
  double-IBP Galilean shift invariance + CE 1 sharp-indicator caveat, and BC-free `L∞`
  annular ceilings (`χ⁺ = 2 ln 2 / √3 < 1` vs. `χ± = 4 ln 2 / √3 > 1`, Theorem 102);
  basis-free `O(3)`-equivariant ellipsoidal depolarizing tensor `N(M)` (symmetric, `tr = 1`,
  PD, exact homoeoid scaling invariance & CE 5 shoulder caveat), spherical-ball Dirichlet
  Hessian identity + exact Kelvin-Image Bridge Identity (`Π_loc^{Dir,∘} - Π_loc^{Newt,∘} =
  +(3/(4πR⁵)) q(B_R)`) & Nested-Ball Harmonic Transition Identity, and `1/(1 + ε)` core-braking
  floor + nonlinear ODE overgrowth trap `λ'(t) ≥ c₀ λ(t)^p` (`p > 1`, Theorem 103);
  `GS-2` cleared-denominator desingularized tidal-alignment evolution (`η̇`, `W₂² ‖T‖_F²`,
  exact `O(3) × {±1}` invariance), unconditional self-locking / `1/3` quadratic-loss
  suppression + CE 4 sustained `1/√3` & `O(‖S‖_F)` escape witnesses, and Module 36 Thm 97(c)
  algebraic bridge + `HasDerivAt` co-shrinking moving-annulus Reynolds transport law +
  advection-IBP & Galilean frame invariance + non-`C¹` argmax teleport obstruction (Theorem 104);
  and exact monopole & Galilean-shifted quadrupole–KE identities (`q = -2 M^{KE} + ℬ^{quad}`)
  + 3D asymmetric polynomial witness, zero-axisymmetry directional anisotropy law + `HasGrad3D`
  harmonic exterior quadrupole potential + uniaxial azimuthal eigenvalue
  `λ_φ = (9 q₃₃ / (16π r⁵))(5 cos²θ - 1)` + stealth boundary-leakage witness + universal
  `ℓ = 1` poloidal flip, exact finite & 6D continuous disjoint-shell Newtonian reciprocity,
  and 3D irrotational bridge solid-harmonic trichotomy (zonal `ℓ = 2+4`, `ℓ = 3, m = 0`,
  dipole `ℓ = 1`, CE #8A `ℓ = 3, m = 3`, CE #8B `ℓ = 4, m = 4`, and combined sign-flip
  witness on `B₂ \ B₁`, Theorem 105).
- `F02NavierStokes.MultiGenVirialStealthAndAxisymBarriers`: Theorems 106–110 advancing
  Module 37 to multi-generation sequential barriers across all four gates (`A`, `B`, `C`, `D`)
  at 100% 8-channel Zero-Global-Section `GREEN` (`GS-1`–`GS-8`): Galilean variance-energy
  envelope differentiation (`∂_r E_{B_r}^{var} = ½ ∮ |w|² ≥ 0`), Dirichlet-harmonic &
  Serrin `ℓ = 0, 1` pressure-work cancellation, exact pointwise & Serrin-covariant variance
  balance, Counterexample #9 fixed-ball slip-flux trap (`-(8π/15) U_z R⁵` vs. canonical
  ball-mean trajectory `v_c = ū_{B_r}` forcing `F_slip ≡ 0`), exact sequential Gate A budget,
  `λ⁰` parabolic criticality & co-shrinking `1/3` boundary-density threshold with `15/16`
  dyadic harmonic exterior floor (Theorem 106); Counterexample #10a zero-flux radial-moment
  identity, viscous-free local pressure-virial law (`3|B_r|(⟨p⟩_{B_r} - ⟨p⟩_{∂B_r}) =
  -∫ ((r²-|y|²)/2)(2Q) = r ∮ (w·n)² - 2 E_{B_r}^{var}`), exact finite-scale Fubini CKN-Virial
  identity with positive kernel `W_{r₂,r₁}` (`2Q ≤ 0` Gate A prohibition, interior-underpressure
  necessity, zero-ansatz local dissipation floor `D_{B_{r₁}} ≥ (8/r₁²)(2ρ_E^{var}-1)_+ E`),
  parabolic radial-concentration moment `ℳ^{rad}` identity, unconditional `Λ² N_z(Λ) ≥ 1/3`
  amplification–slenderness vise (`Λ_d > G / √χ₀`), core–shell threshold, Counterexample #10b
  compact needle witness (`32/δ²`, `39/(5 L²)`, `A^{var}(r₂) = 2 A^{var}(2r₂)`), and exact
  Burgers–Lundgren stretching duty-cycle identity (`Re_stretch > G`, tax `≥ (G-1)/Re_stretch`,
  Theorem 107); arbitrary-degree `ℓ ≥ 1` axisymmetric poloidal energy partition
  (`E_∥/E_⊥ = 2ℓ(ℓ+1)/(2ℓ²+2ℓ-3)`, exact `q₃₃ = 0` stealth for every `ℓ ≥ 1`, Counterexample #11
  oblate ellipsoidal pure-poloidal compressive flip `(E_⊥-2E_∥)/E_tot = 2/5` (`q₃₃/E_tot = 8/15`)
  at `ℓ = 1, a_r/a_z = 4` and `43/91` (`172/273`) at `ℓ = 2, a_r/a_z = 5/2`), exact zero
  hydrodynamic impulse (`ℐ = 0`) for all `ℓ ≥ 2` & `r^{-4}` far-field dipole decay, and
  chart-local RDT axial-stretching instability (`q̇₃₃(0) > 0` for all `ℓ ≠ 2`, magic `ℓ = 2`
  null `q̇₃₃(0) = 0` with `q̈₃₃(0) = +(80/11) a² E_∥(0) > 0`, strict positivity `q₃₃(t) > 0`
  for all `t > 0`, and exact `C^∞` local-patch nonlinear axial sign flip matching `A > 0`
  compressive break vs. `A < 0` instant Gate C destruction, Theorem 108); Counterexample #12
  unbounded sectoral solid-harmonic trap (`Δ(∇φ_{m,m}) = 0`, `tr(S ∇²φ_{m,m}) = 0`, inviscid
  `e^{mat/2}` growth for `m = 3, 4`) vs. co-shrinking cylinder super-exponential azimuthal
  Grönwall (`(e^{at}-1)/a > t`) & exact Gaussian-multipole Burgers-equilibration PDE (`m = 0, 3, 4`,
  `L²` ratio `(1 + (e^{at}-1)/Pe₀)^{-m}`, local Taylor collapse `c_{mm}(t)/c_{mm}(0) → 0`), plus
  exact 3D azimuthal bridge orthogonality on `B_{r_b} \ B_{r_a}` and closed-form sign-crossover
  times `t_flip^Bessel < ln(R₀)/(2ν Δκ²)` and `t_flip^Gauss` (Theorem 109); and Master
  Multi-Generation Four-Gate Synthesis & Explicit Open Clay Frontier Witness (`CE #9`–`CE #12` +
  `Re_CKN → ∞` & `Re_stretch → ∞` openness dichotomy, Theorem 110).
- `F02NavierStokes.InviscidVirialTriaxialAndReboundBarriers`: Theorems 111–115 attacking
  the `ν → 0` / `Re_CKN → ∞`, genuinely 3D multi-scale triaxial frontier isolated by
  Module 38 Theorem 110(c) at 100% 8-channel Zero-Global-Section `GREEN` (`GS-1`–`GS-8`),
  building strictly on the Modules 34–38 `GREEN` stack (retaining Module 35 Thm 95(c)'s
  `2 I₂ ≤ (4/3) S₂ W₂` and true Kelvin tensor residuals only): exact `ℓ = 0, 1`
  normal-trace vanishing, Kelvin–Dirichlet weighted trace spectrum
  (`σ_rad^{(ℓ)} ≤ min(ℓ, σ_rad)`), virial-gated `ℓ = 2` Poynting ceiling
  `√(4π/15) r^{5/2} ‖Π°‖_F √(E^var min(2, σ_rad))` (strictly `√2`-tightening M37 Thm 101(d)
  at Gate A `β_surf ≤ 1` with exact saturation across all `σ_rad ∈ (0, 2]`), Counterexamples
  #13a & #13b, elementary Galilean CKN trace-flux & jet-enstrophy vise (`(K₁, K₂)` two-term,
  virial-gated `C_CKN √(σ_rad A^var) D`, and unconditional `C_uncond (E^var)^{1/4} D^{5/4}`),
  and exact `ν`-independent Bernoulli–Kelvin–Lamb (BKL) pressure–advection cancellation
  (100% cancellation on every comoving-steady 3D Euler flow, unsteady irrotational
  self-cancellation, Gate-A `≥ 50%` interior-vortical energy floor `f_int ≥ 1 - ½ σ_rad ≥ ½`,
  Lamb work ceilings, and Counterexamples #18a & #18b, Theorem 111); local eddy turnover clock
  `τ_eddy = r² / √A^var` (`1/32` coincidence with M37 Thm 101(a)'s bare `ℓ = 2` harmonic
  exterior baseline, `4^{-k}` dyadic Gate-A cascade acceleration), Two-Horn Synchronization
  Dilemma (`3.75` vs. `1/16` = exact `60×` gap), and Counterexamples #14a & #14b (Theorem 112);
  Counterexample #15 exact radial-pressure zero-work cancellation on quadratic `𝒦_rad`,
  smooth cubic radial-implosion moment `𝒞_rad = ⅓ ∫ (y·w)³ dy` evolution & exact `ν = 0` dual
  pressure-work sign law (both centrifugal `≥ 0` and stagnation overpressure `∫ 2Q ≤ 0` drive
  outward rebound `𝒞̇_rad > 0`), and exact `ν = 0` 3D Euler colliding-stagnation finite-time
  cubic rebound witness (`𝒞_rad(0) < 0 < 𝒞_rad(t_reb)`, Theorem 113); universal nonlinear 3D
  energy–back-reaction duality `Ė_d + ν D_d - F_tot^comov = +½ tr(S q^bulk)` for arbitrary
  time-dependent traceless `S(t)`, all-triaxial isotropic 3D RDT (`β_S ∈ [-1/2, 1]`, universal
  Crow stealth breakdown `Ë_iso(0) = (8/15) ‖S‖_F² E₀`, exact `½ E₀` vs. `(π/4) E₀` asymptotic
  limits, and Counterexample #16 oblique wavevector energy-death trap), and exact triaxial
  tidal asymmetry reversal `-36(1 + β_S) s₁ ≤ tr(S M(ŷ, û)) ≤ +36 s₁` with resistive-to-helpful
  ratio `1/(1 + β_S)` (`2:1` resist-vs-help on uniaxial tubes `β_S = -1/2`, `1:1` planar
  `β_S = 0`, reversing to `1:2` resist-vs-help on biaxial sheets `β_S = +1`) plus Counterexample
  #17 3D triaxial Lundgren wavepacket in-plane persistence `exp(-ν k_⊥²/(2 s₁)) → 1`
  (Theorem 114); and Master Inviscid Multi-Generation Triaxial Frontier Synthesis & Clay
  Option A / Option B Honesty Dichotomy packaging `CE #13a–#18b` (Theorem 115).
- `F02NavierStokes.UnforcedCascadeBernsteinAndLambCorridor`: Theorems 116–120
  establishing the sharp 3D divergence-free Bernstein stretching wall (`p < 5/4`),
  super-exponential cascade impossibility, visco-geometric CKN quarter-power roof,
  bilinear Lamb-work invariance & cosigned pressure pumping, and unforced corridor
  master dichotomy.
- `F02NavierStokes.WaitTimeHeatDeathAndAdjointCorridor`: Theorems 121–124 proving
  the Wait-Time Heat-Death Theorem (killing every pre-seeded cascade even at `p = 1`),
  active quadratic Fourier octave ceiling (`k_n ≤ 2^n k_0`), triaxial strain advective
  flux reversal & `1/√3` biaxial outflow majority, and discrete self-similar (DSS)
  renormalization active-octave corridor.
- `F02NavierStokes.ParentSkirtParetoAndRelativeDSSBarriers`: Theorems 125–128 proving
  the universal Parent-Skirt Pareto Inequality `(2π/5)(s₁ τ_eddy)² + σ_⊥ + (1 - β_surf) ≤ 1`
  (Gate-A speed cap `0.892`), exact Leray ball energy balance & zoom sign flip at `β_surf = 1`,
  `SO(3)`-invariant relative periodic orbit (RPO) Pythagorean defect floor, and CKN
  subcritical octave decay extinction (`ρ < 1`).
- `F02NavierStokes.WholeSpaceLerayRPOAndNonPeriodicCascadeBarriers`: Theorems 129–132
  targeting the three surviving seams: `O(3)`-invariant unsteady Leray head spike &
  global `H²(ℝ³)` enstrophy isolation gap `6√2 π² √(a ν³)` (Seam 1), non-periodic
  log-scale Parent-Skirt Pareto ceiling & quiet-scale density floor (Seam 2), and
  quiet-surface advective choke (`< 0.400` smooth) & needle kurtosis floor (Seam 3).
- `F02NavierStokes.WholeSpaceESSLerayTurnoverAndNeedleBarriers`: Theorems 133–136
  pushing all three seams to PDE bedrock: exact `L³(ℝ³)` Leray scaling, Talenti
  Gagliardo–Nirenberg (`U₃¹² ≤ (256/(27π⁴)) E³ Z³`), & conditional ESS/Chae–Wolf
  exclusion of every `H¹/L³` `O(3)`-Leray RPO at arbitrary enstrophy pinning weak-`L³`
  (`1/|y|`) profiles to `β̄_log → 1`; two-sided Type-I skin pinning & unconditional
  cubic-Hölder Chaotic Eddy-Turnover Floor (`≥ 0.776` turnovers/octave); and 2D `S²`
  Ladyzhenskaya `K₄⁴` Needle Viscous Cutoff + exact Linear-Density Transit Law.
- `F02NavierStokes.WeakL3ExcessEnergyAndRadiationBarriers`: Theorems 137–141 (incl.
  137B, 138B) [Whole-Space `ℝ³` Weak-`L³` (`1/|y|`) Leray Tier + Finite-`R_cut` Chart-Local
  Corollaries]: renormalized excess-energy law `Ē_rem = (κ ν / a) Z̄_tot` & forward/backward
  `β_surf(R) → 1±` dichotomy with finite-`R_cut` exterior-inflow sign-reversal witness,
  compactified outflow `s' = a s (1 - s)` & retreating-front `e^{-aτ}` enstrophy scaling,
  finite-`R_cut` toroidal & poloidal Adjoint Backward-Leray Radiation Integrals + closed-form
  `ℓ = 1` kernel `g₁'`, and `O(3)` far-field selection & `U₂` finite-`R_cut` leak.
- `F02NavierStokes.EverpresentWitnessSumOfSquares`: Theorems 142–144 [Whole-Space `ℝ³`
  Weak-`L³` Leray Tier + Finite-`R_cut` Corollaries]: exact finite-interval toroidal &
  poloidal Gaussian-weighted Sum-of-Squares (SOS) identities with universal `ν`-independent
  spectral gap floor `D_gap ≥ 4 a W`, periodic everpresence necessity (`Λ̄_ev = 1`, `Λ̄_gap ≥ 1`),
  Grönwall sub-critical exponential collapse (`1/256` at `2 T_DSS`), homogeneous adversarial
  scaling lift (`Λ_ev(c U) = c Λ_ev(U)`), two-phase self-quenching collapse, and explicit
  `GS-4/GS-5` finite-`R_cut` boundary-pumping witness.
- `F02NavierStokes.ChartLocalTypeIICascadeAndMultiGenPackingBarriers`: Theorems 145–149
  [Strictly Chart-Local `8/8 GS-1..GS-8 GREEN` Tier]: Seam 2 Type-II local sandwich
  (`β̄_log = 1 - γ`), strict Pareto tightening, chaotic turnover explosion (`1/√(1 - γ)`),
  enhanced quiet-scale density, and sub-scale internal pinch quadratic viscous tax & Reynolds
  jump cap; exact 3-term `GS-8` non-concentric Pythagorean drift partition (`f_drift < 1/2`
  at `λ = 2`), `N`-gen telescoping & Galilean boost invariance; Seam 3 quiet-packing interior-gain
  Reynolds floor (`Re (1 - θ_BKL) K₄² > 2 μ₁ √(2π) ∈ (12.36, 12.38)` PW), FTC peak-to-peak
  viscous slip, telescoping outer-decay CKN extinction, and Wall #4 loud-shell floor.
- `F02NavierStokes.TowerNavierStokesHolonomyBridge`: Theorems 150–155 bridging
  `LinkedTower.PolarArea` & `LinkedTower.Tower` directly to 3D incompressible
  Navier–Stokes: universal basis-free 3D linear NS vortex-stretching criterion
  (`H = A' + A² = Hᵀ ↔ w' = S w`) & rational trace-free strain realization with
  Galilean-boosted momentum equation (`thm_150`); anisotropic horizontal strain
  bearing-rate law `φ' = b + ((d₂-d₁)/2) sin 2φ + s_xy cos 2φ` & sharp `GS-1`
  dichotomy (`thm_151`); paired-return exact linear NS flow, `16/7` energy ratio,
  `+9/16` polar-sector holonomy, retraced-arc cancellation & `SO(3)` equivariance
  (`thm_152`); non-planar spherical-cap 3D curvature decoupling `Ω = (1 - cos θ) φ ≠ φ`
  & `carried_listing` antipode escape with `‖numerator‖² = 2` (`thm_153`); Module 46
  (`thm_142`) toroidal dipole SOS-vanishing & moving-ball viscous cancellation (`thm_154`);
  and master synthesis (`thm_155`).
- `F02NavierStokes.ContinuumReturnAndLinkedTrajectories`: Theorems 156–161 formalizing
  the two-tier linked-trajectory & tightened 144-seed continuum return-deadline package:
  Tier 1 (Strictly Chart-Local `8/8 GS-1..GS-8 GREEN`): local linked material ODE
  antipodal uniqueness & arbitrary gradient-history readout equality (`thm_156`);
  local transported-ray determinant factorization `4 det(p, x) = z (b n_i + c n_j)`,
  overlap gauge & 2D rotation invariance, and simultaneous perturbation bounds (`thm_157`);
  Hilbert-space Schur-complement weighted dissipation (`schur_weighted_dissipation_matrix_bound`),
  exact 2-variable LP spectral+Schur duality & optimal weights, `3×3` arrow-matrix
  Sylvester PSD strain bound, Kantorovich chord & skew-cancellation complement (`thm_158`).
  Tier 2 (Axisymmetric No-Slip `144-Seed` Benchmark Tier — `GS-1` Stamped): exact core
  matrix `tr(A₀) = 0, tr(A₀²) = -1/2`, launch pressure `Δ p₀ = 1/2`, quartic harmonic
  annular orthogonality `∫_{-1}^1 (1 - μ²)(1 - 5μ²) dμ = 0`, `W'(0)/W(0) = 2`,
  `W''(0)/W(0) = 5/3 - 4 h₂ ∈ (2.56548, 2.56581)` (`thm_159`); conditional IVT
  continuum annular-witness return deadlines — both the tightened `0 < t_* < 0.248867499`
  (`0.099s` tighter, `54.45%` shorter post-restart window via 160-bit Arb `H₂_12 ≤ -3.24e-7 < 0`)
  and the original restarted `0 < t_* < 0.347867499` — plus stored 7,040-mode dyadic
  segment uniqueness and unique principal signed angle enclosure `(-0.0382075°, -0.0382065°)`
  (`thm_160`); and master synthesis (`thm_161`).
-/

namespace F02NavierStokes

/-- Master bridge sanity theorem verifying direct interoperability between the reused
`LinkedTower` library (`Hopf`, `Tower`, `Spinor`, `S13`, `Links`) and the new
`F02NavierStokes` physical carrier, Hopf quotient, linear-algebra, and two-shell relay modules. -/
theorem f02_linkedTower_integration_bridge
    (p : PhysicalCarrierS13.PhysPayload)
    (hp : PhysicalCarrierS13.PhysAdmissible p)
    (hψ : 0 ≤ p.ψ)
    (q : LinkedTower.Hopf.Q) (hq : Quaternion.normSq q = 1) (θ : ℝ) :
    LinkedTower.S13.Admissible (PhysicalCarrierS13.toLinkedTowerPayload p) ∧
    (LinkedTower.S13.encode (PhysicalCarrierS13.toLinkedTowerPayload p)).anchor =
      (PhysicalCarrierS13.encode7 p 6).im ∧
    PhysicalCarrierS13.decode7 (PhysicalCarrierS13.encode7 p) = p ∧
    HopfEquivariantS3.hopfQuotientK (q * HopfEquivariantS3.hopfRightCircle θ) =
      HopfEquivariantS3.hopfQuotientK q ∧
    Quaternion.normSq (HopfEquivariantS3.hopfQuotientK q) = 1 := by
  have _ := TwoShellRelayAndCoShrinkingBarriers.co_shrinking_ball_ckn_cocycle_and_moving_boundary_flux
  have _ := TwoShellRelayAndCoShrinkingBarriers.pointwise_q_dissipation_dominance_and_quadrupole_evolution_identity
  have _ := TwoShellRelayAndCoShrinkingBarriers.annular_dissipation_floor_and_two_shell_energy_relay_ceiling
  have _ := TwoShellRelayAndCoShrinkingBarriers.tidal_magic_angle_detuning_and_two_generation_handoff_dichotomy
  have _ := TwoShellRelayAndCoShrinkingBarriers.basis_free_net_pressure_braking_criterion_and_relay_frontier_dichotomy
  have _ := GalileanTripleCrossingAndBridgeBarriers.galilean_kinetic_retention_and_poynting_focusing_barriers
  have _ := GalileanTripleCrossingAndBridgeBarriers.galilean_zero_derivative_tidal_kernel_and_annular_ceilings
  have _ := GalileanTripleCrossingAndBridgeBarriers.ellipsoidal_depolarization_kelvin_bridge_and_overgrowth_trap
  have _ := GalileanTripleCrossingAndBridgeBarriers.desingularized_tidal_alignment_evolution_and_reynolds_transport
  have _ := GalileanTripleCrossingAndBridgeBarriers.basis_free_quadrupole_ke_reciprocity_and_3d_bridge_trichotomy.{0, 0}
  have _ := MultiGenVirialStealthAndAxisymBarriers.galilean_variance_energy_envelope_and_sequential_gate_a_budget
  have _ := MultiGenVirialStealthAndAxisymBarriers.local_pressure_virial_fubini_ckn_and_slenderness_viscosity_vise
  have _ := MultiGenVirialStealthAndAxisymBarriers.arbitrary_degree_poloidal_partition_zero_impulse_and_stealth_instability
  have _ := MultiGenVirialStealthAndAxisymBarriers.hyperbolic_axisymmetrization_and_bridge_crossover_barriers
  have _ := MultiGenVirialStealthAndAxisymBarriers.multigen_four_gate_chart_local_frontier_dichotomy
  have _ := InviscidVirialTriaxialAndReboundBarriers.virial_gated_poynting_bkl_cancellation_and_ckn_trace_flux
  have _ := InviscidVirialTriaxialAndReboundBarriers.clock_harmonic_coincidence_and_synchronization_dilemma
  have _ := InviscidVirialTriaxialAndReboundBarriers.smooth_cubic_stagnation_rebound_and_radial_exchange
  have _ := InviscidVirialTriaxialAndReboundBarriers.nonlinear_triaxial_duality_all_beta_rdt_and_tidal_reversal
  have _ := InviscidVirialTriaxialAndReboundBarriers.inviscid_multigen_triaxial_frontier_dichotomy
  have _ := UnforcedCascadeBernsteinAndLambCorridor.divfree_3d_bernstein_stretching_constant_and_viscous_survival_wall
  have _ := UnforcedCascadeBernsteinAndLambCorridor.superexponential_cascade_five_fourths_impossibility_and_geometry_ceilings
  have _ := UnforcedCascadeBernsteinAndLambCorridor.visco_geometric_ckn_sandwich_and_quarter_power_roof
  have _ := UnforcedCascadeBernsteinAndLambCorridor.bilinear_lamb_work_invariance_and_cosigned_pressure_pumping
  have _ := UnforcedCascadeBernsteinAndLambCorridor.unforced_corridor_master_dichotomy_and_surviving_sliver_witness
  have _ := WaitTimeHeatDeathAndAdjointCorridor.wait_time_heat_death_and_preseeded_cascade_impossibility
  have _ := WaitTimeHeatDeathAndAdjointCorridor.active_quadratic_octave_ceiling_and_superexp_exclusion
  have _ := WaitTimeHeatDeathAndAdjointCorridor.triaxial_strain_advective_flux_reversal_and_biaxial_outflow_area
  have _ := WaitTimeHeatDeathAndAdjointCorridor.discrete_self_similar_renormalization_and_active_octave_corridor
  have _ := WaitTimeHeatDeathAndAdjointCorridor.triaxial_strain_algebraic_core
  have _ := ParentSkirtParetoAndRelativeDSSBarriers.harmonic_multipole_boundary_virial_and_parent_skirt_pareto
  have _ := ParentSkirtParetoAndRelativeDSSBarriers.leray_ball_energy_balance_and_gate_a_zoom_sign_flip
  have _ := ParentSkirtParetoAndRelativeDSSBarriers.relative_periodic_orbit_pythagorean_defect_and_so3_invariance
  have _ := ParentSkirtParetoAndRelativeDSSBarriers.ckn_subcritical_octave_decay_and_parent_skirt_master_dichotomy
  have _ := WholeSpaceLerayRPOAndNonPeriodicCascadeBarriers.leray_head_o3_invariance_parabolic_spike_and_positivity
  have _ := WholeSpaceLerayRPOAndNonPeriodicCascadeBarriers.leray_rpo_global_wavelength_pinning_heisenberg_and_enstrophy_gap
  have _ := WholeSpaceLerayRPOAndNonPeriodicCascadeBarriers.nonperiodic_logscale_parent_skirt_pareto_and_quiet_density
  have _ := WholeSpaceLerayRPOAndNonPeriodicCascadeBarriers.quiet_surface_advective_choke_and_needle_kurtosis_floor
  have _ := WholeSpaceESSLerayTurnoverAndNeedleBarriers.ess_l3_scaling_invariance_leray_rpo_exclusion_and_outer_skin_pinning
  have _ := WholeSpaceESSLerayTurnoverAndNeedleBarriers.nonperiodic_type1_pinning_and_chaotic_eddy_turnover_floor
  have _ := WholeSpaceESSLerayTurnoverAndNeedleBarriers.needle_surface_sobolev_viscous_cutoff_and_linear_density_transit_window
  have _ := WholeSpaceESSLerayTurnoverAndNeedleBarriers.three_seams_master_synthesis_and_clay_ab_sliver
  have _ := WeakL3ExcessEnergyAndRadiationBarriers.thm_137_weak_l3_excess_energy_and_beta_sign_dichotomy
  have _ := WeakL3ExcessEnergyAndRadiationBarriers.thm_137b_finite_rcut_excess_energy_balance_and_sign_reversal
  have _ := WeakL3ExcessEnergyAndRadiationBarriers.thm_138_excess_energy_variation_of_constants
  have _ := WeakL3ExcessEnergyAndRadiationBarriers.thm_138b_finite_rcut_voc_and_retreating_front_enstrophy
  have _ := WeakL3ExcessEnergyAndRadiationBarriers.thm_139_poloidal_backward_leray_radiation_integral
  have _ := WeakL3ExcessEnergyAndRadiationBarriers.thm_140_finite_rcut_adjoint_backward_leray_radiation_integrals
  have _ := WeakL3ExcessEnergyAndRadiationBarriers.thm_141_weak_l3_o3_rigidity_u2_leak_and_gs_separation
  have _ := WeakL3ExcessEnergyAndRadiationBarriers.module45_weak_l3_master_synthesis
  have _ := EverpresentWitnessSumOfSquares.thm_142_gaussian_sos_identities_and_spectral_gap_floor
  have _ := EverpresentWitnessSumOfSquares.thm_143_everpresent_witness_rpo_necessity_and_exponential_decay
  have _ := EverpresentWitnessSumOfSquares.thm_144_homogeneous_scaling_adversarial_lift_and_self_quenching
  have _ := EverpresentWitnessSumOfSquares.thm_module46_everpresent_witness_synthesis
  have _ := GerbePlebanskiOctonionBridge.thm_145_quantized_gerbe_holonomy_and_overlap_invariance
  have _ := GerbePlebanskiOctonionBridge.thm_146_plebanski_reality_condition_and_lorentzian_signature
  have _ := GerbePlebanskiOctonionBridge.thm_147_octonion_complex_structure_su3_split_and_triality_count
  have _ := GerbePlebanskiOctonionBridge.thm_module47_gerbe_plebanski_octonion_synthesis
  have _ := ChartLocalTypeIICascadeAndMultiGenPackingBarriers.thm_145_type_ii_local_sandwich_pareto_tightening_and_turnover_explosion
  have _ := ChartLocalTypeIICascadeAndMultiGenPackingBarriers.thm_146_subscale_internal_pinch_viscous_tax_and_dissipation_budget
  have _ := ChartLocalTypeIICascadeAndMultiGenPackingBarriers.thm_147_nonconcentric_pythagorean_drift_tax_and_multigen_telescoping
  have _ := ChartLocalTypeIICascadeAndMultiGenPackingBarriers.thm_148_multigen_quiet_packing_reynolds_floor_slip_and_outer_decay_extinction
  have _ := ChartLocalTypeIICascadeAndMultiGenPackingBarriers.thm_149_chart_local_seams_2_and_3_master_synthesis
  have _ := TowerNavierStokesHolonomyBridge.thm_150_exact_3d_linear_navier_stokes_vortex_stretching_criterion
  have _ := TowerNavierStokesHolonomyBridge.affine_galilean_momentum_exact
  have _ := TowerNavierStokesHolonomyBridge.thm_151_anisotropic_horizontal_strain_bearing_rate_and_gs1_obstruction
  have _ := TowerNavierStokesHolonomyBridge.thm_152_paired_return_exact_ns_and_nine_sixteenths_tower_holonomy
  have _ := TowerNavierStokesHolonomyBridge.thm_153_nonplanar_spherical_cap_holonomy_separation_and_carried_antipode
  have _ := TowerNavierStokesHolonomyBridge.thm_154_affine_flow_module46_sos_vanishing_and_moving_ball_energy_budget
  have _ := TowerNavierStokesHolonomyBridge.thm_155_module48_tower_navier_stokes_holonomy_master_synthesis
  have _ := @ContinuumReturnAndLinkedTrajectories.thm_156_local_linked_material_ode_trajectory_and_readout_equality.{0, 0}
  have _ := ContinuumReturnAndLinkedTrajectories.thm_157_transported_ray_determinant_overlap_and_angle_stability
  have _ := @ContinuumReturnAndLinkedTrajectories.schur_weighted_dissipation_matrix_bound.{0}
  have _ := ContinuumReturnAndLinkedTrajectories.thm_158_schur_complement_lp_duality_and_arrow_sylvester_barriers
  have _ := ContinuumReturnAndLinkedTrajectories.thm_159_noslip_144seed_launch_pressure_and_annular_curvature
  have _ := ContinuumReturnAndLinkedTrajectories.thm_160_conditional_continuum_return_deadlines_and_dyadic_rays
  have _ := ContinuumReturnAndLinkedTrajectories.thm_161_module49_continuum_return_and_linked_trajectories_master_synthesis
  refine ⟨PhysicalCarrierS13.toLinkedTower_admissible p hp hψ,
    PhysicalCarrierS13.toLinkedTower_anchor_eq p,
    PhysicalCarrierS13.decode7_encode7 p,
    HopfEquivariantS3.hopfQuotientK_circle_invariant q θ,
    (HopfEquivariantS3.hopfQuotientK_unit_pure q hq).2⟩

end F02NavierStokes
