import { createFileRoute } from "@tanstack/react-router";
import { Sparkles } from "lucide-react";
import { AllFilmsTheater } from "../components/theater/all-films-theater.tsx";

export const Route = createFileRoute("/theater")({
  component: TheaterPage,
});

function TheaterPage() {
  return (
    <main className="min-h-screen bg-[#040710] px-4 pt-20 pb-14 text-slate-100 sm:px-6 lg:px-10">
      <div className="mx-auto max-w-6xl space-y-6">
        <header className="space-y-1.5">
          <div className="flex items-center gap-2 font-mono text-[11px] uppercase tracking-[0.16em] text-amber-300">
            <Sparkles size={12} />
            Interfractal Screening Room · 14 Films · Unified Calm Storyteller Voice
          </div>
          <h1 className="text-2xl font-semibold tracking-tight text-slate-50 sm:text-3xl">
            The Hollow Center Theater
          </h1>
          <p className="max-w-3xl text-sm text-slate-400">
            Watch the complete 14-film series in one place — from the live interactive Flagship
            presentation and Cosmology Trilogy to the vacuum explainers, vault unveiling, and Dragon
            11:11 meditation.
          </p>
        </header>

        <AllFilmsTheater />
      </div>
    </main>
  );
}
