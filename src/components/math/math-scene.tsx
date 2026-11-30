import {
  Component,
  useCallback,
  useEffect,
  useMemo,
  useRef,
  useState,
  type ReactNode,
} from "react";
import { Canvas, useThree, type ThreeEvent } from "@react-three/fiber";
import { Html, OrbitControls } from "@react-three/drei";
import type { OrbitControls as OrbitControlsImpl } from "three-stdlib";
import * as THREE from "three";
import type { MathSceneProps, Vec5 } from "../../lib/math/types.ts";
import { SphereResearchLayer } from "./sphere-research-layer.tsx";
import { LocalChartScene } from "./local-chart-scene.tsx";
import { CelestialScene } from "./celestial-scene.tsx";
import {
  capBoundary,
  isSelected,
  selectedBand,
  sliceBounds,
  sliceViewPoints,
  thresholdSurface,
  toDisplay,
  type PolarBand,
  type SurfaceData,
  type ViewPoint,
} from "./scene-geometry.ts";

const CYAN = "#70dce8";
const GOLD = "#f2bb65";
const INK = "#07121d";
const PI = Math.PI;

// Render coordinates only. Both maps are monotone and have no upper clamp.
const wallDisplayHeight = (relativeScale: number) => (0.65 * Math.log1p(relativeScale)) / Math.LN2;
const outflowDisplayHeight = (value: number) => 0.4 * Math.log1p(value);
const OUTFLOW_BOUNDARY_HEIGHT = outflowDisplayHeight(2);

function Fallback({ onRetry }: { onRetry?: () => void }) {
  return (
    <div
      className="flex h-full min-h-64 flex-col items-center justify-center gap-3 px-8 text-center"
      style={{ background: INK, color: "#e7f1f4" }}
    >
      <span className="font-mono text-xs uppercase tracking-[0.22em]" style={{ color: CYAN }}>
        Mathematical instrument
      </span>
      <p className="text-lg">The 3D view is unavailable.</p>
      <p className="max-w-sm text-sm leading-relaxed opacity-60">
        The coordinates and calculations remain available in the inspector.
      </p>
      {onRetry ? (
        <button
          type="button"
          onClick={onRetry}
          className="mt-2 rounded-full border border-white/20 px-4 py-2 text-sm hover:bg-white/10"
        >
          Try the 3D view again
        </button>
      ) : null}
    </div>
  );
}

class SceneBoundary extends Component<
  { children: ReactNode; onRetry: () => void },
  { failed: boolean }
> {
  state = { failed: false };
  static getDerivedStateFromError() {
    return { failed: true };
  }
  render() {
    return this.state.failed ? <Fallback onRetry={this.props.onRetry} /> : this.props.children;
  }
}

function ContextMonitor({ onLost }: { onLost: () => void }) {
  const gl = useThree((state) => state.gl);
  useEffect(() => {
    const handle = (event: Event) => {
      event.preventDefault();
      onLost();
    };
    gl.domElement.addEventListener("webglcontextlost", handle);
    return () => gl.domElement.removeEventListener("webglcontextlost", handle);
  }, [gl, onLost]);
  return null;
}

