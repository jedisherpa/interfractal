import { useEffect, useRef } from "react";
import { createWebGLBackdrop, type WebGLBackdrop } from "./flagship-webgl-bg.ts";

type StageProps = {
  currentTime: number;
  isPlaying: boolean;
};

const clamp01 = (x: number) => Math.max(0, Math.min(1, x));
const smooth = (t: number, a: number, b: number) => {
  const x = clamp01((t - a) / Math.max(0.001, b - a));
  return x * x * (3 - 2 * x);
};
const band = (t: number, a: number, b: number, fade = 0.85) =>
  smooth(t, a, a + fade) * (1 - smooth(t, b - fade, b));
const lerp = (a: number, b: number, u: number) => a + (b - a) * u;

/* ---------- Luminous Optical-Bloom Drawing Primitives ---------- */
function glowStroke(
  ctx: CanvasRenderingContext2D,
  drawPath: () => void,
  color: string,
  coreWidth = 2.2,
  glowWidth = 10,
) {
  ctx.save();
  ctx.globalCompositeOperation = "lighter";
  ctx.lineCap = "round";
  ctx.lineJoin = "round";
  // Outer bloom
  ctx.strokeStyle = color;
  ctx.globalAlpha *= 0.22;
  ctx.lineWidth = glowWidth;
  drawPath();
  ctx.stroke();
  // Mid colored beam
  ctx.globalAlpha *= 2.8;
  ctx.lineWidth = coreWidth * 1.7;
  drawPath();
  ctx.stroke();
  // Razor-sharp bright core
  ctx.strokeStyle = "#ffffff";
  ctx.globalAlpha *= 0.72;
  ctx.lineWidth = Math.max(1, coreWidth * 0.65);
  drawPath();
  ctx.stroke();
  ctx.restore();
}

function drawLotusHalo(
  ctx: CanvasRenderingContext2D,
  x: number,
  y: number,
  r: number,
  petals: number,
  rot: number,
  color: string,
  alpha = 0.45,
) {
  ctx.save();
  ctx.globalCompositeOperation = "lighter";
  ctx.globalAlpha *= alpha;
  ctx.translate(x, y);
  ctx.rotate(rot);
  ctx.strokeStyle = color;
  ctx.lineWidth = 1.25;
  for (let i = 0; i < petals; i++) {
    const a = (i / petals) * Math.PI * 2;
    ctx.save();
    ctx.rotate(a);
    ctx.beginPath();
    ctx.ellipse(r * 0.52, 0, r * 0.52, r * 0.19, 0, 0, Math.PI * 2);
    ctx.stroke();
    ctx.restore();
  }
  ctx.restore();
}

function drawOrb(
  ctx: CanvasRenderingContext2D,
  x: number,
  y: number,
  r: number,
  color: string,
  intensity = 0.9,
) {
  ctx.save();
  ctx.globalCompositeOperation = "lighter";
  const g = ctx.createRadialGradient(x, y, 0, x, y, r * 2.2);
  g.addColorStop(0, "#ffffff");
  g.addColorStop(0.22, color);
  g.addColorStop(0.6, color.replace("rgb", "rgba").replace(")", ",0.22)") || "rgba(56,189,248,0.18)");
  g.addColorStop(1, "rgba(0,0,0,0)");
  ctx.globalAlpha *= intensity;
  ctx.fillStyle = g;
  ctx.beginPath();
  ctx.arc(x, y, r * 2.2, 0, Math.PI * 2);
  ctx.fill();
  ctx.restore();
}

function drawGlassRing(
  ctx: CanvasRenderingContext2D,
  x: number,
  y: number,
  r: number,
  color: string,
  lw = 2.2,
) {
  glowStroke(
    ctx,
    () => {
      ctx.beginPath();
      ctx.arc(x, y, r, 0, Math.PI * 2);
    },
    color,
    lw,
    lw * 4.5,
  );
}

function drawLabel(
  ctx: CanvasRenderingContext2D,
  text: string,
  x: number,
  y: number,
  color = "#f1f5f9",
  size = 15,
  align: CanvasTextAlign = "center",
) {
  ctx.save();
  ctx.font = `600 ${size}px ui-sans-serif, system-ui, -apple-system, sans-serif`;
  ctx.textAlign = align;
  ctx.textBaseline = "middle";
  ctx.shadowColor = "rgba(2,6,16,0.95)";
  ctx.shadowBlur = 10;
  ctx.fillStyle = color;
  ctx.fillText(text, x, y);
  ctx.restore();
}

function drawAnalogyPill(ctx: CanvasRenderingContext2D, text: string, x: number, y: number) {
  ctx.save();
  ctx.font = "600 11px ui-monospace, SFMono-Regular, monospace";
  const w = ctx.measureText(text).width + 28;
  ctx.fillStyle = "rgba(8,12,26,0.72)";
  ctx.strokeStyle = "rgba(253,230,138,0.55)";
  ctx.lineWidth = 1.2;
  ctx.shadowColor = "rgba(245,158,11,0.35)";
  ctx.shadowBlur = 14;
  ctx.beginPath();
  ctx.roundRect(x - w / 2, y - 13, w, 26, 13);
  ctx.fill();
  ctx.stroke();
  ctx.shadowBlur = 0;
  ctx.fillStyle = "#fde68a";
  ctx.textAlign = "center";
  ctx.textBaseline = "middle";
  ctx.fillText(text, x, y + 0.5);
  ctx.restore();
}

function drawLuminousPerson(
  ctx: CanvasRenderingContext2D,
  x: number,
  y: number,
  scale = 1,
  color = "#7dd3fc",
  walkPhase = 0,
) {
  ctx.save();
  ctx.translate(x, y);
  ctx.scale(scale, scale);
  // Subtle aura halo around head
  drawOrb(ctx, 0, -28, 7, color, 0.85);
  glowStroke(
    ctx,
    () => {
      const arm = Math.sin(walkPhase) * 9;
      const leg = Math.sin(walkPhase) * 11;
      ctx.beginPath();
      ctx.moveTo(0, -18);
      ctx.lineTo(0, 6);
      ctx.moveTo(-12, -8 + arm * 0.4);
      ctx.lineTo(0, -14);
      ctx.lineTo(12, -8 - arm * 0.4);
      ctx.moveTo(0, 6);
      ctx.lineTo(-7 + leg, 26);
      ctx.moveTo(0, 6);
      ctx.lineTo(7 - leg, 26);
    },
    color,
    2.4,
    9,
  );
  ctx.restore();
}

function drawAstronomer(ctx: CanvasRenderingContext2D, x: number, y: number, color = "#38bdf8") {
  ctx.save();
  ctx.translate(x, y);
  drawLuminousPerson(ctx, -28, 8, 0.92, "#cbd5e1", 0);
  glowStroke(
    ctx,
    () => {
      ctx.beginPath();
      ctx.moveTo(10, -4);
      ctx.lineTo(-4, 34);
      ctx.moveTo(10, -4);
      ctx.lineTo(24, 34);
      ctx.moveTo(10, -4);
      ctx.lineTo(10, 34);
    },
    "#94a3b8",
    1.8,
    6,
  );
  ctx.save();
  ctx.translate(10, -8);
  ctx.rotate(-0.48);
  const beam = ctx.createLinearGradient(28, 0, 155, 0);
  beam.addColorStop(0, "rgba(125,211,252,0.45)");
  beam.addColorStop(1, "rgba(56,189,248,0)");
  ctx.fillStyle = beam;
  ctx.beginPath();
  ctx.moveTo(26, -5);
  ctx.lineTo(155, -38);
  ctx.lineTo(155, 38);
  ctx.lineTo(26, 5);
  ctx.closePath();
  ctx.fill();
  glowStroke(
    ctx,
    () => {
      ctx.beginPath();
      ctx.roundRect(-16, -6, 44, 12, 4);
    },
    color,
    2,
    8,
  );
  ctx.restore();
  ctx.restore();
}

