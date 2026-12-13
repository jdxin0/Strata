#!/usr/bin/env bash
# Usage: ./start-sm75.sh (foreground); Ctrl-C stops the service.
# To run in the background: nohup ./start-sm75.sh > tuning-sm75/start.log 2>&1 < /dev/null &
# Preview without starting the service: ./start-sm75.sh --dry-run
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

# On this 2080 Ti, long-prompt prefill improved about 5%; see tuning-sm75/REPORT.md.
export STRATA_Q4_TC_TN=64
cmd=(/home/jx/LLM/Strata/.venv/bin/python terminal/serve/server.py
     --engine strata --config "$PWD/tuning-sm75/config.json" --port 18080)
if [[ ${1:-} == --dry-run && $# == 1 ]]; then
    printf 'STRATA_Q4_TC_TN=%q ' "$STRATA_Q4_TC_TN"
    printf '%q ' "${cmd[@]}"
    printf '\n'
elif [[ $# == 0 ]]; then
    exec "${cmd[@]}"
else
    printf 'Usage: %s [--dry-run]\n' "$0" >&2
    exit 2
fi
