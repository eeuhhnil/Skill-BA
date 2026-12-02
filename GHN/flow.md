# Luồng giải pháp nghiệp vụ — Tích hợp GHN (Giao Hàng Nhanh)

## 1. Mục tiêu
Tích hợp GHN vào EasyPOS giúp chủ shop có thể:
- kết nối tài khoản GHN / shop GHN với EPos
- cấu hình mặc định vận chuyển GHN
- tạo đơn giao hàng nhanh từ đơn bán hàng trong EPos
- theo dõi trạng thái vận chuyển, xử lý hủy / hoàn trả và đối soát COD

Mục tiêu chính là cho phép nhân viên bán hàng thao tác như với các đơn vị vận chuyển hiện có, nhưng theo đúng logic nghiệp vụ của GHN affiliate / OTP.

---

## 2. Luồng nghiệp vụ chính

### FR-01 — Kết nối tài khoản GHN
1. Vào “Cấu hình vận chuyển” → thẻ “GHN” hiển thị “Chưa kết nối” → bấm “Kết nối”.
2. Nhập số điện thoại chủ shop → bấm “Lấy OTP”.
   - Số điện thoại trống hoặc sai định dạng → báo lỗi, không gọi API.
   - Số chưa đăng ký tài khoản GHN → GHN trả lỗi, báo người dùng và không chuyển sang bước nhập OTP. Không có bước/API kiểm tra đăng ký riêng được xác nhận; việc kiểm tra diễn ra khi yêu cầu OTP.
   - Hợp lệ → gọi API GHN **Lấy OTP** (`shop/affiliateOTP`). GHN gửi SMS tới số vừa nhập và trả thời hạn OTP (`TTL`, hiện tài liệu là 600 giây); EasyPOS hiển thị ô nhập OTP và đồng hồ đếm ngược theo thời hạn trả về.
3. Chọn “Shop đã có tài khoản GHN chưa?”:
   - Chọn “Chưa có” → chỉ cần nhập mã OTP.
   - Chọn “Đã có” → nhập **Mã shop GHN (shop_id)** và mã OTP; `shop_id` bắt buộc. Nếu để trống → báo lỗi tại trường, không cho xác nhận.
4. Bấm “Xác nhận” → GHN kiểm tra OTP còn hiệu lực và chưa được sử dụng, sau đó xử lý theo lựa chọn ở bước 3:
   - “Chưa có” → gọi API GHN **Tạo shop bằng OTP** (`shop/affiliateCreate`); GHN tạo shop thuộc chủ shop và tự thêm tài khoản đối tác EasyPOS làm nhân viên.
   - “Đã có” → gọi API GHN **Thêm nhân viên vào shop bằng OTP** (`shop/affiliateCreateWithShop`); GHN kiểm tra shop tồn tại và số điện thoại chủ shop nhập ở bước 2 thuộc `shop_id`.
5. Kết quả:
   - OTP sai, hết hạn hoặc đã dùng → báo lỗi, giữ nguyên màn hình và cho lấy OTP lại.
   - Với lựa chọn “Đã có”, số điện thoại không phải chủ shop của `shop_id` → GHN từ chối; báo lỗi và giữ màn hình để sửa thông tin.
   - Tài khoản EasyPOS đã là nhân viên của shop → báo shop đã kết nối, hiển thị trạng thái “Đã kết nối” và không tạo kết nối trùng.
   - GHN xác nhận thành công → lưu `shop_id` và trạng thái kết nối, chuyển thẻ sang “Đã kết nối”, đóng modal.
   - GHN trả lỗi khác hoặc kết quả chưa rõ → giữ modal và dữ liệu đã nhập; không tự gửi lại thao tác có thể tạo shop/thêm nhân viên trùng. Cho phép thử lại sau khi xác định kết quả.
