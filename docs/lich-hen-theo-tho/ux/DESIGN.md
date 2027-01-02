---
name: EasyPOS – Lịch hẹn theo thợ
description: Màn Lịch hẹn cho loại hình Nail & Spa trên Desktop, Tablet, Mobile — kế thừa toàn bộ EasyDS, chỉ bổ sung 2 component domain cho lưới lịch.
status: final
updated: 2026-12-30
foundation: EasyDS (Figma VgivQW5VZOBOVWDY6XffNL, bản xuất 25/12/2026) — quy tắc theo skill khanh-easypos-ai-rule
sources:
  - docs/lich-hen-theo-tho/giai-phap-so-bo.md
colors:
  note: "Không tạo màu mới. Dùng Semantic / Color = EasyPOS của EasyDS. Mock HTML dùng giá trị xấp xỉ (#0074BD…) chỉ để minh họa; Figma thắng khi lệch."
typography:
  note: "Text Style gốc EasyDS theo mode Semantic / Typography = Desktop | Tablet | Mobile."
rounded:
  note: "Theo EasyDS."
spacing:
  note: "Theo EasyDS; Sizing = Compact (Desktop), Touch (Tablet, Mobile)."
components:
  appointment-grid:
    status: "Đề xuất mới · chờ duyệt (Domain)"
    note: "Lưới Thợ × Giờ. Cột trái cố định tên thợ (Avatar + tên), trục ngang giờ theo bước 30 phút, đường giờ hiện tại màu Brand. Chỉ vùng lưới cuộn ngang/dọc; cột thợ và hàng giờ ghim."
  appointment-block:
    status: "Đề xuất mới · chờ duyệt (Domain)"
    note: "Khối lịch trong lưới: giờ, tên khách, dịch vụ (1 dòng, ellipsis), Status Indicator. Rộng theo thời lượng. Viền trái 3 px theo tone trạng thái. States: Default, Hover (Desktop), Pressed, Selected, Conflict (viền đỏ nét đứt khi trùng giờ)."
---

# DESIGN.md — Lịch hẹn theo thợ

Kế thừa **EasyDS** (Figma `VgivQW5VZOBOVWDY6XffNL`). Tài liệu Đặt bàn F&B chỉ dùng làm nguồn nghiệp vụ; mọi hình thức lấy từ EasyDS hiện tại. Mock trong `mockups/` minh họa bố cục, **spine và Figma EasyDS thắng khi lệch**.

## Brand & Style

Phẳng, gọn, dày thông tin, tiếng Việt đủ dấu, không emoji. Brand Primary là màu hành động duy nhất. Lưới lịch là vùng màu nhiều nhất màn — màu ở đây chỉ để phân biệt **trạng thái**, không trang trí.

## Colors

Không có token mới. Tone trạng thái lịch hẹn ánh xạ vào Tone sẵn có của `Status Indicator` / `Tag`:

| Trạng thái | Tone EasyDS | Ghi chú |
|---|---|---|
| Chờ xếp thợ | Neutral | |
| Đã đặt | Brand | |
| Sắp đến (nhãn) | Warning | Tính theo thời gian cảnh báo trước giờ hẹn |
| Quá giờ (nhãn) | Error | Sau giờ hẹn + thời gian giữ lịch |
| Đã đến | Success | |
| Hoàn tất | Neutral | |
| Đã hủy | Neutral, chữ gạch | Chỉ hiện khi lọc |

## Typography

Text Style gốc EasyDS theo mode thiết bị. Giờ trên trục lưới và trên khối lịch dùng chữ số tabular của EasyDS.

## Layout & Spacing

| Thiết bị | Frame | Sizing | Khung |
|---|---|---|---|
| Desktop | 1920 × 1080 (kiểm thêm 1440) | Compact | `Page Container / Flexible` + `Page Header / Flexible` |
| Tablet | 1024 × 768 (kiểm thêm 1280, dọc) | Touch | Dùng chung khung Desktop |
| Mobile | 393 × 852 (kiểm thêm 320 × 640) | Touch | `Page Container / Mobile` |

