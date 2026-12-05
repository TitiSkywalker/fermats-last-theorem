#!/bin/bash
# After the kernel step: commit the branch, measure the modules it changed against the tree before
# it (prev08 = prev07 with the instances patch applied, .lake linked to the work tree's build).
set -uo pipefail
E=/data/liguchan/Lean/Treant/local/flt-fork-e2e; PY=/data/liguchan/miniconda/envs/normal/bin/python
D=$E/work/.lake/treant/pipeline/01-kernel
STEPDIR=$D $E/commit_stage.sh 08 kernel treant/07-instances ca1586c || exit 1
$E/scripts/stage_modules.py $D/report.json $E/det/mods-08.txt || exit 1
wc -l $E/det/mods-08.txt
if [ -s $E/det/mods-08.txt ]; then
  rm -rf $E/prev08; cp -a $E/prev07 $E/prev08
  git -C $E/prev08 apply --whitespace=nowarn $E/work/.lake/treant/pipeline/01-instances/changes.patch
  cd /data/liguchan/Lean/Treant
  $PY -m scripts.det_cost run $E/work $E/det/s08 --modules $E/det/mods-08.txt -w 8 > $E/det/s08.out 2>&1
  $PY -m scripts.det_cost run $E/prev08 $E/det/s08-base --modules $E/det/mods-08.txt -w 8 >> $E/det/s08.out 2>&1
  $PY -m scripts.det_cost compare $E/det/s08-base $E/det/s08 --top 5 >> $E/det/s08.out 2>&1
  cat $E/det/s08.out
else
  echo "kernel changed nothing"
fi