6. Trong lúc OTP còn hiệu lực, bấm “Gửi lại OTP” → gọi lại API GHN **Lấy OTP** (`shop/affiliateOTP`); áp dụng giới hạn số lần và khoảng cách giữa các lần gửi (giá trị TBD). Khi GHN cấp TTL mới, khởi động lại đồng hồ theo TTL đó. Nếu GHN từ chối do vượt giới hạn hoặc không gửi được SMS → giữ nguyên màn và OTP hiện tại đến khi hết hạn, hiển thị thời điểm có thể gửi lại nếu GHN trả thông tin; không gửi lặp liên tục.
7. Bấm ✕ / “Hủy” trước khi xác nhận thành công → đóng modal, không lưu kết nối. OTP đã lấy vẫn còn hiệu lực tại GHN đến khi hết hạn; EasyPOS không cần gọi API hủy OTP.
8. Ngắt kết nối từ thẻ “Đã kết nối” → yêu cầu xác nhận thao tác, sau đó EasyPOS chuyển trạng thái về “Chưa kết nối”; các đơn GHN đã tạo trước đó vẫn giữ mã vận đơn, trạng thái và lịch sử. Nếu người dùng hủy xác nhận thì giữ nguyên kết nối.

---

### FR-02 — Thiết lập mặc định vận chuyển GHN
1. Sau khi kết nối thành công, người quản lý vào màn “Thiết lập vận chuyển / Thiết lập mặc định”.
2. Màn hình hiển thị khối GHN bên cạnh các đơn vị vận chuyển hiện có.
3. Người quản lý chọn địa chỉ lấy hàng mặc định, cấu hình dịch vụ mặc định và người trả phí mặc định. Nếu danh mục địa chỉ được tải từ GHN, dùng API **Lấy tỉnh/thành** (`master-data/province`), **Lấy quận/huyện** (`master-data/district`) và **Lấy phường/xã** (`master-data/ward`). Nếu danh sách không tải được hoặc chưa có địa chỉ/dịch vụ phù hợp → báo lỗi tại trường tương ứng, cho tải lại hoặc chọn phương án khác; không lưu cấu hình thiếu bắt buộc.
4. Người quản lý bấm “Lưu” → EasyPOS kiểm tra các giá trị bắt buộc rồi lưu cấu hình nội bộ; bước này không gọi API GHN. Nếu lưu thất bại → giữ nguyên giá trị đang nhập và cấu hình cũ, báo lỗi để thử lại. Cấu hình chỉ áp dụng cho đơn GHN tạo sau, không thay đổi đơn đã tạo trước đó.
5. Nhân viên bán hàng mở màn tạo đơn → mặc định được điền sẵn; không phải nhập lại nhưng vẫn có thể sửa riêng cho đơn hiện tại. Nếu GHN đã ngắt kết nối → không cho tạo đơn mới, hiển thị trạng thái và hướng dẫn kết nối lại; không ảnh hưởng các đơn GHN đã tạo.

---

### FR-03 — Tạo đơn vận chuyển GHN từ đơn bán hàng
1. Nhân viên bán hàng mở đơn hàng cần giao. Nếu đơn đã hủy/đóng hoặc đã có vận đơn GHN → không tạo vận đơn mới; mở vận đơn hiện có nếu có, hoặc báo đơn không đủ điều kiện.
2. Nhân viên bán hàng nhập địa chỉ người nhận, số điện thoại và thông tin kiện hàng ở màn “Chi tiết đơn hàng”, sau đó mở tab “ĐVVC”. Thao tác so sánh phí giữa các đơn vị hiện có được giữ nguyên; EasyPOS bổ sung GHN vào danh sách cùng Goship/SPX.
3. Khi tải danh sách/kiểm tra khả năng giao, EasyPOS gọi API GHN **Tính phí vận chuyển** (`shipping-order/fee`, tài liệu chức năng `order/calculate-fee`) với địa chỉ, kiện hàng và cấu hình liên quan; hiển thị phí GHN bên cạnh các đơn vị khác.
   - GHN phục vụ địa chỉ và trả phí → hiển thị số phí, cho phép nhân viên bán hàng chọn GHN.
   - GHN không phục vụ địa chỉ hoặc API trả lỗi → hiển thị “Không khả dụng”/lý do theo cơ chế tab ĐVVC hiện có; không dùng lại mức phí cũ.
   - Không nhận được kết quả tính phí → giữ dữ liệu, báo chưa tính được phí và cho thử lại; chưa cho tiếp tục tạo đơn với GHN.
