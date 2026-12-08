# 0003. Run fast checks and secret scanning as pre-commit hooks

- Status: Accepted
- Date: 2026-12-08

## Context

From M4 on, Bedrock credentials live on my machine. A key leaked to a public repo gets scraped within minutes
and can't be taken back. Lint and format failures caught only in CI waste a round trip.

## Decision

I use pre-commit, installed as a dev dependency so its version is pinned in `uv.lock`. Two stages:

- **pre-commit (fast):** file hygiene from `pre-commit-hooks` (end of file, trailing whitespace, TOML/YAML syntax,
  files > 1 MB, merge conflicts, private keys), **gitleaks**, ruff check/format, `uv lock --check`.
- **commit-msg:** `conventional-pre-commit` enforces Conventional Commits.
- **Not in hooks:** pyright and pytest. They get slower as the code grows and already run in `make check` / CI.

ruff and the lock check are `repo: local` hooks via `uv run`, not the `ruff-pre-commit` mirror. That way the hook,
`make check` and CI share one ruff version, the one in `uv.lock`.

I chose gitleaks over detect-secrets: one fast binary, good AWS rules, no baseline file to maintain.

## Consequences

- Verified on 2026-12-08: a commit with a random `AKIA...` key is blocked (`aws-access-token`), and so is a
  non-conventional commit message.
- gitleaks allowlists AWS docs keys ending in `EXAMPLE`, so scanner tests need a random key, run in a scratch clone.
- Hooks need `uv` installed. Anyone working on the repo needs it anyway.
- `--no-verify` skips hooks, so CI stays the real gate.
