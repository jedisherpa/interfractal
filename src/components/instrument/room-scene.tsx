import { Line } from "@react-three/drei";
import { useFrame, useThree } from "@react-three/fiber";
import { useEffect, useLayoutEffect, useMemo, useRef, type ReactNode } from "react";
import * as THREE from "three";
import { WellRig } from "@/components/game/well-rig.tsx";
import { FormationRig } from "@/components/instrument/formation-rig.tsx";
import {
  CUBE_ENTRANCES,
  SHELL_RADIUS,
  WELLNESS_IDS,
  type IntroBeat,
  type WorldId,
} from "@/lib/instrument/cosmology.ts";
import { FORM_CAMERA_R, FACE_OPACITY, rainbowAt } from "@/lib/instrument/formation.ts";
import { orbit } from "@/lib/instrument/orbit.ts";
import {
  CUBE_OVERSHOOT,
  OTHER_HALF_OPACITY,
  SHELL_OVERSHOOT,
  beatLocalProgress,
  bloomScale,
  bloomState,
  introCameraPosition,
  introElapsed,
  introProgress,
  markIntroFrame,
  resetIntroClock,
} from "@/lib/instrument/motion.ts";
import {
  currentCarry,
  currentEnding,
  currentFrame,
  currentOverlay,
  currentRain,
  useInstrument,
} from "@/lib/instrument/store.ts";
import { TETRA } from "@/workshop/geometry.ts";
import { fibreSafe, holonomyAngle, PI, state, stereographic } from "@/workshop/hopf.ts";
import type { VertexId } from "@/workshop/types.ts";
import { evaluateFunnelMath, useMathDrive } from "@/lib/instrument/math-drive.ts";
import { KELVIN_SNAPSHOTS, type KelvinSnapshotId } from "@/lib/math/local-chart.ts";

const WORLD_DRESS: Record<Exclude<WorldId, "C9">, "garden" | "forest" | "desert" | "core"> = {
  W1: "garden",
  W2: "forest",
  W3: "desert",
  W4: "core",
};

const CLEAR: Record<WorldId, string> = {
  C9: "#16345c",
  W1: "#5f93cf",
  W2: "#0a2430",
  W3: "#38536f",
  W4: "#020204",
};

const FOG: Record<WorldId, string> = {
  C9: "#6a93c4",
  W1: "#d3e2f5",
  W2: "#123344",
  W3: "#b9ab9c",
  W4: "#1e0533",
};

const faceTint = new THREE.Color();

function rainbowFromGeometry(src: THREE.BufferGeometry, seed = 0): THREE.BufferGeometry {
  const geo = src.index ? src.toNonIndexed() : src.clone();
  src.dispose();
  const pos = geo.getAttribute("position");
  const colors = new Float32Array(pos.count * 3);
  const faces = Math.floor(pos.count / 3);
  for (let f = 0; f < faces; f += 1) {
    faceTint.setHex(rainbowAt(f + seed));
    for (let k = 0; k < 3; k += 1) {
      const j = (f * 3 + k) * 3;
      colors[j] = faceTint.r;
      colors[j + 1] = faceTint.g;
      colors[j + 2] = faceTint.b;
    }
  }
  geo.setAttribute("color", new THREE.Float32BufferAttribute(colors, 3));
  return geo;
}

function rainbowCube(s: number): THREE.BufferGeometry {
  const v: [number, number, number][] = [
    [-s, -s, -s],
    [s, -s, -s],
    [s, s, -s],
    [-s, s, -s],
    [-s, -s, s],
    [s, -s, s],
    [s, s, s],
    [-s, s, s],
  ];
  const quads: [number, number, number, number][] = [
    [0, 1, 2, 3],
    [5, 4, 7, 6],
    [1, 5, 6, 2],
    [4, 0, 3, 7],
    [3, 2, 6, 7],
    [4, 5, 1, 0],
  ];
  const pos: number[] = [];
  const col: number[] = [];
  quads.forEach((q, fi) => {
    faceTint.setHex(rainbowAt(fi + 9));
    const tris: [number, number, number][] = [
      [q[0], q[1], q[2]],
      [q[0], q[2], q[3]],
    ];
    for (const tri of tris) {
      for (const vi of tri) {
        const p = v[vi]!;
        pos.push(p[0], p[1], p[2]);
        col.push(faceTint.r, faceTint.g, faceTint.b);
      }
    }
  });
  const geo = new THREE.BufferGeometry();
  geo.setAttribute("position", new THREE.Float32BufferAttribute(pos, 3));
  geo.setAttribute("color", new THREE.Float32BufferAttribute(col, 3));
  return geo;
}

function rainbowTetra(scale: number): THREE.BufferGeometry {
  const faces: VertexId[][] = [
    ["V0", "V1", "V2"],
    ["V0", "V1", "V3"],
    ["V0", "V2", "V3"],
    ["V1", "V2", "V3"],
  ];
  const pos: number[] = [];
  const col: number[] = [];
  faces.forEach((face, fi) => {
    faceTint.setHex(rainbowAt(fi + 21));
    for (const id of face) {
      const p = TETRA[id]!;
      pos.push(p[0] * scale, p[1] * scale, p[2] * scale);
      col.push(faceTint.r, faceTint.g, faceTint.b);
    }
  });
  const geo = new THREE.BufferGeometry();
  geo.setAttribute("position", new THREE.Float32BufferAttribute(pos, 3));
  geo.setAttribute("color", new THREE.Float32BufferAttribute(col, 3));
  return geo;
}

function FaceFill({ geometry }: { geometry: THREE.BufferGeometry }) {
  return (
    <mesh geometry={geometry} renderOrder={1}>
      <meshBasicMaterial
        vertexColors
        transparent
        opacity={FACE_OPACITY}
        side={THREE.DoubleSide}
        depthWrite={false}
        toneMapped={false}
      />
    </mesh>
  );
}

/** Nested solids: X, Y, Z, X… Adjacent layers flip handedness. ≤ 0.75 Hz. */
const NEST_AXIS: Record<WorldId, 0 | 1 | 2> = { W1: 0, W2: 1, W3: 2, W4: 0, C9: 1 };
const NEST_RATE: Record<WorldId, number> = { W1: 0.38, W2: -0.32, W3: 0.28, W4: -0.24, C9: 0.18 };

function SpinOnAxis({
  axis,
  rate,
  children,
}: {
  axis: 0 | 1 | 2;
  rate: number;
  children: ReactNode;
}) {
  const ref = useRef<THREE.Group>(null);
  const reduced = useInstrument((s) => s.reducedMotion);
  useFrame((_, dt) => {
    if (reduced || !ref.current) return;
    const w = rate * Math.min(dt, 0.1);
    if (axis === 0) ref.current.rotation.x += w;
    else if (axis === 1) ref.current.rotation.y += w;
    else ref.current.rotation.z += w;
  });
  return <group ref={ref}>{children}</group>;
}

const KEEP_ABOVE = new THREE.Plane(new THREE.Vector3(0, 1, 0), 0.002);
const KEEP_BELOW = new THREE.Plane(new THREE.Vector3(0, -1, 0), 0.002);