4. Nhân viên bán hàng chọn GHN → hiển thị khối trường riêng của GHN theo cách trình bày của các đơn vị vận chuyển hiện có:
   - **Thu hộ (COD):** chọn có/không; nếu có, nhập số tiền thu hộ, tối đa 50.000.000đ.
   - **Bảo hiểm hàng hóa:** chọn có/không; nếu có, nhập giá trị khai báo, tối đa 5.000.000đ. Giá trị khai báo làm thay đổi phí bảo hiểm.
   - **Hình thức kiểm hàng:** Không cho xem hàng / Cho xem không thử / Cho xem và thử hàng.
   - **Phương thức gửi hàng:** GHN đến lấy tại shop (mặc định) hoặc gửi tại bưu cục GHN; khi chọn bưu cục thì chọn địa điểm gửi cụ thể.
   - **Mã giảm giá GHN** nếu có và **ghi chú cho tài xế** nếu cần.
   - Gói dịch vụ do hệ thống tự xác định theo cân nặng (dưới 20kg / từ 20kg trở lên); nhân viên bán hàng không chọn tốc độ “Nhanh/Tiêu chuẩn”.
   - Số điện thoại người nhận, địa chỉ, cân nặng/kích thước hoặc COD không hợp lệ/vượt giới hạn GHN → báo lỗi tại trường tương ứng, giữ dữ liệu và chưa cho tạo vận đơn.
5. Mỗi khi nhân viên bán hàng thay đổi COD hoặc bật/tắt/thay đổi giá trị bảo hiểm → gọi lại API GHN **Tính phí vận chuyển** (`shipping-order/fee`) và cập nhật phí dự kiến. Phí không tính được hoặc địa chỉ/dịch vụ không khả dụng → hiển thị lỗi tại phần phí, giữ dữ liệu đã nhập và khóa thao tác tiếp tục cho đến khi có phí hợp lệ.
6. Nhân viên bán hàng kiểm tra thông tin người gửi/nhận, kiện hàng, COD, bảo hiểm, hình thức kiểm hàng, phương thức gửi, người trả phí và phí GHN hiện tại rồi bấm “Tạo vận đơn”.
7. Hệ thống gọi API GHN **Tạo đơn hàng** (`shipping-order/create`, tài liệu chức năng `order/create`).
   - GHN trả lỗi kiểm tra dữ liệu → chỉ rõ trường/địa chỉ cần sửa, giữ dữ liệu trên form.
   - GHN xác nhận tạo thành công → lưu mã vận đơn GHN và phí trả về; đơn EasyPOS chuyển sang “Chờ lấy hàng”.
   - Mất kết nối/timeout hoặc EasyPOS không lưu được kết quả sau khi GHN tạo → giữ đơn ở trạng thái “Đang xác minh”, không gọi tạo đơn lần nữa; đối chiếu mã đơn riêng với GHN trước khi cho thử lại để tránh vận đơn trùng.
   - GHN từ chối tạo do kết nối hết hiệu lực hoặc cấu hình shop không còn hợp lệ → báo cần kết nối/cấu hình lại; giữ nguyên đơn bán, không tạo vận đơn.

---

