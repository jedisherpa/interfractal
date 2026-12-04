import { ed25519, x25519 } from "@noble/curves/ed25519.js";
import { ml_kem768 } from "@noble/post-quantum/ml-kem.js";
import {
  combineShares,
  refreshShares,
  splitSecret,
  type ShamirShare,
} from "./gf256-shamir.ts";

/**
 * Hollow Center Post-Quantum Vault (hollow-center-v1)
 *
 * Uses audited primitives exclusively:
 *   - Hybrid Post-Quantum KEM: X25519 + NIST FIPS 203 ML-KEM-768
 *   - Authenticated Encryption: Web Crypto AES-256-GCM
 *   - Key Derivation & Hashing: Web Crypto HKDF-SHA256 & SHA-256
 *   - Signatures: Ed25519
 *   - Threshold Splitting & Proactive Refresh: Exact Shamir over GF(2^8)
 *
 * Works identically in modern browsers and Node 22+ CLI.
 */

export const VAULT_VERSION = "hollow-center-v1" as const;

export interface ChartPublicKey {
  readonly chartId: number;
  readonly label: string;
  readonly fingerprint: string;
  readonly x25519PublicKey: string; // base64 (32B)
  readonly mlkem768PublicKey: string; // base64 (1184B)
  readonly ed25519PublicKey: string; // base64 (32B)
}

export interface ChartKeypair {
  readonly public: ChartPublicKey;
  readonly x25519SecretKey: string; // base64 (32B)
  readonly mlkem768SecretKey: string; // base64 (2400B)
  readonly ed25519SecretKey: string; // base64 (32B)
}

export interface VaultPolicy {
  readonly thresholdK: number;
  readonly totalN: number;
  readonly epoch: number;
}

export interface WrappedChartSlot {
  readonly chartId: number;
  readonly label: string;
  readonly recipientFp: string;
  readonly epoch: number;
  readonly x25519EphemeralPk: string; // base64 (32B)
  readonly mlkem768Ct: string; // base64 (1088B)
  readonly wrapNonce: string; // base64 (12B)
  readonly wrappedShare: string; // base64 (AES-256-GCM of 32B share || 16B salt + 16B tag)
  readonly shareCommitment: string; // hex SHA-256(aadHash || epoch || chartId || share || salt)
}

export interface AuditChainSignature {
  readonly chartId: number;
  readonly ed25519PublicKey: string;
  readonly signature: string; // base64 (64B)
}

export interface AuditChainEntry {
  readonly index: number;
  readonly timestamp: string;
  readonly event: "VAULT_SEALED" | "EPOCH_REFRESH";
  readonly epoch: number;
  readonly prevHash: string; // hex ("00...00" for genesis)
  readonly eventHash: string; // hex SHA-256(canonical event body)
  readonly entryHash: string; // hex SHA-256(prevHash || epoch || eventHash)
  readonly signatures: readonly AuditChainSignature[];
}

export interface HollowCenterVault {
  readonly version: typeof VAULT_VERSION;
  readonly vaultId: string;
  readonly createdAt: string;
  readonly policy: VaultPolicy;
  /** Immutable AAD hash bound to payload AES-GCM (vaultId + thresholdK + totalN + version). */
  readonly payloadAadHash: string;
  /** Epoch-specific AAD hash bound to current wrapped shares & commitments. */
  readonly epochAadHash: string;
  readonly payload: {
    readonly cipher: "AES-256-GCM";
    readonly nonce: string; // base64 (12B)
    readonly ciphertext: string; // base64 (ct || 16B tag)
  };
  readonly charts: readonly WrappedChartSlot[];
  readonly auditChain: readonly AuditChainEntry[];
}

export interface UnsealResult {
  readonly plaintext: Uint8Array;
  readonly plaintextUtf8: string;
  readonly participatingChartIds: readonly number[];
  readonly elapsedMs: number;
}

export interface AuditVerificationResult {
  readonly valid: boolean;
  readonly checkedTransitions: number;
  readonly error?: string;
}

// ---------- Byte / Base64 / Hex Helpers (Isomorphic Browser + Node) ----------

const te = new TextEncoder();
const td = new TextDecoder();

export function toBase64(bytes: Uint8Array): string {
  if (typeof Buffer !== "undefined") {
    return Buffer.from(bytes).toString("base64");
  }
  let bin = "";
  for (let i = 0; i < bytes.length; i++) bin += String.fromCharCode(bytes[i]!);
  return btoa(bin);
}

