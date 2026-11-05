# Luồng giải pháp nghiệp vụ — Tích hợp GHN (Giao Hàng Nhanh)

> Viết lại theo Confluence **"Tích hợp Giao Hàng Nhanh"** (space EP, id 55873982, version 110, lần sửa gần nhất 2026-10-19): https://confluence-sds.softdreams.vn:8090/spaces/EP/pages/55873982/T%C3%ADch+h%E1%BB%A3p+Giao+H%C3%A0ng+Nhanh — thay thế toàn bộ nội dung cũ (bám theo Confluence tới version 101, còn mô tả Token API).

## 1. Mục tiêu

Cho phép chủ shop kết nối trực tiếp tài khoản GHN ngay trong EasyPOS (không cần thao tác ngoài hệ thống), và cho phép nhân viên bán hàng tạo đơn giao hàng qua GHN ngay tại màn Bán hàng — so sánh phí với Goship/SPX Express đang có, theo dõi trạng thái vận chuyển tập trung trong EasyPOS thay vì phải tra cứu chéo trên hệ thống GHN.

Khó khăn hiện tại (chưa có số liệu cụ thể — cần hỏi CSKH/BA phụ trách khách hàng dùng GHN): người dùng phải thao tác trên 2 hệ thống tách biệt cho mỗi đơn gửi GHN (tạo đơn bán trong EasyPOS rồi tự tạo vận đơn thủ công trên GHN), dễ lệch số liệu (địa chỉ, cân nặng, COD) giữa 2 bên, và không theo dõi được trạng thái giao hàng tập trung.

Cơ chế xác thực GHN khác SPX: SPX dùng User ID/Secret Key nhập tay sẵn có, còn GHN dùng cơ chế đối tác (affiliate) xác thực qua OTP — EasyPOS gửi OTP về số điện thoại chủ shop, chủ shop nhập OTP để EasyPOS được cấp quyền tham gia (làm nhân viên) một shop GHN đã có sẵn.

---

## 2. Luồng nghiệp vụ chính

Figma: https://www.figma.com/design/7yOQ1RJx3slIOkZeT2j7sY/EasyPos---KhanhBui---Design?node-id=7526-128639

### FR-01 — Kết nối tài khoản GHN

0. Thẻ "Giao Hàng Nhanh" tại màn Cấu hình vận chuyển (Cài đặt) hiện khối giới thiệu kèm dòng "Trước khi kết nối, bạn cần định danh tài khoản GHN:" + 2 link hỗ trợ (không bắt buộc đọc): "Hướng dẫn định danh tài khoản cá nhân" và "Hướng dẫn định danh tài khoản doanh nghiệp" — dẫn tới bài hướng dẫn chính thức của GHN (Facebook GHN Express).
1. Bấm "Kết nối" ở thẻ GHN → mở modal "Kết nối tài khoản Giao Hàng Nhanh", hiện ô nhập **Số điện thoại chủ shop**.
2. Nhập số điện thoại, bấm "Lấy OTP".
   - Trống → "Vui lòng nhập số điện thoại.", khóa nút. Sai định dạng → "Vui lòng nhập đúng số điện thoại.", khóa nút.
   - Hợp lệ → GHN gửi mã OTP tới số đã nhập, chuyển sang màn nhập OTP.
3. Màn nhập OTP tự hiện: ô **Mã OTP** (label kèm số điện thoại đã che 2 đầu, vd "Mã OTP (đã gửi tới 09xx\*\*\*789)") kèm đồng hồ đếm ngược hết hạn + link "Gửi lại OTP" (cooldown riêng, chưa xác nhận số giây — xem Open Questions); và ô **Mã shop GHN** (bắt buộc, không có lựa chọn "tạo shop mới" — chỉ hỗ trợ shop GHN đã có sẵn; tương ứng trường `shop_id` trong API GHN "Thêm nhân viên bằng OTP" `affiliate/add-staff-by-otp`).
4. Bấm "Gửi lại OTP": đang cooldown → "Bạn vừa gửi mã, vui lòng thử lại sau {X} giây." (số giây cụ thể — xem Open Questions); hết cooldown → GHN gửi mã mới, khởi động lại đồng hồ đếm ngược.
5. Nhập mã OTP và Mã shop GHN, bấm "Kết nối".
   - Thiếu OTP hoặc thiếu Mã shop GHN → báo lỗi tại trường, khóa nút.
   - Đủ dữ liệu → gọi GHN xác thực OTP (`affiliate/add-staff-by-otp`) và kiểm tra Mã shop GHN, gắn kết nối vào đúng shop.
6. Kết quả (đối chiếu đúng mã lỗi GHN trả về):
   - Số điện thoại chưa có tài khoản GHN → "Số điện thoại này chưa đăng ký tài khoản GHN.", dừng ở bước nhập số điện thoại, không gửi OTP.
   - GHN lỗi hệ thống khi gửi OTP → "Không thể gửi mã OTP lúc này. Vui lòng thử lại sau.", giữ màn nhập số điện thoại.
   - Mã OTP sai hoặc hết hạn (GHN trả cùng 1 mã lỗi `OTP_NOT_VALID`, không phân biệt được) → "Mã OTP không đúng hoặc đã hết hạn. Vui lòng kiểm tra lại hoặc gửi lại mã mới.", giữ màn và dữ liệu đã nhập.
   - Mã shop GHN không tồn tại (`Shop khong ton tai`) → "Mã shop GHN không tồn tại. Vui lòng kiểm tra lại."
   - Số điện thoại không thuộc shop theo Mã shop GHN đã nhập (`CLIENT_NOT_BELONG_OF_SHOP`) → "Số điện thoại không thuộc shop này. Vui lòng kiểm tra lại Mã shop GHN."
   - Shop đã được kết nối với EasyPOS trước đó (`CLIENT_HAVE_EXISTED`) → "Shop này đã được kết nối với EasyPOS.", hiển thị trạng thái "Đã kết nối", không tạo kết nối trùng.
   - GHN xác nhận thành công → "Kết nối Giao Hàng Nhanh thành công!"; lưu thông tin kết nối (số điện thoại + mã shop GHN) và trạng thái, thẻ GHN chuyển sang "Đã kết nối", đóng modal.
   - GHN trả lỗi khác hoặc kết quả chưa rõ → "Không thể kết nối lúc này. Vui lòng thử lại sau.", giữ modal và dữ liệu đã nhập, KHÔNG tự động gửi lại thao tác.
