import React, { Component, useEffect, useMemo, useRef, useState } from "react";
import { Canvas, useFrame } from "@react-three/fiber";
import { OrbitControls } from "@react-three/drei";
import * as THREE from "three";

export type HeroRegime = "loose" | "balanced" | "tight";

export interface HollowCenterHero3DProps {
  readonly tension: number; // 0..100
  readonly regime: HeroRegime;
}

// ---------------------------------------------------------------------------
// Parametric Hopf Fibration Curve (S^3 -> R^3 via stereographic projection)
// ---------------------------------------------------------------------------

const HOPF_TARGET_RADIUS = 1.35;
const HOPF_THETAS: readonly number[] = [0.65, 1.15];
const HOPF_AZIMUTH_COUNT = 8;

// Compute exact max radius across the two theta shells so the sculpture scales
// cleanly to ~1.35 world units regardless of polar angle.
const HOPF_MAX_RAW_RADIUS = Math.sqrt(
  (1 + Math.sin(1.15 / 2)) / (1 - Math.sin(1.15 / 2)),
);
const HOPF_SCALE = HOPF_TARGET_RADIUS / HOPF_MAX_RAW_RADIUS;

class HopfFiberCurve extends THREE.Curve<THREE.Vector3> {
  private readonly cosHalfTheta: number;
  private readonly sinHalfTheta: number;
  private readonly phi: number;
  private readonly scale: number;

  constructor(theta: number, phi: number, scale: number) {
    super();
    this.cosHalfTheta = Math.cos(theta / 2);
    this.sinHalfTheta = Math.sin(theta / 2);
    this.phi = phi;
    this.scale = scale;
  }

  override getPoint(t: number, optionalTarget = new THREE.Vector3()): THREE.Vector3 {
    const angle = t * Math.PI * 2;
    const z1Re = this.cosHalfTheta * Math.cos(angle);
    const z1Im = this.cosHalfTheta * Math.sin(angle);
    const z2Re = this.sinHalfTheta * Math.cos(angle + this.phi);
    const z2Im = this.sinHalfTheta * Math.sin(angle + this.phi);

    const denom = 1 - z2Im;
    const inv = this.scale / denom;
    return optionalTarget.set(z1Re * inv, z1Im * inv, z2Re * inv);
  }
}

interface HopfRingSpec {
  readonly id: string;
  readonly curve: HopfFiberCurve;
  readonly tubeRadius: number;
  readonly isGold: boolean;
  readonly wobbleAxis: THREE.Vector3;
  readonly wobblePhase: number;
  readonly wobbleSpeed: number;
}

// ---------------------------------------------------------------------------
// Tetrahedral Partial Chart Specifications (U_1 - U_4)
// ---------------------------------------------------------------------------

interface ChartSpec {
  readonly id: string;
  readonly dir: THREE.Vector3;
  readonly color: string;
  readonly rimQuaternion: THREE.Quaternion;
}

const CHART_RADIUS = 0.76;
const Z_AXIS = new THREE.Vector3(0, 0, 1);

const CHART_SPECS: readonly ChartSpec[] = (
  [
    { id: "U1", raw: [1, 1, 1], color: "#22d3ee" },
    { id: "U2", raw: [1, -1, -1], color: "#f59e0b" },
    { id: "U3", raw: [-1, 1, -1], color: "#38bdf8" },
    { id: "U4", raw: [-1, -1, 1], color: "#34d399" },
  ] as const
).map(({ id, raw, color }) => {
  const dir = new THREE.Vector3(raw[0], raw[1], raw[2]).normalize();
  const rimQuaternion = new THREE.Quaternion().setFromUnitVectors(Z_AXIS, dir);
  return { id, dir, color, rimQuaternion };
});

// Piecewise-linear mapping from tension [0..100] to tetrahedral radial offset:
//   0   -> 1.55 (Too Loose: separated, disconnected)
//   50  -> 0.86 (Hollow Balance: pairwise overlap with crisp empty center)
//   100 -> 0.22 (Too Tight: crashing into and capturing the center)
function tensionToChartOffset(tension: number): number {
  const clamped = Math.max(0, Math.min(100, tension));
  if (clamped <= 50) {
    const t = clamped / 50;
    return THREE.MathUtils.lerp(1.55, 0.86, t);
  }
  const t = (clamped - 50) / 50;
  return THREE.MathUtils.lerp(0.86, 0.22, t);
}

