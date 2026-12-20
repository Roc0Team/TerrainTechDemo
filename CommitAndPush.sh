#!/usr/bin/env bash
set -uo pipefail

# Commit and push all projects, using "msg not set" when no message is provided.
# Usage: ./CommitAndPush.sh [message]

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
cd "$script_dir" || exit 1

msg="${1:-msg not set}"
exec "${script_dir}/Commit.sh" "$msg" Push
