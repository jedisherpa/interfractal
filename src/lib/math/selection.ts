import type {
  FieldSample,
  SelectionParameters,
  ShellParameters,
  ThresholdEvaluation,
  Vec5,
} from "./types.ts";
import {
  BIHARMONIC_CONSTANT,
  biharmonicKernel,
  requireFinite,
  shellVolume,
  validateShellParameters,
} from "./kernel.ts";

function sum(values: readonly number[]): number {
  let total = 0;
  let correction = 0;
  for (const value of values) {
    const adjusted = value - correction;
    const next = total + adjusted;
    correction = next - total - adjusted;
    total = next;
  }
  return total;
}

function radicalInverse(index: number, base: number): number {
  let remainder = index;
  let factor = 1 / base;
  let value = 0;
  while (remainder > 0) {
    value += (remainder % base) * factor;
    remainder = Math.floor(remainder / base);
    factor /= base;
  }
  return value;
}

/**
 * Deterministic equal-volume quadrature points in the FULL 5D shell.
 * Hammersley radial strata and Halton angular coordinates sample dx=r⁴dr dσ₄.
 * The prescribed capAngle is not a constraint in this separate optimization.
 */
export function sampleShellVolume(shell: ShellParameters, sampleCount = 2048): FieldSample[] {
  validateShellParameters(shell);
  if (!Number.isInteger(sampleCount) || sampleCount < 1 || sampleCount > 65536) {
    throw new RangeError("Sample count must be an integer between 1 and 65536.");
  }
  const volume = shellVolume(shell.innerRadius, shell.outerRadius);
  if (!(volume > 0)) throw new RangeError("Shell volume is below the numerical range.");
  const relativeInner = shell.innerRadius / shell.outerRadius;
  const innerFifth = relativeInner ** 5;
  // Stable for thin shells, including relativeInner close to one.
  const fifthWidth =
    (1 - relativeInner) *
    (1 + relativeInner + relativeInner ** 2 + relativeInner ** 3 + relativeInner ** 4);
  const weight = volume / sampleCount;
  if (!(weight > 0)) throw new RangeError("Sample weights are below the numerical range.");
  return Array.from({ length: sampleCount }, (_, id) => {
    const index = id + 1;
    const radius =
      shell.outerRadius * (innerFifth + ((id + 0.5) / sampleCount) * fifthWidth) ** 0.2;
    // For uniform S⁴, z=x3/r has CDF (2+3z-z³)/4. This is its inverse.
    const z = 2 * Math.sin(Math.asin(2 * radicalInverse(index, 2) - 1) / 3);
    const transverse = Math.sqrt(Math.max(0, 1 - z * z));
    const split = radicalInverse(index, 3);
    const angleA = 2 * Math.PI * radicalInverse(index, 5);
    const angleB = 2 * Math.PI * radicalInverse(index, 7);
    // Three independent uniform parameters produce a round S³ direction.
    const first = transverse * Math.sqrt(split);
    const second = transverse * Math.sqrt(1 - split);
    const position: Vec5 = [
      radius * first * Math.cos(angleA),
      radius * first * Math.sin(angleA),
      radius * z,
      radius * second * Math.cos(angleB),
      radius * second * Math.sin(angleB),
    ];
    return { id, position, radius, weight, score: biharmonicKernel(radius), selector: 0 };
  });
}

/**
 * Exact threshold/tie solution of the finite weighted linear program, subject
 * to binary64 rounding. Samples remain in their original order and are copied.
 * A positive-weight singular score has an infinite objective if any is selected.
 */
