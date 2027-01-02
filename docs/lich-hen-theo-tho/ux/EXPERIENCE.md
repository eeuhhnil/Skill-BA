---
name: EasyPOS – Lịch hẹn theo thợ
status: final
updated: 2026-12-30
sources:
  - docs/lich-hen-theo-tho/giai-phap-so-bo.md
design: DESIGN.md
mockups:
  - mockups/lich-hen-theo-tho.html
  - mockups/lich-hen-web-theo-luong.html
---

# EXPERIENCE.md — Lịch hẹn theo thợ

Nghiệp vụ theo `giai-phap-so-bo.md`. Tài liệu này chỉ nói **màn hình hoạt động thế nào**. Mock: [mockups/lich-hen-theo-tho.html](mockups/lich-hen-theo-tho.html) — spine thắng khi lệch.

## Foundation

- Loại hình Nail & Spa; luôn có sẵn, không có màn cấu hình. Thiết lập (thời gian cảnh báo, giữ lịch, thợ hiện trên lịch) nằm ở nút ⚙ Thiết lập trên màn Lịch hẹn.
- Desktop (chuột, phím), Tablet (chạm, không hover), Mobile (chạm, một tay).
- UI system: EasyDS; hình thức xem `DESIGN.md`.

## Information Architecture

| Bề mặt | Desktop / Tablet | Mobile | Đáp ứng |
|---|---|---|---|
| Lối vào | Nút "Lịch hẹn" trên header Bán hàng, badge = số lịch Sắp đến | Lối tắt "Lịch hẹn" ở Trang chủ | Mở lịch nhanh khi khách gọi |
| S1 · Lịch hẹn – Lưới | Mặc định. Panel "nhóm Chưa có thợ" bên trái + lưới thợ × giờ | — | Xem thợ nào trống, giờ nào kín |
| S2 · Lịch hẹn – Danh sách | Bảng, cùng bộ lọc với Lưới | Mặc định (duy nhất), nhóm theo giờ, nhóm "Chưa có thợ" ở đầu | Rà soát, tìm khách |
| S3 · Xem nhanh lịch | Popover gắn khối lịch | Bottom Sheet | Thao tác theo trạng thái |
| S4 · Tạo / sửa lịch | Drawer M bên phải, lưới vẫn thấy | Màn toàn màn hình | Ghi lịch khi khách gọi |
| S5 · Xác nhận hủy | Confirm | Confirm căn giữa | Tránh hủy nhầm |
| → Bán hàng | Bấm **Khách đến** mở màn Bán hàng với đơn có sẵn khách, dịch vụ, thợ, gói; cọc chỉ hiện để đối chiếu | như Desktop | Không nhập lại |

## Voice and Tone

Trang trọng, ngắn (≤ 15 chữ), gọi tên đối tượng cụ thể, không đoán nguyên nhân.

