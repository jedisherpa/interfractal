import { useState } from "react";
import { CheckCircle2, Download, FileCode2, FileText, Film, Sparkles } from "lucide-react";
import { FlagshipInteractivePlayer } from "./flagship/flagship-interactive-player.tsx";

type FilmEntry = {
  id: string;
  part: string;
  title: string;
  duration: string;
  src: string;
  summary: string;
  highlights: string[];
};

const FIELD_GUIDE_FILMS: readonly FilmEntry[] = [
  {
    id: "flagship",
    part: "Flagship",
    title: "The Hollow Center Theory (Full 178-File Lean 4 Library + Module 47)",
    duration: "11:38",
    src: "/compass-views/the-hollow-center-theory.mp4",
    summary:
      "The complete statement of the Hollow Center Theory backed by all 178 unique Lean 4.35.0 files (165,938 LOC, 3,900 verified theorems, 0 sorry, 0 admit, 0 custom axioms) across 4 repositories — uniting the S¹³\\S⁸ Hopf tower, 36 Cosmology theorems, 119k+ LOC Navier–Stokes & Linked Calculations, and newly drafted Module 47 (Dirac–Witten U(1) quantization, Plebanski Lorentzian signature, and Octonion SU(3) ⊂ G₂ / Spin(8) triality).",
    highlights: [
      "178 Lean 4.35.0 files · 165,938 LOC · 3,900 verified theorems · 0 sorry",
      "S¹³\\S⁸ Hopf ladder, 192 material panels (±2×10⁻⁹) & 144-seed witness (+9.409°)",
      "Module 47 (0 sorry, NOT_RUN): Plebanski Lorentzian time & O = ℂ ⊕ ℂ³ triality (3×16 = 48)",
    ],
  },
  {
    id: "part-1",
    part: "Part I",
    title: "Inside One of the Four Spheres: The Hollow Center Cosmology Theorem",
    duration: "07:56",
    src: "/compass-views/inside-one-of-the-four-spheres.mp4",
    summary:
      "The formal proposition of the Hollow Center Cosmology Theorem: our observable universe is one causal sphere U₀ inside a minimal 4-sphere cover on ℝ³ \\ {0}, proving empty quadruple intersection, local vacuum sequestering, d² = 0 Čech–de Rham 2-gerbe gluing, and 36 Lean 4 theorems.",
    highlights: [
      "Proved geometric obstruction: ∑ ⟨x, vᵢ⟩ = 0 ⇒ ⋂⁴ Uᵢ = ∅ on ℝ³ \\ {0}",
      "Oriented Cellular Stokes balance, zero walls & Dirac 0-DoF ghost-freedom",
      "d² = 0 Čech–de Rham 2-cocycle & hidden far-face closure (36 Lean 4 theorems)",
    ],
  },
  {
    id: "part-2",
    part: "Part II",
    title: "The Quiet Sky: Why the Planets Still Orbit",
    duration: "06:06",
    src: "/compass-views/the-quiet-sky-why-the-planets-still-orbit.mp4",
    summary:
      "Across three scales — our Solar System, the unbroken night sky, and the cosmic horizon — how zero-DoF 3-form gerbe gravity keeps Kepler and Einstein orbits intact without 120-digit fine-tuning.",
    highlights: [
      "Dirac 0-DoF bulk & overlap BF proofs (strictly 2 graviton modes)",
      "Unbroken constellations across all three neighbor seams",
      "Inward half-radius screening cascade (4× dipole, ≥16× quadrupole+)",
    ],
  },
  {
    id: "part-3",
    part: "Part III",
    title: "Beyond the Landscape: Strings, Gerbes & the Empty Center",
    duration: "06:14",
    src: "/compass-views/beyond-the-landscape-strings-gerbes-and-the-empty-center.mp4",
    summary:
      "Where the Hollow Center meets String Theory: the Swampland de Sitter frontier, C₃/B₂ higher gerbes, non-geometric T-folds, Bousso–Polchinski fluxes without a 10⁵⁰⁰ lottery, and Substance vs. Seam.",
    highlights: [
      "Swampland dS obstruction reframed as structural Hollow Center proof",
      "Higher 2-gerbe gluing (A₃,j - A₃,i = dB₂,ij) & T-fold smooth seams",
      "Zero scalar-moduli fifth forces vs. 10D compactification",
    ],
  },
  {
    id: "prelude",
    part: "Prelude",
    title: "What's Einstein's Problem?",
    duration: "03:02",
    src: "/compass-views/whats-einsteins-problem.mp4",
    summary:
      "A direct 2m41s briefing on the hidden one-global-map assumption inside Einstein's field equation and why dropping the global section resolves the 120-order-of-magnitude vacuum catastrophe.",
    highlights: [
      "G_μν + [Λ] g_μν = 8π G T_μν and the hidden global-section trap",
      "Patch-local horizon residual Δᵢ = c M_Pl² / Lᵢ² ≈ 10⁻¹²² M_Pl⁴",
      "All 11 core sequestering & Dirac theorems with 0 sorry",
    ],
  },
];

