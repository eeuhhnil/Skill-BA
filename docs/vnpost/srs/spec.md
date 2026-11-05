# SRS — Tích hợp VNPost (Bưu điện Việt Nam): Kết nối tài khoản, Tạo đơn vận chuyển, In vận đơn, Xem chi tiết vận đơn

> Phạm vi tài liệu này: **FR-01 đến FR-09 (đầy đủ)** — theo đánh số tại `docs/vnpost/flow-mau/flow.md` (viết dựa trên tài liệu API MyVNPost, cổng UAT my-uat.vnpost.vn, đã xác nhận bổ sung trực tiếp với VNPost — anh Đức Nam — ngày 2026-10-26, 2026-10-27).

## 1. Mục đích

Cho phép chủ shop kết nối trực tiếp tài khoản VNPost ngay trong EasyPOS (không cần thao tác ngoài hệ thống), và cho phép nhân viên bán hàng tạo đơn giao hàng qua VNPost ngay tại màn Bán hàng — so sánh phí với Goship/SPX/GHN/Ahamove đang có, theo dõi trạng thái vận chuyển tập trung trong EasyPOS thay vì phải tra cứu chéo trên web MyVNPost.

## 2. Câu chuyện nghiệp vụ

*(Bỏ qua Mục 2.1 "Đặc điểm khách hàng" — đây là cải tiến chung cho mọi khách hàng dùng EasyPOS, không xuất phát từ yêu cầu của 1 khách hàng cụ thể.)*

### 2.2 Bối cảnh — khách hàng đang làm gì, vướng ở đâu

EasyPOS hiện đã tích hợp trực tiếp 4 đơn vị vận chuyển tại màn Bán hàng/Đơn hàng: **Goship** (đa hãng), **SPX Express**, **GHN** và **Ahamove** — seller chọn đơn vị, hệ thống so sánh phí, tạo vận đơn, theo dõi trạng thái ngay trong EasyPOS (nguồn: `docs/_shared/easypos-base-knowledge.md` Mục 2.15/2.17; GHN tại `docs/ghn-express/srs/spec.md`; Ahamove tại `docs/ahamove/srs/spec.md`).

Với **VNPost**, EasyPOS hiện **chưa có kênh tích hợp trực tiếp** nào. Seller muốn gửi hàng qua VNPost phải thao tác hoàn toàn bên ngoài EasyPOS: tự tạo đơn trên web MyVNPost, tự nhập lại địa chỉ/kiện hàng đã có sẵn trong đơn bán, và không có cách nào theo dõi trạng thái giao hàng VNPost ngay trong EasyPOS.

### 2.3 Phần mềm đã/chưa đáp ứng

- **Đã đáp ứng:** Tạo đơn, so sánh phí, theo dõi trạng thái cho Goship, SPX Express, GHN và Ahamove ngay trong màn Bán hàng/Đơn hàng.
- **Chưa đáp ứng:** Không có cách kết nối tài khoản VNPost, tạo đơn VNPost, hay xem trạng thái vận chuyển VNPost trong EasyPOS.
- **Cấu trúc nghiệp vụ liên quan:** Cơ chế xác thực của VNPost khác cả 4 đối tác đã có — VNPost **không dùng OTP** (như GHN) và **không dùng mã kích hoạt SMS** (như Ahamove), mà cấp sẵn **Username + Password + Mã khách hàng CMS** cho shop; EasyPOS chỉ gọi API xác thực để lấy token, không có bước xác thực tức thời nào ở giữa — về bản chất giống mô hình User ID/Secret Key nhập tay của SPX hơn là giống GHN/Ahamove. **Lưu ý:** tài liệu VNPost tự mâu thuẫn về điều kiện cấp bộ thông tin này — có chỗ ghi "khi shop ký hợp đồng", có chỗ ghi "không bắt buộc ký hợp đồng" — chưa xác nhận được bên nào đúng (xem Open Questions). VNPost cũng có mô hình "Đối tác" (dùng chung 1 token cho nhiều khách hàng, cần từng khách hàng tự ủy quyền) nhưng **quyết định v1 dùng mô hình Khách hàng** (mỗi shop tự nhập thông tin riêng) — đơn giản hơn, không cần EasyPOS ký thỏa thuận đối tác riêng với VNPost.

### 2.4 Khó khăn đang gặp phải

Coi như chưa có khách hàng EasyPOS nào dùng VNPost trước đó — không có số liệu đo lường được (thời gian tốn thêm mỗi đơn, tần suất sai lệch dữ liệu) để trích dẫn. Lý do triển khai là **mở rộng danh mục đơn vị vận chuyển tích hợp sẵn** (đã có Goship/SPX/GHN/Ahamove, nay thêm VNPost) để đáp ứng nhu cầu shop muốn dùng VNPost mà không phải thao tác tay trên 2 hệ thống, không cần chờ số liệu định lượng mới triển khai.

### 2.5 Mong muốn

- Chủ shop muốn kết nối trực tiếp tài khoản VNPost ngay trong EasyPOS để không phải thao tác thủ công bên ngoài.
- Nhân viên bán hàng muốn tạo đơn giao VNPost ngay tại màn bán hàng, so sánh phí với Goship/SPX/GHN/Ahamove, để chọn phương án tối ưu cho khách.
- Nhân viên bán hàng và chủ shop muốn theo dõi trạng thái vận chuyển VNPost tập trung trong EasyPOS, không phải tra cứu chéo trên web MyVNPost.

*(Mục 3.A User Story — bỏ qua: mong muốn từng actor đã rõ ở Mục 2.5, luồng ở Mục 3 đã ghi rõ tác nhân từng bước.)*

*(Mục 3.B Giải pháp sơ bộ:)* Giải pháp gồm 5 phần liên kết theo trình tự sử dụng: (1) chủ shop kết nối tài khoản VNPost một lần (Username/Password/Mã KH CMS, không OTP/SMS), kèm hướng dẫn tự khai báo Webhook trên tài khoản VNPost của mình; (2) nhân viên bán hàng dùng kết nối đó để tạo đơn vận chuyển VNPost ngay trong luồng bán hàng, có so sánh phí với Goship/SPX/GHN/Ahamove; (3) theo dõi trạng thái vận đơn VNPost đã tạo qua popup "Chi tiết vận đơn" dùng chung cơ chế với các đơn vị vận chuyển khác; (4) hủy hoặc hiệu chỉnh đơn đã tạo khi cần, theo cơ chế đọc kết quả `Type` ngay (chỉ bất đồng bộ khi VNPost trả "Chờ xử lý"); (5) đối soát COD định kỳ dựa trên field `paymentStatus`, tự động tính Khớp/Lệch giống GHN.

## 3. Giải pháp & ảnh hưởng

> **Phạm vi áp dụng:** Áp dụng mọi loại hình kinh doanh, trừ **Xăng dầu** và **Taxi** — giống quy tắc đang áp dụng cho SPX Express/GHN/Ahamove.

Figma: https://www.figma.com/design/7yOQ1RJx3slIOkZeT2j7sY/EasyPos---KhanhBui---Design?node-id=11137-173747&p=f&t=HOp0kSc2dYhJbjNL-0

### 3.C.1 — FR-01: Kết nối tài khoản VNPost

**Màn hình:** Thẻ "VNPost" tại màn Cấu hình vận chuyển (Cài đặt) hiện khối giới thiệu kèm dòng "Chưa có tài khoản VNPost?" + link "Đăng ký tại đây" (trỏ `https://my.vnpost.vn/auth/register/`, mở tab mới), nút "Kết nối" mở modal "Kết nối tài khoản VNPost".

| # | Tên trường | Định dạng | Bắt buộc? | Validate | Ghi chú |
|---|---|---|---|---|---|
| 1 | Link "Đăng ký tại đây" | Text link | | | `https://my.vnpost.vn/auth/register/` — EasyPOS không tự tạo tài khoản hộ shop, chỉ dẫn ra trang đăng ký chính thức của VNPost |
| 2 | Tên đăng nhập | Freetext | Có | Trống → "Vui lòng nhập Tên đăng nhập.", khóa nút | |
| 3 | Mật khẩu | Freetext (ẩn ký tự) | Có | Trống → "Vui lòng nhập Mật khẩu.", khóa nút | |
| 4 | Mã khách hàng CMS | Freetext | Có | Trống → "Vui lòng nhập Mã khách hàng CMS.", khóa nút | Do VNPost cấp cho shop (điều kiện có cần ký hợp đồng hay không đang mâu thuẫn giữa 2 trang tài liệu VNPost — xem Open Questions) |
| 5 | Mã hợp đồng | Freetext | Không | | Dùng xác định bảng cước riêng đã thỏa thuận (nếu có); lưu cùng kết nối, tự động gắn vào mọi đơn tạo sau này |

**Luồng xử lý:**

| Hạng mục | Nội dung |
|---|---|
| Mục tiêu | Cho phép chủ shop tự kết nối tài khoản VNPost ngay trong EasyPOS, không cần thao tác ngoài hệ thống (giải quyết khó khăn ở Mục 2.4) |
| Tác nhân | Người có quyền cấu hình vận chuyển (thường là chủ shop) |
| Điều kiện tiên quyết | Đã đăng nhập; có quyền cấu hình vận chuyển; VNPost đang ở trạng thái "Chưa kết nối"; shop đã được VNPost cấp Username/Password/Mã KH CMS (qua hợp đồng hay tự đăng ký — chưa xác nhận, xem Open Questions) |

