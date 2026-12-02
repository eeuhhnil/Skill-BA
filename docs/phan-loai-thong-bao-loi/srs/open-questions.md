# Câu hỏi mở — Phân loại và hiển thị thông báo hệ thống

| # | Câu hỏi | Người chịu trách nhiệm | Liên quan |
| :-- | :-- | :-- | :-- |
| 1 | Cột "Cần xử lý" ở tab TMĐT gốc có phải là căn cứ để bật nút "Hỏi AI" cho nhóm Cảnh báo "Không có quyền/dữ liệu không còn tồn tại/cần xác nhận/đã lưu có lưu ý" không? | PO (hongbt) | BR-phan-loai-thong-bao-loi-012 |
| 2 | 2 lỗi dữ liệu trong sheet gốc cần sửa trước khi import vào bảng cấu hình: (a) tab Sản phẩm dòng 21 — 2 mã TOKEN_EXPIRED và OTP_NOT_NULL đang gộp 1 ô; (b) tab TMĐT dòng 66 — mã lỗi và message bị đảo chỗ. | Người giữ sheet gốc / PO | FR-01 (BR-005) |
| 3 | Khoảng 100 message đang là tiếng Anh hoặc tên trường kỹ thuật (fromDate, Ikey, "...not found") hoặc chỉ hiện {tên sản phẩm} — đã đánh dấu ở cột "Cần viết lại message" trong tab Phân loại hiển thị. Ai viết lại, và viết lại trước khi SRS này được coi là sẵn sàng triển khai, hay viết lại song song? | Content/BA | FR-01 (trường "Message hiển thị") |
| 4 | Một số dòng dạng "Không tìm thấy…" đang được đoán là Thông báo hoặc Cảnh báo theo câu chữ, chưa chắc đúng — ví dụ cần phân biệt "tra cứu không có kết quả" (Thông báo) với "thao tác trên dữ liệu đã bị xoá" (Cảnh báo). Cần rà lại toàn bộ theo cột "Loại" trong tab Phân loại hiển thị. | PO (hongbt) | BR-003, BR-004 |
| 5 | Có cần màn hình quản trị trên UI để BA/Dev tự sửa Loại/Nhóm xử lý sau này, hay chỉ cần import/migrate một lần rồi sửa trực tiếp trong code/config? | PO + Dev | FR-01, mục 4.1.1 |
| 6 | Tính năng có áp dụng cho App (bán hàng/kho) hay chỉ Web? | PO (hongbt) | Mục 1.3 |
| 7 | Thời gian tự tắt chính thức của Toast "Thông báo" là bao nhiêu giây? | Design | BR-phan-loai-thong-bao-loi-014 |
| 8 | Chưa có Figma/wireframe màu cho 3 component Popup Lỗi, Popup/Toast Cảnh báo, Toast Thông báo — cần Design dựng trước khi dev bắt tay vào, màu sắc/kích thước cụ thể trong SRS mới chỉ là khung dựa theo mô tả của PO. | Design | Mục 4.2.1, 4.3.1, 4.4.1 |
| 9 | Chuẩn Toast/Popup chung của Chương IX (ke-hoach-tich-hop-2027.md) chưa được Product/Design/CTO chốt chính thức — SRS này có cần chờ buổi thảo luận đó trước khi triển khai, hay cứ làm theo quyết định riêng cho 3 phân hệ TMĐT/Sản phẩm/Kho như đã chốt trong hội thoại? | PO (hongbt) + CTO | Toàn bộ mục 4 |
| 10 | BA chưa có quyền truy cập source code của 3 domain TMĐT/Sản phẩm/Kho nên chưa khảo sát được cấu trúc response lỗi/cảnh báo/thông báo hiện tại của từng domain khác nhau thế nào (field name, có field nào tương đương "Loại" sẵn chưa...). Cần Dev tự khảo sát và điền vào bảng so sánh trước khi chốt cấu trúc response chung ở FR-05. | Dev | FR-05 (mục 4.5) |
