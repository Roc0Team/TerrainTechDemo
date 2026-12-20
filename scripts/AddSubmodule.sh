#!/usr/bin/env bash
set -uo pipefail

# Usage: ./AddSubmodule.sh <repository-url> <local-submodule-path>
# Example: ./AddSubmodule.sh https://github.com/SergiusTheBest/plog.git plog

if (( $# < 2 )); then
	echo "Uso: $0 <url-repository> <percorso-locale-submodule>" >&2
	exit 1
fi

url="$1"
submodule_path="$2"
script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
project_root="$(cd -- "${script_dir}/.." && pwd)"
cd "$project_root" || exit 1

if ! git submodule add "$url" "$submodule_path"; then
	git submodule deinit -f "$submodule_path" >/dev/null 2>&1 || true
	rm -rf -- ".git/modules/$submodule_path"
	exit 1
fi

git submodule update --init --recursive

read -rsp $'Premi un tasto per continuare...\n' -n 1
