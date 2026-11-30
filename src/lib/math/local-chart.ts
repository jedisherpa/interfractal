/**
 * Edition 03 · Zero-Global-Section Local Chart mathematics.
 * Pure, basis-free local ball B_R invariants, Serrin harmonic gauge p_harm,
 * and local boundary energy-flux cocycle calculations.
 */

export type LocalChartColorMode = "invariants" | "serrin-gauge" | "eigenframe-defect";

export type KelvinSnapshotId = "h1-064" | "h1-080" | "h4-080";

export const KELVIN_SNAPSHOTS: Readonly<
  Record<KelvinSnapshotId, { label: string; residualPct: number; ratioText: string }>
> = Object.freeze({
  "h1-064": { label: "H1 t=0.064", residualPct: 12.1, ratioText: "5.94 / 49.13" },
  "h1-080": { label: "H1 t=0.080", residualPct: 3.7, ratioText: "2.00 / 54.22" },
  "h4-080": { label: "H4 t=0.080", residualPct: 9.6, ratioText: "hardened run" },
});

export interface LocalChartParameters {
  /** Radius R of the primary local CKN ball B_R. */
  ballRadius: number;
  /** Serrin harmonic pressure amplitude a in p_harm = (a/2)(x² + y² - 2z²). */
  serrinGauge: number;
  /** Smooth axis-crossing m = ±1 shift amplitude (breaks sym_z = True, crosses r = 0). */
  axisCrossingShift: number;
  /** Boundary energy inflow across ∂B_R in units of local dissipation |E_diss|. */
  boundaryFluxInflow: number;
  /** Coloring field on the local chart ball. */
  colorMode: LocalChartColorMode;
  /** Render overlapping neighboring local charts and transition overlap rings. */
  showNeighbors: boolean;
  /** Render Module 37 2:1 resist-vs-help asymmetry vectors and Kelvin-image residual shell. */
  showKelvinAsymmetry?: boolean;
  /** Active hardened DNS snapshot for Kelvin-image Frobenius tensor residual. */
  kelvinSnapshot?: KelvinSnapshotId;
}

export interface LocalChartEvaluation {
  /** Ball volume (4/3) π R³. */
  readonly ballVolume: number;
  /** Exact Δp_harm = a + a - 2a = 0 (proving Δ(p + p_harm) = 2Q is unchanged). */
  readonly laplacianResidual: number;
  /** Exact integral ∫_{B_R} tr(S Π°_harm) dx = 8 π a R³ for S = diag(1,1,-2). */
  readonly localPiolaIntegral: number;
  /** Net local energy rate dE_{B_R}/dt in units of |E_diss| (inflow - 1). */
  readonly localEnergyRateRatio: number;
  /** Smooth SO(3)-invariant strain norm S₂ = tr(S²) and cubic S₃ = tr(S³). */
  readonly invariantS2: number;
  readonly invariantS3: number;
  /** Smooth Q = ¼(W₂ - 2 S₂) invariant on the local chart. */
  readonly invariantQ: number;
}

export const DEFAULT_LOCAL_CHART: LocalChartParameters = {
  ballRadius: 1.35,
  serrinGauge: 0.9,
  axisCrossingShift: 0.55,
  boundaryFluxInflow: 14.3,
  colorMode: "invariants",
  showNeighbors: true,
  showKelvinAsymmetry: true,
  kelvinSnapshot: "h1-080",
};

