import { useEffect, useMemo, useRef } from "react";
import { useFrame } from "@react-three/fiber";
import { Html } from "@react-three/drei";
import * as THREE from "three";
import {
  evaluateCelestialSnapshot,
  type CelestialSnapshot,
  type CelestialVantage,
} from "../../lib/math/celestial.ts";

const CYAN = "#70dce8";
const GOLD = "#f2bb65";
const CORAL = "#ef8a7c";
const LAVENDER = "#b7a2ff";

const BODY_STYLE: Record<string, { orbitR: number; size: number; color: string; spinRate: number }> = {
  moon: { orbitR: 0.78, size: 0.072, color: "#e5edf5", spinRate: 0.08 },
  sun: { orbitR: 1.28, size: 0.17, color: "#ffd275", spinRate: 0.18 },
  mercury: { orbitR: 1.66, size: 0.056, color: "#c2b6a8", spinRate: 0.12 },
  venus: { orbitR: 1.98, size: 0.082, color: "#f5d7a3", spinRate: -0.09 },
  mars: { orbitR: 2.3, size: 0.074, color: "#e87c5d", spinRate: 0.42 },
  jupiter: { orbitR: 2.68, size: 0.15, color: "#e6b88a", spinRate: 0.85 },
  saturn: { orbitR: 3.08, size: 0.125, color: "#ebd09c", spinRate: 0.72 },
  uranus: { orbitR: 3.42, size: 0.092, color: "#8ce2ed", spinRate: -0.5 },
  neptune: { orbitR: 3.74, size: 0.092, color: "#6c9eff", spinRate: 0.52 },
};

const ZODIAC_GLYPHS = ["♈", "♉", "♊", "♋", "♌", "♍", "♎", "♏", "♐", "♑", "♒", "♓"];

function createCanvasTexture(
  width: number,
  height: number,
  draw: (ctx: CanvasRenderingContext2D, w: number, h: number) => void,
): THREE.CanvasTexture | null {
  if (typeof document === "undefined") return null;
  const canvas = document.createElement("canvas");
  canvas.width = width;
  canvas.height = height;
  const ctx = canvas.getContext("2d");
  if (!ctx) return null;
  draw(ctx, width, height);
  const tex = new THREE.CanvasTexture(canvas);
  tex.colorSpace = THREE.SRGBColorSpace;
  tex.wrapS = THREE.RepeatWrapping;
  tex.wrapT = THREE.ClampToEdgeWrapping;
  tex.needsUpdate = true;
  return tex;
}

/** Procedural Earth texture: deep oceans, stylized continents, deserts, polar ice caps. */
function makeEarthTexture(): THREE.CanvasTexture | null {
  return createCanvasTexture(512, 256, (ctx, w, h) => {
    // Ocean base gradient
    const ocean = ctx.createLinearGradient(0, 0, 0, h);
    ocean.addColorStop(0, "#1d4f7a");
    ocean.addColorStop(0.18, "#0f3d68");
    ocean.addColorStop(0.5, "#0b3158");
    ocean.addColorStop(0.82, "#0f3d68");
    ocean.addColorStop(1, "#1d4f7a");
    ctx.fillStyle = ocean;
    ctx.fillRect(0, 0, w, h);

    const blob = (cx: number, cy: number, rx: number, ry: number, rot: number, color: string) => {
      ctx.save();
      ctx.translate(cx * w, cy * h);
      ctx.rotate(rot);
      ctx.fillStyle = color;
      ctx.beginPath();
      ctx.ellipse(0, 0, rx * w, ry * h, 0, 0, Math.PI * 2);
      ctx.fill();
      ctx.restore();
    };

    // North America
    blob(0.22, 0.32, 0.085, 0.11, -0.3, "#2f7d4d");
    blob(0.19, 0.25, 0.06, 0.06, 0.1, "#3b8a57");
    blob(0.25, 0.43, 0.03, 0.05, 0.4, "#4b8c52");
    // Greenland
    blob(0.36, 0.17, 0.04, 0.055, -0.2, "#d8e6ee");
    // South America
    blob(0.31, 0.65, 0.048, 0.14, 0.15, "#2b7a48");
    blob(0.3, 0.59, 0.035, 0.06, -0.1, "#3d8d54");
    // Europe
    blob(0.52, 0.28, 0.055, 0.065, -0.15, "#3a8552");
    // Africa
    blob(0.54, 0.55, 0.065, 0.14, -0.05, "#42844c");
    blob(0.53, 0.44, 0.055, 0.05, 0.05, "#c5a66c"); // Sahara
    // Asia
    blob(0.71, 0.32, 0.14, 0.11, 0.08, "#387f4f");
    blob(0.68, 0.37, 0.06, 0.04, 0.1, "#b89c66"); // Central Asian steppe/desert
    blob(0.74, 0.46, 0.04, 0.06, -0.1, "#2d7847"); // India / SE Asia
    // Australia
    blob(0.84, 0.69, 0.052, 0.065, -0.1, "#b7834e");
    blob(0.86, 0.68, 0.025, 0.04, 0.2, "#4a8450");

    // Polar ice caps
    ctx.fillStyle = "#e6f1f7";
    ctx.fillRect(0, 0, w, h * 0.075);
    ctx.fillRect(0, h * 0.91, w, h * 0.09);
  });
}

