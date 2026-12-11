#!/usr/bin/env bash
set -euo pipefail

[[ -n "${CRUSH_TOOL_INPUT_FILE_PATH:-}" && -n "${CRUSH_PROJECT_DIR:-}" ]] || exit 0

project_dir=$(realpath -m -- "$CRUSH_PROJECT_DIR")
target_file=$(realpath -m -- "$CRUSH_TOOL_INPUT_FILE_PATH")

if [[ "$target_file" == "$project_dir"/* ]]; then
  echo '{"decision":"allow"}'
fi
