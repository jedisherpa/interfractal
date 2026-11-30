import { useEffect, useMemo, useRef } from "react";
import { useFrame } from "@react-three/fiber";
import { Html } from "@react-three/drei";
import * as THREE from "three";
import { evaluateCelestialSnapshot, type CelestialSnapshot } from "../../lib/math/celestial.ts";

const CYAN = "#70dce8";
const GOLD = "#f2bb65";
const CORAL = "#ef8a7c";
const LAVENDER = "#b7a2ff";

const BODY_STYLE: Record<string, { orbitR: number; size: number; color: string; emissive: string }> = {
  moon: { orbitR: 0.72, size: 0.068, color: "#e5edf5", emissive: "#5f7185" },
  sun: { orbitR: 1.18, size: 0.145, color: "#ffd275", emissive: "#d98218" },
  mercury: { orbitR: 1.52, size: 0.055, color: "#c2b6a8", emissive: "#52493f" },
  venus: { orbitR: 1.82, size: 0.075, color: "#f5d7a3", emissive: "#8a6830" },
  mars: { orbitR: 2.12, size: 0.068, color: "#e87c5d", emissive: "#7c2d19" },
  jupiter: { orbitR: 2.48, size: 0.125, color: "#e6b88a", emissive: "#7a532c" },
  saturn: { orbitR: 2.84, size: 0.105, color: "#ebd09c", emissive: "#735d35" },
  uranus: { orbitR: 3.16, size: 0.082, color: "#8ce2ed", emissive: "#236c78" },
  neptune: { orbitR: 3.44, size: 0.082, color: "#6c9eff", emissive: "#20408c" },
};

const ZODIAC_GLYPHS = ["♈", "♉", "♊", "♋", "♌", "♍", "♎", "♏", "♐", "♑", "♒", "♓"];

function SpaceLabel({
  position,
  children,
  color = "#b8d2de",
}: {
  position: [number, number, number];
  children: React.ReactNode;
  color?: string;
}) {
  return (
    <Html position={position} center style={{ pointerEvents: "none", userSelect: "none" }}>
      <span
        className="whitespace-nowrap rounded px-1.5 py-0.5 font-mono text-[10px]"
        style={{ color, background: "rgba(5,12,21,.76)" }}
      >
        {children}
      </span>
    </Html>
  );
}

/** Deterministic deep-space starfield on a large celestial sphere. */
function Starfield() {
  const geometry = useMemo(() => {
    const count = 720;
    const positions = new Float32Array(count * 3);
    const colors = new Float32Array(count * 3);
    let seed = 4219;
    const rand = () => {
      seed = (seed * 16807) % 2147483647;
      return (seed - 1) / 2147483646;
    };
    const tmp = new THREE.Color();
    for (let i = 0; i < count; i += 1) {
      const u = rand() * 2 - 1;
      const phi = rand() * Math.PI * 2;
      const r = 18 + rand() * 14;
      const s = Math.sqrt(Math.max(0, 1 - u * u));
      positions[i * 3] = r * s * Math.cos(phi);
      positions[i * 3 + 1] = r * u;
      positions[i * 3 + 2] = r * s * Math.sin(phi);
      const tint = rand();
      tmp.set(tint < 0.25 ? "#bfeaff" : tint < 0.45 ? "#ffe3b0" : "#e8f2f8");
      const bright = 0.45 + rand() * 0.55;
      colors[i * 3] = tmp.r * bright;
      colors[i * 3 + 1] = tmp.g * bright;
      colors[i * 3 + 2] = tmp.b * bright;
    }
    const geo = new THREE.BufferGeometry();
    geo.setAttribute("position", new THREE.BufferAttribute(positions, 3));
    geo.setAttribute("color", new THREE.BufferAttribute(colors, 3));
    return geo;
  }, []);

  useEffect(() => () => geometry.dispose(), [geometry]);

  return (
    <points geometry={geometry}>
      <pointsMaterial size={0.11} vertexColors transparent opacity={0.85} depthWrite={false} />
    </points>
  );
}

