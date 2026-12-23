# Thin wrapper so the commands are the same in every NodeRings repository.
# The rake tasks come from voxpupuli-test (see the Rakefile); these are the ones the CI
# workflow (voxpupuli/gha-puppet beaker.yml) runs: `rake validate lint check`,
# `rake rubocop` and `rake parallel_spec`.
RAKE ?= bundle exec rake

.PHONY: check lint fmt hooks

check: lint ## Everything CI's static and unit jobs run; changes no files
	$(RAKE) parallel_spec

lint: ## Syntax and metadata validation, puppet-lint, file checks and RuboCop
	$(RAKE) validate lint check
	$(RAKE) rubocop

fmt: ## Auto-correct RuboCop and puppet-lint offenses
	$(RAKE) rubocop:autocorrect lint_fix

hooks: ## Use the tracked git hooks (.githooks/pre-push runs `make lint`)
	git config core.hooksPath .githooks
