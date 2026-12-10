#!/usr/bin/env bash
# Shared by deploy.sh, lock-pull.sh and the Makefile role targets (source it; do not run it).
# A machine is either:
#   golden    - its lazy-lock.json is the reference; only here is `make lock-pull` allowed
#   reference - the default; its lazy-lock.json is read-only evidence for troubleshooting
# The role lives OUTSIDE ~/.config/nvim so deploys do not delete it.
# Set with `make golden-on` / `make golden-off`. NVIM_GOLDEN=1 overrides for one command.
ROLE_FILE="${NVIM_ROLE_FILE:-${HOME}/.config/nvim-role}"

is_golden() {
  [[ "${NVIM_GOLDEN:-0}" == "1" ]] && return 0
  [[ -f "${ROLE_FILE}" && "$(<"${ROLE_FILE}")" == "golden" ]]
}

role_name() {
  if is_golden; then echo golden; else echo reference; fi
}
