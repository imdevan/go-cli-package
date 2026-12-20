# Justfile setup
# ================================================================================
set shell := ["zsh", "-cu"]

PACKAGE := "go-cli-package"
PACKAGE_BIN := "./bin/" + PACKAGE
PACKAGE_CMD := "./cmd/" + PACKAGE

cli_docs := "bin/go-cli-docs"
# This repo is go-cli-package itself, so package recipes use the local build
cli_pack := PACKAGE_BIN

default:
	@just --choose

_install-docs:
	@if [ ! -f ./bin/go-cli-docs ]; then \
		echo "📥 Installing go-cli-docs..."; \
		GOBIN="{{justfile_directory()}}/bin" "$(go env GOROOT)/bin/go" install github.com/imdevan/go-cli-docs/cmd/go-cli-docs@latest; \
	fi



# Build
# ================================================================================

build:
	go build -o {{PACKAGE_BIN}} {{PACKAGE_CMD}}
	@size=$(wc -c < {{PACKAGE_BIN}}); \
	echo "Build size: $(awk -v s="$size" 'BEGIN {printf "%.2f MB", s/1048576}')"

build-run:
	go build -o {{PACKAGE_BIN}} {{PACKAGE_CMD}} && {{PACKAGE_BIN}}

watch:
	@rg --files | entr -r sh -c 'sleep 0.5; go build -o {{PACKAGE_BIN}} {{PACKAGE_CMD}}'

dev-build:
	go build -gcflags "all=-N -l" -o {{PACKAGE_BIN}} {{PACKAGE_CMD}}

# Install local build globally
install: build
	@dest=/usr/local/bin/{{PACKAGE}}; \
	if [ -w "$(dirname $dest)" ] && { [ ! -e "$dest" ] || [ -w "$dest" ]; }; then \
		install -m 0755 {{PACKAGE_BIN}} "$dest"; \
	else \
		echo "🔐 $dest needs elevated permissions, using sudo"; \
		sudo install -m 0755 {{PACKAGE_BIN}} "$dest"; \
	fi; \
	echo "✅ Installed $dest"

# Uninstall local build globally
uninstall:
	@dest=/usr/local/bin/{{PACKAGE}}; \
	if [ -w "$(dirname $dest)" ]; then rm -f "$dest"; else sudo rm -f "$dest"; fi; \
	echo "🗑️  Removed $dest"

test:
	go test ./...

test-verbose:
	go test -v ./...

clean:
	rm -rf bin

# Documentation
# ================================================================================

docs-init args="": _install-docs
	{{cli_docs}} init {{args}}

docs-generate args="": _install-docs
	{{cli_docs}} generate {{args}}

docs-dev args="": _install-docs
	{{cli_docs}} watch {{args}} & cd docs && bun install && bun run dev

docs-build: docs-generate
	@echo "🏗️  Building documentation site..."
	cd docs && NODE_ENV=production bun run build

docs-preview:
	@echo "👀 Previewing built documentation..."
	cd docs && bun run preview

docs-clean:
	@echo "🧹 Cleaning documentation build artifacts..."
	rm -rf docs/dist docs/.astro docs/node_modules docs/src/content/docs/api

# Package management
# ================================================================================

# Rename package based on internal/package/package.toml or pass a config path
sync args="": build
	{{cli_pack}} sync {{args}}

# Github tag management

tag-list: build
	{{cli_pack}} tag list

tag version="": build
	{{cli_pack}} tag create {{version}}

tag-delete version="": build
	{{cli_pack}} tag delete {{version}}

# Github release (calls tag)

release version="": build
	{{cli_pack}} release {{version}}

# Pipeline init

init-homebrew: build
	{{cli_pack}} init homebrew

init-aur: build
	{{cli_pack}} init aur

init: build
	{{cli_pack}} init all

# Package updates

update-homebrew version="": build
	{{cli_pack}} update homebrew {{version}}

update-aur version="": build
	{{cli_pack}} update aur {{version}}

update version="": build
	{{cli_pack}} update all {{version}}

# Publish

publish-homebrew version="": build
	{{cli_pack}} publish homebrew {{version}}

publish-aur version="": build
	{{cli_pack}} publish aur {{version}}

publish version="": build
	{{cli_pack}} publish all {{version}}
