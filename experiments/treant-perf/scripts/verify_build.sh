#!/bin/bash
# From-scratch build + guard + axioms + size of the verification tree (final/tree, built from a
# fresh clone of the base commit plus the stage patches). Usage: verify_build.sh [threads]
set -uo pipefail
E=/data/liguchan/Lean/Treant/local/flt-fork-e2e; S=/data/liguchan/Lean/Treant/scripts/e2e
export TMPDIR=/data/liguchan/tmp XDG_CACHE_HOME=/data/liguchan/.cache
LEAN_NUM_THREADS=${1:-128} $S/build.sh $E/final/tree $E/verify/final_build P2M Definitions Theorems FinalCheck
TREANT_LEAN_DIR=$E/src-ca1586c/treant/lean $S/guard_check.sh $E/final/tree $E/verify/guard_final.txt FinalCheck fermat_last_theorem,flt_pinned,flt_mathlib
diff $E/verify/guard_base.txt $E/verify/guard_final.txt && echo "GUARD IDENTICAL"
$S/axioms.sh $E/final/tree $E/verify/axioms_final.txt FinalCheck fermat_last_theorem,flt_pinned,flt_mathlib
diff $E/verify/axioms_base.txt $E/verify/axioms_final.txt && echo "AXIOMS IDENTICAL"
LC_ALL=C $E/scripts/count_tree.sh $E/final/tree | tee $E/verify/count_final.txt
du -sh $E/final/tree/.lake/build | tee $E/verify/disk_final.txt
date -u
