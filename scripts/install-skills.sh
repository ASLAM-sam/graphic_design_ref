#!/usr/bin/env bash
# Copies the 10 skills so Antigravity discovers them. Canonical source: .agents/skills/
# Usage: scripts/install-skills.sh [--global]
set -euo pipefail
SRC="$(cd "$(dirname "$0")/.." && pwd)/.agents/skills"
mkdir -p "$(dirname "$SRC")/../.agent/skills"
cp -r "$SRC"/. "$(dirname "$SRC")/../.agent/skills/"   # legacy path, for older Antigravity builds
echo "Workspace: .agents/skills (current) and .agent/skills (legacy) ready."
if [ "${1:-}" = "--global" ]; then
  mkdir -p "$HOME/.gemini/antigravity/skills"; cp -r "$SRC"/. "$HOME/.gemini/antigravity/skills/"
  echo "Global: ~/.gemini/antigravity/skills updated. (Newer builds may also read ~/.gemini/config/skills)"
fi
