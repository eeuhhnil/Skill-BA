# Luồng giải pháp nghiệp vụ — Tích hợp Green Express (GreenSM / Xanh SM)

> Nguồn: GreenSM Developer Portal (`developer.greensm.com/vn/docs/express` — Overview, Business Understanding, Authentication, Webhooks, Quick Integration, Get Available Services, Estimates, Book a Delivery, Get Delivery Details, Get Delivery List, Cancel a Delivery, Geocode) và xác nhận trực tiếp với GreenSM (anh Thế Cần, 2026-11-16). Phạm vi: nghiệp vụ Express (giao hàng theo chuyến, xe máy/xe tải) — scope duy nhất Developer Portal công bố tại thời điểm viết.

## Kiến trúc tích hợp

Green Express xác thực bằng **OAuth 2.0 Client Credentials** (`client_id`/`client_secret`/`scope`) cấp cho **1 Application duy nhất dùng chung toàn EasyPOS** — khác GHN (OTP theo SĐT shop)/VNPost (Username+Password+Mã KH CMS theo shop)/Ahamove (mã kích hoạt SMS theo shop), mỗi đối tác đó là 1 tài khoản = 1 shop. Đã xác nhận với GreenSM: đây là thiết kế cố định, không có lộ trình per-shop. Hệ quả: không có màn "Kết nối tài khoản" cho shop — việc đăng ký Application, cấu hình Webhook, khai báo IP Whitelist là việc đội EasyPOS làm 1 lần (FR-01); với shop, Green Express hiển thị sẵn như một lựa chọn ĐVVC, giống Goship.

Về tài chính: đã xác nhận với GreenSM — COD và phí ship đi thẳng giữa shop và tài xế, EasyPOS không giữ/ứng/ghi nợ khoản nào (hợp đồng Affiliate dành cho đối tác POS). EasyPOS chỉ nhận hoa hồng từ GreenSM theo doanh thu phí ship đối soát theo kỳ — không cần cơ chế đối soát COD theo shop như GHN/VNPost. Chi tiết FR-07.

Khác biệt kỹ thuật khác: Green Express định tuyến bằng tọa độ GPS (không dùng mã hành chính); tài xế được gán cụ thể — xem hành trình dùng trực tiếp link `transport_license` (FR-04), giống `shared_link` của Ahamove, không cần tự dựng bản đồ riêng; hoàn hàng khi giao thất bại là tự động (không cần EasyPOS chủ động "Chuyển hoàn"); không có token in riêng (chỉ có link webview); không có API đối soát COD.

## FR-01 — Thiết lập tích hợp Green Express

1. Đăng ký 1 Application trên GreenSM Developer Portal (`developer.greensm.com/dashboard`), kích hoạt scope `express.trips` (Sandbox: `sandbox.express.trips`). Nhận `client_id`/`client_secret`.
2. Lấy access token qua OAuth 2.0 Client Credentials:
   - Production: `POST https://api-partner.vn.gsm-api.net/v1/public/token`
   - Sandbox: `POST https://api-sandbox.vn.gsm-api.net/v1/sandbox/token`
   - Request `application/x-www-form-urlencoded`: `client_id`, `client_secret`, `grant_type=client_credentials`, `scope` (Production bắt buộc `scope=express.trips`).
   - Response: `{"access_token", "token_type": "Bearer", "expires_in": 2592000, "scope": "express.trips"}` — `expires_in` = 2592000 giây = 30 ngày.
