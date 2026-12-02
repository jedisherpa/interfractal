import assert from "node:assert/strict";
import test from "node:test";
import { W4_GRIDS, W4_MAX_TIME, evaluateW4State } from "./w4-quiet-packing.ts";

test("W4 128³ NS hits exact recorded benchmarks at t=0, t=0.135, t=0.144, and t=0.360", () => {
  const s0 = evaluateW4State("128-ns", 0);
  assert.ok(Math.abs(s0.packingP - 0.89138) < 1e-6);
  assert.equal(s0.quietCrossingActive, false);

  const sCross = evaluateW4State("128-ns", 0.135);
  assert.ok(Math.abs(sCross.packingP - 1.0) < 1e-6);
  assert.ok(sCross.daughterBeta < 1.0);

  const sPeak = evaluateW4State("128-ns", 0.144);
  assert.ok(Math.abs(sPeak.packingP - 1.0598) < 1e-6);
  assert.ok(Math.abs(sPeak.daughterBeta - 0.90614) < 1e-6);
  assert.ok(Math.abs(sPeak.innerVarianceDeltaPct - 12.94) < 1e-6);
  assert.ok(Math.abs(sPeak.outerVarianceDeltaPct - -0.71) < 1e-6);
  assert.equal(sPeak.quietCrossingActive, true);

  const sEnd = evaluateW4State("128-ns", W4_MAX_TIME);
  assert.ok(Math.abs(sEnd.packingP - 0.95581) < 1e-6);
  assert.ok(Math.abs(sEnd.daughterBeta - 1.41079) < 1e-6);
  assert.equal(sEnd.quietCrossingActive, false);
});

test("Every W4 grid stays quiet (β_surf ≤ 1) through peak packing and never reaches Gen-2 (P₂₁ < 1)", () => {
  for (const g of W4_GRIDS) {
    for (let k = 0; k <= 36; k++) {
      const t = (k / 36) * W4_MAX_TIME;
      const st = evaluateW4State(g.id, t);
      if (t <= g.peakT + 1e-9) {
        assert.ok(
          st.daughterBeta <= g.maxDaughterBetaThroughPeak + 1e-6,
          `${g.id} at t=${t}: beta ${st.daughterBeta} exceeded ${g.maxDaughterBetaThroughPeak}`,
        );
        assert.ok(st.daughterBeta <= 1.0);
      }
      assert.ok(st.gen2PackingP21 <= g.maxGen2P21 + 1e-6);
      assert.ok(st.gen2PackingP21 < 0.6);
    }
  }
});
