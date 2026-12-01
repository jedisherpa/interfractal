import { useEffect, useMemo } from "react";
import * as THREE from "three";
import { useMathDrive } from "@/lib/instrument/math-drive.ts";
import {
  PAIRWISE_MEETS,
  TETRA_CHARTS,
  TRIPLE_MEETS,
  evaluateMeetLattice,
  type Vec3,
} from "@/lib/instrument/meet-lattice.ts";

/** Map mathematical (x, y, z) to Three.js Y-up (x, z, y) matching cdiss-hopf-model.ts. */
function toSceneVec(p: Vec3, scale: number): THREE.Vector3 {
  return new THREE.Vector3(p[0] * scale, p[2] * scale, p[1] * scale);
}

/**
 * 3D 4-Section Tetrahedral Meet-Lattice (L, ∧) mounted around the Hopf sphere.
 *
 * - 4 chart poles c₁..c₄ (open hemispheres U_i = { n · c_i > 0 })
 * - 6 pairwise meet edges U_ij = U_i ∧ U_j
 * - 4 triple meet triangular faces U_ijk = U_i ∧ U_j ∧ U_k
 * - Hollow interior ⊥ = U₁ ∧ U₂ ∧ U₃ ∧ U₄ = ∅ (which visibly collapses into a
 *   flat solid tetrahedron when "Too Tight / Global Section Forced" is selected).
 */
export function MeetLatticeRig({ radius = 1.82 }: { radius?: number }) {
  const latticeVisible = useMathDrive((s) => s.latticeVisible);
  const latticeRegime = useMathDrive((s) => s.latticeRegime);
  const latticeCoherenceRatio = useMathDrive((s) => s.latticeCoherenceRatio);
  const theta = useMathDrive((s) => s.theta);
  const phi = useMathDrive((s) => s.phi);

  const evalState = useMemo(
    () => evaluateMeetLattice(theta, phi, latticeRegime, latticeCoherenceRatio),
    [theta, phi, latticeRegime, latticeCoherenceRatio],
  );

  const outerR = radius * 1.18;

  const poleVecs = useMemo(
    () => TETRA_CHARTS.map((ch) => toSceneVec(ch.pole, outerR)),
    [outerR],
  );

  // 6 pairwise meet edge geometries (great-circle arcs or taut tetrahedral chords)
  const edgeGeos = useMemo(() => {
    return PAIRWISE_MEETS.map((spec) => {
      const a = poleVecs[spec.i]!;
      const b = poleVecs[spec.j]!;
      const pts: THREE.Vector3[] = [];
      const steps = 18;
      for (let s = 0; s <= steps; s++) {
        const t = s / steps;
        const v = new THREE.Vector3().lerpVectors(a, b, t);
        // Slightly arched onto the outer shell so it frames the Hopf sphere cleanly
        v.normalize().multiplyScalar(outerR * (0.94 + 0.06 * Math.sin(Math.PI * t)));
        pts.push(v);
      }
      return new THREE.BufferGeometry().setFromPoints(pts);
    });
  }, [poleVecs, outerR]);

  // 4 triple-meet face geometries (U_ijk)
  const faceGeos = useMemo(() => {
    return TRIPLE_MEETS.map((spec) => {
      const g = new THREE.BufferGeometry();
      const a = poleVecs[spec.i]!;
      const b = poleVecs[spec.j]!;
      const c = poleVecs[spec.k]!;
      const positions = new Float32Array([
        a.x, a.y, a.z,
        b.x, b.y, b.z,
        c.x, c.y, c.z,
      ]);
      g.setAttribute("position", new THREE.BufferAttribute(positions, 3));
      g.computeVertexNormals();
      return g;
    });
  }, [poleVecs]);

  useEffect(() => {
    return () => {
      for (const g of edgeGeos) g.dispose();
      for (const g of faceGeos) g.dispose();
    };
  }, [edgeGeos, faceGeos]);

  if (!latticeVisible) return null;

  const isLoose = evalState.regime === "too-loose";
  const isTight = evalState.regime === "too-tight";

  return (
    <group name="meet-lattice-4-section">
      {/* 4 Tetrahedral Chart Poles U₁..U₄ */}
      {TETRA_CHARTS.map((ch, idx) => {
        const active = evalState.activeCharts[idx] ?? false;
        const pos = poleVecs[idx]!;
        const color = isTight ? "#94a3b8" : isLoose && active ? "#f87171" : ch.color;
        return (
          <group key={ch.id} position={pos}>
            <mesh>
              <octahedronGeometry args={[active ? 0.09 : 0.055, 0]} />
              <meshStandardMaterial
                color={color}
                emissive={color}
                emissiveIntensity={active ? 1.15 : 0.2}
                roughness={0.25}
                metalness={0.4}
                transparent
                opacity={active ? 0.96 : 0.35}
              />
            </mesh>
            {active && (
              <mesh>
                <sphereGeometry args={[0.145, 16, 16]} />
                <meshBasicMaterial
                  color={color}
                  transparent
                  opacity={isTight ? 0.12 : 0.22}
                  depthWrite={false}
                />
              </mesh>
            )}
          </group>
        );
      })}

      {/* 6 Pairwise Meet Edges U_ij */}
      {evalState.pairwiseMeets.map((pm, idx) => {
        const color = isTight
          ? "#64748b"
          : isLoose && pm.active
            ? "#f87171"
            : pm.active
              ? "#5eead4"
              : "#334155";
        return (
          <line key={pm.id}>
            <primitive object={edgeGeos[idx]!} attach="geometry" />
            <lineBasicMaterial
              color={color}
              transparent
              opacity={pm.active ? (isTight ? 0.45 : 0.85) : 0.18}
              depthWrite={false}
            />
          </line>
        );
      })}

      {/* 4 Triple Meet Faces U_ijk */}
      {evalState.tripleMeets.map((tm, idx) => {
        if (!tm.active && !isTight) return null;
        const color = isTight
          ? "#475569"
          : isLoose
            ? "#ef4444"
            : "#f59e0b";
        return (
          <mesh key={tm.id} geometry={faceGeos[idx]!}>
            <meshBasicMaterial
              color={color}
              transparent
              opacity={isTight ? 0.24 : isLoose ? 0.22 : 0.13}
              side={THREE.DoubleSide}
              depthWrite={false}
            />
          </mesh>
        );
      })}

      {/* Hollow center indicator: empty in genuine mode, filled solid sphere when global section is forced */}
      {isTight && (
        <mesh>
          <sphereGeometry args={[radius * 0.24, 20, 20]} />
          <meshStandardMaterial
            color="#64748b"
            emissive="#475569"
            emissiveIntensity={0.35}
            transparent
            opacity={0.55}
            roughness={0.7}
          />
        </mesh>
      )}
    </group>
  );
}