3. Token hiệu lực 30 ngày, dùng cho mọi request bằng `Authorization: Bearer {access_token}`. Không refresh được — hết hạn thì sinh token mới. Giới hạn 100 lần sinh token/giờ; sinh token thứ 101 tự vô hiệu hóa token cũ nhất.
4. Cấu hình Webhook: Application Settings → Webhooks, nhập Webhook URL (1 endpoint dùng chung mọi shop, phân biệt qua `order_id` trong payload) + Signing Key (HMAC-SHA256 — FR-06).
5. Khai báo IP Whitelist trong Application Settings — thiếu khai báo làm toàn bộ API bị từ chối.

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-green-001 | Access token hiệu lực 30 ngày (`expires_in = 2592000`), không refresh — hết hạn phải sinh token mới qua endpoint token tương ứng môi trường. Giới hạn 100 lần sinh token/giờ, vượt quá tự vô hiệu hóa token cũ nhất — hệ thống cache và tái sử dụng token, không sinh mới mỗi request. |
| BR-green-002 | IP Whitelisting bắt buộc ở cấp hạ tầng, do đội vận hành EasyPOS duy trì. |
| BR-green-003 | Không có khái niệm "Đã kết nối"/"Chưa kết nối" theo shop — Green Express hiển thị sẵn cho mọi shop. |

## FR-02 — Tạo đơn vận chuyển Green Express từ đơn bán hàng

**Nguồn:** `POST /list-available-services`, `POST /estimate/order`, `GET /place/geocode`, `POST /create-order`.

Mọi điểm (pickup/dropoff) cần `latitude`/`longitude` — không dùng mã hành chính. Ưu tiên tọa độ đã có sẵn (map picker); chưa có thì gọi Geocode (`GET /place/geocode?text=...`); không tìm được tọa độ (`404`) → ẩn/khóa Green Express cho đơn đó.

**Bảng field riêng Green Express (tab ĐVVC):**

| # | Tên trường | Định dạng | Bắt buộc? | Nguồn field API | Ghi chú |
|---|---|---|---|---|---|
| 1 | Dịch vụ Green Express | Dropdown (nếu >1) | Có | `service_ids[].id`, `service_type` | Từ `list-available-services` |
| 2 | Cân nặng kiện hàng | Số (kg) | Có | `points[].package_weight` | Chỉ khai ở điểm PICK UP |
| 3 | Kích cỡ kiện hàng | Dropdown theo phương tiện | Có | `points[].package_size` | Xe máy: SMALL/MEDIUM/LARGE; Xe tải: VAN_SMALL/VAN_MEDIUM/VAN_LARGE — theo `express_package_sizes` (BR-green-005) |
| 4 | Loại hàng hóa | Multi-select | Có | `points[].package_types` | Theo `express_package_types` |
| 5 | Thu hộ (COD) | Radio + số tiền | Không | `addons` id `11` (COD_COLLECTION), `collect_cod` | Chỉ hiện khi dịch vụ hỗ trợ addon COD. Dùng id 11 — tài xế không ứng tiền trước |
| 6 | Door-to-door | Switch | Không | `addons` id `5` | Chỉ áp dụng đơn 1 điểm giao |
| 7 | Người trả phí vận chuyển | Radio | Không | `points[].is_payment_check_point` | Chỉ áp dụng khi `payment_method = cash` |
| 8 | Ghi chú cho tài xế (lấy hàng) | Freetext, tối đa 512 ký tự | Không | `points[].address_note` (PICK UP) | |
| 9 | Ghi chú cho tài xế (giao hàng) | Freetext, tối đa 512 ký tự | Không | `points[].address_note` (DROP OFF) | |
| 10 | Giá trị khai báo hàng hóa | Số (VNĐ) | Không | `goods_value` | Chỉ gửi ở Create Order, không ảnh hưởng phí |

**Luồng xử lý:**

1. Nhập địa chỉ người nhận, mở tab "ĐVVC". Chưa có tọa độ → gọi Geocode; không tìm được → ẩn Green Express, báo "Green Express chưa xác định được vị trí giao hàng này".
2. Có tọa độ pickup + dropoff → gọi `list-available-services` (`order_time` — BR-green-004). Có dịch vụ → hiện Green Express; không có → ẩn khỏi danh sách, không báo lỗi riêng.
3. Chọn "Green Express" → hiện khối field riêng (bảng trên).
4. Đủ field bắt buộc → gọi `estimate/order`, trả `fee_id` + phí + `expires_at`. `fee_unavailable = true` → "Không khả dụng" kèm `err_msg`.
5. Đổi COD/Door-to-door → gọi lại `estimate/order`, lấy phí và `fee_id` mới.
6. Kiểm tra lại thông tin, bấm "Thanh toán" → gọi `create-order` gồm: `service_id`/`service_type`, `fee_id`, `order_time` (giống bước 4), `payment_method`, `addon_ids`, `goods_value` (nếu có), `partner_trip_id` (mã đơn nội bộ, tối đa 32 ký tự), `points[]` (đầy đủ thông tin từ bước 1–5).