| Bước | Điều kiện để thực hiện | Người dùng làm gì | Hệ thống phản hồi gì |
|---|---|---|---|
| 1 | Không có | Vào Cấu hình vận chuyển, bấm "Kết nối" ở thẻ VNPost | Mở modal "Kết nối tài khoản VNPost", hiện link đăng ký + 3 ô nhập (Tên đăng nhập, Mật khẩu, Mã KH CMS) + ô Mã hợp đồng (tùy chọn) |
| 2 | Modal đang mở | Nhập đủ 3 trường bắt buộc (và Mã hợp đồng nếu có), bấm "Kết nối" | Thiếu 1 trong 3 trường bắt buộc → khóa nút, báo lỗi tại trường tương ứng. Đủ dữ liệu → gọi API xác thực (`GetAccessToken`) với 3 thông tin đã nhập. Không có bước xác thực tức thời (OTP/SMS) nào ở giữa |
| 3 | Trước khi kết nối thành công | Bấm ✕/"Hủy" | Đóng modal, không lưu kết nối |
| 4 (tự động) | Kết nối thành công | (Hệ thống tự động) | Lưu token + Username/Password/Mã KH CMS (để tự làm mới token sau — BR-vnpost-002); thẻ VNPost chuyển "Đã kết nối"; báo "Kết nối VNPost thành công!", đóng modal; toàn bộ thiết lập địa chỉ lấy hàng và cấu hình vận chuyển mặc định đang dùng chung cho Goship/SPX/GHN/Ahamove cũng tự động áp dụng cho VNPost — không cần cấu hình lại riêng |
| 5 | Vừa kết nối thành công | (Hệ thống tự động) | Hiện hướng dẫn bật Webhook: URL Webhook của EasyPOS kèm nút "Sao chép" + hướng dẫn "Vào tài khoản VNPost (my.vnpost.vn) → Cấu hình Webhook → dán URL này để nhận cập nhật trạng thái tức thời." Không bắt buộc, không chặn hoàn tất kết nối (BR-vnpost-016) |

**Lỗi/ngoại lệ (kết quả bước 2):**

| Tình huống | Thông báo hiển thị | Hành động hệ thống |
|---|---|---|
| Xác thực thất bại (`success: false`) | "Kết nối thất bại: {errorMessage}" (hiển thị nguyên văn lý do VNPost trả về) | Giữ modal và dữ liệu đã nhập |
| Lỗi xác thực API Key của EasyPOS với VNPost (`403`) | "Không thể kết nối lúc này. Vui lòng thử lại sau." | Lỗi tầng hạ tầng, không phải lỗi của shop — ghi log kèm mã lỗi |
| Lỗi tham số/lỗi hệ thống (`400`/`500`) | "Không thể kết nối lúc này. Vui lòng thử lại sau." | Giữ modal và dữ liệu đã nhập |
| Xác thực thành công (`success: true`) | "Kết nối VNPost thành công!" | Lưu token + thông tin đăng nhập, đóng modal |
| Token hết hiệu lực khi gọi API nghiệp vụ sau này | — | Tự động gọi lại xác thực lấy token mới rồi thử lại 1 lần (BR-vnpost-002); vẫn lỗi → "Kết nối VNPost đã hết hiệu lực. Vui lòng kết nối lại." |

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-vnpost-001 | Kết nối VNPost dùng mô hình Khách hàng (Customer): Username + Password + Mã KH CMS VNPost cấp sẵn (điều kiện có cần ký hợp đồng hay không đang mâu thuẫn giữa 2 trang tài liệu VNPost — xem Open Questions), xác thực qua API `GetAccessToken`. Không có OTP/SMS. |
| BR-vnpost-016 | Do dùng mô hình Khách hàng (không phải Đối tác), **mỗi shop phải tự khai báo Webhook URL riêng** tại "Cấu hình Webhook" trên tài khoản VNPost của chính shop đó — EasyPOS không đăng ký được 1 lần dùng chung cho mọi shop (khác Ahamove — mô hình cha/con đăng ký 1 lần ở tài khoản cha), cũng không có API tự động cấu hình hộ. Tất cả shop dùng chung đúng 1 giá trị URL (payload webhook có `senderCode` để phân biệt shop/đơn hàng), chỉ có thao tác "khai báo vào VNPost" là mỗi shop phải tự làm. |
| BR-vnpost-002 | Token xác thực có hiệu lực **7 ngày** (xác nhận trực tiếp từ VNPost, 2026-10-26); hết hạn phải gọi lại lấy token mới trước khi gọi tiếp các API nghiệp vụ. EasyPOS chủ động làm mới token trước khi hết hạn (vd: làm mới sau mỗi 6 ngày kể từ lần lấy gần nhất), đồng thời giữ cơ chế dự phòng: nếu một API nghiệp vụ bị từ chối do token hết hiệu lực thì tự động gọi lại lấy token mới rồi thử lại 1 lần; vẫn lỗi thì báo "Kết nối VNPost đã hết hiệu lực. Vui lòng kết nối lại." |

---

### 3.C.2 — FR-02: Tạo đơn vận chuyển VNPost từ đơn bán hàng

**Màn hình:** Tại màn **Bán hàng**, tab "Chi tiết đơn hàng" + tab "ĐVVC" (màn hiện có cho Goship/SPX/GHN/Ahamove, bổ sung VNPost vào danh sách đơn vị) — không phải màn/popup riêng.

| # | Tên trường | Định dạng | Bắt buộc? | Validate | Ghi chú |
|---|---|---|---|---|---|
| 1 | Địa chỉ người nhận (tên, SĐT, địa chỉ chi tiết) | Theo quy tắc chung màn Chi tiết đơn hàng đã có | Có | Giống quy tắc chung đang áp dụng cho Goship/SPX/GHN/Ahamove | |
| 2 | Tỉnh/TP, Phường/Xã (2 cấp) | Dropdown theo danh mục mới của VNPost | Có | Tỉnh/Phường không tra được mã VNPost tương ứng trong bảng ánh xạ nội bộ → ẩn/khóa lựa chọn VNPost, báo "VNPost chưa hỗ trợ khu vực này" (BR-vnpost-004) | Không hiển thị ô chọn Quận/Huyện — hệ thống tự truyền cố định `"VNPOST"` |
| 3 | Cân nặng | Số (gram) | Có | Tối đa **100kg** — vượt báo lỗi tại trường, chặn tạo vận đơn | |
| 4 | Kích thước (dài, rộng, cao) | Số (cm) | Không | Mỗi chiều tối đa **200cm** — vượt báo lỗi tại trường, chặn tạo vận đơn | Xác nhận trực tiếp từ VNPost cho cả 3 chiều (BR-vnpost-012) |
| 5 | Dịch vụ VNPost | Dropdown | Có | | Danh mục 8 mã dịch vụ trong nước (bảng dưới); nhân viên bán hàng tự chọn |
| 6 | Thu hộ (COD) | Radio "Thu hộ (COD)" / "Không COD" + số tiền | Không (mặc định "Không COD") | Số tiền tối đa **50.000.000đ** — vượt báo lỗi, chặn tạo vận đơn | Chỉ hiện khi dịch vụ đã chọn hỗ trợ COD (bảng Danh mục dịch vụ dưới, BR-vnpost-015); chọn COD thì mới hiện ô nhập số tiền. Chọn COD phát sinh phí riêng (không có công thức/tỷ lệ công bố — VNPost tự tính và trả qua `ServicesCharge`, xem BR-vnpost-003) |
| 7 | Bảo hiểm hàng hóa (khai giá) | Radio "Mua bảo hiểm hàng hóa" / "Không mua" + giá trị khai báo | Không (mặc định "Không mua") | Giá trị tối đa **100.000.000đ**; EasyPOS yêu cầu liên kết hóa đơn điện tử hợp lệ của đơn bán trước khi nhập — biện pháp phòng ngừa riêng của EasyPOS, chưa phải điều kiện xác nhận từ VNPost (BR-vnpost-014) — thiếu hóa đơn → khóa mục này | Chỉ hiện khi dịch vụ đã chọn hỗ trợ Khai giá (bảng Danh mục dịch vụ dưới, BR-vnpost-015); chọn mua thì mới hiện ô nhập giá trị |
| 8 | Hình thức gửi hàng | Radio "VNPost đến lấy tại shop" / "Gửi tại bưu cục VNPost" | Có | Mặc định "VNPost đến lấy tại shop" | Không yêu cầu chọn mã bưu cục cụ thể như GHN |
| 9 | Thời gian phát mong muốn | Radio "Sáng (8h-12h)" / "Chiều (13h-17h)" / "Cả ngày" | Có | Mặc định "Cả ngày" | Field riêng của VNPost — GHN/Ahamove không có khái niệm tương đương |
| 10 | Hình thức kiểm hàng | Radio "Không cho xem hàng" / "Cho xem hàng" | Có | Mặc định "Không cho xem hàng" | Chỉ 2 lựa chọn (GHN có 3) |
| 11 | Hàng dễ vỡ | Switch bật/tắt | Không | Mặc định tắt | Field riêng của VNPost |
| 12 | Ghi chú chỉ dẫn phát | Freetext | Không | | |
| 13 | Nội dung hàng hóa | Freetext | Có | | |
| 14 | Phương tiện vận chuyển | Radio "Đường bộ" / "Đường hàng không" | Có | | Mặc định "Đường bộ" (`BO`); là field bắt buộc khi tính phí (`ServicesCharge`) theo tài liệu API — nhưng công cụ ước tính cước công khai của VNPost cho khách lẻ không có mục này, nghi ngờ chỉ áp dụng cho tài khoản đã ký hợp đồng (chưa xác nhận, xem Open Questions) (BR-vnpost-006) |

> **Không có ô "Mã giảm giá"** — khác GHN (field `coupon` nhận input thật khi tạo đơn). VNPost có field `voucher`/`voacher` ("Mã khuyến mãi") nhưng field này chỉ xuất hiện ở **response** của `CreateOrder` (luôn trả `null` trong mẫu), không có trong request. **Đã xác nhận trực tiếp với VNPost (2026-10-27): không có cách áp mã giảm giá/khuyến mãi cho đơn** — không qua API theo từng đơn, cũng không tự động theo hợp đồng. Đây là giới hạn thật của VNPost, không phải thiếu sót khi viết tài liệu.
>
> **Không có ô "Người trả cước"** — khác GHN (`payment_type_id`: 1 = Shop trả, 2 = Khách trả). Đã rà soát toàn bộ field trong request lẫn response của `CreateOrder`, xác nhận VNPost không có field tương đương. Chưa xác nhận với VNPost cước vận chuyển có luôn tính vào tài khoản/hợp đồng của shop tạo đơn hay không (xem Open Questions).

**Danh mục dịch vụ VNPost (phạm vi Trong nước), kèm điều kiện hỗ trợ COD/Khai giá theo danh mục dịch vụ GTGT của VNPost:**

