# Lockfile workflow (golden machine)

`lazy-lock.json` records the exact commit of every plugin. This repo keeps it
consistent across machines and rebuilds with one rule:

> **The golden machine's lockfile is the reference. Other machines only read it.**

## Roles

| Role | How it is set | `make deploy` with local lockfile changes | `make lock-pull` |
| --- | --- | --- | --- |
| `reference` (default) | no marker | prints the drift, discards the local lockfile | refuses |
| `golden` | `make golden-on` | refuses if the pins are not yet merged | allowed |

The marker is `~/.config/nvim-role` (outside the deployed directories, so deploys
keep it). `make role` shows the current role; `make golden-off` removes the marker;
`NVIM_GOLDEN=1 <command>` overrides it for a single command.

A lockfile that is identical to `origin/master` is always ignored (already merged).

## Golden machine: update the pins

1. `make deploy`, then `:Lazy sync` in nvim.
2. Use the new plugin versions for a while. Only tested pins become the reference.
3. `make lock-pull`, then branch, commit `lazy-lock.json` and open a PR.
4. After merging, the next `make deploy` ignores the now-redundant lockfile.

## Any other machine: match the golden pins

1. `make deploy`, then `:Lazy restore` (installs the exact pinned commits).
   Do **not** use `:Lazy sync` or `:Lazy update`: they move plugins past the pins.
2. Troubleshooting: `make lock-diff` lists plugins whose commit differs from this
   repo's `lazy-lock.json`. Deploy prints the same table before discarding.

## Not covered by the lockfile

Mason tools (LSP servers, debug adapters), Treesitter parsers and the Neovim
version itself are not pinned here. If a machine differs after `:Lazy restore`,
check those next (golden machine: Neovim 0.12.x).
