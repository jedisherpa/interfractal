# Interfractal: mathematical alignment and implementation plan

**Prepared:** 29 November 2026
**Purpose:** evolve the existing 3D environment into a faithful, inspectable demonstration of the specified mathematical structure.
**Revision 2:** incorporates Paul's Module 30 / H3-NearAxis progress report. The target baseline is his reported 31-module / 322-declaration Lean 4.35.0 run; the accessible source mirror remains at the preceding 30 / 316 snapshot. The remaining handoff is importing the newer exact definitions, declarations, receipts, and analytical synthesis into the evaluator.

## 1. Design decision

Make the full mathematical state authoritative. Derive geometry, selection, transport, time accumulation, and numerical readouts from that state. Use the 3D environment to show coordinated slices, projections, and local charts of it.

The existing names, five-shell arrangement, radii, rotation rates, mirror treatment, and narrative hierarchy are freely replaceable. The user's current instruction releases those design constraints. Keep useful rendering and interaction components where they serve the mathematics.

A reasonable demonstration has three obligations:

1. **Faithful representation:** the user can identify the mathematical object, the map that displays it, and the information hidden by that map.
2. **Faithful calculation:** measures, operators, optimization, and time integration use the original mathematical state and source conventions.
3. **Traceable claims:** every asserted identity or bound has a definition, scope, and evidence appropriate to its claim.

This supports a strong interactive demonstration before the entire analytical argument is rendered. A theorem's universal validity comes from its argument; a visualization supplies examples, inspection, and ways to test the implementation.

## 2. Source baseline and open dependency

### Inspected application

