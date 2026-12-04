/**
 * Structured Password Vault payload helpers for hollow-center-v1.
 * Serializes/parses PasswordVaultPayload inside the AES-256-GCM encrypted vault body,
 * and provides a CSPRNG high-entropy password generator.
 */

export type PasswordCategory =
  | "Login"
  | "Recovery Kit"
  | "Finance"
  | "Crypto / Keys"
  | "Note";

export const PASSWORD_CATEGORIES: readonly PasswordCategory[] = [
  "Login",
  "Recovery Kit",
  "Finance",
  "Crypto / Keys",
  "Note",
] as const;

export interface PasswordEntry {
  readonly id: string;
  readonly title: string;
  readonly username: string;
  readonly password: string;
  readonly url: string;
  readonly category: PasswordCategory;
  readonly notes: string;
  readonly updatedAt: string;
}

export interface PasswordVaultPayload {
  readonly kind: "hollow-center-passwords-v1";
  readonly entries: readonly PasswordEntry[];
}

const UPPER = "ABCDEFGHJKLMNPQRSTUVWXYZ";
const LOWER = "abcdefghijkmnopqrstuvwxyz";
const DIGITS = "23456789";
const SYMBOLS = "!@#$%^&*()-_=+[]{}?";
const ALL_CHARS = UPPER + LOWER + DIGITS + SYMBOLS;

function randomIndex(max: number): number {
  const limit = 256 - (256 % max);
  const buf = new Uint8Array(1);
  while (true) {
    globalThis.crypto.getRandomValues(buf);
    if (buf[0]! < limit) return buf[0]! % max;
  }
}

/**
 * Generates an unbiased CSPRNG password guaranteeing at least one uppercase,
 * lowercase, digit, and symbol character.
 */
export function generateStrongPassword(length = 24): string {
  const n = Math.max(12, Math.min(64, length));
  const chars: string[] = [
    UPPER[randomIndex(UPPER.length)]!,
    LOWER[randomIndex(LOWER.length)]!,
    DIGITS[randomIndex(DIGITS.length)]!,
    SYMBOLS[randomIndex(SYMBOLS.length)]!,
  ];
  while (chars.length < n) {
    chars.push(ALL_CHARS[randomIndex(ALL_CHARS.length)]!);
  }
  // Fisher-Yates shuffle using unbiased CSPRNG
  for (let i = chars.length - 1; i > 0; i--) {
    const j = randomIndex(i + 1);
    const tmp = chars[i]!;
    chars[i] = chars[j]!;
    chars[j] = tmp;
  }
  return chars.join("");
}

export function serializePasswordVault(entries: readonly PasswordEntry[]): string {
  const payload: PasswordVaultPayload = {
    kind: "hollow-center-passwords-v1",
    entries,
  };
  return JSON.stringify(payload);
}

export function parsePasswordVault(plaintextUtf8: string): PasswordEntry[] | null {
  try {
    const parsed = JSON.parse(plaintextUtf8) as Partial<PasswordVaultPayload>;
    if (parsed?.kind !== "hollow-center-passwords-v1" || !Array.isArray(parsed.entries)) {
      return null;
    }
    return parsed.entries.map((e) => ({
      id: String(e.id ?? ""),
      title: String(e.title ?? ""),
      username: String(e.username ?? ""),
      password: String(e.password ?? ""),
      url: String(e.url ?? ""),
      category: PASSWORD_CATEGORIES.includes(e.category as PasswordCategory)
        ? (e.category as PasswordCategory)
        : "Login",
      notes: String(e.notes ?? ""),
      updatedAt: String(e.updatedAt ?? new Date().toISOString()),
    }));
  } catch {
    return null;
  }
}

export function createSampleEntries(): PasswordEntry[] {
  const now = new Date().toISOString();
  return [
    {
      id: "sample-recovery-kit",
      title: "Master Recovery Kit (Sample)",
      username: "paul@example.com",
      password: generateStrongPassword(24),
      url: "https://vault.example.com",
      category: "Recovery Kit",
      notes: "Sample entry — edit or delete, then Seal & Lock into a 3-of-4 PQ vault.",
      updatedAt: now,
    },
    {
      id: "sample-hardware-backup",
      title: "Hardware Wallet Backup PIN (Sample)",
      username: "Cold Storage Safe #1",
      password: generateStrongPassword(20),
      url: "",
      category: "Crypto / Keys",
      notes: "Requires 3 of 4 overlapping Charts to unseal.",
      updatedAt: now,
    },
  ];
}
