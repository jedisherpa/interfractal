import { useEffect, useMemo } from "react";
import type {} from "@react-three/fiber";
import * as THREE from "three";
import {
  SPHERE_MODE_LIMITS,
  evaluateSphereMode,
  sphereModeResolution,
  sphereModeSlicePeak,
  validateSphereModeParameters,
  type SphereModeParameters,
} from "../../lib/math/sphere-mode.ts";
import type { ShellParameters, Vec5, ViewParameters } from "../../lib/math/types.ts";
import { toDisplay } from "./scene-geometry.ts";

export interface SphereResearchLayerProps {
  readonly shell: ShellParameters;
  readonly view: ViewParameters;
  readonly parameters: SphereModeParameters;
}

// Cyan/lavender distinguish the signed pattern from the existing gold shell cap.
const POSITIVE = new THREE.Color("#73d8dd");
const NEGATIVE = new THREE.Color("#b7a2ff");
const MAXIMUM_OPACITY = 0.62;
const ignoreRaycast = () => undefined;

function buildLayerGeometry(
  outerRadius: number,
  hidden4: number,
  hidden5: number,
  parameters: SphereModeParameters,
): THREE.BufferGeometry | null {
  validateSphereModeParameters(parameters);
  const peak = sphereModeSlicePeak(outerRadius, hidden4, hidden5, parameters);
  if (peak === 0) return null;
  const hiddenRadius = Math.hypot(hidden4, hidden5);
  if (hiddenRadius >= outerRadius) return null;
  const radius = Math.sqrt((outerRadius - hiddenRadius) * (outerRadius + hiddenRadius));
  const { azimuthalSegments, polarSegments } = sphereModeResolution(parameters.mode);
  const stride = azimuthalSegments + 1;
  const vertexCount = (polarSegments + 1) * stride;
  const positions = new Float32Array(vertexCount * 3);
  const colors = new Float32Array(vertexCount * 4);
  const indices = new Uint32Array(azimuthalSegments * (polarSegments - 1) * 6);
  const cosines = Array.from({ length: stride }, (_, j) =>
    Math.cos((2 * Math.PI * j) / azimuthalSegments),
  );
  const sines = Array.from({ length: stride }, (_, j) =>
    Math.sin((2 * Math.PI * j) / azimuthalSegments),
  );

  for (let i = 0; i <= polarSegments; i += 1) {
    const polar = (Math.PI * i) / polarSegments;
    const radial = radius * Math.sin(polar);
    const vertical = radius * Math.cos(polar);
    for (let j = 0; j <= azimuthalSegments; j += 1) {
      // Evaluate H_m on the original five-dimensional slice, never on display coordinates.
      const point: Vec5 = [radial * cosines[j], radial * sines[j], vertical, hidden4, hidden5];
      const value = evaluateSphereMode(point, outerRadius, parameters);
      const vertex = i * stride + j;
      positions.set(toDisplay(point), vertex * 3);
      const color = value >= 0 ? POSITIVE : NEGATIVE;
      colors[vertex * 4] = color.r;
      colors[vertex * 4 + 1] = color.g;
      colors[vertex * 4 + 2] = color.b;
      // A fixed global scale preserves mathematical slice attenuation and the zero-intensity limit.
      // In particular, do not divide by this slice's peak or by the selected intensity.
      colors[vertex * 4 + 3] =
        (MAXIMUM_OPACITY * Math.abs(value)) / SPHERE_MODE_LIMITS.maximumAmplitude;
    }
  }

  let index = 0;
  for (let i = 0; i < polarSegments; i += 1) {
    for (let j = 0; j < azimuthalSegments; j += 1) {
      const a = i * stride + j;
      const b = a + stride;
      // ∂polar X × ∂theta X is outward after the shared proper display rotation.
      if (i > 0) {
        indices[index++] = a;
        indices[index++] = b;
        indices[index++] = a + 1;
      }
      if (i < polarSegments - 1) {
        indices[index++] = a + 1;
        indices[index++] = b;
        indices[index++] = b + 1;
      }
    }
  }
  const geometry = new THREE.BufferGeometry();
  geometry.setAttribute("position", new THREE.BufferAttribute(positions, 3));
  geometry.setAttribute("color", new THREE.BufferAttribute(colors, 4));
  geometry.setIndex(new THREE.BufferAttribute(indices, 1));
  geometry.computeBoundingSphere();
  return geometry;
}

/**
 * An additive color layer on the existing outer sphere. It owns no Canvas, camera,
 * shell weights or pick handlers. Projection views intentionally omit this slice surface.
 */
export function SphereResearchLayer({ shell, view, parameters }: SphereResearchLayerProps) {
  const { mode, amplitude, phase } = parameters;
  const geometry = useMemo(
    () =>
      view.mode === "slice"
        ? buildLayerGeometry(shell.outerRadius, view.hidden4, view.hidden5, {
            mode,
            amplitude,
            phase,
          })
        : null,
    [shell.outerRadius, view.mode, view.hidden4, view.hidden5, mode, amplitude, phase],
  );
  useEffect(() => () => geometry?.dispose(), [geometry]);
  return geometry ? (
    <mesh raycast={ignoreRaycast} renderOrder={-1}>
      <primitive object={geometry} attach="geometry" />
      <meshBasicMaterial
        vertexColors
        transparent
        opacity={1}
        depthWrite={false}
        side={THREE.FrontSide}
        polygonOffset
        polygonOffsetFactor={-1}
        polygonOffsetUnits={-1}
        toneMapped={false}
      />
    </mesh>
  ) : null;
}

export default SphereResearchLayer;
