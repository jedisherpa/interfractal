import {
  Component,
  useCallback,
  useEffect,
  useMemo,
  useRef,
  useState,
  type ReactNode,
} from "react";
import {
  createRoot,
  events,
  extend,
  useThree,
  type ReconcilerRoot,
  type RootStore,
} from "@react-three/fiber";
import { OrbitControls } from "@react-three/drei";
import type { OrbitControls as OrbitControlsImpl } from "three-stdlib";
import * as THREE from "three";
import {
  DRAGON_HARMONIC_AMPLITUDE,
  DRAGON_SHELL,
  dragonHarmonic,
  type DragonCurve,
  type DragonGeometry,
  type DragonPoint,
} from "../../lib/math/dragon.ts";
import { EARTH_LANDMASSES } from "../../lib/math/earth-coastlines.ts";

const INK = "#030912";
const CYAN = "#85f1ed";
const GOLD = "#f0d08b";

interface DragonSceneProps {
  geometry: DragonGeometry;
  showShell: boolean;
  showFibers: boolean;
  resetKey: number;
  onUnavailable?: () => void;
}

function Unavailable({ onUnavailable }: { onUnavailable?: () => void }) {
  const notified = useRef(false);
  useEffect(() => {
    if (!notified.current) {
      notified.current = true;
      onUnavailable?.();
    }
  }, [onUnavailable]);
  return (
    <div
      role="status"
      className="flex h-full min-h-0 flex-col items-center justify-center gap-3 px-8 text-center"
      style={{ background: INK, color: "#e3eff3" }}
    >
      <span className="font-mono text-xs uppercase tracking-[0.2em]" style={{ color: CYAN }}>
        Earth & the dragon
      </span>
      <p className="text-lg">This browser could not display the 3D view.</p>
      <p className="max-w-sm text-sm leading-relaxed opacity-70">
        The artwork and the mathematical coordinates are still available. Use Reset camera to try
        the 3D view again.
      </p>
    </div>
  );
}

class SceneBoundary extends Component<
  { children: ReactNode; onUnavailable?: () => void },
  { failed: boolean }
> {
  state = { failed: false };
  static getDerivedStateFromError() {
    return { failed: true };
  }
  render() {
    return this.state.failed ? (
      <Unavailable onUnavailable={this.props.onUnavailable} />
    ) : (
      this.props.children
    );
  }
}

/** Errors in the separate Three reconciler must return Three-compatible content. */
class ContentBoundary extends Component<
  { children: ReactNode; onUnavailable: () => void },
  { failed: boolean }
> {
  state = { failed: false };
  static getDerivedStateFromError() {
    return { failed: true };
  }
  componentDidCatch() {
    this.props.onUnavailable();
  }
  render() {
    return this.state.failed ? null : this.props.children;
  }
}

function ContextMonitor({ onLost }: { onLost: () => void }) {
  const renderer = useThree((state) => state.gl);
  useEffect(() => {
    const handle = (event: Event) => {
      event.preventDefault();
      onLost();
    };
    renderer.domElement.addEventListener("webglcontextlost", handle);
    return () => renderer.domElement.removeEventListener("webglcontextlost", handle);
  }, [onLost, renderer]);
  return null;
}

/** Orthographic +Z view agrees with the computed guide and remains fitted on narrow screens. */
function CameraControls({ radius }: { radius: number }) {
  const camera = useThree((state) => state.camera) as THREE.OrthographicCamera;
  const size = useThree((state) => state.size);
  const invalidate = useThree((state) => state.invalidate);
  const controls = useRef<OrbitControlsImpl | null>(null);
  const baseZoom = Math.min(size.width, size.height) / (2 * radius * 1.1);
  useEffect(() => {
    camera.position.set(0, 0, radius * 5);
    camera.zoom = baseZoom;
    camera.near = Math.max(0.001, radius / 1000);
    camera.far = radius * 40;
    camera.lookAt(0, 0, 0);
    camera.updateProjectionMatrix();
    controls.current?.target.set(0, 0, 0);
    controls.current?.update();
    invalidate();
  }, [baseZoom, camera, invalidate, radius]);
  return (
    <OrbitControls
      ref={controls}
      makeDefault
      enableDamping={false}
      enablePan={false}
      minZoom={baseZoom * 0.65}
      maxZoom={baseZoom * 4}
      minPolarAngle={0.025}
      maxPolarAngle={Math.PI - 0.025}
    />
  );
}

