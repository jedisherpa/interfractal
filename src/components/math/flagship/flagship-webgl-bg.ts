/**
 * Real-time WebGL2 Volumetric Glass, Sacred-Geometry Caustics & Fractal Nebula Engine
 * Powers the visionary Vipassana-stillness x hyperdimensional backdrop for The Hollow Center Theory.
 * Runs at native Retina DPR at 60fps directly on the viewer's GPU.
 */

const VS = `#version 300 es
in vec2 p;
void main() {
  gl_Position = vec4(p, 0.0, 1.0);
}`;

const FS = `#version 300 es
precision highp float;
out vec4 o;

uniform vec2 uRes;
uniform float uTime;      // narration time (0..797.3)
uniform float uClock;     // continuous smooth animation clock
uniform vec3 uRo, uFw, uRt, uUp;
uniform float uF;
uniform vec4 uSph[4];     // xyz center, w radius
uniform vec4 uCol[4];     // rgb color, a opacity
uniform float uHollow;    // hollow center lotus/singularity intensity
uniform float uSeam;      // overlap seam glow intensity
uniform float uMandala;   // sacred geometry / DMT lattice intensity (0..1)
uniform float uWarmth;    // warm temple gold vs cosmic indigo tint
uniform float uVortex;    // swirl / tunnel warp strength

float hash(vec3 p) {
  p = fract(p * 0.3183099 + 0.1);
  p *= 17.0;
  return fract(p.x * p.y * p.z * (p.x + p.y + p.z));
}

float noise(vec3 x) {
  vec3 i = floor(x), f = fract(x);
  f = f * f * (3.0 - 2.0 * f);
  return mix(
    mix(mix(hash(i + vec3(0,0,0)), hash(i + vec3(1,0,0)), f.x),
        mix(hash(i + vec3(0,1,0)), hash(i + vec3(1,1,0)), f.x), f.y),
    mix(mix(hash(i + vec3(0,0,1)), hash(i + vec3(1,0,1)), f.x),
        mix(hash(i + vec3(0,1,1)), hash(i + vec3(1,1,1)), f.x), f.y),
    f.z
  );
}

float fbm(vec3 p) {
  float s = 0.0, a = 0.5;
  for (int i = 0; i < 4; i++) {
    s += a * noise(p);
    p = p * 2.07 + vec3(13.1, 7.7, 5.3);
    a *= 0.5;
  }
  return s;
}

// Iridescent spectral palette (gold -> cyan -> violet -> emerald)
vec3 spectral(float t) {
  return 0.5 + 0.5 * cos(6.28318 * (vec3(0.0, 0.28, 0.58) + t));
}

// Sacred hyperdimensional kaleidoscope / stained-glass caustic field
vec3 sacredLattice(vec2 q, float clk, float strength) {
  if (strength < 0.01) return vec3(0.0);
  float r = length(q);
  float ang = atan(q.y, q.x);
  // 12-fold meditative rotational symmetry
  float seg = 6.2831853 / 12.0;
  float a = abs(mod(ang + clk * 0.05, seg) - seg * 0.5);
  vec2 p = vec2(cos(a), sin(a)) * r;

  // Recursive golden-ratio ring & filament folding
  float accum = 0.0;
  vec3 tint = vec3(0.0);
  vec2 z = p * (1.45 + 0.15 * sin(clk * 0.35));
  for (int i = 0; i < 4; i++) {
    z = abs(z) / max(0.18, dot(z, z)) - vec2(0.88, 0.62 + 0.08 * sin(clk * 0.4 + float(i)));
    float d = abs(length(z) - 0.52);
    float glow = exp(-d * 18.0) * (0.28 / float(i + 1));
    accum += glow;
    tint += spectral(float(i) * 0.22 + r * 0.45 - clk * 0.06) * glow;
  }
  // Gentle concentric breath rings
  float ring = exp(-abs(sin(r * 9.0 - clk * 0.8)) * 16.0) * exp(-r * 0.9) * 0.16;
  vec3 col = tint * 0.55 + vec3(1.0, 0.84, 0.48) * ring;
  // Fade gracefully near extreme edges & keep center readable
  float mask = smoothstep(0.08, 0.38, r) * smoothstep(1.95, 0.45, r);
  return col * strength * mask;
}

vec3 starLayer(vec3 d, float scale, float thr) {
  vec3 p = d * scale;
  vec3 ip = floor(p);
  float h = hash(ip);
  if (h < thr) return vec3(0.0);
  vec3 fp = fract(p) - 0.5 - (vec3(hash(ip + 1.0), hash(ip + 2.0), hash(ip + 3.0)) - 0.5) * 0.55;
  float r = length(fp);
  float b = smoothstep(0.16, 0.0, r) * pow((h - thr) / (1.0 - thr), 2.1);
  float tw = 0.78 + 0.22 * sin(uClock * 2.1 + h * 90.0);
  vec3 tint = mix(vec3(0.68, 0.86, 1.0), vec3(1.0, 0.88, 0.66), fract(h * 19.3));
  return tint * b * tw;
}

vec3 sky(vec3 rd, vec2 q) {
  // Subtle vortex twist in fluid/prism chapters
  float swirl = uVortex * 0.45 * exp(-length(q) * 0.8);
  float cs = cos(swirl), sn = sin(swirl);
  vec3 d = vec3(rd.x * cs - rd.y * sn, rd.x * sn + rd.y * cs, rd.z);

  float n1 = fbm(d * 2.4 + vec3(0.0, uClock * 0.015, -uClock * 0.01));
  float n2 = fbm(d * 4.6 - vec3(uClock * 0.012, 0.0, 2.3));
  vec3 base = mix(vec3(0.010, 0.016, 0.036), vec3(0.030, 0.020, 0.048), uWarmth * 0.5);
  base += vec3(0.022, 0.068, 0.135) * pow(n1, 2.1) * 0.9;
  base += vec3(0.095, 0.038, 0.145) * pow(n2, 2.5) * 0.75;
  base += vec3(0.15, 0.09, 0.03) * pow(n1 * n2, 2.0) * (0.45 + 0.85 * uWarmth);

  base += starLayer(rd, 85.0, 0.992) * 1.15;
  base += starLayer(rd, 175.0, 0.995) * 0.75;
  base += sacredLattice(q, uClock, uMandala);
  return base;
}

void main() {
  vec2 q = (gl_FragCoord.xy - 0.5 * uRes) / (0.5 * uRes.y);
  vec3 rd = normalize(uFw * uF + uRt * q.x + uUp * q.y);
  vec3 col = sky(rd, q);

  vec3 L1 = normalize(vec3(-0.48, 0.72, 0.52));
  vec3 L2 = normalize(vec3(0.62, -0.25, -0.68));
  float T1[4], T2[4], AAv[4];
  float frontOcc = 0.0;
  float tH = dot(-uRo, rd);

  // Raytrace 4 iridescent Fresnel glass spheres
  for (int i = 0; i < 4; i++) {
    T1[i] = 1e9; T2[i] = -1e9; AAv[i] = 0.0;
    vec3 c = uSph[i].xyz;
    float r = uSph[i].w;
    float a = uCol[i].a;
    if (a <= 0.003 || r <= 0.01) continue;
    vec3 oc = uRo - c;
    float b = dot(oc, rd);
    float disc = b * b - dot(oc, oc) + r * r;
    if (disc <= 0.0) continue;

    float sd = sqrt(disc);
    float t1 = -b - sd, t2 = -b + sd;
    if (t2 < 0.02) continue;
    T1[i] = max(t1, 0.0);
    T2[i] = t2;

    float dist = max(-b, 0.2);
    float hh = sqrt(max(r * r - disc, 0.0));
    float pxw = dist * 2.0 / (uRes.y * uF);
    float aa = clamp((r - hh) / (1.35 * pxw), 0.0, 1.0);
    AAv[i] = aa;

    vec3 n1 = normalize(uRo + rd * max(t1, 0.001) - c);
    vec3 n2 = normalize(uRo + rd * t2 - c);
    float inside = t1 < 0.0 ? 1.0 : 0.0;
    float fres = pow(1.0 - abs(dot(n1, rd)), 3.0) * (1.0 - inside);
    float fresBack = pow(1.0 - abs(dot(n2, rd)), 2.8);
    float spec1 = pow(max(dot(reflect(rd, n1), L1), 0.0), 75.0) * (1.0 - inside);
    float spec2 = pow(max(dot(reflect(rd, n1), L2), 0.0), 32.0) * 0.28 * (1.0 - inside);
    float chord = clamp((t2 - max(t1, 0.0)) / (2.0 * r), 0.0, 1.0);

    // Subtle iridescent oil-on-glass / DMT dispersion sheen on Fresnel rim
    vec3 irid = spectral(dot(n1, L1) * 0.6 + uClock * 0.07 + float(i) * 0.25);
    vec3 sc = mix(uCol[i].rgb, irid, 0.24 * fres * uMandala);
    vec3 add = sc * (1.05 * fres + 0.24 * fresBack + 0.11 * chord * chord)
             + vec3(1.0, 0.96, 0.88) * (spec1 * 1.15 + spec2);
    col = col * (1.0 - 0.11 * a * aa * chord) + add * a * aa;
    if (t1 > 0.0 && t1 < tH) frontOcc += a * 0.32;
  }

  // Luminous pairwise overlap seams
  if (uSeam > 0.005) {
    vec3 g = vec3(0.0);
    for (int i = 0; i < 4; i++) {
      for (int j = 0; j < 4; j++) {
        if (j <= i) continue;
        float ov = min(T2[i], T2[j]) - max(T1[i], T1[j]);
        if (ov > 0.0) {
          float w = min(uCol[i].a, uCol[j].a) * AAv[i] * AAv[j];
          vec3 mid = mix(uCol[i].rgb, uCol[j].rgb, 0.5);
          g += mid * (ov * 0.24 + smoothstep(0.08, 0.0, ov) * 0.12) * w;
        }
      }
    }
    col += g * uSeam;
  }

  // Breathing Vipassana Hollow Center: dark obsidian core + golden lotus event-ring + 8-ray diffraction star
  if (uHollow > 0.005 && tH > 0.05) {
    vec3 rel = uRo + rd * tH;
    float d = length(rel);
    float breath = 1.0 + 0.08 * sin(uClock * 1.15);
    float r0 = 0.045 * breath;
    float ring = exp(-pow((d - r0) / 0.0085, 2.0));
    float bloom = exp(-d * d / 0.036) * 0.34 + exp(-d * d / 0.28) * 0.09;
    float core = smoothstep(r0 * 0.96, r0 * 0.65, d);
    float vis = clamp(1.0 - frontOcc, 0.5, 1.0);
    col *= 1.0 - core * 0.94 * uHollow;
    col += vec3(1.0, 0.82, 0.44) * (ring * 1.35 + bloom) * uHollow * vis;

    float ax = abs(dot(rel, uRt)), ay = abs(dot(rel, uUp));
    float star = exp(-ay * ay / 0.000022) * exp(-ax * 1.7) + exp(-ax * ax / 0.000022) * exp(-ay * 1.7);
    col += vec3(1.0, 0.88, 0.58) * star * 0.22 * uHollow * vis;
  }

  // ACES Filmic Tone Mapping + subtle cinema vignette
  col = (col * (2.51 * col + 0.03)) / (col * (2.43 * col + 0.59) + 0.14);
  vec2 uv = gl_FragCoord.xy / uRes - 0.5;
  col *= 1.0 - 0.52 * dot(uv * vec2(1.0, 1.22), uv * vec2(1.0, 1.22));
  col = pow(clamp(col, 0.0, 1.0), vec3(1.0 / 1.06));
  o = vec4(col, 1.0);
}`;

