import { sliceGeometry } from "./kernel.ts";
import {
  DEFAULT_DRAGON_PARAMETERS,
  DRAGON_SHELL,
  dragonHarmonic,
  type DragonParameters,
  type DragonPoint,
} from "./dragon.ts";

export type DragonSurfaceMaterial = "scales" | "belly" | "horn" | "membrane" | "eye";
export type DragonSolidQuality = "standard" | "mobile";

export interface DragonSurfacePart {
  readonly id: string;
  readonly material: DragonSurfaceMaterial;
  readonly positions: Float32Array;
  readonly normals: Float32Array;
  readonly indices: Uint32Array;
  /** Only origin-centered rotation about this radial axis preserves the surface certificate. */
  readonly radialHingeAxis?: DragonPoint;
}

export interface DragonSurfaceCertification {
  readonly triangleCount: number;
  readonly min5DNorm: number;
  readonly max5DNorm: number;
  readonly violationCount: number;
  readonly degenerateCount: number;
}

export interface DragonSolidGeometry {
  readonly parts: readonly DragonSurfacePart[];
  readonly innerRadius: number;
  readonly outerRadius: number;
  readonly parameters: DragonParameters;
  readonly certification: DragonSurfaceCertification;
}

type V = DragonPoint;
type Basis = readonly [V, V, V];
type PointFunction = (t: number) => V;
interface DraftPart {
  id: string;
  material: DragonSurfaceMaterial;
  positions: number[];
  indices: number[];
  radialHingeAxis?: V;
}

const TAU = 2 * Math.PI;
const NUMERICAL_BOUND_TOLERANCE = 2e-7;
const DEFAULT_SLICE = sliceGeometry(DRAGON_SHELL, 0.3, -0.2);
const IDENTITY: Basis = [
  [1, 0, 0],
  [0, 1, 0],
  [0, 0, 1],
];
const add = (a: V, b: V): V => [a[0] + b[0], a[1] + b[1], a[2] + b[2]];
const sub = (a: V, b: V): V => [a[0] - b[0], a[1] - b[1], a[2] - b[2]];
const mul = (a: V, s: number): V => [a[0] * s, a[1] * s, a[2] * s];
const dot = (a: V, b: V): number => a[0] * b[0] + a[1] * b[1] + a[2] * b[2];
const cross = (a: V, b: V): V => [
  a[1] * b[2] - a[2] * b[1],
  a[2] * b[0] - a[0] * b[2],
  a[0] * b[1] - a[1] * b[0],
];
const norm = (p: V): number => Math.hypot(...p);
const unit = (p: V): V => {
  const length = norm(p);
  if (length < 1e-12) throw new Error("A dragon surface frame has no direction.");
  return mul(p, 1 / length);
};
const clamp = (x: number, a: number, b: number): number => Math.max(a, Math.min(b, x));
const mix = (a: V, b: V, t: number): V => add(mul(a, 1 - t), mul(b, t));

function vertex(part: DraftPart, p: V): number {
  const index = part.positions.length / 3;
  part.positions.push(...p);
  return index;
}

function readPoint(positions: ArrayLike<number>, index: number): V {
  return [positions[index * 3], positions[index * 3 + 1], positions[index * 3 + 2]];
}

function face(part: DraftPart, a: number, b: number, c: number): void {
  const ab = sub(readPoint(part.positions, b), readPoint(part.positions, a));
  const ac = sub(readPoint(part.positions, c), readPoint(part.positions, a));
  if (dot(cross(ab, ac), cross(ab, ac)) > 1e-24) part.indices.push(a, b, c);
}

function bezier(control: readonly [V, V, V, V]): PointFunction {
  return (t) => {
    const s = 1 - t;
    return add(
      add(mul(control[0], s ** 3), mul(control[1], 3 * s * s * t)),
      add(mul(control[2], 3 * s * t * t), mul(control[3], t ** 3)),
    );
  };
}

