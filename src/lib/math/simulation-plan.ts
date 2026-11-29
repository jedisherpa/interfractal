/** Researcher-reported targets. These records contain no simulated observations. */
export interface SimulationRunTarget {
  readonly id: string;
  readonly label: string;
  readonly reGamma: number;
  readonly nu: number;
}

export const SIMULATION_RUN_TARGETS: readonly SimulationRunTarget[] = Object.freeze([
  Object.freeze({
    id: "amr-re43301",
    label: "ReΓ 43,301 · ν 5×10⁻⁶",
    reGamma: 43_301,
    nu: 5e-6,
  }),
  Object.freeze({
    id: "amr-re86603",
    label: "ReΓ 86,603 · ν 2.5×10⁻⁶",
    reGamma: 86_603,
    nu: 2.5e-6,
  }),
]);

/** Geometric convention for a smooth scalar lift on R⁴ × R, radial in R⁴. */
export const SIMULATION_OPERATOR_CONVENTION = Object.freeze({
  domain: "(y,z) ∈ R⁴ × R, r = |y| ≥ 0; the computational meridian has coordinates (r,z)",
  laplacian: "Δ₅ f = ∂ᵣᵣf + (3/r)∂ᵣf + ∂zz f for r > 0",
  diffusion: "ν Δ₅ in the source-defined reduced scalar equations",
  liftedMeasure: "2π² r³ dr dz for an R⁴-radial scalar integral on R⁵",
  axisLimit: "For a smooth even radial scalar extension, Δ₅f(0,z) = 4∂ᵣᵣf(0,z) + ∂zz f(0,z)",
  fieldQualification: "Which physical or normalized fields obey this operator and axis condition must come from the source equations; the odd mesh map does not assign parity to every field.",
});

export type SimulationStopReason =
  | "not-reported"
  | "in-progress"
  | "viscous-merger"
  | "grid-converged-boundary"
  | "resolution-limit"
  | "interrupted";

export type SimulationConvergenceStatus =
  | "not-evaluated"
  | "study-pending"
  | "not-converged"
  | "converged-to-stated-tolerances";

export const SIMULATION_PLAN = Object.freeze({
  id: "multi-ring-axisymmetric-amr",
  title: "Multi-ring / 2D AMR high-Re axisymmetric Navier–Stokes",
  status: "reported-targets-not-results" as const,
  sourceRecordId: "multi-ring-amr-targets",
  runTargets: SIMULATION_RUN_TARGETS,
  architecture: "Reported upgrade to a multi-focus strictly odd C∞ tensor map with nested two-dimensional adaptive mesh refinement.",
  physicalDissipation: "The reported model uses physical viscosity νΔ₅. No artificial or higher-order viscosity is part of the reported target; numerical truncation and transfer errors still require measurement.",
  mapParity: "Oddness belongs to the declared coordinate-map extension. Each scalar, cylindrical vector component and normalized field needs its own source-defined radial and axial parity.",
  stopTargets: Object.freeze(["viscous-merger", "grid-converged-boundary"] as const),
  stopQualification: "Stopping criteria and convergence tolerances must be supplied with actual runs. A resolution limit is not a grid-converged boundary or a blowup result.",
  dataStatus: "No DNS field snapshots, mesh maps, Jacobians, refinement masks or convergence measurements have been imported." as const,
});

/** References for a future field-data package; the current diagnostic parser does not load them. */
export interface SimulationArtifactReference {
  readonly path: string;
  readonly sha256: string;
  readonly mediaType: string;
}

export type SimulationFieldParity = "even" | "odd" | "none" | "source-unspecified";

export interface SimulationFieldDescriptor {
  readonly id: string;
  readonly meaning: string;
  readonly units: string;
  readonly normalization: string;
  readonly location: "cell-center" | "node" | "radial-face" | "axial-face";
  readonly radialExtensionParity: SimulationFieldParity;
  readonly axialReflectionParity: SimulationFieldParity;
  readonly axisCondition: string;
  readonly values: SimulationArtifactReference;
}

export interface SimulationRefinementLevel {
  readonly id: string;
  readonly level: number;
  readonly parentLevelId: string | null;
  /** Refinement factors in the two computational directions. */
  readonly refinementRatio: readonly [number, number];
  readonly patchLayout: SimulationArtifactReference;
  readonly validCellMask: SimulationArtifactReference;
  /** Marks coarse cells replaced by finer cells, preventing double-counted integrals. */
  readonly coveredCoarseCellMask: SimulationArtifactReference;
  readonly ghostCellMask: SimulationArtifactReference;
}

export interface SimulationMeshManifest {
  readonly id: string;
  readonly time: number;
  readonly topology: "tensor-product-map-with-nested-amr";
  readonly mapRevision: string;
  readonly mapDefinition: SimulationArtifactReference;
  readonly mapParameters: SimulationArtifactReference;
  readonly computationalCoordinates: SimulationArtifactReference;
  readonly physicalCoordinates: SimulationArtifactReference;
  readonly jacobian: SimulationArtifactReference;
  readonly inverseJacobian: SimulationArtifactReference;
  readonly mapTimeDerivative: SimulationArtifactReference | null;
  readonly quadratureWeights: SimulationArtifactReference;
  /** Positive minima of R_ξ and Z_η in the increasing tensor-map convention. */
  readonly minimumRadialJacobian: number;
  readonly minimumAxialJacobian: number;
  readonly minimumJacobianDeterminant: number;
  readonly levels: readonly SimulationRefinementLevel[];
  readonly prolongationRestrictionDefinition: SimulationArtifactReference;
}

export interface SimulationFieldSnapshotManifest {
  readonly id: string;
  readonly runId: string;
  readonly sourceRevision: string;
  readonly time: number;
  readonly timeUnits: string;
  readonly normalization: string;
  readonly initialConditions: SimulationArtifactReference;
  readonly boundaryConditions: SimulationArtifactReference;
  readonly mesh: SimulationMeshManifest;
  readonly fields: readonly SimulationFieldDescriptor[];
}

export interface SimulationResolutionCase {
  readonly runId: string;
  readonly spatialResolution: string;
  readonly temporalResolution: string;
  readonly mapRevision: string;
  readonly refinementPolicyRevision: string;
  readonly initialConditionHash: string;
  readonly boundaryConditionHash: string;
  readonly finalResolvedTime: number;
  readonly diagnostics: SimulationArtifactReference;
}

export interface SimulationConvergenceCriterion {
  readonly diagnostic: string;
  readonly units: string;
  readonly absoluteTolerance: number | null;
  readonly relativeTolerance: number | null;
  readonly observedResolutionDifferences: SimulationArtifactReference;
}

export interface SimulationConvergenceReport {
  readonly status: SimulationConvergenceStatus;
  readonly comparisonScope: string;
  readonly cases: readonly SimulationResolutionCase[];
  readonly criteria: readonly SimulationConvergenceCriterion[];
  readonly diagnosticDefinitions: SimulationArtifactReference;
  readonly limitations: readonly string[];
}

export interface SimulationTerminationReport {
  readonly runId: string;
  readonly reason: SimulationStopReason;
  readonly criterion: string;
  readonly lastResolvedTime: number;
  readonly evidence: readonly SimulationArtifactReference[];
  readonly convergence: SimulationConvergenceReport;
}
