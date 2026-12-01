import { createFileRoute } from "@tanstack/react-router";
import { DragonView } from "../components/math/dragon-view.tsx";

export const Route = createFileRoute("/dragon")({
  head: () => ({
    meta: [
      { title: "Interfractal · Dragon in the shell" },
      {
        name: "description",
        content:
          "Earth within, dragon between. Explore a parametric dragon in a three-dimensional slice of Interfractal’s five-dimensional shell.",
      },
    ],
  }),
  component: DragonView,
});
