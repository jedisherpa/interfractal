import { VAULT_VERSION, type HollowCenterVault } from "./hollow-center-vault.ts";

/**
 * Encrypted-Only On-Device Persistence for Hollow Center Vault.
 *
 * SECURITY INVARIANT:
 *   Only the encrypted `HollowCenterVault` envelope (AES-256-GCM ciphertext +
 *   hybrid PQ wrapped shares + signed audit chain) and non-secret UI preferences
 *   (autoLockMs) are ever persisted. Plaintext PasswordEntry[] and raw ChartKeypair
 *   secrets are NEVER written to storage.
 */

const VAULT_STORAGE_KEY = "hollow-center-vault:encrypted-envelope:v1";
const PREFS_STORAGE_KEY = "hollow-center-vault:prefs:v1";

export type AutoLockOptionMs = 60_000 | 180_000 | 300_000 | 0;

export interface VaultLocalPrefs {
  readonly autoLockMs: AutoLockOptionMs;
}

const DEFAULT_PREFS: VaultLocalPrefs = {
  autoLockMs: 180_000, // 3 minutes default
};

function hasStorage(): boolean {
  return typeof window !== "undefined" && typeof window.localStorage !== "undefined";
}

export function saveEncryptedVaultLocally(vault: HollowCenterVault): void {
  if (!hasStorage()) return;
  if (vault.version !== VAULT_VERSION) {
    throw new Error("Refusing to persist unrecognized vault format.");
  }
  window.localStorage.setItem(VAULT_STORAGE_KEY, JSON.stringify(vault));
}

export function loadEncryptedVaultLocally(): HollowCenterVault | null {
  if (!hasStorage()) return null;
  try {
    const raw = window.localStorage.getItem(VAULT_STORAGE_KEY);
    if (!raw) return null;
    const parsed = JSON.parse(raw) as Partial<HollowCenterVault>;
    if (
      parsed?.version !== VAULT_VERSION ||
      !parsed.vaultId ||
      !parsed.payload?.ciphertext ||
      !Array.isArray(parsed.charts)
    ) {
      return null;
    }
    return parsed as HollowCenterVault;
  } catch {
    return null;
  }
}

export function clearEncryptedVaultLocally(): void {
  if (!hasStorage()) return;
  window.localStorage.removeItem(VAULT_STORAGE_KEY);
}

export function loadVaultPrefs(): VaultLocalPrefs {
  if (!hasStorage()) return DEFAULT_PREFS;
  try {
    const raw = window.localStorage.getItem(PREFS_STORAGE_KEY);
    if (!raw) return DEFAULT_PREFS;
    const parsed = JSON.parse(raw) as Partial<VaultLocalPrefs>;
    const valid: AutoLockOptionMs[] = [60_000, 180_000, 300_000, 0];
    const autoLockMs = valid.includes(parsed.autoLockMs as AutoLockOptionMs)
      ? (parsed.autoLockMs as AutoLockOptionMs)
      : DEFAULT_PREFS.autoLockMs;
    return { autoLockMs };
  } catch {
    return DEFAULT_PREFS;
  }
}

export function saveVaultPrefs(prefs: VaultLocalPrefs): void {
  if (!hasStorage()) return;
  window.localStorage.setItem(PREFS_STORAGE_KEY, JSON.stringify(prefs));
}