7. Bấm ✕/"Hủy" trước khi xác nhận thành công → đóng modal, không lưu kết nối; mã OTP đã cấp vẫn còn hiệu lực tới khi hết hạn tự nhiên.
8. **Kết nối thành công tự động kéo theo:** toàn bộ thiết lập địa chỉ lấy hàng và cấu hình vận chuyển mặc định đang dùng chung cho Goship/SPX cũng tự động áp dụng cho GHN — **không còn màn "Thiết lập mặc định vận chuyển GHN" riêng**, không cần cấu hình lại.

> GHN developer docs `affiliate/get-otp` và `affiliate/add-staff-by-otp`.

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|-------|-------|
| BR-ghn-express-001 (FR-01) | Mã OTP xác thực tài khoản GHN có hiệu lực 10 phút kể từ khi gửi (nguồn: GHN developer docs `affiliate/get-otp`, trường response `data.TTL`), hết hạn thì phải "Gửi lại OTP" để nhận mã mới. Chưa xác nhận cooldown giữa 2 lần gửi và giới hạn số lần gửi/giờ — xem Open Questions. |

---

### FR-02 — Tạo đơn vận chuyển GHN từ đơn bán hàng

**Màn hình:** Tại màn **Bán hàng**, tab "Chi tiết đơn hàng" + tab "ĐVVC" (màn hiện có cho Goship/SPX, bổ sung GHN vào danh sách đơn vị) — không phải màn/popup riêng.

1. Tại màn Bán hàng, nhân viên bán hàng chọn vận chuyển cho đơn đang tạo (hoặc đơn đang xử lý dở). Đơn đã hủy hoặc đã có vận đơn GHN → không cho tạo vận đơn mới, mở vận đơn hiện có nếu có hoặc báo đơn không đủ điều kiện.
2. Nhập địa chỉ người nhận + thông tin kiện hàng ở "Chi tiết đơn hàng" (cân nặng tối đa 50kg, mỗi chiều dài/rộng/cao tối đa 200cm — vượt giới hạn báo lỗi tại trường), mở tab "ĐVVC". Thao tác so sánh phí giữa các đơn vị hiện có được giữ nguyên; EasyPOS bổ sung GHN vào danh sách cùng Goship/SPX.
3. EasyPOS tự động gọi dịch vụ tính phí vận chuyển của GHN khi đã đủ địa chỉ + kiện hàng.
   - GHN phục vụ địa chỉ và trả phí → hiện số phí để so sánh, cho phép chọn GHN.
   - GHN không phục vụ địa chỉ hoặc dịch vụ lỗi → hiện "Không khả dụng" kèm lý do theo cơ chế tab ĐVVC hiện có.
   - Chưa nhận được kết quả tính phí → báo chưa tính được phí, cho thử lại, chưa cho chọn GHN.
4. Chọn "GHN" trong danh sách → hiện khối field riêng của GHN:
   - **Thu hộ (COD):** radio "Thu hộ (COD)" / "Không COD" (mặc định "Không COD"); chọn COD thì nhập số tiền, tối đa 50.000.000đ.
   - **Bảo hiểm hàng hóa:** radio "Mua bảo hiểm hàng hóa" / "Không mua" (mặc định "Không mua"); chọn mua thì nhập giá trị khai báo, tối đa 5.000.000đ — giá trị khai càng cao, phí bảo hiểm cộng thêm càng lớn.
   - **Hình thức kiểm hàng:** Không cho xem hàng (mặc định) / Cho xem không thử / Cho xem và thử hàng.
   - **Phương thức gửi hàng:** GHN đến lấy tại shop (mặc định) hoặc gửi tại bưu cục GHN — chọn bưu cục thì phải chọn thêm địa điểm cụ thể, danh sách bưu cục lấy theo quận/huyện của địa chỉ lấy hàng đang dùng cho đơn.
   - **Mã giảm giá GHN** và **ghi chú cho tài xế** — không bắt buộc.
   - Gói dịch vụ (phân loại theo cân nặng) do hệ thống tự xác định từ cân nặng đã khai, nhân viên bán hàng không chọn tốc độ "Nhanh/Tiêu chuẩn".
   - **Đơn có tổng khối lượng kiện hàng từ 20kg trở lên** (ngưỡng chuyển `service_type_id` sang 5): hiện thêm cảnh báo yêu cầu khai khối lượng riêng cho từng sản phẩm trong đơn (đơn vị g/kg hiển thị theo đơn vị cân nặng đã chọn sẵn cho sản phẩm đó, không đổi được đơn vị riêng tại đây). Các trường Thu hộ, Bảo hiểm hàng hóa, Hình thức kiểm hàng, Phương thức gửi hàng bị khóa tới khi khai đủ khối lượng mọi sản phẩm; hệ thống tự cộng dồn hiển thị "Tổng khối lượng đơn hàng" (read-only). Tổng cộng dồn không khớp với khối lượng kiện hàng đã nhập ở bước 2 → "Tổng khối lượng khai báo từng sản phẩm ({Y}kg) không khớp với khối lượng kiện hàng đã khai báo ({X}kg).", giữ dữ liệu đã khai, chưa mở khóa các trường trên (BR-ghn-express-004).
   - Số điện thoại/địa chỉ người nhận sai định dạng, cân nặng/kích thước hoặc COD/bảo hiểm vượt giới hạn → báo lỗi tại trường tương ứng, giữ dữ liệu, chưa cho tạo vận đơn.
5. Mỗi khi thay đổi COD hoặc bật/tắt/sửa giá trị bảo hiểm → gọi lại dịch vụ tính phí GHN, cập nhật phí dự kiến. Phí không tính được hoặc địa chỉ/dịch vụ không khả dụng → báo lỗi tại phần phí, khóa thao tác tiếp tục tới khi có phí hợp lệ.
6. Kiểm tra lại thông tin người gửi/nhận, kiện hàng, COD, bảo hiểm, hình thức kiểm hàng, phương thức gửi, người trả phí và phí GHN hiện tại, bấm "Thanh toán".
7. Hệ thống gửi yêu cầu tạo đơn hàng tới GHN **cùng lúc hoàn tất thanh toán đơn bán**, kèm:

