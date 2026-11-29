import { useMemo, useState } from "react";
import { DNS_NUMERIC_FIELDS, type DnsDataset } from "../../lib/math/data.ts";

const LABELS: Record<string, string> = {
  reGamma: "ReΓ",
  nu: "ν",
  time: "Time",
  peRadial: "Peᵣ",
  peCore: "Core Pe",
  bleedScale: "Relative onset",
  turnoverRadius: "Turnover radius",
  outflow: "Outflow",
};

export function DataTable({ dataset }: { dataset: DnsDataset }) {
  const [page, setPage] = useState(0);
  const fields = useMemo(
    () =>
      DNS_NUMERIC_FIELDS.filter((field) => dataset.rows.some((row) => row[field] !== undefined)),
    [dataset],
  );
  const pageCount = Math.max(1, Math.ceil(dataset.rows.length / 25));
  const currentPage = Math.min(page, pageCount - 1);
  const rows = dataset.rows.slice(currentPage * 25, currentPage * 25 + 25);
  return (
    <section className="math-imported-data">
      <h3>{dataset.title}</h3>
      <dl className="math-run-metadata">
        <dt>Origin</dt>
        <dd>{dataset.originLabel}</dd>
        <dt>Run</dt>
        <dd>
          {dataset.metadata.run.id} · {dataset.metadata.run.solver}
        </dd>
        <dt>Resolution</dt>
        <dd>{dataset.metadata.run.resolution}</dd>
        <dt>Normalization</dt>
        <dd>{dataset.metadata.normalization}</dd>
        <dt>Source</dt>
        <dd>{dataset.metadata.source.citation}</dd>
      </dl>
      <div
        className="math-data-table"
        tabIndex={0}
        aria-label="Scrollable imported diagnostic table"
      >
        <table>
          <caption>Original diagnostic values</caption>
          <thead>
            <tr>
              <th>Scenario</th>
              {fields.map((field) => (
                <th key={field}>
                  {LABELS[field]}
                  <small>{dataset.metadata.units[field]}</small>
                </th>
              ))}
            </tr>
          </thead>
          <tbody>
            {rows.map((row, i) => (
              <tr key={currentPage * 25 + i}>
                <th>{row.scenario}</th>
                {fields.map((field) => (
                  <td key={field}>
                    {row[field] === undefined ? "—" : Number(row[field]!.toPrecision(6)).toString()}
                  </td>
                ))}
              </tr>
            ))}
          </tbody>
        </table>
      </div>
      <div className="math-table-pages">
        <button disabled={currentPage === 0} onClick={() => setPage(currentPage - 1)}>
          Previous
        </button>
        <span>
          Page {currentPage + 1} of {pageCount} · {dataset.rows.length} rows
        </span>
        <button disabled={currentPage + 1 === pageCount} onClick={() => setPage(currentPage + 1)}>
          Next
        </button>
      </div>
      <details>
        <summary>Diagnostic definitions</summary>
        <dl className="math-run-metadata">
          {fields.map((field) => (
            <div key={field}>
              <dt>{LABELS[field]}</dt>
              <dd>{dataset.metadata.diagnosticDefinitions[field]}</dd>
            </div>
          ))}
        </dl>
      </details>
    </section>
  );
}