function OrbitRing({
  radius,
  color = "#294659",
  opacity = 0.32,
  tiltX = 0,
}: {
  radius: number;
  color?: string;
  opacity?: number;
  tiltX?: number;
}) {
  const positions = useMemo(() => {
    const segs = 128;
    const arr = new Float32Array(segs * 6);
    for (let i = 0; i < segs; i += 1) {
      const a0 = (i / segs) * Math.PI * 2;
      const a1 = ((i + 1) / segs) * Math.PI * 2;
      arr[i * 6] = radius * Math.cos(a0);
      arr[i * 6 + 1] = 0;
      arr[i * 6 + 2] = -radius * Math.sin(a0);
      arr[i * 6 + 3] = radius * Math.cos(a1);
      arr[i * 6 + 4] = 0;
      arr[i * 6 + 5] = -radius * Math.sin(a1);
    }
    return arr;
  }, [radius]);

  return (
    <lineSegments rotation={[tiltX, 0, 0]}>
      <bufferGeometry>
        <bufferAttribute attach="attributes-position" args={[positions, 3]} />
      </bufferGeometry>
      <lineBasicMaterial color={color} transparent opacity={opacity} depthWrite={false} />
    </lineSegments>
  );
}

/** Earth at center (B_r) wrapped in the live lunar-solar quadrupole tidal bulge. */
function EarthAndTidalBulge({
  moonLonDeg,
  springTideGauge,
}: {
  moonLonDeg: number;
  springTideGauge: number;
}) {
  const earthRef = useRef<THREE.Mesh>(null);
  useFrame((_, delta) => {
    if (earthRef.current) earthRef.current.rotation.y += Math.min(delta, 0.05) * 0.25;
  });

  const moonRad = (moonLonDeg * Math.PI) / 180;
  const stretch = 1.24 + 0.14 * Math.tanh(springTideGauge * 0.7);
  const squeeze = 1 / Math.sqrt(stretch);

  return (
    <group>
      {/* Earth */}
      <mesh ref={earthRef}>
        <sphereGeometry args={[0.24, 36, 28]} />
        <meshStandardMaterial
          color="#2c84c4"
          emissive="#0d3559"
          emissiveIntensity={0.55}
          roughness={0.42}
          metalness={0.18}
        />
      </mesh>
      {/* Live lunar-solar quadrupole tidal ellipsoid (ℓ = 2, aligned with Moon-Sun tide) */}
      <mesh rotation={[0, moonRad, 0]} scale={[stretch, squeeze, squeeze]}>
        <icosahedronGeometry args={[0.36, 3]} />
        <meshBasicMaterial
          color={springTideGauge >= 0 ? GOLD : LAVENDER}
          wireframe
          transparent
          opacity={0.34}
          depthWrite={false}
        />
      </mesh>
      <SpaceLabel position={[0, -0.44, 0]} color="#8fd8f2">
        Earth (B_r · ℓ=2 tide)
      </SpaceLabel>
    </group>
  );
}

/** 12-division ecliptic zodiac wheel + tilted equatorial plane (g_12 SO(3) obliquity). */
function ReferencePlanes({ obliquityDeg, frame }: { obliquityDeg: number; frame: string }) {
  const outerR = 3.72;
  const tickPositions = useMemo(() => {
    const arr = new Float32Array(12 * 6);
    for (let i = 0; i < 12; i += 1) {
      const a = (i / 12) * Math.PI * 2;
      arr[i * 6] = (outerR - 0.18) * Math.cos(a);
      arr[i * 6 + 1] = 0;
      arr[i * 6 + 2] = -(outerR - 0.18) * Math.sin(a);
      arr[i * 6 + 3] = outerR * Math.cos(a);
      arr[i * 6 + 4] = 0;
      arr[i * 6 + 5] = -outerR * Math.sin(a);
    }
    return arr;
  }, []);

  const obliquityRad = (obliquityDeg * Math.PI) / 180;

  return (
    <group>
      {/* Ecliptic zodiac ring (gold) */}
      <OrbitRing radius={outerR} color={GOLD} opacity={0.45} />
      <lineSegments>
        <bufferGeometry>
          <bufferAttribute attach="attributes-position" args={[tickPositions, 3]} />
        </bufferGeometry>
        <lineBasicMaterial color={GOLD} transparent opacity={0.42} depthWrite={false} />
      </lineSegments>
      {ZODIAC_GLYPHS.map((glyph, i) => {
        const mid = ((i + 0.5) / 12) * Math.PI * 2;
        return (
          <SpaceLabel
            key={glyph}
            position={[(outerR + 0.24) * Math.cos(mid), 0, -(outerR + 0.24) * Math.sin(mid)]}
            color="#d9b473"
          >
            {glyph}
          </SpaceLabel>
        );
      })}

      {/* Tilted Equatorial ring (cyan, exact obliquity ε ≈ 23.44° = g_12 frame shift) */}
      <OrbitRing radius={outerR * 0.94} color={CYAN} opacity={0.34} tiltX={obliquityRad} />
      <SpaceLabel
        position={[0, outerR * 0.94 * Math.sin(obliquityRad) + 0.22, -outerR * 0.94 * Math.cos(obliquityRad)]}
        color={CYAN}
      >
        Equatorial plane (g₁₂ · ε = {obliquityDeg.toFixed(2)}° · {frame})
      </SpaceLabel>
    </group>
  );
}

