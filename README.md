# rellog-actions

GitHub Actions for [rellog](https://github.com/tooppoo/rellog), compatible with the v0.2.0 managed release workflow.

Install the CLI using setup, run `rellog ready RELEASE-ID --format json` against committed release artifacts, then publish using create-gh-release. The publication wrapper does not perform the readiness check itself.

## Actions

- [`tooppoo/rellog-actions/setup`](https://github.com/tooppoo/rellog-actions/tree/main/setup)
- [`tooppoo/rellog-actions/create-gh-release`](https://github.com/tooppoo/rellog-actions/tree/main/create-gh-release)
