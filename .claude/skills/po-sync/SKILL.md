---
name: po-sync
description: Cập nhật Trợ lý PO EasyPOS — quét Jira, Confluence, báo cáo tuần, daily (Google Sheet) và sinh danh sách nhắc việc (việc trễ deadline cần trao đổi với team, việc đang chờ PO, ai thiếu báo cáo hoặc báo cáo sơ sài, hàng chờ cần dọn), ghi vào app Trợ lý PO. Nhận phạm vi all | jira | daily. Dùng khi user nói "po-sync", "cập nhật trợ lý", "quét lại daily", "quét mã tồn", "hôm nay có gì cần làm", "nhắc việc", hoặc khi app gọi chạy nền.
user-invocable: true
argument-hint: "[all|jira|daily] [headless]"
---

# /po-sync — Cập nhật Trợ lý PO

App: https://claude.ai/artifact/YDzFnD6PVnq75VUJuG8suH (tab "Hôm nay"). App đọc document `snapshot/current` trong database của artifact; trạng thái người dùng bấm nằm ở `alertState` (KHÔNG đụng vào). Bản nháp PO bấm Duyệt nằm ở `approvals` (chỉ đọc, và ghi lại `status` sau khi đăng ở Bước 0).

## Tham số

- Phạm vi (mặc định `all`):
  - `jira` = mã Jira tồn + tài liệu Confluence của BA + ghi chú "chờ PO" trong báo cáo tuần.
  - `daily` = daily Google Sheet + đối chiếu deadline báo cáo tuần.
  - `all` = cả hai.
- `headless` = đang chạy nền từ nút trên app (`claude -p`): KHÔNG có tool ArtifactData, KHÔNG hỏi lại người dùng, chỉ ghi file kết quả (Bước 3b). Không có chữ `headless` thì làm Bước 3a.

## Bước 0 — Đăng những gì PO đã duyệt (chỉ khi không headless)

PO duyệt bản nháp bằng nút **Duyệt** trên app → document trong collection `approvals` (`{draftId, alertId, status, type, apply, text}`). Đầu mỗi lần chạy:
1. Đọc collection `approvals` (tool db của artifact, `as_file`), lọc `status = "approved"`, ghi thành mảng JSON ra `tools/po-assistant/.out/approvals-todo.json`.
2. `python -I tools/po-assistant/apply.py tools/po-assistant/.out/approvals-todo.json` → kết quả từng bản nháp `applied` / `error`.
3. Ghi lại từng document approvals: `merge` `{status: "applied"|"error", error?, appliedAt}` để app hiện "Đã đăng" hoặc lỗi.
4. Đưa vào câu trả lời cuối: "Đã đăng N việc bạn duyệt: …", lỗi thì nêu mã và lý do.

Chỉ đăng thứ PO đã bấm Duyệt, đúng `text` và `apply` trong document đó. Không có document duyệt thì KHÔNG ghi gì lên Jira/Confluence. `headless` thì bỏ qua bước này (không có tool db).

## Bước 1 — Thu thập

```
python3 -I tools/po-assistant/collect.py <phạm vi>
```
In ra đường dẫn `tools/po-assistant/.out/collect-<phạm vi>.json`. Đọc file đó và `reports.weekly.text_file` (báo cáo tuần mới nhất có nội dung).

Phạm vi `daily` hoặc `all`: đọc thêm **Google Sheet "Report Daily Dự Án EASYPOS"** (id `1mWiA_WQ2jGWnnpKZC7fFGfzm4ylmUbC-nXiw-8EBMfg`) bằng Google Sheets connector (`get_spreadsheet` fields `sheets.properties` để lấy sheetId; `get_values`):
- Tab `Thành viên` (A:F): Team | Tên | Discord | Đang hoạt động | Nghỉ từ | Nghỉ đến — danh sách người PHẢI báo cáo.
- Các tab tên bắt đầu "Team": đọc `'<tab>'!A6:H45`. Dòng mới nhất ở TRÊN CÙNG; cột STT | Ngày (chỉ ở dòng đầu mỗi ngày, các dòng dưới cùng ngày để trống) | Tên | Hôm trước | Hôm nay | Vướng mắc | Ghi chú. Team Mobile có thêm cột Tiến độ sau "Hôm trước", và một người có thể chiếm nhiều dòng liên tiếp (Tên để trống ở dòng sau).
- Bỏ các dòng ngày tương lai đã tạo sẵn mà chưa điền. Tab `Log`, `Config`, `Helper` là bot của team — không dùng.
- Link item = `https://docs.google.com/spreadsheets/d/<id>/edit#gid=<sheetId của tab>`.

