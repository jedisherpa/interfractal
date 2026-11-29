import {
  Component,
  Suspense,
  lazy,
  useCallback,
  useEffect,
  useId,
  useMemo,
  useState,
  type ReactNode,
} from "react";
import { RotateCcw } from "lucide-react";
import {
  AZIMUTHAL_GEOMETRY,
  AZIMUTHAL_MODE_PRESETS,
  azimuthalCorrugation,
  azimuthalResolution,
  sampleAzimuthalProfile,
  type AzimuthalParameters,
} from "../../lib/math/azimuthal-modes.ts";
import "./azimuthal-mode-explorer.css";

const AzimuthalModeScene = lazy(() => import("./azimuthal-mode-scene.tsx"));
const REFERENCE = Object.freeze({ mode: 0, amplitude: 0, phase: 0 });

class ModeSceneBoundary extends Component<
  { children: ReactNode; fallback: ReactNode; onUnavailable: () => void },
  { failed: boolean }
> {
  state = { failed: false };
  static getDerivedStateFromError() {
    return { failed: true };
  }
  componentDidCatch() {
    this.props.onUnavailable();
  }
  render() {
    return this.state.failed ? this.props.fallback : this.props.children;
  }
}

function topViewPath(parameters: AzimuthalParameters): string {
  const segments = azimuthalResolution(parameters.mode).azimuthalSegments;
  const { majorRadius: R, minorRadius: a } = AZIMUTHAL_GEOMETRY;
  const contour = (sign: number, reverse: boolean) => {
    const points: string[] = [];
    for (let i = 0; i <= segments; i += 1) {
      const theta = (2 * Math.PI * (reverse ? segments - i : i)) / segments;
      const radius = R + sign * a + a * azimuthalCorrugation(theta, parameters);
      const x = 150 + 34 * radius * Math.cos(theta);
      const y = 122 - 34 * radius * Math.sin(theta);
      points.push(`${i === 0 ? "M" : "L"}${x.toFixed(3)},${y.toFixed(3)}`);
    }
    return `${points.join(" ")} Z`;
  };
  return `${contour(1, false)} ${contour(-1, true)}`;
}

function TopViewFallback({
  parameters,
  loading = false,
  onRetry,
}: {
  parameters: AzimuthalParameters;
  loading?: boolean;
  onRetry?: () => void;
}) {
  const gradient = useId().replaceAll(":", "");
  const reference = useMemo(() => topViewPath(REFERENCE), []);
  const corrugated = useMemo(() => topViewPath(parameters), [parameters]);
  const panels = [
    {
      id: "reference",
      title: "Axisymmetric reference",
      description: "m = 0 · undeformed",
      path: reference,
      color: "#73d8dd",
    },
    {
      id: "mode",
      title: "Azimuthal mode",
      description: `m = ${parameters.mode} · ε = ${parameters.amplitude.toFixed(2)}`,
      path: corrugated,
      color: "#f7c77e",
    },
  ];
  return (
    <div className="azimuthal-fallback">
      <p className="azimuthal-fallback-status" role="status">
        {loading
          ? "Preparing 3D · exact top views shown below"
          : "3D unavailable · exact 2D top views remain interactive"}
        {onRetry ? (
          <button type="button" onClick={onRetry}>
            Retry 3D
          </button>
        ) : null}
      </p>
      <div className="azimuthal-pair">
        {panels.map((panel) => (
          <figure
            className={`azimuthal-ring-panel azimuthal-ring-panel-${panel.id}`}
            key={panel.id}
          >
            <figcaption className="azimuthal-ring-caption">
              <span className={`azimuthal-key azimuthal-key-${panel.id}`}>{panel.title}</span>
              <strong>{panel.description}</strong>
            </figcaption>
            <svg
              className="azimuthal-top-view"
              viewBox="0 0 300 244"
              role="img"
              aria-label={`${panel.title}, orthographic top projection`}
            >
              <defs>
                <linearGradient id={`${gradient}-${panel.id}`} x1="0" y1="0" x2="1" y2="1">
                  <stop offset="0%" stopColor={panel.color} stopOpacity="0.75" />
                  <stop offset="100%" stopColor={panel.color} stopOpacity="0.12" />
                </linearGradient>
              </defs>
              {[40, 75, 110].map((radius) => (
                <circle
                  key={radius}
                  cx="150"
                  cy="122"
                  r={radius}
                  fill="none"
                  stroke="#27404e"
                  strokeWidth="0.6"
                />
              ))}
              <path
                d={panel.path}
                fill={`url(#${gradient}-${panel.id})`}
                fillRule="evenodd"
                stroke={panel.color}
                strokeWidth="0.6"
              />
            </svg>
            <div className="azimuthal-coordinate-note">
              Top projection · physical z normal to the view
            </div>
          </figure>
        ))}
      </div>
    </div>
  );
}

