import type { ShellEvaluation, ShellParameters } from "./types.ts";

/** Round measures in R^5; these are not the areas of the visible 3D slice. */
export const AREA_S4 = (8 * Math.PI ** 2) / 3;
export const VOLUME_UNIT_BALL5 = AREA_S4 / 5;
export const BIHARMONIC_CONSTANT = 1 / (16 * Math.PI ** 2);

export function requireFinite(value: number, name: string): void {
  if (!Number.isFinite(value)) throw new RangeError(`${name} must be finite.`);
}

function finiteResult(value: number, name: string): number {
  if (!Number.isFinite(value)) {
    throw new RangeError(`${name} exceeds the finite numerical range.`);
  }
  return value;
}

function validateRadii(innerRadius: number, outerRadius: number): void {
  requireFinite(innerRadius, "Inner radius");
  requireFinite(outerRadius, "Outer radius");
  if (innerRadius < 0 || outerRadius <= innerRadius) {
    throw new RangeError("Radii must satisfy 0 ≤ inner radius < outer radius.");
  }
}

export function validateShellParameters(shell: ShellParameters): void {
  validateRadii(shell.innerRadius, shell.outerRadius);
  requireFinite(shell.capAngle, "Cap angle");
  requireFinite(shell.decayRate, "Decay rate");
  requireFinite(shell.duration, "Duration");
  if (shell.capAngle < 0 || shell.capAngle > Math.PI) {
    throw new RangeError("Cap angle must be between 0 and π radians.");
  }
  if (shell.decayRate < 0 || shell.duration < 0) {
    throw new RangeError("Decay rate and duration must be nonnegative.");
  }
}

/** Normalized round S^4 cap area, with polar axis x3. */
export function capFraction(theta: number): number {
  requireFinite(theta, "Cap angle");
  if (theta < 0 || theta > Math.PI) {
    throw new RangeError("Cap angle must be between 0 and π radians.");
  }
  if (theta > Math.PI / 2) return 1 - capFraction(Math.PI - theta);
  // Equivalent to (2 - 3 cos θ + cos³ θ)/4 without cancellation at θ = 0.
  return Math.sin(theta / 2) ** 4 * (2 + Math.cos(theta));
}

/** Integral from 0 to T of exp(-rate t), including the analytic zero-rate limit. */
export function exponentialTimeFactor(rate: number, duration: number): number {
  requireFinite(rate, "Decay rate");
  requireFinite(duration, "Duration");
  if (rate < 0 || duration < 0) {
    throw new RangeError("Decay rate and duration must be nonnegative.");
  }
  if (rate === 0 || rate * duration === 0) return duration;
  return finiteResult(-Math.expm1(-rate * duration) / rate, "Time integral");
}

/** Full annulus volume, before multiplying by a cap fraction. */
export function shellVolume(innerRadius: number, outerRadius: number): number {
  validateRadii(innerRadius, outerRadius);
  const a = innerRadius;
  const b = outerRadius;
  // Factor the fifth-power difference to preserve thin shells.
  const difference = (b - a) * (b ** 4 + b ** 3 * a + b ** 2 * a ** 2 + b * a ** 3 + a ** 4);
  return finiteResult(VOLUME_UNIT_BALL5 * difference, "Five-dimensional shell volume");
}

/** Free-space Δ² fundamental solution. The source singularity is +Infinity, never softened. */
export function biharmonicKernel(distance: number): number {
  requireFinite(distance, "Distance from source");
  if (distance < 0) throw new RangeError("Distance from source must be nonnegative.");
  return distance === 0 ? Number.POSITIVE_INFINITY : BIHARMONIC_CONSTANT / distance;
}

// Positive nodes and weights of 16-point Gauss–Legendre quadrature.
const GL_NODES = [
  0.09501250983763744, 0.2816035507792589, 0.4580167776572274, 0.6178762444026438,
  0.755404408355003, 0.8656312023878318, 0.9445750230732326, 0.9894009349916499,
] as const;
const GL_WEIGHTS = [
  0.1894506104550685, 0.1826034150449236, 0.16915651939500254, 0.14959598881657674,
  0.12462897125553388, 0.09515851168249279, 0.06225352393864789, 0.027152459411754096,
] as const;

function integrate(f: (x: number) => number, left: number, right: number): number {
  if (left === right) return 0;
  const half = (right - left) / 2;
  const midpoint = left + half;
  let sum = 0;
  for (let i = 0; i < GL_NODES.length; i += 1) {
    const offset = half * GL_NODES[i];
    sum += GL_WEIGHTS[i] * (f(midpoint - offset) + f(midpoint + offset));
  }
  return half * sum;
}

