/**
 * 4-Section Tetrahedral Meet-Lattice (L, ∧) & Čech Descent Kernel on S² → S³
 *
 * The minimal Leray good cover of S² consists of 4 open hemispheres
 * U_i = { n ∈ S² : n · c_i > 0 } centered at the vertices of a regular tetrahedron
 * c_1, c_2, c_3, c_4 with ∑ c_i = 0.
 *
 * Under meet (∧ = ∩), they generate a 15-element meet-semilattice:
 *   - 4 local charts U_i (each carrying a smooth local Hopf section s_i : U_i → S³)
 *   - 6 pairwise meets U_ij = U_i ∧ U_j (carrying U(1) transition maps g_ij)
 *   - 4 triple meets U_ijk = U_i ∧ U_j ∧ U_k (enforcing the 1-cocycle g_ij g_jk g_ki = 1)
 *   - 1 empty quadruple meet ⊥ = U_1 ∧ U_2 ∧ U_3 ∧ U_4 = ∅ (hollow center ⟹ c₁ ≠ 0)
 */

export type Vec3 = readonly [number, number, number];
export type Complex = readonly [number, number]; // [re, im]
export type Spinor2 = readonly [Complex, Complex]; // [z0, z1] ∈ S³ ⊂ ℂ²

export type MeetLatticeRegime = "genuine" | "too-loose" | "too-tight";

export interface TetraChart {
  readonly index: number;
  readonly id: string; // "U1" .. "U4"
  readonly label: string;
  readonly pole: Vec3;
  readonly color: string;
}

export interface PairwiseMeetSpec {
  readonly id: string; // "U12" .. "U34"
  readonly i: number;
  readonly j: number;
}

export interface TripleMeetSpec {
  readonly id: string; // "U123" .. "U234"
  readonly i: number;
  readonly j: number;
  readonly k: number;
  readonly opposite: number;
}

export interface PairwiseMeetState {
  readonly id: string;
  readonly i: number;
  readonly j: number;
  readonly active: boolean;
  /** Exact U(1) transition phase arg(g_ij) ∈ (-π, π] in radians (0 when inactive). */
  readonly phaseRad: number;
  readonly gij: Complex;
}

export interface TripleMeetState {
  readonly id: string;
  readonly i: number;
  readonly j: number;
  readonly k: number;
  readonly active: boolean;
  /** Cocycle defect |arg(g_ij g_jk g_ki)| in radians (0 in genuine mode). */
  readonly defectRad: number;
  readonly coherent: boolean;
}

export interface MeetLatticeEvaluation {
  readonly regime: MeetLatticeRegime;
  /** Coherence window ratio ρ = τ_coh / τ_trans ∈ [0.2, 2.0]. */
  readonly coherenceRatio: number;
  /** Focus point n ∈ S². */
  readonly focus: Vec3;
  /** Chart memberships n · c_i > 0 (or all 4 forced true in too-tight mode). */
  readonly activeCharts: readonly boolean[];
  readonly activeChartCount: number;
  /** True iff ⋀_{i=1}^4 U_i = ∅ is preserved (false when global section is forced). */
  readonly quadrupleMeetEmpty: boolean;
  readonly pairwiseMeets: readonly PairwiseMeetState[];
  readonly activePairwiseCount: number;
  readonly tripleMeets: readonly TripleMeetState[];
  readonly activeTripleCount: number;
  /** Max Čech 1-cocycle phase defect across triple meets in radians. */
  readonly maxCocycleDefectRad: number;
  /** True iff all triple meets stay coherent and τ_coh ≥ τ_trans without flattening. */
  readonly exactDescentHolds: boolean;
  /** Effective surviving Hopf holonomy Ω_eff in radians (flattened to 0 in too-tight mode). */
  readonly survivingHolonomyRad: number;
  /** Raw Hopf holonomy Ω(θ) = π(1 − cos θ) before any regime collapse. */
  readonly rawHolonomyRad: number;
  readonly statusLabel: string;
  readonly statusDetail: string;
}

