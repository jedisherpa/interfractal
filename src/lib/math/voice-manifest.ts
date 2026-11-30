/** Pre-recorded studio neural narration tracks (en-US-AndrewNeural, rate -6%). */
export const VOICE_TRACK_LABEL = "Studio neural voice · Andrew";

export interface VoiceTrack {
  readonly src: string;
  readonly duration: number;
}

export const VOICE_TRACKS: Readonly<Record<string, VoiceTrack>> = Object.freeze({
  "meet-local-chart": { src: "/math/voice/meet-local-chart.mp3", duration: 30.72 },
  "why-five-dimensions": { src: "/math/voice/why-five-dimensions.mp3", duration: 32.26 },
  "hollow-shell": { src: "/math/voice/hollow-shell.mp3", duration: 25.99 },
  "hidden-slice": { src: "/math/voice/hidden-slice.mp3", duration: 26.74 },
  "slice-and-projection": { src: "/math/voice/slice-and-projection.mp3", duration: 23.74 },
  "gold-cap": { src: "/math/voice/gold-cap.mp3", duration: 25.22 },
  "fading-history": { src: "/math/voice/fading-history.mp3", duration: 27.24 },
  "optimal-budget": { src: "/math/voice/optimal-budget.mp3", duration: 25.78 },
  "moving-the-spotlight": { src: "/math/voice/moving-the-spotlight.mp3", duration: 22.44 },
  "angular-modes": { src: "/math/voice/angular-modes.mp3", duration: 27.55 },
  "hidden-attenuation": { src: "/math/voice/hidden-attenuation.mp3", duration: 23.28 },
  "capacity-bound": { src: "/math/voice/capacity-bound.mp3", duration: 27.19 },
  "ring-scaling": { src: "/math/voice/ring-scaling.mp3", duration: 24.84 },
  "wall-scales": { src: "/math/voice/wall-scales.mp3", duration: 24.7 },
  "one-sided-outflow": { src: "/math/voice/one-sided-outflow.mp3", duration: 27.19 },
  "radial-limit": { src: "/math/voice/radial-limit.mp3", duration: 21.86 },
  "energy-weight": { src: "/math/voice/energy-weight.mp3", duration: 24.19 },
  "amplitude-cutoff": { src: "/math/voice/amplitude-cutoff.mp3", duration: 23.02 },
  "outflow-cones": { src: "/math/voice/outflow-cones.mp3", duration: 24.91 },
  "pressure-ledger": { src: "/math/voice/pressure-ledger.mp3", duration: 23.23 },
  "re86k-broadband-regime-split": { src: "/math/voice/re86k-broadband-regime-split.mp3", duration: 30.53 },
  "module-33-verified-ledger": { src: "/math/voice/module-33-verified-ledger.mp3", duration: 32.81 },
  "global-section-audit-errata": { src: "/math/voice/global-section-audit-errata.mp3", duration: 34.2 },
  "serrin-pharm-gauge": { src: "/math/voice/serrin-pharm-gauge.mp3", duration: 27.5 },
  "local-flux-vs-global-energy": { src: "/math/voice/local-flux-vs-global-energy.mp3", duration: 26.57 },
  "axis-crossing-m1-mode": { src: "/math/voice/axis-crossing-m1-mode.mp3", duration: 26.78 },
  "evidence-and-explore": { src: "/math/voice/evidence-and-explore.mp3", duration: 26.78 },
  "cosmic-01-earth-closeup": { src: "/math/voice/cosmic-01-earth-closeup.mp3", duration: 32.35 },
  "cosmic-02-tidal-shell": { src: "/math/voice/cosmic-02-tidal-shell.mp3", duration: 34.87 },
  "cosmic-03-heliocentric": { src: "/math/voice/cosmic-03-heliocentric.mp3", duration: 35.95 },
  "cosmic-04-milky-way": { src: "/math/voice/cosmic-04-milky-way.mp3", duration: 36.29 },
  "cosmic-05-local-group": { src: "/math/voice/cosmic-05-local-group.mp3", duration: 39.29 },
  "cosmic-06-local-chart": { src: "/math/voice/cosmic-06-local-chart.mp3", duration: 34.1 },
  "cosmic-07-module-35": { src: "/math/voice/cosmic-07-module-35.mp3", duration: 37.9 },
  "cosmic-08-diagnostics": { src: "/math/voice/cosmic-08-diagnostics.mp3", duration: 38.64 },
  "cosmic-09-lean-proofs": { src: "/math/voice/cosmic-09-lean-proofs.mp3", duration: 37.44 },
  "cosmic-10-invitation": { src: "/math/voice/cosmic-10-invitation.mp3", duration: 30.48 },
});
