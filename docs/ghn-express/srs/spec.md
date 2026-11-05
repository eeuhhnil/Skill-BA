# SRS — Tích hợp GHN (Giao Hàng Nhanh): Kết nối tài khoản, Tạo đơn vận chuyển, Xem chi tiết vận đơn, Đối soát COD

> Phạm vi tài liệu này: **FR-01, FR-02, FR-04** đầy đủ, và riêng **FR-07 (Đối soát COD) chỉ phần Luồng xử lý** (Mục 3.C.4) — theo đánh số tại trang "[Tích hợp Giao Hàng Nhanh](https://confluence-sds.softdreams.vn:8090/spaces/EP/pages/55873982/Tích+hợp+Giao+Hàng+Nhanh)". Màn hình và Quy tắc nghiệp vụ của FR-07, cùng với FR-03 (In vận đơn) và FR-05/FR-06 (Xử lý ngoại lệ, hủy, hoàn trả), nằm ngoài phạm vi, sẽ ra SRS riêng.

## 1. Mục đích

Cho phép chủ shop kết nối trực tiếp tài khoản GHN ngay trong EasyPOS (không cần thao tác ngoài hệ thống), và cho phép nhân viên bán hàng tạo đơn giao hàng qua GHN ngay tại màn bán hàng — so sánh phí với Goship/SPX Express đang có, theo dõi trạng thái vận chuyển tập trung trong EasyPOS thay vì phải tra cứu chéo trên hệ thống GHN.

## 2. Câu chuyện nghiệp vụ

*(Bỏ qua Mục 2.1 "Đặc điểm khách hàng" — đây là cải tiến chung cho mọi khách hàng dùng EasyPOS, không xuất phát từ yêu cầu của 1 khách hàng cụ thể.)*

### 2.2 Bối cảnh — khách hàng đang làm gì, vướng ở đâu

EasyPOS hiện đã tích hợp trực tiếp 2 đơn vị vận chuyển tại màn Bán hàng/Đơn hàng: **Goship** (đa hãng) và **SPX Express** — seller chọn đơn vị, hệ thống so sánh phí, tạo vận đơn, theo dõi trạng thái và đối soát COD ngay trong EasyPOS (nguồn: `docs/_shared/easypos-base-knowledge.md` Mục 2.15/2.17; chi tiết SPX tại Confluence "Tích hợp Shopee Express").

Với **GHN**, EasyPOS hiện **chưa có kênh tích hợp trực tiếp** nào (nguồn: brainstorm `docs/ghn-express/brainstorms/tich-hop-day-du.md` Mục 1–2, xác nhận trực tiếp từ BA phụ trách khi khởi tạo yêu cầu). Seller muốn gửi hàng qua GHN phải thao tác hoàn toàn bên ngoài EasyPOS: tự tạo vận đơn trên web/app GHN, tự nhập lại địa chỉ/kiện hàng đã có sẵn trong đơn bán, và không có cách nào theo dõi trạng thái giao hàng GHN ngay trong EasyPOS.

### 2.3 Phần mềm đã/chưa đáp ứng

- **Đã đáp ứng:** Tạo đơn, so sánh phí, theo dõi trạng thái, đối soát COD cho Goship và SPX Express ngay trong màn Bán hàng/Đơn hàng (nguồn: `easypos-base-knowledge.md` Mục 2.15 "Tích hợp Goship", Mục 2.17 "Tích hợp Shopee Express"; Confluence "Tích hợp Shopee Express" pageId 50698017).
- **Chưa đáp ứng:** Không có cách kết nối tài khoản GHN, tạo đơn GHN, hay xem trạng thái vận chuyển GHN trong EasyPOS (nguồn: brainstorm `tich-hop-day-du.md` Mục 1).
- **Cấu trúc nghiệp vụ liên quan:** Cơ chế xác thực của GHN dùng **Số điện thoại chủ shop + mã OTP + Mã shop GHN** (nguồn: thiết kế Figma mới nhất node 7644:19108 — quyết định ngày 2026-10-19, PIVOT lần 2, thay cho Token API đã dùng tạm thời từ 2026-10-07). Chỉ hỗ trợ kết nối vào shop GHN đã có sẵn (nhập đúng Mã shop GHN) — không hỗ trợ đăng ký tài khoản GHN mới qua luồng này.

### 2.4 Khó khăn đang gặp phải

Seller phải thao tác trên 2 hệ thống tách biệt cho mỗi đơn gửi GHN: tạo đơn bán trong EasyPOS, rồi tự tạo vận đơn thủ công trên GHN — dễ lệch số liệu (địa chỉ, cân nặng, COD) giữa 2 bên, và không theo dõi được trạng thái giao hàng tập trung. *Chưa có số liệu cụ thể (thời gian tốn thêm mỗi đơn, tần suất seller gặp sai lệch) — cần hỏi CSKH/BA phụ trách khách hàng dùng GHN hiện tại.*

### 2.5 Mong muốn

- Chủ shop muốn kết nối trực tiếp tài khoản GHN ngay trong EasyPOS để không phải thao tác thủ công bên ngoài.
- Nhân viên bán hàng muốn tạo đơn giao GHN ngay tại màn bán hàng, so sánh phí với Goship/SPX, để chọn phương án tối ưu cho khách.
- Nhân viên bán hàng và chủ shop muốn theo dõi trạng thái vận chuyển GHN tập trung trong EasyPOS, không phải tra cứu chéo trên web/app GHN.

*(Mục 3.A User Story — bỏ qua: tuy có 2 actor (chủ shop ở FR-01, nhân viên bán hàng ở FR-02/FR-04) nhưng mong muốn của từng actor đã rõ ở Mục 2.5, và luồng ở Mục 3.C đã ghi rõ tác nhân từng bước — không cần thêm 1 lớp diễn giải.)*

*(Mục 3.B Giải pháp sơ bộ:)* Giải pháp gồm 3 phần liên kết theo trình tự sử dụng: (1) chủ shop kết nối tài khoản GHN một lần; (2) nhân viên bán hàng dùng kết nối đó để tạo đơn vận chuyển GHN ngay trong luồng bán hàng, có so sánh phí với Goship/SPX; (3) theo dõi trạng thái vận đơn GHN đã tạo qua popup "Chi tiết vận đơn" dùng chung cơ chế với các đơn vị vận chuyển khác.

## 3. Giải pháp & ảnh hưởng

