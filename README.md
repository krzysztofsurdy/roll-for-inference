<p align="center">
  <img src="docs/assets/banner.png" alt="Roll for Inference" width="600">
</p>

# roll-for-inference

An AI game master for tabletop fantasy RPGs.

**The claim:** the game master follows the rules, keeps the world consistent and resists rule-bending
players, and a small fine-tuned local model gets close to frontier models on these at a fraction of the cost.

This repo exists to back that claim with numbers, or to show where it breaks.

## Results

Work in progress. Every cell will carry its sample size (N) and an uncertainty estimate.

| Variant | Rules adherence | State consistency | Adversarial | Narrative (judge) | Rules RAG QA | Ingestion | Cost / session | Latency / turn |
|---|---|---|---|---|---|---|---|---|
| Frontier, prompt only | — | — | — | — | — | — | — | — |
| Frontier + tools + RAG | — | — | — | — | — | — | — | — |
| Small base + tools + RAG | — | — | — | — | — | — | — | — |
| Small fine-tuned + tools + RAG | — | — | — | — | — | — | — | — |

**What would falsify the claim:** the fine-tuned model fails to beat its base model on the automatic suites,
or the gap to frontier stays large while the cost advantage disappears once tool calls and retries are counted.

## How it works

The LLM never does game math. Dice, checks, attacks, damage, HP and conditions live in a deterministic
Python rules engine exposed as tools. The model decides what to call; the engine decides what happens.
That boundary is what makes rule-following measurable.

- **Rules engine:** a small, fully tested subset of the open rules
- **State store:** the single source of truth for characters, inventory, locations, NPCs and quest facts
- **Rules RAG:** the open rules text, indexed, with incremental ingestion of house rules and errata
- **GM agent:** a frontier model on AWS Bedrock, and a QLoRA fine-tuned open model running locally
- **Evals:** rules adherence, state consistency, adversarial players, calibrated LLM-as-judge narrative quality

Decisions and their reasoning live in [`docs/adr/`](docs/adr/).

## Getting started

Requires [uv](https://docs.astral.sh/uv/).

```sh
make setup   # install the locked environment and git hooks
make check   # tests, lint, format check, type check (same as CI)
```

Copy `.env.example` to `.env` for anything that talks to AWS.

## Licence and attribution

Code: Apache 2.0, see [LICENSE](LICENSE).

Rules text: _SRD version and the attribution statement it requires will be added when the rules RAG lands (M3)._

The setting, characters and adventure are original to this project.
