import { lazy, Suspense, useEffect, useState } from "react";
import { ChevronDown, Download, FileText, Orbit } from "lucide-react";
import {
  ANALYTICAL_RESULTS,
  RESEARCH_CONCLUSION,
  RESEARCH_INTRO,
  RESEARCH_STATUS_NOTE,
  THREE_D_TRACK,
  type AnalyticalResearchResult,
} from "../../lib/math/research-tracks.ts";
import { CosmologyGerbeTrack } from "./cosmology-gerbe-track.tsx";
import { ResultDiagram } from "./research-diagrams.tsx";
import "./math.css";
import "./research-track.css";

const AzimuthalModeExplorer = lazy(() => import("./azimuthal-mode-explorer.tsx"));
const NARRATIVE_URL = "/research/testing-the-rings-narrative.md";
type Track = "theory" | "three-dimensional" | "cosmology";

function scrollToSection(id: string) {
  window.requestAnimationFrame(() => {
    // Immediate scrolling also respects the reader's reduced-motion preference.
    document.getElementById(id)?.scrollIntoView({ block: "start", behavior: "auto" });
  });
}

function HumanAnalogy({ children }: { children: string }) {
  return (
    <aside className="research-analogy" aria-label="Human analogy">
      <span className="research-eyebrow">In human terms · an analogy</span>
      <blockquote>{children}</blockquote>
    </aside>
  );
}

function MathematicalScope({ children }: { children: string }) {
  return (
    <details className="research-disclosure research-scope" open>
      <summary>
        <span>Mathematical scope</span>
        <ChevronDown size={16} aria-hidden="true" />
      </summary>
      <p>{children}</p>
    </details>
  );
}

function AnalyticalResult({ result }: { result: AnalyticalResearchResult }) {
  return (
    <article className="research-result" id={result.id} aria-labelledby={`${result.id}-title`}>
      <header className="research-result-heading">
        <span className="research-eyebrow">
          Analytical result {String(result.number).padStart(2, "0")}
        </span>
        <h3 id={`${result.id}-title`}>{result.title}</h3>
        <p className="research-technical-title">{result.technicalTitle}</p>
        <div className="research-formula">{result.formula}</div>
      </header>
      <p className="research-explanation">{result.explanation}</p>
      <ResultDiagram number={result.number} />
      <MathematicalScope>{result.scopeNote}</MathematicalScope>
      <HumanAnalogy>{result.analogy}</HumanAnalogy>
      <details className="research-disclosure research-evidence">
        <summary>
          <span>Evidence needed to audit this result</span>
          <ChevronDown size={16} aria-hidden="true" />
        </summary>
        <ul>
          {result.evidenceNeeded.map((item) => (
            <li key={item}>{item}</li>
          ))}
        </ul>
      </details>
    </article>
  );
}

