# SRS — Tích hợp Viettel Post: Tạo đơn vận chuyển

> Phạm vi tài liệu này: **chỉ FR-02** — theo đánh số tại `docs/viettel-post/flow-mau/flow.md` (viết dựa trên trang Confluence nội bộ "Tích hợp Viettel Post", space EP, page id 60558739, cập nhật 19/05/2025; bổ sung xác nhận chính thức 2026-10-28 từ `assets/i18n/vi.json` của `partner2.viettelpost.vn` — xem ghi chú trong `flow-mau/flow.md`). **Không bao gồm:** Kết nối tài khoản Viettel Post (coi là điều kiện tiên quyết đã có sẵn), in vận đơn, tra cứu trạng thái/tracking, hủy đơn, hiệu chỉnh đơn, đối soát COD — các nghiệp vụ này **có API chính thức thật** (đã xác định tên route qua tài liệu Viettel Post) nhưng chưa viết FR chi tiết vì ngoài phạm vi yêu cầu lần này (xem Open Questions).
>
> **Rủi ro quan trọng cần lưu ý trước khi triển khai:** Viettel Post hiện vận hành song song 2 hệ phân cấp địa chỉ (cũ 3 cấp / mới 2 cấp sau sáp nhập hành chính) — bảng `locations` nội bộ EasyPOS (theo tài liệu dev 19/05/2025, trước thời điểm sáp nhập) cần được xác nhận lại có còn đúng định dạng Viettel Post đang chấp nhận hay không. Xem Open Questions.

## 1. Mục đích

Cho phép nhân viên bán hàng tạo đơn giao hàng qua Viettel Post ngay tại màn Bán hàng, so sánh phí với các đơn vị vận chuyển đã tích hợp (Goship, SPX Express, GHN, Ahamove, VNPost, J&T, GHTK), không cần đăng nhập/thao tác tay trên app hay web Viettel Post.

## 2. Câu chuyện nghiệp vụ

*(Bỏ qua Mục 2.1 "Đặc điểm khách hàng" — cải tiến chung cho mọi khách hàng dùng EasyPOS.)*

### 2.2 Bối cảnh — khách hàng đang làm gì, vướng ở đâu

EasyPOS hiện đã tích hợp trực tiếp 7 đơn vị vận chuyển tại màn Bán hàng/Đơn hàng: **Goship** (đa hãng), **SPX Express**, **GHN**, **Ahamove**, **VNPost**, **J&T Express** và **GHTK** (nguồn: `docs/_shared/easypos-base-knowledge.md`; chi tiết từng đối tác tại `docs/ghn-express/srs/spec.md`, `docs/ahamove/srs/spec.md`, `docs/vnpost/srs/spec.md`, `docs/jt-express/srs/spec.md`, `docs/ghtk/srs/spec.md`).

**Viettel Post** đã từng được tích hợp theo 1 tài liệu dev-spec cũ (Confluence, 19/05/2025) — có luồng kết nối tài khoản và tạo đơn tại màn Bán hàng — nhưng tài liệu đó viết ở cấp độ kỹ thuật (schema DB, field API) chứ chưa từng được chuẩn hóa theo khung BA hiện tại (FR/BR như các đối tác GHN→GHTK). Tài liệu này viết lại đúng khung cho riêng phần tạo đơn.

### 2.3 Phần mềm đã/chưa đáp ứng

- **Đã đáp ứng (theo tài liệu dev cũ, ngoài phạm vi SRS này):** kết nối tài khoản Viettel Post qua SĐT/Email + mật khẩu.
- **Đã đáp ứng (phạm vi SRS này):** tạo đơn vận chuyển Viettel Post tại màn Bán hàng, tính phí tự động.
- **Chưa chuẩn hóa theo khung hiện tại:** nghiệp vụ tạo đơn Viettel Post chưa có FR/BR rõ ràng như các đối tác khác — đây là lý do viết tài liệu này.

### 2.4 Khó khăn đang gặp phải

