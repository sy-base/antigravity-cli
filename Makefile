# ==============================================================================
# Google Antigravity CLI Docker Automation Profile
# ==============================================================================

# --- Configuration & Variables ---
IMAGE_NAME := antigravity-cli
IMAGE_TAG  := latest
CONTEXT_DIR := ./context

# Persistent local path for storing OAuth credentials and CLI cache configurations
CONFIG_DIR := ${HOME}/.gemini_config

# --- Core Build Actions ---

.PHONY: all
all: build

.PHONY: build
build:
	@echo "Building the Antigravity CLI container image..."
	@mkdir -p $(CONFIG_DIR)
	docker build -t $(IMAGE_NAME):$(IMAGE_TAG) $(CONTEXT_DIR)

.PHONY: run
run:
	@echo "Launching interactive Antigravity CLI sandbox workspace..."
	@mkdir -p $(CONFIG_DIR)
	docker run -it --rm \
		--name antigravity-sandbox \
		-v "$(CONFIG_DIR):/home/developer/.gemini" \
		-v "$(shell pwd):/workspace" \
		$(IMAGE_NAME):$(IMAGE_TAG)

# --- Utility & Cleanup Targets ---

.PHONY: clean
clean:
	@echo "Removing localized cache files"
	@if [ -d "$(CONFIG_DIR)" ]; then rm -rf "$(CONFIG_DIR)"; fi
	@docker builder prune -f 2>/dev/null || true

.PHONY: help
help:
	@echo "Available commands in this Makefile:"
	@echo "  make build  - Build the Docker image out of the '$(CONTEXT_DIR)' subdirectory."
	@echo "  make run    - Spin up the interactive TUI workspace sandbox environment."
	@echo "  make clean  - Clear out local session caches and purge build images."

