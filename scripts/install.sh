#!/bin/sh
set -eu

source_dir=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
agent_dir=${1:-"$HOME/.agents"}

for folder in \
    skills
do
    rm -rf -- "$agent_dir/$folder"
    mkdir -p "$agent_dir/$folder"
    cp -R "$source_dir/$folder/." "$agent_dir/$folder/"
done
