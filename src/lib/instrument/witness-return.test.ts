import assert from "node:assert/strict";
import test from "node:test";
import { WITNESS_CUTOFFS, evaluateWitnessReturn } from "./witness-return.ts";

test("144-seed Cutoff A hits exact start, 5.048x peak, and return observables at t=0.166050", () => {
  const s0 = evaluateWitnessReturn("cutoff-a", 0);
  assert.ok(Math.abs(s0.totalWitness - 1.0) < 1e-6);
  assert.ok(Math.abs(s0.toroidalShare - 1.0) < 1e-6);
  assert.ok(Math.abs(s0.poloidalShare - 0.0) < 1e-6);
  assert.ok(Math.abs(s0.centerTangentDeg - 0.0) < 1e-6);

  const sPeak = evaluateWitnessReturn("cutoff-a", 0.068);
  assert.ok(Math.abs(sPeak.totalWitness - 5.048) < 1e-6);

  const sRet = evaluateWitnessReturn("cutoff-a", 0.16605);
  assert.ok(Math.abs(sRet.totalWitness - 1.0) < 1e-6);
  assert.ok(Math.abs(sRet.toroidalShare - 0.0355) < 1e-6);
  assert.ok(Math.abs(sRet.poloidalShare - 0.9645) < 1e-6);
  assert.ok(Math.abs(sRet.kineticEnergyRatio - 0.0364) < 1e-4);
  assert.ok(Math.abs(sRet.tangentLengthRatio - 0.9283) < 1e-6);
  assert.ok(Math.abs(sRet.centerTangentDeg - 9.409) < 1e-6);
  assert.ok(Math.abs(sRet.quarterParticleDeg - 8.119) < 1e-6);
  assert.ok(Math.abs(sRet.spinHalfAngleRad - 0.0821072) < 1e-7);
  assert.equal(sRet.atReturn, true);
});

test("Toroidal + Poloidal shares sum to 1 identically across both cutoffs", () => {
  for (const c of WITNESS_CUTOFFS) {
    for (let k = 0; k <= 20; k++) {
      const snap = evaluateWitnessReturn(c.id, (k / 20) * c.returnT);
      assert.ok(Math.abs(snap.toroidalShare + snap.poloidalShare - 1.0) < 1e-12);
    }
  }
});
