import { createFileRoute } from "@tanstack/react-router";
import { PasswordVaultApp } from "@/components/vault/password-vault-app.tsx";

export const Route = createFileRoute("/vault")({
  component: VaultRoute,
});

function VaultRoute() {
  return <PasswordVaultApp backHref="/environment?funnel=1" />;
}
