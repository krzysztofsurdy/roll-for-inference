# 0001. Pin Python 3.13 and manage the project with uv

- Status: Accepted
- Date: 2026-12-08

## Context

Every experiment has to rerun identically on another machine and in CI. The only Python on my machine was the
macOS system one (3.9.6): end-of-life since October 2025 and missing syntax the engine will use (`match`,
`X | None` at runtime, PEP 695 generics).

The version has to work for the app and for the M6 training stack on an RTX 3090. Support as of 2026-12-08:

| Package | Newest supported Python |
|---|---|
| torch | 3.14 |
| vLLM | 3.14 |
| bitsandbytes | 3.12+ |
| Unsloth | 3.13 |

## Decision

- I use **uv** for the interpreter, dependency resolution and the lockfile. `uv.lock` is committed.
- I pin **Python 3.13**, the newest version every hard dependency supports.
- I chose the **`src/` layout**, so tests run against the installed package, not the working directory.
- Dev tools (ruff, pyright, pytest, pre-commit) live in the `dev` group. GPU dependencies will get their own
  optional group so CI never installs them.
- `requires-python = ">=3.13"` stays open for now.

Rejected: the system Python (EOL, too old), 3.14/3.15 (no Unsloth), pip + requirements.txt (no cross-platform lock).

## Consequences

- Fresh clone → `make check` → green. Verified on 2026-12-08.
- uv resolves one lockfile for the whole `requires-python` range. **Revisit when** the training stack lands in M6:
  if a dependency has no wheels for 3.14+, I cap to `>=3.13,<3.14` instead of letting uv fall back to an old release.
