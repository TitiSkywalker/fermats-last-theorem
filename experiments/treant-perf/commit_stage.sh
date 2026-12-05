#!/bin/bash
# commit_stage.sh <NN> <step> <parent branch> <binary sha>: apply work's step patch onto treant/<NN>-<step> in the fork, commit, push
set -euo pipefail
NN=$1; STEP=$2; PARENT=$3; BIN=$4
E=/data/liguchan/Lean/Treant/local/flt-fork-e2e; F=/data/liguchan/Lean/projects/fermats-last-theorem-fork
D=${STEPDIR:-$(ls -td $E/work/.lake/treant/pipeline/*-$STEP | head -1)}
R=$D/report.json; P=$D/changes.patch
SUM=$(python3 -c "import json;r=json.load(open('$R'));print(r['summary'])")
OK=$(python3 -c "import json;r=json.load(open('$R'));print(r['ok'])")
[ "$OK" = True ] || { echo "step not ok"; exit 1; }
cd $E/branches
[ -z "$(git status --porcelain --untracked-files=no)" ] || { echo dirty; exit 1; }
git checkout -q -B treant/$NN-$STEP $PARENT
if [ -s $P ]; then
  git apply --whitespace=nowarn --index $P
  git commit -q -m "$STEP: $SUM

treant $BIN"
else
  git commit -q --allow-empty -m "$STEP: $SUM — no changes

treant $BIN"
fi
if [ "${NOCHECK:-}" != 1 ]; then
  d=$(diff -rq --exclude=.lake --exclude=.git $E/branches $E/work | head -5)
  [ -z "$d" ] || { echo "branch != work: $d"; exit 1; }
fi
git push -q -u origin treant/$NN-$STEP
git log --oneline -1; git show --stat HEAD | tail -1