export function ResearchTrackPage() {
  const [track, setTrack] = useState<Track>("theory");
  const [selectedIndex, setSelectedIndex] = useState(0);
  const result = ANALYTICAL_RESULTS[selectedIndex] ?? ANALYTICAL_RESULTS[0]!;

  useEffect(() => {
    const readHash = () => {
      const hash = window.location.hash.slice(1);
      if (hash === "track-3d") setTrack("three-dimensional");
      else if (hash === "track-cosmology") setTrack("cosmology");
      else if (hash === "track-theory") setTrack("theory");
      else {
        const index = ANALYTICAL_RESULTS.findIndex((item) => item.id === hash);
        if (index < 0) return;
        setTrack("theory");
        setSelectedIndex(index);
      }
      scrollToSection(hash);
    };
    readHash();
    window.addEventListener("hashchange", readHash);
    return () => window.removeEventListener("hashchange", readHash);
  }, []);

  const updateHash = (hash: string) => {
    window.history.replaceState(window.history.state, "", `#${hash}`);
  };
  const chooseTrack = (next: Track) => {
    setTrack(next);
    const id =
      next === "theory"
        ? "track-theory"
        : next === "cosmology"
          ? "track-cosmology"
          : "track-3d";
    updateHash(id);
    scrollToSection(id);
  };
  const chooseResult = (index: number) => {
    const next = ANALYTICAL_RESULTS[index];
    if (!next) return;
    setSelectedIndex(index);
    setTrack("theory");
    updateHash(next.id);
    scrollToSection(next.id);
  };

  return (
    <main className="math-app research-page">
      <header className="math-header research-header">
        <a className="math-brand" href="/" aria-label="Interfractal mathematical instrument">
          <span className="math-logo">
            <Orbit size={25} strokeWidth={1.3} />
          </span>
          <span>
            INTERFRACTAL<small>Research tracks</small>
          </span>
        </a>
        <a className="math-quiet research-return" href="/">
          <span>Back to instrument</span>
        </a>
      </header>

      <div className="research-layout">
        <section className="research-hero" aria-labelledby="research-title">
          <div className="research-hero-top">
            <div>
              <span className="research-eyebrow research-kicker">
                <span />
                Three complementary tracks
              </span>
              <h1 id="research-title">
                Testing the rings
                <br />
                from every angle
              </h1>
              <p className="research-subtitle">Theory, receipts, 3D &amp; Lean 4 Cosmology</p>
            </div>
            <aside className="research-status" aria-label="Research source status">
              <span className="research-status-label">
                <FileText size={15} />
                Researcher-reported account
              </span>
              <p>{RESEARCH_STATUS_NOTE}</p>
              <a href={NARRATIVE_URL} download="testing-the-rings-narrative.md">
                <Download size={14} />
                Original research narrative
              </a>
            </aside>
          </div>
          <p className="research-lead">{RESEARCH_INTRO[0]}</p>
          <p className="research-intro-bridge">{RESEARCH_INTRO[1]}</p>
          <nav className="research-track-choice" aria-label="Research tracks">
            <button
              type="button"
              aria-pressed={track === "theory"}
              aria-controls="research-track-content"
              aria-label="Open Track 1: the rules on paper, five analytical results"
              onClick={() => chooseTrack("theory")}
            >
              <span className="research-track-number">Track 01</span>
              <strong>The rules on paper</strong>
              <span className="research-track-description">{RESEARCH_INTRO[2]}</span>
              <span className="research-track-action">Explore five results</span>
            </button>
            <button
              type="button"
              aria-pressed={track === "three-dimensional"}
              aria-controls="research-track-content"
              aria-label="Open Track 2: real 3D space, breaking perfect symmetry"
              onClick={() => chooseTrack("three-dimensional")}
            >
              <span className="research-track-number">Track 02</span>
              <strong>Let real 3D enter</strong>
              <span className="research-track-description">{RESEARCH_INTRO[3]}</span>
              <span className="research-track-action">Explore azimuthal modes</span>
            </button>
            <button
              type="button"
              aria-pressed={track === "cosmology"}
              aria-controls="research-track-content"
              aria-label="Open Track 3: Hollow Center Cosmology, String Bridge and 36 Lean 4 proofs"
              onClick={() => chooseTrack("cosmology")}
            >
              <span className="research-track-number">Track 03 · New</span>
              <strong>Cosmology &amp; String Bridge</strong>
              <span className="research-track-description">
                36 machine-checked Lean 4 theorems (0 sorry) across 4 modules connecting the 4-sphere
                Hollow Center to vacuum sequestering, geometric Čech–de Rham gluing, and String Theory
                — plus the 3-part Field Guide Trilogy.
              </span>
              <span className="research-track-action">Inspect 36 proofs &amp; watch trilogy</span>
            </button>
          </nav>
          <p className="research-intro-close">{RESEARCH_INTRO[4]}</p>
        </section>

        <div id="research-track-content">
          {track === "cosmology" ? (
            <CosmologyGerbeTrack />
          ) : track === "theory" ? (
            <section
              id="track-theory"
              className="research-theory"
              aria-labelledby="research-theory-title"
            >
              <div className="research-section-heading">
                <div>
                  <span className="research-eyebrow">Track 01</span>
                  <h2 id="research-theory-title">Five analytical results</h2>
                </div>
                <span className="research-section-note">
                  The claims, the analogies, the evidence
                </span>
              </div>
              <div className="research-theory-layout">
                <nav className="research-result-nav" aria-label="Choose an analytical result">
                  {ANALYTICAL_RESULTS.map((item, index) => (
                    <button
                      key={item.id}
                      type="button"
                      aria-pressed={selectedIndex === index}
                      aria-controls="research-active-result"
                      onClick={() => chooseResult(index)}
                    >
                      <span>{String(item.number).padStart(2, "0")}</span>
                      <strong>{item.title}</strong>
                    </button>
                  ))}
                </nav>
                <div id="research-active-result" className="research-result-body">
                  <span className="research-sr-only" aria-live="polite">
                    Showing result {result.number} of {ANALYTICAL_RESULTS.length}
                  </span>
                  <AnalyticalResult key={result.id} result={result} />
                  <div className="research-result-pagination">
                    <button
                      type="button"
                      disabled={selectedIndex === 0}
                      onClick={() => chooseResult(selectedIndex - 1)}
                    >
                      Previous result
                    </button>
                    <span>
                      {String(result.number).padStart(2, "0")} /{" "}
                      {String(ANALYTICAL_RESULTS.length).padStart(2, "0")}
                    </span>
                    {selectedIndex < ANALYTICAL_RESULTS.length - 1 ? (
                      <button type="button" onClick={() => chooseResult(selectedIndex + 1)}>
                        Next result
                      </button>
                    ) : (
                      <button type="button" onClick={() => chooseTrack("three-dimensional")}>
                        Explore Track 2
                      </button>
                    )}
                  </div>
                </div>
              </div>
            </section>
          ) : (
            <section
              id="track-3d"
              className="research-three-dimensional"
              aria-labelledby="research-three-dimensional-title"
            >
              <div className="research-section-heading">
                <div>
                  <span className="research-eyebrow">Track 02</span>
                  <h2 id="research-three-dimensional-title">{THREE_D_TRACK.title}</h2>
                </div>
              </div>
              <p className="research-track-technical">{THREE_D_TRACK.technicalTitle}</p>
              <Suspense
                fallback={
                  <div className="research-explorer-loading" role="status">
                    <Orbit size={31} strokeWidth={1.2} />
                    <span>Preparing the mode explorer…</span>
                  </div>
                }
              >
                <AzimuthalModeExplorer />
              </Suspense>
              <div className="research-three-dimensional-copy">
                {THREE_D_TRACK.explanation.map((paragraph) => (
                  <p className="research-explanation" key={paragraph}>
                    {paragraph}
                  </p>
                ))}
                <MathematicalScope>{THREE_D_TRACK.scopeNote}</MathematicalScope>
                <HumanAnalogy>{THREE_D_TRACK.analogy}</HumanAnalogy>
                <button
                  className="research-back-to-theory"
                  type="button"
                  onClick={() => chooseTrack("theory")}
                >
                  Return to the five analytical results
                </button>
              </div>
            </section>
          )}
        </div>

        <section className="research-conclusion" aria-labelledby="research-conclusion-title">
          <span className="research-eyebrow">The tracks meet here</span>
          <h2 id="research-conclusion-title">Prove. Audit. Test in three dimensions.</h2>
          <p>{RESEARCH_CONCLUSION}</p>
        </section>
      </div>
      <footer className="research-footer">
        <span>
          Module 30/31 evidence recovered. Sources for the five newest claims and full 3D data
          remain to be connected.
        </span>
        <a href={NARRATIVE_URL} download="testing-the-rings-narrative.md">
          Full original narrative <Download size={14} />
        </a>
        <a href="/">Open the instrument</a>
      </footer>
    </main>
  );
}