Tài liệu kỹ thuật cũ không tách bạch rõ yêu cầu nghiệp vụ (nhân viên bán hàng cần gì, hệ thống phản hồi gì) khỏi chi tiết implement (tên field API, kiểu dữ liệu DB) — gây khó khi cần rà soát/mở rộng nghiệp vụ sau này mà không đọc lại toàn bộ code/schema.

### 2.5 Mong muốn

Nhân viên bán hàng muốn tạo đơn giao Viettel Post ngay tại màn bán hàng, so sánh phí với các đối tác đã tích hợp, để chọn phương án phù hợp cho khách.

*(Mục 3.A User Story — bỏ qua: mong muốn đã rõ ở Mục 2.5.)*

*(Mục 3.B Giải pháp sơ bộ:)* Nhân viên bán hàng tick chọn "Giao hàng" tại màn Bán hàng, nhập thông tin người nhận + kiện hàng, hệ thống tự tính phí Viettel Post hiển thị so sánh cùng các đối tác khác; khi hoàn thành đơn, hệ thống tự động gửi yêu cầu tạo đơn sang Viettel Post.

## 3. Giải pháp & ảnh hưởng

> **Phạm vi áp dụng:** Áp dụng mọi loại hình kinh doanh, trừ **Xăng dầu** và **Taxi** — giống quy tắc đang áp dụng cho SPX Express/GHN/Ahamove/VNPost/J&T/GHTK.

Figma: chưa có — chưa thấy link thiết kế nào được cung cấp cho phần tạo đơn Viettel Post.

### 3.C.1 — FR-02: Tạo đơn vận chuyển Viettel Post từ đơn bán hàng

**Màn hình:** Tại màn **Bán hàng**, khi cấu hình `shipping_integration = true` → hiện checkbox "Giao hàng"; tick chọn chuyển sang giao diện bán hàng có vận chuyển (không phải màn/popup riêng).

**Field chung (dùng cho mọi ĐVVC, hiện ngay khi tick "Giao hàng", chưa phụ thuộc đơn vị nào):**

| # | Tên trường | Định dạng | Bắt buộc? | Validate | Ghi chú |
|---|---|---|---|---|---|
| 1 | Khách hàng | Chọn từ danh sách khách hàng cửa hàng | | | Hiển thị "tên đơn vị - tên người mua", cho sửa lại |
| 2 | Số điện thoại | Tự điền theo khách hàng đã chọn | | | Cho sửa lại |
| 3 | Địa chỉ | Nhập tự do | | | |
| 4 | Tỉnh/Thành phố, Quận/Huyện, Xã/Phường | Chọn theo danh mục nội bộ (bảng `locations`) | Có | | Khác GHN/VNPost/GHTK: dùng danh mục đồng bộ sẵn 1 lần từ Viettel Post (`viettelpost_id`), không tra cứu động |
| 5 | Khối lượng, kích thước | Số nguyên | Khối lượng: Có; Kích thước: Không | Không cho nhập số lẻ | |
| 6 | Danh sách đơn vị vận chuyển | Danh sách ĐVVC đã tích hợp | | | Đã kết nối → tự tính phí hiện cạnh tên; chưa kết nối → hiện nút "Kết nối" |

**Khối field riêng của Viettel Post (chỉ hiện sau khi nhân viên bán hàng chọn đúng "Viettel Post" trong danh sách ở trường 6 — giống cách GHN/GHTK hiện khối field riêng của mình):**