> **Phạm vi áp dụng:** Áp dụng mọi loại hình kinh doanh, trừ **Xăng dầu** và **Taxi** — giống quy tắc đang áp dụng cho SPX Express.

### 3.C.1 — FR-01: Kết nối tài khoản GHN

> **Phạm vi (cập nhật 2026-10-19, theo Figma node 7644:19108 — PIVOT lần 2, thay cho Token API):** Kết nối quay lại dùng **Số điện thoại chủ shop + mã OTP + Mã shop GHN**, không còn Token API dán tay, không còn bước "Chọn chi nhánh" (không còn khái niệm 1 tài khoản nhiều chi nhánh qua Token).
>
> <!-- 📝 Ghi chú cập nhật (2026-10-19): bỏ nhánh "Shop đã có tài khoản GHN chưa?" (Chưa có/Đã có) theo yêu cầu user — chỉ làm luồng "đã có Mã shop GHN sẵn", không làm nhánh "Chưa có" (đăng ký tài khoản mới qua SĐT). Mã shop GHN là trường bắt buộc, luôn hiện, giống đúng tinh thần bản gốc "chỉ hỗ trợ shop GHN đã có sẵn, không có lựa chọn tạo shop mới". Đây là lần pivot thứ 2 của FR-01 — lần 1 (2026-10-07) đổi từ OTP+mã shop sang Token API; lần này đổi ngược lại. Confluence "Tích hợp Giao Hàng Nhanh" tại thời điểm đọc (version 101) CHƯA cập nhật theo pivot này — vẫn còn mô tả Token API; nguồn đúng hiện tại là Figma node 7644:19108. -->

**Màn hình:** Thẻ "Giao Hàng Nhanh" tại màn Cấu hình vận chuyển (Cài đặt) hiện khối giới thiệu kèm dòng "Trước khi kết nối, bạn cần định danh tài khoản GHN:" + 2 link hướng dẫn, nút "Kết nối" mở modal "Kết nối tài khoản Giao Hàng Nhanh".

| # | Tên trường | Định dạng | Bắt buộc? | Validate | Ghi chú |
|---|---|---|---|---|---|
| 1 | Hướng dẫn định danh tài khoản cá nhân | Text link | | | https://www.facebook.com/GHNExpress/posts/pfbid099qgmj75J15pf5hDkW77Fz48ueiKdtByxvjceY5mmSEZdJBNuRwHNsGPnX5hJRvyl |
| 2 | Hướng dẫn định danh tài khoản doanh nghiệp | Text link | | | https://www.facebook.com/GHNExpress/posts/pfbid035zuq53mMFW9BFUrVWM4YV33Qh7APZNs1FEvwU1XK7WKa6cMFCpaepPpVx3bVzRe6l |
| 3 | Số điện thoại chủ shop | Freetext (số) | Có | Trống → báo "Vui lòng nhập số điện thoại.", khóa nút "Lấy OTP". Sai định dạng số điện thoại → báo lỗi tại trường | SĐT phải trùng với tài khoản GHN đã đăng ký |
| 4 | Mã OTP | Freetext (số) | Có | Trống/sai/hết hạn → xem bảng Lỗi/ngoại lệ | Hiện sau khi bấm "Lấy OTP"; label kèm số điện thoại đã che 2 đầu (vd "Mã OTP (đã gửi tới 09xx***789)"); kèm đồng hồ đếm ngược hết hạn (10 phút — theo BR-ghn-express-001) và link "Gửi lại OTP" (bật lại sau cooldown riêng, chưa xác nhận số giây — xem Open Questions) |
| 5 | Mã shop GHN | Freetext | Có | Trống → báo "Vui lòng nhập Mã shop GHN.", khóa nút "Kết nối" | Chỉ hỗ trợ shop GHN đã có sẵn — không có lựa chọn "tạo shop mới". Tương ứng trường `shop_id` trong API GHN "Thêm nhân viên bằng OTP" (affiliate/add-staff-by-otp) |

**Luồng xử lý:**

| Hạng mục | Nội dung |
|---|---|
| Mục tiêu | Cho phép chủ shop tự kết nối tài khoản GHN ngay trong EasyPOS, không cần thao tác ngoài hệ thống (giải quyết khó khăn ở Mục 2.4) |
| Tác nhân | Người có quyền cấu hình vận chuyển (thường là chủ shop) |
| Điều kiện tiên quyết | Đã đăng nhập; có quyền cấu hình vận chuyển; GHN đang ở trạng thái "Chưa kết nối" |

| Bước | Điều kiện để thực hiện | Người dùng làm gì | Hệ thống phản hồi gì |
|---|---|---|---|
| 1 | Không có | Vào Cấu hình vận chuyển, bấm "Kết nối" ở thẻ GHN | Mở modal kết nối, hiện 2 link hướng dẫn định danh tài khoản + ô nhập Số điện thoại chủ shop |
| 2 | Modal đang mở | Nhập số điện thoại, bấm "Lấy OTP" | Trống/sai định dạng → khóa nút, báo lỗi tại trường. Hợp lệ → gọi GHN gửi mã OTP tới số đã nhập, chuyển sang màn nhập OTP |
| 3 | Đã gửi OTP thành công | (Hệ thống tự động) | Hiện ô nhập Mã OTP (label kèm số đã che) + đồng hồ đếm ngược hết hạn, và ô nhập Mã shop GHN |
| 4 | Màn nhập OTP đang hiện | Nhập mã OTP và Mã shop GHN, bấm "Kết nối" | Thiếu OTP hoặc thiếu Mã shop GHN → khóa nút, báo lỗi tại trường tương ứng. Đủ dữ liệu → gọi GHN xác thực OTP và kiểm tra Mã shop GHN. Kết quả cụ thể xem bảng Lỗi/ngoại lệ bên dưới |
| 4b | Màn nhập OTP đang hiện | Bấm "Gửi lại OTP" | Đang trong cooldown → báo "Bạn vừa gửi mã, vui lòng thử lại sau {X} giây." (số giây cụ thể — xem Open Questions). Hết cooldown → GHN gửi mã OTP mới, khởi động lại đồng hồ đếm ngược hết hạn |
| 5 | Trước khi kết nối thành công | Bấm ✕/"Hủy" | Đóng modal, không lưu kết nối; mã OTP đã cấp vẫn còn hiệu lực tới khi hết hạn tự nhiên |
| 6 (tự động) | Kết nối thành công | (Hệ thống tự động) | Thẻ GHN chuyển sang "Đã kết nối"; toàn bộ thiết lập địa chỉ lấy hàng và cấu hình vận chuyển mặc định đang dùng chung cho Goship/SPX cũng tự động áp dụng cho GHN — không cần cấu hình lại riêng |