**Lỗi/ngoại lệ (bước 4 và kết quả bước 6):**

| Tình huống | Thông báo hiển thị | Hành động hệ thống |
|---|---|---|
| Tạo thành công (`data.id`, `status = FINDING`) | "Tạo đơn Green Express thành công. Mã đơn: {data.id}." | Lưu `data.id`, `data.path[].id`; đơn chuyển "Đang tìm tài xế" |
| Thiếu dữ liệu (vd `{"code": 4079, "message": "Pick up point is required"}`) | "Thông tin chưa hợp lệ: {message}." | Giữ dữ liệu trên form |
| `fee_id` hết hạn hoặc không khớp bước 4 | "Báo giá đã hết hiệu lực hoặc thay đổi, vui lòng thử lại." | Quay lại bước 2 |
| Lỗi xác thực | "Không thể kết nối Green Express lúc này. Vui lòng thử lại sau." | Tự làm mới token (BR-green-001), thử lại |
| Mất kết nối/timeout | "Đang xác minh kết quả với Green Express, vui lòng đợi trong giây lát." | Xử lý theo BR-green-008 trước khi tạo lại |

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-green-004 | `order_time` phải giống hệt nhau giữa Estimate và Create Order, lệch thì `fee_id` bị từ chối. Bỏ trống/0 = ngay bây giờ. |
| BR-green-005 | `package_size` là enum cố định theo phương tiện dịch vụ (đọc từ `express_package_sizes`). Hàng cồng kềnh (31–50kg, chỉ xe máy) gửi `LARGE` kèm addon Bulky item (id 9). |
| BR-green-006 | Bộ `addon_ids` ở Create Order phải khớp addon đã gửi ở Estimate; số tiền COD (`remain_cod`/`collect_cod`) phải bằng nhau tuyệt đối giữa 2 API. |
| BR-green-007 | `fee_id` có hạn dùng (`expires_at`) — tạo đơn sau hạn phải tính phí lại. |
| BR-green-008 | Sau lỗi/timeout ở bước Tạo đơn, kiểm tra qua `GET /list-user-orders`/`GET /orders/{id}` theo `partner_trip_id` trước khi gọi lại `create-order` — tránh tạo trùng dù tài liệu Green Express không xác nhận rõ `partner_trip_id` có tự chống trùng phía server hay không. |

## FR-03 — Xem chi tiết & danh sách vận đơn

**Nguồn:** `GET /orders/{id}`, `GET /list-user-orders`.

| Nhóm | Trường API | Ghi chú |
|---|---|---|
| Chung | `id`, `status`, `service.display_name`, `service_type`, `travel_mode`, `partner_trip_id` | `status` gom theo BR-green-009 |
| Thời gian | `create_time`, `order_time`, `dispatch_time`, `expiring_time` | Epoch giây |
| Tài xế | `driver.name`, `driver.phone_number`, `driver.rating`, `driver.is_device_active` | Chỉ có khi `extra_components=driver` và đơn `ASSIGNED` trở lên |
| Phương tiện | `vehicle.model`, `vehicle.license_plate`, `vehicle.vehicle_color_name` | Chỉ có khi `extra_components=path` |
| Điểm lấy/giao | `path[]`: `type`, `status`, `address`, `arrive_time`, `complete_time`, `proof_of_work.photos`, `express_detail`, `addon.pay_cod_display` | `status` gom theo bảng Trạng thái điểm (FR-06) |

Chân popup có nút "Hủy vận đơn" (FR-05) và nút "Xem hành trình" (FR-04).

**Luồng xử lý:**

