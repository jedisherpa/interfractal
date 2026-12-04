import { create } from "zustand";
import {
  evaluateCdissHopfState,
  SKILL_VERTICES,
} from "./cdiss-hopf-model.ts";
import {
  CONSTITUTION_SEQUENCE_DURATION_SEC,
  evaluateConstitutionSequence,
} from "./constitution-sequence.ts";
import {
  DRAGON_SEQUENCE_DURATION_SEC,
  evaluateDragonSequence,
} from "./dragon-sequence.ts";
import {
  PENTARCHY_SEQUENCE_DURATION_SEC,
  evaluatePentarchySequence,
} from "./pentarchy-sequence.ts";
import {
  GRAVITY_SEQUENCE_DURATION_SEC,
  evaluateGravitySequence,
} from "./gravity-sequence.ts";
import {
  DOCUMENTARY_SEQUENCE_DURATION_SEC,
  evaluateDocumentarySequence,
} from "./documentary-sequence.ts";
import { orbit } from "./orbit.ts";
import { W4_MAX_TIME, type W4GridId } from "./w4-quiet-packing.ts";
import { getWitnessCutoff, type WitnessCutoffId } from "./witness-return.ts";
import type { MeetLatticeRegime } from "./meet-lattice.ts";
import type { AtlasLensId } from "./unified-atlas.ts";

export type SequenceMode = "constitution" | "pentarchy" | "gravity" | "documentary" | "dragon";

