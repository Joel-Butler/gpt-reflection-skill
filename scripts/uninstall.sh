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
destination="$codex_home/skills/$skill_name"

if [ ! -e "$destination" ] && [ ! -L "$destination" ]; then
  echo "Not installed: $destination"
  exit 0
fi

if [ ! -L "$destination" ] || [ "$(readlink "$destination")" != "$repo_root" ]; then
  echo "Refusing to remove path not owned by this checkout: $destination" >&2
  exit 1
fi

rm "$destination"
echo "Uninstalled: $destination"
echo "Refresh or restart Codex to remove the skill from discovery."
