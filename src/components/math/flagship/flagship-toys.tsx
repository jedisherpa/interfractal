import { useEffect, useRef, useState } from "react";
import { RotateCcw, Sparkles } from "lucide-react";

type ToyProps = {
  onInteract?: () => void;
};

/* ============================================================================
 * SCENE 1 — "Press the Orange Peel Flat" (Single Map Tears -> 4-Sphere Balance)
 * ========================================================================== */
const CRACK_PATHS = [
  "M 110 62 L 94 48 L 78 52 L 66 38",
  "M 110 62 L 128 45 L 146 50 L 158 34",
  "M 110 62 L 92 78 L 74 74 L 62 92",
  "M 110 62 L 126 80 L 144 86 L 156 96",
  "M 110 62 L 112 36 L 104 20",
  "M 110 62 L 108 90 L 118 106",
];

export function Scene1MapStressToy({ onInteract }: ToyProps) {
  const [stress, setStress] = useState(0); // 0..3 tearing, 4 = 4 overlapping neighborhoods
  const [pulse, setPulse] = useState(0);
  const [shake, setShake] = useState(false);

  const isBalanced = stress >= 4;
  const labels = ["Calm", "Stretching", "Tearing", "Splitting!", "Balanced"];

  function pushStress() {
    onInteract?.();
    if (!isBalanced) {
      setStress((s) => s + 1);
      setShake(true);
      window.setTimeout(() => setShake(false), 260);
    } else {
      setPulse((p) => p + 1);
    }
  }

  return (
    <div className="space-y-2.5">
      <div
        className={`relative h-[126px] w-full overflow-hidden rounded-xl border border-slate-700/60 bg-[#050914]/90 transition-transform ${
          shake ? "translate-x-[2px] -translate-y-[1px]" : ""
        }`}
      >
        <svg viewBox="0 0 220 124" className="h-full w-full">
          {!isBalanced ? (
            <g>
              <ellipse
                cx="110"
                cy="62"
                rx={40 + stress * 7}
                ry={40 - stress * 4}
                fill={stress >= 2 ? "#fb7185" : "#f59e0b"}
                fillOpacity="0.22"
                stroke={stress >= 2 ? "#fb7185" : "#fbbf24"}
                strokeWidth="1.7"
              />
              <circle cx="110" cy="62" r="4.5" fill="#fde68a" />
              {CRACK_PATHS.slice(0, stress * 2).map((d, i) => (
                <path
                  key={i}
                  d={d}
                  fill="none"
                  stroke="#fb7185"
                  strokeWidth="1.8"
                  strokeLinecap="round"
                />
              ))}
              <text x="110" y="115" textAnchor="middle" className="fill-slate-400 font-mono text-[9px]">
                {stress === 0
                  ? "Pressing a curved peel flat"
                  : stress < 3
                    ? "Edges ripping under pressure"
                    : "One more press breaks it apart"}
              </text>
            </g>
          ) : (
            <g>
              {[
                { cx: 88, cy: 52, col: "#38bdf8", lbl: "U0" },
                { cx: 132, cy: 52, col: "#34d399", lbl: "U1" },
                { cx: 110, cy: 36, col: "#f59e0b", lbl: "U2" },
                { cx: 110, cy: 76, col: "#a78bfa", lbl: "U3" },
              ].map((s, idx) => (
                <g key={s.lbl}>
                  <circle
                    cx={s.cx}
                    cy={s.cy}
                    r={25 + (pulse % 2 === 1 ? 1.5 : 0)}
                    fill={s.col}
                    fillOpacity="0.16"
                    stroke={s.col}
                    strokeWidth="1.4"
                    className="transition-all duration-300"
                    style={{ transitionDelay: `${idx * 35}ms` }}
                  />
                  <text
                    x={s.cx + (idx === 0 ? -10 : idx === 1 ? 10 : 0)}
                    y={s.cy + (idx === 2 ? -8 : idx === 3 ? 12 : 3)}
                    textAnchor="middle"
                    fill={s.col}
                    className="font-mono text-[9px] font-semibold"
                  >
                    {s.lbl}
                  </text>
                </g>
              ))}
              <circle cx="110" cy="56" r="5" fill="#050914" stroke="#fde68a" strokeWidth="1.6" />
              <text x="110" y="115" textAnchor="middle" className="fill-emerald-300 font-mono text-[9px]">
                {pulse > 0
                  ? `Wave #${pulse} shared across 4 seams`
                  : "4 neighborhoods balanced · empty core"}
              </text>
            </g>
          )}
        </svg>
      </div>

      <div className="flex items-center justify-between gap-2 font-mono text-[10px]">
        <span className="text-slate-400">MAP TENSION</span>
        <span className={isBalanced ? "text-emerald-300" : stress >= 2 ? "text-rose-300" : "text-amber-300"}>
          {labels[stress]}
        </span>
      </div>

      <div className="flex items-center gap-2">
        <button
          type="button"
          onClick={pushStress}
          className={`flex-1 rounded-lg border px-2.5 py-1.5 font-mono text-[11px] font-medium transition ${
            isBalanced
              ? "border-emerald-400/50 bg-emerald-400/15 text-emerald-200 hover:bg-emerald-400/25"
              : "border-rose-400/50 bg-rose-400/15 text-rose-200 hover:bg-rose-400/25"
          }`}
        >
          {isBalanced ? "✦ Test 4-Sphere Balance" : `Press Flat (${stress}/3)`}
        </button>
        {stress > 0 && (
          <button
            type="button"
            onClick={() => {
              onInteract?.();
              setStress(0);
              setPulse(0);
            }}
            title="Reset"
            className="rounded-lg border border-slate-700 bg-slate-900/80 p-1.5 text-slate-300 hover:border-slate-500 hover:text-white"
          >
            <RotateCcw size={13} />
          </button>
        )}
      </div>
    </div>
  );
}

