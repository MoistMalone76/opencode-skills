---
name: Spec
description: Turn a vague or ambitious request into an agreed spec before coding - restate the intent, surface assumptions, define testable acceptance criteria, scope, risks and a sliced plan. Use before non-trivial features, ambiguous requests, or when the user says plan or spec this.
---

# Spec

Write the spec before the code: it is the input to `change-validation`
Phase 1. Scale it by size - a one-line request needs one paragraph, not the
template.

## When

- The request is non-trivial, ambiguous, or several features wearing one
  sentence.
- The user says "plan", "spec", "design this" or "what would it take".
- You catch yourself making a design decision the user has not seen.

Skip for: typo fixes, one-file changes with an obvious shape, pure questions.

## Process

1. **Restate** the request in one sentence. If you cannot, ask.
2. **Surface assumptions** and mark each one `[default]` (you will proceed
   with it) or `[needs answer]` (the design changes depending on it). Ask at
   most 3 questions, and only `[needs answer]` ones. When the user cannot
   answer right now, still tag `[needs answer]` and proceed with the stated
   default.
3. **Define acceptance**: numbered, user-visible, testable. Include what
   must NOT regress, not only what must work.
4. **Scope**: in / out. Out-of-scope ideas go to a "later" list, never
   silently into the build.
5. **Risks**: what could break, what is unknown, what needs a spike.
6. **Test plan**: what runs at each level - suite, end-to-end path, manual.
7. **Slice** the work so every slice is independently verifiable.

## Template

```
INTENT: <one sentence>
USER VALUE: <who benefits and how>

ACCEPTANCE:                       (numbered, testable)
  1. ...
  2. ...
  NOT: <what must not regress>

IN SCOPE: ...
OUT OF SCOPE (later): ...

ASSUMPTIONS:
  - [default] ...
  - [needs answer] ...

RISKS / UNKNOWNS: ...

TEST PLAN: <suite + the end-to-end path>

SLICES:
  1. <smallest useful step> -> verify: <how>
  2. ...
```

## Rules

- Acceptance criteria describe behaviour, not implementation ("search
  filters by date", not "add a DateFilter class").
- Every criterion must be checkable by someone who did not write the code.
- Do not name files, APIs or technologies unless the choice is already
  fixed or is itself the question.
- An unknown with a big blast radius becomes a spike slice, not a guess.
- The template is a floor, not a ceiling: add the sections the problem
  needs (API, storage, rollout, threat model).
- Stop after the spec: for non-trivial work, wait for approval before
  implementing. The approved spec becomes the INTENT/ACCEPTANCE block of the
  `change-validation` report.
