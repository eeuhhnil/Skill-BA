# Luồng giải pháp nghiệp vụ — Tích hợp GHN (Giao Hàng Nhanh)

## 1. Mục tiêu
Tích hợp GHN vào EasyPOS giúp chủ shop có thể:
- kết nối tài khoản GHN/Shop GHN với EPos
- cấu hình mặc định vận chuyển GHN
- tạo đơn giao hàng nhanh từ đơn bán hàng trong EPos
- theo dõi trạng thái vận chuyển, xử lý hủy/hoàn trả và đối soát COD

Mục tiêu chính là cho phép seller thao tác giống như với các nhà vận chuyển hiện có, nhưng với quy trình phù hợp với GHN và theo đúng logic của GHN affiliate/OTP.

---

## 2. Phạm vi nghiệp vụ

### 2.1 Người tham gia
- Chủ shop / người quản lý vận chuyển
- Seller / nhân viên bán hàng
- Kế toán / đối soát COD
- Hệ thống EPos
- GHN

### 2.2 Phạm vi bao phủ
- Kết nối GHN qua OTP
- Tạo shop mới hoặc gắn EPos vào shop GHN hiện có
- Thiết lập mặc định vận chuyển GHN
- Tạo vận đơn GHN từ đơn bán hàng
- Theo dõi trạng thái và lịch sử đơn
- Hủy đơn, xử lý hoàn trả và báo cáo COD

### 2.3 Không bao gồm
- Chi tiết kỹ thuật triển khai API
- Mô tả schema DB, endpoint, payload, header, code lỗi cụ thể
- Thiết kế code hoặc cấu trúc thư viện

---

## 3. Luồng nghiệp vụ chính

### FR-01 — Kết nối tài khoản GHN
1. Từ màn “Cấu hình vận chuyển”, người quản lý chọn GHN và nhấn “Kết nối”.
2. Hệ thống yêu cầu nhập số điện thoại chủ shop.
3. Nếu số điện thoại hợp lệ và đã đăng ký tài khoản GHN, GHN gửi OTP cho chủ shop.
4. Người quản lý nhập OTP để xác thực.
5. Hệ thống hỏi xem shop GHN của chủ shop:
   - đã có sẵn chưa
   - hoặc cần tạo mới
6. Nếu chủ shop chưa có shop GHN, EPos tiến hành gắn kết với GHN bằng cách tạo shop mới cho chủ shop.
7. Nếu chủ shop đã có shop GHN, EPos gắn EPos vào đúng shop đó bằng số điện thoại + shop_id đã xác minh.
8. Nếu xác thực thành công, trạng thái GHN chuyển sang “Đã kết nối”.

#### Điều kiện nghiệp vụ cần xử lý
- Số điện thoại trống hoặc sai định dạng → không cho tiếp tục.
- Số điện thoại chưa đăng ký GHN → báo lỗi và không gửi OTP.
- OTP sai hoặc hết hạn → yêu cầu lấy OTP lại.
- Số điện thoại không thuộc quyền sở hữu shop GHN đang chọn → từ chối kết nối.
- Nếu người dùng/affiliate hiện đã là nhân viên của shop GHN đó → hệ thống xác định là trạng thái đã kết nối, hiển thị thông báo "Đã kết nối" và không tạo bản ghi mới.

---

### FR-02 — Thiết lập mặc định vận chuyển GHN
1. Sau khi kết nối thành công, người quản lý vào màn “Thiết lập vận chuyển / Thiết lập mặc định”.
2. Màn hình hiện thị khối GHN bên cạnh các đơn vị vận chuyển hiện có.
3. Người quản lý chọn địa chỉ lấy hàng mặc định, cấu hình dịch vụ mặc định và người trả phí mặc định.
4. Dữ liệu cấu hình GHN được lưu và áp dụng cho đơn GHN mới.
5. Seller vẫn có thể sửa lại từng đơn ở màn tạo đơn nếu cần tùy trường hợp.

