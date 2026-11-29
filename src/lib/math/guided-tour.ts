import {
  DEFAULT_SELECTION,
  DEFAULT_SHELL,
  DEFAULT_VIEW,
  type MathScenario,
  type SelectionParameters,
  type ShellParameters,
  type ViewParameters,
} from "./types.ts";
import {
  DEFAULT_SPHERE_RESEARCH_STATE,
  type SphereResearchState,
} from "./sphere-research-state.ts";

/** Narration is about the visible calculation, not an inferred fluid trajectory. */
export interface GuideChapter {
  readonly id: string;
  readonly title: string;
  readonly section: string;
  readonly spokenText: string;
  readonly caption: string;
  readonly watchFor: string;
  readonly evidenceIds: readonly string[];
  readonly focus:
    "stage" | "geometry" | "hidden" | "time" | "selection" | "research" | "diagnostics" | "sources";
  /** Fallback timing only. A recorded voice track supplies its measured timings. */
  readonly seconds: number;
}

export interface GuideFrame {
  scenario: MathScenario;
  shell: ShellParameters;
  selection: SelectionParameters;
  view: ViewParameters;
  research: SphereResearchState;
  reGamma: number;
  ringAspectRatio: number;
  nu: number;
  beta: number;
  radialVelocity: number;
  radius: number;
  /** Camera offset in radians from the existing reset view; never a physical rotation. */
  cameraAzimuth: number;
}

function chapter(input: Omit<GuideChapter, "seconds">): GuideChapter {
  const words = input.spokenText.trim().split(/\s+/u).length;
  return Object.freeze({
    ...input,
    evidenceIds: Object.freeze([...input.evidenceIds]),
    seconds: Math.max(14, Math.ceil((60 * words) / 145 + 2)),
  });
}

