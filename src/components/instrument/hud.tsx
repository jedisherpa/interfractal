import { useMemo } from "react";
import { Button } from "@/components/ui/button";
import { FormationPanel } from "@/components/instrument/formation-panel.tsx";
import { InstrumentInspect } from "@/components/instrument/inspect.tsx";
import {
  endingCaption,
  ROOM_CAPTION,
  WELLNESS,
  WELLNESS_IDS,
  WORLD_ORDER,
  WORLDS,
  type WorldId,
} from "@/lib/instrument/cosmology.ts";
import { SKILL_VERTICES } from "@/lib/instrument/cdiss-hopf-model.ts";
import { formCaption } from "@/lib/instrument/formation.ts";
import { isFunnelChamberCell, type FunnelSearch } from "@/lib/instrument/funnel.ts";
import { evaluateActiveCdissHopf, useMathDrive } from "@/lib/instrument/math-drive.ts";
import { remainderOpen } from "@/lib/instrument/remainder.ts";
import {
  TABLE_LEVELS,
  confirmedCount,
  findContradictions,
  revealCaption,
  yesCount,
} from "@/lib/instrument/table.ts";
import { orbit } from "@/lib/instrument/orbit.ts";
import {
  currentCarry,
  currentEnding,
  currentFrame,
  selfHeld,
  useInstrument,
} from "@/lib/instrument/store.ts";

const RAD_TO_DEG = 180 / Math.PI;
const DEG_TO_RAD = Math.PI / 180;

const chip =
  "h-11 shrink-0 rounded-full border border-paper/20 bg-void/40 px-3 font-display text-xs uppercase tracking-wider text-paper";

