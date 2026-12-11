import { useCallback, useEffect, useRef, useState } from "react";
import {
  BookOpen,
  ChevronDown,
  ChevronUp,
  Layers,
  Maximize2,
  Minimize2,
  Pause,
  Play,
  RotateCcw,
  RotateCw,
  Sparkles,
  Volume2,
  VolumeX,
  X,
} from "lucide-react";
import {
  EXPLAINER_CARDS,
  FLAGSHIP_CHAPTERS,
  FLAGSHIP_TOTAL_DURATION,
  formatTimecode,
  getActiveCard,
  getActiveChapter,
  mapAudioToStoryTime,
  type ExplainerCard,
} from "./flagship-data.ts";
import { FlagshipStoryStage } from "./flagship-story-stage.tsx";
import { ActiveChapterToy } from "./flagship-toys.tsx";

type OverlayMode = "full" | "minimal" | "off";

const ACCENT_BORDER: Record<ExplainerCard["accent"], string> = {
  cyan: "border-cyan-400/35",
  emerald: "border-emerald-400/35",
  amber: "border-amber-400/40",
  violet: "border-violet-400/35",
};

const ACCENT_TEXT: Record<ExplainerCard["accent"], string> = {
  cyan: "text-cyan-300",
  emerald: "text-emerald-300",
  amber: "text-amber-300",
  violet: "text-violet-300",
};