| Tình huống | Câu chữ |
|---|---|
| Lưu thành công | Đã lưu lịch hẹn. |
| Lưu & In thành công, in lỗi | Đã lưu lịch hẹn. Chưa in được phiếu. |
| Hủy thành công | Đã hủy lịch hẹn. |
| Khôi phục | Đã khôi phục lịch hẹn. |
| Confirm hủy – lý do | Khách không đến (mặc định khi Quá giờ) · Khách báo hủy (mặc định còn lại) · Khác |
| Cọc trên đơn (Alert thông tin) | Khách đã cọc {số tiền} ({hình thức}). |
| Gói hết lượt khi Khách đến | Gói {tên gói} đã hết lượt. |
| Tích Đã nhắc khách | Đã đánh dấu nhắc khách. |
| Bỏ tích Đã nhắc khách | Đã bỏ đánh dấu nhắc khách. |
| Tải lịch lỗi | Chưa tải được lịch hẹn. Vui lòng thử lại. |
| Lịch đã bị người khác đổi | Lịch hẹn đã được cập nhật. Vui lòng tải lại. |
| Giờ hẹn đã qua | Giờ hẹn phải sau thời điểm hiện tại. |
| Thời lượng sai | Thời lượng phải lớn hơn 0. |
| Tiền cọc sai | Tiền cọc không hợp lệ. |
| Confirm bỏ thợ khỏi lịch | Bỏ {n} thợ khỏi lịch? {m} lịch chưa diễn ra sẽ về Chưa có thợ. |
| Chi nhánh chưa có nhân viên | Chi nhánh chưa có nhân viên đang hoạt động. |
| Thợ không còn trên lịch | Thợ {tên} không còn trên lịch. |
| Tạo đơn lỗi | Chưa tạo được đơn. Vui lòng thử lại. |
| Dịch vụ ngừng kinh doanh | Dịch vụ {tên} đã ngừng kinh doanh. |
| Khôi phục lịch ngày đã qua | Chỉ khôi phục được lịch từ hôm nay trở đi. |
| Cọc khi hủy (Alert) | Khách đã cọc {số tiền}. |
| Hủy đơn từ Khách đến | Đã mở lại lịch hẹn. |
| Lưu thiết lập | Đã cập nhật thiết lập lịch hẹn. |
| Thiếu thời gian cảnh báo | Vui lòng nhập thời gian cảnh báo. |
| Thiếu thời gian giữ lịch | Vui lòng nhập thời gian giữ lịch. |
| Thời gian sai | Thời gian phải là số nguyên dương. |
| Thông báo tự ghi không đến | {n} lịch ngày {ngày} chưa xử lý đã được ghi Khách không đến. |
| Xem nhanh lịch tự ghi | Tự ghi Khách không đến lúc {giờ} {ngày} do lịch chưa được xử lý. |
| Tách đơn từ lịch hẹn | Không tách được đơn tạo từ lịch hẹn. |
| Chặn xóa dịch vụ – tiêu đề | Không xóa được dịch vụ đang có lịch hẹn chưa diễn ra. |
| Chặn xóa khách – tiêu đề | Không xóa được khách hàng đang có lịch hẹn chưa diễn ra. |
| Chặn xóa – mô tả | Vui lòng xử lý các lịch dưới đây trước khi xóa. |
| Chặn xóa – dòng lịch (link) | {mã lịch} · {ngày} {giờ} · {khách} · {dịch vụ} |
| Chặn xóa – quá 5 lịch | và {n} lịch khác · Xem tất cả |
| Trùng thợ (Alert) | Thợ {tên} bận {giờ}–{giờ}. |
| Gợi ý nhóm Chưa có thợ | Chọn thợ để lịch hiện trên lưới. |
| Helper ô cọc | Chỉ để đối chiếu, không tính vào tiền thu. |
| Helper cảnh báo trước | Lịch hiện màu vàng trước giờ hẹn {X} phút. |
| Helper giữ lịch | Quá {Y} phút khách chưa đến, lịch hiện màu đỏ. |
| Helper thợ hiện trên lịch | Bỏ tích thu ngân, tạp vụ không làm dịch vụ. |
| Xếp thợ một chạm | Đã xếp thợ {tên}. |
| Sau khi bấm Gọi / Zalo | Đánh dấu đã nhắc khách? |
| Dấu đã nhắc | Đã nhắc {giờ} |
| Ngày trống (hướng dẫn) | 1. Bấm ô trống để đặt lịch · 2. Khách tới, bấm Khách đến · 3. Thanh toán như bán hàng thường |
| Lối tắt trong Thiết lập | + Thêm nhân viên |
| Thêm nhân viên từ lịch – thành công | Đã thêm nhân viên {tên}. |
| Sửa kết quả – thành công | Đã cập nhật kết quả lịch hẹn. |
| Sửa kết quả – chọn đơn liên kết | Chọn đơn của khách ngày {ngày} · Không có đơn |
| Nhãn ghi bổ sung | Xong · ghi bổ sung |
| Bán hàng – danh sách nhân viên phục vụ | Trống · Có lịch hẹn {giờ}–{giờ} |
| Bán hàng – chọn người có lịch hẹn (Alert) | {Tên} có lịch hẹn {giờ}–{giờ} với {khách}. |
| Lịch sử – mốc | {giờ} {ngày} · {người làm} — {việc đã làm} (vd: Tạo lịch 04/01 16:00 · Sơn gel – Lan · Zalo; Đổi giờ 15:00 → 16:00; Xếp thợ Lan; Đã nhắc qua Zalo; Khách đến · mở DH000611; Thanh toán xong) |
| Lịch sử – xem thêm | Xem thêm {n} mốc |
| Lịch sử – mốc tự ghi | {giờ} {ngày} · Hệ thống — Tự ghi Khách không đến |
| Hủy / khôi phục lỗi | Chưa cập nhật được lịch hẹn. Vui lòng thử lại. |
| Thợ bị bỏ khỏi lịch | {n} lịch của thợ {tên} đã chuyển sang Chưa có thợ. |
| Thiếu trường bắt buộc | Vui lòng nhập {tên trường}. |
| SĐT sai định dạng | Số điện thoại chưa đúng định dạng. |
| Confirm hủy – tiêu đề | Hủy lịch hẹn? |
| Confirm hủy – mô tả | Lịch của {khách} lúc {giờ} sẽ chuyển sang Đã hủy. |
| Thoát khi chưa lưu | Thoát mà không lưu thay đổi? |
| Trống ngày | Chưa có lịch hẹn trong ngày. |
| Không có kết quả | Không tìm thấy lịch hẹn phù hợp. |
| Lưu thất bại | Chưa lưu được lịch hẹn. Vui lòng thử lại. |

