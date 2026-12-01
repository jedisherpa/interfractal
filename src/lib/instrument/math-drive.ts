import { create } from "zustand";
import { evaluateCelestialSnapshot } from "../math/celestial.ts";
import {
  DEFAULT_LOCAL_CHART,
  evaluateLocalChart,
  type KelvinSnapshotId,
} from "../math/local-chart.ts";

interface MathDriveState {
  enabled: boolean;
  serrinGauge: number;
  kelvinSnapshot: KelvinSnapshotId;
  kelvinPlaying: boolean;
  lunarSynced: boolean;
  toggle: () => void;
  setSerrinGauge: (a: number) => void;
  setKelvinSnapshot: (id: KelvinSnapshotId) => void;
  toggleKelvinPlaying: () => void;
  syncToLiveLunarTide: () => void;
}

export const useMathDrive = create<MathDriveState>((set) => ({
  enabled: true,
  serrinGauge: DEFAULT_LOCAL_CHART.serrinGauge,
  kelvinSnapshot: "h1-080",
  kelvinPlaying: false,
  lunarSynced: false,
  toggle: () => set((s) => ({ enabled: !s.enabled })),
  setSerrinGauge: (serrinGauge) => set({ serrinGauge, lunarSynced: false }),
  setKelvinSnapshot: (kelvinSnapshot) => set({ kelvinSnapshot, kelvinPlaying: false }),
  toggleKelvinPlaying: () => set((s) => ({ kelvinPlaying: !s.kelvinPlaying })),
  syncToLiveLunarTide: () => {
    const snap = evaluateCelestialSnapshot(new Date(), "tropical");
    set({ serrinGauge: snap.springTideGauge, lunarSynced: true, enabled: true });
  },
}));

/** Evaluate the exact Local Chart invariants for the current Hopf Funnel Math Drive gauge. */
export function evaluateFunnelMath(serrinGauge: number) {
  return evaluateLocalChart({
    ...DEFAULT_LOCAL_CHART,
    serrinGauge: Math.max(-3, Math.min(3, serrinGauge)),
  });
}
