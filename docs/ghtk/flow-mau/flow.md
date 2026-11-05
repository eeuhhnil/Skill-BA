# Luồng giải pháp nghiệp vụ — Tích hợp GHTK (Giao Hàng Tiết Kiệm)

> Viết dựa trên **"GHTK OpenAPI Integration"** tại `https://api.ghtk.vn/docs/submit-order/` (trang Overview + các trang con: Create Order/`submit-order-express`, Calculate Fee/`calculate-shipping-fee`, Tracking/`tracking-status`, Cancel/`api-cancel-order`, Print Label/`print-label`, Webhook, Solutions/`solutions`, Pick Addresses/`api-get-pick-addresses`, Specific Addresses/`api-get-specific-addresses`, Error Handling, **B2C/Partner: `api-b2c-overview`, `api-b2c-create-account` (`shops/add`), `api-b2c-account-created-before` (`shops/token`), `api-b2c-create-order`** — truy cập và trích xuất ngày 2026-10-27) và **"Submit Ticket"** tại `https://pro-docs.ghtk.vn/91-g5-api/` (trang riêng ngoài sitemap chính, yêu cầu mật khẩu — anh Thu Hồng cung cấp trực tiếp nội dung, 2026-10-28), dùng khung cấu trúc tương tự tài liệu tích hợp mẫu [[docs/ghn-express/flow-mau/flow.md|GHN]], [[docs/ahamove/flow-mau/flow.md|Ahamove]], [[docs/vnpost/flow-mau/flow.md|VNPost]] và [[docs/jt-express/flow-mau/flow.md|J&T]]. Confluence nội bộ chưa có trang riêng cho GHTK tại thời điểm viết — tài liệu này là bản nháp đầu tiên, chưa qua review BA/CSKH phụ trách GHTK.
>
> **Phạm vi:** nghiệp vụ gửi hàng trong nước. **Sửa lại so với bản nháp đầu (xem Open Questions):** ban đầu tài liệu này chốt dùng mô hình "1 shop tự tạo Token trên web GHTK rồi dán vào EasyPOS", coi mô hình "B2C/Partner" của GHTK là Enterprise/ngoài phạm vi. Sau khi đọc kỹ 4 trang B2C (`api-b2c-*`), phát hiện đây **mới đúng là mô hình phù hợp cho EasyPOS** — một nền tảng POS phục vụ nhiều shop độc lập, không phải 1 shop đơn lẻ. GHTK cung cấp đúng 2 cách vận hành cho loại nền tảng này (theo `api-b2c-overview`): **Mô hình Tài khoản đơn** (platform dùng 1 token duy nhất tạo đơn cho mọi shop, tự lo đối soát với từng shop) và **Mô hình Đa tài khoản** (mỗi shop có tài khoản/token GHTK riêng, GHTK đối soát trực tiếp với từng shop). **Quyết định (v1, đã chốt):** dùng **Mô hình Đa tài khoản** — nhất quán với cách EasyPOS đang làm cho GHN/Ahamove/VNPost/J&T (mỗi shop có quan hệ/đối soát trực tiếp riêng với đối tác vận chuyển, EasyPOS không làm trung gian tài chính).

## 1. Mục tiêu

Cho phép chủ shop kết nối tài khoản GHTK đã có sẵn ngay trong EasyPOS, và cho phép nhân viên bán hàng tạo đơn giao hàng GHTK ngay tại màn Bán hàng — so sánh phí với Goship/SPX/GHN/Ahamove/VNPost/J&T đang có, theo dõi trạng thái tập trung trong EasyPOS thay vì tra cứu chéo trên web khách hàng GHTK (`khachhang.giaohangtietkiem.vn`).

**Quyết định (v1):** giống Ahamove/VNPost/J&T, coi như chưa có khách hàng EasyPOS nào dùng GHTK trước đó qua EasyPOS — không có số liệu đo lường được để trích dẫn. Lý do làm feature là mở rộng danh mục đơn vị vận chuyển tích hợp sẵn (đã có Goship/SPX/GHN/Ahamove/VNPost/J&T, nay thêm GHTK — một trong các đơn vị vận chuyển phổ biến nhất thị trường bán lẻ/TMĐT Việt Nam) — không cần chờ số liệu định lượng mới triển khai.

**Cơ chế xác thực — mô hình B2C/Partner của GHTK (2 lớp, giống cấu trúc J&T):** EasyPOS (platform) tự đăng ký làm **đối tác B2C** với GHTK trước (bước nghiệp vụ/hợp đồng 1 lần, ngoài phạm vi UI của tài liệu này), nhận về 1 cặp thông tin cấp hệ thống: **Token B2C của EasyPOS** (dùng làm header `Token` khi gọi 2 API tạo/liên kết tài khoản shop) và **`X-Refer-Token`** (token tham chiếu B2C, gửi kèm khi tạo đơn để GHTK biết đơn này thuộc platform nào) — tương đương lớp "hệ thống" của J&T (`apiAccount`/`privateKey`). Mỗi shop sau đó có **Token riêng của chính shop đó** (lớp "shop", tương đương `customerCode`/`password` của J&T) — lấy được qua 1 trong 2 API dưới đây, KHÔNG phải tự tạo thủ công trên web GHTK rồi dán vào (khác bản nháp đầu của tài liệu này).

**Quyết định (v1, đã chốt — bỏ nhánh tự tạo tài khoản):** dù GHTK có API `POST /services/shops/add` cho phép platform tạo thẳng 1 tài khoản GHTK mới hộ shop, **EasyPOS không dùng API này** — giữ nguyên tắc nhất quán với GHN/VNPost (shop tự đăng ký tài khoản ở đúng kênh chính thức của đối tác vận chuyển, EasyPOS không đứng ra tạo/đại diện pháp lý cho tài khoản vận chuyển của shop). Vì vậy chỉ còn **đúng 1 luồng kết nối thật qua API** — `POST /services/shops/token` (email + mật khẩu, cho shop đã có tài khoản GHTK) — còn shop chưa có tài khoản thì EasyPOS chỉ **dẫn link hướng dẫn đăng ký** của GHTK, không tự gọi API tạo hộ.

- **Shop ĐÃ có tài khoản GHTK** → EasyPOS lấy token của tài khoản đó qua `POST /services/shops/token` (header `Token` = Token B2C của EasyPOS) với `email` + `password` đăng nhập GHTK của shop → GHTK trả về `data.code` + `data.token`. **Ràng buộc quan trọng từ tài liệu:** *"Chỉ tài khoản B2C mới được sử dụng API lấy token"* — tức tài khoản GHTK có sẵn của shop phải đã được đánh dấu/cho phép liên kết B2C thì nhánh này mới chạy được; điều kiện/thao tác chính xác để 1 tài khoản GHTK thường trở thành "tài khoản B2C" **chưa được tài liệu công khai mô tả rõ** — xem Open Questions.
- **Shop CHƯA có tài khoản GHTK** → EasyPOS hiện link **"Hướng dẫn đăng ký tài khoản GHTK"** trỏ tới `https://ghtk.vn/blog/huong-dan-dang-ky-ghtk/` (mở tab mới) — shop tự đăng ký theo đúng kênh chính thức của GHTK, xong quay lại EasyPOS dùng nhánh "Đã có tài khoản" ở trên. Giống cách GHN/VNPost đang dẫn link đăng ký/định danh ra ngoài.

---

## 2. Luồng nghiệp vụ chính

Figma: chưa có — chưa thấy link thiết kế nào được cung cấp cho feature GHTK (giống tình trạng của Ahamove/VNPost).

### FR-01 — Kết nối tài khoản GHTK

**Nguồn:** `api-b2c-overview`, `POST /services/shops/token` (lấy token tài khoản đã có), `GET /services/shipment/list_pick_add` (danh sách địa chỉ lấy hàng); link đăng ký tài khoản GHTK: `https://ghtk.vn/blog/huong-dan-dang-ky-ghtk/`.

0. Thẻ "GHTK" tại màn Cấu hình vận chuyển (Cài đặt) hiện khối giới thiệu kèm dòng "Chưa có tài khoản GHTK?" + link **"Hướng dẫn đăng ký tài khoản GHTK"** trỏ tới `https://ghtk.vn/blog/huong-dan-dang-ky-ghtk/` (mở tab mới) — EasyPOS không tự tạo tài khoản hộ shop, chỉ dẫn ra đúng bài hướng dẫn đăng ký chính thức của GHTK.
1. Bấm "Kết nối" ở thẻ GHTK → mở modal "Kết nối tài khoản GHTK", hiện 2 ô nhập **Email** và **Mật khẩu** (đúng email/mật khẩu đăng nhập tài khoản GHTK đã có của shop — không phải Token). Nhập đủ, bấm "Kết nối":
   - Thiếu 1 trong 2 trường → báo lỗi tại trường tương ứng ("Vui lòng nhập Email." / "Vui lòng nhập Mật khẩu."), khóa nút.
   - Đủ dữ liệu → gọi `POST /services/shops/token` (header `Token` = Token B2C của EasyPOS, cấu hình hệ thống) với `email`/`password` vừa nhập.
