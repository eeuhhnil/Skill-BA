#!/usr/bin/env bash
# Usage: update-issue.sh <issue-url> <body.json>
set -euo pipefail
source "$(dirname "$0")/_common.sh"

[ $# -ge 2 ] || { echo "Usage: $0 <issue-url> <body.json>" >&2; exit 1; }
[ -f "$2" ] || { echo "Khong tim thay file: $2" >&2; exit 1; }
load_token
parse_url "$1"
require_key
jira_call PUT "$JIRA_BASE/rest/api/2/issue/$ISSUE_KEY" "$2" > /dev/null
jq -n --arg key "$ISSUE_KEY" --arg url "$JIRA_BASE/browse/$ISSUE_KEY" '{key: $key, status: "ok", url: $url}'