function applyClip(root: THREE.Object3D, plane: THREE.Plane) {
  root.traverse((obj) => {
    const mesh = obj as THREE.Mesh;
    if (!mesh.material) return;
    const mats = Array.isArray(mesh.material) ? mesh.material : [mesh.material];
    for (const m of mats) {
      const mat = m as THREE.Material & { clippingPlanes?: THREE.Plane[] | null };
      if (mat.clippingPlanes?.[0] !== plane) {
        mat.clippingPlanes = [plane];
        mat.needsUpdate = true;
      }
    }
  });
}

function setOpacityIfChanged(mat: THREE.Material, opacity: number) {
  const next = Number(opacity.toFixed(6));
  const current = (mat as THREE.Material & { opacity?: number }).opacity;
  if (current !== next) {
    (mat as THREE.Material & { opacity: number }).opacity = next;
  }
}

function ClippedCopy({ plane, children }: { plane: THREE.Plane; children: ReactNode }) {
  const ref = useRef<THREE.Group>(null);
  const passes = useRef(0);
  useLayoutEffect(() => {
    passes.current = 0;
  }, [plane]);
  useFrame(() => {
    if (!ref.current || passes.current > 8) return;
    applyClip(ref.current, plane);
    passes.current += 1;
  });
  return <group ref={ref}>{children}</group>;
}

/** Cut at y = 0. The inverted copy is the upper half reflected through the equator. */
function EquatorialHalf({ invert, children }: { invert: boolean; children: ReactNode }) {
  return (
    <ClippedCopy plane={invert ? KEEP_BELOW : KEEP_ABOVE}>
      <group scale={[1, invert ? -1 : 1, 1]}>{children}</group>
    </ClippedCopy>
  );
}

function EquatorCut() {
  const windowLine = useMemo(() => {
    const s = 4.4;
    const g = new THREE.BufferGeometry().setFromPoints([
      new THREE.Vector3(-s, 0, -s),
      new THREE.Vector3(s, 0, -s),
      new THREE.Vector3(s, 0, s),
      new THREE.Vector3(-s, 0, s),
    ]);
    const line = new THREE.LineLoop(
      g,
      new THREE.LineBasicMaterial({
        color: 0x5ec8c5,
        transparent: true,
        opacity: 0.85,
        depthTest: false,
        toneMapped: false,
      }),
    );
    line.renderOrder = 8;
    return line;
  }, []);
  return (
    <group>
      <mesh rotation={[-Math.PI / 2, 0, 0]} renderOrder={0}>
        <circleGeometry args={[36, 80]} />
        <meshBasicMaterial
          color="#8aa0ae"
          transparent
          opacity={0.05}
          side={THREE.DoubleSide}
          depthWrite={false}
          toneMapped={false}
        />
      </mesh>
      <mesh rotation={[-Math.PI / 2, 0, 0]} renderOrder={1}>
        <ringGeometry args={[35.2, 36.1, 96]} />
        <meshBasicMaterial
          color="#f8d8a8"
          transparent
          opacity={0.7}
          side={THREE.DoubleSide}
          depthWrite={false}
          toneMapped={false}
        />
      </mesh>
      <gridHelper args={[48, 24, "#3a443f", "#1a201c"]} />
      <primitive object={windowLine} />
    </group>
  );
}

function CameraRig({ intro }: { intro: boolean }) {
  const { camera } = useThree();
  const tmp = useMemo(() => new THREE.Vector3(), []);
  useFrame((_, dt) => {
    if (intro) {
      const now = performance.now();
      markIntroFrame(now);
      const [x, y, z] = introCameraPosition(introProgress(introElapsed(now)));
      camera.position.set(x, y, z);
      camera.lookAt(0, 0, 0);
      return;
    }
    const cap = Math.min(dt, 0.1);
    orbit.step(cap);
    const forming = useInstrument.getState().formStage !== "idle";
    const stage = useInstrument.getState().formStage;
    const r = forming ? Math.min(orbit.radius, FORM_CAMERA_R) : orbit.radius;
    const pitch =
      forming && (stage === "pattern" || stage === "roles" || stage === "spokes" || stage === "miss")
        ? Math.max(orbit.pitch, stage === "pattern" ? 0.72 : 0.52)
        : orbit.pitch;
    const cp = Math.cos(pitch);
    tmp.set(
      Math.sin(orbit.yaw) * r * cp,
      Math.sin(pitch) * r,
      Math.cos(orbit.yaw) * r * cp,
    );
    camera.position.lerp(tmp, 1 - Math.exp(-cap * 3.8));
    const lookY = useInstrument.getState().formStage === "pattern" ? 0.05 : 0;
    camera.lookAt(0, lookY, 0);
  });
  return null;
}

