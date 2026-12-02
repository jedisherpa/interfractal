import { SKILL_VERTICES } from "./cdiss-hopf-model.ts";
import type { MeetLatticeRegime } from "./meet-lattice.ts";

/**
 * Deterministic 07:14 (434.36s) Live Interactive Choreography:
 * Metacanon Constitution (3rd Ed.) × Interfractal Mathematics.
 *
 * Pure function of t ∈ [0, CONSTITUTION_SEQUENCE_DURATION_SEC] that drives
 * (θ, φ, γ, β, τ) AND the 4-Section Tetrahedral Meet-Lattice regime + persistence
 * ratio in exact synchronization with the 8 narration chapters
 * (/compass-views/constitution-voice/ch-01.mp3 .. ch-08.mp3).
 */

export interface ConstitutionChapterSpec {
  readonly index: number;
  readonly num: string;
  readonly startSec: number;
  readonly endSec: number;
  readonly title: string;
  readonly subtitle: string;
  readonly audioSrc: string;
}

export interface ConstitutionSequenceFrame {
  readonly tSec: number;
  readonly chapter: ConstitutionChapterSpec;
  readonly chapterLocalSec: number;
  readonly chapterProgress: number;
  readonly theta: number;
  readonly phi: number;
  readonly gamma: number;
  readonly gripBeta: number;
  readonly chordThreshold: number;
  readonly latticeRegime: MeetLatticeRegime;
  readonly latticeCoherenceRatio: number;
}

const RAW_CHAPTERS: readonly {
  num: string;
  durationSec: number;
  title: string;
  subtitle: string;
}[] = [
  {
    num: "00",
    durationSec: 142.97,
    title: "00 · What Is the Metacanon Constitution?",
    subtitle: "Plain-English guide: Sphere, Lenses, Advice, Support, Ratchet & AI",
  },
  {
    num: "01",
    durationSec: 59.66,
    title: "01 · The Hollow Center",
    subtitle: "No global section · Heterarchy & ⋀⁴ Uᵢ = ∅",
  },
  {
    num: "02",
    durationSec: 61.05,
    title: "02 · Four Local Charts",
    subtitle: "4-Pointed Support Structure & min Cluster = 4",
  },
  {
    num: "03",
    durationSec: 51.25,
    title: "03 · The Seam e^{iφ}",
    subtitle: "Material Impact & The Advice Process cocycle",
  },
  {
    num: "04",
    durationSec: 53.13,
    title: "04 · Too Loose (Čech 2-Cochain Defect)",
    subtitle: "τ_coh < τ_trans · Cocycle slip & relational grit",
  },
  {
    num: "05",
    durationSec: 55.09,
    title: "05 · Too Tight (Flattened)",
    subtitle: "Forced global section ∂Δ³ → Δ³ · Ω = 0°",
  },
  {
    num: "06",
    durationSec: 48.67,
    title: "06 · Antipodal Shadows",
    subtitle: "Linked fibers π⁻¹(−n) & The Sweat Lodge",
  },
  {
    num: "07",
    durationSec: 50.86,
    title: "07 · Grip β & Holonomy Ω",
    subtitle: "Heterarchy ↔ Ratchet & why loops leave memory",
  },
  {
    num: "08",
    durationSec: 54.65,
    title: "08 · Evidence, Not Permission",
    subtitle: "DEC-GATE-01 × Article VI · Constitutional Stillness",
  },
];

let cursor = 0;
export const CONSTITUTION_CHAPTERS: readonly ConstitutionChapterSpec[] = RAW_CHAPTERS.map(
  (ch, index) => {
    const startSec = cursor;
    const endSec = cursor + ch.durationSec;
    cursor = endSec;
    return {
      index,
      num: ch.num,
      startSec,
      endSec,
      title: ch.title,
      subtitle: ch.subtitle,
      audioSrc: `/compass-views/constitution-voice/ch-${ch.num}.mp3`,
    };
  },
);

export const CONSTITUTION_SEQUENCE_DURATION_SEC = cursor;

const TAU = Math.PI * 2;
const V = (idx: number) => SKILL_VERTICES[idx]!;

function smoothstep(u: number): number {
  const x = Math.max(0, Math.min(1, u));
  return x * x * (3 - 2 * x);
}

function lerp(a: number, b: number, u: number): number {
  return a + (b - a) * u;
}

function lerpAngle(a: number, b: number, u: number): number {
  let diff = ((b - a + Math.PI) % TAU + TAU) % TAU - Math.PI;
  if (diff < -Math.PI) diff += TAU;
  return (((a + diff * u) % TAU) + TAU) % TAU;
}

