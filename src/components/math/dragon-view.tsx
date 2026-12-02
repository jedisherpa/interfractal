import {
  Component,
  Suspense,
  lazy,
  useId,
  useMemo,
  useState,
  useEffect,
  type ReactNode,
} from "react";
import {
  ArrowDownToLine,
  Box,
  Check,
  Image,
  Orbit,
  RotateCcw,
  Sparkles,
  Pause,
  Play,
  Layers,
} from "lucide-react";
import {
  buildDragonGeometry,
  DEFAULT_DRAGON_PARAMETERS,
  DRAGON_SHELL,
  type DragonParameters,
} from "../../lib/math/dragon.ts";
import { buildDragonSolidGeometry, type DragonSolidQuality } from "../../lib/math/dragon-solid.ts";
import { sliceGeometry } from "../../lib/math/kernel.ts";
import "./math.css";
import "./dragon-view.css";

const DragonScene = lazy(() =>
  import("./dragon-scene.tsx").then((module) => ({ default: module.DragonScene })),
);
const ARTWORK = "/dragon/shell-dragon.png";
const ARTWORK_SLICE = sliceGeometry(
  DRAGON_SHELL,
  DEFAULT_DRAGON_PARAMETERS.hidden4,
  DEFAULT_DRAGON_PARAMETERS.hidden5,
);
type ViewMode = "artwork" | "sculpture" | "structure";

function Range({
  label,
  value,
  min,
  max,
  step,
  display,
  onChange,
}: {
  label: string;
  value: number;
  min: number;
  max: number;
  step: number;
  display?: string;
  onChange: (value: number) => void;
}) {
  const id = useId();
  return (
    <div className="dragon-range">
      <div>
        <label htmlFor={id}>{label}</label>
        <output htmlFor={id}>{display ?? value.toFixed(2)}</output>
      </div>
      <input
        id={id}
        type="range"
        min={min}
        max={max}
        step={step}
        value={value}
        onChange={(event) => onChange(Number(event.target.value))}
      />
    </div>
  );
}

class DragonBoundary extends Component<
  { children: ReactNode; onArtwork: () => void },
  { failed: boolean }
> {
  state = { failed: false };
  static getDerivedStateFromError() {
    return { failed: true };
  }
  render() {
    return this.state.failed ? (
      <div className="dragon-unavailable" role="status">
        <p>The interactive view could not load.</p>
        <button type="button" className="math-secondary" onClick={this.props.onArtwork}>
          Return to artwork
        </button>
      </div>
    ) : (
      this.props.children
    );
  }
}