/* ============================================================================
 * SCENE 2 — "Try to Stand in All 4 Spheres" (Stone Arch / Empty Core Repulsion)
 * ========================================================================== */
const S2_SPHERES = [
  { id: "U0", cx: 88, cy: 62, r: 42, col: "#38bdf8" },
  { id: "U1", cx: 132, cy: 62, r: 42, col: "#34d399" },
  { id: "U2", cx: 110, cy: 42, r: 42, col: "#f59e0b" },
  { id: "U3", cx: 110, cy: 82, r: 42, col: "#a78bfa" },
];
const S2_CENTER = { x: 110, y: 62, minR: 21 };

export function Scene2HollowCoreToy({ onInteract }: ToyProps) {
  const svgRef = useRef<SVGSVGElement | null>(null);
  const [probe, setProbe] = useState({ x: 76, y: 62 });
  const [pointer, setPointer] = useState<{ x: number; y: number } | null>(null);
  const [repelled, setRepelled] = useState(false);
  const [attempts, setAttempts] = useState(0);
  const wasRepelledRef = useRef(false);

  function updateFromEvent(e: React.PointerEvent<SVGSVGElement>) {
    const svg = svgRef.current;
    if (!svg) return;
    const rect = svg.getBoundingClientRect();
    const px = Math.max(14, Math.min(206, ((e.clientX - rect.left) / rect.width) * 220));
    const py = Math.max(14, Math.min(118, ((e.clientY - rect.top) / rect.height) * 132));
    setPointer({ x: px, y: py });

    const dx = px - S2_CENTER.x;
    const dy = py - S2_CENTER.y;
    const dist = Math.hypot(dx, dy);

    if (dist < S2_CENTER.minR) {
      const ang = dist < 0.001 ? 0 : Math.atan2(dy, dx);
      setProbe({
        x: S2_CENTER.x + Math.cos(ang) * S2_CENTER.minR,
        y: S2_CENTER.y + Math.sin(ang) * S2_CENTER.minR,
      });
      setRepelled(true);
      if (!wasRepelledRef.current) {
        wasRepelledRef.current = true;
        setAttempts((a) => a + 1);
      }
    } else {
      setProbe({ x: px, y: py });
      setRepelled(false);
      wasRepelledRef.current = false;
    }
  }

  const inside = S2_SPHERES.filter((s) => Math.hypot(probe.x - s.cx, probe.y - s.cy) <= s.r).slice(0, 3);
  const count = inside.length;

  return (
    <div className="space-y-2">
      <div className="relative h-[142px] w-full overflow-hidden rounded-xl border border-slate-700/60 bg-[#050914]/90">
        <svg
          ref={svgRef}
          viewBox="0 0 220 132"
          className="h-full w-full cursor-grab touch-none active:cursor-grabbing"
          onPointerDown={(e) => {
            e.stopPropagation();
            onInteract?.();
            e.currentTarget.setPointerCapture(e.pointerId);
            updateFromEvent(e);
          }}
          onPointerMove={(e) => {
            if (e.buttons > 0 || e.pressure > 0) updateFromEvent(e);
          }}
          onPointerUp={() => setPointer(null)}
        >
          {S2_SPHERES.map((s) => {
            const active = inside.some((x) => x.id === s.id);
            return (
              <circle
                key={s.id}
                cx={s.cx}
                cy={s.cy}
                r={s.r}
                fill={s.col}
                fillOpacity={active ? 0.24 : 0.07}
                stroke={s.col}
                strokeWidth={active ? 1.8 : 1.0}
                strokeOpacity={active ? 0.95 : 0.45}
              />
            );
          })}
          <circle
            cx={S2_CENTER.x}
            cy={S2_CENTER.y}
            r={S2_CENTER.minR - 4}
            fill="#050914"
            stroke="#fde68a"
            strokeWidth={repelled ? 2.2 : 1.3}
            strokeDasharray={repelled ? undefined : "3 3"}
          />
          <text x={S2_CENTER.x} y={S2_CENTER.y + 3} textAnchor="middle" className="fill-amber-200 font-mono text-[8px] font-bold">
            EMPTY
          </text>

          {repelled && pointer && (
            <line
              x1={probe.x}
              y1={probe.y}
              x2={pointer.x}
              y2={pointer.y}
              stroke="#fde68a"
              strokeWidth="1.2"
              strokeDasharray="2 2"
              opacity="0.8"
            />
          )}

          <circle cx={probe.x} cy={probe.y} r="7" fill="#ffffff" fillOpacity="0.22" />
          <circle cx={probe.x} cy={probe.y} r="4.2" fill="#ffffff" stroke="#38bdf8" strokeWidth="1.3" />
        </svg>
      </div>

      <div className="flex items-center justify-between gap-2 font-mono text-[10px]">
        <span className={repelled ? "text-amber-300" : count === 3 ? "text-violet-300" : count === 2 ? "text-emerald-300" : "text-cyan-300"}>
          {repelled
            ? "All 4 at once? Center is empty!"
            : count === 0
              ? "Drag into the spheres"
              : `Inside ${count} of 4 (${inside.map((s) => s.id).join(", ")})`}
        </span>
        {attempts > 0 && <span className="text-slate-400">Tries: {attempts}</span>}
      </div>
    </div>
  );
}

