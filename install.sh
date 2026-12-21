#!/usr/bin/env bash
# Links every skill in this repo into the Codex and Claude Code skill folders.
# Existing entries that do not point at this repo are left alone and reported.
# Run with --uninstall to remove only this repo's links.
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
skill_targets=("$HOME/.agents/skills" "$HOME/.claude/skills")
# Earlier versions of this repo also linked agents and a model file here.
prune_targets=("${skill_targets[@]}" "$HOME/.claude/agents" "$HOME/.agents")
mode="${1:-install}"

if [[ $# -gt 1 ]]; then
  echo "too many arguments: $*" >&2
  echo "usage: ./install.sh [--uninstall]" >&2
  exit 2
fi

case "$mode" in
  install | --uninstall) ;;
  -h | --help)
    echo "usage: ./install.sh [--uninstall]"
    exit 0
    ;;
  *)
    echo "unknown argument: $mode" >&2
    echo "usage: ./install.sh [--uninstall]" >&2
    exit 2
    ;;
esac

points_into_repo() {
  [[ -L "$1" ]] && [[ "$(readlink "$1")" == "$repo/"* ]]
}

link() {
  local source="$1" destination="$2"
  if points_into_repo "$destination"; then
    ln -sfn "$source" "$destination"
  elif [[ -e "$destination" || -L "$destination" ]]; then
    echo "skip  $destination (exists, not managed by this repo)"
  else
    ln -s "$source" "$destination"
    echo "link  $destination"
  fi
}

unlink_managed() {
  local destination="$1"
  if points_into_repo "$destination"; then
    rm "$destination"
    echo "unlink $destination"
  fi
}

prune_stale() {
  local entry
  for entry in "$1"/*; do
    if points_into_repo "$entry" && [[ ! -e "$entry" ]]; then
      rm "$entry"
      echo "prune $entry"
    fi
  done
}

for target in "${prune_targets[@]}"; do
  prune_stale "$target"
done

for target in "${skill_targets[@]}"; do
  [[ "$mode" == "--uninstall" ]] || mkdir -p "$target"
  for skill in "$repo"/skills/*/; do
    name="$(basename "$skill")"
    if [[ "$mode" == "--uninstall" ]]; then
      unlink_managed "$target/$name"
    else
      link "${skill%/}" "$target/$name"
    fi
  done
done

if [[ "$mode" != "--uninstall" ]]; then
  echo "done. Start a new Claude Code or Codex thread to load the skills."
fi