/** Rotation-minimizing transport avoids Frenet-frame flips at straight or inflection regions. */
function transportedFrames(points: readonly V[]): readonly { normal: V; binormal: V }[] {
  const tangents = points.map((_, i) =>
    unit(sub(points[Math.min(points.length - 1, i + 1)], points[Math.max(0, i - 1)])),
  );
  const first = tangents[0];
  let initial = sub(points[0], mul(first, dot(points[0], first)));
  if (norm(initial) < 1e-8) {
    const axis: V = Math.abs(first[0]) < 0.8 ? [1, 0, 0] : [0, 1, 0];
    initial = sub(axis, mul(first, dot(axis, first)));
  }
  let normal = unit(initial);
  return tangents.map((tangent, i) => {
    if (i > 0) {
      const previous = tangents[i - 1];
      const axis = cross(previous, tangent);
      const cosine = clamp(dot(previous, tangent), -1, 1);
      if (cosine > -1 + 1e-8) {
        normal = add(
          normal,
          add(cross(axis, normal), mul(cross(axis, cross(axis, normal)), 1 / (1 + cosine))),
        );
      }
      normal = unit(sub(normal, mul(tangent, dot(normal, tangent))));
    }
    return { normal, binormal: unit(cross(tangent, normal)) };
  });
}

function tube(
  part: DraftPart,
  path: PointFunction,
  radius: (t: number) => number,
  segments: number,
  radial: number,
  ellipse = 1,
): void {
  const points = Array.from({ length: segments + 1 }, (_, i) => path(i / segments));
  const frames = transportedFrames(points);
  const start = part.positions.length / 3;
  for (let i = 0; i <= segments; i += 1) {
    const thickness = radius(i / segments);
    for (let j = 0; j < radial; j += 1) {
      const angle = (j / radial) * TAU;
      vertex(
        part,
        add(
          points[i],
          add(
            mul(frames[i].normal, thickness * Math.cos(angle)),
            mul(frames[i].binormal, thickness * ellipse * Math.sin(angle)),
          ),
        ),
      );
    }
  }
  for (let i = 0; i < segments; i += 1)
    for (let j = 0; j < radial; j += 1) {
      const a = start + i * radial + j,
        b = a + radial;
      const d = start + i * radial + ((j + 1) % radial),
        c = d + radial;
      face(part, a, c, b);
      face(part, a, d, c);
    }
  const first = vertex(part, points[0]),
    last = vertex(part, points[segments]);
  for (let j = 0; j < radial; j += 1) {
    face(part, first, start + ((j + 1) % radial), start + j);
    face(part, last, start + segments * radial + j, start + segments * radial + ((j + 1) % radial));
  }
}

function rotatedZ(angle: number): Basis {
  return [
    [Math.cos(angle), Math.sin(angle), 0],
    [-Math.sin(angle), Math.cos(angle), 0],
    [0, 0, 1],
  ];
}

function ellipsoid(
  part: DraftPart,
  center: V,
  radii: V,
  longitude: number,
  latitude: number,
  basis = IDENTITY,
): void {
  const start = part.positions.length / 3;
  for (let i = 0; i <= latitude; i += 1)
    for (let j = 0; j < longitude; j += 1) {
      const polar = (i / latitude) * Math.PI,
        azimuth = (j / longitude) * TAU;
      vertex(
        part,
        add(
          center,
          add(
            mul(basis[0], radii[0] * Math.sin(polar) * Math.cos(azimuth)),
            add(
              mul(basis[1], radii[1] * Math.cos(polar)),
              mul(basis[2], radii[2] * Math.sin(polar) * Math.sin(azimuth)),
            ),
          ),
        ),
      );
    }
  for (let i = 0; i < latitude; i += 1)
    for (let j = 0; j < longitude; j += 1) {
      const a = start + i * longitude + j,
        b = a + longitude;
      const d = start + i * longitude + ((j + 1) % longitude),
        c = d + longitude;
      face(part, a, c, b);
      face(part, a, d, c);
    }
}

