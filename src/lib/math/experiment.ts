import {
  outflowDiagnostic,
  parseDnsDataset,
  relativeBleedScale,
  relativeTurnoverRadius,
  sheddingPrediction,
  type DnsDataset,
} from "./data.ts";
import { evaluateShell, sliceGeometry, validateShellParameters } from "./kernel.ts";
import { evaluateSelection } from "./selection.ts";
import {
  DEFAULT_SPHERE_RESEARCH_STATE,
  parseSphereResearchState,
  SphereResearchStateError,
  type SphereResearchState,
} from "./sphere-research-state.ts";
import type {
  MathScenario,
  SelectionParameters,
  ShellParameters,
  ViewParameters,
} from "./types.ts";

export const MAX_EXPERIMENT_BYTES = 4_000_000;
export const EXPERIMENT_SCHEMA_VERSION = 1 as const;
export const DEFAULT_EXPERIMENT_REFERENCE_RE = 10;
export const EXPERIMENT_REFERENCE_NU = 0.01;

export interface ExperimentDiagnostics {
  readonly reGamma: number;
  readonly ringAspectRatio: number;
  readonly nu: number;
  readonly beta: number;
  readonly radialVelocity: number;
  readonly radius: number;
  readonly referenceRe: number;
  readonly referenceNu: number;
}

export interface RestoredExperiment {
  readonly scenario: MathScenario;
  readonly shell: Readonly<ShellParameters>;
  readonly selection: Readonly<SelectionParameters>;
  readonly view: Readonly<ViewParameters>;
  readonly diagnostics: ExperimentDiagnostics;
  readonly comparisonDataset: DnsDataset | null;
  readonly research: SphereResearchState;
}

export class ExperimentDataError extends Error {
  readonly path: string;
  constructor(path: string, message: string) {
    super(`${path}: ${message}`);
    this.name = "ExperimentDataError";
    this.path = path;
  }
}

function fail(path: string, message: string): never {
  throw new ExperimentDataError(path, message);
}

function plainObject(
  value: unknown,
  path: string,
  allowed?: readonly string[],
): Record<string, unknown> {
  if (typeof value !== "object" || value === null || Array.isArray(value))
    return fail(path, "expected a JSON object");
  const prototype = Object.getPrototypeOf(value);
  if (prototype !== Object.prototype && prototype !== null)
    return fail(path, "expected a plain JSON object");
  if (Object.getOwnPropertySymbols(value).length)
    return fail(path, "symbol keys are not supported");
  for (const [key, descriptor] of Object.entries(Object.getOwnPropertyDescriptors(value))) {
    if (allowed && !allowed.includes(key)) return fail(`${path}.${key}`, "unknown parameter");
    if (!Object.hasOwn(descriptor, "value"))
      return fail(`${path}.${key}`, "accessor fields are not supported");
  }
  return value as Record<string, unknown>;
}

/**
 * Size-check object inputs without invoking getters, toJSON, or an imported
 * evaluator. Archived results are not interpreted, but still count toward the
 * resource limit. String inputs have already been bounded before JSON.parse.
 */
function validateObjectSize(value: unknown): void {
  let bytes = 0;
  const ancestors = new Set<object>();
  const encoder = new TextEncoder();
  const add = (amount: number) => {
    bytes += amount;
    if (bytes > MAX_EXPERIMENT_BYTES)
      fail("experiment", `content exceeds ${MAX_EXPERIMENT_BYTES} bytes`);
  };
  const quoted = (text: string) => {
    if (text.length > MAX_EXPERIMENT_BYTES)
      fail("experiment", `content exceeds ${MAX_EXPERIMENT_BYTES} bytes`);
    add(encoder.encode(JSON.stringify(text)).byteLength);
  };
  const visit = (item: unknown, depth: number): void => {
    if (depth > 64) return fail("experiment", "JSON structure is too deeply nested");
    if (item === null || item === undefined) {
      add(4);
      return;
    }
    if (typeof item === "string") {
      quoted(item);
      return;
    }
    if (typeof item === "number") {
      add(Number.isFinite(item) ? String(item).length : 4);
      return;
    }
    if (typeof item === "boolean") {
      add(item ? 4 : 5);
      return;
    }
    if (typeof item !== "object") return fail("experiment", "expected JSON-compatible values");
    if (ancestors.has(item)) return fail("experiment", "cyclic values are not JSON");
    ancestors.add(item);
    const array = Array.isArray(item);
    if (!array) plainObject(item, "experiment");
    else if (Object.getPrototypeOf(item) !== Array.prototype)
      return fail("experiment", "expected a plain JSON array");
    add(2);
    const descriptors = Object.getOwnPropertyDescriptors(item);
    if (array) {
      if (item.length > MAX_EXPERIMENT_BYTES / 2)
        return fail("experiment", "array exceeds the import limit");
      for (let index = 0; index < item.length; index += 1) {
        if (index > 0) add(1);
        const descriptor = descriptors[String(index)];
        if (descriptor && !Object.hasOwn(descriptor, "value"))
          return fail("experiment", "accessor fields are not supported");
        visit(descriptor?.value, depth + 1);
      }
    } else {
      let first = true;
      for (const [key, descriptor] of Object.entries(descriptors)) {
        if (!descriptor.enumerable || descriptor.value === undefined) continue;
        if (!first) add(1);
        first = false;
        quoted(key);
        add(1);
        visit(descriptor.value, depth + 1);
      }
    }
    ancestors.delete(item);
  };
  visit(value, 0);
}

