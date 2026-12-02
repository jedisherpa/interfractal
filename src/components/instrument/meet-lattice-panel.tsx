import { useMemo } from "react";
import { useMathDrive } from "@/lib/instrument/math-drive.ts";
import {
  PAIRWISE_MEETS,
  TETRA_CHARTS,
  TRIPLE_MEETS,
  evaluateMeetLattice,
  type MeetLatticeRegime,
} from "@/lib/instrument/meet-lattice.ts";
import {
  EPISTEMIC_TIER_META,
  HOLLOW_CENTER_LENSES,
  UNIFIED_CHARTS,
  UNIFIED_REGIMES,
  type SingleLensId,
} from "@/lib/instrument/unified-atlas.ts";

const REGIME_OPTIONS: readonly { id: MeetLatticeRegime; label: string; hint: string }[] = [
  { id: "genuine", label: "Genuine", hint: "⋀⁴ = ∅ · descent holds" },
  { id: "too-loose", label: "Too Loose", hint: "τ_coh < τ_trans · δg ≠ 1" },
  { id: "too-tight", label: "Too Tight", hint: "Global section forced" },
];

/**
 * Interactive 15-element 4-Section Tetrahedral Meet-Lattice (L, ∧) inspector.
 * Renders the live Hasse diagram (4 charts → 6 pairwise meets → 4 triple meets → ⊥ = ∅),
 * the 3-regime knife-edge toggle, coherence-window persistence slider τ_coh / τ_trans,
 * and active lens annotations (Math | Constitution | Psyche | Gita & Sutras | Unified).
 */
