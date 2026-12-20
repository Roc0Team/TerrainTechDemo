#!/usr/bin/env bash
set -uo pipefail

# Create a tag in the main repository and all submodules.
# Usage: ./Tag.sh [tag-name] (default: before-porting-to-linux)

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
project_root="$(cd -- "${script_dir}/.." && pwd)"
cd "$project_root" || exit 1

TAG="${1:-before-porting-to-linux}"

projects=(
	"TerrainTechDemo"
	"TheWorld_Viewer"
	"TheWorld_GDN_Viewer"
	"TheWorld_MapManager"
	"TheWorld_MapManager_UnitTest"
	"TheWorld_Utils"
	"TheWorld_Utils_UnitTest"
)

for project in "${projects[@]}"; do
	echo "$project"
	if [[ "$project" == "TerrainTechDemo" ]]; then
		(cd "$project_root" && git tag "$TAG")
	else
		project_dir="${project_root}/${project}"
		if [[ -e "${project_dir}/.git" ]]; then
			(cd "$project_dir" && git tag "$TAG")
		else
			echo "Not a git repository: ${project_dir}" >&2
		fi
	fi
done

read -rsp $'Premi un tasto per continuare...\n' -n 1
