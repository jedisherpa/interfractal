import { useId, useMemo, useState, type ReactNode } from "react";
import { ChevronDown } from "lucide-react";
import { sliceGeometry } from "../../lib/math/kernel.ts";
import { ANALYTICAL_RESULTS, THREE_D_TRACK } from "../../lib/math/research-tracks.ts";
import {
  SPHERE_MODE_LIMITS,
  SPHERE_MODE_PRESETS,
  sampleSphereModeEquator,
  sphereModeSlicePeak,
  type SphereModeParameters,
} from "../../lib/math/sphere-mode.ts";
import type { SphereResearchState } from "../../lib/math/sphere-research-state.ts";
import type { ShellParameters, ViewParameters } from "../../lib/math/types.ts";
import { ResultDiagram } from "./research-diagrams.tsx";
import "./sphere-research-panel.css";

interface ResearchControlProps {
  state: SphereResearchState;
  onChange: (next: SphereResearchState) => void;
}

interface ResearchPanelProps extends ResearchControlProps {
  shell: ShellParameters;
  view: ViewParameters;
  onOpenData: () => void;
  onOpenSources: () => void;
}

const TOPIC_LABELS = [
  "Radial limit",
  "Energy weight",
  "Amplitude cutoff",
  "Outflow cones",
  "Pressure ledger",
  "Re 86.6k 3D split",
  "Global section audit",
  "Nested-ball tide",
];

function displayNumber(value: number) {
  if (value === 0) return "0";
  if (Math.abs(value) < 0.001 || Math.abs(value) >= 10000) return value.toExponential(3);
  return Number(value.toPrecision(5)).toString();
}

function ResearchSlider({
  label,
  value,
  valueText,
  min,
  max,
  step,
  onChange,
}: {
  label: string;
  value: number;
  valueText: string;
  min: number;
  max: number;
  step: number;
  onChange: (value: number) => void;
}) {
  const id = useId();
  return (
    <div className="sphere-research-slider">
      <div>
        <label htmlFor={id}>{label}</label>
        <output htmlFor={id}>{valueText}</output>
      </div>
      <input
        id={id}
        type="range"
        min={min}
        max={max}
        step={step}
        value={value}
        aria-valuetext={valueText}
        onChange={(event) => onChange(Number(event.currentTarget.value))}
      />
    </div>
  );
}

export function SphereResearchControls({ state, onChange }: ResearchControlProps) {
  const parameters = state.parameters;
  const phaseDegrees = (parameters.phase * 180) / Math.PI;
  const updateParameters = (change: Partial<SphereModeParameters>) =>
    onChange({ ...state, parameters: { ...parameters, ...change } });
  return (
    <section
      className="math-control-section sphere-research-controls"
      aria-labelledby="sphere-research-controls-title"
    >
      <h3 id="sphere-research-controls-title">
        Research layer <span>{state.enabled ? "On" : "Off"}</span>
      </h3>
      <label className="sphere-research-toggle">
        <input
          type="checkbox"
          checked={state.enabled}
          onChange={(event) => onChange({ ...state, enabled: event.currentTarget.checked })}
        />
        Show research layer
      </label>
      <ResearchSlider
        label="Angular mode m"
        value={parameters.mode}
        valueText={String(parameters.mode)}
        min={1}
        max={SPHERE_MODE_LIMITS.maximumMode}
        step={1}
        onChange={(mode) => updateParameters({ mode })}
      />
      <div className="sphere-research-presets" role="group" aria-label="Angular mode presets">
        {SPHERE_MODE_PRESETS.map((mode) => (
          <button
            type="button"
            key={mode}
            aria-pressed={parameters.mode === mode}
            onClick={() => updateParameters({ mode })}
          >
            m = {mode}
          </button>
        ))}
      </div>
      <ResearchSlider
        label="Pattern intensity ε"
        value={parameters.amplitude}
        valueText={parameters.amplitude.toFixed(2)}
        min={0}
        max={SPHERE_MODE_LIMITS.maximumAmplitude}
        step={0.01}
        onChange={(amplitude) => updateParameters({ amplitude })}
      />
      <ResearchSlider
        label="Phase φ"
        value={phaseDegrees}
        valueText={`${Number(phaseDegrees.toFixed(1))}°`}
        min={0}
        max={360}
        step={1}
        onChange={(degrees) => updateParameters({ phase: (degrees * Math.PI) / 180 })}
      />
      <p className="sphere-research-control-note">
        Intensity colors the existing sphere. Phase turns the pattern; neither control displaces the
        surface.
      </p>
      <div className="sphere-research-color-key" aria-label="Research color key">
        <span className="sphere-research-positive">Positive Hₘ</span>
        <span className="sphere-research-negative">Negative Hₘ</span>
      </div>
    </section>
  );
}

