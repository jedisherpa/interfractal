import { useLayoutEffect, useRef } from "react";
import { useFrame, useThree } from "@react-three/fiber";
import * as THREE from "three";
import { LineSegments2 } from "three/addons/lines/LineSegments2.js";
import { LineSegmentsGeometry } from "three/addons/lines/LineSegmentsGeometry.js";
import { LineMaterial } from "three/addons/lines/LineMaterial.js";
import type { buildDragonSolidGeometry } from "../../lib/math/dragon-solid.ts";
import { DRAGON_HARMONIC_AMPLITUDE, DRAGON_SHELL } from "../../lib/math/dragon.ts";

type SolidGeometry = ReturnType<typeof buildDragonSolidGeometry>;
type SurfacePart = SolidGeometry["parts"][number];
type SurfaceMaterial = SurfacePart["material"];
type FiberKind = "body" | "wing" | "crest" | "grip";
interface RenderFiber {
  readonly id: string;
  readonly kind: FiberKind;
  readonly positions: Float32Array;
}
type FiberSolidGeometry = SolidGeometry & { readonly fibers?: readonly RenderFiber[] };

export interface DragonSculptureProps {
  solid: FiberSolidGeometry;
  showStructure: boolean;
  /** Animates illumination only; certified surface positions remain fixed. */
  motion: boolean;
}

interface SculptureUniforms {
  time: THREE.IUniform<number>;
  mode: THREE.IUniform<number>;
  phase: THREE.IUniform<number>;
}

interface SculptureResources {
  meshes: THREE.Mesh<THREE.BufferGeometry, THREE.MeshPhysicalMaterial>[];
  structure: THREE.LineSegments<THREE.BufferGeometry, THREE.LineBasicMaterial>;
  uniforms: SculptureUniforms;
  fibers: FiberResources;
}

interface ParticlePath {
  readonly points: Float32Array;
  readonly lengths: Float64Array;
  readonly totalLength: number;
  readonly offset: number;
  readonly speed: number;
}

interface FiberResources {
  lines: LineSegments2[];
  particles: THREE.Points<THREE.BufferGeometry, THREE.ShaderMaterial>;
  particlePaths: readonly ParticlePath[];
}

const MATERIAL_ORDER: readonly SurfaceMaterial[] = ["scales", "belly", "horn", "membrane", "eye"];
const NO_FIBERS: readonly RenderFiber[] = Object.freeze([]);
const HEAD_PART_IDS = new Set(["head-muzzle-jaw", "eye-slits", "nostrils"]);
const FIBER_KINDS: readonly FiberKind[] = ["body", "wing", "crest", "grip"];
const FIBER_STYLE: Record<
  FiberKind,
  { color: string; secondary: string; width: number; gain: number }
> = {
  body: { color: "#28e6d6", secondary: "#3c6df0", width: 1.0, gain: 1.0 },
  wing: { color: "#49a9f0", secondary: "#35e6dd", width: 0.7, gain: 0.8 },
  crest: { color: "#ffc46a", secondary: "#ffcfa1", width: 1.1, gain: 0.85 },
  grip: { color: "#72f5da", secondary: "#e9b35e", width: 1.0, gain: 1.0 },
};

const MATERIAL_COLORS: Record<SurfaceMaterial, string> = {
  scales: "#071b20",
  belly: "#514b39",
  horn: "#927b44",
  membrane: "#052c35",
  eye: "#39dfd1",
};

/**
 * The source polynomial uses (x1,x2,x3)=(Three.x,-Three.z,Three.y).
 * Integer exponentiation keeps the source field regular on its axis through m=128.
 * Neither this field nor the separate traveling light displaces a vertex.
 */
