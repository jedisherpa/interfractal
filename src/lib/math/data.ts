/** Local diagnostic interchange. Parsing validates shape, not scientific authenticity. */
export const DNS_SCHEMA_VERSION = 1 as const;
export const MAX_DNS_BYTES = 1_000_000;
export const MAX_DNS_ROWS = 2_000;
export const MAX_BOUND_OBSERVATIONS = 200;
/** An ingestion limit, not a physical or mathematical bound. */
export const MAX_DIAGNOSTIC_MAGNITUDE = 1e100;

export type DnsScenario = "ring" | "wall" | "outflow";
export type DnsDatasetKind = "illustrative-fixture" | "imported-dns";

export const DNS_ORIGIN_LABELS = Object.freeze({
  "illustrative-fixture": "Illustrative fixture · not DNS measurements",
  "imported-dns": "Imported diagnostics · not independently validated",
} as const);

export const DNS_NUMERIC_FIELDS = [
  "reGamma", "nu", "time", "peRadial", "peCore", "bleedScale", "turnoverRadius", "outflow",
] as const;
export type DnsNumericField = typeof DNS_NUMERIC_FIELDS[number];
export type DiagnosticField = DnsNumericField | "p" | "cR";
export type DiagnosticTextMap = Readonly<Partial<Record<DiagnosticField, string>>>;

export interface DnsDiagnosticRow {
  readonly scenario: DnsScenario;
  readonly reGamma: number;
  readonly nu: number;
  readonly time?: number;
  readonly peRadial?: number;
  readonly peCore?: number;
  readonly bleedScale?: number;
  readonly turnoverRadius?: number;
  readonly outflow?: number;
}

export interface BoundObservation {
  readonly label: string;
  readonly p: number;
  readonly cR: number;
  readonly time?: number;
  readonly source: string;
  readonly interpretation: "observation-not-certification";
}

export interface DnsDatasetMetadata {
  readonly source: { readonly label: string; readonly citation: string; readonly url?: string };
  readonly run: { readonly id: string; readonly solver: string; readonly resolution: string };
  readonly normalization: string;
  /** bleedScale is relative normalized onset at this positive reference ReGamma. */
  readonly bleedReferenceReGamma?: number;
  readonly units: DiagnosticTextMap;
  readonly diagnosticDefinitions: DiagnosticTextMap;
}

export interface DnsDataset {
  readonly schemaVersion: typeof DNS_SCHEMA_VERSION;
  readonly kind: DnsDatasetKind;
  /** Derived from kind and frozen on import; a file cannot override this label. */
  readonly originLabel: typeof DNS_ORIGIN_LABELS[DnsDatasetKind];
  readonly title: string;
  readonly metadata: DnsDatasetMetadata;
  readonly rows: readonly DnsDiagnosticRow[];
  readonly boundObservations?: readonly BoundObservation[];
}

export class DnsDataError extends Error {
  readonly path: string;
  constructor(path: string, message: string) {
    super(`${path}: ${message}`);
    this.name = "DnsDataError";
    this.path = path;
  }
}

function fail(path: string, message: string): never {
  throw new DnsDataError(path, message);
}

function record(value: unknown, path: string, allowed: readonly string[]): Record<string, unknown> {
  if (typeof value !== "object" || value === null || Array.isArray(value)) {
    return fail(path, "expected an object");
  }
  const prototype = Object.getPrototypeOf(value);
  if (prototype !== Object.prototype && prototype !== null) return fail(path, "expected a plain JSON object");
  if (Object.getOwnPropertySymbols(value).length) return fail(path, "symbol keys are not supported");
  for (const [key, descriptor] of Object.entries(Object.getOwnPropertyDescriptors(value))) {
    if (!allowed.includes(key)) return fail(`${path}.${key}`, "unknown field");
    if (!Object.hasOwn(descriptor, "value")) return fail(`${path}.${key}`, "accessor fields are not supported");
  }
  return value as Record<string, unknown>;
}

function textValue(value: unknown, path: string, maximum = 4_000): string {
  if (typeof value !== "string" || !value.trim()) return fail(path, "expected nonempty text");
  if (value.length > maximum) return fail(path, `text exceeds ${maximum} characters`);
  return value;
}

