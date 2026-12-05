# Stage 06 — dead_modules (second pass)

This branch is stage 06 of Treant's performance run on this project: the same dead-module deletion as stage 01, run again because the import edits of stage 05 can orphan modules that were live before. It is built on `treant/05-imports`; the whole run is [the default branch's README](https://github.com/TitiSkywalker/fermats-last-theorem/blob/main/README.md).

## What changed

Nothing: after the import edits every one of the 55,776 remaining library modules is still imported, directly or transitively, from `FinalCheck`. The step ran its build gate once, green, and edited no file.

| | |
|---|---|
| operation | `dead_modules` |
| edits | 0 modules of 55,776 |
| kept, reverted | 0 deleted, 0 restored; 1 build (green) |

## Effect

No module changed, so the step's own cost is zero.

| tree | instructions | vs previous stage | cumulative |
|---|---|---|---|
| `treant/05-imports` | — | — | — |
| **`treant/06-dead_modules`** | — | 0 | 0 |

## Verification

Build gate: 1 build, green. Statement guard and axioms equal to base (`verify/guard_base.txt`, `verify/axioms_base.txt`); `sorry`: none, as in base.

## The diff

`git diff treant/05-imports..treant/06-dead_modules`: no source changes. The branch adds this README only.

## Where this sits

Previous stage: `treant/05-imports`. Next stage: `treant/07-instances`. Whole run: [README on `main`](https://github.com/TitiSkywalker/fermats-last-theorem/blob/main/README.md).

## The project's README

The project's original README is [here](https://github.com/TitiSkywalker/fermats-last-theorem/blob/3a5151899/README.md), the text these branches replace.