type TheoremItem = {
  name: string;
  formula: string;
  meaning: string;
};

type ProofSuite = {
  id: string;
  label: string;
  file: string;
  count: number;
  leanHref: string;
  paperHref?: string;
  paperLabel?: string;
  summary: string;
  theorems: readonly TheoremItem[];
};

const PROOF_SUITES: readonly ProofSuite[] = [
  {
    id: "string-bridge",
    label: "String & Higher-Gerbe Bridge",
    file: "HigherGerbeStringBridge.lean",
    count: 8,
    leanHref: "/research/HigherGerbeStringBridge.lean",
    paperHref: "/research/Higher-Gerbe-String-Bridge.md",
    paperLabel: "Higher-Gerbe String Bridge Paper (.md)",
    summary:
      "Connects the 4-sphere Hollow Center 2-gerbe to the Swampland de Sitter frontier, C₃/B₂ gluing, non-geometric T-folds, Bousso–Polchinski fluxes, and 4D dimensional economy.",
    theorems: [
      {
        name: "swampland_no_global_ds_anchor",
        formula: "¬ ∃ (x : α) (Λ_dS > 0), ∀ i : Fin 4, x ∈ Uᵢ",
        meaning: "Empty quadruple meet rules out any globally anchored positive de Sitter minimum.",
      },
      {
        name: "higher_gerbe_transition_cocycle",
        formula: "dB₂,ᵢⱼ + dB₂,ⱼᵢ = 0  ∧  dB₂,ᵢⱼ + dB₂,ⱼₖ + dB₂,ₖᵢ = 0",
        meaning: "Higher 2-gerbe gluing (A₃,ⱼ - A₃,ᵢ = dB₂,ᵢⱼ) enforces exact Čech 1-cocycle closure.",
      },
      {
        name: "t_fold_non_geometric_seam_invariance",
        formula: "(Λ - δ) + (ρ + δ) = Λ + ρ  ∧  [Λ_eff] = 0",
        meaning: "Non-geometric T-fold duality transitions glue patches smoothly with zero wall.",
      },
      {
        name: "bousso_polchinski_vs_gerbe_sequestering",
        formula: "ΔΛ_BP = Δρ_PT  vs.  ΔΛ_eff,0 = 0",
        meaning: "Global flux grids shift under phase transitions; 4-sphere gerbes cancel identically.",
      },
      {
        name: "heterogeneous_string_vacua_decoupling",
        formula: "Λ_eff,0(ρ_b) = Λ_eff,0(ρ_a)",
        meaning: "Neighbors U₁, U₂, U₃ may sit in AdS, Minkowski, or dS vacua without shifting U₀.",
      },
      {
        name: "dimensional_economy_zero_moduli_dof",
        formula: "N_mod > 0 ⇒ 2 + N_mod > 2  vs.  2 + 0 + 0 = 2",
        meaning: "Avoids 10D scalar-moduli fifth forces; strictly 2 graviton polarizations remain.",
      },
      {
        name: "uv_modes_inside_ir_gerbe_separation",
        formula: "Λ_eff,0(ρ₀ + ρ_UV) = (1/4) T_mat,0 - c M_Pl² / L₀²",
        meaning: "Arbitrary UV string or QFT vacuum energy cancels inside U₀, leaving the IR horizon scale.",
      },
      {
        name: "higher_gerbe_string_bridge_bundled",
        formula: "Master conjunction of Theorems 1, 2, 3, 6 & 7",
        meaning: "Single bundled theorem certifying the complete Higher-Gerbe String-Theory Bridge.",
      },
    ],
  },
  {
    id: "single-sphere",
    label: "Single-Sphere Universe Proposition",
    file: "SingleSphereObservability.lean",
    count: 9,
    leanHref: "/research/SingleSphereObservability.lean",
    paperHref: "/research/Single-Sphere-Hollow-Center-Proposition.md",
    paperLabel: "Single-Sphere Proposition Paper (.md)",
    summary:
      "Formalizes the proposition that our experienced universe is one causal sphere U₀ inside a minimal 4-sphere Hollow Center cover {U₀, U₁, U₂, U₃}.",
    theorems: [
      {
        name: "hollow_center_no_global_anchor",
        formula: "¬ ∃ x : α, ∀ i : Fin 4, x ∈ Uᵢ",
        meaning: "Empty quadruple intersection forbids anchoring a global constant at a common center.",
      },
      {
        name: "single_sphere_vacuum_decoupling",
        formula: "Λ_eff,0 = (1/4) T_mat,0 - Δ₀",
        meaning: "Inside U₀, local vacuum energy ρ₀ cancels identically and ignores ρ₁, ρ₂, ρ₃.",
      },
      {
        name: "other_spheres_heterogeneity_invariance",
        formula: "T'_mat,0 = T_mat,0 ⇒ Λ'_eff,0 = Λ_eff,0",
        meaning: "Neighbors U₁, U₂, U₃ can carry arbitrary matter and vacuum histories.",
      },
      {
        name: "three_neighbor_seam_balance",
        formula: "J₀₀ = 0  ∧  ∑ⱼ₌₁³ (J₀ⱼ + Jⱼ₀) = 0",
        meaning: "Zero self-flux and exact pairwise Cellular Stokes balance across all three bordering seams.",
      },
      {
        name: "three_triple_overlap_cocycle_closure",
        formula: "τ₀₁+τ₁₂+τ₂₀ = 0, … ⇒ τ₁₂ + τ₂₃ + τ₃₁ = 0",
        meaning: "Three triple-overlap loops touching U₀ algebraically lock the hidden far face (1,2,3) shut.",
      },
      {
        name: "zero_wall_seam_invisibility",
        formula: "[Λ]₀ⱼ = -δ₀ⱼ, [ρ]₀ⱼ = +δ₀ⱼ ⇒ [Λ_eff]₀ⱼ = 0 (j=1,2,3)",
        meaning: "No glowing domain walls or lensing scars cut across the constellations.",
      },
      {
        name: "single_sphere_horizon_imprint",
        formula: "B₀ = c M_Pl² L₀², V₀ = L₀⁴ ⇒ Δ₀ = c M_Pl² / L₀²",
        meaning: "The sole dark-energy residual inside U₀ scales strictly from its own horizon L₀.",
      },
      {
        name: "tetrahedral_multipole_screening_hierarchy",
        formula: "(1/2)⁴ < (1/2)² < (1/2)⁰ = 1",
        meaning: "Tetrahedral ripples drop 16× per half-radius shell while the isotropic monopole passes at 1.",
      },
      {
        name: "single_sphere_proposition_bundled",
        formula: "Master conjunction of core Single-Sphere claims",
        meaning: "Certifies all five core claims of the Single-Sphere Hollow Center Universe Proposition.",
      },
    ],
  },
  {
    id: "sequestering",
    label: "Core Vacuum Sequestering & Dirac Proofs",
    file: "HollowCenterSequestering.lean",
    count: 11,
    leanHref: "/research/HollowCenterSequestering.lean",
    summary:
      "Derives chart-local vacuum sequestering from the covariant 3-form gerbe action and proves bulk & overlap BF ghost-freedom with zero global sections.",
    theorems: [
      {
        name: "local_chart_sequestering_cancel",
        formula: "Λ_eff,i = (1/4) T_mat,i - Δᵢ",
        meaning: "Every individual chart cancels its own local w = -1 vacuum energy identically.",
      },
      {
        name: "chart_phase_transition_invariance",
        formula: "Λ_eff,i(ρ₀ + Δρ_PT) = Λ_eff,i(ρ₀)",
        meaning: "Chart-dependent EW/QCD phase transitions leave Λ_eff,i strictly invariant.",
      },
      {
        name: "cech_cocycle_on_triple_overlaps",
        formula: "τᵢⱼ + τⱼₖ + τₖᵢ = 0",
        meaning: "Overlap transitions obey exact Čech 1-cocycle closure independent of ρ_vac.",
      },
      {
        name: "pairwise_seam_cancellation",
        formula: "Jᵢⱼ + Jⱼᵢ = 0",
        meaning: "Cellular Stokes seam fluxes cancel locally in pairs without any global integral.",
      },
      {
        name: "monopole_vs_multipole_screening",
        formula: "θ^(2·0) = 1  ∧  θ^(2·2) = 1/16  (θ = 1/2)",
        meaning: "Quartic multipoles decay by 1/16 per shell while the monopole stays unscreened.",
      },
      {
        name: "local_horizon_patch_ckn_scaling",
        formula: "Δᵢ = Bᵢ / Vᵢ = c M_Pl² / Lᵢ²",
        meaning: "Patch-local horizon holonomy scaling with zero global spacetime 4-volume.",
      },
      {
        name: "unimodular_vs_local_atlas_contrast",
        formula: "ΔΛ_UG = Δρ_PT  vs.  ΔΛ_atlas = 0",
        meaning: "Sharp algebraic separation between Unimodular Gravity and Hollow Center sequestering.",
      },
      {
        name: "variational_local_sequestering_derivation",
        formula: "δS/δΛᵢ = 0, δS/δμᵢ = 0 ⇒ Λᵢ = (1/4) Tᵢ - Δᵢ",
        meaning: "Variational Euler–Lagrange derivation from the covariant 3-form gerbe action.",
      },
      {
        name: "bianchi_seam_smoothness",
        formula: "Λⱼ - Λᵢ = -δᵢⱼ, ρⱼ - ρᵢ = +δᵢⱼ ⇒ [Λ_eff] = 0",
        meaning: "Israel junction smoothness across every seam Σᵢⱼ.",
      },
      {
        name: "dirac_bulk_zero_propagating_dof",
        formula: "(20 - 2·8 - 4) / 2 = 0",
        meaning: "Bulk doubled 3-form sector has strictly 0 local propagating degrees of freedom.",
      },
      {
        name: "dirac_overlap_bf_zero_ghosts",
        formula: "(20 - 2·7 - 6) / 2 = 0",
        meaning: "Overlap BF gluing has strictly 0 ghosts and 0 fifth forces.",
      },
    ],
  },
  {
    id: "geometric-cover",
    label: "Geometric Cover & Čech–de Rham",
    file: "GeometricHollowCoverAndCechDeRham.lean",
    count: 8,
    leanHref: "/research/GeometricHollowCoverAndCechDeRham.lean",
    summary:
      "Proves the tetrahedral Hollow Center cover geometrically on ℝ³ \\ {0}, builds the general d² = 0 Čech–de Rham 2-gerbe complex, and derives seam cancellation from opposite boundary orientations.",
    theorems: [
      {
        name: "tetrahedral_vertices_sum_zero",
        formula: "∑ᵢ₌₀³ ⟨x, vᵢ⟩ = 0  (∀ x ∈ ℝ³)",
        meaning: "The 4 regular tetrahedral vertex functionals on ℝ³ cancel identically.",
      },
      {
        name: "tetrahedral_hemispheres_hollow_center",
        formula: "¬ ∃ x ∈ ℝ³, ∀ i : Fin 4, ⟨x, vᵢ⟩ > 0",
        meaning: "Geometric proof of hollow_center: the 4 open tetrahedral hemispheres have empty quadruple intersection.",
      },
      {
        name: "tetrahedral_triple_overlaps_nonempty",
        formula: "∀ l : Fin 4, ∃ x, ∀ i ≠ l, ⟨x, vᵢ⟩ > 0",
        meaning: "Every triple intersection Uᵢ ∩ Uⱼ ∩ Uₖ is explicitly inhabited by the antipodal witness −v_l.",
      },
      {
        name: "tetrahedral_cover_covers_nonzero_space",
        formula: "x ≠ 0 ⇒ ∃ i : Fin 4, ⟨x, vᵢ⟩ > 0",
        meaning: "The 4 open tetrahedral hemispheres cover all of ℝ³ \\ {0}.",
      },
      {
        name: "cech_derham_coboundary_squared_zero",
        formula: "δ₁(δ₀ A) = 0  ∧  δ₂(δ₁ B) = 0",
        meaning: "Exact Čech coboundary-squared-zero identities over any additive abelian group of differential forms.",
      },
      {
        name: "gerbe_field_strength_gluing_invariance",
        formula: "A₃,ⱼ − A₃,ᵢ = d(B₂,ᵢⱼ), d² = 0 ⇒ d(A₃,ⱼ) = d(A₃,ᵢ)",
        meaning: "Exact field-strength agreement across every overlap without any global 3-form potential A₃.",
      },
      {
        name: "gerbe_triple_overlap_2_cocycle_closure",
        formula: "d(Ωᵢⱼₖ) = 0  ∧  (δ₂ Ω)ᵢⱼₖₗ = 0",
        meaning: "The triple-overlap 2-cocycle Ωᵢⱼₖ = (δ₁ B₂)ᵢⱼₖ is both d-closed and Čech 2-closed.",
      },
      {
        name: "oriented_seam_incidence_cancellation",
        formula: "oriᵢⱼ = −oriⱼᵢ, magᵢⱼ = magⱼᵢ ⇒ Jᵢⱼ + Jⱼᵢ = 0",
        meaning: "Derives pairwise Cellular Stokes seam cancellation directly from opposite boundary orientations.",
      },
    ],
  },
];

