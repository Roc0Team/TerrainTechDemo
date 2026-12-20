#!/usr/bin/env bash
set -euo pipefail

# Run the standard Godot editor binary without loading the project.
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd -- "${SCRIPT_DIR}/.." && pwd)"
VIEWER_DIR="${PROJECT_ROOT}/TheWorld_Viewer"
cd "$VIEWER_DIR"

exec "${SCRIPT_DIR}/startEditor.sh" noedit noproject
