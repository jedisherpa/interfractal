import { createFileRoute } from "@tanstack/react-router";
import {
  AlertTriangle,
  ArrowLeft,
  Check,
  CheckCircle2,
  Copy,
  Download,
  Eye,
  EyeOff,
  KeyRound,
  Lock,
  Plus,
  RefreshCw,
  Search,
  ShieldCheck,
  ShieldOff,
  Trash2,
  Unlock,
  Upload,
  Wand2,
} from "lucide-react";
import { useEffect, useMemo, useRef, useState } from "react";
import {
  applyLocalRefreshDeltas,
  createLocalRefreshDeltas,
  decryptChartKeypair,
  encryptChartKeypair,
  finalizeDistributedRefresh,
  generateChartKeypair,
  KEYFILE_VERSION,
  sealVault,
  unsealVault,
  verifyAuditChain,
  type AuditVerificationResult,
  type ChartKeypair,
  type EncryptedChartKeyfile,
  type HollowCenterVault,
} from "@/lib/vault/hollow-center-vault.ts";
import {
  createSampleEntries,
  generateStrongPassword,
  parsePasswordVault,
  PASSWORD_CATEGORIES,
  serializePasswordVault,
  type PasswordCategory,
  type PasswordEntry,
} from "@/lib/vault/password-vault.ts";

export const Route = createFileRoute("/vault")({
  component: HollowCenterVaultPage,
});

const DEFAULT_CHARTS = [
  { id: 1, label: "North · Rationalist" },
  { id: 2, label: "East · Skeptic" },
  { id: 3, label: "South · Ethicist" },
  { id: 4, label: "West · Synthesizer" },
] as const;

type VaultMode = "passwords" | "raw";

function downloadJson(filename: string, data: unknown) {
  const blob = new Blob([JSON.stringify(data, null, 2)], { type: "application/json" });
  const url = URL.createObjectURL(blob);
  const a = document.createElement("a");
  a.href = url;
  a.download = filename;
  a.click();
  URL.revokeObjectURL(url);
}