The implementation baseline is [jedisherpa/interfractal, commit 1326cc64223fc167610c2157f2c24fa33a87c93b](https://github.com/jedisherpa/interfractal/tree/1326cc64223fc167610c2157f2c24fa33a87c93b). The public landing page currently shows a placeholder. Its delivered JavaScript contains the room renderer and complex Hopf implementation corresponding to this source.

The main scene uses five faceted icosahedral shells with radii 4.2, 7.4, 10.6, 13.8, and 17.2, independent signed rotations, two scaled families of complex Hopf circle fibers, clipping, and reflected solids. These are specific presentation choices. The scene does not currently compute the requested five-dimensional bathtub problem, time-integrated shell cap, or target capacity inequality.

Primary application references:

- [room-scene.tsx](https://github.com/jedisherpa/interfractal/blob/1326cc64223fc167610c2157f2c24fa33a87c93b/src/components/instrument/room-scene.tsx): meshes, shell rotations, fiber families, clipping, camera.
- [cosmology.ts](https://github.com/jedisherpa/interfractal/blob/1326cc64223fc167610c2157f2c24fa33a87c93b/src/lib/instrument/cosmology.ts): fixed shell radii and names.
- [workshop/hopf.ts](https://github.com/jedisherpa/interfractal/blob/1326cc64223fc167610c2157f2c24fa33a87c93b/src/workshop/hopf.ts): complex Hopf map, gauges, transitions, and surrounding workflow.
- [hopf.test.ts](https://github.com/jedisherpa/interfractal/blob/1326cc64223fc167610c2157f2c24fa33a87c93b/src/workshop/hopf.test.ts): existing lower-dimensional mathematical and workflow tests.

### Inspected research

The relevant research baseline is [jedisherpa/math-paulcooperai-com, commit 8172db7ad5299240920ae89214a11a05fe46136a](https://github.com/jedisherpa/math-paulcooperai-com/tree/8172db7ad5299240920ae89214a11a05fe46136a).

| Source | What it supplies | How to use it |
| --- | --- | --- |
| [PhysicalCarrierS13.lean](https://github.com/jedisherpa/math-paulcooperai-com/blob/8172db7ad5299240920ae89214a11a05fe46136a/public/lean/navier-stokes/F02NavierStokes/PhysicalCarrierS13.lean) | Five real coordinates for symmetric trace-free strain; a physical payload with spin, strain, velocity, and scalar data; a normalized carrier with an inverse | Preserve all source-required data. Use the carrier only if it participates in the chosen demonstration. |
| [LinkedTower/Hopf.lean](https://github.com/jedisherpa/math-paulcooperai-com/blob/8172db7ad5299240920ae89214a11a05fe46136a/public/lean/navier-stokes/LinkedTower/Hopf.lean) | Quaternionic Hopf map, right fiber action, local charts, transitions, and quaternion order | Supply the canonical conventions for any quaternionic view. |
| [QuaternionicS4And4DPDE.lean](https://github.com/jedisherpa/math-paulcooperai-com/blob/8172db7ad5299240920ae89214a11a05fe46136a/public/lean/navier-stokes/F02NavierStokes/QuaternionicS4And4DPDE.lean) | Distinct strain-sphere, quaternionic, and curved-space constructions | Keep the different meanings of \(S^4\), their maps, and their operators explicit. |
| [SignedShellAndEquivalence.lean](https://github.com/jedisherpa/math-paulcooperai-com/blob/8172db7ad5299240920ae89214a11a05fe46136a/public/lean/navier-stokes/F02NavierStokes/SignedShellAndEquivalence.lean) | A signed-shell target and an implication whose target is an explicit hypothesis | Display the actual theorem dependency when this result is used; do not silently promote a hypothesis to a proved conclusion. |
| [navier-stokes-3d-engine.js](https://github.com/jedisherpa/math-paulcooperai-com/blob/8172db7ad5299240920ae89214a11a05fe46136a/public/navier-stokes-3d-engine.js) | Existing research-facing visual examples | Reuse suitable explanatory patterns after checking them against the selected model contract. |

The source was inspected; the complete Lean project was not rebuilt in this work. A numerical implementation will need a reviewed port or exported fixtures. A file containing Lean definitions does not automatically provide an executable browser evaluator or certify the entire application.

### Module 30 / H3-NearAxis: the updated target baseline

Paul supplied a newer progress report after the initial specification:

- Authoritative Lean 4.35.0 verification through `scripts/check.sh` passed for **31 Navier–Stokes modules and 322 audited declarations**, with 0 errors, 0 warnings, 0 `sorry`, and only the standard three axioms.
- Synced Lean sources and byte-identical JSON receipts are staged in the site repository, with **84 modules / 1,643 audited declarations / 80,913 canonical LOC sitewide**.
- Module 30 formalization and the analytical H3-NearAxis frontier pass are reported complete.
- The high-\(\mathrm{Re}_\Gamma\), ring-clustered DNS comparison remains pending; the viscosity-independent \(\mathrm{Pe}_r\) bound and high-Reynolds-number scaling remain active work items in the supplied task list.

These are the user's reported current results and are the intended next baseline for the demonstrator. This revision does not claim to have rerun that newer build or inspected its staged local files.

The accessible pinned [Navier–Stokes receipt](https://github.com/jedisherpa/math-paulcooperai-com/blob/8172db7ad5299240920ae89214a11a05fe46136a/public/lean/navier-stokes/VERIFICATION.json) records PASS on Lean 4.35.0 with **30 modules / 316 declarations**, allowed axioms `Classical.choice`, `Quot.sound`, and `propext`, and empty forbidden-hit, disallowed-axiom, and missing-declaration lists. Its [public evidence copy](https://github.com/jedisherpa/math-paulcooperai-com/blob/8172db7ad5299240920ae89214a11a05fe46136a/public/evidence/navier-stokes-lean-verification.json) has identical retrieved text and the same Git blob SHA. The accessible README ends at Module 29 plus the root bundle. This is an older source snapshot; it does not contradict the reported staged update.

The [check script](https://github.com/jedisherpa/math-paulcooperai-com/blob/8172db7ad5299240920ae89214a11a05fe46136a/public/lean/navier-stokes/scripts/check.sh) compiles the module arguments it receives, with `-DautoImplicit=false`; the axiom audit is a separate invocation documented in the README. Its default shared dependency location is `/Users/paulcooper/Documents/Codex 2/outputs/linked-tower-lean-2026-11-13`. That is a toolchain/dependency clue, not the exact path of the newer Module 30 source.

### Exact source handoff for implementation

The next task is to import the newer work into a source-to-display record, rather than re-establish which research version the user intends. The handoff should contain:

1. The exact Module 30 Lean file, imported definitions, root import, and audited declaration identifiers.
2. The H3-NearAxis synthesis and analytical derivations, including the definitions of \(p\), lowercase \(c_R\), the five-dimensional kernel, shell cap, time weight, capacity, and their quantifiers.
3. The 31-module / 322-declaration receipt, build/audit invocation, source revision or file hashes, and the matching staged site copy.
4. The pending DNS report/data and run metadata when available.

For each visual claim, record its actual source statement, applicability conditions, numerical evaluator, and display object. Module counts and clean axiom lists are valuable provenance; the mapping to each particular analytical claim comes from its declaration and dependencies. Use actual source definitions rather than assuming that prose shorthand is an executable formula.

The source contract must still fix the domain/operator/boundary convention, measures, selector constraints, time dependence, definitions and units of \(p,c_R,R\), and the capacity's admissible class. These remain source-import details in this environment. Older uppercase \(C_R\) quantities are not substitutes for the newly reported lowercase \(c_R\).

The reported frontier synthesis now determines a concrete scenario suite, described in section 11. Existing calibration formulas below remain implementation checks; they do not replace the new target definitions.

## 3. Establish the mathematical spaces before drawing them

Several mathematically different spaces can all involve the number five or a four-sphere. They must have distinct types and labels until a source-defined map connects them.

| Object | Mathematical meaning | Faithful display |
| --- | --- | --- |
| Physical space | Typically \(\mathbb R^3\) for the underlying flow | Ordinary 3D geometry with physical coordinates |
| Trace-free symmetric strain | \(\operatorname{Sym}_0(\mathbb R^3)\), a five-dimensional vector space | Tensor glyph plus five coefficients in a specified orthonormal basis |
| Strain direction | \(N=L/\|L\|_{HS}\in S^4\) when \(L\neq0\) | Slice/projection of the five coefficients; retain the separate magnitude |
| Five-dimensional analytical domain | \(x\in\mathbb R^5\), if this is the target PDE domain | Explicit 3D slice/projection; integrals use the full five-dimensional measure |
| Quaternionic Hopf base | \(S^4\) in \(S^7\to S^4\) | Base view linked to a local fiber view through the specified map |
| Quaternionic lifted state | \((q_0,q_1)\in\mathbb H^2\), \(|q_0|^2+|q_1|^2=1\) | Full eight-coordinate record with local charts and selected paths |
| Research physical carrier | A constrained image \(\Sigma\subset S^{13}\) encoding the source payload | Inspectable payload and lossless source encoding, if needed by the selected model |

An isomorphism of vector spaces or a shared sphere notation does not identify measures, PDEs, physical interpretations, or transport laws. Any proposed identification needs an explicit map and its transformation rules.

### Preserve the source payload when it is relevant

`PhysicalCarrierS13.lean` records a unit quaternion \(q\), five strain coordinates \(\ell\), a three-vector \(v\), and a scalar \(\psi\). Its carrier uses seven complex coordinates, a fixed imaginary anchor before normalization, and

\[
\Lambda^2=2+\|\ell\|^2+|v|^2+\psi^2.
\]

The implementation should retain the source's inverse and normalization data when using this encoding. A five-coordinate display must not discard the other variables. Conversely, an isolated five-dimensional calibration need not carry unrelated physical variables: the selected source contract determines the necessary state.

At zero strain, the strain tensor exists and its normalized direction is undefined. Represent that case explicitly. Preserve independently specified spin and history instead of fabricating a direction from the zero vector.

## 4. Build one state with coordinated views

Separate three state layers:

1. **Model specification:** pinned source, coordinate meanings, formulas, domain, hypotheses, units, and numerical conventions.
2. **Mathematical state:** complete coordinates, source data, physical time, ordered history, parameters, selected region, and derived results.
3. **View state:** camera, projection, fixed slice coordinates, clipping, color scale, visible layers, and playback position.

Existing governance/consent state remains independent of these layers. Inspecting a field or moving a slice does not create an agreement.

```mermaid
flowchart TD
    A["Source definitions"] --> B["Full mathematical state"]
    B --> C["Evaluator and optimizer"]
    B --> D["Slices, projections, charts"]
    C --> E["Values, errors, certificates"]
    E --> D
    F["Camera and display controls"] --> D
```

Every rendered sample retains its source identifier and original coordinates. Clicking it reveals the full record and the transformation used to display it. A camera movement, a chart change, or hiding a layer leaves scalar results unchanged.

Use double precision for baseline numerical evaluation. A mode claiming certified bounds must use verified enclosures with directed rounding or another justified error method, increasing precision where necessary. GPU buffers may use display precision, but the renderer cannot become the authoritative integrator. Heavy calculations run in a worker and return a state revision; stale responses are rejected. Exports record the model source version, parameters, seed, quadrature rule, time convention, and numerical status.

### First view: a genuine three-dimensional slice

For a spherical boundary in \(\mathbb R^5\),

\[
x_1^2+x_2^2+x_3^2+x_4^2+x_5^2=R^2,
\]

fix \(x_4=a\), \(x_5=b\). The displayed slice satisfies

\[
x_1^2+x_2^2+x_3^2=R^2-a^2-b^2.
\]

The result is an ordinary sphere when the right side is positive, a point when it is zero, and an empty slice when it is negative. The two sliders move the slice through a fixed higher-dimensional object. They do not redefine its total radius or mass.

For a shell region, apply the slice to both radial inequalities. Keep a distinction between an exact geometric slice and a finite-thickness sample slab used by a numerical renderer; label the latter's thickness.

### Second view: a projection with an inspector

Use a declared map \(P:\mathbb R^5\to\mathbb R^3\), optionally after an orthogonal change of coordinates. The orthogonal projection of \(S^4\) onto three coordinates fills a ball. A spherical surface alone is not that whole projection.

Distinct full states may overlap on screen. Selection should expose the underlying samples rather than merge their identity, connectivity, or mass. Opacity can express sampling density only when its meaning is defined; otherwise treat it as a display aid.

### Fiber views: use the actual bundle

The current application implements the complex Hopf fibration

\[
S^1\longrightarrow S^3\longrightarrow S^2.
\]

Its linked circles can remain as a named lower-dimensional teaching example. The research quaternionic construction is

\[
S^3\longrightarrow S^7\longrightarrow S^4,
\qquad
H(q_0,q_1)=\bigl(2q_0\overline{q_1},\ |q_0|^2-|q_1|^2\bigr).
\]

The common **right** action \((q_0,q_1)\mapsto(q_0u,q_1u)\), \(|u|=1\), preserves the base. Retain the multiplication convention, the full quaternion, and the distinction between opposite spin states where the source retains it.

A rendered circle in the quaternionic view is a one-dimensional path inside the three-dimensional fiber. It is not the complete fiber. For a nondegenerate proper closed spherical cap, \(0<\theta<\pi\), the bundle restricted to that cap is trivial, with preimage homeomorphic to \(D^4\times S^3\); the familiar solid-torus picture belongs to the complex case. A scalar complex-phase holonomy rule cannot be substituted for general quaternionic transport.

Use overlapping north/south charts and their transitions. A global canonical section is not available. Split rendered paths at projection poles rather than drawing artificial lines across infinity. Preserve the state across chart changes. If differential operators or energies are transferred through a Hopf map, specify the metric and scale; topology alone does not fix them.

Quaternionic views are required only where the selected model uses this lift. A PDE in five Euclidean variables does not by itself require a Hopf construction.

## 5. Make the analytical content computable

### 5.1 Operator and measure

For the explicit free-space calibration convention

\[
\Delta=\sum_{j=1}^5\partial_{x_j}^2,
\qquad x=r\omega,\quad\omega\in S^4,
\]

the measure is

\[
dx=r^4\,dr\,d\sigma_4(\omega),
\qquad |S^4|=\frac{8\pi^2}{3}.
\]

The five-ball volume is \(8\pi^2R^5/15\). Projected areas or 3D volumes are unsuitable weights for these integrals.

The free-space biharmonic fundamental solution is

\[
\Phi_5(x)=\frac{1}{16\pi^2|x|},
\qquad \Delta^2\Phi_5=\delta_0
\]

in the distributional sense. This is a **calibration case**; the target may require boundary conditions, a different Green function, or additional weights. See [Maz'ya, 1979, section 2](https://dml.cz/bitstream/handle/10338.dmlcz/702226/Equadiff_04-1979-1_35.pdf) for the general-dimensional fundamental solution and a classical higher-order capacity convention.

Checking \(\Delta^2\Phi_5=0\) away from the origin is insufficient to check its constant. Also check

\[
\int_{\partial B_r}\partial_n(\Delta\Phi_5)\,dS=1.
\]

Treat the singularity with an analytical integral, a justified singular quadrature, or a declared regularization and error analysis. An unexplained small denominator changes the problem.

For an axisymmetric scalar \(u(r,s)\), \(s=\cos\theta\), the five-dimensional Laplacian is

\[
\Delta_5u=u_{rr}+\frac4r u_r+
\frac1{r^2}\left[(1-s^2)u_{ss}-4s u_s\right].
\]

If this reduced representation is used, the biharmonic operator applies this full variable-coefficient operator twice. The reduced model also needs a justified symmetry assumption; it cannot silently suppress non-axisymmetric inputs.

### 5.2 A shell cap has a dimension-specific measure

For a round angular cap of opening angle \(\theta\) on the unit \(S^4\), its normalized area is

\[
F_4(\theta)=
\frac{\int_0^\theta\sin^3\alpha\,d\alpha}{\int_0^\pi\sin^3\alpha\,d\alpha}
=\frac{2-3\cos\theta+\cos^3\theta}{4}.
\]

At \(\theta=60^\circ\), \(F_4=5/32=0.15625\). The corresponding ordinary \(S^2\) cap has fraction \(1/4\). A similar appearance does not imply the same measure.

Use stable evaluation near tiny caps, for example \(F_4=\sin^4(\theta/2)(2+\cos\theta)\), and complement symmetry near \(\pi\). Validate endpoint, hemisphere, and complement identities independently of rendering.

This fraction is not automatically the target \(p\). Only the source definition can make that identification.

### 5.3 The bathtub selection must follow from the optimization

A basic maximization benchmark has a finite positive measure \(\nu\), integrable score \(s\), and selector \(g\):

\[
\max_g\int s(x)g(x)\,d\nu(x),
\qquad0\leq g\leq1,
\qquad\int g\,d\nu=m,
\quad0\leq m\leq\nu(\Omega).
\]

The optimal rule fills the highest scores first:

\[
g_*=\mathbf1_{\{s>\tau\}}+\alpha\mathbf1_{\{s=\tau\}},
\qquad0\leq\alpha\leq1,
\]

with tie mass chosen to satisfy the constraint. The endpoint cases are handled separately. Its elementary comparison is

\[
\int s(g_*-g)\,d\nu=
\int(s-\tau)(g_*-g)\,d\nu\geq0.
\]

This proves the rule for this stated benchmark. Different costs use the appropriate score-to-cost ratio and weighted measure; zero costs need separate handling. A Neyman–Pearson instance requires the corresponding null/alternative measures or likelihood ratio, and a minimization reverses the ranking. See the [Lieb–Loss second-edition errata for theorem 1.14](https://loss.math.gatech.edu/other/2ndedition/errata161118.pdf) for the importance of its measure and finiteness hypotheses.

The selected gold region in the environment must be the evaluator's result. Its geometry is allowed to be radial, cap-shaped, disconnected, or otherwise irregular.

For an illustrative shell centered at the origin and score \(\Phi_5(x-y)\), \(y\neq0\), equal-cost superlevel selection gives the intersection of that shell with a ball centered at \(y\). At a fixed radius \(r>0\), the cap boundary satisfies

\[
\cos\theta=\frac{r^2+|y|^2-\rho^2}{2r|y|},
\]

where \(\rho\) comes from the score threshold. Include full/empty cap cases explicitly. For a centered radial score the preferred set is ranked radially; an angular cap does not automatically follow.

### 5.4 Exponential history needs a time convention

Specify the actual weight and which quantities may change during optimization. These two common conventions have different histories:

\[
J(T)=\int_0^T e^{-\lambda t} f(t)\,dt,
\qquad
A(T)=\int_0^T e^{-\lambda(T-t)}f(t)\,dt.
\]

For the second convention and piecewise-constant \(f\), an exact update is

\[
A_{n+1}=e^{-\lambda h}A_n+
f_n\frac{-\operatorname{expm1}(-\lambda h)}{\lambda},
\]

with \(A_{n+1}=A_n+h f_n\) when \(\lambda=0\). Other source conventions get their own recurrence and checks. Numerical time steps and approximation of nonconstant sources have an explicit error budget.

A selector fixed throughout a time interval is optimized against the integrated score. A selector allowed to adapt independently at each instant is a different admissible class. Under a common nonempty feasible set \(\mathcal G\),

\[
\sup_{g\in\mathcal G}\int_0^T w(t)J_t(g)\,dt
\leq
\int_0^T w(t)\sup_{g\in\mathcal G}J_t(g)\,dt
\]

for nonnegative \(w\), assuming the needed measurability and integrability of the time-dependent objectives and their supremum. Equality needs justification. If the right side is used as a shell-cap bound, describe it as such rather than an attained fixed-selector optimum.

Preserve ordered spin/source/attenuation history if the source depends on it. Playback position, camera damping, and decorative motion are independent of mathematical time. The app's existing exponential camera easing supplies no analytical time integral.

### 5.5 A combined, exact calibration scene

For \(0<a<b<\infty\), \(0\leq\theta\leq\pi\), finite \(T\geq0\), and \(\lambda\geq0\), take the fixed region

\[
C=\{x\in\mathbb R^5:a\leq|x|\leq b,
\ \angle(x,e_5)\leq\theta\},
\]

use the centered kernel \(\Phi_5\) and the weight \(e^{-\lambda t}\). Direct radial, angular, and time integration gives

\[
\int_0^T e^{-\lambda t}\int_C\Phi_5(x)\,dx\,dt
=\frac{(2-3\cos\theta+\cos^3\theta)(b^4-a^4)}{96}
E_\lambda(T),
\]

where

\[
E_\lambda(T)=\begin{cases}
-\operatorname{expm1}(-\lambda T)/\lambda,&\lambda>0,\\
T,&\lambda=0.
\end{cases}
\]

This is a useful first scene because it exercises five-dimensional geometry, the kernel, the correct measure, and exponential integration against a closed form. The fixed cap is prescribed here; this formula does not assert that it solves the target optimization or proves the target inequality.

## 6. Kelvin transforms, capacity, and the bound

### Kelvin inversion is an actual transformation

For the free-space five-dimensional biharmonic convention,

\[
I(x)=\frac{x}{|x|^2},\qquad
(Ku)(x)=|x|^{-1}u(I(x)),
\]

and, away from the inversion singularity,

\[
\Delta^2(Ku)(x)=|x|^{-9}(\Delta^2u)(I(x)),
\qquad |\det DI(x)|=|x|^{-10}.
\]

Use the general polyharmonic Kelvin identity as the source convention; see [Mayboroda–Maz'ya, equations 5.63–5.64](https://users.mai.liu.se/vlama82/pdf/Polyharm30.pdf). The scene must transform the field and measure with the coordinates. A visual reflection alone does not implement this identity. Do not identify it with a separate strain inversion without the research map that relates them.

### Capacity must be specified before it can be displayed

For compact \(K\subset\mathbb R^5\), one classical order-two capacity convention is

\[
\operatorname{Cap}_2(K)
=\inf\left\{\int_{\mathbb R^5}|D^2u|^2\,dx:
u\in C_c^\infty(\mathbb R^5),\ u=1\text{ near }K\right\}.
\]

Here \(D^2u\) is the full Hessian with its Frobenius norm. With this convention \(\operatorname{Cap}_2(sK)=s\operatorname{Cap}_2(K)\) for \(s>0\). The function class and equality condition matter; replacing them changes the functional. This example is not a definition of the user's \(c_R\). See [Maz'ya, 1979, section 2](https://dml.cz/bitstream/handle/10338.dmlcz/702226/Equadiff_04-1979-1_35.pdf).

An admissible trial function supplies an upper bound on an infimum. A discrete optimizer alone is not a certified continuous capacity value. Any target certificate must account for admissibility, domain truncation, tails, singularities, quadrature, and the appropriate direction of the estimate.

For the target, derive \(p\) and \(c_R\) independently from their definitions. Then compute

\[
B=2p+c_R,\qquad M=1-B.
\]

Never set \(c_R=1-2p\), clamp \(B\) to 1, or hide violating samples to create agreement. If \(p\) or \(c_R\) lacks a definition, show it as awaiting that definition.

### Evidence shown in the interface

| Status | Meaning |
| --- | --- |
| Analytical identity | A sourced or explicitly derived formula, with its assumptions |
| Source theorem | An identified statement whose actual hypotheses and dependencies are displayed |
| Numerical estimate | A calculation with an approximation method and reported error diagnostics |
| Certified enclosure | Bounds justified by a numerical certification method for a stated case or parameter set |
| Target under development | A definition, argument, or certificate remains unresolved |

For valid intervals \(p\in[p_L,p_U]\), \(c_R\in[c_L,c_U]\),

\[
M\in[1-2p_U-c_U,\ 1-2p_L-c_L].
\]

A nonnegative lower endpoint certifies the inequality for the scope enclosed by those intervals. An interval crossing zero is inconclusive. A strictly negative upper endpoint, if the model assumptions and enclosures are valid, certifies failure for that scope. None of these statuses should be inferred from a color or an animation.

“Unconditionally” must be tied to the source's exact quantifiers. A finite list of examples, even passing examples, does not establish a universal statement. Keep the theorem and its demonstration linked through a traceability record.

## 7. Concrete changes to the existing environment

| Existing piece | Decision | Required change |
| --- | --- | --- |
| React/Three/R3F scene host, deferred loading, WebGL fallback | Reuse | Feed it derived mathematical geometry and retain a readable numerical inspector without WebGL |
| Orbit/pointer controls, clipping, transparency, reduced motion | Reuse | Isolate view state from physical time and calculations |
| Five fixed shells and labels | Replace in the math scene | Generate boundaries and sample surfaces from the selected domain and parameters |
| Faceted icosahedral meshes | Reuse as declared approximations where useful | Define mesh resolution and convergence; use smooth/implicit geometry where the source requires it |
| Independent shell/fiber rotations | Adapt | Classify as view motion, parameter change, or source-defined transport; implement the latter's actual law |
| Mirrored solids and clipped fiber groups | Adapt or remove | Use only as explicit display transforms or demonstrated model symmetries |
| Complex Hopf implementation | Retain as a separate supported case | Keep existing tests and label the spaces correctly; add quaternionic code only through a canonical adapter |
| Existing complex Hopf holonomy and any lower-dimensional teaching illustrations | Restrict to their applicable model | Use the appropriate fibers, measures, and connection for the new model |
| Gold region and time echoes from the concept image | Replace with computed output | Selection comes from the optimizer; history comes from the specified integral |
| Bound display | Build | Independent \(p\), \(c_R\), residual, error/status, and source traceability |
| Existing agreements/consent/version history | Preserve separately | Mathematical exploration does not mutate workflow state |

### Proposed implementation boundaries

Paths below are proposed additions in the Interfractal repository, not files already implemented by this plan.

| Module | Responsibility |
| --- | --- |
| `src/lib/math/model-spec.ts` | Source-pinned definitions, units, domains, conventions, applicability |
| `src/lib/math/research-adapter.ts` | Reviewed numerical port or fixture interface; mapping from canonical research conventions |
| `src/lib/math/state.ts` | Complete model state and deterministic actions |
| `src/lib/math/coordinates.ts` | Coordinate identities, tensor basis, normalization, optional quaternionic atlas |
| `src/lib/math/views.ts` | Explicit slices, projections, chart display, picking back to source samples |
| `src/lib/math/measure.ts` | Full-state weights and quadrature, independent of screen geometry |
| `src/lib/math/selection.ts` | Objective, budget, threshold solution, tie handling, residuals |
| `src/lib/math/history.ts` | Source time convention, checkpoints, ordered history, replay |
| `src/lib/math/evaluate.ts` | Field/kernel evaluation and target quantities through the adapter |
| `src/lib/math/bound.ts` | Independent bound terms, interval propagation, source and evidence status |
| `src/workers/math-evaluator.worker.ts` | Evaluation jobs, cancellation/revision checking, deterministic results |
| `src/components/math/math-scene.tsx` | Geometry from view/evaluation data |
| `src/components/math/math-inspector.tsx` | Original coordinates, definitions, values, error, sources |
| `src/components/math/math-app.tsx` | Shared host, synchronized views, controls and explanation |

Keep the evaluator usable without the renderer. Avoid creating a third divergent copy of the existing complex Hopf helpers. The research adapter must make convention differences explicit, including coordinate ordering, quaternion handedness, metric normalization, and units.

## 8. Delivery sequence and acceptance gates

The work is best split into reviewable changes with numerical and visual acceptance criteria. No schedule is assumed before the target evaluator and certification cost are known.

### Stage 1 — Contract and reference evaluator

**Deliverable:** one complete, source-pinned model contract for a selected scenario, pure numerical functions, and independent calibration fixtures.

**Accept when:** every computed quantity has a definition and unit/normalization; kernel normalization, measures, threshold constraints, and time convention are checked without WebGL. Unresolved target terms remain explicit.

### Stage 2 — Faithful coordinate instrument

**Deliverable:** a true 3D slice with two fixed-coordinate controls, a declared projection, and an inspector showing complete coordinates. Add the quaternionic atlas when the selected scenario uses it.

**Accept when:** slice identities hold; changing camera/projection/chart leaves the underlying point and computed scalars unchanged; poles and degenerate slices are handled; choosing overlapping projected points preserves distinct identities.

### Stage 3 — Computed field, selection, and exponential history

**Deliverable:** a field from the selected kernel, weighted selector satisfying its budget, a computed selected-region overlay, and deterministic time accumulation.

**Accept when:** independent quadrature matches closed-form calibration; the threshold solution agrees with an independent constrained solver; ties satisfy the mass constraint; changing sampling/time resolution resolves a stated accuracy target; fixed and adaptive selector problems remain distinct.

### Stage 4 — Target capacity and inequality

**Dependency:** the exact definitions of \(p\), \(c_R\), capacity, and the theorem statement.

**Deliverable:** computed bound terms, residual/error display, and traceability from the theorem's ingredients to the evaluator. If numerical certification is intended, include its admissibility and error argument.

**Accept when:** the terms are independently derived; the displayed claim matches its scope; a failing/inconclusive fixture stays failing/inconclusive; any asserted certificate includes tail, discretization, and rounding bounds appropriate to the method.

### Stage 5 — Explanatory flow and application integration

**Deliverable:** an understandable path through coordinates → field → constrained selection → history → bound, with source inspection and replay/export.

**Accept when:** the user can tell which space is displayed, what a gesture changes, and why a number has its value. Verify fallback, reduced motion, touch controls, source/state consistency, and worker freshness. Existing independent workflow behavior retains its tests. In math mode, a failed dynamic import must produce an error/fallback state, rather than the existing warmup behavior that posts `stage-ready` even after an import failure. Space/arrow shortcuts must respect focused inputs so they do not hijack mathematical controls.

Wire the entry surface through `src/routes/index.tsx` and `app.tsx` scene loading/fallback, preserving the existing `from`, `funnel`, `warmup`, `door`, and `goal` query behavior. Extract rendering primitives from `room-scene.tsx` rather than coupling the new evaluator to its animation loop. The existing `landInRoom`/`skipIntro` actions reset a module-global `WorkshopDirector`; initialize/reset mathematical state through separate actions.

The repository test command enumerates test files explicitly: add the new mathematical tests to that command so they actually execute. The current repository's build command also invokes a database migration. During implementation, use an isolated validation path after inspecting that script. A mathematical preview should be concretely reviewable before any deployment decision.

### First useful milestone

The first user-facing target is the Module 30 / H3-NearAxis shell-cap and capacity scene once its source is imported. Develop its evaluator against the combined fixed-cap calibration from section 5.5: one true five-dimensional shell, two slice controls, source-coordinate picking, a computed kernel field, correct weights, and exponential integration matching the closed form. Include an independently optimized threshold example in a separate selectable case. Add quaternionic chart/fiber views where a source-defined relationship connects them.

That milestone supplies a mathematically honest environment while the exact target-capacity adapter is completed. It also exposes errors that polished imagery can conceal: wrong dimensional measure, arbitrary caps, missing normalization, erased fiber state, or accidental coupling to animation time.

## 9. Independent calibration checks completed

Seven groups were executed with seed `20261129` using NumPy, SciPy, and SymPy. The Python implementation and its exact JSON output are included below. These are regression checks of the stated calibration cases, not certified interval arithmetic and not a verification of the missing target theorem.

| Check | Observed result |
| --- | --- |
| \(S^4\) cap formula against independent angular quadrature | Maximum absolute difference \(2.23\times10^{-16}\); 60° fraction \(0.15625\) |
| Fundamental-solution flux normalization | Value 1 at all checked radii |
| Combined shell-cap/time integral | Closed form \(0.12242516346917097\); independent quadrature \(0.12242516346917101\) |
| Weighted threshold with ties against linear programming | Selected mass \(0.2\); both objectives \(0.67\) to floating-point precision |
| Kelvin calibration | Exact symbolic radial identity; Jacobian checks within \(2.64\times10^{-15}\) relative difference |
| Quaternionic Hopf map and charts, 500 samples | Norm, right-action, chart overlap, and lifted-state reconstruction errors below \(2.1\times10^{-15}\) |
| Five-dimensional sphere slice | Maximum squared-norm discrepancy below \(2.7\times10^{-15}\) |

The implementation's acceptance suite should extend these with boundary/pole, tail, convergence, source-specific, and interface-invariance tests where those resolve concrete risks. Passing these checks establishes a useful baseline, not an exhaustive correctness claim.

## 10. Decision and remaining input

Proceed with the rendering foundation, full-state architecture, exact dimensional views, canonical atlas where relevant, and independently checked analytical modules. Let the selected mathematics determine the scene's objects and interactions.

The source handoff is now specifically the reported Module 30 / H3-NearAxis package and its 31-module / 322-declaration receipt. Connecting that version supplies the exact integrands, optimizer, capacity, retained state, and claim-to-declaration mapping. The pending DNS comparison is a separate data handoff and can be added without changing the analytical definitions.

## 11. Module 30 / H3-NearAxis scenario suite

The reported results give Interfractal a concrete first Navier–Stokes scenario family. The full-state and view architecture above remains the common foundation; near-axis flow, single-ring shedding, boundary-layer bleed, and outflow are distinct cases within it.

The relations in this section are transcribed from Paul's latest report. The display design is a proposed implementation. Exact source formulas, hypotheses, constants, and time-evolution laws are imported through the handoff in section 2.

### 11.1 Connected views and interactions

| Scenario | Main view and interaction | Values that must come from the source |
| --- | --- | --- |
| H3-NearAxis / Module 30 | Physical near-axis flow alongside its linked analytical representation; pick a point and follow its map | Physical-to-analytical map, domain, boundary conditions, retained variables, and applicability conditions |
| 5D biharmonic bathtub and exponential shell cap | Move the true 3D slice; inspect the field; vary the allowed selector budget; see the selected region and accumulated integral | Kernel, five-dimensional measure, optimization functional, tie treatment, exact time weight, fixed/adaptive selector convention |
| Kelvin–Lamb capacity | Inspect the transformation and independently evaluated terms; display the margin \(1-(2p+c_R)\) | Definitions and units of \(p,c_R\), capacity functional, admissible class, theorem statement and numerical evaluator |
| Static / single-ring two-radius shedding | Show the source-defined two radii and their physical ring configuration; sweep independent inputs | The two radius definitions, circulation/viscosity normalization, shedding diagnostic and regime of the reported bootstrap |
| Burgers-wall bleed, re-fattening, turnover | Linked physical cross-section, radial profile, and ordered time record | Boundary-layer radius, source time scale, core diagnostic, \(\beta_*\), normalization, and actual evolution data or equations |
| One-sided outflow | Color the outward radial component and inspect the margin to the strict threshold | Radial frame, viscosity, domain/time quantifier, and the log-weighted closure formula |
| High-Reynolds-number ring clusters | Overlay actual simulation measurements against frozen analytical predictions | DNS fields or diagnostic tables with run identifiers, units, initial/boundary conditions, grid/time resolution and convergence records |

A physical vortex ring is generated from the relevant flow model or simulation data. The existing Hopf circle fibers can provide a separate relational view where the source connects them; visual resemblance alone does not turn those circles into physical vortex rings.

### 11.2 Preserve the distinct dimensionless quantities

Use separate typed quantities and labels for:

- The shedding threshold \(\mathrm{Pe}_r^*\).
- The core diagnostic \(\mathrm{Pe}_{r,\mathrm{core}}\).
- The one-sided outflow diagnostic \(P_{\mathrm{out}}=r u_r^+/\nu\), with \(u_r^+=\max(u_r,0)\) and \(\nu>0\).

Likewise, keep the shell radius, physical radial coordinate, ring radii, boundary-layer radius, and turnover radius distinct in stored state. Their relationships must be imported from the model; shared notation is insufficient.

Independent controls should be physical/model inputs. Derived Reynolds and Péclet quantities are readouts unless a source-defined inverse relation permits using them as controls. Do not let users independently set mutually inconsistent values. The definition of \(\mathrm{Re}_\Gamma\) must include its circulation convention and any normalization factors.

### 11.3 Reported quantitative predictions and comparison design

**Single-ring bootstrap:** display the reported prediction

\[
\mathrm{Pe}_r^*\approx0.00774\,\mathrm{Re}_\Gamma^4.
\]

Once its conventions are imported, show the reference curve and measured diagnostic on common axes. A log-log view exposes the predicted slope four. The coefficient is retained as the reported approximate value, with its applicability regime. Doubling \(\mathrm{Re}_\Gamma\) multiplies the right-hand side by 16 under fixed coefficient and regime; that algebraic response is useful for explaining the control.

**Bleed onset:** display

\[
\frac{R_{\mathrm{BL}}}{\sqrt{\nu\tau_{\mathrm{BL}}}}
\propto \mathrm{Re}_\Gamma^{1/2}.
\]

The reported exponent supports a scaling comparison. An absolute radius requires the proportionality constant, definitions, and reference scales. If showing relative scaling before those are imported, identify the reference case and the fixed-prefactor assumption explicitly. Do not fit a prefactor on comparison data and present the fitted curve as an unchanged prediction.

**Turnover:** display

\[
r_{\mathrm{turn}}\sim\nu^{2/\beta_*},
\qquad
\mathrm{Pe}_{r,\mathrm{core}}\approx55\text{–}85.
\]

Import the source's dimensional or nondimensional convention before converting the viscosity power into a physical length. Require \(\beta_*\neq0\) before evaluating the exponent, and record whether \(\beta_*\) is fixed or changes with the regime. Treat 55–85 as the reported predicted approximate comparison band, not an exact universal switch. A scaling law alone does not supply the complete time trajectory: animate bleed, re-fattening, and turnover only from the source evolution law, an explicitly specified reduced model, or imported simulation frames.

**One-sided outflow:** display

\[
P_{\mathrm{out}}=\frac{r\max(u_r,0)}{\nu},
\qquad
M_{\mathrm{out}}=2-P_{\mathrm{out}}.
\]

The reported condition is strict: \(P_{\mathrm{out}}<2\). Equality lies on the boundary. Using \(|u_r|\) would change the one-sided condition. A point sample cannot establish a domain-wide condition unless the source's quantifier and the numerical certification cover that domain. With a certified interval \(P_{\mathrm{out}}\in[L,U]\), strict satisfaction requires \(U<2\).

### 11.4 Proof, evaluator, and DNS are linked records

Each displayed result should carry three independent links when available:

1. **Statement:** exact Lean declaration or analytical equation, source version, dependencies and applicability.
2. **Evaluation:** executable numerical implementation, input revision, reference fixture, error method and result.
3. **Observation:** DNS run/data identifier, diagnostic definition, resolution and comparison values.

The reported formal run and completed analytical frontier are recorded as supplied. The pending high-\(\mathrm{Re}_\Gamma\) ring-clustered DNS track stays pending until its results are imported. The active viscosity-independent Péclet-bound work remains a separate research task; it is not inferred from completion of the listed scenarios.

For DNS comparison, freeze the analytical prediction and its conventions first. Record any subsequent fitted constants in a distinct fitted result. Matching a preassigned scaling curve is a different result from estimating a scaling curve from the same data. Keep resolution/error information available alongside discrepancies.

A compact source inspector can expose these records without filling the primary visual interaction with audit details.

### 11.5 Additional implementation boundaries

| Proposed module | Responsibility |
| --- | --- |
| `src/lib/math/scenarios/near-axis.ts` | Module 30/H3 definitions and physical-to-analytical mapping |
| `src/lib/math/scenarios/single-ring.ts` | Static/single-ring cases, source-defined two radii, shedding diagnostic |
| `src/lib/math/scenarios/boundary-layer.ts` | Bleed/onset/turnover inputs, source evolution or data adapter |
| `src/lib/math/diagnostics/outflow.ts` | Positive-part radial diagnostic, strict threshold and quantified coverage |
| `src/lib/math/data/dns-adapter.ts` | Import measured fields/diagnostics with units, run metadata and resolution |
| `src/lib/math/comparison.ts` | Frozen predictions, measured values, residuals, fit provenance and scope |

These are additions to the proposed implementation map, not application files already created. The environment remains usable while particular source adapters or datasets are awaiting import.

### 11.6 Updated delivery priority

1. **Import the Module 30/H3 source handoff.** Identify the new exact definitions, declarations, analytical equations, and 31/322 receipt by source version.
2. **Build the shell-cap and capacity scene.** Use the existing calibration suite as internal acceptance fixtures; present the actual target quantities once their adapter is connected.
3. **Add single-ring and outflow interactions.** Keep the three Péclet quantities distinct and show the correct strict boundary.
4. **Add wall-bleed and turnover views.** Use source-derived trajectories or data, with the scaling relations as linked comparisons.
5. **Import the ring-clustered DNS results.** Compare the reported quantitative predictions without retuning them invisibly.

This revision changes the immediate task from locating a vaguely described result to connecting a specifically identified research version to an executable, inspectable scene.

## Appendix A — Reproducible calibration implementation

The following code is the implementation used for the reported checks. Run it in a Python environment with NumPy, SciPy, and SymPy. It prints JSON and writes `reference_checks.json` next to the saved script.

```python
"""Independent calibration checks for an Interfractal alignment plan.

These are numerical regression checks of specified benchmark identities.
They do not instantiate or prove the unspecified 2p + c_R <= 1 claim.
"""
import json
import math
from pathlib import Path

import numpy as np
from scipy.integrate import quad
from scipy.optimize import linprog
import sympy as sp

PI = math.pi
AREA_S4 = 8 * PI**2 / 3
RNG = np.random.default_rng(20261129)
checks = {}


def cap_fraction(theta):
    if theta > PI / 2:
        return 1 - cap_fraction(PI - theta)
    return math.sin(theta / 2)**4 * (2 + math.cos(theta))


def exponential_integral(rate, duration):
    if rate == 0:
        return duration
    return -math.expm1(-rate * duration) / rate


def qmul(a, b):
    aw, ax, ay, az = a
    bw, bx, by, bz = b
    return np.array([
        aw*bw-ax*bx-ay*by-az*bz,
        aw*bx+ax*bw+ay*bz-az*by,
        aw*by-ax*bz+ay*bw+az*bx,
        aw*bz+ax*by-ay*bx+az*bw,
    ])


def qconj(a):
    return a * np.array([1, -1, -1, -1])


def hopf(q0, q1):
    return np.r_[2*qmul(q0, qconj(q1)), np.dot(q0, q0)-np.dot(q1, q1)]


# Independent quadrature against the exact S4 cap expression.
cap_errors = []
for theta in [0, 1e-5, 0.1, PI/6, PI/3, PI/2, 2*PI/3, PI-1e-5, PI]:
    numerical = (3/4)*quad(lambda a: math.sin(a)**3, 0, theta, epsabs=1e-13)[0]
    cap_errors.append(abs(numerical-cap_fraction(theta)))
assert max(cap_errors) < 1e-12
checks['s4_cap'] = {
    'max_absolute_quadrature_difference': max(cap_errors),
    'fraction_at_60_degrees': cap_fraction(PI/3),
    's2_fraction_at_60_degrees_for_comparison': (1-math.cos(PI/3))/2,
}

# Distributional normalization: the biharmonic flux is one, not just zero
# differential residual outside the origin.
flux_errors = []
for radius in [0.01, 0.2, 1, 3, 100]:
    outward_derivative_of_laplacian = 3/(8*PI**2*radius**4)
    flux = outward_derivative_of_laplacian * AREA_S4 * radius**4
    flux_errors.append(abs(flux-1))
assert max(flux_errors) < 1e-12
checks['free_space_biharmonic_flux'] = {'max_absolute_difference_from_one': max(flux_errors)}

# Fixed shell cap, fixed free-space kernel centered at the shell center.
# This fixed cap is a calibration domain, not claimed to be an NP optimizer.
a, b, theta, rate, duration = 1.0, 2.0, PI/3, 0.7, 3.0
q = 2-3*math.cos(theta)+math.cos(theta)**3
closed = q*(b**4-a**4)/96 * exponential_integral(rate, duration)
radial = quad(lambda r: r**4/(16*PI**2*r), a, b, epsabs=1e-13)[0]
angular = 2*PI**2*quad(lambda t: math.sin(t)**3, 0, theta, epsabs=1e-13)[0]
temporal = quad(lambda t: math.exp(-rate*t), 0, duration, epsabs=1e-13)[0]
numeric = radial*angular*temporal
assert abs(numeric-closed) < 1e-12
assert abs(exponential_integral(1e-12, duration)-duration) < 1e-10
checks['combined_shell_cap_time_integral'] = {
    'parameters': {'inner_radius':a,'outer_radius':b,'angle_radians':theta,'rate':rate,'duration':duration},
    'closed_form': closed, 'independent_quadrature': numeric,
    'absolute_difference': abs(closed-numeric),
    'zero_rate_limit': exponential_integral(0, duration),
}

# Weighted threshold selector with a nontrivial tie level, compared to a
# general linear programming solve on exactly the same finite feasible set.
weights = np.array([0.07, 0.11, 0.19, 0.23, 0.17, 0.23])
scores = np.array([4, 3, 3, 2, 1, 0.5])
mass = 0.2
selector = np.zeros(len(scores))
remaining = mass
for threshold in sorted(set(scores), reverse=True):
    mask = scores == threshold
    level_mass = weights[mask].sum()
    take = min(1, remaining/level_mass)
    selector[mask] = take
    remaining -= take*level_mass
    if remaining < 1e-14:
        break
lp = linprog(-weights*scores, A_eq=weights[None,:], b_eq=[mass], bounds=[(0,1)]*len(scores), method='highs')
assert lp.success
objective = float(np.dot(weights*scores, selector))
assert abs(np.dot(weights, selector)-mass) < 1e-12
assert abs(objective+lp.fun) < 1e-12
checks['threshold_selector'] = {
    'selected_mass': float(np.dot(weights, selector)), 'requested_mass': mass,
    'threshold_objective': objective, 'independent_lp_objective': float(-lp.fun),
    'tie_selector_fraction': float(selector[1]),
}

# A scalar check of the Kelvin transform, plus a full 5D Jacobian.
r = sp.symbols('r', positive=True)
def laplace_radial_5(f):
    return sp.diff(f,r,2) + 4*sp.diff(f,r)/r
u = r**4
ku = r**-5
kelvin_difference = sp.simplify(laplace_radial_5(laplace_radial_5(ku)) - r**-9*280)
assert kelvin_difference == 0
jac_errors = []
for _ in range(50):
    x = RNG.normal(size=5)
    norm2 = float(x@x)
    jac = np.eye(5)/norm2 - 2*np.outer(x,x)/norm2**2
    expected = norm2**-5
    jac_errors.append(abs(abs(np.linalg.det(jac))-expected)/expected)
assert max(jac_errors) < 1e-11
checks['kelvin'] = {
    'radial_polynomial_identity_difference': str(kelvin_difference),
    'max_relative_jacobian_difference': max(jac_errors),
    'sample_count': len(jac_errors),
}

# Quaternionic S7 -> S4 right-action and two-chart overlap checks.
norm_errors, gauge_errors, overlap_errors, reconstruction_errors = [], [], [], []
for _ in range(500):
    pair = RNG.normal(size=8)
    pair /= np.linalg.norm(pair)
    q0,q1 = pair[:4],pair[4:]
    unit = RNG.normal(size=4)
    unit /= np.linalg.norm(unit)
    base = hopf(q0,q1)
    norm_errors.append(abs(base@base-1))
    gauge_errors.append(np.linalg.norm(hopf(qmul(q0,unit),qmul(q1,unit))-base))
    X,z = base[:4],base[4]
    alpha,beta = math.sqrt((1+z)/2),math.sqrt((1-z)/2)
    north = np.array([[alpha,0,0,0],qconj(X)/(2*alpha)])
    south = np.array([X/(2*beta),[beta,0,0,0]])
    transition = X/np.linalg.norm(X)
    overlap_errors.append(np.linalg.norm(np.array([qmul(t,transition) for t in north])-south))
    if alpha >= beta:
        section, phase = north, q0/alpha
    else:
        section, phase = south, q1/beta
    reconstructed = np.r_[qmul(section[0],phase),qmul(section[1],phase)]
    reconstruction_errors.append(np.linalg.norm(reconstructed-pair))
assert max(norm_errors+gauge_errors+overlap_errors+reconstruction_errors) < 1e-11
checks['quaternionic_hopf'] = {
    'sample_count':500, 'max_base_norm_error':max(norm_errors),
    'max_right_action_invariance_error':max(gauge_errors),
    'max_chart_overlap_error':max(overlap_errors),
    'max_full_lift_reconstruction_error':max(reconstruction_errors),
}

# Exact geometric slice: the visible 3-slice lies on the full 5D boundary.
radius, hidden4, hidden5 = 2.5, 0.3, -0.4
slice_radius = math.sqrt(radius**2-hidden4**2-hidden5**2)
slice_errors = []
for _ in range(100):
    point3 = RNG.normal(size=3)
    point3 *= slice_radius/np.linalg.norm(point3)
    point5 = np.r_[point3,hidden4,hidden5]
    slice_errors.append(abs(point5@point5-radius**2))
assert max(slice_errors) < 1e-11
checks['five_dimensional_slice'] = {'max_squared_norm_error':max(slice_errors),'slice_radius':slice_radius}

report = {
    'scope':'Numerical regression checks of explicit mathematical calibration cases; no target theorem validation.',
    'seed':20261129,
    'check_groups_passed':len(checks),
    'certified_intervals':False,
    'target_p_c_R_definitions_available':False,
    'checks':checks,
}
output = Path(__file__).with_name('reference_checks.json')
output.write_text(json.dumps(report,indent=2)+'\n')
print(json.dumps(report,indent=2))

```

## Appendix B — Recorded output

```json
{
  "scope": "Numerical regression checks of explicit mathematical calibration cases; no target theorem validation.",
  "seed": 20261129,
  "check_groups_passed": 7,
  "certified_intervals": false,
  "target_p_c_R_definitions_available": false,
  "checks": {
    "s4_cap": {
      "max_absolute_quadrature_difference": 2.220446049250313e-16,
      "fraction_at_60_degrees": 0.15624999999999994,
      "s2_fraction_at_60_degrees_for_comparison": 0.24999999999999994
    },
    "free_space_biharmonic_flux": {
      "max_absolute_difference_from_one": 0.0
    },
    "combined_shell_cap_time_integral": {
      "parameters": {
        "inner_radius": 1.0,
        "outer_radius": 2.0,
        "angle_radians": 1.0471975511965976,
        "rate": 0.7,
        "duration": 3.0
      },
      "closed_form": 0.12242516346917097,
      "independent_quadrature": 0.12242516346917101,
      "absolute_difference": 4.163336342344337e-17,
      "zero_rate_limit": 3.0
    },
    "threshold_selector": {
      "selected_mass": 0.2,
      "requested_mass": 0.2,
      "threshold_objective": 0.67,
      "independent_lp_objective": 0.6700000000000002,
      "tie_selector_fraction": 0.43333333333333335
    },
    "kelvin": {
      "radial_polynomial_identity_difference": "0",
      "max_relative_jacobian_difference": 2.636006412169662e-15,
      "sample_count": 50
    },
    "quaternionic_hopf": {
      "sample_count": 500,
      "max_base_norm_error": 9.992007221626409e-16,
      "max_right_action_invariance_error": 5.931942665785808e-16,
      "max_chart_overlap_error": 2.023806056244834e-15,
      "max_full_lift_reconstruction_error": 3.7238012298709097e-16
    },
    "five_dimensional_slice": {
      "max_squared_norm_error": 2.6645352591003757e-15,
      "slice_radius": 2.449489742783178
    }
  }
}

```
