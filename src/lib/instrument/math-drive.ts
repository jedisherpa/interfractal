import { create } from "zustand";
import {
  evaluateCdissHopfState,
  SKILL_VERTICES,
} from "./cdiss-hopf-model.ts";

interface MathDriveState {
  enabled: boolean;
  /** Polar elevation θ ∈ [0.18, π - 0.18] radians — sets latitude & exact Hopf holonomy Ω(θ) = π(1 − cos θ). */
  theta: number;
  /** Azimuthal angle φ ∈ [0, 2π] radians — steers state vector across the 12 icosahedral skill vertices. */
  phi: number;
  /** U(1) Hopf fiber gauge γ ∈ [0, 2π] radians — slides lifted point along S¹ fiber while π(z) ∈ S² stays fixed. */
  gamma: number;
  /** Inner-product threshold τ ∈ [0.15, 0.65] for topological chord activation on the icosahedron. */
  chordThreshold: number;
  /** Optional single-pass parallel-transport holonomy loop (OFF by default — zero unrequested spinning). */
  holonomyLoopActive: boolean;
  /** Progress ∈ [0, 1] of the explicit parallel-transport latitude loop. */
  holonomyLoopProgress: number;
  toggle: () => void;
  setTheta: (theta: number) => void;
  setPhi: (phi: number) => void;
  setGamma: (gamma: number) => void;
  setChordThreshold: (tau: number) => void;
  focusSkillVertex: (index: number) => void;
  startHolonomyLoop: () => void;
  stopHolonomyLoop: () => void;
  setHolonomyLoopProgress: (progress: number) => void;
}

const DEFAULT_VERTEX = SKILL_VERTICES[0]!; // Rationalist

export const useMathDrive = create<MathDriveState>((set) => ({
  enabled: true,
  theta: DEFAULT_VERTEX.theta,
  phi: DEFAULT_VERTEX.phi,
  gamma: 0,
  chordThreshold: 0.32,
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
  focusSkillVertex: (index) => {
    const v = SKILL_VERTICES[index];
    if (!v) return;
    set({
      theta: v.theta,
      phi: v.phi,
      holonomyLoopActive: false,
      holonomyLoopProgress: 0,
    });
  },
  startHolonomyLoop: () => set({ holonomyLoopActive: true, holonomyLoopProgress: 0 }),
  stopHolonomyLoop: () => set({ holonomyLoopActive: false }),
  setHolonomyLoopProgress: (holonomyLoopProgress) => set({ holonomyLoopProgress }),
}));

export function evaluateActiveCdissHopf(
  theta: number,
  phi: number,
  gamma: number,
  chordThreshold: number,
) {
  return evaluateCdissHopfState(theta, phi, gamma, chordThreshold);
}
