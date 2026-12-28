#!/usr/bin/env python3
"""Thu thập dữ liệu cho Trợ lý PO EasyPOS: Jira đang ở tên PO, hàng chờ, BA làm rõ lâu,
tài liệu Confluence của BA chưa review, báo cáo tuần mới nhất.

Chạy: python3 -I tools/po-assistant/collect.py [all|jira|daily]  → in đường dẫn file JSON kết quả
(tools/po-assistant/.out/collect-<scope>.json).
Token: Jira qua .claude/skills/jira-fetch/scripts/get.sh (Keychain JIRA_PAT),
Confluence qua biến CONFLUENCE_PAT trong ~/.zshrc.
"""
import datetime as dt
import json
import os
import re
import subprocess
import sys
import urllib.parse
import urllib.request
import html as htmlmod

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
JIRA_GET = os.path.join(ROOT, ".claude/skills/jira-fetch/scripts/get.sh")
JIRA_BROWSE = "https://jira-sds.softdreams.vn:8080/browse/"
CONF_BASE = "https://confluence-sds.softdreams.vn:8090"
# Nằm trong repo (đã .gitignore) để Claude chạy nền ghi được và app desktop đọc được.
OUT_DIR = os.path.join(os.path.dirname(os.path.abspath(__file__)), ".out")

ME = "hongbt_pm_pos"
BAS = ["quynhpt_ba_pos", "huyenvk_ba_pos", "dungttt_ba_pos", "linhdth_ba", "gianght_ba_pos", "hanhttt"]
BA_NAMES = {"quynhpt_ba_pos": "Quỳnh", "huyenvk_ba_pos": "Huyền", "dungttt_ba_pos": "Dung",
            "linhdth_ba": "Linh", "gianght_ba_pos": "Giang", "hanhttt": "Hạnh"}
WEEKLY_ROOT = "55871471"  # Báo cáo tuần EasyPos
TODAY = dt.date.today()


# ---------- Jira ----------
def jira(path):
    out = subprocess.run(["bash", JIRA_GET, path], capture_output=True, text=True,
                          encoding="utf-8", check=True).stdout
    return json.loads(out)


def search(jql, fields="summary,status,issuetype,labels,reporter,assignee,updated,created,duedate,customfield_10005"):
    issues, start = [], 0
    while True:
        q = urllib.parse.quote(jql)
        r = jira(f"/rest/api/2/search?jql={q}&startAt={start}&maxResults=100&fields={fields}")
        issues += r.get("issues", [])
        start += 100
        if start >= r.get("total", 0):
            return issues


def sprints(f):
    names = []
    for s in f.get("customfield_10005") or []:
        m = re.search(r"name=([^,]+)", str(s))
        if m:
            names.append(m.group(1))
    return names


def slim(i):
    f = i["fields"]
    upd = dt.date.fromisoformat(f["updated"][:10])
    return {
        "key": i["key"], "url": JIRA_BROWSE + i["key"], "summary": f["summary"].strip(),
        "type": f["issuetype"]["name"], "status": f["status"]["name"],
        "labels": f.get("labels") or [], "reporter": (f.get("reporter") or {}).get("name"),
        "assignee": (f.get("assignee") or {}).get("name"), "updated": f["updated"][:10],
        "idle_days": (TODAY - upd).days, "due": f.get("duedate"), "sprints": sprints(f),
    }


def classify(it):
    s = it["summary"]
    low = s.lower()
    if it["type"] == "Epic":
        return "epic"
    if it["status"] == "Pending":
        return "pending"
    if s.startswith("[KD]"):
        return "kd_raw"
    if "mong muốn" in low and not s.startswith("[BA]"):
        return "clear_wait_gate"
    if s.startswith("[BA]"):
        return "ba_task_held"
    if it["reporter"] != ME:
        return "raw_other"
    return "other"


def collect_jira():
    mine = [slim(i) for i in search(
        'assignee = currentUser() AND status not in ("Done Test", Reject, DONE) '
        'AND resolution = Unresolved ORDER BY updated DESC')]
    groups = {}
    for it in mine:
        groups.setdefault(classify(it), []).append(it)
    delivery = [slim(i) for i in search('assignee = deliveryPos AND statusCategory != Done ORDER BY created ASC')]
    ba_list = ", ".join(BAS)
    stale_ba = [slim(i) for i in search(
        f'project in (EPB, EPM) AND labels = flow-missBA AND assignee in ({ba_list}) '
        f'AND statusCategory != Done AND updated <= -5d ORDER BY updated ASC')]
    overdue = [slim(i) for i in search(
        'project in (EPB, EPM) AND statusCategory != Done AND duedate < now() '
        'AND (reporter = currentUser() OR assignee = currentUser()) ORDER BY duedate ASC')]
    typo = [it for it in mine if any(l not in ("flow-feature", "flow-missBA", "flow-bug", "flow-defect",
                                               "flow-debt", "flow-public") for l in it["labels"])]
    return {"mine_total": len(mine), "mine": groups, "delivery_queue": delivery,
            "ba_clarifying_stale": stale_ba, "overdue_due": overdue, "label_typos": typo,
            "support": collect_support()}