| Nhóm | Thông tin gửi đi | Trường API GHN | Nguồn/ghi chú |
|---|---|---|---|
| Người gửi | Tên, SĐT, địa chỉ | `from_name`, `from_phone`, `from_address` (+ ward/district/province) | Mặc định theo địa chỉ lấy hàng đang dùng chung (FR-01 bước 8), không nhập lại |
| Người nhận | Tên, SĐT, địa chỉ | `to_name`, `to_phone`, `to_address` (+ ward/district/province) | Đã nhập ở bước 2 |
| Kiện hàng | Cân nặng, kích thước, mô tả, danh sách sản phẩm | `weight`, `length`, `width`, `height`, `content`, `items[]` (kèm `weight`/kích thước riêng từng sản phẩm) | Đã nhập ở bước 2 + đơn bán gốc; bắt buộc gửi kèm khối lượng riêng từng sản phẩm nếu thuộc gói "Hàng nặng" (≥20kg, khai ở bước 4) |
| Dịch vụ | Gói dịch vụ theo cân nặng | `service_type_id` (2 = dưới 20kg, 5 = từ 20kg trở lên) | Hệ thống tự xác định, không phải lựa chọn của nhân viên bán hàng |
| Thanh toán | Người trả cước, COD, bảo hiểm, mã giảm giá | `payment_type_id` (1=Shop, 2=Người nhận), `cod_amount`, `insurance_value`, `coupon` | Theo lựa chọn ở bước 4 |
| Giao nhận | Hình thức kiểm hàng, phương thức gửi hàng, ghi chú tài xế | `required_note`, `pick_station_id` (0 = GHN lấy tại shop), `note` | Theo lựa chọn ở bước 4 |
| Đối chiếu | Mã đơn nội bộ | `client_order_code` | Tự sinh theo BR-ghn-express-003, chống tạo vận đơn trùng khi retry |

   - Tổng khối lượng khai từng sản phẩm không khớp trường cân nặng kiện hàng → giữ dữ liệu, chưa mở khóa các trường 3-6 ở bước 4 (BR-ghn-express-004).
   - GHN trả lỗi kiểm tra dữ liệu → "Thông tin chưa hợp lệ, vui lòng kiểm tra lại {tên trường}.", chỉ rõ đúng trường cần sửa, giữ dữ liệu trên form.
   - GHN xác nhận tạo thành công → "Tạo vận đơn GHN thành công. Mã vận đơn: {mã}."; lưu mã vận đơn và phí GHN trả về, đơn EasyPOS chuyển sang "Chờ lấy hàng".
   - Mất kết nối/timeout, hoặc EasyPOS không lưu được kết quả sau khi GHN đã tạo đơn → "Đang xác minh kết quả với GHN, vui lòng đợi trong giây lát.", giữ đơn ở "Đang xác minh", KHÔNG gọi tạo đơn lần nữa; đối chiếu bằng mã đơn nội bộ (BR-ghn-express-003) với GHN trước khi cho thử lại, tránh tạo vận đơn trùng.
   - GHN từ chối do kết nối hết hiệu lực hoặc cấu hình shop không còn hợp lệ → "Kết nối GHN đã hết hiệu lực. Vui lòng kết nối lại.", giữ nguyên đơn bán, không tạo vận đơn.

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|-------|-------|
| BR-ghn-express-001 (FR-02) | Thu hộ (COD) tối đa 50.000.000đ/đơn (giới hạn cố định từ GHN). **Lưu ý:** mã này trùng với BR-ghn-express-001 của FR-01 (OTP TTL) — nguồn Confluence v110 đang bị đụng số, xem Open Questions. |
| BR-ghn-express-002 | Bảo hiểm hàng hóa — giá trị khai báo tối đa 5.000.000đ/đơn (giới hạn cố định từ GHN). |
| BR-ghn-express-003 | Mỗi đơn vận chuyển GHN dùng 1 mã đơn nội bộ riêng để đối chiếu với GHN khi cần thử lại sau lỗi/timeout, tránh tạo vận đơn trùng. |
| BR-ghn-express-004 | Đơn ≥20kg (`service_type_id=5`): bắt buộc khai khối lượng riêng từng sản phẩm trước khi thao tác các trường Thu hộ/Bảo hiểm/Hình thức kiểm hàng/Phương thức gửi hàng; tổng cộng dồn (read-only) phải khớp khối lượng kiện hàng đã nhập — lệch thì báo lỗi, chưa mở khóa. |

---

### FR-03 — In vận đơn GHN

**Mục đích:** In nhãn của một vận đơn GHN để dán lên kiện hàng ngay trong EasyPOS, không cần đăng nhập trang GHN.

**3 điểm vào** (chỉ hiện khi vận đơn GHN đang ở **C01 Chờ lấy hàng**):
- Icon "In vận đơn" ở cột Thao tác, màn Quản lý vận đơn (tab GHN).
- Nút "In vận đơn" ở footer popup Chi tiết vận đơn.
- Nút "In vận đơn" ở footer popup Chi tiết hóa đơn — chỉ hiện khi chính lần Thanh toán đó vừa tạo vận đơn GHN thành công.

1. Bấm "In vận đơn" ở 1 trong 3 điểm vào → mở popup "In vận đơn GHN" với mã vận đơn tương ứng và khổ in chọn sẵn (mặc định khổ đã dùng lần trước, lần đầu theo cấu hình mặc định). Chưa gọi GHN.
2. Chọn khổ in: 3 giá trị cố định "A5" / "80 x 80 mm" / "52 x 70 mm", luôn có đúng một giá trị được chọn.
3. Bấm "In" → mở ngay một tab trống (trong cùng thao tác bấm, tránh bị trình duyệt chặn popup); nút "In" đổi nhãn "Đang tạo lệnh in…" và khóa cùng nhóm chọn khổ in. Hệ thống kiểm tra lại vận đơn vẫn ở C01, rồi gọi API GHN "In đơn" (gen-token) với đúng một mã vận đơn, nhận một token mới (không lưu token, token hết hạn khoảng 30 phút).
4. Nhận token từ GHN → ghép thành link trang in theo khổ đã chọn.
5. Chuyển tab trống sang link trang in; đóng popup, giữ nguyên màn nguồn; lưu khổ in vừa dùng làm mặc định cho lần sau.
6. Bấm "Hủy"/"✕"/Esc (kể cả khi đang xử lý) → đóng popup, giữ nguyên màn nguồn; nếu đang xử lý thì đóng tab trống, bỏ qua kết quả GHN trả về sau đó, không mở trang in.

**Lỗi/ngoại lệ:**

| Tình huống | Thông báo | Hệ thống |
|---|---|---|
| Kiểm tra lại thấy vận đơn không còn C01 (GHN vừa lấy hàng, hoặc đơn vừa bị hủy ở FR-05) | "Vận đơn đã được GHN lấy hàng hoặc đã kết thúc, không in được." | Không gọi GHN; đóng popup, làm mới trạng thái vận đơn (ẩn thao tác In) |
| GHN báo vận đơn không tồn tại/không thuộc tài khoản (`ORDER_NOT_FOUND`, `CLIENT_NOT_OWNER_OF_SHOP`) | "Vận đơn không tồn tại trên GHN hoặc không thuộc tài khoản GHN đang kết nối." | Không tạo link; ghi log kèm mã vận đơn + mã lỗi |
| GHN từ chối xác thực (Token/ShopId không hợp lệ, kết nối hết hiệu lực) | "Kết nối GHN đã hết hiệu lực. Vui lòng kết nối lại." | Không tạo link; ghi log |
| GHN lỗi hệ thống hoặc timeout | "Không tạo được lệnh in. Vui lòng thử lại." | Không tự gọi lại; ghi log |
| Trình duyệt chặn tab mới | "Trình duyệt đã chặn cửa sổ in. Vui lòng cho phép mở cửa sổ mới rồi in lại." | Bỏ token vừa nhận; lần bấm sau tạo token mới |