function HollowCenterVaultPage() {
  const [mode, setMode] = useState<VaultMode>("passwords");
  const [keypairs, setKeypairs] = useState<ChartKeypair[]>([]);
  const [selectedIds, setSelectedIds] = useState<number[]>([1, 2, 3]);
  const [corruptChartId, setCorruptChartId] = useState<number | null>(null);
  const [keyPassphrase, setKeyPassphrase] = useState("");

  // Raw lab state
  const [secretInput, setSecretInput] = useState(
    "The center stays hollow (⋀⁴ = ∅); coherence lives in the seams. Return is never a reset.",
  );
  const [decryptedOutput, setDecryptedOutput] = useState<string | null>(null);

  // Password vault state
  const [entries, setEntries] = useState<PasswordEntry[]>(() => createSampleEntries());
  const [vaultLocked, setVaultLocked] = useState(false);
  const [searchQuery, setSearchQuery] = useState("");
  const [categoryFilter, setCategoryFilter] = useState<PasswordCategory | "All">("All");
  const [revealedIds, setRevealedIds] = useState<Record<string, boolean>>({});
  const [copiedKey, setCopiedKey] = useState<string | null>(null);
  const [showAddForm, setShowAddForm] = useState(false);
  const [draftTitle, setDraftTitle] = useState("");
  const [draftUser, setDraftUser] = useState("");
  const [draftPass, setDraftPass] = useState(() => generateStrongPassword(24));
  const [draftUrl, setDraftUrl] = useState("");
  const [draftCat, setDraftCat] = useState<PasswordCategory>("Login");
  const [draftNotes, setDraftNotes] = useState("");

  // Vault envelope & audit state
  const [vault, setVault] = useState<HollowCenterVault | null>(null);
  const [epoch1Snapshot, setEpoch1Snapshot] = useState<HollowCenterVault | null>(null);
  const [auditStatus, setAuditStatus] = useState<AuditVerificationResult | null>(null);
  const [statusLog, setStatusLog] = useState<
    Array<{ tone: "ok" | "error" | "info"; text: string }>
  >([]);
  const [busy, setBusy] = useState(false);

  const vaultFileRef = useRef<HTMLInputElement>(null);
  const keyFileRef = useRef<HTMLInputElement>(null);

  const pushLog = (tone: "ok" | "error" | "info", text: string) => {
    setStatusLog((prev) => [{ tone, text }, ...prev].slice(0, 12));
  };

  const initKeys = async () => {
    setBusy(true);
    try {
      const kps = await Promise.all(
        DEFAULT_CHARTS.map((c) => generateChartKeypair(c.id, c.label)),
      );
      setKeypairs(kps);
      setVault(null);
      setEpoch1Snapshot(null);
      setAuditStatus(null);
      setDecryptedOutput(null);
      setCorruptChartId(null);
      setVaultLocked(false);
      pushLog("info", "Generated 4 fresh Hybrid PQ Chart keypairs (ML-KEM-768 + X25519 + Ed25519).");
    } finally {
      setBusy(false);
    }
  };

  useEffect(() => {
    void initKeys();
  }, []);

  const toggleChart = (id: number) => {
    setSelectedIds((prev) =>
      prev.includes(id) ? prev.filter((x) => x !== id) : [...prev, id].sort((a, b) => a - b),
    );
  };

  const filteredEntries = useMemo(() => {
    const q = searchQuery.trim().toLowerCase();
    return entries.filter((e) => {
      if (categoryFilter !== "All" && e.category !== categoryFilter) return false;
      if (!q) return true;
      return (
        e.title.toLowerCase().includes(q) ||
        e.username.toLowerCase().includes(q) ||
        e.url.toLowerCase().includes(q) ||
        e.notes.toLowerCase().includes(q)
      );
    });
  }, [entries, searchQuery, categoryFilter]);

  const handleCopy = async (key: string, text: string) => {
    try {
      await navigator.clipboard.writeText(text);
      setCopiedKey(key);
      setTimeout(() => setCopiedKey((cur) => (cur === key ? null : cur)), 1600);
    } catch {
      pushLog("error", "Clipboard access blocked by browser.");
    }
  };

  const handleAddEntry = () => {
    if (!draftTitle.trim() || !draftPass) return;
    const next: PasswordEntry = {
      id: `pw-${Date.now()}-${Math.random().toString(36).slice(2, 7)}`,
      title: draftTitle.trim(),
      username: draftUser.trim(),
      password: draftPass,
      url: draftUrl.trim(),
      category: draftCat,
      notes: draftNotes.trim(),
      updatedAt: new Date().toISOString(),
    };
    setEntries((prev) => [next, ...prev]);
    setDraftTitle("");
    setDraftUser("");
    setDraftPass(generateStrongPassword(24));
    setDraftUrl("");
    setDraftNotes("");
    setShowAddForm(false);
    pushLog("info", `Added "${next.title}" (${next.category}). Click "Seal & Lock Vault" to encrypt.`);
  };

  const handleDeleteEntry = (id: string) => {
    setEntries((prev) => prev.filter((e) => e.id !== id));
  };

  const handleSeal = async (lockAfterSeal: boolean) => {
    if (keypairs.length !== 4) return;
    setBusy(true);
    setDecryptedOutput(null);
    try {
      const payloadText =
        mode === "passwords" ? serializePasswordVault(entries) : secretInput;
      const v = await sealVault(
        payloadText,
        keypairs.map((k) => k.public),
        { thresholdK: 3, signers: keypairs },
      );
      setVault(v);
      setEpoch1Snapshot(v);
      const audit = await verifyAuditChain(v);
      setAuditStatus(audit);
      if (mode === "passwords" && lockAfterSeal) {
        // Wipe decrypted password entries from screen/memory on lock
        setEntries([]);
        setRevealedIds({});
        setVaultLocked(true);
        pushLog(
          "ok",
          `Sealed & Locked Password Vault (${v.vaultId.slice(0, 8)}…, Epoch 1, 3-of-4 PQ). Decrypted entries wiped from memory.`,
        );
      } else {
        pushLog(
          "ok",
          `Sealed vault ${v.vaultId.slice(0, 8)}… (Epoch 1, 3-of-4) with ML-KEM-768 + X25519 + AES-256-GCM. DEK zeroized.`,
        );
      }
    } catch (err) {
      pushLog("error", err instanceof Error ? err.message : String(err));
    } finally {
      setBusy(false);
    }
  };

  const handleUnseal = async () => {
    if (!vault) return;
    setBusy(true);
    setDecryptedOutput(null);
    try {
      const participating = keypairs.filter((k) => selectedIds.includes(k.public.chartId));
      const res = await unsealVault(vault, participating, {
        corruptChartId: corruptChartId ?? undefined,
      });
      const parsedPasswords = parsePasswordVault(res.plaintextUtf8);
      if (parsedPasswords) {
        setEntries(parsedPasswords);
        setVaultLocked(false);
        setMode("passwords");
        pushLog(
          "ok",
          `Unsealed Password Vault (${parsedPasswords.length} entries) in ${res.elapsedMs}ms via Charts [${res.participatingChartIds.join(", ")}]. DEK zeroized.`,
        );
      } else {
        setDecryptedOutput(res.plaintextUtf8);
        setMode("raw");
        pushLog(
          "ok",
          `Unsealed in ${res.elapsedMs}ms using Charts [${res.participatingChartIds.join(", ")}] (Epoch ${vault.policy.epoch}). DEK zeroized.`,
        );
      }
    } catch (err) {
      pushLog("error", err instanceof Error ? err.message : String(err));
    } finally {
      setBusy(false);
    }
  };

  const handleRefresh = async () => {
    if (!vault || keypairs.length !== 4) return;
    setBusy(true);
    setDecryptedOutput(null);
    try {
      const pubs = keypairs.map((k) => k.public);
      const deltaBundles = await Promise.all(
        keypairs.map((kp) => createLocalRefreshDeltas(vault, pubs, kp.public.chartId)),
      );
      const flat = deltaBundles.flat();
      const refreshedSlots = await Promise.all(
        keypairs.map((kp) =>
          applyLocalRefreshDeltas(
            vault,
            kp,
            flat.filter((d) => d.toChartId === kp.public.chartId),
          ),
        ),
      );
      const next = await finalizeDistributedRefresh(vault, refreshedSlots, keypairs);
      setVault(next);
      const audit = await verifyAuditChain(next);
      setAuditStatus(audit);
      pushLog(
        "ok",
        `Zero-Dealer Distributed Refresh complete: Epoch ${vault.policy.epoch} → Epoch ${next.policy.epoch} (4 isolated Z_j(0)=0 polynomials, DEK never reconstructed).`,
      );
    } catch (err) {
      pushLog("error", err instanceof Error ? err.message : String(err));
    } finally {
      setBusy(false);
    }
  };

  const handleMixedEpochTest = async () => {
    if (!vault || !epoch1Snapshot || vault.policy.epoch < 2) return;
    setBusy(true);
    try {
      const mixedVault: HollowCenterVault = {
        ...vault,
        charts: [
          epoch1Snapshot.charts[0]!,
          vault.charts[1]!,
          vault.charts[2]!,
          vault.charts[3]!,
        ],
      };
      await unsealVault(mixedVault, [keypairs[0]!, keypairs[1]!, keypairs[2]!]);
      pushLog("error", "Unexpected: mixed-epoch decryption succeeded.");
    } catch (err) {
      pushLog(
        "ok",
        `Mixed-Epoch Attack blocked: ${err instanceof Error ? err.message : String(err)}`,
      );
    } finally {
      setBusy(false);
    }
  };

  const handleExportKey = async (kp: ChartKeypair) => {
    const trimmed = keyPassphrase.trim();
    if (trimmed.length >= 8) {
      setBusy(true);
      try {
        const enc = await encryptChartKeypair(kp, trimmed);
        downloadJson(`chart-${kp.public.chartId}.enc.key.json`, enc);
        pushLog(
          "ok",
          `Exported Chart ${kp.public.chartId} encrypted at rest (PBKDF2-SHA512 600k + AES-256-GCM).`,
        );
      } finally {
        setBusy(false);
      }
    } else {
      downloadJson(`chart-${kp.public.chartId}.key.json`, kp);
      pushLog(
        "info",
        `Exported Chart ${kp.public.chartId} raw .key.json (set ≥8-char passphrase to encrypt at rest).`,
      );
    }
  };

  const handleImportVaultFile = async (file: File | undefined) => {
    if (!file) return;
    try {
      const parsed = JSON.parse(await file.text()) as HollowCenterVault;
      if (parsed?.version !== "hollow-center-v1" || !Array.isArray(parsed.charts)) {
        throw new Error("File is not a valid hollow-center-v1 vault.");
      }
      setVault(parsed);
      setEpoch1Snapshot(parsed);
      setEntries([]);
      setVaultLocked(true);
      const audit = await verifyAuditChain(parsed);
      setAuditStatus(audit);
      pushLog(
        "ok",
        `Loaded ${file.name} (Epoch ${parsed.policy.epoch}, ${parsed.policy.thresholdK}-of-${parsed.policy.totalN}). Select 3 Charts & Unseal.`,
      );
    } catch (err) {
      pushLog("error", err instanceof Error ? err.message : String(err));
    }
  };

  const handleImportKeyFiles = async (files: FileList | null) => {
    if (!files || files.length === 0) return;
    setBusy(true);
    try {
      const loaded: ChartKeypair[] = [];
      for (const f of Array.from(files)) {
        const raw = JSON.parse(await f.text()) as ChartKeypair | EncryptedChartKeyfile;
        if ("version" in raw && raw.version === KEYFILE_VERSION) {
          if (keyPassphrase.trim().length < 8) {
            throw new Error(
              `${f.name} is encrypted at rest — enter its passphrase in the passphrase field first.`,
            );
          }
          loaded.push(await decryptChartKeypair(raw, keyPassphrase.trim()));
        } else if ("public" in raw && "mlkem768SecretKey" in raw) {
          loaded.push(raw);
        } else {
          throw new Error(`${f.name} is not a recognized Chart keyfile.`);
        }
      }
      setKeypairs((prev) => {
        const map = new Map(prev.map((k) => [k.public.chartId, k]));
        for (const k of loaded) map.set(k.public.chartId, k);
        return Array.from(map.values()).sort((a, b) => a.public.chartId - b.public.chartId);
      });
      pushLog(
        "ok",
        `Imported ${loaded.length} Chart keyfile${loaded.length === 1 ? "" : "s"} (${loaded.map((k) => `Chart ${k.public.chartId}`).join(", ")}).`,
      );
    } catch (err) {
      pushLog("error", err instanceof Error ? err.message : String(err));
    } finally {
      setBusy(false);
    }
  };

  return (
    <div className="min-h-screen bg-[#060b13] text-[#e2ecf7] antialiased">
      {/* Hidden File Inputs for Offline Vault & Key Import */}
      <input
        ref={vaultFileRef}
        type="file"
        accept=".json,application/json"
        className="hidden"
        onChange={(e) => {
          void handleImportVaultFile(e.target.files?.[0]);
          e.target.value = "";
        }}
      />
      <input
        ref={keyFileRef}
        type="file"
        multiple
        accept=".json,application/json"
        className="hidden"
        onChange={(e) => {
          void handleImportKeyFiles(e.target.files);
          e.target.value = "";
        }}
      />

      {/* Top Bar */}
      <header className="sticky top-0 z-20 border-b border-[#1b293d] bg-[#08101c]/92 backdrop-blur-md">
        <div className="mx-auto flex max-w-6xl flex-wrap items-center justify-between gap-3 px-4 py-3">
          <div className="flex items-center gap-3">
            <a
              href="/environment?funnel=1"
              className="inline-flex items-center gap-1.5 rounded-md border border-[#22354f] bg-[#0d1726] px-2.5 py-1.5 font-mono text-xs text-[#9bb4cf] transition hover:border-[#3c5c85] hover:text-white"
            >
              <ArrowLeft size={14} />
              <span>Instrument</span>
            </a>
            <div>
              <div className="flex items-center gap-2">
                <span className="font-mono text-xs uppercase tracking-[0.16em] text-[#2dd4bf]">
                  hollow-center-v1
                </span>
                <span className="rounded border border-[#f2c66d]/40 bg-[#241b09] px-1.5 py-0.5 font-mono text-[0.62rem] text-[#f7d88b]">
                  ML-KEM-768 + X25519 + AES-256-GCM
                </span>
              </div>
              <h1 className="text-base font-semibold tracking-tight text-white sm:text-lg">
                Hollow Center Post-Quantum Vault
              </h1>
            </div>
          </div>

          <div className="flex flex-wrap items-center gap-2">
            {/* Mode Switcher */}
            <div className="inline-flex rounded-md border border-[#22354f] bg-[#0a1320] p-0.5 font-mono text-xs">
              <button
                type="button"
                onClick={() => setMode("passwords")}
                className={`rounded px-2.5 py-1 transition ${
                  mode === "passwords"
                    ? "bg-[#0d2d31] text-[#99f6e4] border border-[#2dd4bf]/60"
                    : "text-[#8ba0b8] hover:text-white"
                }`}
              >
                Password Vault
              </button>
              <button
                type="button"
                onClick={() => setMode("raw")}
                className={`rounded px-2.5 py-1 transition ${
                  mode === "raw"
                    ? "bg-[#241b09] text-[#fde68a] border border-[#f2c66d]/60"
                    : "text-[#8ba0b8] hover:text-white"
                }`}
              >
                Raw Secret Lab
              </button>
            </div>

            <button
              type="button"
              onClick={() => vaultFileRef.current?.click()}
              className="inline-flex items-center gap-1.5 rounded-md border border-[#263c59] bg-[#0f1a2b] px-2.5 py-1.5 font-mono text-xs text-[#c7daf0] transition hover:border-[#2dd4bf]/60 hover:text-white"
            >
              <Upload size={13} />
              <span>Load vault.json</span>
            </button>

            <button
              type="button"
              onClick={() => keyFileRef.current?.click()}
              className="inline-flex items-center gap-1.5 rounded-md border border-[#263c59] bg-[#0f1a2b] px-2.5 py-1.5 font-mono text-xs text-[#c7daf0] transition hover:border-[#f2c66d]/60 hover:text-white"
            >
              <KeyRound size={13} />
              <span>Load .key.json</span>
            </button>

            {vault ? (
              <button
                type="button"
                onClick={() =>
                  downloadJson(
                    `${mode === "passwords" ? "passwords" : "hollow"}-vault-epoch-${vault.policy.epoch}.json`,
                    vault,
                  )
                }
                className="inline-flex items-center gap-1.5 rounded-md border border-[#2dd4bf]/60 bg-[#082428] px-3 py-1.5 font-mono text-xs text-[#99f6e4] transition hover:bg-[#0d353b]"
              >
                <Download size={13} />
                <span>Download vault.json</span>
              </button>
            ) : null}
          </div>
        </div>
      </header>

      <main className="mx-auto flex max-w-6xl flex-col gap-5 px-4 py-6">
        {/* Epistemic / Security Notice */}
        <div className="flex flex-wrap items-start justify-between gap-3 rounded-lg border border-[#f2c66d]/35 bg-[#191308]/80 px-4 py-2.5 text-xs text-[#fde68a]">
          <div className="flex items-start gap-2.5">
            <AlertTriangle size={15} className="mt-0.5 shrink-0 text-[#f2c66d]" />
            <div>
              <span className="font-mono font-semibold uppercase tracking-wider">
                100% Local Client-Side · Zero Server Storage:
              </span>{" "}
              All encryption runs locally in your browser using audited primitives (
              <code>ML-KEM-768</code> + <code>X25519</code> + <code>AES-256-GCM</code> +{" "}
              <code>Ed25519</code> + GF(2⁸) Shamir). For real recovery custody, export the 4
              passphrase-encrypted <code>.enc.key.json</code> files to 4 separate locations and
              download <code>passwords.vault.json</code>.
            </div>
          </div>
        </div>

        {/* 1 · Four Overlapping Charts */}
        <section>
          <div className="mb-2.5 flex flex-wrap items-center justify-between gap-2">
            <h2 className="font-mono text-xs uppercase tracking-[0.14em] text-[#70dce8]">
              1 · Four Overlapping Charts (Quorum: 3 of 4 · ⋀⁴ = ∅)
            </h2>
            <div className="flex flex-wrap items-center gap-2.5">
              <input
                type="password"
                value={keyPassphrase}
                onChange={(e) => setKeyPassphrase(e.target.value)}
                placeholder="Passphrase (≥8 chars) to encrypt/decrypt .key.json"
                aria-label="Passphrase for encrypted keyfile export or import"
                className="w-72 rounded border border-[#233752] bg-[#060c16] px-2.5 py-1 font-mono text-[0.66rem] text-[#e2ecf7] placeholder:text-[#5b728e] focus:border-[#2dd4bf] focus:outline-none"
              />
              <button
                type="button"
                disabled={busy}
                onClick={() => void initKeys()}
                className="rounded border border-[#263c59] bg-[#0f1a2b] px-2.5 py-1 font-mono text-[0.66rem] text-[#9bb4cf] hover:border-[#2dd4bf]/60 hover:text-white"
              >
                New 4 Charts
              </button>
              <span className="font-mono text-xs text-[#8ba0b8]">
                Quorum:{" "}
                <strong className={selectedIds.length >= 3 ? "text-[#2dd4bf]" : "text-[#f87171]"}>
                  {selectedIds.length} / 4
                </strong>
              </span>
            </div>
          </div>

          <div className="grid gap-3 sm:grid-cols-2 lg:grid-cols-4">
            {keypairs.map((kp) => {
              const id = kp.public.chartId;
              const selected = selectedIds.includes(id);
              const corrupted = corruptChartId === id;
              return (
                <div
                  key={id}
                  className={`flex flex-col justify-between gap-2.5 rounded-lg border p-3 transition ${
                    corrupted
                      ? "border-[#f87171]/70 bg-[#220d12]/80"
                      : selected
                        ? "border-[#2dd4bf]/60 bg-[#0b1b24]/90"
                        : "border-[#1c2b40] bg-[#0a111c]/80 opacity-80"
                  }`}
                >
                  <div>
                    <div className="flex items-center justify-between gap-2">
                      <span className="font-mono text-[0.66rem] uppercase tracking-wider text-[#70dce8]">
                        Chart 0{id}
                      </span>
                      <button
                        type="button"
                        onClick={() => toggleChart(id)}
                        className={`rounded px-2 py-0.5 font-mono text-[0.62rem] font-semibold transition ${
                          selected
                            ? "border border-[#2dd4bf]/50 bg-[#11373c] text-[#99f6e4]"
                            : "border border-[#24364f] bg-[#121c2c] text-[#7c92ab]"
                        }`}
                      >
                        {selected ? "Participating" : "Excluded"}
                      </button>
                    </div>
                    <div className="mt-1 text-sm font-semibold text-white">{kp.public.label}</div>
                    <div className="mt-0.5 font-mono text-[0.64rem] text-[#8ba0b8]">
                      fp: {kp.public.fingerprint}
                    </div>
                  </div>

                  <div className="flex items-center justify-between gap-2 border-t border-[#1a293d] pt-2">
                    <button
                      type="button"
                      onClick={() => setCorruptChartId((c) => (c === id ? null : id))}
                      className={`rounded border px-2 py-0.5 font-mono text-[0.6rem] transition ${
                        corrupted
                          ? "border-[#f87171] bg-[#3b1219] text-[#fecaca]"
                          : "border-[#253852] bg-[#0d1624] text-[#8ba0b8] hover:border-[#f87171]/60 hover:text-[#fecaca]"
                      }`}
                    >
                      {corrupted ? "Corrupt (δg≠1)" : "Simulate Defect"}
                    </button>
                    <button
                      type="button"
                      disabled={busy}
                      onClick={() => void handleExportKey(kp)}
                      className="rounded border border-[#253852] bg-[#0d1624] px-2 py-0.5 font-mono text-[0.6rem] text-[#9bb4cf] hover:border-[#70dce8]/60 hover:text-white disabled:opacity-40"
                    >
                      {keyPassphrase.trim().length >= 8 ? ".enc.key.json" : ".key.json"}
                    </button>
                  </div>
                </div>
              );
            })}
          </div>
        </section>

        {/* 2 · Password Vault Mode OR Raw Secret Lab */}
        {mode === "passwords" ? (
          <section className="rounded-lg border border-[#1d2e45] bg-[#0a121f] p-4">
            <div className="flex flex-wrap items-center justify-between gap-3 border-b border-[#19283d] pb-3">
              <div>
                <h2 className="font-mono text-xs uppercase tracking-[0.14em] text-[#f2c66d]">
                  2 · Encrypted Password Vault ({vaultLocked ? "Locked" : `${entries.length} Entries`})
                </h2>
                <p className="mt-0.5 text-xs text-[#8ba0b8]">
                  Manage structured logins &amp; recovery keys, then Seal &amp; Lock into a 3-of-4
                  post-quantum <code>vault.json</code>.
                </p>
              </div>

              <div className="flex flex-wrap items-center gap-2">
                {!vaultLocked ? (
                  <>
                    <button
                      type="button"
                      onClick={() => setShowAddForm((v) => !v)}
                      className="inline-flex items-center gap-1.5 rounded-md border border-[#2dd4bf]/60 bg-[#082428] px-3 py-1.5 font-mono text-xs font-semibold text-[#99f6e4] transition hover:bg-[#0d353b]"
                    >
                      <Plus size={14} />
                      <span>Add Entry</span>
                    </button>
                    <button
                      type="button"
                      disabled={busy || keypairs.length !== 4}
                      onClick={() => void handleSeal(true)}
                      className="inline-flex items-center gap-1.5 rounded-md border border-[#f2c66d]/75 bg-[#2b2009] px-3.5 py-1.5 font-mono text-xs font-semibold text-[#fde68a] transition hover:bg-[#3a2b0d] disabled:opacity-40"
                    >
                      <Lock size={14} />
                      <span>Seal &amp; Lock Vault</span>
                    </button>
                  </>
                ) : (
                  <button
                    type="button"
                    disabled={busy || !vault}
                    onClick={() => void handleUnseal()}
                    className="inline-flex items-center gap-1.5 rounded-md border border-[#2dd4bf]/75 bg-[#0b2c30] px-4 py-1.5 font-mono text-xs font-semibold text-[#99f6e4] transition hover:bg-[#103c42] disabled:opacity-40"
                  >
                    <Unlock size={14} />
                    <span>Unseal Password Vault ({selectedIds.length} Charts)</span>
                  </button>
                )}

                {vault ? (
                  <button
                    type="button"
                    disabled={busy}
                    onClick={() => void handleRefresh()}
                    className="inline-flex items-center gap-1.5 rounded-md border border-[#2dd4bf]/50 bg-[#091c22] px-3 py-1.5 font-mono text-xs text-[#99f6e4] transition hover:bg-[#0d2d33]"
                  >
                    <RefreshCw size={13} />
                    <span>Zero-Dealer Refresh (E{vault.policy.epoch}→E{vault.policy.epoch + 1})</span>
                  </button>
                ) : null}

                {vault && vault.policy.epoch >= 2 ? (
                  <button
                    type="button"
                    disabled={busy}
                    onClick={() => void handleMixedEpochTest()}
                    className="inline-flex items-center gap-1.5 rounded-md border border-[#f87171]/60 bg-[#290f14] px-2.5 py-1.5 font-mono text-xs text-[#fecaca] hover:bg-[#3a151c]"
                  >
                    <ShieldOff size={13} />
                    <span>Test Mixed-Epoch</span>
                  </button>
                ) : null}
              </div>
            </div>

            {vaultLocked ? (
              <div className="flex flex-col items-center justify-center gap-3 py-10 text-center">
                <div className="flex h-12 w-12 items-center justify-center rounded-full border border-[#f2c66d]/50 bg-[#241b09] text-[#f2c66d]">
                  <Lock size={22} />
                </div>
                <div>
                  <div className="text-base font-semibold text-white">
                    Password Vault Sealed &amp; Locked (Epoch {vault?.policy.epoch ?? 1})
                  </div>
                  <p className="mt-1 max-w-md text-xs text-[#8ba0b8]">
                    All plaintext passwords have been wiped from memory. Select at least{" "}
                    <strong>3 of 4</strong> participating Charts above and click{" "}
                    <strong>Unseal Password Vault</strong> to decrypt.
                  </p>
                </div>
                <button
                  type="button"
                  disabled={busy || !vault}
                  onClick={() => void handleUnseal()}
                  className="inline-flex items-center gap-2 rounded-md border border-[#2dd4bf]/75 bg-[#0b2c30] px-5 py-2 font-mono text-xs font-semibold text-[#99f6e4] transition hover:bg-[#103c42]"
                >
                  <Unlock size={14} />
                  <span>Unseal with {selectedIds.length} Selected Charts</span>
                </button>
              </div>
            ) : (
              <div className="mt-4 flex flex-col gap-4">
                {/* Add Entry Inline Form */}
                {showAddForm ? (
                  <div className="rounded-lg border border-[#2dd4bf]/45 bg-[#07131e] p-4">
                    <div className="mb-3 font-mono text-xs uppercase tracking-wider text-[#2dd4bf]">
                      New Vault Entry
                    </div>
                    <div className="grid gap-3 sm:grid-cols-2 lg:grid-cols-3">
                      <input
                        type="text"
                        placeholder="Title (e.g. Apple Recovery Key)"
                        value={draftTitle}
                        onChange={(e) => setDraftTitle(e.target.value)}
                        className="rounded border border-[#233752] bg-[#060c16] px-3 py-2 font-mono text-xs text-white focus:border-[#2dd4bf] focus:outline-none"
                      />
                      <input
                        type="text"
                        placeholder="Username / Email / Label"
                        value={draftUser}
                        onChange={(e) => setDraftUser(e.target.value)}
                        className="rounded border border-[#233752] bg-[#060c16] px-3 py-2 font-mono text-xs text-white focus:border-[#2dd4bf] focus:outline-none"
                      />
                      <select
                        value={draftCat}
                        onChange={(e) => setDraftCat(e.target.value as PasswordCategory)}
                        className="rounded border border-[#233752] bg-[#060c16] px-3 py-2 font-mono text-xs text-white focus:border-[#2dd4bf] focus:outline-none"
                      >
                        {PASSWORD_CATEGORIES.map((c) => (
                          <option key={c} value={c}>
                            {c}
                          </option>
                        ))}
                      </select>
                      <div className="flex gap-1.5 sm:col-span-2">
                        <input
                          type="text"
                          placeholder="Password / Secret / Seed"
                          value={draftPass}
                          onChange={(e) => setDraftPass(e.target.value)}
                          className="flex-1 rounded border border-[#233752] bg-[#060c16] px-3 py-2 font-mono text-xs text-[#99f6e4] focus:border-[#2dd4bf] focus:outline-none"
                        />
                        <button
                          type="button"
                          onClick={() => setDraftPass(generateStrongPassword(24))}
                          title="Generate unbiased 24-character CSPRNG password"
                          className="inline-flex items-center gap-1 rounded border border-[#f2c66d]/60 bg-[#241b09] px-3 py-2 font-mono text-xs text-[#fde68a] hover:bg-[#33260c]"
                        >
                          <Wand2 size={13} />
                          <span>Generate</span>
                        </button>
                      </div>
                      <input
                        type="text"
                        placeholder="URL (optional)"
                        value={draftUrl}
                        onChange={(e) => setDraftUrl(e.target.value)}
                        className="rounded border border-[#233752] bg-[#060c16] px-3 py-2 font-mono text-xs text-white focus:border-[#2dd4bf] focus:outline-none"
                      />
                      <input
                        type="text"
                        placeholder="Notes (optional)"
                        value={draftNotes}
                        onChange={(e) => setDraftNotes(e.target.value)}
                        className="rounded border border-[#233752] bg-[#060c16] px-3 py-2 font-mono text-xs text-white sm:col-span-2 focus:border-[#2dd4bf] focus:outline-none"
                      />
                      <div className="flex items-center justify-end gap-2">
                        <button
                          type="button"
                          onClick={() => setShowAddForm(false)}
                          className="rounded border border-[#24364f] px-3 py-2 font-mono text-xs text-[#8ba0b8] hover:text-white"
                        >
                          Cancel
                        </button>
                        <button
                          type="button"
                          onClick={handleAddEntry}
                          className="rounded border border-[#2dd4bf]/70 bg-[#0b2c30] px-4 py-2 font-mono text-xs font-semibold text-[#99f6e4] hover:bg-[#103c42]"
                        >
                          Save Entry
                        </button>
                      </div>
                    </div>
                  </div>
                ) : null}

                {/* Search & Category Filter */}
                <div className="flex flex-wrap items-center justify-between gap-2">
                  <div className="relative flex-1 min-w-[220px]">
                    <Search
                      size={14}
                      className="pointer-events-none absolute left-3 top-1/2 -translate-y-1/2 text-[#5c7491]"
                    />
                    <input
                      type="text"
                      value={searchQuery}
                      onChange={(e) => setSearchQuery(e.target.value)}
                      placeholder="Search logins, recovery kits, notes…"
                      className="w-full rounded-md border border-[#20324a] bg-[#060c16] py-1.5 pl-9 pr-3 font-mono text-xs text-white placeholder:text-[#5c7491] focus:border-[#2dd4bf] focus:outline-none"
                    />
                  </div>
                  <div className="flex flex-wrap gap-1">
                    {(["All", ...PASSWORD_CATEGORIES] as const).map((cat) => (
                      <button
                        key={cat}
                        type="button"
                        onClick={() => setCategoryFilter(cat)}
                        className={`rounded border px-2 py-1 font-mono text-[0.64rem] transition ${
                          categoryFilter === cat
                            ? "border-[#2dd4bf]/65 bg-[#0b272b] text-[#99f6e4]"
                            : "border-[#1c2b40] bg-[#08101c] text-[#7c92ab] hover:text-white"
                        }`}
                      >
                        {cat}
                      </button>
                    ))}
                  </div>
                </div>

                {/* Entries List */}
                <div className="grid gap-2.5 md:grid-cols-2">
                  {filteredEntries.map((item) => {
                    const revealed = Boolean(revealedIds[item.id]);
                    return (
                      <div
                        key={item.id}
                        className="flex flex-col justify-between gap-2.5 rounded-lg border border-[#1a2b42] bg-[#070f1b] p-3.5"
                      >
                        <div className="flex items-start justify-between gap-2">
                          <div>
                            <div className="flex items-center gap-2">
                              <span className="text-sm font-semibold text-white">{item.title}</span>
                              <span className="rounded border border-[#243854] bg-[#0d192a] px-1.5 py-0.5 font-mono text-[0.58rem] text-[#70dce8]">
                                {item.category}
                              </span>
                            </div>
                            {item.username ? (
                              <div className="mt-0.5 font-mono text-xs text-[#9bb4cf]">
                                {item.username}
                              </div>
                            ) : null}
                            {item.url ? (
                              <div className="font-mono text-[0.65rem] text-[#5c7491]">
                                {item.url}
                              </div>
                            ) : null}
                          </div>
                          <button
                            type="button"
                            onClick={() => handleDeleteEntry(item.id)}
                            title="Delete entry"
                            className="rounded p-1 text-[#6f87a3] hover:bg-[#2a1116] hover:text-[#fca5a5]"
                          >
                            <Trash2 size={14} />
                          </button>
                        </div>

                        <div className="flex items-center justify-between gap-2 rounded border border-[#1a293d] bg-[#050a12] px-2.5 py-1.5 font-mono text-xs">
                          <span className="truncate text-[#99f6e4]">
                            {revealed ? item.password : "••••••••••••••••••••"}
                          </span>
                          <div className="flex shrink-0 items-center gap-1">
                            <button
                              type="button"
                              onClick={() =>
                                setRevealedIds((prev) => ({
                                  ...prev,
                                  [item.id]: !prev[item.id],
                                }))
                              }
                              title={revealed ? "Hide password" : "Reveal password"}
                              className="rounded p-1 text-[#8ba0b8] hover:text-white"
                            >
                              {revealed ? <EyeOff size={14} /> : <Eye size={14} />}
                            </button>
                            <button
                              type="button"
                              onClick={() => void handleCopy(`pw-${item.id}`, item.password)}
                              title="Copy password"
                              className="inline-flex items-center gap-1 rounded border border-[#22354f] bg-[#0c1624] px-2 py-0.5 text-[0.64rem] text-[#c7daf0] hover:border-[#2dd4bf]/60 hover:text-white"
                            >
                              {copiedKey === `pw-${item.id}` ? (
                                <>
                                  <Check size={12} className="text-[#2dd4bf]" />
                                  <span>Copied</span>
                                </>
                              ) : (
                                <>
                                  <Copy size={12} />
                                  <span>Copy</span>
                                </>
                              )}
                            </button>
                          </div>
                        </div>

                        {item.notes ? (
                          <div className="text-[0.7rem] text-[#7c92ab]">{item.notes}</div>
                        ) : null}
                      </div>
                    );
                  })}
                  {filteredEntries.length === 0 ? (
                    <div className="col-span-full rounded-lg border border-dashed border-[#20324a] py-8 text-center font-mono text-xs text-[#6f87a3]">
                      No matching entries. Click “Add Entry” to create one.
                    </div>
                  ) : null}
                </div>
              </div>
            )}
          </section>
        ) : (
          /* Raw Secret Lab Mode */
          <section className="grid gap-4 lg:grid-cols-2">
            <div className="flex flex-col gap-3 rounded-lg border border-[#1d2e45] bg-[#0a121f] p-4">
              <h2 className="font-mono text-xs uppercase tracking-[0.14em] text-[#f2c66d]">
                2 · Seal Raw Secret &amp; Zero-Dealer Refresh
              </h2>
              <textarea
                value={secretInput}
                onChange={(e) => setSecretInput(e.target.value)}
                rows={3}
                aria-label="Plaintext secret to seal"
                className="w-full rounded-md border border-[#233752] bg-[#060c16] p-3 font-mono text-xs text-[#e2ecf7] focus:border-[#2dd4bf] focus:outline-none"
              />
              <div className="flex flex-wrap items-center gap-2">
                <button
                  type="button"
                  disabled={busy || keypairs.length !== 4}
                  onClick={() => void handleSeal(false)}
                  className="inline-flex items-center gap-1.5 rounded-md border border-[#f2c66d]/70 bg-[#2b2009] px-3.5 py-2 font-mono text-xs font-semibold text-[#fde68a] transition hover:bg-[#3a2b0d] disabled:opacity-50"
                >
                  <Lock size={14} />
                  <span>Seal 3-of-4 PQ Vault</span>
                </button>
                <button
                  type="button"
                  disabled={busy || !vault}
                  onClick={() => void handleRefresh()}
                  className="inline-flex items-center gap-1.5 rounded-md border border-[#2dd4bf]/60 bg-[#082428] px-3.5 py-2 font-mono text-xs font-semibold text-[#99f6e4] transition hover:bg-[#0d353b] disabled:opacity-40"
                >
                  <RefreshCw size={14} />
                  <span>
                    Zero-Dealer Refresh {vault ? `(E${vault.policy.epoch} → E${vault.policy.epoch + 1})` : ""}
                  </span>
                </button>
                {vault && vault.policy.epoch >= 2 ? (
                  <button
                    type="button"
                    disabled={busy}
                    onClick={() => void handleMixedEpochTest()}
                    className="inline-flex items-center gap-1.5 rounded-md border border-[#f87171]/60 bg-[#290f14] px-3 py-2 font-mono text-xs text-[#fecaca] hover:bg-[#3a151c]"
                  >
                    <ShieldOff size={14} />
                    <span>Test Mixed-Epoch Attack</span>
                  </button>
                ) : null}
              </div>
            </div>

            <div className="flex flex-col gap-3 rounded-lg border border-[#1d2e45] bg-[#0a121f] p-4">
              <h2 className="font-mono text-xs uppercase tracking-[0.14em] text-[#2dd4bf]">
                3 · Unseal with Selected Charts
              </h2>
              <button
                type="button"
                disabled={busy || !vault}
                onClick={() => void handleUnseal()}
                className="inline-flex w-fit items-center gap-1.5 rounded-md border border-[#2dd4bf]/70 bg-[#0b2c30] px-4 py-2 font-mono text-xs font-semibold text-[#99f6e4] transition hover:bg-[#103c42] disabled:opacity-40"
              >
                <Unlock size={14} />
                <span>
                  Attempt Unseal ({selectedIds.length} Chart{selectedIds.length === 1 ? "" : "s"})
                </span>
              </button>
              {decryptedOutput !== null ? (
                <div className="rounded-md border border-[#2dd4bf]/50 bg-[#072022] p-3">
                  <div className="flex items-center gap-1.5 font-mono text-[0.65rem] uppercase tracking-wider text-[#2dd4bf]">
                    <CheckCircle2 size={13} />
                    <span>Verified Plaintext (AES-256-GCM + AAD Authenticated)</span>
                  </div>
                  <div className="mt-1.5 font-mono text-xs text-white">{decryptedOutput}</div>
                </div>
              ) : null}
            </div>
          </section>
        )}

        {/* 3 · Cryptographic Event Log + Pairwise Audit Chain */}
        <section className="grid gap-4 lg:grid-cols-2">
          <div className="rounded-lg border border-[#1d2e45] bg-[#0a121f] p-4">
            <div className="mb-2 font-mono text-xs uppercase tracking-[0.14em] text-[#70dce8]">
              Cryptographic Event Log
            </div>
            <div className="flex max-h-40 flex-col gap-1 overflow-y-auto rounded-md border border-[#1a293d] bg-[#060c15] p-2.5 font-mono text-[0.68rem]">
              {statusLog.map((entry, idx) => (
                <div
                  key={idx}
                  className={
                    entry.tone === "error"
                      ? "text-[#fca5a5]"
                      : entry.tone === "ok"
                        ? "text-[#99f6e4]"
                        : "text-[#9bb4cf]"
                  }
                >
                  {entry.tone === "error" ? "✗ " : entry.tone === "ok" ? "✓ " : "• "}
                  {entry.text}
                </div>
              ))}
            </div>
          </div>

          <div className="rounded-lg border border-[#1d2e45] bg-[#0a121f] p-4">
            <div className="mb-2 flex flex-wrap items-center justify-between gap-2">
              <div className="font-mono text-xs uppercase tracking-[0.14em] text-[#70dce8]">
                Pairwise Local Audit Chain
              </div>
              {auditStatus ? (
                <span
                  className={`inline-flex items-center gap-1.5 rounded-full border px-2.5 py-0.5 font-mono text-[0.64rem] ${
                    auditStatus.valid
                      ? "border-[#2dd4bf]/50 bg-[#082428] text-[#99f6e4]"
                      : "border-[#f87171]/60 bg-[#2b0f14] text-[#fecaca]"
                  }`}
                >
                  <ShieldCheck size={13} />
                  {auditStatus.valid
                    ? `Verified Pairwise (${auditStatus.checkedTransitions})`
                    : `Invalid: ${auditStatus.error}`}
                </span>
              ) : (
                <span className="font-mono text-[0.64rem] text-[#5c7491]">
                  Seal vault to initialize H_0
                </span>
              )}
            </div>
            <div className="flex max-h-40 flex-col gap-2 overflow-y-auto">
              {vault?.auditChain.map((entry) => (
                <div
                  key={entry.index}
                  className="rounded-md border border-[#1a2b42] bg-[#060c15] p-2.5 font-mono text-[0.66rem]"
                >
                  <div className="flex items-center justify-between text-[#f2c66d]">
                    <span>
                      H_{entry.index} · {entry.event} (Epoch {entry.epoch})
                    </span>
                    <span className="text-[#2dd4bf]">{entry.signatures.length} Ed25519 sigs</span>
                  </div>
                  <div className="mt-0.5 truncate text-[#6f87a3]">prev: {entry.prevHash}</div>
                  <div className="truncate text-[#c7daf0]">hash: {entry.entryHash}</div>
                </div>
              ))}
            </div>
          </div>
        </section>
      </main>
    </div>
  );
}
