#!/usr/bin/env bash
# Usage: fetch.sh <issue-url> [out-dir]
set -euo pipefail
source "$(dirname "$0")/_common.sh"

[ $# -ge 1 ] || { echo "Usage: $0 <issue-url> [out-dir]" >&2; exit 1; }
OUT_DIR="${2:-${TMPDIR:-/tmp}/claude-jira}"
load_token
parse_url "$1"
require_key
mkdir -p "$OUT_DIR"

out_file="$OUT_DIR/$ISSUE_KEY.json"
jira_call GET "$JIRA_BASE/rest/api/2/issue/$ISSUE_KEY?expand=renderedFields,changelog" > "$out_file"

jq --arg file "$out_file" '{key, summary: .fields.summary, status: .fields.status.name,
    issuetype: .fields.issuetype.name, project: .fields.project.key, file: $file}' "$out_file"
