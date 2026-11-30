import { useEffect, useMemo, useRef } from "react";
import { useFrame } from "@react-three/fiber";
import { Html } from "@react-three/drei";
import * as THREE from "three";
import {
  DEFAULT_LOCAL_CHART,
  sampleLocalChartField,
  type LocalChartParameters,
} from "../../lib/math/local-chart.ts";

const CYAN = "#70dce8";
const GOLD = "#f2bb65";
const LAVENDER = "#b7a2ff";
const CORAL = "#ef8a7c";

function ChartLabel({
  position,
  children,
  color = "#9cb9c3",
}: {
  position: [number, number, number];
  children: React.ReactNode;
  color?: string;
}) {
  return (
    <Html position={position} center style={{ pointerEvents: "none", userSelect: "none" }}>
      <span
        className="whitespace-nowrap rounded px-1.5 py-0.5 font-mono text-[10px]"
        style={{ color, background: "rgba(7,18,29,.78)" }}
      >
        {children}
      </span>
    </Html>
  );
}

/**
 * Subtle orthogonal local basis triad inside a chart U_i, showing that each chart
 * carries its own independent orientation with no shared global frame.
 */
function LocalFrameTriad({
  scale,
  color = CYAN,
  opacity = 0.55,
}: {
  scale: number;
  color?: string;
  opacity?: number;
}) {
  const positions = useMemo(
    () =>
      new Float32Array([
        0, 0, 0, scale, 0, 0,
        0, 0, 0, 0, scale, 0,
        0, 0, 0, 0, 0, scale,
      ]),
    [scale],
  );
  return (
    <lineSegments>
      <bufferGeometry>
        <bufferAttribute attach="attributes-position" args={[positions, 3]} />
      </bufferGeometry>
      <lineBasicMaterial color={color} transparent opacity={opacity} depthWrite={false} />
    </lineSegments>
  );
}

/**
 * Geodesic local chart ball B_R with smooth vertex colors (zero lat/lon polar pinch)
 * that gently precesses in its own local frame.
 */
function LocalChartBall({ params }: { params: LocalChartParameters }) {
  const geometry = useMemo(() => {
    const geo = new THREE.IcosahedronGeometry(params.ballRadius, 5);
    const pos = geo.attributes.position;
    const colors = new Float32Array(pos.count * 3);
    const cNeg = new THREE.Color(
      params.colorMode === "serrin-gauge"
        ? LAVENDER
        : params.colorMode === "eigenframe-defect"
          ? CORAL
          : "#1b5d73",
    );
    const cZero = new THREE.Color("#102938");
    const cPos = new THREE.Color(
      params.colorMode === "serrin-gauge"
        ? GOLD
        : params.colorMode === "eigenframe-defect"
          ? CYAN
          : GOLD,
    );
    const tmp = new THREE.Color();
    for (let i = 0; i < pos.count; i += 1) {
      const x = pos.getX(i);
      const y = pos.getY(i);
      const z = pos.getZ(i);
      const r = Math.hypot(x, y, z) || 1;
      const v = sampleLocalChartField(x / r, y / r, z / r, params);
      if (v >= 0) tmp.lerpColors(cZero, cPos, v);
      else tmp.lerpColors(cZero, cNeg, -v);
      colors[i * 3] = tmp.r;
      colors[i * 3 + 1] = tmp.g;
      colors[i * 3 + 2] = tmp.b;
    }
    geo.setAttribute("color", new THREE.BufferAttribute(colors, 3));
    return geo;
  }, [params]);

  useEffect(() => () => geometry.dispose(), [geometry]);

  return (
    <group>
      <mesh geometry={geometry}>
        <meshStandardMaterial
          vertexColors
          transparent
          opacity={0.42}
          roughness={0.38}
          metalness={0.18}
          side={THREE.DoubleSide}
          depthWrite={false}
        />
      </mesh>
      <mesh>
        <icosahedronGeometry args={[params.ballRadius * 1.003, 2]} />
        <meshBasicMaterial color={CYAN} wireframe transparent opacity={0.16} depthWrite={false} />
      </mesh>
      <LocalFrameTriad scale={params.ballRadius * 0.34} color="#8fe8f2" opacity={0.5} />
    </group>
  );
}