// Deterministic pseudo-random generator for SSR-safe starfield positions
function createSeededRandom(seed: number): () => number {
  let state = seed >>> 0;
  return () => {
    state = (state * 1664525 + 1013904223) >>> 0;
    return state / 0xffffffff;
  };
}

// Shared palette targets (allocated once, never inside useFrame)
const COLOR_GOLD = new THREE.Color("#fbbf24");
const COLOR_CYAN = new THREE.Color("#22d3ee");
const COLOR_TIGHT_CORAL = new THREE.Color("#e17076");
const COLOR_TIGHT_SLATE = new THREE.Color("#64748b");
const COLOR_GOLD_BASE = new THREE.Color("#f59e0b");
const COLOR_CYAN_BASE = new THREE.Color("#06b6d4");

// ---------------------------------------------------------------------------
// Scene Sub-Components
// ---------------------------------------------------------------------------

interface SceneProps {
  readonly tension: number;
  readonly regime: HeroRegime;
}

const PULSE_BEAD_FIBER_INDICES: readonly number[] = [0, 3, 6, 9, 12, 15];

function HopfFibrationTorus({ regime }: { readonly regime: HeroRegime }) {
  const groupRef = useRef<THREE.Group>(null);
  const ringRefs = useRef<(THREE.Mesh | null)[]>([]);
  const beadRefs = useRef<(THREE.Mesh | null)[]>([]);
  const beadGlowRefs = useRef<(THREE.Mesh | null)[]>([]);

  // Smooth animation state persisted across frames without re-renders
  const animRef = useRef({
    spinSpeed: 0.22,
    groupScale: 1,
    beadPhase: 0,
    beadOpacity: 1,
  });
  const tmpPos = useMemo(() => new THREE.Vector3(), []);

  const ringSpecs = useMemo<readonly HopfRingSpec[]>(() => {
    const specs: HopfRingSpec[] = [];
    HOPF_THETAS.forEach((theta, shellIdx) => {
      const phaseOffset = shellIdx === 1 ? Math.PI / HOPF_AZIMUTH_COUNT : 0;
      const tubeRadius = shellIdx === 0 ? 0.019 : 0.0145;
      for (let k = 0; k < HOPF_AZIMUTH_COUNT; k++) {
        const phi = (k / HOPF_AZIMUTH_COUNT) * Math.PI * 2 + phaseOffset;
        const curve = new HopfFiberCurve(theta, phi, HOPF_SCALE);
        const index = shellIdx * HOPF_AZIMUTH_COUNT + k;
        specs.push({
          id: `hopf-${shellIdx}-${k}`,
          curve,
          tubeRadius,
          isGold: index % 2 === 0,
          wobbleAxis: new THREE.Vector3(
            Math.cos(phi * 1.3 + shellIdx),
            Math.sin(phi * 1.7 - shellIdx),
            Math.cos(phi * 0.9 + 0.5),
          ).normalize(),
          wobblePhase: index * 0.87,
          wobbleSpeed: 1.15 + (index % 5) * 0.24,
        });
      }
    });
    return specs;
  }, []);

  const ringResources = useMemo(() => {
    return ringSpecs.map((spec) => {
      const geometry = new THREE.TubeGeometry(
        spec.curve,
        64,
        spec.tubeRadius,
        8,
        true,
      );
      const material = new THREE.MeshStandardMaterial({
        color: spec.isGold ? COLOR_GOLD_BASE.clone() : COLOR_CYAN_BASE.clone(),
        emissive: spec.isGold ? COLOR_GOLD.clone() : COLOR_CYAN.clone(),
        emissiveIntensity: 0.9,
        metalness: 0.65,
        roughness: 0.2,
      });
      return { geometry, material };
    });
  }, [ringSpecs]);

  const beadResources = useMemo(() => {
    const coreGeo = new THREE.SphereGeometry(0.036, 16, 16);
    const haloGeo = new THREE.SphereGeometry(0.072, 16, 16);
    const items = PULSE_BEAD_FIBER_INDICES.map((fiberIdx, i) => {
      const isGold = ringSpecs[fiberIdx]?.isGold ?? i % 2 === 0;
      const tint = isGold ? "#fde68a" : "#67e8f9";
      const emissive = isGold ? "#fbbf24" : "#22d3ee";
      const coreMat = new THREE.MeshStandardMaterial({
        color: tint,
        emissive,
        emissiveIntensity: 2.4,
        roughness: 0.1,
        metalness: 0.2,
        transparent: true,
        opacity: 1,
      });
      const haloMat = new THREE.MeshBasicMaterial({
        color: emissive,
        transparent: true,
        opacity: 0.28,
        depthWrite: false,
        blending: THREE.AdditiveBlending,
      });
      return { fiberIdx, coreMat, haloMat, phaseOffset: i / PULSE_BEAD_FIBER_INDICES.length };
    });
    return { coreGeo, haloGeo, items };
  }, [ringSpecs]);

  useEffect(() => {
    return () => {
      for (const { geometry, material } of ringResources) {
        geometry.dispose();
        material.dispose();
      }
      beadResources.coreGeo.dispose();
      beadResources.haloGeo.dispose();
      for (const item of beadResources.items) {
        item.coreMat.dispose();
        item.haloMat.dispose();
      }
    };
  }, [ringResources, beadResources]);

  useFrame((state, rawDelta) => {
    const delta = Math.min(rawDelta, 0.05);
    const elapsed = state.clock.elapsedTime;
    const anim = animRef.current;

    const targetSpin = regime === "tight" ? 0 : regime === "loose" ? 0.08 : 0.24;
    const targetScale = regime === "tight" ? 0.74 : regime === "loose" ? 1.12 : 1.0;
    const targetEmissive = regime === "tight" ? 0.42 : regime === "loose" ? 0.32 : 0.98;
    const targetBeadOpacity = regime === "balanced" ? 1 : regime === "loose" ? 0.28 : 0;

    const lerpRate = 1 - Math.exp(-delta * 4.5);
    anim.spinSpeed = THREE.MathUtils.lerp(anim.spinSpeed, targetSpin, lerpRate);
    anim.groupScale = THREE.MathUtils.lerp(anim.groupScale, targetScale, lerpRate);
    anim.beadOpacity = THREE.MathUtils.lerp(anim.beadOpacity, targetBeadOpacity, lerpRate);

    if (groupRef.current) {
      groupRef.current.rotation.z += anim.spinSpeed * delta;
      if (regime !== "tight") {
        groupRef.current.rotation.y += anim.spinSpeed * 0.45 * delta;
      }
      groupRef.current.scale.setScalar(anim.groupScale);
    }

    // Update each fiber ring's color, emissive intensity, and loose-regime wobble
    for (let i = 0; i < ringSpecs.length; i++) {
      const spec = ringSpecs[i];
      const mat = ringResources[i].material;
      const mesh = ringRefs.current[i];

      const targetBase =
        regime === "tight"
          ? spec.isGold
            ? COLOR_TIGHT_CORAL
            : COLOR_TIGHT_SLATE
          : spec.isGold
            ? COLOR_GOLD_BASE
            : COLOR_CYAN_BASE;

      const targetEmissiveColor =
        regime === "tight"
          ? spec.isGold
            ? COLOR_TIGHT_CORAL
            : COLOR_TIGHT_SLATE
          : spec.isGold
            ? COLOR_GOLD
            : COLOR_CYAN;

      mat.color.lerp(targetBase, lerpRate);
      mat.emissive.lerp(targetEmissiveColor, lerpRate);
      mat.emissiveIntensity = THREE.MathUtils.lerp(
        mat.emissiveIntensity,
        targetEmissive,
        lerpRate,
      );

      if (mesh) {
        if (regime === "loose") {
          const w = Math.sin(elapsed * spec.wobbleSpeed + spec.wobblePhase) * 0.085;
          const r = Math.cos(elapsed * spec.wobbleSpeed * 0.8 + spec.wobblePhase) * 0.075;
          mesh.position.x = THREE.MathUtils.lerp(
            mesh.position.x,
            spec.wobbleAxis.x * w,
            lerpRate,
          );
          mesh.position.y = THREE.MathUtils.lerp(
            mesh.position.y,
            spec.wobbleAxis.y * w,
            lerpRate,
          );
          mesh.position.z = THREE.MathUtils.lerp(
            mesh.position.z,
            spec.wobbleAxis.z * w,
            lerpRate,
          );
          mesh.rotation.x = THREE.MathUtils.lerp(mesh.rotation.x, r, lerpRate);
          mesh.rotation.y = THREE.MathUtils.lerp(mesh.rotation.y, -r * 0.7, lerpRate);
        } else {
          mesh.position.x = THREE.MathUtils.lerp(mesh.position.x, 0, lerpRate);
          mesh.position.y = THREE.MathUtils.lerp(mesh.position.y, 0, lerpRate);
          mesh.position.z = THREE.MathUtils.lerp(mesh.position.z, 0, lerpRate);
          mesh.rotation.x = THREE.MathUtils.lerp(mesh.rotation.x, 0, lerpRate);
          mesh.rotation.y = THREE.MathUtils.lerp(mesh.rotation.y, 0, lerpRate);
        }
      }
    }

    // Orbit 6 luminous energy pulse beads along selected Hopf fibers
    const beadVelocity = regime === "balanced" ? 0.24 : regime === "loose" ? 0.09 : 0;
    anim.beadPhase = (anim.beadPhase + beadVelocity * delta) % 1;

    for (let i = 0; i < beadResources.items.length; i++) {
      const item = beadResources.items[i];
      const spec = ringSpecs[item.fiberIdx];
      const coreMesh = beadRefs.current[i];
      const glowMesh = beadGlowRefs.current[i];

      const u = (anim.beadPhase + item.phaseOffset) % 1;
      spec.curve.getPoint(u, tmpPos);

      const visible = anim.beadOpacity > 0.015;
      item.coreMat.opacity = anim.beadOpacity;
      item.haloMat.opacity = anim.beadOpacity * 0.3;

      if (coreMesh) {
        coreMesh.visible = visible;
        coreMesh.position.copy(tmpPos);
      }
      if (glowMesh) {
        glowMesh.visible = visible;
        glowMesh.position.copy(tmpPos);
        const pulse = 0.92 + Math.sin(elapsed * 4.2 + i * 1.1) * 0.18;
        glowMesh.scale.setScalar(pulse);
      }
    }
  });

  return (
    <group ref={groupRef} rotation={[0.42, 0.15, 0.18]}>
      {ringSpecs.map((spec, idx) => (
        <mesh
          key={spec.id}
          ref={(el) => {
            ringRefs.current[idx] = el;
          }}
          geometry={ringResources[idx].geometry}
          material={ringResources[idx].material}
        />
      ))}

      {beadResources.items.map((item, idx) => (
        <React.Fragment key={`pulse-bead-${item.fiberIdx}`}>
          <mesh
            ref={(el) => {
              beadRefs.current[idx] = el;
            }}
            geometry={beadResources.coreGeo}
            material={item.coreMat}
          />
          <mesh
            ref={(el) => {
              beadGlowRefs.current[idx] = el;
            }}
            geometry={beadResources.haloGeo}
            material={item.haloMat}
          />
        </React.Fragment>
      ))}
    </group>
  );
}