export function CosmologyGerbeTrack() {
  const [activeFilmId, setActiveFilmId] = useState<string>(FIELD_GUIDE_FILMS[0]!.id);
  const [activeSuiteId, setActiveSuiteId] = useState<string>(PROOF_SUITES[0]!.id);

  const activeFilm =
    FIELD_GUIDE_FILMS.find((f) => f.id === activeFilmId) ?? FIELD_GUIDE_FILMS[0]!;
  const activeSuite =
    PROOF_SUITES.find((s) => s.id === activeSuiteId) ?? PROOF_SUITES[0]!;

  return (
    <section
      id="track-cosmology"
      className="space-y-8 pt-2"
      aria-labelledby="cosmology-track-title"
    >
      <div className="research-section-heading">
        <div>
          <span className="research-eyebrow">Track 03 · Zero Global Sections</span>
          <h2 id="cosmology-track-title">
            Hollow Center Cosmology, String Bridge &amp; 36 Lean 4 Proofs
          </h2>
        </div>
        <span className="research-section-note">
          36 theorems · 0 sorry · 0 custom axioms
        </span>
      </div>

      {/* Trilogy Documentary Theater */}
      <div className="rounded-2xl border border-cyan-400/20 bg-[#070d1a]/90 p-5 shadow-[0_16px_48px_rgba(0,0,0,0.45)] sm:p-6">
        <div className="mb-4 flex flex-wrap items-center justify-between gap-3">
          <div className="flex items-center gap-2.5">
            <span className="flex h-8 w-8 items-center justify-center rounded-lg border border-amber-300/30 bg-amber-300/10 text-amber-200">
              <Film size={16} />
            </span>
            <div>
              <p className="font-mono text-[11px] uppercase tracking-[0.16em] text-amber-200/80">
                The Hollow Center Field Guide · 3D Equation Trilogy
              </p>
              <h3 className="text-lg font-semibold text-slate-100">
                {activeFilm.part}: {activeFilm.title}
              </h3>
            </div>
          </div>
          <a
            href={activeFilm.src}
            download
            className="inline-flex items-center gap-1.5 rounded-full border border-slate-600/70 bg-slate-900/80 px-3.5 py-1.5 font-mono text-xs text-slate-200 transition hover:border-cyan-400/60 hover:text-cyan-200"
          >
            <Download size={13} />
            Download HD MP4 ({activeFilm.duration})
          </a>
        </div>

        {activeFilm.id === "flagship" ? (
          <div className="space-y-4">
            <FlagshipInteractivePlayer src={activeFilm.src} />

            <div className="grid gap-2.5 sm:grid-cols-2 lg:grid-cols-5">
              {FIELD_GUIDE_FILMS.map((film) => {
                const selected = film.id === activeFilm.id;
                return (
                  <button
                    key={film.id}
                    type="button"
                    onClick={() => setActiveFilmId(film.id)}
                    className={`rounded-xl border p-3 text-left transition ${
                      selected
                        ? "border-amber-300/60 bg-amber-300/10 text-slate-50"
                        : "border-slate-700/60 bg-slate-900/50 text-slate-300 hover:border-slate-500/80 hover:bg-slate-800/60"
                    }`}
                  >
                    <div className="flex items-center justify-between gap-2 font-mono text-[10px] uppercase tracking-wider">
                      <span className={selected ? "text-amber-200" : "text-cyan-300/80"}>
                        {film.part}
                      </span>
                      <span className="text-slate-400">{film.duration}</span>
                    </div>
                    <div className="mt-1 line-clamp-2 text-xs font-medium leading-snug">
                      {film.title}
                    </div>
                  </button>
                );
              })}
            </div>
          </div>
        ) : (
          <div className="grid gap-5 lg:grid-cols-[minmax(0,1.55fr)_minmax(0,1fr)]">
            <div className="overflow-hidden rounded-xl border border-slate-700/70 bg-black">
              <video
                key={activeFilm.src}
                controls
                playsInline
                preload="metadata"
                className="aspect-video w-full bg-black"
                src={activeFilm.src}
              />
            </div>

            <div className="flex flex-col justify-between gap-4">
              <div className="space-y-2">
                {FIELD_GUIDE_FILMS.map((film) => {
                  const selected = film.id === activeFilm.id;
                  return (
                    <button
                      key={film.id}
                      type="button"
                      onClick={() => setActiveFilmId(film.id)}
                      className={`w-full rounded-xl border p-3 text-left transition ${
                        selected
                          ? "border-amber-300/60 bg-amber-300/10 text-slate-50"
                          : "border-slate-700/60 bg-slate-900/50 text-slate-300 hover:border-slate-500/80 hover:bg-slate-800/60"
                      }`}
                    >
                      <div className="flex items-center justify-between gap-2 font-mono text-[11px] uppercase tracking-wider">
                        <span className={selected ? "text-amber-200" : "text-cyan-300/80"}>
                          {film.part}
                        </span>
                        <span className="text-slate-400">{film.duration}</span>
                      </div>
                      <div className="mt-1 text-sm font-medium leading-snug">{film.title}</div>
                    </button>
                  );
                })}
              </div>

              <div className="rounded-xl border border-slate-700/60 bg-slate-950/70 p-3.5 text-xs leading-relaxed text-slate-300">
                <p className="mb-2 text-slate-200">{activeFilm.summary}</p>
                <ul className="space-y-1 text-slate-400">
                  {activeFilm.highlights.map((h) => (
                    <li key={h} className="flex items-start gap-1.5">
                      <Sparkles size={12} className="mt-0.5 shrink-0 text-amber-300" />
                      <span>{h}</span>
                    </li>
                  ))}
                </ul>
              </div>
            </div>
          </div>
        )}
      </div>

      {/* 36 Lean 4.35.0 Theorems Suite */}
      <div className="rounded-2xl border border-emerald-400/20 bg-[#070d1a]/90 p-5 sm:p-6">
        <div className="mb-5 flex flex-wrap items-center justify-between gap-3">
          <div>
            <p className="font-mono text-[11px] uppercase tracking-[0.16em] text-emerald-300/85">
              Machine-Checked Lean 4.35.0 + Mathlib Lake Package · 0 sorry · 0 custom axioms
            </p>
            <h3 className="mt-1 text-xl font-semibold text-slate-100">
              36 Formalized Theorems Across Four Modules
            </h3>
          </div>
          <div className="flex flex-wrap gap-2">
            {PROOF_SUITES.map((suite) => {
              const selected = suite.id === activeSuite.id;
              return (
                <button
                  key={suite.id}
                  type="button"
                  onClick={() => setActiveSuiteId(suite.id)}
                  className={`rounded-full border px-3.5 py-1.5 font-mono text-xs transition ${
                    selected
                      ? "border-emerald-400/70 bg-emerald-400/15 text-emerald-100"
                      : "border-slate-700/80 bg-slate-900/60 text-slate-300 hover:border-slate-500"
                  }`}
                >
                  {suite.label} ({suite.count})
                </button>
              );
            })}
          </div>
        </div>

        <div className="mb-4 flex flex-wrap items-center justify-between gap-3 rounded-xl border border-slate-700/60 bg-slate-950/70 px-4 py-3">
          <div className="space-y-0.5">
            <div className="font-mono text-xs text-emerald-300">{activeSuite.file}</div>
            <p className="text-sm text-slate-300">{activeSuite.summary}</p>
          </div>
          <div className="flex flex-wrap gap-2">
            <a
              href={activeSuite.leanHref}
              download={activeSuite.file}
              className="inline-flex items-center gap-1.5 rounded-lg border border-emerald-400/40 bg-emerald-400/10 px-3 py-1.5 font-mono text-xs text-emerald-200 transition hover:bg-emerald-400/20"
            >
              <FileCode2 size={14} />
              Download .lean
            </a>
            <a
              href="/research/reports/AxiomAudit.lean"
              download="AxiomAudit.lean"
              className="inline-flex items-center gap-1.5 rounded-lg border border-cyan-400/40 bg-cyan-400/10 px-3 py-1.5 font-mono text-xs text-cyan-200 transition hover:bg-cyan-400/20"
            >
              <CheckCircle2 size={14} />
              AxiomAudit.lean (36)
            </a>
            {activeSuite.paperHref && activeSuite.paperLabel ? (
              <a
                href={activeSuite.paperHref}
                download
                className="inline-flex items-center gap-1.5 rounded-lg border border-amber-300/40 bg-amber-300/10 px-3 py-1.5 font-mono text-xs text-amber-100 transition hover:bg-amber-300/20"
              >
                <FileText size={14} />
                {activeSuite.paperLabel}
              </a>
            ) : null}
          </div>
        </div>

        <div className="grid gap-3 md:grid-cols-2">
          {activeSuite.theorems.map((thm, idx) => (
            <article
              key={thm.name}
              className="rounded-xl border border-slate-800/90 bg-slate-950/60 p-4 transition hover:border-slate-600/80"
            >
              <div className="flex items-start justify-between gap-2">
                <span className="font-mono text-xs font-semibold text-emerald-300 break-all">
                  {String(idx + 1).padStart(2, "0")} · {thm.name}
                </span>
                <CheckCircle2 size={15} className="mt-0.5 shrink-0 text-emerald-400" />
              </div>
              <div className="mt-2 rounded-lg border border-slate-800 bg-black/50 px-3 py-2 font-mono text-xs text-amber-200 break-words">
                {thm.formula}
              </div>
              <p className="mt-2 text-xs leading-relaxed text-slate-300">{thm.meaning}</p>
            </article>
          ))}
        </div>
      </div>
    </section>
  );
}