const SURFACE_DECLARATIONS = /* glsl */ `
  uniform float uDragonTime;
  uniform float uDragonMode;
  uniform float uDragonPhase;
  uniform float uDragonRadius;
  uniform float uDragonAmplitude;
  varying vec3 vDragonPosition;
  varying float vDragonDarkDetail;

  vec2 dragonComplexProduct(vec2 a, vec2 b) {
    return vec2(a.x * b.x - a.y * b.y, a.x * b.y + a.y * b.x);
  }

  float dragonSourceHarmonic(vec3 position) {
    vec2 z = vec2(position.x, -position.z) / uDragonRadius;
    vec2 result = vec2(1.0, 0.0);
    float exponent = floor(uDragonMode + 0.5);
    for (int bit = 0; bit < 8; bit++) {
      if (mod(exponent, 2.0) > 0.5) result = dragonComplexProduct(result, z);
      exponent = floor(exponent * 0.5);
      if (exponent > 0.5) z = dragonComplexProduct(z, z);
    }
    return uDragonAmplitude * (cos(uDragonPhase) * result.x - sin(uDragonPhase) * result.y);
  }

  float dragonPlateEdge(vec3 position) {
    float around = atan(position.y, position.x);
    float crossSection = atan(position.z, length(position.xy) - 1.58);
    vec2 tile = vec2(around * 8.0, crossSection * 3.8);
    tile.x += mod(floor(tile.y), 2.0) * 0.5;
    vec2 cell = fract(tile) - 0.5;
    float diamond = abs(cell.x) * 1.15 + abs(cell.y) * 0.85;
    return 1.0 - smoothstep(0.025, 0.075, abs(diamond - 0.47));
  }
`;

function replaceChunk(shader: string, chunk: string, replacement: string): string {
  if (!shader.includes(chunk)) throw new Error(`Dragon material shader is missing ${chunk}.`);
  return shader.replace(chunk, replacement);
}

