import { useCallback, useEffect, useRef, useState } from "react";
import {
  Flame,
  Heart,
  Maximize2,
  Minimize2,
  Pause,
  Play,
  Shuffle,
  SlidersHorizontal,
  Sparkles,
  Swords,
  Volume2,
  VolumeX,
} from "lucide-react";

type InteractionMode = "clash" | "entangle" | "hybrid";

type TheoremMatchup = {
  id: string;
  theorem: string;
  leanFile: string;
  formula: string;
  mandelbrotZone: string;
  center: [number, number];
  zoomBase: number;
  warpType: number; // 0..6 shader choreography
  accentHex: string;
};

const MATCHUPS: readonly TheoremMatchup[] = [
  {
    id: "hollow-center",
    theorem: "hollow_center_empty_quadruple",
    leanFile: "HollowCenterSequestering.lean",
    formula: "⋂⁴ Uᵢ = ∅  on  ℝ³ \\ {0}",
    mandelbrotZone: "Seahorse Valley",
    center: [-0.743643887, 0.131825904],
    zoomBase: 2.2,
    warpType: 0,
    accentHex: "#38bdf8",
  },
  {
    id: "dirac-zero-dof",
    theorem: "dirac_zero_dof_ghost_free",
    leanFile: "SingleSphereObservability.lean",
    formula: "(20 − 16 − 4) / 2 = 0 DoF",
    mandelbrotZone: "Elephant Valley",
    center: [0.281717922, 0.577105284],
    zoomBase: 2.6,
    warpType: 1,
    accentHex: "#34d399",
  },
  {
    id: "cech-gerbe",
    theorem: "higher_gerbe_transition_cocycle",
    leanFile: "HigherGerbeStringBridge.lean",
    formula: "d² = 0  ·  A₃,ⱼ − A₃,ᵢ = dB₂,ᵢⱼ",
    mandelbrotZone: "Triple Spiral",
    center: [-0.088, 0.654],
    zoomBase: 2.8,
    warpType: 2,
    accentHex: "#f59e0b",
  },
  {
    id: "hopf-tower",
    theorem: "s13_s8_hopf_fibration_tower",
    leanFile: "S13S8HopfTower.lean",
    formula: "S¹³ \\ S⁸  →  Hopf Ladder",
    mandelbrotZone: "Double Scepter",
    center: [-0.1592, 1.0317],
    zoomBase: 3.1,
    warpType: 3,
    accentHex: "#a78bfa",
  },
  {
    id: "gerbe-holonomy",
    theorem: "thm_145_quantized_gerbe_holonomy",
    leanFile: "GerbePlebanskiOctonionBridge.lean",
    formula: "exp(i Iⱼ) = exp(i Iᵢ) ⇔ ΔI = 2πk",
    mandelbrotZone: "Antenna Mini-Brot",
    center: [-1.768778833, -0.001738996],
    zoomBase: 3.8,
    warpType: 4,
    accentHex: "#fbbf24",
  },
  {
    id: "plebanski-time",
    theorem: "thm_146_plebanski_lorentzian",
    leanFile: "GerbePlebanskiOctonionBridge.lean",
    formula: "Bᵃ ∧ B̄ᵇ = 0  ·  c₀ = i  ·  det g = −1",
    mandelbrotZone: "Cardioid Cusp",
    center: [-0.748, 0.1],
    zoomBase: 2.3,
    warpType: 5,
    accentHex: "#fb7185",
  },
  {
    id: "octonion-triality",
    theorem: "thm_147_octonion_su3_triality",
    leanFile: "GerbePlebanskiOctonionBridge.lean",
    formula: "𝕆 = ℂ ⊕ ℂ³  ·  SU(3) ⊂ G₂  ·  3×16 = 48",
    mandelbrotZone: "Starfish Spiral",
    center: [-0.374004, 0.659792],
    zoomBase: 2.7,
    warpType: 6,
    accentHex: "#2dd4bf",
  },
];

const VS = `#version 300 es
in vec2 p;
void main() {
  gl_Position = vec4(p, 0.0, 1.0);
}`;

/**
 * Perpetual Mandelbrot × Lean 4 Theorems Visualizer (WebGL2)
 * Real smooth-escape Mandelbrot set (z -> z^2 + c) physically colliding and
 * conformally entangling with Paul's Lean 4 Hollow Center 4-sphere gerbe geometry.
 */