**Lỗi/ngoại lệ (kết quả bước 2 & 4):**

| Tình huống | Thông báo hiển thị | Hành động hệ thống |
|---|---|---|
| Số điện thoại sai định dạng | "Vui lòng nhập đúng số điện thoại." | Giữ nguyên modal, khóa nút "Lấy OTP" |
| Số điện thoại chưa có tài khoản GHN nào | "Số điện thoại này chưa đăng ký tài khoản GHN." | Giữ màn nhập số điện thoại, không gửi OTP |
| GHN lỗi hệ thống khi gửi OTP | "Không thể gửi mã OTP lúc này. Vui lòng thử lại sau." | Giữ màn nhập số điện thoại, cho thử lại |
| Mã OTP sai hoặc hết hạn | "Mã OTP không đúng hoặc đã hết hạn. Vui lòng kiểm tra lại hoặc gửi lại mã mới." | Giữ màn nhập OTP, giữ nguyên dữ liệu đã nhập |
| Mã shop GHN không tồn tại | "Mã shop GHN không tồn tại. Vui lòng kiểm tra lại." | Giữ màn, báo lỗi tại trường Mã shop GHN, không tạo kết nối |
| Số điện thoại đã xác thực không thuộc shop theo Mã shop GHN đã nhập | "Số điện thoại không thuộc shop này. Vui lòng kiểm tra lại Mã shop GHN." | Giữ màn, báo lỗi tại trường Mã shop GHN, không tạo kết nối |
| Shop theo Mã shop GHN đã được kết nối với EasyPOS trước đó | "Shop này đã được kết nối với EasyPOS." | Hiển thị trạng thái "Đã kết nối", không tạo kết nối trùng |
| GHN xác nhận thành công | "Kết nối Giao Hàng Nhanh thành công!" | Lưu thông tin kết nối (số điện thoại + mã shop GHN) và trạng thái kết nối, đóng modal |
| GHN trả lỗi khác hoặc kết quả chưa rõ | "Không thể kết nối lúc này. Vui lòng thử lại sau." | Giữ modal và dữ liệu đã nhập; KHÔNG tự động gửi lại thao tác; cho người dùng thử lại sau khi xác định được kết quả thật |

> Nguồn: GHN developer docs `affiliate/get-otp` và `affiliate/add-staff-by-otp`. GHN trả **cùng 1 mã lỗi** (`OTP_NOT_VALID`) cho cả 2 trường hợp OTP sai và OTP hết hạn — không phân biệt được qua API, nên gộp chung 1 thông báo thay vì tách riêng. Các tình huống Mã shop GHN ánh xạ theo mã lỗi GHN: không tồn tại → "Shop khong ton tai"; SĐT không thuộc shop → `CLIENT_NOT_BELONG_OF_SHOP`; đã là nhân viên/đã kết nối → `CLIENT_HAVE_EXISTED` (cả 2 — EasyPOS viết lại thành thông báo tiếng Việt thân thiện, không hiển thị nguyên văn message/code kỹ thuật từ GHN).

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-ghn-express-001 | Mã OTP xác thực tài khoản GHN có hiệu lực 10 phút (600 giây) kể từ khi gửi, hết hạn thì phải "Gửi lại OTP" để nhận mã mới (nguồn: GHN developer docs `affiliate/get-otp`, trường response `data.TTL`). Chưa xác nhận cooldown giữa 2 lần gửi và giới hạn số lần gửi/giờ — GHN không công bố trong tài liệu này; xem Open Questions. |

### 3.C.2 — FR-02: Tạo đơn vận chuyển GHN từ đơn bán hàng

**Màn hình:** Tại màn **Bán hàng**, tab "Chi tiết đơn hàng" + tab "ĐVVC" (màn hiện có cho Goship/SPX, bổ sung GHN vào danh sách đơn vị) — không phải màn/popup riêng.

| # | Tên trường | Định dạng | Bắt buộc? | Validate | Ghi chú |
|---|---|---|---|---|---|
| 1 | Địa chỉ người nhận (tên, SĐT, địa chỉ) | Theo quy tắc chung màn Chi tiết đơn hàng đã có | Có | Giống quy tắc chung đang áp dụng cho Goship/SPX | |
| 2 | Thông tin kiện hàng (cân nặng, kích thước) | Số | Có | Cân nặng tối đa 50kg; mỗi chiều dài/rộng/cao tối đa 200cm — vượt giới hạn báo lỗi tại trường tương ứng | |
| 3 | Thu hộ (COD) | Radio: "Thu hộ (COD)" / "Không COD" + số tiền | Không (mặc định "Không COD") | Số tiền tối đa theo BR-ghn-express-002 | Chỉ hiện ô nhập số tiền khi chọn "Thu hộ (COD)" |
| 4 | Bảo hiểm hàng hóa | Radio: "Mua bảo hiểm hàng hóa" / "Không mua" + giá trị khai báo | Không (mặc định "Không mua") | Giá trị khai báo tối đa theo BR-ghn-express-003; giá trị khai càng cao, phí bảo hiểm cộng thêm càng lớn | Chỉ hiện ô nhập giá trị khi chọn "Mua bảo hiểm hàng hóa" |
| 5 | Hình thức kiểm hàng | Radio: Không cho xem hàng / Cho xem không thử / Cho xem và thử hàng | Có | Mặc định chọn "Không cho xem hàng" | |
| 6 | Phương thức gửi hàng | Radio: GHN đến lấy tại shop (mặc định) / Gửi tại bưu cục GHN | Có | Chọn "Gửi tại bưu cục" thì phải chọn thêm địa điểm cụ thể — danh sách bưu cục lấy theo quận/huyện của địa chỉ lấy hàng đang dùng cho đơn | |
| 7 | Mã giảm giá GHN | Freetext | Không | | |
| 8 | Ghi chú cho tài xế | Freetext | Không | | |
| 9 | Khối lượng từng sản phẩm trong đơn | Số, đơn vị g/kg | Có — chỉ hiện khi tổng khối lượng kiện hàng (trường 2) từ 20kg trở lên | Phải khai đủ khối lượng cho tất cả sản phẩm trong đơn mới được thao tác tiếp trường 3-6; tổng khối lượng cộng dồn từ trường này phải khớp với khối lượng kiện hàng đã nhập ở trường 2 — lệch thì báo lỗi, chưa cho thao tác tiếp (BR-ghn-express-005) | Đơn vị (g/kg) hiển thị theo đơn vị cân nặng đã chọn sẵn cho sản phẩm đó ở khối thông tin sản phẩm bên trái — không có lựa chọn đổi đơn vị riêng tại đây; hệ thống tự cộng dồn thành "Tổng khối lượng đơn hàng" hiển thị read-only (BR-ghn-express-005) |