const INV_SQRT3 = 1 / Math.sqrt(3);

export const TETRA_CHARTS: readonly TetraChart[] = [
  {
    index: 0,
    id: "U1",
    label: "Chart U₁",
    pole: [INV_SQRT3, INV_SQRT3, INV_SQRT3],
    color: "#5eead4",
  },
  {
    index: 1,
    id: "U2",
    label: "Chart U₂",
    pole: [INV_SQRT3, -INV_SQRT3, -INV_SQRT3],
    color: "#38bdf8",
  },
  {
    index: 2,
    id: "U3",
    label: "Chart U₃",
    pole: [-INV_SQRT3, INV_SQRT3, -INV_SQRT3],
    color: "#f59e0b",
  },
  {
    index: 3,
    id: "U4",
    label: "Chart U₄",
    pole: [-INV_SQRT3, -INV_SQRT3, INV_SQRT3],
    color: "#c084fc",
  },
];

export const PAIRWISE_MEETS: readonly PairwiseMeetSpec[] = [
  { id: "U12", i: 0, j: 1 },
  { id: "U13", i: 0, j: 2 },
  { id: "U14", i: 0, j: 3 },
  { id: "U23", i: 1, j: 2 },
  { id: "U24", i: 1, j: 3 },
  { id: "U34", i: 2, j: 3 },
];

export const TRIPLE_MEETS: readonly TripleMeetSpec[] = [
  { id: "U123", i: 0, j: 1, k: 2, opposite: 3 },
  { id: "U124", i: 0, j: 1, k: 3, opposite: 2 },
  { id: "U134", i: 0, j: 2, k: 3, opposite: 1 },
  { id: "U234", i: 1, j: 2, k: 3, opposite: 0 },
];

// --- Complex & SU(2) helpers ---

function cMul(a: Complex, b: Complex): Complex {
  return [a[0] * b[0] - a[1] * b[1], a[0] * b[1] + a[1] * b[0]];
}

function cConj(a: Complex): Complex {
  return [a[0], -a[1]];
}

function cAdd(a: Complex, b: Complex): Complex {
  return [a[0] + b[0], a[1] + b[1]];
}

function cPhase(a: Complex): number {
  return Math.atan2(a[1], a[0]);
}

function dot3(a: Vec3, b: Vec3): number {
  return a[0] * b[0] + a[1] * b[1] + a[2] * b[2];
}

function cross3(a: Vec3, b: Vec3): Vec3 {
  return [
    a[1] * b[2] - a[2] * b[1],
    a[2] * b[0] - a[0] * b[2],
    a[0] * b[1] - a[1] * b[0],
  ];
}

function norm3(a: Vec3): number {
  return Math.hypot(a[0], a[1], a[2]);
}

interface Su2Matrix {
  readonly a: Complex; // top-left
  readonly b: Complex; // top-right
  readonly c: Complex; // bottom-left = -conj(b)
  readonly d: Complex; // bottom-right = conj(a)
  readonly so3Inv: readonly [Vec3, Vec3, Vec3]; // rows of SO(3)(R^-1)
}

/**
 * Construct an SU(2) rotation R_i that maps +z = (0,0,1) to unit pole p ∈ S²
 * via rotation around axis (+z × p) by angle arccos(p_z).
 */
