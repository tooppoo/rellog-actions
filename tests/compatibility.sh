#!/usr/bin/env bash
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
project="$(mktemp -d)"
trap 'rm -rf "$project"' EXIT
cd "$project"
export GITHUB_WORKSPACE="$project"
export RUNNER_TEMP="$project"
export GITHUB_OUTPUT="$project/output"
export RELEASE_ID="v1.2.0"

rellog record create - <<'JSON'
{
  "schemaVersion": 1,
  "id": "headings",
  "revision": 1,
  "intent": "Preserve Markdown headings",
  "outcome": "Release notes keep body headings",
  "sources": ["issue:42"],
  "evidence": ["ci:compatibility"],
  "releases": {"v1.2.0": "included"}
}
JSON

cat > notes.md <<'MD'
## Features

A description.

```markdown
## Code example
```
MD

rellog prepare "$RELEASE_ID" --notes notes.md --run
rellog ready "$RELEASE_ID" --format json
source_file=".rellog/release-notes/$RELEASE_ID.md"
cp "$source_file" original.md
bash "$repo/create-gh-release/prepare-note.sh"
body="$(sed -n 's/^path=//p' "$GITHUB_OUTPUT")"
grep -Fx '## Features' "$body"
grep -Fx '## Code example' "$body"
grep -Fx '<!-- rellog:body:start -->' "$body"
grep -Fx '<!-- rellog:body:end -->' "$body"
if grep -Fx '## v1.2.0' "$body"; then
  echo 'Generated heading was not removed' >&2
  exit 1
fi
tail -n +2 original.md > expected.md
cmp expected.md "$body"
cmp original.md "$source_file"
rellog ready "$RELEASE_ID" --format json

# Historical notes remain readable without a manifest.
export RELEASE_ID=v0.1.4
printf '## v0.1.4\n\n### changed\nLegacy note.\n' > ".rellog/release-notes/$RELEASE_ID.md"
: > "$GITHUB_OUTPUT"
bash "$repo/create-gh-release/prepare-note.sh"
body="$(sed -n 's/^path=//p' "$GITHUB_OUTPUT")"
printf '\n### changed\nLegacy note.\n' > expected.md
cmp expected.md "$body"

# Missing files and traversal IDs fail before publication.
for id in v9.9.9 ../outside; do
  if RELEASE_ID="$id" bash "$repo/create-gh-release/prepare-note.sh"; then
    echo "Unexpected success for $id" >&2
    exit 1
  fi
done
