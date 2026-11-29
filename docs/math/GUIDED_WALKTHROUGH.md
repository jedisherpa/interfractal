# Guided walkthrough of the original sphere

## Purpose

Turn the existing Interfractal instrument into a narrated, seekable demonstration. The original sphere and “A slice through five dimensions” remain the starting point. Twenty short chapters explain one visual relationship at a time, then visit the existing diagnostic scenarios and return to the sphere. The spoken script is 874 words and 5,750 characters. The animation estimates total 412 seconds; a chapter waits for its browser narration to finish before advancing.

The tour changes the same application inputs as the controls. It does not render a second mock instrument, derive a flow field from the colors, or turn a visual movement into proof evidence.

## Interaction contract

- Start is an explicit user action; there is no automatic audio on page load.
- Playback can pause, resume, jump to a chapter, restart, and close.
- The root application saves the pre-tour experiment and restores it on close. Tour frames are complete detached demonstration states; they never mutate shared defaults.
- Each chapter supplies a short caption, a concrete observation to watch, and claim-level evidence IDs.
- Browser narration uses an available English voice. The per-chapter seconds field sets animation timing; speech completion is a separate gate.
- Reduced motion should retain the explanation and a representative static frame, suppressing continuous camera/control movement.
- Export and import remain deliberate user actions. Narration explains them without starting a download or loading sample observations automatically.

## Mathematical boundaries

The angular layer is the explicit scalar illustration already implemented on full five-dimensional points. Mode, phase, intensity, and hidden-coordinate changes retain that definition. It supplies no measured velocity, nonlinear mode growth, or simulation time evolution.

The fixed-cap browser integral uses the existing free-space calibration and its own exponential-decay convention. It is related in subject matter to the recovered Lean bathtub/shell theorem, but it is not an implementation of that theorem's differently defined active-shell exponential bound.

The recovered capacity theorem has explicit growth, radius, logarithmic-aspect, and uniform integral hypotheses. The tour therefore says “under its stated assumptions.” It does not promote aspect-ratio freedom to a hypothesis-free statement about every Navier–Stokes solution.

The reported fourth-power curve uses circulation Reynolds number. The recovered formal ring theorem uses its own kappa/viscosity ratio, so the normalization and conversion are a separate source-mapping task. The tour demonstrates the reported curve's scaling and labels the ring a schematic.

The five recent research topics remain reported frontier claims until their exact statements and, where applicable, simulation receipts are recovered. Their conceptual diagrams retain the corresponding source boundaries. Related Lean thresholds do not certify a universal all-weight claim, and a theorem receipt does not certify an unimported numerical audit.

See [LEAN_EVIDENCE_MAP.md](LEAN_EVIDENCE_MAP.md) for the inspected sources and hypotheses, and [SOURCE_HANDOFF.md](SOURCE_HANDOFF.md) for the existing numerical/data contracts.

## Chapter map

