import type { ReactNode } from "react";
import { FileText } from "lucide-react";
import "./research-track.css";

function curvePath(
  fn: (x: number) => number,
  domain: readonly [number, number],
  project: (x: number, y: number) => readonly [number, number],
) {
  return Array.from({ length: 101 }, (_, i) => {
    const x = domain[0] + ((domain[1] - domain[0]) * i) / 100;
    const [px, py] = project(x, fn(x));
    return `${i === 0 ? "M" : "L"}${px.toFixed(3)},${py.toFixed(3)}`;
  }).join(" ");
}

function ConceptFigure({ children, caption }: { children: ReactNode; caption: ReactNode }) {
  return (
    <figure className="research-concept">
      {children}
      <figcaption>{caption}</figcaption>
    </figure>
  );
}

function RadialLimitDiagram() {
  return (
    <ConceptFigure
      caption={
        <>
          Example lenses wₐ(r) = exp(−ar²), with a = 0.25, 0.6 and 1.5. Their shapes vary; the
          reported method threshold is displayed separately.
        </>
      }
    >
      <svg
        viewBox="0 0 540 230"
        role="img"
        aria-label="Three calculated example radial weights, beside the independently reported radial-method ceiling of two."
      >
        <text x="42" y="25" className="research-svg-heading">
          Change the weighting lens
        </text>
        <path d="M42 44V192H351" className="research-svg-axis" />
        <path d="M42 118H351 M42 44H351" className="research-svg-grid" />
        <text x="31" y="48" textAnchor="end">
          1
        </text>
        <text x="31" y="196" textAnchor="end">
          0
        </text>
        <text x="350" y="214" textAnchor="end">
          radius r
        </text>
        <text x="42" y="214">
          0
        </text>
        {[0.25, 0.6, 1.5].map((a, i) => (
          <path
            key={a}
            d={curvePath(
              (r) => Math.exp(-a * r * r),
              [0, 3],
              (r, w) => [42 + (r / 3) * 309, 192 - w * 148],
            )}
            fill="none"
            stroke="#73d8dd"
            strokeWidth={i === 1 ? 2.5 : 1.8}
            opacity={[0.45, 1, 0.65][i]}
          />
        ))}
        <rect x="381" y="29" width="144" height="164" rx="10" className="research-svg-panel" />
        <text x="453" y="57" textAnchor="middle">
          Method threshold
        </text>
        <text x="453" y="121" textAnchor="middle" className="research-svg-big-number">
          2
        </text>
        <text x="453" y="150" textAnchor="middle" className="research-svg-gold">
          sup Peᵣ⁺
        </text>
        <text x="453" y="174" textAnchor="middle" className="research-svg-small">
          researcher reported
        </text>
      </svg>
    </ConceptFigure>
  );
}

function ConcavityDiagram() {
  const path = curvePath(
    (gamma) => 1 - 0.6 * gamma ** 2,
    [-1, 1],
    (gamma, g) => [270 + gamma * 226, 194 - g * 140],
  );
  return (
    <ConceptFigure
      caption={
        <>
          A positive concave example: g = 1/F = 1 − 0.6Γ² on [−1, 1]. Here g ≥ 0.4 and g″ = −1.2.
          For positive C² F, (1/F)″ = [2(F′)² − FF″]/F³, so reciprocal concavity is equivalent to
          FF″ ≥ 2(F′)².
        </>
      }
    >
      <svg
        viewBox="0 0 540 230"
        role="img"
        aria-label="The positive reciprocal 1/F equals 1 minus 0.6 Gamma squared on minus one to one. Its concave curve lies above its endpoint chord."
      >
        <text x="44" y="26" className="research-svg-heading">
          Plot the reciprocal 1/F
        </text>
        <path d="M44 42V194H496" className="research-svg-axis" />
        <path d="M44 54H496" className="research-svg-grid" />
        <path d={`${path} L496,194 L44,194 Z`} fill="#f7c77e" fillOpacity=".07" />
        <path d="M44 138H496" stroke="#73d8dd" strokeDasharray="5 5" opacity=".65" />
        <path d={path} fill="none" stroke="#f7c77e" strokeWidth="2.5" />
        <circle cx="44" cy="138" r="4" fill="#f7c77e" />
        <circle cx="496" cy="138" r="4" fill="#f7c77e" />
        <text x="31" y="58" textAnchor="end">
          1
        </text>
        <text x="31" y="198" textAnchor="end">
          0
        </text>
        <text x="44" y="215" textAnchor="middle">
          −1
        </text>
        <text x="270" y="215" textAnchor="middle">
          Γ = 0
        </text>
        <text x="496" y="215" textAnchor="middle">
          1
        </text>
        <text x="270" y="111" textAnchor="middle" className="research-svg-gold">
          g(Γ) = 1 − 0.6Γ²
        </text>
        <text x="270" y="172" textAnchor="middle">
          Positive throughout this domain
        </text>
      </svg>
    </ConceptFigure>
  );
}

