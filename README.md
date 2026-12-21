# rellog-actions

GitHub Actions for [rellog](https://github.com/tooppoo/rellog), for the v0.2.0 change record and release manifest workflow.

**Breaking change:** rellog v0.2.0 replaces the entry-based workflow. This documentation and the supported release workflow target v0.2.0; v0.1.x is outside the compatibility contract.

Install the CLI using setup, run `rellog ready RELEASE-ID --format json` against committed release artifacts, then publish using create-gh-release. The publication wrapper does not perform the readiness check itself.

## Actions

- [`tooppoo/rellog-actions/setup`](https://github.com/tooppoo/rellog-actions/tree/main/setup)
- [`tooppoo/rellog-actions/create-gh-release`](https://github.com/tooppoo/rellog-actions/tree/main/create-gh-release)
