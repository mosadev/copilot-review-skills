#!/usr/bin/env bash
set -euo pipefail
src="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
target="$(git -C "${1:-.}" rev-parse --show-toplevel)"
for skill in debate-review babysit-pr; do
  dest="$target/.github/skills/$skill"
  if [[ -e "$dest" || -L "$dest" ]]; then echo "Already exists: $dest" >&2; exit 1; fi
done
mkdir -p "$target/.github/skills"
for skill in debate-review babysit-pr; do cp -R "$src/.github/skills/$skill" "$target/.github/skills/"; done
echo "Installed skills; review and commit them in $target"
