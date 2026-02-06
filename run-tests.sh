#!/usr/bin/env bash
set -euo pipefail

echo "🚀 Starting agent-browser test suite"

# Resolve the directory of this script
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

cd "$ROOT_DIR"

echo "📁 Running from: $ROOT_DIR"

for test in "$ROOT_DIR"/tests/*.sh; do
  echo "▶ Running $(basename "$test")"
  bash "$test"
done

agent-browser close || true

echo "✅ All tests completed"
