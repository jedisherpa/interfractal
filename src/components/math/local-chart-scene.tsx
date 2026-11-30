import { useEffect, useMemo } from "react";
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
 * Geodesic local chart ball B_R with smooth vertex colors (no lat/lon polar pinch!).
 */
function LocalChartBall({ params }: { params: LocalChartParameters }) {
  const geometry = useMemo(() => {
    // Icosahedron detail=5 gives a smooth isotropic geodesic sphere with zero polar pinch.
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
          opacity={0.44}
          roughness={0.38}
          metalness={0.18}
          side={THREE.DoubleSide}
          depthWrite={false}
        />
      </mesh>
      {/* Isotropic geodesic mesh — visibly no pinned North–South spindle */}
      <mesh>
        <icosahedronGeometry args={[params.ballRadius * 1.003, 2]} />
        <meshBasicMaterial color={CYAN} wireframe transparent opacity={0.16} depthWrite={false} />
      </mesh>
    </group>
  );
}

/**
 * Smooth axis-crossing m = ±1 streamtube ribbon sweeping directly through the center r = 0
 * (breaking rigid sym_z = True and demonstrating that r = 0 has no artificial wall).
 */
function AxisCrossingRibbon({
  radius,
  shift,
}: {
  radius: number;
  shift: number;
}) {
  const geometry = useMemo(() => {
    const pts: THREE.Vector3[] = [];
    const count = 48;
    for (let i = 0; i <= count; i += 1) {
      const s = (i / count) * 2 - 1; // [-1, 1]
      const x = s * radius * 1.18;
      // Asymmetric S-curve crossing straight through x=0, z=0 with sym_z broken
      const y = shift * radius * (0.38 * Math.cos(s * Math.PI * 0.5) + 0.14 * s);
      const z = shift * radius * (0.28 * Math.sin(s * Math.PI * 0.85));
      pts.push(new THREE.Vector3(x, y, z));
    }
    const curve = new THREE.CatmullRomCurve3(pts);
    return new THREE.TubeGeometry(curve, 64, Math.max(0.028, radius * 0.032), 14, false);
  }, [radius, shift]);

  useEffect(() => () => geometry.dispose(), [geometry]);

  if (shift < 0.04) return null;
  return (
    <group>
      <mesh geometry={geometry}>
        <meshStandardMaterial
          color={GOLD}
          emissive="#a86a1f"
          emissiveIntensity={0.45}
          roughness={0.28}
          metalness={0.25}
          transparent
          opacity={Math.min(0.92, 0.35 + shift * 0.6)}
        />
      </mesh>
      <ChartLabel position={[radius * 0.95, shift * radius * 0.45 + 0.18, 0]} color="#f7c77e">
        m = ±1 crosses center (sym_z off)
      </ChartLabel>
    </group>
  );
}

/**
 * Serrin harmonic tidal saddle p_harm = (a/2)(x² + y² - 2z²) rendered inside B_R.
 */
function SerrinSaddleMesh({ radius, gauge }: { radius: number; gauge: number }) {
  const geometry = useMemo(() => {
    const segs = 28;
    const geo = new THREE.PlaneGeometry(radius * 1.35, radius * 1.35, segs, segs);
    const pos = geo.attributes.position;
    for (let i = 0; i < pos.count; i += 1) {
      const x = pos.getX(i);
      const z = pos.getY(i);
      const r2 = x * x + z * z;
      const clamp = Math.exp(-r2 / (radius * radius * 0.85));
      // Hyperbolic saddle height scaled by Serrin gauge a
      const y = 0.22 * gauge * ((x * x - z * z) / Math.max(radius, 0.4)) * clamp;
      pos.setXYZ(i, x, y, z);
    }
    geo.computeVertexNormals();
    return geo;
  }, [radius, gauge]);

  useEffect(() => () => geometry.dispose(), [geometry]);

  if (Math.abs(gauge) < 0.05) return null;
  return (
    <mesh geometry={geometry}>
      <meshBasicMaterial
        color={gauge >= 0 ? GOLD : LAVENDER}
        wireframe
        transparent
        opacity={Math.min(0.42, 0.12 + Math.abs(gauge) * 0.1)}
        depthWrite={false}
      />
    </mesh>
  );
}

/**
 * Boundary energy-flux arrows arrayed around ∂B_R showing inflow (gold) vs outflow (cyan).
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
 * Overlapping neighboring local chart balls demonstrating chart-to-chart transition overlaps.
 */
function NeighborCharts({ radius }: { radius: number }) {
  const n1Pos: [number, number, number] = [radius * 1.18, radius * 0.32, -radius * 0.48];
  const n2Pos: [number, number, number] = [-radius * 1.12, -radius * 0.38, radius * 0.52];
  return (
    <group>
      <group position={n1Pos}>
        <mesh>
          <icosahedronGeometry args={[radius * 0.72, 2]} />
          <meshBasicMaterial color={CYAN} wireframe transparent opacity={0.14} depthWrite={false} />
        </mesh>
        <ChartLabel position={[0, radius * 0.82, 0]} color="#89d8de">
          neighbor chart U₂
        </ChartLabel>
      </group>
      <group position={n2Pos}>
        <mesh>
          <icosahedronGeometry args={[radius * 0.66, 2]} />
          <meshBasicMaterial
            color={LAVENDER}
            wireframe
            transparent
            opacity={0.14}
            depthWrite={false}
          />
        </mesh>
        <ChartLabel position={[0, -radius * 0.76, 0]} color="#c7b5ff">
          neighbor chart U₃
        </ChartLabel>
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
  return (
    <group>
      <LocalChartBall params={params} />
      <SerrinSaddleMesh radius={params.ballRadius} gauge={params.serrinGauge} />
      <AxisCrossingRibbon radius={params.ballRadius} shift={params.axisCrossingShift} />
      <BoundaryFluxArrows radius={params.ballRadius} inflow={params.boundaryFluxInflow} />
      {params.showNeighbors ? <NeighborCharts radius={params.ballRadius} /> : null}
      <ChartLabel position={[0, params.ballRadius * 1.16, 0]} color="#e7f3f7">
        local ball B_R (no global pole)
      </ChartLabel>
      <ChartLabel
        position={[0, -params.ballRadius * 1.18, 0]}
        color={netRate >= 0 ? GOLD : CYAN}
      >
        ∂B_R flux: dE/dt = {netRate >= 0 ? "+" : ""}
        {netRate.toFixed(1)}× |diss|
      </ChartLabel>
    </group>
  );
}
