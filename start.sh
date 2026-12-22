#!/usr/bin/env bash
# 1-command start: installs the locked packages and opens the site at http://localhost:5173
#   ./start.sh           serve the site and reload on save (Ctrl+C stops it)
#   ./start.sh --check   build the site, serve it, load the page and each of its files, then stop
# Needs Node.js 22.22.2 or later on 22, or 24.15 or later.
set -euo pipefail
cd "$(dirname "$0")"
command -v npm >/dev/null || { echo "Install Node.js 24 first: https://nodejs.org/en/download" >&2; exit 1; }
npm ci --ignore-scripts --no-audit --no-fund --loglevel=error
[ "${1:-}" = --check ] || exec npm start

npm run build --silent -- --logLevel warn
port="${PORT:-4173}"
node node_modules/vite/bin/vite.js preview --host localhost --port "$port" --strictPort >/dev/null &
pid=$!
trap 'kill "$pid" 2>/dev/null || true' EXIT
url="http://localhost:$port"
for _ in $(seq 1 60); do curl -sf -o /dev/null "$url/" && break; sleep 0.5; done
page="$(curl -sf "$url/")"
grep -q '<h1' <<< "$page" || { echo "FAILED: the page has no heading before JavaScript runs" >&2; exit 1; }
count=0
for file in $(grep -oE '(src|href)="\.?/[^"]+"' <<< "$page" | sed -E 's/^[a-z]+="\.?//; s/"$//' | sort -u); do
  type="$(curl -s -o /dev/null -w '%{http_code} %{content_type}' "$url$file")"
  case "$type" in 200\ text/html*|[!2]*) echo "FAILED: $file answered $type" >&2; exit 1 ;; esac
  printf '%-45s %s\n' "$file" "$type"
  count=$((count + 1))
done
[ "$count" -gt 0 ] || { echo "FAILED: the page names no files" >&2; exit 1; }
echo "OK: the page and its $count files answered"
