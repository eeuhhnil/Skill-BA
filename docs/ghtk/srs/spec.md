# SRS — Tích hợp GHTK (Giao Hàng Tiết Kiệm): Kết nối tài khoản, Tạo đơn vận chuyển, In vận đơn, Xem chi tiết vận đơn, Hủy đơn, Hiệu chỉnh đơn hàng, Đối soát COD

> Phạm vi tài liệu này: **FR-01 đến FR-07** — theo đánh số tại `docs/ghtk/flow-mau/flow.md` (viết dựa trên tài liệu GHTK OpenAPI `api.ghtk.vn/docs/submit-order/` + tài liệu "Submit Ticket" `pro-docs.ghtk.vn/91-g5-api/`, đã xác nhận bổ sung trực tiếp với GHTK ngày 2026-10-28). **Sửa lại so với bản nháp trước:** từng kết luận sai "GHTK không có API hiệu chỉnh đơn hàng" — thực ra có, chỉ nằm ở 1 trang tài liệu riêng (hệ thống "Ticket") chưa rà tới ban đầu; nay đã bổ sung đầy đủ FR-06 (Hiệu chỉnh đơn hàng), đẩy "Đối soát COD" từ FR-06 xuống **FR-07**. **FR-08 (Hoàn trả hàng)** nằm ngoài phạm vi tài liệu này — nhiều điểm chưa xác nhận được với GHTK (ngưỡng tự động chuyển hoàn, API xác nhận nhận hàng hoàn), xem `docs/ghtk/flow-mau/flow.md`, sẽ ra SRS riêng khi có thêm xác nhận.

## 1. Mục đích

Cho phép chủ shop kết nối tài khoản GHTK đã có sẵn ngay trong EasyPOS chỉ bằng Email + Mật khẩu (không cần rời khỏi app), và cho phép nhân viên bán hàng tạo đơn giao hàng qua GHTK ngay tại màn Bán hàng — so sánh phí với Goship/SPX/GHN/Ahamove/VNPost/J&T đang có.

## 2. Câu chuyện nghiệp vụ

*(Bỏ qua Mục 2.1 "Đặc điểm khách hàng" — đây là cải tiến chung cho mọi khách hàng dùng EasyPOS, không xuất phát từ yêu cầu của 1 khách hàng cụ thể.)*

### 2.2 Bối cảnh — khách hàng đang làm gì, vướng ở đâu

EasyPOS hiện đã tích hợp trực tiếp 6 đơn vị vận chuyển tại màn Bán hàng/Đơn hàng: **Goship** (đa hãng), **SPX Express**, **GHN**, **Ahamove**, **VNPost** và **J&T Express** — seller chọn đơn vị, hệ thống so sánh phí, tạo vận đơn, theo dõi trạng thái ngay trong EasyPOS (nguồn: `docs/_shared/easypos-base-knowledge.md` Mục 2.15/2.17; chi tiết từng đối tác tại `docs/ghn-express/srs/spec.md`, `docs/ahamove/srs/spec.md`, `docs/vnpost/srs/spec.md`, `docs/jt-express/srs/spec.md`).

Với **GHTK** — một trong các đơn vị vận chuyển phổ biến nhất thị trường bán lẻ/TMĐT Việt Nam — EasyPOS hiện **chưa có kênh tích hợp trực tiếp** nào. Seller muốn gửi hàng qua GHTK phải thao tác hoàn toàn bên ngoài EasyPOS: tự tạo đơn trên web khách hàng GHTK, tự nhập lại địa chỉ/sản phẩm đã có sẵn trong đơn bán, và không có cách nào so sánh phí GHTK với các đối tác đã tích hợp ngay trong luồng bán hàng.

### 2.3 Phần mềm đã/chưa đáp ứng

- **Đã đáp ứng:** Tạo đơn, so sánh phí cho Goship, SPX Express, GHN, Ahamove, VNPost và J&T ngay trong màn Bán hàng/Đơn hàng.
- **Chưa đáp ứng:** Không có cách kết nối tài khoản GHTK hay tạo đơn GHTK trong EasyPOS.
- **Cấu trúc nghiệp vụ liên quan:** GHTK cung cấp hẳn 1 mô hình B2C/Partner riêng cho các nền tảng phục vụ nhiều shop như EasyPOS — khác hẳn GHN (OTP qua SMS để tham gia shop có sẵn), Ahamove (tạo tài khoản con + mã kích hoạt SMS), VNPost (Username/Password/Mã KH CMS cấp theo hợp đồng). Với GHTK, EasyPOS (đã đăng ký làm đối tác B2C, có Token B2C cấp hệ thống) tự thay shop gọi API **lấy token của tài khoản GHTK đã có sẵn** (`POST /services/shops/token`, chỉ cần Email + Mật khẩu đăng nhập GHTK của shop) — không OTP, không SMS, không cần shop rời khỏi EasyPOS. GHTK có thêm API tự tạo tài khoản mới hộ shop (`shops/add`), nhưng **EasyPOS chủ động không dùng** — shop chưa có tài khoản GHTK thì chỉ dẫn link hướng dẫn tự đăng ký (`https://ghtk.vn/blog/huong-dan-dang-ky-ghtk/`), cùng cách tiếp cận với GHN/VNPost. Địa chỉ gửi/nhận của GHTK dùng **tên chữ tự do** (Tỉnh/Quận/Phường), không cần bảng mã ánh xạ nội bộ như GHN/VNPost — đơn giản hóa đáng kể khâu địa chỉ.

### 2.4 Khó khăn đang gặp phải

Coi như chưa có khách hàng EasyPOS nào dùng GHTK qua EasyPOS trước đó — không có số liệu đo lường được để trích dẫn. Lý do triển khai là **mở rộng danh mục đơn vị vận chuyển tích hợp sẵn** sang một trong các đơn vị phổ biến nhất thị trường, đáp ứng nhu cầu shop đang dùng GHTK ngoài EasyPOS mà không phải thao tác tay trên 2 hệ thống.

### 2.5 Mong muốn

- Chủ shop muốn kết nối trực tiếp tài khoản GHTK ngay trong EasyPOS, chỉ cần dán đúng 1 Token.
- Nhân viên bán hàng muốn tạo đơn giao GHTK ngay tại màn bán hàng, so sánh phí với Goship/SPX/GHN/Ahamove/VNPost/J&T, để chọn phương án tối ưu cho khách.

*(Mục 3.A User Story — bỏ qua: mong muốn từng actor đã rõ ở Mục 2.5, luồng ở Mục 3 đã ghi rõ tác nhân từng bước.)*

*(Mục 3.B Giải pháp sơ bộ:)* Giải pháp gồm 2 phần liên kết theo trình tự sử dụng: (1) chủ shop kết nối tài khoản GHTK đã có sẵn một lần bằng Email + Mật khẩu (shop chưa có tài khoản thì tự đăng ký theo link hướng dẫn trước); (2) nhân viên bán hàng dùng kết nối đó để tạo đơn vận chuyển GHTK ngay trong luồng bán hàng, có so sánh phí với Goship/SPX/GHN/Ahamove/VNPost/J&T.

## 3. Giải pháp & ảnh hưởng

> **Phạm vi áp dụng:** Áp dụng mọi loại hình kinh doanh, trừ **Xăng dầu** và **Taxi** — giống quy tắc đang áp dụng cho SPX Express/GHN/Ahamove/VNPost/J&T.