### FR-04 — In vận đơn GHN
1. Sau khi tạo đơn thành công, nhân viên bán hàng chọn “In vận đơn”.
2. EasyPOS lấy/in nhãn theo API in vận đơn GHN (nhóm API **A5 / tạo token in và in nhãn**); cần chốt chính xác endpoint và định dạng nhãn theo tài liệu GHN đang áp dụng trước khi triển khai.
3. Nhân viên bán hàng chọn in trực tiếp hoặc tải PDF nếu định dạng GHN trả về được hỗ trợ.
4. GHN không trả được nhãn, file tải lỗi hoặc máy in lỗi → báo lỗi, không đổi trạng thái vận chuyển và không tạo vận đơn mới; cho phép tải/in lại sau.
5. In thành công → EasyPOS ghi nhận đã in; cho phép in lại mà không tạo vận đơn mới.

---

### FR-05 — Xem chi tiết vận đơn
Theo dõi vận chuyển của đơn hàng được thực hiện tại màn “Chi tiết vận đơn”. Màn hình gồm hai tab:
- **Thông tin vận đơn**
- **Lịch sử giao hàng**

**Thông tin vận đơn**

| Nhóm | Thông tin hiển thị | Nguồn / ghi chú |
|---|---|---|
| Chung | Mã vận đơn | `order_code` |
| Chung | Đơn vị vận chuyển | GHN |
| Chung | Trạng thái | Trạng thái GHN, ánh xạ vào nhóm Giao đi / Ngoại lệ / Hoàn trả / Hủy |
| Chung | Ngày tạo | EasyPOS ghi nhận khi tạo vận đơn thành công |
| Chung | Ngày giao dự kiến | `expected_delivery_time` |
| Chung | Mã đơn nội bộ | `client_order_code` |
| Chung | Hình thức kiểm hàng | `required_note`: Không cho xem / Cho xem không thử / Cho xem và thử |
| Chung | Phương thức gửi hàng | `pick_station_id`: GHN đến lấy tại shop hoặc gửi tại bưu cục |
| Người gửi / nhận | Tên, số điện thoại, địa chỉ | `from_name`, `from_phone`, `from_address`, `to_name`, `to_phone`, `to_address` |
| Chi phí | Tổng phí, phí dịch vụ, bảo hiểm, COD, bưu cục, phụ phí vùng xa, voucher, phí hoàn | `total`, `service_fee`, `insurance_fee`, `cod_fee`, `pick_station_fee`, `pick_remote_areas_fee`, `deliver_remote_areas_fee`, `coupon_value`, `return` / `r2s_fee` |
| Chi phí | Người trả cước | `payment_type_id`: Shop / Người nhận |
| Kiện hàng | Cân nặng, kích thước, mô tả | `weight`, `length`, `width`, `height`, `content` |
| Thanh toán | Tiền COD / tiền thu khi giao thất bại | `cod_amount`, `cod_failed_amount` |

**Lịch sử giao hàng**

Hiển thị timeline từ các lần GHN cập nhật trạng thái qua **Webhook / Callback trạng thái đơn**, kèm thời điểm tương ứng. Timeline được dựng từ chuỗi cập nhật đã nhận, không phải một trường trạng thái tĩnh.

GHN gửi callback khi trạng thái đơn thay đổi; nhân viên bán hàng không cần thao tác đồng bộ:
- Callback khớp mã vận đơn/đơn nội bộ → cập nhật trạng thái hiện tại và thêm vào lịch sử.
- Callback lặp lại → không tạo dòng lịch sử trùng.
- Callback không khớp đơn hoặc không hợp lệ → không cập nhật nhầm đơn, ghi nhận để kiểm tra.
- Callback đến sai thứ tự hoặc cũ hơn trạng thái hiện tại → không làm lùi trạng thái đơn; vẫn giữ lịch sử cập nhật.
- Callback không đến/đến trễ → giữ trạng thái gần nhất trên EasyPOS, hiển thị thời điểm cập nhật cuối; không tự suy đoán trạng thái mới.

