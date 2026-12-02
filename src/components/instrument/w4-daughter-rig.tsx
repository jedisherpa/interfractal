import { useFrame } from "@react-three/fiber";
import { useMemo, useRef } from "react";
import * as THREE from "three";
import { useMathDrive } from "@/lib/instrument/math-drive.ts";
import { evaluateW4State, W4_MAX_TIME } from "@/lib/instrument/w4-quiet-packing.ts";

/**
 * 3D Nested W4 Quiet-Packing Daughter Shell Rig (Module 44 · Theorem 135 · Sub-Seam iii).
 *
 * Renders directly inside the main Interfractal 3D sphere (radius R):
 *   1. Outer Parent Shell Reference (r = R): shows outer variance barely shifting (−0.71%).
 *   2. Half-Radius Daughter Skin (r = R/2): color-coded live by β_surf
 *      - Cool teal (#2dd4bf) while β_surf ≤ 1.0 (quiet skin through peak packing P = 1.05980)
 *      - Warms to amber (#f59e0b) / coral-red (#f87171) once β_surf > 1.0 (post-peak relaxation)
 *   3. Interior Variance Packing Core (inside r = R/2): swells with P(t) (+12.94% interior gain).
 *   4. Quarter-Radius Gen-2 Ghost Core (r = R/4): capped at P₂₁ ≤ 0.5365 (< 1), showing visually
 *      that no run reached second-generation packing.
 */
export function W4DaughterRig({ radius = 1.82 }: { radius?: number }) {
  const w4Visible = useMathDrive((s) => s.w4Visible);
  const w4Grid = useMathDrive((s) => s.w4Grid);
  const w4Time = useMathDrive((s) => s.w4Time);
  const w4Playing = useMathDrive((s) => s.w4Playing);

  const skinMeshRef = useRef<THREE.Mesh>(null);
  const coreMeshRef = useRef<THREE.Mesh>(null);

  const snap = useMemo(() => evaluateW4State(w4Grid, w4Time), [w4Grid, w4Time]);

  useFrame((_, delta) => {
    if (!w4Visible) return;
    const dt = Math.min(delta, 0.05);
    if (w4Playing) {
      const cur = useMathDrive.getState().w4Time;
      // Scrub t: 0 -> 0.360 over ~9 seconds, looping cleanly
      const next = cur + dt * 0.04;
      useMathDrive.setState({ w4Time: next > W4_MAX_TIME ? 0 : next });
    }
    if (skinMeshRef.current) {
      skinMeshRef.current.rotation.y += dt * 0.08;
    }
    if (coreMeshRef.current) {
      coreMeshRef.current.rotation.y -= dt * 0.12;
    }
  });

  if (!w4Visible) return null;

  const rDaughter = radius * 0.5;
  const rGen2 = radius * 0.25;

  // Color-code the half-radius daughter skin strictly by β_surf relative to 1.0
  const isQuiet = snap.daughterBeta <= 1.0;
  const skinColor = isQuiet
    ? snap.quietCrossingActive
      ? "#2dd4bf"
      : "#38bdf8"
    : snap.daughterBeta < 1.2
      ? "#f59e0b"
      : "#f87171";

  // Interior packing glow scales with P(t) crossing 1.0
  const packingRatio = Math.max(0.55, Math.min(1.18, snap.packingP));
  const coreRadius = rDaughter * (0.62 + 0.28 * Math.max(0, packingRatio - 0.85) / 0.22);
  const coreColor = snap.packingP > 1.0 ? "#f2c66d" : "#5eead4";
  const coreOpacity = snap.packingP > 1.0 ? 0.34 : 0.16;

  // Gen-2 ghost core stays visibly small & muted (P₂₁ ≤ 0.5365 < 1)
  const gen2Scale = 0.65 + 0.35 * snap.gen2PackingP21;

  return (
    <group>
      {/* 1. Outer Parent Variance Reference Ring (r = R, barely shifts −0.71%) */}
      <mesh rotation={[Math.PI / 2, 0, 0]} renderOrder={4}>
        <torusGeometry args={[radius * 1.005, 0.012, 12, 96]} />
        <meshBasicMaterial color="#64748b" transparent opacity={0.35} depthWrite={false} />
      </mesh>

      {/* 2. Half-Radius Daughter Surface Skin (r = R/2) — Quiet (teal) vs Loud (amber/red) */}
      <mesh ref={skinMeshRef} renderOrder={9}>
        <icosahedronGeometry args={[rDaughter, 2]} />
        <meshStandardMaterial
          color={skinColor}
          emissive={skinColor}
          emissiveIntensity={snap.quietCrossingActive ? 0.72 : isQuiet ? 0.42 : 0.85}
          transparent
          opacity={isQuiet ? 0.16 : 0.24}
          roughness={0.25}
          metalness={0.2}
          depthWrite={false}
        />
      </mesh>
      <mesh renderOrder={10}>
        <icosahedronGeometry args={[rDaughter * 1.004, 2]} />
        <meshBasicMaterial
          color={skinColor}
          wireframe
          transparent
          opacity={isQuiet ? 0.42 : 0.62}
          depthWrite={false}
        />
      </mesh>

      {/* Daughter Skin Threshold Ring (r = R/2 equatorial boundary) */}
      <mesh rotation={[Math.PI / 2, 0, 0]} renderOrder={11}>
        <torusGeometry args={[rDaughter, 0.022, 16, 96]} />
        <meshStandardMaterial
          color={skinColor}
          emissive={skinColor}
          emissiveIntensity={1.1}
          roughness={0.2}
        />
      </mesh>

      {/* 3. Interior Variance Packing Volume (swells +12.94% as P crosses 1.000 -> 1.05980) */}
      <mesh ref={coreMeshRef} renderOrder={8}>
        <sphereGeometry args={[coreRadius, 32, 24]} />
        <meshStandardMaterial
          color={coreColor}
          emissive={coreColor}
          emissiveIntensity={snap.packingP > 1.0 ? 0.95 : 0.35}
          transparent
          opacity={coreOpacity}
          roughness={0.3}
          depthWrite={false}
        />
      </mesh>

      {/* 4. Quarter-Radius Gen-2 Ghost Core (r = R/4, P₂₁ ≤ 0.5365 < 1 — never crosses 1) */}
      <mesh scale={gen2Scale} renderOrder={12}>
        <octahedronGeometry args={[rGen2, 1]} />
        <meshBasicMaterial
          color="#94a3b8"
          wireframe
          transparent
          opacity={0.32}
          depthWrite={false}
        />
      </mesh>
    </group>
  );
}
