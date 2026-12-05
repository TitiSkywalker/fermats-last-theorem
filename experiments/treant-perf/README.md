# FLT performance run — artifacts

This directory holds everything behind the numbers in the repository's README and in the stage branches' READMEs.

| path | what |
|---|---|
| `runlog.md` | the binary, config, per-step commands and the measurement protocol |
| `optimize.toml`, `print-config.toml` | the pipeline configuration as resolved (one step per run) |
| `optimize-speedup-sample.toml` | the `speedup_trials` estimate's configuration (a 200-module sample) |
| `run_pipeline.sh`, `start.sh`, `commit_stage.sh`, `sampler.py`, `util_summary.py` | the run's scripts; `sampler.py` wrote the `util-*.tsv` rows (one per 30 s) kept next to the stage logs |
| `scripts/det_cost.py` | the measurement tool at the run's commit (also in the Treant repository) |
| `scripts/count_tree.sh` | source size, with `cat` chunked so 60k files do not overflow the argument list |
| `scripts/stage_modules.py` | module names touched by a step, from its report's `changed` list |
| `scripts/measure_step.sh`, `scripts/det_finalize.sh`, `scripts/per_module.py` | the per-step and whole-project measurement and the per-module table |
| `speedup-sample.txt`, `speedup-sample-files.txt` | the 200 modules (and their files) drawn at random (seed 20261205) from the final tree's 55,776 |
| `speedup-A.*`, `speedup-B.*` | the `speedup_trials` estimate: A extracts the corpus's proof trees with no declaration selected, B runs the trials on the sample; `.perf` is the `perf stat` count of each whole run, `.out` its log, `.json` its report; `speedup-B/trials.jsonl`-style data is under `speedup-tree/.lake/treant/speedup/` (not kept) |
| `stages/<NN>-<step>/` | `changes.patch.gz` (the step's diff, gzipped: the raw patches are 2.7 MB to 123 MB) and `report.json` |
| `det/` | measurement tables, `.tsv.gz` (module, file, instructions:u, seconds, rc, peak RSS KiB) and the `.out` that `det_cost compare` printed; `mods-*.txt.gz` are the module lists the runs covered |
| `meas/` | statement guard, axioms, source counts and build logs/summaries |

To re-run a comparison: `gunzip -k det/*.tsv.gz` (or `zcat x.tsv.gz > x.tsv`), then `python -m scripts.det_cost compare det/base det/final`.

The stage patches apply in numeric order to a fresh clone of `3a5151899`. Three steps changed nothing and have no patch: `01-dead_modules` and `06-dead_modules` (nothing was dead in either pass) and `08-kernel` (no slow kernel check could be re-proved); their reports and logs are kept anyway.
