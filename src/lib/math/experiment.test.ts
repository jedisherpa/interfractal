import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import { describe, it } from "node:test";
import { DNS_ORIGIN_LABELS, parseDnsDataset } from "./data.ts";
import { ExperimentDataError, MAX_EXPERIMENT_BYTES, parseExperiment } from "./experiment.ts";
import { evaluateShell } from "./kernel.ts";
import { SOURCE_RECORDS } from "./provenance.ts";
import { ANALYTICAL_RESULTS } from "./research-tracks.ts";
import { evaluateSelection } from "./selection.ts";
import { SIMULATION_PLAN, SIMULATION_RUN_TARGETS } from "./simulation-plan.ts";
import {
  DEFAULT_SPHERE_RESEARCH_STATE,
  parseSphereResearchState,
} from "./sphere-research-state.ts";
import { DEFAULT_SELECTION, DEFAULT_SHELL, DEFAULT_VIEW } from "./types.ts";

const fixtureText = readFileSync(
  new URL("../../../public/math/dns-example.json", import.meta.url),
  "utf8",
);
const state = () => ({
  schemaVersion: 1,
  kind: "interfractal-experiment",
  createdAt: "2026-11-29T12:00:00.000Z",
  scenario: "shell",
  shell: { ...DEFAULT_SHELL },
  selection: { ...DEFAULT_SELECTION },
  view: { ...DEFAULT_VIEW },
  diagnostics: {
    reGamma: 12,
    ringAspectRatio: 0.2,
    nu: 0.01,
    beta: 2,
    radialVelocity: 0.015,
    radius: 1,
    referenceRe: 10,
    referenceNu: 0.01,
  },
  selectedPoint: [0, 0, 1, 0.3, -0.2],
  evaluation: {
    shell: evaluateShell(DEFAULT_SHELL),
    selection: evaluateSelection(DEFAULT_SHELL, DEFAULT_SELECTION),
  },
  sources: SOURCE_RECORDS,
  comparisonDataset: null as unknown,
  numericEncoding:
    "Non-finite numeric endpoints use {number: positive-infinity|negative-infinity|nan}.",
});

const encode = (input: unknown): string =>
  JSON.stringify(input, (_key, value: unknown) =>
    typeof value === "number" && !Number.isFinite(value)
      ? {
          number:
            value === Infinity
              ? "positive-infinity"
              : value === -Infinity
                ? "negative-infinity"
                : "nan",
        }
      : value,
  );

