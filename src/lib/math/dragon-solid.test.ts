import assert from "node:assert/strict";
import { describe, it } from "node:test";
import { DEFAULT_DRAGON_PARAMETERS, dragonHarmonic, type DragonPoint } from "./dragon.ts";
import {
  buildDragonSolidGeometry,
  certifyDragonSurfaceParts,
  certifyDragonSurfaceFibers,
  type DragonSolidGeometry,
  type DragonSurfacePart,
} from "./dragon-solid.ts";

type V = DragonPoint;
const add = (a: V, b: V): V => [a[0] + b[0], a[1] + b[1], a[2] + b[2]];
const sub = (a: V, b: V): V => [a[0] - b[0], a[1] - b[1], a[2] - b[2]];
const mul = (a: V, s: number): V => [a[0] * s, a[1] * s, a[2] * s];
const dot = (a: V, b: V): number => a[0] * b[0] + a[1] * b[1] + a[2] * b[2];
const cross = (a: V, b: V): V => [
  a[1] * b[2] - a[2] * b[1],
  a[2] * b[0] - a[0] * b[2],
  a[0] * b[1] - a[1] * b[0],
];
const point = (array: Float32Array, index: number): V => [
  array[index * 3],
  array[index * 3 + 1],
  array[index * 3 + 2],
];

function close(actual: number, expected: number, tolerance = 1e-9): void {
  assert.ok(Math.abs(actual - expected) <= tolerance, `${actual} differs from ${expected}`);
}

/** Independent region classification, rather than the production plane-projection method. */
function nearestTrianglePoint(a: V, b: V, c: V): V {
  const ab = sub(b, a),
    ac = sub(c, a),
    ap = mul(a, -1);
  const d1 = dot(ab, ap),
    d2 = dot(ac, ap);
  if (d1 <= 0 && d2 <= 0) return a;
  const bp = mul(b, -1),
    d3 = dot(ab, bp),
    d4 = dot(ac, bp);
  if (d3 >= 0 && d4 <= d3) return b;
  const vc = d1 * d4 - d3 * d2;
  if (vc <= 0 && d1 >= 0 && d3 <= 0) return add(a, mul(ab, d1 / (d1 - d3)));
  const cp = mul(c, -1),
    d5 = dot(ab, cp),
    d6 = dot(ac, cp);
  if (d6 >= 0 && d5 <= d6) return c;
  const vb = d5 * d2 - d1 * d6;
  if (vb <= 0 && d2 >= 0 && d6 <= 0) return add(a, mul(ac, d2 / (d2 - d6)));
  const va = d3 * d6 - d5 * d4;
  if (va <= 0 && d4 - d3 >= 0 && d5 - d6 >= 0)
    return add(b, mul(sub(c, b), (d4 - d3) / (d4 - d3 + d5 - d6)));
  const denominator = 1 / (va + vb + vc);
  return add(a, add(mul(ab, vb * denominator), mul(ac, vc * denominator)));
}

function inspectAllFacets(geometry: DragonSolidGeometry): void {
  let minimum = Infinity,
    maximum = 0,
    count = 0;
  for (const part of geometry.parts)
    for (let i = 0; i < part.indices.length; i += 3) {
      const a = point(part.positions, part.indices[i]),
        b = point(part.positions, part.indices[i + 1]),
        c = point(part.positions, part.indices[i + 2]);
      const near = nearestTrianglePoint(a, b, c);
      const low = Math.hypot(...near, geometry.parameters.hidden4, geometry.parameters.hidden5);
      const high = Math.max(
        ...[a, b, c].map((p) =>
          Math.hypot(...p, geometry.parameters.hidden4, geometry.parameters.hidden5),
        ),
      );
      assert.ok(low >= 0.8 - 1e-7, `${part.id} triangle ${i / 3} enters Earth: ${low}`);
      assert.ok(high <= 2.4 + 1e-7, `${part.id} triangle ${i / 3} leaves the shell: ${high}`);
      minimum = Math.min(minimum, low);
      maximum = Math.max(maximum, high);
      count += 1;
    }
  assert.equal(count, geometry.certification.triangleCount);
  close(minimum, geometry.certification.min5DNorm);
  close(maximum, geometry.certification.max5DNorm);
  assert.equal(geometry.certification.violationCount, 0);
  assert.equal(geometry.certification.degenerateCount, 0);
  inspectAllFibers(geometry);
}