/* ============================================================================
 * SCENE 3 — "Noise-Canceling Cosmos" (Local Mirror Wave Keeps U0 Calm)
 * ========================================================================== */
export function Scene3VacuumLockToy({ onInteract }: ToyProps) {
  const canvasRef = useRef<HTMLCanvasElement | null>(null);
  const stateRef = useRef({
    ewSpike: 0,
    qcdSpike: 0,
    neighborNoise: 0,
    vacHist: new Array<number>(96).fill(0),
    u1Hist: new Array<number>(96).fill(0),
    u2Hist: new Array<number>(96).fill(0),
    t: 0,
  });
  const [lastEvent, setLastEvent] = useState("Our neighborhood stays calm & flat");

  useEffect(() => {
    let raf = 0;
    const render = () => {
      const c = canvasRef.current;
      if (c) {
        const ctx = c.getContext("2d");
        if (ctx) {
          const st = stateRef.current;
          st.t += 0.08;
          st.ewSpike *= 0.94;
          st.qcdSpike *= 0.93;
          st.neighborNoise *= 0.95;

          const vacVal =
            Math.sin(st.t * 1.4) * 0.08 +
            st.ewSpike * (0.85 + 0.15 * Math.sin(st.t * 9)) +
            st.qcdSpike * (0.6 + 0.2 * Math.cos(st.t * 11));
          const u1Val = Math.sin(st.t * 1.1) * 0.12 + st.neighborNoise * Math.sin(st.t * 7.3);
          const u2Val = Math.cos(st.t * 0.9) * 0.12 + st.neighborNoise * Math.cos(st.t * 5.9);

          st.vacHist.push(vacVal);
          st.vacHist.shift();
          st.u1Hist.push(u1Val);
          st.u1Hist.shift();
          st.u2Hist.push(u2Val);
          st.u2Hist.shift();

          const W = c.width;
          const H = c.height;
          ctx.clearRect(0, 0, W, H);

          ctx.strokeStyle = "rgba(148,163,184,0.12)";
          ctx.lineWidth = 1;
          for (const y of [28, 56, 84, 108]) {
            ctx.beginPath();
            ctx.moveTo(0, y);
            ctx.lineTo(W, y);
            ctx.stroke();
          }

          const drawLine = (arr: number[], baseY: number, scale: number, col: string, lw = 1.6) => {
            ctx.beginPath();
            ctx.strokeStyle = col;
            ctx.lineWidth = lw;
            for (let i = 0; i < arr.length; i++) {
              const x = (i / (arr.length - 1)) * W;
              const y = baseY - arr[i] * scale;
              if (i === 0) ctx.moveTo(x, y);
              else ctx.lineTo(x, y);
            }
            ctx.stroke();
          };

          drawLine(st.vacHist, 34, 24, "#fb7185", 1.7);
          drawLine(
            st.vacHist.map((v) => -v),
            78,
            24,
            "#f59e0b",
            1.7,
          );
          ctx.beginPath();
          ctx.strokeStyle = "#34d399";
          ctx.lineWidth = 2.2;
          ctx.moveTo(0, 56);
          ctx.lineTo(W, 56);
          ctx.stroke();

          drawLine(st.u1Hist, 108, 12, "#38bdf8", 1.1);
          drawLine(st.u2Hist, 108, 12, "#a78bfa", 1.1);

          ctx.font = "9px monospace";
          ctx.fillStyle = "rgba(251,113,133,0.9)";
          ctx.fillText("SURGE", 5, 13);
          ctx.fillStyle = "rgba(52,211,153,0.95)";
          ctx.fillText("CALM U0", 5, 52);
          ctx.fillStyle = "rgba(245,158,11,0.9)";
          ctx.fillText("MIRROR", 5, 92);
          ctx.fillStyle = "rgba(167,139,250,0.85)";
          ctx.fillText("NEIGHBORS", 5, 118);
        }
      }
      raf = requestAnimationFrame(render);
    };
    raf = requestAnimationFrame(render);
    return () => cancelAnimationFrame(raf);
  }, []);

  return (
    <div className="space-y-2">
      <div className="overflow-hidden rounded-xl border border-slate-700/60 bg-[#050914]/90">
        <canvas ref={canvasRef} width={256} height={124} className="block h-[124px] w-full" />
      </div>
      <div className="font-mono text-[10px] text-emerald-300">{lastEvent}</div>
      <div className="grid grid-cols-3 gap-1.5">
        <button
          type="button"
          onClick={() => {
            onInteract?.();
            stateRef.current.ewSpike = 1.15;
            setLastEvent("Weak-force surge mirrored & canceled");
          }}
          className="rounded-lg border border-rose-400/40 bg-rose-400/15 px-1.5 py-1.5 font-mono text-[10px] text-rose-200 hover:bg-rose-400/25"
        >
          ⚡ Surge 1
        </button>
        <button
          type="button"
          onClick={() => {
            onInteract?.();
            stateRef.current.qcdSpike = 1.05;
            setLastEvent("Quark-lock surge mirrored & canceled");
          }}
          className="rounded-lg border border-amber-400/40 bg-amber-400/15 px-1.5 py-1.5 font-mono text-[10px] text-amber-200 hover:bg-amber-400/25"
        >
          🔥 Surge 2
        </button>
        <button
          type="button"
          onClick={() => {
            onInteract?.();
            stateRef.current.neighborNoise = 1.1;
            setLastEvent("Neighbor storm · our sky unaffected");
          }}
          className="rounded-lg border border-violet-400/40 bg-violet-400/15 px-1.5 py-1.5 font-mono text-[10px] text-violet-200 hover:bg-violet-400/25"
        >
          🌊 Storm
        </button>
      </div>
    </div>
  );
}

