# Hardware: auto-detect from hostname (if it contains "mini" → mac-mini, else → mbp).
# Override: make run-hermes HW_TYPE=mac-mini  or  export HW_TYPE=mbp
HW_TYPE ?= $(shell hostname | grep -qi "mini" && echo "mac-mini" || echo "mbp")

SHELL := /bin/bash
.PHONY: hermes qwen build-hermes build-qwen run-hermes run-qwen status

# Interactive: ask mini or mbp, then build and run Hermes
hermes:
	@read -p "mini or mbp? " hw; \
	hw=$$(echo "$$hw" | tr '[:upper:]' '[:lower:]' | tr -d ' '); \
	[ "$$hw" = "mini" ] && hw=mac-mini; \
	[ "$$hw" != "mac-mini" ] && [ "$$hw" != "mbp" ] && { echo "Unknown: $$hw (use mini or mbp)"; exit 1; }; \
	echo "Building Hermes 3 for $$hw..."; \
	ollama create hermes-$$hw -f $$hw/hermes3-8b.mf && ollama run hermes-$$hw

# Build Hermes with GSD logic for current hardware (no prompt, uses HW_TYPE)
build-hermes:
	@echo "Building Hermes 3 for $(HW_TYPE)..."
	ollama create hermes-$(HW_TYPE) -f $(HW_TYPE)/hermes3-8b.mf

# Build then run Hermes without prompting (uses HW_TYPE)
run-hermes: build-hermes
	ollama run hermes-$(HW_TYPE)

# Interactive: ask mini or mbp, then build and run Qwen
qwen:
	@read -p "mini or mbp? " hw; \
	hw=$$(echo "$$hw" | tr '[:upper:]' '[:lower:]' | tr -d ' '); \
	[ "$$hw" = "mini" ] && hw=mac-mini; \
	[ "$$hw" != "mac-mini" ] && [ "$$hw" != "mbp" ] && { echo "Unknown: $$hw (use mini or mbp)"; exit 1; }; \
	echo "Building Qwen3 for $$hw..."; \
	ollama create qwen-$$hw -f $$hw/qwen3-30b.mf && ollama run qwen-$$hw

# Build Qwen optimized for this machine (no prompt)
build-qwen:
	@echo "Building Qwen3 for $(HW_TYPE)..."
	ollama create qwen-$(HW_TYPE) -f $(HW_TYPE)/qwen3-30b.mf

# Build then run Qwen without prompting
run-qwen: build-qwen
	ollama run qwen-$(HW_TYPE)

# Check memory pressure and active models
status:
	ollama ps
	top -l 1 | grep "PhysMem"
