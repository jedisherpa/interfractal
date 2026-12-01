/**
 * Pure, deterministic 11:11 (671.0 second) algorithmic choreography for the 3D Hopf Dragon.
 *
 * Structure: 11 movements × 61.0 seconds each = 671.0 seconds (11m 11s) EXACTLY.
 * Every movement is a smooth, continuous, seekable mathematical function of t ∈ [0, 671]:
 * - (θ, φ, γ) on the Hopf bundle S³ → S²
 * - Optimal grip β ∈ [0.4, 6.0] (breadth ↔ focus)
 * - Topological chord threshold τ ∈ [0.15, 0.65]
 * - Camera orbit coordinates (yaw, pitch, radius)
 * - Exact geodesic interpolation along the 12 canonical icosahedral skill vertices
 */
import { SKILL_VERTICES } from "./cdiss-hopf-model.ts";
import type { Vec3 } from "../../workshop/hopf.ts";

export const DRAGON_SEQUENCE_DURATION_SEC = 671; // 11 minutes 11 seconds
export const MOVEMENT_DURATION_SEC = 61; // 11 × 61s = 671s

export interface DragonMovement {
  index: number;
  startSec: number;
  endSec: number;
  title: string;
  subtitle: string;
}

export const DRAGON_MOVEMENTS: readonly DragonMovement[] = [
  { index: 0,  startSec: 0,   endSec: 61,  title: "01 · Stillness & Awakening",        subtitle: "Rationalist v0 · fiber gauge γ wakes on S¹" },
  { index: 1,  startSec: 61,  endSec: 122, title: "02 · First Chorded Simplex",        subtitle: "Geodesic triad v0 → v1 → v2 · emerald wings unfold" },
  { index: 2,  startSec: 122, endSec: 183, title: "03 · Antipodal Shadow",             subtitle: "Equatorial Skeptic ↔ Futurist · interlocked fibers" },
  { index: 3,  startSec: 183, endSec: 244, title: "04 · Dual-Chart Seam e^{iφ}",       subtitle: "360° azimuthal winding · no global section" },
  { index: 4,  startSec: 244, endSec: 305, title: "05 · Northern Crown Circuit",       subtitle: "6-vertex northern icosahedral tour" },
  { index: 5,  startSec: 305, endSec: 366, title: "06 · Optimal Grip Opponent Sweep",  subtitle: "Grip β breath (breadth 98% ↔ laser focus)" },
  { index: 6,  startSec: 366, endSec: 427, title: "07 · Equatorial Holonomy Loop",     subtitle: "Parallel transport Ω(π/2) = 180° shift on S¹" },
  { index: 7,  startSec: 427, endSec: 488, title: "08 · Southern Shadow Inversion",    subtitle: "Diving below equator · shadow becomes focus" },
  { index: 8,  startSec: 488, endSec: 549, title: "09 · Chordability Crystallization",  subtitle: "Threshold τ sweep · wings condense & bloom" },
  { index: 9,  startSec: 549, endSec: 610, title: "10 · 12-Vertex Hamiltonian Tour",   subtitle: "Unbroken geodesic circuit across all 12 skills" },
  { index: 10, startSec: 610, endSec: 671, title: "11 · Constitutional Stillness",     subtitle: "Return to v0 · balanced evidence, zero spin" },
];

export interface DragonSequenceFrame {
  tSec: number;
  movement: DragonMovement;
  localProgress: number;
  theta: number;
  phi: number;
  gamma: number;
  gripBeta: number;
  chordThreshold: number;
  wingSpread: number;
  cameraYaw: number;
  cameraPitch: number;
  cameraRadius: number;
}

function smoothstep(u: number): number {
  const x = Math.max(0, Math.min(1, u));
  return x * x * (3 - 2 * x);
}