/* ============================================================================
 * SCENE 4 — "Harbor Breakwater Damper" (Theorem 91 Nested Shell Smoothing)
 * ========================================================================== */
type RippleMode = "jagged" | "lopsided" | "mixed";

export function Scene4ShellDamperToy({ onInteract }: ToyProps) {
  const canvasRef = useRef<HTMLCanvasElement | null>(null);
  const [mode, setMode] = useState<RippleMode>("jagged");
  const waveRef = useRef<{ r: number; mode: RippleMode; angle: number } | null>({
    r: 56,
    mode: "jagged",
    angle: 0,
  });

  function triggerWave(m: RippleMode, angle = 0) {
    onInteract?.();
    setMode(m);
    waveRef.current = { r: 58, mode: m, angle };
  }

  useEffect(() => {
    let raf = 0;
    const render = () => {
      const c = canvasRef.current;
      if (c) {
        const ctx = c.getContext("2d");
        if (ctx) {
          const W = c.width;
          const H = c.height;
          const cx = W / 2;
          const cy = H / 2;
          ctx.clearRect(0, 0, W, H);

          for (const sh of [
            { r: 56, col: "#38bdf8" },
            { r: 34, col: "#f59e0b" },
            { r: 16, col: "#34d399" },
          ]) {
            ctx.beginPath();
            ctx.arc(cx, cy, sh.r, 0, Math.PI * 2);
            ctx.strokeStyle = sh.col;
            ctx.globalAlpha = 0.45;
            ctx.lineWidth = 1.2;
            ctx.stroke();
            ctx.globalAlpha = 1;
          }

          const w = waveRef.current;
          if (w) {
            w.r -= 0.48;
            if (w.r < 6) w.r = 58;
            const stepProgress = Math.max(0, (58 - w.r) / 21);
            const lopsidedAmp = 8.5 * Math.pow(0.25, stepProgress);
            const jaggedAmp = 9.5 * Math.pow(0.0625, stepProgress);

            ctx.beginPath();
            for (let i = 0; i <= 96; i++) {
              const th = (i / 96) * Math.PI * 2;
              let dr = 0;
              if (w.mode === "lopsided") dr = lopsidedAmp * Math.cos(th - w.angle);
              else if (w.mode === "jagged") dr = jaggedAmp * Math.cos(4 * (th - w.angle));
              else dr = lopsidedAmp * 0.6 * Math.cos(th - w.angle) + jaggedAmp * 0.8 * Math.cos(4 * (th - w.angle));
              const rr = Math.max(3, w.r + dr);
              const x = cx + Math.cos(th) * rr;
              const y = cy + Math.sin(th) * rr;
              if (i === 0) ctx.moveTo(x, y);
              else ctx.lineTo(x, y);
            }
            ctx.closePath();
            ctx.strokeStyle = w.r > 34 ? "#38bdf8" : w.r > 16 ? "#f59e0b" : "#34d399";
            ctx.lineWidth = 2;
            ctx.stroke();
          }

          ctx.beginPath();
          ctx.arc(cx, cy, 3.2, 0, Math.PI * 2);
          ctx.fillStyle = "#fde68a";
          ctx.fill();

          ctx.font = "9px monospace";
          ctx.fillStyle = "#38bdf8";
          ctx.fillText("Outer", cx + 59, cy + 3);
          ctx.fillStyle = "#34d399";
          ctx.fillText("Calm", cx + 18, cy + 16);
        }
      }
      raf = requestAnimationFrame(render);
    };
    raf = requestAnimationFrame(render);
    return () => cancelAnimationFrame(raf);
  }, []);

  const stats =
    mode === "lopsided"
      ? "Lopsided swells shrink 4× behind each wall"
      : mode === "jagged"
        ? "Jagged waves fade 16× behind each wall"
        : "Storm outside · glass-calm harbor inside";

  return (
    <div className="space-y-2">
      <div className="overflow-hidden rounded-xl border border-slate-700/60 bg-[#050914]/90">
        <canvas
          ref={canvasRef}
          width={256}
          height={132}
          className="block h-[132px] w-full cursor-pointer touch-none"
          onPointerDown={(e) => {
            e.stopPropagation();
            const r = e.currentTarget.getBoundingClientRect();
            const ang = Math.atan2(e.clientY - r.top - r.height / 2, e.clientX - r.left - r.width / 2);
            triggerWave(mode, ang);
          }}
        />
      </div>
      <div className="font-mono text-[10px] text-cyan-200">{stats}</div>
      <div className="grid grid-cols-3 gap-1.5">
        {(
          [
            ["jagged", "Jagged"],
            ["lopsided", "Lopsided"],
            ["mixed", "Storm"],
          ] as const
        ).map(([m, label]) => (
          <button
            key={m}
            type="button"
            onClick={() => triggerWave(m)}
            className={`rounded-lg border px-1.5 py-1 font-mono text-[10px] transition ${
              mode === m
                ? "border-cyan-400/60 bg-cyan-400/20 text-cyan-100"
                : "border-slate-700 bg-slate-900/70 text-slate-300 hover:border-slate-500"
            }`}
          >
            {label}
          </button>
        ))}
      </div>
    </div>
  );
}