type Vec3 = [number, number, number];
const sub = (a: Vec3, b: Vec3): Vec3 => [a[0] - b[0], a[1] - b[1], a[2] - b[2]];
const dot = (a: Vec3, b: Vec3) => a[0] * b[0] + a[1] * b[1] + a[2] * b[2];
const cross = (a: Vec3, b: Vec3): Vec3 => [
  a[1] * b[2] - a[2] * b[1],
  a[2] * b[0] - a[0] * b[2],
  a[0] * b[1] - a[1] * b[0],
];
const norm = (a: Vec3): Vec3 => {
  const l = Math.hypot(a[0], a[1], a[2]) || 1;
  return [a[0] / l, a[1] / l, a[2] / l];
};

// Regular tetrahedron vertices for the 4-sphere cover
const TET: Vec3[] = [
  norm([1, 1, 1]),
  norm([1, -1, -1]),
  norm([-1, 1, -1]),
  norm([-1, -1, 1]),
];
const SPH_RGB: [number, number, number][] = [
  [0.22, 0.74, 0.97], // U0 Cyan
  [0.20, 0.83, 0.60], // U1 Emerald
  [0.96, 0.62, 0.04], // U2 Gold
  [0.65, 0.54, 0.98], // U3 Violet
];

export type WebGLBackdrop = {
  render: (t: number, clk: number, w: number, h: number) => void;
  destroy: () => void;
};

