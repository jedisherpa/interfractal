import { useEffect, useState } from "react";
import { createFileRoute } from "@tanstack/react-router";
import { ExternalLink, Sparkles, Trees } from "lucide-react";
import { PerpetualFractalVisualizer } from "../components/visualizer/perpetual-fractal-visualizer.tsx";

type VisualizerId = "mandelbrot" | "colorado-forest";

export const Route = createFileRoute("/visualizer")({
  component: VisualizerPage,
});

function VisualizerPage() {
  const [active, setActive] = useState<VisualizerId>("mandelbrot");

  useEffect(() => {
    if (typeof window === "undefined") return;
    const params = new URLSearchParams(window.location.search);
    const v = params.get("v");
    if (v === "forest" || v === "colorado-forest") {
      setActive("colorado-forest");
    }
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
    }
  };

  return (
    <main className="flex min-h-[calc(100dvh-3.25rem)] flex-col bg-[#03050c] text-slate-100">
      <div className="border-b border-slate-800/80 bg-[#060a14]/95 px-3 py-2 sm:px-6">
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
              Colorado Glass Forest (3D · NS Hopf · Music Sync)
            </button>
          </div>

          {active === "colorado-forest" && (
            <a
              href="/visualizers/colorado-forest/index.html"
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
        <div className="relative flex-1 bg-[#031317]">
          <iframe
            title="Colorado Glass Forest — 3D Sacred Geometry Sanctuary"
            src="/visualizers/colorado-forest/index.html"
            allow="display-capture; microphone; autoplay; fullscreen"
            allowFullScreen
            className="h-[calc(100dvh-6.25rem)] w-full border-0"
          />
        </div>
      )}
    </main>
  );
}