export function InstrumentHud({ search = {} }: { search?: FunnelSearch }) {
  const chamber = isFunnelChamberCell(search);
  const phase = useInstrument((s) => s.phase);
  const beat = useInstrument((s) => s.beat);
  const world = useInstrument((s) => s.world);
  const wellOpen = useInstrument((s) => s.wellOpen);
  const cyclePlaying = useInstrument((s) => s.cyclePlaying);
  const aligned = useInstrument((s) => s.aligned);
  const log = useInstrument((s) => s.log);
  const tick = useInstrument((s) => s.tick);
  const setWorld = useInstrument((s) => s.setWorld);
  const openWell = useInstrument((s) => s.openWell);
  const playCycle = useInstrument((s) => s.playCycle);
  const pauseCycle = useInstrument((s) => s.pauseCycle);
  const stepCycle = useInstrument((s) => s.stepCycle);
  const reduced = useInstrument((s) => s.reducedMotion);
  const setReducedMotion = useInstrument((s) => s.setReducedMotion);
  const skipIntro = useInstrument((s) => s.skipIntro);
  const formStage = useInstrument((s) => s.formStage);
  const formN = useInstrument((s) => s.formN);
  const formGoal = useInstrument((s) => s.formGoal);
  const seats = useInstrument((s) => s.seats);
  const ringing = useInstrument((s) => s.ringing);
  const weatherMoving = useInstrument((s) => s.weatherMoving);
  const committed = useInstrument((s) => s.committed);
  const goldAttested = useInstrument((s) => s.goldAttested);
  const mathEnabled = useMathDrive((s) => s.enabled);
  const theta = useMathDrive((s) => s.theta);
  const phi = useMathDrive((s) => s.phi);
  const gamma = useMathDrive((s) => s.gamma);
  const chordThreshold = useMathDrive((s) => s.chordThreshold);
  const gripBeta = useMathDrive((s) => s.gripBeta);
  const pathIndices = useMathDrive((s) => s.pathIndices);
  const holonomyLoopActive = useMathDrive((s) => s.holonomyLoopActive);
  const toggleMath = useMathDrive((s) => s.toggle);
  const setTheta = useMathDrive((s) => s.setTheta);
  const setPhi = useMathDrive((s) => s.setPhi);
  const setGamma = useMathDrive((s) => s.setGamma);
  const setChordThreshold = useMathDrive((s) => s.setChordThreshold);
  const setGripBeta = useMathDrive((s) => s.setGripBeta);
  const focusSkillVertex = useMathDrive((s) => s.focusSkillVertex);
  const clearPath = useMathDrive((s) => s.clearPath);
  const startHolonomyLoop = useMathDrive((s) => s.startHolonomyLoop);
  const stopHolonomyLoop = useMathDrive((s) => s.stopHolonomyLoop);
  void tick;

  const cdissSnap = useMemo(
    () => evaluateActiveCdissHopf(theta, phi, gamma, chordThreshold, gripBeta, pathIndices),
    [theta, phi, gamma, chordThreshold, gripBeta, pathIndices],
  );
  const activeSkillSet = useMemo(
    () => new Set(cdissSnap.activeVertexIndices),
    [cdissSnap.activeVertexIndices],
  );
  const shadowSkillSet = useMemo(
    () => new Set(cdissSnap.shadowVertexIndices),
    [cdissSnap.shadowVertexIndices],
  );

  const ending = currentEnding();
  const carry = currentCarry();
  const frame = currentFrame();
  const held = selfHeld();
  const marks = findContradictions(seats);
  const reveal = revealCaption({
    ringing,
    weather: weatherMoving,
    contradiction: marks[0] ?? null,
    confirmedCount: confirmedCount(seats),
    commute: marks.length === 0,
    committed,
    goldAttested,
  });
  const remainderInput = {
    phase,
    formStage,
    wellOpen,
    cyclePlaying,
    reducedMotion: reduced,
  };
  const lampOpen = remainderOpen(remainderInput);
  const showYourTurn =
    lampOpen && (formStage === "hold" || phase === "intro" || phase === "room");

  if (phase === "intro") {
    return (
      <div className="absolute inset-x-0 bottom-6 z-10 flex flex-col items-center gap-3 px-4">
        <p className="pointer-events-none rounded-full border border-paper/20 bg-void/75 px-4 py-2 font-display text-sm tracking-[0.18em] text-paper uppercase">
          {ROOM_CAPTION[beat]}
        </p>
        <div className="flex items-center gap-1.5">
          <span
            data-testid="remainder-lamp"
            data-open={lampOpen ? "true" : "false"}
            className={`${chip} pointer-events-none ${lampOpen ? "border-paper/45" : "opacity-40"}`}
          >
            {showYourTurn ? "Your turn" : ""}
          </span>
          <button
            type="button"
            data-testid="skip-intro"
            className="pointer-events-auto h-11 rounded-full border border-paper/35 bg-void/70 px-4 text-xs font-medium text-paper"
            onClick={skipIntro}
          >
            Skip intro
          </button>
        </div>
      </div>
    );
  }

  return (
    <>
      <header className="pointer-events-auto absolute inset-x-0 top-0 z-20 border-b border-paper/15 bg-void/80 pt-[env(safe-area-inset-top)] text-paper">
        <div
          className={
            chamber
              ? "flex min-h-12 flex-wrap items-center gap-1.5 px-3 py-1.5"
              : "flex h-12 min-h-11 items-center gap-1.5 overflow-x-auto px-3 [scrollbar-width:none] [&::-webkit-scrollbar]:hidden"
          }
        >
          <label className="shrink-0">
            <span className="sr-only">World</span>
            <select
              value={world}
              aria-label="World"
              title={`${WORLDS[world].altitude}. ${WORLDS[world].caption}`}
              onChange={(e) => setWorld(e.target.value as typeof world)}
              className={chip}
            >
              {WORLD_ORDER.map((id) => (
                <option key={id} value={id}>
                  {id === "C9" ? "Cloud Nine" : WORLDS[id].label}
                </option>
              ))}
            </select>
          </label>
          <span
            data-testid="remainder-lamp"
            data-open={lampOpen ? "true" : "false"}
            className={`${chip} ${lampOpen ? "border-paper/45" : "opacity-40"}`}
          >
            {showYourTurn ? "Your turn" : ""}
          </span>
          <p className="hidden shrink-0 font-mono text-[0.6rem] tracking-wide text-paper/40 lg:block">
            loops = weather · dots = people · geometry ≠ permission
          </p>
          <p className="hidden shrink-0 font-mono text-[0.65rem] uppercase tracking-wider text-paper/55 xl:block">
            {endingCaption(ending, world)}
            {held ? " · Self revealed" : ""}
          </p>

          {!wellOpen ? <FormationPanel search={search} /> : <div className="min-w-0 flex-1" />}

          <details className="relative shrink-0 sm:hidden">
            <summary className={`${chip} cursor-pointer list-none [&::-webkit-details-marker]:hidden`}>
              More
            </summary>
            <div className="absolute right-0 top-[calc(100%+6px)] z-30 flex w-52 flex-col gap-1 rounded-xl border border-paper/15 bg-void/95 p-2">
              <MoreActions
                log={log}
                cyclePlaying={cyclePlaying}
                reduced={reduced}
                world={world}
                wellOpen={wellOpen}
                mathEnabled={mathEnabled}
                playCycle={playCycle}
                pauseCycle={pauseCycle}
                openWell={openWell}
                setReducedMotion={setReducedMotion}
                toggleMath={toggleMath}
              />
            </div>
          </details>

          <div className="hidden items-center gap-1.5 sm:flex">
            <Button
              className={
                mathEnabled
                  ? "shrink-0 border-emerald-400/50 bg-emerald-500/20 px-2.5 text-emerald-100"
                  : "shrink-0 border-paper/20 bg-void/40 px-2.5 text-paper/75"
              }
              title="Drive the Hopf Funnel directly with verified Local Chart + Module 37 Kelvin math"
              onClick={toggleMath}
            >
              {mathEnabled ? "Math · On" : "Math"}
            </Button>
            <details className="relative shrink-0">
              <summary className={`${chip} cursor-pointer list-none [&::-webkit-details-marker]:hidden`}>
                Log
              </summary>
              <div className="absolute right-0 top-[calc(100%+6px)] z-30 w-[min(20rem,calc(100vw-1.5rem))] rounded-xl border border-paper/15 bg-void/95 p-3 font-mono text-[0.65rem] leading-relaxed text-paper/75">
                {log.slice(-5).map((line, i) => (
                  <p key={i}>{line}</p>
                ))}
              </div>
            </details>
            <Button
              className="shrink-0 bg-void/40 text-paper border-paper/20"
              title="Tour of weather. Not a Yes."
              onClick={() => (cyclePlaying ? pauseCycle() : playCycle())}
            >
              {cyclePlaying ? "Pause" : "Cycle"}
            </Button>
            <Button
              className="hidden shrink-0 bg-void/40 text-paper border-paper/20 md:inline-flex"
              onClick={() => stepCycle(-1)}
            >
              Up
            </Button>
            <Button
              className="hidden shrink-0 bg-void/40 text-paper border-paper/20 md:inline-flex"
              onClick={() => stepCycle(1)}
            >
              Down
            </Button>
            {world !== "C9" && !wellOpen ? (
              <Button variant="primary" className="shrink-0 bg-paper text-void" onClick={openWell}>
                Well
              </Button>
            ) : null}
            <Button
              className="shrink-0 bg-void/40 text-paper border-paper/20"
              onClick={() => setReducedMotion(!reduced)}
            >
              {reduced ? "Motion" : "Still"}
            </Button>
          </div>
        </div>

        {formStage !== "idle" ? (
          <p className="truncate px-3 py-1 font-mono text-[0.65rem] tracking-wide text-paper/55">
            {formStage === "miss" ? formCaption(formStage, formN, formGoal) : (reveal ?? formCaption(formStage, formN, formGoal))}
          </p>
        ) : null}

        {formStage !== "idle" && !wellOpen && !chamber ? (
          <div className="flex items-center gap-3 overflow-x-auto border-t border-paper/10 px-3 py-1 font-mono text-[0.6rem] uppercase tracking-wider text-paper/55 [scrollbar-width:none] [&::-webkit-scrollbar]:hidden">
            {seats.map((seat) => (
              <span key={seat.name} className={seat.yesOnGoal ? "text-paper/80" : "text-paper/35"}>
                {seat.name}{" "}
                {TABLE_LEVELS.map((level) => {
                  const fight = marks.some(
                    (m) => m.seatA === seat.name && (m.levelA === level || m.levelB === level),
                  );
                  const lean = seat.levels[level].corners.some((c) => Math.abs(c.lean) > 0.25);
                  const mark = fight ? "/" : lean ? "*" : "-";
                  return (
                    <span key={level} title={`${seat.name} ${level}`}>
                      {level[0]}
                      {mark}{" "}
                    </span>
                  );
                })}
              </span>
            ))}
            <span className="text-paper/70">
              group{" "}
              {TABLE_LEVELS.map((level) => {
                const fight = marks.some((m) => m.levelA === level || m.levelB === level);
                const lean = seats.some((seat) => seat.levels[level].corners.some((c) => Math.abs(c.lean) > 0.25));
                return (
                  <span key={`g-${level}`} title={`group ${level} — never an average`}>
                    {level[0]}
                    {fight ? "/" : lean ? "*" : "-"}{" "}
                  </span>
                );
              })}
            </span>
            <span className="text-paper/40">
              {yesCount(seats)} Yes · {confirmedCount(seats)} records
            </span>
          </div>
        ) : null}

        {world === "W1" && !wellOpen ? (
          <div className="flex items-center gap-1.5 overflow-x-auto border-t border-paper/10 px-3 py-1 [scrollbar-width:none] [&::-webkit-scrollbar]:hidden">
            {WELLNESS_IDS.map((id) => (
              <button
                key={id}
                type="button"
                onClick={() => useInstrument.getState().toggleWellness(id)}
                className={
                  aligned[id]
                    ? "h-11 shrink-0 rounded-full border border-paper/50 bg-paper/15 px-3 text-[0.65rem] uppercase tracking-wider text-paper"
                    : "h-11 shrink-0 rounded-full border border-paper/20 bg-transparent px-3 text-[0.65rem] uppercase tracking-wider text-paper/70"
                }
              >
                {WELLNESS[id].name}
              </button>
            ))}
          </div>
        ) : null}

        {carry.length ? (
          <p className="truncate px-3 py-1 font-mono text-[0.65rem] text-paper/60">
            {carry[0]?.direction === "down" ? "Down" : "Up"} · {carry[0]?.label}
          </p>
        ) : null}
      </header>

      {mathEnabled && !wellOpen && !chamber ? (
        <div
          data-testid="math-drive-bar"
          className="pointer-events-auto absolute inset-x-3 bottom-3 z-20 mx-auto flex max-w-6xl flex-col gap-2 rounded-2xl border border-cyan-400/20 bg-[#050a14]/90 px-3.5 py-2.5 font-mono text-[0.64rem] text-paper/90 shadow-lg backdrop-blur-md"
        >
          {/* Row 1: Exact Hopf (θ, φ, γ), Chordability τ, Relevance Realization Grip β, and Holonomy Loop */}
          <div className="flex flex-wrap items-center justify-between gap-x-3 gap-y-1.5">
            <div className="flex flex-wrap items-center gap-x-3 gap-y-1.5">
              <label
                className="flex items-center gap-1.5 text-paper/80"
                title="Polar latitude θ on S² — sets exact Hopf holonomy Ω(θ) = π(1 − cos θ)"
              >
                <span className="uppercase tracking-wider text-cyan-300">θ Lat</span>
                <input
                  type="range"
                  min={12}
                  max={168}
                  step={1}
                  value={Math.round(theta * RAD_TO_DEG)}
                  onChange={(e) => setTheta(Number(e.target.value) * DEG_TO_RAD)}
                  aria-label="Polar latitude theta in degrees"
                  className="h-1 w-16 cursor-pointer accent-cyan-400"
                />
                <span className="w-8 tabular-nums text-paper">{Math.round(theta * RAD_TO_DEG)}°</span>
              </label>

              <label
                className="flex items-center gap-1.5 text-paper/80"
                title="Azimuth φ on S² — steers across the 12 vertices and winds the north/south chart seam e^{iφ}"
              >
                <span className="uppercase tracking-wider text-cyan-300">φ Az</span>
                <input
                  type="range"
                  min={0}
                  max={360}
                  step={1}
                  value={Math.round(phi * RAD_TO_DEG)}
                  onChange={(e) => setPhi(Number(e.target.value) * DEG_TO_RAD)}
                  aria-label="Azimuth phi in degrees"
                  className="h-1 w-16 cursor-pointer accent-cyan-400"
                />
                <span className="w-8 tabular-nums text-paper">{Math.round(phi * RAD_TO_DEG)}°</span>
              </label>

              <label
                className="flex items-center gap-1.5 text-paper/80"
                title="U(1) Hopf fiber gauge γ — slides the gold bead along S¹ while base point n ∈ S² stays fixed"
              >
                <span className="uppercase tracking-wider text-amber-300">γ Fiber</span>
                <input
                  type="range"
                  min={0}
                  max={360}
                  step={1}
                  value={Math.round(gamma * RAD_TO_DEG)}
                  onChange={(e) => setGamma(Number(e.target.value) * DEG_TO_RAD)}
                  aria-label="Hopf fiber gauge gamma in degrees"
                  className="h-1 w-16 cursor-pointer accent-amber-400"
                />
                <span className="w-8 tabular-nums text-paper">{Math.round(gamma * RAD_TO_DEG)}°</span>
              </label>

              <label
                className="flex items-center gap-1.5 text-paper/80"
                title="Relevance Realization optimal grip β: lower = breadth/resilience, higher = sharp focus"
              >
                <span className="uppercase tracking-wider text-sky-300">Grip β</span>
                <input
                  type="range"
                  min={0.4}
                  max={6.0}
                  step={0.1}
                  value={gripBeta}
                  onChange={(e) => setGripBeta(Number(e.target.value))}
                  aria-label="Optimal grip concentration beta"
                  className="h-1 w-16 cursor-pointer accent-sky-400"
                />
                <span className="w-7 tabular-nums text-paper">{gripBeta.toFixed(1)}</span>
              </label>

              <label
                className="flex items-center gap-1.5 text-paper/80"
                title="Cosine threshold τ for activating conscious chords (+τ) and antipodal shadow chords (−τ)"
              >
                <span className="uppercase tracking-wider text-emerald-300">Chord τ</span>
                <input
                  type="range"
                  min={0.15}
                  max={0.65}
                  step={0.01}
                  value={chordThreshold}
                  onChange={(e) => setChordThreshold(Number(e.target.value))}
                  aria-label="Topological chord activation threshold"
                  className="h-1 w-14 cursor-pointer accent-emerald-400"
                />
                <span className="w-8 tabular-nums text-paper">{chordThreshold.toFixed(2)}</span>
              </label>
            </div>

            <div className="flex items-center gap-1.5">
              {pathIndices.length >= 2 ? (
                <button
                  type="button"
                  onClick={clearPath}
                  className="rounded-full border border-paper/15 bg-void/50 px-2 py-0.5 text-[0.58rem] uppercase tracking-wider text-paper/65 hover:border-paper/35 hover:text-paper"
                  title="Clear participatory geodesic path on S²"
                >
                  Clear Path
                </button>
              ) : null}
              <button
                type="button"
                onClick={() => (holonomyLoopActive ? stopHolonomyLoop() : startHolonomyLoop())}
                className={
                  holonomyLoopActive
                    ? "rounded-full border border-amber-300/70 bg-amber-400/20 px-2.5 py-0.5 text-[0.6rem] uppercase tracking-wider text-amber-100"
                    : "rounded-full border border-paper/20 bg-void/60 px-2.5 py-0.5 text-[0.6rem] uppercase tracking-wider text-paper/85 hover:border-amber-300/50"
                }
                title="Run one exact parallel-transport latitude loop and stop at Hopf holonomy Ω(θ) = π(1 − cos θ)"
              >
                {holonomyLoopActive ? "Stop Loop" : `Holonomy Loop · Ω ${cdissSnap.holonomyDeg.toFixed(0)}°`}
              </button>
            </div>
          </div>

          {/* Row 2: 12 Icosahedral Skill Vertices (cyan = focus, emerald = chorded, violet = eclipsed shadow) */}
          <div className="flex items-center gap-1 overflow-x-auto border-t border-paper/10 pt-1.5 [scrollbar-width:none] [&::-webkit-scrollbar]:hidden">
            <span className="mr-1 shrink-0 text-[0.58rem] uppercase tracking-wider text-paper/45">
              12 Vertices
            </span>
            {SKILL_VERTICES.map((v) => {
              const isNearest = v.index === cdissSnap.nearestVertex.index;
              const isAntipode = v.index === cdissSnap.antipodalVertex.index;
              const isActive = activeSkillSet.has(v.index);
              const isShadow = shadowSkillSet.has(v.index);
              return (
                <button
                  key={v.id}
                  type="button"
                  onClick={() => focusSkillVertex(v.index)}
                  title={`${v.label} (v${v.index}) — ${v.domain}${isAntipode ? " · antipodal shadow pole" : ""}`}
                  className={
                    isNearest
                      ? "shrink-0 rounded-full border border-cyan-300/75 bg-cyan-400/20 px-2 py-0.5 text-[0.58rem] tracking-wide text-cyan-100"
                      : isActive
                        ? "shrink-0 rounded-full border border-emerald-400/45 bg-emerald-500/15 px-2 py-0.5 text-[0.58rem] tracking-wide text-emerald-100/90"
                        : isAntipode
                          ? "shrink-0 rounded-full border border-violet-400/60 bg-violet-500/15 px-2 py-0.5 text-[0.58rem] tracking-wide text-violet-200"
                          : isShadow
                            ? "shrink-0 rounded-full border border-violet-400/25 bg-violet-950/30 px-2 py-0.5 text-[0.58rem] tracking-wide text-violet-300/70"
                            : "shrink-0 rounded-full border border-paper/15 bg-void/40 px-2 py-0.5 text-[0.58rem] tracking-wide text-paper/55 hover:border-paper/35 hover:text-paper/85"
                  }
                >
                  {v.label}
                </button>
              );
            })}
          </div>
        </div>
      ) : null}

      {mathEnabled && !wellOpen && !chamber ? (
        <aside
          aria-label="CDISS and Hopf state vector telemetry"
          className="pointer-events-none absolute right-3 top-20 z-10 hidden w-64 flex-col gap-2.5 rounded-xl border border-cyan-400/20 bg-[#050a14]/88 p-3 font-mono text-[0.62rem] text-paper/85 backdrop-blur-md lg:flex"
        >
          {/* Focus Pole vs. Antipodal Shadow Pole (Jung) */}
          <div className="flex flex-col gap-1 border-b border-cyan-400/15 pb-2">
            <div className="flex items-baseline justify-between">
              <span className="text-[0.55rem] uppercase tracking-[0.16em] text-cyan-300/90">
                Focus · v{cdissSnap.nearestVertex.index}
              </span>
              <span className="text-[0.56rem] text-paper/55">{cdissSnap.nearestVertex.domain}</span>
            </div>
            <p className="text-xs font-medium text-paper">{cdissSnap.nearestVertex.label}</p>
            <div className="flex items-baseline justify-between text-[0.58rem] text-violet-300/90">
              <span>Shadow pole (−n)</span>
              <span>
                {cdissSnap.antipodalVertex.label} · v{cdissSnap.antipodalVertex.index}
              </span>
            </div>
          </div>

          {/* Topological Chordability */}
          <div className="flex flex-col gap-1">
            <div className="flex items-center justify-between text-[0.57rem] uppercase tracking-wider text-emerald-300/90">
              <span>Topological Chordability</span>
              <span className="tabular-nums text-paper/85">
                {(cdissSnap.chordabilityRatio * 100).toFixed(0)}%
              </span>
            </div>
            <div className="grid grid-cols-4 gap-1 text-center text-[0.58rem]">
              <div className="rounded border border-paper/10 bg-void/60 py-1">
                <div className="text-paper/45">V</div>
                <div className="tabular-nums text-paper">{cdissSnap.activeVertexIndices.length}/12</div>
              </div>
              <div className="rounded border border-paper/10 bg-void/60 py-1">
                <div className="text-paper/45">Chords</div>
                <div className="tabular-nums text-emerald-300">{cdissSnap.activeEdges.length}/30</div>
              </div>
              <div className="rounded border border-paper/10 bg-void/60 py-1">
                <div className="text-paper/45">Faces</div>
                <div className="tabular-nums text-emerald-300">{cdissSnap.activeFaces.length}/20</div>
              </div>
              <div className="rounded border border-paper/10 bg-void/60 py-1">
                <div className="text-paper/45">β₀</div>
                <div className="tabular-nums text-paper">{cdissSnap.componentsBeta0}</div>
              </div>
            </div>
          </div>

          {/* Opponent Processing (Vervaeke) + No-Global-Section Obstruction (First-Principles) */}
          <div className="flex flex-col gap-1.5 border-t border-paper/10 pt-2">
            {[
              {
                label: `CDISS TV ${cdissSnap.cdissTV.toFixed(2)} · √JS₂`,
                val: cdissSnap.cdissSqrtJS2.toFixed(3),
                pct: Math.min(100, cdissSnap.cdissSqrtJS2 * 100),
                bar: "bg-cyan-400",
              },
              {
                label: `BREADTH H/log₂12 (β ${gripBeta.toFixed(1)})`,
                val: `${(cdissSnap.normalizedEntropy * 100).toFixed(0)}%`,
                pct: Math.min(100, cdissSnap.normalizedEntropy * 100),
                bar: "bg-sky-400",
              },
              {
                label: "SEAM e^{iφ} (NO GLOBAL SEC)",
                val: `${cdissSnap.seamPhaseDeg.toFixed(0)}°`,
                pct: Math.min(100, (cdissSnap.seamPhaseDeg / 360) * 100),
                bar: "bg-rose-400",
              },
              {
                label: "HOPF HOLONOMY Ω(θ)",
                val: `${cdissSnap.holonomyDeg.toFixed(1)}°`,
                pct: Math.min(100, (cdissSnap.holonomyDeg / 360) * 100),
                bar: "bg-amber-400",
              },
            ].map((row) => (
              <div key={row.label} className="flex flex-col gap-0.5">
                <div className="flex items-center justify-between text-[0.56rem] tracking-wide">
                  <span className="text-paper/60">{row.label}</span>
                  <span className="tabular-nums text-paper/90">{row.val}</span>
                </div>
                <div className="h-1 w-full overflow-hidden rounded-full bg-paper/10">
                  <div
                    className={`h-full rounded-full transition-all duration-200 ${row.bar}`}
                    style={{ width: `${row.pct.toFixed(1)}%` }}
                  />
                </div>
              </div>
            ))}

            {pathIndices.length >= 3 ? (
              <div className="flex items-center justify-between pt-0.5 text-[0.56rem] text-amber-200/90">
                <span>Path ({pathIndices.length}v) Ω/2</span>
                <span className="tabular-nums">{cdissSnap.pathHolonomyDeg.toFixed(1)}°</span>
              </div>
            ) : null}
          </div>

          {/* Constitutional Boundary */}
          <div className="border-t border-paper/10 pt-1.5 text-[0.56rem] leading-relaxed text-paper/65">
            <span className="uppercase tracking-wider text-amber-300/90">Constitution · </span>
            {cdissSnap.constitutionalEvidence.label}
          </div>
        </aside>
      ) : null}

      {wellOpen ? (
        <div className="absolute right-3 top-16 z-20 max-h-[min(80dvh,calc(100dvh-5rem))] overflow-auto sm:right-4">
          <InstrumentInspect />
        </div>
      ) : null}

      <p className="sr-only">{frame.nextStep}</p>
      <TouchOrbit />
    </>
  );
}

