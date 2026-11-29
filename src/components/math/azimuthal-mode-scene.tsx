import { useCallback, useEffect, useMemo, useRef } from "react";
import { Canvas, useThree } from "@react-three/fiber";
import { OrbitControls } from "@react-three/drei";
import type { OrbitControls as OrbitControlsImpl } from "three-stdlib";
import * as THREE from "three";
import {
  AZIMUTHAL_GEOMETRY,
  azimuthalResolution,
  azimuthalTorusPoint,
  buildAzimuthalMesh,
  type AzimuthalParameters,
} from "../../lib/math/azimuthal-modes.ts";

const CYAN = "#73d8dd";
const GOLD = "#f7c77e";
const REFERENCE = Object.freeze({ mode: 0, amplitude: 0, phase: 0 });
const DEFAULT_POSITION: [number, number, number] = [0.65, 6.2, 8.2];

interface OrbitPose {
  readonly position: readonly [number, number, number];
  readonly zoomFactor: number;
}

/** A shared orthographic pose keeps both panels at identical angles and relative scale. */
function createOrbitCoordinator() {
  let pose: OrbitPose = { position: DEFAULT_POSITION, zoomFactor: 1 };
  const listeners = new Map<string, (pose: OrbitPose) => void>();
  return {
    current: () => pose,
    subscribe(id: string, listener: (pose: OrbitPose) => void) {
      listeners.set(id, listener);
      listener(pose);
      return () => {
        listeners.delete(id);
      };
    },
    publish(id: string, next: OrbitPose) {
      pose = next;
      listeners.forEach((listener, key) => {
        if (key !== id) listener(pose);
      });
    },
    reset() {
      pose = { position: DEFAULT_POSITION, zoomFactor: 1 };
      listeners.forEach((listener) => listener(pose));
    },
  };
}

type OrbitCoordinator = ReturnType<typeof createOrbitCoordinator>;

function MatchedCamera({ id, coordinator }: { id: string; coordinator: OrbitCoordinator }) {
  const camera = useThree((state) => state.camera) as THREE.OrthographicCamera;
  const size = useThree((state) => state.size);
  const invalidate = useThree((state) => state.invalidate);
  const controls = useRef<OrbitControlsImpl | null>(null);
  const applying = useRef(false);
  const maximumRadius =
    AZIMUTHAL_GEOMETRY.majorRadius +
    AZIMUTHAL_GEOMETRY.minorRadius * (1 + AZIMUTHAL_GEOMETRY.maximumAmplitude);
  const baseZoom = Math.min(size.width, size.height * 1.35) / (2 * maximumRadius * 1.12);
  const applyPose = useCallback(
    (pose: OrbitPose) => {
      applying.current = true;
      camera.position.set(...pose.position);
      camera.zoom = baseZoom * pose.zoomFactor;
      camera.lookAt(0, 0, 0);
      camera.updateProjectionMatrix();
      controls.current?.target.set(0, 0, 0);
      controls.current?.update();
      invalidate();
      applying.current = false;
    },
    [baseZoom, camera, invalidate],
  );
  useEffect(() => coordinator.subscribe(id, applyPose), [applyPose, coordinator, id]);
  const publishPose = useCallback(() => {
    if (applying.current || !controls.current) return;
    coordinator.publish(id, {
      position: [camera.position.x, camera.position.y, camera.position.z],
      zoomFactor: camera.zoom / baseZoom,
    });
  }, [baseZoom, camera, coordinator, id]);
  return (
    <OrbitControls
      ref={controls}
      makeDefault
      enableDamping={false}
      enablePan={false}
      minZoom={baseZoom * 0.7}
      maxZoom={baseZoom * 3}
      minPolarAngle={0.025}
      maxPolarAngle={Math.PI - 0.025}
      onChange={publishPose}
    />
  );
}

function ContextMonitor({ onUnavailable }: { onUnavailable: () => void }) {
  const renderer = useThree((state) => state.gl);
  useEffect(() => {
    const onLost = (event: Event) => {
      event.preventDefault();
      onUnavailable();
    };
    renderer.domElement.addEventListener("webglcontextlost", onLost);
    return () => renderer.domElement.removeEventListener("webglcontextlost", onLost);
  }, [onUnavailable, renderer]);
  return null;
}

