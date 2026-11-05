# Luồng giải pháp nghiệp vụ — Tích hợp Viettel Post

> Viết dựa trên trang Confluence nội bộ **"Tích hợp Viettel Post"** (space EP, page id 60558739, cập nhật gần nhất 19/05/2025) — tài liệu gốc là dev-spec cũ (kèm schema DB: `delivery_partners`, `locations`, `delivery_history`, config `shipping_integration`/`shipping_info`/`shipping_config`), viết lại theo đúng khung cấu trúc tài liệu mẫu [[docs/ghn-express/flow-mau/flow.md|GHN]], [[docs/ahamove/flow-mau/flow.md|Ahamove]], [[docs/vnpost/flow-mau/flow.md|VNPost]], [[docs/jt-express/flow-mau/flow.md|J&T]], [[docs/ghtk/flow-mau/flow.md|GHTK]].
>
> **Phạm vi (theo yêu cầu):** chỉ viết **FR-02 — Tạo đơn vận chuyển tại màn Bán hàng**. Tài liệu gốc còn có phần "Kết nối tài khoản Viettel Post" (mục 1.2) nhưng không đưa vào bản này — coi kết nối tài khoản Viettel Post là **điều kiện tiên quyết đã có sẵn** (đã kết nối, có `token`/`partner_code` lưu ở `delivery_partners`), không mô tả lại luồng kết nối ở đây.
>
> **Lưu ý khác biệt lớn nhất so với GHN/Ahamove/VNPost/J&T/GHTK:** Viettel Post dùng **bảng danh mục địa chỉ nội bộ đồng bộ sẵn** (`locations`, đồng bộ 1 lần từ API `listProvinceById`/`listDistrict`/`listWards` của Viettel Post, map `id` nội bộ ↔ `viettelpost_id`) — khác hẳn cách EasyPOS tra cứu địa chỉ động cho các đối tác khác. Tài liệu gốc không mô tả cơ chế xử lý khi response tạo đơn thất bại (không có bảng mã lỗi như GHN/VNPost/GHTK) — xem Open Questions.
>
> **Rà soát bổ sung (2026-10-28) — đối chiếu Figma:** tham khảo màn hình tạo đơn dùng chung tại Figma (`node 11231:190279`, file `EasyPos - KhanhBui - Design`) cho thấy mọi đối tác (GHTK làm ví dụ xem rõ nhất) đều có 2 field chuẩn mà bản nháp đầu của tài liệu này **còn thiếu cho Viettel Post**: **"Thu hộ (COD) / Không COD"** và **"Kiểm hàng" — "Cho xem hàng" / "Không cho xem"**. Field "Thu hộ (COD)/Không COD" không phải field API riêng — suy ra trực tiếp từ `ORDER_PAYMENT` (đã có sẵn trong tài liệu gốc) kết hợp với "Người trả phí", xem bảng mapping ở bước 4. **Lưu ý thứ tự UI:** khối field riêng của Viettel Post (Người trả phí/Thu hộ/Kiểm hàng) chỉ hiện ra **sau khi** đã chọn đúng "Viettel Post" trong danh sách ĐVVC — không hiện cùng lúc với các field chung (địa chỉ, khối lượng...) ở bước 1.
>
> **Rà soát bổ sung (2026-10-28) — đọc được tài liệu chính thức Viettel Post:** cổng `partner2.viettelpost.vn` là SPA Angular cần đăng nhập đối tác để xem nội dung render, nhưng file tĩnh `assets/i18n/vi.json` của chính trang này (không bị chặn, không cần đăng nhập — tìm thấy qua việc tải và rà soát các file JS của trang) chứa **toàn bộ mô tả field/mã lỗi/mã dịch vụ gốc tiếng Việt** dùng để hiển thị tài liệu. Nhờ đó xác nhận chính thức được nhiều điểm:
> - **"Kiểm hàng" = dịch vụ cộng thêm mã `XMG`** ("Xem hàng thu tiền") trong `ORDER_SERVICE_ADD` — không phải mã `GDK` từng thấy trên 1 nguồn web không kiểm chứng trước đó (loại bỏ). Đi kèm 1 field phụ: phí thu khi khách xem hàng nhưng không lấy (tối đa 2 lần tổng cước), chỉ có ý nghĩa khi dùng dịch vụ `XMG`.
> - **`ORDER_PAYMENT`/`COD_TYPE`** (`1` không thu hộ / `2` thu hộ tiền hàng+cước / `3` thu hộ tiền hàng / `4` thu hộ tiền cước) — đúng như tài liệu dev cũ đã mô tả và đúng bảng mapping đã suy ra ở bước 4, nay có xác nhận chính thức.
> - **Bảng mã lỗi chính thức của API tạo đơn** (`env1`-`env25`) — trước đây tài liệu dev cũ hoàn toàn không có mục này; nay dùng để thiết kế bảng Lỗi/ngoại lệ bước 6.
> - **Phát hiện quan trọng ngoài phạm vi field COD/Kiểm hàng — cảnh báo rủi ro cho BR-viettelpost-002:** Viettel Post hiện có **2 hệ thống địa chỉ song song**: địa chỉ **cũ (3 cấp: Tỉnh/Quận-Huyện/Phường-Xã)** và địa chỉ **mới (2 cấp, áp dụng cho 34 Tỉnh/Thành phố sau sáp nhập đơn vị hành chính)** — mỗi Quận/Huyện cũ có thêm 1 object định danh riêng cho cấp hành chính mới. Tài liệu dev cũ (19/05/2025) chỉ mô tả đúng 1 bảng `locations` kiểu 3 cấp — **có khả năng đã lỗi thời** so với cách Viettel Post phân loại địa chỉ hiện tại. Xem Open Questions — đây là rủi ro lớn nhất mới phát hiện, ảnh hưởng tới toàn bộ field địa chỉ ở bước 1, không chỉ riêng COD/Kiểm hàng.
> - **2 API tạo đơn khác nhau tồn tại song song:** `createOrder` (theo ID địa chỉ đã chuẩn hóa — đúng loại tài liệu dev cũ đang dùng) và `createOrderNlp`/"tạo đơn địa chỉ chi tiết" (theo địa chỉ dạng chữ tự do, Viettel Post tự dùng NLP để chuẩn hóa) — tài liệu này giữ nguyên theo `createOrder` (ID) đúng như bản gốc, không đổi sang NLP.

