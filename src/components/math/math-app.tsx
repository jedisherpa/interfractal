import { ExplainerTheaterButton } from "@/components/instrument/explainer-theater-modal.tsx";
import {
  Component,
  Suspense,
  lazy,
  useEffect,
  useId,
  useMemo,
  useRef,
  useState,
  type ReactNode,
} from "react";
import {
  ArrowDownToLine,
  ArrowLeft,
  Check,
  ChevronRight,
  CircleDot,
  CircleHelp,
  Database,
  Layers3,
  Maximize2,
  Minimize2,
  Orbit,
  Pause,
  Play,
  RotateCcw,
  ScanLine,
  SlidersHorizontal,
  Sparkles,
  Waves,
  X,
} from "lucide-react";
import {
  DEFAULT_SELECTION,
  DEFAULT_SHELL,
  DEFAULT_VIEW,
  type MathScenario,
  type Vec5,
} from "../../lib/math/types.ts";
import {
  parseDnsDataset,
  sheddingPrediction,
  relativeBleedScale,
  relativeTurnoverRadius,
  outflowDiagnostic,
  type DnsDataset,
} from "../../lib/math/data.ts";
import { parseExperiment, MAX_EXPERIMENT_BYTES } from "../../lib/math/experiment.ts";
import { SIMULATION_RUN_TARGETS } from "../../lib/math/simulation-plan.ts";
import { SOURCE_RECORDS } from "../../lib/math/provenance.ts";
import { ANALYTICAL_RESULTS } from "../../lib/math/research-tracks.ts";
import {
  DEFAULT_SPHERE_RESEARCH_STATE,
  type SphereResearchState,
} from "../../lib/math/sphere-research-state.ts";
import {
  DEFAULT_LOCAL_CHART,
  evaluateLocalChart,
  KELVIN_SNAPSHOTS,
  type KelvinSnapshotId,
  type LocalChartColorMode,
  type LocalChartParameters,
} from "../../lib/math/local-chart.ts";
import { useEvaluation } from "./use-evaluation.ts";
import { DataTable } from "./data-table.tsx";
import { ComparisonChart } from "./comparison-chart.tsx";
import { AmrPlan } from "./amr-plan.tsx";
import { SphereResearchControls, SphereResearchPanel } from "./sphere-research-panel.tsx";
import { GUIDE_CHAPTERS, sampleGuideFrame } from "../../lib/math/guided-tour.ts";
import { COSMIC_TOUR_CHAPTERS, sampleCosmicTourFrame } from "../../lib/math/cosmic-tour.ts";
import { LeanEvidencePanel } from "./lean-evidence-panel.tsx";
import { GuidedWalkthrough } from "./guided-walkthrough.tsx";
import { useGuidedTour } from "./use-guided-tour.ts";
import { ResultDiagram } from "./research-diagrams.tsx";
import { CelestialPanel } from "./celestial-panel.tsx";
import {
  CELESTIAL_PRESETS,
  evaluateCelestialSnapshot,
  type CelestialScaleMode,
  type CelestialVantage,
  type ZodiacFrame,
} from "../../lib/math/celestial.ts";
import "./math.css";

const MathScene = lazy(() => import("./math-scene.tsx").then((m) => ({ default: m.MathScene })));
const SCENARIOS = [
  {
    id: "local-chart",
    title: "5D + Local chart",
    icon: CircleDot,
    subtitle: "5D sphere & zero-global-section local chart",
    kind: "Edition 03 · Latest blended view",
    description:
      "The 5D sphere slice (or 5D projection) and the zero-global-section local chart ball B_R blended in one stage. Slice through x₄ and x₅, paint Hₘ harmonics on the 5D outer shell, and simultaneously flex Serrin’s p_harm gauge, ∂B_R boundary flux, and linked Hopf fiber bundles inside B_R.",
  },
  {
    id: "celestial",
    title: "Celestial space",
    icon: Orbit,
    subtitle: "Live 3D solar system, lunar–solar tides & aspect harmonics",
    kind: "Live ephemeris · Poisson gravity & SO(3) frames",
    description:
      "Real-time 3D positions of the Moon, Sun, and planets from VSOP87/ELP2000 ephemerides. Earth sits inside its live ℓ = 2 lunar–solar quadrupole tidal bulge surrounded by the gold ecliptic zodiac ring, the cyan equatorial plane tilted by ε ≈ 23.44° (g₁₂), and glowing SO(3)-invariant planetary aspect chords.",
  },
  {
    id: "shell",
    title: "Shell & cap",
    icon: Layers3,
    subtitle: "A slice through five dimensions",
    kind: "Edition 02 · Exact calibration",
    description:
      "Slide through the hidden 4th and 5th dimensions like an MRI scanner. Watch the visible 3D slice change size while the full 5D integral underneath stays rock-steady.",
  },
  {
    id: "selection",
    title: "Optimal selection",
    icon: ScanLine,
    subtitle: "Fill the highest scores first",
    kind: "Edition 02 · Discrete optimum",
    description:
      "The bathtub principle in 5D: an off-center biharmonic source ranks all 2,048 five-dimensional samples, and the gold region fills the highest scores first until your mass budget is spent.",
  },
  {
    id: "capacity",
    title: "Capacity bound",
    icon: CircleDot,
    subtitle: "The speed-and-pinch exponent budget",
    kind: "Edition 02 · Formal reference",
    description:
      "Module 31 Theorem 71 proves that radial intensity growth (p) and radius shrinkage (c_R) share a strict budget (2p + c_R ≤ 1) under the theorem’s capacity hypotheses.",
  },
  {
    id: "ring",
    title: "Ring shedding",
    icon: Orbit,
    subtitle: "Explore the reported fourth-power law",
    kind: "Edition 02 · Reported prediction",
    description:
      "Under a fourth-power law (Peᵣ* ∝ ReΓ⁴), doubling the circulation Reynolds number multiplies the predicted shedding threshold by sixteen. The torus is a geometric schematic.",
  },
  {
    id: "wall",
    title: "Wall & turnover",
    icon: Waves,
    subtitle: "Compare relative scales across regimes",
    kind: "Edition 02 · Relative scaling",
    description:
      "Compare two gears from Module 31 Theorem 74: bleed onset grows with the square root of ReΓ, while turnover radius tightens with viscosity ν^(2/β*) at fixed prefactors.",
  },
  {
    id: "outflow",
    title: "One-sided outflow",
    icon: Sparkles,
    subtitle: "The one-way radial check valve",
    kind: "Edition 02 · Local diagnostic",
    description:
      "In Module 31 Theorem 75, inward motion (uᵣ < 0) is stabilizing and reads zero; only outward radial push (uᵣ > 0) raises the diagnostic toward the strict ceiling of 2.",
  },
] as const;

const GLOSSARY_TITLES = {
  ckn: "CKN (Caffarelli–Kohn–Nirenberg): the classic partial regularity framework bounding local energy and dissipation on balls B_R in 3D Navier–Stokes.",
  pHarm:
    "p_harm (Harmonic pressure gauge, Δp_harm = 0): an arbitrary harmonic function you can add to local pressure inside a ball without changing the local Poisson equation.",
  module37:
    "Module 37 (Theorem 102a): proves a 2:1 geometric asymmetry where polar compression resists blow-up twice as strongly (+24) as equatorial stretching assists it (−12).",
  so3: "SO(3) (3D rotation group): quantities that are SO(3)-invariant stay identical no matter how you rotate the 3D coordinate axes.",
} as const;

const CLEAN_STAGE_CAPTIONS: Record<MathScenario, string> = {
  "local-chart":
    "Drag to orbit the 5D sphere slice and inner local ball B_R — adjust its radius or switch between 3D slice and 5D projection.",
  celestial:
    "Live 3D ephemeris of Earth, Moon, Sun, and planets with real-time tidal geometry and SO(3)-invariant aspect chords.",
  shell:
    "Explore a 3D cross-section of a 5D spherical shell while the full five-dimensional integral stays exact underneath.",
  selection:
    "Visualizing the 5D bathtub optimum: gold fills the highest-scoring samples first up to your mass budget.",
  capacity:
    "Geometric reference for the Module 31 capacity ceiling linking radial growth (p) and radius shrinkage (c_R).",
  ring: "Schematic vortex ring exploring the fourth-power shedding threshold as circulation Reynolds number grows.",
  wall: "Comparing relative wall-bleed onset and turnover scales across circulation and viscosity regimes.",
  outflow:
    "One-way radial outflow diagnostic: inward flow reads zero while outward push approaches the strict ceiling of 2.",
};

const fmt = (value: number | undefined, digits = 5) =>
  value === undefined
    ? "…"
    : value === 0
      ? "0"
      : Math.abs(value) < 0.0001 || Math.abs(value) >= 100000
        ? value.toExponential(3)
        : Number(value.toPrecision(digits)).toLocaleString("en-US", { maximumFractionDigits: 8 });

/** Retain object identities while the tour moves only unrelated controls or its camera. */
function useStableObject<T>(value: T): T {
  const serialized = JSON.stringify(value);
  const previous = useRef({ serialized, value });
  if (previous.current.serialized !== serialized) previous.current = { serialized, value };
  return previous.current.value;
}

function Slider({
  label,
  value,
  min,
  max,
  step = 0.01,
  suffix = "",
  onChange,
  format,
}: {
  label: string;
  value: number;
  min: number;
  max: number;
  step?: number;
  suffix?: string;
  onChange: (value: number) => void;
  format?: (value: number) => string;
}) {
  const id = useId();
  return (
    <div className="math-slider">
      <div>
        <label htmlFor={id}>{label}</label>
        <output htmlFor={id}>
          {format ? format(value) : fmt(value, 4)}
          {suffix}
        </output>
      </div>
      <input
        id={id}
        aria-label={label}
        type="range"
        min={min}
        max={max}
        step={step}
        value={value}
        onChange={(e) => onChange(Number(e.target.value))}
      />
    </div>
  );
}

function LogSlider({
  label,
  value,
  min,
  max,
  onChange,
}: {
  label: string;
  value: number;
  min: number;
  max: number;
  onChange: (value: number) => void;
}) {
  const [draft, setDraft] = useState<string | null>(null);
  const inputId = useId();
  const numeric = draft === null ? value : Number(draft);
  const invalid =
    draft !== null &&
    (draft.trim() === "" || !Number.isFinite(numeric) || numeric < min || numeric > max);
  const commit = () => {
    if (!invalid && draft !== null) onChange(numeric);
    setDraft(null);
  };
  return (
    <div className="math-log-control">
      <Slider
        label={`${label} (log scale)`}
        value={Math.log10(value)}
        min={Math.log10(min)}
        max={Math.log10(max)}
        step={0.01}
        format={(x) => fmt(10 ** x, 6)}
        onChange={(x) => {
          setDraft(null);
          onChange(Math.min(max, Math.max(min, 10 ** x)));
        }}
      />
      <div className="math-exact-value">
        <label htmlFor={inputId}>Exact value</label>
        <input
          id={inputId}
          type="number"
          inputMode="decimal"
          step="any"
          aria-label={`${label} exact value`}
          aria-invalid={invalid}
          min={min}
          max={max}
          value={draft ?? value}
          onChange={(e) => setDraft(e.target.value)}
          onBlur={commit}
          onKeyDown={(e) => {
            if (e.key === "Enter") e.currentTarget.blur();
          }}
        />
      </div>
    </div>
  );
}

