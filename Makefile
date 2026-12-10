.DEFAULT_GOAL := help
.PHONY: shellcheck restore deploy lock-pull lock-diff role golden-on golden-off test-nvim
BRANCH := master
SHELL := /bin/bash
PRJ := $(PWD)
COMMIT := $(shell git rev-parse HEAD)



help: ## Show this help.
	@fgrep -h "##" $(MAKEFILE_LIST) | fgrep -v fgrep | sed -e 's/\\$$//' | sed -e 's/##//'

shellcheck: ## use black to format python files
	( \
       git ls-files 'scripts/*.sh' |  xargs shellcheck -x --format=gcc; \
    )

stylus: ## run stylua formatter
	( \
       stylua .; \
    )
checkout: ## checkout branch to config without touching cache
	bash scripts/checkout.sh $(BRANCH)

restore: ## restore original config and share
	bash scripts/restore.sh

deploy: ## replace config and share with a fresh clone (asks first; FORCE=1 skips the guards)
	bash scripts/deploy.sh $(BRANCH)

lock-pull: ## copy lazy-lock.json from the deployed config into this repo (after :Lazy sync)
	bash scripts/lock-pull.sh

lock-diff: ## show plugin pins on this machine that differ from the repo's lazy-lock.json
	bash scripts/lock-diff.sh

role: ## show this machine's role (golden or reference)
	@source scripts/role.sh && echo "role: $$(role_name) (marker: $$ROLE_FILE)"

golden-on: ## mark this machine golden: its lazy-lock.json may be merged via lock-pull
	@source scripts/role.sh && mkdir -p "$$(dirname "$$ROLE_FILE")" && echo golden > "$$ROLE_FILE" && echo "role: golden ($$ROLE_FILE)"

golden-off: ## mark this machine reference: lazy-lock.json is read-only evidence
	@source scripts/role.sh && rm -f "$$ROLE_FILE" && echo "role: reference"

test-nvim: ## run nvim with this project's init.lua/runtimepath
	nvim -u "$(PRJ)/init.lua" --cmd "set runtimepath^=$(PRJ)"