interface LineBatch {
  kind: "fine" | "contour" | "fiber";
  object: THREE.LineSegments<THREE.BufferGeometry, THREE.LineBasicMaterial>;
}

function createLineBatches(geometry: DragonGeometry): LineBatch[] {
  const groups = new Map<LineBatch["kind"], { positions: number[]; colors: number[] }>();
  const cyan = new THREE.Color(CYAN);
  const violet = new THREE.Color("#b6a0f2");
  const color = new THREE.Color();
  const append = (
    curve: DragonCurve,
    point: DragonPoint,
    positions: number[],
    colors: number[],
  ) => {
    positions.push(...point);
    if (curve.color) {
      color.set(curve.color);
    } else {
      const value = dragonHarmonic(point, geometry.parameters);
      const intensity = Math.min(1, Math.abs(value) / DRAGON_HARMONIC_AMPLITUDE);
      color.copy(value >= 0 ? cyan : violet).multiplyScalar(0.66 + 0.34 * intensity);
    }
    color.multiplyScalar(curve.opacity);
    colors.push(color.r, color.g, color.b);
  };
  for (const curve of geometry.curves) {
    const kind = curve.name.includes("hopf") ? "fiber" : curve.stroke >= 2.2 ? "contour" : "fine";
    let group = groups.get(kind);
    if (!group) {
      group = { positions: [], colors: [] };
      groups.set(kind, group);
    }
    for (let i = 1; i < curve.points.length; i += 1) {
      append(curve, curve.points[i - 1], group.positions, group.colors);
      append(curve, curve.points[i], group.positions, group.colors);
    }
  }
  return Array.from(groups, ([kind, group]) => {
    const buffer = new THREE.BufferGeometry();
    buffer.setAttribute("position", new THREE.Float32BufferAttribute(group.positions, 3));
    buffer.setAttribute("color", new THREE.Float32BufferAttribute(group.colors, 3));
    buffer.computeBoundingSphere();
    const material = new THREE.LineBasicMaterial({
      vertexColors: true,
      linewidth: kind === "fine" ? 1 : 2,
      transparent: true,
      opacity: kind === "fine" ? 0.86 : 1,
      depthWrite: false,
      toneMapped: false,
      blending: THREE.AdditiveBlending,
    });
    return { kind, object: new THREE.LineSegments(buffer, material) };
  });
}

function DragonFilaments({
  geometry,
  showFibers,
}: {
  geometry: DragonGeometry;
  showFibers: boolean;
}) {
  const batches = useMemo(() => createLineBatches(geometry), [geometry]);
  useEffect(
    () => () => {
      for (const batch of batches) {
        batch.object.geometry.dispose();
        batch.object.material.dispose();
      }
    },
    [batches],
  );
  const nodes = useMemo(() => {
    const positions: number[] = [];
    for (const curve of geometry.curves) {
      if (curve.name === "eye") {
        const center = curve.points.reduce<[number, number, number]>(
          (sum, point) => [sum[0] + point[0], sum[1] + point[1], sum[2] + point[2]],
          [0, 0, 0],
        );
        positions.push(...center.map((value) => value / curve.points.length));
      } else if (curve.name.includes("-rib-") || curve.name.startsWith("horn-")) {
        const point = curve.points.at(-1);
        if (point) positions.push(...point);
      }
    }
    const buffer = new THREE.BufferGeometry();
    buffer.setAttribute("position", new THREE.Float32BufferAttribute(positions, 3));
    return buffer;
  }, [geometry.curves]);
  useEffect(() => () => nodes.dispose(), [nodes]);
  return (
    <group>
      {batches.map((batch) => (
        <primitive
          key={batch.kind}
          object={batch.object}
          visible={batch.kind !== "fiber" || showFibers}
          dispose={null}
        />
      ))}
      <points geometry={nodes}>
        <pointsMaterial
          size={3.4}
          sizeAttenuation={false}
          color="#d9ffff"
          transparent
          opacity={0.94}
          depthWrite={false}
          toneMapped={false}
        />
      </points>
    </group>
  );
}

