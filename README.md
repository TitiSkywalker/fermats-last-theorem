# Stage 02 — dead_commands

This branch is stage 02 of Treant's performance run on this project: it deletes commands nothing reads, `#check`/`#eval`/`#print` lines and the like. It is built on `treant/01-dead_modules`; the whole run is [the default branch's README](https://github.com/TitiSkywalker/fermats-last-theorem/blob/main/README.md).

## What changed

All 5,603 inert commands in 2,167 files went (`#check`, `#eval`, `#print`, `#reduce`, `#guard_msgs` over them); nothing was restored. The step's gate built three times.

| | |
|---|---|
| operation | `dead_commands` |
| edits | 2,167 files, 5,603 commands |
| kept, reverted | 5,603 kept, none reverted; 3 builds (green) |

## Effect

Instructions over the 2,167 modules the step edited, each re-elaborated alone against its tree's own compiled files (`scripts/det_cost.py`), tree `treant/baseline` against tree `treant/02-dead_commands`.

| tree | instructions | vs previous stage | cumulative |
|---|---|---|---|
| `treant/01-dead_modules` (same as baseline), these 2,167 modules | 258.66T | — | — |
| **`treant/02-dead_commands`**, the same modules | **257.98T** | **−0.26%** | **−0.26%** |

## Verification

Build gate: 3 builds, green. Statement guard and axioms equal to base (`verify/guard_02.txt`, `verify/axioms_02.txt`); `sorry`: none, as in base.

## The diff

`git diff treant/01-dead_modules..treant/02-dead_commands`, counted without this README: 2,167 files, 9 insertions, 11,557 deletions.

## Where this sits

Previous stage: `treant/01-dead_modules`. Next stage: `treant/03-dead_theorems`. Whole run: [README on `main`](https://github.com/TitiSkywalker/fermats-last-theorem/blob/main/README.md).

## The project's README

The project's original README is [here](https://github.com/TitiSkywalker/fermats-last-theorem/blob/3a5151899/README.md), the text these branches replace.
