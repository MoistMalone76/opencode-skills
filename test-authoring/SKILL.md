---
name: Test Authoring
description: Write tests that fail for one reason and pass forever after - what deserves a test, structure, deterministic data, skip-not-fail rules and house naming. Use when adding tests for a feature, writing a regression test, or when a behaviour is untested.
---

# Test Authoring

Write tests that fail for one reason and pass forever after.

## When

- With a feature, after a bug (regression test), or when a behaviour is
  untested.
- Not for running tests (`change-validation`) or finding a bug
  (`debugging`).

## What deserves a test

- Boundaries: empty, zero, negative, one, many, huge, NaN, unicode,
  concurrent.
- Error paths: bad input, network down, permission denied, timeout.
- Contracts: the public API or CLI output that another part depends on.
- Every fixed bug gets a regression test (from `debugging`).
- Skip trivial getters, framework code and pure formatting - unless they
  broke before.

## Structure

- One behaviour per test; the name states it:
  `test_total_of_empty_cart_is_zero`, not `test_1` or `test_works`.
- Arrange - Act - Assert, visibly separated when longer than ~5 lines.
- Assert the outcome through the public API, not internals or call counts.
- Several asserts are fine if they describe one behaviour.
- No logic in tests: if you need loops or conditionals, parametrize
  (subtests, fixtures, table-driven cases).

## Data and environment

- Deterministic: fixed seeds, frozen time, temp dirs, no network - or a
  fake at the boundary.
- Data-dependent tests must **skip, never fail** when data is missing:
  `unittest.SkipTest` / `pytest.skip` with a message saying what is missing
  and where to get it.
- Each test creates its own state (tmp dir, fresh fixtures). Shared mutable
  state between tests is the classic order-dependent bug.
- Clean up after; never write into the repository.

## Running

- They must run with the project's standard command - record it.
- Fast by default; mark slow/integration tests and keep them runnable
  separately.
- A flaky test is a bug: fix the cause or delete it, never retry until
  green.

## Rules

- Never weaken an assertion to make it pass; fix the code, or change the
  expectation deliberately.
- If a test needs a comment to explain what it asserts, rename it instead.
- Keep the test in the same commit as the code it covers.
