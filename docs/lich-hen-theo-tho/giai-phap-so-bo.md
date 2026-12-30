# Giải pháp sơ bộ – Đặt lịch hẹn theo thợ (Spa · Nail · Salon)

| | |
|---|---|
| Loại hình | Nail & Spa (spa, nail, salon, phòng khám, fitness) |
| Nền tảng | Web (Mobile làm sau, cùng nghiệp vụ) |
| Tài liệu gốc | [Đặt bàn trước – Web](https://confluence-sds.softdreams.vn:8090/spaces/EP/pages/50698265) |
| Lộ trình | `docs/nail-spa/lo-trinh-nail-spa.md` — T1/2027 |
| Ngày | 30/12/2026 |

## 1. Vấn đề

- Tiệm spa, nail, salon nhận lịch qua điện thoại, Zalo rồi ghi sổ hoặc nhớ trong đầu → hay quên lịch, xếp trùng thợ, khách đến phải chờ.
- Khách đặt rồi không đến, thợ ngồi chờ, mất khung giờ có thể nhận khách khác.
- EasyPOS chỉ có Đặt bàn cho F&B, chưa có lịch hẹn theo thợ; tin Zalo xác nhận / nhắc lịch (Zalo OA Phase 1b, hành động 5) chưa có sự kiện để gửi cho Nail & Spa.

## 2. Giải pháp

Dùng lại toàn bộ nghiệp vụ **Đặt bàn trước F&B**, đổi đối tượng giữ chỗ:

| Đặt bàn F&B | Lịch hẹn Nail & Spa |
|---|---|
| Bàn / khu vực | **Thợ** |
| Món đặt trước | **Dịch vụ đặt trước** (dịch vụ lẻ hoặc gói liệu trình khách đang có) |
| Số lượng khách | Bỏ |
| Thời lượng nhập tay | **Tự tính** từ tổng thời lượng dịch vụ, cho sửa tay |
| Nhận bàn | **Khách đến** |

Điều gì không nêu dưới đây thì làm đúng như Đặt bàn F&B (trạng thái, lưới / danh sách, tìm kiếm, cọc, in phiếu, hủy, khôi phục).

### 2.1 Cấu hình

Thiết lập chung › Bán hàng › nhóm **Lịch hẹn** (chỉ hiện với loại hình Nail & Spa):

| Thành phần | Mô tả |
|---|---|
| Công tắc Lịch hẹn | Bật mới hiện nút "Lịch hẹn" ở màn Bán hàng. Tắt không mất lịch đã tạo |
| Cảnh báo khách sắp đến trước | Mặc định 60 phút |
| Thời gian giữ lịch sau giờ hẹn | Mặc định 15 phút. Quá thời gian này lịch hiện nhãn Quá giờ |
| Thợ hiện trên lịch | Chọn nhiều trong danh sách nhân viên của chi nhánh. Mặc định tất cả; quản lý bỏ thu ngân, tạp vụ ra khỏi lịch |

### 2.2 Màn Lịch hẹn

- **Dạng lưới:** trục ngang là giờ, trục dọc là **thợ**. Lịch đã có thợ nằm đúng dòng thợ, đúng khung giờ; lịch chưa có thợ nằm ở khu **"Lịch chờ xếp thợ"**.
- **Dạng danh sách:** toàn bộ lịch, lọc theo trạng thái, theo thợ; tìm theo tên khách, SĐT, mã lịch hẹn.
- Mặc định xem hôm nay, có đường giờ hiện tại; lịch Đã hủy chỉ hiện khi lọc.

### 2.3 Tạo / sửa lịch hẹn

Tạo từ nút **"Đặt lịch"** hoặc bấm ô trống trên lưới (tự điền giờ và thợ theo ô đã bấm).

| Thông tin | Bắt buộc | Ghi chú |
|---|---|---|
| Khách hàng (tên, SĐT) | Có | Tìm khách có sẵn hoặc nhập mới; SĐT trùng khách có sẵn thì tự gắn khách |
| Ngày, giờ hẹn | Có | |
| Dịch vụ đặt trước | Không | Chọn nhiều dịch vụ; khách có gói liệu trình còn lượt thì chọn được dịch vụ trong gói |
| Thợ | Không | Chọn theo từng dịch vụ. Bỏ trống → Chờ xếp thợ |
| Thời lượng | Có | Tự cộng thời lượng các dịch vụ; chưa chọn dịch vụ thì mặc định 60 phút; sửa tay được |
| Tiền cọc, hình thức cọc | Không | Như Đặt bàn F&B |
| Ghi chú | Không | |

Nút **Lưu** / **Lưu & In**.

### 2.4 Xếp thợ, khách đến, hủy

| Thao tác | Áp dụng cho | Kết quả |
|---|---|---|
| Xếp / đổi thợ | Chờ xếp thợ, Đã đặt | Có thợ → Đã đặt, lịch lên dòng của thợ |
| **Khách đến** | Đã đặt (kể cả đang Sắp đến / Quá giờ) | Lịch → Đã đến; mở màn Bán hàng với đơn **có sẵn khách, dịch vụ, thợ thực hiện từng dòng**, gói liệu trình đã chọn sẵn để trừ lượt, tiền cọc hiện để trừ khi thanh toán |
| Hủy lịch | Chờ xếp thợ, Đã đặt | Đã hủy; khôi phục được khi khách đến lại |

### 2.5 Quy tắc chính

- **Trùng lịch thợ:** thợ đã có lịch khác chồng giờ (trừ lịch Đã hủy) → cảnh báo tên khách và giờ của lịch trùng, **vẫn cho lưu** (như F&B; tiệm nhỏ thường làm chồng).
- **Một lịch nhiều thợ:** mỗi dịch vụ một thợ → lịch hiện trên dòng của từng thợ.
- **Gói liệu trình:** chọn khi đặt lịch chỉ để ghi nhớ, **chưa trừ lượt**; lượt chỉ trừ khi thanh toán đơn.
- **Hoa hồng:** tính theo thợ trên đơn lúc thanh toán (như hiện tại); đổi thợ trên đơn thì hoa hồng theo thợ mới.
- Lịch hẹn chỉ giữ chỗ, **chưa phát sinh đơn, chưa ghi doanh thu**; đơn chỉ phát sinh khi bấm Khách đến.
- Khách đến không có lịch: bán hàng bình thường, không bắt buộc tạo lịch.
- Thợ bị bỏ khỏi "Thợ hiện trên lịch" hoặc nghỉ việc: lịch cũ của thợ chuyển về Chờ xếp thợ.

## 3. Phạm vi và ảnh hưởng

| Chức năng | Ảnh hưởng |
|---|---|
| Thiết lập chung › Bán hàng | Thêm nhóm Lịch hẹn cho loại hình Nail & Spa |
| Danh mục sản phẩm (dịch vụ) | Thêm trường **Thời lượng (phút)**, không bắt buộc |
| Bán hàng | Thêm nút Lịch hẹn; đơn tạo từ Khách đến mang sẵn dịch vụ, thợ, gói, cọc |
| Liệu trình | Chọn gói khi đặt lịch; trừ lượt vẫn theo thanh toán như hiện tại |
| Tính hoa hồng | Không đổi cách tính; thợ lấy từ đơn |
| Zalo OA – Gửi tin tự động | Hành động 5 "Xác nhận đặt bàn / đặt chỗ" mở cho Nail & Spa: gửi xác nhận khi tạo lịch, nhắc trước giờ hẹn; thêm tham số dịch vụ, thợ (làm ở T2) |
| Đặt bàn F&B | Không đổi |
| Mobile | Ngoài phạm vi đợt này; làm T2 theo cùng nghiệp vụ |

## 4. Câu hỏi mở

- [ ] Đặt bàn F&B đã lên sản phẩm chưa? Tài liệu ngày 02/07/2026 ghi "Chưa triển khai". Chưa có → làm chung một lần cho cả F&B và Nail & Spa, công lớn hơn. (BA kiểm tra trên sản phẩm)
- [ ] Dịch vụ đã có trường thời lượng chưa? (BA kiểm tra)
