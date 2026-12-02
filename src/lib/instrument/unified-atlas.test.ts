import { describe, it } from "node:test";
import assert from "node:assert/strict";
import { SKILL_VERTICES } from "./cdiss-hopf-model.ts";
import { TETRA_CHARTS } from "./meet-lattice.ts";
import { copyIsClean } from "./table.ts";
import {
  HOLLOW_CENTER_LENSES,
  UNIFIED_CHARTS,
  UNIFIED_REGIMES,
  UNIFIED_VERTICES,
  yupToZup,
  zupToYup,
  type LensAnnotation,
} from "./unified-atlas.ts";

function collectAnnotationStrings(ann: LensAnnotation): string[] {
  return [ann.title, ann.shortLabel, ann.summary, ann.sourceRef, ann.boundaryNote];
}

describe("unified 5-layer atlas integrity & epistemic hygiene", () => {
  it("covers all 12 SKILL_VERTICES with exact antipodal involution v_k + v_{11-k} = 0", () => {
    assert.equal(UNIFIED_VERTICES.length, 12);
    for (let i = 0; i < 12; i++) {
      const entry = UNIFIED_VERTICES[i]!;
      assert.equal(entry.index, i);
      assert.equal(entry.antipodeIndex, 11 - i);
      const v = SKILL_VERTICES[i]!.position;
      const anti = SKILL_VERTICES[entry.antipodeIndex]!.position;
      assert.ok(Math.hypot(v[0] + anti[0], v[1] + anti[1], v[2] + anti[2]) < 1e-12);
    }
  });

  it("partitions all 12 vertices into 4 disjoint 3-vertex faces under the exact O(3) frame bridge", () => {
    assert.equal(UNIFIED_CHARTS.length, 4);
    const seen = new Set<number>();
    for (let c = 0; c < 4; c++) {
      const chart = UNIFIED_CHARTS[c]!;
      const poleZup = TETRA_CHARTS[c]!.pole;
      const poleYup = zupToYup(poleZup);
      // Verify involution P^2 = I
      const roundTrip = yupToZup(poleYup);
      assert.ok(
        Math.hypot(
          roundTrip[0] - poleZup[0],
          roundTrip[1] - poleZup[1],
          roundTrip[2] - poleZup[2],
        ) < 1e-12,
      );
      for (const vIdx of chart.faceVertices) {
        assert.equal(seen.has(vIdx), false, `Vertex v${vIdx} duplicated across tetrahedral faces`);
        seen.add(vIdx);
        const vPos = SKILL_VERTICES[vIdx]!.position;
        const dot = vPos[0] * poleYup[0] + vPos[1] * poleYup[1] + vPos[2] * poleYup[2];
        assert.ok(dot > 0.7, `Vertex v${vIdx} must lie strictly inside chart U${c + 1} (dot=${dot})`);
      }
    }
    assert.equal(seen.size, 12);
  });

  it("enforces epistemic-tier discipline (psyche & gita-sutras never claim exact-isomorphism)", () => {
    const checkLensTiers = (lenses: Record<"math" | "constitution" | "psyche" | "gita-sutras", LensAnnotation>) => {
      assert.equal(lenses.math.tier, "exact-isomorphism");
      assert.equal(lenses.constitution.tier, "structural-correspondence");
      assert.equal(lenses.psyche.tier, "contemplative-analogy");
      assert.equal(lenses["gita-sutras"].tier, "contemplative-analogy");
    };
    checkLensTiers(HOLLOW_CENTER_LENSES);
    for (const v of UNIFIED_VERTICES) checkLensTiers(v.lenses);
    for (const ch of UNIFIED_CHARTS) checkLensTiers(ch.lenses);
    for (const reg of Object.values(UNIFIED_REGIMES)) checkLensTiers(reg.lenses);
  });

  it("passes FORBIDDEN_COPY (copyIsClean) across every single string in the atlas", () => {
    const allStrings: string[] = [];
    for (const ann of Object.values(HOLLOW_CENTER_LENSES)) {
      allStrings.push(...collectAnnotationStrings(ann));
    }
    for (const v of UNIFIED_VERTICES) {
      for (const ann of Object.values(v.lenses)) allStrings.push(...collectAnnotationStrings(ann));
    }
    for (const ch of UNIFIED_CHARTS) {
      for (const ann of Object.values(ch.lenses)) allStrings.push(...collectAnnotationStrings(ann));
    }
    for (const reg of Object.values(UNIFIED_REGIMES)) {
      for (const ann of Object.values(reg.lenses)) allStrings.push(...collectAnnotationStrings(ann));
    }
    for (const s of allStrings) {
      assert.equal(copyIsClean(s), true, `FORBIDDEN_COPY violation in: "${s}"`);
    }
  });
});
