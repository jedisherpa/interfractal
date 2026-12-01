import assert from "node:assert/strict";
import test from "node:test";
import {
  DRAGON_MOVEMENTS,
  DRAGON_SEQUENCE_DURATION_SEC,
  evaluateDragonSequence,
  formatSequenceTime,
} from "./dragon-sequence.ts";

test("11:11 dragon sequence is exactly 671 seconds across 11 contiguous 61-second movements", () => {
  assert.equal(DRAGON_SEQUENCE_DURATION_SEC, 671);
  assert.equal(formatSequenceTime(DRAGON_SEQUENCE_DURATION_SEC), "11:11");
  assert.equal(DRAGON_MOVEMENTS.length, 11);
  assert.equal(DRAGON_MOVEMENTS[0]!.startSec, 0);
  assert.equal(DRAGON_MOVEMENTS[10]!.endSec, 671);
  for (let i = 0; i < DRAGON_MOVEMENTS.length; i += 1) {
    const m = DRAGON_MOVEMENTS[i]!;
    assert.equal(m.endSec - m.startSec, 61);
    if (i > 0) assert.equal(m.startSec, DRAGON_MOVEMENTS[i - 1]!.endSec);
  }
});

test("evaluateDragonSequence is deterministic, bounded, and returns to v0 stillness at 11:11", () => {
  for (let t = 0; t <= DRAGON_SEQUENCE_DURATION_SEC; t += 17) {
    const a = evaluateDragonSequence(t);
    const b = evaluateDragonSequence(t);
    assert.deepEqual(a, b);
    assert.ok(a.theta >= 0.18 && a.theta <= Math.PI - 0.18);
    assert.ok(a.gripBeta >= 0.4 && a.gripBeta <= 6.0);
    assert.ok(a.chordThreshold >= 0.15 && a.chordThreshold <= 0.65);
  }
  const end = evaluateDragonSequence(DRAGON_SEQUENCE_DURATION_SEC);
  assert.equal(end.movement.index, 10);
  assert.ok(Math.abs(end.gamma) < 1e-9);
});
