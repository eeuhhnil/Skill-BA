# SRS — Tích hợp Green Express (GreenSM / Xanh SM)

> Nguồn: GreenSM Developer Portal (`developer.greensm.com/vn/docs/express` — Overview, Business Understanding, Authentication, Webhooks, Get Available Services, Estimates, Book a Delivery, Get Delivery Details, Get Delivery List, Cancel a Delivery, Geocode) và xác nhận trực tiếp với GreenSM (anh Thế Cần). Confluence "Tích hợp đối tác" (id 50697936) chưa có nội dung cho Green Express.

**Lịch sử thay đổi**

| # | Người thay đổi | Ngày | Nội dung |
|---|---|---|---|
| 1 | Hồng | 2026-11-16 | Thêm mới |
| 2 | Hồng | 2026-11-16 | Xác nhận với GreenSM: dùng chung 1 Application cho toàn EasyPOS, không kết nối riêng theo shop |
| 3 | Hồng | 2026-11-16 | Xác nhận với GreenSM: hợp đồng Affiliate — COD/phí ship đi thẳng giữa shop và tài xế, EasyPOS không giữ tiền, chỉ nhận hoa hồng theo kỳ |
| 4 | Hồng | 2026-11-17 | Chốt dùng addon COD id=11 (Thu hộ COD) theo yêu cầu vận hành của team |
| 5 | Hồng | 2026-11-17 | Bỏ "Xem hành trình" (vị trí tài xế thời gian thực) khỏi v1 — để lại cho bản sau |
| 6 | Hồng | 2026-11-17 | Gộp FR-02 (tính phí) và FR-03 (tạo đơn) thành 1 FR, đúng cấu trúc đang dùng cho GHN/Ahamove |
| 7 | Hồng | 2026-12-02 | Rà lại với GreenSM: link `transport_license` (FR-03) thực chất là link theo dõi hành trình vận đơn, không phải chỉ link in. Dùng trực tiếp link này để xem hành trình, như đang làm với `shared_link` của Ahamove — không cần tự dựng bản đồ riêng. Bỏ ghi chú "Xem hành trình chưa đáp ứng ở v1" (dòng #5) |
| 8 | Hồng | 2026-12-02 | Tách "Xem hành trình" thành FR riêng (FR-04), đúng cấu trúc Ahamove FR-03 "Theo dõi hành trình vận đơn (thay cho 'In vận đơn')": 3 điểm vào, chỉ hiện khi đơn đang "Giao đi". FR-04 (Hủy đơn) → FR-05, FR-05 (Theo dõi trạng thái) → FR-06, FR-06 (COD) → FR-07 |
| 9 | Hồng | 2026-12-02 | Chốt ẩn nút "Xem hành trình" theo BR-green-015 (đơn "Kết thúc"/"Hủy") — không chờ GreenSM xác nhận hạn dùng link |

## 1. Mục đích

Cho phép nhân viên bán hàng tạo đơn giao hàng tức thời (xe máy/xe tải) qua Green Express ngay tại màn Bán hàng — so sánh phí với Goship/SPX/GHN/Ahamove/VNPost đang có, theo dõi trạng thái tập trung trong EasyPOS thay vì tra cứu chéo trên app Green Express.

## 2. Câu chuyện nghiệp vụ

### 2.1 Phần mềm đã/chưa đáp ứng

- **Đã đáp ứng:** Tạo đơn, so sánh phí, theo dõi trạng thái cho Goship, SPX Express, GHN, Ahamove và VNPost ngay trong màn Bán hàng/Đơn hàng.
- **Chưa đáp ứng:** Không có cách tra phí, tạo đơn, hay theo dõi trạng thái Green Express trong EasyPOS.
- **Cấu trúc nghiệp vụ liên quan:** Green Express xác thực bằng OAuth 2.0 Client Credentials cấp cho **1 Application dùng chung toàn EasyPOS** — không phải từng shop tự kết nối như GHN/VNPost/Ahamove/SPX. Đã xác nhận trực tiếp với GreenSM đây là thiết kế cố định (đơn giản hóa cho merchant, không có lộ trình per-shop thay thế). Vì vậy không có màn "Kết nối tài khoản" cho shop — Green Express hiển thị sẵn như một lựa chọn vận chuyển, giống Goship.

### 2.2 Khó khăn đang gặp phải

Shop muốn gửi hàng giao tức thời nội thành phải thao tác hoàn toàn bên ngoài EasyPOS, tự nhập lại địa chỉ/kiện hàng đã có trong đơn bán, và không theo dõi được trạng thái giao hàng tập trung. *Coi như chưa có khách hàng EasyPOS nào dùng Green Express trước đó — chưa có số liệu đo lường cụ thể.*

### 2.3 Mong muốn

- Nhân viên bán hàng muốn tạo đơn giao Green Express ngay tại màn bán hàng, so sánh phí với các ĐVVC khác.
- Nhân viên bán hàng và chủ shop muốn theo dõi trạng thái Green Express tập trung trong EasyPOS.

## 3. Luồng nghiệp vụ chính

> **Phạm vi áp dụng:** mọi loại hình kinh doanh, trừ Xăng dầu và Taxi — giống quy tắc đang áp dụng cho các ĐVVC khác.

Figma: chưa có.

### FR-01 — Thiết lập tích hợp Green Express

**Màn hình:** Không có màn hình cho shop. Đội kỹ thuật EasyPOS đăng ký 1 Application trên GreenSM Developer Portal và cấu hình 1 lần cho toàn hệ thống; sau đó Green Express hiển thị sẵn ở tab "ĐVVC" như Goship, không có nút "Kết nối".

| # | Tên trường | Định dạng | Bắt buộc? | Ghi chú |
|---|---|---|---|---|
| 1 | `client_id` / `client_secret` | Freetext, lưu mã hóa | Có | Cấp khi đăng ký Application, scope `express.trips` |
| 2 | Webhook URL | URL | Có | 1 URL dùng chung mọi shop, phân biệt đơn qua `order_id` trong payload |
| 3 | Signing Key | Freetext, lưu mã hóa | Có | Dùng tạo/so khớp chữ ký `X-VSF-Signature` (HMAC-SHA256) |
| 4 | IP Whitelist | Danh sách IP | Có | Thiếu khai báo → toàn bộ API bị từ chối |

**Luồng xử lý:**

| Hạng mục | Nội dung |
|---|---|
| Mục tiêu | Thiết lập 1 lần ở cấp hệ thống để toàn bộ shop dùng được Green Express |
| Tác nhân | Đội vận hành/kỹ thuật EasyPOS |
| Điều kiện tiên quyết | Đã đăng ký Application trên GreenSM Developer Portal |

| Bước | Người dùng làm gì | Hệ thống phản hồi gì |
|---|---|---|
| 1 | Đăng ký Application, kích hoạt scope `express.trips` | Nhận `client_id`/`client_secret` |
| 2 | Lưu vào cấu hình hệ thống | Gọi `POST /v1/public/token` (`grant_type=client_credentials`) lấy `access_token`, lưu kèm hạn dùng (BR-green-001) |
| 3 | Cấu hình Webhook URL + Signing Key, khai báo IP Whitelist | Green Express bắt đầu gửi sự kiện tới URL đã cấu hình cho mọi đơn (FR-06) |

**Lỗi/ngoại lệ:**

| Tình huống | Hành động hệ thống |
|---|---|
| Token hết hạn hoặc bị vô hiệu do vượt giới hạn sinh token/giờ | Tự động lấy token mới, thử lại 1 lần — không hiển thị cho shop |
| Chưa khai báo/khai sai IP Whitelist | Toàn bộ API bị từ chối — cảnh báo cho đội vận hành |

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-green-001 | Access token hiệu lực 30 ngày (`expires_in = 2592000`), không refresh. Giới hạn 100 lần sinh token/giờ cho `client_credentials` — vượt quá tự vô hiệu hóa token cũ nhất. Hệ thống cache và tái sử dụng token, không sinh mới mỗi request. |
| BR-green-002 | IP Whitelisting là điều kiện bắt buộc ở cấp hạ tầng, do đội vận hành EasyPOS duy trì. |
| BR-green-003 | Không có khái niệm "Đã kết nối"/"Chưa kết nối" theo shop — Green Express hiển thị sẵn cho mọi shop. |

### FR-02 — Tạo đơn vận chuyển Green Express từ đơn bán hàng

**Màn hình:** Màn Bán hàng, tab "Chi tiết đơn hàng" + tab "ĐVVC" (bổ sung Green Express vào danh sách đơn vị hiện có) — không phải màn/popup riêng.

Green Express định tuyến bằng tọa độ (`latitude`/`longitude`), không dùng mã hành chính. Địa chỉ chưa có tọa độ sẵn → gọi Geocode (`GET /place/geocode?text=...`) lấy tọa độ gần đúng nhất; không tìm được (`404`) → ẩn/khóa lựa chọn Green Express cho đơn đó.

| # | Tên trường | Định dạng | Bắt buộc? | Validate | Ghi chú |
|---|---|---|---|---|---|
| 1 | Dịch vụ Green Express | Dropdown | Có (nếu >1 lựa chọn) | Lấy từ `list-available-services` | Ẩn nếu chỉ có 1 dịch vụ khả dụng |
| 2 | Cân nặng kiện hàng | Số (kg) | Có | Theo `express_package_max_weight` của dịch vụ đã chọn | |
| 3 | Kích cỡ kiện hàng | Dropdown | Có | Theo `express_package_sizes` của dịch vụ (BR-green-005) | Xe máy: SMALL/MEDIUM/LARGE; Xe tải: VAN_SMALL/VAN_MEDIUM/VAN_LARGE |
| 4 | Loại hàng hóa | Multi-select | Có | Theo `express_package_types` của dịch vụ | |
| 5 | Thu hộ (COD) | Radio "Thu hộ (COD)"/"Không COD" + số tiền | Không (mặc định "Không COD") | Chỉ hiện khi dịch vụ hỗ trợ addon `11` | Addon id 11 "COD collection" — tài xế thu từ người nhận, không ứng tiền trước |
| 6 | Door-to-door | Switch | Không | Chỉ hiện khi dịch vụ hỗ trợ addon `5` và đơn 1 điểm giao | |
| 7 | Người trả phí vận chuyển | Radio "Người gửi (shop)"/"Người nhận" | Không | Chỉ áp dụng khi `payment_method = cash` | |
| 8 | Ghi chú cho tài xế (lấy hàng) | Freetext, tối đa 512 ký tự | Không | | Gắn vào điểm PICK UP |
| 9 | Ghi chú cho tài xế (giao hàng) | Freetext, tối đa 512 ký tự | Không | | Gắn vào điểm DROP OFF |
| 10 | Giá trị khai báo hàng hóa | Số (VNĐ) | Không | Số nguyên ≥ 0 | Không ảnh hưởng phí, chỉ gửi khi tạo đơn |

**Luồng xử lý:**

| Bước | Người dùng làm gì | Hệ thống phản hồi gì |
|---|---|---|
| 1 | Nhập địa chỉ người nhận, mở tab "ĐVVC" | Chưa có tọa độ → gọi Geocode; không tìm được → ẩn Green Express, báo "Green Express chưa xác định được vị trí giao hàng này" |
| 2 | — | Gọi "Tra cứu dịch vụ khả dụng" (`order_time` — BR-green-004). Có dịch vụ → hiện Green Express trong danh sách; không có → ẩn, không báo lỗi riêng |
| 3 | Chọn "Green Express" | Hiện khối field riêng (bảng trên) |
| 4 | — | Gọi "Tính phí" — trả mã báo giá (`fee_id`) + phí + hạn dùng. Không tính được phí → "Không khả dụng" kèm lý do |
| 5 | Thay đổi COD/Door-to-door/loại hàng | Gọi lại "Tính phí", cập nhật phí và mã báo giá mới |
| 6 | Kiểm tra lại thông tin, bấm "Thanh toán" | Gửi yêu cầu tạo đơn tới Green Express — nội dung gửi đi xem bảng dưới; kết quả xem bảng Lỗi/ngoại lệ |

**Nội dung gửi sang Green Express khi tạo đơn (bước 6):** dịch vụ đã chọn, mã báo giá, thời điểm giao (giống hệt bước 4), phương thức thanh toán, bộ addon, giá trị khai báo hàng hóa (nếu có), mã đơn nội bộ (tối đa 32 ký tự), danh sách điểm lấy/giao kèm đầy đủ thông tin đã nhập ở bước 1–5.

**Lỗi/ngoại lệ (bước 4 và kết quả bước 6):**

| Tình huống | Thông báo hiển thị | Hành động hệ thống |
|---|---|---|
| Tạo thành công | "Tạo đơn Green Express thành công. Mã đơn: {mã đơn}." | Lưu mã đơn + mã từng điểm (cần cho FR-05/FR-06); đơn chuyển "Đang tìm tài xế" |
| Thiếu dữ liệu/dữ liệu không hợp lệ | "Thông tin chưa hợp lệ: {thông điệp lỗi}." | Giữ dữ liệu trên form để sửa |
| Mã báo giá hết hạn hoặc không khớp bước 4 | "Báo giá đã hết hiệu lực hoặc thay đổi, vui lòng thử lại." | Quay lại bước 2 tính phí lại |
| Lỗi xác thực | "Không thể kết nối Green Express lúc này. Vui lòng thử lại sau." | Tự làm mới token (BR-green-001), thử lại |
| Mất kết nối/timeout | "Đang xác minh kết quả với Green Express, vui lòng đợi trong giây lát." | Xử lý theo BR-green-008 trước khi quyết định tạo lại |

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-green-004 | `order_time` phải giống hệt nhau giữa bước Tính phí và Tạo đơn — lệch thì mã báo giá bị từ chối. Bỏ trống/0 = ngay bây giờ. |
| BR-green-005 | `package_size` là enum cố định theo phương tiện dịch vụ. Hàng cồng kềnh (31–50kg, chỉ xe máy) gửi `LARGE` kèm addon Bulky item (id 9). |
| BR-green-006 | Bộ addon ID ở bước Tạo đơn phải khớp bước Tính phí; số tiền COD phải bằng nhau tuyệt đối giữa 2 bước. |
| BR-green-007 | Mã báo giá có hạn dùng (`expires_at`) — hết hạn phải tính phí lại. |
| BR-green-008 | Sau lỗi/timeout ở bước Tạo đơn, hệ thống kiểm tra qua API (tra theo mã đơn nội bộ) xem đơn đã được tạo chưa trước khi gọi lại — tránh tạo trùng. |

### FR-03 — Xem chi tiết & danh sách vận đơn

**Màn hình:** Popup "Chi tiết vận đơn" dùng chung khung với các ĐVVC khác, bổ sung khối "Tài xế" và "Phương tiện". Chân popup có nút "Hủy vận đơn" (FR-05) và nút "Xem hành trình" (FR-04).

| Nhóm | Thông tin hiển thị | Ghi chú |
|---|---|---|
| Chung | Mã đơn, trạng thái, dịch vụ, phương tiện, mã đơn nội bộ | Trạng thái gom theo BR-green-009 |
| Thời gian | Thời điểm tạo, giao dự kiến, gán tài xế, hết hạn | |
| Tài xế | Tên, SĐT, đánh giá, trạng thái thiết bị | Chỉ có khi đơn đã "Đã gán tài xế" trở lên — field riêng Green Express |
| Phương tiện | Model, biển số, màu xe | |
| Điểm lấy/giao | Loại điểm, trạng thái, liên hệ, địa chỉ, thời điểm đến/hoàn tất, ảnh bằng chứng, COD thu tại điểm | Trạng thái điểm gom theo FR-06 |

**Luồng xử lý:**

| Bước | Người dùng làm gì | Hệ thống phản hồi gì |
|---|---|---|
| 1 | Mở "Chi tiết vận đơn" | Gọi lại API chi tiết đơn (kèm tài xế + lộ trình) để làm mới dữ liệu |
| 2 | — | Đơn đã gán tài xế → hiện khối "Tài xế" |

Màn danh sách vận đơn dùng dữ liệu đơn hàng lưu nội bộ của EasyPOS làm nguồn chính (tự ghi nhận khi tạo đơn, cập nhật qua webhook); API danh sách của Green Express chỉ dùng đối chiếu phụ.

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-green-009 | Trạng thái đơn gom theo 4 nhóm dùng chung các ĐVVC khác: Chờ thanh toán/Đã lên lịch/Đang tìm tài xế/Đã gán tài xế/Đang giao → **Giao đi**; Hoàn tất → **Kết thúc**; Đã hủy → **Hủy**. Green Express không có nhóm "Ngoại lệ" ở cấp đơn — thất bại phản ánh ở cấp điểm (FR-06). |

### FR-04 — Theo dõi hành trình vận đơn (thay cho "In vận đơn")

**Nguồn:** `express_detail.transport_license` trong API chi tiết đơn (`GET /orders/{order_id}?extra_components=path`) — Green Express không có API lấy link hành trình riêng như Ahamove (`/shared-link`), link trả luôn trong chi tiết đơn.

> **Giống Ahamove:** 3 điểm vào, chỉ hiện khi đơn đang "Giao đi", cơ chế mở tab trống trước khi gọi API (tránh bị trình duyệt chặn cửa sổ mới).
>
> **Khác GHN:** Green Express không có API in nhãn/label/waybill riêng — link webview thay thế hoàn toàn nghiệp vụ "in vận đơn dán lên kiện hàng".
>
> **Khác Ahamove:** chỉ có 1 nguồn link duy nhất (`transport_license`, lấy trong chi tiết đơn) dùng chung cho cả xem vận đơn và xem hành trình, nên EasyPOS gộp vào đúng 1 nút "Xem hành trình" — Ahamove phải tách 2 nút vì có 2 nguồn dữ liệu khác nhau (`shared_link` cho bản đồ sống vs `GET /orders` cho chi tiết vận đơn).

**Màn hình:** Nút "Xem hành trình" xuất hiện ở **3 điểm vào** (thao tác 1 chạm, không có bảng field nhập liệu):

| # | Điểm vào | Điều kiện hiện |
|---|---|---|
| 1 | Icon ở cột Thao tác, màn Quản lý vận đơn (tab Green Express) | Vận đơn đang ở nhóm "Giao đi" (BR-green-009) |
| 2 | Nút ở footer popup Chi tiết vận đơn (FR-03) | Như trên |
| 3 | Nút ở footer popup Chi tiết hóa đơn | Như trên, và chỉ hiện khi chính lần Thanh toán đó vừa tạo đơn Green Express thành công |

**Luồng xử lý:**

| Hạng mục | Nội dung |
|---|---|
| Mục tiêu | Cho phép xem thông tin/hành trình vận đơn Green Express ngay trong EasyPOS, không cần mở app Green Express |
| Tác nhân | Nhân viên bán hàng, thu ngân, chủ shop |
| Điều kiện tiên quyết | Vận đơn Green Express đã tạo thành công (FR-02); đang ở nhóm "Giao đi" (BR-green-015) |

| Bước | Điều kiện để thực hiện | Người dùng làm gì | Hệ thống phản hồi gì |
|---|---|---|---|
| 1 | Không có | Bấm "Xem hành trình" tại 1 trong 3 điểm vào | Mở ngay 1 tab trống (trong cùng thao tác bấm, tránh bị trình duyệt chặn cửa sổ mới) — chưa gọi Green Express |
| 2 | Tab trống đã mở | (Hệ thống tự động) | Gọi `GET /orders/{order_id}?extra_components=path`, nhận `express_detail.transport_license` |
| 3 | Đã nhận link | (Hệ thống tự động) | Chuyển tab trống sang link (trang hành trình/trạng thái vận đơn do Green Express host); nếu mở từ popup Chi tiết vận đơn/Chi tiết hóa đơn thì đóng popup đó, giữ nguyên màn nguồn |

**Lỗi/ngoại lệ:**

| Tình huống | Thông báo hiển thị | Hành động hệ thống |
|---|---|---|
| Green Express báo không tìm thấy đơn hoặc không có quyền xem | "Không lấy được link theo dõi hành trình." | Đóng tab trống đã mở ở bước 1, không mở link |
| Chi tiết đơn không có link (trường trống) | Như trên | Đóng tab trống, không mở link |
| Lỗi hệ thống hoặc quá thời gian chờ | "Vui lòng thử lại." | Đóng tab trống, cho thử lại |
| Trình duyệt vẫn chặn tab mới | "Trình duyệt đã chặn cửa sổ xem hành trình. Vui lòng cho phép mở cửa sổ mới rồi thử lại." | Bỏ link vừa nhận; lần bấm sau lấy lại link mới |

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-green-015 | Nút "Xem hành trình" chỉ hiện khi vận đơn đang ở nhóm "Giao đi" theo BR-green-009 — ẩn khi đơn chuyển "Kết thúc" hoặc "Hủy". |
| BR-green-016 | Link lấy từ `express_detail.transport_license`, gọi lại API chi tiết đơn mỗi lần bấm (không cache link cũ) — không phải nguồn tạo/lưu file in, không có chức năng chọn khổ in. |

> **Chốt (2026-12-02):** Ẩn nút theo đúng BR-green-015 khi đơn "Kết thúc"/"Hủy", không chờ GreenSM xác nhận hạn dùng link — giữ nhất quán với cách Ahamove đang ẩn "Xem hành trình" ngoài nhóm "Giao đi". Nếu sau này phát sinh nhu cầu tra cứu lại vận đơn đã kết thúc, sẽ xem xét lại điều kiện này.

### FR-05 — Hủy đơn

**Màn hình:** Popup xác nhận "Hủy đơn hàng" dùng chung khung với các ĐVVC khác.

**Luồng xử lý:**

| Hạng mục | Nội dung |
|---|---|
| Điều kiện tiên quyết | Điểm lấy hàng chưa ở trạng thái "Hoàn tất" (BR-green-010) |

| Bước | Người dùng làm gì | Hệ thống phản hồi gì |
|---|---|---|
| 1 | Bấm "Hủy đơn" | Hiện popup xác nhận, yêu cầu nhập lý do |
| 2 | Nhập lý do, bấm "Xác nhận hủy" | Gọi "Hủy đơn" với lý do đã nhập (mã lý do cố định — BR-green-011) |
| 3 | — | Đơn chuyển "Đã hủy"; chờ webhook xác nhận trạng thái cuối cùng (FR-06) |

**Lỗi/ngoại lệ:**

| Tình huống | Thông báo hiển thị | Hành động hệ thống |
|---|---|---|
| Trạng thái đã lưu không còn cho phép hủy (kiểm tra lại trước khi gọi API, phòng trường hợp webhook đến chậm hơn thao tác người dùng) | "Đơn có thể đã đổi trạng thái (tài xế đã lấy hàng). Vui lòng tải lại để kiểm tra." | Không gọi Green Express; tự làm mới trạng thái, ẩn nút "Hủy đơn" nếu không còn đủ điều kiện |
| Mất kết nối/timeout/lỗi hệ thống khi gọi Green Express, hoặc phản hồi khác "thành công" | "Không thể hủy đơn lúc này do lỗi kết nối. Vui lòng thử lại sau." | Không hủy; giữ nguyên đơn hàng/vận đơn, cho thử lại |

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-green-010 | Chỉ cho hủy khi điểm lấy hàng chưa "Hoàn tất" — EasyPOS tự chặn ở giao diện (ẩn nút "Hủy đơn"). |
| BR-green-011 | Mã lý do hủy gửi cố định; nội dung lý do là freetext tự do. |

### FR-06 — Theo dõi trạng thái & hoàn hàng tự động

**Màn hình:** Tab "Lịch sử giao hàng" trong popup "Chi tiết vận đơn" (FR-03).

Webhook gồm 3 loại sự kiện: thay đổi trạng thái đơn, thay đổi trạng thái điểm, và vị trí GPS tài xế (`driver.location.updated` — không dùng, vì đã có link theo dõi hành trình ở FR-04). Retry theo cơ chế exponential back-off (30 giây, tối đa 7 lần/~1 giờ). EasyPOS chỉ đăng ký nhận 2 sự kiện đầu.

**Luồng xử lý:**

| Bước | Điều kiện | Hệ thống phản hồi gì |
|---|---|---|
| 1 (ngầm) | — | Green Express gửi sự kiện thay đổi trạng thái đơn/điểm; hệ thống đối chiếu theo mã đơn, tự cập nhật (khử trùng lặp theo mã sự kiện — BR-green-012) |
| 2 (ngầm) | Một điểm giao hàng "Thất bại" | Green Express tự tạo thêm 1 điểm "Hoàn trả", tài xế tự quay lại trả hàng (BR-green-013) — EasyPOS chỉ theo dõi, không chủ động "Chuyển hoàn" |

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-green-012 | Khử trùng lặp theo mã sự kiện. Cần biết trạng thái mới nhất chắc chắn thì gọi lại API chi tiết đơn, không tin tuyệt đối payload webhook. Chỉ "Hoàn tất" và "Đã hủy" là trạng thái cuối. |
| BR-green-013 | Khi điểm giao hàng "Thất bại", Green Express tự tạo điểm "Hoàn trả" — không có API/hành động nào EasyPOS phải gọi để yêu cầu hoàn. Trạng thái tổng của đơn vẫn là "Hoàn tất" kèm trạng thái phụ (đang hoàn/đã hoàn/hoàn thất bại) — EasyPOS ánh xạ thành nhóm hiển thị riêng "Đang hoàn hàng", không hiển thị nhầm "Giao thành công". |

### FR-07 — Thu hộ (COD) & hoa hồng phí ship

**Màn hình:** Không có màn "Đối soát" riêng — chỉ hiển thị thông tin COD mang tính theo dõi trong "Chi tiết vận đơn" (FR-03).

COD và phí ship phát sinh trực tiếp giữa shop và tài xế Xanh SM (tiền mặt/ví/chuyển khoản tại điểm lấy/giao) — EasyPOS không ứng/giữ/ghi nợ khoản nào, kể cả khi đơn hoàn/hủy sau khi đã phát sinh phí. Quan hệ tài chính duy nhất giữa EasyPOS và GreenSM: cuối kỳ, GreenSM đối soát tổng doanh thu phí ship phát sinh qua EasyPOS rồi trả hoa hồng theo hợp đồng Affiliate (xác nhận trực tiếp với GreenSM, 2026-11-16).

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-green-014 | COD và phí ship đi thẳng shop–tài xế; EasyPOS không giữ/ứng/ghi nợ. EasyPOS nhận hoa hồng từ GreenSM theo tổng doanh thu phí ship đối soát theo kỳ (hợp đồng Affiliate) — không cần đối soát COD theo shop như GHN/VNPost. |

### Ảnh hưởng

| Phạm vi | Tên nghiệp vụ/tab bị ảnh hưởng | Mức độ | Mô tả ảnh hưởng cụ thể |
|---|---|---|---|
| Nội bộ | Cài đặt > Cấu hình vận chuyển | Thấp | Không có thao tác "Kết nối" cấp shop — chỉ 1 cấu hình hệ thống (FR-01) |
| Nội bộ | Đơn hàng (tạo đơn, danh sách, chi tiết) | Cao | Bổ sung Green Express vào ĐVVC; bổ sung khối "Tài xế", popup "Chi tiết vận đơn" và nút "Xem hành trình" (FR-04) ở 3 điểm vào |
| Nội bộ | Bán hàng > Thanh toán | Trung bình | "Thanh toán" khi đã chọn Green Express kiêm luôn gửi yêu cầu tạo đơn; popup Chi tiết hóa đơn bổ sung nút "Xem hành trình" (FR-04) |
| Nội bộ | Quản lý địa chỉ / dữ liệu bản đồ | Trung bình | Cần tọa độ GPS cho địa chỉ lấy/giao hàng — khác các ĐVVC khác chỉ cần mã hành chính |
| Nội bộ | Báo cáo / Đối soát vận chuyển | Thấp | Không cần đối soát COD theo shop; chỉ cần báo cáo tổng doanh thu phí ship theo kỳ để đối chiếu hoa hồng (FR-07) |
| Nội bộ | Cài đặt > Phân quyền | Thấp | Chưa phát hiện cần quyền mới riêng cho Green Express |

## 4. Yêu cầu phi chức năng

Theo file đảm bảo yêu cầu hiệu năng, bảo mật chung của dự án.
