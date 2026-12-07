import {
  ArrowLeft,
  Check,
  ChevronDown,
  Clock,
  Copy,
  Download,
  Eye,
  EyeOff,
  KeyRound,
  Lock,
  Pencil,
  Plus,
  Printer,
  RefreshCw,
  Search,
  ShieldCheck,
  ShieldOff,
  Trash2,
  Unlock,
  Upload,
  Wand2,
  X,
} from "lucide-react";
import { useCallback, useEffect, useMemo, useRef, useState } from "react";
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
import { buildRecoverySheetHtml } from "@/lib/vault/recovery-sheet.ts";
import {
  clearEncryptedVaultLocally,
  loadEncryptedVaultLocally,
  loadVaultPrefs,
  saveEncryptedVaultLocally,
  saveVaultPrefs,
  type AutoLockOptionMs,
} from "@/lib/vault/vault-storage.ts";

const DEFAULT_KEYS = [
  { id: 1, label: "Key 1 · North" },
  { id: 2, label: "Key 2 · East" },
  { id: 3, label: "Key 3 · South" },
  { id: 4, label: "Key 4 · West" },
] as const;

const AUTO_LOCK_OPTIONS: readonly { label: string; ms: AutoLockOptionMs }[] = [
  { label: "1m", ms: 60_000 },
  { label: "3m", ms: 180_000 },
  { label: "5m", ms: 300_000 },
  { label: "Off", ms: 0 },
];

function downloadBlob(filename: string, content: string, mime: string) {
  const blob = new Blob([content], { type: mime });
  const url = URL.createObjectURL(blob);
  const a = document.createElement("a");
  a.href = url;
  a.download = filename;
  a.click();
  URL.revokeObjectURL(url);
}