---

## FR-02 — Tạo đơn vận chuyển Viettel Post từ đơn bán hàng

**Nguồn:** mục "1.3. Tạo đơn vận chuyển (Màn bán hàng)" của tài liệu gốc — `POST /v2/order/getPrice` (tính phí), `POST /v2/order/createOrder` (tạo đơn).

**Màn hình:** Tại màn **Bán hàng**, khi cấu hình `shipping_integration = true` (cửa hàng đã bật tích hợp vận chuyển) → hiện thêm checkbox **"Giao hàng"**; tick chọn mới chuyển sang giao diện bán hàng có vận chuyển (không phải màn/popup tách riêng).

1. Nhân viên bán hàng tick checkbox "Giao hàng" trên đơn đang tạo → hiện thêm các trường chung (dùng chung cho mọi ĐVVC, chưa phụ thuộc đơn vị nào):

   | Trường | Mô tả |
   |---|---|
   | Khách hàng | Chọn từ danh sách khách hàng cửa hàng (hiển thị "tên đơn vị - tên người mua"), cho sửa lại |
   | Số điện thoại | Tự điền theo khách hàng đã chọn (nếu có), cho sửa lại |
   | Địa chỉ | Nhập tự do |
   | Tỉnh/Thành phố, Quận/Huyện, Xã/Phường | Chọn theo danh mục nội bộ (bảng `locations`, lọc theo `type` = PROVINCE/DISTRICT/WARD và `parent_id` tương ứng) |
   | Khối lượng, kích thước | Chỉ nhập số nguyên; khối lượng **bắt buộc**, kích thước (dài/rộng/cao) không bắt buộc |
   | Danh sách đơn vị vận chuyển | Liệt kê các ĐVVC đã tích hợp trên EasyPOS — đơn vị đã kết nối thì tự động gọi API tính phí và hiện phí cạnh tên; đơn vị chưa kết nối thì hiện nút "Kết nối" (dẫn sang màn kết nối tương ứng) |

