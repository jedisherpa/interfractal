import { SKILL_VERTICES } from "./cdiss-hopf-model.ts";
import type { MeetLatticeRegime } from "./meet-lattice.ts";
import { getWitnessCutoff, type WitnessCutoffId } from "./witness-return.ts";

/**
 * Deterministic 01:42 (101.86s, 5 scenes) Playable 3D Documentary Pilot:
 * "The Gravity of Return: Why Nothing Alive Can Stay at the Summit"
 *
 * Drives the live 3D Interfractal instrument (Hopf fibration, 4-Section Meet-Lattice,
 * 144-Seed Witness Return Rig, and smooth grab-and-snap-back camera splines) in exact
 * sync with /compass-views/gravity-voice/scene-01.mp3 .. scene-05.mp3.
 */

export interface GravitySceneSpec {
  readonly index: number;
  readonly num: string;
  readonly durationSec: number;
  readonly startSec: number;
  readonly endSec: number;
  readonly actLabel: string;
  readonly title: string;
  readonly subtitle: string;
  readonly caption: string;
  readonly audioSrc: string;
}

export interface GravitySequenceFrame {
  readonly tSec: number;
  readonly scene: GravitySceneSpec;
  readonly sceneLocalSec: number;
  readonly sceneProgress: number;
  readonly theta: number;
  readonly phi: number;
  readonly gamma: number;
  readonly gripBeta: number;
  readonly chordThreshold: number;
  readonly latticeRegime: MeetLatticeRegime;
  readonly latticeCoherenceRatio: number;
  readonly witnessTime: number;
  readonly showWitnessRig: boolean;
  readonly cameraYaw: number;
  readonly cameraPitch: number;
  readonly cameraRadius: number;
}

const RAW_SCENES = [
  {
    num: "01",
    durationSec: 13.9,
    actLabel: "COLD OPEN · THE 4aW FLOOR",
    title: "01 · Nothing Alive Can Park at a Summit",
    subtitle: "Universal 4aW spectral gap floor · incompressible 3D dissipation ledge",
    caption:
      "Even in stillness, cold air pulls heat from the fire—a universal spectral gap floor (4aW) that no divergence-free 3D flow can sink beneath.",
    vIdx: 3,
    cam: { r0: 29.0, r1: 21.0, yaw0: 0.35, yaw1: 1.55, pitch0: 0.22, pitch1: 0.32 },
    regimeAt: () => "genuine" as MeetLatticeRegime,
    coh0: 1.35,
    coh1: 1.25,
    witnessAt: (u: number, maxT: number) => u * 0.15 * maxT,
    showWitness: true,
  },
  {
    num: "02",
    durationSec: 14.93,
    actLabel: "COLD OPEN · FORGETTING THE SEAMS",
    title: "02 · Too Loose → Too Tight",
    subtitle: "Čech 2-cochain defect (δg ≠ 1) → forced global section (γ_Hopf → 0°)",
    caption:
      "Forget the seams and the lattice splinters (Too Loose), then one voice tries to cover the whole sphere alone—flat, quiet, sealed shut (Too Tight).",
    vIdx: 0,
    cam: { r0: 21.0, r1: 14.5, yaw0: 1.55, yaw1: 3.15, pitch0: 0.32, pitch1: 0.12 },
    regimeAt: (u: number) => (u < 0.48 ? "too-loose" : "too-tight") as MeetLatticeRegime,
    coh0: 0.42,
    coh1: 0.95,
    witnessAt: (_u: number, maxT: number) => 0.22 * maxT,
    showWitness: false,
  },
  {
    num: "03",
    durationSec: 18.12,
    actLabel: "ACT III · TOROIDAL / POLOIDAL SOS",
    title: "03 · Same Geometry, Opposite Direction",
    subtitle: "Hollow center ⊥ = ∅ · non-negative Sum-of-Squares accounting (T² + P²)",
    caption:
      "Plunge straight through the hollow origin: horizontal toroidal spin and vertical poloidal turnover add as non-negative squares—nothing cancels out.",
    vIdx: 11,
    cam: { r0: 14.5, rMid: 5.6, r1: 17.5, yaw0: 3.15, yaw1: 6.29, pitch0: 0.12, pitch1: 0.26 },
    regimeAt: (u: number) => (u < 0.25 ? "too-tight" : "genuine") as MeetLatticeRegime,
    coh0: 1.0,
    coh1: 1.42,
    witnessAt: (u: number, maxT: number) => (0.05 + 0.35 * u) * maxT,
    showWitness: true,
  },
  {
    num: "04",
    durationSec: 30.43,
    actLabel: "ACT III/IV CLIMAX · 144-SEED NO-SLIP RUN",
    title: "04 · The +9.409° Witness Return",
    subtitle: "Peak 5.048× → 1 · Toroidal 100%→3.55% · Poloidal 0%→96.45% · ½-angle +0.0821 rad",
    caption:
      "The needle surges to 5.048× and returns to 1—yet 96.45% swapped from toroidal velocity to poloidal vorticity and the marked fluid line turned +9.409° with zero global section.",
    vIdx: 7,
    cam: { r0: 17.5, rMid: 12.2, r1: 15.8, yaw0: 6.29, yaw1: 9.42, pitch0: 0.58, pitch1: 0.42 },
    regimeAt: () => "genuine" as MeetLatticeRegime,
    coh0: 1.42,
    coh1: 1.5,
    witnessAt: (u: number, maxT: number) => u * maxT,
    showWitness: true,
  },
  {
    num: "05",
    durationSec: 24.48,
    actLabel: "PILOT FINALE · THE GRAVITY OF RETURN",
    title: "05 · Evidence, Not a Yes",
    subtitle: "RPO necessity Λ̄_ev = 1/Λ̄_gap ≥ 1 · grab the sphere to test the seams",
    caption:
      "Fluid dynamics, the Perceiver’s Tower, Cloud Nine, and human governance share one hard constraint: to stay aloft, your return loop must at least match the pull. This picture is evidence. It is not a Yes.",
    vIdx: 9,
    cam: { r0: 15.8, r1: 24.5, yaw0: 9.42, yaw1: 11.4, pitch0: 0.42, pitch1: 0.34 },
    regimeAt: () => "genuine" as MeetLatticeRegime,
    coh0: 1.45,
    coh1: 1.45,
    witnessAt: (_u: number, maxT: number) => maxT,
    showWitness: true,
  },
];

