#!/bin/bash
set -euo pipefail

# Only run in Claude Code remote (web) sessions
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

# Verify git is available
if ! command -v git &>/dev/null; then
  echo "ERROR: git is not installed or not in PATH" >&2
  exit 1
fi

# Ensure system gitconfig exists (prevents exit code 128 on git config --system)
if [ ! -f /etc/gitconfig ]; then
  touch /etc/gitconfig 2>/dev/null || true
fi

# Verify we are inside a git repository
if ! git rev-parse --git-dir &>/dev/null; then
  echo "ERROR: Not inside a git repository" >&2
  exit 1
fi

echo "git $(git --version | cut -d' ' -f3) available — repository ready"