| Mã SPDV | Tên SPDV | Nhóm SPDV | Hỗ trợ COD (`GTG021`) | Hỗ trợ Khai giá (`GTG008`) |
|---|---|---|---|---|
| CTN001 | Tiết kiệm | Thương mại điện tử | Có | Có |
| CTN007 | Tiết kiệm | Thương mại điện tử | Có | Có |
| CTN009 | Tiêu chuẩn | Thương mại điện tử | **Không** | **Không** |
| ETN011 | Nhanh | Tài liệu hàng hóa | Có | Có |
| ETN013 | Hỏa tốc | Hỏa tốc | Có | Có |
| ETN031 | Nhanh | Tài liệu hàng hóa | Có | **Không** |
| ETN037 | Nhanh | Thương mại điện tử | Có | Có |
| PTN001 | Logistic (trên 30kg) | Hàng khối lượng lớn | Không có dữ liệu xác nhận | Không có dữ liệu xác nhận |

> **Quan trọng:** không phải mọi dịch vụ đều hỗ trợ COD và Khai giá — EasyPOS chỉ hiện field COD/Khai giá tương ứng đúng cột "Có" của dịch vụ đang chọn (BR-vnpost-015); dịch vụ nào cột đó là "Không" hoặc chưa có dữ liệu (`PTN001`) thì ẩn hẳn field tương ứng, tránh gửi `addonService` không hợp lệ gây lỗi tạo đơn.

> Đã xác nhận trực tiếp với VNPost (2026-10-26): ngưỡng 30kg của PTN001 **không bắt buộc** — nhân viên bán hàng chọn dịch vụ nào cũng được, không phụ thuộc cân nặng đơn. V1 giữ nguyên để nhân viên bán hàng tự chọn dịch vụ thủ công (khác GHN tự động chuyển `service_type_id` theo ngưỡng 20kg).

**Luồng xử lý:**

| Hạng mục | Nội dung |
|---|---|
| Mục tiêu | Cho phép nhân viên bán hàng tạo vận đơn VNPost ngay trong luồng bán hàng, so sánh phí với Goship/SPX/GHN/Ahamove trước khi chọn (giải quyết khó khăn ở Mục 2.4) |
| Tác nhân | Nhân viên bán hàng |
| Điều kiện tiên quyết | VNPost đã kết nối (FR-01); đơn hàng chưa hủy/đóng và chưa có vận đơn VNPost; địa chỉ người nhận ánh xạ được sang mã hành chính VNPost |

| Bước | Điều kiện để thực hiện | Người dùng làm gì | Hệ thống phản hồi gì |
|---|---|---|---|
| 1 | Không có | Tại màn Bán hàng, nhân viên bán hàng chọn vận chuyển cho đơn đang tạo | Đơn đã hủy/đóng hoặc đã có vận đơn VNPost → không cho tạo vận đơn mới |
| 2 | Đơn đủ điều kiện | Nhập địa chỉ người nhận (2 cấp) + thông tin kiện hàng tại "Chi tiết đơn hàng", mở tab "ĐVVC" | Địa chỉ không ánh xạ được sang mã VNPost → ẩn/khóa lựa chọn VNPost; cân nặng/kích thước vượt giới hạn → báo lỗi tại trường, chặn tiếp tục |
| 3 | Đã đủ địa chỉ + kiện hàng | (Hệ thống tự động) | Gọi API "Tính cước phí" kèm 1 dịch vụ mặc định hợp lý theo cân nặng để hiện phí so sánh ban đầu. VNPost phục vụ địa chỉ → hiện phí. Không phục vụ/lỗi dịch vụ → "Không khả dụng" kèm lý do. Chưa có kết quả → báo chưa tính được phí, cho thử lại |
| 4 | Phí VNPost đã hiển thị hợp lệ | Chọn "VNPost" trong danh sách | Hiện khối field riêng của VNPost (bảng field ở trên) |
| 5 | Đang ở khối field riêng VNPost | Chọn dịch vụ, thay đổi COD/khai giá, các lựa chọn khác | Gọi lại API "Tính cước phí" kèm đúng dịch vụ/dịch vụ cộng thêm đã chọn, cập nhật phí dự kiến. Phí không tính được → khóa thao tác tiếp tục tới khi có phí hợp lệ |
| 6 | Phí VNPost hợp lệ | Kiểm tra lại thông tin, bấm "Thanh toán" | Chuẩn bị gửi yêu cầu tạo vận đơn VNPost cùng lúc hoàn tất thanh toán đơn bán, luôn tạo đơn thật (không dùng cơ chế lưu nháp 2 bước của VNPost) |
| 7 | Đã bấm "Thanh toán" | (Hệ thống tự động) | Gửi yêu cầu tạo đơn tới VNPost — nội dung gửi đi xem bảng dưới; kết quả xem bảng Lỗi/ngoại lệ bên dưới |

**Nội dung gửi sang VNPost khi tạo đơn (bước 7):**

| Nhóm | Thông tin gửi đi | Trường trong API VNPost | Nguồn/ghi chú |
|---|---|---|---|
| Chung | Loại đơn hàng | `type` | Cố định `"GUI"` — shop luôn ở vai trò người gửi khi bán hàng qua EasyPOS |
| Chung | Mã khách hàng, Mã hợp đồng | `customerCode`, `contractCode` | Theo tài khoản VNPost đã kết nối (FR-01) |
| Người gửi | Tên, SĐT, địa chỉ, Tỉnh/TP, Phường/Xã | `senderName`, `senderPhone`, `senderAddress`, `senderProvinceCode`, `senderCommuneCode` (+ `senderDistrictCode = "VNPOST"`) | Mặc định theo địa chỉ lấy hàng đang dùng chung (FR-01 bước 4) |
| Người nhận | Tên, SĐT, địa chỉ, Tỉnh/TP, Phường/Xã | `receiverName`, `receiverPhone`, `receiverAddress`, `receiverProvinceCode`, `receiverCommuneCode` (+ `receiverDistrictCode = "VNPOST"`) | Đã nhập ở bước 2 |
| Kiện hàng | Cân nặng, kích thước, nội dung hàng hóa | `weight`, `length`, `width`, `height`, `contentNote` | Đã nhập ở bước 2 |
| Dịch vụ | Mã dịch vụ | `serviceCode` | Theo lựa chọn ở bước 4 |
| Thanh toán/VAS | Dịch vụ cộng thêm (COD, khai giá) | `addonService[]` (mã `GTG021` nếu có COD, mã `GTG008` nếu có khai giá) | Theo lựa chọn ở bước 4, mã hóa theo quy tắc `propValue` (BR-vnpost-003) |
| Giao nhận | Hình thức gửi, thời gian phát, kiểm hàng, hàng dễ vỡ, ghi chú, phương tiện vận chuyển | `sendType`, `deliveryTime`, `deliveryRequire`, `isBroken`, `deliveryInstruction`, `vehicle` | Theo lựa chọn ở bước 4 |
| Đối chiếu | Mã đơn nội bộ | `saleOrderCode` | EasyPOS tự sinh, duy nhất theo `customerCode` — dùng chống tạo đơn trùng khi retry (BR-vnpost-005) |

**Lỗi/ngoại lệ (kết quả bước 7):**

| Tình huống | Thông báo hiển thị | Hành động hệ thống |
|---|---|---|
| VNPost xác nhận tạo thành công | "Tạo vận đơn VNPost thành công. Mã vận đơn: {itemCode}." | Lưu `orderHdrID`/`originalID`/`itemCode` và phí trả về, đơn chuyển trạng thái "Chờ lấy hàng" |
| Lỗi xác thực API Key/token hết hiệu lực | "Kết nối VNPost đã hết hiệu lực. Vui lòng kết nối lại." | Tự làm mới token theo BR-vnpost-002 rồi thử lại 1 lần trước khi báo lỗi này |
| Thông tin không hợp lệ (`400`) | "Thông tin chưa hợp lệ, vui lòng kiểm tra lại thông tin đơn hàng." (một số trường hợp như địa chỉ sai, lỗi tính cước có thông báo riêng theo đúng message VNPost trả) | Giữ nguyên dữ liệu trên form để sửa — VNPost hiện chưa trả tên trường cụ thể bị lỗi trong mọi trường hợp |
| Mất kết nối/timeout, hoặc EasyPOS không lưu được kết quả sau khi VNPost đã tạo đơn | "Đang xác minh kết quả với VNPost, vui lòng đợi trong giây lát." | Giữ đơn ở "Đang xác minh", KHÔNG gọi tạo đơn lần nữa; đối chiếu bằng `saleOrderCode` (qua FR-04) với VNPost trước khi cho thử lại, tránh tạo vận đơn trùng |

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-vnpost-003 | Dịch vụ cộng thêm (`addonService`) mã hóa theo quy tắc `[Mã thuộc tính]:[Giá trị];[Mã thuộc tính 2]:[Giá trị 2]...`; thuộc tính không có giá trị phải truyền chuỗi `null`. COD dùng mã `GTG021` + thuộc tính `PROP0018`; khai giá dùng mã `GTG008` + thuộc tính `PROP0026`. Cả COD và khai giá đều phát sinh phí riêng (trả về trong `addonService[].fee` khi gọi `ServicesCharge`) — không có công thức/tỷ lệ nào được VNPost công bố, EasyPOS chỉ hiển thị lại phí VNPost trả về. |
| BR-vnpost-004 | EasyPOS chỉ dùng cách khai báo địa chỉ 2 cấp: Tỉnh/TP + Phường/Xã theo danh mục mới của VNPost, Quận/Huyện luôn truyền cố định `"VNPOST"`. Tỉnh/Phường không tra được mã VNPost tương ứng trong bảng ánh xạ nội bộ → chặn chọn VNPost cho đơn đó, không gửi mã đoán. |
| BR-vnpost-005 | Mỗi đơn VNPost dùng `saleOrderCode` riêng (duy nhất theo `customerCode`) để đối chiếu khi cần thử lại sau lỗi/timeout, tránh tạo vận đơn trùng. |
| BR-vnpost-006 | Phương tiện vận chuyển (`vehicle`: `BO` đường bộ mặc định / `BAY` đường hàng không) cho nhân viên bán hàng tự chọn, không hardcode — field có thật và bắt buộc khi tính phí (`ServicesCharge`), ảnh hưởng phí/tốc độ giao. v1 chỉ hỗ trợ 2 dịch vụ cộng thêm COD và khai giá, các dịch vụ GTGT khác (Bảo phát, Lưu kho, Thay đổi tên/địa chỉ người nhận, Phát một phần, PPK số lượng...) ngoài phạm vi v1. |
| BR-vnpost-012 | Giới hạn kiện hàng (xác nhận từ VNPost, 2026-10-26): cân nặng tối đa **100kg/bưu gửi** (đối với bưu gửi nguyên khối); dài/rộng/cao tối đa **200cm mỗi chiều** (xác nhận đủ cả 3 chiều). Thu hộ (COD) tối đa **50.000.000đ/đơn**; khai giá tối đa **100.000.000đ/đơn** (yêu cầu kèm hóa đơn là quyết định phòng ngừa riêng của EasyPOS, không phải điều kiện VNPost — BR-vnpost-014). Vượt bất kỳ ngưỡng nào → báo lỗi tại trường, chặn tạo vận đơn. |
| BR-vnpost-014 | **Đính chính 2026-10-29:** không có dữ liệu chuẩn nào xác nhận VNPost bắt buộc hóa đơn khi mua Khai giá — rà soát lại toàn bộ tài liệu/API trích xuất không thấy ràng buộc này; `GTG008` (Khai giá) và `GTG015` (Hóa đơn, thuộc tính Ngày/Số hóa đơn riêng) là 2 mã dịch vụ cộng thêm độc lập. **Quyết định an toàn v1:** EasyPOS vẫn chặn nhập giá trị khai báo nếu đơn bán chưa liên kết hóa đơn điện tử hợp lệ — biện pháp phòng ngừa chủ động của EasyPOS, không phải yêu cầu bắt buộc từ VNPost. Cần hỏi lại VNPost xác nhận chính thức trước golive (xem Open Questions). |
| BR-vnpost-015 | Không phải mọi `serviceCode` đều hỗ trợ COD (`GTG021`)/Khai giá (`GTG008`) — theo đúng danh mục dịch vụ GTGT của VNPost (`CTN009` không hỗ trợ cả hai, `ETN031` không hỗ trợ Khai giá, `PTN001` chưa có dữ liệu xác nhận). EasyPOS chỉ hiện field COD/Khai giá tương ứng đúng dịch vụ đã chọn, ẩn field khi dịch vụ không hỗ trợ. |

