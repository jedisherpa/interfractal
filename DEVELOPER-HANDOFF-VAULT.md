# Developer Handoff: Hollow Center Encryption Vault & Memory Vault Integration

**Repository:** `jedisherpa/interfractal` (`main` @ `aa1a1ca`+)  
**Protocol Version:** `hollow-center-v1` (Vault) · `hollow-center-keyfile-v1` (Encrypted Keyfile) · `hollow-center-passwords-v1` (Password Payload)  
**Runtime Requirements:** Node.js `22.x` LTS, npm `10+`, Rust `1.85+` (for Tauri v2 desktop builds), Xcode / Android Studio (for Capacitor mobile builds)

---

## 1. Executive Summary

This handoff packages a working, tested **3-of-4 Threshold Encryption Vault** ("Hollow Center") with:
- **Zero-server, client-side architecture:** Runs identically in modern browsers, Node 22+ CLI, Capacitor (iOS/Android), and Tauri v2 (macOS/Windows/Linux).
- **Hybrid Post-Quantum Key Establishment:** `ML-KEM-768` (NIST FIPS 203) + `X25519` combined via `HKDF-SHA256` to wrap each Shamir share.
- **Pinned Hybrid Post-Quantum Audit Signatures:** `ML-DSA-65` (NIST FIPS 204) + `Ed25519` on every seal and epoch rotation, pinned to registered recipient public keys and **automatically verified before decryption** inside `unsealVault`.
- **No Persistent Single Master Key:** Random 256-bit `AES-256-GCM` DEK split across 4 independent recovery keys via exact $\mathrm{GF}(2^8)$ Shamir Secret Sharing (any 3 unlock; 1 or 2 reveal zero information).
- **Zero-Dealer Proactive Share Rotation:** Rotates all 4 wrapped vault shares to a new epoch (`Z(0) = 0`) without reconstructing the DEK or re-encrypting the payload, blocking mixed-epoch replay attacks.

> **Security Boundary (`DEC-GATE-01`):** Standardized primitives alone do not prove whole-system quantum resistance or bug-free implementation. Treat this codebase as an **engineering prototype ready for integration, mobile/desktop testing, and external cryptographic review**—not yet independently audited for high-value production custody.

---

## 2. Repository File Map

### Core Cryptographic Engine (Isomorphic Browser + Node 22)
| File | Responsibility |
| :--- | :--- |
| `src/lib/vault/gf256-shamir.ts` | Exact $\mathrm{GF}(2^8)$ arithmetic (`0x11b`), `splitSecret`, `combineShares`, `refreshShares`, `generateZeroConstantDeltas`. |
| `src/lib/vault/hollow-center-vault.ts` | Complete `hollow-center-v1` engine: `generateChartKeypair`, `sealVault`, `unsealVault`, `verifyAuditChain`, `encryptChartKeypair` / `decryptChartKeypair` (`PBKDF2-SHA512` 600k + `AES-256-GCM`), and 3-step zero-dealer refresh (`createLocalRefreshDeltas`, `applyLocalRefreshDeltas`, `finalizeDistributedRefresh`). |
| `src/lib/vault/password-vault.ts` | Structured `PasswordEntry` schema, `serializePasswordVault` / `parsePasswordVault`, and unbiased CSPRNG `generateStrongPassword`. |
| `src/lib/vault/vault-storage.ts` | Encrypted-only local persistence (`localStorage` envelope + `autoLockMs` prefs). **Never persists plaintext entries or secret keys.** |
| `src/lib/vault/recovery-sheet.ts` | Generates printable 4-Card Custody & Fingerprint Reference Sheet HTML. |
| `src/lib/vault/hollow-center-vault.test.ts` | Core quorum, defect detection (`δg ≠ 1`), epoch refresh, and audit chain tests. |
| `src/lib/vault/hollow-center-adversarial.test.ts` | Exhaustive $\mathrm{GF}(2^8)$ field axioms, RFC 7748 (`X25519`) & RFC 8032 (`Ed25519`) vectors, 100% single-bit tamper suite across every vault field, `ML-DSA-65` tamper + rogue-signer substitution tests, `0 B`/`1 B`/`256 KB` binary fuzzing, encrypted keyfile tests, and zero-dealer refresh tests. |

