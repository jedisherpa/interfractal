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
  useFrame,
  type ReconcilerRoot,
  type RootStore,
} from "@react-three/fiber";
import { OrbitControls } from "@react-three/drei";
import type { OrbitControls as OrbitControlsImpl } from "three-stdlib";
import * as THREE from "three";
import { DRAGON_SHELL, type DragonGeometry } from "../../lib/math/dragon.ts";
import { DragonSculpture } from "./dragon-sculpture.tsx";
import type { buildDragonSolidGeometry } from "../../lib/math/dragon-solid.ts";
import { EARTH_LANDMASSES } from "../../lib/math/earth-coastlines.ts";

const INK = "#030912";
const CYAN = "#85f1ed";
const GOLD = "#f0d08b";

interface DragonSceneProps {
  geometry: DragonGeometry;
  solid: ReturnType<typeof buildDragonSolidGeometry>;
  showStructure: boolean;
  motion: boolean;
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

/** A fitted, slightly elevated front view keeps the cradle and face readable on mobile. */
function CameraControls({ radius }: { radius: number }) {
  const camera = useThree((state) => state.camera) as THREE.OrthographicCamera;
  const size = useThree((state) => state.size);
  const invalidate = useThree((state) => state.invalidate);
  const controls = useRef<OrbitControlsImpl | null>(null);
  const baseZoom = Math.min(size.width, size.height) / (2 * radius * 1.04);
  useEffect(() => {
    camera.position.set(radius * 0.62, radius * 0.32, radius * 5);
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

/** The six linked fibers from the source visualizer; no legacy anatomy lines. */
function HopfFibers({ geometry, visible }: { geometry: DragonGeometry; visible: boolean }) {
  const lines = useMemo(() => {
    const positions: number[] = [];
    for (const curve of geometry.curves.filter((curve) => curve.name.includes("hopf"))) {
      for (let i = 1; i < curve.points.length; i += 1) {
        positions.push(...curve.points[i - 1], ...curve.points[i]);
      }
    }
    const buffer = new THREE.BufferGeometry();
    buffer.setAttribute("position", new THREE.Float32BufferAttribute(positions, 3));
    return buffer;
  }, [geometry]);
  useEffect(() => () => lines.dispose(), [lines]);
  return (
    <lineSegments geometry={lines} visible={visible}>
      <lineBasicMaterial color="#f8ce78" transparent opacity={0.6} depthWrite={false} />
    </lineSegments>
  );
}

/** Readable diagnostics on the canvas let browser QA observe the rendered workload. */
function RenderTelemetry() {
  const renderer = useThree((state) => state.gl);
  const frames = useRef(0);
  const interval = useRef(0);
  useFrame((_, delta) => {
    frames.current += 1;
    interval.current += Math.min(delta, 1);
    if (frames.current % 60 !== 0) return;
    renderer.domElement.dataset.drawCalls = String(renderer.info.render.calls);
    renderer.domElement.dataset.triangles = String(renderer.info.render.triangles);
    renderer.domElement.dataset.frameIntervalMs = ((interval.current * 1000) / 60).toFixed(1);
    renderer.domElement.dataset.frames = String(frames.current);
    interval.current = 0;
  });
  return null;
}

function FramePolicy({ motion }: { motion: boolean }) {
  const setFrameloop = useThree((state) => state.setFrameloop);
  const invalidate = useThree((state) => state.invalidate);
  useEffect(() => {
    setFrameloop(motion ? "always" : "demand");
    invalidate();
  }, [motion, setFrameloop, invalidate]);
  return null;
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

/** Periodic, softly warped noise avoids seams and obvious repeated cloud stamps. */
function createCloudTexture() {
  const canvas = document.createElement("canvas");
  canvas.width = 512;
  canvas.height = 256;
  const ctx = canvas.getContext("2d");
  if (!ctx) return null;
  const pixels = ctx.createImageData(512, 256);
  const hash = (x: number, y: number, period: number) => {
    const px = ((x % period) + period) % period;
    const py = ((y % period) + period) % period;
    let h = Math.imul(px + 9137, 374761393) ^ Math.imul(py + 41, 668265263);
    h = Math.imul(h ^ (h >>> 13), 1274126177);
    return ((h ^ (h >>> 16)) >>> 0) / 4294967295;
  };
  const smooth = (t: number) => t * t * (3 - 2 * t);
  const noise = (u: number, v: number, period: number) => {
    const x = u * period,
      y = v * period;
    const ix = Math.floor(x),
      iy = Math.floor(y),
      fx = smooth(x - ix),
      fy = smooth(y - iy);
    const lower = hash(ix, iy, period) * (1 - fx) + hash(ix + 1, iy, period) * fx;
    const upper = hash(ix, iy + 1, period) * (1 - fx) + hash(ix + 1, iy + 1, period) * fx;
    return lower * (1 - fy) + upper * fy;
  };
  for (let y = 0; y < 256; y++)
    for (let x = 0; x < 512; x++) {
      const u = x / 512,
        v = y / 256;
      const wind = u + 0.07 * Math.sin(v * Math.PI * 8);
      const value =
        0.5 * noise(wind, v, 8) +
        0.28 * noise(wind, v, 16) +
        0.15 * noise(wind, v, 32) +
        0.07 * noise(wind, v, 64);
      const cloud = smooth(THREE.MathUtils.clamp((value - 0.48) / 0.27, 0, 1));
      const i = (y * 512 + x) * 4;
      pixels.data[i] = 235;
      pixels.data[i + 1] = 246;
      pixels.data[i + 2] = 255;
      pixels.data[i + 3] = Math.round(210 * cloud * (1 - Math.abs(v * 2 - 1) ** 8));
    }
  ctx.putImageData(pixels, 0, 0);
  const texture = new THREE.CanvasTexture(canvas);
  texture.colorSpace = THREE.SRGBColorSpace;
  texture.wrapS = THREE.RepeatWrapping;
  return texture;
}

function makeRimMaterial(color: string, opacity: number) {
  return new THREE.ShaderMaterial({
    transparent: true,
    depthWrite: false,
    side: THREE.BackSide,
    blending: THREE.AdditiveBlending,
    uniforms: { tint: { value: new THREE.Color(color) }, opacity: { value: opacity } },
    vertexShader: `varying vec3 vNormal; varying vec3 vView;
      void main(){vec4 view=modelViewMatrix*vec4(position,1.); vNormal=normalize(normalMatrix*normal);
      vView=-view.xyz; gl_Position=projectionMatrix*view;}`,
    fragmentShader: `uniform vec3 tint; uniform float opacity; varying vec3 vNormal; varying vec3 vView;
      void main(){float rim=pow(1.-abs(dot(normalize(vNormal),normalize(vView))),3.5);
      gl_FragColor=vec4(tint,rim*opacity);
      #include <tonemapping_fragment>
      #include <colorspace_fragment>
      }`,
  });
}

function Earth({ radius, motion }: { radius: number; motion: boolean }) {
  const fallback = useMemo(createEarthTexture, []);
  const [satellite, setSatellite] = useState<THREE.Texture | null>(null);
  const clouds = useMemo(createCloudTexture, []);
  const atmosphere = useMemo(() => makeRimMaterial("#53c9ff", 0.65), []);
  const earth = useRef<THREE.Group>(null);
  const cloudLayer = useRef<THREE.Mesh>(null);
  useEffect(() => {
    let disposed = false;
    const texture = new THREE.TextureLoader().load(
      "/dragon/earth-blue-marble.png",
      () => {
        if (!disposed) setSatellite(texture);
      },
      undefined,
      () => {
        /* The procedural Earth remains visible if the image is unavailable. */
      },
    );
    texture.colorSpace = THREE.SRGBColorSpace;
    texture.anisotropy = 4;
    return () => {
      disposed = true;
      texture.dispose();
    };
  }, []);
  useEffect(
    () => () => {
      fallback?.dispose();
      clouds?.dispose();
      atmosphere.dispose();
    },
    [fallback, clouds, atmosphere],
  );
  useFrame((_, delta) => {
    if (!motion) return;
    if (earth.current) earth.current.rotation.y += Math.min(delta, 0.05) * 0.026;
    if (cloudLayer.current) cloudLayer.current.rotation.y += Math.min(delta, 0.05) * 0.034;
  });
  return (
    <group>
      <group ref={earth} rotation={[0.12, 2.7, -0.12]}>
        <mesh>
          <sphereGeometry args={[radius, 72, 48]} />
          <meshStandardMaterial
            map={satellite ?? fallback ?? undefined}
            color="#ffffff"
            emissive="#133557"
            emissiveIntensity={0.2}
            roughness={0.56}
            metalness={0.08}
          />
        </mesh>
      </group>
      <mesh ref={cloudLayer} rotation={[0.12, 2.7, -0.12]}>
        <sphereGeometry args={[radius * 1.008, 64, 40]} />
        <meshStandardMaterial
          map={clouds ?? undefined}
          transparent
          opacity={0.3}
          depthWrite={false}
          roughness={1}
        />
      </mesh>
      <mesh material={atmosphere}>
        <sphereGeometry args={[radius * 1.025, 64, 40]} />
      </mesh>
    </group>
  );
}

function CoordinateShell({ radius, structure }: { radius: number; structure: boolean }) {
  const rim = useMemo(() => makeRimMaterial("#347e98", 0.18), []);
  useEffect(() => () => rim.dispose(), [rim]);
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
      <mesh material={rim}>
        <sphereGeometry args={[radius, 64, 48]} />
      </mesh>
      <lineSegments geometry={grid} visible={structure}>
        <lineBasicMaterial color="#70b3c4" transparent opacity={0.22} depthWrite={false} />
      </lineSegments>
      <lineSegments geometry={cap}>
        <lineBasicMaterial color={GOLD} transparent opacity={0.4} depthWrite={false} />
      </lineSegments>
    </group>
  );
}

function SceneContent({
  geometry,
  solid,
  showStructure,
  motion,
  showShell,
  showFibers,
  onLost,
}: Omit<DragonSceneProps, "resetKey" | "onUnavailable"> & { onLost: () => void }) {
  return (
    <>
      <color attach="background" args={[INK]} />
      <ambientLight color="#b3dadd" intensity={0.48} />
      <hemisphereLight args={["#b7e7f1", "#101c27", 1.35]} />
      <directionalLight position={[-3, 4, 5]} color="#d8fbff" intensity={3.2} />
      <directionalLight position={[3, 1, -3]} color="#48d3d0" intensity={3.4} />
      <directionalLight position={[1, -3, 3]} color="#f0b870" intensity={1.4} />
      <ContextMonitor onLost={onLost} />
      <FramePolicy motion={motion} />
      <RenderTelemetry />
      <CameraControls radius={geometry.outerRadius} />
      <Earth radius={geometry.innerRadius} motion={motion} />
      <DragonSculpture solid={solid} showStructure={showStructure} motion={motion} />
      <HopfFibers geometry={geometry} visible={showFibers} />
      {showShell ? (
        <CoordinateShell radius={geometry.outerRadius} structure={showStructure} />
      ) : null}
    </>
  );
}

/** Own the configure promise so renderer failures cannot escape Canvas's async initializer. */
function DragonCanvas({
  geometry,
  solid,
  showStructure,
  motion,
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
          solid={solid}
          showStructure={showStructure}
          motion={motion}
          showShell={showShell}
          showFibers={showFibers}
          onLost={handleLost}
        />
      </ContentBoundary>
    );
    content.current = scene;
    root.current?.render(scene);
  }, [geometry, solid, showStructure, motion, handleLost, showFibers, showShell]);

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
          HemisphereLight: THREE.HemisphereLight,
          SphereGeometry: THREE.SphereGeometry,
          Mesh: THREE.Mesh,
          MeshStandardMaterial: THREE.MeshStandardMaterial,
          MeshPhysicalMaterial: THREE.MeshPhysicalMaterial,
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
          powerPreference: "high-performance",
        });
        renderer.toneMapping = THREE.ACESFilmicToneMapping;
        renderer.toneMappingExposure = 1.08;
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
          solid={props.solid}
          showStructure={props.showStructure}
          motion={props.motion}
          showShell={props.showShell}
          showFibers={props.showFibers}
          onUnavailable={props.onUnavailable}
        />
      </SceneBoundary>
    </div>
  );
}
