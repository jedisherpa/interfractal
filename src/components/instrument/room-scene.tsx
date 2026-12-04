import { Line } from "@react-three/drei";
import { useFrame, useThree } from "@react-three/fiber";
import { useEffect, useLayoutEffect, useMemo, useRef, type ReactNode } from "react";
import * as THREE from "three";
import { WellRig } from "@/components/game/well-rig.tsx";
import { DragonRig } from "@/components/instrument/dragon-rig.tsx";
import { MeetLatticeRig } from "@/components/instrument/meet-lattice-rig.tsx";
import { W4DaughterRig } from "@/components/instrument/w4-daughter-rig.tsx";
import { WitnessReturnRig } from "@/components/instrument/witness-return-rig.tsx";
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
import {
  evaluateCdissHopfState,
  ICOSAHEDRAL_EDGES,
  SKILL_VERTICES,
} from "@/lib/instrument/cdiss-hopf-model.ts";
import { useMathDrive } from "@/lib/instrument/math-drive.ts";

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
 * Deterministic CDISS × Icosahedral Skill Vertices × Topological Chordability × Hopf Fibration instrument.
 *
 * Synthesizes:
 * - Zero idle spinning or decorative pulsing (pure inspectable evidence)
 * - Depth Psychology (Jung): antipodal shadow cluster (−n) + linked antipodal Hopf fiber π⁻¹(−n) (linking number 1)
 * - Relevance Realization (Vervaeke): Grip β opponent processing + participatory geodesic path & Gauss-Bonnet Ω_path
 * - First-Principles (No Global Section): dual northSection & southSection anchors + e^{iφ} transition seam arc on S¹
 */
