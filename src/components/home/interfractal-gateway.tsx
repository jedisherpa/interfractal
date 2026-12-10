import { lazy, Suspense, useEffect, useState } from "react";
import { Link } from "@tanstack/react-router";
import {
  ArrowRight,
  Compass,
  FlaskConical,
  KeyRound,
  Orbit,
  Scale,
  ShieldCheck,
  Sparkles,
  Waves,
} from "lucide-react";

type Regime = "loose" | "balanced" | "tight";

const HollowCenterHero3D = lazy(() =>
  import("./hollow-center-hero-3d.tsx").then((m) => ({
    default: m.HollowCenterHero3D,
  })),
);

interface ExhibitRoom {
  step: string;
  title: string;
  realm: string;
  realmTone: string;
  to: "/environment" | "/dragon" | "/math" | "/research" | "/vault";
  hash?: string;
  hook: string;
  icon: typeof Compass;
  visual:
    | { kind: "image"; src: string; alt: string }
    | { kind: "proofs" }
    | { kind: "vault" };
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
    visual: {
      kind: "image",
      src: "/compass-views/compass-front.png",
      alt: "3D Hopf Compass",
    },
  },
  {
    step: "02 · See",
    title: "The Dragon",
    realm: "Visual Intuition",
    realmTone: "border-amber-400/35 bg-amber-400/10 text-amber-200",
    to: "/dragon",
    hook: "Watch a continuous ribbon turn smoothly around an empty core without ever collapsing to a single point.",
    icon: Waves,
    visual: {
      kind: "image",
      src: "/dragon/shell-dragon.png",
      alt: "Dragon in the 5D Shell",
    },
  },
  {
    step: "03 · Explore",
    title: "Math Lab",
    realm: "Interactive Math",
    realmTone: "border-sky-400/35 bg-sky-400/10 text-sky-200",
    to: "/math",
    hook: "Adjust shell geometry, twist, and flow diagnostics in real time across coordinated instruments.",
    icon: FlaskConical,
    visual: {
      kind: "image",
      src: "/compass-views/compass-top.png",
      alt: "5D Sphere & Local Chart",
    },
  },
  {
    step: "04 · Prove",
    title: "Formal Proofs",
    realm: "Formal Proof",
    realmTone: "border-emerald-400/35 bg-emerald-400/10 text-emerald-200",
    to: "/research",
    hash: "track-cosmology",
    hook: "Inspect 36 Lean 4 Cosmology & String-Bridge theorems, fluid DNS records, and the 3-part 3D Field Guide Trilogy.",
    icon: Scale,
    visual: { kind: "proofs" },
  },
  {
    step: "05 · Use",
    title: "Hollow Vault",
    realm: "Real-World Crypto",
    realmTone: "border-amber-300/40 bg-amber-300/12 text-amber-100",
    to: "/vault",
    hook: "Split a post-quantum secret across four shares so any three unlock it while no single share holds the key.",
    icon: KeyRound,
    visual: { kind: "vault" },
  },
];

const CHARTER_STATS = [
  "151 Core + 36 Cosmology & String Bridge Lean 4 Theorems · 0 sorry",
  "26-Run 192³ 3D DNS · 3-Part Field Guide Trilogy",
  "3-of-4 ML-KEM-768 + ML-DSA-65 Vault",
] as const;

const PRESETS: readonly { label: string; value: number; regime: Regime }[] = [
  { label: "Too Loose", value: 18, regime: "loose" },
  { label: "Hollow Balance", value: 50, regime: "balanced" },
  { label: "Too Tight", value: 88, regime: "tight" },
];

function getRegime(tension: number): Regime {
  if (tension < 35) return "loose";
  if (tension > 68) return "tight";
  return "balanced";
}

