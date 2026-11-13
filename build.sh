#!/bin/bash
# Build a single self-contained HTML practice exam with both TOGAF question pools embedded.
# Usage: ./build.sh   (re-run after editing either question pool JSON)
set -euo pipefail
DIR="$(cd "$(dirname "$0")" && pwd)"
FOUNDATION="$DIR/TOGAF10_Foundation_Question_Pool.json"
PRACTITIONER="$DIR/TOGAF10_Practitioner_Question_Pool.json"
OUT="$DIR/index.html"

for f in "$FOUNDATION" "$PRACTITIONER"; do
  [ -f "$f" ] || { echo "Missing question pool: $f" >&2; exit 1; }
  # A literal </script> inside the data would end the script block early.
  if grep -qi '</script' "$f"; then echo "Unsafe '</script' found in $f" >&2; exit 1; fi
done

cat "$DIR/template_head.html" > "$OUT"
printf 'var pools = {\n"foundation":\n' >> "$OUT"
cat "$FOUNDATION" >> "$OUT"
printf ',\n"practitioner":\n' >> "$OUT"
cat "$PRACTITIONER" >> "$OUT"
printf '\n};\n' >> "$OUT"
cat "$DIR/template_app.html" >> "$OUT"

echo "Built: $OUT ($(wc -c < "$OUT") bytes)"