| # | Tên trường | Định dạng | Bắt buộc? | Validate | Ghi chú |
|---|---|---|---|---|---|
| 6b | **Loại dịch vụ (`ORDER_SERVICE`)** | Dropdown, hiển thị `TEN_DICHVU` | Có | Lấy từ API danh sách dịch vụ thật (`MA_DV_CHINH`/`TEN_DICHVU`) cho đúng tuyến gửi/nhận — không hardcode | Mặc định chọn dịch vụ đầu tiên khả dụng. Danh mục 8 mã (`VHT` Hỏa tốc hẹn giờ, `VTK` Tiết kiệm thỏa thuận, `VCN` Nhanh thỏa thuận, `STK` Tiêu chuẩn, `SCN` Nhanh, `PHS` Nội tỉnh tiết kiệm, `NCOD` TMĐT nhanh, `LCOD` TMĐT tiết kiệm) lấy từ code nội bộ EasyPOS (2026-10-28) |
| 7 | Người gửi trả phí / Người nhận trả phí | Radio chọn 1 trong 2 | Có | | Mặc định "Người gửi trả phí" |
| 8 | **Thu hộ (COD) / Không COD** | Radio chọn 1 trong 2 | Có | Mặc định "Không COD"; chọn "Thu hộ (COD)" → hiện thêm ô số tiền thu hộ, bắt buộc nhập | Bổ sung sau rà soát Figma (node 11231:190279) — bản nháp đầu còn thiếu field này. Quyết định `ORDER_PAYMENT` gửi đi (xem bảng mapping dưới) |
| 9 | **Kiểm hàng** | Radio "Cho xem hàng" / "Không cho xem" | Có | Mặc định "Không cho xem" | Chọn "Cho xem hàng" → gửi dịch vụ cộng thêm `XMG` ("Xem hàng thu tiền") — **đã xác nhận chính thức** từ tài liệu Viettel Post (2026-10-28) |
| 9b | **Phí thu khi xem không lấy** | Số tiền, chỉ hiện khi chọn "Cho xem hàng" | Không | Tối đa **2 lần tổng cước vận chuyển** (xác nhận chính thức) | Chỉ có ý nghĩa khi dùng `XMG` |
| 10a | **Gửi tại bưu cục** | Switch bật/tắt | Không | Mặc định tắt | Bật → gửi dịch vụ cộng thêm `GNG` (xác nhận chính thức qua FAQ Viettel Post) |
| 10b | **Nhận hàng tại bưu cục** | Switch bật/tắt | Không | Mặc định tắt, độc lập với trường 10a (có thể bật cùng lúc) | Bật → gửi dịch vụ cộng thêm `GGD` (xác nhận chính thức) |
| 10c | **Lịch hẹn lấy hàng** (tùy chọn) | 2 dropdown — **không phải ô nhập tự do**: (1) Ngày — chỉ 3 lựa chọn cố định "Hôm nay"/"Ngày mai"/"Ngày kia" (`pickup_date`, không phải lịch calendar chọn ngày bất kỳ); (2) Ca — "Cả ngày"/"Sáng"/"Chiều"/"Tối" (`pickup_code`) | Không | Nếu chọn "Hôm nay" ở (1): trước 12h chỉ cho chọn Chiều/Tối; 12h-16h chỉ cho chọn Tối; sau 16h hệ thống tự để trống ca (xác nhận chính thức) | Để trống → Viettel Post tự xếp lịch mặc định |
| 10d | **Lịch hẹn giao hàng** (tùy chọn) | 1 dropdown — **không phải ô nhập tự do**: "Cả ngày"/"Sáng"/"Chiều"/"Tối"/"Giờ hành chính"/"Chủ nhật"/"Ngày nghỉ lễ" (`delivery_code`) | Không | 7 giá trị cố định, không nhận giá trị khác (xác nhận chính thức) | Để trống → mặc định Cả ngày |
| 11 | Tổng thu người nhận | Tính tự động | | | "Người nhận trả phí" → = thu hộ (nếu có) + phí ship; "Người gửi trả phí" → phí ship tính = 0 cho người nhận |

**Mapping `ORDER_PAYMENT`** (field API đã có sẵn trong tài liệu gốc — suy ra từ trường 7 + trường 8, không phải field người dùng tự chọn trực tiếp):

| Người trả phí | Thu hộ (COD) | `ORDER_PAYMENT` | Ý nghĩa |
|---|---|---|---|
| Người gửi trả phí | Không COD | `1` | Không thu tiền gì từ người nhận |
| Người nhận trả phí | Không COD | `4` | Chỉ thu tiền vận chuyển |
| Người gửi trả phí | Thu hộ (COD) | `3` | Chỉ thu tiền hàng (ship shop đã trả) |
| Người nhận trả phí | Thu hộ (COD) | `2` | Thu cả tiền hàng + tiền vận chuyển |

