#!/usr/bin/env bash
# Ban macOS/Linux cua fetch.ps1. Token doc tu bien moi truong CONFLUENCE_PAT
# (set 1 lan trong ~/.zshrc: export CONFLUENCE_PAT="<token>").
set -euo pipefail

URL="${1:?Usage: fetch.sh <confluence-url> [out-dir]}"
OUT_DIR="${2:-${TMPDIR:-/tmp}/claude-confluence}"

TOKEN="${CONFLUENCE_PAT:-}"
if [ -z "$TOKEN" ] && [ -f "$HOME/.zshrc" ]; then
  # Shell khong interactive (vd Claude Code) co the chua nap ~/.zshrc
  TOKEN="$(zsh -c 'source ~/.zshrc >/dev/null 2>&1; printf %s "${CONFLUENCE_PAT:-}"')"
fi
if [ -z "$TOKEN" ]; then
  echo "CONFLUENCE_PAT chua duoc set. Tao Personal Access Token trong Confluence (Avatar > Settings > Personal Access Tokens) roi them 'export CONFLUENCE_PAT=<token>' vao ~/.zshrc" >&2
  exit 1
fi

BASE="$(printf '%s' "$URL" | grep -oE '^https?://[^/]+')" || { echo "URL khong hop le: $URL" >&2; exit 1; }

api() {
  curl -sS --fail -H "Authorization: Bearer $TOKEN" -H "Accept: application/json" "$1" \
    || { echo "Goi API that bai: $1" >&2; exit 1; }
}

PAGE_ID="$(printf '%s' "$URL" | sed -nE 's#.*/pages/([0-9]+).*#\1#p; s#.*[?&]pageId=([0-9]+).*#\1#p' | head -n1)"
if [ -z "$PAGE_ID" ]; then
  SPACE_KEY="$(printf '%s' "$URL" | sed -nE 's#.*/spaces/([^/?]+)/?$#\1#p')"
  if [ -z "$SPACE_KEY" ]; then
    echo "Khong tim thay page id trong URL. Hay gui link dang .../pages/{id}/{title}" >&2
    exit 1
  fi
  PAGE_ID="$(api "$BASE/rest/api/space/$SPACE_KEY?expand=homepage" | python3 -I -c 'import json,sys; print((json.load(sys.stdin).get("homepage") or {}).get("id",""))')"
  if [ -z "$PAGE_ID" ]; then
    echo "Space '$SPACE_KEY' khong co homepage. Hay gui link toi 1 trang cu the (co /pages/{id}/)." >&2
    exit 1
  fi
fi

mkdir -p "$OUT_DIR"
api "$BASE/rest/api/content/$PAGE_ID?expand=body.storage,version,space,ancestors" | python3 -I -c '
import json, re, sys, os
c = json.load(sys.stdin)
safe = re.sub(r"-+", "-", re.sub(r"[^a-zA-Z0-9\-]", "-", c["title"]))
out = os.path.join(sys.argv[1], c["id"] + "-" + safe + ".html")
open(out, "w", encoding="utf-8").write(c["body"]["storage"]["value"])
print(json.dumps({"id": c["id"], "title": c["title"], "space": c["space"]["key"],
                  "version": c["version"]["number"], "file": out}, ensure_ascii=False, indent=2))
' "$OUT_DIR"
