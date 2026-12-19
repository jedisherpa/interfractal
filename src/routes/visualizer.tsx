import { useEffect, useState } from "react";
import { createFileRoute } from "@tanstack/react-router";
import { ExternalLink, Sparkles, Trees } from "lucide-react";
import { PerpetualFractalVisualizer } from "../components/visualizer/perpetual-fractal-visualizer.tsx";

type VisualizerId = "mandelbrot" | "colorado-forest";

const FOREST_BASE_HREF = "/visualizers/colorado-forest/index.html";
const FORWARDED_FOREST_PARAMS = ["skipIntro", "act", "lab"] as const;

function buildForestHref(search: string): string {
  const incoming = new URLSearchParams(search);
  const forwarded = new URLSearchParams();
  for (const key of FORWARDED_FOREST_PARAMS) {
    const value = incoming.get(key);
    if (value !== null && value !== "") {
      forwarded.set(key, value);
    }
  }
  const query = forwarded.toString();
  return query ? `${FOREST_BASE_HREF}?${query}` : FOREST_BASE_HREF;
}

export const Route = createFileRoute("/visualizer")({
  component: VisualizerPage,
});

function VisualizerPage() {
  const [active, setActive] = useState<VisualizerId>("mandelbrot");
  const [forestHref, setForestHref] = useState<string>(FOREST_BASE_HREF);

  useEffect(() => {
    if (typeof window === "undefined") return;
    const syncFromUrl = () => {
      const params = new URLSearchParams(window.location.search);
      const v = params.get("v");
      if (v === "forest" || v === "colorado-forest") {
        setActive("colorado-forest");
      } else {
        setActive("mandelbrot");
      }
      setForestHref(buildForestHref(window.location.search));
    };
    syncFromUrl();
    window.addEventListener("popstate", syncFromUrl);
    return () => {
      window.removeEventListener("popstate", syncFromUrl);
    };
  }, []);

  const selectVisualizer = (id: VisualizerId) => {
    setActive(id);
    if (typeof window !== "undefined") {
      const url = new URL(window.location.href);
      if (id === "colorado-forest") {
        url.searchParams.set("v", "forest");
      } else {
        url.searchParams.delete("v");
      }
      window.history.replaceState({}, "", url.toString());
      setForestHref(buildForestHref(url.search));
    }
  };

  return (
    <main className="flex h-[calc(100dvh-3.25rem)] flex-col overflow-hidden bg-[#03050c] text-slate-100">
      <div className="shrink-0 border-b border-slate-800/80 bg-[#060a14]/95 px-3 py-2 sm:px-6">
        <div className="mx-auto flex max-w-7xl flex-wrap items-center justify-between gap-2">
          <div className="flex flex-wrap items-center gap-2">
            <span className="mr-1 font-mono text-[11px] tracking-wider text-slate-400 uppercase">
              Visualizers
            </span>
            <button
              type="button"
              onClick={() => selectVisualizer("mandelbrot")}
              className={
                active === "mandelbrot"
                  ? "inline-flex cursor-pointer items-center gap-1.5 rounded-full border border-cyan-400/50 bg-cyan-400/15 px-3 py-1 text-xs font-semibold text-cyan-200 transition-colors"
                  : "inline-flex cursor-pointer items-center gap-1.5 rounded-full border border-slate-700/80 bg-slate-900/70 px-3 py-1 text-xs font-medium text-slate-300 transition-colors hover:border-slate-500 hover:text-white"
              }
            >
              <Sparkles className="h-3.5 w-3.5" />
              Mandelbrot × Lean 4
            </button>
            <button
              type="button"
              onClick={() => selectVisualizer("colorado-forest")}
              className={
                active === "colorado-forest"
                  ? "inline-flex cursor-pointer items-center gap-1.5 rounded-full border border-amber-400/60 bg-amber-400/15 px-3 py-1 text-xs font-semibold text-amber-200 transition-colors"
                  : "inline-flex cursor-pointer items-center gap-1.5 rounded-full border border-slate-700/80 bg-slate-900/70 px-3 py-1 text-xs font-medium text-slate-300 transition-colors hover:border-amber-400/40 hover:text-amber-100"
              }
            >
              <Trees className="h-3.5 w-3.5" />
              The Point · 9D Glass Cathedral
            </button>
          </div>

          {active === "colorado-forest" && (
            <a
              href={forestHref}
              target="_blank"
              rel="noreferrer"
              className="inline-flex items-center gap-1.5 rounded-full border border-emerald-400/40 bg-emerald-400/10 px-3 py-1 text-xs font-medium text-emerald-200 transition-colors hover:border-emerald-300 hover:bg-emerald-400/20"
            >
              Open Fullscreen
              <ExternalLink className="h-3.5 w-3.5" />
            </a>
          )}
        </div>
      </div>

      {active === "mandelbrot" ? (
        <PerpetualFractalVisualizer />
      ) : (
        <div className="relative min-h-0 flex-1 bg-[#031317]">
          <iframe
            title="The Point · 9D Glass Cathedral"
            src={forestHref}
            allow="display-capture; microphone; autoplay; fullscreen; encrypted-media; picture-in-picture"
            allowFullScreen
            className="absolute inset-0 block h-full w-full border-0"
          />
        </div>
      )}
    </main>
  );
}
