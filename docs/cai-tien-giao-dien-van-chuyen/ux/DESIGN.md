---
name: EasyPOS (kế thừa, không tạo mới)
description: FR-04 "In vận đơn hàng loạt" dùng lại 100% ngôn ngữ thị giác EasyPOS hiện có — không có đề xuất màu/kiểu chữ/khoảng cách mới nào trong phạm vi tài liệu này.
status: final
updated: 2026-12-14
components:
  checkbox-row-table:
    note: "Kế thừa component checkbox dòng bảng đã dùng cho các bulk action khác trên màn Quản lý vận đơn — không đổi style, chỉ thêm state 'disabled/muted' khi vận đơn ở trạng thái không cho in, vd đã huỷ (BR-vanchuyen-004). Hãng không hỗ trợ in hàng loạt vẫn chọn được, báo trong popup (BR-vanchuyen-009)."
  bulk-action-bar:
    note: "Kế thừa thanh bulk action sẵn có — chỉ thêm 1 nút action mới 'In vận đơn hàng loạt' vào cạnh các nút hiện có, cùng style nút action khác trong thanh."
  popup-dialog:
    note: "Kế thừa khung popup chuẩn EasyPOS (tiêu đề đậm + nút đóng ✕ góc phải, như popup cũ FR-04 bản gốc) cho popup 'In vận đơn hàng loạt' mới."
  table-summary-per-carrier:
    note: "Bảng tổng kết theo hãng trong popup dùng style bảng chuẩn (header xám nhạt, dòng phân cách mảnh) như các bảng danh sách khác trong EasyPOS, không phải component mới."
---

## Brand & Style

Không áp dụng — tài liệu này không đưa ra quyết định thương hiệu/thị giác mới. Màn hình thuộc app EasyPOS đã có hệ thống thiết kế riêng (xem skill nội bộ `easypos-design` và Figma library EasyPOS); FR-04 chỉ bố trí lại các component có sẵn theo luồng mới ở `EXPERIENCE.md`.

## Components

- **Checkbox dòng bảng**: thêm state "disabled/muted" (vận đơn ở trạng thái không cho in, vd đã huỷ) — dùng đúng màu/độ mờ disabled chuẩn đã có của hệ thống input EasyPOS, không định nghĩa màu riêng.
- **Thanh bulk action**: thêm 1 nút action "In vận đơn hàng loạt", dùng đúng style nút action đã có trong thanh (không phải nút primary nổi bật khác biệt, để nhất quán với các action khác).
- **Popup tổng kết theo hãng**: dùng khung popup chuẩn; bảng bên trong dùng style bảng chuẩn; nút "In" theo từng dòng là nút action phụ (secondary/outline) theo chuẩn nút trong bảng của hệ thống.

## Do's and Don'ts

- Không tạo màu, icon, hay kiểu bo góc mới cho riêng FR-04.
- Không thiết kế lại khung popup — tái dùng cấu trúc popup cũ (tiêu đề + ✕) đã có trên trang Confluence gốc.
- Việc tô màu/ dựng chính xác theo design system (token thật, spacing thật) để bước sau, dùng skill `easypos-design` khi đã có wireframe này làm input.