2. Kết quả:
   - `success: true` → nhận `data.code` (mã shop GHTK) + `data.token` (token riêng của shop); lưu lại cùng kết nối; gọi tiếp `GET /services/shipment/list_pick_add` (header `Token` = token riêng vừa nhận) để lấy danh sách địa chỉ lấy hàng tham khảo; thẻ GHTK chuyển "Đã kết nối", đóng modal, báo "Kết nối GHTK thành công!".
   - `success: false` (bất kỳ lý do gì GHTK trả về — sai email/mật khẩu, tài khoản chưa đủ điều kiện B2C, hay lý do khác) → **quyết định (v1, đã chốt — không cần phân biệt lý do):** hiển thị chung 1 thông báo "Email hoặc mật khẩu không đúng. Vui lòng kiểm tra lại." Giữ modal và dữ liệu đã nhập. **Lưu ý:** tài liệu GHTK chỉ nêu điều kiện tiên quyết "Chỉ tài khoản B2C mới được sử dụng API lấy token", không có ví dụ response thực tế cho đúng trường hợp này — chưa xác nhận được GHTK có thật sự trả lỗi phân biệt được cho case này hay không, nên không đưa giả định "tài khoản chưa đủ điều kiện" vào nội dung thông báo hiển thị cho người dùng (BR-ghtk-002 chỉ còn là thông tin tham khảo nội bộ, không chặn thiết kế).
   - `500`/timeout/mất kết nối → "Không thể kết nối lúc này. Vui lòng thử lại sau." Giữ modal và dữ liệu đã nhập.
3. Bấm ✕/"Hủy" trước khi xác nhận thành công → đóng modal, không lưu kết nối.
4. Kết nối thành công tự động kéo theo: thiết lập địa chỉ lấy hàng dùng chung cho Goship/SPX/GHN/Ahamove/VNPost/J&T cũng áp dụng cho GHTK — vì GHTK nhận địa chỉ lấy hàng dạng **tên Tỉnh/Quận/Phường bằng chữ** (không mã hóa, xem BR-ghtk-004), EasyPOS gửi thẳng tên địa chỉ lấy hàng đang dùng chung mà không cần đối chiếu/ánh xạ `pick_address_id` — danh sách này chỉ lưu lại để tham khảo, không bắt buộc phải chọn.
5. Mọi API nghiệp vụ sau này cho shop này (tính phí, tạo đơn, hủy, tracking, in) dùng header `Token` = **token riêng của shop** (từ bước 2); riêng API tạo đơn (`POST /services/shipment/order`) gửi thêm header `X-Refer-Token` = token B2C của EasyPOS, theo đúng mô tả tài liệu B2C (xem FR-02). Các API khác (tính phí/tracking/hủy/in) tài liệu B2C không có trang riêng mô tả có cần `X-Refer-Token` hay không — v1 tạm chỉ gửi `Token` riêng của shop cho các API đó; dev tự xác định chính xác khi implement (thử gọi API thật), không phải Open Question nghiệp vụ.

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|-------|-------|
| BR-ghtk-001 | Kết nối GHTK dùng mô hình B2C/Đa tài khoản: mỗi shop có 1 tài khoản + token GHTK riêng. EasyPOS **chỉ hỗ trợ liên kết tài khoản đã có sẵn** qua `POST /services/shops/token` (email+password, header `Token` = Token B2C của EasyPOS) — **không** dùng API `shops/add` để tự tạo tài khoản mới hộ shop; shop chưa có tài khoản GHTK thì EasyPOS dẫn link hướng dẫn đăng ký (`https://ghtk.vn/blog/huong-dan-dang-ky-ghtk/`) để shop tự đăng ký ở kênh chính thức của GHTK. Không OTP/SMS. |
| BR-ghtk-002 | Lưu ý: "API lấy token" ở đây là tên gọi nội bộ của **endpoint** GHTK (`POST /services/shops/token`) mà EasyPOS gọi ngầm sau khi shop nhập Email+Mật khẩu — **không phải** 1 field "Token" mà người dùng phải tự nhập. Theo đúng tài liệu GHTK, endpoint này chỉ chạy được nếu tài khoản đã được đánh dấu là **tài khoản B2C** ("Chỉ tài khoản B2C mới được sử dụng API lấy token") — điều kiện để đạt trạng thái này chưa được tài liệu công khai xác nhận. **Quyết định (v1, đã chốt):** không cần phân biệt lý do thất bại (sai email/mật khẩu hay tài khoản chưa đủ điều kiện B2C) — xử lý gộp chung 1 thông báo lỗi, không ảnh hưởng tới thiết kế hay cần GHTK xác nhận trước khi triển khai. |
| BR-ghtk-003b | Tài liệu GHTK không công bố thời hạn/cơ chế hết hạn của token riêng từng shop — v1 coi token không tự hết hạn; nếu một API nghiệp vụ bị từ chối do lỗi xác thực (`401`/nhóm mã `201xx`) thì báo "Kết nối GHTK đã hết hiệu lực. Vui lòng kết nối lại." (chạy lại FR-01). |

---

### FR-02 — Tạo đơn vận chuyển GHTK từ đơn bán hàng

**Nguồn:** `GET /services/shipment/fee` (tính phí), `POST /services/shipment/order` (tạo đơn), `GET /services/address/getAddressLevel4` (địa chỉ cấp 4, khi cần), `GET /open/api/v1/shop/solution/list` (danh sách giải pháp).

**Màn hình:** Tại màn **Bán hàng**, tab "Chi tiết đơn hàng" + tab "ĐVVC" — bổ sung GHTK vào danh sách đơn vị hiện có (Goship/SPX/GHN/Ahamove/VNPost/J&T), không phải màn/popup riêng.

**Địa chỉ — điểm khác biệt lớn nhất của GHTK (quan trọng):** khác mọi đối tác đã tích hợp (GHN/VNPost dùng mã/ID tra cứu trước, J&T dùng mã area), **GHTK nhận địa chỉ Tỉnh/Quận/Phường dưới dạng tên chữ tự do** (`province`, `district`, `ward`), không cần bảng ánh xạ mã nội bộ — đây là điểm giúp tích hợp GHTK đơn giản hơn hẳn về khâu địa chỉ. Tài liệu "Specific Addresses" (`getAddressLevel4`) có ghi "Với 1 số địa chỉ, đây là thông tin bắt buộc cần truyền lên ở API đăng đơn", nhưng **đã xác nhận trực tiếp với GHTK: API này KHÔNG bắt buộc** — chỉ dùng để tra thêm tên địa chỉ cấp 4 hỗ trợ truyền vào API đăng đơn cho chính xác hơn, có thể bỏ qua hoàn toàn. **Quyết định (v1, đã chốt):** EasyPOS không gọi `GET /services/address/getAddressLevel4` — luôn gửi địa chỉ tự do (`province`/`district`/`ward`/`street`/`address` theo đúng địa chỉ đã lưu của đơn), đơn giản hóa tối đa, đúng theo xác nhận của GHTK.

1. Nhân viên bán hàng chọn vận chuyển cho đơn đang tạo. Đơn đã hủy/đóng hoặc đã có vận đơn GHTK → không cho tạo vận đơn mới.
2. Nhập địa chỉ người nhận (tên, SĐT, Tỉnh/TP, Quận/Huyện, Phường/Xã, địa chỉ chi tiết — toàn bộ dạng tên chữ, không có bước chọn theo mã) + danh sách sản phẩm trong đơn.
   - **Khác biệt kiện hàng so với mọi đối tác đã tích hợp:** GHTK yêu cầu khai báo **danh sách sản phẩm từng dòng** (`products[]`: tên, cân nặng, số lượng, giá trị, kích thước — mỗi API tạo đơn), không phải 1 field "tổng cân nặng đơn" như GHN/VNPost/Ahamove. **Quyết định (v1, đã chốt):** EasyPOS tái sử dụng đúng danh sách dòng sản phẩm đã có sẵn trong đơn bán (tên, số lượng, đơn giá) — cân nặng từng sản phẩm lấy theo thuộc tính cân nặng đã khai báo ở Quản lý sản phẩm nếu có, dòng nào thiếu cân nặng thì bỏ trống (GHTK tài liệu xác nhận: nếu bỏ trống `total_weight` tổng, hệ thống **tự tính từ `products[]`** — nên cân nặng từng dòng vẫn nên điền đủ để kết quả tính đúng).
