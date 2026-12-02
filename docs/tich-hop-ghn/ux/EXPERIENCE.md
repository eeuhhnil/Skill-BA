---
name: EasyPOS GHN Integration
status: final
sources:
  - GHN/flow.md
updated: 2026-10-06
---

# EasyPOS GHN Integration — Experience Spine

## Foundation
EasyPOS web desktop. Scope is business flow and low-fidelity layout, not visual identity. See `DESIGN.md`. Wireframe: [wireframes/flow-ghn-desktop-2026-10-06.excalidraw](wireframes/flow-ghn-desktop-2026-10-06.excalidraw).

## Information Architecture

| Surface | Purpose |
|---|---|
| Shipping settings | Connect/disconnect GHN; configure defaults |
| Connection modal | Request OTP; choose new/existing shop; confirm |
| Shipment creation | Enter data, calculate fee, create shipment |
| Shipment detail | Review information and delivery history |
| Cancellation confirmation | Confirm or dismiss cancellation |
| Shipping Returns | Review returned shipments |
| Receipt modal | Confirm physical receipt and stock quantities |
| COD reconciliation | Compare COD, fees, transfer status |

## Voice and Tone
Use concise, operational Vietnamese. Identify the field/action needing attention. Never claim success before confirmation.

## Component Patterns
- Connection modal: shop choice controls required fields; one confirmation calls the matching GHN action.
- Defaults prefill future shipments and can be changed per order.
- Shipment fee is recalculated after relevant changes; stale fee cannot be used to create an order.
- Detail has “Thông tin vận đơn” and “Lịch sử giao hàng” tabs.
- Returns list has “Cần xử lý” / “Đã xử lý”, newest first, filters and pagination.
- Receipt modal records per-item stock-in quantities and discrepancy reasons.
- COD report distinguishes matched, mismatched, and waiting states.

## State Patterns
- Invalid phone/OTP and GHN errors keep the connection modal open.
- Fee failure blocks shipment creation; create timeout enters “Đang xác minh” and must be reconciled before retry.
- Duplicate/out-of-order callbacks do not duplicate history or roll back current status; missing callbacks retain last known status.
- Invalid invoice blocks returned-goods confirmation.
- Inventory failure keeps a return needing processing; invoice failure after stock posting retries only invoice work.
- COD mismatch or missing transfer remains pending, never auto-marked paid.

## Interaction Primitives
- Select shop type before entering OTP; existing shop requires `shop_id`.
- Disconnect/cancel require confirmation; dismissing makes no state change.
- Prevent duplicate shipment, return, inventory, and invoice records.
- Carrier return status creates/links the POS return record, following SPX-like behavior; confirming physical receipt handles stock/documents, not a second return order.

## Accessibility Floor
- Associate labels and errors with fields; do not convey state by grayscale alone.
- Keep tabs, modals, tables, and actions keyboard accessible in reading order.
- Pair status icons with text and announce important state changes to assistive technology.

## Key Flows

### Flow 1 — Nhân viên bán hàng tạo và theo dõi vận đơn
1. Nhân viên mở đơn đủ điều kiện, chọn GHN, kiểm tra dữ liệu người nhận/kiện hàng và COD.
2. EasyPOS tính phí; thay đổi dữ liệu sẽ tính lại phí.
3. Nhân viên xác nhận tạo vận đơn.
4. **Climax:** GHN trả mã vận đơn, đơn chuyển “Chờ lấy hàng”; nhân viên có thể in nhãn và mở chi tiết.
5. Nhân viên theo dõi hai tab; callback GHN cập nhật lịch sử.

Timeout tạo đơn giữ trạng thái “Đang xác minh”; không tạo lại trước khi đối chiếu.

### Flow 2 — Nhân viên xử lý hàng hoàn
1. GHN báo trạng thái hoàn; EasyPOS tạo/liên kết hồ sơ đơn trả theo trình tự tương tự SPX.
2. Nhân viên xem đơn, lịch sử, sản phẩm và điều kiện hóa đơn.
3. Khi hàng thực tế về, nhân viên xác nhận nhận hàng và ghi SL nhập kho/lý do chênh lệch.
4. **Climax:** EasyPOS cập nhật tồn và chứng từ; hồ sơ chuyển “Đã xử lý” khi các phần bắt buộc hoàn tất.

### Flow 3 — Kế toán đối soát COD
1. Kế toán lọc báo cáo theo GHN.
2. Đối chiếu đơn giao thành công có COD, phí GHN và tiền thực nhận.
3. **Climax:** khớp thì xác nhận; lệch/thiếu/chưa chuyển thì để trạng thái chờ xử lý.

## Open Questions
- Giới hạn/khoảng cách gửi lại OTP.
- Endpoint và định dạng in nhãn GHN.
- Ánh xạ trạng thái GHN cuối cùng vào các nhóm EasyPOS.
