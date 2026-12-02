#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
staging="${SEE_LIBRARY_PAGES_STAGING:-${root}/target/pages-artifact}"

bash "$root/scripts/catalog-tool.sh" package-pages --staging "$staging"

echo "site-package-pages: staged artifact at ${staging}"
