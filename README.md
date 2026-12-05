# Stage 05 — imports

This branch is stage 05 of Treant's performance run on this project: it gives every file the exact set of imported modules it uses, in place of the umbrella `import Mathlib` and of imports nothing in the file needs. It is built on `treant/04-merge`; the whole run is [the default branch's README](https://github.com/TitiSkywalker/fermats-last-theorem/blob/main/README.md).

## What changed

1,323,294 import lines were rewritten in 48,548 files: the ones Lean's own use graph says the file needs, in the order the old header had them (`keep_order`). 6,670 files were taken back because their new header broke the build or lost a notation the file relies on (`open scoped` providers and the like); 11,927 files had nothing to change. The gate built seven times.

| | |
|---|---|
| operation | `imports` |
| edits | 48,548 files, 1,323,294 import lines (36,453 files differ after the reverts) |
| kept, reverted | kept 41,878 files, reverted 6,670; 7 builds (green) |

## Effect

Instructions over the 38,305 modules measured (those stage 04 or stage 05 touched), each re-elaborated alone against its tree's own compiled files (`scripts/det_cost.py`). The stage-04 row is derived where a module was not measured after stage 04: it is then at its stage-03 or baseline value. On the 12,041 modules measured after both stages the import step's own effect is −1.13%.

| tree | instructions | vs previous stage | cumulative |
|---|---|---|---|
| `treant/baseline`, these 38,305 modules | 2.8225P | — | — |
| `treant/04-merge`, the same modules (derived) | 2.7206P | −3.61% | −3.61% |
| **`treant/05-imports`**, the same modules | **2.6910P** | **−1.09%** | **−4.66%** |

## Verification

Build gate: 7 builds, green. Statement guard and axioms equal to base (`verify/guard_05.txt`, `verify/axioms_05.txt`); `sorry`: none, as in base.

## The diff

`git diff treant/04-merge..treant/05-imports`, counted without this README: 36,453 files, 882,707 insertions, 97,397 deletions.

## Where this sits

Previous stage: `treant/04-merge`. Next stage: `treant/06-dead_modules`. Whole run: [README on `main`](https://github.com/TitiSkywalker/fermats-last-theorem/blob/main/README.md).

## The project's README

The project's original README is [here](https://github.com/TitiSkywalker/fermats-last-theorem/blob/3a5151899/README.md), the text these branches replace.