2. **Chọn "Viettel Post" trong danh sách ĐVVC** → (hệ thống tự động) gọi `GET /v2/order/getPriceAll` (hoặc tương đương) để lấy danh sách dịch vụ khả dụng cho tuyến gửi/nhận — mỗi dịch vụ trả về `MA_DV_CHINH` (mã dịch vụ, dùng gán vào `ORDER_SERVICE`) + `TEN_DICHVU` (tên dịch vụ hiển thị) + cước dự kiến. Danh mục dịch vụ Viettel Post (nguồn: lấy trực tiếp từ code nội bộ EasyPOS, 2026-10-28 — đáng tin hơn các nguồn web suy ra trước đó, thay thế hoàn toàn danh sách cũ):

   | `MA_DV_CHINH` | `TEN_DICHVU` |
   |---|---|
   | `VHT` | Hỏa tốc, hẹn giờ |
   | `VTK` | Chuyển phát tiết kiệm thỏa thuận |
   | `VCN` | Chuyển phát nhanh thỏa thuận |
   | `STK` | Chuyển phát tiêu chuẩn |
   | `SCN` | Chuyển phát nhanh |
   | `PHS` | Nội tỉnh tiết kiệm |
   | `NCOD` | TMĐT nhanh |
   | `LCOD` | TMĐT tiết kiệm |

   **Lưu ý:** `NCOD`/`LCOD` tên có chữ "COD" nhưng theo `TEN_DICHVU` lại là "TMĐT nhanh"/"TMĐT tiết kiệm" (dịch vụ cho đơn thương mại điện tử) — giả thuyết hợp lý là 2 dịch vụ này mặc định đi kèm thu hộ (đơn TMĐT thường luôn có COD), nhưng **chưa xác nhận chắc chắn quan hệ với field `ORDER_PAYMENT`** (vẫn cần gửi `ORDER_PAYMENT` bình thường theo lựa chọn Thu hộ/Không COD, hay 2 mã này tự ép `ORDER_PAYMENT` phải khác 1?) — xem Open Questions.

   Sau đó gọi `POST /v2/order/getPrice` (header `Token` = token đã lưu ở `delivery_partners`) để tính phí theo đúng dịch vụ đã/sẽ chọn, body gồm: `PRODUCT_WEIGHT` (bắt buộc), `PRODUCT_PRICE` (không bắt buộc), `ORDER_SERVICE`/`ORDER_SERVICE_ADD` (loại dịch vụ/dịch vụ cộng thêm), `SENDER_PROVINCE`/`SENDER_DISTRICT` (theo địa chỉ cửa hàng đã kết nối), `RECEIVER_PROVINCE`/`RECEIVER_DISTRICT` (theo lựa chọn bước 1), `PRODUCT_TYPE` (mặc định `HH` — hàng hóa), `NATIONAL_TYPE` (mặc định `1` — trong nước), `PRODUCT_WIDTH`/`HEIGHT`/`LENGTH` (không bắt buộc, theo kích thước đã nhập) → hiện phí vận chuyển cạnh tên Viettel Post, **đồng thời hiện thêm khối field riêng của Viettel Post** (chỉ hiện sau khi đã chọn đúng đơn vị này, giống cách GHTK/GHN hiện khối field riêng của mình):

   | Trường | Mô tả |
   |---|---|
   | **Loại dịch vụ (`ORDER_SERVICE`)** | Dropdown, hiển thị `TEN_DICHVU` lấy từ API danh sách dịch vụ (gửi `MA_DV_CHINH` tương ứng khi tạo đơn) — mặc định chọn dịch vụ đầu tiên khả dụng cho tuyến, nhân viên bán hàng có thể đổi |
   | Người gửi trả phí / Người nhận trả phí | Radio chọn 1 trong 2, mặc định "Người gửi trả phí" |
   | **Thu hộ (COD) / Không COD** | Radio chọn 1 trong 2, mặc định "Không COD"; chọn "Thu hộ (COD)" → hiện thêm ô nhập **số tiền thu hộ**, bắt buộc nhập |
   | **Kiểm hàng** | Radio **"Cho xem hàng"** / **"Không cho xem"**, mặc định "Không cho xem" — chọn "Cho xem hàng" → gửi thêm dịch vụ cộng thêm `XMG` ("Xem hàng thu tiền", đã xác nhận chính thức từ tài liệu Viettel Post) |
   | **Phí thu khi xem không lấy** | Ô nhập số tiền, chỉ hiện khi chọn "Cho xem hàng" | Không bắt buộc, chỉ áp dụng khi dùng `XMG`; theo tài liệu chính thức **không được vượt quá 2 lần tổng cước vận chuyển** — validate tại trường nếu nhập vượt mức |
   | **Gửi tại bưu cục** | Switch bật/tắt, mặc định tắt | Bật → gửi thêm dịch vụ cộng thêm `GNG` (đã xác nhận chính thức: "muốn gửi hàng tại bưu cục, khi tạo đơn qua API cần truyền giá trị GNG vào ORDER_SERVICE_ADD") — tắt thì mặc định shipper đến lấy hàng tận nơi |
   | **Nhận hàng tại bưu cục** | Switch bật/tắt, mặc định tắt | Bật → gửi thêm dịch vụ cộng thêm `GGD` (đã xác nhận chính thức) — tắt thì giao tận nơi người nhận |
   | **Lịch hẹn lấy hàng** (tùy chọn) | 2 **dropdown** (không phải ô nhập tự do) | Để trống → Viettel Post tự xếp lịch. Dropdown Ngày chỉ có đúng 3 lựa chọn cố định — Hôm nay/Ngày mai/Ngày kia (`pickup_date`, không phải lịch calendar chọn ngày bất kỳ); dropdown Ca — Cả ngày/Sáng/Chiều/Tối (`pickup_code`), có ràng buộc theo giờ hiện tại nếu chọn "Hôm nay" (trước 12h: chỉ nhận ca Chiều/Tối; 12h-16h: chỉ nhận ca Tối; sau 16h: hệ thống tự để trống) — đã xác nhận chính thức |
   | **Lịch hẹn giao hàng** (tùy chọn) | 1 **dropdown** (không phải ô nhập tự do) | Để trống → mặc định Cả ngày. 7 giá trị cố định (`delivery_code`): Cả ngày/Sáng/Chiều/Tối/Giờ hành chính/Chủ nhật/Ngày nghỉ lễ — đã xác nhận chính thức |
   | Tổng thu người nhận | Nếu "Người nhận trả phí": = tiền thu hộ (nếu có) + phí vận chuyển; nếu "Người gửi trả phí": phí vận chuyển tính = 0 cho người nhận |

