/**
 * Pure, deterministic CDISS × Icosahedral Skill Vertices × Topological Chordability × Hopf Fibration kernel.
 *
 * Grounded in:
 * - Vendored Hopf Workshop v0.2 (`src/workshop/hopf.ts`): state(θ, φ, γ), northSection, southSection, hopf(z), holonomyAngle(θ)
 * - Regular icosahedron (12 vertices, 30 edges, 20 triangular faces, exact antipodal pairs v_k ↔ v_{11-k})
 * - Exact CDISS distribution metrics (`grok_cdiss/CONTRACT.md`): Total Variation (TV), base-2 √JS₂, and normalized entropy H/log₂12
 * - Relevance Realization opponent processing (Grip β: breadth ↔ focus) & participatory geodesic solid angle Ω_path
 * - First-principles topological obstruction: northSection vs southSection transition cocycle e^{iφ} (no global section!)
 * - Constitutional boundary (`DEC-GATE-01` / Helios invariants): geometry is inspectable evidence, never authorization.
 */
import {
  holonomyAngle,
  hopf,
  northSection,
  southSection,
  state,
  stereographic,
  type HopfZ,
  type Vec3,
} from "../../workshop/hopf.ts";

export interface SkillVertex {
  index: number;
  antipodeIndex: number;
  id: string;
  label: string;
  domain: string;
  position: Vec3;
  theta: number;
  phi: number;
}

const PHI = (1 + Math.sqrt(5)) / 2;
const INV_NORM = 1 / Math.hypot(1, PHI);
const LOG2_12 = Math.log2(12);
const STEREO_CLAMP = 5.5;

/**
 * Raw canonical 12 icosahedral vertices normalized to unit S² (y = vertical polar axis).
 * Ordered so index `k` and `11 - k` are exact antipodes (`v_k + v_{11-k} = 0`).
 */
const RAW_ICO_VERTS: readonly Vec3[] = [
  [0, PHI * INV_NORM, INV_NORM],     // 0  ↔ 11
  [0, PHI * INV_NORM, -INV_NORM],    // 1  ↔ 10
  [INV_NORM, 0, PHI * INV_NORM],     // 2  ↔ 9
  [-INV_NORM, 0, PHI * INV_NORM],    // 3  ↔ 8
  [PHI * INV_NORM, INV_NORM, 0],     // 4  ↔ 7
  [-PHI * INV_NORM, INV_NORM, 0],    // 5  ↔ 6
  [PHI * INV_NORM, -INV_NORM, 0],    // 6  ↔ 5
  [-PHI * INV_NORM, -INV_NORM, 0],   // 7  ↔ 4
  [INV_NORM, 0, -PHI * INV_NORM],    // 8  ↔ 3
  [-INV_NORM, 0, -PHI * INV_NORM],   // 9  ↔ 2
  [0, -PHI * INV_NORM, INV_NORM],    // 10 ↔ 1
  [0, -PHI * INV_NORM, -INV_NORM],   // 11 ↔ 0
];

const SKILL_META: readonly { id: string; label: string; domain: string }[] = [
  { id: "rationalist", label: "Rationalist", domain: "logic & proof" },
  { id: "ethicist", label: "Ethicist", domain: "constitutional bounds" },
  { id: "synthesizer", label: "Synthesizer", domain: "coherence & integration" },
  { id: "skeptic", label: "Skeptic", domain: "assumption audit" },
  { id: "strategist", label: "Strategist", domain: "pathways & tradeoffs" },
  { id: "historian", label: "Historian", domain: "precedent & memory" },
  { id: "technologist", label: "Technologist", domain: "systems & craft" },
  { id: "artist", label: "Artist", domain: "form & clarity" },
  { id: "futurist", label: "Futurist", domain: "long-horizon risk" },
  { id: "storyteller", label: "Storyteller", domain: "shared meaning" },
  { id: "economist", label: "Economist", domain: "resource stewardship" },
  { id: "critic", label: "Critic", domain: "red-team review" },
];

export const SKILL_VERTICES: readonly SkillVertex[] = RAW_ICO_VERTS.map((pos, index) => {
  const [x, y, z] = pos;
  const theta = Math.acos(Math.max(-1, Math.min(1, y)));
  const rawPhi = Math.atan2(z, x);
  const phi = rawPhi < 0 ? rawPhi + 2 * Math.PI : rawPhi;
  const meta = SKILL_META[index]!;
  return {
    index,
    antipodeIndex: 11 - index,
    id: meta.id,
    label: meta.label,
    domain: meta.domain,
    position: pos,
    theta,
    phi,
  };
});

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