| Chapter | Title                                           | Visible demonstration                                                        | Evidence IDs                                                           |
| ------- | ----------------------------------------------- | ---------------------------------------------------------------------------- | ---------------------------------------------------------------------- |
| 1       | Five coordinates, one window                    | The gold cap and grid turn together; the totals stay fixed.                  | `free-space-calibration`                                               |
| 2       | A shell has two boundaries                      | The inner sphere expands and the space–time total falls.                     | `free-space-calibration`                                               |
| 3       | Move through a hidden direction                 | The visible radius changes while the full-domain total stays fixed.          | `free-space-calibration`                                               |
| 4       | Slice and projection answer different questions | The surface view switches to the projected point cloud.                      | `free-space-calibration`                                               |
| 5       | What the gold cap measures                      | The cap opens and its full-dimensional percentage increases.                 | `free-space-calibration`                                               |
| 6       | Add up a fading history                         | Integration time and the space–time total rise; the geometry stays fixed.    | `free-space-calibration`, `lean-bathtub-shell`                         |
| 7       | Spend a fixed selection budget                  | The gold selected region grows as the mass budget increases.                 | `free-space-calibration`, `lean-bathtub-shell`                         |
| 8       | Count the waves around the sphere               | One broad pattern becomes four waves, then sixteen finer waves.              | `sphere-azimuthal-illustration`                                        |
| 9       | Turn a pattern, then soften it                  | The bands turn first, then fade on a fixed sphere.                           | `sphere-azimuthal-illustration`                                        |
| 10      | The hidden slice changes the pattern too        | The slice shrinks and the color amplitude fades together.                    | `sphere-azimuthal-illustration`                                        |
| 11      | A ceiling for a proof method                    | The radial-limit formula and its source scope accompany the sphere.          | `lean-radial-thresholds`, `frontier-radial-weight`                     |
| 12      | Choose a weight that absorbs energy             | The energy-weight diagram separates the chosen weight from the fluid motion. | `frontier-reciprocal-concavity`                                        |
| 13      | Why inspecting only the peaks can fail          | The diagram keeps the proposed cutoff separate from the complete field.      | `frontier-truncation`                                                  |
| 14      | Give each pushback constant its own meaning     | The cone and flat-sheet expressions are displayed separately.                | `frontier-outflow-cones`                                               |
| 15      | Check an identity against the receipts          | The ledger names the data and residuals needed for a numerical check.        | `frontier-pressure-ledger`, `ring-cluster-dns`                         |
| 16      | Read the bound with its assumptions             | The capacity relation is linked to the exact formal statement.               | `lean-capacity`                                                        |
| 17      | See what a fourth-power prediction means        | The input doubles while the predicted shedding value grows sixteenfold.      | `lean-ring-attractor`, `h3-reported-frontier`                          |
| 18      | Compare sizes across regimes                    | The bleed scale doubles; the turnover ratio responds to viscosity.           | `lean-wall-bleed`, `h3-reported-frontier`                              |
| 19      | Keep the sign of the radial motion              | The diagnostic stays zero during inward motion, then crosses two.            | `lean-one-sided-outflow`                                               |
| 20      | Follow a claim, then try it yourself            | The tour returns to the original sphere, ready for your own exploration.     | `lean-bathtub-shell`, `lean-capacity`, `sphere-azimuthal-illustration` |

## Animation mechanics

The pure function sampleGuideFrame(index, progress) supplies actual application inputs. Progress is clamped to zero through one; nonfinite progress and invalid chapter indices are rejected. Most control transitions hold for the first 15 percent, ease through the middle 70 percent, then hold their endpoint for the final 15 percent. This gives the viewer time to see both states.

Integer angular modes use discrete one/four/sixteen beats. Phase uses mode four for a modest live mesh. The phase chapter rotates first and lowers intensity second. The wall chapter changes Reynolds number first and viscosity second. The projection switch is discrete because it changes the interpretation of the display, not a physical intermediate state.

No chapter infers p or c_R from geometry, inserts DNS rows, certifies convergence, or labels a color oscillation as measured instability. Source buttons should show the exact statement and coverage status for the chapter's IDs.

## Verification

The six core tests sample 41 frames per chapter and check valid finite inputs, complete scenario coverage, geometric and numerical invariants, cap/time/selection effects, mode/phase/attenuation separation, the sixteenfold/factor-two comparisons, signed outflow, deterministic seeking, progress endpoints, rejected invalid inputs, and detached state. The tests exercise the real existing evaluators rather than expected screenshots or text snapshots.

The integrated mathematical suite passes 82 tests. TypeScript and the production build also pass. Browser review covers starting, pausing, chapter selection, changing cap geometry and readouts, research diagrams beside the original sphere, chapter-specific evidence, and restoration of manual settings on close. A 390 × 844 iframe viewport checks the responsive layout: page width stays within the viewport, the header retains a pause/play control, and selecting a chapter returns the viewer to the sphere. This is a responsive browser check, not a physical-device test.

## Narration availability

This version uses the browser's speech service. Sentences have cancellation guards and bounded start/completion watchdogs. Pause cancels the current sentence; resume repeats it. Leaving the tab pauses playback. If the voice service is missing, blocked, or fails, the interface states that condition and keeps captions and animation available.

The cloud review browser exercised that fallback; audible playback could not be verified there. A recorded HeyGen track was not generated because the connected service requires reauthentication. The script remains available here and in the application for a later recorded track, which should use measured chapter timing.

## Exact spoken script

### 1. Five coordinates, one window

**Section:** Start with the picture

**Caption:** The camera changes your view. The calculation keeps all five coordinates.

**Look for:** The gold cap and grid turn together; the totals stay fixed.

**Spoken text:**

This sphere is a three-dimensional window into a five-dimensional calculation. Three coordinates make the shape you can see. Two more choose which slice is visible. Watch the camera move: the picture turns, while the mathematical totals stay the same.

### 2. A shell has two boundaries