/** Inspect actual rendered chords directly in five dimensions, including each interior minimum. */
function inspectAllFibers(geometry: DragonSolidGeometry): void {
  let minimum = Infinity,
    maximum = 0,
    count = 0;
  for (const fiber of geometry.fibers)
    for (let i = 1; i < fiber.positions.length / 3; i += 1) {
      const pa = point(fiber.positions, i - 1),
        pb = point(fiber.positions, i);
      const a = [pa[0], -pa[2], pa[1], geometry.parameters.hidden4, geometry.parameters.hidden5];
      const b = [pb[0], -pb[2], pb[1], geometry.parameters.hidden4, geometry.parameters.hidden5];
      const d = b.map((x, k) => x - a[k]),
        dd = d.reduce((sum, x) => sum + x * x, 0);
      assert.ok(dd > 1e-20, `${fiber.id} contains a collapsed flow segment`);
      const t = Math.max(0, Math.min(1, -a.reduce((sum, x, k) => sum + x * d[k], 0) / dd));
      const low = Math.hypot(...a.map((x, k) => x + t * d[k])),
        high = Math.max(Math.hypot(...a), Math.hypot(...b));
      assert.ok(low >= 0.8 - 1e-7, `${fiber.id} chord ${i - 1} enters Earth: ${low}`);
      assert.ok(high <= 2.4 + 1e-7, `${fiber.id} chord ${i - 1} leaves the shell: ${high}`);
      minimum = Math.min(minimum, low);
      maximum = Math.max(maximum, high);
      count += 1;
    }
  assert.equal(count, geometry.certification.fiberSegmentCount);
  close(minimum, geometry.certification.fiberMin5DNorm);
  close(maximum, geometry.certification.fiberMax5DNorm);
  assert.equal(geometry.certification.fiberViolationCount, 0);
}

function trianglePart(vertices: readonly V[]): DragonSurfacePart {
  return {
    id: "adversarial-triangle",
    material: "scales",
    positions: new Float32Array(vertices.flat()),
    normals: new Float32Array(vertices.flatMap(() => [0, 0, 1])),
    indices: new Uint32Array([0, 1, 2]),
  };
}

