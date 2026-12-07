# Reviewer Gate — Phân loại và hiển thị thông báo hệ thống (srs.md v1, draft)

## Cập nhật vòng 3 (03/12/2026) — đổi pattern hiển thị Lỗi/Cảnh báo theo component thật

PO cung cấp file `chatbot-widget (4).html` (widget PosBot) chứa sẵn component thật cho use-case "Lỗi + Hỏi trợ lý AI": thẻ thông báo góc trên-phải, không overlay, không chặn thao tác. Đã sửa toàn bộ mục 4.2 (FR-02) và 4.3.1–4.3.3 (FR-03, 3 nhóm popup) để khớp đúng component này, thay cho Confirm dialog chặn màn hình đã chốt ở vòng 2. BR-008 và BR-015 đổi nội dung theo hành vi không-chặn. Việc áp dụng cùng khung cho nhóm "Cần hành động" và "Nhóm khác" (vốn chỉ được PO xác nhận rõ cho Lỗi và nhóm "Bị chặn nghiệp vụ") là suy luận riêng của BA, đã thêm open-questions.md #11 để PO xác nhận lại. Đã rà lại tham chiếu BR sau khi sửa — không phát sinh BR treo.


## Cập nhật vòng 2 (01/12/2026) — bổ sung chi tiết giao diện + FR-05

