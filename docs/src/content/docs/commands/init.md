---
title: init
description: Initialize packaging repositories (Homebrew tap and/or AUR repository)
---

Initialize packaging repositories for the project. By default, both Homebrew tap and AUR repository are initialized.

## Usage

```bash
go-cli-package init [homebrew|aur|all]
```

## Flags




| Flag | Type | Description |
|------|------|-------------|
| -f, --force | bool | Force reinitialization, overwriting existing directories |


## Source

See [init.go](https://github.com/imdevan/go-cli-package/blob/main/cmd/go-cli-package/init.go) for implementation details.