3. **Quyết định (v1, đã chốt — tránh sai lệch đơn vị cân nặng giữa 2 API):** tài liệu xác nhận `GET /services/shipment/fee` nhận cân nặng theo **gram**, còn `POST /services/shipment/order` yêu cầu cân nặng từng sản phẩm theo **kilogram** ("tất cả trọng lượng sản phẩm phải tính bằng kilogram", áp dụng từ phía GHTK) — EasyPOS tự quy đổi đúng đơn vị cho từng lời gọi API tương ứng (BR-ghtk-003), người dùng chỉ nhập 1 lần theo đơn vị hiển thị quen thuộc (kg).
4. (Hệ thống tự động) gọi `GET /services/shipment/fee` với địa chỉ gửi (theo địa chỉ lấy hàng mặc định, FR-01 bước 5), địa chỉ nhận, tổng cân nặng (gram), giá trị khai báo (nếu có) và phương tiện vận chuyển mặc định để hiện phí so sánh ban đầu.
   - GHTK phục vụ địa chỉ (`fee.delivery = true`) → hiện số phí.
   - `fee.delivery = false` hoặc lỗi (thiếu field bắt buộc `province`/`district`/`pick_province`/`pick_district`) → hiện "Không khả dụng" kèm lý do.
   - Chưa nhận được kết quả → báo chưa tính được phí, cho thử lại.
5. Chọn "GHTK" trong danh sách → hiện khối field riêng của GHTK:
   - **Phương tiện vận chuyển (`transport`):** radio "Đường bộ" (`road`) / "Đường hàng không" (`fly`) — **mặc định "Đường bộ".** Tài liệu GHTK thực ra **không công bố rõ giá trị mặc định** khi bỏ trống field này (chỉ nói "nếu phương thức không hợp lệ thì GHTK tự nhảy về PTVC mặc định", không nói default là gì — bản nháp trước của tài liệu này từng suy diễn nhầm thành "fly", đã sửa lại). **Quyết định (v1, đã chốt):** chọn "Đường bộ" làm mặc định vì đúng bản chất dịch vụ cốt lõi của GHTK (giao hàng tiết kiệm/đường bộ phổ thông, đường bay chỉ là lựa chọn nâng cao cho tuyến xa/gấp) — cùng khái niệm với "Phương tiện vận chuyển" của VNPost, cho nhân viên bán hàng tự chọn lại, không hardcode (ảnh hưởng thật tới phí theo `GET /services/shipment/fee`).
     **Đã làm rõ (2026-10-28):** tài liệu tạo đơn còn liệt kê field **`actual_transfer_method`** với mô tả đầy đủ: *"Trường này lưu đường vận chuyển của đơn hàng, mặc định là đường bay (fly). Nếu đơn hàng được chuyển bằng đường bộ (road), bạn sẽ nhận được thông báo của GHTK."* — đây là field GHTK **tự ghi lại/thông báo phương thức vận chuyển thực tế đã dùng**, không phải field EasyPOS cần gửi lên khi tạo đơn. **Quyết định (v1, đã chốt):** không gửi `actual_transfer_method` (chỉ gửi `transport` theo lựa chọn người dùng, đúng theo sample request mẫu GHTK) — không còn là Open Question.
   - **Hình thức gửi hàng (`pick_option`):** radio "Shipper đến lấy hàng" (`cod`, mặc định) / "Gửi tại bưu cục GHTK" (`post`) — **xác nhận trực tiếp từ GHTK:** `cod` = tài xế/shipper của GHTK đến tận nơi lấy hàng; `post` = shop tự mang hàng ra gửi tại bưu cục GHTK (không liên quan tới việc có thu hộ COD hay không — tên gọi `cod` ở đây chỉ nghĩa là "lấy hàng bởi shipper", không phải cờ bật/tắt thu hộ). Cùng khái niệm với "Hình thức gửi hàng" của VNPost. **Sửa lại so với bản nháp trước:** trước đây v1 cố định cứng `"cod"` và coi đây là field kỹ thuật không rõ nghĩa — nay đã có xác nhận ý nghĩa rõ ràng, đưa vào làm field chọn được thật sự, không hardcode.
   - **Thu hộ (COD, `pick_money`):** radio "Thu hộ (COD)" / "Không COD" (mặc định "Không COD", gửi `pick_money = 0`); chọn COD thì nhập số tiền. **Xác nhận trực tiếp từ GHTK:** hạn mức mặc định **20.000.000đ/đơn**, có thể cấu hình tùy chỉnh theo tài khoản (khác VNPost/GHN có mức cố định 50 triệu không đổi được) — v1 hiển thị 20 triệu làm mức tham khảo/validate mặc định tại UI, nhưng không chặn cứng nếu GHTK đã cấu hình hạn mức khác cho tài khoản đó; để GHTK tự xác nhận/từ chối qua lỗi tạo đơn là nguồn đúng cuối cùng.
   - **Ai trả phí ship (`is_freeship`):** radio "Khách hàng trả phí ship" (mặc định, `is_freeship=0`) / "Shop trả phí ship (Freeship)" (`is_freeship=1`) — nếu chọn Freeship, khách chỉ phải trả đúng `pick_money` COD, không cộng thêm phí ship.
   - **Khai giá hàng hóa (`value`):** ô nhập giá trị khai báo — **rà soát lại: `value` thực ra là field BẮT BUỘC của API tạo đơn** (bản nháp trước ghi nhầm là tùy chọn). Mặc định điền sẵn theo tổng giá trị sản phẩm trong đơn, nhân viên bán hàng xem là "tùy chọn chỉnh sửa" nhưng hệ thống luôn tự gửi kèm 1 giá trị > 0 (không bao giờ bỏ trống xuống BE), nên không đổi hành vi, chỉ sửa lại đúng bản chất bắt buộc cho rõ ràng. Dùng để GHTK tính bồi thường khi mất/hỏng hàng.
     - **Hàng giá trị cao (tag `2`):** theo đúng tài liệu GHTK, khi `value` vượt **3.000.000đ** (ngưỡng áp dụng cho shop bán lẻ/B2C — tài liệu phân biệt 3 triệu cho B2C và 1 triệu cho C2C, EasyPOS luôn ở vai trò B2C) → **tự động gắn thêm tag `2`** vào đơn, không cần nhân viên bán hàng tự chọn: phí bảo hiểm 0.5% giá trị khai báo, mức bồi thường tối đa 20.000.000đ nếu có chứng từ (BR-ghtk-007).
   - **Cho xem hàng trước khi nhận (tag `10`):** radio "Cho xem hàng" / "Không cho xem hàng" (mặc định "Không cho xem hàng") — cùng khái niệm "Hình thức kiểm hàng" của GHN/VNPost.
   - **Gọi điện cho shop khi khách từ chối nhận (tag `13`):** switch bật/tắt, mặc định tắt — field riêng của GHTK, các đối tác khác chưa có khái niệm tương đương.
   - **Ghi chú (`note`):** freetext, tối đa **120 ký tự** (giới hạn xác nhận trực tiếp từ tài liệu GHTK, áp dụng từ 24/2/2020) — vượt quá, cắt bớt hoặc báo lỗi tại trường.
   - **Quyết định (v1, đã chốt) — các dịch vụ cộng thêm khác ngoài phạm vi:** tag `17`/`18` (giao một phần — chọn nhận/đổi phần còn lại), tag `19` (thu phí khi khách từ chối nhận, cần thêm field `not_delivered_fee`), tag `62` (giao hàng kèm thu hồi giấy tờ) và `sub_tags` (phân loại cây giống khi gắn tag 2) — **không đưa vào UI v1**, giống cách các đối tác khác cũng không mở hết mọi add-on ở vòng đầu; chỉ bật khi có nhu cầu nghiệp vụ cụ thể sau này.
   - **Quyết định (v1, đã chốt) — không dùng `solutions`/`gam_solutions`:** API `GET /open/api/v1/shop/solution/list` trả về danh sách "giải pháp" (gói dịch vụ cấp tài khoản, vd "Gói giải pháp an toàn hàng hoá toàn diện") nhưng tài liệu công khai không mô tả đủ rõ ý nghĩa nghiệp vụ/điều kiện áp dụng từng giải pháp cho người dùng cuối chọn — v1 không đưa `gam_solutions` vào form tạo đơn, để trống (GHTK tự áp giải pháp mặc định của tài khoản nếu có).
   - **Quyết định (v1, đã chốt) — không dùng `opm`:** field kỹ thuật "1 = đơn chỉ thu tiền, 0 = mặc định" (rà soát lại 2026-10-28) — tài liệu không mô tả rõ ý nghĩa nghiệp vụ đầy đủ của chế độ "chỉ thu tiền" này, giống cách các field kỹ thuật ít gặp khác (`label_id`, `other_client_id`) không được đưa vào v1 — để mặc định `0`, không expose cho nhân viên bán hàng.
   - **Lịch lấy/giao hàng mong muốn (tùy chọn):** 2 ô ngày (`pick_date`/`deliver_date`) + ca (Sáng/Chiều, `pick_work_shift`/`deliver_work_shift`) — để trống thì GHTK tự xếp lịch mặc định.
6. Mỗi khi thay đổi phương tiện/COD/khai giá → gọi lại `GET /services/shipment/fee`, cập nhật phí dự kiến; phí không tính được → khóa thao tác tiếp tục.
7. Kiểm tra lại thông tin, bấm "Thanh toán" → gọi `POST /services/shipment/order` cùng lúc hoàn tất thanh toán:

