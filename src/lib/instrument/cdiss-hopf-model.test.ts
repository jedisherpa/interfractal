import assert from "node:assert/strict";
import test from "node:test";
import {
  evaluateCdissHopfState,
  ICOSAHEDRAL_EDGES,
  ICOSAHEDRAL_FACES,
  jensenShannonBase2,
  SKILL_VERTICES,
  totalVariation,
} from "./cdiss-hopf-model.ts";
import { copyIsClean } from "./table.ts";

test("regular icosahedron satisfies Euler V - E + F = 2 with 12 unit skill vertices", () => {
  assert.equal(SKILL_VERTICES.length, 12);
  assert.equal(ICOSAHEDRAL_EDGES.length, 30);
  assert.equal(ICOSAHEDRAL_FACES.length, 20);
  assert.equal(SKILL_VERTICES.length - ICOSAHEDRAL_EDGES.length + ICOSAHEDRAL_FACES.length, 2);
  for (const v of SKILL_VERTICES) {
    const norm = Math.hypot(v.position[0], v.position[1], v.position[2]);
    assert.ok(Math.abs(norm - 1) < 1e-12);
  }
});

test("U(1) Hopf fiber gauge gamma leaves S² base point, chords, and CDISS metrics strictly invariant", () => {
  const a = evaluateCdissHopfState(Math.PI / 3, 0.7, 0.0);
  const b = evaluateCdissHopfState(Math.PI / 3, 0.7, 1.85);
  for (let i = 0; i < 3; i += 1) {
    assert.ok(Math.abs(a.basePoint[i]! - b.basePoint[i]!) < 1e-12);
    assert.ok(Math.abs(a.hopfVector[i]! - b.hopfVector[i]!) < 1e-12);
  }
  assert.equal(a.nearestVertex.id, b.nearestVertex.id);
  assert.deepEqual(a.activeVertexIndices, b.activeVertexIndices);
  assert.deepEqual(a.activeEdges, b.activeEdges);
  assert.ok(Math.abs(a.cdissTV - b.cdissTV) < 1e-12);
  assert.ok(Math.abs(a.cdissSqrtJS2 - b.cdissSqrtJS2) < 1e-12);
  // Lifted stereographic point on the S¹ fiber DOES move when gamma changes
  assert.ok(a.liftedPoint && b.liftedPoint);
  const dist = Math.hypot(
    a.liftedPoint[0] - b.liftedPoint[0],
    a.liftedPoint[1] - b.liftedPoint[1],
    a.liftedPoint[2] - b.liftedPoint[2],
  );
  assert.ok(dist > 0.1);
});

test("equatorial latitude gives exact Hopf holonomy π (180°)", () => {
  const eq = evaluateCdissHopfState(Math.PI / 2, 0.4, 0);
  assert.ok(Math.abs(eq.holonomyRad - Math.PI) < 1e-12);
  assert.ok(Math.abs(eq.holonomyDeg - 180) < 1e-9);
});

test("CDISS TV and base-2 √JS₂ satisfy exact metric identities", () => {
  const u = [0.5, 0.5, 0];
  const d = [0, 0, 1];
  assert.equal(totalVariation(u, u), 0);
  assert.equal(jensenShannonBase2(u, u), 0);
  assert.ok(Math.abs(totalVariation(u, d) - 1) < 1e-12);
  assert.ok(Math.abs(jensenShannonBase2(u, d) - 1) < 1e-12);
});

test("pointing at a skill vertex activates a connected chorded simplex with clean constitutional copy", () => {
  const v0 = SKILL_VERTICES[0]!;
  const snap = evaluateCdissHopfState(v0.theta, v0.phi, 0, 0.32);
  assert.equal(snap.nearestVertex.index, 0);
  assert.equal(snap.componentsBeta0, 1);
  assert.ok(snap.activeEdges.length >= 5);
  assert.ok(snap.activeFaces.length >= 5);
  assert.ok(copyIsClean(snap.constitutionalEvidence.label));
});