function wingPanel(
  part: DraftPart,
  left: PointFunction,
  right: PointFunction,
  spans: number,
  widths: number,
): void {
  const grids: number[][][] = [];
  for (const side of [-1, 1]) {
    const rows: number[][] = [];
    for (let i = 0; i <= spans; i += 1) {
      const row: number[] = [];
      for (let j = 0; j <= widths; j += 1) {
        if (i === 0 && j > 0) {
          row.push(row[0]);
          continue;
        }
        const v = j / widths;
        const u = (i / spans) * (1 - 0.17 * Math.sin(Math.PI * v));
        const p = mix(left(u), right(u), v);
        row.push(
          vertex(
            part,
            add(p, [0, 0, -0.12 * Math.sin(Math.PI * u) * Math.sin(Math.PI * v) + side * 0.008]),
          ),
        );
      }
      rows.push(row);
    }
    grids.push(rows);
  }
  for (let side = 0; side < 2; side += 1)
    for (let i = 0; i < spans; i += 1)
      for (let j = 0; j < widths; j += 1) {
        const [a, b, c, d] = [
          grids[side][i][j],
          grids[side][i + 1][j],
          grids[side][i + 1][j + 1],
          grids[side][i][j + 1],
        ];
        if (side === 0) {
          face(part, a, b, c);
          face(part, a, c, d);
        } else {
          face(part, a, c, b);
          face(part, a, d, c);
        }
      }
  const boundary = [
    ...Array.from({ length: spans + 1 }, (_, i) => [i, 0]),
    ...Array.from({ length: widths }, (_, j) => [spans, j + 1]),
    ...Array.from({ length: spans }, (_, i) => [spans - i - 1, widths]),
  ];
  for (let k = 0; k < boundary.length; k += 1) {
    const [i, j] = boundary[k],
      [ni, nj] = boundary[(k + 1) % boundary.length];
    const [a, b, c, d] = [grids[0][i][j], grids[0][ni][nj], grids[1][ni][nj], grids[1][i][j]];
    face(part, a, c, b);
    face(part, a, d, c);
  }
}