export const GUIDE_CHAPTERS: readonly GuideChapter[] = Object.freeze([
  chapter({
    id: "meet-the-sphere",
    title: "Five coordinates, one window",
    section: "Start with the picture",
    spokenText:
      "This sphere is a three-dimensional window into a five-dimensional calculation. Three coordinates make the shape you can see. Two more choose which slice is visible. Watch the camera move: the picture turns, while the mathematical totals stay the same.",
    caption: "The camera changes your view. The calculation keeps all five coordinates.",
    watchFor: "The gold cap and grid turn together; the totals stay fixed.",
    evidenceIds: ["free-space-calibration"],
    focus: "stage",
  }),
  chapter({
    id: "hollow-shell",
    title: "A shell has two boundaries",
    section: "Start with the picture",
    spokenText:
      "The shell is the region between an inner and an outer boundary. Increasing the inner radius removes the middle, so less material remains. These are model coordinates. The numbers below measure the full five-dimensional region, including the directions hidden from view.",
    caption: "Inner radius removes the center. Outer radius sets the outside boundary.",
    watchFor: "The inner sphere expands and the space–time total falls.",
    evidenceIds: ["free-space-calibration"],
    focus: "geometry",
  }),
  chapter({
    id: "hidden-slice",
    title: "Move through a hidden direction",
    section: "Start with the picture",
    spokenText:
      "Now move the fourth coordinate. The visible sphere shrinks, like smaller circular slices near the end of an orange. We have changed the slice, not the five-dimensional shell. Its total remains fixed. The fifth-coordinate slider provides another independent slicing direction.",
    caption: "A smaller slice does not mean the full five-dimensional object has shrunk.",
    watchFor: "The visible radius changes while the full-domain total stays fixed.",
    evidenceIds: ["free-space-calibration"],
    focus: "hidden",
  }),
  chapter({
    id: "slice-and-projection",
    title: "Slice and projection answer different questions",
    section: "Start with the picture",
    spokenText:
      "A slice keeps only points at the chosen hidden coordinates. A projection instead maps points from the full object into the display, like a shadow. Switch between them to see the difference. Selecting a displayed sample reveals the five original coordinates behind it.",
    caption: "Slice: one cross-section. Projection: full-state samples mapped into the display.",
    watchFor: "The surface view switches to the projected point cloud.",
    evidenceIds: ["free-space-calibration"],
    focus: "hidden",
  }),
  chapter({
    id: "gold-cap",
    title: "What the gold cap measures",
    section: "Make the numbers move",
    spokenText:
      "Gold marks a cap: the directions within a chosen angle of the vertical axis. Widen that angle and the cap includes more directions. The percentage uses the full four-dimensional sphere's surface measure. It is not the percentage of gold pixels on your screen.",
    caption: "The cap angle selects directions; the percentage uses the full S⁴ measure.",
    watchFor: "The cap opens and its full-dimensional percentage increases.",
    evidenceIds: ["free-space-calibration"],
    focus: "geometry",
  }),
  chapter({
    id: "fading-history",
    title: "Add up a fading history",
    section: "Make the numbers move",
    spokenText:
      "The time control adds contributions over a longer interval. Exponential decay makes later contributions smaller, so the total approaches a ceiling. This is the instrument's fixed-cap calibration. The related Lean shell theorem has its own source definitions, which you can inspect in the evidence.",
    caption: "Longer time adds more; exponential decay makes each later contribution smaller.",
    watchFor: "Integration time and the space–time total rise; the geometry stays fixed.",
    evidenceIds: ["free-space-calibration", "lean-bathtub-shell"],
    focus: "time",
  }),
  chapter({
    id: "optimal-budget",
    title: "Spend a fixed selection budget",
    section: "Make the numbers move",
    spokenText:
      "Optimal selection asks a different question: with a fixed amount available, where should it go? The instrument ranks weighted samples by their score and fills the highest scores first. Increasing the budget expands the selected set. The calculation uses all five coordinates, even in a slice.",
    caption: "Fill the highest scores first while respecting the full-state mass budget.",
    watchFor: "The gold selected region grows as the mass budget increases.",
    evidenceIds: ["free-space-calibration", "lean-bathtub-shell"],
    focus: "selection",
  }),
  chapter({
    id: "angular-modes",
    title: "Count the waves around the sphere",
    section: "Read the research layer",
    spokenText:
      "Back on the original sphere, colors show a specified angular pattern. The mode number counts how many oscillations fit around the equator. We move from one to four to sixteen. This is a way to understand mode geometry; the colors are not measured fluid velocity.",
    caption: "Mode m counts oscillations. Cyan and lavender show opposite signs.",
    watchFor: "One broad pattern becomes four waves, then sixteen finer waves.",
    evidenceIds: ["sphere-azimuthal-illustration"],
    focus: "research",
  }),
  chapter({
    id: "phase-and-intensity",
    title: "Turn a pattern, then soften it",
    section: "Read the research layer",
    spokenText:
      "Phase turns the color pattern around its axis. Intensity changes how strong that pattern appears. Neither control moves the sphere's surface. Watch the bands turn, then fade. The cap and the shell integral continue to represent the same underlying geometric calculation.",
    caption: "Phase turns the pattern. Intensity changes its strength.",
    watchFor: "The bands turn first, then fade on a fixed sphere.",
    evidenceIds: ["sphere-azimuthal-illustration"],
    focus: "research",
  }),
  chapter({
    id: "hidden-attenuation",
    title: "The hidden slice changes the pattern too",
    section: "Read the research layer",
    spokenText:
      "The colors also use the hidden coordinates. As the slice moves outward, its equator gets smaller and this particular pattern weakens. The graph uses a fixed scale, so that weakening stays visible. It demonstrates the formula's geometry, rather than a fluid losing energy over time.",
    caption: "The pattern uses the same five-dimensional coordinates as the sphere.",
    watchFor: "The slice shrinks and the color amplitude fades together.",
    evidenceIds: ["sphere-azimuthal-illustration"],
    focus: "hidden",
  }),
  chapter({
    id: "radial-limit",
    title: "A ceiling for a proof method",
    section: "Explore the five research questions",
    spokenText:
      "The next five panels explain the reported research frontier. A radial weight gives some distances more emphasis than others. The radial-limit claim says this method cannot raise its threshold beyond two. That limits the method; it does not cap every physical flow's intensity.",
    caption: "The reported threshold limits a weighting method, not every fluid motion.",
    watchFor: "The radial-limit formula and its source scope accompany the sphere.",
    evidenceIds: ["lean-radial-thresholds", "frontier-radial-weight"],
    focus: "research",
  }),
  chapter({
    id: "energy-weight",
    title: "Choose a weight that absorbs energy",
    section: "Explore the five research questions",
    spokenText:
      "The energy-weight question asks how to account for swirl without letting the weighting itself create a bad term. The reported criterion says the reciprocal of the weight should be concave: bending like an arch. Its energy conclusion also needs the equation and boundary assumptions.",
    caption: "Reciprocal concavity is a condition on the weight used in an energy argument.",
    watchFor: "The energy-weight diagram separates the chosen weight from the fluid motion.",
    evidenceIds: ["frontier-reciprocal-concavity"],
    focus: "research",
  }),
  chapter({
    id: "amplitude-cutoff",
    title: "Why inspecting only the peaks can fail",
    section: "Explore the five research questions",
    spokenText:
      "An amplitude cutoff keeps only values above a chosen threshold. The reported counterexample asks whether that shortcut loses essential information about inward flow. Here, truncation means cutting off small field values. The claim concerns a particular closure argument, not the failure of every truncation technique.",
    caption: "This cutoff is in field amplitude. It is not a cut in the timeline.",
    watchFor: "The diagram keeps the proposed cutoff separate from the complete field.",
    evidenceIds: ["frontier-truncation"],
    focus: "research",
  }),
  chapter({
    id: "outflow-cones",
    title: "Give each pushback constant its own meaning",
    section: "Explore the five research questions",
    spokenText:
      "Every spinning part of a fluid can influence motion elsewhere. The cone picture asks which arrangements push outward, and how much. The two reported constants belong to different geometric quantities. Their definitions and normalizations are the next evidence links to complete.",
    caption:
      "Two constants, two source-defined quantities; their definitions must travel with them.",
    watchFor: "The cone and flat-sheet expressions are displayed separately.",
    evidenceIds: ["frontier-outflow-cones"],
    focus: "research",
  }),
  chapter({
    id: "pressure-ledger",
    title: "Check an identity against the receipts",
    section: "Explore the five research questions",
    spokenText:
      "The pressure ledger is an accounting check along the axis: compare the terms of an exact identity with saved simulation values. An identity and a successful numerical audit are separate pieces of evidence. The comparison panel is where imported measurements can be inspected with their provenance.",
    caption: "A formula, a saved checkpoint, and its measured residual answer different questions.",
    watchFor: "The ledger names the data and residuals needed for a numerical check.",
    evidenceIds: ["frontier-pressure-ledger", "ring-cluster-dns"],
    focus: "research",
  }),
  chapter({
    id: "capacity-bound",
    title: "Read the bound with its assumptions",
    section: "Connect the wider model",
    spokenText:
      "Here p is an assumed growth exponent: it describes how rapidly radial intensity rises. The exponent c R describes how rapidly the radius shrinks. Both increase the capacity cost. Under the theorem's stated growth, geometry, and integral assumptions, twice p plus c R cannot exceed one.",
    caption:
      "The formal capacity result includes explicit growth, radius, and integral hypotheses.",
    watchFor: "The capacity relation is linked to the exact formal statement.",
    evidenceIds: ["lean-capacity"],
    focus: "sources",
  }),
  chapter({
    id: "ring-scaling",
    title: "See what a fourth-power prediction means",
    section: "Connect the wider model",
    spokenText:
      "Now visit the ring model. Changing the circulation Reynolds number shows the reported fourth-power shedding prediction. Doubling this input multiplies that prediction by sixteen. The ring is a geometric schematic. The linked formal result uses its own variables, so their conversion must be checked separately.",
    caption: "A fourth-power law turns a factor of two in its input into a factor of sixteen.",
    watchFor: "The input doubles while the predicted shedding value grows sixteenfold.",
    evidenceIds: ["lean-ring-attractor", "h3-reported-frontier"],
    focus: "diagnostics",
  }),
  chapter({
    id: "wall-scales",
    title: "Compare sizes across regimes",
    section: "Connect the wider model",
    spokenText:
      "Wall and turnover compares relative sizes. With the same normalization, quadrupling the Reynolds number doubles the predicted bleed-onset scale. Lowering viscosity changes the relative turnover radius while beta stays fixed. These controls compare scales; they do not replay the time evolution of a boundary layer.",
    caption:
      "These readouts are ratios to a reference case, rather than absolute physical lengths.",
    watchFor: "The bleed scale doubles; the turnover ratio responds to viscosity.",
    evidenceIds: ["lean-wall-bleed", "h3-reported-frontier"],
    focus: "diagnostics",
  }),
  chapter({
    id: "one-sided-outflow",
    title: "Keep the sign of the radial motion",
    section: "Connect the wider model",
    spokenText:
      "Outflow keeps only outward radial velocity. Inward motion contributes zero to this diagnostic. As the signed velocity becomes positive, the meter rises through two. Equality does not satisfy a strictly-below-two condition. The formal result requires its condition over the stated domain, not just one sampled point.",
    caption: "Use the positive part of radial velocity; equality at two is the boundary.",
    watchFor: "The diagnostic stays zero during inward motion, then crosses two.",
    evidenceIds: ["lean-one-sided-outflow"],
    focus: "diagnostics",
  }),
  chapter({
    id: "evidence-and-explore",
    title: "Follow a claim, then try it yourself",
    section: "Your turn",
    spokenText:
      "Every chapter links its supporting record: a calculation, an exact Lean statement, or a research claim still awaiting its source. Open Sources to inspect those distinctions. Compare data brings in recorded observations. Export saves your settings. Pause anywhere, change a control, and follow what actually changes.",
    caption: "Keep the explanation, mathematical statement, and numerical evidence connected.",
    watchFor: "The tour returns to the original sphere, ready for your own exploration.",
    evidenceIds: ["lean-bathtub-shell", "lean-capacity", "sphere-azimuthal-illustration"],
    focus: "sources",
  }),
]);

