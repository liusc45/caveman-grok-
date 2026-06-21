#!/usr/bin/env bash
# Manual install into ~/.grok (alternative to the /plugin marketplace flow).
# Idempotent: re-running overwrites cleanly, no nested folders.
set -euo pipefail

GROK_DIR="${GROK_CONFIG_DIR:-$HOME/.grok}"
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

mkdir -p "$GROK_DIR/skills" "$GROK_DIR/agents"

# Skills (sync into a fresh dir each time so re-installs don't nest folders).
# In Grok, user-invocable skills also show up as /<skill-name> slash commands.
for skill in caveman-compress caveman-commit caveman-review caveman-shrink caveman-memory; do
  rm -rf "$GROK_DIR/skills/$skill"
  cp -R "$REPO_DIR/skills/$skill" "$GROK_DIR/skills/$skill"
done

# Agents (primary + read-only reviewer subagent)
cp "$REPO_DIR/agents/caveman.md"          "$GROK_DIR/agents/"
cp "$REPO_DIR/agents/caveman-reviewer.md" "$GROK_DIR/agents/"

# Global instruction file (Grok reads AGENTS.md). Don't clobber an existing one.
if [ ! -f "$GROK_DIR/AGENTS.md" ]; then
  cp "$REPO_DIR/AGENTS.md" "$GROK_DIR/AGENTS.md"
else
  echo "note: $GROK_DIR/AGENTS.md exists — left untouched. See $REPO_DIR/AGENTS.md to merge manually."
fi

echo "caveman installed in $GROK_DIR"
echo ""
echo "  /caveman-compress lite|full|ultra|off   # toggle compression intensity"
echo "  /caveman-commit                         # commit message from staged diff"
echo "  /caveman-review                         # review the current diff"
echo "  /caveman-shrink <file>                  # compress a memory file (saves input tokens)"
echo "  /caveman-memory save|recall|forget      # persistent project memory in your Obsidian vault"
echo ""
echo "Prefer the plugin flow? In Grok run:"
echo "  /plugins   # then add this repo as a marketplace source"

command -v grok >/dev/null 2>&1 || echo "
note: 'grok' not found on PATH. Install it: curl -fsSL https://x.ai/cli/install.sh | bash"