/* ============================================================================
 * SCENE 5 — "Space vs. Time Switch (Thm 146) + Guitar String Steps (Thm 145)"
 * ========================================================================== */
export function Scene5SpacetimeSwitchToy({ onInteract }: ToyProps) {
  const [sig, setSig] = useState<"spacetime" | "allspace">("spacetime");
  const [harmonic, setHarmonic] = useState(2);
  const canvasRef = useRef<HTMLCanvasElement | null>(null);

  useEffect(() => {
    let raf = 0;
    let phase = 0;
    const render = () => {
      const c = canvasRef.current;
      if (c) {
        const ctx = c.getContext("2d");
        if (ctx) {
          phase += 0.04;
          const W = c.width;
          const H = c.height;
          const cx = W / 2;
          const cy = H / 2;
          ctx.clearRect(0, 0, W, H);

          if (sig === "allspace") {
            const jx = Math.sin(phase * 13) * 1.6;
            const jy = Math.cos(phase * 17) * 1.6;
            ctx.strokeStyle = "rgba(251,113,133,0.85)";
            ctx.lineWidth = 1.4;
            ctx.beginPath();
            ctx.arc(cx + jx, cy + jy, 34, 0, Math.PI * 2);
            ctx.stroke();
            ctx.lineWidth = 2.2;
            ctx.beginPath();
            ctx.moveTo(cx - 24, cy - 24);
            ctx.lineTo(cx + 24, cy + 24);
            ctx.moveTo(cx + 24, cy - 24);
            ctx.lineTo(cx - 24, cy + 24);
            ctx.stroke();
          } else {
            const coneH = 38;
            const coneR = 32;
            ctx.strokeStyle = "#38bdf8";
            ctx.lineWidth = 1.5;
            ctx.beginPath();
            ctx.moveTo(cx - coneR, cy - coneH);
            ctx.lineTo(cx + coneR, cy + coneH);
            ctx.moveTo(cx + coneR, cy - coneH);
            ctx.lineTo(cx - coneR, cy + coneH);
            ctx.stroke();

            ctx.beginPath();
            ctx.ellipse(cx, cy - coneH, coneR, 7.5, 0, 0, Math.PI * 2);
            ctx.stroke();
            ctx.beginPath();
            ctx.ellipse(cx, cy + coneH, coneR, 7.5, 0, 0, Math.PI * 2);
            ctx.stroke();

            const p = (phase * 0.45) % 1;
            const py = cy - p * coneH;
            const pr = p * coneR;
            ctx.strokeStyle = `rgba(253,230,138,${(1 - p) * 0.9})`;
            ctx.lineWidth = 1.8;
            ctx.beginPath();
            ctx.ellipse(cx, py, pr, pr * 0.23, 0, 0, Math.PI * 2);
            ctx.stroke();

            ctx.fillStyle = "#fde68a";
            ctx.font = "9px monospace";
            ctx.fillText("future", cx + 8, cy - coneH + 4);
          }
        }
      }
      raf = requestAnimationFrame(render);
    };
    raf = requestAnimationFrame(render);
    return () => cancelAnimationFrame(raf);
  }, [sig]);

  return (
    <div className="space-y-2">
      <div className="grid grid-cols-2 gap-1.5">
        <button
          type="button"
          onClick={() => {
            onInteract?.();
            setSig("allspace");
          }}
          className={`rounded-lg border px-2 py-1 font-mono text-[10px] transition ${
            sig === "allspace"
              ? "border-rose-400/60 bg-rose-400/20 text-rose-100"
              : "border-slate-700 bg-slate-900/70 text-slate-400 hover:text-slate-200"
          }`}
        >
          All-Space World
        </button>
        <button
          type="button"
          onClick={() => {
            onInteract?.();
            setSig("spacetime");
          }}
          className={`rounded-lg border px-2 py-1 font-mono text-[10px] transition ${
            sig === "spacetime"
              ? "border-cyan-400/60 bg-cyan-400/20 text-cyan-100"
              : "border-slate-700 bg-slate-900/70 text-slate-400 hover:text-slate-200"
          }`}
        >
          Space + Time
        </button>
      </div>

      <div className="overflow-hidden rounded-xl border border-slate-700/60 bg-[#050914]/90">
        <canvas ref={canvasRef} width={256} height={96} className="block h-[96px] w-full" />
      </div>

      <div className={`font-mono text-[10px] ${sig === "allspace" ? "text-rose-300" : "text-cyan-300"}`}>
        {sig === "allspace"
          ? "Thm 146: Breaks down in every direction"
          : "Thm 146: Light cones & cause-and-effect hold"}
      </div>

      <div className="rounded-lg border border-amber-400/25 bg-amber-400/5 px-2.5 py-1.5">
        <div className="flex items-center justify-between font-mono text-[10px]">
          <span className="text-amber-200">Thm 145 · Pluck String</span>
          <span className="text-slate-300">Whole wave #{harmonic}</span>
        </div>
        <div className="mt-1.5 flex items-center gap-1.5">
          {[1, 2, 3, 4].map((n) => (
            <button
              key={n}
              type="button"
              onClick={() => {
                onInteract?.();
                setHarmonic(n);
              }}
              className={`flex-1 rounded border py-0.5 font-mono text-[10px] transition ${
                harmonic === n
                  ? "border-amber-300 bg-amber-300/25 text-amber-100"
                  : "border-slate-700 bg-slate-900/70 text-slate-400 hover:border-slate-500"
              }`}
            >
              {n} {n === 1 ? "wave" : "waves"}
            </button>
          ))}
        </div>
      </div>
    </div>
  );
}