function createMaterial(
  role: SurfaceMaterial,
  uniforms: SculptureUniforms,
  headCore = false,
): THREE.MeshPhysicalMaterial {
  const membrane = role === "membrane";
  const eye = role === "eye";
  const material = new THREE.MeshPhysicalMaterial({
    color: headCore ? "#061a21" : MATERIAL_COLORS[role],
    roughness: headCore
      ? 0.62
      : eye
        ? 0.13
        : membrane
          ? 0.42
          : role === "scales"
            ? 0.46
            : role === "belly"
              ? 0.45
              : 0.34,
    metalness: headCore
      ? 0.08
      : eye
        ? 0.05
        : membrane
          ? 0.04
          : role === "scales"
            ? 0.18
            : role === "belly"
              ? 0.32
              : 0.42,
    clearcoat: headCore ? 0.08 : eye ? 0.42 : membrane ? 0.32 : role === "scales" ? 0.28 : 0.18,
    clearcoatRoughness: 0.38,
    emissive: eye ? "#17d7b8" : membrane ? "#052e2a" : "#03120f",
    emissiveIntensity: eye ? 2.0 : 0.16,
    transparent: !eye && !headCore,
    opacity:
      eye || headCore
        ? 1
        : membrane
          ? 0.045
          : role === "scales"
            ? 0.38
            : role === "horn"
              ? 0.48
              : 0.24,
    depthWrite: eye || headCore,
    side: membrane ? THREE.DoubleSide : THREE.FrontSide,
    // No transmission pass or external environment texture is required.
    transmission: 0,
    dithering: true,
    polygonOffset: true,
    polygonOffsetFactor: 1,
    polygonOffsetUnits: 1,
  });
  material.forceSinglePass = membrane;
  material.defines = {
    ...material.defines,
    DRAGON_MATERIAL_ROLE: MATERIAL_ORDER.indexOf(role),
    DRAGON_HEAD_CORE: headCore ? 1 : 0,
  };
  material.customProgramCacheKey = () => `interfractal-fiber-core-4-${role}-${headCore}`;
  material.onBeforeCompile = (shader) => {
    shader.uniforms.uDragonTime = uniforms.time;
    shader.uniforms.uDragonMode = uniforms.mode;
    shader.uniforms.uDragonPhase = uniforms.phase;
    shader.uniforms.uDragonRadius = { value: DRAGON_SHELL.outerRadius };
    shader.uniforms.uDragonAmplitude = { value: DRAGON_HARMONIC_AMPLITUDE };
    shader.vertexShader = replaceChunk(
      shader.vertexShader,
      "#include <common>",
      "#include <common>\nvarying vec3 vDragonPosition;\nattribute float dragonDarkDetail;\nvarying float vDragonDarkDetail;",
    );
    shader.vertexShader = replaceChunk(
      shader.vertexShader,
      "#include <begin_vertex>",
      "#include <begin_vertex>\nvDragonPosition = position;\nvDragonDarkDetail = dragonDarkDetail;",
    );
    shader.fragmentShader = replaceChunk(
      shader.fragmentShader,
      "#include <common>",
      `#include <common>\n${SURFACE_DECLARATIONS}`,
    );
    shader.fragmentShader = replaceChunk(
      shader.fragmentShader,
      "#include <color_fragment>",
      /* glsl */ `
        #include <color_fragment>
        float dragonField = dragonSourceHarmonic(vDragonPosition);
        float dragonFieldStrength = clamp(abs(dragonField) / uDragonAmplitude, 0.0, 1.0);
        // Fixed cube-root display contrast reveals weak modes without renormalizing the slice.
        // dragonField above retains the original signed source value.
        float dragonDisplayStrength = pow(dragonFieldStrength, 1.0 / 3.0);
        vec3 dragonFieldColor = dragonField >= 0.0
          ? vec3(0.06, 0.35, 0.27) : vec3(0.055, 0.11, 0.33);
        float dragonPlate = dragonPlateEdge(vDragonPosition);
        float dragonAngleForTexture = atan(vDragonPosition.y, vDragonPosition.x);
        float dragonVentralBands = pow(0.5 + 0.5 * cos(28.0 * dragonAngleForTexture + vDragonPosition.z * 10.0), 5.0);
        float dragonGrain = cos(vDragonPosition.x * 77.0) * cos(vDragonPosition.y * 91.0) * cos(vDragonPosition.z * 83.0);
        #if DRAGON_MATERIAL_ROLE == 0
          #if DRAGON_HEAD_CORE == 1
            diffuseColor.rgb = mix(diffuseColor.rgb, dragonFieldColor, dragonDisplayStrength * 0.15);
          #else
            diffuseColor.rgb = mix(diffuseColor.rgb, dragonFieldColor, dragonDisplayStrength * 0.45);
          #endif
        #elif DRAGON_MATERIAL_ROLE == 1
          diffuseColor.rgb *= 0.76 + 0.24 * dragonVentralBands;
        #elif DRAGON_MATERIAL_ROLE == 3
          diffuseColor.rgb = mix(diffuseColor.rgb, dragonFieldColor, dragonDisplayStrength * 0.28);
        #endif
        if (vDragonDarkDetail > 0.5) {
          diffuseColor.rgb = vec3(0.001, 0.003, 0.002);
          diffuseColor.a = 1.0;
        }
      `,
    );
    shader.fragmentShader = replaceChunk(
      shader.fragmentShader,
      "#include <roughnessmap_fragment>",
      /* glsl */ `
        #include <roughnessmap_fragment>
        #if DRAGON_MATERIAL_ROLE == 0
          roughnessFactor = clamp(roughnessFactor * (1.04 + 0.06 * dragonGrain), 0.40, 0.7);
        #elif DRAGON_MATERIAL_ROLE == 1
          roughnessFactor *= 0.98 + 0.14 * (1.0 - dragonVentralBands);
        #endif
        if (vDragonDarkDetail > 0.5) roughnessFactor = 0.65;
      `,
    );
    shader.fragmentShader = replaceChunk(
      shader.fragmentShader,
      "#include <emissivemap_fragment>",
      /* glsl */ `
        #include <emissivemap_fragment>
        vec3 dragonView = isOrthographic ? vec3(0.0, 0.0, 1.0) : normalize(vViewPosition);
        float dragonRim = pow(1.0 - clamp(abs(dot(normalize(normal), dragonView)), 0.0, 1.0), 2.6);
        float dragonAngle = atan(vDragonPosition.y, vDragonPosition.x);
        // Traveling illumination is separate from H_m; the user's phase stays fixed.
        float dragonLight = pow(0.5 + 0.5 * sin(3.0 * dragonAngle + 2.0 * vDragonPosition.z - uDragonTime * 0.65), 12.0);
        #if DRAGON_MATERIAL_ROLE == 0
          totalEmissiveRadiance += vec3(0.015, 0.12, 0.14) * dragonRim * 0.16;
        #elif DRAGON_MATERIAL_ROLE == 1
          totalEmissiveRadiance += vec3(0.26, 0.13, 0.028) * dragonRim * 0.25;
        #elif DRAGON_MATERIAL_ROLE == 2
          totalEmissiveRadiance += vec3(0.36, 0.21, 0.055) * dragonRim * 0.38;
        #elif DRAGON_MATERIAL_ROLE == 3
          totalEmissiveRadiance += vec3(0.01, 0.10, 0.15) * (dragonRim * 0.16 + dragonLight * 0.02);
          diffuseColor.a *= 0.72 + 0.28 * dragonRim;
        #elif DRAGON_MATERIAL_ROLE == 4
          totalEmissiveRadiance *= 0.93 + 0.07 * dragonLight;
        #endif
        if (vDragonDarkDetail > 0.5) totalEmissiveRadiance = vec3(0.0);
      `,
    );
    // Retain Three's built-in lighting, tone mapping, color-space and fog chunks.
  };
  return material;
}

