# Stage 08 — kernel

This branch is stage 08 of Treant's performance run on this project: it looks for declarations whose kernel check is slow enough to be worth re-proving. It is built on `treant/07-instances`; the whole run is [the default branch's README](https://github.com/TitiSkywalker/fermats-last-theorem/blob/main/README.md).

## What changed

Nothing. `kernel` ranked the 55,776 modules by the instructions of their `type checking` phase, took the 20 heaviest, and read their built `.olean` files (no elaboration) with `treant/lean/KernelProjections.lean`: it found 62 kernel checks above 12,000 heartbeats, none of them the slow last step of a `rfl` past a heavy builder (0 projection lemmas) and 6 whose last step is the expensive one (`defeq`). For each of those it compiled a renamed copy with the candidate re-proofs (`by ext <;> rfl`, `by cases v <;> rfl`, `simp only [<the definitions heading the statement>]`, a `@[simps]` projection lemma in the builder's module), each under a heartbeat budget just under the original check's: none beat its baseline, and the trials of the heaviest modules ran into the step's one-hour run timeout. 0 fixes.

| | |
|---|---|
| operation | `kernel` |
| edits | 0 files |
| kept, reverted | 0 fixed of 62 slow checks in 20 modules; the step's own build counter is 0, the project was left as it was |

## Effect

No declaration changed, so the step's own cost is zero; its planning cost (20 modules traced, diagnosed and trialled) was 5,535 s, inside the step.

| tree | instructions | vs previous stage | cumulative |
|---|---|---|---|
| `treant/07-instances` | — | — | — |
| **`treant/08-kernel`** | — | 0 | 0 |

## Verification

No build was needed (nothing changed); the tree is the one stage 07 verified, and the whole-project run's statement guard, axioms and `sorry` count are those of the final tree (see the whole-run README). Artifacts: `experiments/treant-perf/stages/08-kernel/` on `main`.

## The diff

`git diff treant/07-instances..treant/08-kernel`: no source changes. The branch adds this README only.

## Where this sits

Previous stage: `treant/07-instances`. Whole run: [README on `main`](https://github.com/TitiSkywalker/fermats-last-theorem/blob/main/README.md).

## The project's README

The project's original README is [here](https://github.com/TitiSkywalker/fermats-last-theorem/blob/3a5151899/README.md), the text these branches replace.