function FiberFamily({
  spin,
  fill,
  room,
  size = 1,
  gossamer = false,
}: {
  spin: number;
  fill: number;
  room: boolean;
  size?: number;
  gossamer?: boolean;
}) {
  const { upper, lower, materials } = useMemo(() => {
    const upperGroup = new THREE.Group();
    const lowerGroup = new THREE.Group();
    const mats: {
      upper: THREE.MeshStandardMaterial;
      lower: THREE.MeshStandardMaterial;
      link: boolean;
      bead: boolean;
      index: number;
    }[] = [];
    let index = 0;
    const addMesh = (
      geometry: THREE.BufferGeometry,
      makeMaterial: () => THREE.MeshStandardMaterial,
      userData: Record<string, boolean> = {},
    ) => {
      const upperMat = makeMaterial();
      const lowerMat = makeMaterial();
      upperMat.clippingPlanes = [KEEP_ABOVE];
      lowerMat.clippingPlanes = [KEEP_BELOW];
      lowerMat.opacity = Math.min(1, (lowerMat.opacity || 1) * OTHER_HALF_OPACITY);
      const upperMesh = new THREE.Mesh(geometry, upperMat);
      const lowerMesh = new THREE.Mesh(geometry, lowerMat);
      Object.assign(upperMesh.userData, userData);
      Object.assign(lowerMesh.userData, userData);
      upperGroup.add(upperMesh);
      lowerGroup.add(lowerMesh);
      mats.push({
        upper: upperMat,
        lower: lowerMat,
        link: Boolean(userData.link),
        bead: Boolean(userData.bead),
        index,
      });
      index += 1;
    };
    for (let i = 0; i < 16; i += 1) {
      const theta = 0.42 + (i % 8) * 0.15;
      const phi = (i * Math.PI) / 8;
      const raw = fibreSafe(theta, phi, 112);
      if (!raw || raw.length < 8) continue;
      const curve = new THREE.CatmullRomCurve3(
        raw.map((p) => new THREE.Vector3(p[0], p[1], p[2])),
        true,
      );
      // Slimmer gossamer field streamlines in state-vector mode, full sculptural tubes otherwise.
      const tubeR = (gossamer ? 0.014 : 0.036) / size;
      const geo = new THREE.TubeGeometry(curve, 112, tubeR, 10, true);
      const col = gossamer
        ? i % 2 === 0
          ? 0x4cc9d8
          : 0x3b6e8c
        : i % 2 === 0
          ? 0xf0ece2
          : 0x72c6bc;
      addMesh(geo, () =>
        new THREE.MeshStandardMaterial({
          color: col,
          emissive: col,
          emissiveIntensity: gossamer ? 0.55 : 0.34,
          roughness: 0.22,
          metalness: 0.14,
          transparent: true,
          opacity: gossamer ? 0.22 : 0.9,
          depthWrite: !gossamer,
        }),
      );
    }
    if (size === 1) {
      const pair = [
        { theta: PI / 3, phi: 0, color: 0x56dcd4 },
        { theta: PI / 3, phi: (2 * PI) / 3, color: 0xf0857c },
      ];
      for (const spec of pair) {
        const linked = fibreSafe(spec.theta, spec.phi, 128);
        if (!linked || linked.length < 8) continue;
        const curve = new THREE.CatmullRomCurve3(
          linked.map((p) => new THREE.Vector3(p[0], p[1], p[2])),
          true,
        );
        const geo = new THREE.TubeGeometry(curve, 128, gossamer ? 0.024 : 0.062, 12, true);
        addMesh(
          geo,
          () =>
            new THREE.MeshStandardMaterial({
              color: spec.color,
              emissive: spec.color,
              emissiveIntensity: gossamer ? 0.8 : 0.55,
              roughness: 0.18,
              metalness: 0.18,
              transparent: true,
              opacity: gossamer ? 0.52 : 0.96,
              depthTest: !gossamer ? false : true,
              depthWrite: !gossamer,
            }),
          { link: true },
        );
      }
      try {
        const ghost = stereographic(state(PI / 3, 0, 0));
        const live = stereographic(state(PI / 3, 0, holonomyAngle(PI / 3)));
        const ghostGeo = new THREE.SphereGeometry(gossamer ? 0.065 : 0.11, 20, 20);
        addMesh(
          ghostGeo,
          () =>
            new THREE.MeshStandardMaterial({
              color: 0xe2dccb,
              emissive: 0xe2dccb,
              emissiveIntensity: 0.55,
              roughness: 0.2,
              metalness: 0.1,
              transparent: true,
              opacity: gossamer ? 0.7 : 1,
              depthTest: false,
            }),
          { bead: true },
        );
        const ghostBead = upperGroup.children.at(-1) as THREE.Mesh;
        const ghostMirror = lowerGroup.children.at(-1) as THREE.Mesh;
        ghostBead.position.set(ghost[0], ghost[1], ghost[2]);
        ghostMirror.position.copy(ghostBead.position);
        const liveGeo = new THREE.SphereGeometry(gossamer ? 0.08 : 0.14, 20, 20);
        addMesh(
          liveGeo,
          () =>
            new THREE.MeshStandardMaterial({
              color: 0x56dcd4,
              emissive: 0x56dcd4,
              emissiveIntensity: 0.75,
              roughness: 0.18,
              metalness: 0.15,
              transparent: true,
              opacity: gossamer ? 0.85 : 1,
              depthTest: false,
            }),
          { bead: true },
        );
        const liveBead = upperGroup.children.at(-1) as THREE.Mesh;
        const liveMirror = lowerGroup.children.at(-1) as THREE.Mesh;
        liveBead.position.set(live[0], live[1], live[2]);
        liveMirror.position.copy(liveBead.position);
      } catch {
        /* stereographic pole excluded */
      }
    }
    return { upper: upperGroup, lower: lowerGroup, materials: mats };
  }, [size, gossamer]);
  const grow = useRef(5.52 * size);
  const upperScale = useRef(5.52 * size);
  const lowerScale = useRef(5.52 * size);
  useLayoutEffect(() => {
    applyClip(upper, KEEP_ABOVE);
    applyClip(lower, KEEP_BELOW);
  }, [lower, upper]);
  useFrame((_, dt) => {
    const cap = Math.min(dt, 0.1);
    const forming = room && useInstrument.getState().formStage !== "idle";
    const pattern = forming && useInstrument.getState().formStage === "pattern";
    const base = forming ? (pattern ? 1.15 : 1.85) : 5.52;
    const target = base * size;
    grow.current += (target - grow.current) * Math.min(1, cap * (forming ? 4.2 : 3.4));
    upperScale.current = grow.current;
    lowerScale.current = grow.current;
    upper.scale.setScalar(upperScale.current);
    lower.scale.setScalar(lowerScale.current);
    if (spin) {
      upper.rotation.y += cap * spin;
      lower.rotation.y += cap * spin;
    }
    materials.forEach(({ upper: upperMat, lower: lowerMat, link, bead, index }) => {
      if (bead) {
        setOpacityIfChanged(upperMat, gossamer ? 0.8 : 1);
        setOpacityIfChanged(lowerMat, (gossamer ? 0.8 : 1) * OTHER_HALF_OPACITY);
        return;
      }
      if (link) {
        const linkOp = gossamer ? 0.48 : 0.95;
        setOpacityIfChanged(upperMat, linkOp);
        setOpacityIfChanged(lowerMat, linkOp * OTHER_HALF_OPACITY);
        return;
      }
      const baseOpacity = gossamer
        ? 0.16 + (index % 2) * 0.06
        : forming
          ? 0.07 + (index % 2) * 0.03
          : 0.55 + fill * 0.4 + (index % 2) * 0.08;
      setOpacityIfChanged(upperMat, baseOpacity);
      setOpacityIfChanged(lowerMat, baseOpacity * OTHER_HALF_OPACITY);
    });
  });
  return (
    <>
      <primitive object={upper} />
      <primitive object={lower} />
    </>
  );
}

function bloomScalar(
  intro: boolean,
  reduced: boolean,
  beat: IntroBeat,
  gate: IntroBeat,
  rest: number,
  overshoot: number,
  now: number,
  world: WorldId,
) {
  if (!intro) {
    if (gate === "cube") return rest;
    const id =
      gate === "L4" ? "W4" : gate === "L3" ? "W3" : gate === "L2" ? "W2" : gate === "L1" ? "W1" : gate === "C9" ? "C9" : null;
    if (!id) return rest;
    return world === id || world === "C9" ? rest : 0;
  }
  const state = bloomState(intro, beat, gate);
  if (state.settled) return rest;
  if (!state.active) return 0;
  if (reduced) return rest;
  return bloomScale(beatLocalProgress(introElapsed(now), gate), rest, overshoot);
}

function BloomPresence({
  intro,
  reduced,
  beat,
  gate,
  rest,
  overshoot,
  world,
  children,
}: {
  intro: boolean;
  reduced: boolean;
  beat: IntroBeat;
  gate: IntroBeat;
  rest: number;
  overshoot: number;
  world: WorldId;
  children: ReactNode;
}) {
  const ref = useRef<THREE.Group>(null);
  const syncScale = (now: number) => {
    if (!ref.current) return;
    ref.current.scale.setScalar(bloomScalar(intro, reduced, beat, gate, rest, overshoot, now, world));
  };
  useLayoutEffect(() => {
    syncScale(performance.now());
  }, [beat, gate, intro, overshoot, reduced, rest, world]);
  useFrame(() => {
    syncScale(performance.now());
  });
  return <group ref={ref}>{children}</group>;
}