function mergeParts(parts: readonly SurfacePart[]): THREE.BufferGeometry {
  const vertexCount = parts.reduce((sum, part) => sum + part.positions.length / 3, 0);
  const indexCount = parts.reduce((sum, part) => sum + part.indices.length, 0);
  const positions = new Float32Array(vertexCount * 3);
  const normals = new Float32Array(vertexCount * 3);
  const darkDetails = new Float32Array(vertexCount);
  const indices = new Uint32Array(indexCount);
  let vertexOffset = 0;
  let indexOffset = 0;
  for (const part of parts) {
    positions.set(part.positions, vertexOffset * 3);
    normals.set(part.normals, vertexOffset * 3);
    if (part.id === "nostrils" || part.id === "eye-slits")
      darkDetails.fill(1, vertexOffset, vertexOffset + part.positions.length / 3);
    for (let index = 0; index < part.indices.length; index += 1)
      indices[indexOffset + index] = part.indices[index] + vertexOffset;
    vertexOffset += part.positions.length / 3;
    indexOffset += part.indices.length;
  }
  const geometry = new THREE.BufferGeometry();
  geometry.setAttribute("position", new THREE.BufferAttribute(positions, 3));
  geometry.setAttribute("normal", new THREE.BufferAttribute(normals, 3));
  geometry.setAttribute("dragonDarkDetail", new THREE.BufferAttribute(darkDetails, 1));
  geometry.setIndex(new THREE.BufferAttribute(indices, 1));
  geometry.computeBoundingSphere();
  return geometry;
}

function createStructure(
  meshes: readonly THREE.Mesh<THREE.BufferGeometry, THREE.MeshPhysicalMaterial>[],
): THREE.LineSegments<THREE.BufferGeometry, THREE.LineBasicMaterial> {
  const positions: number[] = [];
  for (const mesh of meshes) {
    if (mesh.name === "dragon-eye") continue;
    // Extract outer folds and substantial plate boundaries rather than a full triangle cage.
    const edges = new THREE.EdgesGeometry(mesh.geometry, mesh.name === "dragon-membrane" ? 16 : 32);
    const attribute = edges.getAttribute("position");
    for (let index = 0; index < attribute.count; index += 1)
      positions.push(attribute.getX(index), attribute.getY(index), attribute.getZ(index));
    edges.dispose();
  }
  const geometry = new THREE.BufferGeometry();
  geometry.setAttribute("position", new THREE.Float32BufferAttribute(positions, 3));
  geometry.computeBoundingSphere();
  const material = new THREE.LineBasicMaterial({
    color: "#77bdb3",
    transparent: true,
    opacity: 0.3,
    depthWrite: false,
    toneMapped: false,
  });
  const structure = new THREE.LineSegments(geometry, material);
  structure.name = "dragon-structural-folds";
  structure.renderOrder = 3;
  return structure;
}