function slerpDir(a: Vec3, b: Vec3, t: number): { theta: number; phi: number } {
  const u = smoothstep(t);
  const dot = Math.max(-1, Math.min(1, a[0] * b[0] + a[1] * b[1] + a[2] * b[2]));
  const omega = Math.acos(dot);
  let x: number;
  let y: number;
  let z: number;
  if (omega < 1e-5) {
    x = a[0] + (b[0] - a[0]) * u;
    y = a[1] + (b[1] - a[1]) * u;
    z = a[2] + (b[2] - a[2]) * u;
  } else {
    const sinO = Math.sin(omega);
    const wA = Math.sin((1 - u) * omega) / sinO;
    const wB = Math.sin(u * omega) / sinO;
    x = wA * a[0] + wB * b[0];
    y = wA * a[1] + wB * b[1];
    z = wA * a[2] + wB * b[2];
  }
  const n = Math.hypot(x, y, z) || 1;
  const theta = Math.acos(Math.max(-1, Math.min(1, y / n)));
  const rawPhi = Math.atan2(z / n, x / n);
  const phi = rawPhi < 0 ? rawPhi + 2 * Math.PI : rawPhi;
  return { theta: Math.max(0.18, Math.min(Math.PI - 0.18, theta)), phi };
}

function tourVertices(indices: readonly number[], u: number): { theta: number; phi: number } {
  const segs = indices.length - 1;
  const scaled = Math.max(0, Math.min(segs - 1e-6, u * segs));
  const idx = Math.floor(scaled);
  const frac = scaled - idx;
  const a = SKILL_VERTICES[indices[idx]!]!.position;
  const b = SKILL_VERTICES[indices[idx + 1]!]!.position;
  return slerpDir(a, b, frac);
}

const NORTH_TOUR = [0, 4, 2, 3, 5, 1, 0];
const SOUTH_TOUR = [3, 7, 10, 6, 8, 11, 9, 3];
const HAMILTONIAN_12 = [0, 2, 4, 6, 10, 7, 3, 5, 1, 8, 11, 9, 0];

/** Format seconds as MM:SS (e.g. 671 -> "11:11"). */
export function formatSequenceTime(sec: number): string {
  const clamped = Math.max(0, Math.min(DRAGON_SEQUENCE_DURATION_SEC, Math.floor(sec)));
  const m = Math.floor(clamped / 60);
  const s = clamped % 60;
  return `${String(m).padStart(2, "0")}:${String(s).padStart(2, "0")}`;
}

/**
 * Evaluate the exact deterministic algorithmic state of the Hopf Dragon at t ∈ [0, 671].
 */
