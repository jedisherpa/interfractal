import assert from "node:assert/strict";
import { describe, it } from "node:test";
import { DEFAULT_SELECTION, DEFAULT_SHELL, DEFAULT_VIEW } from "../../lib/math/types.ts";
import {
  capBoundary,
  fromDisplay,
  selectedBand,
  sliceBounds,
  sliceViewPoints,
  thresholdSurface,
  toDisplay,
} from "./scene-geometry.ts";

describe("faithful scene geometry", () => {
  it("preserves original coordinates through the display rotation and picking inverse", () => {
    const point = [1.2, -0.7, 2.1, 0.3, -0.2] as const;
    assert.deepEqual(fromDisplay(toDisplay(point), point[3], point[4]), point);
  });

  it("distinguishes a shell, a filled slice, a point, and an empty slice", () => {
    const shell = { ...DEFAULT_SHELL, innerRadius: 1, outerRadius: 2 };
    assert.equal(sliceBounds(shell, { hidden4: 0, hidden5: 0 }).inner, 1);
    const filled = sliceBounds(shell, { hidden4: 1.5, hidden5: 0 });
    assert.equal(filled.inner, 0);
    assert.ok(Math.abs(filled.outer ** 2 + 1.5 ** 2 - 4) < 1e-12);
    assert.equal(sliceBounds(shell, { hidden4: 2, hidden5: 0 }).kind, "point");
    assert.equal(sliceBounds(shell, { hidden4: 2.01, hidden5: 0 }).kind, "empty");
  });

  it("keeps decimal tangent slices collapsed despite squared-subtraction rounding", () => {
    for (const [outerRadius, hidden4, hidden5] of [
      [3.05, 0.55, 3],
      [1.85, 0.6, 1.75],
    ] as const) {
      const bounds = sliceBounds(
        { ...DEFAULT_SHELL, outerRadius },
        { hidden4, hidden5 },
      );
      assert.equal(bounds.kind, "point");
      assert.equal(bounds.inner, 0);
      assert.equal(bounds.outer, 0);
    }
  });

  it("places every angular-boundary vertex on the original 5D cap", () => {
    const data = capBoundary(DEFAULT_SHELL, DEFAULT_VIEW)!;
    for (let i = 0; i < data.positions.length; i += 3) {
      const point = fromDisplay(
        [data.positions[i]!, data.positions[i + 1]!, data.positions[i + 2]!],
        DEFAULT_VIEW.hidden4,
        DEFAULT_VIEW.hidden5,
      );
      const radius = Math.hypot(...point);
      assert.ok(radius >= DEFAULT_SHELL.innerRadius - 1e-12);
      assert.ok(radius <= DEFAULT_SHELL.outerRadius + 1e-12);
      assert.ok(Math.abs(point[2] / radius - Math.cos(DEFAULT_SHELL.capAngle)) < 1e-12);
    }
  });

  it("uses full 5D distance for threshold surfaces and outer-shell cap boundaries", () => {
    const distance = 1.6;
    const threshold = 1 / (16 * Math.PI ** 2 * distance);
    const surface = thresholdSurface(DEFAULT_SHELL, DEFAULT_SELECTION, DEFAULT_VIEW, threshold)!;
    for (let i = 0; i <= 20; i += 1) {
      const theta = surface.band.start + (surface.band.length * i) / 20;
      const point = fromDisplay(
        [surface.radius * Math.sin(theta), surface.centerY + surface.radius * Math.cos(theta), 0],
        DEFAULT_VIEW.hidden4,
        DEFAULT_VIEW.hidden5,
      );
      assert.ok(
        Math.abs(
          Math.hypot(
            point[0],
            point[1],
            point[2] - DEFAULT_SELECTION.sourceOffset,
            point[3],
            point[4],
          ) - distance,
        ) < 1e-12,
      );
      const radius = Math.hypot(...point);
      assert.ok(
        radius >= DEFAULT_SHELL.innerRadius - 1e-12 && radius <= DEFAULT_SHELL.outerRadius + 1e-12,
      );
    }
    const bounds = sliceBounds(DEFAULT_SHELL, DEFAULT_VIEW);
    const band = selectedBand(
      DEFAULT_SHELL.outerRadius,
      bounds.outer,
      "selection",
      DEFAULT_SHELL,
      DEFAULT_SELECTION,
      threshold,
    )!;
    const cut = fromDisplay(
      [bounds.outer * Math.sin(band.length), bounds.outer * Math.cos(band.length), 0],
      DEFAULT_VIEW.hidden4,
      DEFAULT_VIEW.hidden5,
    );
    assert.ok(
      Math.abs(
        Math.hypot(cut[0], cut[1], cut[2] - DEFAULT_SELECTION.sourceOffset, cut[3], cut[4]) -
          distance,
      ) < 1e-12,
    );
  });

  it("creates pickable exact-slice points without assigning them R5 integration weights", () => {
    const points = sliceViewPoints(
      DEFAULT_SHELL,
      DEFAULT_SELECTION,
      DEFAULT_VIEW,
      "shell",
      null,
      100,
    );
    assert.equal(points.length, 100);
    for (const { position } of points) {
      assert.equal(position[3], DEFAULT_VIEW.hidden4);
      assert.equal(position[4], DEFAULT_VIEW.hidden5);
      assert.ok(Math.hypot(...position) >= DEFAULT_SHELL.innerRadius);
      assert.ok(Math.hypot(...position) <= DEFAULT_SHELL.outerRadius);
    }
    assert.ok(points.some((point) => point.selector === 0));
    assert.ok(points.some((point) => point.selector === 1));
  });
});