Trạng thái hiển thị được gom theo nhóm nghiệp vụ:
- **Giao đi** → theo dõi bình thường, không cảnh báo; khi trạng thái là giao thành công thì đưa dữ liệu COD vào đối soát FR-08 nếu đơn có COD.
- **Ngoại lệ** (`delivery_fail`, `exception`, `lost`, `damage`, `scrap`) → cảnh báo nhân viên bán hàng/chủ shop, hiển thị lý do GHN gửi kèm nếu có.
- **Hoàn trả** → đơn tự xuất hiện trong tab “Đơn hoàn vận chuyển” theo FR-07.
- **Hủy** (`cancel`) → đóng luồng giao, không tiếp tục tracking nhưng vẫn giữ thông tin và lịch sử để tra cứu.
- Trạng thái GHN chưa có trong bảng ánh xạ → hiển thị trạng thái GHN nhận được, không tự xếp nhầm vào Ngoại lệ, Hoàn trả hoặc Hủy.

Chi tiết vận đơn được tổng hợp từ thông tin EasyPOS lưu khi tạo đơn, dữ liệu phí và chuỗi callback GHN. Chưa xác nhận API GHN riêng để lấy chi tiết đơn; không gọi API detail trong luồng này.

---

### FR-06 — Xử lý ngoại lệ, hủy đơn và hoàn hàng
1. Nếu đơn gặp sự cố như giao thất bại, hàng hư hỏng, thất lạc, hủy vận chuyển do khách không nhận hàng, hệ thống hiển thị cảnh báo và ghi nhận lý do nếu GHN cung cấp.
2. Nhân viên bán hàng bấm “Hủy vận đơn” khi đơn còn ở trạng thái GHN cho phép hủy (chưa bàn giao/lấy hàng theo quy tắc GHN) → EasyPOS mở xác nhận hủy để tránh thao tác nhầm; nếu nhân viên chọn tiếp tục thì mới gửi yêu cầu hủy.
   - Còn được phép hủy → EasyPOS gọi API GHN **Hủy đơn** (`switch-status/cancel`). Chỉ khi GHN xác nhận thành công mới chuyển đơn sang “Đã hủy”.
   - GHN từ chối do đơn đã được lấy/bàn giao hoặc không còn ở trạng thái cho phép → giữ trạng thái hiện tại, báo lý do và hướng dẫn người phụ trách vận chuyển liên hệ GHN; không tự đánh dấu hủy.
   - Lỗi/timeout, chưa rõ kết quả → giữ trạng thái hiện tại và đối chiếu với trạng thái GHN trước khi thử lại.
   - Nhân viên đóng/bỏ qua xác nhận hủy → không gọi API GHN, giữ nguyên vận đơn và trạng thái.
3. Khi đơn giao thất bại hoặc khách từ chối nhận, nhân viên bán hàng theo dõi hướng xử lý do GHN quyết định. Nếu GHN chuyển đơn sang hoàn, EasyPOS nhận cập nhật qua **Webhook / Callback trạng thái đơn**; không tạo một vận đơn hoàn mới bằng tay.
4. Khi đơn đã hủy hoặc kết thúc giao/hoàn, ngừng các thao tác không còn hợp lệ nhưng vẫn giữ lịch sử đơn và trạng thái để tra cứu. Nếu nhân viên gửi nhiều yêu cầu hủy liên tiếp → chỉ xử lý một yêu cầu đang chờ, không tạo nhiều thao tác hủy.

---

