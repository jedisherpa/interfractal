import { sliceGeometry } from "../../lib/math/kernel.ts";
import type {
  MathScenario,
  SelectionParameters,
  ShellParameters,
  Vec3,
  Vec5,
  ViewParameters,
} from "../../lib/math/types.ts";

/** Display is a proper rotation: the analytical x3 axis points up on screen. */
export function toDisplay(point: Vec5): [number, number, number] {
  return [point[0], point[2], -point[1]];
}

export function fromDisplay(point: Vec3, hidden4: number, hidden5: number): Vec5 {
  return [point[0], -point[2], point[1], hidden4, hidden5];
}

export interface SliceBounds {
  kind: "empty" | "point" | "volume";
  inner: number;
  outer: number;
  hiddenSquared: number;
}

export function sliceBounds(
  shell: ShellParameters,
  view: Pick<ViewParameters, "hidden4" | "hidden5">,
): SliceBounds {
  const bounds = sliceGeometry(shell, view.hidden4, view.hidden5);
  return {
    kind: bounds.kind === "shell" ? "volume" : bounds.kind,
    inner: bounds.innerRadius,
    outer: bounds.outerRadius,
    hiddenSquared: bounds.hiddenSquared,
  };
}

export interface PolarBand {
  start: number;
  length: number;
}

const clampUnit = (x: number) => Math.max(-1, Math.min(1, x));
const fullBand = (): PolarBand => ({ start: 0, length: Math.PI });

/** A subset of a visible sphere. All tests use the ORIGINAL five-dimensional radius. */
export function selectedBand(
  fullRadius: number,
  displayRadius: number,
  scenario: MathScenario,
  shell: ShellParameters,
  selection: SelectionParameters,
  threshold: number | null,
): PolarBand | null {
  if (displayRadius <= 0) return null;
  if (scenario !== "selection") {
    const height = fullRadius * Math.cos(shell.capAngle);
    if (height >= displayRadius) return null;
    if (height <= -displayRadius) return fullBand();
    return { start: 0, length: Math.acos(clampUnit(height / displayRadius)) };
  }
  if (threshold === null || Number.isNaN(threshold) || threshold === Infinity) return null;
  if (threshold <= 0) return fullBand();
  const distance = 1 / (16 * Math.PI ** 2 * threshold);
  const offset = selection.sourceOffset;
  if (offset === 0) return fullRadius <= distance ? fullBand() : null;
  const height = (fullRadius ** 2 + offset ** 2 - distance ** 2) / (2 * offset);
  if (offset > 0) {
    if (height >= displayRadius) return null;
    if (height <= -displayRadius) return fullBand();
    return { start: 0, length: Math.acos(clampUnit(height / displayRadius)) };
  }
  if (height <= -displayRadius) return null;
  if (height >= displayRadius) return fullBand();
  const start = Math.acos(clampUnit(height / displayRadius));
  return { start, length: Math.PI - start };
}

export interface ThresholdSurface {
  radius: number;
  centerY: number;
  band: PolarBand;
}

/** The score-threshold sphere, clipped to the two full-state shell inequalities. */
export function thresholdSurface(
  shell: ShellParameters,
  selection: SelectionParameters,
  view: ViewParameters,
  threshold: number | null,
): ThresholdSurface | null {
  if (threshold === null || !Number.isFinite(threshold) || threshold <= 0) return null;
  const distance = 1 / (16 * Math.PI ** 2 * threshold);
  const radiusSquared = distance ** 2 - view.hidden4 ** 2 - view.hidden5 ** 2;
  if (radiusSquared <= 0) return null;
  const radius = Math.sqrt(radiusSquared);
  const centerY = selection.sourceOffset;
  if (centerY === 0) {
    return distance >= shell.innerRadius && distance <= shell.outerRadius
      ? { radius, centerY, band: fullBand() }
      : null;
  }
  const denominator = 2 * centerY * radius;
  const lower = (shell.innerRadius ** 2 - distance ** 2 - centerY ** 2) / denominator;
  const upper = (shell.outerRadius ** 2 - distance ** 2 - centerY ** 2) / denominator;
  const lo = Math.max(-1, Math.min(lower, upper));
  const hi = Math.min(1, Math.max(lower, upper));
  if (lo >= hi) return null;
  const start = Math.acos(clampUnit(hi));
  return { radius, centerY, band: { start, length: Math.acos(clampUnit(lo)) - start } };
}

