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
- Không dùng thẳng Đặt bàn theo bàn / phòng / giường: tiệm nail, salon bị giới hạn bởi **thợ**, không phải số ghế. Giữ chỗ theo phòng / giường (spa lớn) để đợt sau.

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

### 2.1 Bật tính năng, thợ trên lịch

Không có màn cấu hình riêng (theo `flow.md`, BR-LH-01, BR-LH-13):

| Thành phần | Mô tả |
|---|---|
| Bật / tắt | Luôn có sẵn cho loại hình Nail & Spa, không có công tắc |
| ⚙ Thiết lập (trên màn Lịch hẹn) | Cảnh báo khách sắp đến trước (mặc định 60 phút) · Giữ lịch sau giờ hẹn (mặc định 15 phút) · Thợ hiện trên lịch (mặc định tất cả nhân viên đang hoạt động; nhân viên mới tự được tích). Lưu chung theo chi nhánh, một người chỉnh là áp dụng cho cả tiệm. Có lối tắt **+ Thêm nhân viên** → màn Nhân viên, pop-up Thêm mở sẵn |

### 2.2 Màn Lịch hẹn

- **Dạng lưới:** trục ngang là giờ, trục dọc là **thợ**. Lịch đã có thợ nằm đúng dòng thợ, đúng khung giờ; lịch chưa có thợ nằm ở khu **"nhóm Chưa có thợ"**.
- **Dạng danh sách:** toàn bộ lịch. Lọc nhanh 5 nút: Tất cả · Chưa có thợ · Quá giờ · Chưa nhắc · Đã hủy; lọc thợ; tìm theo tên khách, SĐT, mã lịch. Màn luôn có chú thích màu; ngày trống hiện hướng dẫn 3 bước.
- Mặc định xem hôm nay, có đường giờ hiện tại; lịch Đã hủy chỉ hiện khi lọc.

### 2.3 Tạo / sửa lịch hẹn

Tạo từ nút **"Đặt lịch"** hoặc bấm ô trống trên lưới (tự điền giờ và thợ theo ô đã bấm).

| Thông tin | Bắt buộc | Ghi chú |
|---|---|---|
| Khách hàng (tên, SĐT) | Có | Tìm khách có sẵn hoặc nhập mới; SĐT trùng khách có sẵn thì tự gắn khách |
| Ngày, giờ hẹn | Có | |
| Dịch vụ đặt trước | Không | Chọn nhiều dịch vụ; khách có gói liệu trình còn lượt thì chọn được dịch vụ trong gói |
| Thợ | Không | Chọn theo từng dịch vụ, chỉ chọn thợ chính. Bỏ trống → Chưa có thợ |
| Giờ từng dịch vụ | Tự xếp | Nối tiếp theo thứ tự dòng, hiện dạng chữ "14:00–14:45"; bấm vào mới chỉnh (hai thợ làm cùng lúc) |
| Thời lượng | Tự tính | Theo thời lượng khai báo của dịch vụ, chưa khai báo tính 60 phút |
| Tiền cọc, hình thức cọc | Không | Như Đặt bàn F&B: **chỉ ghi nhận thông tin** để đối chiếu, không lập phiếu thu. Câu giải thích ngay ô: "Chỉ để đối chiếu, không tính vào tiền thu." |
| Kênh đặt lịch | Không | Trong mục "Thêm thông tin" thu gọn (cùng cọc, ghi chú); mặc định Gọi điện |
| Ghi chú | Không | |

Nút **Lưu** / **Lưu & In**.

### 2.4 Xếp thợ, khách đến, hủy

