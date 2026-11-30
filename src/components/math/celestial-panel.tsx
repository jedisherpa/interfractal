import { useMemo, useState } from "react";
import { Orbit, Sparkles, X } from "lucide-react";
import {
  CELESTIAL_PRESETS,
  evaluateCelestialSnapshot,
  type CelestialHarmonicEntry,
  type ZodiacFrame,
} from "../../lib/math/celestial.ts";

interface CelestialPanelProps {
  open: boolean;
  onClose: () => void;
  onSyncToSphere: (sync: { mode: number; phase: number; serrinGauge: number }) => void;
}

function toDatetimeLocalValue(date: Date): string {
  const pad = (n: number) => String(n).padStart(2, "0");
  return `${date.getUTCFullYear()}-${pad(date.getUTCMonth() + 1)}-${pad(date.getUTCDate())}T${pad(date.getUTCHours())}:${pad(date.getUTCMinutes())}`;
}

export function CelestialPanel({ open, onClose, onSyncToSphere }: CelestialPanelProps) {
  const [dateInput, setDateInput] = useState<string>(() => toDatetimeLocalValue(new Date()));
  const [frame, setFrame] = useState<ZodiacFrame>("tropical");
  const [syncedLabel, setSyncedLabel] = useState<string | null>(null);

  const activeDate = useMemo(() => {
    const parsed = new Date(`${dateInput}Z`);
    return Number.isNaN(parsed.getTime()) ? new Date() : parsed;
  }, [dateInput]);

  const snap = useMemo(
    () => evaluateCelestialSnapshot(activeDate, frame),
    [activeDate, frame],
  );

  if (!open) return null;

  const applyHarmonic = (entry: CelestialHarmonicEntry) => {
    onSyncToSphere({
      mode: entry.mode,
      phase: entry.phaseRad,
      serrinGauge: snap.springTideGauge,
    });
    setSyncedLabel(
      `Synced m = ${entry.mode} (${entry.aspectName}) & Moon–Sun tidal gauge a = ${snap.springTideGauge >= 0 ? "+" : ""}${snap.springTideGauge}`,
    );
  };

  return (
    <div
      className="fixed inset-0 z-50 flex justify-end"
      style={{ background: "rgba(4, 10, 17, 0.72)", backdropFilter: "blur(6px)" }}
      role="dialog"
      aria-modal="true"
      aria-label="Celestial and harmonic comparison"
    >
      <div
        className="flex h-full w-full max-w-2xl flex-col overflow-hidden border-l"
        style={{ background: "#09141f", borderColor: "#1f3444", color: "#dce8ef" }}
      >
        {/* Header */}
        <div
          className="flex items-center justify-between border-b px-5 py-4"
          style={{ borderColor: "#1d3140", background: "#071019" }}
        >
          <div className="flex items-center gap-2.5">
            <Orbit size={18} style={{ color: "#70dce8" }} />
            <div>
              <h2 className="m-0 text-sm font-semibold tracking-wide text-[#eef6fa]">
                Celestial Mechanics &amp; Harmonic Comparison
              </h2>
              <p className="m-0 text-[11px] text-[#8ba5b5]">
                Real-time VSOP87/ELP2000 ephemeris · Poisson tidal screening · SO(3) frame shifts ·
                H_m aspect harmonics
              </p>
            </div>
          </div>
          <button
            type="button"
            onClick={onClose}
            aria-label="Close celestial comparison"
            className="rounded-md border border-[#243949] bg-[#0e1c28] p-1.5 text-[#a9c0cd] hover:border-[#4c7185] hover:text-white"
          >
            <X size={16} />
          </button>
        </div>

        {/* Scrollable body */}
        <div className="flex-1 space-y-5 overflow-y-auto px-5 py-4 text-xs">
          {/* Epistemic boundary */}
          <div
            className="rounded-lg border px-3.5 py-2.5 leading-relaxed text-[#a8c0ce]"
            style={{ borderColor: "#233a4a", background: "#0c1a26" }}
          >
            <strong className="text-[#f2bb65]">Exact mathematical comparison:</strong> Fluid pressure
            (<span className="font-mono">Δp = 2Q</span>) and Newtonian gravity (
            <span className="font-mono">ΔΦ = 4πGρ</span>) share the same Poisson quadrupole
            screening, <span className="font-mono">SO(3)</span> frame transitions, and azimuthal
            harmonics <span className="font-mono">H_m</span>. Astrological signs and aspects are
            shown strictly as <em>geometric &amp; harmonic observables</em>, never interpretive
            claims.
          </div>

          {/* Date/Time & Frame Controls */}
          <div className="grid gap-3 sm:grid-cols-2">
            <div className="rounded-lg border border-[#1d3140] bg-[#0c1823] p-3">
              <label className="mb-1.5 block text-[11px] uppercase tracking-wider text-[#7f9bad]">
                UTC Date &amp; Time
              </label>
              <input
                type="datetime-local"
                value={dateInput}
                onChange={(e) => {
                  setDateInput(e.target.value);
                  setSyncedLabel(null);
                }}
                className="w-full rounded border border-[#294052] bg-[#08121b] px-2.5 py-1.5 font-mono text-xs text-[#e3f1f7]"
              />
              <div className="mt-2 flex flex-wrap gap-1.5">
                {CELESTIAL_PRESETS.map((preset) => (
                  <button
                    key={preset.id}
                    type="button"
                    onClick={() => {
                      const d = preset.isoDate ? new Date(preset.isoDate) : new Date();
                      setDateInput(toDatetimeLocalValue(d));
                      setSyncedLabel(null);
                    }}
                    className="rounded border border-[#253a4a] bg-[#10202e] px-2 py-1 text-[10.5px] text-[#b5ccd8] hover:border-[#5594a8] hover:text-white"
                  >
                    {preset.label}
                  </button>
                ))}
              </div>
            </div>

            <div className="rounded-lg border border-[#1d3140] bg-[#0c1823] p-3">
              <div className="mb-1.5 text-[11px] uppercase tracking-wider text-[#7f9bad]">
                Coordinate Frame (g₁₃ SO(3) Shift)
              </div>
              <div className="grid grid-cols-2 gap-1.5">
                {(["tropical", "sidereal"] as const).map((f) => (
                  <button
                    key={f}
                    type="button"
                    aria-pressed={frame === f}
                    onClick={() => setFrame(f)}
                    className="rounded border px-2.5 py-1.5 text-xs font-medium capitalize transition"
                    style={
                      frame === f
                        ? { borderColor: "#63c5cc", background: "#14323d", color: "#e8fafc" }
                        : { borderColor: "#243847", background: "#09141e", color: "#95aebd" }
                    }
                  >
                    {f}
                  </button>
                ))}
              </div>
              <div className="mt-2.5 space-y-1 font-mono text-[10.5px] text-[#95b1c0]">
                <div>
                  g₁₂ Equatorial ↔ Ecliptic tilt ε:{" "}
                  <span className="text-[#70dce8]">{snap.obliquityDeg.toFixed(2)}°</span>
                </div>
                <div>
                  g₁₃ Tropical ↔ Sidereal shift ψ:{" "}
                  <span className="text-[#f2bb65]">{snap.ayanamsaDeg.toFixed(2)}°</span>
                </div>
                <div>
                  Local Horizon ↔ Equatorial GMST:{" "}
                  <span className="text-[#b7a2ff]">{snap.gmstDeg.toFixed(1)}°</span>
                </div>
              </div>
              <p className="mt-2 mb-0 text-[10.5px] text-[#7f9bad]">
                Toggle Tropical ↔ Sidereal: longitudes shift by {snap.ayanamsaDeg.toFixed(1)}°,
                while every harmonic A_m, aspect orb, and tidal share stays identically invariant.
              </p>
            </div>
          </div>

          {/* Azimuthal Harmonics (H_m) */}
          <div className="rounded-lg border border-[#1d3140] bg-[#0c1823] p-3.5">
            <div className="mb-2.5 flex flex-wrap items-center justify-between gap-2">
              <div>
                <h3 className="m-0 text-xs font-semibold text-[#e6f3f8]">
                  Azimuthal Aspect Harmonics{" "}
                  <span className="font-mono text-[#70dce8]">A_m = (1/N) |Σ e^(i m λ_k)|</span>
                </h3>
                <p className="m-0 mt-0.5 text-[11px] text-[#8ba5b5]">
                  Click any harmonic mode to drive the 3D sphere’s H_m wave pattern &amp; Moon–Sun
                  tidal gauge.
                </p>
              </div>
              <button
                type="button"
                onClick={() => applyHarmonic(snap.dominantHarmonic)}
                className="inline-flex items-center gap-1.5 rounded-full border border-[#5cbdc6] bg-[#14343f] px-3 py-1 text-[11px] font-medium text-[#e9fbfc] hover:bg-[#1a4351]"
              >
                <Sparkles size={12} />
                Sync dominant m = {snap.dominantHarmonic.mode} to 3D sphere
              </button>
            </div>
            {syncedLabel ? (
              <div className="mb-2.5 rounded border border-[#2f5b66] bg-[#0f2630] px-2.5 py-1.5 font-mono text-[11px] text-[#9beaf2]">
                ✓ {syncedLabel}
              </div>
            ) : null}
            <div className="space-y-1.5">
              {snap.harmonics.map((h) => {
                const pct = Math.round(h.amplitude * 100);
                const isDom = h.mode === snap.dominantHarmonic.mode;
                return (
                  <button
                    key={h.mode}
                    type="button"
                    onClick={() => applyHarmonic(h)}
                    className="flex w-full items-center gap-2.5 rounded border border-transparent px-2 py-1 text-left hover:border-[#2a4557] hover:bg-[#102130]"
                  >
                    <span className="w-12 font-mono text-[11px] text-[#70dce8]">m = {h.mode}</span>
                    <span className="w-28 text-[11px] text-[#c7dae4]">
                      {h.aspectName} ({h.angleDeg}°)
                    </span>
                    <div className="h-2 flex-1 overflow-hidden rounded-full bg-[#132533]">
                      <div
                        className="h-full rounded-full"
                        style={{
                          width: `${Math.max(4, pct)}%`,
                          background: isDom
                            ? "linear-gradient(90deg, #f2bb65, #ffd894)"
                            : "linear-gradient(90deg, #3c9fb0, #70dce8)",
                        }}
                      />
                    </div>
                    <span className="w-12 text-right font-mono text-[11px] text-[#dcebf2]">
                      {h.amplitude.toFixed(2)}
                    </span>
                  </button>
                );
              })}
            </div>
          </div>

          {/* Gravitational Tidal Multipole Screening (l = 2) */}
          <div className="rounded-lg border border-[#1d3140] bg-[#0c1823] p-3.5">
            <div className="mb-2 flex items-baseline justify-between gap-2">
              <h3 className="m-0 text-xs font-semibold text-[#e6f3f8]">
                Gravitational Quadrupole Tidal Screening (ℓ = 2 · T_k ∝ GM_k / d_k³)
              </h3>
              <span className="font-mono text-[11px] text-[#f2bb65]">
                Sun–Moon Δλ = {snap.sunMoonElongationDeg.toFixed(1)}° · a ={" "}
                {snap.springTideGauge >= 0 ? "+" : ""}
                {snap.springTideGauge}
              </span>
            </div>
            <p className="mt-0 mb-2.5 text-[11px] text-[#8ba5b5]">
              Just like Module 35’s nested-ball screening (B_r ⊂ B_2r ⊂ B_4r), the nearest massive
              neighbors (Moon &amp; Sun) supply &gt;99.99% of Earth’s quadrupole tide while outer
              planets are geometrically screened.
            </p>
            <div className="overflow-x-auto">
              <table className="w-full border-collapse font-mono text-[11px]">
                <thead>
                  <tr className="border-b border-[#1e3342] text-left text-[#7f9bad]">
                    <th className="py-1 pr-2 font-normal">Body</th>
                    <th className="py-1 pr-2 font-normal">Longitude ({frame})</th>
                    <th className="py-1 pr-2 font-normal">Dist (AU)</th>
                    <th className="py-1 pr-2 text-right font-normal">Tide / Moon</th>
                    <th className="py-1 text-right font-normal">Share</th>
                  </tr>
                </thead>
                <tbody>
                  {snap.bodies.map((b) => (
                    <tr key={b.id} className="border-b border-[#132431] text-[#cde0ea]">
                      <td className="py-1 pr-2">
                        <span className="mr-1.5 text-[#f2bb65]">{b.symbol}</span>
                        {b.name}
                      </td>
                      <td className="py-1 pr-2">
                        {b.degreeInSign.toFixed(1)}° {b.sign}
                      </td>
                      <td className="py-1 pr-2 text-[#8ba5b5]">
                        {b.distanceAu < 0.01 ? b.distanceAu.toFixed(5) : b.distanceAu.toFixed(3)}
                      </td>
                      <td className="py-1 pr-2 text-right">
                        {b.tidalRelativeToMoon >= 0.001
                          ? b.tidalRelativeToMoon.toFixed(3)
                          : b.tidalRelativeToMoon.toExponential(1)}
                      </td>
                      <td className="py-1 text-right text-[#70dce8]">
                        {b.tidalShare >= 0.0001
                          ? `${(b.tidalShare * 100).toFixed(2)}%`
                          : "<0.01%"}
                      </td>
                    </tr>
                  ))}
                </tbody>
              </table>
            </div>
          </div>

          {/* Active Major Aspects */}
          <div className="rounded-lg border border-[#1d3140] bg-[#0c1823] p-3.5">
            <h3 className="m-0 mb-2 text-xs font-semibold text-[#e6f3f8]">
              Active Pairwise Aspects (SO(3)-Invariant Separations)
            </h3>
            {snap.aspects.length === 0 ? (
              <p className="m-0 text-[11px] text-[#8ba5b5]">
                No major aspects within tight orb at this timestamp.
              </p>
            ) : (
              <div className="grid gap-1.5 sm:grid-cols-2">
                {snap.aspects.map((a, idx) => (
                  <div
                    key={`${a.bodyA}-${a.bodyB}-${idx}`}
                    className="flex items-center justify-between rounded border border-[#1c303f] bg-[#08131d] px-2.5 py-1.5 font-mono text-[11px]"
                  >
                    <span className="text-[#dcebf2]">
                      {a.bodyA} – {a.bodyB}
                    </span>
                    <span className="text-[#f2bb65]">
                      {a.aspectName} (orb {a.orbDeg.toFixed(1)}°)
                    </span>
                  </div>
                ))}
              </div>
            )}
          </div>
        </div>
      </div>
    </div>
  );
}
