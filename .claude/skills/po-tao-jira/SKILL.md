---
name: po-tao-jira
description: Tạo mã Jira cho BA (task [BA] làm giải pháp, từ mã gốc đã qua gate) và tạo mã dev tương ứng (Web EPB / Mobile EPM, có Acceptance Test, Squad, sprint) khi BA xong SRS — đủ field bắt buộc, link 2 chiều mã gốc ↔ task BA ↔ mã dev ↔ SRS. Luôn in bản xem trước cho PO xác nhận rồi mới tạo. Dùng khi user nói "tạo jira cho BA", "tạo task BA", "tạo mã dev", "tạo jira cho dev", "bàn giao dev", hoặc từ thẻ Trợ lý PO.
user-invocable: true
argument-hint: "ba <mã gốc ...> | dev <mã gốc hoặc task [BA]> [link SRS]"
---

# /po-tao-jira — Tạo mã cho BA và mã dev tương ứng

Mọi quy tắc field (project EPB/EPM, AT `customfield_11301`, Squad `customfield_11200`, label `flow-feature`, sprint `customfield_10005`, Epic Name `customfield_10003`, link 2 chiều, ký tự `-`): **`.claude/skills/jira-fetch/SKILL.md`, mục "Tạo ticket Jira mới" và "Quy trình tạo mã dev"**. Đọc mục đó trước, không chép lại quy tắc khác.

**Nguyên tắc: in bản xem trước đủ field, PO nói ok mới tạo.** Field không chắc (project, sprint, squad, BA, deadline) thì hỏi, không đoán.

## Chế độ `ba` — task [BA] từ mã gốc đã qua gate

1. Mã gốc: lấy từ tham số, hoặc mã `Approved = "Đã duyệt"` chưa có task [BA] link tới:
   `python -I tools/po-assistant/jql.py 'assignee = currentUser() AND status not in ("Done Test",Reject) AND Approved = "Đã duyệt" AND resolution = Unresolved ORDER BY updated DESC' --desc` (xem `links`).
2. Mỗi mã gốc soạn 1 task:
   - `summary`: `[BA] <Module>_<tên ngắn nghiệp vụ>` (theo các mã [BA] hiện có, vd "[BA] Sản phẩm_Xem và tính giá xuất kho…").
   - Cùng project với mã gốc; `issuetype` Task (Epic nếu To/nhiều module); `labels: ["flow-feature"]`; sprint "Tháng X _ BA" (board 436); `customfield_11301: "Task Nghiệp vụ không có AT"`.
   - `description`: link mã gốc, quy mô (Nhỏ/Vừa/To) và phạm vi Web/Mobile đã chốt ở gate, đầu ra mong đợi (luồng + Figma → SRS theo quy trình BA Bước 1–6).
   - BA nhận: **hỏi PO** (gợi ý theo phân việc của Huệ Linh trong báo cáo tuần). Deadline: hỏi, không biết thì để trống.
3. Xem trước → PO ok → file JSON gồm `jira-create {fields, ref: "ba1"}` rồi `jira-link {inward: "<mã gốc>", outward: "$ba1"}` → `python -I tools/po-assistant/apply.py <file>`.

## Chế độ `dev` — mã dev khi BA xong SRS

1. Đọc mã gốc / task [BA] (`jql.py "key = <mã>" --desc --comments`) và trang SRS (skill `confluence-fetch`; link SRS lấy trong ticket hoặc PO đưa). Chưa có SRS đã duyệt → dừng, báo PO.
2. Tách mã theo phạm vi trong SRS: Web/BE → `EPB`, Mobile → `EPM` (task Mobile chỉ bắt kịp Web → chỉ tạo EPM). Nhiều hạng mục / nhiều module → Epic + task con.
3. Mỗi mã dev:
   - `summary`: `[W] …` / `[M] …` theo mẫu mã dev hiện có.
   - `description`: mô tả đủ để dev làm (không chỉ dán link), link SRS, link mã gốc.
   - `customfield_11301` AT: lấy phần AT BA chuẩn bị trong SRS, đúng chuẩn AT trong jira-fetch (dữ liệu chung + `ATn – Đúng/Ngoại lệ/Giao diện` + `Mong muốn:` + `Sai nếu…`). Thiếu AT → dừng, nhờ BA bổ sung, không tự bịa.
   - EPB: hỏi Squad (`customfield_11200`). Sprint dev: hỏi PO hoặc lấy sprint "Tháng X _ Squad" đang chạy.
4. Xem trước toàn bộ (project, type, summary, squad, sprint, AT) → PO ok → `jira-create` từng mã (ref `dev1`, `dev2`…) rồi `jira-link` mỗi mã dev với mã gốc và task [BA] → chạy apply.py.

## Báo lại

Danh sách mã đã tạo (link `https://jira-sds.softdreams.vn:8080/browse/<key>`), đã link với mã nào; lỗi Jira thì dán nguyên thông báo lỗi và đề xuất sửa. Nhắc PO: dự buổi bàn giao Bước 6 cho Dev/QC.
