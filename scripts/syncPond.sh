#!/usr/bin/env bash
# Replaces public/<page>/ (served at /<page>) with a Pond static export built for that base. <page> is
# currents (the Currents submission's, from Alef's `currents` branch; the default) or pond-1 (from `pond-1`).
#
#   scripts/syncPond.sh <alef checkout> [page]   export from it, then copy
#   scripts/syncPond.sh <dist dir> [page]        copy an export made already
set -euo pipefail

src=$(cd "${1:?usage: syncPond.sh <alef checkout | dist dir>}" && pwd)
page=${2:-currents}
case $page in currents | pond-1) ;; *) echo "page '$page': currents or pond-1" >&2; exit 1 ;; esac
dest=$(cd "$(dirname "$0")/.." && pwd)/public/$page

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
# and one built for another base would load nothing here
if ! grep -q "src=\"/$page/_expo/" "$dist/index.html"; then
	echo "$dist is not a Pond export for /$page (index.html loads nothing from /$page/_expo/)" >&2
	exit 1
fi

rm -rf "$dest"
cp -R "$dist" "$dest"
# mktemp's directory is private to its owner
chmod 755 "$dest"
echo "synced $(find "$dest" -type f | wc -l | tr -d ' ') files, $(du -sh "$dest" | cut -f1) into $dest"
