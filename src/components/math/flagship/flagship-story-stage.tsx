import { useEffect, useRef } from "react";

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

/* ---------- Reusable Entity & Analogy Drawers ---------- */
function drawGlowCircle(
  ctx: CanvasRenderingContext2D,
  x: number,
  y: number,
  r: number,
  color: string,
  fillAlpha = 0.16,
  strokeAlpha = 0.85,
  lw = 2,
) {
  const g = ctx.createRadialGradient(x - r * 0.25, y - r * 0.25, r * 0.08, x, y, r);
  g.addColorStop(0, color);
  g.addColorStop(1, "rgba(4,7,16,0)");
  ctx.save();
  ctx.globalAlpha *= fillAlpha;
  ctx.fillStyle = g;
  ctx.beginPath();
  ctx.arc(x, y, r, 0, Math.PI * 2);
  ctx.fill();
  ctx.restore();

  ctx.save();
  ctx.globalAlpha *= strokeAlpha;
  ctx.strokeStyle = color;
  ctx.lineWidth = lw;
  ctx.beginPath();
  ctx.arc(x, y, r, 0, Math.PI * 2);
  ctx.stroke();
  ctx.restore();
}

function drawLabel(
  ctx: CanvasRenderingContext2D,
  text: string,
  x: number,
  y: number,
  color = "#e2e8f0",
  size = 15,
  align: CanvasTextAlign = "center",
) {
  ctx.save();
  ctx.font = `600 ${size}px ui-sans-serif, system-ui, -apple-system, sans-serif`;
  ctx.textAlign = align;
  ctx.textBaseline = "middle";
  ctx.fillStyle = "rgba(4,7,16,0.78)";
  ctx.fillText(text, x + 1, y + 1.5);
  ctx.fillStyle = color;
  ctx.fillText(text, x, y);
  ctx.restore();
}

function drawAnalogyPill(ctx: CanvasRenderingContext2D, text: string, x: number, y: number) {
  ctx.save();
  ctx.font = "600 11px ui-monospace, SFMono-Regular, monospace";
  const w = ctx.measureText(text).width + 26;
  ctx.fillStyle = "rgba(245,158,11,0.16)";
  ctx.strokeStyle = "rgba(251,191,36,0.55)";
  ctx.lineWidth = 1.2;
  ctx.beginPath();
  ctx.roundRect(x - w / 2, y - 13, w, 26, 13);
  ctx.fill();
  ctx.stroke();
  ctx.fillStyle = "#fde68a";
  ctx.textAlign = "center";
  ctx.textBaseline = "middle";
  ctx.fillText(text, x, y + 0.5);
  ctx.restore();
}

function drawPerson(
  ctx: CanvasRenderingContext2D,
  x: number,
  y: number,
  scale = 1,
  color = "#e2e8f0",
  walkPhase = 0,
) {
  ctx.save();
  ctx.translate(x, y);
  ctx.scale(scale, scale);
  ctx.strokeStyle = color;
  ctx.fillStyle = color;
  ctx.lineWidth = 2.6;
  ctx.lineCap = "round";
  ctx.beginPath();
  ctx.arc(0, -28, 8, 0, Math.PI * 2);
  ctx.fill();
  ctx.beginPath();
  ctx.moveTo(0, -18);
  ctx.lineTo(0, 6);
  ctx.stroke();
  const arm = Math.sin(walkPhase) * 9;
  ctx.beginPath();
  ctx.moveTo(-12, -8 + arm * 0.4);
  ctx.lineTo(0, -14);
  ctx.lineTo(12, -8 - arm * 0.4);
  ctx.stroke();
  const leg = Math.sin(walkPhase) * 11;
  ctx.beginPath();
  ctx.moveTo(0, 6);
  ctx.lineTo(-7 + leg, 26);
  ctx.moveTo(0, 6);
  ctx.lineTo(7 - leg, 26);
  ctx.stroke();
  ctx.restore();
}

function drawAstronomer(ctx: CanvasRenderingContext2D, x: number, y: number, color = "#38bdf8") {
  ctx.save();
  ctx.translate(x, y);
  drawPerson(ctx, -26, 8, 0.9, "#cbd5e1", 0);
  ctx.strokeStyle = "#94a3b8";
  ctx.lineWidth = 2.2;
  ctx.beginPath();
  ctx.moveTo(10, -4);
  ctx.lineTo(-4, 34);
  ctx.moveTo(10, -4);
  ctx.lineTo(24, 34);
  ctx.moveTo(10, -4);
  ctx.lineTo(10, 34);
  ctx.stroke();
  ctx.save();
  ctx.translate(10, -8);
  ctx.rotate(-0.48);
  ctx.fillStyle = "#1e293b";
  ctx.strokeStyle = color;
  ctx.lineWidth = 2;
  ctx.beginPath();
  ctx.roundRect(-16, -6, 44, 12, 4);
  ctx.fill();
  ctx.stroke();
  const beam = ctx.createLinearGradient(28, 0, 120, 0);
  beam.addColorStop(0, "rgba(56,189,248,0.35)");
  beam.addColorStop(1, "rgba(56,189,248,0)");
  ctx.fillStyle = beam;
  ctx.beginPath();
  ctx.moveTo(28, -5);
  ctx.lineTo(125, -28);
  ctx.lineTo(125, 28);
  ctx.lineTo(28, 5);
  ctx.closePath();
  ctx.fill();
  ctx.restore();
  ctx.restore();
}

function drawAnchor(ctx: CanvasRenderingContext2D, x: number, y: number, r = 22, color = "#fbbf24") {
  ctx.save();
  ctx.translate(x, y);
  ctx.strokeStyle = color;
  ctx.lineWidth = 3;
  ctx.lineCap = "round";
  ctx.beginPath();
  ctx.arc(0, -r * 0.65, r * 0.22, 0, Math.PI * 2);
  ctx.moveTo(0, -r * 0.42);
  ctx.lineTo(0, r * 0.72);
  ctx.moveTo(-r * 0.45, -r * 0.15);
  ctx.lineTo(r * 0.45, -r * 0.15);
  ctx.stroke();
  ctx.beginPath();
  ctx.arc(0, r * 0.18, r * 0.62, 0.25 * Math.PI, 0.75 * Math.PI);
  ctx.stroke();
  ctx.restore();
}

function drawKey(ctx: CanvasRenderingContext2D, x: number, y: number, color = "#fbbf24") {
  ctx.save();
  ctx.translate(x, y);
  ctx.strokeStyle = color;
  ctx.lineWidth = 3.2;
  ctx.lineCap = "round";
  ctx.beginPath();
  ctx.arc(-20, 0, 11, 0, Math.PI * 2);
  ctx.moveTo(-9, 0);
  ctx.lineTo(26, 0);
  ctx.moveTo(14, 0);
  ctx.lineTo(14, 9);
  ctx.moveTo(22, 0);
  ctx.lineTo(22, 11);
  ctx.stroke();
  ctx.restore();
}

function drawEinsteinBadge(ctx: CanvasRenderingContext2D, x: number, y: number) {
  ctx.save();
  ctx.translate(x, y);
  drawGlowCircle(ctx, 0, 0, 34, "#fbbf24", 0.2, 0.85, 2);
  ctx.fillStyle = "#e2e8f0";
  ctx.beginPath();
  ctx.arc(-18, -6, 10, 0, Math.PI * 2);
  ctx.arc(18, -6, 10, 0, Math.PI * 2);
  ctx.arc(-12, -16, 10, 0, Math.PI * 2);
  ctx.arc(12, -16, 10, 0, Math.PI * 2);
  ctx.arc(0, -19, 10, 0, Math.PI * 2);
  ctx.fill();
  ctx.fillStyle = "#fde68a";
  ctx.beginPath();
  ctx.arc(0, -2, 14, 0, Math.PI * 2);
  ctx.fill();
  ctx.fillStyle = "#f8fafc";
  ctx.beginPath();
  ctx.ellipse(0, 5, 9, 3.5, 0, 0, Math.PI * 2);
  ctx.fill();
  drawLabel(ctx, "Einstein's Gravity", 0, 48, "#fde68a", 13);
  ctx.restore();
}

