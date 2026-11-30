import { useId, useMemo } from "react";
import {
  AudioLines,
  BookOpen,
  ChevronDown,
  Lightbulb,
  Pause,
  Play,
  RotateCcw,
  SkipBack,
  SkipForward,
  SlidersHorizontal,
  Volume2,
  VolumeX,
  X,
} from "lucide-react";
import type { GuideChapter } from "../../lib/math/guided-tour.ts";
import "./guided-walkthrough.css";

export interface GuidedWalkthroughProps {
  title?: string;
  chapters: readonly GuideChapter[];
  index: number;
  progress: number;
  running: boolean;
  voiceEnabled: boolean;
  voiceStatus: string;
  playbackRate?: number;
  overallElapsedSeconds?: number;
  totalTourSeconds?: number;
  onPlayPause: () => void;
  onClose: () => void;
  onPrevious: () => void;
  onNext: () => void;
  onSelect: (index: number) => void;
  onVoiceToggle: () => void;
  onRestart: () => void;
  onEvidence: () => void;
  onSeek?: (progress: number) => void;
  onPlaybackRateChange?: (rate: number) => void;
}

const RATES = [1, 1.25, 1.5] as const;

function formatClock(seconds: number): string {
  const safe = Math.max(0, Math.round(seconds));
  const mins = Math.floor(safe / 60);
  const secs = safe % 60;
  return `${mins}:${String(secs).padStart(2, "0")}`;
}

/** Presentation only: playback, audio and scientific parameters remain root-owned. */
export function GuidedWalkthrough({
  title = "Guided walkthrough",
  chapters,
  index,
  progress,
  running,
  voiceEnabled,
  voiceStatus,
  playbackRate = 1,
  overallElapsedSeconds = 0,
  totalTourSeconds = 0,
  onPlayPause,
  onClose,
  onPrevious,
  onNext,
  onSelect,
  onVoiceToggle,
  onRestart,
  onEvidence,
  onSeek,
  onPlaybackRateChange,
}: GuidedWalkthroughProps) {
  const headingId = useId();
  const statusId = useId();
  const chapter = chapters[index];
  const groups = useMemo(() => {
    const result: { section: string; items: { chapter: GuideChapter; index: number }[] }[] = [];
    chapters.forEach((item, idx) => {
      const last = result[result.length - 1];
      if (!last || last.section !== item.section) {
        result.push({ section: item.section, items: [{ chapter: item, index: idx }] });
      } else {
        last.items.push({ chapter: item, index: idx });
      }
    });
    return result;
  }, [chapters]);

  if (!chapter) return null;
  const fraction = Number.isFinite(progress) ? Math.min(1, Math.max(0, progress)) : 0;
  const complete = index === chapters.length - 1 && fraction >= 1 && !running;
  const chapterElapsed = fraction * chapter.seconds;

  return (
    <section
      className="guided-walkthrough"
      aria-labelledby={headingId}
      data-testid="guided-walkthrough"
    >
      <div className="guided-walkthrough__heading">
        <h2 id={headingId}>
          <AudioLines size={18} aria-hidden="true" />
          {title}
        </h2>
        <div className="guided-walkthrough__heading-meta">
          {totalTourSeconds > 0 && (
            <span className="guided-walkthrough__total-clock" title="Overall tour time">
              {formatClock(overallElapsedSeconds)} / {formatClock(totalTourSeconds)}
            </span>
          )}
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
      </div>

      <div className="guided-walkthrough__chapter" aria-live="polite" aria-atomic="true">
        <div className="guided-walkthrough__eyebrow">
          <span>{chapter.section}</span>
          <span>
            {index + 1} / {chapters.length}
          </span>
        </div>
        <h3>{chapter.title}</h3>
        <div className="guided-walkthrough__pills">
          <span className="guided-walkthrough__key-pill">
            <SlidersHorizontal size={13} aria-hidden="true" />
            {chapter.keyChange}
          </span>
          {chapter.formula && (
            <code className="guided-walkthrough__formula-pill">{chapter.formula}</code>
          )}
        </div>
        <p className="guided-walkthrough__caption">{chapter.caption}</p>
      </div>

      <div className="guided-walkthrough__timeline">
        <progress
          className="guided-walkthrough__progress"
          max={1}
          value={fraction}
          aria-label={`Progress through ${chapter.title}`}
        />
        {onSeek && (
          <input
            type="range"
            className="guided-walkthrough__scrubber"
            min={0}
            max={1}
            step={0.01}
            value={fraction}
            aria-label={`Scrub timeline for ${chapter.title}`}
            onChange={(event) => onSeek(Number(event.currentTarget.value))}
          />
        )}
      </div>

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

      <div className="guided-walkthrough__story-box">
        <div className="guided-walkthrough__story-label">
          <span>In plain English</span>
          <span>
            {formatClock(chapterElapsed)} / {formatClock(chapter.seconds)}
          </span>
        </div>
        <p className="guided-walkthrough__transcript">{chapter.spokenText}</p>
      </div>

      <div className="guided-walkthrough__analogy">
        <div className="guided-walkthrough__analogy-header">
          <Lightbulb size={15} aria-hidden="true" />
          <span>Relatable analogy</span>
        </div>
        <p>{chapter.analogy}</p>
      </div>

      <div className="guided-walkthrough__watch">
        <span>Watch for on stage</span>
        <p>{chapter.watchFor}</p>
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
        {onPlaybackRateChange && (
          <div className="guided-walkthrough__rates" role="group" aria-label="Walkthrough speed">
            {RATES.map((rate) => (
              <button
                key={rate}
                type="button"
                aria-pressed={playbackRate === rate}
                onClick={() => onPlaybackRateChange(rate)}
              >
                {rate}×
              </button>
            ))}
          </div>
        )}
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
          <span>
            Choose a chapter ({chapters.length} stops across {groups.length} acts)
          </span>
          <ChevronDown size={17} aria-hidden="true" />
        </summary>
        <nav aria-label="Walkthrough chapters">
          <div className="guided-walkthrough__act-list">
            {groups.map((group) => (
              <div key={group.section} className="guided-walkthrough__act-group">
                <div className="guided-walkthrough__act-title">{group.section}</div>
                <ol className="guided-walkthrough__chapters">
                  {group.items.map(({ chapter: item, index: chapterIndex }) => (
                    <li key={item.id}>
                      <button
                        type="button"
                        aria-current={chapterIndex === index ? "step" : undefined}
                        onClick={() => onSelect(chapterIndex)}
                      >
                        <span className="guided-walkthrough__chapter-number" aria-hidden="true">
                          {chapterIndex + 1}
                        </span>
                        <span className="guided-walkthrough__chapter-label">{item.title}</span>
                        <span className="guided-walkthrough__chapter-duration">
                          {chapterIndex === index ? "Current" : `${item.seconds}s`}
                        </span>
                      </button>
                    </li>
                  ))}
                </ol>
              </div>
            ))}
          </div>
        </nav>
      </details>
    </section>
  );
}