/**
 * Curved Hopf-twisted m = ±1 vortex filament inside U_1 (B_R).
 * Replaces any flat Euclidean straight line: it sweeps smoothly through r = 0
 * (breaking sym_z) and curves along a 3D geodesic / helical arc with torsion
 * controlled by the shift and Serrin tidal gauge.
 */
function CurvedChartFilament({
  radius,
  shift,
  gauge,
  color = GOLD,
  emissive = "#a86a1f",
  phase = 0,
  showLabel = true,
}: {
  radius: number;
  shift: number;
  gauge: number;
  color?: string;
  emissive?: string;
  phase?: number;
  showLabel?: boolean;
}) {
  const geometry = useMemo(() => {
    const pts: THREE.Vector3[] = [];
    const count = 64;
    const twist = 1.65 + 0.55 * Math.tanh(gauge * 0.5);
    for (let i = 0; i <= count; i += 1) {
      const s = (i / count) * 2 - 1; // [-1, 1]
      const absS = Math.abs(s);
      // Curved 3D Hopf-like arc passing smoothly through the origin (s = 0)
      // and bending onto a twisted spherical shell rather than a straight line.
      const theta = s * Math.PI * 0.72 + phase;
      const phi = twist * s * Math.PI * 0.62 + 0.45 * shift * Math.sin(s * Math.PI);
      const radial = radius * (0.14 * shift + 0.84 * Math.sin(absS * Math.PI * 0.5));
      const x = radial * Math.sin(theta) * Math.cos(phi) + s * radius * 0.16 * Math.cos(phase);
      const y =
        radial * Math.cos(theta) * Math.sin(phi * 0.85) +
        shift * radius * 0.22 * Math.cos(s * Math.PI * 0.65);
      const z =
        radial * Math.sin(theta) * Math.sin(phi) +
        shift * radius * 0.26 * Math.sin(s * Math.PI * 0.9 + 0.35);
      pts.push(new THREE.Vector3(x, y, z));
    }
    const curve = new THREE.CatmullRomCurve3(pts);
    return new THREE.TubeGeometry(curve, 72, Math.max(0.022, radius * 0.026), 14, false);
  }, [radius, shift, gauge, phase]);

  useEffect(() => () => geometry.dispose(), [geometry]);

  if (shift < 0.04) return null;
  return (
    <group>
      <mesh geometry={geometry}>
        <meshStandardMaterial
          color={color}
          emissive={emissive}
          emissiveIntensity={0.48}
          roughness={0.28}
          metalness={0.25}
          transparent
          opacity={Math.min(0.92, 0.38 + shift * 0.55)}
        />
      </mesh>
      {showLabel ? (
        <ChartLabel position={[radius * 0.52, shift * radius * 0.42 + 0.22, 0]} color="#f7c77e">
          curved m = ±1 filament (g_ij twist)
        </ChartLabel>
      ) : null}
    </group>
  );
}

/**
 * Frame-free 3D Serrin harmonic tidal quadrupole p_harm = (a/2)(x'² + y'² - 2z'²)
 * rendered as a curved geodesic spherical-harmonic shell inside U_1's tilted local
 * frame (replacing any flat horizontal plane locked to a global vertical axis).
 */
function SerrinTidalShell({ radius, gauge }: { radius: number; gauge: number }) {
  const geometry = useMemo(() => {
    const geo = new THREE.IcosahedronGeometry(radius * 0.64, 3);
    const pos = geo.attributes.position;
    const amp = 0.16 * Math.tanh(gauge * 0.6);
    for (let i = 0; i < pos.count; i += 1) {
      const x = pos.getX(i);
      const y = pos.getY(i);
      const z = pos.getZ(i);
      const r = Math.hypot(x, y, z) || 1;
      const ux = x / r;
      const uy = y / r;
      const uz = z / r;
      // Spherical harmonic Y_20 quadrupole in the chart's own local coordinates
      const quad = ux * ux + uy * uy - 2 * uz * uz;
      const scale = 1 + amp * quad;
      pos.setXYZ(i, x * scale, y * scale, z * scale);
    }
    geo.computeVertexNormals();
    return geo;
  }, [radius, gauge]);

  useEffect(() => () => geometry.dispose(), [geometry]);

  if (Math.abs(gauge) < 0.05) return null;
  return (
    <mesh geometry={geometry} rotation={[0.52, 0.34, -0.41]}>
      <meshBasicMaterial
        color={gauge >= 0 ? GOLD : LAVENDER}
        wireframe
        transparent
        opacity={Math.min(0.36, 0.11 + Math.abs(gauge) * 0.09)}
        depthWrite={false}
      />
    </mesh>
  );
}

