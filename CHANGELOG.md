# Changelog

All notable changes to this project are documented here.
Format: [Keep a Changelog](https://keepachangelog.com); versioning: SemVer.

## [Unreleased]

### Added

- `suggest-next` skill - ends a finished task with 2-4 next-step options through
  the `question` tool (the OpenCode stand-in for Freebuff's follow-up
  suggestion chips).
- `tools/check-consistency.ps1`: reverse drift check - a skill, file or
  command that exists only in the global config now fails the check
  (third-party skills are skipped).

### Changed

- `project-review` and `/review` now end through `suggest-next` instead of
  plain-text next-action chips.
- `github-release`: tool-neutral description (OpenCode and Freebuff), bash
  command blocks with a PowerShell note, and the never-push rule stated
  explicitly.
- `suggest-next` and `project-review`: wording kept to 2-4 options, with one
  option allowed for a fully closed task.

## [0.1.0] - 2026-12-22

### Added

- Skills: `spec`, `debugging`, `test-authoring`, `ux-review`,
  `change-validation`, `project-review`, `github-release`, `handoff`.
- Commands: `/review`, `/ship`, `/ux`.
- `references/security.md` - deep security checklist for project-review.
- `index.json` - remote catalog for the `skills` config array.
- `tools/check-consistency.ps1` and a GitHub Actions workflow running it on
  every push.
- Release documentation: install guide, examples, banner, release notes.

### Changed

- `ux-review` trimmed to a workflow checklist after an A/B against the
  baseline model showed no quality delta.
- `spec` clarified: the template is a floor, and `[needs answer]` is used
  even when the user cannot answer.
