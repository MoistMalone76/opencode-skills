# Changelog

All notable changes to this project are documented here.
Format: [Keep a Changelog](https://keepachangelog.com); versioning: SemVer.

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