export function solveWeightedThreshold(
  samples: readonly FieldSample[],
  requestedMass: number,
): ThresholdEvaluation {
  requireFinite(requestedMass, "Requested mass");
  for (const sample of samples) {
    requireFinite(sample.weight, "Sample weight");
    if (sample.weight < 0) throw new RangeError("Sample weights must be nonnegative.");
    if (!Number.isFinite(sample.score) && sample.score !== Number.POSITIVE_INFINITY) {
      throw new RangeError("Scores must be finite or an explicit positive source singularity.");
    }
    if (
      sample.position.length !== 5 ||
      sample.position.some((coordinate) => !Number.isFinite(coordinate))
    ) {
      throw new RangeError("Every sample must retain five finite source coordinates.");
    }
  }
  const totalMass = sum(samples.map((sample) => sample.weight));
  requireFinite(totalMass, "Total mass");
  if (requestedMass < 0 || requestedMass > totalMass) {
    throw new RangeError("Requested mass must be between zero and total sample mass.");
  }
  const result = samples.map((sample) => ({ ...sample, selector: 0 }));
  const ranked = result
    .map((_, index) => index)
    .sort((a, b) => {
      const sa = result[a].score;
      const sb = result[b].score;
      return sa === sb ? a - b : sa > sb ? -1 : 1;
    });
  let threshold = Number.POSITIVE_INFINITY;
  let allocatedMass = 0;
  let massCorrection = 0;
  let start = 0;
  while (start < ranked.length && requestedMass > allocatedMass) {
    const score = result[ranked[start]].score;
    let end = start + 1;
    while (end < ranked.length && result[ranked[end]].score === score) end += 1;
    const tied = ranked.slice(start, end);
    const levelMass = sum(tied.map((index) => result[index].weight));
    if (levelMass > 0) {
      const remaining = requestedMass - allocatedMass;
      const fraction = requestedMass === totalMass ? 1 : Math.min(1, remaining / levelMass);
      for (const index of tied) result[index].selector = fraction;
      threshold = score;
      if (fraction < 1) break;
      const adjusted = levelMass - massCorrection;
      const next = allocatedMass + adjusted;
      massCorrection = next - allocatedMass - adjusted;
      allocatedMass = next;
    }
    start = end;
  }
  const selectedMass = sum(result.map((sample) => sample.weight * sample.selector));
  let objective = 0;
  if (
    result.some(
      (sample) => sample.score === Number.POSITIVE_INFINITY && sample.weight * sample.selector > 0,
    )
  ) {
    objective = Number.POSITIVE_INFINITY;
  } else {
    objective = sum(
      result.map((sample) => {
        if (sample.selector === 0 || sample.weight === 0) return 0;
        const contribution = sample.score * (sample.weight * sample.selector);
        requireFinite(contribution, "Selected objective contribution");
        return contribution;
      }),
    );
    requireFinite(objective, "Selected objective");
  }
  return {
    samples: result,
    threshold,
    selectedMass,
    requestedMass,
    totalMass,
    objective,
    massResidual: selectedMass - requestedMass,
  };
}

/** Off-center free-space score on the full shell, with source (0,0,offset,0,0). */
export function evaluateSelection(
  shell: ShellParameters,
  selection: SelectionParameters,
  sampleCount = 2048,
): ThresholdEvaluation {
  requireFinite(selection.massFraction, "Mass fraction");
  requireFinite(selection.sourceOffset, "Source offset");
  if (selection.massFraction < 0 || selection.massFraction > 1) {
    throw new RangeError("Mass fraction must be between zero and one.");
  }
  const samples = sampleShellVolume(shell, sampleCount).map((sample) => ({
    ...sample,
    score: biharmonicKernel(
      Math.hypot(
        sample.position[0],
        sample.position[1],
        sample.position[2] - selection.sourceOffset,
        sample.position[3],
        sample.position[4],
      ),
    ),
  }));
  const totalMass = sum(samples.map((sample) => sample.weight));
  const result = solveWeightedThreshold(samples, selection.massFraction * totalMass);
  // Zero threshold selects the entire continuous domain for the positive kernel.
  if (selection.massFraction === 1) result.threshold = 0;
  return result;
}

/** Φ₅(x-y)≥threshold iff |x-y|≤this radius; endpoint conventions are explicit. */
export function thresholdBallRadius(threshold: number): number {
  if (threshold === Number.POSITIVE_INFINITY) return 0;
  requireFinite(threshold, "Score threshold");
  if (threshold < 0) throw new RangeError("The positive kernel requires a nonnegative threshold.");
  return threshold === 0 ? Number.POSITIVE_INFINITY : BIHARMONIC_CONSTANT / threshold;
}

export interface ThresholdCap {
  kind: "empty" | "full" | "cap";
  /** Angle is measured toward axisSign * e3. */
  axisSign: 1 | -1;
  cosine: number;
}

/** Intersect the threshold ball with a radius-r S⁴ shell; it is not an S² mass formula. */
export function shellCapThresholdCosine(
  radius: number,
  sourceOffset: number,
  ballRadius: number,
): ThresholdCap {
  requireFinite(radius, "Shell radius");
  requireFinite(sourceOffset, "Source offset");
  if (
    radius < 0 ||
    ballRadius < 0 ||
    (!Number.isFinite(ballRadius) && ballRadius !== Number.POSITIVE_INFINITY)
  ) {
    throw new RangeError("Shell and threshold-ball radii must be nonnegative.");
  }
  const distance = Math.abs(sourceOffset);
  const axisSign = sourceOffset < 0 ? -1 : 1;
  if (ballRadius >= radius + distance) return { kind: "full", cosine: -1, axisSign };
  if (ballRadius < Math.abs(radius - distance)) return { kind: "empty", cosine: 1, axisSign };
  if (radius === 0 || distance === 0) return { kind: "full", cosine: -1, axisSign };
  const scale = Math.max(radius, distance, ballRadius);
  const r = radius / scale;
  const d = distance / scale;
  const rho = ballRadius / scale;
  const cosine = Math.max(-1, Math.min(1, (r * r + d * d - rho * rho) / (2 * r * d)));
  return { kind: "cap", cosine, axisSign };
}