const FS = `#version 300 es
precision highp float;
out vec4 o;

uniform vec2 uRes;
uniform float uTime;
uniform float uSeed;
uniform float uMode;       // 0.0 = Clash (Math Fight), 1.0 = Entangle (Fusion), 2.0 = Hybrid
uniform float uZoomSpeed;
uniform float uSpheresOn;
uniform float uRound;      // current matchup index 0..6
uniform float uRoundPhase; // 0..1 within current 18s round
uniform vec2 uCenter;      // Mandelbrot target coordinate
uniform float uZoomBase;
uniform vec2 uMouse;

const float PI = 3.14159265359;
const float TAU = 6.28318530718;
const float PHI = 1.61803398875;

mat2 rot(float a) {
  float c = cos(a), s = sin(a);
  return mat2(c, -s, s, c);
}

// Mandelbrot fire / magenta / ultraviolet chaos palette
vec3 mandelPalette(float t, float clashAmt) {
  vec3 a = mix(vec3(0.42, 0.18, 0.45), vec3(0.55, 0.14, 0.24), clashAmt);
  vec3 b = vec3(0.48, 0.36, 0.44);
  vec3 c = vec3(1.0, 1.0, 1.0);
  vec3 d = mix(vec3(0.75, 0.28, 0.58), vec3(0.02, 0.22, 0.52), clashAmt);
  return a + b * cos(TAU * (c * t + d));
}

// Lean 4 Theorem golden / cyan / emerald geometric order palette
vec3 leanPalette(float t) {
  vec3 a = vec3(0.38, 0.52, 0.56);
  vec3 b = vec3(0.45, 0.40, 0.38);
  vec3 c = vec3(1.0, 1.0, 1.0);
  vec3 d = vec3(0.08, 0.28, 0.52);
  return a + b * cos(TAU * (c * t + d));
}

void main() {
  vec2 q = (gl_FragCoord.xy - 0.5 * uRes) / (0.5 * uRes.y);
  float t = uTime * uZoomSpeed;

  // Determine live clash vs. entangle blend
  float entangleAmt = uMode < 0.5 ? 0.0 : (uMode < 1.5 ? 1.0 : 0.5 + 0.5 * sin(uRoundPhase * TAU - PI * 0.5));
  float clashAmt = 1.0 - entangleAmt;

  // Breath curve for perpetual dive-and-reconstruct without hard cuts
  float dive = 0.5 - 0.5 * cos(uRoundPhase * TAU);
  float zoom = uZoomBase * exp(dive * 3.15 + 0.25 * sin(t * 0.4));

  // Mouse + gentle orbital sway
  vec2 p = q + uMouse * 0.14;
  float r = length(p);
  float ang = atan(p.y, p.x);

  // Lean 4 theorem geometric perturbation field warping the Mandelbrot complex plane
  // 4-sphere tetrahedral poles projected onto 2D complex plane
  vec2 leanWarp = vec2(0.0);
  float seamField = 0.0;
  for (int i = 0; i < 4; i++) {
    float fa = float(i) * (TAU / 4.0) + t * 0.38 + uRound * 0.7;
    float orbitR = mix(0.48, 0.34, entangleAmt) + 0.08 * sin(t * 0.9 + float(i) * 1.7);
    vec2 pole = vec2(cos(fa), sin(fa)) * orbitR;
    vec2 dp = p - pole;
    float d2 = dot(dp, dp) + 0.045;
    // In Clash mode: shockwave repulsion + sharp lightning shear
    // In Entangle mode: smooth conformal spiral vortex interpenetration
    vec2 repulse = dp / d2;
    vec2 swirl = vec2(-dp.y, dp.x) / d2;
    leanWarp += mix(repulse * (0.042 + 0.025 * sin(t * 3.2 + float(i))), swirl * 0.075, entangleAmt);
    seamField += exp(-length(dp) * 7.5);
  }

  // Hollow Center repulsion at origin (empty quadruple intersection ⋂⁴ Uᵢ = ∅)
  float hollowPulse = 0.13 + 0.03 * sin(t * 1.6);
  float hollowForce = exp(-r * r / (hollowPulse * hollowPulse));
  vec2 hollowPush = normalize(p + vec2(1e-5)) * hollowForce * mix(0.22, 0.11, entangleAmt);

  // Rotate & map into the Mandelbrot plane around uCenter
  vec2 mPos = (p + hollowPush + leanWarp * 0.55) * rot(t * 0.09 + entangleAmt * 0.35 * sin(r * 3.0 - t * 0.7));
  vec2 c = uCenter + mPos / zoom;

  // Iterate Mandelbrot: z_{n+1} = z_n^2 + c, with live Lean theorem coupling inside the orbit!
  vec2 z = vec2(0.0);
  // In Entangle mode, seed z_0 with a gentle Lean gerbe phase so the two bodies literally fuse
  z = mix(vec2(0.0), leanWarp * 0.36 * sin(t * 0.65), entangleAmt);

  float iter = 0.0;
  float minOrbitTrap = 1e5;
  float crossTrap = 1e5;
  const int MAX_ITER = 72;

  // Subtle theorem-specific coupling term
  float theoremBeat = 0.5 + 0.5 * sin(t * 2.4 + uRound * 1.3);
  vec2 coupling = vec2(cos(t * 0.7 + uRound), sin(t * 0.9 - uRound)) * (0.0045 * entangleAmt + 0.0022 * clashAmt * theoremBeat);

  for (int i = 0; i < MAX_ITER; i++) {
    float x2 = z.x * z.x;
    float y2 = z.y * z.y;
    if (x2 + y2 > 64.0) break;
    // Standard Mandelbrot squaring + subtle Lean theorem phase twist
    z = vec2(x2 - y2, 2.0 * z.x * z.y) + c + coupling * (1.0 / (1.0 + float(i) * 0.12));

    // Orbit traps: circle trap (4-sphere ring) & cross trap (gerbe seam)
    float dRing = abs(length(z) - (0.62 + 0.15 * sin(t * 0.5)));
    float dCross = min(abs(z.x), abs(z.y));
    minOrbitTrap = min(minOrbitTrap, dRing);
    crossTrap = min(crossTrap, dCross);
    iter += 1.0;
  }

  vec3 col = vec3(0.012, 0.014, 0.030);

  if (iter < float(MAX_ITER)) {
    // Smooth continuous Mandelbrot escape count
    float log_zn = log(dot(z, z)) * 0.5;
    float nu = log(max(log_zn / log(2.0), 1e-4)) / log(2.0);
    float smoothIter = iter + 1.0 - nu;
    float norm = smoothIter / float(MAX_ITER);

    vec3 mCol = mandelPalette(norm * 2.6 - t * 0.07 + uSeed * 0.1, clashAmt);
    vec3 lCol = leanPalette(norm * 1.8 + t * 0.05 + uRound * 0.14);

    // Boundary electric filaments where Mandelbrot meets Lean geometry
    float filament = pow(clamp(norm * 1.45, 0.0, 1.0), 0.72);
    float trapGlow = exp(-minOrbitTrap * 14.0) * 0.85 + exp(-crossTrap * 18.0) * 0.55;

    // In Clash mode: crimson/violet Mandelbrot slams against gold/cyan Lean trap glow
    // In Entangle mode: iridescent pearlescent fusion between both palettes
    vec3 body = mix(mCol * (0.45 + 0.95 * filament), mix(mCol, lCol, 0.52) * (0.55 + 0.9 * filament), entangleAmt);
    col += body * (0.65 + 0.55 * sin(norm * 18.0 - t * 1.8) * 0.25);
    col += lCol * trapGlow * (0.55 + 0.45 * seamField);

    // Electric discharge arcs right on the Mandelbrot boundary when clashing!
    float boundarySpark = exp(-abs(norm - 0.38) * 24.0) * clashAmt * (0.6 + 0.4 * sin(ang * 12.0 + t * 8.0));
    col += vec3(1.0, 0.88, 0.52) * boundarySpark * 0.95;
  } else {
    // Inside the Mandelbrot set: luminous Lean 4 theorem lattice pulsing inside the black cardioid!
    float innerWave = exp(-minOrbitTrap * 12.0);
    float innerGrid = exp(-crossTrap * 16.0);
    vec3 innerCol = mix(vec3(0.04, 0.06, 0.14), leanPalette(minOrbitTrap * 2.0 + t * 0.12), 0.65);
    col += innerCol * (0.28 + 0.85 * innerWave + 0.45 * innerGrid);
  }

  // Shockwave / Fusion Rings radiating between Lean center and Mandelbrot frontier
  float shockR = fract(t * 0.24) * 1.65;
  float shockRing = exp(-abs(r - shockR) * (clashAmt > 0.5 ? 28.0 : 14.0));
  vec3 shockTint = mix(vec3(1.0, 0.78, 0.35), vec3(0.45, 0.92, 0.98), entangleAmt);
  col += shockTint * shockRing * (0.38 + 0.28 * clashAmt) * exp(-r * 0.55);

  // 4 Raytraced Iridescent Fresnel Glass Spheres (Lean 4 Hollow Center Guardians)
  if (uSpheresOn > 0.5) {
    float az = t * 0.32 + uMouse.x * 0.55;
    float el = 0.24 + sin(t * 0.22) * 0.18 + uMouse.y * 0.28;
    float dist = 4.3;
    vec3 ro = vec3(cos(el) * sin(az), sin(el), cos(el) * cos(az)) * dist;
    vec3 fw = normalize(-ro);
    vec3 rt = normalize(cross(fw, vec3(0.0, 1.0, 0.0)));
    vec3 up = cross(rt, fw);
    vec3 rd = normalize(fw * 1.75 + rt * q.x + up * q.y);

    vec3 L1 = normalize(vec3(-0.45, 0.72, 0.55));
    vec3 tet[4];
    tet[0] = normalize(vec3( 1.0,  1.0,  1.0));
    tet[1] = normalize(vec3( 1.0, -1.0, -1.0));
    tet[2] = normalize(vec3(-1.0,  1.0, -1.0));
    tet[3] = normalize(vec3(-1.0, -1.0,  1.0));

    vec3 scols[4];
    scols[0] = vec3(0.22, 0.78, 0.98);
    scols[1] = vec3(0.20, 0.86, 0.62);
    scols[2] = vec3(0.98, 0.68, 0.18);
    scols[3] = vec3(0.72, 0.52, 0.98);

    // Spheres tighten and breathe together in Entangle mode, pulse aggressively in Clash mode
    float spread = mix(0.92 + 0.12 * sin(t * 1.8), 0.78 + 0.10 * sin(t * 0.8), entangleAmt);
    float rad = 0.96;

    for (int i = 0; i < 4; i++) {
      vec3 scPos = tet[i] * spread;
      vec3 oc = ro - scPos;
      float b = dot(oc, rd);
      float disc = b * b - dot(oc, oc) + rad * rad;
      if (disc <= 0.0) continue;
      float sd = sqrt(disc);
      float t1 = -b - sd, t2 = -b + sd;
      if (t2 < 0.02) continue;
      vec3 n1 = normalize(ro + rd * max(t1, 0.001) - scPos);
      float fres = pow(1.0 - abs(dot(n1, rd)), 2.8);
      float spec = pow(max(dot(reflect(rd, n1), L1), 0.0), 76.0);
      vec3 irid = mandelPalette(dot(n1, L1) * 0.5 + t * 0.08 + float(i) * 0.25, clashAmt);
      vec3 sc = mix(scols[i], irid, 0.42 * fres);
      col += (sc * fres * 0.78 + vec3(1.0, 0.97, 0.92) * spec * 0.92) * 0.68;
    }
  }

  // Hollow Center Singularity Core (Golden Eye of the Theorem)
  float d0 = length(q);
  float r0 = 0.048 * (1.0 + 0.14 * sin(t * 2.2));
  float ring = exp(-pow((d0 - r0) / 0.0085, 2.0));
  float core = smoothstep(r0 * 0.95, r0 * 0.52, d0);
  float bloom = exp(-d0 * d0 / 0.026) * 0.42;
  col *= 1.0 - core * 0.88;
  col += mix(vec3(1.0, 0.85, 0.45), vec3(0.65, 0.95, 1.0), entangleAmt * 0.4) * (ring * 1.55 + bloom);

  // Smooth dissolve/reconstruct shimmer between matchups
  float handover = exp(-pow((uRoundPhase - 0.96) / 0.045, 2.0)) * 0.35;
  col += vec3(1.0, 0.9, 0.65) * handover * exp(-d0 * 0.65);

  // ACES Filmic Tone Mapping + Cinema Vignette
  col = (col * (2.51 * col + 0.03)) / (col * (2.43 * col + 0.59) + 0.14);
  vec2 uv = gl_FragCoord.xy / uRes - 0.5;
  col *= 1.0 - 0.42 * dot(uv * vec2(1.0, 1.2), uv * vec2(1.0, 1.2));
  col = pow(clamp(col, 0.0, 1.0), vec3(1.0 / 1.05));
  o = vec4(col, 1.0);
}`;

