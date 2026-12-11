import { useCallback, useEffect, useRef, useState } from "react";
import {
  ChevronLeft,
  ChevronRight,
  Download,
  Film,
  ListVideo,
  Play,
  Sparkles,
} from "lucide-react";
import { FlagshipInteractivePlayer } from "../math/flagship/flagship-interactive-player.tsx";

export type TheaterCategory = "all" | "flagship-trilogy" | "vacuum" | "core";

export type TheaterFilm = {
  id: string;
  number: string;
  part: string;
  category: Exclude<TheaterCategory, "all">;
  title: string;
  duration: string;
  src: string;
  summary: string;
  isInteractiveFlagship?: boolean;
};

export const ALL_THEATER_FILMS: readonly TheaterFilm[] = [
  {
    id: "flagship",
    number: "01",
    part: "Flagship · Interactive",
    category: "flagship-trilogy",
    title: "The Hollow Center Theory (Visionary Edition)",
    duration: "13:17",
    src: "/compass-views/the-hollow-center-theory.mp4",
    summary:
      "The complete, formula-free flagship presentation with 10 animated real-world analogies, live WebGL2 Fresnel glass & sacred-geometry visuals, 12 explanatory cards, and 7 interactive toys.",
    isInteractiveFlagship: true,
  },
  {
    id: "part-1",
    number: "02",
    part: "Trilogy · Part I",
    category: "flagship-trilogy",
    title: "Inside One of the Four Spheres",
    duration: "07:18",
    src: "/compass-views/inside-one-of-the-four-spheres.mp4",
    summary:
      "Our observable universe as one causal sphere inside a minimal four-sphere cover — proving empty four-way overlap, local vacuum balancing, and smooth seam gluing.",
  },
  {
    id: "part-2",
    number: "03",
    part: "Trilogy · Part II",
    category: "flagship-trilogy",
    title: "The Quiet Sky: Why the Planets Still Orbit",
    duration: "05:46",
    src: "/compass-views/the-quiet-sky-why-the-planets-still-orbit.mp4",
    summary:
      "Across the Solar System, the unbroken night sky, and our cosmic horizon — why local vacuum cancellation leaves zero cosmic walls and keeps planetary orbits intact.",
  },
  {
    id: "part-3",
    number: "04",
    part: "Trilogy · Part III",
    category: "flagship-trilogy",
    title: "Beyond the Landscape: Strings, Gerbes & the Empty Center",
    duration: "05:45",
    src: "/compass-views/beyond-the-landscape-strings-gerbes-and-the-empty-center.mp4",
    summary:
      "Where the Hollow Center meets string theory — reframing the Swampland puzzle, non-geometric seam transitions, and four-dimensional economy without extra scalar forces.",
  },
  {
    id: "einsteins-problem",
    number: "05",
    part: "Prelude",
    category: "vacuum",
    title: "What's Einstein's Problem?",
    duration: "02:44",
    src: "/compass-views/whats-einsteins-problem.mp4",
    summary:
      "A crisp briefing on the hidden one-global-map assumption inside Einstein's field equation and why dropping the universal constant resolves the vacuum catastrophe.",
  },
  {
    id: "gerbe-discovery",
    number: "06",
    part: "Vacuum Series",
    category: "vacuum",
    title: "The Hollow Center Gerbe Discovery",
    duration: "02:59",
    src: "/compass-views/hollow-center-gerbe-discovery.mp4",
    summary:
      "How the overlapping four-sphere geometry and local balancing mechanism were discovered and formalized across the open Lean 4 library.",
  },
  {
    id: "vac-educated",
    number: "07",
    part: "Vacuum Series",
    category: "vacuum",
    title: "The Vacuum Catastrophe (Deep Explainer)",
    duration: "03:47",
    src: "/compass-views/vacuum-catastrophe-educated-explainer.mp4",
    summary:
      "An accessible, thorough walkthrough of the 120-order-of-magnitude mismatch between quantum empty space and astronomical observation.",
  },
  {
    id: "vac-kids",
    number: "08",
    part: "For 8-Year-Olds",
    category: "vacuum",
    title: "The Biggest Oops in Space",
    duration: "01:59",
    src: "/compass-views/vacuum-catastrophe-for-8-year-olds.mp4",
    summary:
      "The playful, story-driven explanation of the vacuum catastrophe and the Hollow Center told so an eight-year-old — or anyone — can grasp it immediately.",
  },
  {
    id: "vac-hollow",
    number: "09",
    part: "Vacuum Series",
    category: "vacuum",
    title: "The Vacuum Catastrophe & The Hollow Center",
    duration: "02:03",
    src: "/compass-views/vacuum-catastrophe-hollow-center.mp4",
    summary:
      "Why removing the single global anchor lets every local neighborhood absorb its own quantum vacuum energy cleanly.",
  },
  {
    id: "live-instrument",
    number: "10",
    part: "Interfractal Core",
    category: "core",
    title: "Interfractal Live 3D Instrument Documentary",
    duration: "04:24",
    src: "/compass-views/interfractal-live-instrument-documentary.mp4",
    summary:
      "Inside the live 3D mathematical instrument — how the Hopf sphere, nested shells, and fluid-return geometry come alive interactively.",
  },
  {
    id: "vault-unveiling",
    number: "11",
    part: "Cryptography",
    category: "core",
    title: "The Hollow Center Vault Unveiling",
    duration: "01:33",
    src: "/compass-views/hollow-center-vault-unveiling.mp4",
    summary:
      "Applying the Hollow Center principle to post-quantum security: 3-of-4 threshold cryptography with zero single master key to steal.",
  },
  {
    id: "constitution",
    number: "12",
    part: "Governance & Math",
    category: "core",
    title: "Metacanon Constitution × Math Explainer",
    duration: "06:36",
    src: "/compass-views/metacanon-constitution-math-explainer.mp4",
    summary:
      "How balanced local perspectives around an empty center illuminate constitutional design, checks and balances, and non-centralized stewardship.",
  },
  {
    id: "cdiss-compass",
    number: "13",
    part: "Geometry",
    category: "core",
    title: "CDISS Hopf Compass Explainer",
    duration: "04:28",
    src: "/compass-views/cdiss-hopf-compass-explainer.mp4",
    summary:
      "A guided tour of the six-axis Hopf compass and how higher-dimensional rotations project cleanly into three-dimensional orientation.",
  },
  {
    id: "dragon-1111",
    number: "14",
    part: "Contemplative · 11:11",
    category: "core",
    title: "Dragon 11:11 Yoga Nidra",
    duration: "11:11",
    src: "/compass-views/dragon-1111-yoga-nidra.mp4",
    summary:
      "An eleven-minute-and-eleven-second guided contemplative journey tracing the 3D Hopf Dragon along eleven stillness movements back to center.",
  },
];