---

### 3.C.3 — FR-03: In vận đơn VNPost

**Màn hình:** Popup "In vận đơn VNPost" — không có bước chọn khổ in như GHN (VNPost chỉ trả 1 bản PDF mặc định). 3 điểm vào: icon "In vận đơn" ở cột Thao tác (màn Quản lý vận đơn, tab VNPost), footer popup Chi tiết vận đơn, footer popup Chi tiết hóa đơn (chỉ hiện khi chính lần Thanh toán đó vừa tạo vận đơn VNPost thành công).

**Luồng xử lý:**

| Hạng mục | Nội dung |
|---|---|
| Mục tiêu | Cho phép in vận đơn VNPost ngay trong EasyPOS, không cần đăng nhập trang MyVNPost |
| Tác nhân | Nhân viên bán hàng |
| Điều kiện tiên quyết | Vận đơn VNPost chưa ở nhóm trạng thái "Kết thúc"/"Hủy" |

| Bước | Điều kiện để thực hiện | Người dùng làm gì | Hệ thống phản hồi gì |
|---|---|---|---|
| 1 | Vận đơn chưa ở nhóm "Kết thúc"/"Hủy" | Bấm "In vận đơn" ở 1 trong 3 điểm vào | Mở popup xác nhận với mã vận đơn tương ứng. Chưa gọi VNPost |
| 2 | Popup đang mở | Bấm "In" | Khóa nút "In" ngay (chống bấm lặp) → gọi API "In vận đơn số lượng lớn" với đúng 1 mã vận đơn trong `itemCodes` (API hỗ trợ tối đa 100 mã, v1 không dùng tính năng in hàng loạt) |
| 3 | VNPost trả PDF thành công | (Hệ thống tự động) | Nhận chuỗi Base64, dựng blob PDF, mở tab mới hiển thị/in trực tiếp trong trình duyệt — không điều hướng sang domain VNPost (khác GHN) |
| 4 | Đang xử lý | Bấm "Hủy"/"✕" | Đóng popup, giữ nguyên màn nguồn, bỏ qua kết quả VNPost trả về sau đó |

**Lỗi/ngoại lệ:**

| Tình huống | Thông báo hiển thị | Hành động hệ thống |
|---|---|---|
| Lỗi xác thực API Key/lỗi tham số/lỗi hệ thống (`403`/`400`/`500`) | "Không tạo được lệnh in. Vui lòng thử lại." | Không tự động gọi lại |

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-vnpost-007 | Mỗi lần "In vận đơn" chỉ gửi đúng 1 mã vận đơn trong `itemCodes`, dù API cho phép tối đa 100 mã — in hàng loạt ngoài phạm vi v1. Cho phép in lại không giới hạn số lần khi vận đơn chưa ở nhóm "Kết thúc"/"Hủy" (VNPost không công bố mốc trạng thái cụ thể như GHN — v1 chọn ngưỡng rộng hơn để an toàn, không có rủi ro nghiệp vụ vì in lại nhiều lần không gây hậu quả). Từ lúc bấm "In" tới khi có kết quả, nút "In" bị khóa — một lần bấm chỉ tạo đúng 1 lệnh gọi API. |

---

### 3.C.4 — FR-04: Xem chi tiết vận đơn

**Màn hình:** Popup "Chi tiết vận đơn", gồm 2 tab: "Thông tin vận đơn" và "Lịch sử giao hàng" — dùng chung khung màn hình với GHN/Ahamove. Mở từ màn Danh sách đơn hàng/Chi tiết đơn hàng. **Quyết định (v1, đã chốt):** VNPost có thêm API "Lấy ảnh thu gom/phát" nhưng EasyPOS hiện chưa có nhu cầu/luồng nào xem ảnh thu gom/phát cho bất kỳ đơn vị vận chuyển nào (GHN/Ahamove cũng không có) — không đưa tính năng này vào v1.

**Nội dung hiển thị — tab "Thông tin vận đơn":**

| Nhóm | Thông tin hiển thị | Trường API | Nguồn/ghi chú |
|---|---|---|---|
| Đơn hàng gốc | Danh sách sản phẩm, tổng tiền thu | — | Lấy từ đơn bán hàng gốc |
| Chung | Mã vận đơn | `itemCode` | Do VNPost cấp khi tạo đơn thành công (FR-02) |
| Chung | Đơn vị vận chuyển | — | Cố định "VNPost" |
| Chung | Dịch vụ | `serviceCode` | Theo lựa chọn ở FR-02 |
| Chung | Trạng thái | `status` | Gom theo bảng ánh xạ 4 nhóm (BR-vnpost-008) |
| Chung | Ngày tạo | `createdDate` | EasyPOS tự ghi nhận khi tạo vận đơn thành công |
| Chung | Mã đơn nội bộ | `saleOrderCode` | Theo BR-vnpost-005 |
| Người gửi/nhận | Tên, SĐT, địa chỉ | `senderName`/`senderPhone`/`senderAddress`, `receiverName`/`receiverPhone`/`receiverAddress` | Người gửi theo hồ sơ shop; người nhận theo FR-02 |
| Chi phí | Tổng phí, phí chính, phí dịch vụ cộng thêm, COD | `totalFee`, `mainFee`, `vasFee`, `codAmount` | VNPost trả về khi tính phí/tạo đơn (FR-02) |
| Kiện hàng | Cân nặng, kích thước | `weight`/`length`/`width`/`height` | Theo thông tin đã nhập ở FR-02 |
| Giao nhận | Hình thức gửi, thời gian phát, kiểm hàng | theo lựa chọn FR-02 | Hiển thị lại đúng lựa chọn đã chọn |

> Gọi lại API "Chi tiết đơn hàng" khi mở popup để làm mới dữ liệu, không chỉ dựa vào dữ liệu đã lưu lúc tạo đơn (giống GHN/Ahamove).

**Nội dung hiển thị — tab "Lịch sử giao hàng":**

Hiển thị timeline các lần VNPost cập nhật trạng thái, kèm thời điểm tương ứng — dựng từ chuỗi cập nhật đã nhận qua webhook, kết hợp làm mới qua API "Hành trình đơn hàng" khi mở popup (không phải 1 trường trạng thái tĩnh). Webhook chỉ nhận được nếu shop đã khai báo Webhook URL trên tài khoản VNPost của mình (FR-01 bước 5, BR-vnpost-016) — nếu chưa khai báo, tab này vẫn hoạt động nhưng chỉ cập nhật theo chu kỳ đồng bộ định kỳ (BR-vnpost-013), không có cập nhật tức thời.

**Luồng xử lý:**

| Hạng mục | Nội dung |
|---|---|
| Mục tiêu | Cho phép nhân viên bán hàng/chủ shop theo dõi trạng thái vận chuyển VNPost tập trung trong EasyPOS (giải quyết khó khăn ở Mục 2.4) |
| Tác nhân | Hệ thống (nhận webhook, chạy ngầm; tự đồng bộ định kỳ); Nhân viên bán hàng/chủ shop (xem) |
| Điều kiện tiên quyết | Đơn đã có vận đơn VNPost (FR-02) |

| Bước | Điều kiện để thực hiện | Người dùng làm gì | Hệ thống phản hồi gì |
|---|---|---|---|
| 1 | Không có | Mở "Chi tiết vận đơn" từ danh sách/chi tiết đơn hàng | Hiện popup, mặc định ở tab "Thông tin vận đơn", gọi lại API làm mới dữ liệu |
| 2 | Popup đang mở | Chuyển sang tab "Lịch sử giao hàng" | Hiện timeline các lần cập nhật trạng thái đã nhận |
| 3 (ngầm) | Không có | (Không cần người dùng mở popup) | VNPost gửi webhook mỗi khi trạng thái đơn thay đổi; hệ thống đối chiếu theo mã vận đơn/mã đơn nội bộ, tự cập nhật |
| 4 (ngầm, định kỳ) | Vận đơn chưa ở trạng thái kết thúc | (Không cần người dùng thao tác) | EasyPOS tự động gọi lại API trạng thái cho các vận đơn chưa kết thúc, bù lại các lần webhook bị rớt mà VNPost không gửi lại (BR-vnpost-013) |

**Lỗi/ngoại lệ (xử lý cập nhật trạng thái từ VNPost):**

