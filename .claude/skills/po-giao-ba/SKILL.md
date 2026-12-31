---
name: po-giao-ba
description: Giao BA làm rõ các mã Jira đang ở tên PO mà chưa làm rõ yêu cầu (mã KD flow-missBA, yêu cầu thô flow-feature chưa có câu "mong muốn"). Liệt kê mã, phân loại nhanh (trùng / thực chất là lỗi / sai project), hỏi PO giao mã nào cho BA nào, soạn comment "cần làm rõ điểm nào", PO xác nhận rồi mới assign + comment. Dùng khi user nói "giao BA", "assign BA", "chia mã cho BA", "mã chưa làm rõ", hoặc từ thẻ Trợ lý PO.
user-invocable: true
argument-hint: "[mã Jira ...]  (bỏ trống = quét tất cả mã chưa làm rõ đang ở tên PO)"
---

# /po-giao-ba — Giao BA làm rõ yêu cầu

Quy trình tiếp nhận gốc, JQL, roster BA: `.claude/skills/ba-elicit-requirements/SKILL.md`, mục "Quy trình tiếp nhận…". Không tự chế JQL khác.

**Nguyên tắc: KHÔNG assign hay comment khi PO chưa trả lời giao mã nào cho ai.** Không tự chọn BA thay PO, chỉ đưa gợi ý.

## Bước 1 — Lấy danh sách

Có mã truyền vào thì chỉ xét các mã đó. Không thì chạy cả hai:
```
python -I tools/po-assistant/jql.py '<JQL "Mã KD mới về, chưa giao BA">' --desc
python -I tools/po-assistant/jql.py 'project in (EPB, EPM) AND assignee = currentUser() AND labels = flow-feature AND statusCategory != Done AND NOT summary ~ "mong muốn" AND issuetype != Epic ORDER BY created DESC' --desc
```
Bỏ mã có summary bắt đầu bằng `[BA]` (lọc sau khi lấy — JQL không nhận `[` `]` trong `summary ~`). Bỏ mã đã từng qua tay BA (`assignee changed FROM (<roster BA>)`) — đó là việc của `/po-duyet-lam-ro`.

Lấy tải hiện tại của từng BA (số mã đang làm rõ):
```
python -I tools/po-assistant/jql.py 'project in (EPB, EPM) AND labels = flow-missBA AND assignee in (quynhpt_ba_pos, huyenvk_ba_pos, dungttt_ba_pos, linhdth_ba, gianght_ba_pos) AND statusCategory != Done'
```

## Bước 2 — Phân loại nhanh từng mã

Đọc summary + description:
- **Trùng mã cũ** → ghi mã trùng (tìm bằng JQL `summary ~ "<từ khóa>"`), đề xuất link + Reject.
- **Thực chất là lỗi** → đề xuất chuyển luồng bug, không giao BA.
- **Sai project** (việc mobile nằm ở EPB hoặc ngược lại) → đề xuất chuyển project.
- **Cần làm rõ** → ghi 1–3 điểm cụ thể BA cần làm rõ (người dùng là ai, đang làm thế nào, khó ở đâu, mong muốn gì), và module.

## Bước 3 — Hỏi PO (bắt buộc)

In bảng đánh số:

| # | Mã | Tóm tắt | Module | Phân loại | Cần làm rõ | Gợi ý BA |
|---|---|---|---|---|---|---|

Dưới bảng: tải hiện tại của từng BA (vd "Quỳnh 9 · Huyền 4 · Dung 1 · Giang 0 · Linh 3"). Gợi ý BA dựa trên module BA đó đang làm gần đây và tải; ghi rõ là gợi ý.

Hỏi một câu: **"Giao mã nào cho ai? Trả lời kiểu `1,3 Quỳnh · 2 Giang · 4 bỏ`."** Không dùng AskUserQuestion cho danh sách dài (chỉ 4 lựa chọn). Nếu roster PO nêu khác danh sách trong ba-elicit-requirements → làm theo PO và báo lại để cập nhật skill.

## Bước 4 — Soạn và xác nhận

Với từng mã được giao, soạn comment:
```
[~<username BA>] Nhờ làm rõ mã này theo 5 mục. Điểm cần làm rõ:
1. …
2. …
<Reporter quyennc → "Thông tin KD/KH có sẵn trong mô tả, không cần hỏi lại quyennc." · Reporter Dương → "Hỏi trực tiếp Dương nếu cần.">
```
In lại toàn bộ (mã → BA → comment) và hỏi "Ok mình giao luôn nhé?". Mã đề xuất Reject / chuyển project / chuyển bug: chỉ làm khi PO nói rõ.

## Bước 5 — Thực hiện, báo lại

Ghi `tools/po-assistant/.out/giao-ba-<ngày>.json` dạng `[{"draftId": "<mã>-assign", "apply": {"op": "jira-assign", "key": "<mã>", "user": "<BA>"}}, {"draftId": "<mã>-comment", "apply": {"op": "jira-comment", "key": "<mã>"}, "text": "…"}]`, chạy:
```
python -I tools/po-assistant/apply.py tools/po-assistant/.out/giao-ba-<ngày>.json
```
Giữ nguyên label `flow-missBA`, không thêm label. Báo lại ngắn: đã giao mã nào cho ai (kèm link), mã nào lỗi và lý do, mã nào để lại.