function buildChartRotation(pole: Vec3): Su2Matrix {
  const zAxis: Vec3 = [0, 0, 1];
  const cosAngle = Math.max(-1, Math.min(1, pole[2]));
  const angle = Math.acos(cosAngle);
  const rawAxis = cross3(zAxis, pole);
  const axisLen = norm3(rawAxis);
  const u: Vec3 =
    axisLen > 1e-9 ? [rawAxis[0] / axisLen, rawAxis[1] / axisLen, rawAxis[2] / axisLen] : [1, 0, 0];

  const half = angle / 2;
  const ch = Math.cos(half);
  const sh = Math.sin(half);

  // R = cos(α/2) I - i sin(α/2) (u·σ)
  // σ_x = [[0,1],[1,0]], σ_y = [[0,-i],[i,0]], σ_z = [[1,0],[0,-1]]
  const a: Complex = [ch, -sh * u[2]];
  const b: Complex = [-sh * u[1], -sh * u[0]];
  const c: Complex = [sh * u[1], -sh * u[0]];
  const d: Complex = [ch, sh * u[2]];

  // Rodrigues formula for SO(3)(R^-1): rotate by -angle around u
  const ca = Math.cos(-angle);
  const sa = Math.sin(-angle);
  const oc = 1 - ca;
  const [ux, uy, uz] = u;
  const so3Inv: readonly [Vec3, Vec3, Vec3] = [
    [ca + ux * ux * oc, ux * uy * oc - uz * sa, ux * uz * oc + uy * sa],
    [uy * ux * oc + uz * sa, ca + uy * uy * oc, uy * uz * oc - ux * sa],
    [uz * ux * oc - uy * sa, uz * uy * oc + ux * sa, ca + uz * uz * oc],
  ];

  return { a, b, c, d, so3Inv };
}

const CHART_ROTATIONS: readonly Su2Matrix[] = TETRA_CHARTS.map((ch) =>
  buildChartRotation(ch.pole),
);

function applyMat3(m: readonly [Vec3, Vec3, Vec3], v: Vec3): Vec3 {
  return [dot3(m[0], v), dot3(m[1], v), dot3(m[2], v)];
}

function applySu2(R: Su2Matrix, s: Spinor2): Spinor2 {
  const z0 = cAdd(cMul(R.a, s[0]), cMul(R.b, s[1]));
  const z1 = cAdd(cMul(R.c, s[0]), cMul(R.d, s[1]));
  return [z0, z1];
}

/**
 * Standard Pauli-spinor Hopf projection π : S³ → S²:
 *   π(z0, z1) = ⟨s|σ|s⟩ = (2 Re(z0* z1), 2 Im(z0* z1), |z0|² - |z1|²)
 * Intertwines SU(2) rotation R = exp(-i (α/2) u·σ) with SO(3) rotation by +α around u.
 */
export function hopfProject(s: Spinor2): Vec3 {
  const [z0, z1] = s;
  const z0cz1 = cMul(cConj(z0), z1);
  const n0 = z0[0] * z0[0] + z0[1] * z0[1];
  const n1 = z1[0] * z1[0] + z1[1] * z1[1];
  return [2 * z0cz1[0], 2 * z0cz1[1], n0 - n1];
}

/**
 * Smooth north-hemisphere local Hopf section s_N(n') ∈ S³ for n'_z > -1.
 * Satisfies π(s_N(n')) = n' identically.
 */
function northLocalSection(nPrime: Vec3): Spinor2 {
  const z = Math.max(-0.999999, Math.min(1, nPrime[2]));
  const cosHalf = Math.sqrt(Math.max(0, (1 + z) / 2));
  const sinHalf = Math.sqrt(Math.max(0, (1 - z) / 2));
  const phi = Math.atan2(nPrime[1], nPrime[0]);
  // π(cos(θ/2), sin(θ/2) e^{+iφ}) = (sinθ cosφ, sinθ sinφ, cosθ)
  return [
    [cosHalf, 0],
    [sinHalf * Math.cos(phi), sinHalf * Math.sin(phi)],
  ];
}

/**
 * Evaluate the smooth local Hopf section s_i(n) ∈ S³ for tetrahedral chart U_i.
 * Smooth everywhere on U_i = { n ∈ S² : n · c_i > 0 } (in fact on S² \ {-c_i}).
 */
export function evaluateLocalSection(chartIndex: number, focus: Vec3): Spinor2 {
  const R = CHART_ROTATIONS[chartIndex]!;
  const localN = applyMat3(R.so3Inv, focus);
  const localS = northLocalSection(localN);
  return applySu2(R, localS);
}