### UI, CLI & Native Packaging
| File / Directory | Responsibility |
| :--- | :--- |
| `src/components/vault/password-vault-app.tsx` | Shared, calm single-column React 19 UI (inline edit, search/filter, 30s clipboard auto-clear, idle auto-lock, encrypted persistence + reload recovery, collapsed Security Details drawer). |
| `src/routes/vault.tsx` | Thin TanStack Start route rendering `<PasswordVaultApp backHref="/environment?funnel=1" />`. |
| `scripts/hollow-vault-cli.mjs` | Offline Node 22 CLI (`demo`, `keygen`, `seal`, `unseal`, `refresh`, `verify`, `--passphrase`). |
| `vite.vault.config.ts` + `vault-app/` | Dedicated standalone static SPA build outputting `dist-vault/` (zero conflict with main Vercel SSR `vite.config.ts`). |
| `capacitor.config.ts` | Capacitor `8.6.3` LTS config (`appId: ai.interfractal.vault`, `webDir: dist-vault`). |
| `src-tauri/` | Complete Tauri v2 Rust desktop shell (`Cargo.toml`, `tauri.conf.json`, `capabilities/default.json`, `icons/icon.png` + `icon.ico`) pointing to `../dist-vault`. |
| `VAULT-PACKAGING.md` | Quick-reference packaging commands for iOS, Android, macOS, Windows, and Linux. |

---

## 3. Cryptographic Specification Summary

### 3.1 Key Material per Recovery Key ("Chart" $i \in \{1..4\}$)
- `x25519`: 32B public / 32B secret (classical ECDH)
- `ml_kem768`: 1184B public / 2400B secret (NIST FIPS 203 PQ KEM)
- `ed25519`: 32B public / 32B secret (classical signature)
- `ml_dsa65`: 1952B public / 4032B secret (NIST FIPS 204 PQ signature)
- `fingerprint`: First 16 hex chars of `SHA-256(x25519_pk || mlkem768_pk || ed25519_pk || mldsa65_pk)`

### 3.2 Payload & Share Protection
1. `payloadAadHash = SHA-256(version | vaultId | k | n | sorted(chartId:fp:ed25519_pk:mldsa65_pk))`
2. `epochAadHash = SHA-256(payloadAadHash | "epoch=" + epoch)`
3. Payload encrypted via `AES-256-GCM(DEK, nonce_12B, AAD = payloadAadHash)`.
4. `DEK` (32B) split via degree-`k-1` Shamir over $\mathrm{GF}(2^8)$ → shares $(i, y_i)$.
5. Each share wrapped with `HKDF-SHA256(x25519_ss || mlkem768_ss, salt = version|epochAadHash, info = chart-wrap|i|epoch|fp)` → `AES-256-GCM(y_i || salt_16B)`.
6. Pre-reconstruction defect check: `shareCommitment = SHA-256(epochAadHash | epoch | chartId | y_i | salt_16B)`.

### 3.3 Unlock Verification Order (`unsealVault`)
1. Quorum check (`>= thresholdK`, rejecting `< 3`).
2. Recompute and verify `payloadAadHash` (pins policy + all 4 registered signer public keys).
3. Recompute and verify `epochAadHash`.
4. If `auditChain.length > 0`, automatically verify every pairwise hash link `H_{t-1} -> H_t`, signer pinning against `vault.charts`, and **both** `Ed25519` and `ML-DSA-65` signatures.
5. Unwrap each participating share, enforce `slot.epoch === vault.policy.epoch`, verify `shareCommitment`.
6. Lagrange-interpolate `DEK`, verify `AES-256-GCM` tag, return plaintext, and best-effort `.fill(0)` clear `DEK` and shares in `finally`.

---

## 4. Quick-Start: Build & Test Everything

```bash
# 1. Install dependencies (Node 22 LTS)
npm install

# 2. Run all 9 cryptographic & adversarial unit tests
node --test src/lib/vault/*.test.ts

# 3. Run the live end-to-end CLI security demo
npm run vault -- demo

# 4. Typecheck + build the standalone Vault SPA (dist-vault/)
npm run typecheck
npm run vault:build

# 5. Build the main web app (Vercel / TanStack Start SSR)
npm run build
```

