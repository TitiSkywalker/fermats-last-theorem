#!/bin/bash
# Size of a tree's .lean sources (outside .lake): files, lines, bytes, declarations and theorems by
# regex (a lower bound: what starts a line). The same counts as scripts/e2e/count.sh, with cat
# chunked through xargs so FLT's ~60k files do not overflow the argument list.
# Usage: count_tree.sh <tree> [excluded dir]...
set -euo pipefail
cd "$1"; shift
EX=(-not -path '*/.lake/*'); for d in "$@"; do EX+=(-not -path "./$d/*"); done
mapfile -d '' F < <(find . -name '*.lean' "${EX[@]}" -print0)
[ ${#F[@]} -gt 0 ] || { echo "files=0"; exit 0; }
cat_all() { printf '%s\0' "${F[@]}" | xargs -0 cat; }
echo "files=${#F[@]} lines=$(cat_all | wc -l) bytes=$(cat_all | wc -c)" \
  "decls=$(cat_all | grep -cE '^\s*(@\[[^]]*\]\s*)?((private|protected|noncomputable|nonrec|partial|unsafe|public)\s+)*(theorem|lemma|def|abbrev|instance|structure|class|inductive)\b' || true)" \
  "theorems=$(cat_all | grep -cE '^\s*(@\[[^]]*\]\s*)?((private|protected|nonrec|public)\s+)*(theorem|lemma)\b' || true)"
