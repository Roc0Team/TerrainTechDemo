#!/usr/bin/env bash
set -uo pipefail

# Show git status for the main repository and all TheWorld submodules.

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
cd "$script_dir" || exit 1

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
	echo
	echo "[$project]"
	echo
	if [[ "$project" == "TerrainTechDemo" ]]; then
		(cd "$script_dir" && git status)
	else
		project_dir="${script_dir}/${project}"
		if [[ -e "${project_dir}/.git" ]]; then
			(cd "$project_dir" && git status)
		else
			echo "Not a git repository: ${project_dir}" >&2
		fi
	fi
done

cd "$script_dir" || exit 1

read -rsp $'Premi un tasto per continuare...\n' -n 1
