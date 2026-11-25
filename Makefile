# Dev commands. Gates: lint, test, check (or `make verify`).
GODOT   ?= godot
GDTK    := uvx --from 'gdtoolkit>=4,<5'
GD_DIRS := src tests

.PHONY: help run editor import check lint format test verify export-web clean

help: ## list commands
	@grep -E '^[a-z-]+:.*##' $(MAKEFILE_LIST) | awk -F':.*## ' '{printf "  make %-11s %s\n", $$1, $$2}'

run: ## play the game (1280x720 window, 4x)
	$(GODOT) --path . --windowed --resolution 1280x720

editor: ## open the Godot editor
	$(GODOT) --path . -e

import: ## (re)import assets headless: after new art, new strings or a fresh clone
	$(GODOT) --headless --path . --import

check: import ## gate: main scene runs 5 s headless without script errors
	@$(GODOT) --headless --path . --quit-after 300 2>&1 | tee .godot/smoke.log | grep -E "SCRIPT ERROR|Parse Error|ERROR:" && exit 1 || echo "check: ok"

lint: ## gate: gdlint + gdformat --check
	$(GDTK) gdlint $(GD_DIRS)
	$(GDTK) gdformat --check $(GD_DIRS)

format: ## auto-format GDScript
	$(GDTK) gdformat $(GD_DIRS)

test: import ## gate: gdUnit4 suite (tests/)
	$(GODOT) --headless -s -d --remote-debug tcp://127.0.0.1:0 res://addons/gdUnit4/bin/GdUnitCmdTool.gd -a res://tests --ignoreHeadlessMode -rd reports

verify: lint test check ## all gates

export-web: ## HTML5 build for itch.io into build/web (needs the "Web" export preset + templates)
	mkdir -p build/web
	$(GODOT) --headless --path . --export-release "Web" build/web/index.html
	cd build/web && zip -qr ../a-lamp-for-the-drowned-web.zip . && echo "build/a-lamp-for-the-drowned-web.zip"

clean: ## remove build output and test reports
	rm -rf build reports