3. Mỗi khi đổi Tỉnh/Quận/Huyện người nhận, khối lượng/kích thước, hoặc lựa chọn trong khối field riêng Viettel Post (Người trả phí/Thu hộ/Kiểm hàng/Gửi-nhận tại bưu cục) → gọi lại `getPrice`, cập nhật phí hiển thị.
4. **Suy ra `ORDER_PAYMENT` từ 2 lựa chọn "Người trả phí" + "Thu hộ (COD)/Không COD"** (field API đã có sẵn trong tài liệu gốc, không phải field mới):

   | Người trả phí | Thu hộ (COD) | `ORDER_PAYMENT` | Ý nghĩa |
   |---|---|---|---|
   | Người gửi trả phí | Không COD | `1` | Không thu tiền gì từ người nhận |
   | Người nhận trả phí | Không COD | `4` | Chỉ thu tiền vận chuyển |
   | Người gửi trả phí | Thu hộ (COD) | `3` | Chỉ thu tiền hàng (ship shop đã trả) |
   | Người nhận trả phí | Thu hộ (COD) | `2` | Thu cả tiền hàng + tiền vận chuyển |

5. **Lưu đơn (chưa hoàn thành):** xử lý theo đúng luồng lưu đơn hiện tại, lưu kèm thông tin vận chuyển đã nhập — **không gọi `createOrder`** ở bước này.
6. **Hoàn thành đơn hàng** (bấm "Thanh toán"/hoàn tất) → gọi thêm `POST /v2/order/createOrder` (header `Token` = token Viettel Post của cửa hàng), body:

   | Nhóm | Trường | Nguồn dữ liệu |
   |---|---|---|
   | Đơn | `ORDER_NUMBER` | `bill_id` của đơn hàng (mã đối chiếu) |
   | Đơn | `DELIVERY_DATE` | Thời điểm tạo đơn, định dạng `dd/MM/yyyy H:m:s` |
   | Người gửi | `SENDER_FULLNAME`/`ADDRESS`/`PHONE`/`EMAIL`/`WARD`/`DISTRICT`/`PROVINCE` | Theo thông tin cửa hàng đã lưu lúc kết nối (`store_info`) |
   | Người nhận | `RECEIVER_FULLNAME`/`ADDRESS`/`PHONE`/`EMAIL`/`WARD`/`DISTRICT`/`PROVINCE` | Theo lựa chọn bước 1 |
   | Hàng hóa | `PRODUCT_QUANTITY` | Tổng số lượng sản phẩm trong đơn |
   | Hàng hóa | `PRODUCT_PRICE` | Tổng tiền cuối cùng của đơn hàng |
   | Hàng hóa | `PRODUCT_WEIGHT`, `PRODUCT_LENGTH`/`WIDTH`/`HEIGHT` | Khối lượng/kích thước đã nhập ở bước 1 |
   | Hàng hóa | `PRODUCT_TYPE` | Mặc định `HH` (hàng hóa) |
   | Thanh toán | `ORDER_PAYMENT` | Theo bảng mapping ở bước 4 (suy từ "Thu hộ (COD)/Không COD" + "Người trả phí") |
   | Thanh toán | `MONEY_COLLECTION` | Số tiền thu hộ đã nhập khi chọn "Thu hộ (COD)" (không gồm phí ship); = `0` nếu chọn "Không COD" |
   | Thanh toán | `MONEY_FEEINSURANCE` | Phí bảo hiểm = 1% giá trị khai báo (nếu áp dụng) |
   | Thanh toán | `MONEY_FEEVAS`/`MONEY_FEE`/`MONEY_FEEOTHER`/`MONEY_TOTALVAT`/`MONEY_TOTAL` | Các phụ phí/thuế/tổng tiền theo đơn |
   | Dịch vụ | `ORDER_SERVICE` | `MA_DV_CHINH` của dịch vụ đã chọn ở dropdown "Loại dịch vụ" bước 2 — lấy đúng theo API danh sách dịch vụ, không tự đặt tay (đã xác nhận chính thức cơ chế; danh mục mã cụ thể như `VCN`/`VTK`/`VHT`... chỉ mới xác nhận qua tiền lệ tích hợp thực tế, chưa phải nguồn chính thức — xem Open Questions) |
   | Dịch vụ | `ORDER_SERVICE_ADD` | Mã dịch vụ cộng thêm, cách nhau bởi dấu phẩy nếu nhiều — gồm `XMG` nếu chọn "Cho xem hàng", `GNG` nếu bật "Gửi tại bưu cục", `GGD` nếu bật "Nhận hàng tại bưu cục" (cả 3 mã đã xác nhận chính thức, có thể kết hợp đồng thời) |
   | Thanh toán | **Phí thu khi xem không lấy** | Số tiền đã nhập ở bước 2 khi chọn "Cho xem hàng" — chỉ gửi kèm khi `ORDER_SERVICE_ADD` có `XMG` |
   | Lịch trình | `pickup_date`/`pickup_code` | Ngày/ca hẹn lấy hàng đã chọn ở bước 2 (nếu có) — để trống nếu không chọn |
   | Lịch trình | `delivery_code` | Khung giờ hẹn giao hàng đã chọn ở bước 2 (nếu có) — để trống (mặc định Cả ngày) nếu không chọn |
   | Dịch vụ | `ORDER_VOUCHER`/`ORDER_NOTE` | Mã giảm giá/ghi chú (nếu có); `ORDER_NOTE` giới hạn **tối đa 150 byte** (đã xác nhận chính thức) |
   | Kiện hàng | `LIST_ITEM[]` (`PRODUCT_NAME` bắt buộc, `PRODUCT_PRICE` bắt buộc, `PRODUCT_QUANTITY`, `PRODUCT_WEIGHT` không bắt buộc) | Danh sách dòng sản phẩm của đơn bán |
   | Khác (không dùng ở v1) | `GROUP_ADDRESS_ID` (ID kho hàng, mặc định `0`), cờ `CHECK_DUPLICATE` (bật/tắt kiểm trùng `ORDER_NUMBER`) | EasyPOS không dùng khái niệm nhiều kho cho tích hợp này (luôn `0`); chống trùng đơn đã có cơ chế riêng của EasyPOS (`bill_id` duy nhất) nên không cần bật cờ này |