function numeric(value: unknown, path: string, minimum = 0, strictlyPositive = false): number {
  if (typeof value !== "number" || !Number.isFinite(value)) return fail(path, "expected a finite number");
  if (Math.abs(value) > MAX_DIAGNOSTIC_MAGNITUDE) return fail(path, "exceeds the supported numeric import range");
  if (value < minimum || (strictlyPositive && value === minimum)) {
    return fail(path, strictlyPositive ? `must be greater than ${minimum}` : `must be at least ${minimum}`);
  }
  return value;
}

function textMap(value: unknown, path: string): DiagnosticTextMap {
  const raw = record(value, path, [...DNS_NUMERIC_FIELDS, "p", "cR"]);
  const output: Partial<Record<DiagnosticField, string>> = {};
  for (const [key, item] of Object.entries(raw)) {
    output[key as DiagnosticField] = textValue(item, `${path}.${key}`);
  }
  return Object.freeze(output);
}

function metadata(value: unknown): DnsDatasetMetadata {
  const path = "metadata";
  const raw = record(value, path, ["source", "run", "normalization", "bleedReferenceReGamma", "units", "diagnosticDefinitions"]);
  const sourceRaw = record(raw.source, `${path}.source`, ["label", "citation", "url"]);
  const source: { label: string; citation: string; url?: string } = {
    label: textValue(sourceRaw.label, `${path}.source.label`, 300),
    citation: textValue(sourceRaw.citation, `${path}.source.citation`),
  };
  if (Object.hasOwn(sourceRaw, "url")) {
    const url = textValue(sourceRaw.url, `${path}.source.url`, 2_000);
    try {
      const parsed = new URL(url);
      if (!["https:", "http:"].includes(parsed.protocol) || parsed.username || parsed.password) {
        return fail(`${path}.source.url`, "use an HTTP(S) reference without credentials");
      }
    } catch (error) {
      if (error instanceof DnsDataError) throw error;
      return fail(`${path}.source.url`, "expected an absolute HTTP(S) reference");
    }
    source.url = url;
  }
  const runRaw = record(raw.run, `${path}.run`, ["id", "solver", "resolution"]);
  const run = Object.freeze({
    id: textValue(runRaw.id, `${path}.run.id`, 300),
    solver: textValue(runRaw.solver, `${path}.run.solver`, 1_000),
    resolution: textValue(runRaw.resolution, `${path}.run.resolution`),
  });
  const bleedReferenceReGamma = Object.hasOwn(raw, "bleedReferenceReGamma")
    ? numeric(raw.bleedReferenceReGamma, `${path}.bleedReferenceReGamma`, 0, true)
    : undefined;
  return Object.freeze({
    source: Object.freeze(source),
    run,
    normalization: textValue(raw.normalization, `${path}.normalization`),
    ...(bleedReferenceReGamma === undefined ? {} : { bleedReferenceReGamma }),
    units: textMap(raw.units, `${path}.units`),
    diagnosticDefinitions: textMap(raw.diagnosticDefinitions, `${path}.diagnosticDefinitions`),
  });
}

function diagnosticRow(value: unknown, index: number): DnsDiagnosticRow {
  const path = `rows[${index}]`;
  const raw = record(value, path, ["scenario", ...DNS_NUMERIC_FIELDS]);
  if (raw.scenario !== "ring" && raw.scenario !== "wall" && raw.scenario !== "outflow") {
    return fail(`${path}.scenario`, "expected ring, wall or outflow");
  }
  const row: { scenario: DnsScenario; reGamma: number; nu: number } & Partial<Record<DnsNumericField, number>> = {
    scenario: raw.scenario,
    reGamma: numeric(raw.reGamma, `${path}.reGamma`),
    nu: numeric(raw.nu, `${path}.nu`, 0, true),
  };
  for (const field of DNS_NUMERIC_FIELDS) {
    if (field !== "reGamma" && field !== "nu" && Object.hasOwn(raw, field)) {
      row[field] = numeric(raw[field], `${path}.${field}`);
    }
  }
  if (row.scenario === "ring" && row.peRadial === undefined && row.peCore === undefined) {
    return fail(path, "ring rows require peRadial or peCore");
  }
  if (row.scenario === "wall" && row.bleedScale === undefined && row.turnoverRadius === undefined) {
    return fail(path, "wall rows require bleedScale or turnoverRadius");
  }
  if (row.scenario === "outflow" && row.outflow === undefined) return fail(path, "outflow rows require outflow");
  return Object.freeze(row);
}

