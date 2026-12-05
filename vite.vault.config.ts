import { resolve } from "node:path";
import tailwindcss from "@tailwindcss/vite";
import viteReact from "@vitejs/plugin-react";
import { defineConfig } from "vite";

/**
 * Dedicated standalone static SPA build for Hollow Center Password Vault.
 * Outputs to `dist-vault/` for Capacitor (iOS / Android) and Tauri v2 (Mac / Windows / Linux)
 * without touching the main TanStack Start + Nitro Vercel build (`vite.config.ts`).
 */
export default defineConfig({
  root: resolve(__dirname, "vault-app"),
  base: "./",
  resolve: {
    alias: {
      "@": resolve(__dirname, "src"),
    },
  },
  plugins: [tailwindcss(), viteReact()],
  build: {
    outDir: resolve(__dirname, "dist-vault"),
    emptyOutDir: true,
    sourcemap: false,
  },
});