**Section:** Start with the picture

**Caption:** Inner radius removes the center. Outer radius sets the outside boundary.

**Look for:** The inner sphere expands and the space–time total falls.

**Spoken text:**

The shell is the region between an inner and an outer boundary. Increasing the inner radius removes the middle, so less material remains. These are model coordinates. The numbers below measure the full five-dimensional region, including the directions hidden from view.

### 3. Move through a hidden direction

**Section:** Start with the picture

**Caption:** A smaller slice does not mean the full five-dimensional object has shrunk.

**Look for:** The visible radius changes while the full-domain total stays fixed.

**Spoken text:**

Now move the fourth coordinate. The visible sphere shrinks, like smaller circular slices near the end of an orange. We have changed the slice, not the five-dimensional shell. Its total remains fixed. The fifth-coordinate slider provides another independent slicing direction.

### 4. Slice and projection answer different questions

**Section:** Start with the picture

**Caption:** Slice: one cross-section. Projection: full-state samples mapped into the display.

**Look for:** The surface view switches to the projected point cloud.

**Spoken text:**

A slice keeps only points at the chosen hidden coordinates. A projection instead maps points from the full object into the display, like a shadow. Switch between them to see the difference. Selecting a displayed sample reveals the five original coordinates behind it.

### 5. What the gold cap measures

**Section:** Make the numbers move

**Caption:** The cap angle selects directions; the percentage uses the full S⁴ measure.

**Look for:** The cap opens and its full-dimensional percentage increases.

**Spoken text:**

Gold marks a cap: the directions within a chosen angle of the vertical axis. Widen that angle and the cap includes more directions. The percentage uses the full four-dimensional sphere's surface measure. It is not the percentage of gold pixels on your screen.

### 6. Add up a fading history

**Section:** Make the numbers move

**Caption:** Longer time adds more; exponential decay makes each later contribution smaller.

**Look for:** Integration time and the space–time total rise; the geometry stays fixed.

**Spoken text:**

The time control adds contributions over a longer interval. Exponential decay makes later contributions smaller, so the total approaches a ceiling. This is the instrument's fixed-cap calibration. The related Lean shell theorem has its own source definitions, which you can inspect in the evidence.

### 7. Spend a fixed selection budget

**Section:** Make the numbers move

**Caption:** Fill the highest scores first while respecting the full-state mass budget.

**Look for:** The gold selected region grows as the mass budget increases.

**Spoken text:**

Optimal selection asks a different question: with a fixed amount available, where should it go? The instrument ranks weighted samples by their score and fills the highest scores first. Increasing the budget expands the selected set. The calculation uses all five coordinates, even in a slice.

### 8. Count the waves around the sphere

**Section:** Read the research layer

**Caption:** Mode m counts oscillations. Cyan and lavender show opposite signs.

**Look for:** One broad pattern becomes four waves, then sixteen finer waves.

**Spoken text:**

Back on the original sphere, colors show a specified angular pattern. The mode number counts how many oscillations fit around the equator. We move from one to four to sixteen. This is a way to understand mode geometry; the colors are not measured fluid velocity.

### 9. Turn a pattern, then soften it

**Section:** Read the research layer

**Caption:** Phase turns the pattern. Intensity changes its strength.

**Look for:** The bands turn first, then fade on a fixed sphere.

**Spoken text:**

Phase turns the color pattern around its axis. Intensity changes how strong that pattern appears. Neither control moves the sphere's surface. Watch the bands turn, then fade. The cap and the shell integral continue to represent the same underlying geometric calculation.

### 10. The hidden slice changes the pattern too

**Section:** Read the research layer

**Caption:** The pattern uses the same five-dimensional coordinates as the sphere.

**Look for:** The slice shrinks and the color amplitude fades together.

**Spoken text:**

The colors also use the hidden coordinates. As the slice moves outward, its equator gets smaller and this particular pattern weakens. The graph uses a fixed scale, so that weakening stays visible. It demonstrates the formula's geometry, rather than a fluid losing energy over time.

### 11. A ceiling for a proof method

**Section:** Explore the five research questions

**Caption:** The reported threshold limits a weighting method, not every fluid motion.

**Look for:** The radial-limit formula and its source scope accompany the sphere.

**Spoken text:**

The next five panels explain the reported research frontier. A radial weight gives some distances more emphasis than others. The radial-limit claim says this method cannot raise its threshold beyond two. That limits the method; it does not cap every physical flow's intensity.

