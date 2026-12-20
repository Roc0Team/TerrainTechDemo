#!/usr/bin/env bash
set -uo pipefail

# Switch the main repository and all submodules to the wbranch branch,
# creating it first when it does not exist.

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
		(cd "$project_root" && { git switch -c wbranch 2>/dev/null || git switch wbranch; } && git branch -a)
	else
		project_dir="${project_root}/${project}"
		if [[ -e "${project_dir}/.git" ]]; then
			(cd "$project_dir" && { git switch -c wbranch 2>/dev/null || git switch wbranch; } && git branch -a)
		else
			echo "Not a git repository: ${project_dir}" >&2
		fi
	fi
done

read -rsp $'Premi un tasto per continuare...\n' -n 1
