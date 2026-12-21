# rellog create GitHub Release Action

`tooppoo/rellog-actions/create-gh-release` creates a GitHub Release using an existing rellog-generated release note. It reads `.rellog/release-notes/<release-id>.md` from the caller repository root, removes only the generated first-line version heading, and passes the rest unchanged to [softprops/action-gh-release](https://github.com/softprops/action-gh-release). This preserves Markdown headings, fenced code and rellog body delimiters introduced by the managed release workflow.

This is a publication wrapper only. It does not install rellog, run `ready`, prepare or amend releases, or verify human approval or external evidence. Run a separate readiness check before publishing.

## Usage with rellog v0.2.0

Prepare and review the release before running the workflow:

```sh
rellog prepare v1.2.0 --notes notes.md --run
rellog ready v1.2.0
```

Commit the generated release note, CHANGELOG, manifest and any record changes. Review evidence and approve publication separately. For a tag-triggered workflow:

```yaml
on:
  push:
    tags:
      - 'v*'
permissions:
  contents: write
jobs:
  release:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v7
      - uses: tooppoo/rellog-actions/setup@main
        with:
          version: v0.2.0
      - name: Check release readiness
        env:
          RELEASE_ID: ${{ github.ref_name }}
        run: rellog ready "$RELEASE_ID" --format json
      - uses: tooppoo/rellog-actions/create-gh-release@main
        with:
          release-id: ${{ github.ref_name }}
          # Optionally attach files produced by preceding build steps.
```

The caller must grant `contents: write` to publish. If providing assets, use the `files` input after building them.

Historical entry-based notes can still be published by the wrapper. For their readiness checks, use the legacy CLI (v0.1.4); v0.2.0 requires a managed manifest.

## Inputs

| Input | Required | Description |
| --- | --- | --- |
| `release-id` | yes | Release ID, also used as a Git tag and to locate `.rellog/release-notes/<release-id>.md`. Must be a valid Git tag and a valid rellog release ID. |
| `files` | no | Newline-delimited asset path globs, forwarded unchanged to softprops/action-gh-release. |

## Failure behavior

The action fails before publication if the ID is not a valid Git tag, the release note is missing, or the body cannot be written. Publication failures (e.g. insufficient permissions) are reported by softprops/action-gh-release. A readable note alone is not proof of readiness: the caller must enforce the readiness gate separately.
