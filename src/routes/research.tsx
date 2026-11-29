import { createFileRoute } from "@tanstack/react-router";
import { ResearchTrackPage } from "../components/math/research-track-page.tsx";

export const Route = createFileRoute("/research")({
  head: () => ({
    meta: [
      { title: "Interfractal · Theory, receipts & real 3D" },
      {
        name: "description",
        content:
          "Explore five reported analytical limits, the checkpoint evidence they require, and an interactive comparison of symmetric rings with azimuthal modes from 1 to 128.",
      },
    ],
  }),
  component: ResearchTrackPage,
});