export function fromBase64(b64: string): Uint8Array {
  if (typeof Buffer !== "undefined") {
    return new Uint8Array(Buffer.from(b64, "base64"));
  }
  const bin = atob(b64);
  const out = new Uint8Array(bin.length);
  for (let i = 0; i < bin.length; i++) out[i] = bin.charCodeAt(i);
  return out;
}

export function toHex(bytes: Uint8Array): string {
  let s = "";
  for (let i = 0; i < bytes.length; i++) {
    s += bytes[i]!.toString(16).padStart(2, "0");
  }
  return s;
}

function concatBytes(...parts: Uint8Array[]): Uint8Array {
  const total = parts.reduce((acc, p) => acc + p.length, 0);
  const out = new Uint8Array(total);
  let off = 0;
  for (const p of parts) {
    out.set(p, off);
    off += p.length;
  }
  return out;
}

function asBufferSource(bytes: Uint8Array): Uint8Array<ArrayBuffer> {
  const copy = new Uint8Array(new ArrayBuffer(bytes.byteLength));
  copy.set(bytes);
  return copy;
}

async function sha256(data: Uint8Array): Promise<Uint8Array> {
  const digest = await globalThis.crypto.subtle.digest("SHA-256", asBufferSource(data));
  return new Uint8Array(digest);
}

async function sha256Hex(data: Uint8Array | string): Promise<string> {
  const bytes = typeof data === "string" ? te.encode(data) : data;
  return toHex(await sha256(bytes));
}

async function hkdfAesKey(ikm: Uint8Array, salt: Uint8Array, info: Uint8Array): Promise<CryptoKey> {
  const baseKey = await globalThis.crypto.subtle.importKey(
    "raw",
    asBufferSource(ikm),
    "HKDF",
    false,
    ["deriveKey"],
  );
  return globalThis.crypto.subtle.deriveKey(
    {
      name: "HKDF",
      hash: "SHA-256",
      salt: asBufferSource(salt),
      info: asBufferSource(info),
    },
    baseKey,
    { name: "AES-GCM", length: 256 },
    false,
    ["encrypt", "decrypt"],
  );
}

async function aesGcmEncrypt(
  keyOrRaw: CryptoKey | Uint8Array,
  nonce: Uint8Array,
  plaintext: Uint8Array,
  aad: Uint8Array,
): Promise<Uint8Array> {
  const key =
    keyOrRaw instanceof Uint8Array
      ? await globalThis.crypto.subtle.importKey(
          "raw",
          asBufferSource(keyOrRaw),
          { name: "AES-GCM" },
          false,
          ["encrypt"],
        )
      : keyOrRaw;
  const ct = await globalThis.crypto.subtle.encrypt(
    { name: "AES-GCM", iv: asBufferSource(nonce), additionalData: asBufferSource(aad) },
    key,
    asBufferSource(plaintext),
  );
  return new Uint8Array(ct);
}

async function aesGcmDecrypt(
  keyOrRaw: CryptoKey | Uint8Array,
  nonce: Uint8Array,
  ciphertext: Uint8Array,
  aad: Uint8Array,
): Promise<Uint8Array> {
  const key =
    keyOrRaw instanceof Uint8Array
      ? await globalThis.crypto.subtle.importKey(
          "raw",
          asBufferSource(keyOrRaw),
          { name: "AES-GCM" },
          false,
          ["decrypt"],
        )
      : keyOrRaw;
  const pt = await globalThis.crypto.subtle.decrypt(
    { name: "AES-GCM", iv: asBufferSource(nonce), additionalData: asBufferSource(aad) },
    key,
    asBufferSource(ciphertext),
  );
  return new Uint8Array(pt);
}

function randomBytes(n: number): Uint8Array {
  const b = new Uint8Array(n);
  globalThis.crypto.getRandomValues(b);
  return b;
}

function makeUuid(): string {
  if (typeof globalThis.crypto.randomUUID === "function") {
    return globalThis.crypto.randomUUID();
  }
  return toHex(randomBytes(16));
}

// ---------- Key Generation (Hybrid X25519 + ML-KEM-768 + Ed25519) ----------

