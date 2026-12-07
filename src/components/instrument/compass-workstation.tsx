import { useEffect, useMemo, useRef, useState, type ReactNode } from "react";
import {
  Network,
  Orbit,
  Pause,
  Play,
  RotateCcw,
  SlidersHorizontal,
  Sparkles,
  Square,
  Volume2,
  VolumeX,
} from "lucide-react";
import { ExplainerTheaterButton } from "@/components/instrument/explainer-theater-modal.tsx";
import { MeetLatticePanel } from "@/components/instrument/meet-lattice-panel.tsx";
import { SKILL_VERTICES } from "@/lib/instrument/cdiss-hopf-model.ts";
import {
  CONSTITUTION_CHAPTERS,
  CONSTITUTION_SEQUENCE_DURATION_SEC,
  evaluateConstitutionSequence,
} from "@/lib/instrument/constitution-sequence.ts";
import {
  DRAGON_MOVEMENTS,
  DRAGON_SEQUENCE_DURATION_SEC,
  evaluateDragonSequence,
  formatSequenceTime,
  MOVEMENT_DURATION_SEC,
} from "@/lib/instrument/dragon-sequence.ts";
import {
  PENTARCHY_BEATS,
  PENTARCHY_SEQUENCE_DURATION_SEC,
  evaluatePentarchySequence,
} from "@/lib/instrument/pentarchy-sequence.ts";
import {
  GRAVITY_SCENES,
  GRAVITY_SEQUENCE_DURATION_SEC,
  evaluateGravitySequence,
} from "@/lib/instrument/gravity-sequence.ts";
import {
  DOCUMENTARY_ACTS,
  DOCUMENTARY_SEQUENCE_DURATION_SEC,
  evaluateDocumentarySequence,
} from "@/lib/instrument/documentary-sequence.ts";
import {
  W4_GRIDS,
  W4_MAX_TIME,
  evaluateW4State,
} from "@/lib/instrument/w4-quiet-packing.ts";
import {
  WITNESS_CUTOFFS,
  evaluateWitnessReturn,
} from "@/lib/instrument/witness-return.ts";
import {
  ATLAS_LENS_OPTIONS,
  EPISTEMIC_TIER_META,
  getUnifiedVertex,
  type SingleLensId,
} from "@/lib/instrument/unified-atlas.ts";
import { evaluateActiveCdissHopf, useMathDrive } from "@/lib/instrument/math-drive.ts";
import "../math/math.css";

const RAD_TO_DEG = 180 / Math.PI;
const DEG_TO_RAD = Math.PI / 180;

const ACRONYM_TOOLTIPS = {
  cdiss:
    "CDISS (Coupled Dynamical-Informational State Space): measures how focus and breadth balance across the 12 skill vertices.",
  hopf:
    "Hopf fibration (S³ → S²): pairs each direction on the sphere with a phase circle (S¹), creating geometric twist (holonomy) around loops.",
  w4:
    "W4 Daughter Shell (r = R/2): nested half-radius shell testing whether inner energy packs quietly without spiking the outer skin.",
  witness144:
    "Witness 144: 144-seed fluid-return simulation tracking toroidal/poloidal energy transfer and the +9.409° holonomy twist.",
  leray:
    "Leray cover (4-Section Meet-Lattice): 4 overlapping hemispheres covering the sphere with a hollow center so local views agree without a single global ruler.",
  decGate01:
    "DEC-GATE-01: Constitutional decision-gate rule — geometric telemetry is inspectable evidence only, never automated permission or command.",
} as const;