### 12. Choose a weight that absorbs energy

**Section:** Explore the five research questions

**Caption:** Reciprocal concavity is a condition on the weight used in an energy argument.

**Look for:** The energy-weight diagram separates the chosen weight from the fluid motion.

**Spoken text:**

The energy-weight question asks how to account for swirl without letting the weighting itself create a bad term. The reported criterion says the reciprocal of the weight should be concave: bending like an arch. Its energy conclusion also needs the equation and boundary assumptions.

### 13. Why inspecting only the peaks can fail

**Section:** Explore the five research questions

**Caption:** This cutoff is in field amplitude. It is not a cut in the timeline.

**Look for:** The diagram keeps the proposed cutoff separate from the complete field.

**Spoken text:**

An amplitude cutoff keeps only values above a chosen threshold. The reported counterexample asks whether that shortcut loses essential information about inward flow. Here, truncation means cutting off small field values. The claim concerns a particular closure argument, not the failure of every truncation technique.

### 14. Give each pushback constant its own meaning

**Section:** Explore the five research questions

**Caption:** Two constants, two source-defined quantities; their definitions must travel with them.

**Look for:** The cone and flat-sheet expressions are displayed separately.

**Spoken text:**

Every spinning part of a fluid can influence motion elsewhere. The cone picture asks which arrangements push outward, and how much. The two reported constants belong to different geometric quantities. Their definitions and normalizations are the next evidence links to complete.

### 15. Check an identity against the receipts

**Section:** Explore the five research questions

**Caption:** A formula, a saved checkpoint, and its measured residual answer different questions.

**Look for:** The ledger names the data and residuals needed for a numerical check.

**Spoken text:**

The pressure ledger is an accounting check along the axis: compare the terms of an exact identity with saved simulation values. An identity and a successful numerical audit are separate pieces of evidence. The comparison panel is where imported measurements can be inspected with their provenance.

### 16. Read the bound with its assumptions

**Section:** Connect the wider model

**Caption:** The formal capacity result includes explicit growth, radius, and integral hypotheses.

**Look for:** The capacity relation is linked to the exact formal statement.

**Spoken text:**

Here p is an assumed growth exponent: it describes how rapidly radial intensity rises. The exponent c R describes how rapidly the radius shrinks. Both increase the capacity cost. Under the theorem's stated growth, geometry, and integral assumptions, twice p plus c R cannot exceed one.

### 17. See what a fourth-power prediction means

**Section:** Connect the wider model

**Caption:** A fourth-power law turns a factor of two in its input into a factor of sixteen.

**Look for:** The input doubles while the predicted shedding value grows sixteenfold.

**Spoken text:**

Now visit the ring model. Changing the circulation Reynolds number shows the reported fourth-power shedding prediction. Doubling this input multiplies that prediction by sixteen. The ring is a geometric schematic. The linked formal result uses its own variables, so their conversion must be checked separately.

### 18. Compare sizes across regimes

**Section:** Connect the wider model

**Caption:** These readouts are ratios to a reference case, rather than absolute physical lengths.

**Look for:** The bleed scale doubles; the turnover ratio responds to viscosity.

**Spoken text:**

Wall and turnover compares relative sizes. With the same normalization, quadrupling the Reynolds number doubles the predicted bleed-onset scale. Lowering viscosity changes the relative turnover radius while beta stays fixed. These controls compare scales; they do not replay the time evolution of a boundary layer.

### 19. Keep the sign of the radial motion

**Section:** Connect the wider model

**Caption:** Use the positive part of radial velocity; equality at two is the boundary.

**Look for:** The diagnostic stays zero during inward motion, then crosses two.

**Spoken text:**

Outflow keeps only outward radial velocity. Inward motion contributes zero to this diagnostic. As the signed velocity becomes positive, the meter rises through two. Equality does not satisfy a strictly-below-two condition. The formal result requires its condition over the stated domain, not just one sampled point.

### 20. Follow a claim, then try it yourself

**Section:** Your turn

**Caption:** Keep the explanation, mathematical statement, and numerical evidence connected.

**Look for:** The tour returns to the original sphere, ready for your own exploration.

**Spoken text:**

Every chapter links its supporting record: a calculation, an exact Lean statement, or a research claim still awaiting its source. Open Sources to inspect those distinctions. Compare data brings in recorded observations. Export saves your settings. Pause anywhere, change a control, and follow what actually changes.