function numberInRange(value: unknown, path: string, minimum: number, maximum: number): number {
  if (typeof value !== "number" || !Number.isFinite(value))
    return fail(path, "expected a finite number");
  if (value < minimum || value > maximum)
    return fail(path, `must be between ${minimum} and ${maximum}`);
  return value;
}

function positiveNumber(value: unknown, path: string): number {
  if (typeof value !== "number" || !Number.isFinite(value) || value <= 0)
    return fail(path, "expected a positive finite number");
  return value;
}

function readShell(value: unknown): Readonly<ShellParameters> {
  const raw = plainObject(value, "shell", [
    "innerRadius",
    "outerRadius",
    "capAngle",
    "decayRate",
    "duration",
  ]);
  const shell = {
    innerRadius: numberInRange(raw.innerRadius, "shell.innerRadius", 0.1, 3.9),
    outerRadius: numberInRange(raw.outerRadius, "shell.outerRadius", 0.2, 4),
    capAngle: numberInRange(raw.capAngle, "shell.capAngle", 0, Math.PI),
    decayRate: numberInRange(raw.decayRate, "shell.decayRate", 0, 3),
    duration: numberInRange(raw.duration, "shell.duration", 0, 10),
  };
  try {
    validateShellParameters(shell);
  } catch (error) {
    return fail("shell", error instanceof Error ? error.message : "invalid shell parameters");
  }
  // The controls maintain a 0.1 gap. Accommodate only roundoff in subtracting
  // two valid slider endpoints; keep the imported radii themselves unchanged.
  const tolerance = 8 * Number.EPSILON * Math.max(1, shell.outerRadius);
  if (shell.outerRadius - shell.innerRadius + tolerance < 0.1) {
    return fail("shell", "the outer radius must exceed the inner radius by at least 0.1");
  }
  return Object.freeze(shell);
}

function readSelection(value: unknown): Readonly<SelectionParameters> {
  const raw = plainObject(value, "selection", ["massFraction", "sourceOffset"]);
  return Object.freeze({
    massFraction: numberInRange(raw.massFraction, "selection.massFraction", 0, 1),
    sourceOffset: numberInRange(raw.sourceOffset, "selection.sourceOffset", 0, 3.5),
  });
}

function readView(value: unknown): Readonly<ViewParameters> {
  const raw = plainObject(value, "view", ["mode", "hidden4", "hidden5", "showWireframe"]);
  if (raw.mode !== "slice" && raw.mode !== "projection")
    return fail("view.mode", "expected slice or projection");
  if (typeof raw.showWireframe !== "boolean")
    return fail("view.showWireframe", "expected a boolean");
  return Object.freeze({
    mode: raw.mode,
    hidden4: numberInRange(raw.hidden4, "view.hidden4", -4, 4),
    hidden5: numberInRange(raw.hidden5, "view.hidden5", -4, 4),
    showWireframe: raw.showWireframe,
  });
}

