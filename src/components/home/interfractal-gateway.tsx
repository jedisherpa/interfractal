import { useState } from "react";
import { Link } from "@tanstack/react-router";
import {
  ArrowRight,
  Compass,
  FlaskConical,
  KeyRound,
  Scale,
  ShieldCheck,
  Sparkles,
  Waves,
} from "lucide-react";

type Regime = "loose" | "balance" | "tight";

interface ExhibitRoom {
  step: string;
  title: string;
  realm: string;
  realmTone: string;
  to: "/environment" | "/dragon" | "/math" | "/research" | "/vault";
  hook: string;
  icon: typeof Compass;
}

const EXHIBIT_ROOMS: readonly ExhibitRoom[] = [
  {
    step: "01 · Play",
    title: "3D Compass",
    realm: "Interactive Geometry",
    realmTone: "border-cyan-400/35 bg-cyan-400/10 text-cyan-200",
    to: "/environment",
    hook: "Steer a live three-dimensional compass where four overlapping viewpoints hold a luminous center open.",
    icon: Compass,
  },
  {
    step: "02 · See",
    title: "The Dragon",
    realm: "Visual Intuition",
    realmTone: "border-amber-400/35 bg-amber-400/10 text-amber-200",
    to: "/dragon",
    hook: "Watch a continuous ribbon turn smoothly around an empty core without ever collapsing to a single point.",
    icon: Waves,
  },
  {
    step: "03 · Explore",
    title: "Math Lab",
    realm: "Interactive Math",
    realmTone: "border-sky-400/35 bg-sky-400/10 text-sky-200",
    to: "/math",
    hook: "Adjust shell geometry, twist, and flow diagnostics in real time across coordinated instruments.",
    icon: FlaskConical,
  },
  {
    step: "04 · Prove",
    title: "Formal Proofs",
    realm: "Formal Proof",
    realmTone: "border-emerald-400/35 bg-emerald-400/10 text-emerald-200",
    to: "/research",
    hook: "Inspect machine-checked Lean theorems and fluid simulation records backing every geometric claim.",
    icon: Scale,
  },
  {
    step: "05 · Use",
    title: "Hollow Vault",
    realm: "Real-World Crypto",
    realmTone: "border-amber-300/40 bg-amber-300/12 text-amber-100",
    to: "/vault",
    hook: "Split a post-quantum secret across four shares so any three unlock it while no single share holds the key.",
    icon: KeyRound,
  },
];

const CHARTER_STATS = [
  "151 Lean 4.35.0 Modules · 0 sorry",
  "26-Run 192³ 3D DNS",
  "3-of-4 ML-KEM-768 + ML-DSA-65 Vault",
] as const;

const PRESETS: readonly { label: string; value: number; regime: Regime }[] = [
  { label: "Too Loose", value: 18, regime: "loose" },
  { label: "Hollow Balance", value: 50, regime: "balance" },
  { label: "Too Tight", value: 88, regime: "tight" },
];

function getRegime(tension: number): Regime {
  if (tension < 35) return "loose";
  if (tension > 68) return "tight";
  return "balance";
}

function getChartDistance(tension: number): number {
  if (tension <= 35) {
    return 112 - (tension / 35) * 18.2;
  }
  if (tension <= 68) {
    return 93.8 - ((tension - 35) / 33) * 26.8;
  }
  return 66 - ((tension - 68) / 32) * 32;
}

const CHART_META = [
  { id: "U₁", dx: -1, dy: -1, stroke: "#22d3ee", fill: "rgba(34, 211, 238, 0.11)" },
  { id: "U₂", dx: 1, dy: -1, stroke: "#f59e0b", fill: "rgba(245, 158, 11, 0.11)" },
  { id: "U₃", dx: 1, dy: 1, stroke: "#38bdf8", fill: "rgba(56, 189, 248, 0.11)" },
  { id: "U₄", dx: -1, dy: 1, stroke: "#fbbf24", fill: "rgba(251, 191, 36, 0.11)" },
] as const;