/** Exact 30 undirected edges of the regular icosahedron (adjacent vertices have dot = 1/√5 ≈ 0.4472). */
export const ICOSAHEDRAL_EDGES: readonly (readonly [number, number])[] = (() => {
  const edges: [number, number][] = [];
  for (let i = 0; i < SKILL_VERTICES.length; i += 1) {
    for (let j = i + 1; j < SKILL_VERTICES.length; j += 1) {
      if (dot3(SKILL_VERTICES[i]!.position, SKILL_VERTICES[j]!.position) > 0.4) {
        edges.push([i, j]);
      }
    }
  }
  return edges;
})();

/** Exact 20 triangular faces (2-simplices) of the regular icosahedron. */
export const ICOSAHEDRAL_FACES: readonly (readonly [number, number, number])[] = (() => {
  const adj = Array.from({ length: 12 }, () => new Set<number>());
  for (const [u, v] of ICOSAHEDRAL_EDGES) {
    adj[u]!.add(v);
    adj[v]!.add(u);
  }
  const faces: [number, number, number][] = [];
  for (let i = 0; i < 12; i += 1) {
    for (let j = i + 1; j < 12; j += 1) {
      if (!adj[i]!.has(j)) continue;
      for (let k = j + 1; k < 12; k += 1) {
        if (adj[i]!.has(k) && adj[j]!.has(k)) {
          faces.push([i, j, k]);
        }
      }
    }
  }
  return faces;
})();

/** Exact Total Variation distance TV(p, q) = 0.5 * sum |p_i - q_i| ∈ [0, 1]. */
export function totalVariation(p: readonly number[], q: readonly number[]): number {
  let sum = 0;
  for (let i = 0; i < p.length; i += 1) {
    sum += Math.abs((p[i] ?? 0) - (q[i] ?? 0));
  }
  return 0.5 * sum;
}

/** Exact base-2 square-root Jensen–Shannon distance √JS₂(p, q) ∈ [0, 1]. */
export function jensenShannonBase2(p: readonly number[], q: readonly number[]): number {
  let js = 0;
  for (let i = 0; i < p.length; i += 1) {
    const pi = p[i] ?? 0;
    const qi = q[i] ?? 0;
    const m = 0.5 * (pi + qi);
    if (m <= 0) continue;
    if (pi > 0) js += 0.5 * pi * Math.log2(pi / m);
    if (qi > 0) js += 0.5 * qi * Math.log2(qi / m);
  }
  return Math.sqrt(Math.max(0, js));
}

/** Normalized Shannon entropy H(p) / log₂(12) ∈ [0, 1] (1 = full breadth, 0 = single-vertex lock). */
export function normalizedEntropy12(p: readonly number[]): number {
  let h = 0;
  for (let i = 0; i < p.length; i += 1) {
    const pi = p[i] ?? 0;
    if (pi > 0) h -= pi * Math.log2(pi);
  }
  return Math.max(0, Math.min(1, h / LOG2_12));
}

/** Exact signed solid angle of a spherical triangle (a, b, c) on unit S² via Van Oosterom–Strackee. */
export function sphericalTriangleSolidAngle(a: Vec3, b: Vec3, c: Vec3): number {
  const num = dot3(a, cross3(b, c));
  const den = 1 + dot3(a, b) + dot3(b, c) + dot3(c, a);
  return 2 * Math.atan2(num, den);
}

/**
 * Exact Gauss–Bonnet solid angle |Ω_path| ∈ [0, 2π] of a closed spherical polygon
 * formed by sequential unit vectors (fan triangulation from vertex 0).
 */
export function sphericalPolygonSolidAngle(points: readonly Vec3[]): number {
  if (points.length < 3) return 0;
  const p0 = points[0]!;
  let sum = 0;
  for (let i = 1; i < points.length - 1; i += 1) {
    sum += sphericalTriangleSolidAngle(p0, points[i]!, points[i + 1]!);
  }
  return Math.abs(sum);
}

function safeStereographic(z: HopfZ): Vec3 | null {
  try {
    const p = stereographic(z);
    return Math.hypot(p[0], p[1], p[2]) < STEREO_CLAMP ? p : null;
  } catch {
    return null;
  }
}