/** Eased control movement with time to see both endpoints. */
function movement(progress: number, from = 0.15, to = 0.85): number {
  const t = Math.min(1, Math.max(0, (progress - from) / (to - from)));
  return t * t * (3 - 2 * t);
}

function mix(from: number, to: number, progress: number): number {
  return from + (to - from) * progress;
}

function baseFrame(): GuideFrame {
  return {
    scenario: "shell",
    shell: { ...DEFAULT_SHELL },
    selection: { ...DEFAULT_SELECTION },
    view: { ...DEFAULT_VIEW },
    research: {
      ...DEFAULT_SPHERE_RESEARCH_STATE,
      enabled: false,
      parameters: { ...DEFAULT_SPHERE_RESEARCH_STATE.parameters },
    },
    reGamma: 12,
    ringAspectRatio: 0.2,
    nu: 0.01,
    beta: 2,
    radialVelocity: 0.015,
    radius: 1,
    cameraAzimuth: 0,
  };
}

/**
 * A seekable demonstration of actual application inputs. Each result is detached;
 * it does not mutate defaults, infer DNS fields, or attach a proof to a numerical value.
 */
export function sampleGuideFrame(index: number, progress: number): GuideFrame {
  if (!Number.isInteger(index) || index < 0 || index >= GUIDE_CHAPTERS.length) {
    throw new RangeError("Choose an existing walkthrough chapter.");
  }
  if (!Number.isFinite(progress)) throw new RangeError("Walkthrough progress must be finite.");
  const p = Math.min(1, Math.max(0, progress));
  const t = movement(p);
  const frame = baseFrame();
  const id = GUIDE_CHAPTERS[index].id;
  switch (id) {
    case "meet-the-sphere":
      frame.cameraAzimuth = mix(0, 0.7, t);
      break;
    case "hollow-shell":
      frame.shell.innerRadius = mix(0.45, 1.45, t);
      break;
    case "hidden-slice":
      frame.view.hidden4 = mix(0, 1.9, t);
      frame.view.hidden5 = 0;
      break;
    case "slice-and-projection":
      frame.view.mode = p < 0.45 ? "slice" : "projection";
      frame.cameraAzimuth = 0.35;
      break;
    case "gold-cap":
      frame.shell.capAngle = mix(Math.PI / 6, (5 * Math.PI) / 9, t);
      break;
    case "fading-history":
      frame.shell.duration = mix(0, 6, t);
      break;
    case "optimal-budget":
      frame.scenario = "selection";
      frame.selection.massFraction = mix(0.08, 0.4, t);
      break;
    case "angular-modes":
      frame.view.hidden4 = 0;
      frame.view.hidden5 = 0;
      frame.research = {
        enabled: true,
        focus: "modes",
        parameters: { mode: p < 0.32 ? 1 : p < 0.68 ? 4 : 16, amplitude: 0.8, phase: 0 },
      };
      break;
    case "phase-and-intensity":
      frame.view.hidden4 = 0;
      frame.view.hidden5 = 0;
      frame.research = {
        enabled: true,
        focus: "modes",
        parameters: {
          mode: 4,
          amplitude: mix(0.8, 0.18, movement(p, 0.58, 0.85)),
          phase: 2 * Math.PI * movement(p, 0.15, 0.55),
        },
      };
      break;
    case "hidden-attenuation":
      frame.view.hidden4 = mix(0, 1.8, t);
      frame.view.hidden5 = 0;
      frame.research = {
        enabled: true,
        focus: "modes",
        parameters: { mode: 4, amplitude: 0.8, phase: 0 },
      };
      break;
    case "radial-limit":
    case "energy-weight":
    case "amplitude-cutoff":
    case "outflow-cones":
    case "pressure-ledger": {
      const foci: Record<string, string> = {
        "radial-limit": "rings-radial-weight-barrier",
        "energy-weight": "rings-reciprocal-energy-concavity",
        "amplitude-cutoff": "rings-threshold-truncation-obstruction",
        "outflow-cones": "rings-outflow-cone-constants",
        "pressure-ledger": "rings-pressure-head-checkpoints",
      };
      frame.research = {
        enabled: true,
        focus: foci[id],
        parameters: { mode: 4, amplitude: 0.35, phase: 0 },
      };
      frame.cameraAzimuth = mix(0, 0.18, t);
      break;
    }
    case "capacity-bound":
      frame.scenario = "capacity";
      frame.cameraAzimuth = mix(0, 0.18, t);
      break;
    case "ring-scaling":
      frame.scenario = "ring";
      frame.reGamma = mix(10, 20, t);
      break;
    case "wall-scales":
      frame.scenario = "wall";
      frame.reGamma = mix(10, 40, movement(p, 0.15, 0.5));
      frame.nu = mix(0.01, 0.0025, movement(p, 0.55, 0.85));
      break;
    case "one-sided-outflow":
      frame.scenario = "outflow";
      frame.radialVelocity = mix(-0.015, 0.03, t);
      break;
    case "evidence-and-explore":
      frame.research = {
        ...DEFAULT_SPHERE_RESEARCH_STATE,
        parameters: { ...DEFAULT_SPHERE_RESEARCH_STATE.parameters },
      };
      break;
  }
  return frame;
}