Figma: https://www.figma.com/design/7yOQ1RJx3slIOkZeT2j7sY/EasyPos---KhanhBui---Design?node-id=11231-190279&p=f&t=0Er9fA4nPbqywAM8-0


### 3.C.1 — FR-01: Kết nối tài khoản GHTK

**Màn hình:** Thẻ "GHTK" tại màn Cấu hình vận chuyển (Cài đặt) hiện khối giới thiệu kèm dòng "Chưa có tài khoản GHTK?" + link "Hướng dẫn đăng ký tài khoản GHTK" (trỏ `https://ghtk.vn/blog/huong-dan-dang-ky-ghtk/`, mở tab mới), nút "Kết nối" mở modal "Kết nối tài khoản GHTK".

| # | Tên trường | Định dạng | Bắt buộc? | Validate | Ghi chú |
|---|---|---|---|---|---|
| 1 | Link "Hướng dẫn đăng ký tài khoản GHTK" | Text link | | | `https://ghtk.vn/blog/huong-dan-dang-ky-ghtk/` — EasyPOS không tự tạo tài khoản hộ shop, chỉ dẫn ra bài hướng dẫn đăng ký chính thức của GHTK |
| 2 | Email | Freetext | Có | Trống → "Vui lòng nhập Email.", khóa nút | Email đăng nhập tài khoản GHTK đã có sẵn của shop |
| 3 | Mật khẩu | Freetext (ẩn ký tự, có nút hiện/ẩn) | Có | Trống → "Vui lòng nhập Mật khẩu.", khóa nút | Mật khẩu đăng nhập GHTK — không phải Token |

**Luồng xử lý:**

| Hạng mục | Nội dung |
|---|---|
| Mục tiêu | Cho phép chủ shop kết nối tài khoản GHTK đã có sẵn ngay trong EasyPOS chỉ bằng Email + Mật khẩu, không cần thao tác xác thực nhiều bước (giải quyết khó khăn ở Mục 2.4) |
| Tác nhân | Người có quyền cấu hình vận chuyển (thường là chủ shop) |
| Điều kiện tiên quyết | Đã đăng nhập; có quyền cấu hình vận chuyển; GHTK đang ở trạng thái "Chưa kết nối"; shop đã có tài khoản GHTK (tự đăng ký theo link hướng dẫn nếu chưa có); EasyPOS đã đăng ký làm đối tác B2C với GHTK (có Token B2C cấp hệ thống — mặc định đã có sẵn, thuộc bước hạ tầng/hợp đồng nội bộ) |

| Bước | Điều kiện để thực hiện | Người dùng làm gì | Hệ thống phản hồi gì |
|---|---|---|---|
| 1 | Không có | Vào Cấu hình vận chuyển, bấm "Kết nối" ở thẻ GHTK | Mở modal "Kết nối tài khoản GHTK", hiện link hướng dẫn đăng ký + 2 ô nhập Email/Mật khẩu |
| 2 | Modal đang mở | Nhập Email + Mật khẩu tài khoản GHTK đã có, bấm "Kết nối" | Thiếu trường → khóa nút, báo lỗi tại trường. Đủ dữ liệu → gọi `POST /services/shops/token` (header `Token` = Token B2C của EasyPOS) với email/password vừa nhập |
| 3 | Trước khi kết nối thành công | Bấm ✕/"Hủy" | Đóng modal, không lưu kết nối |
| 4 (tự động) | Kết nối thành công | (Hệ thống tự động) | Lưu `data.code` (mã shop) + `data.token` (token riêng của shop); gọi tiếp `GET /services/shipment/list_pick_add` lấy danh sách địa chỉ lấy hàng tham khảo; thẻ GHTK chuyển "Đã kết nối"; báo "Kết nối GHTK thành công!", đóng modal; thiết lập địa chỉ lấy hàng dùng chung cho Goship/SPX/GHN/Ahamove/VNPost/J&T cũng tự động áp dụng cho GHTK (gửi dạng tên chữ, không cần đối chiếu `pick_address_id`) |

**Lỗi/ngoại lệ (kết quả bước 2):**

| Tình huống | Thông báo hiển thị | Hành động hệ thống |
|---|---|---|
Bất kỳ lý do từ chối nào từ GHTK (`success: false`) — sai email/mật khẩu, tài khoản chưa đủ điều kiện B2C, hoặc lý do khác chưa xác nhận được | "Email hoặc mật khẩu không đúng. Vui lòng kiểm tra lại." | Giữ modal và dữ liệu đã nhập — **quyết định (v1, đã chốt):** không phân biệt rạch ròi từng lý do cụ thể. Tài liệu GHTK không có ví dụ response thật cho case "tài khoản chưa đủ điều kiện B2C" nên không đưa giả định đó vào nội dung thông báo hiển thị |
| Lỗi hệ thống/mất kết nối (`500`/timeout) | "Không thể kết nối lúc này. Vui lòng thử lại sau." | Giữ modal và dữ liệu đã nhập |
| Thành công (`success: true`) | "Kết nối GHTK thành công!" | Lưu `data.code`/`data.token`, đóng modal |
| Token của shop hết hiệu lực khi gọi API nghiệp vụ sau này | — | Báo "Kết nối GHTK đã hết hiệu lực. Vui lòng kết nối lại." (chạy lại FR-01) |

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-ghtk-001 | Kết nối GHTK dùng mô hình B2C/Đa tài khoản: mỗi shop có 1 tài khoản + token GHTK riêng. EasyPOS **chỉ hỗ trợ liên kết tài khoản đã có sẵn** qua `POST /services/shops/token` (Email+Mật khẩu, header `Token` = Token B2C của EasyPOS) — không tự tạo tài khoản mới hộ shop; shop chưa có tài khoản thì EasyPOS dẫn link hướng dẫn đăng ký (`https://ghtk.vn/blog/huong-dan-dang-ky-ghtk/`). Không OTP/SMS. |
| BR-ghtk-002 | Lưu ý: "API lấy token" là tên nội bộ của **endpoint** GHTK (`POST /services/shops/token`) EasyPOS gọi ngầm sau khi shop nhập Email+Mật khẩu — không phải field "Token" người dùng tự nhập. Endpoint này chỉ chạy được nếu tài khoản GHTK đó đã được đánh dấu là **tài khoản B2C** ("Chỉ tài khoản B2C mới được sử dụng API lấy token" — nguyên văn tài liệu GHTK) — điều kiện để đạt trạng thái này chưa được tài liệu công khai xác nhận. **Quyết định (v1, đã chốt):** không cần phân biệt lý do thất bại (sai email/mật khẩu hay tài khoản chưa đủ điều kiện B2C) — xử lý gộp chung 1 thông báo lỗi. |
| BR-ghtk-003b | Tài liệu GHTK không công bố thời hạn/cơ chế hết hạn của token riêng từng shop — v1 coi token không tự hết hạn; nếu một API nghiệp vụ bị từ chối do lỗi xác thực thì báo "Kết nối GHTK đã hết hiệu lực. Vui lòng kết nối lại." |

---

### 3.C.2 — FR-02: Tạo đơn vận chuyển GHTK từ đơn bán hàng

**Màn hình:** Tại màn **Bán hàng**, tab "Chi tiết đơn hàng" + tab "ĐVVC" (màn hiện có cho Goship/SPX/GHN/Ahamove/VNPost/J&T, bổ sung GHTK vào danh sách đơn vị) — không phải màn/popup riêng.