export function DragonView() {
  const [quality, setQuality] = useState<DragonSolidQuality>("standard");
  useEffect(() => {
    const query = window.matchMedia("(max-width: 760px)");
    const update = () => setQuality(query.matches ? "mobile" : "standard");
    update();
    query.addEventListener("change", update);
    return () => query.removeEventListener("change", update);
  }, []);
  const [mode, setMode] = useState<ViewMode>("sculpture");
  const [parameters, setParameters] = useState<DragonParameters>({ ...DEFAULT_DRAGON_PARAMETERS });
  const [showShell, setShowShell] = useState(true);
  const [showFibers, setShowFibers] = useState(true);
  const [radiance, setRadiance] = useState(0.6);
  const [resetKey, setResetKey] = useState(0);
  const [motion, setMotion] = useState(false);
  useEffect(() => {
    const query = window.matchMedia("(prefers-reduced-motion: reduce)");
    setMotion(!query.matches);
    const update = () => setMotion(!query.matches);
    query.addEventListener("change", update);
    return () => query.removeEventListener("change", update);
  }, []);
  const [unavailable, setUnavailable] = useState(false);
  const geometry = useMemo(() => buildDragonGeometry(parameters), [parameters]);
  const solid = useMemo(() => buildDragonSolidGeometry(parameters, quality), [parameters, quality]);
  const displayedRadii = mode === "artwork" ? ARTWORK_SLICE : geometry;
  const change = (update: Partial<DragonParameters>) => {
    setParameters((current) => ({ ...current, ...update }));
  };
  const switchView = (next: ViewMode) => {
    setMode(next);
    setUnavailable(false);
  };
  const resetCamera = () => {
    setUnavailable(false);
    setResetKey((key) => key + 1);
  };
  const reset = () => {
    setParameters({ ...DEFAULT_DRAGON_PARAMETERS });
    setShowShell(true);
    setShowFibers(true);
    setRadiance(0.6);
    setUnavailable(false);
    setResetKey((key) => key + 1);
  };

  return (
    <main className="math-app dragon-app" data-testid="dragon-view">
      <header className="math-header dragon-header">
        <a href="/math" className="math-brand" aria-label="Interfractal mathematical instrument">
          <span className="math-logo">
            <Orbit size={25} strokeWidth={1.3} />
          </span>
          <span>
            INTERFRACTAL<small>Mathematical instrument</small>
          </span>
        </a>
        <nav className="dragon-header-links" aria-label="View navigation">
          <a href="/math" className="math-quiet">
            Mathematical instrument
          </a>
          <a href="/dragon" className="dragon-current" aria-current="page">
            <Sparkles size={16} />
            Dragon view
          </a>
        </nav>
      </header>

      <div className="dragon-heading">
        <div>
          <p className="dragon-eyebrow">EARTH WITHIN · DRAGON BETWEEN</p>
          <h1>The worldkeeper</h1>
          <p>A cosmic dragon woven from curves, holding Earth within a five-dimensional shell.</p>
        </div>
        <div className="dragon-mode" role="group" aria-label="Dragon view mode">
          <button
            type="button"
            aria-pressed={mode === "sculpture"}
            onClick={() => switchView("sculpture")}
          >
            <Sparkles size={17} /> Cosmic
          </button>
          <button
            type="button"
            aria-pressed={mode === "structure"}
            onClick={() => switchView("structure")}
          >
            <Layers size={17} /> Structure
          </button>
          <button
            type="button"
            aria-pressed={mode === "artwork"}
            onClick={() => switchView("artwork")}
          >
            <Image size={17} /> Artwork
          </button>
        </div>
      </div>

      <div className="dragon-workspace">
        <section
          className="dragon-stage-panel"
          aria-label={mode === "artwork" ? "Dragon artwork" : "Interactive dragon geometry"}
        >
          <div className="dragon-stage">
            {mode === "artwork" ? (
              <img
                className="dragon-artwork"
                src={ARTWORK}
                width={1254}
                height={1254}
                alt="A luminous geometric dragon cradles Earth at the center of a translucent outer shell. Its wings, horns and curling body occupy the space between the two spheres."
                fetchPriority="high"
              />
            ) : (
              <DragonBoundary key={resetKey} onArtwork={() => switchView("artwork")}>
                <Suspense
                  fallback={
                    <div className="dragon-unavailable" role="status">
                      Preparing the geometric view…
                    </div>
                  }
                >
                  <DragonScene
                    geometry={geometry}
                    solid={solid}
                    showStructure={mode === "structure"}
                    motion={motion}
                    radiance={radiance}
                    showShell={showShell}
                    showFibers={showFibers}
                    resetKey={resetKey}
                    onUnavailable={() => setUnavailable(true)}
                  />
                </Suspense>
              </DragonBoundary>
            )}
          </div>
          <div className="dragon-stage-caption">
            <p>
              {mode === "artwork"
                ? "An artistic interpretation of the computed dragon framework."
                : "Drag to orbit · pinch or scroll to explore"}
            </p>
            {mode === "artwork" ? (
              <a href={ARTWORK} download="interfractal-shell-dragon.png">
                <ArrowDownToLine size={16} />
                Save image
              </a>
            ) : (
              <div className="dragon-playback">
                <button
                  type="button"
                  onClick={() => setMotion((value) => !value)}
                  aria-pressed={!motion}
                >
                  {motion ? <Pause size={16} /> : <Play size={16} />}
                  {motion ? "Pause" : "Play"}
                </button>
                <button type="button" onClick={resetCamera} aria-label="Reset camera">
                  <RotateCcw size={16} />
                </button>
              </div>
            )}
          </div>
          {unavailable && (
            <p className="dragon-context-notice" role="status">
              Your browser could not display the 3D scene.{" "}
              <button type="button" onClick={() => switchView("artwork")}>
                View the artwork
              </button>{" "}
              or{" "}
              <button type="button" onClick={reset}>
                retry the geometry
              </button>
              .
            </p>
          )}
        </section>

        <aside className="dragon-inspector" aria-label="Dragon shell mathematics">
          <div className="dragon-inspector-title">
            <span>
              <Orbit size={18} />
              Inside the geometry
            </span>
            {mode !== "artwork" && (
              <button type="button" onClick={reset} aria-label="Reset dragon settings">
                <RotateCcw size={16} />
              </button>
            )}
          </div>
          <dl className="dragon-boundaries">
            <div>
              <dt>
                <span className="dragon-key dragon-key-earth" />
                Earth · inner sphere
              </dt>
              <dd>{displayedRadii.innerRadius.toFixed(5)}</dd>
            </div>
            <div>
              <dt>
                <span className="dragon-key dragon-key-shell" />
                Outer shell · 3D slice
              </dt>
              <dd>{displayedRadii.outerRadius.toFixed(5)}</dd>
            </div>
          </dl>
          <p className="dragon-equation">0.8 ≤ ‖x‖₅ ≤ 2.4</p>
          <p className="dragon-small">
            The hidden coordinates determine the visible radii: ρ² = R² − x₄² − x₅².
          </p>

          {mode === "artwork" ? (
            <div className="dragon-artwork-intro">
              <h2>Explore the structure</h2>
              <p>
                Orbit the sculpted dragon, move through the hidden coordinates, and change the
                harmonic colors.
              </p>
              <button
                type="button"
                className="math-tour-trigger"
                onClick={() => switchView("sculpture")}
              >
                <Box size={17} />
                Explore the dragon
              </button>
              <p className="dragon-small">
                The artwork uses the default slice. The sculpture is generated from bounded
                parametric surfaces.
              </p>
            </div>
          ) : (
            <>
              <section className="dragon-controls" aria-label="Hidden coordinate controls">
                <h2>The hidden dimensions</h2>
                <Range
                  label="Fourth coordinate x₄"
                  value={parameters.hidden4}
                  min={-0.5}
                  max={0.5}
                  step={0.01}
                  onChange={(hidden4) => change({ hidden4 })}
                />
                <Range
                  label="Fifth coordinate x₅"
                  value={parameters.hidden5}
                  min={-0.5}
                  max={0.5}
                  step={0.01}
                  onChange={(hidden5) => change({ hidden5 })}
                />
              </section>
              <section className="dragon-controls" aria-label="Harmonic color controls">
                <h2>Harmonic color</h2>
                <p className="dragon-small">Hₘ = 0.35 Re[eⁱφ ((x₁ + ix₂)/2.4)ᵐ]</p>
                <div className="dragon-mode-presets" role="group" aria-label="Harmonic mode">
                  {[1, 4, 6, 12, 16].map((value) => (
                    <button
                      type="button"
                      key={value}
                      aria-pressed={parameters.mode === value}
                      onClick={() => change({ mode: value })}
                    >
                      m = {value}
                    </button>
                  ))}
                </div>
                <Range
                  label="Phase φ"
                  value={Math.round((parameters.phase * 180) / Math.PI)}
                  min={0}
                  max={360}
                  step={1}
                  display={`${Math.round((parameters.phase * 180) / Math.PI)}°`}
                  onChange={(degrees) => change({ phase: (degrees * Math.PI) / 180 })}
                />
                <p className="dragon-small">
                  Mode and phase color the surface using the source harmonic, with enhanced contrast
                  to reveal weak modes. Moving light leaves the surface fixed.
                </p>
              </section>
              <fieldset className="dragon-layer-controls">
                <legend>Visible layers</legend>
                <label>
                  <input
                    type="checkbox"
                    checked={showShell}
                    onChange={(event) => setShowShell(event.target.checked)}
                  />
                  Shell boundary &amp; gold cap
                </label>
                <label>
                  <input
                    type="checkbox"
                    checked={showFibers}
                    onChange={(event) => setShowFibers(event.target.checked)}
                  />
                  Linked Hopf fibers
                </label>
              </fieldset>
              <Range
                label="Glow"
                value={radiance}
                min={0}
                max={1}
                step={0.05}
                display={`${Math.round(radiance * 100)}%`}
                onChange={setRadiance}
              />
              <div className="dragon-bounds-status" role="status">
                <Check size={16} />
                {solid.certification.violationCount === 0 &&
                solid.certification.fiberViolationCount === 0
                  ? "Core surfaces & fiber paths fit the shell"
                  : "Geometry extends beyond the shell"}
              </div>
              <p className="dragon-small">
                {solid.certification.triangleCount.toLocaleString("en-US")} surface facets ·{" "}
                {solid.certification.fiberSegmentCount.toLocaleString("en-US")} fiber segments
                <br />
                5D radius{" "}
                {Math.min(
                  solid.certification.min5DNorm,
                  solid.certification.fiberMin5DNorm,
                ).toFixed(3)}
                –
                {Math.max(
                  solid.certification.max5DNorm,
                  solid.certification.fiberMax5DNorm,
                ).toFixed(3)}
                <br />
                Bounds cover surfaces and curve centerlines. Glow represents illumination.
              </p>
            </>
          )}
          <div className="dragon-source-note">
            <p>
              Transported curves and swept surfaces shape the dragon. The 5D norm bounds its
              geometry; the harmonic controls its color. Earth is the inner sphere of this slice.
            </p>
            <a href="/math">Explore the mathematical instrument →</a>
            <p className="dragon-earth-credit">
              Earth imagery:{" "}
              <a href="https://svs.gsfc.nasa.gov/2915/" target="_blank" rel="noreferrer">
                NASA / GSFC
              </a>
            </p>
          </div>
        </aside>
      </div>
    </main>
  );
}