function createAnatomy(quality: DragonSolidQuality): readonly DraftPart[] {
  const drafts: DraftPart[] = [];
  const detail = (n: number, minimum = 6) =>
    Math.max(minimum, Math.round(n * (quality === "mobile" ? 0.65 : 1)));
  const part = (id: string, material: DragonSurfaceMaterial, radialHingeAxis?: V): DraftPart => {
    const result: DraftPart = { id, material, positions: [], indices: [], radialHingeAxis };
    drafts.push(result);
    return result;
  };
  const scales = part("body-and-limbs", "scales");
  const belly = part("armored-belly", "belly");
  const head = part("head-muzzle-jaw", "scales");
  const horns = part("horns-and-dorsal-crest", "horn");
  const eyes = part("eyes", "eye");
  const pupils = part("eye-slits", "scales");
  const nostrils = part("nostrils", "scales");
  const claws = part("hooked-talons", "horn");
  const body: PointFunction = (t) => {
    const angle = ((-35 - 245 * t) * Math.PI) / 180;
    const radius = 1.57 + 0.055 * Math.cos(4 * angle) + 0.035 * t;
    return [radius * Math.cos(angle), radius * Math.sin(angle), 0.12 + 0.36 * Math.sin(TAU * t)];
  };
  const bodyRadius = (t: number) => 0.027 + 0.28 * Math.sin(Math.PI * t) ** 0.8 + 0.105 * t;
  tube(scales, body, bodyRadius, detail(180), detail(28), 0.85);
  const bodyPoints = Array.from({ length: detail(180) + 1 }, (_, i) => body(i / detail(180)));
  const frames = transportedFrames(bodyPoints);
  for (let plate = 0; plate < 24; plate += 1) {
    const rows: number[][] = [];
    for (let i = 0; i <= 4; i += 1) {
      const t = 0.12 + plate * 0.034 + (i / 4) * 0.028;
      const f = t * (frames.length - 1),
        low = Math.floor(f),
        fraction = f - low;
      const normal = unit(mix(frames[low].normal, frames[low + 1].normal, fraction));
      const binormal = unit(mix(frames[low].binormal, frames[low + 1].binormal, fraction));
      const row: number[] = [];
      for (let j = 0; j <= 6; j += 1) {
        const phi = 2.04 + (j / 6) * 0.66;
        const relief = 1.025 + 0.016 * Math.sin((Math.PI * i) / 4) * Math.sin((Math.PI * j) / 6);
        row.push(
          vertex(
            belly,
            add(
              body(t),
              add(
                mul(normal, bodyRadius(t) * relief * Math.cos(phi)),
                mul(binormal, bodyRadius(t) * 0.85 * relief * Math.sin(phi)),
              ),
            ),
          ),
        );
      }
      rows.push(row);
    }
    for (let i = 0; i < 4; i += 1)
      for (let j = 0; j < 6; j += 1) {
        face(belly, rows[i][j], rows[i + 1][j + 1], rows[i + 1][j]);
        face(belly, rows[i][j], rows[i][j + 1], rows[i + 1][j + 1]);
      }
  }
  for (let i = 0; i < 20; i += 1) {
    const t = 0.22 + i * 0.032,
      center = body(t),
      direction = unit(center),
      radius = bodyRadius(t);
    const base = add(center, mul(direction, radius * 0.91));
    tube(
      horns,
      bezier([
        base,
        add(base, mul(direction, 0.09)),
        add(base, add(mul(direction, 0.18), [0, 0.02, -0.03])),
        add(base, add(mul(direction, 0.23), [0, 0.035, -0.045])),
      ]),
      (u) => 0.044 * (1 - u) + 0.002,
      detail(8),
      detail(8),
    );
  }
  ellipsoid(head, [0.28, 1.51, 0.16], [0.235, 0.23, 0.19], detail(36), detail(24), rotatedZ(-0.3));
  tube(
    head,
    bezier([
      [0.34, 1.46, 0.23],
      [0.55, 1.43, 0.29],
      [0.85, 1.28, 0.32],
      [0.99, 1.205, 0.3],
    ]),
    (t) => 0.17 - 0.078 * t,
    detail(28),
    8,
    1.04,
  );
  ellipsoid(head, [0.65, 1.105, 0.29], [0.3, 0.061, 0.11], detail(32), detail(18), rotatedZ(-0.23));
  ellipsoid(head, [0.34, 1.285, 0.15], [0.12, 0.17, 0.14], detail(26), detail(18), rotatedZ(-0.25));
  ellipsoid(head, [0.49, 1.635, 0.34], [0.18, 0.055, 0.1], detail(24), detail(12), rotatedZ(-0.28));
  ellipsoid(
    head,
    [0.46, 1.615, -0.015],
    [0.17, 0.055, 0.08],
    detail(24),
    detail(12),
    rotatedZ(-0.28),
  );
  ellipsoid(
    eyes,
    [0.515, 1.578, 0.428],
    [0.066, 0.018, 0.027],
    detail(24),
    detail(14),
    rotatedZ(-0.28),
  );
  ellipsoid(
    eyes,
    [0.51, 1.58, -0.064],
    [0.057, 0.017, 0.024],
    detail(24),
    detail(14),
    rotatedZ(-0.28),
  );
  ellipsoid(
    pupils,
    [0.528, 1.581, 0.451],
    [0.01, 0.016, 0.006],
    detail(16),
    detail(12),
    rotatedZ(-0.2),
  );
  ellipsoid(
    nostrils,
    [0.91, 1.278, 0.405],
    [0.044, 0.025, 0.014],
    detail(20),
    detail(12),
    rotatedZ(-0.42),
  );
  ellipsoid(
    nostrils,
    [0.92, 1.282, 0.185],
    [0.039, 0.023, 0.013],
    detail(20),
    detail(12),
    rotatedZ(-0.42),
  );
  for (let cheek = 0; cheek < 3; cheek += 1) {
    const p: V = [0.2 - cheek * 0.045, 1.48 - cheek * 0.075, 0.33];
    tube(
      horns,
      bezier([
        p,
        add(p, [-0.1, 0.035, 0.025]),
        add(p, [-0.23, 0.1, 0.02]),
        add(p, [-0.28, 0.15, -0.01]),
      ]),
      (t) => 0.04 * (1 - t) + 0.002,
      detail(14),
      detail(8),
    );
  }
  ellipsoid(
    pupils,
    [0.52, 1.582, -0.085],
    [0.009, 0.015, 0.005],
    detail(16),
    detail(12),
    rotatedZ(-0.2),
  );
  for (const control of [
    [
      [0.19, 1.69, 0.27],
      [0.0, 1.95, 0.25],
      [0.06, 2.17, 0.1],
      [0.3, 2.19, 0.02],
    ],
    [
      [0.42, 1.7, -0.03],
      [0.47, 1.93, -0.1],
      [0.7, 2.12, -0.28],
      [0.87, 2.09, -0.32],
    ],
  ] as const)
    tube(horns, bezier(control), (t) => 0.068 * (1 - t) ** 0.8 + 0.002, detail(48), detail(12));
  for (let i = 0; i < 4; i += 1) {
    const x = 0.6 + i * 0.105,
      y = 1.247 - (x - 0.6) * 0.4;
    tube(
      claws,
      bezier([
        [x, y, 0.4],
        [x + 0.01, y - 0.025, 0.41],
        [x + 0.005, y - 0.067, 0.42],
        [x - 0.015, y - 0.085, 0.41],
      ]),
      (t) => 0.019 * (1 - t) + 0.001,
      detail(6),
      detail(6),
    );
  }
  const frontArm = bezier([
    [-1.3, 0.43, 0.34],
    [-1.24, -0.06, 0.74],
    [-0.95, -0.89, 0.71],
    [-0.25, -0.8, 0.53],
  ]);
  tube(scales, frontArm, (t) => 0.15 - 0.035 * t, detail(72), detail(18), 0.88);
  const palmNormal: V = [0, -0.85, Math.sqrt(1 - 0.85 ** 2)];
  const palmBasis: Basis = [[1, 0, 0], palmNormal, cross([1, 0, 0], palmNormal)];
  ellipsoid(
    scales,
    mul(palmNormal, DEFAULT_SLICE.innerRadius + 0.148),
    [0.36, 0.14, 0.18],
    detail(36),
    detail(22),
    palmBasis,
  );
  tube(
    scales,
    bezier([
      [-1.32, 0.6, -0.21],
      [-1.04, 0.14, -0.55],
      [-0.78, -0.55, -0.65],
      [-0.4, -0.68, -0.56],
    ]),
    (t) => 0.11 - 0.025 * t,
    detail(64),
    detail(14),
  );
  ellipsoid(
    scales,
    [-0.37, -0.66, -0.57],
    [0.2, 0.11, 0.11],
    detail(26),
    detail(16),
    rotatedZ(-0.25),
  );
  const fingerControls: readonly (readonly [V, V, V, V])[] = [
    [
      [-0.25, -0.7, 0.65],
      [-0.43, -0.54, 0.74],
      [-0.49, -0.35, 0.73],
      [-0.52, -0.27, 0.68],
    ],
    [
      [-0.11, -0.73, 0.68],
      [-0.2, -0.55, 0.79],
      [-0.27, -0.36, 0.82],
      [-0.3, -0.25, 0.76],
    ],
    [
      [0.1, -0.72, 0.68],
      [0.24, -0.58, 0.78],
      [0.34, -0.43, 0.79],
      [0.38, -0.33, 0.7],
    ],
    [
      [0.26, -0.7, 0.62],
      [0.46, -0.58, 0.68],
      [0.55, -0.41, 0.65],
      [0.57, -0.32, 0.58],
    ],
  ];
  const nailControls: readonly (readonly [V, V, V, V])[] = [
    [
      [-0.52, -0.27, 0.68],
      [-0.55, -0.16, 0.65],
      [-0.55, -0.13, 0.6],
      [-0.53, -0.18, 0.575],
    ],
    [
      [-0.3, -0.25, 0.76],
      [-0.33, -0.14, 0.76],
      [-0.35, -0.13, 0.7],
      [-0.34, -0.18, 0.69],
    ],
    [
      [0.38, -0.33, 0.7],
      [0.43, -0.22, 0.69],
      [0.44, -0.2, 0.63],
      [0.42, -0.23, 0.61],
    ],
    [
      [0.57, -0.32, 0.58],
      [0.62, -0.2, 0.56],
      [0.63, -0.18, 0.5],
      [0.6, -0.21, 0.47],
    ],
  ];
  for (let i = 0; i < fingerControls.length; i += 1) {
    const finger = bezier(fingerControls[i]);
    tube(
      scales,
      finger,
      (t) => 0.062 - 0.023 * t + 0.01 * Math.sin(Math.PI * t) ** 6,
      detail(30),
      detail(12),
    );
    ellipsoid(
      scales,
      finger(0.56),
      [0.07, 0.068, 0.064],
      detail(16),
      detail(12),
      rotatedZ(i < 2 ? 0.5 : -0.5),
    );
    tube(claws, bezier(nailControls[i]), (t) => 0.045 * (1 - t) + 0.0015, detail(22), detail(10));
  }
  tube(
    scales,
    bezier([
      [-0.29, -0.68, 0.56],
      [-0.57, -0.55, 0.66],
      [-0.72, -0.29, 0.6],
      [-0.66, -0.17, 0.52],
    ]),
    (t) => 0.078 - 0.03 * t,
    detail(32),
    detail(12),
  );
  tube(
    claws,
    bezier([
      [-0.66, -0.17, 0.52],
      [-0.63, -0.1, 0.51],
      [-0.58, -0.08, 0.5],
      [-0.56, -0.11, 0.5],
    ]),
    (t) => 0.05 * (1 - t) + 0.0015,
    detail(22),
    detail(10),
  );
  tube(
    scales,
    bezier([
      [-1.34, -0.78, 0.25],
      [-1.43, -1.13, 0.48],
      [-1.04, -1.53, 0.53],
      [-0.58, -1.41, 0.49],
    ]),
    (t) => 0.19 - 0.09 * t,
    detail(64),
    detail(16),
    0.85,
  );
  tube(
    scales,
    bezier([
      [-0.98, -1.23, -0.15],
      [-0.7, -1.48, -0.32],
      [-0.37, -1.51, -0.28],
      [-0.15, -1.38, -0.13],
    ]),
    (t) => 0.12 - 0.045 * t,
    detail(48),
    detail(12),
  );
  for (let i = 0; i < 4; i += 1) {
    const x = -0.59 + i * 0.09;
    tube(
      claws,
      bezier([
        [x, -1.42, 0.49],
        [x + 0.12, -1.49, 0.58],
        [x + 0.21, -1.53, 0.61],
        [x + 0.24, -1.48, 0.59],
      ]),
      (t) => 0.046 * (1 - t) + 0.002,
      detail(20),
      detail(10),
    );
  }
  const wingSpecs: readonly { id: string; root: V; tips: readonly V[] }[] = [
    {
      id: "wing-left",
      root: [-1.06, 1.18, -0.24],
      tips: [
        [-2.1, 0.72, -0.28],
        [-1.91, 1.25, -0.46],
        [-1.25, 1.87, -0.52],
        [-0.67, 2.1, -0.48],
      ],
    },
    {
      id: "wing-right",
      root: [-0.58, 1.35, -0.3],
      tips: [
        [0.2, 2.14, -0.55],
        [1.16, 1.88, -0.4],
        [1.91, 1.1, -0.3],
        [2.17, 0.35, -0.2],
      ],
    },
  ];
  for (const wing of wingSpecs) {
    const axis = unit(wing.root),
      membrane = part(wing.id, "membrane", axis),
      bones = part(wing.id + "-spars", "horn", axis);
    const ribs = wing.tips.map((tip) =>
      bezier([wing.root, mix(wing.root, tip, 0.35), add(mul(tip, 0.93), [0, 0.035, -0.025]), tip]),
    );
    for (let i = 0; i < ribs.length; i += 1)
      tube(bones, ribs[i], (t) => 0.033 * (1 - t) + 0.009, detail(38), detail(10));
    for (let i = 0; i < ribs.length - 1; i += 1)
      wingPanel(membrane, ribs[i], ribs[i + 1], detail(24), detail(12));
  }
  return drafts;
}