export async function generateChartKeypair(
  chartId: number,
  label: string,
): Promise<ChartKeypair> {
  const xKeys = x25519.keygen();
  const pqKeys = ml_kem768.keygen();
  const edKeys = ed25519.keygen();

  const fp = await sha256Hex(
    concatBytes(xKeys.publicKey, pqKeys.publicKey, edKeys.publicKey),
  );

  return {
    public: {
      chartId,
      label,
      fingerprint: fp.slice(0, 16),
      x25519PublicKey: toBase64(xKeys.publicKey),
      mlkem768PublicKey: toBase64(pqKeys.publicKey),
      ed25519PublicKey: toBase64(edKeys.publicKey),
    },
    x25519SecretKey: toBase64(xKeys.secretKey),
    mlkem768SecretKey: toBase64(pqKeys.secretKey),
    ed25519SecretKey: toBase64(edKeys.secretKey),
  };
}

// ---------- Hybrid PQ Share Wrapping & Unwrapping ----------

async function computeShareCommitment(
  epochAadHash: string,
  epoch: number,
  chartId: number,
  shareBytes: Uint8Array,
  salt: Uint8Array,
): Promise<string> {
  return sha256Hex(
    concatBytes(
      te.encode(`${epochAadHash}|${epoch}|${chartId}|`),
      shareBytes,
      salt,
    ),
  );
}

async function wrapShareForChart(
  chart: ChartPublicKey,
  shareBytes: Uint8Array,
  epochAadHash: string,
  epoch: number,
): Promise<WrappedChartSlot> {
  // 1. Ephemeral X25519 ECDH
  const eph = x25519.keygen();
  const recX25519Pk = fromBase64(chart.x25519PublicKey);
  const ssX25519 = x25519.getSharedSecret(eph.secretKey, recX25519Pk);

  // 2. Post-Quantum ML-KEM-768 Encapsulation
  const recPqPk = fromBase64(chart.mlkem768PublicKey);
  const { cipherText: pqCt, sharedSecret: ssPq } = ml_kem768.encapsulate(recPqPk);

  // 3. Combine hybrid shared secrets via HKDF-SHA256 bound to epochAadHash & chartId
  const ikm = concatBytes(ssX25519, ssPq);
  const hkdfSalt = te.encode(`${VAULT_VERSION}|${epochAadHash}`);
  const info = te.encode(`chart-wrap|${chart.chartId}|epoch-${epoch}|${chart.fingerprint}`);
  const wrapKey = await hkdfAesKey(ikm, hkdfSalt, info);

  const shareSalt = randomBytes(16);
  const commitment = await computeShareCommitment(
    epochAadHash,
    epoch,
    chart.chartId,
    shareBytes,
    shareSalt,
  );
  const wrapNonce = randomBytes(12);
  const wrapAad = te.encode(`${epochAadHash}|chart-${chart.chartId}|epoch-${epoch}`);
  const wrappedShare = await aesGcmEncrypt(
    wrapKey,
    wrapNonce,
    concatBytes(shareBytes, shareSalt),
    wrapAad,
  );

  // Zeroize ephemeral secrets
  eph.secretKey.fill(0);
  ssX25519.fill(0);
  ssPq.fill(0);
  ikm.fill(0);
  shareSalt.fill(0);

  return {
    chartId: chart.chartId,
    label: chart.label,
    recipientFp: chart.fingerprint,
    epoch,
    x25519EphemeralPk: toBase64(eph.publicKey),
    mlkem768Ct: toBase64(pqCt),
    wrapNonce: toBase64(wrapNonce),
    wrappedShare: toBase64(wrappedShare),
    shareCommitment: commitment,
  };
}

