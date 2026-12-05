# Stage 04 — merge

This branch is stage 04 of Treant's performance run on this project: it folds thin wrapper modules into the module they wrap — a file that only imports one module and restates its declarations goes away. It is built on `treant/03-dead_theorems`; the whole run is [the default branch's README](https://github.com/TitiSkywalker/fermats-last-theorem/blob/main/README.md).

## What changed

4,709 wrappers were planned and 4,699 merged: the wrapper file is deleted and its content, renamed out of its old namespace, moves into the target file. 10 were skipped (a name also occurs where Lean records no use, so the rename would be incomplete) and 10 more were taken back when the gate failed. 7,355 files had an import line redirected to the merged module.

| | |
|---|---|
| operation | `merge` |
| edits | 16,740 files: 4,699 deleted, 12,041 changed |
| kept, reverted | 4,699 merged, 20 reverted or skipped; 4 builds (green) |

## Effect

Instructions over the modules the step edited, each re-elaborated alone against its tree's own compiled files (`scripts/det_cost.py`). The merge's footprint is the 16,740 modules it touched at `treant/baseline` (1.3305P); the 4,699 modules that disappear held 48.69T of it (3.66%). The 12,041 that remain cost 1.2818P at `treant/baseline` and 1.2330P after the merge, −3.81%; that figure is cumulative, most of it the dead-code edits of stages 02–03, since a merged module also carries the wrapper's cost. On the 3,909 survivors measured at both stage 03 and stage 04 the merge's own effect is +0.07% (the absorbed wrapper's content is now elaborated inside them).

| tree | instructions | vs previous stage | cumulative |
|---|---|---|---|
| `treant/baseline`, the 16,740 modules the step touched | 1.3305P | — | — |
| `treant/baseline`, the 12,041 that remain | 1.2818P | — | — |
| **`treant/04-merge`**, those 12,041 | **1.2330P** | **−3.81%** | **−3.81%** |
| **`treant/04-merge`**, footprint including the 4,699 removed modules | **1.2330P** | **−7.33%** | **−7.33%** |

## Verification

Build gate: 4 builds, green. Statement guard and axioms equal to base (`verify/guard_04.txt`, `verify/axioms_04.txt`); `sorry`: none, as in base.

## The diff

`git diff treant/03-dead_theorems..treant/04-merge`, counted without this README: 16,740 files, 117,452 insertions, 94,779 deletions.

## Where this sits

Previous stage: `treant/03-dead_theorems`. Next stage: `treant/05-imports`. Whole run: [README on `main`](https://github.com/TitiSkywalker/fermats-last-theorem/blob/main/README.md).

## The project's README

The project's original README is [here](https://github.com/TitiSkywalker/fermats-last-theorem/blob/3a5151899/README.md), the text these branches replace.
