#!/usr/bin/env bash
set -euo pipefail

# Start the Godot editor (or run the project with "noedit").
# Usage: startEditor.sh [noedit] [noproject]

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd -- "${SCRIPT_DIR}/.." && pwd)"
VIEWER_DIR="${PROJECT_ROOT}/TheWorld_Viewer"
cd "$VIEWER_DIR"

edit=(--editor)
if [[ "${1:-}" == "noedit" ]]; then
	edit=()
fi

project=(--path "${VIEWER_DIR}/TheWorld")
if [[ "${2:-}" == "noproject" ]]; then
	project=()
fi

# Copy all CMake-built native libraries (Debug and Release).
shopt -s nullglob
libraries=("${PROJECT_ROOT}"/build/x64/*.so)
if (( ${#libraries[@]} > 0 )); then
	cp -f "${libraries[@]}" "${VIEWER_DIR}/TheWorld/addons/twviewer/native/"
else
	echo "Warning: no .so libraries found in ${PROJECT_ROOT}/build/x64" >&2
fi
shopt -u nullglob

if [[ -n "${GODOT_BIN:-}" ]]; then
	executable="${GODOT_BIN}"
else
	executable="${PROJECT_ROOT}/../godot/bin/godot.linuxbsd.editor.x86_64"
fi

if [[ ! -x "$executable" ]]; then
	echo "Godot executable not found or not executable: $executable" >&2
	exit 1
fi

command=("$executable" "${project[@]}" "${edit[@]}" --verbose)
echo "Command: ${command[*]}"

set +e
"${command[@]}" 2>&1 | tee godot_log.txt
exit_code=${PIPESTATUS[0]}
set -e
exit "$exit_code"
