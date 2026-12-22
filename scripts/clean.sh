#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

fmt_bytes() {
  numfmt --to=iec -- "$1"
}

dir_bytes() {
  local p="$1"
  if [ -e "$p" ] || [ -L "$p" ]; then
    du -sb -- "$p" | cut -f1
  else
    printf '0\n'
  fi
}

target="$root/target"
if [[ -L "$target" ]]; then
  printf 'Refusing symlink %s\n' "$target" >&2
  exit 1
fi
before="$(dir_bytes "$target")"
printf 'library before: %s\n' "$(fmt_bytes "$before")"
rm -rf -- "$target"
after="$(dir_bytes "$target")"
cleaned=$((before - after))
if [ "$cleaned" -lt 0 ]; then
  cleaned=0
fi
printf 'library after: %s\n' "$(fmt_bytes "$after")"
printf 'library cleaned: %s\n' "$(fmt_bytes "$cleaned")"