function pathLengths(points: Float32Array): Float64Array {
  const lengths = new Float64Array(points.length / 3);
  for (let index = 1; index < lengths.length; index += 1) {
    const offset = index * 3;
    lengths[index] =
      lengths[index - 1] +
      Math.hypot(
        points[offset] - points[offset - 3],
        points[offset + 1] - points[offset - 2],
        points[offset + 2] - points[offset - 1],
      );
  }
  return lengths;
}

function createFiberLine(
  kind: FiberKind,
  fibers: readonly RenderFiber[],
  uniforms: SculptureUniforms,
): LineSegments2 | null {
  const positions: number[] = [];
  const starts: number[] = [];
  const ends: number[] = [];
  const seeds: number[] = [];
  fibers.forEach((fiber, fiberIndex) => {
    if (fiber.kind !== kind) return;
    const points = fiber.positions;
    const lengths = pathLengths(points);
    const total = lengths.at(-1) ?? 0;
    if (total <= 0) return;
    for (let index = 1; index < lengths.length; index += 1) {
      if (lengths[index] === lengths[index - 1]) continue;
      const offset = index * 3;
      positions.push(
        points[offset - 3],
        points[offset - 2],
        points[offset - 1],
        points[offset],
        points[offset + 1],
        points[offset + 2],
      );
      starts.push(lengths[index - 1] / total);
      ends.push(lengths[index] / total);
      seeds.push((fiberIndex * 0.61803398875) % 1);
    }
  });
  if (positions.length === 0) return null;
  const geometry = new LineSegmentsGeometry();
  let material: LineMaterial | null = null;
  try {
    geometry.setPositions(new Float32Array(positions));
    geometry.setAttribute(
      "instanceDragonProgressStart",
      new THREE.InstancedBufferAttribute(new Float32Array(starts), 1),
    );
    geometry.setAttribute(
      "instanceDragonProgressEnd",
      new THREE.InstancedBufferAttribute(new Float32Array(ends), 1),
    );
    geometry.setAttribute(
      "instanceDragonSeed",
      new THREE.InstancedBufferAttribute(new Float32Array(seeds), 1),
    );
    const style = FIBER_STYLE[kind];
    material = new LineMaterial({
      color: "#ffffff",
      worldUnits: false,
      transparent: true,
      depthWrite: false,
      depthTest: true,
      blending: THREE.AdditiveBlending,
      toneMapped: false,
    });
    material.linewidth = style.width;
    Object.assign(material.uniforms, {
      uDragonTime: uniforms.time,
      uDragonMode: uniforms.mode,
      uDragonPhase: uniforms.phase,
      uDragonRadius: { value: DRAGON_SHELL.outerRadius },
      uDragonAmplitude: { value: DRAGON_HARMONIC_AMPLITUDE },
      uFiberColor: { value: new THREE.Color(style.color) },
      uFiberSecondary: { value: new THREE.Color(style.secondary) },
      uFiberGain: { value: style.gain },
    });
    material.vertexShader = replaceChunk(
      material.vertexShader,
      "#include <common>",
      /* glsl */ `
    #include <common>
    attribute float instanceDragonProgressStart;
    attribute float instanceDragonProgressEnd;
    attribute float instanceDragonSeed;
    varying vec3 vDragonPosition;
    varying float vDragonDarkDetail;
    varying float vDragonProgress;
    varying float vDragonSeed;
  `,
    );
    material.vertexShader = replaceChunk(
      material.vertexShader,
      "float aspect = resolution.x / resolution.y;",
      /* glsl */ `
    vDragonPosition = position.y < 0.5 ? instanceStart : instanceEnd;
    vDragonDarkDetail = 0.0;
    vDragonProgress = position.y < 0.5 ? instanceDragonProgressStart : instanceDragonProgressEnd;
    vDragonSeed = instanceDragonSeed;
    float aspect = resolution.x / resolution.y;
  `,
    );
    material.fragmentShader = replaceChunk(
      material.fragmentShader,
      "#include <common>",
      /* glsl */ `
    #include <common>
    ${SURFACE_DECLARATIONS}
    varying float vDragonProgress;
    varying float vDragonSeed;
    uniform vec3 uFiberColor;
    uniform vec3 uFiberSecondary;
    uniform float uFiberGain;
  `,
    );
    material.fragmentShader = replaceChunk(
      material.fragmentShader,
      "gl_FragColor = vec4( diffuseColor.rgb, alpha );",
      /* glsl */ `
      float field = dragonSourceHarmonic(vDragonPosition);
      float fieldContrast = pow(clamp(abs(field) / uDragonAmplitude, 0.0, 1.0), 1.0 / 3.0);
      vec3 fieldColor = field >= 0.0 ? vec3(0.025, 0.80, 0.65) : vec3(0.12, 0.22, 0.90);
      vec3 fiberColor = mix(uFiberColor, uFiberSecondary, vDragonSeed * 0.52);
      fiberColor = mix(fiberColor, fieldColor, fieldContrast * 0.32);
      // An independent intensity wave flows along certified chords; H_m's phase is untouched.
      float flow = pow(0.5 + 0.5 * cos(6.28318530718 * (vDragonProgress + vDragonSeed - uDragonTime * 0.09)), 18.0);
      vec3 radiance = fiberColor * uFiberGain * (0.10 + 1.10 * flow);
      gl_FragColor = vec4(radiance, alpha * 0.88);
  `,
    );
    const line = new LineSegments2(geometry, material);
    line.name = `dragon-fibers-${kind}`;
    line.renderOrder = 5;
    line.frustumCulled = false;
    return line;
  } catch (error) {
    geometry.dispose();
    material?.dispose();
    throw error;
  }
}

