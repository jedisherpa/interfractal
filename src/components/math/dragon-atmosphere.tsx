import { useLayoutEffect, useRef } from "react";
import { useFrame, useThree } from "@react-three/fiber";
import * as THREE from "three";
import { EffectComposer } from "three/addons/postprocessing/EffectComposer.js";
import { RenderPass } from "three/addons/postprocessing/RenderPass.js";
import { UnrealBloomPass } from "three/addons/postprocessing/UnrealBloomPass.js";
import { OutputPass } from "three/addons/postprocessing/OutputPass.js";

interface GlowResources {
  composer: EffectComposer;
  render: RenderPass;
  bloom: UnrealBloomPass;
  output: OutputPass;
  disposed?: boolean;
}

function disposeGlow(glow: GlowResources) {
  if (glow.disposed) return;
  glow.disposed = true;
  glow.bloom.materialHighPassFilter.dispose();
  glow.render.dispose();
  glow.bloom.dispose();
  glow.output.dispose();
  glow.composer.dispose();
}

/** One R3F render subscriber owns the entire HDR pass chain, including paused frames. */
export function DragonPostProcessing({
  structure,
  radiance,
}: {
  structure: boolean;
  radiance: number;
}) {
  const renderer = useThree((state) => state.gl);
  const scene = useThree((state) => state.scene);
  const camera = useThree((state) => state.camera);
  const size = useThree((state) => state.size);
  const invalidate = useThree((state) => state.invalidate);
  const glow = useRef<GlowResources | null>(null);
  const frames = useRef(0);
  const interval = useRef(0);
  const savedClearColor = useRef(new THREE.Color());

  useLayoutEffect(() => {
    const previousAutoReset = renderer.info.autoReset;
    renderer.info.autoReset = false;
    let owned: GlowResources | null = null;
    let composer: EffectComposer | null = null;
    let render: RenderPass | null = null;
    let bloom: UnrealBloomPass | null = null;
    let output: OutputPass | null = null;
    try {
      if (renderer.extensions.has("EXT_color_buffer_float")) {
        composer = new EffectComposer(renderer);
        render = new RenderPass(scene, camera);
        bloom = new UnrealBloomPass(new THREE.Vector2(1, 1), 0.39, 0.3, 0.8);
        output = new OutputPass();
        composer.addPass(render);
        composer.addPass(bloom);
        composer.addPass(output);
        owned = { composer, render, bloom, output };
        glow.current = owned;
      }
    } catch (error) {
      render?.dispose();
      bloom?.materialHighPassFilter.dispose();
      bloom?.dispose();
      output?.dispose();
      composer?.dispose();
      console.warn("Dragon glow could not initialize; using the direct renderer.", error);
    }
    renderer.domElement.dataset.effects = owned ? "hdr-glow" : "direct";
    invalidate();
    return () => {
      if (owned) disposeGlow(owned);
      if (glow.current === owned) glow.current = null;
      renderer.info.autoReset = previousAutoReset;
    };
  }, [renderer, scene, camera, invalidate]);

  useLayoutEffect(() => {
    if (!glow.current) return;
    // Keep the full scene crisp while bounding the full-screen blur workload.
    glow.current.composer.setPixelRatio(Math.min(renderer.getPixelRatio(), 1.5));
    glow.current.composer.setSize(size.width, size.height);
    glow.current.bloom.enabled = !structure && radiance > 0;
    glow.current.bloom.strength = radiance * 0.65;
    renderer.domElement.dataset.effects = glow.current.bloom.enabled ? "hdr-glow" : "hdr";
    invalidate();
  }, [renderer, size.width, size.height, structure, radiance, invalidate]);

  useFrame((_, delta) => {
    renderer.info.reset();
    const effects = glow.current;
    if (effects) {
      const autoClear = renderer.autoClear;
      const clearAlpha = renderer.getClearAlpha();
      renderer.getClearColor(savedClearColor.current);
      try {
        effects.composer.render(Math.min(delta, 0.05));
      } catch (error) {
        glow.current = null;
        renderer.setRenderTarget(null);
        renderer.autoClear = autoClear;
        renderer.setClearColor(savedClearColor.current, clearAlpha);
        disposeGlow(effects);
        renderer.domElement.dataset.effects = "direct";
        console.warn("Dragon glow stopped; using the direct renderer.", error);
        renderer.render(scene, camera);
      }
    } else renderer.render(scene, camera);
    frames.current += 1;
    interval.current += Math.min(delta, 1);
    if (frames.current % 60 === 0) {
      const data = renderer.domElement.dataset;
      data.drawCalls = String(renderer.info.render.calls);
      data.triangles = String(renderer.info.render.triangles);
      data.frameIntervalMs = ((interval.current * 1000) / 60).toFixed(1);
      data.frames = String(frames.current);
      interval.current = 0;
    }
  }, 1);
  return null;
}

interface BackdropResources {
  group: THREE.Group;
  time: THREE.IUniform<number>;
  pixelRatio: THREE.IUniform<number>;
  dispose: () => void;
}