/**
 * Boundary energy-flux arrows arrayed isotropically around ∂B_R (icosahedral vertices,
 * no global polar clustering) showing inflow (gold) vs outflow (cyan).
 */
function BoundaryFluxArrows({
  radius,
  inflow,
}: {
  radius: number;
  inflow: number;
}) {
  const netRate = inflow - 1;
  const inward = netRate >= 0;
  const color = inward ? GOLD : CYAN;
  const strength = Math.min(1, Math.abs(netRate) / 14);
  const dirs = useMemo(() => {
    const phi = (1 + Math.sqrt(5)) / 2;
    const raw: [number, number, number][] = [
      [1, phi, 0],
      [-1, phi, 0],
      [1, -phi, 0],
      [-1, -phi, 0],
      [0, 1, phi],
      [0, -1, phi],
      [0, 1, -phi],
      [0, -1, -phi],
      [phi, 0, 1],
      [-phi, 0, 1],
      [phi, 0, -1],
      [-phi, 0, -1],
    ];
    return raw.map(([x, y, z]) => new THREE.Vector3(x, y, z).normalize());
  }, []);

  if (Math.abs(netRate) < 0.15) return null;

  return (
    <group>
      {dirs.map((dir, i) => {
        const outerPos = dir.clone().multiplyScalar(radius * (1.22 + strength * 0.14));
        const targetDir = inward ? dir.clone().negate() : dir.clone();
        const quat = new THREE.Quaternion().setFromUnitVectors(
          new THREE.Vector3(0, 1, 0),
          targetDir,
        );
        const len = radius * (0.18 + strength * 0.12);
        return (
          <group key={i} position={[outerPos.x, outerPos.y, outerPos.z]} quaternion={quat}>
            <mesh position={[0, -len * 0.35, 0]}>
              <cylinderGeometry args={[0.016, 0.016, len * 0.7, 8]} />
              <meshBasicMaterial color={color} transparent opacity={0.78} />
            </mesh>
            <mesh position={[0, len * 0.12, 0]}>
              <coneGeometry args={[0.048, len * 0.42, 10]} />
              <meshBasicMaterial color={color} transparent opacity={0.92} />
            </mesh>
          </group>
        );
      })}
    </group>
  );
}

/**
 * Independent rotating & orbiting neighbor charts (U₂, U₃).
 * Each chart carries its own tilted SO(3) local frame, precesses independently around B_R
 * on non-coplanar tilted orbits, and bends its own local vortex filament under the
 * transition rotation g_ij on the overlap U₁ ∩ U_i.
 */
