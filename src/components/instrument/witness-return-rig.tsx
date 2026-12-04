import { useFrame } from "@react-three/fiber";
import { useEffect, useMemo, useRef } from "react";
import * as THREE from "three";
import { useMathDrive } from "@/lib/instrument/math-drive.ts";
import { evaluateWitnessReturn } from "@/lib/instrument/witness-return.ts";

/**
 * 3D 144-Seed No-Slip Witness Return & Chart-Safe Tower Holonomy Rig.
 *
 * Renders directly inside the main 3D sphere (radius R):
 *   1. Toroidal Signal-Cyan Ring Field (100% at t=0 -> 3.55% at return)
 *   2. Poloidal Sacred-Gold Meridian Field (0% at t=0 -> 96.45% vorticity at return)
 *   3. Annular Witness Halo (pulses to 5.048× at peak, returns cleanly to 1.000)
 *   4. Marked Fluid Line vs. 0° Reference Ghost:
 *      visibly bends (8.119° at r=1/4) and turns +9.409° (+0.164214 rad) at the center
 *      tangent while contracting to 92.83% length — with a luminous gold holonomy wedge.
 *   5. Universal 4aW Spectral Gap Datum Ledge beneath the sphere.
 */
export function WitnessReturnRig({ radius = 1.82 }: { radius?: number }) {
  const witnessVisible = useMathDrive((s) => s.witnessVisible);
  const witnessCutoff = useMathDrive((s) => s.witnessCutoff);
  const witnessTime = useMathDrive((s) => s.witnessTime);
  const witnessPlaying = useMathDrive((s) => s.witnessPlaying);

  const toroidalRef = useRef<THREE.Group>(null);
  const poloidalRef = useRef<THREE.Group>(null);

  const snap = useMemo(
    () => evaluateWitnessReturn(witnessCutoff, witnessTime),
    [witnessCutoff, witnessTime],
  );

  // Build bent marked fluid line geometry (origin -> r=1/4 @ 8.119° -> outer @ 9.409° * length)
  const bentLineGeo = useMemo(() => {
    const L = radius * 0.96 * snap.tangentLengthRatio;
    const aCenter = snap.centerTangentRad;
    const aQuarter = snap.quarterParticleRad;
    // Amplify visual angle slightly (×2.2) on the 3D arc? NO — keep exact physical angle + clear reference!
    const pts = [
      new THREE.Vector3(-L * 0.55 * Math.cos(aCenter), 0, -L * 0.55 * Math.sin(aCenter)),
      new THREE.Vector3(0, 0, 0),
      new THREE.Vector3(L * 0.25 * Math.cos(aQuarter), 0.03 * snap.poloidalShare, L * 0.25 * Math.sin(aQuarter)),
      new THREE.Vector3(L * 0.65 * Math.cos(aCenter), 0.06 * snap.poloidalShare, L * 0.65 * Math.sin(aCenter)),
      new THREE.Vector3(L * Math.cos(aCenter), 0.04 * snap.poloidalShare, L * Math.sin(aCenter)),
    ];
    const curve = new THREE.CatmullRomCurve3(pts);
    return new THREE.TubeGeometry(curve, 36, 0.026, 10, false);
  }, [radius, snap.centerTangentRad, snap.poloidalShare, snap.quarterParticleRad, snap.tangentLengthRatio]);

  // 0° Reference ghost line so the +9.409° turn is immediately legible
  const refLineGeo = useMemo(() => {
    const L = radius * 0.96;
    const curve = new THREE.LineCurve3(
      new THREE.Vector3(-L * 0.55, 0, 0),
      new THREE.Vector3(L, 0, 0),
    );
    return new THREE.TubeGeometry(curve, 8, 0.011, 8, false);
  }, [radius]);

  // Holonomy wedge sector between 0° and +9.409°
  const wedgeGeo = useMemo(() => {
    const angle = Math.max(0.004, snap.centerTangentRad);
    return new THREE.RingGeometry(radius * 0.14, radius * 0.88, 24, 1, 0, angle);
  }, [radius, snap.centerTangentRad]);

  useEffect(() => () => bentLineGeo.dispose(), [bentLineGeo]);
  useEffect(() => () => refLineGeo.dispose(), [refLineGeo]);
  useEffect(() => () => wedgeGeo.dispose(), [wedgeGeo]);

  useFrame((_, delta) => {
    if (!witnessVisible) return;
    const dt = Math.min(delta, 0.05);
    if (witnessPlaying) {
      const st = useMathDrive.getState();
      const maxT = snap.cutoff.returnT;
      // Scrub t: 0 -> returnT over ~8.5 seconds, looping cleanly
      const next = st.witnessTime + dt * (maxT / 8.5);
      useMathDrive.setState({ witnessTime: next > maxT ? 0 : next });
    }
    if (toroidalRef.current) {
      toroidalRef.current.rotation.y += dt * (0.15 + 0.55 * snap.toroidalShare);
    }
    if (poloidalRef.current) {
      poloidalRef.current.rotation.x += dt * (0.12 + 0.65 * snap.poloidalShare);
    }
  });

  if (!witnessVisible) return null;

  // Halo radius swells mildly with log(totalWitness) to visualize the 5.048× peak -> 1.000 return
  const haloRadius = radius * (0.72 + 0.18 * Math.log(Math.max(1, snap.totalWitness)));
  const torOpacity = 0.12 + 0.68 * snap.toroidalShare;
  const polOpacity = 0.08 + 0.78 * snap.poloidalShare;

  return (
    <group>
      {/* 1. Toroidal Signal-Cyan Ring Field (100% -> 3.55%) */}
      <group ref={toroidalRef}>
        {[-0.32, 0, 0.32].map((yOff, idx) => (
          <mesh key={idx} position={[0, yOff * radius, 0]} rotation={[Math.PI / 2, 0, 0]} renderOrder={11}>
            <torusGeometry args={[radius * (idx === 1 ? 0.78 : 0.68), 0.016 + 0.014 * snap.toroidalShare, 12, 72]} />
            <meshStandardMaterial
              color="#2ecad3"
              emissive="#2ecad3"
              emissiveIntensity={0.4 + 0.8 * snap.toroidalShare}
              transparent
              opacity={torOpacity}
              depthWrite={false}
            />
          </mesh>
        ))}
      </group>

      {/* 2. Poloidal Sacred-Gold Meridian Field (0% -> 96.45% vorticity) */}
      <group ref={poloidalRef}>
        {[0, Math.PI / 3, (2 * Math.PI) / 3].map((rotY, idx) => (
          <mesh key={idx} rotation={[0, rotY, 0]} renderOrder={12}>
            <torusGeometry args={[radius * 0.74, 0.012 + 0.02 * snap.poloidalShare, 12, 72]} />
            <meshStandardMaterial
              color="#f2c66d"
              emissive="#f2c66d"
              emissiveIntensity={0.3 + 0.95 * snap.poloidalShare}
              transparent
              opacity={polOpacity}
              depthWrite={false}
            />
          </mesh>
        ))}
      </group>

      {/* 3. Annular Witness Halo (1.000 -> 5.048× peak -> 1.000 return) */}
      <mesh rotation={[Math.PI / 2, 0, 0]} renderOrder={10}>
        <torusGeometry args={[haloRadius, 0.014, 12, 96]} />
        <meshBasicMaterial
          color={snap.poloidalShare > 0.5 ? "#f8d8a8" : "#70dce8"}
          transparent
          opacity={0.55}
          depthWrite={false}
        />
      </mesh>

      {/* 4. 0° Reference Ghost Line + Live Bent Marked Fluid Line (+9.409°) + Holonomy Wedge */}
      <mesh geometry={refLineGeo} renderOrder={13}>
        <meshBasicMaterial color="#94a3b8" transparent opacity={0.45} depthWrite={false} />
      </mesh>
      <mesh geometry={bentLineGeo} renderOrder={14}>
        <meshStandardMaterial
          color="#fef08a"
          emissive="#f59e0b"
          emissiveIntensity={1.15}
          roughness={0.2}
        />
      </mesh>
      <mesh geometry={wedgeGeo} rotation={[-Math.PI / 2, 0, 0]} position={[0, 0.005, 0]} renderOrder={13}>
        <meshBasicMaterial
          color="#f2c66d"
          transparent
          opacity={0.28}
          side={THREE.DoubleSide}
          depthWrite={false}
        />
      </mesh>

      {/* 5. Universal 4aW Spectral Gap Datum Ledge beneath the sphere */}
      <mesh position={[0, -radius * 1.12, 0]} rotation={[Math.PI / 2, 0, 0]} renderOrder={5}>
        <ringGeometry args={[radius * 0.55, radius * 1.05, 64]} />
        <meshBasicMaterial
          color="#f8d8a8"
          transparent
          opacity={0.14}
          side={THREE.DoubleSide}
          depthWrite={false}
        />
      </mesh>
    </group>
  );
}