| # | Tên trường | Định dạng | Bắt buộc? | Validate | Ghi chú |
|---|---|---|---|---|---|
| 1 | Địa chỉ người nhận (tên, SĐT, địa chỉ chi tiết) | Theo quy tắc chung màn Chi tiết đơn hàng đã có | Có | Giống quy tắc chung đang áp dụng cho các ĐVVC khác | |
| 2 | Tỉnh/TP, Quận/Huyện, Phường/Xã | Dropdown/freetext theo tên chữ (không mã hóa) | Có | | Khác GHN/VNPost: không cần bảng ánh xạ mã nội bộ. API địa chỉ cấp 4 (`getAddressLevel4`) **không bắt buộc** (xác nhận GHTK) — v1 không dùng |
| 3 | Danh sách sản phẩm (tên, số lượng, cân nặng từng dòng) | Tái sử dụng dòng sản phẩm đơn bán | Có | Cân nặng từng dòng nên điền đủ — thiếu thì GHTK tự tính tổng từ danh sách | Khác GHN/VNPost/Ahamove/J&T: không phải 1 field cân nặng tổng (BR-ghtk-005) |
| 4 | Phương tiện vận chuyển | Radio "Đường bộ" / "Đường hàng không" | Có | | Mặc định "Đường bộ" (tài liệu GHTK không công bố rõ default — v1 chọn đường bộ vì đúng bản chất dịch vụ cốt lõi của GHTK); ảnh hưởng phí |
| 5 | Hình thức gửi hàng | Radio "Shipper đến lấy hàng" / "Gửi tại bưu cục GHTK" | Có | | Mặc định "Shipper đến lấy hàng" (`pick_option = cod`) — xác nhận trực tiếp từ GHTK (BR-ghtk-016) |
| 6 | Thu hộ (COD) | Radio "Thu hộ (COD)" / "Không COD" + số tiền | Không (mặc định "Không COD") | Vượt **20.000.000đ** → cảnh báo tại trường (mức tham khảo, không chặn cứng) | Hạn mức mặc định 20 triệu, có thể được GHTK cấu hình khác theo tài khoản (BR-ghtk-017) |
| 7 | Ai trả phí ship | Radio "Khách hàng trả phí ship" / "Shop trả phí ship (Freeship)" | Có | Mặc định "Khách hàng trả phí ship" | |
| 8 | Khai giá hàng hóa | Số tiền (mặc định theo tổng giá trị sản phẩm, cho sửa) | **Có** (`value` là field bắt buộc của API — rà soát lại, bản nháp trước ghi nhầm là tùy chọn) | Vượt 3.000.000đ → tự động gắn thêm "hàng giá trị cao" (BR-ghtk-007), không cần người dùng tự chọn | Hệ thống luôn tự điền sẵn tổng giá trị sản phẩm, không để trống |
| 9 | Cho xem hàng trước khi nhận | Radio "Cho xem hàng" / "Không cho xem hàng" | Có | Mặc định "Không cho xem hàng" | |
| 10 | Gọi điện cho shop khi khách từ chối nhận | Switch bật/tắt | Không | Mặc định tắt | Field riêng của GHTK |
| 11 | Ghi chú | Freetext | Không | Tối đa **120 ký tự** (BR-ghtk-015) | |
| 12 | Ngày/ca lấy, giao hàng mong muốn | 2 ô ngày + ca Sáng/Chiều | Không | Để trống thì GHTK tự xếp lịch | |

> **Quy đổi đơn vị cân nặng (quan trọng):** tính phí dùng **gram**, tạo đơn dùng **kilogram** cho từng sản phẩm — EasyPOS tự quy đổi đúng đơn vị cho từng API tương ứng, người dùng chỉ nhập 1 lần (BR-ghtk-003).

**Luồng xử lý:**

| Hạng mục | Nội dung |
|---|---|
| Mục tiêu | Cho phép nhân viên bán hàng tạo vận đơn GHTK ngay trong luồng bán hàng, so sánh phí với Goship/SPX/GHN/Ahamove/VNPost/J&T trước khi chọn (giải quyết khó khăn ở Mục 2.4) |
| Tác nhân | Nhân viên bán hàng |
| Điều kiện tiên quyết | GHTK đã kết nối (FR-01); đơn hàng chưa hủy/đóng và chưa có vận đơn GHTK |

| Bước | Điều kiện để thực hiện | Người dùng làm gì | Hệ thống phản hồi gì |
|---|---|---|---|
| 1 | Không có | Tại màn Bán hàng, nhân viên bán hàng chọn vận chuyển cho đơn đang tạo | Đơn đã hủy/đóng hoặc đã có vận đơn GHTK → không cho tạo vận đơn mới |
| 2 | Đơn đủ điều kiện | Nhập địa chỉ người nhận (tên chữ, không chọn theo mã) + danh sách sản phẩm tại "Chi tiết đơn hàng", mở tab "ĐVVC" | Địa chỉ/sản phẩm hợp lệ → tiếp tục; GHTK báo lỗi địa chỉ không xác định được ở bước tạo đơn → gợi ý chọn lại theo API địa chỉ cấp 4 |
| 3 | Đã đủ địa chỉ + sản phẩm | (Hệ thống tự động) | Gọi API "Tính phí vận chuyển" (cân nặng tính bằng gram) để hiện phí so sánh ban đầu. GHTK phục vụ địa chỉ → hiện phí. Không phục vụ/lỗi → "Không khả dụng" kèm lý do. Chưa có kết quả → báo chưa tính được phí, cho thử lại |
| 4 | Phí GHTK đã hiển thị hợp lệ | Chọn "GHTK" trong danh sách | Hiện khối field riêng của GHTK (bảng field ở trên) |
| 5 | Đang ở khối field riêng GHTK | Chọn phương tiện vận chuyển, thay đổi COD/khai giá, các lựa chọn khác | Gọi lại API "Tính phí vận chuyển" kèm đúng lựa chọn đã chọn, cập nhật phí dự kiến. Phí không tính được → khóa thao tác tiếp tục tới khi có phí hợp lệ |
| 6 | Phí GHTK hợp lệ | Kiểm tra lại thông tin, bấm "Thanh toán" | Chuẩn bị gửi yêu cầu tạo vận đơn GHTK cùng lúc hoàn tất thanh toán đơn bán |
| 7 | Đã bấm "Thanh toán" | (Hệ thống tự động) | Gửi yêu cầu tạo đơn tới GHTK — nội dung gửi đi xem bảng dưới; kết quả xem bảng Lỗi/ngoại lệ bên dưới |

**Nội dung gửi sang GHTK khi tạo đơn (bước 7):**