export interface CdissHopfSnapshot {
  /** Base point n = π(z) ∈ S² in Three.js Y-up coordinates, derived directly from hopf(z). */
  basePoint: Vec3;
  /** Stereographic projection of lifted state(θ, φ, γ) ∈ S³ into ℝ³ (null near pole). */
  liftedPoint: Vec3 | null;
  /** North local chart section northSection(θ, φ) on S¹ (singular at south pole). */
  northAnchor: Vec3 | null;
  /** South local chart section southSection(θ, φ) on S¹ (singular at north pole; differs by e^{iφ}). */
  southAnchor: Vec3 | null;
  /** Transition cocycle phase Δγ = φ in degrees between north and south local charts (winding number 1). */
  seamPhaseDeg: number;
  /** Exact Berry/Hopf holonomy Ω(θ) = π(1 − cos θ) in radians and degrees. */
  holonomyRad: number;
  holonomyDeg: number;
  /** Cosine projection ⟨n, v_k⟩ for each of the 12 icosahedral skill vertices. */
  projections: readonly number[];
  /** Normalized 12-skill CDISS distribution P(n; β) over the icosahedral vertices. */
  distribution: readonly number[];
  /** Nearest conscious skill vertex to n ∈ S². */
  nearestVertex: SkillVertex;
  /** Exact antipodal shadow vertex to n (nearest to −n; index = 11 − nearestVertex.index). */
  antipodalVertex: SkillVertex;
  /** Active vertices whose projection ⟨n, v_k⟩ ≥ chordThreshold. */
  activeVertexIndices: readonly number[];
  /** Suppressed shadow vertices whose projection ⟨n, v_k⟩ ≤ −chordThreshold. */
  shadowVertexIndices: readonly number[];
  /** Real icosahedral edges connecting two active vertices. */
  activeEdges: readonly (readonly [number, number])[];
  /** Real icosahedral edges connecting two suppressed shadow vertices. */
  shadowEdges: readonly (readonly [number, number])[];
  /** Real icosahedral triangular faces where all 3 vertices are active. */
  activeFaces: readonly (readonly [number, number, number])[];
  /** Connected components β₀ of the active chorded subgraph. */
  componentsBeta0: number;
  /** Topological chordability ratio: active chords / possible pairs among active vertices. */
  chordabilityRatio: number;
  /** CDISS Total Variation distance from balanced 12-skill constitutional reference. */
  cdissTV: number;
  /** CDISS base-2 √Jensen–Shannon distance from balanced 12-skill constitutional reference. */
  cdissSqrtJS2: number;
  /** Normalized Shannon entropy H(P)/log₂12 ∈ [0, 1] (opponent-processing breadth vs focus). */
  normalizedEntropy: number;
  /** Participatory geodesic polygon solid angle Ω_path (radians) and Berry phase Ω_path/2 (degrees). */
  pathSolidAngleRad: number;
  pathHolonomyDeg: number;
  /** Constitutional evidence summary (strictly informational; never grants permission). */
  constitutionalEvidence: {
    connectedCluster: boolean;
    multiSkillSupport: boolean;
    label: string;
  };
}

const UNIFORM_12 = Array.from({ length: 12 }, () => 1 / 12);

/**
 * Evaluate the complete, deterministic CDISS × Icosahedral × Hopf state for (theta, phi, gamma, τ, β, path).
 */
