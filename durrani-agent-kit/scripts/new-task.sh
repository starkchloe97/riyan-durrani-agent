#!/usr/bin/env bash
# Creates an isolated worktree and branch for one issue.
# Usage: scripts/new-task.sh <issue-number> <short-slug>
set -euo pipefail
[ $# -eq 2 ] || { echo "usage: $0 <issue-number> <slug>" >&2; exit 1; }
git fetch origin main
branch="task/$1-$2"
dir="../$(basename "$PWD")-task-$1"
git worktree add -b "$branch" "$dir" origin/main
echo "Ready: cd $dir  (branch $branch)"
echo "Then run: claude   and ask it to use the right agent for issue #$1"