#### Quy tắc nghiệp vụ
- Thiết lập mặc định áp dụng cho đơn GHN mới tạo sau.
- Không làm ảnh hưởng đến đơn GHN đã tạo trước đó.
- Không bắt buộc seller phải nhập lại thông tin nếu mặc định đã được thiết lập.

---

### FR-03 — Tạo đơn vận chuyển GHN từ đơn bán hàng
1. Seller mở đơn hàng cần giao.
2. Tại phần vận chuyển, seller chọn GHN trong danh sách nhà vận chuyển.
3. Hệ thống kiểm tra khả năng giao hàng dựa trên địa chỉ người nhận và khối lượng kiện hàng.
4. Nếu GHN phục vụ địa điểm đó, seller điền các thông tin cần thiết:
   - địa chỉ nhận hàng
   - cân nặng / kích thước
   - COD (nếu có)
   - bảo hiểm hàng hóa (nếu có)
   - hình thức kiểm hàng
   - phương thức lấy hàng/nhận hàng
   - mã giảm giá (nếu có)
   - ghi chú cho tài xế
5. Hệ thống tính lại phí tương ứng khi seller thay đổi thông tin.
6. Seller xác nhận tạo vận đơn GHN.

#### Điều kiện nghiệp vụ
- Nếu địa chỉ không hỗ trợ hoặc đơn hàng không đủ thông tin → không tạo được đơn, giữ nguyên dữ liệu, yêu cầu seller điền lại.
- Nếu mất kết nối giữa lúc tạo đơn và lúc xác nhận → hệ thống phải tránh tạo trùng vận đơn.
- Nếu tạo thành công, đơn được cập nhật trạng thái “Chờ lấy hàng”.

---

### FR-04 — In vận đơn GHN
1. Sau khi tạo đơn thành công, seller có thể chọn “In vận đơn”.
2. Hệ thống sinh file in vận đơn với thông tin người gửi, người nhận, mã vận đơn, mã vạch và nội dung kiện hàng.
3. Seller chọn in trực tiếp hoặc tải PDF để in sau.
4. Nếu máy in lỗi, hệ thống hiển thị cảnh báo và cho phép thử lại sau.
5. Khi in thành công, đơn được đánh dấu là đã in vận đơn và cho phép in lại nhiều lần nếu cần.

---

### FR-05 — Theo dõi trạng thái đơn GHN
1. Mỗi khi GHN cập nhật trạng thái đơn, hệ thống nhận dữ liệu trạng thái và cập nhật vào đơn hàng tương ứng.
2. Seller có thể mở chi tiết đơn GHN để xem:
   - thông tin đơn hàng
   - trạng thái hiện tại
   - lịch sử giao hàng
3. Trạng thái được hiển thị theo nhóm nghiệp vụ:
   - Giao đi
   - Ngoại lệ
   - Hoàn trả
   - Hủy
4. Khi đơn chốt ở trạng thái giao thành công, dữ liệu sẽ được dùng cho đối soát COD.

#### Quy tắc hiển thị nghiệp vụ
- Đơn đang giao bình thường không cần cảnh báo.
- Đơn rơi vào nhóm ngoại lệ cần hiện cảnh báo rõ ràng cho seller / chủ shop.
- Đơn thuộc nhóm hoàn trả tự động xuất hiện ở danh sách đơn hoàn vận chuyển.
- Đơn hủy thì đóng lại và không tiếp tục tracking.

---