| Nhóm | Trường API GHTK | Nguồn/ghi chú |
|---|---|---|
| Header | `Token` / `X-Refer-Token` | `Token` = token riêng của shop (lấy từ FR-01); `X-Refer-Token` = token B2C cấp hệ thống của EasyPOS — theo đúng tài liệu B2C ("API đăng đơn giống API thường nhưng cần gửi thêm thông tin") |
| Chung | `order.id` | Mã đơn nội bộ EasyPOS tự sinh, **duy nhất, không gửi lại nếu lần trước đã tạo thành công** (BR-ghtk-006) |
| Chung | `order.pick_option` | Theo lựa chọn "Hình thức gửi hàng" ở bước 5 (`cod` = shipper đến lấy, mặc định; `post` = shop tự gửi tại bưu cục) |
| Chung | `order.transport` | Theo lựa chọn bước 5 (`road`/`fly`) |
| Người gửi | `order.pick_name`, `pick_address`, `pick_province`, `pick_district`, `pick_ward`, `pick_tel` | Theo địa chỉ lấy hàng dùng chung (FR-01 bước 5), dạng tên chữ |
| Người nhận | `order.name`, `address`, `province`, `district`, `ward`, `tel`, `hamlet`/`street` (1 trong 2 bắt buộc) | Đã nhập ở bước 2 |
| Giá trị/COD | `order.value`, `order.pick_money`, `order.is_freeship` | Theo lựa chọn bước 5 |
| Kiện hàng | `products[]` (`name`, `weight` theo **kilogram**, `quantity`, `price`, kích thước tùy chọn) | Theo danh sách sản phẩm đơn bán (bước 2–3) |
| Dịch vụ cộng thêm | `order.tags[]` (gồm `2` nếu khai giá vượt ngưỡng, `10` nếu cho xem hàng, `13` nếu bật gọi điện) | Theo lựa chọn bước 5 |
| Khác | `order.note` (≤120 ký tự), `order.pick_date`/`deliver_date`/`pick_work_shift`/`deliver_work_shift` (tùy chọn) | Theo lựa chọn bước 5 |

   - GHTK xác nhận tạo thành công (`success: true`) → "Tạo vận đơn GHTK thành công. Mã vận đơn: {order.label}."; lưu `label` (mã vận đơn), `tracking_id`, `area`, `fee`, `insurance_fee`, `estimated_pick_time`, `estimated_deliver_time`, đơn chuyển trạng thái tương ứng `status_id` trả về (vd `2`).
   - `success: false`, `error.code = "ORDER_ID_EXIST"` (trùng `order.id`) → đây là tín hiệu đơn đã từng tạo thành công trước đó với đúng mã này (thường do retry sau timeout) — **không tạo đơn mới**, tra cứu lại qua FR-04 (`GET /services/shipment/v2/{order.id}`) bằng chính `order.id` để lấy đúng vận đơn đã tồn tại, hiển thị kết quả như đã tạo thành công.
   - `success: false`, lỗi xác thực (nhóm `201xx`) → "Kết nối GHTK đã hết hiệu lực. Vui lòng kết nối lại."
   - `success: false`, lỗi dữ liệu đơn (nhóm `301xx`–`306xx`: thiếu field, cân nặng không hợp lệ, trùng mã, địa chỉ không hỗ trợ, hàng cấm) → "Thông tin chưa hợp lệ, vui lòng kiểm tra lại thông tin đơn hàng." kèm nguyên văn `message` GHTK trả về khi có (tài liệu không xác nhận GHTK trả tên trường cụ thể bị lỗi cho mọi mã trong nhóm này).
   - Timeout/mất kết nối, hoặc EasyPOS không lưu được kết quả sau khi GHTK có thể đã tạo đơn → "Đang xác minh kết quả với GHTK, vui lòng đợi trong giây lát.", giữ đơn ở "Đang xác minh", KHÔNG gọi tạo đơn lần nữa; đối chiếu lại bằng `order.id` (qua FR-04) trước khi cho thử lại, tránh tạo vận đơn trùng.

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|-------|-------|
| BR-ghtk-003 | `GET /services/shipment/fee` nhận cân nặng theo **gram**; `POST /services/shipment/order` yêu cầu cân nặng từng sản phẩm theo **kilogram** ("tất cả trọng lượng sản phẩm phải tính bằng kilogram" — xác nhận từ tài liệu GHTK). EasyPOS tự quy đổi đúng đơn vị cho từng API, người dùng chỉ nhập 1 lần. |
| BR-ghtk-004 | Địa chỉ gửi/nhận dùng **tên** Tỉnh/Quận/Phường (text tự do), không mã hóa — khác hẳn GHN/VNPost (dùng mã/ID tra cứu trước). API `getAddressLevel4` **không bắt buộc** (xác nhận trực tiếp từ GHTK) — v1 không gọi API này, luôn gửi địa chỉ tự do. |
| BR-ghtk-005 | Đơn GHTK khai báo theo danh sách sản phẩm (`products[]`, mỗi dòng có cân nặng riêng) — khác GHN/VNPost/Ahamove/J&T (1 field cân nặng tổng cho cả đơn). EasyPOS tái sử dụng dữ liệu dòng sản phẩm có sẵn trong đơn bán; nếu bỏ trống tổng cân nặng, GHTK tự tính từ `products[]`. |
| BR-ghtk-006 | `order.id` (mã đơn nội bộ, truyền làm mã đối chiếu) phải duy nhất và **không được gửi lại** nếu đã từng tạo thành công — GHTK từ chối với lỗi `ORDER_ID_EXIST`. Nghi ngờ timeout/mất kết nối thì tra cứu qua FR-04 bằng đúng `order.id` trước khi thử tạo lại, không gọi tạo đơn lần 2 với cùng mã. |
| BR-ghtk-007 | `value` (giá trị khai báo) luôn gửi theo giá trị đơn hàng; khi vượt **3.000.000đ** (ngưỡng B2C theo tài liệu GHTK), hệ thống tự động gắn thêm tag `2` (hàng giá trị cao — phí bảo hiểm 0.5% giá trị khai báo, bồi thường tối đa 20.000.000đ kèm chứng từ), không cần nhân viên bán hàng tự chọn. |
| BR-ghtk-015 | Ghi chú (`note`) giới hạn tối đa **120 ký tự** (áp dụng từ 24/2/2020 theo tài liệu GHTK). |
| BR-ghtk-016 | `order.pick_option` (Hình thức gửi hàng): `cod` = shipper GHTK đến tận nơi lấy hàng (mặc định); `post` = shop tự mang hàng ra gửi tại bưu cục GHTK — xác nhận trực tiếp từ GHTK, không liên quan tới việc có thu hộ COD hay không. |
| BR-ghtk-017 | `order.pick_money` (COD) hạn mức mặc định **20.000.000đ/đơn**, có thể được GHTK cấu hình tùy chỉnh theo từng tài khoản (xác nhận trực tiếp từ GHTK) — v1 dùng 20 triệu làm mức tham khảo hiển thị, không chặn cứng vượt mức này ở phía EasyPOS. |

---

### FR-03 — In vận đơn GHTK

**Nguồn:** `GET /services/label/{TRACKING_ORDER}`.

**Khác biệt so với GHN/VNPost:** GHN dùng mô hình "lấy token in rồi mở link trang in" (điều hướng sang domain GHN); VNPost trả PDF dạng chuỗi **Base64 trong JSON**. GHTK trả thẳng **file PDF nhị phân** (`Content-Type: application/pdf`) ngay trong response HTTP — EasyPOS nhận trực tiếp blob PDF (không cần decode Base64), mở/in ngay trong trình duyệt.

1. 3 điểm vào tương tự các đối tác khác (icon ở Quản lý vận đơn, popup Chi tiết vận đơn, popup Chi tiết hóa đơn). **Quyết định (v1, đã chốt):** tài liệu GHTK không nêu rõ giới hạn trạng thái nào mới cho phép in lại — v1 cho phép in khi vận đơn chưa ở nhóm "Kết thúc"/"Hủy" (an toàn, nhất quán nguyên tắc đã áp dụng cho VNPost).
2. Bấm "In vận đơn" → mở popup xác nhận, hiện 2 lựa chọn (giống GHN, khác VNPost không có bước này): **Khổ giấy** (A5/A6, mặc định A6) và **Hướng in** (Dọc/Ngang, mặc định Dọc).
3. Bấm "In" → gọi `GET /services/label/{mã vận đơn}?ORIGINAL={portrait|landscape}&PAGE_SIZE={A5|A6}`.
4. GHTK trả PDF nhị phân thành công → EasyPOS mở tab mới hiển thị/in trực tiếp (không điều hướng sang domain GHTK).
5. Lỗi (JSON `success: false`, nhóm mã `40101`) → "Không tạo được lệnh in. Vui lòng thử lại."; không tự động gọi lại.

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|-------|-------|
| BR-ghtk-008 | In vận đơn cho chọn Khổ giấy (A5/A6, mặc định A6) và Hướng in (Dọc/Ngang, mặc định Dọc) theo đúng tham số API. Cho phép in lại không giới hạn số lần khi vận đơn chưa ở nhóm "Kết thúc"/"Hủy" (tài liệu không công bố mốc trạng thái cụ thể). |