function drawEinsteinBadge(ctx: CanvasRenderingContext2D, x: number, y: number, clk: number) {
  ctx.save();
  ctx.translate(x, y);
  drawLotusHalo(ctx, 0, 0, 48, 8, clk * 0.25, "#fbbf24", 0.4);
  drawGlassRing(ctx, 0, 0, 34, "#fbbf24", 2);
  ctx.fillStyle = "rgba(226,232,240,0.9)";
  ctx.beginPath();
  ctx.arc(-18, -6, 9, 0, Math.PI * 2);
  ctx.arc(18, -6, 9, 0, Math.PI * 2);
  ctx.arc(-12, -16, 9, 0, Math.PI * 2);
  ctx.arc(12, -16, 9, 0, Math.PI * 2);
  ctx.arc(0, -19, 9, 0, Math.PI * 2);
  ctx.fill();
  ctx.fillStyle = "#fde68a";
  ctx.beginPath();
  ctx.arc(0, -2, 13, 0, Math.PI * 2);
  ctx.fill();
  ctx.fillStyle = "#ffffff";
  ctx.beginPath();
  ctx.ellipse(0, 5, 8.5, 3.2, 0, 0, Math.PI * 2);
  ctx.fill();
  drawLabel(ctx, "Einstein's Gravity", 0, 52, "#fde68a", 13);
  ctx.restore();
}

/* ---------- Plain-English Story Captions (Synced to v4 Timestamps, Zero Formulas) ---------- */
const STORY_CAPTIONS: readonly { s: number; e: number; title: string; line: string }[] = [
  { s: 0, e: 6.6, title: "Welcome Inside", line: "Come on in. Settle in for a moment — let's explore something unusual." },
  { s: 6.6, e: 25.2, title: "The Hidden Habit of Mind", line: "One flat master map, one universal ruler, one central anchor holding everything together." },
  { s: 25.2, e: 40.4, title: "Real-World Analogy · The Orange Peel", line: "Press a curved orange peel flat onto a table, and its edges inevitably rip and tear." },
  { s: 40.4, e: 54.0, title: "Cosmology Fractures", line: "Quantum energy towers 120 orders of magnitude above the calm universe astronomers observe." },
  { s: 54.0, e: 61.8, title: "Fluids Twist into Turbulence", line: "Smooth currents curl into subtle three-dimensional swirls." },
  { s: 61.8, e: 67.8, title: "A Single Master Key", line: "Leaving one master key in one place leaves it sitting there, waiting to be stolen." },
  { s: 67.8, e: 86.2, title: "The Hollow Center Theory", line: "Overlapping local neighborhoods held in mutual balance around a proved empty core." },
  { s: 86.2, e: 109.8, title: "Machine-Checked Library", line: "Four open repositories · 178 Lean 4 files · 3,900 verified theorems · zero gaps." },
  { s: 109.8, e: 135.5, title: "The Staircase of Symmetries", line: "Three ascending steps of spheres rising to an eight-dimensional system that preserves scale." },
  { s: 135.5, e: 159.1, title: "Carving Away the Core", line: "Splitting cleanly into a 4D stage for space & time and an inner room for forces & matter." },
  { s: 159.1, e: 177.0, title: "Real-World Analogy · The Roman Stone Arch", line: "No central pillar — every stone leans against its neighbors around an open doorway." },
  { s: 177.0, e: 204.9, title: "Four Overlapping Spheres", line: "Pairs pass information, trios meet — yet no point can stand inside all four at once." },
  { s: 204.9, e: 235.9, title: "Scaling Up to the Cosmos", line: "Thirty-six verified theorems show what happens when we stop demanding one global ruler." },
  { s: 235.9, e: 256.0, title: "Real-World Analogy · Noise-Canceling Headphones", line: "Each earcup plays a local mirror wave right where airport roar arrives, leaving calm stillness." },
  { s: 256.0, e: 284.0, title: "Cooling Phase Transitions", line: "Quarks lock into protons & neutrons while surges cancel inside U0 — unaffected by neighbors." },
  { s: 284.0, e: 316.0, title: "Calm Sky & Steady Orbits", line: "Opposing flows cancel — zero cosmic walls, Einstein's gravity holds, planets orbit steadily." },
  { s: 316.0, e: 347.2, title: "Gentle Horizon Expansion", line: "Only a tiny dark-energy expansion survives, matching what astronomers measure today." },
  { s: 347.2, e: 377.5, title: "Stress-Tested in Turbulent Fluids", line: "Over 119,000 lines of verified proofs inside swirling three-dimensional fluid flow." },
  { s: 377.5, e: 410.6, title: "Theorem 91 · Harbor Breakwaters", line: "Like rough ocean swells calming behind stone breakwaters, ripples fade 4× and 16× per shell." },
  { s: 410.6, e: 438.0, title: "Uniform Sky & Weaving Fluid Layers", line: "The same silencing calms our night sky; three fluid layers weave without colliding." },
  { s: 438.0, e: 476.5, title: "Real-World Analogy · Compass Around the Earth", line: "Carry a compass around a curved globe and it returns rotated — fluid parcels twist 9.409°." },
  { s: 476.5, e: 500.3, title: "Module 47 · The Newest Bridge", line: "Theorems 145–147: drafted with zero skipped steps, awaiting local compilation." },
  { s: 500.3, e: 545.2, title: "Theorem 145 · The Plucked Guitar String", line: "Like a guitar string singing only in whole standing waves, action shifts in indivisible steps." },
  { s: 545.2, e: 567.6, title: "Theorem 146 · Riverbank & Current", line: "A hiker strolls back and forth along the bank while a boat drifts strictly downstream." },
  { s: 567.6, e: 596.6, title: "Why Time Exists", line: "An all-space world breaks down; reality holds together only when time creates light cones." },
  { s: 596.6, e: 635.9, title: "Theorem 147 · Sunlight & Crystal Prism", line: "Like white sunlight through a glass prism, symmetry splits cleanly into two non-mixing worlds." },
  { s: 635.9, e: 656.0, title: "Leptons vs. Three-Color Quarks", line: "Electrons & neutrinos pass untouched; three-color quarks bind every atomic nucleus intact." },
  { s: 656.0, e: 700.8, title: "Real-World Analogy · Three Piano Octaves", line: "The same chord repeats across three ascending octaves — three bordering seams, 48 states." },
  { s: 700.8, e: 739.8, title: "The Complete Eight-Track Library", line: "178 Lean 4 files · 3,900 verified theorems · Module 47 drafted and awaiting compile." },
  { s: 739.8, e: 779.6, title: "Real-World Analogy · Nautical Chart & Open Ocean", line: "Surveyed harbors inside the chart; open sea beyond the horizon marked honestly ahead." },
  { s: 779.6, e: 799.0, title: "Inspect It for Yourself", line: "Every file, theorem, and audit is open at math.paulcooper.ai." },
];

function getStoryCaption(t: number) {
  for (const c of STORY_CAPTIONS) {
    if (t >= c.s && t < c.e) return c;
  }
  return STORY_CAPTIONS[STORY_CAPTIONS.length - 1];
}

/* ============================================================================
 * VISIONARY 60FPS WEBGL2 + RETINA BLOOM ENTITY & ANALOGY STAGE
 * ========================================================================== */
