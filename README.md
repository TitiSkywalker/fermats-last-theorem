# Stage 03 — dead_theorems

This branch is stage 03 of Treant's performance run on this project: it deletes the theorems and definitions that nothing kept reaches. It is built on `treant/02-dead_commands`; the whole run is [the default branch's README](https://github.com/TitiSkywalker/fermats-last-theorem/blob/main/README.md).

## What changed

69,174 declarations in 8,989 files went: everything that is not reachable from `FinalCheck`'s root theorems (`fermat_last_theorem`, `flt_pinned`, `flt_mathlib`) through the extracted use graph. The 4 of the first round's 69,178 that broke the build were taken back, as were the 3 files that held them. The gate ran two rounds, four builds.

| | |
|---|---|
| operation | `dead_theorems` |
| edits | 8,989 files, 69,174 declarations (41.5 MB of source) |
| kept, reverted | 69,174 kept, 4 declarations in 3 files reverted; 4 builds over 2 rounds (green) |

## Effect

Instructions over the 10,324 modules that stages 02 and 03 edited, each re-elaborated alone against its tree's own compiled files (`scripts/det_cost.py`). The stage-02 row is derived: the modules stage 02 did not edit are at their baseline value, which is exact because deleting commands changes no import and no declaration. The drop therefore includes the import savings that stage 03's smaller `.olean` files give the modules of the set that import edited modules.

| tree | instructions | vs previous stage | cumulative |
|---|---|---|---|
| `treant/baseline`, these 10,324 modules | 1.4311P | — | — |
| `treant/02-dead_commands`, the same modules (derived) | 1.4305P | −0.05% | −0.05% |
| **`treant/03-dead_theorems`**, the same modules | **1.3274P** | **−7.20%** | **−7.25%** |

## Verification

Build gate: 2 builds, green. Statement guard and axioms equal to base (`verify/guard_03.txt`, `verify/axioms_03.txt`); `sorry`: none, as in base.

## The diff

`git diff treant/02-dead_commands..treant/03-dead_theorems`, counted without this README: 8,989 files, 258 insertions, 743,650 deletions.

## Where this sits

Previous stage: `treant/02-dead_commands`. Next stage: `treant/04-merge`. Whole run: [README on `main`](https://github.com/TitiSkywalker/fermats-last-theorem/blob/main/README.md).

## The project's README

The project's original README is [here](https://github.com/TitiSkywalker/fermats-last-theorem/blob/3a5151899/README.md), the text these branches replace.

## FLT performance from modularization 218419005

Each stage passed FinalCheck. Measurements use det_cost --async with 84 workers. Disk includes the Lean library and IR build directories.

| Stage | Modules | User instructions | p99 peak RSS (GiB) | Build disk (GiB) |
|---|---:|---:|---:|---:|
| 05 modularize (all) | 60,475 | 2,929,302,371,948,546 | 6.127 | 393.12 |
| 06-privatize | 60,475 | 2,928,971,071,532,828 | 6.130 | 390.31 |
| 07-merge | 55,796 | 2,890,658,919,243,786 | 6.222 | 388.24 |
