---
status: draft
updated: 2026-12-02
foundation: EasyPOS Design System (hiện có)
---

# DESIGN.md — Phân loại và hiển thị thông báo hệ thống (Lỗi / Cảnh báo / Thông báo)

EasyPOS đã có design system riêng (`.claude/skills/easypos-design/references/tokens.md`, `components.md`). Tính năng này **kế thừa toàn bộ** — không tạo bộ màu/chữ/spacing mới, chỉ dùng lại và mở rộng nhẹ 3 component đã có: **Toast**, **Confirm dialog**, **Input (state Error)**.

## Brand & Style

Phẳng, gọn, không emoji. Mỗi Loại thông báo có đúng 1 tông màu cố định, không trộn: **đỏ = Lỗi**, **vàng = Cảnh báo**, **xanh lá = Thông báo**. Không dùng xanh dương (`blue/500`) cho thông báo vì đó là màu hành động chính của sản phẩm, dễ gây nhầm với nút/link.

## Tokens dùng trong tính năng này

- **Màu theo Loại**: `error/50` + `error/500` (icon tròn Popup Lỗi), `warning/50` + `warning/500` (icon tròn Popup Cảnh báo, viền + icon Input Error dùng `error/*` vì đây là lỗi nhập liệu cụ thể — xem ghi chú dưới), `success/500` (nền Toast Thông báo).
- **Chữ**: `Display/Modal title` (tiêu đề Confirm dialog), `Body/md`/`Body/sm` (mô tả, dòng lỗi dưới ô input), `Button/lg` (nút footer), `16/600 Noto Sans` (chữ trong Toast, theo spec Toast gốc).
- **Component dùng nguyên**: Confirm dialog (modal 480, icon tròn 48, footer nút), Toast (giữa-đáy, `Shadow/lg`), Input (state Error), Button (Primary/Secondary).
- **Component mở rộng** (không có sẵn, bổ sung cho tính năng này): **Confirm dialog — biến thể "Hỏi AI"**. Nút Primary đổi nhãn thành "Hỏi AI" kèm icon sparkle (gợi ý, chưa có trong icon set gốc — `[ASSUMPTION]` cần Design chọn icon chính thức), mở một panel/khung hỏi AI khi bấm (ngoài phạm vi DESIGN.md này, xem EXPERIENCE.md).
- **Radius/shadow**: theo đúng bảng chuẩn — `radius/xl` cho Confirm dialog và Toast, `radius/sm` cho Input, `Shadow/lg` cho cả Confirm dialog và Toast.

## Ghi chú khác biệt với component gốc

1. **Tone "Lỗi" của Confirm dialog** — bản gốc trong `components.md` chỉ định nghĩa Confirm dialog với icon `warning/50` (cảnh báo) hoặc `error/50` (destructive, dùng cho xác nhận xoá). Tính năng này thêm cách dùng thứ ba: icon `error/50` + `AlertCircle` cho **trạng thái lỗi đã xảy ra** (không phải hỏi xác nhận trước khi làm gì, mà là báo một thao tác vừa thất bại) — cùng tông màu, khác ngữ cảnh. Không đổi kích thước/bố cục.
2. **Tone "Lỗi" của Toast** — bản gốc đánh dấu `[suy ra]`, chưa xác nhận. Tính năng này **không dùng tone Lỗi của Toast** (Lỗi dùng Confirm dialog, xem EXPERIENCE.md) — nhãn `[suy ra]` trong `components.md` vẫn treo đó cho người sau, không bị ảnh hưởng.
3. **Tone "Thông báo"** mượn nguyên tone "Thành công" (`success/500`) của Toast gốc. `[ASSUMPTION]` — một số nội dung Thông báo mang tính trung tính hơn là "đã thành công" (vd "Đang đồng bộ, vui lòng chờ"); nếu Design thấy xanh lá gây hiểu lầm, có thể cân nhắc thêm tone thứ 4 (xanh dương nhạt, info) ở một vòng sau — ngoài phạm vi bản vẽ này.
4. **Input state Error** dùng để hiển thị Cảnh báo nhóm "Lỗi nhập liệu" — tái dùng nguyên văn, không đổi gì. Gọi là "Cảnh báo" ở tầng nghiệp vụ (SRS) nhưng ở tầng component vẫn là state "Error" sẵn có của Input — không tạo thêm state mới.

## Do's and Don'ts

- **Do**: giữ nguyên khung Confirm dialog 480/Toast đã có cho mọi mã thông báo mới phát sinh sau này — chỉ thay icon, tông màu, nội dung theo Loại đã cấu hình (FR-01 trong SRS), không vẽ lại từ đầu cho từng mã.
- **Do**: Popup Lỗi và Popup Cảnh báo dùng chung 1 component (Confirm dialog), chỉ khác tông màu/icon/nút footer theo Loại và Nhóm xử lý.
- **Don't**: không thêm màu/font/component ngoài thư viện hiện có cho tính năng này — kể cả tone "Lỗi" của Toast (xem ghi chú 2).
- **Don't**: không hiển thị 2 popup cùng lúc (BR-phan-loai-thong-bao-loi-015 trong SRS) — kể cả khi 1 cái là Lỗi, 1 cái là Cảnh báo.