export function evaluateDragonSequence(tSec: number): DragonSequenceFrame {
  const t = Math.max(0, Math.min(DRAGON_SEQUENCE_DURATION_SEC, tSec));
  const mIdx = Math.min(
    DRAGON_MOVEMENTS.length - 1,
    Math.floor(t / MOVEMENT_DURATION_SEC),
  );
  const movement = DRAGON_MOVEMENTS[mIdx]!;
  const u = Math.max(0, Math.min(1, (t - movement.startSec) / MOVEMENT_DURATION_SEC));

  let theta = SKILL_VERTICES[0]!.theta;
  let phi = SKILL_VERTICES[0]!.phi;
  let gamma = 0;
  let gripBeta = 2.6;
  let chordThreshold = 0.32;
  let wingSpread = 1.0;

  // Slow harmonic camera drift across the 11:11 arc (strictly a function of t)
  const cameraYaw = 0.35 + (t / DRAGON_SEQUENCE_DURATION_SEC) * 4 * Math.PI;
  const cameraPitch = 0.24 + 0.38 * Math.sin((t / DRAGON_SEQUENCE_DURATION_SEC) * 3 * Math.PI);
  const cameraRadius = 23.5 + 3.2 * Math.cos((t / DRAGON_SEQUENCE_DURATION_SEC) * 5 * Math.PI);

  switch (mIdx) {
    case 0: {
      // 01 · Stillness & Awakening at Rationalist v0
      gamma = smoothstep(u) * 2 * Math.PI;
      gripBeta = 1.4 + 2.0 * Math.sin(u * Math.PI);
      wingSpread = 0.85 + 0.25 * smoothstep(u);
      break;
    }
    case 1: {
      // 02 · First Chorded Simplex (v0 -> v1 -> v2 -> v0)
      const p = tourVertices([0, 1, 2, 0], u);
      theta = p.theta;
      phi = p.phi;
      gamma = (u * Math.PI) % (2 * Math.PI);
      wingSpread = 1.05 + 0.15 * Math.sin(u * 2 * Math.PI);
      break;
    }
    case 2: {
      // 03 · Antipodal Shadow (Rationalist -> Skeptic <-> Futurist)
      const p = tourVertices([0, 3, 8, 3], u);
      theta = p.theta;
      phi = p.phi;
      gamma = (Math.PI / 2 + u * Math.PI) % (2 * Math.PI);
      break;
    }
    case 3: {
      // 04 · Dual-Chart Seam e^{iφ} (full 360° equatorial winding)
      theta = Math.PI / 2 - 0.18 * Math.sin(u * 2 * Math.PI);
      phi = (u * 2 * Math.PI) % (2 * Math.PI);
      gamma = (u * 2 * Math.PI) % (2 * Math.PI);
      break;
    }
    case 4: {
      // 05 · Northern Crown Circuit
      const p = tourVertices(NORTH_TOUR, u);
      theta = p.theta;
      phi = p.phi;
      gamma = (u * 3 * Math.PI) % (2 * Math.PI);
      wingSpread = 1.1;
      break;
    }
    case 5: {
      // 06 · Optimal Grip Opponent Sweep at Strategist v4
      theta = SKILL_VERTICES[4]!.theta;
      phi = SKILL_VERTICES[4]!.phi;
      gripBeta = 0.5 + 5.2 * (0.5 - 0.5 * Math.cos(u * 2 * Math.PI));
      gamma = (u * 2 * Math.PI) % (2 * Math.PI);
      wingSpread = 0.9 + 0.25 * (1 - (gripBeta - 0.5) / 5.2);
      break;
    }
    case 6: {
      // 07 · Exact Equatorial Holonomy Loop (Ω = 180°)
      theta = Math.PI / 2;
      phi = (u * 2 * Math.PI) % (2 * Math.PI);
      const half = Math.sin(theta / 2);
      gamma = (half * half * 2 * Math.PI * u) % (2 * Math.PI);
      break;
    }
    case 7: {
      // 08 · Southern Shadow Inversion
      const p = tourVertices(SOUTH_TOUR, u);
      theta = p.theta;
      phi = p.phi;
      gamma = (Math.PI + u * 2 * Math.PI) % (2 * Math.PI);
      break;
    }
    case 8: {
      // 09 · Chordability Crystallization (τ sweep)
      const p = tourVertices([3, 2, 4], u);
      theta = p.theta;
      phi = p.phi;
      chordThreshold = 0.20 + 0.38 * (0.5 - 0.5 * Math.cos(u * 2 * Math.PI));
      gamma = (u * Math.PI) % (2 * Math.PI);
      break;
    }
    case 9: {
      // 10 · Full 12-Vertex Hamiltonian Tour
      const p = tourVertices(HAMILTONIAN_12, u);
      theta = p.theta;
      phi = p.phi;
      gamma = (u * 4 * Math.PI) % (2 * Math.PI);
      wingSpread = 1.15;
      break;
    }
    default: {
      // 11 · Constitutional Stillness (return to Rationalist v0, zero spin at 11:11)
      const s = smoothstep(u);
      theta = SKILL_VERTICES[0]!.theta;
      phi = SKILL_VERTICES[0]!.phi;
      gamma = (1 - s) * Math.PI * 0.5;
      gripBeta = 2.6;
      chordThreshold = 0.32;
      wingSpread = 1.0;
      break;
    }
  }

  return {
    tSec: t,
    movement,
    localProgress: u,
    theta,
    phi,
    gamma,
    gripBeta,
    chordThreshold,
    wingSpread,
    cameraYaw,
    cameraPitch,
    cameraRadius,
  };
}
