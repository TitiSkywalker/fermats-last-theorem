#!/bin/bash
# After the instances step: commit the branch, measure the modules it changed against the tree
# before it (prev07 = the stage-06 sources with .lake linked to the work tree's build).
set -uo pipefail
E=/data/liguchan/Lean/Treant/local/flt-fork-e2e; PY=/data/liguchan/miniconda/envs/normal/bin/python
D=$E/work/.lake/treant/pipeline/01-instances
STEPDIR=$D $E/commit_stage.sh 07 instances treant/06-dead_modules ca1586c || exit 1
$E/scripts/stage_modules.py $D/report.json $E/det/mods-07.txt || exit 1
cp $D/report.json $E/stage/experiments/treant-perf/stages/07-instances/ 2>/dev/null || { mkdir -p $E/stage/experiments/treant-perf/stages/07-instances; cp $D/report.json $E/stage/experiments/treant-perf/stages/07-instances/; }
cd /data/liguchan/Lean/Treant
$PY -m scripts.det_cost run $E/work $E/det/s07 --modules $E/det/mods-07.txt -w 8 > $E/det/s07.out 2>&1
$PY -m scripts.det_cost run $E/prev07 $E/det/s07-base --modules $E/det/mods-07.txt -w 8 >> $E/det/s07.out 2>&1
$PY -m scripts.det_cost compare $E/det/s07-base $E/det/s07 --top 5 >> $E/det/s07.out 2>&1
cat $E/det/s07.out
