# Stage 01 — dead_modules

This branch is stage 01 of Treant's performance run on this project: it deletes the modules that no kept file reaches. It is built on `treant/baseline`, the project's setup commit; the whole run is [the default branch's README](https://github.com/TitiSkywalker/fermats-last-theorem/blob/main/README.md).

## What changed

Nothing: every one of the project's 60,475 library modules is in `FinalCheck`'s import closure, so the step found no dead module. It ran its build gate once, green, and edited no file.

| | |
|---|---|
| operation | `dead_modules` |
| edits | 0 modules of 60,475 |
| kept, reverted | 0 deleted, 0 restored; 1 build (green) |

## Effect

No module changed, so the step's own cost is zero.

| tree | instructions | vs previous stage | cumulative |
|---|---|---|---|
| `treant/baseline` | — | — | — |
| **`treant/01-dead_modules`** | — | 0 | 0 |

## Verification

Build gate: 1 build, green. Statement guard and axioms equal to base (`verify/guard_base.txt`, `verify/axioms_base.txt` in the run's artifacts); `sorry`: none, as in base.

## The diff

`git diff treant/baseline..treant/01-dead_modules`: no source changes. The branch adds this README only.

## Where this sits

Previous stage: `treant/baseline`. Next stage: `treant/02-dead_commands`. Whole run: [README on `main`](https://github.com/TitiSkywalker/fermats-last-theorem/blob/main/README.md).

## The project's README

The project's original README is [here](https://github.com/TitiSkywalker/fermats-last-theorem/blob/3a5151899/README.md), the text these branches replace.
