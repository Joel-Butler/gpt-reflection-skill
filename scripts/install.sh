#!/usr/bin/env bash
set -euo pipefail

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
repo_root=$(CDPATH= cd -- "$script_dir/.." && pwd)
skill_name=$(sed -n 's/^name:[[:space:]]*//p' "$repo_root/SKILL.md" | head -n 1)

if [ -z "$skill_name" ]; then
  echo "Could not determine the skill name from $repo_root/SKILL.md" >&2
  exit 1
fi

codex_home=${CODEX_HOME:-"$HOME/.codex"}
skills_dir="$codex_home/skills"
destination="$skills_dir/$skill_name"

mkdir -p "$skills_dir"

if [ -e "$destination" ] || [ -L "$destination" ]; then
  if [ -L "$destination" ] && [ "$(readlink "$destination")" = "$repo_root" ]; then
    echo "Already installed: $destination -> $repo_root"
    exit 0
  fi

  echo "Refusing to overwrite existing path: $destination" >&2
  echo "Remove it manually only if you are sure it is not needed." >&2
  exit 1
fi

ln -s "$repo_root" "$destination"
echo "Installed: $destination -> $repo_root"
echo "Refresh or restart Codex to discover the skill."
