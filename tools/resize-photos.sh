#!/bin/sh
# Make web-sized JPEG copies of every photo in pics/ into pics/web/.
# Originals are left untouched. Re-run after adding a new photo.
# Usage: sh tools/resize-photos.sh
set -e
cd "$(dirname "$0")/.."
mkdir -p pics/web
for f in pics/*.png pics/*.jpg pics/*.jpeg; do
  [ -e "$f" ] || continue
  name=$(basename "$f"); name="${name%.*}"
  [ "$name" = "aj" ] && continue            # favicon stays as-is
  out="pics/web/$name.jpg"
  [ "$out" -nt "$f" ] && continue           # already up to date
  sips -s format jpeg -s formatOptions 70 -Z 720 "$f" --out "$out" >/dev/null
  echo "made $out"
done
