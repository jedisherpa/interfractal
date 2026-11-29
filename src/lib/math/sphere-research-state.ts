import { ANALYTICAL_RESULTS } from "./research-tracks.ts";
import { SPHERE_MODE_LIMITS, type SphereModeParameters } from "./sphere-mode.ts";

/** Display annotations on the existing sphere; none of these inputs change its PDE model. */
export interface SphereResearchState {
  readonly enabled: boolean;
  readonly focus: string;
  readonly parameters: SphereModeParameters;
}

export const DEFAULT_SPHERE_RESEARCH_STATE: SphereResearchState = Object.freeze({
  enabled: true,
  focus: "modes",
  parameters: Object.freeze({ mode: 4, amplitude: 0.35, phase: 0 }),
});

export class SphereResearchStateError extends Error {
  readonly path: string;
  readonly reason: string;

  constructor(path: string, reason: string) {
    super(`${path}: ${reason}`);
    this.name = "SphereResearchStateError";
    this.path = path;
    this.reason = reason;
  }
}

const FOCI = new Set(["modes", ...ANALYTICAL_RESULTS.map((result) => result.id)]);

function fail(path: string, reason: string): never {
  throw new SphereResearchStateError(path, reason);
}

function requiredObject(
  value: unknown,
  path: string,
  allowed: readonly string[],
): Record<string, unknown> {
  if (typeof value !== "object" || value === null || Array.isArray(value)) {
    return fail(path, "expected a JSON object");
  }
  const prototype = Object.getPrototypeOf(value);
  if (prototype !== Object.prototype && prototype !== null) {
    return fail(path, "expected a plain JSON object");
  }
  if (Object.getOwnPropertySymbols(value).length) {
    return fail(path, "symbol keys are not supported");
  }
  for (const [key, descriptor] of Object.entries(Object.getOwnPropertyDescriptors(value))) {
    if (!allowed.includes(key)) return fail(`${path}.${key}`, "unknown parameter");
    if (!Object.hasOwn(descriptor, "value")) {
      return fail(`${path}.${key}`, "accessor fields are not supported");
    }
  }
  for (const key of allowed) {
    if (!Object.hasOwn(value, key)) return fail(`${path}.${key}`, "required parameter");
  }
  return value as Record<string, unknown>;
}

function numberInRange(value: unknown, path: string, minimum: number, maximum: number): number {
  if (typeof value !== "number" || !Number.isFinite(value)) {
    return fail(path, "expected a finite number");
  }
  if (value < minimum || value > maximum) {
    return fail(path, `must be between ${minimum} and ${maximum}`);
  }
  return value;
}

/** Validate an already-decoded research block and return detached, immutable display inputs. */
export function parseSphereResearchState(value: unknown): SphereResearchState {
  const raw = requiredObject(value, "research", ["enabled", "focus", "parameters"]);
  if (typeof raw.enabled !== "boolean") return fail("research.enabled", "expected a boolean");
  if (typeof raw.focus !== "string" || !FOCI.has(raw.focus)) {
    return fail("research.focus", "expected modes or a known analytical result id");
  }
  const values = requiredObject(raw.parameters, "research.parameters", [
    "mode",
    "amplitude",
    "phase",
  ]);
  const mode = numberInRange(
    values.mode,
    "research.parameters.mode",
    1,
    SPHERE_MODE_LIMITS.maximumMode,
  );
  if (!Number.isInteger(mode)) return fail("research.parameters.mode", "expected an integer");
  const parameters: SphereModeParameters = Object.freeze({
    mode,
    // Amplitude is pattern intensity, never the separate torus explorer's radial displacement δr/a.
    amplitude: numberInRange(
      values.amplitude,
      "research.parameters.amplitude",
      0,
      SPHERE_MODE_LIMITS.maximumAmplitude,
    ),
    phase: numberInRange(
      values.phase,
      "research.parameters.phase",
      0,
      SPHERE_MODE_LIMITS.maximumPhase,
    ),
  });
  return Object.freeze({ enabled: raw.enabled, focus: raw.focus, parameters });
}
