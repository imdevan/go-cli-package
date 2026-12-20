---
title: go-cli-package
description: Package and release helper CLI
---

Package and release helper CLI.

### Example

```bash
go-cli-package completion bash
```

## Usage

```bash
go-cli-package
```

## Flags




| Flag | Type | Description |
|------|------|-------------|
| -v, --version | bool | Print version and exit |


## Available Commands


- [`build`](/commands/build) - Build package targets (Go binary and/or AUR PKGBUILD)
- [`completion`](/commands/completion) - Generate shell completion scripts
- [`init`](/commands/init) - Initialize packaging repositories (Homebrew tap and/or AUR repository)
- [`publish`](/commands/publish) - Push updated package manifests to their remotes
- [`release`](/commands/release) - Build, tag, and publish a GitHub release
- [`sync`](/commands/sync) - Sync project files with package.toml configuration
- [`tag`](/commands/tag) - Manage git tags
- [`tag-create`](/commands/tag-create) - Create and push an annotated git tag
- [`tag-delete`](/commands/tag-delete) - Delete a git tag locally and remotely
- [`tag-list`](/commands/tag-list) - List available git tags
- [`update`](/commands/update) - Update package manifests with a new version and checksums

## Source

See [root.go](https://github.com/imdevan/go-cli-package/blob/main/cmd/go-cli-package/root.go) for implementation details.
