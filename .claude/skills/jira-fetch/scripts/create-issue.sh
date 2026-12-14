#!/usr/bin/env bash
# Usage: create-issue.sh <body.json> [jira-base-url]
set -euo pipefail
source "$(dirname "$0")/_common.sh"

[ $# -ge 1 ] || { echo "Usage: $0 <body.json> [jira-base-url]" >&2; exit 1; }
[ -f "$1" ] || { echo "Khong tim thay file: $1" >&2; exit 1; }
load_token
jira_call POST "${2:-https://jira-sds.softdreams.vn:8080}/rest/api/2/issue" "$1"
echo
