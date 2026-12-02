import { SKILL_VERTICES } from "./cdiss-hopf-model.ts";
import type { MeetLatticeRegime } from "./meet-lattice.ts";
import { sliceGeometry, type SliceGeometry } from "../math/kernel.ts";

/**
 * Deterministic 02:24 (144s, 12s × 12 beats) Live Interactive Choreography:
 * The Pentarchy × Interfractal Mathematics.
 *
 * Pure function of t ∈ [0, PENTARCHY_SEQUENCE_DURATION_SEC] that drives the live
 * 3D instrument — (θ, φ, γ, β, τ), the 4-Section Tetrahedral Meet-Lattice regime
 * & persistence ratio, the 5D × Time affine slice (x₄, x₅) in ℝ⁵ × [0, T], the
 * independent Beat 11 3D Navier–Stokes triaxial sweep β_S ∈ [−1/2, +1], and the
 * smooth zoom-in / zoom-out camera trajectory (yaw, pitch, radius).
 *
 * Designed for interactive "grab & snap-back": when the user drags, scrolls, or
 * uses WASD/arrows on the 3D canvas, the instrument yields to them; when they let
 * go, the camera springs smoothly back onto this exact trajectory.
 *
 * Silent by design (no audio track yet).
 */

export interface PentarchyBeatSpec {
  readonly index: number;
  readonly num: string;
  readonly chapterCode: string;
  readonly act: string;
  readonly durationSec: number;
  readonly startSec: number;
  readonly endSec: number;
  readonly title: string;
  readonly subtitle: string;
  readonly quote: string;
  readonly visualExplainer: string;
  readonly audioSrc: string;
  readonly primaryVertexIndex: number;
  readonly antipodeVertexIndex: number;
  readonly formalTheorem: string;
  readonly instrumentMapping: string;
  readonly narrativeAnalogy: string;
}

export interface PentarchySequenceFrame {
  readonly tSec: number;
  readonly beat: PentarchyBeatSpec;
  readonly beatLocalSec: number;
  readonly beatProgress: number;
  readonly theta: number;
  readonly phi: number;
  readonly gamma: number;
  readonly gripBeta: number;
  readonly chordThreshold: number;
  readonly latticeRegime: MeetLatticeRegime;
  readonly latticeCoherenceRatio: number;
  /** Hidden coordinates (x₄, x₅) of the affine 3-plane slice in ℝ⁵ × [0, T]. */
  readonly hidden4: number;
  readonly hidden5: number;
  readonly slice: SliceGeometry;
  /**
   * Independent 3D Navier–Stokes triaxiality β_S ∈ [−0.5, +1.0] (F02NavierStokes Thm 2(d)).
   * Non-null ONLY on Beat 11 (Reliable Under Load) so it is never conflated with S³ → S² Čech regimes.
   */
  readonly triaxialBetaS: number | null;
  readonly triaxialFactor: number | null;
  readonly cameraYaw: number;
  readonly cameraPitch: number;
  readonly cameraRadius: number;
}

interface InternalBeat {
  readonly num: string;
  readonly chapterCode: string;
  readonly act: string;
  readonly durationSec: number;
  readonly title: string;
  readonly subtitle: string;
  readonly quote: string;
  readonly visualExplainer: string;
  readonly vIdx: number;
  readonly aIdx: number;
  readonly formalTheorem: string;
  readonly instrumentMapping: string;
  readonly narrativeAnalogy: string;
  readonly cam: {
    r0: number;
    rMid?: number;
    r1: number;
    yaw0: number;
    yaw1: number;
    pitch0: number;
    pitch1: number;
  };
  readonly slice: { x4_0: number; x5_0: number; x4_1: number; x5_1: number; rIn: number; rOut: number };
  readonly state: {
    beta0: number;
    beta1: number;
    tau0: number;
    tau1: number;
    coh0: number;
    coh1: number;
    gammaRate: number;
  };
  readonly regimeAt: (u: number) => MeetLatticeRegime;
  readonly showTriaxial?: boolean;
}

