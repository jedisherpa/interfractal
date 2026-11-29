import { useId } from "react";
import {
  AudioLines,
  BookOpen,
  ChevronDown,
  Pause,
  Play,
  RotateCcw,
  SkipBack,
  SkipForward,
  Volume2,
  VolumeX,
  X,
} from "lucide-react";
import type { GuideChapter } from "../../lib/math/guided-tour.ts";
import "./guided-walkthrough.css";

export interface GuidedWalkthroughProps {
  chapters: readonly GuideChapter[];
  index: number;
  progress: number;
  running: boolean;
  voiceEnabled: boolean;
  voiceStatus: string;
  onPlayPause: () => void;
  onClose: () => void;
  onPrevious: () => void;
  onNext: () => void;
  onSelect: (index: number) => void;
  onVoiceToggle: () => void;
  onRestart: () => void;
  onEvidence: () => void;
}

/** Presentation only: playback, audio and scientific parameters remain root-owned. */
export function GuidedWalkthrough({
  chapters,
  index,
  progress,
  running,
  voiceEnabled,
  voiceStatus,
  onPlayPause,
  onClose,
  onPrevious,
  onNext,
  onSelect,
  onVoiceToggle,
  onRestart,
  onEvidence,
}: GuidedWalkthroughProps) {
  const headingId = useId();
  const statusId = useId();
  const chapter = chapters[index];
  if (!chapter) return null;
  const fraction = Number.isFinite(progress) ? Math.min(1, Math.max(0, progress)) : 0;
  const complete = index === chapters.length - 1 && fraction >= 1 && !running;

  return (
    <section
      className="guided-walkthrough"
      aria-labelledby={headingId}
      data-testid="guided-walkthrough"
    >
      <div className="guided-walkthrough__heading">
        <h2 id={headingId}>
          <AudioLines size={18} aria-hidden="true" />
          Guided walkthrough
        </h2>
        <button
          type="button"
          className="guided-walkthrough__icon"
          aria-label="Close walkthrough"
          title="Close walkthrough and restore your settings"
          onClick={onClose}
        >
          <X size={18} aria-hidden="true" />
        </button>
      </div>

      <div className="guided-walkthrough__chapter" aria-live="polite" aria-atomic="true">
        <div className="guided-walkthrough__eyebrow">
          <span>{chapter.section}</span>
          <span>
            {index + 1} / {chapters.length}
          </span>
        </div>
        <h3>{chapter.title}</h3>
        <p className="guided-walkthrough__caption">{chapter.caption}</p>
      </div>

      <div className="guided-walkthrough__watch">
        <span>Watch for</span>
        <p>{chapter.watchFor}</p>
      </div>

      <progress
        className="guided-walkthrough__progress"
        max={1}
        value={fraction}
        aria-label={`Progress through ${chapter.title}`}
      />

      <div className="guided-walkthrough__transport" role="group" aria-label="Walkthrough playback">
        <button
          type="button"
          className="guided-walkthrough__icon"
          aria-label="Previous chapter"
          title="Previous chapter"
          disabled={index === 0}
          onClick={onPrevious}
        >
          <SkipBack size={19} aria-hidden="true" />
        </button>
        <button
          type="button"
          className="guided-walkthrough__play"
          aria-label={
            complete ? "Replay walkthrough" : running ? "Pause walkthrough" : "Play walkthrough"
          }
          onClick={complete ? onRestart : onPlayPause}
        >
          {complete ? (
            <RotateCcw size={18} aria-hidden="true" />
          ) : running ? (
            <Pause size={18} aria-hidden="true" />
          ) : (
            <Play size={18} aria-hidden="true" />
          )}
          {complete ? "Replay" : running ? "Pause" : "Play"}
        </button>
        <button
          type="button"
          className="guided-walkthrough__icon"
          aria-label="Next chapter"
          title="Next chapter"
          disabled={index === chapters.length - 1}
          onClick={onNext}
        >
          <SkipForward size={19} aria-hidden="true" />
        </button>
      </div>

      <div className="guided-walkthrough__settings">
        <button
          type="button"
          aria-label="Spoken narration"
          aria-pressed={voiceEnabled}
          aria-describedby={statusId}
          onClick={onVoiceToggle}
        >
          {voiceEnabled ? (
            <Volume2 size={17} aria-hidden="true" />
          ) : (
            <VolumeX size={17} aria-hidden="true" />
          )}
          Voice {voiceEnabled ? "on" : "off"}
        </button>
        <button type="button" onClick={onRestart} aria-label="Restart walkthrough">
          <RotateCcw size={16} aria-hidden="true" />
          Restart
        </button>
      </div>
      <p className="guided-walkthrough__voice-status" id={statusId} role="status">
        {complete ? "Walkthrough complete. Explore any chapter again." : voiceStatus}
      </p>

      <button type="button" className="guided-walkthrough__evidence" onClick={onEvidence}>
        <BookOpen size={17} aria-hidden="true" />
        Math & evidence
      </button>

      <details className="guided-walkthrough__details">
        <summary>
          <span>Choose a chapter</span>
          <ChevronDown size={17} aria-hidden="true" />
        </summary>
        <nav aria-label="Walkthrough chapters">
          <ol className="guided-walkthrough__chapters">
            {chapters.map((item, chapterIndex) => (
              <li key={item.id}>
                <button
                  type="button"
                  aria-current={chapterIndex === index ? "step" : undefined}
                  onClick={() => onSelect(chapterIndex)}
                >
                  <span className="guided-walkthrough__chapter-number" aria-hidden="true">
                    {chapterIndex + 1}
                  </span>
                  <span>{item.title}</span>
                  {chapterIndex === index && (
                    <span className="guided-walkthrough__current">Current</span>
                  )}
                </button>
              </li>
            ))}
          </ol>
        </nav>
      </details>

      <details className="guided-walkthrough__details">
        <summary>
          <span>Read this chapter</span>
          <ChevronDown size={17} aria-hidden="true" />
        </summary>
        <p className="guided-walkthrough__transcript">{chapter.spokenText}</p>
      </details>
    </section>
  );
}
