import { sliceGeometry } from "./kernel.ts";
import { evaluateSphereMode, validateSphereModeParameters } from "./sphere-mode.ts";
import { DEFAULT_SHELL } from "./types.ts";

/** Three scene coordinates: horizontal, vertical, depth. */
export type DragonPoint = readonly [number, number, number];

export interface DragonCurve {
  readonly name: string;
  readonly points: readonly DragonPoint[];
  /** Null selects the source harmonic color instead of a prescribed accent. */
  readonly color: string | null;
  readonly stroke: number;
  readonly opacity: number;
}

export interface DragonParameters {
  readonly hidden4: number;
  readonly hidden5: number;
  readonly mode: number;
  /** Source harmonic phase, in radians. */
  readonly phase: number;
}

export interface DragonGeometry {
  readonly curves: readonly DragonCurve[];
  readonly innerRadius: number;
  readonly outerRadius: number;
  /** Bounds on straight curve centerlines lifted to the fixed 5D slice. */
  readonly minimum5DNorm: number;
  readonly maximum5DNorm: number;
  readonly segmentCount: number;
  readonly violationCount: number;
  readonly parameters: DragonParameters;
}

export const DEFAULT_DRAGON_PARAMETERS: DragonParameters = Object.freeze({
  hidden4: 0.3,
  hidden5: -0.2,
  mode: 4,
  phase: 0,
});
export const DRAGON_SHELL = Object.freeze({ ...DEFAULT_SHELL });
export const DRAGON_HARMONIC_AMPLITUDE = 0.35;
const HIDDEN_COORDINATE_LIMIT = 0.5;
const BOUND_TOLERANCE = 1e-10;
const defaultSlice = sliceGeometry(
  DRAGON_SHELL,
  DEFAULT_DRAGON_PARAMETERS.hidden4,
  DEFAULT_DRAGON_PARAMETERS.hidden5,
);

const norm = (p: DragonPoint): number => Math.hypot(...p);
const add = (a: DragonPoint, b: DragonPoint): DragonPoint => [
  a[0] + b[0],
  a[1] + b[1],
  a[2] + b[2],
];
const mul = (a: DragonPoint, s: number): DragonPoint => [a[0] * s, a[1] * s, a[2] * s];
const sub = (a: DragonPoint, b: DragonPoint): DragonPoint => [
  a[0] - b[0],
  a[1] - b[1],
  a[2] - b[2],
];
const dot = (a: DragonPoint, b: DragonPoint): number => a[0] * b[0] + a[1] * b[1] + a[2] * b[2];
const unit = (a: DragonPoint): DragonPoint => mul(a, 1 / norm(a));
const cross = (a: DragonPoint, b: DragonPoint): DragonPoint => [
  a[1] * b[2] - a[2] * b[1],
  a[2] * b[0] - a[0] * b[2],
  a[0] * b[1] - a[1] * b[0],
];
const clamp = (v: number, lo: number, hi: number): number => Math.max(lo, Math.min(hi, v));

function validateParameters(parameters: DragonParameters): void {
  for (const value of [parameters.hidden4, parameters.hidden5]) {
    if (!Number.isFinite(value) || Math.abs(value) > HIDDEN_COORDINATE_LIMIT) {
      throw new RangeError("Each hidden coordinate must be finite and between -0.5 and 0.5.");
    }
  }
  validateSphereModeParameters({
    mode: parameters.mode,
    phase: parameters.phase,
    amplitude: DRAGON_HARMONIC_AMPLITUDE,
  });
}

/** Source address is (horizontal, -depth, vertical, x4, x5). */
export function dragonHarmonic(point: DragonPoint, parameters: DragonParameters): number {
  validateParameters(parameters);
  return evaluateSphereMode(
    [point[0], -point[2], point[1], parameters.hidden4, parameters.hidden5],
    DRAGON_SHELL.outerRadius,
    { mode: parameters.mode, phase: parameters.phase, amplitude: DRAGON_HARMONIC_AMPLITUDE },
  );
}

function freezeCurves(curves: readonly DragonCurve[]): readonly DragonCurve[] {
  return Object.freeze(
    curves.map((curve) =>
      Object.freeze({
        ...curve,
        points: Object.freeze(curve.points.map((point) => Object.freeze(point))),
      }),
    ),
  );
}

/**
 * The complete 283-curve authored guide. These anatomy coordinates are fixed;
 * the source harmonic is a color field, not a dragon-generating physical law.
 */
