#!/bin/sh
set -eu
cd "$(dirname "$0")"

if [ "$#" -ne 2 ]; then
    printf 'Usage: %s <new-generation-dir> <new-report-dir>\n' "$0" >&2
    exit 2
fi

run_python() {
    if [ -f .env ]; then
        uv run --env-file .env python "$@"
    elif [ -f ../.env ]; then
        uv run --env-file ../.env python "$@"
    elif [ -f ../.env.deepseek ]; then
        uv run --env-file ../.env.deepseek python "$@"
    else
        uv run python "$@"
    fi
}

run_python -m unit_agent.collect --tasks tasks.jsonl \
    --task supplemental-01 --task supplemental-02 --task supplemental-03 \
    --output "$1"
run_python -m unit_agent.evaluate --input "$1" --output "$2"