async function unwrapShareForChart(
  slot: WrappedChartSlot,
  keypair: ChartKeypair,
  epochAadHash: string,
  expectedEpoch: number,
  corruptShareForDemo = false,
): Promise<ShamirShare> {
  if (slot.epoch !== expectedEpoch) {
    throw new Error(
      `Epoch mismatch on Chart ${slot.chartId}: slot is epoch ${slot.epoch}, vault is epoch ${expectedEpoch} (mixed-epoch attack blocked).`,
    );
  }

  const skX25519 = fromBase64(keypair.x25519SecretKey);
  const ephPk = fromBase64(slot.x25519EphemeralPk);
  const ssX25519 = x25519.getSharedSecret(skX25519, ephPk);

  const skPq = fromBase64(keypair.mlkem768SecretKey);
  const pqCt = fromBase64(slot.mlkem768Ct);
  const ssPq = ml_kem768.decapsulate(pqCt, skPq);

  const ikm = concatBytes(ssX25519, ssPq);
  const hkdfSalt = te.encode(`${VAULT_VERSION}|${epochAadHash}`);
  const info = te.encode(
    `chart-wrap|${slot.chartId}|epoch-${expectedEpoch}|${keypair.public.fingerprint}`,
  );
  const wrapKey = await hkdfAesKey(ikm, hkdfSalt, info);
  const wrapAad = te.encode(`${epochAadHash}|chart-${slot.chartId}|epoch-${expectedEpoch}`);

  let raw: Uint8Array;
  try {
    raw = await aesGcmDecrypt(
      wrapKey,
      fromBase64(slot.wrapNonce),
      fromBase64(slot.wrappedShare),
      wrapAad,
    );
  } finally {
    skX25519.fill(0);
    skPq.fill(0);
    ssX25519.fill(0);
    ssPq.fill(0);
    ikm.fill(0);
  }

  if (raw.length !== 48) {
    raw.fill(0);
    throw new Error(`Invalid unwrapped share length on Chart ${slot.chartId}`);
  }

  const shareBytes = raw.slice(0, 32);
  const shareSalt = raw.slice(32, 48);
  raw.fill(0);

  if (corruptShareForDemo) {
    // Flip a bit to simulate a malicious/corrupted Chart (Čech cocycle defect δg ≠ 1)
    shareBytes[0] = (shareBytes[0]! ^ 0xff) & 0xff;
  }

  const actualCommitment = await computeShareCommitment(
    epochAadHash,
    expectedEpoch,
    slot.chartId,
    shareBytes,
    shareSalt,
  );
  shareSalt.fill(0);

  if (actualCommitment !== slot.shareCommitment) {
    shareBytes.fill(0);
    throw new Error(
      `Čech cocycle defect (δg ≠ 1) detected on Chart ${slot.chartId} (${slot.label}): share commitment mismatch — rejected before reconstruction.`,
    );
  }

  return { x: slot.chartId, y: shareBytes };
}

// ---------- Pairwise Local Audit Chain ----------

async function appendAuditEntry(
  prevHash: string,
  index: number,
  event: "VAULT_SEALED" | "EPOCH_REFRESH",
  epoch: number,
  eventCanonicalBody: string,
  signers: readonly ChartKeypair[],
): Promise<AuditChainEntry> {
  const timestamp = new Date().toISOString();
  const eventHash = await sha256Hex(`${event}|${epoch}|${timestamp}|${eventCanonicalBody}`);
  const entryHash = await sha256Hex(`${prevHash}|${epoch}|${eventHash}`);
  const msgBytes = te.encode(entryHash);

  const signatures: AuditChainSignature[] = signers.map((kp) => {
    const sk = fromBase64(kp.ed25519SecretKey);
    const sig = ed25519.sign(msgBytes, sk);
    sk.fill(0);
    return {
      chartId: kp.public.chartId,
      ed25519PublicKey: kp.public.ed25519PublicKey,
      signature: toBase64(sig),
    };
  });

  return {
    index,
    timestamp,
    event,
    epoch,
    prevHash,
    eventHash,
    entryHash,
    signatures,
  };
}

