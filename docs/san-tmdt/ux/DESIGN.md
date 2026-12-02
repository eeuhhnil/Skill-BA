---
status: final
updated: 2026-11-12
foundation: EasyPOS Design System (hiện có)
---

# DESIGN.md — Sàn TMĐT (3 YCPT: #1, #7, #10)

EasyPOS đã có design system riêng (xem `.claude/skills/easypos-design/references/tokens.md` và `components.md`). Ba màn hình trong `EXPERIENCE.md` **kế thừa toàn bộ** hệ thống đó — không tạo bộ màu/chữ/spacing mới. Mục này chỉ ghi lại những gì 3 màn **dùng tới**, không lặp lại cả thư viện.

## Brand & Style
Phẳng, gọn, dày thông tin, tiếng Việt đủ dấu, không emoji. Xanh `blue/500 #0074BD` là màu hành động chính duy nhất.

## Tokens dùng trong 3 màn này
- Màu: `blue/500` (action chính, link), `success/500`/`success/50` (tag "Hàng khuyến mãi", kết quả thành công), `error/500` (nút Hủy ghép cặp — destructive, kết quả thất bại), `surface/page`, `surface/subtle`, `border/default`, `border/faint`, `text/secondary`.
- Chữ: `Display/H5` (tiêu đề trang), `Title/md`/`Title/sm` (tiêu đề modal, tên sản phẩm), `Body/md`/`Body/sm` (mô tả, chú thích), `Number/table` (số tiền, số lượng trong bảng — tabular, căn phải).
- Component có sẵn, dùng nguyên: Checkbox, Data table (+ cột chọn, thanh "Đã chọn N dòng"), Tag, Button (Primary/Secondary/Destructive), Modal 480 (confirm dialog), Toast, Page header, Filter bar, Pager, Form section.
- Radius/spacing: theo bảng chuẩn (`radius/md` nút/card nhỏ, `radius/xl` card nội dung, lưới 4px).

## Do's and Don'ts
- **Do**: giữ nguyên khung "Trang quản lý — danh sách" và "Popup trên màn" đã có cho mọi màn danh sách/confirm mới.
- **Don't**: không thêm màu, font, hoặc component ngoài thư viện hiện có cho 3 YCPT này (phạm vi nhỏ, không phải màn mới hoàn toàn).
