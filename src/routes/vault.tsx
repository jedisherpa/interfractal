import { createFileRoute } from "@tanstack/react-router";
import {
  AlertTriangle,
  ArrowLeft,
  CheckCircle2,
  Download,
  KeyRound,
  Lock,
  RefreshCw,
  ShieldCheck,
  ShieldOff,
  Unlock,
} from "lucide-react";
import { useEffect, useState } from "react";
import {
  applyLocalRefreshDeltas,
  createLocalRefreshDeltas,
  encryptChartKeypair,
  finalizeDistributedRefresh,
  generateChartKeypair,
  sealVault,
  unsealVault,
  verifyAuditChain,
  type AuditVerificationResult,
  type ChartKeypair,
  type HollowCenterVault,
} from "@/lib/vault/hollow-center-vault.ts";

export const Route = createFileRoute("/vault")({
  component: HollowCenterVaultPage,
});

const DEFAULT_CHARTS = [
  { id: 1, label: "North · Rationalist" },
  { id: 2, label: "East · Skeptic" },
  { id: 3, label: "South · Ethicist" },
  { id: 4, label: "West · Synthesizer" },
] as const;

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
  const [keypairs, setKeypairs] = useState<ChartKeypair[]>([]);
  const [selectedIds, setSelectedIds] = useState<number[]>([1, 2, 3]);
  const [corruptChartId, setCorruptChartId] = useState<number | null>(null);
  const [secretInput, setSecretInput] = useState(
    "The center stays hollow (⋀⁴ = ∅); coherence lives in the seams. Return is never a reset.",
  );
  const [vault, setVault] = useState<HollowCenterVault | null>(null);
  const [epoch1Snapshot, setEpoch1Snapshot] = useState<HollowCenterVault | null>(null);
  const [auditStatus, setAuditStatus] = useState<AuditVerificationResult | null>(null);
  const [statusLog, setStatusLog] = useState<
    Array<{ tone: "ok" | "error" | "info"; text: string }>
  >([]);
  const [decryptedOutput, setDecryptedOutput] = useState<string | null>(null);
  const [busy, setBusy] = useState(false);

  const pushLog = (tone: "ok" | "error" | "info", text: string) => {
    setStatusLog((prev) => [{ tone, text }, ...prev].slice(0, 10));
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

  const handleSeal = async () => {
    if (keypairs.length !== 4) return;
    setBusy(true);
    setDecryptedOutput(null);
    try {
      const v = await sealVault(
        secretInput,
        keypairs.map((k) => k.public),
        { thresholdK: 3, signers: keypairs },
      );
      setVault(v);
      setEpoch1Snapshot(v);
      const audit = await verifyAuditChain(v);
      setAuditStatus(audit);
      pushLog(
        "ok",
        `Sealed vault ${v.vaultId.slice(0, 8)}… (Epoch 1, 3-of-4) with ML-KEM-768 + X25519 + AES-256-GCM. DEK zeroized.`,
      );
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
      setDecryptedOutput(res.plaintextUtf8);
      pushLog(
        "ok",
        `Unsealed in ${res.elapsedMs}ms using Charts [${res.participatingChartIds.join(", ")}] (Epoch ${vault.policy.epoch}). DEK zeroized.`,
      );
    } catch (err) {
      pushLog("error", err instanceof Error ? err.message : String(err));
    } finally {
      setBusy(false);
    }
  };

  const [keyPassphrase, setKeyPassphrase] = useState("");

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
      pushLog("info", `Exported Chart ${kp.public.chartId} raw .key.json (set ≥8-char passphrase to encrypt at rest).`);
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

  return (
    <div className="min-h-screen bg-[#060b13] text-[#e2ecf7] antialiased">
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
                Hollow Center Post-Quantum Vault Prototype
              </h1>
            </div>
          </div>

          <div className="flex flex-wrap items-center gap-2">
            <button
              type="button"
              disabled={busy}
              onClick={() => void initKeys()}
              className="inline-flex items-center gap-1.5 rounded-md border border-[#263c59] bg-[#0f1a2b] px-3 py-1.5 font-mono text-xs text-[#c7daf0] transition hover:border-[#2dd4bf]/60 hover:text-white disabled:opacity-50"
            >
              <KeyRound size={13} />
              <span>Regenerate 4 Charts</span>
            </button>
            {vault ? (
              <button
                type="button"
                onClick={() => downloadJson(`hollow-vault-epoch-${vault.policy.epoch}.json`, vault)}
                className="inline-flex items-center gap-1.5 rounded-md border border-[#2dd4bf]/60 bg-[#082428] px-3 py-1.5 font-mono text-xs text-[#99f6e4] transition hover:bg-[#0d353b]"
              >
                <Download size={13} />
                <span>Download vault.json (CLI-compatible)</span>
              </button>
            ) : null}
          </div>
        </div>
      </header>

      <main className="mx-auto flex max-w-6xl flex-col gap-5 px-4 py-6">
        {/* Epistemic / Security Notice */}
        <div className="flex flex-wrap items-start justify-between gap-3 rounded-lg border border-[#f2c66d]/35 bg-[#191308]/80 px-4 py-3 text-xs text-[#fde68a]">
          <div className="flex items-start gap-2.5">
            <AlertTriangle size={16} className="mt-0.5 shrink-0 text-[#f2c66d]" />
            <div>
              <span className="font-mono font-semibold uppercase tracking-wider">
                DEC-GATE-01 · Prototype Boundary:
              </span>{" "}
              Runs real audited primitives locally in your browser (
              <code>@noble/post-quantum</code> ML-KEM-768, <code>@noble/curves</code> X25519 &amp;
              Ed25519, Web Crypto AES-256-GCM, and exact GF(2⁸) Shamir). All 4 Chart keys live in
              browser memory here for interactive testing—use separate devices/CLI keyfiles for real
              custody.
            </div>
          </div>
        </div>

        {/* 4 Independent Charts Grid */}
        <section>
          <div className="mb-2.5 flex flex-wrap items-center justify-between gap-2">
            <h2 className="font-mono text-xs uppercase tracking-[0.14em] text-[#70dce8]">
              1 · Four Overlapping Charts (Quorum: 3 of 4 · ⋀⁴ = ∅)
            </h2>
            <div className="flex flex-wrap items-center gap-3">
              <input
                type="password"
                value={keyPassphrase}
                onChange={(e) => setKeyPassphrase(e.target.value)}
                placeholder="Optional ≥8-char passphrase for .key.json export"
                aria-label="Optional passphrase for encrypted keyfile export"
                className="w-64 rounded border border-[#233752] bg-[#060c16] px-2.5 py-1 font-mono text-[0.66rem] text-[#e2ecf7] placeholder:text-[#5b728e] focus:border-[#2dd4bf] focus:outline-none"
              />
              <span className="font-mono text-xs text-[#8ba0b8]">
                Selected:{" "}
                <strong
                  className={selectedIds.length >= 3 ? "text-[#2dd4bf]" : "text-[#f87171]"}
                >
                  {selectedIds.length} / 4
                </strong>{" "}
                {selectedIds.length >= 3 ? "(Quorum met)" : "(Blocked < 3)"}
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
                  className={`flex flex-col justify-between gap-3 rounded-lg border p-3.5 transition ${
                    corrupted
                      ? "border-[#f87171]/70 bg-[#220d12]/80"
                      : selected
                        ? "border-[#2dd4bf]/60 bg-[#0b1b24]/90"
                        : "border-[#1c2b40] bg-[#0a111c]/80 opacity-80"
                  }`}
                >
                  <div>
                    <div className="flex items-center justify-between gap-2">
                      <span className="font-mono text-[0.68rem] uppercase tracking-wider text-[#70dce8]">
                        Chart 0{id}
                      </span>
                      <button
                        type="button"
                        onClick={() => toggleChart(id)}
                        className={`rounded px-2 py-0.5 font-mono text-[0.64rem] font-semibold transition ${
                          selected
                            ? "bg-[#11373c] text-[#99f6e4] border border-[#2dd4bf]/50"
                            : "bg-[#121c2c] text-[#7c92ab] border border-[#24364f]"
                        }`}
                      >
                        {selected ? "Participating" : "Excluded"}
                      </button>
                    </div>
                    <div className="mt-1 text-sm font-semibold text-white">{kp.public.label}</div>
                    <div className="mt-1 font-mono text-[0.65rem] text-[#8ba0b8]">
                      fp: {kp.public.fingerprint}
                    </div>
                    <div className="mt-1 font-mono text-[0.6rem] text-[#5c7491]">
                      X25519 (32B) · ML-KEM-768 (1184B) · Ed25519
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
                      {corrupted ? "Corrupt Share (δg≠1)" : "Simulate Defect"}
                    </button>
                    <button
                      type="button"
                      disabled={busy}
                      onClick={() => void handleExportKey(kp)}
                      title="Download this Chart's keypair JSON (encrypted at rest if passphrase >= 8 chars)"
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

        {/* Seal + Unseal + Refresh Workspace */}
        <section className="grid gap-4 lg:grid-cols-2">
          {/* Left: Seal & Proactive Refresh */}
          <div className="flex flex-col gap-3 rounded-lg border border-[#1d2e45] bg-[#0a121f] p-4">
            <h2 className="font-mono text-xs uppercase tracking-[0.14em] text-[#f2c66d]">
              2 · Seal Secret &amp; Proactive Refresh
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
                onClick={() => void handleSeal()}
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
                  Proactive Refresh {vault ? `(Epoch ${vault.policy.epoch} → ${vault.policy.epoch + 1})` : ""}
                </span>
              </button>

              {vault && vault.policy.epoch >= 2 ? (
                <button
                  type="button"
                  disabled={busy}
                  onClick={() => void handleMixedEpochTest()}
                  className="inline-flex items-center gap-1.5 rounded-md border border-[#f87171]/60 bg-[#290f14] px-3 py-2 font-mono text-xs text-[#fecaca] transition hover:bg-[#3a151c]"
                >
                  <ShieldOff size={14} />
                  <span>Test Mixed-Epoch Attack</span>
                </button>
              ) : null}
            </div>

            {vault ? (
              <div className="rounded-md border border-[#1a2b42] bg-[#060c15] p-3 font-mono text-[0.68rem] text-[#9bb4cf]">
                <div className="flex flex-wrap justify-between gap-2 text-[#70dce8]">
                  <span>vaultId: {vault.vaultId}</span>
                  <span>
                    Epoch {vault.policy.epoch} · {vault.policy.thresholdK}-of-{vault.policy.totalN}
                  </span>
                </div>
                <div className="mt-1 truncate text-[#6f87a3]">
                  payloadAAD: {vault.payloadAadHash}
                </div>
                <div className="mt-0.5 truncate text-[#6f87a3]">
                  ciphertext ({vault.payload.cipher}): {vault.payload.ciphertext.slice(0, 64)}…
                </div>
              </div>
            ) : null}
          </div>

          {/* Right: Unseal Quorum & Live Log */}
          <div className="flex flex-col gap-3 rounded-lg border border-[#1d2e45] bg-[#0a121f] p-4">
            <h2 className="font-mono text-xs uppercase tracking-[0.14em] text-[#2dd4bf]">
              3 · Unseal with Selected Charts
            </h2>
            <p className="text-xs text-[#9bb4cf]">
              Toggle Chart cards above to test <strong>2-of-4 rejection</strong> (Hollow Center{" "}
              <code>⋀⁴ = ∅</code>), <strong>corrupted share detection</strong> (<code>δg ≠ 1</code>
              ), or <strong>3-of-4 reconstruction</strong>.
            </p>
            <div className="flex flex-wrap items-center gap-2">
              <button
                type="button"
                disabled={busy || !vault}
                onClick={() => void handleUnseal()}
                className="inline-flex items-center gap-1.5 rounded-md border border-[#2dd4bf]/70 bg-[#0b2c30] px-4 py-2 font-mono text-xs font-semibold text-[#99f6e4] transition hover:bg-[#103c42] disabled:opacity-40"
              >
                <Unlock size={14} />
                <span>
                  Attempt Unseal ({selectedIds.length} Chart{selectedIds.length === 1 ? "" : "s"})
                </span>
              </button>
            </div>

            {decryptedOutput !== null ? (
              <div className="rounded-md border border-[#2dd4bf]/50 bg-[#072022] p-3">
                <div className="flex items-center gap-1.5 font-mono text-[0.65rem] uppercase tracking-wider text-[#2dd4bf]">
                  <CheckCircle2 size={13} />
                  <span>Verified Plaintext (AES-256-GCM + AAD Authenticated)</span>
                </div>
                <div className="mt-1.5 font-mono text-xs text-white">{decryptedOutput}</div>
              </div>
            ) : null}

            <div className="flex flex-col gap-1.5">
              <div className="font-mono text-[0.64rem] uppercase tracking-wider text-[#6f87a3]">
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
          </div>
        </section>

        {/* Pairwise Local Audit Chain */}
        {vault ? (
          <section className="rounded-lg border border-[#1d2e45] bg-[#0a121f] p-4">
            <div className="mb-3 flex flex-wrap items-center justify-between gap-2">
              <h2 className="font-mono text-xs uppercase tracking-[0.14em] text-[#70dce8]">
                4 · Pairwise Local Audit Chain (No Global Authority)
              </h2>
              {auditStatus ? (
                <span
                  className={`inline-flex items-center gap-1.5 rounded-full border px-2.5 py-0.5 font-mono text-[0.65rem] ${
                    auditStatus.valid
                      ? "border-[#2dd4bf]/50 bg-[#082428] text-[#99f6e4]"
                      : "border-[#f87171]/60 bg-[#2b0f14] text-[#fecaca]"
                  }`}
                >
                  <ShieldCheck size={13} />
                  {auditStatus.valid
                    ? `Verified Pairwise (${auditStatus.checkedTransitions} link${auditStatus.checkedTransitions === 1 ? "" : "s"})`
                    : `Invalid: ${auditStatus.error}`}
                </span>
              ) : null}
            </div>

            <div className="grid gap-2.5 md:grid-cols-2">
              {vault.auditChain.map((entry) => (
                <div
                  key={entry.index}
                  className="rounded-md border border-[#1a2b42] bg-[#060c15] p-3 font-mono text-[0.67rem]"
                >
                  <div className="flex items-center justify-between text-[#f2c66d]">
                    <span>
                      H_{entry.index} · {entry.event} (Epoch {entry.epoch})
                    </span>
                    <span className="text-[#2dd4bf]">{entry.signatures.length} Ed25519 sigs</span>
                  </div>
                  <div className="mt-1 truncate text-[#6f87a3]">prev: {entry.prevHash}</div>
                  <div className="truncate text-[#c7daf0]">hash: {entry.entryHash}</div>
                </div>
              ))}
            </div>
          </section>
        ) : null}
      </main>
    </div>
  );
}
