#!/usr/bin/env bash
set -uo pipefail

# Commit (and optionally push) all TerrainTechDemo repositories.
# Usage: ./Commit.sh [message] [Push]

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
project_root="$(cd -- "${script_dir}/.." && pwd)"
cd "$project_root" || exit 1

msg="${1:-msg not set}"
push="N"
if [[ "${2:-}" == "Push" ]]; then
	push="S"
fi

echo
echo "*************************"
echo "message = [$msg]"
echo "push = [$push]"
echo "*************************"
echo

commit_and_push()
{
	local project_dir="$1"

	if [[ ! -e "${project_dir}/.git" ]]; then
		echo "Not a git repository: ${project_dir}" >&2
		return 1
	fi

	(
		cd "$project_dir" || exit 1

		echo "----------"
		echo "git status"
		echo "----------"
		git status
		echo

		echo "-------------------------"
		echo "git status (post git add)"
		echo "-------------------------"
		git add *
		echo
		git status
		echo

		echo "----------"
		echo "git commit"
		echo "----------"
		git commit -m "$msg"
		echo

		echo "------------------------"
		echo "git status (post commit)"
		echo "------------------------"
		git status
		echo

		if [[ "$push" == "S" ]]; then
			echo "--------------------"
			echo "git push (with tags)"
			echo "--------------------"
			git push
			git push --tags
			echo

			echo "----------------------"
			echo "git status (post push)"
			echo "----------------------"
			git status
			echo
		fi
	)
}

projects=(
	"TheWorld_Viewer"
	"TheWorld_GDN_Viewer"
	"TheWorld_MapManager"
	"TheWorld_MapManager_UnitTest"
	"TheWorld_Utils"
	"TheWorld_Utils_UnitTest"
	"TerrainTechDemo"
)

for project in "${projects[@]}"; do
	echo "*************************"
	echo
	echo "[$project]"
	echo
	if [[ "$project" == "TerrainTechDemo" ]]; then
		project_dir="$project_root"
	else
		project_dir="${project_root}/${project}"
	fi
	commit_and_push "$project_dir"
	echo "*************************"
	echo
done

cd "$project_root" || exit 1

read -rsp $'Premi un tasto per continuare...\n' -n 1