def collect_support():
    # Mã CSKH tạo (reporter vintt_pos), 60 ngày gần nhất, để BA/Claude xếp theo 13 phân hệ
    # (docs/easypos-tong-quan-he-thong.md) và so kỳ này (0-30d) với kỳ trước (30-60d).
    # Component trên Jira đang trống ở cả EPB/EPM nên không lọc/đếm được bằng field — phải đọc nội dung.
    raw = search(
        'project in (EPB, EPM) AND reporter = vintt_pos AND issuetype != Epic '
        'AND labels != auto-test AND created >= -60d ORDER BY created DESC',
        fields="summary,description,issuetype,created")
    tickets = []
    for i in raw:
        f = i["fields"]
        desc = (f.get("description") or "").strip()
        if len(desc) > 400:
            desc = desc[:400] + "…"
        tickets.append({"key": i["key"], "url": JIRA_BROWSE + i["key"], "summary": f["summary"].strip(),
                         "type": f["issuetype"]["name"], "created": f["created"][:10], "description": desc})
    return {"window_days": 60, "tickets": tickets}


# ---------- Confluence ----------
def conf_token():
    t = os.environ.get("CONFLUENCE_PAT")
    if not t:
        t = subprocess.run(["zsh", "-c", 'source ~/.zshrc >/dev/null 2>&1; printf %s "${CONFLUENCE_PAT:-}"'],
                           capture_output=True, text=True).stdout
    if not t:
        sys.exit("CONFLUENCE_PAT chưa được set")
    return t


TOKEN = None


def conf(path):
    req = urllib.request.Request(CONF_BASE + path, headers={"Authorization": f"Bearer {TOKEN}", "Accept": "application/json"})
    with urllib.request.urlopen(req, timeout=60) as r:
        return json.load(r)


def cql(q, expand="version,history", limit=100):
    return conf(f"/rest/api/content/search?cql={urllib.parse.quote(q)}&limit={limit}&expand={expand}").get("results", [])


def page_url(pid):
    return f"{CONF_BASE}/pages/viewpage.action?pageId={pid}"


def my_last_comment(pid):
    r = conf(f"/rest/api/content/{pid}/child/comment?limit=200&depth=all&expand=version")
    dates = [c["version"]["when"][:10] for c in r.get("results", []) if c["version"]["by"].get("username") == ME]
    return max(dates) if dates else None


def collect_confluence():
    since = (TODAY - dt.timedelta(days=30)).isoformat()
    who = ", ".join(BAS)
    pages = cql(f'space=EP and type=page and created >= "{since}" and creator in ({who}) order by created desc')
    skip = re.compile(r"Báo cáo|Quy trình|Công việc của BA|^\d{4}/\d{2}$")
    unreviewed, changed_after = [], []
    for p in pages:
        if skip.search(p["title"]):
            continue
        creator = p["history"]["createdBy"].get("username")
        last_edit = p["version"]["when"][:10]
        mine = my_last_comment(p["id"])
        row = {"id": p["id"], "title": p["title"], "url": page_url(p["id"]), "ba": BA_NAMES.get(creator, creator),
               "created": p["history"]["createdDate"][:10], "last_edit": last_edit,
               "last_editor": p["version"]["by"].get("username"), "my_last_comment": mine,
               "waiting_days": (TODAY - dt.date.fromisoformat(p["history"]["createdDate"][:10])).days}
        if not mine:
            unreviewed.append(row)
        elif last_edit > mine and row["last_editor"] != ME:
            changed_after.append(row)
    return {"unreviewed": unreviewed, "changed_after_my_comment": changed_after}


def page_text(pid):
    r = conf(f"/rest/api/content/{pid}?expand=body.storage")
    s = r["body"]["storage"]["value"]
    s = re.sub(r"</t[dh]>", " ¦ ", s)
    s = re.sub(r"</tr>", "\n", s)
    s = re.sub(r"</(p|li|h\d)>|<br\s*/?>", "\n", s)
    s = htmlmod.unescape(re.sub(r"<[^>]+>", "", s))
    return re.sub(r"\n\s*\n+", "\n", s)


def collect_reports():
    weekly = cql(f'ancestor={WEEKLY_ROOT} and title ~ "Báo cáo tuần" order by created desc', limit=6)
    filled = None
    for p in weekly:
        txt = page_text(p["id"])
        if len(re.sub(r"[\s¦]", "", txt)) > 300:  # bỏ trang tuần mới còn trống
            filled = (p, txt)
            break
    # Daily nằm ở Google Sheet "Report Daily Dự Án EASYPOS", skill /po-sync đọc qua Google Sheets connector.
    out = {"weekly": None}
    if filled:
        p, txt = filled
        path = os.path.join(OUT_DIR, f"weekly-{p['id']}.txt")
        with open(path, "w", encoding="utf-8") as fh:
            fh.write(txt)
        out["weekly"] = {"id": p["id"], "title": p["title"], "url": page_url(p["id"]), "text_file": path}
    return out


def main():
    global TOKEN
    scope = sys.argv[1] if len(sys.argv) > 1 else "all"
    if scope not in ("all", "jira", "daily"):
        sys.exit("scope phải là all | jira | daily")
    os.makedirs(OUT_DIR, exist_ok=True)
    TOKEN = conf_token()
    data = {"generated": dt.datetime.now().isoformat(timespec="minutes"), "today": TODAY.isoformat(), "scope": scope}
    if scope in ("all", "jira"):
        data["jira"] = collect_jira()
        data["confluence"] = collect_confluence()
    # báo cáo tuần dùng cho cả hai: deadline (daily) và ghi chú "chờ PO" (jira)
    data["reports"] = collect_reports()
    path = os.path.join(OUT_DIR, f"collect-{scope}.json")
    with open(path, "w", encoding="utf-8") as fh:
        json.dump(data, fh, ensure_ascii=False, indent=1)
    print(path)


if __name__ == "__main__":
    main()
