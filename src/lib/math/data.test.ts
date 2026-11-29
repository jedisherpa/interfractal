import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import { describe, it } from "node:test";
import {
  DNS_ORIGIN_LABELS,
  DnsDataError,
  MAX_BOUND_OBSERVATIONS,
  MAX_DNS_BYTES,
  MAX_DNS_ROWS,
  boundObservationSummary,
  outflowDiagnostic,
  parseDnsDataset,
  relativeBleedScale,
  relativeTurnoverRadius,
  serializeDnsDataset,
  sheddingPrediction,
  validateDnsDataset,
} from "./data.ts";

const exampleText = readFileSync(new URL("../../../public/math/dns-example.json", import.meta.url), "utf8");
type RawFixture = {
  schemaVersion: number;
  kind: string;
  originLabel?: string;
  title: string;
  metadata: {
    source: { label: string; citation: string; url?: string };
    run: { id: string; solver: string; resolution?: string };
    normalization: string;
    bleedReferenceReGamma?: number;
    units: Record<string, string>;
    diagnosticDefinitions: Record<string, string>;
  };
  rows: Array<Record<string, string | number>>;
  boundObservations: Array<Record<string, string | number>>;
  [key: string]: unknown;
};
const rawFixture = (): RawFixture => JSON.parse(exampleText) as RawFixture;

function relativeClose(actual: number, expected: number, tolerance = 1e-12): void {
  assert.ok(Math.abs(actual - expected) <= tolerance * Math.max(Math.abs(expected), Number.MIN_VALUE), `${actual} != ${expected}`);
}