function BreakTheCenterToy() {
  const [tension, setTension] = useState<number>(50);
  const [visited, setVisited] = useState<Record<Regime, boolean>>({
    loose: false,
    balance: true,
    tight: false,
  });
  const [restoredAfterBreak, setRestoredAfterBreak] = useState<boolean>(false);

  const regime = getRegime(tension);
  const hasTriedBothBreaks = visited.loose && visited.tight;

  const updateTension = (nextValue: number) => {
    const clamped = Math.max(0, Math.min(100, Math.round(nextValue)));
    const nextRegime = getRegime(clamped);
    setTension(clamped);
    setVisited((prev) => {
      const updated = prev[nextRegime] ? prev : { ...prev, [nextRegime]: true };
      if (updated.loose && updated.tight && nextRegime === "balance") {
        setRestoredAfterBreak(true);
      }
      return updated;
    });
  };

  const cx = 180;
  const cy = 140;
  const radius = 66;
  const dist = getChartDistance(tension);
  const offset = dist * Math.SQRT1_2;

  const charts = CHART_META.map((chart) => {
    const x = cx + chart.dx * offset;
    const y = cy + chart.dy * offset;
    const labelX = x + chart.dx * 22;
    const labelY = y + chart.dy * 22;
    return { ...chart, x, y, labelX, labelY };
  });

  const badgeConfig =
    regime === "loose"
      ? {
          text: "Too Loose · Charts disconnected",
          classes: "border-slate-600/80 bg-slate-800/80 text-slate-200",
          dot: "bg-slate-400",
          holonomy: "0.00° (Fractured)",
          holonomyClass: "text-slate-300",
        }
      : regime === "tight"
        ? {
            text: "Too Tight · Center captured, twist lost",
            classes: "border-rose-500/45 bg-rose-500/15 text-rose-200",
            dot: "bg-rose-400",
            holonomy: "0.00° (Captured)",
            holonomyClass: "text-rose-300",
          }
        : {
            text: "Hollow Center · ⋀⁴ = ∅",
            classes: "border-cyan-400/45 bg-cyan-400/12 text-cyan-200",
            dot: "bg-cyan-300",
            holonomy: "+9.41° (Alive)",
            holonomyClass: "text-amber-300",
          };

  const apertureRadius = Math.max(8, dist - radius + 6);
  const captureRadius = Math.max(10, radius - dist + 8);

  return (
    <div className="relative flex flex-col rounded-2xl border border-slate-800/90 bg-[#0b101b]/95 p-4 shadow-[0_24px_60px_rgba(0,0,0,0.55)] sm:p-5">
      <style>{`
        @keyframes hopf-dash {
          from { stroke-dashoffset: 0; }
          to { stroke-dashoffset: -120; }
        }
        @keyframes hopf-spin {
          from { transform: rotate(0deg); }
          to { transform: rotate(360deg); }
        }
        .hopf-flow {
          animation: hopf-dash 4.8s linear infinite;
        }
        .hopf-orbit {
          transform-origin: 180px 140px;
          animation: hopf-spin 7.5s linear infinite;
        }
      `}</style>

      {/* Toy top bar */}
      <div className="flex flex-wrap items-center justify-between gap-2 border-b border-slate-800/80 pb-3">
        <span
          className={`inline-flex items-center gap-2 rounded-full border px-2.5 py-1 font-mono text-[11px] font-medium ${badgeConfig.classes}`}
        >
          <span className={`h-1.5 w-1.5 rounded-full ${badgeConfig.dot}`} aria-hidden="true" />
          {badgeConfig.text}
        </span>

        <div className="flex items-center gap-2 font-mono text-xs">
          <span className="text-slate-400">Holonomy</span>
          <span className={`font-semibold tabular-nums ${badgeConfig.holonomyClass}`}>
            {badgeConfig.holonomy}
          </span>
        </div>
      </div>

      {/* Interactive SVG Canvas */}
      <div className="relative my-3 overflow-hidden rounded-xl border border-slate-800/70 bg-[#070a10]">
        <svg
          viewBox="0 0 360 280"
          className="block h-auto w-full select-none"
          role="img"
          aria-label={`Four-chart hollow center diagram at grip tension ${tension}: ${badgeConfig.text}`}
        >
          <defs>
            <radialGradient id="hollow-glow" cx="50%" cy="50%" r="50%">
              <stop offset="0%" stopColor="#22d3ee" stopOpacity="0.22" />
              <stop offset="55%" stopColor="#f59e0b" stopOpacity="0.08" />
              <stop offset="100%" stopColor="#070a10" stopOpacity="0" />
            </radialGradient>
            <radialGradient id="capture-glow" cx="50%" cy="50%" r="50%">
              <stop offset="0%" stopColor="#f43f5e" stopOpacity="0.58" />
              <stop offset="65%" stopColor="#fb7185" stopOpacity="0.22" />
              <stop offset="100%" stopColor="#f43f5e" stopOpacity="0" />
            </radialGradient>
            <linearGradient id="hopf-stroke" x1="0%" y1="0%" x2="100%" y2="100%">
              <stop offset="0%" stopColor="#22d3ee" />
              <stop offset="50%" stopColor="#f2eadd" />
              <stop offset="100%" stopColor="#f59e0b" />
            </linearGradient>
          </defs>

          {/* Subtle museum grid reticle */}
          <g opacity="0.2" stroke="#334155" strokeWidth="0.75">
            <line x1="180" y1="14" x2="180" y2="266" strokeDasharray="2 5" />
            <line x1="24" y1="140" x2="336" y2="140" strokeDasharray="2 5" />
            <circle cx="180" cy="140" r="108" fill="none" strokeDasharray="2 6" />
          </g>

          {/* Ambient center field */}
          {regime === "balance" && (
            <circle cx={cx} cy={cy} r={62} fill="url(#hollow-glow)" />
          )}
          {regime === "tight" && (
            <circle cx={cx} cy={cy} r={Math.max(46, captureRadius + 24)} fill="url(#capture-glow)" />
          )}

          {/* Fracture lines when Too Loose */}
          {regime === "loose" && (
            <g stroke="#94a3b8" strokeWidth="1.25" strokeDasharray="4 4" opacity="0.7">
              <line x1={charts[0].x + 48} y1={charts[0].y} x2={charts[1].x - 48} y2={charts[1].y} />
              <line x1={charts[1].x} y1={charts[1].y + 48} x2={charts[2].x} y2={charts[2].y - 48} />
              <line x1={charts[2].x - 48} y1={charts[2].y} x2={charts[3].x + 48} y2={charts[3].y} />
              <line x1={charts[3].x} y1={charts[3].y - 48} x2={charts[0].x} y2={charts[0].y + 48} />
            </g>
          )}

          {/* 4 Tetrahedral Charts U1-U4 */}
          {charts.map((chart) => (
            <g key={chart.id}>
              <circle
                cx={chart.x}
                cy={chart.y}
                r={radius}
                fill={regime === "tight" ? "rgba(244, 63, 94, 0.14)" : chart.fill}
                stroke={
                  regime === "tight"
                    ? "#fb7185"
                    : regime === "loose"
                      ? "#64748b"
                      : chart.stroke
                }
                strokeWidth={regime === "balance" ? "1.6" : "1.35"}
                strokeDasharray={regime === "loose" ? "6 4" : undefined}
                opacity={regime === "loose" ? 0.8 : 0.95}
              />
              <text
                x={chart.labelX}
                y={chart.labelY}
                textAnchor="middle"
                dominantBaseline="central"
                className="font-mono text-[12px] font-semibold"
                fill={
                  regime === "tight"
                    ? "#fda4af"
                    : regime === "loose"
                      ? "#cbd5e1"
                      : "#f2eadd"
                }
              >
                {chart.id}
              </text>
            </g>
          ))}

          {/* Hollow Balance: circulating Hopf loop + open center */}
          {regime === "balance" && (
            <g>
              {/* Open hollow core */}
              <circle
                cx={cx}
                cy={cy}
                r={apertureRadius}
                fill="#070a10"
                stroke="#22d3ee"
                strokeOpacity="0.55"
                strokeWidth="1.25"
              />
              {/* Circulating Hopf loop */}
              <ellipse
                cx={cx}
                cy={cy}
                rx={apertureRadius + 16}
                ry={apertureRadius + 6}
                transform={`rotate(-28 ${cx} ${cy})`}
                fill="none"
                stroke="url(#hopf-stroke)"
                strokeWidth="2"
                strokeDasharray="16 14"
                className="hopf-flow"
              />
              <ellipse
                cx={cx}
                cy={cy}
                rx={apertureRadius + 16}
                ry={apertureRadius + 6}
                transform={`rotate(28 ${cx} ${cy})`}
                fill="none"
                stroke="url(#hopf-stroke)"
                strokeWidth="1.5"
                strokeDasharray="12 18"
                opacity="0.8"
                className="hopf-flow"
              />
              <g className="hopf-orbit">
                <circle cx={cx + apertureRadius + 12} cy={cy} r="3.4" fill="#22d3ee" />
                <circle cx={cx - apertureRadius - 12} cy={cy} r="3.4" fill="#f59e0b" />
              </g>
              <text
                x={cx}
                y={cy}
                textAnchor="middle"
                dominantBaseline="central"
                className="font-mono text-[11px] font-semibold"
                fill="#f2eadd"
              >
                ∅
              </text>
            </g>
          )}

          {/* Too Loose: empty fractured center marker */}
          {regime === "loose" && (
            <g>
              <circle
                cx={cx}
                cy={cy}
                r={14}
                fill="none"
                stroke="#64748b"
                strokeWidth="1.25"
                strokeDasharray="3 3"
              />
              <text
                x={cx}
                y={cy}
                textAnchor="middle"
                dominantBaseline="central"
                className="font-mono text-[10px]"
                fill="#94a3b8"
              >
                gap
              </text>
            </g>
          )}

          {/* Too Tight: captured harsh coral center */}
          {regime === "tight" && (
            <g>
              <circle
                cx={cx}
                cy={cy}
                r={Math.min(30, captureRadius)}
                fill="rgba(244, 63, 94, 0.34)"
                stroke="#fb7185"
                strokeWidth="2"
              />
              <line x1={cx - 8} y1={cy - 8} x2={cx + 8} y2={cy + 8} stroke="#ffe4e6" strokeWidth="1.8" />
              <line x1={cx + 8} y1={cy - 8} x2={cx - 8} y2={cy + 8} stroke="#ffe4e6" strokeWidth="1.8" />
              <text
                x={cx}
                y={cy + Math.min(30, captureRadius) + 14}
                textAnchor="middle"
                className="font-mono text-[10px] font-semibold"
                fill="#fda4af"
              >
                ⋀⁴ ≠ ∅
              </text>
            </g>
          )}
        </svg>

        {/* Subtle regime caption bar at bottom of SVG frame */}
        <div className="flex items-center justify-between border-t border-slate-800/70 bg-[#080c15]/90 px-3 py-1.5 font-mono text-[11px] text-slate-400">
          <span>4 partial charts (U₁–U₄)</span>
          <span className="text-slate-300">
            {regime === "loose"
              ? "No pairwise handoff"
              : regime === "tight"
                ? "All 4 overlap at center"
                : "Pairs overlap · center open"}
          </span>
        </div>
      </div>

      {/* Grip Tension Slider */}
      <div className="space-y-2.5">
        <div className="flex items-center justify-between text-xs">
          <label htmlFor="grip-tension-slider" className="font-medium text-[#f2eadd]">
            Grip Tension
          </label>
          <span className="font-mono text-xs tabular-nums text-slate-300">
            {tension} / 100
          </span>
        </div>

        <input
          id="grip-tension-slider"
          type="range"
          min={0}
          max={100}
          value={tension}
          onChange={(event) => updateTension(Number(event.target.value))}
          className="h-2 w-full cursor-pointer appearance-none rounded-full bg-slate-800 accent-amber-400 focus:outline-none focus:ring-2 focus:ring-cyan-400/50"
        />

        {/* 3 Preset Buttons */}
        <div className="grid grid-cols-3 gap-2 pt-0.5">
          {PRESETS.map((preset) => {
            const isCurrent = regime === preset.regime;
            const isVisited = visited[preset.regime];
            return (
              <button
                key={preset.label}
                type="button"
                onClick={() => updateTension(preset.value)}
                className={
                  isCurrent
                    ? preset.regime === "tight"
                      ? "flex items-center justify-center gap-1.5 rounded-lg border border-rose-400/60 bg-rose-500/18 px-2.5 py-2 text-xs font-medium text-rose-100 transition-colors"
                      : preset.regime === "balance"
                        ? "flex items-center justify-center gap-1.5 rounded-lg border border-cyan-400/60 bg-cyan-400/15 px-2.5 py-2 text-xs font-medium text-cyan-100 transition-colors"
                        : "flex items-center justify-center gap-1.5 rounded-lg border border-slate-500 bg-slate-700/60 px-2.5 py-2 text-xs font-medium text-[#f2eadd] transition-colors"
                    : "flex items-center justify-center gap-1.5 rounded-lg border border-slate-800 bg-slate-900/70 px-2.5 py-2 text-xs font-medium text-slate-300 transition-colors hover:border-slate-700 hover:bg-slate-800/80 hover:text-[#f2eadd]"
                }
              >
                <span
                  aria-hidden="true"
                  className={`h-1.5 w-1.5 rounded-full ${
                    isVisited ? "bg-amber-300" : "bg-slate-600"
                  }`}
                />
                <span className="truncate">{preset.label}</span>
              </button>
            );
          })}
        </div>
      </div>

      {/* Micro-celebration or discovery hint */}
      <div className="mt-3.5">
        {restoredAfterBreak ? (
          <Link
            to="/vault"
            className="group flex items-center justify-between gap-2 rounded-xl border border-amber-400/45 bg-amber-400/12 px-3.5 py-2.5 text-xs font-medium text-amber-100 transition-colors hover:border-amber-300/70 hover:bg-amber-400/18"
          >
            <span className="flex items-start gap-2 leading-relaxed">
              <Sparkles className="mt-0.5 h-3.5 w-3.5 shrink-0 text-amber-300" />
              <span>
                Aha! You broke it and restored ⋀⁴ = ∅ — now see how 3-of-4 cryptography uses this
                exact rule →
              </span>
            </span>
          </Link>
        ) : (
          <p className="rounded-xl border border-slate-800/80 bg-slate-900/50 px-3 py-2 text-[11px] leading-relaxed text-slate-400">
            {hasTriedBothBreaks
              ? "You broke the center both ways — now slide back to Hollow Balance to restore ⋀⁴ = ∅."
              : "Try all three regimes: pull Too Loose, crush Too Tight, then restore Hollow Balance."}
          </p>
        )}
      </div>
    </div>
  );
}

