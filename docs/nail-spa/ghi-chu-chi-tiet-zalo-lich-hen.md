# Lộ trình phát triển loại hình Nail & Spa

> Ngày lập: 30/12/2026 · Ticket gốc: [EPB-29889](https://jira-sds.softdreams.vn:8080/browse/EPB-29889) (P1), liên quan [EPB-29894](https://jira-sds.softdreams.vn:8080/browse/EPB-29894) (P2)
> Nguồn: `docs/salon-toc/uc-salon-toc.md`, Confluence [Tích hợp Zalo OA](https://confluence-sds.softdreams.vn:8090/spaces/EP/pages/60568686) (Phase 0, 1a, 1b, 2 — Web và Mobile), [Đặt bàn trước – Web](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698265)
> Nguyên tắc: **không làm luồng mới** — bổ sung hành động, tham số vào tab "Gửi tin tự động" của Phase 1b. POS phát hiện sự kiện và tự gửi tin, như 6 hành động hiện có.

## 1. Zalo OA đã đáp ứng gì

| Phase | Đã có | Nail & Spa dùng được |
|---|---|---|
| 0 – Kết nối OA | Kết nối/ngắt OA, tải logo, nhận sự kiện Zalo | ✅ |
| 1a – Chat | Chat tư vấn, nhóm chat, nhãn, câu trả lời mẫu; khách điền biểu mẫu → tạo/gắn khách, lưu UID | ✅ (UC-09) |
| 1b – Tin ZBS (Web + Mobile) | Tạo mẫu, gửi Zalo duyệt, sửa mẫu bị từ chối; **gắn mẫu vào hành động, POS tự gửi khi có sự kiện**; chọn gửi qua UID/SĐT, khung giờ; lịch sử gửi; gửi tay | ✅ khung để bổ sung |
| 2 – Tạo đơn trong chat | Tạo đơn từ hội thoại, gửi tin tóm tắt đơn | ✅ |

6 hành động POS đang tự gửi (Phase 1b, mục 4.5.4):

| Hành động | Sự kiện POS | Nail & Spa |
|---|---|---|
| 1. Thông báo tích điểm | Hóa đơn hoàn tất, đã cộng điểm | ✅ dùng ngay |
| 2. Chương trình khuyến mại | Tạo CTKM | ✅ dùng ngay |
| 3. Trạng thái giao hàng | Vận đơn đổi trạng thái | Không dùng |
| 4. Đánh giá dịch vụ sau mua | 3 ngày sau hóa đơn tại quầy | ⚠️ cố định 3 ngày, spa cần gửi trong ngày |
| 5. Xác nhận đặt bàn / đặt chỗ | (a) tạo phiếu đặt/lịch hẹn; (b) trước giờ hẹn gửi nhắc | ⚠️ đã có sẵn "lịch hẹn" + nhắc trước giờ, nhưng gắn với phiếu đặt bàn F&B/khách sạn; Nail & Spa chưa có lịch hẹn |
| 6. Chúc mừng sinh nhật kèm voucher | Quét hằng ngày theo ngày sinh | ✅ dùng ngay (UC-07) |

**Còn thiếu cho Nail & Spa:** tin hóa đơn có lượt/số dư thẻ; gửi cảm ơn/đánh giá trong ngày; lịch hẹn theo thợ để hành động 5 có sự kiện; nhắc khách quay lại, gói sắp hết lượt/hạn.

## 2. Lộ trình

| Giai đoạn | Bổ sung vào luồng Phase 1b | BA | Dev | Ticket |
|---|---|---|---|---|
| 1 | Hành động 7 "Hóa đơn dịch vụ"; hành động 4 cho chọn thời điểm gửi | 28–31/12 | 04–08/01/2027 | EPB-29889 |
| 2 | Lịch hẹn theo thợ (từ Đặt bàn F&B) — tạo sự kiện cho hành động 5 | Tuần 2–3 T1/2027 | T2/2027 | Cần tạo |
| 3 | Mở hành động 5 cho Nail & Spa + tham số dịch vụ, thợ; hành động 8 "Nhắc khi quá giờ hẹn" | Tuần 4 T1/2027 | T2/2027 (sau GĐ2) | Cần tạo |
| 4 | Hành động quét hằng ngày: lâu chưa quay lại, gói sắp hết lượt/hạn, điểm sắp hết hạn | T2/2027 | T3/2027 | EPB-29894 |
| 5 | Khách tự đặt lịch qua Zalo, giữ/hủy lịch bằng nút trong tin | Sau T3/2027 | — | Backlog |

## 3. Giai đoạn 1 — Tin khi thanh toán (yêu cầu 1, EPB-29889)

### 3.1. Hành động 7 – Hóa đơn dịch vụ (mục đích Giao dịch; loại hình Nail & Spa)

| Hạng mục | Mô tả |
|---|---|
| Sự kiện kích hoạt | Hóa đơn hoàn tất (thu ngân bấm Thanh toán) |
| Gửi tin ở đoạn nào | Ngay sau khi POS trừ lượt gói liệu trình / trừ số dư thẻ của hóa đơn, để tham số "còn lại" là số mới nhất |
| Điều kiện gửi | Hành động đã chọn mẫu Đã duyệt; khách không phải khách lẻ; xác định được người nhận (mục 4.5.5); hóa đơn thuộc chi nhánh gắn OA |
| Không gửi khi | Khách lẻ; hành động chưa chọn mẫu |
| Sau khi gửi | Hủy hóa đơn, trả hàng, sửa hóa đơn: không thu hồi, không gửi lại (như hành động 1) |
| Khung giờ | Gửi ngay, không chờ khung giờ (tin giao dịch khách cần lúc đang ở tiệm); ngoài 6h–22h thì chờ 6h |
| Tham số | Có sẵn: `{ten_khach_hang}`, `{ten_cua_hang}`, `{thoi_gian}`, `{ma_don_hang}`. Bổ sung (bảng dưới) |

Tham số bổ sung vào bộ tham số chung (BR-zbs-020):

| Tham số | Mô tả | Ví dụ |
|---|---|---|
| `{dich_vu}` | Tên các dịch vụ trên hóa đơn, cách nhau dấu phẩy | Sơn gel, Đắp mặt nạ |
| `{nhan_vien_thuc_hien}` | Tên thợ thực hiện, cách nhau dấu phẩy | Lan, Hoa |
| `{tong_tien}` | Tổng tiền khách trả | 350.000đ |
| `{phuong_thuc_thanh_toan}` | Phương thức thanh toán | Chuyển khoản |
| `{ten_goi}` | Gói liệu trình đã trừ lượt | Gói gội 10 buổi |
| `{luot_con_lai}` | Số lượt còn lại của gói | 7/10 |
| `{so_du_the}` | Số dư thẻ còn lại sau khi trừ | 820.000đ |

- Hóa đơn không trừ gói/thẻ → `{ten_goi}`, `{luot_con_lai}`, `{so_du_the}` hiện "Không áp dụng" (mẫu Zalo không cho tham số trống).
- Hóa đơn trừ nhiều gói → `{ten_goi}`, `{luot_con_lai}` ghi lần lượt từng gói, cách nhau dấu phẩy.
- Cần kiểm tra trên sản phẩm: thẻ nạp tiền có số dư chưa (UC-16). Chưa có thì GĐ1 chưa làm `{so_du_the}`.

### 3.2. Hành động 4 – Đánh giá dịch vụ sau mua: thêm thời điểm gửi

- Thêm ô **Gửi sau** cho hóa đơn tại quầy: 2 giờ · 1 ngày · 3 ngày. Mặc định 3 ngày như hiện tại; loại hình Nail & Spa mặc định 2 giờ.
- Dùng hành động này làm "tin cảm ơn sau dịch vụ" — mẫu Đánh giá dịch vụ đã có câu cảm ơn theo từng mức sao, khách vừa nhận lời cảm ơn vừa đánh giá; không thêm hành động riêng để cửa hàng không tốn hai tin.
- Các quy tắc khác giữ nguyên (hủy/trả hàng trước giờ gửi thì không gửi, theo khung giờ).

### 3.3. Web và Mobile

Mobile Phase 1b đã có đủ tab Gửi tự động → **dùng chung một giải pháp**: thêm dòng hành động 7 và ô Gửi sau của hành động 4 trên cả Web và Mobile; hóa đơn tạo ở kênh nào cũng gửi như nhau.

## 4. Giai đoạn 2 — Lịch hẹn theo thợ (yêu cầu 2)

Làm theo đúng nghiệp vụ [Đặt bàn trước – Web](https://confluence-sds.softdreams.vn:8090/pages/viewpage.action?pageId=50698265) (UC-FB-01 → UC-FB-06), chỉ đổi đối tượng giữ chỗ từ **bàn** sang **thợ** và **món đặt trước** sang **dịch vụ đặt trước**. Điều gì không nêu ở đây thì giữ như Đặt bàn F&B.

### 4.1. Danh sách use case

| Mã | Use case | Tương ứng F&B | Giữ nguyên | Khác |
|---|---|---|---|---|
| UC-LH-01 | Cấu hình Lịch hẹn | UC-FB-01 | Bật/tắt tại Thiết lập chung → Bán hàng; "Cảnh báo khách sắp đến trước" và "Thời gian giữ lịch sau giờ hẹn" (giờ/phút, số nguyên dương); tắt không mất dữ liệu cũ | Tên nhóm "Lịch hẹn"; áp dụng loại hình Nail & Spa; mặc định cảnh báo 60 phút, giữ lịch 15 phút |
| UC-LH-02 | Xem lịch và danh sách lịch hẹn | UC-FB-02 | Hai chế độ lưới / danh sách; lọc trạng thái, tìm theo tên khách, SĐT, mã lịch hẹn; đường giờ hiện tại; phiếu Đã hủy chỉ hiện khi lọc | Lưới: trục dọc là **danh sách thợ** (thay bàn theo khu vực); khu vực riêng "Lịch chờ xếp thợ"; lọc theo thợ |
| UC-LH-03 | Tạo và cập nhật lịch hẹn | UC-FB-03 | Tạo từ nút "Đặt lịch" hoặc bấm ô trống trên lưới (tự điền giờ + thợ); bắt buộc tên khách, SĐT, giờ đến; tiền cọc tùy chọn; Lưu / Lưu & In; xác nhận khi thoát chưa lưu | **Dịch vụ đặt trước** thay món đặt trước (chọn dịch vụ hoặc gói liệu trình khách còn lượt); **thời lượng tự tính** = tổng thời lượng các dịch vụ, cho sửa tay; mỗi dịch vụ chọn được thợ riêng; bỏ "số lượng khách" |
| UC-LH-04 | Xếp thợ / đổi thợ | UC-FB-04 | Chỉ xếp cho lịch Chờ xếp thợ; xếp xong chuyển Đã đặt; xếp chỉ giữ chỗ, chưa phát sinh đơn | Danh sách chọn là **nhân viên đang làm việc của chi nhánh** (thay bàn đang hoạt động) |
| UC-LH-05 | Khách đến (nhận lịch) | UC-FB-05 | Chỉ nhận lịch Đã đặt đã có thợ; lịch đang Sắp đến / Quá giờ vẫn nhận được; nhận xong chuyển Đã đến và tạo đơn | Đơn mang sẵn **dịch vụ + thợ thực hiện từng dòng** (hoa hồng tính đúng thợ, theo SRS Tính hoa hồng FR-04); dịch vụ thuộc gói liệu trình thì chọn sẵn gói để trừ lượt; tiền cọc trừ vào đơn |
| UC-LH-06 | Hủy lịch / khách không đến | UC-FB-06 | Hủy lịch Chờ xếp thợ, Đã đặt (kể cả đang Sắp đến / Quá giờ); Đã hủy là trạng thái kết thúc, cho khôi phục; không xóa dữ liệu; Quá giờ thì chọn "Khách đến" hoặc "Hủy" | Không khác |

### 4.2. Trạng thái

Như F&B: **Chờ xếp thợ** · **Đã đặt** · **Đã đến** · **Đã hủy** · **Hoàn tất**. Nhãn tính theo giờ, không phải trạng thái lưu: **Sắp đến** (trước giờ hẹn theo cấu hình cảnh báo), **Quá giờ** (sau giờ hẹn + thời gian giữ lịch).

### 4.3. Quy tắc khác F&B

| Mã | Quy tắc |
|---|---|
| BR-LH-01 | **Trùng lịch theo thợ:** thợ đã có lịch khác giao nhau trong khoảng [giờ đến, giờ đến + thời lượng], trừ lịch Đã hủy → cảnh báo tên khách, giờ của lịch trùng, **vẫn cho lưu** (giữ như BR-FB-04-03, tiệm nhỏ thường làm chồng) |
| BR-LH-02 | **Thời lượng dịch vụ:** lấy từ thời lượng khai báo của dịch vụ; dịch vụ chưa khai báo thì mặc định 60 phút. Cần bổ sung trường "Thời lượng" cho sản phẩm loại dịch vụ nếu sản phẩm chưa có |
| BR-LH-03 | **Một lịch nhiều thợ:** lịch có nhiều dịch vụ, mỗi dịch vụ một thợ → lịch hiện trên dòng của từng thợ tương ứng (như phiếu nhiều bàn BR-FB-04-02) |
| BR-LH-04 | **Gói liệu trình:** chọn gói khi đặt lịch chỉ ghi nhận, **chưa trừ lượt**; lượt chỉ trừ khi đơn được thanh toán |
| BR-LH-05 | **Khách đến không có lịch:** bán hàng bình thường như hiện tại, không bắt buộc tạo lịch hẹn |

### 4.4. Nền tảng

Web làm trước theo tài liệu Đặt bàn – Web. Mobile làm sau theo cùng nghiệp vụ, chỉ đổi giao diện; cần kiểm tra Đặt bàn F&B đã có bản Mobile chưa.

Cần kiểm tra trước khi ước lượng: Đặt bàn F&B đã lên sản phẩm chưa (tài liệu ngày 02/07/2026 ghi "Chưa triển khai"). Đã chạy → GĐ2 chủ yếu mở cho Nail & Spa và đổi bàn sang thợ; chưa chạy → làm chung một lần cho cả F&B và Nail & Spa.

## 5. Giai đoạn 3 — Tin theo lịch hẹn (yêu cầu 3)

### 5.1. Mở hành động 5 cho Nail & Spa

Hành động 5 đã có sẵn (a) xác nhận khi tạo lịch hẹn và (b) nhắc trước giờ hẹn. Bổ sung:

| Điểm bổ sung | Mô tả |
|---|---|
| Loại hình | Thêm Nail & Spa (hiện ghi F&B, khách sạn) |
| Tham số | Thêm `{dich_vu}`, `{nhan_vien_thuc_hien}` (dùng chung với hành động 7); Nail & Spa không dùng `{so_luong_khach}` |
| Thời điểm nhắc | Lấy theo "thời gian cảnh báo sắp đến" của cấu hình lịch hẹn (VD 60 phút) |
| Khung giờ | Tin nhắc gửi đúng thời điểm nhắc, không chờ khung giờ (trong 6h–22h) |
| Đổi giờ / đổi thợ | Gửi lại tin xác nhận; nhắc tính theo giờ mới |
| Không gửi nhắc | Lịch Đã hủy, Đã đến; lịch tạo sát giờ hơn thời gian nhắc |

### 5.2. Hành động 8 – Nhắc khi quá giờ hẹn (mục đích Giao dịch; Nail & Spa)

| Hạng mục | Mô tả |
|---|---|
| Sự kiện kích hoạt | Hết thời gian giữ lịch mà lịch chưa ở trạng thái Đã đến |
| Nội dung | Hỏi khách còn đến không, kèm số điện thoại cửa hàng |
| Tham số | `{ten_khach_hang}`, `{ten_cua_hang}`, `{ma_dat_cho}`, `{gio_hen}`, `{dich_vu}` |
| Không gửi khi | Lịch Đã đến, Đã hủy trước thời điểm gửi |

Giữ/hủy lịch bằng nút trong tin để GĐ5 (cần nhận phản hồi khách từ Zalo về POS, chưa có).

## 6. Giai đoạn 4 — Chăm sóc chủ động (EPB-29894)

Hành động quét hằng ngày, gửi trong khung giờ — cùng cách hành động 6:

| Hành động | Sự kiện | Tham số mới |
|---|---|---|
| Nhắc khách lâu chưa quay lại | Gói còn lượt + quá N ngày chưa dùng (cấu hình) | `{ten_goi}`, `{luot_con_lai}`, `{han_su_dung}` |
| Nhắc gói/thẻ sắp hết lượt, sắp hết hạn | Còn ≤ N lượt hoặc còn ≤ N ngày đến hạn | `{ten_goi}`, `{luot_con_lai}`, `{han_su_dung}` |
| Nhắc điểm sắp hết hạn | Điểm sắp hết hạn | `{tong_diem}`, `{ngay_het_han_diem}` |

Nhắc sinh nhật: dùng ngay hành động 6. EPB-29894 cần bổ sung dòng "gói/thẻ sắp hết lượt, sắp hết hạn" (UC-06).

## 7. Việc cần làm ngay

- Cập nhật mô tả EPB-29889: phạm vi = hành động 7 + ô Gửi sau của hành động 4, Web và Mobile; bỏ phụ thuộc EPB-29805 → PO.
- Tạo mã BA cho GĐ2 (Lịch hẹn theo thợ) và GĐ3 (Hành động 5 cho Nail & Spa + hành động 8), sprint Tháng 01/27 _ BA, link Relates với EPB-29889 → PO.
- Bổ sung UC-06 vào EPB-29894 → PO.
- Kiểm tra trên sản phẩm: thẻ nạp tiền có số dư chưa (UC-16); Đặt bàn F&B đã chạy chưa → BA (Vũ Khánh Huyền).
