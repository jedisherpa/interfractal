import {
  LEAN_EVIDENCE,
  LEAN_EVIDENCE_BUNDLE,
  LEAN_EVIDENCE_STATUS_LABELS,
  type LeanEvidenceRecord,
} from "../../lib/math/lean-evidence.ts";
import { SOURCE_RECORDS, SOURCE_STATUS_LABELS } from "../../lib/math/provenance.ts";

export interface LeanEvidencePanelProps {
  /** Null opens the complete library; a chapter supplies only its relevant IDs. */
  focusIds: readonly string[] | null;
}

function EvidenceCard({ evidence }: { evidence: LeanEvidenceRecord }) {
  return (
    <article className="lean-evidence-card" data-evidence-status={evidence.status}>
      <span className="math-eyebrow">{LEAN_EVIDENCE_STATUS_LABELS[evidence.status]}</span>
      <h3>{evidence.title}</h3>
      <p>{evidence.summary}</p>
      <p className="lean-evidence-scope">{evidence.scope}</p>
      <details className="lean-evidence-conditions">
        <summary>
          {evidence.declarations.length > 0
            ? "Read the assumptions and Lean declaration"
            : "What the supporting source needs to specify"}
        </summary>
        <ul>
          {evidence.assumptions.map((assumption) => (
            <li key={assumption}>{assumption}</li>
          ))}
        </ul>
        {evidence.declarations.length > 0 && (
          <div className="lean-evidence-declarations">
            <h4>Audited declaration</h4>
            {evidence.declarations.map((declaration) => (
              <code key={declaration}>{declaration}</code>
            ))}
          </div>
        )}
        {evidence.pinnedSourceUrl && (
          <a href={evidence.pinnedSourceUrl} target="_blank" rel="noreferrer">
            Pinned GitHub source
          </a>
        )}
      </details>
      {(evidence.sourceUrl || evidence.localSourceUrl) && (
        <div className="lean-evidence-links">
          {evidence.sourceUrl && (
            <a href={evidence.sourceUrl} target="_blank" rel="noreferrer">
              Read the public Lean source
            </a>
          )}
          {evidence.localSourceUrl && (
            <a href={evidence.localSourceUrl} download>
              Download the retained copy
            </a>
          )}
        </div>
      )}
    </article>
  );
}

export function LeanEvidencePanel({ focusIds }: LeanEvidencePanelProps) {
  const selected = focusIds === null ? null : new Set(focusIds);
  const evidence = LEAN_EVIDENCE.filter((entry) => selected === null || selected.has(entry.id));
  const references = SOURCE_RECORDS.filter((entry) => selected === null || selected.has(entry.id));

  return (
    <section className="lean-evidence-panel" aria-label="Proof sources and verification evidence">
      <div className="lean-evidence-summary">
        <span className="math-eyebrow">v2 Cold-Verified Proof Sources · 6-Kernel Comparator</span>
        <h3>
          {LEAN_EVIDENCE_BUNDLE.sitewideCanonicalModules} modules ·{" "}
          {LEAN_EVIDENCE_BUNDLE.sitewideNamedTheorems.toLocaleString("en-US")} named theorems ·{" "}
          {LEAN_EVIDENCE_BUNDLE.sitewideKernelProofs.toLocaleString("en-US")} kernel proofs
        </h3>
        <p>
          The <strong>v2 cold-compiled Lean 4.35.0 corpus</strong> passes{" "}
          <strong>151/151 modules</strong> (
          {LEAN_EVIDENCE_BUNDLE.sitewideCanonicalLoc.toLocaleString("en-US")} lines,{" "}
          {LEAN_EVIDENCE_BUNDLE.sitewideNamedTheorems.toLocaleString("en-US")} named theorems,{" "}
          {LEAN_EVIDENCE_BUNDLE.sitewideKernelProofs.toLocaleString("en-US")} kernel proofs, 0{" "}
          <code>sorry</code>, 0 custom axioms, SHA-256 file fingerprints, zero local paths). Flagship
          theorems passed all{" "}
          <strong>{LEAN_EVIDENCE_BUNDLE.comparatorKernels.length} independent kernels</strong> of{" "}
          <code>lake comparator --paranoid</code> (
          {LEAN_EVIDENCE_BUNDLE.comparatorKernels.join(", ")} —{" "}
          {LEAN_EVIDENCE_BUNDLE.comparatorDeclarations.toLocaleString("en-US")} declarations) against
          official Mathlib.
        </p>
        <p>
          <strong>Honest scope &amp; 2026 context:</strong> No open Millennium Prize Problem is
          claimed solved. Unforced 3D Navier–Stokes (Clay A &amp; B) remains open after OpenAI’s
          Sept 8, 2026 forced 3D NS / unforced 3D Euler blowup (which sits inside Theorem 5’s
          multi-generation open window), and Levent Alpöge’s Nov 20–21, 2026 Lean Riemann Hypothesis
          proof is cited in v2 alongside an open{" "}
          <strong>
            {LEAN_EVIDENCE_BUNDLE.dnsRunCount}-run {LEAN_EVIDENCE_BUNDLE.dnsResolution} DNS dataset
          </strong>
          .
        </p>
        <div className="lean-evidence-links">
          <a href={LEAN_EVIDENCE_BUNDLE.preprintsUrl} target="_blank" rel="noreferrer">
            Read v2 preprints
          </a>
          <a href={LEAN_EVIDENCE_BUNDLE.receiptUrl} target="_blank" rel="noreferrer">
            Read the published receipt
          </a>
          <a href={LEAN_EVIDENCE_BUNDLE.localReceiptUrl} download>
            Download the receipt
          </a>
          <a href={LEAN_EVIDENCE_BUNDLE.manifestUrl} target="_blank" rel="noreferrer">
            Source revisions and hashes
          </a>
        </div>
        <details className="lean-evidence-conditions">
          <summary>What was inspected</summary>
          <p>
            Complete Modules 30 and 31, their named audit entries, the original check script and the
            matching public receipt were recovered at revision{" "}
            <code>{LEAN_EVIDENCE_BUNDLE.revision}</code>. The receipt lists only{" "}
            {LEAN_EVIDENCE_BUNDLE.allowedAxioms.join(", ")} as allowed axioms and reports no
            forbidden hits, disallowed axioms or missing declarations.
          </p>
          <p>
            The retained files are exact copies of already-public sources. A full Lean rebuild needs
            the complete project and its original compiler and dependency environment.
          </p>
          <div className="lean-evidence-links">
            <a href={LEAN_EVIDENCE_BUNDLE.auditUrl} download>
              Download the audit source
            </a>
            <a href={LEAN_EVIDENCE_BUNDLE.checkScriptUrl} download>
              Download the original check script
            </a>
          </div>
        </details>
      </div>

      <h3>{selected === null ? "Mathematical evidence" : "Evidence for this chapter"}</h3>
      {evidence.length === 0 && references.length === 0 ? (
        <p>No claim-specific source is attached to this chapter.</p>
      ) : (
        <div className="math-source-list">
          {evidence.map((entry) => (
            <EvidenceCard key={entry.id} evidence={entry} />
          ))}
          {references.map((reference) => (
            <article key={reference.id} className="lean-evidence-card">
              <span className="math-eyebrow">{SOURCE_STATUS_LABELS[reference.status]}</span>
              <h3>{reference.title}</h3>
              <p>{reference.detail}</p>
              {reference.url && (
                <a href={reference.url} target="_blank" rel="noreferrer">
                  Open reference
                </a>
              )}
            </article>
          ))}
        </div>
      )}
    </section>
  );
}