| Nhóm | Thông tin gửi đi | Trường trong API GHTK | Nguồn/ghi chú |
|---|---|---|---|
| Header | Token của shop, token tham chiếu đối tác | `Token`, `X-Refer-Token` | `Token` = token riêng của shop (lấy từ FR-01); `X-Refer-Token` = token B2C cấp hệ thống của EasyPOS |
| Chung | Mã đơn nội bộ | `order.id` | EasyPOS tự sinh, duy nhất — không gửi lại nếu lần trước đã tạo thành công (BR-ghtk-006) |
| Người gửi | Tên, SĐT, địa chỉ (Tỉnh/Quận/Phường dạng tên chữ) | `order.pick_name`, `pick_address`, `pick_province`, `pick_district`, `pick_ward`, `pick_tel` | Theo địa chỉ lấy hàng đang dùng chung (FR-01 bước 4) |
| Người nhận | Tên, SĐT, địa chỉ (Tỉnh/Quận/Phường dạng tên chữ) | `order.name`, `address`, `province`, `district`, `ward`, `tel`, `hamlet`/`street` | Đã nhập ở bước 2 |
| Kiện hàng | Danh sách sản phẩm (tên, cân nặng theo **kilogram**, số lượng, giá trị) | `products[]` | Đã nhập ở bước 2, tái sử dụng dòng sản phẩm đơn bán |
| Giá trị/COD | Khai giá, số tiền COD, ai trả phí ship | `order.value`, `order.pick_money`, `order.is_freeship` | Theo lựa chọn ở bước 4 |
| Dịch vụ | Hình thức gửi hàng, phương tiện vận chuyển, dịch vụ cộng thêm | `order.pick_option` (`cod`/`post`), `order.transport`, `order.tags[]` (gồm `2` nếu khai giá vượt ngưỡng, `10` nếu cho xem hàng, `13` nếu bật gọi điện) | Theo lựa chọn ở bước 4 |
| Khác | Ghi chú, lịch lấy/giao mong muốn | `order.note` (≤120 ký tự), `order.pick_date`/`deliver_date`/`pick_work_shift`/`deliver_work_shift` | Theo lựa chọn ở bước 4 |

**Lỗi/ngoại lệ (kết quả bước 7):**

| Tình huống | Thông báo hiển thị | Hành động hệ thống |
|---|---|---|
| GHTK xác nhận tạo thành công | "Tạo vận đơn GHTK thành công. Mã vận đơn: {order.label}." | Lưu `label`/`tracking_id`/`area`/`fee`/`insurance_fee` và thời gian dự kiến lấy/giao, đơn chuyển trạng thái tương ứng |
| Trùng `order.id` (lỗi `ORDER_ID_EXIST`) | — (không báo lỗi cho người dùng) | Không tạo đơn mới — tra cứu lại đúng `order.id` để lấy vận đơn đã tồn tại, hiển thị như đã tạo thành công (BR-ghtk-006) |
| Lỗi xác thực/token hết hiệu lực | "Kết nối GHTK đã hết hiệu lực. Vui lòng kết nối lại." | — |
| Thông tin không hợp lệ (nhóm lỗi `301xx`–`306xx`) | "Thông tin chưa hợp lệ, vui lòng kiểm tra lại thông tin đơn hàng." (kèm nguyên văn `message` GHTK khi có) | Giữ nguyên dữ liệu trên form để sửa |
| Mất kết nối/timeout | "Đang xác minh kết quả với GHTK, vui lòng đợi trong giây lát." | Giữ đơn ở "Đang xác minh", KHÔNG gọi tạo đơn lần nữa; đối chiếu bằng `order.id` trước khi cho thử lại, tránh tạo vận đơn trùng |

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-ghtk-003 | Tính phí dùng cân nặng theo **gram**; tạo đơn dùng cân nặng từng sản phẩm theo **kilogram**. EasyPOS tự quy đổi đúng đơn vị cho từng API, người dùng chỉ nhập 1 lần. |
| BR-ghtk-004 | Địa chỉ gửi/nhận dùng tên Tỉnh/Quận/Phường (text tự do), không mã hóa. API địa chỉ cấp 4 (`getAddressLevel4`) không bắt buộc (xác nhận trực tiếp từ GHTK) — v1 không dùng. |
| BR-ghtk-005 | Đơn GHTK khai báo theo danh sách sản phẩm (mỗi dòng có cân nặng riêng), không phải 1 field cân nặng tổng. Bỏ trống tổng cân nặng thì GHTK tự tính từ danh sách sản phẩm. |
| BR-ghtk-006 | Mã đơn nội bộ (`order.id`) phải duy nhất và không được gửi lại nếu đã từng tạo thành công. Nghi ngờ timeout/mất kết nối thì tra cứu lại đúng mã này trước khi thử tạo lại, không gọi tạo đơn lần 2 với cùng mã. |
| BR-ghtk-007 | Giá trị khai báo vượt **3.000.000đ** (ngưỡng bán lẻ/B2C) tự động gắn thêm dịch vụ "hàng giá trị cao" (phí bảo hiểm 0.5% giá trị khai báo, bồi thường tối đa 20.000.000đ kèm chứng từ), không cần nhân viên bán hàng tự chọn. |
| BR-ghtk-015 | Ghi chú giới hạn tối đa **120 ký tự**. |
| BR-ghtk-016 | `order.pick_option` (Hình thức gửi hàng): `cod` = shipper GHTK đến lấy hàng (mặc định); `post` = shop tự gửi tại bưu cục — xác nhận trực tiếp từ GHTK. |
| BR-ghtk-017 | `order.pick_money` (COD) hạn mức mặc định **20.000.000đ/đơn**, có thể được GHTK cấu hình khác theo từng tài khoản — xác nhận trực tiếp từ GHTK. |

---

### 3.C.3 — FR-03: In vận đơn GHTK

**Màn hình:** Popup "In vận đơn GHTK" — 3 điểm vào: icon "In vận đơn" ở cột Thao tác (màn Quản lý vận đơn, tab GHTK), footer popup Chi tiết vận đơn, footer popup Chi tiết hóa đơn (chỉ hiện khi chính lần Thanh toán đó vừa tạo vận đơn GHTK thành công).

| # | Tên trường | Định dạng | Bắt buộc? | Validate | Ghi chú |
|---|---|---|---|---|---|
| 1 | Khổ giấy | Radio "A5" / "A6" | Có | | Mặc định "A6" |
| 2 | Hướng in | Radio "Dọc" / "Ngang" | Có | | Mặc định "Dọc" |

**Luồng xử lý:**

| Hạng mục | Nội dung |
|---|---|
| Mục tiêu | Cho phép in vận đơn GHTK ngay trong EasyPOS, không cần đăng nhập web khách hàng GHTK |
| Tác nhân | Nhân viên bán hàng |
| Điều kiện tiên quyết | Vận đơn GHTK chưa ở nhóm trạng thái "Kết thúc"/"Hủy" (BR-ghtk-009) |

| Bước | Điều kiện để thực hiện | Người dùng làm gì | Hệ thống phản hồi gì |
|---|---|---|---|
| 1 | Vận đơn chưa ở nhóm "Kết thúc"/"Hủy" | Bấm "In vận đơn" ở 1 trong 3 điểm vào | Mở popup xác nhận, hiện 2 lựa chọn Khổ giấy/Hướng in (mặc định A6/Dọc). Chưa gọi GHTK |
| 2 | Popup đang mở | Chọn Khổ giấy/Hướng in (hoặc giữ mặc định), bấm "In" | Gọi `GET /services/label/{mã vận đơn}?ORIGINAL={portrait/landscape}&PAGE_SIZE={A5/A6}` theo đúng lựa chọn |
| 3 | GHTK trả PDF thành công | (Hệ thống tự động) | Nhận file PDF nhị phân trực tiếp trong response, mở tab mới hiển thị/in ngay — không điều hướng sang domain GHTK |
| 4 | Đang xử lý | Bấm "Hủy"/"✕" | Đóng popup, giữ nguyên màn nguồn, bỏ qua kết quả GHTK trả về sau đó |

