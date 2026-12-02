import assert from "node:assert/strict";
import test from "node:test";
import {
  PENTARCHY_BEAT_DURATION_SEC,
  PENTARCHY_BEATS,
  PENTARCHY_SEQUENCE_DURATION_SEC,
  evaluatePentarchySequence,
} from "./pentarchy-sequence.ts";
import { copyIsClean } from "./table.ts";

test("PENTARCHY_BEATS has 12 contiguous 12-second beats totaling 144s", () => {
  assert.equal(PENTARCHY_BEATS.length, 12);
  assert.equal(PENTARCHY_SEQUENCE_DURATION_SEC, 144);
  for (let i = 0; i < PENTARCHY_BEATS.length; i++) {
    const b = PENTARCHY_BEATS[i]!;
    assert.equal(b.index, i);
    assert.equal(b.startSec, i * PENTARCHY_BEAT_DURATION_SEC);
    assert.equal(b.endSec, (i + 1) * PENTARCHY_BEAT_DURATION_SEC);
  }
});

test("Camera radius is continuous across every beat boundary (including Beat 03 → 04)", () => {
  for (let i = 0; i < PENTARCHY_BEATS.length - 1; i++) {
    const boundary = (i + 1) * PENTARCHY_BEAT_DURATION_SEC;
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
    const f = evaluatePentarchySequence(i * PENTARCHY_BEAT_DURATION_SEC + 6);
    if (i === 10) {
      assert.notEqual(f.triaxialBetaS, null);
      assert.notEqual(f.triaxialFactor, null);
    } else {
      assert.equal(f.triaxialBetaS, null);
      assert.equal(f.triaxialFactor, null);
    }
  }
  const b11Start = evaluatePentarchySequence(10 * PENTARCHY_BEAT_DURATION_SEC + 0.01);
  const b11Peak = evaluatePentarchySequence(10 * PENTARCHY_BEAT_DURATION_SEC + 0.72 * PENTARCHY_BEAT_DURATION_SEC);
  assert.ok(Math.abs((b11Start.triaxialBetaS ?? 0) - -0.5) < 0.05);
  assert.ok(Math.abs((b11Peak.triaxialBetaS ?? 0) - 1.0) < 0.05);
  assert.ok(Math.abs((b11Peak.triaxialFactor ?? 0) - 0.5) < 0.03);
});

test("Beat 02 reaches empty 5D affine slice and Beat 09 reaches hollow shell", () => {
  const b02End = evaluatePentarchySequence(2 * PENTARCHY_BEAT_DURATION_SEC - 0.2);
  assert.equal(b02End.slice.kind, "empty");
  const b09Mid = evaluatePentarchySequence(8 * PENTARCHY_BEAT_DURATION_SEC + 9);
  assert.equal(b09Mid.slice.kind, "shell");
  assert.ok(b09Mid.slice.innerRadius > 0.9);
});

test("All Pentarchy beat copy passes copyIsClean (no forbidden copy)", () => {
  for (const b of PENTARCHY_BEATS) {
    for (const text of [
      b.title,
      b.subtitle,
      b.quote,
      b.formalTheorem,
      b.instrumentMapping,
      b.narrativeAnalogy,
    ]) {
      assert.ok(copyIsClean(text), `Forbidden copy in beat ${b.num}: ${text}`);
    }
  }
});
