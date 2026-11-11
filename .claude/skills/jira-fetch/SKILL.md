---
name: jira-fetch
description: Fetch noi dung ticket Jira noi bo (jira-sds.softdreams.vn) khi user gui link. Dung Personal Access Token da luu san trong bien moi truong may, KHONG hoi lai xac thuc moi lan.
allowed-tools: Bash, PowerShell, Read
user-invocable: true
argument-hint: "<jira-url>"
---

# /jira-fetch — Đọc ticket Jira nội bộ

## Khi dùng

Bất kỳ lúc nào user gửi một link thuộc domain `jira-sds.softdreams.vn` (vd `.../browse/EPB-21633`) — gọi skill này thay vì `WebFetch` (WebFetch không có session đăng nhập nên chỉ trả về trang login).

## Điều kiện tiên quyết

Biến môi trường Windows `JIRA_PAT` (User scope) đã được set 1 lần bằng:

```
setx JIRA_PAT "<personal-access-token>"
```

Token tạo tại Jira > Avatar > Profile > Personal Access Tokens. **Không** hỏi lại user xác thực nếu biến này đã tồn tại — script tự đọc trực tiếp từ registry mỗi lần chạy nên không cần mở terminal mới.

Nếu script báo lỗi "JIRA_PAT chưa được set" → hướng dẫn user tạo token 1 lần, ưu tiên để user tự set bằng `! setx JIRA_PAT "..."` thay vì paste token vào chat.

## Processing steps

1. Nhận URL từ user, extract issue key (`{PROJECT}-{NNN}`).
2. Chạy: `powershell -File .claude/skills/jira-fetch/scripts/fetch.ps1 -Url "<url>"`.
3. Script trả JSON `{key, summary, status, issuetype, project, file}` — `file` là đường dẫn `.json` (full Jira issue payload: fields, description, comments qua changelog, rendered HTML fields) đã lưu tại `%TEMP%\claude-jira\`.
4. Read file đó bằng tool `Read`, trích summary/description/status/comments theo đúng yêu cầu cụ thể của user (làm rõ yêu cầu, tóm tắt, liệt kê AC...).
5. Nếu ticket dùng cho elicitation/làm rõ yêu cầu mơ hồ → có thể chain sang skill `ba-elicit-requirements`.

## Bảo mật

- Token CHỈ tồn tại trong biến môi trường Windows (User scope), không bao giờ ghi vào file trong repo hay bất kỳ file nào khác trên đĩa.
- KHÔNG in token ra chat/log dưới bất kỳ hình thức nào.
- Output của script chỉ chứa nội dung ticket (không chứa token).

## References

- @.claude/rules/naming-conventions.md (nếu nội dung fetch được dùng làm input cho `/legacy` import vào `docs/`)
