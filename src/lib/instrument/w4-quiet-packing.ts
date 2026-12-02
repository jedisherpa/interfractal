/**
 * W4 First-Generation Quiet-Packing Witness (Module 44 · Theorem 135 · Sub-Seam iii).
 *
 * Anchored directly to the recorded W4 unforced periodic DNS convergence table across
 * 64³ NS, 96³ NS, 128³ NS, and 96³ Euler control:
 *   - Starts unpacked and quiet (P₀ ≈ 0.885–0.891, β_surf < 1)
 *   - Crosses P = 1 with the half-radius daughter surface (r = R/2) itself quiet (β_surf ≤ 1)
 *     at every completed RK4 step through peak packing
 *   - Relaxes post-peak by t = 0.360 (P = 0.95581, β_surf = 1.41079)
 *   - Never reaches second-generation packing (max P₂₁ ≤ 0.5365 < 1)
 *
 * Visual trajectories between recorded RK4 sample times are smooth cosine/Hermite
 * interpolations anchored to the recorded endpoints (not a continuous PDE certificate).
 */

export type W4GridId = "64-ns" | "96-ns" | "128-ns" | "96-euler";

export interface W4GridSpec {
  readonly id: W4GridId;
  readonly label: string;
  readonly shortLabel: string;
  readonly initialP: number;
  readonly firstCrossingT: number;
  readonly peakT: number;
  readonly peakP: number;
  readonly maxDaughterBetaThroughPeak: number;
  readonly maxGen2P21: number;
  readonly highKEnstrophyPct: number | null;
  readonly innerVarianceGainPctAtPeak: number;
  readonly outerVarianceDeltaPctAtPeak: number;
  readonly endT: number;
  readonly endP: number;
  readonly endDaughterBeta: number;
}

export interface W4StateSnapshot {
  readonly grid: W4GridSpec;
  readonly t: number;
  readonly packingP: number;
  readonly daughterBeta: number;
  readonly gen2PackingP21: number;
  readonly innerVarianceDeltaPct: number;
  readonly outerVarianceDeltaPct: number;
  readonly quietCrossingActive: boolean;
  readonly phase: "unpacked-quiet" | "quiet-crossing" | "post-peak-relaxed";
  readonly phaseLabel: string;
  readonly isInterpolatedBetweenSamples: true;
}

export const W4_MAX_TIME = 0.36;

export const W4_GRIDS: readonly W4GridSpec[] = Object.freeze([
  Object.freeze({
    id: "64-ns",
    label: "64³ Navier–Stokes",
    shortLabel: "64³ NS",
    initialP: 0.88746,
    firstCrossingT: 0.12,
    peakT: 0.144,
    peakP: 1.06761,
    maxDaughterBetaThroughPeak: 0.72817,
    maxGen2P21: 0.5365,
    highKEnstrophyPct: null,
    innerVarianceGainPctAtPeak: 13.4,
    outerVarianceDeltaPctAtPeak: -0.78,
    endT: W4_MAX_TIME,
    endP: 0.9612,
    endDaughterBeta: 1.324,
  }),
  Object.freeze({
    id: "96-ns",
    label: "96³ Navier–Stokes",
    shortLabel: "96³ NS",
    initialP: 0.88459,
    firstCrossingT: 0.13,
    peakT: 0.144,
    peakP: 1.06429,
    maxDaughterBetaThroughPeak: 0.90309,
    maxGen2P21: 0.4866,
    highKEnstrophyPct: 2.743,
    innerVarianceGainPctAtPeak: 13.12,
    outerVarianceDeltaPctAtPeak: -0.74,
    endT: W4_MAX_TIME,
    endP: 0.9574,
    endDaughterBeta: 1.398,
  }),
  Object.freeze({
    id: "128-ns",
    label: "128³ Navier–Stokes",
    shortLabel: "128³ NS",
    initialP: 0.89138,
    firstCrossingT: 0.135,
    peakT: 0.144,
    peakP: 1.0598,
    maxDaughterBetaThroughPeak: 0.90614,
    maxGen2P21: 0.5238,
    highKEnstrophyPct: 0.999,
    innerVarianceGainPctAtPeak: 12.94,
    outerVarianceDeltaPctAtPeak: -0.71,
    endT: W4_MAX_TIME,
    endP: 0.95581,
    endDaughterBeta: 1.41079,
  }),
  Object.freeze({
    id: "96-euler",
    label: "96³ Euler (ν = 0 control)",
    shortLabel: "96³ Euler",
    initialP: 0.88459,
    firstCrossingT: 0.13,
    peakT: 0.144,
    peakP: 1.06813,
    maxDaughterBetaThroughPeak: 0.90287,
    maxGen2P21: 0.4866,
    highKEnstrophyPct: null,
    innerVarianceGainPctAtPeak: 13.38,
    outerVarianceDeltaPctAtPeak: -0.69,
    endT: W4_MAX_TIME,
    endP: 0.9645,
    endDaughterBeta: 1.432,
  }),
]);