function Disclosure({
  title,
  children,
  open = false,
}: {
  title: string;
  children: ReactNode;
  open?: boolean;
}) {
  return (
    <details className="sphere-research-disclosure" open={open}>
      <summary>
        <span>{title}</span>
        <ChevronDown size={16} aria-hidden="true" />
      </summary>
      <div>{children}</div>
    </details>
  );
}

function SphereModeInspector({
  state,
  shell,
  view,
}: Pick<ResearchPanelProps, "state" | "shell" | "view">) {
  const [profileWindow, setProfileWindow] = useState<"circumference" | "wavelength">(
    "circumference",
  );
  const id = useId();
  const parameters = state.parameters;
  const geometry = sliceGeometry(shell, view.hidden4, view.hidden5);
  const peak = sphereModeSlicePeak(shell.outerRadius, view.hidden4, view.hidden5, parameters);
  const samples = useMemo(
    () =>
      sampleSphereModeEquator(
        shell.outerRadius,
        view.hidden4,
        view.hidden5,
        parameters,
        profileWindow,
      ),
    [shell.outerRadius, view.hidden4, view.hidden5, parameters, profileWindow],
  );
  const angleExtent =
    profileWindow === "wavelength" ? (2 * Math.PI) / parameters.mode : 2 * Math.PI;
  const profile = useMemo(
    () =>
      samples
        .map((point, index) => {
          const x = 54 + (point.theta / angleExtent) * 502;
          const y = 100 - (point.value / SPHERE_MODE_LIMITS.maximumAmplitude) * 70;
          return `${index === 0 ? "M" : "L"}${x.toFixed(3)},${y.toFixed(3)}`;
        })
        .join(" "),
    [samples, angleExtent],
  );
  const peakLabel =
    geometry.kind === "empty"
      ? "No slice"
      : geometry.kind === "point"
        ? "0 · point slice"
        : displayNumber(peak);
  return (
    <div className="sphere-research-mode-inspector">
      <div className="sphere-research-mode-heading">
        <div>
          <h3>A smooth angular mode on the outer sphere</h3>
          <p>
            Each full turn around the x₁–x₂ equator contains {parameters.mode} angular{" "}
            {parameters.mode === 1 ? "oscillation" : "oscillations"}.
          </p>
        </div>
        <span className="sphere-research-layer-status">
          {state.enabled ? "Layer enabled" : "Layer hidden"}
        </span>
      </div>
      <div className="sphere-research-equation">
        Hₘ(x) = ε Re[exp(iφ) ((x₁ + ix₂) / R)ᵐ], |x| = R
      </div>
      <p className="sphere-research-body">
        R is the original five-dimensional outer radius. This smooth angular illustration changes
        the surface colors while the coordinates, gold cap, and full-dimensional integrals retain
        their existing definitions.
      </p>
      {view.mode === "projection" ? (
        <p className="sphere-research-view-note">
          The research layer is shown in <strong>3D slice</strong> mode. Select that view above to
          see it on the sphere. The values below describe the configured slice at the current hidden
          coordinates.
        </p>
      ) : null}
      <div className="sphere-research-metrics">
        <div>
          <span>Full-sphere intensity ε</span>
          <strong>{displayNumber(parameters.amplitude)}</strong>
          <small>Angular color intensity</small>
        </div>
        <div>
          <span>Visible radius ρ / R</span>
          <strong>
            {geometry.kind === "empty"
              ? "No slice"
              : displayNumber(geometry.outerRadius / shell.outerRadius)}
          </strong>
          <small>ρ² = R² − x₄² − x₅²</small>
        </div>
        <div>
          <span>
            {state.enabled && view.mode === "slice"
              ? "Slice-equator peak"
              : "Configured slice peak"}
          </span>
          <strong>{peakLabel}</strong>
          <small>ε(ρ / R)ᵐ</small>
        </div>
      </div>
      <p className="sphere-research-attenuation">
        Hidden coordinates attenuate the pattern by (ρ / R)ᵐ. The colors and plot use the fixed
        intensity scale ±0.8, so a weaker slice stays visibly weaker.
      </p>
      <figure className="sphere-research-profile">
        <figcaption>
          <div>
            <strong>Slice-equator profile</strong>
            <span>x₃ = 0 · Hₘ(θ) = ε(ρ/R)ᵐ cos(mθ + φ)</span>
          </div>
          <div
            className="sphere-research-profile-switch"
            role="group"
            aria-label="Angular profile window"
          >
            <button
              type="button"
              aria-pressed={profileWindow === "circumference"}
              onClick={() => setProfileWindow("circumference")}
            >
              Full circle
            </button>
            <button
              type="button"
              aria-pressed={profileWindow === "wavelength"}
              onClick={() => setProfileWindow("wavelength")}
            >
              One wavelength
            </button>
          </div>
        </figcaption>
        {geometry.kind === "shell" ? (
          <svg
            viewBox="0 0 600 214"
            role="img"
            aria-label={`Calculated mode ${parameters.mode} profile on the slice equator. Peak ${displayNumber(peak)}. Fixed vertical scale from negative 0.8 to positive 0.8. ${profileWindow === "circumference" ? "A full angular circumference." : "One angular wavelength."}`}
          >
            <defs>
              <clipPath id={`${id}-positive`}>
                <rect x="54" y="29" width="502" height="71" />
              </clipPath>
              <clipPath id={`${id}-negative`}>
                <rect x="54" y="100" width="502" height="71" />
              </clipPath>
            </defs>
            <path d="M54 30H556 M54 170H556" className="sphere-research-profile-grid" />
            <path d="M54 30V170 M54 100H556" className="sphere-research-profile-axis" />
            <path
              d={profile}
              fill="none"
              stroke="#73d8dd"
              strokeWidth="2"
              clipPath={`url(#${id}-positive)`}
            />
            <path
              d={profile}
              fill="none"
              stroke="#b7a2ff"
              strokeWidth="2"
              clipPath={`url(#${id}-negative)`}
            />
            <text x="44" y="35" textAnchor="end">
              +0.8
            </text>
            <text x="44" y="105" textAnchor="end">
              0
            </text>
            <text x="44" y="175" textAnchor="end">
              −0.8
            </text>
            <text x="54" y="197">
              0°
            </text>
            <text x="305" y="197" textAnchor="middle">
              angular position θ
            </text>
            <text x="556" y="197" textAnchor="end">
              {profileWindow === "circumference"
                ? "360°"
                : `${displayNumber(360 / parameters.mode)}°`}
            </text>
          </svg>
        ) : (
          <div className="sphere-research-empty-profile">
            {geometry.kind === "empty"
              ? "This slice is outside the outer sphere, so it has no surface pattern."
              : "This slice is a single point. Hₘ is zero there, and there is no equatorial circle."}
          </div>
        )}
      </figure>
      <Disclosure title="How this connects to the 3D research track">
        <h4>{THREE_D_TRACK.title}</h4>
        <p className="sphere-research-technical">{THREE_D_TRACK.technicalTitle}</p>
        {THREE_D_TRACK.explanation.map((paragraph) => (
          <p key={paragraph}>{paragraph}</p>
        ))}
        <p className="sphere-research-scope">
          <strong>Mathematical scope.</strong> {THREE_D_TRACK.scopeNote}
        </p>
        <p className="sphere-research-analogy-label">Human analogy</p>
        <blockquote>{THREE_D_TRACK.analogy}</blockquote>
        <p>
          The sphere intensity ε is a color coefficient in Hₘ. It is separate from the torus
          explorer’s relative radial displacement δr/a.
        </p>
      </Disclosure>
    </div>
  );
}