function ImpossibleCube({
  scale,
  opacity,
  beads,
  handed = 1,
}: {
  scale: number;
  opacity: number;
  beads?: boolean;
  handed?: 1 | -1;
}) {
  const edges = useMemo(() => {
    const s = 1.15;
    const v: [number, number, number][] = [
      [-s, -s, -s],
      [s, -s, -s],
      [s, s, -s],
      [-s, s, -s],
      [-s, -s, s],
      [s, -s, s],
      [s, s, s],
      [-s, s, s],
    ];
    const pairs: [number, number][] = [
      [0, 1],
      [1, 2],
      [2, 3],
      [3, 0],
      [4, 5],
      [5, 6],
      [6, 7],
      [7, 4],
      [0, 4],
      [1, 5],
      [2, 6],
      [3, 7],
    ];
    return { v, pairs };
  }, []);
  const faces = useMemo(() => rainbowCube(1.15), []);
  return (
    <SpinOnAxis axis={2} rate={-0.26 * handed}>
    <group scale={scale}>
      <FaceFill geometry={faces} />
      {edges.pairs.map(([a, b], i) => (
        <Line
          key={i}
          points={[new THREE.Vector3(...edges.v[a]!), new THREE.Vector3(...edges.v[b]!)]}
          color="#f4f1ea"
          lineWidth={2}
          transparent
          opacity={opacity}
        />
      ))}
      {beads
        ? WELLNESS_IDS.map((id) => {
            const v = CUBE_ENTRANCES[id];
            return (
              <mesh key={id} position={[v[0] * 1.15, v[1] * 1.15, v[2] * 1.15]}>
                <sphereGeometry args={[0.12, 12, 12]} />
                <meshBasicMaterial color="#f4f1ea" />
              </mesh>
            );
          })
        : null}
    </group>
    </SpinOnAxis>
  );
}

function Shell({ id, active, handed = 1 }: { id: WorldId; active: boolean; handed?: 1 | -1 }) {
  const r = SHELL_RADIUS[id];
  const color =
    id === "C9" ? "#d7ddd6" : id === "W1" ? "#b7c4b0" : id === "W2" ? "#8aa0ae" : id === "W3" ? "#6d8f86" : "#c9c2b0";
  const faces = useMemo(() => rainbowFromGeometry(new THREE.IcosahedronGeometry(r, 1), r * 10), [r]);
  return (
    <SpinOnAxis axis={NEST_AXIS[id]} rate={NEST_RATE[id] * handed}>
      <FaceFill geometry={faces} />
      <mesh>
        <icosahedronGeometry args={[r, 1]} />
        <meshBasicMaterial color={color} wireframe transparent opacity={active ? 0.45 : 0.16} />
      </mesh>
    </SpinOnAxis>
  );
}

function WellnessBeads({ listen = true }: { listen?: boolean }) {
  const aligned = useInstrument((s) => s.aligned);
  const world = useInstrument((s) => s.world);
  const toggle = useInstrument((s) => s.toggleWellness);
  const interactive = world === "W1";
  return (
    <group>
      {WELLNESS_IDS.map((id) => {
        const v = CUBE_ENTRANCES[id];
        const p: [number, number, number] = [v[0] * 2.35, v[1] * 2.35, v[2] * 2.35];
        const on = aligned[id];
        return (
          <mesh
            key={id}
            position={p}
            onClick={(e) => {
              e.stopPropagation();
              if (interactive && listen) toggle(id);
            }}
          >
            {on ? <octahedronGeometry args={[0.22, 0]} /> : <sphereGeometry args={[0.16, 12, 12]} />}
            <meshStandardMaterial
              color={on ? "#d7ddd6" : "#5c6560"}
              emissive={on ? "#9aa894" : "#000000"}
              emissiveIntensity={on ? 0.4 : 0}
              roughness={0.45}
            />
          </mesh>
        );
      })}
    </group>
  );
}

function TetraEdges({ handed = 1 }: { handed?: 1 | -1 }) {
  const tick = useInstrument((s) => s.tick);
  void tick;
  const overlay = currentOverlay();
  const faces = useMemo(() => rainbowTetra(6.4), []);
  return (
    <SpinOnAxis axis={0} rate={0.3 * handed}>
    <group>
      <FaceFill geometry={faces} />
      {overlay.edges.map((edge) => {
        const a = TETRA[edge.from as VertexId];
        const b = TETRA[edge.to as VertexId];
        const pts = [
          new THREE.Vector3(a[0] * 6.4, a[1] * 6.4, a[2] * 6.4),
          new THREE.Vector3(b[0] * 6.4, b[1] * 6.4, b[2] * 6.4),
        ];
        const locked = edge.kind === "locked";
        const dashed = edge.kind === "dashed-withdrawn";
        return (
          <Line
            key={`${edge.from}-${edge.to}`}
            points={pts}
            color={locked ? "#d7ddd6" : dashed ? "#9a3b12" : "#3d4440"}
            dashed={dashed}
            lineWidth={locked ? 1.8 : 1}
            transparent
            opacity={locked ? 0.9 : 0.35}
          />
        );
      })}
    </group>
    </SpinOnAxis>
  );
}

function CarryArcs() {
  const tick = useInstrument((s) => s.tick);
  void tick;
  const marks = currentCarry();
  return (
    <group>
      {marks.map((m, i) => (
        <mesh key={`${m.from}-${m.to}-${i}`} position={[0, 8.4 - i * 0.35, 0]}>
          <boxGeometry args={[m.direction === "down" ? 0.55 : 0.22, 0.08, 0.08]} />
          <meshBasicMaterial color={m.direction === "down" ? "#8aa0ae" : "#c9c2b0"} />
        </mesh>
      ))}
    </group>
  );
}

function Rain() {
  const tick = useInstrument((s) => s.tick);
  void tick;
  const points = useMemo(() => {
    const arr = new Float32Array(180);
    for (let i = 0; i < 60; i += 1) {
      arr[i * 3] = (Math.random() - 0.5) * 8;
      arr[i * 3 + 1] = Math.random() * 10;
      arr[i * 3 + 2] = (Math.random() - 0.5) * 8;
    }
    const g = new THREE.BufferGeometry();
    g.setAttribute("position", new THREE.BufferAttribute(arr, 3));
    return g;
  }, []);
  const ref = useRef<THREE.Points>(null);
  useFrame((_, dt) => {
    if (!ref.current) return;
    ref.current.position.y -= dt * 2.4;
    if (ref.current.position.y < -6) ref.current.position.y = 4;
  });
  if (!currentRain()) return null;
  return (
    <points ref={ref} geometry={points}>
      <pointsMaterial color="#9eb0a8" size={0.07} transparent opacity={0.65} />
    </points>
  );
}

function ClusterShards() {
  const tick = useInstrument((s) => s.tick);
  const world = useInstrument((s) => s.world);
  void tick;
  const ending = currentEnding();
  const shards = useMemo(
    () => WELLNESS_IDS.map((_, i) => rainbowFromGeometry(new THREE.TetrahedronGeometry(0.28, 0), i * 5)),
    [],
  );
  if (ending !== "clusterfuck" || world === "C9") return null;
  return (
    <group>
      {WELLNESS_IDS.map((id, i) => {
        const v = CUBE_ENTRANCES[id];
        return (
          <group key={id} position={[v[0] * (4 + i * 0.15), v[1] * 3.2, v[2] * (4 + i * 0.2)]}>
            <FaceFill geometry={shards[i]!} />
            <mesh>
              <tetrahedronGeometry args={[0.28, 0]} />
              <meshBasicMaterial color="#9a3b12" wireframe />
            </mesh>
          </group>
        );
      })}
    </group>
  );
}

function LiveWell() {
  const world = useInstrument((s) => s.world);
  const wellOpen = useInstrument((s) => s.wellOpen);
  const reduced = useInstrument((s) => s.reducedMotion);
  const tick = useInstrument((s) => s.tick);
  const forming = useInstrument((s) => s.formStage !== "idle");
  void tick;
  if (world === "C9" || forming) return null;
  const frame = currentFrame();
  const overlay = currentOverlay();
  return (
    <WellRig
      position={[0, 0.2, 0]}
      pose={overlay.wellPose}
      frame={frame}
      overlay={overlay}
      reducedMotion={reduced}
      open={wellOpen}
      dress={WORLD_DRESS[world]}
    />
  );
}

