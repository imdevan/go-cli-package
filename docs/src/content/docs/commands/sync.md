---
title: sync
description: Sync project files with package.toml configuration
---

Synchronize module path, imports, binary name, cmd directory name, completion examples, and description across files based on package.toml.

## Usage

```bash
go-cli-package sync [config-path]
```

## Flags




| Flag | Type | Description |
|------|------|-------------|
| -c, --config | string | Path to package.toml configuration file |


## Source

See [sync.go](https://github.com/imdevan/go-cli-package/blob/main/cmd/go-cli-package/sync.go) for implementation details.
