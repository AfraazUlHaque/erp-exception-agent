#!/usr/bin/env bash
# Copy local commits into the codespace without any GitHub token in the SSH session.
# Usage: scripts/sync_codespace.sh <codespace-name>
# Makes a git bundle of main, copies it with `gh codespace cp`, and fast-forwards the
# codespace checkout from it. Fails if the codespace has diverged (no force).
set -euo pipefail

CS="${1:?codespace name required}"
GH="${GH:-gh}"
BUNDLE="$(mktemp -d)/main.bundle"

git bundle create "$BUNDLE" main
"$GH" codespace cp -c "$CS" "$BUNDLE" "remote:/tmp/main.bundle"
"$GH" codespace ssh -c "$CS" -- \
  'cd /workspaces/erp-exception-agent && git pull --ff-only /tmp/main.bundle main && git log --oneline -1'
rm -f "$BUNDLE"