| Tình huống | Hành động hệ thống |
|---|---|
| Cập nhật khớp đúng mã vận đơn/đơn nội bộ | Cập nhật trạng thái hiện tại và thêm vào lịch sử |
| Cập nhật trùng lặp (VNPost gửi lại) | Không tạo thêm dòng lịch sử trùng |
| Cập nhật không khớp đơn nào hoặc không hợp lệ | Không cập nhật nhầm đơn khác; ghi nhận riêng để kiểm tra |
| Cập nhật đến sai thứ tự hoặc cũ hơn trạng thái hiện tại | Không làm lùi trạng thái đơn đang hiển thị; vẫn lưu vào lịch sử (nguyên tắc phòng vệ phía EasyPOS, áp dụng chung cho mọi ĐVVC, không phụ thuộc VNPost xác nhận) |
| Webhook gửi lỗi/timeout | VNPost hiện **không có cơ chế thử lại** — cập nhật đó mất hẳn, không gửi lại lần 2. EasyPOS bù lại bằng tác vụ đồng bộ định kỳ (bước 5) và gọi lại API mỗi khi mở popup, đảm bảo người dùng luôn thấy đúng trạng thái mới nhất |
| Trạng thái VNPost trả về chưa có trong bảng ánh xạ nhóm | Hiển thị đúng trạng thái VNPost trả về; không tự xếp nhầm vào nhóm Ngoại lệ, Hoàn trả hoặc Hủy |

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-vnpost-008 | Trạng thái vận đơn VNPost (mã 0–29, theo đúng trang chính thức "Danh mục trạng thái đơn hàng") được gom vào nhóm hiển thị dùng chung với các ĐVVC khác (bảng ánh xạ dưới đây), bao phủ đủ toàn bộ mã đã biết. Mã trạng thái không có trong bảng → hiển thị nguyên văn, không tự xếp nhóm. |
| BR-vnpost-013 | VNPost xác nhận không có cơ chế thử lại khi webhook gửi lỗi/timeout (2026-10-26) — EasyPOS không coi webhook là nguồn duy nhất cập nhật trạng thái, chạy thêm tác vụ đồng bộ định kỳ gọi lại API trạng thái cho các vận đơn chưa kết thúc. |

**Đính chính quan trọng (2026-11-04):** bảng trước đây chưa đọc trang chính thức "Danh mục trạng thái đơn hàng" (1 trong 8 trang tài liệu bị sót khi lấy dữ liệu gốc). Đối chiếu lại phát hiện lỗi thật: mã 10 bị gán nhầm vào nhóm "Hủy" với tên "Hủy giao hàng" (tên đó thực ra của mã 22); mã 10 thật ra nghĩa là "Đang vận chuyển" (nhóm "Giao đi"). Bảng cũ cũng thiếu mã 22, 23, 24, 28, 29. Bảng dưới đã sửa đúng theo trang chính thức:

**Bảng ánh xạ trạng thái (dùng chung Goship/SPX/GHN/Ahamove/VNPost):**

| Mã VNPost | Tên trạng thái VNPost (theo đúng trang chính thức) | Nhóm hiển thị EasyPOS |
|---|---|---|
| 0 | Lưu nháp | — (EasyPOS luôn tạo đơn thật qua CreateOrder, không dùng cơ chế đơn nháp — mã này không phát sinh cho đơn EasyPOS tạo) |
| 1–4, 6, 7, 10–13 | Đã tạo / Bưu tá nhận yêu cầu thu gom / Chờ xác nhận / Đang lấy hàng / Đã lấy hàng / Bưu cục đã nhận hàng / Đang vận chuyển / Đã đến bưu cục phát / Đang giao hàng / Chuyển tiếp | Giao đi |
| 5, 8, 15 | Lấy hàng không thành công / Lấy hàng thất bại / Giao không thành công | Ngoại lệ |
| 14 | Đã giao hàng | Kết thúc (Giao thành công) |
| 23 (mới bổ sung) | Giao hàng thành công 1 phần | Kết thúc (Giao một phần — tương đương C12 "Giao một phần" của GHN) |
| 16, 17, 18, 24 (mới bổ sung) | Chờ để chuyển hoàn / Đã duyệt hoàn / Bắt đầu chuyển hoàn / Đang chuyển hoàn | Hoàn trả |
| 19 | Trả hàng thành công | Hoàn trả (đã hoàn xong) |
| 20 | Đã trả hàng 1 phần | Hoàn trả (hoàn một phần) |
| 9, 22 (mới bổ sung) | Hủy thu gom / Huỷ giao hàng | Hủy |
| 21 | Đã trả tiền COD | Kết thúc — tín hiệu dùng cho đối soát COD (xem FR-08) |
| 28, 29 (mới bổ sung) | Đã trả phí ship / Đã trả phí hủy đơn hàng | Chưa rõ ý nghĩa đầy đủ — chưa ép vào nhóm nào, hiển thị nguyên văn theo đúng nguyên tắc "mã lạ → không đoán nhóm"; cần hỏi lại VNPost |

---

### 3.C.5 — FR-05: Hủy đơn hàng có vận đơn VNPost

**Nguồn:** `POST /orderCancel` (gửi yêu cầu hủy), `GET /orderCorrection/updateCase` (lấy kết quả phê duyệt).

**Màn hình:** Popup xác nhận "Hủy đơn hàng" trên đơn có vận đơn VNPost — dùng chung khung popup xác nhận hiện có cho Goship/SPX/GHN/Ahamove, không có màn riêng.

**Khác biệt quan trọng so với GHN/Ahamove:** GHN và Ahamove luôn trả kết quả hủy tức thì (`result=true/false`). VNPost dùng chung 1 mã `Type` cho cả 4 trường hợp: `"00"` Thành công, `"01"` Từ chối, `"02"` Chờ xử lý, `"03"` Lỗi khác — theo đúng response mẫu trong tài liệu, `orderCancel` **có thể trả ngay `Type="00"`** (thành công tức thì), không phải lúc nào cũng rơi vào "Chờ xử lý".

**Luồng xử lý:**

| Hạng mục | Nội dung |
|---|---|
| Mục tiêu | Cho phép hủy đơn hàng đã tạo vận đơn VNPost ngay tại EasyPOS, không cần thao tác trên web MyVNPost |
| Tác nhân | Nhân viên bán hàng/chủ shop |
| Điều kiện tiên quyết | Đơn có vận đơn VNPost; trạng thái đã lưu ∈ {Đã tạo, Chuyển tin cho Bưu tá, Đang xử lý, Đang lấy hàng, Lấy hàng không thành công, Lấy hàng thất bại} (BR-vnpost-010) |

| Bước | Điều kiện để thực hiện | Người dùng làm gì | Hệ thống phản hồi gì |
|---|---|---|---|
| 1 | Trạng thái đã lưu thỏa BR-vnpost-010 | Chọn "Hủy" trên đơn có vận đơn VNPost | Hiện popup xác nhận |
| 2 | Popup đang mở | Bấm "Xác nhận hủy" | Khóa nút, gọi `POST /orderCancel` (`OriginalId`), **đọc `Type` trả về ngay** |
| 3 | `Type` đã có trong response | (Hệ thống tự động) | `Type="00"` → đơn hàng và vận đơn chuyển "Đã hủy" ngay, báo thành công. `Type="01"` → giữ nguyên, báo lý do từ chối (`Note`). `Type="02"` → chuyển trạng thái trung gian "Đang chờ VNPost xác nhận hủy", lưu `CaseId`. `Type="03"` → giữ nguyên, báo không xác định được kết quả |
| 4 | Đơn đang ở "Đang chờ VNPost xác nhận hủy" (chỉ khi bước 3 ra `Type="02"`) | (Ngầm, định kỳ) | Tự động gọi lại `GET /orderCorrection/updateCase`, xử lý kết quả cuối (`"00"/"01"/"03"`) giống bước 3, rồi dừng polling |
| 5 | Trước khi xác nhận | Bấm "Hủy bỏ"/đóng popup | Giữ nguyên đơn hàng và vận đơn, không gọi VNPost |

**Lỗi/ngoại lệ:**

| Tình huống | Thông báo hiển thị | Hành động hệ thống |
|---|---|---|
| `Type="01"` (Từ chối) | "VNPost từ chối yêu cầu hủy: {Note}." | Giữ nguyên đơn hàng và vận đơn ở trạng thái trước khi gửi yêu cầu |
| `Type="03"` (Lỗi khác) | "Không xác định được kết quả hủy, vui lòng thử lại." | Giữ nguyên, cho thử lại |
| Lỗi xác thực/token hết hiệu lực | "Kết nối VNPost đã hết hiệu lực. Vui lòng kết nối lại." | Tự làm mới token (BR-vnpost-002) rồi thử lại 1 lần trước khi báo lỗi này |

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-vnpost-009 | `orderCancel` trả `Type` ngay trong response — có thể là `"00"`/`"01"`/`"03"` (xử lý ngay) hoặc `"02"` (Chờ xử lý — trường hợp DUY NHẤT cần trạng thái trung gian "Đang chờ VNPost xác nhận hủy" và polling `orderCorrection/updateCase`). Không giả định mọi lần gọi đều là "Chờ xử lý". |
| BR-vnpost-010 | Điều kiện cho phép hủy theo danh mục "Trạng thái đơn hàng gắn với yêu cầu hủy/hiệu chỉnh" của VNPost (sự vụ mã `9`): chỉ cho phép khi trạng thái đã lưu ∈ {Đã tạo, Chuyển tin cho Bưu tá, Đang xử lý, Đang lấy hàng, Lấy hàng không thành công, Lấy hàng thất bại} (mã 1,2,3,4,5,8). Từ "Lấy hàng thành công" (mã 6) trở đi không còn cho hủy. |

---

### 3.C.6 — FR-06: Hoàn trả hàng

**Nguồn:** `GET /getOrder`, `GET /GetStatusHistoryOrder` (trạng thái hoàn — mã 16–20). Không có API/field riêng mô tả chi tiết cơ chế hoàn (khác GHN có `IsPartialReturn`/`PartialReturnCode`) — tài liệu UAT chỉ công bố tên 5 mã trạng thái liên quan, không có thêm dữ liệu nào khác.

**Màn hình:** Màn "Đơn hoàn vận chuyển" + popup "Chi tiết vận đơn hoàn" + modal "Xác nhận nhận hàng" — tái sử dụng nguyên khung màn hình, logic kho và logic hóa đơn của SPX (mục 3.12, như GHN/Ahamove đã làm), chỉ khác các điểm nêu dưới đây.

**Trạng thái hoàn của VNPost:**