function SculpturePlaceholder({ regime }: { readonly regime: Regime }) {
  const ringStroke =
    regime === "tight"
      ? "rgba(251, 113, 133, 0.45)"
      : regime === "loose"
        ? "rgba(245, 158, 11, 0.35)"
        : "rgba(34, 211, 238, 0.45)";

  return (
    <div
      className="relative flex h-full w-full items-center justify-center overflow-hidden bg-[#060911]"
      aria-label="Loading interactive 3D hollow-center sculpture"
    >
      <div className="relative flex h-44 w-44 items-center justify-center">
        <div
          className="absolute inset-0 rounded-full border border-dashed opacity-70"
          style={{ borderColor: ringStroke }}
        />
        <div
          className="absolute inset-6 rounded-full border opacity-80"
          style={{ borderColor: ringStroke }}
        />
        <div className="flex h-16 w-16 items-center justify-center rounded-full border border-slate-700/80 bg-[#070b14]/90 font-mono text-lg text-[#f2eadd]/90 shadow-[0_0_32px_rgba(34,211,238,0.18)]">
          ∅
        </div>
      </div>
    </div>
  );
}

function ProofsShowcaseBanner() {
  return (
    <div className="relative flex h-full w-full flex-col justify-between overflow-hidden bg-[#060b12] p-3.5 transition-transform duration-500 group-hover:scale-105">
      {/* Subtle radial grid */}
      <svg
        aria-hidden="true"
        viewBox="0 0 280 144"
        className="pointer-events-none absolute inset-0 h-full w-full opacity-45"
        preserveAspectRatio="xMidYMid slice"
      >
        <defs>
          <radialGradient id="proofs-banner-glow" cx="50%" cy="42%" r="60%">
            <stop offset="0%" stopColor="#10b981" stopOpacity="0.28" />
            <stop offset="55%" stopColor="#22d3ee" stopOpacity="0.09" />
            <stop offset="100%" stopColor="#060b12" stopOpacity="0" />
          </radialGradient>
        </defs>
        <rect width="280" height="144" fill="url(#proofs-banner-glow)" />
        <g stroke="#334155" strokeWidth="0.6" fill="none" opacity="0.65">
          <circle cx="140" cy="72" r="34" strokeDasharray="2 4" />
          <circle cx="140" cy="72" r="64" strokeDasharray="2 5" />
          <circle cx="140" cy="72" r="96" strokeDasharray="3 6" />
          <line x1="140" y1="0" x2="140" y2="144" strokeDasharray="2 5" />
          <line x1="0" y1="72" x2="280" y2="72" strokeDasharray="2 5" />
        </g>
      </svg>

      <div className="relative z-10 flex items-center justify-between gap-2">
        <span className="inline-flex items-center gap-1.5 font-mono text-[9.5px] tracking-[0.14em] text-emerald-300/90 uppercase">
          <span className="h-1.5 w-1.5 rounded-full bg-emerald-400 shadow-[0_0_8px_#34d399]" />
          Lean 4.35.0
        </span>
        <span className="rounded-full border border-emerald-400/35 bg-emerald-400/15 px-2 py-0.5 font-mono text-[9.5px] font-semibold text-emerald-200 shadow-[0_0_12px_rgba(16,185,129,0.2)]">
          0 sorry
        </span>
      </div>

      <div className="relative z-10 flex flex-wrap gap-1.5 pb-1">
        <span className="rounded-md border border-emerald-400/30 bg-[#08131d]/85 px-2 py-0.5 font-mono text-[10px] font-medium text-emerald-100 backdrop-blur-sm">
          151/151 modules
        </span>
        <span className="rounded-md border border-cyan-400/30 bg-[#08131d]/85 px-2 py-0.5 font-mono text-[10px] font-medium text-cyan-100 backdrop-blur-sm">
          3,042 theorems
        </span>
        <span className="rounded-md border border-amber-400/30 bg-[#121012]/85 px-2 py-0.5 font-mono text-[10px] font-medium text-amber-200 backdrop-blur-sm">
          2I₂ ≤ (4/3)S₂W₂
        </span>
      </div>
    </div>
  );
}

