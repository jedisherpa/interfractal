/** Exact geometric mode shapes, independent of a fluid equation or time integrator. */
export const AZIMUTHAL_GEOMETRY = Object.freeze({
  majorRadius: 2.2,
  minorRadius: 0.55,
  maximumAmplitude: 0.8,
  maximumMode: 128,
  samplesPerWave: 32,
  minimumAzimuthalSegments: 256,
  meridianSegments: 32,
});

export const AZIMUTHAL_MODE_PRESETS = Object.freeze([1, 4, 16, 64, 128] as const);

export interface AzimuthalParameters {
  readonly mode: number;
  /** Radial displacement amplitude divided by the fixed minor radius a. */
  readonly amplitude: number;
  /** A geometric phase angle in radians, independent of physical time. */
  readonly phase: number;
}

export interface AzimuthalMesh {
  readonly positions: Float32Array;
  readonly normals: Float32Array;
  readonly indices: Uint32Array;
  readonly azimuthalSegments: number;
  readonly meridianSegments: number;
}

export interface AzimuthalProfilePoint {
  readonly theta: number;
  /** δr/a, so the plotted amplitude is exactly ε. */
  readonly value: number;
}

const TAU = 2 * Math.PI;

function requireFinite(value: number, label: string): void {
  if (!Number.isFinite(value)) throw new RangeError(`${label} must be finite.`);
}

export function validateAzimuthalParameters(parameters: AzimuthalParameters): void {
  const { mode, amplitude, phase } = parameters;
  if (!Number.isInteger(mode) || mode < 0 || mode > AZIMUTHAL_GEOMETRY.maximumMode) {
    throw new RangeError(`Mode must be an integer from 0 to ${AZIMUTHAL_GEOMETRY.maximumMode}.`);
  }
  requireFinite(amplitude, "Amplitude");
  if (amplitude < 0 || amplitude > AZIMUTHAL_GEOMETRY.maximumAmplitude) {
    throw new RangeError(`Amplitude must be from 0 to ${AZIMUTHAL_GEOMETRY.maximumAmplitude}.`);
  }
  if (mode === 0 && amplitude !== 0) {
    throw new RangeError("The m = 0 reference is undeformed and requires zero amplitude.");
  }
  requireFinite(phase, "Phase");
}

export function azimuthalResolution(mode: number) {
  if (!Number.isInteger(mode) || mode < 0 || mode > AZIMUTHAL_GEOMETRY.maximumMode) {
    throw new RangeError(`Mode must be an integer from 0 to ${AZIMUTHAL_GEOMETRY.maximumMode}.`);
  }
  return Object.freeze({
    azimuthalSegments: Math.max(
      AZIMUTHAL_GEOMETRY.minimumAzimuthalSegments,
      mode * AZIMUTHAL_GEOMETRY.samplesPerWave,
    ),
    meridianSegments: AZIMUTHAL_GEOMETRY.meridianSegments,
  });
}

/** Normalized radial corrugation ε cos(mθ+φ). The m=0 reference has ε=0. */
export function azimuthalCorrugation(theta: number, parameters: AzimuthalParameters): number {
  validateAzimuthalParameters(parameters);
  requireFinite(theta, "Azimuth");
  return (
    parameters.amplitude * Math.cos(parameters.mode * (theta % TAU) + (parameters.phase % TAU))
  );
}

/**
 * Display embedding (r cosθ, a sin v, r sinθ), r=R+a cos v+εa cos(mθ+φ).
 * The second display coordinate is the physical vertical coordinate z.
 */
export function azimuthalTorusPoint(
  theta: number,
  meridian: number,
  parameters: AzimuthalParameters,
): readonly [number, number, number] {
  requireFinite(meridian, "Meridian angle");
  const thetaReduced = theta % TAU;
  const v = meridian % TAU;
  const { majorRadius: R, minorRadius: a } = AZIMUTHAL_GEOMETRY;
  const radius = R + a * Math.cos(v) + a * azimuthalCorrugation(theta, parameters);
  return [radius * Math.cos(thetaReduced), a * Math.sin(v), radius * Math.sin(thetaReduced)];
}

/** Uniform, seam-closed mesh with outward analytic normals and counterclockwise faces. */
export function buildAzimuthalMesh(parameters: AzimuthalParameters): AzimuthalMesh {
  validateAzimuthalParameters(parameters);
  const { azimuthalSegments, meridianSegments } = azimuthalResolution(parameters.mode);
  const stride = meridianSegments + 1;
  const vertexCount = (azimuthalSegments + 1) * stride;
  const positions = new Float32Array(vertexCount * 3);
  const normals = new Float32Array(vertexCount * 3);
  const indices = new Uint32Array(azimuthalSegments * meridianSegments * 6);
  const { majorRadius: R, minorRadius: a } = AZIMUTHAL_GEOMETRY;
  const phase = parameters.phase % TAU;
  const meridianCosines = Array.from({ length: stride }, (_, j) =>
    Math.cos((TAU * j) / meridianSegments),
  );
  const meridianSines = Array.from({ length: stride }, (_, j) =>
    Math.sin((TAU * j) / meridianSegments),
  );

  for (let i = 0; i <= azimuthalSegments; i += 1) {
    const theta = (TAU * i) / azimuthalSegments;
    const cosine = Math.cos(theta);
    const sine = Math.sin(theta);
    const modeAngle = parameters.mode * theta + phase;
    const displacement = parameters.amplitude * a * Math.cos(modeAngle);
    const radialDerivative = -parameters.amplitude * a * parameters.mode * Math.sin(modeAngle);
    for (let j = 0; j <= meridianSegments; j += 1) {
      const cv = meridianCosines[j];
      const sv = meridianSines[j];
      const radius = R + a * cv + displacement;
      const offset = (i * stride + j) * 3;
      positions[offset] = radius * cosine;
      positions[offset + 1] = a * sv;
      positions[offset + 2] = radius * sine;
      // ∂vX × ∂θX, divided by the positive factor a*r and normalized.
      const slope = radialDerivative / radius;
      const normalLength = Math.hypot(1, cv * slope);
      normals[offset] = (cv * (cosine + slope * sine)) / normalLength;
      normals[offset + 1] = sv / normalLength;
      normals[offset + 2] = (cv * (sine - slope * cosine)) / normalLength;
    }
  }

  let index = 0;
  for (let i = 0; i < azimuthalSegments; i += 1) {
    for (let j = 0; j < meridianSegments; j += 1) {
      const lower = i * stride + j;
      const next = lower + stride;
      indices[index++] = lower;
      indices[index++] = lower + 1;
      indices[index++] = next;
      indices[index++] = next;
      indices[index++] = lower + 1;
      indices[index++] = next + 1;
    }
  }
  return { positions, normals, indices, azimuthalSegments, meridianSegments };
}

export function sampleAzimuthalProfile(
  parameters: AzimuthalParameters,
  window: "circumference" | "wavelength" = "circumference",
): readonly AzimuthalProfilePoint[] {
  validateAzimuthalParameters(parameters);
  const oneWave = window === "wavelength" && parameters.mode > 0;
  const extent = oneWave ? TAU / parameters.mode : TAU;
  const segments = oneWave
    ? AZIMUTHAL_GEOMETRY.minimumAzimuthalSegments
    : azimuthalResolution(parameters.mode).azimuthalSegments;
  return Array.from({ length: segments + 1 }, (_, index) => {
    const theta = (extent * index) / segments;
    return { theta, value: azimuthalCorrugation(theta, parameters) };
  });
}
