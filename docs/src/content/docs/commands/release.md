---
title: release
description: Build, tag, and publish a GitHub release
---

End-to-end release automation that:
  1. Creates and pushes an annotated git tag.
  2. Builds cross-platform binaries and creates a GitHub release via 'gh'.

Use --skip-tag or --skip-github to omit individual steps.

## Usage

```bash
go-cli-package release [version]
```

## Flags




| Flag | Type | Description |
|------|------|-------------|
| --skip-github | bool | Skip GitHub release creation (binaries won't be built) |
| --skip-tag | bool | Skip git tag creation |


## Source

See [release.go](https://github.com/imdevan/go-cli-package/blob/main/cmd/go-cli-package/release.go) for implementation details.