Đã thêm: mô tả vị trí/cách xuất hiện cho Popup Lỗi, Popup Cảnh báo, Toast Thông báo (kèm quy tắc 1 popup/1 thời điểm và xếp chồng tối đa 3 toast); FR-05 "Chuẩn hoá cấu trúc response thông báo giữa các domain" (Actor: Dev) + US-05 + BR-017/018; sửa 2 lỗi tham chiếu BR sai sẵn có trong bảng Cảnh báo (cột "Nút hành động"/"Nút Hỏi AI" ở 4.3.1 trỏ nhầm mã); đổi "Popup/Toast" thành "Popup" cho 3 nhóm Cảnh báo không phải nhập liệu, đúng với quyết định gốc "popup vàng" đã chốt trong hội thoại đầu. Đã rà lại: mọi US/FR/BR đều có tham chiếu chéo (US 5, FR 5, mục 4.x 5, BR 001–018 mỗi mã ≥2 lần xuất hiện). Vẫn giữ `status: draft` — FR-05 phụ thuộc khảo sát thực tế của Dev (open-questions.md #10), chưa thể viết cụ thể hơn vì BA không có quyền truy cập source code 3 domain trong phạm vi repo này.


## A. Cấu trúc
1. Đủ các mục — **Đạt**.
2. Lịch sử thay đổi có dòng cho lần sửa hiện tại — **Đạt**.
3. Tài liệu liên quan dẫn tới đầu vào thực tế — **Đạt** (link Google Sheet mở được; tham chiếu Chương IX là đường dẫn nội bộ trong repo, không phải link ngoài — chấp nhận được vì cùng dùng chung hệ thống tài liệu).

## B. Tổng quan
4. 1.1 đủ ba vế mục đích/đối tượng/kết quả mong muốn — **Đạt**.
5. 1.3 nêu loại hình kinh doanh và nền tảng — **Đạt, có ghi chú**: nền tảng đang là [ASSUMPTION] (Web), chưa xác nhận App — xem open-questions.md #6.
6. 1.4 là bức tranh tổng quan, không field/button — **Đạt** (đã sửa, bỏ chi tiết "nút Hỏi AI/Đóng" khỏi flowchart, chỉ còn mức Loại → FR tương ứng).

## C. Truy vết
7. Mỗi US đọc được "Là…tôi muốn…để…" — **Đạt**.
8. Mỗi US có FR phục vụ, không FR mồ côi — **Đạt** (US-01/02 → FR-02/03/04; US-03 → FR-03; US-04 → FR-01).
9. Mỗi FR có đúng 1 mục 4.x cùng mã/tên — **Đạt**.
10. Mã ổn định, không trùng — **Đạt**.
11. Priority chỉ P1/P2/P3 — **Đạt** (toàn bộ P1).

## D. Mô tả màn hình (4.x.1)
12. Trường nhập liệu nêu đủ max length/format/kiểu dữ liệu/ký tự cho phép — **Không áp dụng, đã ghi rõ**: toàn bộ thành phần trong tính năng này là cấu hình nội bộ hoặc phần tử hiển thị (output), không phải form nhập liệu người dùng — đã thêm ghi chú N/A ở cuối mỗi bảng UI (4.1.1, 4.2.1, 4.3.1, 4.4.1) thay vì bỏ trống.
13. Dropdown nêu nguồn dữ liệu và giá trị mặc định — **Đạt**.
14. Trường bắt buộc/không bắt buộc được đánh dấu — **Đạt**.
15. Có link Figma hoặc ảnh màn hình — **Chưa đạt**, có lý do: chưa có Figma cho 3 component mới (Popup Lỗi, Popup/Toast Cảnh báo, Toast Thông báo); đã gắn [ASSUMPTION] tại từng mục 4.x.1 và đưa vào open-questions.md #8 kèm người chịu trách nhiệm (Design).

## E. Luồng xử lý (4.x.2)
16. Có Mục đích UC và Điều kiện kích hoạt — **Đạt** (cả 4 FR).
17. Main flow là happy case, bước đánh số liên tục — **Đạt**.
18. Main flow không lặp lại validate FE, không liệt kê lại trường nhập — **Đạt** (không áp dụng vì không có form nhập liệu người dùng).
19. BR chỉ tham chiếu bằng mã, không chép lại nội dung — **Đạt** (đã sửa 1 lỗi tham chiếu sai: bước 1 của FR-01 trỏ nhầm sang BR-013, sửa lại thành BR-005).
20. Alternative flow đánh số theo bước gốc, là trường hợp hợp lệ — **Đạt** (đã sửa: tách bước "bấm Đóng" của FR-02 ra khỏi bảng Main flow, đưa đúng vào bảng Alternative flow 3a; sửa chú thích "2a đến 2d" ở FR-03 cho khớp số bước thật).
21. Exception flow có thông báo nguyên văn và hành động hệ thống — **Đạt** (FR-01 bước 2b, FR-02 bước 3b).
22. Phân biệt FE/BE khi phản hồi liên quan quyền/dữ liệu — **Không áp dụng theo quy ước riêng của team**: PO đã yêu cầu không tách nhãn FE:/BE: trong SRS, viết "Phản hồi hệ thống" dạng hành động thuần (ghi nhớ từ các SRS trước) — áp dụng nhất quán trong tài liệu này.

## F. Quy tắc nghiệp vụ (4.x.3)
23. Mỗi BR được tham chiếu ít nhất 1 lần, không có BR treo — **Đạt**, đã rà toàn bộ 14 BR (001–014), mỗi mã đều xuất hiện trong UI hoặc luồng tương ứng.
24. BR viết thành quy tắc kiểm chứng được — **Đạt**, trừ BR-012 và BR-014 có phần [ASSUMPTION] gắn kèm (chưa chốt điều kiện/con số cụ thể) — đã liệt kê ở open-questions.md #1 và #7.

## G. Luồng ảnh hưởng (5)
25. Liệt kê chức năng bị ảnh hưởng — **Chưa đạt, có lý do**: chưa có tài liệu Phân tích ảnh hưởng chính thức; mục 5 đã để trống kèm ghi chú và gợi ý chạy `impact-analysis`, đúng theo quy trình discovery của skill SRS.

## H. Nhất quán
26. Tên trường/màn hình/thông báo thống nhất giữa UI, luồng, BR — **Đạt**, đã rà chéo tên 4 nhóm Cảnh báo và 3 nhóm Lỗi giữa BR-002/003/004 và các bảng UI/luồng tương ứng.
27. Không mâu thuẫn với giải pháp sơ bộ/SRS cũ — **Không áp dụng**, đây là SRS đầu tiên của tính năng này.
28. Không còn [ASSUMPTION]/câu hỏi mở chưa có người chịu trách nhiệm khi status: final — **Chưa áp dụng**, tài liệu đang ở `status: draft`; còn 9 open question, mỗi câu đã gắn người chịu trách nhiệm trong open-questions.md. Cần đóng hoặc chuyển người chịu trách nhiệm nhận trước khi chuyển `final`.

## Kết luận
20/28 mục Đạt thẳng, 6 mục Không áp dụng (có lý do rõ), 2 mục Chưa đạt nhưng đã có ghi chú + open question (thiếu Figma, thiếu Phân tích ảnh hưởng) — đúng như kỳ vọng ở bước Discovery khi 2 đầu vào này chưa có. Đã sửa 3 lỗi phát hiện trong lúc review: 1 tham chiếu BR sai (FR-01 bước 1), 1 lỗi cấu trúc bảng (Alternative flow của FR-02 bị gộp nhầm vào Main flow), 1 lỗi đánh số sai (chú thích "3a-3d" lẽ ra là "2a-2d" ở FR-03). Không phát hiện thêm lỗi nghiêm trọng khác. SRS đủ điều kiện để PO rà lại open-questions.md trước khi coi là final.