function IntroDriver() {
  const phase = useInstrument((s) => s.phase);
  const primed = useRef(false);
  useFrame(() => {
    if (phase === "intro") {
      const now = performance.now();
      markIntroFrame(now);
      useInstrument.getState().advanceIntro(now);
      primed.current = true;
      return;
    }
    if (primed.current) {
      resetIntroClock();
      primed.current = false;
    }
  });
  return null;
}

function CycleDriver() {
  const acc = useRef(0);
  useFrame((_, dt) => {
    const s = useInstrument.getState();
    if (!s.cyclePlaying) {
      acc.current = 0;
      return;
    }
    acc.current += dt;
    if (acc.current < (s.reducedMotion ? 0.05 : 1.8)) return;
    acc.current = 0;
    const next = s.cycleHead + 1;
    const map: WorldId[] = ["C9", "W1", "W2", "W3", "W4", "W4", "C9"];
    const w = map[next] ?? "C9";
    s.focusWorld(w);
    useInstrument.setState({ cycleHead: next, cyclePlaying: next < 6, world: w });
  });
  return null;
}

/** Smooth Fresnel + latitude-contour shader for graphic math membranes. */
const FRESNEL_VERT = /* glsl */ `
  varying vec3 vNormalW;
  varying vec3 vViewDir;
  varying vec3 vLocalPos;
  void main() {
    vLocalPos = normalize(position);
    vec4 wp = modelMatrix * vec4(position, 1.0);
    vNormalW = normalize(mat3(modelMatrix) * normal);
    vViewDir = normalize(cameraPosition - wp.xyz);
    gl_Position = projectionMatrix * viewMatrix * wp;
  }
`;

const FRESNEL_FRAG = /* glsl */ `
  uniform vec3 uColor;
  uniform vec3 uRimColor;
  uniform float uOpacity;
  uniform float uBands;
  varying vec3 vNormalW;
  varying vec3 vViewDir;
  varying vec3 vLocalPos;
  void main() {
    float ndv = abs(dot(normalize(vNormalW), normalize(vViewDir)));
    float fresnel = pow(1.0 - clamp(ndv, 0.0, 1.0), 2.2);
    float band = 0.5 + 0.5 * cos(vLocalPos.y * uBands * 3.14159265);
    float contour = smoothstep(0.92, 0.995, band) * 0.45;
    vec3 col = mix(uColor, uRimColor, fresnel * 0.85 + contour * 0.6);
    float alpha = clamp(uOpacity * (0.28 + 0.85 * fresnel + contour * 0.7), 0.0, 0.95);
    gl_FragColor = vec4(col, alpha);
  }
`;

function makeFresnelMaterial(colorHex: string, rimHex: string, opacity: number, bands: number) {
  return new THREE.ShaderMaterial({
    vertexShader: FRESNEL_VERT,
    fragmentShader: FRESNEL_FRAG,
    uniforms: {
      uColor: { value: new THREE.Color(colorHex) },
      uRimColor: { value: new THREE.Color(rimHex) },
      uOpacity: { value: opacity },
      uBands: { value: bands },
    },
    transparent: true,
    depthWrite: false,
    side: THREE.DoubleSide,
  });
}

/**
 * CDISS-style precision State Vector Visualization driven by real Local Chart + Module 37 math:
 *  - Crystal dark-glass state sphere + 3-axis coordinate reticle + equatorial degree ticks
 *  - Hero live State Vector (origin core, luminous shaft, precision needle tip, 72-pt orbital trail,
 *    and orthogonal equatorial drop-line + phase shadow projection) driven by Serrin a & Piola ∫
 *  - Sleek Module 37 Theorem 102(a) +24 emerald inward polar vs -12 coral outward equatorial vectors
 *  - Concentric Kelvin-image (#38e8a8) and damped Frobenius residual (#ff6e63) equatorial phase rings
 */