describe("DNS diagnostic interchange", () => {
  it("imports and round-trips the labeled illustrative fixture without promoting it", () => {
    const dataset = parseDnsDataset(exampleText);
    assert.equal(dataset.kind, "illustrative-fixture");
    assert.equal(dataset.originLabel, DNS_ORIGIN_LABELS["illustrative-fixture"]);
    assert.deepEqual(new Set(dataset.rows.map((row) => row.scenario)), new Set(["ring", "wall", "outflow"]));
    assert.deepEqual(parseDnsDataset(serializeDnsDataset(dataset)), dataset);
    assert.ok(!Object.hasOwn(dataset, "verified"));
    assert.ok(Object.isFrozen(dataset));
    assert.ok(Object.isFrozen(dataset.rows));
    assert.ok(Object.isFrozen(dataset.rows[0]));
    assert.ok(Object.isFrozen(dataset.metadata));
    assert.ok(Object.isFrozen(dataset.metadata.source));
    assert.ok(Object.isFrozen(dataset.metadata.run));
    assert.ok(Object.isFrozen(dataset.metadata.units));
    assert.ok(Object.isFrozen(dataset.boundObservations?.[0]));
    assert.throws(() => { Object.assign(dataset, { kind: "imported-dns" }); }, TypeError);
  });

  it("detaches imported records from the caller and labels imported diagnostics as unvalidated", () => {
    const raw = rawFixture();
    raw.kind = "imported-dns";
    delete raw.originLabel;
    const dataset = parseDnsDataset(raw);
    raw.rows[0].peCore = 999;
    raw.metadata.run.id = "changed";
    assert.equal(dataset.rows[0].peCore, 49);
    assert.equal(dataset.metadata.run.id, "illustrative-format-example-v1");
    assert.equal(dataset.originLabel, DNS_ORIGIN_LABELS["imported-dns"]);
  });

  it("requires source, run resolution, normalization, units and diagnostic definitions", () => {
    for (const mutate of [
      (raw: RawFixture) => { raw.metadata.source.citation = ""; },
      (raw: RawFixture) => { delete raw.metadata.run.resolution; },
      (raw: RawFixture) => { raw.metadata.normalization = "   "; },
      (raw: RawFixture) => { delete raw.metadata.units.bleedScale; },
      (raw: RawFixture) => { delete raw.metadata.diagnosticDefinitions.peCore; },
      (raw: RawFixture) => { delete raw.metadata.diagnosticDefinitions.p; },
      (raw: RawFixture) => { delete raw.metadata.bleedReferenceReGamma; },
    ]) {
      const raw = rawFixture();
      mutate(raw);
      assert.throws(() => parseDnsDataset(raw), DnsDataError);
    }
  });

  it("requires an explicit positive reference for relative bleed observations", () => {
    assert.equal(parseDnsDataset(exampleText).metadata.bleedReferenceReGamma, 10);
    for (const reference of [0, -10, Infinity, NaN]) {
      const raw = rawFixture(); raw.metadata.bleedReferenceReGamma = reference;
      assert.throws(() => parseDnsDataset(raw), /bleedReferenceReGamma/);
    }
    const raw = rawFixture();
    raw.metadata.bleedReferenceReGamma = 40;
    const dataset = parseDnsDataset(raw);
    assert.equal(dataset.metadata.bleedReferenceReGamma, 40);
    relativeClose(relativeBleedScale(160, dataset.metadata.bleedReferenceReGamma!), 2);
  });

  it("requires the appropriate diagnostics for every scenario", () => {
    for (const index of [0, 3, 6]) {
      const raw = rawFixture();
      const row = raw.rows[index];
      delete row.peRadial; delete row.peCore; delete row.bleedScale;
      delete row.turnoverRadius; delete row.outflow;
      assert.throws(() => parseDnsDataset(raw), /rows\[/);
    }
    const raw = rawFixture();
    raw.rows[0].scenario = "unknown";
    assert.throws(() => parseDnsDataset(raw), /scenario/);
  });

  it("rejects malformed JSON, coercion, nonfinite and out-of-range numbers", () => {
    assert.throws(() => parseDnsDataset("{broken"), /invalid JSON/);
    for (const value of ["120", Number.NaN, Number.POSITIVE_INFINITY, 1e101]) {
      const raw = rawFixture();
      raw.rows[0].reGamma = value;
      assert.throws(() => parseDnsDataset(raw), /reGamma/);
    }
    assert.throws(() => parseDnsDataset(exampleText.replace('"nu": 0.001', '"nu": 1e309')), /finite/);
  });

  it("rejects invalid negative diagnostics and nonpositive viscosity", () => {
    for (const field of ["reGamma", "time", "peRadial", "peCore", "bleedScale", "turnoverRadius", "outflow"]) {
      const raw = rawFixture();
      raw.rows[0][field] = -1;
      assert.throws(() => parseDnsDataset(raw), new RegExp(field));
    }
    for (const value of [0, -1]) {
      const raw = rawFixture();
      raw.rows[0].nu = value;
      assert.throws(() => parseDnsDataset(raw), /nu/);
    }
  });

  it("enforces file, row and observation limits before accepting data", () => {
    assert.throws(() => parseDnsDataset(" ".repeat(MAX_DNS_BYTES + 1)), /exceeds/);
    assert.throws(() => parseDnsDataset(`"${"é".repeat(MAX_DNS_BYTES / 2)}"`), /exceeds/);
    const raw = rawFixture();
    raw.rows = Array.from({ length: MAX_DNS_ROWS + 1 }, () => raw.rows[0]);
    assert.throws(() => parseDnsDataset(raw), /rows/);
    const observations = rawFixture();
    observations.boundObservations = Array.from({ length: MAX_BOUND_OBSERVATIONS + 1 }, () => observations.boundObservations[0]);
    assert.throws(() => parseDnsDataset(observations), /boundObservations/);
    const empty = rawFixture(); empty.rows = [];
    assert.throws(() => parseDnsDataset(empty), /rows/);
  });

  it("rejects unknown fields, origin promotion, unsafe references and executable accessors", () => {
    const raw = rawFixture(); raw.verified = true;
    assert.throws(() => parseDnsDataset(raw), /unknown field/);
    const promoted = rawFixture(); promoted.originLabel = "Lean verified DNS";
    assert.throws(() => parseDnsDataset(promoted), /originLabel/);
    const reference = rawFixture(); reference.metadata.source.url = "javascript:alert(1)";
    assert.throws(() => parseDnsDataset(reference), /HTTP\(S\)/);
    let accessed = false;
    const accessor = rawFixture();
    Object.defineProperty(accessor, "title", { get() { accessed = true; return "bad"; } });
    assert.throws(() => parseDnsDataset(accessor), /accessor/);
    assert.equal(accessed, false);
  });

  it("retains independent bound observations on both sides of the inequality", () => {
    const dataset = parseDnsDataset(exampleText);
    const observations = dataset.boundObservations!;
    relativeClose(boundObservationSummary(observations[0]).margin, 0.15);
    relativeClose(boundObservationSummary(observations[1]).margin, -0.15);
    assert.equal(boundObservationSummary(observations[1]).interpretation, "observation-not-certification");
    const raw = rawFixture(); raw.boundObservations[0].p = 1.2;
    assert.ok(boundObservationSummary(parseDnsDataset(raw).boundObservations![0]).value > 1);
    raw.boundObservations[0].interpretation = "certified";
    assert.throws(() => parseDnsDataset(raw), /observation-not-certification/);
  });

  it("returns a useful validation result instead of throwing in form handlers", () => {
    const invalid = validateDnsDataset({ schemaVersion: 99 });
    assert.equal(invalid.ok, false);
    if (!invalid.ok) assert.equal(invalid.error.path, "schemaVersion");
    const valid = validateDnsDataset(exampleText);
    assert.equal(valid.ok, true);
  });
});

describe("reported scaling evaluators", () => {
  it("preserves the fixed approximate coefficient and quartic response", () => {
    relativeClose(sheddingPrediction(10), 77.4);
    relativeClose(sheddingPrediction(20) / sheddingPrediction(10), 16);
    assert.equal(sheddingPrediction(0), 0);
    assert.throws(() => sheddingPrediction(-1), RangeError);
    assert.throws(() => sheddingPrediction(Infinity), RangeError);
    assert.throws(() => sheddingPrediction(1e200), RangeError);
    assert.throws(() => sheddingPrediction(1e-200), RangeError);
    // The final value is representable even though reGamma**4 would overflow.
    relativeClose(sheddingPrediction(2e77), 1.2384e307);
  });

  it("computes only a relative bleed scale with a positive reference", () => {
    relativeClose(relativeBleedScale(400, 100), 2);
    relativeClose(relativeBleedScale(100, 400), 0.5);
    assert.equal(relativeBleedScale(0, 100), 0);
    assert.throws(() => relativeBleedScale(10, 0), RangeError);
    assert.throws(() => relativeBleedScale(-1, 10), RangeError);
    relativeClose(relativeBleedScale(1e308, 1e-308), 1e308);
  });

  it("uses the reported 2/beta turnover exponent and never supplies beta implicitly", () => {
    relativeClose(relativeTurnoverRadius(4, 1, 2), 4);
    relativeClose(relativeTurnoverRadius(4, 1, 4), 2);
    relativeClose(relativeTurnoverRadius(4, 1, -2), 0.25);
    assert.equal(relativeTurnoverRadius(0.001, 0.001, 2), 1);
    for (const beta of [0, -0, NaN, Infinity]) assert.throws(() => relativeTurnoverRadius(1, 2, beta), RangeError);
    assert.throws(() => relativeTurnoverRadius(0, 1, 2), RangeError);
    assert.throws(() => relativeTurnoverRadius(1, 0, 2), RangeError);
    assert.throws(() => relativeTurnoverRadius(1e300, 1e-300, 0.1), RangeError);
  });

  it("uses the positive radial part and keeps exact equality at the strict outflow boundary", () => {
    assert.equal(outflowDiagnostic(1, -3, 0.5), 0);
    assert.equal(outflowDiagnostic(1, 0, 0.5), 0);
    assert.equal(outflowDiagnostic(0, 3, 0.5), 0);
    assert.equal(outflowDiagnostic(0.5, 2, 0.5), 2);
    assert.ok(!(outflowDiagnostic(0.5, 2, 0.5) < 2));
    assert.equal(outflowDiagnostic(0.5, 3, 0.5), 3);
    assert.throws(() => outflowDiagnostic(-1, 2, 1), RangeError);
    assert.throws(() => outflowDiagnostic(1, 2, 0), RangeError);
    assert.throws(() => outflowDiagnostic(1, NaN, 1), RangeError);
    relativeClose(outflowDiagnostic(1e200, 1e200, 1e300), 1e100);
  });
});
