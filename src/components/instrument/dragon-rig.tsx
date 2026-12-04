import { useFrame } from "@react-three/fiber";
import { useEffect, useLayoutEffect, useMemo, useRef } from "react";
import * as THREE from "three";
import {
  evaluateCdissHopfState,
  SKILL_VERTICES,
} from "@/lib/instrument/cdiss-hopf-model.ts";
import {
  CONSTITUTION_SEQUENCE_DURATION_SEC,
  evaluateConstitutionSequence,
} from "@/lib/instrument/constitution-sequence.ts";
import {
  DRAGON_SEQUENCE_DURATION_SEC,
  evaluateDragonSequence,
} from "@/lib/instrument/dragon-sequence.ts";
import {
  PENTARCHY_SEQUENCE_DURATION_SEC,
  evaluatePentarchySequence,
} from "@/lib/instrument/pentarchy-sequence.ts";
import {
  GRAVITY_SEQUENCE_DURATION_SEC,
  evaluateGravitySequence,
} from "@/lib/instrument/gravity-sequence.ts";
import {
  DOCUMENTARY_SEQUENCE_DURATION_SEC,
  evaluateDocumentarySequence,
} from "@/lib/instrument/documentary-sequence.ts";
import { useMathDrive } from "@/lib/instrument/math-drive.ts";
import { orbit } from "@/lib/instrument/orbit.ts";
import { fibreSafe, state, stereographic } from "@/workshop/hopf.ts";

/**
 * Procedural, 100% algorithmically-driven 3D Hopf Dragon anchored directly to the live
 * CDISS × Icosahedral × Hopf state (θ, φ, γ, β, τ) — plus the deterministic 11:11 (671s)
 * sequence clock driver.
 */
