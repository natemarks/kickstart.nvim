#!/usr/bin/env bash
# Shared by deploy.sh and checkout.sh (source it; do not run it).
# Gitignored, per-machine paths under ~/.config/nvim that must survive a redeploy.
# Add a path (relative to the config dir) here when a new local-only file appears.
PRESERVE_PATHS=(spell)

# preserve_filter: read `git status --porcelain --ignored` lines on stdin and
# drop the ones that are only preserved paths (they are safe to delete + restore).
preserve_filter() {
  local line path keep
  while IFS= read -r line; do
    keep=1
    for path in "${PRESERVE_PATHS[@]}"; do
      if [[ "${line}" == "!! ${path}" || "${line}" == "!! ${path}/"* ]]; then
        keep=0
      fi
    done
    [[ "${keep}" == 1 ]] && printf '%s\n' "${line}"
  done
}

# preserve_save <config_dir> -> echoes the temp dir holding the copies
preserve_save() {
  local config="$1" stash path
  stash="$(mktemp -d)"
  for path in "${PRESERVE_PATHS[@]}"; do
    if [[ -e "${config}/${path}" ]]; then
      mkdir -p "${stash}/$(dirname "${path}")"
      cp -a "${config}/${path}" "${stash}/${path}"
    fi
  done
  echo "${stash}"
}

# preserve_restore <stash_dir> <config_dir>
preserve_restore() {
  local stash="$1" config="$2" path
  for path in "${PRESERVE_PATHS[@]}"; do
    if [[ -e "${stash}/${path}" ]]; then
      mkdir -p "${config}/$(dirname "${path}")"
      cp -a "${stash}/${path}" "${config}/${path}"
      echo "restored ${path}"
    fi
  done
  rm -rf "${stash}"
}