/** Minimum over the closed triangle, including its face interior rather than only its edges. */
function triangleBounds(
  a: V,
  b: V,
  c: V,
): { minimum: number; maximum: number; degenerate: boolean } {
  const segmentMinimum = (p: V, q: V): number => {
    const d = sub(q, p),
      squared = dot(d, d),
      t = squared === 0 ? 0 : clamp(-dot(p, d) / squared, 0, 1);
    return dot(add(p, mul(d, t)), add(p, mul(d, t)));
  };
  let minimumSquared = Math.min(segmentMinimum(a, b), segmentMinimum(b, c), segmentMinimum(c, a));
  const ab = sub(b, a),
    ac = sub(c, a),
    normal = cross(ab, ac),
    areaSquared = dot(normal, normal);
  const degenerate = areaSquared <= 1e-24;
  if (!degenerate) {
    const projection = mul(normal, dot(normal, a) / areaSquared),
      ap = sub(projection, a);
    const aa = dot(ab, ab),
      bb = dot(ac, ac),
      abac = dot(ab, ac);
    const u = (bb * dot(ap, ab) - abac * dot(ap, ac)) / areaSquared;
    const v = (aa * dot(ap, ac) - abac * dot(ap, ab)) / areaSquared;
    if (u >= -1e-10 && v >= -1e-10 && u + v <= 1 + 1e-10)
      minimumSquared = Math.min(minimumSquared, dot(projection, projection));
  }
  return {
    minimum: Math.sqrt(Math.max(0, minimumSquared)),
    maximum: Math.max(norm(a), norm(b), norm(c)),
    degenerate,
  };
}

