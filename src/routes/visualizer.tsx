import { createFileRoute } from "@tanstack/react-router";
import { PerpetualFractalVisualizer } from "../components/visualizer/perpetual-fractal-visualizer.tsx";

export const Route = createFileRoute("/visualizer")({
  component: VisualizerPage,
});

function VisualizerPage() {
  return (
    <main className="min-h-[calc(100dvh-3.25rem)] bg-[#03050c] text-slate-100">
      <PerpetualFractalVisualizer />
    </main>
  );
}