function TetrahedralChartShells({ tension, regime }: SceneProps) {
  const chartGroupRefs = useRef<(THREE.Group | null)[]>([]);
  const currentOffsetRef = useRef(tensionToChartOffset(tension));

  const resources = useMemo(() => {
    const sphereGeo = new THREE.SphereGeometry(CHART_RADIUS, 32, 32);
    const rimGeo = new THREE.TorusGeometry(CHART_RADIUS + 0.006, 0.011, 12, 64);
    const charts = CHART_SPECS.map((spec) => {
      const glassMat = new THREE.MeshPhysicalMaterial({
        color: spec.color,
        opacity: 0.13,
        roughness: 0.12,
        metalness: 0.1,
        clearcoat: 1,
        clearcoatRoughness: 0.1,
        transparent: true,
        depthWrite: false,
      });
      const rimMat = new THREE.MeshStandardMaterial({
        color: spec.color,
        emissive: spec.color,
        emissiveIntensity: 1.4,
        roughness: 0.2,
        metalness: 0.6,
      });
      return { spec, glassMat, rimMat };
    });
    return { sphereGeo, rimGeo, charts };
  }, []);

  useEffect(() => {
    return () => {
      resources.sphereGeo.dispose();
      resources.rimGeo.dispose();
      for (const chart of resources.charts) {
        chart.glassMat.dispose();
        chart.rimMat.dispose();
      }
    };
  }, [resources]);

  useFrame((state, rawDelta) => {
    const delta = Math.min(rawDelta, 0.05);
    const elapsed = state.clock.elapsedTime;
    const lerpRate = 1 - Math.exp(-delta * 5.2);

    const targetOffset = tensionToChartOffset(tension);
    currentOffsetRef.current = THREE.MathUtils.lerp(
      currentOffsetRef.current,
      targetOffset,
      lerpRate,
    );

    const targetRimEmissive = regime === "tight" ? 0.95 : regime === "loose" ? 1.05 : 1.45;
    const targetGlassOpacity = regime === "tight" ? 0.16 : 0.13;

    for (let i = 0; i < resources.charts.length; i++) {
      const { spec, glassMat, rimMat } = resources.charts[i];
      const grp = chartGroupRefs.current[i];

      rimMat.emissiveIntensity = THREE.MathUtils.lerp(
        rimMat.emissiveIntensity,
        targetRimEmissive,
        lerpRate,
      );
      glassMat.opacity = THREE.MathUtils.lerp(
        glassMat.opacity,
        targetGlassOpacity,
        lerpRate,
      );

      if (grp) {
        const drift =
          regime === "loose" ? Math.sin(elapsed * 1.4 + i * 1.7) * 0.045 : 0;
        const dist = currentOffsetRef.current + drift;
        grp.position.set(
          spec.dir.x * dist,
          spec.dir.y * dist,
          spec.dir.z * dist,
        );
      }
    }
  });

  return (
    <group>
      {resources.charts.map(({ spec, glassMat, rimMat }, idx) => (
        <group
          key={spec.id}
          ref={(el) => {
            chartGroupRefs.current[idx] = el;
          }}
          position={[
            spec.dir.x * tensionToChartOffset(tension),
            spec.dir.y * tensionToChartOffset(tension),
            spec.dir.z * tensionToChartOffset(tension),
          ]}
        >
          <mesh geometry={resources.sphereGeo} material={glassMat} />
          <mesh
            geometry={resources.rimGeo}
            material={rimMat}
            quaternion={spec.rimQuaternion}
          />
        </group>
      ))}
    </group>
  );
}