export function PasswordVaultApp({
  standalone = false,
  backHref,
}: {
  standalone?: boolean;
  backHref?: string;
}) {
  const [keypairs, setKeypairs] = useState<ChartKeypair[]>([]);
  const [selectedIds, setSelectedIds] = useState<number[]>([1, 2, 3]);
  const [corruptChartId, setCorruptChartId] = useState<number | null>(null);
  const [keyPassphrase, setKeyPassphrase] = useState("");

  // Password entries & lock state
  const [entries, setEntries] = useState<PasswordEntry[]>(() => createSampleEntries());
  const [vaultLocked, setVaultLocked] = useState(false);
  const [restoredFromDisk, setRestoredFromDisk] = useState(false);
  const [searchQuery, setSearchQuery] = useState("");
  const [categoryFilter, setCategoryFilter] = useState<PasswordCategory | "All">("All");
  const [revealedIds, setRevealedIds] = useState<Record<string, boolean>>({});

  // Clipboard auto-clear (30s)
  const [copiedKey, setCopiedKey] = useState<string | null>(null);
  const [clipboardSecLeft, setClipboardSecLeft] = useState<number>(0);

  // Auto-lock idle timer
  const [autoLockMs, setAutoLockMs] = useState<AutoLockOptionMs>(() => loadVaultPrefs().autoLockMs);

  // Add login inline form
  const [showAddForm, setShowAddForm] = useState(false);
  const [draftTitle, setDraftTitle] = useState("");
  const [draftUser, setDraftUser] = useState("");
  const [draftPass, setDraftPass] = useState(() => generateStrongPassword(24));
  const [draftUrl, setDraftUrl] = useState("");
  const [draftCat, setDraftCat] = useState<PasswordCategory>("Login");
  const [draftNotes, setDraftNotes] = useState("");

  // Inline edit state
  const [editingId, setEditingId] = useState<string | null>(null);
  const [editTitle, setEditTitle] = useState("");
  const [editUser, setEditUser] = useState("");
  const [editPass, setEditPass] = useState("");
  const [editUrl, setEditUrl] = useState("");
  const [editCat, setEditCat] = useState<PasswordCategory>("Login");
  const [editNotes, setEditNotes] = useState("");

  // Vault & audit state
  const [vault, setVault] = useState<HollowCenterVault | null>(null);
  const [epoch1Snapshot, setEpoch1Snapshot] = useState<HollowCenterVault | null>(null);
  const [auditStatus, setAuditStatus] = useState<AuditVerificationResult | null>(null);
  const [toast, setToast] = useState<{ tone: "ok" | "error" | "info"; text: string } | null>(null);
  const [eventLog, setEventLog] = useState<
    Array<{ tone: "ok" | "error" | "info"; text: string }>
  >([]);
  const [busy, setBusy] = useState(false);

  // Advanced drawer state
  const [advancedOpen, setAdvancedOpen] = useState(false);
  const [rawNote, setRawNote] = useState("");
  const [rawUnlocked, setRawUnlocked] = useState<string | null>(null);

  // Interactive Hollow Center Rule mini-simulator (independent of real vault key selection)
  const [simKeys, setSimKeys] = useState<number[]>([1, 2]);
  const toggleSimKey = (id: number) => {
    setSimKeys((prev) =>
      prev.includes(id) ? prev.filter((x) => x !== id) : [...prev, id].sort((a, b) => a - b),
    );
  };

  const vaultFileRef = useRef<HTMLInputElement>(null);
  const keyFileRef = useRef<HTMLInputElement>(null);

  const notify = useCallback((tone: "ok" | "error" | "info", text: string) => {
    setToast({ tone, text });
    setEventLog((prev) => [{ tone, text }, ...prev].slice(0, 14));
  }, []);

  const clearClipboardNow = useCallback(async () => {
    setClipboardSecLeft(0);
    setCopiedKey(null);
    try {
      await navigator.clipboard.writeText("");
    } catch {
      // Ignore if document is unfocused
    }
  }, []);

  // Boot: check for persisted encrypted vault first; always generate fresh session keys if none imported
  const initFreshSession = useCallback(async (clearDisk = false) => {
    setBusy(true);
    try {
      if (clearDisk) clearEncryptedVaultLocally();
      const kps = await Promise.all(
        DEFAULT_KEYS.map((k) => generateChartKeypair(k.id, k.label)),
      );
      setKeypairs(kps);

      const saved = clearDisk ? null : loadEncryptedVaultLocally();
      if (saved) {
        setVault(saved);
        setEpoch1Snapshot(saved);
        setEntries([]);
        setVaultLocked(true);
        setRestoredFromDisk(true);
        setAuditStatus(await verifyAuditChain(saved));
        setEventLog([
          {
            tone: "info",
            text: `Loaded encrypted on-device vault (Epoch ${saved.policy.epoch}). Import ≥3 matching recovery keys to unlock.`,
          },
        ]);
      } else {
        setVault(null);
        setEpoch1Snapshot(null);
        setAuditStatus(null);
        setCorruptChartId(null);
        setVaultLocked(false);
        setRestoredFromDisk(false);
        setEntries(createSampleEntries());
        setEventLog([
          {
            tone: "info",
            text: "Generated 4 fresh recovery keys (ML-KEM-768 + X25519 · ML-DSA-65 + Ed25519).",
          },
        ]);
      }
    } finally {
      setBusy(false);
    }
  }, []);

  useEffect(() => {
    void initFreshSession(false);
  }, [initFreshSession]);

  // Helper: seal entries into encrypted envelope and persist encrypted-only copy locally
  const sealAndPersist = useCallback(
    async (
      nextEntries: readonly PasswordEntry[],
      kps: readonly ChartKeypair[],
    ): Promise<HollowCenterVault | null> => {
      if (kps.length !== 4) return null;
      const v = await sealVault(
        serializePasswordVault(nextEntries),
        kps.map((k) => k.public),
        { thresholdK: 3, signers: kps },
      );
      setVault(v);
      setEpoch1Snapshot((prev) => prev ?? v);
      setAuditStatus(await verifyAuditChain(v));
      saveEncryptedVaultLocally(v);
      return v;
    },
    [],
  );

  // Lock Vault (seals + clears plaintext + wipes clipboard, drafts & passphrase)
  const handleLockVault = useCallback(
    async (reason?: string) => {
      if (vaultLocked) return;
      setBusy(true);
      try {
        await sealAndPersist(entries, keypairs);
        setEntries([]);
        setRevealedIds({});
        setEditingId(null);
        setShowAddForm(false);
        setDraftPass("");
        setEditPass("");
        setEditNotes("");
        setRawNote("");
        setRawUnlocked(null);
        setKeyPassphrase("");
        setVaultLocked(true);
        void clearClipboardNow();
        notify(
          "ok",
          reason ??
            "Vault locked & saved encrypted locally — passwords cleared from screen.",
        );
      } catch (err) {
        notify("error", err instanceof Error ? err.message : String(err));
      } finally {
        setBusy(false);
      }
    },
    [clearClipboardNow, entries, keypairs, notify, sealAndPersist, vaultLocked],
  );

  // Auto-Lock Idle Timer
  useEffect(() => {
    if (vaultLocked || autoLockMs === 0 || keypairs.length !== 4) return;
    let timer = window.setTimeout(() => {
      void handleLockVault("Auto-locked after inactivity — passwords cleared from screen.");
    }, autoLockMs);

    const resetTimer = () => {
      window.clearTimeout(timer);
      timer = window.setTimeout(() => {
        void handleLockVault("Auto-locked after inactivity — passwords cleared from screen.");
      }, autoLockMs);
    };

    window.addEventListener("pointerdown", resetTimer, { passive: true });
    window.addEventListener("keydown", resetTimer, { passive: true });
    window.addEventListener("touchstart", resetTimer, { passive: true });
    return () => {
      window.clearTimeout(timer);
      window.removeEventListener("pointerdown", resetTimer);
      window.removeEventListener("keydown", resetTimer);
      window.removeEventListener("touchstart", resetTimer);
    };
  }, [autoLockMs, handleLockVault, keypairs.length, vaultLocked]);

  // 30-second Clipboard Auto-Clear countdown
  useEffect(() => {
    if (clipboardSecLeft <= 0) return;
    const id = window.setInterval(() => {
      setClipboardSecLeft((prev) => {
        if (prev <= 1) {
          void clearClipboardNow();
          return 0;
        }
        return prev - 1;
      });
    }, 1000);
    return () => window.clearInterval(id);
  }, [clearClipboardNow, clipboardSecLeft]);

  const matchedKeyIds = useMemo(() => {
    if (!vault) return new Set(keypairs.map((k) => k.public.chartId));
    const set = new Set<number>();
    for (const kp of keypairs) {
      const slot = vault.charts.find((c) => c.chartId === kp.public.chartId);
      if (slot && slot.recipientFp === kp.public.fingerprint) {
        set.add(kp.public.chartId);
      }
    }
    return set;
  }, [keypairs, vault]);

  const toggleKey = (id: number) => {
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
      setClipboardSecLeft(30);
    } catch {
      notify("error", "Clipboard access was blocked by the browser.");
    }
  };

  const handleAddEntry = async () => {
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
    const updated = [next, ...entries];
    setEntries(updated);
    setDraftTitle("");
    setDraftUser("");
    setDraftPass(generateStrongPassword(24));
    setDraftUrl("");
    setDraftNotes("");
    setShowAddForm(false);
    try {
      await sealAndPersist(updated, keypairs);
      notify("ok", `Saved "${next.title}" and encrypted locally.`);
    } catch (err) {
      notify("error", `Saved in memory, but local storage failed: ${err instanceof Error ? err.message : String(err)}`);
    }
  };

  const beginEdit = (item: PasswordEntry) => {
    setEditingId(item.id);
    setEditTitle(item.title);
    setEditUser(item.username);
    setEditPass(item.password);
    setEditUrl(item.url);
    setEditCat(item.category);
    setEditNotes(item.notes);
  };

  const handleSaveEdit = async () => {
    if (!editingId || !editTitle.trim() || !editPass) return;
    const updated = entries.map((e) =>
      e.id === editingId
        ? {
            ...e,
            title: editTitle.trim(),
            username: editUser.trim(),
            password: editPass,
            url: editUrl.trim(),
            category: editCat,
            notes: editNotes.trim(),
            updatedAt: new Date().toISOString(),
          }
        : e,
    );
    setEntries(updated);
    setEditingId(null);
    try {
      await sealAndPersist(updated, keypairs);
      notify("ok", `Updated "${editTitle.trim()}" and re-encrypted locally.`);
    } catch (err) {
      notify("error", `Updated in memory, but local storage failed: ${err instanceof Error ? err.message : String(err)}`);
    }
  };

  const handleDeleteEntry = async (id: string) => {
    const updated = entries.filter((e) => e.id !== id);
    setEntries(updated);
    if (editingId === id) setEditingId(null);
    try {
      await sealAndPersist(updated, keypairs);
    } catch (err) {
      notify("error", `Deleted in memory, but local storage failed: ${err instanceof Error ? err.message : String(err)}`);
    }
  };

  const handleSaveBackup = async () => {
    setBusy(true);
    try {
      const v = vaultLocked && vault ? vault : await sealAndPersist(entries, keypairs);
      if (!v) return;
      downloadBlob(
        `passwords-vault-epoch-${v.policy.epoch}.json`,
        JSON.stringify(v, null, 2),
        "application/json",
      );
      notify("ok", `Encrypted backup saved (Epoch ${v.policy.epoch}).`);
    } catch (err) {
      notify("error", err instanceof Error ? err.message : String(err));
    } finally {
      setBusy(false);
    }
  };

  const handleUnlockVault = async () => {
    if (!vault) return;
    setBusy(true);
    setRawUnlocked(null);
    try {
      const participating = keypairs.filter((k) => selectedIds.includes(k.public.chartId));
      const res = await unsealVault(vault, participating, {
        corruptChartId: corruptChartId ?? undefined,
      });
      const parsed = parsePasswordVault(res.plaintextUtf8);
      if (parsed) {
        setEntries(parsed);
        setVaultLocked(false);
        setRestoredFromDisk(false);
        notify(
          "ok",
          `Unlocked ${parsed.length} saved login${parsed.length === 1 ? "" : "s"} in ${res.elapsedMs}ms.`,
        );
      } else {
        setRawUnlocked(res.plaintextUtf8);
        setAdvancedOpen(true);
        notify("ok", `Unlocked private note in ${res.elapsedMs}ms.`);
      }
    } catch (err) {
      notify("error", err instanceof Error ? err.message : String(err));
    } finally {
      setBusy(false);
    }
  };

  const handleSealRawNote = async () => {
    if (!rawNote.trim() || keypairs.length !== 4) return;
    setBusy(true);
    setRawUnlocked(null);
    try {
      const v = await sealVault(
        rawNote,
        keypairs.map((k) => k.public),
        { thresholdK: 3, signers: keypairs },
      );
      setVault(v);
      setEpoch1Snapshot(v);
      setAuditStatus(await verifyAuditChain(v));
      saveEncryptedVaultLocally(v);
      notify("ok", "Private note locked and saved encrypted locally.");
    } catch (err) {
      notify("error", err instanceof Error ? err.message : String(err));
    } finally {
      setBusy(false);
    }
  };

  const handleRotateKeys = async () => {
    if (!vault || keypairs.length !== 4) return;
    setBusy(true);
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
      saveEncryptedVaultLocally(next);
      setAuditStatus(await verifyAuditChain(next));
      notify("ok", `Keys rotated to Epoch ${next.policy.epoch} without reconstructing the master key.`);
    } catch (err) {
      notify("error", err instanceof Error ? err.message : String(err));
    } finally {
      setBusy(false);
    }
  };

  const handleMixedEpochTest = async () => {
    if (!vault || !epoch1Snapshot || vault.policy.epoch < 2) return;
    setBusy(true);
    try {
      const mixed: HollowCenterVault = {
        ...vault,
        charts: [epoch1Snapshot.charts[0]!, vault.charts[1]!, vault.charts[2]!, vault.charts[3]!],
      };
      await unsealVault(mixed, [keypairs[0]!, keypairs[1]!, keypairs[2]!]);
      notify("error", "Unexpected: mixed-epoch unlock succeeded.");
    } catch (err) {
      notify("ok", `Old-key attack blocked: ${err instanceof Error ? err.message : String(err)}`);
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
        downloadBlob(`key-${kp.public.chartId}.enc.key.json`, JSON.stringify(enc, null, 2), "application/json");
        notify("ok", `Saved password-locked Key ${kp.public.chartId}.`);
      } finally {
        setBusy(false);
      }
    } else {
      downloadBlob(`key-${kp.public.chartId}.key.json`, JSON.stringify(kp, null, 2), "application/json");
      notify("info", `Saved Key ${kp.public.chartId} (add an 8+ char passphrase above to lock key files).`);
    }
  };

  const handlePrintRecoverySheet = async () => {
    if (keypairs.length !== 4) return;
    setBusy(true);
    try {
      const trimmed = keyPassphrase.trim();
      const useEnc = trimmed.length >= 8;
      const cards = await Promise.all(
        keypairs.map(async (kp) => ({
          chartId: kp.public.chartId,
          label: kp.public.label,
          fingerprint: kp.public.fingerprint,
          encrypted: useEnc,
          keyJson: useEnc ? await encryptChartKeypair(kp, trimmed) : kp,
        })),
      );
      const html = buildRecoverySheetHtml({ vault, keyCards: cards });
      downloadBlob("hollow-center-recovery-sheet.html", html, "text/html");
      notify(
        "ok",
        `Downloaded printable 4-Key Recovery Sheet (${useEnc ? "passphrase-locked" : "unencrypted"}).`,
      );
    } finally {
      setBusy(false);
    }
  };

  const handleImportVaultFile = async (file: File | undefined) => {
    if (!file) return;
    try {
      const parsed = JSON.parse(await file.text()) as HollowCenterVault;
      if (parsed?.version !== "hollow-center-v1" || !Array.isArray(parsed.charts)) {
        throw new Error("That file is not a valid vault backup.");
      }
      setVault(parsed);
      setEpoch1Snapshot(parsed);
      saveEncryptedVaultLocally(parsed);
      setEntries([]);
      setVaultLocked(true);
      setRestoredFromDisk(true);
      setAuditStatus(await verifyAuditChain(parsed));
      notify("ok", `Loaded ${file.name}. Pick any 3 matching keys and click Unlock Vault.`);
    } catch (err) {
      notify("error", err instanceof Error ? err.message : String(err));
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
            throw new Error(`${f.name} is passphrase-locked — enter its passphrase first.`);
          }
          loaded.push(await decryptChartKeypair(raw, keyPassphrase.trim()));
        } else if ("public" in raw && "mlkem768SecretKey" in raw) {
          loaded.push(raw);
        } else {
          throw new Error(`${f.name} is not a recognized key file.`);
        }
      }
      setKeypairs((prev) => {
        const map = new Map(prev.map((k) => [k.public.chartId, k]));
        for (const k of loaded) map.set(k.public.chartId, k);
        return Array.from(map.values()).sort((a, b) => a.public.chartId - b.public.chartId);
      });
      setSelectedIds((prev) => {
        const merged = new Set([...prev, ...loaded.map((k) => k.public.chartId)]);
        return Array.from(merged).sort((a, b) => a - b);
      });
      notify("ok", `Imported ${loaded.length} recovery key${loaded.length === 1 ? "" : "s"}.`);
    } catch (err) {
      notify("error", err instanceof Error ? err.message : String(err));
    } finally {
      setBusy(false);
    }
  };

  const handleAutoLockChange = (ms: AutoLockOptionMs) => {
    setAutoLockMs(ms);
    saveVaultPrefs({ autoLockMs: ms });
  };

  return (
    <div className="min-h-screen overflow-x-hidden bg-[#060b13] text-[#e2ecf7] antialiased">
      {/* Hidden File Inputs */}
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

      {/* Calm Top Bar */}
      <header className="sticky top-0 z-20 border-b border-[#192638] bg-[#060b13]/92 backdrop-blur-md">
        <div className="mx-auto flex h-14 max-w-3xl items-center justify-between gap-3 px-4 sm:px-6">
          <div className="flex min-w-0 items-center gap-3">
            {!standalone && backHref ? (
              <a
                href={backHref}
                className="inline-flex h-9 items-center gap-1 rounded-md px-2 text-xs text-[#8ba0b8] transition hover:bg-[#0e1828] hover:text-white"
              >
                <ArrowLeft size={14} />
                <span className="hidden sm:inline">Back</span>
              </a>
            ) : null}
            <h1 className="truncate text-sm font-semibold tracking-tight text-white sm:text-base">
              Password Vault
            </h1>
            <span
              className={`hidden rounded-full px-2 py-0.5 text-[0.68rem] font-medium sm:inline-flex ${
                vaultLocked ? "bg-[#241b09] text-[#f2c66d]" : "bg-[#0a2428] text-[#2dd4bf]"
              }`}
            >
              {vaultLocked ? "Locked" : "Encrypted Local"}
            </span>
          </div>

          <div className="flex shrink-0 items-center gap-2">
            {!vaultLocked ? (
              <button
                type="button"
                disabled={busy || keypairs.length !== 4}
                onClick={() => void handleLockVault()}
                className="inline-flex h-9 items-center gap-1.5 rounded-lg border border-[#f2c66d]/70 bg-[#2b2009] px-3.5 text-xs font-semibold text-[#fde68a] transition hover:bg-[#3a2b0d] disabled:opacity-40"
              >
                <Lock size={14} />
                <span>Lock Vault</span>
              </button>
            ) : (
              <button
                type="button"
                disabled={busy || !vault}
                onClick={() => void handleUnlockVault()}
                className="inline-flex h-9 items-center gap-1.5 rounded-lg border border-[#2dd4bf]/70 bg-[#0b2c30] px-3.5 text-xs font-semibold text-[#99f6e4] transition hover:bg-[#103c42] disabled:opacity-40"
              >
                <Unlock size={14} />
                <span>Unlock ({selectedIds.length}/4)</span>
              </button>
            )}
          </div>
        </div>
      </header>

      {/* Main Single-Column Workspace */}
      <main className="mx-auto flex max-w-3xl flex-col gap-5 px-4 py-6 sm:px-6">
        {/* Quiet Utility Row */}
        <div className="flex flex-wrap items-center justify-between gap-2 text-xs text-[#8ba0b8]">
          <span>Encrypted on this device. Any 3 of your 4 recovery keys unlock your backup.</span>
          <div className="flex items-center gap-3">
            <button
              type="button"
              onClick={() => vaultFileRef.current?.click()}
              className="inline-flex items-center gap-1 text-[#9bb4cf] transition hover:text-white"
            >
              <Upload size={13} />
              <span>Open Vault</span>
            </button>
            <button
              type="button"
              disabled={busy || keypairs.length !== 4}
              onClick={() => void handleSaveBackup()}
              className="inline-flex items-center gap-1 text-[#2dd4bf] transition hover:text-[#99f6e4] disabled:opacity-40"
            >
              <Download size={13} />
              <span>Save Backup</span>
            </button>
          </div>
        </div>

        {/* Clipboard Auto-Clear Countdown Pill */}
        {clipboardSecLeft > 0 ? (
          <div className="flex items-center justify-between gap-3 rounded-lg border border-[#2dd4bf]/35 bg-[#081c20] px-3.5 py-2 text-xs text-[#99f6e4]">
            <span className="inline-flex items-center gap-1.5">
              <Clock size={13} />
              <span>Password copied — clipboard auto-clears in {clipboardSecLeft}s</span>
            </span>
            <button
              type="button"
              onClick={() => void clearClipboardNow()}
              className="rounded px-2 py-0.5 text-[0.7rem] font-medium text-[#2dd4bf] hover:bg-[#0e2d33]"
            >
              Clear now
            </button>
          </div>
        ) : null}

        {/* Single-Line Toast Feedback */}
        {toast ? (
          <div
            className={`flex items-center justify-between gap-3 rounded-lg border px-3.5 py-2.5 text-xs ${
              toast.tone === "error"
                ? "border-[#f87171]/50 bg-[#240d12] text-[#fecaca]"
                : toast.tone === "ok"
                  ? "border-[#2dd4bf]/40 bg-[#081f22] text-[#99f6e4]"
                  : "border-[#22354f] bg-[#0b1422] text-[#cbd5e1]"
            }`}
          >
            <span>{toast.text}</span>
            <button
              type="button"
              onClick={() => setToast(null)}
              className="shrink-0 text-[0.7rem] opacity-70 hover:opacity-100"
            >
              Dismiss
            </button>
          </div>
        ) : null}

        {/* Primary Workspace: Unlocked List OR Calm Locked Card */}
        {vaultLocked ? (
          <section className="flex flex-col items-center gap-5 rounded-xl border border-[#192638] bg-[#0a121f] px-6 py-10 text-center">
            <div className="flex h-12 w-12 items-center justify-center rounded-full border border-[#f2c66d]/45 bg-[#241b09] text-[#f2c66d]">
              <Lock size={22} />
            </div>
            <div className="max-w-md space-y-1.5">
              <h2 className="text-lg font-semibold text-white">Vault is locked</h2>
              <p className="text-xs leading-relaxed text-[#8ba0b8]">
                {restoredFromDisk && matchedKeyIds.size < 3
                  ? `An encrypted backup (Epoch ${vault?.policy.epoch ?? 1}) was restored from this device. Import at least 3 matching recovery key files to unlock, or start a fresh vault.`
                  : "Your passwords have been cleared from memory. Select any 3 of 4 recovery keys below to unlock them."}
              </p>
            </div>

            {/* Compact 4-Key Quorum Strip */}
            <div className="grid w-full max-w-md grid-cols-2 gap-2 sm:grid-cols-4">
              {keypairs.map((kp) => {
                const id = kp.public.chartId;
                const active = selectedIds.includes(id);
                const matched = matchedKeyIds.has(id);
                return (
                  <button
                    key={id}
                    type="button"
                    onClick={() => toggleKey(id)}
                    className={`h-10 rounded-lg border px-3 text-xs font-medium transition ${
                      active
                        ? matched
                          ? "border-[#2dd4bf]/65 bg-[#0b272b] text-[#99f6e4]"
                          : "border-[#f2c66d]/55 bg-[#221909] text-[#fde68a]"
                        : "border-[#1d2e45] bg-[#070e18] text-[#6f87a3] hover:text-[#cbd5e1]"
                    }`}
                  >
                    Key {id} {active ? "✓" : ""}
                  </button>
                );
              })}
            </div>

            {restoredFromDisk && matchedKeyIds.size < 3 ? (
              <input
                type="password"
                value={keyPassphrase}
                onChange={(e) => setKeyPassphrase(e.target.value)}
                placeholder="Keyfile passphrase (if importing .enc.key.json)"
                aria-label="Keyfile passphrase for locked recovery import"
                className="h-9 w-full max-w-md rounded-lg border border-[#1e314a] bg-[#060c16] px-3 text-xs text-white placeholder:text-[#5c7491] focus:border-[#2dd4bf] focus:outline-none"
              />
            ) : null}

            <div className="flex flex-wrap items-center justify-center gap-2.5">
              <button
                type="button"
                disabled={busy || !vault}
                onClick={() => void handleUnlockVault()}
                className="inline-flex h-10 items-center gap-2 rounded-lg border border-[#2dd4bf]/75 bg-[#0b2c30] px-6 text-xs font-semibold text-[#99f6e4] transition hover:bg-[#103c42] disabled:opacity-40"
              >
                <Unlock size={15} />
                <span>Unlock Vault ({selectedIds.length} of 4 keys)</span>
              </button>

              {restoredFromDisk && matchedKeyIds.size < 3 ? (
                <>
                  <button
                    type="button"
                    onClick={() => keyFileRef.current?.click()}
                    className="inline-flex h-10 items-center gap-1.5 rounded-lg border border-[#243854] bg-[#0c1624] px-4 text-xs text-[#cbd5e1] hover:border-[#2dd4bf]/60 hover:text-white"
                  >
                    <KeyRound size={14} />
                    <span>Import Keys</span>
                  </button>
                  <button
                    type="button"
                    onClick={() => void initFreshSession(true)}
                    className="h-10 rounded-lg px-3 text-xs text-[#8ba0b8] hover:text-[#fca5a5]"
                  >
                    Start Fresh Vault
                  </button>
                </>
              ) : null}
            </div>
          </section>
        ) : (
          <section className="flex flex-col gap-3">
            {/* Search + Add Login Bar */}
            <div className="flex items-center gap-2">
              <div className="relative min-w-0 flex-1">
                <Search
                  size={15}
                  className="pointer-events-none absolute left-3.5 top-1/2 -translate-y-1/2 text-[#5c7491]"
                />
                <input
                  type="text"
                  value={searchQuery}
                  onChange={(e) => setSearchQuery(e.target.value)}
                  placeholder="Search logins…"
                  className="h-10 w-full min-w-0 rounded-lg border border-[#192638] bg-[#0a121f] pl-10 pr-3 text-sm text-white placeholder:text-[#5c7491] focus:border-[#2dd4bf] focus:outline-none"
                />
              </div>
              <button
                type="button"
                onClick={() => setShowAddForm((v) => !v)}
                className="inline-flex h-10 shrink-0 items-center gap-1.5 rounded-lg border border-[#2dd4bf]/60 bg-[#082428] px-3.5 text-xs font-semibold text-[#99f6e4] transition hover:bg-[#0d353b]"
              >
                <Plus size={15} />
                <span>Add Login</span>
              </button>
            </div>

            {/* Quiet Category Filter Pills */}
            <div className="flex flex-wrap gap-1.5">
              {(["All", ...PASSWORD_CATEGORIES] as const).map((cat) => (
                <button
                  key={cat}
                  type="button"
                  onClick={() => setCategoryFilter(cat)}
                  className={`rounded-full px-3 py-1 text-xs transition ${
                    categoryFilter === cat
                      ? "bg-[#112736] text-[#99f6e4]"
                      : "text-[#7c92ab] hover:bg-[#0c1626] hover:text-white"
                  }`}
                >
                  {cat}
                </button>
              ))}
            </div>

            {/* Add Login Inline Form */}
            {showAddForm ? (
              <div className="rounded-xl border border-[#2dd4bf]/40 bg-[#0a1624] p-4">
                <div className="mb-3 text-xs font-semibold text-[#99f6e4]">New Login</div>
                <div className="grid gap-2.5 sm:grid-cols-2">
                  <input
                    type="text"
                    placeholder="Title (e.g. Apple Recovery Key)"
                    value={draftTitle}
                    onChange={(e) => setDraftTitle(e.target.value)}
                    className="h-10 w-full min-w-0 rounded-lg border border-[#1e314a] bg-[#060c16] px-3 text-xs text-white focus:border-[#2dd4bf] focus:outline-none"
                  />
                  <input
                    type="text"
                    placeholder="Username or email"
                    value={draftUser}
                    onChange={(e) => setDraftUser(e.target.value)}
                    className="h-10 w-full min-w-0 rounded-lg border border-[#1e314a] bg-[#060c16] px-3 text-xs text-white focus:border-[#2dd4bf] focus:outline-none"
                  />
                  <div className="flex gap-1.5 sm:col-span-2">
                    <input
                      type="text"
                      placeholder="Password or recovery code"
                      value={draftPass}
                      onChange={(e) => setDraftPass(e.target.value)}
                      className="h-10 min-w-0 flex-1 rounded-lg border border-[#1e314a] bg-[#060c16] px-3 font-mono text-xs text-[#99f6e4] focus:border-[#2dd4bf] focus:outline-none"
                    />
                    <button
                      type="button"
                      onClick={() => setDraftPass(generateStrongPassword(24))}
                      className="inline-flex h-10 shrink-0 items-center gap-1 rounded-lg border border-[#f2c66d]/55 bg-[#241b09] px-3 text-xs text-[#fde68a] hover:bg-[#33260c]"
                    >
                      <Wand2 size={13} />
                      <span>Generate</span>
                    </button>
                  </div>
                  <select
                    value={draftCat}
                    onChange={(e) => setDraftCat(e.target.value as PasswordCategory)}
                    className="h-10 w-full rounded-lg border border-[#1e314a] bg-[#060c16] px-3 text-xs text-white focus:border-[#2dd4bf] focus:outline-none"
                  >
                    {PASSWORD_CATEGORIES.map((c) => (
                      <option key={c} value={c}>
                        {c}
                      </option>
                    ))}
                  </select>
                  <input
                    type="text"
                    placeholder="Website URL (optional)"
                    value={draftUrl}
                    onChange={(e) => setDraftUrl(e.target.value)}
                    className="h-10 w-full min-w-0 rounded-lg border border-[#1e314a] bg-[#060c16] px-3 text-xs text-white focus:border-[#2dd4bf] focus:outline-none"
                  />
                  <input
                    type="text"
                    placeholder="Notes (optional)"
                    value={draftNotes}
                    onChange={(e) => setDraftNotes(e.target.value)}
                    className="h-10 w-full min-w-0 rounded-lg border border-[#1e314a] bg-[#060c16] px-3 text-xs text-white sm:col-span-2 focus:border-[#2dd4bf] focus:outline-none"
                  />
                </div>
                <div className="mt-3 flex justify-end gap-2">
                  <button
                    type="button"
                    onClick={() => setShowAddForm(false)}
                    className="h-9 rounded-lg px-3 text-xs text-[#8ba0b8] hover:text-white"
                  >
                    Cancel
                  </button>
                  <button
                    type="button"
                    onClick={() => void handleAddEntry()}
                    className="h-9 rounded-lg border border-[#2dd4bf]/70 bg-[#0b2c30] px-4 text-xs font-semibold text-[#99f6e4] hover:bg-[#103c42]"
                  >
                    Save Login
                  </button>
                </div>
              </div>
            ) : null}

            {/* Clean Single-Card Password List with Inline Edit */}
            <div className="divide-y divide-[#162234] rounded-xl border border-[#192638] bg-[#0a121f]">
              {filteredEntries.map((item) => {
                const isEditing = editingId === item.id;
                const revealed = Boolean(revealedIds[item.id]);
                const copied = copiedKey === item.id;

                if (isEditing) {
                  return (
                    <div key={item.id} className="space-y-2.5 bg-[#0a1624] p-4">
                      <div className="flex items-center justify-between">
                        <span className="text-xs font-semibold text-[#99f6e4]">Edit Login</span>
                        <button
                          type="button"
                          onClick={() => setEditingId(null)}
                          className="rounded p-1 text-[#8ba0b8] hover:text-white"
                        >
                          <X size={14} />
                        </button>
                      </div>
                      <div className="grid gap-2 sm:grid-cols-2">
                        <input
                          type="text"
                          value={editTitle}
                          onChange={(e) => setEditTitle(e.target.value)}
                          placeholder="Title"
                          className="h-9 w-full min-w-0 rounded-lg border border-[#1e314a] bg-[#060c16] px-3 text-xs text-white focus:border-[#2dd4bf] focus:outline-none"
                        />
                        <input
                          type="text"
                          value={editUser}
                          onChange={(e) => setEditUser(e.target.value)}
                          placeholder="Username or email"
                          className="h-9 w-full min-w-0 rounded-lg border border-[#1e314a] bg-[#060c16] px-3 text-xs text-white focus:border-[#2dd4bf] focus:outline-none"
                        />
                        <div className="flex gap-1.5 sm:col-span-2">
                          <input
                            type="text"
                            value={editPass}
                            onChange={(e) => setEditPass(e.target.value)}
                            className="h-9 min-w-0 flex-1 rounded-lg border border-[#1e314a] bg-[#060c16] px-3 font-mono text-xs text-[#99f6e4] focus:border-[#2dd4bf] focus:outline-none"
                          />
                          <button
                            type="button"
                            onClick={() => setEditPass(generateStrongPassword(24))}
                            className="inline-flex h-9 shrink-0 items-center gap-1 rounded-lg border border-[#f2c66d]/55 bg-[#241b09] px-2.5 text-xs text-[#fde68a]"
                          >
                            <Wand2 size={12} />
                            <span>Generate</span>
                          </button>
                        </div>
                        <select
                          value={editCat}
                          onChange={(e) => setEditCat(e.target.value as PasswordCategory)}
                          className="h-9 w-full rounded-lg border border-[#1e314a] bg-[#060c16] px-3 text-xs text-white focus:border-[#2dd4bf] focus:outline-none"
                        >
                          {PASSWORD_CATEGORIES.map((c) => (
                            <option key={c} value={c}>
                              {c}
                            </option>
                          ))}
                        </select>
                        <input
                          type="text"
                          value={editUrl}
                          onChange={(e) => setEditUrl(e.target.value)}
                          placeholder="Website URL (optional)"
                          className="h-9 w-full min-w-0 rounded-lg border border-[#1e314a] bg-[#060c16] px-3 text-xs text-white focus:border-[#2dd4bf] focus:outline-none"
                        />
                        <input
                          type="text"
                          value={editNotes}
                          onChange={(e) => setEditNotes(e.target.value)}
                          placeholder="Notes (optional)"
                          className="h-9 w-full min-w-0 rounded-lg border border-[#1e314a] bg-[#060c16] px-3 text-xs text-white sm:col-span-2 focus:border-[#2dd4bf] focus:outline-none"
                        />
                      </div>
                      <div className="flex justify-end gap-2">
                        <button
                          type="button"
                          onClick={() => setEditingId(null)}
                          className="h-8 rounded-lg px-3 text-xs text-[#8ba0b8] hover:text-white"
                        >
                          Cancel
                        </button>
                        <button
                          type="button"
                          onClick={() => void handleSaveEdit()}
                          className="h-8 rounded-lg border border-[#2dd4bf]/70 bg-[#0b2c30] px-4 text-xs font-semibold text-[#99f6e4]"
                        >
                          Save Changes
                        </button>
                      </div>
                    </div>
                  );
                }

                return (
                  <div
                    key={item.id}
                    className="flex flex-col gap-2 px-4 py-3.5 sm:flex-row sm:items-center sm:justify-between sm:gap-4"
                  >
                    <div className="min-w-0 flex-1">
                      <div className="flex items-center gap-2">
                        <span className="truncate text-sm font-medium text-white">
                          {item.title}
                        </span>
                        <span className="shrink-0 rounded-full bg-[#101c2d] px-2 py-0.5 text-[0.64rem] text-[#8ba0b8]">
                          {item.category}
                        </span>
                      </div>
                      <div className="mt-0.5 flex flex-wrap items-center gap-x-3 gap-y-0.5 text-xs text-[#7c92ab]">
                        {item.username ? <span className="truncate">{item.username}</span> : null}
                        <span className="font-mono text-[#99f6e4]/90">
                          {revealed ? item.password : "••••••••••••"}
                        </span>
                      </div>
                    </div>

                    <div className="flex shrink-0 items-center gap-1">
                      <button
                        type="button"
                        onClick={() =>
                          setRevealedIds((prev) => ({ ...prev, [item.id]: !prev[item.id] }))
                        }
                        title={revealed ? "Hide password" : "Show password"}
                        className="inline-flex h-10 w-10 items-center justify-center rounded-lg text-[#8ba0b8] transition hover:bg-[#122033] hover:text-white"
                      >
                        {revealed ? <EyeOff size={16} /> : <Eye size={16} />}
                      </button>
                      <button
                        type="button"
                        onClick={() => void handleCopy(item.id, item.password)}
                        title="Copy password (auto-clears in 30s)"
                        className="inline-flex h-10 items-center gap-1.5 rounded-lg px-3 text-xs font-medium text-[#cbd5e1] transition hover:bg-[#122033] hover:text-white"
                      >
                        {copied ? (
                          <>
                            <Check size={15} className="text-[#2dd4bf]" />
                            <span className="text-[#2dd4bf]">Copied</span>
                          </>
                        ) : (
                          <>
                            <Copy size={15} />
                            <span>Copy</span>
                          </>
                        )}
                      </button>
                      <button
                        type="button"
                        onClick={() => beginEdit(item)}
                        title="Edit login"
                        className="inline-flex h-10 w-10 items-center justify-center rounded-lg text-[#8ba0b8] transition hover:bg-[#122033] hover:text-white"
                      >
                        <Pencil size={15} />
                      </button>
                      <button
                        type="button"
                        onClick={() => void handleDeleteEntry(item.id)}
                        title="Delete login"
                        className="inline-flex h-10 w-10 items-center justify-center rounded-lg text-[#6f87a3] transition hover:bg-[#2a1116] hover:text-[#fca5a5]"
                      >
                        <Trash2 size={15} />
                      </button>
                    </div>
                  </div>
                );
              })}

              {filteredEntries.length === 0 ? (
                <div className="px-4 py-10 text-center text-xs text-[#6f87a3]">
                  No matches yet — click “Add Login” to save one.
                </div>
              ) : null}
            </div>
          </section>
        )}

        {/* Interactive 2-of-4 vs 3-of-4 Hollow Center Rule Mini-Simulator */}
        <section
          aria-label="Try the Hollow Center Rule (2-of-4 vs 3-of-4)"
          className="rounded-xl border border-[#192638] bg-[#08101c] px-4 py-3.5"
        >
          <div className="flex flex-col gap-3 sm:flex-row sm:items-center sm:justify-between">
            <div className="min-w-0">
              <div className="flex items-center gap-2 text-xs font-semibold text-white">
                <KeyRound size={14} className="shrink-0 text-[#f2c66d]" />
                <span>Try the Hollow Center Rule (2-of-4 vs 3-of-4)</span>
              </div>
              <p className="mt-0.5 text-[0.72rem] text-[#7c92ab]">
                Toggle recovery keys to test a 2-key heist versus a 3-key quorum.
              </p>
            </div>
            <div className="grid grid-cols-4 gap-1.5 sm:flex sm:shrink-0">
              {[1, 2, 3, 4].map((id) => {
                const active = simKeys.includes(id);
                const reached = simKeys.length >= 3;
                return (
                  <button
                    key={id}
                    type="button"
                    aria-pressed={active}
                    onClick={() => toggleSimKey(id)}
                    className={`h-8 rounded-lg border px-2.5 text-[0.72rem] font-medium transition ${
                      active
                        ? reached
                          ? "border-[#2dd4bf]/70 bg-[#0b2c30] text-[#99f6e4] shadow-[0_0_12px_rgba(45,212,191,0.18)]"
                          : "border-[#f87171]/60 bg-[#2a1016] text-[#fecaca]"
                        : "border-[#1d2e45] bg-[#060c16] text-[#6f87a3] hover:border-[#324a68] hover:text-[#cbd5e1]"
                    }`}
                  >
                    Key {id}
                  </button>
                );
              })}
            </div>
          </div>

          <div
            role="status"
            aria-live="polite"
            className={`mt-3 flex items-center gap-2 rounded-lg border px-3 py-2 text-xs font-medium transition-colors ${
              simKeys.length >= 3
                ? "border-[#2dd4bf]/50 bg-gradient-to-r from-[#082428] via-[#0c2627] to-[#231b0a] text-[#99f6e4]"
                : "border-[#f87171]/45 bg-[#220c11] text-[#fca5a5]"
            }`}
          >
            {simKeys.length >= 3 ? (
              <>
                <Unlock size={14} className="shrink-0 text-[#f2c66d]" />
                <span>
                  <strong className="font-semibold text-[#fde68a]">Quorum Reached</strong> ·{" "}
                  {simKeys.length}/4 unlocks without any master key
                </span>
              </>
            ) : (
              <>
                <Lock size={14} className="shrink-0 text-[#f87171]" />
                <span>
                  <strong className="font-semibold text-[#fecaca]">Locked</strong> ·{" "}
                  {simKeys.length}/4 reveals zero bits (Hollow Center holds)
                </span>
              </>
            )}
          </div>
        </section>

        {/* Collapsed-by-Default Recovery Keys & Security Details Drawer */}
        <details
          open={advancedOpen}
          onToggle={(e) => setAdvancedOpen(e.currentTarget.open)}
          className="rounded-xl border border-[#192638] bg-[#080f1a]"
        >
          <summary className="flex cursor-pointer list-none items-center justify-between px-4 py-3 text-xs font-medium text-[#9bb4cf] transition hover:text-white">
            <span className="inline-flex items-center gap-2">
              <ShieldCheck size={15} className="text-[#2dd4bf]" />
              <span>Recovery Keys &amp; Security Details</span>
              <span className="hidden text-[#5c7491] sm:inline">
                (auto-lock, 3-of-4 keys, printable sheet, rotation &amp; audit log)
              </span>
            </span>
            <ChevronDown
              size={15}
              className={`transition-transform ${advancedOpen ? "rotate-180" : ""}`}
            />
          </summary>

          <div className="flex flex-col gap-5 border-t border-[#162234] p-4 text-xs">
            {/* Auto-Lock Timer Setting */}
            <div className="flex flex-wrap items-center justify-between gap-2">
              <div className="flex items-center gap-2 font-semibold text-white">
                <Clock size={14} className="text-[#2dd4bf]" />
                <span>Auto-Lock Idle Timer</span>
              </div>
              <div className="flex items-center gap-1">
                {AUTO_LOCK_OPTIONS.map((opt) => (
                  <button
                    key={opt.label}
                    type="button"
                    onClick={() => handleAutoLockChange(opt.ms)}
                    className={`rounded-md border px-2.5 py-1 text-[0.7rem] font-medium transition ${
                      autoLockMs === opt.ms
                        ? "border-[#2dd4bf]/65 bg-[#0b272b] text-[#99f6e4]"
                        : "border-[#1d2e45] bg-[#070e18] text-[#7c92ab] hover:text-white"
                    }`}
                  >
                    {opt.label}
                  </button>
                ))}
              </div>
            </div>

            {/* A · Recovery Keys Management */}
            <div className="space-y-3 border-t border-[#162234] pt-4">
              <div className="flex flex-wrap items-center justify-between gap-2">
                <div className="font-semibold text-white">
                  4 Recovery Keys (Any 3 unlock · Selected: {selectedIds.length} of 4)
                </div>
                <div className="flex flex-wrap items-center gap-2">
                  <button
                    type="button"
                    disabled={busy || keypairs.length !== 4}
                    onClick={() => void handlePrintRecoverySheet()}
                    className="inline-flex h-8 items-center gap-1 rounded-md border border-[#f2c66d]/55 bg-[#241b09] px-2.5 text-[#fde68a] hover:bg-[#33260c]"
                  >
                    <Printer size={12} />
                    <span>Printable Recovery Sheet</span>
                  </button>
                  <button
                    type="button"
                    onClick={() => keyFileRef.current?.click()}
                    className="inline-flex h-8 items-center gap-1 rounded-md border border-[#22354f] bg-[#0c1624] px-2.5 text-[#cbd5e1] hover:border-[#2dd4bf]/60 hover:text-white"
                  >
                    <KeyRound size={12} />
                    <span>Import Key</span>
                  </button>
                  <button
                    type="button"
                    disabled={busy}
                    onClick={() => void initFreshSession(true)}
                    className="h-8 rounded-md border border-[#22354f] bg-[#0c1624] px-2.5 text-[#8ba0b8] hover:text-white"
                  >
                    Reset Vault
                  </button>
                </div>
              </div>

              <input
                type="password"
                value={keyPassphrase}
                onChange={(e) => setKeyPassphrase(e.target.value)}
                placeholder="Optional passphrase (8+ chars) to encrypt/decrypt saved key files"
                className="h-9 w-full rounded-lg border border-[#1e314a] bg-[#060c16] px-3 text-xs text-white placeholder:text-[#5c7491] focus:border-[#2dd4bf] focus:outline-none"
              />

              <div className="grid gap-2.5 sm:grid-cols-2">
                {keypairs.map((kp) => {
                  const id = kp.public.chartId;
                  const active = selectedIds.includes(id);
                  const corrupted = corruptChartId === id;
                  return (
                    <div
                      key={id}
                      className={`flex flex-col gap-2 rounded-lg border p-3 ${
                        corrupted
                          ? "border-[#f87171]/60 bg-[#220d12]/70"
                          : active
                            ? "border-[#2dd4bf]/45 bg-[#0a1b22]"
                            : "border-[#1a283c] bg-[#070e18]"
                      }`}
                    >
                      <div className="flex items-center justify-between">
                        <div>
                          <div className="font-medium text-white">{kp.public.label}</div>
                          <div className="font-mono text-[0.62rem] text-[#6f87a3]">
                            fp: {kp.public.fingerprint}
                          </div>
                        </div>
                        <button
                          type="button"
                          onClick={() => toggleKey(id)}
                          className={`rounded px-2 py-1 text-[0.68rem] font-medium ${
                            active
                              ? "bg-[#11373c] text-[#99f6e4]"
                              : "bg-[#121c2c] text-[#7c92ab]"
                          }`}
                        >
                          {active ? "Active" : "Off"}
                        </button>
                      </div>
                      <div className="flex items-center justify-between gap-2 pt-1">
                        <button
                          type="button"
                          onClick={() => setCorruptChartId((c) => (c === id ? null : id))}
                          className="text-[0.68rem] text-[#8ba0b8] hover:text-[#fca5a5]"
                        >
                          {corrupted ? "Corrupted (δg ≠ 1)" : "Simulate Defect"}
                        </button>
                        <button
                          type="button"
                          disabled={busy}
                          onClick={() => void handleExportKey(kp)}
                          className="rounded border border-[#243854] bg-[#0c1624] px-2.5 py-1 text-[0.68rem] text-[#cbd5e1] hover:border-[#2dd4bf]/60 hover:text-white"
                        >
                          {keyPassphrase.trim().length >= 8 ? "Save Locked Key" : "Save Key"}
                        </button>
                      </div>
                    </div>
                  );
                })}
              </div>
            </div>

            {/* B · Key Rotation & Security Tests */}
            <div className="space-y-2 border-t border-[#162234] pt-4">
              <div className="font-semibold text-white">Key Rotation &amp; Security Tests</div>
              <div className="flex flex-wrap gap-2">
                <button
                  type="button"
                  disabled={busy || !vault}
                  onClick={() => void handleRotateKeys()}
                  className="inline-flex h-8 items-center gap-1.5 rounded-md border border-[#2dd4bf]/50 bg-[#082428] px-3 text-[#99f6e4] hover:bg-[#0d353b] disabled:opacity-40"
                >
                  <RefreshCw size={12} />
                  <span>
                    Rotate Keys {vault ? `(Epoch ${vault.policy.epoch} → ${vault.policy.epoch + 1})` : ""}
                  </span>
                </button>
                {vault && vault.policy.epoch >= 2 ? (
                  <button
                    type="button"
                    disabled={busy}
                    onClick={() => void handleMixedEpochTest()}
                    className="inline-flex h-8 items-center gap-1.5 rounded-md border border-[#f87171]/50 bg-[#290f14] px-3 text-[#fecaca] hover:bg-[#3a151c]"
                  >
                    <ShieldOff size={12} />
                    <span>Test Old-Key Attack</span>
                  </button>
                ) : null}
              </div>
              <div className="space-y-1 font-mono text-[0.65rem] text-[#6f87a3]">
                <div>
                  Key establishment: ML-KEM-768 + X25519 (hybrid PQ) · Payload: AES-256-GCM ·
                  Keyfiles: PBKDF2-SHA512 (600k)
                </div>
                <div>
                  Audit signatures: ML-DSA-65 + Ed25519 (hybrid PQ, pinned to registered keys &amp;
                  enforced on unlock) · Threshold: 3-of-4 GF(2⁸) Shamir
                </div>
              </div>
            </div>

            {/* C · Private Note Quick-Encrypt */}
            <div className="space-y-2 border-t border-[#162234] pt-4">
              <div className="font-semibold text-white">Lock a Private Note (Raw Text)</div>
              <div className="flex gap-2">
                <input
                  type="text"
                  value={rawNote}
                  onChange={(e) => setRawNote(e.target.value)}
                  placeholder="Enter any raw note to seal directly…"
                  className="h-9 min-w-0 flex-1 rounded-lg border border-[#1e314a] bg-[#060c16] px-3 text-xs text-white focus:border-[#2dd4bf] focus:outline-none"
                />
                <button
                  type="button"
                  disabled={busy || !rawNote.trim()}
                  onClick={() => void handleSealRawNote()}
                  className="h-9 shrink-0 rounded-lg border border-[#f2c66d]/60 bg-[#241b09] px-3 text-xs font-medium text-[#fde68a] disabled:opacity-40"
                >
                  Lock Note
                </button>
              </div>
              {rawUnlocked !== null ? (
                <div className="rounded-md border border-[#2dd4bf]/40 bg-[#072022] p-2.5 font-mono text-xs text-[#99f6e4]">
                  Unlocked note: {rawUnlocked}
                </div>
              ) : null}
            </div>

            {/* D · Audit Chain & Activity Log */}
            <div className="grid gap-3 border-t border-[#162234] pt-4 sm:grid-cols-2">
              <div>
                <div className="mb-1.5 font-semibold text-[#9bb4cf]">Activity Log</div>
                <div className="max-h-32 space-y-1 overflow-y-auto rounded-lg border border-[#162234] bg-[#050a12] p-2.5 font-mono text-[0.64rem] text-[#8ba0b8]">
                  {eventLog.map((e, i) => (
                    <div
                      key={i}
                      className={
                        e.tone === "error"
                          ? "text-[#fca5a5]"
                          : e.tone === "ok"
                            ? "text-[#99f6e4]"
                            : undefined
                      }
                    >
                      {e.text}
                    </div>
                  ))}
                </div>
              </div>
              <div>
                <div className="mb-1.5 flex items-center justify-between font-semibold text-[#9bb4cf]">
                  <span>Pairwise Audit Chain</span>
                  {auditStatus ? (
                    <span className="font-mono text-[0.62rem] text-[#2dd4bf]">
                      {auditStatus.valid ? `Verified (${auditStatus.checkedTransitions})` : "Invalid"}
                    </span>
                  ) : null}
                </div>
                <div className="max-h-32 space-y-1.5 overflow-y-auto rounded-lg border border-[#162234] bg-[#050a12] p-2.5 font-mono text-[0.62rem] text-[#6f87a3]">
                  {vault?.auditChain.length ? (
                    vault.auditChain.map((c) => (
                      <div key={c.index}>
                        <span className="text-[#f2c66d]">
                          H_{c.index} · {c.event} (E{c.epoch})
                        </span>
                        <div className="truncate">{c.entryHash}</div>
                      </div>
                    ))
                  ) : (
                    <div>Lock or save the vault to record the first signed audit link.</div>
                  )}
                </div>
              </div>
            </div>
          </div>
        </details>
      </main>
    </div>
  );
}
