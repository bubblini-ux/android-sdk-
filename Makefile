# Android Field Guide — build and test targets.
#
# Everything is driven by POSIX shell scripts so the same commands work on a
# developer machine and inside Termux. `make` with no target runs the full
# build (syntax + lint + tests + link check).

SH ?= sh

.POSIX:
.PHONY: all build check test lint syntax links help

all: build

build:
	$(SH) scripts/build.sh

check: build

test:
	$(SH) scripts/build.sh test

lint:
	$(SH) scripts/build.sh lint

syntax:
	$(SH) scripts/build.sh syntax

links:
	$(SH) scripts/build.sh links

help:
	@echo 'Targets:'
	@echo '  make / make build  Run syntax, lint, tests, and link check'
	@echo '  make test          Run the android.sh test suite only'
	@echo '  make lint          Run shellcheck if it is installed'
	@echo '  make syntax        Parse the shell scripts with sh -n'
	@echo '  make links         Verify markdown cross-references resolve'
