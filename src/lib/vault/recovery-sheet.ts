import type {
  ChartKeypair,
  EncryptedChartKeyfile,
  HollowCenterVault,
} from "./hollow-center-vault.ts";

/**
 * Generates a clean, self-contained printable HTML Recovery Sheet with
 * 4 cut-out Recovery Key Cards for offline paper/safe custody.
 */

function escapeHtml(s: string): string {
  return s
    .replaceAll("&", "&amp;")
    .replaceAll("<", "&lt;")
    .replaceAll(">", "&gt;")
    .replaceAll('"', "&quot;");
}

export function buildRecoverySheetHtml(options: {
  vault: HollowCenterVault | null;
  keyCards: readonly {
    chartId: number;
    label: string;
    fingerprint: string;
    encrypted: boolean;
    keyJson: EncryptedChartKeyfile | ChartKeypair;
  }[];
}): string {
  const { vault, keyCards } = options;
  const anyUnencrypted = keyCards.some((k) => !k.encrypted);
  const generatedAt = new Date().toISOString().slice(0, 19).replace("T", " ") + " UTC";

  const cardsHtml = keyCards
    .map((c) => {
      const payloadStr = JSON.stringify(c.keyJson);
      return `
      <div class="card">
        <div class="card-head">
          <div>
            <div class="eyebrow">RECOVERY KEY ${c.chartId} OF ${keyCards.length}</div>
            <div class="title">${escapeHtml(c.label)}</div>
          </div>
          <span class="badge ${c.encrypted ? "enc" : "raw"}">
            ${c.encrypted ? "PASSPHRASE-LOCKED" : "UNENCRYPTED"}
          </span>
        </div>
        <div class="meta">
          <div><strong>Key Fingerprint:</strong> <code>${escapeHtml(c.fingerprint)}</code></div>
          ${vault ? `<div><strong>Vault ID:</strong> <code>${escapeHtml(vault.vaultId)}</code> · Epoch ${vault.policy.epoch}</div>` : ""}
          <div><strong>Digital Keyfile Name:</strong> <code>key-${c.chartId}.${c.encrypted ? "enc." : ""}key.json</code> (${payloadStr.length} bytes)</div>
          <div><strong>Quorum Rule:</strong> Any 3 of 4 keys unlock · 1 or 2 keys alone reveal nothing.</div>
        </div>
        <div class="cut-note">✂ Custody &amp; Fingerprint Reference Card — pair this card with the full exported <code>key-${c.chartId}.${c.encrypted ? "enc." : ""}key.json</code> file stored in a separate safe location.</div>
      </div>`;
    })
    .join("\n");

  return `<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Hollow Center Vault — 4-Key Recovery Sheet</title>
  <style>
    * { box-sizing: border-box; }
    body {
      font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
      color: #0f172a; background: #ffffff; margin: 0; padding: 28px;
    }
    header { border-bottom: 2px solid #0f172a; padding-bottom: 14px; margin-bottom: 20px; display: flex; justify-content: space-between; align-items: baseline; }
    h1 { margin: 0; font-size: 20px; }
    .sub { font-size: 12px; color: #475569; }
    .warn {
      border: 1.5px solid #dc2626; background: #fef2f2; color: #991b1b;
      padding: 10px 14px; border-radius: 8px; font-size: 12px; margin-bottom: 18px;
    }
    .grid { display: grid; grid-template-columns: 1fr 1fr; gap: 16px; }
    .card {
      border: 1.5px dashed #64748b; border-radius: 10px; padding: 14px;
      page-break-inside: avoid;
    }
    .card-head { display: flex; justify-content: space-between; align-items: flex-start; gap: 8px; margin-bottom: 10px; }
    .eyebrow { font-size: 10px; font-weight: 700; letter-spacing: 0.12em; color: #0f766e; }
    .title { font-size: 15px; font-weight: 700; margin-top: 2px; }
    .badge { font-size: 10px; font-weight: 700; padding: 3px 8px; border-radius: 999px; }
    .badge.enc { background: #ccfbf1; color: #115e59; }
    .badge.raw { background: #fee2e2; color: #991b1b; }
    .meta { font-size: 11px; color: #334155; line-height: 1.55; margin-bottom: 8px; }
    .payload-label { font-size: 10px; color: #475569; margin-bottom: 4px; }
    .payload {
      background: #f8fafc; border: 1px solid #cbd5e1; border-radius: 6px;
      padding: 8px; font-size: 9px; line-height: 1.35; white-space: pre-wrap; word-break: break-all; margin: 0;
    }
    .cut-note { margin-top: 8px; font-size: 10px; color: #64748b; font-style: italic; }
    @media print {
      body { padding: 10px; }
      .no-print { display: none; }
    }
  </style>
</head>
<body>
  <header>
    <div>
      <h1>Hollow Center Vault — Recovery Key Sheet</h1>
      <div class="sub">Generated ${escapeHtml(generatedAt)} · Hybrid PQ (ML-KEM-768 + X25519 · ML-DSA-65 + Ed25519) · 3-of-4 Recovery</div>
    </div>
    <button class="no-print" onclick="window.print()" style="padding:8px 14px;border-radius:6px;border:1px solid #0f172a;background:#0f172a;color:#fff;cursor:pointer;font-size:12px;">Print / Save PDF</button>
  </header>
  ${
    anyUnencrypted
      ? `<div class="warn"><strong>Warning:</strong> These cards were exported without a passphrase. Set an 8+ character passphrase before exporting for password-locked keyfiles at rest.</div>`
      : ""
  }
  <div class="grid">${cardsHtml}</div>
</body>
</html>`;
}
