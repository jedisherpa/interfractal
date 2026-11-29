import { createFileRoute } from "@tanstack/react-router";
import { MathApp } from "../components/math/math-app.tsx";

export const Route = createFileRoute("/math")({
  head: () => ({
    meta: [
      { title: "Interfractal · Mathematical instrument" },
      {
        name: "description",
        content:
          "Explore five-dimensional shell geometry, constrained selection, and near-axis flow diagnostics in coordinated 3D views.",
      },
    ],
  }),
  component: MathApp,
});
