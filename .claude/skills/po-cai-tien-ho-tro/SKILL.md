---
name: po-cai-tien-ho-tro
description: Rà các mã Jira hỗ trợ do CSKH tạo (reporter vintt_pos), xếp theo 13 phân hệ EasyPOS, tìm phân hệ hay phải hỗ trợ nhất và nguyên nhân chung (lỗi lặp lại, thao tác khó hiểu, thiếu tính năng, khách chưa biết dùng), rồi đề xuất cải tiến cho dễ hiểu hơn hoặc bớt lỗi hơn. Đề xuất cải tiến là nháp — PO duyệt mới tạo mã. Dùng khi user nói "rà mã hỗ trợ", "phần nào hay phải hỗ trợ", "cải tiến từ ticket hỗ trợ", "thống kê hỗ trợ", "CSKH báo nhiều", hoặc đầu tháng.
user-invocable: true
argument-hint: "[số ngày, mặc định 30]"
---

# /po-cai-tien-ho-tro — Rà mã hỗ trợ để cải tiến

Khung 13 phân hệ: `docs/easypos-tong-quan-he-thong.md`, mục "13 phân hệ" (vd mẫu in, máy in thuộc phân hệ 12. Quản trị & Cấu hình). Field Component trên Jira đang trống → xếp phân hệ bằng cách đọc summary + mô tả.

**Nguyên tắc: báo cáo là của trợ lý, cải tiến là giải pháp → PO duyệt từng đề xuất trước khi tạo mã.**

## Bước 1 — Lấy mã kỳ này và kỳ trước

N = tham số (mặc định 30):
```
python -I tools/po-assistant/jql.py 'project in (EPB, EPM) AND reporter = vintt_pos AND issuetype != Epic AND created >= -<N>d ORDER BY created DESC' --desc --out tools/po-assistant/.out/ho-tro-ky-nay.json
python -I tools/po-assistant/jql.py 'project in (EPB, EPM) AND reporter = vintt_pos AND issuetype != Epic AND created >= -<2N>d AND created < -<N>d' --out tools/po-assistant/.out/ho-tro-ky-truoc.json
```
Loại Epic (vintt_pos tạo cả epic hành chính như "BÁO CÁO TUẦN – NHÓM TESTER").

## Bước 2 — Xếp phân hệ và đếm

Mỗi mã → 1 phân hệ + 1 nguyên nhân:
- **Lỗi lặp lại**: cùng một lỗi xuất hiện ở nhiều khách / nhiều lần.
- **Khó hiểu, dễ nhầm**: phần mềm làm đúng nhưng khách không hiểu thông báo, không tìm thấy chỗ, thao tác sai.
- **Thiếu tính năng**: khách cần mà phần mềm chưa có.
- **Chưa biết dùng**: tính năng có sẵn, khách chưa được hướng dẫn.

Không chắc phân hệ thì ghi "chưa rõ", không ép. Bảng đếm: phân hệ · kỳ này · kỳ trước · tăng/giảm · nguyên nhân chính.

## Bước 3 — Đào sâu 3 phân hệ đứng đầu (hoặc tăng mạnh nhất)

Đọc hết mã của phân hệ đó, gom thành **cụm vấn đề** (vd "khách không hiểu thông báo lỗi khi ký hóa đơn: 7 mã"). Mỗi cụm đề xuất 1 hướng:
- Lỗi lặp lại → mã cải tiến cho dev sửa tận gốc (nêu mã lỗi mẫu).
- Khó hiểu → viết lại thông báo / thêm hướng dẫn tại chỗ / bớt bước (gắn với hạng mục Toast-Popup và màn ưu tiên trong Roadmap 2027 nếu trùng).
- Thiếu tính năng → yêu cầu thô vào phễu tiếp nhận (sau đó `/po-giao-ba`).
- Chưa biết dùng → tài liệu cho CSKH/khách (skill `easyteacher:soan-hdsd`), không cần mã Jira.

Trước khi đề xuất mã mới, tìm mã đang có cùng chủ đề (`jql.py 'project in (EPB, EPM) AND summary ~ "<từ khóa>" AND statusCategory != Done'`) — có rồi thì đề xuất gắn link / nâng ưu tiên thay vì tạo trùng.

## Bước 4 — Báo cáo và hỏi PO

Ghi báo cáo `tools/po-assistant/.out/ho-tro-<yyyy-mm-dd>.md`: bảng đếm, 3 phân hệ đứng đầu, các cụm vấn đề kèm mã mẫu (link), đề xuất đánh số. Trong chat tóm tắt ngắn + bảng đề xuất:

| # | Phân hệ | Vấn đề (số mã) | Đề xuất | Loại (mã dev / yêu cầu thô / tài liệu / gắn mã có sẵn) |
|---|---|---|---|---|

Hỏi: **"Đề xuất nào làm? Vd `1,3 tạo mã · 2 làm tài liệu · 4 bỏ`."**

## Bước 5 — Làm theo câu trả lời

- Tạo mã: yêu cầu thô → `jira-create` (EPB/EPM đúng phạm vi, `labels: ["flow-feature"]`, sprint, mô tả nêu cụm vấn đề + danh sách mã hỗ trợ mẫu), xem trước rồi tạo qua `tools/po-assistant/apply.py`; link `Relates` với vài mã hỗ trợ tiêu biểu. Mã dev cần AT → chuyển `/po-tao-jira dev`.
- Tài liệu → gợi ý chạy `easyteacher:soan-hdsd` với cụm vấn đề.
- Báo lại: đã tạo mã nào, link gì, còn gì chờ.