function createFiberParticles(
  fibers: readonly RenderFiber[],
  uniforms: SculptureUniforms,
  pixelRatio: number,
): Pick<FiberResources, "particles" | "particlePaths"> {
  const particlePaths: ParticlePath[] = [];
  const seeds: number[] = [];
  fibers.forEach((fiber, index) => {
    if (fiber.kind !== "crest" && fiber.kind !== "grip" && index % 3 !== 0) return;
    const lengths = pathLengths(fiber.positions);
    const totalLength = lengths.at(-1) ?? 0;
    if (totalLength <= 0) return;
    for (let particle = 0; particle < 2; particle += 1) {
      const seed = (index * 0.61803398875 + particle * 0.5) % 1;
      particlePaths.push({
        points: fiber.positions,
        lengths,
        totalLength,
        offset: seed,
        speed: 0.055 + 0.025 * ((index * 0.38196601125) % 1),
      });
      seeds.push(seed);
    }
  });
  const geometry = new THREE.BufferGeometry();
  geometry.setAttribute(
    "position",
    new THREE.BufferAttribute(new Float32Array(particlePaths.length * 3), 3).setUsage(
      THREE.DynamicDrawUsage,
    ),
  );
  geometry.setAttribute("particleSeed", new THREE.Float32BufferAttribute(seeds, 1));
  const material = new THREE.ShaderMaterial({
    uniforms: {
      uDragonTime: uniforms.time,
      uDragonMode: uniforms.mode,
      uDragonPhase: uniforms.phase,
      uDragonRadius: { value: DRAGON_SHELL.outerRadius },
      uDragonAmplitude: { value: DRAGON_HARMONIC_AMPLITUDE },
      uParticlePixelRatio: { value: pixelRatio },
    },
    vertexShader: /* glsl */ `
      ${SURFACE_DECLARATIONS}
      uniform float uParticlePixelRatio;
      attribute float particleSeed;
      varying vec3 vParticleRadiance;
      void main() {
        float field = dragonSourceHarmonic(position);
        float contrast = pow(clamp(abs(field) / uDragonAmplitude, 0.0, 1.0), 1.0 / 3.0);
        vec3 fieldColor = field >= 0.0 ? vec3(0.05, 1.0, 0.73) : vec3(0.20, 0.36, 1.0);
        vec3 base = mix(vec3(0.08, 0.85, 0.75), vec3(0.16, 0.30, 0.90), particleSeed * 0.7);
        vParticleRadiance = mix(base, fieldColor, contrast * 0.38) * 1.6;
        gl_Position = projectionMatrix * modelViewMatrix * vec4(position, 1.0);
        gl_PointSize = uParticlePixelRatio * (2.2 + 2.3 * particleSeed);
      }
    `,
    fragmentShader: /* glsl */ `
      #include <common>
      varying vec3 vParticleRadiance;
      void main() {
        float radius = length(gl_PointCoord - 0.5) * 2.0;
        if (radius >= 1.0) discard;
        float core = exp(-radius * radius * 10.0);
        float soft = exp(-radius * radius * 3.0) * (1.0 - smoothstep(0.65, 1.0, radius));
        gl_FragColor = vec4(vParticleRadiance * (0.8 + 0.5 * core), 0.62 * core + 0.30 * soft);
        #include <tonemapping_fragment>
        #include <colorspace_fragment>
      }
    `,
    transparent: true,
    depthWrite: false,
    depthTest: true,
    blending: THREE.AdditiveBlending,
    toneMapped: false,
  });
  const particles = new THREE.Points(geometry, material);
  particles.name = "dragon-fiber-travelers";
  particles.renderOrder = 6;
  particles.frustumCulled = false;
  particles.visible = particlePaths.length > 0;
  return { particles, particlePaths };
}