## Bước 2 — Sinh nhắc việc

Mỗi nhắc việc:

```json
{"id": "slug-on-dinh", "scope": "jira|daily", "group": "trao-doi|cho-ban|sap-han|don-dep",
 "title": "≤ 12 chữ", "why": "1 câu: chuyện gì, số liệu", "action": "1 câu bắt đầu bằng động từ: làm gì, với ai",
 "who": "Team Hiếu | BA Huyền | Dương | Bạn", "items": [{"label": "EPB-123 · tóm tắt", "url": "https://…", "meta": "hạn 18/12 · 70%"}]}
```

- `id` ổn định giữa các lần chạy (vd `tre-team-hieu`, `daily-thieu-bao-cao`, `gate-clear`) để trạng thái "Đã xử lý / Nhắc lại" gắn đúng thẻ.
- `hash` = 8 ký tự đầu sha1 của các `items[].label` nối bằng `|` (tính bằng `python3 -c`). Hash đổi → thẻ đã xử lý hiện lại.
- Chỉ dùng dữ liệu có thật, link https thật lấy từ collect.json hoặc sheet. Viết tiếng Việt ngắn, không thuật ngữ kỹ thuật.

### Gọn: tối đa 9 thẻ, mỗi chủ đề 1 thẻ (PO chốt 2026-12-28)

PO thấy 30 thẻ "tràn lan, rối rắm". Các mục ở dưới (jira/daily) là **nguồn để tìm việc**, KHÔNG phải mỗi mục một thẻ. Sau khi tìm xong, gộp vào đúng các thẻ cố định này (bỏ thẻ không có item), không tách thẻ theo từng BA hay từng team:

| group | id | Gộp từ | Item |
|---|---|---|---|
| trao-doi | `tien-do-team` | mọi thẻ `tre-<team>`, `daily-cho-cheo-*`, `sap-han-tuan` | **1 item mỗi team**: label `Team X · tên ngắn các việc`, meta `trễ từ 23/12 · 40%` hoặc `hạn 28–29/12 · nguy cơ`, url tab daily của team. Chờ chéo ghi vào meta của team bị chờ. Mốc sắp hạn gộp thành 1 item cuối. |
| trao-doi | `daily-vuong-mac` | vướng mắc + `daily-chung-lai` | meta thêm "đứng %" cho việc đứng yên |
| trao-doi | `jira-qua-deadline` | `overdue_due` | giữ nguyên |
| cho-ban | `daily-cho-ba` | BA/dev chờ PO trong daily + báo cáo tuần | giữ nguyên |
| cho-ban | `gate-clear` | `clear_wait_gate` | giữ nguyên |
| cho-ban | `ma-jira-o-ban` | `ba_task_held`, `raw_other`, `kd_raw`, `pending` | meta mở đầu bằng loại: `task [BA]` / `chưa thành câu mong muốn` / `giao BA` / `Pending` |
| cho-ban | `tai-lieu-cho-review` | `changed_after_my_comment` (lên đầu) + `unreviewed` của mọi BA | meta `Tên BA · chờ N ngày`, xếp chờ lâu nhất trước |
| cho-ban | `ho-tro-dan-dau` | `jira.support` (đã là 1 thẻ, chỉ sinh khi đạt ngưỡng — xem mục riêng bên dưới) | phân hệ dẫn đầu, số mã kỳ này/kỳ trước |
| don-dep | `don-hang-cho` | `delivery_queue`, `ba_clarifying_stale`, `label_typos` | meta mở đầu `deliveryPos` / `BA làm rõ quá 5 ngày` / `label sai` |
| don-dep | `bao-cao-team` | thiếu daily + sơ sài + báo cáo tuần trống | meta mở đầu `thiếu daily` / `sơ sài` / `báo cáo tuần trống` |

