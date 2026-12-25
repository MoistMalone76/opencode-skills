---
name: GitHub Release
description: Standard operating procedure for shipping any project to GitHub - pre-flight checks, documentation package, licence and third-party notices, data exclusions, tests, git commit, repository creation, release page and project board. Use whenever a project is being prepared for, or pushed to, GitHub, in OpenCode or Freebuff.
---

# GitHub Release

Run this SOP, in order, whenever a project is about to go to GitHub. Never
run `git push` or create a remote repository until the user has asked for it;
preparing the package is always allowed.

Commands are shown for bash (Git Bash on Windows). On PowerShell, replace a
trailing `\` with a backtick and use PowerShell quoting.

It runs in OpenCode and Freebuff Desktop. In Freebuff, the project root is
the workspace folder; Freebuff can also deploy a site with its Sites tool, but
that is separate from a GitHub release and does not replace this SOP.

The rfgap repository is a fully worked example of this SOP.

## Phase 0 - Pre-flight

- [ ] Confirm the **project root** is the project's own folder and that all
      work lives inside it.
- [ ] Run the full test suite and record the count: it must be green.
- [ ] Run it once more as a **fresh clone**: no local data directory, no
      cached DEM, no optional downloads. Tests that need that data must skip
      (with a message), never fail.
- [ ] Scan for **secrets and personal data**: API keys, tokens, passwords,
      absolute paths of private projects, internal hostnames, e-mail
      addresses in code.
- [ ] Decide what is **not** committed: generated data, downloaded
      third-party archives, caches, virtual environments, virtualenvs, logs.
      Put them in `.gitignore` and explain in the docs where users get them.
- [ ] Confirm the **licence and copyright holder** with the user. Add
      `LICENSE` and `THIRD_PARTY_NOTICES.md` for vendored/ported code and data.

## Phase 1 - Documentation package

Every shipped project gets at least:

| File | Content |
|---|---|
| `README.md` | Landing page: what it is, one screenshot, features, quick start, docs index, licence, status |
| `docs/INSTALL.md` | Requirements, install, data setup, run, tests, troubleshooting - with a **non-developer path** (install the runtime, download ZIP, two commands, open browser, how to stop) |
| `docs/USAGE.md` | UI walkthrough, CLI/API reference, examples |
| `docs/ARCHITECTURE.md` | Layers, module map, data flow, extension points |
| `docs/VALIDATION.md` | What is tested against what, known limits |
| `CHANGELOG.md` | Keep a Changelog + SemVer |
| `CONTRIBUTING.md` | Setup, ground rules, PR checklist |
| `SECURITY.md` | How to report privately, supported versions |
| `LICENSE`, `THIRD_PARTY_NOTICES.md` | See above |
| `.github/` | CI workflow, issue templates, PR template |
| `docs/RELEASE_NOTES_vX.Y.Z.md` | The release page text |
| `docs/GITHUB_SETUP.md` | The exact publish commands for this project |
| screenshots | Real captures of the current UI in `docs/screenshots/` |

Rules for the writing:

- Assume the reader has never used a terminal. Every command is copy-pasteable
  and complete; say where to type it, what it prints and how to stop it.
- Name the runtime version and link its official download page.
- Separate "download from GitHub" (ZIP is fine) from "install the packages".
- Say what needs internet and what works offline.
- Keep units, defaults and limits next to the values.
- Docs must match reality: re-check commands, links and test counts at the end.

## Phase 2 - Local git

```bash
git init -b main              # creates .git; safe to re-run in an existing repo
git add -A
git status --short            # inspect what is staged
# a commit needs an identity; ask the user rather than inventing one
git config user.name  "<name>"
git config user.email "<email>"
git commit -m "<project> X.Y.Z: <one-line summary>"
```

Verify that ignored data is really ignored (`git diff --cached --name-only`)
and that the staged size is reasonable (source + docs + screenshots only).

## Phase 3 - GitHub repository

Only after the user says to publish, and with credentials available
(`gh auth status`):

```bash
git remote -v                # if origin already exists, push instead of re-creating it:
                             #   git push -u origin main
gh repo create <name> --public --source . --remote origin --push
```

Then set the repository metadata:

- About: one clear sentence.
- Topics: domain, stack, standards.
- Enable private vulnerability reporting, Issues, Discussions if wanted.
- Commit `docs/screenshots/` so the README renders on GitHub.

## Phase 4 - Release page

First confirm `X.Y.Z` matches the version in the code, `CHANGELOG.md` and the
release notes file name - the tag must not disagree with them.

```bash
gh release create vX.Y.Z --title "<project> vX.Y.Z" \
    --notes-file docs/RELEASE_NOTES_vX.Y.Z.md
```

The release notes contain: one-paragraph summary, highlights, install
command, assets, known limits and a link to the changelog.

## Phase 5 - Project board

Create one project per project and seed it from `docs/PROJECT_BOARD.md` /
`docs/board.csv` with columns Backlog, Ready, In progress, In review, Done.
Every open limitation in `PLAN.md`/`VALIDATION.md` becomes a card; every
finished feature moves to Done.

## Phase 6 - Verification

- [ ] `git status` clean, `git log` has the commit
- [ ] README renders (screenshots, tables, links)
- [ ] CI workflow green on the first push (or the failure is explained)
- [ ] release page visible with assets
- [ ] board populated
- [ ] tell the user exactly what was published and where
