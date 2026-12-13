#!/bin/bash
set -e
# Adopted from the zuraffa_auth publish pipeline (publish-manager flow).

GREEN='\033[0;32m'; BLUE='\033[0;34m'; YELLOW='\033[1;33m'; RED='\033[0;31m'; NC='\033[0m'

if [ "$#" -eq 0 ]; then
    APP_DIR="$(cd "$(dirname "$0")/.." >/dev/null 2>&1; pwd -P)/packages/zuraffa_subscriptions"
    VERSION=$(grep "^version:" "$APP_DIR/pubspec.yaml" | sed 's/version: //' | tr -d '[:space:]')
    [ -z "$VERSION" ] && echo -e "${RED}Usage: $0 <version>${NC}" && exit 1
else
    VERSION=$1
fi
# Accept the fleet's prerelease line too: X.Y.Z or X.Y.Z-<prerelease>
# (e.g. 8.0.0-dev.34) — pub.dev publishes prereleases, so the gate must not
# reject the documented release line.
if ! [[ $VERSION =~ ^[0-9]+\.[0-9]+\.[0-9]+(-[0-9A-Za-z]+(\.[0-9A-Za-z]+)*)?$ ]]; then
    echo -e "${RED}Version must be semver (X.Y.Z or X.Y.Z-<prerelease>)${NC}"; exit 1
fi
BRANCH="publish-$VERSION"
ROOT_DIR="$(pwd)"
cd "$ROOT_DIR"

git diff --quiet || { echo -e "${RED}Working tree is dirty - commit or stash first.${NC}"; exit 1; }
git checkout -b "$BRANCH" 2>/dev/null || { echo -e "${RED}Branch $BRANCH already exists${NC}"; exit 1; }
echo -e "${GREEN}Created branch $BRANCH${NC}"

# Bump every package version and align in-family constraints to ^VERSION.
for pkg in "zuraffa_subscriptions"; do
    pubspec="packages/$pkg/pubspec.yaml"
    sed -i '' -E "s/^version: .*/version: $VERSION/" "$pubspec"
    sed -i '' -E "/^( *zuraffa_subscriptions: \^)/s|.*|  zuraffa_subscriptions: ^$VERSION|" "$pubspec"
    echo -e "${BLUE}$pkg -> $VERSION (in-family deps ^$VERSION)${NC}"
done

# Propagate the root CHANGELOG entry for this version into every package
# CHANGELOG (write the entry into the root CHANGELOG.md before running this
# script; otherwise a minimal entry is generated).
ENTRY=""
[ -f CHANGELOG.md ] && ENTRY=$(awk -v v="$VERSION" 'BEGIN{p=0} /^## /{{if (p) exit} if ($0 ~ "^## " v) p=1} p{{print}}' CHANGELOG.md)
if [ -z "$ENTRY" ]; then
    LAST_SUBJECT=$(git log -1 --pretty=%s)
    ENTRY="## $VERSION

- $LAST_SUBJECT"
fi
for pkg in "zuraffa_subscriptions"; do
    f="packages/$pkg/CHANGELOG.md"
    grep -q "^## $VERSION" "$f" && continue
    # Insert after a leading `# Changelog` title (with its blank line) so the
    # entry lands under the header instead of above it.
    HEADER_LINE=$(grep -n '^# ' "$f" | head -1 | cut -d: -f1)
    if [ -n "$HEADER_LINE" ] && [ "$HEADER_LINE" -le 2 ]; then
        head -n "$HEADER_LINE" "$f" > "$f.tmp"
        printf '\n' >> "$f.tmp"
        printf '%s\n\n' "$ENTRY" >> "$f.tmp"
        tail -n "+$((HEADER_LINE + 1))" "$f" >> "$f.tmp"
        # Collapse the blank line the old file may have left dangling.
        awk 'BEGIN{blank=0} {if ($0=="") {blank++; if (blank>1) next} else blank=0; print}' "$f.tmp" > "$f.tmp2"
        mv "$f.tmp2" "$f" && rm -f "$f.tmp"
    else
        printf '%s\n\n' "$ENTRY" | cat - "$f" > "$f.tmp" && mv "$f.tmp" "$f"
    fi
done

git add -A
git commit -q -m "Prepare for publishing version $VERSION"
echo -e "${GREEN}Committed publish prep for $VERSION on $BRANCH.${NC}"
echo "Next: bash scripts/publish.sh"