---

### FR-04 — Xem chi tiết vận đơn / theo dõi trạng thái

**Nguồn:** `GET /services/shipment/v2/{TRACKING_ORDER}` (chi tiết + trạng thái), Webhook (đẩy chủ động).

**Màn hình:** Popup "Chi tiết vận đơn", 2 tab "Thông tin vận đơn" và "Lịch sử giao hàng" — giữ đúng khung màn hình dùng chung với GHN/Ahamove/VNPost/J&T.

**Tab "Thông tin vận đơn":** mã vận đơn (`label_id`), mã đơn nội bộ (`partner_id`), đơn vị vận chuyển (cố định "GHTK"), trạng thái (`status`/`status_text`), ngày tạo/cập nhật (`created`/`modified`), ghi chú (`message`), ngày lấy/giao dự kiến (`pick_date`/`deliver_date`), người nhận (`customer_fullname`/`customer_tel`/`address`), số ngày lưu kho (`storage_day`), chi phí (`ship_money`, `insurance`, `value`, `pick_money`), cân nặng (`weight`, gram), ai trả phí ship (`is_freeship`), phụ phí khác (`ext_fees`).

> Gọi lại `GET /services/shipment/v2/{...}` khi mở popup để làm mới dữ liệu, không chỉ dựa vào dữ liệu đã lưu lúc tạo đơn (giống các đối tác khác).

**Tab "Lịch sử giao hàng":** dựng timeline từ chuỗi cập nhật `status`/`status_text` đã nhận qua webhook theo thời gian, kết hợp làm mới qua API khi mở popup. **Quyết định (v1, đã chốt — gộp cặp mã "chính thức"/"shipper tự báo"):** 6 cặp mã trùng ý nghĩa (`123`↔`3`, `127`↔`7`, `128`↔`8`, `45`↔`5`, `49`↔`9`, `410`↔`10`) chỉ hiện **1 dòng duy nhất** trên timeline nếu cả 2 mã trong cùng 1 cặp đến liên tiếp nhau (ưu tiên hiển thị tên trạng thái "chính thức", vd "Đã giao hàng" thay vì "Shipper báo đã giao hàng") — tránh gây rối cho nhân viên bán hàng khi xem 2 dòng trông như trùng lặp cho cùng 1 sự kiện thực tế. Nếu chỉ nhận được 1 trong 2 mã của cặp (mã còn lại không tới hoặc tới cách xa), vẫn hiện bình thường, không chờ ghép cặp.

**Trạng thái vận đơn — đã có bảng đầy đủ (xác nhận trực tiếp từ GHTK, trang Webhook mục "Trạng thái đơn hàng"):**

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

Các mã `123`/`127`/`128`/`45`/`49`/`410` là tín hiệu do **shipper tự báo qua app** (song song với mã nghiệp vụ gốc `3`/`12`/`7`/`8`/`5`/`9`/`10` do back-office GHTK xác nhận) — EasyPOS gom cùng nhóm với mã gốc tương ứng theo đúng tên gọi, không tách riêng.

`status`/`status_id` nhận được mà không có trong bảng trên → hiển thị nguyên văn `status_text` GHTK trả về, không tự xếp nhóm — áp dụng đúng nguyên tắc dùng chung cho GHN/Ahamove/VNPost/J&T.

**Webhook — đồng bộ trạng thái chủ động:** GHTK đẩy webhook (POST) tới URL callback EasyPOS đã đăng ký, payload gồm `label_id`, `partner_id`, `status_id`, `action_time`, `reason_code`, `reason`, `weight`, `fee`, `return_part_package`. **Yêu cầu EasyPOS phản hồi HTTP 200** — không phản hồi hoặc trả mã khác 200 → **GHTK gửi lại đúng 1 lần** (khác Ahamove retry 5 lần/20 phút, khác VNPost không retry lần nào). Tài liệu công khai không mô tả cơ chế xác thực chữ ký (signature/HMAC) cho webhook — khác VNPost (RSA-SHA256) và Ahamove (API-KEY/Bearer/Basic). **Thuộc về dev tự đảm bảo khi implement** (không phải Open Question nghiệp vụ) — EasyPOS vốn đã không coi webhook là nguồn duy nhất (BR-ghtk-010), vẫn đồng bộ định kỳ qua API thật để tự sửa nếu có dữ liệu sai lệch.

**Quyết định (v1, đã chốt — nguyên tắc đáp ứng đủ, tránh lỗi):** vì GHTK chỉ retry đúng 1 lần (rủi ro mất cập nhật thấp hơn VNPost nhưng vẫn có), EasyPOS vẫn chạy thêm **tác vụ đồng bộ định kỳ** (vd mỗi 30–60 phút) gọi lại `GET /services/shipment/v2/{...}` cho các vận đơn GHTK chưa ở trạng thái kết thúc, bù lại các lần cả webhook gốc lẫn lần retry duy nhất đều thất bại.

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|-------|-------|
| BR-ghtk-009 | Trạng thái vận đơn GHTK (`status`/`status_id`) gom theo bảng ánh xạ ở trên (xác nhận trực tiếp từ GHTK, trang Webhook) — mã lạ không có trong bảng → hiển thị nguyên văn `status_text`, không tự xếp nhóm. |
| BR-ghtk-010 | Webhook GHTK retry đúng **1 lần** nếu EasyPOS không phản hồi HTTP 200/timeout. EasyPOS chạy thêm tác vụ đồng bộ định kỳ gọi lại API trạng thái cho các vận đơn chưa kết thúc, bù cho trường hợp cả webhook gốc lẫn lần retry duy nhất đều thất bại. |
| BR-ghtk-018 | Timeline "Lịch sử giao hàng" gộp 1 dòng cho mỗi cặp mã trạng thái "chính thức"/"shipper tự báo" trùng ý nghĩa (`123`↔`3`, `127`↔`7`, `128`↔`8`, `45`↔`5`, `49`↔`9`, `410`↔`10`) khi cả 2 đến liên tiếp — tránh hiện 2 dòng trùng ý nghĩa cho cùng 1 sự kiện. |

---

### FR-05 — Hủy đơn hàng có vận đơn GHTK

**Nguồn:** `POST /services/shipment/cancel/{TRACKING_ORDER}` (hoặc `partner_id:{order.id}`).

**Khác biệt so với VNPost:** VNPost có thể trả kết quả tức thì HOẶC chuyển trạng thái "Chờ xử lý" tùy `Type`. GHTK theo đúng tài liệu luôn trả kết quả **đồng bộ, tức thì** (`success: true/false`) — không có trạng thái trung gian chờ xác nhận, giống mô hình đơn giản của GHN/Ahamove.

1. Chọn "Hủy" trên đơn có vận đơn GHTK — chỉ hiện khi trạng thái đã lưu thuộc nhóm cho phép hủy theo đúng tài liệu GHTK: **status `1` (chưa tiếp nhận), `2` (đã tiếp nhận), `12` (đang lấy hàng)** — các trạng thái khác (đã lấy hàng/đang giao/đã giao...) không cho hủy qua API này.
2. Bấm "Xác nhận hủy" → khóa nút, gọi `POST /services/shipment/cancel/{order.id}`.
3. Đọc kết quả ngay:
   - `success: true` → đơn hàng và vận đơn chuyển "Đã hủy" ngay, ghi lịch sử, báo "Hủy đơn hàng thành công."
   - `success: false`, message dạng "đã ở trạng thái hủy" → đồng bộ lại UI về "Đã hủy" (đơn đã bị hủy từ phía GHTK trước đó, vd do GHTK tự hủy), báo "Vận đơn đã được hủy trước đó."
   - `success: false`, message dạng "đã lấy hàng, không thể hủy" (nhóm lỗi `501xx`: đã hủy/đã lấy/đang giao/đã giao/đã đối soát) → giữ nguyên đơn hàng và vận đơn, báo "Vận đơn đã qua giai đoạn cho phép hủy. Vui lòng liên hệ GHTK nếu cần hỗ trợ thêm."
   - Timeout/mất kết nối → "Không xác định được kết quả hủy, vui lòng kiểm tra lại trạng thái đơn trước khi thử lại." (tra qua FR-04), không tự động gọi lại.
4. Bấm "Hủy bỏ"/đóng popup trước khi xác nhận → giữ nguyên đơn hàng và vận đơn, không gọi GHTK.

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|-------|-------|
| BR-ghtk-011 | Chỉ cho phép thao tác "Hủy" khi vận đơn GHTK đang ở status `1`/`2`/`12` (chưa tiếp nhận/đã tiếp nhận/đang lấy hàng) — theo đúng điều kiện công bố của API Hủy đơn GHTK. |
| BR-ghtk-012 | Kết quả hủy GHTK luôn đồng bộ, tức thì (`success: true/false`) — không có trạng thái trung gian "chờ xác nhận" như VNPost. |

---

### FR-06 — Hiệu chỉnh đơn hàng