function FunnelMathOverlay({
  serrinGauge,
  kelvinSnapshot,
}: {
  serrinGauge: number;
  kelvinSnapshot: KelvinSnapshotId;
}) {
  const cageRef = useRef<THREE.Group>(null);
  const serrinRef = useRef<THREE.Group>(null);
  const residualRef = useRef<THREE.Group>(null);
  const vecGroupRef = useRef<THREE.Group>(null);
  const tipOrbRef = useRef<THREE.Mesh>(null);
  const shadowDotRef = useRef<THREE.Mesh>(null);
  const polarRefs = useRef<(THREE.Group | null)[]>([null, null]);
  const eqRefs = useRef<(THREE.Group | null)[]>([null, null, null, null]);

  const snap = KELVIN_SNAPSHOTS[kelvinSnapshot];
  const targetResFrac = snap.residualPct / 100;
  const r = 1.72;
  const targetStretch = 1 + 0.14 * Math.tanh(serrinGauge * 0.75);
  const targetSqueeze = 1 / Math.sqrt(targetStretch);
  const resistLen = r * 0.56;
  const helpLen = r * 0.28;
  const kelvinR = r * 1.18;
  const eqAngles = [0, Math.PI / 2, Math.PI, (3 * Math.PI) / 2];

  // Crystal-clear cyan/indigo state sphere membrane (no murky fill)
  const sphereMat = useMemo(() => makeFresnelMaterial("#143452", "#74e8ff", 0.34, 10.0), []);
  const kelvinMat = useMemo(() => makeFresnelMaterial("#174e42", "#5ef0ba", 0.2, 6.0), []);

  // Principal orthogonal axes + equatorial drop-line + orbital trajectory trail
  const { axesObj, dropLineObj, trailObj, trailPositions, dropPositions } = useMemo(() => {
    const axisLen = r * 1.38;
    const axisPts = [
      new THREE.Vector3(-axisLen, 0, 0), new THREE.Vector3(axisLen, 0, 0),
      new THREE.Vector3(0, -axisLen, 0), new THREE.Vector3(0, axisLen, 0),
      new THREE.Vector3(0, 0, -axisLen), new THREE.Vector3(0, 0, axisLen),
    ];
    const axisGeo = new THREE.BufferGeometry().setFromPoints(axisPts);
    const axisMat = new THREE.LineBasicMaterial({
      color: 0x3f7c99,
      transparent: true,
      opacity: 0.48,
      depthWrite: false,
    });
    const axes = new THREE.LineSegments(axisGeo, axisMat);

    // Drop-line: [tip -> equatorial shadow, origin -> equatorial shadow]
    const dPos = new Float32Array(4 * 3);
    const dGeo = new THREE.BufferGeometry();
    dGeo.setAttribute("position", new THREE.BufferAttribute(dPos, 3));
    const dMat = new THREE.LineBasicMaterial({
      color: 0x62e5ff,
      transparent: true,
      opacity: 0.72,
      depthWrite: false,
    });
    const drop = new THREE.LineSegments(dGeo, dMat);

    // 72-point fading orbital phase trail
    const trailCount = 72;
    const tPos = new Float32Array(trailCount * 3);
    const tCol = new Float32Array(trailCount * 3);
    const headCol = new THREE.Color("#88f4ff");
    const tailCol = new THREE.Color("#091a2e");
    const tmpCol = new THREE.Color();
    for (let i = 0; i < trailCount; i += 1) {
      const f = i / (trailCount - 1);
      tmpCol.lerpColors(tailCol, headCol, f * f);
      tCol[i * 3] = tmpCol.r;
      tCol[i * 3 + 1] = tmpCol.g;
      tCol[i * 3 + 2] = tmpCol.b;
    }
    const tGeo = new THREE.BufferGeometry();
    tGeo.setAttribute("position", new THREE.BufferAttribute(tPos, 3));
    tGeo.setAttribute("color", new THREE.BufferAttribute(tCol, 3));
    const tMat = new THREE.LineBasicMaterial({
      vertexColors: true,
      transparent: true,
      opacity: 0.88,
      depthWrite: false,
    });
    const trail = new THREE.Line(tGeo, tMat);

    return {
      axesObj: axes,
      dropLineObj: drop,
      trailObj: trail,
      trailPositions: tPos,
      dropPositions: dPos,
    };
  }, [r]);

  useEffect(() => {
    return () => {
      sphereMat.dispose();
      kelvinMat.dispose();
      axesObj.geometry.dispose();
      (axesObj.material as THREE.Material).dispose();
      dropLineObj.geometry.dispose();
      (dropLineObj.material as THREE.Material).dispose();
      trailObj.geometry.dispose();
      (trailObj.material as THREE.Material).dispose();
    };
  }, [axesObj, dropLineObj, kelvinMat, sphereMat, trailObj]);

  const smoothStretch = useRef(targetStretch);
  const smoothSqueeze = useRef(targetSqueeze);
  const smoothResFrac = useRef(targetResFrac);
  const phaseRef = useRef(0.65);
  const smoothTheta = useRef(Math.PI / 2 - Math.atan(serrinGauge * 0.65));
  const trailInit = useRef(false);
  const upVec = useMemo(() => new THREE.Vector3(0, 1, 0), []);
  const dirVec = useMemo(() => new THREE.Vector3(), []);
  const quat = useMemo(() => new THREE.Quaternion(), []);
  const posCol = useMemo(() => new THREE.Color("#143858"), []);
  const negCol = useMemo(() => new THREE.Color("#291c52"), []);
  const posRim = useMemo(() => new THREE.Color("#74e8ff"), []);
  const negRim = useMemo(() => new THREE.Color("#c5a8ff"), []);

  useFrame((state, delta) => {
    const dt = Math.min(delta, 0.05);
    const t = state.clock.elapsedTime;

    // Slow precision instrument rotation of the outer Kelvin/M37 cage
    if (cageRef.current) {
      cageRef.current.rotation.y += dt * 0.06;
    }

    // Smooth Serrin quadrupole deformation & polarity tint
    smoothStretch.current = THREE.MathUtils.damp(smoothStretch.current, targetStretch, 5.5, dt);
    smoothSqueeze.current = THREE.MathUtils.damp(smoothSqueeze.current, targetSqueeze, 5.5, dt);
    if (serrinRef.current) {
      serrinRef.current.scale.set(smoothStretch.current, smoothSqueeze.current, smoothStretch.current);
    }
    (sphereMat.uniforms.uColor!.value as THREE.Color).lerp(
      serrinGauge >= 0 ? posCol : negCol,
      Math.min(1, dt * 6),
    );
    (sphereMat.uniforms.uRimColor!.value as THREE.Color).lerp(
      serrinGauge >= 0 ? posRim : negRim,
      Math.min(1, dt * 6),
    );

    // Smooth Frobenius residual gauge ring scale
    smoothResFrac.current = THREE.MathUtils.damp(smoothResFrac.current, targetResFrac, 4.5, dt);
    if (residualRef.current) {
      const haloScale = 1 + 0.025 + smoothResFrac.current * 1.25;
      residualRef.current.scale.setScalar(haloScale);
    }

    // Live State Vector kinematics: polar angle θ from Serrin gauge a, azimuthal precession φ from Piola ∫
    const targetTheta = Math.PI / 2 - Math.atan(serrinGauge * 0.68);
    smoothTheta.current = THREE.MathUtils.damp(smoothTheta.current, targetTheta, 5.5, dt);
    const omega = (Math.abs(serrinGauge) < 0.08 ? 0.35 : serrinGauge * 0.85);
    phaseRef.current += dt * omega;

    const theta = smoothTheta.current;
    const phi = phaseRef.current;
    const vx = r * smoothStretch.current * Math.sin(theta) * Math.cos(phi);
    const vy = r * smoothSqueeze.current * Math.cos(theta);
    const vz = r * smoothStretch.current * Math.sin(theta) * Math.sin(phi);
    const len = Math.hypot(vx, vy, vz);

    if (vecGroupRef.current && len > 1e-4) {
      dirVec.set(vx / len, vy / len, vz / len);
      quat.setFromUnitVectors(upVec, dirVec);
      vecGroupRef.current.quaternion.copy(quat);
      vecGroupRef.current.scale.set(1, len / r, 1);
    }
    if (tipOrbRef.current) {
      tipOrbRef.current.position.set(vx, vy, vz);
    }
    if (shadowDotRef.current) {
      shadowDotRef.current.position.set(vx, 0, vz);
    }

    // Update orthogonal drop-line (tip -> equator shadow, origin -> equator shadow)
    dropPositions[0] = vx; dropPositions[1] = vy; dropPositions[2] = vz;
    dropPositions[3] = vx; dropPositions[4] = 0;  dropPositions[5] = vz;
    dropPositions[6] = 0;  dropPositions[7] = 0;  dropPositions[8] = 0;
    dropPositions[9] = vx; dropPositions[10] = 0; dropPositions[11] = vz;
    dropLineObj.geometry.attributes.position!.needsUpdate = true;

    // Update 72-point orbital trail
    const trailCount = trailPositions.length / 3;
    if (!trailInit.current) {
      for (let i = 0; i < trailCount; i += 1) {
        const backPhi = phi - (trailCount - 1 - i) * 0.035 * Math.sign(omega || 1);
        trailPositions[i * 3] = r * smoothStretch.current * Math.sin(theta) * Math.cos(backPhi);
        trailPositions[i * 3 + 1] = vy;
        trailPositions[i * 3 + 2] = r * smoothStretch.current * Math.sin(theta) * Math.sin(backPhi);
      }
      trailInit.current = true;
    } else {
      trailPositions.copyWithin(0, 3);
      const last = (trailCount - 1) * 3;
      trailPositions[last] = vx;
      trailPositions[last + 1] = vy;
      trailPositions[last + 2] = vz;
    }
    trailObj.geometry.attributes.position!.needsUpdate = true;

    // Subtle harmonic pulse on +24 / -12 Module 37 force needles
    const pulse = Math.sin(t * 2.2) * 0.035;
    polarRefs.current.forEach((g, idx) => {
      if (!g) return;
      const sign = idx === 0 ? 1 : -1;
      g.position.y = sign * (r * smoothSqueeze.current + 0.14 + resistLen * 0.5 - pulse);
    });
    eqRefs.current.forEach((g, idx) => {
      if (!g) return;
      const ang = eqAngles[idx]!;
      const dist = r * smoothStretch.current + 0.14 + helpLen * 0.5 + pulse * 0.6;
      g.position.set(Math.cos(ang) * dist, 0, Math.sin(ang) * dist);
    });
  });

  const rimAccent = serrinGauge >= 0 ? "#66e8ff" : "#c7abff";

  return (
    <group scale={3.15}>
      {/* Principal 3D coordinate axes */}
      <primitive object={axesObj} />

      {/* Crystal dark-glass State Sphere + hairline precision reticle */}
      <group ref={serrinRef}>
        <mesh material={sphereMat} renderOrder={2}>
          <sphereGeometry args={[r, 56, 36]} />
        </mesh>
        {/* Crisp equatorial ring */}
        <mesh rotation={[Math.PI / 2, 0, 0]} renderOrder={3}>
          <torusGeometry args={[r * 1.004, 0.01, 12, 128]} />
          <meshBasicMaterial color={rimAccent} transparent opacity={0.85} />
        </mesh>
        {/* Twin precision meridian rings */}
        {[0, Math.PI / 2].map((rotY, i) => (
          <mesh key={`mer-${i}`} rotation={[0, rotY, 0]} renderOrder={3}>
            <torusGeometry args={[r * 1.004, 0.007, 10, 128]} />
            <meshBasicMaterial color={rimAccent} transparent opacity={0.34} />
          </mesh>
        ))}
        {/* Subtle ±45° latitude rings */}
        {[0.7071, -0.7071].map((yFrac, i) => (
          <mesh key={`lat-${i}`} position={[0, r * yFrac, 0]} rotation={[Math.PI / 2, 0, 0]} renderOrder={3}>
            <torusGeometry args={[r * 0.7071, 0.005, 8, 96]} />
            <meshBasicMaterial color="#5ab8d6" transparent opacity={0.22} />
          </mesh>
        ))}
      </group>

      {/* Glowing Origin Node */}
      <mesh renderOrder={8}>
        <sphereGeometry args={[0.065, 20, 20]} />
        <meshBasicMaterial color="#ffffff" />
      </mesh>
      <mesh renderOrder={7}>
        <sphereGeometry args={[0.13, 20, 20]} />
        <meshBasicMaterial color="#62e5ff" transparent opacity={0.28} depthWrite={false} />
      </mesh>

      {/* HERO LIVE STATE VECTOR (shaft + precision arrowhead) */}
      <group ref={vecGroupRef} renderOrder={9}>
        <mesh position={[0, r * 0.46, 0]}>
          <cylinderGeometry args={[0.024, 0.014, r * 0.92, 20]} />
          <meshStandardMaterial
            color="#e8fdff"
            emissive="#64ecff"
            emissiveIntensity={1.15}
            roughness={0.12}
            metalness={0.2}
          />
        </mesh>
        <mesh position={[0, r * 0.96, 0]}>
          <coneGeometry args={[0.078, 0.22, 24]} />
          <meshStandardMaterial
            color="#ffffff"
            emissive="#7ef2ff"
            emissiveIntensity={1.3}
            roughness={0.1}
            metalness={0.2}
          />
        </mesh>
      </group>

      {/* Glowing State Vector Tip Orb + Equatorial Shadow Phase Dot */}
      <mesh ref={tipOrbRef} renderOrder={10}>
        <sphereGeometry args={[0.075, 20, 20]} />
        <meshBasicMaterial color="#d8fcff" />
      </mesh>
      <mesh ref={shadowDotRef} renderOrder={9}>
        <sphereGeometry args={[0.048, 16, 16]} />
        <meshBasicMaterial color="#58dfff" />
      </mesh>

      {/* Orthogonal equatorial drop-line + 72-pt fading orbital trajectory trail */}
      <primitive object={dropLineObj} />
      <primitive object={trailObj} />

      {/* Outer Module 37 + Kelvin-Image telemetry cage */}
      <group ref={cageRef}>
        {/* Module 37 Theorem 102(a): +24 RESIST / COMPRESS (sleek emerald polar needles, 2×) */}
        {[1, -1].map((sign, idx) => (
          <group
            key={`fr-${sign}`}
            ref={(el) => {
              polarRefs.current[idx] = el;
            }}
            position={[0, sign * (r * targetSqueeze + 0.14 + resistLen * 0.5), 0]}
          >
            <mesh>
              <cylinderGeometry args={[0.022, 0.022, resistLen, 20]} />
              <meshStandardMaterial
                color="#4be8ac"
                emissive="#2be09c"
                emissiveIntensity={0.95}
                roughness={0.16}
              />
            </mesh>
            <mesh
              position={[0, -sign * (resistLen * 0.5 + 0.1), 0]}
              rotation={[sign > 0 ? Math.PI : 0, 0, 0]}
            >
              <coneGeometry args={[0.088, 0.24, 24]} />
              <meshStandardMaterial
                color="#8effd4"
                emissive="#32e8a4"
                emissiveIntensity={1.1}
                roughness={0.14}
              />
            </mesh>
            <mesh
              position={[0, -sign * (resistLen * 0.5 + 0.21), 0]}
              rotation={[Math.PI / 2, 0, 0]}
            >
              <torusGeometry args={[0.19, 0.01, 12, 48]} />
              <meshBasicMaterial color="#66f5be" transparent opacity={0.85} />
            </mesh>
          </group>
        ))}

        {/* Module 37 Theorem 102(a): -12 HELP / EXTEND (sleek coral equatorial needles, 1×) */}
        {eqAngles.map((ang, i) => {
          const startR = r * targetStretch + 0.14 + helpLen * 0.5;
          return (
            <group
              key={`fh-${i}`}
              ref={(el) => {
                eqRefs.current[i] = el;
              }}
              position={[Math.cos(ang) * startR, 0, Math.sin(ang) * startR]}
              rotation={[0, -ang, -Math.PI / 2]}
            >
              <mesh>
                <cylinderGeometry args={[0.018, 0.018, helpLen, 18]} />
                <meshStandardMaterial
                  color="#ff8578"
                  emissive="#f25c4e"
                  emissiveIntensity={0.9}
                  roughness={0.16}
                />
              </mesh>
              <mesh position={[0, helpLen * 0.5 + 0.08, 0]}>
                <coneGeometry args={[0.068, 0.18, 20]} />
                <meshStandardMaterial
                  color="#ffb0a6"
                  emissive="#f5675a"
                  emissiveIntensity={1.05}
                  roughness={0.14}
                />
              </mesh>
            </group>
          );
        })}

        {/* Concentric Kelvin-image reflected phase shell + razor-crisp emerald ring */}
        <group scale={[1.1, 0.86, 1.1]}>
          <mesh material={kelvinMat} renderOrder={4}>
            <sphereGeometry args={[kelvinR, 44, 28]} />
          </mesh>
          <mesh rotation={[Math.PI / 2, 0, 0]} renderOrder={5}>
            <torusGeometry args={[kelvinR * 1.004, 0.01, 12, 128]} />
            <meshBasicMaterial color="#4be8ac" transparent opacity={0.78} />
          </mesh>
        </group>

        {/* Smoothly damped Frobenius tensor residual ring (tracks H1 12.1% -> 3.7% / H4 9.6%) */}
        <group ref={residualRef}>
          <group scale={[1.1, 0.86, 1.1]}>
            <mesh rotation={[Math.PI / 2, 0, 0]} renderOrder={6}>
              <torusGeometry args={[kelvinR * 1.008, 0.014, 12, 128]} />
              <meshBasicMaterial color="#ff7a6e" transparent opacity={0.9} />
            </mesh>
          </group>
        </group>
      </group>
    </group>
  );
}

