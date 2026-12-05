import { StrictMode } from "react";
import { createRoot } from "react-dom/client";
import { PasswordVaultApp } from "@/components/vault/password-vault-app.tsx";
import "../src/styles.css";

createRoot(document.getElementById("root")!).render(
  <StrictMode>
    <PasswordVaultApp standalone />
  </StrictMode>,
);
