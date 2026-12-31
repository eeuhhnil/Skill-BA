#!/usr/bin/env python3
"""Đăng những bản nháp PO đã bấm Duyệt trên app Trợ lý PO.

Chạy: python -I tools/po-assistant/apply.py <approvals.json>
  approvals.json: danh sách [{"draftId", "status"?, "apply": {...}, "text"?}] — từ collection `approvals`
  của app, hoặc do skill soạn sau khi PO đã xác nhận trong chat. Bỏ qua mục có status khác "approved".
  Chạy theo đúng thứ tự trong file (tạo mã trước, link sau).
In ra JSON [{"draftId", "status": "applied"|"error", "error"?}] để /po-sync ghi lại vào approvals.

apply.op hỗ trợ:
  jira-comment   {key}                      đăng `text` làm comment
  jira-label     {key, remove?, add?}       đổi label
  jira-assign    {key, user}
  jira-transition{key, name}                chuyển trạng thái theo tên (vd "Reject")
  jira-update    {key, fields}              sửa field (summary, duedate, customfield_11302 Approved, customfield_10005 sprint…)
  jira-create    {fields, ref?}             tạo issue; `ref` = tên tạm để op sau dùng "$ref" làm key
  jira-link      {inward, outward, type?}   link 2 mã (mặc định Relates); key có thể là "$ref"
  conf-comment   {pageId}                   đăng `text` làm comment trang Confluence
Token: JIRA_PAT và CONFLUENCE_PAT trong biến môi trường (giống collect.py).
Không có op nào khác: việc gì không nằm trong danh sách này thì báo lỗi, không tự làm.
"""
import json
import os
import ssl
import sys
import urllib.request
import urllib.error

JIRA = "https://jira-sds.softdreams.vn:8080"
CONF = "https://confluence-sds.softdreams.vn:8090"
CTX = ssl.create_default_context()
CTX.check_hostname = False
CTX.verify_mode = ssl.CERT_NONE  # giống script jira-fetch (curl -k): cert nội bộ


def token(name):
    t = os.environ.get(name)
    if not t and sys.platform == "win32":  # setx lưu ở registry User, tiến trình cũ chưa thấy
        try:
            import winreg
            with winreg.OpenKey(winreg.HKEY_CURRENT_USER, "Environment") as k:
                t = winreg.QueryValueEx(k, name)[0]
        except OSError:
            t = None
    if not t:
        sys.exit(f"{name} chưa được set")
    return t


def call(base, tok, method, path, body=None):
    data = json.dumps(body).encode("utf-8") if body is not None else None
    req = urllib.request.Request(base + path, data=data, method=method, headers={
        "Authorization": f"Bearer {tok}", "Accept": "application/json",
        "Content-Type": "application/json; charset=utf-8"})
    with urllib.request.urlopen(req, timeout=60, context=CTX) as r:
        raw = r.read()
        return json.loads(raw) if raw else None


REFS = {}


def rk(k):
    return REFS.get(k[1:], k) if isinstance(k, str) and k.startswith("$") else k


def apply_one(a, text, jt, ct):
    op, key = a.get("op"), rk(a.get("key"))
    if op == "jira-update":
        call(JIRA, jt(), "PUT", f"/rest/api/2/issue/{key}", {"fields": a["fields"]})
    elif op == "jira-create":
        r = call(JIRA, jt(), "POST", "/rest/api/2/issue", {"fields": a["fields"]})
        if a.get("ref"):
            REFS[a["ref"]] = r["key"]
        return r["key"]
    elif op == "jira-link":
        call(JIRA, jt(), "POST", "/rest/api/2/issueLink", {"type": {"name": a.get("type", "Relates")},
             "inwardIssue": {"key": rk(a["inward"])}, "outwardIssue": {"key": rk(a["outward"])}})
    elif op == "jira-comment":
        call(JIRA, jt(), "POST", f"/rest/api/2/issue/{key}/comment", {"body": text})
    elif op == "jira-label":
        upd = []
        if a.get("remove"): upd.append({"remove": a["remove"]})
        if a.get("add"): upd.append({"add": a["add"]})
        call(JIRA, jt(), "PUT", f"/rest/api/2/issue/{key}", {"update": {"labels": upd}})
    elif op == "jira-assign":
        call(JIRA, jt(), "PUT", f"/rest/api/2/issue/{key}/assignee", {"name": a["user"]})
    elif op == "jira-transition":
        ts = call(JIRA, jt(), "GET", f"/rest/api/2/issue/{key}/transitions")["transitions"]
        t = next((t for t in ts if t["name"].lower() == a["name"].lower() or t["to"]["name"].lower() == a["name"].lower()), None)
        if not t:
            raise RuntimeError(f"không có bước chuyển '{a['name']}' (có: {', '.join(x['name'] for x in ts)})")
        body = {"transition": {"id": t["id"]}}
        if text:
            body["update"] = {"comment": [{"add": {"body": text}}]}
        call(JIRA, jt(), "POST", f"/rest/api/2/issue/{key}/transitions", body)
    elif op == "conf-comment":
        html = "".join(f"<p>{line}</p>" for line in (text or "").replace("&", "&amp;").replace("<", "&lt;").split("\n") if line.strip())
        call(CONF, ct(), "POST", "/rest/api/content", {"type": "comment", "container": {"id": str(a["pageId"]), "type": "page"},
                                                         "body": {"storage": {"value": html, "representation": "storage"}}})
    else:
        raise RuntimeError(f"op không hỗ trợ: {op}")


def main():
    sys.stdout.reconfigure(encoding="utf-8")
    items = json.load(open(sys.argv[1], encoding="utf-8"))
    cache = {}
    jt = lambda: cache.setdefault("j", token("JIRA_PAT"))
    ct = lambda: cache.setdefault("c", token("CONFLUENCE_PAT"))
    out = []
    for it in items:
        if it.get("status", "approved") != "approved" or not it.get("apply"):
            continue
        try:
            created = apply_one(it["apply"], it.get("text", ""), jt, ct)
            res = {"draftId": it["draftId"], "status": "applied"}
            if created:
                res["key"] = created
            out.append(res)
        except urllib.error.HTTPError as e:
            out.append({"draftId": it["draftId"], "status": "error", "error": f"HTTP {e.code}: {e.read()[:200].decode('utf-8', 'replace')}"})
        except Exception as e:
            out.append({"draftId": it["draftId"], "status": "error", "error": str(e)[:200]})
    print(json.dumps(out, ensure_ascii=False, indent=1))


if __name__ == "__main__":
    main()
