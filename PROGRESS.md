# Progress

## Done

- 2026-12-08 · M1: uv scaffold, Python 3.13, `src/` layout, lockfile ([ADR 0001](docs/adr/0001-pin-python-3-13-with-uv.md))
- 2026-12-08 · M1: `make check` with pyright strict and explicit ruff rules, each check proven to fail ([ADR 0002](docs/adr/0002-strict-typing-and-explicit-lint-rules.md))
- 2026-12-08 · M1: pre-commit hooks with gitleaks and conventional commits, `make setup` ([ADR 0003](docs/adr/0003-pre-commit-hooks-and-secret-scanning.md))
- 2026-12-08 · M1: GitHub Actions CI, Dependabot, ruleset on `main` (PR + green `check` required, squash only), verified with a failing PR
- 2026-12-08 · M1: README skeleton, PROGRESS.md, `.env.example`, ADR template

## Decisions

- Python 3.13: newest version Unsloth supports. `requires-python` stays open until M6 forces a cap.
- pyright strict covers `tests/` too.
- ruff `select` lists `E` and `F` explicitly: `select` replaces the defaults.
- ruff in hooks runs through `uv run`, so there's one version for hooks, `make check` and CI.

## Open questions

- Which SRD version (5.1 or 5.2.1)? Decide before M3 ingestion.
- No ADR yet for CI and branch protection. Write one or fold it into 0003?

## Next

- M1 gate: answer "How do you make an LLM project reproducible for a team?" out loud, then start M2.
- M2 first card: ADR for the engine vs LLM boundary.

## Later

-