function CenterCoreAndCage({ tension, regime }: SceneProps) {
  const cageRef = useRef<THREE.Mesh>(null);
  const voidGroupRef = useRef<THREE.Group>(null);
  const haloRef = useRef<THREE.Mesh>(null);
  const singularityGroupRef = useRef<THREE.Group>(null);
  const singularityGlowRef = useRef<THREE.Mesh>(null);

  const animRef = useRef({
    cageSpeed: -0.09,
    singularityScale: regime === "tight" ? 1 : 0.001,
    voidScale: regime === "tight" ? 0.001 : 1,
  });

  const resources = useMemo(() => {
    const cageGeo = new THREE.IcosahedronGeometry(2.25, 1);
    const cageMat = new THREE.MeshBasicMaterial({
      color: "#38bdf8",
      wireframe: true,
      transparent: true,
      opacity: 0.14,
      depthWrite: false,
    });

    const obsidianGeo = new THREE.SphereGeometry(0.19, 32, 32);
    const obsidianMat = new THREE.MeshStandardMaterial({
      color: "#050914",
      emissive: "#0f172a",
      emissiveIntensity: 0.25,
      metalness: 0.92,
      roughness: 0.16,
    });

    const haloGeo = new THREE.TorusGeometry(0.285, 0.009, 12, 64);
    const haloMat = new THREE.MeshStandardMaterial({
      color: "#fde68a",
      emissive: "#fbbf24",
      emissiveIntensity: 1.85,
      metalness: 0.7,
      roughness: 0.15,
    });

    const singCoreGeo = new THREE.SphereGeometry(0.36, 32, 32);
    const singCoreMat = new THREE.MeshStandardMaterial({
      color: "#fb7185",
      emissive: "#f43f5e",
      emissiveIntensity: 2.25,
      metalness: 0.35,
      roughness: 0.18,
    });

    const singGlowGeo = new THREE.SphereGeometry(0.52, 24, 24);
    const singGlowMat = new THREE.MeshBasicMaterial({
      color: "#fb7185",
      transparent: true,
      opacity: 0.26,
      depthWrite: false,
      blending: THREE.AdditiveBlending,
    });

    const singRingGeo = new THREE.TorusGeometry(0.45, 0.011, 12, 48);
    const singRingMat = new THREE.MeshStandardMaterial({
      color: "#fda4af",
      emissive: "#f43f5e",
      emissiveIntensity: 2.0,
      roughness: 0.2,
      metalness: 0.5,
    });

    return {
      cageGeo,
      cageMat,
      obsidianGeo,
      obsidianMat,
      haloGeo,
      haloMat,
      singCoreGeo,
      singCoreMat,
      singGlowGeo,
      singGlowMat,
      singRingGeo,
      singRingMat,
    };
  }, []);

  useEffect(() => {
    return () => {
      resources.cageGeo.dispose();
      resources.cageMat.dispose();
      resources.obsidianGeo.dispose();
      resources.obsidianMat.dispose();
      resources.haloGeo.dispose();
      resources.haloMat.dispose();
      resources.singCoreGeo.dispose();
      resources.singCoreMat.dispose();
      resources.singGlowGeo.dispose();
      resources.singGlowMat.dispose();
      resources.singRingGeo.dispose();
      resources.singRingMat.dispose();
    };
  }, [resources]);

  useFrame((state, rawDelta) => {
    const delta = Math.min(rawDelta, 0.05);
    const elapsed = state.clock.elapsedTime;
    const lerpRate = 1 - Math.exp(-delta * 5.0);
    const anim = animRef.current;

    // Outer geodesic cage counter-rotation (freezes when tight)
    const targetCageSpeed = regime === "tight" ? 0 : regime === "loose" ? -0.05 : -0.11;
    anim.cageSpeed = THREE.MathUtils.lerp(anim.cageSpeed, targetCageSpeed, lerpRate);
    if (cageRef.current) {
      cageRef.current.rotation.y += anim.cageSpeed * delta;
      cageRef.current.rotation.x += anim.cageSpeed * 0.35 * delta;
    }

    // Hollow obsidian void & golden halo vs captured crimson singularity
    const isTight = regime === "tight";
    const tightFactor = isTight
      ? Math.max(0.75, (tension - 65) / 35)
      : 0;
    const targetSingScale = isTight ? 0.85 + 0.25 * Math.min(1, tightFactor) : 0.001;
    const targetVoidScale = isTight ? 0.001 : regime === "loose" ? 0.86 : 1.0;

    anim.singularityScale = THREE.MathUtils.lerp(
      anim.singularityScale,
      targetSingScale,
      lerpRate,
    );
    anim.voidScale = THREE.MathUtils.lerp(anim.voidScale, targetVoidScale, lerpRate);

    if (voidGroupRef.current) {
      voidGroupRef.current.visible = anim.voidScale > 0.02;
      voidGroupRef.current.scale.setScalar(anim.voidScale);
    }

    if (haloRef.current) {
      haloRef.current.rotation.x = Math.PI * 0.36 + Math.sin(elapsed * 0.7) * 0.12;
      haloRef.current.rotation.y = elapsed * 0.45;
      resources.haloMat.emissiveIntensity =
        regime === "balanced"
          ? 1.85 + Math.sin(elapsed * 2.2) * 0.25
          : 0.95;
    }

    if (singularityGroupRef.current) {
      const visible = anim.singularityScale > 0.02;
      singularityGroupRef.current.visible = visible;
      const pulse = 1 + Math.sin(elapsed * 5.2) * 0.08;
      singularityGroupRef.current.scale.setScalar(anim.singularityScale * pulse);
      singularityGroupRef.current.rotation.y = elapsed * 0.6;
      singularityGroupRef.current.rotation.z = elapsed * 0.35;
    }

    if (singularityGlowRef.current) {
      const glowPulse = 1 + Math.sin(elapsed * 5.2 + 0.8) * 0.14;
      singularityGlowRef.current.scale.setScalar(glowPulse);
      resources.singGlowMat.opacity = 0.22 + Math.sin(elapsed * 5.2) * 0.08;
    }
  });

  return (
    <group>
      {/* Outer Crystal Geodesic Cage */}
      <mesh
        ref={cageRef}
        geometry={resources.cageGeo}
        material={resources.cageMat}
      />

      {/* Hollow Center Void (balanced / loose) */}
      <group ref={voidGroupRef}>
        <mesh
          geometry={resources.obsidianGeo}
          material={resources.obsidianMat}
        />
        <mesh
          ref={haloRef}
          geometry={resources.haloGeo}
          material={resources.haloMat}
        />
      </group>

      {/* Captured Crimson Singularity Core (tight) */}
      <group ref={singularityGroupRef} visible={false}>
        <mesh
          geometry={resources.singCoreGeo}
          material={resources.singCoreMat}
        />
        <mesh
          ref={singularityGlowRef}
          geometry={resources.singGlowGeo}
          material={resources.singGlowMat}
        />
        <mesh
          geometry={resources.singRingGeo}
          material={resources.singRingMat}
          rotation={[Math.PI / 3, 0.2, 0]}
        />
      </group>
    </group>
  );
}

