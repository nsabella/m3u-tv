#!/usr/bin/env bash
# Build this fork's Android APK and publish it as a GitHub release on the
# fork, which is what the in-app updater polls (M3UTV_UPDATE_FEED_URL).
#
# Usage (from flutter_client/):
#   ./scripts/publish-fork-release.sh
#
# Before running:
#   1. Bump `version:` in pubspec.yaml (e.g. 1.4.1-nsab.1+34) and commit it.
#      The app compares its bundled pubspec version against the release asset
#      name, so a committed bump is required for the update to be seen.
#   2. Be authenticated: `gh auth login`.
#
# Publishes three assets:
#   m3u-tv-v<version>-android.apk       (the updater parses the version from
#   m3u-tv-v<version>-android.apk.sha256 the asset name)
#   m3u-tv-latest-android.apk           (byte-identical copy; the version-less
#                                        name makes this a forever-stable URL:
#                                        .../releases/latest/download/m3u-tv-latest-android.apk)
#
# Options:
#   --no-build   Reuse an APK built by a previous run (build/release/v<version>/).
#   -h, --help   Show this help.
set -euo pipefail

FLUTTER_CLIENT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$FLUTTER_CLIENT"

FORK_REPO="${FORK_REPO:-nsabella/m3u-tv}"
FEED_URL="${M3UTV_UPDATE_FEED_URL:-https://api.github.com/repos/${FORK_REPO}/releases/latest}"

NO_BUILD=false
usage() {
    sed -n '2,/^$/p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'
}
for arg in "$@"; do
    case "$arg" in
        --no-build) NO_BUILD=true ;;
        -h|--help) usage; exit 0 ;;
        *) echo "Unknown option: $arg" >&2; usage >&2; exit 1 ;;
    esac
done

version="$(sed -n 's/^version: \([0-9.]*\(-nsab\.[0-9]*\)*\)+[0-9]*$/\1/p' pubspec.yaml)"
if [[ -z "$version" ]]; then
    echo "Could not read a version: line from pubspec.yaml." >&2
    exit 1
fi
echo "Publishing version $version to $FORK_REPO"

if ! gh auth status >/dev/null 2>&1; then
    echo "gh is not authenticated — run 'gh auth login' first." >&2
    exit 1
fi

dir="build/release/v${version}"
apk="${dir}/m3u-tv-v${version}-android.apk"
sum="${apk}.sha256"
latest="${dir}/m3u-tv-latest-android.apk"

if [[ "$NO_BUILD" != true ]]; then
    mkdir -p "$dir"
    # M3UTV_SIDELOAD_UPDATER compiles in the in-app updater and adds
    # REQUEST_INSTALL_PACKAGES; the feed URL points the updater at this fork.
    flutter build apk --release \
        --dart-define=M3UTV_SIDELOAD_UPDATER=true \
        --dart-define=M3UTV_UPDATE_FEED_URL="${FEED_URL}"
    cp build/app/outputs/flutter-apk/app-release.apk "$apk"
fi

if [[ ! -f "$apk" ]]; then
    echo "Missing $apk (build it or drop it there first)." >&2
    exit 1
fi

sha256sum "$apk" > "$sum"
cp "$apk" "$latest"

notes="${dir}/notes.md"
{
    echo "Fork release of m3u-tv v${version}."
    echo
    prev_tag="$(git describe --tags --abbrev=0 2>/dev/null || true)"
    if [[ -n "$prev_tag" && "$prev_tag" != "v${version}" ]]; then
        echo "Changes since ${prev_tag}:"
        git log --oneline "${prev_tag}..HEAD" | sed 's/^/- /'
    fi
} > "$notes"

if gh release view "v${version}" --repo "$FORK_REPO" >/dev/null 2>&1; then
    echo "Release v${version} already exists on $FORK_REPO — nothing published." >&2
    exit 1
fi

gh release create "v${version}" --repo "$FORK_REPO" \
    --title "v${version}" --notes-file "$notes" \
    "$apk" "$sum" "$latest"

echo
echo "Published. Stable download URL (always newest release):"
echo "  https://github.com/${FORK_REPO}/releases/latest/download/m3u-tv-latest-android.apk"
