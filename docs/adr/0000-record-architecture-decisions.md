# 0000. Record architecture decisions

- Status: Accepted
- Date: 2026-12-08

## Context

This repo has to back its claims: why the engine/LLM boundary sits where it does, why a chunking strategy,
why fine-tune at all. Reasoning left in chat or commit messages gets lost, and it's exactly what a reviewer asks about.

## Decision

I record every real decision as a short ADR in `docs/adr/`, in Nygard format (Context, Decision, Consequences),
using `template.md`. Files are numbered `NNNN-short-title.md` and never renumbered. I don't edit an accepted ADR;
a changed decision gets a new ADR that supersedes the old one.

A decision is real when a reasonable engineer could have chosen differently and it affects reproducibility,
results, cost or the public interface.

## Consequences

- Every milestone leaves a written trail, which doubles as interview prep.
- Small overhead per PR. If an ADR takes more than 20 minutes, I don't understand the decision yet.
