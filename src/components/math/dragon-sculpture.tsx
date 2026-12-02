import { useLayoutEffect, useRef } from "react";
import { useFrame, useThree } from "@react-three/fiber";
import * as THREE from "three";
import type { buildDragonSolidGeometry } from "../../lib/math/dragon-solid.ts";
import { DRAGON_HARMONIC_AMPLITUDE, DRAGON_SHELL } from "../../lib/math/dragon.ts";

type SolidGeometry = ReturnType<typeof buildDragonSolidGeometry>;
type SurfacePart = SolidGeometry["parts"][number];
type SurfaceMaterial = SurfacePart["material"];

export interface DragonSculptureProps {
  solid: SolidGeometry;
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
}

const MATERIAL_ORDER: readonly SurfaceMaterial[] = ["scales", "belly", "horn", "membrane", "eye"];

const MATERIAL_COLORS: Record<SurfaceMaterial, string> = {
  scales: "#143d36",
  belly: "#a18a59",
  horn: "#d6b77c",
  membrane: "#174e4a",
  eye: "#2bc7b4",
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
): THREE.MeshPhysicalMaterial {
  const membrane = role === "membrane";
  const eye = role === "eye";
  const material = new THREE.MeshPhysicalMaterial({
    color: MATERIAL_COLORS[role],
    roughness: eye
      ? 0.13
      : membrane
        ? 0.42
        : role === "scales"
          ? 0.46
          : role === "belly"
            ? 0.45
            : 0.34,
    metalness: eye
      ? 0.05
      : membrane
        ? 0.04
        : role === "scales"
          ? 0.18
          : role === "belly"
            ? 0.32
            : 0.42,
    clearcoat: eye ? 0.42 : membrane ? 0.32 : role === "scales" ? 0.28 : 0.18,
    clearcoatRoughness: 0.38,
    emissive: eye ? "#17d7b8" : membrane ? "#052e2a" : "#03120f",
    emissiveIntensity: eye ? 0.85 : 0.45,
    transparent: membrane,
    opacity: membrane ? 0.55 : 1,
    depthWrite: !membrane,
    side: membrane ? THREE.DoubleSide : THREE.FrontSide,
    // No transmission pass or external environment texture is required.
    transmission: 0,
    dithering: true,
  });
  material.forceSinglePass = membrane;
  material.defines = { ...material.defines, DRAGON_MATERIAL_ROLE: MATERIAL_ORDER.indexOf(role) };
  material.customProgramCacheKey = () => `interfractal-sculpture-2-${role}`;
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
          diffuseColor.rgb = mix(diffuseColor.rgb, dragonFieldColor, dragonDisplayStrength * 0.55);
          diffuseColor.rgb *= 0.80 + 0.26 * dragonPlate;
        #elif DRAGON_MATERIAL_ROLE == 1
          diffuseColor.rgb *= 0.76 + 0.24 * dragonVentralBands;
        #elif DRAGON_MATERIAL_ROLE == 3
          diffuseColor.rgb = mix(diffuseColor.rgb, dragonFieldColor, dragonDisplayStrength * 0.28);
        #endif
        if (vDragonDarkDetail > 0.5) diffuseColor.rgb = vec3(0.001, 0.003, 0.002);
      `,
    );
    shader.fragmentShader = replaceChunk(
      shader.fragmentShader,
      "#include <roughnessmap_fragment>",
      /* glsl */ `
        #include <roughnessmap_fragment>
        #if DRAGON_MATERIAL_ROLE == 0
          roughnessFactor = clamp(roughnessFactor * (1.10 - 0.18 * dragonPlate + 0.06 * dragonGrain), 0.34, 0.7);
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
          totalEmissiveRadiance += vec3(0.035, 0.30, 0.24) * dragonRim * 0.28;
          totalEmissiveRadiance += vec3(0.16, 0.48, 0.32) * dragonPlate * (0.012 + 0.075 * dragonLight);
        #elif DRAGON_MATERIAL_ROLE == 1
          totalEmissiveRadiance += vec3(0.26, 0.13, 0.028) * dragonRim * 0.25;
        #elif DRAGON_MATERIAL_ROLE == 2
          totalEmissiveRadiance += vec3(0.36, 0.21, 0.055) * dragonRim * 0.38;
        #elif DRAGON_MATERIAL_ROLE == 3
          totalEmissiveRadiance += vec3(0.025, 0.36, 0.31) * (dragonRim * 0.56 + dragonLight * 0.045);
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

function disposeResources(resources: SculptureResources): void {
  for (const mesh of resources.meshes) {
    mesh.geometry.dispose();
    mesh.material.dispose();
  }
  resources.structure.geometry.dispose();
  resources.structure.material.dispose();
}

function createResources(parts: SolidGeometry["parts"], time: number): SculptureResources {
  const uniforms: SculptureUniforms = {
    time: { value: time },
    // The layout effect sets the user's field parameters before the first frame.
    mode: { value: 4 },
    phase: { value: 0 },
  };
  const meshes: SculptureResources["meshes"] = [];
  try {
    for (const role of MATERIAL_ORDER) {
      const matchingParts = parts.filter((part) => part.material === role);
      if (matchingParts.length === 0) continue;
      const geometry = mergeParts(matchingParts);
      const material = createMaterial(role, uniforms);
      const mesh = new THREE.Mesh(geometry, material);
      mesh.name = `dragon-${role}`;
      mesh.renderOrder = role === "membrane" ? 2 : 0;
      meshes.push(mesh);
    }
    return { meshes, structure: createStructure(meshes), uniforms };
  } catch (error) {
    for (const mesh of meshes) {
      mesh.geometry.dispose();
      mesh.material.dispose();
    }
    throw error;
  }
}

/**
 * Five batched lit surfaces plus one optional fold overlay. Effect lifetimes own
 * every GPU resource, including React Strict Mode's setup/cleanup replay.
 */
export function DragonSculpture({ solid, showStructure, motion }: DragonSculptureProps) {
  const anchor = useRef<THREE.Group>(null);
  const resources = useRef<SculptureResources | null>(null);
  const clock = useRef(0);
  const invalidate = useThree((state) => state.invalidate);

  useLayoutEffect(() => {
    const group = anchor.current;
    if (!group) return;
    const owned = createResources(solid.parts, clock.current);
    resources.current = owned;
    group.add(...owned.meshes, owned.structure);
    invalidate();
    return () => {
      group.remove(...owned.meshes, owned.structure);
      disposeResources(owned);
      if (resources.current === owned) resources.current = null;
    };
    // Parameter changes below update uniforms without changing the certified positions.
  }, [solid.parts, invalidate]);

  useLayoutEffect(() => {
    if (!resources.current) return;
    resources.current.uniforms.mode.value = solid.parameters.mode;
    resources.current.uniforms.phase.value = solid.parameters.phase;
    resources.current.structure.visible = showStructure;
    invalidate();
  }, [solid.parameters.mode, solid.parameters.phase, showStructure, solid.parts, invalidate]);

  useFrame((_, delta) => {
    if (!motion || !resources.current) return;
    clock.current += Math.min(delta, 0.05);
    resources.current.uniforms.time.value = clock.current;
  });

  return <group ref={anchor} name="dragon-sculpture" dispose={null} />;
}