const RAW_BEATS: readonly InternalBeat[] = [
  {
    num: "01",
    chapterCode: "Ch. 03",
    act: "ACT I · WOUND & SEAL",
    durationSec: 32.46,
    title: "01 · The Blind",
    subtitle: "v3 Skeptic ↔ v8 Futurist · Near-tangent 5D slice opening",
    quote: "“Build the asking into the walls so it can never stop happening.”",
    visualExplainer:
      "From far away, the 5D slice looks almost closed—a quiet pinpoint hiding a full armed shell off-slice. Moving in toward Skeptic ignites the four domes around an empty center.",
    vIdx: 3,
    aIdx: 8,
    formalTheorem: "Hopf S¹ → S³ → S² (|c₁| = 1, no global section) · 5D slice r_vis = √(R_out² − r_hid²)",
    instrumentMapping: "v3 Skeptic ↔ v8 Futurist · Near-tangent 5D slice opening into 4-chart cover",
    narrativeAnalogy: "8.5-year-old hunter’s 25-year stillness waiting for a witness",
    cam: { r0: 38.0, r1: 26.0, yaw0: 0.25, yaw1: 1.35, pitch0: -0.10, pitch1: 0.14 },
    slice: { x4_0: 1.72, x5_0: 0.96, x4_1: 0.52, x5_1: 0.34, rIn: 0.95, rOut: 2.0 },
    state: { beta0: 2.8, beta1: 1.8, tau0: 0.38, tau1: 0.30, coh0: 1.0, coh1: 1.25, gammaRate: 0.35 },
    regimeAt: (u) => (u < 0.45 ? "too-tight" : "genuine"),
  },
  {
    num: "02",
    chapterCode: "Ch. 04",
    act: "ACT I · WOUND & SEAL",
    durationSec: 22.35,
    title: "02 · The One Who Was Watching",
    subtitle: "v5 Historian ↔ v6 Technologist · Čech 2-cochain defect δg ≠ 1",
    quote: "“My job is just to seal all this and remember.”",
    visualExplainer:
      "The lattice turns red as three of four charts lose phase (a cocycle slip), while hidden coordinates shove outward until the visible slice goes completely empty.",
    vIdx: 5,
    aIdx: 6,
    formalTheorem: "Čech 2-cochain defect δgᵢⱼₖ ≠ 1 on active triple meets (H²(S²; C∞(U(1))) = 0)",
    instrumentMapping: "v5 Historian ↔ v6 Technologist · Genuine → Too Loose; mother’s slice shears to empty",
    narrativeAnalogy: "Rwanda campus crash, father’s death, mother’s two-month amnesia",
    cam: { r0: 26.0, rMid: 34.0, r1: 16.5, yaw0: 1.35, yaw1: 4.45, pitch0: 0.34, pitch1: -0.16 },
    slice: { x4_0: 0.45, x5_0: 0.30, x4_1: 1.78, x5_1: 1.24, rIn: 0.95, rOut: 2.0 },
    state: { beta0: 1.8, beta1: 3.1, tau0: 0.30, tau1: 0.46, coh0: 1.2, coh1: 0.34, gammaRate: 0.75 },
    regimeAt: (u) => (u < 0.32 ? "genuine" : "too-loose"),
  },
  {
    num: "03",
    chapterCode: "Ch. 05",
    act: "ACT I · WOUND & SEAL",
    durationSec: 24.59,
    title: "03 · The Council That Never Came",
    subtitle: "v0 Rationalist ↔ v11 Critic · Forced global section (Too Tight)",
    quote: "“A self-verifying closed system — C-student invisibility on the outside.”",
    visualExplainer:
      "The center goes solid gray: one chart forces a global section, eclipsing Critic on the far side and collapsing surviving phase to 0°.",
    vIdx: 0,
    aIdx: 11,
    formalTheorem: "Contractible nerve ∂Δ³ → Δ³ trivializes transition cocycle gᵢⱼ = 1 (γ_Hopf → 0°)",
    instrumentMapping: "v0 Rationalist ↔ v11 Critic (eclipsed) · Too Tight inward spiral into sealed core",
    narrativeAnalogy: "Missing tribal & church protocol; child sealing mother’s nighttime grief alone",
    cam: { r0: 16.5, rMid: 7.8, r1: 24.5, yaw0: 4.45, yaw1: 7.40, pitch0: -0.04, pitch1: 0.16 },
    slice: { x4_0: 1.50, x5_0: 1.10, x4_1: 1.58, x5_1: 1.12, rIn: 0.95, rOut: 2.0 },
    state: { beta0: 3.6, beta1: 5.2, tau0: 0.46, tau1: 0.56, coh0: 0.85, coh1: 1.0, gammaRate: 0.12 },
    regimeAt: () => "too-tight",
  },
  {
    num: "04",
    chapterCode: "Ch. 08",
    act: "ACT II · FIRE & REVERSAL",
    durationSec: 27.03,
    title: "04 · The Gift and the Catastrophe",
    subtitle: "v8 Futurist ↔ v3 Skeptic · Linked fibers |Lk| = 1 & re-hollowed core",
    quote: "“He threw himself into the same fire — and a woman caught him.”",
    visualExplainer:
      "Watch all three regimes flash: Too Loose shatter, Too Tight solid core, then cracking open into a hollow sphere with two Hopf rings that cannot be unlinked.",
    vIdx: 8,
    aIdx: 3,
    formalTheorem: "Hopf linking number |Lk| = 1 · 5D measure r⁴ dr · exponential horizon (1 − e^(−λT))/λ",
    instrumentMapping: "v8 Futurist ↔ v3 Skeptic · Too Loose → Too Tight → re-hollowed Genuine",
    narrativeAnalogy: "Ojai ayahuasca: conquering entity → benevolent dictator → 12th empty mirror seat",
    cam: { r0: 24.5, rMid: 8.5, r1: 17.5, yaw0: 7.40, yaw1: 9.85, pitch0: 0.16, pitch1: 0.52 },
    slice: { x4_0: 1.35, x5_0: 0.95, x4_1: 0.22, x5_1: 0.18, rIn: 0.95, rOut: 2.35 },
    state: { beta0: 2.2, beta1: 1.4, tau0: 0.44, tau1: 0.28, coh0: 0.42, coh1: 1.28, gammaRate: 0.65 },
    regimeAt: (u) => (u < 0.28 ? "too-loose" : u < 0.56 ? "too-tight" : "genuine"),
  },
  {
    num: "05",
    chapterCode: "Ch. 09",
    act: "ACT II · FIRE & REVERSAL",
    durationSec: 23.17,
    title: "05 · Around the Fire",
    subtitle: "v9 Storyteller ↔ v2 Synthesizer · 4-chart cover (U₁..U₄) & δg = 1",
    quote: "“Paul. You just did the move.” — Four equals around the Boulder firepit",
    visualExplainer:
      "The camera spirals down to eye level around four equal domes. Hidden coordinates drain to zero so nothing sits off-slice, keeping persistence above 1.",
    vIdx: 9,
    aIdx: 2,
    formalTheorem: "Leray 4-hemisphere cover on S²: ⊥ = ⋀⁴ Uᵢ = ∅ · cocycle closure δg = 1",
    instrumentMapping: "v9 Storyteller ↔ v2 Synthesizer · Decaying porch spiral; (x₄, x₅) → (0, 0)",
    narrativeAnalogy: "2.5 years of Paul, Anna, Diana & Max — nobody walks out (τ_coh ≥ τ_trans)",
    cam: { r0: 17.5, rMid: 24.0, r1: 13.5, yaw0: 9.85, yaw1: 16.13, pitch0: 0.68, pitch1: 0.14 },
    slice: { x4_0: 1.45, x5_0: 1.05, x4_1: 0.04, x5_1: 0.03, rIn: 0.95, rOut: 2.0 },
    state: { beta0: 1.4, beta1: 1.05, tau0: 0.30, tau1: 0.26, coh0: 1.05, coh1: 1.45, gammaRate: 0.48 },
    regimeAt: () => "genuine",
  },
  {
    num: "06",
    chapterCode: "Ch. 11",
    act: "ACT II · FIRE & REVERSAL",
    durationSec: 22.79,
    title: "06 · I Thought I Was Building a Cage",
    subtitle: "v11 Critic ↔ v0 Rationalist · Inside-out dive & e^{iφ} welding seam",
    quote: "“A cage and a council are built from the same materials. I am the welding seam.”",
    visualExplainer:
      "The camera flies straight through the bars and turns around from inside: zero edges change, only orientation reverses along the glowing equatorial seam.",
    vIdx: 11,
    aIdx: 0,
    formalTheorem: "U(1) gauge orientation reversal (+γ ↔ −γ) on overlap Uᵢⱼ preserving nerve ∂Δ³",
    instrumentMapping: "v11 Critic ↔ v0 Rationalist · Dive through U₁₂₃ face + 180° inside-out turn",
    narrativeAnalogy: "Kitchen-counter reversal: iron cage bars warm into gold-teal council arcs",
    cam: { r0: 13.5, rMid: 5.2, r1: 17.0, yaw0: 16.13, yaw1: 19.27, pitch0: 0.14, pitch1: 0.08 },
    slice: { x4_0: 0.50, x5_0: 0.35, x4_1: 0.06, x5_1: 0.04, rIn: 0.95, rOut: 2.0 },
    state: { beta0: 2.4, beta1: 1.2, tau0: 0.36, tau1: 0.26, coh0: 0.95, coh1: 1.38, gammaRate: -0.60 },
    regimeAt: (u) => (u < 0.42 ? "too-tight" : "genuine"),
  },
  {
    num: "07",
    chapterCode: "Ch. 12",
    act: "ACT III · WITNESS & FORM",
    durationSec: 19.09,
    title: "07 · The Footsteps",
    subtitle: "v5 Historian ↔ v6 Technologist · Triple-meet cocycle g₁₂g₂₃g₃₁ = 1",
    quote: "“I was building the council that never came, and the council that never came came.”",
    visualExplainer:
      "Hidden coordinates pull back toward zero so the slice that went empty in Rwanda re-opens; the other two charts ignite and triple-meet error snaps to 0°.",
    vIdx: 5,
    aIdx: 6,
    formalTheorem: "Transition cocycle g₁₂g₂₃g₃₁ = 1 on U₁₂₃ · Berry phase γ_Hopf(θ) = ½Ω(θ) > 0",
    instrumentMapping: "v5 Historian ↔ v6 Technologist · Too Loose → Genuine as U₂ (Oscar) & U₃ (Ron) ignite",
    narrativeAnalogy: "Oscar & Ron arrive; mother’s empty 5D slice re-opens for two real hours",
    cam: { r0: 17.0, rMid: 9.2, r1: 16.5, yaw0: 19.27, yaw1: 21.45, pitch0: 0.12, pitch1: 0.24 },
    slice: { x4_0: 1.25, x5_0: 0.85, x4_1: 0.12, x5_1: 0.08, rIn: 0.95, rOut: 2.0 },
    state: { beta0: 2.1, beta1: 1.3, tau0: 0.40, tau1: 0.28, coh0: 0.46, coh1: 1.38, gammaRate: 0.52 },
    regimeAt: (u) => (u < 0.38 ? "too-loose" : "genuine"),
  },
  {
    num: "08",
    chapterCode: "Ch. 13",
    act: "ACT III · WITNESS & FORM",
    durationSec: 23.22,
    title: "08 · The Silence That Answered Back",
    subtitle: "v11 Critic ↔ v0 Rationalist · South-pole dive & Zero-Global-Section audit",
    quote: "“Object becomes meta… kiama kia ma — inspect the controls.”",
    visualExplainer:
      "The camera dives underneath to the south pole to expose the hidden Critic. The lattice flickers between control and chaos until (x₄, x₅) snaps back to zero.",
    vIdx: 11,
    aIdx: 0,
    formalTheorem: "Zero-Global-Section audit standard (Module 25 / Modules 34–39): no exempt global frame",
    instrumentMapping: "v11 Critic ↔ v0 Rationalist · Steep polar dive to south pole exposing occluded Critic",
    narrativeAnalogy: "Seven years of container capture + Paul’s self-indictment as ‘the new Chief’",
    cam: { r0: 16.5, rMid: 11.2, r1: 15.0, yaw0: 21.45, yaw1: 23.65, pitch0: 0.62, pitch1: -0.52 },
    slice: { x4_0: 1.15, x5_0: 0.90, x4_1: 0.04, x5_1: 0.02, rIn: 0.95, rOut: 2.0 },
    state: { beta0: 3.4, beta1: 1.6, tau0: 0.44, tau1: 0.30, coh0: 0.52, coh1: 1.28, gammaRate: 0.42 },
    regimeAt: (u) => (u < 0.30 ? "too-tight" : u < 0.62 ? "too-loose" : "genuine"),
  },
  {
    num: "09",
    chapterCode: "Ch. 15",
    act: "ACT III · WITNESS & FORM",
    durationSec: 23.15,
    title: "09 · The Thing With No Center",
    subtitle: "v7 Artist ↔ v4 Strategist · Deepest dive into ⊥ = ∅ & H(P)/log₂12 ≈ 0.99",
    quote: "“You cannot drift toward a center that was deliberately left empty.”",
    visualExplainer:
      "We fly straight into the exact origin—nothing solid here to grab. Grip relaxes across all 12 vertices, then the camera pulls back to frame the whole house outside.",
    vIdx: 7,
    aIdx: 4,
    formalTheorem: "Hollow nerve ∂Δ³ (⊥ = ∅) · Softmax entropy H(P)/log₂12 ≈ 0.99 at β = 0.4",
    instrumentMapping: "v7 Artist ↔ v4 Strategist · Deepest radial dive into hollow origin → full-house pull-back",
    narrativeAnalogy: "Re-Self: 4 silent listeners + 1 chronological arc returned; ‘the walls were going to be code’",
    cam: { r0: 15.0, rMid: 3.8, r1: 21.0, yaw0: 23.65, yaw1: 25.95, pitch0: 0.02, pitch1: 0.24 },
    slice: { x4_0: 0.15, x5_0: 0.10, x4_1: 0.0, x5_1: 0.0, rIn: 1.05, rOut: 2.0 },
    state: { beta0: 1.2, beta1: 0.40, tau0: 0.26, tau1: 0.20, coh0: 1.40, coh1: 1.55, gammaRate: 0.38 },
    regimeAt: () => "genuine",
  },
  {
    num: "10",
    chapterCode: "Ch. 16",
    act: "ACT IV · CODE, LOAD & OPEN SEAT",
    durationSec: 23.7,
    title: "10 · The Same Problem, a New Substrate",
    subtitle: "v6 Technologist ↔ v5 Historian · Defeating AI Authority Drift (DEC-GATE-01)",
    quote: "“We built the fence, not the animal.” — Active Silence cracks ⊥ = ∅ open",
    visualExplainer:
      "Hidden coordinates creep outward, shrinking the visible slice and sealing the center Too Tight—until Active Silence pops ⊥ = ∅ back open. Evidence, never permission.",
    vIdx: 6,
    aIdx: 5,
    formalTheorem: "Contractible nerve collapse vs. preserved ⊥ = ∅ · DEC-GATE-01 (evidence, never permission)",
    instrumentMapping: "v6 Technologist ↔ v5 Historian · Too Tight AI crush → Active Silence cracks ⊥ = ∅ open",
    narrativeAnalogy: "Friend deferring to chatbot; safeguards move hearts (2016) → agreements (2017) → code (2026)",
    cam: { r0: 21.0, rMid: 24.5, r1: 14.5, yaw0: 25.95, yaw1: 27.65, pitch0: 0.24, pitch1: 0.16 },
    slice: { x4_0: 1.38, x5_0: 1.02, x4_1: 0.08, x5_1: 0.05, rIn: 0.95, rOut: 2.0 },
    state: { beta0: 4.5, beta1: 1.4, tau0: 0.50, tau1: 0.28, coh0: 1.0, coh1: 1.38, gammaRate: 0.45 },
    regimeAt: (u) => (u < 0.48 ? "too-tight" : "genuine"),
  },
  {
    num: "11",
    chapterCode: "Ch. 18",
    act: "ACT IV · CODE, LOAD & OPEN SEAT",
    durationSec: 24.73,
    title: "11 · Reliable Under Load",
    subtitle: "v7 Artist ↔ v4 Strategist · Independent 3D NS triaxial sweep β_S ∈ [−½, +1]",
    quote: "“You don’t win by matching power, you win by geometry.”",
    visualExplainer:
      "Watch the top-right 6-kernel Lean readout: while the hollow center holds steady, the independent fluid load ratio sweeps 2:1 tube → 1:1 saddle → 1:2 sheet and back.",
    vIdx: 7,
    aIdx: 4,
    formalTheorem: "v2 6-kernel comparator: 2I₂ ≤ (4/3)S₂W₂ (√2/3), 1/(1+β_S) over [−½,+1], w(K_n) ≥ n−1",
    instrumentMapping: "Genuine S³ → S² locked · Independent 3D NS triaxial sweep β_S: −0.5 → 0.0 → +1.0 → 0.0",
    narrativeAnalogy: "Album ‘Truth Survives’ + daily breakfast council draining off-slice (x₄, x₅) → (0, 0)",
    cam: { r0: 14.5, rMid: 19.5, r1: 11.5, yaw0: 27.65, yaw1: 30.79, pitch0: 0.18, pitch1: 0.34 },
    slice: { x4_0: 0.85, x5_0: 0.65, x4_1: 0.0, x5_1: 0.0, rIn: 0.95, rOut: 2.0 },
    state: { beta0: 1.5, beta1: 1.2, tau0: 0.30, tau1: 0.26, coh0: 1.35, coh1: 1.50, gammaRate: 0.62 },
    regimeAt: () => "genuine",
    showTriaxial: true,
  },
  {
    num: "12",
    chapterCode: "Ch. 19",
    act: "ACT IV · CODE, LOAD & OPEN SEAT",
    durationSec: 24.03,
    title: "12 · Somebody Always Asks Now",
    subtitle: "v9 Storyteller ↔ v2 Synthesizer · Emergence out of the empty blind ⊥ = ∅",
    quote: "“Business. Software. A song… They’re all the footsteps. The blind is empty.”",
    visualExplainer:
      "Starting right inside the hollow center, the camera glides backward through the open seam until the whole sphere sits in daylight with (x₄, x₅) = (0, 0).",
    vIdx: 9,
    aIdx: 2,
    formalTheorem: "Sustained Leray descent on S³ → S² (|c₁| = 1, |Lk| = 1, ⊥ = ∅, δg = 1)",
    instrumentMapping: "POV inside hollow origin → expansive emergence through v9 ↔ v2 seam into full view",
    narrativeAnalogy: "8-year-old boy stands up inside the empty blind; four local sections glue cleanly in daylight",
    cam: { r0: 11.5, rMid: 5.4, r1: 26.5, yaw0: 30.79, yaw1: 32.90, pitch0: 0.08, pitch1: 0.44 },
    slice: { x4_0: 0.0, x5_0: 0.0, x4_1: 0.0, x5_1: 0.0, rIn: 0.95, rOut: 2.0 },
    state: { beta0: 1.0, beta1: 0.9, tau0: 0.26, tau1: 0.24, coh0: 1.35, coh1: 1.48, gammaRate: 0.30 },
    regimeAt: () => "genuine",
  },
];