export function SphereResearchPanel({
  state,
  onChange,
  shell,
  view,
  onOpenData,
  onOpenSources,
}: ResearchPanelProps) {
  const result = ANALYTICAL_RESULTS.find((item) => item.id === state.focus);
  const modeFocus = state.focus === "modes" || !result;
  return (
    <section
      className="sphere-research-panel"
      id="sphere-research-panel"
      aria-labelledby="sphere-research-panel-title"
    >
      <header className="sphere-research-panel-heading">
        <div>
          <span className="sphere-research-eyebrow">Coordinated research inspector</span>
          <h2 id="sphere-research-panel-title">Research on this sphere</h2>
        </div>
        <div className="sphere-research-actions">
          <button type="button" onClick={onOpenData}>
            Compare data
          </button>
          <button type="button" onClick={onOpenSources}>
            Sources
          </button>
        </div>
      </header>
      <nav className="sphere-research-topics" aria-label="Research topics on the sphere">
        <button
          type="button"
          aria-pressed={modeFocus}
          onClick={() => onChange({ ...state, focus: "modes" })}
        >
          3D modes
        </button>
        {ANALYTICAL_RESULTS.map((item, index) => (
          <button
            type="button"
            key={item.id}
            aria-pressed={state.focus === item.id}
            onClick={() => onChange({ ...state, focus: item.id })}
          >
            {TOPIC_LABELS[index]}
          </button>
        ))}
      </nav>
      <div className="sphere-research-topic-content">
        {modeFocus ? (
          <SphereModeInspector state={state} shell={shell} view={view} />
        ) : (
          <article
            className="sphere-research-result"
            key={result.id}
            aria-labelledby={`${result.id}-sphere-title`}
          >
            <div className="sphere-research-result-heading">
              <span className="sphere-research-eyebrow">
                Researcher-reported analytical result {result.number}
              </span>
              <h3 id={`${result.id}-sphere-title`}>{result.technicalTitle}</h3>
              <div className="sphere-research-equation">{result.formula}</div>
            </div>
            <div className="sphere-research-result-layout">
              <div className="sphere-research-diagram">
                <ResultDiagram number={result.number} />
              </div>
              <div className="sphere-research-result-copy">
                <p className="sphere-research-body">{result.explanation}</p>
                <p className="sphere-research-scope">
                  <strong>Mathematical scope.</strong> {result.scopeNote}
                </p>
              </div>
            </div>
            <Disclosure title="Human analogy & original framing">
              <h4>{result.title}</h4>
              <blockquote>{result.analogy}</blockquote>
            </Disclosure>
            <Disclosure title="Evidence needed to audit this result">
              <ul>
                {result.evidenceNeeded.map((item) => (
                  <li key={item}>{item}</li>
                ))}
              </ul>
            </Disclosure>
          </article>
        )}
      </div>
      <footer className="sphere-research-panel-footer">
        <p>
          Angular illustration paired with inspected Modules 30–32 Lean 4.35.0 proofs (Theorems
          63–80), Module 33’s 34-module / 339-declaration audit, and Track 1’s ReΓ = 86,603
          broadband 3D reconnection scaling summary.
        </p>
        <a href="/research">Full research narrative</a>
      </footer>
    </section>
  );
}