describe("sculptural dragon surfaces in the source 5D shell", () => {
  it("contains dimensional anatomy with a bounded triangle budget and Float32 render buffers", () => {
    const geometry = buildDragonSolidGeometry(DEFAULT_DRAGON_PARAMETERS);
    const ids = new Set(geometry.parts.map((p) => p.id));
    for (const name of [
      "body-and-limbs",
      "armored-belly",
      "head-muzzle-jaw",
      "horns-and-dorsal-crest",
      "eyes",
      "nostrils",
      "hooked-talons",
      "wing-left",
      "wing-right",
    ])
      assert.ok(ids.has(name), name);
    assert.ok(geometry.certification.triangleCount >= 30_000);
    assert.ok(geometry.certification.triangleCount <= 60_000);
    for (const part of geometry.parts) {
      assert.ok(part.positions instanceof Float32Array);
      assert.ok(part.normals instanceof Float32Array);
      assert.ok(part.indices instanceof Uint32Array);
      assert.equal(part.normals.length, part.positions.length);
      assert.ok(Object.isFrozen(part));
      const depths = Array.from(
        { length: part.positions.length / 3 },
        (_, i) => part.positions[i * 3 + 2],
      );
      if (part.id === "body-and-limbs") assert.ok(Math.max(...depths) - Math.min(...depths) > 1);
    }
    close(geometry.innerRadius, Math.sqrt(0.8 ** 2 - 0.3 ** 2 - 0.2 ** 2));
    close(geometry.outerRadius, Math.sqrt(2.4 ** 2 - 0.3 ** 2 - 0.2 ** 2));
    inspectAllFacets(geometry);
  });

  it("checks every final triangle at the hidden-coordinate corners and interior", () => {
    for (const hidden4 of [-0.5, 0, 0.5])
      for (const hidden5 of [-0.5, 0, 0.5]) {
        const geometry = buildDragonSolidGeometry({
          ...DEFAULT_DRAGON_PARAMETERS,
          hidden4,
          hidden5,
        });
        close(geometry.innerRadius, Math.sqrt(0.8 ** 2 - hidden4 ** 2 - hidden5 ** 2));
        close(geometry.outerRadius, Math.sqrt(2.4 ** 2 - hidden4 ** 2 - hidden5 ** 2));
        inspectAllFacets(geometry);
      }
  });

  it("also certifies the separately tessellated mobile surfaces", () => {
    const normal = buildDragonSolidGeometry(DEFAULT_DRAGON_PARAMETERS);
    for (const hidden4 of [0, 0.3, 0.5]) {
      const mobile = buildDragonSolidGeometry(
        { ...DEFAULT_DRAGON_PARAMETERS, hidden4, hidden5: -0.5 },
        "mobile",
      );
      assert.ok(mobile.certification.triangleCount < normal.certification.triangleCount * 0.6);
      assert.equal(mobile.parts.length, normal.parts.length);
      assert.ok(
        mobile.certification.fiberSegmentCount < normal.certification.fiberSegmentCount * 0.6,
      );
      inspectAllFacets(mobile);
    }
  });

  it("weaves coherent body, wing, headdress and grip filaments within the segment budget", () => {
    const geometry = buildDragonSolidGeometry(DEFAULT_DRAGON_PARAMETERS);
    assert.ok(geometry.certification.fiberSegmentCount >= 50_000);
    assert.ok(geometry.certification.fiberSegmentCount <= 100_000);
    assert.equal(new Set(geometry.fibers.map((fiber) => fiber.id)).size, geometry.fibers.length);
    for (const kind of ["body", "wing", "crest", "grip"])
      assert.ok(geometry.fibers.some((fiber) => fiber.kind === kind));
    for (const family of [
      "helix-",
      "longitudinal-",
      "-rib-",
      "-flow-",
      "-cross-",
      "-diagonal-",
      "-ellipsoid-",
    ])
      assert.ok(
        geometry.fibers.some((fiber) => fiber.id.includes(family)),
        family,
      );
    for (const fiber of geometry.fibers) {
      assert.ok(fiber.positions instanceof Float32Array);
      assert.ok(fiber.positions.length >= 6 && fiber.positions.length % 3 === 0);
      assert.ok(Object.isFrozen(fiber));
    }
    const longitudinal = geometry.fibers.find((fiber) =>
      fiber.id.includes("tube-0-longitudinal-0"),
    )!;
    const radii = Array.from({ length: longitudinal.positions.length / 3 }, (_, i) =>
      Math.hypot(...point(longitudinal.positions, i)),
    );
    assert.ok(
      Math.max(...radii) - Math.min(...radii) > 0.65,
      "The spine should have a varying coil radius rather than a circular centerline",
    );
  });

  it("detects fiber chords crossing Earth despite safe endpoints, and malformed flow buffers", () => {
    const crossing = {
      id: "crossing",
      kind: "body" as const,
      positions: new Float32Array([-1, 0, 0, 1, 0, 0]),
    };
    const result = certifyDragonSurfaceFibers([crossing], DEFAULT_DRAGON_PARAMETERS);
    assert.equal(result.fiberViolationCount, 1);
    close(result.fiberMin5DNorm, Math.hypot(0.3, -0.2));
    assert.ok(Math.hypot(-1, 0.3, -0.2) > 0.8 && Math.hypot(1, 0.3, -0.2) > 0.8);
    const outside = { ...crossing, positions: new Float32Array([2.3, 0, 0, 2.5, 0, 0]) };
    assert.equal(
      certifyDragonSurfaceFibers([outside], DEFAULT_DRAGON_PARAMETERS).fiberViolationCount,
      1,
    );
    assert.throws(() => certifyDragonSurfaceFibers([], DEFAULT_DRAGON_PARAMETERS), /segments/);
    for (const positions of [
      new Float32Array(3),
      new Float32Array(7),
      new Float32Array([1, 0, 0, NaN, 0, 0]),
    ])
      assert.throws(
        () => certifyDragonSurfaceFibers([{ ...crossing, positions }], DEFAULT_DRAGON_PARAMETERS),
        /finite/,
      );
  });

  it("rejects a face interior that enters Earth despite safe vertices AND safe edges", () => {
    const vertices: V[] = [0, (2 * Math.PI) / 3, (4 * Math.PI) / 3].map((angle) => [
      Math.cos(angle),
      Math.sin(angle),
      0.6,
    ]);
    const inner = Math.sqrt(0.8 ** 2 - 0.3 ** 2 - 0.2 ** 2);
    for (let i = 0; i < 3; i += 1) {
      assert.ok(Math.hypot(...vertices[i]) > inner);
      const a = vertices[i],
        b = vertices[(i + 1) % 3],
        d = sub(b, a);
      const t = Math.max(0, Math.min(1, -dot(a, d) / dot(d, d)));
      assert.ok(Math.hypot(...add(a, mul(d, t))) > inner);
    }
    const certification = certifyDragonSurfaceParts(
      [trianglePart(vertices)],
      DEFAULT_DRAGON_PARAMETERS,
    );
    assert.equal(certification.violationCount, 1);
    close(certification.min5DNorm, Math.hypot(0.6, 0.3, -0.2), 1e-7);
    assert.equal(certification.degenerateCount, 0);
  });

  it("detects outer breaches, degenerate facets, and malformed buffers", () => {
    const outside = trianglePart([
      [2.5, 0, 0],
      [2.49, 0.02, 0],
      [2.49, 0, 0.02],
    ]);
    assert.equal(certifyDragonSurfaceParts([outside], DEFAULT_DRAGON_PARAMETERS).violationCount, 1);
    const flat = trianglePart([
      [1, 0, 0],
      [1, 0, 0],
      [1, 0.1, 0],
    ]);
    assert.equal(certifyDragonSurfaceParts([flat], DEFAULT_DRAGON_PARAMETERS).degenerateCount, 1);
    assert.throws(() => certifyDragonSurfaceParts([], DEFAULT_DRAGON_PARAMETERS), /triangles/);
    assert.throws(
      () =>
        certifyDragonSurfaceParts(
          [{ ...outside, indices: new Uint32Array([0, 1, 8]) }],
          DEFAULT_DRAGON_PARAMETERS,
        ),
      /index/,
    );
    assert.throws(
      () =>
        certifyDragonSurfaceParts(
          [{ ...outside, positions: new Float32Array([NaN, 0, 0, 1, 0, 0, 1, 0.1, 0]) }],
          DEFAULT_DRAGON_PARAMETERS,
        ),
      /finite/,
    );
    assert.throws(
      () =>
        certifyDragonSurfaceParts(
          [{ ...outside, normals: new Float32Array(3) }],
          DEFAULT_DRAGON_PARAMETERS,
        ),
      /dimensions/,
    );
  });

  it("keeps normals finite and normalized, with positive signed volume for closed anatomy", () => {
    const geometry = buildDragonSolidGeometry(DEFAULT_DRAGON_PARAMETERS);
    for (const part of geometry.parts) {
      let volume = 0;
      for (let i = 0; i < part.positions.length; i += 3)
        close(Math.hypot(part.normals[i], part.normals[i + 1], part.normals[i + 2]), 1, 2e-6);
      for (let i = 0; i < part.indices.length; i += 3) {
        const a = point(part.positions, part.indices[i]),
          b = point(part.positions, part.indices[i + 1]),
          c = point(part.positions, part.indices[i + 2]);
        volume += dot(a, cross(b, c)) / 6;
      }
      if (part.id !== "armored-belly")
        assert.ok(volume > 0, `${part.id} has inward/invalid closed winding: ${volume}`);
    }
  });

  it("preserves surface bounds under the permitted radial wing-hinge rotations", () => {
    const geometry = buildDragonSolidGeometry(DEFAULT_DRAGON_PARAMETERS);
    for (const part of geometry.parts.filter((p) => p.radialHingeAxis)) {
      const axis = part.radialHingeAxis!;
      close(Math.hypot(...axis), 1);
      for (const angle of [-0.4, 0.2, 0.5]) {
        const positions = new Float32Array(part.positions.length);
        for (let i = 0; i < positions.length; i += 3) {
          const p = point(part.positions, i / 3),
            cosine = Math.cos(angle),
            sine = Math.sin(angle);
          const rotated = add(
            add(mul(p, cosine), mul(cross(axis, p), sine)),
            mul(axis, dot(axis, p) * (1 - cosine)),
          );
          close(Math.hypot(...rotated), Math.hypot(...p));
          positions.set(rotated, i);
        }
        const certification = certifyDragonSurfaceParts(
          [{ ...part, positions }],
          geometry.parameters,
        );
        assert.equal(certification.violationCount, 0);
      }
    }
  });

  it("reuses geometry for harmonic-only changes and validates controls", () => {
    const original = buildDragonSolidGeometry(DEFAULT_DRAGON_PARAMETERS);
    const changed = buildDragonSolidGeometry({
      ...DEFAULT_DRAGON_PARAMETERS,
      mode: 128,
      phase: Math.PI,
    });
    assert.equal(changed.parts, original.parts);
    assert.equal(changed.fibers, original.fibers);
    assert.equal(changed.certification, original.certification);
    const p: V = [0.9, 0.8, -0.5];
    assert.notEqual(dragonHarmonic(p, changed.parameters), dragonHarmonic(p, original.parameters));
    assert.throws(
      () => buildDragonSolidGeometry({ ...DEFAULT_DRAGON_PARAMETERS, hidden4: NaN }),
      /coordinate/,
    );
    assert.throws(
      () => buildDragonSolidGeometry({ ...DEFAULT_DRAGON_PARAMETERS, hidden5: 0.51 }),
      /coordinate/,
    );
    assert.throws(
      () => buildDragonSolidGeometry({ ...DEFAULT_DRAGON_PARAMETERS, mode: 0 }),
      /Mode/,
    );
    assert.throws(
      () => buildDragonSolidGeometry({ ...DEFAULT_DRAGON_PARAMETERS, phase: Infinity }),
      /finite/,
    );
  });
});