**Nguồn:** `POST /open/api/v1/ticket/update-package` — tài liệu "Submit Ticket" tại `pro-docs.ghtk.vn/91-g5-api/` (trang riêng, không nằm trong sitemap `api.ghtk.vn/docs/submit-order/` đã đọc ban đầu — xác nhận bổ sung trực tiếp từ GHTK, 2026-10-28, anh Thu Hồng cung cấp nội dung trang do trang yêu cầu mật khẩu). **Sửa lại nhận định trước đó:** bản nháp trước của tài liệu này từng kết luận "GHTK không công bố API hiệu chỉnh đơn hàng" — kết luận đó **sai**, chỉ vì tài liệu nằm ở 1 trang riêng (hệ thống "Ticket") chưa được rà tới, không phải GHTK thực sự thiếu tính năng này.

**Cùng 1 endpoint cho cả 3 loại hiệu chỉnh, phân biệt bằng `feedback_type_id`:**

| `feedback_type_id` | Loại ticket | Field chính |
|---|---|---|
| `12` | Sửa SĐT (và tên) người nhận | `customer_tel` (bắt buộc), `customer_fullname` (tùy chọn) |
| `9` | Sửa tiền thu hộ & giá trị khai báo | `pick_money` (bắt buộc), `value` (tùy chọn), `is_freeship` (tùy chọn), `content` (tùy chọn — ghi chú/lý do) |
| `11` | Sửa địa chỉ giao hàng | `customer_province`, `customer_district` (bắt buộc); `customer_ward` HOẶC `customer_street` (1 trong 2 bắt buộc); `customer_hamlet` (bắt buộc, gửi `"Khác"` nếu không có); `customer_first_address` (bắt buộc) |

Mọi request đều cần định danh đơn qua `order` (Long — số `tracking_id` GHTK trả về lúc tạo đơn, **ưu tiên dùng trường này** theo đúng tài liệu) HOẶC `client_id` (String — chính là `order.id` nội bộ EasyPOS, dùng khi chưa có `tracking_id`).

**Phát hiện quan trọng — đây là hệ thống TICKET bất đồng bộ, không phải sửa tức thì:** response thành công ghi rõ *"Yêu cầu sửa số điện thoại **được gửi** thành công."* / *"Yêu cầu Sửa tiền đơn hàng **được gửi** thành công."* / *"Yêu cầu Sửa địa chỉ giao hàng **được gửi** thành công."* — nghĩa là GHTK chỉ xác nhận đã **nhận được yêu cầu**, không xác nhận đã **áp dụng xong** thay đổi ngay trong response đó. Tài liệu không cung cấp API riêng để tra cứu "trạng thái xử lý ticket" — khác hẳn VNPost (`orderCorrection/updateCase`) hay GHN có cơ chế theo dõi rõ ràng.

1. Trên đơn có vận đơn GHTK, chọn "Sửa thông tin giao hàng" → hiện 3 lựa chọn: **"Sửa SĐT/Tên người nhận"** / **"Sửa địa chỉ giao hàng"** / **"Sửa COD & giá trị khai báo"** (chỉ sửa đúng 1 loại/lần, giống cách VNPost tách `AffairType`). **Quyết định (v1, đã chốt — thu hẹp lại, an toàn hơn bản trước):** chỉ hiện thao tác này khi vận đơn đang ở status `1`/`2`/`3`/`12` (chưa tiếp nhận / đã tiếp nhận / đã lấy hàng-đã nhập kho / đang lấy hàng) — **loại trừ status `4` (Đang giao hàng)** dù cùng nhóm hiển thị "Giao đi": một khi shipper đã cầm hàng đi giao (status 4) thì sửa SĐT/địa chỉ không còn kịp tới tay shipper, cho sửa lúc đó dễ gây hiểu nhầm là đã cập nhật trong khi thực tế không ai nhận được thông tin mới. GHTK không công bố rõ điều kiện trạng thái thật (xem Open Questions) — đây vẫn là suy đoán an toàn của EasyPOS, chưa phải xác nhận chính thức.
2. Chọn loại cần sửa → hiện đúng field tương ứng (bảng trên), điền sẵn giá trị hiện tại để sửa.
3. Bấm "Gửi yêu cầu" → gọi `POST /open/api/v1/ticket/update-package` với `feedback_type_id` + field tương ứng + `order`/`client_id`.
4. Kết quả:
   - `success: true` → **không báo "Sửa thành công"** (vì GHTK chỉ xác nhận đã nhận ticket) — báo "Đã gửi yêu cầu sửa {tên loại} tới GHTK, đang chờ xử lý.", đơn chuyển trạng thái tạm "Đang chờ GHTK xác nhận sửa {loại}" (trạng thái trung gian riêng của EasyPOS, GHTK không có khái niệm này).
   - `success: false` → hiển thị nguyên văn `message` GHTK trả về (vd "Không tìm thấy thông tin đơn hàng.", "Yêu cầu không hợp lệ."), giữ nguyên thông tin cũ.
5. (Ngầm, định kỳ) Vì không có API tra trạng thái ticket, EasyPOS tự động gọi lại `GET /services/shipment/v2/{...}` định kỳ cho các đơn đang "Đang chờ GHTK xác nhận sửa..." — khi field tương ứng (`customer_tel`/địa chỉ/`pick_money`) trong response đã đổi đúng giá trị vừa gửi → coi như GHTK đã xử lý xong, cập nhật lại dữ liệu hiển thị và chuyển đơn về trạng thái bình thường.

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-ghtk-020 | Hiệu chỉnh đơn hàng GHTK dùng chung 1 endpoint `POST /open/api/v1/ticket/update-package`, phân biệt 3 loại bằng `feedback_type_id` (`12` SĐT, `9` COD/giá trị khai báo, `11` địa chỉ) — mỗi lần chỉ gửi đúng 1 loại, không gộp nhiều thay đổi trong 1 request. |
| BR-ghtk-021 | Đây là hệ thống **ticket bất đồng bộ** — `success: true` chỉ xác nhận đã gửi yêu cầu, KHÔNG xác nhận đã áp dụng xong thay đổi. EasyPOS không có API tra trạng thái ticket riêng (xem Open Questions) — tự đồng bộ định kỳ qua `GET /services/shipment/v2/{...}`, so sánh giá trị field tương ứng để tự suy ra ticket đã được xử lý. |
| BR-ghtk-022 | **(Quyết định v1, an toàn)** Chỉ cho phép "Sửa thông tin giao hàng" khi vận đơn đang ở status `1`/`2`/`3`/`12` — loại trừ status `4` (Đang giao hàng) dù cùng nhóm "Giao đi", vì shipper đã cầm hàng đi giao thì sửa SĐT/địa chỉ không còn kịp tới tay shipper. GHTK không công bố rõ điều kiện trạng thái thật (xem Open Questions). |

---

### FR-07 — Đối soát COD

**Nguồn:** `GET /services/shipment/v2/{TRACKING_ORDER}` (field `pick_money`, `status`, `fee`), response `POST /services/shipment/order` (dữ liệu đầu).

**Đã xác nhận trực tiếp với GHTK (2026-10-28) — chính 2 mã trạng thái đã có sẵn là tín hiệu đối soát, không cần field riêng:**
- `status = 5` (Đã giao hàng/Chưa đối soát) → GHTK/shipper **đã thu tiền COD từ người nhận**, nhưng **chưa chuyển khoản cho shop**.
- `status = 6` (Đã đối soát) → GHTK **đã chuyển khoản tiền COD về tài khoản shop**.

Nhờ phát hiện này, GHTK có đủ dữ liệu để **tự động tính Khớp/Lệch** giống GHN/VNPost — **sửa lại quyết định v1 trước đó** (từng định xử lý hoàn toàn thủ công như Ahamove vì tưởng thiếu dữ liệu nguồn xác nhận "đã chuyển COD").

**Quyết định (v1, đã chốt — nâng cấp lên tự động, giống GHN/VNPost):**

1. Mở màn Danh sách phiếu đối soát → hiển thị các phiếu trong khoảng ngày mặc định.
2. Bấm "Tạo phiếu đối soát", chọn Đơn vị vận chuyển "GHTK" và khoảng ngày tạo → hiển thị các vận đơn GHTK của cửa hàng, chưa thuộc phiếu đối soát nào, trạng thái thuộc **`5` (Đã giao hàng/Chưa đối soát) hoặc `6` (Đã đối soát)**, có COD > 0, kèm **dữ liệu đầu** đã lưu lúc tạo vận đơn.
3. Tick chọn vận đơn, bấm "Tiếp tục" → gọi `GET /services/shipment/v2/{...}` lấy **dữ liệu cuối** của từng vận đơn đã chọn.
4. Hệ thống tính Lệch COD, Lệch phí, Chênh lệch; xác định kết quả từng dòng; hiển thị bảng so sánh và tổng số liệu.
5. Kiểm tra số liệu, nhập ghi chú (nếu cần), bấm "Tạo phiếu" → lưu phiếu + chi tiết, đánh dấu các vận đơn đó đã đối soát.

