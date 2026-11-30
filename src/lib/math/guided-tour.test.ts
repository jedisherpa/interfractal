import assert from "node:assert/strict";
import { describe, it } from "node:test";
import { GUIDE_CHAPTERS, sampleGuideFrame } from "./guided-tour.ts";
import { evaluateShell, sliceGeometry, validateShellParameters } from "./kernel.ts";
import { evaluateLocalChart, validateLocalChartParameters } from "./local-chart.ts";
import { evaluateSelection } from "./selection.ts";
import {
  parseSphereResearchState,
  DEFAULT_SPHERE_RESEARCH_STATE,
} from "./sphere-research-state.ts";
import { sphereModeSlicePeak } from "./sphere-mode.ts";
import {
  outflowDiagnostic,
  relativeBleedScale,
  relativeTurnoverRadius,
  sheddingPrediction,
} from "./data.ts";
import { DEFAULT_SELECTION, DEFAULT_SHELL, DEFAULT_VIEW } from "./types.ts";

function indexOf(id: string): number {
  const index = GUIDE_CHAPTERS.findIndex((chapter) => chapter.id === id);
  assert.notEqual(index, -1, `Missing chapter ${id}`);
  return index;
}

function frame(id: string, progress: number) {
  return sampleGuideFrame(indexOf(id), progress);
}

function close(actual: number, expected: number, tolerance = 1e-11) {
  assert.ok(
    Math.abs(actual - expected) <= tolerance * Math.max(1, Math.abs(expected)),
    `${actual} != ${expected}`,
  );
}