function FunnelMathOverlay() {
  const theta = useMathDrive((s) => s.theta);
  const phi = useMathDrive((s) => s.phi);
  const gamma = useMathDrive((s) => s.gamma);
  const chordThreshold = useMathDrive((s) => s.chordThreshold);
  const gripBeta = useMathDrive((s) => s.gripBeta);
  const pathIndices = useMathDrive((s) => s.pathIndices);
  const holonomyLoopActive = useMathDrive((s) => s.holonomyLoopActive);
  const focusSkillVertex = useMathDrive((s) => s.focusSkillVertex);

  const vecGroupRef = useRef<THREE.Group>(null);
  const shadowDotRef = useRef<THREE.Mesh>(null);

  const r = 1.82;
  const snap = useMemo(
    () => evaluateCdissHopfState(theta, phi, gamma, chordThreshold, gripBeta, pathIndices),
    [theta, phi, gamma, chordThreshold, gripBeta, pathIndices],
  );
  const activeSet = useMemo(() => new Set(snap.activeVertexIndices), [snap.activeVertexIndices]);
  const shadowSet = useMemo(() => new Set(snap.shadowVertexIndices), [snap.shadowVertexIndices]);

  // Crystal dark-glass State Sphere membrane
  const sphereMat = useMemo(() => makeFresnelMaterial("#112c46", "#6de4ff", 0.26, 8.0), []);

  // Static principal axes + full 30-edge icosahedral lattice (no redundant meridian tori)
  const { axesObj, icoWireObj } = useMemo(() => {
    const axisLen = r * 1.28;
    const axisPts = [
      new THREE.Vector3(-axisLen, 0, 0), new THREE.Vector3(axisLen, 0, 0),
      new THREE.Vector3(0, -axisLen, 0), new THREE.Vector3(0, axisLen, 0),
      new THREE.Vector3(0, 0, -axisLen), new THREE.Vector3(0, 0, axisLen),
    ];
    const axes = new THREE.LineSegments(
      new THREE.BufferGeometry().setFromPoints(axisPts),
      new THREE.LineBasicMaterial({
        color: 0x3b6e88,
        transparent: true,
        opacity: 0.34,
        depthWrite: false,
      }),
    );

    const icoPts: THREE.Vector3[] = [];
    for (const [u, v] of ICOSAHEDRAL_EDGES) {
      const a = SKILL_VERTICES[u]!.position;
      const b = SKILL_VERTICES[v]!.position;
      icoPts.push(new THREE.Vector3(a[0] * r, a[1] * r, a[2] * r));
      icoPts.push(new THREE.Vector3(b[0] * r, b[1] * r, b[2] * r));
    }
    const icoWire = new THREE.LineSegments(
      new THREE.BufferGeometry().setFromPoints(icoPts),
      new THREE.LineBasicMaterial({
        color: 0x4c8ca8,
        transparent: true,
        opacity: 0.18,
        depthWrite: false,
      }),
    );
    return { axesObj: axes, icoWireObj: icoWire };
  }, [r]);

  // Active topological chords (conscious emerald) + suppressed antipodal shadow chords (muted indigo-umber)
  const { activeChordsObj, shadowChordsObj } = useMemo(() => {
    const actPts: THREE.Vector3[] = [];
    for (const [u, v] of snap.activeEdges) {
      const a = SKILL_VERTICES[u]!.position;
      const b = SKILL_VERTICES[v]!.position;
      actPts.push(new THREE.Vector3(a[0] * r * 1.006, a[1] * r * 1.006, a[2] * r * 1.006));
      actPts.push(new THREE.Vector3(b[0] * r * 1.006, b[1] * r * 1.006, b[2] * r * 1.006));
    }
    const activeChords = new THREE.LineSegments(
      new THREE.BufferGeometry().setFromPoints(actPts),
      new THREE.LineBasicMaterial({
        color: 0x52f2ba,
        transparent: true,
        opacity: 0.92,
        depthWrite: false,
      }),
    );

    const shdPts: THREE.Vector3[] = [];
    for (const [u, v] of snap.shadowEdges) {
      const a = SKILL_VERTICES[u]!.position;
      const b = SKILL_VERTICES[v]!.position;
      shdPts.push(new THREE.Vector3(a[0] * r * 1.004, a[1] * r * 1.004, a[2] * r * 1.004));
      shdPts.push(new THREE.Vector3(b[0] * r * 1.004, b[1] * r * 1.004, b[2] * r * 1.004));
    }
    const shadowChords = new THREE.LineSegments(
      new THREE.BufferGeometry().setFromPoints(shdPts),
      new THREE.LineBasicMaterial({
        color: 0x9b72cf,
        transparent: true,
        opacity: 0.48,
        depthWrite: false,
      }),
    );
    return { activeChordsObj: activeChords, shadowChordsObj: shadowChords };
  }, [r, snap.activeEdges, snap.shadowEdges]);

  // Active triangular 2-simplex chord faces
  const activeFacesGeo = useMemo(() => {
    const positions: number[] = [];
    const scale = r * 1.003;
    for (const [i, j, k] of snap.activeFaces) {
      const a = SKILL_VERTICES[i]!.position;
      const b = SKILL_VERTICES[j]!.position;
      const c = SKILL_VERTICES[k]!.position;
      positions.push(
        a[0] * scale, a[1] * scale, a[2] * scale,
        b[0] * scale, b[1] * scale, b[2] * scale,
        c[0] * scale, c[1] * scale, c[2] * scale,
      );
    }
    const geo = new THREE.BufferGeometry();
    geo.setAttribute("position", new THREE.Float32BufferAttribute(positions, 3));
    geo.computeVertexNormals();
    return geo;
  }, [r, snap.activeFaces]);

  // Participatory geodesic path on S² connecting sequential clicked skill vertices
  const geodesicPathObj = useMemo(() => {
    const pts: THREE.Vector3[] = [];
    if (pathIndices.length >= 2) {
      const steps = 18;
      const pushArc = (idxA: number, idxB: number) => {
        const va = SKILL_VERTICES[idxA]?.position;
        const vb = SKILL_VERTICES[idxB]?.position;
        if (!va || !vb) return;
        const a = new THREE.Vector3(va[0], va[1], va[2]);
        const b = new THREE.Vector3(vb[0], vb[1], vb[2]);
        for (let s = 0; s <= steps; s += 1) {
          const p = a.clone().lerp(b, s / steps).normalize().multiplyScalar(r * 1.015);
          pts.push(p);
        }
      };
      for (let i = 0; i < pathIndices.length - 1; i += 1) {
        pushArc(pathIndices[i]!, pathIndices[i + 1]!);
      }
      if (pathIndices.length >= 3) {
        pushArc(pathIndices[pathIndices.length - 1]!, pathIndices[0]!);
      }
    }
    return new THREE.Line(
      new THREE.BufferGeometry().setFromPoints(pts),
      new THREE.LineBasicMaterial({
        color: 0xffd27a,
        transparent: true,
        opacity: 0.88,
        depthWrite: false,
      }),
    );
  }, [pathIndices, r]);

  // Conscious S¹ Hopf fiber π⁻¹(n), linked antipodal shadow fiber π⁻¹(−n) (linking # = 1), and e^{iφ} seam arc
  const { hopfFiberGeo, shadowFiberGeo, seamArcGeo } = useMemo(() => {
    const buildFiber = (th: number, ph: number, tubeR: number) => {
      const raw = fibreSafe(th, ph, 136);
      if (!raw || raw.length < 12) return null;
      const clamped = raw.filter((p) => Math.hypot(p[0], p[1], p[2]) < 5.5);
      if (clamped.length < 12) return null;
      const closed = clamped.length === raw.length;
      const curve = new THREE.CatmullRomCurve3(
        clamped.map((p) => new THREE.Vector3(p[0], p[1], p[2])),
        closed,
      );
      return new THREE.TubeGeometry(curve, 120, tubeR, 10, closed);
    };

    const consciousGeo = buildFiber(theta, phi, 0.017);
    const antipodalGeo = buildFiber(Math.PI - theta, (phi + Math.PI) % (2 * Math.PI), 0.012);

    // Highlighted dual-chart transition seam arc γ ∈ [0, φ] connecting northSection(θ,φ) to southSection(θ,φ)
    const normPhi = ((phi % (2 * Math.PI)) + 2 * Math.PI) % (2 * Math.PI);
    let seamGeo: THREE.BufferGeometry | null = null;
    if (normPhi > 0.06) {
      const arcPts: THREE.Vector3[] = [];
      const segs = Math.max(8, Math.round((normPhi / (2 * Math.PI)) * 64));
      for (let i = 0; i <= segs; i += 1) {
        const g = (normPhi * i) / segs;
        try {
          const p = stereographic(state(theta, phi, g));
          if (Math.hypot(p[0], p[1], p[2]) < 5.5) {
            arcPts.push(new THREE.Vector3(p[0], p[1], p[2]));
          }
        } catch {
          /* skip near pole */
        }
      }
      if (arcPts.length >= 4) {
        const curve = new THREE.CatmullRomCurve3(arcPts, false);
        seamGeo = new THREE.TubeGeometry(curve, Math.min(64, arcPts.length * 2), 0.029, 10, false);
      }
    }

    return { hopfFiberGeo: consciousGeo, shadowFiberGeo: antipodalGeo, seamArcGeo: seamGeo };
  }, [theta, phi]);

  // Orthogonal drop-line (tip -> equator shadow, origin -> equator shadow)
  const dropLineObj = useMemo(() => {
    const [bx, by, bz] = snap.basePoint;
    const vx = bx * r;
    const vy = by * r;
    const vz = bz * r;
    const pts = [
      new THREE.Vector3(vx, vy, vz), new THREE.Vector3(vx, 0, vz),
      new THREE.Vector3(0, 0, 0), new THREE.Vector3(vx, 0, vz),
    ];
    return new THREE.LineSegments(
      new THREE.BufferGeometry().setFromPoints(pts),
      new THREE.LineBasicMaterial({
        color: 0x62e5ff,
        transparent: true,
        opacity: 0.72,
        depthWrite: false,
      }),
    );
  }, [r, snap.basePoint]);

  useEffect(() => {
    return () => {
      sphereMat.dispose();
      axesObj.geometry.dispose();
      (axesObj.material as THREE.Material).dispose();
      icoWireObj.geometry.dispose();
      (icoWireObj.material as THREE.Material).dispose();
    };
  }, [axesObj, icoWireObj, sphereMat]);

  useEffect(() => {
    return () => {
      activeChordsObj.geometry.dispose();
      (activeChordsObj.material as THREE.Material).dispose();
      shadowChordsObj.geometry.dispose();
      (shadowChordsObj.material as THREE.Material).dispose();
    };
  }, [activeChordsObj, shadowChordsObj]);

  useEffect(() => () => activeFacesGeo.dispose(), [activeFacesGeo]);
  useEffect(() => {
    return () => {
      geodesicPathObj.geometry.dispose();
      (geodesicPathObj.material as THREE.Material).dispose();
    };
  }, [geodesicPathObj]);
  useEffect(() => {
    return () => {
      hopfFiberGeo?.dispose();
      shadowFiberGeo?.dispose();
      seamArcGeo?.dispose();
    };
  }, [hopfFiberGeo, seamArcGeo, shadowFiberGeo]);
  useEffect(() => {
    return () => {
      dropLineObj.geometry.dispose();
      (dropLineObj.material as THREE.Material).dispose();
    };
  }, [dropLineObj]);

  // Orient hero state vector cleanly to exact basePoint (zero idle spin!)
  const upVec = useMemo(() => new THREE.Vector3(0, 1, 0), []);
  const dirVec = useMemo(() => new THREE.Vector3(), []);
  const quat = useMemo(() => new THREE.Quaternion(), []);
  useLayoutEffect(() => {
    const [bx, by, bz] = snap.basePoint;
    if (vecGroupRef.current) {
      dirVec.set(bx, by, bz).normalize();
      quat.setFromUnitVectors(upVec, dirVec);
      vecGroupRef.current.quaternion.copy(quat);
    }
    if (shadowDotRef.current) {
      shadowDotRef.current.position.set(bx * r, 0, bz * r);
    }
  }, [dirVec, quat, r, snap.basePoint, upVec]);

  // Optional single-pass parallel-transport Holonomy Loop (runs ONLY when user clicks "Holonomy Loop")
  const loopStartPhi = useRef(phi);
  useEffect(() => {
    if (holonomyLoopActive) {
      loopStartPhi.current = useMathDrive.getState().phi;
    }
  }, [holonomyLoopActive]);

  useFrame((_, delta) => {
    if (!holonomyLoopActive) return;
    const st = useMathDrive.getState();
    const nextProgress = Math.min(1, st.holonomyLoopProgress + Math.min(delta, 0.05) * 0.22);
    const phiNow = (loopStartPhi.current + 2 * Math.PI * nextProgress) % (2 * Math.PI);
    const half = Math.sin(st.theta / 2);
    const gammaNow = (half * half * 2 * Math.PI * nextProgress) % (2 * Math.PI);
    useMathDrive.setState({
      phi: phiNow,
      gamma: gammaNow,
      holonomyLoopProgress: nextProgress,
      holonomyLoopActive: nextProgress < 1,
    });
  });

  const latY = Math.cos(theta) * r;
  const latR = Math.sin(theta) * r;

  return (
    <group scale={3.15}>
      {/* Principal 3D coordinate axes + full 30-edge icosahedron lattice */}
      <primitive object={axesObj} />
      <primitive object={icoWireObj} />

      {/* Crystal dark-glass State Sphere S² + equatorial horizon */}
      <mesh material={sphereMat} renderOrder={2}>
        <sphereGeometry args={[r, 56, 36]} />
      </mesh>
      <mesh rotation={[Math.PI / 2, 0, 0]} renderOrder={3}>
        <torusGeometry args={[r * 1.003, 0.008, 10, 128]} />
        <meshBasicMaterial color="#5ad8f0" transparent opacity={0.55} />
      </mesh>

      {/* Exact latitude circle at θ (holonomy loop Ω(θ) = π(1 − cos θ)) */}
      <mesh position={[0, latY, 0]} rotation={[Math.PI / 2, 0, 0]} renderOrder={4}>
        <torusGeometry args={[latR, 0.008, 10, 112]} />
        <meshBasicMaterial color="#f5c96b" transparent opacity={0.74} />
      </mesh>

      {/* Active Topological Chords (emerald) + Suppressed Antipodal Shadow Chords (violet-indigo) */}
      <primitive object={activeChordsObj} />
      <primitive object={shadowChordsObj} />

      {/* Participatory Geodesic Path connecting sequential clicked skill vertices */}
      {pathIndices.length >= 2 ? <primitive object={geodesicPathObj} /> : null}

      {/* Active Triangular 2-Simplex Faces */}
      {snap.activeFaces.length > 0 ? (
        <mesh geometry={activeFacesGeo} renderOrder={3}>
          <meshBasicMaterial
            color="#38e8a8"
            transparent
            opacity={0.14}
            side={THREE.DoubleSide}
            depthWrite={false}
          />
        </mesh>
      ) : null}

      {/* Exact 12 Icosahedral Skill Vertices (Conscious emerald, Nearest beacon, Antipodal Shadow hollow rings) */}
      {SKILL_VERTICES.map((v) => {
        const isNearest = v.index === snap.nearestVertex.index;
        const isAntipode = v.index === snap.antipodalVertex.index;
        const isActive = activeSet.has(v.index);
        const isShadow = shadowSet.has(v.index);
        const pos: [number, number, number] = [
          v.position[0] * r,
          v.position[1] * r,
          v.position[2] * r,
        ];
        return (
          <group key={v.id} position={pos}>
            <mesh
              renderOrder={9}
              onClick={(e) => {
                e.stopPropagation();
                focusSkillVertex(v.index);
              }}
            >
              <sphereGeometry args={[isNearest ? 0.078 : isActive ? 0.056 : isShadow ? 0.036 : 0.03, 18, 18]} />
              <meshStandardMaterial
                color={isNearest ? "#ffffff" : isActive ? "#4be8ac" : isAntipode ? "#b388eb" : isShadow ? "#7452a3" : "#3f586b"}
                emissive={isNearest ? "#64ecff" : isActive ? "#2be09c" : isAntipode ? "#8d5fd3" : isShadow ? "#4e3375" : "#142430"}
                emissiveIntensity={isNearest ? 1.2 : isActive ? 0.85 : isAntipode ? 0.9 : 0.25}
                roughness={0.2}
              />
            </mesh>
            {isNearest ? (
              <mesh rotation={[Math.PI / 2, 0, 0]} renderOrder={10}>
                <torusGeometry args={[0.13, 0.009, 10, 40]} />
                <meshBasicMaterial color="#7cf2ff" transparent opacity={0.92} />
              </mesh>
            ) : isShadow ? (
              <mesh rotation={[Math.PI / 2, 0, 0]} renderOrder={10}>
                <torusGeometry args={[isAntipode ? 0.125 : 0.088, 0.008, 10, 32]} />
                <meshBasicMaterial color={isAntipode ? "#c39bff" : "#8b68bd"} transparent opacity={0.82} />
              </mesh>
            ) : null}
          </group>
        );
      })}

      {/* Linked Antipodal Hopf Fiber π⁻¹(−n) (slate-violet, linking number 1 with conscious fiber) */}
      {shadowFiberGeo ? (
        <mesh geometry={shadowFiberGeo} renderOrder={4}>
          <meshStandardMaterial
            color="#8e6bc4"
            emissive="#64419e"
            emissiveIntensity={0.55}
            roughness={0.28}
            transparent
            opacity={0.44}
          />
        </mesh>
      ) : null}

      {/* Conscious S¹ Hopf Fiber π⁻¹(n) + Highlighted e^{iφ} Dual-Chart Seam Arc */}
      {hopfFiberGeo ? (
        <mesh geometry={hopfFiberGeo} renderOrder={5}>
          <meshStandardMaterial
            color="#f5c96b"
            emissive="#e8a848"
            emissiveIntensity={0.68}
            roughness={0.22}
            transparent
            opacity={0.72}
          />
        </mesh>
      ) : null}
      {seamArcGeo ? (
        <mesh geometry={seamArcGeo} renderOrder={7}>
          <meshStandardMaterial
            color="#ff8578"
            emissive="#f25c4e"
            emissiveIntensity={0.95}
            roughness={0.18}
          />
        </mesh>
      ) : null}

      {/* Dual Local-Chart Section Anchors on S¹: northSection (ivory-cyan) vs southSection (coral-violet) */}
      {snap.northAnchor ? (
        <mesh position={snap.northAnchor} renderOrder={9}>
          <sphereGeometry args={[0.056, 16, 16]} />
          <meshBasicMaterial color="#e6fbff" />
        </mesh>
      ) : null}
      {snap.southAnchor ? (
        <mesh position={snap.southAnchor} renderOrder={9}>
          <sphereGeometry args={[0.056, 16, 16]} />
          <meshBasicMaterial color="#ff8578" />
        </mesh>
      ) : null}

      {/* Lifted State Bead at γ on the S¹ Fiber */}
      {snap.liftedPoint ? (
        <mesh position={snap.liftedPoint} renderOrder={10}>
          <sphereGeometry args={[0.086, 20, 20]} />
          <meshStandardMaterial
            color="#ffe599"
            emissive="#f5b841"
            emissiveIntensity={1.25}
            roughness={0.14}
          />
        </mesh>
      ) : null}

      {/* Glowing Origin Node */}
      <mesh renderOrder={8}>
        <sphereGeometry args={[0.058, 18, 18]} />
        <meshBasicMaterial color="#ffffff" />
      </mesh>
      <mesh renderOrder={7}>
        <sphereGeometry args={[0.11, 18, 18]} />
        <meshBasicMaterial color="#62e5ff" transparent opacity={0.24} depthWrite={false} />
      </mesh>

      {/* HERO STATE VECTOR n = π(z) ∈ S² (single crisp cone tip, zero redundant tipOrb) */}
      <group ref={vecGroupRef} renderOrder={9}>
        <mesh position={[0, r * 0.46, 0]}>
          <cylinderGeometry args={[0.023, 0.014, r * 0.92, 20]} />
          <meshStandardMaterial
            color="#e8fdff"
            emissive="#64ecff"
            emissiveIntensity={1.15}
            roughness={0.12}
            metalness={0.2}
          />
        </mesh>
        <mesh position={[0, r * 0.955, 0]}>
          <coneGeometry args={[0.072, 0.21, 24]} />
          <meshStandardMaterial
            color="#ffffff"
            emissive="#7ef2ff"
            emissiveIntensity={1.3}
            roughness={0.1}
            metalness={0.2}
          />
        </mesh>
      </group>

      {/* Equatorial Shadow Phase Dot + Orthogonal Drop-Line */}
      <mesh ref={shadowDotRef} renderOrder={9}>
        <sphereGeometry args={[0.044, 16, 16]} />
        <meshBasicMaterial color="#58dfff" />
      </mesh>
      <primitive object={dropLineObj} />

      {/* Algorithmic 3D Hopf Dragon + 11:11 sequence clock driver */}
      <DragonRig radius={r} />
      <MeetLatticeRig radius={r} />
      <W4DaughterRig radius={r} />
      <WitnessReturnRig radius={r} />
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
      opacity: 0.24,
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
            <torusGeometry args={[rad, i === 0 ? 0.02 : 0.012, 10, 144]} />
            <meshBasicMaterial
              color={i === 0 ? "#4be8ac" : "#2d526b"}
              transparent
              opacity={i === 0 ? 0.26 : 0.18 - i * 0.03}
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
  const intro = phase === "intro";
  const graphicMode = !intro && mathEnabled;
  const fill = intro && beat === "fibers" ? 1 : intro ? 0.38 : graphicMode ? 0.14 : formStage === "idle" ? 0.22 : 0.12;
  // In CDISS × Hopf mode, ZERO arbitrary spinning: ambient Hopf fibers hold completely still as a reference lattice.
  const spin = reduced || graphicMode ? 0 : 1.55;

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
      {!graphicMode ? <FiberFamily spin={-spin} fill={fill} room={!intro} size={2} /> : null}
      {graphicMode ? <FunnelMathOverlay /> : null}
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
