# Hollow Center Vault — Mobile (Capacitor) & Desktop (Tauri v2) Packaging Guide

Both native packaging targets share the exact same standalone static SPA (`dist-vault/`) built from [`src/components/vault/password-vault-app.tsx`](src/components/vault/password-vault-app.tsx) via [`vite.vault.config.ts`](vite.vault.config.ts)—keeping the main Vercel SSR build (`npm run build`) completely independent.

---

## 1. Build the Standalone Vault Bundle
```bash
npm run vault:build
```
Outputs a self-contained static bundle in `dist-vault/` (zero server required).

---

## 2. Mobile App — iOS & Android (Capacitor)
Config: [`capacitor.config.ts`](capacitor.config.ts) (`appId: ai.interfractal.vault`, `webDir: dist-vault`).

### First-Time Platform Setup (on Mac for iOS, any OS for Android)
```bash
npm install -D @capacitor/ios @capacitor/android
npm run vault:build
npx cap add ios
npx cap add android
```

### Sync & Launch in Xcode / Android Studio
```bash
npm run mobile:ios      # builds dist-vault, syncs iOS, opens Xcode
npm run mobile:android  # builds dist-vault, syncs Android, opens Android Studio
```

### App Store Export Compliance Note
Because the vault bundles non-OS cryptography (`@noble/post-quantum` ML-KEM-768 / ML-DSA-65 + `@noble/curves` X25519 / Ed25519), set `ITSAppUsesNonExemptEncryption = YES` in `ios/App/App/Info.plist` and complete App Store Connect's standard encryption self-classification before App Store submission.

---

## 3. Desktop App — macOS, Windows & Linux (Tauri v2)
Config: [`src-tauri/tauri.conf.json`](src-tauri/tauri.conf.json) (`productName: Hollow Center Vault`, `frontendDist: ../dist-vault`).

### Run Live Desktop Dev Window
```bash
npm run desktop:dev
```

### Build Native Installer (`.dmg` / `.msi` / `.AppImage` / `.deb`)
```bash
npm run desktop:build
```
*(Linux builds require `libwebkit2gtk-4.1-dev` and `libgtk-3-dev`; macOS requires Xcode Command Line Tools; Windows requires WebView2 + MSVC Build Tools.)*
