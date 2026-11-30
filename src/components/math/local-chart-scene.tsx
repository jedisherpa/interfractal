import { useEffect, useMemo, useRef } from "react";
import { useFrame } from "@react-three/fiber";
import { Html } from "@react-three/drei";
import * as THREE from "three";
import {
  DEFAULT_LOCAL_CHART,
  KELVIN_SNAPSHOTS,
  sampleLocalChartField,
  type KelvinSnapshotId,
  type LocalChartParameters,
} from "../../lib/math/local-chart.ts";

const CYAN = "#70dce8";
const GOLD = "#f2bb65";
const LAVENDER = "#b7a2ff";
const CORAL = "#ef8a7c";
const EMERALD = "#5fd3a4";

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
 * Subtle orthogonal local basis triad inside a chart U_i, showing each chart's
 * independent local SO(3) orientation.
 */
function LocalFrameTriad({
  scale,
  color = CYAN,
  opacity = 0.5,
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
 * Exact stereographic projection of a single closed Hopf fiber S¹ ⊂ S³ → ℝ³
 * over base point (eta, xi) ∈ S². Every pair of distinct fibers has exact
 * linking number ±1, forming mutually linked Villarceau circles.
 */
function buildHopfFiberGeometry(
  eta: number,
  xi: number,
  scale: number,
  tubeRadius: number,
  segments = 64,
): THREE.TubeGeometry {
  const pts: THREE.Vector3[] = [];
  const cosH = Math.cos(eta * 0.5);
  const sinH = Math.sin(eta * 0.5);
  for (let i = 0; i < segments; i += 1) {
    const t = (i / segments) * Math.PI * 2;
    const a = cosH * Math.cos(t + xi * 0.5);
    const b = cosH * Math.sin(t + xi * 0.5);
    const c = sinH * Math.cos(t - xi * 0.5);
    const d = sinH * Math.sin(t - xi * 0.5);
    const denom = Math.max(0.32, 1 - d);
    pts.push(new THREE.Vector3((a / denom) * scale, (c / denom) * scale, (b / denom) * scale));
  }
  const curve = new THREE.CatmullRomCurve3(pts, true, "centripetal");
  return new THREE.TubeGeometry(curve, segments, tubeRadius, 10, true);
}

/**
 * Geodesic local chart ball B_R with smooth vertex colors and isotropic triangulation.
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
          opacity={0.38}
          roughness={0.38}
          metalness={0.18}
          side={THREE.DoubleSide}
          depthWrite={false}
        />
      </mesh>
      <mesh>
        <icosahedronGeometry args={[params.ballRadius * 1.003, 2]} />
        <meshBasicMaterial color={CYAN} wireframe transparent opacity={0.15} depthWrite={false} />
      </mesh>
      <LocalFrameTriad scale={params.ballRadius * 0.3} color="#8fe8f2" opacity={0.45} />
    </group>
  );
}

/**
 * Mutually linked closed Hopf fiber bundle (stereographically projected Villarceau circles
 * with linking number 1) weaving smoothly through and around the local chart ball.
 */
function LinkedHopfBundle({
  radius,
  shift,
  gauge,
  primaryColor = GOLD,
  secondaryColor = "#f8d99b",
  emissive = "#8f5616",
  fiberCount = 6,
  phaseOffset = 0,
  showLabel = true,
}: {
  radius: number;
  shift: number;
  gauge: number;
  primaryColor?: string;
  secondaryColor?: string;
  emissive?: string;
  fiberCount?: number;
  phaseOffset?: number;
  showLabel?: boolean;
}) {
  const fibers = useMemo(() => {
    const scale = radius * 0.44;
    const tubeR = Math.max(0.011, radius * 0.013);
    const etaOuter = 0.92 + 0.14 * Math.tanh(gauge * 0.5);
    const etaInner = 0.52 + 0.08 * shift;
    const list: { geo: THREE.TubeGeometry; inner: boolean }[] = [];

    for (let i = 0; i < fiberCount; i += 1) {
      const xi = phaseOffset + (i / fiberCount) * Math.PI * 2;
      list.push({
        geo: buildHopfFiberGeometry(etaOuter, xi, scale, tubeR, 60),
        inner: false,
      });
    }
    const innerCount = Math.max(2, Math.floor(fiberCount / 2));
    for (let i = 0; i < innerCount; i += 1) {
      const xi = phaseOffset + ((i + 0.5) / innerCount) * Math.PI * 2;
      list.push({
        geo: buildHopfFiberGeometry(etaInner, xi, scale * 0.88, tubeR * 0.88, 52),
        inner: true,
      });
    }
    return list;
  }, [radius, shift, gauge, fiberCount, phaseOffset]);

  useEffect(() => {
    return () => {
      for (const f of fibers) f.geo.dispose();
    };
  }, [fibers]);

  if (shift < 0.04) return null;

  const tiltX = 0.35 * shift;
  const tiltZ = -0.28 * shift + 0.12 * Math.tanh(gauge * 0.6);
  const opacity = Math.min(0.92, 0.42 + shift * 0.5);

  return (
    <group rotation={[tiltX, phaseOffset * 0.4, tiltZ]}>
      {fibers.map((fiber, idx) => (
        <mesh key={idx} geometry={fiber.geo}>
          <meshStandardMaterial
            color={fiber.inner ? secondaryColor : primaryColor}
            emissive={emissive}
            emissiveIntensity={fiber.inner ? 0.55 : 0.38}
            roughness={0.26}
            metalness={0.3}
            transparent
            opacity={opacity}
          />
        </mesh>
      ))}
      {showLabel ? (
        <ChartLabel position={[radius * 0.6, radius * 0.42, 0]} color="#f7c77e">
          linked Hopf fibers (m = ±1)
        </ChartLabel>
      ) : null}
    </group>
  );
}

/**
 * Curved 3D Serrin harmonic tidal quadrupole p_harm = (a/2)(x'² + y'² - 2z'²)
 * rendered as a geodesic spherical-harmonic shell inside U₁'s local frame.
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
        opacity={Math.min(0.32, 0.1 + Math.abs(gauge) * 0.08)}
        depthWrite={false}
      />
    </mesh>
  );
}

/**
 * Boundary energy-flux arrows arrayed isotropically around ∂B_R (icosahedral vertices)
 * showing inflow (gold) vs outflow (cyan).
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
 * Independent orbiting & precessing neighbor charts (U₂, U₃), each carrying its own
 * tilted SO(3) local frame and linked Hopf fiber bundle transformed by g₁₂ / g₁₃.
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
            <LocalFrameTriad scale={r2 * 0.4} color={CYAN} opacity={0.6} />
            <LinkedHopfBundle
              radius={r2 * 0.94}
              shift={shift}
              gauge={gauge}
              primaryColor="#8be7f2"
              secondaryColor="#d2f8fc"
              emissive="#1a6c7a"
              fiberCount={4}
              phaseOffset={0.65}
              showLabel={false}
            />
          </group>
          <ChartLabel position={[0, r2 + 0.16, 0]} color="#89d8de">
            U₂ · g₁₂
          </ChartLabel>
        </group>
      </group>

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
            <LocalFrameTriad scale={r3 * 0.4} color={LAVENDER} opacity={0.6} />
            <LinkedHopfBundle
              radius={r3 * 0.94}
              shift={shift}
              gauge={-gauge}
              primaryColor="#c6b4ff"
              secondaryColor="#e8e0ff"
              emissive="#543b91"
              fiberCount={4}
              phaseOffset={-0.85}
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

/**
 * Module 35 concentric nested dyadic screening shells (B_r ⊂ B_{2r} ⊂ B_{4r}).
 * Visually shows 4⁻ᵏ / 16⁻ᵏ geometric screening: the immediate neighbor annulus
 * B_{2r} \ B_r carries the dominant tidal glow while outer shell B_{4r} \ B_{2r}
 * attenuates sharply inward.
 */
function NestedScreeningShells({
  radius,
  gauge,
}: {
  radius: number;
  gauge: number;
}) {
  const r2 = radius * 1.44;
  const r4 = radius * 1.88;
  const tideIntensity = Math.min(1, 0.35 + Math.abs(gauge) * 0.3);
  const tideColor = gauge >= 0 ? GOLD : LAVENDER;

  return (
    <group>
      {/* Immediate neighbor annulus B_{2r} \ B_r — dominant tidal source */}
      <mesh>
        <icosahedronGeometry args={[r2, 3]} />
        <meshBasicMaterial
          color={tideColor}
          wireframe
          transparent
          opacity={0.075 + tideIntensity * 0.085}
          depthWrite={false}
        />
      </mesh>
      <mesh>
        <icosahedronGeometry args={[r2 * 0.996, 3]} />
        <meshStandardMaterial
          color={tideColor}
          emissive={gauge >= 0 ? "#8a5a18" : "#4a3880"}
          emissiveIntensity={0.22 * tideIntensity}
          transparent
          opacity={0.045 + tideIntensity * 0.035}
          side={THREE.DoubleSide}
          depthWrite={false}
        />
      </mesh>

      {/* Outer dyadic shell B_{4r} \ B_{2r} — geometrically screened (4⁻² / 16⁻¹) */}
      <mesh>
        <icosahedronGeometry args={[r4, 2]} />
        <meshBasicMaterial
          color={CYAN}
          wireframe
          transparent
          opacity={0.055}
          depthWrite={false}
        />
      </mesh>
    </group>
  );
}

/**
 * Module 37 · 3D WebGL Layer:
 * 1) Theorem 102(a) 2:1 directional asymmetry (M ∈ [-12, +24] in -2 ωᵀ T ω):
 *    Emerald inward compression vectors (+24, 2× length) along the polar axis vs.
 *    Coral outward extension-assist vectors (-12, 1× length) around the equatorial plane.
 * 2) Kelvin-image reflected quadrupole shell across ∂B_r + Frobenius tensor residual halo
 *    whose radial gap & opacity track the true DNS residual (12.1% / 3.7% / 9.6%).
 */
function Module37KelvinLayer({
  radius,
  snapshotId,
}: {
  radius: number;
  snapshotId: KelvinSnapshotId;
}) {
  const snap = KELVIN_SNAPSHOTS[snapshotId];
  const resFrac = snap.residualPct / 100; // 0.121, 0.037, or 0.096
  const resistLen = radius * 0.54; // 2× length (+24 resist/compress)
  const helpLen = radius * 0.27; // 1× length (-12 help/extend)
  const kelvinR = radius * 1.18;
  // Residual halo gap scales directly with true Frobenius residual
  const residualR = kelvinR * (1 + 0.04 + resFrac * 0.95);

  const helpAngles = [0, Math.PI / 2, Math.PI, (3 * Math.PI) / 2];

  return (
    <group>
      {/* +24 RESIST / COMPRESS (2× leverage): bold emerald inward arrows along ±Y polar axis */}
      {[1, -1].map((sign) => (
        <group key={`resist-${sign}`} position={[0, sign * (radius * 1.06 + resistLen * 0.5), 0]}>
          <mesh>
            <cylinderGeometry args={[0.02, 0.02, resistLen, 12]} />
            <meshBasicMaterial color={EMERALD} transparent opacity={0.9} />
          </mesh>
          <mesh
            position={[0, -sign * (resistLen * 0.5 + 0.06), 0]}
            rotation={[sign > 0 ? Math.PI : 0, 0, 0]}
          >
            <coneGeometry args={[0.065, 0.16, 14]} />
            <meshBasicMaterial color={EMERALD} />
          </mesh>
        </group>
      ))}

      {/* −12 HELP / EXTEND (1× leverage): coral outward arrows around equatorial ring */}
      {helpAngles.map((ang, idx) => {
        const startR = radius * 1.02 + helpLen * 0.5;
        return (
          <group
            key={`help-${idx}`}
            position={[Math.cos(ang) * startR, 0, Math.sin(ang) * startR]}
            rotation={[0, -ang, -Math.PI / 2]}
          >
            <mesh>
              <cylinderGeometry args={[0.015, 0.015, helpLen, 10]} />
              <meshBasicMaterial color={CORAL} transparent opacity={0.85} />
            </mesh>
            <mesh position={[0, helpLen * 0.5 + 0.045, 0]}>
              <coneGeometry args={[0.048, 0.11, 12]} />
              <meshBasicMaterial color={CORAL} />
            </mesh>
          </group>
        );
      })}

      {/* Kelvin-image reflected quadrupole shell (Π°_Kelvin across ∂B_r) */}
      <mesh scale={[1.12, 0.82, 1.12]}>
        <icosahedronGeometry args={[kelvinR, 3]} />
        <meshBasicMaterial
          color={EMERALD}
          wireframe
          transparent
          opacity={0.16}
          depthWrite={false}
        />
      </mesh>

      {/* True Frobenius tensor residual halo (‖Π_rem° − Π_Kelvin°‖_F / ‖Π_rem°‖_F) */}
      <mesh scale={[1.12, 0.82, 1.12]}>
        <icosahedronGeometry args={[residualR, 2]} />
        <meshBasicMaterial
          color={CORAL}
          wireframe
          transparent
          opacity={0.14 + resFrac * 1.4}
          depthWrite={false}
        />
      </mesh>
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
  const showKelvin = params.showKelvinAsymmetry ?? true;
  const kelvinSnapId: KelvinSnapshotId = params.kelvinSnapshot ?? "h1-080";
  const kelvinSnap = KELVIN_SNAPSHOTS[kelvinSnapId];

  useFrame((_, delta) => {
    const dt = Math.min(delta, 0.05);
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
        <LinkedHopfBundle
          radius={params.ballRadius}
          shift={params.axisCrossingShift}
          gauge={params.serrinGauge}
        />
        <BoundaryFluxArrows radius={params.ballRadius} inflow={params.boundaryFluxInflow} />
        {showKelvin ? (
          <Module37KelvinLayer radius={params.ballRadius} snapshotId={kelvinSnapId} />
        ) : null}
        {params.showNeighbors ? (
          <NestedScreeningShells radius={params.ballRadius} gauge={params.serrinGauge} />
        ) : null}
      </group>
      {params.showNeighbors ? (
        <RotatingNeighborCharts
          radius={params.ballRadius}
          shift={params.axisCrossingShift}
          gauge={params.serrinGauge}
        />
      ) : null}
      <ChartLabel position={[0, params.ballRadius * 1.18, 0]} color="#e7f3f7">
        local chart B_r
      </ChartLabel>
      {showKelvin ? (
        <>
          <ChartLabel position={[0, params.ballRadius * 1.66, 0]} color={EMERALD}>
            +24 resist (2×) · Kelvin Rem {kelvinSnap.residualPct.toFixed(1)}% ({kelvinSnap.label})
          </ChartLabel>
          <ChartLabel position={[params.ballRadius * 1.48, 0.08, 0]} color={CORAL}>
            −12 help (1×)
          </ChartLabel>
        </>
      ) : null}
      {params.showNeighbors ? (
        <>
          <ChartLabel
            position={[-params.ballRadius * 1.25, params.ballRadius * 0.92, 0]}
            color="#f5ca82"
          >
            B_2r (93.3–99.7% tide)
          </ChartLabel>
          <ChartLabel
            position={[params.ballRadius * 1.48, -params.ballRadius * 1.12, 0]}
            color="#88cdd6"
          >
            B_4r (screened · 16⁻¹)
          </ChartLabel>
        </>
      ) : null}
      <ChartLabel
        position={[0, -params.ballRadius * 1.34, 0]}
        color={netRate >= 0 ? GOLD : CYAN}
      >
        ∂B_r flux: dE/dt = {netRate >= 0 ? "+" : ""}
        {netRate.toFixed(1)}× |diss|
      </ChartLabel>
    </group>
  );
}
