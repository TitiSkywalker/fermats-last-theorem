#!/bin/bash
# Whole-project deterministic cost of the final work tree: full and import-header runs, then the
# comparison against the assembled base run. Usage: final_measure.sh [workers-full] [workers-head]
set -uo pipefail
E=/data/liguchan/Lean/Treant/local/flt-fork-e2e; PY=/data/liguchan/miniconda/envs/normal/bin/python
W1=${1:-96}; W2=${2:-64}
cd /data/liguchan/Lean/Treant
export TMPDIR=/data/liguchan/tmp XDG_CACHE_HOME=/data/liguchan/.cache
$PY -m scripts.det_cost run $E/work $E/det/final -w $W1 > $E/det/final.out 2>&1
$PY -m scripts.det_cost run $E/work $E/det/final.head -w $W2 --header-only > $E/det/final.head.out 2>&1
$E/scripts/det_finalize.sh
date -u
