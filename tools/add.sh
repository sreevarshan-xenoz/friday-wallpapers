#!/usr/bin/env bash
# Rebuild manifest.json from every JPG and PNG under packs/<pack>/.
# Tags come from an optional packs/<pack>/tags.tsv: "<name><TAB>tag1,tag2".
set -euo pipefail
cd "$(dirname "$0")/.."
command -v jq >/dev/null || { echo "needs jq" >&2; exit 1; }
command -v identify >/dev/null || { echo "needs ImageMagick (identify)" >&2; exit 1; }
entries=()
while IFS= read -r -d '' f; do
  pack=$(basename "$(dirname "$f")"); file=$(basename "$f"); name=${file%.*}
  wh=$(identify -format '%w %h' "${f}[0]"); w=${wh% *}; h=${wh#* }
  tags=""
  [ -f "packs/$pack/tags.tsv" ] && tags=$(awk -F'\t' -v n="$name" '$1==n{print $2}' "packs/$pack/tags.tsv")
  entries+=("$(jq -nc --arg pack "$pack" --arg name "$name" --arg path "$f" \
    --arg sha "$(sha256sum "$f" | cut -d' ' -f1)" --argjson bytes "$(stat -c %s "$f")" \
    --argjson w "$w" --argjson h "$h" --arg tags "$tags" \
    '{pack:$pack,name:$name,path:$path,sha256:$sha,bytes:$bytes,width:$w,height:$h,tags:($tags|split(",")|map(select(.!="")))}')")
done < <(find packs -mindepth 2 -maxdepth 2 -type f \( -name '*.jpg' -o -name '*.png' \) -print0 | sort -z)
printf '%s\n' "${entries[@]:-}" | jq -s '{version:1, wallpapers: map(select(. != null))}' > manifest.json
echo "manifest.json: $(jq '.wallpapers|length' manifest.json) wallpapers"