**Luồng xử lý:**

| Hạng mục | Nội dung |
|---|---|
| Mục tiêu | Cho phép nhân viên bán hàng tạo vận đơn Viettel Post ngay trong luồng bán hàng, so sánh phí với các ĐVVC đã tích hợp trước khi chọn |
| Tác nhân | Nhân viên bán hàng |
| Điều kiện tiên quyết | Viettel Post đã kết nối (ngoài phạm vi tài liệu này — xem tài liệu dev cũ mục 1.2); đơn hàng chưa hủy/đóng và chưa có vận đơn Viettel Post |

| Bước | Điều kiện để thực hiện | Người dùng làm gì | Hệ thống phản hồi gì |
|---|---|---|---|
| 1 | Viettel Post đã kết nối | Tick checkbox "Giao hàng" tại màn Bán hàng | Hiện giao diện bán hàng có vận chuyển (bảng field ở trên) |
| 2 | Checkbox đã tick | Chọn khách hàng/nhập địa chỉ người nhận (theo danh mục nội bộ), nhập khối lượng/kích thước | Dữ liệu hợp lệ → tiếp tục |
| 3 | Đã đủ địa chỉ + khối lượng | Chọn "Viettel Post" trong danh sách đơn vị vận chuyển | (Hệ thống tự động) gọi `POST /v2/order/getPrice` (header `Token` đã lưu khi kết nối), hiện phí dự kiến cạnh tên Viettel Post, **đồng thời hiện khối field riêng của Viettel Post** (trường 7-11 ở trên) |
| 4 | Đã chọn Viettel Post | Đổi Tỉnh/Quận/Huyện người nhận, khối lượng/kích thước, hoặc lựa chọn trong khối field riêng (Người trả phí/Thu hộ/Kiểm hàng/Gửi-nhận tại bưu cục) | Gọi lại `getPrice`, cập nhật phí hiển thị |
| 5 | Đơn đủ thông tin | Bấm "Lưu đơn" (chưa hoàn thành) | Lưu đơn kèm thông tin vận chuyển đã nhập theo luồng lưu đơn hiện tại — **không gọi `createOrder`** |
| 6 | Đơn đã lưu, đủ thông tin vận chuyển | Bấm hoàn thành đơn hàng/"Thanh toán" | (Hệ thống tự động) gọi `POST /v2/order/createOrder` (header `Token`) cùng lúc hoàn tất đơn — nội dung gửi xem bảng dưới |

**Nội dung gửi sang Viettel Post khi tạo đơn (bước 6):**

| Nhóm | Thông tin gửi đi | Trường API Viettel Post | Nguồn/ghi chú |
|---|---|---|---|
| Đơn | Mã đơn nội bộ, ngày tạo | `ORDER_NUMBER` (= `bill_id`), `DELIVERY_DATE` | Thời điểm tạo đơn |
| Người gửi | Tên, địa chỉ, SĐT, email, Tỉnh/Huyện/Xã | `SENDER_FULLNAME`/`ADDRESS`/`PHONE`/`EMAIL`/`WARD`/`DISTRICT`/`PROVINCE` | Theo thông tin cửa hàng đã lưu lúc kết nối |
| Người nhận | Tên, địa chỉ, SĐT, email, Tỉnh/Huyện/Xã | `RECEIVER_FULLNAME`/`ADDRESS`/`PHONE`/`EMAIL`/`WARD`/`DISTRICT`/`PROVINCE` | Theo lựa chọn ở bước 2 |
| Hàng hóa | Số lượng, giá trị, khối lượng, kích thước | `PRODUCT_QUANTITY`, `PRODUCT_PRICE`, `PRODUCT_WEIGHT`, `PRODUCT_LENGTH`/`WIDTH`/`HEIGHT` | Theo đơn bán + khối lượng/kích thước đã nhập |
| Dịch vụ | Loại dịch vụ chính | `ORDER_SERVICE` | `MA_DV_CHINH` của dịch vụ đã chọn ở trường 6b |
| Thanh toán | Hình thức thu tiền, tiền thu hộ, phí bảo hiểm, tổng tiền | `ORDER_PAYMENT` (1–4, theo bảng mapping ở trên), `MONEY_COLLECTION`, `MONEY_FEEINSURANCE` (1% giá trị), `MONEY_TOTAL` | Suy ra từ lựa chọn trường 7/8 |
| Dịch vụ | Dịch vụ cộng thêm (Kiểm hàng/Gửi-nhận tại bưu cục) | `ORDER_SERVICE_ADD` | `XMG` nếu chọn "Cho xem hàng", `GNG` nếu bật "Gửi tại bưu cục", `GGD` nếu bật "Nhận hàng tại bưu cục" — cách nhau dấu phẩy, kết hợp được đồng thời (đã xác nhận chính thức) |
| Thanh toán | Phí thu khi xem không lấy | (field phụ của `XMG`) | Chỉ gửi khi `ORDER_SERVICE_ADD` có `XMG` |
| Lịch trình | Ngày/ca hẹn lấy hàng (nếu có) | `pickup_date`/`pickup_code` | Để trống nếu không chọn |
| Lịch trình | Khung giờ hẹn giao hàng (nếu có) | `delivery_code` | Để trống nếu không chọn (mặc định Cả ngày) |
| Kiện hàng | Danh sách sản phẩm | `LIST_ITEM[]` (`PRODUCT_NAME`, `PRODUCT_PRICE` bắt buộc; `PRODUCT_WEIGHT`, `PRODUCT_QUANTITY`) | Theo dòng sản phẩm đơn bán |

