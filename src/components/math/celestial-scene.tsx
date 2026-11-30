import { useEffect, useMemo, useRef } from "react";
import { useFrame } from "@react-three/fiber";
import { Html } from "@react-three/drei";
import * as THREE from "three";
import {
  evaluateCelestialSnapshot,
  galacticToThree,
  LOCAL_GROUP_CMB_DIPOLE,
  LOCAL_GROUP_GALAXIES,
  sampleHeliocentricOrbit3D,
  sampleMoonOrbit3D,
  type CelestialScaleMode,
  type CelestialSnapshot,
  type CelestialVantage,
  type LocalGroupGalaxySpec,
  type OrbitSample3D,
} from "../../lib/math/celestial.ts";
import { EARTH_LANDMASSES } from "../../lib/math/earth-coastlines.ts";

const CYAN = "#70dce8";
const GOLD = "#f2bb65";
const CORAL = "#ef8a7c";
const LAVENDER = "#b7a2ff";

interface PlanetPhysicsSpec {
  readonly color: string;
  readonly radiusEarth: number;
  /** Axial obliquity to orbit in degrees (IAU: Venus 177.36°, Uranus 97.77° are retrograde). */
  readonly obliquityDeg: number;
  /** Positive local prograde spin rate (retrograde emerges naturally from obliquity > 90°). */
  readonly spinRate: number;
}

const PLANET_SPECS: Record<string, PlanetPhysicsSpec> = {
  moon: { color: "#e5edf5", radiusEarth: 0.2727, obliquityDeg: 6.68, spinRate: 0 },
  sun: { color: "#ffd275", radiusEarth: 109.1, obliquityDeg: 7.25, spinRate: 0.16 },
  mercury: { color: "#c2b6a8", radiusEarth: 0.3829, obliquityDeg: 0.03, spinRate: 0.1 },
  venus: { color: "#f5d7a3", radiusEarth: 0.9499, obliquityDeg: 177.36, spinRate: 0.06 },
  earth: { color: "#5cb8e6", radiusEarth: 1.0, obliquityDeg: 23.44, spinRate: 0.5 },
  mars: { color: "#e87c5d", radiusEarth: 0.532, obliquityDeg: 25.19, spinRate: 0.44 },
  jupiter: { color: "#e6b88a", radiusEarth: 11.209, obliquityDeg: 3.13, spinRate: 0.92 },
  saturn: { color: "#ebd09c", radiusEarth: 9.449, obliquityDeg: 26.73, spinRate: 0.8 },
  uranus: { color: "#8ce2ed", radiusEarth: 4.007, obliquityDeg: 97.77, spinRate: 0.56 },
  neptune: { color: "#6c9eff", radiusEarth: 3.883, obliquityDeg: 28.32, spinRate: 0.58 },
};

const ZODIAC_GLYPHS = ["♈", "♉", "♊", "♋", "♌", "♍", "♎", "♏", "♐", "♑", "♒", "♓"];

/** Strictly monotonic visual body radius preserving Moon < Mercury < Mars < Venus < Earth < Neptune < Uranus < Saturn < Jupiter < Sun. */
function visualBodyRadius(
  id: string,
  scaleMode: CelestialScaleMode,
  vantage: CelestialVantage,
): number {
  const rE = PLANET_SPECS[id]?.radiusEarth ?? 1;
  if (scaleMode === "log-relative") {
    if (id === "sun") return 0.36; // Capped (true Sun is 109.1 R_Earth = 9.7x Jupiter)
    // True relative planetary radii scaled to Jupiter = 0.22, with tiny floor for Moon/Mercury visibility
    return Math.max(0.022, (rE / 11.209) * 0.22);
  }
  if (scaleMode === "true-au" && vantage === "heliocentric") {
    if (id === "sun") return 0.11;
    return Math.max(0.022, 0.032 * Math.pow(rE, 0.28));
  }
  // Schematic: strictly monotonic power law R^0.32
  if (vantage === "geocentric" && id === "earth") return 0.16;
  return 0.072 * Math.pow(rE, 0.32);
}

/** Monotonic 3D radial compression for heliocentric distances in AU. */
function helioVisualDistance(distAu: number, scaleMode: CelestialScaleMode): number {
  if (scaleMode === "true-au") {
    return distAu * 0.22; // Uniform AU scale: 1 AU = 0.22, Neptune 30 AU = 6.60
  }
  if (scaleMode === "log-relative") {
    return 0.52 + 1.02 * Math.log10(1 + distAu * 18);
  }
  // Schematic power-law preserving perihelion/aphelion breathing & Mars→Jupiter gap
  return 0.42 + 1.04 * Math.pow(Math.max(distAu, 0.01), 0.38);
}

/** Monotonic 3D radial compression for geocentric distances in AU. */
function geoVisualDistance(id: string, distAu: number, scaleMode: CelestialScaleMode): number {
  if (id === "moon") return scaleMode === "log-relative" ? 0.54 : 0.62;
  if (scaleMode === "log-relative") {
    return 0.82 + 1.95 * Math.log10(1 + distAu * 4.5);
  }
  return 0.85 + 1.12 * Math.pow(Math.max(distAu, 0.05), 0.36);
}

/** Convert ecliptic (lonDeg, latDeg, R) to right-handed Three.js coordinates (+X=0°, +Y=Ecliptic North, -Z=90°). */
function eclipticToThree(lonDeg: number, latDeg: number, r: number): [number, number, number] {
  const lon = (lonDeg * Math.PI) / 180;
  const lat = (latDeg * Math.PI) / 180;
  const cosLat = Math.cos(lat);
  return [r * cosLat * Math.cos(lon), r * Math.sin(lat), -r * cosLat * Math.sin(lon)];
}

function createCanvasTexture(
  width: number,
  height: number,
  draw: (ctx: CanvasRenderingContext2D, w: number, h: number) => void,
  srgb = true,
): THREE.CanvasTexture | null {
  if (typeof document === "undefined") return null;
  const canvas = document.createElement("canvas");
  canvas.width = width;
  canvas.height = height;
  const ctx = canvas.getContext("2d");
  if (!ctx) return null;
  draw(ctx, width, height);
  const tex = new THREE.CanvasTexture(canvas);
  tex.colorSpace = srgb ? THREE.SRGBColorSpace : THREE.NoColorSpace;
  tex.wrapS = THREE.RepeatWrapping;
  tex.wrapT = THREE.ClampToEdgeWrapping;
  tex.needsUpdate = true;
  return tex;
}

const BIOME_COLORS: Record<string, string> = {
  forest: "#2f6b47",
  temperate: "#3b8250",
  tropical: "#267342",
  desert: "#c2a167",
  ice: "#e4f0f7",
};

