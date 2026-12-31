#!/usr/bin/env bash
set -euo pipefail

STAGE_DIR="/opt/ai-harness-stage"
VERSION_FILE="/opt/ai-harness-version"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

# The feature version marks the blocks added by ai-harness-apply
VERSION="$(sed -n 's/^ *"version": *"\([^"]*\)".*/\1/p' "$SCRIPT_DIR/devcontainer-feature.json")"
if [ -z "$VERSION" ]; then
  echo "ai-harness: can't read version from devcontainer-feature.json" >&2
  exit 1
fi

mkdir -p "$STAGE_DIR"
cp -R "$SCRIPT_DIR/payload/." "$STAGE_DIR/"
printf '%s\n' "$VERSION" > "$VERSION_FILE"
cp "$SCRIPT_DIR/ai-harness-apply" /usr/local/bin/ai-harness-apply
chmod +x /usr/local/bin/ai-harness-apply
chmod -R a+rX "$STAGE_DIR" "$VERSION_FILE"