### FR-07 / 3.12 — Hoàn trả hàng
#### 3.12.1. Phạm vi xử lý đơn hoàn vận chuyển
1. EasyPOS xử lý đơn GHN khi GHN cập nhật trạng thái thuộc nhóm đang hoàn, hoàn thất bại hoặc đã hoàn; nhận trạng thái qua **Webhook / Callback trạng thái đơn** và ánh xạ sang trạng thái hiển thị trên EasyPOS. Việc phân nhóm trạng thái và xử lý đơn hoàn thực hiện tương tự SPX, dùng mã trạng thái GHN tương ứng.
2. Trường hợp khách đã nhận hàng thành công rồi mới yêu cầu trả sau nằm ngoài luồng đơn hoàn vận chuyển GHN; xử lý theo nghiệp vụ đổi/trả hàng tại cửa hàng đang có, tương tự phạm vi loại trừ của SPX.
3. Khi GHN báo hoàn thất bại → hiển thị trạng thái/lý do và giữ trong danh sách cần theo dõi; không cho xác nhận đã nhận hàng.
4. Khi đơn chuyển sang trạng thái hoàn, EasyPOS tự tạo đơn Trả hàng gắn với đơn bán hàng và vận đơn GHN gốc; ghi nhận vận đơn hoàn, trạng thái hoàn và danh sách sản phẩm hoàn theo dữ liệu GHN. Phân biệt “Hoàn một phần/Hoàn toàn bộ” bằng cách đối chiếu sản phẩm hoàn với đơn gốc. Cách tạo và liên kết đơn Trả hàng xử lý tương tự SPX.

#### 3.12.2. UC-01 — Xem danh sách và chi tiết đơn hoàn vận chuyển
1. Nhân viên vào màn “Đơn hoàn vận chuyển” → mặc định mở tab “Cần xử lý”, sắp xếp đơn mới nhất đến cũ nhất. Tổ chức danh sách/tab và mở chi tiết xử lý tương tự SPX.
2. Người dùng có thể chuyển giữa tab “Cần xử lý” và “Đã xử lý”; lọc theo khoảng ngày (mặc định 7 ngày gần nhất), tìm theo mã đơn EasyPOS hoặc mã vận đơn GHN, bấm tìm kiếm, phân trang và xem tổng số kết quả. Không có đơn khớp bộ lọc → hiển thị trạng thái danh sách trống; lỗi tải danh sách → giữ bộ lọc, báo lỗi và cho tải lại.
3. Danh sách hiển thị đơn hàng gốc, mã vận đơn gốc, mã vận đơn hoàn, khách hàng, đơn vị vận chuyển GHN, hình thức hoàn (một phần/toàn bộ), trạng thái đơn hoàn, giá trị đơn hoàn và thao tác xem chi tiết. Cách tổ chức danh sách, tab, bộ lọc và phân trang xử lý tương tự SPX.
4. Khi mở chi tiết, hiển thị thông tin đơn gốc và đơn hoàn, trạng thái/lịch sử hoàn, lý do hoàn, COD, phí giao/phí hoàn và danh sách sản phẩm hoàn. Bố cục và cách xem chi tiết xử lý tương tự SPX.
5. Nút “Xác nhận hàng hoàn” chỉ hiển thị khi GHN đã báo hàng hoàn về người gửi, đơn chưa được xử lý và điều kiện hóa đơn cho phép. Với đơn đã liên kết hóa đơn điện tử nhưng hóa đơn chưa hợp lệ/chưa phát hành/đang kiểm tra, vẫn hiển thị trong danh sách nhưng chỉ có cảnh báo; chưa cho xác nhận, xử lý tương tự SPX.