/** Particle centers interpolate only between neighboring certified Float32 fiber points. */
function advanceFiberParticles(fibers: FiberResources, time: number): void {
  const positions = fibers.particles.geometry.getAttribute("position") as THREE.BufferAttribute;
  fibers.particlePaths.forEach((path, index) => {
    const distance = ((path.offset + time * path.speed) % 1) * path.totalLength;
    let low = 0;
    let high = path.lengths.length - 1;
    while (high - low > 1) {
      const middle = (low + high) >> 1;
      if (path.lengths[middle] <= distance) low = middle;
      else high = middle;
    }
    const span = path.lengths[high] - path.lengths[low];
    const fraction = span > 0 ? (distance - path.lengths[low]) / span : 0;
    const a = low * 3;
    const b = high * 3;
    positions.setXYZ(
      index,
      path.points[a] + fraction * (path.points[b] - path.points[a]),
      path.points[a + 1] + fraction * (path.points[b + 1] - path.points[a + 1]),
      path.points[a + 2] + fraction * (path.points[b + 2] - path.points[a + 2]),
    );
  });
  positions.needsUpdate = true;
}

function createFiberResources(
  fibers: readonly RenderFiber[],
  uniforms: SculptureUniforms,
  pixelRatio: number,
): FiberResources {
  const lines: LineSegments2[] = [];
  let particleResources: Pick<FiberResources, "particles" | "particlePaths"> | null = null;
  try {
    for (const kind of FIBER_KINDS) {
      const line = createFiberLine(kind, fibers, uniforms);
      if (line) lines.push(line);
    }
    particleResources = createFiberParticles(fibers, uniforms, pixelRatio);
    const resources = { lines, ...particleResources };
    advanceFiberParticles(resources, uniforms.time.value);
    return resources;
  } catch (error) {
    for (const line of lines) {
      line.geometry.dispose();
      line.material.dispose();
    }
    particleResources?.particles.geometry.dispose();
    particleResources?.particles.material.dispose();
    throw error;
  }
}

function disposeResources(resources: SculptureResources): void {
  for (const mesh of resources.meshes) {
    mesh.geometry.dispose();
    mesh.material.dispose();
  }
  resources.structure.geometry.dispose();
  resources.structure.material.dispose();
  for (const line of resources.fibers.lines) {
    line.geometry.dispose();
    line.material.dispose();
  }
  resources.fibers.particles.geometry.dispose();
  resources.fibers.particles.material.dispose();
}

