import type { Vec5 } from "./types.ts";

/** A prescribed scalar pattern, independent of the shell integral and fluid dynamics. */
export interface SphereModeParameters {
  readonly mode: number;
  readonly amplitude: number;
  /** Geometric phase in radians. */
  readonly phase: number;
}

export const SPHERE_MODE_LIMITS = Object.freeze({
  maximumMode: 128,
  maximumAmplitude: 0.8,
  maximumPhase: 2 * Math.PI,
});

export const SPHERE_MODE_PRESETS = Object.freeze([1, 4, 6, 16, 48, 64, 128] as const);

export interface SphereModeProfilePoint {
  readonly theta: number;
  readonly value: number;
}

function requireFinite(value: number, name: string): void {
  if (!Number.isFinite(value)) throw new RangeError(`${name} must be finite.`);
}

function validateOuterRadius(outerRadius: number): void {
  requireFinite(outerRadius, "Outer radius");
  if (outerRadius <= 0) throw new RangeError("Outer radius must be positive.");
}

export function validateSphereModeParameters(parameters: SphereModeParameters): void {
  if (
    !Number.isInteger(parameters.mode) ||
    parameters.mode < 1 ||
    parameters.mode > SPHERE_MODE_LIMITS.maximumMode
  ) {
    throw new RangeError(`Mode must be an integer from 1 to ${SPHERE_MODE_LIMITS.maximumMode}.`);
  }
  requireFinite(parameters.amplitude, "Pattern intensity");
  if (parameters.amplitude < 0 || parameters.amplitude > SPHERE_MODE_LIMITS.maximumAmplitude) {
    throw new RangeError(
      `Pattern intensity must be from 0 to ${SPHERE_MODE_LIMITS.maximumAmplitude}.`,
    );
  }
  requireFinite(parameters.phase, "Phase");
  if (parameters.phase < 0 || parameters.phase > SPHERE_MODE_LIMITS.maximumPhase) {
    throw new RangeError("Phase must be from 0 to 2π radians.");
  }
}

/** Display resolution only; it supplies no quadrature weights or shell samples. */
export function sphereModeResolution(mode: number) {
  if (!Number.isInteger(mode) || mode < 1 || mode > SPHERE_MODE_LIMITS.maximumMode) {
    throw new RangeError(`Mode must be an integer from 1 to ${SPHERE_MODE_LIMITS.maximumMode}.`);
  }
  return Object.freeze({ azimuthalSegments: Math.max(256, mode * 32), polarSegments: 96 });
}

/**
 * H_m(x)=ε Re[e^(iφ) ((x1+i x2)/b)^m]. Complex integer powers preserve
 * the polynomial's regular value at x1=x2=0 without introducing an angular singularity.
 * This evaluates the supplied full point; it never projects or renormalizes it onto a sphere.
 * The bound |H_m|≤ε applies on/in |x|≤b, not to arbitrary points outside that ball.
 */
export function evaluateSphereMode(
  point: Vec5,
  outerRadius: number,
  parameters: SphereModeParameters,
): number {
  validateSphereModeParameters(parameters);
  validateOuterRadius(outerRadius);
  if (!Array.isArray(point) || point.length !== 5 || !point.every(Number.isFinite)) {
    throw new RangeError("A sphere-mode point must have five finite coordinates.");
  }
  if (parameters.amplitude === 0) return 0;
  let real = point[0] / outerRadius;
  let imaginary = point[1] / outerRadius;
  let powerReal = 1;
  let powerImaginary = 0;
  let exponent = parameters.mode;
  while (exponent > 0) {
    if (exponent % 2 === 1) {
      const nextReal = powerReal * real - powerImaginary * imaginary;
      powerImaginary = powerReal * imaginary + powerImaginary * real;
      powerReal = nextReal;
    }
    exponent = Math.floor(exponent / 2);
    if (exponent > 0) {
      const nextReal = real * real - imaginary * imaginary;
      imaginary = 2 * real * imaginary;
      real = nextReal;
    }
  }
  const value =
    parameters.amplitude *
    (Math.cos(parameters.phase) * powerReal - Math.sin(parameters.phase) * powerImaginary);
  if (!Number.isFinite(value))
    throw new RangeError("Sphere-mode value exceeds the finite numerical range.");
  return value;
}

/** Peak on the outer sphere in a fixed (x4,x5) slice; empty and point slices have peak zero. */
export function sphereModeSlicePeak(
  outerRadius: number,
  hidden4: number,
  hidden5: number,
  parameters: SphereModeParameters,
): number {
  validateSphereModeParameters(parameters);
  validateOuterRadius(outerRadius);
  requireFinite(hidden4, "Hidden coordinate x4");
  requireFinite(hidden5, "Hidden coordinate x5");
  const hiddenRadius = Math.hypot(hidden4, hidden5);
  if (hiddenRadius >= outerRadius || parameters.amplitude === 0) return 0;
  // Match the canonical slice radius exactly; subtract before dividing near tangency.
  const visibleRadius = Math.sqrt((outerRadius - hiddenRadius) * (outerRadius + hiddenRadius));
  const visibleRatio =
    Number.isFinite(visibleRadius) && visibleRadius > 0
      ? visibleRadius / outerRadius
      : // Preserve general finite-radius behavior when the squared-radius product over/underflows.
        Math.sqrt(((outerRadius - hiddenRadius) / outerRadius) * (1 + hiddenRadius / outerRadius));
  return parameters.amplitude * visibleRatio ** parameters.mode;
}

/** Actual equatorial H_m values in the chosen slice, on the fixed global intensity scale. */
export function sampleSphereModeEquator(
  outerRadius: number,
  hidden4: number,
  hidden5: number,
  parameters: SphereModeParameters,
  window: "circumference" | "wavelength" = "circumference",
): readonly SphereModeProfilePoint[] {
  const peak = sphereModeSlicePeak(outerRadius, hidden4, hidden5, parameters);
  const oneWave = window === "wavelength";
  const extent = oneWave ? (2 * Math.PI) / parameters.mode : 2 * Math.PI;
  const segments = oneWave ? 256 : sphereModeResolution(parameters.mode).azimuthalSegments;
  return Array.from({ length: segments + 1 }, (_, index) => {
    const theta = (extent * index) / segments;
    return { theta, value: peak * Math.cos(parameters.mode * theta + parameters.phase) };
  });
}
