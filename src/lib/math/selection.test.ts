import assert from "node:assert/strict";
import { describe, it } from "node:test";
import { biharmonicKernel, capFraction, shellVolume } from "./kernel.ts";
import {
  evaluateSelection,
  sampleShellVolume,
  shellCapThresholdCosine,
  solveWeightedThreshold,
  thresholdBallRadius,
} from "./selection.ts";
import { DEFAULT_SELECTION, DEFAULT_SHELL } from "./types.ts";
import type { FieldSample } from "./types.ts";

function close(actual: number, expected: number, tolerance = 1e-11): void {
  assert.ok(
    Math.abs(actual - expected) <= tolerance * Math.max(1, Math.abs(expected)),
    `${actual} != ${expected}`,
  );
}

function fixture(weights: number[], scores: number[]): FieldSample[] {
  return weights.map((weight, id) => ({
    id,
    weight,
    score: scores[id],
    selector: 0,
    radius: 1,
    position: [1, 0, 0, 0, 0],
  }));
}

/** Independent vertex enumeration: at most one variable is fractional. */
function enumeratedOptimum(weights: number[], scores: number[], mass: number): number {
  let best = -Infinity;
  for (let pivot = 0; pivot < weights.length; pivot += 1) {
    const others = weights.map((_, index) => index).filter((index) => index !== pivot);
    for (let bits = 0; bits < 2 ** others.length; bits += 1) {
      let used = 0;
      let objective = 0;
      for (let bit = 0; bit < others.length; bit += 1) {
        if ((bits & (1 << bit)) !== 0) {
          used += weights[others[bit]];
          objective += weights[others[bit]] * scores[others[bit]];
        }
      }
      const fraction = (mass - used) / weights[pivot];
      if (fraction >= -1e-14 && fraction <= 1 + 1e-14) {
        best = Math.max(best, objective + fraction * weights[pivot] * scores[pivot]);
      }
    }
  }
  return best;
}

describe("weighted Neyman–Pearson / bathtub threshold", () => {
  it("fills a tied level fractionally and matches an independent LP vertex search", () => {
    const weights = [0.07, 0.11, 0.19, 0.23, 0.17, 0.23];
    const scores = [4, 3, 3, 2, 1, 0.5];
    const samples = fixture(weights, scores);
    const result = solveWeightedThreshold(samples, 0.2);
    close(result.selectedMass, 0.2);
    close(result.objective, 0.67);
    close(result.objective, enumeratedOptimum(weights, scores, 0.2));
    assert.equal(result.threshold, 3);
    close(result.samples[1].selector, 13 / 30);
    assert.equal(result.samples[1].selector, result.samples[2].selector);
    assert.ok(
      samples.every((sample) => sample.selector === 0),
      "input is not mutated",
    );
  });

  it("solves several finite budgets, including negative scores and endpoints", () => {
    const weights = [0.1, 0.2, 0.3, 0.4];
    const scores = [2, -1, 4, 4];
    for (const mass of [0, 0.03, 0.2, 0.7, 0.9, 1]) {
      const result = solveWeightedThreshold(fixture(weights, scores), mass);
      close(result.selectedMass, mass);
      close(result.objective, enumeratedOptimum(weights, scores, mass));
      assert.ok(result.samples.every((sample) => sample.selector >= 0 && sample.selector <= 1));
    }
  });

  it("does not soften singular atoms or multiply zero selection by Infinity", () => {
    const samples = fixture([0.2, 0.8], [Infinity, 1]);
    assert.equal(solveWeightedThreshold(samples, 0).objective, 0);
    assert.equal(solveWeightedThreshold(samples, 0.1).objective, Infinity);
    close(solveWeightedThreshold(samples, 0.1).samples[0].selector, 0.5);
  });

  it("validates mass, scores, weights, and retained source coordinates", () => {
    assert.throws(() => solveWeightedThreshold(fixture([1], [1]), 1.1), RangeError);
    assert.throws(() => solveWeightedThreshold(fixture([1], [NaN]), 0.1), RangeError);
    assert.throws(() => solveWeightedThreshold(fixture([-1], [1]), 0), RangeError);
    const invalid = fixture([1], [1]);
    invalid[0].position = [NaN, 0, 0, 0, 0];
    assert.throws(() => solveWeightedThreshold(invalid, 0), RangeError);
  });
});