Ghi chú: gói dịch vụ (phân loại theo cân nặng) do hệ thống tự xác định từ cân nặng đã khai ở trường 2, không phải lựa chọn của nhân viên bán hàng — đã xác nhận GHN không có khái niệm tốc độ giao "Nhanh/Tiêu chuẩn" như SPX. Khi tổng khối lượng đạt từ 20kg trở lên (ngưỡng chuyển sang `service_type_id=5`), hệ thống bắt khai báo khối lượng riêng từng sản phẩm (trường 9) trước khi cho thao tác tiếp — xem chi tiết ở bước 4 trong luồng xử lý và BR-ghn-express-005.

**Luồng xử lý:**

| Hạng mục | Nội dung |
|---|---|
| Mục tiêu | Cho phép nhân viên bán hàng tạo vận đơn GHN ngay trong luồng bán hàng, so sánh phí với Goship/SPX trước khi chọn (giải quyết khó khăn ở Mục 2.4) |
| Tác nhân | Nhân viên bán hàng |
| Điều kiện tiên quyết | GHN đã kết nối (FR-01); đơn hàng chưa hủy/đóng và chưa có vận đơn GHN |

| Bước | Điều kiện để thực hiện | Người dùng làm gì | Hệ thống phản hồi gì |
|---|---|---|---|
| 1 | Không có | Tại màn Bán hàng, nhân viên bán hàng chọn vận chuyển cho đơn đang tạo (hoặc đơn đang xử lý dở) | Đơn đã hủy/đóng hoặc đã có vận đơn GHN → không cho tạo vận đơn mới, mở vận đơn hiện có nếu có hoặc báo đơn không đủ điều kiện |
| 2 | Đơn đủ điều kiện | Nhập địa chỉ người nhận + thông tin kiện hàng tại "Chi tiết đơn hàng", mở tab "ĐVVC" | Giữ nguyên thao tác so sánh phí đang có cho Goship/SPX; bổ sung GHN vào danh sách đơn vị |
| 3 | Đã đủ địa chỉ + kiện hàng | (Hệ thống tự động) | Gọi dịch vụ tính phí vận chuyển của GHN. GHN phục vụ địa chỉ và trả phí → hiện số phí để so sánh. GHN không phục vụ địa chỉ hoặc dịch vụ lỗi → hiện "Không khả dụng" kèm lý do theo cơ chế tab ĐVVC hiện có. Chưa nhận được kết quả tính phí → báo chưa tính được phí, cho thử lại, chưa cho chọn GHN |
| 4 | Phí GHN đã hiển thị hợp lệ | Chọn "GHN" trong danh sách | Hiện khối field riêng của GHN (bảng field ở trên). Nếu tổng khối lượng kiện hàng (trường 2) từ 20kg trở lên → hiện thêm cảnh báo "Đơn hàng có tổng khối lượng {X}kg (>20kg)" kèm nội dung "Vui lòng khai báo khối lượng cho từng mặt hàng để tiếp tục tạo vận đơn. Thông tin bên dưới sẽ được kích hoạt sau khi hoàn thành.", yêu cầu khai khối lượng riêng cho từng sản phẩm (trường 9); các trường Thu hộ, Bảo hiểm, Hình thức kiểm hàng, Phương thức gửi hàng (trường 3-6) bị khóa và hệ thống tự cộng dồn hiển thị "Tổng khối lượng đơn hàng" read-only tới khi khai đủ (BR-ghn-express-005). Số điện thoại/địa chỉ người nhận sai định dạng → "Vui lòng nhập đúng số điện thoại người nhận."; vượt cân nặng → "Cân nặng tối đa 50kg."; vượt kích thước → "Mỗi chiều (dài/rộng/cao) tối đa 200cm."; vượt COD → "Số tiền thu hộ tối đa 50.000.000đ."; vượt giá trị bảo hiểm → "Giá trị khai báo tối đa 5.000.000đ." — báo lỗi tại trường tương ứng, giữ dữ liệu, chưa cho tạo vận đơn; tổng khối lượng từng sản phẩm không khớp trường 2 → xem bảng Lỗi/ngoại lệ bên dưới |
| 5 | Đang ở khối field riêng GHN | Thay đổi COD hoặc bật/tắt/sửa giá trị bảo hiểm | Gọi lại dịch vụ tính phí, cập nhật phí dự kiến. Phí không tính được hoặc địa chỉ/dịch vụ không khả dụng → báo lỗi tại phần phí, khóa thao tác tiếp tục tới khi có phí hợp lệ |
| 6 | Phí GHN hợp lệ | Kiểm tra lại thông tin người gửi/nhận, kiện hàng, COD, bảo hiểm, hình thức kiểm hàng, phương thức gửi, người trả phí, bấm "Thanh toán" | Chuẩn bị gửi yêu cầu tạo vận đơn GHN cùng lúc hoàn tất thanh toán đơn bán |
| 7 | Đã bấm "Thanh toán" | (Hệ thống tự động) | Gửi yêu cầu tạo đơn hàng tới GHN — nội dung gửi đi xem bảng dưới đây; kết quả xem bảng Lỗi/ngoại lệ bên dưới |

**Nội dung gửi sang GHN khi tạo đơn (bước 7):**