/** High-resolution (1024×512) Natural Earth equirectangular albedo & ocean roughness maps. */
function makeEarthTextures(): {
  albedo: THREE.CanvasTexture | null;
  roughness: THREE.CanvasTexture | null;
} {
  const project = (lon: number, lat: number, w: number, h: number): [number, number] => [
    ((lon + 180) / 360) * w,
    ((90 - lat) / 180) * h,
  ];

  const albedo = createCanvasTexture(1024, 512, (ctx, w, h) => {
    const ocean = ctx.createLinearGradient(0, 0, 0, h);
    ocean.addColorStop(0, "#1c4a73");
    ocean.addColorStop(0.16, "#0d3962");
    ocean.addColorStop(0.5, "#092b4f");
    ocean.addColorStop(0.84, "#0d3962");
    ocean.addColorStop(1, "#1c4a73");
    ctx.fillStyle = ocean;
    ctx.fillRect(0, 0, w, h);

    // Subtle equirectangular graticule (Equator + Greenwich Prime Meridian 0°E)
    ctx.strokeStyle = "rgba(145, 210, 240, 0.14)";
    ctx.lineWidth = 1;
    ctx.beginPath();
    ctx.moveTo(0, h / 2);
    ctx.lineTo(w, h / 2);
    ctx.moveTo(w / 2, 0);
    ctx.lineTo(w / 2, h);
    ctx.stroke();

    for (const poly of EARTH_LANDMASSES) {
      if (poly.points.length < 3) continue;
      ctx.fillStyle = BIOME_COLORS[poly.biome] ?? "#3b8250";
      ctx.beginPath();
      poly.points.forEach(([lon, lat], i) => {
        const [x, y] = project(lon, lat, w, h);
        if (i === 0) ctx.moveTo(x, y);
        else ctx.lineTo(x, y);
      });
      ctx.closePath();
      ctx.fill();
      ctx.strokeStyle = "rgba(210, 232, 220, 0.15)";
      ctx.lineWidth = 0.8;
      ctx.stroke();
    }

    // Arctic sea-ice cap above 82°N
    ctx.fillStyle = "rgba(232, 244, 250, 0.85)";
    ctx.fillRect(0, 0, w, h * (8 / 180));
  });

  // Ocean = smooth specular (0.28), Land = matte (0.88)
  const roughness = createCanvasTexture(
    512,
    256,
    (ctx, w, h) => {
      ctx.fillStyle = "rgb(72, 72, 72)";
      ctx.fillRect(0, 0, w, h);
      ctx.fillStyle = "rgb(228, 228, 228)";
      for (const poly of EARTH_LANDMASSES) {
        if (poly.points.length < 3) continue;
        ctx.beginPath();
        poly.points.forEach(([lon, lat], i) => {
          const [x, y] = project(lon, lat, w, h);
          if (i === 0) ctx.moveTo(x, y);
          else ctx.lineTo(x, y);
        });
        ctx.closePath();
        ctx.fill();
      }
    },
    false,
  );

  return { albedo, roughness };
}

/** Seamless wrap-around translucent Earth cloud layer (drawn at x, x-w, x+w to eliminate ±180° seam). */
function makeCloudTexture(): THREE.CanvasTexture | null {
  return createCanvasTexture(512, 256, (ctx, w, h) => {
    ctx.clearRect(0, 0, w, h);
    let seed = 9137;
    const rand = () => {
      seed = (seed * 16807) % 2147483647;
      return (seed - 1) / 2147483646;
    };
    for (let i = 0; i < 150; i += 1) {
      const x = rand() * w;
      const y = (0.1 + rand() * 0.8) * h;
      const rx = 14 + rand() * 40;
      const ry = 4 + rand() * 10;
      const rot = (rand() - 0.5) * 0.35;
      const alpha = 0.08 + rand() * 0.2;
      ctx.fillStyle = `rgba(235, 246, 255, ${alpha.toFixed(2)})`;
      for (const dx of [-w, 0, w]) {
        ctx.beginPath();
        ctx.ellipse(x + dx, y, rx, ry, rot, 0, Math.PI * 2);
        ctx.fill();
      }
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
        ctx.arc(rand() * w, rand() * h, 2 + rand() * 8, 0, Math.PI * 2);
        ctx.fill();
      }
      return;
    }

    if (id === "jupiter") {
      const bands = ["#d9b58b", "#b67e52", "#e8d2b4", "#a96c45", "#dfbe96", "#c48a5b", "#e3caa7"];
      bands.forEach((col, i) => {
        ctx.fillStyle = col;
        ctx.fillRect(0, (i / bands.length) * h, w, h / bands.length + 1);
      });
      ctx.fillStyle = "#c9583c";
      ctx.beginPath();
      ctx.ellipse(w * 0.62, h * 0.64, 18, 9, -0.1, 0, Math.PI * 2);
      ctx.fill();
      return;
    }

    if (id === "saturn") {
      const bands = ["#e6cfa2", "#d2b47c", "#ecdcb6", "#c9ab73", "#e2c897", "#d4b781"];
      bands.forEach((col, i) => {
        ctx.fillStyle = col;
        ctx.fillRect(0, (i / bands.length) * h, w, h / bands.length + 1);
      });
      return;
    }

    if (id === "mars") {
      ctx.fillStyle = "#c96242";
      ctx.fillRect(0, 0, w, h);
      for (let i = 0; i < 65; i += 1) {
        ctx.fillStyle = rand() > 0.45 ? "rgba(115,44,24,0.3)" : "rgba(235,148,108,0.22)";
        ctx.beginPath();
        ctx.ellipse(rand() * w, rand() * h, 6 + rand() * 20, 4 + rand() * 10, rand(), 0, Math.PI * 2);
        ctx.fill();
      }
      ctx.fillStyle = "#f2f6fa";
      ctx.fillRect(0, 0, w, h * 0.08);
      ctx.fillRect(0, h * 0.93, w, h * 0.07);
      return;
    }

    if (id === "moon" || id === "mercury") {
      ctx.fillStyle = id === "moon" ? "#cfd7e0" : "#afa497";
      ctx.fillRect(0, 0, w, h);
      for (let i = 0; i < 85; i += 1) {
        ctx.fillStyle = rand() > 0.4 ? "rgba(70,76,84,0.28)" : "rgba(245,248,252,0.2)";
        ctx.beginPath();
        ctx.arc(rand() * w, rand() * h, 2 + rand() * 9, 0, Math.PI * 2);
        ctx.fill();
      }
      return;
    }

    const base = PLANET_SPECS[id]?.color ?? "#a8c7e0";
    ctx.fillStyle = base;
    ctx.fillRect(0, 0, w, h);
    for (let i = 0; i < 14; i += 1) {
      ctx.fillStyle = i % 2 === 0 ? "rgba(255,255,255,0.12)" : "rgba(15,35,60,0.14)";
      ctx.fillRect(0, (i / 14) * h, w, h / 14);
    }
  });
}

