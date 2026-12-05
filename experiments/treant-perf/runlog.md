# FLT performance run — how it was run and measured

Project: `/data/liguchan/Lean/projects/fermats-last-theorem-fork` (`origin` = `TitiSkywalker/fermats-last-theorem`), at `3a5151899` (Lean 4.33.0, Mathlib `db584cd6d4` with the cached oleans).
Work dir: `/data/liguchan/Lean/Treant/local/flt-fork-e2e/work`. Binary: `treant-ca1586c` (treant-rs 0.1.0 at `ca1586c`, the commit before `c4aa840`, whose only change is in the modularize repair). Extractor cache: `/data/liguchan/.cache/treant-flt-fork-e2e`.
Line `performance`, `roots = ["FinalCheck.lean"]`, `keep = ["fermat_last_theorem", "flt_pinned", "flt_mathlib"]`, `-w 100%`, `--copy-build`.

## The steps

Each step ran alone on the shared work dir (`--step <name>`), was committed to its branch, and the work dir carried on:

| # | step | command | branch |
|---|---|---|---|
| 1 | dead_modules | `./treant-5496ac8 optimize --config optimize.toml --copy-build -w 100% --step dead_modules` | `treant/01-dead_modules` |
| 2 | dead_commands | `./treant-36374a1 … --step dead_commands` | `treant/02-dead_commands` |
| 3 | dead_theorems | `./treant-36374a1 … --step dead_theorems` | `treant/03-dead_theorems` |
| 4 | merge | `./treant-36374a1 … --step merge` | `treant/04-merge` |
| 5 | imports | `./treant-36374a1 … --step imports` | `treant/05-imports` |
| 6 | dead_modules (2) | `./treant-36374a1 … --step dead_modules` | `treant/06-dead_modules` |
| 7 | instances | `./treant-ca1586c … --step instances` | `treant/07-instances` |
| 8 | kernel | `./treant-ca1586c … --step kernel` | `treant/08-kernel` |

`commit_stage.sh <NN> <step> <parent branch> <binary sha>` took each step's `changes.patch` and `report.json` from `work/.lake/treant/pipeline/01-<step>/`, applied the patch on a fresh branch off the parent in the `branches/` worktree, checked the branch equals the work dir (outside `.lake`/`.git`), committed and pushed. A sampler (`sampler.py`, one row per 30 s) wrote `util-<tag>.tsv` next to each run.

`speedup_trials` and `modularize` were not in this run; `speedup_trials` was estimated on a sample of 200 modules instead (below).

## Measurement

`scripts/det_cost.py run <tree> <prefix> [-w N] [--modules FILE] [--header-only]`: every module re-elaborated alone (`lean -j1 -DElab.async=false` plus the lakefile options) against the tree's own oleans, under `perf stat -e instructions:u`; peak RSS is `wait4`'s `ru_maxrss`. `compare` prints totals, the import/elaboration split when both `.head.tsv` exist, per-module peak RSS, and the largest changes.

- Per stage: the modules the step's report lists as changed, measured on the tree before the step and after it. Stages 02–05 were measured that way by the run itself (`det/s02*`, `s0203*`, `s04*`, `s05*`, with `mods-*.txt` the module lists); stage 07/08 the same way.
- Whole project: `det/base*` is the base tree over every library module (60,475); `det/final*` the final tree (55,776). `compare det/base det/final` intersects them.
- The step's own share is what the step's module set measures; the savings an edit gives to modules that only *import* an edited file are outside that set and appear only in the whole-project figure.

## Verification

`scripts/e2e/roundtrip.sh`, `build.sh`, `guard_check.sh`, `axioms.sh`, `count.sh` in the Treant repository; the patches are applied from `stages/<NN>/changes.patch` in branch order. `verify/` holds the guard and axiom outputs of the base and of every stage.