7. **Nếu cấu hình tính phí vận chuyển thành 1 dòng hàng hóa** (`shipping_config.shipping_fee_type = 1`): hệ thống tự động thêm 1 dòng sản phẩm vào đơn khi tạo đơn có vận chuyển — tên "Phí vận chuyển", mã `SPPVC`, tổng tiền = tổng phí vận chuyển, số lượng = `0`, không gửi các trường khác.
8. Kết quả `createOrder`:
   - Thành công → lưu `ORDER_NUMBER` (mã vận đơn Viettel Post trả về trong `data`) làm `bill_delivery_id`, ghi lịch sử vào bảng `delivery_history` (`bill_id`, `bill_delivery_id`, `delivery_partner = VIETTELPOST`, `request_info`, `response_info`, `status`).
   - Thất bại → xử lý theo **bảng mã lỗi chính thức** dưới đây (xác nhận trực tiếp từ tài liệu Viettel Post — trước đây tài liệu dev cũ không có mục này, là 1 Open Question đã đóng):

   | Nhóm lỗi | Mã (tham khảo nội bộ tài liệu VTP) | Nguyên nhân | Thông báo gợi ý |
   |---|---|---|---|
   | Xác thực | `env1`/`env2` | Thiếu Token trong header, hoặc Token sai/hết hạn | "Kết nối Viettel Post đã hết hiệu lực. Vui lòng kết nối lại." (chạy lại luồng kết nối) |
   | Dữ liệu đơn chung | `env8`/`env9`/`env10`/`env11` | Mã dịch vụ vận chuyển không hợp lệ; hình thức thanh toán (`ORDER_PAYMENT`) không hợp lệ; loại hàng hóa không hợp lệ; ngày giao hàng không hợp lệ | "Thông tin chưa hợp lệ, vui lòng kiểm tra lại thông tin đơn hàng." |
   | Địa chỉ người gửi | `env12`/`env13`/`env14` | `SENDER_PROVINCE`/`SENDER_DISTRICT`/`SENDER_WARD` không hợp lệ | "Địa chỉ lấy hàng của cửa hàng không hợp lệ. Vui lòng kiểm tra lại cấu hình." |
   | Địa chỉ người nhận | `env4`/`env15`/`env16`/`env17`/`env20`/`env21`/`env23` | `RECEIVER_PROVINCE`/`DISTRICT`/`WARD` không hợp lệ, ID địa chỉ không tồn tại, địa chỉ chi tiết không hợp lệ, hoặc Phường/Xã không thuộc đúng Quận/Huyện-Tỉnh/TP đã chọn | "Địa chỉ người nhận không hợp lệ. Vui lòng kiểm tra lại." |
   | **Lệch hệ địa chỉ cũ/mới** | `env24`/`env25` | Dữ liệu Quận/Huyện hoặc Tỉnh/Thành phố người gửi/người nhận không đúng định dạng — có thể do gửi nhầm ID theo hệ **cũ (3 cấp)** trong khi Viettel Post đang chờ hệ **mới (2 cấp, sau sáp nhập)** hoặc ngược lại | "Địa chỉ không hợp lệ, vui lòng kiểm tra lại." — **đây chính là rủi ro từ Open Question về hệ địa chỉ cũ/mới**, cần làm rõ trước khi triển khai thật |
   | Giá/dịch vụ | `env18`/`env19` | Không tính được giá (dịch vụ không khả dụng cho tuyến/tài khoản, hoặc dịch vụ cộng thêm không tương thích dịch vụ chính); hệ thống chặn tạo đơn do tài khoản/tuyến/dịch vụ chưa cấu hình hoàn chỉnh | "Không thể tạo đơn cho tuyến này. Vui lòng liên hệ Viettel Post để được hỗ trợ cấu hình." |
   | COD | `env22` | Giá trị thu hộ (COD) không hợp lệ | "Số tiền thu hộ không hợp lệ. Vui lòng kiểm tra lại." |
   | Hệ thống | (không có mã cụ thể trong tài liệu, nhóm chung) | Lỗi hệ thống/timeout | "Không thể kết nối lúc này. Vui lòng thử lại sau." |

