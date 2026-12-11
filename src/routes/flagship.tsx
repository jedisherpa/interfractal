import { createFileRoute, Link } from "@tanstack/react-router";
import { ArrowLeft, Download, Sparkles } from "lucide-react";
import { FlagshipInteractivePlayer } from "../components/math/flagship/flagship-interactive-player.tsx";

export const Route = createFileRoute("/flagship")({
  component: FlagshipCinemaPage,
});

function FlagshipCinemaPage() {
  return (
    <main className="min-h-screen bg-[#040710] px-4 pt-24 pb-10 text-slate-100 sm:px-6 lg:px-10">
      <div className="mx-auto max-w-6xl space-y-5">
        <header className="flex flex-wrap items-center justify-between gap-3">
          <div className="space-y-1">
            <div className="flex items-center gap-2 font-mono text-[11px] uppercase tracking-[0.16em] text-amber-300">
              <Sparkles size={12} />
              Interactive Animated Presentation · 13:17
            </div>
            <h1 className="text-2xl font-semibold tracking-tight text-slate-50 sm:text-3xl">
              The Hollow Center Theory
            </h1>
            <p className="text-sm text-slate-400">
              Zero formulas — every entity, real-world analogy, and action animated live in sync with the narration.
            </p>
          </div>
          <div className="flex items-center gap-2">
            <Link
              to="/research"
              className="inline-flex items-center gap-1.5 rounded-full border border-slate-700 bg-slate-900/80 px-3.5 py-1.5 font-mono text-xs text-slate-200 transition hover:border-cyan-400/60 hover:text-cyan-200"
            >
              <ArrowLeft size={13} />
              Research Library
            </Link>
            <a
              href="/compass-views/the-hollow-center-theory.mp4"
              download
              className="inline-flex items-center gap-1.5 rounded-full border border-amber-300/40 bg-amber-300/10 px-3.5 py-1.5 font-mono text-xs text-amber-200 transition hover:bg-amber-300/20"
            >
              <Download size={13} />
              Download HD MP4
            </a>
          </div>
        </header>

        <FlagshipInteractivePlayer />
      </div>
    </main>
  );
}
