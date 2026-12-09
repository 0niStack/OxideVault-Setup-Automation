.DEFAULT_GOAL := help
SHELL := /bin/bash

help:
	@echo "make deps      Install system packages + Rust (Ubuntu/Debian/Arch)"
	@echo "make build     Clone OxideVault at pinned ref and build release binary -> dist/"
	@echo "make demo      Run the Studio demo vault (password: @dminpw)"
	@echo "make run       Start at unlock screen (ARGS=/path/to/copy.kdbx)"
	@echo "make vulkan    Check Vulkan/display support"
	@echo "make check     Upstream fmt + clippy + tests (INTEROP=1 for KeePassXC)"
	@echo "make docker-build  Build the Linux binary inside Docker -> dist/"
	@echo "make clean     Remove src/, dist/, .demo/"

deps:
	bash 01-install/install-deps.sh
build:
	bash 02-build/build.sh
demo:
	bash 03-run/run-demo.sh
run:
	bash 03-run/run.sh $(ARGS)
vulkan:
	bash 04-test/vulkan.sh
check:
	INTEROP=$(INTEROP) bash 04-test/check.sh
docker-build:
	mkdir -p dist
	docker build -f docker/Dockerfile --target artifact --output type=local,dest=dist .
clean:
	rm -rf src dist .demo

.PHONY: help deps build demo run vulkan check docker-build clean