1. Mở "Chi tiết vận đơn" → gọi `GET /orders/{id}?extra_components=driver,path` để làm mới dữ liệu.
2. Đơn đã gán tài xế → hiện khối "Tài xế".

Màn danh sách dùng dữ liệu đơn hàng lưu nội bộ EasyPOS làm nguồn chính (tự ghi nhận khi tạo đơn, cập nhật qua webhook); `GET /list-user-orders` chỉ dùng đối chiếu phụ (vd BR-green-008) — tài liệu không mô tả rõ tham số lọc/phân trang của endpoint này.

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-green-009 | Trạng thái đơn gom theo 4 nhóm dùng chung các ĐVVC khác: `WAITING_FOR_PAYMENT`/`SCHEDULING`/`FINDING`/`ASSIGNED`/`IN PROCESS` → **Giao đi**; `COMPLETED` → **Kết thúc**; `CANCELLED` → **Hủy**. Không có nhóm "Ngoại lệ" ở cấp đơn — thất bại phản ánh ở cấp điểm (`path[].status = FAILED`, FR-06). |

## FR-04 — Theo dõi hành trình vận đơn (thay cho "In vận đơn")

**Nguồn:** `path[].express_detail.transport_license` (trong `GET /orders/{id}?extra_components=path`) — Green Express không có API lấy link hành trình riêng như Ahamove (`GET /v3/orders/<order_id>/shared-link`), link trả luôn trong chi tiết đơn.

> Giống Ahamove: 3 điểm vào, chỉ hiện khi đơn đang "Giao đi", cơ chế mở tab trống trước khi gọi API. Khác GHN: không có API in nhãn/label/waybill riêng — link webview thay thế hoàn toàn nghiệp vụ "in vận đơn". Khác Ahamove: chỉ có 1 nguồn link duy nhất (`transport_license`) dùng chung cho cả xem vận đơn và xem hành trình, nên gộp vào đúng 1 nút — Ahamove phải tách 2 nút vì 2 nguồn dữ liệu khác nhau (`shared_link` cho bản đồ sống vs `GET /orders` cho chi tiết vận đơn).

1. Nút "Xem hành trình" xuất hiện ở **3 điểm vào**: icon ở cột Thao tác màn Quản lý vận đơn (tab Green Express), nút ở footer popup Chi tiết vận đơn (FR-03), nút ở footer popup Chi tiết hóa đơn (chỉ hiện khi chính lần Thanh toán đó vừa tạo đơn Green Express thành công) — cả 3 chỉ hiện khi vận đơn đang ở nhóm "Giao đi" (BR-green-009).
2. Bấm "Xem hành trình" → mở ngay 1 tab trống (tránh trình duyệt chặn cửa sổ mới) → gọi `GET /orders/{id}?extra_components=path`, nhận `transport_license` → chuyển tab trống sang link; nếu mở từ popup Chi tiết vận đơn/Chi tiết hóa đơn thì đóng popup đó, giữ nguyên màn nguồn.
3. Lỗi: không tìm thấy đơn/không có quyền xem, hoặc chi tiết đơn không có link → "Không lấy được link theo dõi hành trình."; lỗi hệ thống/timeout → "Vui lòng thử lại."; trình duyệt vẫn chặn tab mới → "Trình duyệt đã chặn cửa sổ xem hành trình. Vui lòng cho phép mở cửa sổ mới rồi thử lại." (bỏ link vừa nhận, lần bấm sau lấy lại link mới).

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-green-016 | Nút "Xem hành trình" chỉ hiện khi vận đơn đang ở nhóm "Giao đi" (BR-green-009) — ẩn khi đơn chuyển "Kết thúc" hoặc "Hủy". |
| BR-green-017 | Link lấy từ `transport_license`, gọi lại API chi tiết đơn mỗi lần bấm (không cache link cũ) — không phải nguồn tạo/lưu file in. |

**Chốt (2026-12-02):** Ẩn nút theo đúng BR-green-016 khi đơn "Kết thúc"/"Hủy", không chờ GreenSM xác nhận hạn dùng link — giữ nhất quán với cách Ahamove đang ẩn "Xem hành trình" ngoài nhóm "Giao đi".