/**
 * Exact U(1) transition function g_ij(n) = ⟨s_i(n), s_j(n)⟩_{ℂ²}
 * such that s_j(n) = s_i(n) · g_ij(n) on the Hopf fiber π⁻¹(n).
 */
export function evaluateTransitionGij(i: number, j: number, focus: Vec3): Complex {
  const si = evaluateLocalSection(i, focus);
  const sj = evaluateLocalSection(j, focus);
  const g = cAdd(cMul(cConj(si[0]), sj[0]), cMul(cConj(si[1]), sj[1]));
  const mag = Math.hypot(g[0], g[1]) || 1;
  return [g[0] / mag, g[1] / mag];
}

/**
 * Unit sphere focus vector from (theta, phi).
 */
export function focusFromAngles(theta: number, phi: number): Vec3 {
  return [Math.sin(theta) * Math.cos(phi), Math.sin(theta) * Math.sin(phi), Math.cos(theta)];
}

/**
 * Evaluate the full 15-element 4-section tetrahedral meet-lattice at (theta, phi)
 * under the chosen regime and coherence window ratio ρ = τ_coh / τ_trans.
 */
export function evaluateMeetLattice(
  theta: number,
  phi: number,
  regime: MeetLatticeRegime,
  coherenceRatio: number,
): MeetLatticeEvaluation {
  const focus = focusFromAngles(theta, phi);
  const clampedRatio = Math.max(0.2, Math.min(2.0, coherenceRatio));
  const rawHolonomyRad = Math.PI * (1 - Math.cos(theta));

  // Effective regime: if user drags coherenceRatio < 1.0 in genuine mode,
  // it naturally enters the cocycle-tear (too-loose) zone; if regime is explicitly
  // set to too-loose, cap effective ratio below 1.
  const effectiveRatio =
    regime === "too-loose" ? Math.min(clampedRatio, 0.72) : clampedRatio;
  const effectiveRegime: MeetLatticeRegime =
    regime === "too-tight"
      ? "too-tight"
      : effectiveRatio < 1.0
        ? "too-loose"
        : "genuine";

  // True tetrahedral open hemisphere membership: n · c_i > 0
  // Because ∑ c_i = 0, at least 1 and at most 3 are true (never all 4!).
  const trueActive = TETRA_CHARTS.map((ch) => dot3(focus, ch.pole) > 1e-12);
  const activeCharts =
    effectiveRegime === "too-tight" ? [true, true, true, true] : trueActive;
  const activeChartCount = activeCharts.filter(Boolean).length;
  const quadrupleMeetEmpty = effectiveRegime !== "too-tight";

  // Frustration amplitude when τ_coh < τ_trans (too-loose regime)
  const tearSeverity =
    effectiveRegime === "too-loose" ? Math.min(1, (1.0 - effectiveRatio) / 0.8) : 0;

  const pairwiseMeets: PairwiseMeetState[] = PAIRWISE_MEETS.map((spec, idx) => {
    const active = activeCharts[spec.i]! && activeCharts[spec.j]!;
    if (!active) {
      return { id: spec.id, i: spec.i, j: spec.j, active: false, phaseRad: 0, gij: [1, 0] };
    }
    if (effectiveRegime === "too-tight") {
      // Forced global section trivializes all transition maps to identity
      return { id: spec.id, i: spec.i, j: spec.j, active: true, phaseRad: 0, gij: [1, 0] };
    }
    const baseG = evaluateTransitionGij(spec.i, spec.j, focus);
    const basePhase = cPhase(baseG);
    // In too-loose mode, asymmetric phase slip breaks the triple-meet cocycle
    const slip = effectiveRegime === "too-loose" ? tearSeverity * 0.65 * (idx % 2 === 0 ? 1 : -0.6) : 0;
    const phaseRad = Math.atan2(Math.sin(basePhase + slip), Math.cos(basePhase + slip));
    return {
      id: spec.id,
      i: spec.i,
      j: spec.j,
      active: true,
      phaseRad,
      gij: [Math.cos(phaseRad), Math.sin(phaseRad)],
    };
  });

  const pairLookup = new Map<string, PairwiseMeetState>();
  for (const pm of pairwiseMeets) {
    pairLookup.set(`${pm.i}-${pm.j}`, pm);
  }
  const getG = (a: number, b: number): Complex => {
    if (a < b) return pairLookup.get(`${a}-${b}`)?.gij ?? [1, 0];
    const rev = pairLookup.get(`${b}-${a}`)?.gij ?? [1, 0];
    return cConj(rev);
  };

  let maxCocycleDefectRad = 0;
  const tripleMeets: TripleMeetState[] = TRIPLE_MEETS.map((spec) => {
    const active =
      activeCharts[spec.i]! && activeCharts[spec.j]! && activeCharts[spec.k]!;
    if (!active) {
      return {
        id: spec.id,
        i: spec.i,
        j: spec.j,
        k: spec.k,
        active: false,
        defectRad: 0,
        coherent: true,
      };
    }
    const prod = cMul(cMul(getG(spec.i, spec.j), getG(spec.j, spec.k)), getG(spec.k, spec.i));
    const defectRad = Math.abs(cPhase(prod));
    if (defectRad > maxCocycleDefectRad) maxCocycleDefectRad = defectRad;
    return {
      id: spec.id,
      i: spec.i,
      j: spec.j,
      k: spec.k,
      active: true,
      defectRad,
      coherent: defectRad < 1e-4,
    };
  });

  const activePairwiseCount = pairwiseMeets.filter((p) => p.active).length;
  const activeTripleCount = tripleMeets.filter((t) => t.active).length;

  const exactDescentHolds =
    effectiveRegime === "genuine" && quadrupleMeetEmpty && maxCocycleDefectRad < 1e-4;

  const survivingHolonomyRad =
    effectiveRegime === "too-tight"
      ? 0
      : effectiveRegime === "too-loose"
        ? rawHolonomyRad * Math.max(0, 1 - tearSeverity * 0.85)
        : rawHolonomyRad;

  let statusLabel: string;
  let statusDetail: string;
  if (effectiveRegime === "genuine") {
    statusLabel = "Exact Descent · Hollow Center";
    statusDetail =
      "⋀⁴ Uᵢ = ∅ preserved; all active pairwise & triple meets satisfy gᵢⱼgⱼₖgₖᵢ = 1 long enough for Berry/Hopf phase γ_Hopf(θ) = π(1−cosθ) to lock in.";
  } else if (effectiveRegime === "too-loose") {
    statusLabel =
      activeTripleCount > 0
        ? "Cocycle Slip · Čech 2-Cochain Defect"
        : "Coherence Below Threshold · 2-Chart Overlap";
    statusDetail =
      activeTripleCount > 0
        ? "τ_coh < τ_trans: asymmetric phase slip breaks the triple-meet 1-cocycle (δgᵢⱼₖ ≠ 1), fracturing the equalizer before descent closes."
        : "τ_coh < τ_trans: no triple meet is active at this focus point (|δgᵢⱼₖ| = 0° locally), though pairwise transitions carry phase slip.";
  } else {
    statusLabel = "Flattened · Global Section Forced";
    statusDetail =
      "⋀⁴ Uᵢ ≠ ∅ fills the hollow tetrahedron (∂Δ³ → Δ³); nerve contracts, killing |c₁| and flattening surviving Hopf phase to 0°.";
  }

  return {
    regime: effectiveRegime,
    coherenceRatio: effectiveRatio,
    focus,
    activeCharts,
    activeChartCount,
    quadrupleMeetEmpty,
    pairwiseMeets,
    activePairwiseCount,
    tripleMeets,
    activeTripleCount,
    maxCocycleDefectRad,
    exactDescentHolds,
    survivingHolonomyRad,
    rawHolonomyRad,
    statusLabel,
    statusDetail,
  };
}
