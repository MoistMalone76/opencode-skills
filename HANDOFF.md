# Handoff - opencode-skills - 2026-12-22

## State

- Done: 8 skills + 3 commands shipped; consistency script + CI; EXAMPLES and
  banner refreshed; install commands consolidated into docs/INSTALL.md;
  v0.1.0 released and tagged; repo pushed and clean at `d518e34`.
- In flight: nothing.
- Not started: nothing - the backlog is empty (`FOLLOW_UP_IDEAS.md`).

## Next step

1. Nothing is pending. For new ideas, add them to `FOLLOW_UP_IDEAS.md` and
   only build them if an A/B against the baseline shows a delta.
   verify with: `powershell -NoProfile -File tools\check-consistency.ps1`

## Decisions

- A skill must earn its place via A/B: knowledge-heavy skills get trimmed
  (`ux-review`), process skills stay (`spec` showed a real delta).
- Install commands live only in `docs/INSTALL.md`; README links to it.
- `~/.config/opencode` copies and the repo are kept byte-identical;
  `tools/check-consistency.ps1` enforces it (locally and in CI).

## Dead ends

- General knowledge inside skills ages badly (WCAG facts in `ux-review`
  were wrong) - it belongs to the model, not the skill.

## Open questions

- none

## Commands

- check: `powershell -NoProfile -ExecutionPolicy Bypass -File tools\check-consistency.ps1`
- tests: none (docs repo); CI runs the checker on push
- release: `gh release view v0.1.0 --repo MoistMalone76/opencode-skills`