**Dữ liệu đầu** (lấy từ response `POST /services/shipment/order`, không cập nhật lại sau đó): COD HT = `order.pick_money` đã gửi lúc tạo đơn; Phí HT = `fee`/`insurance_fee` trả về từ tạo đơn.

**Dữ liệu cuối** (lấy tại thời điểm bấm "Tiếp tục", từ `GET /services/shipment/v2/{...}`): Trạng thái ← `status`; COD ĐVVC ← `pick_money`; Đã chuyển COD ← `status = 6`; Phí ĐVVC ← `fee` hiện tại.

**Công thức** (giống GHN/VNPost): Lệch COD = COD ĐVVC − COD HT; Lệch phí = Phí ĐVVC − Phí HT; Chênh lệch = Lệch COD − Lệch phí. Kết quả từng dòng theo thứ tự ưu tiên: lỗi lấy dữ liệu → "Lỗi lấy dữ liệu"; COD ĐVVC > 0 mà `status ≠ 6` (tức đang ở `5`, đã thu nhưng chưa chuyển) → "Chưa chuyển COD", không tính vào tổng, vận đơn vẫn chưa đối soát để đối soát lần sau; Chênh lệch = 0 → "Khớp"; còn lại → "Lệch". Chỉ dòng "Khớp"/"Lệch" được tính vào tổng và lưu vào phiếu.

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-ghtk-019 | `status = 5` (Đã giao hàng/Chưa đối soát) xác nhận GHTK đã thu COD từ người nhận nhưng **chưa chuyển cho shop**; `status = 6` (Đã đối soát) xác nhận **đã chuyển khoản COD cho shop** — xác nhận trực tiếp từ GHTK (2026-10-28). Dùng đúng 2 mã này để tự động tính Khớp/Lệch, không cần đối chiếu thủ công. |

---

### FR-08 — Hoàn trả hàng (tái sử dụng toàn bộ logic SPX mục 3.12 — chỉ nêu điểm khác, theo đúng cách GHN đã làm)

**Nguồn:** `status` `11`/`20`/`21` (trang Webhook, "Trạng thái đơn hàng"); field `use_return_address`, `return_name`, `return_address`, `return_province`, `return_district`, `return_ward`, `return_tel`, `return_email` (trang Tạo đơn). Đối chiếu khung mẫu: Confluence **"Tích hợp Shopee Express"** mục 3.12 (màn "Đơn hoàn vận chuyển", popup "Chi tiết vận đơn hoàn", modal "Xác nhận nhận hàng", Luồng A/B theo hóa đơn điện tử, BR-00→BR-14) và **"Tích hợp Giao Hàng Nhanh"** FR-06 (cách GHN viết phần khác biệt so với SPX, không chép lại toàn bộ).

**Nguyên tắc (giống hệt cách GHN làm):** FR-08 của GHTK **áp dụng toàn bộ giao diện, logic kho và logic hóa đơn của SPX mục 3.12** — màn "Đơn hoàn vận chuyển", popup "Chi tiết vận đơn hoàn", modal "Xác nhận nhận hàng" (nhập kho theo "SL nhận", xuất kho phần chênh lệch kèm lý do, sinh hóa đơn điều chỉnh ở Luồng A nếu đơn đã liên kết hóa đơn điện tử hợp lệ), toàn bộ BR-00→BR-14 của SPX. **Không mô tả lại giao diện ở đây** — tài liệu này chỉ nêu đúng những điểm GHTK khác SPX/GHN.

**Cơ chế kích hoạt hoàn hàng — đã xác nhận qua FAQ công khai của GHTK (`ghtk.vn/hoi-dap/tra-hang-hoan-hang/`, 2026-10-28), khác hẳn mô hình "tự động sau N ngày" của SPX/J&T:**

1. Khi giao thất bại, đơn chuyển trạng thái **"Không giao được hàng (Lưu kho chờ shop check)"** — shop có **24 giờ** để phản hồi.
2. Sau 24 giờ không phản hồi, GHTK xử lý theo đúng **1 trong 3 chính sách trả hàng mà shop đã tự cấu hình sẵn trên hệ thống GHTK** (cấu hình cấp tài khoản, không phải lựa chọn theo từng đơn):
   - **Chính sách 1 — Tự động lưu kho chờ doanh nghiệp kiểm tra:** đơn tự lưu kho, phí lưu kho lũy tiến (ngày 1: 1.000đ/đơn; ngày 2: 2.000đ/đơn; từ ngày 3: 3.000đ/đơn/ngày), tối đa **30 ngày** (shop tự chỉnh thời gian lưu kho trên hệ thống GHTK, không quá 30 ngày). Muốn hoàn sớm hơn thì **gửi yêu cầu qua CSKH hoặc "hệ thống"** (không rõ có phải API hay chỉ qua web/app GHTK — xem Open Questions).
   - **Chính sách 2 — Không lưu kho, hoàn ngay:** hết 24h không phản hồi là hoàn về luôn, không tính phí lưu kho.
   - **Chính sách 3 — Không nhận hàng trả:** GHTK tự xử lý hàng theo quy định nội bộ, shop không nhận lại.
3. Khi đơn đã chuyển hoàn, trạng thái chuyển **"Lưu kho chờ xác nhận trả"** — GHTK lưu tại kho trả tối đa **30 ngày**, gửi email thông báo, và **shop phải chủ động làm 1 trong 2 việc** thì hàng mới thực sự về tới shop:
   - Tự đến bưu cục GHTK để nhận hàng trả, HOẶC
   - Gửi **yêu cầu xác nhận xuất trả lại** qua tài khoản doanh nghiệp trên app/web GHTK → bưu cục điều phối shipper giao hoàn về cho shop.
   - Quá 30 ngày không thao tác gì → hàng chuyển về kho hậu cần, **GHTK không tiếp nhận khiếu nại** sau mốc đó.

**Ý nghĩa quan trọng cho thiết kế EasyPOS:** bước "shop chủ động yêu cầu nhận lại hàng" (đến bưu cục hoặc yêu cầu giao hoàn) diễn ra **trên chính hệ thống/app GHTK**, không phải API nghiệp vụ mà EasyPOS gọi được — EasyPOS chỉ đóng vai trò theo dõi/hiển thị trạng thái (giống mọi FR khác), **không cần** (và hiện cũng không có bằng chứng là có thể) tự xây nút "Yêu cầu nhận hàng hoàn" gọi thẳng API GHTK. Nút "Xác nhận hàng hoàn" trong màn "Đơn hoàn vận chuyển" (tái sử dụng từ SPX) vẫn giữ nguyên ý nghĩa: xác nhận **đã thực nhận hàng tại quầy** (sau khi shop đã lấy về bằng 1 trong 2 cách trên), không phải hành động gọi API GHTK.

**Lưu ý — chưa khớp chắc chắn 100% với mã `status`/`status_id`:** 2 tên trạng thái trong FAQ ("Lưu kho chờ shop check", "Lưu kho chờ xác nhận trả") là nhãn hiển thị trên web/app GHTK, không trùng khớp chữ với tên `status_text` trong bảng mã API (trang Webhook) — suy luận hợp lý: "Lưu kho chờ shop check" nằm trong giai đoạn trước khi vào nhóm Hoàn trả (có thể vẫn là status `9` Không giao được hàng), còn "Lưu kho chờ xác nhận trả" nhiều khả năng ứng với status `20` (Đang trả hàng). Đây là suy luận, chưa phải xác nhận kỹ thuật 1-1 (xem Open Questions).

**Bảng điểm khác biệt:**