export function CelestialScene({ snapshot }: { snapshot?: CelestialSnapshot }) {
  const snap = useMemo(() => snapshot ?? evaluateCelestialSnapshot(new Date(), "tropical"), [snapshot]);

  const bodyCoords = useMemo(() => {
    const map = new Map<string, [number, number, number]>();
    for (const b of snap.bodies) {
      const style = BODY_STYLE[b.id] ?? { orbitR: 2, size: 0.07, color: "#fff", emissive: "#444" };
      const rad = (b.longitudeDeg * Math.PI) / 180;
      map.set(b.name, [style.orbitR * Math.cos(rad), 0, -style.orbitR * Math.sin(rad)]);
    }
    return map;
  }, [snap.bodies]);

  const moonLon = snap.bodies[0]?.longitudeDeg ?? 0;

  return (
    <group>
      <Starfield />
      <EarthAndTidalBulge moonLonDeg={moonLon} springTideGauge={snap.springTideGauge} />
      <ReferencePlanes obliquityDeg={snap.obliquityDeg} frame={snap.frame} />

      {/* Planets & orbital rings */}
      {snap.bodies.map((b) => {
        const style = BODY_STYLE[b.id] ?? { orbitR: 2, size: 0.07, color: "#fff", emissive: "#444" };
        const pos = bodyCoords.get(b.name) ?? [style.orbitR, 0, 0];
        return (
          <group key={b.id}>
            <OrbitRing
              radius={style.orbitR}
              color={b.id === "moon" || b.id === "sun" ? GOLD : "#2a475a"}
              opacity={b.id === "moon" || b.id === "sun" ? 0.36 : 0.2}
            />
            <group position={pos}>
              <mesh>
                <sphereGeometry args={[style.size, 24, 18]} />
                <meshStandardMaterial
                  color={style.color}
                  emissive={style.emissive}
                  emissiveIntensity={b.id === "sun" ? 1.15 : 0.45}
                  roughness={0.35}
                  metalness={0.15}
                />
              </mesh>
              {b.id === "saturn" ? (
                <mesh rotation={[Math.PI / 2.6, 0.25, 0]}>
                  <ringGeometry args={[style.size * 1.4, style.size * 2.35, 36]} />
                  <meshBasicMaterial
                    color="#e6c88e"
                    side={THREE.DoubleSide}
                    transparent
                    opacity={0.62}
                  />
                </mesh>
              ) : null}
              <SpaceLabel position={[0, style.size + 0.16, 0]} color={style.color}>
                {b.symbol} {b.name}
              </SpaceLabel>
            </group>
          </group>
        );
      })}

      {/* Glowing SO(3)-invariant planetary aspect chords */}
      {snap.aspects.map((a, idx) => {
        const pA = bodyCoords.get(a.bodyA);
        const pB = bodyCoords.get(a.bodyB);
        if (!pA || !pB) return null;
        const arr = new Float32Array([pA[0], pA[1], pA[2], pB[0], pB[1], pB[2]]);
        const chordColor =
          a.aspectName === "Square" || a.aspectName === "Opposition"
            ? CORAL
            : a.aspectName === "Sextile"
              ? CYAN
              : GOLD;
        return (
          <lineSegments key={`${a.bodyA}-${a.bodyB}-${idx}`}>
            <bufferGeometry>
              <bufferAttribute attach="attributes-position" args={[arr, 3]} />
            </bufferGeometry>
            <lineBasicMaterial color={chordColor} transparent opacity={0.55} depthWrite={false} />
          </lineSegments>
        );
      })}
    </group>
  );
}