function boundObservation(value: unknown, index: number): BoundObservation {
  const path = `boundObservations[${index}]`;
  const raw = record(value, path, ["label", "p", "cR", "time", "source", "interpretation"]);
  if (raw.interpretation !== "observation-not-certification") {
    return fail(`${path}.interpretation`, "must be observation-not-certification");
  }
  const result: { label: string; p: number; cR: number; time?: number; source: string; interpretation: "observation-not-certification" } = {
    label: textValue(raw.label, `${path}.label`, 300),
    // This interchange accepts nonnegative observations. It does not infer a
    // probability interpretation, a p <= 1/2 restriction, or the target bound.
    p: numeric(raw.p, `${path}.p`),
    cR: numeric(raw.cR, `${path}.cR`),
    source: textValue(raw.source, `${path}.source`),
    interpretation: "observation-not-certification",
  };
  if (Object.hasOwn(raw, "time")) result.time = numeric(raw.time, `${path}.time`);
  return Object.freeze(result);
}

function byteLength(text: string): number {
  return new TextEncoder().encode(text).byteLength;
}

/** No URLs are fetched. Returned records are detached from the input and deeply frozen. */
export function parseDnsDataset(input: unknown): DnsDataset {
  let value = input;
  if (typeof input === "string") {
    if (input.length > MAX_DNS_BYTES || byteLength(input) > MAX_DNS_BYTES) return fail("dataset", `file exceeds ${MAX_DNS_BYTES} bytes`);
    try { value = JSON.parse(input) as unknown; }
    catch { return fail("dataset", "invalid JSON"); }
  }
  const raw = record(value, "dataset", ["schemaVersion", "kind", "originLabel", "title", "metadata", "rows", "boundObservations"]);
  if (raw.schemaVersion !== DNS_SCHEMA_VERSION) return fail("schemaVersion", `expected ${DNS_SCHEMA_VERSION}`);
  if (raw.kind !== "illustrative-fixture" && raw.kind !== "imported-dns") {
    return fail("kind", "expected illustrative-fixture or imported-dns");
  }
  const originLabel = DNS_ORIGIN_LABELS[raw.kind];
  if (Object.hasOwn(raw, "originLabel") && raw.originLabel !== originLabel) {
    return fail("originLabel", "must match the immutable label for this dataset kind");
  }
  if (!Array.isArray(raw.rows) || raw.rows.length === 0 || raw.rows.length > MAX_DNS_ROWS) {
    return fail("rows", `expected between 1 and ${MAX_DNS_ROWS} rows`);
  }
  const rows = Object.freeze(raw.rows.map(diagnosticRow));
  const meta = metadata(raw.metadata);
  let observations: readonly BoundObservation[] | undefined;
  if (Object.hasOwn(raw, "boundObservations")) {
    if (!Array.isArray(raw.boundObservations) || raw.boundObservations.length > MAX_BOUND_OBSERVATIONS) {
      return fail("boundObservations", `expected an array of at most ${MAX_BOUND_OBSERVATIONS} observations`);
    }
    observations = Object.freeze(raw.boundObservations.map(boundObservation));
  }
  const used = new Set<DiagnosticField>();
  for (const row of rows) for (const field of DNS_NUMERIC_FIELDS) if (row[field] !== undefined) used.add(field);
  for (const observation of observations ?? []) {
    used.add("p"); used.add("cR");
    if (observation.time !== undefined) used.add("time");
  }
  for (const field of used) {
    if (!meta.units[field]) return fail(`metadata.units.${field}`, "required for every imported numeric field");
    if (!meta.diagnosticDefinitions[field]) return fail(`metadata.diagnosticDefinitions.${field}`, "required for every imported numeric field");
  }
  if (used.has("bleedScale") && meta.bleedReferenceReGamma === undefined) {
    return fail("metadata.bleedReferenceReGamma", "a positive reference is required for relative bleedScale observations");
  }
  const dataset: DnsDataset = Object.freeze({
    schemaVersion: DNS_SCHEMA_VERSION,
    kind: raw.kind,
    originLabel,
    title: textValue(raw.title, "title", 300),
    metadata: meta,
    rows,
    ...(observations === undefined ? {} : { boundObservations: observations }),
  });
  if (byteLength(JSON.stringify(dataset)) > MAX_DNS_BYTES) return fail("dataset", `content exceeds ${MAX_DNS_BYTES} bytes`);
  return dataset;
}

