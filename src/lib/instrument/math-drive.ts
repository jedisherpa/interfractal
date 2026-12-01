import { create } from "zustand";
import {
  evaluateCdissHopfState,
  SKILL_VERTICES,
} from "./cdiss-hopf-model.ts";

interface MathDriveState {
  enabled: boolean;
  /** Polar elevation θ ∈ [0.18, π - 0.18] radians — sets latitude & exact Hopf holonomy Ω(θ) = π(1 − cos θ). */
  theta: number;
  /** Azimuthal angle φ ∈ [0, 2π] radians — steers state vector & north/south local chart seam e^{iφ}. */
  phi: number;
  /** U(1) Hopf fiber gauge γ ∈ [0, 2π] radians — slides lifted point along S¹ fiber while π(z) ∈ S² stays fixed. */
  gamma: number;
  /** Inner-product threshold τ ∈ [0.15, 0.65] for topological chord & antipodal shadow activation. */
  chordThreshold: number;
  /** Relevance Realization opponent-processing Grip β ∈ [0.4, 6.0] (breadth ↔ focus). */
  gripBeta: number;
  /** Participatory geodesic deliberation trail of clicked icosahedral skill vertex indices. */
  pathIndices: number[];
  /** Optional single-pass parallel-transport holonomy loop (OFF by default — zero unrequested spinning). */
  holonomyLoopActive: boolean;
  /** Progress ∈ [0, 1] of the explicit parallel-transport latitude loop. */
  holonomyLoopProgress: number;
  toggle: () => void;
  setTheta: (theta: number) => void;
  setPhi: (phi: number) => void;
  setGamma: (gamma: number) => void;
  setChordThreshold: (tau: number) => void;
  setGripBeta: (beta: number) => void;
  focusSkillVertex: (index: number) => void;
  clearPath: () => void;
  startHolonomyLoop: () => void;
  stopHolonomyLoop: () => void;
}

const DEFAULT_VERTEX = SKILL_VERTICES[0]!; // Rationalist

export const useMathDrive = create<MathDriveState>((set) => ({
  enabled: true,
  theta: DEFAULT_VERTEX.theta,
  phi: DEFAULT_VERTEX.phi,
  gamma: 0,
  chordThreshold: 0.32,
  gripBeta: 2.6,
  pathIndices: [DEFAULT_VERTEX.index],
  holonomyLoopActive: false,
  holonomyLoopProgress: 0,
  toggle: () => set((s) => ({ enabled: !s.enabled, holonomyLoopActive: false })),
  setTheta: (theta) =>
    set({
      theta: Math.max(0.18, Math.min(Math.PI - 0.18, theta)),
      holonomyLoopActive: false,
    }),
  setPhi: (phi) =>
    set({
      phi: ((phi % (2 * Math.PI)) + 2 * Math.PI) % (2 * Math.PI),
      holonomyLoopActive: false,
    }),
  setGamma: (gamma) =>
    set({
      gamma: ((gamma % (2 * Math.PI)) + 2 * Math.PI) % (2 * Math.PI),
      holonomyLoopActive: false,
    }),
  setChordThreshold: (chordThreshold) =>
    set({ chordThreshold: Math.max(0.15, Math.min(0.65, chordThreshold)) }),
  setGripBeta: (gripBeta) =>
    set({ gripBeta: Math.max(0.4, Math.min(6.0, gripBeta)) }),
  focusSkillVertex: (index) => {
    const v = SKILL_VERTICES[index];
    if (!v) return;
    set((s) => {
      const prev = s.pathIndices;
      const nextPath =
        prev[prev.length - 1] === index ? prev : [...prev.slice(-5), index];
      return {
        theta: v.theta,
        phi: v.phi,
        pathIndices: nextPath,
        holonomyLoopActive: false,
        holonomyLoopProgress: 0,
      };
    });
  },
  clearPath: () => set((s) => ({ pathIndices: s.pathIndices.slice(-1) })),
  startHolonomyLoop: () => set({ holonomyLoopActive: true, holonomyLoopProgress: 0 }),
  stopHolonomyLoop: () => set({ holonomyLoopActive: false }),
}));

export function evaluateActiveCdissHopf(
  theta: number,
  phi: number,
  gamma: number,
  chordThreshold: number,
  gripBeta: number,
  pathIndices: readonly number[],
) {
  return evaluateCdissHopfState(theta, phi, gamma, chordThreshold, gripBeta, pathIndices);
}