| Mã | Tên trạng thái VNPost | Hiển thị | Cho xác nhận hàng hoàn? |
|---|---|---|---|
| 16 | Chờ để chuyển hoàn | Chờ xử lý | Không |
| 17 | Đã duyệt hoàn | Đang hoàn | Không |
| 18 | Bắt đầu chuyển hoàn | Đang hoàn | Không |
| 19 | Hoàn thành công | Đã hoàn | **Có** (nếu hóa đơn hợp lệ) |
| 20 | Đã trả hàng 1 phần | Hoàn một phần | **Có** (nếu hóa đơn hợp lệ) — xem BR-vnpost-020 |

**Luồng xử lý:**

| Hạng mục | Nội dung |
|---|---|
| Mục tiêu | Theo dõi và xác nhận nhận lại hàng khi VNPost hoàn hàng về shop; hệ thống tạo đơn Trả hàng, nhập lại kho và sinh hóa đơn điều chỉnh |
| Tác nhân | Nhân viên bán hàng/chủ shop |
| Điều kiện tiên quyết | Đơn có vận đơn VNPost đang ở nhóm trạng thái Hoàn trả (mã 16–20) |

| Bước | Điều kiện để thực hiện | Người dùng làm gì | Hệ thống phản hồi gì |
|---|---|---|---|
| 1 | Vận đơn vào mã 16 "Chờ để chuyển hoàn" | (Hệ thống tự động) | Chưa tạo hồ sơ "Đơn hoàn vận chuyển", chỉ cập nhật trạng thái hiển thị |
| 2 | Vận đơn chuyển mã 17 "Đã duyệt hoàn" | (Hệ thống tự động) | Tạo hồ sơ "Đơn hoàn vận chuyển"; tiếp tục cập nhật khi chuyển mã 18 |
| 3 | Không có | Mở màn "Đơn hoàn vận chuyển" | Đồng bộ trạng thái hiện tại các đơn chưa xử lý bằng `GET /getOrder` |
| 4 | Vận đơn vào mã 19 hoặc mã 20 | (Hệ thống tự động) | Hiện nút "Xác nhận hàng hoàn" nếu hóa đơn cho phép |
| 5 | Đã bấm "Xác nhận hàng hoàn" | Kiểm hàng, nhập SL nhập kho, bấm "Xác nhận" | Tạo đơn Trả hàng, đơn gốc chuyển "Bị trả hàng"; nhập kho toàn bộ SL nhận, xuất kho phần chênh lệch kèm lý do; sinh hóa đơn điều chỉnh nếu Luồng A; chuyển hồ sơ sang "Đã xử lý" |

**Khác biệt quan trọng — lỗ hổng dữ liệu cho hoàn một phần:** GHN có field `IsPartialReturn`/`PartialReturnCode` xác định chính xác phần nào bị hoàn, gọi API riêng lấy đúng danh sách sản phẩm hoàn. VNPost không công bố field/API tương đương nào cho mã 20 — modal "Xác nhận nhận hàng" của VNPost hiển thị **toàn bộ sản phẩm đơn gốc** (không lọc trước như GHN), nhân viên tự nhập đúng "SL nhận" theo kiểm đếm thực tế (mặc định 0, tối đa bằng SL đã bán).

**Lỗi/ngoại lệ:**

| Tình huống | Hành động hệ thống |
|---|---|
| Hóa đơn chưa hợp lệ/chưa phát hành/đang kiểm tra | Không mở modal xác nhận, hồ sơ vẫn hiện kèm cảnh báo |
| Tạo chứng từ kho thất bại | Giữ "Cần xử lý" để thử lại |
| Chứng từ kho xong nhưng hóa đơn điều chỉnh thất bại | Giữ "Chờ xử lý hóa đơn", thử lại chỉ tiếp tục phần hóa đơn |

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-vnpost-019 | FR-06 áp dụng toàn bộ giao diện, logic kho và logic hóa đơn của SPX mục 3.12; chỉ khác: tạo hồ sơ khi vận đơn vào mã 17 "Đã duyệt hoàn"; cho xác nhận hàng hoàn khi vào mã 19 hoặc mã 20. |
| BR-vnpost-020 | VNPost không công bố field/API xác định chính xác sản phẩm/số lượng hoàn một phần (mã 20) — khác GHN có `PartialReturnCode`. V1 hiển thị toàn bộ sản phẩm đơn gốc trong modal xác nhận, không lọc trước; nhân viên tự xác định đúng SL nhận qua kiểm đếm thực tế. |
| BR-vnpost-021 | Đơn Trả hàng, tồn kho, phiếu kho, hóa đơn điều chỉnh chỉ phát sinh sau khi nhân viên xác nhận nhận hàng thực tế khi vận đơn ở mã 19/20 — trạng thái webhook một mình không tự phát sinh các thứ này. |

---

### 3.C.7 — FR-07: Hiệu chỉnh đơn hàng (đổi thông tin người nhận/COD)

**Nguồn:** `POST /orderCorrection`.

**Màn hình:** Form "Sửa thông tin giao hàng" trên đơn có vận đơn VNPost (sửa tên/SĐT/địa chỉ người nhận hoặc số tiền COD) — popup nhỏ, không có màn riêng.

**Khác biệt:** VNPost có cơ chế hiệu chỉnh rất rộng qua 1 API duy nhất, phân biệt bằng `AffairType`. **Quyết định (v1, đã chốt):** chỉ hỗ trợ `AffairType=4` (đổi thông tin người nhận) và `AffairType=5` (đổi số tiền COD) — 2 loại sự vụ hay dùng nhất với shop bán lẻ; các loại khác (đổi dịch vụ cộng thêm, rút bưu gửi...) ngoài phạm vi v1.

| # | Tên trường | Định dạng | Bắt buộc? | Validate | Ghi chú |
|---|---|---|---|---|---|
| 1 | Tên/SĐT/Địa chỉ người nhận | Theo quy tắc chung màn Chi tiết đơn hàng | Không (chỉnh phần nào thì nhập phần đó) | — | Map `AffairType=4`. Theo đúng bảng điều kiện VNPost, **chỉ hiện mục này khi trạng thái đã lưu = "Bưu cục đã nhận hàng" (mã 7)** — hẹp hơn nhiều so với điều kiện hủy đơn (BR-vnpost-010) |
| 2 | Số tiền thu hộ (COD) mới | Số | Không | — | Map `AffairType=5`. Điều kiện trạng thái cho phép **không có trong bảng tài liệu VNPost** — v1 vẫn hiện ở các trạng thái "Giao đi" chưa "Lấy hàng thành công" (cùng điều kiện hủy), để VNPost tự quyết định qua `Type` trả về (không có rủi ro lỗi im lặng vì đã xử lý sẵn trường hợp `Type="01"` Từ chối) |

**Luồng xử lý:**

| Hạng mục | Nội dung |
|---|---|
| Mục tiêu | Cho phép sửa thông tin người nhận hoặc số tiền COD của đơn đã tạo vận đơn VNPost mà không cần hủy tạo lại |
| Tác nhân | Nhân viên bán hàng/chủ shop |
| Điều kiện tiên quyết | Đơn có vận đơn VNPost; trạng thái đã lưu thỏa điều kiện tương ứng từng loại sự vụ (xem bảng field ở trên) |

| Bước | Điều kiện để thực hiện | Người dùng làm gì | Hệ thống phản hồi gì |
|---|---|---|---|
| 1 | Trạng thái thỏa điều kiện | Chọn "Sửa thông tin giao hàng" | Hiện form sửa tên/SĐT/địa chỉ người nhận hoặc số tiền COD |
| 2 | Form đang mở | Bấm "Lưu" | Gọi `POST /orderCorrection` với `AffairType` tương ứng (4 hoặc 5) + dữ liệu mới, **đọc `Type` trả về ngay** |
| 3 | `Type` đã có trong response | (Hệ thống tự động) | `Type="00"` → cập nhật lại thông tin đơn theo giá trị mới ngay, báo thành công. `Type="01"`/`"03"` → giữ nguyên thông tin cũ, báo lý do từ chối/lỗi. `Type="02"` → chuyển "Đang chờ VNPost xác nhận hiệu chỉnh", polling `orderCorrection/updateCase` giống FR-05 tới khi có kết quả `"00"/"01"/"03"` |

**Lỗi/ngoại lệ:** dùng chung đúng nguyên tắc với FR-05 (xem bảng Lỗi/ngoại lệ FR-05) — thay thông báo "hủy" bằng "hiệu chỉnh thông tin giao hàng" cho phù hợp ngữ cảnh.

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-vnpost-011 | v1 chỉ hỗ trợ hiệu chỉnh thông tin người nhận (`AffairType=4`) và số tiền COD (`AffairType=5`); dùng chung nguyên tắc đọc `Type` ngay / chỉ polling khi `Type="02"` với FR-05 (BR-vnpost-009). `AffairType=4` chỉ cho phép khi trạng thái = "Bưu cục đã nhận hàng" (mã 7) theo đúng bảng điều kiện VNPost; `AffairType=5` không có trong bảng điều kiện — kết quả thật do VNPost quyết định qua `Type` trả về. |

---

### 3.C.8 — FR-08: Đối soát COD

**Nguồn:** `GET /getOrder` (dữ liệu cuối), response `CreateOrder` (dữ liệu đầu).

**Màn hình:** Màn "Danh sách phiếu đối soát" + hộp thoại "Tạo phiếu đối soát" (2 bước: Chọn vận đơn → Số liệu đối soát) — dùng chung khung màn hình với GHN/Ahamove.

VNPost có field **`paymentStatus`** trong response đơn hàng (dùng chung xuyên suốt `CreateOrder`/`getOrder`/`GetListOrder`/Webhook): `0` = chưa thu tiền, `1` = đã thu nhưng chưa thanh toán (VNPost đã thu hộ nhưng chưa chuyển cho shop), `2` = đã thanh toán (VNPost đã chuyển tiền cho shop) — về bản chất tương đương field `is_cod_transferred` của GHN. Nhờ có field này, VNPost tự động tính được Khớp/Lệch giống GHN, không cần đối soát thủ công như Ahamove.

**Luồng xử lý:**

| Hạng mục | Nội dung |
|---|---|
| Mục tiêu | Đối chiếu COD và phí vận chuyển của các vận đơn VNPost đã kết thúc giữa số EasyPOS ghi nhận lúc tạo vận đơn (dữ liệu đầu) và số VNPost ghi nhận thực tế (dữ liệu cuối), rồi lưu thành phiếu đối soát |
| Tác nhân | Kế toán, chủ shop (người có quyền đối soát) |
| Điều kiện tiên quyết | Cửa hàng đã kết nối VNPost (FR-01); có vận đơn VNPost thỏa điều kiện đối soát |

