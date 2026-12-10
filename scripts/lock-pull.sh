#!/usr/bin/env bash
# Copy the lazy-lock.json that `:Lazy sync` updated in the deployed config
# (~/.config/nvim) into this repo, so the new pins can be committed and PR'd.
# Usage: scripts/lock-pull.sh   (run from anywhere; writes <repo>/lazy-lock.json)
set -euo pipefail
# shellcheck source=scripts/role.sh
source "$(dirname "${BASH_SOURCE[0]}")/role.sh"
if ! is_golden; then
  echo "Refusing: this machine's role is '$(role_name)', not golden." >&2
  echo "Only the golden machine's lazy-lock.json is merged. See LOCKFILE.md." >&2
  echo "If this IS the golden machine, run: make golden-on" >&2
  exit 1
fi
SRC="${HOME}/.config/nvim/lazy-lock.json"
DEST="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/lazy-lock.json"

[[ -f "${SRC}" ]] || { echo "No ${SRC}" >&2; exit 1; }
python3 -m json.tool "${SRC}" >/dev/null || { echo "${SRC} is not valid JSON" >&2; exit 1; }

cp "${SRC}" "${DEST}"
if git -C "$(dirname "${DEST}")" diff --quiet -- lazy-lock.json; then
  echo "lazy-lock.json already up to date; nothing to commit."
else
  git -C "$(dirname "${DEST}")" diff --stat -- lazy-lock.json
  echo "Copied. Next: create a branch, commit lazy-lock.json and open a PR."
fi