function CameraControls({
  radius,
  scenario,
  onReady,
  guidedAzimuth,
  guidedDistance,
  guidedElevation,
}: {
  radius: number;
  scenario: string;
  onReady?: MathSceneProps["onResetCameraReady"];
  guidedAzimuth?: number;
  guidedDistance?: number;
  guidedElevation?: number;
}) {
  const camera = useThree((state) => state.camera) as THREE.PerspectiveCamera;
  const invalidate = useThree((state) => state.invalidate);
  const size = useThree((state) => state.size);
  const controls = useRef<OrbitControlsImpl | null>(null);
  const callback = useRef(onReady);
  const previousFrame = useRef("");
  const previousRadius = useRef(radius);
  const aspect = size.width / Math.max(size.height, 1);
  useEffect(() => {
    callback.current = onReady;
  }, [onReady]);
  const reset = useCallback(() => {
    const verticalHalf = THREE.MathUtils.degToRad(camera.fov / 2);
    const limitingHalf = Math.min(verticalHalf, Math.atan(Math.tan(verticalHalf) * aspect));
    const distance = (radius / Math.sin(limitingHalf)) * 1.12;
    camera.position.copy(new THREE.Vector3(0.95, 0.68, 1.2).normalize().multiplyScalar(distance));
    camera.near = Math.max(0.001, radius / 1000);
    camera.far = Math.max(200, radius * 50);
    camera.updateProjectionMatrix();
    camera.lookAt(0, 0, 0);
    if (controls.current) {
      controls.current.target.set(0, 0, 0);
      controls.current.update();
    }
    invalidate();
  }, [aspect, camera, invalidate, radius]);
  useEffect(() => {
    callback.current?.(reset);
  }, [reset]);
  useEffect(() => {
    const frame = `${scenario}:${aspect.toFixed(3)}`;
    if (frame !== previousFrame.current) {
      previousFrame.current = frame;
      reset();
    } else if (radius !== previousRadius.current) {
      // Track changing display extents without resetting the user's orbit or pan.
      const target = controls.current?.target ?? new THREE.Vector3();
      camera.position
        .sub(target)
        .multiplyScalar(radius / previousRadius.current)
        .add(target);
      camera.near = Math.max(0.001, radius / 1000);
      camera.far = Math.max(200, radius * 50);
      camera.updateProjectionMatrix();
      controls.current?.update();
      invalidate();
    }
    previousRadius.current = radius;
  }, [aspect, camera, invalidate, radius, reset, scenario]);
  useEffect(() => {
    if (
      guidedAzimuth === undefined &&
      guidedDistance === undefined &&
      guidedElevation === undefined
    ) {
      return;
    }
    const verticalHalf = THREE.MathUtils.degToRad(camera.fov / 2);
    const limitingHalf = Math.min(verticalHalf, Math.atan(Math.tan(verticalHalf) * aspect));
    const minD = scenario === "celestial" ? 0.32 : radius * 0.35;
    const defaultD = (radius / Math.sin(limitingHalf)) * 1.12;
    const distance =
      guidedDistance !== undefined
        ? THREE.MathUtils.clamp(guidedDistance, minD, radius * 16)
        : defaultD;
    const direction = new THREE.Vector3();
    if (guidedElevation !== undefined) {
      const az = Math.atan2(0.95, 1.2) + (guidedAzimuth ?? 0);
      const el = THREE.MathUtils.clamp(guidedElevation, -PI / 2 + 0.03, PI / 2 - 0.03);
      direction.set(Math.cos(el) * Math.sin(az), Math.sin(el), Math.cos(el) * Math.cos(az));
    } else {
      direction.set(0.95, 0.68, 1.2).normalize();
      direction.applyAxisAngle(new THREE.Vector3(0, 1, 0), guidedAzimuth ?? 0);
    }
    camera.position.copy(direction.multiplyScalar(distance));
    camera.lookAt(0, 0, 0);
    controls.current?.target.set(0, 0, 0);
    controls.current?.update();
    invalidate();
  }, [aspect, camera, guidedAzimuth, guidedDistance, guidedElevation, invalidate, radius, scenario]);
  return (
    <OrbitControls
      ref={controls}
      makeDefault
      enableDamping={false}
      enablePan
      minDistance={scenario === "celestial" ? 0.32 : radius * 0.35}
      maxDistance={radius * 16}
      minPolarAngle={0.025}
      maxPolarAngle={PI - 0.025}
    />
  );
}

function SegmentLines({
  positions,
  color = CYAN,
  opacity = 0.2,
}: {
  positions: readonly number[];
  color?: string;
  opacity?: number;
}) {
  const array = useMemo(() => new Float32Array(positions), [positions]);
  return (
    <lineSegments>
      <bufferGeometry>
        <bufferAttribute attach="attributes-position" args={[array, 3]} />
      </bufferGeometry>
      <lineBasicMaterial color={color} transparent opacity={opacity} depthWrite={false} />
    </lineSegments>
  );
}

function CircleLine({
  radius,
  y = 0,
  color = GOLD,
  opacity = 0.8,
}: {
  radius: number;
  y?: number;
  color?: string;
  opacity?: number;
}) {
  const positions = useMemo(() => {
    const result: number[] = [];
    for (let i = 0; i < 120; i += 1) {
      for (const angle of [(i * 2 * PI) / 120, ((i + 1) * 2 * PI) / 120])
        result.push(radius * Math.cos(angle), y, radius * Math.sin(angle));
    }
    return result;
  }, [radius, y]);
  return <SegmentLines positions={positions} color={color} opacity={opacity} />;
}