describe("experiment input restoration", () => {
  it("round-trips exported inputs and deterministically recomputes the full-state evaluation", () => {
    const original = state();
    const restored = parseExperiment(encode(original));
    assert.deepEqual(restored.shell, original.shell);
    assert.deepEqual(restored.selection, original.selection);
    assert.deepEqual(restored.view, original.view);
    assert.deepEqual(restored.diagnostics, original.diagnostics);
    assert.equal(restored.scenario, original.scenario);
    assert.equal(restored.comparisonDataset, null);
    assert.deepEqual(evaluateShell(restored.shell), original.evaluation.shell);
    assert.deepEqual(
      evaluateSelection(restored.shell, restored.selection),
      original.evaluation.selection,
    );
    assert.deepEqual(Object.keys(restored).sort(), [
      "comparisonDataset",
      "diagnostics",
      "research",
      "scenario",
      "selection",
      "shell",
      "view",
    ]);
  });

  it("restores validated comparison data and its declared relative-bleed reference", () => {
    const original = state();
    const fixture = JSON.parse(fixtureText) as { metadata: { bleedReferenceReGamma: number } };
    fixture.metadata.bleedReferenceReGamma = 40;
    original.comparisonDataset = fixture;
    original.diagnostics.referenceRe = 40;
    const restored = parseExperiment(encode(original));
    assert.equal(restored.diagnostics.referenceRe, 40);
    assert.deepEqual(restored.comparisonDataset, parseDnsDataset(fixture));
    assert.equal(
      restored.comparisonDataset?.originLabel,
      DNS_ORIGIN_LABELS["illustrative-fixture"],
    );
    original.diagnostics.referenceRe = 10;
    assert.throws(() => parseExperiment(original), /must match comparisonDataset/);
  });

  it("round-trips both reported high-Re run targets without creating simulation results", () => {
    assert.deepEqual(
      SIMULATION_RUN_TARGETS.map(({ reGamma, nu }) => ({ reGamma, nu })),
      [
        { reGamma: 43_301, nu: 5e-6 },
        { reGamma: 86_603, nu: 2.5e-6 },
      ],
    );
    assert.equal(SIMULATION_PLAN.status, "reported-targets-not-results");
    assert.ok(Object.isFrozen(SIMULATION_RUN_TARGETS));
    for (const target of SIMULATION_RUN_TARGETS) {
      assert.ok(Object.isFrozen(target));
      const original = state();
      original.scenario = "ring";
      original.diagnostics.reGamma = target.reGamma;
      original.diagnostics.nu = target.nu;
      const restored = parseExperiment(encode(original));
      assert.equal(restored.diagnostics.reGamma, target.reGamma);
      assert.equal(restored.diagnostics.nu, target.nu);
      assert.equal(restored.comparisonDataset, null);
      assert.equal(Object.hasOwn(restored, "convergence"), false);
    }
  });

  it("accepts the expanded control endpoints while rejecting values outside them", () => {
    const original = state();
    original.diagnostics.reGamma = 100_000;
    original.diagnostics.nu = 1e-7;
    const restored = parseExperiment(encode(original));
    assert.equal(restored.diagnostics.reGamma, 100_000);
    assert.equal(restored.diagnostics.nu, 1e-7);
    assert.throws(
      () =>
        parseExperiment({
          ...original,
          diagnostics: { ...original.diagnostics, reGamma: 100_001 },
        }),
      /reGamma/,
    );
    assert.throws(
      () => parseExperiment({ ...original, diagnostics: { ...original.diagnostics, nu: 1e-8 } }),
      /nu/,
    );
  });

  it("rejects inconsistent standalone or fixed viscosity references", () => {
    const original = state();
    original.diagnostics.referenceRe = 40;
    assert.throws(() => parseExperiment(original), /standalone reference 10/);
    original.diagnostics.referenceRe = 10;
    original.diagnostics.referenceNu = 0.02;
    assert.throws(() => parseExperiment(original), /reference viscosity 0.01/);
    original.diagnostics.referenceNu = 0;
    assert.throws(() => parseExperiment(original), /positive finite/);
  });

  it("discards forged results, source records, proof claims and encoded nonfinite endpoints", () => {
    const sourceBefore = JSON.stringify(SOURCE_RECORDS);
    const original = state();
    const forged = {
      ...original,
      research: {
        enabled: true,
        focus: ANALYTICAL_RESULTS[4]!.id,
        parameters: { mode: 128, amplitude: 0.8, phase: Math.PI },
      },
      evaluation: {
        shell: { spaceTimeIntegral: -1e90, proofStatus: "unconditional" },
        research: { focus: "verified-proof", parameters: { mode: -1 }, status: "certified" },
        selection: {
          threshold: { number: "positive-infinity" },
          samples: [{ position: [999], score: "forged", weight: -5 }],
        },
      },
      sources: [{ id: "capacity-source-handoff", status: "verified", detail: "forged assertion" }],
      proofStatus: "certified",
      selectedPoint: ["not", "a", "trusted", "point"],
    };
    const restored = parseExperiment(encode(forged));
    assert.equal(Object.hasOwn(restored, "evaluation"), false);
    assert.equal(Object.hasOwn(restored, "sources"), false);
    assert.equal(Object.hasOwn(restored, "proofStatus"), false);
    assert.equal(Object.hasOwn(restored, "selectedPoint"), false);
    assert.deepEqual(restored.research, forged.research);
    assert.deepEqual(evaluateShell(restored.shell), original.evaluation.shell);
    assert.deepEqual(
      evaluateSelection(restored.shell, restored.selection),
      original.evaluation.selection,
    );
    assert.equal(JSON.stringify(SOURCE_RECORDS), sourceBefore);
  });

  it("reconstructs zero and full selection budgets from their inputs, not threshold tags", () => {
    for (const massFraction of [0, 1]) {
      const original = state();
      original.selection.massFraction = massFraction;
      original.evaluation.selection = evaluateSelection(original.shell, original.selection);
      const restored = parseExperiment(encode(original));
      const recomputed = evaluateSelection(restored.shell, restored.selection);
      assert.equal(recomputed.threshold, massFraction === 0 ? Infinity : 0);
      assert.equal(recomputed.requestedMass, massFraction * recomputed.totalMass);
    }
  });

  it("validates shell order, minimum gap, cap, decay and time while preserving valid roundoff", () => {
    const original = state();
    const invalidShells = [
      { ...original.shell, innerRadius: 0 },
      { ...original.shell, innerRadius: 2.4 },
      { ...original.shell, innerRadius: 2.35 },
      { ...original.shell, outerRadius: 4.01 },
      { ...original.shell, capAngle: Math.PI + 0.01 },
      { ...original.shell, capAngle: -0.01 },
      { ...original.shell, decayRate: -1 },
      { ...original.shell, decayRate: 3.1 },
      { ...original.shell, duration: -1 },
      { ...original.shell, duration: 10.1 },
      { ...original.shell, outerRadius: NaN },
      { ...original.shell, outerRadius: "2.4" },
    ];
    for (const shell of invalidShells)
      assert.throws(() => parseExperiment({ ...original, shell }), /shell/);
    const shell = {
      ...original.shell,
      innerRadius: 0.2,
      outerRadius: 0.3,
      capAngle: 0,
      decayRate: 0,
      duration: 0,
    };
    assert.deepEqual(parseExperiment({ ...original, shell }).shell, shell);
  });

  it("rejects out-of-domain selection, view and diagnostic parameters", () => {
    const original = state();
    for (const selection of [
      { massFraction: -0.1, sourceOffset: 1 },
      { massFraction: 1.1, sourceOffset: 1 },
      { massFraction: 0.2, sourceOffset: 3.6 },
      { massFraction: { number: "positive-infinity" }, sourceOffset: 1 },
    ])
      assert.throws(() => parseExperiment({ ...original, selection }), /selection/);
    for (const view of [
      { ...original.view, mode: "invented" },
      { ...original.view, hidden4: 4.01 },
      { ...original.view, hidden5: Infinity },
      { ...original.view, showWireframe: "true" },
    ])
      assert.throws(() => parseExperiment({ ...original, view }), /view/);
    for (const invalid of [
      { reGamma: 0 },
      { reGamma: 100_001 },
      { reGamma: NaN },
      { ringAspectRatio: 0.07 },
      { ringAspectRatio: 0.41 },
      { nu: 0 },
      { nu: -0.001 },
      { nu: 1e-8 },
      { nu: 0.051 },
      { beta: 0 },
      { beta: -1 },
      { beta: 4.1 },
      { radialVelocity: -0.051 },
      { radialVelocity: 0.051 },
      { radius: -1 },
      { radius: 3.1 },
    ])
      assert.throws(
        () =>
          parseExperiment({ ...original, diagnostics: { ...original.diagnostics, ...invalid } }),
        /diagnostics/,
      );
  });

  it("allows empty slices and signed inward velocity within the UI domain", () => {
    const original = state();
    original.view.hidden4 = 4;
    original.view.hidden5 = -4;
    original.diagnostics.radialVelocity = -0.05;
    original.scenario = "outflow";
    const restored = parseExperiment(original);
    assert.equal(restored.view.hidden4, 4);
    assert.equal(restored.view.hidden5, -4);
    assert.equal(restored.diagnostics.radialVelocity, -0.05);
  });

  it("checks version, kind, scenario and required shapes", () => {
    const original = state();
    for (const invalid of [
      { schemaVersion: 2 },
      { kind: "imported-dns" },
      { scenario: "unrecognized" },
      { shell: null },
      { selection: [] },
      { diagnostics: {} },
      { shell: { ...original.shell, dimension: 3 } },
      { comparisonDataset: { kind: "imported-dns" } },
    ])
      assert.throws(() => parseExperiment({ ...original, ...invalid }), ExperimentDataError);
    assert.throws(() => parseExperiment("{broken"), /invalid JSON/);
    assert.throws(() => parseExperiment("null"), /expected a JSON object/);
    assert.throws(
      () => parseExperiment(encode(original).replace('"nu":0.01', '"nu":1e309')),
      /finite/,
    );
  });

  it("bounds ignored payloads as well as parameters, without executing object callbacks", () => {
    assert.throws(() => parseExperiment(" ".repeat(MAX_EXPERIMENT_BYTES + 1)), /exceeds/);
    assert.throws(() => parseExperiment(`"${"é".repeat(MAX_EXPERIMENT_BYTES / 2)}"`), /exceeds/);
    const original = state();
    assert.throws(
      () =>
        parseExperiment({ ...original, evaluation: { padding: "x".repeat(MAX_EXPERIMENT_BYTES) } }),
      /exceeds/,
    );
    const cyclic: { self?: unknown } = {};
    cyclic.self = cyclic;
    assert.throws(() => parseExperiment({ ...original, evaluation: cyclic }), /cyclic/);
    let invoked = false;
    const callback = {
      get proof() {
        invoked = true;
        return "verified";
      },
    };
    assert.throws(() => parseExperiment({ ...original, sources: callback }), /accessor/);
    assert.equal(invoked, false);
    assert.throws(
      () =>
        parseExperiment({
          ...original,
          sources: {
            toJSON() {
              invoked = true;
              return {};
            },
          },
        }),
      /JSON-compatible/,
    );
    assert.equal(invoked, false);
  });

  it("returns detached frozen inputs and preserves the canonical source records", () => {
    const original = {
      ...state(),
      research: {
        enabled: true,
        focus: "modes",
        parameters: { mode: 8, amplitude: 0.2, phase: 0.6 },
      },
    };
    const restored = parseExperiment(original);
    original.shell.outerRadius = 3;
    original.diagnostics.beta = 3;
    original.research.enabled = false;
    original.research.parameters.mode = 64;
    assert.equal(restored.shell.outerRadius, DEFAULT_SHELL.outerRadius);
    assert.equal(restored.diagnostics.beta, 2);
    assert.equal(restored.research.enabled, true);
    assert.equal(restored.research.parameters.mode, 8);
    for (const object of [
      restored,
      restored.shell,
      restored.selection,
      restored.view,
      restored.diagnostics,
      restored.research,
      restored.research.parameters,
    ])
      assert.ok(Object.isFrozen(object));
    assert.throws(() => Object.assign(restored.shell, { outerRadius: 3 }), TypeError);
    assert.ok(Object.isFrozen(SOURCE_RECORDS));
  });
});

