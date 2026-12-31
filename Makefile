.DEFAULT_GOAL := test

export GO111MODULE := on
export SHELL := /bin/bash

GOPKG := github.com/veraison/da
GOPKG += github.com/veraison/da/dat
GOPKG += github.com/veraison/da/dat/cmd

GOMODS := ./...
include mk/lint.mk
include mk/cover.mk

GOTEST_ARGS ?= -v -race $(GOPKG)

.PHONY: test
test: ; go test $(GOTEST_ARGS)

.PHONY: presubmit
presubmit:
	@echo
	@echo ">>> Check that the coverage figures are above the thresholds in .testcoverage.yml"
	@echo
	$(MAKE) coverage
	@echo
	@echo ">>> Fix any lint error"
	@echo
	$(MAKE) lint

.PHONY: help
help:
	@echo "Available targets:"
	@echo "  * test:       run unit tests for $(GOPKG)"
	@echo "  * coverage:   check that unit test coverage is above the thresholds in .testcoverage.yml"
	@echo "  * lint:       lint sources using .golangci.yml"
	@echo "  * presubmit:  check you are ready to push your local branch to remote"
	@echo "  * help:       print this menu"
