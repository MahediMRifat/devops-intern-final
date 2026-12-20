#!/usr/bin/env bash
set -euo pipefail

target_url="${1:-http://localhost:8080}"

if ! command -v curl >/dev/null 2>&1; then
  printf 'ERROR: curl is not installed\n' >&2
  exit 1
fi

body_file="$(mktemp)"
trap 'rm -f "$body_file"' EXIT

status_code=""
curl_rc=0
status_code="$(curl -sS --max-time 5 -o "$body_file" -w '%{http_code}' "$target_url")" || curl_rc=$?

if [ "$curl_rc" -ne 0 ]; then
  printf 'FAIL: request to %s failed (curl exit %s)\n' "$target_url" "$curl_rc" >&2
  exit "$curl_rc"
fi

if [ "$status_code" -eq 200 ]; then
  printf 'OK: %s returned HTTP 200\n' "$target_url"
  exit 0
fi

printf 'FAIL: %s returned HTTP %s (expected 200)\n' "$target_url" "$status_code" >&2
exit 1