function CosinePlot({ parameters }: { parameters: AzimuthalParameters }) {
  const [window, setWindow] = useState<"circumference" | "wavelength">("circumference");
  const points = useMemo(() => sampleAzimuthalProfile(parameters, window), [parameters, window]);
  const path = useMemo(
    () =>
      points
        .map((point, index) => {
          const x = (960 * index) / (points.length - 1);
          const y = 76 - (61 * point.value) / AZIMUTHAL_GEOMETRY.maximumAmplitude;
          return `${index === 0 ? "M" : "L"}${x.toFixed(2)},${y.toFixed(2)}`;
        })
        .join(" "),
    [points],
  );
  const singleWave = window === "wavelength";
  return (
    <figure className="azimuthal-plot">
      <figcaption className="azimuthal-plot-heading">
        <div>
          <h3>Unwrap the ring</h3>
          <p>
            Radial displacement <span>δr/a = ε cos(mθ + φ)</span>
          </p>
        </div>
        <div className="azimuthal-plot-switch" aria-label="Azimuth plot extent">
          <button
            type="button"
            aria-pressed={!singleWave}
            onClick={() => setWindow("circumference")}
          >
            Whole ring
          </button>
          <button type="button" aria-pressed={singleWave} onClick={() => setWindow("wavelength")}>
            One wavelength
          </button>
        </div>
      </figcaption>
      <div className="azimuthal-plot-area">
        <div className="azimuthal-y-labels" aria-hidden="true">
          <span>+0.8</span>
          <span>0</span>
          <span>−0.8</span>
        </div>
        <svg
          viewBox="0 0 960 152"
          preserveAspectRatio="none"
          role="img"
          aria-label={`${singleWave ? "One wavelength" : "Full circumference"} of mode ${parameters.mode}: normalized radial displacement has amplitude ${parameters.amplitude.toFixed(2)} and phase ${((parameters.phase * 180) / Math.PI).toFixed(0)} degrees.`}
        >
          {[15, 76, 137].map((y) => (
            <line className="azimuthal-plot-grid" x1="0" x2="960" y1={y} y2={y} key={`y${y}`} />
          ))}
          {[0, 240, 480, 720, 960].map((x) => (
            <line className="azimuthal-plot-grid" x1={x} x2={x} y1="0" y2="152" key={`x${x}`} />
          ))}
          <line className="azimuthal-zero" x1="0" x2="960" y1="76" y2="76" />
          <path className="azimuthal-wave" d={path} />
        </svg>
      </div>
      <div className="azimuthal-x-labels" aria-hidden="true">
        <span>0</span>
        <span>{singleWave ? `π/${parameters.mode}` : "π"}</span>
        <span>{singleWave ? `2π/${parameters.mode}` : "2π"}</span>
      </div>
      <div className="azimuthal-plot-foot">
        <span>Azimuth θ · radians</span>
        <span>
          {singleWave
            ? `One of ${parameters.mode} identical azimuthal periods`
            : `${parameters.mode} ${parameters.mode === 1 ? "period" : "periods"} around the full circumference`}
        </span>
      </div>
    </figure>
  );
}