function RotatingNeighborCharts({
  radius,
  shift,
  gauge,
}: {
  radius: number;
  shift: number;
  gauge: number;
}) {
  const u2OrbitRef = useRef<THREE.Group>(null);
  const u2FrameRef = useRef<THREE.Group>(null);
  const u3OrbitRef = useRef<THREE.Group>(null);
  const u3FrameRef = useRef<THREE.Group>(null);

  useFrame((_, delta) => {
    const dt = Math.min(delta, 0.05);
    // U₂ and U₃ orbit on tilted, non-coplanar paths and precess in independent local frames
    if (u2OrbitRef.current) {
      u2OrbitRef.current.rotation.y += dt * 0.22;
      u2OrbitRef.current.rotation.z += dt * 0.07;
    }
    if (u2FrameRef.current) {
      u2FrameRef.current.rotation.x += dt * 0.42;
      u2FrameRef.current.rotation.y -= dt * 0.28;
    }
    if (u3OrbitRef.current) {
      u3OrbitRef.current.rotation.y -= dt * 0.18;
      u3OrbitRef.current.rotation.x += dt * 0.09;
    }
    if (u3FrameRef.current) {
      u3FrameRef.current.rotation.z += dt * 0.36;
      u3FrameRef.current.rotation.y += dt * 0.31;
    }
  });

  const r2 = radius * 0.68;
  const r3 = radius * 0.62;

  return (
    <group>
      {/* Neighbor chart U₂ on an inclined orbital plane */}
      <group ref={u2OrbitRef} rotation={[0.38, 0.2, -0.26]}>
        <group position={[radius * 1.18, radius * 0.28, -radius * 0.38]}>
          <group ref={u2FrameRef} rotation={[0.72, -0.45, 0.58]}>
            <mesh>
              <icosahedronGeometry args={[r2, 2]} />
              <meshBasicMaterial
                color={CYAN}
                wireframe
                transparent
                opacity={0.18}
                depthWrite={false}
              />
            </mesh>
            <LocalFrameTriad scale={r2 * 0.45} color={CYAN} opacity={0.65} />
            <CurvedChartFilament
              radius={r2 * 0.92}
              shift={shift}
              gauge={gauge}
              color="#9be9f2"
              emissive="#1e6f7d"
              phase={0.85}
              showLabel={false}
            />
          </group>
          <ChartLabel position={[0, r2 + 0.16, 0]} color="#89d8de">
            U₂ · g₁₂
          </ChartLabel>
        </group>
      </group>

      {/* Neighbor chart U₃ on a distinct counter-inclined orbital plane */}
      <group ref={u3OrbitRef} rotation={[-0.44, -0.35, 0.32]}>
        <group position={[-radius * 1.12, -radius * 0.32, radius * 0.46]}>
          <group ref={u3FrameRef} rotation={[-0.64, 0.82, -0.48]}>
            <mesh>
              <icosahedronGeometry args={[r3, 2]} />
              <meshBasicMaterial
                color={LAVENDER}
                wireframe
                transparent
                opacity={0.18}
                depthWrite={false}
              />
            </mesh>
            <LocalFrameTriad scale={r3 * 0.45} color={LAVENDER} opacity={0.65} />
            <CurvedChartFilament
              radius={r3 * 0.92}
              shift={shift}
              gauge={-gauge}
              color="#d4c4ff"
              emissive="#5c4299"
              phase={-1.05}
              showLabel={false}
            />
          </group>
          <ChartLabel position={[0, -r3 - 0.16, 0]} color="#c7b5ff">
            U₃ · g₁₃
          </ChartLabel>
        </group>
      </group>
    </group>
  );
}

export function LocalChartScene({
  params = DEFAULT_LOCAL_CHART,
}: {
  params?: LocalChartParameters;
}) {
  const netRate = params.boundaryFluxInflow - 1;
  const chartGroupRef = useRef<THREE.Group>(null);

  useFrame((_, delta) => {
    const dt = Math.min(delta, 0.05);
    // Gentle non-axial precession of U₁'s local chart frame so no global vertical axis is privileged
    if (chartGroupRef.current) {
      chartGroupRef.current.rotation.y += dt * 0.11;
      chartGroupRef.current.rotation.x += dt * 0.045;
    }
  });

  return (
    <group>
      <group ref={chartGroupRef} rotation={[0.24, -0.18, 0.14]}>
        <LocalChartBall params={params} />
        <SerrinTidalShell radius={params.ballRadius} gauge={params.serrinGauge} />
        <CurvedChartFilament
          radius={params.ballRadius}
          shift={params.axisCrossingShift}
          gauge={params.serrinGauge}
        />
        <BoundaryFluxArrows radius={params.ballRadius} inflow={params.boundaryFluxInflow} />
      </group>
      {params.showNeighbors ? (
        <RotatingNeighborCharts
          radius={params.ballRadius}
          shift={params.axisCrossingShift}
          gauge={params.serrinGauge}
        />
      ) : null}
      <ChartLabel position={[0, params.ballRadius * 1.18, 0]} color="#e7f3f7">
        local ball B_R (zero global section)
      </ChartLabel>
      <ChartLabel
        position={[0, -params.ballRadius * 1.34, 0]}
        color={netRate >= 0 ? GOLD : CYAN}
      >
        ∂B_R flux: dE/dt = {netRate >= 0 ? "+" : ""}
        {netRate.toFixed(1)}× |diss|
      </ChartLabel>
    </group>
  );
}