function createResources(
  parts: SolidGeometry["parts"],
  fibers: readonly RenderFiber[],
  time: number,
  pixelRatio: number,
): SculptureResources {
  const uniforms: SculptureUniforms = {
    time: { value: time },
    // The layout effect sets the user's field parameters before the first frame.
    mode: { value: 4 },
    phase: { value: 0 },
  };
  const meshes: SculptureResources["meshes"] = [];
  let structure: SculptureResources["structure"] | null = null;
  let fiberResources: FiberResources | null = null;
  try {
    for (const role of MATERIAL_ORDER) {
      const matchingParts = parts.filter(
        (part) => part.material === role && !HEAD_PART_IDS.has(part.id),
      );
      if (matchingParts.length === 0) continue;
      const geometry = mergeParts(matchingParts);
      const material = createMaterial(role, uniforms);
      const mesh = new THREE.Mesh(geometry, material);
      mesh.name = `dragon-${role}`;
      mesh.renderOrder = role === "eye" ? 0 : 1;
      meshes.push(mesh);
    }
    const headParts = parts.filter((part) => HEAD_PART_IDS.has(part.id));
    if (headParts.length > 0) {
      const mesh = new THREE.Mesh(mergeParts(headParts), createMaterial("scales", uniforms, true));
      mesh.name = "dragon-head-core";
      mesh.renderOrder = 0;
      meshes.push(mesh);
    }
    structure = createStructure(meshes);
    fiberResources = createFiberResources(fibers, uniforms, pixelRatio);
    return { meshes, structure, uniforms, fibers: fiberResources };
  } catch (error) {
    for (const mesh of meshes) {
      mesh.geometry.dispose();
      mesh.material.dispose();
    }
    structure?.geometry.dispose();
    structure?.material.dispose();
    if (fiberResources) {
      for (const line of fiberResources.lines) {
        line.geometry.dispose();
        line.material.dispose();
      }
      fiberResources.particles.geometry.dispose();
      fiberResources.particles.material.dispose();
    }
    throw error;
  }
}

/**
 * Quiet anatomical cores support four luminous fiber batches and one traveling
 * point batch. Effect lifetimes own every GPU resource, including Strict Mode replay.
 */
export function DragonSculpture({ solid, showStructure, motion }: DragonSculptureProps) {
  const anchor = useRef<THREE.Group>(null);
  const resources = useRef<SculptureResources | null>(null);
  const clock = useRef(0);
  const invalidate = useThree((state) => state.invalidate);
  const pixelRatio = useThree((state) => state.viewport.dpr);
  const width = useThree((state) => state.size.width);
  const fibers = solid.fibers ?? NO_FIBERS;

  useLayoutEffect(() => {
    const group = anchor.current;
    if (!group) return;
    const owned = createResources(solid.parts, fibers, clock.current, pixelRatio);
    resources.current = owned;
    group.add(...owned.meshes, owned.structure, ...owned.fibers.lines, owned.fibers.particles);
    invalidate();
    return () => {
      group.remove(...owned.meshes, owned.structure, ...owned.fibers.lines, owned.fibers.particles);
      disposeResources(owned);
      if (resources.current === owned) resources.current = null;
    };
    // Parameter changes below update uniforms without changing the certified positions.
  }, [solid.parts, fibers, pixelRatio, invalidate]);

  useLayoutEffect(() => {
    if (!resources.current) return;
    resources.current.uniforms.mode.value = solid.parameters.mode;
    resources.current.uniforms.phase.value = solid.parameters.phase;
    resources.current.structure.visible = showStructure;
    invalidate();
  }, [
    solid.parameters.mode,
    solid.parameters.phase,
    showStructure,
    solid.parts,
    fibers,
    pixelRatio,
    invalidate,
  ]);

  useLayoutEffect(() => {
    if (!resources.current) return;
    // Prevent overlapping light paths from bleaching the smaller projected silhouette.
    const density = THREE.MathUtils.clamp((width / 950) ** 0.42, 0.62, 1);
    for (const line of resources.current.fibers.lines) {
      const kind = FIBER_KINDS.find((value) => line.name === `dragon-fibers-${value}`);
      if (kind) line.material.linewidth = FIBER_STYLE[kind].width * density;
      line.material.opacity = density;
    }
    resources.current.fibers.particles.material.uniforms.uParticlePixelRatio.value =
      pixelRatio * density;
    invalidate();
  }, [width, solid.parts, fibers, pixelRatio, invalidate]);

  useFrame((_, delta) => {
    if (!motion || !resources.current) return;
    clock.current += Math.min(delta, 0.05);
    resources.current.uniforms.time.value = clock.current;
    advanceFiberParticles(resources.current.fibers, clock.current);
  });

  return <group ref={anchor} name="dragon-sculpture" dispose={null} />;
}