**Lỗi/ngoại lệ (kết quả bước 6) — đã xác nhận chính thức từ tài liệu Viettel Post (bảng mã lỗi `env1`-`env25`):**

| Tình huống | Thông báo hiển thị | Hành động hệ thống |
|---|---|---|
| Viettel Post xác nhận tạo đơn thành công | Theo mẫu thông báo chung đang dùng cho các ĐVVC khác (vd "Tạo vận đơn Viettel Post thành công. Mã vận đơn: {ORDER_NUMBER}.") | Lưu `ORDER_NUMBER` làm `bill_delivery_id`, ghi lịch sử vào `delivery_history` |
| Thiếu/sai Token (`env1`/`env2`) | "Kết nối Viettel Post đã hết hiệu lực. Vui lòng kết nối lại." | Chạy lại luồng kết nối |
| Dịch vụ/thanh toán/hàng hóa/ngày giao không hợp lệ (`env8`-`env11`) | "Thông tin chưa hợp lệ, vui lòng kiểm tra lại thông tin đơn hàng." | Giữ nguyên dữ liệu trên form để sửa |
| Địa chỉ người gửi không hợp lệ (`env12`-`env14`) | "Địa chỉ lấy hàng của cửa hàng không hợp lệ. Vui lòng kiểm tra lại cấu hình." | — |
| Địa chỉ người nhận không hợp lệ (`env4`/`env15`-`env17`/`env20`/`env21`/`env23`) | "Địa chỉ người nhận không hợp lệ. Vui lòng kiểm tra lại." | Giữ nguyên dữ liệu, cho sửa lại địa chỉ |
| **Lệch hệ địa chỉ cũ/mới** (`env24`/`env25`) | "Địa chỉ không hợp lệ, vui lòng kiểm tra lại." | **Rủi ro cần xác nhận trước khi triển khai — xem Open Questions** |
| Không tính được giá/chặn cấu hình (`env18`/`env19`) | "Không thể tạo đơn cho tuyến này. Vui lòng liên hệ Viettel Post để được hỗ trợ cấu hình." | — |
| COD không hợp lệ (`env22`) | "Số tiền thu hộ không hợp lệ. Vui lòng kiểm tra lại." | Giữ nguyên dữ liệu, cho sửa số tiền |
| Lỗi hệ thống/timeout | "Không thể kết nối lúc này. Vui lòng thử lại sau." | — |

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|-------|-------|
| BR-viettelpost-001 | Không gọi `createOrder` khi mới lưu đơn (chưa hoàn thành) — chỉ gọi khi đơn hàng được hoàn thành/thanh toán. |
| BR-viettelpost-002 | Địa chỉ Tỉnh/Quận/Phường chọn theo danh mục nội bộ đã đồng bộ sẵn từ Viettel Post (bảng `locations`), không tra cứu động theo thời gian thực — khác GHN/VNPost/GHTK. **Rủi ro:** Viettel Post hiện có 2 hệ địa chỉ song song (cũ/mới sau sáp nhập) — bảng `locations` cần xác nhận lại còn đúng hệ hay không (xem Open Questions). |
| BR-viettelpost-003 | Khối lượng đơn hàng bắt buộc nhập, chỉ cho số nguyên; kích thước (dài/rộng/cao) không bắt buộc. |
| BR-viettelpost-004 | Nếu cấu hình tính phí vận chuyển thành 1 dòng hàng hóa (`shipping_config.shipping_fee_type = 1`), hệ thống tự thêm dòng "Phí vận chuyển" (mã `SPPVC`, số lượng 0, tổng tiền = phí ship) vào đơn khi tạo đơn có vận chuyển. |
| BR-viettelpost-005 | Thời điểm tạo hóa đơn (ngay khi hoàn thành đơn hay chờ giao hàng thành công) theo cấu hình `shipping_config.bill_status` (`COMPLETED`/`DELIVERED`) — chi tiết luồng `DELIVERED` chưa rõ, xem Open Questions. |
| BR-viettelpost-006 | `ORDER_PAYMENT` suy ra từ 2 lựa chọn "Thu hộ (COD)/Không COD" + "Người trả phí" theo đúng bảng mapping ở Mục 3.C.1 — không phải field người dùng tự chọn trực tiếp. |
| BR-viettelpost-007 | "Kiểm hàng" ("Cho xem hàng"/"Không cho xem") gửi dịch vụ cộng thêm `XMG` khi chọn "Cho xem hàng" — **đã xác nhận chính thức** (2026-10-28). Kèm field "Phí thu khi xem không lấy" (không bắt buộc, tối đa 2 lần tổng cước). |
| BR-viettelpost-008 | `ORDER_NOTE` giới hạn tối đa **150 byte** — xác nhận chính thức. |
| BR-viettelpost-009 | Lỗi tạo đơn xử lý theo bảng mã lỗi chính thức (`env1`-`env25`) — bao gồm nhóm lỗi riêng cho khả năng lệch hệ địa chỉ cũ/mới (`env24`/`env25`), xem Open Questions. |
| BR-viettelpost-010 | "Gửi tại bưu cục" (`GNG`) và "Nhận hàng tại bưu cục" (`GGD`) là 2 switch độc lập, có thể bật đồng thời — xác nhận chính thức qua FAQ Viettel Post. Mặc định cả 2 tắt. |
| BR-viettelpost-011 | Lịch hẹn lấy hàng (`pickup_date`/`pickup_code`) và lịch hẹn giao hàng (`delivery_code`) là field tùy chọn, có ràng buộc giờ chọn theo đúng quy tắc chính thức Viettel Post — để trống thì Viettel Post tự xếp lịch mặc định, không chặn tạo đơn. |
| BR-viettelpost-012 | "Loại dịch vụ" (`ORDER_SERVICE`) là dropdown lấy theo API danh sách dịch vụ thật (`MA_DV_CHINH`/`TEN_DICHVU`), không hardcode 1 mã cố định. Danh mục 8 mã (`VHT`/`VTK`/`VCN`/`STK`/`SCN`/`PHS`/`NCOD`/`LCOD`) lấy từ code nội bộ EasyPOS. Quan hệ `NCOD`/`LCOD` với `ORDER_PAYMENT` xem Open Questions. |