**Lỗi/ngoại lệ:**

| Tình huống | Thông báo hiển thị | Hành động hệ thống |
|---|---|---|
| Lỗi hệ thống/tham số (`success: false`, nhóm mã `40101`) | "Không tạo được lệnh in. Vui lòng thử lại." | Không tự động gọi lại |

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-ghtk-008 | In vận đơn cho chọn Khổ giấy (A5/A6, mặc định A6) và Hướng in (Dọc/Ngang, mặc định Dọc) theo đúng tham số API. Cho phép in lại không giới hạn số lần khi vận đơn chưa ở nhóm "Kết thúc"/"Hủy" (tài liệu không công bố mốc trạng thái cụ thể hơn). |

---

### 3.C.4 — FR-04: Xem chi tiết vận đơn / theo dõi trạng thái

**Màn hình:** Popup "Chi tiết vận đơn", 2 tab "Thông tin vận đơn" và "Lịch sử giao hàng" — dùng chung khung màn hình với GHN/Ahamove/VNPost/J&T. Mở từ màn Danh sách đơn hàng/Chi tiết đơn hàng.

**Nội dung hiển thị — tab "Thông tin vận đơn":**

| Nhóm | Thông tin hiển thị | Trường API | Nguồn/ghi chú |
|---|---|---|---|
| Chung | Mã vận đơn | `label_id` | Do GHTK cấp khi tạo đơn thành công (FR-02) |
| Chung | Mã đơn nội bộ | `partner_id` | Theo BR-ghtk-006 |
| Chung | Đơn vị vận chuyển | — | Cố định "GHTK" |
| Chung | Trạng thái | `status`/`status_text` | Gom theo bảng ánh xạ 5 nhóm (BR-ghtk-009, xem bảng dưới) |
| Chung | Ngày tạo/cập nhật | `created`/`modified` | |
| Chung | Ghi chú | `message` | |
| Người nhận | Tên, SĐT, địa chỉ | `customer_fullname`/`customer_tel`/`address` | Theo lựa chọn FR-02 |
| Chi phí | Phí ship, bảo hiểm, giá trị khai báo, COD | `ship_money`, `insurance`, `value`, `pick_money` | GHTK trả về khi tính phí/tạo đơn (FR-02) |
| Kiện hàng | Cân nặng, số ngày lưu kho | `weight` (gram), `storage_day` | |
| Giao nhận | Ai trả phí ship, ngày lấy/giao dự kiến, phụ phí khác | `is_freeship`, `pick_date`/`deliver_date`, `ext_fees` | Theo lựa chọn FR-02 |

> Gọi lại `GET /services/shipment/v2/{...}` khi mở popup để làm mới dữ liệu, không chỉ dựa vào dữ liệu đã lưu lúc tạo đơn (giống các đối tác khác).

**Nội dung hiển thị — tab "Lịch sử giao hàng":**

Hiển thị timeline các lần GHTK cập nhật trạng thái, kèm thời điểm tương ứng — dựng từ chuỗi cập nhật đã nhận qua webhook, kết hợp làm mới qua API khi mở popup. Gộp 1 dòng cho mỗi cặp mã "chính thức"/"shipper tự báo" trùng ý nghĩa khi đến liên tiếp (BR-ghtk-018).

**Bảng ánh xạ trạng thái (dùng chung Goship/SPX/GHN/Ahamove/VNPost/J&T/GHTK, xác nhận trực tiếp từ GHTK — trang Webhook, mục "Trạng thái đơn hàng"):**

| Mã | Tên trạng thái GHTK | Nhóm hiển thị EasyPOS |
|---|---|---|
| `-1` | Hủy đơn hàng | Hủy |
| `1` | Chưa tiếp nhận | Giao đi |
| `2` | Đã tiếp nhận | Giao đi |
| `3` | Đã lấy hàng/Đã nhập kho | Giao đi |
| `4` | Đã điều phối giao hàng/Đang giao hàng | Giao đi |
| `12` | Đã điều phối lấy hàng/Đang lấy hàng | Giao đi |
| `123` | Shipper báo đã lấy hàng | Giao đi |
| `5` | Đã giao hàng/Chưa đối soát | Kết thúc (Giao thành công) |
| `6` | Đã đối soát | Kết thúc (Giao thành công, đã đối soát) |
| `45` | Shipper báo đã giao hàng | Kết thúc (Giao thành công) |
| `7` | Không lấy được hàng | Ngoại lệ |
| `8` | Hoãn lấy hàng | Ngoại lệ |
| `9` | Không giao được hàng | Ngoại lệ |
| `10` | Delay giao hàng | Ngoại lệ |
| `13` | Đơn hàng bồi hoàn | Ngoại lệ |
| `127` | Shipper báo không lấy được hàng | Ngoại lệ |
| `128` | Shipper báo delay lấy hàng | Ngoại lệ |
| `49` | Shipper báo không giao được hàng | Ngoại lệ |
| `410` | Shipper báo delay giao hàng | Ngoại lệ |
| `11` | Đã đối soát công nợ trả hàng | Hoàn trả |
| `20` | Đang trả hàng (COD cầm hàng đi trả) | Hoàn trả |
| `21` | Đã trả hàng (COD đã trả xong hàng) | Hoàn trả |

Mã `status`/`status_id` không có trong bảng trên → hiển thị nguyên văn `status_text` GHTK trả về, không tự xếp nhóm.

**Luồng xử lý:**

| Hạng mục | Nội dung |
|---|---|
| Mục tiêu | Cho phép nhân viên bán hàng/chủ shop theo dõi trạng thái vận chuyển GHTK tập trung trong EasyPOS, không phải tra cứu chéo trên web khách hàng GHTK |
| Tác nhân | Hệ thống (nhận webhook, chạy ngầm; tự đồng bộ định kỳ); Nhân viên bán hàng/chủ shop (xem) |
| Điều kiện tiên quyết | Đơn đã có vận đơn GHTK (FR-02) |

| Bước | Điều kiện để thực hiện | Người dùng làm gì | Hệ thống phản hồi gì |
|---|---|---|---|
| 1 | Không có | Mở "Chi tiết vận đơn" từ danh sách/chi tiết đơn hàng | Hiện popup, mặc định ở tab "Thông tin vận đơn", gọi lại API làm mới dữ liệu |
| 2 | Popup đang mở | Chuyển sang tab "Lịch sử giao hàng" | Hiện timeline các lần cập nhật trạng thái đã nhận, gộp cặp mã trùng ý nghĩa (BR-ghtk-018) |
| 3 (ngầm) | Không có | (Không cần người dùng mở popup) | GHTK gửi webhook mỗi khi trạng thái đơn thay đổi; hệ thống đối chiếu theo `label_id`/`partner_id`, tự cập nhật |
| 4 (ngầm, định kỳ) | Vận đơn chưa ở trạng thái kết thúc | (Không cần người dùng thao tác) | EasyPOS tự động gọi lại API trạng thái cho các vận đơn chưa kết thúc, bù lại các lần webhook bị rớt mà GHTK không gửi lại quá 1 lần (BR-ghtk-010) |

**Lỗi/ngoại lệ (xử lý cập nhật trạng thái từ GHTK):**