export interface SurfaceData {
  positions: number[];
  indices: number[];
}

/** Exact angular boundary sampled for display; this is not an integration mesh. */
export function capBoundary(
  shell: ShellParameters,
  view: ViewParameters,
  radialSteps = 18,
  angularSteps = 80,
): SurfaceData | null {
  const sine = Math.sin(shell.capAngle);
  if (Math.abs(sine) < 1e-10) return null;
  const hiddenSquared = view.hidden4 ** 2 + view.hidden5 ** 2;
  const start = Math.max(shell.innerRadius, Math.sqrt(hiddenSquared) / Math.abs(sine));
  if (start >= shell.outerRadius) return null;
  const positions: number[] = [];
  const indices: number[] = [];
  for (let i = 0; i <= radialSteps; i += 1) {
    const fullRadius = start + ((shell.outerRadius - start) * i) / radialSteps;
    const horizontal = Math.sqrt(Math.max(0, fullRadius ** 2 * sine ** 2 - hiddenSquared));
    const height = fullRadius * Math.cos(shell.capAngle);
    for (let j = 0; j <= angularSteps; j += 1) {
      const angle = (2 * Math.PI * j) / angularSteps;
      positions.push(horizontal * Math.cos(angle), height, horizontal * Math.sin(angle));
      if (i < radialSteps && j < angularSteps) {
        const a = i * (angularSteps + 1) + j;
        const b = a + angularSteps + 1;
        indices.push(a, b, a + 1, a + 1, b, b + 1);
      }
    }
  }
  return { positions, indices };
}

export function isSelected(
  point: Vec5,
  scenario: MathScenario,
  shell: ShellParameters,
  selection: SelectionParameters,
  threshold: number | null,
): boolean {
  if (scenario === "selection") {
    if (threshold === null || Number.isNaN(threshold) || threshold === Infinity) return false;
    if (threshold <= 0) return true;
    const distance = Math.hypot(
      point[0],
      point[1],
      point[2] - selection.sourceOffset,
      point[3],
      point[4],
    );
    return distance === 0 || 1 / (16 * Math.PI ** 2 * distance) >= threshold;
  }
  const radius = Math.hypot(...point);
  return radius > 0 && point[2] / radius >= Math.cos(shell.capAngle);
}

function radicalInverse(n: number, base: number): number {
  let result = 0;
  let factor = 1 / base;
  while (n > 0) {
    result += (n % base) * factor;
    n = Math.floor(n / base);
    factor /= base;
  }
  return result;
}

export interface ViewPoint {
  position: Vec5;
  selector: number;
}

/** Samples of the exact 3D slice for visibility/picking only. No R5 quadrature weights. */
export function sliceViewPoints(
  shell: ShellParameters,
  selection: SelectionParameters,
  view: ViewParameters,
  scenario: MathScenario,
  threshold: number | null,
  count = 680,
): ViewPoint[] {
  const bounds = sliceBounds(shell, view);
  if (bounds.kind !== "volume") return [];
  const result: ViewPoint[] = [];
  for (let i = 1; i <= count; i += 1) {
    const r = Math.cbrt(
      bounds.inner ** 3 + radicalInverse(i, 2) * (bounds.outer ** 3 - bounds.inner ** 3),
    );
    const vertical = 2 * radicalInverse(i, 3) - 1;
    const horizontal = Math.sqrt(Math.max(0, 1 - vertical ** 2));
    const angle = 2 * Math.PI * radicalInverse(i, 5);
    const position = fromDisplay(
      [r * horizontal * Math.cos(angle), r * vertical, r * horizontal * Math.sin(angle)],
      view.hidden4,
      view.hidden5,
    );
    result.push({
      position,
      selector: isSelected(position, scenario, shell, selection, threshold) ? 1 : 0,
    });
  }
  return result;
}
