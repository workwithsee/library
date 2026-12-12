#!/usr/bin/env bash
set -euo pipefail
library_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
app_root="$(cd "$library_root/../app" && pwd -P)"
metadata="$(mktemp)"
trap 'rm -f "$metadata"' EXIT
cd "$app_root"
build=(bash .mise/scripts/with-design-system.sh .mise/scripts/tailwind-setup.sh --exec cargo build --locked --workspace --message-format json-render-diagnostics)
if [[ -n "${MISE_TASK_NAME:-}" ]]; then
  mise exec -- "${build[@]}" > "$metadata"
else
  "${build[@]}" > "$metadata"
fi
bash .mise/scripts/sweep.sh true >&2
binary="$(jq -ers '
  [.[] | select(.reason == "compiler-artifact" and .target.name == "see-library-catalog") | .executable | strings] |
  if length != 1 then error("Expected one canonical Library tool binary")
  else .[0] end
' "$metadata")"
"$binary" --root "$library_root" "$@"
