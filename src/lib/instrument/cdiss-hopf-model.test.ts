import assert from "node:assert/strict";
import test from "node:test";
import {
  evaluateCdissHopfState,
  ICOSAHEDRAL_EDGES,
  ICOSAHEDRAL_FACES,
  jensenShannonBase2,
  SKILL_VERTICES,
  sphericalPolygonSolidAngle,
  totalVariation,
} from "./cdiss-hopf-model.ts";
import { copyIsClean } from "./table.ts";

test("regular icosahedron satisfies Euler V - E + F = 2 with exact antipodal pairs v_k + v_{11-k} = 0", () => {
  assert.equal(SKILL_VERTICES.length, 12);
  assert.equal(ICOSAHEDRAL_EDGES.length, 30);
  assert.equal(ICOSAHEDRAL_FACES.length, 20);
  assert.equal(SKILL_VERTICES.length - ICOSAHEDRAL_EDGES.length + ICOSAHEDRAL_FACES.length, 2);
  for (const v of SKILL_VERTICES) {
    const norm = Math.hypot(v.position[0], v.position[1], v.position[2]);
    assert.ok(Math.abs(norm - 1) < 1e-12);
    const anti = SKILL_VERTICES[v.antipodeIndex]!;
    for (let i = 0; i < 3; i += 1) {
      assert.ok(Math.abs(v.position[i]! + anti.position[i]!) < 1e-12);
    }
  }
});

test("U(1) Hopf fiber gauge gamma leaves S² base point, chords, shadow, and CDISS metrics strictly invariant", () => {
  const a = evaluateCdissHopfState(Math.PI / 3, 0.7, 0.0);
  const b = evaluateCdissHopfState(Math.PI / 3, 0.7, 1.85);
  for (let i = 0; i < 3; i += 1) {
    assert.ok(Math.abs(a.basePoint[i]! - b.basePoint[i]!) < 1e-12);
  }
  assert.equal(a.nearestVertex.id, b.nearestVertex.id);
  assert.equal(a.antipodalVertex.id, b.antipodalVertex.id);
  assert.deepEqual(a.activeVertexIndices, b.activeVertexIndices);
  assert.deepEqual(a.shadowVertexIndices, b.shadowVertexIndices);
  assert.deepEqual(a.activeEdges, b.activeEdges);
  assert.ok(Math.abs(a.cdissTV - b.cdissTV) < 1e-12);
  assert.ok(Math.abs(a.cdissSqrtJS2 - b.cdissSqrtJS2) < 1e-12);
  assert.ok(a.liftedPoint && b.liftedPoint);
  const dist = Math.hypot(
    a.liftedPoint[0] - b.liftedPoint[0],
    a.liftedPoint[1] - b.liftedPoint[1],
    a.liftedPoint[2] - b.liftedPoint[2],
  );
  assert.ok(dist > 0.1);
});

test("northSection and southSection coincide at φ = 0 and wind apart by e^{iφ} (no global section)", () => {
  const zero = evaluateCdissHopfState(Math.PI / 3, 0, 0);
  const halfTurn = evaluateCdissHopfState(Math.PI / 3, Math.PI, 0);
  assert.ok(zero.northAnchor && zero.southAnchor);
  assert.ok(
    Math.hypot(
      zero.northAnchor[0] - zero.southAnchor[0],
      zero.northAnchor[1] - zero.southAnchor[1],
      zero.northAnchor[2] - zero.southAnchor[2],
    ) < 1e-9,
  );
  assert.ok(halfTurn.northAnchor && halfTurn.southAnchor);
  assert.ok(
    Math.hypot(
      halfTurn.northAnchor[0] - halfTurn.southAnchor[0],
      halfTurn.northAnchor[1] - halfTurn.southAnchor[1],
      halfTurn.northAnchor[2] - halfTurn.southAnchor[2],
    ) > 0.5,
  );
  assert.ok(Math.abs(halfTurn.seamPhaseDeg - 180) < 1e-9);
});

test("Grip β opponent-processing trades off normalized entropy (breadth) against CDISS TV (focus)", () => {
  const v0 = SKILL_VERTICES[0]!;
  const broad = evaluateCdissHopfState(v0.theta, v0.phi, 0, 0.32, 0.5);
  const sharp = evaluateCdissHopfState(v0.theta, v0.phi, 0, 0.32, 5.5);
  assert.ok(broad.normalizedEntropy > sharp.normalizedEntropy);
  assert.ok(sharp.cdissTV > broad.cdissTV);
});

test("Gauss-Bonnet spherical polygon solid angle equals π/2 on a unit octant", () => {
  const octant = sphericalPolygonSolidAngle([
    [1, 0, 0],
    [0, 1, 0],
    [0, 0, 1],
  ]);
  assert.ok(Math.abs(octant - Math.PI / 2) < 1e-12);
});

test("equatorial latitude gives exact Hopf holonomy π (180°) and CDISS metrics satisfy identities", () => {
  const eq = evaluateCdissHopfState(Math.PI / 2, 0.4, 0);
  assert.ok(Math.abs(eq.holonomyRad - Math.PI) < 1e-12);
  assert.equal(totalVariation([0.5, 0.5, 0], [0.5, 0.5, 0]), 0);
  assert.equal(jensenShannonBase2([0.5, 0.5, 0], [0.5, 0.5, 0]), 0);
  assert.ok(Math.abs(totalVariation([0.5, 0.5, 0], [0, 0, 1]) - 1) < 1e-12);
  assert.ok(Math.abs(jensenShannonBase2([0.5, 0.5, 0], [0, 0, 1]) - 1) < 1e-12);
});

test("pointing at a skill vertex activates a connected chorded simplex, antipodal shadow, and clean copy", () => {
  const v0 = SKILL_VERTICES[0]!;
  const snap = evaluateCdissHopfState(v0.theta, v0.phi, 0, 0.32);
  assert.equal(snap.nearestVertex.index, 0);
  assert.equal(snap.antipodalVertex.index, 11);
  assert.equal(snap.componentsBeta0, 1);
  assert.equal(snap.shadowVertexIndices.length, snap.activeVertexIndices.length);
  assert.equal(snap.shadowEdges.length, snap.activeEdges.length);
  assert.ok(copyIsClean(snap.constitutionalEvidence.label));
});