## Component Patterns

| Pattern | Hành vi |
|---|---|
| Toolbar | Ngày (‹ Hôm nay ›) · Tìm (tên, SĐT, mã) · Lọc thợ · Lọc trạng thái nhanh (Tất cả, Chưa có thợ, Đã hẹn, Sắp đến, Quá giờ, Đang làm). Đổi Lưới/Danh sách giữ nguyên bộ lọc. Đã hủy chỉ hiện khi chọn trong lọc trạng thái |
| Lưới | Cột thợ = "Thợ hiện trên lịch". Mặc định cuộn tới giờ hiện tại. Bấm ô trống → S4 với giờ + thợ điền sẵn. Bấm khối → S3. Lịch nhiều thợ hiện ở dòng mỗi thợ, cùng mã lịch |
| Panel Chưa có thợ | Danh sách theo giờ hẹn; bấm → S3 (nút chính "Xếp thợ" mở S4 tại trường Thợ). Thu gọn bằng icon, nhớ lựa chọn theo người dùng |
| Bảng (S2 Desktop) | Cột: Giờ hẹn · Khách (tên + SĐT) · Dịch vụ · Thợ · Thời lượng · Cọc · Trạng thái · Thao tác ghim (Khách đến · Sửa · ⋮ [In phiếu, Hủy lịch / Khôi phục]) |
| S3 Xem nhanh | Khách, SĐT, giờ, dịch vụ – thợ từng dòng, cọc, ghi chú, trạng thái. Nút theo trạng thái: **Đã hẹn** → Khách đến (Primary) · Sửa · ⋮ Hủy lịch. **Chưa có thợ** → Xếp thợ (Primary) · Khách đến · ⋮ [Sửa, In phiếu, Hủy lịch]. Hủy lịch luôn chọn lý do (Khách không đến / Khách báo hủy / Khác). **Đã hủy** → Khôi phục. **Đang làm/Xong** → Xem đơn |
| S4 Form | Thứ tự: Khách hàng (combobox tìm tên/SĐT, "+ Thêm khách mới" cuối danh sách) → Ngày, giờ → Dịch vụ (mỗi dòng: dịch vụ/gói · thợ · giờ bắt đầu (tự nối tiếp, sửa được) · thời lượng; "+ Thêm dịch vụ") → Thời lượng tổng (tự cộng, sửa tay được) → Tiền cọc, hình thức → Ghi chú. Footer: Hủy bỏ · Lưu & In · **Lưu** |
| Chọn dịch vụ | Combobox. Khách có gói còn lượt → nhóm "Gói của khách" lên đầu, hiện "còn 7/10 lượt" |
| Chọn thợ | Select theo dòng dịch vụ; thợ đang có lịch chồng giờ vẫn chọn được, có chú thích "Có lịch 14:00–15:00" |
| Trùng lịch | Alert Warning ngay trên footer drawer khi dữ liệu thay đổi, không chặn Lưu |

## State Patterns

| Bề mặt | Trạng thái | Hiển thị |
|---|---|---|
| Lưới / Danh sách | Đang tải | Skeleton theo cấu trúc lưới / dòng |
| | Trống | State Content: "Chưa có lịch hẹn trong ngày." + nút Đặt lịch |
| | Không kết quả | No Result State + "Đặt lại bộ lọc" |
| | Mất mạng / lỗi tải | Offline State / State Panel + Thử lại |
| Khối lịch | Sắp đến / Quá giờ | Tone Warning / Error, tự đổi theo giờ, không cần tải lại |
| S4 | Lỗi nhập | Lỗi tại trường, giữ dữ liệu; focus trường lỗi đầu tiên |
| | Đang lưu | Nút Lưu Loading, khóa footer, form vẫn đọc được |
| | Lưu lỗi | Toast lỗi, giữ form |
| | Sửa lịch Đã hủy | Không cho mở form; chỉ có Khôi phục |

## Interaction Primitives