/** The same schematic land polygons used by the celestial scene; no remote texture or server DOM. */
function createEarthTexture(): THREE.CanvasTexture | null {
  if (typeof document === "undefined") return null;
  const canvas = document.createElement("canvas");
  canvas.width = 1024;
  canvas.height = 512;
  const context = canvas.getContext("2d");
  if (!context) return null;
  const ocean = context.createLinearGradient(0, 0, 0, canvas.height);
  ocean.addColorStop(0, "#235c8e");
  ocean.addColorStop(0.5, "#0c3d75");
  ocean.addColorStop(1, "#173d68");
  context.fillStyle = ocean;
  context.fillRect(0, 0, canvas.width, canvas.height);
  const biomeColors = {
    forest: "#3b885d",
    temperate: "#66a16a",
    tropical: "#419b6a",
    desert: "#bfa975",
    ice: "#e1eff2",
  };
  for (const landmass of EARTH_LANDMASSES) {
    context.fillStyle = biomeColors[landmass.biome];
    context.beginPath();
    landmass.points.forEach(([longitude, latitude], i) => {
      const x = ((longitude + 180) / 360) * canvas.width;
      const y = ((90 - latitude) / 180) * canvas.height;
      if (i === 0) context.moveTo(x, y);
      else context.lineTo(x, y);
    });
    context.closePath();
    context.fill();
    context.strokeStyle = "rgba(212,239,224,.25)";
    context.lineWidth = 1;
    context.stroke();
  }
  context.fillStyle = "rgba(230,245,255,.8)";
  context.fillRect(0, 0, canvas.width, canvas.height * (8 / 180));
  context.strokeStyle = "rgba(204,241,255,.15)";
  context.lineWidth = 1;
  for (let latitude = -60; latitude <= 60; latitude += 30) {
    const y = ((90 - latitude) / 180) * canvas.height;
    context.beginPath();
    context.moveTo(0, y);
    context.lineTo(canvas.width, y);
    context.stroke();
  }
  const texture = new THREE.CanvasTexture(canvas);
  texture.colorSpace = THREE.SRGBColorSpace;
  texture.wrapS = THREE.RepeatWrapping;
  texture.needsUpdate = true;
  return texture;
}

function Earth({ radius }: { radius: number }) {
  const texture = useMemo(createEarthTexture, []);
  useEffect(() => () => texture?.dispose(), [texture]);
  return (
    <group>
      <mesh>
        <sphereGeometry args={[radius, 64, 40]} />
        <meshStandardMaterial
          map={texture ?? undefined}
          color={texture ? "#ffffff" : "#397ab2"}
          emissive="#0b284a"
          emissiveIntensity={0.3}
          roughness={0.76}
          metalness={0.08}
        />
      </mesh>
      <mesh>
        <sphereGeometry args={[radius * 1.018, 48, 32]} />
        <meshBasicMaterial
          color="#5cc9ef"
          side={THREE.BackSide}
          transparent
          opacity={0.18}
          depthWrite={false}
        />
      </mesh>
    </group>
  );
}