/** Precision polar-coordinate floor reticle shown in CDISS State Vector mode. */
function MathGraphicFloor() {
  const crosshairs = useMemo(() => {
    const pts = [
      new THREE.Vector3(-24, 0, 0), new THREE.Vector3(24, 0, 0),
      new THREE.Vector3(0, 0, -24), new THREE.Vector3(0, 0, 24),
      new THREE.Vector3(-17, 0, -17), new THREE.Vector3(17, 0, 17),
      new THREE.Vector3(-17, 0, 17), new THREE.Vector3(17, 0, -17),
    ];
    const geo = new THREE.BufferGeometry().setFromPoints(pts);
    const mat = new THREE.LineBasicMaterial({
      color: 0x264860,
      transparent: true,
      opacity: 0.28,
      depthWrite: false,
    });
    return new THREE.LineSegments(geo, mat);
  }, []);

  useEffect(() => {
    return () => {
      crosshairs.geometry.dispose();
      (crosshairs.material as THREE.Material).dispose();
    };
  }, [crosshairs]);

  return (
    <group position={[0, -0.02, 0]}>
      <primitive object={crosshairs} />
      <group rotation={[Math.PI / 2, 0, 0]}>
        {[7.2, 11.2, 16.0, 22.0].map((rad, i) => (
          <mesh key={rad}>
            <torusGeometry args={[rad, i === 0 ? 0.022 : 0.014, 10, 144]} />
            <meshBasicMaterial
              color={i === 0 ? "#4be8ac" : "#2d526b"}
              transparent
              opacity={i === 0 ? 0.3 : 0.22 - i * 0.03}
              depthWrite={false}
            />
          </mesh>
        ))}
      </group>
    </group>
  );
}