export function DragonRig({ radius = 1.82 }: { radius?: number }) {
  const dragonVisible = useMathDrive((s) => s.dragonVisible);
  const sequencePlaying = useMathDrive((s) => s.sequencePlaying);
  const theta = useMathDrive((s) => s.theta);
  const phi = useMathDrive((s) => s.phi);
  const gamma = useMathDrive((s) => s.gamma);
  const chordThreshold = useMathDrive((s) => s.chordThreshold);
  const gripBeta = useMathDrive((s) => s.gripBeta);
  const pathIndices = useMathDrive((s) => s.pathIndices);

  const headRef = useRef<THREE.Group>(null);

  const snap = useMemo(
    () => evaluateCdissHopfState(theta, phi, gamma, chordThreshold, gripBeta, pathIndices),
    [theta, phi, gamma, chordThreshold, gripBeta, pathIndices],
  );

  // 1. Serpentine obsidian body + molten-gold dorsal crest along the exact S¹ Hopf fiber
  const { bodyGeo, dorsalGeo, seamRidgeGeo, tailGeo } = useMemo(() => {
    const raw = fibreSafe(theta, phi, 128);
    let body: THREE.BufferGeometry | null = null;
    let dorsal: THREE.BufferGeometry | null = null;
    if (raw && raw.length >= 16) {
      const clamped = raw.filter((p) => Math.hypot(p[0], p[1], p[2]) < 5.2);
      if (clamped.length >= 16) {
        const closed = clamped.length === raw.length;
        const pts = clamped.map((p) => new THREE.Vector3(p[0], p[1], p[2]));
        const curve = new THREE.CatmullRomCurve3(pts, closed);
        body = new THREE.TubeGeometry(curve, 112, 0.062, 12, closed);

        // Offset dorsal spine slightly outward from origin along the fiber
        const dorsalPts = pts.map((p) => {
          const dir = p.clone().normalize();
          return p.clone().addScaledVector(dir, 0.065);
        });
        const dorsalCurve = new THREE.CatmullRomCurve3(dorsalPts, closed);
        dorsal = new THREE.TubeGeometry(dorsalCurve, 112, 0.02, 8, closed);
      }
    }

    // Coral-crimson ridge along the exact e^{iφ} dual-chart transition seam
    const normPhi = ((phi % (2 * Math.PI)) + 2 * Math.PI) % (2 * Math.PI);
    let seamRidge: THREE.BufferGeometry | null = null;
    if (normPhi > 0.08) {
      const sPts: THREE.Vector3[] = [];
      const segs = Math.max(10, Math.round((normPhi / (2 * Math.PI)) * 56));
      for (let i = 0; i <= segs; i += 1) {
        const g = (normPhi * i) / segs;
        try {
          const p = stereographic(state(theta, phi, g));
          if (Math.hypot(p[0], p[1], p[2]) < 5.2) {
            const v = new THREE.Vector3(p[0], p[1], p[2]);
            sPts.push(v.clone().addScaledVector(v.clone().normalize(), 0.072));
          }
        } catch {
          /* pole excluded */
        }
      }
      if (sPts.length >= 4) {
        seamRidge = new THREE.TubeGeometry(
          new THREE.CatmullRomCurve3(sPts, false),
          Math.min(56, sPts.length * 2),
          0.026,
          8,
          false,
        );
      }
    }

    // Violet-amethyst antipodal shadow tail curving from origin toward −n
    const [bx, by, bz] = snap.basePoint;
    const anti = new THREE.Vector3(-bx, -by, -bz).normalize();
    const perp = new THREE.Vector3(-anti.z, 0.35, anti.x).normalize();
    const t0 = new THREE.Vector3(0, 0, 0);
    const t1 = anti.clone().multiplyScalar(radius * 0.55).addScaledVector(perp, 0.34);
    const t2 = anti.clone().multiplyScalar(radius * 1.02).addScaledVector(perp, -0.22);
    const t3 = anti.clone().multiplyScalar(radius * 1.32).addScaledVector(perp, 0.14);
    const tail = new THREE.TubeGeometry(
      new THREE.CatmullRomCurve3([t0, t1, t2, t3], false),
      44,
      0.036,
      10,
      false,
    );

    return { bodyGeo: body, dorsalGeo: dorsal, seamRidgeGeo: seamRidge, tailGeo: tail };
  }, [phi, radius, snap.basePoint, theta]);

  // 2. Translucent faceted emerald-glass icosahedral wings built directly from snap.activeFaces
  const wingGeo = useMemo(() => {
    const positions: number[] = [];
    const lift = radius * 1.045;
    for (const [i, j, k] of snap.activeFaces) {
      const a = SKILL_VERTICES[i]!.position;
      const b = SKILL_VERTICES[j]!.position;
      const c = SKILL_VERTICES[k]!.position;
      positions.push(
        a[0] * lift, a[1] * lift, a[2] * lift,
        b[0] * lift, b[1] * lift, b[2] * lift,
        c[0] * lift, c[1] * lift, c[2] * lift,
      );
    }
    const geo = new THREE.BufferGeometry();
    geo.setAttribute("position", new THREE.Float32BufferAttribute(positions, 3));
    geo.computeVertexNormals();
    return geo;
  }, [radius, snap.activeFaces]);

  useEffect(() => {
    return () => {
      bodyGeo?.dispose();
      dorsalGeo?.dispose();
      seamRidgeGeo?.dispose();
      tailGeo.dispose();
    };
  }, [bodyGeo, dorsalGeo, seamRidgeGeo, tailGeo]);

  useEffect(() => () => wingGeo.dispose(), [wingGeo]);

  // 3. Orient crystalline dragon head at exact basePoint n ∈ S² facing outward/tangent
  const upVec = useMemo(() => new THREE.Vector3(0, 1, 0), []);
  const dirVec = useMemo(() => new THREE.Vector3(), []);
  const quat = useMemo(() => new THREE.Quaternion(), []);
  useLayoutEffect(() => {
    if (!headRef.current) return;
    const [bx, by, bz] = snap.basePoint;
    headRef.current.position.set(bx * radius * 1.03, by * radius * 1.03, bz * radius * 1.03);
    dirVec.set(bx, by, bz).normalize();
    quat.setFromUnitVectors(upVec, dirVec);
    headRef.current.quaternion.copy(quat);
  }, [dirVec, quat, radius, snap.basePoint, upVec]);

  // 4. Deterministic 60fps live sequence clock (Constitution × Math | Pentarchy 6D | 11:11 Dragon)
  //    Supports interactive grab-and-snap-back: dragging/scrolling yields camera & pauses clock;
  //    releasing springs the camera smoothly back onto the story line.
  useFrame((_, delta) => {
    if (!sequencePlaying) return;
    const st = useMathDrive.getState();
    const dt = Math.min(delta, 0.05);
    const userGrabbing = orbit.isUserActive();
    if (st.userGrabbingCamera !== userGrabbing) {
      useMathDrive.setState({ userGrabbingCamera: userGrabbing });
    }
    if (userGrabbing) {
      // Yield completely to the user while they drag, zoom, or orbit
      return;
    }

    const spring = 1 - Math.exp(-dt * 4.5);
    const springAngle = (cur: number, target: number) => {
      const TAU = Math.PI * 2;
      let diff = ((target - cur + Math.PI) % TAU) - Math.PI;
      if (diff < -Math.PI) diff += TAU;
      return cur + diff * spring;
    };

    if (st.sequenceMode === "constitution") {
      const nextT = Math.min(CONSTITUTION_SEQUENCE_DURATION_SEC, st.sequenceTimeSec + dt);
      const frame = evaluateConstitutionSequence(nextT);
      useMathDrive.setState({
        sequenceTimeSec: nextT,
        theta: frame.theta,
        phi: frame.phi,
        gamma: frame.gamma,
        gripBeta: frame.gripBeta,
        chordThreshold: frame.chordThreshold,
        latticeRegime: frame.latticeRegime,
        latticeCoherenceRatio: frame.latticeCoherenceRatio,
        sequencePlaying: nextT < CONSTITUTION_SEQUENCE_DURATION_SEC,
      });
    } else if (st.sequenceMode === "pentarchy") {
      const nextT = Math.min(PENTARCHY_SEQUENCE_DURATION_SEC, st.sequenceTimeSec + dt);
      const frame = evaluatePentarchySequence(nextT);
      useMathDrive.setState({
        sequenceTimeSec: nextT,
        theta: frame.theta,
        phi: frame.phi,
        gamma: frame.gamma,
        gripBeta: frame.gripBeta,
        chordThreshold: frame.chordThreshold,
        latticeRegime: frame.latticeRegime,
        latticeCoherenceRatio: frame.latticeCoherenceRatio,
        sequencePlaying: nextT < PENTARCHY_SEQUENCE_DURATION_SEC,
      });
      orbit.yaw = springAngle(orbit.yaw, frame.cameraYaw);
      orbit.pitch += (Math.max(-0.85, Math.min(1.2, frame.cameraPitch)) - orbit.pitch) * spring;
      orbit.radius += (frame.cameraRadius - orbit.radius) * spring;
    } else if (st.sequenceMode === "gravity") {
      const nextT = Math.min(GRAVITY_SEQUENCE_DURATION_SEC, st.sequenceTimeSec + dt);
      const frame = evaluateGravitySequence(nextT, st.witnessCutoff);
      useMathDrive.setState({
        sequenceTimeSec: nextT,
        theta: frame.theta,
        phi: frame.phi,
        gamma: frame.gamma,
        gripBeta: frame.gripBeta,
        chordThreshold: frame.chordThreshold,
        latticeRegime: frame.latticeRegime,
        latticeCoherenceRatio: frame.latticeCoherenceRatio,
        witnessVisible: frame.showWitnessRig,
        witnessTime: frame.witnessTime,
        sequencePlaying: nextT < GRAVITY_SEQUENCE_DURATION_SEC,
      });
      orbit.yaw = springAngle(orbit.yaw, frame.cameraYaw);
      orbit.pitch += (Math.max(-0.85, Math.min(1.2, frame.cameraPitch)) - orbit.pitch) * spring;
      orbit.radius += (frame.cameraRadius - orbit.radius) * spring;
    } else if (st.sequenceMode === "documentary") {
      const nextT = Math.min(DOCUMENTARY_SEQUENCE_DURATION_SEC, st.sequenceTimeSec + dt);
      const frame = evaluateDocumentarySequence(nextT, st.witnessCutoff);
      useMathDrive.setState({
        sequenceTimeSec: nextT,
        theta: frame.theta,
        phi: frame.phi,
        gamma: frame.gamma,
        gripBeta: frame.gripBeta,
        chordThreshold: frame.chordThreshold,
        dragonVisible: frame.dragonVisible,
        latticeVisible: frame.latticeVisible,
        latticeRegime: frame.latticeRegime,
        latticeCoherenceRatio: frame.latticeCoherenceRatio,
        w4Visible: frame.w4Visible,
        w4Grid: "128-ns",
        w4Time: frame.w4Time,
        witnessVisible: frame.witnessVisible,
        witnessTime: frame.witnessTime,
        sequencePlaying: nextT < DOCUMENTARY_SEQUENCE_DURATION_SEC,
      });
      orbit.yaw = springAngle(orbit.yaw, frame.cameraYaw);
      orbit.pitch += (Math.max(-0.85, Math.min(1.2, frame.cameraPitch)) - orbit.pitch) * spring;
      orbit.radius += (frame.cameraRadius - orbit.radius) * spring;
    } else {
      const nextT = Math.min(DRAGON_SEQUENCE_DURATION_SEC, st.sequenceTimeSec + dt);
      const frame = evaluateDragonSequence(nextT);
      useMathDrive.setState({
        sequenceTimeSec: nextT,
        theta: frame.theta,
        phi: frame.phi,
        gamma: frame.gamma,
        gripBeta: frame.gripBeta,
        chordThreshold: frame.chordThreshold,
        sequencePlaying: nextT < DRAGON_SEQUENCE_DURATION_SEC,
      });
      orbit.yaw = springAngle(orbit.yaw, frame.cameraYaw);
      orbit.pitch += (Math.max(0.05, Math.min(1.2, frame.cameraPitch)) - orbit.pitch) * spring;
      orbit.radius += (frame.cameraRadius - orbit.radius) * spring;
    }
  });

  if (!dragonVisible) return null;

  const [bx, by, bz] = snap.basePoint;
  const tailTip: [number, number, number] = [
    -bx * radius * 1.34,
    -by * radius * 1.34,
    -bz * radius * 1.34,
  ];

  return (
    <group>
      {/* Serpentine Obsidian Dragon Body along S¹ Hopf Fiber */}
      {bodyGeo ? (
        <mesh geometry={bodyGeo} renderOrder={6}>
          <meshStandardMaterial
            color="#101824"
            emissive="#122436"
            emissiveIntensity={0.45}
            roughness={0.22}
            metalness={0.72}
          />
        </mesh>
      ) : null}

      {/* Molten-Gold Dorsal Spine Ridge */}
      {dorsalGeo ? (
        <mesh geometry={dorsalGeo} renderOrder={7}>
          <meshStandardMaterial
            color="#ffd978"
            emissive="#f2b238"
            emissiveIntensity={1.05}
            roughness={0.18}
            metalness={0.5}
          />
        </mesh>
      ) : null}

      {/* Coral-Crimson Seam Ridge along e^{iφ} */}
      {seamRidgeGeo ? (
        <mesh geometry={seamRidgeGeo} renderOrder={8}>
          <meshStandardMaterial
            color="#ff8578"
            emissive="#f25749"
            emissiveIntensity={1.15}
            roughness={0.16}
            metalness={0.35}
          />
        </mesh>
      ) : null}

      {/* Translucent Faceted Emerald-Glass Icosahedral Wings */}
      {snap.activeFaces.length > 0 ? (
        <mesh geometry={wingGeo} renderOrder={4}>
          <meshStandardMaterial
            color="#2ad698"
            emissive="#1ca878"
            emissiveIntensity={0.55}
            roughness={0.14}
            metalness={0.25}
            transparent
            opacity={0.34}
            side={THREE.DoubleSide}
            depthWrite={false}
          />
        </mesh>
      ) : null}

      {/* Violet-Amethyst Antipodal Shadow Tail + Crystal Fin */}
      <mesh geometry={tailGeo} renderOrder={6}>
        <meshStandardMaterial
          color="#2c1d4a"
          emissive="#7e56c2"
          emissiveIntensity={0.68}
          roughness={0.26}
          metalness={0.48}
        />
      </mesh>
      <mesh position={tailTip} renderOrder={8}>
        <octahedronGeometry args={[0.11, 0]} />
        <meshStandardMaterial
          color="#c7a4ff"
          emissive="#986ce6"
          emissiveIntensity={1.0}
          roughness={0.16}
        />
      </mesh>

      {/* Sculpted Crystalline Cyan-Horned Dragon Head at State Vector Tip n ∈ S² */}
      <group ref={headRef} renderOrder={11}>
        {/* Obsidian faceted skull & snout */}
        <mesh position={[0, 0.08, 0]}>
          <coneGeometry args={[0.115, 0.34, 6]} />
          <meshStandardMaterial
            color="#111b29"
            emissive="#193347"
            emissiveIntensity={0.55}
            roughness={0.2}
            metalness={0.78}
          />
        </mesh>
        {/* Twin glowing cyan eyes */}
        {[-0.058, 0.058].map((xOff, i) => (
          <mesh key={`eye-${i}`} position={[xOff, 0.06, 0.065]}>
            <sphereGeometry args={[0.022, 12, 12]} />
            <meshBasicMaterial color="#9ef8ff" />
          </mesh>
        ))}
        {/* Twin swept-back glowing cyan-emerald crystal horns */}
        {[-1, 1].map((side) => (
          <mesh
            key={`horn-${side}`}
            position={[side * 0.095, -0.06, -0.04]}
            rotation={[0.45, 0, side * 0.58]}
          >
            <coneGeometry args={[0.036, 0.32, 6]} />
            <meshStandardMaterial
              color="#7cf7e4"
              emissive="#3ae6cf"
              emissiveIntensity={1.15}
              roughness={0.14}
              metalness={0.22}
            />
          </mesh>
        ))}
      </group>
    </group>
  );
}
