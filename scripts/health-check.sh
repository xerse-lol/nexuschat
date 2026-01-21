#!/usr/bin/env bash
set -euo pipefail

DOMAIN="${DOMAIN:-https://nexuschat.live}"
WEB_ROOT="${WEB_ROOT:-/var/www/nexuschat}"

curl -fsI "$DOMAIN/" | head -n 1
curl -fsI "$DOMAIN/dashboard" | head -n 1

INDEX_FILE="${WEB_ROOT}/index.html"
if [ ! -f "$INDEX_FILE" ]; then
  echo "Missing ${INDEX_FILE}" >&2
  exit 1
fi

ASSET=$(grep -o "assets/[^\"']*\\.js" "$INDEX_FILE" | head -n 1 || true)
if [ -z "$ASSET" ]; then
  echo "No JS asset found in ${INDEX_FILE}" >&2
  exit 1
fi

curl -fsI "${DOMAIN}/${ASSET}" | head -n 1

if [ -n "${SUPABASE_URL:-}" ]; then
  if ! grep -R "$SUPABASE_URL" "$WEB_ROOT/assets"/*.js >/dev/null 2>&1; then
    echo "Supabase URL not found in bundle." >&2
    exit 1
  fi
fi

echo "Health check OK."
