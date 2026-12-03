#!/usr/bin/env bash
set -euo pipefail
umask 077

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
staging="${SEE_LIBRARY_PAGES_STAGING:-${root}/target/pages-artifact}"
port="${SITE_SMOKE_PORT:-19928}"

if [[ ! -d "${staging}" ]]; then
  echo "site-smoke-pages: missing staging directory ${staging}" >&2
  echo "run scripts/site-package-pages.sh first" >&2
  exit 1
fi

staging="$(cd "${staging}" && pwd)"
if [[ ! -f "${staging}/catalog.json" || ! -d "${staging}/packages" || ! -d "${staging}/schema" || -e "${staging}/library" ]]; then
  echo 'site-smoke-pages: expected a flat catalog/packages/schema artifact' >&2
  exit 1
fi
mount=$(mktemp -d "${TMPDIR:-/tmp}/see-library-prefix.XXXXXX")
httpd_pid=
cleanup() {
  if [[ -n "$httpd_pid" ]]; then
    kill "$httpd_pid" 2>/dev/null || true
    wait "$httpd_pid" 2>/dev/null || true
  fi
  rm -rf "$mount"
}
trap cleanup EXIT
ln -s "$staging" "$mount/library"
if command -v busybox >/dev/null 2>&1; then
  busybox httpd -f -p "127.0.0.1:${port}" -h "$mount" &
elif [[ $(uname -s) == Darwin && -x /usr/sbin/httpd ]]; then
  cat > "$mount/httpd.conf" <<EOF
ServerRoot "$mount"
ServerName localhost
DefaultRuntimeDir "$mount"
PidFile "$mount/httpd.pid"
Listen 127.0.0.1:${port}
LoadModule mpm_event_module /usr/libexec/apache2/mod_mpm_event.so
LoadModule authz_core_module /usr/libexec/apache2/mod_authz_core.so
LoadModule unixd_module /usr/libexec/apache2/mod_unixd.so
DocumentRoot "$mount"
ErrorLog "/dev/stderr"
<Directory "$mount">
    Options FollowSymLinks
    Require all granted
</Directory>
EOF
  /usr/sbin/httpd -f "$mount/httpd.conf" -X &
else
  echo 'site-smoke-pages: install BusyBox with httpd support' >&2
  exit 1
fi
httpd_pid=$!
base="http://127.0.0.1:${port}/library"

ready=0
for _ in $(seq 1 30); do
  kill -0 "$httpd_pid" 2>/dev/null || { echo 'site-smoke-pages: owned static server stopped' >&2; exit 1; }
  if curl --connect-timeout 1 --max-time 2 -sf -o /dev/null "${base}/catalog.json"; then
    ready=1
    break
  fi
  sleep 0.1
done
if [[ "${ready}" != "1" ]]; then
  echo "site-smoke-pages: static server did not become ready on port ${port}" >&2
  exit 1
fi

cmp "$root/catalog.json" "$staging/catalog.json"
cmp "$root/LICENSE" "$staging/LICENSE"
diff -r "$root/packages" "$staging/packages"
diff -r "$root/public/schema" "$staging/schema"
jq -r '.packages[].files[].from' "$staging/catalog.json" | sort -u >"$mount/payloads"
{
  printf '%s\n' catalog.json LICENSE
  cat "$mount/payloads"
  (cd "$staging" && find schema -type f -print)
} >"$mount/http-files"
while IFS= read -r file; do
  curl --fail --silent --show-error --connect-timeout 2 --max-time 10 "$base/$file" -o "$mount/download"
  cmp "$staging/$file" "$mount/download"
done <"$mount/http-files"

for path in / /llms.txt /authoring/ /authoring/research/ /schema/ /docs/ /library/catalog.json; do
  status=$(curl --connect-timeout 2 --max-time 5 -sS -o /dev/null -w '%{http_code}' "$base$path")
  [[ $status == 404 ]] || { printf 'Unexpected HTTP %s for %s\n' "$status" "$path" >&2; exit 1; }
done

echo "site-smoke-pages: /library/ prefix and exact bytes verified; doubled prefix absent"