#### 3.12.3. UC-02 — Xác nhận nhận hàng hoàn
1. Nhân viên bấm “Xác nhận hàng hoàn” từ danh sách hoặc popup chi tiết → EasyPOS mở modal xác nhận, không gọi API GHN. Chỉ thực hiện sau khi hàng thực tế đã về tới cửa hàng; trạng thái webhook một mình không làm tăng tồn kho hoặc phát sinh chứng từ, xử lý tương tự SPX.
2. Modal hiển thị kho nhận hàng (mặc định “Cửa hàng chính”), danh sách sản phẩm và SL nhận theo đơn hoàn đã được EasyPOS tạo từ dữ liệu GHN và đơn gốc; cách hiển thị/đối chiếu sản phẩm xử lý tương tự SPX.
3. Với từng sản phẩm, nhân viên nhập “SL nhập kho”, mặc định bằng SL nhận và giới hạn từ 0 đến SL nhận. Phần chênh lệch `SL nhận - SL nhập kho` tự hiển thị ở khối hàng lỗi/hỏng; yêu cầu nhập lý do cho từng dòng có chênh lệch. Modal có nút “Hủy” để đóng mà không thay đổi dữ liệu và nút “Xác nhận” để ghi nhận.
4. Nếu đơn đã liên kết hóa đơn điện tử:
   - Hóa đơn chưa hợp lệ/chưa phát hành/đang kiểm tra → không cho mở/xác nhận modal; hiển thị cảnh báo trong danh sách và chờ hóa đơn hợp lệ, xử lý tương tự SPX.
   - Hóa đơn hợp lệ → nhân viên kiểm tra hàng và xác nhận. EasyPOS tạo đơn trả hàng mới gắn với đơn/vận đơn GHN gốc, chuyển đơn gốc sang “Bị trả hàng”, cộng tồn theo số lượng thực nhập kho, tạo phiếu nhập kho và sinh hóa đơn điều chỉnh theo quy trình hóa đơn hiện có; chuyển hồ sơ hoàn sang tab “Đã xử lý”.
5. **Luồng B — Đơn chưa liên kết hóa đơn điện tử:** nút xác nhận hiển thị ngay khi hàng đã về. Nhân viên kiểm tra hàng tương tự Luồng A; khi xác nhận, EasyPOS tạo đơn trả hàng mới gắn đơn gốc, chuyển đơn gốc sang “Bị trả hàng”, cộng tồn theo số lượng nhập kho, tạo phiếu nhập kho nhưng không sinh hóa đơn điều chỉnh; chuyển hồ sơ hoàn sang tab “Đã xử lý”. Nếu hóa đơn đã phát hành ngoài EasyPOS nhưng chưa liên kết, xử lý phần hóa đơn theo quy trình liên kết hiện có; không tự tạo hóa đơn điều chỉnh khi chưa xác định được hóa đơn gốc.
   - Nếu đơn chưa liên kết khi mở modal nhưng được liên kết hóa đơn điện tử trước khi bấm “Xác nhận” → kiểm tra lại trạng thái hóa đơn tại thời điểm xác nhận; nếu hóa đơn hợp lệ thì xử lý theo Luồng A, nếu chưa hợp lệ thì không hoàn tất xác nhận và giữ đơn ở “Cần xử lý”.
6. Khi có sản phẩm lỗi/hỏng/thiếu, EasyPOS nhập kho theo toàn bộ SL nhận, sau đó tạo phiếu xuất kho riêng cho phần chênh lệch `SL nhận - SL nhập kho` và lưu lý do để tra soát. Tồn kho cuối cùng và hóa đơn điều chỉnh (nếu đủ điều kiện) chỉ tính theo SL nhập kho. Cách xử lý tồn và chứng từ kho thực hiện tương tự SPX.
   - Sản phẩm ngừng kinh doanh sau thời điểm bán → vẫn cho ghi nhận hàng hoàn; không chặn xác nhận chỉ vì trạng thái kinh doanh của sản phẩm đã đổi.
   - Sản phẩm thuộc combo/khuyến mãi → giá trị hàng hoàn và hóa đơn điều chỉnh (nếu có) kế thừa giá/phân bổ chiết khấu của đơn gốc, không tính lại theo giá bán lẻ hiện tại; xử lý tương tự SPX.
