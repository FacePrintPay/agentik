#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
PORT="${PORT:-8080}"
hydrate_dep() {
  local repo="$1"; local dest="$HOME/github_sync/$repo"
  if [ ! -d "$dest/.git" ]; then
    echo "[C25 HYDRATE] Fetching pruned dependent $repo from GitHub..."
    mkdir -p "$(dirname "$dest")" && gh repo clone "$repo" "$dest" >/dev/null 2>&1 || true
  fi
}
[ -f schema.sql ] && command -v sqlite3 >/dev/null && sqlite3 c25_node.sqlite < schema.sql 2>/dev/null || true
curl -fsS --max-time 1 http://127.0.0 >/dev/null 2>&1 || true
if command -v uvicorn >/dev/null && [ -f app.py ]; then exec uvicorn app:app --host 0.0.0.0 --port "$PORT"; else exec python3 -m http.server "$PORT"; fi