const STAR_COUNT = 180;

function AmbientStarfield({ regime }: { readonly regime: HeroRegime }) {
  const pointsRef = useRef<THREE.Points>(null);

  const { geometry, material } = useMemo(() => {
    const rand = createSeededRandom(42197);
    const positions = new Float32Array(STAR_COUNT * 3);
    const colors = new Float32Array(STAR_COUNT * 3);

    const palette = [
      new THREE.Color("#bae6fd"),
      new THREE.Color("#fde68a"),
      new THREE.Color("#a7f3d0"),
      new THREE.Color("#e2e8f0"),
    ];

    for (let i = 0; i < STAR_COUNT; i++) {
      // Uniform spherical shell between radius 3.4 and 7.6
      const u = rand();
      const v = rand();
      const theta = u * Math.PI * 2;
      const phi = Math.acos(2 * v - 1);
      const r = 3.4 + rand() * 4.2;

      positions[i * 3] = r * Math.sin(phi) * Math.cos(theta);
      positions[i * 3 + 1] = r * Math.sin(phi) * Math.sin(theta);
      positions[i * 3 + 2] = r * Math.cos(phi);

      const c = palette[i % palette.length];
      colors[i * 3] = c.r;
      colors[i * 3 + 1] = c.g;
      colors[i * 3 + 2] = c.b;
    }

    const geo = new THREE.BufferGeometry();
    geo.setAttribute("position", new THREE.BufferAttribute(positions, 3));
    geo.setAttribute("color", new THREE.BufferAttribute(colors, 3));

    const mat = new THREE.PointsMaterial({
      size: 0.032,
      vertexColors: true,
      transparent: true,
      opacity: 0.55,
      sizeAttenuation: true,
      depthWrite: false,
      blending: THREE.AdditiveBlending,
    });

    return { geometry: geo, material: mat };
  }, []);

  useEffect(() => {
    return () => {
      geometry.dispose();
      material.dispose();
    };
  }, [geometry, material]);

  useFrame((_, rawDelta) => {
    const delta = Math.min(rawDelta, 0.05);
    if (!pointsRef.current) return;
    const driftSpeed = regime === "tight" ? 0.008 : 0.025;
    pointsRef.current.rotation.y += driftSpeed * delta;
    pointsRef.current.rotation.x += driftSpeed * 0.35 * delta;
  });

  return <points ref={pointsRef} geometry={geometry} material={material} />;
}

