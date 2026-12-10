#!/usr/bin/env bash
# Replace ~/.config/nvim and ~/.local/share/nvim with a fresh clone of the repo.
#
# DESTRUCTIVE: both directories are deleted. They are copied to *.backup only
# when no backup exists yet, so an existing backup is NOT refreshed.
# Paths listed in scripts/preserve.sh (e.g. spell/) are copied aside and restored.
# Guards (skip them with FORCE=1):
#   - refuse to run if ~/.config/nvim has uncommitted, untracked or ignored files
#     (other than the preserved paths). lazy-lock.json is special (see LOCKFILE.md):
#       - identical to origin/<branch>: ignored (already merged)
#       - different, machine role "reference" (default): discarded after printing the drift
#       - different, machine role "golden": refuses; run `make lock-pull` first
#   - ask for confirmation when a backup already exists (it will not be updated)
# Usage: scripts/deploy.sh [branch]   (default: master)
# shellcheck source=scripts/preserve.sh
source "$(dirname "${BASH_SOURCE[0]}")/preserve.sh"
# shellcheck source=scripts/role.sh
source "$(dirname "${BASH_SOURCE[0]}")/role.sh"
CONFIG="${HOME}/.config/nvim"
SHARE="${HOME}/.local/share/nvim"
CONFIG_BACKUP="${HOME}/.config/nvim.backup"
SHARE_BACKUP="${HOME}/.local/share/nvim.backup"
BRANCH="${1:-master}"
FORCE="${FORCE:-0}"

# Fetch origin/<branch> once; FETCH_HEAD is then the reference lockfile source.
FETCHED=0
if [[ -d "${CONFIG}/.git" ]] && git -C "${CONFIG}" fetch -q origin "${BRANCH}" 2>/dev/null; then
  FETCHED=1
fi

# True when the deployed lazy-lock.json is identical to origin/<branch>'s, i.e.
# its pins are already merged and deleting it loses nothing.
lockfile_is_redundant() {
  [[ "${FETCHED}" == 1 ]] && git -C "${CONFIG}" diff --quiet FETCH_HEAD -- lazy-lock.json
}

print_lock_drift() {
  [[ "${FETCHED}" == 1 ]] || return 0
  local ref
  ref="$(mktemp)"
  git -C "${CONFIG}" show FETCH_HEAD:lazy-lock.json >"${ref}" &&
    bash "$(dirname "${BASH_SOURCE[0]}")/lock-diff.sh" "${CONFIG}/lazy-lock.json" "${ref}"
  rm -f "${ref}"
}

if [[ "${FORCE}" != "1" ]]; then
  if [[ -d "${CONFIG}/.git" ]]; then
    local_files="$(git -C "${CONFIG}" status --porcelain --ignored | preserve_filter)"
    if [[ "${local_files}" == *" lazy-lock.json"* ]]; then
      if lockfile_is_redundant; then
        echo "lazy-lock.json matches origin/${BRANCH}; ignoring it."
        local_files="$(grep -v ' lazy-lock.json$' <<<"${local_files}" || true)"
      elif ! is_golden; then
        echo "Role is '$(role_name)': discarding local lazy-lock.json changes (golden pins win)."
        print_lock_drift
        local_files="$(grep -v ' lazy-lock.json$' <<<"${local_files}" || true)"
      fi
    fi
    if [[ -n "${local_files}" ]]; then
      echo "Refusing to deploy: ${CONFIG} has local files that would be deleted:" >&2
      echo "${local_files}" >&2
      if [[ "${local_files}" == *" lazy-lock.json"* ]]; then
        echo "Role is golden and lazy-lock.json has new pins: run 'make lock-pull', then commit and PR it." >&2
      fi
      echo "Commit or move them, or run again with FORCE=1." >&2
      exit 1
    fi
  fi

  if [[ -d "${CONFIG_BACKUP}" || -d "${SHARE_BACKUP}" ]]; then
    echo "A backup already exists and will NOT be refreshed:"
    for backup in "${CONFIG_BACKUP}" "${SHARE_BACKUP}"; do
      [[ -d "${backup}" ]] && echo "  ${backup} (modified $(date -r "${backup}" '+%Y-%m-%d %H:%M'))"
    done
    echo "The current ${CONFIG} and ${SHARE} will be deleted with no new backup."
    read -r -p "Continue? [y/N] " answer || answer=""
    if [[ ! "${answer}" =~ ^[Yy]$ ]]; then
      echo "Aborted."
      exit 1
    fi
  fi
fi

STASH="$(preserve_save "${CONFIG}")"

if [[ ! -d "${CONFIG_BACKUP}" ]]; then
  echo moving "${CONFIG} to ${CONFIG_BACKUP}"
  mv "${CONFIG}" "${CONFIG_BACKUP}"
fi


if [[ ! -d "${SHARE_BACKUP}" ]]; then
  echo moving "${SHARE} to ${SHARE_BACKUP}"
  mv "${SHARE}" "${SHARE_BACKUP}"
fi

rm -rf "${CONFIG}"
rm -rf "${SHARE}"

git clone https://github.com/natemarks/kickstart.nvim.git "${HOME}/.config/nvim"
git -C "${HOME}/.config/nvim" checkout "${BRANCH}"
preserve_restore "${STASH}" "${CONFIG}"
if is_golden; then
  echo "Done (role: golden). After :Lazy sync and testing, run 'make lock-pull'."
else
  echo "Done (role: reference). In nvim run ':Lazy restore' to install the golden pins (not :Lazy sync)."
fi