describe("deterministic full-state R5 volume samples", () => {
  it("preserves every coordinate and samples radial volume, not surface area", () => {
    const samples = sampleShellVolume(DEFAULT_SHELL, 2048);
    const a5 = DEFAULT_SHELL.innerRadius ** 5;
    const b5 = DEFAULT_SHELL.outerRadius ** 5;
    close(
      samples.reduce((total, sample) => total + sample.weight, 0),
      shellVolume(DEFAULT_SHELL.innerRadius, DEFAULT_SHELL.outerRadius),
    );
    for (const sample of samples) {
      assert.equal(sample.position.length, 5);
      close(Math.hypot(...sample.position), sample.radius);
      close((sample.radius ** 5 - a5) / (b5 - a5), (sample.id + 0.5) / samples.length);
      assert.ok(sample.position[3] !== 0 || sample.position[4] !== 0);
    }
    assert.deepEqual(sampleShellVolume(DEFAULT_SHELL, 32), sampleShellVolume(DEFAULT_SHELL, 32));
  });

  it("uses the S4 polar distribution with x3 as its axis", () => {
    const samples = sampleShellVolume(DEFAULT_SHELL, 2048);
    const capCount = samples.filter(
      (sample) => sample.position[2] / sample.radius >= Math.cos(Math.PI / 3),
    ).length;
    close(capCount / samples.length, capFraction(Math.PI / 3), 2 / samples.length);
    for (let axis = 0; axis < 5; axis += 1) {
      const moment =
        samples.reduce((total, sample) => total + (sample.position[axis] / sample.radius) ** 2, 0) /
        samples.length;
      close(moment, 1 / 5, 0.004);
    }
  });

  it("optimizes the full shell independently of the prescribed cap or camera", () => {
    const one = evaluateSelection(DEFAULT_SHELL, DEFAULT_SELECTION, 1024);
    const other = evaluateSelection({ ...DEFAULT_SHELL, capAngle: 0.2 }, DEFAULT_SELECTION, 1024);
    assert.deepEqual(one, other);
    close(one.selectedMass, one.totalMass * DEFAULT_SELECTION.massFraction);
    assert.ok(Math.abs(one.massResidual) < one.totalMass * 1e-13);
    for (const sample of one.samples) {
      const [x1, x2, x3, x4, x5] = sample.position;
      close(
        sample.score,
        biharmonicKernel(Math.hypot(x1, x2, x3 - DEFAULT_SELECTION.sourceOffset, x4, x5)),
      );
      if (sample.score > one.threshold) assert.equal(sample.selector, 1);
      if (sample.score < one.threshold) assert.equal(sample.selector, 0);
    }
  });

  it("retains exact empty/full selector endpoints", () => {
    const none = evaluateSelection(DEFAULT_SHELL, { ...DEFAULT_SELECTION, massFraction: 0 }, 128);
    assert.equal(none.threshold, Infinity);
    assert.equal(none.objective, 0);
    assert.ok(none.samples.every((sample) => sample.selector === 0));
    const all = evaluateSelection(DEFAULT_SHELL, { ...DEFAULT_SELECTION, massFraction: 1 }, 128);
    assert.equal(all.threshold, 0);
    assert.ok(all.samples.every((sample) => sample.selector === 1));
    close(all.selectedMass, all.totalMass);
  });

  it("rejects out-of-range sample requests and model inputs", () => {
    for (const count of [0, -1, 1.5, Infinity, 65537]) {
      assert.throws(() => sampleShellVolume(DEFAULT_SHELL, count), RangeError);
    }
    assert.throws(
      () => evaluateSelection(DEFAULT_SHELL, { massFraction: -0.1, sourceOffset: 0 }),
      RangeError,
    );
    assert.throws(
      () => evaluateSelection(DEFAULT_SHELL, { massFraction: 0.2, sourceOffset: NaN }),
      RangeError,
    );
  });
});

describe("threshold ball geometry", () => {
  it("converts the free-space score level to a ball without dropping hidden coordinates", () => {
    close(thresholdBallRadius(biharmonicKernel(1.7)), 1.7);
    assert.equal(thresholdBallRadius(Infinity), 0);
    assert.equal(thresholdBallRadius(0), Infinity);
    assert.throws(() => thresholdBallRadius(-1), RangeError);
    const cap = shellCapThresholdCosine(2, 1, 2);
    assert.equal(cap.kind, "cap");
    close(cap.cosine, 1 / 4);
    assert.equal(cap.axisSign, 1);
    assert.equal(shellCapThresholdCosine(2, -1, 2).axisSign, -1);
  });

  it("handles centered, empty, full, and tangency cases explicitly", () => {
    assert.equal(shellCapThresholdCosine(2, 0, 1).kind, "empty");
    assert.equal(shellCapThresholdCosine(2, 0, 2).kind, "full");
    assert.equal(shellCapThresholdCosine(2, 1, 4).kind, "full");
    assert.equal(shellCapThresholdCosine(2, 1, 0.5).kind, "empty");
    close(shellCapThresholdCosine(2, 1, 1).cosine, 1);
    assert.equal(shellCapThresholdCosine(2, 1, Infinity).kind, "full");
  });
});