| Tình huống | Hành động hệ thống |
|---|---|
| Cập nhật khớp đúng mã vận đơn/đơn nội bộ | Cập nhật trạng thái hiện tại và thêm vào lịch sử |
| Cập nhật là 1 trong cặp mã "chính thức"/"shipper tự báo" đã có dòng tương ứng trên timeline | Không tạo thêm dòng lịch sử mới, giữ nguyên dòng đã có (BR-ghtk-018) |
| Webhook gửi lỗi/timeout | GHTK gửi lại đúng 1 lần; vẫn lỗi thì cập nhật đó có thể mất — EasyPOS bù lại bằng tác vụ đồng bộ định kỳ (bước 4) và gọi lại API mỗi khi mở popup |
| Trạng thái GHTK trả về chưa có trong bảng ánh xạ nhóm | Hiển thị đúng `status_text` GHTK trả về; không tự xếp nhầm vào bất kỳ nhóm nào |

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-ghtk-009 | Trạng thái vận đơn GHTK (`status`/`status_id`) gom theo bảng ánh xạ ở trên (xác nhận trực tiếp từ GHTK, trang Webhook); mã lạ không có trong bảng → hiển thị nguyên văn `status_text`, không tự xếp nhóm. |
| BR-ghtk-010 | Webhook GHTK retry đúng **1 lần** nếu EasyPOS không phản hồi HTTP 200/timeout (khác Ahamove 5 lần/20 phút, khác VNPost không retry). EasyPOS chạy thêm tác vụ đồng bộ định kỳ gọi lại API trạng thái cho các vận đơn chưa kết thúc. |
| BR-ghtk-018 | Timeline "Lịch sử giao hàng" gộp 1 dòng cho mỗi cặp mã trạng thái "chính thức"/"shipper tự báo" trùng ý nghĩa (`123`↔`3`, `127`↔`7`, `128`↔`8`, `45`↔`5`, `49`↔`9`, `410`↔`10`) khi cả 2 đến liên tiếp — tránh hiện 2 dòng trùng ý nghĩa cho cùng 1 sự kiện. |

---

### 3.C.5 — FR-05: Hủy đơn hàng có vận đơn GHTK

**Màn hình:** Thao tác "Hủy" trên đơn hàng/vận đơn GHTK — tái sử dụng màn Quản lý đơn hàng/Chi tiết đơn hàng hiện có, mở popup xác nhận hủy.

**Luồng xử lý:**

| Hạng mục | Nội dung |
|---|---|
| Mục tiêu | Cho phép hủy vận đơn GHTK ngay trong EasyPOS khi đơn còn ở giai đoạn cho phép, không cần thao tác trên web khách hàng GHTK |
| Tác nhân | Nhân viên bán hàng |
| Điều kiện tiên quyết | Đơn đã có vận đơn GHTK (FR-02); vận đơn đang ở status `1`/`2`/`12` |

| Bước | Điều kiện để thực hiện | Người dùng làm gì | Hệ thống phản hồi gì |
|---|---|---|---|
| 1 | Vận đơn đang ở status `1`/`2`/`12` | Chọn "Hủy" trên đơn có vận đơn GHTK | Mở popup xác nhận hủy. Trạng thái khác → ẩn/khóa thao tác "Hủy" (BR-ghtk-011) |
| 2 | Popup đang mở | Bấm "Xác nhận hủy" | Khóa nút, gọi `POST /services/shipment/cancel/{order.id}` |
| 3 | Đã gọi API | (Hệ thống tự động) | Đọc kết quả `success` ngay — không có trạng thái trung gian chờ xác nhận (BR-ghtk-012); xử lý theo bảng Lỗi/ngoại lệ dưới đây |
| 4 | Popup đang mở, chưa xác nhận | Bấm "Hủy bỏ"/đóng popup | Giữ nguyên đơn hàng và vận đơn, không gọi GHTK |

**Lỗi/ngoại lệ:**

| Tình huống | Thông báo hiển thị | Hành động hệ thống |
|---|---|---|
| `success: true` | "Hủy đơn hàng thành công." | Chuyển cả đơn hàng và vận đơn sang "Đã hủy" ngay, ghi lịch sử |
| `success: false`, vận đơn đã ở trạng thái hủy từ trước (vd GHTK tự hủy) | "Vận đơn đã được hủy trước đó." | Đồng bộ lại UI về "Đã hủy" |
| `success: false`, đã lấy hàng/không còn ở trạng thái cho hủy (nhóm lỗi `501xx`) | "Vận đơn đã qua giai đoạn cho phép hủy. Vui lòng liên hệ GHTK nếu cần hỗ trợ thêm." | Giữ nguyên đơn hàng và vận đơn |
| Timeout/mất kết nối | "Không xác định được kết quả hủy, vui lòng kiểm tra lại trạng thái đơn trước khi thử lại." | Không tự động gọi lại; tra lại qua FR-04 trước khi thử tiếp |

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-ghtk-011 | Chỉ cho phép thao tác "Hủy" khi vận đơn GHTK đang ở status `1`/`2`/`12` (chưa tiếp nhận/đã tiếp nhận/đang lấy hàng) — theo đúng điều kiện công bố của API Hủy đơn GHTK. |
| BR-ghtk-012 | Kết quả hủy GHTK luôn đồng bộ, tức thì (`success: true/false`) — không có trạng thái trung gian "chờ xác nhận" như VNPost. |

---

### 3.C.6 — FR-06: Hiệu chỉnh đơn hàng

**Màn hình:** Thao tác "Sửa thông tin giao hàng" trên đơn có vận đơn GHTK — mở modal với 3 lựa chọn loại sửa (chỉ sửa đúng 1 loại/lần).

| # | Tên trường | Định dạng | Bắt buộc? | Validate | Ghi chú |
|---|---|---|---|---|---|
| 1 | Loại yêu cầu sửa | Radio "Sửa SĐT/Tên người nhận" / "Sửa địa chỉ giao hàng" / "Sửa COD & giá trị khai báo" | Có | | Map `feedback_type_id`: `12`/`11`/`9` |
| 2a | Số điện thoại người nhận (nếu chọn sửa SĐT) | Freetext | Có | Trống → báo lỗi tại trường | `customer_tel` |
| 2b | Tên người nhận (nếu chọn sửa SĐT) | Freetext | Không | | `customer_fullname` |
| 3a | Tỉnh/TP, Quận/Huyện (nếu chọn sửa địa chỉ) | Freetext/dropdown | Có | | `customer_province`, `customer_district` |
| 3b | Phường/Xã hoặc Tên đường (nếu chọn sửa địa chỉ) | Freetext/dropdown | Có (1 trong 2) | | `customer_ward` hoặc `customer_street` |
| 3c | Thôn/Xóm/Cụ thể (nếu chọn sửa địa chỉ) | Freetext | Có | Không có thì nhập "Khác" | `customer_hamlet` |
| 3d | Địa chỉ chi tiết (nếu chọn sửa địa chỉ) | Freetext | Có | | `customer_first_address` |
| 4a | Số tiền thu hộ mới (nếu chọn sửa COD) | Số tiền | Có | | `pick_money` |
| 4b | Giá trị khai báo mới (nếu chọn sửa COD) | Số tiền | Không | | `value` |
| 4c | Ai trả phí ship (nếu chọn sửa COD) | Radio | Không | | `is_freeship` |
| 4d | Ghi chú/lý do (nếu chọn sửa COD) | Freetext | Không | | `content` |

