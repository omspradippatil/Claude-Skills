#!/usr/bin/env bash
# Refresh the upstream UI/UX Pro Max skill from nextlevelbuilder/ui-ux-pro-max-skill main.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"

if ! command -v git >/dev/null 2>&1; then
  echo "Error: git is required to retrieve the upstream UI/UX Pro Max skill." >&2
  exit 1
fi

TMP_DIR="$(mktemp -d)"
cleanup() { rm -rf "${TMP_DIR}"; }
trap cleanup EXIT

git clone --depth 1 https://github.com/nextlevelbuilder/ui-ux-pro-max-skill.git "${TMP_DIR}/upstream" >/dev/null

UPSTREAM_SKILL="${TMP_DIR}/upstream/.claude/skills/ui-ux-pro-max"
if [[ ! -s "${UPSTREAM_SKILL}/SKILL.md" || ! -s "${UPSTREAM_SKILL}/references/quick-reference.md" || ! -s "${UPSTREAM_SKILL}/references/pro-rules.md" ]]; then
  echo "Error: required upstream UI/UX Pro Max skill files are missing." >&2
  exit 1
fi

rm -rf "${REPO_ROOT}/.agents/skills/ui-ux-pro-max" "${REPO_ROOT}/.claude/skills/ui-ux-pro-max"
mkdir -p "${REPO_ROOT}/.agents/skills" "${REPO_ROOT}/.claude/skills"
cp -R "${UPSTREAM_SKILL}" "${REPO_ROOT}/.agents/skills/ui-ux-pro-max"
cp -R "${UPSTREAM_SKILL}" "${REPO_ROOT}/.claude/skills/ui-ux-pro-max"

echo "Updated UI/UX Pro Max from upstream main in both platform skill directories. Review the diff before committing."
