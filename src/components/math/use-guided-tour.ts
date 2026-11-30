import { useCallback, useEffect, useMemo, useRef, useState } from "react";
import { GUIDE_CHAPTERS, type GuideChapter } from "../../lib/math/guided-tour.ts";
import { VOICE_TRACKS, VOICE_TRACK_LABEL } from "../../lib/math/voice-manifest.ts";

interface Playback {
  open: boolean;
  running: boolean;
  index: number;
  progress: number;
}

const INITIAL: Playback = { open: false, running: false, index: 0, progress: 0 };

/**
 * User-initiated narration. Prefers the bundled studio neural MP3 tracks in
 * public/math/voice/ (syncing animation progress, scrubbing, and playback speed
 * directly to HTMLAudioElement), with automatic fallback to browser SpeechSynthesis
 * and caption-driven timing if an audio track cannot play.
 */
export function useGuidedTour(chapters: readonly GuideChapter[] = GUIDE_CHAPTERS) {
  const [playback, setPlayback] = useState<Playback>(INITIAL);
  const [voiceEnabled, setVoiceEnabled] = useState(true);
  const [voiceStatus, setVoiceStatus] = useState("Press Play for studio voice narration.");
  const [reducedMotion, setReducedMotion] = useState(false);
  const [playbackRate, setPlaybackRateState] = useState(1);
  const chaptersRef = useRef(chapters);
  chaptersRef.current = chapters;
  const current = useRef(playback);
  const voiceOn = useRef(true);
  const rateRef = useRef(1);
  const generation = useRef(0);
  const elapsed = useRef(0);
  const sentenceIndex = useRef(0);
  const speechComplete = useRef(true);
  const audioRef = useRef<HTMLAudioElement | null>(null);
  const audioPlayingRef = useRef(false);
  const preloadRef = useRef<HTMLAudioElement | null>(null);
  const utterance = useRef<SpeechSynthesisUtterance | null>(null);
  const animation = useRef(0);
  const voiceWait = useRef<ReturnType<typeof setTimeout> | null>(null);
  const speechWatchdog = useRef<ReturnType<typeof setTimeout> | null>(null);
  const mounted = useRef(true);
  const beginRef = useRef<(index: number, running: boolean, resume?: boolean) => void>(() => {});

  const totalTourSeconds = useMemo(
    () => chapters.reduce((sum, chapter) => sum + chapter.seconds, 0),
    [chapters],
  );

  const update = useCallback((next: Playback) => {
    current.current = next;
    if (mounted.current) setPlayback(next);
  }, []);

  const clearSpeechWatchdog = useCallback(() => {
    if (speechWatchdog.current !== null) clearTimeout(speechWatchdog.current);
    speechWatchdog.current = null;
  }, []);

  const stopAudio = useCallback(() => {
    audioPlayingRef.current = false;
    const audio = audioRef.current;
    if (!audio) return;
    audio.onplaying = null;
    audio.onended = null;
    audio.onerror = null;
    try {
      audio.pause();
    } catch {
      // Ignore pause errors during teardown.
    }
  }, []);

  const cancel = useCallback(() => {
    generation.current += 1;
    cancelAnimationFrame(animation.current);
    if (voiceWait.current) clearTimeout(voiceWait.current);
    voiceWait.current = null;
    clearSpeechWatchdog();
    stopAudio();
    if (utterance.current && "speechSynthesis" in window) {
      utterance.current.onend = null;
      utterance.current.onerror = null;
      utterance.current.onstart = null;
      try {
        window.speechSynthesis.cancel();
      } catch {
        // Cancellation must still invalidate callbacks if a device voice fails.
      }
    }
    utterance.current = null;
  }, [clearSpeechWatchdog, stopAudio]);

  const speakBrowserFallback = useCallback(
    (index: number, token: number) => {
      if (!("speechSynthesis" in window) || !("SpeechSynthesisUtterance" in window)) {
        speechComplete.current = true;
        setVoiceStatus("Audio unavailable in this browser. Captions and animation continue.");
        return;
      }
      const synth = window.speechSynthesis;
      const sentences = chaptersRef.current[index].spokenText.split(/(?<=[.!?])\s+/u);
      const stopSpeech = (message: string, expected?: SpeechSynthesisUtterance) => {
        if (
          generation.current !== token ||
          !current.current.running ||
          (expected && utterance.current !== expected)
        )
          return;
        clearSpeechWatchdog();
        const active = utterance.current;
        if (active) {
          active.onstart = null;
          active.onend = null;
          active.onerror = null;
        }
        utterance.current = null;
        speechComplete.current = true;
        try {
          synth.cancel();
        } catch {
          // Captions and the animation clock remain usable without speech.
        }
        setVoiceStatus(message);
      };
      const deliver = () => {
        voiceWait.current = null;
        if (generation.current !== token || !current.current.running || !voiceOn.current) return;
        const voices = synth.getVoices().filter((voice) => /^en(?:[-_]|$)/iu.test(voice.lang));
        if (!voices.length) {
          speechComplete.current = true;
          setVoiceStatus("Captions and animation are playing.");
          return;
        }
        const voice =
          voices.find((item) => item.default && item.localService) ??
          voices.find((item) => item.localService) ??
          voices.find((item) => item.default) ??
          voices[0];
        const sayNext = () => {
          if (generation.current !== token || !current.current.running || !voiceOn.current) return;
          const sentence = sentences[sentenceIndex.current];
          if (!sentence) {
            speechComplete.current = true;
            utterance.current = null;
            setVoiceStatus(`Narration complete · ${voice.name}`);
            return;
          }
          const next = new SpeechSynthesisUtterance(sentence);
          utterance.current = next;
          next.voice = voice;
          next.lang = voice.lang;
          next.rate = rateRef.current;
          next.pitch = 1;
          const isCurrent = () =>
            generation.current === token &&
            current.current.running &&
            voiceOn.current &&
            utterance.current === next;
          let started = false;
          next.onstart = () => {
            if (!isCurrent() || started) return;
            started = true;
            clearSpeechWatchdog();
            setVoiceStatus(`Speaking · ${voice.name}`);
            const words = sentence.trim().split(/\s+/u).length;
            const deadline = Math.min(180_000, Math.max(30_000, words * 1500 + 15_000));
            speechWatchdog.current = setTimeout(() => {
              if (isCurrent())
                stopSpeech(
                  "The browser voice stopped responding. Captions and animation continue.",
                  next,
                );
            }, deadline);
          };
          next.onend = () => {
            if (!isCurrent()) return;
            clearSpeechWatchdog();
            next.onstart = null;
            next.onend = null;
            next.onerror = null;
            utterance.current = null;
            sentenceIndex.current += 1;
            sayNext();
          };
          next.onerror = (event) => {
            if (!isCurrent()) return;
            stopSpeech(
              event.error === "not-allowed"
                ? "Voice was blocked. Press Pause, then Play to retry; captions continue."
                : "The browser voice stopped. Captions and animation continue.",
              next,
            );
          };
          speechWatchdog.current = setTimeout(() => {
            if (isCurrent())
              stopSpeech("The browser voice did not start. Captions and animation continue.", next);
          }, 6000);
          try {
            synth.resume();
            synth.speak(next);
          } catch {
            stopSpeech("The browser voice is unavailable. Captions and animation continue.", next);
          }
        };
        sayNext();
      };
      speechComplete.current = false;
      if (synth.getVoices().length) deliver();
      else {
        setVoiceStatus("Loading browser fallback voice…");
        voiceWait.current = setTimeout(deliver, 1200);
      }
    },
    [clearSpeechWatchdog],
  );

  const speak = useCallback(
    (index: number, token: number) => {
      if (!voiceOn.current) {
        speechComplete.current = true;
        setVoiceStatus("Voice off · captions and animation continue.");
        return;
      }
      const chapter = chaptersRef.current[index];
      const track = chapter ? VOICE_TRACKS[chapter.id] : undefined;
      if (!track || typeof Audio === "undefined") {
        speakBrowserFallback(index, token);
        return;
      }

      // Preload the next chapter track in the background for seamless transitions.
      const nextChapter = chaptersRef.current[index + 1];
      const nextTrack = nextChapter ? VOICE_TRACKS[nextChapter.id] : undefined;
      if (nextTrack) {
        try {
          const preloader = preloadRef.current ?? new Audio();
          preloadRef.current = preloader;
          preloader.preload = "auto";
          if (!preloader.src.endsWith(nextTrack.src)) {
            preloader.src = nextTrack.src;
            preloader.load();
          }
        } catch {
          // Non-fatal preload failure.
        }
      }

      const audio = audioRef.current ?? new Audio();
      audioRef.current = audio;
      audio.preload = "auto";
      speechComplete.current = false;
      audioPlayingRef.current = false;

      const isCurrent = () =>
        generation.current === token && current.current.running && voiceOn.current;

      const startAt = Math.min(Math.max(0, elapsed.current), Math.max(0, track.duration - 0.1));
      const sameSrc = audio.src.endsWith(track.src);
      if (!sameSrc) {
        audio.src = track.src;
      }
      audio.playbackRate = rateRef.current;

      const applySeek = () => {
        try {
          if (Math.abs(audio.currentTime - startAt) > 0.15) {
            audio.currentTime = startAt;
          }
        } catch {
          // Some browsers defer currentTime until loadedmetadata.
        }
      };
      if (sameSrc && audio.readyState >= 1) {
        applySeek();
      } else {
        audio.addEventListener("loadedmetadata", applySeek, { once: true });
      }

      audio.onplaying = () => {
        if (!isCurrent()) return;
        audioPlayingRef.current = true;
        setVoiceStatus(`Speaking · ${VOICE_TRACK_LABEL}`);
      };
      audio.onended = () => {
        if (!isCurrent()) return;
        audioPlayingRef.current = false;
        speechComplete.current = true;
        elapsed.current = chapter.seconds;
        setVoiceStatus(`Narration complete · ${VOICE_TRACK_LABEL}`);
      };
      audio.onerror = () => {
        if (!isCurrent()) return;
        audioPlayingRef.current = false;
        speakBrowserFallback(index, token);
      };

      setVoiceStatus(`Loading · ${VOICE_TRACK_LABEL}…`);
      try {
        const playPromise = audio.play();
        if (playPromise && typeof playPromise.catch === "function") {
          playPromise.catch((err: unknown) => {
            if (!isCurrent()) return;
            audioPlayingRef.current = false;
            const name = err instanceof Error ? err.name : "";
            if (name === "NotAllowedError") {
              speechComplete.current = true;
              setVoiceStatus("Audio autoplay blocked · press Play to hear narration.");
            } else {
              speakBrowserFallback(index, token);
            }
          });
        }
      } catch {
        audioPlayingRef.current = false;
        speakBrowserFallback(index, token);
      }
    },
    [speakBrowserFallback],
  );

  const begin = useCallback(
    (index: number, running: boolean, resume = false) => {
      if (!Number.isInteger(index) || index < 0 || index >= chaptersRef.current.length) return;
      cancel();
      const token = generation.current;
      if (!resume) {
        elapsed.current = 0;
        sentenceIndex.current = 0;
      }
      const duration = chaptersRef.current[index].seconds;
      const progress = Math.min(1, elapsed.current / duration);
      update({ open: true, running, index, progress });
      if (!running) {
        setVoiceStatus(
          voiceOn.current
            ? "Paused · press Play to hear this chapter."
            : "Voice off · press Play for animation.",
        );
        return;
      }
      speak(index, token);
      let previous = performance.now();
      let lastPaint = previous;
      const tick = (now: number) => {
        if (generation.current !== token || !current.current.running) return;
        const audio = audioRef.current;
        if (audioPlayingRef.current && audio && !audio.paused && !audio.ended) {
          elapsed.current = audio.currentTime;
        } else {
          elapsed.current += Math.min((now - previous) / 1000, 0.2) * rateRef.current;
        }
        previous = now;
        const fraction = Math.min(1, elapsed.current / duration);
        if (fraction >= 1 && speechComplete.current) {
          if (index < chaptersRef.current.length - 1) beginRef.current(index + 1, true);
          else {
            update({ open: true, running: false, index, progress: 1 });
            setVoiceStatus("Walkthrough complete. Choose a chapter or take control.");
          }
          return;
        }
        if (now - lastPaint >= 60) {
          update({ open: true, running: true, index, progress: fraction });
          lastPaint = now;
        }
        animation.current = requestAnimationFrame(tick);
      };
      animation.current = requestAnimationFrame(tick);
    },
    [cancel, speak, update],
  );
  beginRef.current = begin;

  const pause = useCallback(() => {
    if (!current.current.running) return;
    const audio = audioRef.current;
    if (audioPlayingRef.current && audio && Number.isFinite(audio.currentTime)) {
      elapsed.current = audio.currentTime;
    }
    cancel();
    update({ ...current.current, running: false });
    setVoiceStatus(
      voiceOn.current ? "Paused · press Play to continue." : "Paused · voice is off.",
    );
  }, [cancel, update]);

  const seek = useCallback(
    (progress: number) => {
      if (!Number.isFinite(progress)) return;
      const clamped = Math.min(1, Math.max(0, progress));
      const idx = current.current.index;
      const chapter = chaptersRef.current[idx];
      if (!chapter) return;
      const wasRunning = current.current.running;
      cancel();
      elapsed.current = clamped * chapter.seconds;
      const sentences = chapter.spokenText.split(/(?<=[.!?])\s+/u);
      sentenceIndex.current = Math.min(
        sentences.length - 1,
        Math.max(0, Math.floor(clamped * sentences.length)),
      );
      if (wasRunning) {
        begin(idx, true, true);
      } else {
        update({ ...current.current, running: false, progress: clamped });
        setVoiceStatus("Scrubbed to position · press Play to resume from here.");
      }
    },
    [begin, cancel, update],
  );

  const setPlaybackRate = useCallback(
    (rate: number) => {
      if (!Number.isFinite(rate) || rate <= 0) return;
      rateRef.current = rate;
      setPlaybackRateState(rate);
      const audio = audioRef.current;
      if (audioPlayingRef.current && audio) {
        audio.playbackRate = rate;
        return;
      }
      if (current.current.open && current.current.running) {
        begin(current.current.index, true, true);
      }
    },
    [begin],
  );

  useEffect(() => {
    mounted.current = true;
    const media = window.matchMedia("(prefers-reduced-motion: reduce)");
    const preference = () => setReducedMotion(media.matches);
    preference();
    media.addEventListener("change", preference);
    const visibility = () => {
      if (document.hidden) pause();
    };
    document.addEventListener("visibilitychange", visibility);
    return () => {
      mounted.current = false;
      media.removeEventListener("change", preference);
      document.removeEventListener("visibilitychange", visibility);
      cancel();
    };
  }, [cancel, pause]);

  const chapterSeconds = chaptersRef.current[playback.index]?.seconds ?? 0;
  const overallElapsedSeconds = useMemo(() => {
    let before = 0;
    for (let i = 0; i < playback.index; i += 1) {
      before += chaptersRef.current[i]?.seconds ?? 0;
    }
    return before + playback.progress * chapterSeconds;
  }, [playback.index, playback.progress, chapterSeconds]);

  return {
    ...playback,
    voiceEnabled,
    voiceStatus,
    reducedMotion,
    playbackRate,
    chapterSeconds,
    overallElapsedSeconds,
    totalTourSeconds,
    start: (overrideChapters?: readonly GuideChapter[]) => {
      if (overrideChapters) chaptersRef.current = overrideChapters;
      begin(0, true);
    },
    close: () => {
      cancel();
      update({ ...current.current, open: false, running: false });
    },
    pause,
    seek,
    setPlaybackRate,
    togglePlay: () => {
      if (current.current.running) pause();
      else if (current.current.progress >= 1) begin(current.current.index, true);
      else begin(current.current.index, true, true);
    },
    next: () =>
      begin(
        Math.min(chaptersRef.current.length - 1, current.current.index + 1),
        current.current.running,
      ),
    previous: () => begin(Math.max(0, current.current.index - 1), current.current.running),
    select: (index: number) => begin(index, current.current.running),
    restart: () => begin(0, true),
    toggleVoice: () => {
      voiceOn.current = !voiceOn.current;
      setVoiceEnabled(voiceOn.current);
      begin(current.current.index, current.current.running, true);
    },
  };
}