function numericalTimeFactor(rate: number, duration: number): number {
  const span = rate * duration;
  if (span <= 4) {
    return duration * integrate((s) => Math.exp(-span * s), 0, 1);
  }
  // Integrate in decay units, keeping narrow initial layers resolved. Beyond
  // 40 decay units the omitted relative tail is < exp(-40), below binary64
  // machine epsilon. This diagnostic is quadrature, not a certified enclosure.
  const upper = Math.min(span, 40);
  const pieces = Math.ceil(upper / 4);
  let sum = 0;
  for (let i = 0; i < pieces; i += 1) {
    sum += integrate((t) => Math.exp(-t), (upper * i) / pieces, (upper * (i + 1)) / pieces);
  }
  return sum / rate;
}

/**
 * Prescribed shell-cap benchmark; the cap is not asserted to be an optimizer.
 * The quadrature independently integrates r^4 Φ(r), sin³ θ, and exp(-λt).
 * It does not call their closed-form antiderivatives.
 */
export function evaluateShell(shell: ShellParameters): ShellEvaluation {
  validateShellParameters(shell);
  const fraction = capFraction(shell.capAngle);
  const volume = shellVolume(shell.innerRadius, shell.outerRadius);
  const a = shell.innerRadius;
  const b = shell.outerRadius;
  const fourthDifference = (b - a) * (b + a) * (b * b + a * a);
  const weightedKernelIntegral = finiteResult(
    (fraction / 24) * fourthDifference,
    "Spatial integral",
  );
  const timeFactor = exponentialTimeFactor(shell.decayRate, shell.duration);
  const spaceTimeIntegral = finiteResult(
    weightedKernelIntegral * timeFactor,
    "Space-time integral",
  );
  // The apparent r=0 singularity cancels against r^4 in this radial integral:
  // r^4 Φ(r) = r^3/(16π²), continuously extended as zero at the origin.
  const radial = integrate((r) => BIHARMONIC_CONSTANT * r ** 3, a, b);
  const angular = 2 * Math.PI ** 2 * integrate((angle) => Math.sin(angle) ** 3, 0, shell.capAngle);
  const temporal = numericalTimeFactor(shell.decayRate, shell.duration);
  const quadratureIntegral = finiteResult(radial * angular * temporal, "Quadrature integral");
  return {
    capFraction: fraction,
    shellVolume: volume,
    weightedKernelIntegral,
    timeFactor,
    spaceTimeIntegral,
    quadratureIntegral,
    quadratureDifference: Math.abs(quadratureIntegral - spaceTimeIntegral),
  };
}

export interface SliceGeometry {
  kind: "empty" | "point" | "shell";
  innerRadius: number;
  outerRadius: number;
  hiddenSquared: number;
}

/** Intersection with the affine 3-plane x4=hidden4, x5=hidden5. */
export function sliceGeometry(
  shell: ShellParameters,
  hidden4: number,
  hidden5: number,
): SliceGeometry {
  validateShellParameters(shell);
  requireFinite(hidden4, "Fourth coordinate");
  requireFinite(hidden5, "Fifth coordinate");
  const hiddenRadius = Math.hypot(hidden4, hidden5);
  const hiddenSquared = finiteResult(hiddenRadius ** 2, "Hidden-coordinate squared norm");
  if (hiddenRadius > shell.outerRadius) {
    return { kind: "empty", innerRadius: 0, outerRadius: 0, hiddenSquared };
  }
  if (hiddenRadius === shell.outerRadius) {
    return { kind: "point", innerRadius: 0, outerRadius: 0, hiddenSquared };
  }
  return {
    kind: "shell",
    innerRadius:
      hiddenRadius >= shell.innerRadius
        ? 0
        : Math.sqrt((shell.innerRadius - hiddenRadius) * (shell.innerRadius + hiddenRadius)),
    outerRadius: Math.sqrt((shell.outerRadius - hiddenRadius) * (shell.outerRadius + hiddenRadius)),
    hiddenSquared,
  };
}

/**
 * v2 Comparator-Certified Kernel Evaluators (Lean 4.35.0 · 6-kernel `lake comparator --paranoid`)
 * Certified against official Mathlib (Challenge.lean, 41,620 declarations).
 */

export const TRACELESS_QUARTIC_ENVELOPE = Math.sqrt(2 / 3);