describe("sphere research annotation restoration", () => {
  it("keeps every legacy model scene and disables an absent research overlay", () => {
    const original = state();
    for (const scenario of ["shell", "selection", "capacity", "ring", "wall", "outflow"]) {
      const restored = parseExperiment(encode({ ...original, scenario }));
      assert.equal(restored.scenario, scenario);
      assert.deepEqual(restored.research, { ...DEFAULT_SPHERE_RESEARCH_STATE, enabled: false });
    }
    assert.equal(DEFAULT_SPHERE_RESEARCH_STATE.enabled, true);
    assert.equal(DEFAULT_SPHERE_RESEARCH_STATE.focus, "modes");
    assert.ok(Object.isFrozen(DEFAULT_SPHERE_RESEARCH_STATE));
    assert.ok(Object.isFrozen(DEFAULT_SPHERE_RESEARCH_STATE.parameters));
  });

  it("round-trips every research focus without replacing the model or its parameters", () => {
    const original = state();
    for (const focus of ["modes", ...ANALYTICAL_RESULTS.map((result) => result.id)]) {
      for (const enabled of [false, true]) {
        const research = {
          enabled,
          focus,
          parameters: { mode: 16, amplitude: 0.5, phase: Math.PI / 3 },
        };
        const restored = parseExperiment(encode({ ...original, scenario: "selection", research }));
        assert.deepEqual(restored.research, research);
        assert.equal(restored.scenario, "selection");
        assert.deepEqual(restored.shell, original.shell);
        assert.deepEqual(restored.selection, original.selection);
      }
    }
  });

  it("preserves mode and pattern-intensity limits and both geometric-phase endpoints", () => {
    const original = state();
    for (const mode of [1, 128]) {
      for (const amplitude of [0, 0.8]) {
        for (const phase of [0, 2 * Math.PI]) {
          const research = {
            enabled: true,
            focus: "modes",
            parameters: { mode, amplitude, phase },
          };
          const restored = parseExperiment(encode({ ...original, research }));
          assert.deepEqual(restored.research, research);
        }
      }
    }
  });

  it("rejects invalid or claim-bearing research blocks with a research parameter path", () => {
    const original = state();
    const valid = {
      enabled: true,
      focus: "modes",
      parameters: { mode: 4, amplitude: 0.35, phase: 0 },
    };
    const invalid: unknown[] = [
      undefined,
      null,
      [],
      {},
      { ...valid, enabled: "true" },
      { ...valid, focus: "unknown-result" },
      { ...valid, focus: 1 },
      { ...valid, parameters: null },
      { ...valid, parameters: {} },
      { ...valid, proofStatus: "verified" },
      { ...valid, workspace: "ring-modes" },
      { ...valid, parameters: { ...valid.parameters, proofStatus: "verified" } },
    ];
    for (const mode of [0, 129, 1.5, NaN, Infinity, "64"]) {
      invalid.push({ ...valid, parameters: { ...valid.parameters, mode } });
    }
    for (const amplitude of [-0.001, 0.8001, NaN, Infinity, "0.35"]) {
      invalid.push({ ...valid, parameters: { ...valid.parameters, amplitude } });
    }
    for (const phase of [-0.001, 2 * Math.PI + 0.001, NaN, Infinity, "0"]) {
      invalid.push({ ...valid, parameters: { ...valid.parameters, phase } });
    }
    for (const research of invalid) {
      assert.throws(
        () => parseExperiment({ ...original, research }),
        (error: unknown) =>
          error instanceof ExperimentDataError && error.path.startsWith("research"),
      );
    }
  });

  it("validates decoded annotation inputs without invoking accessors or accepting inherited fields", () => {
    let invoked = false;
    const accessor = {
      get enabled() {
        invoked = true;
        return true;
      },
      focus: "modes",
      parameters: { mode: 4, amplitude: 0.35, phase: 0 },
    };
    assert.throws(() => parseSphereResearchState(accessor), /research.enabled.*accessor/);
    assert.equal(invoked, false);
    assert.throws(
      () => parseSphereResearchState(Object.create(DEFAULT_SPHERE_RESEARCH_STATE)),
      /plain JSON object/,
    );
    const symbol = { ...DEFAULT_SPHERE_RESEARCH_STATE, [Symbol("proof")]: "verified" };
    assert.throws(() => parseSphereResearchState(symbol), /symbol/);
    const restored = parseSphereResearchState(DEFAULT_SPHERE_RESEARCH_STATE);
    assert.notEqual(restored, DEFAULT_SPHERE_RESEARCH_STATE);
    assert.notEqual(restored.parameters, DEFAULT_SPHERE_RESEARCH_STATE.parameters);
    assert.deepEqual(restored, DEFAULT_SPHERE_RESEARCH_STATE);
    assert.ok(Object.isFrozen(restored));
    assert.ok(Object.isFrozen(restored.parameters));
  });
});
