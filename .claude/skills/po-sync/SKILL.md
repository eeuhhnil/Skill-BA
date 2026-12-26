---
name: po-sync
description: Cập nhật Trợ lý PO EasyPOS — quét Jira, Confluence, báo cáo tuần, daily (Google Sheet) và sinh danh sách nhắc việc (việc trễ deadline cần trao đổi với team, việc đang chờ PO, ai thiếu báo cáo hoặc báo cáo sơ sài, hàng chờ cần dọn), ghi vào app Trợ lý PO. Nhận phạm vi all | jira | daily. Dùng khi user nói "po-sync", "cập nhật trợ lý", "quét lại daily", "quét mã tồn", "hôm nay có gì cần làm", "nhắc việc", hoặc khi app gọi chạy nền.
user-invocable: true
argument-hint: "[all|jira|daily] [headless]"
---

# /po-sync — Cập nhật Trợ lý PO

App: https://claude.ai/artifact/YDzFnD6PVnq75VUJuG8suH (tab "Hôm nay"). App đọc document `snapshot/current` trong database của artifact; trạng thái người dùng bấm nằm ở `alertState` (KHÔNG đụng vào).

## Tham số

- Phạm vi (mặc định `all`):
  - `jira` = mã Jira tồn + tài liệu Confluence của BA + ghi chú "chờ PO" trong báo cáo tuần.
  - `daily` = daily Google Sheet + đối chiếu deadline báo cáo tuần.
  - `all` = cả hai.
- `headless` = đang chạy nền từ nút trên app (`claude -p`): KHÔNG có tool ArtifactData, KHÔNG hỏi lại người dùng, chỉ ghi file kết quả (Bước 3b). Không có chữ `headless` thì làm Bước 3a.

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

### Phạm vi `jira` (scope = "jira")

| group | Lấy từ | action mẫu |
|---|---|---|
| `trao-doi` | Jira `overdue_due` (gộp 1 thẻ) | "Hỏi người phụ trách từng mã: còn làm không, ngày mới" |
| `cho-ban` | Jira `mine.kd_raw` (giao BA), `mine.raw_other` (làm rõ/giao BA), `mine.clear_wait_gate` (gate), `mine.ba_task_held` (giao Huệ Linh/dời sprint), `mine.pending`. Confluence `unreviewed` (gộp theo BA), `changed_after_my_comment`. Báo cáo tuần: "chưa chốt với PO", "PO đang review", "chờ BA/PO xác nhận". | "Duyệt 18 mã đã clear: làm → gán sprint + chuyển Huệ Linh, không làm → Reject" |
| `don-dep` | Jira `delivery_queue` (báo Dương), `ba_clarifying_stale` (mỗi BA 1 thẻ), `label_typos` | "Nhắn Dương chuyển hoặc đóng 17 mã ở deliveryPos" |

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

Kết quả: `{"at": "<ISO giờ VN, có +07:00>", "scope": "<phạm vi>", "weekly": {"title","url"}, "daily": {"title": "Report Daily Dự Án EASYPOS", "url": "<link sheet>"}, "alerts": [...]}` (bỏ `weekly`/`daily` nếu phạm vi không dùng).

**3a — chạy trong phiên Claude Code thường:** dùng tool `ArtifactData` với url app: `get` collection `snapshot` doc `current` lấy `version` và `alerts` cũ. Giữ lại thẻ cũ có `scope` KHÁC phạm vi đang chạy (phạm vi `all` thì thay hết), thêm thẻ mới, ghi file JSON tạm rồi `set` với `file_path` và `if_version`. Sau đó:
```
osascript -e 'display notification "<N1> việc cần trao đổi · <N2> việc chờ bạn" with title "Trợ lý PO" subtitle "Mở tab Hôm nay"'
```

**3b — `headless`:** dùng tool Write ghi kết quả vào `tools/po-assistant/.out/snapshot-<phạm vi>.json` (đường dẫn tương đối từ thư mục repo). App tự đọc file, gộp và cập nhật. Không gọi ArtifactData, không osascript.

Cuối cùng trả lời ngắn: số thẻ theo nhóm và 3 việc gấp nhất (+ link app nếu không headless).