function HollowCenterScene({ tension, regime }: SceneProps) {
  const autoRotateSpeed =
    regime === "tight" ? 0 : regime === "loose" ? 0.35 : 0.75;

  return (
    <>
      {/* 3-Point Studio Lighting */}
      <ambientLight intensity={0.35} />
      <directionalLight
        position={[4.6, 5.2, 4.2]}
        intensity={1.9}
        color="#38bdf8"
      />
      <pointLight
        position={[-4.2, 2.6, -3.6]}
        intensity={16}
        distance={18}
        decay={1.6}
        color="#f59e0b"
      />
      <pointLight
        position={[0.4, -4.0, 2.4]}
        intensity={9}
        distance={15}
        decay={1.6}
        color="#34d399"
      />

      <AmbientStarfield regime={regime} />
      <CenterCoreAndCage tension={tension} regime={regime} />
      <HopfFibrationTorus regime={regime} />
      <TetrahedralChartShells tension={tension} regime={regime} />

      <OrbitControls
        enablePan={false}
        enableZoom={false}
        enableDamping
        dampingFactor={0.06}
        autoRotate
        autoRotateSpeed={autoRotateSpeed}
      />
    </>
  );
}

// ---------------------------------------------------------------------------
// Resilient WebGL Error Boundary & Fallback
// ---------------------------------------------------------------------------