| Thao tác | Desktop | Tablet | Mobile |
|---|---|---|---|
| Mở lịch | Click | Chạm | Chạm |
| Xem nhanh | Click khối (hover chỉ đổi nền) | Chạm khối | Chạm dòng |
| Tạo nhanh | Click ô trống | Chạm ô trống | Nút "+" header |
| Đổi giờ / thợ | Qua S4 (không kéo thả đợt này) | Qua S4 | Qua S4 |
| Đóng overlay | Esc, ✕, click scrim | ✕, chạm scrim | ✕, vuốt xuống Bottom Sheet |
| Phím tắt | N = Đặt lịch, T = Hôm nay, ← → đổi ngày | — | — |

Kéo thả khối lịch để đổi giờ/thợ để sau (rủi ro thao tác nhầm trên Tablet).

## Accessibility Floor

- Trạng thái luôn có chữ (Status Indicator), không chỉ màu.
- Khối lịch có tên truy cập: "{giờ}, {khách}, {dịch vụ}, {thợ}, {trạng thái}".
- Vùng chạm ≥ 44 px trên Tablet/Mobile; khối lịch ngắn (15 phút) vẫn cao tối thiểu bằng vùng chạm, phần dư hiện "+n" mở S3.
- Focus đi theo thứ tự Toolbar → Panel → Lưới; Drawer bẫy focus, đóng trả focus về khối vừa mở.

## Responsive & Platform

- **Desktop 1440:** panel Chưa có thợ mặc định thu gọn; lưới hiện 6 giờ, cuộn ngang phần còn lại.
- **Tablet ngang:** khung Desktop, Sizing Touch; panel thu gọn mặc định; lưới ~5 giờ. **Tablet dọc:** mở mặc định Danh sách.
- **Mobile:** chỉ Danh sách; lọc thợ qua Bottom Sheet; Form toàn màn, Action Footer cố định ngoài vùng cuộn, bàn phím không che nút Lưu.

## Key Flows

### F1 · Chị Thảo nhận lịch qua điện thoại (Desktop)

Chị Thảo, chủ tiệm nail ở Cầu Giấy, kiêm thu ngân, có 2 thợ Lan và Hoa. 10:15 chị Mai gọi đặt 14:00 sơn gel + đắp mặt nạ.

1. Đang ở màn Bán hàng, chị bấm **Lịch hẹn** trên header.
2. Lưới hôm nay mở, đường giờ ở 10:15. Dòng Lan 14:00–15:00 trống.
3. Chị bấm ô 14:00 dòng Lan → Drawer mở, giờ 14:00 và thợ Lan điền sẵn.
4. Gõ "0912" → chọn chị Mai có sẵn; nhóm "Gói của khách" hiện "Gói đắp mặt nạ – còn 3/10 lượt".
5. Thêm Sơn gel (Lan) và Đắp mặt nạ từ gói (chọn Hoa). Thời lượng tự lên 90 phút.
6. Đổi thợ Đắp mặt nạ sang Lan → **Alert**: "Thợ Lan bận 15:00–15:30." Chị đổi lại Hoa.
7. **Climax:** bấm Lưu → Toast "Đã lưu lịch hẹn."; khối lịch chị Mai hiện ở dòng Lan 14:00 và dòng Hoa 14:45, cùng mã. Chị Mai nhận tin Zalo xác nhận (khi bật hành động Zalo).

### F2 · Khách đến, tạo đơn không nhập lại (Tablet)

1. 13:30 khối chị Mai chuyển màu **Sắp đến**.
2. 14:05 chị Mai đến; chị Thảo chạm khối → Popover → **Khách đến**.
3. **Climax:** màn Bán hàng mở đơn có sẵn chị Mai, Sơn gel – Lan, Đắp mặt nạ – Hoa (gói chọn sẵn), dòng thông tin "Khách đã cọc 100.000đ (Chuyển khoản)." để đối chiếu; lịch chuyển Đang làm.

### F3 · Khách không đến (Mobile)

1. Thợ Hoa mở app, nhóm 16:00 có lịch anh Tuấn hiện **Quá giờ**.
2. Gọi không được, chạm dòng → Bottom Sheet → **Hủy lịch** → Confirm "Hủy lịch hẹn?".
3. **Climax:** Toast "Đã hủy lịch hẹn."; lịch rời danh sách, khung 16:00 của Hoa trống để nhận khách khác. Anh Tuấn đến muộn → lọc Đã hủy → **Khôi phục**.

## Open Items

- `[ASSUMPTION]` Lối vào header Bán hàng cần variant Header Action mới (chờ designer EasyDS).
- `[ASSUMPTION]` Hai component domain `appointment-grid`, `appointment-block` chưa có trong EasyDS — dựng nháp ở page Chờ duyệt.
- Phím tắt N / T / ← → cần kiểm không trùng phím tắt màn Bán hàng (F1, F8, F9…).