export function certifyDragonSurfaceParts(
  parts: readonly DragonSurfacePart[],
  parameters: DragonParameters,
): DragonSurfaceCertification {
  dragonHarmonic([0, 0, 0], parameters);
  let triangleCount = 0,
    min5DNorm = Infinity,
    max5DNorm = 0,
    violationCount = 0,
    degenerateCount = 0;
  for (const part of parts) {
    if (
      part.positions.length % 3 !== 0 ||
      part.indices.length % 3 !== 0 ||
      part.normals.length !== part.positions.length
    )
      throw new RangeError("Dragon surface buffers have inconsistent dimensions.");
    if (!part.positions.every(Number.isFinite) || !part.normals.every(Number.isFinite))
      throw new RangeError("Dragon surface buffers must be finite.");
    for (let i = 0; i < part.indices.length; i += 3) {
      const indices = [part.indices[i], part.indices[i + 1], part.indices[i + 2]];
      if (indices.some((index) => index >= part.positions.length / 3))
        throw new RangeError("Dragon triangle index is outside its position buffer.");
      const bounds = triangleBounds(
        readPoint(part.positions, indices[0]),
        readPoint(part.positions, indices[1]),
        readPoint(part.positions, indices[2]),
      );
      const low = Math.hypot(bounds.minimum, parameters.hidden4, parameters.hidden5);
      const high = Math.hypot(bounds.maximum, parameters.hidden4, parameters.hidden5);
      min5DNorm = Math.min(min5DNorm, low);
      max5DNorm = Math.max(max5DNorm, high);
      triangleCount += 1;
      if (bounds.degenerate) degenerateCount += 1;
      if (
        low < DRAGON_SHELL.innerRadius - NUMERICAL_BOUND_TOLERANCE ||
        high > DRAGON_SHELL.outerRadius + NUMERICAL_BOUND_TOLERANCE
      )
        violationCount += 1;
    }
  }
  if (triangleCount === 0) throw new RangeError("A dragon surface must contain triangles.");
  return Object.freeze({ triangleCount, min5DNorm, max5DNorm, violationCount, degenerateCount });
}

