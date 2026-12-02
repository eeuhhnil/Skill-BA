---
name: confluence-fetch
description: Fetch noi dung trang Confluence noi bo (confluence-sds.softdreams.vn) khi user gui link. Dung Personal Access Token da luu san trong bien moi truong may, KHONG hoi lai xac thuc moi lan.
allowed-tools: Bash, PowerShell, Read
user-invocable: true
argument-hint: "<confluence-url>"
---

# /confluence-fetch — Đọc trang Confluence nội bộ

## Khi dùng

Bất kỳ lúc nào user gửi một link thuộc domain `confluence-sds.softdreams.vn` (space `.../spaces/{KEY}` hoặc page cụ thể `.../spaces/{KEY}/pages/{id}/{title}`) — gọi skill này thay vì `WebFetch` (WebFetch không có session đăng nhập nên chỉ trả về trang login).

## Điều kiện tiên quyết

Biến môi trường Windows `CONFLUENCE_PAT` (User scope) đã được set 1 lần bằng:

```
setx CONFLUENCE_PAT "<personal-access-token>"
```

Token tạo tại Confluence > Avatar > Settings > Personal Access Tokens. **Không** hỏi lại user xác thực nếu biến này đã tồn tại — script tự đọc trực tiếp từ registry mỗi lần chạy nên không cần mở terminal mới.

Nếu script báo lỗi "CONFLUENCE_PAT chưa được set" → hướng dẫn user tạo token 1 lần, KHÔNG paste token vào chat (dùng `! setx CONFLUENCE_PAT "..."` để user tự set trong máy họ).

## Processing steps

1. Nhận URL từ user.
2. Chạy: `powershell -File .claude/skills/confluence-fetch/scripts/fetch.ps1 -Url "<url>"` (Windows), hoặc `.claude/skills/confluence-fetch/scripts/fetch.sh "<url>"` (macOS/Linux — token lấy từ `CONFLUENCE_PAT` trong `~/.zshrc`).
3. Script trả JSON `{id, title, space, version, file}` — `file` là đường dẫn `.html` (Confluence storage format) đã lưu tại `%TEMP%\claude-confluence\`.
4. Read file đó bằng tool `Read`, convert nội dung HTML sang markdown/tóm tắt theo đúng yêu cầu cụ thể của user (liệt kê luồng, tóm tắt, trích đoạn...).
5. Nếu URL chỉ là space root và space không có homepage → báo user gửi link tới trang cụ thể.

## Bảo mật

- Token CHỈ tồn tại trong biến môi trường Windows (User scope), không bao giờ ghi vào file trong repo hay bất kỳ file nào khác trên đĩa.
- KHÔNG in token ra chat/log dưới bất kỳ hình thức nào.
- Output của script chỉ chứa nội dung trang (không chứa token).

## References

- @.claude/rules/naming-conventions.md (nếu nội dung fetch được dùng làm input cho `/legacy` import vào `docs/`)