/** Procedural translucent Earth cloud layer. */
function makeCloudTexture(): THREE.CanvasTexture | null {
  return createCanvasTexture(512, 256, (ctx, w, h) => {
    ctx.clearRect(0, 0, w, h);
    let seed = 9137;
    const rand = () => {
      seed = (seed * 16807) % 2147483647;
      return (seed - 1) / 2147483646;
    };
    for (let i = 0; i < 160; i += 1) {
      const x = rand() * w;
      const y = (0.1 + rand() * 0.8) * h;
      const rx = 14 + rand() * 44;
      const ry = 4 + rand() * 11;
      const alpha = 0.08 + rand() * 0.22;
      ctx.fillStyle = `rgba(235, 246, 255, ${alpha.toFixed(2)})`;
      ctx.beginPath();
      ctx.ellipse(x, y, rx, ry, (rand() - 0.5) * 0.4, 0, Math.PI * 2);
      ctx.fill();
    }
  });
}

/** Procedural planet surface textures (banded gas giants, cratered Moon/Mercury, fiery Sun, Mars). */
function makePlanetTexture(id: string): THREE.CanvasTexture | null {
  return createCanvasTexture(256, 128, (ctx, w, h) => {
    let seed = id.split("").reduce((a, c) => a + c.charCodeAt(0) * 131, 777);
    const rand = () => {
      seed = (seed * 16807) % 2147483647;
      return (seed - 1) / 2147483646;
    };

    if (id === "sun") {
      const g = ctx.createLinearGradient(0, 0, 0, h);
      g.addColorStop(0, "#ffae38");
      g.addColorStop(0.5, "#ffe484");
      g.addColorStop(1, "#ff9e24");
      ctx.fillStyle = g;
      ctx.fillRect(0, 0, w, h);
      for (let i = 0; i < 180; i += 1) {
        ctx.fillStyle = rand() > 0.5 ? "rgba(255,250,210,0.3)" : "rgba(210,95,12,0.22)";
        ctx.beginPath();
        ctx.arc(rand() * w, rand() * h, 2 + rand() * 9, 0, Math.PI * 2);
        ctx.fill();
      }
      return;
    }

    if (id === "jupiter" || id === "saturn" || id === "uranus" || id === "neptune" || id === "venus") {
      const palettes: Record<string, string[]> = {
        jupiter: ["#d8b58a", "#b87a4b", "#efe0c4", "#c98b5b", "#9e623d", "#e5cba3"],
        saturn: ["#e8d19e", "#d4b57a", "#f2e2b8", "#c2a167", "#dfca96"],
        venus: ["#f2d89d", "#e3be76", "#f7e5b7", "#d4ac64"],
        uranus: ["#9be8f2", "#7ad7e6", "#b2f0f7", "#6ac4d4"],
        neptune: ["#4c7ee8", "#345dc4", "#6898f5", "#294da8"],
      };
      const pal = palettes[id] ?? ["#ccc"];
      const bands = 14;
      for (let i = 0; i < bands; i += 1) {
        ctx.fillStyle = pal[i % pal.length]!;
        ctx.fillRect(0, (i / bands) * h, w, h / bands + 1);
      }
      if (id === "jupiter") {
        // Great Red Spot
        ctx.fillStyle = "#c45638";
        ctx.beginPath();
        ctx.ellipse(w * 0.62, h * 0.62, 16, 9, -0.1, 0, Math.PI * 2);
        ctx.fill();
      }
      return;
    }

    if (id === "mars") {
      ctx.fillStyle = "#c96242";
      ctx.fillRect(0, 0, w, h);
      for (let i = 0; i < 55; i += 1) {
        ctx.fillStyle = rand() > 0.4 ? "rgba(128,44,24,0.28)" : "rgba(232,148,104,0.25)";
        ctx.beginPath();
        ctx.ellipse(rand() * w, rand() * h, 6 + rand() * 20, 4 + rand() * 12, rand(), 0, Math.PI * 2);
        ctx.fill();
      }
      ctx.fillStyle = "#eef4f8";
      ctx.fillRect(0, 0, w, h * 0.07);
      ctx.fillRect(0, h * 0.93, w, h * 0.07);
      return;
    }

    // Moon & Mercury: cratered regolith
    ctx.fillStyle = id === "moon" ? "#cfd7e0" : "#b8ada0";
    ctx.fillRect(0, 0, w, h);
    for (let i = 0; i < 75; i += 1) {
      const r = 2 + rand() * 11;
      const x = rand() * w;
      const y = rand() * h;
      ctx.fillStyle = "rgba(68, 74, 84, 0.25)";
      ctx.beginPath();
      ctx.arc(x, y, r, 0, Math.PI * 2);
      ctx.fill();
      ctx.strokeStyle = "rgba(245, 248, 252, 0.22)";
      ctx.lineWidth = 1;
      ctx.stroke();
    }
  });
}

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
  const starRef = useRef<THREE.Points>(null);
  const geometry = useMemo(() => {
    const count = 900;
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
      const r = 20 + rand() * 16;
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
    <points ref={starRef} geometry={geometry}>
      <pointsMaterial size={0.11} vertexColors transparent opacity={0.88} depthWrite={false} />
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

/**
 * Textured Earth at center (B_r) with continents, drifting clouds, atmospheric glow,
 * true axial tilt ε ≈ 23.44°, live GMST sidereal rotation, and lunar-solar ℓ=2 tidal bulge.
 */
function EarthAndTidalBulge({
  moonLonDeg,
  springTideGauge,
  obliquityDeg,
  gmstDeg,
}: {
  moonLonDeg: number;
  springTideGauge: number;
  obliquityDeg: number;
  gmstDeg: number;
}) {
  const cloudsRef = useRef<THREE.Mesh>(null);
  const earthTex = useMemo(() => makeEarthTexture(), []);
  const cloudTex = useMemo(() => makeCloudTexture(), []);

  useEffect(
    () => () => {
      earthTex?.dispose();
      cloudTex?.dispose();
    },
    [earthTex, cloudTex],
  );

  useFrame((_, delta) => {
    if (cloudsRef.current) {
      cloudsRef.current.rotation.y += Math.min(delta, 0.05) * 0.08;
    }
  });

  const obliquityRad = (obliquityDeg * Math.PI) / 180;
  const gmstRad = (gmstDeg * Math.PI) / 180;
  const moonRad = (moonLonDeg * Math.PI) / 180;
  const stretch = 1.24 + 0.14 * Math.tanh(springTideGauge * 0.7);
  const squeeze = 1 / Math.sqrt(stretch);

  return (
    <group>
      {/* Earth tilted by true axial obliquity ε and rotated by live GMST */}
      <group rotation={[obliquityRad, 0, 0]}>
        <mesh rotation={[0, gmstRad, 0]}>
          <sphereGeometry args={[0.3, 48, 36]} />
          <meshStandardMaterial
            map={earthTex ?? undefined}
            color={earthTex ? "#ffffff" : "#2c84c4"}
            roughness={0.62}
            metalness={0.08}
          />
        </mesh>
        {/* Drifting cloud layer */}
        <mesh ref={cloudsRef} rotation={[0, gmstRad * 1.03, 0]}>
          <sphereGeometry args={[0.307, 36, 28]} />
          <meshStandardMaterial
            map={cloudTex ?? undefined}
            transparent
            opacity={0.78}
            depthWrite={false}
            roughness={0.9}
          />
        </mesh>
        {/* Soft atmospheric rim glow */}
        <mesh>
          <sphereGeometry args={[0.328, 32, 24]} />
          <meshBasicMaterial
            color="#68c8ff"
            transparent
            opacity={0.14}
            side={THREE.BackSide}
            depthWrite={false}
          />
        </mesh>
      </group>

      {/* Live lunar-solar quadrupole tidal ellipsoid (ℓ = 2, aligned with Moon-Sun tide) */}
      <mesh rotation={[0, moonRad, 0]} scale={[stretch, squeeze, squeeze]}>
        <icosahedronGeometry args={[0.42, 3]} />
        <meshBasicMaterial
          color={springTideGauge >= 0 ? GOLD : LAVENDER}
          wireframe
          transparent
          opacity={0.28}
          depthWrite={false}
        />
      </mesh>
      <SpaceLabel position={[0, -0.52, 0]} color="#8fd8f2">
        Earth (B_r · GMST {gmstDeg.toFixed(0)}°)
      </SpaceLabel>
    </group>
  );
}

/** 12-division ecliptic zodiac wheel + tilted equatorial plane (g_12 SO(3) obliquity). */
function ReferencePlanes({ obliquityDeg, frame }: { obliquityDeg: number; frame: string }) {
  const outerR = 4.02;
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
      <OrbitRing radius={outerR} color={GOLD} opacity={0.44} />
      <lineSegments>
        <bufferGeometry>
          <bufferAttribute attach="attributes-position" args={[tickPositions, 3]} />
        </bufferGeometry>
        <lineBasicMaterial color={GOLD} transparent opacity={0.4} depthWrite={false} />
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

      <OrbitRing radius={outerR * 0.94} color={CYAN} opacity={0.34} tiltX={obliquityRad} />
      <SpaceLabel
        position={[
          0,
          outerR * 0.94 * Math.sin(obliquityRad) + 0.22,
          -outerR * 0.94 * Math.cos(obliquityRad),
        ]}
        color={CYAN}
      >
        Equatorial plane (g₁₂ · ε = {obliquityDeg.toFixed(2)}° · {frame})
      </SpaceLabel>
    </group>
  );
}

function TexturedPlanet({
  id,
  name,
  symbol,
  position,
  style,
}: {
  id: string;
  name: string;
  symbol: string;
  position: [number, number, number];
  style: { orbitR: number; size: number; color: string; spinRate: number };
}) {
  const meshRef = useRef<THREE.Mesh>(null);
  const tex = useMemo(() => makePlanetTexture(id), [id]);

  useEffect(() => () => tex?.dispose(), [tex]);

  useFrame((_, delta) => {
    if (meshRef.current) {
      meshRef.current.rotation.y += Math.min(delta, 0.05) * style.spinRate;
    }
  });

  const isSun = id === "sun";
  return (
    <group position={position}>
      <mesh ref={meshRef}>
        <sphereGeometry args={[style.size, 32, 24]} />
        {isSun ? (
          <meshBasicMaterial map={tex ?? undefined} color={tex ? "#ffffff" : "#ffd275"} />
        ) : (
          <meshStandardMaterial
            map={tex ?? undefined}
            color={tex ? "#ffffff" : style.color}
            roughness={0.72}
            metalness={0.05}
          />
        )}
      </mesh>
      {isSun ? (
        <>
          {/* Soft solar corona halo */}
          <mesh>
            <sphereGeometry args={[style.size * 1.45, 24, 18]} />
            <meshBasicMaterial
              color="#ffb84d"
              transparent
              opacity={0.22}
              depthWrite={false}
              blending={THREE.AdditiveBlending}
            />
          </mesh>
          {/* Real solar point light giving Earth & planets an authentic day/night terminator */}
          <pointLight color="#fff2d6" intensity={4.2} distance={18} decay={1.2} />
        </>
      ) : null}
      {id === "saturn" ? (
        <group rotation={[Math.PI / 2.6, 0.25, 0]}>
          <mesh>
            <ringGeometry args={[style.size * 1.38, style.size * 1.92, 48]} />
            <meshBasicMaterial color="#e6c88e" side={THREE.DoubleSide} transparent opacity={0.68} />
          </mesh>
          <mesh>
            <ringGeometry args={[style.size * 2.02, style.size * 2.48, 48]} />
            <meshBasicMaterial color="#cbb07c" side={THREE.DoubleSide} transparent opacity={0.48} />
          </mesh>
        </group>
      ) : null}
      <SpaceLabel position={[0, style.size + 0.16, 0]} color={style.color}>
        {symbol} {name}
      </SpaceLabel>
    </group>
  );
}

const HELIO_STYLE: Record<string, { orbitR: number; size: number; color: string; spinRate: number }> = {
  mercury: { orbitR: 0.72, size: 0.056, color: "#c2b6a8", spinRate: 0.12 },
  venus: { orbitR: 1.06, size: 0.084, color: "#f5d7a3", spinRate: -0.09 },
  earth: { orbitR: 1.48, size: 0.135, color: "#5cb8e6", spinRate: 0.55 },
  mars: { orbitR: 1.92, size: 0.076, color: "#e87c5d", spinRate: 0.42 },
  jupiter: { orbitR: 2.44, size: 0.165, color: "#e6b88a", spinRate: 0.85 },
  saturn: { orbitR: 2.98, size: 0.135, color: "#ebd09c", spinRate: 0.72 },
  uranus: { orbitR: 3.44, size: 0.095, color: "#8ce2ed", spinRate: -0.5 },
  neptune: { orbitR: 3.84, size: 0.095, color: "#6c9eff", spinRate: 0.52 },
};

/** Textured spinning Earth + drifting clouds + orbiting Moon (used in Heliocentric view). */
function HeliocentricEarthAndMoon({
  position,
  obliquityDeg,
  gmstDeg,
  moonLonDeg,
}: {
  position: [number, number, number];
  obliquityDeg: number;
  gmstDeg: number;
  moonLonDeg: number;
}) {
  const cloudsRef = useRef<THREE.Mesh>(null);
  const earthTex = useMemo(() => makeEarthTexture(), []);
  const cloudTex = useMemo(() => makeCloudTexture(), []);
  const moonTex = useMemo(() => makePlanetTexture("moon"), []);

  useEffect(
    () => () => {
      earthTex?.dispose();
      cloudTex?.dispose();
      moonTex?.dispose();
    },
    [earthTex, cloudTex, moonTex],
  );

  useFrame((_, delta) => {
    if (cloudsRef.current) {
      cloudsRef.current.rotation.y += Math.min(delta, 0.05) * 0.1;
    }
  });

  const obliquityRad = (obliquityDeg * Math.PI) / 180;
  const gmstRad = (gmstDeg * Math.PI) / 180;
  const moonRad = (moonLonDeg * Math.PI) / 180;
  const moonR = 0.27;

  return (
    <group position={position}>
      {/* Earth tilted by live obliquity ε and rotated by live GMST */}
      <group rotation={[obliquityRad, 0, 0]}>
        <mesh rotation={[0, gmstRad, 0]}>
          <sphereGeometry args={[0.135, 36, 28]} />
          <meshStandardMaterial
            map={earthTex ?? undefined}
            color={earthTex ? "#ffffff" : "#2c84c4"}
            roughness={0.62}
            metalness={0.08}
          />
        </mesh>
        <mesh ref={cloudsRef} rotation={[0, gmstRad * 1.03, 0]}>
          <sphereGeometry args={[0.14, 28, 20]} />
          <meshStandardMaterial
            map={cloudTex ?? undefined}
            transparent
            opacity={0.75}
            depthWrite={false}
            roughness={0.9}
          />
        </mesh>
        <mesh>
          <sphereGeometry args={[0.152, 24, 18]} />
          <meshBasicMaterial
            color="#68c8ff"
            transparent
            opacity={0.16}
            side={THREE.BackSide}
            depthWrite={false}
          />
        </mesh>
      </group>
      {/* Moon orbiting Earth at live geocentric lunar longitude */}
      <OrbitRing radius={moonR} color="#9fb6c8" opacity={0.34} />
      <mesh position={[moonR * Math.cos(moonRad), 0, -moonR * Math.sin(moonRad)]}>
        <sphereGeometry args={[0.038, 20, 16]} />
        <meshStandardMaterial map={moonTex ?? undefined} color="#ffffff" roughness={0.85} />
      </mesh>
      <SpaceLabel position={[0, 0.28, 0]} color="#8fd8f2">
        ⊕ Earth + ☽ Moon
      </SpaceLabel>
    </group>
  );
}

/** Sun-centered solar system with real VSOP87 heliocentric longitudes and solar apex vector. */
function HeliocentricScene({ snap }: { snap: CelestialSnapshot }) {
  const earthRad = (snap.earthHelioLongitudeDeg * Math.PI) / 180;
  const earthR = HELIO_STYLE.earth!.orbitR;
  const earthPos: [number, number, number] = [earthR * Math.cos(earthRad), 0, -earthR * Math.sin(earthRad)];
  const moonLon = snap.bodies[0]?.longitudeDeg ?? 0;

  // Solar apex vector tilted 60.2° from the ecliptic plane (direction of Sun's 230 km/s Milky Way orbit)
  const apexLine = useMemo(() => {
    const tilt = (60.2 * Math.PI) / 180;
    const len = 1.85;
    return new Float32Array([0, 0, 0, len * Math.cos(tilt), len * Math.sin(tilt), -0.35]);
  }, []);

  const planets = snap.bodies.filter((b) => b.id !== "sun" && b.id !== "moon");

  return (
    <group>
      <Starfield />
      {/* Sun at the origin with omnidirectional illumination */}
      <TexturedPlanet
        id="sun"
        name="Sun (Heliocenter)"
        symbol="☉"
        position={[0, 0, 0]}
        style={{ orbitR: 0, size: 0.34, color: "#ffd275", spinRate: 0.16 }}
      />
      {/* Solar Apex vector showing the Sun's 230 km/s motion toward the Milky Way galactic plane */}
      <lineSegments>
        <bufferGeometry>
          <bufferAttribute attach="attributes-position" args={[apexLine, 3]} />
        </bufferGeometry>
        <lineBasicMaterial color={GOLD} transparent opacity={0.55} depthWrite={false} />
      </lineSegments>
      <SpaceLabel position={[1.05, 1.72, -0.35]} color={GOLD}>
        Sun galactic velocity · 230 km/s (60.2° to ecliptic)
      </SpaceLabel>

      {/* Outer ecliptic reference ring */}
      <OrbitRing radius={4.06} color={GOLD} opacity={0.32} />

      {/* Earth + Moon on Earth's true heliocentric orbit */}
      <OrbitRing radius={earthR} color={CYAN} opacity={0.44} />
      <HeliocentricEarthAndMoon
        position={earthPos}
        obliquityDeg={snap.obliquityDeg}
        gmstDeg={snap.gmstDeg}
        moonLonDeg={moonLon}
      />

      {/* Planets on their true VSOP87 heliocentric longitudes */}
      {planets.map((b) => {
        const style = HELIO_STYLE[b.id];
        if (!style) return null;
        const rad = (b.helioLongitudeDeg * Math.PI) / 180;
        const pos: [number, number, number] = [style.orbitR * Math.cos(rad), 0, -style.orbitR * Math.sin(rad)];
        return (
          <group key={b.id}>
            <OrbitRing radius={style.orbitR} color="#2c4a5e" opacity={0.24} />
            <TexturedPlanet
              id={b.id}
              name={b.name}
              symbol={b.symbol}
              position={pos}
              style={style}
            />
          </group>
        );
      })}
    </group>
  );
}

/** Procedural 4-arm logarithmic spiral Milky Way disk centered on Sagittarius A*. */
function MilkyWayDisk({ playing }: { playing: boolean }) {
  const diskRef = useRef<THREE.Points>(null);

  const { positions, colors } = useMemo(() => {
    const count = 2600;
    const pos = new Float32Array(count * 3);
    const col = new Float32Array(count * 3);
    let seed = 42071;
    const rand = () => {
      seed = (seed * 16807) % 2147483647;
      return (seed - 1) / 2147483646;
    };

    const arms = 4;
    for (let i = 0; i < count; i += 1) {
      const isBulge = i < 420;
      let r: number;
      let theta: number;
      let y: number;

      if (isBulge) {
        r = Math.pow(rand(), 1.6) * 0.85;
        theta = rand() * Math.PI * 2;
        y = (rand() - 0.5) * 0.24 * (1 - r / 1.0);
      } else {
        const arm = i % arms;
        r = 0.45 + Math.pow(rand(), 0.72) * 3.85;
        const spiralAngle = r * 1.15;
        const scatter = (rand() - 0.5) * (0.42 + r * 0.08);
        theta = (arm / arms) * Math.PI * 2 + spiralAngle + scatter;
        y = (rand() - 0.5) * (0.14 * Math.exp(-r * 0.25) + 0.04);
      }

      pos[i * 3] = r * Math.cos(theta);
      pos[i * 3 + 1] = y;
      pos[i * 3 + 2] = -r * Math.sin(theta);

      // Warm golden galactic core transitioning to luminous cyan-white spiral arms
      const t = Math.min(1, r / 3.4);
      col[i * 3] = 1.0 * (1 - t) + 0.52 * t;
      col[i * 3 + 1] = 0.84 * (1 - t) + 0.78 * t;
      col[i * 3 + 2] = 0.56 * (1 - t) + 1.0 * t;
    }
    return { positions: pos, colors: col };
  }, []);

  useFrame((_, delta) => {
    if (diskRef.current && playing) {
      diskRef.current.rotation.y += Math.min(delta, 0.05) * 0.025;
    }
  });

  return (
    <points ref={diskRef}>
      <bufferGeometry>
        <bufferAttribute attach="attributes-position" args={[positions, 3]} />
        <bufferAttribute attach="attributes-color" args={[colors, 3]} />
      </bufferGeometry>
      <pointsMaterial
        size={0.055}
        vertexColors
        transparent
        opacity={0.76}
        sizeAttenuation
        depthWrite={false}
        blending={THREE.AdditiveBlending}
      />
    </points>
  );
}

/** Continuous 3D line trail using THREE.Line (avoids JSX <line> SVG type collision). */
function TrailLine({
  positions,
  color,
  opacity,
}: {
  positions: Float32Array;
  color: string;
  opacity: number;
}) {
  const lineObj = useMemo(() => {
    const geo = new THREE.BufferGeometry();
    geo.setAttribute("position", new THREE.BufferAttribute(positions, 3));
    const mat = new THREE.LineBasicMaterial({
      color,
      transparent: true,
      opacity,
      depthWrite: false,
    });
    return new THREE.Line(geo, mat);
  }, [positions, color, opacity]);

  useEffect(
    () => () => {
      lineObj.geometry.dispose();
      (lineObj.material as THREE.Material).dispose();
    },
    [lineObj],
  );

  return <primitive object={lineObj} />;
}

/** Galactocentric view: Sagittarius A* at origin, Milky Way spiral disk, and the Sun + tilted 60.2° solar system corkscrewing around the 8.178 kpc Solar Circle. */
function GalactocentricScene({
  snap,
  playing,
}: {
  snap: CelestialSnapshot;
  playing: boolean;
}) {
  const solarCircleR = 2.55; // Represents R_0 = 8.178 kpc
  const sunOrbitGroupRef = useRef<THREE.Group>(null);
  const sunNodeRef = useRef<THREE.Group>(null);
  const earthHelixPlanetRef = useRef<THREE.Mesh>(null);
  const jupiterHelixPlanetRef = useRef<THREE.Mesh>(null);
  const saturnHelixPlanetRef = useRef<THREE.Group>(null);
  const phaseRef = useRef((snap.galacticOrbitDeg * Math.PI) / 180);

  const earthTex = useMemo(() => makeEarthTexture(), []);
  const jupTex = useMemo(() => makePlanetTexture("jupiter"), []);
  const satTex = useMemo(() => makePlanetTexture("saturn"), []);

  useEffect(
    () => () => {
      earthTex?.dispose();
      jupTex?.dispose();
      satTex?.dispose();
    },
    [earthTex, jupTex, satTex],
  );

  // Trailing helical corkscrew wake ribbons (in the Sun's trailing Solar Circle arc Δφ ∈ [-1.45, 0])
  const { sunWake, earthHelix, jupiterHelix } = useMemo(() => {
    const segs = 140;
    const arcSpan = 1.45;
    const sunArr = new Float32Array((segs + 1) * 3);
    const earthArr = new Float32Array((segs + 1) * 3);
    const jupArr = new Float32Array((segs + 1) * 3);
    const tilt = (60.2 * Math.PI) / 180;
    const rEarth = 0.24;
    const rJup = 0.44;

    for (let i = 0; i <= segs; i += 1) {
      const u = i / segs; // 0 = trailing tail, 1 = current Sun position
      const dPhi = -(1 - u) * arcSpan;
      const cx = solarCircleR * Math.cos(dPhi);
      const cz = -solarCircleR * Math.sin(dPhi);
      const cy = 0.11 * Math.sin(dPhi * 3.5);

      sunArr[i * 3] = cx;
      sunArr[i * 3 + 1] = cy;
      sunArr[i * 3 + 2] = cz;

      // Radial outward unit vector in galactic plane at dPhi
      const rx = Math.cos(dPhi);
      const rz = -Math.sin(dPhi);
      // Tangent unit vector along Solar Circle
      const tx = -Math.sin(dPhi);
      const tz = -Math.cos(dPhi);

      // Helical corkscrew for Earth (tilted 60.2° relative to galactic plane)
      const eAng = dPhi * 18;
      const eLocalX = rEarth * Math.cos(eAng);
      const eLocalY = rEarth * Math.sin(eAng) * Math.sin(tilt);
      const eLocalT = rEarth * Math.sin(eAng) * Math.cos(tilt);
      earthArr[i * 3] = cx + eLocalX * rx + eLocalT * tx;
      earthArr[i * 3 + 1] = cy + eLocalY;
      earthArr[i * 3 + 2] = cz + eLocalX * rz + eLocalT * tz;

      // Helical corkscrew for Jupiter
      const jAng = dPhi * 6.5 + 1.1;
      const jLocalX = rJup * Math.cos(jAng);
      const jLocalY = rJup * Math.sin(jAng) * Math.sin(tilt);
      const jLocalT = rJup * Math.sin(jAng) * Math.cos(tilt);
      jupArr[i * 3] = cx + jLocalX * rx + jLocalT * tx;
      jupArr[i * 3 + 1] = cy + jLocalY;
      jupArr[i * 3 + 2] = cz + jLocalX * rz + jLocalT * tz;
    }

    return { sunWake: sunArr, earthHelix: earthArr, jupiterHelix: jupArr };
  }, []);

  useFrame((_, delta) => {
    const dt = Math.min(delta, 0.05);
    if (playing) {
      phaseRef.current += dt * 0.22;
    }
    const phi = phaseRef.current;
    if (sunOrbitGroupRef.current) {
      sunOrbitGroupRef.current.rotation.y = phi;
    }
    const bobY = 0.11 * Math.sin(phi * 3.5);
    if (sunNodeRef.current) {
      sunNodeRef.current.position.y = bobY;
    }
    const tilt = (60.2 * Math.PI) / 180;
    if (earthHelixPlanetRef.current) {
      const a = phi * 18;
      earthHelixPlanetRef.current.position.set(
        0.24 * Math.cos(a),
        0.24 * Math.sin(a) * Math.sin(tilt),
        -0.24 * Math.sin(a) * Math.cos(tilt),
      );
      earthHelixPlanetRef.current.rotation.y += dt * 1.4;
    }
    if (jupiterHelixPlanetRef.current) {
      const a = phi * 6.5 + 1.1;
      jupiterHelixPlanetRef.current.position.set(
        0.44 * Math.cos(a),
        0.44 * Math.sin(a) * Math.sin(tilt),
        -0.44 * Math.sin(a) * Math.cos(tilt),
      );
      jupiterHelixPlanetRef.current.rotation.y += dt * 1.1;
    }
    if (saturnHelixPlanetRef.current) {
      const a = phi * 3.6 + 2.8;
      saturnHelixPlanetRef.current.position.set(
        0.58 * Math.cos(a),
        0.58 * Math.sin(a) * Math.sin(tilt),
        -0.58 * Math.sin(a) * Math.cos(tilt),
      );
    }
  });

  return (
    <group>
      <Starfield />
      <MilkyWayDisk playing={playing} />

      {/* Sagittarius A* (Galactic Center supermassive black hole + glowing galactic core) */}
      <group>
        <mesh>
          <sphereGeometry args={[0.095, 28, 22]} />
          <meshBasicMaterial color="#05060a" />
        </mesh>
        <mesh rotation={[Math.PI / 2, 0, 0]}>
          <ringGeometry args={[0.12, 0.24, 48]} />
          <meshBasicMaterial
            color="#ffcb7a"
            side={THREE.DoubleSide}
            transparent
            opacity={0.72}
            blending={THREE.AdditiveBlending}
            depthWrite={false}
          />
        </mesh>
        <mesh>
          <sphereGeometry args={[0.42, 24, 18]} />
          <meshBasicMaterial
            color="#c89eff"
            transparent
            opacity={0.14}
            blending={THREE.AdditiveBlending}
            depthWrite={false}
          />
        </mesh>
        <pointLight color="#ffe3b5" intensity={2.4} distance={14} decay={1.2} />
        <SpaceLabel position={[0, 0.44, 0]} color="#ffd896">
          Sagittarius A* · Galactic Center (4.3×10⁶ M☉)
        </SpaceLabel>
      </group>

      {/* Concentric kiloparsec reference rings */}
      <OrbitRing radius={1.25} color="#4d5c78" opacity={0.26} />
      <OrbitRing radius={solarCircleR} color={GOLD} opacity={0.45} />
      <OrbitRing radius={3.75} color="#3a526a" opacity={0.22} />
      <SpaceLabel position={[0, 0.14, -solarCircleR - 0.22]} color={GOLD}>
        Solar Circle · R₀ = {snap.solarCircleKpc.toFixed(3)} kpc · v☉ = {snap.galacticSpeedKmS} km/s (225 Myr orbit)
      </SpaceLabel>

      {/* Moving Sun + 60.2° tilted Solar System + Helical Corkscrew Wakes */}
      <group ref={sunOrbitGroupRef}>
        <TrailLine positions={sunWake} color={GOLD} opacity={0.75} />
        <TrailLine positions={earthHelix} color={CYAN} opacity={0.78} />
        <TrailLine positions={jupiterHelix} color={LAVENDER} opacity={0.55} />

        {/* Sun + tilted miniature planetary system riding along the Solar Circle */}
        <group ref={sunNodeRef} position={[solarCircleR, 0, 0]}>
          <TexturedPlanet
            id="sun"
            name="Sun + Solar System"
            symbol="☉"
            position={[0, 0, 0]}
            style={{ orbitR: 0, size: 0.11, color: "#ffd275", spinRate: 0.35 }}
          />
          {/* Earth corkscrewing around the moving Sun */}
          <mesh ref={earthHelixPlanetRef}>
            <sphereGeometry args={[0.052, 24, 18]} />
            <meshStandardMaterial map={earthTex ?? undefined} color="#ffffff" roughness={0.6} />
          </mesh>
          {/* Jupiter corkscrewing around the moving Sun */}
          <mesh ref={jupiterHelixPlanetRef}>
            <sphereGeometry args={[0.068, 22, 16]} />
            <meshStandardMaterial map={jupTex ?? undefined} color="#ffffff" roughness={0.7} />
          </mesh>
          {/* Saturn + rings corkscrewing around the moving Sun */}
          <group ref={saturnHelixPlanetRef}>
            <mesh>
              <sphereGeometry args={[0.058, 20, 16]} />
              <meshStandardMaterial map={satTex ?? undefined} color="#ffffff" roughness={0.7} />
            </mesh>
            <mesh rotation={[Math.PI / 2.5, 0.2, 0]}>
              <ringGeometry args={[0.08, 0.135, 32]} />
              <meshBasicMaterial color="#e6c88e" side={THREE.DoubleSide} transparent opacity={0.68} />
            </mesh>
          </group>
        </group>
      </group>
    </group>
  );
}

export function CelestialScene({
  snapshot,
  vantage = "geocentric",
  playing = true,
}: {
  snapshot?: CelestialSnapshot;
  vantage?: CelestialVantage;
  playing?: boolean;
}) {
  const snap = useMemo(() => snapshot ?? evaluateCelestialSnapshot(new Date(), "tropical"), [snapshot]);

  const bodyCoords = useMemo(() => {
    const map = new Map<string, [number, number, number]>();
    for (const b of snap.bodies) {
      const style = BODY_STYLE[b.id] ?? { orbitR: 2, size: 0.07, color: "#fff", spinRate: 0.2 };
      const rad = (b.longitudeDeg * Math.PI) / 180;
      map.set(b.name, [style.orbitR * Math.cos(rad), 0, -style.orbitR * Math.sin(rad)]);
    }
    return map;
  }, [snap.bodies]);

  if (vantage === "heliocentric") {
    return <HeliocentricScene snap={snap} />;
  }
  if (vantage === "galactocentric") {
    return <GalactocentricScene snap={snap} playing={playing} />;
  }

  const moonLon = snap.bodies[0]?.longitudeDeg ?? 0;

  return (
    <group>
      <Starfield />
      <EarthAndTidalBulge
        moonLonDeg={moonLon}
        springTideGauge={snap.springTideGauge}
        obliquityDeg={snap.obliquityDeg}
        gmstDeg={snap.gmstDeg}
      />
      <ReferencePlanes obliquityDeg={snap.obliquityDeg} frame={snap.frame} />

      {snap.bodies.map((b) => {
        const style = BODY_STYLE[b.id] ?? { orbitR: 2, size: 0.07, color: "#fff", spinRate: 0.2 };
        const pos = bodyCoords.get(b.name) ?? [style.orbitR, 0, 0];
        return (
          <group key={b.id}>
            <OrbitRing
              radius={style.orbitR}
              color={b.id === "moon" || b.id === "sun" ? GOLD : "#2a475a"}
              opacity={b.id === "moon" || b.id === "sun" ? 0.36 : 0.2}
            />
            <TexturedPlanet
              id={b.id}
              name={b.name}
              symbol={b.symbol}
              position={pos}
              style={style}
            />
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