function Graticule({ radius, opacity = 0.18 }: { radius: number; opacity?: number }) {
  const positions = useMemo(() => {
    const result: number[] = [];
    for (let latitude = 1; latitude < 6; latitude += 1) {
      const theta = (PI * latitude) / 6;
      for (let j = 0; j < 100; j += 1) {
        for (const phi of [(j * 2 * PI) / 100, ((j + 1) * 2 * PI) / 100])
          result.push(
            radius * Math.sin(theta) * Math.cos(phi),
            radius * Math.cos(theta),
            radius * Math.sin(theta) * Math.sin(phi),
          );
      }
    }
    for (let longitude = 0; longitude < 10; longitude += 1) {
      const phi = (2 * PI * longitude) / 10;
      for (let j = 0; j < 60; j += 1) {
        for (const theta of [(j * PI) / 60, ((j + 1) * PI) / 60])
          result.push(
            radius * Math.sin(theta) * Math.cos(phi),
            radius * Math.cos(theta),
            radius * Math.sin(theta) * Math.sin(phi),
          );
      }
    }
    return result;
  }, [radius]);
  return <SegmentLines positions={positions} opacity={opacity} />;
}

function Label({
  position,
  children,
  color = "#9cb9c3",
}: {
  position: [number, number, number];
  children: ReactNode;
  color?: string;
}) {
  return (
    <Html position={position} center style={{ pointerEvents: "none", userSelect: "none" }}>
      <span
        className="whitespace-nowrap rounded px-1.5 py-0.5 font-mono text-[10px]"
        style={{ color, background: "rgba(7,18,29,.75)" }}
      >
        {children}
      </span>
    </Html>
  );
}

function ReferenceFrame({
  radius,
  groundY,
  axes,
}: {
  radius: number;
  groundY: number;
  axes: boolean;
}) {
  const positions = useMemo(
    () => [
      -radius * 1.15,
      0,
      0,
      radius * 1.15,
      0,
      0,
      0,
      -radius * 1.15,
      0,
      0,
      radius * 1.15,
      0,
      0,
      0,
      -radius * 1.15,
      0,
      0,
      radius * 1.15,
    ],
    [radius],
  );
  return (
    <>
      <gridHelper args={[radius * 6, 36, "#1f414d", "#132b37"]} position={[0, groundY, 0]} />
      <mesh rotation={[-PI / 2, 0, 0]} position={[0, groundY - 0.015, 0]}>
        <planeGeometry args={[radius * 6, radius * 6]} />
        <meshBasicMaterial color="#07121b" transparent opacity={0.65} depthWrite={false} />
      </mesh>
      {axes ? (
        <>
          <SegmentLines positions={positions} color="#688c9d" opacity={0.22} />
          <Label position={[radius * 1.22, 0, 0]}>x₁</Label>
          <Label position={[0, radius * 1.22, 0]}>x₃</Label>
          <Label position={[0, 0, -radius * 1.22]}>x₂</Label>
        </>
      ) : null}
    </>
  );
}

function PointCloud({
  points,
  scale,
  onPick,
}: {
  points: readonly ViewPoint[];
  scale: number;
  onPick: (point: Vec5) => void;
}) {
  const raycaster = useThree((state) => state.raycaster);
  useEffect(() => {
    raycaster.params.Points = { threshold: scale * 0.025 };
  }, [raycaster, scale]);
  const { positions, colors } = useMemo(() => {
    const positions = new Float32Array(points.length * 3);
    const colors = new Float32Array(points.length * 3);
    const neutral = new THREE.Color("#53a9bc");
    const selected = new THREE.Color(GOLD);
    const color = new THREE.Color();
    points.forEach((point, i) => {
      positions.set(toDisplay(point.position), i * 3);
      color.lerpColors(neutral, selected, Math.max(0, Math.min(1, point.selector)));
      colors.set([color.r, color.g, color.b], i * 3);
    });
    return { positions, colors };
  }, [points]);
  const pick = (event: ThreeEvent<MouseEvent>) => {
    if (event.delta > 5 || event.index === undefined) return;
    const point = points[event.index];
    if (!point) return;
    event.stopPropagation();
    onPick(point.position);
  };
  return (
    <points onClick={pick} userData={{ mathSampleCloud: true }}>
      <bufferGeometry>
        <bufferAttribute attach="attributes-position" args={[positions, 3]} />
        <bufferAttribute attach="attributes-color" args={[colors, 3]} />
      </bufferGeometry>
      <pointsMaterial
        vertexColors
        size={scale * 0.014}
        sizeAttenuation
        transparent
        opacity={0.92}
        depthWrite={false}
      />
    </points>
  );
}

