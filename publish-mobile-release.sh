#!/usr/bin/env bash
set -euo pipefail

REPO="futureme43/versa"
TAG="v1.1.0"
TITLE="Versa v1.1.0"
RAW_APK="/mnt/c/Users/johnl/Downloads/versamobile.apk"
RELEASE_APK="/mnt/c/Users/johnl/Downloads/versa-v1.1.0.apk"
APK_NAME="versa-v1.1.0.apk"
HOMEPAGE="https://versamovies.site"
DESCRIPTION="Android movie & TV streaming app (APK) with a 3-tier multi-route playback engine, visual subtitle sync, Netflix/Disney+/Max/Hulu hubs, AI curation, offline downloads, and wireless Android TV remote control."
TOPICS_CSV="android,android-app,apk,movies,tv-shows,streaming,video-player,hls,subtitles,offline-playback,android-tv,remote-control,google-cast,ai-recommendations,dark-mode,oled"
NOTES_FILE="/tmp/versa-mobile-${TAG//[^a-zA-Z0-9._-]/_}-$$.md"

echo "=== 1. Validating Source APK & Computing SHA-256 ==="
if [ ! -f "$RAW_APK" ]; then
  echo "ERROR: APK not found at $RAW_APK"
  exit 1
fi

cp "$RAW_APK" "$RELEASE_APK"
APK_SIZE=$(ls -lh "$RELEASE_APK" | awk '{print $5}')
SHA256_HASH=$(sha256sum "$RELEASE_APK" | awk '{print $1}')
echo "Source: $RAW_APK"
echo "Asset:  $RELEASE_APK ($APK_SIZE)"
echo "SHA256: $SHA256_HASH"

echo "=== 2. Cleaning Zone.Identifier Files & Pushing Repo via SSH ==="
rm -f ./*:Zone.Identifier ./assets/*:Zone.Identifier ./assets/screenshots/*:Zone.Identifier 2>/dev/null || true

BRANCH=$(git rev-parse --abbrev-ref HEAD)
git add -A
if ! git diff --cached --quiet; then
  git commit -m "Publish Versa mobile $TAG portal and clean assets"
fi
git push -u origin "$BRANCH"

echo "=== 3. Checking GitHub CLI Auth ==="
gh auth status >/dev/null 2>&1 || {
  echo "ERROR: 'gh' is not authenticated. Run 'gh auth login' once and re-run this script."
  exit 1
}

echo "=== 4. Updating Repository Metadata & Topics ==="
gh repo edit "$REPO" --description "$DESCRIPTION" --homepage "$HOMEPAGE" >/dev/null || true

if [ -n "$TOPICS_CSV" ]; then
  CLEAN_TOPICS=$(echo "$TOPICS_CSV" | tr -d '[:space:]')
  gh repo edit "$REPO" --add-topic "$CLEAN_TOPICS" >/dev/null || \
    echo "Note: Topics skipped (repo may already be at GitHub's 20-topic limit)."
fi

echo "=== 5. Writing Detailed Release Notes ==="
cat << NOTES_EOF > "$NOTES_FILE"
## What's New in $TITLE

- **3-Tier Multi-Route StreamEngine** — Staggered Express racing, Smart Auto-Switch, persistent route health scoring, and real-time buffer stall failover.
- **Versa Player Pro & Visual Subtitle Sync** — Left/right gesture controls for brightness and volume boost (up to 200%), double-tap seek, Picture-in-Picture, tap-to-sync dialogue transcript alignment across 6 languages (\`EN\`, \`ES\`, \`FR\`, \`AR\`, \`PT\`, \`PB\`), and custom subtitle styling.
- **Dedicated Network Hubs, 50+ Genre Hubs & AI Versa Curator** — Browse Netflix, Disney+, Prime Video, Max, Apple TV+, and Hulu rows, 50+ curated genre/vibe hubs, voice search, and watch-history AI recommendations.
- **Multi-Profile, Kids Mode, Offline Downloads & TV Remote** — Up to 5 profiles with character avatars plus Versa Kids mode and 4-digit PIN locks, cloud-synced Watchlist and Continue Watching, concurrent offline chunk downloads, 8-character Android TV remote pairing/casting, and Global Connect chat.

## Package Details

- **Package:** \`com.versa23.versa\`
- **Version:** \`1.1.0\` (Tag \`$TAG\`)
- **File:** \`$APK_NAME\` ($APK_SIZE)
- **Direct Latest Download:** https://github.com/$REPO/releases/latest/download/$APK_NAME

## Installation on Android

1. Download \`$APK_NAME\` from **Assets** below.
2. Open the downloaded \`.apk\` file from your browser downloads or file manager.
3. If prompted, enable **Allow from this source** for your browser or file manager, then tap **Install**.

## SHA-256 Verification

\`\`\`text
$SHA256_HASH  $APK_NAME
\`\`\`
NOTES_EOF

echo "=== 6. Publishing GitHub Release $TAG & Uploading APK ==="
if gh release view "$TAG" --repo "$REPO" >/dev/null 2>&1; then
  gh release edit "$TAG" --repo "$REPO" --title "$TITLE" --notes-file "$NOTES_FILE"
  gh release upload "$TAG" "$RELEASE_APK" --repo "$REPO" --clobber
else
  gh release create "$TAG" "$RELEASE_APK" \
    --repo "$REPO" \
    --target "$BRANCH" \
    --title "$TITLE" \
    --notes-file "$NOTES_FILE"
fi

rm -f "$NOTES_FILE"

echo "=== 7. Release Published ==="
gh release view "$TAG" --repo "$REPO" --json url,tagName,assets --jq '{url: .url, tag: .tagName, assets: [.assets[].name]}'