function drawFourSpheres(
  ctx: CanvasRenderingContext2D,
  cx: number,
  cy: number,
  spread: number,
  radius: number,
  rot: number,
  showCore = true,
) {
  const defs = [
    { short: "U0", col: "#38bdf8", ang: -Math.PI * 0.78 },
    { short: "U1", col: "#34d399", ang: -Math.PI * 0.22 },
    { short: "U2", col: "#f59e0b", ang: Math.PI * 0.28 },
    { short: "U3", col: "#a78bfa", ang: Math.PI * 0.78 },
  ];
  const pts = defs.map((d) => {
    const a = d.ang + rot;
    const x = cx + Math.cos(a) * spread;
    const y = cy + Math.sin(a) * spread * 0.85;
    drawGlowCircle(ctx, x, y, radius, d.col, 0.16, 0.82, 2);
    drawLabel(ctx, d.short, x + Math.cos(a) * radius * 0.42, y + Math.sin(a) * radius * 0.42, d.col, 15);
    return { ...d, x, y };
  });
  if (showCore) {
    ctx.save();
    ctx.fillStyle = "#040710";
    ctx.strokeStyle = "#fde68a";
    ctx.lineWidth = 2.4;
    ctx.beginPath();
    ctx.arc(cx, cy, 14, 0, Math.PI * 2);
    ctx.fill();
    ctx.stroke();
    ctx.restore();
  }
  return pts;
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
 * MAIN 60FPS ENTITY, ANALOGY & VERB ANIMATION STAGE
 * ========================================================================== */
export function FlagshipStoryStage({ currentTime, isPlaying }: StageProps) {
  const canvasRef = useRef<HTMLCanvasElement | null>(null);
  const timeRef = useRef(currentTime);
  const playingRef = useRef(isPlaying);
  const animClockRef = useRef(0);

  timeRef.current = currentTime;
  playingRef.current = isPlaying;

  useEffect(() => {
    let raf = 0;
    let lastTs = performance.now();

    const draw = (now: number) => {
      const dt = Math.min(0.05, (now - lastTs) / 1000);
      lastTs = now;
      animClockRef.current += playingRef.current ? dt : dt * 0.35;

      const c = canvasRef.current;
      if (c) {
        const ctx = c.getContext("2d");
        if (ctx) {
          const dpr = Math.min(2, window.devicePixelRatio || 1);
          const W = 1280;
          const H = 720;
          if (c.width !== W * dpr || c.height !== H * dpr) {
            c.width = W * dpr;
            c.height = H * dpr;
          }
          ctx.setTransform(dpr, 0, 0, dpr, 0, 0);

          const t = timeRef.current;
          const clk = animClockRef.current;

          // Deep warm obsidian cinema backdrop
          const bg = ctx.createRadialGradient(W * 0.5, H * 0.45, 40, W * 0.5, H * 0.5, W * 0.72);
          bg.addColorStop(0, "#0b1326");
          bg.addColorStop(0.6, "#060a16");
          bg.addColorStop(1, "#03050c");
          ctx.fillStyle = bg;
          ctx.fillRect(0, 0, W, H);

          // Subtle drifting starfield
          for (let i = 0; i < 65; i++) {
            const sx = ((i * 197.3 + clk * (1.2 + (i % 4))) % W + W) % W;
            const sy = ((i * 113.7) % (H - 80)) + 20;
            const sa = 0.18 + 0.35 * (0.5 + 0.5 * Math.sin(clk * 1.4 + i));
            ctx.fillStyle = `rgba(226,232,240,${sa})`;
            ctx.beginPath();
            ctx.arc(sx, sy, (i % 3) * 0.55 + 0.7, 0, Math.PI * 2);
            ctx.fill();
          }

          /* ================================================================
           * SCENE 1 (0 – 109.79s)
           * ============================================================== */
          if (t < 109.79) {
            // 0–7s: Host opening warm doorway
            const doorA = band(t, 0, 7.6, 0.9);
            if (doorA > 0.01) {
              ctx.save();
              ctx.globalAlpha = doorA;
              const open = smooth(t, 0.5, 4.5);
              const gx = W / 2;
              const gy = H * 0.46;
              const spill = ctx.createRadialGradient(gx, gy, 10, gx, gy, 240 * (0.4 + 0.6 * open));
              spill.addColorStop(0, "rgba(253,230,138,0.42)");
              spill.addColorStop(0.5, "rgba(245,158,11,0.14)");
              spill.addColorStop(1, "rgba(4,7,16,0)");
              ctx.fillStyle = spill;
              ctx.fillRect(gx - 320, gy - 220, 640, 420);
              ctx.strokeStyle = "#fde68a";
              ctx.lineWidth = 3;
              ctx.strokeRect(gx - 70, gy - 115, 140, 210);
              ctx.fillStyle = "rgba(30,41,59,0.88)";
              ctx.beginPath();
              ctx.moveTo(gx - 70, gy - 115);
              ctx.lineTo(gx - 70 + 140 * (1 - open * 0.78), gy - 115 + open * 18);
              ctx.lineTo(gx - 70 + 140 * (1 - open * 0.78), gy + 95 - open * 14);
              ctx.lineTo(gx - 70, gy + 95);
              ctx.closePath();
              ctx.fill();
              ctx.stroke();
              drawPerson(ctx, gx + 18, gy + 45, 1.15, "#fde68a", Math.sin(clk * 2) * 0.3);
              drawLabel(ctx, "The Hollow Center Theory", gx, gy - 148, "#fef3c7", 28);
              ctx.restore();
            }

            // 6.6–25.5s: Flat Master Map + Ruler + Grid + Central Anchor
            const mapA = band(t, 6.6, 26.2, 0.9);
            if (mapA > 0.01) {
              ctx.save();
              ctx.globalAlpha = mapA;
              const mx = W / 2;
              const my = H * 0.45;
              ctx.fillStyle = "rgba(15,23,42,0.85)";
              ctx.strokeStyle = "#38bdf8";
              ctx.lineWidth = 2.2;
              ctx.beginPath();
              ctx.roundRect(mx - 230, my - 125, 460, 250, 14);
              ctx.fill();
              ctx.stroke();
              ctx.strokeStyle = "rgba(56,189,248,0.22)";
              ctx.lineWidth = 1;
              for (let x = -180; x <= 180; x += 45) {
                ctx.beginPath();
                ctx.moveTo(mx + x, my - 115);
                ctx.lineTo(mx + x, my + 115);
                ctx.stroke();
              }
              for (let y = -80; y <= 80; y += 40) {
                ctx.beginPath();
                ctx.moveTo(mx - 220, my + y);
                ctx.lineTo(mx + 220, my + y);
                ctx.stroke();
              }
              if (t > 14.5) {
                ctx.fillStyle = "rgba(251,191,36,0.2)";
                ctx.strokeStyle = "#fbbf24";
                ctx.lineWidth = 1.6;
                ctx.fillRect(mx - 170, my - 108, 340, 20);
                ctx.strokeRect(mx - 170, my - 108, 340, 20);
                drawLabel(ctx, "One Universal Ruler", mx, my - 138, "#fde68a", 14);
              }
              if (t > 20) {
                drawAnchor(ctx, mx, my + 10, 28, "#fbbf24");
                drawLabel(ctx, "One Central Anchor", mx, my + 56, "#fde68a", 14);
              }
              ctx.restore();
            }

            // 25.2–40.4s: REAL-WORLD ANALOGY — Pressing a Curved Orange Peel Flat -> Rips & Tears!
            const orgA = band(t, 25.2, 41.0, 0.9);
            if (orgA > 0.01) {
              ctx.save();
              ctx.globalAlpha = orgA;
              const press = smooth(t, 29.0, 35.5);
              drawAnalogyPill(ctx, "REAL-WORLD ANALOGY · CURVED ORANGE PEEL", W / 2, 130);
              const ox = W / 2;
              const oy = 345;
              // Table surface
              ctx.strokeStyle = "rgba(148,163,184,0.4)";
              ctx.lineWidth = 2;
              ctx.beginPath();
              ctx.moveTo(350, 425);
              ctx.lineTo(930, 425);
              ctx.stroke();
              // Orange peel flattening & ripping along edges
              const rx = lerp(95, 175, press);
              const ry = lerp(95, 52, press);
              ctx.fillStyle = "rgba(249,115,22,0.34)";
              ctx.strokeStyle = press > 0.55 ? "#fb7185" : "#fb923c";
              ctx.lineWidth = 3;
              ctx.beginPath();
              ctx.ellipse(ox, oy + press * 30, rx, ry, 0, 0, Math.PI * 2);
              ctx.fill();
              ctx.stroke();
              // Pushing hand arrows from above
              const handY = lerp(185, 290, press);
              ctx.strokeStyle = "#fde68a";
              ctx.lineWidth = 3.5;
              ctx.beginPath();
              ctx.moveTo(ox, handY - 30);
              ctx.lineTo(ox, handY);
              ctx.moveTo(ox - 10, handY - 10);
              ctx.lineTo(ox, handY);
              ctx.lineTo(ox + 10, handY - 10);
              ctx.stroke();
              // Rips & tears splitting the edges
              if (press > 0.35) {
                const tear = (press - 0.35) / 0.65;
                ctx.strokeStyle = "#fb7185";
                ctx.lineWidth = 3;
                for (const ang of [-2.6, -1.9, -0.7, 0.4, 1.3, 2.3]) {
                  const ex = ox + Math.cos(ang) * rx;
                  const ey = oy + press * 30 + Math.sin(ang) * ry;
                  const ix = ox + Math.cos(ang) * rx * (1 - 0.5 * tear);
                  const iy = oy + press * 30 + Math.sin(ang) * ry * (1 - 0.5 * tear);
                  ctx.beginPath();
                  ctx.moveTo(ex, ey);
                  ctx.lineTo(ix, iy);
                  ctx.stroke();
                }
                drawLabel(ctx, "Edges Rip & Tear When Forced Flat", ox, 466, "#fda4af", 15);
              } else {
                drawLabel(ctx, "Curved Orange Peel", ox, 466, "#fdba74", 15);
              }
              ctx.restore();
            }

            // 40.4–54s: Cosmology — Quantum Energy Fireball vs Calm Universe + Astronomer
            const cosA = band(t, 40.4, 54.6, 0.85);
            if (cosA > 0.01) {
              ctx.save();
              ctx.globalAlpha = cosA;
              const pulse = 1 + 0.07 * Math.sin(clk * 7);
              drawGlowCircle(ctx, 430, 325, 118 * pulse, "#fb7185", 0.45, 0.95, 3);
              drawLabel(ctx, "Predicted Quantum Energy", 430, 182, "#fda4af", 16);
              drawLabel(ctx, "120 orders of magnitude too large", 430, 465, "#fda4af", 13);
              drawGlowCircle(ctx, 845, 290, 62, "#38bdf8", 0.22, 0.9, 2);
              drawAstronomer(ctx, 795, 392, "#38bdf8");
              drawLabel(ctx, "Calm Universe Observed", 845, 182, "#7dd3fc", 16);
              drawLabel(ctx, "Astronomer", 785, 448, "#cbd5e1", 13);
              ctx.restore();
            }

            // 54–61.8s: Smooth Fluid Currents curling into Swirling Turbulence
            const fluA = band(t, 54.0, 62.4, 0.8);
            if (fluA > 0.01) {
              ctx.save();
              ctx.globalAlpha = fluA;
              const twist = smooth(t, 55.5, 60.5);
              for (let row = -2; row <= 2; row++) {
                ctx.beginPath();
                ctx.strokeStyle = row % 2 === 0 ? "#38bdf8" : "#34d399";
                ctx.lineWidth = 2.5;
                for (let s = 0; s <= 80; s++) {
                  const u = s / 80;
                  const x = 320 + u * 640;
                  const swirlZone = smooth(u, 0.4, 0.85) * twist;
                  const y =
                    330 +
                    row * 34 +
                    Math.sin(u * 14 - clk * 4 + row) * (4 + 34 * swirlZone) +
                    Math.cos(u * 9 + clk * 3) * 18 * swirlZone;
                  if (s === 0) ctx.moveTo(x, y);
                  else ctx.lineTo(x, y);
                }
                ctx.stroke();
              }
              drawLabel(ctx, "Smooth Currents", 420, 200, "#7dd3fc", 16);
              drawLabel(ctx, "Swirling Turbulence", 830, 200, "#6ee7b7", 16);
              ctx.restore();
            }

            // 61.8–68.2s: Single Master Key & Reaching Thief Hand
            const keyA = band(t, 61.8, 68.5, 0.8);
            if (keyA > 0.01) {
              ctx.save();
              ctx.globalAlpha = keyA;
              const reach = smooth(t, 63.2, 67.2);
              ctx.fillStyle = "rgba(30,41,59,0.9)";
              ctx.strokeStyle = "#fbbf24";
              ctx.lineWidth = 2;
              ctx.fillRect(580, 365, 120, 32);
              ctx.strokeRect(580, 365, 120, 32);
              drawKey(ctx, 640, 330, "#fbbf24");
              drawLabel(ctx, "Single Master Key", 640, 422, "#fde68a", 15);
              const hx = lerp(890, 680, reach);
              ctx.strokeStyle = "#fb7185";
              ctx.lineWidth = 5;
              ctx.lineCap = "round";
              ctx.beginPath();
              ctx.moveTo(920, 305);
              ctx.lineTo(hx, 326);
              ctx.moveTo(hx, 326);
              ctx.lineTo(hx - 14, 318);
              ctx.moveTo(hx, 326);
              ctx.lineTo(hx - 14, 334);
              ctx.stroke();
              drawLabel(ctx, "Single point waiting to be stolen", 640, 240, "#fda4af", 15);
              ctx.restore();
            }

            // 67.8–109.79s: 4 Overlapping Neighborhoods + 4 Open Repositories Library
            const fourA = smooth(t, 67.8, 71.0);
            if (fourA > 0.01) {
              ctx.save();
              ctx.globalAlpha = fourA;
              const spread = lerp(18, 92, smooth(t, 70, 78));
              drawFourSpheres(ctx, W / 2, H * 0.47, spread, 106, clk * 0.14, true);
              drawLabel(ctx, "Empty Core", W / 2, H * 0.47 + 30, "#fde68a", 13);

              const libA = smooth(t, 86.2, 89.5);
              if (libA > 0.01) {
                ctx.save();
                ctx.globalAlpha *= libA;
                const countProg = smooth(t, 89, 102);
                const cards = [
                  { label: "Open Repositories", val: Math.round(4 * countProg), col: "#38bdf8" },
                  { label: "Lean 4 Files", val: Math.round(178 * countProg), col: "#34d399" },
                  { label: "Lines of Code", val: Math.round(165938 * countProg).toLocaleString(), col: "#fbbf24" },
                  { label: "Verified Theorems", val: Math.round(3900 * countProg).toLocaleString(), col: "#a78bfa" },
                ];
                cards.forEach((card, idx) => {
                  const bx = 260 + idx * 200;
                  const by = 112;
                  ctx.fillStyle = "rgba(7,13,26,0.86)";
                  ctx.strokeStyle = card.col;
                  ctx.lineWidth = 1.4;
                  ctx.beginPath();
                  ctx.roundRect(bx - 82, by - 34, 164, 68, 12);
                  ctx.fill();
                  ctx.stroke();
                  drawLabel(ctx, String(card.val), bx, by - 8, card.col, 22);
                  drawLabel(ctx, card.label, bx, by + 18, "#cbd5e1", 11);
                });
                ctx.restore();
              }
              ctx.restore();
            }
          }

          /* ================================================================
           * SCENE 2 (109.79 – 204.91s): Staircase -> Stage & Inner Room -> ROMAN STONE ARCH -> 4 Spheres
           * ============================================================== */
          else if (t < 204.91) {
            // 109.8–136s: 3-Step Staircase of Spheres
            const stairA = band(t, 109.79, 136.5, 0.9);
            if (stairA > 0.01) {
              ctx.save();
              ctx.globalAlpha = stairA;
              const climb = smooth(t, 114, 130);
              const steps = [
                { x: 400, y: 430, r: 38, col: "#38bdf8", lbl: "Step 1" },
                { x: 560, y: 345, r: 52, col: "#34d399", lbl: "Step 2" },
                { x: 760, y: 255, r: 72, col: "#fbbf24", lbl: "Step 3 · 8D Symmetry" },
              ];
              ctx.strokeStyle = "rgba(148,163,184,0.4)";
              ctx.lineWidth = 2;
              ctx.beginPath();
              ctx.moveTo(320, 480);
              ctx.lineTo(470, 480);
              ctx.lineTo(470, 410);
              ctx.lineTo(650, 410);
              ctx.lineTo(650, 340);
              ctx.lineTo(890, 340);
              ctx.stroke();
              steps.forEach((st, i) => {
                const show = smooth(climb, i * 0.25, i * 0.25 + 0.35);
                if (show > 0.01) {
                  ctx.save();
                  ctx.globalAlpha *= show;
                  drawGlowCircle(ctx, st.x, st.y, st.r, st.col, 0.22, 0.9, 2.2);
                  const nDots = i === 2 ? 8 : i === 1 ? 4 : 2;
                  for (let k = 0; k < nDots; k++) {
                    const a = clk * (1.2 - i * 0.2) + (k * Math.PI * 2) / nDots;
                    ctx.fillStyle = st.col;
                    ctx.beginPath();
                    ctx.arc(st.x + Math.cos(a) * st.r, st.y + Math.sin(a) * st.r, 4.5, 0, Math.PI * 2);
                    ctx.fill();
                  }
                  drawLabel(ctx, st.lbl, st.x, st.y - st.r - 18, st.col, 14);
                  ctx.restore();
                }
              });
              ctx.restore();
            }

            // 135.5–159.5s: Carve Forbidden Core -> 4D Stage + Compact Inner Room
            const splitA = band(t, 135.5, 160.0, 0.9);
            if (splitA > 0.01) {
              ctx.save();
              ctx.globalAlpha = splitA;
              const split = smooth(t, 139, 147);
              const leftX = lerp(W / 2, 430, split);
              const rightX = lerp(W / 2, 850, split);
              ctx.fillStyle = "rgba(15,23,42,0.82)";
              ctx.strokeStyle = "#38bdf8";
              ctx.lineWidth = 2.2;
              ctx.beginPath();
              ctx.roundRect(leftX - 150, 225, 300, 195, 16);
              ctx.fill();
              ctx.stroke();
              drawLabel(ctx, "4D Theater Stage", leftX, 255, "#7dd3fc", 16);
              drawLabel(ctx, "Space & Time", leftX, 278, "#cbd5e1", 13);
              drawPerson(ctx, leftX - 45 + Math.sin(clk * 2) * 35, 355, 0.85, "#7dd3fc", clk * 5);

              if (split > 0.1) {
                ctx.save();
                ctx.globalAlpha *= split;
                drawGlowCircle(ctx, rightX, 322, 102, "#a78bfa", 0.22, 0.9, 2.2);
                drawLabel(ctx, "Compact Inner Room", rightX, 200, "#c4b5fd", 16);
                drawLabel(ctx, "Forces & Matter", rightX, 444, "#cbd5e1", 13);
                for (let k = 0; k < 6; k++) {
                  const a = clk * 1.5 + (k * Math.PI * 2) / 6;
                  ctx.fillStyle = k % 2 === 0 ? "#34d399" : "#fbbf24";
                  ctx.beginPath();
                  ctx.arc(rightX + Math.cos(a) * 52, 322 + Math.sin(a * 1.5) * 44, 6, 0, Math.PI * 2);
                  ctx.fill();
                }
                ctx.restore();
              }
              drawGlowCircle(ctx, W / 2, 322, 24, "#fb7185", 0.35, 0.9, 2);
              drawLabel(ctx, "No Single Watchtower", W / 2, 160, "#fda4af", 15);
              ctx.restore();
            }

            // 159.1–177.5s: REAL-WORLD ANALOGY — Roman Stone Arch Spanning an Open Doorway (No Central Pillar!)
            const archA = band(t, 159.1, 178.0, 0.9);
            if (archA > 0.01) {
              ctx.save();
              ctx.globalAlpha = archA;
              drawAnalogyPill(ctx, "REAL-WORLD ANALOGY · ROMAN STONE ARCH", W / 2, 128);
              const ax = W / 2;
              const ay = 375;
              const R = 148;
              // Side pillars
              ctx.fillStyle = "rgba(148,163,184,0.22)";
              ctx.strokeStyle = "#cbd5e1";
              ctx.lineWidth = 2;
              ctx.fillRect(ax - R - 26, ay, 48, 120);
              ctx.strokeRect(ax - R - 26, ay, 48, 120);
              ctx.fillRect(ax + R - 22, ay, 48, 120);
              ctx.strokeRect(ax + R - 22, ay, 48, 120);
              // 9 interlocking arch stones leaning against each other
              const nStones = 9;
              for (let i = 0; i < nStones; i++) {
                const a0 = Math.PI + (i / nStones) * Math.PI;
                const a1 = Math.PI + ((i + 1) / nStones) * Math.PI;
                const isKey = i === 4;
                ctx.fillStyle = isKey ? "rgba(251,191,36,0.38)" : "rgba(148,163,184,0.25)";
                ctx.strokeStyle = isKey ? "#fde68a" : "#cbd5e1";
                ctx.lineWidth = 2;
                ctx.beginPath();
                ctx.arc(ax, ay, R + 24, a0 + 0.02, a1 - 0.02);
                ctx.arc(ax, ay, R - 24, a1 - 0.02, a0 + 0.02, true);
                ctx.closePath();
                ctx.fill();
                ctx.stroke();
              }
              // Glowing force arrows passing from stone to stone around the empty doorway
              const flowU = (clk * 0.55) % 1;
              const fAngL = Math.PI * 1.5 - flowU * Math.PI * 0.48;
              const fAngR = Math.PI * 1.5 + flowU * Math.PI * 0.48;
              ctx.fillStyle = "#fde68a";
              ctx.beginPath();
              ctx.arc(ax + Math.cos(fAngL) * R, ay + Math.sin(fAngL) * R, 6, 0, Math.PI * 2);
              ctx.arc(ax + Math.cos(fAngR) * R, ay + Math.sin(fAngR) * R, 6, 0, Math.PI * 2);
              ctx.fill();
              // Open doorway glow + person walking through empty space
              drawPerson(ctx, ax + Math.sin(clk * 1.4) * 35, ay + 70, 1.05, "#7dd3fc", clk * 3.5);
              drawLabel(ctx, "Open Empty Space · No Central Pillar", ax, ay - 22, "#fde68a", 15);
              ctx.restore();
            }

            // 177.0–204.91s: 4 Overlapping Spheres + passing pulses + traveler bouncing off empty core
            const s2Four = smooth(t, 177.0, 180.0);
            if (s2Four > 0.01) {
              ctx.save();
              ctx.globalAlpha = s2Four;
              const pts = drawFourSpheres(ctx, W / 2, H * 0.46, 94, 114, clk * 0.12, true);
              for (let i = 0; i < 4; i++) {
                const a = pts[i];
                const b = pts[(i + 1) % 4];
                const u = (clk * 0.55 + i * 0.25) % 1;
                ctx.fillStyle = "#fde68a";
                ctx.beginPath();
                ctx.arc(lerp(a.x, b.x, u), lerp(a.y, b.y, u), 5, 0, Math.PI * 2);
                ctx.fill();
              }
              const bounce = Math.abs(Math.sin(clk * 2.2));
              ctx.fillStyle = "#ffffff";
              ctx.beginPath();
              ctx.arc(
                W / 2 + (22 + bounce * 68) * Math.cos(clk * 0.9),
                H * 0.46 + (22 + bounce * 68) * Math.sin(clk * 0.9),
                6.5,
                0,
                Math.PI * 2,
              );
              ctx.fill();
              drawLabel(ctx, "Empty Core · No 4-Way Point", W / 2, H * 0.46 + 178, "#fde68a", 15);
              ctx.restore();
            }
          }

          /* ================================================================
           * SCENE 3 (204.91 – 347.2s): Cosmos -> NOISE-CANCELING HEADPHONES -> Quarks Lock -> Einstein & Planets -> Horizon
           * ============================================================== */
          else if (t < 347.2) {
            // 204.9–236s: Scaling up to Cosmos + roaring quantum vacuum energy
            const cIntro = band(t, 204.91, 236.5, 0.9);
            if (cIntro > 0.01) {
              ctx.save();
              ctx.globalAlpha = cIntro;
              const roar = smooth(t, 226, 234);
              drawGlowCircle(ctx, W / 2, 330, 160 + roar * 25, roar > 0.3 ? "#fb7185" : "#38bdf8", 0.22, 0.9, 3);
              drawLabel(ctx, roar > 0.3 ? "Enormous Empty-Space Energy" : "Our Cosmic Neighborhood (U0)", W / 2, 130, roar > 0.3 ? "#fda4af" : "#7dd3fc", 17);
              ctx.restore();
            }

            // 235.9–256.5s: REAL-WORLD ANALOGY — Noise-Canceling Headphones in a Roaring Airport!
            const hpA = band(t, 235.9, 257.0, 0.9);
            if (hpA > 0.01) {
              ctx.save();
              ctx.globalAlpha = hpA;
              drawAnalogyPill(ctx, "REAL-WORLD ANALOGY · NOISE-CANCELING HEADPHONES", W / 2, 128);
              const hx = W / 2;
              const hy = 330;
              // Incoming loud red airport roar waves from left
              ctx.strokeStyle = "#fb7185";
              ctx.lineWidth = 3;
              ctx.beginPath();
              for (let s = 0; s <= 50; s++) {
                const u = s / 50;
                const x = 270 + u * 280;
                const y = hy - 35 + Math.sin(u * 22 - clk * 9) * 28;
                if (s === 0) ctx.moveTo(x, y);
                else ctx.lineTo(x, y);
              }
              ctx.stroke();
              drawLabel(ctx, "Roaring Airport Noise", 400, 245, "#fda4af", 14);

              // Exact opposite gold mirror wave generated by earcup
              ctx.strokeStyle = "#fbbf24";
              ctx.lineWidth = 3;
              ctx.beginPath();
              for (let s = 0; s <= 50; s++) {
                const u = s / 50;
                const x = 270 + u * 280;
                const y = hy + 35 - Math.sin(u * 22 - clk * 9) * 28;
                if (s === 0) ctx.moveTo(x, y);
                else ctx.lineTo(x, y);
              }
              ctx.stroke();
              drawLabel(ctx, "Local Mirror Wave", 400, 415, "#fde68a", 14);

              // Stylized Headphone headband + earcup
              ctx.strokeStyle = "#cbd5e1";
              ctx.lineWidth = 8;
              ctx.beginPath();
              ctx.arc(hx + 30, hy, 78, -Math.PI * 0.85, -Math.PI * 0.15);
              ctx.stroke();
              ctx.fillStyle = "rgba(56,189,248,0.28)";
              ctx.strokeStyle = "#38bdf8";
              ctx.lineWidth = 3;
              ctx.beginPath();
              ctx.roundRect(hx - 62, hy - 46, 36, 92, 16);
              ctx.fill();
              ctx.stroke();

              // Inside ear: DEAD-FLAT calm emerald silence line!
              ctx.strokeStyle = "#34d399";
              ctx.lineWidth = 3.5;
              ctx.beginPath();
              ctx.moveTo(hx - 15, hy);
              ctx.lineTo(950, hy);
              ctx.stroke();
              drawLabel(ctx, "Calm Stillness Inside Your Ear", 815, hy - 34, "#6ee7b7", 15);
              ctx.restore();
            }

            // 256–285s: Quarks lock into Protons/Neutrons inside calm U0 while neighbor storms rage outside
            const qA = band(t, 256.0, 285.5, 0.9);
            if (qA > 0.01) {
              ctx.save();
              ctx.globalAlpha = qA;
              drawGlowCircle(ctx, W / 2, 330, 160, "#38bdf8", 0.18, 0.9, 2.8);
              const lock = smooth(t, 268, 275);
              const qCols = ["#fb7185", "#34d399", "#38bdf8"];
              for (let k = 0; k < 3; k++) {
                const a = clk * 2.2 + (k * Math.PI * 2) / 3;
                const dist = lerp(95, 22, lock);
                ctx.fillStyle = qCols[k];
                ctx.beginPath();
                ctx.arc(W / 2 + Math.cos(a) * dist, 330 + Math.sin(a) * dist, 12, 0, Math.PI * 2);
                ctx.fill();
              }
              drawLabel(ctx, "Quarks Lock into Protons & Neutrons", W / 2, 412, "#fde68a", 14);
              // Neighbor storms outside U0
              [
                { x: 255, y: 245, col: "#34d399", lbl: "U1 Storm" },
                { x: 1025, y: 245, col: "#f59e0b", lbl: "U2 Storm" },
                { x: 1025, y: 430, col: "#a78bfa", lbl: "U3 Storm" },
              ].forEach((n, i) => {
                const wb = Math.sin(clk * 7 + i * 2) * 9;
                drawGlowCircle(ctx, n.x + wb, n.y, 64, n.col, 0.24, 0.85, 2);
                drawLabel(ctx, n.lbl, n.x + wb, n.y, n.col, 13);
              });
              ctx.restore();
            }

            // 284–316s: Opposing Flows Cancel -> Einstein's Gravity & Orbiting Planets
            const einOrb = band(t, 284.0, 317.0, 0.9);
            if (einOrb > 0.01) {
              ctx.save();
              ctx.globalAlpha = einOrb;
              const showEin = smooth(t, 302, 306);
              if (showEin < 0.9) {
                ctx.save();
                ctx.globalAlpha *= 1 - showEin;
                const prog = (clk * 0.7) % 1;
                const lx = lerp(420, 628, prog);
                const rx = lerp(860, 652, prog);
                ctx.strokeStyle = "#38bdf8";
                ctx.lineWidth = 4;
                ctx.beginPath();
                ctx.moveTo(lx - 40, 325);
                ctx.lineTo(lx, 325);
                ctx.stroke();
                ctx.strokeStyle = "#34d399";
                ctx.beginPath();
                ctx.moveTo(rx + 40, 325);
                ctx.lineTo(rx, 325);
                ctx.stroke();
                drawLabel(ctx, "Opposing Boundary Flows Cancel · Zero Cosmic Walls", 640, 240, "#6ee7b7", 16);
                ctx.restore();
              }
              if (showEin > 0.05) {
                ctx.save();
                ctx.globalAlpha *= showEin;
                drawEinsteinBadge(ctx, 360, 325);
                const sx = 725;
                const sy = 330;
                drawGlowCircle(ctx, sx, sy, 34, "#fbbf24", 0.75, 1, 2);
                [
                  { rx: 90, ry: 48, spd: 1.4, col: "#38bdf8", r: 7 },
                  { rx: 145, ry: 78, spd: 0.95, col: "#34d399", r: 9 },
                  { rx: 205, ry: 110, spd: 0.65, col: "#a78bfa", r: 11 },
                ].forEach((o, idx) => {
                  ctx.strokeStyle = "rgba(148,163,184,0.35)";
                  ctx.lineWidth = 1.4;
                  ctx.beginPath();
                  ctx.ellipse(sx, sy, o.rx, o.ry, 0, 0, Math.PI * 2);
                  ctx.stroke();
                  const a = clk * o.spd + idx * 2;
                  ctx.fillStyle = o.col;
                  ctx.beginPath();
                  ctx.arc(sx + Math.cos(a) * o.rx, sy + Math.sin(a) * o.ry, o.r, 0, Math.PI * 2);
                  ctx.fill();
                });
                drawLabel(ctx, "Planets Trace Steady Orbits", sx, 472, "#7dd3fc", 15);
                ctx.restore();
              }
              ctx.restore();
            }

            // 316–347.2s: Gentle Cosmic Horizon Expansion + Astronomer Measuring
            const horA = smooth(t, 316, 319);
            if (horA > 0.01) {
              ctx.save();
              ctx.globalAlpha = horA;
              const breathe = 165 + Math.sin(clk * 1.1) * 14;
              drawGlowCircle(ctx, 640, 325, breathe, "#38bdf8", 0.16, 0.9, 2.5);
              drawAstronomer(ctx, 410, 415, "#fbbf24");
              drawLabel(ctx, "Gentle Dark-Energy Expansion", 640, 128, "#7dd3fc", 17);
              drawLabel(ctx, "Matches Astronomers' Measurements", 640, 526, "#fde68a", 15);
              ctx.restore();
            }
          }

          /* ================================================================
           * SCENE 4 (347.2 – 476.53s): Fluid -> HARBOR BREAKWATERS (Thm 91) -> 3 Layers -> COMPASS ON EARTH & 144 Parcels
           * ============================================================== */
          else if (t < 476.53) {
            // 347.2–377.5s: Turbulent 3D Fluid Flow
            const f1A = band(t, 347.2, 378.0, 0.9);
            if (f1A > 0.01) {
              ctx.save();
              ctx.globalAlpha = f1A;
              for (let k = 0; k < 24; k++) {
                const a = clk * 1.3 + (k * Math.PI * 2) / 24;
                const r = 75 + Math.sin(clk * 2 + k) * 45;
                ctx.strokeStyle = k % 2 === 0 ? "#38bdf8" : "#34d399";
                ctx.lineWidth = 2;
                ctx.beginPath();
                ctx.arc(W / 2 + Math.cos(a) * r, 330 + Math.sin(a) * r * 0.6, 18, a, a + 1.8);
                ctx.stroke();
              }
              drawLabel(ctx, "Turbulent Three-Dimensional Fluid Flow", W / 2, 150, "#7dd3fc", 18);
              ctx.restore();
            }

            // 377.5–423s: REAL-WORLD ANALOGY — Ocean Swells Hitting Concentric Stone Harbor Breakwaters!
            const bwA = band(t, 377.5, 423.5, 0.9);
            if (bwA > 0.01) {
              ctx.save();
              ctx.globalAlpha = bwA;
              drawAnalogyPill(ctx, "REAL-WORLD ANALOGY · HARBOR BREAKWATERS (THEOREM 91)", W / 2, 125);
              const mirror = smooth(t, 410, 415);
              const cx = lerp(W / 2, 435, mirror);
              const cy = 345;
              // Concentric stone breakwater arcs
              [
                { r: 162, col: "#94a3b8", lw: 6 },
                { r: 106, col: "#cbd5e1", lw: 5 },
                { r: 54, col: "#34d399", lw: 3 },
              ].forEach((b) => {
                ctx.strokeStyle = b.col;
                ctx.lineWidth = b.lw;
                ctx.beginPath();
                ctx.arc(cx, cy, b.r, 0.25, Math.PI * 2 - 0.25);
                ctx.stroke();
              });
              // Incoming ocean swells shrinking behind each wall
              const u = (clk * 0.45) % 1;
              const wr = lerp(168, 16, u);
              const jagAmp = 24 * Math.pow(0.0625, u * 1.6);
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
              ctx.strokeStyle = "#38bdf8";
              ctx.lineWidth = 2.8;
              ctx.stroke();
              drawLabel(ctx, "Glass-Calm Inner Harbor", cx, cy + 4, "#6ee7b7", 13);

              if (mirror > 0.05) {
                ctx.save();
                ctx.globalAlpha *= mirror;
                drawGlowCircle(ctx, 845, 345, 145, "#34d399", 0.14, 0.85, 2.2);
                for (let s = 0; s < 36; s++) {
                  const a = (s * 2.39996) % (Math.PI * 2);
                  const r = Math.sqrt((s + 0.5) / 36) * 125;
                  ctx.fillStyle = "#fef3c7";
                  ctx.beginPath();
                  ctx.arc(845 + Math.cos(a) * r, 345 + Math.sin(a) * r, 2.2, 0, Math.PI * 2);
                  ctx.fill();
                }
                drawLabel(ctx, "Uniform Night Sky in Every Direction", 845, 172, "#6ee7b7", 15);
                ctx.restore();
              }
              ctx.restore();
            }

            // 422.7–438.5s: 3 Fluid Layers Weaving Without Colliding
            const layA = band(t, 422.7, 439.0, 0.85);
            if (layA > 0.01) {
              ctx.save();
              ctx.globalAlpha = layA;
              ["#38bdf8", "#34d399", "#fbbf24"].forEach((col, idx) => {
                ctx.beginPath();
                ctx.strokeStyle = col;
                ctx.lineWidth = 7;
                for (let s = 0; s <= 70; s++) {
                  const u = s / 70;
                  const x = 310 + u * 660;
                  const y = 265 + idx * 65 + Math.sin(u * 8 - clk * 3 + idx * 1.4) * 20;
                  if (s === 0) ctx.moveTo(x, y);
                  else ctx.lineTo(x, y);
                }
                ctx.stroke();
              });
              drawLabel(ctx, "Three Fluid Layers Weave Without Colliding", W / 2, 175, "#e2e8f0", 17);
              ctx.restore();
            }

            // 438.0–476.53s: REAL-WORLD ANALOGY — Compass Carried Around Curved Earth -> 144 Fluid Parcels Twist 9.409°
            const compA = smooth(t, 438.0, 441.0);
            if (compA > 0.01) {
              ctx.save();
              ctx.globalAlpha = compA;
              const toParcels = smooth(t, 452, 456);
              if (toParcels < 0.9) {
                ctx.save();
                ctx.globalAlpha *= 1 - toParcels;
                drawAnalogyPill(ctx, "REAL-WORLD ANALOGY · COMPASS ON A CURVED GLOBE", W / 2, 128);
                // Globe with triangular North -> East -> South journey
                const gx = W / 2;
                const gy = 345;
                drawGlowCircle(ctx, gx, gy, 132, "#38bdf8", 0.16, 0.85, 2.2);
                ctx.strokeStyle = "#fde68a";
                ctx.lineWidth = 2.6;
                ctx.beginPath();
                ctx.moveTo(gx, gy - 115); // North pole
                ctx.quadraticCurveTo(gx - 70, gy, gx - 55, gy + 65);
                ctx.quadraticCurveTo(gx, gy + 95, gx + 65, gy + 65);
                ctx.quadraticCurveTo(gx + 70, gy, gx, gy - 115);
                ctx.stroke();
                // Rotating compass needle remembering its curved journey
                const prog = (clk * 0.4) % 1;
                const rot = prog * 1.1;
                ctx.save();
                ctx.translate(gx, gy + 5);
                ctx.rotate(rot);
                ctx.strokeStyle = "#fb7185";
                ctx.lineWidth = 4;
                ctx.beginPath();
                ctx.moveTo(0, -34);
                ctx.lineTo(0, 34);
                ctx.stroke();
                ctx.fillStyle = "#fb7185";
                ctx.beginPath();
                ctx.moveTo(0, -40);
                ctx.lineTo(-7, -24);
                ctx.lineTo(7, -24);
                ctx.closePath();
                ctx.fill();
                ctx.restore();
                drawLabel(ctx, "Walk North · Turn East · Return Rotated", gx, 505, "#fde68a", 15);
                ctx.restore();
              }
              if (toParcels > 0.05) {
                ctx.save();
                ctx.globalAlpha *= toParcels;
                const twist = smooth(t, 456, 466);
                for (let i = 0; i < 48; i++) {
                  const a = (i / 48) * Math.PI * 2 + clk * 0.7;
                  const r = 135 + Math.cos(a * 3 + clk * 2) * (12 + 24 * twist);
                  ctx.fillStyle = twist > 0.4 ? "#fbbf24" : "#38bdf8";
                  ctx.beginPath();
                  ctx.arc(W / 2 + Math.cos(a) * r, 335 + Math.sin(a) * r * 0.62, 4.2, 0, Math.PI * 2);
                  ctx.fill();
                }
                drawLabel(ctx, "144 Fluid Parcels Return Twisted by 9.409°", W / 2, 155, "#fde68a", 17);
                ctx.restore();
              }
              ctx.restore();
            }
          }

          /* ================================================================
           * SCENE 5 (476.53 – 596.59s): Module 47 -> GUITAR STRING (Thm 145) -> RIVERBANK & BOAT (Thm 146) -> Light Cone
           * ============================================================== */
          else if (t < 596.59) {
            // 476.5–501s: Module 47 Bridge
            const brA = band(t, 476.53, 501.5, 0.9);
            if (brA > 0.01) {
              ctx.save();
              ctx.globalAlpha = brA;
              ctx.strokeStyle = "#fbbf24";
              ctx.lineWidth = 3;
              ctx.beginPath();
              ctx.moveTo(340, 360);
              ctx.quadraticCurveTo(640, 220, 940, 360);
              ctx.stroke();
              [
                { x: 400, lbl: "Quantum Overlaps", col: "#38bdf8" },
                { x: 640, lbl: "Emergence of Time", col: "#fbbf24" },
                { x: 880, lbl: "Particle Families", col: "#a78bfa" },
              ].forEach((p) => {
                drawGlowCircle(ctx, p.x, 345, 42, p.col, 0.25, 0.9, 2);
                drawLabel(ctx, p.lbl, p.x, 412, p.col, 14);
              });
              drawLabel(ctx, "Module 47 · Theorems 145–147 (Drafted · Compile Pending)", W / 2, 165, "#fde68a", 17);
              ctx.restore();
            }

            // 500.3–545.5s: REAL-WORLD ANALOGY — Plucked Guitar String Singing in Whole Standing Waves (Thm 145)
            const gtrA = band(t, 500.3, 546.0, 0.9);
            if (gtrA > 0.01) {
              ctx.save();
              ctx.globalAlpha = gtrA;
              drawAnalogyPill(ctx, "REAL-WORLD ANALOGY · PLUCKED GUITAR STRING (THEOREM 145)", W / 2, 128);
              const nHarm = (Math.floor(clk * 0.6) % 3) + 1; // 1, 2, 3 whole waves
              // Two frets
              ctx.fillStyle = "#cbd5e1";
              ctx.fillRect(350, 265, 10, 120);
              ctx.fillRect(920, 265, 10, 120);
              drawLabel(ctx, "Fret 1", 355, 405, "#94a3b8", 12);
              drawLabel(ctx, "Fret 2", 925, 405, "#94a3b8", 12);
              // Vibrating standing wave string
              ctx.strokeStyle = "#fde68a";
              ctx.lineWidth = 3.5;
              ctx.beginPath();
              for (let s = 0; s <= 90; s++) {
                const u = s / 90;
                const x = 360 + u * 560;
                const y = 325 + Math.sin(u * Math.PI * nHarm) * Math.sin(clk * 14) * 44;
                if (s === 0) ctx.moveTo(x, y);
                else ctx.lineTo(x, y);
              }
              ctx.stroke();
              // Two observers comparing whole steps underneath
              drawPerson(ctx, 430, 488, 0.85, "#7dd3fc", 0);
              drawPerson(ctx, 850, 488, 0.85, "#6ee7b7", 0);
              drawLabel(ctx, `Whole Standing Wave #${nHarm} · Never Broken Half-Fractions`, W / 2, 438, "#fde68a", 15);
              ctx.restore();
            }

            // 545.2–568s: REAL-WORLD ANALOGY — Hiker Walking Back & Forth on Riverbank vs Boat Drifting Downstream!
            const rivA = band(t, 545.2, 568.5, 0.9);
            if (rivA > 0.01) {
              ctx.save();
              ctx.globalAlpha = rivA;
              drawAnalogyPill(ctx, "REAL-WORLD ANALOGY · RIVERBANK & CURRENT (THEOREM 146)", W / 2, 128);
              // Top riverbank + hiker walking freely left & right
              ctx.fillStyle = "rgba(52,211,153,0.16)";
              ctx.fillRect(280, 275, 720, 32);
              const hx = 640 + Math.sin(clk * 1.8) * 165;
              drawPerson(ctx, hx, 255, 1.05, "#6ee7b7", clk * 5.5);
              drawLabel(ctx, "Hiker Walks Freely Back & Forth (Space)", 640, 200, "#6ee7b7", 15);
              // Flowing blue river below + boat carried strictly downstream ->
              ctx.fillStyle = "rgba(56,189,248,0.22)";
              ctx.fillRect(280, 325, 720, 110);
              // River current lines
              ctx.strokeStyle = "rgba(125,211,252,0.5)";
              ctx.lineWidth = 2;
              for (let k = 0; k < 6; k++) {
                const rx = 290 + (((clk * 95 + k * 125) % 690));
                const ry = 345 + (k % 3) * 32;
                ctx.beginPath();
                ctx.moveTo(rx, ry);
                ctx.lineTo(rx + 42, ry);
                ctx.stroke();
              }
              // Boat drifting strictly left -> right
              const bx = 320 + ((clk * 90) % 620);
              ctx.fillStyle = "#fbbf24";
              ctx.beginPath();
              ctx.moveTo(bx - 28, 378);
              ctx.lineTo(bx + 28, 378);
              ctx.lineTo(bx + 18, 394);
              ctx.lineTo(bx - 18, 394);
              ctx.closePath();
              ctx.fill();
              ctx.fillStyle = "#fef3c7";
              ctx.beginPath();
              ctx.moveTo(bx, 378);
              ctx.lineTo(bx, 344);
              ctx.lineTo(bx + 20, 372);
              ctx.closePath();
              ctx.fill();
              drawLabel(ctx, "Boat Carried Strictly Downstream (Time →)", 640, 466, "#fde68a", 15);
              ctx.restore();
            }

            // 567.6–596.59s: All-Space World Breaks Down vs Space + Time Light Cone
            const lcA = smooth(t, 567.6, 570.5);
            if (lcA > 0.01) {
              ctx.save();
              ctx.globalAlpha = lcA;
              const jx = Math.sin(clk * 25) * 3;
              drawGlowCircle(ctx, 430 + jx, 330, 88, "#fb7185", 0.22, 0.9, 2.5);
              ctx.strokeStyle = "#fb7185";
              ctx.lineWidth = 3.5;
              ctx.beginPath();
              ctx.moveTo(365, 265);
              ctx.lineTo(495, 395);
              ctx.moveTo(495, 265);
              ctx.lineTo(365, 395);
              ctx.stroke();
              drawLabel(ctx, "All-Space World Breaks Down", 430, 455, "#fda4af", 15);

              const cx = 840;
              const cy = 330;
              ctx.strokeStyle = "#38bdf8";
              ctx.lineWidth = 2.6;
              ctx.beginPath();
              ctx.moveTo(cx - 88, cy - 102);
              ctx.lineTo(cx + 88, cy + 102);
              ctx.moveTo(cx + 88, cy - 102);
              ctx.lineTo(cx - 88, cy + 102);
              ctx.stroke();
              ctx.beginPath();
              ctx.ellipse(cx, cy - 102, 88, 18, 0, 0, Math.PI * 2);
              ctx.stroke();
              ctx.beginPath();
              ctx.ellipse(cx, cy + 102, 88, 18, 0, 0, Math.PI * 2);
              ctx.stroke();
              const lp = (clk * 0.6) % 1;
              ctx.strokeStyle = `rgba(253,230,138,${1 - lp})`;
              ctx.lineWidth = 3;
              ctx.beginPath();
              ctx.ellipse(cx, cy - lp * 102, lp * 88, lp * 18, 0, 0, Math.PI * 2);
              ctx.stroke();
              drawLabel(ctx, "Space + Time · Light Cones & Causality", cx, 462, "#7dd3fc", 15);
              ctx.restore();
            }
          }

          /* ================================================================
           * SCENE 6 (596.59 – 700.76s): CRYSTAL PRISM (Thm 147) -> Leptons & Nucleus -> THREE PIANO OCTAVES & 3 Seams
           * ============================================================== */
          else if (t < 700.76) {
            // 596.6–656.5s: Sunlight through Crystal Glass Prism -> Leptons untouched vs 3-Color Quarks Nucleus
            const prA = band(t, 596.59, 657.0, 0.9);
            if (prA > 0.01) {
              ctx.save();
              ctx.globalAlpha = prA;
              drawAnalogyPill(ctx, "REAL-WORLD ANALOGY · SUNLIGHT THROUGH A GLASS PRISM (THEOREM 147)", W / 2, 128);
              ctx.strokeStyle = "#f8fafc";
              ctx.lineWidth = 5;
              ctx.beginPath();
              ctx.moveTo(270, 335);
              ctx.lineTo(485, 335);
              ctx.stroke();
              ctx.fillStyle = "rgba(56,189,248,0.18)";
              ctx.strokeStyle = "#7dd3fc";
              ctx.lineWidth = 2.6;
              ctx.beginPath();
              ctx.moveTo(525, 240);
              ctx.lineTo(455, 405);
              ctx.lineTo(595, 405);
              ctx.closePath();
              ctx.fill();
              ctx.stroke();
              drawLabel(ctx, "Crystal Prism", 525, 432, "#7dd3fc", 14);

              const splitU = smooth(t, 608, 616);
              if (splitU > 0.05) {
                ctx.save();
                ctx.globalAlpha *= splitU;
                // Top: Leptons untouched
                ctx.strokeStyle = "#fbbf24";
                ctx.lineWidth = 3;
                ctx.beginPath();
                ctx.moveTo(560, 305);
                ctx.lineTo(940, 235);
                ctx.stroke();
                const lx = 590 + ((clk * 110) % 320);
                const ly = lerp(300, 238, (lx - 590) / 320);
                ctx.fillStyle = "#fde68a";
                ctx.beginPath();
                ctx.arc(lx, ly, 8, 0, Math.PI * 2);
                ctx.fill();
                drawLabel(ctx, "Electrons & Neutrinos · Untouched by Strong Force", 785, 198, "#fde68a", 14);

                // Bottom: 3 Colored Quarks bound in Atomic Nucleus
                ctx.strokeStyle = "#a78bfa";
                ctx.lineWidth = 3;
                ctx.beginPath();
                ctx.moveTo(560, 365);
                ctx.lineTo(790, 415);
                ctx.stroke();
                const qCols = ["#fb7185", "#34d399", "#38bdf8"];
                const qPts = qCols.map((col, idx) => {
                  const a = clk * 2.1 + (idx * Math.PI * 2) / 3;
                  return { x: 840 + Math.cos(a) * 36, y: 418 + Math.sin(a) * 32, col };
                });
                ctx.strokeStyle = "rgba(253,230,138,0.75)";
                ctx.lineWidth = 2.4;
                ctx.beginPath();
                ctx.moveTo(qPts[0].x, qPts[0].y);
                ctx.lineTo(qPts[1].x, qPts[1].y);
                ctx.lineTo(qPts[2].x, qPts[2].y);
                ctx.closePath();
                ctx.stroke();
                qPts.forEach((qp) => {
                  ctx.fillStyle = qp.col;
                  ctx.beginPath();
                  ctx.arc(qp.x, qp.y, 13, 0, Math.PI * 2);
                  ctx.fill();
                });
                drawLabel(ctx, "3-Color Quarks Bound Inside Every Atomic Nucleus", 815, 484, "#c4b5fd", 14);
                ctx.restore();
              }
              ctx.restore();
            }

            // 656.0–700.76s: REAL-WORLD ANALOGY — Three Ascending Piano Octaves + 3 Bordering Seams (48 States)
            const genA = smooth(t, 656.0, 659.0);
            if (genA > 0.01) {
              ctx.save();
              ctx.globalAlpha = genA;
              drawAnalogyPill(ctx, "REAL-WORLD ANALOGY · THREE PIANO OCTAVES (48 MATTER STATES)", W / 2, 125);
              const activeOct = Math.floor(clk * 0.65) % 3;
              // Piano keyboard across lower-center with 3 highlighted octaves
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
                  ctx.fillStyle = hot && chordKey ? octCols[oct] : "rgba(226,232,240,0.16)";
                  ctx.strokeStyle = hot ? octCols[oct] : "rgba(148,163,184,0.35)";
                  ctx.lineWidth = 1.4;
                  ctx.beginPath();
                  ctx.roundRect(kx, 320, 28, 120, 4);
                  ctx.fill();
                  ctx.stroke();
                }
                // Black keys
                for (const bk of [0, 1, 3, 4, 5]) {
                  ctx.fillStyle = "#090f1e";
                  ctx.fillRect(bx + bk * 32 + 20, 320, 16, 70);
                }
                drawLabel(ctx, octLabels[oct], bx + 110, 468, hot ? octCols[oct] : "#94a3b8", 12);
              }
              // Rising musical chord notes above active octave
              const noteX = 395 + activeOct * 240;
              const noteY = 270 - ((clk * 30) % 35);
              drawGlowCircle(ctx, noteX, noteY, 22, octCols[activeOct], 0.35, 0.95, 2);
              drawLabel(ctx, "♪", noteX, noteY + 1, "#ffffff", 22);
              drawLabel(ctx, "Three Bordering Seams · 3 × 16 = 48 Fundamental States", W / 2, 200, "#fde68a", 16);
              ctx.restore();
            }
          }

          /* ================================================================
           * SCENE 7 (700.76 – 797.3s): 8-Track Constellation -> NAUTICAL CHART & OPEN OCEAN -> Open Invitation
           * ============================================================== */
          else {
            // 700.8–740s: 8-Track Constellation
            const trA = band(t, 700.76, 740.5, 0.9);
            if (trA > 0.01) {
              ctx.save();
              ctx.globalAlpha = trA;
              drawFourSpheres(ctx, W / 2, 330, 56, 68, clk * 0.16, true);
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
                ctx.fillStyle = col;
                ctx.beginPath();
                ctx.arc(x, y, 6.5, 0, Math.PI * 2);
                ctx.fill();
                drawLabel(ctx, tr, x, y + (y < 330 ? -18 : 18), col, 13);
              });
              ctx.restore();
            }

            // 739.8–781s: REAL-WORLD ANALOGY — Explorer's Nautical Chart & Lighthouse Meeting the Open Ocean!
            const seaA = band(t, 739.8, 781.5, 0.9);
            if (seaA > 0.01) {
              ctx.save();
              ctx.globalAlpha = seaA;
              drawAnalogyPill(ctx, "REAL-WORLD ANALOGY · CHARTED COASTLINE & OPEN OCEAN", W / 2, 125);
              // Charted coastline & lighthouse on left
              ctx.fillStyle = "rgba(52,211,153,0.18)";
              ctx.strokeStyle = "#34d399";
              ctx.lineWidth = 2.5;
              ctx.beginPath();
              ctx.moveTo(220, 480);
              ctx.lineTo(220, 290);
              ctx.quadraticCurveTo(420, 270, 515, 360);
              ctx.quadraticCurveTo(545, 420, 495, 480);
              ctx.closePath();
              ctx.fill();
              ctx.stroke();
              // Lighthouse beam sweeping out toward open horizons
              ctx.fillStyle = "#e2e8f0";
              ctx.fillRect(415, 250, 20, 62);
              const beam = ctx.createLinearGradient(435, 260, 960, 260);
              beam.addColorStop(0, "rgba(253,230,138,0.4)");
              beam.addColorStop(1, "rgba(253,230,138,0)");
              ctx.fillStyle = beam;
              ctx.beginPath();
              ctx.moveTo(435, 260);
              ctx.lineTo(980, 185 + Math.sin(clk * 1.2) * 28);
              ctx.lineTo(980, 345 + Math.sin(clk * 1.2) * 28);
              ctx.closePath();
              ctx.fill();
              drawLabel(ctx, "Surveyed & Verified", 365, 395, "#6ee7b7", 15);
              drawLabel(ctx, "3,900 Theorems", 365, 420, "#cbd5e1", 13);

              // Open ocean waves & 5 Open Horizon buoys on right
              const horizons = [
                { x: 685, y: 230, lbl: "Born Rule" },
                { x: 865, y: 255, lbl: "Planck's Constant" },
                { x: 725, y: 340, lbl: "Strong-Force Mass Gap" },
                { x: 910, y: 375, lbl: "Exact Particle Weights" },
                { x: 760, y: 450, lbl: "Millennium Frontiers" },
              ];
              horizons.forEach((hz, i) => {
                const bob = Math.sin(clk * 2 + i) * 4;
                ctx.fillStyle = "#040710";
                ctx.strokeStyle = "#fde68a";
                ctx.lineWidth = 2;
                ctx.beginPath();
                ctx.arc(hz.x, hz.y + bob, 7.5, 0, Math.PI * 2);
                ctx.fill();
                ctx.stroke();
                drawLabel(ctx, hz.lbl, hz.x + 14, hz.y + bob, "#fef3c7", 13, "left");
              });
              ctx.restore();
            }

            // 780–797.3s: Final Open Invitation Card
            const endCard = smooth(t, 780, 784);
            if (endCard > 0.05) {
              ctx.save();
              ctx.globalAlpha = endCard;
              ctx.fillStyle = "rgba(7,13,26,0.9)";
              ctx.strokeStyle = "rgba(253,230,138,0.5)";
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
            ctx.fillStyle = "rgba(7,13,26,0.84)";
            ctx.strokeStyle = "rgba(148,163,184,0.24)";
            ctx.lineWidth = 1.2;
            ctx.beginPath();
            ctx.roundRect(boxX, H - 108, boxW, 82, 16);
            ctx.fill();
            ctx.stroke();
            drawLabel(ctx, cap.title.toUpperCase(), 605, H - 88, "#7dd3fc", 11);

            // Auto-wrap caption line cleanly inside boxW - 36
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
      }
      raf = requestAnimationFrame(draw);
    };

    raf = requestAnimationFrame(draw);
    return () => cancelAnimationFrame(raf);
  }, []);

  return <canvas ref={canvasRef} className="h-full w-full block" />;
}