interface MathDriveState {
  enabled: boolean;
  /** Active interpretive lens across Ed. 01: unified | math | constitution | psyche | gita-sutras. */
  activeLens: AtlasLensId;
  /** Render the procedural 3D Hopf Dragon mapped directly to S¹, S², chords, and shadow. */
  dragonVisible: boolean;
  /** Render the 3D 4-section tetrahedral meet-lattice (L, ∧) around S². */
  latticeVisible: boolean;
  /** Render the nested half-radius W4 Quiet-Packing Daughter Shell (Module 44 · Sub-Seam iii). */
  w4Visible: boolean;
  /** Selected W4 DNS convergence grid: 64-ns | 96-ns | 128-ns | 96-euler. */
  w4Grid: W4GridId;
  /** Current W4 trajectory time t ∈ [0, 0.360] (defaults to peak quiet packing t = 0.144). */
  w4Time: number;
  /** Play/pause smooth W4 time scrubber (OFF by default). */
  w4Playing: boolean;
  /** Render the 3D 144-Seed No-Slip Witness Return & +9.409° Holonomy Rig. */
  witnessVisible: boolean;
  /** Admissible smooth cutoff for 144-seed run (cutoff-a: 0.166050 | cutoff-b: 0.166856). */
  witnessCutoff: WitnessCutoffId;
  /** Current 144-seed witness return time t ∈ [0, returnT]. */
  witnessTime: number;
  /** Play/pause smooth 144-seed witness scrubber (OFF by default). */
  witnessPlaying: boolean;
  /** Meet-lattice descent regime: genuine (⋀⁴=∅), too-loose (δg≠1), or too-tight (global forced). */
  latticeRegime: MeetLatticeRegime;
  /** Coherence window ratio ρ = τ_coh / τ_trans ∈ [0.2, 2.0]. */
  latticeCoherenceRatio: number;
  /** Active live timeline program: 'constitution' | 'pentarchy' | 'gravity' | 'dragon'. */
  sequenceMode: SequenceMode;
  /** Play/pause the active deterministic live choreography (OFF by default). */
  sequencePlaying: boolean;
  /** True while the user is actively dragging/scrolling/moving the 3D instrument during playback; snaps back on release. */
  userGrabbingCamera: boolean;
  /** Current timeline cursor in seconds. */
  sequenceTimeSec: number;
  /** Polar elevation θ ∈ [0.18, π - 0.18] radians — sets latitude & exact Hopf holonomy γ_Hopf(θ) = π(1 − cos θ). */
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
  setActiveLens: (lens: AtlasLensId) => void;
  toggleDragon: () => void;
  toggleLattice: () => void;
  toggleW4: () => void;
  setW4Grid: (grid: W4GridId) => void;
  setW4Time: (t: number) => void;
  toggleW4Playing: () => void;
  toggleWitness: () => void;
  setWitnessCutoff: (cutoff: WitnessCutoffId) => void;
  setWitnessTime: (t: number) => void;
  toggleWitnessPlaying: () => void;
  setLatticeRegime: (regime: MeetLatticeRegime) => void;
  setLatticeCoherenceRatio: (ratio: number) => void;
  setSequenceMode: (mode: SequenceMode) => void;
  toggleSequence: () => void;
  seekSequence: (tSec: number) => void;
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

export const useMathDrive = create<MathDriveState>((set, get) => ({
  enabled: true,
  activeLens: "unified",
  dragonVisible: true,
  latticeVisible: true,
  w4Visible: true,
  w4Grid: "128-ns",
  w4Time: 0.144,
  w4Playing: false,
  witnessVisible: false,
  witnessCutoff: "cutoff-a",
  witnessTime: 0.16605,
  witnessPlaying: false,
  latticeRegime: "genuine",
  latticeCoherenceRatio: 1.25,
  sequenceMode: "constitution",
  sequencePlaying: false,
  userGrabbingCamera: false,
  sequenceTimeSec: 0,
  theta: DEFAULT_VERTEX.theta,
  phi: DEFAULT_VERTEX.phi,
  gamma: 0,
  chordThreshold: 0.32,
  gripBeta: 2.6,
  pathIndices: [DEFAULT_VERTEX.index],
  holonomyLoopActive: false,
  holonomyLoopProgress: 0,
  toggle: () => set((s) => ({ enabled: !s.enabled, holonomyLoopActive: false, sequencePlaying: false })),
  setActiveLens: (activeLens) => set({ activeLens }),
  toggleDragon: () => set((s) => ({ dragonVisible: !s.dragonVisible })),
  toggleLattice: () => set((s) => ({ latticeVisible: !s.latticeVisible })),
  toggleW4: () => set((s) => ({ w4Visible: !s.w4Visible, w4Playing: false })),
  setW4Grid: (w4Grid) => set({ w4Grid }),
  setW4Time: (t) => set({ w4Time: Math.max(0, Math.min(W4_MAX_TIME, t)), w4Playing: false }),
  toggleW4Playing: () => set((s) => ({ w4Playing: !s.w4Playing, w4Visible: true })),
  toggleWitness: () => set((s) => ({ witnessVisible: !s.witnessVisible, witnessPlaying: false })),
  setWitnessCutoff: (witnessCutoff) =>
    set((s) => {
      const maxT = getWitnessCutoff(witnessCutoff).returnT;
      return { witnessCutoff, witnessTime: Math.min(s.witnessTime, maxT) };
    }),
  setWitnessTime: (t) =>
    set((s) => {
      const maxT = getWitnessCutoff(s.witnessCutoff).returnT;
      return { witnessTime: Math.max(0, Math.min(maxT, t)), witnessPlaying: false };
    }),
  toggleWitnessPlaying: () => set((s) => ({ witnessPlaying: !s.witnessPlaying, witnessVisible: true })),
  setLatticeRegime: (latticeRegime) =>
    set((s) => ({
      latticeRegime,
      latticeCoherenceRatio:
        latticeRegime === "too-loose"
          ? Math.min(s.latticeCoherenceRatio, 0.62)
          : latticeRegime === "genuine" && s.latticeCoherenceRatio < 1.0
            ? 1.25
            : s.latticeCoherenceRatio,
    })),
  setLatticeCoherenceRatio: (ratio) => {
    const clamped = Math.max(0.2, Math.min(2.0, ratio));
    set((s) => ({
      latticeCoherenceRatio: clamped,
      latticeRegime:
        s.latticeRegime === "too-tight"
          ? "too-tight"
          : clamped < 1.0
            ? "too-loose"
            : "genuine",
    }));
  },
  setSequenceMode: (mode) => {
    if (mode === "constitution") {
      const f = evaluateConstitutionSequence(0);
      set({
        sequenceMode: "constitution",
        sequencePlaying: false,
        userGrabbingCamera: false,
        sequenceTimeSec: 0,
        latticeVisible: true,
        latticeRegime: f.latticeRegime,
        latticeCoherenceRatio: f.latticeCoherenceRatio,
        theta: f.theta,
        phi: f.phi,
        gamma: f.gamma,
        gripBeta: f.gripBeta,
        chordThreshold: f.chordThreshold,
        holonomyLoopActive: false,
      });
    } else if (mode === "pentarchy") {
      const f = evaluatePentarchySequence(0);
      orbit.yaw = f.cameraYaw;
      orbit.pitch = Math.max(-0.85, Math.min(1.2, f.cameraPitch));
      orbit.radius = f.cameraRadius;
      set({
        sequenceMode: "pentarchy",
        sequencePlaying: false,
        userGrabbingCamera: false,
        sequenceTimeSec: 0,
        latticeVisible: true,
        latticeRegime: f.latticeRegime,
        latticeCoherenceRatio: f.latticeCoherenceRatio,
        theta: f.theta,
        phi: f.phi,
        gamma: f.gamma,
        gripBeta: f.gripBeta,
        chordThreshold: f.chordThreshold,
        holonomyLoopActive: false,
      });
    } else if (mode === "gravity") {
      const f = evaluateGravitySequence(0, get().witnessCutoff);
      orbit.yaw = f.cameraYaw;
      orbit.pitch = Math.max(-0.85, Math.min(1.2, f.cameraPitch));
      orbit.radius = f.cameraRadius;
      set({
        sequenceMode: "gravity",
        sequencePlaying: false,
        userGrabbingCamera: false,
        sequenceTimeSec: 0,
        latticeVisible: true,
        witnessVisible: true,
        w4Visible: false,
        witnessTime: f.witnessTime,
        latticeRegime: f.latticeRegime,
        latticeCoherenceRatio: f.latticeCoherenceRatio,
        theta: f.theta,
        phi: f.phi,
        gamma: f.gamma,
        gripBeta: f.gripBeta,
        chordThreshold: f.chordThreshold,
        holonomyLoopActive: false,
      });
    } else if (mode === "documentary") {
      const f = evaluateDocumentarySequence(0, get().witnessCutoff);
      orbit.yaw = f.cameraYaw;
      orbit.pitch = Math.max(-0.85, Math.min(1.2, f.cameraPitch));
      orbit.radius = f.cameraRadius;
      set({
        sequenceMode: "documentary",
        sequencePlaying: false,
        userGrabbingCamera: false,
        sequenceTimeSec: 0,
        dragonVisible: f.dragonVisible,
        latticeVisible: f.latticeVisible,
        w4Visible: f.w4Visible,
        w4Grid: "128-ns",
        w4Time: f.w4Time,
        w4Playing: false,
        witnessVisible: f.witnessVisible,
        witnessTime: f.witnessTime,
        witnessPlaying: false,
        latticeRegime: f.latticeRegime,
        latticeCoherenceRatio: f.latticeCoherenceRatio,
        theta: f.theta,
        phi: f.phi,
        gamma: f.gamma,
        gripBeta: f.gripBeta,
        chordThreshold: f.chordThreshold,
        holonomyLoopActive: false,
      });
    } else {
      const f = evaluateDragonSequence(0);
      set({
        sequenceMode: "dragon",
        sequencePlaying: false,
        userGrabbingCamera: false,
        sequenceTimeSec: 0,
        dragonVisible: true,
        theta: f.theta,
        phi: f.phi,
        gamma: f.gamma,
        gripBeta: f.gripBeta,
        chordThreshold: f.chordThreshold,
        holonomyLoopActive: false,
      });
    }
  },
  toggleSequence: () =>
    set((s) => {
      const dur =
        s.sequenceMode === "constitution"
          ? CONSTITUTION_SEQUENCE_DURATION_SEC
          : s.sequenceMode === "pentarchy"
            ? PENTARCHY_SEQUENCE_DURATION_SEC
            : s.sequenceMode === "gravity"
              ? GRAVITY_SEQUENCE_DURATION_SEC
              : s.sequenceMode === "documentary"
                ? DOCUMENTARY_SEQUENCE_DURATION_SEC
                : DRAGON_SEQUENCE_DURATION_SEC;
      const next = !s.sequencePlaying;
      const restart = next && s.sequenceTimeSec >= dur - 0.1;
      return {
        sequencePlaying: next,
        userGrabbingCamera: false,
        dragonVisible: next && s.sequenceMode === "dragon" ? true : s.dragonVisible,
        witnessVisible: next && s.sequenceMode === "gravity" ? true : s.witnessVisible,
        latticeVisible:
          next &&
          (s.sequenceMode === "constitution" ||
            s.sequenceMode === "pentarchy" ||
            s.sequenceMode === "gravity")
            ? true
            : s.latticeVisible,
        sequenceTimeSec: restart ? 0 : s.sequenceTimeSec,
        holonomyLoopActive: false,
      };
    }),
  seekSequence: (tSec) => {
    const mode = get().sequenceMode;
    if (mode === "constitution") {
      const clamped = Math.max(0, Math.min(CONSTITUTION_SEQUENCE_DURATION_SEC, tSec));
      const frame = evaluateConstitutionSequence(clamped);
      set({
        sequenceTimeSec: clamped,
        theta: frame.theta,
        phi: frame.phi,
        gamma: frame.gamma,
        gripBeta: frame.gripBeta,
        chordThreshold: frame.chordThreshold,
        latticeRegime: frame.latticeRegime,
        latticeCoherenceRatio: frame.latticeCoherenceRatio,
        latticeVisible: true,
        holonomyLoopActive: false,
      });
    } else if (mode === "pentarchy") {
      const clamped = Math.max(0, Math.min(PENTARCHY_SEQUENCE_DURATION_SEC, tSec));
      const frame = evaluatePentarchySequence(clamped);
      orbit.yaw = frame.cameraYaw;
      orbit.pitch = Math.max(-0.85, Math.min(1.2, frame.cameraPitch));
      orbit.radius = frame.cameraRadius;
      set({
        sequenceTimeSec: clamped,
        theta: frame.theta,
        phi: frame.phi,
        gamma: frame.gamma,
        gripBeta: frame.gripBeta,
        chordThreshold: frame.chordThreshold,
        latticeRegime: frame.latticeRegime,
        latticeCoherenceRatio: frame.latticeCoherenceRatio,
        latticeVisible: true,
        holonomyLoopActive: false,
      });
    } else if (mode === "gravity") {
      const clamped = Math.max(0, Math.min(GRAVITY_SEQUENCE_DURATION_SEC, tSec));
      const frame = evaluateGravitySequence(clamped, get().witnessCutoff);
      orbit.yaw = frame.cameraYaw;
      orbit.pitch = Math.max(-0.85, Math.min(1.2, frame.cameraPitch));
      orbit.radius = frame.cameraRadius;
      set({
        sequenceTimeSec: clamped,
        theta: frame.theta,
        phi: frame.phi,
        gamma: frame.gamma,
        gripBeta: frame.gripBeta,
        chordThreshold: frame.chordThreshold,
        latticeRegime: frame.latticeRegime,
        latticeCoherenceRatio: frame.latticeCoherenceRatio,
        witnessVisible: frame.showWitnessRig,
        witnessTime: frame.witnessTime,
        latticeVisible: true,
        holonomyLoopActive: false,
      });
    } else if (mode === "documentary") {
      const clamped = Math.max(0, Math.min(DOCUMENTARY_SEQUENCE_DURATION_SEC, tSec));
      const frame = evaluateDocumentarySequence(clamped, get().witnessCutoff);
      orbit.yaw = frame.cameraYaw;
      orbit.pitch = Math.max(-0.85, Math.min(1.2, frame.cameraPitch));
      orbit.radius = frame.cameraRadius;
      set({
        sequenceTimeSec: clamped,
        theta: frame.theta,
        phi: frame.phi,
        gamma: frame.gamma,
        gripBeta: frame.gripBeta,
        chordThreshold: frame.chordThreshold,
        dragonVisible: frame.dragonVisible,
        latticeVisible: frame.latticeVisible,
        latticeRegime: frame.latticeRegime,
        latticeCoherenceRatio: frame.latticeCoherenceRatio,
        w4Visible: frame.w4Visible,
        w4Grid: "128-ns",
        w4Time: frame.w4Time,
        w4Playing: false,
        witnessVisible: frame.witnessVisible,
        witnessTime: frame.witnessTime,
        witnessPlaying: false,
        holonomyLoopActive: false,
      });
    } else {
      const clamped = Math.max(0, Math.min(DRAGON_SEQUENCE_DURATION_SEC, tSec));
      const frame = evaluateDragonSequence(clamped);
      set({
        sequenceTimeSec: clamped,
        theta: frame.theta,
        phi: frame.phi,
        gamma: frame.gamma,
        gripBeta: frame.gripBeta,
        chordThreshold: frame.chordThreshold,
        holonomyLoopActive: false,
      });
    }
  },
  setTheta: (theta) =>
    set({
      theta: Math.max(0.18, Math.min(Math.PI - 0.18, theta)),
      holonomyLoopActive: false,
      sequencePlaying: false,
    }),
  setPhi: (phi) =>
    set({
      phi: ((phi % (2 * Math.PI)) + 2 * Math.PI) % (2 * Math.PI),
      holonomyLoopActive: false,
      sequencePlaying: false,
    }),
  setGamma: (gamma) =>
    set({
      gamma: ((gamma % (2 * Math.PI)) + 2 * Math.PI) % (2 * Math.PI),
      holonomyLoopActive: false,
      sequencePlaying: false,
    }),
  setChordThreshold: (chordThreshold) =>
    set({ chordThreshold: Math.max(0.15, Math.min(0.65, chordThreshold)), sequencePlaying: false }),
  setGripBeta: (gripBeta) =>
    set({ gripBeta: Math.max(0.4, Math.min(6.0, gripBeta)), sequencePlaying: false }),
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
        sequencePlaying: false,
      };
    });
  },
  clearPath: () => set((s) => ({ pathIndices: s.pathIndices.slice(-1) })),
  startHolonomyLoop: () =>
    set({ holonomyLoopActive: true, holonomyLoopProgress: 0, sequencePlaying: false }),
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