export async function verifyAuditChain(
  vault: HollowCenterVault,
): Promise<AuditVerificationResult> {
  if (vault.auditChain.length === 0) {
    return { valid: false, checkedTransitions: 0, error: "Audit chain is empty" };
  }

  let expectedPrev = "0".repeat(64);
  for (let i = 0; i < vault.auditChain.length; i++) {
    const entry = vault.auditChain[i]!;
    if (entry.index !== i) {
      return { valid: false, checkedTransitions: i, error: `Non-sequential index at ${i}` };
    }
    if (entry.prevHash !== expectedPrev) {
      return {
        valid: false,
        checkedTransitions: i,
        error: `Broken pairwise link H_${i - 1} -> H_${i}`,
      };
    }
    const recomputed = await sha256Hex(
      `${entry.prevHash}|${entry.epoch}|${entry.eventHash}`,
    );
    if (recomputed !== entry.entryHash) {
      return {
        valid: false,
        checkedTransitions: i,
        error: `Entry hash tampered at index ${i}`,
      };
    }
    if (entry.signatures.length < vault.policy.thresholdK) {
      return {
        valid: false,
        checkedTransitions: i,
        error: `Insufficient quorum signatures at index ${i} (${entry.signatures.length} < ${vault.policy.thresholdK})`,
      };
    }
    const msgBytes = te.encode(entry.entryHash);
    const seenSigners = new Set<number>();
    for (const s of entry.signatures) {
      if (seenSigners.has(s.chartId)) {
        return { valid: false, checkedTransitions: i, error: `Duplicate signer Chart ${s.chartId}` };
      }
      seenSigners.add(s.chartId);
      const ok = ed25519.verify(
        fromBase64(s.signature),
        msgBytes,
        fromBase64(s.ed25519PublicKey),
      );
      if (!ok) {
        return {
          valid: false,
          checkedTransitions: i,
          error: `Invalid Ed25519 signature from Chart ${s.chartId} at index ${i}`,
        };
      }
    }
    expectedPrev = entry.entryHash;
  }

  return { valid: true, checkedTransitions: vault.auditChain.length };
}

// ---------- Public Vault Operations: Seal, Unseal, Proactive Refresh ----------

export async function sealVault(
  plaintext: string | Uint8Array,
  charts: readonly ChartPublicKey[],
  options?: {
    thresholdK?: number;
    signers?: readonly ChartKeypair[];
  },
): Promise<HollowCenterVault> {
  const thresholdK = options?.thresholdK ?? 3;
  const totalN = charts.length;
  if (totalN < thresholdK || thresholdK < 2) {
    throw new Error(`Invalid quorum: thresholdK=${thresholdK}, totalN=${totalN}`);
  }

  const vaultId = makeUuid();
  const createdAt = new Date().toISOString();
  const epoch = 1;
  const policy: VaultPolicy = { thresholdK, totalN, epoch };

  const payloadAadHash = await sha256Hex(
    `${VAULT_VERSION}|${vaultId}|k=${thresholdK}|n=${totalN}`,
  );
  const epochAadHash = await sha256Hex(`${payloadAadHash}|epoch=${epoch}`);

  const ptBytes = typeof plaintext === "string" ? te.encode(plaintext) : plaintext;
  const dek = randomBytes(32);
  const nonce = randomBytes(12);
  let shares: ShamirShare[] = [];

  try {
    const ciphertext = await aesGcmEncrypt(dek, nonce, ptBytes, te.encode(payloadAadHash));
    shares = splitSecret(dek, thresholdK, totalN);

    const wrappedCharts: WrappedChartSlot[] = [];
    for (let i = 0; i < totalN; i++) {
      const slot = await wrapShareForChart(charts[i]!, shares[i]!.y, epochAadHash, epoch);
      wrappedCharts.push(slot);
    }

    const auditChain: AuditChainEntry[] = options?.signers
      ? [
          await appendAuditEntry(
            "0".repeat(64),
            0,
            "VAULT_SEALED",
            epoch,
            `${vaultId}|${payloadAadHash}|${epochAadHash}`,
            options.signers,
          ),
        ]
      : [];

    return {
      version: VAULT_VERSION,
      vaultId,
      createdAt,
      policy,
      payloadAadHash,
      epochAadHash,
      payload: {
        cipher: "AES-256-GCM",
        nonce: toBase64(nonce),
        ciphertext: toBase64(ciphertext),
      },
      charts: wrappedCharts,
      auditChain,
    };
  } finally {
    // Immediate memory zeroization of DEK and raw Shamir shares
    dek.fill(0);
    for (const s of shares) s.y.fill(0);
  }
}

