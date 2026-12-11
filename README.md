# Treant performance run: how this tree was optimized

> Treant is an optimizer for Lean projects. This fork holds its result on Fermat's Last Theorem in Lean 4 (Frey, Serre, Ribet, Wiles and Taylor-Wiles), one stage per branch (`treant/01`…`treant/08`), starting from `3a5151899`, the project's setup commit (Lean 4.33.0 at the Mathlib pin, with Mathlib's cached oleans). Every number is instructions retired by Lean's own elaboration, measured module by module, so it does not depend on machine load.

## Result

**The optimized tree needs 4.85% fewer instructions and 4.32% less aggregated RSS to elaborate than `3a5151899`, over the 55,776 modules both trees have, with the same root statements and base axioms. The build disk drops by 10.5%.**

| tree | instructions | peak RSS mean | peak RSS p99 | peak RSS max | build disk |
|---|---|---|---|---|---|
| `3a5151899` (base) | 3.1298P | 6.83 GiB | 10.73 GiB | 28.58 GiB | 447 GB |
| **final (`treant/08-kernel`)** | **2.9779P (−4.85%)** | **6.53 GiB (−4.3%)** | **10.38 GiB (−3.3%)** | **27.37 GiB (−4.2%)** | **400.0 GB (−10.5%)** |

Over those modules import loading falls 5.06% and elaboration 4.80%. Peak RSS is the largest peak resident set of a single module; aggregated RSS is the sum of every module's peak, each compiled alone.

**How it is measured.** Each module is re-elaborated alone, on one thread, with synchronous elaboration (`lean -j1 -DElab.async=false` plus the lakefile options) against the tree's own compiled files, under `perf stat -e instructions:u`; peak RSS is that run's kernel-reported maximum (`wait4`), and the aggregated figure sums it over modules. The import column of the measurement repeats the run on the header alone. Repeat runs agree within ±0.02%. No module fails under synchronous elaboration, in either tree.

## What was optimized

Eight operations in the order they ran. Because this project is 60,475 library modules and a whole-tree run is about 430 core-hours, each step's effect was measured over the modules it edited, against the tree before it; the whole-project figures in the table above are the authoritative total. A step's edits also make every module that imports an edited file cheaper through its smaller `.olean`, which only the whole-project figure counts.

| operation | what it does | edits | instructions | peak RSS mean | peak RSS p99 | peak RSS max | build disk |
|---|---|---|---|---|---|---|---|
| dead_modules | deletes modules no kept file reaches | 0 of 60,475 modules | 0 | — | — | — | — |
| dead_commands | deletes inert commands (`#check`, …) | 5,603 commands in 2,167 files | 258.7T → 258.0T (−0.26% of its 2,167 modules; 0.02% of the project) | — | — | — | — |
| dead_theorems | deletes theorems and definitions nothing kept reaches | 69,174 declarations in 8,989 files | 1.431P → 1.327P (−7.25% of its 10,324 modules; 3.2% of the project) | — | — | — | — |
| merge | folds thin wrapper modules into what they wrap | 4,699 wrappers merged; 16,740 files | 1.282P → 1.233P (−3.81% on the 12,041 survivors; −7.33% counting the 4,699 modules that go) | — | — | — | — |
| imports | gives each file the exact set of imported modules it uses | 1,323,294 import lines in 48,548 files | 2.823P → 2.691P (−4.66% of its 38,305 modules; 0.9% of the project) | — | — | — | — |
| dead_modules (second pass) | deletes what the import edits orphaned | 0 of 55,776 modules | 0 | — | — | — | — |
| instances | adds shortcut instances for slow, repeated typeclass searches | 2 shortcuts in 2 files | 4.147T → 2.382T (−42.56% of its 2 modules; 0.06% of the project) | — | — | — | — |
| kernel | re-proves slowly checked `rfl`s | 0 fixed of 62 slow checks in 20 modules | 0 | — | 10.38 GiB (−3.3%) | 27.37 GiB (−4.2%) | 400.0 GB (−10.5%) |

Memory and disk were measured at base and final only. `speedup_trials` and `modularize` are not in this run; `speedup_trials` was estimated on a sample (below).

## Per module

50,845 of the 55,776 modules got cheaper and 4,931 more expensive, −151.9T instructions in total; the 4,699 modules `merge` folded away are not in the comparison.

| module | base | final | change |
|---|---|---|---|
| `P2M.Sol.S_ModularCurve_CharPModel_FibreModel_mapDomain_spPlace_eq_ord_coeffMap` | 2.00T | 421.7G | −78.9% |
| `P2M.Sol.S_LanglandsTunnell_RankinSelberg_matFourier22_kirillov_det_mul_coefficient_eq_of_cuspidal` | 1.68T | 396.8G | −76.4% |
| `P2M.Sol.S_ModularCurve_SSLevelDatum_finrank_heckeTorsion_ribbonComponentGroup_le_finrank_quotient_of_addEquiv_prod_characterLattice` | 1.06T | 323.7G | −69.6% |
| `P2M.Sol.S_ModularCurve_exists_mul_eq_of_height_one_of_natCast_mem` | 1.21T | 380.8G | −68.5% |
| `P2M.Sol.S_ModularCurve_FullLevel_exists_chartPole_otherPole_levelField_of_fixedField_of_algEquiv_framed` | 1.90T | 682.3G | −64.0% |
| `P2M.Sol.S_ModularCurve_coe_mem_modularLocalized_or_coe_inv_mem_modularLocalized` | 1.22T | 483.3G | −60.4% |
| `P2M.Sol.S_ModularCurve_PlaceSpecialization_LevelOneProlongationPair_exists_red_ne_zero_and_coeffEmb_modularUnitSeries_inv_sub_algebraMap_mem_nonunits_of_isStrictTypeOne` | 1.39T | 627.1G | −54.8% |
| `P2M.Sol.S_LanglandsTunnell_RankinSelberg_forall_rsLocalIntegral22_schwartz_centralCleared_laurentFE_of_principalSeries2_of_forall_torusZeta_fe_of_cuspidal` | 2.46T | 1.14T | −53.8% |
| `P2M.Sol.S_ModularCurve_FullLevel_Diamond_exists_chartPole_otherPole_levelField_of_fixedField_of_algEquiv_linkedScalars_of_eq_three_of_dvd` | 1.94T | 955.3G | −50.8% |
| `P2M.Sol.S_GoodReductionJacobian_BareDeformation_exists_d_eq_unitPullback_hom_obstruction_cocycle_comp_sub_map_tmul_sub_baseChange_of_local_lifts_factor_bare` | 2.55T | 1.66T | −35.0% |
| `P2M.Sol.S_ModularCurve_PlaceSpecialization_exists_isChartAt_of_not_isAffineGeomPlace` | 2.97T | 1.96T | −34.0% |
| `P2M.Sol.S_ModularCurve_PlaceSpecialization_ProlongationTuple_cuspLawInfty_of_sp_eq_spPlace_of_cuspChart` | 3.27T | 2.28T | −30.4% |

| module | base | final | change | why |
|---|---|---|---|---|
| `P2M.Sol.S_ModularCurve_FullLevel_exists_ssTube_of_residue_evalAt_mem_ssJSet` (+ `_of_eq_two`, `_of_eq_three`) | 138.2G | 182.7G | +32.2% | its imports changed shape across the import step |
| `P2M.Sol.S_ModularCurve_FullLevel_exists_rational_integral_cuspRegular_evalAt_ne_of_isRational_of_ne` | 166.5G | 210.2G | +26.2% | same |
| `Definitions.Def_Mathlib_RingTheory_Localization_BaseChange` | 16.5G | 39.6G | +139.6% | a Definitions module the import step gives a much larger exact header |
| `P2M.Sol.S_ModularCurve_finrankAlong_inclusion_qExpFunctionFieldC_residueField_eq_of_not_dvd` | 881.4G | 922.1G | +4.6% | its imports changed shape |
| `P2M.Sol.S_ModularCurve_FullLevel_valuationSubring_eq_of_gaussType_of_coprime_level` | 525.3G | 558.0G | +6.2% | same |

The drops are the dead-code stages (a module's proofs get shorter), the instances shortcuts (the first two modules) and the import step; the rises are modules whose header now lists more exact imports than the umbrella `import Mathlib` they had.

## Verification

- **Round trip.** The stage patches, applied in order to a fresh clone of `3a5151899`, reproduce this tree exactly (`diff -r -q -x .lake -x .git`).
- **From-scratch build.** `lake build P2M Definitions Theorems FinalCheck` is green, 64,485 jobs.
- **Statement guard.** `fermat_last_theorem`, `flt_pinned` and `flt_mathlib` elaborate to byte-equal statements: the guard output is identical to base's (`verify/guard_work.txt`).
- **Axioms.** `[propext, Classical.choice, Quot.sound]` for each, as in base (`verify/axioms_work.txt`).
- **`sorry`.** None in the build, as in base.
- **Size.** 60,478 → 55,779 files (−7.8%), 13,499,383 → 13,552,432 lines (+0.4%; the import step writes one import per line), 715,748 → 646,576 declarations (−9.7%), 611,659 → 546,838 theorems (−10.6%).

## `speedup_trials`, estimated

`speedup_trials` was not run on the whole project: it was estimated on 200 modules drawn at random from the final tree's 55,776 (seed 20261205, `experiments/treant-perf/speedup-sample.txt`), with the step's own screen (`treant-c4aa840`, dev) and the whole run under `perf stat -e instructions:u`.

**The extraction is the step's largest one-off cost.** The step extracts each module's proof trees (`core, occurrences, needs, tactics`) before it can find a tactic site, and this project's extract cache held the forest components but not the tactics: the corpus extraction ran once, 55,776 files in 5,242 s at 160 workers (829,131 s of per-file elaboration), 1.480P instructions. It is cached afterwards (a second run reads it in 2.3 s).

**On the sample**, with that cache: 82 of the 200 modules had tactic candidates (2,130 of them); the screen kept 726 to compile; the counted trials (`max(new) < min(base)` over three runs) kept 159 edits in 48 files — 101 dropped `simp` arguments, 38 `simpa` → term, 20 `nlinarith` → `linarith` — with a median gain of 0.11% of the file and at most 10.85%; one file exceeded the per-file budget (81 candidates skipped). Phase B spent 0.807P instructions in 6,859 s, of which about 0.583P is the build gate over the 6,869 modules that import the 48 changed files (their deterministic cost), leaving about 0.224P for the screen and the trials.

Extrapolated to all 55,776 modules: about 44,000 edits in 13,400 files, 9.5T instructions saved (0.30% of the tree's 3.13P), against about 62P for the screen and trials, 1.5P for the extraction (once) and a further rebuild of everything the edits touch. This is an estimate: the 200 modules are 0.36% of the corpus, the gate build's share of phase B is inferred from the closure's measured cost, and the kept-edit rate on 200 modules is a wide interval.

## Per-stage detail

Branches `treant/baseline` and `treant/01`…`treant/08`, each with its own README: what it changed, its counts, its effect and the diff to its predecessor.

| branch | step | edits | its own measurement |
|---|---|---|---|
| `treant/01-dead_modules` | dead_modules | 0 of 60,475 modules | 0 |
| `treant/02-dead_commands` | dead_commands | 5,603 commands in 2,167 files | −0.26% of its 2,167 modules |
| `treant/03-dead_theorems` | dead_theorems | 69,174 declarations in 8,989 files | −7.20% of its 10,324 modules |
| `treant/04-merge` | merge | 4,699 wrappers, 16,740 files | −7.33% of its footprint (3.66 points: modules gone) |
| `treant/05-imports` | imports | 1,323,294 import lines in 48,548 files | −1.09% of its 38,305 modules |
| `treant/06-dead_modules` | dead_modules (2) | 0 of 55,776 modules | 0 |
| `treant/07-instances` | instances | 2 shortcuts in 2 files | −42.56% of its 2 modules |
| `treant/08-kernel` | kernel | 0 of 62 slow checks | 0 |

The experiment artifacts (per-step patches and reports, measurement tables, configs, scripts) are under [`experiments/treant-perf/`](experiments/treant-perf/).

---

## The project's own README

The project's original README is [here](https://github.com/TitiSkywalker/fermats-last-theorem/blob/3a5151899/README.md), the text this branch replaces.

## License

This fork is licensed under the Apache License, Version 2.0 (see [LICENSE](LICENSE)), the license of the upstream project. The modifications made in this fork are Copyright 2026 Guchan Li and are released under the same license; [NOTICE](NOTICE) keeps the upstream copyright and attribution notices and describes the modifications.
