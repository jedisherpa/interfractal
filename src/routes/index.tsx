import { createFileRoute } from "@tanstack/react-router";
import { InterfractalGateway } from "@/components/home/interfractal-gateway";

export const Route = createFileRoute("/")({
  head: () => ({
    meta: [
      { title: "Interfractal · Nothing single can hold the whole" },
      {
        name: "description",
        content:
          "Interfractal shows — in geometry, fluid physics, and post-quantum cryptography — why durable systems keep an empty, uncapturable center where partial views hold each other in balance.",
      },
    ],
  }),
  component: InterfractalGateway,
});