**Quy tắc nghiệp vụ** (đánh số riêng BR-01→04 trong phạm vi FR-03, không dùng tiền tố `ghn-express`):

| Mã BR | Mô tả |
|-------|-------|
| BR-01 | Chỉ hiện "In vận đơn" khi vận đơn đã có mã **và** trạng thái quy đổi C01 (`ready_to_pick`, `picking`, `money_collect_picking`); được in lại không giới hạn số lần trong trạng thái này. Mọi trạng thái khác (C02 trở đi, kể cả "Đã hủy", "Lỗi đơn", "Đang xác minh") đều ẩn thao tác In ở cả 3 điểm vào. |
| BR-02 | Mỗi lần bấm "In" in đúng một vận đơn, gọi API một lần, nhận một token mới; EasyPOS không lưu/dùng lại token (hết hạn ~30 phút), không tải/lưu file in. |
| BR-03 | Khổ in: "A5" → trang in A5, "80x80 mm" → trang in 80x80, "52x70 mm" → trang in 52x70. Lần đầu mặc định theo cấu hình hệ thống; từ lần 2 mặc định khổ đã dùng gần nhất. |
| BR-04 | Chống bấm lặp: từ lúc bấm "In" tới khi có kết quả, nút "In" và nhóm Khổ in bị khóa, một lần bấm chỉ tạo một token; "Hủy"/"✕"/Esc vẫn dùng được trong lúc xử lý. |

---

### FR-04 — Xem chi tiết vận đơn

**Màn hình:** Popup "Chi tiết vận đơn" (mở từ màn Danh sách vận đơn hoặc Danh sách đơn hàng), gồm 2 tab: "Thông tin vận đơn" và "Lịch sử giao hàng".

**Tab "Thông tin vận đơn"** hiển thị: danh sách sản phẩm + tổng tiền thu (từ đơn bán gốc, không phải field GHN); mã vận đơn (`order_code`); đơn vị vận chuyển (cố định "GHN"); trạng thái hiện tại (`status`, gom theo 4 nhóm — xem BR-ghn-express-005); ngày tạo (EasyPOS tự ghi nhận); ngày giao dự kiến (`expected_delivery_time`); mã đơn nội bộ (`client_order_code`); hình thức kiểm hàng (`required_note`) và phương thức gửi hàng (`pick_station_id`) theo lựa chọn ở FR-02; thông tin người gửi/nhận; chi phí (tổng phí, phí dịch vụ, bảo hiểm, thu hộ, bưu cục, phụ phí vùng xa, giảm giá, phí hoàn nếu có) và người trả cước (`payment_type_id`); kiện hàng (cân nặng, kích thước, mô tả); COD và tiền thu khi giao thất bại (`cod_amount`, `cod_failed_amount`).

> GHN có dịch vụ "Lấy thông tin đơn hàng" riêng — EasyPOS gọi dịch vụ này khi mở popup để làm mới dữ liệu, không chỉ dựa vào dữ liệu đã lưu lúc tạo đơn.

**Tab "Lịch sử giao hàng"** hiển thị timeline các lần GHN cập nhật trạng thái kèm thời điểm — dựng từ chuỗi cập nhật đã nhận (webhook), không phải 1 trường trạng thái tĩnh.

**Luồng xử lý:**

1. Mở "Chi tiết vận đơn" → mặc định ở tab "Thông tin vận đơn".
2. Chuyển sang tab "Lịch sử giao hàng" → hiện timeline các lần cập nhật đã nhận.
3. (Ngầm, không cần mở popup) GHN gửi webhook `switch_status` mỗi khi trạng thái đơn thay đổi; hệ thống đối chiếu vận đơn theo mã vận đơn/mã đơn nội bộ, tự cập nhật.

**Lỗi/ngoại lệ (xử lý cập nhật trạng thái từ GHN):**

| Tình huống | Hành động hệ thống |
|---|---|
| Cập nhật khớp đúng mã vận đơn/đơn nội bộ | Cập nhật trạng thái hiện tại, thêm vào lịch sử |
| Cập nhật trùng lặp (GHN gửi lại) | Không tạo thêm dòng lịch sử trùng |
| Cập nhật không khớp đơn nào hoặc không hợp lệ | Không cập nhật nhầm đơn khác; ghi nhận riêng để kiểm tra |
| Cập nhật đến sai thứ tự hoặc cũ hơn trạng thái hiện tại | Không làm lùi trạng thái đang hiển thị; vẫn lưu vào lịch sử |
| Cập nhật không đến hoặc đến trễ | Giữ trạng thái gần nhất, hiển thị thời điểm cập nhật cuối; không tự suy đoán |
| `Status` trả về chưa có trong bảng ánh xạ nhóm | Hiển thị đúng trạng thái GHN trả về; không tự xếp nhầm nhóm |

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|-------|-------|
| BR-ghn-express-005 | Trạng thái vận đơn GHN gom vào 4 nhóm dùng chung với các ĐVVC khác: **Giao đi** (theo dõi bình thường), **Ngoại lệ** (giao thất bại, hư hỏng, thất lạc... — cảnh báo nổi bật), **Hoàn trả** (đơn tự chuyển sang luồng hoàn, xem FR-06), **Hủy** (đóng luồng giao, giữ lịch sử). Khi nhóm Giao đi đạt "Giao thành công" và đơn có thu hộ → dữ liệu COD dùng cho đối soát (FR-07). |

---

### FR-05 — Xử lý ngoại lệ, hủy đơn và hoàn hàng

#### UC-01 — Hủy đơn hàng có vận đơn GHN

**Mục tiêu:** Hủy đơn hàng đã tạo vận đơn GHN ngay tại màn Danh sách đơn hàng (menu "⋮" → "Hủy") — hủy đơn hàng sẽ hủy luôn vận đơn GHN trong một thao tác, không thể hoàn tác, chỉ thực hiện được khi GHN chưa đến lấy hàng ("Chờ lấy hàng"/"Đang lấy hàng"). Không có thao tác "Hủy vận đơn" độc lập.