function GoldBand({
  radius,
  band,
  centerY = 0,
  opacity = 0.28,
}: {
  radius: number;
  band: PolarBand | null;
  centerY?: number;
  opacity?: number;
}) {
  if (!band || radius <= 0 || band.length <= 0) return null;
  return (
    <group position={[0, centerY, 0]}>
      <mesh>
        <sphereGeometry args={[radius, 80, 48, 0, PI * 2, band.start, band.length]} />
        <meshStandardMaterial
          color={GOLD}
          emissive="#8f5516"
          emissiveIntensity={0.25}
          metalness={0.2}
          roughness={0.38}
          side={THREE.DoubleSide}
          transparent
          opacity={opacity}
          depthWrite={false}
        />
      </mesh>
      {[band.start, band.start + band.length]
        .filter((theta) => theta > 1e-5 && theta < PI - 1e-5)
        .map((theta) => (
          <CircleLine key={theta} radius={radius * Math.sin(theta)} y={radius * Math.cos(theta)} />
        ))}
    </group>
  );
}

function CapSide({ data }: { data: SurfaceData | null }) {
  const geometry = useMemo(() => {
    if (!data) return null;
    const geometry = new THREE.BufferGeometry();
    geometry.setAttribute("position", new THREE.Float32BufferAttribute(data.positions, 3));
    geometry.setIndex(data.indices);
    geometry.computeVertexNormals();
    return geometry;
  }, [data]);
  useEffect(
    () => () => {
      geometry?.dispose();
    },
    [geometry],
  );
  return geometry ? (
    <mesh geometry={geometry}>
      <meshStandardMaterial
        color={GOLD}
        emissive="#744618"
        emissiveIntensity={0.15}
        side={THREE.DoubleSide}
        transparent
        opacity={0.16}
        roughness={0.6}
        depthWrite={false}
      />
    </mesh>
  ) : null;
}

function SliceScene({
  props,
  onPick,
  isotropic = false,
}: {
  props: MathSceneProps;
  onPick: (point: Vec5) => void;
  isotropic?: boolean;
}) {
  const { shell, selection, view, scenario, threshold } = props;
  const { innerRadius, outerRadius, capAngle } = shell;
  const { hidden4, hidden5 } = view;
  const { sourceOffset } = selection;
  // These helpers use only spatial inputs. Neutral history/budget fields keep
  // their full parameter contracts valid while a time-only frame reuses meshes.
  const spatialShell = useMemo(
    () => ({ innerRadius, outerRadius, capAngle, decayRate: 0, duration: 0 }),
    [innerRadius, outerRadius, capAngle],
  );
  const spatialView = useMemo(
    () => ({ hidden4, hidden5, mode: "slice" as const, showWireframe: false }),
    [hidden4, hidden5],
  );
  const spatialSelection = useMemo(() => ({ sourceOffset, massFraction: 0 }), [sourceOffset]);
  const bounds = useMemo(() => sliceBounds(spatialShell, spatialView), [spatialShell, spatialView]);
  const points = useMemo(
    () => sliceViewPoints(spatialShell, spatialSelection, spatialView, scenario, threshold),
    [spatialShell, spatialSelection, spatialView, scenario, threshold],
  );
  const angularBoundary = useMemo(
    () => (scenario === "selection" ? null : capBoundary(spatialShell, spatialView)),
    [spatialShell, spatialView, scenario],
  );
  const thresholdBoundary = useMemo(
    () =>
      scenario === "selection"
        ? thresholdSurface(spatialShell, spatialSelection, spatialView, threshold)
        : null,
    [spatialShell, spatialSelection, spatialView, scenario, threshold],
  );
  if (bounds.kind === "empty") return null;
  if (bounds.kind === "point")
    return (
      <mesh
        onClick={(event) => {
          event.stopPropagation();
          onPick([0, 0, 0, view.hidden4, view.hidden5]);
        }}
      >
        <sphereGeometry args={[shell.outerRadius * 0.025, 20, 16]} />
        <meshBasicMaterial color="#e6f8fa" />
      </mesh>
    );
  return (
    <>
      {[
        { full: shell.outerRadius, radius: bounds.outer, opacity: 0.065 },
        { full: shell.innerRadius, radius: bounds.inner, opacity: 0.09 },
      ]
        .filter(({ radius }) => radius > 0)
        .map(({ full, radius, opacity }, i) => (
          <group key={i}>
            <mesh>
              <sphereGeometry args={[radius, 72, 40]} />
              <meshStandardMaterial
                color={CYAN}
                emissive="#174958"
                emissiveIntensity={0.3}
                metalness={0.15}
                roughness={0.42}
                side={THREE.DoubleSide}
                transparent
                opacity={opacity}
                depthWrite={false}
              />
            </mesh>
            {view.showWireframe ? (
              isotropic ? (
                <mesh>
                  <icosahedronGeometry args={[radius * 1.001, 3]} />
                  <meshBasicMaterial
                    color={CYAN}
                    wireframe
                    transparent
                    opacity={i === 0 ? 0.14 : 0.09}
                    depthWrite={false}
                  />
                </mesh>
              ) : (
                <Graticule radius={radius} opacity={i === 0 ? 0.24 : 0.15} />
              )
            ) : null}
            <GoldBand
              radius={radius}
              band={selectedBand(full, radius, scenario, shell, selection, threshold)}
              opacity={i === 0 ? 0.3 : 0.21}
            />
          </group>
        ))}
      <CapSide data={angularBoundary} />
      {thresholdBoundary ? (
        <GoldBand
          radius={thresholdBoundary.radius}
          band={thresholdBoundary.band}
          centerY={thresholdBoundary.centerY}
          opacity={0.13}
        />
      ) : null}
      <PointCloud points={points} scale={shell.outerRadius} onPick={onPick} />
      {scenario === "selection" ? (
        <group position={[0, selection.sourceOffset, 0]}>
          <mesh>
            <octahedronGeometry args={[shell.outerRadius * 0.032, 0]} />
            <meshBasicMaterial color="#fff1d4" wireframe />
          </mesh>
          <Label position={[0, shell.outerRadius * 0.13, 0]} color="#dfcaa4">
            {view.hidden4 === 0 && view.hidden5 === 0
              ? "kernel source"
              : "kernel source · projected"}
          </Label>
        </group>
      ) : null}
    </>
  );
}