function Metric({
  label,
  value,
  detail,
  accent,
  title,
}: {
  label: string;
  value: ReactNode;
  detail: string;
  accent?: boolean;
  title?: string;
}) {
  return (
    <div className={`math-metric${accent ? " is-accent" : ""}`} title={title}>
      <span>{label}</span>
      <strong>{value}</strong>
      <small>{detail}</small>
    </div>
  );
}

class SceneBoundary extends Component<{ children: ReactNode }, { failed: boolean }> {
  state = { failed: false };
  static getDerivedStateFromError() {
    return { failed: true };
  }
  render() {
    return this.state.failed ? (
      <div className="math-scene-fallback">
        <Layers3 size={40} />
        <h2>Calculations remain available</h2>
        <p>
          This browser could not start the 3D renderer. The controls, numerical results, data
          comparison, and export still work.
        </p>
      </div>
    ) : (
      this.props.children
    );
  }
}

const INTERACTION_KEYS = [
  "ArrowLeft",
  "ArrowRight",
  "ArrowUp",
  "ArrowDown",
  "Home",
  "End",
  "PageUp",
  "PageDown",
  "Enter",
  " ",
];

export function MathApp() {
  const [labMode, setLabMode] = useState(false);
  const [manualScenario, setScenario] = useState<MathScenario>("local-chart");
  const [manualLocalChart, setLocalChart] = useState<LocalChartParameters>({
    ...DEFAULT_LOCAL_CHART,
  });
  const [manualResearch, setResearch] = useState<SphereResearchState>(
    DEFAULT_SPHERE_RESEARCH_STATE,
  );
  const [manualShell, setShell] = useState({ ...DEFAULT_SHELL });
  const [manualSelection, setSelection] = useState({ ...DEFAULT_SELECTION });
  const [manualView, setView] = useState({ ...DEFAULT_VIEW });
  const [pointSelection, setPointSelection] = useState<{ point: Vec5; geometryKey: string } | null>(
    null,
  );
  const [playing, setPlaying] = useState(false);
  const [kelvinPlaying, setKelvinPlaying] = useState(false);
  const [mounted, setMounted] = useState(false);
  const [panel, setPanel] = useState<"sources" | "data" | null>(null);
  const [celestialOpen, setCelestialOpen] = useState(false);
  const [celestialDate, setCelestialDate] = useState<string>(() => new Date().toISOString());
  const [celestialFrame, setCelestialFrame] = useState<ZodiacFrame>("tropical");
  const [celestialVantage, setCelestialVantage] = useState<CelestialVantage>("geocentric");
  const [celestialScaleMode, setCelestialScaleMode] = useState<CelestialScaleMode>("schematic");
  const [celestialPlaying, setCelestialPlaying] = useState(true);
  const [celestialDaysPerSec, setCelestialDaysPerSec] = useState(1 / 24);
  const [galacticMyr, setGalacticMyr] = useState(0);
  const [galacticMyrPerSec, setGalacticMyrPerSec] = useState(5);
  const [isFullscreen, setIsFullscreen] = useState(false);
  const celestialSnapshot = useMemo(() => {
    const parsed = new Date(celestialDate);
    return evaluateCelestialSnapshot(
      Number.isNaN(parsed.getTime()) ? new Date() : parsed,
      celestialFrame,
    );
  }, [celestialDate, celestialFrame]);
  const [dataset, setDataset] = useState<DnsDataset | null>(null);
  const [dataError, setDataError] = useState("");
  const [importMessage, setImportMessage] = useState("");
  const [dataText, setDataText] = useState("");
  const [manualReGamma, setReGamma] = useState(12);
  const [manualRingAspectRatio, setRingAspectRatio] = useState(0.2);
  const [manualNu, setNu] = useState(0.01);
  const [manualBeta, setBeta] = useState(2);
  const [manualRadialVelocity, setRadialVelocity] = useState(0.015);
  const [manualRadius, setRadius] = useState(1);
  const [exported, setExported] = useState(false);
  const resetCamera = useRef<(() => void) | null>(null);
  const stageRef = useRef<HTMLDivElement>(null);
  const fileInput = useRef<HTMLInputElement>(null);
  const dialog = useRef<HTMLDialogElement>(null);
  const [activeTour, setActiveTour] = useState<"guide" | "cosmic">("guide");
  const tourChapters = activeTour === "cosmic" ? COSMIC_TOUR_CHAPTERS : GUIDE_CHAPTERS;
  const tour = useGuidedTour(tourChapters);
  const guide = tour.open
    ? activeTour === "cosmic"
      ? sampleCosmicTourFrame(
          Math.min(tour.index, COSMIC_TOUR_CHAPTERS.length - 1),
          tour.reducedMotion ? 1 : tour.progress,
        )
      : sampleGuideFrame(
          Math.min(tour.index, GUIDE_CHAPTERS.length - 1),
          tour.reducedMotion ? 1 : tour.progress,
        )
    : null;
  const scenario = guide?.scenario ?? manualScenario;
  const effectiveCelestialVantage = guide?.celestial?.vantage ?? celestialVantage;
  const effectiveCelestialScaleMode = guide?.celestial?.scaleMode ?? celestialScaleMode;
  const effectiveGalacticMyr = guide?.celestial?.galacticMyr ?? galacticMyr;
  const effectiveCelestialPlaying = guide?.celestial?.playing ?? celestialPlaying;
  useEffect(() => {
    const onFsChange = () => {
      setIsFullscreen(document.fullscreenElement === stageRef.current);
    };
    document.addEventListener("fullscreenchange", onFsChange);
    return () => document.removeEventListener("fullscreenchange", onFsChange);
  }, []);
  const toggleFullscreen = () => {
    if (document.fullscreenElement) {
      void document.exitFullscreen();
    } else if (stageRef.current?.requestFullscreen) {
      void stageRef.current.requestFullscreen();
    }
  };
  useEffect(() => {
    if (!effectiveCelestialPlaying || scenario !== "celestial") return;
    let raf = 0;
    let last = performance.now();
    const tick = (now: number) => {
      const dtSec = Math.min(0.1, (now - last) / 1000);
      last = now;
      if (effectiveCelestialVantage === "galactocentric" || effectiveCelestialVantage === "local-group") {
        if (!guide?.celestial) {
          setGalacticMyr((prev) => prev + dtSec * galacticMyrPerSec);
        }
      } else {
        setCelestialDate((prev) => {
          const ms = Date.parse(prev);
          const base = Number.isNaN(ms) ? Date.now() : ms;
          return new Date(base + dtSec * celestialDaysPerSec * 86_400_000).toISOString();
        });
      }
      raf = requestAnimationFrame(tick);
    };
    raf = requestAnimationFrame(tick);
    return () => cancelAnimationFrame(raf);
  }, [
    effectiveCelestialPlaying,
    celestialDaysPerSec,
    galacticMyrPerSec,
    effectiveCelestialVantage,
    scenario,
    guide?.celestial,
  ]);
  const localChart = useStableObject(guide?.localChart ?? manualLocalChart);
  const shell = useStableObject(guide?.shell ?? manualShell);
  const selection = useStableObject(guide?.selection ?? manualSelection);
  const view = useStableObject(guide?.view ?? manualView);
  const research = useStableObject(guide?.research ?? manualResearch);
  const reGamma = guide?.reGamma ?? manualReGamma;
  const ringAspectRatio = guide?.ringAspectRatio ?? manualRingAspectRatio;
  const nu = guide?.nu ?? manualNu;
  const beta = guide?.beta ?? manualBeta;
  const radialVelocity = guide?.radialVelocity ?? manualRadialVelocity;
  const radius = guide?.radius ?? manualRadius;
  const chapter = tourChapters[Math.min(tour.index, tourChapters.length - 1)]!;
  const [evidenceFocus, setEvidenceFocus] = useState<readonly string[] | null>(null);
  const geometryKey = JSON.stringify([
    scenario,
    shell.innerRadius,
    shell.outerRadius,
    view.mode,
    view.hidden4,
    view.hidden5,
  ]);
  const picked =
    !tour.open && pointSelection?.geometryKey === geometryKey ? pointSelection.point : null;
  const setPicked = (point: Vec5 | null) =>
    setPointSelection(point ? { point, geometryKey } : null);
  const evaluation = useEvaluation(shell, selection);
  const localChartEval = useMemo(() => evaluateLocalChart(localChart), [localChart]);
  const active = SCENARIOS.find((s) => s.id === scenario)!;
  const isLocalChart = scenario === "local-chart";
  const isField =
    isLocalChart || scenario === "shell" || scenario === "selection" || scenario === "capacity";
  const researchActive = (scenario === "shell" || isLocalChart) && research.enabled;
  const researchResult = ANALYTICAL_RESULTS.find((result) => result.id === research.focus);
  const referenceRe = dataset?.metadata.bleedReferenceReGamma ?? 10,
    referenceNu = 0.01;
  const bleedScale = relativeBleedScale(reGamma, referenceRe);
  const turnoverScale = relativeTurnoverRadius(nu, referenceNu, beta);
  const outflow = outflowDiagnostic(radius, radialVelocity, nu);
  const outflowMargin = 2 - outflow;
  const bounds = dataset?.boundObservations ?? [];
  const visibleRows = useMemo(
    () => dataset?.rows.filter((row) => row.scenario === scenario) ?? [],
    [dataset, scenario],
  );
  const points = visibleRows.flatMap((row) => {
    const y = scenario === "ring" ? row.peRadial : row.bleedScale;
    return y === undefined ? [] : [{ x: row.reGamma, y, label: dataset?.metadata.run.id }];
  });

  useEffect(() => {
    setMounted(true);
  }, []);
  useEffect(() => {
    if (!panel) {
      dialog.current?.close();
      return;
    }
    dialog.current?.showModal();
  }, [panel]);
  useEffect(() => {
    if (!playing || (scenario !== "shell" && scenario !== "local-chart")) return;
    let last = performance.now();
    const id = window.setInterval(() => {
      const now = performance.now();
      const dt = Math.min((now - last) / 1000, 0.2);
      last = now;
      setShell((s) => ({ ...s, duration: Math.min(10, s.duration + dt) }));
    }, 100);
    return () => window.clearInterval(id);
  }, [playing, scenario]);
  useEffect(() => {
    if (!kelvinPlaying || !isLocalChart) return;
    const order: KelvinSnapshotId[] = ["h1-064", "h1-080", "h4-080"];
    const id = window.setInterval(() => {
      setLocalChart((c) => {
        const curr = order.indexOf(c.kelvinSnapshot ?? "h1-080");
        const next = order[(curr + 1) % order.length]!;
        return { ...c, showKelvinAsymmetry: true, kelvinSnapshot: next };
      });
    }, 2600);
    return () => window.clearInterval(id);
  }, [kelvinPlaying, isLocalChart]);
  useEffect(() => {
    if (shell.duration >= 10) setPlaying(false);
  }, [shell.duration]);

  const chooseScenario = (id: MathScenario) => {
    takeControl();
    setScenario(id);
    setPicked(null);
    setPlaying(false);
  };
  // Closing the tour restores the untouched exploration state. Interacting with a
  // demonstrated control instead adopts the current frame so it never jumps away.
  function takeControl() {
    if (!guide) return;
    setScenario(guide.scenario);
    setLocalChart({ ...guide.localChart });
    setShell({ ...guide.shell });
    setSelection({ ...guide.selection });
    setView({ ...guide.view });
    setResearch({ ...guide.research, parameters: { ...guide.research.parameters } });
    setReGamma(guide.reGamma);
    setRingAspectRatio(guide.ringAspectRatio);
    setNu(guide.nu);
    setBeta(guide.beta);
    setRadialVelocity(guide.radialVelocity);
    setRadius(guide.radius);
    if (guide.celestial) {
      setCelestialVantage(guide.celestial.vantage);
      setCelestialScaleMode(guide.celestial.scaleMode);
      setCelestialFrame(guide.celestial.frame);
      setGalacticMyr(guide.celestial.galacticMyr);
      setCelestialPlaying(guide.celestial.playing);
    }
    tour.close();
  }
  const handleManualKeyCapture = (event: React.KeyboardEvent) => {
    if (INTERACTION_KEYS.includes(event.key)) takeControl();
  };
  const startTour = () => {
    setPlaying(false);
    setPanel(null);
    setActiveTour("guide");
    tour.start(GUIDE_CHAPTERS);
    window.scrollTo({ top: 0, behavior: "auto" });
  };
  const startCosmicTour = () => {
    setPlaying(false);
    setPanel(null);
    setActiveTour("cosmic");
    tour.start(COSMIC_TOUR_CHAPTERS);
    window.scrollTo({ top: 0, behavior: "auto" });
  };
  const revealTourStage = () => {
    if (window.matchMedia("(max-width: 760px)").matches)
      window.scrollTo({ top: 0, behavior: "auto" });
  };
  const toggleTourPlayback = () => {
    tour.togglePlay();
    if (!tour.running) revealTourStage();
  };
  const openSources = (ids: readonly string[] | null = null) => {
    tour.pause();
    setEvidenceFocus(ids);
    setPanel("sources");
  };
  const openSphereResearch = (focus = research.focus) => {
    chooseScenario("shell");
    setResearch((current) => ({ ...current, enabled: true, focus }));
  };
  const importText = (text: string) => {
    try {
      if (
        text.length > MAX_EXPERIMENT_BYTES ||
        new TextEncoder().encode(text).byteLength > MAX_EXPERIMENT_BYTES
      )
        throw new Error("Choose a JSON file smaller than 4 MB.");
      const value: unknown = JSON.parse(text);
      if (
        typeof value === "object" &&
        value !== null &&
        "kind" in value &&
        value.kind === "interfractal-experiment"
      ) {
        const restored = parseExperiment(text);
        tour.close();
        setScenario(restored.scenario);
        setResearch(restored.research);
        setShell({ ...restored.shell });
        setSelection({ ...restored.selection });
        setView({ ...restored.view });
        setReGamma(restored.diagnostics.reGamma);
        setRingAspectRatio(restored.diagnostics.ringAspectRatio);
        setNu(restored.diagnostics.nu);
        setBeta(restored.diagnostics.beta);
        setRadialVelocity(restored.diagnostics.radialVelocity);
        setRadius(restored.diagnostics.radius);
        setDataset(restored.comparisonDataset);
        setPlaying(false);
        setPointSelection(null);
        resetCamera.current?.();
        setImportMessage(
          "Experiment restored. Results have been recalculated from its parameters.",
        );
      } else {
        const parsed = parseDnsDataset(text);
        setDataset(parsed);
        setImportMessage(
          `${parsed.rows.length} rows loaded · ${parsed.kind === "illustrative-fixture" ? "illustrative fixture" : "imported observations"}`,
        );
      }
      setDataError("");
      setDataText(text);
    } catch (error) {
      setImportMessage("");
      setDataError(error instanceof Error ? error.message : "Could not read this JSON file.");
    }
  };
  const loadExample = async () => {
    try {
      const response = await fetch("/math/dns-example.json");
      if (!response.ok) throw new Error("The example could not be loaded.");
      importText(await response.text());
    } catch (error) {
      setDataError(error instanceof Error ? error.message : "Could not load the example.");
    }
  };
  const exportExperiment = () => {
    const content = JSON.stringify(
      {
        schemaVersion: 1,
        kind: "interfractal-experiment",
        createdAt: new Date().toISOString(),
        scenario,
        research,
        shell,
        selection,
        view,
        diagnostics: {
          reGamma,
          ringAspectRatio,
          nu,
          beta,
          radialVelocity,
          radius,
          referenceRe,
          referenceNu,
        },
        selectedPoint: picked,
        evaluation,
        sources: SOURCE_RECORDS,
        comparisonDataset: dataset,
        numericEncoding:
          "Non-finite numeric endpoints use {number: positive-infinity|negative-infinity|nan}.",
      },
      (_key, value) =>
        typeof value === "number" && !Number.isFinite(value)
          ? {
              number:
                value === Infinity
                  ? "positive-infinity"
                  : value === -Infinity
                    ? "negative-infinity"
                    : "nan",
            }
          : value,
      2,
    );
    const url = URL.createObjectURL(new Blob([content], { type: "application/json" }));
    const anchor = document.createElement("a");
    anchor.href = url;
    anchor.download = "interfractal-experiment.json";
    anchor.click();
    window.setTimeout(() => URL.revokeObjectURL(url), 1000);
    setExported(true);
    window.setTimeout(() => setExported(false), 2000);
  };
  const reset = () => {
    tour.close();
    setLocalChart({ ...DEFAULT_LOCAL_CHART });
    setResearch(DEFAULT_SPHERE_RESEARCH_STATE);
    setShell({ ...DEFAULT_SHELL });
    setSelection({ ...DEFAULT_SELECTION });
    setView({ ...DEFAULT_VIEW });
    setPicked(null);
    setPlaying(false);
    setReGamma(12);
    setRingAspectRatio(0.2);
    setNu(0.01);
    setBeta(2);
    setRadialVelocity(0.015);
    setRadius(1);
    resetCamera.current?.();
  };

  return (
    <main
      className={`math-app${tour.open ? " math-app--guided" : ""}${!labMode ? " math-app--clean" : ""}`}
      data-testid="math-app"
      data-lab-mode={labMode ? "true" : "false"}
      data-guide-focus={tour.open ? chapter.focus : undefined}
      data-guide-chapter={tour.open ? chapter.id : undefined}
    >
      {!labMode ? (
        <div className="math-clean-toolbar" role="region" aria-label="Math stage controls">
          <div className="math-clean-toolbar-inner max-w-6xl mx-auto">
            <div className="math-clean-select-wrap">
              <active.icon size={16} strokeWidth={1.6} aria-hidden="true" />
              <label htmlFor="math-clean-scenario-select" className="math-sr-only">
                Scenario
              </label>
              <select
                id="math-clean-scenario-select"
                className="math-clean-select"
                aria-label="Mathematical scenario"
                value={scenario}
                onChange={(e) => chooseScenario(e.target.value as MathScenario)}
              >
                {SCENARIOS.map((s) => (
                  <option key={s.id} value={s.id}>
                    {s.title} — {s.subtitle}
                  </option>
                ))}
              </select>
            </div>
            <div className="math-clean-toolbar-actions">
              <button
                type="button"
                className="math-tour-trigger"
                onClick={tour.open && activeTour === "guide" ? tour.close : startTour}
                aria-label={
                  tour.open && activeTour === "guide"
                    ? "End guided tour and restore my settings"
                    : "Start guided tour"
                }
              >
                {tour.open && activeTour === "guide" ? <X size={15} /> : <Play size={15} />}
                <span>{tour.open && activeTour === "guide" ? "End tour" : "Guide me"}</span>
              </button>
              <button
                type="button"
                className="math-lab-toggle"
                onClick={() => setLabMode(true)}
                aria-label="Open Lab and Advanced controls"
              >
                <SlidersHorizontal size={15} />
                <span>Lab / Advanced</span>
              </button>
            </div>
          </div>
        </div>
      ) : (
        <>
          <header className="math-header">
            <div className="math-header-left">
              <button
                type="button"
                className="math-clean-back"
                onClick={() => setLabMode(false)}
                aria-label="Return to Clean Stage"
              >
                <ArrowLeft size={15} />
                <span>Clean Stage</span>
              </button>
              <a
                href="/math"
                className="math-brand"
                aria-label="Interfractal mathematical instrument"
              >
                <span className="math-logo">
                  <Orbit size={25} strokeWidth={1.3} />
                </span>
                <span>
                  INTERFRACTAL<small>Mathematical instrument</small>
                </span>
              </a>
            </div>
            <div className="math-header-actions">
              <ExplainerTheaterButton />
              <button
                className="math-tour-trigger"
                onClick={tour.open && activeTour === "cosmic" ? tour.close : startCosmicTour}
                aria-label={
                  tour.open && activeTour === "cosmic"
                    ? "End cosmic tour and restore my settings"
                    : "Start Attenborough-style cosmic and math tour"
                }
              >
                {tour.open && activeTour === "cosmic" ? <X size={16} /> : <Orbit size={16} />}
                <span>
                  {tour.open && activeTour === "cosmic" ? "End cosmic tour" : "Cosmic tour"}
                </span>
              </button>
              <button
                className="math-secondary"
                onClick={tour.open && activeTour === "guide" ? tour.close : startTour}
                aria-label={
                  tour.open && activeTour === "guide"
                    ? "End guided tour and restore my settings"
                    : "Start guided tour"
                }
              >
                {tour.open && activeTour === "guide" ? <X size={16} /> : <Play size={16} />}
                <span>{tour.open && activeTour === "guide" ? "End tour" : "Guide me"}</span>
              </button>
              {tour.open && (
                <button
                  className="math-quiet math-tour-mobile-play"
                  onClick={toggleTourPlayback}
                  aria-label={tour.running ? "Pause guided tour" : "Play guided tour"}
                >
                  {tour.running ? <Pause size={18} /> : <Play size={18} />}
                </button>
              )}
              <button
                className="math-quiet math-research-trigger"
                aria-label="Research layer on the five-dimensional sphere"
                aria-pressed={researchActive}
                onClick={() => {
                  takeControl();
                  if (scenario !== "shell" && !isLocalChart) openSphereResearch();
                  else setResearch((current) => ({ ...current, enabled: !current.enabled }));
                }}
              >
                <Waves size={16} />
                <span>Research layer</span>
              </button>
              <button
                className="math-quiet"
                aria-label="Celestial space and harmonic comparison"
                aria-pressed={scenario === "celestial"}
                onClick={() => {
                  takeControl();
                  setScenario("celestial");
                }}
              >
                <Orbit size={16} />
                <span>Celestial</span>
              </button>
              <button className="math-quiet" aria-label="Sources" onClick={() => openSources()}>
                <CircleHelp size={16} />
                <span>Sources</span>
              </button>
              <button
                className="math-quiet"
                aria-label="Compare data"
                onClick={() => {
                  tour.pause();
                  setPanel("data");
                }}
              >
                <Database size={16} />
                <span>Compare data</span>
                {dataset && <span className="math-count">{dataset.rows.length}</span>}
              </button>
              <button
                className="math-export"
                aria-label={exported ? "Exported" : "Export"}
                onClick={exportExperiment}
              >
                {exported ? <Check size={16} /> : <ArrowDownToLine size={16} />}
                <span>{exported ? "Exported" : "Export"}</span>
              </button>
            </div>
          </header>

          <div className="math-editions" role="navigation" aria-label="Canonical visualizer editions">
            <span className="math-editions-label">Canonical editions</span>
            <button
              type="button"
              className={isLocalChart ? "active" : ""}
              aria-pressed={isLocalChart}
              onClick={() => chooseScenario("local-chart")}
            >
              <strong>Ed. 03</strong> Blended 5D Sphere &amp; Local Chart
              <span className="math-edition-tag">Latest</span>
            </button>
            <button
              type="button"
              className={!isLocalChart ? "active" : ""}
              aria-pressed={!isLocalChart}
              onClick={() => {
                if (isLocalChart) chooseScenario("shell");
              }}
            >
              <strong>Ed. 02</strong> 5D Sphere &amp; Research
            </button>
            <a href="/environment?funnel=1" className="math-edition-link">
              <strong>Ed. 01</strong> Original Hopf Funnel
            </a>
          </div>

          <nav className="math-scenarios" aria-label="Mathematical scenarios">
            <a className="math-scenario-dragon" href="/dragon">
              <Sparkles size={17} strokeWidth={1.5} />Dragon view
            </a>
            {SCENARIOS.map((s) => (
              <button
                key={s.id}
                aria-pressed={scenario === s.id}
                className={scenario === s.id ? "active" : ""}
                onClick={() => chooseScenario(s.id)}
              >
                <s.icon size={17} strokeWidth={1.5} />
                {s.title}
              </button>
            ))}
          </nav>
        </>
      )}

      <div
        className={`math-workspace${!labMode ? " math-workspace--clean" : ""}${scenario === "shell" || isLocalChart ? " math-workspace--sphere" : ""}`}
      >
        {/* LEFT FLANKING RAIL: Simple Spatial, Local Chart, 5D Slice & Primary Geometry Controls */}
        {labMode && (
          <aside
            className="math-rail math-rail--left"
            aria-label="Geometry and coordinate controls"
          >
            <div
              className="math-manual-controls"
              onPointerDownCapture={takeControl}
              onChangeCapture={takeControl}
              onKeyDownCapture={handleManualKeyCapture}
            >
              <div className="math-controls-heading">
                <h2>
                  <SlidersHorizontal size={17} />
                  {isLocalChart
                    ? "Local chart B_R"
                    : isField
                      ? "5D space & slice"
                      : "Model parameters"}
                </h2>
                <button onClick={reset}>Reset</button>
              </div>

              {isLocalChart && (
                <section className="math-control-section" data-section-focus="geometry">
                  <h3>
                    <span>
                      Local{" "}
                      <abbr className="math-abbr" title={GLOSSARY_TITLES.ckn}>
                        CKN
                      </abbr>{" "}
                      ball
                    </span>{" "}
                    <small>no global pole</small>
                  </h3>
                  <Slider
                    label="Ball radius R"
                    value={localChart.ballRadius}
                    min={0.4}
                    max={2.2}
                    step={0.05}
                    onChange={(v) => setLocalChart((c) => ({ ...c, ballRadius: v }))}
                  />
                  <Slider
                    label="Axis-crossing m = ±1"
                    value={localChart.axisCrossingShift}
                    min={0}
                    max={1}
                    step={0.02}
                    onChange={(v) => setLocalChart((c) => ({ ...c, axisCrossingShift: v }))}
                  />
                  <Slider
                    label="∂B_R flux inflow (× |diss|)"
                    value={localChart.boundaryFluxInflow}
                    min={-2}
                    max={18}
                    step={0.1}
                    onChange={(v) => setLocalChart((c) => ({ ...c, boundaryFluxInflow: v }))}
                  />
                  <label className="math-check">
                    <input
                      type="checkbox"
                      checked={localChart.showNeighbors}
                      onChange={(e) =>
                        setLocalChart((c) => ({ ...c, showNeighbors: e.target.checked }))
                      }
                    />{" "}
                    Show overlapping neighbor charts
                  </label>
                  <label className="math-check">
                    <input
                      type="checkbox"
                      checked={localChart.showKelvinAsymmetry ?? true}
                      onChange={(e) =>
                        setLocalChart((c) => ({ ...c, showKelvinAsymmetry: e.target.checked }))
                      }
                    />{" "}
                    <span>
                      <abbr className="math-abbr" title={GLOSSARY_TITLES.module37}>
                        Module 37
                      </abbr>
                      : 2:1 resist/help &amp; Kelvin image
                    </span>
                  </label>
                {(localChart.showKelvinAsymmetry ?? true) && (
                  <>
                    <button
                      type="button"
                      className={kelvinPlaying ? "math-tour-trigger" : "math-secondary"}
                      style={{ width: "100%", justifyContent: "center", marginTop: 6 }}
                      onClick={() => setKelvinPlaying((v) => !v)}
                      aria-pressed={kelvinPlaying}
                    >
                      {kelvinPlaying ? <Pause size={14} /> : <Play size={14} />}
                      <span>{kelvinPlaying ? "Pause M37 sequence" : "Play M37 sequence"}</span>
                    </button>
                    <div
                      className="math-chart-modes"
                      style={{ gridTemplateColumns: "1fr", gap: 5, marginTop: 6 }}
                      role="group"
                      aria-label="Kelvin-image DNS snapshot"
                    >
                      {(Object.keys(KELVIN_SNAPSHOTS) as KelvinSnapshotId[]).map((id) => {
                        const s = KELVIN_SNAPSHOTS[id];
                        const activeSnap = (localChart.kelvinSnapshot ?? "h1-080") === id;
                        return (
                          <button
                            key={id}
                            type="button"
                            className="math-quiet"
                            style={{ fontSize: 11.5, padding: "5px 8px" }}
                            aria-pressed={activeSnap}
                            onClick={() => {
                              setKelvinPlaying(false);
                              setLocalChart((c) => ({ ...c, kelvinSnapshot: id }));
                            }}
                          >
                            {s.label} · Rem {s.residualPct.toFixed(1)}% ({s.ratioText})
                          </button>
                        );
                      })}
                    </div>
                  </>
                )}
                <p className="math-note">
                  Emerald polar arrows (+24) show 2× compressive resistance vs. coral equatorial
                  assist (−12); the coral halo scales with the true Kelvin-image tensor residual.
                </p>
              </section>
            )}

            {scenario === "celestial" && (
              <section className="math-control-section">
                <h3>
                  Reference center <small>vantage</small>
                </h3>
                <div className="math-chart-modes" role="group" aria-label="Celestial reference center">
                  {(
                    [
                      ["geocentric", "Geocentric · Earth"],
                      ["heliocentric", "Heliocentric · Sun"],
                      ["galactocentric", "Galactic · Milky Way (Sgr A*)"],
                      ["local-group", "Local Group · Galaxies (Mpc)"],
                    ] as const
                  ).map(([v, label]) => (
                    <button
                      key={v}
                      type="button"
                      className="math-quiet"
                      aria-pressed={celestialVantage === v}
                      onClick={() => {
                        setCelestialVantage(v);
                        if (v === "local-group" && galacticMyrPerSec < 25) {
                          setGalacticMyrPerSec(50);
                        } else if (v === "galactocentric" && galacticMyrPerSec > 25) {
                          setGalacticMyrPerSec(5);
                        }
                      }}
                    >
                      {label}
                    </button>
                  ))}
                </div>
                {celestialVantage !== "galactocentric" && celestialVantage !== "local-group" && (
                  <>
                    <h3>
                      Scale &amp; size mode <small>3D orbits</small>
                    </h3>
                    <div className="math-chart-modes" role="group" aria-label="Celestial scale mode">
                      {(
                        [
                          ["schematic", "Power-law 3D (monotonic radii)"],
                          ["log-relative", "Log-AU · True planet ratio"],
                          ...(celestialVantage === "heliocentric"
                            ? ([["true-au", "True 3D AU distances"]] as const)
                            : []),
                        ] as const
                      ).map(([mode, label]) => (
                        <button
                          key={mode}
                          type="button"
                          className="math-quiet"
                          aria-pressed={celestialScaleMode === mode}
                          onClick={() => setCelestialScaleMode(mode)}
                        >
                          {label}
                        </button>
                      ))}
                    </div>
                  </>
                )}
                <h3>
                  {celestialVantage === "galactocentric" || celestialVantage === "local-group" ? (
                    <>
                      Cosmic epoch <small>J2000 +{galacticMyr.toFixed(0)} Myr</small>
                    </>
                  ) : (
                    <>
                      Celestial time{" "}
                      <small>{celestialDate.slice(0, 19).replace("T", " ")} UTC</small>
                    </>
                  )}
                </h3>
                <button
                  type="button"
                  className={celestialPlaying ? "math-tour-trigger" : "math-export"}
                  style={{ width: "100%", justifyContent: "center", marginBottom: 8 }}
                  onClick={() => setCelestialPlaying((v) => !v)}
                  aria-pressed={celestialPlaying}
                >
                  {celestialPlaying ? <Pause size={15} /> : <Play size={15} />}
                  <span>
                    {celestialPlaying
                      ? celestialVantage === "local-group"
                        ? "Pause galactic spin"
                        : celestialVantage === "galactocentric"
                          ? "Pause galactic orbit"
                          : celestialDaysPerSec <= 1 / 86400 + 1e-9
                            ? "Pause live sky"
                            : "Pause orbits"
                      : "Play orbits"}
                  </span>
                </button>
                {celestialVantage === "galactocentric" || celestialVantage === "local-group" ? (
                  <div
                    className="math-chart-modes"
                    style={{ gridTemplateColumns: "repeat(4, 1fr)", gap: 6, marginBottom: 14 }}
                    role="group"
                    aria-label="Cosmic playback speed"
                  >
                    {(celestialVantage === "local-group"
                      ? ([
                          [10, "10Myr/s"],
                          [50, "50Myr/s"],
                          [100, "100Myr/s"],
                          [250, "250Myr/s"],
                        ] as const)
                      : ([
                          [1, "1Myr/s"],
                          [5, "5Myr/s"],
                          [10, "10Myr/s"],
                          [25, "25Myr/s"],
                        ] as const)
                    ).map(([rate, label]) => (
                      <button
                        key={label}
                        type="button"
                        className="math-quiet"
                        style={{ justifyContent: "center", padding: "6px 2px", fontSize: 10.5 }}
                        aria-pressed={galacticMyrPerSec === rate}
                        onClick={() => {
                          setGalacticMyrPerSec(rate);
                          setCelestialPlaying(true);
                        }}
                      >
                        {label}
                      </button>
                    ))}
                  </div>
                ) : (
                  <div
                    className="math-chart-modes"
                    style={{ gridTemplateColumns: "repeat(3, 1fr)", gap: 6, marginBottom: 14 }}
                    role="group"
                    aria-label="Orbit playback speed"
                  >
                    {(
                      [
                        [1 / 86400, "Live 1×"],
                        [1 / 24, "1hr/s"],
                        [1, "1d/s"],
                        [7, "7d/s"],
                        [30, "30d/s"],
                        [365, "1yr/s"],
                      ] as const
                    ).map(([rate, label]) => (
                      <button
                        key={label}
                        type="button"
                        className="math-quiet"
                        style={{ justifyContent: "center", padding: "6px 4px", fontSize: 11.5 }}
                        aria-pressed={Math.abs(celestialDaysPerSec - rate) < 1e-9}
                        onClick={() => {
                          setCelestialDaysPerSec(rate);
                          if (rate <= 1 / 86400 + 1e-9) {
                            setCelestialDate(new Date().toISOString());
                          }
                          setCelestialPlaying(true);
                        }}
                      >
                        {label}
                      </button>
                    ))}
                  </div>
                )}
                <h3>
                  Celestial frame{" "}
                  <small>
                    VSOP87 ·{" "}
                    <abbr className="math-abbr" title={GLOSSARY_TITLES.so3}>
                      SO(3)
                    </abbr>
                  </small>
                </h3>
                <div className="math-chart-modes" role="group" aria-label="Zodiac coordinate frame">
                  {(["tropical", "sidereal"] as const).map((f) => (
                    <button
                      key={f}
                      type="button"
                      className="math-quiet"
                      aria-pressed={celestialFrame === f}
                      onClick={() => setCelestialFrame(f)}
                    >
                      {f === "tropical"
                        ? "Tropical (Equinox)"
                        : `Sidereal (−${celestialSnapshot.ayanamsaDeg.toFixed(1)}°)`}
                    </button>
                  ))}
                </div>
                <div className="math-chart-modes" role="group" aria-label="Astronomical presets">
                  {CELESTIAL_PRESETS.map((preset) => (
                    <button
                      key={preset.id}
                      type="button"
                      className="math-quiet"
                      onClick={() => {
                        setCelestialPlaying(false);
                        setCelestialDate(
                          preset.isoDate
                            ? new Date(preset.isoDate).toISOString()
                            : new Date().toISOString(),
                        );
                      }}
                    >
                      {preset.label}
                    </button>
                  ))}
                </div>
                <button
                  type="button"
                  className="math-quiet"
                  style={{ width: "100%", justifyContent: "center", marginTop: 8 }}
                  onClick={() => setCelestialOpen(true)}
                >
                  Open full ephemeris &amp; harmonic table
                </button>
                <p className="math-note">
                  Hit Play to watch the Moon, planets, aspect chords, and lunar–solar tidal bulge
                  evolve in real time — or toggle Tropical ↔ Sidereal to see the g₁₃ ={" "}
                  {celestialSnapshot.ayanamsaDeg.toFixed(2)}° frame shift.
                </p>
              </section>
            )}

            {isField && (
              <>
                <section className="math-control-section" data-section-focus="geometry">
                  <h3>
                    Shell boundaries <small>model units</small>
                  </h3>
                  <Slider
                    label="Inner radius"
                    value={shell.innerRadius}
                    min={0.1}
                    max={shell.outerRadius - 0.1}
                    onChange={(v) => setShell((s) => ({ ...s, innerRadius: v }))}
                  />
                  <Slider
                    label="Outer radius"
                    value={shell.outerRadius}
                    min={shell.innerRadius + 0.1}
                    max={4}
                    onChange={(v) => setShell((s) => ({ ...s, outerRadius: v }))}
                  />
                  {(scenario === "shell" || isLocalChart) && (
                    <Slider
                      label="Cap angle"
                      value={(shell.capAngle * 180) / Math.PI}
                      min={0}
                      max={180}
                      step={1}
                      suffix="°"
                      onChange={(v) => setShell((s) => ({ ...s, capAngle: (v * Math.PI) / 180 }))}
                    />
                  )}
                </section>

                <section className="math-control-section" data-section-focus="hidden">
                  <h3>{view.mode === "slice" ? "Hidden 5D coordinates" : "Projection details"}</h3>
                  {view.mode === "slice" ? (
                    <>
                      <Slider
                        label="Fourth coordinate x₄"
                        value={view.hidden4}
                        min={-4}
                        max={4}
                        onChange={(v) => setView((s) => ({ ...s, hidden4: v }))}
                      />
                      <Slider
                        label="Fifth coordinate x₅"
                        value={view.hidden5}
                        min={-4}
                        max={4}
                        onChange={(v) => setView((s) => ({ ...s, hidden5: v }))}
                      />
                      <p className="math-note">
                        Visible slice radius satisfies x₁² + x₂² + x₃² = R² − x₄² − x₅².
                      </p>
                    </>
                  ) : (
                    <p className="math-note">
                      All 5D volume samples are projected onto (x₁, x₂, x₃). Click any dot to see
                      its full 5-coordinate address.
                    </p>
                  )}
                  <label className="math-check">
                    <input
                      type="checkbox"
                      checked={view.showWireframe}
                      onChange={(e) => setView((s) => ({ ...s, showWireframe: e.target.checked }))}
                    />{" "}
                    Show coordinate mesh
                  </label>
                </section>
              </>
            )}

            {(scenario === "ring" || scenario === "wall") && (
              <section className="math-control-section" data-section-focus="diagnostics">
                <h3>Reported simulation targets</h3>
                <div className="math-run-targets">
                  {SIMULATION_RUN_TARGETS.map((target) => (
                    <button
                      key={target.id}
                      className="math-secondary"
                      aria-pressed={reGamma === target.reGamma && nu === target.nu}
                      onClick={() => {
                        setReGamma(target.reGamma);
                        setNu(target.nu);
                      }}
                    >
                      <strong>ReΓ {target.reGamma.toLocaleString("en-US")}</strong>
                      <span>ν = {target.nu.toExponential(1)}</span>
                    </button>
                  ))}
                </div>
                <p className="math-note">
                  Multi-ring / 2D AMR targets. Selecting a preset sets ReΓ and ν; field snapshots
                  and convergence records remain separate comparison inputs.
                </p>
              </section>
            )}

            {scenario === "outflow" && (
              <section className="math-control-section" data-section-focus="diagnostics">
                <h3>Local radial state</h3>
                <Slider
                  label="Radial coordinate r"
                  value={radius}
                  min={0}
                  max={3}
                  step={0.05}
                  onChange={setRadius}
                />
                <Slider
                  label="Signed radial velocity uᵣ"
                  value={radialVelocity}
                  min={-0.05}
                  max={0.05}
                  step={0.001}
                  onChange={setRadialVelocity}
                />
                <LogSlider label="Viscosity ν" value={nu} min={1e-7} max={0.05} onChange={setNu} />
              </section>
            )}

            {picked && isField && (
              <section className="math-control-section math-picked" aria-live="polite">
                <h3>
                  Selected 5D point{" "}
                  <button aria-label="Clear selected point" onClick={() => setPicked(null)}>
                    <X size={14} />
                  </button>
                </h3>
                <dl>
                  {picked.map((n, i) => (
                    <div key={i}>
                      <dt>x{["₁", "₂", "₃", "₄", "₅"][i]}</dt>
                      <dd>{fmt(n, 6)}</dd>
                    </div>
                  ))}
                </dl>
                <p className="math-note">Radius in ℝ⁵: {fmt(Math.hypot(...picked))}</p>
              </section>
            )}
            {!picked && isField && (
              <div className="math-pick-hint">
                <CircleDot size={18} />
                <p>Click the sphere surface or any projected dot to inspect all 5 coordinates.</p>
              </div>
            )}
              </div>
            </aside>
        )}

        {/* CENTERPIECE: Tall, Expansive 3D Sphere Stage & Compact Instrument Readouts */}
        <section className="math-visual" aria-label={active.subtitle}>
          <div className="math-stage-heading">
            <div>
              <span className="math-eyebrow">{active.kind}</span>
              <h1>{active.subtitle}</h1>
            </div>
            <div style={{ display: "flex", gap: 8, alignItems: "center" }}>
              <button
                className="math-icon"
                aria-label={isFullscreen ? "Exit fullscreen" : "Fullscreen view"}
                title={isFullscreen ? "Exit fullscreen" : "Fullscreen view"}
                onClick={toggleFullscreen}
              >
                {isFullscreen ? <Minimize2 size={16} /> : <Maximize2 size={16} />}
              </button>
              <button
                className="math-icon"
                aria-label="Reset camera"
                title="Reset camera"
                onClick={() => {
                  takeControl();
                  resetCamera.current?.();
                }}
              >
                <RotateCcw size={17} />
              </button>
            </div>
          </div>
          <div
            ref={stageRef}
            className={`math-stage${tour.open && researchResult ? " math-stage--teaching" : ""}`}
            data-testid="math-stage"
          >
            <div
              className="math-stage-canvas"
              onPointerDownCapture={takeControl}
              onWheelCapture={takeControl}
            >
              <SceneBoundary>
                <Suspense
                  fallback={<div className="math-loading">Preparing the coordinate view…</div>}
                >
                  {mounted && (
                    <MathScene
                      scenario={scenario}
                      shell={shell}
                      selection={selection}
                      view={view}
                      samples={evaluation?.selection?.samples ?? []}
                      threshold={evaluation?.selection?.threshold ?? null}
                      selectedPoint={picked}
                      onPick={setPicked}
                      onResetCameraReady={(reset) => {
                        resetCamera.current = reset;
                      }}
                      ringAspectRatio={ringAspectRatio}
                      wallRelativeScale={bleedScale}
                      outflowValue={outflow}
                      researchPattern={researchActive ? research.parameters : undefined}
                      localChart={isLocalChart ? localChart : undefined}
                      celestialSnapshot={scenario === "celestial" ? celestialSnapshot : undefined}
                      celestialVantage={
                        scenario === "celestial" ? effectiveCelestialVantage : undefined
                      }
                      celestialScaleMode={
                        scenario === "celestial" ? effectiveCelestialScaleMode : undefined
                      }
                      galacticMyr={scenario === "celestial" ? effectiveGalacticMyr : undefined}
                      celestialPlaying={
                        scenario === "celestial" ? effectiveCelestialPlaying : undefined
                      }
                      guidedCameraAzimuth={
                        guide && !tour.reducedMotion ? guide.cameraAzimuth : undefined
                      }
                      guidedCameraDistance={
                        guide && !tour.reducedMotion ? guide.cameraDistance : undefined
                      }
                      guidedCameraElevation={
                        guide && !tour.reducedMotion ? guide.cameraElevation : undefined
                      }
                    />
                  )}
                </Suspense>
              </SceneBoundary>
            </div>
            {isFullscreen && (
              <div className="math-stage-fs-actions">
                <button
                  type="button"
                  className="math-icon"
                  aria-label="Reset camera"
                  title="Reset camera"
                  onClick={() => resetCamera.current?.()}
                >
                  <RotateCcw size={16} />
                </button>
                <button
                  type="button"
                  className="math-icon"
                  aria-label="Exit fullscreen"
                  title="Exit fullscreen"
                  onClick={toggleFullscreen}
                >
                  <Minimize2 size={16} />
                </button>
              </div>
            )}
            {tour.open && researchResult && (
              <div className="math-guide-diagram" aria-label="Current chapter diagram">
                <span>Research concept · Result 0{researchResult.number}</span>
                <ResultDiagram number={researchResult.number} />
              </div>
            )}
            <div className="math-stage-label">
              <span className="cyan-key">
                {scenario === "celestial"
                  ? celestialVantage === "local-group"
                    ? "Spin axes & tilted disks (MW, M31, M33)"
                    : celestialVantage === "heliocentric"
                      ? "Earth + Moon orbit (1 AU)"
                      : celestialVantage === "galactocentric"
                        ? "Earth & Jupiter helical wakes (60.2° tilt)"
                        : "Equatorial plane (g₁₂)"
                  : isLocalChart
                    ? "Local ball B_R"
                    : isField
                      ? "5D domain"
                      : "Geometry schematic"}
              </span>
              <span className="gold-key">
                {scenario === "celestial"
                  ? celestialVantage === "local-group"
                    ? "Barycenter, 110 km/s infall & 627 km/s CMB flow"
                    : celestialVantage === "heliocentric"
                      ? "Sun-centered VSOP87 & 230 km/s apex"
                      : celestialVantage === "galactocentric"
                        ? "Sgr A* & 8.178 kpc Solar Circle"
                        : "Ecliptic, ℓ=2 tide & aspects"
                  : isLocalChart
                    ? "Flux & linked Hopf fibers"
                    : scenario === "selection"
                      ? "Selected mass"
                      : scenario === "shell"
                        ? "Angular cap"
                        : scenario === "capacity"
                          ? "Reference shell"
                          : "Current diagnostic"}
              </span>
            </div>
            {researchActive &&
              view.mode === "slice" &&
              Math.hypot(view.hidden4, view.hidden5) < shell.outerRadius && (
                <div className="math-research-badge" aria-label="Active research layer">
                  <span>Azimuthal pattern · m = {research.parameters.mode}</span>
                  <small>Color on the existing sphere</small>
                </div>
              )}
            {researchActive && researchResult && (
              <div className="math-research-focus" aria-label="Selected analytical reference">
                <small>Reported analytical reference</small>
                <span>{researchResult.formula}</span>
              </div>
            )}
            {scenario === "celestial" && (
              <div className="math-celestial-hud" role="group" aria-label="Live sky controls">
                <button
                  type="button"
                  aria-pressed={celestialPlaying}
                  onClick={() => setCelestialPlaying((v) => !v)}
                  title={celestialPlaying ? "Pause sky" : "Play sky"}
                >
                  {celestialPlaying ? <Pause size={13} /> : <Play size={13} />}
                  <span>{celestialPlaying ? "Pause" : "Play"}</span>
                </button>
                <span className="math-celestial-hud-clock">
                  {celestialVantage === "galactocentric" || celestialVantage === "local-group"
                    ? `J2000 +${galacticMyr.toFixed(0)} Myr`
                    : `${celestialDate.slice(0, 19).replace("T", " ")} UTC`}
                </span>
                {(
                  [
                    ["geocentric", "Earth"],
                    ["heliocentric", "Sun"],
                    ["galactocentric", "Galaxy"],
                    ["local-group", "Group"],
                  ] as const
                ).map(([v, label]) => (
                  <button
                    key={v}
                    type="button"
                    aria-pressed={celestialVantage === v}
                    onClick={() => {
                      setCelestialVantage(v);
                      if (v === "local-group" && galacticMyrPerSec < 25) {
                        setGalacticMyrPerSec(50);
                      } else if (v === "galactocentric" && galacticMyrPerSec > 25) {
                        setGalacticMyrPerSec(5);
                      }
                    }}
                  >
                    {label}
                  </button>
                ))}
                <span className="math-celestial-hud-sep" aria-hidden="true" />
                {celestialVantage === "galactocentric" || celestialVantage === "local-group"
                  ? (celestialVantage === "local-group"
                      ? ([
                          [10, "10Myr/s"],
                          [50, "50Myr/s"],
                          [100, "100Myr/s"],
                          [250, "250Myr/s"],
                        ] as const)
                      : ([
                          [1, "1Myr/s"],
                          [5, "5Myr/s"],
                          [10, "10Myr/s"],
                          [25, "25Myr/s"],
                        ] as const)
                    ).map(([rate, label]) => (
                      <button
                        key={label}
                        type="button"
                        aria-pressed={galacticMyrPerSec === rate}
                        onClick={() => {
                          setGalacticMyrPerSec(rate);
                          setCelestialPlaying(true);
                        }}
                      >
                        {label}
                      </button>
                    ))
                  : (
                      [
                        [1 / 86400, "Live 1×"],
                        [1 / 24, "1hr/s"],
                        [1, "1d/s"],
                        [30, "30d/s"],
                      ] as const
                    ).map(([rate, label]) => (
                      <button
                        key={label}
                        type="button"
                        aria-pressed={Math.abs(celestialDaysPerSec - rate) < 1e-9}
                        onClick={() => {
                          setCelestialDaysPerSec(rate);
                          if (rate <= 1 / 86400 + 1e-9) {
                            setCelestialDate(new Date().toISOString());
                          }
                          setCelestialPlaying(true);
                        }}
                      >
                        {label}
                      </button>
                    ))}
                <button
                  type="button"
                  onClick={toggleFullscreen}
                  title={isFullscreen ? "Exit fullscreen" : "Fullscreen"}
                  aria-label={isFullscreen ? "Exit fullscreen" : "Fullscreen"}
                >
                  {isFullscreen ? <Minimize2 size={13} /> : <Maximize2 size={13} />}
                </button>
              </div>
            )}
            {isField && (
              <div className="math-view-switch" role="group" aria-label="Coordinate view">
                <button
                  aria-pressed={view.mode === "slice"}
                  onClick={() => {
                    takeControl();
                    setView((v) => ({ ...v, mode: "slice" }));
                  }}
                >
                  3D slice
                </button>
                <button
                  aria-pressed={view.mode === "projection"}
                  onClick={() => {
                    takeControl();
                    setView((v) => ({ ...v, mode: "projection" }));
                  }}
                >
                  5D projection
                </button>
              </div>
            )}
            <div className="math-gesture">
              Drag to orbit · scroll to zoom{isField ? " · select a point" : ""}
            </div>
          </div>

          {tour.open && (
            <div className="math-guide-caption" aria-live="polite" aria-atomic="true">
              <div className="math-guide-caption__header">
                <span>
                  {tour.index + 1} / {tourChapters.length} · {chapter.section} · {chapter.title}
                </span>
                <span className="math-guide-caption__pill">{chapter.keyChange}</span>
              </div>
              <p>{chapter.caption}</p>
            </div>
          )}

          {!labMode ? (
            <div className="math-clean-dock">
              <p className="math-clean-caption">{CLEAN_STAGE_CAPTIONS[scenario]}</p>
              <div
                className="math-clean-controls"
                onPointerDownCapture={takeControl}
                onChangeCapture={takeControl}
                onKeyDownCapture={handleManualKeyCapture}
              >
                <div className="math-clean-control-primary">
                  {isLocalChart ? (
                    <Slider
                      label="Ball radius R"
                      value={localChart.ballRadius}
                      min={0.4}
                      max={2.2}
                      step={0.05}
                      onChange={(v) => setLocalChart((c) => ({ ...c, ballRadius: v }))}
                    />
                  ) : scenario === "celestial" ? (
                    <button
                      type="button"
                      className={celestialPlaying ? "math-tour-trigger" : "math-secondary"}
                      onClick={() => setCelestialPlaying((v) => !v)}
                      aria-pressed={celestialPlaying}
                    >
                      {celestialPlaying ? <Pause size={15} /> : <Play size={15} />}
                      <span>{celestialPlaying ? "Pause orbits" : "Play orbits"}</span>
                    </button>
                  ) : isField ? (
                    <Slider
                      label="Outer radius"
                      value={shell.outerRadius}
                      min={shell.innerRadius + 0.1}
                      max={4}
                      step={0.05}
                      onChange={(v) => setShell((s) => ({ ...s, outerRadius: v }))}
                    />
                  ) : scenario === "outflow" ? (
                    <Slider
                      label="Radial velocity uᵣ"
                      value={radialVelocity}
                      min={-0.05}
                      max={0.05}
                      step={0.001}
                      onChange={setRadialVelocity}
                    />
                  ) : (
                    <Slider
                      label="Circulation ReΓ (log₁₀)"
                      value={Math.log10(reGamma)}
                      min={0}
                      max={5}
                      step={0.05}
                      format={(x) => fmt(10 ** x, 4)}
                      onChange={(x) => setReGamma(Math.min(100000, Math.max(1, 10 ** x)))}
                    />
                  )}
                </div>

                {isField ? (
                  <button
                    type="button"
                    className="math-secondary math-clean-toggle-view"
                    aria-pressed={view.mode === "projection"}
                    onClick={() =>
                      setView((v) => ({
                        ...v,
                        mode: v.mode === "slice" ? "projection" : "slice",
                      }))
                    }
                  >
                    <Layers3 size={15} />
                    <span>
                      {view.mode === "slice" ? "3D slice → 5D projection" : "5D projection → 3D slice"}
                    </span>
                  </button>
                ) : scenario === "celestial" ? (
                  <button
                    type="button"
                    className="math-secondary math-clean-toggle-view"
                    onClick={() =>
                      setCelestialVantage((v) =>
                        v === "geocentric" ? "heliocentric" : "geocentric",
                      )
                    }
                  >
                    <Orbit size={15} />
                    <span>
                      {celestialVantage === "geocentric"
                        ? "Earth → Sun vantage"
                        : "Sun → Earth vantage"}
                    </span>
                  </button>
                ) : (
                  <button
                    type="button"
                    className="math-secondary math-clean-toggle-view"
                    onClick={() => resetCamera.current?.()}
                  >
                    <RotateCcw size={15} />
                    <span>Reset camera</span>
                  </button>
                )}

                <button
                  type="button"
                  className="math-lab-toggle"
                  onClick={() => setLabMode(true)}
                >
                  <SlidersHorizontal size={15} />
                  <span>Open Lab Controls</span>
                </button>
              </div>
              {evaluation?.error && (
                <p role="alert" className="math-error">
                  {evaluation.error}
                </p>
              )}
              {tour.open && (
                <div className="math-clean-tour-wrap">
                  <GuidedWalkthrough
                    title={
                      activeTour === "cosmic" ? "Cosmic tour · Naturalist" : "Guided walkthrough"
                    }
                    chapters={tourChapters}
                    index={tour.index}
                    progress={tour.progress}
                    running={tour.running}
                    voiceEnabled={tour.voiceEnabled}
                    voiceStatus={tour.voiceStatus}
                    playbackRate={tour.playbackRate}
                    overallElapsedSeconds={tour.overallElapsedSeconds}
                    totalTourSeconds={tour.totalTourSeconds}
                    onPlayPause={toggleTourPlayback}
                    onClose={tour.close}
                    onPrevious={() => {
                      tour.previous();
                      revealTourStage();
                    }}
                    onNext={() => {
                      tour.next();
                      revealTourStage();
                    }}
                    onSelect={(index) => {
                      tour.select(index);
                      revealTourStage();
                    }}
                    onVoiceToggle={tour.toggleVoice}
                    onRestart={activeTour === "cosmic" ? startCosmicTour : startTour}
                    onEvidence={() => openSources(chapter.evidenceIds)}
                    onSeek={tour.seek}
                    onPlaybackRateChange={tour.setPlaybackRate}
                  />
                </div>
              )}
            </div>
          ) : (
            <>
              <div
                className="math-readouts"
                aria-live={tour.running ? "off" : "polite"}
                aria-atomic="true"
              >
                {isLocalChart && (
                  <>
                    <Metric
                      label="Δp − 2Q residual"
                      value={fmt(localChartEval.laplacianResidual, 3)}
                      detail="Identically 0 under Serrin p_harm"
                      title={GLOSSARY_TITLES.pHarm}
                    />
                    <Metric
                      label="Local ∫ tr(SΠ°_harm)"
                      value={fmt(localChartEval.localPiolaIntegral, 4)}
                      detail="8π a R³ · flips freely with gauge a"
                      title={GLOSSARY_TITLES.pHarm}
                      accent
                    />
                    <Metric
                      label="Local dE/dt / |diss|"
                      value={`${localChartEval.localEnergyRateRatio >= 0 ? "+" : ""}${fmt(localChartEval.localEnergyRateRatio, 3)}×`}
                      detail={
                        localChartEval.localEnergyRateRatio > 0
                          ? "Local surge while global dE/dt < 0"
                          : "Net local dissipation on B_R"
                      }
                    />
                    {(localChart.showKelvinAsymmetry ?? true) && (
                      <>
                        <Metric
                          label="Mod 37 Thm 102(a)"
                          value="M ∈ [−12, +24]"
                          detail="Resists (+24) 2× harder than it helps (−12)"
                          title={GLOSSARY_TITLES.module37}
                          accent
                        />
                        <Metric
                          label="Kelvin tensor residual"
                          value={`${KELVIN_SNAPSHOTS[localChart.kelvinSnapshot ?? "h1-080"].residualPct.toFixed(1)}%`}
                          detail={`${KELVIN_SNAPSHOTS[localChart.kelvinSnapshot ?? "h1-080"].label} · ${KELVIN_SNAPSHOTS[localChart.kelvinSnapshot ?? "h1-080"].ratioText}`}
                        />
                        <Metric
                          label="Mod 35 Thm 95(c)"
                          value="2 I₂ ≤ (4/3) S₂ W₂"
                          detail="Proved in NestedBallTidalCouplingAndCKNBarriers.lean"
                          title={GLOSSARY_TITLES.ckn}
                        />
                      </>
                    )}
                  </>
                )}
                {scenario === "celestial" && (
                  <>
                    <Metric
                      label="Moon + Sun ℓ=2 tide"
                      value={`${(((celestialSnapshot.bodies[0]?.tidalShare ?? 0) + (celestialSnapshot.bodies[1]?.tidalShare ?? 0)) * 100).toFixed(2)}%`}
                      detail="Outer planets geometrically screened (<0.01%)"
                    />
                    <Metric
                      label="Dominant harmonic"
                      value={`m = ${celestialSnapshot.dominantHarmonic.mode} (${celestialSnapshot.dominantHarmonic.amplitude.toFixed(2)})`}
                      detail={`${celestialSnapshot.dominantHarmonic.aspectName} · SO(3)-invariant`}
                      title={GLOSSARY_TITLES.so3}
                      accent
                    />
                    <Metric
                      label="g₁₂ tilt / g₁₃ shift"
                      value={`${celestialSnapshot.obliquityDeg.toFixed(2)}° / ${celestialSnapshot.ayanamsaDeg.toFixed(2)}°`}
                      detail={`Equatorial obliquity · ${celestialSnapshot.frame} frame`}
                    />
                  </>
                )}
                {(scenario === "shell" || isLocalChart) && (
                  <>
                    <Metric
                      label="S⁴ cap fraction"
                      value={evaluation?.shell ? `${fmt(evaluation.shell.capFraction * 100, 5)}%` : "…"}
                      detail="Full 4-sphere surface measure"
                    />
                    <Metric
                      label="Space–time integral"
                      value={fmt(evaluation?.shell?.spaceTimeIntegral)}
                      detail="Exact fixed-cap 5D reference"
                      accent
                    />
                    <Metric
                      label="Quadrature difference"
                      value={fmt(evaluation?.shell?.quadratureDifference, 3)}
                      detail="Independent numerical check"
                    />
                  </>
                )}
                {scenario === "selection" && (
                  <>
                    <Metric
                      label="Selected mass"
                      value={
                        evaluation?.selection
                          ? `${fmt((100 * evaluation.selection.selectedMass) / evaluation.selection.totalMass, 5)}%`
                          : "…"
                      }
                      detail="Fraction of the full 5D shell"
                    />
                    <Metric
                      label="Objective"
                      value={fmt(evaluation?.selection?.objective)}
                      detail="Weighted discrete maximum"
                      accent
                    />
                    <Metric
                      label="Constraint residual"
                      value={fmt(evaluation?.selection?.massResidual, 3)}
                      detail="Fractional threshold ties retained"
                    />
                  </>
                )}
                {scenario === "capacity" && (
                  <>
                    <Metric
                      label="Target relation"
                      value={
                        <>
                          2p + c<sub>R</sub> ≤ 1
                        </>
                      }
                      detail="Module 31 / Theorem 71"
                      accent
                    />
                    <Metric
                      label="Evaluator"
                      value="Source linked"
                      detail="Theorem 71 · hypotheses apply; evaluator not connected"
                    />
                    <Metric
                      label="Imported observations"
                      value={bounds.length}
                      detail="Observations carry their own provenance"
                    />
                  </>
                )}
                {scenario === "ring" && (
                  <>
                    <Metric
                      label="Circulation Reynolds no."
                      value={fmt(reGamma)}
                      detail="Source normalization required"
                    />
                    <Metric
                      label="Predicted Peᵣ*"
                      value={fmt(sheddingPrediction(reGamma))}
                      detail="0.00774 × ReΓ⁴"
                      accent
                    />
                    <Metric
                      label="Comparison rows"
                      value={visibleRows.length}
                      detail={
                        dataset?.kind === "illustrative-fixture"
                          ? "Illustrative fixture, not DNS"
                          : "Imported observations"
                      }
                    />
                  </>
                )}
                {scenario === "wall" && (
                  <>
                    <Metric
                      label="Relative bleed scale"
                      value={`${fmt(bleedScale)}×`}
                      detail={`Compared with ReΓ = ${fmt(referenceRe)}`}
                      accent
                    />
                    <Metric
                      label="Relative turnover radius"
                      value={`${fmt(turnoverScale)}×`}
                      detail="Compared with ν = 0.01; fixed β*"
                    />
                    <Metric
                      label="Predicted core Pe band"
                      value="55–85"
                      detail="Reported prediction; DNS pending"
                    />
                  </>
                )}
                {scenario === "outflow" && (
                  <>
                    <Metric
                      label="Positive radial velocity"
                      value={fmt(Math.max(radialVelocity, 0))}
                      detail="uᵣ⁺ = max(uᵣ, 0)"
                    />
                    <Metric label="Outflow diagnostic" value={fmt(outflow)} detail="r uᵣ⁺ / ν" accent />
                    <Metric
                      label="Margin to 2"
                      value={fmt(outflowMargin)}
                      detail={
                        outflowMargin > 0
                          ? "Selected point satisfies the strict condition"
                          : outflowMargin === 0
                            ? "At the boundary; strict condition fails"
                            : "Selected point exceeds the threshold"
                      }
                    />
                  </>
                )}
              </div>
              {evaluation?.error && (
                <p role="alert" className="math-error">
                  {evaluation.error}
                </p>
              )}
              <p className="math-explanation">{active.description}</p>
              {(scenario === "shell" || isLocalChart) && (
                <SphereResearchPanel
                  state={research}
                  onChange={(next) => {
                    takeControl();
                    setResearch(next);
                  }}
                  shell={shell}
                  view={view}
                  onOpenData={() => {
                    tour.pause();
                    setPanel("data");
                  }}
                  onOpenSources={() => openSources()}
                />
              )}
              {scenario === "ring" && <AmrPlan />}
              {(scenario === "ring" || scenario === "outflow") && (
                <div className="math-research-link">
                  <span>Testing the rings from every angle</span>
                  <p>
                    Explore the five analytical limits and compare symmetric rings with 3D ripples.
                  </p>
                  <button
                    className="math-secondary"
                    onClick={() =>
                      openSphereResearch(
                        scenario === "ring" ? "modes" : "rings-radial-weight-barrier",
                      )
                    }
                  >
                    <Waves size={16} />
                    Explore research on the sphere
                  </button>
                </div>
              )}
            </>
          )}
        </section>

        {/* RIGHT FLANKING RAIL: Guided Walkthrough & Gauge / Wave / Time / Diagnostic Controls */}
        {labMode && (
          <aside
            className="math-controls math-rail math-rail--right"
            aria-label="Model and view controls"
          >
            {tour.open && (
              <GuidedWalkthrough
                title={activeTour === "cosmic" ? "Cosmic tour · Naturalist" : "Guided walkthrough"}
                chapters={tourChapters}
                index={tour.index}
                progress={tour.progress}
                running={tour.running}
                voiceEnabled={tour.voiceEnabled}
                voiceStatus={tour.voiceStatus}
                playbackRate={tour.playbackRate}
                overallElapsedSeconds={tour.overallElapsedSeconds}
                totalTourSeconds={tour.totalTourSeconds}
                onPlayPause={toggleTourPlayback}
                onClose={tour.close}
                onPrevious={() => {
                  tour.previous();
                  revealTourStage();
                }}
                onNext={() => {
                  tour.next();
                  revealTourStage();
                }}
                onSelect={(index) => {
                  tour.select(index);
                  revealTourStage();
                }}
                onVoiceToggle={tour.toggleVoice}
                onRestart={activeTour === "cosmic" ? startCosmicTour : startTour}
                onEvidence={() => openSources(chapter.evidenceIds)}
                onSeek={tour.seek}
                onPlaybackRateChange={tour.setPlaybackRate}
              />
            )}
            <div
              className="math-manual-controls"
              onPointerDownCapture={takeControl}
              onChangeCapture={takeControl}
              onKeyDownCapture={handleManualKeyCapture}
            >
              <div className="math-controls-heading">
                <h2>
                  <Waves size={17} />
                  {isLocalChart
                    ? "Gauge & invariants"
                    : scenario === "shell"
                      ? "Waves & time memory"
                      : scenario === "selection"
                        ? "Selection budget"
                        : "Scaling & thresholds"}
                </h2>
                <button onClick={reset}>Reset all</button>
              </div>

              {isLocalChart && (
                <section className="math-control-section" data-section-focus="diagnostics">
                  <h3>
                    Serrin local gauge{" "}
                    <abbr className="math-formula math-abbr" title={GLOSSARY_TITLES.pHarm}>
                      p_harm
                    </abbr>
                  </h3>
                  <Slider
                    label="Harmonic gauge a"
                    value={localChart.serrinGauge}
                    min={-3}
                    max={3}
                    step={0.05}
                    onChange={(v) => setLocalChart((c) => ({ ...c, serrinGauge: v }))}
                  />
                  <div className="math-equation" title={GLOSSARY_TITLES.pHarm}>
                    p_harm = (a/2)(x² + y² − 2z²)
                  </div>
                  <div
                    className="math-chart-modes"
                    role="group"
                    aria-label="Local chart surface coloring"
                  >
                    {(
                      [
                        ["invariants", "Smooth SO(3) invariants", GLOSSARY_TITLES.so3],
                        ["serrin-gauge", "Serrin p_harm quadrupole", GLOSSARY_TITLES.pHarm],
                        ["eigenframe-defect", "Z₂ eigenframe seam", undefined],
                      ] as readonly [LocalChartColorMode, string, string | undefined][]
                    ).map(([modeId, label, tooltip]) => (
                      <button
                        key={modeId}
                        type="button"
                        className="math-secondary"
                        title={tooltip}
                        aria-pressed={localChart.colorMode === modeId}
                        onClick={() => setLocalChart((c) => ({ ...c, colorMode: modeId }))}
                      >
                        {label}
                      </button>
                    ))}
                  </div>
                  <p className="math-note">
                    Smooth invariants (S₂ = {fmt(localChartEval.invariantS2, 3)}, Q ={" "}
                    {fmt(localChartEval.invariantQ, 3)}) have zero frame jumps. Switching to the
                    eigenframe seam reveals the Z₂ cowlick where λ₁ = λ₂.
                  </p>
                </section>
              )}

            {(scenario === "shell" || isLocalChart) && (
              <>
                <SphereResearchControls state={research} onChange={setResearch} />
                <section className="math-control-section" data-section-focus="time">
                  <h3>
                    Exponential history{" "}
                    <span className="math-formula">
                      e<sup>−λt</sup>
                    </span>
                  </h3>
                  <Slider
                    label="Decay rate λ"
                    value={shell.decayRate}
                    min={0}
                    max={3}
                    step={0.05}
                    onChange={(v) => setShell((s) => ({ ...s, decayRate: v }))}
                  />
                  <Slider
                    label="Integration time T"
                    value={shell.duration}
                    min={0}
                    max={10}
                    step={0.05}
                    suffix=""
                    onChange={(v) => {
                      setPlaying(false);
                      setShell((s) => ({ ...s, duration: v }));
                    }}
                  />
                  <button
                    className="math-play"
                    onClick={() => {
                      if (shell.duration >= 10) setShell((s) => ({ ...s, duration: 0 }));
                      setPlaying((p) => !p);
                    }}
                  >
                    {playing ? <Pause size={14} /> : <Play size={14} />}
                    {playing ? "Pause accumulation" : "Run time"}
                  </button>
                  <p className="math-note">
                    Each moment adds fresh weight while older moments fade exponentially toward a
                    steady ceiling.
                  </p>
                </section>
              </>
            )}

            {scenario === "selection" && (
              <section className="math-control-section" data-section-focus="selection">
                <h3>Constrained selection</h3>
                <Slider
                  label="Mass budget"
                  value={selection.massFraction * 100}
                  min={0}
                  max={100}
                  step={1}
                  suffix="%"
                  onChange={(v) => setSelection((s) => ({ ...s, massFraction: v / 100 }))}
                />
                <Slider
                  label="Source offset along x₃"
                  value={selection.sourceOffset}
                  min={0}
                  max={3.5}
                  onChange={(v) => setSelection((s) => ({ ...s, sourceOffset: v }))}
                />
                <p className="math-note">
                  2,048 weighted 5D samples. Like filling an inverted basin, the highest scores fill
                  first down to a sharp threshold water line.
                </p>
              </section>
            )}

            {(scenario === "ring" || scenario === "wall") && (
              <section className="math-control-section" data-section-focus="diagnostics">
                <h3>Reported scaling</h3>
                <LogSlider
                  label="Circulation Reynolds number"
                  value={reGamma}
                  min={1}
                  max={100000}
                  onChange={setReGamma}
                />
                {scenario === "ring" ? (
                  <>
                    <div className="math-equation">Peᵣ* ≈ 0.00774 ReΓ⁴</div>
                    <Slider
                      label="Core / ring radius"
                      value={ringAspectRatio}
                      min={0.08}
                      max={0.4}
                      step={0.01}
                      onChange={setRingAspectRatio}
                    />
                    <p className="math-note">
                      Aspect ratio changes only the illustrative torus geometry. A physical ring
                      evolution requires the source flow model.
                    </p>
                  </>
                ) : (
                  <>
                    <div className="math-equation">
                      Relative onset = √(ReΓ / {fmt(referenceRe)})
                    </div>
                    <LogSlider
                      label="Viscosity ν"
                      value={nu}
                      min={1e-7}
                      max={0.05}
                      onChange={setNu}
                    />
                    <Slider
                      label="Fixed exponent β*"
                      value={beta}
                      min={0.25}
                      max={4}
                      step={0.05}
                      onChange={setBeta}
                    />
                    <p className="math-note">
                      Turnover ratio = (ν / 0.01)^(2 / β*). Ratios assume fixed prefactors and
                      consistent source normalization.
                    </p>
                  </>
                )}
                <ComparisonChart
                  title={scenario === "ring" ? "Shedding prediction" : "Relative bleed onset"}
                  xLabel="Circulation Reynolds number"
                  yLabel={scenario === "ring" ? "Radial Peclet threshold" : "Relative bleed scale"}
                  prediction={
                    scenario === "ring"
                      ? sheddingPrediction
                      : (x) => relativeBleedScale(x, referenceRe)
                  }
                  points={points}
                  minX={1}
                  maxX={100000}
                  currentX={reGamma}
                  fixture={dataset?.kind === "illustrative-fixture"}
                />
              </section>
            )}

            {scenario === "outflow" && (
              <section className="math-control-section" data-section-focus="diagnostics">
                <h3>Strict outflow threshold</h3>
                <div className="math-equation">r max(uᵣ, 0) / ν &lt; 2</div>
                <div className={`math-condition ${outflowMargin > 0 ? "inside" : "outside"}`}>
                  {outflowMargin > 0
                    ? "Inside the strict threshold (< 2)"
                    : outflowMargin === 0
                      ? "On the boundary (= 2; strict condition fails)"
                      : "Outside the strict threshold (> 2)"}
                </div>
                <p className="math-note">
                  Inward velocity (uᵣ &lt; 0) contributes zero. This evaluates the chosen point; a
                  proof over an entire flow requires the source’s spatial and time conditions.
                </p>
              </section>
            )}

            {scenario === "capacity" && (
              <section className="math-control-section" data-section-focus="sources">
                <h3>Kelvin–Lamb exponent ceiling</h3>
                <div className="math-equation">
                  2p + c<sub>R</sub> ≤ 1
                </div>
                <p className="math-note">
                  p is an assumed growth exponent for Peᵣ; c_R is an assumed radius-scaling
                  exponent. Module 31 Theorem 71 proves this ceiling under its growth, radius,
                  logarithmic aspect-factor, and integrated-capacity hypotheses.
                </p>
                <button className="math-secondary" onClick={() => openSources(["lean-capacity"])}>
                  Read the formal statement <ChevronRight size={15} />
                </button>
                {bounds.map((b, i) => (
                  <div className="math-bound-observation" key={i}>
                    <strong>{b.label}</strong>
                    <span>
                      p = {fmt(b.p)} · c_R = {fmt(b.cR)}
                    </span>
                    <span>Margin = {fmt(1 - 2 * b.p - b.cR)}</span>
                    <small>Imported observation · not a certificate</small>
                  </div>
                ))}
              </section>
            )}

            {dataset && (
              <div className="math-data-notice">
                <Database size={15} />
                <div>
                  <strong>{dataset.title}</strong>
                  <span>
                    {dataset.kind === "illustrative-fixture"
                      ? "Illustrative fixture · not DNS"
                      : "Imported dataset · user supplied"}
                  </span>
                </div>
                <button aria-label="Remove comparison dataset" onClick={() => setDataset(null)}>
                  <X size={14} />
                </button>
              </div>
            )}
            </div>
          </aside>
        )}
      </div>
      <footer className="math-footer">
        <span>Full state retained. Views are coordinated.</span>
        <button onClick={() => openSources()}>
          Module 30 &amp; 31 / H3-NearAxis <ChevronRight size={13} />
        </button>
        <a href="/environment?funnel=1">Original environment</a>
        <a href="/research">Full research narrative</a>
      </footer>

      <dialog
        ref={dialog}
        className="math-dialog"
        onCancel={() => setPanel(null)}
        onClose={() => setPanel(null)}
      >
        <div className="math-dialog-heading">
          <h2>{panel === "data" ? "Data & saved experiments" : "Definitions & source status"}</h2>
          <button autoFocus aria-label="Close dialog" onClick={() => setPanel(null)}>
            <X size={20} />
          </button>
        </div>
        {panel === "sources" && (
          <div className="math-dialog-body">
            <LeanEvidencePanel focusIds={evidenceFocus} />
            {evidenceFocus && (
              <button className="math-secondary" onClick={() => setEvidenceFocus(null)}>
                Show all mathematical sources
              </button>
            )}
            <h3>What the first two views compute</h3>
            <p>
              The shell view uses Φ₅(x) = 1 / (16π²|x|), the full r⁴ dr dσ₄ measure, a prescribed
              angular cap, and ∫₀ᵀ e⁻λᵗ dt. Its independent quadrature is a numerical check, not an
              interval certificate.
            </p>
            <p>
              The selection view solves a finite weighted bathtub problem on deterministic 5D
              samples. Its discrete threshold set is shown in the selected slice.
            </p>
            <a href="/math/dns-example.json" target="_blank" rel="noreferrer">
              View the illustrative data format
            </a>
          </div>
        )}
        {panel === "data" && (
          <div className="math-dialog-body">
            <p>
              Import observations with their run, units, normalization, and diagnostic definitions,
              or restore an exported experiment. The high-Re ring-clustered DNS results have not
              been supplied yet.
            </p>
            <div className="math-import-actions">
              <button className="math-secondary" onClick={() => fileInput.current?.click()}>
                Choose JSON file
              </button>
              <button className="math-secondary" onClick={loadExample}>
                Load illustrative example
              </button>
            </div>
            <input
              hidden
              ref={fileInput}
              type="file"
              accept=".json,application/json"
              aria-label="Import data or experiment JSON"
              onChange={async (e) => {
                const f = e.target.files?.[0];
                if (!f) return;
                if (f.size > MAX_EXPERIMENT_BYTES) {
                  setImportMessage("");
                  setDataError("Choose a JSON file smaller than 4 MB.");
                  e.target.value = "";
                  return;
                }
                try {
                  importText(await f.text());
                } catch {
                  setImportMessage("");
                  setDataError("This file could not be read. Try choosing it again.");
                }
                e.target.value = "";
              }}
            />
            <label className="math-json-label" htmlFor="math-json">
              Or paste JSON
            </label>
            <textarea
              id="math-json"
              value={dataText}
              onChange={(e) => setDataText(e.target.value)}
              spellCheck={false}
              placeholder={'{"schemaVersion":1,"kind":"imported-dns",…}'}
            />
            <button className="math-export" onClick={() => importText(dataText)}>
              Validate & load
            </button>
            {dataError && (
              <p role="alert" className="math-error">
                {dataError}
              </p>
            )}
            {importMessage && !dataError && (
              <div className="math-import-success" role="status">
                <Check size={17} />
                <span>{importMessage}</span>
              </div>
            )}
            {dataset && (
              <DataTable key={dataset.metadata.run.id + dataset.title} dataset={dataset} />
            )}
            <p className="math-note">
              Files stay in this browser session. Dataset limit: 1 MB; experiment limit: 4 MB.
              Export includes the original data, full mathematical samples, parameters, research
              layer settings, and source records. Restore recalculates from parameters; imported
              results never replace the evaluator. Infinite threshold endpoints are preserved as
              tagged numbers.
            </p>
          </div>
        )}
      </dialog>
      <CelestialPanel
        open={celestialOpen}
        onClose={() => setCelestialOpen(false)}
        onSyncToSphere={({ mode, phase, serrinGauge }) => {
          takeControl();
          setScenario("local-chart");
          setResearch((current) => ({
            ...current,
            enabled: true,
            focus: "modes",
            parameters: { ...current.parameters, mode, phase, amplitude: 0.55 },
          }));
          setLocalChart((current) => ({
            ...current,
            serrinGauge,
          }));
        }}
      />
    </main>
  );
}