- `action` của thẻ gộp: 1 câu, tách từng vế bằng `;` nếu có nhiều loại.
- Thêm vào kết quả trường `"top"`: đúng **3 việc gấp nhất** `[{"text": "Động từ + với ai + vì sao, ≤ 20 chữ", "url": "https://…"}]`. Ưu tiên: hạn cứng/pháp lý sắp tới → việc PO phải làm hôm nay → việc trễ ảnh hưởng khách. App hiện ô này trên cùng.
### Làm hộ: mỗi thẻ đều có việc trợ lý làm sẵn (PO chốt 2026-12-28)

Mỗi thẻ thêm 3 trường:
- `did`: danh sách câu ngắn "đã làm hộ gì" (vd "Soạn sẵn 6 tin hỏi ngày mới cho từng trưởng nhóm").
- `drafts`: bản nháp `{"id": "<alertId>--<khóa ổn định>", "kind": "copy"|"approve", "type", "to", "label"?, "url"?, "text", "apply"?}`.
  - `copy` = tin nhắn cho team (chưa có kết nối Discord/Slack): app có nút Chép, PO tự dán.
  - `approve` = thứ sẽ ghi lên Jira/Confluence: app có nút Duyệt; chỉ đăng ở Bước 0 lần chạy sau. `apply` theo các op của `tools/po-assistant/apply.py` (jira-comment, jira-label, jira-assign, jira-transition, conf-comment).
- `todo`: việc trợ lý chưa làm được lần này (nặng, cần chạy riêng), để PO biết.

**Quy tắc PO đặt:** trợ lý KHÔNG tự ghi gì lên Jira/Confluence, kể cả comment hay sửa label: mọi thứ là `approve` chờ Duyệt. Kế hoạch, giải pháp, quyết định gate cũng luôn là bản nháp chờ duyệt.

| Thẻ | Làm hộ | Bản nháp |
|---|---|---|
| `tien-do-team` | soạn tin hỏi từng trưởng nhóm: việc nào kịp, việc nào lùi, ngày mới | copy, 1 tin/team |
| `daily-vuong-mac` | soạn tin hỏi người đang vướng / đứng % | copy |
| `jira-qua-deadline` | soạn comment `[~assignee]` hỏi còn làm không, Deadline mới | approve · jira-comment |
| `daily-cho-ba` | `jira-fetch` mã BA đang chờ, tóm tắt điểm cần chốt trước khi trao đổi; có tài liệu thì `po-review-giai-phap` | approve · jira-comment / conf-comment (góp ý giải pháp) |
| `gate-clear` | **`/po-duyet-lam-ro`**: kiểm 5 mục các mã BA trả lại + đề xuất gate Làm / Chưa / Không theo Roadmap 2027; mã "Làm" thì gợi ý **`/po-tao-jira ba`** | approve: Summary mới, Approved + sprint + assign `linhdth_ba`, hoặc Reject kèm lý do |
| `ma-jira-o-ban` | yêu cầu thô / mã KD chưa giao: **`/po-giao-ba`** (liệt kê + gợi ý BA, PO chọn ai); task [BA]: đề xuất giao/dời theo `ba-weekly-plan`; Pending: soạn câu hỏi lý do | approve (giao BA cho ai luôn do PO chọn) |
| `tai-lieu-cho-review` | chạy `po-review-giai-phap` cho tài liệu chờ lâu nhất | approve · conf-comment |
| `don-hang-cho` | soạn tin cho Dương kèm danh sách mã deliveryPos; comment `[~BA]` nhắc trả mã làm rõ quá 5 ngày; sửa label sai | copy + approve · jira-comment / jira-label |
| `bao-cao-team` | soạn tin nhắc từng trưởng nhóm, ghi rõ ai thiếu / sơ sài | copy |

Mã đã qua gate cần task [BA] hoặc BA xong SRS cần mã dev → ghi vào `todo` "chạy `/po-tao-jira`". Đầu tháng (ngày làm việc đầu tiên) thêm vào `todo` của `don-hang-cho`: "chạy `/po-cai-tien-ho-tro` rà mã hỗ trợ tháng trước".