function RingScene({ aspect, wireframe }: { aspect: number; wireframe: boolean }) {
  const radius = 1.8;
  // The shared control is the core-radius / ring-radius ratio.
  const core = radius * Math.max(aspect, 0);
  const section = useMemo(() => {
    const positions: number[] = [];
    for (let i = 0; i < 100; i += 1)
      for (const t of [(i * 2 * PI) / 100, ((i + 1) * 2 * PI) / 100])
        positions.push(radius + core * Math.cos(t), core * Math.sin(t), 0);
    return positions;
  }, [core]);
  return (
    <>
      <mesh rotation={[-PI / 2, 0, 0]}>
        <torusGeometry args={[radius, core, 40, 144]} />
        <meshStandardMaterial
          color={CYAN}
          emissive="#163c48"
          emissiveIntensity={0.35}
          metalness={0.25}
          roughness={0.3}
          transparent
          opacity={0.36}
          side={THREE.DoubleSide}
          depthWrite={false}
        />
      </mesh>
      {wireframe ? (
        <mesh rotation={[-PI / 2, 0, 0]}>
          <torusGeometry args={[radius, core, 12, 60]} />
          <meshBasicMaterial color={CYAN} wireframe transparent opacity={0.13} depthWrite={false} />
        </mesh>
      ) : null}
      <CircleLine radius={radius} color="#b4e6e9" opacity={0.6} />
      <SegmentLines positions={section} color={GOLD} opacity={0.95} />
      <SegmentLines
        positions={[0, 0, 0, radius, 0, 0, radius, 0, 0, radius, core, 0]}
        color={GOLD}
        opacity={0.7}
      />
      <Label position={[radius + core + 0.25, 0, 0]} color="#e5c08b">
        core section
      </Label>
    </>
  );
}