function CoordinateShell({ radius }: { radius: number }) {
  const { grid, cap } = useMemo(() => {
    const positions: number[] = [];
    const capPositions: number[] = [];
    const addCircle = (target: number[], sample: (angle: number) => number[]) => {
      const samples = 120;
      for (let i = 0; i < samples; i += 1) {
        target.push(...sample((i / samples) * Math.PI * 2));
        target.push(...sample(((i + 1) / samples) * Math.PI * 2));
      }
    };
    for (let latitude = -75; latitude <= 75; latitude += 15) {
      const angle = THREE.MathUtils.degToRad(latitude);
      addCircle(positions, (longitude) => [
        radius * Math.cos(angle) * Math.cos(longitude),
        radius * Math.sin(angle),
        radius * Math.cos(angle) * Math.sin(longitude),
      ]);
    }
    for (let longitude = 0; longitude < 180; longitude += 15) {
      const angle = THREE.MathUtils.degToRad(longitude);
      addCircle(positions, (latitude) => [
        radius * Math.cos(latitude) * Math.cos(angle),
        radius * Math.sin(latitude),
        radius * Math.cos(latitude) * Math.sin(angle),
      ]);
    }
    const capHeight = DRAGON_SHELL.outerRadius * Math.cos(DRAGON_SHELL.capAngle);
    if (capHeight < radius) {
      const capRadius = Math.sqrt(radius * radius - capHeight * capHeight);
      addCircle(capPositions, (angle) => [
        capRadius * Math.cos(angle),
        capHeight,
        capRadius * Math.sin(angle),
      ]);
    }
    const makeBuffer = (vertices: number[]) => {
      const buffer = new THREE.BufferGeometry();
      buffer.setAttribute("position", new THREE.Float32BufferAttribute(vertices, 3));
      return buffer;
    };
    return { grid: makeBuffer(positions), cap: makeBuffer(capPositions) };
  }, [radius]);
  useEffect(
    () => () => {
      grid.dispose();
      cap.dispose();
    },
    [cap, grid],
  );
  return (
    <group>
      <mesh>
        <sphereGeometry args={[radius, 48, 32]} />
        <meshBasicMaterial
          color="#4c9bb8"
          transparent
          opacity={0.025}
          side={THREE.BackSide}
          depthWrite={false}
        />
      </mesh>
      <lineSegments geometry={grid}>
        <lineBasicMaterial color="#70b3c4" transparent opacity={0.22} depthWrite={false} />
      </lineSegments>
      <lineSegments geometry={cap}>
        <lineBasicMaterial color={GOLD} transparent opacity={0.85} depthWrite={false} />
      </lineSegments>
    </group>
  );
}

function SceneContent({
  geometry,
  showShell,
  showFibers,
  onLost,
}: Omit<DragonSceneProps, "resetKey" | "onUnavailable"> & { onLost: () => void }) {
  return (
    <>
      <color attach="background" args={[INK]} />
      <ambientLight intensity={1.15} />
      <directionalLight position={[-3, 4, 6]} color="#e5f7ff" intensity={2.4} />
      <directionalLight position={[3, -2, -4]} color="#3e83bd" intensity={0.7} />
      <ContextMonitor onLost={onLost} />
      <CameraControls radius={geometry.outerRadius} />
      <Earth radius={geometry.innerRadius} />
      <DragonFilaments geometry={geometry} showFibers={showFibers} />
      {showShell ? <CoordinateShell radius={geometry.outerRadius} /> : null}
    </>
  );
}

