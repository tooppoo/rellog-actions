#!/usr/bin/env bash
set -euo pipefail

# A release ID is also a Git tag and a relative path within release-notes.
if ! git check-ref-format "refs/tags/${RELEASE_ID}" >/dev/null; then
  echo "Invalid release tag: ${RELEASE_ID}" >&2
  exit 1
fi

source_file="${GITHUB_WORKSPACE}/.rellog/release-notes/${RELEASE_ID}.md"
if [[ ! -f "${source_file}" ]]; then
  echo "Release note file not found: ${source_file}" >&2
  exit 1
fi

out_dir="$(mktemp -d "${RUNNER_TEMP}/rellog-release-note.XXXXXX")"
out_file="${out_dir}/release-notes.md"

# Only the generated first-line heading is redundant. User Markdown may
# contain arbitrary level-two headings and fenced code, even in v0.2.0.
sed '1{/^## /d;}' "${source_file}" > "${out_file}"
printf 'path=%s\n' "${out_file}" >> "${GITHUB_OUTPUT}"