export function FlagshipInteractivePlayer({
  audioSrc = "/compass-views/the-hollow-center-theory-audio.m4a",
}: {
  src?: string;
  audioSrc?: string;
}) {
  const containerRef = useRef<HTMLDivElement | null>(null);
  const audioRef = useRef<HTMLAudioElement | null>(null);
  const wasPlayingBeforePauseRef = useRef(false);
  const pendingSeekRef = useRef<number | null>(null);

  const [isPlaying, setIsPlaying] = useState(false);
  const [currentTime, setCurrentTime] = useState(0);
  const [duration, setDuration] = useState(FLAGSHIP_TOTAL_DURATION);
  const [muted, setMuted] = useState(false);
  const [rate, setRate] = useState<1 | 1.25 | 1.5>(1);
  const [isFullscreen, setIsFullscreen] = useState(false);

  const [overlayMode, setOverlayMode] = useState<OverlayMode>("full");
  const [expandedCardId, setExpandedCardId] = useState<string | null>(null);
  const [toyCollapsed, setToyCollapsed] = useState(false);
  const [pausedForExplore, setPausedForExplore] = useState(false);
  const [pulseIcon, setPulseIcon] = useState<"play" | "pause" | null>(null);
  const [hoverTime, setHoverTime] = useState<number | null>(null);

  const activeChapter = getActiveChapter(currentTime);
  const activeCard = getActiveCard(currentTime);
  const isEndCard = currentTime >= 780;
  const isTitleCard = currentTime < 7.5;

  // Keep expandedCardId cleared if user scrubs away from that card
  useEffect(() => {
    if (expandedCardId && activeCard?.id !== expandedCardId) {
      setExpandedCardId(null);
    }
  }, [activeCard?.id, expandedCardId]);

  // Load saved overlay mode preference
  useEffect(() => {
    try {
      const saved = window.localStorage.getItem("flagship-overlay-mode");
      if (saved === "full" || saved === "minimal" || saved === "off") {
        setOverlayMode(saved);
      }
    } catch {
      // ignore storage restrictions
    }
  }, []);

  const cycleOverlayMode = useCallback(() => {
    setOverlayMode((prev) => {
      const next: OverlayMode = prev === "full" ? "minimal" : prev === "minimal" ? "off" : "full";
      try {
        window.localStorage.setItem("flagship-overlay-mode", next);
      } catch {
        // ignore
      }
      return next;
    });
  }, []);

  const togglePlay = useCallback(() => {
    const a = audioRef.current;
    if (!a) return;
    if (a.paused) {
      void a.play();
      setPausedForExplore(false);
      setPulseIcon("play");
    } else {
      a.pause();
      setPulseIcon("pause");
    }
    window.setTimeout(() => setPulseIcon(null), 320);
  }, []);

  const seekTo = useCallback(
    (sec: number) => {
      const a = audioRef.current;
      const clamped = Math.max(0, Math.min(duration, sec));
      setCurrentTime(clamped);
      if (a) {
        if (a.readyState >= 1) {
          a.currentTime = clamped;
          pendingSeekRef.current = null;
        } else {
          pendingSeekRef.current = clamped;
          a.load();
        }
      }
    },
    [duration],
  );

  const skipBy = useCallback(
    (delta: number) => {
      const a = audioRef.current;
      const base = a && a.readyState >= 1 ? a.currentTime : currentTime;
      seekTo(base + delta);
    },
    [currentTime, seekTo],
  );

  const pauseForDeepDive = useCallback(() => {
    const a = audioRef.current;
    if (a && !a.paused) {
      wasPlayingBeforePauseRef.current = true;
      a.pause();
      setPausedForExplore(true);
    }
  }, []);

  const resumeFromExplore = useCallback(() => {
    setExpandedCardId(null);
    setPausedForExplore(false);
    const a = audioRef.current;
    if (a && wasPlayingBeforePauseRef.current) {
      wasPlayingBeforePauseRef.current = false;
      void a.play();
    } else if (a && a.paused) {
      void a.play();
    }
  }, []);

  const toggleFullscreen = useCallback(() => {
    const el = containerRef.current;
    if (!el) return;
    if (!document.fullscreenElement) {
      void el.requestFullscreen?.();
    } else {
      void document.exitFullscreen?.();
    }
  }, []);

  useEffect(() => {
    const onFs = () => setIsFullscreen(Boolean(document.fullscreenElement));
    document.addEventListener("fullscreenchange", onFs);
    return () => document.removeEventListener("fullscreenchange", onFs);
  }, []);

  useEffect(() => {
    const onKey = (e: KeyboardEvent) => {
      const tag = (e.target as HTMLElement | null)?.tagName;
      if (tag === "INPUT" || tag === "TEXTAREA" || tag === "SELECT") return;
      if (e.key === "i" || e.key === "I") {
        e.preventDefault();
        cycleOverlayMode();
      } else if (e.key === "Escape" && (expandedCardId || pausedForExplore)) {
        e.preventDefault();
        resumeFromExplore();
      }
    };
    window.addEventListener("keydown", onKey);
    return () => window.removeEventListener("keydown", onKey);
  }, [cycleOverlayMode, expandedCardId, pausedForExplore, resumeFromExplore]);

  const cycleRate = () => {
    const next: 1 | 1.25 | 1.5 = rate === 1 ? 1.25 : rate === 1.25 ? 1.5 : 1;
    setRate(next);
    if (audioRef.current) audioRef.current.playbackRate = next;
  };

  const toggleMute = () => {
    const a = audioRef.current;
    if (!a) return;
    a.muted = !a.muted;
    setMuted(a.muted);
  };

  const isExpanded = Boolean(activeCard && expandedCardId === activeCard.id);

  return (
    <div ref={containerRef} className="overflow-hidden rounded-2xl border border-slate-700/80 bg-[#040812] shadow-2xl">
      {/* Hidden Master Narration Audio Track */}
      <audio
        ref={audioRef}
        src={audioSrc}
        preload="metadata"
        onTimeUpdate={(e) => {
          if (pendingSeekRef.current === null && e.currentTarget.readyState >= 1) {
            setCurrentTime(e.currentTarget.currentTime);
          }
        }}
        onLoadedMetadata={(e) => {
          if (Number.isFinite(e.currentTarget.duration) && e.currentTarget.duration > 0) {
            setDuration(e.currentTarget.duration);
          }
          if (pendingSeekRef.current !== null) {
            e.currentTarget.currentTime = pendingSeekRef.current;
            pendingSeekRef.current = null;
          }
        }}
        onPlay={() => {
          setIsPlaying(true);
          setPausedForExplore(false);
        }}
        onPause={() => setIsPlaying(false)}
      />

      {/* 16:9 Live 60fps Formula-Free Entity & Analogy Stage */}
      <div
        className="relative aspect-video w-full select-none bg-[#040710]"
        onClick={togglePlay}
        onDoubleClick={toggleFullscreen}
      >
        <FlagshipStoryStage currentTime={mapAudioToStoryTime(currentTime)} isPlaying={isPlaying} />

        {/* Subtle Top Chapter HUD */}
        <div className="pointer-events-none absolute inset-x-4 top-3 z-10 flex items-center justify-between font-mono text-[10px] uppercase tracking-[0.16em]">
          <span className="text-amber-200/90">
            {activeChapter.code} / 07 — {activeChapter.shortTitle}
          </span>
          <span className="hidden sm:inline-block rounded-full border border-slate-700/70 bg-[#070d1a]/75 px-2.5 py-0.5 text-[9px] text-emerald-300/90 backdrop-blur-sm">
            Zero Formulas · Entities, Analogies &amp; Live Animations
          </span>
        </div>

        {/* Subtle center play/pause feedback pulse */}
        {pulseIcon && (
          <div className="pointer-events-none absolute inset-0 z-10 flex items-center justify-center">
            <div className="flex h-14 w-14 items-center justify-center rounded-full border border-white/25 bg-black/60 text-white backdrop-blur-md">
              {pulseIcon === "play" ? <Play size={24} className="ml-0.5" /> : <Pause size={24} />}
            </div>
          </div>
        )}

        {/* Initial centered play CTA before playback starts */}
        {!isPlaying && currentTime < 0.2 && (
          <div className="pointer-events-none absolute inset-0 z-10 flex items-center justify-center bg-gradient-to-t from-black/45 via-transparent to-black/20">
            <button
              type="button"
              onClick={(e) => {
                e.stopPropagation();
                togglePlay();
              }}
              className="pointer-events-auto group flex items-center gap-3 rounded-full border border-amber-300/60 bg-[#070d1a]/88 px-6 py-3.5 text-slate-100 shadow-[0_12px_40px_rgba(0,0,0,0.65)] backdrop-blur-md transition hover:scale-[1.03] hover:border-amber-200 hover:bg-[#0b1529]"
            >
              <span className="flex h-10 w-10 items-center justify-center rounded-full bg-amber-300 text-slate-950 transition group-hover:bg-amber-200">
                <Play size={18} className="ml-0.5 fill-current" />
              </span>
              <span className="text-left">
                <span className="block font-mono text-[10px] uppercase tracking-[0.16em] text-amber-300">
                  Interactive Animated Presentation · 13:17
                </span>
                <span className="block text-sm font-semibold">Watch The Hollow Center Theory</span>
              </span>
            </button>
          </div>
        )}

        {/* Dim backdrop only when user opens Go Deeper on desktop */}
        {isExpanded && (
          <div
            className="hidden lg:block absolute inset-0 z-10 bg-black/25 transition-opacity"
            onClick={(e) => {
              e.stopPropagation();
              resumeFromExplore();
            }}
          />
        )}

        {/* ====================================================================
         * DESKTOP SAFE-ZONE INTERACTIVE OVERLAY LAYER (lg+ only; zero clutter on mobile)
         * ================================================================== */}
        {overlayMode !== "off" && !isEndCard && (
          <div className="pointer-events-none absolute inset-0 z-20 hidden lg:block">
            {/* TOP-LEFT SAFE WING: Timecoded Explanatory Card */}
            {overlayMode === "full" && activeCard && !isTitleCard && (
              <div
                onClick={(e) => e.stopPropagation()}
                className={`pointer-events-auto absolute left-3.5 top-[12.5%] w-[276px] rounded-xl border bg-[#070d1a]/84 p-3.5 text-slate-100 shadow-[0_12px_36px_rgba(0,0,0,0.55)] backdrop-blur-md transition-all duration-300 ${ACCENT_BORDER[activeCard.accent]}`}
              >
                <div className="flex items-center justify-between gap-2">
                  <span
                    className={`font-mono text-[10px] uppercase tracking-[0.15em] ${ACCENT_TEXT[activeCard.accent]}`}
                  >
                    {activeCard.tag}
                  </span>
                  {activeCard.isModule47Draft && (
                    <span className="shrink-0 whitespace-nowrap rounded-full border border-amber-400/40 bg-amber-400/15 px-1.5 py-0.5 font-mono text-[9px] text-amber-200">
                      Draft · NOT_RUN
                    </span>
                  )}
                </div>

                <h4 className="mt-1 text-sm font-semibold leading-snug text-slate-50">
                  {activeCard.headline}
                </h4>
                <p className="mt-1.5 text-xs leading-relaxed text-slate-300">
                  {activeCard.physicalEffect}
                </p>

                {isExpanded && (
                  <div className="mt-2.5 rounded-lg border border-slate-700/70 bg-slate-950/80 p-2.5 text-[11px] leading-relaxed text-slate-200">
                    {activeCard.goDeeper}
                  </div>
                )}

                <div className="mt-2.5 flex items-center justify-between gap-2">
                  <button
                    type="button"
                    onClick={() => {
                      if (isExpanded) {
                        resumeFromExplore();
                      } else {
                        setExpandedCardId(activeCard.id);
                        pauseForDeepDive();
                      }
                    }}
                    className="inline-flex items-center gap-1 rounded-md border border-slate-600/70 bg-slate-900/80 px-2 py-1 font-mono text-[10px] text-slate-200 transition hover:border-cyan-400/60 hover:text-cyan-200"
                  >
                    <BookOpen size={11} />
                    {isExpanded ? "Close Note" : "Go Deeper"}
                  </button>

                  {pausedForExplore && (
                    <button
                      type="button"
                      onClick={resumeFromExplore}
                      className="inline-flex items-center gap-1 rounded-md border border-emerald-400/60 bg-emerald-400/20 px-2 py-1 font-mono text-[10px] font-medium text-emerald-100 hover:bg-emerald-400/30"
                    >
                      <Play size={10} className="fill-current" /> Resume Film
                    </button>
                  )}
                </div>
              </div>
            )}

            {/* MINIMAL MODE PILL: Tiny unobtrusive corner badge */}
            {overlayMode === "minimal" && (
              <button
                type="button"
                onClick={(e) => {
                  e.stopPropagation();
                  setOverlayMode("full");
                }}
                className="pointer-events-auto absolute bottom-[11%] left-3.5 inline-flex items-center gap-1.5 rounded-full border border-amber-300/45 bg-[#070d1a]/82 px-3 py-1.5 font-mono text-[10px] text-amber-200 shadow-lg backdrop-blur-md hover:border-amber-300"
              >
                <Sparkles size={11} />
                {activeCard ? `+1 Insight · Ch ${activeChapter.code}` : `Interactive Lab · Ch ${activeChapter.code}`}
              </button>
            )}

            {/* BOTTOM-RIGHT SAFE WING: Active Chapter Interactive Physics Toy */}
            {overlayMode === "full" && !isTitleCard && (
              <div
                onClick={(e) => e.stopPropagation()}
                className="pointer-events-auto absolute bottom-3 right-3.5"
              >
                {toyCollapsed ? (
                  <button
                    type="button"
                    onClick={() => setToyCollapsed(false)}
                    className="inline-flex items-center gap-1.5 rounded-full border border-amber-300/45 bg-[#070d1a]/84 px-3 py-1.5 font-mono text-[10px] uppercase tracking-wider text-amber-200 shadow-lg backdrop-blur-md hover:border-amber-200"
                  >
                    <Sparkles size={11} />
                    Interactive Lab · Ch {activeChapter.code}
                    <ChevronUp size={12} />
                  </button>
                ) : (
                  <div className="w-[276px] rounded-xl border border-slate-500/30 bg-[#070d1a]/84 p-3 text-slate-100 shadow-[0_12px_36px_rgba(0,0,0,0.55)] backdrop-blur-md">
                    <div className="mb-2 flex items-center justify-between gap-2">
                      <div className="flex items-center gap-1.5 font-mono text-[10px] uppercase tracking-[0.14em] text-amber-300">
                        <span className="h-1.5 w-1.5 rounded-full bg-amber-300" />
                        Interactive · Ch {activeChapter.code}
                      </div>
                      <button
                        type="button"
                        onClick={() => setToyCollapsed(true)}
                        title="Collapse interactive lab"
                        className="rounded p-0.5 text-slate-400 hover:bg-slate-800 hover:text-slate-100"
                      >
                        <ChevronDown size={13} />
                      </button>
                    </div>
                    <div className="mb-1 text-xs font-semibold text-slate-100">
                      {activeChapter.toyTitle}
                    </div>
                    <p className="mb-2 text-[11px] leading-snug text-slate-400">
                      {activeChapter.toyPrompt}
                    </p>
                    <ActiveChapterToy scene={activeChapter.index} />
                  </div>
                )}
              </div>
            )}
          </div>
        )}
      </div>

      {/* ====================================================================
       * CUSTOM CINEMA CONTROL BAR (Docked flush below video — never blocks KaTeX)
       * ================================================================== */}
      <div className="border-t border-slate-800/90 bg-[#060b16] px-3.5 py-2.5 sm:px-4">
        {/* 7-Chapter Segmented Timeline with Explanatory Card Diamonds */}
        <div
          className="relative mb-2.5 flex h-5 cursor-pointer items-center gap-1"
          onMouseLeave={() => setHoverTime(null)}
          onMouseMove={(e) => {
            const rect = e.currentTarget.getBoundingClientRect();
            const frac = Math.max(0, Math.min(1, (e.clientX - rect.left) / rect.width));
            setHoverTime(frac * duration);
          }}
          onClick={(e) => {
            const rect = e.currentTarget.getBoundingClientRect();
            const frac = Math.max(0, Math.min(1, (e.clientX - rect.left) / rect.width));
            seekTo(frac * duration);
          }}
        >
          {FLAGSHIP_CHAPTERS.map((ch) => {
            const segWidth = ((ch.end - ch.start) / FLAGSHIP_TOTAL_DURATION) * 100;
            const fillFrac =
              currentTime <= ch.start
                ? 0
                : currentTime >= ch.end
                  ? 1
                  : (currentTime - ch.start) / (ch.end - ch.start);
            return (
              <div
                key={ch.index}
                style={{ width: `${segWidth}%` }}
                className="relative h-2 overflow-hidden rounded-full bg-slate-800/90 transition-all hover:h-2.5"
              >
                <div
                  className="h-full bg-gradient-to-r from-cyan-400 via-emerald-400 to-amber-300"
                  style={{ width: `${fillFrac * 100}%` }}
                />
              </div>
            );
          })}

          {/* Explanatory card cue diamonds */}
          {EXPLAINER_CARDS.map((c) => {
            const leftPct = (c.start / FLAGSHIP_TOTAL_DURATION) * 100;
            const isActive = activeCard?.id === c.id;
            return (
              <span
                key={c.id}
                title={`${formatTimecode(c.start)} · ${c.headline}`}
                style={{ left: `${leftPct}%` }}
                className={`pointer-events-none absolute top-1/2 h-2 w-2 -translate-x-1/2 -translate-y-1/2 rotate-45 border transition ${
                  isActive
                    ? "scale-125 border-amber-100 bg-amber-300"
                    : "border-amber-300/60 bg-[#060b16]"
                }`}
              />
            );
          })}

          {/* Hover chapter tooltip */}
          {hoverTime !== null && (
            <div
              style={{
                left: `${Math.min(88, Math.max(12, (hoverTime / duration) * 100))}%`,
              }}
              className="pointer-events-none absolute -top-8 -translate-x-1/2 whitespace-nowrap rounded-md border border-slate-700 bg-slate-950/95 px-2 py-0.5 font-mono text-[10px] text-slate-200 shadow-lg"
            >
              {formatTimecode(hoverTime)} · Ch {getActiveChapter(hoverTime).code}{" "}
              {getActiveChapter(hoverTime).shortTitle}
            </div>
          )}
        </div>

        {/* Transport & Interactive Layer Controls */}
        <div className="flex flex-wrap items-center justify-between gap-2">
          <div className="flex items-center gap-1.5 sm:gap-2">
            <button
              type="button"
              onClick={togglePlay}
              aria-label={isPlaying ? "Pause" : "Play"}
              className="flex h-8 w-8 items-center justify-center rounded-lg border border-slate-700 bg-slate-900 text-slate-100 transition hover:border-cyan-400/60 hover:text-cyan-200"
            >
              {isPlaying ? <Pause size={15} /> : <Play size={15} className="ml-0.5" />}
            </button>
            <button
              type="button"
              onClick={() => skipBy(-10)}
              title="Back 10s"
              className="flex h-8 w-8 items-center justify-center rounded-lg border border-slate-800 bg-slate-900/70 text-slate-300 hover:border-slate-600 hover:text-white"
            >
              <RotateCcw size={14} />
            </button>
            <button
              type="button"
              onClick={() => skipBy(10)}
              title="Forward 10s"
              className="flex h-8 w-8 items-center justify-center rounded-lg border border-slate-800 bg-slate-900/70 text-slate-300 hover:border-slate-600 hover:text-white"
            >
              <RotateCw size={14} />
            </button>

            <span className="ml-1 font-mono text-xs text-slate-300">
              {formatTimecode(currentTime)}{" "}
              <span className="text-slate-500">/ {formatTimecode(duration)}</span>
            </span>

            <span className="hidden sm:inline-block rounded-md border border-slate-800 bg-slate-900/70 px-2 py-0.5 font-mono text-[10px] text-cyan-300">
              Ch {activeChapter.code} · {activeChapter.shortTitle}
            </span>
          </div>

          <div className="flex items-center gap-1.5 sm:gap-2">
            <button
              type="button"
              onClick={cycleOverlayMode}
              title="Cycle interactive overlay (hotkey I)"
              className={`inline-flex items-center gap-1.5 rounded-lg border px-2.5 py-1 font-mono text-[11px] transition ${
                overlayMode === "full"
                  ? "border-amber-300/60 bg-amber-300/15 text-amber-200"
                  : overlayMode === "minimal"
                    ? "border-cyan-400/50 bg-cyan-400/10 text-cyan-200"
                    : "border-slate-700 bg-slate-900/70 text-slate-400"
              }`}
            >
              <Layers size={12} />
              Interactive:{" "}
              <span className="uppercase">
                {overlayMode === "full" ? "On" : overlayMode === "minimal" ? "Minimal" : "Off"}
              </span>
            </button>

            <button
              type="button"
              onClick={cycleRate}
              title="Playback speed"
              className="rounded-lg border border-slate-800 bg-slate-900/70 px-2 py-1 font-mono text-[11px] text-slate-300 hover:border-slate-600 hover:text-white"
            >
              {rate}×
            </button>

            <button
              type="button"
              onClick={toggleMute}
              aria-label={muted ? "Unmute" : "Mute"}
              className="flex h-8 w-8 items-center justify-center rounded-lg border border-slate-800 bg-slate-900/70 text-slate-300 hover:border-slate-600 hover:text-white"
            >
              {muted ? <VolumeX size={14} /> : <Volume2 size={14} />}
            </button>

            <button
              type="button"
              onClick={toggleFullscreen}
              aria-label={isFullscreen ? "Exit fullscreen" : "Fullscreen"}
              className="flex h-8 w-8 items-center justify-center rounded-lg border border-slate-800 bg-slate-900/70 text-slate-300 hover:border-slate-600 hover:text-white"
            >
              {isFullscreen ? <Minimize2 size={14} /> : <Maximize2 size={14} />}
            </button>
          </div>
        </div>

        {/* 7-Chapter Quick Jump Strip */}
        <div className="mt-2.5 flex gap-1.5 overflow-x-auto pb-0.5">
          {FLAGSHIP_CHAPTERS.map((ch) => {
            const selected = ch.index === activeChapter.index;
            return (
              <button
                key={ch.index}
                type="button"
                onClick={() => {
                  const firstCard = EXPLAINER_CARDS.find((c) => c.scene === ch.index);
                  seekTo(firstCard ? firstCard.start + 2 : ch.start + 10);
                }}
                className={`shrink-0 rounded-lg border px-2.5 py-1 font-mono text-[10px] transition ${
                  selected
                    ? "border-amber-300/60 bg-amber-300/15 text-amber-100"
                    : "border-slate-800 bg-slate-900/60 text-slate-400 hover:border-slate-600 hover:text-slate-200"
                }`}
              >
                <span className="text-slate-500">{ch.code}</span> {ch.shortTitle}
              </button>
            );
          })}
        </div>
      </div>

      {/* ====================================================================
       * MOBILE / TABLET COMPANION LAB DECK (< lg) — Zero video obstruction
       * ================================================================== */}
      {overlayMode !== "off" && (
        <div className="grid gap-3 border-t border-slate-800/80 bg-[#070d1a] p-3.5 sm:grid-cols-2 lg:hidden">
          <div className="rounded-xl border border-slate-700/70 bg-slate-950/75 p-3">
            <div className="flex items-center justify-between gap-2 font-mono text-[10px] uppercase tracking-wider text-cyan-300">
              <span>{activeCard ? activeCard.tag : `Chapter ${activeChapter.code}`}</span>
              <span>Synced · {formatTimecode(currentTime)}</span>
            </div>
            {activeCard ? (
              <>
                <h4 className="mt-1 text-sm font-semibold text-slate-100">{activeCard.headline}</h4>
                <p className="mt-1 text-xs leading-relaxed text-slate-300">
                  {activeCard.physicalEffect}
                </p>
                {isExpanded ? (
                  <div className="mt-2 rounded-lg border border-slate-700/70 bg-black/40 p-2 text-[11px] leading-relaxed text-slate-200">
                    {activeCard.goDeeper}
                  </div>
                ) : null}
                <div className="mt-2 flex items-center gap-2">
                  <button
                    type="button"
                    onClick={() => {
                      if (isExpanded) resumeFromExplore();
                      else {
                        setExpandedCardId(activeCard.id);
                        pauseForDeepDive();
                      }
                    }}
                    className="inline-flex items-center gap-1 rounded-md border border-slate-700 bg-slate-900 px-2.5 py-1 font-mono text-[10px] text-slate-200"
                  >
                    {isExpanded ? <X size={11} /> : <BookOpen size={11} />}
                    {isExpanded ? "Close" : "Go Deeper"}
                  </button>
                  {pausedForExplore && (
                    <button
                      type="button"
                      onClick={resumeFromExplore}
                      className="inline-flex items-center gap-1 rounded-md border border-emerald-400/60 bg-emerald-400/20 px-2.5 py-1 font-mono text-[10px] text-emerald-100"
                    >
                      <Play size={10} className="fill-current" /> Resume
                    </button>
                  )}
                </div>
              </>
            ) : (
              <p className="mt-1.5 text-xs text-slate-400">
                {activeChapter.title} — explanatory cards appear automatically at each theorem beat.
              </p>
            )}
          </div>

          <div className="rounded-xl border border-slate-700/70 bg-slate-950/75 p-3">
            <div className="mb-1 flex items-center justify-between font-mono text-[10px] uppercase tracking-wider text-amber-300">
              <span>Interactive Lab · Ch {activeChapter.code}</span>
              <span>Try It</span>
            </div>
            <div className="mb-1 text-xs font-semibold text-slate-100">
              {activeChapter.toyTitle}
            </div>
            <ActiveChapterToy scene={activeChapter.index} />
          </div>
        </div>
      )}
    </div>
  );
}
