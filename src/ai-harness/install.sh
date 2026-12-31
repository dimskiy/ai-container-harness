#!/usr/bin/env bash
set -euo pipefail

STAGE_DIR="/opt/ai-harness-stage"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

mkdir -p "$STAGE_DIR"
cp -R "$SCRIPT_DIR/payload/*" "$STAGE_DIR/"
cp "$SCRIPT_DIR/ai-harness-apply" /usr/local/bin/ai-harness-apply
chmod +x /usr/local/bin/ai-harness-apply
chmod -R a+rX "$STAGE_DIR"