let gCursor = 0;
export const GRAVITY_SCENES: readonly GravitySceneSpec[] = Object.freeze(
  RAW_SCENES.map((sc, index) => {
    const startSec = gCursor;
    const endSec = gCursor + sc.durationSec;
    gCursor = endSec;
    return {
      index,
      num: sc.num,
      durationSec: sc.durationSec,
      startSec,
      endSec,
      actLabel: sc.actLabel,
      title: sc.title,
      subtitle: sc.subtitle,
      caption: sc.caption,
      audioSrc: `/compass-views/gravity-voice/scene-${sc.num}.mp3`,
    };
  }),
);

export const GRAVITY_SEQUENCE_DURATION_SEC = gCursor;

const TAU = Math.PI * 2;
const smoothstep = (x: number) => {
  const t = Math.max(0, Math.min(1, x));
  return t * t * (3 - 2 * t);
};
const lerp = (a: number, b: number, t: number) => a + (b - a) * t;
const lerp3 = (a: number, mid: number | undefined, b: number, u: number) => {
  if (mid === undefined) return lerp(a, b, smoothstep(u));
  return u < 0.5 ? lerp(a, mid, smoothstep(u * 2)) : lerp(mid, b, smoothstep((u - 0.5) * 2));
};
const lerpAngle = (a: number, b: number, t: number) => {
  let d = ((b - a + Math.PI) % TAU) - Math.PI;
  if (d < -Math.PI) d += TAU;
  return (((a + d * t) % TAU) + TAU) % TAU;
};

export function evaluateGravitySequence(
  tSec: number,
  cutoffId: WitnessCutoffId = "cutoff-a",
): GravitySequenceFrame {
  const clamped = Math.max(0, Math.min(GRAVITY_SEQUENCE_DURATION_SEC, tSec));
  let idx = GRAVITY_SCENES.length - 1;
  for (let i = 0; i < GRAVITY_SCENES.length; i++) {
    if (clamped < GRAVITY_SCENES[i]!.endSec) {
      idx = i;
      break;
    }
  }
  const raw = RAW_SCENES[idx]!;
  const scene = GRAVITY_SCENES[idx]!;
  const sceneLocalSec = Math.max(0, clamped - scene.startSec);
  const u = Math.max(0, Math.min(1, sceneLocalSec / scene.durationSec));
  const s = smoothstep(u);
  const maxT = getWitnessCutoff(cutoffId).returnT;

  const prevV = SKILL_VERTICES[RAW_SCENES[Math.max(0, idx - 1)]!.vIdx]!;
  const targetV = SKILL_VERTICES[raw.vIdx]!;

  return {
    tSec: clamped,
    scene,
    sceneLocalSec,
    sceneProgress: u,
    theta: Math.max(0.22, Math.min(Math.PI - 0.22, lerp(prevV.theta, targetV.theta, s))),
    phi: lerpAngle(prevV.phi, targetV.phi, s),
    gamma: (((clamped * 0.42) % TAU) + TAU) % TAU,
    gripBeta: lerp(1.8, 1.2, s),
    chordThreshold: 0.3,
    latticeRegime: raw.regimeAt(u),
    latticeCoherenceRatio: lerp(raw.coh0, raw.coh1, s),
    witnessTime: raw.witnessAt(u, maxT),
    showWitnessRig: raw.showWitness,
    cameraYaw: lerp(raw.cam.yaw0, raw.cam.yaw1, s),
    cameraPitch: lerp(raw.cam.pitch0, raw.cam.pitch1, s),
    cameraRadius: lerp3(raw.cam.r0, raw.cam.rMid, raw.cam.r1, u),
  };
}