| Thao tác | Áp dụng cho | Kết quả |
|---|---|---|
| Xếp thợ | Chưa có thợ | Xem nhanh hiện danh sách thợ, thợ trống lên đầu → chạm một thợ là xong. Lịch nhiều dịch vụ mở form. Đổi thợ lịch Đã hẹn qua Sửa |
| Nhắc khách | Chưa có thợ, Đã hẹn | Nút Gọi / Zalo trên xem nhanh → quay lại hỏi "Đánh dấu đã nhắc khách?" → lịch hiện "Đã nhắc {giờ}" |
| **Khách đến** | Chưa có thợ, Đã hẹn (kể cả đang Sắp đến / Quá giờ) | Lịch → Đang làm; mở màn Bán hàng với đơn **có sẵn khách, dịch vụ, thợ thực hiện từng dòng** (dịch vụ chưa có thợ thì chọn thợ trên đơn), gói liệu trình đã chọn sẵn để trừ lượt. Tiền cọc hiện dạng thông tin "Khách đã cọc …" để thu ngân đối chiếu, **không tự trừ** vào tổng đơn |
| Sửa kết quả | Đã hủy (cả lịch ngày cũ, lịch tự ghi) | Chọn lại lý do, hoặc **Khách đã đến** (lịch ngày cũ: chuyển Xong · ghi bổ sung, liên kết đơn có sẵn của khách hôm đó, không tạo đơn, không đụng tiền). Không sửa giờ, thợ, dịch vụ. Ghi người sửa |
| Tự ghi không đến | Lịch ngày cũ còn Đã hẹn / Chưa có thợ lúc 0h hôm sau | Tự chuyển Đã hủy, lý do Khách không đến, nhãn "Không đến · Tự động"; thông báo đầu màn lần mở đầu tiên kèm nút Xem |
| Hủy lịch | Chưa có thợ, Đã hẹn | Chọn lý do: Khách không đến (mặc định khi Quá giờ) · Khách báo hủy · Khác → Đã hủy; khôi phục được khi khách đến lại (lịch từ hôm nay) |
| Đánh dấu Đã nhắc khách | Chưa có thợ, Đã hẹn | Lễ tân gọi / nhắn nhắc xong thì tích; lịch hiện dấu đã nhắc. Khi có tin Zalo nhắc lịch (T2) gửi được thì tự đánh dấu |

### 2.5 Quy tắc chính

- **Trùng lịch thợ:** khoảng giờ của dịch vụ thợ đó làm chồng lên khoảng giờ dịch vụ khác của cùng thợ (trừ lịch Đã hủy) → cảnh báo tên khách và giờ của lịch trùng, **vẫn cho lưu** (như F&B; tiệm nhỏ thường làm chồng). Chỉ kiểm trong chi nhánh hiện tại. Đây là cảnh báo duy nhất khi đặt lịch (không cảnh báo khách trùng lịch, gói đặt quá lượt).
- **Một lịch nhiều thợ:** mỗi dịch vụ một thợ; mặc định làm nối tiếp → mỗi thợ hiện trên dòng của mình đúng khoảng giờ dịch vụ của thợ đó.
- **Gói liệu trình:** chọn khi đặt lịch chỉ để ghi nhớ, **chưa trừ lượt**; lượt chỉ trừ khi thanh toán đơn. Lúc Khách đến mà gói đã hết lượt / hết hạn → dòng đó vào đơn dạng dịch vụ lẻ, giá bán thường, báo "Gói {tên gói} đã hết lượt."
- **Tiền cọc:** chỉ là thông tin trên lịch và trên đơn; không lập phiếu thu, không trừ tự động; hoàn / giữ cọc xử lý ngoài hệ thống (như F&B).
- **Hoa hồng:** tính theo thợ trên đơn lúc thanh toán (như hiện tại); đổi thợ trên đơn thì hoa hồng theo thợ mới. Lịch chỉ giữ thợ chính; thợ phụ (UC-11) chọn trên đơn.
- Lịch hẹn chỉ giữ chỗ, **chưa phát sinh đơn, chưa ghi doanh thu**; đơn chỉ phát sinh khi bấm Khách đến.
- Đơn tạo từ Khách đến: **gộp** với đơn khác được (lịch đi theo đơn sau gộp), **không tách** được.
- Lịch và danh sách thợ theo **chi nhánh** đang đăng nhập.
- Khách đến không có lịch: bán hàng bình thường, không bắt buộc tạo lịch.
- Thợ bị bỏ khỏi "Thợ hiện trên lịch" hoặc ngừng làm việc: lịch **chưa diễn ra** của thợ chuyển về Chưa có thợ.