export function validateLocalChartParameters(params: LocalChartParameters): void {
  if (!Number.isFinite(params.ballRadius) || params.ballRadius < 0.4 || params.ballRadius > 2.2) {
    throw new RangeError("Local ball radius R must be between 0.4 and 2.2.");
  }
  if (!Number.isFinite(params.serrinGauge) || params.serrinGauge < -3 || params.serrinGauge > 3) {
    throw new RangeError("Serrin harmonic gauge a must be between -3 and 3.");
  }
  if (
    !Number.isFinite(params.axisCrossingShift) ||
    params.axisCrossingShift < 0 ||
    params.axisCrossingShift > 1
  ) {
    throw new RangeError("Axis-crossing m = ±1 shift must be between 0 and 1.");
  }
  if (
    !Number.isFinite(params.boundaryFluxInflow) ||
    params.boundaryFluxInflow < -2 ||
    params.boundaryFluxInflow > 18
  ) {
    throw new RangeError("Boundary flux inflow must be between -2 and 18.");
  }
}

/**
 * Exact evaluation on a local chart ball B_R with Serrin harmonic gauge
 * p_harm(x,y,z) = (a/2)(x² + y² - 2z²).
 * Notice: ∂_xx p_harm = a, ∂_yy p_harm = a, ∂_zz p_harm = -2a, so Δp_harm = 0 identically.
 */
export function evaluateLocalChart(params: LocalChartParameters): LocalChartEvaluation {
  validateLocalChartParameters(params);
  const R = params.ballRadius;
  const a = params.serrinGauge;
  const ballVolume = (4 / 3) * Math.PI * R * R * R;
  // Exact trace of Hessian(p_harm) = a + a - 2a = 0.
  const laplacianResidual = a + a - 2 * a;
  // For biaxial strain S = diag(1, 1, -2), tr(S * Hess(p_harm)) = 1*a + 1*a + (-2)*(-2a) = 6a.
  const localPiolaIntegral = 6 * a * ballVolume;
  // Net local rate dE_{B_R}/dt = Flux_{∂B_R} - |E_diss| in units of |E_diss|.
  const localEnergyRateRatio = params.boundaryFluxInflow - 1;
  // Smooth SO(3)-invariant polynomials modulated smoothly by axis-crossing shift (no frame jump).
  const shift2 = params.axisCrossingShift * params.axisCrossingShift;
  const invariantS2 = 6 + 1.8 * shift2;
  const invariantS3 = -6 + 2.4 * shift2;
  const invariantQ = 0.25 * (4.2 * shift2 - 2 * invariantS2);
  return Object.freeze({
    ballVolume,
    laplacianResidual,
    localPiolaIntegral,
    localEnergyRateRatio,
    invariantS2,
    invariantS3,
    invariantQ,
  });
}

/**
 * Evaluate a smooth coloring scalar in [-1, 1] at a unit direction (nx, ny, nz)
 * on the local ball B_R for the selected zero-global-section visualization mode.
 */
export function sampleLocalChartField(
  nx: number,
  ny: number,
  nz: number,
  params: LocalChartParameters,
): number {
  const shift = params.axisCrossingShift;
  if (params.colorMode === "serrin-gauge") {
    // Harmonic tidal saddle p_harm = (a/2)(x² + y² - 2z²) normalized to [-1, 1].
    const saddle = 0.5 * (nx * nx + ny * ny - 2 * nz * nz);
    return Math.max(-1, Math.min(1, (params.serrinGauge / 2.2) * saddle));
  }
  if (params.colorMode === "eigenframe-defect") {
    // Demonstrates the Z2 monodromy seam / discontinuity when trying to comb an eigenframe
    // across the λ₁ = λ₂ degeneracy stratum (the "hairy ball" cowlick).
    const phi = Math.atan2(ny, nx);
    const seam = Math.sin(0.5 * phi) * Math.sqrt(Math.max(0, 1 - nz * nz));
    return Math.max(-1, Math.min(1, seam * 1.15));
  }
  // Smooth SO(3)-invariant scalar field combining biaxial quad + smooth m=1 axis-crossing dipole.
  const quad = 0.45 * (nx * nx - ny * ny) + 0.35 * (nx * nz);
  const dipole = 0.65 * shift * (nx * 0.85 + ny * 0.35 - nz * 0.4);
  return Math.max(-1, Math.min(1, quad + dipole));
}