export function createWebGLBackdrop(canvas: HTMLCanvasElement): WebGLBackdrop | null {
  const gl = canvas.getContext("webgl2", { antialias: false, alpha: false, powerPreference: "high-performance" });
  if (!gl) return null;

  const compile = (type: number, src: string) => {
    const sh = gl.createShader(type);
    if (!sh) return null;
    gl.shaderSource(sh, src);
    gl.compileShader(sh);
    if (!gl.getShaderParameter(sh, gl.COMPILE_STATUS)) {
      gl.deleteShader(sh);
      return null;
    }
    return sh;
  };

  const vs = compile(gl.VERTEX_SHADER, VS);
  const fs = compile(gl.FRAGMENT_SHADER, FS);
  if (!vs || !fs) return null;

  const prog = gl.createProgram();
  if (!prog) return null;
  gl.attachShader(prog, vs);
  gl.attachShader(prog, fs);
  gl.bindAttribLocation(prog, 0, "p");
  gl.linkProgram(prog);
  if (!gl.getProgramParameter(prog, gl.LINK_STATUS)) return null;

  const vbo = gl.createBuffer();
  gl.bindBuffer(gl.ARRAY_BUFFER, vbo);
  gl.bufferData(gl.ARRAY_BUFFER, new Float32Array([-1, -1, 3, -1, -1, 3]), gl.STATIC_DRAW);
  gl.enableVertexAttribArray(0);
  gl.vertexAttribPointer(0, 2, gl.FLOAT, false, 0, 0);

  const loc = (n: string) => gl.getUniformLocation(prog, n);
  const U = {
    res: loc("uRes"),
    time: loc("uTime"),
    clk: loc("uClock"),
    ro: loc("uRo"),
    fw: loc("uFw"),
    rt: loc("uRt"),
    up: loc("uUp"),
    F: loc("uF"),
    sph: loc("uSph"),
    col: loc("uCol"),
    hollow: loc("uHollow"),
    seam: loc("uSeam"),
    mandala: loc("uMandala"),
    warmth: loc("uWarmth"),
    vortex: loc("uVortex"),
  };

  const sphArr = new Float32Array(16);
  const colArr = new Float32Array(16);

  return {
    render(t: number, clk: number, w: number, h: number) {
      if (canvas.width !== w || canvas.height !== h) {
        canvas.width = w;
        canvas.height = h;
      }
      gl.viewport(0, 0, w, h);
      gl.useProgram(prog);

      // Choreograph camera & 4 glass spheres smoothly across all 7 chapters
      let dist = 4.6;
      let az = clk * 0.14;
      let el = 0.24 + Math.sin(clk * 0.18) * 0.08;
      let spread = 0.92;
      let radius = 1.06;
      let alpha = 0.42;
      let hollow = 0.85;
      let seam = 0.55;
      let mandala = 0.55;
      let warmth = 0.35;
      let vortex = 0.0;

      if (t < 109.79) {
        // Ch 1: Warm temple doorway -> subtle single sphere -> 4-sphere bloom at 68s+
        warmth = t < 40 ? 0.95 : 0.45;
        mandala = t < 68 ? 0.48 : 0.78;
        alpha = t < 68 ? 0.22 : 0.72;
        spread = t < 68 ? 0.12 : 0.94;
        hollow = t < 68 ? 0.35 : 1.0;
      } else if (t < 204.91) {
        // Ch 2: Staircase & Stone Arch -> 4 overlapping glass spheres
        warmth = t > 158 && t < 178 ? 0.85 : 0.3;
        mandala = 0.72;
        alpha = t > 176 ? 0.8 : 0.28;
        hollow = t > 176 ? 1.0 : 0.45;
        seam = t > 176 ? 0.75 : 0.25;
      } else if (t < 347.2) {
        // Ch 3: Cosmology — deep sapphire stillness + noise-canceling serenity
        dist = 4.2;
        warmth = 0.2;
        mandala = 0.62;
        alpha = 0.48;
        hollow = 0.75;
      } else if (t < 476.53) {
        // Ch 4: Fluids & Harbor Breakwaters — swirling bioluminescent vortex
        warmth = 0.15;
        mandala = 0.75;
        vortex = 1.0;
        alpha = 0.34;
        hollow = 0.65;
      } else if (t < 596.59) {
        // Ch 5: Module 47 — Golden guitar harmonics & River of Time
        warmth = 0.72;
        mandala = 0.85;
        alpha = 0.38;
        hollow = 0.8;
      } else if (t < 700.76) {
        // Ch 6: Prism & Three Piano Octaves — maximum iridescent DMT refraction
        warmth = 0.4;
        mandala = 1.0;
        vortex = 0.35;
        alpha = 0.56;
        seam = 0.8;
        hollow = 0.95;
      } else {
        // Ch 7: Nautical Chart & Open Ocean — deep meditative Vipassana clarity
        dist = 5.1;
        warmth = 0.55;
        mandala = 0.68;
        alpha = t > 780 ? 0.35 : 0.52;
        hollow = 0.9;
      }

      const ro: Vec3 = [
        Math.cos(el) * Math.sin(az) * dist,
        Math.sin(el) * dist,
        Math.cos(el) * Math.cos(az) * dist,
      ];
      const fw = norm(sub([0, 0, 0], ro));
      const rt = norm(cross(fw, [0, 1, 0]));
      const up = cross(rt, fw);

      // Sort 4 spheres far -> near for true glass compositing
      const items = TET.map((v, i) => {
        const c: Vec3 = [v[0] * spread, v[1] * spread, v[2] * spread];
        const d = Math.hypot(c[0] - ro[0], c[1] - ro[1], c[2] - ro[2]);
        return { c, r: radius, rgb: SPH_RGB[i], a: alpha, d };
      }).sort((a, b) => b.d - a.d);

      items.forEach((s, i) => {
        sphArr.set([s.c[0], s.c[1], s.c[2], s.r], i * 4);
        colArr.set([s.rgb[0], s.rgb[1], s.rgb[2], s.a], i * 4);
      });

      gl.uniform2f(U.res, w, h);
      gl.uniform1f(U.time, t);
      gl.uniform1f(U.clk, clk);
      gl.uniform3fv(U.ro, ro);
      gl.uniform3fv(U.fw, fw);
      gl.uniform3fv(U.rt, rt);
      gl.uniform3fv(U.up, up);
      gl.uniform1f(U.F, 1.75);
      gl.uniform4fv(U.sph, sphArr);
      gl.uniform4fv(U.col, colArr);
      gl.uniform1f(U.hollow, hollow);
      gl.uniform1f(U.seam, seam);
      gl.uniform1f(U.mandala, mandala);
      gl.uniform1f(U.warmth, warmth);
      gl.uniform1f(U.vortex, vortex);

      gl.drawArrays(gl.TRIANGLES, 0, 3);
    },
    destroy() {
      gl.deleteBuffer(vbo);
      gl.deleteProgram(prog);
      gl.deleteShader(vs);
      gl.deleteShader(fs);
    },
  };
}
