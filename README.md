# Stage 07 — instances

This branch is stage 07 of Treant's performance run on this project: it adds a shortcut instance in front of a typeclass search that is repeated and slow. It is built on `treant/06-dead_modules`; the whole run is [the default branch's README](https://github.com/TitiSkywalker/fermats-last-theorem/blob/main/README.md).

## What changed

`instances` ranks the 55,776 modules by the instructions their typeclass inference takes (one counted run per module, kept in `.lake/treant/phases.jsonl`), traces the 21 heaviest in heartbeats, and groups their `[Meta.synthInstance]` searches by goal: a search that repeats and costs ≥ 25,000 heartbeats is a candidate. For each it states `instance … : C X := inferInstance` generalised over the goal's parameters, checks that it elaborates, places it where its users are, and judges it on a copy of the module: accepted when the module gets ≥ 5% cheaper and no sampled importer regresses by more than 2%. The accepted shortcuts are then built into the whole project, and the ones the build fails with are dropped by bisection.

Two rounds, 537 candidate searches, 21 traced modules. Of the 537: 175 could not be stated as an instance, 61 could not be placed, 113 failed the judge, 35 were rejected when the accepted ones were judged together, 141 broke the whole-project build and were dropped, and 2 stayed; 10 were traced modules with no candidate at all. Six builds.

| | |
|---|---|
| operation | `instances` |
| edits | 2 files, 2 shortcut instances (6 lines) |
| kept, reverted | kept 2, dropped 141 by the build and 35 by the together judgement; 6 builds (green), 52,475 s |

The two: `instance (A : ValuationSubring (AlgebraicClosure ℚ)) (E₁ : IntermediateField (IsLocalRing.ResidueField ↥A) (LaurentSeries (IsLocalRing.ResidueField ↥A))) : Algebra (IsLocalRing.ResidueField ↥A) ↥E₁ := inferInstance` (`instShortcutAlgebraInstMembershipCloseda2e88e`, in `P2M/Sol/S_ModularCurve_CharPModel_FibreModel_mapDomain_spPlace_eq_ord_coeffMap.lean`) and `noncomputable instance {A : ValuationSubring (AlgebraicClosure ℚ)} : Algebra (IsLocalRing.ResidueField ↥A) (LaurentSeries (IsLocalRing.ResidueField ↥A)) := inferInstance` (`instShortcutAlgebraLaurentSeriesClosedc5eefe`, in `P2M/Sol/S_ModularCurve_PlaceSpecialization_LevelOneProlongationPair_orderLawFixed.lean`).

## Effect

Instructions over the two modules the step changed, each re-elaborated alone against its tree's own compiled files (`scripts/det_cost.py`), the tree before the step against the step's. The judged cost of the same two modules agrees: 2,426.7G → 2,123.9G on the first and 1,977.1G → 438.4G on the second.

| tree | instructions | vs previous stage | cumulative vs base |
|---|---|---|---|
| `treant/baseline`, these 2 modules | 4.2507T | — | — |
| `treant/06-dead_modules`, the same 2 modules | 4.1468T | — | −2.44% |
| **`treant/07-instances`**, the same 2 modules | **2.3821T** | **−42.56%** | **−43.96%** |

| module | stage 06 | this stage | change |
|---|---|---|---|
| `P2M.Sol.S_ModularCurve_CharPModel_FibreModel_mapDomain_spPlace_eq_ord_coeffMap` | 1.917T | 421.7G | −78.01% |
| `P2M.Sol.S_ModularCurve_PlaceSpecialization_LevelOneProlongationPair_orderLawFixed` | 2.229T | 1.960T | −12.07% |

Together 1.765T fewer instructions, 0.06% of the project's 3.179P: the shortcuts repair two very expensive instance searches, not the tree.

## Verification

Build gate: 6 builds, the last one green over the whole project (including `FinalCheck`). The branch's tree is the work tree committed at the end of the step; its statement guard and axioms are checked on the final tree (`treant/08-kernel`) and are equal to base; `sorry`: none, as in base. Artifacts: `experiments/treant-perf/stages/07-instances/` on `main`.

## The diff

`git diff treant/06-dead_modules..treant/07-instances`, counted without this README: 2 files, 6 insertions, 0 deletions.

- `P2M/Sol/S_ModularCurve_CharPModel_FibreModel_mapDomain_spPlace_eq_ord_coeffMap.lean` +3 (`instShortcutAlgebraInstMembershipCloseda2e88e`)
- `P2M/Sol/S_ModularCurve_PlaceSpecialization_LevelOneProlongationPair_orderLawFixed.lean` +3 (`instShortcutAlgebraLaurentSeriesClosedc5eefe`)

## Where this sits

Previous stage: `treant/06-dead_modules`. Next stage: `treant/08-kernel`. Whole run: [README on `main`](https://github.com/TitiSkywalker/fermats-last-theorem/blob/main/README.md).

## The project's README

The project's original README is [here](https://github.com/TitiSkywalker/fermats-last-theorem/blob/3a5151899/README.md), the text these branches replace.
