---
name: po-sync
description: Cập nhật Trợ lý PO EasyPOS — quét Jira, Confluence, báo cáo tuần/ngày, sinh danh sách nhắc việc (việc trễ deadline cần trao đổi với team, việc đang chờ PO, hàng chờ cần dọn) rồi ghi vào app Trợ lý PO và bắn thông báo macOS. Dùng khi user nói "po-sync", "cập nhật trợ lý", "hôm nay có gì cần làm", "nhắc việc", hoặc khi chạy theo lịch hằng sáng.
user-invocable: true
---

# /po-sync — Cập nhật Trợ lý PO

App: https://claude.ai/artifact/YDzFnD6PVnq75VUJuG8suH (tab "Hôm nay"). App đọc **một document** `snapshot/current` trong database của artifact và trạng thái người dùng bấm ở collection `alertState` (KHÔNG ghi vào `alertState`).

## Bước 1 — Thu thập

```
python3 -I tools/po-assistant/collect.py
```
In ra đường dẫn `collect.json`. Đọc file đó, và đọc `reports.weekly.text_file` (báo cáo tuần mới nhất đã có nội dung).

**Daily (Google Sheet "Report Daily Dự Án EASYPOS")** — id `1mWiA_WQ2jGWnnpKZC7fFGfzm4ylmUbC-nXiw-8EBMfg`, đọc bằng Google Sheets connector (`get_values`), KHÔNG qua script:
- Các tab bắt đầu bằng "Team" (Team BA + Designer, Team Thông, Team Lợi, Team Cương, Team Thoại, Team Hiếu, Team Mobile, Team R&D, Team PO DỊCH VỤ). Đọc `'<tab>'!A6:H45` — dòng mới nhất ở TRÊN CÙNG; cột: STT | Ngày (chỉ ghi ở dòng đầu mỗi ngày) | Tên | Hôm trước | Hôm nay | Vướng mắc/Rủi ro | Ghi chú (Team Mobile có thêm cột Tiến độ sau "Hôm trước").
- Bỏ qua các dòng ngày tương lai đã tạo sẵn mà chưa điền.
- Lấy 3–4 ngày làm việc gần nhất, tìm: (1) cột Vướng mắc có nội dung hoặc chữ "chờ", "block", "pending" trong nội dung; (2) việc có % không đổi ≥ 3 ngày; (3) hai team chờ nhau; (4) dev/test chờ BA, design hoặc PO; (5) note chép y nguyên nhiều ngày. Link item = `https://docs.google.com/spreadsheets/d/<id>/edit#gid=<sheetId của tab>` (lấy sheetId bằng `get_spreadsheet` fields `sheets.properties`).
- Tab "Log" là bot daily có sẵn của team (đang lỗi API key từ 02/12) — không dùng.

## Bước 2 — Sinh nhắc việc

Hôm nay = `today` trong collect.json. Mỗi nhắc việc là 1 object:

```json
{"id": "slug-on-dinh", "group": "trao-doi|cho-ban|sap-han|don-dep", "title": "≤ 12 chữ",
 "why": "1 câu: chuyện gì, số liệu", "action": "1 câu bắt đầu bằng động từ: làm gì, với ai",
 "who": "Team Hiếu | BA Huyền | Dương | Bạn", "items": [{"label": "EPB-123 · tóm tắt", "url": "https://…", "meta": "hạn 18/12 · 70%"}]}
```

- `id` ổn định giữa các lần chạy (vd `tre-team-hieu`, `doc-chua-review-huyen`, `gate-clear`), để trạng thái "Xong / Nhắc lại" của người dùng gắn đúng thẻ.
- Sau khi tạo xong, thêm `hash` = 8 ký tự đầu sha1 của danh sách `items[].label` nối lại (dùng `python3 -c`). Hash đổi → thẻ đã bấm Xong sẽ hiện lại vì có việc mới.

Quy tắc nhóm (chỉ dùng dữ liệu có thật, không bịa):

| group | Lấy từ | Gộp theo | action mẫu |
|---|---|---|---|
| `trao-doi` (đỏ) | Báo cáo tuần: việc có ngày hạn < hôm nay mà chưa ghi done/xong; việc bị lùi hạn ("dự kiến 18/12" → "22/12"); việc phải làm lại do đổi nghiệp vụ. Jira `overdue_due`. Daily: vướng mắc, % đứng ≥ 3 ngày, hai team chờ nhau. | Team/người phụ trách | "Hỏi Team Hiếu: vướng ở đâu, ngày xong mới, cần ai gỡ" |
| `cho-ban` (vàng) | Báo cáo tuần: "chưa chốt với PO", "PO đang review", "chờ BA/PO xác nhận". Daily: dev/test chờ BA, design chờ PO. Jira `mine.kd_raw` (giao BA), `mine.raw_other` (làm rõ hoặc giao BA), `mine.clear_wait_gate` (gate có làm không), `mine.ba_task_held` (giao Huệ Linh hoặc dời sprint), `mine.pending`. Confluence `unreviewed` (gộp theo BA), `changed_after_my_comment`. | Loại việc; tài liệu gộp theo BA | "Duyệt 18 mã đã clear: làm → gán sprint + chuyển Huệ Linh, không làm → Reject" |
| `sap-han` (xanh) | Báo cáo tuần: việc hạn trong 3 ngày tới. | Ngày | "Nhắc Team Thông bàn giao paircode 22/12" |
| `don-dep` (xám) | Jira `delivery_queue` (báo Dương), `ba_clarifying_stale` (nhắc từng BA), `label_typos`. Daily: người không ghi daily ngày làm việc gần nhất (không tính "Nghỉ"), note chép y nguyên nhiều ngày. | Loại | "Nhắn Dương chuyển hoặc đóng 17 mã ở deliveryPos" |

Viết tiếng Việt ngắn, không dùng thuật ngữ kỹ thuật. `items[].url` chỉ là link https Jira/Confluence thật lấy từ collect.json; việc trong báo cáo tuần không có mã thì dùng link trang báo cáo tuần.

## Bước 3 — Ghi vào app

Dùng tool `ArtifactData` với `url` của app:
1. `get` collection `snapshot`, doc_id `current` để lấy `version` (nếu chưa có thì bỏ qua).
2. Ghi file JSON tạm `{"at": "<ISO giờ VN>", "weekly": {"title","url"}, "daily": {"title","url"}, "alerts": [...]}` rồi `set` collection `snapshot`, doc_id `current`, `file_path` = file đó, `if_version` = version vừa đọc (bỏ nếu tạo mới).

## Bước 4 — Thông báo

```
osascript -e 'display notification "<N1> việc cần trao đổi · <N2> việc chờ bạn" with title "Trợ lý PO" subtitle "Mở tab Hôm nay"'
```

Cuối cùng báo lại trong chat: số thẻ theo nhóm, 3 việc gấp nhất, link app.