1. Chọn "Hủy" trên đơn có vận đơn GHN (chỉ hiện mục này khi vận đơn còn "Chờ lấy hàng" hoặc "Đang lấy hàng", theo BR-ghn-express-007) → hiện popup xác nhận.
2. Bấm "Xác nhận hủy" → khóa nút cho tới khi có kết quả; kiểm tra lại vận đơn còn "Chờ lấy hàng"/"Đang lấy hàng" theo trạng thái đã ghi nhận.
3. Gửi yêu cầu hủy vận đơn sang GHN (API Hủy đơn hàng `switch-status/cancel`), mỗi lần một vận đơn.
4. GHN trả `result = true` → chuyển cả đơn hàng và vận đơn sang "Đã hủy", ghi lịch sử đơn hàng; hiển thị "Hủy đơn hàng thành công".
5. Bấm "Hủy bỏ"/đóng popup trước khi xác nhận → giữ nguyên đơn hàng và vận đơn, không gọi GHN.

**Lỗi/ngoại lệ** (mọi trường hợp dùng chung một thông báo: "Huỷ đơn hàng thất bại."):

| Tình huống | Hệ thống |
|---|---|
| Vận đơn vừa chuyển khỏi "Chờ lấy hàng"/"Đang lấy hàng" trước khi gửi yêu cầu | Không gửi GHN; đóng popup, làm mới trạng thái đơn |
| Kết nối GHN của shop không còn hiệu lực | Không hủy; cần kết nối lại GHN (FR-01) |
| GHN từ chối vì vận đơn không còn hủy được (đã lấy/bàn giao) | Không hủy đơn hàng; giữ nguyên |
| GHN báo không tìm thấy vận đơn hoặc lỗi hệ thống | Không hủy; cho thử lại |

#### UC-02 — Ghi nhận và hiển thị trạng thái ngoại lệ từ GHN

**Mục đích:** Ghi nhận các trạng thái ngoại lệ GHN báo về (giao thất bại, hoàn thất bại, thất lạc, hư hỏng, tiêu hủy, sự cố thủ công) kèm lý do, để người dùng theo dõi ngay trong EasyPOS.

1. (Tự động) Nhận webhook `switch_status`, đối chiếu vận đơn theo mã vận đơn/mã đơn nội bộ (`client_order_code`).
2. Cập nhật trạng thái hiện tại, thêm một dòng vào lịch sử giao hàng; nếu `Status` thuộc nhóm có lý do thì lưu kèm `Reason` và `ReasonCode` (BR-ghn-express-014).
3. Ánh xạ trạng thái GHN sang 1 trong 4 nhóm hiển thị dùng chung (BR-ghn-express-005); trạng thái cuối thành công xếp nhóm "Kết thúc" (xem bảng C01–C12 cuối tài liệu).
4. Mở màn Danh sách vận đơn → hiển thị badge trạng thái.
   - `Status` nhận được chưa có trong bảng ánh xạ nhóm → hiển thị đúng trạng thái GHN trả về, không tự xếp vào Ngoại lệ/Hoàn trả/Hủy.

**Dữ liệu nhận từ webhook GHN** (nguồn: `webhook/callback-order-status`, event `switch_status`): `Status` (trạng thái mới, dùng cập nhật + ánh xạ nhóm + điều kiện cho phép hủy); `IsPartialReturn` (đơn có hoàn một phần hay không, chuyển tiếp cho FR-06); `PartialReturnCode` (mã hoàn một phần, chuyển tiếp cho FR-06).

**Nhóm mã lý do GHN** (nguồn `master-data/reason-code`): `GHN-CO*` áp dụng cho `cancel` (pickup quá lâu, hết hàng, khách không muốn nữa, lý do khác); `GHN-DFC*` áp dụng cho `delivery_fail` (đổi lịch/địa chỉ giao, không liên lạc được, từ chối, tai nạn/thời tiết, sự cố nhân viên); `GHN-RFE*` áp dụng cho `return_fail` (đổi lịch/địa chỉ hoàn, từ chối vì sai/hỏng hàng, không liên lạc được, sự cố nhân viên).

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|-------|-------|
| BR-ghn-express-006 | **Điểm bắt đầu hủy:** luôn bắt nguồn từ thao tác "Hủy đơn hàng"; hủy vận đơn GHN là hệ quả kèm theo. Không có thao tác "Hủy vận đơn" độc lập. |
| BR-ghn-express-007 | **Điều kiện cho phép hủy:** chỉ khi trạng thái GHN đã lưu của vận đơn = `ready_to_pick` hoặc `picking`. Mọi trạng thái khác (từ `money_collect_picking` trở đi) không cho hủy. |
| BR-ghn-express-009 | **Hủy đồng thời:** chỉ khi GHN trả `result = true` mới chuyển cả đơn hàng và vận đơn sang "Đã hủy"; GHN từ chối/lỗi thì không hủy đơn hàng. |
| BR-ghn-express-010 | **Sau hủy:** vận đơn không còn dùng được nhưng giữ nguyên `order_code` để tra cứu; khóa "In vận đơn"; đơn gốc đã hủy không được tạo vận đơn GHN mới. |
| BR-ghn-express-011 | Mỗi lần gọi API Hủy đơn hàng chỉ gửi đúng 1 mã trong `order_codes`. |
| BR-ghn-express-012 | **Thông báo lỗi chung:** mọi trường hợp hủy không thành công đều hiển thị "Huỷ đơn hàng thất bại." |
| BR-ghn-express-013 | Nút "Xác nhận hủy" disable ngay khi bấm, chỉ mở lại khi có phản hồi BE (debounce FE); một phiên xác nhận chỉ gửi một yêu cầu hủy. |
| BR-ghn-express-014 | Mỗi lần webhook `switch_status` báo trạng thái thuộc nhóm {`ready_to_pick`, `delivery_fail`, `return_fail`, `damage`, `lost`, `cancel`} đều trả về lý do, ghi nhận vào dữ liệu. |

**API Hủy đơn hàng** (`order/cancel`): `order_codes` — mã vận đơn cần hủy; `reason_code` — lý do hủy, v1 gửi cố định `GHN-CANCEL-OTHER` (các mã khác: `GHN-CO001`, `GHN-CO002`, `GHN-CO003`).

---

### Bảng trạng thái hợp nhất (dùng chung Goship / SPX / GHN)