Việc nặng (gate, review tài liệu, kế hoạch task BA, 5 mục làm rõ): mỗi lần chạy làm tối đa 5 mã/tài liệu ưu tiên nhất (chờ lâu nhất, hạn gần nhất); phần còn lại ghi vào `todo` kèm số lượng. Bản nháp viết tiếng Việt ngắn, xưng "mình", gọi tên người nhận (không đoán anh/chị).

- Phạm vi `jira`/`daily` riêng lẻ: chỉ sinh các thẻ có cùng scope trong bảng trên (`tien-do-team`, `daily-vuong-mac`, `daily-cho-ba`, `bao-cao-team` là daily; còn lại là jira); `top` chỉ ghi khi chạy `all`.

### Phạm vi `jira` (scope = "jira")

| group | Lấy từ | action mẫu |
|---|---|---|
| `trao-doi` | Jira `overdue_due` (gộp 1 thẻ) | "Hỏi người phụ trách từng mã: còn làm không, ngày mới" |
| `cho-ban` | Jira `mine.kd_raw` (giao BA), `mine.raw_other` (làm rõ/giao BA), `mine.clear_wait_gate` (gate), `mine.ba_task_held` (giao Huệ Linh/dời sprint), `mine.pending`. Confluence `unreviewed` (gộp theo BA), `changed_after_my_comment`. Báo cáo tuần: "chưa chốt với PO", "PO đang review", "chờ BA/PO xác nhận". | "Duyệt 18 mã đã clear: làm → gán sprint + chuyển Huệ Linh, không làm → Reject" |

JQL chính xác cho từng bucket trên, roster BA (username) và quy tắc gate PO (field `Approved`) không lặp lại ở đây — xem `.claude/skills/ba-elicit-requirements/SKILL.md`, mục "Quy trình tiếp nhận, kiểm 'chưa làm rõ yêu cầu' & gate".
| `don-dep` | Jira `delivery_queue` (báo Dương), `ba_clarifying_stale` (mỗi BA 1 thẻ), `label_typos` | "Nhắn Dương chuyển hoặc đóng 17 mã ở deliveryPos" |

#### Mã hỗ trợ dẫn đầu theo phân hệ

`collect-jira.json` → `jira.support.tickets`: mã do CSKH tạo (reporter `vintt_pos`, loại khác Epic, không nhãn `auto-test`, 60 ngày gần nhất). Với từng mã:

1. Đọc Summary + mô tả, xếp vào đúng 1 trong 13 phân hệ ở `docs/easypos-tong-quan-he-thong.md` mục "13 phân hệ". KHÔNG dùng field Component — đang trống ở cả EPB và EPM (team chưa khai báo, xác nhận 2026-12-28). Bỏ qua mã mà mô tả ghi rõ do kịch bản tự động/QA tự phát hiện (không phải khách phản ánh) kể cả khi thiếu nhãn `auto-test`.
2. Chia theo `created`: kỳ này (0–30 ngày) và kỳ trước (30–60 ngày), đếm theo phân hệ mỗi kỳ.
3. Chỉ sinh **1 thẻ** `cho-ban`, id cố định `ho-tro-dan-dau`, khi có tín hiệu rõ: phân hệ đứng đầu kỳ này có ≥ 5 mã VÀ (chiếm ≥ 40% tổng mã kỳ này HOẶC gấp ≥ 2 lần số mã cùng phân hệ đó ở kỳ trước). Không đạt ngưỡng thì KHÔNG sinh thẻ — giữ app gọn (xem "Trợ lý PO phải gọn" trong memory), không ép ra thẻ mỗi lần quét.
4. Thẻ: `why` nêu số mã kỳ này/kỳ trước của phân hệ đó, `action` = "Đọc hết mã phân hệ này, tìm nguyên nhân chung, quyết định việc cải tiến hoặc gửi HDSD" (xem luồng "Mã hỗ trợ nhiều → cần cải tiến" trong app), `items` = tối đa 5 mã tiêu biểu (label `KEY · tóm tắt ngắn`).

### Phạm vi `daily` (scope = "daily")

Xét **ngày làm việc gần nhất đã có dữ liệu** (D) và 3 ngày trước đó.