function AmplitudeCutoffDiagram() {
  const field = (s: number) =>
    0.16 +
    0.72 * Math.exp(-(((s - 0.3) / 0.15) ** 2)) +
    1.05 * Math.exp(-(((s - 0.74) / 0.1) ** 2));
  const cutoff = 0.65;
  const original = curvePath(field, [0, 1], (s, q) => [36 + s * 205, 180 - (q / 1.3) * 125]);
  const truncated = curvePath(
    (s) => Math.max(field(s) - cutoff, 0),
    [0, 1],
    (s, q) => [296 + s * 205, 180 - (q / 1.3) * 125],
  );
  return (
    <ConceptFigure caption="A cutoff in field amplitude: q ↦ (q − k)₊. These calculated example profiles explain the operation; the horizontal coordinate is spatial position, not time.">
      <svg
        viewBox="0 0 540 230"
        role="img"
        aria-label="An example spatial field is truncated at amplitude k. The second panel shows only the positive part of q minus k. This is not a timeline cut."
      >
        <text x="36" y="27" className="research-svg-heading">
          Original field q
        </text>
        <text x="296" y="27" className="research-svg-heading">
          Positive part (q − k)₊
        </text>
        <path d="M36 43V180H241 M296 43V180H501" className="research-svg-axis" />
        <path d="M36 117.5H241" stroke="#f7c77e" strokeDasharray="5 4" opacity=".8" />
        <text x="236" y="108" textAnchor="end" className="research-svg-gold">
          cutoff k
        </text>
        <path d={original} fill="none" stroke="#73d8dd" strokeWidth="2.4" />
        <path d={`${truncated} L501,180 L296,180 Z`} fill="#f7c77e" fillOpacity=".14" />
        <path d={truncated} fill="none" stroke="#f7c77e" strokeWidth="2.4" />
        <path
          d="M254 113H281 M275 107L281 113L275 119"
          fill="none"
          stroke="#7896a4"
          strokeWidth="1.4"
        />
        <text x="138" y="206" textAnchor="middle">
          spatial position s
        </text>
        <text x="398" y="206" textAnchor="middle">
          spatial position s
        </text>
      </svg>
    </ConceptFigure>
  );
}

function SeparateConstantsDiagram() {
  return (
    <ConceptFigure caption="Two separate reported quantities. Their defining inequalities and normalizations must be read independently.">
      <div className="research-constants">
        <div className="research-constant research-constant-gold">
          <span>Upper-bound quantity</span>
          <div className="research-fraction">
            <span>12√5</span>
            <span>125</span>
          </div>
          <p>≈ {((12 * Math.sqrt(5)) / 125).toFixed(6)}</p>
        </div>
        <div className="research-constant research-constant-cyan">
          <span>Flat-sheet quantity</span>
          <div className="research-fraction">
            <span>256</span>
            <span>343√7</span>
          </div>
          <p>≈ {(256 / (343 * Math.sqrt(7))).toFixed(6)}</p>
        </div>
      </div>
    </ConceptFigure>
  );
}

function PressureLedgerDiagram() {
  return (
    <ConceptFigure caption="A checkpoint audit needs the identity, source fields and an error-aware residual record. This receipt structure is ready for those artifacts.">
      <div className="research-ledger">
        <div className="research-ledger-heading">
          <FileText size={18} />
          <span>Pressure-head audit ledger</span>
        </div>
        <table>
          <thead>
            <tr>
              <th scope="col">Record</th>
              <th scope="col">Attached evidence</th>
            </tr>
          </thead>
          <tbody>
            <tr>
              <th scope="row">Exact identity</th>
              <td>Source expression pending</td>
            </tr>
            <tr>
              <th scope="row">Checkpoint fields & time</th>
              <td>Artifact pending</td>
            </tr>
            <tr>
              <th scope="row">Residual & error estimate</th>
              <td>Audit record pending</td>
            </tr>
          </tbody>
        </table>
      </div>
    </ConceptFigure>
  );
}

export function ResultDiagram({ number }: { number: number }) {
  switch (number) {
    case 1:
      return <RadialLimitDiagram />;
    case 2:
      return <ConcavityDiagram />;
    case 3:
      return <AmplitudeCutoffDiagram />;
    case 4:
      return <SeparateConstantsDiagram />;
    case 5:
      return <PressureLedgerDiagram />;
    default:
      return null;
  }
}