| # | Unified (EasyPOS) | Nhóm | GHN status |
|---|---|---|---|
| C01 | Chờ lấy hàng | Giao đi | `ready_to_pick` · `picking` · `money_collect_picking` |
| C02 | Đang vận chuyển | Giao đi | `picked` · `storing` · `sorting` · `transporting` |
| C03 | Đang giao | Giao đi | `delivering` · `money_collect_delivering` |
| C04 | Giao thành công | Kết thúc | `delivered` (`IsPartialReturn = false`) |
| C05 | Gặp sự cố | Ngoại lệ | `delivery_fail` · `return_fail` (chưa kết thúc, GHN tiếp tục xử lý) |
| C06 | Đang hoàn / Chuyển hoàn | Hoàn trả | `waiting_to_return` · `return` · `return_transporting` · `return_sorting` · `returning` |
| C07 | Đã hoàn | Hoàn trả | `returned` |
| C08 | Thất lạc / hư hỏng | Ngoại lệ | `lost` · `damage` · `scrap` (đã tiêu hủy) |
| C09 | Đã hủy | Hủy | `cancel` |
| C10 | Lỗi đơn | Ngoại lệ | code ≠ 200 khi gọi API tạo đơn |
| C11 | Hoàn thất bại | Ngoại lệ | — (GHN không có mã riêng tương ứng) |
| C12 | Giao một phần | Kết thúc | `delivered` (`IsPartialReturn = true`, kèm `PartialReturnCode`) |

---

### FR-06 — Hoàn trả hàng

**Mục tiêu:** Khi GHN hoàn hàng về shop, nhân viên theo dõi và xác nhận nhận lại hàng tại màn "Đơn hoàn vận chuyển"; hệ thống tạo đơn Trả hàng, nhập lại kho và sinh hóa đơn điều chỉnh.

**Nguyên tắc:** tái sử dụng toàn bộ giao diện và logic hoàn trả của SPX (tài liệu *Tích hợp Shopee Express* mục 3.12 — màn "Đơn hoàn vận chuyển", popup "Chi tiết vận đơn hoàn", modal "Xác nhận nhận hàng", Luồng A/B theo hóa đơn điện tử). Dưới đây chỉ nêu điểm khác của GHN.

**Trạng thái GHN cho đơn hoàn:**

| Status GHN | Hiển thị | Cho xác nhận hàng hoàn? |
|---|---|---|
| `return`, `return_transporting`, `return_sorting`, `returning` | Đang hoàn | Không |
| `waiting_to_return` | Chờ xử lý | Không |
| `return_fail` | Hoàn thất bại | Không — hiển thị lý do, GHN tiếp tục hoàn nên trạng thái tự chuyển tiếp |
| `returned` | Đã hoàn | **Có** (nếu hóa đơn hợp lệ) |

**Hai tình huống hoàn:**

| | Hoàn toàn bộ | Giao một phần |
|---|---|---|
| Khi nào | Giao thất bại, khách từ chối cả đơn | Khách nhận một phần, phần còn lại quay về |
| Nhận biết | Đơn gốc chuyển sang nhóm trạng thái hoàn | Webhook `update_partial_return` trên đơn gốc, kèm `PartialReturnCode` |
| Mã vận đơn hoàn | Không có mã riêng — dùng mã vận đơn gốc | `PartialReturnCode` |
| Trạng thái đơn gốc | Đi tiếp tới `returned` | Kết thúc ở `delivered`; phần quay về theo dõi bằng `PartialReturnCode` |
| Sản phẩm hoàn | Toàn bộ sản phẩm đơn bán gốc | Nhân viên nhập SL nhận thực tế |

**Điểm khác so với SPX:**
- Cột "Vận đơn hoàn": hoàn toàn bộ hiển thị "—" (tra cứu bằng mã gốc); giao một phần hiển thị `PartialReturnCode`.
- "Hình thức hoàn": "Hoàn một phần" khi đơn gốc có `PartialReturnCode`, ngược lại "Hoàn toàn bộ".
- Có lý do hoàn (SPX không có) — lấy từ `Reason`/`ReasonCode` trong callback hoặc API Get Order.
- Bỏ badge "Đã thanh toán" phí hoàn (GHN không có trạng thái thanh toán phí hoàn).
- Đơn giao một phần: GHN chỉ gửi webhook báo có sự kiện kèm `PartialReturnCode`, không kèm danh sách sản phẩm — hệ thống phải gọi Order Info theo `PartialReturnCode` để lấy sản phẩm/số lượng hoàn mỗi lần mở chi tiết hoặc modal xác nhận; chưa lấy được thì không cho xác nhận, báo lỗi và cho thử lại.
- Đơn giao một phần: modal "Xác nhận nhận hàng" liệt kê toàn bộ sản phẩm đơn bán gốc, cột "SL nhận" do nhân viên nhập theo hàng thực nhận (mặc định 0, tối đa bằng SL đã bán); các bước còn lại (SL nhập kho, hàng lỗi, tồn kho, phiếu kho, hóa đơn điều chỉnh) giữ nguyên như SPX.

**Luồng xử lý** (giống SPX, chỉ nêu bước có khác biệt):

1. GHN báo đơn chờ hoàn (`waiting_to_return`) → KHÔNG tạo hồ sơ, chỉ tạo khi chuyển sang `return`. Trước đó, banner "{n} đơn hàng giao không thành công" ở màn Quản lý vận đơn → bấm dòng → popup Chi tiết vận đơn có lý do giao không thành công + nút "Giao lại"/"Chuyển hoàn" → "Chuyển hoàn" → xác nhận → gọi GHN yêu cầu hoàn → GHN báo `return` → tạo hồ sơ ở "Đơn hoàn vận chuyển".
2. Mở màn "Đơn hoàn vận chuyển" → đồng bộ trạng thái hiện tại các đơn chưa xử lý bằng Order Info.
3. GHN báo `returned` → hiện nút "Xác nhận hàng hoàn" nếu hóa đơn cho phép.
4. Bấm "Xác nhận hàng hoàn" → kiểm tra hồ sơ chưa xác nhận trước đó; lấy lại trạng thái và phí mới nhất; mở modal (không gọi API GHN để hoàn tất).
5. Kiểm hàng, nhập SL nhập kho, bấm "Xác nhận" → tạo đơn Trả hàng, đơn gốc chuyển "Bị trả hàng"; nhập kho toàn bộ SL nhận, xuất kho phần chênh lệch kèm lý do; sinh hóa đơn điều chỉnh nếu Luồng A; chuyển hồ sơ sang "Đã xử lý".

Nhánh lỗi: `return_fail` → hiển thị lý do, giữ "Cần xử lý", không cho xác nhận. Hóa đơn chưa hợp lệ/chưa phát hành/đang kiểm tra → không mở modal, hồ sơ vẫn hiện kèm cảnh báo. Đơn chưa liên kết hóa đơn khi mở modal nhưng được liên kết trước khi bấm "Xác nhận" → kiểm tra lại lúc xác nhận. Tạo chứng từ kho thất bại → giữ "Cần xử lý" để thử lại. Chứng từ kho xong nhưng hóa đơn điều chỉnh thất bại → giữ "Chờ xử lý hóa đơn", thử lại chỉ tiếp tục phần hóa đơn.

