#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
staging="${SEE_LIBRARY_PAGES_STAGING:-${root}/target/pages-artifact}"
mkdir -p -- "$(dirname "$staging")"
staging="$(cd "$(dirname "$staging")" && pwd -P)/$(basename "$staging")"
[[ $staging != "$root" && $staging != */.. && $staging != */. && ! -L $staging ]]
[[ $root != "$staging/"* ]]
if [[ -e $staging ]]; then
  [[ -d $staging ]]
  if [[ -n $(find "$staging" -mindepth 1 -print -quit) &&
        ! ( -f $staging/.nojekyll && -f $staging/catalog.json && -d $staging/packages && -d $staging/schema ) ]]; then
    printf 'Refusing to replace an unrelated staging path: %s\n' "$staging" >&2
    exit 1
  fi
fi
scratch=$(mktemp -d "$(dirname "$staging")/.pages-artifact.XXXXXXXX")
trap 'if [[ -d $scratch ]]; then find "$scratch" -depth -delete; fi' EXIT

jq -e '
  def path: type=="string" and test("^[A-Za-z0-9._/-]+\\z") and
    (split("/") | all(. != "" and . != "." and . != ".."));
  .schema=="see.library/v2" and (.packages | type=="array" and length>0) and
  ([.packages[].id] | length==(unique|length)) and
  (all(.packages[]; (.id | type=="string" and length>0) and
    (.files | type=="array" and length>0) and (all(.files[];
      (.from | path and startswith("packages/")) and (.to | path)))))
' "$root/catalog.json" >/dev/null
jq -r '.packages[].files[].from' "$root/catalog.json" | sort -u >"$scratch/.payloads"
while IFS= read -r file; do
  [[ -f "$root/$file" ]] || { printf 'Missing catalog file: %s\n' "$file" >&2; exit 1; }
  if [[ $file == *.json ]]; then jq empty "$root/$file"; fi
done <"$scratch/.payloads"
rm -- "$scratch/.payloads"

for tree in "$root/packages" "$root/public/schema"; do
  [[ -d $tree && -z $(find "$tree" ! -type d ! -type f -print -quit) ]]
done
for schema in workflow workflow-execution execution-error app-settings project-storage-config knowledge-research; do
  [[ -f "$root/public/schema/$schema.schema.json" ]]
done
find "$root/public/schema" -type f -name '*.json' -print0 |
  while IFS= read -r -d '' schema; do
    jq -e 'type=="object" and (."$schema" | type=="string")' "$schema" >/dev/null
  done
cp -- "$root/catalog.json" "$root/LICENSE" "$scratch/"
cp -R -- "$root/packages" "$scratch/packages"
cp -R -- "$root/public/schema" "$scratch/schema"
touch "$scratch/.nojekyll"
if [[ -d $staging ]]; then find "$staging" -depth -delete; fi
mv -- "$scratch" "$staging"
printf 'Staged Library Pages at %s\n' "$staging"