interface ErrorBoundaryProps {
  readonly regime: HeroRegime;
  readonly children: React.ReactNode;
}

interface ErrorBoundaryState {
  readonly hasError: boolean;
}

function SculptureFallback({ regime }: { readonly regime: HeroRegime }) {
  const accent =
    regime === "tight"
      ? "from-rose-500/20 via-slate-900/80 to-slate-950"
      : regime === "loose"
        ? "from-amber-500/15 via-slate-900/80 to-slate-950"
        : "from-cyan-500/20 via-slate-900/80 to-slate-950";

  return (
    <div
      className={`flex h-full w-full items-center justify-center rounded-2xl border border-white/10 bg-gradient-to-br ${accent} p-6 text-center`}
      role="img"
      aria-label="Hollow Center Hopf Sculpture preview"
    >
      <div className="flex flex-col items-center gap-3">
        <div className="relative flex h-24 w-24 items-center justify-center rounded-full border border-cyan-400/40 bg-slate-950/70 shadow-[0_0_40px_rgba(34,211,238,0.18)]">
          <div className="h-14 w-14 rounded-full border border-amber-400/60" />
          <span className="absolute text-sm font-medium tracking-widest text-amber-300/90">
            ∅
          </span>
        </div>
        <p className="text-xs tracking-wide text-slate-300/80">
          Interactive 3D view unavailable on this device
        </p>
      </div>
    </div>
  );
}