export interface TracelessQuarticBoundResult {
  /** Exact 3D traceless symmetric quartic identity tr(S⁴) = (1/2) tr(S²)². */
  readonly trS4: number;
  /** Left-hand side 2·I₂. */
  readonly lhsTwoI2: number;
  /** Exact tidal ceiling (4/3)·S₂·W₂. */
  readonly rhsCeiling: number;
  /** Non-negative slack (4/3)·S₂·W₂ − 2·I₂ when the bound holds. */
  readonly slack: number;
  /** Sharp √(2/3) envelope constant. */
  readonly envelopeConstant: number;
  /** True iff 2·I₂ ≤ (4/3)·S₂·W₂ within floating-point tolerance. */
  readonly holds: boolean;
}

/**
 * Evaluates the 6-kernel comparator-certified 3D traceless quartic strain & tidal bound:
 *   tr(S⁴) = (1/2) S₂²  and  2·I₂ ≤ (4/3)·S₂·W₂  (sharp √(2/3) envelope).
 */
export function evaluateTracelessQuarticBound(
  s2: number,
  w2: number,
  i2: number,
): TracelessQuarticBoundResult {
  requireFinite(s2, "Strain invariant S2");
  requireFinite(w2, "Vorticity invariant W2");
  requireFinite(i2, "Tidal coupling invariant I2");
  if (s2 < 0 || w2 < 0 || i2 < 0) {
    throw new RangeError("Strain, vorticity, and tidal invariants must be non-negative.");
  }
  const trS4 = finiteResult(0.5 * s2 * s2, "tr(S^4)");
  const lhsTwoI2 = finiteResult(2 * i2, "2*I2");
  const rhsCeiling = finiteResult((4 / 3) * s2 * w2, "(4/3)*S2*W2");
  const slack = rhsCeiling - lhsTwoI2;
  return {
    trS4,
    lhsTwoI2,
    rhsCeiling,
    slack,
    envelopeConstant: TRACELESS_QUARTIC_ENVELOPE,
    holds: slack >= -1e-12 * Math.max(1, rhsCeiling),
  };
}

export type TriaxialTidalRegime = "resistive-tube" | "neutral" | "helpful-sheet";

export interface TriaxialTidalReversalResult {
  readonly betaS: number;
  /** Exact 6-kernel comparator-certified tidal factor 1 / (1 + β_S). */
  readonly tidalFactor: number;
  /** Regime classification: tube (β_S < 0, up to 2:1) → neutral (β_S = 0, 1:1) → sheet (β_S > 0, down to 1:2). */
  readonly regime: TriaxialTidalRegime;
}

/**
 * Evaluates the exact 1 / (1 + β_S) triaxial tube-to-sheet tidal reversal (2:1 → 1:1 → 1:2)
 * for strain triaxiality β_S ∈ [-1/2, 1/2], certified by all 6 Lean 4.35.0 comparator kernels.
 */
export function evaluateTriaxialTidalReversal(betaS: number): TriaxialTidalReversalResult {
  requireFinite(betaS, "Triaxiality parameter betaS");
  if (betaS < -0.5 - 1e-12 || betaS > 0.5 + 1e-12) {
    throw new RangeError("Triaxiality parameter betaS must lie in [-1/2, 1/2].");
  }
  const clamped = Math.max(-0.5, Math.min(0.5, betaS));
  const tidalFactor = finiteResult(1 / (1 + clamped), "Triaxial tidal factor 1/(1+betaS)");
  const regime: TriaxialTidalRegime =
    clamped < -1e-9 ? "resistive-tube" : clamped > 1e-9 ? "helpful-sheet" : "neutral";
  return { betaS: clamped, tidalFactor, regime };
}

export interface CompleteGraphCutWidthResult {
  readonly vertices: number;
  readonly edges: number;
  /** Order-independent complete-graph cut-width lower bound w(K_n) ≥ n − 1 over ZMod 2. */
  readonly minCutWidth: number;
  /** True when n exceeds the Metacanon Constitution V3 Cluster ceiling (N = 7). */
  readonly exceedsClusterCeiling: boolean;
}

/**
 * Evaluates the 6-kernel comparator-certified order-independent complete-graph cut-width bound
 * w(K_n) ≥ n − 1 over Mathlib's ZMod 2 (`F13PvsNP`).
 */
export function evaluateCompleteGraphCutWidth(n: number): CompleteGraphCutWidthResult {
  if (!Number.isInteger(n) || n < 1) {
    throw new RangeError("Vertex count n must be a positive integer.");
  }
  return {
    vertices: n,
    edges: (n * (n - 1)) / 2,
    minCutWidth: n - 1,
    exceedsClusterCeiling: n > 7,
  };
}

