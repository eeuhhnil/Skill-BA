#!/usr/bin/env bash
# GET bat ky endpoint REST nao. Usage: get.sh <path-hoac-full-url>
# Vd: get.sh "/rest/agile/1.0/board/436/sprint?state=active,future"
set -euo pipefail
source "$(dirname "$0")/_common.sh"

[ $# -ge 1 ] || { echo "Usage: $0 <path-or-url>" >&2; exit 1; }
load_token
case "$1" in
    http*) uri="$1" ;;
    *) uri="https://jira-sds.softdreams.vn:8080$1" ;;
esac
jira_call GET "$uri"
echo