function SpaceLabel({
  position,
  children,
  color = "#d6e9f2",
}: {
  position: [number, number, number];
  children: React.ReactNode;
  color?: string;
}) {
  return (
    <Html position={position} center distanceFactor={11} style={{ pointerEvents: "none" }}>
      <span
        style={{
          color,
          fontSize: 10.5,
          fontFamily: "var(--font-mono), monospace",
          whiteSpace: "nowrap",
          textShadow: "0 1px 6px rgba(4,10,16,0.95)",
          letterSpacing: "0.02em",
        }}
      >
        {children}
      </span>
    </Html>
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

/** Background starfield around the celestial sphere. */
function Starfield() {
  const positions = useMemo(() => {
    const count = 850;
    const arr = new Float32Array(count * 3);
    let seed = 13379;
    const rand = () => {
      seed = (seed * 16807) % 2147483647;
      return (seed - 1) / 2147483646;
    };
    for (let i = 0; i < count; i += 1) {
      const u = rand() * 2 - 1;
      const phi = rand() * Math.PI * 2;
      const r = 13 + rand() * 9;
      const s = Math.sqrt(Math.max(0, 1 - u * u));
      arr[i * 3] = r * s * Math.cos(phi);
      arr[i * 3 + 1] = r * u;
      arr[i * 3 + 2] = r * s * Math.sin(phi);
    }
    return arr;
  }, []);

  return (
    <points>
      <bufferGeometry>
        <bufferAttribute attach="attributes-position" args={[positions, 3]} />
      </bufferGeometry>
      <pointsMaterial
        color="#d7ecff"
        size={0.07}
        transparent
        opacity={0.72}
        sizeAttenuation
        depthWrite={false}
      />
    </points>
  );
}

/** Circular reference ring on the ecliptic (or tilted by tiltX). */
function OrbitRing({
  radius,
  color,
  opacity = 0.25,
  tiltX = 0,
}: {
  radius: number;
  color: string;
  opacity?: number;
  tiltX?: number;
}) {
  const line = useMemo(() => {
    const segs = 128;
    const pts: THREE.Vector3[] = [];
    for (let i = 0; i <= segs; i += 1) {
      const a = (i / segs) * Math.PI * 2;
      pts.push(new THREE.Vector3(radius * Math.cos(a), 0, -radius * Math.sin(a)));
    }
    const geo = new THREE.BufferGeometry().setFromPoints(pts);
    const mat = new THREE.LineBasicMaterial({ color, transparent: true, opacity, depthWrite: false });
    return new THREE.Line(geo, mat);
  }, [radius, color, opacity]);

  useEffect(
    () => () => {
      line.geometry.dispose();
      (line.material as THREE.Material).dispose();
    },
    [line],
  );

  return <primitive object={line} rotation={[tiltX, 0, 0]} />;
}

/** True 3D inclined elliptical orbit curve rendered from VSOP87/ELP2000 OrbitSample3D samples. */
function InclinedOrbit3D({
  samples,
  radiusFn,
  color,
  opacity = 0.3,
}: {
  samples: readonly OrbitSample3D[];
  radiusFn: (distAu: number) => number;
  color: string;
  opacity?: number;
}) {
  const positions = useMemo(() => {
    const arr = new Float32Array(samples.length * 3);
    samples.forEach((s, i) => {
      const [x, y, z] = eclipticToThree(s.lonDeg, s.latDeg, radiusFn(s.distAu));
      arr[i * 3] = x;
      arr[i * 3 + 1] = y;
      arr[i * 3 + 2] = z;
    });
    return arr;
  }, [samples, radiusFn]);

  if (samples.length < 2) return null;
  return <TrailLine positions={positions} color={color} opacity={opacity} />;
}

/** Textured spinning Earth globe with Natural Earth coastlines, ocean specular mask, seamless clouds, and true axial tilt (-ε). */
function EarthGlobe({
  radius,
  obliquityDeg,
  gmstDeg,
  frameShiftDeg,
}: {
  radius: number;
  obliquityDeg: number;
  gmstDeg: number;
  frameShiftDeg: number;
}) {
  const cloudsRef = useRef<THREE.Mesh>(null);
  const cloudOffsetRef = useRef(0);
  const { albedo, roughness } = useMemo(() => makeEarthTextures(), []);
  const cloudTex = useMemo(() => makeCloudTexture(), []);

  useEffect(
    () => () => {
      albedo?.dispose();
      roughness?.dispose();
      cloudTex?.dispose();
    },
    [albedo, roughness, cloudTex],
  );

  const obliquityRad = (obliquityDeg * Math.PI) / 180;
  const gmstRad = (gmstDeg * Math.PI) / 180;
  const frameShiftRad = (frameShiftDeg * Math.PI) / 180;

  useFrame((_, delta) => {
    cloudOffsetRef.current += Math.min(delta, 0.05) * 0.055;
    if (cloudsRef.current) {
      cloudsRef.current.rotation.y = gmstRad + cloudOffsetRef.current;
    }
  });

  // Outer Y-rotation by -frameShiftRad keeps Equinox/GMST/Sun-Earth geometry locked in Sidereal mode.
  // Inner X-rotation by -obliquityRad tilts Earth's North Pole toward June Solstice (-Z) so seasons are accurate!
  return (
    <group rotation={[0, -frameShiftRad, 0]}>
      <group rotation={[-obliquityRad, 0, 0]}>
        <mesh rotation={[0, gmstRad, 0]}>
          <sphereGeometry args={[radius, 48, 36]} />
          <meshStandardMaterial
            map={albedo ?? undefined}
            roughnessMap={roughness ?? undefined}
            color={albedo ? "#ffffff" : "#2c84c4"}
            roughness={0.95}
            metalness={0.05}
          />
        </mesh>
        <mesh ref={cloudsRef} rotation={[0, gmstRad, 0]}>
          <sphereGeometry args={[radius * 1.022, 36, 28]} />
          <meshStandardMaterial
            map={cloudTex ?? undefined}
            transparent
            opacity={0.72}
            depthWrite={false}
            roughness={0.92}
          />
        </mesh>
        <mesh>
          <sphereGeometry args={[radius * 1.085, 32, 24]} />
          <meshBasicMaterial
            color="#68c8ff"
            transparent
            opacity={0.14}
            side={THREE.BackSide}
            depthWrite={false}
          />
        </mesh>
      </group>
    </group>
  );
}

/** Earth at center of Geocentric view + true 3D combined Moon+0.46×Sun quadrupole tidal ellipsoid. */
function EarthAndTidalBulge({
  earthRadius,
  moonLonDeg,
  moonLatDeg,
  sunLonDeg,
  sunLatDeg,
  springTideGauge,
  obliquityDeg,
  gmstDeg,
  frameShiftDeg,
}: {
  earthRadius: number;
  moonLonDeg: number;
  moonLatDeg: number;
  sunLonDeg: number;
  sunLatDeg: number;
  springTideGauge: number;
  obliquityDeg: number;
  gmstDeg: number;
  frameShiftDeg: number;
}) {
  // Principal axis of the combined 3D Moon (1.0) + Sun (0.46) quadrupole tidal tensor
  const tideQuat = useMemo(() => {
    const [mx, my, mz] = eclipticToThree(moonLonDeg, moonLatDeg, 1);
    const [sx, sy, sz] = eclipticToThree(sunLonDeg, sunLatDeg, 1);
    // Align Sun sign with Moon hemisphere so quadrupole (+u ⊗ +u) adds constructively at syzygy
    const dot = mx * sx + my * sy + mz * sz;
    const sign = dot >= 0 ? 1 : -1;
    const dir = new THREE.Vector3(mx + 0.46 * sign * sx, my + 0.46 * sign * sy, mz + 0.46 * sign * sz).normalize();
    return new THREE.Quaternion().setFromUnitVectors(new THREE.Vector3(1, 0, 0), dir);
  }, [moonLonDeg, moonLatDeg, sunLonDeg, sunLatDeg]);

  const stretch = 1.24 + 0.14 * Math.tanh(springTideGauge * 0.7);
  const squeeze = 1 / Math.sqrt(stretch);

  return (
    <group>
      <EarthGlobe
        radius={earthRadius}
        obliquityDeg={obliquityDeg}
        gmstDeg={gmstDeg}
        frameShiftDeg={frameShiftDeg}
      />
      {/* Combined Moon + 0.46×Sun 3D quadrupole tidal ellipsoid (exaggerated ~3×10⁶× for visibility) */}
      <mesh quaternion={tideQuat} scale={[stretch, squeeze, squeeze]}>
        <icosahedronGeometry args={[earthRadius * 1.48, 3]} />
        <meshBasicMaterial
          color={springTideGauge >= 0 ? GOLD : LAVENDER}
          wireframe
          transparent
          opacity={0.26}
          depthWrite={false}
        />
      </mesh>
      <SpaceLabel position={[0, -earthRadius * 1.95, 0]} color="#8fd8f2">
        Earth (B_r · GMST {gmstDeg.toFixed(0)}°)
      </SpaceLabel>
    </group>
  );
}

/** 12-division ecliptic zodiac wheel + true tilted equatorial plane (Rx(-ε), synced with Sidereal frame). */
function ReferencePlanes({
  obliquityDeg,
  frame,
  frameShiftDeg,
}: {
  obliquityDeg: number;
  frame: string;
  frameShiftDeg: number;
}) {
  const outerR = 4.35;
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
  const frameShiftRad = (frameShiftDeg * Math.PI) / 180;

  return (
    <group>
      <OrbitRing radius={outerR} color={GOLD} opacity={0.42} />
      <lineSegments>
        <bufferGeometry>
          <bufferAttribute attach="attributes-position" args={[tickPositions, 3]} />
        </bufferGeometry>
        <lineBasicMaterial color={GOLD} transparent opacity={0.38} depthWrite={false} />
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

      {/* Equatorial plane tilted by -ε around Vernal Equinox axis (+X rotated by -frameShiftRad) */}
      <group rotation={[0, -frameShiftRad, 0]}>
        <OrbitRing radius={outerR * 0.94} color={CYAN} opacity={0.34} tiltX={-obliquityRad} />
        <SpaceLabel
          position={[
            outerR * 0.65,
            outerR * 0.94 * Math.sin(obliquityRad) * 0.55 + 0.22,
            -outerR * 0.72,
          ]}
          color={CYAN}
        >
          Equatorial plane (g₁₂ · ε = {obliquityDeg.toFixed(2)}° · {frame})
        </SpaceLabel>
      </group>
    </group>
  );
}

/** Textured planet with true IAU axial obliquity, equatorial rings (Saturn & Uranus), and Moon 1:1 tidal lock. */
function TexturedPlanet({
  id,
  name,
  symbol,
  position,
  size,
  tidalLockLonRad,
  emitLight = false,
}: {
  id: string;
  name: string;
  symbol: string;
  position: [number, number, number];
  size: number;
  tidalLockLonRad?: number;
  emitLight?: boolean;
}) {
  const meshRef = useRef<THREE.Mesh>(null);
  const spec = PLANET_SPECS[id] ?? { color: "#ffffff", radiusEarth: 1, obliquityDeg: 0, spinRate: 0.2 };
  const tex = useMemo(() => makePlanetTexture(id), [id]);

  useEffect(() => () => tex?.dispose(), [tex]);

  useFrame((_, delta) => {
    if (meshRef.current && spec.spinRate > 0) {
      meshRef.current.rotation.y += Math.min(delta, 0.05) * spec.spinRate;
    }
  });

  const isSun = id === "sun";
  const tiltRad = (spec.obliquityDeg * Math.PI) / 180;

  return (
    <group position={position}>
      {/* True axial obliquity group (rings mounted equatorially inside!) */}
      <group rotation={[0, 0, -tiltRad]}>
        <mesh
          ref={meshRef}
          rotation={tidalLockLonRad !== undefined ? [0, tidalLockLonRad + Math.PI, 0] : [0, 0, 0]}
        >
          <sphereGeometry args={[size, 32, 24]} />
          {isSun ? (
            <meshBasicMaterial map={tex ?? undefined} color={tex ? "#ffffff" : "#ffd275"} />
          ) : (
            <meshStandardMaterial
              map={tex ?? undefined}
              color={tex ? "#ffffff" : spec.color}
              roughness={0.78}
              metalness={0.04}
            />
          )}
        </mesh>
        {id === "saturn" ? (
          <group rotation={[Math.PI / 2, 0, 0]}>
            <mesh>
              <ringGeometry args={[size * 1.38, size * 1.92, 56]} />
              <meshBasicMaterial color="#e6c88e" side={THREE.DoubleSide} transparent opacity={0.7} />
            </mesh>
            <mesh>
              <ringGeometry args={[size * 2.02, size * 2.48, 56]} />
              <meshBasicMaterial color="#cbb07c" side={THREE.DoubleSide} transparent opacity={0.48} />
            </mesh>
          </group>
        ) : null}
        {id === "uranus" ? (
          <mesh rotation={[Math.PI / 2, 0, 0]}>
            <ringGeometry args={[size * 1.55, size * 1.78, 48]} />
            <meshBasicMaterial color="#a6dce6" side={THREE.DoubleSide} transparent opacity={0.32} />
          </mesh>
        ) : null}
      </group>

      {isSun ? (
        <>
          <mesh>
            <sphereGeometry args={[size * 1.42, 24, 18]} />
            <meshBasicMaterial
              color="#ffb84d"
              transparent
              opacity={0.22}
              depthWrite={false}
              blending={THREE.AdditiveBlending}
            />
          </mesh>
          {emitLight ? <pointLight color="#fff4dc" intensity={3.2} distance={0} decay={0} /> : null}
        </>
      ) : null}

      <SpaceLabel position={[0, size + 0.14, 0]} color={spec.color}>
        {symbol} {name}
      </SpaceLabel>
    </group>
  );
}

/** Sun-centered solar system with true 3D inclined VSOP87 orbits, Earth+Moon subsystem, and exact J2000 galactic velocity vector. */
function HeliocentricScene({
  snap,
  scaleMode,
}: {
  snap: CelestialSnapshot;
  scaleMode: CelestialScaleMode;
}) {
  const frameShiftDeg = snap.frame === "sidereal" ? snap.ayanamsaDeg : 0;
  const epochDay = snap.isoDate.slice(0, 10);

  // Sample true 3D inclined, eccentric VSOP87 orbits once per date/frame (re-sampled only when day or frame changes)
  const orbitSamples = useMemo(() => {
    const epoch = new Date(`${epochDay}T12:00:00Z`);
    const ids = ["mercury", "venus", "earth", "mars", "jupiter", "saturn", "uranus", "neptune"];
    const map = new Map<string, readonly OrbitSample3D[]>();
    for (const id of ids) {
      map.set(id, sampleHeliocentricOrbit3D(id, epoch, snap.frame, 96));
    }
    return map;
  }, [epochDay, snap.frame]);

  const moonOrbitSamples = useMemo(() => {
    const epoch = new Date(`${epochDay}T12:00:00Z`);
    return sampleMoonOrbit3D(epoch, snap.frame, 64);
  }, [epochDay, snap.frame]);

  const radiusFn = useMemo(
    () => (d: number) => helioVisualDistance(d, scaleMode),
    [scaleMode],
  );

  const earthR = radiusFn(snap.earthHelioDistanceAu);
  const earthPos = eclipticToThree(snap.earthHelioLongitudeDeg, snap.earthHelioLatitudeDeg, earthR);
  const moonBody = snap.bodies[0];
  const moonR = scaleMode === "true-au" ? 0.08 : 0.24;
  const moonLocalPos = eclipticToThree(
    moonBody?.longitudeDeg ?? 0,
    moonBody?.latitudeDeg ?? 0,
    moonR,
  );
  const moonRadiusFn = useMemo(() => () => moonR, [moonR]);

  // Exact J2000 galactic orbital velocity direction (l = 90°, b = 0° → λ = 347.34°, β = +59.58°)
  const { apexLine, apexLabelPos } = useMemo(() => {
    const lonDeg = 347.34 - frameShiftDeg;
    const [vx, vy, vz] = eclipticToThree(lonDeg, 59.58, 1.9);
    return {
      apexLine: new Float32Array([0, 0, 0, vx, vy, vz]),
      apexLabelPos: [vx * 1.06, vy + 0.14, vz * 1.06] as [number, number, number],
    };
  }, [frameShiftDeg]);

  const planets = snap.bodies.filter((b) => b.id !== "sun" && b.id !== "moon");
  const sunSize = visualBodyRadius("sun", scaleMode, "heliocentric");
  const earthSize = visualBodyRadius("earth", scaleMode, "heliocentric");
  const moonSize = Math.max(0.02, visualBodyRadius("moon", scaleMode, "heliocentric") * 0.72);

  return (
    <group>
      <Starfield />
      {/* Sun at the origin with decay=0 omnidirectional point light for crisp terminators across all planets */}
      <TexturedPlanet
        id="sun"
        name={scaleMode === "log-relative" ? "Sun (109× R⊕, capped)" : "Sun (Heliocenter)"}
        symbol="☉"
        position={[0, 0, 0]}
        size={sunSize}
        emitLight
      />

      {/* Exact J2000 Galactic orbital velocity vector (l=90°, b=0° → Cygnus, 59.6° to ecliptic) */}
      <lineSegments>
        <bufferGeometry>
          <bufferAttribute attach="attributes-position" args={[apexLine, 3]} />
        </bufferGeometry>
        <lineBasicMaterial color={GOLD} transparent opacity={0.62} depthWrite={false} />
      </lineSegments>
      <SpaceLabel position={apexLabelPos} color={GOLD}>
        Galactic velocity (l=90°, b=0°) · 230 km/s (59.6° to ecliptic)
      </SpaceLabel>

      {/* Earth's true 3D VSOP87 orbit + spinning Earth + 5.145°-inclined Moon */}
      <InclinedOrbit3D
        samples={orbitSamples.get("earth") ?? []}
        radiusFn={radiusFn}
        color={CYAN}
        opacity={0.5}
      />
      <group position={earthPos}>
        <EarthGlobe
          radius={earthSize}
          obliquityDeg={snap.obliquityDeg}
          gmstDeg={snap.gmstDeg}
          frameShiftDeg={frameShiftDeg}
        />
        <InclinedOrbit3D
          samples={moonOrbitSamples}
          radiusFn={moonRadiusFn}
          color="#9fb6c8"
          opacity={0.38}
        />
        <TexturedPlanet
          id="moon"
          name=""
          symbol=""
          position={moonLocalPos}
          size={moonSize}
          tidalLockLonRad={((moonBody?.longitudeDeg ?? 0) * Math.PI) / 180}
        />
        <SpaceLabel position={[0, earthSize + 0.16, 0]} color="#8fd8f2">
          ⊕ Earth + ☽ Moon
        </SpaceLabel>
      </group>

      {/* Planets on their true 3D inclined, eccentric VSOP87 orbits */}
      {planets.map((b) => {
        const r = radiusFn(b.helioDistanceAu);
        const pos = eclipticToThree(b.helioLongitudeDeg, b.helioLatitudeDeg, r);
        const size = visualBodyRadius(b.id, scaleMode, "heliocentric");
        return (
          <group key={b.id}>
            <InclinedOrbit3D
              samples={orbitSamples.get(b.id) ?? []}
              radiusFn={radiusFn}
              color="#385b74"
              opacity={0.32}
            />
            <TexturedPlanet id={b.id} name={b.name} symbol={b.symbol} position={pos} size={size} />
          </group>
        );
      })}
    </group>
  );
}

/** 3D Milky Way disk: 27° Galactic Bar, 4 trailing logarithmic spiral arms (pitch 12.5°), exponential Thin (300 pc) + Thick (950 pc) disks, rotating CLOCKWISE from Galactic North. */
function MilkyWayDisk({ galacticMyr, periodMyr }: { galacticMyr: number; periodMyr: number }) {
  const diskRef = useRef<THREE.Points>(null);

  const { positions, colors } = useMemo(() => {
    const count = 3200;
    const pos = new Float32Array(count * 3);
    const col = new Float32Array(count * 3);
    let seed = 42071;
    const rand = () => {
      seed = (seed * 16807) % 2147483647;
      return (seed - 1) / 2147483646;
    };
    const expSign = (h: number) => (rand() > 0.5 ? 1 : -1) * h * -Math.log(Math.max(1e-4, rand()));

    const arms = 4;
    const pitchRad = (12.5 * Math.PI) / 180;
    const kLog = 1 / Math.tan(pitchRad); // ≈ 4.51
    const barAngleRad = (27 * Math.PI) / 180; // 27° to Sun–GC line

    for (let i = 0; i < count; i += 1) {
      let x = 0;
      let y = 0;
      let z = 0;
      let r = 0;

      if (i < 520) {
        // Triaxial Galactic Bar (half-length ≈ 4.5 kpc → 1.40 units at R_0 = 8.178 kpc → 2.55)
        const bx = (rand() * 2 - 1) * 1.25 * Math.pow(rand(), 0.45);
        const bz = (rand() * 2 - 1) * 0.34 * Math.exp(-Math.abs(bx) * 0.6);
        x = bx * Math.cos(barAngleRad) - bz * Math.sin(barAngleRad);
        z = bx * Math.sin(barAngleRad) + bz * Math.cos(barAngleRad);
        y = expSign(0.11);
        r = Math.hypot(x, z);
      } else {
        // 4 trailing logarithmic spiral arms + exponential Thin (88%, 300 pc → 0.094) & Thick (12%, 950 pc → 0.296) disks
        const arm = i % arms;
        const r0 = 0.55;
        r = r0 + Math.pow(rand(), 0.78) * 3.55;
        const logSpiral = kLog * Math.log(r / r0) * 0.32;
        const scatter = (rand() - 0.5) * (0.42 + r * 0.08);
        // Trailing spiral for CLOCKWISE rotation from +Y: theta increases CCW with r
        const theta = (arm / arms) * Math.PI * 2 + logSpiral + scatter;
        const isThick = rand() < 0.12;
        x = r * Math.cos(theta);
        z = -r * Math.sin(theta);
        y = expSign(isThick ? 0.26 : 0.082);
      }

      pos[i * 3] = x;
      pos[i * 3 + 1] = y;
      pos[i * 3 + 2] = z;

      const t = Math.min(1, r / 3.4);
      col[i * 3] = 1.0 * (1 - t) + 0.52 * t;
      col[i * 3 + 1] = 0.84 * (1 - t) + 0.78 * t;
      col[i * 3 + 2] = 0.56 * (1 - t) + 1.0 * t;
    }
    return { positions: pos, colors: col };
  }, []);

  // Clockwise rotation from +Y (pattern speed ≈ 0.85 Ω_☉)
  const diskAngle = -0.85 * ((2 * Math.PI * galacticMyr) / periodMyr);

  return (
    <points ref={diskRef} rotation={[0, diskAngle, 0]}>
      <bufferGeometry>
        <bufferAttribute attach="attributes-position" args={[positions, 3]} />
        <bufferAttribute attach="attributes-color" args={[colors, 3]} />
      </bufferGeometry>
      <pointsMaterial
        size={0.052}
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

/**
 * Galactocentric view: Sagittarius A* at origin, 3D Milky Way (bar + logarithmic trailing arms + thin/thick disk),
 * and the Sun + 60.19°-tilted solar system orbiting CLOCKWISE on the 8.178 kpc Solar Circle (T = 218.4 Myr),
 * with live-updated attached helical wakes driven directly by galacticMyr (zero detachment).
 */
function GalactocentricScene({
  snap,
  galacticMyr,
}: {
  snap: CelestialSnapshot;
  galacticMyr: number;
}) {
  const solarCircleR = 2.55; // R_0 = 8.178 kpc (1 scene unit = 3.207 kpc)
  const periodMyr = snap.galacticPeriodMyr; // 218.4 Myr self-consistent with R_0=8.178 kpc, v_0=230 km/s
  const segs = 140;
  const arcSpanMyr = 46; // Trailing wake spans last 46 Myr along the Solar Circle

  const earthTex = useMemo(() => makeEarthTextures().albedo, []);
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

  // Exact J2000 Ecliptic North Pole in local (r_hat=l180°, y_hat=b+90°, t_hat=l90°):
  // n_ENP = (+0.0965, +0.4971, +0.8623), orthonormal basis (e1, e2) with e1 × e2 = n_ENP (60.19° tilt, leading forward)
  const e1: readonly [number, number, number] = [0.9938, 0, -0.1112];
  const e2: readonly [number, number, number] = [-0.0553, 0.8677, -0.494];

  const evalSunAndPlanets = (tMyr: number) => {
    // Clockwise viewed from +Y: angle phi increases clockwise → (R cos phi, y, +R sin phi)
    const phi = (2 * Math.PI * tMyr) / periodMyr;
    const cx = solarCircleR * Math.cos(phi);
    const cz = solarCircleR * Math.sin(phi);
    // Vertical oscillation ±70 pc every 64 Myr (exaggerated 2.5× to ±0.055 units for legibility)
    const cy = 0.055 * Math.sin(0.302 + (2 * Math.PI * tMyr) / 64);

    // Local right-handed frame at phi: r_hat outward, t_hat clockwise tangent (+v_Sun)
    const rx = Math.cos(phi);
    const rz = Math.sin(phi);
    const tx = -Math.sin(phi);
    const tz = Math.cos(phi);

    // Schematic visual orbital phase preserving exact Keplerian ratios Earth : Jupiter : Saturn = 1 : 1/11.862 : 1/29.457
    const earthPhase = tMyr * 0.95;
    const jupPhase = earthPhase / 11.862 + 1.1;
    const satPhase = earthPhase / 29.457 + 2.6;

    const place = (rOrb: number, ang: number): [number, number, number] => {
      const ca = Math.cos(ang);
      const sa = Math.sin(ang);
      const locR = rOrb * (ca * e1[0] + sa * e2[0]);
      const locY = rOrb * (ca * e1[1] + sa * e2[1]);
      const locT = rOrb * (ca * e1[2] + sa * e2[2]);
      return [cx + locR * rx + locT * tx, cy + locY, cz + locR * rz + locT * tz];
    };

    return {
      sun: [cx, cy, cz] as [number, number, number],
      earth: place(0.22, earthPhase),
      jupiter: place(0.38, jupPhase),
      saturn: place(0.52, satPhase),
    };
  };

  // Live trailing wakes computed directly from galacticMyr so Sun & planets NEVER detach!
  const { sunWake, earthHelix, jupiterHelix, current } = useMemo(() => {
    const sunArr = new Float32Array((segs + 1) * 3);
    const earthArr = new Float32Array((segs + 1) * 3);
    const jupArr = new Float32Array((segs + 1) * 3);
    for (let i = 0; i <= segs; i += 1) {
      const u = i / segs; // 0 = past tail, 1 = current galacticMyr
      const tSample = galacticMyr - (1 - u) * arcSpanMyr;
      const st = evalSunAndPlanets(tSample);
      sunArr[i * 3] = st.sun[0];
      sunArr[i * 3 + 1] = st.sun[1];
      sunArr[i * 3 + 2] = st.sun[2];
      earthArr[i * 3] = st.earth[0];
      earthArr[i * 3 + 1] = st.earth[1];
      earthArr[i * 3 + 2] = st.earth[2];
      jupArr[i * 3] = st.jupiter[0];
      jupArr[i * 3 + 1] = st.jupiter[1];
      jupArr[i * 3 + 2] = st.jupiter[2];
    }
    return {
      sunWake: sunArr,
      earthHelix: earthArr,
      jupiterHelix: jupArr,
      current: evalSunAndPlanets(galacticMyr),
    };
  }, [galacticMyr, periodMyr]);

  return (
    <group>
      <Starfield />
      <MilkyWayDisk galacticMyr={galacticMyr} periodMyr={periodMyr} />

      {/* Sagittarius A* marker (schematic, not to scale — true R_s ≈ 0.085 AU) */}
      <group>
        <mesh>
          <sphereGeometry args={[0.09, 28, 22]} />
          <meshBasicMaterial color="#05060a" />
        </mesh>
        <mesh rotation={[Math.PI / 2, 0, 0]}>
          <ringGeometry args={[0.115, 0.22, 48]} />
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
        <pointLight color="#ffe3b5" intensity={2.6} distance={16} decay={1.1} />
        <SpaceLabel position={[0, 0.44, 0]} color="#ffd896">
          Sagittarius A* marker (4.3×10⁶ M☉ · schematic core)
        </SpaceLabel>
      </group>

      {/* Concentric kiloparsec reference rings */}
      <OrbitRing radius={1.25} color="#4d5c78" opacity={0.26} />
      <OrbitRing radius={solarCircleR} color={GOLD} opacity={0.45} />
      <OrbitRing radius={3.75} color="#3a526a" opacity={0.22} />
      <SpaceLabel position={[0, 0.14, -solarCircleR - 0.22]} color={GOLD}>
        Solar Circle · R₀ = {snap.solarCircleKpc.toFixed(3)} kpc · v☉ = {snap.galacticSpeedKmS} km/s (T = {periodMyr.toFixed(1)} Myr, CW)
      </SpaceLabel>

      {/* Attached trailing helical corkscrew wakes */}
      <TrailLine positions={sunWake} color={GOLD} opacity={0.76} />
      <TrailLine positions={earthHelix} color={CYAN} opacity={0.82} />
      <TrailLine positions={jupiterHelix} color={LAVENDER} opacity={0.56} />

      {/* Moving Sun + 60.19°-tilted Solar System inset (schematic ×1.6×10⁸ inset) */}
      <TexturedPlanet
        id="sun"
        name="Sun + Solar System (60.2° tilt)"
        symbol="☉"
        position={current.sun}
        size={0.1}
      />
      <mesh position={current.earth}>
        <sphereGeometry args={[0.044, 24, 18]} />
        <meshStandardMaterial map={earthTex ?? undefined} color="#ffffff" roughness={0.6} />
      </mesh>
      <mesh position={current.jupiter}>
        <sphereGeometry args={[0.064, 22, 16]} />
        <meshStandardMaterial map={jupTex ?? undefined} color="#ffffff" roughness={0.7} />
      </mesh>
      <group position={current.saturn} rotation={[0, 0, -(26.73 * Math.PI) / 180]}>
        <mesh>
          <sphereGeometry args={[0.056, 20, 16]} />
          <meshStandardMaterial map={satTex ?? undefined} color="#ffffff" roughness={0.7} />
        </mesh>
        <mesh rotation={[Math.PI / 2, 0, 0]}>
          <ringGeometry args={[0.078, 0.132, 36]} />
          <meshBasicMaterial color="#e6c88e" side={THREE.DoubleSide} transparent opacity={0.68} />
        </mesh>
      </group>
    </group>
  );
}

/** Earth-centered 3D view with true ecliptic latitudes, 5.145°-inclined Moon orbit, parallel solar lighting, and monotonic body radii. */
function GeocentricScene({
  snap,
  scaleMode,
}: {
  snap: CelestialSnapshot;
  scaleMode: CelestialScaleMode;
}) {
  const frameShiftDeg = snap.frame === "sidereal" ? snap.ayanamsaDeg : 0;
  const epochDay = snap.isoDate.slice(0, 10);

  const moonOrbitSamples = useMemo(() => {
    const epoch = new Date(`${epochDay}T12:00:00Z`);
    return sampleMoonOrbit3D(epoch, snap.frame, 72);
  }, [epochDay, snap.frame]);

  const moonRadiusFn = useMemo(
    () => () => geoVisualDistance("moon", 0.00257, scaleMode),
    [scaleMode],
  );

  const bodyCoords = useMemo(() => {
    const map = new Map<string, [number, number, number]>();
    for (const b of snap.bodies) {
      const r = geoVisualDistance(b.id, b.distanceAu, scaleMode);
      map.set(b.name, eclipticToThree(b.longitudeDeg, b.latitudeDeg, r));
    }
    return map;
  }, [snap.bodies, scaleMode]);

  const moon = snap.bodies[0];
  const sun = snap.bodies[1];
  const sunDirPos = eclipticToThree(sun?.longitudeDeg ?? 0, sun?.latitudeDeg ?? 0, 12);
  const earthRadius = visualBodyRadius("earth", scaleMode, "geocentric");

  return (
    <group>
      <Starfield />
      {/* Parallel-ray directional light from Sun's true 3D unit vector for authentic 50/50 day/night terminator on Earth */}
      <directionalLight position={sunDirPos} color="#fff4dc" intensity={3.0} />

      <EarthAndTidalBulge
        earthRadius={earthRadius}
        moonLonDeg={moon?.longitudeDeg ?? 0}
        moonLatDeg={moon?.latitudeDeg ?? 0}
        sunLonDeg={sun?.longitudeDeg ?? 0}
        sunLatDeg={sun?.latitudeDeg ?? 0}
        springTideGauge={snap.springTideGauge}
        obliquityDeg={snap.obliquityDeg}
        gmstDeg={snap.gmstDeg}
        frameShiftDeg={frameShiftDeg}
      />
      <ReferencePlanes
        obliquityDeg={snap.obliquityDeg}
        frame={snap.frame}
        frameShiftDeg={frameShiftDeg}
      />

      {/* Moon's true 5.145°-inclined 3D elliptical orbit */}
      <InclinedOrbit3D
        samples={moonOrbitSamples}
        radiusFn={moonRadiusFn}
        color={GOLD}
        opacity={0.44}
      />

      {snap.bodies.map((b) => {
        const pos = bodyCoords.get(b.name) ?? [1.5, 0, 0];
        const size = visualBodyRadius(b.id, scaleMode, "geocentric");
        const r = geoVisualDistance(b.id, b.distanceAu, scaleMode);
        return (
          <group key={b.id}>
            {b.id !== "moon" ? (
              <OrbitRing
                radius={r}
                color={b.id === "sun" ? GOLD : "#2a475a"}
                opacity={b.id === "sun" ? 0.34 : 0.16}
              />
            ) : null}
            <TexturedPlanet
              id={b.id}
              name={b.name}
              symbol={b.symbol}
              position={pos}
              size={size}
              tidalLockLonRad={b.id === "moon" ? (b.longitudeDeg * Math.PI) / 180 : undefined}
            />
          </group>
        );
      })}

      {/* Glowing SO(2)-invariant ecliptic-longitude planetary aspect chords */}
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
            <lineBasicMaterial color={chordColor} transparent opacity={0.5} depthWrite={false} />
          </lineSegments>
        );
      })}
    </group>
  );
}

