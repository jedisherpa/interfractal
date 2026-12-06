import { createFileRoute } from "@tanstack/react-router";
import { PincushionDesk } from "@/components/pincushion/pincushion-desk.tsx";

export const Route = createFileRoute("/pincushion")({
  component: PincushionRoute,
});

function PincushionRoute() {
  return <PincushionDesk backHref="/vault" />;
}