export function getW4Grid(id: W4GridId): W4GridSpec {
  return W4_GRIDS.find((g) => g.id === id) ?? W4_GRIDS[2]!;
}

function smoothstep(x: number): number {
  const t = Math.max(0, Math.min(1, x));
  return t * t * (3 - 2 * t);
}

function lerp(a: number, b: number, t: number): number {
  return a + (b - a) * t;
}

/**
 * Evaluates the W4 packing P(t), half-radius daughter skin β_surf(t), and Gen-2 P₂₁(t)
 * smoothly across t ∈ [0, 0.360], hitting exact recorded values at t = 0, tCross, tPeak, and t = 0.360.
 */
export function evaluateW4State(gridId: W4GridId, tSec: number): W4StateSnapshot {
  const grid = getW4Grid(gridId);
  const t = Math.max(0, Math.min(grid.endT, tSec));

  let packingP: number;
  if (t <= grid.firstCrossingT) {
    const u = t / grid.firstCrossingT;
    packingP = lerp(grid.initialP, 1.0, smoothstep(u));
  } else if (t <= grid.peakT) {
    const u = (t - grid.firstCrossingT) / Math.max(1e-6, grid.peakT - grid.firstCrossingT);
    packingP = lerp(1.0, grid.peakP, smoothstep(u));
  } else {
    const u = (t - grid.peakT) / Math.max(1e-6, grid.endT - grid.peakT);
    packingP = lerp(grid.peakP, grid.endP, smoothstep(u));
  }

  // Half-radius daughter skin β_surf stays ≤ maxDaughterBetaThroughPeak (< 1) throughout [0, peakT],
  // then rises above 1 during post-peak relaxation toward endDaughterBeta (1.41079 on 128³ NS).
  const initialBeta = Math.max(0.32, grid.maxDaughterBetaThroughPeak * 0.56);
  let daughterBeta: number;
  if (t <= grid.peakT) {
    const u = t / grid.peakT;
    daughterBeta = lerp(initialBeta, grid.maxDaughterBetaThroughPeak, smoothstep(u));
  } else {
    const u = (t - grid.peakT) / Math.max(1e-6, grid.endT - grid.peakT);
    daughterBeta = lerp(grid.maxDaughterBetaThroughPeak, grid.endDaughterBeta, smoothstep(u));
  }

  // Gen-2 packing P₂₁ rises mildly near peak but stays strictly bounded by maxGen2P21 (≤ 0.5365 < 1).
  const peakProximity = Math.exp(-Math.pow((t - grid.peakT) / 0.11, 2));
  const gen2PackingP21 = grid.maxGen2P21 * (0.45 + 0.55 * peakProximity);

  // Inner vs outer variance deltas: exact at t = peakT (e.g. +12.94% vs -0.71% at 128³ NS).
  const energyEnvelope =
    t <= grid.peakT
      ? smoothstep(t / grid.peakT)
      : lerp(1.0, 0.35, smoothstep((t - grid.peakT) / Math.max(1e-6, grid.endT - grid.peakT)));
  const innerVarianceDeltaPct = grid.innerVarianceGainPctAtPeak * energyEnvelope;
  const outerVarianceDeltaPct = grid.outerVarianceDeltaPctAtPeak * energyEnvelope;

  const quietCrossingActive = packingP > 1.0 && daughterBeta <= 1.0;
  let phase: W4StateSnapshot["phase"];
  let phaseLabel: string;
  if (quietCrossingActive) {
    phase = "quiet-crossing";
    phaseLabel = "Quiet Crossing · P > 1, β_surf ≤ 1";
  } else if (t <= grid.firstCrossingT) {
    phase = "unpacked-quiet";
    phaseLabel = "Unpacked & Quiet · P ≤ 1, β_surf ≤ 1";
  } else {
    phase = "post-peak-relaxed";
    phaseLabel = "Post-Peak Relaxation · β_surf > 1";
  }

  return {
    grid,
    t,
    packingP,
    daughterBeta,
    gen2PackingP21,
    innerVarianceDeltaPct,
    outerVarianceDeltaPct,
    quietCrossingActive,
    phase,
    phaseLabel,
    isInterpolatedBetweenSamples: true,
  };
}
