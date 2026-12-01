/**
 * Pure, deterministic CDISS × Icosahedral Skill Vertices × Topological Chordability × Hopf Fibration kernel.
 *
 * Grounded in:
 * - Vendored Hopf Workshop v0.2 (`src/workshop/hopf.ts`): state(θ, φ, γ) ∈ S³ → hopf(z) ∈ S², holonomyAngle(θ) = π(1 − cos θ)
 * - Regular icosahedron (12 vertices, 30 edges, 20 triangular faces) mapped to the 12 Sphere/Metacanon deliberation skills
 * - Exact CDISS distribution metrics (`grok_cdiss/CONTRACT.md`): Total Variation (TV) and base-2 √Jensen–Shannon (√JS₂)
 * - Constitutional boundary (`DEC-GATE-01` / Helios invariants): geometry is inspectable evidence, never authorization.
 */
import {
  holonomyAngle,
  hopf,
  state,
  stereographic,
  type Vec3,
} from "../../workshop/hopf.ts";

export interface SkillVertex {
  index: number;
  id: string;
  label: string;
  domain: string;
  position: Vec3;
  theta: number;
  phi: number;
}

const PHI = (1 + Math.sqrt(5)) / 2;
const INV_NORM = 1 / Math.hypot(1, PHI);

/** Raw canonical 12 icosahedral vertices normalized to unit S² (y = vertical polar axis). */
const RAW_ICO_VERTS: readonly Vec3[] = [
  [0, PHI * INV_NORM, INV_NORM],
  [0, PHI * INV_NORM, -INV_NORM],
  [INV_NORM, 0, PHI * INV_NORM],
  [-INV_NORM, 0, PHI * INV_NORM],
  [PHI * INV_NORM, INV_NORM, 0],
  [-PHI * INV_NORM, INV_NORM, 0],
  [PHI * INV_NORM, -INV_NORM, 0],
  [-PHI * INV_NORM, -INV_NORM, 0],
  [INV_NORM, 0, -PHI * INV_NORM],
  [-INV_NORM, 0, -PHI * INV_NORM],
  [0, -PHI * INV_NORM, INV_NORM],
  [0, -PHI * INV_NORM, -INV_NORM],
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

/**
 * Exact Total Variation distance TV(p, q) = 0.5 * sum |p_i - q_i| ∈ [0, 1].
 * Matches `grok_cdiss/CONTRACT.md`.
 */
export function totalVariation(p: readonly number[], q: readonly number[]): number {
  let sum = 0;
  for (let i = 0; i < p.length; i += 1) {
    sum += Math.abs((p[i] ?? 0) - (q[i] ?? 0));
  }
  return 0.5 * sum;
}

/**
 * Exact base-2 square-root Jensen–Shannon distance √JS₂(p, q) ∈ [0, 1].
 * Matches SciPy `jensenshannon(..., base=2)` and `grok_cdiss/CONTRACT.md`.
 */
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

export interface CdissHopfSnapshot {
  /** Base point n = π(z) ∈ S² in Three.js Y-up coordinates (x, y, z). */
  basePoint: Vec3;
  /** Exact Hopf map output from src/workshop/hopf.ts (x, y, z_hopf). */
  hopfVector: Vec3;
  /** Stereographic projection of lifted state(θ, φ, γ) ∈ S³ into ℝ³ (null near pole). */
  liftedPoint: Vec3 | null;
  /** Exact Berry/Hopf holonomy Ω(θ) = π(1 − cos θ) in radians. */
  holonomyRad: number;
  holonomyDeg: number;
  /** Cosine projection ⟨n, v_k⟩ for each of the 12 icosahedral skill vertices. */
  projections: readonly number[];
  /** Normalized 12-skill CDISS distribution P(n) over the icosahedral vertices. */
  distribution: readonly number[];
  /** Nearest skill vertex to the current state vector. */
  nearestVertex: SkillVertex;
  /** Active vertices whose projection ⟨n, v_k⟩ ≥ chordThreshold. */
  activeVertexIndices: readonly number[];
  /** Real icosahedral edges connecting two active vertices. */
  activeEdges: readonly (readonly [number, number])[];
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
  /** Constitutional evidence summary (strictly informational; never grants permission). */
  constitutionalEvidence: {
    connectedCluster: boolean;
    multiSkillSupport: boolean;
    label: string;
  };
}

const UNIFORM_12 = Array.from({ length: 12 }, () => 1 / 12);

/**
 * Evaluate the complete, deterministic CDISS × Icosahedral × Hopf state for (theta, phi, gamma).
 */
export function evaluateCdissHopfState(
  theta: number,
  phi: number,
  gamma: number,
  chordThreshold = 0.32,
): CdissHopfSnapshot {
  const clampedTheta = Math.max(0.05, Math.min(Math.PI - 0.05, theta));
  const z = state(clampedTheta, phi, gamma);
  const hopfVector = hopf(z);
  // Map mathematical (x, y, z_pole) to Three.js Y-up (x, y_pole, z)
  const basePoint: Vec3 = [
    Math.sin(clampedTheta) * Math.cos(phi),
    Math.cos(clampedTheta),
    Math.sin(clampedTheta) * Math.sin(phi),
  ];

  let liftedPoint: Vec3 | null = null;
  try {
    const raw = stereographic(z);
    if (Math.hypot(raw[0], raw[1], raw[2]) < 12) {
      liftedPoint = raw;
    }
  } catch {
    liftedPoint = null;
  }

  const holonomyRad = holonomyAngle(clampedTheta);
  const holonomyDeg = (holonomyRad * 180) / Math.PI;

  const projections = SKILL_VERTICES.map((v) => dot3(basePoint, v.position));

  // Softmax concentration β = 2.6 converts geometric projections into a smooth 12-skill distribution
  const beta = 2.6;
  const maxP = Math.max(...projections);
  const weights = projections.map((p) => Math.exp(beta * (p - maxP)));
  const sumW = weights.reduce((a, b) => a + b, 0);
  const distribution = weights.map((w) => w / sumW);

  let bestIdx = 0;
  for (let i = 1; i < projections.length; i += 1) {
    if (projections[i]! > projections[bestIdx]!) bestIdx = i;
  }
  const nearestVertex = SKILL_VERTICES[bestIdx]!;

  const activeSet = new Set<number>();
  projections.forEach((p, idx) => {
    if (p >= chordThreshold) activeSet.add(idx);
  });
  const activeVertexIndices = [...activeSet];

  const activeEdges = ICOSAHEDRAL_EDGES.filter(([u, v]) => activeSet.has(u) && activeSet.has(v));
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

  const connectedCluster = nAct >= 2 && componentsBeta0 === 1 && activeEdges.length >= 1;
  const multiSkillSupport = nAct >= 3 && activeFaces.length >= 1;
  const label = multiSkillSupport
    ? "Chorded simplex · evidence only (human ratification required)"
    : connectedCluster
      ? "Connected chord · partial support (not permission)"
      : "Isolated vertex · unchorded (not permission)";

  return {
    basePoint,
    hopfVector,
    liftedPoint,
    holonomyRad,
    holonomyDeg,
    projections,
    distribution,
    nearestVertex,
    activeVertexIndices,
    activeEdges,
    activeFaces,
    componentsBeta0,
    chordabilityRatio,
    cdissTV,
    cdissSqrtJS2,
    constitutionalEvidence: {
      connectedCluster,
      multiSkillSupport,
      label,
    },
  };
}
