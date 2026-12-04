#!/bin/bash
# Build the APK of every flavor in flavors/.
#   scripts/build-all.sh [--release]
# Stops at the first flavor that fails.
set -euo pipefail
cd "$(dirname "$0")/.."

for file in flavors/*.toml; do
    flavor=$(basename "$file" .toml)
    echo "==> Building $flavor"
    scripts/build-flavor.sh "$flavor" "$@"
done