export function evaluateCdissHopfState(
  theta: number,
  phi: number,
  gamma: number,
  chordThreshold = 0.32,
  gripBeta = 2.6,
  pathIndices: readonly number[] = [],
): CdissHopfSnapshot {
  const clampedTheta = Math.max(0.05, Math.min(Math.PI - 0.05, theta));
  const clampedBeta = Math.max(0.4, Math.min(6.0, gripBeta));
  const z = state(clampedTheta, phi, gamma);

  // Single source of truth: derive Y-up basePoint directly from exact hopf(z) = [sinθ cosφ, sinθ sinφ, cosθ]
  const h = hopf(z);
  const basePoint: Vec3 = [h[0], h[2], h[1]];

  const liftedPoint = safeStereographic(z);
  const northAnchor = safeStereographic(northSection(clampedTheta, phi));
  const southAnchor = safeStereographic(southSection(clampedTheta, phi));
  const normPhi = ((phi % (2 * Math.PI)) + 2 * Math.PI) % (2 * Math.PI);
  const seamPhaseDeg = (normPhi * 180) / Math.PI;

  const holonomyRad = holonomyAngle(clampedTheta);
  const holonomyDeg = (holonomyRad * 180) / Math.PI;

  const projections = SKILL_VERTICES.map((v) => dot3(basePoint, v.position));

  // Relevance Realization opponent-processing softmax with user-adjustable Grip β (Breadth ↔ Focus)
  const maxP = Math.max(...projections);
  const weights = projections.map((p) => Math.exp(clampedBeta * (p - maxP)));
  const sumW = weights.reduce((a, b) => a + b, 0);
  const distribution = weights.map((w) => w / sumW);

  let bestIdx = 0;
  for (let i = 1; i < projections.length; i += 1) {
    if (projections[i]! > projections[bestIdx]!) bestIdx = i;
  }
  const nearestVertex = SKILL_VERTICES[bestIdx]!;
  const antipodalVertex = SKILL_VERTICES[nearestVertex.antipodeIndex]!;

  const activeSet = new Set<number>();
  const shadowSet = new Set<number>();
  projections.forEach((p, idx) => {
    if (p >= chordThreshold) activeSet.add(idx);
    if (p <= -chordThreshold) shadowSet.add(idx);
  });
  const activeVertexIndices = [...activeSet];
  const shadowVertexIndices = [...shadowSet];

  const activeEdges = ICOSAHEDRAL_EDGES.filter(([u, v]) => activeSet.has(u) && activeSet.has(v));
  const shadowEdges = ICOSAHEDRAL_EDGES.filter(([u, v]) => shadowSet.has(u) && shadowSet.has(v));
  const activeFaces = ICOSAHEDRAL_FACES.filter(
    ([a, b, c]) => activeSet.has(a) && activeSet.has(b) && activeSet.has(c),
  );

  // Connected components β₀ on the induced active subgraph
  const adj = new Map<number, number[]>();
  for (const v of activeVertexIndices) adj.set(v, []);
  for (const [u, v] of activeEdges) {
    adj.get(u)!.push(v);
    adj.get(v)!.push(u);
  }
  const visited = new Set<number>();
  let componentsBeta0 = 0;
  for (const v of activeVertexIndices) {
    if (visited.has(v)) continue;
    componentsBeta0 += 1;
    const queue = [v];
    visited.add(v);
    while (queue.length > 0) {
      const cur = queue.pop()!;
      for (const nxt of adj.get(cur) ?? []) {
        if (!visited.has(nxt)) {
          visited.add(nxt);
          queue.push(nxt);
        }
      }
    }
  }

  const nAct = activeVertexIndices.length;
  const maxPairs = (nAct * (nAct - 1)) / 2;
  const chordabilityRatio = maxPairs > 0 ? activeEdges.length / maxPairs : 0;

  const cdissTV = totalVariation(distribution, UNIFORM_12);
  const cdissSqrtJS2 = jensenShannonBase2(distribution, UNIFORM_12);
  const normalizedEntropy = normalizedEntropy12(distribution);

  const pathPoints = pathIndices
    .map((idx) => SKILL_VERTICES[idx]?.position)
    .filter((p): p is Vec3 => Boolean(p));
  const pathSolidAngleRad = sphericalPolygonSolidAngle(pathPoints);
  const pathHolonomyDeg = ((pathSolidAngleRad * 0.5) * 180) / Math.PI;

  const connectedCluster = nAct >= 2 && componentsBeta0 === 1 && activeEdges.length >= 1;
  const multiSkillSupport = nAct >= 3 && activeFaces.length >= 1;
  const label = multiSkillSupport
    ? "Chorded simplex · evidence only (human ratification required)"
    : connectedCluster
      ? "Connected chord · partial support (not permission)"
      : "Isolated vertex · unchorded (not permission)";

  return {
    basePoint,
    liftedPoint,
    northAnchor,
    southAnchor,
    seamPhaseDeg,
    holonomyRad,
    holonomyDeg,
    projections,
    distribution,
    nearestVertex,
    antipodalVertex,
    activeVertexIndices,
    shadowVertexIndices,
    activeEdges,
    shadowEdges,
    activeFaces,
    componentsBeta0,
    chordabilityRatio,
    cdissTV,
    cdissSqrtJS2,
    normalizedEntropy,
    pathSolidAngleRad,
    pathHolonomyDeg,
    constitutionalEvidence: {
      connectedCluster,
      multiSkillSupport,
      label,
    },
  };
}