function MoreActions({
  log,
  cyclePlaying,
  reduced,
  world,
  wellOpen,
  mathEnabled,
  playCycle,
  pauseCycle,
  openWell,
  setReducedMotion,
  toggleMath,
}: {
  log: string[];
  cyclePlaying: boolean;
  reduced: boolean;
  world: WorldId;
  wellOpen: boolean;
  mathEnabled: boolean;
  playCycle: () => void;
  pauseCycle: () => void;
  openWell: () => void;
  setReducedMotion: (v: boolean) => void;
  toggleMath: () => void;
}) {
  return (
    <>
      <div className="max-h-28 overflow-auto font-mono text-[0.65rem] leading-relaxed text-paper/75">
        {log.slice(-4).map((line, i) => (
          <p key={i}>{line}</p>
        ))}
      </div>
      <Button
        className={
          mathEnabled
            ? "w-full border-emerald-400/50 bg-emerald-500/20 text-emerald-100"
            : "w-full border-paper/20 bg-void/40 text-paper"
        }
        onClick={toggleMath}
      >
        {mathEnabled ? "Math Drive · On" : "Math Drive · Off"}
      </Button>
      <Button
        className="w-full bg-void/40 text-paper border-paper/20"
        title="Tour of weather. Not a Yes."
        onClick={() => (cyclePlaying ? pauseCycle() : playCycle())}
      >
        {cyclePlaying ? "Pause cycle" : "View whole cycle"}
      </Button>
      {world !== "C9" && !wellOpen ? (
        <Button variant="primary" className="w-full bg-paper text-void" onClick={openWell}>
          Open well
        </Button>
      ) : null}
      <Button
        className="w-full bg-void/40 text-paper border-paper/20"
        onClick={() => setReducedMotion(!reduced)}
      >
        {reduced ? "Motion on" : "Reduce motion"}
      </Button>
    </>
  );
}

function TouchOrbit() {
  const wellOpen = useInstrument((s) => s.wellOpen);
  if (wellOpen) return null;
  return (
    <div className="pointer-events-auto absolute bottom-4 right-3 z-10 hidden grid-cols-3 gap-1.5 max-md:grid">
      {(["KeyQ", "KeyW", "KeyE", "KeyA", "KeyS", "KeyD"] as const).map((code) => (
        <button
          key={code}
          type="button"
          className="h-11 w-11 rounded-md border border-paper/20 bg-void/80 text-[0.65rem] text-paper"
          onPointerDown={(e) => {
            e.preventDefault();
            orbit.add(code);
          }}
          onPointerUp={() => orbit.delete(code)}
          onPointerCancel={() => orbit.delete(code)}
        >
          {code.replace("Key", "")}
        </button>
      ))}
    </div>
  );
}