- **Tên trạng thái** theo cách tiệm vẫn nói: Chưa có thợ · Đã hẹn · Đang làm · Xong · Đã hủy (tham khảo `doi-thu.md`: đối thủ dùng Checkin/Checkout khó hiểu).

## 3. Phạm vi và ảnh hưởng

| Chức năng | Ảnh hưởng |
|---|---|
| Danh mục sản phẩm (dịch vụ) | Thêm trường **Thời lượng (phút)**, không bắt buộc, chỉ dùng để xếp lịch, **không đổi cách tính giá** (khác thời gian tính tiền của loại Dịch vụ). Nhập / xuất Excel sản phẩm không thêm cột đợt này. Chặn xóa dịch vụ còn lịch chưa diễn ra, báo rõ từng lịch kèm link mở lịch đó |
| Khách hàng | Tạo khách mới từ lịch hẹn theo SĐT; SĐT trùng thì gắn khách có sẵn. Chặn xóa khách còn lịch chưa diễn ra, báo rõ từng lịch kèm link mở lịch đó |
| Nhân viên | Ngừng làm việc / bỏ khỏi lịch → lịch chưa diễn ra của thợ về Chưa có thợ |
| Phân quyền | Không đổi: **không phân quyền riêng**, mọi người dùng chi nhánh đều dùng được Lịch hẹn |
| Thiết lập in | Thêm mẫu in **Phiếu lịch hẹn** (khách, giờ, dịch vụ – thợ, cọc, ghi chú) |
| Bán hàng | Thêm nút Lịch hẹn; đơn tạo từ Khách đến mang sẵn khách, dịch vụ, thợ, gói; cọc chỉ hiện thông tin |
| Liệu trình | Chọn gói khi đặt lịch; trừ lượt vẫn theo thanh toán như hiện tại |
| Tính hoa hồng | Không đổi cách tính; thợ lấy từ đơn |
| Tiền, sổ quỹ, kết ca, công nợ | Không đổi: cọc chỉ là thông tin, không lập phiếu thu |
| Hóa đơn, thuế, báo cáo doanh thu, EasyBooks | Không đổi: lịch không sinh chứng từ; doanh thu ghi trên đơn như hiện tại |
| Zalo OA – Gửi tin tự động | Hành động 5 "Xác nhận đặt bàn / đặt chỗ" mở cho Nail & Spa: gửi xác nhận khi tạo lịch, nhắc trước giờ hẹn; thêm tham số dịch vụ, thợ (làm ở T2) |
| Đặt bàn F&B | Không đổi |
| Mobile | Ngoài phạm vi đợt này; làm T2 theo cùng nghiệp vụ |
| Ngoài phạm vi | Thu cọc bằng phiếu thu; giữ chỗ theo phòng / giường; cảnh báo trùng lịch thợ giữa các chi nhánh |

## 4. Câu hỏi mở

- [x] Đặt bàn F&B đã lên sản phẩm → Lịch hẹn dựng trên nghiệp vụ Đặt bàn đang chạy, chỉ làm phần khác biệt. (PO xác nhận 02/01/2027)
- [x] Dịch vụ **chưa có** trường thời lượng → thêm mới trường Thời lượng (phút) như mục 3. (PO xác nhận 02/01/2027)
- [x] Đơn mở từ Khách đến bị hủy trước khi thanh toán → lịch trở về Đã hẹn / Chưa có thợ, Khách đến lại được. (PO chốt 02/01/2027; khác Đặt bàn F&B)
