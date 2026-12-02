---
status: final
updated: 2026-11-12
source: "Confluence EP-60569901 — BẢNG TIẾP NHẬN & THEO DÕI YCPT SÀN TMĐT, ticket #1, #7, #10"
---

# EXPERIENCE.md — Sàn TMĐT (3 YCPT: #1, #7, #10)

## Foundation
Web desktop 1920×1080, khung "Trang quản lý" của EasyPOS (top bar quản lý + rail trái + card bảng). Không có biến thể mobile/tablet trong phạm vi 3 ticket này. DESIGN.md liền kề là tham chiếu thị giác (kế thừa toàn bộ system hiện có).

## Information Architecture
Rail → **Sàn TMĐT** → 3 màn liên quan:
1. **Cấu hình cửa hàng > Combo** — nơi tạo/sửa combo (ticket #1 chạm vào bước "Cấu hình thành phần").
2. **Ghép cặp sản phẩm** — 2 tab `Chưa ghép` / `Đã ghép` (ticket #7, #10 chạm vào tab `Đã ghép`).
3. **Đồng bộ sản phẩm** — danh sách sản phẩm đã đồng bộ từ sàn (ticket #10).
4. **Hóa đơn** (màn bán hàng / xem trước hóa đơn khi xuất đơn sàn) — nơi hiển thị kết quả ticket #1.

## Component Patterns (phần thay đổi so với hiện có)

### #1 — Checkbox "Hàng khuyến mãi" trong thành phần combo
- Ở mỗi dòng thành phần (cả nhóm **Thành phần cố định** và **Thành phần tùy chọn**), thêm 1 Checkbox đứng trước tên sản phẩm, nhãn `Hàng khuyến mãi`.
- Tick checkbox này **không** bắt buộc tạo biến thể khuyến mãi — đây chỉ là cờ đánh dấu tại cấu hình combo.
- Dòng hóa đơn tương ứng: hiển thị như dòng sản phẩm bình thường (tên đầy đủ, SL, đơn giá, thành tiền) + Tag `Quà tặng` (tông xanh lá, đã có sẵn trong hệ thống) ngay sau tên để phân biệt; thành tiền dòng này vẫn hiển thị đơn giá × SL thật (không phải 0đ hiển thị) nhưng **không cộng vào `Tổng tiền hàng`**.

### #7 — Hủy ghép cặp hàng loạt (tab Đã ghép)
- Thêm cột chọn (Checkbox) đầu bảng + checkbox "chọn tất cả" ở header cột.
- Khi có ≥1 dòng được chọn: thanh filter bar đổi thành thanh hành động `Đã chọn N sản phẩm` (nền `blue/50`, pattern có sẵn trong Data table) + nút `Hủy ghép cặp` (Button Destructive, M).
- Bấm `Hủy ghép cặp` → Confirm dialog (Modal 480, icon cảnh báo) nêu rõ số sản phẩm sẽ hủy, 2 nút `Quay lại` (Secondary) / `Hủy ghép cặp` (Destructive).
- Sau khi xác nhận: xử lý theo từng dòng, đóng popup, Toast tổng kết (`Đã hủy ghép cặp N/N sản phẩm`); dòng nào thất bại thì giữ lại trong bảng kèm icon cảnh báo + tooltip lý do (không được wireframe/Confluence nêu lý do cụ thể — để `[ASSUMPTION]` tooltip chung "Hủy ghép cặp thất bại, vui lòng thử lại").

### #10 — Ảnh sản phẩm ở cột "Tên HH sàn"
- Thumbnail 40×40 (`radius/md`, nền `surface/subtle` khi rỗng) chèn bên trái tên sản phẩm sàn, cùng hàng — áp dụng ở **cả 2 màn**: Ghép cặp sản phẩm (cột sản phẩm sàn, cả 2 tab) và Đồng bộ sản phẩm. Cột sản phẩm POS chỉ hiện ảnh nếu sản phẩm đó có ảnh.
- Nguồn ảnh: ảnh đầu tiên lấy từ Chi tiết sản phẩm trên sàn. Không có ảnh / tải lỗi → ảnh mặc định (icon `Package` xám trên nền `surface/subtle`, pattern `icon/empty` có sẵn).

## State Patterns
| Màn | Trạng thái cần có |
|---|---|
| Cấu hình combo | Mặc định (chưa tick) · Đã tick 1+ thành phần là hàng khuyến mãi |
| Hóa đơn/xem trước | Có dòng hàng khuyến mãi (Tag `Quà tặng`, không cộng tổng) |
| Ghép cặp — Đã ghép | Mặc định · Đã chọn N dòng (thanh hành động) · Popup xác nhận hủy · Toast kết quả · Dòng hủy thất bại (icon cảnh báo) |
| Đồng bộ sản phẩm | Mặc định (có ảnh) · Ảnh lỗi/trống (ảnh mặc định) |

## Interaction Primitives
- Checkbox hàng khuyến mãi: toggle tức thời, không cần lưu riêng (lưu cùng submit cấu hình combo).
- Chọn dòng hàng loạt: tick từng dòng hoặc tick-tất-cả ở header; bỏ chọn khi rời tab hoặc sau khi hủy thành công.
- Xác nhận hủy hàng loạt: luôn qua Confirm dialog, không hủy ngay khi bấm nút (destructive, nhiều dòng).

## Accessibility Floor
- Checkbox "Hàng khuyến mãi" và cột chọn dòng: focus ring chuẩn `blue/100`, label luôn đi kèm (không chỉ icon).
- Ảnh mặc định luôn có `alt` mô tả tên sản phẩm, không để trống.
- Toast kết quả hàng loạt đọc được số liệu rõ ràng (N/N), không chỉ "Thành công".

## Key Flows

**#1 — chị Lan, chủ shop thời trang, tạo combo "Mua áo tặng khăn".** Chị vào Cấu hình cửa hàng > Combo, thêm thành phần cố định là áo và thành phần tùy chọn là khăn. Ở dòng khăn, chị tick checkbox `Hàng khuyến mãi`. Lưu combo. Khi khách mua combo này trên sàn và đơn đổ về POS, hóa đơn in ra có dòng "Khăn quàng cổ nữ OWL" kèm Tag `Quà tặng`, số tiền dòng đó không cộng vào tổng — đúng như sàn TMĐT đã hiển thị, chị không còn bị khách thắc mắc "sao hóa đơn thiếu quà".

**#7 — anh Khoa, nhân viên ghép cặp, dọn lại 40 sản phẩm ghép nhầm sau khi đổi mã SKU hàng loạt.** Anh vào tab Đã ghép, tick chọn tất cả 40 dòng bằng checkbox header, bấm `Hủy ghép cặp`. Popup hiện "Hủy ghép cặp 40 sản phẩm?", anh xác nhận. Hệ thống xử lý và báo Toast "Đã hủy ghép cặp 38/40 sản phẩm" — 2 dòng lỗi vẫn nằm lại trong bảng kèm icon cảnh báo để anh xử lý riêng, thay vì phải hủy tay từng cái như trước.

**#10 — chị Hà, nhân viên ghép cặp mới, ghép sản phẩm lần đầu.** Danh sách sản phẩm sàn toàn chữ khiến chị dễ ghép nhầm 2 mẫu áo giống tên. Sau khi có ảnh 40×40 bên trái tên ở cả màn Đồng bộ sản phẩm và Ghép cặp, chị nhận ra ngay sản phẩm nào là sản phẩm nào qua ảnh bìa, ghép đúng ngay lần đầu.

## Ghi chú phạm vi
Tài liệu này chỉ phủ 3 ticket #1, #7, #10 (các ticket có giải pháp đã duyệt rõ ràng trong bảng Confluence). Không mở rộng sang #2, #3, #4, #5, #6, #8, #9, #11, #12 — các ticket đó hoặc đã bị từ chối/hệ thống đã đáp ứng, hoặc chưa chốt giải pháp.