**Phí vận chuyển, bảo hiểm, COD trên đơn hàng và hóa đơn:** dùng lại cơ chế cấu hình "Loại tính phí vận chuyển" sẵn có (dùng chung Goship/SPX/GHN) — "Không tính toán" thì không vào đơn bán/không lên hóa đơn; "Thành một dòng hàng hóa" thì tổng phí GHN thành một dòng duy nhất, lên hóa đơn. Phí bảo hiểm, COD, bưu cục, vùng xa là thành phần của tổng phí GHN, không tách dòng riêng; phí chỉ vào đơn bán khi người nhận trả cước (`payment_type_id = 2`), shop trả cước thì là chi phí của shop. Khi trả hàng: hoàn toàn bộ + khách trả cước + phí đã thành dòng hàng hóa → điều chỉnh giảm cả dòng phí; giao một phần → giữ nguyên dòng phí, chỉ điều chỉnh phần sản phẩm hoàn; shop trả cước hoặc "Không tính toán" → không có dòng phí để điều chỉnh; phí chuyển hoàn (`return`) và phí trả về người gửi (`r2s`) không lên hóa đơn khách — là chi phí của shop với GHN, chỉ hiển thị và dùng đối soát (FR-07).

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|-------|-------|
| BR-ghn-express-019 | FR-06 áp dụng toàn bộ giao diện, logic kho và logic hóa đơn của SPX mục 3.12; chỉ khác các điểm nêu ở trên. |
| BR-ghn-express-020 | Đơn là "giao một phần" khi đơn gốc nhận được `PartialReturnCode`, ngược lại là "hoàn toàn bộ". |
| BR-ghn-express-022 | Nút "Xác nhận hàng hoàn" chỉ hiện khi trạng thái hiện tại của đơn hoàn là `returned`, hồ sơ chưa xác nhận và điều kiện hóa đơn cho phép. |
| BR-ghn-express-024 | Đơn đã liên kết hóa đơn điện tử nhưng hóa đơn chưa hợp lệ/chưa phát hành/đang kiểm tra: chặn xác nhận, không tạo đơn Trả hàng, vẫn hiện trong danh sách kèm cảnh báo. |
| BR-ghn-express-025 | Đơn Trả hàng, tồn kho, phiếu kho, hóa đơn điều chỉnh chỉ phát sinh sau khi nhân viên xác nhận nhận hàng thực tế — trạng thái webhook một mình không phát sinh các thứ này. |
| BR-ghn-express-026 | Nhập kho toàn bộ theo "SL nhận", sau đó sinh phiếu xuất kho riêng cho phần chênh lệch `SL nhận − SL nhập kho` kèm lý do; tồn kho cuối cùng chỉ tính theo "SL nhập kho". |
| BR-ghn-express-027 | Hóa đơn điều chỉnh chỉ sinh ở Luồng A, tính theo "SL nhập kho"; combo/khuyến mãi kế thừa giá và phân bổ chiết khấu của đơn gốc; sản phẩm ngừng kinh doanh vẫn được ghi nhận hoàn. |
| BR-ghn-express-028 | Webhook trùng không được tạo trùng đơn Trả hàng, tồn kho, phiếu kho hay hóa đơn. |

**Edge case:** `return_fail` rồi GHN hoàn lại thành công → trạng thái tự cập nhật (`returning` → `returned`), lịch sử giữ các mốc đã nhận. Đơn hết lượt giao, shop xác nhận giao lại rồi mới hoàn → phát sinh thêm `r2s`, hiển thị ở "Phí trả về người gửi", không lên hóa đơn khách. Đơn ở `waiting_to_return` lâu — GHN không có thời hạn tự hoàn → cập nhật trạng thái theo GHN, không tự chuyển trạng thái. Các tình huống khác (combo, sản phẩm ngừng kinh doanh, hóa đơn chưa hợp lệ, tạo chứng từ lỗi giữa chừng) xử lý đúng như SPX mục 3.12.

---

### FR-07 — Đối soát COD

Màn hình đối soát giống hoàn toàn với SPX: màn "Danh sách phiếu đối soát" + hộp thoại "Tạo phiếu đối soát" (2 bước: Chọn vận đơn → Số liệu đối soát). GHN không dùng nút "Nhập file" (chỉ dành cho ĐVVC nhập tay) vì số liệu đối tác lấy từ API.

**Mục đích:** Đối chiếu COD và phí vận chuyển của các vận đơn GHN đã kết thúc giữa số EasyPOS ghi nhận lúc tạo vận đơn (**dữ liệu đầu**) và số GHN ghi nhận thực tế (**dữ liệu cuối**), rồi lưu thành phiếu đối soát.

**Luồng xử lý:**

1. Mở Danh sách phiếu đối soát → kiểm tra quyền đối soát, hiển thị các phiếu trong khoảng ngày mặc định (7 ngày gần nhất).
2. Bấm "Tạo phiếu đối soát", chọn Đơn vị vận chuyển "Giao Hàng Nhanh" và khoảng ngày tạo → Bước 1 hiển thị các vận đơn GHN thỏa điều kiện đối soát, kèm **dữ liệu đầu** đã lưu lúc tạo vận đơn. Chưa lấy số liệu từ GHN ở bước này.
3. Tick chọn vận đơn, bấm "Tiếp tục" → hệ thống lấy **dữ liệu cuối** của từng vận đơn đã chọn từ GHN (API Thông tin đơn + API Phí của đơn hàng).
4. Kiểm tra trạng thái GHN trả về vẫn thỏa điều kiện đối soát; tính Lệch COD, Lệch phí, Chênh lệch; xác định kết quả từng dòng; đặt Mã phiếu dự kiến (dạng `DS{yyyyMMdd}-{nn}`). Chưa lưu gì.
5. Hiển thị Bước 2 với bảng so sánh và tổng số liệu.
6. Kiểm tra số liệu, nhập ghi chú (nếu cần), bấm "Tạo phiếu" → kiểm tra quyền và thời hạn dữ liệu cuối, tự tính lại chênh lệch/tổng từ dữ liệu cuối đã lấy ở bước 3 (không gọi lại GHN), lưu phiếu + chi tiết, đánh dấu các vận đơn đó đã đối soát trong cùng một transaction. Báo "Tạo phiếu đối soát thành công."