function WallScene({ relativeScale }: { relativeScale: number }) {
  const height = wallDisplayHeight(relativeScale);
  const positions = [
    -1.8,
    height / 2,
    -1.25,
    1.8,
    height / 2,
    -1.25,
    1.8,
    height / 2,
    -1.25,
    1.8,
    height / 2,
    1.25,
    1.8,
    height / 2,
    1.25,
    -1.8,
    height / 2,
    1.25,
    -1.8,
    height / 2,
    1.25,
    -1.8,
    height / 2,
    -1.25,
  ];
  return (
    <>
      <mesh position={[0, -height / 2 - 0.045, 0]}>
        <boxGeometry args={[4.2, 0.09, 3]} />
        <meshStandardMaterial color="#29414e" metalness={0.2} roughness={0.8} />
      </mesh>
      {height > 0 ? (
        <mesh>
          <boxGeometry args={[3.6, height, 2.5]} />
          <meshStandardMaterial
            color={CYAN}
            transparent
            opacity={0.1}
            depthWrite={false}
            side={THREE.DoubleSide}
          />
        </mesh>
      ) : null}
      <mesh rotation={[-PI / 2, 0, 0]} position={[0, height / 2, 0]}>
        <planeGeometry args={[3.6, 2.5]} />
        <meshBasicMaterial
          color={CYAN}
          transparent
          opacity={0.18}
          side={THREE.DoubleSide}
          depthWrite={false}
        />
      </mesh>
      <SegmentLines positions={positions} color={CYAN} opacity={0.65} />
      <SegmentLines
        positions={[
          2.05,
          -height / 2,
          1.25,
          2.05,
          height / 2,
          1.25,
          1.9,
          -height / 2,
          1.25,
          2.2,
          -height / 2,
          1.25,
          1.9,
          height / 2,
          1.25,
          2.2,
          height / 2,
          1.25,
        ]}
        color={GOLD}
        opacity={0.95}
      />
      <Label position={[2.35, 0, 1.25]} color="#e5c08b">
        log-scaled thickness
      </Label>
      <Label position={[-1.8, -height / 2 - 0.13, 1.5]}>wall</Label>
    </>
  );
}

function OutflowScene({ value }: { value: number }) {
  const height = outflowDisplayHeight(value);
  const extent = Math.max(height, OUTFLOW_BOUNDARY_HEIGHT);
  const color = value < 2 ? CYAN : value === 2 ? GOLD : "#ef8a7c";
  return (
    <group position={[0, -extent / 2, 0]}>
      <mesh position={[0, -0.035, 0]}>
        <cylinderGeometry args={[1.45, 1.45, 0.07, 80]} />
        <meshStandardMaterial color="#233845" roughness={0.7} metalness={0.2} />
      </mesh>
      {height > 0 ? (
        <mesh position={[0, height / 2, 0]}>
          <cylinderGeometry args={[0.48, 0.48, height, 64]} />
          <meshStandardMaterial
            color={color}
            emissive={color}
            emissiveIntensity={0.08}
            roughness={0.35}
            metalness={0.25}
            transparent
            opacity={0.75}
          />
        </mesh>
      ) : null}
      <CircleLine radius={1.45} y={OUTFLOW_BOUNDARY_HEIGHT} color={GOLD} opacity={0.85} />
      <mesh rotation={[-PI / 2, 0, 0]} position={[0, OUTFLOW_BOUNDARY_HEIGHT, 0]}>
        <circleGeometry args={[1.45, 80]} />
        <meshBasicMaterial
          color={GOLD}
          transparent
          opacity={0.045}
          side={THREE.DoubleSide}
          depthWrite={false}
        />
      </mesh>
      <SegmentLines
        positions={[1.45, 0, 0, 1.45, extent + 0.15, 0]}
        color="#7698a5"
        opacity={0.45}
      />
      <Label position={[1.7, OUTFLOW_BOUNDARY_HEIGHT, 0]} color="#e5c08b">
        q = 2 · strict boundary
      </Label>
      <Label position={[0, height + 0.16, 0]} color={color}>
        q = {value >= 10000 ? value.toExponential(3) : value.toFixed(3)}
      </Label>
    </group>
  );
}