function createDefaultCurves(): readonly DragonCurve[] {
  const paths: DragonCurve[] = [];
  const inner = defaultSlice.innerRadius;
  const outer = defaultSlice.outerRadius;
  // The guide's authored radial modulation stays fixed at four, independent of the color control.
  const model = { mode: 4 };
  function bounded(p: DragonPoint, low = inner + 0.025, high = outer - 0.07): DragonPoint {
    const length = norm(p);
    if (length < 1e-12) throw new Error("Cannot radially map the origin.");
    return mul(p, clamp(length, low, high) / length);
  }
  function record(
    name: string,
    points: readonly DragonPoint[],
    color: string | null = null,
    stroke = 1.2,
    opacity = 0.85,
  ): void {
    paths.push({ name, points: points.map((p) => bounded(p)), color, stroke, opacity });
  }
  function sample(fn: (t: number) => DragonPoint, count = 100): DragonPoint[] {
    return Array.from({ length: count + 1 }, (_, i) => fn(i / count));
  }
  function bezier(control: readonly DragonPoint[], t: number): DragonPoint {
    const s = 1 - t;
    const component = (i: 0 | 1 | 2): number =>
      s * s * s * control[0][i] +
      3 * s * s * t * control[1][i] +
      3 * s * t * t * control[2][i] +
      t * t * t * control[3][i];
    return [component(0), component(1), component(2)];
  }
  function curve(
    name: string,
    control: readonly DragonPoint[],
    color: string | null,
    stroke = 1.3,
    opacity = 0.9,
  ): readonly DragonPoint[] {
    const points = sample((t) => bezier(control, t), 90);
    record(name, points, color, stroke, opacity);
    return points;
  }
  function spine(t: number): DragonPoint {
    const theta = ((-35 - 245 * t) * Math.PI) / 180;
    const radius = 1.62 + 0.085 * Math.cos(model.mode * theta) + 0.04 * t;
    return [radius * Math.cos(theta), radius * Math.sin(theta), 0.19 * Math.sin(2 * theta)];
  }
  function frame(t: number): { normal: DragonPoint; binormal: DragonPoint } {
    const tangent = unit(sub(spine(clamp(t + 0.0001, 0, 1)), spine(clamp(t - 0.0001, 0, 1))));
    const normal = unit(cross(tangent, [0, 0, 1]));
    return { normal, binormal: unit(cross(tangent, normal)) };
  }
  function tubePoint(t: number, angle: number): DragonPoint {
    const thickness = 0.015 + 0.205 * Math.sin(Math.PI * t) ** 0.7 + 0.08 * t;
    const { normal, binormal } = frame(t);
    return add(
      spine(t),
      add(mul(normal, thickness * Math.cos(angle)), mul(binormal, thickness * Math.sin(angle))),
    );
  }
  for (let strand = 0; strand < 22; strand++) {
    record(
      "body-longitudinal-" + strand,
      sample((t) => tubePoint(t, (strand * 2 * Math.PI) / 22), 230),
      null,
      strand % 3 === 0 ? 2.0 : 0.8,
    );
  }
  for (let ring = 1; ring < 54; ring++) {
    record(
      "body-ring-" + ring,
      sample((t) => tubePoint(ring / 54, t * 2 * Math.PI), 34),
      null,
      0.8,
      0.7,
    );
  }
  for (let ridge = 8; ridge < 48; ridge += 2) {
    const t = ridge / 54;
    const base = tubePoint(t, 0);
    const { normal } = frame(t);
    record(
      "dorsal-spine-" + ridge,
      [base, add(base, mul(normal, 0.13)), tubePoint(t + 0.02, 0)],
      "#f3d894",
      1.5,
    );
  }

  // Source-style stereographic Hopf fibers, all transformed by the same similarity.
  // a=1 keeps 1-d > .52, so the source's .32 denominator guard never activates.
  for (let fiber = 0; fiber < 6; fiber++) {
    const a = 1,
      phase = (fiber * 2 * Math.PI) / 6;
    const points = sample((t) => {
      const v = t * 2 * Math.PI;
      const c = Math.cos(a / 2) * Math.cos(v + phase / 2);
      const l = Math.cos(a / 2) * Math.sin(v + phase / 2);
      const u = Math.sin(a / 2) * Math.cos(v - phase / 2);
      const d = Math.sin(a / 2) * Math.sin(v - phase / 2);
      return add([-1.55, 0, 0.03], mul([c, u, l], 0.18 / (1 - d)));
    }, 160);
    if (points.some((p) => norm(p) < inner + 0.025 || norm(p) > outer - 0.07))
      throw new Error("Hopf similarity leaves the reserved shell margin.");
    record("linked-hopf-fiber-" + fiber, points, "#e6c879", 1.6, 0.9);
  }

  // Swept skeletal wing fans: all membrane filaments are explicit curves in the shell.
  const wingDefinitions: readonly { root: DragonPoint; tips: readonly DragonPoint[] }[] = [
    {
      root: [-1.25, 0.88, 0.15],
      tips: [
        [-2.13, 0.95, 0.1],
        [-1.82, 1.44, 0.05],
        [-1.23, 1.93, -0.05],
        [-0.7, 2.12, -0.08],
      ],
    },
    {
      root: [-0.58, 1.41, -0.14],
      tips: [
        [0.32, 2.19, -0.18],
        [1.19, 1.8, -0.12],
        [1.83, 1.18, -0.06],
        [2.14, 0.51, 0.03],
      ],
    },
  ];
  for (let wing = 0; wing < wingDefinitions.length; wing++) {
    const { root, tips } = wingDefinitions[wing];
    for (let rib = 0; rib < tips.length; rib++) {
      const tip = tips[rib];
      curve(
        `wing-${wing}-rib-${rib}`,
        [root, add(mul(root, 0.65), mul(tip, 0.35)), mul(tip, 0.92), tip],
        "#78edf0",
        2.7,
      );
    }
    for (let panel = 0; panel < tips.length - 1; panel++) {
      const left = tips[panel],
        right = tips[panel + 1];
      curve(
        `wing-${wing}-edge-${panel}`,
        [left, mul(add(left, right), 0.43), mul(add(left, right), 0.43), right],
        "#7ae3e7",
        1.8,
      );
      for (let thread = 1; thread < 14; thread++) {
        const u = thread / 14;
        const end = add(mul(left, 1 - u), mul(right, u));
        curve(
          `wing-${wing}-weave-${panel}-${thread}`,
          [root, add(mul(root, 0.6), mul(end, 0.4)), mul(end, 0.93), end],
          null,
          0.5,
          0.43,
        );
      }
      for (let riblet = 1; riblet < 9; riblet++) {
        const u = riblet / 9;
        record(
          `wing-${wing}-cross-${panel}-${riblet}`,
          sample((t) => add(mul(root, 1 - u), mul(add(mul(left, 1 - t), mul(right, t)), u)), 30),
          "#78bfcf",
          0.55,
          0.42,
        );
      }
    }
  }

  // The head, jaw and horns are explicitly authored cubic curves.
  const head: readonly (readonly DragonPoint[])[] = [
    [
      [0.27, 1.61, 0.05],
      [0.5, 1.96, 0.03],
      [0.92, 1.84, 0.02],
      [1.1, 1.58, 0],
    ],
    [
      [1.1, 1.58, 0],
      [1.2, 1.47, 0],
      [0.96, 1.41, 0.02],
      [0.72, 1.45, 0.03],
    ],
    [
      [0.72, 1.45, 0.03],
      [0.98, 1.3, 0.04],
      [1.15, 1.27, 0.04],
      [0.99, 1.19, 0.05],
    ],
    [
      [0.99, 1.19, 0.05],
      [0.67, 1.21, 0.04],
      [0.42, 1.4, 0.04],
      [0.27, 1.61, 0.05],
    ],
  ];
  head.forEach((control, i) => curve("head-outline-" + i, control, "#a3ffff", 3.0));
  for (let k = 1; k < 11; k++) {
    const t = k / 11;
    const a = bezier(head[0], t),
      b = bezier(head[3], 1 - t);
    curve(
      "head-lattice-" + k,
      [a, add(mul(a, 0.7), mul(b, 0.3)), add(mul(a, 0.3), mul(b, 0.7)), b],
      null,
      0.85,
    );
  }
  curve(
    "horn-left",
    [
      [0.39, 1.83, 0.06],
      [0.11, 2.04, 0.03],
      [0.26, 2.24, 0],
      [0.51, 2.2, 0],
    ],
    "#e8d39a",
    2.8,
  );
  curve(
    "horn-right",
    [
      [0.72, 1.86, -0.06],
      [0.65, 2.08, -0.07],
      [0.79, 2.21, -0.07],
      [0.99, 2.1, -0.07],
    ],
    "#e8d39a",
    2.5,
  );
  record(
    "eye",
    sample(
      (t) => [
        0.8 + 0.058 * Math.cos(2 * Math.PI * t),
        1.645 + 0.025 * Math.sin(2 * Math.PI * t),
        0.07,
      ],
      40,
    ),
    "#f0ffff",
    3.7,
  );

  // Bent forearm approaches a cupped palm below Earth without crossing its interior.
  const armControls: readonly DragonPoint[] = [
    [-1.28, 0.61, 0.13],
    [-1.17, 0.15, 0.16],
    [-1.12, -0.66, 0.11],
    [-0.67, -0.65, 0.08],
  ];
  for (let k = 0; k < 9; k++) {
    const offset = (k - 4) * 0.018;
    curve(
      "arm-filament-" + k,
      armControls.map((p) => add(p, [offset, offset * 0.2, (k - 4) * 0.014])),
      null,
      1.35,
    );
  }
  for (let k = 0; k < 6; k++) {
    record(
      "palm-" + k,
      sample((t) => {
        const angle = ((202 + 102 * t) * Math.PI) / 180;
        const radius = inner + 0.04 + k * 0.014;
        return [radius * Math.cos(angle), radius * Math.sin(angle), 0.06];
      }, 90),
      "#8bf4e8",
      1.5,
    );
  }
  for (let k = 0; k < 5; k++) {
    const angle = ((211 + 20 * k) * Math.PI) / 180;
    const low = inner + 0.025;
    const a: DragonPoint = [
      (inner + 0.13) * Math.cos(angle),
      (inner + 0.13) * Math.sin(angle),
      0.09,
    ];
    const b: DragonPoint = [low * Math.cos(angle + 0.14), low * Math.sin(angle + 0.14), 0.09];
    curve(
      "finger-" + k,
      [a, add(a, [-0.03, 0.08, 0.02]), b, add(b, [0.015, 0.06, 0])],
      "#b7ffff",
      2.2,
    );
  }
  curve(
    "hind-leg",
    [
      [-1.24, -0.94, 0.12],
      [-1.38, -1.33, 0.2],
      [-0.92, -1.51, 0.21],
      [-0.57, -1.42, 0.2],
    ],
    "#81e4e3",
    5,
  );
  for (let k = 0; k < 4; k++)
    curve(
      "hind-claw-" + k,
      [
        [-0.62, -1.43, 0.2],
        [-0.53 + 0.06 * k, -1.45, 0.21],
        [-0.44 + 0.07 * k, -1.51, 0.22],
        [-0.41 + 0.07 * k, -1.47, 0.22],
      ],
      "#efd291",
      1.8,
    );

  return freezeCurves(paths);
}