export async function unsealVault(
  vault: HollowCenterVault,
  participatingKeypairs: readonly ChartKeypair[],
  options?: { corruptChartId?: number },
): Promise<UnsealResult> {
  const t0 = typeof performance !== "undefined" ? performance.now() : Date.now();

  if (participatingKeypairs.length < vault.policy.thresholdK) {
    throw new Error(
      `Hollow Center (⋀⁴ = ∅) enforced: received ${participatingKeypairs.length} of ${vault.policy.thresholdK} required Charts. No single Chart or minority subset can unseal.`,
    );
  }

  // Re-verify immutable payload AAD hash against policy
  const expectedPayloadAad = await sha256Hex(
    `${vault.version}|${vault.vaultId}|k=${vault.policy.thresholdK}|n=${vault.policy.totalN}`,
  );
  if (expectedPayloadAad !== vault.payloadAadHash) {
    throw new Error("Vault policy/AAD tamper detected before decryption.");
  }

  const shares: ShamirShare[] = [];
  const participatingChartIds: number[] = [];
  let dek: Uint8Array | null = null;

  try {
    for (const kp of participatingKeypairs.slice(0, vault.policy.thresholdK)) {
      const slot = vault.charts.find((c) => c.chartId === kp.public.chartId);
      if (!slot) {
        throw new Error(`Chart ${kp.public.chartId} is not part of this vault.`);
      }
      const share = await unwrapShareForChart(
        slot,
        kp,
        vault.epochAadHash,
        vault.policy.epoch,
        options?.corruptChartId === kp.public.chartId,
      );
      shares.push(share);
      participatingChartIds.push(kp.public.chartId);
    }

    dek = combineShares(shares);
    const plaintext = await aesGcmDecrypt(
      dek,
      fromBase64(vault.payload.nonce),
      fromBase64(vault.payload.ciphertext),
      te.encode(vault.payloadAadHash),
    );
    const elapsedMs = Number(
      ((typeof performance !== "undefined" ? performance.now() : Date.now()) - t0).toFixed(2),
    );

    return {
      plaintext,
      plaintextUtf8: td.decode(plaintext),
      participatingChartIds,
      elapsedMs,
    };
  } finally {
    if (dek) dek.fill(0);
    for (const s of shares) s.y.fill(0);
  }
}

/**
 * Proactive Epoch Refresh ("Circulating Equilibrium" / Sweat Lodge Renewal):
 * Unwraps all N shares, adds a fresh random zero-constant polynomial Z(0)=0
 * WITHOUT reconstructing the DEK, re-wraps under fresh Hybrid PQ ciphertexts,
 * and appends a pairwise-signed EPOCH_REFRESH transition to the audit chain.
 */
export async function refreshVaultEpoch(
  vault: HollowCenterVault,
  allKeypairs: readonly ChartKeypair[],
): Promise<HollowCenterVault> {
  if (allKeypairs.length !== vault.policy.totalN) {
    throw new Error(`Proactive refresh requires all ${vault.policy.totalN} Charts.`);
  }

  const currentShares: ShamirShare[] = [];
  let refreshedShares: ShamirShare[] = [];

  try {
    for (const slot of vault.charts) {
      const kp = allKeypairs.find((k) => k.public.chartId === slot.chartId);
      if (!kp) throw new Error(`Missing keypair for Chart ${slot.chartId}`);
      currentShares.push(
        await unwrapShareForChart(slot, kp, vault.epochAadHash, vault.policy.epoch),
      );
    }

    // Zero-constant polynomial refresh: DEK is NEVER reconstructed!
    refreshedShares = refreshShares(currentShares, vault.policy.thresholdK);
    const nextEpoch = vault.policy.epoch + 1;
    const nextEpochAadHash = await sha256Hex(`${vault.payloadAadHash}|epoch=${nextEpoch}`);

    const nextCharts: WrappedChartSlot[] = [];
    for (let i = 0; i < vault.charts.length; i++) {
      const kp = allKeypairs.find((k) => k.public.chartId === refreshedShares[i]!.x)!;
      nextCharts.push(
        await wrapShareForChart(kp.public, refreshedShares[i]!.y, nextEpochAadHash, nextEpoch),
      );
    }

    const prevHash =
      vault.auditChain.length > 0
        ? vault.auditChain[vault.auditChain.length - 1]!.entryHash
        : "0".repeat(64);
    const nextEntry = await appendAuditEntry(
      prevHash,
      vault.auditChain.length,
      "EPOCH_REFRESH",
      nextEpoch,
      `${vault.vaultId}|epoch=${nextEpoch}|${nextEpochAadHash}`,
      allKeypairs,
    );

    return {
      ...vault,
      policy: { ...vault.policy, epoch: nextEpoch },
      epochAadHash: nextEpochAadHash,
      charts: nextCharts,
      auditChain: [...vault.auditChain, nextEntry],
    };
  } finally {
    for (const s of currentShares) s.y.fill(0);
    for (const s of refreshedShares) s.y.fill(0);
  }
}