function VaultShowcaseBanner() {
  const nodes = [
    { label: "K1", x: 54, y: 34, tone: "#22d3ee" },
    { label: "K2", x: 226, y: 34, tone: "#f59e0b" },
    { label: "K3", x: 226, y: 94, tone: "#38bdf8" },
    { label: "K4", x: 54, y: 94, tone: "#fbbf24" },
  ] as const;

  return (
    <div className="relative flex h-full w-full flex-col justify-end overflow-hidden bg-[#070a12] transition-transform duration-500 group-hover:scale-105">
      <svg
        aria-hidden="true"
        viewBox="0 0 280 144"
        className="absolute inset-0 h-full w-full"
        preserveAspectRatio="xMidYMid slice"
      >
        <defs>
          <radialGradient id="vault-banner-glow" cx="50%" cy="44%" r="58%">
            <stop offset="0%" stopColor="#f59e0b" stopOpacity="0.22" />
            <stop offset="52%" stopColor="#22d3ee" stopOpacity="0.09" />
            <stop offset="100%" stopColor="#070a12" stopOpacity="0" />
          </radialGradient>
        </defs>
        <rect width="280" height="144" fill="url(#vault-banner-glow)" />

        {/* Threshold mesh connecting K1-K4 around the hollow center */}
        <g stroke="#475569" strokeWidth="1" strokeDasharray="3 3" opacity="0.7">
          <line x1="54" y1="34" x2="226" y2="34" />
          <line x1="226" y1="34" x2="226" y2="94" />
          <line x1="226" y1="94" x2="54" y2="94" />
          <line x1="54" y1="94" x2="54" y2="34" />
        </g>

        {/* Spokes stopping cleanly at the hollow perimeter */}
        <g stroke="#f59e0b" strokeOpacity="0.4" strokeWidth="1">
          <line x1="72" y1="40" x2="118" y2="56" />
          <line x1="208" y1="40" x2="162" y2="56" />
          <line x1="208" y1="88" x2="162" y2="72" />
          <line x1="72" y1="88" x2="118" y2="72" />
        </g>

        {/* Central hollow ∅ lock */}
        <circle
          cx="140"
          cy="64"
          r="23"
          fill="#060911"
          stroke="#fbbf24"
          strokeOpacity="0.65"
          strokeWidth="1.4"
        />
        <circle
          cx="140"
          cy="64"
          r="29"
          fill="none"
          stroke="#22d3ee"
          strokeOpacity="0.35"
          strokeWidth="1"
          strokeDasharray="4 4"
        />
        <text
          x="140"
          y="65"
          textAnchor="middle"
          dominantBaseline="central"
          fill="#f2eadd"
          className="font-mono text-[15px] font-semibold"
        >
          ∅
        </text>

        {/* 4 luminous threshold key nodes */}
        {nodes.map((node) => (
          <g key={node.label}>
            <circle
              cx={node.x}
              cy={node.y}
              r="14"
              fill="#0b1220"
              stroke={node.tone}
              strokeOpacity="0.7"
              strokeWidth="1.25"
            />
            <text
              x={node.x}
              y={node.y + 0.5}
              textAnchor="middle"
              dominantBaseline="central"
              fill="#f2eadd"
              className="font-mono text-[10px] font-semibold"
            >
              {node.label}
            </text>
          </g>
        ))}
      </svg>

      <div className="relative z-10 flex justify-center px-2.5 pb-2.5">
        <span className="rounded-full border border-amber-300/35 bg-[#090d16]/90 px-2.5 py-0.5 font-mono text-[9.5px] font-medium tracking-wide text-amber-100/95 backdrop-blur-sm">
          3-of-4 ML-KEM-768 + ML-DSA-65
        </span>
      </div>
    </div>
  );
}

function ExhibitRoomBanner({ room }: { readonly room: ExhibitRoom }) {
  return (
    <div className="relative h-36 w-full overflow-hidden border-b border-slate-800/75 bg-[#060911]">
      {room.visual.kind === "image" ? (
        <img
          src={room.visual.src}
          alt={room.visual.alt}
          loading="lazy"
          className="h-full w-full object-cover transition-transform duration-500 group-hover:scale-105"
        />
      ) : room.visual.kind === "proofs" ? (
        <ProofsShowcaseBanner />
      ) : (
        <VaultShowcaseBanner />
      )}

      {/* Clean bottom gradient scrim into the card body */}
      <div
        aria-hidden="true"
        className="pointer-events-none absolute inset-x-0 bottom-0 h-14 bg-gradient-to-t from-[#0b101b] via-[#0b101b]/45 to-transparent"
      />
    </div>
  );
}