/** 3D tilted, spinning spiral/dwarf/elliptical galaxy oriented along its true Galactic (l, b) spin pole. */
function SpinningSpiralGalaxy({
  spec,
  position,
  visualRadius,
  galacticMyr,
}: {
  spec: LocalGroupGalaxySpec;
  position: [number, number, number];
  visualRadius: number;
  galacticMyr: number;
}) {
  const spinQuat = useMemo(() => {
    const [nx, ny, nz] = galacticToThree(spec.spinPoleL, spec.spinPoleB, 1);
    const pole = new THREE.Vector3(nx, ny, nz).normalize();
    return new THREE.Quaternion().setFromUnitVectors(new THREE.Vector3(0, 1, 0), pole);
  }, [spec.spinPoleL, spec.spinPoleB]);

  const { positions, colors } = useMemo(() => {
    const count = spec.kind === "spiral" ? 900 : spec.kind === "dwarf-spiral" ? 240 : 180;
    const pos = new Float32Array(count * 3);
    const col = new Float32Array(count * 3);
    const core = new THREE.Color(spec.coreColor);
    const armCol = new THREE.Color(spec.armColor);
    let seed = spec.id.split("").reduce((a, c) => a + c.charCodeAt(0) * 197, 31337);
    const rand = () => {
      seed = (seed * 16807) % 2147483647;
      return (seed - 1) / 2147483646;
    };

    const arms = Math.max(1, spec.armCount);
    for (let i = 0; i < count; i += 1) {
      let x = 0;
      let y = 0;
      let z = 0;
      let t = 0;

      if (spec.kind === "elliptical" || i < count * 0.24) {
        const u = rand() * 2 - 1;
        const phi = rand() * Math.PI * 2;
        const r = Math.pow(rand(), 1.7) * visualRadius * (spec.kind === "elliptical" ? 0.9 : 0.34);
        const s = Math.sqrt(Math.max(0, 1 - u * u));
        x = r * s * Math.cos(phi);
        y = r * u * (spec.kind === "elliptical" ? 0.65 : 0.45);
        z = r * s * Math.sin(phi);
        t = r / Math.max(visualRadius, 0.05);
      } else {
        const arm = i % arms;
        const rNorm = 0.14 + Math.pow(rand(), 0.72) * 0.86;
        const r = rNorm * visualRadius;
        const spiral = Math.log(rNorm / 0.14 + 0.2) * 2.1;
        const scatter = (rand() - 0.5) * (0.48 + rNorm * 0.16);
        const theta = (arm / arms) * Math.PI * 2 + spiral + scatter;
        x = r * Math.cos(theta);
        z = -r * Math.sin(theta);
        y = (rand() - 0.5) * visualRadius * 0.08 * (1.2 - rNorm * 0.6);
        t = rNorm;
      }

      pos[i * 3] = x;
      pos[i * 3 + 1] = y;
      pos[i * 3 + 2] = z;

      const c = core.clone().lerp(armCol, Math.min(1, t));
      col[i * 3] = c.r;
      col[i * 3 + 1] = c.g;
      col[i * 3 + 2] = c.b;
    }
    return { positions: pos, colors: col };
  }, [spec, visualRadius]);

  const axisLine = useMemo(() => {
    const h = visualRadius * 0.72;
    return new Float32Array([0, -h, 0, 0, h, 0]);
  }, [visualRadius]);

  // Clockwise spin around local +Y spin pole → trailing logarithmic arms
  const spinAngle = -((2 * Math.PI * galacticMyr) / spec.rotationPeriodMyr);

  return (
    <group position={position}>
      <group quaternion={spinQuat}>
        {/* Spin axis indicator showing 3D galactic angular momentum vector */}
        <lineSegments>
          <bufferGeometry>
            <bufferAttribute attach="attributes-position" args={[axisLine, 3]} />
          </bufferGeometry>
          <lineBasicMaterial color={CYAN} transparent opacity={0.38} depthWrite={false} />
        </lineSegments>
        {/* Spinning galaxy disk & bulge */}
        <group rotation={[0, spinAngle, 0]}>
          <mesh>
            <sphereGeometry args={[visualRadius * 0.14, 18, 14]} />
            <meshBasicMaterial color={spec.coreColor} transparent opacity={0.92} />
          </mesh>
          <points>
            <bufferGeometry>
              <bufferAttribute attach="attributes-position" args={[positions, 3]} />
              <bufferAttribute attach="attributes-color" args={[colors, 3]} />
            </bufferGeometry>
            <pointsMaterial
              size={spec.kind === "spiral" ? 0.044 : 0.036}
              vertexColors
              transparent
              opacity={0.86}
              sizeAttenuation
              depthWrite={false}
              blending={THREE.AdditiveBlending}
            />
          </points>
        </group>
      </group>
      <SpaceLabel
        position={[0, spec.kind === "spiral" ? visualRadius * 0.62 + 0.2 : -visualRadius * 0.7 - 0.12, 0]}
        color={spec.coreColor}
      >
        {spec.kind === "spiral"
          ? `${spec.name} · ${spec.diameterKpc} kpc (T=${spec.rotationPeriodMyr.toFixed(0)} Myr)`
          : spec.id === "lmc"
            ? "LMC"
            : spec.id === "smc"
              ? "SMC"
              : spec.id === "ngc6822"
                ? "NGC 6822"
                : spec.name}
      </SpaceLabel>
    </group>
  );
}