export function FlagshipStoryStage({ currentTime, isPlaying }: StageProps) {
  const glCanvasRef = useRef<HTMLCanvasElement | null>(null);
  const fxCanvasRef = useRef<HTMLCanvasElement | null>(null);
  const timeRef = useRef(currentTime);
  const playingRef = useRef(isPlaying);
  const animClockRef = useRef(0);

  timeRef.current = currentTime;
  playingRef.current = isPlaying;

  useEffect(() => {
    const glCanvas = glCanvasRef.current;
    const fxCanvas = fxCanvasRef.current;
    if (!glCanvas || !fxCanvas) return;

    const webgl: WebGLBackdrop | null = createWebGLBackdrop(glCanvas);
    let raf = 0;
    let lastTs = performance.now();

    const draw = (now: number) => {
      const dt = Math.min(0.05, (now - lastTs) / 1000);
      lastTs = now;
      animClockRef.current += playingRef.current ? dt : dt * 0.4;

      const t = timeRef.current;
      const clk = animClockRef.current;
      const dpr = Math.min(2, window.devicePixelRatio || 1);
      const W = 1280;
      const H = 720;

      // 1. Render real-time WebGL2 volumetric glass + sacred-geometry DMT/Vipassana backdrop
      if (webgl) {
        webgl.render(t, clk, 960, 540);
      }

      // 2. Render Retina 2x additive-bloom visionary entities, analogies & animated verbs
      const ctx = fxCanvas.getContext("2d");
      if (ctx) {
        if (fxCanvas.width !== W * dpr || fxCanvas.height !== H * dpr) {
          fxCanvas.width = W * dpr;
          fxCanvas.height = H * dpr;
        }
        ctx.setTransform(dpr, 0, 0, dpr, 0, 0);
        ctx.clearRect(0, 0, W, H);

        // Fallback deep obsidian if WebGL2 unavailable
        if (!webgl) {
          ctx.fillStyle = "#040710";
          ctx.fillRect(0, 0, W, H);
        }

        // Ambient drifting golden luminous pollen / meditative breath particles
        ctx.save();
        ctx.globalCompositeOperation = "lighter";
        for (let i = 0; i < 28; i++) {
          const px = ((i * 157.7 + clk * (8 + (i % 5) * 3)) % (W + 40)) - 20;
          const py = ((i * 89.3 + Math.sin(clk * 0.7 + i) * 28) % (H - 120)) + 40;
          const a = 0.12 + 0.18 * (0.5 + 0.5 * Math.sin(clk * 1.8 + i * 1.7));
          ctx.fillStyle = i % 3 === 0 ? `rgba(253,230,138,${a})` : `rgba(125,211,252,${a})`;
          ctx.beginPath();
          ctx.arc(px, py, 1.3 + (i % 3) * 0.6, 0, Math.PI * 2);
          ctx.fill();
        }
        ctx.restore();

        /* ================================================================
         * SCENE 1 (0 – 109.79s)
         * ============================================================== */
        if (t < 109.79) {
          // 0–7.5s: Luminous Temple Doorway opening with radiant golden light
          const doorA = band(t, 0, 7.6, 0.9);
          if (doorA > 0.01) {
            ctx.save();
            ctx.globalAlpha = doorA;
            const open = smooth(t, 0.5, 4.6);
            const gx = W / 2;
            const gy = H * 0.45;
            drawLotusHalo(ctx, gx, gy, 155 * (0.5 + 0.5 * open), 12, clk * 0.12, "#fbbf24", 0.32);
            const spill = ctx.createRadialGradient(gx, gy, 8, gx, gy, 280 * (0.35 + 0.65 * open));
            spill.addColorStop(0, "rgba(254,243,199,0.52)");
            spill.addColorStop(0.45, "rgba(245,158,11,0.18)");
            spill.addColorStop(1, "rgba(0,0,0,0)");
            ctx.fillStyle = spill;
            ctx.beginPath();
            ctx.arc(gx, gy, 280, 0, Math.PI * 2);
            ctx.fill();
            glowStroke(
              ctx,
              () => {
                ctx.beginPath();
                ctx.roundRect(gx - 74, gy - 118, 148, 214, [74, 74, 6, 6]);
              },
              "#fde68a",
              2.6,
              12,
            );
            drawLuminousPerson(ctx, gx + 14, gy + 44, 1.15, "#fde68a", Math.sin(clk * 2) * 0.3);
            drawLabel(ctx, "The Hollow Center Theory", gx, gy - 152, "#fef3c7", 30);
            ctx.restore();
          }

          // 6.6–25.8s: Crystalline Flat Master Map + Golden Ruler + Glowing Anchor
          const mapA = band(t, 6.6, 26.2, 0.9);
          if (mapA > 0.01) {
            ctx.save();
            ctx.globalAlpha = mapA;
            const mx = W / 2;
            const my = H * 0.44;
            glowStroke(
              ctx,
              () => {
                ctx.beginPath();
                ctx.roundRect(mx - 235, my - 125, 470, 250, 16);
              },
              "#38bdf8",
              2,
              10,
            );
            ctx.strokeStyle = "rgba(56,189,248,0.22)";
            ctx.lineWidth = 1;
            for (let x = -180; x <= 180; x += 45) {
              ctx.beginPath();
              ctx.moveTo(mx + x, my - 118);
              ctx.lineTo(mx + x, my + 118);
              ctx.stroke();
            }
            for (let y = -80; y <= 80; y += 40) {
              ctx.beginPath();
              ctx.moveTo(mx - 225, my + y);
              ctx.lineTo(mx + 225, my + y);
              ctx.stroke();
            }
            if (t > 14.5) {
              glowStroke(
                ctx,
                () => {
                  ctx.beginPath();
                  ctx.rect(mx - 175, my - 106, 350, 18);
                },
                "#fbbf24",
                1.6,
                8,
              );
              drawLabel(ctx, "One Universal Ruler", mx, my - 140, "#fde68a", 14);
            }
            if (t > 20) {
              drawLotusHalo(ctx, mx, my + 12, 46, 8, -clk * 0.3, "#fbbf24", 0.45);
              drawOrb(ctx, mx, my + 12, 12, "#fbbf24", 0.95);
              drawLabel(ctx, "One Central Anchor", mx, my + 64, "#fde68a", 15);
            }
            ctx.restore();
          }

          // 25.2–40.4s: VISIONARY ANALOGY — Translucent 3D Glowing Orange Peel Pressed Flat & Tearing into Amber Shards
          const orgA = band(t, 25.2, 41.0, 0.9);
          if (orgA > 0.01) {
            ctx.save();
            ctx.globalAlpha = orgA;
            const press = smooth(t, 29.0, 36.0);
            drawAnalogyPill(ctx, "REAL-WORLD ANALOGY · CURVED ORANGE PEEL", W / 2, 126);
            const ox = W / 2;
            const oy = 338 + press * 26;
            const rx = lerp(104, 188, press);
            const ry = lerp(104, 54, press);
            // Glowing meridian ribs of the orange sphere flattening
            for (let m = -3; m <= 3; m++) {
              const frac = m / 3.5;
              glowStroke(
                ctx,
                () => {
                  ctx.beginPath();
                  ctx.ellipse(ox, oy, Math.abs(rx * Math.cos(frac)), ry, 0, 0, Math.PI * 2);
                },
                press > 0.55 ? "#fb7185" : "#fb923c",
                1.4,
                6,
              );
            }
            glowStroke(
              ctx,
              () => {
                ctx.beginPath();
                ctx.ellipse(ox, oy, rx, ry, 0, 0, Math.PI * 2);
              },
              press > 0.55 ? "#fb7185" : "#fbbf24",
              2.6,
              12,
            );
            // Radiant crimson fracture bolts tearing inward from the edges
            if (press > 0.32) {
              const tear = (press - 0.32) / 0.68;
              for (const ang of [-2.6, -1.9, -0.7, 0.4, 1.3, 2.3]) {
                const ex = ox + Math.cos(ang) * rx;
                const ey = oy + Math.sin(ang) * ry;
                const ix = ox + Math.cos(ang) * rx * (1 - 0.55 * tear);
                const iy = oy + Math.sin(ang) * ry * (1 - 0.55 * tear);
                glowStroke(
                  ctx,
                  () => {
                    ctx.beginPath();
                    ctx.moveTo(ex, ey);
                    ctx.lineTo((ex + ix) / 2 + Math.sin(ang * 5) * 10, (ey + iy) / 2);
                    ctx.lineTo(ix, iy);
                  },
                  "#fb7185",
                  2.4,
                  11,
                );
              }
              drawLabel(ctx, "Edges Rip & Fracture When Forced Flat", ox, 466, "#fda4af", 15);
            } else {
              drawLabel(ctx, "Curved Orange Peel Pressed Flat", ox, 466, "#fdba74", 15);
            }
            ctx.restore();
          }

          // 40.4–54s: Blazing 120-Order Solar Super-Flare vs Serene Sapphire Cosmos & Astronomer
          const cosA = band(t, 40.4, 54.6, 0.85);
          if (cosA > 0.01) {
            ctx.save();
            ctx.globalAlpha = cosA;
            const pulse = 1 + 0.08 * Math.sin(clk * 7);
            drawLotusHalo(ctx, 430, 325, 138 * pulse, 16, clk * 0.4, "#fb7185", 0.55);
            drawOrb(ctx, 430, 325, 62 * pulse, "#fb7185", 0.95);
            drawLabel(ctx, "Predicted Quantum Energy", 430, 172, "#fda4af", 16);
            drawLabel(ctx, "120 orders of magnitude too large", 430, 472, "#fda4af", 13);
            drawGlassRing(ctx, 845, 290, 66, "#38bdf8", 2.4);
            drawAstronomer(ctx, 795, 392, "#38bdf8");
            drawLabel(ctx, "Calm Universe Observed", 845, 172, "#7dd3fc", 16);
            ctx.restore();
          }

          // 54–61.8s: Bioluminescent Fluid Ribbons Twisting into Turbulence
          const fluA = band(t, 54.0, 62.4, 0.8);
          if (fluA > 0.01) {
            ctx.save();
            ctx.globalAlpha = fluA;
            const twist = smooth(t, 55.5, 60.5);
            for (let row = -2; row <= 2; row++) {
              glowStroke(
                ctx,
                () => {
                  ctx.beginPath();
                  for (let s = 0; s <= 80; s++) {
                    const u = s / 80;
                    const x = 320 + u * 640;
                    const swirlZone = smooth(u, 0.35, 0.85) * twist;
                    const y =
                      330 +
                      row * 34 +
                      Math.sin(u * 14 - clk * 4 + row) * (5 + 36 * swirlZone) +
                      Math.cos(u * 9 + clk * 3) * 20 * swirlZone;
                    if (s === 0) ctx.moveTo(x, y);
                    else ctx.lineTo(x, y);
                  }
                },
                row % 2 === 0 ? "#38bdf8" : "#34d399",
                2.2,
                9,
              );
            }
            drawLabel(ctx, "Smooth Currents", 420, 195, "#7dd3fc", 16);
            drawLabel(ctx, "Swirling Turbulence", 830, 195, "#6ee7b7", 16);
            ctx.restore();
          }

          // 61.8–68.2s: Glowing Golden Skeleton Key in Crystal Vault + Reaching Crimson Tendril
          const keyA = band(t, 61.8, 68.5, 0.8);
          if (keyA > 0.01) {
            ctx.save();
            ctx.globalAlpha = keyA;
            const reach = smooth(t, 63.2, 67.2);
            drawLotusHalo(ctx, 640, 330, 76, 8, clk * 0.3, "#fbbf24", 0.35);
            glowStroke(
              ctx,
              () => {
                ctx.beginPath();
                ctx.arc(616, 330, 14, 0, Math.PI * 2);
                ctx.moveTo(630, 330);
                ctx.lineTo(676, 330);
                ctx.moveTo(658, 330);
                ctx.lineTo(658, 344);
                ctx.moveTo(670, 330);
                ctx.lineTo(670, 348);
              },
              "#fbbf24",
              3,
              13,
            );
            const hx = lerp(910, 692, reach);
            glowStroke(
              ctx,
              () => {
                ctx.beginPath();
                ctx.moveTo(940, 300);
                ctx.quadraticCurveTo(820, 340, hx, 328);
              },
              "#fb7185",
              3.2,
              14,
            );
            drawLabel(ctx, "Single Master Key · Waiting to Be Stolen", 640, 225, "#fda4af", 16);
            ctx.restore();
          }

          // 67.8–109.79s: WebGL2 4-Sphere Glass World takes center stage + 4 Floating Library Stat Pills
          const libA = smooth(t, 86.2, 89.5);
          if (libA > 0.01) {
            ctx.save();
            ctx.globalAlpha = libA;
            const countProg = smooth(t, 89, 102);
            const cards = [
              { label: "Open Repositories", val: Math.round(4 * countProg), col: "#38bdf8" },
              { label: "Lean 4 Files", val: Math.round(178 * countProg), col: "#34d399" },
              { label: "Lines of Code", val: Math.round(165938 * countProg).toLocaleString(), col: "#fbbf24" },
              { label: "Verified Theorems", val: Math.round(3900 * countProg).toLocaleString(), col: "#a78bfa" },
            ];
            cards.forEach((card, idx) => {
              const bx = 340 + idx * 200;
              const by = 114;
              ctx.fillStyle = "rgba(7,13,26,0.78)";
              ctx.strokeStyle = card.col;
              ctx.lineWidth = 1.4;
              ctx.beginPath();
              ctx.roundRect(bx - 82, by - 32, 164, 64, 12);
              ctx.fill();
              ctx.stroke();
              drawLabel(ctx, String(card.val), bx, by - 7, card.col, 21);
              drawLabel(ctx, card.label, bx, by + 17, "#cbd5e1", 11);
            });
            ctx.restore();
          }
        }

        /* ================================================================
         * SCENE 2 (109.79 – 204.91s)
         * ============================================================== */
        else if (t < 204.91) {
          // 109.8–136s: Ascending Sacred Hopf-Torus Staircase
          const stairA = band(t, 109.79, 136.5, 0.9);
          if (stairA > 0.01) {
            ctx.save();
            ctx.globalAlpha = stairA;
            const climb = smooth(t, 114, 130);
            const steps = [
              { x: 405, y: 425, r: 44, col: "#38bdf8", lbl: "Step 1" },
              { x: 575, y: 340, r: 58, col: "#34d399", lbl: "Step 2" },
              { x: 775, y: 248, r: 78, col: "#fbbf24", lbl: "Step 3 · 8D Symmetry" },
            ];
            steps.forEach((st, i) => {
              const show = smooth(climb, i * 0.25, i * 0.25 + 0.35);
              if (show > 0.01) {
                ctx.save();
                ctx.globalAlpha *= show;
                drawLotusHalo(ctx, st.x, st.y, st.r * 1.15, (i + 2) * 4, clk * (0.35 - i * 0.08), st.col, 0.55);
                drawGlassRing(ctx, st.x, st.y, st.r, st.col, 2.2);
                drawLabel(ctx, st.lbl, st.x, st.y - st.r - 22, st.col, 14);
                ctx.restore();
              }
            });
            ctx.restore();
          }

          // 135.5–159.5s: Carving the Core -> 4D Amphitheater Stage + Jeweled Inner Sanctum
          const splitA = band(t, 135.5, 160.0, 0.9);
          if (splitA > 0.01) {
            ctx.save();
            ctx.globalAlpha = splitA;
            const split = smooth(t, 139, 147);
            const lx = lerp(W / 2, 430, split);
            const rx = lerp(W / 2, 850, split);
            glowStroke(
              ctx,
              () => {
                ctx.beginPath();
                ctx.roundRect(lx - 140, 225, 280, 190, 18);
              },
              "#38bdf8",
              2.2,
              10,
            );
            drawLabel(ctx, "4D Stage · Space & Time", lx, 255, "#7dd3fc", 15);
            drawLuminousPerson(ctx, lx + Math.sin(clk * 2) * 55, 345, 0.95, "#7dd3fc", clk * 5);
            if (split > 0.1) {
              ctx.save();
              ctx.globalAlpha *= split;
              drawLotusHalo(ctx, rx, 320, 112, 12, clk * 0.25, "#a78bfa", 0.55);
              drawGlassRing(ctx, rx, 320, 96, "#a78bfa", 2.4);
              drawLabel(ctx, "Compact Inner Room · Forces & Matter", rx, 198, "#c4b5fd", 15);
              ctx.restore();
            }
            ctx.restore();
          }

          // 159.1–177.5s: VISIONARY ANALOGY — Monumental Glowing Roman Stone Arch with Golden Light Rivers
          const archA = band(t, 159.1, 178.0, 0.9);
          if (archA > 0.01) {
            ctx.save();
            ctx.globalAlpha = archA;
            drawAnalogyPill(ctx, "REAL-WORLD ANALOGY · ROMAN STONE ARCH", W / 2, 125);
            const ax = W / 2;
            const ay = 378;
            const R = 152;
            drawLotusHalo(ctx, ax, ay - 20, 120, 12, clk * 0.08, "#fde68a", 0.2);
            const nStones = 9;
            for (let i = 0; i < nStones; i++) {
              const a0 = Math.PI + (i / nStones) * Math.PI;
              const a1 = Math.PI + ((i + 1) / nStones) * Math.PI;
              const isKey = i === 4;
              glowStroke(
                ctx,
                () => {
                  ctx.beginPath();
                  ctx.arc(ax, ay, R + 24, a0 + 0.025, a1 - 0.025);
                  ctx.arc(ax, ay, R - 24, a1 - 0.025, a0 + 0.025, true);
                  ctx.closePath();
                },
                isKey ? "#fbbf24" : "#94a3b8",
                isKey ? 2.6 : 1.8,
                isKey ? 12 : 7,
              );
            }
            // Streams of golden force flowing stone-to-stone around the empty doorway
            for (let k = 0; k < 3; k++) {
              const u = (clk * 0.45 + k * 0.33) % 1;
              const aL = Math.PI * 1.5 - u * Math.PI * 0.48;
              const aR = Math.PI * 1.5 + u * Math.PI * 0.48;
              drawOrb(ctx, ax + Math.cos(aL) * R, ay + Math.sin(aL) * R, 7, "#fde68a", 0.95);
              drawOrb(ctx, ax + Math.cos(aR) * R, ay + Math.sin(aR) * R, 7, "#fde68a", 0.95);
            }
            drawLuminousPerson(ctx, ax + Math.sin(clk * 1.4) * 38, ay + 64, 1.08, "#7dd3fc", clk * 3.6);
            drawLabel(ctx, "Open Empty Space · No Central Pillar", ax, ay - 16, "#fde68a", 15);
            ctx.restore();
          }

          // 177.0–204.91s: Pure WebGL2 4-Sphere Glass World + Golden Seam Pulses
          const s2Four = smooth(t, 177.0, 180.0);
          if (s2Four > 0.01) {
            ctx.save();
            ctx.globalAlpha = s2Four;
            drawLotusHalo(ctx, W / 2, H / 2, 185, 12, clk * 0.1, "#fde68a", 0.22);
            drawLabel(ctx, "Every Pair & Trio Overlaps · Center Provably Empty", W / 2, 130, "#fde68a", 16);
            ctx.restore();
          }
        }

        /* ================================================================
         * SCENE 3 (204.91 – 347.2s)
         * ============================================================== */
        else if (t < 347.2) {
          // 235.9–256.5s: VISIONARY ANALOGY — Iridescent Acoustic-Mandala Noise-Canceling Headphones
          const hpA = band(t, 235.9, 257.0, 0.9);
          if (hpA > 0.01) {
            ctx.save();
            ctx.globalAlpha = hpA;
            drawAnalogyPill(ctx, "REAL-WORLD ANALOGY · NOISE-CANCELING HEADPHONES", W / 2, 125);
            const hx = W / 2;
            const hy = 330;
            // Crimson roar waves + exact mirror gold waves annihilating into emerald silence
            glowStroke(
              ctx,
              () => {
                ctx.beginPath();
                for (let s = 0; s <= 55; s++) {
                  const u = s / 55;
                  const x = 285 + u * 270;
                  const y = hy - 34 + Math.sin(u * 22 - clk * 9) * 28;
                  if (s === 0) ctx.moveTo(x, y);
                  else ctx.lineTo(x, y);
                }
              },
              "#fb7185",
              2.6,
              11,
            );
            glowStroke(
              ctx,
              () => {
                ctx.beginPath();
                for (let s = 0; s <= 55; s++) {
                  const u = s / 55;
                  const x = 285 + u * 270;
                  const y = hy + 34 - Math.sin(u * 22 - clk * 9) * 28;
                  if (s === 0) ctx.moveTo(x, y);
                  else ctx.lineTo(x, y);
                }
              },
              "#fbbf24",
              2.6,
              11,
            );
            // Luminous headphone earcup & headband
            glowStroke(
              ctx,
              () => {
                ctx.beginPath();
                ctx.arc(hx + 28, hy, 78, -Math.PI * 0.86, -Math.PI * 0.14);
              },
              "#cbd5e1",
              5,
              14,
            );
            glowStroke(
              ctx,
              () => {
                ctx.beginPath();
                ctx.roundRect(hx - 62, hy - 48, 36, 96, 18);
              },
              "#38bdf8",
              2.8,
              12,
            );
            // Vipassana-still emerald silence beam inside ear
            glowStroke(
              ctx,
              () => {
                ctx.beginPath();
                ctx.moveTo(hx - 14, hy);
                ctx.lineTo(940, hy);
              },
              "#34d399",
              3.2,
              14,
            );
            drawLabel(ctx, "Roaring Airport Noise", 410, 240, "#fda4af", 14);
            drawLabel(ctx, "Local Mirror Wave", 410, 420, "#fde68a", 14);
            drawLabel(ctx, "Calm Stillness Inside Your Ear", 815, hy - 32, "#6ee7b7", 15);
            ctx.restore();
          }

          // 256–285s: 3 Luminous Quarks Spiraling into Crystalline Proton Core
          const qA = band(t, 256.0, 285.5, 0.9);
          if (qA > 0.01) {
            ctx.save();
            ctx.globalAlpha = qA;
            const lock = smooth(t, 268, 275);
            const qCols = ["#fb7185", "#34d399", "#38bdf8"];
            drawLotusHalo(ctx, W / 2, 330, 82, 9, clk * 0.5, "#fde68a", 0.45 * lock);
            for (let k = 0; k < 3; k++) {
              const a = clk * 2.4 + (k * Math.PI * 2) / 3;
              const dist = lerp(108, 26, lock);
              drawOrb(ctx, W / 2 + Math.cos(a) * dist, 330 + Math.sin(a) * dist, 13, qCols[k], 1);
            }
            drawLabel(ctx, "Quarks Lock into Protons & Neutrons Inside Calm U0", W / 2, 460, "#fde68a", 15);
            ctx.restore();
          }

          // 284–316s: Einstein's Gravity + Luminous Orbiting Planets
          const einOrb = band(t, 284.0, 317.0, 0.9);
          if (einOrb > 0.01) {
            ctx.save();
            ctx.globalAlpha = einOrb;
            const showEin = smooth(t, 300, 305);
            if (showEin > 0.05) {
              ctx.save();
              ctx.globalAlpha *= showEin;
              drawEinsteinBadge(ctx, 370, 330, clk);
              const sx = 720;
              const sy = 330;
              drawOrb(ctx, sx, sy, 26, "#fbbf24", 1);
              [
                { rx: 95, ry: 50, spd: 1.4, col: "#38bdf8", r: 7 },
                { rx: 152, ry: 82, spd: 0.95, col: "#34d399", r: 9 },
                { rx: 210, ry: 112, spd: 0.65, col: "#a78bfa", r: 10 },
              ].forEach((o, idx) => {
                glowStroke(
                  ctx,
                  () => {
                    ctx.beginPath();
                    ctx.ellipse(sx, sy, o.rx, o.ry, 0, 0, Math.PI * 2);
                  },
                  o.col,
                  1.2,
                  5,
                );
                const a = clk * o.spd + idx * 2;
                drawOrb(ctx, sx + Math.cos(a) * o.rx, sy + Math.sin(a) * o.ry, o.r, o.col, 1);
              });
              drawLabel(ctx, "Planets Trace Steady Orbits", sx, 475, "#7dd3fc", 15);
              ctx.restore();
            }
            ctx.restore();
          }

          // 316–347.2s: Cosmic Horizon Breathing + Astronomer
          const horA = smooth(t, 316, 319);
          if (horA > 0.01) {
            ctx.save();
            ctx.globalAlpha = horA;
            const breathe = 165 + Math.sin(clk * 1.1) * 16;
            drawGlassRing(ctx, 640, 325, breathe, "#38bdf8", 2.4);
            drawAstronomer(ctx, 410, 415, "#fbbf24");
            drawLabel(ctx, "Gentle Dark-Energy Expansion Matches Observations", 640, 128, "#7dd3fc", 16);
            ctx.restore();
          }
        }

        /* ================================================================
         * SCENE 4 (347.2 – 476.53s)
         * ============================================================== */
        else if (t < 476.53) {
          // 377.5–423s: VISIONARY ANALOGY — Sacred Concentric Harbor Breakwaters Calming Ocean Swells
          const bwA = band(t, 377.5, 423.5, 0.9);
          if (bwA > 0.01) {
            ctx.save();
            ctx.globalAlpha = bwA;
            drawAnalogyPill(ctx, "REAL-WORLD ANALOGY · HARBOR BREAKWATERS (THEOREM 91)", W / 2, 125);
            const cx = W / 2;
            const cy = 342;
            [
              { r: 165, col: "#38bdf8", lw: 3.5 },
              { r: 108, col: "#fbbf24", lw: 3.0 },
              { r: 54, col: "#34d399", lw: 2.4 },
            ].forEach((b) => {
              glowStroke(
                ctx,
                () => {
                  ctx.beginPath();
                  ctx.arc(cx, cy, b.r, 0.22, Math.PI * 2 - 0.22);
                },
                b.col,
                b.lw,
                b.lw * 4,
              );
            });
            const u = (clk * 0.45) % 1;
            const wr = lerp(172, 16, u);
            const jagAmp = 26 * Math.pow(0.0625, u * 1.6);
            glowStroke(
              ctx,
              () => {
                ctx.beginPath();
                for (let i = 0; i <= 96; i++) {
                  const th = (i / 96) * Math.PI * 2;
                  const rr = wr + Math.cos(5 * th + clk * 3) * jagAmp;
                  const x = cx + Math.cos(th) * rr;
                  const y = cy + Math.sin(th) * rr;
                  if (i === 0) ctx.moveTo(x, y);
                  else ctx.lineTo(x, y);
                }
                ctx.closePath();
              },
              "#fde68a",
              2.6,
              11,
            );
            drawLabel(ctx, "Glass-Calm Inner Harbor", cx, cy + 4, "#6ee7b7", 14);
            ctx.restore();
          }

          // 422.7–438.5s: 3 Aurora-Like Fluid Ribbons Weaving Without Touching
          const layA = band(t, 422.7, 439.0, 0.85);
          if (layA > 0.01) {
            ctx.save();
            ctx.globalAlpha = layA;
            ["#38bdf8", "#34d399", "#fbbf24"].forEach((col, idx) => {
              glowStroke(
                ctx,
                () => {
                  ctx.beginPath();
                  for (let s = 0; s <= 70; s++) {
                    const u = s / 70;
                    const x = 310 + u * 660;
                    const y = 265 + idx * 65 + Math.sin(u * 8 - clk * 3 + idx * 1.4) * 20;
                    if (s === 0) ctx.moveTo(x, y);
                    else ctx.lineTo(x, y);
                  }
                },
                col,
                4.5,
                16,
              );
            });
            drawLabel(ctx, "Three Fluid Layers Weave Without Colliding", W / 2, 172, "#f1f5f9", 17);
            ctx.restore();
          }

          // 438.0–476.53s: VISIONARY ANALOGY — Jeweled Celestial Globe Compass -> 144 Bioluminescent Firefly Parcels
          const compA = smooth(t, 438.0, 441.0);
          if (compA > 0.01) {
            ctx.save();
            ctx.globalAlpha = compA;
            const toParcels = smooth(t, 452, 456);
            if (toParcels < 0.9) {
              ctx.save();
              ctx.globalAlpha *= 1 - toParcels;
              drawAnalogyPill(ctx, "REAL-WORLD ANALOGY · COMPASS ON A CURVED GLOBE", W / 2, 125);
              const gx = W / 2;
              const gy = 342;
              drawGlassRing(ctx, gx, gy, 134, "#38bdf8", 2.4);
              glowStroke(
                ctx,
                () => {
                  ctx.beginPath();
                  ctx.moveTo(gx, gy - 118);
                  ctx.quadraticCurveTo(gx - 72, gy, gx - 58, gy + 66);
                  ctx.quadraticCurveTo(gx, gy + 96, gx + 66, gy + 66);
                  ctx.quadraticCurveTo(gx + 72, gy, gx, gy - 118);
                },
                "#fde68a",
                2.6,
                11,
              );
              const rot = ((clk * 0.42) % 1) * 1.1;
              ctx.save();
              ctx.translate(gx, gy + 5);
              ctx.rotate(rot);
              glowStroke(
                ctx,
                () => {
                  ctx.beginPath();
                  ctx.moveTo(0, -38);
                  ctx.lineTo(0, 38);
                },
                "#fb7185",
                3.5,
                13,
              );
              ctx.restore();
              drawLabel(ctx, "Walk North · Turn East · Return Rotated", gx, 505, "#fde68a", 15);
              ctx.restore();
            }
            if (toParcels > 0.05) {
              ctx.save();
              ctx.globalAlpha *= toParcels;
              const twist = smooth(t, 456, 466);
              for (let i = 0; i < 64; i++) {
                const a = (i / 64) * Math.PI * 2 + clk * 0.7;
                const r = 138 + Math.cos(a * 3 + clk * 2) * (14 + 26 * twist);
                drawOrb(
                  ctx,
                  W / 2 + Math.cos(a) * r,
                  335 + Math.sin(a) * r * 0.62,
                  3.8,
                  twist > 0.4 ? "#fbbf24" : "#38bdf8",
                  0.9,
                );
              }
              drawLabel(ctx, "144 Fluid Parcels Return Twisted by 9.409°", W / 2, 152, "#fde68a", 17);
              ctx.restore();
            }
            ctx.restore();
          }
        }

        /* ================================================================
         * SCENE 5 (476.53 – 596.59s)
         * ============================================================== */
        else if (t < 596.59) {
          // 500.3–545.5s: VISIONARY ANALOGY — Luminous Golden Harp/Guitar String Standing Waves
          const gtrA = band(t, 500.3, 546.0, 0.9);
          if (gtrA > 0.01) {
            ctx.save();
            ctx.globalAlpha = gtrA;
            drawAnalogyPill(ctx, "REAL-WORLD ANALOGY · PLUCKED GUITAR STRING (THEOREM 145)", W / 2, 125);
            const nHarm = (Math.floor(clk * 0.6) % 3) + 1;
            glowStroke(
              ctx,
              () => {
                ctx.beginPath();
                ctx.moveTo(355, 255);
                ctx.lineTo(355, 395);
                ctx.moveTo(925, 255);
                ctx.lineTo(925, 395);
              },
              "#cbd5e1",
              4,
              12,
            );
            // Multi-layered harmonic interference ribbons
            for (const phaseOff of [0, 0.35, -0.35]) {
              glowStroke(
                ctx,
                () => {
                  ctx.beginPath();
                  for (let s = 0; s <= 96; s++) {
                    const u = s / 96;
                    const x = 355 + u * 570;
                    const y = 325 + Math.sin(u * Math.PI * nHarm) * Math.sin(clk * 13 + phaseOff) * 48;
                    if (s === 0) ctx.moveTo(x, y);
                    else ctx.lineTo(x, y);
                  }
                },
                phaseOff === 0 ? "#fde68a" : "#38bdf8",
                phaseOff === 0 ? 3.2 : 1.5,
                phaseOff === 0 ? 14 : 7,
              );
            }
            // Glowing harmonic nodes
            for (let k = 0; k <= nHarm; k++) {
              drawOrb(ctx, 355 + (k / nHarm) * 570, 325, 6, "#fde68a", 0.95);
            }
            drawLuminousPerson(ctx, 430, 488, 0.88, "#7dd3fc", 0);
            drawLuminousPerson(ctx, 850, 488, 0.88, "#6ee7b7", 0);
            drawLabel(ctx, `Whole Standing Wave #${nHarm} · Never Broken Half-Fractions`, W / 2, 436, "#fde68a", 15);
            ctx.restore();
          }

          // 545.2–568s: VISIONARY ANALOGY — Moonlit Riverbank Hiker & Starlight River Boat
          const rivA = band(t, 545.2, 568.5, 0.9);
          if (rivA > 0.01) {
            ctx.save();
            ctx.globalAlpha = rivA;
            drawAnalogyPill(ctx, "REAL-WORLD ANALOGY · RIVERBANK & CURRENT (THEOREM 146)", W / 2, 125);
            glowStroke(
              ctx,
              () => {
                ctx.beginPath();
                ctx.moveTo(285, 292);
                ctx.lineTo(995, 292);
              },
              "#34d399",
              2.6,
              12,
            );
            const hx = 640 + Math.sin(clk * 1.8) * 165;
            drawLuminousPerson(ctx, hx, 256, 1.05, "#6ee7b7", clk * 5.5);
            drawLabel(ctx, "Hiker Walks Freely Back & Forth (Space)", 640, 196, "#6ee7b7", 15);

            // Shimmering river of starlight flowing strictly downstream ->
            for (let k = 0; k < 5; k++) {
              const ry = 338 + k * 22;
              glowStroke(
                ctx,
                () => {
                  ctx.beginPath();
                  for (let s = 0; s <= 50; s++) {
                    const u = s / 50;
                    const x = 285 + u * 710;
                    const y = ry + Math.sin(u * 14 - clk * 5 + k) * 4;
                    if (s === 0) ctx.moveTo(x, y);
                    else ctx.lineTo(x, y);
                  }
                },
                "#38bdf8",
                1.5,
                7,
              );
            }
            const bx = 320 + ((clk * 95) % 620);
            drawOrb(ctx, bx, 368, 12, "#fde68a", 0.9);
            glowStroke(
              ctx,
              () => {
                ctx.beginPath();
                ctx.moveTo(bx - 28, 382);
                ctx.lineTo(bx + 28, 382);
                ctx.lineTo(bx + 18, 396);
                ctx.lineTo(bx - 18, 396);
                ctx.closePath();
                ctx.moveTo(bx, 382);
                ctx.lineTo(bx, 344);
                ctx.lineTo(bx + 22, 374);
                ctx.closePath();
              },
              "#fde68a",
              2.2,
              10,
            );
            drawLabel(ctx, "Boat Carried Strictly Downstream (Time →)", 640, 466, "#fde68a", 15);
            ctx.restore();
          }

          // 567.6–596.59s: Shattering All-Space Sphere vs Radiant 3D Double Light Cone
          const lcA = smooth(t, 567.6, 570.5);
          if (lcA > 0.01) {
            ctx.save();
            ctx.globalAlpha = lcA;
            const jx = Math.sin(clk * 25) * 3;
            drawGlassRing(ctx, 430 + jx, 330, 86, "#fb7185", 2.5);
            glowStroke(
              ctx,
              () => {
                ctx.beginPath();
                ctx.moveTo(368, 268);
                ctx.lineTo(492, 392);
                ctx.moveTo(492, 268);
                ctx.lineTo(368, 392);
              },
              "#fb7185",
              3,
              13,
            );
            drawLabel(ctx, "All-Space World Breaks Down", 430, 456, "#fda4af", 15);

            const cx = 840;
            const cy = 330;
            drawLotusHalo(ctx, cx, cy, 110, 12, clk * 0.25, "#38bdf8", 0.3);
            glowStroke(
              ctx,
              () => {
                ctx.beginPath();
                ctx.moveTo(cx - 88, cy - 102);
                ctx.lineTo(cx + 88, cy + 102);
                ctx.moveTo(cx + 88, cy - 102);
                ctx.lineTo(cx - 88, cy + 102);
                ctx.moveTo(cx + 88, cy - 102);
                ctx.ellipse(cx, cy - 102, 88, 18, 0, 0, Math.PI * 2);
                ctx.moveTo(cx + 88, cy + 102);
                ctx.ellipse(cx, cy + 102, 88, 18, 0, 0, Math.PI * 2);
              },
              "#38bdf8",
              2.4,
              11,
            );
            const lp = (clk * 0.6) % 1;
            glowStroke(
              ctx,
              () => {
                ctx.beginPath();
                ctx.ellipse(cx, cy - lp * 102, lp * 88, lp * 18, 0, 0, Math.PI * 2);
              },
              "#fde68a",
              2.4,
              12,
            );
            drawLabel(ctx, "Space + Time · Light Cones & Causality", cx, 462, "#7dd3fc", 15);
            ctx.restore();
          }
        }

        /* ================================================================
         * SCENE 6 (596.59 – 700.76s)
         * ============================================================== */
        else if (t < 700.76) {
          // 596.6–656.5s: VISIONARY ANALOGY — Faceted Diamond-Glass Prism Refracting into Leptons & 3-Color Quark Nucleus
          const prA = band(t, 596.59, 657.0, 0.9);
          if (prA > 0.01) {
            ctx.save();
            ctx.globalAlpha = prA;
            drawAnalogyPill(ctx, "REAL-WORLD ANALOGY · SUNLIGHT THROUGH A GLASS PRISM (THEOREM 147)", W / 2, 125);
            drawLotusHalo(ctx, 525, 338, 118, 12, clk * 0.18, "#7dd3fc", 0.35);
            glowStroke(
              ctx,
              () => {
                ctx.beginPath();
                ctx.moveTo(270, 335);
                ctx.lineTo(485, 335);
              },
              "#ffffff",
              4,
              18,
            );
            glowStroke(
              ctx,
              () => {
                ctx.beginPath();
                ctx.moveTo(525, 236);
                ctx.lineTo(452, 408);
                ctx.lineTo(598, 408);
                ctx.closePath();
              },
              "#7dd3fc",
              3,
              14,
            );
            const splitU = smooth(t, 608, 616);
            if (splitU > 0.05) {
              ctx.save();
              ctx.globalAlpha *= splitU;
              glowStroke(
                ctx,
                () => {
                  ctx.beginPath();
                  ctx.moveTo(560, 305);
                  ctx.lineTo(940, 232);
                },
                "#fbbf24",
                3,
                14,
              );
              const lx = 590 + ((clk * 120) % 320);
              const ly = lerp(300, 236, (lx - 590) / 320);
              drawOrb(ctx, lx, ly, 8, "#fde68a", 1);
              drawLabel(ctx, "Electrons & Neutrinos · Untouched by Strong Force", 785, 195, "#fde68a", 14);

              glowStroke(
                ctx,
                () => {
                  ctx.beginPath();
                  ctx.moveTo(560, 365);
                  ctx.lineTo(790, 415);
                },
                "#a78bfa",
                3,
                14,
              );
              const qCols = ["#fb7185", "#34d399", "#38bdf8"];
              const qPts = qCols.map((col, idx) => {
                const a = clk * 2.2 + (idx * Math.PI * 2) / 3;
                return { x: 840 + Math.cos(a) * 38, y: 418 + Math.sin(a) * 34, col };
              });
              glowStroke(
                ctx,
                () => {
                  ctx.beginPath();
                  ctx.moveTo(qPts[0].x, qPts[0].y);
                  ctx.lineTo(qPts[1].x, qPts[1].y);
                  ctx.lineTo(qPts[2].x, qPts[2].y);
                  ctx.closePath();
                },
                "#fde68a",
                2.2,
                10,
              );
              qPts.forEach((qp) => drawOrb(ctx, qp.x, qp.y, 12, qp.col, 1));
              drawLabel(ctx, "3-Color Quarks Bound Inside Every Atomic Nucleus", 815, 484, "#c4b5fd", 14);
              ctx.restore();
            }
            ctx.restore();
          }

          // 656.0–700.76s: VISIONARY ANALOGY — Floating Crystalline 3-Octave Grand Keyboard
          const genA = smooth(t, 656.0, 659.0);
          if (genA > 0.01) {
            ctx.save();
            ctx.globalAlpha = genA;
            drawAnalogyPill(ctx, "REAL-WORLD ANALOGY · THREE PIANO OCTAVES (48 MATTER STATES)", W / 2, 125);
            const activeOct = Math.floor(clk * 0.65) % 3;
            const octCols = ["#34d399", "#fbbf24", "#a78bfa"];
            const octLabels = [
              "Octave 1 · U1 · Electron, Up, Down (16)",
              "Octave 2 · U2 · Muon, Charm, Strange (16)",
              "Octave 3 · U3 · Tau, Top, Bottom (16)",
            ];
            for (let oct = 0; oct < 3; oct++) {
              const bx = 285 + oct * 240;
              const hot = oct === activeOct;
              for (let k = 0; k < 7; k++) {
                const kx = bx + k * 32;
                const chordKey = k === 0 || k === 2 || k === 4;
                if (hot && chordKey) {
                  glowStroke(
                    ctx,
                    () => {
                      ctx.beginPath();
                      ctx.roundRect(kx, 320, 28, 120, 4);
                    },
                    octCols[oct],
                    2.2,
                    11,
                  );
                } else {
                  ctx.fillStyle = "rgba(226,232,240,0.12)";
                  ctx.strokeStyle = "rgba(148,163,184,0.35)";
                  ctx.lineWidth = 1.2;
                  ctx.beginPath();
                  ctx.roundRect(kx, 320, 28, 120, 4);
                  ctx.fill();
                  ctx.stroke();
                }
              }
              for (const bk of [0, 1, 3, 4, 5]) {
                ctx.fillStyle = "#060b16";
                ctx.fillRect(bx + bk * 32 + 20, 320, 16, 70);
              }
              drawLabel(ctx, octLabels[oct], bx + 110, 468, hot ? octCols[oct] : "#94a3b8", 12);
            }
            const noteX = 395 + activeOct * 240;
            const noteY = 266 - ((clk * 32) % 38);
            drawOrb(ctx, noteX, noteY, 16, octCols[activeOct], 1);
            drawLabel(ctx, "♪", noteX, noteY + 1, "#ffffff", 22);
            drawLabel(ctx, "Three Bordering Seams · 3 × 16 = 48 Fundamental States", W / 2, 198, "#fde68a", 16);
            ctx.restore();
          }
        }

        /* ================================================================
         * SCENE 7 (700.76 – 797.3s)
         * ============================================================== */
        else {
          // 700.8–740s: 8-Petaled Sacred Lotus Library Constellation
          const trA = band(t, 700.76, 740.5, 0.9);
          if (trA > 0.01) {
            ctx.save();
            ctx.globalAlpha = trA;
            drawLotusHalo(ctx, W / 2, 330, 185, 8, clk * 0.08, "#34d399", 0.35);
            const tracks = [
              "Linked Tower",
              "Cosmology (36)",
              "Fluid Barriers",
              "Riemann",
              "Yang–Mills",
              "Hodge",
              "Birch–Swinnerton-Dyer",
              "Module 47 (Draft)",
            ];
            tracks.forEach((tr, i) => {
              const a = (i / tracks.length) * Math.PI * 2 - Math.PI / 2 + clk * 0.08;
              const x = W / 2 + Math.cos(a) * 195;
              const y = 330 + Math.sin(a) * 145;
              const col = i === 7 ? "#fbbf24" : "#34d399";
              drawOrb(ctx, x, y, 7, col, 0.95);
              drawLabel(ctx, tr, x, y + (y < 330 ? -20 : 20), col, 13);
            });
            ctx.restore();
          }

          // 739.8–781s: VISIONARY ANALOGY — Illuminated Nautical Chart & Volumetric Lighthouse over Starry Ocean
          const seaA = band(t, 739.8, 781.5, 0.9);
          if (seaA > 0.01) {
            ctx.save();
            ctx.globalAlpha = seaA;
            drawAnalogyPill(ctx, "REAL-WORLD ANALOGY · CHARTED COASTLINE & OPEN OCEAN", W / 2, 125);
            glowStroke(
              ctx,
              () => {
                ctx.beginPath();
                ctx.moveTo(225, 480);
                ctx.lineTo(225, 290);
                ctx.quadraticCurveTo(420, 268, 515, 360);
                ctx.quadraticCurveTo(545, 420, 495, 480);
                ctx.closePath();
              },
              "#34d399",
              2.5,
              12,
            );
            // Lighthouse & volumetric sweeping golden beacon
            const beam = ctx.createLinearGradient(435, 260, 980, 260);
            beam.addColorStop(0, "rgba(254,243,199,0.52)");
            beam.addColorStop(1, "rgba(253,230,138,0)");
            ctx.fillStyle = beam;
            ctx.beginPath();
            ctx.moveTo(430, 260);
            ctx.lineTo(990, 175 + Math.sin(clk * 1.1) * 32);
            ctx.lineTo(990, 355 + Math.sin(clk * 1.1) * 32);
            ctx.closePath();
            ctx.fill();
            drawOrb(ctx, 426, 258, 12, "#fde68a", 1);
            drawLabel(ctx, "Surveyed & Verified · 3,900 Theorems", 370, 405, "#6ee7b7", 14);

            const horizons = [
              { x: 685, y: 230, lbl: "Born Rule" },
              { x: 865, y: 255, lbl: "Planck's Constant" },
              { x: 725, y: 340, lbl: "Strong-Force Mass Gap" },
              { x: 910, y: 375, lbl: "Exact Particle Weights" },
              { x: 760, y: 450, lbl: "Millennium Frontiers" },
            ];
            horizons.forEach((hz, i) => {
              const bob = Math.sin(clk * 2 + i) * 4.5;
              drawGlassRing(ctx, hz.x, hz.y + bob, 8, "#fde68a", 2);
              drawLabel(ctx, hz.lbl, hz.x + 16, hz.y + bob, "#fef3c7", 13, "left");
            });
            ctx.restore();
          }

          // 780–797.3s: Serene Vipassana Closing Card
          const endCard = smooth(t, 780, 784);
          if (endCard > 0.05) {
            ctx.save();
            ctx.globalAlpha = endCard;
            ctx.fillStyle = "rgba(7,13,26,0.88)";
            ctx.strokeStyle = "rgba(253,230,138,0.55)";
            ctx.lineWidth = 2;
            ctx.beginPath();
            ctx.roundRect(W / 2 - 340, H / 2 - 135, 680, 250, 22);
            ctx.fill();
            ctx.stroke();
            drawLabel(ctx, "The Hollow Center Theory", W / 2, H / 2 - 72, "#fef3c7", 34);
            drawLabel(ctx, "178 Lean 4 Files · 3,900 Verified Theorems · Zero Skipped Steps", W / 2, H / 2 - 22, "#6ee7b7", 16);
            drawLabel(ctx, "Module 47 (Theorems 145–147): Drafted Cleanly · Awaiting Local Compilation", W / 2, H / 2 + 14, "#fde68a", 14);
            drawLabel(ctx, "Open Horizons: Born Rule · Planck's Constant · Mass Gap · Particle Weights · Millennium Frontiers", W / 2, H / 2 + 46, "#94a3b8", 12);
            drawLabel(ctx, "math.paulcooper.ai", W / 2, H / 2 + 86, "#7dd3fc", 20);
            ctx.restore();
          }
        }

        /* ---------- Clean Plain-English Story Caption Bar (Safe Zone, Zero Formulas!) ---------- */
        if (t < 780) {
          const cap = getStoryCaption(t);
          const boxW = 560;
          const boxX = 605 - boxW / 2;
          ctx.save();
          ctx.fillStyle = "rgba(6,10,22,0.82)";
          ctx.strokeStyle = "rgba(148,163,184,0.24)";
          ctx.lineWidth = 1.2;
          ctx.beginPath();
          ctx.roundRect(boxX, H - 108, boxW, 82, 16);
          ctx.fill();
          ctx.stroke();
          drawLabel(ctx, cap.title.toUpperCase(), 605, H - 88, "#7dd3fc", 11);

          ctx.font = "600 14px ui-sans-serif, system-ui, -apple-system, sans-serif";
          const words = cap.line.split(" ");
          const lines: string[] = [];
          let cur = "";
          for (const w of words) {
            const test = cur ? `${cur} ${w}` : w;
            if (ctx.measureText(test).width > boxW - 36 && cur) {
              lines.push(cur);
              cur = w;
            } else {
              cur = test;
            }
          }
          if (cur) lines.push(cur);
          if (lines.length === 1) {
            drawLabel(ctx, lines[0], 605, H - 56, "#f1f5f9", 14);
          } else {
            drawLabel(ctx, lines[0], 605, H - 64, "#f1f5f9", 13.5);
            drawLabel(ctx, lines.slice(1).join(" "), 605, H - 44, "#f1f5f9", 13.5);
          }
          ctx.restore();
        }
      }
      raf = requestAnimationFrame(draw);
    };

    raf = requestAnimationFrame(draw);
    return () => {
      cancelAnimationFrame(raf);
      webgl?.destroy();
    };
  }, []);

  return (
    <div className="relative h-full w-full">
      <canvas ref={glCanvasRef} className="absolute inset-0 h-full w-full block" />
      <canvas ref={fxCanvasRef} className="absolute inset-0 h-full w-full block" />
    </div>
  );
}