## FR-05 — Hủy đơn

**Nguồn:** `POST /cancel-order`.

1. Điểm PICK UP chưa `COMPLETED` → bấm "Hủy đơn" → popup xác nhận, nhập lý do.
2. Xác nhận → gọi `cancel-order` với `order_id`, `cancel_code: 9000` (cố định), `cancel_message`.
3. Phản hồi thành công (`data.message = "ok"`) → đơn chuyển "Đã hủy", chờ webhook `order_status_changed` (`CANCELLED`) xác nhận trạng thái cuối.

**Lỗi/ngoại lệ:** tài liệu chỉ có 1 ví dụ response thành công, không có bảng mã lỗi cho các trường hợp khác — Green Express không cho phân biệt lý do cụ thể qua response. Phân biệt bằng chính dữ liệu đã có ở EasyPOS thay vì chờ server trả mã lỗi riêng:

| Tình huống | Thông báo hiển thị | Hành động hệ thống |
|---|---|---|
| Kiểm tra lại trạng thái đã lưu trước khi gọi API thấy không còn hợp lệ (phòng webhook đến chậm hơn thao tác người dùng) | "Đơn có thể đã đổi trạng thái (tài xế đã lấy hàng). Vui lòng tải lại để kiểm tra." | Không gọi `cancel-order`; tự làm mới trạng thái, ẩn nút "Hủy đơn" nếu không còn đủ điều kiện |
| Mất kết nối/timeout/lỗi hệ thống khi gọi `cancel-order`, hoặc phản hồi khác `{"data": {"message": "ok"}}` | "Không thể hủy đơn lúc này do lỗi kết nối. Vui lòng thử lại sau." | Không hủy; giữ nguyên đơn hàng/vận đơn, cho thử lại |

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-green-010 | Chỉ cho hủy khi điểm PICK UP chưa `COMPLETED` (theo tiêu đề endpoint "before picking up the parcel") — EasyPOS tự chặn ở FE, không chờ server xác nhận hành vi chính xác. |
| BR-green-011 | `cancel_code` gửi cố định `9000` — không có bảng mã lý do phân loại như GHN. `cancel_message` là freetext tự do. |

## FR-06 — Theo dõi trạng thái qua Webhook & hoàn hàng tự động

**Nguồn:** Webhooks, Business Understanding.

Cấu hình 1 lần ở FR-01: 1 Webhook URL dùng chung mọi shop, phân biệt đơn qua `order_id`/`meta.resource_id`.

| Event | Mô tả |
|---|---|
| `order_status_changed` | Trạng thái tổng đơn thay đổi (`FINDING` → `ASSIGNED` → `IN PROCESS` → `COMPLETED`/`CANCELLED`) |
| `point_status_changed` | Trạng thái 1 điểm (PICK UP/DROP OFF/RETURN) thay đổi — nơi phát hiện giao thất bại (`FAILED`) |
| `driver.location.updated` | Tọa độ GPS tài xế, mỗi 5–10 giây, chỉ Production, cần scope `driver.location` riêng — **không đăng ký nhận**, vì đã có link theo dõi hành trình ở FR-04 |

Bảo mật: HMAC `X-VSF-Signature` = `HMAC-SHA256(raw_body, signing_key)` (hex, lowercase), hoặc OAuth (EasyPOS tự cung cấp Token Endpoint để Green Express xin token trước khi gọi webhook).

Retry: exponential back-off (30 giây, tối đa 7 lần/~1 giờ) — trừ `driver.location.updated`: không `200 OK` trong 5 giây thì drop gói tin, không gửi lại.

**Bảng trạng thái:**

| Order status | Trạng thái cuối? |
|---|---|
| `WAITING_FOR_PAYMENT` / `SCHEDULING` / `FINDING` / `ASSIGNED` / `IN PROCESS` | Không |
| `COMPLETED` (bao gồm nhánh hoàn hàng qua `sub_status`) | Có |
| `CANCELLED` | Có |