export type DnsValidationResult =
  | { readonly ok: true; readonly dataset: DnsDataset }
  | { readonly ok: false; readonly error: DnsDataError };

export function validateDnsDataset(input: unknown): DnsValidationResult {
  try { return { ok: true, dataset: parseDnsDataset(input) }; }
  catch (error) {
    return { ok: false, error: error instanceof DnsDataError ? error : new DnsDataError("dataset", "could not read this JSON record") };
  }
}

/** Revalidates and preserves kind/origin; it never promotes an observation to a theorem. */
export function serializeDnsDataset(input: unknown): string {
  const dataset = parseDnsDataset(input);
  const pretty = JSON.stringify(dataset, null, 2);
  return byteLength(pretty) <= MAX_DNS_BYTES ? pretty : JSON.stringify(dataset);
}

function finiteArgument(value: number, name: string): number {
  if (!Number.isFinite(value)) throw new RangeError(`${name} must be finite`);
  return value;
}

function positiveArgument(value: number, name: string): number {
  finiteArgument(value, name);
  if (value <= 0) throw new RangeError(`${name} must be positive`);
  return value;
}

function nonnegativeArgument(value: number, name: string): number {
  finiteArgument(value, name);
  if (value < 0) throw new RangeError(`${name} must be nonnegative`);
  return value;
}

function representablePositive(value: number, name: string): number {
  if (!Number.isFinite(value) || value <= 0) throw new RangeError(`${name} is outside the representable positive range`);
  return value;
}

/** Reported approximate prediction only; the coefficient is never fitted to imported data. */
export function sheddingPrediction(reGamma: number): number {
  nonnegativeArgument(reGamma, "ReGamma");
  if (reGamma === 0) return 0;
  return representablePositive(Math.exp(Math.log(0.00774) + 4 * Math.log(reGamma)), "shedding prediction");
}

/** Ratio of normalized bleed scales, with a common prefactor and convention. */
export function relativeBleedScale(reGamma: number, referenceRe: number): number {
  nonnegativeArgument(reGamma, "ReGamma");
  positiveArgument(referenceRe, "reference ReGamma");
  if (reGamma === 0) return 0;
  return representablePositive(Math.exp(0.5 * (Math.log(reGamma) - Math.log(referenceRe))), "relative bleed scale");
}

/** Relative r_turn, for fixed beta != 0, common prefactor and common normalization. */
export function relativeTurnoverRadius(nu: number, referenceNu: number, beta: number): number {
  positiveArgument(nu, "viscosity");
  positiveArgument(referenceNu, "reference viscosity");
  finiteArgument(beta, "beta");
  if (beta === 0) throw new RangeError("beta must be nonzero");
  const logRatio = Math.log(nu) - Math.log(referenceNu);
  if (logRatio === 0) return 1;
  return representablePositive(Math.exp((2 * logRatio) / beta), "relative turnover radius");
}

/** P_out = r max(u_r, 0) / nu. This evaluates a sample, not a quantified closure. */
export function outflowDiagnostic(radius: number, signedRadialVelocity: number, nu: number): number {
  nonnegativeArgument(radius, "physical radius");
  finiteArgument(signedRadialVelocity, "signed radial velocity");
  positiveArgument(nu, "viscosity");
  if (radius === 0 || signedRadialVelocity <= 0) return 0;
  const direct = (radius * signedRadialVelocity) / nu;
  if (Number.isFinite(direct) && direct > 0) return direct;
  return representablePositive(Math.exp(Math.log(radius) + Math.log(signedRadialVelocity) - Math.log(nu)), "outflow diagnostic");
}

/** Arithmetic on independent imported terms; deliberately has no certified/pass status. */
export function boundObservationSummary(observation: Pick<BoundObservation, "p" | "cR">): {
  readonly value: number;
  readonly margin: number;
  readonly interpretation: "observation-not-certification";
} {
  const p = numeric(observation.p, "observation.p");
  const cR = numeric(observation.cR, "observation.cR");
  const value = 2 * p + cR;
  return Object.freeze({ value, margin: 1 - value, interpretation: "observation-not-certification" });
}