/** A render-only instrument. All numerical weights and readouts remain in the core. */
export function MathScene(props: MathSceneProps) {
  const geometric =
    props.scenario === "local-chart" ||
    props.scenario === "shell" ||
    props.scenario === "selection" ||
    props.scenario === "capacity";
  const [retry, setRetry] = useState(0);
  const [contextLost, setContextLost] = useState(false);
  const bounds = sliceBounds(props.shell, props.view);
  const ringCore = 1.8 * Math.max(props.ringAspectRatio, 0);
  const wallHeight = wallDisplayHeight(props.wallRelativeScale);
  const outflowExtent = Math.max(outflowDisplayHeight(props.outflowValue), OUTFLOW_BOUNDARY_HEIGHT);
  const localBallRadius = props.localChart?.ballRadius ?? 1.35;
  const radius =
    props.scenario === "celestial"
      ? 3.85
      : props.scenario === "local-chart"
        ? Math.max(props.shell.outerRadius, localBallRadius * 1.98, 1.4)
      : geometric
        ? Math.max(props.shell.outerRadius, 0.5)
        : props.scenario === "ring"
          ? 1.8 + ringCore
          : props.scenario === "wall"
            ? Math.hypot(2.35, wallHeight / 2 + 0.2, 1.5)
            : Math.hypot(1.7, outflowExtent / 2 + 0.3);
  const groundY =
    props.scenario === "local-chart"
      ? -Math.max(props.shell.outerRadius * 1.12, localBallRadius * 1.38)
      : geometric
        ? -props.shell.outerRadius * 1.12
        : props.scenario === "ring"
          ? -ringCore - 0.25
          : props.scenario === "wall"
            ? -wallHeight / 2 - 0.11
            : -outflowExtent / 2 - 0.06;
  const onLost = useCallback(() => setContextLost(true), []);
  const tryAgain = useCallback(() => {
    setContextLost(false);
    setRetry((value) => value + 1);
  }, []);
  const activePoint = props.selectedPoint;
  const empty = geometric && props.view.mode === "slice" && bounds.kind === "empty";
  const pointSlice = geometric && props.view.mode === "slice" && bounds.kind === "point";
  const projectionPoints = useMemo(
    () =>
      props.scenario === "selection"
        ? props.samples
        : props.samples.map((sample) => ({
            ...sample,
            selector: isSelected(
              sample.position,
              props.scenario === "local-chart" ? "shell" : props.scenario,
              props.shell,
              props.selection,
              props.threshold,
            )
              ? 1
              : 0,
          })),
    [props.samples, props.scenario, props.shell, props.selection, props.threshold],
  );
  return (
    <div
      className="relative h-full min-h-72 w-full overflow-hidden"
      style={{ background: INK }}
      data-testid="math-scene"
      data-scene-mode={props.view.mode}
      data-scenario={props.scenario}
    >
      {contextLost ? (
        <Fallback onRetry={tryAgain} />
      ) : (
        <SceneBoundary key={retry} onRetry={tryAgain}>
          <Canvas
            frameloop={
              props.scenario === "local-chart" || props.scenario === "celestial"
                ? "always"
                : "demand"
            }
            dpr={[1, 1.75]}
            camera={{ fov: 42, near: 0.01, far: 200, position: [6, 4.8, 7] }}
            gl={{ antialias: true, alpha: false, powerPreference: "default" }}
            fallback={<Fallback onRetry={tryAgain} />}
            className="cursor-grab active:cursor-grabbing"
            aria-label={
              props.scenario === "celestial"
                ? "Interactive 3D celestial space showing Earth with live lunar-solar quadrupole tidal bulge, tilted equatorial and ecliptic rings, live planets, and planetary aspect chords."
                : props.scenario === "local-chart"
                  ? "Blended 5D sphere slice and zero-global-section local chart atlas with independently rotating neighbor charts, linked Hopf fiber bundles, and nested screening shells."
                  : geometric
                    ? "Interactive mathematical slice or projection. Drag to orbit and select a sample to inspect its original five coordinates."
                    : "Interactive schematic diagnostic. Drag to orbit."
            }
          >
            <color attach="background" args={[props.scenario === "celestial" ? "#040a14" : INK]} />
            <fog
              attach="fog"
              args={[props.scenario === "celestial" ? "#040a14" : INK, radius * 7, radius * 16]}
            />
            <ambientLight intensity={props.scenario === "celestial" ? 0.14 : 0.8} />
            {props.scenario !== "celestial" ? (
              <>
                <hemisphereLight args={["#c3f1f5", "#112439", 1.4]} />
                <directionalLight position={[5, 8, 5]} color="#e6fcff" intensity={2.2} />
                <directionalLight position={[-4, 2, -3]} color="#7a9cc7" intensity={0.7} />
              </>
            ) : null}
            <ContextMonitor onLost={onLost} />
            <CameraControls
              radius={radius}
              scenario={props.scenario}
              onReady={props.onResetCameraReady}
              guidedAzimuth={props.guidedCameraAzimuth}
              guidedDistance={props.guidedCameraDistance}
              guidedElevation={props.guidedCameraElevation}
            />
            {!geometric && props.scenario !== "celestial" ? (
              <ReferenceFrame radius={radius} groundY={groundY} axes={false} />
            ) : null}
            {geometric ? (
              props.view.mode === "projection" ? (
                <PointCloud
                  points={projectionPoints}
                  scale={props.shell.outerRadius}
                  onPick={props.onPick}
                />
              ) : (
                <SliceScene
                  props={
                    props.scenario === "local-chart" ? { ...props, scenario: "shell" } : props
                  }
                  onPick={props.onPick}
                  isotropic
                />
              )
            ) : null}
            {(props.scenario === "shell" || props.scenario === "local-chart") &&
            props.view.mode === "slice" &&
            props.researchPattern ? (
              <SphereResearchLayer
                shell={props.shell}
                view={props.view}
                parameters={props.researchPattern}
              />
            ) : null}
            {props.scenario === "local-chart" ? (
              <LocalChartScene params={props.localChart} />
            ) : null}
            {props.scenario === "celestial" ? (
              <CelestialScene
                snapshot={props.celestialSnapshot}
                vantage={props.celestialVantage}
                scaleMode={props.celestialScaleMode}
                galacticMyr={props.galacticMyr}
                playing={props.celestialPlaying}
              />
            ) : null}
            {props.scenario === "ring" ? (
              <RingScene aspect={props.ringAspectRatio} wireframe={props.view.showWireframe} />
            ) : null}
            {props.scenario === "wall" ? (
              <WallScene relativeScale={props.wallRelativeScale} />
            ) : null}
            {props.scenario === "outflow" ? <OutflowScene value={props.outflowValue} /> : null}
            {geometric && activePoint ? (
              <group position={toDisplay(activePoint)}>
                <mesh>
                  <sphereGeometry args={[radius * 0.023, 20, 16]} />
                  <meshBasicMaterial color="#ffffff" />
                </mesh>
                <Label position={[0, radius * 0.1, 0]} color="#e9f7f8">
                  selected sample
                </Label>
              </group>
            ) : null}
          </Canvas>
        </SceneBoundary>
      )}
      {!contextLost && props.scenario === "celestial" ? (
        <div
          className="pointer-events-none absolute text-xs leading-relaxed"
          style={{ left: 26, top: 38, maxWidth: "calc(100% - 52px)", color: "#93adba" }}
        >
          {props.celestialVantage === "local-group"
            ? "True 3D Local Group positions (1 unit = 220 kpc · MW–M31 = 778 kpc) · Galaxy disk radii magnified ~4.5× · Exact spin tilts, 110 km/s infall & 627 km/s CMB flow"
            : props.celestialVantage === "galactocentric"
              ? "Schematic galactic scale · 1 unit = 3.21 kpc · Solar System inset magnified ~1.6×10⁸× · Exact 60.2° tilt & CW rotation"
              : props.celestialScaleMode === "true-au" && props.celestialVantage === "heliocentric"
                ? "True 3D Cartesian AU distances (1 AU = 0.22 units, exact inclinations & eccentricities) · Planet radii enlarged for visibility"
                : props.celestialScaleMode === "log-relative"
                  ? "Log-AU 3D orbits · True relative planet radii (Sun 109× R⊕ capped) · Exact VSOP87 3D angles, ε & GMST"
                  : "Power-law 3D orbits & monotonic radii (R^0.32) · Exact VSOP87 3D inclinations, ε & GMST · Tidal bulge ~3×10⁶×"}
        </div>
      ) : null}
      {!contextLost && (props.scenario === "wall" || props.scenario === "outflow") ? (
        <div
          className="pointer-events-none absolute text-xs leading-relaxed"
          style={{ left: 30, top: 46, maxWidth: "calc(100% - 60px)", color: "#9fb6c1" }}
        >
          <span style={{ color: CYAN }}>Illustrative log scale</span>
          <br />
          {props.scenario === "wall"
            ? "Display height h = 0.65 log₂(1 + s); s = relative bleed scale"
            : "Display height h = 0.4 ln(1 + q); q = r uᵣ⁺ / ν"}
        </div>
      ) : null}
      {!contextLost && (empty || pointSlice) ? (
        <div className="pointer-events-none absolute inset-x-6 bottom-8 flex justify-center">
          <p
            className="rounded-xl border border-white/10 px-4 py-3 text-center text-sm leading-relaxed"
            style={{ color: "#b9d1db", background: "rgba(7,18,29,.88)" }}
          >
            {empty
              ? "This slice lies outside the shell. Move either hidden coordinate toward zero."
              : "This slice is a single point. Select its marker to inspect all five coordinates."}
          </p>
        </div>
      ) : null}
    </div>
  );
}

export default MathScene;