/** Own the configure promise so renderer failures cannot escape Canvas's async initializer. */
function DragonCanvas({
  geometry,
  showShell,
  showFibers,
  onUnavailable,
}: Omit<DragonSceneProps, "resetKey">) {
  const container = useRef<HTMLDivElement | null>(null);
  const root = useRef<ReconcilerRoot<HTMLCanvasElement> | null>(null);
  const content = useRef<ReactNode>(null);
  const [lost, setLost] = useState(false);
  const handleLost = useCallback(() => setLost(true), []);

  useEffect(() => {
    const scene = (
      <ContentBoundary onUnavailable={handleLost}>
        <SceneContent
          geometry={geometry}
          showShell={showShell}
          showFibers={showFibers}
          onLost={handleLost}
        />
      </ContentBoundary>
    );
    content.current = scene;
    root.current?.render(scene);
  }, [geometry, handleLost, showFibers, showShell]);

  useEffect(() => {
    const host = container.current;
    if (lost || !host) return;
    // Each effect lifetime owns a new canvas, including Strict Mode's setup/cleanup replay.
    const element = document.createElement("canvas");
    element.className = "cursor-grab active:cursor-grabbing";
    element.style.cssText = "display:block;width:100%;height:100%;touch-action:none";
    element.setAttribute(
      "aria-label",
      "Interactive computed dragon around Earth, inside a three-dimensional slice of a five-dimensional shell. Drag to rotate; scroll or pinch to zoom.",
    );
    host.append(element);
    let cancelled = false;
    let initializing = false;
    let localRoot: ReconcilerRoot<HTMLCanvasElement> | null = null;
    let store: RootStore | null = null;
    let renderer: THREE.WebGLRenderer | null = null;
    let latestSize = { width: 0, height: 0, top: 0, left: 0 };

    const initialize = async () => {
      try {
        extend({
          Group: THREE.Group,
          Color: THREE.Color,
          AmbientLight: THREE.AmbientLight,
          DirectionalLight: THREE.DirectionalLight,
          SphereGeometry: THREE.SphereGeometry,
          Mesh: THREE.Mesh,
          MeshStandardMaterial: THREE.MeshStandardMaterial,
          MeshBasicMaterial: THREE.MeshBasicMaterial,
          Points: THREE.Points,
          PointsMaterial: THREE.PointsMaterial,
          LineSegments: THREE.LineSegments,
          LineBasicMaterial: THREE.LineBasicMaterial,
        });
        renderer = new THREE.WebGLRenderer({
          canvas: element,
          antialias: true,
          alpha: false,
          powerPreference: "default",
        });
        localRoot = createRoot(element);
        await localRoot.configure({
          gl: renderer,
          orthographic: true,
          frameloop: "demand",
          dpr: [1, 2],
          camera: { position: [0, 0, 12], zoom: 90, near: 0.005, far: 100 },
          events,
          size: latestSize,
          onCreated: (state) => {
            if (!cancelled) state.events.connect?.(element);
          },
        });
        if (cancelled) return;
        root.current = localRoot;
        store = localRoot.render(content.current);
        store
          .getState()
          .setSize(latestSize.width, latestSize.height, latestSize.top, latestSize.left);
      } catch {
        // Failure becomes an explicit UI state; the initialization promise never rejects.
        if (!cancelled) handleLost();
      }
    };

    const resize = () => {
      if (cancelled) return;
      const bounds = host.getBoundingClientRect();
      if (bounds.width <= 0 || bounds.height <= 0) return;
      latestSize = {
        width: bounds.width,
        height: bounds.height,
        top: bounds.top,
        left: bounds.left,
      };
      if (!initializing) {
        initializing = true;
        void initialize();
      } else if (store) {
        try {
          store.getState().setSize(bounds.width, bounds.height, bounds.top, bounds.left);
        } catch {
          handleLost();
        }
      }
    };

    const observer = new ResizeObserver(resize);
    observer.observe(host);
    resize();
    return () => {
      cancelled = true;
      observer.disconnect();
      if (root.current === localRoot) root.current = null;
      store?.getState().events.disconnect?.();
      localRoot?.unmount();
      renderer?.dispose();
      element.remove();
    };
  }, [handleLost, lost]);

  if (lost) return <Unavailable onUnavailable={onUnavailable} />;
  return <div ref={container} className="absolute inset-0 min-h-0 min-w-0" />;
}

export function DragonScene(props: DragonSceneProps) {
  return (
    <div
      data-testid="dragon-scene"
      className="relative h-full min-h-0 w-full overflow-hidden"
      style={{ background: INK, touchAction: "none" }}
    >
      <SceneBoundary key={props.resetKey} onUnavailable={props.onUnavailable}>
        <DragonCanvas
          geometry={props.geometry}
          showShell={props.showShell}
          showFibers={props.showFibers}
          onUnavailable={props.onUnavailable}
        />
      </SceneBoundary>
    </div>
  );
}
