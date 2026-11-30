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

function Re86kRegimeSplitDiagram() {
  return (
    <ConceptFigure caption="Track 1 pure-physical-viscosity 3D DNS at ReΓ = 86,603 (ν = 2.5×10⁻⁶): regime split relative to Fine 2D, plus the broadband m₀ = 6 low-m inverse cascade sustaining a 100.8× 3D dissipation plateau.">
      <svg
        viewBox="0 0 540 250"
        role="img"
        aria-label="ReGamma 86,603 broadband 3D regime split: Broadband Act I +67.7% (8.41x stretching, foc theta 3.14), Single-sector m0=48 -16.4%, Axisymmetric core -88.7%, and broadband m0=6 inverse cascade with 73.9% in m<=24, 32.0% in m=6, sustaining a 100.8x 3D dissipation plateau."
      >
        <text x="20" y="22" className="research-svg-heading">
          ReΓ = 86,603 (ν = 2.5×10⁻⁶) · High-Re Regime Split
        </text>
        {/* Zero baseline */}
        <path d="M235 38V148" className="research-svg-axis" />
        <text x="235" y="162" textAnchor="middle" className="research-svg-small">
          Fine 2D (0%)
        </text>

        {/* Row 1: Broadband Act I +67.7% */}
        <text x="20" y="58" className="research-svg-small">
          Broadband Act I (m₀=6)
        </text>
        <rect x="235" y="44" width="115" height="20" rx="4" fill="#f7c77e" fillOpacity="0.88" />
        <text x="357" y="59" className="research-svg-gold">
          +67.7% · 8.41× · focθ=3.14
        </text>

        {/* Row 2: Single-sector m0 = 48 (-16.4%) */}
        <text x="20" y="96" className="research-svg-small">
          Single-sector m₀=48
        </text>
        <rect x="207" y="82" width="28" height="20" rx="4" fill="#73d8dd" fillOpacity="0.6" />
        <text x="200" y="97" textAnchor="end" fill="#9dc9d3" className="research-svg-small">
          −16.4%
        </text>
        <text x="243" y="97" className="research-svg-small">
          viscous quench
        </text>

        {/* Row 3: Axisymmetric core (-88.7%) */}
        <text x="20" y="134" className="research-svg-small">
          Axisymmetric core (m=0)
        </text>
        <rect x="135" y="120" width="100" height="20" rx="4" fill="#b7a2ff" fillOpacity="0.72" />
        <text x="129" y="135" textAnchor="end" fill="#cbb9ff" className="research-svg-small">
          −88.7%
        </text>
        <text x="243" y="135" className="research-svg-small">
          deep core quench
        </text>

        {/* Bottom inverse cascade summary strip */}
        <rect x="20" y="176" width="500" height="62" rx="9" className="research-svg-panel" />
        <text x="36" y="198" className="research-svg-gold">
          Broadband m₀ = 6 Secondary Low-m Inverse Cascade
        </text>
        <text x="36" y="220" className="research-svg-small">
          m ≤ 24 band: 73.9%   ·   m = 6 (#1 mode): 32.0%   ·   3D dissipation plateau: 100.8×
        </text>
      </svg>
    </ConceptFigure>
  );
}

function GlobalSectionAuditDiagram() {
  return (
    <ConceptFigure caption="Forensic Global Section Audit of Lean Modules 26–33 (Theorems 37–85) and 2D/3D DNS solvers against Module 25’s Zero-Global-Section standard.">
      <svg
        viewBox="0 0 540 256"
        role="img"
        aria-label="Global Section Audit scorecard: 6 GREEN (12.2%), 24 AMBER (49.0%), 19 RED (38.8%) across 49 theorems in Modules 26 to 33; plus three DNS and local-gauge errata: 0/22 high-Re runs allowed m=±1 or sym_z=False, 4.98e6x E0 reservoir normalization illusion, and Serrin p_harm local-ball sign flip."
      >
        <text x="20" y="22" className="research-svg-heading">
          Global Section Audit · Modules 26–33 (49 Theorems)
        </text>
        {/* Stacked horizontal audit bar (total width 500px: 6/49=61px, 24/49=245px, 19/49=194px) */}
        <rect x="20" y="38" width="61" height="28" rx="4" fill="#5fd3a4" fillOpacity="0.88" />
        <rect x="84" y="38" width="242" height="28" rx="4" fill="#f7c77e" fillOpacity="0.88" />
        <rect x="329" y="38" width="191" height="28" rx="4" fill="#ef8a7c" fillOpacity="0.88" />
        <text x="50" y="57" textAnchor="middle" fill="#071913" fontWeight="600" fontSize="12">
          6
        </text>
        <text x="205" y="57" textAnchor="middle" fill="#1e1708" fontWeight="600" fontSize="12">
          24 AMBER (49.0%)
        </text>
        <text x="424" y="57" textAnchor="middle" fill="#230b09" fontWeight="600" fontSize="12">
          19 RED (38.8%)
        </text>

        <text x="20" y="84" className="research-svg-small">
          6 GREEN (12.2%): Thms 37, 39, 40, 43, 58, 62 — survive Zero-Global-Section Gate cleanly
        </text>

        {/* Three critical errata boxes */}
        <rect x="20" y="98" width="500" height="44" rx="8" className="research-svg-panel" />
        <text x="34" y="116" fill="#ef8a7c" fontSize="12.5" fontWeight="600">
          1. Solver Blindspot: 0 / 22 high-ReΓ runs allowed m = ±1 or sym_z = False
        </text>
        <text x="34" y="133" className="research-svg-small">
          m = 6 (32%) hit an artificial (6−1)² = 25 centrifugal wall; m = 1 was never scanned at 86k
        </text>

        <rect x="20" y="149" width="500" height="44" rx="8" className="research-svg-panel" />
        <text x="34" y="167" className="research-svg-gold" fontSize="12.5" fontWeight="600">
          2. E₀ Reservoir Illusion: 4.98×10⁶× cosmetic error masking
        </text>
        <text x="34" y="184" className="research-svg-small">
          E_3D / E_tot = 2.01×10⁻⁷; local ball dE/dt can be +13.3|diss| &gt; 0 while global dE/dt &lt; 0
        </text>

        <rect x="20" y="200" width="500" height="44" rx="8" className="research-svg-panel" />
        <text x="34" y="218" fill="#73d8dd" fontSize="12.5" fontWeight="600">
          3. Serrin p_harm Local-Gauge Regression (22 theorems, all of Module 28)
        </text>
        <text x="34" y="235" className="research-svg-small">
          p_harm = (a/2)(x²+y²−2z²) keeps Δp = 2Q to 8.4×10⁻¹⁵ yet flips local Piola &amp; tr(SΠ°) signs
        </text>
      </svg>
    </ConceptFigure>
  );
}

function CartesianTidalScreeningDiagram() {
  return (
    <ConceptFigure caption="5-run pure-3D Cartesian tidal-source DNS (64³/96³/128³, ReΓ = 1,200 → 4,000, zero symmetry locks) verifying Module 35 Theorem 91 screening and universal positive tidal alignment.">
      <svg
        viewBox="0 0 540 250"
        role="img"
        aria-label="Module 35 and pure-Cartesian tidal-source DNS summary: immediate neighbor annulus A0 supplies 93.3% to 99.7% of exterior tidal energy; harmonic tidal stretching is 100% positive at +53% to +67% of the sharp sqrt(2/3) ceiling; cancels 94.9% to 97.7% of isotropic pressure braking leaving a 2.3% to 5.1% residual brake."
      >
        <text x="20" y="22" className="research-svg-heading">
          Pure-3D Cartesian Tidal-Source DNS · Module 35 (5/5 GREEN)
        </text>
        <text x="20" y="40" className="research-svg-small">
          64³/96³/128³ · ReΓ = 1,200 → 4,000 · Thm 91 screening: 7.8e−15 · const-70: 1.5e−16
        </text>

        {/* Row 1: Neighbor annulus A0 dominance */}
        <rect x="20" y="54" width="500" height="52" rx="8" className="research-svg-panel" />
        <text x="34" y="72" className="research-svg-gold" fontSize="12.5" fontWeight="600">
          1. Immediate Neighbor Annulus A₀ = B_2r \ B_r: 93.3%–99.7% of tidal energy
        </text>
        <rect x="34" y="82" width="470" height="12" rx="6" fill="#132533" />
        <rect x="34" y="82" width="454" height="12" rx="6" fill="#f2bb65" fillOpacity="0.9" />

        {/* Row 2: Universal positive tidal alignment */}
        <rect x="20" y="116" width="500" height="52" rx="8" className="research-svg-panel" />
        <text x="34" y="134" fill="#70dce8" fontSize="12.5" fontWeight="600">
          2. −2ωᵀΠ°_harmω: 100% universally positive (+53%–+67% of √(2/3) ceiling)
        </text>
        <rect x="34" y="144" width="470" height="12" rx="6" fill="#132533" />
        <rect x="34" y="144" width="305" height="12" rx="6" fill="#70dce8" fillOpacity="0.88" />

        {/* Row 3: Braking cancellation */}
        <rect x="20" y="178" width="500" height="56" rx="8" className="research-svg-panel" />
        <text x="34" y="196" fill="#ef8a7c" fontSize="12.5" fontWeight="600">
          3. Cancels 94.9%–97.7% of isotropic pressure braking → 2.3%–5.1% residual
        </text>
        <rect x="34" y="206" width="470" height="12" rx="6" fill="#132533" />
        <rect x="34" y="206" width="452" height="12" rx="6" fill="#ef8a7c" fillOpacity="0.85" />
        <rect x="486" y="206" width="18" height="12" rx="4" fill="#5fd3a4" fillOpacity="0.95" />
      </svg>
    </ConceptFigure>
  );
}

function Module37AsymmetryDiagram() {
  return (
    <ConceptFigure
      caption={
        <>
          Module 37 Theorem 102(a) 2:1 directional asymmetry (M ∈ [−12, +24] in −2ωᵀTω) and true
          Kelvin-image Frobenius tensor residuals ‖Π_rem° − Π_Kelvin°‖_F / ‖Π_rem°‖_F.
        </>
      }
    >
      <svg
        viewBox="0 0 540 245"
        role="img"
        aria-label="Two-to-one resist versus help asymmetry (+24 vs -12) and true Kelvin-image tensor residuals of 12.1%, 3.7%, and 9.6%."
      >
        <text x="24" y="24" className="research-svg-heading">
          Module 37 · 2:1 Resist-vs-Help Asymmetry &amp; Kelvin Tensor Residuals
        </text>
        <rect x="20" y="38" width="500" height="72" rx="8" className="research-svg-panel" />
        <text x="34" y="58" fill="#73d8dd" fontSize="12.5" fontWeight="600">
          1. Theorem 102(a): M ∈ [−12, +24] — resists (+24) 2× harder than it helps (−12)
        </text>
        <rect x="34" y="70" width="150" height="16" rx="5" fill="#ef8a7c" fillOpacity="0.82" />
        <text x="109" y="82" textAnchor="middle" fill="#09131c" fontSize="10.5" fontWeight="700">
          −12 (helps stretch)
        </text>
        <line x1="190" y1="66" x2="190" y2="92" stroke="#e8f3f8" strokeWidth="1.5" />
        <rect x="196" y="70" width="300" height="16" rx="5" fill="#5fd3a4" fillOpacity="0.88" />
        <text x="346" y="82" textAnchor="middle" fill="#09131c" fontSize="10.5" fontWeight="700">
          +24 (resists / compresses · 2× leverage)
        </text>

        <rect x="20" y="122" width="500" height="110" rx="8" className="research-svg-panel" />
        <text x="34" y="142" fill="#f7c77e" fontSize="12.5" fontWeight="600">
          2. True Frobenius Tensor Residual ‖Π_rem° − Π_Kelvin°‖_F / ‖Π_rem°‖_F
        </text>
        <text x="34" y="166" fill="#cde1ec" fontSize="11.5">
          H1 t = 0.064 (5.94 / 49.13)
        </text>
        <rect x="235" y="155" width="260" height="12" rx="6" fill="#132533" />
        <rect x="235" y="155" width="32" height="12" rx="6" fill="#f7c77e" />
        <text x="502" y="166" textAnchor="end" fill="#f7c77e" fontSize="11.5" fontWeight="600">
          12.1%
        </text>

        <text x="34" y="191" fill="#cde1ec" fontSize="11.5">
          H1 t = 0.080 (2.00 / 54.22)
        </text>
        <rect x="235" y="180" width="260" height="12" rx="6" fill="#132533" />
        <rect x="235" y="180" width="10" height="12" rx="5" fill="#5fd3a4" />
        <text x="502" y="191" textAnchor="end" fill="#5fd3a4" fontSize="11.5" fontWeight="600">
          3.7%
        </text>

        <text x="34" y="216" fill="#cde1ec" fontSize="11.5">
          H4 t = 0.080 (hardened run)
        </text>
        <rect x="235" y="205" width="260" height="12" rx="6" fill="#132533" />
        <rect x="235" y="205" width="25" height="12" rx="6" fill="#73d8dd" />
        <text x="502" y="216" textAnchor="end" fill="#73d8dd" fontSize="11.5" fontWeight="600">
          9.6%
        </text>
      </svg>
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
    case 6:
      return <Re86kRegimeSplitDiagram />;
    case 7:
      return <GlobalSectionAuditDiagram />;
    case 8:
      return <CartesianTidalScreeningDiagram />;
    case 9:
      return <Module37AsymmetryDiagram />;
    default:
      return null;
  }
}