function packPart(draft: DraftPart, inner: number, outer: number): DragonSurfacePart {
  const positions = new Float32Array(draft.positions.length);
  const isDefault = inner === DEFAULT_SLICE.innerRadius && outer === DEFAULT_SLICE.outerRadius;
  for (let i = 0; i < draft.positions.length; i += 3) {
    const p: V = [draft.positions[i], draft.positions[i + 1], draft.positions[i + 2]],
      r = norm(p);
    const target =
      inner +
      ((r - DEFAULT_SLICE.innerRadius) * (outer - inner)) /
        (DEFAULT_SLICE.outerRadius - DEFAULT_SLICE.innerRadius);
    positions.set(isDefault ? p : mul(p, target / r), i);
  }
  const indices = new Uint32Array(draft.indices),
    normals = new Float32Array(positions.length);
  for (let i = 0; i < indices.length; i += 3) {
    const [a, b, c] = [indices[i], indices[i + 1], indices[i + 2]];
    const normal = cross(
      sub(readPoint(positions, b), readPoint(positions, a)),
      sub(readPoint(positions, c), readPoint(positions, a)),
    );
    for (const index of [a, b, c])
      for (let axis = 0; axis < 3; axis += 1) normals[index * 3 + axis] += normal[axis];
  }
  for (let i = 0; i < normals.length; i += 3) {
    const value: V = [normals[i], normals[i + 1], normals[i + 2]];
    const normal = norm(value) > 1e-20 ? unit(value) : unit(readPoint(positions, i / 3));
    normals.set(normal, i);
  }
  return Object.freeze({
    id: draft.id,
    material: draft.material,
    positions,
    normals,
    indices,
    radialHingeAxis: draft.radialHingeAxis,
  });
}