| Nội dung | SPX | GHN | GHTK |
|---|---|---|---|
| Mã trạng thái "Đang hoàn" | `6001` | `return`/`return_transporting`/`return_sorting`/`returning` | `20` (Đang trả hàng) |
| Mã trạng thái "Đã hoàn" (điều kiện hiện nút "Xác nhận hàng hoàn") | `6003` | `returned` | `21` (Đã trả hàng) |
| Mã trạng thái "Hoàn thất bại" | `6002` | `return_fail` | **Không tìm thấy mã tương đương** trong tài liệu GHTK đã đọc — chưa rõ GHTK có khái niệm "hoàn thất bại" riêng hay không (xem Open Questions). |
| Mã công nợ/phí hoàn riêng | Không có mã riêng — `fee_info.return_shipping_fee`, "Đã thanh toán" khi có `actual_return_shipping_fee` (chỉ ở `6003`) | Không lên hóa đơn khách, chỉ hiển thị + dùng đối soát (FR-07) | GHTK có thêm **mã trạng thái riêng `11`** (Đã đối soát công nợ trả hàng) — khác hẳn SPX/GHN. **Giả thuyết có cơ sở (chưa xác nhận trực tiếp):** sau khi xác nhận chính sách lưu kho có phí lũy tiến (1.000/2.000/3.000đ/ngày, tối đa 30 ngày — xem phần "Cơ chế kích hoạt hoàn hàng" phía trên), status `11` nhiều khả năng là bước GHTK **chốt sổ/khấu trừ khoản phí lưu kho + phí hoàn** phát sinh cho đơn đó vào công nợ của shop, tách biệt với việc shop nhận lại hàng vật lý (status `21`). Chưa rõ khoản này tính chung vào FR-07 (Đối soát COD) hay hiển thị riêng (xem Open Questions). |
| Hoàn một phần | `allow_partial_delivery` + so sánh `item_list` | `PartialReturnCode`/`IsPartialReturn` qua webhook `update_partial_return` | **GHTK CÓ cơ chế tương đương**, nhưng khai báo khác hẳn: qua `order.tags[]` mã `17` (Partial delivery-select) / `18` (Partial delivery-exchange) lúc **tạo đơn** (không phải field riêng phát sinh lúc hoàn như SPX/GHN). **Quyết định (v1, đã chốt — giữ nguyên quyết định cũ ở FR-02):** không đưa tag `17`/`18` vào UI v1 — đây là EasyPOS chủ động không mở, **không phải GHTK thiếu tính năng**. |
| Địa chỉ nhận hàng hoàn | Luôn về đúng người gửi ban đầu, không có lựa chọn khác | Luôn về đúng người gửi ban đầu, không có lựa chọn khác | **GHTK CÓ field riêng** `use_return_address` cho phép khai báo địa chỉ nhận hàng hoàn **khác** với địa chỉ lấy hàng gốc — khác biệt thật sự so với SPX/GHN (xem Quyết định bên dưới). |
| Ngưỡng tự động chuyển hoàn | 3 lần giao lại không được, hoặc lý do "khách từ chối nhận" → SPX tự động hoàn sau 72h (Pre RTS) | Không có ngưỡng tự động công bố — GHN tự quyết theo trạng thái thật | **24 giờ** kể từ lúc giao thất bại để shop phản hồi, sau đó xử lý theo 1 trong 3 chính sách shop tự cấu hình trên hệ thống GHTK (tự lưu kho tối đa 30 ngày có phí lũy tiến / hoàn ngay không lưu kho / GHTK giữ luôn không trả) — xác nhận qua FAQ GHTK, xem chi tiết phía trên. |

**Quyết định (v1, đã chốt) — về `use_return_address`:** mặc định `use_return_address = 0` — hàng hoàn luôn về đúng địa chỉ lấy hàng gốc đang dùng chung (giống SPX/GHN). V1 **không** mở field "Địa chỉ nhận hàng hoàn riêng" cho shop tự nhập ở màn tạo đơn (giữ đơn giản, nhất quán với màn "Đơn hoàn vận chuyển" dùng chung cho mọi ĐVVC — không có lý do để GHTK là ngoại lệ duy nhất có địa chỉ hoàn khác).

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-ghtk-023 | FR-08 áp dụng toàn bộ giao diện, logic kho và logic hóa đơn của SPX mục 3.12 (màn "Đơn hoàn vận chuyển", modal "Xác nhận nhận hàng", Luồng A/B, BR-00→BR-14) — chỉ khác các điểm ở bảng trên, theo đúng cách GHN đã làm (BR-ghn-express-019). |
| BR-ghtk-024 | Nút "Xác nhận hàng hoàn" chỉ hiện khi `status = 21` (Đã trả hàng) và hồ sơ chưa xác nhận, điều kiện hóa đơn điện tử cho phép (kế thừa BR-08/BR-09 của SPX). |
| BR-ghtk-025 | **(Quyết định v1, đã chốt)** GHTK có cơ chế hoàn một phần qua `order.tags[]` (`17`/`18`, khai lúc tạo đơn — khác SPX/GHN phát sinh field lúc hoàn), nhưng EasyPOS **chủ động không đưa vào v1** (đã quyết định ở FR-02, không phải việc của FR-08) — nên v1 chỉ xử lý hoàn toàn bộ trong thực tế. |
| BR-ghtk-026 | `use_return_address = 0` (mặc định, đã chốt) — hàng hoàn luôn về đúng địa chỉ lấy hàng gốc dùng chung; v1 không mở field địa chỉ nhận hàng hoàn riêng cho shop tự nhập dù GHTK có hỗ trợ kỹ thuật. |
| BR-ghtk-027 | Giao thất bại → shop có **24 giờ** phản hồi trước khi GHTK xử lý theo chính sách trả hàng đã cấu hình sẵn (3 lựa chọn: tự lưu kho tối đa 30 ngày/phí lũy tiến, hoàn ngay không lưu kho, hoặc GHTK không trả) — xác nhận qua FAQ GHTK (2026-10-28), không phải ngưỡng "N lần/ngày giao thất bại" như J&T. |
| BR-ghtk-028 | Khi hàng đã chuyển hoàn (status `20`), shop phải **chủ động** đến bưu cục nhận hoặc gửi yêu cầu xuất trả lại qua app/web GHTK (không qua API EasyPOS) trong tối đa 30 ngày — **đã rà cả `api.ghtk.vn` lẫn `pro-docs.ghtk.vn` (toàn bộ endpoint + mã lỗi tạo đơn 301xx-306xx), xác nhận không có API nào cho việc này.** EasyPOS chỉ theo dõi/hiển thị trạng thái, không có (và không cần) nút gọi API "yêu cầu nhận hàng hoàn" riêng. Nút "Xác nhận hàng hoàn" (tái dùng từ SPX) vẫn giữ nguyên nghĩa: xác nhận đã thực nhận hàng tại quầy shop. |

---

## Open Questions

- [ ] **Có API tra trạng thái xử lý ticket (FR-06) không?** Tài liệu "Submit Ticket" chỉ xác nhận đã "gửi" yêu cầu thành công, không có API riêng để biết GHTK đã áp dụng thay đổi hay chưa — v1 tạm tự suy ra bằng cách so sánh dữ liệu đơn qua đồng bộ định kỳ (BR-ghtk-021).
- [ ] **Điều kiện trạng thái đơn cho phép gửi ticket hiệu chỉnh (FR-06)** — tài liệu không nêu rõ vận đơn ở trạng thái nào thì được/không được sửa; v1 tạm chỉ cho phép khi đang ở status `1`/`2`/`3`/`12`, loại trừ status `4` Đang giao hàng (BR-ghtk-022).
- [x] ~~Ngưỡng/điều kiện tự động chuyển hoàn hàng (FR-08)~~ **Đã xác nhận qua FAQ GHTK (2026-10-28):** 24 giờ phản hồi sau giao thất bại, sau đó theo 1 trong 3 chính sách shop tự cấu hình (BR-ghtk-027).
- [x] ~~Có API chủ động yêu cầu hoàn sớm không (FR-08)~~ **Đã xác nhận: KHÔNG có API** — đã rà cả `api.ghtk.vn` lẫn `pro-docs.ghtk.vn`; yêu cầu hoàn sớm/nhận lại hàng chỉ thực hiện qua CSKH hoặc web/app GHTK, không qua API nào (BR-ghtk-028).
- [x] ~~Có API/field xác nhận đã nhận lại hàng hoàn trên hệ thống không (FR-08)~~ **Đã xác nhận: không có, và không cần** — bước "nhận lại hàng" diễn ra trên hệ thống GHTK (bưu cục/app), nút "Xác nhận hàng hoàn" của EasyPOS chỉ xác nhận đã thực nhận tại quầy shop, không gọi API GHTK (BR-ghtk-028).
- [ ] **(FR-08) GHTK có mã trạng thái "hoàn thất bại" (tương đương `6002` của SPX/`return_fail` của GHN) không** — tài liệu đã đọc chỉ thấy `20`/`21`, không thấy mã báo hoàn không thành công. (Chính sách 3 "Không nhận hàng trả" trong FAQ là tình huống gần nhất nhưng không rõ có phát sinh mã trạng thái riêng hay không.)
- [ ] **(FR-08) Xác nhận lại ý nghĩa `status = 11`** — đã có giả thuyết có cơ sở (chốt sổ phí lưu kho/phí hoàn vào công nợ shop, xem bảng so sánh phía trên), nhưng chưa phải xác nhận trực tiếp từ GHTK; cũng chưa rõ khoản này tính vào FR-07 (Đối soát COD) hay hiển thị riêng.

> **Gợi ý tra cứu trước khi hỏi GHTK (2026-10-28):** đã tìm thấy đúng 2 trang FAQ công khai có khả năng trả lời phần lớn các câu trên — `ghtk.vn/hoi-dap/tra-hang-hoan-hang/` (câu "Nhận hàng trả như thế nào?", "Chính sách lưu kho của GHTK là như thế nào?") và `ghtk.vn/hoi-dap/thanh-toan-va-doi-soat/` — nhưng nội dung câu trả lời load bằng JS (accordion), WebFetch không đọc được. Nên tự mở 2 link này bằng trình duyệt trước khi hỏi thẳng GHTK, khả năng cao đã có câu trả lời công khai sẵn.
- [x] ~~(FR-08) GHTK có hỗ trợ hoàn một phần (partial return) không~~ **Đã xác nhận: có, qua tag `17`/`18` lúc tạo đơn** — EasyPOS chủ động không đưa vào v1 (BR-ghtk-025), không phải GHTK thiếu tính năng.

