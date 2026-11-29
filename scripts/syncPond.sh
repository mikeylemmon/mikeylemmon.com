#!/usr/bin/env bash
# Replaces public/currents/ (served at /currents) with a Pond 1 static export.
#
#   scripts/syncPond.sh <alef checkout>   export from it, then copy
#   scripts/syncPond.sh <dist dir>        copy an export made already
set -euo pipefail

src=$(cd "${1:?usage: syncPond.sh <alef checkout | dist dir>}" && pwd)
dest=$(cd "$(dirname "$0")/.." && pwd)/public/currents

if [[ -f $src/apps/native/app.config.js ]]; then
	dist=$(mktemp -d)
	trap 'rm -rf "$dist"' EXIT
	echo "exporting $src at $(git -C "$src" describe --always --dirty)"
	# --clear: Metro's cache does not know which router root it was built for
	(cd "$src/apps/native" && EXPO_PUBLIC_ALEF_SITE=pond npx expo export -p web --clear --output-dir "$dist")
else
	dist=$src
fi

# an export made without EXPO_PUBLIC_ALEF_SITE=pond is the dev app, and must not be published
if ! grep -q 'src="/currents/_expo/' "$dist/index.html"; then
	echo "$dist is not a Pond 1 export (index.html loads nothing from /currents/_expo/)" >&2
	exit 1
fi

rm -rf "$dest"
cp -R "$dist" "$dest"
# mktemp's directory is private to its owner
chmod 755 "$dest"
echo "synced $(find "$dest" -type f | wc -l | tr -d ' ') files, $(du -sh "$dest" | cut -f1) into $dest"