| Nhóm | Thông tin gửi đi | Trường trong API GHN | Nguồn/ghi chú |
|---|---|---|---|
| Người gửi | Tên, số điện thoại, địa chỉ | `from_name`, `from_phone`, `from_address` (+ `from_ward_name`, `from_district_name`, `from_province_name`) | Mặc định theo địa chỉ lấy hàng đang dùng chung (FR-01 bước 5), không phải nhập lại |
| Người nhận | Tên, số điện thoại, địa chỉ | `to_name`, `to_phone`, `to_address` (+ `to_ward_name`, `to_district_name`, `to_province_name`) | Đã nhập ở bước 2 |
| Kiện hàng | Cân nặng, kích thước, mô tả hàng hóa | `weight`, `length`, `width`, `height`, `content` | Đã nhập ở bước 2 |
| Kiện hàng | Danh sách sản phẩm | `items[]` (`name`, `code`, `quantity`, `price`, kèm `weight`/kích thước riêng từng sản phẩm) | Lấy từ đơn bán hàng gốc — bắt buộc gửi kèm khi kiện hàng thuộc gói "Hàng nặng" (≥20kg/nhiều kiện); khối lượng riêng từng sản phẩm lấy từ trường 9, khai theo BR-ghn-express-005 |
| Dịch vụ | Gói dịch vụ theo cân nặng | `service_type_id` (2 = dưới 20kg, 5 = từ 20kg trở lên) | Hệ thống tự xác định từ cân nặng đã khai, không phải lựa chọn của nhân viên bán hàng |
| Thanh toán | Người trả cước (Shop/Người nhận) | `payment_type_id` (1 = Shop, 2 = Người nhận) | Theo cấu hình mặc định hoặc chọn riêng cho đơn |
| Thanh toán | Thu hộ (COD) và số tiền | `cod_amount` | Theo lựa chọn ở bước 4, nếu có |
| Thanh toán | Bảo hiểm hàng hóa và giá trị khai báo | `insurance_value` | Theo lựa chọn ở bước 4, nếu có |
| Thanh toán | Mã giảm giá GHN | `coupon` | Theo lựa chọn ở bước 4, nếu có |
| Giao nhận | Hình thức kiểm hàng | `required_note` (`KHONGCHOXEMHANG` / `CHOXEMHANGKHONGTHU` / `CHOTHUHANG`) | Theo lựa chọn ở bước 4 |
| Giao nhận | Phương thức gửi hàng (GHN lấy tại shop / bưu cục cụ thể) | `pick_station_id` (0 = GHN lấy tại shop; khác 0 = mã bưu cục) | Theo lựa chọn ở bước 4 |
| Giao nhận | Ghi chú cho tài xế | `note` | Theo lựa chọn ở bước 4, nếu có |
| Đối chiếu | Mã đơn nội bộ | `client_order_code` | Hệ thống tự sinh theo BR-ghn-express-004, dùng để chống tạo vận đơn trùng khi phải gọi lại |

**Lỗi/ngoại lệ (bước 4 và kết quả bước 7):**

| Tình huống | Thông báo hiển thị | Hành động hệ thống |
|---|---|---|
| (Bước 4) Tổng khối lượng khai báo từng sản phẩm (trường 9) không khớp khối lượng kiện hàng đã nhập ở trường 2 | "Tổng khối lượng khai báo từng sản phẩm ({Y}kg) không khớp với khối lượng kiện hàng đã nhập ({X}kg)." | Giữ dữ liệu đã khai, chưa mở khóa các trường Thu hộ, Bảo hiểm hàng hóa, Hình thức kiểm hàng, Phương thức gửi hàng (BR-ghn-express-005) |
| GHN trả lỗi kiểm tra dữ liệu | "Thông tin chưa hợp lệ, vui lòng kiểm tra lại {tên trường}." — chỉ rõ đúng trường/địa chỉ cần sửa | Giữ nguyên dữ liệu trên form để sửa |
| GHN xác nhận tạo thành công | "Tạo vận đơn GHN thành công. Mã vận đơn: {mã}." | Lưu mã vận đơn và phí GHN trả về; đơn chuyển trạng thái "Chờ lấy hàng" |
| Mất kết nối/timeout, hoặc EasyPOS không lưu được kết quả sau khi GHN đã tạo đơn | "Đang xác minh kết quả với GHN, vui lòng đợi trong giây lát." | Giữ đơn ở trạng thái "Đang xác minh", KHÔNG gọi tạo đơn lần nữa; đối chiếu bằng mã đơn nội bộ (BR-ghn-express-004) với GHN trước khi cho thử lại, tránh tạo vận đơn trùng |
| GHN từ chối do kết nối hết hiệu lực hoặc cấu hình shop không còn hợp lệ | "Kết nối GHN đã hết hiệu lực. Vui lòng kết nối lại." | Giữ nguyên đơn bán, không tạo vận đơn |

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-ghn-express-002 | Thu hộ (COD) tối đa 50.000.000đ/đơn (giới hạn cố định từ GHN). |
| BR-ghn-express-003 | Bảo hiểm hàng hóa — giá trị khai báo tối đa 5.000.000đ/đơn (giới hạn cố định từ GHN). |
| BR-ghn-express-004 | Mỗi đơn vận chuyển GHN dùng 1 mã đơn nội bộ riêng để đối chiếu với GHN khi cần thử lại sau lỗi/timeout, tránh tạo vận đơn trùng (tham chiếu ở FR-02 bước 7 khi mất kết nối/timeout). |
| BR-ghn-express-005 | Đơn hàng có tổng khối lượng kiện hàng từ 20kg trở lên (`service_type_id=5`): bắt buộc khai báo khối lượng riêng cho từng sản phẩm trong đơn (trường 9) trước khi cho thao tác các trường Thu hộ, Bảo hiểm hàng hóa, Hình thức kiểm hàng, Phương thức gửi hàng; hệ thống tự cộng dồn thành "Tổng khối lượng đơn hàng" hiển thị read-only. Tổng này phải khớp với khối lượng kiện hàng đã nhập ở trường 2 (khối thông tin sản phẩm bên trái) — lệch thì báo lỗi, chưa cho thao tác tiếp trường 3-6 (xem bảng Lỗi/ngoại lệ). |

### 3.C.3 — FR-04: Xem chi tiết vận đơn

**Màn hình:** Popup "Chi tiết vận đơn", gồm 2 tab: "Thông tin vận đơn" và "Lịch sử giao hàng". Mở từ màn Danh sách đơn hàng/Chi tiết đơn hàng. Popup **chỉ xem (view-only)** — không có nút thao tác thay đổi dữ liệu (Đóng/Xem đơn hàng/Xác nhận hàng hoàn, In vận đơn...); chỉ có nút **Copy** ở góc dưới bên trái popup để sao chép mã đơn hàng.

**Nội dung hiển thị — tab "Thông tin vận đơn":**