9. Tùy cấu hình `shipping_config.bill_status`:
   - `COMPLETED` (mặc định) → giữ nguyên luồng hiện tại, tạo hóa đơn ngay khi hoàn thành đơn hàng (bất đồng bộ).
   - `DELIVERED` → **chỉ** tạo hóa đơn khi đơn hàng đã giao thành công (không tạo ngay lúc hoàn thành đơn) — xem Open Questions về chi tiết luồng chờ giao thành công.

**Quy tắc nghiệp vụ:**

| Mã BR | Mô tả |
|-------|-------|
| BR-viettelpost-001 | Không gọi `createOrder` khi mới lưu đơn (chưa hoàn thành) — chỉ gọi khi đơn hàng được hoàn thành/thanh toán. |
| BR-viettelpost-002 | Địa chỉ Tỉnh/Quận/Phường chọn theo danh mục nội bộ đã đồng bộ sẵn từ Viettel Post (bảng `locations`), không tra cứu động theo thời gian thực. **Rủi ro mới phát hiện (2026-10-28):** Viettel Post hiện có 2 hệ địa chỉ song song (cũ 3 cấp / mới 2 cấp sau sáp nhập) — bảng `locations` theo tài liệu dev cũ (19/05/2025) chưa chắc còn khớp, xem Open Questions. |
| BR-viettelpost-003 | Khối lượng đơn hàng bắt buộc nhập, chỉ cho số nguyên; kích thước (dài/rộng/cao) không bắt buộc. |
| BR-viettelpost-004 | Nếu cấu hình tính phí vận chuyển thành 1 dòng hàng hóa, hệ thống tự thêm dòng "Phí vận chuyển" (mã `SPPVC`, số lượng 0, tổng tiền = phí ship) vào đơn khi tạo đơn có vận chuyển. |
| BR-viettelpost-005 | Thời điểm tạo hóa đơn (ngay khi hoàn thành đơn hay chờ giao hàng thành công) theo cấu hình `shipping_config.bill_status` (`COMPLETED`/`DELIVERED`). |
| BR-viettelpost-006 | `ORDER_PAYMENT` suy ra từ 2 lựa chọn "Thu hộ (COD)/Không COD" + "Người trả phí" theo đúng bảng mapping ở FR-02 bước 4 — không phải field người dùng tự chọn trực tiếp. |
| BR-viettelpost-007 | "Kiểm hàng" ("Cho xem hàng"/"Không cho xem") gửi dịch vụ cộng thêm `XMG` khi chọn "Cho xem hàng" — **đã xác nhận chính thức** từ tài liệu Viettel Post (không còn là mã phỏng đoán). Đi kèm field "Phí thu khi xem không lấy" (không bắt buộc, tối đa 2 lần tổng cước), chỉ có ý nghĩa khi dùng `XMG`. |
| BR-viettelpost-008 | `ORDER_NOTE` giới hạn tối đa **150 byte** — xác nhận chính thức từ tài liệu Viettel Post. |
| BR-viettelpost-009 | Lỗi tạo đơn xử lý theo bảng mã lỗi chính thức (`env1`-`env25`) ở FR-02 bước 8 — bao gồm nhóm lỗi riêng cho khả năng lệch hệ địa chỉ cũ/mới (`env24`/`env25`), xem Open Questions. |
| BR-viettelpost-010 | "Gửi tại bưu cục" (`GNG`) và "Nhận hàng tại bưu cục" (`GGD`) là 2 switch độc lập, có thể bật đồng thời — đã xác nhận chính thức qua FAQ Viettel Post (2 câu hỏi riêng biệt cho từng mã, không loại trừ nhau). Mặc định cả 2 tắt (shipper lấy/giao tận nơi như thông thường). |
| BR-viettelpost-011 | Lịch hẹn lấy hàng (`pickup_date`/`pickup_code`) và lịch hẹn giao hàng (`delivery_code`) là field tùy chọn, có ràng buộc giờ chọn theo đúng quy tắc chính thức của Viettel Post (xem FR-02 bước 2) — để trống thì Viettel Post tự xếp lịch mặc định, không chặn tạo đơn. |
| BR-viettelpost-012 | "Loại dịch vụ" (`ORDER_SERVICE`) là dropdown lấy theo API danh sách dịch vụ thật (`MA_DV_CHINH`/`TEN_DICHVU`) — không hardcode 1 mã cố định. Danh mục 8 mã (`VHT`/`VTK`/`VCN`/`STK`/`SCN`/`PHS`/`NCOD`/`LCOD`) lấy từ code nội bộ EasyPOS (2026-10-28). Quan hệ `NCOD`/`LCOD` với `ORDER_PAYMENT` xem Open Questions. |