### FR-06 — Xử lý ngoại lệ, hủy đơn và hoàn hàng
1. Nếu đơn gặp sự cố như giao thất bại, hàng hư hỏng, thất lạc, hủy vận chuyển do khách không nhận hàng, hệ thống hiển thị cảnh báo và ghi nhận lý do nếu GHN cung cấp.
2. Nếu đơn chưa được GHN lấy hàng, seller được phép hủy vận đơn trong hệ thống.
3. Nếu đơn đã được GHN lấy hàng hoặc đã bắt đầu giao, hệ thống không cho hủy trực tiếp; seller được hướng dẫn liên hệ GHN hỗ trợ hoặc chuyển sang luồng hoàn hàng nếu phù hợp.
4. Nếu đơn thuộc trường hợp giao không thành hoặc khách từ chối nhận hàng, seller có thể khởi tạo luồng hoàn hàng; trạng thái được lưu ở mức “Chờ hoàn trả / Đang hoàn trả” và chuyển sang “Đã hoàn” khi GHN xác nhận hàng đã về nơi.
5. Nếu đơn đã bị hủy hoặc đã hoàn tất, hệ thống dừng tracking và chuyển sang các quy trình liên quan như tồn kho hoặc đóng bút.

#### Xử lý exception chính
- OTP không hợp lệ → yêu cầu lấy lại OTP
- về shop sai → không lưu kết nối
- số điện thoại không thuộc chủ shop hiện tại → từ chối
- hủy đơn sau khi GHN đã lấy hàng → không cho phép qua hệ thống
- hoàn hàng khi đơn chưa có hàng về kho/đã giao xong → hệ thống yêu cầu xác nhận lại trạng thái thực tế
- webhook trạng thái trễ hoặc không đến → đơn giữ trạng thái cũ cho đến khi có dữ liệu đối chiếu mới

---

### FR-07 — Đơn hoàn trả
1. Đơn GHN chuyển sang nhóm trạng thái hoàn trả sẽ tự động xuất hiện trong tab “Đơn hoàn vận chuyển”.
2. Chủ shop xem danh sách đơn hoàn, lý do hoàn và trạng thái hiện tại.
3. Khi hàng thực tế đã được trả về đúng người gửi, chủ shop bấm “Xác nhận nhận hàng”.
4. Sau khi xác nhận, đơn hoàn đóng vòng xử lý và được đưa vào quy trình tồn kho / hạch toán liên quan.

#### Quy tắc nghiệp vụ
- Không cho phép seller tạo đơn hoàn thủ công.
- Logic hoàn trả được kích hoạt theo trạng thái GHN.
- Chỉ khi hàng đã về tới người gửi mới cho xác nhận nhận hàng.

---

### FR-08 — Đối soát COD
1. Vào màn “Báo cáo / Đối soát vận chuyển”, người dùng lọc theo kênh GHN.
2. Hệ thống tổng hợp các đơn đã giao thành công và có COD.
3. Thông tin cần đối soát gồm:
   - mã đơn nội bộ
   - mã vận đơn GHN
   - tiền thu hộ
   - phí vận chuyển
   - trạng thái chuyển khoản
4. Khi đơn đạt trạng thái giao thành công, số liệu được đưa vào báo cáo giao hàng / đối soát COD.
5. Kế toán xác nhận số liệu và thực hiện chuyển khoản theo quy trình nội bộ.

---

## 5. Business rules cần chốt trước khi triển khai
- EPos không được gắn nhầm shop GHN của chủ shop khác.
- OTP phải là OTP mới và chưa dùng.
- Một đơn chỉ được tạo 1 lần với 1 mã vận đơn GHN.
- Chỉ đơn giao thành công mới đưa vào đối soát COD.
- Đơn hoàn trả không tạo mới bằng tay; phải dựa trên trạng thái GHN.
- Nếu trạng thái GHN không cập nhật, hệ thống giữ trạng thái cũ cho đến khi có dữ liệu đối chiếu mới.

---

## 6. Kết luận
Luồng GHN trong EPos nên được mô hình hóa như một quy trình vận chuyển có 3 lớp rõ rệt:
1. Kết nối và xác thực tài khoản GHN
2. Tạo và quản lý đơn vận chuyển GHN trong EPos
3. Theo dõi, xử lý ngoại lệ và đối soát sau khi giao hàng

