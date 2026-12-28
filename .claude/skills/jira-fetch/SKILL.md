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

## Chọn script theo hệ điều hành

| Việc | Windows (PowerShell) | macOS / Linux (bash + curl + jq) |
|---|---|---|
| Đọc ticket | `powershell -File scripts/fetch.ps1 -Url "<url>"` | `bash scripts/fetch.sh "<url>"` |
| Tạo ticket | `powershell -File scripts/create-issue.ps1 -BodyFile "<json>"` | `bash scripts/create-issue.sh "<json>"` |
| Sửa ticket | `powershell -File scripts/update-issue.ps1 -Url "<url>" -BodyFile "<json>"` | `bash scripts/update-issue.sh "<url>" "<json>"` |
| GET endpoint bất kỳ (vd sprint) | — | `bash scripts/get.sh "/rest/agile/1.0/board/436/sprint?state=active,future"` |

Đường dẫn `scripts/` tính từ `.claude/skills/jira-fetch/`. Xem `Platform` trong môi trường: `darwin`/`linux` → dùng bản `.sh`, `win32` → bản `.ps1`.

## Điều kiện tiên quyết

Token tạo tại Jira > Avatar > Profile > Personal Access Tokens. **Không** hỏi lại user xác thực nếu token đã được lưu.

- **Windows:** biến môi trường `JIRA_PAT` (User scope), set 1 lần bằng `setx JIRA_PAT "<token>"`. Script đọc thẳng từ registry nên không cần mở terminal mới.
- **macOS:** lưu 1 lần vào Keychain (không nằm dạng text trên đĩa), lệnh sẽ hỏi token ở dạng ẩn:
  ```
  security add-generic-password -U -a "$USER" -s JIRA_PAT -w
  ```
  Script `.sh` đọc `$JIRA_PAT` trước, nếu trống thì lấy từ Keychain (service `JIRA_PAT`).

Nếu script báo lỗi "JIRA_PAT chưa được set" → hướng dẫn user tự set 1 lần bằng tiền tố `!` (vd `! security add-generic-password -U -a "$USER" -s JIRA_PAT -w`), không để user paste token vào chat.

## Processing steps

