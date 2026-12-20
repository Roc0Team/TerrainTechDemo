#!/usr/bin/env bash
set -uo pipefail

# Switch the main repository and all submodules to the main branch.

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
	echo "$project"
	if [[ "$project" == "TerrainTechDemo" ]]; then
		(cd "$script_dir" && git checkout main && git branch -a)
	else
		project_dir="${script_dir}/${project}"
		if [[ -e "${project_dir}/.git" ]]; then
			(cd "$project_dir" && git checkout main && git branch -a)
		else
			echo "Not a git repository: ${project_dir}" >&2
		fi
	fi
done

read -rsp $'Premi un tasto per continuare...\n' -n 1