**Vận đơn được đối soát:** chỉ lấy vận đơn GHN của cửa hàng, chưa thuộc phiếu đối soát nào, trạng thái thuộc C04 Giao thành công · C07 Đã hoàn · C08 Thất lạc/hư hỏng · C12 Giao một phần (GHN thực tế: `delivered`, `returned`, `lost`, `damage`, `scrap`, `exception`). C09 Đã hủy và các trạng thái chưa kết thúc không được đối soát.

**Công thức:** Lệch COD = COD ĐVVC − COD HT; Lệch phí = Phí ĐVVC − Phí HT; Chênh lệch = Lệch COD − Lệch phí. Kết quả từng dòng (theo thứ tự ưu tiên): một trong hai API lỗi → "Lỗi lấy dữ liệu"; COD ĐVVC > 0 mà chưa chuyển COD → "Chưa chuyển COD"; Chênh lệch = 0 → "Khớp"; còn lại → "Lệch". Chỉ dòng "Khớp"/"Lệch" được tính vào tổng và lưu vào phiếu.

**Dữ liệu đầu** (lấy từ response tạo đơn, không cập nhật lại kể cả khi GHN gửi webhook thay đổi COD/phí/người trả phí sau đó): COD HT = `cod_amount` lúc tạo đơn; Người trả phí = `payment_type_id`; Phí HT = `total_fee` trong kết quả API Tạo đơn.

**Dữ liệu cuối** (lấy tại thời điểm bấm "Tiếp tục"): Trạng thái ← `status`; COD ĐVVC ← `cod_amount` nếu `is_cod_collected` = true, ngược lại 0; Đã chuyển COD ← `is_cod_transferred`/`cod_transfer_date`; Phí ĐVVC = tổng mọi khoản phí GHN trả về (ưu tiên `detail.total`, hoặc cộng `main_service + insurance + cod_fee + station_do + station_pu + return + r2s − coupon`), không tách lưu riêng từng loại phí. Vận đơn giao một phần (C12): cộng thêm phí của mã hoàn một phần (`PartialReturnCode`).

**Lỗi/ngoại lệ đáng chú ý:** không có quyền đối soát → ẩn nút tạo/xóa, từ chối thao tác. GHN báo vận đơn không tồn tại hoặc không thuộc tài khoản đang kết nối → "Lỗi lấy dữ liệu", không thử lại, dòng không tính vào phiếu. Kết nối GHN hết hiệu lực → dừng lấy số liệu cho toàn bộ vận đơn, giữ ở Bước 1. Trạng thái GHN trả về không còn thỏa điều kiện đối soát → báo số lượng bị bỏ khỏi phiếu, cập nhật trạng thái mới, vận đơn vẫn chưa đối soát. Vận đơn vừa được người khác đưa vào phiếu khác → không lưu phiếu này, bỏ các vận đơn đó khỏi Bước 2. Không lưu được phiếu → không lưu phần nào, không đánh dấu vận đơn, giữ Bước 2 để thử lại.

**Quy tắc nghiệp vụ** (đánh số riêng BR-01→07 trong phạm vi FR-07, không dùng tiền tố `ghn-express` — trang nguồn còn tham chiếu BR-08 tới BR-11 nhưng KHÔNG định nghĩa trong bảng; xem Open Questions):

| Mã BR | Mô tả |
|-------|-------|
| BR-01 | Chỉ đối soát vận đơn thỏa điều kiện trạng thái nêu trên, chưa thuộc phiếu nào. |
| BR-02 | Dữ liệu đầu lấy từ response Tạo đơn, không cập nhật lại sau đó (xem trên). |
| BR-03 | Dữ liệu cuối lấy tại thời điểm bấm "Tiếp tục" bằng API Thông tin đơn + API Phí của đơn hàng (xem trên). |
| BR-04 | Kết quả từng dòng theo thứ tự ưu tiên (xem trên). |
| BR-05 | Công thức Lệch COD / Lệch phí / Chênh lệch áp dụng như nhau cho mọi trạng thái và người trả phí; người trả phí đầu/cuối khác nhau thì kèm cảnh báo "Người trả phí đã thay đổi", cách tính không đổi. |
| BR-06 | Mã phiếu "DS" + ngày tạo (yyyyMMdd) + "-" + số thứ tự trong ngày (2 chữ số), duy nhất theo cửa hàng; mã chính thức cấp trong transaction lưu phiếu. |
| BR-07 | Mỗi vận đơn chỉ thuộc một phiếu; lưu phiếu/chi tiết/đánh dấu đã đối soát trong cùng một transaction; xóa phiếu thì vận đơn quay về chưa đối soát. |

---

## 3. Open Questions / Ghi chú nguồn

Các điểm sau chưa có đủ dữ liệu trong Confluence v110 hoặc bản thân nguồn đang mâu thuẫn nội bộ — giữ nguyên theo đúng nguồn, không tự suy diễn, cần xác nhận lại với tác giả tài liệu:

- [ ] **Trùng mã BR-ghn-express-001:** được định nghĩa 2 lần với 2 nội dung khác nhau — OTP TTL (FR-01) và COD tối đa (FR-02). Cần BA chủ trì đánh số lại trước khi lên SRS chính thức (theo chuẩn `BR-{feature}-{NNN}` duy nhất toàn feature — xem `.claude/rules/naming-conventions.md`).
- [ ] **Cooldown "Gửi lại OTP"** (FR-01 bước 4): số giây cụ thể chưa được GHN công bố trong tài liệu, trang nguồn tự tham chiếu "xem Open Questions" nhưng không có mục Open Questions tương ứng trong version hiện tại.
- [ ] **Giới hạn số lần gửi OTP/giờ:** GHN không công bố, chưa có số liệu.
- [ ] **FR-07 BR-08 → BR-11:** được tham chiếu nhiều lần trong luồng xử lý và bảng lỗi (giới hạn số vận đơn/phiếu, thời hạn dữ liệu cuối, quyền đối soát) nhưng KHÔNG có định nghĩa trong bảng "Quy tắc nghiệp vụ" của trang — nhiều khả năng kế thừa nguyên văn số BR của SPX, cần xác nhận lại nội dung cụ thể.
- [ ] **Đánh số BR không nhất quán giữa các FR:** FR-01/02/04/05/06 dùng tiền tố `BR-ghn-express-NNN` (liên tục xuyên FR), còn FR-03 và FR-07 mỗi mục tự đánh số cục bộ `BR-01…BR-04`/`BR-01…BR-11` không tiền tố — khác chuẩn naming-conventions.md, cần chuẩn hóa khi viết SRS.
- [ ] **Khó khăn hiện tại (Mục 1):** chưa có số liệu cụ thể về thời gian tốn thêm mỗi đơn hay tần suất sai lệch dữ liệu — nguồn ghi "cần hỏi CSKH/BA phụ trách khách hàng dùng GHN hiện tại".