describe("guided sphere demonstration", () => {
  it("supplies valid, finite, complete application inputs throughout every chapter", () => {
    const scenarios = new Set<string>();
    assert.ok(GUIDE_CHAPTERS.length >= 43, "Expanded multi-act walkthrough has at least 43 chapters");
    for (let index = 0; index < GUIDE_CHAPTERS.length; index += 1) {
      const chapter = GUIDE_CHAPTERS[index]!;
      assert.ok(chapter.analogy.trim().length > 20, `Chapter ${chapter.id} has a relatable analogy`);
      assert.ok(chapter.keyChange.trim().length > 5, `Chapter ${chapter.id} has a keyChange summary`);
      assert.ok(chapter.spokenText.trim().length > 100, `Chapter ${chapter.id} has full narration`);
      for (let step = 0; step <= 40; step += 1) {
        const value = sampleGuideFrame(index, step / 40);
        validateShellParameters(value.shell);
        validateLocalChartParameters(value.localChart);
        parseSphereResearchState(value.research);
        assert.ok(value.selection.massFraction >= 0 && value.selection.massFraction <= 1);
        assert.ok(value.selection.sourceOffset >= 0 && value.selection.sourceOffset <= 3.5);
        assert.ok(value.shell.innerRadius >= 0.1 && value.shell.outerRadius <= 4);
        assert.ok(value.shell.outerRadius - value.shell.innerRadius >= 0.1);
        assert.ok(value.nu > 0 && value.beta !== 0 && value.reGamma > 0);
        for (const scalar of [
          value.view.hidden4,
          value.view.hidden5,
          value.reGamma,
          value.ringAspectRatio,
          value.nu,
          value.beta,
          value.radialVelocity,
          value.radius,
          value.cameraAzimuth,
        ]) {
          assert.ok(Number.isFinite(scalar));
        }
        assert.ok(
          value.research.parameters.mode <= 16,
          "Animation retains a modest live mesh resolution",
        );
        assert.ok(evaluateShell(value.shell).spaceTimeIntegral >= 0);
        scenarios.add(value.scenario);
      }
    }
    assert.deepEqual([...scenarios].sort(), [
      "capacity",
      "local-chart",
      "outflow",
      "ring",
      "selection",
      "shell",
      "wall",
    ]);
    assert.equal(sampleGuideFrame(0, 0).scenario, "local-chart");
    assert.equal(sampleGuideFrame(GUIDE_CHAPTERS.length - 1, 1).scenario, "shell");

    // Verify Act 0 Edition 03 Zero-Global-Section Local Chart invariants
    const serrinStart = evaluateLocalChart(frame("serrin-pharm-gauge", 0).localChart);
    const serrinEnd = evaluateLocalChart(frame("serrin-pharm-gauge", 1).localChart);
    assert.equal(serrinStart.laplacianResidual, 0);
    assert.equal(serrinEnd.laplacianResidual, 0);
    assert.ok(serrinStart.localPiolaIntegral < 0 && serrinEnd.localPiolaIntegral > 0);

    const fluxStart = evaluateLocalChart(frame("local-flux-vs-global-energy", 0).localChart);
    const fluxEnd = evaluateLocalChart(frame("local-flux-vs-global-energy", 1).localChart);
    assert.ok(fluxStart.localEnergyRateRatio < 0 && fluxEnd.localEnergyRateRatio > 13);

    assert.equal(frame("axis-crossing-m1-mode", 0).localChart.colorMode, "invariants");
    assert.equal(frame("axis-crossing-m1-mode", 1).localChart.colorMode, "eigenframe-defect");
  });

  it("changes visible slices and camera while retaining the full-domain calculation", () => {
    const initial = frame("hidden-slice", 0);
    const final = frame("hidden-slice", 1);
    assert.ok(
      sliceGeometry(final.shell, final.view.hidden4, final.view.hidden5).outerRadius <
        sliceGeometry(initial.shell, initial.view.hidden4, initial.view.hidden5).outerRadius,
    );
    assert.deepEqual(evaluateShell(final.shell), evaluateShell(initial.shell));
    const dualInitial = frame("two-hidden-axes", 0);
    const dualFinal = frame("two-hidden-axes", 1);
    assert.equal(
      sliceGeometry(dualFinal.shell, dualFinal.view.hidden4, dualFinal.view.hidden5).innerRadius,
      0,
    );
    assert.deepEqual(evaluateShell(dualFinal.shell), evaluateShell(dualInitial.shell));
    const orbitStart = frame("meet-the-sphere", 0);
    const orbitEnd = frame("meet-the-sphere", 1);
    assert.notEqual(orbitStart.cameraAzimuth, orbitEnd.cameraAzimuth);
    assert.deepEqual(orbitStart.shell, orbitEnd.shell);
    assert.deepEqual(orbitStart.view, orbitEnd.view);
    assert.equal(frame("slice-and-projection", 0).view.mode, "slice");
    assert.equal(frame("slice-and-projection", 1).view.mode, "projection");
  });

  it("demonstrates actual cap, shell, time, decay, and mass-budget changes", () => {
    const capStart = evaluateShell(frame("gold-cap", 0).shell);
    const capEnd = evaluateShell(frame("gold-cap", 1).shell);
    assert.ok(capEnd.capFraction > capStart.capFraction);
    assert.ok(
      evaluateShell(frame("hollow-shell", 1).shell).spaceTimeIntegral <
        evaluateShell(frame("hollow-shell", 0).shell).spaceTimeIntegral,
    );
    assert.ok(
      evaluateShell(frame("outer-horizon", 1).shell).spaceTimeIntegral >
        evaluateShell(frame("outer-horizon", 0).shell).spaceTimeIntegral,
    );
    assert.equal(evaluateShell(frame("fading-history", 0).shell).spaceTimeIntegral, 0);
    assert.ok(evaluateShell(frame("fading-history", 1).shell).spaceTimeIntegral > 0);
    assert.ok(
      evaluateShell(frame("decay-memory", 1).shell).spaceTimeIntegral >
        evaluateShell(frame("decay-memory", 0).shell).spaceTimeIntegral,
    );
    for (const progress of [0, 0.5, 1]) {
      const value = frame("optimal-budget", progress);
      const result = evaluateSelection(value.shell, value.selection, 256);
      close(result.selectedMass / result.totalMass, value.selection.massFraction);
    }
    assert.ok(
      frame("moving-the-spotlight", 1).selection.sourceOffset >
        frame("moving-the-spotlight", 0).selection.sourceOffset,
    );
  });

  it("separates mode count, phase, intensity, and hidden-coordinate attenuation", () => {
    assert.equal(frame("angular-modes", 0).research.parameters.mode, 1);
    assert.equal(frame("angular-modes", 0.5).research.parameters.mode, 4);
    assert.equal(frame("angular-modes", 1).research.parameters.mode, 16);
    const start = frame("phase-and-intensity", 0);
    const turned = frame("phase-and-intensity", 0.56);
    const faded = frame("phase-and-intensity", 1);
    close(turned.research.parameters.phase, 2 * Math.PI);
    close(turned.research.parameters.amplitude, start.research.parameters.amplitude);
    assert.ok(faded.research.parameters.amplitude < turned.research.parameters.amplitude);
    assert.deepEqual(start.shell, faded.shell);
    const full = frame("hidden-attenuation", 0);
    const slice = frame("hidden-attenuation", 1);
    assert.deepEqual(full.research.parameters, slice.research.parameters);
    assert.ok(
      sphereModeSlicePeak(
        slice.shell.outerRadius,
        slice.view.hidden4,
        slice.view.hidden5,
        slice.research.parameters,
      ) <
        sphereModeSlicePeak(
          full.shell.outerRadius,
          full.view.hidden4,
          full.view.hidden5,
          full.research.parameters,
        ),
    );
    assert.deepEqual(evaluateShell(full.shell), evaluateShell(slice.shell));
    const highAttenStart = frame("high-mode-attenuation", 0);
    const highAttenEnd = frame("high-mode-attenuation", 1);
    assert.ok(
      sphereModeSlicePeak(
        highAttenEnd.shell.outerRadius,
        highAttenEnd.view.hidden4,
        highAttenEnd.view.hidden5,
        highAttenEnd.research.parameters,
      ) <
        sphereModeSlicePeak(
          highAttenStart.shell.outerRadius,
          highAttenStart.view.hidden4,
          highAttenStart.view.hidden5,
          highAttenStart.research.parameters,
        ),
    );
  });

  it("makes the stated diagnostic comparisons and preserves the outflow sign", () => {
    const ringStart = frame("ring-scaling", 0);
    const ringEnd = frame("ring-scaling", 1);
    close(ringEnd.reGamma / ringStart.reGamma, 2);
    close(sheddingPrediction(ringEnd.reGamma) / sheddingPrediction(ringStart.reGamma), 16);
    assert.ok(
      frame("ring-core-geometry", 1).ringAspectRatio <
        frame("ring-core-geometry", 0).ringAspectRatio,
    );
    const wallStart = frame("wall-scales", 0);
    const wallEnd = frame("wall-scales", 1);
    close(relativeBleedScale(wallEnd.reGamma, 10) / relativeBleedScale(wallStart.reGamma, 10), 2);
    assert.equal(wallStart.beta, wallEnd.beta);
    assert.ok(
      relativeTurnoverRadius(wallEnd.nu, 0.01, wallEnd.beta) <
        relativeTurnoverRadius(wallStart.nu, 0.01, wallStart.beta),
    );
    const betaStart = frame("wall-beta-exponent", 0);
    const betaEnd = frame("wall-beta-exponent", 1);
    assert.ok(
      relativeTurnoverRadius(betaEnd.nu, 0.01, betaEnd.beta) >
        relativeTurnoverRadius(betaStart.nu, 0.01, betaStart.beta),
    );
    const inward = frame("one-sided-outflow", 0);
    const outward = frame("one-sided-outflow", 1);
    assert.ok(inward.radialVelocity < 0);
    assert.equal(outflowDiagnostic(inward.radius, inward.radialVelocity, inward.nu), 0);
    assert.ok(outflowDiagnostic(outward.radius, outward.radialVelocity, outward.nu) > 2);
    const leverageStart = frame("outflow-viscosity-leverage", 0);
    const leverageEnd = frame("outflow-viscosity-leverage", 1);
    assert.ok(
      outflowDiagnostic(leverageStart.radius, leverageStart.radialVelocity, leverageStart.nu) < 2,
    );
    assert.ok(
      outflowDiagnostic(leverageEnd.radius, leverageEnd.radialVelocity, leverageEnd.nu) > 2,
    );
  });

  it("is deterministic, seekable, detached from defaults, and rejects invalid chapter inputs", () => {
    const snapshot = JSON.stringify([
      DEFAULT_SHELL,
      DEFAULT_SELECTION,
      DEFAULT_VIEW,
      DEFAULT_SPHERE_RESEARCH_STATE,
    ]);
    const one = sampleGuideFrame(0, 0.5);
    const two = sampleGuideFrame(0, 0.5);
    assert.deepEqual(one, two);
    assert.notEqual(one.shell, two.shell);
    assert.notEqual(one.research.parameters, two.research.parameters);
    one.shell.innerRadius = 2;
    one.view.hidden4 = 4;
    assert.equal(
      JSON.stringify([
        DEFAULT_SHELL,
        DEFAULT_SELECTION,
        DEFAULT_VIEW,
        DEFAULT_SPHERE_RESEARCH_STATE,
      ]),
      snapshot,
    );
    assert.deepEqual(sampleGuideFrame(1, -2), sampleGuideFrame(1, 0));
    assert.deepEqual(sampleGuideFrame(1, 2), sampleGuideFrame(1, 1));
    for (const index of [-1, 0.5, GUIDE_CHAPTERS.length, NaN])
      assert.throws(() => sampleGuideFrame(index, 0), RangeError);
    for (const progress of [NaN, Infinity, -Infinity])
      assert.throws(() => sampleGuideFrame(0, progress), RangeError);
    assert.ok(Object.isFrozen(GUIDE_CHAPTERS));
    assert.ok(
      GUIDE_CHAPTERS.every(
        (chapter) => Object.isFrozen(chapter) && Object.isFrozen(chapter.evidenceIds),
      ),
    );
  });
});