7. Nếu nhân viên bấm “Hủy” trên modal → đóng modal, không đổi đơn, tồn kho, hóa đơn hay chứng từ. Nếu xác nhận thành công → cập nhật người xác nhận/thời điểm, thông báo hoàn tất và chuyển hồ sơ sang “Đã xử lý”.
8. Trước khi tạo đơn trả hàng/chứng từ, EasyPOS kiểm tra đơn hoàn GHN đã được xác nhận trước đó chưa; callback trùng hoặc thao tác xác nhận lặp không được tạo trùng đơn trả hàng, tăng tồn kho, phiếu kho hay hóa đơn.
   - Nếu tạo chứng từ kho thành công nhưng tạo hóa đơn điều chỉnh thất bại → ghi nhận riêng phần đã hoàn tất, giữ hồ sơ ở trạng thái “Chờ xử lý hóa đơn”; lần thử lại chỉ tiếp tục hóa đơn, không cộng tồn/tạo phiếu kho lần nữa.
   - Nếu tạo chứng từ kho thất bại → không chuyển hồ sơ sang “Đã xử lý”; giữ đơn ở “Cần xử lý” để thử lại, không ghi nhận đã nhận hàng hoàn hoàn tất.

#### 3.12.4. Tương tác GHN liên quan đến hoàn trả
1. GHN cập nhật trạng thái và lý do hoàn qua **Webhook / Callback trạng thái đơn**; dùng thông tin callback để đưa đơn vào danh sách và cập nhật lịch sử.
2. Callback đến trễ hoặc lặp lại → EasyPOS giữ trạng thái gần nhất, cập nhật lịch sử và không tạo trùng đơn Trả hàng/chứng từ; việc đối chiếu trạng thái và chống trùng xử lý tương tự SPX.
3. Phí hoàn được ghi nhận theo dữ liệu GHN trả về để hiển thị và đối soát, xử lý tương tự SPX. Xác nhận nhận hàng, tạo đơn Trả hàng nội bộ, nhập/xuất kho và hóa đơn là các bước xử lý của EasyPOS; không gọi API GHN riêng cho các thao tác này.

---

### FR-08 — Đối soát COD
1. Vào màn “Báo cáo / Đối soát vận chuyển”, người dùng lọc theo kênh GHN.
2. EasyPOS chỉ đưa đơn đã nhận trạng thái “Giao thành công” và có COD vào danh sách đối soát; nguồn trạng thái là dữ liệu đơn cùng **Webhook / Callback trạng thái đơn** của GHN. Đơn giao thành công không có COD vẫn được ghi nhận giao thành công nhưng không tạo dòng thu hộ; đơn đang giao, hủy hoặc hoàn không được chốt là COD đã thu.
3. Thông tin cần đối soát gồm:
   - mã đơn nội bộ
   - mã vận đơn GHN
   - tiền thu hộ
   - phí vận chuyển
   - trạng thái chuyển khoản
4. Khi nhận trạng thái giao thành công, EasyPOS đưa đơn vào báo cáo; dữ liệu GHN cập nhật về COD, phí và tình trạng chuyển tiền được ghi vào đúng đơn tương ứng. Nếu chưa có dữ liệu chuyển tiền → giữ trạng thái “Chưa đối soát/Chưa chuyển”, không tự đánh dấu đã thanh toán. Nếu nhận dữ liệu đối soát trùng → không tạo dòng/phiếu trùng; nếu không ghép được dữ liệu với đơn GHN → đưa vào danh sách cần kiểm tra, không tự ghép theo số tiền gần đúng.
5. Kế toán so sánh tiền COD, phí GHN và số tiền thực nhận:
   - Khớp số liệu → xác nhận đối soát, lưu trạng thái đã đối soát.
   - Lệch số liệu hoặc thiếu dữ liệu → đánh dấu chênh lệch/chờ xử lý, hiển thị phần chênh và không chốt đã khớp.
   - Chưa nhận tiền từ GHN → giữ trạng thái chờ chuyển, tiếp tục theo dõi ở kỳ sau.
   - Đơn bị hủy/hoàn hoặc giao thất bại → không tính COD giao thành công; phí hoàn/chi phí phát sinh được ghi riêng nếu có.
   Kế toán xử lý chuyển khoản theo quy trình nội bộ; không đánh dấu GHN đã chuyển tiền khi chưa có dữ liệu xác nhận.
