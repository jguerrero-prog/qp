#!/bin/bash
# Copies the Neurosift design system (src/ui, tokens, fonts, migration count) from a pinned commit.
# Usage: scripts/sync-ui.sh [path to a flatironinstitute/neurosift clone, default ../neurosift]
set -euo pipefail

NEUROSIFT_SHA=731fe0b25b0c0c4100edfb3ae07dea40b142b3b2
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
NEUROSIFT_DIR="${1:-$ROOT/../neurosift}"
FILES=(src/ui src/css/tokens.css src/css/fonts.css design-system/migration/count.mjs)

git -C "$NEUROSIFT_DIR" fetch --quiet https://github.com/flatironinstitute/neurosift.git main-v3
STAGE="$(mktemp -d)"
git -C "$NEUROSIFT_DIR" archive "$NEUROSIFT_SHA" "${FILES[@]}" | tar -x -C "$STAGE"

mkdir -p "$ROOT/src/ui" "$ROOT/src/css"
rsync -a --delete "$STAGE/src/ui/" "$ROOT/src/ui/"
cp "$STAGE/src/css/tokens.css" "$STAGE/src/css/fonts.css" "$ROOT/src/css/"
cp "$STAGE/design-system/migration/count.mjs" "$ROOT/scripts/count.mjs"

cat >"$ROOT/src/ui/SOURCE.md" <<EOF
# Source

Copied by \`scripts/sync-ui.sh\` from [flatironinstitute/neurosift](https://github.com/flatironinstitute/neurosift/tree/$NEUROSIFT_SHA/src/ui)
at commit \`$NEUROSIFT_SHA\`, together with \`src/css/tokens.css\`, \`src/css/fonts.css\` and \`scripts/count.mjs\`
(from \`design-system/migration/count.mjs\`).

Do not edit these files here. Change them in Neurosift, then update the commit in the script and run it again.
EOF

echo "Synced ${FILES[*]} from neurosift@$NEUROSIFT_SHA"
