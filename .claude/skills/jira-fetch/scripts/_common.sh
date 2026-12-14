#!/usr/bin/env bash
# Dung chung cho cac script Jira tren macOS/Linux.
# Token lay theo thu tu: bien moi truong JIRA_PAT -> macOS Keychain (service "JIRA_PAT").

load_token() {
    JIRA_TOKEN="${JIRA_PAT:-}"
    if [ -z "$JIRA_TOKEN" ] && command -v security >/dev/null 2>&1; then
        JIRA_TOKEN="$(security find-generic-password -s JIRA_PAT -w 2>/dev/null || true)"
    fi
    if [ -z "$JIRA_TOKEN" ]; then
        echo "JIRA_PAT chua duoc set. Tao Personal Access Token trong Jira (Avatar > Profile > Personal Access Tokens) roi chay:" >&2
        echo "  security add-generic-password -U -a \"\$USER\" -s JIRA_PAT -w" >&2
        exit 1
    fi
}

parse_url() {
    JIRA_BASE="$(printf '%s' "$1" | grep -oE '^https?://[^/]+' || true)"
    if [ -z "$JIRA_BASE" ]; then
        echo "URL khong hop le: $1" >&2
        exit 1
    fi
    ISSUE_KEY="$(printf '%s' "$1" | grep -oE '[A-Z][A-Z0-9]+-[0-9]+' | head -1 || true)"
}

require_key() {
    if [ -z "$ISSUE_KEY" ]; then
        echo "Khong tim thay issue key trong URL. Hay gui link dang .../browse/{PROJECT}-{NNN}" >&2
        exit 1
    fi
}

# jira_call METHOD URL [BODY_FILE] -> in body ra stdout, loi HTTP ra stderr + exit 1.
# Header Authorization truyen qua stdin de token khong hien trong danh sach tien trinh.
jira_call() {
    local method="$1" uri="$2" body="${3:-}" tmp code
    tmp="$(mktemp)"
    local args=(-sS -k -X "$method" -H @- -H "Accept: application/json" -o "$tmp" -w '%{http_code}')
    if [ -n "$body" ]; then
        args+=(-H "Content-Type: application/json; charset=utf-8" --data-binary "@$body")
    fi
    code="$(printf 'Authorization: Bearer %s\n' "$JIRA_TOKEN" | curl "${args[@]}" "$uri")" || {
        echo "Goi API that bai: $uri" >&2; rm -f "$tmp"; exit 1; }
    if [ "$code" -lt 200 ] || [ "$code" -ge 300 ]; then
        echo "Jira tra loi (HTTP $code): $(cat "$tmp")" >&2
        rm -f "$tmp"; exit 1
    fi
    cat "$tmp"; rm -f "$tmp"
}