/* ============================================================================
 * SCENE 6 — "Prism & Three Piano Octaves" (Theorem 147 Generations & Channels)
 * ========================================================================== */
const GENERATIONS = [
  {
    seam: "U1",
    gen: "Octave 1",
    leptons: ["Electron", "Neutrino", "Positron", "Anti-ν"],
    quarks: ["Up R", "Up G", "Up B", "Down R", "Down G", "Down B", "Anti-uR", "Anti-uG", "Anti-uB", "Anti-dR", "Anti-dG", "Anti-dB"],
  },
  {
    seam: "U2",
    gen: "Octave 2",
    leptons: ["Muon", "μ-Neutrino", "Anti-μ", "Anti-ν"],
    quarks: ["Charm R", "Charm G", "Charm B", "Strange R", "Strange G", "Strange B", "Anti-cR", "Anti-cG", "Anti-cB", "Anti-sR", "Anti-sG", "Anti-sB"],
  },
  {
    seam: "U3",
    gen: "Octave 3",
    leptons: ["Tau", "τ-Neutrino", "Anti-τ", "Anti-ν"],
    quarks: ["Top R", "Top G", "Top B", "Bottom R", "Bottom G", "Bottom B", "Anti-tR", "Anti-tG", "Anti-tB", "Anti-bR", "Anti-bG", "Anti-bB"],
  },
] as const;