const DEFAULT_CURVES = createDefaultCurves();

/** Exact Euclidean minimum along a straight segment; its maximum is at an endpoint. */
function segmentBounds(a: DragonPoint, b: DragonPoint): readonly [number, number] {
  const d = sub(b, a);
  const squaredLength = dot(d, d);
  const t = squaredLength === 0 ? 0 : clamp(-dot(a, d) / squaredLength, 0, 1);
  return [norm(add(a, mul(d, t))), Math.max(norm(a), norm(b))];
}

/**
 * Map the authored default annulus radially to the requested true slice annulus.
 * Every rendered straight chord is checked, not only its sampled endpoints.
 * Bounds cover curve centerlines, not line width, mesh thickness, or generated image pixels.
 */
export function buildDragonGeometry(input: DragonParameters): DragonGeometry {
  validateParameters(input);
  const parameters = Object.freeze({ ...input });
  const slice = sliceGeometry(DRAGON_SHELL, parameters.hidden4, parameters.hidden5);
  const scale =
    (slice.outerRadius - slice.innerRadius) / (defaultSlice.outerRadius - defaultSlice.innerRadius);
  const isDefaultAnnulus =
    slice.innerRadius === defaultSlice.innerRadius &&
    slice.outerRadius === defaultSlice.outerRadius;
  const curves = isDefaultAnnulus
    ? DEFAULT_CURVES
    : freezeCurves(
        DEFAULT_CURVES.map((curve) => ({
          ...curve,
          points: curve.points.map((point) => {
            const radius = norm(point);
            const remappedRadius = slice.innerRadius + (radius - defaultSlice.innerRadius) * scale;
            return mul(point, remappedRadius / radius);
          }),
        })),
      );
  let minimum5DNorm = Infinity;
  let maximum5DNorm = 0;
  let segmentCount = 0;
  let violationCount = 0;
  for (const curve of curves) {
    for (let index = 1; index < curve.points.length; index += 1) {
      const [lo, hi] = segmentBounds(curve.points[index - 1], curve.points[index]);
      const low5 = Math.hypot(lo, parameters.hidden4, parameters.hidden5);
      const high5 = Math.hypot(hi, parameters.hidden4, parameters.hidden5);
      minimum5DNorm = Math.min(minimum5DNorm, low5);
      maximum5DNorm = Math.max(maximum5DNorm, high5);
      if (
        !Number.isFinite(low5) ||
        !Number.isFinite(high5) ||
        low5 < DRAGON_SHELL.innerRadius - BOUND_TOLERANCE ||
        high5 > DRAGON_SHELL.outerRadius + BOUND_TOLERANCE
      )
        violationCount += 1;
      segmentCount += 1;
    }
  }
  if (violationCount > 0)
    throw new Error(`Dragon geometry leaves the 5D shell on ${violationCount} segments.`);
  return Object.freeze({
    curves,
    innerRadius: slice.innerRadius,
    outerRadius: slice.outerRadius,
    minimum5DNorm,
    maximum5DNorm,
    segmentCount,
    violationCount,
    parameters,
  });
}