function readDiagnostics(value: unknown, dataset: DnsDataset | null): ExperimentDiagnostics {
  const raw = plainObject(value, "diagnostics", [
    "reGamma",
    "ringAspectRatio",
    "nu",
    "beta",
    "radialVelocity",
    "radius",
    "referenceRe",
    "referenceNu",
  ]);
  const referenceRe = positiveNumber(raw.referenceRe, "diagnostics.referenceRe");
  const expectedReferenceRe =
    dataset?.metadata.bleedReferenceReGamma ?? DEFAULT_EXPERIMENT_REFERENCE_RE;
  if (referenceRe !== expectedReferenceRe) {
    return fail(
      "diagnostics.referenceRe",
      dataset?.metadata.bleedReferenceReGamma === undefined
        ? `must match the standalone reference ${DEFAULT_EXPERIMENT_REFERENCE_RE}`
        : "must match comparisonDataset.metadata.bleedReferenceReGamma",
    );
  }
  const referenceNu = positiveNumber(raw.referenceNu, "diagnostics.referenceNu");
  if (referenceNu !== EXPERIMENT_REFERENCE_NU)
    return fail(
      "diagnostics.referenceNu",
      `this experiment version uses reference viscosity ${EXPERIMENT_REFERENCE_NU}`,
    );
  return Object.freeze({
    reGamma: numberInRange(raw.reGamma, "diagnostics.reGamma", 1, 100_000),
    ringAspectRatio: numberInRange(raw.ringAspectRatio, "diagnostics.ringAspectRatio", 0.08, 0.4),
    nu: numberInRange(raw.nu, "diagnostics.nu", 1e-7, 0.05),
    beta: numberInRange(raw.beta, "diagnostics.beta", 0.25, 4),
    radialVelocity: numberInRange(raw.radialVelocity, "diagnostics.radialVelocity", -0.05, 0.05),
    radius: numberInRange(raw.radius, "diagnostics.radius", 0, 3),
    referenceRe,
    referenceNu,
  });
}

function readResearch(raw: Record<string, unknown>): SphereResearchState {
  try {
    return parseSphereResearchState(
      Object.hasOwn(raw, "research")
        ? raw.research
        : { ...DEFAULT_SPHERE_RESEARCH_STATE, enabled: false },
    );
  } catch (error) {
    if (error instanceof SphereResearchStateError) return fail(error.path, error.reason);
    return fail(
      "research",
      error instanceof Error ? error.message : "invalid sphere research annotations",
    );
  }
}

/**
 * Restore inputs only. Archived evaluation, samples, sources, proof status,
 * numeric tags, and selected-point display state are deliberately discarded.
 * The canonical evaluator is exercised again here and runs again in the UI;
 * imported result fields can never become authoritative state.
 */
export function parseExperiment(input: string | unknown): RestoredExperiment {
  let value = input;
  if (typeof input === "string") {
    if (
      input.length > MAX_EXPERIMENT_BYTES ||
      new TextEncoder().encode(input).byteLength > MAX_EXPERIMENT_BYTES
    ) {
      return fail("experiment", `file exceeds ${MAX_EXPERIMENT_BYTES} bytes`);
    }
    try {
      value = JSON.parse(input) as unknown;
    } catch {
      return fail("experiment", "invalid JSON");
    }
  } else {
    validateObjectSize(value);
  }
  // Other top-level fields are archival metadata, never restored claims.
  const raw = plainObject(value, "experiment");
  if (raw.schemaVersion !== EXPERIMENT_SCHEMA_VERSION)
    return fail("schemaVersion", `expected ${EXPERIMENT_SCHEMA_VERSION}`);
  if (raw.kind !== "interfractal-experiment")
    return fail("kind", "expected interfractal-experiment");
  const scenarios: readonly unknown[] = [
    "local-chart",
    "shell",
    "selection",
    "capacity",
    "ring",
    "wall",
    "outflow",
  ];
  if (!scenarios.includes(raw.scenario)) return fail("scenario", "unknown mathematical scenario");
  const scenario = raw.scenario as MathScenario;
  const shell = readShell(raw.shell);
  const selection = readSelection(raw.selection);
  const view = readView(raw.view);
  const research = readResearch(raw);
  let comparisonDataset: DnsDataset | null = null;
  if (raw.comparisonDataset !== null && raw.comparisonDataset !== undefined) {
    try {
      comparisonDataset = parseDnsDataset(raw.comparisonDataset);
    } catch (error) {
      return fail(
        "comparisonDataset",
        error instanceof Error ? error.message : "invalid comparison dataset",
      );
    }
  }
  const diagnostics = readDiagnostics(raw.diagnostics, comparisonDataset);

  try {
    evaluateShell(shell);
    evaluateSelection(shell, selection);
    sliceGeometry(shell, view.hidden4, view.hidden5); // Empty slices are valid.
    sheddingPrediction(diagnostics.reGamma);
    relativeBleedScale(diagnostics.reGamma, diagnostics.referenceRe);
    relativeTurnoverRadius(diagnostics.nu, diagnostics.referenceNu, diagnostics.beta);
    outflowDiagnostic(diagnostics.radius, diagnostics.radialVelocity, diagnostics.nu);
  } catch (error) {
    return fail(
      "parameters",
      error instanceof Error ? error.message : "current evaluators rejected these parameters",
    );
  }
  return Object.freeze({
    scenario,
    shell,
    selection,
    view,
    diagnostics,
    comparisonDataset,
    research,
  });
}