export function CompassWorkstation({ stage }: { stage: ReactNode }) {
  const [labOpen, setLabOpen] = useState(false);
  const [voiceEnabled, setVoiceEnabled] = useState(true);
  const [showPrimer, setShowPrimer] = useState(false);
  const audioRef = useRef<HTMLAudioElement | null>(null);
  const activeTrackRef = useRef<string>("");

  const activeLens = useMathDrive((s) => s.activeLens);
  const setActiveLens = useMathDrive((s) => s.setActiveLens);
  const dragonVisible = useMathDrive((s) => s.dragonVisible);
  const latticeVisible = useMathDrive((s) => s.latticeVisible);
  const w4Visible = useMathDrive((s) => s.w4Visible);
  const w4Grid = useMathDrive((s) => s.w4Grid);
  const w4Time = useMathDrive((s) => s.w4Time);
  const w4Playing = useMathDrive((s) => s.w4Playing);
  const witnessVisible = useMathDrive((s) => s.witnessVisible);
  const witnessCutoff = useMathDrive((s) => s.witnessCutoff);
  const witnessTime = useMathDrive((s) => s.witnessTime);
  const witnessPlaying = useMathDrive((s) => s.witnessPlaying);
  const sequenceMode = useMathDrive((s) => s.sequenceMode);
  const sequencePlaying = useMathDrive((s) => s.sequencePlaying);
  const userGrabbingCamera = useMathDrive((s) => s.userGrabbingCamera);
  const sequenceTimeSec = useMathDrive((s) => s.sequenceTimeSec);
  const theta = useMathDrive((s) => s.theta);
  const phi = useMathDrive((s) => s.phi);
  const gamma = useMathDrive((s) => s.gamma);
  const chordThreshold = useMathDrive((s) => s.chordThreshold);
  const gripBeta = useMathDrive((s) => s.gripBeta);
  const pathIndices = useMathDrive((s) => s.pathIndices);
  const holonomyLoopActive = useMathDrive((s) => s.holonomyLoopActive);
  const toggleMath = useMathDrive((s) => s.toggle);
  const toggleDragon = useMathDrive((s) => s.toggleDragon);
  const toggleLattice = useMathDrive((s) => s.toggleLattice);
  const toggleW4 = useMathDrive((s) => s.toggleW4);
  const setW4Grid = useMathDrive((s) => s.setW4Grid);
  const setW4Time = useMathDrive((s) => s.setW4Time);
  const toggleW4Playing = useMathDrive((s) => s.toggleW4Playing);
  const toggleWitness = useMathDrive((s) => s.toggleWitness);
  const setWitnessCutoff = useMathDrive((s) => s.setWitnessCutoff);
  const setWitnessTime = useMathDrive((s) => s.setWitnessTime);
  const toggleWitnessPlaying = useMathDrive((s) => s.toggleWitnessPlaying);
  const setSequenceMode = useMathDrive((s) => s.setSequenceMode);
  const toggleSequence = useMathDrive((s) => s.toggleSequence);
  const seekSequence = useMathDrive((s) => s.seekSequence);
  const setTheta = useMathDrive((s) => s.setTheta);
  const setPhi = useMathDrive((s) => s.setPhi);
  const setGamma = useMathDrive((s) => s.setGamma);
  const setChordThreshold = useMathDrive((s) => s.setChordThreshold);
  const setGripBeta = useMathDrive((s) => s.setGripBeta);
  const focusSkillVertex = useMathDrive((s) => s.focusSkillVertex);
  const clearPath = useMathDrive((s) => s.clearPath);
  const startHolonomyLoop = useMathDrive((s) => s.startHolonomyLoop);
  const stopHolonomyLoop = useMathDrive((s) => s.stopHolonomyLoop);

  const snap = useMemo(
    () => evaluateActiveCdissHopf(theta, phi, gamma, chordThreshold, gripBeta, pathIndices),
    [theta, phi, gamma, chordThreshold, gripBeta, pathIndices],
  );
  const w4Snap = useMemo(() => evaluateW4State(w4Grid, w4Time), [w4Grid, w4Time]);
  const witnessSnap = useMemo(
    () => evaluateWitnessReturn(witnessCutoff, witnessTime),
    [witnessCutoff, witnessTime],
  );
  const dragonFrame = useMemo(() => evaluateDragonSequence(sequenceTimeSec), [sequenceTimeSec]);
  const constitutionFrame = useMemo(
    () => evaluateConstitutionSequence(sequenceTimeSec),
    [sequenceTimeSec],
  );
  const pentarchyFrame = useMemo(
    () => evaluatePentarchySequence(sequenceTimeSec),
    [sequenceTimeSec],
  );
  const gravityFrame = useMemo(
    () => evaluateGravitySequence(sequenceTimeSec, witnessCutoff),
    [sequenceTimeSec, witnessCutoff],
  );
  const documentaryFrame = useMemo(
    () => evaluateDocumentarySequence(sequenceTimeSec, witnessCutoff),
    [sequenceTimeSec, witnessCutoff],
  );
  const isConstitutionMode = sequenceMode === "constitution";
  const isPentarchyMode = sequenceMode === "pentarchy";
  const isGravityMode = sequenceMode === "gravity";
  const isDocumentaryMode = sequenceMode === "documentary";
  const activeDurationSec = isConstitutionMode
    ? CONSTITUTION_SEQUENCE_DURATION_SEC
    : isPentarchyMode
      ? PENTARCHY_SEQUENCE_DURATION_SEC
      : isGravityMode
        ? GRAVITY_SEQUENCE_DURATION_SEC
        : isDocumentaryMode
          ? DOCUMENTARY_SEQUENCE_DURATION_SEC
          : DRAGON_SEQUENCE_DURATION_SEC;
  const activeTitle = isConstitutionMode
    ? constitutionFrame.chapter.title
    : isPentarchyMode
      ? pentarchyFrame.beat.title
      : isGravityMode
        ? gravityFrame.scene.title
        : isDocumentaryMode
          ? documentaryFrame.dynamicTitle
          : dragonFrame.movement.title;
  const activeSubtitle = isConstitutionMode
    ? constitutionFrame.chapter.subtitle
    : isPentarchyMode
      ? pentarchyFrame.beat.subtitle
      : isGravityMode
        ? gravityFrame.scene.subtitle
        : isDocumentaryMode
          ? documentaryFrame.dynamicSubtitle
          : dragonFrame.movement.subtitle;
  const activeChapterIdx = isConstitutionMode
    ? constitutionFrame.chapter.index
    : isPentarchyMode
      ? pentarchyFrame.beat.index
      : isGravityMode
        ? gravityFrame.scene.index
        : isDocumentaryMode
          ? documentaryFrame.act.index
          : dragonFrame.movement.index;

  const activeSet = useMemo(() => new Set(snap.activeVertexIndices), [snap.activeVertexIndices]);
  const shadowSet = useMemo(() => new Set(snap.shadowVertexIndices), [snap.shadowVertexIndices]);

  // Synchronize spoken narration MP3 with Constitution × Math, Pentarchy 6D, Gravity of Return, Live Doc, or 11:11 Dragon
  // Pauses audio cleanly while the user grabs/explores the 3D instrument and resumes on snap-back.
  useEffect(() => {
    if (typeof window === "undefined") return;
    if (!audioRef.current) {
      audioRef.current = new Audio();
      audioRef.current.preload = "auto";
    }
    const audio = audioRef.current;
    if (!sequencePlaying || !voiceEnabled || userGrabbingCamera) {
      audio.pause();
      return;
    }
    const trackKey = `${sequenceMode}-${activeChapterIdx}`;
    const trackSrc = isConstitutionMode
      ? constitutionFrame.chapter.audioSrc
      : isPentarchyMode
        ? pentarchyFrame.beat.audioSrc
        : isGravityMode
          ? gravityFrame.scene.audioSrc
          : isDocumentaryMode
            ? documentaryFrame.act.audioSrc
            : `/compass-views/voice/dragon-${String(activeChapterIdx + 1).padStart(2, "0")}.mp3`;
    const localSec = isConstitutionMode
      ? constitutionFrame.chapterLocalSec
      : isPentarchyMode
        ? pentarchyFrame.beatLocalSec
        : isGravityMode
          ? gravityFrame.sceneLocalSec
          : isDocumentaryMode
            ? documentaryFrame.actLocalSec
            : Math.max(0, sequenceTimeSec - activeChapterIdx * MOVEMENT_DURATION_SEC);

    if (activeTrackRef.current !== trackKey) {
      activeTrackRef.current = trackKey;
      audio.src = trackSrc;
      audio.currentTime = localSec;
      void audio.play().catch(() => {});
    } else {
      if (Math.abs(audio.currentTime - localSec) > 1.2) {
        audio.currentTime = localSec;
      }
      if (audio.paused) {
        void audio.play().catch(() => {});
      }
    }
  }, [
    activeChapterIdx,
    constitutionFrame.chapter.audioSrc,
    constitutionFrame.chapterLocalSec,
    documentaryFrame.act.audioSrc,
    documentaryFrame.actLocalSec,
    gravityFrame.scene.audioSrc,
    gravityFrame.sceneLocalSec,
    isConstitutionMode,
    isDocumentaryMode,
    isGravityMode,
    isPentarchyMode,
    pentarchyFrame.beat.audioSrc,
    pentarchyFrame.beatLocalSec,
    sequenceMode,
    sequencePlaying,
    sequenceTimeSec,
    userGrabbingCamera,
    voiceEnabled,
  ]);

  useEffect(() => {
    return () => {
      audioRef.current?.pause();
    };
  }, []);

  const resetAll = () => {
    focusSkillVertex(0);
    setGamma(0);
    setGripBeta(2.6);
    setChordThreshold(0.32);
    clearPath();
  };

  const handleLiveDocToggle = () => {
    if (isDocumentaryMode) {
      toggleSequence();
    } else {
      setSequenceMode("documentary");
      toggleSequence();
    }
  };

  return (
    <div
      className="math-app flex h-dvh min-h-dvh flex-col overflow-hidden bg-[#070b12] text-[#e6edf5]"
      data-testid="compass-workstation"
    >
      {!labOpen ? (
        /* Clean Stage — Minimal Single-Row Control Bar */
        <header
          className="flex shrink-0 flex-wrap items-center justify-between gap-3 border-b border-[#1b293d] bg-[#070d16]/95 px-4 py-2.5 backdrop-blur-md"
          data-testid="clean-stage-bar"
        >
          <div className="flex min-w-0 items-center gap-2.5">
            <span className="flex h-8 w-8 shrink-0 items-center justify-center rounded-lg border border-[#22354f] bg-[#0b1523] text-[#70dce8]">
              <Orbit size={18} strokeWidth={1.5} />
            </span>
            <div className="flex min-w-0 flex-wrap items-baseline gap-x-2.5 gap-y-0.5">
              <h1 className="text-sm font-semibold tracking-tight text-[#eef4fa] sm:text-base">
                3D Hopf Compass
              </h1>
              <span className="text-xs text-[#8ba0b8]">
                Drag to orbit · Keep the center hollow
              </span>
            </div>
          </div>

          <div className="flex flex-wrap items-center gap-2">
            <button
              type="button"
              onClick={handleLiveDocToggle}
              className="inline-flex items-center gap-1.5 rounded-lg border border-[#2dd4bf]/55 bg-[#0a2326] px-3 py-1.5 text-xs font-medium text-[#99f6e4] transition hover:border-[#5eead4] hover:bg-[#0f3236]"
              title="Play or pause the 5-act interactive 3D documentary walkthrough"
            >
              {isDocumentaryMode && sequencePlaying ? <Pause size={14} /> : <Play size={14} />}
              <span>
                {isDocumentaryMode && sequencePlaying
                  ? `Pause Live Doc · ${formatSequenceTime(sequenceTimeSec)}`
                  : "Live Doc · 5 Acts"}
              </span>
            </button>

            <a
              href="/environment?warmup=1"
              className="inline-flex items-center gap-1.5 rounded-lg border border-[#22344d] bg-[#0c1421] px-3 py-1.5 text-xs font-medium text-[#c7d7e8] transition hover:border-[#3c567a] hover:text-[#eef4fa]"
              title="Open the guided breathing prologue"
            >
              Prologue
            </a>

            <button
              type="button"
              onClick={() => setLabOpen(true)}
              className="inline-flex items-center gap-1.5 rounded-lg border border-[#70dce8]/60 bg-[#122b38] px-3 py-1.5 text-xs font-semibold text-[#e8fafc] transition hover:border-[#70dce8] hover:bg-[#193c4d]"
              title="Expand full workstation controls, overlays, lenses, and telemetry"
            >
              <SlidersHorizontal size={14} />
              <span>Lab &amp; Tools</span>
            </button>
          </div>
        </header>
      ) : (
        <>
          {/* Unified Interfractal Header (Lab & Tools) */}
          <header className="math-header shrink-0">
            <a href="/math" className="math-brand" aria-label="Interfractal mathematical instrument">
              <span className="math-logo">
                <Orbit size={25} strokeWidth={1.3} />
              </span>
              <span>
                INTERFRACTAL<small>Mathematical instrument</small>
              </span>
            </a>
            <div className="math-header-actions">
              <button
                type="button"
                className="math-secondary"
                onClick={() => setLabOpen(false)}
                title="Collapse Lab & Tools back to the unobstructed Clean Stage"
              >
                <span>← Clean Stage</span>
              </button>
              <ExplainerTheaterButton
                onBeforeOpen={() => {
                  if (sequencePlaying) toggleSequence();
                }}
              />
              <button
                type="button"
                className="math-tour-trigger"
                onClick={toggleSequence}
                title="Play or pause the live 60fps interactive walkthrough"
              >
                {sequencePlaying ? <Pause size={14} /> : <Play size={14} />}
                <span>
                  {sequencePlaying
                    ? `Pause · ${formatSequenceTime(sequenceTimeSec)}`
                    : isConstitutionMode
                      ? "Play Constitution · 09:37"
                      : isPentarchyMode
                        ? `Play Pentarchy 6D · ${formatSequenceTime(PENTARCHY_SEQUENCE_DURATION_SEC)}`
                        : isGravityMode
                          ? `Play Gravity Pilot · ${formatSequenceTime(GRAVITY_SEQUENCE_DURATION_SEC)}`
                          : isDocumentaryMode
                            ? `Play Live Doc · ${formatSequenceTime(DOCUMENTARY_SEQUENCE_DURATION_SEC)}`
                            : "Play 11:11 Dragon"}
                </span>
              </button>
              <button
                type="button"
                className={voiceEnabled ? "math-secondary" : "math-quiet"}
                onClick={() => setVoiceEnabled((v) => !v)}
                aria-pressed={voiceEnabled}
                title="Toggle voiceover narration"
              >
                {voiceEnabled ? <Volume2 size={14} /> : <VolumeX size={14} />}
                <span>{voiceEnabled ? "Voice · On" : "Voice · Off"}</span>
              </button>
              <button
                type="button"
                className={dragonVisible ? "math-secondary" : "math-quiet"}
                onClick={toggleDragon}
                aria-pressed={dragonVisible}
                title={`Toggle the procedural 3D Hopf Dragon mesh — ${ACRONYM_TOOLTIPS.hopf}`}
              >
                <Sparkles size={14} />
                <span>{dragonVisible ? "Dragon · On" : "Dragon · Off"}</span>
              </button>
              <button
                type="button"
                className={latticeVisible ? "math-secondary" : "math-quiet"}
                onClick={toggleLattice}
                aria-pressed={latticeVisible}
                title={ACRONYM_TOOLTIPS.leray}
              >
                <Network size={14} />
                <span>{latticeVisible ? "Lattice · On" : "Lattice · Off"}</span>
              </button>
              <button
                type="button"
                className={w4Visible ? "math-secondary" : "math-quiet"}
                onClick={toggleW4}
                aria-pressed={w4Visible}
                title={ACRONYM_TOOLTIPS.w4}
              >
                <Orbit size={14} />
                <span>{w4Visible ? "W4 Shell · On" : "W4 Shell · Off"}</span>
              </button>
              <button
                type="button"
                className={witnessVisible ? "math-secondary" : "math-quiet"}
                onClick={toggleWitness}
                aria-pressed={witnessVisible}
                title={ACRONYM_TOOLTIPS.witness144}
              >
                <Sparkles size={14} />
                <span>{witnessVisible ? "Witness 144 · On" : "Witness 144 · Off"}</span>
              </button>
              <button
                type="button"
                className="math-quiet"
                onClick={() => (holonomyLoopActive ? stopHolonomyLoop() : startHolonomyLoop())}
                title={`Run one exact parallel-transport latitude loop and stop at Hopf holonomy Ω(θ) = π(1 − cos θ) — ${ACRONYM_TOOLTIPS.hopf}`}
              >
                {holonomyLoopActive ? <Square size={14} /> : <Play size={14} />}
                <span>
                  {holonomyLoopActive
                    ? "Stop loop"
                    : `Holonomy · Ω ${snap.holonomyDeg.toFixed(0)}°`}
                </span>
              </button>
              {pathIndices.length >= 2 ? (
                <button
                  type="button"
                  className="math-quiet"
                  onClick={clearPath}
                  title="Clear participatory geodesic path on S²"
                >
                  <RotateCcw size={15} />
                  <span>Clear path</span>
                </button>
              ) : null}
              <button
                type="button"
                className="math-quiet"
                onClick={toggleMath}
                title="Switch to the legacy polyhedral room view"
              >
                <SlidersHorizontal size={15} />
                <span>Legacy view</span>
              </button>
            </div>
          </header>

          {/* Canonical Editions Strip — exact parity with /math */}
          <div className="math-editions shrink-0" role="navigation" aria-label="Canonical visualizer editions">
            <span className="math-editions-label">Canonical editions</span>
            <a href="/math" className="math-edition-link">
              <strong>Ed. 03</strong> Blended 5D Sphere &amp; Local Chart
            </a>
            <a href="/math" className="math-edition-link">
              <strong>Ed. 02</strong> 5D Sphere &amp; Research
            </a>
            <span
              className="math-edition-link active"
              aria-current="page"
              title={ACRONYM_TOOLTIPS.cdiss}
            >
              <strong>Ed. 01</strong> CDISS × Hopf State Compass
              <span className="math-edition-tag">Active</span>
            </span>
          </div>
        </>
      )}

      {/* Clean Stage (1-col) vs Lab & Tools (3-col Interfractal Workstation) */}
      <div
        className={
          labOpen
            ? "grid min-h-0 flex-1 grid-cols-1 overflow-y-auto lg:grid-cols-[272px_1fr_288px] lg:overflow-hidden"
            : "grid min-h-0 flex-1 grid-cols-1 overflow-hidden"
        }
      >
        {/* Left Control Rail (Lab & Tools only) */}
        {labOpen ? (
          <aside
            key="left-rail"
            className="flex flex-col gap-4 border-b border-[#1b293d] bg-[#0a1019] p-4 lg:overflow-y-auto lg:border-b-0 lg:border-r"
          >
            <div className="flex items-center justify-between">
              <span
                className="flex items-center gap-1.5 text-xs font-medium tracking-wide text-[#d8e4f0]"
                title={ACRONYM_TOOLTIPS.hopf}
              >
                <SlidersHorizontal size={14} className="text-[#70dce8]" />
                Hopf &amp; Grip Controls
              </span>
              <button
                type="button"
                onClick={resetAll}
                className="text-[0.7rem] text-[#8ba0b8] transition hover:text-[#e6edf5]"
              >
                Reset
              </button>
            </div>

          <div className="flex flex-col gap-3.5 text-xs">
            <label className="flex flex-col gap-1.5">
              <div className="flex items-center justify-between">
                <span className="text-[#9cb1c7]">Polar latitude θ</span>
                <span className="font-mono tabular-nums text-[#e6edf5]">
                  {Math.round(theta * RAD_TO_DEG)}°
                </span>
              </div>
              <input
                type="range"
                min={12}
                max={168}
                step={1}
                value={Math.round(theta * RAD_TO_DEG)}
                onChange={(e) => setTheta(Number(e.target.value) * DEG_TO_RAD)}
                aria-label="Polar latitude theta in degrees"
                className="h-1.5 w-full cursor-pointer accent-[#70dce8]"
              />
            </label>

            <label className="flex flex-col gap-1.5">
              <div className="flex items-center justify-between">
                <span className="text-[#9cb1c7]">Azimuth φ (seam e^iφ)</span>
                <span className="font-mono tabular-nums text-[#e6edf5]">
                  {Math.round(phi * RAD_TO_DEG)}°
                </span>
              </div>
              <input
                type="range"
                min={0}
                max={360}
                step={1}
                value={Math.round(phi * RAD_TO_DEG)}
                onChange={(e) => setPhi(Number(e.target.value) * DEG_TO_RAD)}
                aria-label="Azimuth phi in degrees"
                className="h-1.5 w-full cursor-pointer accent-[#70dce8]"
              />
            </label>

            <label className="flex flex-col gap-1.5" title={ACRONYM_TOOLTIPS.hopf}>
              <div className="flex items-center justify-between">
                <span className="text-[#9cb1c7]">U(1) Hopf fiber gauge γ</span>
                <span className="font-mono tabular-nums text-[#f2c66d]">
                  {Math.round(gamma * RAD_TO_DEG)}°
                </span>
              </div>
              <input
                type="range"
                min={0}
                max={360}
                step={1}
                value={Math.round(gamma * RAD_TO_DEG)}
                onChange={(e) => setGamma(Number(e.target.value) * DEG_TO_RAD)}
                aria-label="Hopf fiber gauge gamma in degrees"
                className="h-1.5 w-full cursor-pointer accent-[#f2c66d]"
              />
            </label>

            <label className="flex flex-col gap-1.5">
              <div className="flex items-center justify-between">
                <span className="text-[#9cb1c7]">Optimal grip β</span>
                <span className="font-mono tabular-nums text-[#70dce8]">
                  {gripBeta.toFixed(1)}
                </span>
              </div>
              <input
                type="range"
                min={0.4}
                max={6.0}
                step={0.1}
                value={gripBeta}
                onChange={(e) => setGripBeta(Number(e.target.value))}
                aria-label="Optimal grip concentration beta"
                className="h-1.5 w-full cursor-pointer accent-[#70dce8]"
              />
            </label>

            <label className="flex flex-col gap-1.5">
              <div className="flex items-center justify-between">
                <span className="text-[#9cb1c7]">Chord threshold τ</span>
                <span className="font-mono tabular-nums text-[#5fd3a4]">
                  {chordThreshold.toFixed(2)}
                </span>
              </div>
              <input
                type="range"
                min={0.15}
                max={0.65}
                step={0.01}
                value={chordThreshold}
                onChange={(e) => setChordThreshold(Number(e.target.value))}
                aria-label="Topological chord activation threshold"
                className="h-1.5 w-full cursor-pointer accent-[#5fd3a4]"
              />
            </label>
          </div>

          {/* 12 Icosahedral Skill Vertices */}
          <div className="flex flex-col gap-2 border-t border-[#1b293d] pt-3.5">
            <div className="flex items-center justify-between">
              <span className="text-[0.68rem] uppercase tracking-[0.14em] text-[#8ba0b8]">
                12 Skill Vertices
              </span>
              <span className="text-[0.65rem] text-[#6a819c]">Click to steer</span>
            </div>
            <div className="grid grid-cols-2 gap-1.5">
              {SKILL_VERTICES.map((v) => {
                const isNearest = v.index === snap.nearestVertex.index;
                const isAntipode = v.index === snap.antipodalVertex.index;
                const isActive = activeSet.has(v.index);
                const isShadow = shadowSet.has(v.index);
                const uEntry = getUnifiedVertex(v.index);
                const chipLens: SingleLensId = activeLens === "unified" ? "math" : activeLens;
                const chipAnn = uEntry.lenses[chipLens];
                return (
                  <button
                    key={v.id}
                    type="button"
                    onClick={() => focusSkillVertex(v.index)}
                    title={`${chipAnn.title} (v${v.index}) — ${chipAnn.summary}${isAntipode ? " · antipodal shadow pole" : ""}`}
                    className={
                      isNearest
                        ? "truncate rounded-md border border-[#70dce8] bg-[#133242] px-2.5 py-1.5 text-left text-[0.72rem] font-medium text-[#e8fafc]"
                        : isActive
                          ? "truncate rounded-md border border-[#5fd3a4]/45 bg-[#102926] px-2.5 py-1.5 text-left text-[0.72rem] text-[#c7f5e2]"
                          : isAntipode
                            ? "truncate rounded-md border border-[#a984e8]/60 bg-[#201633] px-2.5 py-1.5 text-left text-[0.72rem] text-[#dfd0ff]"
                            : isShadow
                              ? "truncate rounded-md border border-[#a984e8]/25 bg-[#130f20] px-2.5 py-1.5 text-left text-[0.72rem] text-[#a792cc]"
                              : "truncate rounded-md border border-[#1f2e45] bg-[#0e1623] px-2.5 py-1.5 text-left text-[0.72rem] text-[#8ba0b8] hover:border-[#344b6d] hover:text-[#dce7f3]"
                    }
                  >
                    {chipAnn.shortLabel}
                  </button>
                );
              })}
            </div>
          </div>
          </aside>
        ) : null}

        {/* Center 3D Stage — 100% unobstructed */}
        <main key="center-stage" className="relative flex min-h-[480px] flex-1 flex-col bg-[#04070d]">
          {labOpen ? (
            <div className="pointer-events-none absolute left-5 right-5 top-4 z-10 flex flex-wrap items-start justify-between gap-2">
              <div className="flex flex-col gap-0.5">
                <span
                  className="pointer-events-auto font-mono text-[0.65rem] uppercase tracking-[0.16em] text-[#70dce8]"
                  title={ACRONYM_TOOLTIPS.cdiss}
                >
                  Edition 01 · CDISS × Hopf State Compass
                </span>
                <h1
                  className="pointer-events-auto text-xl font-normal tracking-tight text-[#eef4fa]"
                  title={ACRONYM_TOOLTIPS.hopf}
                >
                  Icosahedral skill vertices &amp; Hopf fibration
                </h1>
                <div className="mt-1 flex flex-wrap items-center gap-3 text-[0.7rem] text-[#8ba0b8]">
                  <span className="flex items-center gap-1.5">
                    <span className="h-2 w-2 rounded-full bg-[#5fd3a4]" />
                    Chorded simplex (+n)
                  </span>
                  <span className="flex items-center gap-1.5">
                    <span className="h-2 w-2 rounded-full bg-[#a984e8]" />
                    Antipodal shadow (−n)
                  </span>
                  <span className="pointer-events-auto flex items-center gap-1.5" title={ACRONYM_TOOLTIPS.hopf}>
                    <span className="h-2 w-2 rounded-full bg-[#f2c66d]" />
                    Hopf fiber S¹
                  </span>
                  <span className="flex items-center gap-1.5">
                    <span className="h-2 w-2 rounded-full bg-[#ff8578]" />
                    Chart seam e^iφ
                  </span>
                </div>
              </div>

              {/* 5-Pill Unified Atlas Lens Switcher */}
              <div
                className="pointer-events-auto inline-flex flex-wrap items-center gap-1 rounded-lg border border-[#1f324a] bg-[#070e18]/90 p-1 font-mono text-[0.64rem] backdrop-blur-sm"
                role="group"
                aria-label="Unified atlas interpretive lens"
              >
                {ATLAS_LENS_OPTIONS.map((opt) => {
                  const selected = activeLens === opt.id;
                  const tierColor = EPISTEMIC_TIER_META[opt.defaultTier].color;
                  return (
                    <button
                      key={opt.id}
                      type="button"
                      aria-pressed={selected}
                      onClick={() => setActiveLens(opt.id)}
                      style={
                        selected
                          ? {
                              borderColor: `${tierColor}99`,
                              background: "#101e30",
                              color: "#eef4fa",
                            }
                          : {
                              borderColor: "transparent",
                              background: "transparent",
                              color: "#8ba0b8",
                            }
                      }
                      className="inline-flex items-center gap-1.5 rounded border px-2 py-1 transition hover:text-[#eef4fa]"
                    >
                      <span
                        className="h-1.5 w-1.5 rounded-full"
                        style={{ background: tierColor }}
                      />
                      <span>{opt.label}</span>
                    </button>
                  );
                })}
              </div>
            </div>
          ) : null}

          <div className="relative min-h-0 flex-1">
            {stage}

            {/* Live Non-Blocking Pentarchy 6D Story & Epistemic Overlay */}
            {isPentarchyMode && (labOpen || sequencePlaying) ? (
              <>
                {/* Top-Right: Live Grab/Snap-Back Status + 5D Slice + Beat 11 Triaxial */}
                <div className="pointer-events-none absolute right-3 top-3 z-20 flex flex-col items-end gap-1.5 font-mono text-[0.62rem]">
                  <div
                    className={`rounded-full border px-2.5 py-1 backdrop-blur-md ${
                      userGrabbingCamera
                        ? "border-[#f2c66d]/75 bg-[#241b09]/92 text-[#fde68a]"
                        : sequencePlaying
                          ? "border-[#5eead4]/55 bg-[#09201f]/88 text-[#99f6e4]"
                          : "border-[#334b6b] bg-[#09121f]/88 text-[#a9bfd6]"
                    }`}
                  >
                    {userGrabbingCamera
                      ? "Manual Grab · Release to Snap Back"
                      : sequencePlaying
                        ? "Following Story · Drag or Scroll to Explore"
                        : "Paused · Press Play or Drag to Explore"}
                  </div>

                  <div className="rounded-md border border-[#38bdf8]/30 bg-[#060d18]/85 px-2.5 py-1.5 text-right text-[0.6rem] text-[#c7d9ec] backdrop-blur-md">
                    <div className="text-[#70dce8]">
                      ℝ⁵ × [0, T] Slice: {pentarchyFrame.slice.kind.toUpperCase()}
                    </div>
                    <div className="tabular-nums text-[#9cb3c9]">
                      (x₄, x₅) = ({pentarchyFrame.hidden4.toFixed(2)},{" "}
                      {pentarchyFrame.hidden5.toFixed(2)}) · r_vis{" "}
                      {pentarchyFrame.slice.outerRadius.toFixed(2)}
                    </div>
                  </div>

                  {pentarchyFrame.triaxialBetaS !== null &&
                  pentarchyFrame.triaxialFactor !== null ? (
                    <div className="rounded-md border border-[#f2c66d]/45 bg-[#1a1407]/90 px-2.5 py-1.5 text-right text-[0.6rem] text-[#fde68a] backdrop-blur-md">
                      <div>
                        3D NS Triaxial (Independent): β_S ={" "}
                        {pentarchyFrame.triaxialBetaS.toFixed(2)} →{" "}
                        {pentarchyFrame.triaxialFactor.toFixed(2)}×
                      </div>
                      <div className="text-[0.57rem] text-[#d6be8a]">
                        {pentarchyFrame.triaxialBetaS < -0.15
                          ? "2:1 Resistive Uniaxial Tube"
                          : pentarchyFrame.triaxialBetaS > 0.15
                            ? "1:2 Helpful Biaxial Sheet"
                            : "1:1 Planar Saddle"}
                      </div>
                    </div>
                  ) : null}
                </div>

                {/* Bottom Subtitle Card: Chapter Title, Quote & 3-Layer Epistemic Strip */}
                <div className="pointer-events-none absolute inset-x-3 bottom-3 z-20 flex flex-col gap-1.5">
                  <div className="max-w-2xl rounded-lg border border-[#5eead4]/30 bg-[#060d18]/85 px-3.5 py-2 backdrop-blur-md">
                    <div className="flex flex-wrap items-center gap-2 font-mono text-[0.6rem] uppercase tracking-[0.14em] text-[#5eead4]">
                      <span>{pentarchyFrame.beat.act}</span>
                      <span className="text-[#4b6480]">·</span>
                      <span>
                        Beat {pentarchyFrame.beat.num}/12 ({pentarchyFrame.beat.chapterCode})
                      </span>
                    </div>
                    <div className="mt-0.5 flex flex-wrap items-baseline gap-x-2.5">
                      <span className="text-[0.98rem] font-semibold tracking-tight text-[#f4f8fc]">
                        {pentarchyFrame.beat.title}
                      </span>
                      <span className="font-serif text-[0.76rem] italic text-[#f7d88b]">
                        {pentarchyFrame.beat.quote}
                      </span>
                    </div>
                    <p className="mt-1 text-[0.69rem] leading-snug text-[#dbeafe]">
                      {pentarchyFrame.beat.visualExplainer}
                    </p>
                    <div className="mt-1.5 hidden flex-col gap-0.5 border-t border-[#1e3048] pt-1 text-[0.62rem] md:flex">
                      <div className="truncate">
                        <span className="mr-2 font-mono text-[0.57rem] font-semibold uppercase text-[#5eead4]">
                          Formal
                        </span>
                        <span className="text-[#cde0f2]">{pentarchyFrame.beat.formalTheorem}</span>
                      </div>
                      <div className="truncate">
                        <span className="mr-2 font-mono text-[0.57rem] font-semibold uppercase text-[#f2c66d]">
                          Instrument
                        </span>
                        <span className="text-[#cde0f2]">{pentarchyFrame.beat.instrumentMapping}</span>
                      </div>
                      <div className="truncate">
                        <span className="mr-2 font-mono text-[0.57rem] font-semibold uppercase text-[#c084fc]">
                          Analogy
                        </span>
                        <span className="text-[#cde0f2]">{pentarchyFrame.beat.narrativeAnalogy}</span>
                      </div>
                    </div>
                  </div>
                </div>
              </>
            ) : null}

            {/* Live Non-Blocking Gravity of Return Documentary Pilot Overlay */}
            {isGravityMode && (labOpen || sequencePlaying) ? (
              <>
                <div className="pointer-events-none absolute right-3 top-3 z-20 flex flex-col items-end gap-1.5 font-mono text-[0.62rem]">
                  <div
                    className={`rounded-full border px-2.5 py-1 backdrop-blur-md ${
                      userGrabbingCamera
                        ? "border-[#f2c66d]/75 bg-[#241b09]/92 text-[#fde68a]"
                        : sequencePlaying
                          ? "border-[#5eead4]/55 bg-[#09201f]/88 text-[#99f6e4]"
                          : "border-[#334b6b] bg-[#09121f]/88 text-[#a9bfd6]"
                    }`}
                  >
                    {userGrabbingCamera
                      ? "Manual Grab · Release to Snap Back"
                      : sequencePlaying
                        ? "Following Pilot · Drag or Scroll to Explore"
                        : "Paused · Press Play or Drag to Explore"}
                  </div>
                  <div className="rounded-md border border-[#f2c66d]/35 bg-[#060d18]/85 px-2.5 py-1 text-right text-[0.58rem] text-[#f7d88b] backdrop-blur-md">
                    This picture is evidence. It is not a Yes.
                  </div>
                </div>

                <div className="pointer-events-none absolute bottom-3 left-3 z-20 max-w-xl rounded-lg border border-[#f2c66d]/35 bg-[#060d18]/86 px-3.5 py-2 backdrop-blur-md">
                  <div className="flex flex-wrap items-center gap-2 font-mono text-[0.59rem] uppercase tracking-[0.14em] text-[#f2c66d]">
                    <span>THE GRAVITY OF RETURN · 3D PILOT</span>
                    <span className="text-[#4b6480]">·</span>
                    <span>{gravityFrame.scene.actLabel}</span>
                  </div>
                  <div className="mt-0.5 text-[0.98rem] font-semibold tracking-tight text-[#f4f8fc]">
                    {gravityFrame.scene.title}
                  </div>
                  <p className="mt-1 text-[0.69rem] leading-snug text-[#dbeafe]">
                    {gravityFrame.scene.caption}
                  </p>
                  <div className="mt-1 font-mono text-[0.57rem] text-[#8ba0b8]">
                    Numerical NS estimate (ν=1/8, a=1/2) · Lean certifies local transport rule · continuum bound open
                  </div>
                </div>
              </>
            ) : null}

            {/* Live Doc · 5-Act Interactive Close-Up Documentary Overlay (with grab-and-snap-back + live telemetry) */}
            {isDocumentaryMode && (labOpen || sequencePlaying || sequenceTimeSec > 0) ? (
              <>
                <div className="pointer-events-none absolute right-3 top-3 z-20 flex flex-col items-end gap-1.5 font-mono">
                  <div
                    className={`rounded-md border px-2.5 py-1 text-[0.61rem] uppercase tracking-[0.11em] backdrop-blur-md ${
                      userGrabbingCamera
                        ? "border-[#5eead4]/75 bg-[#092023]/90 text-[#99f6e4]"
                        : "border-[#2dd4bf]/60 bg-[#071920]/88 text-[#99f6e4]"
                    }`}
                  >
                    {userGrabbingCamera
                      ? "Manual Grab · Release to Snap Back"
                      : sequencePlaying
                        ? "Following Live Doc · Drag or Scroll to Explore"
                        : "Paused · Press Play or Drag to Explore"}
                  </div>
                  <div className="rounded-md border border-[#2dd4bf]/45 bg-[#060d18]/86 px-2.5 py-1 text-[0.59rem] text-[#99f6e4] backdrop-blur-md">
                    {documentaryFrame.telemetry}
                  </div>
                  {documentaryFrame.showWatermark ? (
                    <div className="rounded-md border border-[#f2c66d]/35 bg-[#060d18]/85 px-2.5 py-1 text-right text-[0.58rem] italic text-[#f7d88b] backdrop-blur-md">
                      This picture is evidence. It is not a Yes.
                    </div>
                  ) : null}
                </div>

                <div className="pointer-events-none absolute bottom-3 left-3 z-20 max-w-xl rounded-lg border border-[#2dd4bf]/40 bg-[#060d18]/88 px-3.5 py-2 backdrop-blur-md">
                  <div className="flex flex-wrap items-center gap-2 font-mono text-[0.59rem] uppercase tracking-[0.14em] text-[#2dd4bf]">
                    <span>INTERFRACTAL · LIVE 3D INSTRUMENT DOC</span>
                    <span className="text-[#4b6480]">·</span>
                    <span>{documentaryFrame.act.actLabel}</span>
                  </div>
                  <div className="mt-0.5 text-[0.98rem] font-semibold tracking-tight text-[#f4f8fc]">
                    {documentaryFrame.dynamicTitle}
                  </div>
                  <p className="mt-1 text-[0.69rem] leading-snug text-[#dbeafe]">
                    {documentaryFrame.act.caption}
                  </p>
                </div>
              </>
            ) : null}

            {/* Interactive 144-Seed No-Slip Witness Return Controls (Bottom-Right when Lab & Witness 144 are On) */}
            {labOpen && witnessVisible ? (
              <div className="absolute bottom-3 right-3 z-20 w-[278px] rounded-lg border border-[#f2c66d]/40 bg-[#060d18]/90 p-2.5 font-mono text-[0.61rem] text-[#dbeafe] shadow-lg backdrop-blur-md">
                <div className="flex items-center justify-between gap-1.5">
                  <span
                    className="uppercase tracking-[0.11em] text-[#f2c66d]"
                    title={ACRONYM_TOOLTIPS.witness144}
                  >
                    144-Seed Witness Return
                  </span>
                  <span
                    className={`rounded px-1.5 py-0.5 text-[0.54rem] font-semibold ${
                      witnessSnap.atReturn
                        ? "border border-[#f2c66d]/65 bg-[#241b09] text-[#fde68a]"
                        : "border border-[#2ecad3]/55 bg-[#0a2326] text-[#99f6e4]"
                    }`}
                  >
                    {witnessSnap.atReturn ? "RETURN · +9.409°" : `W = ${witnessSnap.totalWitness.toFixed(3)}×`}
                  </span>
                </div>

                {/* Admissible Cutoff Switcher */}
                <div className="mt-1.5 grid grid-cols-2 gap-1">
                  {WITNESS_CUTOFFS.map((c) => {
                    const active = c.id === witnessCutoff;
                    return (
                      <button
                        key={c.id}
                        type="button"
                        aria-pressed={active}
                        onClick={() => setWitnessCutoff(c.id)}
                        className={`rounded border px-1.5 py-0.5 text-center text-[0.56rem] transition ${
                          active
                            ? "border-[#f2c66d]/75 bg-[#241b09] text-[#fde68a]"
                            : "border-[#1d2e47] bg-[#0a1220] text-[#7c92ab] hover:text-[#dbeafe]"
                        }`}
                      >
                        {c.shortLabel} ({c.returnT.toFixed(6)})
                      </button>
                    );
                  })}
                </div>

                {/* Scrub Play/Pause + Time Slider */}
                <div className="mt-2 flex items-center gap-1.5">
                  <button
                    type="button"
                    onClick={toggleWitnessPlaying}
                    className="inline-flex shrink-0 items-center gap-1 rounded border border-[#f2c66d]/45 bg-[#22190a] px-1.5 py-0.5 text-[0.57rem] text-[#fde68a] hover:bg-[#31240e]"
                  >
                    {witnessPlaying ? <Pause size={10} /> : <Play size={10} />}
                    <span>{witnessPlaying ? "Pause" : "Scrub"}</span>
                  </button>
                  <input
                    type="range"
                    min={0}
                    max={witnessSnap.cutoff.returnT}
                    step={0.001}
                    value={Math.min(witnessTime, witnessSnap.cutoff.returnT)}
                    onChange={(e) => setWitnessTime(Number(e.target.value))}
                    aria-label="144-seed witness return time"
                    className="h-1 flex-1 cursor-pointer accent-[#f2c66d]"
                  />
                  <span className="w-[54px] text-right tabular-nums text-[#70dce8]">
                    {witnessTime.toFixed(4)}
                  </span>
                </div>

                {/* Quick Jump Anchors */}
                <div className="mt-1 flex items-center justify-between gap-1 text-[0.55rem]">
                  <button
                    type="button"
                    onClick={() => setWitnessTime(0)}
                    className="rounded border border-[#1d2e47] bg-[#0a1220] px-1.5 py-0.5 text-[#8ba0b8] hover:text-[#eef4fa]"
                  >
                    Start (100% T)
                  </button>
                  <button
                    type="button"
                    onClick={() => setWitnessTime(witnessSnap.cutoff.peakT)}
                    className="rounded border border-[#1d2e47] bg-[#0a1220] px-1.5 py-0.5 text-[#8ba0b8] hover:text-[#eef4fa]"
                  >
                    Peak (5.048×)
                  </button>
                  <button
                    type="button"
                    onClick={() => setWitnessTime(witnessSnap.cutoff.returnT)}
                    className="rounded border border-[#f2c66d]/45 bg-[#1c170b] px-1.5 py-0.5 text-[#f7d88b]"
                  >
                    Return (1.0)
                  </button>
                </div>

                {/* Toroidal (Cyan) vs Poloidal (Gold) Composition Bar */}
                <div className="mt-2">
                  <div className="mb-0.5 flex justify-between text-[0.54rem]">
                    <span className="text-[#2ecad3]">
                      Toroidal {(witnessSnap.toroidalShare * 100).toFixed(2)}%
                    </span>
                    <span className="text-[#f2c66d]">
                      Poloidal {(witnessSnap.poloidalShare * 100).toFixed(2)}%
                    </span>
                  </div>
                  <div className="flex h-1.5 w-full overflow-hidden rounded-full bg-[#132033]">
                    <div
                      style={{ width: `${(witnessSnap.toroidalShare * 100).toFixed(1)}%` }}
                      className="bg-[#2ecad3]"
                    />
                    <div
                      style={{ width: `${(witnessSnap.poloidalShare * 100).toFixed(1)}%` }}
                      className="bg-[#f2c66d]"
                    />
                  </div>
                </div>

                {/* Exact Holonomy, KE, and Tangent Metrics */}
                <div className="mt-2 grid grid-cols-3 gap-1 text-center text-[0.57rem]">
                  <div className="rounded border border-[#1b2c44] bg-[#08101c] px-1 py-1">
                    <div className="text-[0.51rem] text-[#7c92ab]">Tangent Turn</div>
                    <div className="font-semibold tabular-nums text-[#f2c66d]">
                      +{witnessSnap.centerTangentDeg.toFixed(3)}°
                    </div>
                  </div>
                  <div className="rounded border border-[#1b2c44] bg-[#08101c] px-1 py-1">
                    <div className="text-[0.51rem] text-[#7c92ab]">Spin ½-Angle</div>
                    <div className="font-semibold tabular-nums text-[#5eead4]">
                      +{witnessSnap.spinHalfAngleRad.toFixed(5)}
                    </div>
                  </div>
                  <div className="rounded border border-[#1b2c44] bg-[#08101c] px-1 py-1">
                    <div className="text-[0.51rem] text-[#7c92ab]">Ball KE</div>
                    <div className="font-semibold tabular-nums text-[#cbd5e1]">
                      {(witnessSnap.kineticEnergyRatio * 100).toFixed(2)}%
                    </div>
                  </div>
                </div>
                <div className="mt-1 flex justify-between text-[0.53rem] text-[#8ba0b8]">
                  <span>r=1/4: +{witnessSnap.quarterParticleDeg.toFixed(3)}°</span>
                  <span>Len: {(witnessSnap.tangentLengthRatio * 100).toFixed(2)}%</span>
                  <span>Zero global sec.</span>
                </div>
              </div>
            ) : null}

            {/* Interactive W4 Quiet-Packing Daughter Shell Controls (Bottom-Right when Lab & W4 On & Witness Off) */}
            {labOpen && w4Visible && !witnessVisible ? (
              <div className="absolute bottom-3 right-3 z-20 w-[268px] rounded-lg border border-[#2dd4bf]/35 bg-[#060d18]/88 p-2.5 font-mono text-[0.62rem] text-[#dbeafe] shadow-lg backdrop-blur-md">
                <div className="flex items-center justify-between gap-1.5">
                  <span
                    className="uppercase tracking-[0.12em] text-[#5eead4]"
                    title={ACRONYM_TOOLTIPS.w4}
                  >
                    W4 Daughter Shell (r = R/2)
                  </span>
                  <span
                    className={`rounded px-1.5 py-0.5 text-[0.55rem] font-semibold ${
                      w4Snap.quietCrossingActive
                        ? "border border-[#2dd4bf]/60 bg-[#0b2724] text-[#99f6e4]"
                        : w4Snap.phase === "post-peak-relaxed"
                          ? "border border-[#f87171]/55 bg-[#2a1215] text-[#fca5a5]"
                          : "border border-[#38bdf8]/45 bg-[#0d1f33] text-[#bae6fd]"
                    }`}
                  >
                    {w4Snap.quietCrossingActive
                      ? "QUIET CROSSING"
                      : w4Snap.phase === "post-peak-relaxed"
                        ? "SKIN LOUD"
                        : "UNPACKED"}
                  </span>
                </div>

                {/* 4-Grid Convergence Switcher */}
                <div className="mt-1.5 grid grid-cols-4 gap-1">
                  {W4_GRIDS.map((g) => {
                    const active = g.id === w4Grid;
                    return (
                      <button
                        key={g.id}
                        type="button"
                        aria-pressed={active}
                        onClick={() => setW4Grid(g.id)}
                        className={`rounded border px-1 py-0.5 text-center text-[0.56rem] transition ${
                          active
                            ? "border-[#5eead4]/75 bg-[#0d2825] text-[#99f6e4]"
                            : "border-[#1d2e47] bg-[#0a1220] text-[#7c92ab] hover:text-[#dbeafe]"
                        }`}
                      >
                        {g.shortLabel}
                      </button>
                    );
                  })}
                </div>

                {/* Play/Pause + Time Scrubber (t = 0.000 -> 0.360) */}
                <div className="mt-2 flex items-center gap-1.5">
                  <button
                    type="button"
                    onClick={toggleW4Playing}
                    className="inline-flex shrink-0 items-center gap-1 rounded border border-[#5eead4]/45 bg-[#0f292c] px-1.5 py-0.5 text-[0.58rem] text-[#e6fafc] hover:bg-[#173b40]"
                  >
                    {w4Playing ? <Pause size={10} /> : <Play size={10} />}
                    <span>{w4Playing ? "Pause" : "Scrub"}</span>
                  </button>
                  <input
                    type="range"
                    min={0}
                    max={W4_MAX_TIME}
                    step={0.002}
                    value={w4Time}
                    onChange={(e) => setW4Time(Number(e.target.value))}
                    aria-label="W4 quiet-packing trajectory time"
                    className="h-1 flex-1 cursor-pointer accent-[#2dd4bf]"
                  />
                  <span className="w-[46px] text-right tabular-nums text-[#70dce8]">
                    t={w4Time.toFixed(3)}
                  </span>
                </div>

                {/* Quick Jump Anchors */}
                <div className="mt-1 flex items-center justify-between gap-1 text-[0.55rem]">
                  <button
                    type="button"
                    onClick={() => setW4Time(0)}
                    className="rounded border border-[#1d2e47] bg-[#0a1220] px-1.5 py-0.5 text-[#8ba0b8] hover:text-[#eef4fa]"
                  >
                    t=0 (P₀)
                  </button>
                  <button
                    type="button"
                    onClick={() => setW4Time(w4Snap.grid.firstCrossingT)}
                    className="rounded border border-[#1d2e47] bg-[#0a1220] px-1.5 py-0.5 text-[#8ba0b8] hover:text-[#eef4fa]"
                  >
                    P=1 ({w4Snap.grid.firstCrossingT.toFixed(3)})
                  </button>
                  <button
                    type="button"
                    onClick={() => setW4Time(w4Snap.grid.peakT)}
                    className="rounded border border-[#f2c66d]/45 bg-[#1c170b] px-1.5 py-0.5 text-[#f7d88b]"
                  >
                    Peak (0.144)
                  </button>
                  <button
                    type="button"
                    onClick={() => setW4Time(W4_MAX_TIME)}
                    className="rounded border border-[#1d2e47] bg-[#0a1220] px-1.5 py-0.5 text-[#8ba0b8] hover:text-[#eef4fa]"
                  >
                    0.360
                  </button>
                </div>

                {/* Live Packing, Skin & Gen-2 Telemetry */}
                <div className="mt-2 grid grid-cols-3 gap-1 text-center text-[0.58rem]">
                  <div className="rounded border border-[#1b2c44] bg-[#08101c] px-1 py-1">
                    <div className="text-[0.52rem] text-[#7c92ab]">Packing P</div>
                    <div
                      className={`font-semibold tabular-nums ${
                        w4Snap.packingP > 1 ? "text-[#f2c66d]" : "text-[#cbd5e1]"
                      }`}
                    >
                      {w4Snap.packingP.toFixed(5)}
                    </div>
                  </div>
                  <div className="rounded border border-[#1b2c44] bg-[#08101c] px-1 py-1">
                    <div className="text-[0.52rem] text-[#7c92ab]">Skin β_surf</div>
                    <div
                      className={`font-semibold tabular-nums ${
                        w4Snap.daughterBeta <= 1 ? "text-[#2dd4bf]" : "text-[#f87171]"
                      }`}
                    >
                      {w4Snap.daughterBeta.toFixed(5)}
                    </div>
                  </div>
                  <div className="rounded border border-[#1b2c44] bg-[#08101c] px-1 py-1">
                    <div className="text-[0.52rem] text-[#7c92ab]">Gen-2 P₂₁</div>
                    <div className="font-semibold tabular-nums text-[#94a3b8]">
                      {w4Snap.gen2PackingP21.toFixed(4)}
                    </div>
                  </div>
                </div>

                <div className="mt-1.5 flex items-center justify-between text-[0.55rem] text-[#8ba0b8]">
                  <span>
                    ΔE_in{" "}
                    <strong className="text-[#f2c66d]">
                      +{w4Snap.innerVarianceDeltaPct.toFixed(2)}%
                    </strong>
                  </span>
                  <span>
                    ΔE_out{" "}
                    <strong className="text-[#94a3b8]">
                      {w4Snap.outerVarianceDeltaPct.toFixed(2)}%
                    </strong>
                  </span>
                  <span>
                    {w4Snap.grid.highKEnstrophyPct !== null
                      ? `high-k ${w4Snap.grid.highKEnstrophyPct.toFixed(3)}%`
                      : "Mod. 44 · Thm 135"}
                  </span>
                </div>
              </div>
            ) : null}
          </div>

          {/* Collapsible Plain-English Primer: What Is the Metacanon Constitution? */}
          {labOpen && isConstitutionMode && showPrimer ? (
            <div className="shrink-0 border-t border-[#f2c66d]/35 bg-[#0b121e] px-4 py-3 text-[0.72rem] leading-relaxed text-[#c6d6e6]">
              <div className="mb-2 flex items-center justify-between gap-2">
                <span className="font-mono text-[0.66rem] uppercase tracking-[0.14em] text-[#f2c66d]">
                  What Is the Metacanon Constitution (3rd Ed.)?
                </span>
                <button
                  type="button"
                  onClick={() => setShowPrimer(false)}
                  className="rounded border border-[#2a3f5c] bg-[#0e1929] px-2 py-0.5 font-mono text-[0.62rem] text-[#9cb1c7] hover:text-[#eef4fa]"
                >
                  Hide
                </button>
              </div>
              <p className="mb-2 text-[#a8bdd2]">
                A living operating agreement for a self-governing community of equals (a{" "}
                <strong className="text-[#eef4fa]">Sphere</strong>) — built to escape both top-down
                bureaucratic control and leaderless consensus paralysis. It rests on five human
                agreements:
              </p>
              <div className="grid grid-cols-1 gap-1.5 sm:grid-cols-2 lg:grid-cols-5">
                {[
                  [
                    "1. Perspective Lenses",
                    "Each person stewards a clear local territory — refracting one shared Vision instead of reporting up a pyramid.",
                  ],
                  [
                    "2. Advice Process",
                    "Act freely inside your territory; consult anyone whose territory your decision materially impacts.",
                  ],
                  [
                    "3. 4-Point Support & Sweat Lodge",
                    "Three peers (Emotional Support, Accountability, Instigator) + honest, unscribed circles to clear relational grit.",
                  ],
                  [
                    "4. The Ratchet Process",
                    "In acute crisis, the team (never the founder alone) may temporarily centralize power, then dissolve and repair.",
                  ],
                  [
                    "5. Article VI · Human + AI",
                    "Intelligence is capacity, not command. AI illuminates patterns and evidence — it never rules or resolves ambiguity.",
                  ],
                ].map(([head, body]) => (
                  <div
                    key={head}
                    className="rounded-md border border-[#1d2e47] bg-[#070d16] p-2 text-[0.67rem]"
                  >
                    <div className="mb-0.5 font-mono text-[0.64rem] text-[#70dce8]">{head}</div>
                    <div className="text-[#9cb1c7]">{body}</div>
                  </div>
                ))}
              </div>
            </div>
          ) : null}

          {/* Live 60fps Interactive Sequence Timeline Dock (Lab & Tools, or when Live Doc is active) */}
          {labOpen || (isDocumentaryMode && (sequencePlaying || sequenceTimeSec > 0)) ? (
            <div className="shrink-0 border-t border-[#1b293d] bg-[#080e17]/95 px-4 py-2.5 font-mono text-[0.68rem]">
              <div className="flex flex-wrap items-center justify-between gap-2">
                <div className="flex flex-wrap items-center gap-2">
                  <button
                    type="button"
                    onClick={toggleSequence}
                    className="inline-flex items-center gap-1.5 rounded-md border border-[#70dce8]/50 bg-[#122b38] px-2.5 py-1 text-[0.66rem] text-[#e8fafc] hover:bg-[#193c4d]"
                  >
                    {sequencePlaying ? <Pause size={12} /> : <Play size={12} />}
                    <span>
                      {sequencePlaying
                        ? "Pause"
                        : isConstitutionMode
                          ? "Play 09:37"
                          : isPentarchyMode
                            ? `Play ${formatSequenceTime(PENTARCHY_SEQUENCE_DURATION_SEC)}`
                            : isGravityMode
                              ? `Play ${formatSequenceTime(GRAVITY_SEQUENCE_DURATION_SEC)}`
                              : isDocumentaryMode
                                ? `Play ${formatSequenceTime(DOCUMENTARY_SEQUENCE_DURATION_SEC)}`
                                : "Play 11:11"}
                    </span>
                  </button>

                  {/* Program Switcher */}
                  <div
                    className="inline-flex items-center rounded-md border border-[#22344d] bg-[#060b12] p-0.5"
                    role="group"
                    aria-label="Live walkthrough program"
                  >
                    <button
                      type="button"
                      aria-pressed={isConstitutionMode}
                      onClick={() => setSequenceMode("constitution")}
                      title={`Constitution × Math guided tour — ${ACRONYM_TOOLTIPS.decGate01}`}
                      style={
                        isConstitutionMode
                          ? {
                              background: "#1c170b",
                              color: "#f7d88b",
                              borderColor: "rgba(242,198,109,0.65)",
                            }
                          : {
                              background: "transparent",
                              color: "#7c92ab",
                              borderColor: "transparent",
                            }
                      }
                      className="rounded border px-2 py-0.5 text-[0.64rem] transition"
                    >
                      Constitution × Math
                    </button>
                    <button
                      type="button"
                      aria-pressed={isPentarchyMode}
                      onClick={() => setSequenceMode("pentarchy")}
                      title={`Pentarchy 6D walkthrough — ${ACRONYM_TOOLTIPS.leray}`}
                      style={
                        isPentarchyMode
                          ? {
                              background: "#161129",
                              color: "#d8b4fe",
                              borderColor: "rgba(192,132,252,0.7)",
                            }
                          : {
                              background: "transparent",
                              color: "#7c92ab",
                              borderColor: "transparent",
                            }
                      }
                      className="rounded border px-2 py-0.5 text-[0.64rem] transition"
                    >
                      Pentarchy 6D
                    </button>
                    <button
                      type="button"
                      aria-pressed={isGravityMode}
                      onClick={() => setSequenceMode("gravity")}
                      title={`Gravity of Return pilot — ${ACRONYM_TOOLTIPS.witness144}`}
                      style={
                        isGravityMode
                          ? {
                              background: "#231a08",
                              color: "#fde68a",
                              borderColor: "rgba(242,198,109,0.75)",
                            }
                          : {
                              background: "transparent",
                              color: "#7c92ab",
                              borderColor: "transparent",
                            }
                      }
                      className="rounded border px-2 py-0.5 text-[0.64rem] transition"
                    >
                      Gravity Pilot
                    </button>
                    <button
                      type="button"
                      aria-pressed={isDocumentaryMode}
                      onClick={() => setSequenceMode("documentary")}
                      title="5-act interactive live documentary on the 3D Hopf Compass"
                      style={
                        isDocumentaryMode
                          ? {
                              background: "#082226",
                              color: "#99f6e4",
                              borderColor: "rgba(45,212,191,0.78)",
                            }
                          : {
                              background: "transparent",
                              color: "#7c92ab",
                              borderColor: "transparent",
                            }
                      }
                      className="rounded border px-2 py-0.5 text-[0.64rem] transition"
                    >
                      Live Doc · 5 Acts
                    </button>
                    <button
                      type="button"
                      aria-pressed={
                        !isConstitutionMode &&
                        !isPentarchyMode &&
                        !isGravityMode &&
                        !isDocumentaryMode
                      }
                      onClick={() => setSequenceMode("dragon")}
                      title={`11:11 Hopf Dragon choreography — ${ACRONYM_TOOLTIPS.hopf}`}
                      style={
                        !isConstitutionMode &&
                        !isPentarchyMode &&
                        !isGravityMode &&
                        !isDocumentaryMode
                          ? {
                              background: "#0d2624",
                              color: "#99f6e4",
                              borderColor: "rgba(94,234,212,0.65)",
                            }
                          : {
                              background: "transparent",
                              color: "#7c92ab",
                              borderColor: "transparent",
                            }
                      }
                      className="rounded border px-2 py-0.5 text-[0.64rem] transition"
                    >
                      11:11 Dragon
                    </button>
                  </div>

                  {labOpen && isConstitutionMode ? (
                    <button
                      type="button"
                      aria-pressed={showPrimer}
                      onClick={() => setShowPrimer((v) => !v)}
                      style={
                        showPrimer
                          ? {
                              borderColor: "rgba(242,198,109,0.7)",
                              background: "#1c170b",
                              color: "#f7d88b",
                            }
                          : {
                              borderColor: "#263a54",
                              background: "#0c1421",
                              color: "#a7bcd1",
                            }
                      }
                      className="rounded border px-2 py-0.5 text-[0.64rem] transition"
                    >
                      {showPrimer ? "Hide Primer" : "What is the Constitution?"}
                    </button>
                  ) : null}

                  <span className="text-[#eef4fa]">{activeTitle}</span>
                  <span className="hidden text-[#7c92ab] xl:inline">— {activeSubtitle}</span>
                </div>
                <span className="tabular-nums text-[#70dce8]">
                  {formatSequenceTime(sequenceTimeSec)} / {formatSequenceTime(activeDurationSec)}
                </span>
              </div>

              <div className="mt-2 flex items-center gap-2">
                <input
                  type="range"
                  min={0}
                  max={activeDurationSec}
                  step={0.5}
                  value={Math.min(sequenceTimeSec, activeDurationSec)}
                  onChange={(e) => seekSequence(Number(e.target.value))}
                  aria-label="Live interactive sequence timeline"
                  className="h-1.5 flex-1 cursor-pointer accent-[#f2c66d]"
                />
              </div>

              <div className="mt-1.5 flex items-center justify-between gap-1 overflow-x-auto [scrollbar-width:none] [&::-webkit-scrollbar]:hidden">
                {(isConstitutionMode
                  ? CONSTITUTION_CHAPTERS
                  : isPentarchyMode
                    ? PENTARCHY_BEATS
                    : isGravityMode
                      ? GRAVITY_SCENES
                      : isDocumentaryMode
                        ? DOCUMENTARY_ACTS
                        : DRAGON_MOVEMENTS
                ).map((item) => {
                  const active = item.index === activeChapterIdx;
                  const pillLabel =
                    "num" in item ? item.num : String(item.index + 1).padStart(2, "0");
                  return (
                    <button
                      key={`${sequenceMode}-${item.index}`}
                      type="button"
                      onClick={() => seekSequence(item.startSec + 0.5)}
                      title={`${item.title} (${formatSequenceTime(item.startSec)}–${formatSequenceTime(item.endSec)}) — ${item.subtitle}`}
                      className={
                        active
                          ? "shrink-0 rounded border border-[#f2c66d]/70 bg-[#251d0d] px-1.5 py-0.5 text-[0.6rem] text-[#f7d88b]"
                          : "shrink-0 rounded border border-[#1b293d] bg-[#0c131f] px-1.5 py-0.5 text-[0.6rem] text-[#6e859e] hover:border-[#344b6d] hover:text-[#c7d7e8]"
                      }
                    >
                      {pillLabel}
                    </button>
                  );
                })}
              </div>
            </div>
          ) : null}
        </main>

        {/* Right Telemetry & Invariants Rail (Lab & Tools only) */}
        {labOpen ? (
          <aside
            key="right-rail"
            className="flex flex-col gap-4 border-t border-[#1b293d] bg-[#0a1019] p-4 lg:overflow-y-auto lg:border-l lg:border-t-0"
          >
            {(() => {
              const focusEntry = getUnifiedVertex(snap.nearestVertex.index);
              const shadowEntry = getUnifiedVertex(snap.antipodalVertex.index);
              const singleLens: SingleLensId = activeLens === "unified" ? "math" : activeLens;
              const focusAnn = focusEntry.lenses[singleLens];
              const shadowAnn = shadowEntry.lenses[singleLens];
              return (
                <div className="flex flex-col gap-1.5 border-b border-[#1b293d] pb-3.5">
                  <div className="flex items-center justify-between font-mono text-[0.65rem] uppercase tracking-[0.14em] text-[#70dce8]">
                    <span>
                      Focus · v{snap.nearestVertex.index} · {focusEntry.pairId}
                    </span>
                    <span className="normal-case tracking-normal text-[#8ba0b8]">
                      {focusEntry.plane}
                    </span>
                  </div>
                  <p className="text-base font-medium text-[#eef4fa]">
                    {activeLens === "unified" ? snap.nearestVertex.label : focusAnn.title}
                  </p>

                  {activeLens === "unified" ? (
                    <div className="mt-1 flex flex-col gap-1.5">
                      {(["math", "constitution", "psyche", "gita-sutras"] as const).map((lensKey) => {
                        const ann = focusEntry.lenses[lensKey];
                        const shAnn = shadowEntry.lenses[lensKey];
                        const tier = EPISTEMIC_TIER_META[ann.tier];
                        const lensLabel =
                          lensKey === "math"
                            ? "Math"
                            : lensKey === "constitution"
                              ? "Const. V3"
                              : lensKey === "psyche"
                                ? "Psyche"
                                : "Gita";
                        return (
                          <div
                            key={lensKey}
                            className="rounded-md border border-[#1a283d] bg-[#080f1a] px-2.5 py-1.5 text-[0.67rem]"
                          >
                            <div className="flex items-center justify-between gap-1 font-mono text-[0.6rem]">
                              <span className="uppercase tracking-[0.1em] text-[#8ba0b8]">
                                {lensLabel}
                              </span>
                              <span
                                className="rounded px-1 text-[0.56rem]"
                                style={{
                                  color: tier.color,
                                  border: `1px solid ${tier.color}55`,
                                }}
                              >
                                {tier.short}
                              </span>
                            </div>
                            <div className="mt-0.5 font-medium text-[#e6edf5]">{ann.title}</div>
                            <div className="mt-0.5 flex items-center justify-between gap-1 text-[0.62rem] text-[#9eb2c7]">
                              <span className="truncate">↔ {shAnn.shortLabel}</span>
                              <span className="shrink-0 font-mono text-[0.58rem] text-[#6d849e]">
                                {ann.sourceRef}
                              </span>
                            </div>
                          </div>
                        );
                      })}
                    </div>
                  ) : (
                    <div className="mt-0.5 flex flex-col gap-1.5 text-[0.7rem]">
                      <div className="flex items-center justify-between gap-2 font-mono text-[0.6rem]">
                        <span className="text-[#7c92ab]">{focusAnn.sourceRef}</span>
                        <span
                          className="rounded px-1.5 py-0.5 text-[0.58rem]"
                          style={{
                            color: EPISTEMIC_TIER_META[focusAnn.tier].color,
                            border: `1px solid ${EPISTEMIC_TIER_META[focusAnn.tier].color}55`,
                          }}
                        >
                          {EPISTEMIC_TIER_META[focusAnn.tier].short}
                        </span>
                      </div>
                      <p className="leading-snug text-[#b5c7d9]">{focusAnn.summary}</p>
                      <p className="text-[0.64rem] text-[#7c92ab]">{focusAnn.boundaryNote}</p>
                    </div>
                  )}

                  <div className="mt-1 flex items-center justify-between rounded-md border border-[#a984e8]/30 bg-[#151024] px-2.5 py-1.5 text-xs">
                    <span className="text-[#b89de8]">Shadow pole (−n)</span>
                    <span className="font-mono text-[#e2d4ff]">
                      {shadowAnn.shortLabel} · v{snap.antipodalVertex.index}
                    </span>
                  </div>
                </div>
              );
            })()}

            {/* Topological Chordability */}
            <div className="flex flex-col gap-2">
              <div className="flex items-center justify-between text-xs">
                <span className="font-medium text-[#d8e4f0]">Topological chordability</span>
                <span className="font-mono text-[#5fd3a4]">
                  {(snap.chordabilityRatio * 100).toFixed(0)}%
                </span>
              </div>
              <div className="grid grid-cols-2 gap-2 font-mono text-xs">
                <div className="rounded-lg border border-[#1f2e45] bg-[#0e1623] p-2.5">
                  <div className="text-[0.65rem] text-[#7c92ab]">Active vertices</div>
                  <div className="mt-0.5 text-sm text-[#eef4fa]">
                    {snap.activeVertexIndices.length} / 12
                  </div>
                </div>
                <div className="rounded-lg border border-[#1f2e45] bg-[#0e1623] p-2.5">
                  <div className="text-[0.65rem] text-[#7c92ab]">Icosahedral chords</div>
                  <div className="mt-0.5 text-sm text-[#5fd3a4]">
                    {snap.activeEdges.length} / 30
                  </div>
                </div>
                <div className="rounded-lg border border-[#1f2e45] bg-[#0e1623] p-2.5">
                  <div className="text-[0.65rem] text-[#7c92ab]">2-simplex faces</div>
                  <div className="mt-0.5 text-sm text-[#5fd3a4]">
                    {snap.activeFaces.length} / 20
                  </div>
                </div>
                <div className="rounded-lg border border-[#1f2e45] bg-[#0e1623] p-2.5">
                  <div className="text-[0.65rem] text-[#7c92ab]">Components β₀</div>
                  <div className="mt-0.5 text-sm text-[#eef4fa]">{snap.componentsBeta0}</div>
                </div>
              </div>
            </div>

            {/* CDISS Opponent Processing & No-Global-Section Obstruction */}
            <div className="flex flex-col gap-2.5 border-t border-[#1b293d] pt-3.5 font-mono text-[0.7rem]">
              <span
                className="font-sans text-xs font-medium text-[#d8e4f0]"
                title={ACRONYM_TOOLTIPS.cdiss}
              >
                CDISS &amp; Hopf invariants
              </span>
              {[
                {
                  label: `CDISS TV ${snap.cdissTV.toFixed(2)} · √JS₂`,
                  val: snap.cdissSqrtJS2.toFixed(3),
                  pct: Math.min(100, snap.cdissSqrtJS2 * 100),
                  color: "bg-[#70dce8]",
                  tooltip: ACRONYM_TOOLTIPS.cdiss,
                },
                {
                  label: `Breadth H/log₂12 (β ${gripBeta.toFixed(1)})`,
                  val: `${(snap.normalizedEntropy * 100).toFixed(0)}%`,
                  pct: Math.min(100, snap.normalizedEntropy * 100),
                  color: "bg-[#5ba8e8]",
                  tooltip: "Normalized attention breadth across the 12 vertices at current grip β.",
                },
                {
                  label: "Chart seam e^iφ (no global sec)",
                  val: `${snap.seamPhaseDeg.toFixed(0)}°`,
                  pct: Math.min(100, (snap.seamPhaseDeg / 360) * 100),
                  color: "bg-[#ff8578]",
                  tooltip: ACRONYM_TOOLTIPS.leray,
                },
                {
                  label: "Hopf holonomy Ω(θ)",
                  val: `${snap.holonomyDeg.toFixed(1)}°`,
                  pct: Math.min(100, (snap.holonomyDeg / 360) * 100),
                  color: "bg-[#f2c66d]",
                  tooltip: ACRONYM_TOOLTIPS.hopf,
                },
              ].map((row) => (
                <div key={row.label} className="flex flex-col gap-1" title={row.tooltip}>
                  <div className="flex items-center justify-between">
                    <span className="text-[#8ba0b8]">{row.label}</span>
                    <span className="tabular-nums text-[#eef4fa]">{row.val}</span>
                  </div>
                  <div className="h-1.5 w-full overflow-hidden rounded-full bg-[#162233]">
                    <div
                      className={`h-full rounded-full transition-all duration-200 ${row.color}`}
                      style={{ width: `${row.pct.toFixed(1)}%` }}
                    />
                  </div>
                </div>
              ))}

              {pathIndices.length >= 3 ? (
                <div className="mt-1 flex items-center justify-between rounded-md border border-[#f2c66d]/30 bg-[#1a160c] px-2.5 py-1.5 text-[#f7d88b]">
                  <span>Path ({pathIndices.length}v) Ω/2</span>
                  <span className="tabular-nums">{snap.pathHolonomyDeg.toFixed(1)}°</span>
                </div>
              ) : null}
            </div>

            {/* 4-Section Tetrahedral Meet-Lattice (L, ∧) & Čech Descent (Leray cover) */}
            <div title={ACRONYM_TOOLTIPS.leray}>
              <MeetLatticePanel />
            </div>

            {/* Constitutional Boundary (DEC-GATE-01) */}
            <div
              className="mt-auto rounded-lg border border-[#22324a] bg-[#0d1522] p-3 text-[0.72rem] leading-relaxed text-[#9cb1c7]"
              title={ACRONYM_TOOLTIPS.decGate01}
            >
              <p className="mb-1 font-mono text-[0.64rem] uppercase tracking-[0.14em] text-[#f2c66d]">
                Constitutional boundary · DEC-GATE-01
              </p>
              <p>{snap.constitutionalEvidence.label}. Geometry is evidence, not permission.</p>
            </div>
          </aside>
        ) : null}
      </div>
    </div>
  );
}