### 3.D Ảnh hưởng

| Phạm vi | Tên nghiệp vụ/tab bị ảnh hưởng | Mức độ | Mô tả ảnh hưởng cụ thể |
|---|---|---|---|
| Nội bộ | Bán hàng (checkbox "Giao hàng", giao diện bán hàng có vận chuyển) | Cao | Bổ sung Viettel Post vào danh sách đơn vị vận chuyển để so sánh phí khi tạo đơn |
| Nội bộ | Bán hàng > Hoàn thành đơn/Thanh toán | Cao | Hành động hoàn thành đơn khi đã chọn Viettel Post sẽ kiêm luôn gọi `createOrder` — cần đảm bảo luồng hiện có xử lý thêm bước này mà không chặn đơn không dùng Viettel Post |
| Nội bộ | Danh mục địa chỉ (bảng `locations`) | **Cao** (nâng mức độ sau rà soát 2026-10-28) | Cần đồng bộ sẵn danh mục Tỉnh/Quận/Phường từ Viettel Post (`listProvinceById`/`listDistrict`/`listWards`) — khác cơ chế tra cứu động của GHN/VNPost/GHTK. **Rủi ro mới:** Viettel Post hiện có 2 hệ địa chỉ song song (cũ/mới sau sáp nhập) — cần xác nhận hệ `locations` đang đồng bộ còn đúng định dạng Viettel Post chấp nhận hay không trước khi triển khai (xem Open Questions) |
| Nội bộ | Lịch sử vận chuyển (`delivery_history`) | Thấp | Ghi thêm bản ghi cho mỗi lần tạo đơn Viettel Post thành công |
| Nội bộ | Cài đặt > Cấu hình hóa đơn | Trung bình | Thời điểm tạo hóa đơn phụ thuộc cấu hình `bill_status` — cần xác nhận rõ luồng `DELIVERED` trước khi triển khai (xem Open Questions) |