export function InstrumentScene() {
  const phase = useInstrument((s) => s.phase);
  const beat = useInstrument((s) => s.beat);
  const world = useInstrument((s) => s.world);
  const reduced = useInstrument((s) => s.reducedMotion);
  const formStage = useInstrument((s) => s.formStage);
  const mathEnabled = useMathDrive((s) => s.enabled);
  const serrinGauge = useMathDrive((s) => s.serrinGauge);
  const kelvinSnapshot = useMathDrive((s) => s.kelvinSnapshot);
  const intro = phase === "intro";
  const graphicMode = !intro && mathEnabled;
  const fill = intro && beat === "fibers" ? 1 : intro ? 0.38 : graphicMode ? 0.2 : formStage === "idle" ? 0.22 : 0.12;
  // When Math Drive is active, Hopf fiber spin is driven directly by exact Serrin local Piola integral 8πaR³
  const mathEval = useMemo(() => evaluateFunnelMath(serrinGauge), [serrinGauge]);
  const mathSpin = Math.max(-3.2, Math.min(3.2, mathEval.localPiolaIntegral * 0.028));
  const spin = reduced ? 0 : mathEnabled ? (Math.abs(mathSpin) < 0.18 ? 0.18 : mathSpin) : 1.55;

  return (
    <>
      <color attach="background" args={[graphicMode ? "#04070d" : CLEAR[world]]} />
      <fog
        attach="fog"
        args={[graphicMode ? "#04070d" : FOG[world], world === "W1" ? 24 : 44, world === "W4" ? 120 : 220]}
      />
      <ambientLight intensity={graphicMode ? 0.45 : 0.7} />
      <directionalLight position={[10, 16, 10]} intensity={graphicMode ? 1.45 : 1.15} color="#f5fbff" />
      <directionalLight position={[-10, -10, -8]} intensity={graphicMode ? 0.85 : 0.55} color="#74e8ff" />
      <pointLight position={[0, 8, 6]} intensity={graphicMode ? 1.1 : 0.7} color="#8ff4ff" />
      <pointLight position={[0, -8, -4]} intensity={graphicMode ? 0.65 : 0.55} color="#4be8ac" />
      {graphicMode ? <MathGraphicFloor /> : <EquatorCut />}
      <CameraRig intro={intro} />
      <IntroDriver />
      {!intro && <CycleDriver />}
      <FiberFamily spin={spin} fill={fill} room={!intro} gossamer={graphicMode} />
      <FiberFamily spin={-spin} fill={fill} room={!intro} size={2} gossamer={graphicMode} />
      {graphicMode ? (
        <FunnelMathOverlay serrinGauge={serrinGauge} kelvinSnapshot={kelvinSnapshot} />
      ) : null}
      {!graphicMode ? (
        <>
          <EquatorialHalf invert={false}>
            <NestedWorlds
              handed={1}
              intro={intro}
              beat={beat}
              world={world}
              reduced={reduced}
            />
          </EquatorialHalf>
          <EquatorialHalf invert>
            <NestedWorlds
              handed={-1}
              intro={intro}
              beat={beat}
              world={world}
              reduced={reduced}
            />
          </EquatorialHalf>
        </>
      ) : null}
      {!intro && <FormationRig />}
    </>
  );
}

function NestedWorlds({
  handed,
  intro,
  beat,
  world,
  reduced,
}: {
  handed: 1 | -1;
  intro: boolean;
  beat: IntroBeat;
  world: WorldId;
  reduced: boolean;
}) {
  return (
    <group>
      {intro && beat === "fibers" ? (
        <mesh rotation={[Math.PI / 2, 0, 0]}>
          <torusGeometry args={[1.35, 0.045, 12, 64]} />
          <meshBasicMaterial color="#f4f1ea" />
        </mesh>
      ) : null}
      <BloomPresence intro={intro} reduced={reduced} beat={beat} gate="cube" rest={1.05} overshoot={CUBE_OVERSHOOT} world={world}>
        <ImpossibleCube scale={1} opacity={0.95} beads={intro && beat === "cube"} handed={handed} />
      </BloomPresence>
      <BloomPresence intro={intro} reduced={reduced} beat={beat} gate="L4" rest={1} overshoot={SHELL_OVERSHOOT} world={world}>
        <Shell id="W4" active={world === "W4" || beat === "L4"} handed={handed} />
      </BloomPresence>
      <BloomPresence intro={intro} reduced={reduced} beat={beat} gate="L3" rest={1} overshoot={SHELL_OVERSHOOT} world={world}>
        <Shell id="W3" active={world === "W3" || beat === "L3"} handed={handed} />
      </BloomPresence>
      <BloomPresence intro={intro} reduced={reduced} beat={beat} gate="L2" rest={1} overshoot={SHELL_OVERSHOOT} world={world}>
        <Shell id="W2" active={world === "W2" || beat === "L2"} handed={handed} />
      </BloomPresence>
      <BloomPresence intro={intro} reduced={reduced} beat={beat} gate="L1" rest={1} overshoot={SHELL_OVERSHOOT} world={world}>
        <Shell id="W1" active={world === "W1" || beat === "L1"} handed={handed} />
      </BloomPresence>
      <BloomPresence intro={intro} reduced={reduced} beat={beat} gate="C9" rest={1} overshoot={SHELL_OVERSHOOT} world={world}>
        <Shell id="C9" active={world === "C9" || beat === "C9"} handed={handed} />
      </BloomPresence>
      {!intro && <WellnessBeads listen={handed === 1} />}
      {!intro && <TetraEdges handed={handed} />}
      {!intro && <CarryArcs />}
      {!intro && <Rain />}
      {!intro && <ClusterShards />}
      {!intro && <LiveWell />}
    </group>
  );
}