/**
 * Local Group view (1–2 Mpc scale): centered on the MW–M31 Barycenter.
 * Shows spinning tilted Milky Way + LMC/SMC, Andromeda (M31) + M110, Triangulum (M33), NGC 6822,
 * mutual 110 km/s MW–M31 infall toward pericenter (~4.5 Gyr), and the 627 km/s CMB bulk flow toward Shapley.
 */
function LocalGroupScene({ galacticMyr }: { galacticMyr: number }) {
  const kpcPerUnit = 220; // 1 scene unit = 220 kpc → MW–M31 (778 kpc) = 3.54 units, 1 Mpc = 4.55 units

  const mwSpec = LOCAL_GROUP_GALAXIES.find((g) => g.id === "milky-way")!;
  const m31Spec = LOCAL_GROUP_GALAXIES.find((g) => g.id === "andromeda")!;

  // Compute barycenter in MW-centered Galactic Cartesian kpc
  const { baryKpc, m31UnitDir, mwMassFrac, m31MassFrac } = useMemo(() => {
    const m31Raw = galacticToThree(m31Spec.lDeg, m31Spec.bDeg, m31Spec.distKpc);
    const mTot = mwSpec.mass1e12Msun + m31Spec.mass1e12Msun;
    const fM31 = m31Spec.mass1e12Msun / mTot; // ~0.566
    const fMw = mwSpec.mass1e12Msun / mTot; // ~0.434
    const bary: [number, number, number] = [m31Raw[0] * fM31, m31Raw[1] * fM31, m31Raw[2] * fM31];
    const d = Math.hypot(m31Raw[0], m31Raw[1], m31Raw[2]) || 1;
    return {
      baryKpc: bary,
      m31UnitDir: [m31Raw[0] / d, m31Raw[1] / d, m31Raw[2] / d] as [number, number, number],
      mwMassFrac: fMw,
      m31MassFrac: fM31,
    };
  }, [mwSpec, m31Spec]);

  // Smooth mutual infall closure (v_rel = 110 km/s ≈ 0.1125 kpc/Myr → ~4.5 Gyr to first passage)
  // Oscillates smoothly past pericenter if user runs beyond 4.5 Gyr
  const infallFrac = Math.sin((Math.PI * Math.min(galacticMyr, 9000)) / 9000) * 0.72;
  const shiftKpc = m31Spec.distKpc * infallFrac;

  const galaxyPositions = useMemo(() => {
    const map = new Map<string, [number, number, number]>();
    const toScene = (kpc: [number, number, number]): [number, number, number] => [
      (kpc[0] - baryKpc[0]) / kpcPerUnit,
      (kpc[1] - baryKpc[1]) / kpcPerUnit,
      (kpc[2] - baryKpc[2]) / kpcPerUnit,
    ];

    // MW moves toward M31 by m31MassFrac * shiftKpc; M31 moves toward MW by mwMassFrac * shiftKpc
    const mwKpc: [number, number, number] = [
      m31UnitDir[0] * shiftKpc * m31MassFrac,
      m31UnitDir[1] * shiftKpc * m31MassFrac,
      m31UnitDir[2] * shiftKpc * m31MassFrac,
    ];
    const m31Base = galacticToThree(m31Spec.lDeg, m31Spec.bDeg, m31Spec.distKpc);
    const m31Kpc: [number, number, number] = [
      m31Base[0] - m31UnitDir[0] * shiftKpc * mwMassFrac,
      m31Base[1] - m31UnitDir[1] * shiftKpc * mwMassFrac,
      m31Base[2] - m31UnitDir[2] * shiftKpc * mwMassFrac,
    ];

    map.set("milky-way", toScene(mwKpc));
    map.set("andromeda", toScene(m31Kpc));

    for (const g of LOCAL_GROUP_GALAXIES) {
      if (g.id === "milky-way" || g.id === "andromeda") continue;
      const base = galacticToThree(g.lDeg, g.bDeg, g.distKpc);
      if (g.id === "lmc" || g.id === "smc") {
        // Orbit around moving Milky Way (~1.5 Gyr orbital period)
        const orbAng = -((2 * Math.PI * galacticMyr) / (g.id === "lmc" ? 1500 : 1900));
        const rx = base[0];
        const ry = base[1];
        const rz = base[2];
        const rotX = rx * Math.cos(orbAng) - rz * Math.sin(orbAng);
        const rotZ = rx * Math.sin(orbAng) + rz * Math.cos(orbAng);
        // Magnify close satellite separation slightly (2.4×) so LMC/SMC stay clear of MW's magnified disk
        map.set(g.id, toScene([mwKpc[0] + rotX * 2.4, mwKpc[1] + ry * 2.4, mwKpc[2] + rotZ * 2.4]));
      } else if (g.id === "triangulum" || g.id === "m110") {
        // Orbit around moving Andromeda (M31)
        const rel: [number, number, number] = [
          base[0] - m31Base[0],
          base[1] - m31Base[1],
          base[2] - m31Base[2],
        ];
        const orbAng = -((2 * Math.PI * galacticMyr) / (g.id === "triangulum" ? 3200 : 1200));
        const rotX = rel[0] * Math.cos(orbAng) - rel[2] * Math.sin(orbAng);
        const rotZ = rel[0] * Math.sin(orbAng) + rel[2] * Math.cos(orbAng);
        const pad = g.id === "m110" ? 2.8 : 1.15;
        map.set(
          g.id,
          toScene([m31Kpc[0] + rotX * pad, m31Kpc[1] + rel[1] * pad, m31Kpc[2] + rotZ * pad]),
        );
      } else {
        map.set(g.id, toScene(base));
      }
    }
    return map;
  }, [baryKpc, m31UnitDir, mwMassFrac, m31MassFrac, shiftKpc, m31Spec, galacticMyr]);

  // MW–M31 mutual infall line
  const infallLine = useMemo(() => {
    const pMw = galaxyPositions.get("milky-way") ?? [0, 0, 0];
    const pM31 = galaxyPositions.get("andromeda") ?? [0, 0, 0];
    return new Float32Array([pMw[0], pMw[1], pMw[2], pM31[0], pM31[1], pM31[2]]);
  }, [galaxyPositions]);

  // Exact CMB dipole bulk-flow vector (627 km/s toward l=276°, b=+30° — Shapley / Great Attractor)
  const { cmbLine, cmbLabelPos } = useMemo(() => {
    const [vx, vy, vz] = galacticToThree(LOCAL_GROUP_CMB_DIPOLE.lDeg, LOCAL_GROUP_CMB_DIPOLE.bDeg, 2.35);
    return {
      cmbLine: new Float32Array([0, 0, 0, vx, vy, vz]),
      cmbLabelPos: [vx * 1.06, vy + 0.16, vz * 1.06] as [number, number, number],
    };
  }, []);

  return (
    <group>
      <Starfield />

      {/* Local Group Barycenter marker + 500 kpc / 1 Mpc reference rings */}
      <mesh>
        <octahedronGeometry args={[0.055, 0]} />
        <meshBasicMaterial color={GOLD} wireframe />
      </mesh>
      <SpaceLabel position={[0, -0.22, 0]} color={GOLD}>
        Local Group Barycenter (MW–M31 · 778 kpc sep)
      </SpaceLabel>
      <OrbitRing radius={500 / kpcPerUnit} color="#3a526a" opacity={0.28} />
      <OrbitRing radius={1000 / kpcPerUnit} color={GOLD} opacity={0.3} />
      <SpaceLabel position={[0, 0.08, -(1000 / kpcPerUnit) - 0.16]} color="#9fb6c8">
        1.0 Mpc radius (3.26 million light-years)
      </SpaceLabel>

      {/* Mutual MW–M31 gravitational infall chord (110 km/s radial approach) */}
      <lineSegments>
        <bufferGeometry>
          <bufferAttribute attach="attributes-position" args={[infallLine, 3]} />
        </bufferGeometry>
        <lineBasicMaterial color={GOLD} transparent opacity={0.45} depthWrite={false} />
      </lineSegments>

      {/* Local Group bulk velocity vector relative to CMB (627 km/s toward Shapley / Great Attractor) */}
      <lineSegments>
        <bufferGeometry>
          <bufferAttribute attach="attributes-position" args={[cmbLine, 3]} />
        </bufferGeometry>
        <lineBasicMaterial color={LAVENDER} transparent opacity={0.68} depthWrite={false} />
      </lineSegments>
      <SpaceLabel position={cmbLabelPos} color={LAVENDER}>
        CMB bulk flow · {LOCAL_GROUP_CMB_DIPOLE.speedKmS} km/s → Shapley / Great Attractor (l=276°, b=+30°)
      </SpaceLabel>

      {/* All spinning, 3D-tilted Local Group galaxies */}
      {LOCAL_GROUP_GALAXIES.map((g) => {
        const pos = galaxyPositions.get(g.id) ?? [0, 0, 0];
        // Disk radii magnified proportionally (~4.5× for MW/M31, monotonic by true diameterKpc)
        const visR = Math.max(0.14, Math.pow(g.diameterKpc / 32, 0.62) * 0.54);
        return (
          <SpinningSpiralGalaxy
            key={g.id}
            spec={g}
            position={pos}
            visualRadius={visR}
            galacticMyr={galacticMyr}
          />
        );
      })}
    </group>
  );
}

export function CelestialScene({
  snapshot,
  vantage = "geocentric",
  scaleMode = "schematic",
  galacticMyr = 0,
}: {
  snapshot?: CelestialSnapshot;
  vantage?: CelestialVantage;
  scaleMode?: CelestialScaleMode;
  galacticMyr?: number;
  playing?: boolean;
}) {
  const snap = useMemo(() => snapshot ?? evaluateCelestialSnapshot(new Date(), "tropical"), [snapshot]);

  if (vantage === "heliocentric") {
    return <HeliocentricScene snap={snap} scaleMode={scaleMode} />;
  }
  if (vantage === "galactocentric") {
    return <GalactocentricScene snap={snap} galacticMyr={galacticMyr} />;
  }
  if (vantage === "local-group") {
    return <LocalGroupScene galacticMyr={galacticMyr} />;
  }
  return <GeocentricScene snap={snap} scaleMode={scaleMode} />;
}