const CATEGORIES: readonly { id: TheaterCategory; label: string }[] = [
  { id: "all", label: "All 14 Films" },
  { id: "flagship-trilogy", label: "Flagship & Trilogy (4)" },
  { id: "vacuum", label: "Vacuum Explainers (5)" },
  { id: "core", label: "Architecture & Practice (5)" },
];

export function AllFilmsTheater() {
  const [activeId, setActiveId] = useState<string>("flagship");
  const [category, setCategory] = useState<TheaterCategory>("all");
  const [autoPlayNext, setAutoPlayNext] = useState(true);
  const videoRef = useRef<HTMLVideoElement | null>(null);
  const shouldAutoPlayRef = useRef(false);

  const activeIndex = ALL_THEATER_FILMS.findIndex((f) => f.id === activeId);
  const activeFilm = ALL_THEATER_FILMS[activeIndex] ?? ALL_THEATER_FILMS[0];

  const visibleFilms =
    category === "all"
      ? ALL_THEATER_FILMS
      : ALL_THEATER_FILMS.filter((f) => f.category === category);

  const selectFilm = useCallback((id: string, autoPlay = false) => {
    shouldAutoPlayRef.current = autoPlay;
    setActiveId(id);
  }, []);

  const goPrev = useCallback(() => {
    const prevIdx = (activeIndex - 1 + ALL_THEATER_FILMS.length) % ALL_THEATER_FILMS.length;
    selectFilm(ALL_THEATER_FILMS[prevIdx].id, true);
  }, [activeIndex, selectFilm]);

  const goNext = useCallback(() => {
    const nextIdx = (activeIndex + 1) % ALL_THEATER_FILMS.length;
    selectFilm(ALL_THEATER_FILMS[nextIdx].id, true);
  }, [activeIndex, selectFilm]);

  useEffect(() => {
    if (!activeFilm.isInteractiveFlagship && shouldAutoPlayRef.current && videoRef.current) {
      shouldAutoPlayRef.current = false;
      void videoRef.current.play().catch(() => {
        // autoplay may be blocked until user gesture
      });
    }
  }, [activeFilm]);

  const nextFilm = ALL_THEATER_FILMS[(activeIndex + 1) % ALL_THEATER_FILMS.length];

  return (
    <div className="space-y-6">
      {/* Main Cinema Stage */}
      <div className="space-y-4">
        <div className="flex flex-wrap items-center justify-between gap-3 rounded-2xl border border-slate-800/90 bg-[#070c18]/90 px-4 py-3">
          <div className="min-w-0">
            <div className="flex flex-wrap items-center gap-2 font-mono text-[11px] uppercase tracking-[0.15em]">
              <span className="text-amber-300">
                Film {activeFilm.number} / 14 · {activeFilm.part}
              </span>
              <span className="text-slate-500">·</span>
              <span className="text-cyan-300">Unified Calm Storyteller Voice</span>
            </div>
            <h2 className="mt-0.5 truncate text-lg font-semibold text-slate-50 sm:text-xl">
              {activeFilm.title}
            </h2>
          </div>

          <div className="flex flex-wrap items-center gap-2">
            <button
              type="button"
              onClick={goPrev}
              className="inline-flex items-center gap-1 rounded-full border border-slate-700 bg-slate-900/80 px-3 py-1.5 font-mono text-xs text-slate-200 transition hover:border-cyan-400/60 hover:text-cyan-200"
            >
              <ChevronLeft size={14} /> Prev
            </button>
            <button
              type="button"
              onClick={goNext}
              className="inline-flex items-center gap-1 rounded-full border border-slate-700 bg-slate-900/80 px-3 py-1.5 font-mono text-xs text-slate-200 transition hover:border-cyan-400/60 hover:text-cyan-200"
            >
              Next <ChevronRight size={14} />
            </button>
            <button
              type="button"
              onClick={() => setAutoPlayNext((v) => !v)}
              className={`inline-flex items-center gap-1.5 rounded-full border px-3 py-1.5 font-mono text-xs transition ${
                autoPlayNext
                  ? "border-emerald-400/50 bg-emerald-400/15 text-emerald-200"
                  : "border-slate-700 bg-slate-900/80 text-slate-400"
              }`}
            >
              <ListVideo size={13} />
              Auto-Next: {autoPlayNext ? "ON" : "OFF"}
            </button>
            <a
              href={activeFilm.src}
              download
              className="inline-flex items-center gap-1.5 rounded-full border border-amber-300/40 bg-amber-300/10 px-3 py-1.5 font-mono text-xs text-amber-200 transition hover:bg-amber-300/20"
            >
              <Download size={13} />
              MP4
            </a>
          </div>
        </div>

        {/* Active Player: Live WebGL2 Interactive Presentation for Flagship, HD Video for Films 02–14 */}
        {activeFilm.isInteractiveFlagship ? (
          <FlagshipInteractivePlayer />
        ) : (
          <div className="overflow-hidden rounded-2xl border border-slate-700/80 bg-black shadow-2xl">
            <video
              ref={videoRef}
              key={activeFilm.src}
              src={activeFilm.src}
              controls
              playsInline
              preload="metadata"
              onEnded={() => {
                if (autoPlayNext) goNext();
              }}
              className="aspect-video w-full bg-black"
            />
            <div className="flex flex-wrap items-center justify-between gap-3 border-t border-slate-800/90 bg-[#060b16] px-4 py-3 text-xs text-slate-300">
              <p className="max-w-3xl leading-relaxed text-slate-300">{activeFilm.summary}</p>
              <button
                type="button"
                onClick={goNext}
                className="inline-flex shrink-0 items-center gap-1.5 rounded-lg border border-slate-700 bg-slate-900 px-3 py-1.5 font-mono text-[11px] text-amber-200 transition hover:border-amber-300/60"
              >
                Up Next: {nextFilm.number} · {nextFilm.title.slice(0, 26)}
                {nextFilm.title.length > 26 ? "…" : ""}
                <ChevronRight size={13} />
              </button>
            </div>
          </div>
        )}
      </div>

      {/* Series Filter Bar + All 14 Films Screening Grid */}
      <div className="rounded-2xl border border-slate-800/90 bg-[#070c18]/85 p-4 sm:p-5">
        <div className="mb-4 flex flex-wrap items-center justify-between gap-3">
          <div className="flex items-center gap-2">
            <Film size={16} className="text-amber-300" />
            <h3 className="text-base font-semibold text-slate-100">
              Complete Interfractal Film Library ({visibleFilms.length})
            </h3>
          </div>
          <div className="flex flex-wrap gap-1.5">
            {CATEGORIES.map((cat) => {
              const selected = category === cat.id;
              return (
                <button
                  key={cat.id}
                  type="button"
                  onClick={() => setCategory(cat.id)}
                  className={`rounded-full border px-3 py-1 font-mono text-[11px] transition ${
                    selected
                      ? "border-amber-300/60 bg-amber-300/15 text-amber-100"
                      : "border-slate-700/80 bg-slate-900/70 text-slate-400 hover:border-slate-500 hover:text-slate-200"
                  }`}
                >
                  {cat.label}
                </button>
              );
            })}
          </div>
        </div>

        <div className="grid gap-3 sm:grid-cols-2 lg:grid-cols-3">
          {visibleFilms.map((film) => {
            const isPlayingThis = film.id === activeFilm.id;
            return (
              <button
                key={film.id}
                type="button"
                onClick={() => selectFilm(film.id, !film.isInteractiveFlagship)}
                className={`group flex flex-col justify-between rounded-xl border p-3.5 text-left transition ${
                  isPlayingThis
                    ? "border-amber-300/70 bg-amber-300/12 text-slate-50 shadow-[0_0_24px_rgba(251,191,36,0.12)]"
                    : "border-slate-800/90 bg-slate-950/65 text-slate-300 hover:border-cyan-400/50 hover:bg-slate-900/75"
                }`}
              >
                <div>
                  <div className="flex items-center justify-between gap-2 font-mono text-[10px] uppercase tracking-wider">
                    <span className={isPlayingThis ? "text-amber-200" : "text-cyan-300/85"}>
                      {film.number} · {film.part}
                    </span>
                    <span className="text-slate-400">{film.duration}</span>
                  </div>
                  <div className="mt-1.5 text-sm font-semibold leading-snug text-slate-100 group-hover:text-white">
                    {film.title}
                  </div>
                  <p className="mt-1.5 line-clamp-2 text-xs leading-relaxed text-slate-400">
                    {film.summary}
                  </p>
                </div>

                <div className="mt-3 flex items-center justify-between font-mono text-[10px]">
                  <span
                    className={`inline-flex items-center gap-1 ${
                      isPlayingThis ? "text-amber-300" : "text-slate-400 group-hover:text-cyan-300"
                    }`}
                  >
                    {film.isInteractiveFlagship ? (
                      <Sparkles size={11} />
                    ) : (
                      <Play size={11} className="fill-current" />
                    )}
                    {isPlayingThis ? "Now Playing" : "Play in Theater"}
                  </span>
                </div>
              </button>
            );
          })}
        </div>
      </div>
    </div>
  );
}