export function InterfractalGateway() {
  return (
    <main className="min-h-[calc(100dvh-3.25rem)] bg-[#070a10] text-[#f2eadd]">
      {/* Subtle top atmospheric glow */}
      <div
        aria-hidden="true"
        className="pointer-events-none fixed inset-x-0 top-13 h-[420px] bg-[radial-gradient(ellipse_at_top,rgba(34,211,238,0.08),transparent_58%),radial-gradient(ellipse_at_75%_15%,rgba(245,158,11,0.07),transparent_50%)]"
      />

      <div className="relative mx-auto flex max-w-7xl flex-col gap-14 px-4 py-10 sm:px-6 lg:gap-18 lg:py-14">
        {/* Above-the-Fold 2-Column Hero */}
        <section
          aria-labelledby="gateway-hero-heading"
          className="grid items-center gap-10 lg:grid-cols-12 lg:gap-10"
        >
          <div className="flex flex-col items-start gap-6 lg:col-span-6">
            <p className="inline-flex items-center gap-2 rounded-full border border-amber-400/25 bg-amber-400/8 px-3 py-1 font-mono text-[11px] tracking-[0.14em] text-amber-200/95">
              HOLLOW-CENTER GEOMETRY · FORMAL PROOF · WORKING CRYPTO
            </p>

            <h1
              id="gateway-hero-heading"
              className="max-w-xl text-4xl font-semibold tracking-tight text-[#f2eadd] sm:text-5xl lg:text-[3.35rem] lg:leading-[1.06]"
            >
              Nothing single can hold the whole.
            </h1>

            <p className="max-w-xl text-base leading-relaxed text-slate-300 sm:text-[17px]">
              Interfractal shows — in geometry, fluid physics, and post-quantum cryptography — why
              durable systems keep an empty, uncapturable center where partial views hold each
              other in balance. Drag the tension slider to break the center yourself, then step
              into five live rooms.
            </p>

            <div className="flex flex-wrap items-center gap-3 pt-1">
              <Link
                to="/environment"
                search={{
                  from: undefined,
                  funnel: undefined,
                  warmup: undefined,
                  door: undefined,
                  goal: undefined,
                }}
                className="inline-flex items-center gap-2 rounded-xl bg-amber-400 px-5 py-3 text-sm font-semibold text-[#070a10] shadow-[0_10px_30px_rgba(245,158,11,0.22)] transition-colors hover:bg-amber-300"
              >
                Play the 3D Compass
                <ArrowRight className="h-4 w-4" />
              </Link>

              <Link
                to="/research"
                className="inline-flex items-center gap-2 rounded-xl border border-slate-700/90 bg-slate-900/70 px-5 py-3 text-sm font-medium text-[#f2eadd] transition-colors hover:border-cyan-400/50 hover:bg-slate-900 hover:text-cyan-200"
              >
                Read the Proofs
              </Link>
            </div>
          </div>

          <div className="lg:col-span-6">
            <BreakTheCenterToy />
          </div>
        </section>

        {/* Below-the-Fold — The 5 Exhibit Rooms */}
        <section aria-labelledby="exhibit-rooms-heading" className="space-y-5">
          <div className="flex flex-col gap-2 sm:flex-row sm:items-end sm:justify-between">
            <div>
              <p className="font-mono text-[11px] tracking-[0.14em] text-cyan-300/90 uppercase">
                See → Play → Explore → Prove → Use
              </p>
              <h2
                id="exhibit-rooms-heading"
                className="mt-1 text-2xl font-semibold tracking-tight text-[#f2eadd] sm:text-3xl"
              >
                Five Exhibit Rooms
              </h2>
            </div>
            <p className="max-w-md text-sm text-slate-400">
              Every room marks its epistemic realm clearly so intuition, formal proof, and working
              cryptography never blur together.
            </p>
          </div>

          <div className="grid grid-cols-1 gap-4 md:grid-cols-2 lg:grid-cols-5">
            {EXHIBIT_ROOMS.map((room) => {
              const Icon = room.icon;
              return (
                <Link
                  key={room.to}
                  to={room.to}
                  className="group flex flex-col justify-between rounded-2xl border border-slate-800/90 bg-[#0b101b]/85 p-5 transition-all hover:-translate-y-0.5 hover:border-amber-400/40 hover:bg-[#0e1524]"
                >
                  <div className="space-y-3.5">
                    <div className="flex items-center justify-between gap-2">
                      <span className="font-mono text-[11px] tracking-wider text-slate-400">
                        {room.step}
                      </span>
                      <span className="flex h-8 w-8 items-center justify-center rounded-lg border border-slate-800 bg-slate-900/90 text-slate-300 transition-colors group-hover:border-amber-400/35 group-hover:text-amber-300">
                        <Icon className="h-4 w-4" />
                      </span>
                    </div>

                    <div className="space-y-2">
                      <span
                        className={`inline-flex items-center rounded-full border px-2.5 py-0.5 font-mono text-[10px] font-medium tracking-wide ${room.realmTone}`}
                      >
                        {room.realm}
                      </span>
                      <h3 className="text-lg font-semibold tracking-tight text-[#f2eadd] transition-colors group-hover:text-amber-200">
                        {room.title}
                      </h3>
                      <p className="text-xs leading-relaxed text-slate-300/90">{room.hook}</p>
                    </div>
                  </div>

                  <div className="mt-5 flex items-center gap-1.5 font-mono text-[11px] font-medium text-cyan-300/90 transition-colors group-hover:text-amber-300">
                    <span>Enter room</span>
                    <ArrowRight className="h-3.5 w-3.5 transition-transform group-hover:translate-x-0.5" />
                  </div>
                </Link>
              );
            })}
          </div>
        </section>

        {/* Bottom DEC-GATE-01 Epistemic Charter strip */}
        <footer
          aria-label="DEC-GATE-01 Epistemic Charter"
          className="rounded-2xl border border-slate-800/90 bg-[#0b101b]/80 px-5 py-5 sm:px-6"
        >
          <div className="flex flex-col gap-4 lg:flex-row lg:items-center lg:justify-between">
            <div className="flex flex-wrap items-center gap-2">
              <span className="inline-flex items-center gap-1.5 rounded-full border border-cyan-400/35 bg-cyan-400/10 px-3 py-1 font-mono text-[11px] font-semibold tracking-wider text-cyan-200">
                <ShieldCheck className="h-3.5 w-3.5" />
                DEC-GATE-01
              </span>
              {CHARTER_STATS.map((stat) => (
                <span
                  key={stat}
                  className="inline-flex items-center rounded-full border border-slate-800 bg-slate-900/80 px-3 py-1 font-mono text-[11px] text-slate-300"
                >
                  {stat}
                </span>
              ))}
            </div>

            <p className="font-mono text-xs tracking-wide text-amber-200/90">
              “Geometry is inspectable evidence, never permission.”
            </p>
          </div>
        </footer>
      </div>
    </main>
  );
}
