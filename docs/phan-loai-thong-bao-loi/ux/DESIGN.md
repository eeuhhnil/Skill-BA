---
status: draft
updated: 2026-12-03
foundation: EasyPOS Design System (hiện có) + widget chatbot PosBot (component thật)
---

# DESIGN.md — Phân loại và hiển thị thông báo hệ thống (Lỗi / Cảnh báo / Thông báo)

EasyPOS đã có design system riêng (`.claude/skills/easypos-design/references/tokens.md`, `components.md`) **và** một component thật đã dựng sẵn đúng use-case của tính năng này: thẻ thông báo "Hỏi trợ lý AI" trong widget chatbot PosBot (`imports/chatbot-widget-posbot.html`, kịch bản demo "Lỗi POS"). Tính năng này **ưu tiên theo đúng component PosBot** cho Lỗi/Cảnh báo, chỉ quay về `components.md` cho phần chưa có ví dụ thật (Toast Thông báo, Input lỗi nhập liệu).

## Brand & Style

Phẳng, gọn, không emoji. Mỗi Loại thông báo có đúng 1 tông màu cố định, không trộn: **đỏ = Lỗi**, **vàng = Cảnh báo**, **xanh lá = Thông báo**. Không dùng xanh dương (`blue/500`) làm màu phân loại — xanh dương dành riêng cho CTA "Hỏi trợ lý AI" (nút hành động, không phải màu của Loại).

## Tokens dùng trong tính năng này

- **Màu theo Loại**: `error/500` (viền trái + icon Thẻ thông báo Lỗi), `warning/500` (viền trái + icon Thẻ thông báo Cảnh báo — suy ra từ `tokens.md`, chưa có ví dụ thật), `success/500` (nền Toast Thông báo), `error/500` (viền + icon Input state Error, dùng cho Cảnh báo nhập liệu).
- **Chữ**: `Be Vietnam Pro 600 15px` (tiêu đề thẻ thông báo — đúng `--font-display` trong file gốc), `Noto Sans 400 13px` (mô tả), `Noto Sans 600 13.5px` (nhãn nút CTA), `16/600 Noto Sans` (chữ trong Toast, theo spec Toast gốc `components.md`).
- **Component dùng nguyên — "Thẻ thông báo góc màn hình"** (từ widget PosBot, class gốc `.pos-toast`): nền trắng, viền trái 4px theo tông Loại, `radius-lg` (12px), `shadow-lg`, góc trên-phải màn hình (`top:24px; right:24px`), nút đóng (X) 28×28 góc trên-phải thẻ, animation trượt vào + nhấp nháy nhẹ 3 lần khi vừa xuất hiện.
- **Component dùng nguyên khác**: Toast (`components.md`, giữa-đáy, `Shadow/lg`, tông Thành công), Input (state Error).
- **Component mở rộng**: không cần mở rộng gì thêm — nút "Hỏi trợ lý AI" (CTA trong thẻ thông báo) đã có sẵn nguyên vẹn trong file gốc (`.pt-btn`): nền `blue/500`, icon `sparkles` 16px, chữ trắng 13.5/600, shadow xanh, hover đậm hơn + nhích lên 1px.

## Ghi chú khác biệt với component gốc

1. **Thẻ thông báo Cảnh báo (tông vàng)** — file gốc PosBot chỉ demo đúng 1 kịch bản (Lỗi, tông đỏ). Tông vàng cho Cảnh báo là suy ra từ `warning/500` trong `tokens.md`, áp cùng công thức (viền trái 4px, icon cùng màu) — `[ASSUMPTION]` cần Design xác nhận lại bằng mắt, chưa có file thật tương ứng.
2. **CTA theo nhóm xử lý Cảnh báo** — file gốc chỉ có 1 loại CTA ("Hỏi trợ lý AI"). Tính năng này dùng lại đúng khung CTA đó cho nhóm "Bị chặn do nghiệp vụ", nhưng đổi nhãn/hành vi cho 2 nhóm còn lại: nhóm "Cần hành động" đổi nhãn nút thành tên hành động cụ thể (không phải sparkles + Hỏi AI); nhóm còn lại bỏ hẳn hàng CTA (không có đường kẻ đứt + nút). Đây là suy luận của BA để không phải tạo thêm shape mới — `[ASSUMPTION]`, xem open-questions.md #11 của SRS.
3. **Tone "Thông báo"** vẫn dùng Toast giữa-đáy của `components.md` (không đổi sang thẻ góc màn hình) vì Thông báo không có CTA/Hỏi AI — khác use-case với thẻ PosBot.
4. **Input state Error** dùng để hiển thị Cảnh báo nhóm "Lỗi nhập liệu" — tái dùng nguyên văn từ `components.md`, không đổi gì.

## Do's and Don'ts

- **Do**: dùng đúng 1 component "Thẻ thông báo góc màn hình" cho cả Lỗi và 3 nhóm Cảnh báo không-inline — chỉ đổi màu viền/icon theo Loại và nội dung CTA theo Nhóm xử lý, không vẽ lại khung mới cho từng mã thông báo.
- **Do**: giữ animation trượt vào + nhấp nháy nhẹ khi thẻ vừa xuất hiện (đã có trong file gốc) — giúp người dùng chú ý dù không có overlay chặn màn hình.
- **Don't**: không thêm overlay/scrim phía sau thẻ thông báo Lỗi/Cảnh báo — đây là thay đổi cố ý so với bản vẽ trước, không phải thiếu sót.
- **Don't**: không thêm màu/font/component ngoài thư viện hiện có + file PosBot cho tính năng này.
- **Don't**: không để quá 3 thẻ thông báo (Lỗi/Cảnh báo) chồng lên nhau cùng lúc ở góc màn hình (BR-phan-loai-thong-bao-loi-015 trong SRS).
