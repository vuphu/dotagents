#!/bin/sh
set -eu

source_dir=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
agent_dir=${1:-"$HOME/.agents"}

mkdir -p "$agent_dir"

for path in AGENTS.md skills; do
    rm -rf -- "$agent_dir/$path"
    cp -R "$source_dir/$path" "$agent_dir/$path"
done