| Bước | Điều kiện để thực hiện | Người dùng làm gì | Hệ thống phản hồi gì |
|---|---|---|---|
| 1 | Không có | Mở màn Danh sách phiếu đối soát | Hiển thị các phiếu trong khoảng ngày mặc định |
| 2 | — | Bấm "Tạo phiếu đối soát", chọn Đơn vị vận chuyển "VNPost" và khoảng ngày tạo | Hiển thị các vận đơn VNPost của cửa hàng, chưa thuộc phiếu đối soát nào, trạng thái thuộc "Đã giao hàng" (mã 14) hoặc "Hoàn thành công" (mã 19), có COD > 0, kèm **dữ liệu đầu** đã lưu lúc tạo vận đơn |
| 3 | Đã chọn vận đơn | Tick chọn vận đơn, bấm "Tiếp tục" | Gọi `GET /getOrder` lấy **dữ liệu cuối** của từng vận đơn đã chọn |
| 4 | — | (Hệ thống tự động) | Tính Lệch COD, Lệch phí, Chênh lệch; xác định kết quả từng dòng; hiển thị bảng so sánh và tổng số liệu |
| 5 | Đã xem bảng so sánh | Kiểm tra số liệu, nhập ghi chú (nếu cần), bấm "Tạo phiếu" | Lưu phiếu + chi tiết, đánh dấu các vận đơn đó đã đối soát |

**Vận đơn được đối soát:** trạng thái thuộc "Đã giao hàng" (mã 14) hoặc "Hoàn thành công" (mã 19), có COD > 0, chưa thuộc phiếu đối soát nào. (Đối chiếu với GHN: GHN đối soát cả giao một phần/đã hoàn/thất lạc/hoàn thất bại — VNPost chưa có mã trạng thái tương đương rõ ràng cho các nhóm đó trong danh mục đã đọc, nên v1 chỉ mở rộng thêm "Hoàn thành công", không suy diễn thêm.)

**Dữ liệu đầu** (lấy từ response `CreateOrder`, không cập nhật lại sau đó): COD HT = giá trị `PROP0018` đã khai trong `addonService` `GTG021` lúc tạo đơn; Phí HT = `totalFee` trả về từ `CreateOrder`.

**Dữ liệu cuối** (lấy tại thời điểm bấm "Tiếp tục"): Trạng thái ← `status`; COD ĐVVC ← `codAmount` nếu `paymentStatus` ∈ {1, 2} (đã thu), ngược lại 0; Đã chuyển COD ← `paymentStatus = 2`; Phí ĐVVC = `totalFee` hiện tại.

**Công thức** (giống GHN): Lệch COD = COD ĐVVC − COD HT; Lệch phí = Phí ĐVVC − Phí HT; Chênh lệch = Lệch COD − Lệch phí.

**Lỗi/ngoại lệ:**

| Tình huống | Hành động hệ thống |
|---|---|
| Lỗi lấy dữ liệu cuối (`getOrder` lỗi) | Kết quả "Lỗi lấy dữ liệu", dòng không tính vào phiếu |
| COD ĐVVC > 0 mà `paymentStatus` ≠ 2 (chưa chuyển cho shop) | Kết quả "Chưa chuyển COD", không tính vào tổng, vận đơn vẫn chưa đối soát để đối soát lần sau |
| Không lưu được phiếu | Không lưu phần nào, không đánh dấu vận đơn, giữ bước 2 để thử lại |

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-vnpost-017 | Vận đơn được đối soát: trạng thái thuộc "Đã giao hàng" (mã 14) hoặc "Hoàn thành công" (mã 19), có COD > 0, chưa thuộc phiếu đối soát nào. |
| BR-vnpost-018 | Kết quả từng dòng theo thứ tự ưu tiên: (1) lỗi lấy dữ liệu → "Lỗi lấy dữ liệu"; (2) COD ĐVVC > 0 mà `paymentStatus` ≠ 2 → "Chưa chuyển COD"; (3) Chênh lệch = 0 → "Khớp"; (4) còn lại → "Lệch". Chỉ dòng "Khớp"/"Lệch" được tính vào tổng và lưu vào phiếu. |

---

### 3.C.9 — FR-09: Tạo vận đơn VNPost hàng loạt

**Nguồn:** `POST /CreateOrder` (gọi lặp lại từng đơn). Tính năng mới của EasyPOS, không phải 1 API bulk riêng của VNPost — đã rà soát lại toàn bộ danh mục API (04/11/2026): không có endpoint nào nhận mảng nhiều đơn mới để tạo cùng lúc (`CreateOrder` và `createOrderByDraft` đều giới hạn đúng 1 đơn/lần gọi).

**Màn hình:** Màn mới "Tạo vận đơn VNPost hàng loạt" — vào từ màn Danh sách đơn hàng (nút "Tạo vận đơn hàng loạt" khi lọc đơn vị vận chuyển = VNPost).

**Luồng xử lý:**

| Hạng mục | Nội dung |
|---|---|
| Mục tiêu | Cho phép chọn nhiều đơn bán hàng đã thanh toán, chưa có vận đơn, tạo vận đơn VNPost cho tất cả cùng lúc — tiết kiệm thao tác so với tạo từng đơn một ở FR-02 |
| Tác nhân | Nhân viên bán hàng/chủ shop |
| Điều kiện tiên quyết | VNPost đã kết nối (FR-01); có ít nhất 1 đơn bán hàng thỏa điều kiện (xem BR-vnpost-022) |

| Bước | Điều kiện để thực hiện | Người dùng làm gì | Hệ thống phản hồi gì |
|---|---|---|---|
| 1 | Không có | Mở màn "Tạo vận đơn VNPost hàng loạt" | Liệt kê đơn bán hàng thỏa BR-vnpost-022; đơn không thỏa → hiện disable kèm lý do, không cho chọn |
| 2 | Có đơn hợp lệ | Tick chọn nhiều đơn (tối đa 50 — BR-vnpost-023) | Chặn tick thêm nếu vượt 50, báo lỗi |
| 3 | Đã chọn đơn | Chọn cấu hình dùng chung cho cả lô: dịch vụ, COD, khai giá, hình thức gửi, thời gian phát, kiểm hàng, hàng dễ vỡ, phương tiện vận chuyển, ghi chú (BR-vnpost-024) | Áp dụng đúng 1 giá trị cấu hình cho toàn bộ đơn đã chọn |
| 4 | Đã cấu hình xong | Bấm "Tạo vận đơn hàng loạt" | Khóa nút, hiện tiến trình "Đang tạo {n}/{tổng số}"; lần lượt gọi `POST /CreateOrder` cho từng đơn, mỗi đơn xử lý độc lập (BR-vnpost-025) |
| 5 | Đã xử lý xong tất cả | (Hệ thống tự động) | Hiển thị bảng kết quả theo từng dòng: Thành công (mã vận đơn, chuyển "Chờ lấy hàng") hoặc Lỗi (lý do); cho phép tick lại đúng các đơn lỗi để thử lại |

**Lỗi/ngoại lệ:**

| Tình huống | Hành động hệ thống |
|---|---|
| Chọn quá 50 đơn | Khóa nút "Tạo vận đơn hàng loạt", báo "Chỉ chọn tối đa 50 đơn/lần, vui lòng bớt số lượng hoặc chia nhiều lần." |
| 1 đơn trong lô gọi `CreateOrder` lỗi (400/403/500/timeout) | Không chặn các đơn còn lại — mỗi đơn xử lý độc lập; dòng đó hiện lý do lỗi tương ứng (dùng chung bảng lỗi FR-02) |
| Bật Khai giá chung cho cả lô nhưng có đơn chưa liên kết hóa đơn điện tử hợp lệ | Đơn đó tự động bị loại khỏi lô ngay từ bước 1 (giống lý do thiếu dữ liệu), các đơn khác không bị ảnh hưởng |
| Mất kết nối/timeout giữa chừng khi đang xử lý lô | Giữ nguyên kết quả các đơn đã xử lý xong; các đơn chưa kịp xử lý vẫn "chưa có vận đơn" — cho chọn lại đúng phần chưa xử lý, không tạo trùng (`saleOrderCode` — BR-vnpost-005) |

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-vnpost-022 | Danh sách đơn cho tạo hàng loạt chỉ gồm đơn bán hàng: đã thanh toán hoàn tất, chưa hủy/đóng, chưa có vận đơn của bất kỳ ĐVVC nào, địa chỉ người nhận ánh xạ được mã VNPost (BR-vnpost-004), đã có đủ cân nặng/kích thước kiện hàng. Đơn không thỏa → hiện disable kèm lý do, không cho chọn. |
| BR-vnpost-023 | Giới hạn tối đa **50 đơn/lần tạo hàng loạt** — an toàn cho việc gọi tuần tự/song song giới hạn nhiều lần `CreateOrder` liên tiếp, tránh timeout toàn bộ lô. Vượt 50 → chặn, báo lỗi yêu cầu bớt số lượng. |
| BR-vnpost-024 | Cấu hình dịch vụ/COD/khai giá/hình thức gửi/thời gian phát/kiểm hàng/hàng dễ vỡ/phương tiện vận chuyển dùng **chung 1 giá trị cho toàn bộ đơn** trong 1 lần tạo hàng loạt, không tùy chỉnh riêng từng đơn. Bật COD hoặc Khai giá chung cho lô → mỗi đơn tự động lấy đúng tổng tiền của chính đơn đó làm số tiền COD/giá trị khai giá. |
| BR-vnpost-025 | Mỗi đơn trong lô gọi `POST /CreateOrder` độc lập (VNPost không có API tạo nhiều đơn 1 lần gọi). Lỗi 1 đơn không chặn/hủy các đơn còn lại. Dùng `saleOrderCode` riêng theo BR-vnpost-005 để chống tạo trùng nếu thử lại đúng đơn đã lỡ thành công trước đó. |

---

### 3.D Ảnh hưởng