1. Nhận URL từ user, extract issue key (`{PROJECT}-{NNN}`).
2. Chạy script đọc ticket theo hệ điều hành (bảng trên).
3. Script trả JSON `{key, summary, status, issuetype, project, file}` — `file` là đường dẫn `.json` (full Jira issue payload: fields, description, comments qua changelog, rendered HTML fields) đã lưu tại `%TEMP%\claude-jira\` (Windows) hoặc `$TMPDIR/claude-jira/` (macOS).
4. Read file đó bằng tool `Read`, trích summary/description/status/comments theo đúng yêu cầu cụ thể của user (làm rõ yêu cầu, tóm tắt, liệt kê AC...).
5. Nếu ticket dùng cho elicitation/làm rõ yêu cầu mơ hồ → có thể chain sang skill `ba-elicit-requirements`.
6. Nếu đang quét mã nào chưa giao BA cần assign, hoặc check lại mã BA vừa trả lại, hoặc chạy gate PO (Approved) — dùng đúng JQL/roster/quy trình ở `.claude/skills/ba-elicit-requirements/SKILL.md`, mục "Quy trình tiếp nhận, kiểm 'chưa làm rõ yêu cầu' & gate" (không tự chế JQL khác).

## Tạo ticket Jira mới (cho PO)

Dùng script tạo ticket (`create-issue.ps1` / `create-issue.sh`, xem bảng ở trên) để POST tạo issue mới (`/rest/api/2/issue`), dùng chung `JIRA_PAT`.

**⚠️ Luôn xác nhận đúng project trước khi tạo — đây là lỗi đã xảy ra thật (tạo nhầm project khiến đồng nghiệp không tìm thấy ticket để assign):**

| Project key | Là gì |
|---|---|
| `EPB` | **EasyPos-BE** — web/backend chính, hầu hết nghiệp vụ POS/BA (bán hàng, kho, hóa đơn, tích hợp...) nằm ở đây |
| `EPM` | **EasyPOS-Mobile** — ứng dụng mobile riêng, KHÁC với EPB, không phải project mặc định. Có field Acceptance Test (`customfield_11301`) như EPB, nhưng KHÔNG có Squad EP (`customfield_11200`) |

Nếu không chắc ticket thuộc project nào, **hỏi lại user** — không tự đoán/mặc định EPM hay EPB.

**5 quy tắc bắt buộc khi tạo ticket:**
- **Task dev bắt buộc có Acceptance Test (field `customfield_11301`) trước khi để ticket ở trạng thái To Do bàn giao dev; task nghiệp vụ không có AT** — theo quy định workflow Jira áp dụng từ 2026-12-10 (xem mục "Quy trình workflow Jira" bên dưới). Mô tả (`description`) phải đủ để dev đọc hiểu và làm được (mô tả + các bước tái hiện nếu là bug + kết quả mong muốn) — không chỉ link tài liệu suông. AT là bộ case kiểm thử chấp nhận dùng để biết issue hoàn thành chưa, viết ngắn gọn dạng danh sách case (vd "1. ... -> kết quả: ...", "2. ..."). Nếu chưa đủ dữ kiện để viết AT cụ thể, hỏi lại user trước khi tạo thay vì để trống hoặc bịa.
  - **`customfield_11200` (Squad EP) chỉ tồn tại ở project `EPB`** — ticket EPM không gán Squad EP.
  - **`customfield_11301` (Acceptance Test) KHÔNG còn là field riêng của EPB** — kiểm chứng trực tiếp 26/12/2026: tạo Task EPM thiếu field này bị Jira chặn với đúng lỗi "Acceptance Test is required" giống EPB. Với ticket EPM (Task giao dev), set field `customfield_11301` như EPB; có thể lặp thêm mục `h3. Acceptance Test` ở cuối `description` nhưng không bắt buộc.
  - **`customfield_11301` cũng KHÔNG có trên field screen của issuetype `Epic`** (dù cùng project EPB) — set field này lúc tạo hoặc sửa Epic sẽ báo lỗi "Field cannot be set. It is not on the appropriate screen". Với Epic, chỉ viết AC vào `description` (mục `h3. Acceptance Criteria`), không cố set field rời.
  - **Task Nghiệp vụ (mã `[BA] …`, việc BA làm rõ/viết giải pháp, hoặc task điều phối/review không giao code cho dev) KHÔNG có AT.** Jira EPB bắt buộc trường `customfield_11301` khi tạo Task (lỗi "Acceptance Test is required", kiểm chứng 24/12/2026) → điền đúng một dòng: `Task Nghiệp vụ không có AT`. Không viết case, không liệt kê đầu ra. AT đầy đủ theo chuẩn bên dưới chỉ áp dụng cho task giao dev/test (Web, Mobile, design bàn giao dev).
  - **AT ≠ tiêu chí nghiệm thu (AC)** — BA Head (hongdt) xác nhận 2026-12-23, áp dụng cho cả team BA: AT phải đủ để dev/test hình dung, tái hiện và biết ngay pass/fail. Mỗi bộ AT gồm:
    - **Dữ liệu chung** cụ thể ở đầu (vd gian hàng có mấy kho, kho nào liên kết kho nào, kho nào chưa liên kết, tồn mỗi kho bao nhiêu).
    - Từng case `ATn – <Đúng/Ngoại lệ/Giao diện>: <tên>` gồm thao tác + `Mong muốn:` ghi kết quả cụ thể (con số, tên kho, có/không popup...). KHÔNG trỏ sang tài liệu ("hiển thị đúng theo tài liệu Ver 1") — ghi thẳng nội dung.
    - Chọn dữ liệu sao cho mỗi cách làm sai ra một kết quả khác nhau, ghi luôn `Sai nếu ra X (lý do)`.
    - Quy tắc, câu thông báo, nhãn phải lấy từ SRS Confluence của ticket (đọc trước khi viết). Chỗ tài liệu chưa nói → BA tự chốt, KHÔNG để "chờ PO chốt": ưu tiên (1) tuyệt đối không lỗi dữ liệu, (2) trải nghiệm khách hàng; câu thông báo tự viết trang trọng, ≤15 chữ.
    - Không dùng ngoặc vuông `[...]` trong AT (Jira hiểu là link).
    - Ví dụ:
      ```
      Dữ liệu chung: gian hàng Shopee có 3 kho sàn. S1 liên kết POS-A, S2 liên kết POS-B, S3 chưa liên kết.
      Sản phẩm X phát sinh tại S1. Tồn Shopee: S1 = 10 (trong đó 2 giữ chỗ khuyến mãi), S2 = 5, S3 = 3.
      AT1 – Đúng: tạo đúng kho
      Ghép cặp "Tạo mới" X. Mong muốn: X tạo tại POS-A; không tạo tại POS-B; không hiện popup chọn kho.
      AT2 – Đúng: tồn khởi tạo
      Mong muốn: tồn khởi tạo X tại POS-A = 16 (8 + 5 + 3). Sai nếu ra 10 (chỉ S1), 18 (cộng giữ chỗ).
      ```
  - **`Deadline` (field `duedate`) KHÔNG phải lúc nào cũng bắt buộc lúc tạo** — đây là ngày PO/business chốt, khác với "estimate" (field `timeoriginalestimate`, dev tự nhập khi chuyển To Do → In Progress theo policy). Nếu hỏi user mà họ nói "không biết, để dev tự estimate" → **để trống `duedate`, không tự bịa ngày** — không nhầm lẫn 2 khái niệm này với nhau.
- **Tránh dùng dấu `-` đứng một mình làm ký hiệu (vd mô tả icon "hiện dấu `-`") trong `description`/AT khi cùng dòng/đoạn đã có mũi tên `->`** — Jira wiki markup coi `-chữ-` là cú pháp gạch ngang (strikethrough); một dấu `-` lẻ đứng cạnh các dấu `-` khác trong `->` trên cùng dòng dễ bị ghép cặp thành vùng bị gạch ngang ngoài ý muốn khi hiển thị. Dùng ký tự trừ Unicode `−` (U+2212, khác hyphen bàn phím) hoặc viết chữ ("dấu trừ") thay vì gõ `-` trần.
- **Squad gán vào field `customfield_11200` ("Squad EP"), KHÔNG viết "[Squad Tên]" vào tiêu đề** — field này là multicheckbox, giá trị hợp lệ: Squad Thông (id 10700), Squad Lợi (10701), Squad Thoại (10702), Squad Hiếu (10703), Squad Cương (10704). Set bằng `"customfield_11200": [{"id": "10703"}]`. Nếu ticket cũ dùng làm mẫu có "[Squad Tên]" trong tiêu đề (quy ước cũ) — khi tạo ticket mới KHÔNG lặp lại cách đó, chuyển hẳn sang field.
- **Label luôn luôn là `flow-feature`** (field `labels`) — **KHÔNG BAO GIỜ tự bịa/tạo label mới** (vd theo tên module/tính năng riêng như "luong-in-ket-noi-may-in"), kể cả khi ticket thuộc 1 epic lớn nhiều task con. Áp dụng cho **mọi task con** trong cùng epic — không để lệch label giữa epic và task con, cũng không để mỗi task con 1 label khác nhau.
- **Luôn luôn gán Sprint** (field `customfield_10005`, nhận sprint id dạng số) — không tạo ticket để trống sprint. Lấy đúng sprint đang active tại thời điểm tạo bằng `GET /rest/agile/1.0/board/436/sprint?state=active,future` (board 436 = board BA) rồi chọn sprint phù hợp (vd "Tháng 11 _ BA") — không hardcode id cũ vì mỗi tháng có sprint mới. Nếu không rõ nên gán sprint nào, hỏi lại user.
- **Task to (nhiều hạng mục con, ảnh hưởng nhiều module, hoặc tích hợp bên thứ 3...) thì tạo `issuetype: "Epic"`, không tạo "Task".** Epic bắt buộc thêm field `customfield_10003` ("Epic Name" — tên ngắn gọn của epic, khác với `summary`).
- **Link 2 chiều bắt buộc:** mã dev mới tạo phải link (`issueLink`, type "Relates") với mã BA gốc đã làm rõ yêu cầu, và mô tả phải có link trang SRS Confluence tương ứng (nếu SRS đã viết riêng, không nhúng trong ticket). `issuelinks` không set được lúc tạo issue (Jira trả lỗi "Field does not support update") — luôn tạo issue trước, rồi gọi `POST /rest/api/2/issueLink` riêng để link.

## Quy trình tạo mã dev (vai trò PO sau khi BA xong luồng + Figma + SRS)

PO tham gia 3 chỗ trước khi tạo mã dev: (1) review luồng + Figma khi BA báo xong (đối chiếu đúng phạm vi đã chốt ở gate — thừa thì cắt, thiếu thì bổ sung; nghiệp vụ đụng module khác thì chạy `impact-analysis` ngay ở bước này, chưa bàn DB/logic code); (2) review SRS cùng squad-ba (Huệ Linh, Trần Hạnh, Thu Hồng, Quyền) sau khi BA viết xong SRS, kiểm SRS bám đúng giải pháp đã chốt, kiểm liên kết 2 chiều Jira ↔ Confluence; (3) tạo mã dev:
- Đúng project EPB (web/BE) hoặc EPM (Mobile), label `flow-feature`, gán Sprint.
- Viết đủ Acceptance Test **trước khi** để ticket ở To Do — thiếu AT thì chưa bàn giao dev được (BA chuẩn bị sẵn nội dung AT, PO chỉ xác nhận/đưa vào ticket).
- Link mã dev với mã gốc và trang SRS (xem rule "Link 2 chiều bắt buộc" ở trên).
- Sau khi tạo xong, PO dự buổi đào tạo & bàn giao cho Dev/QC (Bước 6 trong quy trình BA nội bộ).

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
3. Lưu JSON ra file tạm, chạy script tạo ticket theo hệ điều hành.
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

- Token CHỈ tồn tại trong biến môi trường Windows (User scope) hoặc macOS Keychain, không bao giờ ghi vào file trong repo hay bất kỳ file nào khác trên đĩa.
- KHÔNG in token ra chat/log dưới bất kỳ hình thức nào.
- Output của script chỉ chứa nội dung ticket (không chứa token).
- Tạo ticket là hành động ghi lên hệ thống chung, đồng nghiệp nhìn thấy ngay — luôn xác nhận project + nội dung với user trước khi gọi script tạo ticket.

## References

- @.claude/rules/naming-conventions.md (nếu nội dung fetch được dùng làm input cho `/legacy` import vào `docs/`)