Desktop/Tablet: Header → Toolbar → [Panel "Lịch chờ xếp thợ" 280 px | Lưới hoặc Bảng (Fill)]. Panel thu gọn được.

## Elevation & Depth

Theo EasyDS: Drawer, Popover, Confirm dùng elevation và `Overlay V2 / Scrim` sẵn có.

## Shapes

Theo EasyDS. `appointment-block` dùng radius của Card S.

## Components

| Vai trò | Desktop / Tablet | Mobile |
|---|---|---|
| Khung trang | Page Container / Flexible · 11439:291 | Page Container / Mobile · 11939:2222 |
| Header | Page Header / Flexible · 11439:90 (tiêu đề "Lịch hẹn", nút **Đặt lịch** Primary) | Page Header / Mobile · 11938:2181 (Back, action "+") |
| Đổi Lưới / Danh sách | Segmented Control / View Toggle · 11526:32580 | Không có (Mobile chỉ danh sách) |
| Chọn ngày | Date & Time Field / V2 · 11251:31 + Icon Button ‹ › + Button Ghost "Hôm nay" | Date & Time Field / Mobile / Underline · 12516:1041 |
| Tìm | Search Field / V2 · 11250:4260 | Search Toolbar / Mobile · 11938:4861 |
| Lọc thợ | Multi-select Field / V2 · 13194:2641 (Show Summary) | Bottom Sheet + Option List / Mobile |
| Lọc trạng thái | Quick Filter Group / V2 · 11617:2586 | Quick Filter Group / Mobile / Wrap · 12530:1486 |
| Lưới thợ × giờ | **appointment-grid** (mới) | — |
| Khối lịch | **appointment-block** (mới) | List Item / Mobile / Full-bleed · 12525:1939 |
| Lịch chờ xếp thợ | List / Flexible + List Item / Flexible · 11931:847 | Nhóm riêng đầu danh sách |
| Danh sách | Table V2 / Web · Pinned Actions · 12811:6290 | List / Mobile / Full-bleed · 12525:1965 |
| Xem nhanh lịch | Popover / Flexible · 11402:8853 | Bottom Sheet / Mobile / App · 12528:3829 |
| Tạo / sửa lịch | Overlay V2 / Drawer · Slots · 11322:493, **M 680 px** | Page Container / Mobile (Full-screen) + Action Footer / Flexible · 11938:2201 |
| Trường form | Text & Number Field / V2, Select Field / V2 (Combobox cho khách), Date & Time Field / V2, Textarea / V2 | Bản Mobile / Underline tương ứng |
| Cảnh báo trùng lịch | Alert / V2 · 11261:1496, Tone Warning | Alert / V2 |
| Xác nhận hủy | Overlay V2 / Confirm · 11882:491 (Action phá hủy) | Confirm / Mobile / Centered · 12528:4916 |
| Phản hồi | Toast / V2 · 11261:1937 | Toast / V2 |
| Trống | State Content / V2 · 11263:31 | State Content / V2 |
| Trạng thái | Status Indicator · 11190:1705 | Status Indicator |
| Lối vào từ Bán hàng | **Chưa có** Header Action "Lịch hẹn" — đề xuất thêm variant cạnh POS / Header Action / Kitchen · 11489:809 (cùng API: Label, Show Count = số lịch sắp đến) | Lối tắt trên EasyPOS / Home / Feature Grid · 12025:6995 |

Toàn bộ Node ID ở trên lấy từ bản xuất EasyDS 25/12/2026, **chưa mở Figma xác minh key/variant** (UNVERIFIED).

## Do's and Don'ts

- **Do** dùng instance gốc EasyDS; hai component mới đặt ở page Chờ duyệt, không publish.
- **Do** giữ tone trạng thái đúng bảng Colors trên mọi thiết bị.
- **Don't** lấy bố cục, màu, icon từ ảnh trong tài liệu Đặt bàn F&B cũ.
- **Don't** đưa lưới thợ × giờ lên Mobile; Mobile dùng danh sách theo giờ.
- **Don't** thêm cột Thao tác thứ 4: bảng giữ 3 vị trí (Khách đến · Sửa · ⋮).