/** Self-contained geometric mode explorer. It neither imports DNS nor evolves a fluid. */
export default function AzimuthalModeExplorer() {
  const id = useId();
  const [mode, setMode] = useState(4);
  const [amplitude, setAmplitude] = useState(0.35);
  const [phaseDegrees, setPhaseDegrees] = useState(0);
  const [mounted, setMounted] = useState(false);
  const [unavailable, setUnavailable] = useState(false);
  const [sceneReady, setSceneReady] = useState(false);
  const [attempt, setAttempt] = useState(0);
  const [resetVersion, setResetVersion] = useState(0);
  useEffect(() => setMounted(true), []);
  const parameters = useMemo<AzimuthalParameters>(
    () => ({ mode, amplitude, phase: (phaseDegrees * Math.PI) / 180 }),
    [amplitude, mode, phaseDegrees],
  );
  const onUnavailable = useCallback(() => {
    setSceneReady(false);
    setUnavailable(true);
  }, []);
  const onReady = useCallback(() => setSceneReady(true), []);
  const retry = useCallback(() => {
    setUnavailable(false);
    setSceneReady(false);
    setAttempt((value) => value + 1);
  }, []);
  const resolution = azimuthalResolution(mode);
  const minimumRadius =
    AZIMUTHAL_GEOMETRY.majorRadius - AZIMUTHAL_GEOMETRY.minorRadius * (1 + amplitude);
  return (
    <section className="azimuthal-explorer" aria-labelledby={`${id}-title`}>
      <header className="azimuthal-heading">
        <div>
          <span className="azimuthal-eyebrow">Interactive mode geometry</span>
          <h2 id={`${id}-title`}>See the azimuthal structure</h2>
          <p>
            Compare a corrugated torus with its undeformed reference. Both 3D views share the same
            angle and scale.
          </p>
        </div>
        <span className="azimuthal-status">Geometry only</span>
      </header>

      <div className="azimuthal-controls">
        <div className="azimuthal-control azimuthal-mode-control">
          <label htmlFor={`${id}-mode`}>
            Mode number <output htmlFor={`${id}-mode`}>m = {mode}</output>
          </label>
          <input
            id={`${id}-mode`}
            type="range"
            min="1"
            max="128"
            step="1"
            value={mode}
            onChange={(event) => setMode(Number(event.target.value))}
            aria-valuetext={`${mode} azimuthal waves`}
          />
          <div className="azimuthal-presets" aria-label="Mode presets">
            {AZIMUTHAL_MODE_PRESETS.map((preset) => (
              <button
                type="button"
                key={preset}
                aria-pressed={mode === preset}
                onClick={() => setMode(preset)}
              >
                {preset}
              </button>
            ))}
          </div>
        </div>
        <div className="azimuthal-control">
          <label htmlFor={`${id}-amplitude`}>
            Radial amplitude <output htmlFor={`${id}-amplitude`}>ε = {amplitude.toFixed(2)}</output>
          </label>
          <input
            id={`${id}-amplitude`}
            type="range"
            min="0"
            max="0.8"
            step="0.01"
            value={amplitude}
            onChange={(event) => setAmplitude(Number(event.target.value))}
            aria-valuetext={`${amplitude.toFixed(2)} times the minor radius`}
          />
          <p>Displacement relative to the tube radius a.</p>
        </div>
        <div className="azimuthal-control">
          <label htmlFor={`${id}-phase`}>
            Geometric phase <output htmlFor={`${id}-phase`}>φ = {phaseDegrees}°</output>
          </label>
          <input
            id={`${id}-phase`}
            type="range"
            min="0"
            max="360"
            step="1"
            value={phaseDegrees}
            onChange={(event) => setPhaseDegrees(Number(event.target.value))}
            aria-valuetext={`${phaseDegrees} degrees of geometric phase`}
          />
          <p>Changes the pattern’s orientation; no time evolution.</p>
        </div>
      </div>

      <div className="azimuthal-visual">
        {unavailable ? (
          <TopViewFallback parameters={parameters} onRetry={retry} />
        ) : (
          <ModeSceneBoundary
            key={attempt}
            fallback={<TopViewFallback parameters={parameters} onRetry={retry} />}
            onUnavailable={onUnavailable}
          >
            {mounted ? (
              <Suspense fallback={<TopViewFallback parameters={parameters} loading />}>
                <AzimuthalModeScene
                  parameters={parameters}
                  resetVersion={resetVersion}
                  onUnavailable={onUnavailable}
                  onReady={onReady}
                />
              </Suspense>
            ) : (
              <TopViewFallback parameters={parameters} loading />
            )}
          </ModeSceneBoundary>
        )}
        <div className="azimuthal-view-tools">
          <p>
            {unavailable
              ? "2D top projections · mode, amplitude and phase controls remain active."
              : !sceneReady
                ? "The exact top projections remain usable while 3D loads."
                : amplitude === 0
                  ? "Zero amplitude · both surfaces coincide."
                  : "Drag either ring to orbit both views · scroll or pinch to zoom"}
          </p>
          {sceneReady && !unavailable ? (
            <button
              type="button"
              className="azimuthal-reset"
              onClick={() => setResetVersion((value) => value + 1)}
            >
              <RotateCcw size={14} aria-hidden="true" /> Reset view
            </button>
          ) : null}
        </div>
      </div>

      <div className="azimuthal-readouts" aria-label="Geometry parameters">
        <span>
          <small>Major / minor radius</small>
          <strong>
            R = 2.20 <i>/</i> a = 0.55
          </strong>
        </span>
        <span>
          <small>Largest radial displacement</small>
          <strong>εa = {(amplitude * AZIMUTHAL_GEOMETRY.minorRadius).toFixed(3)}</strong>
        </span>
        <span>
          <small>Minimum cylindrical radius</small>
          <strong>{minimumRadius.toFixed(3)} &gt; 0</strong>
        </span>
        <span>
          <small>Azimuthal mesh</small>
          <strong>{resolution.azimuthalSegments.toLocaleString("en-US")} segments</strong>
        </span>
      </div>

      <CosinePlot parameters={parameters} />

      <details className="azimuthal-definition">
        <summary>Exact geometry and interpretation</summary>
        <div>
          <p className="azimuthal-equation">
            r(θ, v) = R + a cos v + εa cos(mθ + φ)
            <br />
            X(θ, v) = (r cos θ, a sin v, r sin θ)
          </p>
          <p>
            The second display coordinate is physical z, the vertical direction. Angles θ and v
            range over a full turn. The reference has ε = 0; the mode surface uses integer m from 1
            to 128. All lengths here are nondimensional.
          </p>
          <p>
            The bounds R = 2.2, a = 0.55 and 0 ≤ ε ≤ 0.8 keep r ≥ 1.21, so the surface remains away
            from the axis. The mesh uses at least 32 azimuthal segments per wavelength and 32 around
            each tube section; “One wavelength” reveals individual oscillations at high m.
          </p>
          <p>
            This construction displays a prescribed mode shape. A velocity field, incompressibility
            constraint, instability growth rate, viscous evolution or merger outcome would require a
            separately specified and computed fluid model.
          </p>
        </div>
      </details>
    </section>
  );
}
