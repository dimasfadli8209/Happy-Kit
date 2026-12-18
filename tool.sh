#!/usr/bin/env bash
set -euo pipefail

usage() {
  printf '%s\n' 'Usage: bash tool.sh [--] [DIRECTORY]' 'Summarize immediate entries, including hidden entries.'
}

snapshot() (
  local target=$1 entry
  local files=0 directories=0 links=0 other=0

  cd -P -- "$target" || return 1
  shopt -s dotglob nullglob

  for entry in ./*; do
    if [[ -L "$entry" ]]; then
      links=$((links + 1))
    elif [[ -f "$entry" ]]; then
      files=$((files + 1))
    elif [[ -d "$entry" ]]; then
      directories=$((directories + 1))
    else
      other=$((other + 1))
    fi
  done

  printf 'Directory: %s\n' "$PWD"
  printf 'Files: %d\nDirectories: %d\nSymlinks: %d\nOther: %d\n' \
    "$files" "$directories" "$links" "$other"
)

main() {
  case "${1-}" in
    -h|--help) usage; return 0 ;;
    --) shift ;;
    -*) printf 'Unknown option: %s\n' "$1" >&2; usage >&2; return 2 ;;
  esac

  if (( $# > 1 )); then
    usage >&2
    return 2
  fi

  snapshot "${1-.}"
}

main "$@"
