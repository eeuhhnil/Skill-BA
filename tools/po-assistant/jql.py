#!/usr/bin/env python3
"""Tra danh sách mã Jira theo JQL (chỉ đọc), in JSON gọn cho các skill PO.

Chạy: python -I tools/po-assistant/jql.py "<jql>" [--desc] [--comments] [--out <file>]
  --desc      kèm description (cắt 3000 ký tự)
  --comments  kèm 5 comment gần nhất
  --out       ghi ra file thay vì in (danh sách dài)
Mỗi mã: key, url, summary, project, type, status, labels, reporter, assignee, created, updated,
idle_days, due, sprints, approved (field Approved), links (key + loại).
"""
import datetime as dt
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import collect  # noqa: E402  (dùng lại jira() / search() / sprints())

FIELDS = "summary,status,issuetype,labels,reporter,assignee,updated,created,duedate,customfield_10005,customfield_11302,issuelinks,project"


def row(i, want_desc, want_comments):
    f = i["fields"]
    who = lambda u: (u or {}).get("name")
    upd = dt.date.fromisoformat(f["updated"][:10])
    r = {"key": i["key"], "url": collect.JIRA_BROWSE + i["key"], "summary": f["summary"].strip(),
         "project": f["project"]["key"], "type": f["issuetype"]["name"], "status": f["status"]["name"],
         "labels": f.get("labels") or [], "reporter": who(f.get("reporter")), "assignee": who(f.get("assignee")),
         "created": f["created"][:10], "updated": f["updated"][:10], "idle_days": (dt.date.today() - upd).days,
         "due": f.get("duedate"), "sprints": collect.sprints(f),
         "approved": (f.get("customfield_11302") or {}).get("value") if isinstance(f.get("customfield_11302"), dict) else f.get("customfield_11302"),
         "links": [{"key": (l.get("outwardIssue") or l.get("inwardIssue") or {}).get("key"), "type": l["type"]["name"]} for l in f.get("issuelinks") or []]}
    if want_desc or want_comments:
        full = collect.jira(f"/rest/api/2/issue/{i['key']}?fields=description,comment")
        ff = full["fields"]
        if want_desc:
            r["description"] = (ff.get("description") or "")[:3000]
        if want_comments:
            cs = (ff.get("comment") or {}).get("comments", [])[-5:]
            r["comments"] = [{"by": who(c.get("author")), "at": c["created"][:10], "body": c["body"][:800]} for c in cs]
    return r


def main():
    sys.stdout.reconfigure(encoding="utf-8")
    args = sys.argv[1:]
    if not args:
        sys.exit(__doc__)
    jql = args[0]
    out = args[args.index("--out") + 1] if "--out" in args else None
    rows = [row(i, "--desc" in args, "--comments" in args) for i in collect.search(jql, FIELDS)]
    text = json.dumps({"jql": jql, "count": len(rows), "issues": rows}, ensure_ascii=False, indent=1)
    if out:
        open(out, "w", encoding="utf-8").write(text)
        print(out, len(rows))
    else:
        print(text)


if __name__ == "__main__":
    main()
