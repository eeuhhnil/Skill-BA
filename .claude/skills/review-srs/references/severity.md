# Phân loại mức độ finding

## P0 — Blocker nghiêm trọng

Dùng khi tài liệu có thể dẫn đến sai lệch nghiêm trọng về dữ liệu hoặc nghiệp vụ cốt lõi, ví dụ:
- Hai quy tắc mâu thuẫn khiến không thể xác định hành vi đúng.
- Luồng có nguy cơ ghi nhận sai tiền, tồn kho, công nợ, hóa đơn hoặc dữ liệu trọng yếu.
- Thiếu quyết định bắt buộc khiến không thể triển khai an toàn.
- Một hành động không thể đảo ngược nhưng điều kiện và hậu quả không được xác định.

P0 không dùng cho lỗi câu chữ hoặc thiếu mô tả nhỏ.

## P1 — Nghiêm trọng, cần sửa trước bàn giao

- Thiếu main/alternative/exception flow quan trọng.
- Thiếu điều kiện trạng thái, quyền hoặc cấu hình có thể làm thay đổi kết quả.
- Edge case có khả năng xảy ra và hậu quả lớn nhưng chưa có cách xử lý.
- Truy vết đứt khiến yêu cầu quan trọng không được đặc tả.
- Hành vi lưu/không lưu/rollback chưa rõ ở thao tác quan trọng.

## P2 — Cần hoàn thiện

- Thiếu chi tiết có thể khiến Dev/QA phải hỏi lại nhưng chưa làm sai nghiệp vụ cốt lõi.
- Một số trường hợp biên ít rủi ro chưa được mô tả.
- Thuật ngữ, thông báo hoặc mô tả chưa nhất quán.
- Thiếu liên kết tham chiếu hoặc mô tả phạm vi ở một phần.

## P3 — Cải thiện chất lượng

- Lỗi trình bày, câu chữ, định dạng.
- Có thể viết gọn/rõ hơn nhưng không ảnh hưởng cách hiểu.
- Gợi ý cải thiện khả năng đọc hoặc bảo trì tài liệu.

## Quy tắc gán mức độ

- Đánh giá theo **khả năng xảy ra × mức độ hậu quả × khả năng phát hiện/khắc phục**, không chỉ theo số lượng.
- Nêu lý do gán mức độ trong finding.
- Nếu chưa đủ thông tin đánh giá hậu quả, dùng `Cần xác nhận mức độ` thay vì gán mức cao theo cảm tính.
- Lệch giữa bảng UI và Figma: dùng mức tham khảo ở mục 6 của `ui-figma-check.md`.
- Phân biệt `Severity` (mức độ ảnh hưởng) với `Priority` (thứ tự xử lý do team quyết định).