## 4. Yêu cầu phi chức năng

> Theo file đảm bảo yêu cầu hiệu năng, bảo mật chung của dự án.

## Open Questions

- [ ] **[MỚI, QUAN TRỌNG] Hệ địa chỉ cũ (3 cấp) vs mới (2 cấp, sau sáp nhập) của Viettel Post** — tài liệu chính thức xác nhận tồn tại song song 2 hệ, có hẳn 2 mã lỗi riêng (`env24`/`env25`) cho trường hợp lệch hệ. Bảng `locations` nội bộ EasyPOS theo tài liệu dev 19/05/2025 (trước thời điểm sáp nhập hành chính) cần xác nhận lại có còn đúng định dạng Viettel Post đang chấp nhận hay không — nếu không, cần thiết kế lại field địa chỉ ở Mục 3.C.1. Xem chi tiết tại `flow-mau/flow.md`.
- [ ] **Chi tiết luồng khi `bill_status = DELIVERED`** — tài liệu gốc chỉ ghi "sửa lại luồng hoàn thành đơn hàng – chỉ" (câu bị cắt/thiếu trong bản gốc), chưa rõ cụ thể thay đổi gì so với luồng `COMPLETED`. (Cấu hình nội bộ EasyPOS, không thuộc API Viettel Post nên không tìm thêm được từ tài liệu chính thức.)
- [ ] **Nghiệp vụ ngoài phạm vi SRS này** — in vận đơn, tra cứu trạng thái/tracking, đối soát COD, hiệu chỉnh/hủy đơn đều **có API chính thức thật** (xác định được tên route qua tài liệu Viettel Post: cập nhật/hủy đơn, lấy link in, tra cứu trạng thái, webhook đầy đủ bảng trạng thái/lý do) nhưng chưa viết FR chi tiết vì ngoài phạm vi yêu cầu lần này. Khi cần mở rộng, đọc tiếp `assets/i18n/vi.json` của `partner2.viettelpost.vn` (đã tải về) thay vì bắt đầu lại từ đầu.
- [ ] **Quan hệ giữa `NCOD`/`LCOD` ("TMĐT nhanh"/"TMĐT tiết kiệm") với field `ORDER_PAYMENT`** — tên dịch vụ gợi ý đây là 2 dịch vụ dành riêng cho đơn TMĐT (thường luôn có thu hộ), nhưng chưa xác nhận chắc chắn có bắt buộc `ORDER_PAYMENT` ≠ `1` khi chọn 2 mã này hay không. Cần xác nhận trực tiếp với Viettel Post hoặc thử API thật trước khi triển khai.