export function evaluateConstitutionSequence(rawSec: number): ConstitutionSequenceFrame {
  const tSec = Math.max(0, Math.min(CONSTITUTION_SEQUENCE_DURATION_SEC, rawSec));
  let chapter = CONSTITUTION_CHAPTERS[CONSTITUTION_CHAPTERS.length - 1]!;
  for (const ch of CONSTITUTION_CHAPTERS) {
    if (tSec < ch.endSec) {
      chapter = ch;
      break;
    }
  }
  const dur = Math.max(0.001, chapter.endSec - chapter.startSec);
  const chapterLocalSec = Math.max(0, Math.min(dur, tSec - chapter.startSec));
  const u = chapterLocalSec / dur;
  const s = smoothstep(u);

  let theta = V(0).theta;
  let phi = V(0).phi;
  let gamma = 0;
  let gripBeta = 2.6;
  let chordThreshold = 0.32;
  let latticeRegime: MeetLatticeRegime = "genuine";
  let latticeCoherenceRatio = 1.25;

  switch (chapter.index) {
    case 0: {
      // 00 · What Is the Metacanon Constitution? — Calm, welcoming tour around the northern crown
      const waypoints = [V(0), V(1), V(2), V(0)];
      const segF = u * (waypoints.length - 1);
      const segI = Math.min(waypoints.length - 2, Math.floor(segF));
      const segU = smoothstep(segF - segI);
      const a = waypoints[segI]!;
      const b = waypoints[segI + 1]!;
      theta = lerp(a.theta, b.theta, segU);
      phi = lerpAngle(a.phi, b.phi, segU);
      gamma = (u * TAU * 0.75) % TAU;
      latticeRegime = "genuine";
      latticeCoherenceRatio = 1.25;
      break;
    }
    case 1: {
      // 01 · The Hollow Center — Rationalist crown, calm fiber gauge γ awakening
      theta = V(0).theta;
      phi = V(0).phi;
      gamma = (u * TAU) % TAU;
      latticeRegime = "genuine";
      latticeCoherenceRatio = 1.25;
      break;
    }
    case 2: {
      // 02 · Four Local Charts — Geodesic tour across Synthesizer (v2) → Strategist (v4) → Ethicist (v1)
      const waypoints = [V(0), V(2), V(4), V(1)];
      const segF = u * (waypoints.length - 1);
      const segI = Math.min(waypoints.length - 2, Math.floor(segF));
      const segU = smoothstep(segF - segI);
      const a = waypoints[segI]!;
      const b = waypoints[segI + 1]!;
      theta = lerp(a.theta, b.theta, segU);
      phi = lerpAngle(a.phi, b.phi, segU);
      gamma = (u * TAU * 1.25) % TAU;
      latticeRegime = "genuine";
      latticeCoherenceRatio = 1.3;
      break;
    }
    case 3: {
      // 03 · The Seam e^{iφ} — Mid-latitude 360° azimuth sweep lighting the Advice Process seam
      theta = lerp(V(1).theta, 1.12, Math.min(1, u * 3));
      phi = (V(1).phi + u * TAU) % TAU;
      gamma = (u * TAU * 1.5) % TAU;
      latticeRegime = "genuine";
      latticeCoherenceRatio = 1.25;
      break;
    }
    case 4: {
      // 04 · Too Loose (H² Tear) — Persistence drops below 1.0×, triple meets fracture red
      theta = lerp(1.12, V(4).theta, Math.min(1, u * 2.5));
      phi = lerpAngle(V(1).phi, V(4).phi, Math.min(1, u * 2.5));
      gamma = (u * TAU * 0.75) % TAU;
      latticeRegime = "too-loose";
      latticeCoherenceRatio = lerp(0.88, 0.28, s);
      break;
    }
    case 5: {
      // 05 · Too Tight (Flattened) — Forced global section fills hollow center, Ω → 0°
      theta = lerp(V(4).theta, Math.PI / 2, s);
      phi = (V(4).phi + u * Math.PI * 1.4) % TAU;
      gamma = 0;
      latticeRegime = "too-tight";
      latticeCoherenceRatio = 1.4;
      break;
    }
    case 6: {
      // 06 · Antipodal Shadows — Return to Genuine, equatorial Skeptic (v3) → Historian (v5) → Futurist (v8)
      const waypoints = [V(3), V(5), V(8)];
      const segF = u * (waypoints.length - 1);
      const segI = Math.min(waypoints.length - 2, Math.floor(segF));
      const segU = smoothstep(segF - segI);
      const a = waypoints[segI]!;
      const b = waypoints[segI + 1]!;
      theta = lerp(a.theta, b.theta, segU);
      phi = lerpAngle(a.phi, b.phi, segU);
      gamma = (u * TAU) % TAU;
      latticeRegime = "genuine";
      latticeCoherenceRatio = 1.3;
      break;
    }
    case 7: {
      // 07 · Grip β & Holonomy Ω — Equatorial 360° parallel transport + Grip β breath (0.7 ↔ 5.5)
      theta = Math.PI / 2;
      phi = (V(8).phi + u * TAU) % TAU;
      gamma = (u * Math.PI) % TAU;
      gripBeta = 2.6 - 1.9 * Math.sin(u * Math.PI * 2) + 1.0 * Math.sin(u * Math.PI);
      gripBeta = Math.max(0.65, Math.min(5.6, gripBeta));
      latticeRegime = "genuine";
      latticeCoherenceRatio = 1.35;
      break;
    }
    case 8:
    default: {
      // 08 · Evidence, Not Permission — Gentle return to Rationalist v0, Constitutional Stillness
      theta = lerp(Math.PI / 2, V(0).theta, s);
      phi = lerpAngle(V(8).phi, V(0).phi, s);
      gamma = lerp(Math.PI, 0, s);
      gripBeta = lerp(3.0, 2.6, s);
      chordThreshold = 0.32;
      latticeRegime = "genuine";
      latticeCoherenceRatio = 1.25;
      break;
    }
  }

  return {
    tSec,
    chapter,
    chapterLocalSec,
    chapterProgress: u,
    theta: Math.max(0.18, Math.min(Math.PI - 0.18, theta)),
    phi: ((phi % TAU) + TAU) % TAU,
    gamma: ((gamma % TAU) + TAU) % TAU,
    gripBeta,
    chordThreshold,
    latticeRegime,
    latticeCoherenceRatio,
  };
}
