#!/usr/bin/env bash
# Copy project defaults without linking back to this checkout.
set -euo pipefail

research=false
if [[ ${1:-} == --research ]]; then
  research=true
  shift
fi
if [[ $# != 1 || -z ${1:-} || ${1:-} == -* ]]; then
  echo "Usage: bash $0 [--research] PROJECT_DIR" >&2
  exit 2
fi

core="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
mkdir -p "$1"
project="$(cd "$1" && pwd -P)"

if [[ $research == true ]]; then
  for dir in "$project/.agents" "$project/.agents/skills"; do
    if [[ -L "$dir" || ( -e "$dir" && ! -d "$dir" ) ]]; then
      echo "Cannot safely create local skills under $dir" >&2
      exit 1
    fi
  done
  mkdir -p "$project/.agents/skills"
fi

copy_missing() {
  local target="$project/$1"
  if [[ -e "$target" || -L "$target" ]]; then
    echo "Kept $target"
  else
    cp -R "$core/$1" "$target"
    echo "Copied $target"
  fi
}

copy_missing AGENTS.md
if [[ $research == true ]]; then
  copy_missing .agents/skills/paper-summary
  copy_missing .agents/skills/research-critique
fi