let pentarchyCursor = 0;
export const PENTARCHY_BEATS: readonly PentarchyBeatSpec[] = Object.freeze(
  RAW_BEATS.map((b, index) => {
    const startSec = pentarchyCursor;
    const endSec = pentarchyCursor + b.durationSec;
    pentarchyCursor = endSec;
    return {
      index,
      num: b.num,
      chapterCode: b.chapterCode,
      act: b.act,
      durationSec: b.durationSec,
      startSec,
      endSec,
      title: b.title,
      subtitle: b.subtitle,
      quote: b.quote,
      visualExplainer: b.visualExplainer,
      audioSrc: `/compass-views/pentarchy-voice/beat-${b.num}.mp3`,
      primaryVertexIndex: b.vIdx,
      antipodeVertexIndex: b.aIdx,
      formalTheorem: b.formalTheorem,
      instrumentMapping: b.instrumentMapping,
      narrativeAnalogy: b.narrativeAnalogy,
    };
  }),
);

export const PENTARCHY_SEQUENCE_DURATION_SEC = pentarchyCursor;

const TAU = Math.PI * 2;

function smoothstep(x: number): number {
  const t = Math.max(0, Math.min(1, x));
  return t * t * (3 - 2 * t);
}

function lerp(a: number, b: number, t: number): number {
  return a + (b - a) * t;
}

