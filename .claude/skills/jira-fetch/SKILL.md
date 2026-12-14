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

## Tạo ticket Jira mới (cho PO)

Dùng `scripts/create-issue.ps1 -BodyFile "<path-file-json-tam>"` để POST tạo issue mới (`/rest/api/2/issue`), dùng chung `JIRA_PAT`.

**⚠️ Luôn xác nhận đúng project trước khi tạo — đây là lỗi đã xảy ra thật (tạo nhầm project khiến đồng nghiệp không tìm thấy ticket để assign):**

| Project key | Là gì |
|---|---|
| `EPB` | **EasyPos-BE** — web/backend chính, hầu hết nghiệp vụ POS/BA (bán hàng, kho, hóa đơn, tích hợp...) nằm ở đây |
| `EPM` | **EasyPOS-Mobile** — ứng dụng mobile riêng, KHÁC với EPB, không phải project mặc định |

Nếu không chắc ticket thuộc project nào, **hỏi lại user** — không tự đoán/mặc định EPM hay EPB.

**5 quy tắc bắt buộc khi tạo ticket:**
- **Bắt buộc có Acceptance Test (field `customfield_11301`) trước khi để ticket ở trạng thái To Do bàn giao dev** — theo quy định workflow Jira áp dụng từ 2026-12-10 (xem mục "Quy trình workflow Jira" bên dưới). Mô tả (`description`) phải đủ để dev đọc hiểu và làm được (mô tả + các bước tái hiện nếu là bug + kết quả mong muốn) — không chỉ link tài liệu suông. AT là bộ case kiểm thử chấp nhận dùng để biết issue hoàn thành chưa, viết ngắn gọn dạng danh sách case (vd "1. ... -> kết quả: ...", "2. ..."). Nếu chưa đủ dữ kiện để viết AT cụ thể, hỏi lại user trước khi tạo thay vì để trống hoặc bịa.
  - **`Deadline` (field `duedate`) KHÔNG phải lúc nào cũng bắt buộc lúc tạo** — đây là ngày PO/business chốt, khác với "estimate" (field `timeoriginalestimate`, dev tự nhập khi chuyển To Do → In Progress theo policy). Nếu hỏi user mà họ nói "không biết, để dev tự estimate" → **để trống `duedate`, không tự bịa ngày** — không nhầm lẫn 2 khái niệm này với nhau.
- **Tránh dùng dấu `-` đứng một mình làm ký hiệu (vd mô tả icon "hiện dấu `-`") trong `description`/AT khi cùng dòng/đoạn đã có mũi tên `->`** — Jira wiki markup coi `-chữ-` là cú pháp gạch ngang (strikethrough); một dấu `-` lẻ đứng cạnh các dấu `-` khác trong `->` trên cùng dòng dễ bị ghép cặp thành vùng bị gạch ngang ngoài ý muốn khi hiển thị. Dùng ký tự trừ Unicode `−` (U+2212, khác hyphen bàn phím) hoặc viết chữ ("dấu trừ") thay vì gõ `-` trần.
- **Squad gán vào field `customfield_11200` ("Squad EP"), KHÔNG viết "[Squad Tên]" vào tiêu đề** — field này là multicheckbox, giá trị hợp lệ: Squad Thông (id 10700), Squad Lợi (10701), Squad Thoại (10702), Squad Hiếu (10703), Squad Cương (10704). Set bằng `"customfield_11200": [{"id": "10703"}]`. Nếu ticket cũ dùng làm mẫu có "[Squad Tên]" trong tiêu đề (quy ước cũ) — khi tạo ticket mới KHÔNG lặp lại cách đó, chuyển hẳn sang field.
- **Label luôn luôn là `flow-feature`** (field `labels`) — **KHÔNG BAO GIỜ tự bịa/tạo label mới** (vd theo tên module/tính năng riêng như "luong-in-ket-noi-may-in"), kể cả khi ticket thuộc 1 epic lớn nhiều task con. Áp dụng cho **mọi task con** trong cùng epic — không để lệch label giữa epic và task con, cũng không để mỗi task con 1 label khác nhau.
- **Luôn luôn gán Sprint** (field `customfield_10005`, nhận sprint id dạng số) — không tạo ticket để trống sprint. Lấy đúng sprint đang active tại thời điểm tạo bằng `GET /rest/agile/1.0/board/436/sprint?state=active,future` (board 436 = board BA) rồi chọn sprint phù hợp (vd "Tháng 11 _ BA") — không hardcode id cũ vì mỗi tháng có sprint mới. Nếu không rõ nên gán sprint nào, hỏi lại user.
- **Task to (nhiều hạng mục con, ảnh hưởng nhiều module, hoặc tích hợp bên thứ 3...) thì tạo `issuetype: "Epic"`, không tạo "Task".** Epic bắt buộc thêm field `customfield_10003` ("Epic Name" — tên ngắn gọn của epic, khác với `summary`).