---

## Open Questions

- [x] ~~Xử lý lỗi khi `createOrder` thất bại~~ **Đã đóng (2026-10-28):** có bảng mã lỗi chính thức (`env1`-`env25`) từ tài liệu Viettel Post, đã đưa vào bảng Lỗi/ngoại lệ ở FR-02 bước 8.
- [x] ~~Mã `ORDER_SERVICE_ADD` chính xác cho "Kiểm hàng"~~ **Đã đóng (2026-10-28):** xác nhận chính thức là `XMG` ("Xem hàng thu tiền"), không phải `GDK` như nguồn không kiểm chứng trước đó.
- [ ] **[MỚI, QUAN TRỌNG] Hệ địa chỉ cũ (3 cấp) vs mới (2 cấp, sau sáp nhập) của Viettel Post** — tài liệu chính thức xác nhận Viettel Post hiện vận hành song song 2 hệ phân cấp địa chỉ khác nhau (ảnh hưởng `SENDER_*`/`RECEIVER_*PROVINCE/DISTRICT/WARD` và có hẳn 2 mã lỗi riêng `env24`/`env25` cho trường hợp lệch hệ). Tài liệu dev cũ của EasyPOS (19/05/2025, trước khi có thông tin sáp nhập hành chính) chỉ thiết kế bảng `locations` theo đúng 1 hệ (dường như là hệ cũ 3 cấp: `listProvinceById`/`listDistrict`/`listWards`). **Cần xác nhận lại trực tiếp với Viettel Post:** bảng `locations` hiện tại của EasyPOS có còn đúng định dạng ID mà Viettel Post đang chấp nhận cho tài khoản thật hay không, trước khi triển khai — nếu không, toàn bộ field địa chỉ ở FR-02 bước 1 cần thiết kế lại theo hệ mới.
- [ ] **Chi tiết luồng khi `bill_status = DELIVERED`** — tài liệu gốc chỉ ghi "sửa lại luồng hoàn thành đơn hàng – chỉ" (câu bị cắt/thiếu trong bản gốc), chưa rõ cụ thể thay đổi gì so với luồng `COMPLETED` hiện tại. (Mục này thuộc cấu hình nội bộ EasyPOS, không phải API Viettel Post, nên không tìm thêm được từ tài liệu chính thức.)
- [ ] **FR ngoài phạm vi bản này** (theo yêu cầu, chưa viết) — in vận đơn, tra cứu trạng thái/tracking, đối soát COD, hiệu chỉnh/hủy đơn đều **có API chính thức thật** (`update-info-order`/`UpdateOrder` — bao gồm cả hủy đơn `TYPE=4` "chỉ áp dụng với đơn chưa nhận thành công", `get-info-order`, `link-print`/lấy link in, webhook với bảng trạng thái/lý do đầy đủ) theo đúng menu tài liệu chính thức Viettel Post — đã xác định được tên route, nhưng **chưa viết FR chi tiết** vì ngoài phạm vi yêu cầu lần này (chỉ làm FR-02). Khi cần mở rộng, có thể quay lại đọc tiếp file `assets/i18n/vi.json` của `partner2.viettelpost.vn` (đã tải về, cùng cách đã dùng cho FR-02) thay vì đọc lại từ đầu.
- [x] ~~Danh mục `ORDER_SERVICE` khả dụng~~ **Đã đóng (2026-10-28):** lấy trực tiếp từ code nội bộ EasyPOS — 8 mã `VHT`/`VTK`/`VCN`/`STK`/`SCN`/`PHS`/`NCOD`/`LCOD`, xem bảng ở FR-02 bước 2. Thay thế hoàn toàn danh sách suy đoán từ nguồn web trước đó (`PTN`/`V02` không còn trong danh sách chính thức này).
- [ ] **Quan hệ giữa `NCOD`/`LCOD` ("TMĐT nhanh"/"TMĐT tiết kiệm") với field `ORDER_PAYMENT`** — tên dịch vụ gợi ý đây là 2 dịch vụ dành riêng cho đơn TMĐT (thường luôn có thu hộ), nhưng chưa xác nhận chắc chắn: chọn 2 mã này có bắt buộc `ORDER_PAYMENT` ≠ `1` (phải thu hộ) hay vẫn để nhân viên bán hàng tự do chọn "Không COD" như các dịch vụ khác. Cần xác nhận trực tiếp với Viettel Post hoặc thử gọi API thật trước khi triển khai.