function TorusSurface({ parameters, color }: { parameters: AzimuthalParameters; color: string }) {
  const geometry = useMemo(() => {
    const mesh = buildAzimuthalMesh(parameters);
    const result = new THREE.BufferGeometry();
    result.setAttribute("position", new THREE.BufferAttribute(mesh.positions, 3));
    result.setAttribute("normal", new THREE.BufferAttribute(mesh.normals, 3));
    result.setIndex(new THREE.BufferAttribute(mesh.indices, 1));
    result.computeBoundingSphere();
    return result;
  }, [parameters]);
  useEffect(() => () => geometry.dispose(), [geometry]);
  const outlines = useMemo(() => {
    const segments = azimuthalResolution(parameters.mode).azimuthalSegments;
    const positions = new Float32Array(segments * 2 * 3 * 2);
    let offset = 0;
    for (const meridian of [0, Math.PI]) {
      for (let i = 0; i < segments; i += 1) {
        for (const theta of [(i * 2 * Math.PI) / segments, ((i + 1) * 2 * Math.PI) / segments]) {
          positions.set(azimuthalTorusPoint(theta, meridian, parameters), offset);
          offset += 3;
        }
      }
    }
    return positions;
  }, [parameters]);
  return (
    <group>
      <mesh>
        <primitive object={geometry} attach="geometry" />
        <meshStandardMaterial color={color} metalness={0.38} roughness={0.37} />
      </mesh>
      <lineSegments>
        <bufferGeometry>
          <bufferAttribute attach="attributes-position" args={[outlines, 3]} />
        </bufferGeometry>
        <lineBasicMaterial color={color} transparent opacity={0.34} depthWrite={false} />
      </lineSegments>
    </group>
  );
}

function GroundGuide() {
  return (
    <group position={[0, -AZIMUTHAL_GEOMETRY.minorRadius - 0.16, 0]}>
      <gridHelper args={[7.8, 16, "#274554", "#152c3a"]} />
      <mesh rotation={[-Math.PI / 2, 0, 0]}>
        <circleGeometry args={[3.65, 96]} />
        <meshBasicMaterial color="#102431" transparent opacity={0.24} depthWrite={false} />
      </mesh>
    </group>
  );
}

export interface AzimuthalModeSceneProps {
  readonly parameters: AzimuthalParameters;
  readonly resetVersion: number;
  readonly onUnavailable: () => void;
  readonly onReady: () => void;
}

export default function AzimuthalModeScene({
  parameters,
  resetVersion,
  onUnavailable,
  onReady,
}: AzimuthalModeSceneProps) {
  const coordinator = useMemo(createOrbitCoordinator, []);
  const readyPanels = useRef(new Set<string>());
  const markReady = useCallback(
    (id: string) => {
      readyPanels.current.add(id);
      if (readyPanels.current.size === 2) onReady();
    },
    [onReady],
  );
  useEffect(() => coordinator.reset(), [coordinator, resetVersion]);
  const panels = [
    {
      id: "reference",
      label: "Axisymmetric reference",
      sublabel: "m = 0 · undeformed",
      parameters: REFERENCE,
      color: CYAN,
    },
    {
      id: "mode",
      label: "Azimuthal mode",
      sublabel: `m = ${parameters.mode} · ε = ${parameters.amplitude.toFixed(2)}`,
      parameters,
      color: GOLD,
    },
  ];
  return (
    <div className="azimuthal-pair">
      {panels.map((panel) => (
        <figure className={`azimuthal-ring-panel azimuthal-ring-panel-${panel.id}`} key={panel.id}>
          <figcaption className="azimuthal-ring-caption">
            <span className={`azimuthal-key azimuthal-key-${panel.id}`}>{panel.label}</span>
            <strong>{panel.sublabel}</strong>
          </figcaption>
          <div
            className="azimuthal-ring-canvas"
            role="img"
            aria-label={`${panel.label}, ${panel.sublabel}. Drag to orbit both matched views.`}
          >
            <Canvas
              orthographic
              frameloop="demand"
              dpr={[1, 1.6]}
              camera={{ position: DEFAULT_POSITION, near: 0.1, far: 100, zoom: 50 }}
              gl={{ antialias: true, alpha: true, powerPreference: "high-performance" }}
              onCreated={() => markReady(panel.id)}
            >
              <ambientLight intensity={0.65} />
              <hemisphereLight args={["#bce5f1", "#14202d", 1.2]} />
              <directionalLight position={[3, 7, 5]} intensity={2.8} color="#fff5dc" />
              <directionalLight position={[-5, 2, -4]} intensity={1.8} color="#67c6e5" />
              <TorusSurface parameters={panel.parameters} color={panel.color} />
              <GroundGuide />
              <MatchedCamera id={panel.id} coordinator={coordinator} />
              <ContextMonitor onUnavailable={onUnavailable} />
            </Canvas>
          </div>
          <div className="azimuthal-coordinate-note">
            <span>z ↑</span> physical vertical
          </div>
        </figure>
      ))}
    </div>
  );
}