| Phạm vi | Tên nghiệp vụ/tab bị ảnh hưởng | Mức độ | Mô tả ảnh hưởng cụ thể |
|---|---|---|---|
| Nội bộ | Cài đặt > Cấu hình vận chuyển (Tích hợp bên thứ 3) | Cao | Bổ sung thẻ/khối "VNPost" cạnh Goship/SPX/GHN/Ahamove đã có — thêm trạng thái Đã/Chưa kết nối, link đăng ký và thao tác Kết nối |
| Nội bộ | Đơn hàng (tạo đơn — tab ĐVVC, danh sách đơn hàng, chi tiết đơn hàng) | Cao | Bổ sung VNPost vào danh sách đơn vị vận chuyển để so sánh phí khi tạo đơn; bổ sung hiển thị trạng thái/mã vận đơn VNPost và popup "Chi tiết vận đơn" trên danh sách và chi tiết đơn |
| Nội bộ | Bán hàng > Thanh toán | Trung bình | Hành động "Thanh toán" khi đơn đã chọn VNPost ở tab ĐVVC sẽ kiêm luôn gửi yêu cầu tạo vận đơn VNPost — cần đảm bảo luồng thanh toán hiện có xử lý thêm bước này mà không chặn các trường hợp không dùng VNPost |
| Nội bộ | Bán hàng > Hóa đơn điện tử | Trung bình | Mục "Mua bảo hiểm hàng hóa" (khai giá) của VNPost yêu cầu liên kết hóa đơn điện tử hợp lệ của đơn bán — quyết định phòng ngừa riêng của EasyPOS, chưa xác nhận VNPost có bắt buộc hay không (BR-vnpost-014) — cần đảm bảo tra cứu/liên kết hóa đơn khả dụng ngay tại bước tạo vận đơn |
| Nội bộ | Cài đặt > Phân quyền | Thấp | Chưa phát hiện cần quyền mới riêng cho VNPost — giả định dùng chung quyền "Cấu hình vận chuyển" đã có cho Goship/SPX/GHN/Ahamove; cần xác nhận lại với BA/PM phụ trách phân quyền |
| Nội bộ | Đơn hàng > Hủy đơn/Sửa thông tin giao hàng | Trung bình | Bổ sung xử lý cho VNPost vào thao tác "Hủy"/"Sửa thông tin giao hàng" đã có — cần thêm trạng thái trung gian "Đang chờ VNPost xác nhận" (chỉ phát sinh khi `Type="02"`) và tác vụ polling nền tương ứng (FR-05, FR-07) |
| Nội bộ | Đơn hoàn vận chuyển / Kho / Hóa đơn điều chỉnh | Trung bình | Bổ sung VNPost vào màn "Đơn hoàn vận chuyển" đã có (dùng chung logic kho/hóa đơn với SPX/GHN/Ahamove) — modal "Xác nhận nhận hàng" của VNPost hiển thị toàn bộ sản phẩm đơn gốc thay vì lọc trước, do thiếu field tương đương `PartialReturnCode` (FR-06) |
| Nội bộ | Đơn hàng > Danh sách đơn hàng | Trung bình | Bổ sung nút "Tạo vận đơn hàng loạt" khi lọc đơn vị vận chuyển VNPost (FR-09) — màn mới, không ảnh hưởng luồng tạo đơn 1-1 hiện có (FR-02) |
| Nội bộ | Báo cáo > Đối soát vận chuyển | Trung bình | Bổ sung VNPost vào màn Danh sách phiếu đối soát hiện có — dùng field `paymentStatus` để tự động tính Khớp/Lệch giống GHN (FR-08) |

## 4. Yêu cầu phi chức năng

> Theo file đảm bảo yêu cầu hiệu năng, bảo mật chung của dự án.

## Open Questions

**Phát hiện mới quan trọng, nên hỏi trước khi golive (2026-10-28):**

- [ ] **VNPost có API/field nào xác định chính xác sản phẩm/số lượng hoàn khi "Đã trả hàng 1 phần" (mã 20) không?** Tài liệu UAT chỉ có tên trạng thái, không có field tương đương `PartialReturnCode` của GHN. V1 xử lý an toàn (hiện toàn bộ sản phẩm đơn gốc — BR-vnpost-020), nhưng nếu VNPost có API riêng thì nên dùng để lọc trước danh sách, giảm sai sót thao tác thủ công.

- [ ] **Công thức/tỷ lệ tính phí thu hộ COD theo từng loại dịch vụ là gì?** Xác nhận có phát sinh phí riêng khi chọn COD (response mẫu `ServicesCharge` cho thấy COD 200.000đ phát sinh phí 13.000đ), nhưng không có công thức/tỷ lệ nào được công bố — không cần để vận hành (đã gọi API lấy phí thật), nhưng nên biết để tư vấn chi phí ước tính cho shop.

- [ ] **Chọn phương tiện vận chuyển (`vehicle`: Đường bộ/Đường hàng không) có áp dụng được cho tài khoản Khách hàng tự đăng ký (không ký hợp đồng) không?** Công cụ ước tính cước phí công khai của VNPost cho khách lẻ không có mục này — nghi ngờ chỉ tài khoản đã ký hợp đồng mới chọn được. Nếu đúng vậy, cần quay lại hardcode "BO" cho mô hình Khách hàng.

- [ ] **Ai trả cước vận chuyển?** VNPost không có field nào tương đương `payment_type_id` của GHN (Shop trả/Khách trả) trong cả request lẫn response của `CreateOrder` (đã rà soát toàn bộ field, không sót). Cần hỏi VNPost cước vận chuyển có luôn tính vào tài khoản/hợp đồng của shop tạo đơn hay không.

- [ ] **Khai giá (`GTG008`) có thực sự bắt buộc đi kèm hóa đơn hàng hóa không?** Phát hiện 2026-10-29: câu "khai giá có kèm theo hóa đơn" trước đây ghi trong BR-vnpost-014 không có nguồn — rà soát lại không thấy ở tài liệu/API VNPost nào. `GTG008` (Khai giá) và `GTG015` (Hóa đơn) thực chất là 2 mã dịch vụ cộng thêm độc lập. EasyPOS v1 tạm giữ hành vi chặn (yêu cầu hóa đơn khi khai giá) như biện pháp phòng ngừa riêng, cần hỏi thẳng VNPost xác nhận có bắt buộc không.

- [ ] **Mã trạng thái 28 ("Đã trả phí ship") và 29 ("Đã trả phí hủy đơn hàng") nghĩa thực tế là gì?** Phát hiện 2026-11-04 khi đọc lại trang "Danh mục trạng thái đơn hàng" (trước đây bị sót) — 2 mã này tồn tại thật nhưng không rõ là trạng thái độc lập hay chỉ là flag phụ đi kèm trạng thái khác (vd đơn đã huỷ và đã trả phí huỷ cùng lúc). V1 tạm không ép vào nhóm nào (hiển thị nguyên văn), cần hỏi lại VNPost. Cũng cần xác nhận lại mã 23 "Giao hàng thành công 1 phần" có phải tín hiệu bù cho khoảng trống `PartialReturnCode` đã nêu ở FR-06 không.

- [ ] **Điều kiện cấp Username/Password/Mã KH CMS — có bắt buộc ký hợp đồng không?** Tài liệu VNPost tự mâu thuẫn: field `customerCode` (trang Xác thực token) mô tả "do VNPost cấp khi shop **ký hợp đồng**", nhưng điều kiện ràng buộc của `CreateOrder` lại ghi "Khách hàng: có tài khoản còn hiệu lực trên MyVNPost, **không bắt buộc ký hợp đồng**". Ảnh hưởng trực tiếp FR-01: nếu bắt buộc hợp đồng, luồng "Đăng ký tại đây" (tự đăng ký online) không đủ để shop dùng được API ngay.
- [x] ~~EasyPOS có thể trở thành Đối tác (Partner) chính thức của VNPost không?~~ — **Đã xác nhận với VNPost (2026-10-28): được**, sau khi EasyPOS ký hợp đồng và hoàn tất tích hợp, EasyPOS sẽ xuất hiện trong "Cấu hình đối tác" trên tài khoản VNPost của khách hàng (giống MISA eShop) — khi đó không cần shop tự cấu hình Webhook thủ công nữa. Đây là hướng nâng cấp v2, ngoài phạm vi v1 (cần EasyPOS ký hợp đồng đối tác trước — quyết định kinh doanh, không phải việc BA). V1 giữ nguyên mô hình Khách hàng + hướng dẫn cấu hình Webhook thủ công (FR-01, BR-vnpost-016).
- [ ] **Có API hoặc cách nào để EasyPOS kiểm tra 1 shop đã cấu hình đúng Webhook URL chưa không?** Nếu không có, cần phương án khác để phát hiện sớm shop "tưởng đã bật nhưng chưa bật".

- [x] ~~Luồng kết nối trong thiết kế Figma có phải mô hình Đối tác (Partner) không, có khác FR-01 (Khách hàng) đang làm không?~~ — Đã đọc trực tiếp file Figma "14. Đơn vị vận chuyển (VNPost)" (node `11137:173747`, 2026-10-29): Figma không thiết kế luồng Đối tác nào cho VNPost — modal kết nối đúng là mô hình Khách hàng, field khớp FR-01 (Tên đăng nhập*, Mật khẩu*, Mã khách hàng CMS*, Mã hợp đồng không bắt buộc). Cụm "Đối tác trung gian"/"Đối tác trực tiếp" trong Figma chỉ là cách EasyPOS tự phân nhóm ĐVVC trong danh sách chọn vận chuyển (trung gian = Goship; trực tiếp = GHN/SPX/Viettel Post/Ahamove/Vietnam Post/...), không liên quan mô hình Khách hàng/Đối tác của VNPost. **Không cần sửa SRS theo hướng Đối tác.** Phát hiện thêm 4 điểm cần báo bạn thiết kế sửa lại Figma (không phải gap BA): (1) mô tả modal còn copy nguyên "Nhập số điện thoại chủ shop để lấy mã OTP" từ GHN — VNPost không có bước OTP; (2) field "Mã hợp đồng" gắn dấu bắt buộc `*` dù hint ghi "Nhập nếu có" (mâu thuẫn BR-vnpost-002 — field không bắt buộc); (3) thừa 1 nút placeholder "Button" giữa Hủy/Kết nối; (4) thiếu bước hiển thị + copy Webhook URL sau kết nối thành công (FR-01 bước 7/BR-vnpost-016) — câu "Hệ thống sẽ tự động đồng bộ..." trong màn thành công dễ gây hiểu nhầm nếu shop chưa tự cấu hình Webhook thủ công.

✅ Ngoài các điểm trên, không còn Open Question nào chặn tiến độ cho phạm vi FR-01–FR-08.
