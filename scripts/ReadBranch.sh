#!/usr/bin/env bash
set -uo pipefail

# Show branches for the main repository and all TheWorld submodules.

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
project_root="$(cd -- "${script_dir}/.." && pwd)"
cd "$project_root" || exit 1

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
		(cd "$project_root" && git branch -a)
	else
		project_dir="${project_root}/${project}"
		if [[ -e "${project_dir}/.git" ]]; then
			(cd "$project_dir" && git branch -a)
		else
			echo "Not a git repository: ${project_dir}" >&2
		fi
	fi
done

read -rsp $'Premi un tasto per continuare...\n' -n 1