export function Scene6TrialityPrismToy({ onInteract }: ToyProps) {
  const [genIdx, setGenIdx] = useState(0);
  const [filter, setFilter] = useState<"all" | "leptons" | "quarks">("all");
  const g = GENERATIONS[genIdx];

  return (
    <div className="space-y-2">
      <div className="flex items-center gap-1.5">
        {GENERATIONS.map((item, i) => (
          <button
            key={item.seam}
            type="button"
            onClick={() => {
              onInteract?.();
              setGenIdx(i);
            }}
            className={`flex-1 rounded-lg border px-1.5 py-1 font-mono text-[10px] transition ${
              genIdx === i
                ? "border-amber-300/70 bg-amber-300/15 text-amber-100"
                : "border-slate-700 bg-slate-900/70 text-slate-400 hover:text-slate-200"
            }`}
          >
            {item.seam} · Gen {i + 1}
          </button>
        ))}
      </div>

      <div className="flex items-center gap-1 font-mono text-[10px]">
        {(
          [
            ["all", "All (16)"],
            ["leptons", "Leptons (4)"],
            ["quarks", "3-Color Quarks (12)"],
          ] as const
        ).map(([k, lbl]) => (
          <button
            key={k}
            type="button"
            onClick={() => {
              onInteract?.();
              setFilter(k);
            }}
            className={`flex-1 rounded border px-1 py-0.5 transition ${
              filter === k
                ? "border-violet-400/70 bg-violet-400/20 text-violet-100"
                : "border-slate-800 bg-slate-950/70 text-slate-400 hover:text-slate-200"
            }`}
          >
            {lbl}
          </button>
        ))}
      </div>

      <div className="grid grid-cols-4 gap-1 rounded-xl border border-slate-700/60 bg-[#050914]/90 p-2">
        {g.leptons.map((p) => {
          const dim = filter === "quarks";
          return (
            <div
              key={p}
              className={`truncate rounded border px-1 py-1 text-center font-mono text-[9px] transition ${
                dim
                  ? "border-slate-800/50 bg-slate-900/30 text-slate-600"
                  : "border-amber-300/50 bg-amber-300/15 text-amber-200"
              }`}
            >
              {p}
            </div>
          );
        })}
        {g.quarks.map((p, idx) => {
          const dim = filter === "leptons";
          const colorClass =
            idx % 3 === 0
              ? "border-cyan-400/45 bg-cyan-400/15 text-cyan-200"
              : idx % 3 === 1
                ? "border-emerald-400/45 bg-emerald-400/15 text-emerald-200"
                : "border-violet-400/45 bg-violet-400/15 text-violet-200";
          return (
            <div
              key={p}
              className={`truncate rounded border px-1 py-1 text-center font-mono text-[9px] transition ${
                dim ? "border-slate-800/50 bg-slate-900/30 text-slate-600" : colorClass
              }`}
            >
              {p}
            </div>
          );
        })}
      </div>

      <div className="flex items-center justify-between font-mono text-[10px] text-slate-300">
        <span>3 generations · 48 matter states</span>
        <button
          type="button"
          onClick={() => {
            onInteract?.();
            setGenIdx((i) => (i + 1) % 3);
          }}
          className="inline-flex items-center gap-1 text-amber-300 hover:text-amber-200"
        >
          <Sparkles size={11} /> Next Octave
        </button>
      </div>
    </div>
  );
}

/* ============================================================================
 * SCENE 7 — "Charted Coastline vs. Open Ocean"
 * ========================================================================== */
type RadarNode = {
  id: string;
  label: string;
  ring: "inner" | "outer";
  status: "verified" | "draft" | "open";
  detail: string;
};

const RADAR_NODES: readonly RadarNode[] = [
  { id: "tower", label: "Linked Tower", ring: "inner", status: "verified", detail: "Staircase of nested spaces · Verified (zero gaps)." },
  { id: "cosmo", label: "Cosmology", ring: "inner", status: "verified", detail: "36 verified theorems calming vacuum energy locally." },
  { id: "fluids", label: "Fluids", ring: "inner", status: "verified", detail: "119,000+ lines · Theorem 91 smoothing & path memory." },
  { id: "riemann", label: "Riemann", ring: "inner", status: "verified", detail: "Verified formal track (zero skipped steps)." },
  { id: "ym", label: "Yang–Mills", ring: "inner", status: "verified", detail: "Structural proofs verified (zero skipped steps)." },
  { id: "hodge", label: "Hodge & BSD", ring: "inner", status: "verified", detail: "Verified formal tracks across open repositories." },
  { id: "pnp", label: "P vs NP & Poinc.", ring: "inner", status: "verified", detail: "Verified formal tracks (zero skipped steps)." },
  { id: "m47", label: "Module 47", ring: "inner", status: "draft", detail: "Theorems 145–147 · Drafted cleanly · Compile pending." },
  { id: "born", label: "Born Rule", ring: "outer", status: "open", detail: "Open ocean: why quantum probabilities follow the Born rule." },
  { id: "hbar", label: "Planck's Constant", ring: "outer", status: "open", detail: "Open ocean: why Planck's constant has its exact value." },
  { id: "gap", label: "Mass Gap", ring: "outer", status: "open", detail: "Open ocean: full dynamical strong-force mass gap." },
  { id: "yukawa", label: "Particle Weights", ring: "outer", status: "open", detail: "Open ocean: why each elementary particle has its weight." },
  { id: "clay", label: "Millennium Gaps", ring: "outer", status: "open", detail: "Open ocean: remaining Millennium Prize frontiers." },
];