**Luồng xử lý:**

| Hạng mục | Nội dung |
|---|---|
| Mục tiêu | Cho phép sửa thông tin người nhận/địa chỉ/COD trên đơn đã tạo vận đơn GHTK mà không phải hủy và tạo lại từ đầu |
| Tác nhân | Nhân viên bán hàng |
| Điều kiện tiên quyết | Đơn đã có vận đơn GHTK (FR-02); vận đơn đang ở status `1`/`2`/`3`/`12` (BR-ghtk-022) |

| Bước | Điều kiện để thực hiện | Người dùng làm gì | Hệ thống phản hồi gì |
|---|---|---|---|
| 1 | Vận đơn ở status `1`/`2`/`3`/`12` | Chọn "Sửa thông tin giao hàng" | Mở modal, hiện 3 lựa chọn loại sửa. Vận đơn ở status khác (kể cả `4` Đang giao hàng) → ẩn/khóa thao tác này |
| 2 | Modal đang mở | Chọn 1 loại cần sửa, điền field tương ứng (bảng trên), bấm "Gửi yêu cầu" | Thiếu trường bắt buộc → khóa nút, báo lỗi tại trường. Đủ dữ liệu → gọi `POST /open/api/v1/ticket/update-package` với đúng `feedback_type_id` + field tương ứng |
| 3 | Đã gọi API | (Hệ thống tự động) | Đọc `success` — xử lý theo bảng Lỗi/ngoại lệ dưới đây |
| 4 (ngầm, định kỳ) | Đơn đang "Đang chờ GHTK xác nhận sửa..." | (Không cần thao tác) | Tự động gọi lại `GET /services/shipment/v2/{...}`; khi field tương ứng đã đổi đúng giá trị gửi → coi ticket đã xử lý xong, cập nhật lại dữ liệu hiển thị (BR-ghtk-021) |

**Lỗi/ngoại lệ:**

| Tình huống | Thông báo hiển thị | Hành động hệ thống |
|---|---|---|
| `success: true` | "Đã gửi yêu cầu sửa {tên loại} tới GHTK, đang chờ xử lý." | **Không** báo "Sửa thành công" (GHTK chỉ xác nhận đã nhận ticket) — đơn chuyển trạng thái tạm "Đang chờ GHTK xác nhận sửa {loại}" |
| `success: false` | Hiển thị nguyên văn `message` GHTK trả về (vd "Không tìm thấy thông tin đơn hàng.", "Yêu cầu không hợp lệ.") | Giữ nguyên thông tin cũ trên đơn |

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-ghtk-020 | Hiệu chỉnh đơn hàng GHTK dùng chung 1 endpoint `POST /open/api/v1/ticket/update-package`, phân biệt 3 loại bằng `feedback_type_id` (`12` SĐT, `9` COD/giá trị khai báo, `11` địa chỉ) — mỗi lần chỉ gửi đúng 1 loại. |
| BR-ghtk-021 | Hệ thống ticket bất đồng bộ — `success: true` chỉ xác nhận đã gửi yêu cầu, không xác nhận đã áp dụng xong. Không có API tra trạng thái ticket riêng — EasyPOS tự đồng bộ định kỳ qua `GET /services/shipment/v2/{...}` để suy ra ticket đã xử lý xong. |
| BR-ghtk-022 | **(Quyết định v1, an toàn)** Chỉ cho phép "Sửa thông tin giao hàng" khi vận đơn đang ở status `1`/`2`/`3`/`12` — loại trừ status `4` (Đang giao hàng) dù cùng nhóm "Giao đi", vì shipper đã cầm hàng đi giao thì sửa không còn kịp tới tay shipper. GHTK không công bố rõ điều kiện trạng thái thật. |

---

### 3.C.7 — FR-07: Đối soát COD

**Màn hình:** Màn Danh sách phiếu đối soát + modal "Tạo phiếu đối soát" (2 bước) — tái sử dụng khung màn hình dùng chung với GHN/VNPost.

**Luồng xử lý:**

| Hạng mục | Nội dung |
|---|---|
| Mục tiêu | Cho phép chủ shop/kế toán đối soát tiền COD GHTK đã chuyển về so với số đã khai báo khi tạo đơn, tự động xác định Khớp/Lệch |
| Tác nhân | Chủ shop / kế toán |
| Điều kiện tiên quyết | Có vận đơn GHTK ở status `5` hoặc `6`, COD > 0, chưa thuộc phiếu đối soát nào |

| Bước | Điều kiện để thực hiện | Người dùng làm gì | Hệ thống phản hồi gì |
|---|---|---|---|
| 1 | Không có | Mở màn Danh sách phiếu đối soát | Hiển thị các phiếu đã tạo trong khoảng ngày mặc định |
| 2 | — | Bấm "Tạo phiếu đối soát", chọn Đơn vị vận chuyển "GHTK" + khoảng ngày tạo | Hiển thị các vận đơn GHTK của shop ở status `5`/`6`, COD > 0, chưa thuộc phiếu nào, kèm dữ liệu đầu |
| 3 | Đã chọn vận đơn | Tick chọn, bấm "Tiếp tục" | Gọi `GET /services/shipment/v2/{...}` lấy dữ liệu cuối từng vận đơn đã chọn |
| 4 | Đã có dữ liệu cuối | (Hệ thống tự động) | Tính Lệch COD/Lệch phí/Chênh lệch, xác định kết quả từng dòng (BR-ghtk-019), hiển thị bảng so sánh + tổng số liệu |
| 5 | Đã xem bảng kết quả | Kiểm tra số liệu, nhập ghi chú (nếu cần), bấm "Tạo phiếu" | Lưu phiếu + chi tiết, đánh dấu các vận đơn "Khớp"/"Lệch" đã đối soát |

**Dữ liệu đầu/cuối và công thức:**

| Nhóm | Nguồn | Chi tiết |
|---|---|---|
| Dữ liệu đầu | Response `POST /services/shipment/order` lúc tạo đơn (không cập nhật lại sau đó) | COD HT = `order.pick_money`; Phí HT = `fee`/`insurance_fee` |
| Dữ liệu cuối | `GET /services/shipment/v2/{...}` tại thời điểm bấm "Tiếp tục" | Trạng thái ← `status`; COD ĐVVC ← `pick_money`; Đã chuyển COD ← `status = 6`; Phí ĐVVC ← `fee` hiện tại |
| Công thức | — | Lệch COD = COD ĐVVC − COD HT; Lệch phí = Phí ĐVVC − Phí HT; Chênh lệch = Lệch COD − Lệch phí |
| Kết quả từng dòng | Theo thứ tự ưu tiên | Lỗi lấy dữ liệu → "Lỗi lấy dữ liệu"; COD ĐVVC > 0 và `status ≠ 6` (đang ở `5`, đã thu chưa chuyển) → "Chưa chuyển COD" (không tính vào tổng, đối soát lại lần sau); Chênh lệch = 0 → "Khớp"; còn lại → "Lệch". Chỉ dòng "Khớp"/"Lệch" tính vào tổng và lưu vào phiếu |

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-ghtk-019 | `status = 5` (Đã giao hàng/Chưa đối soát) xác nhận GHTK đã thu COD từ người nhận nhưng **chưa chuyển cho shop**; `status = 6` (Đã đối soát) xác nhận **đã chuyển khoản COD cho shop** — xác nhận trực tiếp từ GHTK (2026-10-28). Dùng đúng 2 mã này để tự động tính Khớp/Lệch, không cần đối chiếu thủ công như Ahamove. |