function BreakTheCenterToy() {
  const [tension, setTension] = useState<number>(50);
  const [mounted, setMounted] = useState<boolean>(false);
  const [visited, setVisited] = useState<Record<Regime, boolean>>({
    loose: false,
    balanced: true,
    tight: false,
  });
  const [restoredAfterBreak, setRestoredAfterBreak] = useState<boolean>(false);

  useEffect(() => {
    setMounted(true);
  }, []);

  const regime = getRegime(tension);
  const hasTriedBothBreaks = visited.loose && visited.tight;

  const updateTension = (nextValue: number) => {
    const clamped = Math.max(0, Math.min(100, Math.round(nextValue)));
    const nextRegime = getRegime(clamped);
    setTension(clamped);
    setVisited((prev) => {
      const updated = prev[nextRegime] ? prev : { ...prev, [nextRegime]: true };
      if (updated.loose && updated.tight && nextRegime === "balanced") {
        setRestoredAfterBreak(true);
      }
      return updated;
    });
  };

  const badgeConfig =
    regime === "loose"
      ? {
          text: "Too Loose · Charts disconnected",
          classes: "border-amber-400/35 bg-slate-800/85 text-amber-100",
          dot: "bg-amber-300",
          holonomy: "0.00° (Fractured)",
          holonomyClass: "text-slate-300",
          frameBorder:
            "border-amber-400/25 shadow-[inset_0_1px_0_rgba(255,255,255,0.06),0_0_40px_rgba(245,158,11,0.08)]",
          radialGlow:
            "radial-gradient(circle at 50% 48%, rgba(245,158,11,0.14), rgba(148,163,184,0.09) 48%, rgba(6,9,17,0) 74%)",
        }
      : regime === "tight"
        ? {
            text: "Too Tight · Center captured, twist lost",
            classes: "border-rose-500/45 bg-rose-500/15 text-rose-200",
            dot: "bg-rose-400",
            holonomy: "0.00° (Captured)",
            holonomyClass: "text-rose-300",
            frameBorder:
              "border-rose-500/35 shadow-[inset_0_1px_0_rgba(255,255,255,0.05),0_0_48px_rgba(244,63,94,0.14)]",
            radialGlow:
              "radial-gradient(circle at 50% 48%, rgba(244,63,94,0.22), rgba(251,113,133,0.1) 48%, rgba(6,9,17,0) 74%)",
          }
        : {
            text: "Hollow Center · ⋀⁴ = ∅",
            classes: "border-cyan-400/45 bg-cyan-400/12 text-cyan-200",
            dot: "bg-cyan-300",
            holonomy: "+9.41° (Alive)",
            holonomyClass: "text-amber-300",
            frameBorder:
              "border-cyan-400/30 shadow-[inset_0_1px_0_rgba(255,255,255,0.07),0_0_52px_rgba(34,211,238,0.11)]",
            radialGlow:
              "radial-gradient(circle at 50% 48%, rgba(34,211,238,0.16), rgba(245,158,11,0.09) 46%, rgba(6,9,17,0) 74%)",
          };

  return (
    <div className="relative flex flex-col rounded-2xl border border-slate-800/90 bg-[#0b101b]/95 p-3.5 shadow-[0_28px_72px_rgba(0,0,0,0.6)] backdrop-blur-xl sm:p-5">
      {/* Status & Holonomy Header */}
      <div className="flex flex-wrap items-center justify-between gap-2 border-b border-slate-800/80 pb-3">
        <span
          className={`inline-flex items-center gap-2 rounded-full border px-2.5 py-1 font-mono text-[11px] font-medium transition-colors duration-300 ${badgeConfig.classes}`}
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

      {/* Edge-lit Obsidian Glass 3D WebGL Sculpture Stage */}
      <div
        className={`relative my-3.5 overflow-hidden rounded-2xl border bg-[#060911] transition-all duration-500 ${badgeConfig.frameBorder}`}
      >
        {/* Subtle regime-responsive radial glow */}
        <div
          aria-hidden="true"
          className="pointer-events-none absolute inset-0 z-0 transition-opacity duration-500"
          style={{ background: badgeConfig.radialGlow }}
        />

        {/* Top glass specular hairline */}
        <div
          aria-hidden="true"
          className="pointer-events-none absolute inset-x-6 top-0 z-10 h-px bg-gradient-to-r from-transparent via-white/20 to-transparent"
        />

        <div className="relative z-[1] h-[340px] w-full sm:h-[400px] lg:h-[430px]">
          {mounted ? (
            <Suspense fallback={<SculpturePlaceholder regime={regime} />}>
              <HollowCenterHero3D tension={tension} regime={regime} />
            </Suspense>
          ) : (
            <SculpturePlaceholder regime={regime} />
          )}

          {/* Floating Drag-to-Orbit Micro-Badge */}
          <div className="pointer-events-none absolute right-3 bottom-3 z-10 inline-flex items-center gap-1.5 rounded-full border border-slate-700/75 bg-[#070b14]/80 px-2.5 py-1 font-mono text-[10px] font-medium tracking-wide text-slate-200/90 shadow-[0_6px_18px_rgba(0,0,0,0.45)] backdrop-blur-md">
            <Orbit className="h-3 w-3 text-cyan-300" aria-hidden="true" />
            <span>Drag to orbit 360°</span>
          </div>
        </div>

        {/* Subtle regime caption strip */}
        <div className="relative z-10 flex items-center justify-between border-t border-slate-800/75 bg-[#070b14]/92 px-3.5 py-2 font-mono text-[11px] text-slate-400">
          <span>4 partial charts (U₁–U₄)</span>
          <span className="text-slate-200">
            {regime === "loose"
              ? "No pairwise handoff"
              : regime === "tight"
                ? "All 4 overlap at center"
                : "Pairs overlap · center open"}
          </span>
        </div>
      </div>

      {/* Grip Tension Slider & Regime Presets */}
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
                      ? "flex items-center justify-center gap-1.5 rounded-lg border border-rose-400/60 bg-rose-500/18 px-2 py-2 text-xs font-medium text-rose-100 transition-colors"
                      : preset.regime === "balanced"
                        ? "flex items-center justify-center gap-1.5 rounded-lg border border-cyan-400/60 bg-cyan-400/15 px-2 py-2 text-xs font-medium text-cyan-100 transition-colors"
                        : "flex items-center justify-center gap-1.5 rounded-lg border border-amber-400/45 bg-slate-800/80 px-2 py-2 text-xs font-medium text-amber-100 transition-colors"
                    : "flex items-center justify-center gap-1.5 rounded-lg border border-slate-800 bg-slate-900/70 px-2 py-2 text-xs font-medium text-slate-300 transition-colors hover:border-slate-700 hover:bg-slate-800/80 hover:text-[#f2eadd]"
                }
              >
                <span
                  aria-hidden="true"
                  className={`h-1.5 w-1.5 shrink-0 rounded-full ${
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
    <main className="min-h-[calc(100dvh-3.25rem)] overflow-x-clip bg-[#070a10] text-[#f2eadd]">
      {/* Subtle top atmospheric glow */}
      <div
        aria-hidden="true"
        className="pointer-events-none fixed inset-x-0 top-13 h-[460px] bg-[radial-gradient(ellipse_at_top,rgba(34,211,238,0.08),transparent_58%),radial-gradient(ellipse_at_75%_15%,rgba(245,158,11,0.07),transparent_50%)]"
      />

      <div className="relative mx-auto flex max-w-7xl flex-col gap-14 px-4 py-8 sm:px-6 sm:py-10 lg:gap-20 lg:py-14">
        {/* Above-the-Fold 2-Column Hero */}
        <section
          aria-labelledby="gateway-hero-heading"
          className="grid items-center gap-8 sm:gap-10 lg:grid-cols-12 lg:gap-10"
        >
          <div className="flex flex-col items-start gap-5 sm:gap-6 lg:col-span-5">
            <p className="inline-flex items-center gap-2 rounded-full border border-amber-400/25 bg-amber-400/8 px-3 py-1 font-mono text-[10.5px] tracking-[0.14em] text-amber-200/95 sm:text-[11px]">
              HOLLOW-CENTER GEOMETRY · FORMAL PROOF · WORKING CRYPTO
            </p>

            <h1
              id="gateway-hero-heading"
              className="max-w-xl text-3xl font-semibold tracking-tight text-[#f2eadd] sm:text-5xl lg:text-[3.35rem] lg:leading-[1.06]"
            >
              Nothing single can hold the whole.
            </h1>

            <p className="max-w-xl text-[15px] leading-relaxed text-slate-300 sm:text-[17px]">
              Interfractal shows — in geometry, fluid physics, and post-quantum cryptography — why
              durable systems keep an empty, uncapturable center where partial views hold each
              other in balance. Orbit the sculpture, drag the tension slider to break the center
              yourself, then step into five live rooms.
            </p>

            <div className="flex w-full flex-wrap items-center gap-3 pt-1 sm:w-auto">
              <Link
                to="/environment"
                search={{
                  from: undefined,
                  funnel: undefined,
                  warmup: undefined,
                  door: undefined,
                  goal: undefined,
                }}
                className="inline-flex items-center gap-2 rounded-xl bg-amber-400 px-5 py-3 text-sm font-semibold text-[#070a10] shadow-[0_10px_30px_rgba(245,158,11,0.24)] transition-all hover:bg-amber-300 hover:shadow-[0_12px_36px_rgba(245,158,11,0.34)]"
              >
                Play the 3D Compass
                <ArrowRight className="h-4 w-4" />
              </Link>

              <Link
                to="/research"
                className="inline-flex items-center gap-2 rounded-xl border border-slate-700/90 bg-slate-900/75 px-5 py-3 text-sm font-medium text-[#f2eadd] transition-colors hover:border-cyan-400/50 hover:bg-slate-900 hover:text-cyan-200"
              >
                Read the Proofs
              </Link>
            </div>
          </div>

          <div className="lg:col-span-7">
            <BreakTheCenterToy />
          </div>
        </section>

        {/* Below-the-Fold — The 5 Exhibit Rooms */}
        <section aria-labelledby="exhibit-rooms-heading" className="space-y-6">
          <div className="flex flex-col gap-2.5 sm:flex-row sm:items-end sm:justify-between">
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
            <p className="max-w-md text-sm leading-relaxed text-slate-400">
              Every room marks its epistemic realm clearly so intuition, formal proof, and working
              cryptography never blur together.
            </p>
          </div>

          <div className="grid grid-cols-1 gap-4 sm:grid-cols-2 lg:grid-cols-5">
            {EXHIBIT_ROOMS.map((room) => {
              const Icon = room.icon;
              return (
                <Link
                  key={room.to}
                  to={room.to}
                  hash={room.hash}
                  className="group flex flex-col overflow-hidden rounded-2xl border border-slate-800/90 bg-[#0b101b]/90 transition-all duration-300 hover:-translate-y-0.5 hover:border-amber-400/40 hover:bg-[#0e1524] hover:shadow-[0_16px_40px_rgba(0,0,0,0.45)]"
                >
                  <ExhibitRoomBanner room={room} />

                  <div className="flex flex-1 flex-col justify-between p-4 sm:p-5">
                    <div className="space-y-3">
                      <div className="flex items-center justify-between gap-2">
                        <span className="font-mono text-[11px] tracking-wider text-slate-400">
                          {room.step}
                        </span>
                        <span className="flex h-8 w-8 shrink-0 items-center justify-center rounded-lg border border-slate-800 bg-slate-900/90 text-slate-300 transition-colors group-hover:border-amber-400/35 group-hover:text-amber-300">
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
                      <ArrowRight className="h-3.5 w-3.5 transition-transform duration-300 group-hover:translate-x-1" />
                    </div>
                  </div>
                </Link>
              );
            })}
          </div>
        </section>

        {/* Bottom DEC-GATE-01 Epistemic Charter strip */}
        <footer
          aria-label="DEC-GATE-01 Epistemic Charter"
          className="rounded-2xl border border-slate-800/90 bg-[#0b101b]/80 px-4 py-5 sm:px-6"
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
