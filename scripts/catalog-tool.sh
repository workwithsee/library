#!/usr/bin/env bash
set -euo pipefail
library_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
app_root="$(cd "$library_root/../app" && pwd -P)"
metadata="$(mktemp)"
trap 'rm -f "$metadata"' EXIT
cd "$app_root"
bash .mise/scripts/tailwind-setup.sh --exec cargo nextest list --cargo-profile test --workspace --list-type binaries-only --message-format json > "$metadata"
bash .mise/scripts/sweep.sh true >&2
binary="$(jq -er '
  ."rust-build-meta" as $build |
  [$build."non-test-binaries"[][] | select(.name == "see-library-catalog" and .kind == "bin-exe")] |
  if length != 1 then error("Expected one canonical Library tool binary")
  else $build."target-directory" + "/" + .[0].path end
' "$metadata")"
"$binary" --root "$library_root" "$@"
