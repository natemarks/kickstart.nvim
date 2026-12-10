.DEFAULT_GOAL := help
.PHONY: shellcheck restore deploy test-nvim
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

test-nvim: ## run nvim with this project's init.lua/runtimepath
	nvim -u "$(PRJ)/init.lua" --cmd "set runtimepath^=$(PRJ)"

