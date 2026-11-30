import type { SphereModeParameters } from "./sphere-mode.ts";
import type { LocalChartParameters } from "./local-chart.ts";
import type {
  CelestialScaleMode,
  CelestialSnapshot,
  CelestialVantage,
} from "./celestial.ts";

/** Full-state contracts. Display transforms never supply integration weights. */
export type Vec3 = readonly [number, number, number];
export type Vec5 = readonly [number, number, number, number, number];
export type MathScenario =
  | "local-chart"
  | "celestial"
  | "shell"
  | "selection"
  | "capacity"
  | "ring"
  | "wall"
  | "outflow";
export type DisplayMode = "slice" | "projection";

export interface ShellParameters {
  innerRadius: number;
  outerRadius: number;
  capAngle: number;
  decayRate: number;
  duration: number;
}

export interface SelectionParameters {
  massFraction: number;
  sourceOffset: number;
}

export interface ViewParameters {
  mode: DisplayMode;
  hidden4: number;
  hidden5: number;
  showWireframe: boolean;
}

export interface FieldSample {
  id: number;
  position: Vec5;
  radius: number;
  weight: number;
  score: number;
  selector: number;
}

export interface ShellEvaluation {
  capFraction: number;
  shellVolume: number;
  weightedKernelIntegral: number;
  timeFactor: number;
  spaceTimeIntegral: number;
  quadratureIntegral: number;
  quadratureDifference: number;
}

export interface ThresholdEvaluation {
  samples: FieldSample[];
  threshold: number;
  selectedMass: number;
  requestedMass: number;
  totalMass: number;
  objective: number;
  massResidual: number;
}

export interface MathSceneProps {
  scenario: MathScenario;
  shell: ShellParameters;
  selection: SelectionParameters;
  view: ViewParameters;
  samples: readonly FieldSample[];
  threshold: number | null;
  /** Root-owned selection, already validated against the current displayed geometry. */
  selectedPoint: Vec5 | null;
  onPick: (point: Vec5) => void;
  onResetCameraReady?: (reset: () => void) => void;
  /** Illustrative angular color layer; never changes the five-dimensional domain or weights. */
  researchPattern?: SphereModeParameters;
  /** Edition 03 Zero-Global-Section local chart parameters. */
  localChart?: LocalChartParameters;
  /** Live celestial ephemeris snapshot for the 3D space view. */
  celestialSnapshot?: CelestialSnapshot;
  /** Reference center for the 3D space view (geocentric, heliocentric, or galactocentric). */
  celestialVantage?: CelestialVantage;
  /** Distance/radius scaling mode for the 3D space view. */
  celestialScaleMode?: CelestialScaleMode;
  /** Explicit galactic epoch offset in Myr (for galactocentric view). */
  galacticMyr?: number;
  /** Whether the 3D space simulation is actively playing. */
  celestialPlaying?: boolean;
  /** Narrated camera orbit offset; changes the view only, never model coordinates. */
  guidedCameraAzimuth?: number;
  /** Narrated camera distance from origin (used for smooth zoom-out tours). */
  guidedCameraDistance?: number;
  /** Narrated camera elevation angle in radians. */
  guidedCameraElevation?: number;
  /** Display scale only; source laws and physical trajectories are identified separately. */
  /** Schematic core radius divided by the ring centerline radius. */
  ringAspectRatio: number;
  wallRelativeScale: number;
  outflowValue: number;
}

export const DEFAULT_SHELL: ShellParameters = {
  innerRadius: 0.8,
  outerRadius: 2.4,
  capAngle: Math.PI / 3,
  decayRate: 0.7,
  duration: 3,
};

export const DEFAULT_SELECTION: SelectionParameters = { massFraction: 0.2, sourceOffset: 1.15 };
export const DEFAULT_VIEW: ViewParameters = {
  mode: "slice",
  hidden4: 0.3,
  hidden5: -0.2,
  showWireframe: true,
};