### Packaging Path A — iOS & Android (Capacitor 8.6.3)
```bash
npm install -D @capacitor/ios@8.6.3 @capacitor/android@8.6.3
npm run vault:build
npx cap add ios
npx cap add android
npm run mobile:ios      # Opens Xcode (macOS required)
npm run mobile:android  # Opens Android Studio
```

### Packaging Path B — macOS, Windows & Linux (Tauri v2)
```bash
npm run desktop:dev     # Live desktop window bound to 127.0.0.1:5174
npm run desktop:build   # Native .dmg / .msi / .AppImage / .deb installer
```
*(Linux desktop builds require `libwebkit2gtk-4.1-dev` and `libgtk-3-dev`.)*

---

## 5. Integrating Into a Memory Vault (e.g., `mnemonic-pincushion`)

To protect personal memories, journals, embeddings, or media in a separate app without adding daily friction, adopt a **Two-Layer Architecture** by copying `src/lib/vault/gf256-shamir.ts` and `src/lib/vault/hollow-center-vault.ts` (zero framework dependencies; only `@noble/post-quantum` + `@noble/curves` + Web Crypto):

```text
┌─────────────────────────────────────────────────────────────────────────┐
│  LAYER 1 · FAST DAILY MEMORY LAYER (Instant Local Read / Write / Search)│
│  - Memory Vault Master Key (MVMK, 32B) unlocked in device session RAM   │
│  - Each memory pin / cluster encrypted locally with AES-256-GCM(MVMK)   │
│  - Search & semantic/vector recall run locally in RAM after unlock      │
│  - Sync server / cloud bucket stores ONLY opaque encrypted blobs        │
└───────────────────────────────────┬─────────────────────────────────────┘
                                    │ MVMK sealed inside hollow-center-v1
┌───────────────────────────────────▼─────────────────────────────────────┐
│  LAYER 2 · HOLLOW CENTER 3-OF-4 PQ RECOVERY ENVELOPE (Long-Term Custody)│
│  - sealVault(MVMK, 4 recovery keys) -> recovery.vault.json              │
│  - Keys live in 4 separate places (device keychain, USB, partner, safe) │
│  - Zero-Dealer Refresh rotates recovery shares without re-encrypting    │
│    gigabytes of memories                                                │
└─────────────────────────────────────────────────────────────────────────┘
```

### Recommended Memory-Pin Schema
- Encrypt each pin with a per-pin random 12B nonce and `AAD = memoryVaultId | pinId | schemaVersion`.
- Append a signed hash commitment for batch syncs if tamper-evident history of memory additions/edits is desired.
- **Never** send decrypted memory text or embeddings to a remote vector database unless explicitly opted in by the user.

---

## 6. Production Hardening Checklist (Before Public Release)

| Priority | Task | Why It Matters |
| :--- | :--- | :--- |
| **P0** | **Native File Export/Import on Mobile** (`@capacitor/filesystem` + `@capacitor/share`) | iOS `WKWebView` blocks `<a download>` Blob links; swap `downloadBlob()` in `password-vault-app.tsx` when `Capacitor.isNativePlatform()`. |
| **P0** | **Hardware-Backed Local Key Custody** | Store the local device's Chart key (or daily MVMK) in iOS Keychain / Secure Enclave, Android Keystore, or OS Keychain behind Face ID / Biometrics instead of session RAM. |
| **P1** | **Multi-Device Zero-Dealer Refresh Transport** | `createLocalRefreshDeltas` / `applyLocalRefreshDeltas` are already split cleanly; wire them over QR codes, AirDrop, or an untrusted relay so 4 separate devices never share a machine. |
| **P1** | **CLI Passphrase Input Hygiene** | Support interactive masked TTY prompt or `--passphrase-file` / env var in `hollow-vault-cli.mjs` so passphrases never appear in shell history (`--passphrase` CLI arg). |
| **P1** | **IndexedDB Persistence** | Upgrade `vault-storage.ts` from `localStorage` (~5 MB cap) to IndexedDB for large memory/attachment vaults. |
| **P1** | **App Store Export Compliance** | Set `ITSAppUsesNonExemptEncryption = YES` in `ios/App/App/Info.plist` and complete Apple's standard encryption self-classification. |
| **P0** | **External Cryptographic Audit** | Engage an independent cryptographer to review `hollow-center-vault.ts`, `gf256-shamir.ts`, key lifecycle, and mobile/desktop storage before marketing for high-value production custody. |
