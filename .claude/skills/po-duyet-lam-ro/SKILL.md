---
name: po-duyet-lam-ro
description: Kiểm phần "BA làm rõ yêu cầu" (5 mục) của các mã BA vừa assign lại cho PO — đủ 5 mục chưa, mục 3 BA đã tự thao tác chưa, mục 5 có lẫn giải pháp không, Summary có khớp không. Đạt thì đề xuất Summary "mong muốn" và hỏi gate Làm/Chưa/Không; chưa đạt thì soạn câu hỏi trả lại BA. Chỉ cập nhật Jira sau khi PO xác nhận. Dùng khi user nói "duyệt làm rõ", "check BA làm rõ", "BA trả lại", "review 5 mục", hoặc từ thẻ Trợ lý PO.
user-invocable: true
argument-hint: "[mã Jira ...]  (bỏ trống = mọi mã BA trả lại trong 30 ngày)"
---

# /po-duyet-lam-ro — Kiểm phần BA làm rõ và duyệt

Checklist gốc và quy tắc gate: `.claude/skills/ba-elicit-requirements/SKILL.md`, mục "Khi BA trả lại — kiểm đủ 5 mục" và "Gate PO". Mẫu 5 mục chuẩn: cùng file, mục "Mẫu thực tế".

**Nguyên tắc: không đổi Summary, không set Approved, không trả mã khi PO chưa xác nhận.** Không tự sửa hộ nội dung 5 mục của BA.

## Bước 1 — Lấy mã

Có mã truyền vào thì dùng. Không thì:
```
python -I tools/po-assistant/jql.py '<JQL "BA đã làm rõ xong, trả lại cho mình">' --desc --comments
```
Bỏ Epic và mã đã có `Approved = Đã duyệt`.

## Bước 2 — Chấm từng mã

Đọc description (phần 5 mục ở đầu) + comment gần nhất. Chấm:

| Tiêu chí | Đạt khi |
|---|---|
| Đủ 5 mục | Có đủ Đặc điểm người dùng · Câu chuyện nghiệp vụ · Phần mềm đáp ứng · Khó khăn · Mong muốn, mỗi mục có nội dung thật |
| Mục 3 | BA ghi đã tự thao tác / đã hỏi tester hoặc dev, không phải đoán |
| Mục 5 | Nói kết quả nghiệp vụ mong muốn; có ghi đã confirm với KD/khách. Giải pháp do **chính khách/KD yêu cầu** (vd "bật/tắt cấu hình…") thì được ghi nguyên — chỉ bắt lỗi khi BA tự thêm bước UI/giải pháp của mình |
| Gọn | Không có 2 khối 5 mục chồng nhau |
| Khớp | Summary (nếu đã đổi) cùng hướng với mục 5 mới nhất |

Đối chiếu `docs/easypos-tong-quan-he-thong.md` khi mục 3 nói phần mềm "chưa có" tính năng — nếu thực tế đã có thì đánh chưa đạt.

- **Đạt** → soạn Summary mới mẫu `[Module] KH mong muốn … để …` (bỏ `[KD] Tên KH —`). Đề xuất gate: Làm / Chưa làm / Không làm + lý do (giá trị, số khách cần, khớp Roadmap 2027 — doc https://claude.ai/artifact/UYkqRqUz6j8MpHWkgULjac) + quy mô Nhỏ/Vừa/To.
- **Chưa đạt** → soạn comment `[~<BA>]` mỗi câu hỏi 1 dòng, ghi ai trả lời (BA / KD / khách).

## Bước 3 — Hỏi PO (bắt buộc)

In bảng:

| # | Mã | BA | Kết quả | Summary mới / Câu hỏi trả lại | Đề xuất gate |
|---|---|---|---|---|---|

Hỏi: **"Duyệt thế nào? Vd `1,2 duyệt + làm · 3 duyệt, chưa làm · 4 trả lại`. Sửa Summary hay câu hỏi thì ghi luôn."** Gate là quyết định của PO — đề xuất chỉ để tham khảo.

## Bước 4 — Thực hiện theo đúng câu trả lời, báo lại

Soạn file `tools/po-assistant/.out/duyet-lam-ro-<ngày>.json` rồi chạy `python -I tools/po-assistant/apply.py <file>`:
- Duyệt → `jira-update {fields: {summary}}`.
- Duyệt + Làm → thêm `jira-update {fields: {customfield_11302: {"value": "Đã duyệt"}, customfield_10005: <sprint id "Tháng X _ BA">}}`, `jira-comment` ghi quy mô, `jira-assign linhdth_ba`. Sprint id lấy bằng `bash .claude/skills/jira-fetch/scripts/get.sh "/rest/agile/1.0/board/436/sprint?state=active,future"`; không rõ sprint nào thì hỏi.
- Không làm → `jira-transition {name: "Reject"}` kèm `text` lý do; nhắc PO báo người tạo.
- Chưa làm → chỉ đổi Summary, giữ ở PO.
- Trả lại → `jira-comment` + `jira-assign` về BA.

Báo lại: mã nào đã duyệt / đưa Huệ Linh / Reject / trả BA, kèm link; lỗi thì nêu lý do. Mã vừa "Duyệt + Làm" gợi ý chạy tiếp `/po-tao-jira` để tạo task [BA].