function createBackdrop(): BackdropResources {
  const group = new THREE.Group();
  const time = { value: 0 };
  const pixelRatio = { value: 1 };
  const skyGeometry = new THREE.SphereGeometry(30, 40, 24);
  const skyMaterial = new THREE.ShaderMaterial({
    side: THREE.BackSide,
    depthWrite: false,
    vertexShader: `varying vec3 vDirection;
      void main(){vDirection=normalize(position);gl_Position=projectionMatrix*modelViewMatrix*vec4(position,1.);}`,
    fragmentShader: `varying vec3 vDirection;
      float hash(vec3 p){p=fract(p*.3183099+vec3(.1,.2,.3));p*=17.;return fract(p.x*p.y*p.z*(p.x+p.y+p.z));}
      float noise(vec3 p){vec3 i=floor(p),f=fract(p);f=f*f*(3.-2.*f);
        return mix(mix(mix(hash(i),hash(i+vec3(1,0,0)),f.x),mix(hash(i+vec3(0,1,0)),hash(i+vec3(1,1,0)),f.x),f.y),
          mix(mix(hash(i+vec3(0,0,1)),hash(i+vec3(1,0,1)),f.x),mix(hash(i+vec3(0,1,1)),hash(i+vec3(1,1,1)),f.x),f.y),f.z);}
      void main(){vec3 d=normalize(vDirection);float n=.58*noise(d*5.)+.28*noise(d*11.)+.14*noise(d*23.);
        float band=pow(max(0.,1.-abs(d.y*.8-d.x*.42+.12)),7.);
        vec3 blue=vec3(.006,.019,.036),violet=vec3(.023,.008,.041);
        vec3 nebula=mix(blue,violet,noise(d*4.+4.))*pow(n,2.)*band;
        gl_FragColor=vec4(vec3(.0014,.003,.008)+nebula,1.);
        #include <tonemapping_fragment>
        #include <colorspace_fragment>
      }`,
  });
  const sky = new THREE.Mesh(skyGeometry, skyMaterial);
  sky.renderOrder = -1000;
  group.add(sky);

  let seed = 82591;
  const random = () => {
    seed = (seed * 16807) % 2147483647;
    return (seed - 1) / 2147483646;
  };
  const positions: number[] = [],
    sizes: number[] = [],
    phases: number[] = [],
    colors: number[] = [];
  const tint = new THREE.Color();
  for (let i = 0; i < 10000; i++) {
    const y = random() * 2 - 1,
      angle = random() * Math.PI * 2;
    const radius = 18 + random() * 8,
      horizontal = Math.sqrt(1 - y * y);
    positions.push(
      radius * horizontal * Math.cos(angle),
      radius * y,
      radius * horizontal * Math.sin(angle),
    );
    sizes.push(0.6 + random() ** 5 * 2.0);
    phases.push(random() * Math.PI * 2);
    tint.set(random() < 0.08 ? "#dfbb81" : random() < 0.4 ? "#748ca8" : "#9dc9d1");
    tint.multiplyScalar(0.22 + random() * 0.6);
    colors.push(tint.r, tint.g, tint.b);
  }
  const starGeometry = new THREE.BufferGeometry();
  starGeometry.setAttribute("position", new THREE.Float32BufferAttribute(positions, 3));
  starGeometry.setAttribute("color", new THREE.Float32BufferAttribute(colors, 3));
  starGeometry.setAttribute("aSize", new THREE.Float32BufferAttribute(sizes, 1));
  starGeometry.setAttribute("aPhase", new THREE.Float32BufferAttribute(phases, 1));
  const starMaterial = new THREE.ShaderMaterial({
    uniforms: { uTime: time, uPixelRatio: pixelRatio },
    transparent: true,
    depthWrite: false,
    blending: THREE.AdditiveBlending,
    vertexColors: true,
    vertexShader: `uniform float uTime;uniform float uPixelRatio;attribute float aSize;attribute float aPhase;
      varying vec3 vColor;varying float vLight;
      void main(){vColor=color;vLight=.85+.15*sin(uTime*.3+aPhase);gl_PointSize=aSize*uPixelRatio*2.;
        gl_Position=projectionMatrix*modelViewMatrix*vec4(position,1.);}`,
    fragmentShader: `varying vec3 vColor;varying float vLight;
      void main(){float radius=length(gl_PointCoord-.5)*2.;float light=pow(max(0.,1.-radius),3.);
        gl_FragColor=vec4(vColor*vLight,light*.8);
        #include <tonemapping_fragment>
        #include <colorspace_fragment>
      }`,
  });
  group.add(new THREE.Points(starGeometry, starMaterial));
  return {
    group,
    time,
    pixelRatio,
    dispose: () => {
      skyGeometry.dispose();
      skyMaterial.dispose();
      starGeometry.dispose();
      starMaterial.dispose();
    },
  };
}

/** The distant sky is scenery; the certified dragon and its source shell remain separate geometry. */
export function CosmicBackdrop({ motion }: { motion: boolean }) {
  const anchor = useRef<THREE.Group>(null);
  const resources = useRef<BackdropResources | null>(null);
  const renderer = useThree((state) => state.gl);
  useLayoutEffect(() => {
    const group = anchor.current;
    if (!group) return;
    const owned = createBackdrop();
    owned.pixelRatio.value = Math.min(renderer.getPixelRatio(), 1.5);
    resources.current = owned;
    group.add(owned.group);
    return () => {
      group.remove(owned.group);
      owned.dispose();
      if (resources.current === owned) resources.current = null;
    };
  }, [renderer]);
  useFrame((_, delta) => {
    if (motion && resources.current) resources.current.time.value += Math.min(delta, 0.05);
  });
  return <group ref={anchor} dispose={null} />;
}