function lerp3(a: number, mid: number | undefined, b: number, u: number): number {
  if (mid === undefined) return lerp(a, b, smoothstep(u));
  if (u < 0.5) return lerp(a, mid, smoothstep(u * 2));
  return lerp(mid, b, smoothstep((u - 0.5) * 2));
}

function lerpAngle(a: number, b: number, t: number): number {
  let diff = ((b - a + Math.PI) % TAU) - Math.PI;
  if (diff < -Math.PI) diff += TAU;
  return (((a + diff * t) % TAU) + TAU) % TAU;
}

export function evaluatePentarchySequence(tSec: number): PentarchySequenceFrame {
  const clamped = Math.max(0, Math.min(PENTARCHY_SEQUENCE_DURATION_SEC, tSec));
  let idx = PENTARCHY_BEATS.length - 1;
  for (let i = 0; i < PENTARCHY_BEATS.length; i++) {
    if (clamped < PENTARCHY_BEATS[i]!.endSec) {
      idx = i;
      break;
    }
  }
  const b = RAW_BEATS[idx]!;
  const beatSpec = PENTARCHY_BEATS[idx]!;
  const beatLocalSec = Math.max(0, clamped - beatSpec.startSec);
  const u = Math.max(0, Math.min(1, beatLocalSec / beatSpec.durationSec));
  const s = smoothstep(u);

  const prevV = SKILL_VERTICES[RAW_BEATS[Math.max(0, idx - 1)]!.vIdx]!;
  const targetV = SKILL_VERTICES[b.vIdx]!;
  const theta = Math.max(0.22, Math.min(Math.PI - 0.22, lerp(prevV.theta, targetV.theta, s)));
  const phi = lerpAngle(prevV.phi, targetV.phi, s);
  const gamma = (((clamped * b.state.gammaRate) % TAU) + TAU) % TAU;
  const gripBeta = lerp(b.state.beta0, b.state.beta1, s);
  const chordThreshold = lerp(b.state.tau0, b.state.tau1, s);
  const latticeRegime = b.regimeAt(u);
  const latticeCoherenceRatio = lerp(b.state.coh0, b.state.coh1, s);

  const hidden4 = lerp(b.slice.x4_0, b.slice.x4_1, s);
  const hidden5 = lerp(b.slice.x5_0, b.slice.x5_1, s);
  const slice = sliceGeometry(
    {
      innerRadius: b.slice.rIn,
      outerRadius: b.slice.rOut,
      capAngle: theta,
      decayRate: 0.4,
      duration: 1.0,
    },
    hidden4,
    hidden5,
  );

  let triaxialBetaS: number | null = null;
  let triaxialFactor: number | null = null;
  if (b.showTriaxial) {
    if (u < 0.35) triaxialBetaS = lerp(-0.5, 0.0, smoothstep(u / 0.35));
    else if (u < 0.72) triaxialBetaS = lerp(0.0, 1.0, smoothstep((u - 0.35) / 0.37));
    else triaxialBetaS = lerp(1.0, 0.0, smoothstep((u - 0.72) / 0.28));
    triaxialFactor = 1 / (1 + triaxialBetaS);
  }

  const cameraRadius = lerp3(b.cam.r0, b.cam.rMid, b.cam.r1, u);
  const cameraYaw = lerp(b.cam.yaw0, b.cam.yaw1, s);
  const cameraPitch = lerp(b.cam.pitch0, b.cam.pitch1, s);

  return {
    tSec: clamped,
    beat: beatSpec,
    beatLocalSec,
    beatProgress: u,
    theta,
    phi,
    gamma,
    gripBeta,
    chordThreshold,
    latticeRegime,
    latticeCoherenceRatio,
    hidden4,
    hidden5,
    slice,
    triaxialBetaS,
    triaxialFactor,
    cameraYaw,
    cameraPitch,
    cameraRadius,
  };
}