export function PerpetualFractalVisualizer({ compact = false }: { compact?: boolean }) {
  const wrapRef = useRef<HTMLDivElement | null>(null);
  const glCanvasRef = useRef<HTMLCanvasElement | null>(null);
  const fxCanvasRef = useRef<HTMLCanvasElement | null>(null);
  const audioCtxRef = useRef<AudioContext | null>(null);
  const gainRef = useRef<GainNode | null>(null);

  const [running, setRunning] = useState(true);
  const [seed, setSeed] = useState(1.0);
  const [mode, setMode] = useState<InteractionMode>("hybrid");
  const [zoomSpeed, setZoomSpeed] = useState<0.6 | 1 | 1.75>(1);
  const [spheresOn, setSpheresOn] = useState(true);
  const [droneOn, setDroneOn] = useState(false);
  const [showControls, setShowControls] = useState(true);
  const [isFullscreen, setIsFullscreen] = useState(false);
  const [roundIndex, setRoundIndex] = useState(0);

  const stateRef = useRef({
    running: true,
    seed: 1.0,
    mode: "hybrid" as InteractionMode,
    zoomSpeed: 1,
    spheresOn: true,
    mouseX: 0,
    mouseY: 0,
    t: 0,
  });

  stateRef.current.running = running;
  stateRef.current.seed = seed;
  stateRef.current.mode = mode;
  stateRef.current.zoomSpeed = zoomSpeed;
  stateRef.current.spheresOn = spheresOn;

  const toggleDrone = useCallback(() => {
    if (!droneOn) {
      const AC =
        window.AudioContext ||
        (window as unknown as { webkitAudioContext: typeof AudioContext }).webkitAudioContext;
      if (!audioCtxRef.current && AC) {
        const ctx = new AC();
        const master = ctx.createGain();
        master.gain.value = 0.0001;
        const filter = ctx.createBiquadFilter();
        filter.type = "lowpass";
        filter.frequency.value = 380;

        // Resonant harmonic chord (55Hz, 82.41Hz, 110Hz, 164.81Hz, 220Hz)
        [55, 82.41, 110, 164.81, 220].forEach((freq, i) => {
          const osc = ctx.createOscillator();
          const g = ctx.createGain();
          osc.type = i % 2 === 0 ? "sine" : "triangle";
          osc.frequency.value = freq;
          g.gain.value = 0.14 / (i + 1);
          osc.connect(g);
          g.connect(filter);
          osc.start();
        });

        filter.connect(master);
        master.connect(ctx.destination);
        audioCtxRef.current = ctx;
        gainRef.current = master;
      }
      if (audioCtxRef.current && gainRef.current) {
        void audioCtxRef.current.resume();
        gainRef.current.gain.setTargetAtTime(0.18, audioCtxRef.current.currentTime, 0.8);
      }
      setDroneOn(true);
    } else {
      if (audioCtxRef.current && gainRef.current) {
        gainRef.current.gain.setTargetAtTime(0.0001, audioCtxRef.current.currentTime, 0.6);
      }
      setDroneOn(false);
    }
  }, [droneOn]);

  useEffect(() => {
    return () => {
      if (audioCtxRef.current) {
        void audioCtxRef.current.close();
        audioCtxRef.current = null;
      }
    };
  }, []);

  const toggleFullscreen = useCallback(() => {
    const el = wrapRef.current;
    if (!el) return;
    if (!document.fullscreenElement) void el.requestFullscreen?.();
    else void document.exitFullscreen?.();
  }, []);

  useEffect(() => {
    const onFs = () => setIsFullscreen(Boolean(document.fullscreenElement));
    document.addEventListener("fullscreenchange", onFs);
    return () => document.removeEventListener("fullscreenchange", onFs);
  }, []);

  // Main WebGL2 Mandelbrot × Lean Theorems + Retina 2x Clash/Entangle FX Loop
  useEffect(() => {
    const glCanvas = glCanvasRef.current;
    const fxCanvas = fxCanvasRef.current;
    if (!glCanvas || !fxCanvas) return;

    const gl = glCanvas.getContext("webgl2", {
      antialias: false,
      alpha: false,
      powerPreference: "high-performance",
    });

    let prog: WebGLProgram | null = null;
    let vbo: WebGLBuffer | null = null;
    const loc: Record<string, WebGLUniformLocation | null> = {};

    if (gl) {
      const mk = (type: number, src: string) => {
        const s = gl.createShader(type);
        if (!s) return null;
        gl.shaderSource(s, src);
        gl.compileShader(s);
        return gl.getShaderParameter(s, gl.COMPILE_STATUS) ? s : null;
      };
      const vs = mk(gl.VERTEX_SHADER, VS);
      const fs = mk(gl.FRAGMENT_SHADER, FS);
      if (vs && fs) {
        prog = gl.createProgram();
        if (prog) {
          gl.attachShader(prog, vs);
          gl.attachShader(prog, fs);
          gl.bindAttribLocation(prog, 0, "p");
          gl.linkProgram(prog);
          if (gl.getProgramParameter(prog, gl.LINK_STATUS)) {
            vbo = gl.createBuffer();
            gl.bindBuffer(gl.ARRAY_BUFFER, vbo);
            gl.bufferData(gl.ARRAY_BUFFER, new Float32Array([-1, -1, 3, -1, -1, 3]), gl.STATIC_DRAW);
            gl.enableVertexAttribArray(0);
            gl.vertexAttribPointer(0, 2, gl.FLOAT, false, 0, 0);
            for (const name of [
              "uRes",
              "uTime",
              "uSeed",
              "uMode",
              "uZoomSpeed",
              "uSpheresOn",
              "uRound",
              "uRoundPhase",
              "uCenter",
              "uZoomBase",
              "uMouse",
            ]) {
              loc[name] = gl.getUniformLocation(prog, name);
            }
          }
        }
      }
    }

    const ROUND_LEN = 18.0;
    let raf = 0;
    let last = performance.now();
    let lastRound = -1;

    const frame = (now: number) => {
      const dt = Math.max(0, Math.min(0.05, (now - last) / 1000));
      last = now;
      const st = stateRef.current;
      if (st.running) st.t += dt;

      const round = Math.max(0, Math.floor(st.t / ROUND_LEN));
      const roundPhase = ((st.t % ROUND_LEN) + ROUND_LEN) % ROUND_LEN / ROUND_LEN;
      if (round !== lastRound) {
        lastRound = round;
        setRoundIndex(round);
      }

      const idx = ((round % MATCHUPS.length) + MATCHUPS.length) % MATCHUPS.length;
      const matchup = MATCHUPS[idx];
      const nextMatchup = MATCHUPS[(idx + 1) % MATCHUPS.length];
      const blendNext = roundPhase > 0.88 ? (roundPhase - 0.88) / 0.12 : 0;
      const smoothBlend = blendNext * blendNext * (3 - 2 * blendNext);

      const cxM = matchup.center[0] + (nextMatchup.center[0] - matchup.center[0]) * smoothBlend;
      const cyM = matchup.center[1] + (nextMatchup.center[1] - matchup.center[1]) * smoothBlend;
      const zBase = matchup.zoomBase + (nextMatchup.zoomBase - matchup.zoomBase) * smoothBlend;
      const modeVal = st.mode === "clash" ? 0.0 : st.mode === "entangle" ? 1.0 : 2.0;

      const rect = glCanvas.getBoundingClientRect();
      const cssW = Math.max(320, Math.round(rect.width));
      const cssH = Math.max(200, Math.round(rect.height));

      // 1. WebGL2 Mandelbrot × Lean Theorem Shader
      if (gl && prog) {
        const glW = Math.min(960, cssW);
        const glH = Math.max(200, Math.round((glW * cssH) / cssW));
        if (glCanvas.width !== glW || glCanvas.height !== glH) {
          glCanvas.width = glW;
          glCanvas.height = glH;
        }
        gl.viewport(0, 0, glW, glH);
        gl.useProgram(prog);
        gl.uniform2f(loc.uRes, glW, glH);
        gl.uniform1f(loc.uTime, st.t);
        gl.uniform1f(loc.uSeed, st.seed);
        gl.uniform1f(loc.uMode, modeVal);
        gl.uniform1f(loc.uZoomSpeed, st.zoomSpeed);
        gl.uniform1f(loc.uSpheresOn, st.spheresOn ? 1.0 : 0.0);
        gl.uniform1f(loc.uRound, round % MATCHUPS.length);
        gl.uniform1f(loc.uRoundPhase, roundPhase);
        gl.uniform2f(loc.uCenter, cxM, cyM);
        gl.uniform1f(loc.uZoomBase, zBase);
        gl.uniform2f(loc.uMouse, st.mouseX, st.mouseY);
        gl.drawArrays(gl.TRIANGLES, 0, 3);
      }

      // 2. Retina 2x Clash / Entangle Vector Choreography Overlay
      const ctx = fxCanvas.getContext("2d");
      if (ctx) {
        const dpr = Math.min(2, window.devicePixelRatio || 1);
        if (fxCanvas.width !== cssW * dpr || fxCanvas.height !== cssH * dpr) {
          fxCanvas.width = cssW * dpr;
          fxCanvas.height = cssH * dpr;
        }
        ctx.setTransform(dpr, 0, 0, dpr, 0, 0);
        ctx.clearRect(0, 0, cssW, cssH);
        ctx.globalCompositeOperation = "lighter";

        const cx = cssW / 2;
        const cy = cssH / 2;
        const minR = Math.min(cssW, cssH) * 0.36;
        const tt = st.t * st.zoomSpeed;
        const entangleAmt =
          st.mode === "clash"
            ? 0
            : st.mode === "entangle"
              ? 1
              : 0.5 + 0.5 * Math.sin(roundPhase * Math.PI * 2 - Math.PI / 2);

        // Orbiting 4 Lean Theorem Nodes + Mandelbrot Counter-Nodes
        const leanNodes: [number, number][] = [];
        const mandelNodes: [number, number][] = [];
        for (let i = 0; i < 4; i++) {
          const aL = tt * 0.38 + (i * Math.PI) / 2 + (round % 7) * 0.7;
          const rL = minR * (0.72 + 0.1 * Math.sin(tt * 1.1 + i));
          leanNodes.push([cx + Math.cos(aL) * rL, cy + Math.sin(aL) * rL]);

          const aM = -tt * 0.52 + (i * Math.PI) / 2 + 0.4;
          const rM = minR * (0.58 + 0.16 * Math.cos(tt * 1.35 + i * 1.4));
          mandelNodes.push([cx + Math.cos(aM) * rM, cy + Math.sin(aM) * rM]);
        }

        // Draw electric clash lightning OR sinuous conformal fusion ribbons between Lean & Mandelbrot nodes
        for (let i = 0; i < 4; i++) {
          const [lx, ly] = leanNodes[i];
          const [mx, my] = mandelNodes[i];

          if (entangleAmt < 0.55) {
            // ⚔️ CLASH: Jagged high-voltage golden-cyan vs. magenta lightning bolts
            ctx.strokeStyle = i % 2 === 0 ? "rgba(251,191,36,0.42)" : "rgba(56,189,248,0.38)";
            ctx.lineWidth = 1.4;
            ctx.beginPath();
            ctx.moveTo(lx, ly);
            const steps = 9;
            for (let s = 1; s < steps; s++) {
              const frac = s / steps;
              const bx = lx + (mx - lx) * frac;
              const by = ly + (my - ly) * frac;
              const jitter = Math.sin(tt * 28 + i * 7 + s * 3.1) * 14 * (1 - Math.abs(frac - 0.5) * 1.6);
              const nx = -(my - ly) / Math.hypot(mx - lx, my - ly || 1);
              const ny = (mx - lx) / Math.hypot(mx - lx, my - ly || 1);
              ctx.lineTo(bx + nx * jitter, by + ny * jitter);
            }
            ctx.lineTo(mx, my);
            ctx.stroke();
          }

          if (entangleAmt > 0.35) {
            // ✨ ENTANGLE: Sensual Lissajous / Bezier braided filaments fusing the two bodies
            ctx.strokeStyle = i % 2 === 0 ? "rgba(244,114,182,0.34)" : "rgba(45,212,191,0.34)";
            ctx.lineWidth = 1.6;
            ctx.beginPath();
            ctx.moveTo(lx, ly);
            const c1x = cx + Math.cos(tt * 0.9 + i * 1.6) * minR * 0.45;
            const c1y = cy + Math.sin(tt * 1.1 + i * 1.6) * minR * 0.45;
            const c2x = cx + Math.cos(-tt * 0.8 + i * 2.1) * minR * 0.45;
            const c2y = cy + Math.sin(-tt * 1.0 + i * 2.1) * minR * 0.45;
            ctx.bezierCurveTo(c1x, c1y, c2x, c2y, mx, my);
            ctx.stroke();
          }

          // Node halos
          ctx.fillStyle = "rgba(253,230,138,0.48)";
          ctx.beginPath();
          ctx.arc(lx, ly, 3.2, 0, Math.PI * 2);
          ctx.fill();

          ctx.fillStyle = "rgba(244,114,182,0.52)";
          ctx.beginPath();
          ctx.arc(mx, my, 2.8, 0, Math.PI * 2);
          ctx.fill();
        }

        // Rotating Lean 4 Sacred Proof Ring around the Hollow Center
        ctx.strokeStyle = "rgba(253,230,138,0.22)";
        ctx.lineWidth = 1;
        ctx.setLineDash([4, 8]);
        ctx.beginPath();
        ctx.arc(cx, cy, minR * (0.86 + 0.06 * Math.sin(tt * 0.8)), 0, Math.PI * 2);
        ctx.stroke();
        ctx.setLineDash([]);

        // Floating subtle theorem formula glyph orbiting the ring
        ctx.globalCompositeOperation = "source-over";
        ctx.font = "600 11px ui-monospace, SFMono-Regular, Menlo, monospace";
        ctx.fillStyle = "rgba(253,230,138,0.65)";
        ctx.textAlign = "center";
        ctx.fillText(matchup.formula, cx, cy + minR * 0.98 + 14);
      }

      raf = requestAnimationFrame(frame);
    };

    raf = requestAnimationFrame(frame);
    return () => {
      cancelAnimationFrame(raf);
      if (gl && prog) gl.deleteProgram(prog);
      if (gl && vbo) gl.deleteBuffer(vbo);
    };
  }, []);

  const matchup = MATCHUPS[roundIndex % MATCHUPS.length];

  return (
    <div
      ref={wrapRef}
      onPointerMove={(e) => {
        const r = e.currentTarget.getBoundingClientRect();
        stateRef.current.mouseX = ((e.clientX - r.left) / r.width) * 2 - 1;
        stateRef.current.mouseY = -(((e.clientY - r.top) / r.height) * 2 - 1);
      }}
      className={`relative w-full overflow-hidden bg-[#03050c] ${
        compact
          ? "aspect-video rounded-2xl border border-slate-700/80 shadow-2xl"
          : "h-[calc(100dvh-3.25rem)]"
      }`}
    >
      <canvas ref={glCanvasRef} className="absolute inset-0 h-full w-full block" />
      <canvas ref={fxCanvasRef} className="pointer-events-none absolute inset-0 h-full w-full block" />

      {/* Top Matchup Banner: Lean 4 Theorem vs. Mandelbrot Hotspot */}
      <div className="pointer-events-none absolute inset-x-4 top-4 z-20 flex flex-wrap items-center justify-between gap-2">
        <div className="inline-flex flex-wrap items-center gap-2 rounded-full border border-amber-300/35 bg-[#060a16]/78 px-3.5 py-1.5 font-mono text-[11px] backdrop-blur-md">
          <Sparkles size={12} className="text-amber-300 shrink-0" />
          <span className="text-amber-200 font-semibold">{matchup.theorem}</span>
          <span className="text-rose-400 font-bold">
            {mode === "clash" ? "⚔️" : mode === "entangle" ? "∞" : "⚔️∞"}
          </span>
          <span className="text-fuchsia-300">Mandelbrot · {matchup.mandelbrotZone}</span>
          <span className="hidden md:inline text-slate-500">|</span>
          <span className="hidden md:inline text-emerald-300/90">0 sorry</span>
        </div>

        <button
          type="button"
          onClick={() => setShowControls((s) => !s)}
          className="pointer-events-auto inline-flex items-center gap-1.5 rounded-full border border-slate-700/80 bg-[#060a16]/75 px-3 py-1.5 font-mono text-[11px] text-slate-200 backdrop-blur-md transition hover:border-cyan-400/60"
        >
          <SlidersHorizontal size={12} />
          {showControls ? "Hide Controls" : "Controls"}
        </button>
      </div>

      {/* Bottom Floating Control Bar */}
      {showControls && (
        <div className="absolute inset-x-4 bottom-4 z-20 mx-auto flex max-w-4xl flex-wrap items-center justify-between gap-2 rounded-2xl border border-slate-700/70 bg-[#060a16]/82 px-3.5 py-2.5 backdrop-blur-md shadow-2xl">
          <div className="flex flex-wrap items-center gap-1.5">
            <button
              type="button"
              onClick={() => setRunning((r) => !r)}
              className="inline-flex items-center gap-1.5 rounded-lg border border-slate-700 bg-slate-900/90 px-2.5 py-1.5 font-mono text-[11px] text-slate-100 hover:border-cyan-400/60"
            >
              {running ? <Pause size={13} /> : <Play size={13} />}
              {running ? "Pause" : "Resume"}
            </button>

            <button
              type="button"
              onClick={() => {
                setSeed((s) => Number((s + 1.618034).toFixed(4)));
                stateRef.current.t += 18.0;
              }}
              className="inline-flex items-center gap-1.5 rounded-lg border border-amber-300/50 bg-amber-300/15 px-2.5 py-1.5 font-mono text-[11px] text-amber-100 hover:bg-amber-300/25"
            >
              <Shuffle size={12} />
              Next Theorem
            </button>

            {/* Clash vs Entangle vs Hybrid Mode Switcher */}
            <div className="flex items-center gap-1 rounded-lg border border-slate-800 bg-slate-950/70 p-0.5 font-mono text-[10px]">
              <button
                type="button"
                onClick={() => setMode("clash")}
                className={`inline-flex items-center gap-1 rounded px-2 py-1 transition ${
                  mode === "clash"
                    ? "bg-rose-500/25 text-rose-200"
                    : "text-slate-400 hover:text-slate-200"
                }`}
              >
                <Swords size={11} />
                Clash
              </button>
              <button
                type="button"
                onClick={() => setMode("entangle")}
                className={`inline-flex items-center gap-1 rounded px-2 py-1 transition ${
                  mode === "entangle"
                    ? "bg-fuchsia-500/25 text-fuchsia-200"
                    : "text-slate-400 hover:text-slate-200"
                }`}
              >
                <Heart size={11} />
                Entangle
              </button>
              <button
                type="button"
                onClick={() => setMode("hybrid")}
                className={`inline-flex items-center gap-1 rounded px-2 py-1 transition ${
                  mode === "hybrid"
                    ? "bg-amber-400/25 text-amber-200"
                    : "text-slate-400 hover:text-slate-200"
                }`}
              >
                <Flame size={11} />
                Both
              </button>
            </div>

            {/* Pace */}
            <div className="flex items-center gap-1 rounded-lg border border-slate-800 bg-slate-950/70 p-0.5 font-mono text-[10px]">
              {(
                [
                  [0.6, "Slow"],
                  [1, "Flow"],
                  [1.75, "Frenzy"],
                ] as const
              ).map(([spd, lbl]) => (
                <button
                  key={lbl}
                  type="button"
                  onClick={() => setZoomSpeed(spd)}
                  className={`rounded px-2 py-1 transition ${
                    zoomSpeed === spd
                      ? "bg-cyan-400/20 text-cyan-200"
                      : "text-slate-400 hover:text-slate-200"
                  }`}
                >
                  {lbl}
                </button>
              ))}
            </div>
          </div>

          <div className="flex items-center gap-1.5">
            <button
              type="button"
              onClick={() => setSpheresOn((v) => !v)}
              className={`rounded-lg border px-2.5 py-1.5 font-mono text-[11px] transition ${
                spheresOn
                  ? "border-cyan-400/50 bg-cyan-400/15 text-cyan-200"
                  : "border-slate-700 bg-slate-900/80 text-slate-400"
              }`}
            >
              4 Spheres: {spheresOn ? "ON" : "OFF"}
            </button>

            <button
              type="button"
              onClick={toggleDrone}
              className={`inline-flex items-center gap-1.5 rounded-lg border px-2.5 py-1.5 font-mono text-[11px] transition ${
                droneOn
                  ? "border-emerald-400/50 bg-emerald-400/15 text-emerald-200"
                  : "border-slate-700 bg-slate-900/80 text-slate-300"
              }`}
            >
              {droneOn ? <Volume2 size={13} /> : <VolumeX size={13} />}
              Drone
            </button>

            <button
              type="button"
              onClick={toggleFullscreen}
              aria-label="Toggle Fullscreen"
              className="flex h-8 w-8 items-center justify-center rounded-lg border border-slate-700 bg-slate-900/80 text-slate-200 hover:border-cyan-400/60"
            >
              {isFullscreen ? <Minimize2 size={14} /> : <Maximize2 size={14} />}
            </button>
          </div>
        </div>
      )}
    </div>
  );
}