| Nhóm | Thông tin hiển thị | Trường API | Nguồn/ghi chú |
|---|---|---|---|
| Đơn hàng gốc | Danh sách sản phẩm (tên, số lượng, đơn giá), Tổng tiền thu | — (không phải field GHN) | Lấy từ đơn bán hàng gốc đã gắn với vận đơn này |
| Chung | Mã vận đơn | `order_code` | Do GHN cấp khi tạo đơn thành công (FR-02) |
| Chung | Đơn vị vận chuyển | — | Cố định "GHN" |
| Chung | Trạng thái | `status` | Trạng thái GHN hiện tại, gom theo bảng ánh xạ 4 nhóm (xem BR-ghn-express-006) |
| Chung | Ngày tạo | — | EasyPOS tự ghi nhận khi tạo vận đơn thành công, không phải field GHN |
| Chung | Ngày giao dự kiến | `expected_delivery_time` | GHN trả về khi tạo đơn |
| Chung | Mã đơn nội bộ | `client_order_code` | Theo BR-ghn-express-004 |
| Chung | Hình thức kiểm hàng | `required_note` | Theo lựa chọn đã chọn ở FR-02 |
| Chung | Phương thức gửi hàng | `pick_station_id` | Theo lựa chọn đã chọn ở FR-02 |
| Người gửi/nhận | Tên, số điện thoại, địa chỉ | `from_name`/`from_phone`/`from_address`, `to_name`/`to_phone`/`to_address` | Người gửi mặc định theo hồ sơ shop; người nhận theo thông tin đã nhập ở FR-02 |
| Chi phí | Tổng phí, phí dịch vụ, phí bảo hiểm, phí thu hộ, phí bưu cục, phụ phí vùng xa, giảm giá voucher, phí hoàn (nếu có) | `total`, `service_fee`, `insurance_fee`, `cod_fee`, `pick_station_fee`, `pick_remote_areas_fee`/`deliver_remote_areas_fee`, `coupon_value`, `return`/`r2s_fee` | GHN trả về khi tính phí/tạo đơn (FR-02) |
| Chi phí | Người trả cước | `payment_type_id` | Shop / Người nhận, theo cấu hình mặc định hoặc lựa chọn riêng của đơn |
| Kiện hàng | Cân nặng, kích thước, mô tả hàng hóa | `weight`, `length`, `width`, `height`, `content` | Theo thông tin đã nhập ở FR-02 |
| Thanh toán | Tiền thu hộ (COD), tiền thu khi giao thất bại | `cod_amount`, `cod_failed_amount` | Theo thông tin đã nhập ở FR-02 |

*(Đã xác nhận GHN có dịch vụ "Lấy thông tin đơn hàng" riêng — EasyPOS gọi dịch vụ này khi mở popup để làm mới dữ liệu, thay vì chỉ dựa vào dữ liệu đã lưu khi tạo đơn.)*

**Nội dung hiển thị — tab "Lịch sử giao hàng":**

Hiển thị timeline các lần GHN cập nhật trạng thái, kèm thời điểm tương ứng. Timeline được dựng từ chuỗi cập nhật đã nhận được, không phải 1 trường trạng thái tĩnh.

**Luồng xử lý:**

| Hạng mục | Nội dung |
|---|---|
| Mục tiêu | Cho phép nhân viên bán hàng/chủ shop theo dõi trạng thái vận chuyển GHN tập trung trong EasyPOS (giải quyết khó khăn ở Mục 2.4) |
| Tác nhân | Hệ thống (nhận cập nhật từ GHN, chạy ngầm); Nhân viên bán hàng/chủ shop (xem) |
| Điều kiện tiên quyết | Đơn đã có vận đơn GHN (FR-02) |

| Bước | Điều kiện để thực hiện | Người dùng làm gì | Hệ thống phản hồi gì |
|---|---|---|---|
| 1 | Không có | Mở "Chi tiết vận đơn" từ danh sách/chi tiết đơn hàng | Hiện popup, mặc định ở tab "Thông tin vận đơn" |
| 2 | Popup đang mở | Chuyển sang tab "Lịch sử giao hàng" | Hiện timeline các lần cập nhật trạng thái đã nhận, kèm thời điểm |
| 3 (ngầm) | Không có | (Không cần người dùng mở popup) | GHN gửi thông báo mỗi khi trạng thái đơn thay đổi; hệ thống tự cập nhật — xem bảng Lỗi/ngoại lệ bên dưới |
| 4 | Popup đang mở | Bấm nút Copy cạnh "Mã đơn hàng" ở góc dưới bên trái popup | Sao chép mã đơn hàng vào clipboard |

**Lỗi/ngoại lệ (xử lý cập nhật trạng thái từ GHN):**

| Tình huống | Hành động hệ thống |
|---|---|
| Cập nhật khớp đúng mã vận đơn/đơn nội bộ | Cập nhật trạng thái hiện tại và thêm vào lịch sử |
| Cập nhật trùng lặp (GHN gửi lại) | Không tạo thêm dòng lịch sử trùng |
| Cập nhật không khớp đơn nào hoặc không hợp lệ | Không cập nhật nhầm đơn khác; ghi nhận riêng để kiểm tra |
| Cập nhật đến sai thứ tự hoặc cũ hơn trạng thái hiện tại | Không làm lùi trạng thái đơn đang hiển thị; vẫn lưu vào lịch sử |
| Cập nhật không đến hoặc đến trễ | Giữ nguyên trạng thái gần nhất, hiển thị thời điểm cập nhật cuối cùng; không tự suy đoán trạng thái mới |
| Trạng thái GHN trả về chưa có trong bảng ánh xạ nhóm | Hiển thị đúng trạng thái GHN trả về; không tự xếp nhầm vào nhóm Ngoại lệ, Hoàn trả hoặc Hủy |

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-ghn-express-006 | Trạng thái vận đơn GHN được gom vào 4 nhóm hiển thị dùng chung với các đơn vị vận chuyển khác: **Giao đi** (đang xử lý/đang giao/đã giao — theo dõi bình thường), **Ngoại lệ** (giao thất bại, hư hỏng, thất lạc... — cảnh báo nổi bật), **Hoàn trả** (đơn tự chuyển sang luồng hoàn — ngoài phạm vi SRS này, xem FR-06), **Hủy** (đóng luồng giao, vẫn giữ lịch sử). Khi trạng thái nhóm Giao đi đạt "Giao thành công" và đơn có thu hộ, dữ liệu COD được dùng cho đối soát (xem Mục 3.C.4 — FR-07 Luồng xử lý). |

### 3.C.4 — FR-07: Đối soát COD (Luồng xử lý)

