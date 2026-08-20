#!/usr/bin/env bash
# Idempotent bootstrap for this repository's runnable code.
#
# The repository ships its C++ sources and dataset inside a committed zip
# archive, so setup unpacks that archive and compiles the analysis program.
# The MATLAB Live Script (group13.mlx) is not built here: it needs a licensed
# MATLAB install, which is not available in the Cloud Agent image.
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_ROOT"

ZIP_FILE="CS _PROJECT_ 26100066_ 26100394.zip"
SRC_DIR="CS PROJ"

if [ -f "$ZIP_FILE" ]; then
  echo "Extracting $ZIP_FILE ..."
  unzip -o "$ZIP_FILE" -d .
else
  echo "WARNING: $ZIP_FILE not found; skipping extraction." >&2
fi

if [ -f "$SRC_DIR/project.cpp" ]; then
  echo "Compiling $SRC_DIR/project.cpp ..."
  g++ -O2 -std=gnu++17 -o "$SRC_DIR/project" "$SRC_DIR/project.cpp"
  echo "Built binary: $SRC_DIR/project"
else
  echo "WARNING: $SRC_DIR/project.cpp not found; skipping compile." >&2
fi

echo "Install complete."
