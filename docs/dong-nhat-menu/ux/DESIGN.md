---
name: EasyPOS Sidebar Menu
description: Đồng nhất thứ tự/nhóm hiển thị menu chính EasyPOS (Web + App) — kế thừa hoàn toàn design system EasyPOS hiện có, không phát sinh token thị giác mới.
status: draft
updated: 2026-12-01
---

## Brand & Style

Không có thay đổi thị giác. Đây là một thay đổi thuần Information Architecture (thứ tự + cách nhóm các mục menu) trên nền design system EasyPOS hiện hữu — màu sắc, typography, icon, component sidebar/bottom-nav giữ nguyên 100%.

## Components

- **Sidebar (Web)**: component hiện có, chỉ đổi thứ tự item + thêm separator/label nhóm (nếu chọn phương án có phân cụm) bằng đúng token spacing/typography sẵn có của hệ thống — không tạo component sidebar mới.
- **Bottom-nav / Menu (App mobile)**: tương tự — chỉ đổi thứ tự/nhóm, giữ nguyên icon set và kiểu hiển thị hiện tại.

## Do's and Don'ts

- **Do** tái dùng đúng label, icon, component sidebar/menu đã có trong design system EasyPOS cho từng tab.
- **Do** nếu thêm label nhóm (vd "Vận hành bán hàng"), dùng đúng text style cấp phụ (secondary/caption) đã định nghĩa sẵn trong hệ thống — không tự chế kiểu chữ mới.
- **Don't** đổi icon, màu, kích thước item menu trong phạm vi việc này.
- **Don't** tạo thêm biến thể sidebar/bottom-nav mới — mọi thay đổi chỉ ở tầng sắp xếp/nhóm.