> Lấy nguyên văn từ Confluence "[Tích hợp Giao Hàng Nhanh](https://confluence-sds.softdreams.vn:8090/spaces/EP/pages/55873982/Tích+hợp+Giao+Hàng+Nhanh) — Mục 4.7.2. Luồng xử lý" (version 98, 2026-10-12), chỉ phần Luồng xử lý — chưa gồm Mục 4.7.1 Màn hình và 4.7.3 Quy tắc nghiệp vụ của FR-07. Các mã **BR-01 đến BR-11** dưới đây là đánh số riêng của Confluence cho FR-07 (định nghĩa tại Mục 4.7.3, chưa đưa vào tài liệu này) — **không phải** `BR-ghn-express-00X` đang dùng cho FR-01/FR-02 ở trên, tránh nhầm lẫn khi đối chiếu.

**Khung nghiệp vụ:**

| Hạng mục | Mô tả |
|---|---|
| Mục đích UC | Đối chiếu COD và phí vận chuyển của các vận đơn GHN đã kết thúc giữa số EasyPOS ghi nhận lúc tạo vận đơn (dữ liệu đầu) và số GHN ghi nhận thực tế (dữ liệu cuối), rồi lưu thành phiếu đối soát. |
| Tác nhân | Kế toán, chủ shop (người có quyền đối soát, BR-11). |
| Điều kiện kích hoạt | Người dùng bấm "Tạo phiếu đối soát" ở màn Danh sách phiếu đối soát, hoặc Xem / Tải / Xóa một phiếu đã có. |
| Điều kiện tiên quyết | Cửa hàng đã kết nối GHN (FR-01); có vận đơn GHN thoả BR-01. |
| Kết quả | Thành công: phiếu đối soát được lưu gồm dữ liệu đầu, dữ liệu cuối và chênh lệch của từng vận đơn; các vận đơn trong phiếu được đánh dấu đã đối soát (BR-10). Thất bại: không lưu phiếu, vận đơn vẫn ở trạng thái chưa đối soát. |

**Main flow – Luồng chính:**

| Bước | Hành động người dùng | Phản hồi hệ thống |
|---|---|---|
| 1 | Mở màn Danh sách phiếu đối soát | Hệ thống kiểm tra quyền (BR-11) và hiển thị các phiếu trong khoảng ngày mặc định. |
| 2 | Bấm "Tạo phiếu đối soát", chọn Đơn vị vận chuyển "Giao Hàng Nhanh" và khoảng ngày tạo | Hệ thống hiển thị Bước 1 với các vận đơn GHN của cửa hàng thoả BR-01, kèm **dữ liệu đầu** đã lưu lúc tạo vận đơn (BR-02). Bước này chưa lấy số liệu từ GHN. |
| 3 | Tick chọn vận đơn, bấm "Tiếp tục" | Hệ thống hiện tiến độ và lấy **dữ liệu cuối** của từng vận đơn đã chọn từ GHN qua API "Thông tin đơn" và API "Phí của đơn hàng" (BR-03, BR-08). |
| 4 | — | Hệ thống kiểm tra trạng thái GHN trả về vẫn thoả BR-01; tính Lệch COD, Lệch phí, Chênh lệch (BR-05); xác định kết quả từng dòng (BR-04) và gắn nhãn "Cần kiểm tra" (BR-06); đặt Mã phiếu dự kiến (BR-09). Chưa lưu gì. |
| 5 | — | Hệ thống hiển thị Bước 2 với bảng so sánh và tổng số liệu. |
| 6 | Kiểm tra số liệu, nhập Ghi chú (nếu cần), bấm "Tạo phiếu" | Hệ thống kiểm tra quyền (BR-11) và thời hạn của dữ liệu cuối (BR-07), tự tính lại chênh lệch và tổng từ dữ liệu cuối đã lấy ở bước 3, rồi lưu cùng lúc: phiếu và tổng số liệu, các dòng được tính vào phiếu, và đánh dấu các vận đơn đó đã đối soát (BR-09, BR-10). Không lấy lại số liệu từ GHN. Hệ thống báo "Tạo phiếu đối soát thành công.", đóng popup, phiếu mới hiện đầu danh sách. |

**Alternative flow – Luồng rẽ nhánh:**

| Bước | Điều kiện | Phản hồi hệ thống |
|---|---|---|
| 1a | Bấm icon Xem ở một phiếu | Hệ thống mở Chi tiết phiếu (màn ③) với số liệu đã lưu, không lấy lại từ GHN. |
| 1b | Bấm icon Tải ở một phiếu | Hệ thống xuất file phiếu đối soát gồm thông tin phiếu và danh sách vận đơn như màn ③, theo mẫu file đang dùng cho SPX. |
| 1c | Bấm icon Xóa ở một phiếu, rồi xác nhận "Xóa phiếu đối soát {mã}? Các vận đơn trong phiếu sẽ quay về trạng thái chưa đối soát." | Hệ thống kiểm tra quyền (BR-11), xóa phiếu và đưa các vận đơn trong phiếu về chưa đối soát (BR-10), rồi báo "Đã xóa phiếu đối soát." |
| 2a | Không có vận đơn nào thoả BR-01 trong khoảng ngày đã chọn | Bảng Bước 1 hiện "Không có vận đơn cần đối soát". |
| 2b | Bấm "Hủy" (Bước 1) hoặc "✕" (Bước 1 hay Bước 2) | Hệ thống đóng popup, không lưu gì. |
| 2c | Bấm "Chọn toàn bộ vận đơn phù hợp" hoặc tick khiến số vận đơn đã chọn vượt giới hạn (BR-08) | Hệ thống chỉ chọn đến giới hạn và báo "Mỗi phiếu đối soát tối đa {n} vận đơn." |
| 3a | Bấm "Hủy" hoặc "✕" khi đang lấy dữ liệu cuối | Hệ thống đóng popup, dừng lấy số liệu của các vận đơn còn lại, bỏ qua kết quả GHN trả về sau đó. Không lưu gì. |
| 3b | Vận đơn Giao một phần (C12) | Hệ thống lấy thêm phí của vận đơn hoàn một phần qua API "Phí của đơn hàng" và cộng vào Phí ĐVVC của dòng (BR-03). |
| 5a | Dòng "Chưa chuyển COD" | Dòng không được tính vào tổng và không được lưu vào phiếu; vận đơn vẫn chưa đối soát để đối soát lần sau (BR-04). |
| 5b | Bấm icon Xóa ở một dòng | Dòng được bỏ khỏi phiếu, tổng tính lại. Vận đơn vẫn chưa đối soát. |
| 5c | Bấm "Quay lại" | Hệ thống về Bước 1, giữ các vận đơn đã chọn. Bấm "Tiếp tục" lần nữa thì số liệu được lấy lại từ GHN từ đầu. |

