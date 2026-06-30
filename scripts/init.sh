#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
SOURCE="$REPO_ROOT/template"
DOCTOR_SOURCE="$REPO_ROOT/scripts/doctor.ps1"
TARGET="."
FORCE="false"

usage() {
  cat <<'USAGE'
Usage:
  scripts/init.sh [target-path] [--force]

Installs AI Engineering OS into the target project directory.
USAGE
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --force|-f)
      FORCE="true"
      shift
      ;;
    --help|-h)
      usage
      exit 0
      ;;
    *)
      TARGET="$1"
      shift
      ;;
  esac
done

if [[ ! -d "$SOURCE" ]]; then
  echo "AI Engineering OS package not found: $SOURCE" >&2
  exit 1
fi

if [[ ! -f "$DOCTOR_SOURCE" ]]; then
  echo "AI Engineering OS doctor script not found: $DOCTOR_SOURCE" >&2
  exit 1
fi

mkdir -p "$TARGET"

conflicts=()
while IFS= read -r -d '' item; do
  name="$(basename "$item")"
  if [[ "$name" == "README.md" ]]; then
    continue
  fi
  if [[ -e "$TARGET/$name" && "$FORCE" != "true" ]]; then
    conflicts+=("$name")
  fi
done < <(find "$SOURCE" -mindepth 1 -maxdepth 1 -print0)

if [[ -e "$TARGET/scripts/doctor.ps1" && "$FORCE" != "true" ]]; then
  conflicts+=("scripts/doctor.ps1")
fi

if [[ ${#conflicts[@]} -gt 0 ]]; then
  printf 'Target already contains AI OS paths: %s. Re-run with --force to overwrite/merge.\n' "${conflicts[*]}" >&2
  exit 1
fi

while IFS= read -r -d '' item; do
  name="$(basename "$item")"
  if [[ "$name" == "README.md" ]]; then
    continue
  fi
  cp -R "$item" "$TARGET/"
done < <(find "$SOURCE" -mindepth 1 -maxdepth 1 -print0)

mkdir -p "$TARGET/scripts"
cp "$DOCTOR_SOURCE" "$TARGET/scripts/doctor.ps1"

echo "AI Engineering OS installed to $TARGET"
echo "Next: ask your agent to read AGENTS.md and execute ai/prompts/bootstrap-audit.md"