1. **Báo cáo đủ chưa** → `don-dep`, id `daily-thieu-bao-cao`: so `Thành viên` (Đang hoạt động = TRUE, không trong khoảng Nghỉ từ–đến) với tên có dòng ở ngày D của tab team. Ghi người không có dòng, hoặc có dòng mà để trống cả "Hôm trước" lẫn "Hôm nay" (ghi "Nghỉ" thì tính là đã báo). Item: `Team · Tên`, meta `không có dòng ngày D` / `để trống`. action: "Nhắc trưởng nhóm đôn đốc …". **Loại trừ Huệ Linh (BA Lead) khỏi check này** — PO xác nhận 2026-12-22 BA Lead không cần ghi daily, dù vẫn xuất hiện trong tab Thành viên. Nếu phát hiện người khác giữ vai trò lead/trưởng nhóm tương tự, hỏi lại PO trước khi áp dụng cùng ngoại lệ, không tự suy luận.
2. **Báo cáo không nghiêm túc** → `don-dep`, id `daily-bao-cao-so-sai`, mỗi người 1 item, meta nêu lý do:
   - "Hôm trước"/"Hôm nay" chép y nguyên từ ngày trước (≥ 2 ngày liền giống ≥ 90%).
   - "Hôm nay" giống hệt "Hôm trước" cùng ngày mà % không đổi.
   - Quá chung chung: dưới 6 chữ, không có việc cụ thể / mã Jira / % (vd chỉ "fix bug", "hỗ trợ").
   - % đi lùi so với ngày trước cho cùng một việc.
3. **Chậm deadline so với báo cáo tuần** → `trao-doi`, mỗi team 1 thẻ, id `tre-<team>`: lấy các việc có mốc ngày trong cột "Kế hoạch tuần tới"/"Dự kiến"/"deadline" của báo cáo tuần; tìm việc tương ứng trong daily của team đó.
   - Hạn đã qua mà daily chưa ghi 100%/done, hoặc không còn nhắc tới → trễ. meta `hạn 22/12 · daily 23/12: 70%`.
   - Hạn trong 2 ngày tới mà daily < 70% → nguy cơ trễ (vẫn để `trao-doi`, meta ghi "nguy cơ").
   - Việc lùi hạn trong báo cáo tuần, dev làm lại do đổi nghiệp vụ → cũng vào thẻ team.
4. **Vướng mắc, đứng %, chờ nhau** → `trao-doi`: id `daily-vuong-mac` (cột Vướng mắc có nội dung, hoặc chữ "chờ", "block", "pending"), `daily-chung-lai` (% không đổi ≥ 3 ngày), `daily-cho-cheo-<a>-<b>` (hai team chờ nhau).
5. **Dev/test chờ BA, design, PO** → `cho-ban`, id `daily-cho-ba`.
6. **Sắp đến hạn** → `sap-han`, id `sap-han-tuan`: mốc trong 3 ngày tới từ báo cáo tuần.

## Bước 3 — Ghi kết quả

Kết quả: `{"at": "<ISO giờ VN, có +07:00>", "scope": "<phạm vi>", "weekly": {"title","url"}, "daily": {"title": "Report Daily Dự Án EASYPOS", "url": "<link sheet>"}, "top": [...], "alerts": [...]}` (bỏ `weekly`/`daily` nếu phạm vi không dùng).

**3a — chạy trong phiên Claude Code thường:** dùng tool `ArtifactData` với url app: `get` collection `snapshot` doc `current` lấy `version` và `alerts` cũ. Giữ lại thẻ cũ có `scope` KHÁC phạm vi đang chạy (phạm vi `all` thì thay hết), thêm thẻ mới, ghi file JSON tạm rồi `set` với `file_path` và `if_version`. Sau đó:
```
osascript -e 'display notification "<N1> việc cần trao đổi · <N2> việc chờ bạn" with title "Trợ lý PO" subtitle "Mở tab Hôm nay"'
```

**3b — `headless`:** dùng tool Write ghi kết quả vào `tools/po-assistant/.out/snapshot-<phạm vi>.json` (đường dẫn tương đối từ thư mục repo). App tự đọc file, gộp và cập nhật. Không gọi ArtifactData, không osascript.

Cuối cùng trả lời ngắn: số thẻ theo nhóm và 3 việc gấp nhất (+ link app nếu không headless).
