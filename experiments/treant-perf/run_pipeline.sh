#!/bin/bash
# run_pipeline.sh [binary] [extra args...]   (CONFIG overrides optimize.toml)
export TMPDIR=/data/liguchan/tmp XDG_CACHE_HOME=/data/liguchan/.cache PIP_CACHE_DIR=/data/liguchan/.cache/pip
export LEAN_NUM_THREADS=256 RUST_LOG=info
cd /data/liguchan/Lean/Treant/local/flt-fork-e2e
BIN=${1:-./treant-36374a1}; shift || true
exec /usr/bin/time -v "$BIN" optimize --config ${CONFIG:-optimize.toml} --copy-build -w 100% --report report.json "$@"