**Exception flow – Luồng lỗi:**

| Bước | Điều kiện | Thông báo hiển thị | Phản hồi hệ thống |
|---|---|---|---|
| 1d | Người dùng không có quyền đối soát | Không hiện nút "Tạo phiếu đối soát" và icon Xóa. Nếu vẫn thực hiện được thao tác thì báo "Bạn không có quyền thực hiện thao tác này." | Hệ thống từ chối, không thay đổi dữ liệu (BR-11). |
| 3c | GHN báo vận đơn không tồn tại | Kết quả "Lỗi lấy dữ liệu", tooltip: "Không tìm thấy vận đơn trên GHN." | Không thử lại. Dòng không được tính vào phiếu. |
| 3d | GHN báo vận đơn không thuộc tài khoản GHN đang kết nối | Kết quả "Lỗi lấy dữ liệu", tooltip: "Vận đơn không thuộc tài khoản GHN đang kết nối." | Không thử lại. Dòng không được tính vào phiếu. |
| 3e | GHN từ chối vì kết nối GHN của cửa hàng đã hết hiệu lực | "Kết nối GHN đã hết hiệu lực. Vui lòng kết nối lại." | Hệ thống dừng lấy số liệu cho toàn bộ vận đơn, giữ người dùng ở Bước 1 với các vận đơn đã chọn. |
| 3f | GHN đang lỗi hoặc không phản hồi kịp, sau khi đã thử lại theo BR-08 | Kết quả "Lỗi lấy dữ liệu", tooltip: "GHN đang lỗi, vui lòng thử lại." | Dòng không được tính vào phiếu; có link "Lấy lại" (luồng 5b). |
| 4a | Trạng thái GHN trả về không còn thoả BR-01 | "Có {n} vận đơn đã đổi trạng thái và được bỏ khỏi phiếu." | Hệ thống cập nhật trạng thái các vận đơn đó theo GHN và bỏ chúng khỏi Bước 2. Vận đơn vẫn chưa đối soát. |
| 6a | Có vận đơn vừa được người khác đưa vào phiếu khác trong lúc đang tạo phiếu | "Có vận đơn đã được đối soát ở phiếu khác. Vui lòng kiểm tra lại." | Không lưu gì của phiếu này. Hệ thống bỏ các vận đơn đó khỏi Bước 2. |
| 6b | Không lưu được phiếu | "Không thể tạo phiếu đối soát. Vui lòng thử lại." | Không lưu phần nào của phiếu, không đánh dấu vận đơn. Giữ nguyên Bước 2 để người dùng thử lại. |

### 3.D Ảnh hưởng

| Phạm vi | Tên nghiệp vụ/tab bị ảnh hưởng | Mức độ | Mô tả ảnh hưởng cụ thể |
|---|---|---|---|
| Nội bộ | Cài đặt > Cấu hình vận chuyển (Tích hợp bên thứ 3) | Cao | Bổ sung thẻ/khối "GHN" cạnh Goship, SPX Express đã có — thêm trạng thái Đã/Chưa kết nối và thao tác Kết nối |
| Nội bộ | Đơn hàng (tạo đơn — tab ĐVVC, danh sách đơn hàng, chi tiết đơn hàng) | Cao | Bổ sung GHN vào danh sách đơn vị vận chuyển để so sánh phí khi tạo đơn; bổ sung hiển thị trạng thái/mã vận đơn GHN và popup "Chi tiết vận đơn" GHN trên danh sách và chi tiết đơn, dùng chung cơ chế đang có cho Goship/SPX |
| Nội bộ | Bán hàng > Thanh toán | Trung bình | Hành động "Thanh toán" khi đơn đã chọn GHN ở tab ĐVVC sẽ kiêm luôn gửi yêu cầu tạo vận đơn GHN — cần đảm bảo luồng thanh toán hiện có xử lý thêm bước này mà không chặn các trường hợp không dùng GHN |
| Nội bộ | Báo cáo / Đối soát vận chuyển | Trung bình | Trạng thái "Giao thành công" + dữ liệu COD từ FR-04 là đầu vào cho đối soát COD GHN (Mục 3.C.4 — FR-07 Luồng xử lý); màn hình và Quy tắc nghiệp vụ chi tiết của FR-07 vẫn ngoài phạm vi SRS này, cần phối hợp khi triển khai |
| Nội bộ | Cài đặt > Phân quyền | Thấp | Chưa phát hiện cần quyền mới riêng cho GHN — giả định dùng chung quyền "Cấu hình vận chuyển" đã có cho Goship/SPX; cần xác nhận lại với BA/PM phụ trách phân quyền |

## 4. Yêu cầu phi chức năng

> Theo file đảm bảo yêu cầu hiệu năng, bảo mật chung của dự án.

## Open Questions

Sau PIVOT lần 2 (2026-10-19, theo Figma node 7644:19108), FR-01 quay lại dùng OTP + Mã shop GHN thay cho Token API — các câu hỏi đã đóng trong giai đoạn Token API (tra cứu `shop_id` theo nghĩa cũ, bước "Chọn chi nhánh") **hết liên quan** vì cơ chế đó không còn áp dụng.

- [x] Thời hạn hiệu lực mã OTP: **10 phút (600 giây)** — xác nhận qua GHN developer docs `affiliate/get-otp`, trường response `data.TTL` (đã đưa vào BR-ghn-express-001 và field #4).
- [x] Nội dung thông báo lỗi: đã xác nhận qua GHN developer docs `affiliate/get-otp` + `affiliate/add-staff-by-otp` (mã lỗi `OTP_NOT_VALID`, `CLIENT_NOT_BELONG_OF_SHOP`, `CLIENT_HAVE_EXISTED`, "Shop khong ton tai") — đã viết lại bảng Lỗi/ngoại lệ FR-01 theo đúng các case này.
- [ ] Cooldown giữa 2 lần "Gửi lại OTP" là bao nhiêu giây, và có giới hạn số lần gửi OTP/giờ cho 1 số điện thoại không? — **không có trong tài liệu GHN đã đọc**, cần hỏi trực tiếp GHN/dev phụ trách hoặc test thực tế.
