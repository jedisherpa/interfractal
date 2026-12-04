import type { MeetLatticeRegime } from "./meet-lattice.ts";
import { getWitnessCutoff, type WitnessCutoffId } from "./witness-return.ts";

/**
 * Deterministic 03:42 (222.144s, 5 Acts) Playable Interactive 3D Close-Up Documentary:
 * "Inside the Interfractal Instrument: Hollow Center, W4 Daughter Shell & the +9.409° Witness Return"
 *
 * Drives the live 60fps 3D Interfractal instrument (4-Section Meet-Lattice,
 * W4 Half-Radius Daughter Shell 128³ NS, 144-Seed No-Slip Witness Return Rig,
 * Hopf Dragon, and continuous close-up camera splines with grab-and-snap-back)
 * in exact sync with /compass-views/doc-voice/act-01.mp3 .. act-05.mp3.
 */

export interface DocumentaryActSpec {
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

export interface DocumentarySequenceFrame {
  readonly tSec: number;
  readonly act: DocumentaryActSpec;
  readonly actLocalSec: number;
  readonly actProgress: number;
  readonly dynamicTitle: string;
  readonly dynamicSubtitle: string;
  readonly telemetry: string;
  readonly telemetryTone: "teal" | "gold" | "crimson" | "slate";
  readonly showWatermark: boolean;
  readonly theta: number;
  readonly phi: number;
  readonly gamma: number;
  readonly gripBeta: number;
  readonly chordThreshold: number;
  readonly dragonVisible: boolean;
  readonly latticeVisible: boolean;
  readonly latticeRegime: MeetLatticeRegime;
  readonly latticeCoherenceRatio: number;
  readonly w4Visible: boolean;
  readonly w4Time: number;
  readonly witnessVisible: boolean;
  readonly witnessTime: number;
  readonly cameraYaw: number;
  readonly cameraPitch: number;
  readonly cameraRadius: number;
}

const RAW_ACTS = [
  {
    num: "01",
    durationSec: 30.672,
    actLabel: "ACT I · THE HOLLOW CENTER",
    title: "01 · Four Overlapping Hemispheres, Hollow Origin",
    subtitle: "No single flat chart covers a sphere without tearing a seam · Hopf holonomy survives",
    caption:
      "Four translucent domes overlap along glowing seams while the exact center stays hollow (⋀⁴ = ∅)—preserving a real Hopf phase angle around every closed loop.",
  },
  {
    num: "02",
    durationSec: 38.592,
    actLabel: "ACT II · FORGETTING THE SEAMS",
    title: "02 · Too Loose → Too Tight → Orientation Reversal",
    subtitle: "Čech 2-cochain defect (δg ≠ 1) → forced global section (γ_Hopf → 0°) → plunge through origin",
    caption:
      "Drop persistence below one and the lattice splinters; force one global chart and the core seals solid gray. Fly straight through the origin and teal-and-gold coherence reopens.",
  },
  {
    num: "03",
    durationSec: 46.248,
    actLabel: "ACT III · W4 DAUGHTER SHELL (128³ NS)",
    title: "03 · Quiet Packing at Peak, Loud Skin on Relaxation",
    subtitle: "t = 0.000 → 0.144 (P = 1.05980, β_surf = 0.906) → 0.360 (β_surf = 1.413)",
    caption:
      "At t = 0.144 inner variance swells +12.88% while the half-radius daughter skin stays cool teal (< 1). By t = 0.360 packing relaxes and the skin flares red—no second generation.",
  },
  {
    num: "04",
    durationSec: 66.6,
    actLabel: "ACT IV · 144-SEED NO-SLIP WITNESS RETURN",
    title: "04 · Return Is Never a Reset (+9.409° Tower Holonomy)",
    subtitle: "Peak 5.048× → 1.000 at t ≈ 0.166050 · Tor 3.55% / Pol 96.45% · ½-angle +0.0821 rad",
    caption:
      "The witness returns cleanly to 1, yet 96.45% has inverted from cyan toroidal velocity into gold poloidal vorticity and the marked fluid line comes home bent and turned +9.409°.",
  },
  {
    num: "05",
    durationSec: 40.032,
    actLabel: "ACT V · THE 4aW FLOOR & LIVING EQUILIBRIUM",
    title: "05 · Universal 4aW Floor, Cloud Nine & Bounded 3D Influence",
    subtitle: "Λ̄_ev = 1 · Λ̄_gap ≥ 1 · Return loops keep living systems aloft · DEC-GATE-01",
    caption:
      "Every divergence-free 3D flow sits above a 4aW spectral floor. Staying alive requires closing return loops—holding a clean cut between bounded 3D influence and higher-dimensional perception.",
  },
] as const;

export const DOCUMENTARY_ACTS: readonly DocumentaryActSpec[] = (() => {
  let cursor = 0;
  return RAW_ACTS.map((a, index) => {
    const startSec = Number(cursor.toFixed(3));
    cursor += a.durationSec;
    const endSec = Number(cursor.toFixed(3));
    return {
      index,
      num: a.num,
      durationSec: a.durationSec,
      startSec,
      endSec,
      actLabel: a.actLabel,
      title: a.title,
      subtitle: a.subtitle,
      caption: a.caption,
      audioSrc: `/compass-views/doc-voice/act-${a.num}.mp3`,
    };
  });
})();

export const DOCUMENTARY_SEQUENCE_DURATION_SEC =
  DOCUMENTARY_ACTS[DOCUMENTARY_ACTS.length - 1]!.endSec;

function clamp(v: number, lo: number, hi: number): number {
  return Math.max(lo, Math.min(hi, v));
}

function lerp(a: number, b: number, t: number): number {
  return a + (b - a) * clamp(t, 0, 1);
}

function smoothstep(t: number): number {
  const x = clamp(t, 0, 1);
  return x * x * (3 - 2 * x);
}

export function evaluateDocumentarySequence(
  tSec: number,
  cutoffId: WitnessCutoffId = "cutoff-a",
): DocumentarySequenceFrame {
  const clampedT = clamp(tSec, 0, DOCUMENTARY_SEQUENCE_DURATION_SEC);
  const act =
    DOCUMENTARY_ACTS.find((a) => clampedT < a.endSec) ??
    DOCUMENTARY_ACTS[DOCUMENTARY_ACTS.length - 1]!;
  const actLocalSec = Math.max(0, clampedT - act.startSec);
  const u = clamp(actLocalSec / Math.max(0.001, act.durationSec), 0, 1);
  const s = smoothstep(u);
  const maxWitnessT = getWitnessCutoff(cutoffId).returnT;

  // ACT I — The Hollow Center
  if (act.index === 0) {
    const rad =
      u < 0.55
        ? lerp(16.0, 9.2, smoothstep(u / 0.55))
        : lerp(9.2, 10.5, smoothstep((u - 0.55) / 0.45));
    const coh = 1.32 + 0.08 * Math.sin(u * Math.PI);
    return {
      tSec: clampedT,
      act,
      actLocalSec,
      actProgress: u,
      dynamicTitle: "Four Overlapping Hemispheres, Hollow Origin",
      dynamicSubtitle: act.subtitle,
      telemetry: `GENUINE · ⋀⁴ = ∅ · ρ = ${coh.toFixed(2)}`,
      telemetryTone: "teal",
      showWatermark: false,
      theta: 1.35 + 0.22 * Math.sin(u * Math.PI * 2),
      phi: 0.55 + s * 2.4,
      gamma: u * Math.PI * 1.5,
      gripBeta: 2.6,
      chordThreshold: 0.32,
      dragonVisible: false,
      latticeVisible: true,
      latticeRegime: "genuine",
      latticeCoherenceRatio: coh,
      w4Visible: false,
      w4Time: 0,
      witnessVisible: false,
      witnessTime: 0,
      cameraYaw: 0.3 + u * 2.25,
      cameraPitch: 0.28 - 0.16 * Math.sin(u * Math.PI * 1.4),
      cameraRadius: rad,
    };
  }

  // ACT II — Too Loose -> Too Tight -> Inside-Out Origin Plunge
  if (act.index === 1) {
    if (u < 0.34) {
      const k = smoothstep(u / 0.34);
      const coh = lerp(0.82, 0.38, k);
      return {
        tSec: clampedT,
        act,
        actLocalSec,
        actProgress: u,
        dynamicTitle: "Too Loose: Persistence Drops Below Unity",
        dynamicSubtitle: "Three overlapping charts lose phase · Čech 2-cochain defect (δg ≠ 1)",
        telemetry: `TOO LOOSE · δg ≠ 1 · ρ = ${coh.toFixed(2)}`,
        telemetryTone: "crimson",
        showWatermark: false,
        theta: 1.48,
        phi: 2.95 + k * 1.1,
        gamma: 1.5 + k * 0.8,
        gripBeta: 1.4,
        chordThreshold: 0.36,
        dragonVisible: false,
        latticeVisible: true,
        latticeRegime: "too-loose",
        latticeCoherenceRatio: coh,
        w4Visible: false,
        w4Time: 0,
        witnessVisible: false,
        witnessTime: 0,
        cameraYaw: 2.55 + u * 3.4,
        cameraPitch: lerp(0.18, 0.34, k),
        cameraRadius: lerp(10.5, 12.0, k),
      };
    }
    if (u < 0.68) {
      const k = smoothstep((u - 0.34) / 0.34);
      return {
        tSec: clampedT,
        act,
        actLocalSec,
        actProgress: u,
        dynamicTitle: "Too Tight: Forced Global Section Seals the Core",
        dynamicSubtitle: "One chart tries to cover the sphere alone · Surviving phase collapses (γ_Hopf → 0°)",
        telemetry: "TOO TIGHT · GLOBAL FORCED · γ_Hopf → 0°",
        telemetryTone: "slate",
        showWatermark: false,
        theta: 1.57,
        phi: 4.05 + k * 0.6,
        gamma: 0,
        gripBeta: 4.8,
        chordThreshold: 0.24,
        dragonVisible: false,
        latticeVisible: true,
        latticeRegime: "too-tight",
        latticeCoherenceRatio: lerp(0.85, 1.05, k),
        w4Visible: false,
        w4Time: 0,
        witnessVisible: false,
        witnessTime: 0,
        cameraYaw: 2.55 + u * 3.4,
        cameraPitch: lerp(0.34, 0.08, k),
        cameraRadius: lerp(12.0, 8.6, k),
      };
    }
    const k = clamp((u - 0.68) / 0.32, 0, 1);
    const plunge =
      k < 0.45
        ? lerp(8.6, 3.6, smoothstep(k / 0.45))
        : lerp(3.6, 11.0, smoothstep((k - 0.45) / 0.55));
    const flipped = k >= 0.35;
    return {
      tSec: clampedT,
      act,
      actLocalSec,
      actProgress: u,
      dynamicTitle: "Same Geometry, Reversed Orientation",
      dynamicSubtitle: "Pass through the hollow origin · Teal & gold coherence opens back up",
      telemetry: flipped ? "GENUINE · HOLLOW CORE RESTORED · ⋀⁴ = ∅" : "PASSING THROUGH ORIGIN · ⊥ = ∅",
      telemetryTone: "teal",
      showWatermark: false,
      theta: lerp(1.57, 1.28, smoothstep(k)),
      phi: 4.65 + k * 1.5,
      gamma: k * 2.0,
      gripBeta: 2.8,
      chordThreshold: 0.32,
      dragonVisible: false,
      latticeVisible: true,
      latticeRegime: flipped ? "genuine" : "too-tight",
      latticeCoherenceRatio: flipped ? lerp(1.15, 1.42, smoothstep((k - 0.35) / 0.65)) : 1.0,
      w4Visible: false,
      w4Time: 0,
      witnessVisible: false,
      witnessTime: 0,
      cameraYaw: 2.55 + u * 3.4 + k * 1.45,
      cameraPitch: lerp(0.08, 0.24, smoothstep(k)),
      cameraRadius: plunge,
    };
  }

  // ACT III — W4 Half-Radius Daughter Shell (128³ NS)
  if (act.index === 2) {
    let w4t = 0;
    if (u < 0.08) {
      w4t = 0;
    } else if (u < 0.5) {
      w4t = lerp(0, 0.144, smoothstep((u - 0.08) / 0.42));
    } else if (u < 0.66) {
      w4t = 0.144 + 0.004 * Math.sin(((u - 0.5) / 0.16) * Math.PI);
    } else {
      w4t = lerp(0.144, 0.36, smoothstep((u - 0.66) / 0.3));
    }
    const isPeakQuiet = w4t >= 0.095 && w4t <= 0.195;
    const isRelaxedLoud = w4t > 0.22;
    const pApprox =
      w4t <= 0.144
        ? lerp(0.84, 1.0598, w4t / 0.144)
        : lerp(1.0598, 0.78, (w4t - 0.144) / 0.216);
    const betaApprox =
      w4t <= 0.144
        ? lerp(0.74, 0.90614, w4t / 0.144)
        : lerp(0.90614, 1.41262, (w4t - 0.144) / 0.216);
    const rad =
      u < 0.45
        ? lerp(11.0, 7.5, smoothstep(u / 0.45))
        : u < 0.7
          ? lerp(7.5, 8.5, smoothstep((u - 0.45) / 0.25))
          : lerp(8.5, 10.2, smoothstep((u - 0.7) / 0.3));
    return {
      tSec: clampedT,
      act,
      actLocalSec,
      actProgress: u,
      dynamicTitle: isRelaxedLoud
        ? "Relaxed Packing, Loud Skin — No Second Generation"
        : isPeakQuiet
          ? "Peak Packing (P = 1.05980), Cool Quiet Skin (β_surf = 0.906)"
          : "Nested Half-Radius Daughter Shell · Module 44",
      dynamicSubtitle: isRelaxedLoud
        ? "t → 0.360 · Packing drops < 1 while surface flares red to β_surf = 1.413"
        : "Inner variance +12.88% vs outer +0.72% · Daughter skin stays < 1 through peak packing",
      telemetry: `128³ NS · t = ${w4t.toFixed(3)} · P = ${pApprox.toFixed(3)} · β_surf = ${betaApprox.toFixed(3)}`,
      telemetryTone: isRelaxedLoud ? "crimson" : isPeakQuiet ? "gold" : "teal",
      showWatermark: true,
      theta: 1.32,
      phi: 6.15 + u * 1.4,
      gamma: 2.0 + u * 1.2,
      gripBeta: 2.6,
      chordThreshold: 0.32,
      dragonVisible: false,
      latticeVisible: true,
      latticeRegime: "genuine",
      latticeCoherenceRatio: 1.28,
      w4Visible: true,
      w4Time: w4t,
      witnessVisible: false,
      witnessTime: 0,
      cameraYaw: 7.4 + u * 3.35,
      cameraPitch: 0.24 + 0.2 * Math.sin(u * Math.PI * 1.3),
      cameraRadius: rad,
    };
  }

  // ACT IV — 144-Seed No-Slip Witness Return (+9.409°)
  if (act.index === 3) {
    let wt = 0;
    if (u < 0.12) {
      wt = lerp(0, 0.05 * maxWitnessT, u / 0.12);
    } else if (u < 0.44) {
      wt = lerp(0.05 * maxWitnessT, 0.43 * maxWitnessT, smoothstep((u - 0.12) / 0.32));
    } else if (u < 0.72) {
      wt = lerp(0.43 * maxWitnessT, maxWitnessT, smoothstep((u - 0.44) / 0.28));
    } else {
      wt = maxWitnessT;
    }
    const frac = wt / Math.max(0.0001, maxWitnessT);
    const isReturn = u >= 0.68;
    const isPeak = u >= 0.24 && u < 0.56;
    const torPct = lerp(100.0, 3.55, Math.pow(frac, 0.85));
    const polPct = 100.0 - torPct;
    const turnDeg = lerp(0, 9.409, Math.pow(frac, 0.92));
    const rad =
      u < 0.35
        ? lerp(10.2, 7.2, smoothstep(u / 0.35))
        : u < 0.7
          ? lerp(7.2, 6.4, smoothstep((u - 0.35) / 0.35))
          : lerp(6.4, 7.4, smoothstep((u - 0.7) / 0.3));
    const pitch =
      u < 0.55
        ? lerp(0.28, 0.36, smoothstep(u / 0.55))
        : lerp(0.36, 0.66, smoothstep((u - 0.55) / 0.45));
    return {
      tSec: clampedT,
      act,
      actLocalSec,
      actProgress: u,
      dynamicTitle: isReturn
        ? "Return Is Never a Reset: +9.409° Tower Holonomy"
        : isPeak
          ? "Witness Surges 5.048× · Toroidal Inverts to Poloidal"
          : "144-Seed Simultaneous No-Slip Flow · Start (100% Toroidal)",
      dynamicSubtitle: isReturn
        ? "W = 1.000 at t ≈ 0.166050 · Tor 3.55% / Pol 96.45% · Spin ½-angle +0.0821 rad · No global section"
        : "Horizontal cyan toroidal velocity vs. vertical gold poloidal vorticity · Pairwise local transport",
      telemetry: `t = ${wt.toFixed(5)} · Tor ${torPct.toFixed(1)}% / Pol ${polPct.toFixed(1)}% · Turn +${turnDeg.toFixed(2)}°`,
      telemetryTone: isReturn ? "gold" : "teal",
      showWatermark: true,
      theta: 1.35,
      phi: 7.55 + u * 1.2,
      gamma: 3.2 + u * 1.5,
      gripBeta: 3.0,
      chordThreshold: 0.3,
      dragonVisible: false,
      latticeVisible: false,
      latticeRegime: "genuine",
      latticeCoherenceRatio: 1.34,
      w4Visible: false,
      w4Time: 0.144,
      witnessVisible: true,
      witnessTime: wt,
      cameraYaw: 10.75 + u * 4.45,
      cameraPitch: pitch,
      cameraRadius: rad,
    };
  }

  // ACT V — 4aW Floor, Cloud Nine & Living Constitution
  return {
    tSec: clampedT,
    act,
    actLocalSec,
    actProgress: u,
    dynamicTitle: "Universal 4aW Floor · Return Loops · Bounded 3D Influence",
    dynamicSubtitle: act.subtitle,
    telemetry: "4aW FLOOR · Λ̄_ev = 1 · Λ̄_gap ≥ 1 · DEC-GATE-01",
    telemetryTone: "gold",
    showWatermark: true,
    theta: lerp(1.35, 1.18, s),
    phi: 8.75 + u * 2.2,
    gamma: 4.7 + u * Math.PI * 2.0,
    gripBeta: 2.6,
    chordThreshold: 0.32,
    dragonVisible: true,
    latticeVisible: true,
    latticeRegime: "genuine",
    latticeCoherenceRatio: 1.38,
    w4Visible: false,
    w4Time: 0.144,
    witnessVisible: true,
    witnessTime: maxWitnessT,
    cameraYaw: 15.2 + u * 3.1,
    cameraPitch: lerp(0.56, 0.24, s),
    cameraRadius: lerp(7.6, 17.5, s),
  };
}