### 3.D Ảnh hưởng

| Phạm vi | Tên nghiệp vụ/tab bị ảnh hưởng | Mức độ | Mô tả ảnh hưởng cụ thể |
|---|---|---|---|
| Nội bộ | Cài đặt > Cấu hình vận chuyển (Tích hợp bên thứ 3) | Cao | Bổ sung thẻ/khối "GHTK" cạnh Goship/SPX/GHN/Ahamove/VNPost/J&T đã có — thêm trạng thái Đã/Chưa kết nối, link lấy Token và thao tác Kết nối |
| Nội bộ | Đơn hàng (tạo đơn — tab ĐVVC, danh sách đơn hàng, chi tiết đơn hàng) | Cao | Bổ sung GHTK vào danh sách đơn vị vận chuyển để so sánh phí khi tạo đơn; cần hiển thị khối field riêng (danh sách sản phẩm với cân nặng từng dòng — khác các ĐVVC khác chỉ cần 1 field cân nặng tổng) |
| Nội bộ | Bán hàng > Thanh toán | Trung bình | Hành động "Thanh toán" khi đơn đã chọn GHTK ở tab ĐVVC sẽ kiêm luôn gửi yêu cầu tạo vận đơn GHTK — cần đảm bảo luồng thanh toán hiện có xử lý thêm bước này mà không chặn các trường hợp không dùng GHTK |
| Nội bộ | Quản lý vận đơn / popup Chi tiết vận đơn / popup Chi tiết hóa đơn | Trung bình | Bổ sung thao tác "In vận đơn" (GHTK trả PDF nhị phân trực tiếp, không giống mô hình GHN/VNPost) và popup "Chi tiết vận đơn" 2 tab cho GHTK — tái sử dụng khung màn hình chung, bổ sung bảng ánh xạ trạng thái riêng của GHTK |
| Nội bộ | Hạ tầng tích hợp (webhook) | Trung bình | Cần endpoint nhận webhook GHTK (payload riêng: `label_id`/`partner_id`/`status_id`/...) + tác vụ đồng bộ định kỳ cho vận đơn GHTK chưa kết thúc, do GHTK chỉ retry webhook đúng 1 lần |
| Nội bộ | Quản lý đơn hàng (thao tác "Hủy") | Thấp | Bổ sung điều kiện hiện/ẩn "Hủy" riêng cho vận đơn GHTK (status `1`/`2`/`12`) vào logic hiện có cho các ĐVVC khác |
| Nội bộ | Quản lý đơn hàng (thao tác "Sửa thông tin giao hàng") | Trung bình | Bổ sung GHTK vào thao tác sửa thông tin giao hàng hiện có (nếu có) hoặc tạo mới — kèm trạng thái trung gian "Đang chờ GHTK xác nhận sửa..." riêng do hệ thống ticket bất đồng bộ của GHTK (BR-ghtk-021) |
| Nội bộ | Đối soát COD (Danh sách phiếu đối soát, modal "Tạo phiếu đối soát") | Cao | Bổ sung GHTK vào danh sách ĐVVC chọn được khi tạo phiếu; GHTK tự động tính Khớp/Lệch (dựa vào status `5`/`6`) giống GHN/VNPost, không cần đối chiếu thủ công |
| Nội bộ | Quản lý sản phẩm | Thấp | Cân nặng từng sản phẩm (nếu đã khai báo) được tái sử dụng cho `products[]` của GHTK — sản phẩm chưa khai báo cân nặng vẫn tạo đơn được (GHTK tự tính tổng), không bắt buộc bổ sung ngay |
| Nội bộ | Cài đặt > Phân quyền | Thấp | Chưa phát hiện cần quyền mới riêng cho GHTK — giả định dùng chung quyền "Cấu hình vận chuyển" đã có cho các ĐVVC khác; cần xác nhận lại với BA/PM phụ trách phân quyền |

## 4. Yêu cầu phi chức năng

> Theo file đảm bảo yêu cầu hiệu năng, bảo mật chung của dự án.

## Open Questions

- [x] ~~Điều kiện để 1 tài khoản GHTK thường trở thành "tài khoản B2C" (BR-ghtk-002)~~ **Quyết định (v1, đã chốt):** không cần biết — không phân biệt lý do thất bại khi kết nối, báo chung 1 thông báo lỗi. Không chặn thiết kế FR-01.
- [x] ~~`X-Refer-Token` có cần gửi kèm cho API tính phí/hủy/in/tracking không~~ **Quyết định:** devops/dev tự xác định khi implement (thử gọi API thật), không phải Open Question nghiệp vụ.
- [x] ~~Quy trình đăng ký làm đối tác B2C của EasyPOS với GHTK~~ **Quyết định (v1, đã chốt):** mặc định đã đăng ký xong, có sẵn Token B2C + `X-Refer-Token` cấp hệ thống — thuộc bước hạ tầng/hợp đồng nội bộ, không phải nghiệp vụ khách hàng, không cần hỏi GHTK.
- [x] ~~Thời hạn/cơ chế hết hạn của token riêng từng shop (BR-ghtk-003b)~~ **Quyết định (v1, đã chốt):** tài liệu không đề cập → coi như không tự hết hạn, không cần hỏi GHTK.
- [x] ~~Hạn mức COD (`pick_money`) tối đa/đơn của GHTK~~ **Đã xác nhận: mặc định 20.000.000đ/đơn, có thể cấu hình khác theo tài khoản** (BR-ghtk-017).
- [x] ~~Điều kiện chính xác khi nào bắt buộc dùng API địa chỉ cấp 4~~ **Đã xác nhận: API này KHÔNG bắt buộc** — v1 không dùng (BR-ghtk-004).
- [ ] **Có API tra trạng thái xử lý ticket (FR-06) không?** Tài liệu "Submit Ticket" chỉ xác nhận đã "gửi" yêu cầu thành công, không có API riêng để biết GHTK đã áp dụng thay đổi hay chưa — v1 tạm tự suy ra bằng cách so sánh dữ liệu đơn qua đồng bộ định kỳ (BR-ghtk-021).
- [ ] **Điều kiện trạng thái đơn cho phép gửi ticket hiệu chỉnh (FR-06)** — tài liệu không nêu rõ vận đơn ở trạng thái nào thì được/không được sửa; v1 tạm chỉ cho phép khi đang ở status `1`/`2`/`3`/`12`, loại trừ status `4` Đang giao hàng (BR-ghtk-022).
- [x] ~~Field `actual_transfer_method` (FR-02)~~ **Đã làm rõ:** đây là field GHTK tự ghi lại/thông báo phương thức vận chuyển thực tế đã dùng, không phải field EasyPOS cần gửi khi tạo đơn — không gửi field này (chỉ gửi `transport`).

Các mục khác của FR-01–FR-07 đã được xác nhận đầy đủ với GHTK, không còn Open Question nào chặn tiến độ. **FR-08 (Hoàn trả hàng, ngoài phạm vi SRS này)** còn 3 Open Question riêng (ngưỡng tự động chuyển hoàn, API yêu cầu hoàn chủ động, API xác nhận nhận hàng hoàn) — xem `docs/ghtk/flow-mau/flow.md`.