const drafts = new Map<DragonSolidQuality, readonly DraftPart[]>();
const cache = new Map<string, Omit<DragonSolidGeometry, "parameters">>();

/** Authored anatomy, constrained by the source shell; the equations do not uniquely imply a dragon. */
export function buildDragonSolidGeometry(
  input: DragonParameters,
  quality: DragonSolidQuality = "standard",
): DragonSolidGeometry {
  dragonHarmonic([0, 0, 0], input);
  if (quality !== "standard" && quality !== "mobile")
    throw new RangeError("Unknown dragon surface quality.");
  const parameters = Object.freeze({ ...input }),
    key = `${parameters.hidden4}:${parameters.hidden5}:${quality}`;
  let result = cache.get(key);
  if (!result) {
    const slice = sliceGeometry(DRAGON_SHELL, parameters.hidden4, parameters.hidden5);
    let anatomy = drafts.get(quality);
    if (!anatomy) {
      anatomy = createAnatomy(quality);
      drafts.set(quality, anatomy);
    }
    const parts = Object.freeze(
      anatomy.map((part) => packPart(part, slice.innerRadius, slice.outerRadius)),
    );
    const certification = certifyDragonSurfaceParts(parts, parameters);
    if (certification.violationCount || certification.degenerateCount)
      throw new Error(
        `Dragon surfaces breach the shell or contain degenerate faces: ${JSON.stringify(certification)}`,
      );
    result = Object.freeze({
      parts,
      innerRadius: slice.innerRadius,
      outerRadius: slice.outerRadius,
      certification,
    });
    cache.set(key, result);
    if (cache.size > 8) cache.delete(cache.keys().next().value!);
  }
  return Object.freeze({ ...result, parameters });
}

// Preserve an obvious zero-argument example for consumers without inventing a second parameter set.
export const DEFAULT_DRAGON_SOLID_PARAMETERS = DEFAULT_DRAGON_PARAMETERS;