| Point status | Trạng thái cuối? |
|---|---|
| `CREATED` / `ARRIVING` / `NEARED` / `NEARED_50M` / `ARRIVED` | Không |
| `COMPLETED` | Có |
| `FAILED` (→ tự sinh điểm `RETURN` nếu là DROP OFF) | Có |

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-green-012 | Khử trùng lặp theo `event_id`. Cần biết trạng thái mới nhất chắc chắn → gọi lại `resource_href` (= `GET /orders/{id}`), không tin tuyệt đối payload webhook. Chỉ `COMPLETED`/`CANCELLED` là trạng thái cuối. |
| BR-green-013 | Khi điểm DROP OFF chuyển `FAILED`, Green Express tự tạo điểm `RETURN`, tài xế tự quay lại — không có API/hành động nào EasyPOS phải gọi để yêu cầu hoàn. Đơn ở `sub_status = RETURNING` vẫn có `status = COMPLETED` ở cấp tổng (theo Stream Lifecycle table) — EasyPOS ánh xạ thành nhóm hiển thị riêng "Đang hoàn hàng", không hiển thị nhầm "Giao thành công". |
| BR-green-014 | Giá trị `type` của điểm chứa khoảng trắng: `PICK UP`, `DROP OFF`, `RETURN` — không phải `PICK_UP`/`DROP_OFF`. |

## FR-07 — Thu hộ (COD) & hoa hồng phí ship

**Nguồn:** Business Understanding (Money Operation); xác nhận trực tiếp với GreenSM (anh Thế Cần, 2026-11-16).

COD và phí ship phát sinh trực tiếp giữa shop và tài xế Xanh SM (tiền mặt/ví/chuyển khoản tại điểm lấy/giao) — EasyPOS không chạm vào dòng tiền này, kể cả khi đơn hoàn/hủy sau khi đã phát sinh phí (rủi ro đó thuộc GreenSM/tài xế). Quan hệ tài chính duy nhất giữa EasyPOS và GreenSM: cuối kỳ, GreenSM đối soát tổng doanh thu phí ship phát sinh qua EasyPOS rồi trả hoa hồng theo hợp đồng Affiliate.

2 biến thể addon COD: id `4` (`CASH_ON_DELIVERY` — tài xế ứng tiền trước cho shop, GreenSM khuyến nghị mặc định) và id `11` (`COD_COLLECTION` — tài xế không ứng tiền trước, đã chốt dùng cho v1 theo yêu cầu vận hành của team). Cả 2 biến thể đều không ảnh hưởng EasyPOS vì tiền không qua EasyPOS ở cả hai.

EasyPOS lưu theo từng đơn (chỉ mang tính theo dõi, không phải dữ liệu đối soát tài chính): biến thể COD đã áp dụng, số tiền đã khai, trạng thái điểm DROP OFF. Chỉ cần 1 báo cáo tổng doanh thu phí ship theo kỳ để đối chiếu hoa hồng GreenSM trả — không tách theo shop.

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|---|---|
| BR-green-015 | COD và phí ship đi thẳng giữa shop và tài xế; EasyPOS không giữ/ứng/ghi nợ khoản nào. EasyPOS nhận hoa hồng từ GreenSM theo tổng doanh thu phí ship đối soát theo kỳ (hợp đồng Affiliate) — không cần đối soát COD theo shop như GHN/VNPost. |

## Open Questions

- [ ] Danh mục đầy đủ mã lỗi tạo đơn/hủy đơn — tài liệu chỉ có 1 ví dụ mỗi API. Bổ sung dần qua test Sandbox.
- [ ] Tham số lọc/phân trang của `GET /list-user-orders` — không mô tả rõ; không chặn vì EasyPOS dùng dữ liệu nội bộ làm nguồn chính.

Chu kỳ/hình thức chuyển hoa hồng phí ship là nội dung hợp đồng giữa GreenSM và SDS (pháp chế/kinh doanh 2 bên làm việc trực tiếp) — không thuộc phạm vi thiết kế phần mềm, bỏ khỏi danh sách Open Questions.