Quy trình:
1. Soạn body JSON tối thiểu (ví dụ Task thường):
   ```json
   {
     "fields": {
       "project": { "key": "EPB" },
       "summary": "...",
       "issuetype": { "name": "Task" },
       "description": "...",
       "customfield_10005": 863
     }
   }
   ```
   Ví dụ Epic (task to, vd tích hợp bên thứ 3):
   ```json
   {
     "fields": {
       "project": { "key": "EPB" },
       "summary": "...",
       "issuetype": { "name": "Epic" },
       "description": "...",
       "customfield_10003": "Tên ngắn gọn epic",
       "customfield_10005": 863
     }
   }
   ```
2. **In nội dung ra cho user xem trước** (đặc biệt là `project.key`, `issuetype`, `customfield_10005` sprint nào, và `summary`) — không tự động tạo khi chưa xác nhận.
3. Lưu JSON ra file tạm, chạy `create-issue.ps1 -BodyFile "<path>"`.
4. Script trả về `{id, key, self}` của issue mới — báo lại cho user kèm link `https://jira-sds.softdreams.vn:8080/browse/<key>`.

## Quy trình workflow Jira (áp dụng từ 2026-12-10, note nội bộ team)

Jira chặn chuyển trạng thái nếu thiếu thông tin bắt buộc dưới đây — không phải việc Claude tự chuyển trạng thái, nhưng cần biết để: (a) tạo ticket đủ field ngay từ đầu, (b) hiểu đúng ý nghĩa trạng thái khi đọc ticket cho user.

- **To Do**: người tạo bắt buộc có mô tả tối thiểu (đủ để dev đọc làm được) + **Acceptance Test** trước khi coi là sẵn sàng bàn giao dev.
- **To Do → In Progress**: dev bắt buộc nhập estimate time (field `timeoriginalestimate`/time tracking).
- **Ready to Review** (trạng thái mới, giữa In Progress và In Review): dev tự chạy lại AT đạt hết rồi mới chuyển vào đây.
- **Ready to Review → In Progress** (trả về): tester bắt buộc comment nêu lý do + case trượt. Mỗi lần trả về tính vào đánh giá chất lượng dev.
- **In Review**: tester kiểm thử chuyên sâu (edge case, tích hợp, hồi quy) trên issue đã đạt AT, bắt buộc log work.
- **Reopened / Pending**: bắt buộc comment nêu lý do đổi trạng thái.
- **Tiến độ (%)**: field `customfield_11300` ("Progress") tự tính theo số issue con **đã xong trong nhóm link "is blocked by"** (không phải "Relates") — nên khi 1 ticket thực sự có các task con cần theo dõi %, dùng link type "is blocked by" (service đã dùng `Relates` cho các cặp BA↔dev/relate ticket ở mục trên vẫn giữ nguyên, không đổi — chỉ đổi sang "is blocked by" khi mục đích là theo dõi % hoàn thành qua issue con thật sự).

## Bảo mật

- Token CHỈ tồn tại trong biến môi trường Windows (User scope), không bao giờ ghi vào file trong repo hay bất kỳ file nào khác trên đĩa.
- KHÔNG in token ra chat/log dưới bất kỳ hình thức nào.
- Output của script chỉ chứa nội dung ticket (không chứa token).
- Tạo ticket là hành động ghi lên hệ thống chung, đồng nghiệp nhìn thấy ngay — luôn xác nhận project + nội dung với user trước khi gọi `create-issue.ps1`.

## References

- @.claude/rules/naming-conventions.md (nếu nội dung fetch được dùng làm input cho `/legacy` import vào `docs/`)
