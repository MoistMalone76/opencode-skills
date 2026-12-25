# OpenCode Skills

![banner](docs/banner.svg)

Reusable **skills** for the [OpenCode](https://opencode.ai) agent: written
procedures it loads on demand instead of carrying them in every prompt.

![A session using the skills: measured A/B results, then a question with next steps](docs/promo-session.png)

*How a session with the skills looks: measured A/B results, then a question
with the next actions to pick from.*

Thirteen skills and three commands:

| Skill | What it does |
|---|---|
| [`spec`](spec/SKILL.md) | Turns a vague request into an agreed spec before coding: intent, assumptions, testable acceptance criteria, scope, risks and a sliced plan |
| [`debugging`](debugging/SKILL.md) | Finds the root cause of a failure: reproduce, minimize, locate, hypothesize, fix the cause, regression test |
| [`test-authoring`](test-authoring/SKILL.md) | House style for writing tests: what deserves one, structure, deterministic data, skip-not-fail, no retry-until-green |
| [`perf`](perf/SKILL.md) | Improves performance with numbers: baseline, profile, hot path, one change, re-measure, benchmark guard |
| [`data-quality`](data-quality/SKILL.md) | Validates a dataset before use: shape, units, ranges, missing, duplicates, CRS, provenance, licence - with a per-column verdict |
| [`ab-test`](ab-test/SKILL.md) | Measures whether a skill changes behaviour: seeded traps, isolated with/without runs, rubric score, honest delta |
| [`ux-review`](ux-review/SKILL.md) | Reviews or designs an interface with a workflow checklist and WCAG 2.2 AA accessibility baseline |
| [`change-validation`](change-validation/SKILL.md) | Gates each unit of work: acceptance criteria, tests, self-review, a 2-minute manual check and a ship/needs-work verdict |
| [`project-review`](project-review/SKILL.md) | Whole-project health review across progress, security, bugs, UX/AX and release readiness, ranked into `FOLLOW_UP_IDEAS.md` with next-step options |
| [`github-release`](github-release/SKILL.md) | Standard operating procedure for shipping a project to GitHub: pre-flight, docs, licence, data exclusions, release page, board |
| [`handoff`](handoff/SKILL.md) | Ends a session with a HANDOFF.md the next one can resume from: state, exact next step, decisions, dead ends, commands |
| [`promo`](promo/SKILL.md) | Builds promo visuals from the real interface - live capture if reachable, faithful mock with real content if not; never an abstract diagram |
| [`suggest-next`](suggest-next/SKILL.md) | Ends a finished task with 2-4 clickable next-step options through the `question` tool - the OpenCode stand-in for Freebuff's follow-up suggestion chips |
| [`/review`](commands/review.md) | Slash command that triggers the project review |
| [`/ship`](commands/ship.md) | Slash command that runs the GitHub release SOP, or a single step of it |
| [`/ux`](commands/ux.md) | Slash command that runs the UX review on a screen or flow |

## What is a skill?

A folder with a `SKILL.md` file: Markdown with optional frontmatter
(`name`, `description`, ...). OpenCode discovers skills from
`~/.config/opencode/skills` (global), `.opencode/skills` (project) or any
directory listed in the `skills` array of `opencode.json`. Only the id, name
and description are advertised to the model; the body is loaded when it is
relevant - automatically, when you mention `@skill-id`, or when you ask for it.

```
skills/
└── ux-review/
    └── SKILL.md      -> id "ux-review"
```

## Install

Run the installer from a clone - it copies every skill and command, and
re-syncs later with `-Update` / `--update`:

```powershell
git clone https://github.com/MoistMalone76/opencode-skills.git
.\opencode-skills\tools\install.ps1
```

Or copy the folders by hand into `~/.config/opencode/skills` (global) or
`.opencode/skills` (per project) - the exact commands are in
[docs/INSTALL.md](docs/INSTALL.md).

You can also use this repository as a remote skills catalog - it ships an
`index.json`:

```jsonc
// ~/.config/opencode/opencode.json
{
  "skills": ["https://raw.githubusercontent.com/MoistMalone76/opencode-skills/main/"]
}
```

See [docs/INSTALL.md](docs/INSTALL.md) for details, updates and removal.

## Use

- **Automatic**: OpenCode loads a skill when its description matches the task
  (e.g. asking for a UI review advertises `ux-review`).
- **Explicit**: mention it - `@ux-review` or "use the project-review skill".
- **Command**: type `/review` (optionally `/review deep`) after installing the
  command.

Typical loop:

```
spec                before starting          ->  agreed acceptance criteria
debugging           when something fails     ->  root cause + regression test
change-validation   after each unit of work  ->  report + verdict
project-review      at a milestone / /review ->  ranked FOLLOW_UP_IDEAS.md
github-release      when publishing          ->  repo, release, board
ux-review           inside UI work           ->  usability + accessibility pass
handoff             end of session           ->  HANDOFF.md for the next one
suggest-next        end of a finished task   ->  2-4 next-step options to pick
```

The same loop as a diagram:

```mermaid
flowchart LR
    R([Request]) --> S[spec]
    S --> I[Implement]
    I --> C[change-validation]
    C -->|needs work| I
    C -->|ship| P["project-review<br/>/review"]
    P --> G["github-release<br/>/ship"]
    G --> H[handoff]
    H -. next session .-> R
    P -.-> N[suggest-next]
    H -.-> N
    I -.-> D[debugging]
    I -.-> T[test-authoring]
    I -.-> F[perf]
    I -.-> Q[data-quality]
    P -.-> U["ux-review<br/>/ux"]
```

Examples of the real output each one produces are in
[docs/EXAMPLES.md](docs/EXAMPLES.md).

## Layout

```
opencode-skills/
  spec/SKILL.md
  debugging/SKILL.md
  test-authoring/SKILL.md
  perf/SKILL.md
  data-quality/SKILL.md
  ab-test/SKILL.md
  ux-review/SKILL.md
  change-validation/SKILL.md
  project-review/SKILL.md
  project-review/references/security.md
  github-release/SKILL.md
  handoff/SKILL.md
  promo/SKILL.md
  suggest-next/SKILL.md
  commands/review.md        the /review slash command
  commands/ship.md          the /ship slash command
  commands/ux.md            the /ux slash command
  index.json                remote catalog for the `skills` config array
  tools/check-consistency.ps1  local + CI consistency check
  tools/install.ps1            install / update the skills (Windows)
  tools/install.sh             same for macOS / Linux
  .github/workflows/check.yml   runs it on push
  docs/
    INSTALL.md              install, update, remove, frontmatter reference
    EXAMPLES.md             real reports produced by these skills
    visualiser.html         interactive skill map (open in a browser)
    banner.svg
```

## Notes

- This repository is a distribution copy. The skills also live in
  `~/.config/opencode/skills` on the machine they were written on; if you
  edit one, keep the two in sync (or install by copying from here and edit
  here only).
- Skills are guidance, not enforcement: they make a workflow explicit and
  checkable, but the agent still decides to follow them. Pair them with an
  `AGENTS.md` rule when a step must not be forgotten.

## License

[MIT](LICENSE)
