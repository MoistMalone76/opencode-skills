---
name: Debugging
description: Find and fix the root cause of a failure - reproduce, minimize, locate, hypothesize, fix the cause and add a regression test. Use when a test, build or behaviour fails, or when something is flaky or wrong.
---

# Debugging

Find the cause before changing code. A fix without a cause is a guess.

## When

- A test, build or run fails, or the output is wrong.
- Something is flaky, slow, or fails only on one machine.
- Not for feature work (`spec`) or review (`change-validation`).

## Process

1. **Reproduce** it on demand: exact command, input, seed, environment.
   If you cannot, gather evidence (logs, versions, data) instead of
   guessing.
2. **Read the error**: full message, stack trace, line numbers. The
   answer is often in the trace - do not skim it.
3. **Minimize**: cut the input or scenario in half until the smallest
   case still fails.
4. **Locate** where behaviour diverges from expectation: bisect in
   time (`git bisect`), in code (log at boundaries), or in data (shrink
   the input).
5. **Hypothesize** in one falsifiable sentence: "X is None because Y
   returns early". Say what you would see if it were true.
6. **Test the hypothesis** with one change at a time: a log line, a
   breakpoint, a one-off script.
7. **Fix the cause**, not the symptom. If you suppress an error, state
   what still hides.
8. **Add the regression test**: the minimized case must fail before the
   fix and pass after it.
9. **Report**, then run `change-validation`.

## Rules

- Never "fix" by deleting the failing test, loosening an assertion, or
  catching and ignoring the error.
- Keep a hypothesis log when it drags: tried, saw, ruled out.
- 30 minutes without narrowing means step back: restate what you know
  and re-check assumptions (environment, version, stale build, wrong
  branch).
- Revert experiments you do not keep; leave the tree clean.
- Record exact versions and commands - they belong in the report.

## Report

```
BUG: <symptom, in one line>
ROOT CAUSE: <one sentence + file:line>
FIX: <what changed and why>
TEST: <regression test name>
RULED OUT: <what you disproved>
```
