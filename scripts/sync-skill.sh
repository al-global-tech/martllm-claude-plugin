#!/usr/bin/env bash
# Refresh the bundled skill from the live one (https://martllm.com/SKILL.md), then
# bump "version" in plugins/martllm/.claude-plugin/plugin.json so installed copies update.
set -euo pipefail
cd "$(dirname "$0")/.."
tmp=$(mktemp)
curl -fsSL https://martllm.com/SKILL.md -o "$tmp"
head -1 "$tmp" | grep -qx -- '---' || { echo "not a SKILL.md" >&2; exit 1; }
mv "$tmp" plugins/martllm/skills/martllm/SKILL.md
git diff --stat -- plugins/martllm/skills/martllm/SKILL.md
