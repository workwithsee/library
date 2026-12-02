#!/usr/bin/env bash
set -euo pipefail
library_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
app_root="$(cd "$library_root/../app" && pwd -P)"
export SEE_LIBRARY_ROOT="$library_root"
(cd "$app_root" && mise run test-all -- 'package(see_library_catalog_tool)')
(cd "$library_root" && mise run quality-content)
