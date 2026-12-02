import assert from "node:assert/strict";
import test from "node:test";
import {
  PENTARCHY_BEATS,
  PENTARCHY_SEQUENCE_DURATION_SEC,
  evaluatePentarchySequence,
} from "./pentarchy-sequence.ts";
import { copyIsClean } from "./table.ts";

test("PENTARCHY_BEATS has 12 contiguous voice-synced beats", () => {
  assert.equal(PENTARCHY_BEATS.length, 12);
  assert.ok(PENTARCHY_SEQUENCE_DURATION_SEC > 280);
  let cursor = 0;
  for (let i = 0; i < PENTARCHY_BEATS.length; i++) {
    const b = PENTARCHY_BEATS[i]!;
    assert.equal(b.index, i);
    assert.ok(Math.abs(b.startSec - cursor) < 1e-6);
    assert.ok(b.durationSec > 15);
    assert.ok(b.audioSrc.endsWith(`/beat-${b.num}.mp3`));
    cursor = b.endSec;
  }
  assert.ok(Math.abs(cursor - PENTARCHY_SEQUENCE_DURATION_SEC) < 1e-6);
});

test("Camera radius is continuous across every beat boundary (including Beat 03 → 04)", () => {
  for (let i = 0; i < PENTARCHY_BEATS.length - 1; i++) {
    const boundary = PENTARCHY_BEATS[i]!.endSec;
    const before = evaluatePentarchySequence(boundary - 0.001);
    const after = evaluatePentarchySequence(boundary + 0.001);
    assert.ok(
      Math.abs(before.cameraRadius - after.cameraRadius) < 0.25,
      `Discontinuous cameraRadius across beat ${i + 1} -> ${i + 2}: ${before.cameraRadius} vs ${after.cameraRadius}`,
    );
  }
});

test("3D NS triaxial betaS is strictly isolated to Beat 11 and spans [-0.5, +1.0]", () => {
  for (let i = 0; i < PENTARCHY_BEATS.length; i++) {
    const b = PENTARCHY_BEATS[i]!;
    const f = evaluatePentarchySequence(b.startSec + b.durationSec * 0.5);
    if (i === 10) {
      assert.notEqual(f.triaxialBetaS, null);
      assert.notEqual(f.triaxialFactor, null);
    } else {
      assert.equal(f.triaxialBetaS, null);
      assert.equal(f.triaxialFactor, null);
    }
  }
  const b11 = PENTARCHY_BEATS[10]!;
  const b11Start = evaluatePentarchySequence(b11.startSec + 0.01);
  const b11Peak = evaluatePentarchySequence(b11.startSec + 0.72 * b11.durationSec);
  assert.ok(Math.abs((b11Start.triaxialBetaS ?? 0) - -0.5) < 0.05);
  assert.ok(Math.abs((b11Peak.triaxialBetaS ?? 0) - 1.0) < 0.05);
  assert.ok(Math.abs((b11Peak.triaxialFactor ?? 0) - 0.5) < 0.03);
});

test("Beat 02 reaches empty 5D affine slice and Beat 09 reaches hollow shell", () => {
  const b02 = PENTARCHY_BEATS[1]!;
  const b02End = evaluatePentarchySequence(b02.endSec - 0.2);
  assert.equal(b02End.slice.kind, "empty");
  const b09 = PENTARCHY_BEATS[8]!;
  const b09Mid = evaluatePentarchySequence(b09.startSec + b09.durationSec * 0.75);
  assert.equal(b09Mid.slice.kind, "shell");
  assert.ok(b09Mid.slice.innerRadius > 0.9);
});

test("All Pentarchy beat copy (including visualExplainer) passes copyIsClean", () => {
  for (const b of PENTARCHY_BEATS) {
    for (const text of [
      b.title,
      b.subtitle,
      b.quote,
      b.visualExplainer,
      b.formalTheorem,
      b.instrumentMapping,
      b.narrativeAnalogy,
    ]) {
      assert.ok(copyIsClean(text), `Forbidden copy in beat ${b.num}: ${text}`);
    }
  }
});
