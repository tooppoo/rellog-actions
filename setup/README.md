# rellog setup GitHub Action

`tooppoo/rellog-actions/setup` installs the `rellog` CLI using the upstream [install.sh](https://github.com/tooppoo/rellog/blob/main/install.sh). The installer downloads the release archive and verifies its SHA-256 checksum using the same release's `checksums.txt`.

## Usage

```yaml
- uses: tooppoo/rellog-actions/setup@main
  with:
    version: v0.2.0
```

Omit `version` to install the latest release. The action version and CLI version are independent. Pin the CLI version for reproducible release workflows, or use `v0.1.4` for legacy entry-based releases.

## Inputs

| Input | Required | Default | Description |
| --- | --- | --- | --- |
| `version` | no | latest release | GitHub Release tag of the rellog CLI, e.g. `v0.2.0`. |

A leading `refs/tags/` is removed. If omitted, the installer resolves the latest release using its `VERSION` asset. The setup action only installs the executable on PATH; it does not check out the caller repository or run a readiness check.

## Supported runners

| `runner.os` | `runner.arch` |
| --- | --- |
| `Linux` | `X64` |
| `Linux` | `ARM64` |
| `macOS` | `X64` |
| `macOS` | `ARM64` |

Windows is not supported by this installer, even though upstream publishes Windows archives.

## Failure behavior

Installation fails if the installer, requested release, platform archive or required tools are unavailable, or if download, checksum verification or extraction fails. The installer is fetched from upstream main; pinning the CLI version pins the release assets, not the installer script.
