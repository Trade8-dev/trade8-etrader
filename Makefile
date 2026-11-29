# SPDX-FileCopyrightText: Copyright Logically Magic Inc. <hello@logicallymagic.com>
# SPDX-FileCopyrightText: Copyright Hamid Jahanzad <Hamid@Jahanzad.com>
# SPDX-FileCopyrightText: Copyright Contributors to the Trade8:ETrader
# SPDX-License-Identifier: Apache-2.0

# Makefile — trade8-etrader (dart app (scaffold) repo, RS §4.5)
#
# Self-contained dev controls for THIS dart app (scaffold). Sources the root .env for
# fleet env, guarantees the dev infra, and uses an ABSOLUTE
# Binary paths are enrollment-recorded (BINPATH-1: captain:binary:{service_type}).
SHELL := /bin/bash

.PHONY: help build test clean

help: ## Show this help
	@echo "trade8-etrader (dart app — scaffold; pubspec.yaml missing)"

build test:
	@echo "ERROR: trade8-etrader has lib/ code but no pubspec.yaml — scaffold it first (see a sibling app repo)" >&2; exit 1

clean: ## remove .run .run/logs .tmp (no build artifacts in this repo)
	@rm -rf .run .run/logs .tmp