class WebGLErrorBoundary extends Component<ErrorBoundaryProps, ErrorBoundaryState> {
  override state: ErrorBoundaryState = { hasError: false };

  static getDerivedStateFromError(): ErrorBoundaryState {
    return { hasError: true };
  }

  override render() {
    if (this.state.hasError) {
      return <SculptureFallback regime={this.props.regime} />;
    }
    return this.props.children;
  }
}

// ---------------------------------------------------------------------------
// Public Component
// ---------------------------------------------------------------------------

export function HollowCenterHero3D({
  tension,
  regime,
}: HollowCenterHero3DProps) {
  const [mounted, setMounted] = useState(false);

  useEffect(() => {
    setMounted(true);
  }, []);

  if (!mounted) {
    return (
      <div
        className="h-full w-full rounded-2xl bg-transparent"
        aria-hidden="true"
      />
    );
  }

  return (
    <WebGLErrorBoundary regime={regime}>
      <div className="relative h-full w-full select-none">
        <Canvas
          dpr={[1, 2]}
          camera={{ position: [0, 0.35, 5.1], fov: 38 }}
          gl={{
            antialias: true,
            alpha: true,
            powerPreference: "high-performance",
            toneMapping: THREE.ACESFilmicToneMapping,
            toneMappingExposure: 1.18,
          }}
        >
          <HollowCenterScene tension={tension} regime={regime} />
        </Canvas>
      </div>
    </WebGLErrorBoundary>
  );
}

export default HollowCenterHero3D;
