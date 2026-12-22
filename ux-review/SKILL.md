---
name: UX Review
description: Review or design a user interface with UX laws, heuristics and accessibility (WCAG 2.2 AA). Use for UI/UX changes, new screens, usability feedback, or interface polish in any project.
---

# UX Review

Apply these when designing or reviewing any interface: web app, desktop
tool, dashboard, map, or CLI output.

## First principles

- The user's goal, not the widget, is the unit of design. Name the task
  before styling anything.
- Every number shown carries its unit and its provenance (measured,
  modelled, planning-grade).
- Prefer preventing an error to explaining it, and explaining it to
  silently correcting it.

## The laws, with the rule they imply

### Time and feedback
- **Doherty threshold**: acknowledge input in under ~400 ms. Anything
  longer needs a progress indicator and a cancel path.
- **Goal-gradient**: show remaining work. A progress bar beats a spinner
  for jobs of known length.
- **Peak-end rule**: end flows with a clear result and a next step, not an
  error dump or a blank screen.

### Choice and effort
- **Hick's law**: fewer simultaneous choices. Advanced options go behind
  progressive disclosure.
- **Fitts's law**: primary actions large and close; small or destructive
  targets separated from them.
- **Miller's chunking**: group dense forms into labelled blocks of about
  5-7 items.
- **Tesler's law**: complexity has to live somewhere - put it in defaults
  and the engine, not on the user.

### Memory and attention
- **Recognition over recall**: show current values, units and derived
  hints next to the inputs; offer history and presets.
- **Jakob's law**: follow platform and domain conventions (maps behave
  like maps, tables like tables).
- **Von Restorff**: one highlighted element per view; do not compete with
  it.
- **Serial position**: put the primary action where it is expected and the
  result where it is read.

### Perception (Gestalt)
- **Proximity and common region**: group with layout, not only borders.
- **Similarity**: one visual language per meaning (engine values vs UI
  chrome; status colours always mean the same thing).

### Errors and trust
- **Error prevention > recovery > messages.** A message names the field,
  the value and the fix.
- Never discard what the user typed because a request failed.
- **Aesthetic-usability effect**: consistency earns trust, but polish
  must never hide uncertainty or missing data.
- **Postel's law**: permissive input, strict output (accept sloppy
  coordinates, normalise them).

### Accessibility (baseline, not a feature)
- WCAG 2.2 AA: 4.5:1 text contrast, visible focus, full keyboard paths,
  labelled controls, `aria-live` status regions.
- Never encode meaning in colour alone; add shape, pattern, outline or
  text.
- Respect `prefers-reduced-motion`; animation must be pausable.
- Touch targets >= 24 px (WCAG 2.2 AA); 44 px recommended for comfort.
  Zoom allowed, no timing traps.

## Review workflow

1. **Task walk**: name the top 3 user tasks, click through each, note
   friction.
2. **States pass**: for every view - empty, loading, partial, stale,
   error, success, disabled.
3. **Data pass**: units, rounding, provenance, sortable/filterable
   tables, export for anything worth keeping.
4. **Error pass**: force a validation error, a 500 and an offline state;
   check message, field highlight, retained input and recovery.
5. **Accessibility pass**: keyboard only, tab order, focus visibility,
   labels, contrast, screen-reader semantics.
6. **Density pass**: can the user answer "where, what, how good, why"
   from one screen?

## Fast checklist

- [ ] One primary action per view, obvious.
- [ ] Every input labelled; every number has a unit.
- [ ] Long operations show progress and can be cancelled.
- [ ] Old results cleared or marked stale when inputs change.
- [ ] Errors name field + value + fix, shown next to the field.
- [ ] Empty / loading / error states designed, not default.
- [ ] Colour-blind safe; contrast >= 4.5:1; focus ring visible.
- [ ] Works at 320 px width and by keyboard.
- [ ] No information available only on hover.
- [ ] Exports for results the user may need to keep.

## Tooling

- `@axe-core/cli`, `pa11y` or Lighthouse for automated accessibility and
  contrast checks.
- Playwright (or a CDP harness) screenshots for visual regression; prefer
  behaviour assertions over pixel assertions.
- ColorBrewer or Viridis palettes for map/data colours; verify with a
  contrast checker.
