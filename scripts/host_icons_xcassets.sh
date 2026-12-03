#!/usr/bin/env bash
# The host tiles' icons for the iOS app, from the desktop's SVGs.
#
# Writes an asset catalog (OUT/HostIcons.xcassets) with one image per icon
# of crates/core/src/host_icons.rs, named hosticon-<id>, kept as vectors and
# drawn as templates: the app tints each, as the desktop does. A system's or
# provider's mark is icons/os/<id>.svg or icons/cloud/<id>.svg; a theme
# names its SVG.
#
#     scripts/host_icons_xcassets.sh OUT
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
ASSETS="$ROOT/crates/app/assets"
TABLE="$ROOT/crates/core/src/host_icons.rs"
OUT="$1/HostIcons.xcassets"

rm -rf "$OUT"
mkdir -p "$OUT"
echo '{"info":{"author":"xcode","version":1}}' >"$OUT/Contents.json"

count=0
add() {
	local id="$1" svg="$2"
	[[ -f "$svg" ]] || { echo "$svg is not there, for the icon $id" >&2; exit 1; }
	local dir="$OUT/hosticon-$id.imageset"
	mkdir "$dir"
	cp "$svg" "$dir/$id.svg"
	cat >"$dir/Contents.json" <<JSON
{"images":[{"filename":"$id.svg","idiom":"universal"}],"info":{"author":"xcode","version":1},"properties":{"preserves-vector-representation":true,"template-rendering-intent":"template"}}
JSON
	count=$((count + 1))
}

for svg in "$ASSETS"/icons/os/*.svg "$ASSETS"/icons/cloud/*.svg; do
	add "$(basename "$svg" .svg)" "$svg"
done
# theme!("database", "icons/theme/database.svg")
while read -r id path; do
	add "$id" "$ASSETS/$path"
done < <(grep -o 'theme!("[^"]*", *"[^"]*")' "$TABLE" | sed -E 's/theme!\("([^"]*)", *"([^"]*)"\)/\1 \2/')

echo "$count host icons in $OUT"