export function MeetLatticePanel() {
  const activeLens = useMathDrive((s) => s.activeLens);
  const theta = useMathDrive((s) => s.theta);
  const phi = useMathDrive((s) => s.phi);
  const latticeRegime = useMathDrive((s) => s.latticeRegime);
  const latticeCoherenceRatio = useMathDrive((s) => s.latticeCoherenceRatio);
  const setLatticeRegime = useMathDrive((s) => s.setLatticeRegime);
  const setLatticeCoherenceRatio = useMathDrive((s) => s.setLatticeCoherenceRatio);

  const singleLens: SingleLensId = activeLens === "unified" ? "math" : activeLens;
  const regimeInfo = UNIFIED_REGIMES[latticeRegime];
  const regimeLensAnn = regimeInfo.lenses[singleLens];
  const hollowAnn = HOLLOW_CENTER_LENSES[singleLens];

  const evalState = useMemo(
    () => evaluateMeetLattice(theta, phi, latticeRegime, latticeCoherenceRatio),
    [theta, phi, latticeRegime, latticeCoherenceRatio],
  );

  const isLoose = evalState.regime === "too-loose";
  const isTight = evalState.regime === "too-tight";
  const defectDeg = (evalState.maxCocycleDefectRad * 180) / Math.PI;
  const survivingDeg = (evalState.survivingHolonomyRad * 180) / Math.PI;

  // SVG Hasse coordinates (viewBox 0 0 260 124)
  const chartX = [40, 100, 160, 220];
  const pairX = [25, 67, 109, 151, 193, 235];
  const tripleX = [45, 102, 158, 215];
  const yChart = 16;
  const yPair = 48;
  const yTriple = 82;
  const yBot = 112;

  const badgeTone = isTight
    ? "border-[#94a3b8]/40 bg-[#1e293b] text-[#cbd5e1]"
    : isLoose
      ? "border-[#f87171]/45 bg-[#2a1215] text-[#fca5a5]"
      : "border-[#5eead4]/40 bg-[#0d2624] text-[#99f6e4]";

  return (
    <div className="flex flex-col gap-2.5 rounded-lg border border-[#22324a] bg-[#0b1320] p-3 text-[0.72rem]">
      <div className="flex items-center justify-between gap-2">
        <span className="font-mono text-[0.64rem] uppercase tracking-[0.14em] text-[#70dce8]">
          4-Section Meet-Lattice (L, ∧)
        </span>
        <span className="font-mono text-[0.66rem] tabular-nums text-[#8ba0b8]">
          {evalState.activeChartCount}/4 charts
        </span>
      </div>

      {/* Live 15-element Hasse Meet-Lattice SVG */}
      <svg
        viewBox="0 0 260 124"
        className="w-full rounded-md border border-[#1a283d] bg-[#070d16]"
        role="img"
        aria-label="15-element 4-section tetrahedral meet-lattice Hasse diagram"
      >
        {/* Edges: Level 3 (charts) → Level 2 (pairwise meets) */}
        {PAIRWISE_MEETS.map((pm, pIdx) => {
          const active = evalState.pairwiseMeets[pIdx]?.active ?? false;
          const stroke = active
            ? isTight
              ? "#64748b"
              : isLoose
                ? "#f87171"
                : "#5eead4"
            : "#1e2e45";
          return (
            <g key={`e-cp-${pm.id}`}>
              <line
                x1={chartX[pm.i]}
                y1={yChart}
                x2={pairX[pIdx]}
                y2={yPair}
                stroke={stroke}
                strokeWidth={active ? 1.3 : 0.7}
                strokeOpacity={active ? 0.85 : 0.45}
              />
              <line
                x1={chartX[pm.j]}
                y1={yChart}
                x2={pairX[pIdx]}
                y2={yPair}
                stroke={stroke}
                strokeWidth={active ? 1.3 : 0.7}
                strokeOpacity={active ? 0.85 : 0.45}
              />
            </g>
          );
        })}

        {/* Edges: Level 2 (pairwise meets) → Level 1 (triple meets) */}
        {TRIPLE_MEETS.map((tm, tIdx) => {
          const active = evalState.tripleMeets[tIdx]?.active ?? false;
          const pairs = [
            PAIRWISE_MEETS.findIndex((p) => p.i === tm.i && p.j === tm.j),
            PAIRWISE_MEETS.findIndex((p) => p.i === tm.i && p.j === tm.k),
            PAIRWISE_MEETS.findIndex((p) => p.i === tm.j && p.j === tm.k),
          ];
          const stroke = active
            ? isTight
              ? "#64748b"
              : isLoose
                ? "#ef4444"
                : "#f59e0b"
            : "#1a273b";
          return (
            <g key={`e-pt-${tm.id}`}>
              {pairs.map((pIdx) => (
                <line
                  key={`${tm.id}-${pIdx}`}
                  x1={pairX[pIdx]}
                  y1={yPair}
                  x2={tripleX[tIdx]}
                  y2={yTriple}
                  stroke={stroke}
                  strokeWidth={active ? 1.25 : 0.6}
                  strokeOpacity={active ? 0.85 : 0.35}
                />
              ))}
            </g>
          );
        })}

        {/* Edges: Level 1 (triple meets) → Level 0 (⊥ = ∅ hollow vs filled) */}
        {TRIPLE_MEETS.map((tm, tIdx) => (
          <line
            key={`e-tb-${tm.id}`}
            x1={tripleX[tIdx]}
            y1={yTriple}
            x2={130}
            y2={yBot}
            stroke={isTight ? "#94a3b8" : "#1e2e45"}
            strokeDasharray={isTight ? undefined : "2 2"}
            strokeWidth={isTight ? 1.3 : 0.8}
            strokeOpacity={isTight ? 0.85 : 0.55}
          />
        ))}

        {/* Level 3 Nodes: 4 Local Charts U₁..U₄ */}
        {TETRA_CHARTS.map((ch, idx) => {
          const active = evalState.activeCharts[idx] ?? false;
          const fill = active
            ? isTight
              ? "#64748b"
              : isLoose
                ? "#f87171"
                : ch.color
            : "#132033";
          return (
            <g key={ch.id}>
              <circle
                cx={chartX[idx]}
                cy={yChart}
                r={active ? 6.2 : 4.5}
                fill={fill}
                stroke={active ? "#eef4fa" : "#2d4363"}
                strokeWidth={active ? 1.2 : 0.8}
              />
              <text
                x={chartX[idx]}
                y={yChart - 8.5}
                textAnchor="middle"
                fontSize="7"
                fill={active ? "#eef4fa" : "#64748b"}
                fontFamily="monospace"
              >
                {ch.id}
              </text>
            </g>
          );
        })}

        {/* Level 2 Nodes: 6 Pairwise Meets U_ij */}
        {evalState.pairwiseMeets.map((pm, idx) => (
          <circle
            key={pm.id}
            cx={pairX[idx]}
            cy={yPair}
            r={pm.active ? 4.4 : 3}
            fill={
              pm.active
                ? isTight
                  ? "#64748b"
                  : isLoose
                    ? "#f87171"
                    : "#5eead4"
                : "#132033"
            }
            stroke={pm.active ? "#eef4fa" : "#273b57"}
            strokeWidth={0.8}
          />
        ))}

        {/* Level 1 Nodes: 4 Triple Meets U_ijk */}
        {evalState.tripleMeets.map((tm, idx) => (
          <circle
            key={tm.id}
            cx={tripleX[idx]}
            cy={yTriple}
            r={tm.active ? 5 : 3.2}
            fill={
              tm.active
                ? isTight
                  ? "#64748b"
                  : isLoose
                    ? "#ef4444"
                    : "#f59e0b"
                : "#132033"
            }
            stroke={tm.active ? "#fef3c7" : "#273b57"}
            strokeWidth={tm.active ? 1.1 : 0.8}
          />
        ))}

        {/* Level 0 Node: ⊥ = ⋀⁴ Uᵢ (Hollow ring when empty, solid circle when global forced) */}
        <circle
          cx={130}
          cy={yBot}
          r={5.5}
          fill={isTight ? "#94a3b8" : "#070d16"}
          stroke={isTight ? "#e2e8f0" : "#5eead4"}
          strokeWidth={1.4}
          strokeDasharray={isTight ? undefined : "2.2 1.8"}
        />
        <text
          x={142}
          y={yBot + 3}
          fontSize="7.5"
          fill={isTight ? "#cbd5e1" : "#70dce8"}
          fontFamily="monospace"
        >
          {isTight ? "⋀⁴ ≠ ∅ (flat)" : `⊥ = ∅ (${hollowAnn.shortLabel})`}
        </text>
      </svg>

      {/* 4 Tetrahedral Chart Lens Chips (U₁..U₄) */}
      <div className="grid grid-cols-2 gap-1 font-mono text-[0.61rem]">
        {UNIFIED_CHARTS.map((ch, idx) => {
          const active = evalState.activeCharts[idx] ?? false;
          const ann = ch.lenses[singleLens];
          return (
            <div
              key={ch.chartId}
              title={`${ann.title} — ${ann.summary}`}
              className={`truncate rounded border px-1.5 py-0.5 ${
                active
                  ? "border-[#2f4b6e] bg-[#0e1b2d] text-[#dbeafe]"
                  : "border-[#162233] bg-[#080f1a] text-[#5e748d]"
              }`}
            >
              <span className="text-[#70dce8]">{ch.chartId}</span> · {ann.shortLabel}
            </div>
          );
        })}
      </div>

      {/* 3-Regime Knife-Edge Selector */}
      <div className="grid grid-cols-3 gap-1">
        {REGIME_OPTIONS.map((opt) => {
          const selected = evalState.regime === opt.id;
          const lensOptLabel = UNIFIED_REGIMES[opt.id].lenses[singleLens].shortLabel;
          const style = selected
            ? opt.id === "genuine"
              ? { borderColor: "rgba(94,234,212,0.75)", background: "#0d2624", color: "#99f6e4" }
              : opt.id === "too-loose"
                ? { borderColor: "rgba(248,113,113,0.75)", background: "#2a1215", color: "#fca5a5" }
                : { borderColor: "rgba(203,213,225,0.8)", background: "#1e293b", color: "#f1f5f9" }
            : { borderColor: "#1d2d44", background: "#0a111c", color: "#8ba0b8" };
          return (
            <button
              key={opt.id}
              type="button"
              aria-pressed={selected}
              onClick={() => setLatticeRegime(opt.id)}
              title={`${opt.label} (${opt.hint})`}
              style={style}
              className="truncate rounded border px-1.5 py-1 text-center font-mono text-[0.63rem] transition"
            >
              {lensOptLabel}
            </button>
          );
        })}
      </div>

      {/* Persistence Window Slider: τ_coh / τ_trans */}
      <label className="flex flex-col gap-1">
        <div className="flex items-center justify-between text-[0.68rem]">
          <span className="text-[#8ba0b8]">Persistence τ_coh / τ_trans</span>
          <span
            className={`font-mono tabular-nums ${
              evalState.coherenceRatio >= 1 ? "text-[#5eead4]" : "text-[#fca5a5]"
            }`}
          >
            {evalState.coherenceRatio.toFixed(2)}×
          </span>
        </div>
        <input
          type="range"
          min={0.2}
          max={2.0}
          step={0.05}
          value={latticeCoherenceRatio}
          onChange={(e) => setLatticeCoherenceRatio(Number(e.target.value))}
          aria-label="Meet-lattice coherence window ratio"
          className="h-1.5 w-full cursor-pointer accent-[#5eead4]"
        />
      </label>

      {/* Live Descent Telemetry */}
      <div className="grid grid-cols-2 gap-1.5 font-mono text-[0.66rem]">
        <div className="rounded border border-[#1a283d] bg-[#080f1a] px-2 py-1">
          <div className="text-[#6f86a0]">Cocycle |δgᵢⱼₖ|</div>
          <div className={defectDeg > 0.1 ? "text-[#fca5a5]" : "text-[#5eead4]"}>
            {defectDeg.toFixed(1)}°
          </div>
        </div>
        <div className="rounded border border-[#1a283d] bg-[#080f1a] px-2 py-1">
          <div className="text-[#6f86a0]">Surviving Ω</div>
          <div className={isTight ? "text-[#94a3b8]" : "text-[#f2c66d]"}>
            {survivingDeg.toFixed(1)}°
          </div>
        </div>
      </div>

      {/* v2 Comparator-Certified Triaxial Reversal + Active Lens Regime Status */}
      <div className={`rounded-md border px-2 py-1.5 text-[0.67rem] leading-snug ${badgeTone}`}>
        <div className="flex items-center justify-between gap-1 font-mono text-[0.62rem] uppercase tracking-[0.08em]">
          <span className="truncate">{regimeLensAnn.title}</span>
          <span
            className="shrink-0 rounded px-1 py-0.2 text-[0.58rem]"
            style={{
              color: EPISTEMIC_TIER_META[regimeLensAnn.tier].color,
              border: `1px solid ${EPISTEMIC_TIER_META[regimeLensAnn.tier].color}55`,
            }}
          >
            {EPISTEMIC_TIER_META[regimeLensAnn.tier].short}
          </span>
        </div>
        <p className="mt-0.5 opacity-90">{regimeLensAnn.summary}</p>
        <div className="mt-1 font-mono text-[0.59rem] opacity-75">
          v2 Triaxial: {regimeInfo.tidalLabel} · {regimeLensAnn.sourceRef}
        </div>
      </div>
    </div>
  );
}
