# 0002. Enforce pyright strict and an explicit ruff rule set behind one command

- Status: Accepted
- Date: 2026-12-08

## Context

The rules engine is the ground truth for the evals, so it has to be trustworthy. Strict typing costs nothing on
an empty codebase and a weekend to retrofit later. Local checks and CI must not drift.

## Decision

- **One entry point:** `make check` runs pytest, `ruff check`, `ruff format --check` and pyright (`check` depends
  on `test`). CI calls `make check`, never the raw tools.
- **pyright strict on `src` and `tests`.** The tests hold the fixtures, Hypothesis strategies and golden files the
  evals rely on, so a type bug there hurts as much as one in `src`. If strict gets noisy in tests, I switch off
  single rules for `tests/`, not the whole directory.
- **ruff with an explicit `select`:** `E`, `F`, `I`, `B`, `UP`, `SIM`, `RUF`, `PT`, `N`.
  Left off on purpose: `ANN` (pyright strict already covers annotations), `D` (docstrings everywhere is noise
  this early), `ALL` (churn on every ruff upgrade).

## Consequences

- I proved each check fails before trusting it (2026-12-08): an unannotated function gave 4 pyright errors, an
  unused import gave ruff `F401`, an inverted assert made `make check` exit non-zero.
- `select` **replaces** ruff's defaults. My first config dropped `E` and `F` and let an unused import through.
  Only the failure test caught it.
- One injected failure at a time. An earlier check can mask the one under test.