export function Scene7HonestyRadarToy({ onInteract }: ToyProps) {
  const [selectedId, setSelectedId] = useState<string>("m47");
  const selected = RADAR_NODES.find((n) => n.id === selectedId) ?? RADAR_NODES[0];

  const inner = RADAR_NODES.filter((n) => n.ring === "inner");
  const outer = RADAR_NODES.filter((n) => n.ring === "outer");

  return (
    <div className="space-y-2">
      <div className="overflow-hidden rounded-xl border border-slate-700/60 bg-[#050914]/90">
        <svg viewBox="0 0 220 122" className="h-[122px] w-full">
          <circle cx="110" cy="61" r="30" fill="none" stroke="rgba(52,211,153,0.28)" strokeWidth="1" />
          <circle cx="110" cy="61" r="50" fill="none" stroke="rgba(148,163,184,0.3)" strokeWidth="1" strokeDasharray="3 3" />
          <circle cx="110" cy="61" r="4.5" fill="#050914" stroke="#fde68a" strokeWidth="1.4" />

          {inner.map((n, i) => {
            const ang = (i / inner.length) * Math.PI * 2 - Math.PI / 2;
            const x = 110 + Math.cos(ang) * 30;
            const y = 61 + Math.sin(ang) * 30;
            const active = n.id === selected.id;
            const col = n.status === "draft" ? "#fbbf24" : "#34d399";
            return (
              <g
                key={n.id}
                className="cursor-pointer"
                onClick={(e) => {
                  e.stopPropagation();
                  onInteract?.();
                  setSelectedId(n.id);
                }}
              >
                {active && <line x1="110" y1="61" x2={x} y2={y} stroke={col} strokeWidth="1.2" opacity="0.7" />}
                <circle cx={x} cy={y} r={active ? 6.5 : 4.5} fill={col} fillOpacity={active ? 0.95 : 0.7} />
                <circle cx={x} cy={y} r="10" fill="transparent" />
              </g>
            );
          })}

          {outer.map((n, i) => {
            const ang = (i / outer.length) * Math.PI * 2 - Math.PI / 4;
            const x = 110 + Math.cos(ang) * 50;
            const y = 61 + Math.sin(ang) * 50;
            const active = n.id === selected.id;
            return (
              <g
                key={n.id}
                className="cursor-pointer"
                onClick={(e) => {
                  e.stopPropagation();
                  onInteract?.();
                  setSelectedId(n.id);
                }}
              >
                {active && <line x1="110" y1="61" x2={x} y2={y} stroke="#94a3b8" strokeWidth="1" strokeDasharray="2 2" />}
                <circle
                  cx={x}
                  cy={y}
                  r={active ? 6 : 4.5}
                  fill="#050914"
                  stroke={active ? "#f8fafc" : "#94a3b8"}
                  strokeWidth={active ? 2 : 1.3}
                />
                <circle cx={x} cy={y} r="10" fill="transparent" />
              </g>
            );
          })}
        </svg>
      </div>

      <div className="rounded-lg border border-slate-700/70 bg-slate-950/80 p-2">
        <div className="flex items-center justify-between gap-2">
          <span className="font-mono text-[11px] font-semibold text-slate-100">{selected.label}</span>
          <span
            className={`rounded-full px-1.5 py-0.5 font-mono text-[9px] uppercase ${
              selected.status === "verified"
                ? "bg-emerald-400/20 text-emerald-200"
                : selected.status === "draft"
                  ? "bg-amber-400/20 text-amber-200"
                  : "bg-slate-700/60 text-slate-300"
            }`}
          >
            {selected.status === "verified" ? "Charted" : selected.status === "draft" ? "Draft · Pending" : "Open Horizon"}
          </span>
        </div>
        <p className="mt-1 text-[11px] leading-snug text-slate-300">{selected.detail}</p>
      </div>
    </div>
  );
}

export function ActiveChapterToy({ scene, onInteract }: { scene: number; onInteract?: () => void }) {
  switch (scene) {
    case 1:
      return <Scene1MapStressToy onInteract={onInteract} />;
    case 2:
      return <Scene2HollowCoreToy onInteract={onInteract} />;
    case 3:
      return <Scene3VacuumLockToy onInteract={onInteract} />;
    case 4:
      return <Scene4ShellDamperToy onInteract={onInteract} />;
    case 5:
      return <Scene5SpacetimeSwitchToy onInteract={onInteract} />;
    case 6:
      return <Scene6TrialityPrismToy onInteract={onInteract} />;
    default:
      return <Scene7HonestyRadarToy onInteract={onInteract} />;
  }
}
