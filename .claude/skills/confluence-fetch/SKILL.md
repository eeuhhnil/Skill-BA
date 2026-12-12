---
name: confluence-fetch
description: Fetch (va, khi duoc yeu cau ro rang, sua/ghi) noi dung trang Confluence noi bo (confluence-sds.softdreams.vn) khi user gui link. Dung Personal Access Token da luu san trong bien moi truong may, KHONG hoi lai xac thuc moi lan.
allowed-tools: Bash, PowerShell, Read, Write
user-invocable: true
argument-hint: "<confluence-url>"
---

# /confluence-fetch — Đọc trang Confluence nội bộ

## Khi dùng

Bất kỳ lúc nào user gửi một link thuộc domain `confluence-sds.softdreams.vn` (space `.../spaces/{KEY}` hoặc page cụ thể `.../spaces/{KEY}/pages/{id}/{title}`) — gọi skill này thay vì `WebFetch` (WebFetch không có session đăng nhập nên chỉ trả về trang login).

**⚠️ Server chạy ở port `8090`, không phải port mặc định 443** — URL đúng dạng `https://confluence-sds.softdreams.vn:8090/...`. Nếu user gửi link thiếu port (hay nếu tự gọi REST API thẳng không qua port này) sẽ gặp lỗi 404 ở mọi endpoint kể cả `/rest/api/user/current` (trông như lỗi auth/network nhưng thực ra chỉ do sai port) — luôn thêm `:8090` vào base URL trước khi gọi `fetch.ps1`/`update-page.ps1`/`create-page.ps1` nếu URL user gửi thiếu port.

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

## Sửa/ghi trang Confluence (chỉ khi user yêu cầu rõ ràng)

Mặc định vẫn chỉ đọc — **không tự ý sửa trang chỉ vì đang review/phát hiện lỗi**. Chỉ ghi khi user nói rõ kiểu "sửa đi", "update giúp", "ghi vào Confluence"...

Quy trình:
1. Fetch trang hiện tại bằng `fetch.ps1` (đã có ở Processing steps) để lấy `file` (.html storage format) và biết `version` hiện tại.
2. Soạn bản sửa: đọc file `.html` đó, chỉnh đúng phần cần sửa, giữ nguyên các phần khác (storage format — các thẻ `<ac:...>`, `<ri:...>` giữ nguyên, không tự ý đổi cấu trúc ngoài phạm vi được yêu cầu).
3. **Cho user xem diff/nội dung sẽ ghi trước khi ghi thật** — không tự động ghi khi chưa xác nhận (trang Confluence là tài liệu chung, đồng nghiệp đọc/sửa chung).
4. Lưu bản đã sửa ra file tạm, chạy:
   `powershell -ExecutionPolicy Bypass -File .claude/skills/confluence-fetch/scripts/update-page.ps1 -Url "<url>" -BodyFile "<path-file-tam>"`
   Script tự lấy `version` mới nhất tại thời điểm chạy và tăng lên 1 — không cần tự tính version.
5. Script trả về `{id, title, version, url}` — báo lại cho user kèm version mới để họ tự mở kiểm tra.
6. Nếu script báo lỗi version conflict (ai đó vừa sửa trang) → fetch lại bản mới nhất, áp lại thay đổi trên bản mới đó, không ghi đè mù.

## Bảo mật

- Token CHỈ tồn tại trong biến môi trường Windows (User scope), không bao giờ ghi vào file trong repo hay bất kỳ file nào khác trên đĩa.
- KHÔNG in token ra chat/log dưới bất kỳ hình thức nào.
- Output của script chỉ chứa nội dung trang (không chứa token).
- Ghi trang là hành động ghi lên hệ thống chung, đồng nghiệp thấy ngay — luôn xác nhận nội dung với user trước khi gọi `update-page.ps1`.

## References

- @.claude/rules/naming-conventions.md (nếu nội dung fetch được dùng làm input cho `/legacy` import vào `docs/`)
